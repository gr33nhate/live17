return{function()
do
local a=Sim
local aV,L,N,V=math.floor,math.min,math.max,a.clamp
local function aS(y)return math.floor(y+0.5)end
local d=a.L
local function fc(n,f,k)return a.hash(n,f)%k+1 end
local c7=12345
local c5={oy=0,pause=function()end}function c5.rollHero(k)c7=(c7*16807+11)%2147483647;return 1+c7//7%k end
function c5.cut(h,m,r,b)c5.g:rect(aS(h),aS(m),aS(r),aS(b),{fill=true,color=0})end
local dr={}a.Face=dr
dr.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local fS,R=1,nil
local cd=true
local kh,jY=math.sin,math.cos
local function bu(g,cr)
local k,F=#g/2,{}local function ad(j)if cr then j=N(1,L(k,j))else j=(j-1)%k+1 end;return g[j*2-1],g[j*2]end
local f=k>18 and 2 or k>12 and 3 or 4
for j=1,cr and k-1 or k do
local b4,ch=ad(j-1);local ba,a7=ad(j);local bb,bp=ad(j+1);local b1,b5=ad(j+2)for p=0,f-1 do
local c=p/f;local zG,zH=c*c,c*c*c
F[#F+1]=0.5*(2*ba+(bb-b4)*c+(2*b4-5*ba+4*bb-b1)*zG+(3*ba-b4-3*bb+b1)*zH)F[#F+1]=0.5*(2*a7+(bp-ch)*c+(2*ch-5*a7+4*bp-b5)*zG+(3*a7-ch-3*bp+b5)*zH)end
end
if cr then F[#F+1],F[#F+2]=g[k*2-1],g[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cC(c)if#c>=4 then R[#R+1]=c end end
local function bW(p,ew)for f=0,ew or 1 do
local c={}for j=1,L(#p,120),2 do c[j]=aS(p[j]*fS)+(f==1 and 1 or f==3 and-1 or 0);c[j+1]=aS(p[j+1]*fS)+(f==2 and 1 or 0)end
cC(c)end
end
local function dT(P,ew)for C,g in ipairs(P)do bW(g,ew)end end
local function ca(p,fu,hr,ir)local px,fA=jY(ir or 0),kh(ir or 0)local g,bG,aE={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*fS,p[j+1]*fS;g[j],g[j+1]=h*px+m*fA,m*px-h*fA;bG,aE=L(bG,g[j+1]),N(aE,g[j+1])end
local cr={}local function F(o)if#o.p>(cd and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cC(o.p)end end
local function aa(o,h,m)if ir then h,m=aS(h*px-m*fA),aS(h*fA+m*px)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=aV(bG),aV(aE),fu do
local y,hL=m+0.5,{}for j=1,#g-3,2 do local e,v=g[j+1],g[j+3];if(e<=y)~=(v<=y)then hL[#hL+1]=g[j]+(y-e)/(v-e)*(g[j+2]-g[j])end end
table.sort(hL)local oK={}for j=1,#hL-1,2 do
local i,e=aS(hL[j]),aS(hL[j+1])-1
if hr then
local b={}for C,o in ipairs(hr)do for u=1,#o-3,2 do local A,k=o[u+1]*fS,o[u+3]*fS;if(A<=y)~=(k<=y)then b[#b+1]=aS((o[u]+(y/fS-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*fS)end end end
table.sort(b)for C,h in ipairs(b)do if h>i and h<e then oK[#oK+1]={i,h-1};i=h+1 end end
end
if e>=i then oK[#oK+1]={i,e}end
end
local by={}for C,n in ipairs(oK)do
local o
for f,D in ipairs(cr)do if D.a<=n[2]and D.b>=n[1]then o=table.remove(cr,f);break end end
if o and#o.p>108 then local k=#o.p;local c={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=n[1]};aa(o,n[1],m)else
local c=V(o.x,N(o.a,n[1]),L(o.b,n[2]))if fu==1 then if c~=o.x then aa(o,c,m-1)end;aa(o,c,m);o.x=c end
end
local u,x=n[1],n[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if fu>1 or u~=o.x then aa(o,u,m)end;aa(o,x,m)o.a,o.b,o.x=n[1],n[2],x;by[#by+1]=o
end
for C,D in ipairs(cr)do F(D)end
cr=by
end
for C,D in ipairs(cr)do F(D)end
end
local function dH(p,hr)ca(p,1,hr)end
local function jh(p,ir,fu)if cd then ca(p,fu or 3,nil,ir or 0.8)end end
local function e6(p,a_)local bG,aE=1e9,-1e9
for j=2,#p,2 do bG,aE=L(bG,p[j]),N(aE,p[j])end
bG=N(bG,a_ or bG)for m=aV(bG*fS),aV(aE*fS),3 do
local y,hL=(m+1.5)/fS,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=y)~=(v<=y)then hL[#hL+1]=i+(y-e)/(v-e)*(o-i)end end
table.sort(hL)for j=1,#hL-1,2 do local i,e=aS(hL[j]*fS),aS(hL[j+1]*fS);if e>i then R[#R+1]={i,m,e-i,w=3}end end
end
end
local function dO(h,m,r,b)R[#R+1]={aS(h*fS),aS(m*fS),N(1,aS(r*fS)),w=N(1,aS(b*fS))}end
local function Ej(b)local F,k={},#b;for j=1,k,2 do F[#F+1]=50+b[j];F[#F+1]=b[j+1]end;for j=k-1,1,-2 do if b[j]>0 then F[#F+1]=50-b[j];F[#F+1]=b[j+1]end end;return F end
local function b9(g)local D={};for j=1,#g,2 do D[j],D[j+1]=100-g[j],g[j+1]end;return D end
local function hS(h,m,l,k,nd)local g={};k=k or 12;for f=0,k do local i=f/k*6.2832;g[#g+1]=h+jY(i)*l;g[#g+1]=m+kh(i)*(nd or l)end;return g end
local function iC(h,m,l)dH(hS(h,m,l,8))end
local Bs=a.data(141,8,8,nil)local Be={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local vg=a.data(149,16,16,nil)function dr.parse(n)local c={}for k in tostring(n or''):gmatch('%d+')do c[#c+1]=tonumber(k)end
for f,g in ipairs(dr.PARTS)do c[f]=N(1,L(g[2],c[f]or 1))end
return c
end
local va={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local rG={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function dr.random(FL,n,gv)local function l(f,k)return n and fc(n,990+f,k)or c5.rollHero(k)end
local x=FL==2
local function ez(f,c)return c[l(f,#c)]end
local eT=x and ez(1,{6,7,8,9,10,14,15,16,7,14})or ez(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local Cr=va[gv]and l(13,4)>1 and va[gv]or x and ez(10,{1,4,3,6,4})or ez(10,{1,2,3,5,6,2})local Gl=rG[gv]and l(14,5)<=(gv==24 and 4 or 2)and not(x and rG[gv]==4)and rG[gv]or l(11,3)==1 and(x and ez(12,{2,9,6,3,9})or ez(12,{2,3,4,5,2,12}))or 1
return table.concat({x and ez(2,{1,2,4,5,7,8})or l(2,8),eT,l(3,3),x and ez(4,{1,2,4,4,6,5})or ez(4,{1,2,3,5,6,1}),x and ez(5,{2,5,1,4,2})or l(5,6),x and ez(6,{1,2,5,1,4})or l(6,6),x and ez(7,{1,2,3,3,4,6})or ez(7,{1,2,4,5,1,6}),x and 1 or l(8,2)==1 and 1 or l(9,9),Cr,Gl,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
local function a5(n)local k=7;for j=1,#(n or'')do k=(k*31+n:byte(j))%99991 end;return k end
local Bh={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function ll(x,bg,db)local ew=cd and 1 or 0
local gk=(bg>=58 and x[3]==1)and 3 or bg>=66 and 3 or x[3]local aU=Bh[x[11]]if bg<15 then aU={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local ga,bD,Et,aW=aU[1],aU[2],64+aU[3],75+aU[4]
local eq=Bs:get(x[1])local r=eq[7]local dP,e=x[10],x[8]local eT=vg:get(x[2])or nil
if eT and eT[2]and(dP==4 or dP==5 or dP==10 or dP==11)and not eT[1]and not eT.two then eT=vg:get(2)end
local function h7(g,F7,ir)local q={}for f,p in ipairs(F7 or{})do q[f]=bu(p,true)end
if gk==1 then dH(g,cd and q or nil)else e6(g);if gk==2 then if cd then ca(g,2,q,1.2)else ca(g,2,nil,1.2)end else for C,p in ipairs(q)do bW(p,0)end end;bW(g,ew)end
end
if eT and eT[1]then h7(bu(eT[1]),eT[4])end
local gU=eT and eT[1]
if gU then e6({38,74,62,74,63,100,37,100,38,74})end
dT({bu({39,78,38.5,90,34,96},true),bu({61,78,61.5,90,66,96},true)},ew)ca({40,80,60,80,61,92,54,94,40,87,40,80},cd and 2 or 3)local o=x[9]local eY=bu({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cs={table.unpack(eY)};cs[#cs+1],cs[#cs+2]=0,113
if gU or o~=2 and o~=6 and o~=7 then e6(cs,not gU and 96)end
local Gm={48,100,52,100,54,113,46,113,48,100}if o==1 then dT({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ew);iC(52.5,107,1);jh({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dH(cs);e6({37,91,50,114,63,91,50,98,37,91});dT({{37,91,43,103,50,99,57,103,63,91}},0);dH(Gm);dO(24,103,8,1);dO(30,96,1,9);dO(69,96,1,9)elseif o==3 then dT({bu({36,91,42,98,50,100,58,98,64,91},true),bu({33,94,40,102,50,104,60,102,67,94},true)},ew);for f=0,5 do local h=8+f*14;bW({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then ca(cs,3,{bu({34,93,41,106,50,110,59,106,66,93},true)},-0.6);e6(bu({36,90,42,104,50,108,58,104,64,90,50,98}));bW(bu({35,92,41,105,50,109,59,105,65,92},true),ew);for f=0,6 do local i=0.5+f*0.357;iC(50+jY(i)*12,91+kh(i)*9,1.3)end
elseif o==5 then ca(cs,2,nil,0.5);e6({37,91,50,114,63,91,50,98,37,91});dT({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ew)elseif o==6 then dH(cs);dH({37,84,63,84,65,97,35,97,37,84});dO(38,90,24,1);dO(38,94,24,1)
elseif o==7 then dH(cs);e6({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dO(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dO(p,100,14,1);dO(p,103,14,1)end;dO(34,97,1,8);dO(65,97,1,8)elseif o==8 then dT({{37,92,43,102,50,99,57,102,63,92}},ew);dH({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dO(33,101,3,3);dO(64,101,3,3);dO(43,109,14,1)
else dT({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ew);jh({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bW(bu({33,94,34,106,42,110,44,107},true),2);bW(bu({67,94,68,103,66,108},true),2);iC(66,109,2.4)end
bW(eY,ew)for C,p in ipairs({-1,1})do local u=bu({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gU then e6(u)end;bW(u,ew);if cd then bW(bu({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local zp=bu(Ej(eq));e6(zp,not gU and 74)local FM={50+eq[5]+0.5,eq[6],50+eq[7],eq[8],50+eq[9],eq[10],50+eq[11],eq[12],50+eq[13],eq[14],50+eq[13]-4,eq[14]-2,50+eq[11]-6,eq[12]-3,50+eq[9]-9,eq[10],50+eq[7]-5,eq[8]+3,50+eq[5]-3,eq[6]+2}
jh(bu(FM),0.85);bW(zp,ew)local u=x[4]for C,p in ipairs({-1,1})do
local h=50+p*ga
local function _(...)local c={...};for j=1,#c,2 do c[j]=h+p*c[j];c[j+1]=bD+c[j+1]end;return c end
local b=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local cp=u==6 and bu(_(-6.5,1.5,-2,-2.6,3,-b-0.4,7.5,-2.2),true)or u==5 and bu(_(-6.5,-0.6,-2,-b,3,-b+0.4,7,1.4),true)or bu(_(-6.5,0.8,-2.5,-b+0.3,2.5,-b,7,-0.2),true)
local dQ=bu(_(-6.5,0.8,-2,b*0.75,3,b*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local xC=u==2 and 2.7 or 2.4
dH(hS(h,bD-(u==3 and 0.2 or 0.5),xC,10,L(xC,b-0.4)))if cd then dO(h-1.3,bD-1.9,1.1,1.1)end
bW(cp,cd and 2 or dr.coarse and 0 or 1);if not dr.coarse then bW(dQ,0)end
if cd and u~=3 then bW(bu(_(-5,-b-1.2,1,-b-2.6,7,-b+0.2),true),0)end
if u==4 then dT({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if u==5 or bg>=50 then bW(bu(_(-5,b+1.8,1,b+3.6,6,b+1.4),true),0)end
if cd then jh(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=x[5]local c=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dH(bu(_(-8,i,0,A,8.5,H,1,A+c,-7.5,i+c)))
end
local k=x[6]local j6=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cK=Et+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local ba=k==3 and 4.5 or k==6 and 4.5 or 2.6
local Fm=k==5 and bu({52.5,cK-8,53,cK-5},true)or bu({53.5,bD-2,50+ba-(k==2 and 0.6 or 0),(bD+cK)/2-1,k==6 and 51 or 52.5,cK-5,54,cK-2},true)
bW(Fm,k==3 and ew or 0)if k==5 then bW(hS(50,cK-2.5,4,12,3.6),0)end
bW(bu({50-j6,cK-3,50-j6-0.6,cK,50-j6+2,cK+1.2,47.5,cK+0.4,50,cK+2,52.5,cK+0.4,50+j6-2,cK+1.2,50+j6+0.6,cK,50+j6,cK-3},true),0)dH(hS(50-j6*0.52,cK+0.4,1.5,8,0.9));dH(hS(50+j6*0.52,cK+0.4,1.5,8,0.9))
jh({53,bD+4,56,cK-6,50+j6+2,cK-2,53.5,cK-3,53,bD+4},0.6,2)if cd then dT({{49,cK+4,48.6,aW-4},{51,cK+4,51.4,aW-4}},0)end
local A=db==1 and(x[7]==6 and 6 or 2)or db==2 and 5 or x[7]local P,l,de=-1,-1,0
if A==2 or A==6 then P,l,de=-2.6,-2.6,1.2 elseif A==4 then P,l=0.6,-3 elseif A==5 then P,l,de=2,2,-0.6 end
if A==6 then
local D=bu({39,aW+P,50,aW-0.5,61,aW+l,57,aW+5,50,aW+7,43,aW+5});dH(D);dO(42.5,aW+0.6,15,2)else
local uD=A==3 and 3.6 or 2
dH(bu({40,aW+P,46,aW-uD,50,aW-uD+1,54,aW-uD,60,aW+l,55,aW+de+0.7,50,aW+de+1,45,aW+de+0.7}))
bW(bu({39,aW+P,45,aW+de+0.6,50,aW+de+0.8,55,aW+de+0.6,61,aW+l},true),ew)bW(bu({43.5,aW+de+(A==3 and 4 or 3),50,aW+de+(A==3 and 6 or 4.6),56.5,aW+de+(A==3 and 4 or 3)},true),0)end
if cd and e~=4 and e~=5 and e~=8 then jh({45,aW+7,55,aW+7,53,aW+9.5,47,aW+9.5,45,aW+7},0,2)end
if A==2 and cd then dT({bu({37,aW-5,35,aW-2,36,aW+1},true),bu({63,aW-5,65,aW-2,64,aW+1},true)},0)end
local fl=eq[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bu({50-r+0.5,50,50-r,66,34,84+fl+v*0.5,42,94+fl+v,50,97+fl+v,58,94+fl+v,66,84+fl+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aW-6,50,aW-5,39,aW-6,50-r+5,62})
h7(g,{{30,70,37,84+fl,43,93+fl+v},{42,84,46,92+fl+v},{57,84,54,93+fl+v},{70,70,63,84+fl,58,92+fl+v}})local D=hS(50,aW+1.5,9.5,12,4.6);e6(D);dH(bu({42,aW+P*0.4,50,aW-1,58,aW+l*0.4,50,aW+1.6}));bW(bu({44,aW+3.4,50,aW+4.8,56,aW+3.4},true),0)
elseif e==4 then h7(bu({43,aW+7,50,aW+5.5,57,aW+7,56,93+fl,50,99+fl,44,93+fl}),{{47,aW+8,48,96+fl},{53,aW+8,52,96+fl}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,m=50+jY(i)*p,66+kh(i)*(20+fl-f%2*5);if m>aW+3 or h<38 or h>62 then bW({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};h7(p and b9(g)or g)end end
if e==2 or e==5 or e==8 then h7(bu({50,aW-6.5,57,aW-6,64,aW-0.5,56,aW-1.5,50,aW-2.4,44,aW-1.5,36,aW-0.5,43,aW-6}),{{43,aW-2,47,aW-5},{57,aW-2,53,aW-5}})
elseif e==3 or e==9 then h7(bu({50,aW-6,57,aW-5.6,65,aW-7,70,aW-10,69,aW-4,60,aW-0.6,50,aW-2.2,40,aW-0.6,31,aW-4,30,aW-10,35,aW-7,43,aW-5.6}))end
if bg>=40 then dT({bu({42.5,cK,37.5,aW-4,37,aW+1},true),bu({57.5,cK,62.5,aW-4,63,aW+1},true)},0)end
if bg>=52 then dT({bu({37,33,50,31.5,63,33},true),bu({40,29,50,27.5,60,29},true)},0)end
if bg>=60 then for C,p in ipairs({-1,1})do local h=50+p*(ga+8);dT({{h,bD-1,h+p*4,bD-4},{h,bD+1,h+p*4.5,bD+1},{h,bD+3,h+p*4,bD+5.5}},0)end;dT({bu({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;iC(h,cK-5+p*7%5,0.45)end
elseif f==3 then iC(62,aW-3,1.3)elseif f==4 then dT({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then dT({bu({50,84+fl,49.4,86+fl,50,88+fl},true),bu({35,71,33.6,74,35,77},true),bu({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bW({47.5,bD-9,48.6,bD-5},0);bW({52.5,bD-9,51.4,bD-5},0)end
if eT and eT[2]then
if eT[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+jY(i)*v;g[#g+1]=42+kh(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+jY(i)*25;g[#g+1]=43+kh(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+jY(i)*30,41+kh(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
h7(bu(g),q)else
local g=bu(eT[2]=='parted'and Be or eT[2]);h7(g,eT[3]);if eT.two then h7(b9(g))end
end
if eT.bun then h7(hS(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eT.crown then for p=0,8 do local i=3.5+p*0.348;h7(hS(50+jY(i)*31,36+kh(i)*31,5.6,10,4.4))end end
if eT.braid then for p=0,4 do h7(hS(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dH({76,102,84,102,84,105,76,105,76,102})end
end
if dP==2 then for C,p in ipairs({-1,1})do bW(hS(50+p*ga,bD,8.6,18),ew);bW({50+p*(ga+8.6),bD-1,50+p*r,bD-3},ew)end;bW(bu({50-ga+8.4,bD-1,50,bD-3,50+ga-8.4,bD-1},true),ew)elseif dP==3 then for C,p in ipairs({-1,1})do local h=50+p*ga;bW({h-9,bD-6,h+9,bD-6,h+7.5,bD+6,h-7.5,bD+6,h-9,bD-6},3);dH({h-9.5,bD-7,h+9.5,bD-7,h+9,bD-4.5,h-9,bD-4.5,h-9.5,bD-7});bW({50+p*(ga+9),bD-5,50+p*r,bD-4},2)end;bW({47,bD-3.5,53,bD-3.5},2)
elseif dP==4 then local g=bu({14,31,15,14,34,2,66,1,86,13,86,31,50,25});e6(g);ca(g,2,{bu({24,24,34,10,52,6},true),bu({60,23,68,12,76,12},true)},0.9);bW(g,ew);dH(bu({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dP==5 then dH({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bu({32,12,36,3,44,1},true)});dH(bu({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dO(25,17,50,1);dO(25,20.5,50,1)
elseif dP==6 then
local g=bu({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});e6(g);bW(g,ew);dT({bu({26,30,38,16,58,10},true),bu({18,60,20,78,34,92},true),bu({82,60,80,78,66,92},true),bu({46,94,40,104,36,108},true),bu({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;iC(50+jY(i)*34,46+kh(i)*36,1.6)end
elseif dP==7 then dT({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dP==8 then dH(hS(50-ga,bD,8.6,14,7.6));dT({{50-ga-7,bD-4,50-r,bD-12},{50-ga+6,bD-5,50+r-2,25}},2)
elseif dP==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bW({h,58,h,61},0);iC(h,64,2.6);if cd then dO(h-1.2,62.6,1,1)end end
elseif dP==10 then local g=bu({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});e6(g);bW(g,ew);dT({bu({36,18,34,4,30,-2},true),bu({50,16,50,2},true),bu({64,18,66,4,70,-2},true)},0);bW(bu({23,20,50,16,77,20},true),ew)
elseif dP==11 then dH(bu({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};e6(g);bW(g,ew);iC(50,10,3);dO(48.5,4,3,10);dO(46,7.5,8,2.4);dH(bu({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dP==13 then for C,p in ipairs({-1,1})do dH(hS(50+p*ga,bD,9,14,7.4))end;dT({{50-ga,bD-3,50+ga,bD-3},{50-ga-8,bD-2,50-r,bD-4},{50+ga+8,bD-2,50+r,bD-4}},1)elseif dP==12 then dH(bu({58,aW+1,70,aW+6,72,aW+3,82,aW+3,81,aW+14,73,aW+14,71,aW+9,58,aW+3.5}));dO(74,aW+3.4,6,1);dT({bu({77,aW,80,aW-6,76,aW-12,80,aW-18},true)},0)end
end
local d4,fz={},{}function dr.draw(t,h,m,iQ,xY,bg,db)c5.g=t
c5.pause(3)bg=bg or 30
local kA=bg<15 and 10 or bg>=66 and 66 or bg>=60 and 60 or bg>=58 and 58 or bg>=52 and 52 or bg>=50 and 50 or bg>=40 and 40 or 30
local I=iQ..':'..tostring(xY)..':'..kA..':'..(db or 0)
local P=d4[I]if not P then
fS,R,cd=iQ,{},iQ>=0.7 and not dr.coarse
ll(dr.parse(xY),kA,db)c5.pause(3)P={}for f,g in ipairs(R)do
if f%60==0 then c5.pause(1)end
local e={g.w or 0}for j=1,#g do e[j+1]=V(g[j]+40,0,255)end
P[f]=string.pack('>s2',string.char(table.unpack(e)))
end
R=nil
P=table.concat(P)d4[I]=P;fz[#fz+1]=I
if#fz>4 then d4[table.remove(fz,1)]=nil end
end
h,m=aS(h),aS(m)local ad=1
while ad<=#P do
local k=string.unpack('>I2',P,ad)local eJ=ad+2
ad=eJ+k
local r=P:byte(eJ)if r>0 then local i,e,o=P:byte(eJ+1,eJ+3);c5.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={P:byte(eJ+1,ad-1)},m+c5.oy-40
for j=1,#c,2 do c[j],c[j+1]=c[j]+h-40,c[j+1]+D end
c5.g:polyline(c)end
end
end
function dr.forget()d4,fz={},{}end
dr.hash=a5
dr.dice=c5.rollHero
function dr.seed(k)c7=k%2147483647+1 end
function dr.hero(t,h,m,iQ,b,db)
b=b or a.st.hero
dr.draw(t,h,m,iQ,b.look,b.age or a.Hero.age(),db)end
function dr.who(t,h,m,iQ,g,db)if not g.look then g.look=dr.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dr.draw(t,h,m,iQ,g.look,g.age or 30,db)end
end
do
local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aP,b_,lg,o6=480,800,16,86,706
local nA=700
local w9={}local function s_(k)local x=w9[k]if not x then
local ag=ctx and ctx.fonts
local ac,y=pcall(function()return ag:size(k)end)
x=ac and y or ag and ag.small
w9[k]=x
end
return x
end
s.font=s_
local function gq(n,k)local x=s_(k);return x and x.measure and x:measure(n)or#n*k//2 end
s.width=gq
local t
local function at(h,m,n,k)t:text(h,m,n,{font=s_(k)})end
s.text=at
local function cY(h,m,r,b)t:rect(h,m,r,b,{fill=true})end
s.fill=cY
function s.round(h,m,r,b,l,oY)t:rect(h,m,r+1,b+1,{radius=math.min(l or 8,b//2),line_width=oY or 1})end
local function lw(h,m,r,b,l)l=l or 8
t:polyline({h+l-2,m+b+1,h+r-l+2,m+b+1,h+r-l,m+b+2,h+l,m+b+2})end
function s.paper(h,m,r,b)t:rect(h,m,r,b,{fill=true,color=0})end
local o1,nw={},0
local function kn(n,k,r)local I=k..':'..r..':'..n
local F=o1[I]if F then return F end
F={}for kX in(n..'\n'):gmatch('(.-)\n')do
local ay=''for fC in kX:gmatch('%S+')do
if gq(fC,k)>r then
if ay~=''then F[#F+1]=ay end
ay=''for eZ in fC:gmatch('[\0-\127\194-\244][\128-\191]*')do
if ay~=''and gq(ay..eZ,k)>r then F[#F+1]=ay;ay=eZ else ay=ay..eZ end
end
else
local f3=ay==''and fC or ay..' '..fC
if ay~=''and gq(f3,k)>r then F[#F+1]=ay;ay=fC else ay=f3 end
end
end
F[#F+1]=ay
end
if nw>=96 then o1,nw={},0 end
nw=nw+1
o1[I]=F
return F
end
s.wrap=kn
a.on('begin',function()s.hits={}end);a.on('load',function()s.hits={}end)s.TIGHT=3000
function s.lean(ah)if ah=='map'and a.TownArt then a.TownArt.forget()elseif ah=='place'and a.Map then a.Map.forget()end
if ah~='house'and ah~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.memKB()<s.TIGHT-150 then return end
if ah~='map'and a.Map then a.Map.forget()end
if ah~='place'and a.TownArt then a.TownArt.forget()end
a.collect()
end
function s.pad(e,gE,dy,gL)gE=math.max(0,gE)if dy()>gE then gL(gE)end
e[#e+1]={'img',282,function(t,h,m,r)local K=dy()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(K*100),26,true)local function I(o,l,DO,aT,a8)s.btn(h+o*90,m+58+l*56,DO,46,aT,a8)end
local function aa(k,yg)return function()local y=dy();gL(y>(gE-k)//yg and gE or y*yg+k)end end
for k=1,9 do I((k-1)%3,(k-1)//3,84,tostring(k),aa(k,10))end
I(0,3,84,'0',aa(0,10));I(1,3,84,'00',aa(0,100));I(2,3,84,d(-761),function()gL(dy()//10)end)
I(3,0,178,d(-762),function()gL(gE)end);I(3,1,178,d(-763),function()gL(gE//2)end)I(3,2,178,d(-764),function()gL(gE//10)end);I(3,3,178,d(-765),function()gL(0)end)
end}end
function s.tabs(cZ,bQ,bE)return{'img',48,function(t,h,m,r)local dV=(r-(#cZ-1)*4)//#cZ
for f,n in ipairs(cZ)do s.btn(h+(f-1)*(dV+4),m,dV,40,n,function()s.page=1;bE(f)end,false,bQ==f)end
end}end
local lY=0
function s.sum(bP,at,gE,aT,a8)lY=0;s.go('sum',{bP,at,gE,aT,a8})end
s.screens.sum=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return lY end,function(y)lY=y end)e[#e+1]={'b',i[4]..' '..a.money(lY*100),function()local k=lY*100
s.back();lY=0
local l=i[5](k)if type(l)=='string'then a.note(l)end
a.save()end,nil,lY<1 and d(-766)or nil}return e
end
function s.ask(bP,at,aT,a8,cw,ES)s.go('ask',{bP,at,aT,a8,cw,ES})end
function s.go(ah,cw)
local ee=s.stack[#s.stack]if ee then ee.page=s.page end
s.stack[#s.stack+1]={ah,cw};s.page=1;o1,nw={},0;s.lean(ah)end
function s.link(ah)return function()s.go(ah)end
end
function s.back()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;o1,nw={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
function s.home(ah,cw)s.stack={};s.go(ah or'town',cw)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dG(h,m,r,b,a8)s.hits[#s.hits+1]={h,m,r,b,a8}end
s.hit=dG
local function f1(e)local M=e[1]
if M=='h'then e.lines=kn(e[2],26,J-2*b_);return#e.lines*32+8
elseif M=='t'then e.lines=kn(e[2],20,J-2*b_);return#e.lines*26+6
elseif M=='note'then e.lines=kn(e[2],20,J-2*b_-20);return#e.lines*26+22
elseif M=='s'then e.lines=kn(e[2],16,J-2*b_);return#e.lines*21+4
elseif M=='r'then
e.up=gq(e[2],20)>162
e.lines=kn(tostring(e[3]or''),20,J-2*b_-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=gq(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eW=e[4]and gq(e[4],16)+14 or 0
e.lines=kn(e[2],20,J-2*b_-24-eW)e.why=e[5]and kn(e[5],16,J-2*b_-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function CL(e,m)local M=e[1]if M=='h'then
for j,ay in ipairs(e.lines)do at(b_,m+(j-1)*32,ay,26)end
elseif M=='t'then
for j,ay in ipairs(e.lines)do at(b_,m+(j-1)*26,ay,20)end
elseif M=='note'then
local b=#e.lines*26+12
s.round(b_,m,J-2*b_,b,6);cY(b_+5,m+6,3,b-12)for j,ay in ipairs(e.lines)do at(b_+16,m+6+(j-1)*26,ay,20)end
elseif M=='s'then
for j,ay in ipairs(e.lines)do at(b_,m+(j-1)*21,ay,16)end
elseif M=='r'then
at(b_,m,e[2],20)if e.up then m=m+26 end
for j,ay in ipairs(e.lines)do at(b_+170,m+(j-1)*26,ay,20)end
elseif M=='bar'then
local y=a.clamp(e[3],0,100)at(b_,m,e[2],20)if e.up then m=m+28 end
s.round(b_+170,m+5,222,16,5)if y>0 then cY(b_+173,m+8,math.max(2,y*216//100),10)end
at(b_+402,m,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local il=tostring(e[6]or e[3])at(b_,m,e[2],20)s.bold(J-b_-gq(il,20),m-1,il,20)s.scale(b_+12,m+30,J-2*b_-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local b=#e.lines*26+16
local df=e[5]~=nil
if df then t:line(b_+8,m+b-1,J-b_-8,m+b-1)else s.round(b_,m,J-2*b_,b);lw(b_,m,J-2*b_,b)end
for j,ay in ipairs(e.lines)do at(b_+12,m+8+(j-1)*26,ay,20)end
if e[4]then at(J-b_-10-gq(e[4],16),m+11,e[4],16)end
if e.why then for j,ay in ipairs(e.why)do at(b_+12,m+b+2+(j-1)*21,ay,16)end end
if not df and e[3]then dG(b_,m,J-2*b_,b,e[3])end
elseif M=='g'then
local bl=(J-2*b_-12)//2
for k=2,#e do
local h,bf=b_+(k%2)*(bl+12),m+(k-2)//2*52
s.round(h,bf,bl,44);lw(h,bf,bl,44)if e[k][3]then s.round(h+3,bf+3,bl-6,38,6);cY(h+10,bf+18,8,8)end
local n=e[k][1]local dS=gq(n,20)>bl-16 and 16 or 20
at(h+(bl-gq(n,dS))//2,bf+(dS==20 and 10 or 13),n,dS)dG(h,bf,bl,44,e[k][2])end
elseif M=='img'then e[3](t,b_,m,J-2*b_,e[2])end
end
local function i8(h,m,n,k)at(h,m,n,k);at(h+1,m,n,k)end
s.bold=i8
function s.scale(h,m,r,j,k,ed,eH,gL)if k<2 then return end
local ad=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if ad>h then cY(h,m+12,ad-h,5)end
t:rect(h,m+12,r,5)local kS=k>21 and 21 or k
for f=1,kS do local c=h+(r-1)*(f-1)//(kS-1);t:line(c,m+19,c,m+24)end
cY(ad-9,m,19,29);s.paper(ad-7,m+2,15,25)for f=-3,3,3 do t:line(ad+f,m+7,ad+f,m+21)end
at(h-4,m+30,ed,16);at(h+r+4-gq(eH,16),m+30,eH,16)local bA=math.max(0,h-14)dG(bA,m-8,math.min(479,h+r+14)-bA,52,function(cx)gL(a.clamp(((cx-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)
end
local function de(h,r,m,n,k,g3)local rf=h+(r-gq(n,k))//2;if g3 then i8(rf,m,n,k)else at(rf,m,n,k)end end
s.mid=de
function s.btn(h,m,r,b,aT,a8,g3,bv)s.round(h,m,r,b,8,g3 and 2 or 1)if bv then cY(h+8,m+b-5,r-16,3)elseif not g3 then lw(h,m,r,b)end
local dS=gq(aT,20)>r-12 and 16 or 20
de(h,r,m+(b-dS)//2-3,aT,dS,g3 or bv)if a8 then dG(h,m,r,b,a8)end
end
s.foot=lw
local function t_(h,m,b)local g,b9={},false
for f=0,b do
local r=(b//2-math.abs(f-b//2))*3//2
local i,e=h,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f
end
t:polyline(g)end
local function pA(h,m,bi)local v=bi and-1 or 1
for p=0,1 do t:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=pA
local mn={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bm()local q=a.st
local b=q and q.hero
local av=s.stack[#s.stack]if s.plain[av[1]]then return end
if not b or s.bare[av[1]]then
i8(b_,8,'Life17',20)
t:line(0,38,J,38)if#s.stack>1 then
s.btn(b_,738,140,48,d(-772),function()s.back()end)end
return
end
i8(8,7,a.clock(),20)i8(78,7,a.money(b.cash),20)local h=J-8
local bj=h
for C,y in ipairs{{d(-773),b.mood,25},{d(-774),b.food,25},{d(-775),b.energy,25},{d(-776),b.health,35}}do
local n=y[1]..' '..y[2]local ft=y[2]<y[3]local r=gq(n,17)h=h-r
if ft then i8(h,9,n,17);t:rect(h-4,5,r+8,26)else at(h,9,n,17)end
h=h-12
end
if s.screens.body and av[1]~='body'then dG(h,0,bj-h,34,s.link('body'))end
t:line(0,34,J,34);t:line(0,35,J,35)
local nW=#s.stack>1
if nW then
pA(22,57,true)dG(0,36,60,44,function()s.back()end)else
for f=0,2 do cY(14,47+f*9,32,4)end
dG(0,36,60,44,s.link('menu'))end
cY(60,36,2,44)i8(70,39,a.weekdayName(),17)at(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)
cY(198,36,2,44)local S=b.job
local mU=a.Hero.post(b)or d(-777)mU=a.cap(mU)local DU=a.Town.name(a.Hero.town())if gq(mU,17)>138 then mU=kn(mU,17,138)[1]end
i8(208,39,mU,17);at(208,58,DU,16)dG(200,36,150,44,function()s.home('deals');s.go('work')end)
for j=1,2 do
local ba=352+(j-1)*64
cY(ba,36,2,44)for f=1,j do t_(ba+33-j*7+(f-1)*13,41,14)end
de(ba,64,59,j==1 and d(-778)or d(-779),16,true)dG(ba,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
t:line(0,80,J,80);t:line(0,81,J,81)
t:line(0,o6-1,J,o6-1)local k1=s.stack[1][1]for j,b3 in ipairs(mn)do
local ba=(j-1)*96
local bv=k1==b3[1]if bv then cY(ba+8,o6,80,6)end
de(ba,96,774,a.T(b3[2]),16,bv)dG(ba,o6,96,94,function()s.home(b3[1])end)end
if s.pages>1 then
local m,dV=656,150
s.round(b_,m,dV,42);pA(b_+22,m+21,true);de(b_+20,dV-20,m+10,d(-780),20)dG(b_,m,dV,42,function()s.page=(s.page-2)%s.pages+1 end)de(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-b_-dV,m,dV,42);lw(J-b_-dV,m,dV,42);pA(J-b_-22,m+21);de(J-b_-dV,dV-20,m+10,d(-781),20)
dG(J-b_-dV,m,dV,42,function()s.page=s.page%s.pages+1 end)end
end
local function zz(jU,lw)local g9,bc,fe={{}},1,0
for k,e in ipairs(jU)do
e.tall=e.tall or f1(e)local ep=jU[k+1]local bK=e.tall+((e[1]=='h'or e[1]=='s'and ep and ep[1]=='b')and ep and(ep.tall or f1(ep))or 0)
if e.keep then
for B=k+1,k+e.keep do
local aJ=jU[B]aJ.tall=aJ.tall or f1(aJ)bK=bK+aJ.tall
end
end
if fe>0 and fe+bK>lw-lg then bc=bc+1;g9[bc]={};fe=0 end
if not(e[1]=='gap'and fe==0)then
g9[bc][#g9[bc]+1]=e
fe=fe+e.tall
end
end
return g9
end
function s.draw(nQ)t=nQ
s.hits={}t:clear(0)local av=s.stack[#s.stack]if not av then return end
if a.st and a.st.hero and not s.bare[av[1]]and not s.plain[av[1]]then
for j,b3 in ipairs(mn)do a.Map.pic(t,b3[1],(j-1)*96+48,743)end
end
if s.busy then bm();de(0,J,380,s.busy,22,true);s.hits={};return end
local jU=s.screens[av[1]](av[2])or{}local be=a.saveError and d(-782)or a.said
if be and(av[1]=='start'or av[1]=='hero'or not(jU[1]and jU[1][1]=='img'))then table.insert(jU,2,{'note',be})end
local pm=not(a.st and a.st.hero)or s.bare[av[1]]local g9=zz(jU,pm and 730+lg-46 or 700)if#g9>1 and not pm then g9=zz(jU,650)end
s.pages=#g9
if s.page>s.pages then s.page=s.pages end
if pm and s.pages>1 then
local fY=s.page<s.pages and d(-781)or d(-783)
s.btn(J-b_-140,738,140,48,fY,function()s.page=s.page%s.pages+1 end,true)end
bm()local B3=s.hits
s.hits={}local m=pm and 46 or lg
for C,e in ipairs(g9[s.page])do CL(e,m);m=m+e.tall end
for C,b in ipairs(B3)do s.hits[#s.hits+1]=b end
end
function s.tap(h,m)
for k=#s.hits,1,-1 do
local b=s.hits[k]if h>=b[1]and h<b[1]+b[3]and m>=b[2]and m<b[2]+b[4]then
a.said=nil
b[5](h,m)return true
end
end
return false
end
function s.swipe(aC,y)local bx=math.abs(aC)+math.abs(y)local av=s.stack[#s.stack]if bx>30 and av and av[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(aC,y);return true end
if bx>90 and s.pages>1 then
local v=(math.abs(aC)>math.abs(y)and aC or y)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
function s.key(f)if f=='back'then return s.back()end
local av=s.stack[#s.stack]if av and av[1]=='map'and a.Map and not a.Map.big then
local v=({left={-1,0},right={1,0},up={0,-1},down={0,1}})[f]if v then a.Map.move(v[1],v[2]);return true end
end
if s.pages>1 then
if f=='down'or f=='right'then s.page=s.page%s.pages+1
elseif f=='up'or f=='left'then s.page=(s.page-2)%s.pages+1 end
end
return true
end
end
do
local a=Sim
local s,d=a.U,a.L
local eM={lines={},peak=0,at=''}a.Log=eM
local kp,rI,Bb='simlog.txt',60,40
local ee,gM,uJ,zB=nil,0,false,false
local function av()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function ay(at)local P=eM.lines
P[#P+1]='d'..Y()..' '..av()..' '..a.memKB()..'KB '..at
if#P>rI then table.remove(P,1)end
end
function eM.text()local b=a.st and a.st.hero
local dW='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' mem '..a.memKB()..'KB peak '..eM.peak..'KB ('..eM.at..')'
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')return dW..'\n== this session\n'..table.concat(eM.lines,'\n')..(ee and('\n== the session before\n'..ee)or'')..'\n'end
function eM.keep()if not(zB and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(kp,eM.text())end)end
local xN,ke=nil,0
function eM.err(c1,u,iq)if tostring(u)==xN then ke=ke+1;if ke==10 or ke==100 then ay('  the same again x'..ke)end;return end
xN,ke=tostring(u),0
ay('ERROR '..c1..': '..tostring(u))
if iq then for c in tostring(iq):gmatch('[^\n]+')do if c:find('%.lua:%d')then ay('  '..c:gsub('^%s+',''):sub(1,120))end end end
eM.keep()end
function eM.note(at)ay(at)end
local iq
local function Dk(u)iq=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function eM.call(c1,a8,...)iq=nil
local ac,u
if xpcall then ac,u=xpcall(a8,Dk,...)else ac,u=pcall(a8,...)end
if not ac then eM.err(c1,u,iq)end
return ac,u
end
local fw=s.lean
function s.lean(ah)fw(ah)local qc=a.memKB()if qc>eM.peak then eM.peak,eM.at=qc,ah end
ay('> '..ah)gM=gM+1
if qc>=s.TIGHT and not uJ then uJ=true;ay('MEMORY near the end');eM.keep()elseif qc<s.TIGHT-200 then uJ=false end
if gM%12==0 then eM.keep()end
end
function eM.start()local ac,n=pcall(function()return ctx.storage:read(kp)end)
if ac and type(n)=='string'then
local by=n:match('== this session\n(.-)\n== the session before')or n:match('== this session\n(.*)$')or''local R={}for P in by:gmatch('[^\n]+')do R[#R+1]=P end
while#R>Bb do table.remove(R,1)end
local fK=R[#R]or''
local dW=n:match('^[^\n]*')or''ee=dW..'\n'..table.concat(R,'\n')..(fK:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
zB=true
ay('START '..a.ver)eM.keep()end
function eM.leave()ay('LEAVE');eM.keep()end
a.on('begin',function()ay('NEW LIFE year '..a.year())end)a.on('load',function()ay('LOADED')end)s.screens.log=function()local e={{'h',d(-784)},{'t',d(-785)}}
for P in eM.text():gmatch('[^\n]+')do e[#e+1]={'s',P}end
return e
end
end
do
local a=Sim
local c5={pause=function()end}local aV,L,N=math.floor,math.min,math.max
local function aS(y)return aV(y+0.5)end
local aq={out={},lod=0}a.Iso=aq
local i3,gR=16,30
local gV={}local ge,kw,f8,kx,jQ={},0,0,479,799
local e1,kO,j8,j9=40,25,240,190
local wi,jV=0,0
local me=(1<<gR)-1
function aq.begin(bA,bG,bj,aE,r,b,bb,bp)kw,f8,kx,jQ=bA,bG,bj,aE
e1,kO,j8,j9=r,b,bb,bp
local k=(aE-bG+1)*i3
ge=table.create and table.create(k,1)or{}gV=table.create and table.create(k,1)or{}for f=0,k do ge[f],gV[f]=0,0 end
aq.out={}end
function aq.at(aC,y)wi,jV=aC,y end
local function _(aC,y,H)aC,y=aC+wi,y+jV;return j8+(aC-y)*e1,j9+(aC+y)*kO-(H or 0)end
aq.P=_
local fD=0
local T,aB={},{}local function aJ(g,k,bf)local i,e=1e9,-1e9
local cx,bC=g[k-1],g[k]for f=1,k,2 do
local ic,ha=g[f],g[f+1]
if(bC<=bf and ha>=bf)or(ha<=bf and bC>=bf)then
local h,H=cx,ic
if bC~=ha then h=cx+(bf-bC)*(ic-cx)/(ha-bC);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cx,bC=ic,ha
end
return i,e
end
local function dZ(g)local k=#g
local ed,eH=1e9,-1e9
for f=2,k,2 do local m=g[f];if m<ed then ed=m end;if m>eH then eH=m end end
local bG,aE=N(f8,aV(ed+0.5)),L(jQ,aV(eH+0.5))if bG>aE then return end
fD=fD+(aE-bG)*3
for m=bG,aE do T[m],aB[m]=1e9,-1e9 end
local cx,bC=g[k-1],g[k]for f=1,k,2 do
local ic,ha=g[f],g[f+1]
local eB,e7,fE,f6=cx,bC,ic,ha
if e7>f6 then eB,e7,fE,f6=fE,f6,eB,e7 end
local a_,au=-(-e7//1)|0,f6//1|0
if a_<bG then a_=bG end;if au>aE then au=aE end
if e7==f6 then
if a_==au then
if fE<eB then eB,fE=fE,eB end
if eB<T[a_]then T[a_]=eB end;if fE>aB[a_]then aB[a_]=fE end
end
elseif a_<=au then
local v=(fE-eB)/(f6-e7)local h=eB+(a_-e7)*v
for m=a_,au do
if h<T[m]then T[m]=h end;if h>aB[m]then aB[m]=h end
h=h+v
end
end
cx,bC=ic,ha
end
if bG<ed then T[bG],aB[bG]=aJ(g,k,ed)end
if aE>eH then T[aE],aB[aE]=aJ(g,k,eH)end
local ad=(bG-f8)*i3
for m=bG,aE do
local i,e=(T[m]+0.5)//1|0,(aB[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local ns,rm=ad+i//gR,ad+e//gR
local A,u=me<<(i%gR)&me,me>>(gR-1-e%gR)if ns==rm then ge[ns]=ge[ns]|(A&u)else
ge[ns]=ge[ns]|A
for r=ns+1,rm-1 do ge[r]=me end
ge[rm]=ge[rm]|u
end
end
ad=ad+i3
end
end
aq.mark=dZ
local bQ
local function aa(h,m)local k=#bQ
if k>=112 then local a_=bQ;bQ={a_[k-1],a_[k]};k=2;aq.out[#aq.out+1]=bQ end
bQ[k+1]=h;bQ[k+2]=m
end
local dT=0
local function eJ(h,m)bQ={h,m};aq.out[#aq.out+1]=bQ;dT=dT+1;if dT>=150 then dT=0;c5.pause(1)end end
local function dg(h,m)local k=#bQ;if bQ[k-1]~=h or bQ[k]~=m then aa(h,m)end end
local function ae(g)if fD>2500 then fD=0;c5.pause(8)end
local ge,gV,kw,f8,kx,jQ=ge,gV,kw,f8,kx,jQ
local bv=false
local fE,f6=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local eB,e7=fE,f6
fE,f6=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local b1,b5=fE-eB,f6-e7
local k,A=b1<0 and-b1 or b1,b5<0 and-b5 or b5
if A>k then k=A end
fD=fD+k+2
local qH=f==3 and 0 or 1
if e7<f8 and f6<f8 or e7>jQ and f6>jQ or eB<kw and fE<kw or eB>kx and fE>kx then
bv=false
elseif eB<kw or fE<kw or eB>kx or fE>kx or e7<f8 or f6<f8 or e7>jQ or f6>jQ then
local dh,dp=k>0 and b1/k or 0,k>0 and b5/k or 0
local h6,g6=eB,e7
for p=qH,k do
local h,m=(eB+dh*p+0.5)//1|0,(e7+dp*p+0.5)//1|0
local r,d3=0,0
local c7=h>=kw and h<=kx and m>=f8 and m<=jQ
if c7 then r=(m-f8)*i3+h//gR;d3=1<<(h%gR);c7=ge[r]&d3==0 end
if c7 then
if not bv then eJ(h,m);bv=true end
gV[r]=gV[r]|d3
elseif bv then dg(h6,g6);bv=false end
h6,g6=h,m
end
elseif b1==0 then
local bY=b5<0 and-1 or 1
local d3,sL=1<<(eB%gR),bY*i3
local r=(e7+bY*qH-f8)*i3+eB//gR
for p=qH,k do
if ge[r]&d3==0 then
if not bv then eJ(eB,e7+bY*p);bv=true end
gV[r]=gV[r]|d3
elseif bv then dg(eB,e7+bY*(p-1));bv=false end
r=r+sL
end
else
local dh,dp=b1/k,b5/k
local an,hY=eB+0.5,e7-f8+0.5
for p=qH,k do
local h,m=(an+dh*p)//1|0,(hY+dp*p)//1|0
local r,d3=m*i3+h//gR,1<<(h%gR)if ge[r]&d3==0 then
if not bv then eJ(h,m+f8);bv=true end
gV[r]=gV[r]|d3
elseif bv then dg((an+dh*(p-1))//1|0,((hY+dp*(p-1))//1|0)+f8);bv=false end
end
end
if bv then dg(fE,f6)end
end
end
aq.path=ae
local function ay(c)local g={}for f=1,#c,3 do g[#g+1],g[#g+2]=_(c[f],c[f+1],c[f+2])end
ae(g)end
aq.line=ay
local function fh(c)local g={}for f=1,#c,3 do g[#g+1],g[#g+2]=_(c[f],c[f+1],c[f+2])end
dZ(g)end
aq.cover=fh
local function jh(b4,ch,ba,a7,bb,bp,b1,b5,bY)if aq.lod>0 then bY=bY+aq.lod end
local dY=N(math.abs(ba-b4),math.abs(a7-ch),math.abs(bb-b1))
local k=aV(dY/bY)if k<1 then return end
local g,b9={},false
for f=1,k do
local c=f/(k+1)local bj,aE,cV,cW=b4+(ba-b4)*c,ch+(a7-ch)*c,b1+(bb-b1)*c,b5+(bp-b5)*c
if b9 then bj,aE,cV,cW=cV,cW,bj,aE end
b9=not b9
g[#g+1]=bj;g[#g+1]=aE;g[#g+1]=cV;g[#g+1]=cW
end
ae(g)end
aq.hatch=jh
local function lQ(i,e,o,v,bY)local b4,ch=_(i[1],i[2],i[3]);local ba,a7=_(e[1],e[2],e[3]);local bb,bp=_(o[1],o[2],o[3]);local b1,b5=_(v[1],v[2],v[3])jh(b4,ch,ba,a7,bb,bp,b1,b5,bY)end
local function GW(b4,ch,ba,a7,H,b,k,r)
local g={}local dY=ba-b4
for f=1,k do
local o=b4+dY*f/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=ch+(a7-ch)*(h-b4)/dY-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=ch+(a7-ch)*(h-b4)/dY-H end
end
if#g>=4 then ae(g)end
end
local function c0(aY,bT,aK,aZ,fR,d2,D)D=D or{}local h6,g6=_(aY,aZ,fR);local g7,cJ=_(aK,aZ,fR);local gJ,nd=_(aK,bT,fR)local b=d2-fR
local x=D.fl or 1
local sV=b/x
local GS=N(2,L(D.wh or 5,aV(sV*0.5)))if(D.nl or 0)>0 then for f=0,x-1 do GW(h6,g6,g7,cJ,f*sV+sV*0.32,GS,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then jh(g7,cJ,gJ,nd,gJ,nd-b,g7,cJ-b,D.dark or 3)end
ay({aY,aZ,fR,aK,aZ,fR,aK,bT,fR,aK,bT,d2,aK,aZ,d2,aK,aZ,fR,aK,aZ,d2,aY,aZ,d2,aY,aZ,fR})fh({aY,aZ,fR,aK,aZ,fR,aK,bT,fR,aK,bT,d2,aK,aZ,d2,aY,aZ,d2})end
aq.walls=c0
local function iE(aY,bT,aK,aZ,H,fM)
fM=fM or 0.06
ay({aY,aZ,H,aY,bT,H,aK,bT,H,aK,aZ,H,aY,aZ,H})if fM>0 then ay({aY+fM,aZ-fM,H,aY+fM,bT+fM,H,aK-fM,bT+fM,H,aK-fM,aZ-fM,H,aY+fM,aZ-fM,H})end
fh({aY,aZ,H,aY,bT,H,aK,bT,H,aK,aZ,H})end
aq.flat=iE
local function hZ(aY,bT,aK,aZ,H,l,sa,bY)
local u=0.035
aY,bT,aK,aZ=aY-u,bT-u,aK+u,aZ+u
bY=bY or 3
if sa=='v'then
local A=(aY+aK)/2
lQ({aK,aZ,H},{aK,bT,H},{A,bT,H+l},{A,aZ,H+l},N(2,bY-1))ay({aY,aZ,H,aK,aZ,H,A,aZ,H+l,aY,aZ,H,A,aZ,H+l,A,bT,H+l,aK,bT,H,aK,aZ,H})fh({aY,aZ,H,aK,aZ,H,aK,bT,H,A,bT,H+l,A,aZ,H+l})
else
local A=(bT+aZ)/2
lQ({aY,aZ,H},{aK,aZ,H},{aK,A,H+l},{aY,A,H+l},bY+2)lQ({aK,aZ,H},{aK,bT,H},{aK,A,H+l},{aK,A,H+l},2)ay({aK,bT,H,aK,aZ,H,aK,A,H+l,aK,bT,H,aK,aZ,H,aY,aZ,H,aY,A,H+l,aK,A,H+l})fh({aY,aZ,H,aK,aZ,H,aK,bT,H,aK,A,H+l,aY,A,H+l})
end
end
aq.gable=hZ
local function gc(aY,bT,aK,aZ,H,l,bY)local u=0.035
aY,bT,aK,aZ=aY-u,bT-u,aK+u,aZ+u
local mD,mE=aK-aY,aZ-bT
local i,e,o,v
if mD>=mE then i,e,o,v=aY+mE/2,bT+mE/2,aK-mE/2,bT+mE/2 else i,e,o,v=aY+mD/2,aZ-mD/2,aY+mD/2,bT+mD/2 end
bY=bY or 3
local qy,ka={i,e,H+l},{o,v,H+l}if mD>=mE then
lQ({aY,aZ,H},{aK,aZ,H},ka,qy,bY+2);lQ({aK,aZ,H},{aK,bT,H},ka,ka,2)ay({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,aK,aZ,H,o,v,H+l,i,e,H+l,aY,aZ,H})fh({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l})else
lQ({aY,aZ,H},{aK,aZ,H},qy,qy,bY+2);lQ({aK,aZ,H},{aK,bT,H},ka,qy,2)
ay({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l,aK,aZ,H,i,e,H+l,aY,aZ,H})fh({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l})end
end
aq.hip=gc
local function Fu(aC,y,l,fN,fR,d2,bN,pI)local h,m=_(aC,y,0)local f=kO/e1
local g={}local function v_(bb,bp,jA,a_,au,k)for p=0,k do local i=a_+(au-a_)*p/k;g[#g+1]=bb+jA*math.cos(i);g[#g+1]=bp+jA*f*math.sin(i)end end
local k=l>=7 and 8 or 4
if bN=='dome'or bN=='cone'then
local p={}local b=bN=='dome'and fN or fN*2
if bN=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fN*math.cos(i);p[#p+1]=m-d2-b*math.sin(i)end
else p={h-fN-1,m-d2,h,m-d2-b,h+fN+1,m-d2}end
for B=1,L(4,aV(fN/2))do local i=B/(aV(fN/2)+1);local c=bN=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fN*i;p[#p+1]=m-d2+1;p[#p+1]=h+fN*i;p[#p+1]=m-d2-b*c;p[#p+1]=h+fN*i;p[#p+1]=m-d2+1 end
ae(p)local A={}if bN=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fN*math.cos(i);A[#A+1]=m-d2-b*math.sin(i)end else A={h-fN-1,m-d2,h,m-d2-b,h+fN+1,m-d2}end
dZ(A)else
v_(h,m-d2,fN,0,2*math.pi,2*k);ae(g);dZ(g);g={}end
if(pI or 2)>0 and l>=2 then
local p,b9={},false
local i=l*0.25
while i<l do
local c=i/l
local bf=(1-c*c)^0.5*f
local bj,aE,cV,cW=h+i,m-fR+l*bf,h+fN*c,m-d2+fN*bf
if b9 then bj,aE,cV,cW=cV,cW,bj,aE end
b9=not b9
p[#p+1]=bj;p[#p+1]=aE;p[#p+1]=cV;p[#p+1]=cW
i=i+(pI or 2)+aq.lod
end
if#p>=4 then ae(p)end
end
g={h-fN,m-d2}v_(h,m-fR,l,math.pi,0,k)g[#g+1]=h+fN;g[#g+1]=m-d2
ae(g);dZ(g)end
aq.round=Fu
local function pL(aC,y,l,Eb)local h,m=_(aC,y,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*kO/e1*math.sin(i)end
ae(g);if Eb then dZ(g)end
end
aq.disc=pL
local function bh(aC,y,n,mG)local h,m=_(aC,y,0)if mG then
local g,r={},n*0.36
for p=0,3 do
local bf=m-n+n*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bf;g[#g+1]=h-i;g[#g+1]=bf+n*0.2;g[#g+1]=h+i;g[#g+1]=bf+n*0.2
g[#g+1]=h+1;g[#g+1]=bf+n*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bf+n*0.13
end
g[#g+1]=h;g[#g+1]=m-2;g[#g+1]=h;g[#g+1]=m
ae(g);dZ({h,m-n,h-r,m-2,h+r,m-2})
else
local l=n*0.36
local bp=m-n*0.62
local g,A={h,m,h,bp+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+aV(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bp+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bf=bp+l*0.75-p
local iF=N(0,l*l-(bf-bp)*(bf-bp))^0.5
local i,e=h+iF*0.1,h+iF*0.9
if aV(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bf;g[#g+1]=e;g[#g+1]=bf
p=p+2+aq.lod
end
ae(g);dZ(A);dZ({h-1,m,h+1,m,h+1,bp,h-1,bp})end
end
aq.tree=bh
function aq.flag(aC,y,H,b)
local h,m=_(aC,y,H)ae({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
function aq.cross(aC,y,H,n)local h,m=_(aC,y,H)ae({h,m,h,m-n,h,m-n*0.65,h-n*0.3,m-n*0.65,h+n*0.3,m-n*0.65})end
function aq.redcross(aC,y,H,n)local h,m=_(aC,y,H)local i=n/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=m+p;g[#g+1]=h+i-2;g[#g+1]=m+p end
ae(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=m-i+2;g[#g+1]=h+p;g[#g+1]=m+i-2 end
ae(g)g={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}ae(g);dZ(g)end
function aq.smoke(aC,y,H,n)
local h,m=_(aC,y,H)local g={}for p=0,3 do
local bb,bp,l=h+3+p*n*0.9,m-3-p*n*0.55,2+p*1.3
for i=0,5 do g[#g+1]=bb-l*math.cos(i*1.05);g[#g+1]=bp-l*math.sin(i*1.05)end
end
ae(g)end
function aq.car(aC,y,BW)local h,m=_(aC,y,0)local f=kO/e1*(BW and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=m+i*f-p;g[#g+1]=h+e;g[#g+1]=m+e*f-p end
ae(g)ae({h-3,m-3*f-4,h-2,m-2*f-6,h+2,m+2*f-6,h+3,m+3*f-4})dZ({h-5,m-5*f-4,h+5,m+5*f-4,h+5,m+5*f,h-5,m-5*f})end
local G1,F_,uE=string.byte,string.pack,table.unpack
local md,cn={},{}function aq.pack(g)local k=#g
local x=md[k]if not x then x='>'..string.rep('I2',k);md[k]=x end
for f=1,k do
local y=math.floor(g[f]+0.5)+1024
cn[f]=y<0 and 0 or y>65535 and 65535 or y
end
return F_(x,uE(cn,1,k))end
local Gb,Gr=string.unpack,table.pack
function aq.unpack(n)local k=#n//2
local x=md[k]if not x then x='>'..string.rep('I2',k);md[k]=x end
local g=Gr(Gb(x,n))g[k+1],g.n=nil,nil
for B=1,k do g[B]=g[B]-1024 end
return g,k
end
function aq.show(t,F)for f=1,#F do
local g,k=F[f],nil
if type(g)=='string'then g,k=aq.unpack(g)else k=#g end
if k>=4 then t:polyline(g)elseif k==2 then t:line(g[1],g[2],g[1],g[2])end
end
end
function aq.tidy(c_)c_=c_ or 18
local ko=13
local fp,k=aq.out,0
for C,g in ipairs(fp)do
local dY=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
dY=dY+(i>e and i or e);if dY>=3 then break end
end
if dY>=3 then k=k+1;fp[k]=g end
end
for j=#fp,k+1,-1 do fp[j]=nil end
aq.out,ge,T,aB,bQ={},{},{},{},nil
local kK={}local function cC(h,m,y)local I=(m//ko)*64+h//ko;local o=kK[I];if not o then o={};kK[I]=o end;o[#o+1]=y end
for f=1,k do local g=fp[f];cC(g[1],g[2],f);cC(g[#g-1],g[#g],-f)end
local function GJ(eB,e7,fE,f6,v)if v<=2 then return true end
local tF=0
local gV=gV
local dh,dp=(fE-eB)/v,(f6-e7)/v
local an,hY=eB+0.5,e7-f8+0.5
for p=1,v-1 do
local h=(an+dh*p)//1|0
if gV[((hY+dp*p)//1|0)*i3+h//gR]>>h%gR&1==0 then tF=tF+1;if tF>1 then return false end end
end
return true
end
local function Eq(h,m)local ar,cS=nil,c_+1
local bb,bp=h//ko,m//ko
for ef=0,2 do
for kM=bp-ef,bp+ef do for kL=bb-ef,bb+ef do
if ef==0 or kM==bp-ef or kM==bp+ef or kL==bb-ef or kL==bb+ef then
local o=kK[kM*64+kL]if o then
for B=#o,1,-1 do
local y=o[B]local f=y<0 and-y or y
if not fp[f]then o[B]=o[#o];o[#o]=nil
else
local g=fp[f]local cx,bC=g[1],g[2]if y<0 then cx,bC=g[#g-1],g[#g]end
local v=N(math.abs(cx-h),math.abs(bC-m))if v<cS and GJ(h,m,cx,bC,v)then ar,cS=y,v end
end
end
end
end
end end
if ar and cS<=ef*ko then break end
end
return ar
end
local ct,lZ={},0
local bQ
local uH=0
local function aa(h,m)if#bQ>=112 then local i,e=bQ[#bQ-1],bQ[#bQ];bQ={i,e};ct[#ct+1]=bQ end
if bQ[#bQ-1]~=h or bQ[#bQ]~=m then bQ[#bQ+1]=h;bQ[#bQ+1]=m end
end
for n=1,k do
if fp[n]then
bQ={};ct[#ct+1]=bQ
local y=n
while y do
local f=y<0 and-y or y
local g=fp[f]fp[f]=false
if y>0 then
if#bQ+#g<=112 then
local k,a_=#bQ,1
if k>0 and bQ[k-1]==g[1]and bQ[k]==g[2]then a_=3 end
table.move(g,a_,#g,k+1,bQ)else for B=1,#g,2 do aa(g[B],g[B+1])end end
else for B=#g-1,1,-2 do aa(g[B],g[B+1])end end
uH=uH+1;if uH%25==0 then c5.pause(8)end
y=Eq(bQ[#bQ-1],bQ[#bQ])end
while lZ<#ct do
lZ=lZ+1
ct[lZ]=aq.pack(ct[lZ])end
end
end
aq.out=ct
ge,gV={},{}return ct
end
end
do
local a=Sim
local aq,af,w,bX,a5=a.Iso,a.K,a.Town,a.W,a.hash
local aV,L,N=math.floor,math.min,math.max
local function aS(y)return aV(y+0.5)end
local V=a.clamp
local c0,iE,hZ,gc,eR,bh,ay,fh,_=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local er=6
local hn,iX,rz,lg,nA,rA=40,30,240,130,526,165
local di={cache=nil}a.TownArt=di
local function ek(aC,y,r,v,b,l,sa,tO)hZ(aC,y,aC+r,y+v,b,l,sa);c0(aC,y,aC+r,y+v,0,b,{nl=tO or 2,wh=4})end
local function eA(aY,bT,aK,aZ,b,Dc,tO,r)iE(aY,bT,aK,aZ,b);c0(aY,bT,aK,aZ,0,b,{nl=tO,fl=Dc,w=r or 2})end
local function Ct(aY,aZ,aK,fR,d2,k)local c={}for f=0,k-1 do
local aC=aY+(aK-aY)*(f+0.5)/k
local h,m=_(aC,aZ,0)for p=0,2 do local i,e=m-fR,m-d2;if p%2==1 then i,e=e,i end;c[#c+1]=h-1+p;c[#c+1]=i;c[#c+1]=h-1+p;c[#c+1]=e end
if f<k-1 then local cV,cW=_(aY+(aK-aY)*(f+1.5)/k,aZ,0);c[#c+1]=h+1;c[#c+1]=m-d2;c[#c+1]=cV-1;c[#c+1]=cW-d2;c[#c+1]=cV-1;c[#c+1]=cW-fR end
end
aq.path(c)end
local function oO(aY,bT,aK,aZ,b,l,k)hZ(aY,bT,aK,aZ,b,l,'v',3)Ct(aY+0.02,aZ,aK-0.02,1,b-1,k)c0(aY,bT,aK,aZ,0,b,{})ay({aY-0.04,aZ+0.05,0,aK+0.04,aZ+0.05,0,aK+0.04,bT,0})end
local function lv(aY,bT,aK,aZ)local c={}
local function fn(i,e,o,v,k)for f=0,k do local p=f/k;local aC,y=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do c[#c+1]=aC;c[#c+1]=y;c[#c+1]=H end end end
fn(aY,aZ,aK,aZ,7);fn(aK,aZ,aK,bT,7)ay(c)end
local function mt(aY,bT,aK,aZ,k)local c={}for f=0,k do local aC=aY+(aK-aY)*f/k;local i,e=bT,aZ;if f%2==1 then i,e=e,i end;for C,r in ipairs({aC,i,0,aC,e,0})do c[#c+1]=r end end
ay(c)end
local function lR(y)local c={}for f=0,10 do local aC=f/10;for C,r in ipairs({aC,y-0.03,0,aC,y+0.07,0,aC,y+0.04,0,L(1,aC+0.1),y+0.04,0,L(1,aC+0.1),y,0,aC,y,0,aC,y-0.03,0})do c[#c+1]=r end end
ay(c)end
local function l3(aY,aK,y,b,f4)iE(aY,y-0.05,aK,y+0.05,b,0);c0(aY,y-0.05,aK,y+0.05,1,b,{nl=f4,wh=3,dark=2})end
local function r9(aY,aK,y,H)local c={}for f=0,6 do local aC=aY+(aK-aY)*f/6;for C,r in ipairs(f%2==0 and{aC,y,H,aC,y+0.1,H-4}or{aC,y+0.1,H-4,aC,y,H})do c[#c+1]=r end end
for C,r in ipairs({aK,y+0.1,H-4,aY,y+0.1,H-4,aY,y,H,aK,y,H})do c[#c+1]=r end
ay(c);fh({aY,y,H,aK,y,H,aK,y+0.1,H-4,aY,y+0.1,H-4})
end
local function nZ(aC,y,b)local h,m=_(aC,y,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
local function gW()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
local aH={}aH[1]=function(n)bh(0.86,0.86,13);bh(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gc(0.14,0.2,0.86,0.58,17,8);nZ(0.5,0.58,7);c0(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
aH[2]=function()aq.flag(0.42,0.42,40,10);eR(0.42,0.42,9,9,20,29,'dome')
oO(0.3,0.5,0.56,0.8,15,7,4)eA(0.1,0.16,0.88,0.6,18,2,8);bh(0.85,0.85,13);bh(0.1,0.9,12);return 46
end
aH[3]=function()aq.redcross(0.42,0.34,46,13)eA(0.52,0.54,0.88,0.84,13,1,3);eA(0.14,0.16,0.74,0.54,36,4,6);aq.car(0.3,0.8,true);bh(0.12,0.78,11);return 56
end
aH[22]=function()aq.redcross(0.4,0.4,30,11);eA(0.16,0.2,0.7,0.62,21,2,5);bh(0.84,0.7,15);bh(0.8,0.88,12);bh(0.4,0.86,10);return 40 end
aH[23]=function()ek(0.12,0.18,0.6,0.36,15,10,'u',5);bh(0.84,0.36,15);bh(0.86,0.66,14);ay({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lv(0.08,0.1,0.94,0.92);return 34 end
aH[4]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)iE(0.16,0.18,0.76,0.66,22);nZ(0.46,0.66,8)c0(0.16,0.18,0.76,0.66,18,22,{dark=1});c0(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
aH[5]=function()iE(0.14,0.56,0.86,0.8,11,0);l3(0.2,0.5,0.7,7,5);l3(0.55,0.85,0.7,7,5)
ay({0.16,0.8,0,0.16,0.8,11});ay({0.5,0.8,0,0.5,0.8,11});ay({0.84,0.8,0,0.84,0.8,11})eA(0.14,0.16,0.6,0.4,14,1,5,3);bh(0.8,0.28,14);return 24
end
aH[6]=function()l3(0.02,0.3,0.84,9,4);l3(0.34,0.62,0.84,9,4);l3(0.66,0.9,0.84,10,2);lR(0.84)
local h,m=_(0.5,0.56,33)gc(0.4,0.36,0.6,0.56,40,12);aq.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});c0(0.4,0.36,0.6,0.56,14,40,{})gc(0.08,0.28,0.92,0.58,14,8);c0(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
aH[7]=function()l3(0.3,0.62,0.8,8,0);l3(0.64,0.86,0.8,12,1);lR(0.8);ek(0.12,0.14,0.34,0.46,13,8,'v',1);ek(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
aH[8]=function()for f=2,0,-1 do eA(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
ay({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});ay({0.55,0.6,34,0.55,0.6,18})
ek(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
aH[9]=function(n)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bh(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if n%2==0 then
local h,m=_(0.5,0.5,34);aq.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});eR(0.5,0.5,3,3,8,34)
else eR(0.5,0.5,4,1,8,44)end
eA(0.4,0.4,0.6,0.6,8,1,0);aq.disc(0.5,0.5,17);aq.disc(0.5,0.5,24)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bh(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
aH[10]=function()
local h,m=_(0.44,0.68,13);aq.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})gc(0.16,0.22,0.74,0.66,20,9);c0(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bh(0.86,0.56,14);bh(0.6,0.88,11);return 36
end
aH[20]=function(n,cX)local b=cX>=1950 and 52 or 34;eA(0.24,0.22,0.68,0.64,b,aV(b/7),5);eA(0.16,0.2,0.86,0.8,8,1,7);return b+6 end
aH[11]=function()gc(0.66,0.24,0.84,0.42,42,9);c0(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})iE(0.12,0.26,0.64,0.68,17);for f=0,2 do local aY,aK=0.16+f*0.16,0.27+f*0.16;ay({aY,0.68,0,aY,0.68,11,aK,0.68,11,aK,0.68,0,aY,0.68,4,aK,0.68,4,aK,0.68,8,aY,0.68,8})end
c0(0.12,0.26,0.64,0.68,0,17,{});aq.car(0.46,0.88,true);return 54
end
aH[12]=function()oO(0.2,0.14,0.8,0.7,19,12,6);bh(0.12,0.88,11);bh(0.9,0.82,12);return 38 end
aH[13]=function(n,C,C,cs)if not cs then aq.smoke(0.2,0.2,60,8);aq.smoke(0.4,0.2,50,7)end
eR(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aY,aK=0.08+f*0.17,0.25+f*0.17
ay({aY,0.84,14,aY,0.84,23,aK,0.84,14,aK,0.38,14,aY,0.38,23,aY,0.84,23})local i,e={_(aY,0.84,23)},{_(aY,0.38,23)};local o,v={_(aK,0.38,14)},{_(aK,0.84,14)}aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fh({aY,0.84,14,aY,0.84,23,aY,0.38,23,aK,0.38,14,aK,0.84,14})
end
c0(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eR(0.2,0.2,4,3,0,60);eR(0.4,0.2,4,3,0,50);lv(0.04,0.04,0.96,0.95);return 62
end
aH[14]=function()local h,m=_(0.56,0.7,0)aq.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
aq.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})aq.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});aq.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
ay({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do ay({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
ek(0.14,0.1,0.42,0.34,10,10,'v',0);eR(0.78,0.26,3,3,0,22);return 30
end
aH[15]=function(C,C,C,cs)if not cs then aq.smoke(0.74,0.6,38,9)end
eR(0.74,0.64,14,9,0,36);eR(0.3,0.72,14,9,0,34)eA(0.16,0.14,0.7,0.4,20,2,6);eR(0.84,0.2,3,2,0,54);return 56
end
aH[16]=function()eR(0.48,0.48,11,13,26,40,'cone')ay({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});eR(0.48,0.48,3,3,0,26)
ek(0.1,0.16,0.26,0.24,8,6,'u',1);bh(0.84,0.82,12);bh(0.14,0.82,13);return 68
end
aH[17]=function()for C,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=_(o[1],o[2],5);aq.path({h-13,m,h+13,m,h,m-8,h,m+8});eR(o[1],o[2],15,15,0,5)end;ek(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
aH[18]=function(n)for C,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=_(o[1],o[2],0);local l=o[3]local c={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}aq.path(c);for f=0,4 do local i=h-l*0.6+f*l*0.3;aq.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
aq.mark(c)end
return 18
end
aH[19]=function(n)local b=n%3==0 and 24 or 15
r9(0.18,0.68,0.64,11)if b>20 then iE(0.16,0.22,0.7,0.64,b)else gc(0.16,0.22,0.7,0.64,b,8)end
if b>20 then c0(0.16,0.22,0.7,0.64,12,b,{nl=5,wh=5})end
c0(0.16,0.22,0.7,0.64,0,L(b,12),{nl=3,w=5,wh=4});if b<=20 then c0(0.16,0.22,0.7,0.64,12,b,{})end
bh(0.86,0.5,12);bh(0.5,0.9,10);return b+10
end
aH[21]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do hZ(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);ay({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});ay({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});eA(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
aH.hall=function(n)aq.flag(0.46,0.5,70,12);gc(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);aq.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})c0(0.37,0.42,0.57,0.62,10,46,{});gc(0.1,0.2,0.88,0.6,20,9)c0(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bh(0.14,0.86,11);bh(0.86,0.84,12);return 82
end
aH.flat=function(n)eA(0.18,0.22,0.82,0.54,60,9,7);bh(0.3,0.8,12);bh(0.7,0.82,13);aq.car(0.5,0.94,n%2==0);return 62 end
aH.bc=function(n)eA(0.3,0.24,0.66,0.58,76,12,6,3);eA(0.16,0.18,0.86,0.76,9,1,8);ay({0.48,0.4,76,0.48,0.4,92});aq.car(0.5,0.94,n%2==0);return 92 end
aH.sq=function()for f=0,3 do local i=0.8+f*1.57;bh(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;aq.disc(0.5,0.5,9);aq.disc(0.5,0.5,19);return 24 end
aH.bank=function()oO(0.22,0.2,0.78,0.72,22,10,5);aq.car(0.5,0.92,true);return 40 end
aH.club=function(n)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
eA(0.14,0.2,0.74,0.64,18,1,0);nZ(0.42,0.64,9);bh(0.88,0.7,13);return 34
end
aH.church=function(n)bh(0.86,0.86,14);bh(0.9,0.5,13)if n%2==0 then aq.cross(0.3,0.66,56,11);eR(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gc(0.2,0.56,0.4,0.76,38,28,2)end
c0(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});hZ(0.34,0.2,0.7,0.72,17,14,'v',3);c0(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
aH.park=function(n)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bh(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);aq.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});aq.path({h-10,m+2,h-4,m+3})aq.disc(0.52,0.56,15,true);aq.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bh(o[1],o[2],o[3])end
return 26
end
local function km(n,Gk)local R={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(R)do if not(Gk and(f+n)%2==0 or aq.lod>0 and f%3==2)then bh(o[1],o[2],15+(n*7+f*5)%7,(n+f*3)%5<3)end end
return 26
end
local function eS(n)local b=n%3
if b==0 then mt(0.1,0.1,0.9,0.9,9)elseif b==1 then local c={};for f=0,9 do local y=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,y,0,e,y,0})do c[#c+1]=r end end;ay(c)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eR(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function nc(n)local function rk(aY,bT,aK,aZ,k,pI)local c,A={aY,bT,0},{}for f=0,k do local p=f/k;local H=f%2==0 and 15-(n+f)%3*3 or 5+(n+f)%4*2;for C,r in ipairs({aY+(aK-aY)*p,bT+(aZ-bT)*p,H})do c[#c+1]=r end end
for C,r in ipairs({aK,aZ,0,aY,bT,0})do c[#c+1]=r end
ay(c)if pI then local i,e,o,v={_(aY,bT,0)},{_(aK,aZ,0)},{_(aK,aZ,8)},{_(aY,bT,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fh(c)end
for f=0,3 do local h,m=_(0.2+f*0.2,0.84+(f%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
rk(0.2,0.66,0.72,0.66,4);rk(0.72,0.66,0.72,0.2,3,true)ay({0.3,0.3,0,0.6,0.5,16});rk(0.2,0.2,0.2,0.62,3);rk(0.2,0.2,0.72,0.2,4)return 24
end
local function Al(n)for f=0,3 do local h,m=_(0.25+(f*37+n*13)%50/100,0.25+(f*23+n*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
local function k9(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.7-f*0.22+(n+f)%3*0.1,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
local function f5()ay({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ay({0.3,0.3,55,0.3,0.3,34})
c0(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do ay({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
ay({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ay({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);aq.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
local function GY()aq.smoke(0.8,0.3,40,7);eR(0.8,0.3,3,2,0,40);hZ(0.1,0.16,0.4,0.84,13,9,'v');c0(0.1,0.16,0.4,0.84,0,13,{nl=2});hZ(0.42,0.4,0.72,0.84,13,9,'v');c0(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function xv(aC,y,l)
local h,m=_(aC,y,0)local c={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}aq.path(c);for f=0,4 do local i=h-l*0.6+f*l*0.3;aq.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
aq.mark(c)end
local cc={hut=function(n,C,C,C,y)
if y==2 then bh(0.84,0.72,15,true);ek(0.16,0.2,0.44,0.4,11,10,'v',2);mt(0.14,0.72,0.56,0.9,6);mt(0.66,0.14,0.92,0.5,4);return 28
elseif y==3 then ek(0.4,0.3,0.46,0.36,11,10,'u',2);ek(0.12,0.62,0.22,0.22,7,6,'v',0);bh(0.84,0.84,12);lv(0.08,0.08,0.94,0.94);return 26
elseif y==4 then bh(0.2,0.3,16);bh(0.8,0.8,13,true);ek(0.4,0.36,0.3,0.3,8,8,n%2==0 and'u'or'v',1);return 24
elseif y==5 then bh(0.84,0.3,14);ek(0.2,0.2,0.46,0.4,12,10,'v',2);iE(0.2,0.6,0.66,0.8,7);for f=0,3 do ay({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;ay({0.66,0.6,0,0.66,0.6,7});return 28 end
bh(0.18,0.8,13);ek(0.28,0.24,0.5,0.4,12,11,n%2==0 and'u'or'v',3);lv(0.1,0.12,0.92,0.92);return 28
end,house=function(n,C,C,C,y)if y==2 then
eR(0.3,0.34,2,2,0,30);gc(0.16,0.2,0.7,0.66,15,9);c0(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bh(0.86,0.84,13);lv(0.08,0.08,0.94,0.94);return 30
elseif y==3 then
ek(0.2,0.22,0.46,0.44,12,18,'v',2);ay({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bh(0.84,0.3,14);mt(0.6,0.72,0.92,0.92,4);return 34
elseif y==4 then ek(0.52,0.5,0.34,0.32,9,9,'u',2);ek(0.14,0.16,0.34,0.34,10,9,'v',1);bh(0.8,0.26,14);bh(0.24,0.78,12);return 28 end
bh(0.84,0.72,15);ek(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);mt(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(n,C,C,C,y)if y==2 then
hZ(0.08,0.3,0.92,0.6,9,7,'u',6);c0(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});ay({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif y==3 then eA(0.16,0.24,0.8,0.6,20,2,5);c0(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bh(0.3,0.84,12);bh(0.7,0.86,11);return 26
elseif y==4 then
hZ(0.2,0.22,0.74,0.62,20,10,'v');c0(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})ay({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bh(0.88,0.8,11);return 32 end
for f=2,0,-1 do ek(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bh(0.36,0.84,10);bh(0.74,0.86,11);return 30
end,tenement=function(n,C,C,C,y)if y==2 then eA(0.14,0.2,0.84,0.5,34,4,8);c0(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eR(0.3,0.3,2,2,34,42);eR(0.7,0.3,2,2,34,42);bh(0.5,0.8,13);return 44
elseif y==3 then
eA(0.12,0.14,0.4,0.86,30,4,3);eA(0.4,0.14,0.88,0.4,30,4,6);bh(0.66,0.66,14);bh(0.8,0.84,11);return 34
elseif y==4 then
hZ(0.16,0.22,0.82,0.52,30,9,'u',5);c0(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bh(0.3,0.8,12);return 42 end
eA(0.14,0.2,0.84,0.5,32,4,8);bh(0.3,0.76,13);bh(0.62,0.8,14);return 36
end,block=function(n,C,C,C,y)if y==2 then eA(0.3,0.3,0.7,0.66,78,12,4);bh(0.84,0.8,12);bh(0.16,0.86,13);aq.car(0.5,0.95,n%2==0);return 80
elseif y==3 then eA(0.06,0.3,0.94,0.54,40,6,11);bh(0.3,0.8,12);bh(0.7,0.84,13);aq.car(0.5,0.95,true);return 42 end
eA(0.2,0.24,0.8,0.56,54,8,7);bh(0.84,0.8,12);bh(0.5,0.86,13);aq.car(0.5,0.95,n%2==0);return 56
end,farm=function(n)bh(0.86,0.2,13);mt(0.5,0.5,0.92,0.92,7);ek(0.1,0.56,0.3,0.3,8,8,'u',1);ek(0.14,0.14,0.4,0.3,11,9,'v',2);lv(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.86-f*0.04,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=_(0.7,0.66,0);aq.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})ay({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});ay({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
ek(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(n)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
aq.smoke(0.2,0.2,30,6);eR(0.2,0.2,3,2,0,30);hZ(0.1,0.28,0.76,0.52,12,9,'u',4);c0(0.1,0.28,0.76,0.52,0,12,{nl=0});bh(0.2,0.86,13,true);return 34
end,mine=function(n)xv(0.68,0.72,17);xv(0.3,0.8,12)ay({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})ay({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})ek(0.62,0.14,0.28,0.3,14,8,'v',1);ek(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=GY,factory=function(n,m,o,cs)return aH[13](n,m,o,cs)end,plant=function(n,m,o,cs)return aH[15](n,m,o,cs)end,market=function()return aH[21]()end,shop=function(n)return aH[19](n)end,store=function(n,m)return aH[20](n,m)end,
tavern=function(n)r9(0.2,0.62,0.62,10);gc(0.16,0.2,0.7,0.6,14,9);c0(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bh(0.86,0.36,13);return 26 end,cafe=function(n)r9(0.18,0.7,0.66,10);iE(0.16,0.22,0.72,0.64,14);c0(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do aq.disc(0.3+f*0.2,0.86,4)end;bh(0.88,0.5,12);return 24 end,
restaurant=function(n)return aH.club(n)end,inn=function(n)ek(0.56,0.5,0.32,0.34,11,9,'u',2);gc(0.12,0.16,0.6,0.46,22,9);c0(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lv(0.08,0.08,0.94,0.94);return 34 end,bank=function()return aH.bank()end,
bath=function(n)aq.smoke(0.72,0.3,30,7);eR(0.72,0.3,3,2,0,30);ek(0.14,0.24,0.5,0.42,11,9,'u',2);eR(0.8,0.74,7,7,0,8);bh(0.2,0.86,12);return 34 end,church=function(n)return aH.church(n)end,club=function(n)aq.flag(0.4,0.4,22,12);gc(0.14,0.2,0.78,0.62,16,9);nZ(0.46,0.62,8);c0(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bh(0.88,0.8,13);return 34 end,
cinema=function(n)return aH.club(n)end,theatre=function()return aH[12]()end,library=function()oO(0.3,0.5,0.62,0.74,13,6,3);eA(0.16,0.18,0.8,0.52,18,2,6);bh(0.86,0.84,13);bh(0.14,0.86,12);return 30 end,stadium=function()aq.disc(0.5,0.5,34);aq.disc(0.5,0.5,26);aq.disc(0.5,0.5,16)
ay({0.5,0.26,0,0.5,0.74,0});aq.flag(0.14,0.14,0,16);aq.flag(0.86,0.14,0,16);return 18
end,park=function(n)return aH.park(n)end,school=function(n)return aH[1](n)end,college=function(n)aq.smoke(0.8,0.26,34,6);eR(0.8,0.26,3,2,0,34);iE(0.12,0.2,0.7,0.6,24);nZ(0.42,0.6,8);c0(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bh(0.84,0.8,13);return 40 end,
university=function()return aH[2]()end,clinic=function()return aH[22]()end,hospital=function()return aH[3]()end,pharmacy=function(n)aq.redcross(0.44,0.42,22,8);gc(0.2,0.24,0.68,0.6,14,8);c0(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bh(0.86,0.6,13);bh(0.3,0.88,11);return 32 end,
townhall=function(n)return aH.hall(n)end,post=function()return aH[10]()end,police=function()return aH[4]()end,fire=function()return aH[11]()end,court=function()aq.flag(0.5,0.44,30,12);oO(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(n)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});eA(0.16,0.2,0.74,0.64,24,3,6);bh(0.88,0.76,12);return 36 end,
station=function()return aH[6]()end,depot=function()return aH[5]()end,port=function(n)for f=0,3 do local h,m=_(0.2+f*0.2,0.92,0);aq.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=_(0.6,0.78,0);aq.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});aq.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});aq.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
ay({0.06,0.66,0,0.94,0.66,0});for f=0,5 do ay({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
ek(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function CY(c,v,n)local o=bX.raw(c.cells[v])if o=='f'or o=='H'then if n%3>0 then return km(n,n%2==0)end
elseif o=='a'then if n%3==0 then return eS(n)end
elseif n%5==0 then return km(n,true)end
return Al(n)end
local function CR(c,v,k)local n=a5(a.st.seed,c.id*43+k,841)%1000
local f,g=w.at(c,k)if not f then return CY(c,v,n)end
local cb=w.stageOf(g)
if cb==1 then return f5()end
if w.condOf(g)==0 then return nc(n)end
if cb==2 then gW()end
local x=cc[f.id]return x and x(n,a.year(),1,cb==2,f.v)or 20
end
local function ER(c,v,j,B,nv,rq)local n=a5(a.st.seed,c.id*53+v*400+(j+9)*20+B+9,843)%1000
if nv and B-j>=7 then return k9(n)end
if rq and n%4==0 and aq.lod==0 then return km(n,true)end
if n%3==0 then Al(n)end
end
local function ll(c,v)aq.begin(0,lg,479,nA,hn,iX,rz,rA)local f1={}local du=c.cells[v]local nv,rq=false,false
for p=1,6 do
local bV=bX.side(du,p)if bV and(bX.land(bV)=='w'or bX.river(du,bV))then nv=true end
if bV and bX.land(bV)=='f'then rq=true end
end
for K=18,-8,-1 do
for j=N(-5,K-11),L(11,K+5)do
local B=K-j
local h,m=rz+(j-B)*hn,rA+(j+B+1)*iX
if h>-hn and h<480+hn and m>lg-iX and m<nA+iX+30 then
aq.at(j,B)if j>=0 and j<er and B>=0 and B<er then
local k=(v-1)*er*er+B*er+j+1
f1[B*er+j+1]=CR(c,v,k)or 10
ay({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+B)%2==0)then ER(c,v,j,B,nv,rq)end
end
end
end
aq.at(0,0)
for f=0,3 do aq.car(0.6+(c.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do ay({i,6,0,i,11,0});ay({i,0,0,i,-6,0});ay({6,i,0,11,i,0});ay({0,i,0,-6,i,0})end
return aq.tidy(),f1
end
local function oL(c,v)local K=0
for k=(v-1)*36+1,v*36 do local g=c.plots[k];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function di.stale(c,v)return not(di.cache and di.cache.key==oL(c,v))end
local function w3(c,v)return'art'..c.id..'_'..v..'.txt'end
local function ct(c,v,o)if not(ctx and ctx.storage)then return end
local ca={o.key,table.concat(o.tall,',')}for f=1,#o.out do ca[#ca+1]=table.concat((aq.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(w3(c,v),table.concat(ca,'\n'))end)end
local function qd(c,v,I)if not(ctx and ctx.storage)then return end
local ac,n=pcall(function()return ctx.storage:read(w3(c,v))end)if not ac or type(n)~='string'or n:sub(1,#I+1)~=I..'\n'then return end
local o,k={key=I,out={},tall={}},0
for aJ in n:gmatch('[^\n]+',#I+2)do
k=k+1
local g=k==1 and o.tall or{}local f=0
for y in aJ:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(y))end
if k>1 then o.out[k-1]=aq.pack(g)end
end
if#o.out>0 then return o end
end
function di.ready(c,v)local o=di.cache
local I=oL(c,v)if o and o.key==I then return o end
di.cache=nil
o=qd(c,v,I)if not o then
local F,f1
for D_=0,3 do aq.lod=D_;F,f1=ll(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do f1[k]=(f1[k]or 10)//1 end
o={key=I,out=F,tall=f1}ct(c,v,o)end
di.cache=o
return o
end
function di.forget()di.cache=nil end
function di.draw(t,c,v)local o=di.ready(c,v)aq.show(t,o.out)return o
end
function di.spot(k)local j,B=(k-1)%er,(k-1)//er;return rz+(j-B)*hn,rA+(j+B+1)*iX end
function di.touch(h,m)local f1=di.cache and di.cache.tall or{}for K=2*er-2,0,-1 do
for j=N(0,K-er+1),L(er-1,K)do
local k=(K-j)*er+j+1
local bb,bp=di.spot(k)local b1=math.abs(h-bb)if b1<=hn and m<=bp+iX*(1-b1/hn)and m>=bp-N((f1[k]or 0)*(b1<hn*0.62 and 1 or 0),iX*(1-b1/hn))then return k end
end
end
end
function di.pick(t,k)local h,m=di.spot(k)local b=di.cache and di.cache.tall[k]or 20
t:polyline({h-hn+3,m,h,m-iX+3,h+hn-3,m})for p=0,3 do t:polyline({h-hn+1+p,m,h,m+iX-1-p,h+hn-1-p,m})end
local bC=N(lg+24,m-b-4)local g,b9={},false
for f=0,16 do
local r=f<=7 and f or aV((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=bC-f;g[#g+1]=e;g[#g+1]=bC-f
end
t:rect(h-9,bC-18,19,13,{fill=true,color=0});t:polyline(g);t:rect(h-2,bC-12,5,5,{fill=true,color=0})
end
function di.label(t,k,n,aQ)local h,m=di.spot(k)local r=a.U.width(n,16)+(aQ and 14 or 10)local h6,g6=V(h-r//2,2,478-r),m+iX-15
if g6+20>nA then g6=nA-20 end
t:rect(h6,g6,r,19,{fill=true,color=0});t:rect(h6,g6,r,19)if aQ then t:rect(h6,g6,4,19,{fill=true})end
t:text(h6+(aQ and 9 or 5),g6,n,{font=a.U.font(16)})end
end
do
local a=Sim
local bX,w,a5=a.W,a.Town,a.hash
local O={big=false}a.Map=O
local aV,N,L,vO=math.floor,math.max,math.min,math.abs
local function aS(y)return aV(y+0.5)end
local V=a.clamp
local ix,i4,A7=82,575,319
local ku,kv={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local Z,fo,cf={},0,0
local nz,mp={fill=true},{fill=true,color=0}local c5={}local function qM(h,m,r,b,nl,t)local av,sh=N(ix,m),L(i4+1,m+b)if av>=sh then return end
if t then t:rect(h,av,r,sh-av,nl==0 and mp or nz)else Z[#Z+1]={h,av,r,sh-av,nl}end
end
function c5.cut(h,m,r,b)qM(h,m,r,b,0)end
function c5.ink(h,m,r,b)qM(h,m,r,b,1)end
function c5.box(h,m,r,b)qM(h,m,r,b,3)end
local function aT(h,m,n,dS)Z[#Z+1]={h,m,n,dS,2}end
local function fc(j,n,k)return a5(cf,j,n)%k+1 end
local function J(j)local o=bX.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bX.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aB(j)local o=bX.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function dc(j)local C,m=bX.xy(j);return m<bX.h//3 and 1 or 2 end
local function DC()return false end
local cO,pO=bX.side,bX.ekey
local A5,o8=560,56
local eO=A5
local function rd(t,ao)local C,b8=t:polyline(ao)if b8=='limit_exceeded'then error(b8,0)end
end
local function nk(ao,t)if#ao<4 then return end
if t then return rd(t,ao)end
fo=fo+1
Z[#Z+1]=a.Iso.pack(ao)end
local function dH(h,m,r,b)fo=fo+1;c5.ink(h,m,r,b)end
local function wv(bj,aE,cV,cW)if bj>=0 and cV>=0 and bj<=479 and cV<=479 and aE>=ix and cW>=ix and aE<=i4 and cW<=i4 then
return aV(bj+0.5),aV(aE+0.5),aV(cV+0.5),aV(cW+0.5)
end
local hF,iS,b1,b5=0,1,cV-bj,cW-aE
for n=1,4 do
local g=n==1 and-b1 or n==2 and b1 or n==3 and-b5 or b5
local p=n==1 and bj or n==2 and 479-bj or n==3 and aE-ix or i4-aE
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>iS then return nil elseif l>hF then hF=l end
else if l<hF then return nil elseif l<iS then iS=l end end
end
end
return aS(bj+hF*b1),aS(aE+hF*b5),aS(bj+iS*b1),aS(aE+iS*b5)end
local function bW(ao,t)for j=2,#ao,2 do
if ao[j]<ix or ao[j]>i4 or ao[j-1]<0 or ao[j-1]>479 then
local dm={}for B=1,#ao-3,2 do
local h,m,aC,y=wv(ao[B],ao[B+1],ao[B+2],ao[B+3])
if h then
if#dm==0 or h~=dm[#dm-1]or m~=dm[#dm]then
nk(dm,t)dm={h,m}end
dm[#dm+1],dm[#dm+2]=aC,y
end
end
nk(dm,t)return
end
end
nk(ao,t)end
local function kV()return{id={},pos={},head={},dest={},prev={}}end
local function gZ(c8,i,e)
local f=#c8.dest+1
c8.dest[f],c8.prev[f],c8.head[i]=e,c8.head[i],f
end
local function Ah(c8,h,m)local I=h*1024+m
local y=c8.id[I]if not y then y=#c8.pos+1;c8.id[I],c8.pos[y],c8.head[y]=y,I,0 end
return y
end
local function hf(c8,bj,aE,cV,cW)
bj,aE,cV,cW=wv(bj,aE,cV,cW)if not bj or(bj==cV and aE==cW)then return end
local i,e=Ah(c8,bj,aE),Ah(c8,cV,cW)local f=c8.head[i]while f~=0 do
if c8.dest[f]==e then return end
f=c8.prev[f]end
gZ(c8,i,e);gZ(c8,e,i)end
local function yF(c8,ao)for f=1,#ao-3,2 do hf(c8,ao[f],ao[f+1],ao[f+2],ao[f+3])end end
local function kG(c8)local F,dW,j_,ee={},c8.head,c8.dest,c8.prev
local function cC(y)if#F>=o8*2 then
local h,m=F[#F-1],F[#F]nk(F);F={h,m}end
local Ay=c8.pos[y]F[#F+1]=Ay//1024;F[#F+1]=Ay%1024
end
local function d1(y)
local f=dW[y]if f==0 then return end
local r=j_[f]dW[y]=ee[f]local av=dW[r]f=av
while j_[f]~=y do f=ee[f]end
j_[f],dW[r]=j_[av],ee[av]return r
end
local function oX(n)local q={n}F={};cC(n)while#q>0 do
local y=q[#q]local r=d1(y)
if r then q[#q+1]=r;cC(r)else
local f=#q-1
while f>0 and dW[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cC(q[B])end
else nk(F);F={};cC(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
nk(F);F={}end
for y=1,#c8.pos do if dW[y]~=0 and ee[dW[y]]==0 then oX(y)end end
for y=1,#c8.pos do while dW[y]~=0 do oX(y)end end
end
local function ou()return{id={},x={},y={},nb={},n=0}end
local function yZ(l,h,m)h,m=aS(h),aS(m)local I=(h+2048)*8192+m+2048
local y=l.id[I]if not y then y=l.n+1;l.n=y;l.id[I]=y;l.x[y],l.y[y],l.nb[y]=h,m,{}end
return y
end
local function qK(l,bj,aE,cV,cW)local i,e=yZ(l,bj,aE),yZ(l,cV,cW)if i==e then return end
local f_=l.nb[i]for f=1,#f_ do if f_[f]==e then return end end
f_[#f_+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function qR(l,cC,uP,gM)gM=gM or 3
for y=1,l.n do
local bV,h,m=l.nb[y],l.x[y],l.y[y]if#bV==2 then
local b4,ch=(h+l.x[bV[1]])/2,(m+l.y[bV[1]])/2
local ba,a7=(h+l.x[bV[2]])/2,(m+l.y[bV[2]])/2
local h6,g6=b4,ch
for f=1,gM do
local c=f/gM
local cx=(1-c)*(1-c)*b4+2*c*(1-c)*h+c*c*ba
local bC=(1-c)*(1-c)*ch+2*c*(1-c)*m+c*c*a7
if f<gM and uP>0 then
local b=(h*31+m*17+f*53)%7-3
cx,bC=cx+b*uP/3,bC+((b*5)%7-3)*uP/3
end
cC(h6,g6,cx,bC);h6,g6=cx,bC
end
else
for f=1,#bV do cC((h+l.x[bV[f]])/2,(m+l.y[bV[f]])/2,h,m)end
end
end
end
local function pr(b4,ch,ba,a7,DX)b4,ch,ba,a7=aS(b4),aS(ch),aS(ba),aS(a7)local b5=DX and 1 or 0
bW({b4,ch,ba,a7,ba+1,a7+b5,b4+1,ch+b5,b4,ch+1+b5,ba,a7+1+b5})end
local function C8(ao,h,m,b)local r=aS(b*0.42)
local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
g(h-r,m-3);g(h-aS(r*0.35),m-3-aV(b/3));g(h-aS(r*0.72),m-3-aV(b/3))g(h-aS(r*0.2),m-3-aV(b*0.66));g(h-aS(r*0.45),m-3-aV(b*0.66));g(h,m-3-b)local b9=false
for bf=2,b,2 do
local bI=bf<=b/3 and bf/(b/3)*0.45 or bf<=b*0.67 and 0.2+(bf-b/3)/(b/3)*0.52 or 0.35+(bf-b*0.67)/(b/3)*0.65
local i,e=h,h+aS(r*bI)if b9 then i,e=e,i end
b9=not b9
g(i,m-3-b+bf);g(e,m-3-b+bf)end
g(h,m-3);g(h,m)end
local function Ex(ao,h,m,n)local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=h+aS(i*n),m+aS(e*n);k=k+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local k7
local function bh(h,m,b,Ew,DG)if Ew then Ex(k7,h,m,b/15)else C8(k7,h,m,b)end
if not DG then
bW(k7)for j=#k7,1,-1 do k7[j]=nil end
end
end
local function nq(R)
local tm=false
for f,c in ipairs(R)do
local k=R[f+1]tm=not tm and k and not(c[4]and k[4])and vO(k[1]-c[1])<=24 and vO(k[2]-c[2])<=5
bh(c[1],c[2],c[3],c[4],tm)end
end
local function j5(j,h,m,l,l5,uS,ds)local function B(f,k)return fc(j,930+f+l,k)-1 end
local ao={h-l5,m+l}for f=3,1,-1 do ao[#ao+1]=h-aS(l5*f/4)+B(f,5)-2;ao[#ao+1]=m+aS(l*f/4)-B(f+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function gZ(bf)return h+(bf-m)*uS/l end
for f=1,4 do
local bf=m+aS(l*f/4)-(f<4 and B(f+8,4)or 0)local o2=aS(gZ(bf))+(f<4 and B(f+12,4)-1 or 0)
if ds and o2>ds(bf)then break end
ao[#ao+1]=o2;ao[#ao+1]=bf
end
for f=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[f],ao[f+1]end
local b9=false
local gJ=h
for f=0,l-5,3 do
if f%9==6 then gJ=gJ-2 elseif f>0 then gJ=gJ+(f%2==0 and 1 or 2)end
gJ=N(h-2,L(gJ,gZ(m+f)-1))
local dY=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dP,bD=gJ,m+f
while bD-m-f<dY and bD<m+l and not(ds and dP+uS/l*2>ds(bD+2))do bD=bD+2;dP=dP+uS/l*1.7 end
local i,e,o,v=gJ,m+f,dP,bD
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(i),aS(e),aS(o),aS(v)
end
if#ao>o8*2 then for f=#ao,o8*2+1,-1 do ao[f]=nil end end
bW(ao)if l>26 then
local dh,dp=h-aS(l5*0.45),m+aS(l*0.55)bW({h-3,m+aS(l*0.2),h-5,m+aS(l*0.38),dh+3,dp-2,dh+2,dp+aS(l*0.2),dh-3,m+aS(l*0.9),dh+2,dp+aS(l*0.2),dh+5,m+aS(l*0.86),dh+3,dp-2})
end
end
local function ad(h,m,ao)local F={}for f=1,#ao,2 do F[f]=h+ao[f];F[f+1]=m+ao[f+1]end
bW(F)end
local function jk(h,m,r,b)local ao={}for f=0,8 do
local c=f/8
ao[#ao+1]=h-r+aS(2*r*c);ao[#ao+1]=m-aS(b*math.sin(3.14*c)*(1.12-0.24*c))
end
for f=7,3,-1 do
local c=f/8
local bb,bp=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local P=b*(0.25+0.09*(f%3)+0.05*f)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aS(bb),aS(bp),aS(bb+3),aS(bp+P),aS(bb),aS(bp)
end
bW(ao)end
local di={}function di.house(h,m,r,b,l,f4)fo=fo+1;c5.cut(h,m-b,r,b)local ao,b9={},false
for f=0,l do
local iI=aS(f*0.8)local i,e=h-2+iI,h+r+1-iI
if b9 then i,e=e,i end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-b-f,e,m-b-f
end
bW(ao)local rs=m-aV(b*0.55)bW({h,m-b,h,m,h+r-1,m,h+r-1,m-b})for f=1,f4 or 1 do dH(h+aS(r*f/((f4 or 1)+1))-1,rs-1,2,3)end
end
local BB=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function Gq(t,v,h,m)local function g8(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,b=v[4]:byte(f,f+3)local P=h+g8(g)-v[1]local l=L(480,P+g8(r));P=N(0,P)if l>P then qM(P,m+g8(p)-v[2],l-P,g8(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for f=1,#c,2 do c[f],c[f+1]=V(g8(c[f])-v[1]+h,0,479),g8(c[f+1])-v[2]+m end
bW(c,t)end
end
local function oa(h,m)if m>=ix+5 and m<=i4-2 then
Z[#Z+1]=h*1024+m
fo=fo+1
end
end
local function CM(t,iO)local h,m=iO//1024,iO%1024
local fw=h%4-2
rd(t,{h-5,m-3,h-2,m+2,h-2+fw,m-5,h,m+2,h+2+fw,m-4,h+2,m+2,h+5,m-3})end
local function CO(j,h,m,lm)local o_=J(j)local function l(f,k)return fc(j,900+f,k)-1 end
if o_==0 then
local i,e=l(1,24)-12,l(2,16)-8
ad(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ad(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})
if fc(j,71,30)==1 then
ad(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ad(h,m-4,{-9,6,10,6,9,8,-8,8})end
return
elseif o_ then
for f=-2,2 do local P=24-math.abs(f)*5+l(f+5,6);ad(h+l(f+9,8)-4,m+f*8,{-P,0,P,0})end
if DC(j)then ad(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local m9,i7=G(j),aB(j)local nT=dc(j)==1
if lm then
if m9==3 then j5(j,h-20,m-30,20,13,13);j5(j,h+21,m+4,19,13,13)elseif i7==1 then
nq({{h-27,m-8,14,not nT and l(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not nT and l(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})
elseif m9==2 then jk(h-18,m-12,13,9);jk(h+18,m+20,13,8)elseif i7==2 then ad(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ad(h,m,{10,22,26,13,30,16,14,25,10,22})elseif i7==3 then nq({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if m9==3 then
local x=l(3,3)if x==0 then
local g7,cJ=h+18,m-8
j5(j,h-9,m-38,48,24,25,function(bf)return bf<cJ and 999 or g7-(bf-cJ)*15/30 end)j5(j,g7,cJ,30,15,17)elseif x==1 then
local g7,cJ=h-14,m-14
j5(j,g7,cJ,36,20,20)j5(j,h+14,m-34,30,13,18)
bW({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})else
j5(j,h,m-40,34,18,20)j5(j,h-19,m-2,26,15,14);j5(j,h+18,m,25,14,15)end
if i7==1 then nq({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif i7==1 then
local R={}local ca=m9==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if m9==2 then jk(h-12,m-20,18,12);jk(h+17,m-16,15,10)end
for p,qT in ipairs(ca)do
for f=1,qT[2]do
local rf=h+(f-(qT[2]+1)/2)*qT[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
R[#R+1]={aS(rf),m+qT[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not nT and l(p*11+f,4)==0}end
end
nq(R)elseif m9==2 then
jk(h+4,m-12,22,13);jk(h-16,m+8,19,12)jk(h+18,m+12,18,11)
if i7==3 then nq({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif i7==2 then ad(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif i7==2 then
local function qB(j8,j9,r,b,nY,bY)local ao,b9={},false
local function p(aC,y)return aS(h+j8+aC+y*0.45),aS(m+j9+y-aC*0.22)end
local function g(aC,y)local i,e=p(aC,y);ao[#ao+1]=i;ao[#ao+1]=e end
g(0,0);g(r,0);g(r,b);g(0,b);g(0,0)for f=bY,(nY and r or b)-1,bY do
local i,e=nY and f or 0,nY and 0 or f
local o,v=nY and f or r,nY and b or f
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
g(i,e);g(o,v)
end
bW(ao)end
local x=l(4,2)==0
qB(-34,-12,26,17,x,4);qB(-4,-20,30,18,not x,3);qB(-24,10,22,17,not x,99);qB(3,3,25,18,x,5)if l(5,3)==0 then di.house(h-18,m+20,10,6,5)else nq({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif i7==3 then
oa(h-24+l(0,7)-3,m-10+l(6,6)-3)oa(h+24+l(2,7)-3,m-6+l(8,6)-3)oa(h+15+l(4,7)-3,m+18+l(10,6)-3)oa(h+4+l(1,7)-3,m-20+l(7,6)-3)oa(h-10+l(3,7)-3,m+12+l(9,6)-3)if l(8,3)>0 then
bh(h-18,m+26,13,true)bh(h+3,m+2,14,true)end
elseif i7==4 then
for f=0,2 do
local b1,b5=h+({-8,8,-10})[f+1],m+({-16,2,20})[f+1]ad(b1,b5,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local b1,b5,n=h+({-18,12,-6,22})[f+1],m+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local ao={}for C,y in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aS(y*n)end
ad(b1,b5,ao)end
end
end
local function xw(R,h,m,aN)local F={}if aN then
for f=1,#R do local i,e=R[f][1],R[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function B6(g,p)local ao={}for f=0,4 do
local c=f/4
ao[f+1]={(1-c)^2*g[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*g[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#R==1 then return{{R[1],{h,m}}}end
F[1]=B6(R[1],R[2])local de=F[1][3]
for f=3,#R do F[f-1]={R[f],de}end
return F
end
local function lJ(ao,D)local F={}for f=1,#ao do
local i,e=ao[N(1,f-1)],ao[L(#ao,f+1)]local oT,oU=e[1]-i[1],e[2]-i[2]local dY=N(0.1,(oT*oT+oU*oU)^0.5)F[#F+1]=ao[f][1]-oU/dY*D;F[#F+1]=ao[f][2]+oT/dY*D
end
return F
end
local function Gs(ao)local F,bi={aS(ao[1]),aS(ao[2])},3
for f=1,#ao-3,2 do
local b4,ch,b1,b5=ao[f],ao[f+1],ao[f+2]-ao[f],ao[f+3]-ao[f+1]local dY=(b1*b1+b5*b5)^0.5
while bi<dY do
local i,e=b4+b1*bi/dY,ch+b5*bi/dY
local ep,cK=-b5*3/dY,b1*3/dY
local k=#F
F[k+1],F[k+2]=aS(i),aS(e)F[k+3],F[k+4]=aS(i+ep),aS(e+cK)F[k+5],F[k+6]=aS(i-ep),aS(e-cK)F[k+7],F[k+8]=aS(i),aS(e)if#F>(o8-4)*2 then bW(F);F={aS(i),aS(e)}end
bi=bi+6
end
bi=bi-dY
end
F[#F+1],F[#F+2]=aS(ao[#ao-1]),aS(ao[#ao])bW(F)end
local Bf=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function O.pic(t,ah,h,m)local v=Bf:get(ah)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local nl=r:byte(1)local c={r:byte(nl<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if nl<40 then t:polygon(c,nl==33 and nz or mp)else t:polyline(c)end
end
end
local function Gp(c,j,nU)local bF,l=w.pop(c),fc(j,77,6)local yC=w.count(c,'factory')+w.count(c,'plant')+w.count(c,'mine')>0
if not nU then return bF>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bF<200 then return'v'..(l%3+1)end
if bF<1200 then return yC and't3'or't'..(l%2+1)end
if c.id==1 then return'c4'end
return yC and l>2 and'c3'or'c'..(l%2+1)end
local function x4(h,m)Z[#Z+1]={h-14,V(m-27,ix,i4-29),29,30,4}fo=fo+5
end
local function CQ(t,g)
local h,m=g[1]+14,g[2]+12
t:circle(h,m,12,mp)t:circle(h,m,10,nz)t:polygon({h-8,m+5,h+8,m+5,h,m+17},nz)t:circle(h,m-3,3,mp)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},mp)end
local function zZ(hr,ah)local v=hr[ah]if not v then
v=BB:get(ah,true)local k=#v[4]//4+1
for C in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hr[ah]=v
end
return v
end
local function z_(c,j,fw,kc)local nU=c.cells[1]==j
if fw==0 or fw==1 and nU or j==kc then return Gp(c,j,nU)end
return nU and'mc'or'mt'
end
local function CS(h,m,hr,ah)local v=zZ(hr,ah)Z[#Z+1]={h,m,v[1],0,5}fo=fo+v[2]end
local d5
local function CN(lo,dR,kc,iq)local qO,bs,ay=kV(),kV(),kV()local oA,oz,gK=ou(),ou(),{}
local bH,lm={},{}local fx=bX.net()local function au(c8)return function(i,e,o,v)hf(c8,i,e,o,v)end end
local bb,bp=bX.xy(lo)local qv=V(bb*80+bp%2*40,200,bX.w*80-240)bp=V(bp,3,bX.h-4)d5={}for j=1,bX.w*bX.h do
local i,e=bX.xy(j)local h,m=240+i*80+e%2*40-qv,A7+(e-bp)*69
if h>=0 and h<480 and m>=107 and m<=530 then d5[#d5+1]={h,m,j}end
end
for f=1,#d5 do
local h,m,j=d5[f][1],d5[f][2],d5[f][3]local hA,qQ={},{}for v=1,6 do
local B,u=cO(j,v),v%6+1
local I=B and pO(j,B)local bj,aE,cV,cW=h+ku[v],m+kv[v],h+ku[u],m+kv[u]
if B and not bH[I]then
bH[I]=true
if bX.river(j,B)then qK(oA,bj,aE,cV,cW)end
local f_,bV=bX.nat(j),bX.nat(B)if f_~=bV and f_>0 and bV>0 then
local b4,ch,ba,a7=bj+(cV-bj)/5,aE+(cW-aE)/5,cV-(cV-bj)/5,cW-(cW-aE)/5
pr(b4,ch,ba,a7,true)end
if(J(j)==nil)~=(J(B)==nil)then
qK(oz,bj,aE,cV,cW)local iW,rs=h,m
if J(j)==nil then iW,rs=h+ku[v]+ku[u],m+kv[v]+kv[u]end
for p=1,2 do
local cx,bC=p==1 and bj or cV,p==1 and aE or cW
local h2=(cx+2048)*8192+bC+2048
local n=gK[h2]or{0,0,cx,bC};gK[h2]=n
n[1],n[2]=n[1]+(iW-cx)/46,n[2]+(rs-bC)/46
end
gK[#gK+1]={bj,aE,cV,cW}end
end
if B then
local g7,cJ=(bj+cV)/2,(aE+cW)/2
if fx.road[I]then hA[#hA+1]={g7,cJ}end
if fx.rail[I]then qQ[#qQ+1]={g7,cJ}end
if fx.road[I]then lm[j]=true end
end
end
local aN=bX.owner(j)if#hA>0 and O.on[2]then
for C,g in ipairs(xw(hA,h,m,aN))do
yF(bs,lJ(g,2.5));yF(bs,lJ(g,-2.5))end
end
if#qQ>0 and O.on[3]then
for C,g in ipairs(xw(qQ,h,m,aN))do
Gs(lJ(g,8))end
end
end
kG(bs)bs,bH,oA.id,oz.id=nil,nil,nil,nil
if oA.n+oz.n>24 then a.collect()end
qR(oA,function(i,e,o,v)hf(qO,i-1,e-1,o-1,v-1);hf(qO,i+1,e+1,o+1,v+1)end,3)qR(oz,function(i,e,o,v)hf(ay,i,e,o,v);hf(ay,i,e+1,o,v+1)end,2.5)kG(ay);kG(qO)ay,qO,oA,oz=nil,nil,nil,nil
if#gK>0 then a.collect()end
for p=5,15,5 do
if#gK==0 then break end
local l,k9=ou(),kV()for C,n in ipairs(gK)do
local i,e=gK[(n[1]+2048)*8192+n[2]+2048],gK[(n[3]+2048)*8192+n[4]+2048]local xL,lD=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)
qK(l,i[3]+i[1]/xL*p,i[4]+i[2]/xL*p,e[3]+e[1]/lD*p,e[4]+e[2]/lD*p)end
qR(l,p==15 and function(i,e,o,v)if aV(i+e)%3>0 then hf(k9,i,e,o,v)end end or au(k9),1)kG(k9)end
gK=nil
a.collect()local hr={}local fw=0
while fw<2 do
local bK=0
for f=1,#d5 do
local h,j=d5[f][1],d5[f][3]local z=bX.owner(j)if z and h>=26 and h<=453 then bK=bK+zZ(hr,z_(a.st.towns[z],j,fw,kc))[2]end
end
if fo+bK<=eO-40 then break end
fw=fw+1
end
local e1,kO,hv
for f=1,#d5 do
local h,m,j=d5[f][1],d5[f][2],d5[f][3]
local z=bX.owner(j)if z and h>=26 and h<=453 then CS(h,m,hr,z_(a.st.towns[z],j,fw,kc))end
if j==kc then e1,kO,hv=h,m,z end
if iq then
for v=1,3 do
local B=cO(j,v)if B and iq[pO(j,B)]then
local oT,oU=ku[v]+ku[v%6+1],kv[v]+kv[v%6+1]for b=0,3 do
local cx,bC=aS(h+oT*b/4),aS(m+oU*b/4)if cx>3 and cx<476 and bC>ix+3 and bC<i4-3 then dH(cx-2,bC-2,5,5)end
end
end
end
end
end
hr=nil
k7={}local k=#d5
local xH=1
for C,p in ipairs({17,19,23})do if k%p~=0 then xH=p;break end end
local dZ=a.memKB()for A=1,k do
if fo>=eO then break end
if A%4==0 and a.memKB()>dZ+96 then a.collect();dZ=a.memKB()end
local o=d5[(A*xH)%k+1]local h,m,j=o[1],o[2],o[3]if h>=34 and h<=445 and not bX.owner(j)and(O.on[4]or J(j)~=nil)then
CO(j,h,m,lm[j])end
end
k7=nil
if e1 and e1>16 and e1<463 then x4(e1,kO-(hv and 16 or 0))end
for f=1,#d5 do
local h,m,j=d5[f][1],d5[f][2],d5[f][3]local z=bX.owner(j)if O.on[1]and z and a.st.towns[z].cells[1]==j and m>=118 and m<=524 then
local ah=w.name(a.st.towns[z])local r=L(150,a.U.width(ah,17)+14)
local a7=m+18;local ba=V(h-r//2,6,(a7>298 and 416 or 474)-r)c5.cut(ba-1,a7-1,r+2,26);c5.box(ba,a7,r,24);c5.box(ba+1,a7+1,r-2,22)aT(ba+7,a7+2,ah,17)end
end
c5.cut(10,544,78,24);c5.box(10,544,78,24)aT(22,546,bX.KM..a.L(' км',' km'),16)end
local function qw(j,dh,dp)
local i,e=bX.xy(j)return 10.001+(i+0.25+e%2*0.5)*dh,110.001+(e+0.5)*dp
end
local function CP(dR,kc,iq)local dh,dp=460/bX.w,452/bX.h
local bs,lR=kV(),kV()local kZ,jA=ou(),ou()local fx=bX.net()local dP,bD={},{}for v=1,6 do dP[v],bD[v]=ku[v]*dh/80,kv[v]*dp/69 end
local function lo(j)local h,m=qw(j,dh,dp)return aS(h),aS(m)end
for j=1,bX.w*bX.h do
local h,m=qw(j,dh,dp)for v=1,3 do
local B,u=cO(j,v),v+1
if B then
local I=pO(j,B)local zn=(J(j)==nil)~=(J(B)==nil)if zn or bX.river(j,B)then
local bj,aE,cV,cW=h+dP[v],m+bD[v],h+dP[u],m+bD[u]qK(zn and kZ or jA,bj,aE,cV,cW)end
local f_,bV=bX.nat(j),bX.nat(B)if f_~=bV and f_>0 and bV>0 then
local bj,aE,cV,cW=h+dP[v],m+bD[v],h+dP[u],m+bD[u]local b4,ch,ba,a7=bj+(cV-bj)/4,aE+(cW-aE)/4,cV-(cV-bj)/4,cW-(cW-aE)/4
pr(b4,ch,ba,a7,false)end
local ic,ha=h+dP[v]+dP[u],m+bD[v]+bD[u]if O.on[2]and fx.road[I]then
hf(bs,h,m,ic,ha)hf(bs,h,m,h,m+1);hf(bs,h,m+1,ic,ha+1)end
if O.on[3]and fx.rail[I]then
hf(lR,h+2,m+3,ic+2,ha+3)local g7,cJ=(h+ic)/2+2,(m+ha)/2+3
hf(lR,g7,cJ,g7-(ha-m)*0.2,cJ+(ic-h)*0.2)end
end
end
if J(j)==1 then bW({aS(h-dh/3),aS(m),aS(h+dh/3),aS(m)})end
end
kG(bs);kG(lR)bs,lR,kZ.id,jA.id=nil,nil,nil,nil
a.collect()local function An(lT,CJ)local c8=kV()
qR(lT,function(i,e,o,v)hf(c8,i,e,o,v)if CJ then hf(c8,i,e+1,o,v+1)end
if#c8.pos>=240 then
kG(c8);c8=kV()a.collect()end
end,1,3)kG(c8)end
An(kZ,true)kZ=nil
a.collect()An(jA,false)jA=nil
a.collect()for z,c in ipairs(a.st.towns)do
local h,m=lo(c.cells[1])local bF=w.pop(c)local cd=bF>=1200
dH(h-(cd and 3 or 2),m-(cd and 3 or 2),cd and 7 or 5,cd and 7 or 5)if z==1 then fo=fo+1;c5.box(h-6,m-6,13,13)end
end
for j=1,bX.w*bX.h do
local h,m=lo(j)if iq then for v=1,3 do local B=cO(j,v);if B and iq[pO(j,B)]then dH(h-1,m-1,4,4)end end end
if j==dR then fo=fo+1;c5.box(h-8,m-8,17,17)end
end
for e=1,bX.h-1,2 do
local ao={}for i=0,bX.w do
local j=i<bX.w and bX.idx(i,e)if j and J(j)==0 then
local h,m=qw(j,dh,dp)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(h-dh*0.25),aS(m+1),aS(h+dh*0.25),aS(m-1)
else bW(ao);ao={}end
end
end
local fF=bX.w*bX.h
for k=1,fF do
if fo>=eO then break end
local j=(k*37)%fF+1
if O.on[4]and J(j)==nil and not bX.owner(j)then
local h,m=lo(j)if G(j)==3 then bW({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aB(j)==1 then
if j%2==0 then bW({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bW({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
if kc then local h,m=lo(kc);x4(h,m)end
for z,c in ipairs(a.st.towns)do
if O.on[1]and(w.pop(c)>=1200 or c.cells[1]==dR or c.cells[1]==kc)then
local h,m=lo(c.cells[1])local ah=w.name(c)local r=a.U.width(ah,14)+6
local ba,a7=V(h-r//2,2,478-r),L(m+8,i4-16)c5.cut(ba,a7,r,17);aT(ba+3,a7,ah,14)end
end
end
local AI=2400
local function ud(t,R,m_,a_,l1)local x=a.U.font
for f=a_ or 1,l1 or#R do
local g=R[f]if type(g)=='number'then CM(t,g);goto next end
if type(g)=='string'then
rd(t,(a.Iso.unpack(g)))goto next
end
do
local l=g[5]if m_ and(l==4 or l==2)then m_[#m_+1]=g
elseif l==5 then Gq(t,g[3],g[1],g[2])elseif l==4 then CQ(t,g)elseif not l then rd(t,g)elseif l==0 then t:rect(g[1],g[2],g[3],g[4],mp)elseif l==1 then t:rect(g[1],g[2],g[3],g[4],nz)elseif l==3 then t:rect(g[1],g[2],g[3],g[4])else t:text(g[1],g[2],g[3],{font=x(g[4])})end
end::next::end
end
local mR
O.quick=false
O.on={true,true,true,true}local function jD()local dN=0
for f=1,4 do if not O.on[f]then dN=dN|(1<<(f-1))end end
return dN
end
local function zd()local dN=jD()a.st.mapView=dN~=0 and dN or nil
end
function O.toggle(f)
O.on[f]=not O.on[f]zd()end
a.on('load',function(q)local dN=(q.mapView or 0)&15
q.mapView=dN~=0 and dN or nil
for f=1,4 do O.on[f]=dN&(1<<(f-1))==0 end
end)a.on('begin',zd)local function h1()local q=a.st
O.center=O.center or q.towns[q.hero.town].cells[1]
O.pin=O.pin or q.towns[q.hero.town].cells[1]local lS=a.Raster.able()and not O.quick
return table.concat({lS and'r'or eO,jD(),O.big and 1 or 0,O.center,O.big and O.sel or 0,O.pin,O.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':'),lS
end
local cb
local function fg()local e=ctx and ctx.budget;if e and e.extend then pcall(e.extend,e,20000)end end
local function dT(I,lS)if O.rec then O.forget();a.collect()end
Z,fo,cf={},0,a.st.seed
fg()local cI=eO
if lS then eO=AI end
local ac,b8=pcall(function()
if O.big then CP(O.sel,O.pin,O.trace)else CN(O.center,O.sel,O.pin,O.trace)end
end)eO=cI
if not ac then error(b8,0)end
O.rec,O.cells=Z,d5
Z,d5={},nil
a.collect()if lS then cb={I}else mR=I end
end
local function nQ()
fg()local k=#O.rec
if not cb[2]then
cb[2],cb[3]=a.Raster.new(i4-ix+1,ix),{}ud(cb[2],O.rec,cb[3],1,k//2)else
ud(cb[2],O.rec,cb[3],k//2+1,k)O.rec,cb[4]=cb[3],true
end
a.collect()end
local function ib()fg()local wa=a.Raster.bmp(cb[2])
local I=cb[1]cb=nil
a.collect()O.img=a.Raster.decode(wa)wa=nil
if O.img then mR=I;return end
O.forget()end
function O.next()local q=a.st
if not(q and q.hero)then return end
local I,lS=h1()if I==mR then return end
if cb and cb[1]==I then return cb[4]and ib or nQ end
cb=nil
return function()dT(I,lS)end
end
function O.ready()for C=1,5 do local x=O.next();if not x then return end;x()end
end
function O.forget()k7,cb=nil,nil
mR,O.rec,O.cells,O.img,Z,d5=nil,nil,nil,nil,nil,nil
end
local function FB(t)
if O.big or not O.sel then return end
for C,o in ipairs(O.cells or{})do
if o[3]==O.sel then
local h,m=o[1],o[2]for E8=94,84,-5 do
local p,ao=E8/100,{}for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=V(aS(h+ku[u]*p),0,479);ao[#ao+1]=aS(m+kv[u]*p)end
bW(ao,t)
end
return
end
end
end
local function qA(t)O.ready()if O.img then t:image(O.img,0,ix)end
ud(t,O.rec)FB(t)end
local qN=false
O.limits=0
function O.budget(k)if k then eO=k;mR=nil end return eO end
function O.draw(t)local ac,b8=pcall(qA,t)
if ac then qN=false;return end
if b8=='limit_exceeded'then
O.limits=O.limits+1
local cg=eO
eO=N(200,eO*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cg..' -> '..eO)end
if eO<cg then a.U.redraw()end
return
end
local Ga=O.rec~=nil
O.forget()a.collect()local EK=type(b8)=='string'and(b8:find('not enough memory',1,true)or b8:find('out of memory',1,true))if qN or not EK then qN=false;error(b8,0)end
if Ga then qN=true;a.U.redraw()else qA(t)end
end
function O.hexAt(h,m)local ar,cS
if O.big and mR then
local dh,dp=460/bX.w,452/bX.h
for j=1,bX.w*bX.h do
local cx,bC=qw(j,dh,dp)local v=(aS(cx)-h)^2+(aS(bC)-m)^2
if not cS or v<cS then ar,cS=j,v end
end
if cS and cS<=20*20 then return ar end
return
end
for C,o in ipairs(O.cells or{})do
local v=(o[1]-h)^2+(o[2]-m)^2
if not cS or v<cS then ar,cS=o[3],v end
end
if ar and cS<=48*48 then return ar end
end
function O.swipe(aC,y)if O.big then return end
if math.abs(aC)>=math.abs(y)and math.abs(aC)<40 then aC=aC<0 and-80 or 80 end
O.move(-aS(aC/80),-aS(y/69))
end
function O.move(b1,b5)local h,m=bX.xy(O.center)O.center=bX.idx(V(h+b1,2,bX.w-3),V(m+b5,3,bX.h-4))end
end
do
local a=Sim
local a6={}a.Raster=a6
local J,gT=480,15
local lh=1<<31
local md='>'..string.rep('I4',gT)local rL=0xFFFFFFFF
function a6.able()return ctx and ctx.image and ctx.image.decode and not a6.broken and true or false
end
function a6.new(b,bG)local dN={}for j=1,gT*b do dN[j]=0 end
local o={bits=dN,h=b,y0=bG}local function iC(h,m)if h<0 or h>=J or m<0 or m>=b then return end
local j=m*gT+(h>>5)+1
dN[j]=dN[j]|(lh>>(h&31))end
local function eh(m,i,e,e6)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aI=m*gT+1
while i<=e do
local o_=i>>5
local l1=(o_<<5)+31
if l1>e then l1=e end
local A=(1<<(32-(i&31)))-1
if(l1&31)<31 then A=A&~((1<<(31-(l1&31)))-1)end
A=A&rL
local j=aI+o_
if e6 then dN[j]=dN[j]&~A else dN[j]=dN[j]|A end
i=l1+1
end
end
local function ay(bA,c2,bj,aE)
if c2==aE then
if bA>bj then bA,bj=bj,bA end
return eh(c2,bA,bj)end
if bA==bj then
if bA<0 or bA>=J then return end
if c2>aE then c2,aE=aE,c2 end
if c2<0 then c2=0 end
if aE>b-1 then aE=b-1 end
local d3,j=lh>>(bA&31),c2*gT+(bA>>5)+1
for C=c2,aE do dN[j]=dN[j]|d3;j=j+gT end
return
end
if bA<0 or bj<0 or bA>=J or bj>=J or c2<0 or aE<0 or c2>=b or aE>=b then
local b1,b5,hF,iS=bj-bA,aE-c2,0,1
for fn=1,4 do
local g,p
if fn==1 then g,p=-b1,bA elseif fn==2 then g,p=b1,J-1-bA
elseif fn==3 then g,p=-b5,c2 else g,p=b5,b-1-c2 end
if g==0 then
if p<0 then return end
else
local l=p/g
if g<0 then if l>iS then return elseif l>hF then hF=l end
else if l<hF then return elseif l<iS then iS=l end end
end
end
bA,c2,bj,aE=bA+b1*hF+0.5,c2+b5*hF+0.5,bA+b1*iS+0.5,c2+b5*iS+0.5
bA,c2,bj,aE=bA//1,c2//1,bj//1,aE//1
bA,c2,bj,aE=math.tointeger(bA)or 0,math.tointeger(c2)or 0,math.tointeger(bj)or 0,math.tointeger(aE)or 0
end
local hN,hO=bj-bA,aE-c2
if hN<0 then hN=-hN end
if hO<0 then hO=-hO end
if hN>=hO then
if bA>bj then bA,c2,bj,aE=bj,aE,bA,c2 end
local bY=aE>c2 and gT or-gT
local j,d3=c2*gT+(bA>>5)+1,lh>>(bA&31)local b8,cp,j0=hO+hO-hN,hO+hO,hN+hN
for C=0,hN do
dN[j]=dN[j]|d3
if b8>0 then j=j+bY;b8=b8-j0 end
b8=b8+cp
d3=d3>>1
if d3==0 then d3=lh;j=j+1 end
end
else
if c2>aE then bA,c2,bj,aE=bj,aE,bA,c2 end
local oD=bj>bA
local j,d3=c2*gT+(bA>>5)+1,lh>>(bA&31)local b8,cp,j0=hN+hN-hO,hN+hN,hO+hO
for C=0,hO do
dN[j]=dN[j]|d3
if b8>0 then
if oD then
d3=d3>>1
if d3==0 then d3=lh;j=j+1 end
elseif d3==lh then d3=1;j=j-1
else d3=d3<<1 end
b8=b8-j0
end
b8=b8+cp
j=j+gT
end
end
end
local aV=math.floor
function o.rect(C,h,m,r,fk,q)h,m,r,fk=aV(h),aV(m)-o.y0,aV(r),aV(fk)
if r<=0 or fk<=0 then return end
if q and q.fill then
local e6=q.color==0
for bf=m,m+fk-1 do eh(bf,h,h+r-1,e6)end
else
eh(m,h,h+r-1);eh(m+fk-1,h,h+r-1)for bf=m+1,m+fk-2 do iC(h,bf);iC(h+r-1,bf)end
end
end
function o.polyline(C,g)local df=o.y0
local bA,c2=g[1],g[2]
if math.type(bA)~='integer'then bA=aV(bA)end
if math.type(c2)~='integer'then c2=aV(c2)end
c2=c2-df
for f=3,#g-1,2 do
local bj,aE=g[f],g[f+1]if math.type(bj)~='integer'then bj=aV(bj)end
if math.type(aE)~='integer'then aE=aV(aE)end
aE=aE-df
ay(bA,c2,bj,aE)
bA,c2=bj,aE
end
end
function o.line(C,i,e,Ck,v)ay(aV(i),aV(e)-o.y0,aV(Ck),aV(v)-o.y0)end
return o
end
local function h3(y)return string.char(y&255,(y>>8)&255,(y>>16)&255,(y>>24)&255)end
local function xQ(y)return string.char(y&255,(y>>8)&255)end
function a6.bmp(o)
local dN,b=o.bits,o.h
local ca,uE,ET={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*gT+1
if rL~=-1 then for j=i,i+gT-1 do dN[j]=dN[j]&rL end end
ca[#ca+1]=ET(md,uE(dN,i,i+gT-1))end
local hU=table.concat(ca)ca=nil
local dW=14+40+8
return'BM'..h3(dW+#hU)..h3(0)..h3(dW)..h3(40)..h3(J)..h3(b)..xQ(1)..xQ(1)..h3(0)..h3(#hU)..h3(2835)..h3(2835)..h3(2)..h3(2)..'\255\255\255\0'..'\0\0\0\0'..hU
end
function a6.decode(n)local ac,tg=pcall(function()return ctx.image:decode(n)end)
if ac and tg then return tg end
a6.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(tg))end
end
end

end}
