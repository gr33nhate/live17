return{function()
do
local a=Sim
local aV,L,N,V=math.floor,math.min,math.max,a.clamp
local function aS(x)return math.floor(x+0.5)end
local d=a.L
local function fc(n,f,k)return a.hash(n,f)%k+1 end
local c6=12345
local c4={oy=0,pause=function()end}function c4.rollHero(k)c6=(c6*16807+11)%2147483647;return 1+c6//7%k end
function c4.cut(h,m,r,b)c4.g:rect(aS(h),aS(m),aS(r),aS(b),{fill=true,color=0})end
local dq={}a.Face=dq
dq.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local fR,R=1,nil
local cc=true
local kj,jZ=math.sin,math.cos
local function bu(g,cq)
local k,F=#g/2,{}local function ad(j)if cq then j=N(1,L(k,j))else j=(j-1)%k+1 end;return g[j*2-1],g[j*2]end
local f=k>18 and 2 or k>12 and 3 or 4
for j=1,cq and k-1 or k do
local b4,cg=ad(j-1);local ba,a7=ad(j);local bb,bp=ad(j+1);local b0,b5=ad(j+2)for p=0,f-1 do
local c=p/f;local zG,zH=c*c,c*c*c
F[#F+1]=0.5*(2*ba+(bb-b4)*c+(2*b4-5*ba+4*bb-b0)*zG+(3*ba-b4-3*bb+b0)*zH)F[#F+1]=0.5*(2*a7+(bp-cg)*c+(2*cg-5*a7+4*bp-b5)*zG+(3*a7-cg-3*bp+b5)*zH)end
end
if cq then F[#F+1],F[#F+2]=g[k*2-1],g[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cB(c)if#c>=4 then R[#R+1]=c end end
local function bW(p,ew)for f=0,ew or 1 do
local c={}for j=1,L(#p,120),2 do c[j]=aS(p[j]*fR)+(f==1 and 1 or f==3 and-1 or 0);c[j+1]=aS(p[j+1]*fR)+(f==2 and 1 or 0)end
cB(c)end
end
local function eh(O,ew)for C,g in ipairs(O)do bW(g,ew)end end
local function ca(p,ft,hr,ip)local pv,fz=jZ(ip or 0),kj(ip or 0)local g,bG,aE={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*fR,p[j+1]*fR;g[j],g[j+1]=h*pv+m*fz,m*pv-h*fz;bG,aE=L(bG,g[j+1]),N(aE,g[j+1])end
local cq={}local function F(o)if#o.p>(cc and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cB(o.p)end end
local function aa(o,h,m)if ip then h,m=aS(h*pv-m*fz),aS(h*fz+m*pv)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=aV(bG),aV(aE),ft do
local x,hL=m+0.5,{}for j=1,#g-3,2 do local e,v=g[j+1],g[j+3];if(e<=x)~=(v<=x)then hL[#hL+1]=g[j]+(x-e)/(v-e)*(g[j+2]-g[j])end end
table.sort(hL)local oH={}for j=1,#hL-1,2 do
local i,e=aS(hL[j]),aS(hL[j+1])-1
if hr then
local b={}for C,o in ipairs(hr)do for u=1,#o-3,2 do local A,k=o[u+1]*fR,o[u+3]*fR;if(A<=x)~=(k<=x)then b[#b+1]=aS((o[u]+(x/fR-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*fR)end end end
table.sort(b)for C,h in ipairs(b)do if h>i and h<e then oH[#oH+1]={i,h-1};i=h+1 end end
end
if e>=i then oH[#oH+1]={i,e}end
end
local by={}for C,n in ipairs(oH)do
local o
for f,D in ipairs(cq)do if D.a<=n[2]and D.b>=n[1]then o=table.remove(cq,f);break end end
if o and#o.p>108 then local k=#o.p;local c={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=c end
if not o then o={p={},x=n[1]};aa(o,n[1],m)else
local c=V(o.x,N(o.a,n[1]),L(o.b,n[2]))if ft==1 then if c~=o.x then aa(o,c,m-1)end;aa(o,c,m);o.x=c end
end
local u,y=n[1],n[2];if(o.x-u)>(y-o.x)then u,y=y,u end
if ft>1 or u~=o.x then aa(o,u,m)end;aa(o,y,m)o.a,o.b,o.x=n[1],n[2],y;by[#by+1]=o
end
for C,D in ipairs(cq)do F(D)end
cq=by
end
for C,D in ipairs(cq)do F(D)end
end
local function dG(p,hr)ca(p,1,hr)end
local function jg(p,ip,ft)if cc then ca(p,ft or 3,nil,ip or 0.8)end end
local function e6(p,a0)local bG,aE=1e9,-1e9
for j=2,#p,2 do bG,aE=L(bG,p[j]),N(aE,p[j])end
bG=N(bG,a0 or bG)for m=aV(bG*fR),aV(aE*fR),3 do
local x,hL=(m+1.5)/fR,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=x)~=(v<=x)then hL[#hL+1]=i+(x-e)/(v-e)*(o-i)end end
table.sort(hL)for j=1,#hL-1,2 do local i,e=aS(hL[j]*fR),aS(hL[j+1]*fR);if e>i then R[#R+1]={i,m,e-i,w=3}end end
end
end
local function dO(h,m,r,b)R[#R+1]={aS(h*fR),aS(m*fR),N(1,aS(r*fR)),w=N(1,aS(b*fR))}end
local function Ej(b)local F,k={},#b;for j=1,k,2 do F[#F+1]=50+b[j];F[#F+1]=b[j+1]end;for j=k-1,1,-2 do if b[j]>0 then F[#F+1]=50-b[j];F[#F+1]=b[j+1]end end;return F end
local function b9(g)local D={};for j=1,#g,2 do D[j],D[j+1]=100-g[j],g[j+1]end;return D end
local function hS(h,m,l,k,na)local g={};k=k or 12;for f=0,k do local i=f/k*6.2832;g[#g+1]=h+jZ(i)*l;g[#g+1]=m+kj(i)*(na or l)end;return g end
local function iA(h,m,l)dG(hS(h,m,l,8))end
local Bs=a.data(141,8,8,nil)local Be={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local vf=a.data(149,16,16,nil)function dq.parse(n)local c={}for k in tostring(n or''):gmatch('%d+')do c[#c+1]=tonumber(k)end
for f,g in ipairs(dq.PARTS)do c[f]=N(1,L(g[2],c[f]or 1))end
return c
end
local u9={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local rE={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function dq.random(FL,n,gv)local function l(f,k)return n and fc(n,990+f,k)or c4.rollHero(k)end
local y=FL==2
local function ez(f,c)return c[l(f,#c)]end
local eT=y and ez(1,{6,7,8,9,10,14,15,16,7,14})or ez(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local Cr=u9[gv]and l(13,4)>1 and u9[gv]or y and ez(10,{1,4,3,6,4})or ez(10,{1,2,3,5,6,2})local Gl=rE[gv]and l(14,5)<=(gv==24 and 4 or 2)and not(y and rE[gv]==4)and rE[gv]or l(11,3)==1 and(y and ez(12,{2,9,6,3,9})or ez(12,{2,3,4,5,2,12}))or 1
return table.concat({y and ez(2,{1,2,4,5,7,8})or l(2,8),eT,l(3,3),y and ez(4,{1,2,4,4,6,5})or ez(4,{1,2,3,5,6,1}),y and ez(5,{2,5,1,4,2})or l(5,6),y and ez(6,{1,2,5,1,4})or l(6,6),y and ez(7,{1,2,3,3,4,6})or ez(7,{1,2,4,5,1,6}),y and 1 or l(8,2)==1 and 1 or l(9,9),Cr,Gl,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
local function a5(n)local k=7;for j=1,#(n or'')do k=(k*31+n:byte(j))%99991 end;return k end
local Bh={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function ln(y,bg,da)local ew=cc and 1 or 0
local gk=(bg>=58 and y[3]==1)and 3 or bg>=66 and 3 or y[3]local aU=Bh[y[11]]if bg<15 then aU={12.6,55,1,1};y[8],y[9],y[10],y[1]=1,y[9]%2==1 and 3 or 1,1,y[1]%2==1 and 2 or 3;if y[4]==3 then y[4]=2 end;if y[5]==3 then y[5]=5 end end
local ga,bD,Et,aW=aU[1],aU[2],64+aU[3],75+aU[4]
local eq=Bs:get(y[1])local r=eq[7]local dP,e=y[10],y[8]local eT=vf:get(y[2])or nil
if eT and eT[2]and(dP==4 or dP==5 or dP==10 or dP==11)and not eT[1]and not eT.two then eT=vf:get(2)end
local function h6(g,F7,ip)local q={}for f,p in ipairs(F7 or{})do q[f]=bu(p,true)end
if gk==1 then dG(g,cc and q or nil)else e6(g);if gk==2 then if cc then ca(g,2,q,1.2)else ca(g,2,nil,1.2)end else for C,p in ipairs(q)do bW(p,0)end end;bW(g,ew)end
end
if eT and eT[1]then h6(bu(eT[1]),eT[4])end
local gU=eT and eT[1]
if gU then e6({38,74,62,74,63,100,37,100,38,74})end
eh({bu({39,78,38.5,90,34,96},true),bu({61,78,61.5,90,66,96},true)},ew)ca({40,80,60,80,61,92,54,94,40,87,40,80},cc and 2 or 3)local o=y[9]local eY=bu({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cr={table.unpack(eY)};cr[#cr+1],cr[#cr+2]=0,113
if gU or o~=2 and o~=6 and o~=7 then e6(cr,not gU and 96)end
local Gm={48,100,52,100,54,113,46,113,48,100}if o==1 then eh({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ew);iA(52.5,107,1);jg({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dG(cr);e6({37,91,50,114,63,91,50,98,37,91});eh({{37,91,43,103,50,99,57,103,63,91}},0);dG(Gm);dO(24,103,8,1);dO(30,96,1,9);dO(69,96,1,9)elseif o==3 then eh({bu({36,91,42,98,50,100,58,98,64,91},true),bu({33,94,40,102,50,104,60,102,67,94},true)},ew);for f=0,5 do local h=8+f*14;bW({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then ca(cr,3,{bu({34,93,41,106,50,110,59,106,66,93},true)},-0.6);e6(bu({36,90,42,104,50,108,58,104,64,90,50,98}));bW(bu({35,92,41,105,50,109,59,105,65,92},true),ew);for f=0,6 do local i=0.5+f*0.357;iA(50+jZ(i)*12,91+kj(i)*9,1.3)end
elseif o==5 then ca(cr,2,nil,0.5);e6({37,91,50,114,63,91,50,98,37,91});eh({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ew)elseif o==6 then dG(cr);dG({37,84,63,84,65,97,35,97,37,84});dO(38,90,24,1);dO(38,94,24,1)
elseif o==7 then dG(cr);e6({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dO(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dO(p,100,14,1);dO(p,103,14,1)end;dO(34,97,1,8);dO(65,97,1,8)elseif o==8 then eh({{37,92,43,102,50,99,57,102,63,92}},ew);dG({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dO(33,101,3,3);dO(64,101,3,3);dO(43,109,14,1)
else eh({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ew);jg({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bW(bu({33,94,34,106,42,110,44,107},true),2);bW(bu({67,94,68,103,66,108},true),2);iA(66,109,2.4)end
bW(eY,ew)for C,p in ipairs({-1,1})do local u=bu({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gU then e6(u)end;bW(u,ew);if cc then bW(bu({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local zp=bu(Ej(eq));e6(zp,not gU and 74)local FM={50+eq[5]+0.5,eq[6],50+eq[7],eq[8],50+eq[9],eq[10],50+eq[11],eq[12],50+eq[13],eq[14],50+eq[13]-4,eq[14]-2,50+eq[11]-6,eq[12]-3,50+eq[9]-9,eq[10],50+eq[7]-5,eq[8]+3,50+eq[5]-3,eq[6]+2}
jg(bu(FM),0.85);bW(zp,ew)local u=y[4]for C,p in ipairs({-1,1})do
local h=50+p*ga
local function _(...)local c={...};for j=1,#c,2 do c[j]=h+p*c[j];c[j+1]=bD+c[j+1]end;return c end
local b=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local co=u==6 and bu(_(-6.5,1.5,-2,-2.6,3,-b-0.4,7.5,-2.2),true)or u==5 and bu(_(-6.5,-0.6,-2,-b,3,-b+0.4,7,1.4),true)or bu(_(-6.5,0.8,-2.5,-b+0.3,2.5,-b,7,-0.2),true)
local dQ=bu(_(-6.5,0.8,-2,b*0.75,3,b*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local xB=u==2 and 2.7 or 2.4
dG(hS(h,bD-(u==3 and 0.2 or 0.5),xB,10,L(xB,b-0.4)))if cc then dO(h-1.3,bD-1.9,1.1,1.1)end
bW(co,cc and 2 or dq.coarse and 0 or 1);if not dq.coarse then bW(dQ,0)end
if cc and u~=3 then bW(bu(_(-5,-b-1.2,1,-b-2.6,7,-b+0.2),true),0)end
if u==4 then eh({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if u==5 or bg>=50 then bW(bu(_(-5,b+1.8,1,b+3.6,6,b+1.4),true),0)end
if cc then jg(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=y[5]local c=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dG(bu(_(-8,i,0,A,8.5,H,1,A+c,-7.5,i+c)))
end
local k=y[6]local j7=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cJ=Et+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local ba=k==3 and 4.5 or k==6 and 4.5 or 2.6
local Fm=k==5 and bu({52.5,cJ-8,53,cJ-5},true)or bu({53.5,bD-2,50+ba-(k==2 and 0.6 or 0),(bD+cJ)/2-1,k==6 and 51 or 52.5,cJ-5,54,cJ-2},true)
bW(Fm,k==3 and ew or 0)if k==5 then bW(hS(50,cJ-2.5,4,12,3.6),0)end
bW(bu({50-j7,cJ-3,50-j7-0.6,cJ,50-j7+2,cJ+1.2,47.5,cJ+0.4,50,cJ+2,52.5,cJ+0.4,50+j7-2,cJ+1.2,50+j7+0.6,cJ,50+j7,cJ-3},true),0)dG(hS(50-j7*0.52,cJ+0.4,1.5,8,0.9));dG(hS(50+j7*0.52,cJ+0.4,1.5,8,0.9))
jg({53,bD+4,56,cJ-6,50+j7+2,cJ-2,53.5,cJ-3,53,bD+4},0.6,2)if cc then eh({{49,cJ+4,48.6,aW-4},{51,cJ+4,51.4,aW-4}},0)end
local A=da==1 and(y[7]==6 and 6 or 2)or da==2 and 5 or y[7]local O,l,dd=-1,-1,0
if A==2 or A==6 then O,l,dd=-2.6,-2.6,1.2 elseif A==4 then O,l=0.6,-3 elseif A==5 then O,l,dd=2,2,-0.6 end
if A==6 then
local D=bu({39,aW+O,50,aW-0.5,61,aW+l,57,aW+5,50,aW+7,43,aW+5});dG(D);dO(42.5,aW+0.6,15,2)else
local uC=A==3 and 3.6 or 2
dG(bu({40,aW+O,46,aW-uC,50,aW-uC+1,54,aW-uC,60,aW+l,55,aW+dd+0.7,50,aW+dd+1,45,aW+dd+0.7}))
bW(bu({39,aW+O,45,aW+dd+0.6,50,aW+dd+0.8,55,aW+dd+0.6,61,aW+l},true),ew)bW(bu({43.5,aW+dd+(A==3 and 4 or 3),50,aW+dd+(A==3 and 6 or 4.6),56.5,aW+dd+(A==3 and 4 or 3)},true),0)end
if cc and e~=4 and e~=5 and e~=8 then jg({45,aW+7,55,aW+7,53,aW+9.5,47,aW+9.5,45,aW+7},0,2)end
if A==2 and cc then eh({bu({37,aW-5,35,aW-2,36,aW+1},true),bu({63,aW-5,65,aW-2,64,aW+1},true)},0)end
local fk=eq[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bu({50-r+0.5,50,50-r,66,34,84+fk+v*0.5,42,94+fk+v,50,97+fk+v,58,94+fk+v,66,84+fk+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aW-6,50,aW-5,39,aW-6,50-r+5,62})
h6(g,{{30,70,37,84+fk,43,93+fk+v},{42,84,46,92+fk+v},{57,84,54,93+fk+v},{70,70,63,84+fk,58,92+fk+v}})local D=hS(50,aW+1.5,9.5,12,4.6);e6(D);dG(bu({42,aW+O*0.4,50,aW-1,58,aW+l*0.4,50,aW+1.6}));bW(bu({44,aW+3.4,50,aW+4.8,56,aW+3.4},true),0)
elseif e==4 then h6(bu({43,aW+7,50,aW+5.5,57,aW+7,56,93+fk,50,99+fk,44,93+fk}),{{47,aW+8,48,96+fk},{53,aW+8,52,96+fk}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,m=50+jZ(i)*p,66+kj(i)*(20+fk-f%2*5);if m>aW+3 or h<38 or h>62 then bW({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};h6(p and b9(g)or g)end end
if e==2 or e==5 or e==8 then h6(bu({50,aW-6.5,57,aW-6,64,aW-0.5,56,aW-1.5,50,aW-2.4,44,aW-1.5,36,aW-0.5,43,aW-6}),{{43,aW-2,47,aW-5},{57,aW-2,53,aW-5}})
elseif e==3 or e==9 then h6(bu({50,aW-6,57,aW-5.6,65,aW-7,70,aW-10,69,aW-4,60,aW-0.6,50,aW-2.2,40,aW-0.6,31,aW-4,30,aW-10,35,aW-7,43,aW-5.6}))end
if bg>=40 then eh({bu({42.5,cJ,37.5,aW-4,37,aW+1},true),bu({57.5,cJ,62.5,aW-4,63,aW+1},true)},0)end
if bg>=52 then eh({bu({37,33,50,31.5,63,33},true),bu({40,29,50,27.5,60,29},true)},0)end
if bg>=60 then for C,p in ipairs({-1,1})do local h=50+p*(ga+8);eh({{h,bD-1,h+p*4,bD-4},{h,bD+1,h+p*4.5,bD+1},{h,bD+3,h+p*4,bD+5.5}},0)end;eh({bu({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=y[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;iA(h,cJ-5+p*7%5,0.45)end
elseif f==3 then iA(62,aW-3,1.3)elseif f==4 then eh({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then eh({bu({50,84+fk,49.4,86+fk,50,88+fk},true),bu({35,71,33.6,74,35,77},true),bu({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bW({47.5,bD-9,48.6,bD-5},0);bW({52.5,bD-9,51.4,bD-5},0)end
if eT and eT[2]then
if eT[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+jZ(i)*v;g[#g+1]=42+kj(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+jZ(i)*25;g[#g+1]=43+kj(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+jZ(i)*30,41+kj(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
h6(bu(g),q)else
local g=bu(eT[2]=='parted'and Be or eT[2]);h6(g,eT[3]);if eT.two then h6(b9(g))end
end
if eT.bun then h6(hS(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eT.crown then for p=0,8 do local i=3.5+p*0.348;h6(hS(50+jZ(i)*31,36+kj(i)*31,5.6,10,4.4))end end
if eT.braid then for p=0,4 do h6(hS(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dG({76,102,84,102,84,105,76,105,76,102})end
end
if dP==2 then for C,p in ipairs({-1,1})do bW(hS(50+p*ga,bD,8.6,18),ew);bW({50+p*(ga+8.6),bD-1,50+p*r,bD-3},ew)end;bW(bu({50-ga+8.4,bD-1,50,bD-3,50+ga-8.4,bD-1},true),ew)elseif dP==3 then for C,p in ipairs({-1,1})do local h=50+p*ga;bW({h-9,bD-6,h+9,bD-6,h+7.5,bD+6,h-7.5,bD+6,h-9,bD-6},3);dG({h-9.5,bD-7,h+9.5,bD-7,h+9,bD-4.5,h-9,bD-4.5,h-9.5,bD-7});bW({50+p*(ga+9),bD-5,50+p*r,bD-4},2)end;bW({47,bD-3.5,53,bD-3.5},2)
elseif dP==4 then local g=bu({14,31,15,14,34,2,66,1,86,13,86,31,50,25});e6(g);ca(g,2,{bu({24,24,34,10,52,6},true),bu({60,23,68,12,76,12},true)},0.9);bW(g,ew);dG(bu({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dP==5 then dG({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bu({32,12,36,3,44,1},true)});dG(bu({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dO(25,17,50,1);dO(25,20.5,50,1)
elseif dP==6 then
local g=bu({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});e6(g);bW(g,ew);eh({bu({26,30,38,16,58,10},true),bu({18,60,20,78,34,92},true),bu({82,60,80,78,66,92},true),bu({46,94,40,104,36,108},true),bu({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;iA(50+jZ(i)*34,46+kj(i)*36,1.6)end
elseif dP==7 then eh({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dP==8 then dG(hS(50-ga,bD,8.6,14,7.6));eh({{50-ga-7,bD-4,50-r,bD-12},{50-ga+6,bD-5,50+r-2,25}},2)
elseif dP==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bW({h,58,h,61},0);iA(h,64,2.6);if cc then dO(h-1.2,62.6,1,1)end end
elseif dP==10 then local g=bu({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});e6(g);bW(g,ew);eh({bu({36,18,34,4,30,-2},true),bu({50,16,50,2},true),bu({64,18,66,4,70,-2},true)},0);bW(bu({23,20,50,16,77,20},true),ew)
elseif dP==11 then dG(bu({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};e6(g);bW(g,ew);iA(50,10,3);dO(48.5,4,3,10);dO(46,7.5,8,2.4);dG(bu({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dP==13 then for C,p in ipairs({-1,1})do dG(hS(50+p*ga,bD,9,14,7.4))end;eh({{50-ga,bD-3,50+ga,bD-3},{50-ga-8,bD-2,50-r,bD-4},{50+ga+8,bD-2,50+r,bD-4}},1)elseif dP==12 then dG(bu({58,aW+1,70,aW+6,72,aW+3,82,aW+3,81,aW+14,73,aW+14,71,aW+9,58,aW+3.5}));dO(74,aW+3.4,6,1);eh({bu({77,aW,80,aW-6,76,aW-12,80,aW-18},true)},0)end
end
local d3,fy={},{}function dq.draw(t,h,m,iP,xX,bg,da)c4.g=t
c4.pause(3)bg=bg or 30
local kC=bg<15 and 10 or bg>=66 and 66 or bg>=60 and 60 or bg>=58 and 58 or bg>=52 and 52 or bg>=50 and 50 or bg>=40 and 40 or 30
local I=iP..':'..tostring(xX)..':'..kC..':'..(da or 0)
local O=d3[I]if not O then
fR,R,cc=iP,{},iP>=0.7 and not dq.coarse
ln(dq.parse(xX),kC,da)c4.pause(3)O={}for f,g in ipairs(R)do
if f%60==0 then c4.pause(1)end
local e={g.w or 0}for j=1,#g do e[j+1]=V(g[j]+40,0,255)end
O[f]=string.pack('>s2',string.char(table.unpack(e)))
end
R=nil
O=table.concat(O)d3[I]=O;fy[#fy+1]=I
if#fy>4 then d3[table.remove(fy,1)]=nil end
end
h,m=aS(h),aS(m)local ad=1
while ad<=#O do
local k=string.unpack('>I2',O,ad)local eJ=ad+2
ad=eJ+k
local r=O:byte(eJ)if r>0 then local i,e,o=O:byte(eJ+1,eJ+3);c4.cut(h+i-40,m+e-40,o-40,r)
else
local c,D={O:byte(eJ+1,ad-1)},m+c4.oy-40
for j=1,#c,2 do c[j],c[j+1]=c[j]+h-40,c[j+1]+D end
c4.g:polyline(c)end
end
end
function dq.forget()d3,fy={},{}end
dq.hash=a5
dq.dice=c4.rollHero
function dq.seed(k)c6=k%2147483647+1 end
function dq.hero(t,h,m,iP,b,da)
b=b or a.st.hero
dq.draw(t,h,m,iP,b.look,b.age or a.Hero.age(),da)end
function dq.who(t,h,m,iP,g,da)if not g.look then g.look=dq.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dq.draw(t,h,m,iP,g.look,g.age or 30,da)end
end
do
local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aP,bZ,li,o4=480,800,16,86,706
local nx=700
local w8={}local function sZ(k)local y=w8[k]if not y then
local ag=ctx and ctx.fonts
local ac,x=pcall(function()return ag:size(k)end)
y=ac and x or ag and ag.small
w8[k]=y
end
return y
end
s.font=sZ
local function gq(n,k)local y=sZ(k);return y and y.measure and y:measure(n)or#n*k//2 end
s.width=gq
local t
local function at(h,m,n,k)t:text(h,m,n,{font=sZ(k)})end
s.text=at
local function cX(h,m,r,b)t:rect(h,m,r,b,{fill=true})end
s.fill=cX
function s.round(h,m,r,b,l,oW)t:rect(h,m,r+1,b+1,{radius=math.min(l or 8,b//2),line_width=oW or 1})end
local function ly(h,m,r,b,l)l=l or 8
t:polyline({h+l-2,m+b+1,h+r-l+2,m+b+1,h+r-l,m+b+2,h+l,m+b+2})end
function s.paper(h,m,r,b)t:rect(h,m,r,b,{fill=true,color=0})end
local o_,nt={},0
local function kp(n,k,r)local I=k..':'..r..':'..n
local F=o_[I]if F then return F end
F={}for kZ in(n..'\n'):gmatch('(.-)\n')do
local ay=''for fB in kZ:gmatch('%S+')do
if gq(fB,k)>r then
if ay~=''then F[#F+1]=ay end
ay=''for eZ in fB:gmatch('[\0-\127\194-\244][\128-\191]*')do
if ay~=''and gq(ay..eZ,k)>r then F[#F+1]=ay;ay=eZ else ay=ay..eZ end
end
else
local f2=ay==''and fB or ay..' '..fB
if ay~=''and gq(f2,k)>r then F[#F+1]=ay;ay=fB else ay=f2 end
end
end
F[#F+1]=ay
end
if nt>=96 then o_,nt={},0 end
nt=nt+1
o_[I]=F
return F
end
s.wrap=kp
a.on('begin',function()s.hits={}end);a.on('load',function()s.hits={}end)s.TIGHT=3000
function s.lean(ah)if ah=='map'and a.TownArt then a.TownArt.forget()elseif ah=='place'and a.Map then a.Map.forget()end
if ah~='house'and ah~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.memKB()<s.TIGHT-150 then return end
if ah~='map'and a.Map then a.Map.forget()end
if ah~='place'and a.TownArt then a.TownArt.forget()end
a.collect()
end
function s.pad(e,gE,dx,gL)gE=math.max(0,gE)if dx()>gE then gL(gE)end
e[#e+1]={'img',282,function(t,h,m,r)local K=dx()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(K*100),26,true)local function I(o,l,DO,aT,a8)s.btn(h+o*90,m+58+l*56,DO,46,aT,a8)end
local function aa(k,yf)return function()local x=dx();gL(x>(gE-k)//yf and gE or x*yf+k)end end
for k=1,9 do I((k-1)%3,(k-1)//3,84,tostring(k),aa(k,10))end
I(0,3,84,'0',aa(0,10));I(1,3,84,'00',aa(0,100));I(2,3,84,d(-761),function()gL(dx()//10)end)
I(3,0,178,d(-762),function()gL(gE)end);I(3,1,178,d(-763),function()gL(gE//2)end)I(3,2,178,d(-764),function()gL(gE//10)end);I(3,3,178,d(-765),function()gL(0)end)
end}end
function s.tabs(cY,bQ,bE)return{'img',48,function(t,h,m,r)local dU=(r-(#cY-1)*4)//#cY
for f,n in ipairs(cY)do s.btn(h+(f-1)*(dU+4),m,dU,40,n,function()s.page=1;bE(f)end,false,bQ==f)end
end}end
local lY=0
function s.sum(bP,at,gE,aT,a8)lY=0;s.go('sum',{bP,at,gE,aT,a8})end
s.screens.sum=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return lY end,function(x)lY=x end)e[#e+1]={'b',i[4]..' '..a.money(lY*100),function()local k=lY*100
s.back();lY=0
local l=i[5](k)if type(l)=='string'then a.note(l)end
a.save()end,nil,lY<1 and d(-766)or nil}return e
end
function s.ask(bP,at,aT,a8,cv,ES)s.go('ask',{bP,at,aT,a8,cv,ES})end
function s.go(ah,cv)
local ed=s.stack[#s.stack]if ed then ed.page=s.page end
s.stack[#s.stack+1]={ah,cv};s.page=1;o_,nt={},0;s.lean(ah)end
function s.link(ah)return function()s.go(ah)end
end
function s.back()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;o_,nt={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
function s.home(ah,cv)s.stack={};s.go(ah or'town',cv)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dF(h,m,r,b,a8)s.hits[#s.hits+1]={h,m,r,b,a8}end
s.hit=dF
local function f0(e)local M=e[1]
if M=='h'then e.lines=kp(e[2],26,J-2*bZ);return#e.lines*32+8
elseif M=='t'then e.lines=kp(e[2],20,J-2*bZ);return#e.lines*26+6
elseif M=='note'then e.lines=kp(e[2],20,J-2*bZ-20);return#e.lines*26+22
elseif M=='s'then e.lines=kp(e[2],16,J-2*bZ);return#e.lines*21+4
elseif M=='r'then
e.up=gq(e[2],20)>162
e.lines=kp(tostring(e[3]or''),20,J-2*bZ-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=gq(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eW=e[4]and gq(e[4],16)+14 or 0
e.lines=kp(e[2],20,J-2*bZ-24-eW)e.why=e[5]and kp(e[5],16,J-2*bZ-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function CL(e,m)local M=e[1]if M=='h'then
for j,ay in ipairs(e.lines)do at(bZ,m+(j-1)*32,ay,26)end
elseif M=='t'then
for j,ay in ipairs(e.lines)do at(bZ,m+(j-1)*26,ay,20)end
elseif M=='note'then
local b=#e.lines*26+12
s.round(bZ,m,J-2*bZ,b,6);cX(bZ+5,m+6,3,b-12)for j,ay in ipairs(e.lines)do at(bZ+16,m+6+(j-1)*26,ay,20)end
elseif M=='s'then
for j,ay in ipairs(e.lines)do at(bZ,m+(j-1)*21,ay,16)end
elseif M=='r'then
at(bZ,m,e[2],20)if e.up then m=m+26 end
for j,ay in ipairs(e.lines)do at(bZ+170,m+(j-1)*26,ay,20)end
elseif M=='bar'then
local x=a.clamp(e[3],0,100)at(bZ,m,e[2],20)if e.up then m=m+28 end
s.round(bZ+170,m+5,222,16,5)if x>0 then cX(bZ+173,m+8,math.max(2,x*216//100),10)end
at(bZ+402,m,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local ij=tostring(e[6]or e[3])at(bZ,m,e[2],20)s.bold(J-bZ-gq(ij,20),m-1,ij,20)s.scale(bZ+12,m+30,J-2*bZ-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local b=#e.lines*26+16
local de=e[5]~=nil
if de then t:line(bZ+8,m+b-1,J-bZ-8,m+b-1)else s.round(bZ,m,J-2*bZ,b);ly(bZ,m,J-2*bZ,b)end
for j,ay in ipairs(e.lines)do at(bZ+12,m+8+(j-1)*26,ay,20)end
if e[4]then at(J-bZ-10-gq(e[4],16),m+11,e[4],16)end
if e.why then for j,ay in ipairs(e.why)do at(bZ+12,m+b+2+(j-1)*21,ay,16)end end
if not de and e[3]then dF(bZ,m,J-2*bZ,b,e[3])end
elseif M=='g'then
local bl=(J-2*bZ-12)//2
for k=2,#e do
local h,bf=bZ+(k%2)*(bl+12),m+(k-2)//2*52
s.round(h,bf,bl,44);ly(h,bf,bl,44)if e[k][3]then s.round(h+3,bf+3,bl-6,38,6);cX(h+10,bf+18,8,8)end
local n=e[k][1]local dS=gq(n,20)>bl-16 and 16 or 20
at(h+(bl-gq(n,dS))//2,bf+(dS==20 and 10 or 13),n,dS)dF(h,bf,bl,44,e[k][2])end
elseif M=='img'then e[3](t,bZ,m,J-2*bZ,e[2])end
end
local function i7(h,m,n,k)at(h,m,n,k);at(h+1,m,n,k)end
s.bold=i7
function s.scale(h,m,r,j,k,ec,eH,gL)if k<2 then return end
local ad=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if ad>h then cX(h,m+12,ad-h,5)end
t:rect(h,m+12,r,5)local kU=k>21 and 21 or k
for f=1,kU do local c=h+(r-1)*(f-1)//(kU-1);t:line(c,m+19,c,m+24)end
cX(ad-9,m,19,29);s.paper(ad-7,m+2,15,25)for f=-3,3,3 do t:line(ad+f,m+7,ad+f,m+21)end
at(h-4,m+30,ec,16);at(h+r+4-gq(eH,16),m+30,eH,16)local bA=math.max(0,h-14)dF(bA,m-8,math.min(479,h+r+14)-bA,52,function(cw)gL(a.clamp(((cw-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)
end
local function dd(h,r,m,n,k,g3)local rd=h+(r-gq(n,k))//2;if g3 then i7(rd,m,n,k)else at(rd,m,n,k)end end
s.mid=dd
function s.btn(h,m,r,b,aT,a8,g3,bv)s.round(h,m,r,b,8,g3 and 2 or 1)if bv then cX(h+8,m+b-5,r-16,3)elseif not g3 then ly(h,m,r,b)end
local dS=gq(aT,20)>r-12 and 16 or 20
dd(h,r,m+(b-dS)//2-3,aT,dS,g3 or bv)if a8 then dF(h,m,r,b,a8)end
end
s.foot=ly
local function tZ(h,m,b)local g,b9={},false
for f=0,b do
local r=(b//2-math.abs(f-b//2))*3//2
local i,e=h,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f
end
t:polyline(g)end
local function py(h,m,bi)local v=bi and-1 or 1
for p=0,1 do t:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=py
local mm={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bm()local q=a.st
local b=q and q.hero
local av=s.stack[#s.stack]if s.plain[av[1]]then return end
if not b or s.bare[av[1]]then
i7(bZ,8,'Life17',20)
t:line(0,38,J,38)if#s.stack>1 then
s.btn(bZ,738,140,48,d(-772),function()s.back()end)end
return
end
i7(8,7,a.clock(),20)i7(78,7,a.money(b.cash),20)local h=J-8
local bj=h
for C,x in ipairs{{d(-773),b.mood,25},{d(-774),b.food,25},{d(-775),b.energy,25},{d(-776),b.health,35}}do
local n=x[1]..' '..x[2]local fs=x[2]<x[3]local r=gq(n,17)h=h-r
if fs then i7(h,9,n,17);t:rect(h-4,5,r+8,26)else at(h,9,n,17)end
h=h-12
end
if s.screens.body and av[1]~='body'then dF(h,0,bj-h,34,s.link('body'))end
t:line(0,34,J,34);t:line(0,35,J,35)
local nS=#s.stack>1
if nS then
py(22,57,true)dF(0,36,60,44,function()s.back()end)else
for f=0,2 do cX(14,47+f*9,32,4)end
dF(0,36,60,44,s.link('menu'))end
cX(60,36,2,44)i7(70,39,a.weekdayName(),17)at(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)
cX(198,36,2,44)local S=b.job
local mS=a.Hero.post(b)or d(-777)mS=a.cap(mS)local DU=a.Town.name(a.Hero.town())if gq(mS,17)>138 then mS=kp(mS,17,138)[1]end
i7(208,39,mS,17);at(208,58,DU,16)dF(200,36,150,44,function()s.home('deals');s.go('work')end)
for j=1,2 do
local ba=352+(j-1)*64
cX(ba,36,2,44)for f=1,j do tZ(ba+33-j*7+(f-1)*13,41,14)end
dd(ba,64,59,j==1 and d(-778)or d(-779),16,true)dF(ba,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
t:line(0,80,J,80);t:line(0,81,J,81)
t:line(0,o4-1,J,o4-1)local k3=s.stack[1][1]for j,b3 in ipairs(mm)do
local ba=(j-1)*96
local bv=k3==b3[1]if bv then cX(ba+8,o4,80,6)end
dd(ba,96,774,a.T(b3[2]),16,bv)dF(ba,o4,96,94,function()s.home(b3[1])end)end
if s.pages>1 then
local m,dU=656,150
s.round(bZ,m,dU,42);py(bZ+22,m+21,true);dd(bZ+20,dU-20,m+10,d(-780),20)dF(bZ,m,dU,42,function()s.page=(s.page-2)%s.pages+1 end)dd(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-bZ-dU,m,dU,42);ly(J-bZ-dU,m,dU,42);py(J-bZ-22,m+21);dd(J-bZ-dU,dU-20,m+10,d(-781),20)
dF(J-bZ-dU,m,dU,42,function()s.page=s.page%s.pages+1 end)end
end
local function zz(jV,ly)local g9,bc,fe={{}},1,0
for k,e in ipairs(jV)do
e.tall=e.tall or f0(e)local ep=jV[k+1]local bK=e.tall+((e[1]=='h'or e[1]=='s'and ep and ep[1]=='b')and ep and(ep.tall or f0(ep))or 0)
if e.keep then
for B=k+1,k+e.keep do
local aJ=jV[B]aJ.tall=aJ.tall or f0(aJ)bK=bK+aJ.tall
end
end
if fe>0 and fe+bK>ly-li then bc=bc+1;g9[bc]={};fe=0 end
if not(e[1]=='gap'and fe==0)then
g9[bc][#g9[bc]+1]=e
fe=fe+e.tall
end
end
return g9
end
function s.draw(sk)t=sk
s.hits={}t:clear(0)local av=s.stack[#s.stack]if not av then return end
if a.st and a.st.hero and not s.bare[av[1]]and not s.plain[av[1]]then
for j,b3 in ipairs(mm)do a.Map.pic(t,b3[1],(j-1)*96+48,743)end
end
if s.busy then bm();dd(0,J,380,s.busy,22,true);s.hits={};return end
local jV=s.screens[av[1]](av[2])or{}local be=a.saveError and d(-782)or a.said
if be and(av[1]=='start'or av[1]=='hero'or not(jV[1]and jV[1][1]=='img'))then table.insert(jV,2,{'note',be})end
local pk=not(a.st and a.st.hero)or s.bare[av[1]]local g9=zz(jV,pk and 730+li-46 or 700)if#g9>1 and not pk then g9=zz(jV,650)end
s.pages=#g9
if s.page>s.pages then s.page=s.pages end
if pk and s.pages>1 then
local fX=s.page<s.pages and d(-781)or d(-783)
s.btn(J-bZ-140,738,140,48,fX,function()s.page=s.page%s.pages+1 end,true)end
bm()local B3=s.hits
s.hits={}local m=pk and 46 or li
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
function s.swipe(aC,x)local bx=math.abs(aC)+math.abs(x)local av=s.stack[#s.stack]if bx>30 and av and av[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(aC,x);return true end
if bx>90 and s.pages>1 then
local v=(math.abs(aC)>math.abs(x)and aC or x)<0 and 1 or-1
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
local kr,rG,Bb='simlog.txt',60,40
local ed,gM,uI,zB=nil,0,false,false
local function av()local c=s.stack[#s.stack];return c and c[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function ay(at)local O=eM.lines
O[#O+1]='d'..Y()..' '..av()..' '..a.memKB()..'KB '..at
if#O>rG then table.remove(O,1)end
end
function eM.text()local b=a.st and a.st.hero
local dV='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' mem '..a.memKB()..'KB peak '..eM.peak..'KB ('..eM.at..')'
..(b and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#b.pp)or'')return dV..'\n== this session\n'..table.concat(eM.lines,'\n')..(ed and('\n== the session before\n'..ed)or'')..'\n'end
function eM.keep()if not(zB and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(kr,eM.text())end)end
local xM,kg=nil,0
function eM.err(c0,u,im)if tostring(u)==xM then kg=kg+1;if kg==10 or kg==100 then ay('  the same again x'..kg)end;return end
xM,kg=tostring(u),0
ay('ERROR '..c0..': '..tostring(u))
if im then for c in tostring(im):gmatch('[^\n]+')do if c:find('%.lua:%d')then ay('  '..c:gsub('^%s+',''):sub(1,120))end end end
eM.keep()end
function eM.note(at)ay(at)end
local im
local function Dk(u)im=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function eM.call(c0,a8,...)im=nil
local ac,u
if xpcall then ac,u=xpcall(a8,Dk,...)else ac,u=pcall(a8,...)end
if not ac then eM.err(c0,u,im)end
return ac,u
end
local fv=s.lean
function s.lean(ah)fv(ah)local qa=a.memKB()if qa>eM.peak then eM.peak,eM.at=qa,ah end
ay('> '..ah)gM=gM+1
if qa>=s.TIGHT and not uI then uI=true;ay('MEMORY near the end');eM.keep()elseif qa<s.TIGHT-200 then uI=false end
if gM%12==0 then eM.keep()end
end
function eM.start()local ac,n=pcall(function()return ctx.storage:read(kr)end)
if ac and type(n)=='string'then
local by=n:match('== this session\n(.-)\n== the session before')or n:match('== this session\n(.*)$')or''local R={}for O in by:gmatch('[^\n]+')do R[#R+1]=O end
while#R>Bb do table.remove(R,1)end
local fJ=R[#R]or''
local dV=n:match('^[^\n]*')or''ed=dV..'\n'..table.concat(R,'\n')..(fJ:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
zB=true
ay('START '..a.ver)eM.keep()end
function eM.leave()ay('LEAVE');eM.keep()end
a.on('begin',function()ay('NEW LIFE year '..a.year())end)a.on('load',function()ay('LOADED')end)s.screens.log=function()local e={{'h',d(-784)},{'t',d(-785)}}
for O in eM.text():gmatch('[^\n]+')do e[#e+1]={'s',O}end
return e
end
end
do
local a=Sim
local c4={pause=function()end}local aV,L,N=math.floor,math.min,math.max
local function aS(x)return aV(x+0.5)end
local aq={out={},lod=0}a.Iso=aq
local i2,gR=16,30
local gV={}local ge,ky,f7,kz,jR={},0,0,479,799
local e1,kQ,ka,kb=40,25,240,190
local wh,jW=0,0
local md=(1<<gR)-1
function aq.begin(bA,bG,bj,aE,r,b,bb,bp)ky,f7,kz,jR=bA,bG,bj,aE
e1,kQ,ka,kb=r,b,bb,bp
local k=(aE-bG+1)*i2
ge=table.create and table.create(k,1)or{}gV=table.create and table.create(k,1)or{}for f=0,k do ge[f],gV[f]=0,0 end
aq.out={}end
function aq.at(aC,x)wh,jW=aC,x end
local function _(aC,x,H)aC,x=aC+wh,x+jW;return ka+(aC-x)*e1,kb+(aC+x)*kQ-(H or 0)end
aq.P=_
local fC=0
local T,aB={},{}local function aJ(g,k,bf)local i,e=1e9,-1e9
local cw,bC=g[k-1],g[k]for f=1,k,2 do
local ia,ha=g[f],g[f+1]
if(bC<=bf and ha>=bf)or(ha<=bf and bC>=bf)then
local h,H=cw,ia
if bC~=ha then h=cw+(bf-bC)*(ia-cw)/(ha-bC);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cw,bC=ia,ha
end
return i,e
end
local function dY(g)local k=#g
local ec,eH=1e9,-1e9
for f=2,k,2 do local m=g[f];if m<ec then ec=m end;if m>eH then eH=m end end
local bG,aE=N(f7,aV(ec+0.5)),L(jR,aV(eH+0.5))if bG>aE then return end
fC=fC+(aE-bG)*3
for m=bG,aE do T[m],aB[m]=1e9,-1e9 end
local cw,bC=g[k-1],g[k]for f=1,k,2 do
local ia,ha=g[f],g[f+1]
local eB,e7,fD,f5=cw,bC,ia,ha
if e7>f5 then eB,e7,fD,f5=fD,f5,eB,e7 end
local a0,au=-(-e7//1)|0,f5//1|0
if a0<bG then a0=bG end;if au>aE then au=aE end
if e7==f5 then
if a0==au then
if fD<eB then eB,fD=fD,eB end
if eB<T[a0]then T[a0]=eB end;if fD>aB[a0]then aB[a0]=fD end
end
elseif a0<=au then
local v=(fD-eB)/(f5-e7)local h=eB+(a0-e7)*v
for m=a0,au do
if h<T[m]then T[m]=h end;if h>aB[m]then aB[m]=h end
h=h+v
end
end
cw,bC=ia,ha
end
if bG<ec then T[bG],aB[bG]=aJ(g,k,ec)end
if aE>eH then T[aE],aB[aE]=aJ(g,k,eH)end
local ad=(bG-f7)*i2
for m=bG,aE do
local i,e=(T[m]+0.5)//1|0,(aB[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local np,rk=ad+i//gR,ad+e//gR
local A,u=md<<(i%gR)&md,md>>(gR-1-e%gR)if np==rk then ge[np]=ge[np]|(A&u)else
ge[np]=ge[np]|A
for r=np+1,rk-1 do ge[r]=md end
ge[rk]=ge[rk]|u
end
end
ad=ad+i2
end
end
aq.mark=dY
local bQ
local function aa(h,m)local k=#bQ
if k>=112 then local a0=bQ;bQ={a0[k-1],a0[k]};k=2;aq.out[#aq.out+1]=bQ end
bQ[k+1]=h;bQ[k+2]=m
end
local eh=0
local function eJ(h,m)bQ={h,m};aq.out[#aq.out+1]=bQ;eh=eh+1;if eh>=150 then eh=0;c4.pause(1)end end
local function df(h,m)local k=#bQ;if bQ[k-1]~=h or bQ[k]~=m then aa(h,m)end end
local function ae(g)if fC>2500 then fC=0;c4.pause(8)end
local ge,gV,ky,f7,kz,jR=ge,gV,ky,f7,kz,jR
local bv=false
local fD,f5=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local eB,e7=fD,f5
fD,f5=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local b0,b5=fD-eB,f5-e7
local k,A=b0<0 and-b0 or b0,b5<0 and-b5 or b5
if A>k then k=A end
fC=fC+k+2
local qF=f==3 and 0 or 1
if e7<f7 and f5<f7 or e7>jR and f5>jR or eB<ky and fD<ky or eB>kz and fD>kz then
bv=false
elseif eB<ky or fD<ky or eB>kz or fD>kz or e7<f7 or f5<f7 or e7>jR or f5>jR then
local dg,dn=k>0 and b0/k or 0,k>0 and b5/k or 0
local h5,g6=eB,e7
for p=qF,k do
local h,m=(eB+dg*p+0.5)//1|0,(e7+dn*p+0.5)//1|0
local r,d2=0,0
local c6=h>=ky and h<=kz and m>=f7 and m<=jR
if c6 then r=(m-f7)*i2+h//gR;d2=1<<(h%gR);c6=ge[r]&d2==0 end
if c6 then
if not bv then eJ(h,m);bv=true end
gV[r]=gV[r]|d2
elseif bv then df(h5,g6);bv=false end
h5,g6=h,m
end
elseif b0==0 then
local b2=b5<0 and-1 or 1
local d2,sK=1<<(eB%gR),b2*i2
local r=(e7+b2*qF-f7)*i2+eB//gR
for p=qF,k do
if ge[r]&d2==0 then
if not bv then eJ(eB,e7+b2*p);bv=true end
gV[r]=gV[r]|d2
elseif bv then df(eB,e7+b2*(p-1));bv=false end
r=r+sK
end
else
local dg,dn=b0/k,b5/k
local an,hY=eB+0.5,e7-f7+0.5
for p=qF,k do
local h,m=(an+dg*p)//1|0,(hY+dn*p)//1|0
local r,d2=m*i2+h//gR,1<<(h%gR)if ge[r]&d2==0 then
if not bv then eJ(h,m+f7);bv=true end
gV[r]=gV[r]|d2
elseif bv then df((an+dg*(p-1))//1|0,((hY+dn*(p-1))//1|0)+f7);bv=false end
end
end
if bv then df(fD,f5)end
end
end
aq.path=ae
local function ay(c)local g={}for f=1,#c,3 do g[#g+1],g[#g+2]=_(c[f],c[f+1],c[f+2])end
ae(g)end
aq.line=ay
local function fg(c)local g={}for f=1,#c,3 do g[#g+1],g[#g+2]=_(c[f],c[f+1],c[f+2])end
dY(g)end
aq.cover=fg
local function jg(b4,cg,ba,a7,bb,bp,b0,b5,b2)if aq.lod>0 then b2=b2+aq.lod end
local dX=N(math.abs(ba-b4),math.abs(a7-cg),math.abs(bb-b0))
local k=aV(dX/b2)if k<1 then return end
local g,b9={},false
for f=1,k do
local c=f/(k+1)local bj,aE,cU,cV=b4+(ba-b4)*c,cg+(a7-cg)*c,b0+(bb-b0)*c,b5+(bp-b5)*c
if b9 then bj,aE,cU,cV=cU,cV,bj,aE end
b9=not b9
g[#g+1]=bj;g[#g+1]=aE;g[#g+1]=cU;g[#g+1]=cV
end
ae(g)end
aq.hatch=jg
local function lR(i,e,o,v,b2)local b4,cg=_(i[1],i[2],i[3]);local ba,a7=_(e[1],e[2],e[3]);local bb,bp=_(o[1],o[2],o[3]);local b0,b5=_(v[1],v[2],v[3])jg(b4,cg,ba,a7,bb,bp,b0,b5,b2)end
local function GW(b4,cg,ba,a7,H,b,k,r)
local g={}local dX=ba-b4
for f=1,k do
local o=b4+dX*f/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=cg+(a7-cg)*(h-b4)/dX-H
local i,e=m,m-b
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=cg+(a7-cg)*(h-b4)/dX-H end
end
if#g>=4 then ae(g)end
end
local function c_(aY,bT,aK,aZ,fQ,d1,D)D=D or{}local h5,g6=_(aY,aZ,fQ);local g7,cI=_(aK,aZ,fQ);local gJ,na=_(aK,bT,fQ)local b=d1-fQ
local y=D.fl or 1
local sU=b/y
local GS=N(2,L(D.wh or 5,aV(sU*0.5)))if(D.nl or 0)>0 then for f=0,y-1 do GW(h5,g6,g7,cI,f*sU+sU*0.32,GS,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then jg(g7,cI,gJ,na,gJ,na-b,g7,cI-b,D.dark or 3)end
ay({aY,aZ,fQ,aK,aZ,fQ,aK,bT,fQ,aK,bT,d1,aK,aZ,d1,aK,aZ,fQ,aK,aZ,d1,aY,aZ,d1,aY,aZ,fQ})fg({aY,aZ,fQ,aK,aZ,fQ,aK,bT,fQ,aK,bT,d1,aK,aZ,d1,aY,aZ,d1})end
aq.walls=c_
local function iC(aY,bT,aK,aZ,H,fL)
fL=fL or 0.06
ay({aY,aZ,H,aY,bT,H,aK,bT,H,aK,aZ,H,aY,aZ,H})if fL>0 then ay({aY+fL,aZ-fL,H,aY+fL,bT+fL,H,aK-fL,bT+fL,H,aK-fL,aZ-fL,H,aY+fL,aZ-fL,H})end
fg({aY,aZ,H,aY,bT,H,aK,bT,H,aK,aZ,H})end
aq.flat=iC
local function hZ(aY,bT,aK,aZ,H,l,r8,b2)
local u=0.035
aY,bT,aK,aZ=aY-u,bT-u,aK+u,aZ+u
b2=b2 or 3
if r8=='v'then
local A=(aY+aK)/2
lR({aK,aZ,H},{aK,bT,H},{A,bT,H+l},{A,aZ,H+l},N(2,b2-1))ay({aY,aZ,H,aK,aZ,H,A,aZ,H+l,aY,aZ,H,A,aZ,H+l,A,bT,H+l,aK,bT,H,aK,aZ,H})fg({aY,aZ,H,aK,aZ,H,aK,bT,H,A,bT,H+l,A,aZ,H+l})
else
local A=(bT+aZ)/2
lR({aY,aZ,H},{aK,aZ,H},{aK,A,H+l},{aY,A,H+l},b2+2)lR({aK,aZ,H},{aK,bT,H},{aK,A,H+l},{aK,A,H+l},2)ay({aK,bT,H,aK,aZ,H,aK,A,H+l,aK,bT,H,aK,aZ,H,aY,aZ,H,aY,A,H+l,aK,A,H+l})fg({aY,aZ,H,aK,aZ,H,aK,bT,H,aK,A,H+l,aY,A,H+l})
end
end
aq.gable=hZ
local function gc(aY,bT,aK,aZ,H,l,b2)local u=0.035
aY,bT,aK,aZ=aY-u,bT-u,aK+u,aZ+u
local mC,mD=aK-aY,aZ-bT
local i,e,o,v
if mC>=mD then i,e,o,v=aY+mD/2,bT+mD/2,aK-mD/2,bT+mD/2 else i,e,o,v=aY+mC/2,aZ-mC/2,aY+mC/2,bT+mC/2 end
b2=b2 or 3
local qw,kc={i,e,H+l},{o,v,H+l}if mC>=mD then
lR({aY,aZ,H},{aK,aZ,H},kc,qw,b2+2);lR({aK,aZ,H},{aK,bT,H},kc,kc,2)ay({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,aK,aZ,H,o,v,H+l,i,e,H+l,aY,aZ,H})fg({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l})else
lR({aY,aZ,H},{aK,aZ,H},qw,qw,b2+2);lR({aK,aZ,H},{aK,bT,H},kc,qw,2)
ay({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l,aK,aZ,H,i,e,H+l,aY,aZ,H})fg({aY,aZ,H,aK,aZ,H,aK,bT,H,o,v,H+l,i,e,H+l})end
end
aq.hip=gc
local function Fu(aC,x,l,fM,fQ,d1,bN,pG)local h,m=_(aC,x,0)local f=kQ/e1
local g={}local function vZ(bb,bp,jB,a0,au,k)for p=0,k do local i=a0+(au-a0)*p/k;g[#g+1]=bb+jB*math.cos(i);g[#g+1]=bp+jB*f*math.sin(i)end end
local k=l>=7 and 8 or 4
if bN=='dome'or bN=='cone'then
local p={}local b=bN=='dome'and fM or fM*2
if bN=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fM*math.cos(i);p[#p+1]=m-d1-b*math.sin(i)end
else p={h-fM-1,m-d1,h,m-d1-b,h+fM+1,m-d1}end
for B=1,L(4,aV(fM/2))do local i=B/(aV(fM/2)+1);local c=bN=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fM*i;p[#p+1]=m-d1+1;p[#p+1]=h+fM*i;p[#p+1]=m-d1-b*c;p[#p+1]=h+fM*i;p[#p+1]=m-d1+1 end
ae(p)local A={}if bN=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fM*math.cos(i);A[#A+1]=m-d1-b*math.sin(i)end else A={h-fM-1,m-d1,h,m-d1-b,h+fM+1,m-d1}end
dY(A)else
vZ(h,m-d1,fM,0,2*math.pi,2*k);ae(g);dY(g);g={}end
if(pG or 2)>0 and l>=2 then
local p,b9={},false
local i=l*0.25
while i<l do
local c=i/l
local bf=(1-c*c)^0.5*f
local bj,aE,cU,cV=h+i,m-fQ+l*bf,h+fM*c,m-d1+fM*bf
if b9 then bj,aE,cU,cV=cU,cV,bj,aE end
b9=not b9
p[#p+1]=bj;p[#p+1]=aE;p[#p+1]=cU;p[#p+1]=cV
i=i+(pG or 2)+aq.lod
end
if#p>=4 then ae(p)end
end
g={h-fM,m-d1}vZ(h,m-fQ,l,math.pi,0,k)g[#g+1]=h+fM;g[#g+1]=m-d1
ae(g);dY(g)end
aq.round=Fu
local function pJ(aC,x,l,Eb)local h,m=_(aC,x,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*kQ/e1*math.sin(i)end
ae(g);if Eb then dY(g)end
end
aq.disc=pJ
local function bh(aC,x,n,mF)local h,m=_(aC,x,0)if mF then
local g,r={},n*0.36
for p=0,3 do
local bf=m-n+n*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bf;g[#g+1]=h-i;g[#g+1]=bf+n*0.2;g[#g+1]=h+i;g[#g+1]=bf+n*0.2
g[#g+1]=h+1;g[#g+1]=bf+n*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bf+n*0.13
end
g[#g+1]=h;g[#g+1]=m-2;g[#g+1]=h;g[#g+1]=m
ae(g);dY({h,m-n,h-r,m-2,h+r,m-2})
else
local l=n*0.36
local bp=m-n*0.62
local g,A={h,m,h,bp+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+aV(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bp+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bf=bp+l*0.75-p
local iD=N(0,l*l-(bf-bp)*(bf-bp))^0.5
local i,e=h+iD*0.1,h+iD*0.9
if aV(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bf;g[#g+1]=e;g[#g+1]=bf
p=p+2+aq.lod
end
ae(g);dY(A);dY({h-1,m,h+1,m,h+1,bp,h-1,bp})end
end
aq.tree=bh
function aq.flag(aC,x,H,b)
local h,m=_(aC,x,H)ae({h,m,h,m-b,h+8,m-b+1,h+8,m-b+5,h,m-b+5,h,m-b+2,h+8,m-b+3})end
function aq.cross(aC,x,H,n)local h,m=_(aC,x,H)ae({h,m,h,m-n,h,m-n*0.65,h-n*0.3,m-n*0.65,h+n*0.3,m-n*0.65})end
function aq.redcross(aC,x,H,n)local h,m=_(aC,x,H)local i=n/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=m+p;g[#g+1]=h+i-2;g[#g+1]=m+p end
ae(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=m-i+2;g[#g+1]=h+p;g[#g+1]=m+i-2 end
ae(g)g={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}ae(g);dY(g)end
function aq.smoke(aC,x,H,n)
local h,m=_(aC,x,H)local g={}for p=0,3 do
local bb,bp,l=h+3+p*n*0.9,m-3-p*n*0.55,2+p*1.3
for i=0,5 do g[#g+1]=bb-l*math.cos(i*1.05);g[#g+1]=bp-l*math.sin(i*1.05)end
end
ae(g)end
function aq.car(aC,x,BW)local h,m=_(aC,x,0)local f=kQ/e1*(BW and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=m+i*f-p;g[#g+1]=h+e;g[#g+1]=m+e*f-p end
ae(g)ae({h-3,m-3*f-4,h-2,m-2*f-6,h+2,m+2*f-6,h+3,m+3*f-4})dY({h-5,m-5*f-4,h+5,m+5*f-4,h+5,m+5*f,h-5,m-5*f})end
local G1,F_,uD=string.byte,string.pack,table.unpack
local mc,cm={},{}function aq.pack(g)local k=#g
local y=mc[k]if not y then y='>'..string.rep('I2',k);mc[k]=y end
for f=1,k do
local x=math.floor(g[f]+0.5)+1024
cm[f]=x<0 and 0 or x>65535 and 65535 or x
end
return F_(y,uD(cm,1,k))end
local Gb,Gr=string.unpack,table.pack
function aq.unpack(n)local k=#n//2
local y=mc[k]if not y then y='>'..string.rep('I2',k);mc[k]=y end
local g=Gr(Gb(y,n))g[k+1],g.n=nil,nil
for B=1,k do g[B]=g[B]-1024 end
return g,k
end
function aq.show(t,F)for f=1,#F do
local g,k=F[f],nil
if type(g)=='string'then g,k=aq.unpack(g)else k=#g end
if k>=4 then t:polyline(g)elseif k==2 then t:line(g[1],g[2],g[1],g[2])end
end
end
function aq.tidy(cZ)cZ=cZ or 18
local kq=13
local fo,k=aq.out,0
for C,g in ipairs(fo)do
local dX=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
dX=dX+(i>e and i or e);if dX>=3 then break end
end
if dX>=3 then k=k+1;fo[k]=g end
end
for j=#fo,k+1,-1 do fo[j]=nil end
aq.out,ge,T,aB,bQ={},{},{},{},nil
local kM={}local function cB(h,m,x)local I=(m//kq)*64+h//kq;local o=kM[I];if not o then o={};kM[I]=o end;o[#o+1]=x end
for f=1,k do local g=fo[f];cB(g[1],g[2],f);cB(g[#g-1],g[#g],-f)end
local function GJ(eB,e7,fD,f5,v)if v<=2 then return true end
local tE=0
local gV=gV
local dg,dn=(fD-eB)/v,(f5-e7)/v
local an,hY=eB+0.5,e7-f7+0.5
for p=1,v-1 do
local h=(an+dg*p)//1|0
if gV[((hY+dn*p)//1|0)*i2+h//gR]>>h%gR&1==0 then tE=tE+1;if tE>1 then return false end end
end
return true
end
local function Eq(h,m)local ar,cR=nil,cZ+1
local bb,bp=h//kq,m//kq
for ee=0,2 do
for kO=bp-ee,bp+ee do for kN=bb-ee,bb+ee do
if ee==0 or kO==bp-ee or kO==bp+ee or kN==bb-ee or kN==bb+ee then
local o=kM[kO*64+kN]if o then
for B=#o,1,-1 do
local x=o[B]local f=x<0 and-x or x
if not fo[f]then o[B]=o[#o];o[#o]=nil
else
local g=fo[f]local cw,bC=g[1],g[2]if x<0 then cw,bC=g[#g-1],g[#g]end
local v=N(math.abs(cw-h),math.abs(bC-m))if v<cR and GJ(h,m,cw,bC,v)then ar,cR=x,v end
end
end
end
end
end end
if ar and cR<=ee*kq then break end
end
return ar
end
local cs,lZ={},0
local bQ
local uG=0
local function aa(h,m)if#bQ>=112 then local i,e=bQ[#bQ-1],bQ[#bQ];bQ={i,e};cs[#cs+1]=bQ end
if bQ[#bQ-1]~=h or bQ[#bQ]~=m then bQ[#bQ+1]=h;bQ[#bQ+1]=m end
end
for n=1,k do
if fo[n]then
bQ={};cs[#cs+1]=bQ
local x=n
while x do
local f=x<0 and-x or x
local g=fo[f]fo[f]=false
if x>0 then
if#bQ+#g<=112 then
local k,a0=#bQ,1
if k>0 and bQ[k-1]==g[1]and bQ[k]==g[2]then a0=3 end
table.move(g,a0,#g,k+1,bQ)else for B=1,#g,2 do aa(g[B],g[B+1])end end
else for B=#g-1,1,-2 do aa(g[B],g[B+1])end end
uG=uG+1;if uG%25==0 then c4.pause(8)end
x=Eq(bQ[#bQ-1],bQ[#bQ])end
while lZ<#cs do
lZ=lZ+1
cs[lZ]=aq.pack(cs[lZ])end
end
end
aq.out=cs
ge,gV={},{}return cs
end
end
do
local a=Sim
local aq,af,w,bX,a5=a.Iso,a.K,a.Town,a.W,a.hash
local aV,L,N=math.floor,math.min,math.max
local function aS(x)return aV(x+0.5)end
local V=a.clamp
local c_,iC,hZ,gc,eR,bh,ay,fg,_=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local er=6
local hn,iW,rx,li,nx,ry=40,30,240,130,526,165
local dh={cache=nil}a.TownArt=dh
local function ek(aC,x,r,v,b,l,r8,tN)hZ(aC,x,aC+r,x+v,b,l,r8);c_(aC,x,aC+r,x+v,0,b,{nl=tN or 2,wh=4})end
local function eA(aY,bT,aK,aZ,b,Dc,tN,r)iC(aY,bT,aK,aZ,b);c_(aY,bT,aK,aZ,0,b,{nl=tN,fl=Dc,w=r or 2})end
local function Ct(aY,aZ,aK,fQ,d1,k)local c={}for f=0,k-1 do
local aC=aY+(aK-aY)*(f+0.5)/k
local h,m=_(aC,aZ,0)for p=0,2 do local i,e=m-fQ,m-d1;if p%2==1 then i,e=e,i end;c[#c+1]=h-1+p;c[#c+1]=i;c[#c+1]=h-1+p;c[#c+1]=e end
if f<k-1 then local cU,cV=_(aY+(aK-aY)*(f+1.5)/k,aZ,0);c[#c+1]=h+1;c[#c+1]=m-d1;c[#c+1]=cU-1;c[#c+1]=cV-d1;c[#c+1]=cU-1;c[#c+1]=cV-fQ end
end
aq.path(c)end
local function oL(aY,bT,aK,aZ,b,l,k)hZ(aY,bT,aK,aZ,b,l,'v',3)Ct(aY+0.02,aZ,aK-0.02,1,b-1,k)c_(aY,bT,aK,aZ,0,b,{})ay({aY-0.04,aZ+0.05,0,aK+0.04,aZ+0.05,0,aK+0.04,bT,0})end
local function lx(aY,bT,aK,aZ)local c={}
local function fm(i,e,o,v,k)for f=0,k do local p=f/k;local aC,x=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do c[#c+1]=aC;c[#c+1]=x;c[#c+1]=H end end end
fm(aY,aZ,aK,aZ,7);fm(aK,aZ,aK,bT,7)ay(c)end
local function ms(aY,bT,aK,aZ,k)local c={}for f=0,k do local aC=aY+(aK-aY)*f/k;local i,e=bT,aZ;if f%2==1 then i,e=e,i end;for C,r in ipairs({aC,i,0,aC,e,0})do c[#c+1]=r end end
ay(c)end
local function lS(x)local c={}for f=0,10 do local aC=f/10;for C,r in ipairs({aC,x-0.03,0,aC,x+0.07,0,aC,x+0.04,0,L(1,aC+0.1),x+0.04,0,L(1,aC+0.1),x,0,aC,x,0,aC,x-0.03,0})do c[#c+1]=r end end
ay(c)end
local function l2(aY,aK,x,b,f3)iC(aY,x-0.05,aK,x+0.05,b,0);c_(aY,x-0.05,aK,x+0.05,1,b,{nl=f3,wh=3,dark=2})end
local function r7(aY,aK,x,H)local c={}for f=0,6 do local aC=aY+(aK-aY)*f/6;for C,r in ipairs(f%2==0 and{aC,x,H,aC,x+0.1,H-4}or{aC,x+0.1,H-4,aC,x,H})do c[#c+1]=r end end
for C,r in ipairs({aK,x+0.1,H-4,aY,x+0.1,H-4,aY,x,H,aK,x,H})do c[#c+1]=r end
ay(c);fg({aY,x,H,aK,x,H,aK,x+0.1,H-4,aY,x+0.1,H-4})
end
local function nV(aC,x,b)local h,m=_(aC,x,0)local c={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-b;if p%2==1 then i,e=e,i end;c[#c+1]=h+p;c[#c+1]=i;c[#c+1]=h+p;c[#c+1]=e end
aq.path(c)end
local function gW()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
local aH={}aH[1]=function(n)bh(0.86,0.86,13);bh(0.62,0.92,12)aq.flag(0.5,0.4,24,14);gc(0.14,0.2,0.86,0.58,17,8);nV(0.5,0.58,7);c_(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
aH[2]=function()aq.flag(0.42,0.42,40,10);eR(0.42,0.42,9,9,20,29,'dome')
oL(0.3,0.5,0.56,0.8,15,7,4)eA(0.1,0.16,0.88,0.6,18,2,8);bh(0.85,0.85,13);bh(0.1,0.9,12);return 46
end
aH[3]=function()aq.redcross(0.42,0.34,46,13)eA(0.52,0.54,0.88,0.84,13,1,3);eA(0.14,0.16,0.74,0.54,36,4,6);aq.car(0.3,0.8,true);bh(0.12,0.78,11);return 56
end
aH[22]=function()aq.redcross(0.4,0.4,30,11);eA(0.16,0.2,0.7,0.62,21,2,5);bh(0.84,0.7,15);bh(0.8,0.88,12);bh(0.4,0.86,10);return 40 end
aH[23]=function()ek(0.12,0.18,0.6,0.36,15,10,'u',5);bh(0.84,0.36,15);bh(0.86,0.66,14);ay({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lx(0.08,0.1,0.94,0.92);return 34 end
aH[4]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)iC(0.16,0.18,0.76,0.66,22);nV(0.46,0.66,8)c_(0.16,0.18,0.76,0.66,18,22,{dark=1});c_(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
aH[5]=function()iC(0.14,0.56,0.86,0.8,11,0);l2(0.2,0.5,0.7,7,5);l2(0.55,0.85,0.7,7,5)
ay({0.16,0.8,0,0.16,0.8,11});ay({0.5,0.8,0,0.5,0.8,11});ay({0.84,0.8,0,0.84,0.8,11})eA(0.14,0.16,0.6,0.4,14,1,5,3);bh(0.8,0.28,14);return 24
end
aH[6]=function()l2(0.02,0.3,0.84,9,4);l2(0.34,0.62,0.84,9,4);l2(0.66,0.9,0.84,10,2);lS(0.84)
local h,m=_(0.5,0.56,33)gc(0.4,0.36,0.6,0.56,40,12);aq.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});c_(0.4,0.36,0.6,0.56,14,40,{})gc(0.08,0.28,0.92,0.58,14,8);c_(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
aH[7]=function()l2(0.3,0.62,0.8,8,0);l2(0.64,0.86,0.8,12,1);lS(0.8);ek(0.12,0.14,0.34,0.46,13,8,'v',1);ek(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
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
local h,m=_(0.44,0.68,13);aq.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})gc(0.16,0.22,0.74,0.66,20,9);c_(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bh(0.86,0.56,14);bh(0.6,0.88,11);return 36
end
aH[20]=function(n,cW)local b=cW>=1950 and 52 or 34;eA(0.24,0.22,0.68,0.64,b,aV(b/7),5);eA(0.16,0.2,0.86,0.8,8,1,7);return b+6 end
aH[11]=function()gc(0.66,0.24,0.84,0.42,42,9);c_(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})iC(0.12,0.26,0.64,0.68,17);for f=0,2 do local aY,aK=0.16+f*0.16,0.27+f*0.16;ay({aY,0.68,0,aY,0.68,11,aK,0.68,11,aK,0.68,0,aY,0.68,4,aK,0.68,4,aK,0.68,8,aY,0.68,8})end
c_(0.12,0.26,0.64,0.68,0,17,{});aq.car(0.46,0.88,true);return 54
end
aH[12]=function()oL(0.2,0.14,0.8,0.7,19,12,6);bh(0.12,0.88,11);bh(0.9,0.82,12);return 38 end
aH[13]=function(n,C,C,cr)if not cr then aq.smoke(0.2,0.2,60,8);aq.smoke(0.4,0.2,50,7)end
eR(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aY,aK=0.08+f*0.17,0.25+f*0.17
ay({aY,0.84,14,aY,0.84,23,aK,0.84,14,aK,0.38,14,aY,0.38,23,aY,0.84,23})local i,e={_(aY,0.84,23)},{_(aY,0.38,23)};local o,v={_(aK,0.38,14)},{_(aK,0.84,14)}aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fg({aY,0.84,14,aY,0.84,23,aY,0.38,23,aK,0.38,14,aK,0.84,14})
end
c_(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eR(0.2,0.2,4,3,0,60);eR(0.4,0.2,4,3,0,50);lx(0.04,0.04,0.96,0.95);return 62
end
aH[14]=function()local h,m=_(0.56,0.7,0)aq.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
aq.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})aq.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});aq.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
ay({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do ay({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
ek(0.14,0.1,0.42,0.34,10,10,'v',0);eR(0.78,0.26,3,3,0,22);return 30
end
aH[15]=function(C,C,C,cr)if not cr then aq.smoke(0.74,0.6,38,9)end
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
r7(0.18,0.68,0.64,11)if b>20 then iC(0.16,0.22,0.7,0.64,b)else gc(0.16,0.22,0.7,0.64,b,8)end
if b>20 then c_(0.16,0.22,0.7,0.64,12,b,{nl=5,wh=5})end
c_(0.16,0.22,0.7,0.64,0,L(b,12),{nl=3,w=5,wh=4});if b<=20 then c_(0.16,0.22,0.7,0.64,12,b,{})end
bh(0.86,0.5,12);bh(0.5,0.9,10);return b+10
end
aH[21]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do hZ(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);ay({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});ay({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});eA(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
aH.hall=function(n)aq.flag(0.46,0.5,70,12);gc(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);aq.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})c_(0.37,0.42,0.57,0.62,10,46,{});gc(0.1,0.2,0.88,0.6,20,9)c_(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bh(0.14,0.86,11);bh(0.86,0.84,12);return 82
end
aH.flat=function(n)eA(0.18,0.22,0.82,0.54,60,9,7);bh(0.3,0.8,12);bh(0.7,0.82,13);aq.car(0.5,0.94,n%2==0);return 62 end
aH.bc=function(n)eA(0.3,0.24,0.66,0.58,76,12,6,3);eA(0.16,0.18,0.86,0.76,9,1,8);ay({0.48,0.4,76,0.48,0.4,92});aq.car(0.5,0.94,n%2==0);return 92 end
aH.sq=function()for f=0,3 do local i=0.8+f*1.57;bh(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;aq.disc(0.5,0.5,9);aq.disc(0.5,0.5,19);return 24 end
aH.bank=function()oL(0.22,0.2,0.78,0.72,22,10,5);aq.car(0.5,0.92,true);return 40 end
aH.club=function(n)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
eA(0.14,0.2,0.74,0.64,18,1,0);nV(0.42,0.64,9);bh(0.88,0.7,13);return 34
end
aH.church=function(n)bh(0.86,0.86,14);bh(0.9,0.5,13)if n%2==0 then aq.cross(0.3,0.66,56,11);eR(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);gc(0.2,0.56,0.4,0.76,38,28,2)end
c_(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});hZ(0.34,0.2,0.7,0.72,17,14,'v',3);c_(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
aH.park=function(n)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bh(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);aq.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});aq.path({h-10,m+2,h-4,m+3})aq.disc(0.52,0.56,15,true);aq.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bh(o[1],o[2],o[3])end
return 26
end
local function ko(n,Gk)local R={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(R)do if not(Gk and(f+n)%2==0 or aq.lod>0 and f%3==2)then bh(o[1],o[2],15+(n*7+f*5)%7,(n+f*3)%5<3)end end
return 26
end
local function eS(n)local b=n%3
if b==0 then ms(0.1,0.1,0.9,0.9,9)elseif b==1 then local c={};for f=0,9 do local x=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,x,0,e,x,0})do c[#c+1]=r end end;ay(c)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eR(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function m9(n)local function ri(aY,bT,aK,aZ,k,pG)local c,A={aY,bT,0},{}for f=0,k do local p=f/k;local H=f%2==0 and 15-(n+f)%3*3 or 5+(n+f)%4*2;for C,r in ipairs({aY+(aK-aY)*p,bT+(aZ-bT)*p,H})do c[#c+1]=r end end
for C,r in ipairs({aK,aZ,0,aY,bT,0})do c[#c+1]=r end
ay(c)if pG then local i,e,o,v={_(aY,bT,0)},{_(aK,aZ,0)},{_(aK,aZ,8)},{_(aY,bT,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fg(c)end
for f=0,3 do local h,m=_(0.2+f*0.2,0.84+(f%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
ri(0.2,0.66,0.72,0.66,4);ri(0.72,0.66,0.72,0.2,3,true)ay({0.3,0.3,0,0.6,0.5,16});ri(0.2,0.2,0.2,0.62,3);ri(0.2,0.2,0.72,0.2,4)return 24
end
local function Al(n)for f=0,3 do local h,m=_(0.25+(f*37+n*13)%50/100,0.25+(f*23+n*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
local function lb(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.7-f*0.22+(n+f)%3*0.1,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
local function f4()ay({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ay({0.3,0.3,55,0.3,0.3,34})
c_(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do ay({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
ay({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ay({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);aq.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
local function GY()aq.smoke(0.8,0.3,40,7);eR(0.8,0.3,3,2,0,40);hZ(0.1,0.16,0.4,0.84,13,9,'v');c_(0.1,0.16,0.4,0.84,0,13,{nl=2});hZ(0.42,0.4,0.72,0.84,13,9,'v');c_(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function xu(aC,x,l)
local h,m=_(aC,x,0)local c={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}aq.path(c);for f=0,4 do local i=h-l*0.6+f*l*0.3;aq.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
aq.mark(c)end
local cb={hut=function(n,C,C,C,x)
if x==2 then bh(0.84,0.72,15,true);ek(0.16,0.2,0.44,0.4,11,10,'v',2);ms(0.14,0.72,0.56,0.9,6);ms(0.66,0.14,0.92,0.5,4);return 28
elseif x==3 then ek(0.4,0.3,0.46,0.36,11,10,'u',2);ek(0.12,0.62,0.22,0.22,7,6,'v',0);bh(0.84,0.84,12);lx(0.08,0.08,0.94,0.94);return 26
elseif x==4 then bh(0.2,0.3,16);bh(0.8,0.8,13,true);ek(0.4,0.36,0.3,0.3,8,8,n%2==0 and'u'or'v',1);return 24
elseif x==5 then bh(0.84,0.3,14);ek(0.2,0.2,0.46,0.4,12,10,'v',2);iC(0.2,0.6,0.66,0.8,7);for f=0,3 do ay({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;ay({0.66,0.6,0,0.66,0.6,7});return 28 end
bh(0.18,0.8,13);ek(0.28,0.24,0.5,0.4,12,11,n%2==0 and'u'or'v',3);lx(0.1,0.12,0.92,0.92);return 28
end,house=function(n,C,C,C,x)if x==2 then
eR(0.3,0.34,2,2,0,30);gc(0.16,0.2,0.7,0.66,15,9);c_(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bh(0.86,0.84,13);lx(0.08,0.08,0.94,0.94);return 30
elseif x==3 then
ek(0.2,0.22,0.46,0.44,12,18,'v',2);ay({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bh(0.84,0.3,14);ms(0.6,0.72,0.92,0.92,4);return 34
elseif x==4 then ek(0.52,0.5,0.34,0.32,9,9,'u',2);ek(0.14,0.16,0.34,0.34,10,9,'v',1);bh(0.8,0.26,14);bh(0.24,0.78,12);return 28 end
bh(0.84,0.72,15);ek(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);ms(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(n,C,C,C,x)if x==2 then
hZ(0.08,0.3,0.92,0.6,9,7,'u',6);c_(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});ay({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif x==3 then eA(0.16,0.24,0.8,0.6,20,2,5);c_(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bh(0.3,0.84,12);bh(0.7,0.86,11);return 26
elseif x==4 then
hZ(0.2,0.22,0.74,0.62,20,10,'v');c_(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})ay({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bh(0.88,0.8,11);return 32 end
for f=2,0,-1 do ek(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bh(0.36,0.84,10);bh(0.74,0.86,11);return 30
end,tenement=function(n,C,C,C,x)if x==2 then eA(0.14,0.2,0.84,0.5,34,4,8);c_(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eR(0.3,0.3,2,2,34,42);eR(0.7,0.3,2,2,34,42);bh(0.5,0.8,13);return 44
elseif x==3 then
eA(0.12,0.14,0.4,0.86,30,4,3);eA(0.4,0.14,0.88,0.4,30,4,6);bh(0.66,0.66,14);bh(0.8,0.84,11);return 34
elseif x==4 then
hZ(0.16,0.22,0.82,0.52,30,9,'u',5);c_(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bh(0.3,0.8,12);return 42 end
eA(0.14,0.2,0.84,0.5,32,4,8);bh(0.3,0.76,13);bh(0.62,0.8,14);return 36
end,block=function(n,C,C,C,x)if x==2 then eA(0.3,0.3,0.7,0.66,78,12,4);bh(0.84,0.8,12);bh(0.16,0.86,13);aq.car(0.5,0.95,n%2==0);return 80
elseif x==3 then eA(0.06,0.3,0.94,0.54,40,6,11);bh(0.3,0.8,12);bh(0.7,0.84,13);aq.car(0.5,0.95,true);return 42 end
eA(0.2,0.24,0.8,0.56,54,8,7);bh(0.84,0.8,12);bh(0.5,0.86,13);aq.car(0.5,0.95,n%2==0);return 56
end,farm=function(n)bh(0.86,0.2,13);ms(0.5,0.5,0.92,0.92,7);ek(0.1,0.56,0.3,0.3,8,8,'u',1);ek(0.14,0.14,0.4,0.3,11,9,'v',2);lx(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.86-f*0.04,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=_(0.7,0.66,0);aq.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})ay({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});ay({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
ek(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(n)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
aq.smoke(0.2,0.2,30,6);eR(0.2,0.2,3,2,0,30);hZ(0.1,0.28,0.76,0.52,12,9,'u',4);c_(0.1,0.28,0.76,0.52,0,12,{nl=0});bh(0.2,0.86,13,true);return 34
end,mine=function(n)xu(0.68,0.72,17);xu(0.3,0.8,12)ay({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})ay({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})ek(0.62,0.14,0.28,0.3,14,8,'v',1);ek(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=GY,factory=function(n,m,o,cr)return aH[13](n,m,o,cr)end,plant=function(n,m,o,cr)return aH[15](n,m,o,cr)end,market=function()return aH[21]()end,shop=function(n)return aH[19](n)end,store=function(n,m)return aH[20](n,m)end,
tavern=function(n)r7(0.2,0.62,0.62,10);gc(0.16,0.2,0.7,0.6,14,9);c_(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bh(0.86,0.36,13);return 26 end,cafe=function(n)r7(0.18,0.7,0.66,10);iC(0.16,0.22,0.72,0.64,14);c_(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do aq.disc(0.3+f*0.2,0.86,4)end;bh(0.88,0.5,12);return 24 end,
restaurant=function(n)return aH.club(n)end,inn=function(n)ek(0.56,0.5,0.32,0.34,11,9,'u',2);gc(0.12,0.16,0.6,0.46,22,9);c_(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lx(0.08,0.08,0.94,0.94);return 34 end,bank=function()return aH.bank()end,
bath=function(n)aq.smoke(0.72,0.3,30,7);eR(0.72,0.3,3,2,0,30);ek(0.14,0.24,0.5,0.42,11,9,'u',2);eR(0.8,0.74,7,7,0,8);bh(0.2,0.86,12);return 34 end,church=function(n)return aH.church(n)end,club=function(n)aq.flag(0.4,0.4,22,12);gc(0.14,0.2,0.78,0.62,16,9);nV(0.46,0.62,8);c_(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bh(0.88,0.8,13);return 34 end,
cinema=function(n)return aH.club(n)end,theatre=function()return aH[12]()end,library=function()oL(0.3,0.5,0.62,0.74,13,6,3);eA(0.16,0.18,0.8,0.52,18,2,6);bh(0.86,0.84,13);bh(0.14,0.86,12);return 30 end,stadium=function()aq.disc(0.5,0.5,34);aq.disc(0.5,0.5,26);aq.disc(0.5,0.5,16)
ay({0.5,0.26,0,0.5,0.74,0});aq.flag(0.14,0.14,0,16);aq.flag(0.86,0.14,0,16);return 18
end,park=function(n)return aH.park(n)end,school=function(n)return aH[1](n)end,college=function(n)aq.smoke(0.8,0.26,34,6);eR(0.8,0.26,3,2,0,34);iC(0.12,0.2,0.7,0.6,24);nV(0.42,0.6,8);c_(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bh(0.84,0.8,13);return 40 end,
university=function()return aH[2]()end,clinic=function()return aH[22]()end,hospital=function()return aH[3]()end,pharmacy=function(n)aq.redcross(0.44,0.42,22,8);gc(0.2,0.24,0.68,0.6,14,8);c_(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bh(0.86,0.6,13);bh(0.3,0.88,11);return 32 end,
townhall=function(n)return aH.hall(n)end,post=function()return aH[10]()end,police=function()return aH[4]()end,fire=function()return aH[11]()end,court=function()aq.flag(0.5,0.44,30,12);oL(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(n)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});eA(0.16,0.2,0.74,0.64,24,3,6);bh(0.88,0.76,12);return 36 end,
station=function()return aH[6]()end,depot=function()return aH[5]()end,port=function(n)for f=0,3 do local h,m=_(0.2+f*0.2,0.92,0);aq.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=_(0.6,0.78,0);aq.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});aq.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});aq.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
ay({0.06,0.66,0,0.94,0.66,0});for f=0,5 do ay({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
ek(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function CY(c,v,n)local o=bX.raw(c.cells[v])if o=='f'or o=='H'then if n%3>0 then return ko(n,n%2==0)end
elseif o=='a'then if n%3==0 then return eS(n)end
elseif n%5==0 then return ko(n,true)end
return Al(n)end
local function CR(c,v,k)local n=a5(a.st.seed,c.id*43+k,841)%1000
local f,g=w.at(c,k)if not f then return CY(c,v,n)end
local dJ=w.stageOf(g)
if dJ==1 then return f4()end
if w.condOf(g)==0 then return m9(n)end
if dJ==2 then gW()end
local y=cb[f.id]return y and y(n,a.year(),1,dJ==2,f.v)or 20
end
local function ER(c,v,j,B,ns,ro)local n=a5(a.st.seed,c.id*53+v*400+(j+9)*20+B+9,843)%1000
if ns and B-j>=7 then return lb(n)end
if ro and n%4==0 and aq.lod==0 then return ko(n,true)end
if n%3==0 then Al(n)end
end
local function ln(c,v)aq.begin(0,li,479,nx,hn,iW,rx,ry)local f0={}local dt=c.cells[v]local ns,ro=false,false
for p=1,6 do
local bV=bX.side(dt,p)if bV and(bX.land(bV)=='w'or bX.river(dt,bV))then ns=true end
if bV and bX.land(bV)=='f'then ro=true end
end
for K=18,-8,-1 do
for j=N(-5,K-11),L(11,K+5)do
local B=K-j
local h,m=rx+(j-B)*hn,ry+(j+B+1)*iW
if h>-hn and h<480+hn and m>li-iW and m<nx+iW+30 then
aq.at(j,B)if j>=0 and j<er and B>=0 and B<er then
local k=(v-1)*er*er+B*er+j+1
f0[B*er+j+1]=CR(c,v,k)or 10
ay({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+B)%2==0)then ER(c,v,j,B,ns,ro)end
end
end
end
aq.at(0,0)
for f=0,3 do aq.car(0.6+(c.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do ay({i,6,0,i,11,0});ay({i,0,0,i,-6,0});ay({6,i,0,11,i,0});ay({0,i,0,-6,i,0})end
return aq.tidy(),f0
end
local function oI(c,v)local K=0
for k=(v-1)*36+1,v*36 do local g=c.plots[k];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return c.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function dh.stale(c,v)return not(dh.cache and dh.cache.key==oI(c,v))end
local function w2(c,v)return'art'..c.id..'_'..v..'.txt'end
local function cs(c,v,o)if not(ctx and ctx.storage)then return end
local ca={o.key,table.concat(o.tall,',')}for f=1,#o.out do ca[#ca+1]=table.concat((aq.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(w2(c,v),table.concat(ca,'\n'))end)end
local function qb(c,v,I)if not(ctx and ctx.storage)then return end
local ac,n=pcall(function()return ctx.storage:read(w2(c,v))end)if not ac or type(n)~='string'or n:sub(1,#I+1)~=I..'\n'then return end
local o,k={key=I,out={},tall={}},0
for aJ in n:gmatch('[^\n]+',#I+2)do
k=k+1
local g=k==1 and o.tall or{}local f=0
for x in aJ:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(x))end
if k>1 then o.out[k-1]=aq.pack(g)end
end
if#o.out>0 then return o end
end
function dh.ready(c,v)local o=dh.cache
local I=oI(c,v)if o and o.key==I then return o end
dh.cache=nil
o=qb(c,v,I)if not o then
local F,f0
for D_=0,3 do aq.lod=D_;F,f0=ln(c,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do f0[k]=(f0[k]or 10)//1 end
o={key=I,out=F,tall=f0}cs(c,v,o)end
dh.cache=o
return o
end
function dh.forget()dh.cache=nil end
function dh.draw(t,c,v)local o=dh.ready(c,v)aq.show(t,o.out)return o
end
function dh.spot(k)local j,B=(k-1)%er,(k-1)//er;return rx+(j-B)*hn,ry+(j+B+1)*iW end
function dh.touch(h,m)local f0=dh.cache and dh.cache.tall or{}for K=2*er-2,0,-1 do
for j=N(0,K-er+1),L(er-1,K)do
local k=(K-j)*er+j+1
local bb,bp=dh.spot(k)local b0=math.abs(h-bb)if b0<=hn and m<=bp+iW*(1-b0/hn)and m>=bp-N((f0[k]or 0)*(b0<hn*0.62 and 1 or 0),iW*(1-b0/hn))then return k end
end
end
end
function dh.pick(t,k)local h,m=dh.spot(k)local b=dh.cache and dh.cache.tall[k]or 20
t:polyline({h-hn+3,m,h,m-iW+3,h+hn-3,m})for p=0,3 do t:polyline({h-hn+1+p,m,h,m+iW-1-p,h+hn-1-p,m})end
local bC=N(li+24,m-b-4)local g,b9={},false
for f=0,16 do
local r=f<=7 and f or aV((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if b9 then i,e=e,i end;b9=not b9
g[#g+1]=i;g[#g+1]=bC-f;g[#g+1]=e;g[#g+1]=bC-f
end
t:rect(h-9,bC-18,19,13,{fill=true,color=0});t:polyline(g);t:rect(h-2,bC-12,5,5,{fill=true,color=0})
end
function dh.label(t,k,n,aQ)local h,m=dh.spot(k)local r=a.U.width(n,16)+(aQ and 14 or 10)local h5,g6=V(h-r//2,2,478-r),m+iW-15
if g6+20>nx then g6=nx-20 end
t:rect(h5,g6,r,19,{fill=true,color=0});t:rect(h5,g6,r,19)if aQ then t:rect(h5,g6,4,19,{fill=true})end
t:text(h5+(aQ and 9 or 5),g6,n,{font=a.U.font(16)})end
end
do
local a=Sim
local bX,w,a5=a.W,a.Town,a.hash
local P={big=false}a.Map=P
local aV,N,L,vN=math.floor,math.max,math.min,math.abs
local function aS(x)return aV(x+0.5)end
local V=a.clamp
local iv,i3,A7=82,575,319
local kw,kx={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local Z,fn,ce={},0,0
local nw,mo={fill=true},{fill=true,color=0}local c4={}local function qK(h,m,r,b,ni,t)local av,sf=N(iv,m),L(i3+1,m+b)if av>=sf then return end
if t then t:rect(h,av,r,sf-av,ni==0 and mo or nw)else Z[#Z+1]={h,av,r,sf-av,ni}end
end
function c4.cut(h,m,r,b)qK(h,m,r,b,0)end
function c4.ink(h,m,r,b)qK(h,m,r,b,1)end
function c4.box(h,m,r,b)qK(h,m,r,b,3)end
local function aT(h,m,n,dS)Z[#Z+1]={h,m,n,dS,2}end
local function fc(j,n,k)return a5(ce,j,n)%k+1 end
local function J(j)local o=bX.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bX.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aB(j)local o=bX.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function db(j)local C,m=bX.xy(j);return m<bX.h//3 and 1 or 2 end
local function DC()return false end
local cN,pM=bX.side,bX.ekey
local A5,o6=560,56
local eO=A5
local function rb(t,ao)local C,b8=t:polyline(ao)if b8=='limit_exceeded'then error(b8,0)end
end
local function nh(ao,t)if#ao<4 then return end
if t then return rb(t,ao)end
fn=fn+1
Z[#Z+1]=a.Iso.pack(ao)end
local function dG(h,m,r,b)fn=fn+1;c4.ink(h,m,r,b)end
local function wu(bj,aE,cU,cV)if bj>=0 and cU>=0 and bj<=479 and cU<=479 and aE>=iv and cV>=iv and aE<=i3 and cV<=i3 then
return aV(bj+0.5),aV(aE+0.5),aV(cU+0.5),aV(cV+0.5)
end
local hF,iR,b0,b5=0,1,cU-bj,cV-aE
for n=1,4 do
local g=n==1 and-b0 or n==2 and b0 or n==3 and-b5 or b5
local p=n==1 and bj or n==2 and 479-bj or n==3 and aE-iv or i3-aE
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>iR then return nil elseif l>hF then hF=l end
else if l<hF then return nil elseif l<iR then iR=l end end
end
end
return aS(bj+hF*b0),aS(aE+hF*b5),aS(bj+iR*b0),aS(aE+iR*b5)end
local function bW(ao,t)for j=2,#ao,2 do
if ao[j]<iv or ao[j]>i3 or ao[j-1]<0 or ao[j-1]>479 then
local dl={}for B=1,#ao-3,2 do
local h,m,aC,x=wu(ao[B],ao[B+1],ao[B+2],ao[B+3])
if h then
if#dl==0 or h~=dl[#dl-1]or m~=dl[#dl]then
nh(dl,t)dl={h,m}end
dl[#dl+1],dl[#dl+2]=aC,x
end
end
nh(dl,t)return
end
end
nh(ao,t)end
local function kX()return{id={},pos={},head={},dest={},prev={}}end
local function gZ(c7,i,e)
local f=#c7.dest+1
c7.dest[f],c7.prev[f],c7.head[i]=e,c7.head[i],f
end
local function Ah(c7,h,m)local I=h*1024+m
local x=c7.id[I]if not x then x=#c7.pos+1;c7.id[I],c7.pos[x],c7.head[x]=x,I,0 end
return x
end
local function hf(c7,bj,aE,cU,cV)
bj,aE,cU,cV=wu(bj,aE,cU,cV)if not bj or(bj==cU and aE==cV)then return end
local i,e=Ah(c7,bj,aE),Ah(c7,cU,cV)local f=c7.head[i]while f~=0 do
if c7.dest[f]==e then return end
f=c7.prev[f]end
gZ(c7,i,e);gZ(c7,e,i)end
local function yE(c7,ao)for f=1,#ao-3,2 do hf(c7,ao[f],ao[f+1],ao[f+2],ao[f+3])end end
local function kI(c7)local F,dV,j0,ed={},c7.head,c7.dest,c7.prev
local function cB(x)if#F>=o6*2 then
local h,m=F[#F-1],F[#F]nh(F);F={h,m}end
local Ay=c7.pos[x]F[#F+1]=Ay//1024;F[#F+1]=Ay%1024
end
local function d0(x)
local f=dV[x]if f==0 then return end
local r=j0[f]dV[x]=ed[f]local av=dV[r]f=av
while j0[f]~=x do f=ed[f]end
j0[f],dV[r]=j0[av],ed[av]return r
end
local function oV(n)local q={n}F={};cB(n)while#q>0 do
local x=q[#q]local r=d0(x)
if r then q[#q+1]=r;cB(r)else
local f=#q-1
while f>0 and dV[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cB(q[B])end
else nh(F);F={};cB(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
nh(F);F={}end
for x=1,#c7.pos do if dV[x]~=0 and ed[dV[x]]==0 then oV(x)end end
for x=1,#c7.pos do while dV[x]~=0 do oV(x)end end
end
local function op()return{id={},x={},y={},nb={},n=0}end
local function yY(l,h,m)h,m=aS(h),aS(m)local I=(h+2048)*8192+m+2048
local x=l.id[I]if not x then x=l.n+1;l.n=x;l.id[I]=x;l.x[x],l.y[x],l.nb[x]=h,m,{}end
return x
end
local function qI(l,bj,aE,cU,cV)local i,e=yY(l,bj,aE),yY(l,cU,cV)if i==e then return end
local fZ=l.nb[i]for f=1,#fZ do if fZ[f]==e then return end end
fZ[#fZ+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function qP(l,cB,uO,gM)gM=gM or 3
for x=1,l.n do
local bV,h,m=l.nb[x],l.x[x],l.y[x]if#bV==2 then
local b4,cg=(h+l.x[bV[1]])/2,(m+l.y[bV[1]])/2
local ba,a7=(h+l.x[bV[2]])/2,(m+l.y[bV[2]])/2
local h5,g6=b4,cg
for f=1,gM do
local c=f/gM
local cw=(1-c)*(1-c)*b4+2*c*(1-c)*h+c*c*ba
local bC=(1-c)*(1-c)*cg+2*c*(1-c)*m+c*c*a7
if f<gM and uO>0 then
local b=(h*31+m*17+f*53)%7-3
cw,bC=cw+b*uO/3,bC+((b*5)%7-3)*uO/3
end
cB(h5,g6,cw,bC);h5,g6=cw,bC
end
else
for f=1,#bV do cB((h+l.x[bV[f]])/2,(m+l.y[bV[f]])/2,h,m)end
end
end
end
local function pp(b4,cg,ba,a7,DX)b4,cg,ba,a7=aS(b4),aS(cg),aS(ba),aS(a7)local b5=DX and 1 or 0
bW({b4,cg,ba,a7,ba+1,a7+b5,b4+1,cg+b5,b4,cg+1+b5,ba,a7+1+b5})end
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
local k9
local function bh(h,m,b,Ew,DG)if Ew then Ex(k9,h,m,b/15)else C8(k9,h,m,b)end
if not DG then
bW(k9)for j=#k9,1,-1 do k9[j]=nil end
end
end
local function nn(R)
local tl=false
for f,c in ipairs(R)do
local k=R[f+1]tl=not tl and k and not(c[4]and k[4])and vN(k[1]-c[1])<=24 and vN(k[2]-c[2])<=5
bh(c[1],c[2],c[3],c[4],tl)end
end
local function j6(j,h,m,l,l4,uR,dr)local function B(f,k)return fc(j,930+f+l,k)-1 end
local ao={h-l4,m+l}for f=3,1,-1 do ao[#ao+1]=h-aS(l4*f/4)+B(f,5)-2;ao[#ao+1]=m+aS(l*f/4)-B(f+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function gZ(bf)return h+(bf-m)*uR/l end
for f=1,4 do
local bf=m+aS(l*f/4)-(f<4 and B(f+8,4)or 0)local o0=aS(gZ(bf))+(f<4 and B(f+12,4)-1 or 0)
if dr and o0>dr(bf)then break end
ao[#ao+1]=o0;ao[#ao+1]=bf
end
for f=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[f],ao[f+1]end
local b9=false
local gJ=h
for f=0,l-5,3 do
if f%9==6 then gJ=gJ-2 elseif f>0 then gJ=gJ+(f%2==0 and 1 or 2)end
gJ=N(h-2,L(gJ,gZ(m+f)-1))
local dX=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dP,bD=gJ,m+f
while bD-m-f<dX and bD<m+l and not(dr and dP+uR/l*2>dr(bD+2))do bD=bD+2;dP=dP+uR/l*1.7 end
local i,e,o,v=gJ,m+f,dP,bD
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(i),aS(e),aS(o),aS(v)
end
if#ao>o6*2 then for f=#ao,o6*2+1,-1 do ao[f]=nil end end
bW(ao)if l>26 then
local dg,dn=h-aS(l4*0.45),m+aS(l*0.55)bW({h-3,m+aS(l*0.2),h-5,m+aS(l*0.38),dg+3,dn-2,dg+2,dn+aS(l*0.2),dg-3,m+aS(l*0.9),dg+2,dn+aS(l*0.2),dg+5,m+aS(l*0.86),dg+3,dn-2})
end
end
local function ad(h,m,ao)local F={}for f=1,#ao,2 do F[f]=h+ao[f];F[f+1]=m+ao[f+1]end
bW(F)end
local function jj(h,m,r,b)local ao={}for f=0,8 do
local c=f/8
ao[#ao+1]=h-r+aS(2*r*c);ao[#ao+1]=m-aS(b*math.sin(3.14*c)*(1.12-0.24*c))
end
for f=7,3,-1 do
local c=f/8
local bb,bp=h-r+2*r*c,m-b*math.sin(3.14*c)*(1.12-0.24*c)local O=b*(0.25+0.09*(f%3)+0.05*f)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aS(bb),aS(bp),aS(bb+3),aS(bp+O),aS(bb),aS(bp)
end
bW(ao)end
local dh={}function dh.house(h,m,r,b,l,f3)fn=fn+1;c4.cut(h,m-b,r,b)local ao,b9={},false
for f=0,l do
local iG=aS(f*0.8)local i,e=h-2+iG,h+r+1-iG
if b9 then i,e=e,i end
b9=not b9
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-b-f,e,m-b-f
end
bW(ao)local rq=m-aV(b*0.55)bW({h,m-b,h,m,h+r-1,m,h+r-1,m-b})for f=1,f3 or 1 do dG(h+aS(r*f/((f3 or 1)+1))-1,rq-1,2,3)end
end
local BB=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function Gq(t,v,h,m)local function g8(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,b=v[4]:byte(f,f+3)local O=h+g8(g)-v[1]local l=L(480,O+g8(r));O=N(0,O)if l>O then qK(O,m+g8(p)-v[2],l-O,g8(b),0,t)end
end
for r in v[3]:gmatch('%S+')do
local c={r:byte(1,-1)}for f=1,#c,2 do c[f],c[f+1]=V(g8(c[f])-v[1]+h,0,479),g8(c[f+1])-v[2]+m end
bW(c,t)end
end
local function n6(h,m)if m>=iv+5 and m<=i3-2 then
Z[#Z+1]=h*1024+m
fn=fn+1
end
end
local function CM(t,iN)local h,m=iN//1024,iN%1024
local fv=h%4-2
rb(t,{h-5,m-3,h-2,m+2,h-2+fv,m-5,h,m+2,h+2+fv,m-4,h+2,m+2,h+5,m-3})end
local function CO(j,h,m,lo)local oY=J(j)local function l(f,k)return fc(j,900+f,k)-1 end
if oY==0 then
local i,e=l(1,24)-12,l(2,16)-8
ad(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ad(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})
if fc(j,71,30)==1 then
ad(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ad(h,m-4,{-9,6,10,6,9,8,-8,8})end
return
elseif oY then
for f=-2,2 do local O=24-math.abs(f)*5+l(f+5,6);ad(h+l(f+9,8)-4,m+f*8,{-O,0,O,0})end
if DC(j)then ad(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local m6,i6=G(j),aB(j)local nP=db(j)==1
if lo then
if m6==3 then j6(j,h-20,m-30,20,13,13);j6(j,h+21,m+4,19,13,13)elseif i6==1 then
nn({{h-27,m-8,14,not nP and l(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not nP and l(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})
elseif m6==2 then jj(h-18,m-12,13,9);jj(h+18,m+20,13,8)elseif i6==2 then ad(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ad(h,m,{10,22,26,13,30,16,14,25,10,22})elseif i6==3 then nn({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if m6==3 then
local y=l(3,3)if y==0 then
local g7,cI=h+18,m-8
j6(j,h-9,m-38,48,24,25,function(bf)return bf<cI and 999 or g7-(bf-cI)*15/30 end)j6(j,g7,cI,30,15,17)elseif y==1 then
local g7,cI=h-14,m-14
j6(j,g7,cI,36,20,20)j6(j,h+14,m-34,30,13,18)
bW({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})else
j6(j,h,m-40,34,18,20)j6(j,h-19,m-2,26,15,14);j6(j,h+18,m,25,14,15)end
if i6==1 then nn({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif i6==1 then
local R={}local ca=m6==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if m6==2 then jj(h-12,m-20,18,12);jj(h+17,m-16,15,10)end
for p,qR in ipairs(ca)do
for f=1,qR[2]do
local rd=h+(f-(qR[2]+1)/2)*qR[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
R[#R+1]={aS(rd),m+qR[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not nP and l(p*11+f,4)==0}end
end
nn(R)elseif m6==2 then
jj(h+4,m-12,22,13);jj(h-16,m+8,19,12)jj(h+18,m+12,18,11)
if i6==3 then nn({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif i6==2 then ad(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif i6==2 then
local function qz(ka,kb,r,b,nU,b2)local ao,b9={},false
local function p(aC,x)return aS(h+ka+aC+x*0.45),aS(m+kb+x-aC*0.22)end
local function g(aC,x)local i,e=p(aC,x);ao[#ao+1]=i;ao[#ao+1]=e end
g(0,0);g(r,0);g(r,b);g(0,b);g(0,0)for f=b2,(nU and r or b)-1,b2 do
local i,e=nU and f or 0,nU and 0 or f
local o,v=nU and f or r,nU and b or f
if b9 then i,e,o,v=o,v,i,e end
b9=not b9
g(i,e);g(o,v)
end
bW(ao)end
local y=l(4,2)==0
qz(-34,-12,26,17,y,4);qz(-4,-20,30,18,not y,3);qz(-24,10,22,17,not y,99);qz(3,3,25,18,y,5)if l(5,3)==0 then dh.house(h-18,m+20,10,6,5)else nn({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif i6==3 then
n6(h-24+l(0,7)-3,m-10+l(6,6)-3)n6(h+24+l(2,7)-3,m-6+l(8,6)-3)n6(h+15+l(4,7)-3,m+18+l(10,6)-3)n6(h+4+l(1,7)-3,m-20+l(7,6)-3)n6(h-10+l(3,7)-3,m+12+l(9,6)-3)if l(8,3)>0 then
bh(h-18,m+26,13,true)bh(h+3,m+2,14,true)end
elseif i6==4 then
for f=0,2 do
local b0,b5=h+({-8,8,-10})[f+1],m+({-16,2,20})[f+1]ad(b0,b5,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local b0,b5,n=h+({-18,12,-6,22})[f+1],m+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local ao={}for C,x in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aS(x*n)end
ad(b0,b5,ao)end
end
end
local function xv(R,h,m,aN)local F={}if aN then
for f=1,#R do local i,e=R[f][1],R[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function B6(g,p)local ao={}for f=0,4 do
local c=f/4
ao[f+1]={(1-c)^2*g[1]+2*c*(1-c)*h+c*c*p[1],(1-c)^2*g[2]+2*c*(1-c)*m+c*c*p[2]}end
return ao
end
if#R==1 then return{{R[1],{h,m}}}end
F[1]=B6(R[1],R[2])local dd=F[1][3]
for f=3,#R do F[f-1]={R[f],dd}end
return F
end
local function lL(ao,D)local F={}for f=1,#ao do
local i,e=ao[N(1,f-1)],ao[L(#ao,f+1)]local oR,oS=e[1]-i[1],e[2]-i[2]local dX=N(0.1,(oR*oR+oS*oS)^0.5)F[#F+1]=ao[f][1]-oS/dX*D;F[#F+1]=ao[f][2]+oR/dX*D
end
return F
end
local function Gs(ao)local F,bi={aS(ao[1]),aS(ao[2])},3
for f=1,#ao-3,2 do
local b4,cg,b0,b5=ao[f],ao[f+1],ao[f+2]-ao[f],ao[f+3]-ao[f+1]local dX=(b0*b0+b5*b5)^0.5
while bi<dX do
local i,e=b4+b0*bi/dX,cg+b5*bi/dX
local ep,cJ=-b5*3/dX,b0*3/dX
local k=#F
F[k+1],F[k+2]=aS(i),aS(e)F[k+3],F[k+4]=aS(i+ep),aS(e+cJ)F[k+5],F[k+6]=aS(i-ep),aS(e-cJ)F[k+7],F[k+8]=aS(i),aS(e)if#F>(o6-4)*2 then bW(F);F={aS(i),aS(e)}end
bi=bi+6
end
bi=bi-dX
end
F[#F+1],F[#F+2]=aS(ao[#ao-1]),aS(ao[#ao])bW(F)end
local Bf=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function P.pic(t,ah,h,m)local v=Bf:get(ah)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local ni=r:byte(1)local c={r:byte(ni<40 and 2 or 1,-1)}for p=1,#c,2 do
local i,e=c[p],c[p+1]c[p],c[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if ni<40 then t:polygon(c,ni==33 and nw or mo)else t:polyline(c)end
end
end
local function Gp(c,j,nQ)local bF,l=w.pop(c),fc(j,77,6)local yB=w.count(c,'factory')+w.count(c,'plant')+w.count(c,'mine')>0
if not nQ then return bF>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bF<200 then return'v'..(l%3+1)end
if bF<1200 then return yB and't3'or't'..(l%2+1)end
if c.id==1 then return'c4'end
return yB and l>2 and'c3'or'c'..(l%2+1)end
local function x3(h,m)Z[#Z+1]={h-14,V(m-27,iv,i3-29),29,30,4}fn=fn+5
end
local function CQ(t,g)
local h,m=g[1]+14,g[2]+12
t:circle(h,m,12,mo)t:circle(h,m,10,nw)t:polygon({h-8,m+5,h+8,m+5,h,m+17},nw)t:circle(h,m-3,3,mo)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},mo)end
local function zZ(hr,ah)local v=hr[ah]if not v then
v=BB:get(ah,true)local k=#v[4]//4+1
for C in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hr[ah]=v
end
return v
end
local function z_(c,j,fv,ke)local nQ=c.cells[1]==j
if fv==0 or fv==1 and nQ or j==ke then return Gp(c,j,nQ)end
return nQ and'mc'or'mt'
end
local function CS(h,m,hr,ah)local v=zZ(hr,ah)Z[#Z+1]={h,m,v[1],0,5}fn=fn+v[2]end
local d4
local function CN(lq,dR,ke,im)local qM,bs,ay=kX(),kX(),kX()local ox,ow,gK=op(),op(),{}
local bH,lo={},{}local fw=bX.net()local function au(c7)return function(i,e,o,v)hf(c7,i,e,o,v)end end
local bb,bp=bX.xy(lq)local qt=V(bb*80+bp%2*40,200,bX.w*80-240)bp=V(bp,3,bX.h-4)d4={}for j=1,bX.w*bX.h do
local i,e=bX.xy(j)local h,m=240+i*80+e%2*40-qt,A7+(e-bp)*69
if h>=0 and h<480 and m>=107 and m<=530 then d4[#d4+1]={h,m,j}end
end
for f=1,#d4 do
local h,m,j=d4[f][1],d4[f][2],d4[f][3]local hA,qO={},{}for v=1,6 do
local B,u=cN(j,v),v%6+1
local I=B and pM(j,B)local bj,aE,cU,cV=h+kw[v],m+kx[v],h+kw[u],m+kx[u]
if B and not bH[I]then
bH[I]=true
if bX.river(j,B)then qI(ox,bj,aE,cU,cV)end
local fZ,bV=bX.nat(j),bX.nat(B)if fZ~=bV and fZ>0 and bV>0 then
local b4,cg,ba,a7=bj+(cU-bj)/5,aE+(cV-aE)/5,cU-(cU-bj)/5,cV-(cV-aE)/5
pp(b4,cg,ba,a7,true)end
if(J(j)==nil)~=(J(B)==nil)then
qI(ow,bj,aE,cU,cV)local iV,rq=h,m
if J(j)==nil then iV,rq=h+kw[v]+kw[u],m+kx[v]+kx[u]end
for p=1,2 do
local cw,bC=p==1 and bj or cU,p==1 and aE or cV
local h1=(cw+2048)*8192+bC+2048
local n=gK[h1]or{0,0,cw,bC};gK[h1]=n
n[1],n[2]=n[1]+(iV-cw)/46,n[2]+(rq-bC)/46
end
gK[#gK+1]={bj,aE,cU,cV}end
end
if B then
local g7,cI=(bj+cU)/2,(aE+cV)/2
if fw.road[I]then hA[#hA+1]={g7,cI}end
if fw.rail[I]then qO[#qO+1]={g7,cI}end
if fw.road[I]then lo[j]=true end
end
end
local aN=bX.owner(j)if#hA>0 and P.on[2]then
for C,g in ipairs(xv(hA,h,m,aN))do
yE(bs,lL(g,2.5));yE(bs,lL(g,-2.5))end
end
if#qO>0 and P.on[3]then
for C,g in ipairs(xv(qO,h,m,aN))do
Gs(lL(g,8))end
end
end
kI(bs)bs,bH,ox.id,ow.id=nil,nil,nil,nil
if ox.n+ow.n>24 then a.collect()end
qP(ox,function(i,e,o,v)hf(qM,i-1,e-1,o-1,v-1);hf(qM,i+1,e+1,o+1,v+1)end,3)qP(ow,function(i,e,o,v)hf(ay,i,e,o,v);hf(ay,i,e+1,o,v+1)end,2.5)kI(ay);kI(qM)ay,qM,ox,ow=nil,nil,nil,nil
if#gK>0 then a.collect()end
for p=5,15,5 do
if#gK==0 then break end
local l,lb=op(),kX()for C,n in ipairs(gK)do
local i,e=gK[(n[1]+2048)*8192+n[2]+2048],gK[(n[3]+2048)*8192+n[4]+2048]local xK,lF=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)
qI(l,i[3]+i[1]/xK*p,i[4]+i[2]/xK*p,e[3]+e[1]/lF*p,e[4]+e[2]/lF*p)end
qP(l,p==15 and function(i,e,o,v)if aV(i+e)%3>0 then hf(lb,i,e,o,v)end end or au(lb),1)kI(lb)end
gK=nil
a.collect()local hr={}local fv=0
while fv<2 do
local bK=0
for f=1,#d4 do
local h,j=d4[f][1],d4[f][3]local z=bX.owner(j)if z and h>=26 and h<=453 then bK=bK+zZ(hr,z_(a.st.towns[z],j,fv,ke))[2]end
end
if fn+bK<=eO-40 then break end
fv=fv+1
end
local e1,kQ,hv
for f=1,#d4 do
local h,m,j=d4[f][1],d4[f][2],d4[f][3]
local z=bX.owner(j)if z and h>=26 and h<=453 then CS(h,m,hr,z_(a.st.towns[z],j,fv,ke))end
if j==ke then e1,kQ,hv=h,m,z end
if im then
for v=1,3 do
local B=cN(j,v)if B and im[pM(j,B)]then
local oR,oS=kw[v]+kw[v%6+1],kx[v]+kx[v%6+1]for b=0,3 do
local cw,bC=aS(h+oR*b/4),aS(m+oS*b/4)if cw>3 and cw<476 and bC>iv+3 and bC<i3-3 then dG(cw-2,bC-2,5,5)end
end
end
end
end
end
hr=nil
k9={}local k=#d4
local xG=1
for C,p in ipairs({17,19,23})do if k%p~=0 then xG=p;break end end
local dY=a.memKB()for A=1,k do
if fn>=eO then break end
if A%4==0 and a.memKB()>dY+96 then a.collect();dY=a.memKB()end
local o=d4[(A*xG)%k+1]local h,m,j=o[1],o[2],o[3]if h>=34 and h<=445 and not bX.owner(j)and(P.on[4]or J(j)~=nil)then
CO(j,h,m,lo[j])end
end
k9=nil
if e1 and e1>16 and e1<463 then x3(e1,kQ-(hv and 16 or 0))end
for f=1,#d4 do
local h,m,j=d4[f][1],d4[f][2],d4[f][3]local z=bX.owner(j)if P.on[1]and z and a.st.towns[z].cells[1]==j and m>=118 and m<=524 then
local ah=w.name(a.st.towns[z])local r=L(150,a.U.width(ah,17)+14)
local a7=m+18;local ba=V(h-r//2,6,(a7>298 and 416 or 474)-r)c4.cut(ba-1,a7-1,r+2,26);c4.box(ba,a7,r,24);c4.box(ba+1,a7+1,r-2,22)aT(ba+7,a7+2,ah,17)end
end
c4.cut(10,544,78,24);c4.box(10,544,78,24)aT(22,546,bX.KM..a.L(' км',' km'),16)end
local function qu(j,dg,dn)
local i,e=bX.xy(j)return 10.001+(i+0.25+e%2*0.5)*dg,110.001+(e+0.5)*dn
end
local function CP(dR,ke,im)local dg,dn=460/bX.w,452/bX.h
local bs,lS=kX(),kX()local k0,jB=op(),op()local fw=bX.net()local dP,bD={},{}for v=1,6 do dP[v],bD[v]=kw[v]*dg/80,kx[v]*dn/69 end
local function lq(j)local h,m=qu(j,dg,dn)return aS(h),aS(m)end
for j=1,bX.w*bX.h do
local h,m=qu(j,dg,dn)for v=1,3 do
local B,u=cN(j,v),v+1
if B then
local I=pM(j,B)local zn=(J(j)==nil)~=(J(B)==nil)if zn or bX.river(j,B)then
local bj,aE,cU,cV=h+dP[v],m+bD[v],h+dP[u],m+bD[u]qI(zn and k0 or jB,bj,aE,cU,cV)end
local fZ,bV=bX.nat(j),bX.nat(B)if fZ~=bV and fZ>0 and bV>0 then
local bj,aE,cU,cV=h+dP[v],m+bD[v],h+dP[u],m+bD[u]local b4,cg,ba,a7=bj+(cU-bj)/4,aE+(cV-aE)/4,cU-(cU-bj)/4,cV-(cV-aE)/4
pp(b4,cg,ba,a7,false)end
local ia,ha=h+dP[v]+dP[u],m+bD[v]+bD[u]if P.on[2]and fw.road[I]then
hf(bs,h,m,ia,ha)hf(bs,h,m,h,m+1);hf(bs,h,m+1,ia,ha+1)end
if P.on[3]and fw.rail[I]then
hf(lS,h+2,m+3,ia+2,ha+3)local g7,cI=(h+ia)/2+2,(m+ha)/2+3
hf(lS,g7,cI,g7-(ha-m)*0.2,cI+(ia-h)*0.2)end
end
end
if J(j)==1 then bW({aS(h-dg/3),aS(m),aS(h+dg/3),aS(m)})end
end
kI(bs);kI(lS)bs,lS,k0.id,jB.id=nil,nil,nil,nil
a.collect()local function An(lT,CJ)local c7=kX()
qP(lT,function(i,e,o,v)hf(c7,i,e,o,v)if CJ then hf(c7,i,e+1,o,v+1)end
if#c7.pos>=240 then
kI(c7);c7=kX()a.collect()end
end,1,3)kI(c7)end
An(k0,true)k0=nil
a.collect()An(jB,false)jB=nil
a.collect()for z,c in ipairs(a.st.towns)do
local h,m=lq(c.cells[1])local bF=w.pop(c)local cc=bF>=1200
dG(h-(cc and 3 or 2),m-(cc and 3 or 2),cc and 7 or 5,cc and 7 or 5)if z==1 then fn=fn+1;c4.box(h-6,m-6,13,13)end
end
for j=1,bX.w*bX.h do
local h,m=lq(j)if im then for v=1,3 do local B=cN(j,v);if B and im[pM(j,B)]then dG(h-1,m-1,4,4)end end end
if j==dR then fn=fn+1;c4.box(h-8,m-8,17,17)end
end
for e=1,bX.h-1,2 do
local ao={}for i=0,bX.w do
local j=i<bX.w and bX.idx(i,e)if j and J(j)==0 then
local h,m=qu(j,dg,dn)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aS(h-dg*0.25),aS(m+1),aS(h+dg*0.25),aS(m-1)
else bW(ao);ao={}end
end
end
local fE=bX.w*bX.h
for k=1,fE do
if fn>=eO then break end
local j=(k*37)%fE+1
if P.on[4]and J(j)==nil and not bX.owner(j)then
local h,m=lq(j)if G(j)==3 then bW({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aB(j)==1 then
if j%2==0 then bW({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bW({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
if ke then local h,m=lq(ke);x3(h,m)end
for z,c in ipairs(a.st.towns)do
if P.on[1]and(w.pop(c)>=1200 or c.cells[1]==dR or c.cells[1]==ke)then
local h,m=lq(c.cells[1])local ah=w.name(c)local r=a.U.width(ah,14)+6
local ba,a7=V(h-r//2,2,478-r),L(m+8,i3-16)c4.cut(ba,a7,r,17);aT(ba+3,a7,ah,14)end
end
end
local AI=2400
local function y3(t,R,j9)local y=a.U.font
for f=1,#R do
local g=R[f]if type(g)=='number'then CM(t,g);goto next end
if type(g)=='string'then
rb(t,(a.Iso.unpack(g)))goto next
end
do
local l=g[5]if j9 and(l==4 or l==2)then j9[#j9+1]=g
elseif l==5 then Gq(t,g[3],g[1],g[2])elseif l==4 then CQ(t,g)elseif not l then rb(t,g)elseif l==0 then t:rect(g[1],g[2],g[3],g[4],mo)elseif l==1 then t:rect(g[1],g[2],g[3],g[4],nw)elseif l==3 then t:rect(g[1],g[2],g[3],g[4])else t:text(g[1],g[2],g[3],{font=y(g[4])})end
end::next::end
end
local og
P.quick=false
P.on={true,true,true,true}local function jE()local dN=0
for f=1,4 do if not P.on[f]then dN=dN|(1<<(f-1))end end
return dN
end
local function zd()local dN=jE()a.st.mapView=dN~=0 and dN or nil
end
function P.toggle(f)
P.on[f]=not P.on[f]zd()end
a.on('load',function(q)local dN=(q.mapView or 0)&15
q.mapView=dN~=0 and dN or nil
for f=1,4 do P.on[f]=dN&(1<<(f-1))==0 end
end)a.on('begin',zd)function P.ready()local q=a.st
if not(q and q.hero)then return end
P.center=P.center or q.towns[q.hero.town].cells[1]
P.pin=P.pin or q.towns[q.hero.town].cells[1]local t4=a.Raster.able()and not P.quick
local I=table.concat({t4 and'r'or eO,jE(),P.big and 1 or 0,P.center,P.big and P.sel or 0,P.pin,P.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':')if I==og then return end
if P.rec then P.forget();a.collect()end
Z,fn,ce={},0,q.seed
local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,20000)end
local cH=eO
if t4 then eO=AI end
local ac,b8=pcall(function()if P.big then CP(P.sel,P.pin,P.trace)else CN(P.center,P.sel,P.pin,P.trace)end
end)eO=cH
if not ac then error(b8,0)end
P.rec,P.cells,og=Z,d4,I
Z,d4={},nil
a.collect()if t4 then
local iM,j9=a.Raster.new(i3-iv+1,iv),{}y3(iM,P.rec,j9)P.rec=j9
a.collect()local v9=a.Raster.bmp(iM)iM=nil
a.collect()
P.img=a.Raster.decode(v9)v9=nil
if not P.img then P.forget();return P.ready()end
end
end
function P.forget()k9=nil
og,P.rec,P.cells,P.img,Z,d4=nil,nil,nil,nil,nil,nil
end
local function FB(t)if P.big or not P.sel then return end
for C,o in ipairs(P.cells or{})do
if o[3]==P.sel then
local h,m=o[1],o[2]for E8=94,84,-5 do
local p,ao=E8/100,{}for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=V(aS(h+kw[u]*p),0,479);ao[#ao+1]=aS(m+kx[u]*p)end
bW(ao,t)end
return
end
end
end
local function qy(t)P.ready()if P.img then t:image(P.img,0,iv)end
y3(t,P.rec)FB(t)end
local qL=false
P.limits=0
function P.budget(k)if k then eO=k;og=nil end return eO end
function P.draw(t)local ac,b8=pcall(qy,t)if ac then qL=false;return end
if b8=='limit_exceeded'then
P.limits=P.limits+1
local cf=eO
eO=N(200,eO*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..cf..' -> '..eO)end
if eO<cf then a.U.redraw()end
return
end
local Ga=P.rec~=nil
P.forget()a.collect()local EK=type(b8)=='string'and(b8:find('not enough memory',1,true)or b8:find('out of memory',1,true))
if qL or not EK then qL=false;error(b8,0)end
if Ga then qL=true;a.U.redraw()else qy(t)end
end
function P.hexAt(h,m)local ar,cR
if P.big and og then
local dg,dn=460/bX.w,452/bX.h
for j=1,bX.w*bX.h do
local cw,bC=qu(j,dg,dn)local v=(aS(cw)-h)^2+(aS(bC)-m)^2
if not cR or v<cR then ar,cR=j,v end
end
if cR and cR<=20*20 then return ar end
return
end
for C,o in ipairs(P.cells or{})do
local v=(o[1]-h)^2+(o[2]-m)^2
if not cR or v<cR then ar,cR=o[3],v end
end
if ar and cR<=48*48 then return ar end
end
function P.swipe(aC,x)if P.big then return end
if math.abs(aC)>=math.abs(x)and math.abs(aC)<40 then aC=aC<0 and-80 or 80 end
P.move(-aS(aC/80),-aS(x/69))end
function P.move(b0,b5)local h,m=bX.xy(P.center)P.center=bX.idx(V(h+b0,2,bX.w-3),V(m+b5,3,bX.h-4))end
end
do
local a=Sim
local a6={}a.Raster=a6
local J,gT=480,15
local lj=1<<31
local mc='>'..string.rep('I4',gT)local rJ=0xFFFFFFFF
function a6.able()return ctx and ctx.image and ctx.image.decode and not a6.broken and true or false
end
function a6.new(b,bG)local dN={}for j=1,gT*b do dN[j]=0 end
local o={bits=dN,h=b,y0=bG}local function iA(h,m)if h<0 or h>=J or m<0 or m>=b then return end
local j=m*gT+(h>>5)+1
dN[j]=dN[j]|(lj>>(h&31))end
local function eg(m,i,e,e6)if m<0 or m>=b then return end
if i<0 then i=0 end
if e>J-1 then e=J-1 end
local aI=m*gT+1
while i<=e do
local oY=i>>5
local oQ=(oY<<5)+31
if oQ>e then oQ=e end
local A=(1<<(32-(i&31)))-1
if(oQ&31)<31 then A=A&~((1<<(31-(oQ&31)))-1)end
A=A&rJ
local j=aI+oY
if e6 then dN[j]=dN[j]&~A else dN[j]=dN[j]|A end
i=oQ+1
end
end
local function ay(bA,c1,bj,aE)
if c1==aE then
if bA>bj then bA,bj=bj,bA end
return eg(c1,bA,bj)end
if bA==bj then
if bA<0 or bA>=J then return end
if c1>aE then c1,aE=aE,c1 end
if c1<0 then c1=0 end
if aE>b-1 then aE=b-1 end
local d2,j=lj>>(bA&31),c1*gT+(bA>>5)+1
for C=c1,aE do dN[j]=dN[j]|d2;j=j+gT end
return
end
if bA<0 or bj<0 or bA>=J or bj>=J or c1<0 or aE<0 or c1>=b or aE>=b then
local b0,b5,hF,iR=bj-bA,aE-c1,0,1
for fm=1,4 do
local g,p
if fm==1 then g,p=-b0,bA elseif fm==2 then g,p=b0,J-1-bA
elseif fm==3 then g,p=-b5,c1 else g,p=b5,b-1-c1 end
if g==0 then
if p<0 then return end
else
local l=p/g
if g<0 then if l>iR then return elseif l>hF then hF=l end
else if l<hF then return elseif l<iR then iR=l end end
end
end
bA,c1,bj,aE=bA+b0*hF+0.5,c1+b5*hF+0.5,bA+b0*iR+0.5,c1+b5*iR+0.5
bA,c1,bj,aE=bA//1,c1//1,bj//1,aE//1
bA,c1,bj,aE=math.tointeger(bA)or 0,math.tointeger(c1)or 0,math.tointeger(bj)or 0,math.tointeger(aE)or 0
end
local hN,hO=bj-bA,aE-c1
if hN<0 then hN=-hN end
if hO<0 then hO=-hO end
if hN>=hO then
if bA>bj then bA,c1,bj,aE=bj,aE,bA,c1 end
local b2=aE>c1 and gT or-gT
local j,d2=c1*gT+(bA>>5)+1,lj>>(bA&31)local b8,co,j1=hO+hO-hN,hO+hO,hN+hN
for C=0,hN do
dN[j]=dN[j]|d2
if b8>0 then j=j+b2;b8=b8-j1 end
b8=b8+co
d2=d2>>1
if d2==0 then d2=lj;j=j+1 end
end
else
if c1>aE then bA,c1,bj,aE=bj,aE,bA,c1 end
local oA=bj>bA
local j,d2=c1*gT+(bA>>5)+1,lj>>(bA&31)local b8,co,j1=hN+hN-hO,hN+hN,hO+hO
for C=0,hO do
dN[j]=dN[j]|d2
if b8>0 then
if oA then
d2=d2>>1
if d2==0 then d2=lj;j=j+1 end
elseif d2==lj then d2=1;j=j-1
else d2=d2<<1 end
b8=b8-j1
end
b8=b8+co
j=j+gT
end
end
end
local aV=math.floor
function o.rect(C,h,m,r,fj,q)h,m,r,fj=aV(h),aV(m)-o.y0,aV(r),aV(fj)
if r<=0 or fj<=0 then return end
if q and q.fill then
local e6=q.color==0
for bf=m,m+fj-1 do eg(bf,h,h+r-1,e6)end
else
eg(m,h,h+r-1);eg(m+fj-1,h,h+r-1)for bf=m+1,m+fj-2 do iA(h,bf);iA(h+r-1,bf)end
end
end
function o.polyline(C,g)local de=o.y0
local bA,c1=g[1],g[2]
if math.type(bA)~='integer'then bA=aV(bA)end
if math.type(c1)~='integer'then c1=aV(c1)end
c1=c1-de
for f=3,#g-1,2 do
local bj,aE=g[f],g[f+1]if math.type(bj)~='integer'then bj=aV(bj)end
if math.type(aE)~='integer'then aE=aV(aE)end
aE=aE-de
ay(bA,c1,bj,aE)
bA,c1=bj,aE
end
end
function o.line(C,i,e,Ck,v)ay(aV(i),aV(e)-o.y0,aV(Ck),aV(v)-o.y0)end
return o
end
local function h2(x)return string.char(x&255,(x>>8)&255,(x>>16)&255,(x>>24)&255)end
local function xP(x)return string.char(x&255,(x>>8)&255)end
function a6.bmp(o)
local dN,b=o.bits,o.h
local ca,uD,ET={},table.unpack,string.pack
for m=b-1,0,-1 do
local i=m*gT+1
if rJ~=-1 then for j=i,i+gT-1 do dN[j]=dN[j]&rJ end end
ca[#ca+1]=ET(mc,uD(dN,i,i+gT-1))end
local hU=table.concat(ca)ca=nil
local dV=14+40+8
return'BM'..h2(dV+#hU)..h2(0)..h2(dV)..h2(40)..h2(J)..h2(b)..xP(1)..xP(1)..h2(0)..h2(#hU)..h2(2835)..h2(2835)..h2(2)..h2(2)..'\255\255\255\0'..'\0\0\0\0'..hU
end
function a6.decode(n)local ac,tf=pcall(function()return ctx.image:decode(n)end)
if ac and tf then return tf end
a6.broken=true
if a.Log and a.Log.note then a.Log.note('map: no picture from ctx.image:decode: '..tostring(tf))end
end
end

end}
