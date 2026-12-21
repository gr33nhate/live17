return{function()
do
local a=Sim
local ba,L,N,V=math.floor,math.min,math.max,a.clamp
local function aR(y)return math.floor(y+0.5)end
local d=a.L
local function e7(n,f,k)return a.hash(n,f)%k+1 end
local c3=12345
local c1={oy=0,pause=function()end}function c1.rollHero(k)c3=(c3*16807+11)%2147483647;return 1+c3//7%k end
function c1.cut(h,m,r,c)c1.g:rect(aR(h),aR(m),aR(r),aR(c),{fill=true,color=0})end
local dl={}a.Face=dl
dl.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local fM,R=1,nil
local b7=true
local j6,jO=math.sin,math.cos
local function bt(g,cm)
local k,F=#g/2,{}local function ad(j)if cm then j=N(1,L(k,j))else j=(j-1)%k+1 end;return g[j*2-1],g[j*2]end
local f=k>18 and 2 or k>12 and 3 or 4
for j=1,cm and k-1 or k do
local b0,cb=ad(j-1);local a8,a5=ad(j);local a9,bo=ad(j+1);local ce,ck=ad(j+2)for p=0,f-1 do
local b=p/f;local zr,zs=b*b,b*b*b
F[#F+1]=0.5*(2*a8+(a9-b0)*b+(2*b0-5*a8+4*a9-ce)*zr+(3*a8-b0-3*a9+ce)*zs)F[#F+1]=0.5*(2*a5+(bo-cb)*b+(2*cb-5*a5+4*bo-ck)*zr+(3*a5-cb-3*bo+ck)*zs)end
end
if cm then F[#F+1],F[#F+2]=g[k*2-1],g[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cy(b)if#b>=4 then R[#R+1]=b end end
local function bU(p,er)for f=0,er or 1 do
local b={}for j=1,L(#p,120),2 do b[j]=aR(p[j]*fM)+(f==1 and 1 or f==3 and-1 or 0);b[j+1]=aR(p[j+1]*fM)+(f==2 and 1 or 0)end
cy(b)end
end
local function eb(O,er)for C,g in ipairs(O)do bU(g,er)end end
local function cp(p,fn,hm,id)local pl,ft=jO(id or 0),j6(id or 0)local g,bH,aV={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*fM,p[j+1]*fM;g[j],g[j+1]=h*pl+m*ft,m*pl-h*ft;bH,aV=L(bH,g[j+1]),N(aV,g[j+1])end
local cm={}local function F(o)if#o.p>(b7 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cy(o.p)end end
local function aa(o,h,m)if id then h,m=aR(h*pl-m*ft),aR(h*ft+m*pl)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=ba(bH),ba(aV),fn do
local y,hG=m+0.5,{}for j=1,#g-3,2 do local e,v=g[j+1],g[j+3];if(e<=y)~=(v<=y)then hG[#hG+1]=g[j]+(y-e)/(v-e)*(g[j+2]-g[j])end end
table.sort(hG)local ox={}for j=1,#hG-1,2 do
local i,e=aR(hG[j]),aR(hG[j+1])-1
if hm then
local c={}for C,o in ipairs(hm)do for u=1,#o-3,2 do local A,k=o[u+1]*fM,o[u+3]*fM;if(A<=y)~=(k<=y)then c[#c+1]=aR((o[u]+(y/fM-o[u+1])/(o[u+3]-o[u+1])*(o[u+2]-o[u]))*fM)end end end
table.sort(c)for C,h in ipairs(c)do if h>i and h<e then ox[#ox+1]={i,h-1};i=h+1 end end
end
if e>=i then ox[#ox+1]={i,e}end
end
local bx={}for C,n in ipairs(ox)do
local o
for f,D in ipairs(cm)do if D.a<=n[2]and D.b>=n[1]then o=table.remove(cm,f);break end end
if o and#o.p>108 then local k=#o.p;local b={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=b end
if not o then o={p={},x=n[1]};aa(o,n[1],m)else
local b=V(o.x,N(o.a,n[1]),L(o.b,n[2]))if fn==1 then if b~=o.x then aa(o,b,m-1)end;aa(o,b,m);o.x=b end
end
local u,x=n[1],n[2];if(o.x-u)>(x-o.x)then u,x=x,u end
if fn>1 or u~=o.x then aa(o,u,m)end;aa(o,x,m)o.a,o.b,o.x=n[1],n[2],x;bx[#bx+1]=o
end
for C,D in ipairs(cm)do F(D)end
cm=bx
end
for C,D in ipairs(cm)do F(D)end
end
local function dE(p,hm)cp(p,1,hm)end
local function i3(p,id,fn)if b7 then cp(p,fn or 3,nil,id or 0.8)end end
local function fJ(p,a_)local bH,aV=1e9,-1e9
for j=2,#p,2 do bH,aV=L(bH,p[j]),N(aV,p[j])end
bH=N(bH,a_ or bH)for m=ba(bH*fM),ba(aV*fM),3 do
local y,hG=(m+1.5)/fM,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=y)~=(v<=y)then hG[#hG+1]=i+(y-e)/(v-e)*(o-i)end end
table.sort(hG)for j=1,#hG-1,2 do local i,e=aR(hG[j]*fM),aR(hG[j+1]*fM);if e>i then R[#R+1]={i,m,e-i,w=3}end end
end
end
local function dM(h,m,r,c)R[#R+1]={aR(h*fM),aR(m*fM),N(1,aR(r*fM)),w=N(1,aR(c*fM))}end
local function D3(c)local F,k={},#c;for j=1,k,2 do F[#F+1]=50+c[j];F[#F+1]=c[j+1]end;for j=k-1,1,-2 do if c[j]>0 then F[#F+1]=50-c[j];F[#F+1]=c[j+1]end end;return F end
local function b4(g)local D={};for j=1,#g,2 do D[j],D[j+1]=100-g[j],g[j+1]end;return D end
local function hL(h,m,l,k,m0)local g={};k=k or 12;for f=0,k do local i=f/k*6.2832;g[#g+1]=h+jO(i)*l;g[#g+1]=m+j6(i)*(m0 or l)end;return g end
local function kx(h,m,l)dE(hL(h,m,l,8))end
local Bd=a.data(141,8,8,nil)local A_={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local u2=a.data(149,16,16,nil)function dl.parse(n)local b={}for k in tostring(n or''):gmatch('%d+')do b[#b+1]=tonumber(k)end
for f,g in ipairs(dl.PARTS)do b[f]=N(1,L(g[2],b[f]or 1))end
return b
end
local uX={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local ru={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function dl.random(Fs,n,gr)local function l(f,k)return n and e7(n,990+f,k)or c1.rollHero(k)end
local x=Fs==2
local function ev(f,b)return b[l(f,#b)]end
local eO=x and ev(1,{6,7,8,9,10,14,15,16,7,14})or ev(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local Cb=uX[gr]and l(13,4)>1 and uX[gr]or x and ev(10,{1,4,3,6,4})or ev(10,{1,2,3,5,6,2})local F2=ru[gr]and l(14,5)<=(gr==24 and 4 or 2)and not(x and ru[gr]==4)and ru[gr]or l(11,3)==1 and(x and ev(12,{2,9,6,3,9})or ev(12,{2,3,4,5,2,12}))or 1
return table.concat({x and ev(2,{1,2,4,5,7,8})or l(2,8),eO,l(3,3),x and ev(4,{1,2,4,4,6,5})or ev(4,{1,2,3,5,6,1}),x and ev(5,{2,5,1,4,2})or l(5,6),x and ev(6,{1,2,5,1,4})or l(6,6),x and ev(7,{1,2,3,3,4,6})or ev(7,{1,2,4,5,1,6}),x and 1 or l(8,2)==1 and 1 or l(9,9),Cb,F2,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
local function a4(n)local k=7;for j=1,#(n or'')do k=(k*31+n:byte(j))%99991 end;return k end
local A2={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function lc(x,be,c7)local er=b7 and 1 or 0
local gf=(be>=58 and x[3]==1)and 3 or be>=66 and 3 or x[3]local aT=A2[x[11]]if be<15 then aT={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local f5,bB,Ed,aU=aT[1],aT[2],64+aT[3],75+aT[4]
local el=Bd:get(x[1])local r=el[7]local dN,e=x[10],x[8]local eO=u2:get(x[2])or nil
if eO and eO[2]and(dN==4 or dN==5 or dN==10 or dN==11)and not eO[1]and not eO.two then eO=u2:get(2)end
local function hY(g,FP,id)local q={}for f,p in ipairs(FP or{})do q[f]=bt(p,true)end
if gf==1 then dE(g,b7 and q or nil)else fJ(g);if gf==2 then if b7 then cp(g,2,q,1.2)else cp(g,2,nil,1.2)end else for C,p in ipairs(q)do bU(p,0)end end;bU(g,er)end
end
if eO and eO[1]then hY(bt(eO[1]),eO[4])end
local gP=eO and eO[1]
if gP then fJ({38,74,62,74,63,100,37,100,38,74})end
eb({bt({39,78,38.5,90,34,96},true),bt({61,78,61.5,90,66,96},true)},er)cp({40,80,60,80,61,92,54,94,40,87,40,80},b7 and 2 or 3)local o=x[9]local eT=bt({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cn={table.unpack(eT)};cn[#cn+1],cn[#cn+2]=0,113
if gP or o~=2 and o~=6 and o~=7 then fJ(cn,not gP and 96)end
local F3={48,100,52,100,54,113,46,113,48,100}if o==1 then eb({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},er);kx(52.5,107,1);i3({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dE(cn);fJ({37,91,50,114,63,91,50,98,37,91});eb({{37,91,43,103,50,99,57,103,63,91}},0);dE(F3);dM(24,103,8,1);dM(30,96,1,9);dM(69,96,1,9)elseif o==3 then eb({bt({36,91,42,98,50,100,58,98,64,91},true),bt({33,94,40,102,50,104,60,102,67,94},true)},er);for f=0,5 do local h=8+f*14;bU({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then cp(cn,3,{bt({34,93,41,106,50,110,59,106,66,93},true)},-0.6);fJ(bt({36,90,42,104,50,108,58,104,64,90,50,98}));bU(bt({35,92,41,105,50,109,59,105,65,92},true),er);for f=0,6 do local i=0.5+f*0.357;kx(50+jO(i)*12,91+j6(i)*9,1.3)end
elseif o==5 then cp(cn,2,nil,0.5);fJ({37,91,50,114,63,91,50,98,37,91});eb({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},er)elseif o==6 then dE(cn);dE({37,84,63,84,65,97,35,97,37,84});dM(38,90,24,1);dM(38,94,24,1)
elseif o==7 then dE(cn);fJ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dM(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dM(p,100,14,1);dM(p,103,14,1)end;dM(34,97,1,8);dM(65,97,1,8)elseif o==8 then eb({{37,92,43,102,50,99,57,102,63,92}},er);dE({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dM(33,101,3,3);dM(64,101,3,3);dM(43,109,14,1)
else eb({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},er);i3({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bU(bt({33,94,34,106,42,110,44,107},true),2);bU(bt({67,94,68,103,66,108},true),2);kx(66,109,2.4)end
bU(eT,er)for C,p in ipairs({-1,1})do local u=bt({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gP then fJ(u)end;bU(u,er);if b7 then bU(bt({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local za=bt(D3(el));fJ(za,not gP and 74)local Ft={50+el[5]+0.5,el[6],50+el[7],el[8],50+el[9],el[10],50+el[11],el[12],50+el[13],el[14],50+el[13]-4,el[14]-2,50+el[11]-6,el[12]-3,50+el[9]-9,el[10],50+el[7]-5,el[8]+3,50+el[5]-3,el[6]+2}
i3(bt(Ft),0.85);bU(za,er)local u=x[4]for C,p in ipairs({-1,1})do
local h=50+p*f5
local function _(...)local b={...};for j=1,#b,2 do b[j]=h+p*b[j];b[j+1]=bB+b[j+1]end;return b end
local c=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local cB=u==6 and bt(_(-6.5,1.5,-2,-2.6,3,-c-0.4,7.5,-2.2),true)or u==5 and bt(_(-6.5,-0.6,-2,-c,3,-c+0.4,7,1.4),true)or bt(_(-6.5,0.8,-2.5,-c+0.3,2.5,-c,7,-0.2),true)
local dO=bt(_(-6.5,0.8,-2,c*0.75,3,c*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local xn=u==2 and 2.7 or 2.4
dE(hL(h,bB-(u==3 and 0.2 or 0.5),xn,10,L(xn,c-0.4)))if b7 then dM(h-1.3,bB-1.9,1.1,1.1)end
bU(cB,b7 and 2 or dl.coarse and 0 or 1);if not dl.coarse then bU(dO,0)end
if b7 and u~=3 then bU(bt(_(-5,-c-1.2,1,-c-2.6,7,-c+0.2),true),0)end
if u==4 then eb({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if u==5 or be>=50 then bU(bt(_(-5,c+1.8,1,c+3.6,6,c+1.4),true),0)end
if b7 then i3(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=x[5]local b=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dE(bt(_(-8,i,0,A,8.5,H,1,A+b,-7.5,i+b)))
end
local k=x[6]local jW=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cG=Ed+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local a8=k==3 and 4.5 or k==6 and 4.5 or 2.6
local E4=k==5 and bt({52.5,cG-8,53,cG-5},true)or bt({53.5,bB-2,50+a8-(k==2 and 0.6 or 0),(bB+cG)/2-1,k==6 and 51 or 52.5,cG-5,54,cG-2},true)
bU(E4,k==3 and er or 0)if k==5 then bU(hL(50,cG-2.5,4,12,3.6),0)end
bU(bt({50-jW,cG-3,50-jW-0.6,cG,50-jW+2,cG+1.2,47.5,cG+0.4,50,cG+2,52.5,cG+0.4,50+jW-2,cG+1.2,50+jW+0.6,cG,50+jW,cG-3},true),0)dE(hL(50-jW*0.52,cG+0.4,1.5,8,0.9));dE(hL(50+jW*0.52,cG+0.4,1.5,8,0.9))
i3({53,bB+4,56,cG-6,50+jW+2,cG-2,53.5,cG-3,53,bB+4},0.6,2)if b7 then eb({{49,cG+4,48.6,aU-4},{51,cG+4,51.4,aU-4}},0)end
local A=c7==1 and(x[7]==6 and 6 or 2)or c7==2 and 5 or x[7]local O,l,da=-1,-1,0
if A==2 or A==6 then O,l,da=-2.6,-2.6,1.2 elseif A==4 then O,l=0.6,-3 elseif A==5 then O,l,da=2,2,-0.6 end
if A==6 then
local D=bt({39,aU+O,50,aU-0.5,61,aU+l,57,aU+5,50,aU+7,43,aU+5});dE(D);dM(42.5,aU+0.6,15,2)else
local uq=A==3 and 3.6 or 2
dE(bt({40,aU+O,46,aU-uq,50,aU-uq+1,54,aU-uq,60,aU+l,55,aU+da+0.7,50,aU+da+1,45,aU+da+0.7}))
bU(bt({39,aU+O,45,aU+da+0.6,50,aU+da+0.8,55,aU+da+0.6,61,aU+l},true),er)bU(bt({43.5,aU+da+(A==3 and 4 or 3),50,aU+da+(A==3 and 6 or 4.6),56.5,aU+da+(A==3 and 4 or 3)},true),0)end
if b7 and e~=4 and e~=5 and e~=8 then i3({45,aU+7,55,aU+7,53,aU+9.5,47,aU+9.5,45,aU+7},0,2)end
if A==2 and b7 then eb({bt({37,aU-5,35,aU-2,36,aU+1},true),bt({63,aU-5,65,aU-2,64,aU+1},true)},0)end
local ff=el[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bt({50-r+0.5,50,50-r,66,34,84+ff+v*0.5,42,94+ff+v,50,97+ff+v,58,94+ff+v,66,84+ff+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aU-6,50,aU-5,39,aU-6,50-r+5,62})
hY(g,{{30,70,37,84+ff,43,93+ff+v},{42,84,46,92+ff+v},{57,84,54,93+ff+v},{70,70,63,84+ff,58,92+ff+v}})local D=hL(50,aU+1.5,9.5,12,4.6);fJ(D);dE(bt({42,aU+O*0.4,50,aU-1,58,aU+l*0.4,50,aU+1.6}));bU(bt({44,aU+3.4,50,aU+4.8,56,aU+3.4},true),0)
elseif e==4 then hY(bt({43,aU+7,50,aU+5.5,57,aU+7,56,93+ff,50,99+ff,44,93+ff}),{{47,aU+8,48,96+ff},{53,aU+8,52,96+ff}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,m=50+jO(i)*p,66+j6(i)*(20+ff-f%2*5);if m>aU+3 or h<38 or h>62 then bU({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};hY(p and b4(g)or g)end end
if e==2 or e==5 or e==8 then hY(bt({50,aU-6.5,57,aU-6,64,aU-0.5,56,aU-1.5,50,aU-2.4,44,aU-1.5,36,aU-0.5,43,aU-6}),{{43,aU-2,47,aU-5},{57,aU-2,53,aU-5}})
elseif e==3 or e==9 then hY(bt({50,aU-6,57,aU-5.6,65,aU-7,70,aU-10,69,aU-4,60,aU-0.6,50,aU-2.2,40,aU-0.6,31,aU-4,30,aU-10,35,aU-7,43,aU-5.6}))end
if be>=40 then eb({bt({42.5,cG,37.5,aU-4,37,aU+1},true),bt({57.5,cG,62.5,aU-4,63,aU+1},true)},0)end
if be>=52 then eb({bt({37,33,50,31.5,63,33},true),bt({40,29,50,27.5,60,29},true)},0)end
if be>=60 then for C,p in ipairs({-1,1})do local h=50+p*(f5+8);eb({{h,bB-1,h+p*4,bB-4},{h,bB+1,h+p*4.5,bB+1},{h,bB+3,h+p*4,bB+5.5}},0)end;eb({bt({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;kx(h,cG-5+p*7%5,0.45)end
elseif f==3 then kx(62,aU-3,1.3)elseif f==4 then eb({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then eb({bt({50,84+ff,49.4,86+ff,50,88+ff},true),bt({35,71,33.6,74,35,77},true),bt({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bU({47.5,bB-9,48.6,bB-5},0);bU({52.5,bB-9,51.4,bB-5},0)end
if eO and eO[2]then
if eO[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+jO(i)*v;g[#g+1]=42+j6(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+jO(i)*25;g[#g+1]=43+j6(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+jO(i)*30,41+j6(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
hY(bt(g),q)else
local g=bt(eO[2]=='parted'and A_ or eO[2]);hY(g,eO[3]);if eO.two then hY(b4(g))end
end
if eO.bun then hY(hL(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eO.crown then for p=0,8 do local i=3.5+p*0.348;hY(hL(50+jO(i)*31,36+j6(i)*31,5.6,10,4.4))end end
if eO.braid then for p=0,4 do hY(hL(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dE({76,102,84,102,84,105,76,105,76,102})end
end
if dN==2 then for C,p in ipairs({-1,1})do bU(hL(50+p*f5,bB,8.6,18),er);bU({50+p*(f5+8.6),bB-1,50+p*r,bB-3},er)end;bU(bt({50-f5+8.4,bB-1,50,bB-3,50+f5-8.4,bB-1},true),er)elseif dN==3 then for C,p in ipairs({-1,1})do local h=50+p*f5;bU({h-9,bB-6,h+9,bB-6,h+7.5,bB+6,h-7.5,bB+6,h-9,bB-6},3);dE({h-9.5,bB-7,h+9.5,bB-7,h+9,bB-4.5,h-9,bB-4.5,h-9.5,bB-7});bU({50+p*(f5+9),bB-5,50+p*r,bB-4},2)end;bU({47,bB-3.5,53,bB-3.5},2)
elseif dN==4 then local g=bt({14,31,15,14,34,2,66,1,86,13,86,31,50,25});fJ(g);cp(g,2,{bt({24,24,34,10,52,6},true),bt({60,23,68,12,76,12},true)},0.9);bU(g,er);dE(bt({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dN==5 then dE({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bt({32,12,36,3,44,1},true)});dE(bt({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dM(25,17,50,1);dM(25,20.5,50,1)
elseif dN==6 then
local g=bt({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});fJ(g);bU(g,er);eb({bt({26,30,38,16,58,10},true),bt({18,60,20,78,34,92},true),bt({82,60,80,78,66,92},true),bt({46,94,40,104,36,108},true),bt({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;kx(50+jO(i)*34,46+j6(i)*36,1.6)end
elseif dN==7 then eb({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dN==8 then dE(hL(50-f5,bB,8.6,14,7.6));eb({{50-f5-7,bB-4,50-r,bB-12},{50-f5+6,bB-5,50+r-2,25}},2)
elseif dN==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bU({h,58,h,61},0);kx(h,64,2.6);if b7 then dM(h-1.2,62.6,1,1)end end
elseif dN==10 then local g=bt({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});fJ(g);bU(g,er);eb({bt({36,18,34,4,30,-2},true),bt({50,16,50,2},true),bt({64,18,66,4,70,-2},true)},0);bU(bt({23,20,50,16,77,20},true),er)
elseif dN==11 then dE(bt({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};fJ(g);bU(g,er);kx(50,10,3);dM(48.5,4,3,10);dM(46,7.5,8,2.4);dE(bt({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dN==13 then for C,p in ipairs({-1,1})do dE(hL(50+p*f5,bB,9,14,7.4))end;eb({{50-f5,bB-3,50+f5,bB-3},{50-f5-8,bB-2,50-r,bB-4},{50+f5+8,bB-2,50+r,bB-4}},1)elseif dN==12 then dE(bt({58,aU+1,70,aU+6,72,aU+3,82,aU+3,81,aU+14,73,aU+14,71,aU+9,58,aU+3.5}));dM(74,aU+3.4,6,1);eb({bt({77,aU,80,aU-6,76,aU-12,80,aU-18},true)},0)end
end
local dZ,fs={},{}function dl.draw(t,h,m,iD,xI,be,c7)c1.g=t
c1.pause(3)be=be or 30
local kq=be<15 and 10 or be>=66 and 66 or be>=60 and 60 or be>=58 and 58 or be>=52 and 52 or be>=50 and 50 or be>=40 and 40 or 30
local I=iD..':'..tostring(xI)..':'..kq..':'..(c7 or 0)
local O=dZ[I]if not O then
fM,R,b7=iD,{},iD>=0.7 and not dl.coarse
lc(dl.parse(xI),kq,c7)c1.pause(3)O={}for f,g in ipairs(R)do
if f%60==0 then c1.pause(1)end
local e={g.w or 0}for j=1,#g do e[j+1]=V(g[j]+40,0,255)end
O[f]=string.pack('>s2',string.char(table.unpack(e)))
end
R=nil
O=table.concat(O)dZ[I]=O;fs[#fs+1]=I
if#fs>4 then dZ[table.remove(fs,1)]=nil end
end
h,m=aR(h),aR(m)local ad=1
while ad<=#O do
local k=string.unpack('>I2',O,ad)local eF=ad+2
ad=eF+k
local r=O:byte(eF)if r>0 then local i,e,o=O:byte(eF+1,eF+3);c1.cut(h+i-40,m+e-40,o-40,r)
else
local b,D={O:byte(eF+1,ad-1)},m+c1.oy-40
for j=1,#b,2 do b[j],b[j+1]=b[j]+h-40,b[j+1]+D end
c1.g:polyline(b)end
end
end
function dl.forget()dZ,fs={},{}end
dl.hash=a4
dl.dice=c1.rollHero
function dl.seed(k)c3=k%2147483647+1 end
function dl.hero(t,h,m,iD,c,c7)
c=c or a.st.hero
dl.draw(t,h,m,iD,c.look,c.age or a.Hero.age(),c7)end
function dl.who(t,h,m,iD,g,c7)if not g.look then g.look=dl.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dl.draw(t,h,m,iD,g.look,g.age or 30,c7)end
end
do
local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aO,bX,k8,oU=480,800,16,86,706
local nn=700
local wV={}local function sO(k)local x=wV[k]if not x then
local ag=ctx and ctx.fonts
local ac,y=pcall(function()return ag:size(k)end)
x=ac and y or ag and ag.small
wV[k]=x
end
return x
end
s.font=sO
local function gm(n,k)local x=sO(k);return x and x.measure and x:measure(n)or#n*k//2 end
s.width=gm
local t
local function at(h,m,n,k)t:text(h,m,n,{font=sO(k)})end
s.text=at
local function cV(h,m,r,c)t:rect(h,m,r,c,{fill=true})end
s.fill=cV
function s.round(h,m,r,c,l,oM)t:rect(h,m,r+1,c+1,{radius=math.min(l or 8,c//2),line_width=oM or 1})end
local function ln(h,m,r,c,l)l=l or 8
t:polyline({h+l-2,m+c+1,h+r-l+2,m+c+1,h+r-l,m+c+2,h+l,m+c+2})end
function s.paper(h,m,r,c)t:rect(h,m,r,c,{fill=true,color=0})end
local oP,nj={},0
local function kc(n,k,r)local I=k..':'..r..':'..n
local F=oP[I]if F then return F end
F={}for kP in(n..'\n'):gmatch('(.-)\n')do
local az=''for fv in kP:gmatch('%S+')do
if gm(fv,k)>r then
if az~=''then F[#F+1]=az end
az=''for eU in fv:gmatch('[\0-\127\194-\244][\128-\191]*')do
if az~=''and gm(az..eU,k)>r then F[#F+1]=az;az=eU else az=az..eU end
end
else
local fY=az==''and fv or az..' '..fv
if az~=''and gm(fY,k)>r then F[#F+1]=az;az=fv else az=fY end
end
end
F[#F+1]=az
end
if nj>=96 then oP,nj={},0 end
nj=nj+1
oP[I]=F
return F
end
s.wrap=kc
a.on('begin',function()s.hits={}end);a.on('load',function()s.hits={}end)s.TIGHT=3000
function s.lean(ah)if ah=='map'and a.TownArt then a.TownArt.forget()elseif ah=='place'and a.Map then a.Map.forget()end
if ah~='house'and ah~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.memKB()<s.TIGHT-150 then return end
if ah~='map'and a.Map then a.Map.forget()end
if ah~='place'and a.TownArt then a.TownArt.forget()end
a.collect()
end
function s.pad(e,gA,dv,gH)gA=math.max(0,gA)if dv()>gA then gH(gA)end
e[#e+1]={'img',282,function(t,h,m,r)local K=dv()s.round(h,m,r,48);s.mid(h,r,m+9,a.money(K*100),26,true)local function I(o,l,Dy,aS,a6)s.btn(h+o*90,m+58+l*56,Dy,46,aS,a6)end
local function aa(k,x0)return function()local y=dv();gH(y>(gA-k)//x0 and gA or y*x0+k)end end
for k=1,9 do I((k-1)%3,(k-1)//3,84,tostring(k),aa(k,10))end
I(0,3,84,'0',aa(0,10));I(1,3,84,'00',aa(0,100));I(2,3,84,d(-761),function()gH(dv()//10)end)
I(3,0,178,d(-762),function()gH(gA)end);I(3,1,178,d(-763),function()gH(gA//2)end)I(3,2,178,d(-764),function()gH(gA//10)end);I(3,3,178,d(-765),function()gH(0)end)
end}end
function s.tabs(cW,bO,bC)return{'img',48,function(t,h,m,r)local dR=(r-(#cW-1)*4)//#cW
for f,n in ipairs(cW)do s.btn(h+(f-1)*(dR+4),m,dR,40,n,function()s.page=1;bC(f)end,false,bO==f)end
end}end
local lO=0
function s.sum(bN,at,gA,aS,a6)lO=0;s.go('sum',{bN,at,gA,aS,a6})end
s.screens.sum=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return lO end,function(y)lO=y end)e[#e+1]={'b',i[4]..' '..a.money(lO*100),function()local k=lO*100
s.back();lO=0
local l=i[5](k)if type(l)=='string'then a.note(l)end
a.save()end,nil,lO<1 and d(-766)or nil}return e
end
function s.ask(bN,at,aS,a6,cs,EC)s.go('ask',{bN,at,aS,a6,cs,EC})end
function s.go(ah,cs)
local d8=s.stack[#s.stack]if d8 then d8.page=s.page end
s.stack[#s.stack+1]={ah,cs};s.page=1;oP,nj={},0;s.lean(ah)end
function s.link(ah)return function()s.go(ah)end
end
function s.back()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;oP,nj={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
function s.home(ah,cs)s.stack={};s.go(ah or'town',cs)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dD(h,m,r,c,a6)s.hits[#s.hits+1]={h,m,r,c,a6}end
s.hit=dD
local function fW(e)local M=e[1]
if M=='h'then e.lines=kc(e[2],26,J-2*bX);return#e.lines*32+8
elseif M=='t'then e.lines=kc(e[2],20,J-2*bX);return#e.lines*26+6
elseif M=='note'then e.lines=kc(e[2],20,J-2*bX-20);return#e.lines*26+22
elseif M=='s'then e.lines=kc(e[2],16,J-2*bX);return#e.lines*21+4
elseif M=='r'then
e.up=gm(e[2],20)>162
e.lines=kc(tostring(e[3]or''),20,J-2*bX-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=gm(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eR=e[4]and gm(e[4],16)+14 or 0
e.lines=kc(e[2],20,J-2*bX-24-eR)e.why=e[5]and kc(e[5],16,J-2*bX-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function Cv(e,m)local M=e[1]if M=='h'then
for j,az in ipairs(e.lines)do at(bX,m+(j-1)*32,az,26)end
elseif M=='t'then
for j,az in ipairs(e.lines)do at(bX,m+(j-1)*26,az,20)end
elseif M=='note'then
local c=#e.lines*26+12
s.round(bX,m,J-2*bX,c,6);cV(bX+5,m+6,3,c-12)for j,az in ipairs(e.lines)do at(bX+16,m+6+(j-1)*26,az,20)end
elseif M=='s'then
for j,az in ipairs(e.lines)do at(bX,m+(j-1)*21,az,16)end
elseif M=='r'then
at(bX,m,e[2],20)if e.up then m=m+26 end
for j,az in ipairs(e.lines)do at(bX+170,m+(j-1)*26,az,20)end
elseif M=='bar'then
local y=a.clamp(e[3],0,100)at(bX,m,e[2],20)if e.up then m=m+28 end
s.round(bX+170,m+5,222,16,5)if y>0 then cV(bX+173,m+8,math.max(2,y*216//100),10)end
at(bX+402,m,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local h9=tostring(e[6]or e[3])at(bX,m,e[2],20)s.bold(J-bX-gm(h9,20),m-1,h9,20)s.scale(bX+12,m+30,J-2*bX-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local c=#e.lines*26+16
local ds=e[5]~=nil
if ds then t:line(bX+8,m+c-1,J-bX-8,m+c-1)else s.round(bX,m,J-2*bX,c);ln(bX,m,J-2*bX,c)end
for j,az in ipairs(e.lines)do at(bX+12,m+8+(j-1)*26,az,20)end
if e[4]then at(J-bX-10-gm(e[4],16),m+11,e[4],16)end
if e.why then for j,az in ipairs(e.why)do at(bX+12,m+c+2+(j-1)*21,az,16)end end
if not ds and e[3]then dD(bX,m,J-2*bX,c,e[3])end
elseif M=='g'then
local bj=(J-2*bX-12)//2
for k=2,#e do
local h,bm=bX+(k%2)*(bj+12),m+(k-2)//2*52
s.round(h,bm,bj,44);ln(h,bm,bj,44)if e[k][3]then s.round(h+3,bm+3,bj-6,38,6);cV(h+10,bm+18,8,8)end
local n=e[k][1]local dP=gm(n,20)>bj-16 and 16 or 20
at(h+(bj-gm(n,dP))//2,bm+(dP==20 and 10 or 13),n,dP)dD(h,bm,bj,44,e[k][2])end
elseif M=='img'then e[3](t,bX,m,J-2*bX,e[2])end
end
local function iV(h,m,n,k)at(h,m,n,k);at(h+1,m,n,k)end
s.bold=iV
function s.scale(h,m,r,j,k,d7,eD,gH)if k<2 then return end
local ad=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if ad>h then cV(h,m+12,ad-h,5)end
t:rect(h,m+12,r,5)local kK=k>21 and 21 or k
for f=1,kK do local b=h+(r-1)*(f-1)//(kK-1);t:line(b,m+19,b,m+24)end
cV(ad-9,m,19,29);s.paper(ad-7,m+2,15,25)for f=-3,3,3 do t:line(ad+f,m+7,ad+f,m+21)end
at(h-4,m+30,d7,16);at(h+r+4-gm(eD,16),m+30,eD,16)local ed=math.max(0,h-14)dD(ed,m-8,math.min(479,h+r+14)-ed,52,function(ct)gH(a.clamp(((ct-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)
end
local function da(h,r,m,n,k,gZ)local q3=h+(r-gm(n,k))//2;if gZ then iV(q3,m,n,k)else at(q3,m,n,k)end end
s.mid=da
function s.btn(h,m,r,c,aS,a6,gZ,bu)s.round(h,m,r,c,8,gZ and 2 or 1)if bu then cV(h+8,m+c-5,r-16,3)elseif not gZ then ln(h,m,r,c)end
local dP=gm(aS,20)>r-12 and 16 or 20
da(h,r,m+(c-dP)//2-3,aS,dP,gZ or bu)if a6 then dD(h,m,r,c,a6)end
end
s.foot=ln
local function tN(h,m,c)local g,b4={},false
for f=0,c do
local r=(c//2-math.abs(f-c//2))*3//2
local i,e=h,h+r
if b4 then i,e=e,i end;b4=not b4
g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f
end
t:polyline(g)end
local function po(h,m,bh)local v=bh and-1 or 1
for p=0,1 do t:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=po
local mc={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bk()local q=a.st
local c=q and q.hero
local av=s.stack[#s.stack]if s.plain[av[1]]then return end
if not c or s.bare[av[1]]then
iV(bX,8,'Life17',20)
t:line(0,38,J,38)if#s.stack>1 then
s.btn(bX,738,140,48,d(-772),function()s.back()end)end
return
end
iV(8,7,a.clock(),20)iV(78,7,a.money(c.cash),20)local h=J-8
local b2=h
for C,y in ipairs{{d(-773),c.mood,25},{d(-774),c.food,25},{d(-775),c.energy,25},{d(-776),c.health,35}}do
local n=y[1]..' '..y[2]local fm=y[2]<y[3]local r=gm(n,17)h=h-r
if fm then iV(h,9,n,17);t:rect(h-4,5,r+8,26)else at(h,9,n,17)end
h=h-12
end
if s.screens.body and av[1]~='body'then dD(h,0,b2-h,34,s.link('body'))end
t:line(0,34,J,34);t:line(0,35,J,35)
local nI=#s.stack>1
if nI then
po(22,57,true)dD(0,36,60,44,function()s.back()end)else
for f=0,2 do cV(14,47+f*9,32,4)end
dD(0,36,60,44,s.link('menu'))end
cV(60,36,2,44)iV(70,39,a.weekdayName(),17)at(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)
cV(198,36,2,44)local S=c.job
local mI=a.Hero.post(c)or d(-777)mI=a.cap(mI)local DE=a.Town.name(a.Hero.town())if gm(mI,17)>138 then mI=kc(mI,17,138)[1]end
iV(208,39,mI,17);at(208,58,DE,16)dD(200,36,150,44,function()s.home('deals');s.go('work')end)
for j=1,2 do
local a8=352+(j-1)*64
cV(a8,36,2,44)for f=1,j do tN(a8+33-j*7+(f-1)*13,41,14)end
da(a8,64,59,j==1 and d(-778)or d(-779),16,true)dD(a8,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
t:line(0,80,J,80);t:line(0,81,J,81)
t:line(0,oU-1,J,oU-1)local kU=s.stack[1][1]for j,b_ in ipairs(mc)do
local a8=(j-1)*96
local bu=kU==b_[1]if bu then cV(a8+8,oU,80,6)end
da(a8,96,774,a.T(b_[2]),16,bu)dD(a8,oU,96,94,function()s.home(b_[1])end)end
if s.pages>1 then
local m,dR=656,150
s.round(bX,m,dR,42);po(bX+22,m+21,true);da(bX+20,dR-20,m+10,d(-780),20)dD(bX,m,dR,42,function()s.page=(s.page-2)%s.pages+1 end)da(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-bX-dR,m,dR,42);ln(J-bX-dR,m,dR,42);po(J-bX-22,m+21);da(J-bX-dR,dR-20,m+10,d(-781),20)
dD(J-bX-dR,m,dR,42,function()s.page=s.page%s.pages+1 end)end
end
local function zk(jK,ln)local g4,bb,e9={{}},1,0
for k,e in ipairs(jK)do
e.tall=e.tall or fW(e)local ek=jK[k+1]local bI=e.tall+((e[1]=='h'or e[1]=='s'and ek and ek[1]=='b')and ek and(ek.tall or fW(ek))or 0)
if e.keep then
for B=k+1,k+e.keep do
local aK=jK[B]aK.tall=aK.tall or fW(aK)bI=bI+aK.tall
end
end
if e9>0 and e9+bI>ln-k8 then bb=bb+1;g4[bb]={};e9=0 end
if not(e[1]=='gap'and e9==0)then
g4[bb][#g4[bb]+1]=e
e9=e9+e.tall
end
end
return g4
end
function s.draw(r9)t=r9
s.hits={}t:clear(0)local av=s.stack[#s.stack]if not av then return end
if a.st and a.st.hero and not s.bare[av[1]]and not s.plain[av[1]]then
for j,b_ in ipairs(mc)do a.Map.pic(t,b_[1],(j-1)*96+48,743)end
end
if s.busy then bk();da(0,J,380,s.busy,22,true);s.hits={};return end
local jK=s.screens[av[1]](av[2])or{}local bd=a.saveError and d(-782)or a.said
if bd and(av[1]=='start'or av[1]=='hero'or not(jK[1]and jK[1][1]=='img'))then table.insert(jK,2,{'note',bd})end
local pa=not(a.st and a.st.hero)or s.bare[av[1]]local g4=zk(jK,pa and 730+k8-46 or 700)if#g4>1 and not pa then g4=zk(jK,650)end
s.pages=#g4
if s.page>s.pages then s.page=s.pages end
if pa and s.pages>1 then
local fS=s.page<s.pages and d(-781)or d(-783)
s.btn(J-bX-140,738,140,48,fS,function()s.page=s.page%s.pages+1 end,true)end
bk()local BP=s.hits
s.hits={}local m=pa and 46 or k8
for C,e in ipairs(g4[s.page])do Cv(e,m);m=m+e.tall end
for C,c in ipairs(BP)do s.hits[#s.hits+1]=c end
end
function s.tap(h,m)
for k=#s.hits,1,-1 do
local c=s.hits[k]if h>=c[1]and h<c[1]+c[3]and m>=c[2]and m<c[2]+c[4]then
a.said=nil
c[5](h,m)return true
end
end
return false
end
function s.swipe(aC,y)local bw=math.abs(aC)+math.abs(y)local av=s.stack[#s.stack]if bw>30 and av and av[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(aC,y);return true end
if bw>90 and s.pages>1 then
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
local eI={lines={},peak=0,at=''}a.Log=eI
local ke,rw,AX='simlog.txt',60,40
local d8,gI,uv,zm=nil,0,false,false
local function av()local b=s.stack[#s.stack];return b and b[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function az(at)local O=eI.lines
O[#O+1]='d'..Y()..' '..av()..' '..a.memKB()..'KB '..at
if#O>rw then table.remove(O,1)end
end
function eI.text()local c=a.st and a.st.hero
local es='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' mem '..a.memKB()..'KB peak '..eI.peak..'KB ('..eI.at..')'
..(c and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#c.pp)or'')return es..'\n== this session\n'..table.concat(eI.lines,'\n')..(d8 and('\n== the session before\n'..d8)or'')..'\n'end
function eI.keep()if not(zm and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(ke,eI.text())end)end
local xy,j3=nil,0
function eI.err(cZ,u,ic)if tostring(u)==xy then j3=j3+1;if j3==10 or j3==100 then az('  the same again x'..j3)end;return end
xy,j3=tostring(u),0
az('ERROR '..cZ..': '..tostring(u))
if ic then for b in tostring(ic):gmatch('[^\n]+')do if b:find('%.lua:%d')then az('  '..b:gsub('^%s+',''):sub(1,120))end end end
eI.keep()end
function eI.note(at)az(at)end
local ic
local function C4(u)ic=debug and debug.traceback and debug.traceback(tostring(u),2)or nil;return u end
function eI.call(cZ,a6,...)ic=nil
local ac,u
if xpcall then ac,u=xpcall(a6,C4,...)else ac,u=pcall(a6,...)end
if not ac then eI.err(cZ,u,ic)end
return ac,u
end
local fp=s.lean
function s.lean(ah)fp(ah)local p0=a.memKB()if p0>eI.peak then eI.peak,eI.at=p0,ah end
az('> '..ah)gI=gI+1
if p0>=s.TIGHT and not uv then uv=true;az('MEMORY near the end');eI.keep()elseif p0<s.TIGHT-200 then uv=false end
if gI%12==0 then eI.keep()end
end
function eI.start()local ac,n=pcall(function()return ctx.storage:read(ke)end)
if ac and type(n)=='string'then
local bx=n:match('== this session\n(.-)\n== the session before')or n:match('== this session\n(.*)$')or''local R={}for O in bx:gmatch('[^\n]+')do R[#R+1]=O end
while#R>AX do table.remove(R,1)end
local fD=R[#R]or''
local es=n:match('^[^\n]*')or''d8=es..'\n'..table.concat(R,'\n')..(fD:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
zm=true
az('START '..a.ver)eI.keep()end
function eI.leave()az('LEAVE');eI.keep()end
a.on('begin',function()az('NEW LIFE year '..a.year())end)a.on('load',function()az('LOADED')end)s.screens.log=function()local e={{'h',d(-784)},{'t',d(-785)}}
for O in eI.text():gmatch('[^\n]+')do e[#e+1]={'s',O}end
return e
end
end
do
local a=Sim
local c1={pause=function()end}local ba,L,N=math.floor,math.min,math.max
local function aR(y)return ba(y+0.5)end
local aq={out={},lod=0}a.Iso=aq
local iQ,gN=16,30
local gQ={}local f9,kl,f2,km,jE={},0,0,479,799
local eX,kG,jY,jZ=40,25,240,190
local v3,jL=0,0
local l3=(1<<gN)-1
function aq.begin(ed,bH,b2,aV,r,c,a9,bo)kl,f2,km,jE=ed,bH,b2,aV
eX,kG,jY,jZ=r,c,a9,bo
local k=(aV-bH+1)*iQ
f9=table.create and table.create(k,1)or{}gQ=table.create and table.create(k,1)or{}for f=0,k do f9[f],gQ[f]=0,0 end
aq.out={}end
function aq.at(aC,y)v3,jL=aC,y end
local function _(aC,y,H)aC,y=aC+v3,y+jL;return jY+(aC-y)*eX,jZ+(aC+y)*kG-(H or 0)end
aq.P=_
local fw=0
local T,aB={},{}local function aK(g,k,bm)local i,e=1e9,-1e9
local ct,bA=g[k-1],g[k]for f=1,k,2 do
local h1,g5=g[f],g[f+1]
if(bA<=bm and g5>=bm)or(g5<=bm and bA>=bm)then
local h,H=ct,h1
if bA~=g5 then h=ct+(bm-bA)*(h1-ct)/(g5-bA);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
ct,bA=h1,g5
end
return i,e
end
local function dU(g)local k=#g
local d7,eD=1e9,-1e9
for f=2,k,2 do local m=g[f];if m<d7 then d7=m end;if m>eD then eD=m end end
local bH,aV=N(f2,ba(d7+0.5)),L(jE,ba(eD+0.5))if bH>aV then return end
fw=fw+(aV-bH)*3
for m=bH,aV do T[m],aB[m]=1e9,-1e9 end
local ct,bA=g[k-1],g[k]for f=1,k,2 do
local h1,g5=g[f],g[f+1]
local ex,e2,fx,f0=ct,bA,h1,g5
if e2>f0 then ex,e2,fx,f0=fx,f0,ex,e2 end
local a_,au=-(-e2//1)|0,f0//1|0
if a_<bH then a_=bH end;if au>aV then au=aV end
if e2==f0 then
if a_==au then
if fx<ex then ex,fx=fx,ex end
if ex<T[a_]then T[a_]=ex end;if fx>aB[a_]then aB[a_]=fx end
end
elseif a_<=au then
local v=(fx-ex)/(f0-e2)local h=ex+(a_-e2)*v
for m=a_,au do
if h<T[m]then T[m]=h end;if h>aB[m]then aB[m]=h end
h=h+v
end
end
ct,bA=h1,g5
end
if bH<d7 then T[bH],aB[bH]=aK(g,k,d7)end
if aV>eD then T[aV],aB[aV]=aK(g,k,eD)end
local ad=(bH-f2)*iQ
for m=bH,aV do
local i,e=(T[m]+0.5)//1|0,(aB[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local nf,ra=ad+i//gN,ad+e//gN
local A,u=l3<<(i%gN)&l3,l3>>(gN-1-e%gN)if nf==ra then f9[nf]=f9[nf]|(A&u)else
f9[nf]=f9[nf]|A
for r=nf+1,ra-1 do f9[r]=l3 end
f9[ra]=f9[ra]|u
end
end
ad=ad+iQ
end
end
aq.mark=dU
local bO
local function aa(h,m)local k=#bO
if k>=112 then local a_=bO;bO={a_[k-1],a_[k]};k=2;aq.out[#aq.out+1]=bO end
bO[k+1]=h;bO[k+2]=m
end
local eb=0
local function eF(h,m)bO={h,m};aq.out[#aq.out+1]=bO;eb=eb+1;if eb>=150 then eb=0;c1.pause(1)end end
local function db(h,m)local k=#bO;if bO[k-1]~=h or bO[k]~=m then aa(h,m)end end
local function ae(g)if fw>2500 then fw=0;c1.pause(8)end
local f9,gQ,kl,f2,km,jE=f9,gQ,kl,f2,km,jE
local bu=false
local fx,f0=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local ex,e2=fx,f0
fx,f0=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local ce,ck=fx-ex,f0-e2
local k,A=ce<0 and-ce or ce,ck<0 and-ck or ck
if A>k then k=A end
fw=fw+k+2
local qv=f==3 and 0 or 1
if e2<f2 and f0<f2 or e2>jE and f0>jE or ex<kl and fx<kl or ex>km and fx>km then
bu=false
elseif ex<kl or fx<kl or ex>km or fx>km or e2<f2 or f0<f2 or e2>jE or f0>jE then
local dc,dj=k>0 and ce/k or 0,k>0 and ck/k or 0
local hX,g1=ex,e2
for p=qv,k do
local h,m=(ex+dc*p+0.5)//1|0,(e2+dj*p+0.5)//1|0
local r,jJ=0,0
local c3=h>=kl and h<=km and m>=f2 and m<=jE
if c3 then r=(m-f2)*iQ+h//gN;jJ=1<<(h%gN);c3=f9[r]&jJ==0 end
if c3 then
if not bu then eF(h,m);bu=true end
gQ[r]=gQ[r]|jJ
elseif bu then db(hX,g1);bu=false end
hX,g1=h,m
end
elseif ce==0 then
local b5=ck<0 and-1 or 1
local jJ,sz=1<<(ex%gN),b5*iQ
local r=(e2+b5*qv-f2)*iQ+ex//gN
for p=qv,k do
if f9[r]&jJ==0 then
if not bu then eF(ex,e2+b5*p);bu=true end
gQ[r]=gQ[r]|jJ
elseif bu then db(ex,e2+b5*(p-1));bu=false end
r=r+sz
end
else
local dc,dj=ce/k,ck/k
local an,hQ=ex+0.5,e2-f2+0.5
for p=qv,k do
local h,m=(an+dc*p)//1|0,(hQ+dj*p)//1|0
local r,jJ=m*iQ+h//gN,1<<(h%gN)if f9[r]&jJ==0 then
if not bu then eF(h,m+f2);bu=true end
gQ[r]=gQ[r]|jJ
elseif bu then db((an+dc*(p-1))//1|0,((hQ+dj*(p-1))//1|0)+f2);bu=false end
end
end
if bu then db(fx,f0)end
end
end
aq.path=ae
local function az(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
ae(g)end
aq.line=az
local function fc(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
dU(g)end
aq.cover=fc
local function i3(b0,cb,a8,a5,a9,bo,ce,ck,b5)if aq.lod>0 then b5=b5+aq.lod end
local dT=N(math.abs(a8-b0),math.abs(a5-cb),math.abs(a9-ce))
local k=ba(dT/b5)if k<1 then return end
local g,b4={},false
for f=1,k do
local b=f/(k+1)local b2,aV,cS,cT=b0+(a8-b0)*b,cb+(a5-cb)*b,ce+(a9-ce)*b,ck+(bo-ck)*b
if b4 then b2,aV,cS,cT=cS,cT,b2,aV end
b4=not b4
g[#g+1]=b2;g[#g+1]=aV;g[#g+1]=cS;g[#g+1]=cT
end
ae(g)end
aq.hatch=i3
local function lH(i,e,o,v,b5)local b0,cb=_(i[1],i[2],i[3]);local a8,a5=_(e[1],e[2],e[3]);local a9,bo=_(o[1],o[2],o[3]);local ce,ck=_(v[1],v[2],v[3])i3(b0,cb,a8,a5,a9,bo,ce,ck,b5)end
local function GE(b0,cb,a8,a5,H,c,k,r)
local g={}local dT=a8-b0
for f=1,k do
local o=b0+dT*f/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=cb+(a5-cb)*(h-b0)/dT-H
local i,e=m,m-c
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=cb+(a5-cb)*(h-b0)/dT-H end
end
if#g>=4 then ae(g)end
end
local function cY(aX,bR,aI,aY,fL,dY,D)D=D or{}local hX,g1=_(aX,aY,fL);local g2,cF=_(aI,aY,fL);local gF,m0=_(aI,bR,fL)local c=dY-fL
local x=D.fl or 1
local sJ=c/x
local GA=N(2,L(D.wh or 5,ba(sJ*0.5)))if(D.nl or 0)>0 then for f=0,x-1 do GE(hX,g1,g2,cF,f*sJ+sJ*0.32,GA,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then i3(g2,cF,gF,m0,gF,m0-c,g2,cF-c,D.dark or 3)end
az({aX,aY,fL,aI,aY,fL,aI,bR,fL,aI,bR,dY,aI,aY,dY,aI,aY,fL,aI,aY,dY,aX,aY,dY,aX,aY,fL})fc({aX,aY,fL,aI,aY,fL,aI,bR,fL,aI,bR,dY,aI,aY,dY,aX,aY,dY})end
aq.walls=cY
local function ir(aX,bR,aI,aY,H,fF)
fF=fF or 0.06
az({aX,aY,H,aX,bR,H,aI,bR,H,aI,aY,H,aX,aY,H})if fF>0 then az({aX+fF,aY-fF,H,aX+fF,bR+fF,H,aI-fF,bR+fF,H,aI-fF,aY-fF,H,aX+fF,aY-fF,H})end
fc({aX,aY,H,aX,bR,H,aI,bR,H,aI,aY,H})end
aq.flat=ir
local function hR(aX,bR,aI,aY,H,l,rY,b5)
local u=0.035
aX,bR,aI,aY=aX-u,bR-u,aI+u,aY+u
b5=b5 or 3
if rY=='v'then
local A=(aX+aI)/2
lH({aI,aY,H},{aI,bR,H},{A,bR,H+l},{A,aY,H+l},N(2,b5-1))az({aX,aY,H,aI,aY,H,A,aY,H+l,aX,aY,H,A,aY,H+l,A,bR,H+l,aI,bR,H,aI,aY,H})fc({aX,aY,H,aI,aY,H,aI,bR,H,A,bR,H+l,A,aY,H+l})
else
local A=(bR+aY)/2
lH({aX,aY,H},{aI,aY,H},{aI,A,H+l},{aX,A,H+l},b5+2)lH({aI,aY,H},{aI,bR,H},{aI,A,H+l},{aI,A,H+l},2)az({aI,bR,H,aI,aY,H,aI,A,H+l,aI,bR,H,aI,aY,H,aX,aY,H,aX,A,H+l,aI,A,H+l})fc({aX,aY,H,aI,aY,H,aI,bR,H,aI,A,H+l,aX,A,H+l})
end
end
aq.gable=hR
local function f7(aX,bR,aI,aY,H,l,b5)local u=0.035
aX,bR,aI,aY=aX-u,bR-u,aI+u,aY+u
local ms,mt=aI-aX,aY-bR
local i,e,o,v
if ms>=mt then i,e,o,v=aX+mt/2,bR+mt/2,aI-mt/2,bR+mt/2 else i,e,o,v=aX+ms/2,aY-ms/2,aX+ms/2,bR+ms/2 end
b5=b5 or 3
local qm,j_={i,e,H+l},{o,v,H+l}if ms>=mt then
lH({aX,aY,H},{aI,aY,H},j_,qm,b5+2);lH({aI,aY,H},{aI,bR,H},j_,j_,2)az({aX,aY,H,aI,aY,H,aI,bR,H,o,v,H+l,aI,aY,H,o,v,H+l,i,e,H+l,aX,aY,H})fc({aX,aY,H,aI,aY,H,aI,bR,H,o,v,H+l,i,e,H+l})else
lH({aX,aY,H},{aI,aY,H},qm,qm,b5+2);lH({aI,aY,H},{aI,bR,H},j_,qm,2)
az({aX,aY,H,aI,aY,H,aI,bR,H,o,v,H+l,i,e,H+l,aI,aY,H,i,e,H+l,aX,aY,H})fc({aX,aY,H,aI,aY,H,aI,bR,H,o,v,H+l,i,e,H+l})end
end
aq.hip=f7
local function Fc(aC,y,l,fG,fL,dY,bL,pw)local h,m=_(aC,y,0)local f=kG/eX
local g={}local function vM(a9,bo,jo,a_,au,k)for p=0,k do local i=a_+(au-a_)*p/k;g[#g+1]=a9+jo*math.cos(i);g[#g+1]=bo+jo*f*math.sin(i)end end
local k=l>=7 and 8 or 4
if bL=='dome'or bL=='cone'then
local p={}local c=bL=='dome'and fG or fG*2
if bL=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fG*math.cos(i);p[#p+1]=m-dY-c*math.sin(i)end
else p={h-fG-1,m-dY,h,m-dY-c,h+fG+1,m-dY}end
for B=1,L(4,ba(fG/2))do local i=B/(ba(fG/2)+1);local b=bL=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fG*i;p[#p+1]=m-dY+1;p[#p+1]=h+fG*i;p[#p+1]=m-dY-c*b;p[#p+1]=h+fG*i;p[#p+1]=m-dY+1 end
ae(p)local A={}if bL=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fG*math.cos(i);A[#A+1]=m-dY-c*math.sin(i)end else A={h-fG-1,m-dY,h,m-dY-c,h+fG+1,m-dY}end
dU(A)else
vM(h,m-dY,fG,0,2*math.pi,2*k);ae(g);dU(g);g={}end
if(pw or 2)>0 and l>=2 then
local p,b4={},false
local i=l*0.25
while i<l do
local b=i/l
local bm=(1-b*b)^0.5*f
local b2,aV,cS,cT=h+i,m-fL+l*bm,h+fG*b,m-dY+fG*bm
if b4 then b2,aV,cS,cT=cS,cT,b2,aV end
b4=not b4
p[#p+1]=b2;p[#p+1]=aV;p[#p+1]=cS;p[#p+1]=cT
i=i+(pw or 2)+aq.lod
end
if#p>=4 then ae(p)end
end
g={h-fG,m-dY}vM(h,m-fL,l,math.pi,0,k)g[#g+1]=h+fG;g[#g+1]=m-dY
ae(g);dU(g)end
aq.round=Fc
local function pz(aC,y,l,DW)local h,m=_(aC,y,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*kG/eX*math.sin(i)end
ae(g);if DW then dU(g)end
end
aq.disc=pz
local function bf(aC,y,n,mv)local h,m=_(aC,y,0)if mv then
local g,r={},n*0.36
for p=0,3 do
local bm=m-n+n*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bm;g[#g+1]=h-i;g[#g+1]=bm+n*0.2;g[#g+1]=h+i;g[#g+1]=bm+n*0.2
g[#g+1]=h+1;g[#g+1]=bm+n*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bm+n*0.13
end
g[#g+1]=h;g[#g+1]=m-2;g[#g+1]=h;g[#g+1]=m
ae(g);dU({h,m-n,h-r,m-2,h+r,m-2})
else
local l=n*0.36
local bo=m-n*0.62
local g,A={h,m,h,bo+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+ba(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bo+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bm=bo+l*0.75-p
local is=N(0,l*l-(bm-bo)*(bm-bo))^0.5
local i,e=h+is*0.1,h+is*0.9
if ba(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bm;g[#g+1]=e;g[#g+1]=bm
p=p+2+aq.lod
end
ae(g);dU(A);dU({h-1,m,h+1,m,h+1,bo,h-1,bo})end
end
aq.tree=bf
function aq.flag(aC,y,H,c)
local h,m=_(aC,y,H)ae({h,m,h,m-c,h+8,m-c+1,h+8,m-c+5,h,m-c+5,h,m-c+2,h+8,m-c+3})end
function aq.cross(aC,y,H,n)local h,m=_(aC,y,H)ae({h,m,h,m-n,h,m-n*0.65,h-n*0.3,m-n*0.65,h+n*0.3,m-n*0.65})end
function aq.redcross(aC,y,H,n)local h,m=_(aC,y,H)local i=n/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=m+p;g[#g+1]=h+i-2;g[#g+1]=m+p end
ae(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=m-i+2;g[#g+1]=h+p;g[#g+1]=m+i-2 end
ae(g)g={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}ae(g);dU(g)end
function aq.smoke(aC,y,H,n)
local h,m=_(aC,y,H)local g={}for p=0,3 do
local a9,bo,l=h+3+p*n*0.9,m-3-p*n*0.55,2+p*1.3
for i=0,5 do g[#g+1]=a9-l*math.cos(i*1.05);g[#g+1]=bo-l*math.sin(i*1.05)end
end
ae(g)end
function aq.car(aC,y,BH)local h,m=_(aC,y,0)local f=kG/eX*(BH and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=m+i*f-p;g[#g+1]=h+e;g[#g+1]=m+e*f-p end
ae(g)ae({h-3,m-3*f-4,h-2,m-2*f-6,h+2,m+2*f-6,h+3,m+3*f-4})dU({h-5,m-5*f-4,h+5,m+5*f-4,h+5,m+5*f,h-5,m-5*f})end
local GK,FH,Gh=string.byte,string.pack,table.unpack
local oV,ci={},{}function aq.pack(g)local k=#g
local x=oV[k]if not x then x='>'..string.rep('I2',k);oV[k]=x end
for f=1,k do
local y=math.floor(g[f]+0.5)+1024
ci[f]=y<0 and 0 or y>65535 and 65535 or y
end
return FH(x,Gh(ci,1,k))end
local FT,F8=string.unpack,table.pack
function aq.unpack(n)local k=#n//2
local x=oV[k]if not x then x='>'..string.rep('I2',k);oV[k]=x end
local g=F8(FT(x,n))g[k+1],g.n=nil,nil
for B=1,k do g[B]=g[B]-1024 end
return g,k
end
function aq.show(t,F)for f=1,#F do
local g,k=F[f],nil
if type(g)=='string'then g,k=aq.unpack(g)else k=#g end
if k>=4 then t:polyline(g)elseif k==2 then t:line(g[1],g[2],g[1],g[2])end
end
end
function aq.tidy(cX)cX=cX or 18
local kd=13
local fi,k=aq.out,0
for C,g in ipairs(fi)do
local dT=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
dT=dT+(i>e and i or e);if dT>=3 then break end
end
if dT>=3 then k=k+1;fi[k]=g end
end
for j=#fi,k+1,-1 do fi[j]=nil end
aq.out,f9,T,aB,bO={},{},{},{},nil
local kC={}local function cy(h,m,y)local I=(m//kd)*64+h//kd;local o=kC[I];if not o then o={};kC[I]=o end;o[#o+1]=y end
for f=1,k do local g=fi[f];cy(g[1],g[2],f);cy(g[#g-1],g[#g],-f)end
local function Gr(ex,e2,fx,f0,v)if v<=2 then return true end
local ts=0
local gQ=gQ
local dc,dj=(fx-ex)/v,(f0-e2)/v
local an,hQ=ex+0.5,e2-f2+0.5
for p=1,v-1 do
local h=(an+dc*p)//1|0
if gQ[((hQ+dj*p)//1|0)*iQ+h//gN]>>h%gN&1==0 then ts=ts+1;if ts>1 then return false end end
end
return true
end
local function Ea(h,m)local ar,cO=nil,cX+1
local a9,bo=h//kd,m//kd
for d9=0,2 do
for kE=bo-d9,bo+d9 do for kD=a9-d9,a9+d9 do
if d9==0 or kE==bo-d9 or kE==bo+d9 or kD==a9-d9 or kD==a9+d9 then
local o=kC[kE*64+kD]if o then
for B=#o,1,-1 do
local y=o[B]local f=y<0 and-y or y
if not fi[f]then o[B]=o[#o];o[#o]=nil
else
local g=fi[f]local ct,bA=g[1],g[2]if y<0 then ct,bA=g[#g-1],g[#g]end
local v=N(math.abs(ct-h),math.abs(bA-m))if v<cO and Gr(h,m,ct,bA,v)then ar,cO=y,v end
end
end
end
end
end end
if ar and cO<=d9*kd then break end
end
return ar
end
local co,lQ={},0
local bO
local ut=0
local function aa(h,m)if#bO>=112 then local i,e=bO[#bO-1],bO[#bO];bO={i,e};co[#co+1]=bO end
if bO[#bO-1]~=h or bO[#bO]~=m then bO[#bO+1]=h;bO[#bO+1]=m end
end
for n=1,k do
if fi[n]then
bO={};co[#co+1]=bO
local y=n
while y do
local f=y<0 and-y or y
local g=fi[f]fi[f]=false
if y>0 then
if#bO+#g<=112 then
local k,a_=#bO,1
if k>0 and bO[k-1]==g[1]and bO[k]==g[2]then a_=3 end
table.move(g,a_,#g,k+1,bO)else for B=1,#g,2 do aa(g[B],g[B+1])end end
else for B=#g-1,1,-2 do aa(g[B],g[B+1])end end
ut=ut+1;if ut%25==0 then c1.pause(8)end
y=Ea(bO[#bO-1],bO[#bO])end
while lQ<#co do
lQ=lQ+1
co[lQ]=aq.pack(co[lQ])end
end
end
aq.out=co
f9,gQ={},{}return co
end
end
do
local a=Sim
local aq,af,w,bV,a4=a.Iso,a.K,a.Town,a.W,a.hash
local ba,L,N=math.floor,math.min,math.max
local function aR(y)return ba(y+0.5)end
local V=a.clamp
local cY,ir,hR,f7,eM,bf,az,fc,_=aq.walls,aq.flat,aq.gable,aq.hip,aq.round,aq.tree,aq.line,aq.cover,aq.P
local em=6
local hi,iJ,rn,k8,nn,ro=40,30,240,130,526,165
local dd={cache=nil}a.TownArt=dd
local function ef(aC,y,r,v,c,l,rY,tB)hR(aC,y,aC+r,y+v,c,l,rY);cY(aC,y,aC+r,y+v,0,c,{nl=tB or 2,wh=4})end
local function ew(aX,bR,aI,aY,c,CX,tB,r)ir(aX,bR,aI,aY,c);cY(aX,bR,aI,aY,0,c,{nl=tB,fl=CX,w=r or 2})end
local function Cd(aX,aY,aI,fL,dY,k)local b={}for f=0,k-1 do
local aC=aX+(aI-aX)*(f+0.5)/k
local h,m=_(aC,aY,0)for p=0,2 do local i,e=m-fL,m-dY;if p%2==1 then i,e=e,i end;b[#b+1]=h-1+p;b[#b+1]=i;b[#b+1]=h-1+p;b[#b+1]=e end
if f<k-1 then local cS,cT=_(aX+(aI-aX)*(f+1.5)/k,aY,0);b[#b+1]=h+1;b[#b+1]=m-dY;b[#b+1]=cS-1;b[#b+1]=cT-dY;b[#b+1]=cS-1;b[#b+1]=cT-fL end
end
aq.path(b)end
local function oC(aX,bR,aI,aY,c,l,k)hR(aX,bR,aI,aY,c,l,'v',3)Cd(aX+0.02,aY,aI-0.02,1,c-1,k)cY(aX,bR,aI,aY,0,c,{})az({aX-0.04,aY+0.05,0,aI+0.04,aY+0.05,0,aI+0.04,bR,0})end
local function lm(aX,bR,aI,aY)local b={}
local function gg(i,e,o,v,k)for f=0,k do local p=f/k;local aC,y=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do b[#b+1]=aC;b[#b+1]=y;b[#b+1]=H end end end
gg(aX,aY,aI,aY,7);gg(aI,aY,aI,bR,7)az(b)end
local function mi(aX,bR,aI,aY,k)local b={}for f=0,k do local aC=aX+(aI-aX)*f/k;local i,e=bR,aY;if f%2==1 then i,e=e,i end;for C,r in ipairs({aC,i,0,aC,e,0})do b[#b+1]=r end end
az(b)end
local function lI(y)local b={}for f=0,10 do local aC=f/10;for C,r in ipairs({aC,y-0.03,0,aC,y+0.07,0,aC,y+0.04,0,L(1,aC+0.1),y+0.04,0,L(1,aC+0.1),y,0,aC,y,0,aC,y-0.03,0})do b[#b+1]=r end end
az(b)end
local function lU(aX,aI,y,c,fZ)ir(aX,y-0.05,aI,y+0.05,c,0);cY(aX,y-0.05,aI,y+0.05,1,c,{nl=fZ,wh=3,dark=2})end
local function rX(aX,aI,y,H)local b={}for f=0,6 do local aC=aX+(aI-aX)*f/6;for C,r in ipairs(f%2==0 and{aC,y,H,aC,y+0.1,H-4}or{aC,y+0.1,H-4,aC,y,H})do b[#b+1]=r end end
for C,r in ipairs({aI,y+0.1,H-4,aX,y+0.1,H-4,aX,y,H,aI,y,H})do b[#b+1]=r end
az(b);fc({aX,y,H,aI,y,H,aI,y+0.1,H-4,aX,y+0.1,H-4})
end
local function nL(aC,y,c)local h,m=_(aC,y,0)local b={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-c;if p%2==1 then i,e=e,i end;b[#b+1]=h+p;b[#b+1]=i;b[#b+1]=h+p;b[#b+1]=e end
aq.path(b)end
local function gR()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do aq.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};aq.path({o[1],o[2]-p,v[1],v[2]-p})end
end
local aG={}aG[1]=function(n)bf(0.86,0.86,13);bf(0.62,0.92,12)aq.flag(0.5,0.4,24,14);f7(0.14,0.2,0.86,0.58,17,8);nL(0.5,0.58,7);cY(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
aG[2]=function()aq.flag(0.42,0.42,40,10);eM(0.42,0.42,9,9,20,29,'dome')
oC(0.3,0.5,0.56,0.8,15,7,4)ew(0.1,0.16,0.88,0.6,18,2,8);bf(0.85,0.85,13);bf(0.1,0.9,12);return 46
end
aG[3]=function()aq.redcross(0.42,0.34,46,13)ew(0.52,0.54,0.88,0.84,13,1,3);ew(0.14,0.16,0.74,0.54,36,4,6);aq.car(0.3,0.8,true);bf(0.12,0.78,11);return 56
end
aG[22]=function()aq.redcross(0.4,0.4,30,11);ew(0.16,0.2,0.7,0.62,21,2,5);bf(0.84,0.7,15);bf(0.8,0.88,12);bf(0.4,0.86,10);return 40 end
aG[23]=function()ef(0.12,0.18,0.6,0.36,15,10,'u',5);bf(0.84,0.36,15);bf(0.86,0.66,14);az({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lm(0.08,0.1,0.94,0.92);return 34 end
aG[4]=function()aq.car(0.5,0.88,true);aq.flag(0.36,0.36,24,13)ir(0.16,0.18,0.76,0.66,22);nL(0.46,0.66,8)cY(0.16,0.18,0.76,0.66,18,22,{dark=1});cY(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
aG[5]=function()ir(0.14,0.56,0.86,0.8,11,0);lU(0.2,0.5,0.7,7,5);lU(0.55,0.85,0.7,7,5)
az({0.16,0.8,0,0.16,0.8,11});az({0.5,0.8,0,0.5,0.8,11});az({0.84,0.8,0,0.84,0.8,11})ew(0.14,0.16,0.6,0.4,14,1,5,3);bf(0.8,0.28,14);return 24
end
aG[6]=function()lU(0.02,0.3,0.84,9,4);lU(0.34,0.62,0.84,9,4);lU(0.66,0.9,0.84,10,2);lI(0.84)
local h,m=_(0.5,0.56,33)f7(0.4,0.36,0.6,0.56,40,12);aq.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});cY(0.4,0.36,0.6,0.56,14,40,{})f7(0.08,0.28,0.92,0.58,14,8);cY(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
aG[7]=function()lU(0.3,0.62,0.8,8,0);lU(0.64,0.86,0.8,12,1);lI(0.8);ef(0.12,0.14,0.34,0.46,13,8,'v',1);ef(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
aG[8]=function()for f=2,0,-1 do ew(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
az({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});az({0.55,0.6,34,0.55,0.6,18})
ef(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
aG[9]=function(n)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bf(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if n%2==0 then
local h,m=_(0.5,0.5,34);aq.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});eM(0.5,0.5,3,3,8,34)
else eM(0.5,0.5,4,1,8,44)end
ew(0.4,0.4,0.6,0.6,8,1,0);aq.disc(0.5,0.5,17);aq.disc(0.5,0.5,24)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bf(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
aG[10]=function()
local h,m=_(0.44,0.68,13);aq.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})f7(0.16,0.22,0.74,0.66,20,9);cY(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bf(0.86,0.56,14);bf(0.6,0.88,11);return 36
end
aG[20]=function(n,cU)local c=cU>=1950 and 52 or 34;ew(0.24,0.22,0.68,0.64,c,ba(c/7),5);ew(0.16,0.2,0.86,0.8,8,1,7);return c+6 end
aG[11]=function()f7(0.66,0.24,0.84,0.42,42,9);cY(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})ir(0.12,0.26,0.64,0.68,17);for f=0,2 do local aX,aI=0.16+f*0.16,0.27+f*0.16;az({aX,0.68,0,aX,0.68,11,aI,0.68,11,aI,0.68,0,aX,0.68,4,aI,0.68,4,aI,0.68,8,aX,0.68,8})end
cY(0.12,0.26,0.64,0.68,0,17,{});aq.car(0.46,0.88,true);return 54
end
aG[12]=function()oC(0.2,0.14,0.8,0.7,19,12,6);bf(0.12,0.88,11);bf(0.9,0.82,12);return 38 end
aG[13]=function(n,C,C,cn)if not cn then aq.smoke(0.2,0.2,60,8);aq.smoke(0.4,0.2,50,7)end
eM(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aX,aI=0.08+f*0.17,0.25+f*0.17
az({aX,0.84,14,aX,0.84,23,aI,0.84,14,aI,0.38,14,aX,0.38,23,aX,0.84,23})local i,e={_(aX,0.84,23)},{_(aX,0.38,23)};local o,v={_(aI,0.38,14)},{_(aI,0.84,14)}aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fc({aX,0.84,14,aX,0.84,23,aX,0.38,23,aI,0.38,14,aI,0.84,14})
end
cY(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eM(0.2,0.2,4,3,0,60);eM(0.4,0.2,4,3,0,50);lm(0.04,0.04,0.96,0.95);return 62
end
aG[14]=function()local h,m=_(0.56,0.7,0)aq.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
aq.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})aq.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});aq.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
az({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do az({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
ef(0.14,0.1,0.42,0.34,10,10,'v',0);eM(0.78,0.26,3,3,0,22);return 30
end
aG[15]=function(C,C,C,cn)if not cn then aq.smoke(0.74,0.6,38,9)end
eM(0.74,0.64,14,9,0,36);eM(0.3,0.72,14,9,0,34)ew(0.16,0.14,0.7,0.4,20,2,6);eM(0.84,0.2,3,2,0,54);return 56
end
aG[16]=function()eM(0.48,0.48,11,13,26,40,'cone')az({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});eM(0.48,0.48,3,3,0,26)
ef(0.1,0.16,0.26,0.24,8,6,'u',1);bf(0.84,0.82,12);bf(0.14,0.82,13);return 68
end
aG[17]=function()for C,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=_(o[1],o[2],5);aq.path({h-13,m,h+13,m,h,m-8,h,m+8});eM(o[1],o[2],15,15,0,5)end;ef(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
aG[18]=function(n)for C,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=_(o[1],o[2],0);local l=o[3]local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}aq.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;aq.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
aq.mark(b)end
return 18
end
aG[19]=function(n)local c=n%3==0 and 24 or 15
rX(0.18,0.68,0.64,11)if c>20 then ir(0.16,0.22,0.7,0.64,c)else f7(0.16,0.22,0.7,0.64,c,8)end
if c>20 then cY(0.16,0.22,0.7,0.64,12,c,{nl=5,wh=5})end
cY(0.16,0.22,0.7,0.64,0,L(c,12),{nl=3,w=5,wh=4});if c<=20 then cY(0.16,0.22,0.7,0.64,12,c,{})end
bf(0.86,0.5,12);bf(0.5,0.9,10);return c+10
end
aG[21]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do hR(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);az({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});az({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});ew(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
aG.hall=function(n)aq.flag(0.46,0.5,70,12);f7(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);aq.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})cY(0.37,0.42,0.57,0.62,10,46,{});f7(0.1,0.2,0.88,0.6,20,9)cY(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bf(0.14,0.86,11);bf(0.86,0.84,12);return 82
end
aG.flat=function(n)ew(0.18,0.22,0.82,0.54,60,9,7);bf(0.3,0.8,12);bf(0.7,0.82,13);aq.car(0.5,0.94,n%2==0);return 62 end
aG.bc=function(n)ew(0.3,0.24,0.66,0.58,76,12,6,3);ew(0.16,0.18,0.86,0.76,9,1,8);az({0.48,0.4,76,0.48,0.4,92});aq.car(0.5,0.94,n%2==0);return 92 end
aG.sq=function()for f=0,3 do local i=0.8+f*1.57;bf(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;aq.disc(0.5,0.5,9);aq.disc(0.5,0.5,19);return 24 end
aG.bank=function()oC(0.22,0.2,0.78,0.72,22,10,5);aq.car(0.5,0.92,true);return 40 end
aG.club=function(n)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
ew(0.14,0.2,0.74,0.64,18,1,0);nL(0.42,0.64,9);bf(0.88,0.7,13);return 34
end
aG.church=function(n)bf(0.86,0.86,14);bf(0.9,0.5,13)if n%2==0 then aq.cross(0.3,0.66,56,11);eM(0.3,0.66,8,8,34,46,'dome')else aq.cross(0.3,0.66,66,10);f7(0.2,0.56,0.4,0.76,38,28,2)end
cY(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});hR(0.34,0.2,0.7,0.72,17,14,'v',3);cY(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
aG.park=function(n)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bf(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);aq.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});aq.path({h-10,m+2,h-4,m+3})aq.disc(0.52,0.56,15,true);aq.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bf(o[1],o[2],o[3])end
return 26
end
local function kb(n,F1)local R={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(R)do if not(F1 and(f+n)%2==0 or aq.lod>0 and f%3==2)then bf(o[1],o[2],15+(n*7+f*5)%7,(n+f*3)%5<3)end end
return 26
end
local function eN(n)local c=n%3
if c==0 then mi(0.1,0.1,0.9,0.9,9)elseif c==1 then local b={};for f=0,9 do local y=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,y,0,e,y,0})do b[#b+1]=r end end;az(b)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eM(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function m_(n)local function q8(aX,bR,aI,aY,k,pw)local b,A={aX,bR,0},{}for f=0,k do local p=f/k;local H=f%2==0 and 15-(n+f)%3*3 or 5+(n+f)%4*2;for C,r in ipairs({aX+(aI-aX)*p,bR+(aY-bR)*p,H})do b[#b+1]=r end end
for C,r in ipairs({aI,aY,0,aX,bR,0})do b[#b+1]=r end
az(b)if pw then local i,e,o,v={_(aX,bR,0)},{_(aI,aY,0)},{_(aI,aY,8)},{_(aX,bR,8)};aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fc(b)end
for f=0,3 do local h,m=_(0.2+f*0.2,0.84+(f%2)*0.06,0);aq.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
q8(0.2,0.66,0.72,0.66,4);q8(0.72,0.66,0.72,0.2,3,true)az({0.3,0.3,0,0.6,0.5,16});q8(0.2,0.2,0.2,0.62,3);q8(0.2,0.2,0.72,0.2,4)return 24
end
local function z6(n)for f=0,3 do local h,m=_(0.25+(f*37+n*13)%50/100,0.25+(f*23+n*29)%55/100,0);aq.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
local function k1(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.7-f*0.22+(n+f)%3*0.1,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
local function f_()az({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});az({0.3,0.3,55,0.3,0.3,34})
cY(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do az({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
az({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});az({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);aq.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
local function GG()aq.smoke(0.8,0.3,40,7);eM(0.8,0.3,3,2,0,40);hR(0.1,0.16,0.4,0.84,13,9,'v');cY(0.1,0.16,0.4,0.84,0,13,{nl=2});hR(0.42,0.4,0.72,0.84,13,9,'v');cY(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function xg(aC,y,l)
local h,m=_(aC,y,0)local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}aq.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;aq.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
aq.mark(b)end
local b6={hut=function(n,C,C,C,y)
if y==2 then bf(0.84,0.72,15,true);ef(0.16,0.2,0.44,0.4,11,10,'v',2);mi(0.14,0.72,0.56,0.9,6);mi(0.66,0.14,0.92,0.5,4);return 28
elseif y==3 then ef(0.4,0.3,0.46,0.36,11,10,'u',2);ef(0.12,0.62,0.22,0.22,7,6,'v',0);bf(0.84,0.84,12);lm(0.08,0.08,0.94,0.94);return 26
elseif y==4 then bf(0.2,0.3,16);bf(0.8,0.8,13,true);ef(0.4,0.36,0.3,0.3,8,8,n%2==0 and'u'or'v',1);return 24
elseif y==5 then bf(0.84,0.3,14);ef(0.2,0.2,0.46,0.4,12,10,'v',2);ir(0.2,0.6,0.66,0.8,7);for f=0,3 do az({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;az({0.66,0.6,0,0.66,0.6,7});return 28 end
bf(0.18,0.8,13);ef(0.28,0.24,0.5,0.4,12,11,n%2==0 and'u'or'v',3);lm(0.1,0.12,0.92,0.92);return 28
end,house=function(n,C,C,C,y)if y==2 then
eM(0.3,0.34,2,2,0,30);f7(0.16,0.2,0.7,0.66,15,9);cY(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bf(0.86,0.84,13);lm(0.08,0.08,0.94,0.94);return 30
elseif y==3 then
ef(0.2,0.22,0.46,0.44,12,18,'v',2);az({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bf(0.84,0.3,14);mi(0.6,0.72,0.92,0.92,4);return 34
elseif y==4 then ef(0.52,0.5,0.34,0.32,9,9,'u',2);ef(0.14,0.16,0.34,0.34,10,9,'v',1);bf(0.8,0.26,14);bf(0.24,0.78,12);return 28 end
bf(0.84,0.72,15);ef(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);mi(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(n,C,C,C,y)if y==2 then
hR(0.08,0.3,0.92,0.6,9,7,'u',6);cY(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});az({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif y==3 then ew(0.16,0.24,0.8,0.6,20,2,5);cY(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bf(0.3,0.84,12);bf(0.7,0.86,11);return 26
elseif y==4 then
hR(0.2,0.22,0.74,0.62,20,10,'v');cY(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})az({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bf(0.88,0.8,11);return 32 end
for f=2,0,-1 do ef(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bf(0.36,0.84,10);bf(0.74,0.86,11);return 30
end,tenement=function(n,C,C,C,y)if y==2 then ew(0.14,0.2,0.84,0.5,34,4,8);cY(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eM(0.3,0.3,2,2,34,42);eM(0.7,0.3,2,2,34,42);bf(0.5,0.8,13);return 44
elseif y==3 then
ew(0.12,0.14,0.4,0.86,30,4,3);ew(0.4,0.14,0.88,0.4,30,4,6);bf(0.66,0.66,14);bf(0.8,0.84,11);return 34
elseif y==4 then
hR(0.16,0.22,0.82,0.52,30,9,'u',5);cY(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bf(0.3,0.8,12);return 42 end
ew(0.14,0.2,0.84,0.5,32,4,8);bf(0.3,0.76,13);bf(0.62,0.8,14);return 36
end,block=function(n,C,C,C,y)if y==2 then ew(0.3,0.3,0.7,0.66,78,12,4);bf(0.84,0.8,12);bf(0.16,0.86,13);aq.car(0.5,0.95,n%2==0);return 80
elseif y==3 then ew(0.06,0.3,0.94,0.54,40,6,11);bf(0.3,0.8,12);bf(0.7,0.84,13);aq.car(0.5,0.95,true);return 42 end
ew(0.2,0.24,0.8,0.56,54,8,7);bf(0.84,0.8,12);bf(0.5,0.86,13);aq.car(0.5,0.95,n%2==0);return 56
end,farm=function(n)bf(0.86,0.2,13);mi(0.5,0.5,0.92,0.92,7);ef(0.1,0.56,0.3,0.3,8,8,'u',1);ef(0.14,0.14,0.4,0.3,11,9,'v',2);lm(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.86-f*0.04,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=_(0.7,0.66,0);aq.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})az({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});az({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
ef(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(n)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
aq.smoke(0.2,0.2,30,6);eM(0.2,0.2,3,2,0,30);hR(0.1,0.28,0.76,0.52,12,9,'u',4);cY(0.1,0.28,0.76,0.52,0,12,{nl=0});bf(0.2,0.86,13,true);return 34
end,mine=function(n)xg(0.68,0.72,17);xg(0.3,0.8,12)az({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})az({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})ef(0.62,0.14,0.28,0.3,14,8,'v',1);ef(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=GG,factory=function(n,m,o,cn)return aG[13](n,m,o,cn)end,plant=function(n,m,o,cn)return aG[15](n,m,o,cn)end,market=function()return aG[21]()end,shop=function(n)return aG[19](n)end,store=function(n,m)return aG[20](n,m)end,
tavern=function(n)rX(0.2,0.62,0.62,10);f7(0.16,0.2,0.7,0.6,14,9);cY(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);aq.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bf(0.86,0.36,13);return 26 end,cafe=function(n)rX(0.18,0.7,0.66,10);ir(0.16,0.22,0.72,0.64,14);cY(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do aq.disc(0.3+f*0.2,0.86,4)end;bf(0.88,0.5,12);return 24 end,
restaurant=function(n)return aG.club(n)end,inn=function(n)ef(0.56,0.5,0.32,0.34,11,9,'u',2);f7(0.12,0.16,0.6,0.46,22,9);cY(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lm(0.08,0.08,0.94,0.94);return 34 end,bank=function()return aG.bank()end,
bath=function(n)aq.smoke(0.72,0.3,30,7);eM(0.72,0.3,3,2,0,30);ef(0.14,0.24,0.5,0.42,11,9,'u',2);eM(0.8,0.74,7,7,0,8);bf(0.2,0.86,12);return 34 end,church=function(n)return aG.church(n)end,club=function(n)aq.flag(0.4,0.4,22,12);f7(0.14,0.2,0.78,0.62,16,9);nL(0.46,0.62,8);cY(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bf(0.88,0.8,13);return 34 end,
cinema=function(n)return aG.club(n)end,theatre=function()return aG[12]()end,library=function()oC(0.3,0.5,0.62,0.74,13,6,3);ew(0.16,0.18,0.8,0.52,18,2,6);bf(0.86,0.84,13);bf(0.14,0.86,12);return 30 end,stadium=function()aq.disc(0.5,0.5,34);aq.disc(0.5,0.5,26);aq.disc(0.5,0.5,16)
az({0.5,0.26,0,0.5,0.74,0});aq.flag(0.14,0.14,0,16);aq.flag(0.86,0.14,0,16);return 18
end,park=function(n)return aG.park(n)end,school=function(n)return aG[1](n)end,college=function(n)aq.smoke(0.8,0.26,34,6);eM(0.8,0.26,3,2,0,34);ir(0.12,0.2,0.7,0.6,24);nL(0.42,0.6,8);cY(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bf(0.84,0.8,13);return 40 end,
university=function()return aG[2]()end,clinic=function()return aG[22]()end,hospital=function()return aG[3]()end,pharmacy=function(n)aq.redcross(0.44,0.42,22,8);f7(0.2,0.24,0.68,0.6,14,8);cY(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bf(0.86,0.6,13);bf(0.3,0.88,11);return 32 end,
townhall=function(n)return aG.hall(n)end,post=function()return aG[10]()end,police=function()return aG[4]()end,fire=function()return aG[11]()end,court=function()aq.flag(0.5,0.44,30,12);oC(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(n)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});ew(0.16,0.2,0.74,0.64,24,3,6);bf(0.88,0.76,12);return 36 end,
station=function()return aG[6]()end,depot=function()return aG[5]()end,port=function(n)for f=0,3 do local h,m=_(0.2+f*0.2,0.92,0);aq.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=_(0.6,0.78,0);aq.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});aq.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});aq.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
az({0.06,0.66,0,0.94,0.66,0});for f=0,5 do az({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
ef(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function CI(b,v,n)local o=bV.raw(b.cells[v])if o=='f'or o=='H'then if n%3>0 then return kb(n,n%2==0)end
elseif o=='a'then if n%3==0 then return eN(n)end
elseif n%5==0 then return kb(n,true)end
return z6(n)end
local function CB(b,v,k)local n=a4(a.st.seed,b.id*43+k,841)%1000
local f,g=w.at(b,k)if not f then return CI(b,v,n)end
local dI=w.stageOf(g)
if dI==1 then return f_()end
if w.condOf(g)==0 then return m_(n)end
if dI==2 then gR()end
local x=b6[f.id]return x and x(n,a.year(),1,dI==2,f.v)or 20
end
local function EB(b,v,j,B,ni,re)local n=a4(a.st.seed,b.id*53+v*400+(j+9)*20+B+9,843)%1000
if ni and B-j>=7 then return k1(n)end
if re and n%4==0 and aq.lod==0 then return kb(n,true)end
if n%3==0 then z6(n)end
end
local function lc(b,v)aq.begin(0,k8,479,nn,hi,iJ,rn,ro)local fW={}local dq=b.cells[v]local ni,re=false,false
for p=1,6 do
local bT=bV.side(dq,p)if bT and(bV.land(bT)=='w'or bV.river(dq,bT))then ni=true end
if bT and bV.land(bT)=='f'then re=true end
end
for K=18,-8,-1 do
for j=N(-5,K-11),L(11,K+5)do
local B=K-j
local h,m=rn+(j-B)*hi,ro+(j+B+1)*iJ
if h>-hi and h<480+hi and m>k8-iJ and m<nn+iJ+30 then
aq.at(j,B)if j>=0 and j<em and B>=0 and B<em then
local k=(v-1)*em*em+B*em+j+1
fW[B*em+j+1]=CB(b,v,k)or 10
az({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(aq.lod>1 and(j+B)%2==0)then EB(b,v,j,B,ni,re)end
end
end
end
aq.at(0,0)
for f=0,3 do aq.car(0.6+(b.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do az({i,6,0,i,11,0});az({i,0,0,i,-6,0});az({6,i,0,11,i,0});az({0,i,0,-6,i,0})end
return aq.tidy(),fW
end
local function oy(b,v)local K=0
for k=(v-1)*36+1,v*36 do local g=b.plots[k];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return b.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function dd.stale(b,v)return not(dd.cache and dd.cache.key==oy(b,v))end
local function wP(b,v)return'art'..b.id..'_'..v..'.txt'end
local function co(b,v,o)if not(ctx and ctx.storage)then return end
local cp={o.key,table.concat(o.tall,',')}for f=1,#o.out do cp[#cp+1]=table.concat((aq.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(wP(b,v),table.concat(cp,'\n'))end)end
local function p1(b,v,I)if not(ctx and ctx.storage)then return end
local ac,n=pcall(function()return ctx.storage:read(wP(b,v))end)if not ac or type(n)~='string'or n:sub(1,#I+1)~=I..'\n'then return end
local o,k={key=I,out={},tall={}},0
for aK in n:gmatch('[^\n]+',#I+2)do
k=k+1
local g=k==1 and o.tall or{}local f=0
for y in aK:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(y))end
if k>1 then o.out[k-1]=aq.pack(g)end
end
if#o.out>0 then return o end
end
function dd.ready(b,v)local o=dd.cache
local I=oy(b,v)if o and o.key==I then return o end
dd.cache=nil
o=p1(b,v,I)if not o then
local F,fW
for DK=0,3 do aq.lod=DK;F,fW=lc(b,v);if#F<=800 then break end end
aq.lod=0
aq.out={}for k=1,36 do fW[k]=(fW[k]or 10)//1 end
o={key=I,out=F,tall=fW}co(b,v,o)end
dd.cache=o
return o
end
function dd.forget()dd.cache=nil end
function dd.draw(t,b,v)local o=dd.ready(b,v)aq.show(t,o.out)return o
end
function dd.spot(k)local j,B=(k-1)%em,(k-1)//em;return rn+(j-B)*hi,ro+(j+B+1)*iJ end
function dd.touch(h,m)local fW=dd.cache and dd.cache.tall or{}for K=2*em-2,0,-1 do
for j=N(0,K-em+1),L(em-1,K)do
local k=(K-j)*em+j+1
local a9,bo=dd.spot(k)local ce=math.abs(h-a9)if ce<=hi and m<=bo+iJ*(1-ce/hi)and m>=bo-N((fW[k]or 0)*(ce<hi*0.62 and 1 or 0),iJ*(1-ce/hi))then return k end
end
end
end
function dd.pick(t,k)local h,m=dd.spot(k)local c=dd.cache and dd.cache.tall[k]or 20
t:polyline({h-hi+3,m,h,m-iJ+3,h+hi-3,m})for p=0,3 do t:polyline({h-hi+1+p,m,h,m+iJ-1-p,h+hi-1-p,m})end
local bA=N(k8+24,m-c-4)local g,b4={},false
for f=0,16 do
local r=f<=7 and f or ba((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if b4 then i,e=e,i end;b4=not b4
g[#g+1]=i;g[#g+1]=bA-f;g[#g+1]=e;g[#g+1]=bA-f
end
t:rect(h-9,bA-18,19,13,{fill=true,color=0});t:polyline(g);t:rect(h-2,bA-12,5,5,{fill=true,color=0})
end
function dd.label(t,k,n,aP)local h,m=dd.spot(k)local r=a.U.width(n,16)+(aP and 14 or 10)local hX,g1=V(h-r//2,2,478-r),m+iJ-15
if g1+20>nn then g1=nn-20 end
t:rect(hX,g1,r,19,{fill=true,color=0});t:rect(hX,g1,r,19)if aP then t:rect(hX,g1,4,19,{fill=true})end
t:text(hX+(aP and 9 or 5),g1,n,{font=a.U.font(16)})end
end
do
local a=Sim
local bV,w,a4=a.W,a.Town,a.hash
local Q={big=false}a.Map=Q
local ba,N,L,vA=math.floor,math.max,math.min,math.abs
local function aR(y)return ba(y+0.5)end
local V=a.clamp
local kn,jF,AT=82,575,319
local kj,kk={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local Z,fh,b9={},0,0
local nm,me={fill=true},{fill=true,color=0}local c1={}local function qA(h,m,r,c,m8,t)local av,r4=N(kn,m),L(jF+1,m+c)if av>=r4 then return end
if t then t:rect(h,av,r,r4-av,m8==0 and me or nm)else Z[#Z+1]={h,av,r,r4-av,m8}end
end
function c1.cut(h,m,r,c)qA(h,m,r,c,0)end
function c1.ink(h,m,r,c)qA(h,m,r,c,1)end
function c1.box(h,m,r,c)qA(h,m,r,c,3)end
local function aS(h,m,n,dP)Z[#Z+1]={h,m,n,dP,2}end
local function e7(j,n,k)return a4(b9,j,n)%k+1 end
local function J(j)local o=bV.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bV.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aB(j)local o=bV.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function c8(j)local C,m=bV.xy(j);return m<bV.h//3 and 1 or 2 end
local function Dm()return false end
local cK,pC=bV.side,bV.ekey
local AR,oX=560,56
local fb=AR
local function q1(t,ao)local C,dm=t:polyline(ao)if dm=='limit_exceeded'then error(dm,0)end
end
local function m7(ao,t)if#ao<4 then return end
if t then return q1(t,ao)end
fh=fh+1
Z[#Z+1]=a.Iso.pack(ao)end
local function dE(h,m,r,c)fh=fh+1;c1.ink(h,m,r,c)end
local function wg(b2,aV,cS,cT)if b2>=0 and cS>=0 and b2<=479 and cS<=479 and aV>=kn and cT>=kn and aV<=jF and cT<=jF then
return ba(b2+0.5),ba(aV+0.5),ba(cS+0.5),ba(cT+0.5)
end
local lP,oA,ce,ck=0,1,cS-b2,cT-aV
for n=1,4 do
local g=n==1 and-ce or n==2 and ce or n==3 and-ck or ck
local p=n==1 and b2 or n==2 and 479-b2 or n==3 and aV-kn or jF-aV
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>oA then return nil elseif l>lP then lP=l end
else if l<lP then return nil elseif l<oA then oA=l end end
end
end
return aR(b2+lP*ce),aR(aV+lP*ck),aR(b2+oA*ce),aR(aV+oA*ck)end
local function bU(ao,t)for j=2,#ao,2 do
if ao[j]<kn or ao[j]>jF or ao[j-1]<0 or ao[j-1]>479 then
local dh={}for B=1,#ao-3,2 do
local h,m,aC,y=wg(ao[B],ao[B+1],ao[B+2],ao[B+3])
if h then
if#dh==0 or h~=dh[#dh-1]or m~=dh[#dh]then
m7(dh,t)dh={h,m}end
dh[#dh+1],dh[#dh+2]=aC,y
end
end
m7(dh,t)return
end
end
m7(ao,t)end
local function kN()return{id={},pos={},head={},dest={},prev={}}end
local function gU(c4,i,e)
local f=#c4.dest+1
c4.dest[f],c4.prev[f],c4.head[i]=e,c4.head[i],f
end
local function z2(c4,h,m)local I=h*1024+m
local y=c4.id[I]if not y then y=#c4.pos+1;c4.id[I],c4.pos[y],c4.head[y]=y,I,0 end
return y
end
local function ha(c4,b2,aV,cS,cT)
b2,aV,cS,cT=wg(b2,aV,cS,cT)if not b2 or(b2==cS and aV==cT)then return end
local i,e=z2(c4,b2,aV),z2(c4,cS,cT)local f=c4.head[i]while f~=0 do
if c4.dest[f]==e then return end
f=c4.prev[f]end
gU(c4,i,e);gU(c4,e,i)end
local function yq(c4,ao)for f=1,#ao-3,2 do ha(c4,ao[f],ao[f+1],ao[f+2],ao[f+3])end end
local function ky(c4)local F,es,jQ,d8={},c4.head,c4.dest,c4.prev
local function cy(y)if#F>=oX*2 then
local h,m=F[#F-1],F[#F]m7(F);F={h,m}end
local Ak=c4.pos[y]F[#F+1]=Ak//1024;F[#F+1]=Ak%1024
end
local function dX(y)
local f=es[y]if f==0 then return end
local r=jQ[f]es[y]=d8[f]local av=es[r]f=av
while jQ[f]~=y do f=d8[f]end
jQ[f],es[r]=jQ[av],d8[av]return r
end
local function oL(n)local q={n}F={};cy(n)while#q>0 do
local y=q[#q]local r=dX(y)
if r then q[#q+1]=r;cy(r)else
local f=#q-1
while f>0 and es[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cy(q[B])end
else m7(F);F={};cy(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
m7(F);F={}end
for y=1,#c4.pos do if es[y]~=0 and d8[es[y]]==0 then oL(y)end end
for y=1,#c4.pos do while es[y]~=0 do oL(y)end end
end
local function og()return{id={},x={},y={},nb={},n=0}end
local function yK(l,h,m)h,m=aR(h),aR(m)local I=(h+2048)*8192+m+2048
local y=l.id[I]if not y then y=l.n+1;l.n=y;l.id[I]=y;l.x[y],l.y[y],l.nb[y]=h,m,{}end
return y
end
local function qy(l,b2,aV,cS,cT)local i,e=yK(l,b2,aV),yK(l,cS,cT)if i==e then return end
local fU=l.nb[i]for f=1,#fU do if fU[f]==e then return end end
fU[#fU+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function qF(l,cy,uB,gI)gI=gI or 3
for y=1,l.n do
local bT,h,m=l.nb[y],l.x[y],l.y[y]if#bT==2 then
local b0,cb=(h+l.x[bT[1]])/2,(m+l.y[bT[1]])/2
local a8,a5=(h+l.x[bT[2]])/2,(m+l.y[bT[2]])/2
local hX,g1=b0,cb
for f=1,gI do
local b=f/gI
local ct=(1-b)*(1-b)*b0+2*b*(1-b)*h+b*b*a8
local bA=(1-b)*(1-b)*cb+2*b*(1-b)*m+b*b*a5
if f<gI and uB>0 then
local c=(h*31+m*17+f*53)%7-3
ct,bA=ct+c*uB/3,bA+((c*5)%7-3)*uB/3
end
cy(hX,g1,ct,bA);hX,g1=ct,bA
end
else
for f=1,#bT do cy((h+l.x[bT[f]])/2,(m+l.y[bT[f]])/2,h,m)end
end
end
end
local function pf(b0,cb,a8,a5,DH)b0,cb,a8,a5=aR(b0),aR(cb),aR(a8),aR(a5)local ck=DH and 1 or 0
bU({b0,cb,a8,a5,a8+1,a5+ck,b0+1,cb+ck,b0,cb+1+ck,a8,a5+1+ck})end
local function CT(ao,h,m,c)local r=aR(c*0.42)
local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=i,e;k=k+2 end
g(h-r,m-3);g(h-aR(r*0.35),m-3-ba(c/3));g(h-aR(r*0.72),m-3-ba(c/3))g(h-aR(r*0.2),m-3-ba(c*0.66));g(h-aR(r*0.45),m-3-ba(c*0.66));g(h,m-3-c)local b4=false
for bm=2,c,2 do
local bF=bm<=c/3 and bm/(c/3)*0.45 or bm<=c*0.67 and 0.2+(bm-c/3)/(c/3)*0.52 or 0.35+(bm-c*0.67)/(c/3)*0.65
local i,e=h,h+aR(r*bF)if b4 then i,e=e,i end
b4=not b4
g(i,m-3-c+bm);g(e,m-3-c+bm)end
g(h,m-3);g(h,m)end
local function Eh(ao,h,m,n)local k=#ao
local function g(i,e)ao[k+1],ao[k+2]=h+aR(i*n),m+aR(e*n);k=k+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local k_
local function bf(h,m,c,Eg,Dq)if Eg then Eh(k_,h,m,c/15)else CT(k_,h,m,c)end
if not Dq then
bU(k_)for j=#k_,1,-1 do k_[j]=nil end
end
end
local function nd(R)
local s9=false
for f,b in ipairs(R)do
local k=R[f+1]s9=not s9 and k and not(b[4]and k[4])and vA(k[1]-b[1])<=24 and vA(k[2]-b[2])<=5
bf(b[1],b[2],b[3],b[4],s9)end
end
local function jV(j,h,m,l,lW,uE,dn)local function B(f,k)return e7(j,930+f+l,k)-1 end
local ao={h-lW,m+l}for f=3,1,-1 do ao[#ao+1]=h-aR(lW*f/4)+B(f,5)-2;ao[#ao+1]=m+aR(l*f/4)-B(f+4,4)end
ao[#ao+1]=h;ao[#ao+1]=m
local function gU(bm)return h+(bm-m)*uE/l end
for f=1,4 do
local bm=m+aR(l*f/4)-(f<4 and B(f+8,4)or 0)local oQ=aR(gU(bm))+(f<4 and B(f+12,4)-1 or 0)
if dn and oQ>dn(bm)then break end
ao[#ao+1]=oQ;ao[#ao+1]=bm
end
for f=#ao-3,9,-2 do
ao[#ao+1],ao[#ao+2]=ao[f],ao[f+1]end
local b4=false
local gF=h
for f=0,l-5,3 do
if f%9==6 then gF=gF-2 elseif f>0 then gF=gF+(f%2==0 and 1 or 2)end
gF=N(h-2,L(gF,gU(m+f)-1))
local dT=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dN,bB=gF,m+f
while bB-m-f<dT and bB<m+l and not(dn and dN+uE/l*2>dn(bB+2))do bB=bB+2;dN=dN+uE/l*1.7 end
local i,e,o,v=gF,m+f,dN,bB
if b4 then i,e,o,v=o,v,i,e end
b4=not b4
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aR(i),aR(e),aR(o),aR(v)
end
if#ao>oX*2 then for f=#ao,oX*2+1,-1 do ao[f]=nil end end
bU(ao)if l>26 then
local dc,dj=h-aR(lW*0.45),m+aR(l*0.55)bU({h-3,m+aR(l*0.2),h-5,m+aR(l*0.38),dc+3,dj-2,dc+2,dj+aR(l*0.2),dc-3,m+aR(l*0.9),dc+2,dj+aR(l*0.2),dc+5,m+aR(l*0.86),dc+3,dj-2})
end
end
local function ad(h,m,ao)local F={}for f=1,#ao,2 do F[f]=h+ao[f];F[f+1]=m+ao[f+1]end
bU(F)end
local function i6(h,m,r,c)local ao={}for f=0,8 do
local b=f/8
ao[#ao+1]=h-r+aR(2*r*b);ao[#ao+1]=m-aR(c*math.sin(3.14*b)*(1.12-0.24*b))
end
for f=7,3,-1 do
local b=f/8
local a9,bo=h-r+2*r*b,m-c*math.sin(3.14*b)*(1.12-0.24*b)local O=c*(0.25+0.09*(f%3)+0.05*f)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4],ao[k+5],ao[k+6]=aR(a9),aR(bo),aR(a9+3),aR(bo+O),aR(a9),aR(bo)
end
bU(ao)end
local dd={}function dd.house(h,m,r,c,l,fZ)fh=fh+1;c1.cut(h,m-c,r,c)local ao,b4={},false
for f=0,l do
local iv=aR(f*0.8)local i,e=h-2+iv,h+r+1-iv
if b4 then i,e=e,i end
b4=not b4
local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=i,m-c-f,e,m-c-f
end
bU(ao)local rg=m-ba(c*0.55)bU({h,m-c,h,m,h+r-1,m,h+r-1,m-c})for f=1,fZ or 1 do dE(h+aR(r*f/((fZ or 1)+1))-1,rg-1,2,3)end
end
local Bm=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function F7(t,v,h,m)local function g3(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,c=v[4]:byte(f,f+3)local O=h+g3(g)-v[1]local l=L(480,O+g3(r));O=N(0,O)if l>O then qA(O,m+g3(p)-v[2],l-O,g3(c),0,t)end
end
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for f=1,#b,2 do b[f],b[f+1]=V(g3(b[f])-v[1]+h,0,479),g3(b[f+1])-v[2]+m end
bU(b,t)end
end
local function nY(h,m)if m>=kn+5 and m<=jF-2 then
Z[#Z+1]=h*1024+m
fh=fh+1
end
end
local function Cw(t,iB)local h,m=iB//1024,iB%1024
local fp=h%4-2
q1(t,{h-5,m-3,h-2,m+2,h-2+fp,m-5,h,m+2,h+2+fp,m-4,h+2,m+2,h+5,m-3})end
local function Cy(j,h,m,ld)local Ae=J(j)local function l(f,k)return e7(j,900+f,k)-1 end
if Ae==0 then
local i,e=l(1,24)-12,l(2,16)-8
ad(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ad(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})
if e7(j,71,30)==1 then
ad(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ad(h,m-4,{-9,6,10,6,9,8,-8,8})end
return
elseif Ae then
for f=-2,2 do local O=24-math.abs(f)*5+l(f+5,6);ad(h+l(f+9,8)-4,m+f*8,{-O,0,O,0})end
if Dm(j)then ad(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local mX,iT=G(j),aB(j)local nF=c8(j)==1
if ld then
if mX==3 then jV(j,h-20,m-30,20,13,13);jV(j,h+21,m+4,19,13,13)elseif iT==1 then
nd({{h-27,m-8,14,not nF and l(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not nF and l(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})
elseif mX==2 then i6(h-18,m-12,13,9);i6(h+18,m+20,13,8)elseif iT==2 then ad(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ad(h,m,{10,22,26,13,30,16,14,25,10,22})elseif iT==3 then nd({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if mX==3 then
local x=l(3,3)if x==0 then
local g2,cF=h+18,m-8
jV(j,h-9,m-38,48,24,25,function(bm)return bm<cF and 999 or g2-(bm-cF)*15/30 end)jV(j,g2,cF,30,15,17)elseif x==1 then
local g2,cF=h-14,m-14
jV(j,g2,cF,36,20,20)jV(j,h+14,m-34,30,13,18)
bU({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})else
jV(j,h,m-40,34,18,20)jV(j,h-19,m-2,26,15,14);jV(j,h+18,m,25,14,15)end
if iT==1 then nd({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif iT==1 then
local R={}local cp=mX==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if mX==2 then i6(h-12,m-20,18,12);i6(h+17,m-16,15,10)end
for p,qH in ipairs(cp)do
for f=1,qH[2]do
local q3=h+(f-(qH[2]+1)/2)*qH[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
R[#R+1]={aR(q3),m+qH[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not nF and l(p*11+f,4)==0}end
end
nd(R)elseif mX==2 then
i6(h+4,m-12,22,13);i6(h-16,m+8,19,12)i6(h+18,m+12,18,11)
if iT==3 then nd({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif iT==2 then ad(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif iT==2 then
local function qp(jY,jZ,r,c,nK,b5)local ao,b4={},false
local function p(aC,y)return aR(h+jY+aC+y*0.45),aR(m+jZ+y-aC*0.22)end
local function g(aC,y)local i,e=p(aC,y);ao[#ao+1]=i;ao[#ao+1]=e end
g(0,0);g(r,0);g(r,c);g(0,c);g(0,0)for f=b5,(nK and r or c)-1,b5 do
local i,e=nK and f or 0,nK and 0 or f
local o,v=nK and f or r,nK and c or f
if b4 then i,e,o,v=o,v,i,e end
b4=not b4
g(i,e);g(o,v)
end
bU(ao)end
local x=l(4,2)==0
qp(-34,-12,26,17,x,4);qp(-4,-20,30,18,not x,3);qp(-24,10,22,17,not x,99);qp(3,3,25,18,x,5)if l(5,3)==0 then dd.house(h-18,m+20,10,6,5)else nd({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif iT==3 then
nY(h-24+l(0,7)-3,m-10+l(6,6)-3)nY(h+24+l(2,7)-3,m-6+l(8,6)-3)nY(h+15+l(4,7)-3,m+18+l(10,6)-3)nY(h+4+l(1,7)-3,m-20+l(7,6)-3)nY(h-10+l(3,7)-3,m+12+l(9,6)-3)if l(8,3)>0 then
bf(h-18,m+26,13,true)bf(h+3,m+2,14,true)end
elseif iT==4 then
for f=0,2 do
local ce,ck=h+({-8,8,-10})[f+1],m+({-16,2,20})[f+1]ad(ce,ck,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local ce,ck,n=h+({-18,12,-6,22})[f+1],m+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local ao={}for C,y in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do ao[#ao+1]=aR(y*n)end
ad(ce,ck,ao)end
end
end
local function xh(R,h,m,aL)local F={}if aL then
for f=1,#R do local i,e=R[f][1],R[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function BS(g,p)local ao={}for f=0,4 do
local b=f/4
ao[f+1]={(1-b)^2*g[1]+2*b*(1-b)*h+b*b*p[1],(1-b)^2*g[2]+2*b*(1-b)*m+b*b*p[2]}end
return ao
end
if#R==1 then return{{R[1],{h,m}}}end
F[1]=BS(R[1],R[2])local da=F[1][3]
for f=3,#R do F[f-1]={R[f],da}end
return F
end
local function lA(ao,D)local F={}for f=1,#ao do
local i,e=ao[N(1,f-1)],ao[L(#ao,f+1)]local oH,oI=e[1]-i[1],e[2]-i[2]local dT=N(0.1,(oH*oH+oI*oI)^0.5)F[#F+1]=ao[f][1]-oI/dT*D;F[#F+1]=ao[f][2]+oH/dT*D
end
return F
end
local function F9(ao)local F,bh={aR(ao[1]),aR(ao[2])},3
for f=1,#ao-3,2 do
local b0,cb,ce,ck=ao[f],ao[f+1],ao[f+2]-ao[f],ao[f+3]-ao[f+1]local dT=(ce*ce+ck*ck)^0.5
while bh<dT do
local i,e=b0+ce*bh/dT,cb+ck*bh/dT
local ek,cG=-ck*3/dT,ce*3/dT
local k=#F
F[k+1],F[k+2]=aR(i),aR(e)F[k+3],F[k+4]=aR(i+ek),aR(e+cG)F[k+5],F[k+6]=aR(i-ek),aR(e-cG)F[k+7],F[k+8]=aR(i),aR(e)if#F>(oX-4)*2 then bU(F);F={aR(i),aR(e)}end
bh=bh+6
end
bh=bh-dT
end
F[#F+1],F[#F+2]=aR(ao[#ao-1]),aR(ao[#ao])bU(F)end
local A0=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function Q.pic(t,ah,h,m)local v=A0:get(ah)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local m8=r:byte(1)local b={r:byte(m8<40 and 2 or 1,-1)}for p=1,#b,2 do
local i,e=b[p],b[p+1]b[p],b[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
if m8<40 then t:polygon(b,m8==33 and nm or me)else t:polyline(b)end
end
end
local function F6(b,j,nG)local bD,l=w.pop(b),e7(j,77,6)local yn=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'mine')>0
if not nG then return bD>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bD<200 then return'v'..(l%3+1)end
if bD<1200 then return yn and't3'or't'..(l%2+1)end
if b.id==1 then return'c4'end
return yn and l>2 and'c3'or'c'..(l%2+1)end
local function xP(h,m)Z[#Z+1]={h-14,V(m-27,kn,jF-29),29,30,4}fh=fh+5
end
local function CA(t,g)
local h,m=g[1]+14,g[2]+12
t:circle(h,m,12,me)t:circle(h,m,10,nm)t:polygon({h-8,m+5,h+8,m+5,h,m+17},nm)t:circle(h,m-3,3,me)t:polygon({h-5,m+5,h-4,m+1,h,m,h+4,m+1,h+5,m+5},me)end
local function zK(hm,ah)local v=hm[ah]if not v then
v=Bm:get(ah,true)local k=#v[4]//4+1
for C in v[3]:gmatch(' ')do k=k+1 end
v={v,k}hm[ah]=v
end
return v
end
local function zL(b,j,fp,j1)local nG=b.cells[1]==j
if fp==0 or fp==1 and nG or j==j1 then return F6(b,j,nG)end
return nG and'mc'or'mt'
end
local function CC(h,m,hm,ah)local v=zK(hm,ah)Z[#Z+1]={h,m,v[1],0,5}fh=fh+v[2]end
local d_
local function Cx(lf,dH,j1,ic)local qC,br,az=kN(),kN(),kN()local om,ol,gG=og(),og(),{}
local bE,ld={},{}local fq=bV.net()local function au(c4)return function(i,e,o,v)ha(c4,i,e,o,v)end end
local a9,bo=bV.xy(lf)local qj=V(a9*80+bo%2*40,200,bV.w*80-240)bo=V(bo,3,bV.h-4)d_={}for j=1,bV.w*bV.h do
local i,e=bV.xy(j)local h,m=240+i*80+e%2*40-qj,AT+(e-bo)*69
if h>=0 and h<480 and m>=107 and m<=530 then d_[#d_+1]={h,m,j}end
end
for f=1,#d_ do
local h,m,j=d_[f][1],d_[f][2],d_[f][3]local hw,qE={},{}for v=1,6 do
local B,u=cK(j,v),v%6+1
local I=B and pC(j,B)local b2,aV,cS,cT=h+kj[v],m+kk[v],h+kj[u],m+kk[u]
if B and not bE[I]then
bE[I]=true
if bV.river(j,B)then qy(om,b2,aV,cS,cT)end
local fU,bT=bV.nat(j),bV.nat(B)if fU~=bT and fU>0 and bT>0 then
local b0,cb,a8,a5=b2+(cS-b2)/5,aV+(cT-aV)/5,cS-(cS-b2)/5,cT-(cT-aV)/5
pf(b0,cb,a8,a5,true)end
if(J(j)==nil)~=(J(B)==nil)then
qy(ol,b2,aV,cS,cT)local iI,rg=h,m
if J(j)==nil then iI,rg=h+kj[v]+kj[u],m+kk[v]+kk[u]end
for p=1,2 do
local ct,bA=p==1 and b2 or cS,p==1 and aV or cT
local hU=(ct+2048)*8192+bA+2048
local n=gG[hU]or{0,0,ct,bA};gG[hU]=n
n[1],n[2]=n[1]+(iI-ct)/46,n[2]+(rg-bA)/46
end
gG[#gG+1]={b2,aV,cS,cT}end
end
if B then
local g2,cF=(b2+cS)/2,(aV+cT)/2
if fq.road[I]then hw[#hw+1]={g2,cF}end
if fq.rail[I]then qE[#qE+1]={g2,cF}end
if fq.road[I]then ld[j]=true end
end
end
local aL=bV.owner(j)if#hw>0 and Q.on[2]then
for C,g in ipairs(xh(hw,h,m,aL))do
yq(br,lA(g,2.5));yq(br,lA(g,-2.5))end
end
if#qE>0 and Q.on[3]then
for C,g in ipairs(xh(qE,h,m,aL))do
F9(lA(g,8))end
end
end
ky(br)br,bE,om.id,ol.id=nil,nil,nil,nil
if om.n+ol.n>24 then a.collect()end
qF(om,function(i,e,o,v)ha(qC,i-1,e-1,o-1,v-1);ha(qC,i+1,e+1,o+1,v+1)end,3)qF(ol,function(i,e,o,v)ha(az,i,e,o,v);ha(az,i,e+1,o,v+1)end,2.5)ky(az);ky(qC)az,qC,om,ol=nil,nil,nil,nil
if#gG>0 then a.collect()end
for p=5,15,5 do
if#gG==0 then break end
local l,k1=og(),kN()for C,n in ipairs(gG)do
local i,e=gG[(n[1]+2048)*8192+n[2]+2048],gG[(n[3]+2048)*8192+n[4]+2048]local xw,lu=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)
qy(l,i[3]+i[1]/xw*p,i[4]+i[2]/xw*p,e[3]+e[1]/lu*p,e[4]+e[2]/lu*p)end
qF(l,p==15 and function(i,e,o,v)if ba(i+e)%3>0 then ha(k1,i,e,o,v)end end or au(k1),1)ky(k1)end
gG=nil
a.collect()local hm={}local fp=0
while fp<2 do
local bI=0
for f=1,#d_ do
local h,j=d_[f][1],d_[f][3]local z=bV.owner(j)if z and h>=26 and h<=453 then bI=bI+zK(hm,zL(a.st.towns[z],j,fp,j1))[2]end
end
if fh+bI<=fb-40 then break end
fp=fp+1
end
local eX,kG,hr
for f=1,#d_ do
local h,m,j=d_[f][1],d_[f][2],d_[f][3]
local z=bV.owner(j)if z and h>=26 and h<=453 then CC(h,m,hm,zL(a.st.towns[z],j,fp,j1))end
if j==dH then
for p=0.94,0.84,-0.05 do
local ao={}for v=1,7 do local u=(v-1)%6+1;ao[#ao+1]=V(aR(h+kj[u]*p),0,479);ao[#ao+1]=aR(m+kk[u]*p)end
bU(ao)end
end
if j==j1 then eX,kG,hr=h,m,z end
if ic then
for v=1,3 do
local B=cK(j,v)if B and ic[pC(j,B)]then
local oH,oI=kj[v]+kj[v%6+1],kk[v]+kk[v%6+1]for c=0,3 do
local ct,bA=aR(h+oH*c/4),aR(m+oI*c/4)if ct>3 and ct<476 and bA>kn+3 and bA<jF-3 then dE(ct-2,bA-2,5,5)end
end
end
end
end
end
hm=nil
k_={}local k=#d_
local xs=1
for C,p in ipairs({17,19,23})do if k%p~=0 then xs=p;break end end
local dU=a.memKB()for A=1,k do
if fh>=fb then break end
if A%4==0 and a.memKB()>dU+96 then a.collect();dU=a.memKB()end
local o=d_[(A*xs)%k+1]
local h,m,j=o[1],o[2],o[3]if h>=34 and h<=445 and not bV.owner(j)and(Q.on[4]or J(j)~=nil)then
Cy(j,h,m,ld[j])end
end
k_=nil
if eX and eX>16 and eX<463 then xP(eX,kG-(hr and 16 or 0))end
for f=1,#d_ do
local h,m,j=d_[f][1],d_[f][2],d_[f][3]
local z=bV.owner(j)if Q.on[1]and z and a.st.towns[z].cells[1]==j and m>=118 and m<=524 then
local ah=w.name(a.st.towns[z])local r=L(150,a.U.width(ah,17)+14)local a5=m+18;local a8=V(h-r//2,6,(a5>298 and 416 or 474)-r)c1.cut(a8-1,a5-1,r+2,26);c1.box(a8,a5,r,24);c1.box(a8+1,a5+1,r-2,22)
aS(a8+7,a5+2,ah,17)end
end
c1.cut(10,544,78,24);c1.box(10,544,78,24)aS(22,546,bV.KM..a.L(' км',' km'),16)end
local function qk(j,dc,dj)local i,e=bV.xy(j)return 10.001+(i+0.25+e%2*0.5)*dc,110.001+(e+0.5)*dj
end
local function Cz(dH,j1,ic)
local dc,dj=460/bV.w,452/bV.h
local br,lI=kN(),kN()local kR,jo=og(),og()local fq=bV.net()local dN,bB={},{}for v=1,6 do dN[v],bB[v]=kj[v]*dc/80,kk[v]*dj/69 end
local function lf(j)local h,m=qk(j,dc,dj)return aR(h),aR(m)
end
for j=1,bV.w*bV.h do
local h,m=qk(j,dc,dj)for v=1,3 do
local B,u=cK(j,v),v+1
if B then
local I=pC(j,B)local y8=(J(j)==nil)~=(J(B)==nil)if y8 or bV.river(j,B)then
local b2,aV,cS,cT=h+dN[v],m+bB[v],h+dN[u],m+bB[u]qy(y8 and kR or jo,b2,aV,cS,cT)
end
local fU,bT=bV.nat(j),bV.nat(B)if fU~=bT and fU>0 and bT>0 then
local b2,aV,cS,cT=h+dN[v],m+bB[v],h+dN[u],m+bB[u]local b0,cb,a8,a5=b2+(cS-b2)/4,aV+(cT-aV)/4,cS-(cS-b2)/4,cT-(cT-aV)/4
pf(b0,cb,a8,a5,false)end
local h1,g5=h+dN[v]+dN[u],m+bB[v]+bB[u]
if Q.on[2]and fq.road[I]then
ha(br,h,m,h1,g5)ha(br,h,m,h,m+1);ha(br,h,m+1,h1,g5+1)end
if Q.on[3]and fq.rail[I]then
ha(lI,h+2,m+3,h1+2,g5+3)local g2,cF=(h+h1)/2+2,(m+g5)/2+3
ha(lI,g2,cF,g2-(g5-m)*0.2,cF+(h1-h)*0.2)end
end
end
if J(j)==1 then bU({aR(h-dc/3),aR(m),aR(h+dc/3),aR(m)})end
end
ky(br);ky(lI)br,lI,kR.id,jo.id=nil,nil,nil,nil
a.collect()local function z8(lJ,Ct)local c4=kN()qF(lJ,function(i,e,o,v)ha(c4,i,e,o,v)if Ct then ha(c4,i,e+1,o,v+1)end
if#c4.pos>=240 then
ky(c4);c4=kN()
a.collect()end
end,1,3)ky(c4)end
z8(kR,true)kR=nil
a.collect()z8(jo,false)jo=nil
a.collect()for z,b in ipairs(a.st.towns)do
local h,m=lf(b.cells[1])local bD=w.pop(b)local b7=bD>=1200
dE(h-(b7 and 3 or 2),m-(b7 and 3 or 2),b7 and 7 or 5,b7 and 7 or 5)
if z==1 then fh=fh+1;c1.box(h-6,m-6,13,13)end
end
for j=1,bV.w*bV.h do
local h,m=lf(j)if ic then for v=1,3 do local B=cK(j,v);if B and ic[pC(j,B)]then dE(h-1,m-1,4,4)end end end
if j==dH then fh=fh+1;c1.box(h-8,m-8,17,17)end
end
for e=1,bV.h-1,2 do
local ao={}for i=0,bV.w do
local j=i<bV.w and bV.idx(i,e)if j and J(j)==0 then
local h,m=qk(j,dc,dj)local k=#ao
ao[k+1],ao[k+2],ao[k+3],ao[k+4]=aR(h-dc*0.25),aR(m+1),aR(h+dc*0.25),aR(m-1)else bU(ao);ao={}end
end
end
local fy=bV.w*bV.h
for k=1,fy do
if fh>=fb then break end
local j=(k*37)%fy+1
if Q.on[4]and J(j)==nil and not bV.owner(j)then
local h,m=lf(j)if G(j)==3 then bU({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})elseif aB(j)==1 then
if j%2==0 then bU({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bU({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
if j1 then local h,m=lf(j1);xP(h,m)end
for z,b in ipairs(a.st.towns)do
if Q.on[1]and(w.pop(b)>=1200 or b.cells[1]==dH or b.cells[1]==j1)then
local h,m=lf(b.cells[1])
local ah=w.name(b)local r=a.U.width(ah,14)+6
local a8,a5=V(h-r//2,2,478-r),L(m+8,jF-16)c1.cut(a8,a5,r,17);aS(a8+3,a5,ah,14)end
end
end
local n7
Q.on={true,true,true,true}local function jr()local iU=0
for f=1,4 do if not Q.on[f]then iU=iU|(1<<(f-1))end end
return iU
end
local function yZ()local iU=jr()a.st.mapView=iU~=0 and iU or nil
end
function Q.toggle(f)Q.on[f]=not Q.on[f]yZ()end
a.on('load',function(q)local iU=(q.mapView or 0)&15
q.mapView=iU~=0 and iU or nil
for f=1,4 do Q.on[f]=iU&(1<<(f-1))==0 end
end)a.on('begin',yZ)function Q.ready()local q=a.st
if not(q and q.hero)then return end
Q.center=Q.center or q.towns[q.hero.town].cells[1]Q.pin=Q.pin or q.towns[q.hero.town].cells[1]local I=table.concat({fb,jr(),Q.big and 1 or 0,Q.center,Q.sel or 0,Q.pin,Q.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':')
if I==n7 then return end
if Q.rec then Q.forget();a.collect()end
Z,fh,b9={},0,q.seed
local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,20000)end
if Q.big then Cz(Q.sel,Q.pin,Q.trace)else Cx(Q.center,Q.sel,Q.pin,Q.trace)end
Q.rec,Q.cells,n7=Z,d_,I
Z,d_={},nil
a.collect()end
function Q.forget()k_=nil
n7,Q.rec,Q.cells,Z,d_=nil,nil,nil,nil,nil
end
local function qo(t)Q.ready()local x=a.U.font
for f=1,#Q.rec do
local g=Q.rec[f]if type(g)=='number'then Cw(t,g);goto next end
if type(g)=='string'then
q1(t,(a.Iso.unpack(g)))goto next
end
local l=g[5]if l==5 then F7(t,g[3],g[1],g[2])elseif l==4 then CA(t,g)elseif not l then q1(t,g)elseif l==0 then t:rect(g[1],g[2],g[3],g[4],me)elseif l==1 then t:rect(g[1],g[2],g[3],g[4],nm)
elseif l==3 then t:rect(g[1],g[2],g[3],g[4])else t:text(g[1],g[2],g[3],{font=x(g[4])})end::next::end
end
local qB=false
Q.limits=0
function Q.budget(k)if k then fb=k;n7=nil end return fb end
function Q.draw(t)local ac,dm=pcall(qo,t)if ac then qB=false;return end
if dm=='limit_exceeded'then
Q.limits=Q.limits+1
local ca=fb
fb=N(200,fb*3//4)if a.Log and a.Log.note then a.Log.note('map: the reader refused a line; budget '..ca..' -> '..fb)end
if fb<ca then a.U.redraw()end
return
end
local FS=Q.rec~=nil
Q.forget()a.collect()local Eu=type(dm)=='string'and(dm:find('not enough memory',1,true)or dm:find('out of memory',1,true))if qB or not Eu then qB=false;error(dm,0)end
if FS then qB=true;a.U.redraw()else qo(t)end
end
function Q.hexAt(h,m)
local ar,cO
if Q.big and n7 then
local dc,dj=460/bV.w,452/bV.h
for j=1,bV.w*bV.h do
local ct,bA=qk(j,dc,dj)local v=(aR(ct)-h)^2+(aR(bA)-m)^2
if not cO or v<cO then ar,cO=j,v end
end
if cO and cO<=20*20 then return ar end
return
end
for C,o in ipairs(Q.cells or{})do
local v=(o[1]-h)^2+(o[2]-m)^2
if not cO or v<cO then ar,cO=o[3],v end
end
if ar and cO<=48*48 then return ar end
end
function Q.swipe(aC,y)if Q.big then return end
if math.abs(aC)>=math.abs(y)and math.abs(aC)<40 then aC=aC<0 and-80 or 80 end
Q.move(-aR(aC/80),-aR(y/69))
end
function Q.move(ce,ck)local h,m=bV.xy(Q.center)Q.center=bV.idx(V(h+ce,2,bV.w-3),V(m+ck,3,bV.h-4))end
end
do
local a=Sim
local d,af,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local as=s.screens
local function kX(i,j,h,aF,al)local F={}aF=aF or i.mins
al=al or T.costOf(i,E.town(),j or 0)if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function eB(i,j,h,aS,eR,eo)if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,j,h)local function dh()local ac=T.run(i,j,h)
if ac and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif ac then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eo then eo()end
end
end
local df=i.sure and function()s.ask(a.T(i.name)..'?',eR or kX(i,j,h)or'',d(-787),dh)end or dh
return{'b',aS or a.T(i.name),df,eR or kX(i,j,h),aj}end
s.action=eB
function s.moneyRow(i,j)if type(i)=='string'then i=T.by[i]end
local c=a.st.hero
local d5=i.id=='put'and c.cash or c.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(d5),d5,a.T(i.name),function(k)
local ac,aj=T.run(i,j,k)return not ac and aj or nil
end)end,a.money(d5),d5<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,j,1)}end
local function x6(e,M,al,z,h,I)
if not a.Money then return end
local c=a.st.hero
local k=al-a.Money.own(M,al)c.cash=c.cash+k
local aj=T.can(T.by[z],nil,h)c.cash=c.cash-k
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
local function Dx(b,cH)local bE,F={},{}for C,j in ipairs(w.find(b,cH))do
local M=w.kindOf(b.plots[j])if not bE[M]then bE[M]=true;F[#F+1]=j end
end
return F
end
local function jj(t,jY,jZ,n)local function _(R)local F={}
for f=1,#R,2 do F[f]=jY+R[f]*n//100;F[f+1]=jZ+R[f+1]*n//100 end
return F
end
local function jm(R,fJ)t:polygon(_(R),{fill=true,color=fJ and 0 or nil})end
local function pz(h,m,l,fJ)t:circle(jY+h*n//100,jZ+m*n//100,l*n//100,{fill=true,color=fJ and 0 or nil})end
pz(374,72,32)jm({240,150,440,250,240,350,40,250})t:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;t:line(jY+40*n//100,jZ+(257+v)*n//100,jY+240*n//100,jZ+(357+v)*n//100)end
jm({240,357,440,257,440,288,240,388})local function tv(ct,bA,O,lu,l,kQ,uc)
jm({ct,bA-7,l+8,kQ+3,O-8,lu+3},true)jm({ct,bA,l,kQ,O,lu})local dj=bA+uc
local function bu(ed,bH,b)return ed+(ct-ed)*(100-b)//100,bH+(bA-bH)*(100-b)//100 end
local b0,cb=bu(O,lu,uc*100//(lu-bA))local a8,a5=bu(l,kQ,uc*100//(kQ-bA))local r=a8-b0
jm({ct,bA+6,a8-5,a5,b0+r*78//100,dj+9,b0+r*60//100,dj-4,b0+r*42//100,dj+12,b0+r*24//100,dj-2,b0+5,cb},true)end
tv(210,56,96,228,326,222,56)tv(126,128,60,254,198,244,34)tv(320,112,246,240,412,250,40)local bg={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for f=1,#bg-5,3 do
local ed,bH,q6,b2,aV,oK=bg[f],bg[f+1],bg[f+2],bg[f+3],bg[f+4],bg[f+5]local ce,ck=b2-ed,aV-bH
local k=math.max(1,math.floor(math.sqrt(ce*ce+ck*ck)))local ct,bA=-ck*100//k,ce*100//k
jm({ed+ct*q6//200,bH+bA*q6//200,b2+ct*oK//200,aV+bA*oK//200,b2-ct*oK//200,aV-bA*oK//200,ed-ct*q6//200,bH-bA*q6//200},true)
pz(b2,aV,oK//2,true)end
local function mv(a9,aH,c)local function el(u)local b=c//3
local ao={a9,aH-c-u}local gg={}for j=1,3 do
local m=aH-c+j*b-b//5
local is=c*(4+j*5)//40
gg[#gg+1]={is+u,m+u}if j<3 then gg[#gg+1]={is*5//10+u,m-b//6+u}end
end
for C,p in ipairs(gg)do ao[#ao+1]=a9+p[1];ao[#ao+1]=p[2]end
for j=#gg,1,-1 do ao[#ao+1]=a9-gg[j][1];ao[#ao+1]=gg[j][2]end
return ao
end
jm(el(5),true)jm({a9-7,aH-8,a9+7,aH-8,a9+7,aH+12,a9-7,aH+12},true)jm(el(0))jm({a9-3,aH-8,a9+3,aH-8,a9+3,aH+8,a9-3,aH+8})
end
mv(118,266,78);mv(170,298,52);mv(362,264,70);mv(318,302,44)end
as.start=function()local e={{'img',424,function(t,h,m,r)jj(t,240-240*98//100,m-36,98)s.mid(0,480,m+358,'LIFE 17',44,true)s.mid(0,480,m+401,d(-792),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-793)..r or d(-794),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(d(-795))end end}
end
e[#e+1]={'g',{d(-796),s.link('creator')},{d(-797),function()local U=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)U.reroll();U.code='';U.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
as.gen=function(bh)return{{'h',d(-798)},{'t',a.F(d(-799),bh or'')}}end
as.cat=function(ee)local b=E.town()local ah
for C,o in ipairs(T.CATS)do if o[1]==ee then ah=a.T(o[2])end end
local e,kO={{'h',ah}},{}for C,i in ipairs(T.list)do
if i.cat==ee and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=eB(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(b,i.tag)then
local c=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else kO[#kO+1]=i end
elseif i.id=='letter'then
if not w.has(b,i.tag)then kO[#kO+1]=i end
else
local ad=Dx(b,i.tag)for C,j in ipairs(ad)do e[#e+1]=eB(i,j,nil,a.T(w.at(b,j).name)..': '..a.T(i.name))end
if#ad==0 then kO[#kO+1]=i end
end
end
end
if#kO>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(kO)do
local z,ae=J.nearest(b.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-801),w.name(a.st.towns[z]),a.span(ae.mins))or d(-802))..'.'}
end
e[#e+1]={'b',d(-803),function()s.home('map')end}end
return e
end
as.ask=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local n=i[4](i[5]);if type(n)=='string'then a.note(n)end;if not i[6]then a.save()end end},
{'b',d(-804),function()s.back()end}}end
as.home=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'h',d(-805)}}local ab=c.home
if ab then
local gx=q.towns[ab.town]local f=w.at(gx,ab.plot)e[#e+1]={'t',a.T(f.name)..', '..w.name(gx)..'. '..(ab.kin and d(-806)
or ab.own and d(-807)or ab.flat and a.F(d(-808),ab.flat,a.money(T.flatFee(gx,ab.plot,ab.flat)))or a.F(d(-809),a.money(w.rentAt(gx,ab.plot))))}
else e[#e+1]={'t',d(-810)}end
a.Archive.rows(e)a.Bio.rows(e,c)if ab and ab.own then e[#e+1]={'b',d(-811),function()if a.House and a.st.hero.town==ab.town then a.House.ensure(q.towns[ab.town],ab.plot)end;s.go('house',{t=ab.town,i=ab.plot,own=true})end}end
if as.estates then e[#e+1]={'b',d(-812),s.link('estates')}end
e[#e+1]={'s',d(-813)}
if ab and ab.town==b.id then e[#e+1]=eB('sleep_home')end
if w.has(b,'bed')then e[#e+1]=eB('sleep_inn',nil,nil,nil,a.T(w.at(b,w.find(b,'bed')[1]).name))else e[#e+1]={'s',d(-814)}end
for C,g in ipairs(c.pp)do if not T.can(T.by.stay,nil,g)then e[#e+1]=eB('stay',nil,g,a.F(d(-815),_.name(g)))end end
e[#e+1]=eB('sleep_out')e[#e+1]={'gap',8}for j=1,#b.plots do
local f,g=w.at(b,j)if f and f.cap>0 and w.ownerOf(g)==2 and w.isOpen(b,j)and not(ab and ab.town==b.id and ab.plot==j)then
e[#e+1]=eB('move_in',nil,j,a.F(d(-816),a.lower(a.T(f.name))))end
end
local ar=w.rooms(b,c.home)local de
for M=1,5 do
local j=ar[af.list[M].id]if j then
if not de then e[#e+1]={'t',d(-817)};de=true end
e[#e+1]=eB('rent',nil,j,a.T(w.at(b,j).name),a.money(w.rentAt(b,j))..d(-818))end
end
for M=1,5 do
local j=ar[af.list[M].id]if j and af.list[M].cap>8 then
if de~=2 then e[#e+1]={'t',d(-819)};de=2 end
local aK={'g'}for k=2,4 do aK[#aK+1]={a.F(d(-820),k,a.money(T.flatPrice(b,j,k))),function()s.go('flat',{t=b.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(w.at(b,j).name)}e[#e+1]=aK
end
end
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(c)))end)end,a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5)}
end
if not de then e[#e+1]={'t',d(-825)}end
if ab and(ab.rent or ab.kin)then e[#e+1]=eB('leave_home',nil,nil,ab.town~=b.id and a.F(d(-826),w.name(q.towns[ab.town]))or nil)end
if ab and ab.town==b.id and ab.own then e[#e+1]=eB('sell_home',nil,nil,nil,a.money(a.px(af.cost((w.at(b,ab.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(b)or ab and ab.own)and d(-827)or d(-828)}
local f=af.list[af.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(b,f)*45//100+w.land(b)),w.scan(b).free==0 and d(-831)or nil}
end
return e
end
local Q,dd=a.Map,a.TownArt
local ry={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hK(t,m,c)s.round(8,m,464,c,10,2)end
local function aJ(t,h,m,r,c,aS,a6,gZ)s.btn(h,m,r,c,aS,a6,gZ)end
as.layers=function()local cW={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(Q.on[f]and'[x]  'or'[  ]  ')..cW[f],function()Q.toggle(f)end}end
return e
end
function s.mapAt(b,bl)Q.sel=b.cells[bl and w.wardOf(bl)or 1]Q.center,Q.big=Q.sel,false
s.home('map')end
as.spots=function()local q,c=a.st,a.st.hero
local e={{'h',d(-846)}}local function aK(b,at,bl)e[#e+1]={'b',at,function()s.mapAt(b,bl)end}end
e[#e+1]={'b',d(-845),s.link('compare')}
aK(E.town(),d(-847)..w.name(E.town()))if c.home then local b=q.towns[c.home.town];aK(b,d(-848)..w.name(b)..', '..a.T((w.at(b,c.home.plot)).name),c.home.plot)end
if c.job then local b=q.towns[c.job.town];aK(b,d(-849)..w.name(b)..', '..a.T((w.at(b,c.job.plot)).name),c.job.plot)end
if as.estates then e[#e+1]={'b',d(-850),s.link('estates')}end
return e
end
as.map=function()local q,c=a.st,a.st.hero
local bn=E.town()Q.pin=bn.cells[1]Q.center=Q.center or Q.pin
local v7
local function jj(t)v7(t)
Q.draw(t)s.hit(0,82,480,494,function(h,m)local j=Q.hexAt(h,m)if not j then return end
Q.sel=j
if Q.big then Q.big=false;Q.center=j end
end)local gg={{function(h,m)Q.pic(t,'flag',h,m)end,s.link('spots')},{function(h,m)Q.pic(t,'layers',h,m)end,s.link('layers')},
{function(h,m)t:rect(h-10,m-1,21,3,{fill=true});t:rect(h-1,m-10,3,21,{fill=true})end,function()if Q.big then Q.big=false;Q.center=Q.sel or Q.pin;return end
local z=J.owner(Q.sel or Q.pin)if z==bn.id then s.openWard(w.wardAt(bn,Q.sel or Q.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,m)t:rect(h-10,m-1,21,3,{fill=true})end,function()Q.big=true end},{function(h,m)Q.pic(t,'aim',h,m)end,function()Q.big=false;Q.center=Q.pin;Q.sel=nil end}}
for f,e in ipairs(gg)do
local a5=327+49*(f-1)s.paper(422,a5,52,45);s.round(422,a5,51,44)e[1](448,a5+22)s.hit(422,a5,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
end
function v7(t)local dH=Q.sel or Q.pin
local z=J.owner(dH)s.paper(0,577,480,128)hK(t,582,118)if a.said then
local cQ=s.wrap(a.said,17,440)for f=1,math.min(#cQ,5)do s.text(20,588+(f-1)*21,cQ[f],17)end
s.hit(8,582,464,118,function()end)
return
end
if z then
local b=q.towns[z]local bD=w.pop(b)Q.pic(t,bD<200 and'hut'or'place',42,640)t:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(b),22)s.text(88,620,a.F(d(-853),w.class(b),bD),17)if z==bn.id then
local v=w.wardAt(b,dH)s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(b,v),16)aJ(t,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aF=J.reach(bn.id)[z]s.text(88,644,aF and a.F(d(-856),a.span(aF))or d(-857),17)
local aS=a.Civic.ward(b,w.wardAt(b,dH))s.text(88,666,aS..(w.rail(b)and d(-858)or''),16)aJ(t,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dH)Q.pic(t,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
t:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(ry[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,jj}}
end
local dH,hE,qu
local function yR()dH,hE,qu=nil,1,nil end
a.on('begin',yR)a.on('load',yR)local function zq(b)if qu~=b.id or not b.cells[hE]then dH,hE,qu=nil,1,b.id end
end
function s.openWard(v,bl)
local b=E.town()if not b.cells[v]then return end
dH,hE,qu=bl,v,b.id
s.home('place')end
local AV={townhall=1,station=1,hospital=1,market=1,church=1}local Aq={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local function sh(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(Aq[o]))end
local A6=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local function Fd(b,j,f)local c=a.hash(b.id,j,77,a.st.seed or 0)local bH=a.st.y0
local kr=bH-15-c%50
local CP=kr+4+c//7%math.max(1,bH-kr-5)
local aw={n=1+c//13%12,s=1+c//31%16}local k,x=_.pairs(aw)local ez={kr,a.T(k),a.T(x),a.lower(a.T(f.name)),CP}local function ev(I,lM)local R=A6:get(I);return a.F(a.T(R[1+c//lM%#R]),table.unpack(ez))end
local ee=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local n=ev(ee,3)..' '..ev((ee=='prod'or ee=='trade')and c%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(b)if i and c%2==0 then n=ev(ee,3)..' '..a.F(d(-901),i)end
return n..' '..ev('left',11)end
local function yo(b,j)local c=a.st.hero
local f,g=w.at(b,j)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(b)))end
local dI,a1=w.stageOf(g),w.condOf(g)if a1==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local n
if dI==1 and a.Hall and a.Hall.selfSite(b,j)then n=d(-908)elseif dI==1 then n=a.F(d(-909),w.numOf(g))elseif dI==2 then n=d(-910)..sh(g)
elseif f.cap>0 then n=a.F(d(-911),w.numOf(g),f.cap)..sh(g)else n=a.F(d(-912),w.staff(b,j),f.jobs)..sh(g)end
local aP=w.ownerOf(g)if aP==2 then n=n..d(-913)elseif aP==1 then n=n..d(-914)end
if c.home and c.home.town==b.id and c.home.plot==j then n=n..d(-915)end
if c.job and c.job.town==b.id and c.job.plot==j then n=n..d(-916)end
return a.T(f.name),n
end
as.place=function()local q,c,b=a.st,a.st.hero,E.town()
local qf=#b.cells
zq(b)if dH and w.wardOf(dH)~=hE then dH=nil end
local function jj(t)local k,h=qf+1,8
for v=1,k do
local dR=(464-(k-1)*6)//k
if qf==4 then dR=v==1 and 68 or v==k and 78 or 98 end
local aS=v<=qf and a.Civic.ward(b,v)or d(-917)
s.btn(h,88,dR,33,aS,v<=qf and function()hE=v;dH=nil end or s.link('city'),false,v==hE)h=h+dR+6
end
local o=dd.draw(t,b,hE)s.hit(0,126,480,404,function(h,m)local p=dd.touch(h,m)dH=p and(hE-1)*36+p or nil
end)local bE={}for p=1,36 do
local j=(hE-1)*36+p
local f=w.at(b,j)if f and w.isOpen(b,j)then
local bZ=c.home and c.home.town==b.id and c.home.plot==j and d(-918)or c.job and c.job.town==b.id and c.job.plot==j and d(-919)if bZ then dd.label(t,p,bZ,true)elseif AV[f.id]and not bE[f.id]and j~=dH then bE[f.id]=true;dd.label(t,p,a.T(f.name))end
end
end
if dH then dd.pick(t,dH-(hE-1)*36)end
s.paper(0,528,480,177)if a.said then
hK(t,534,166)local cQ=s.wrap(a.said,17,440)for f=1,math.min(#cQ,7)do s.text(20,542+(f-1)*21,cQ[f],17)end
s.hit(8,534,464,166,function()end)return
end
if dH then
local ah,az=yo(b,dH)s.bold(16,536,ah,22)local cQ=s.wrap(az,17,448)for f=1,math.min(#cQ,3)do s.text(16,566+(f-1)*21,cQ[f],17)end
local f,g=w.at(b,dH)local ad=dH
local cm=f and w.isOpen(b,dH)aJ(t,12,644,224,52,cm and d(-920)or d(-921),function()s.go('spot',ad)end,true)
if cm and f.jobs>0 then aJ(t,244,644,224,52,d(-922),s.link('work'))elseif cm and f.cap>0 then aJ(t,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aJ(t,244,644,224,52,d(-924),function()s.go('spot',ad)end)end
else
s.bold(16,536,w.name(b)..', '..w.class(b),22)s.text(16,566,J.natName(J.natOf(b))..(b.cap and d(-925)or'')..a.F(d(-926),w.pop(b)),17)s.text(16,590,d(-927),16)
aJ(t,12,644,224,52,d(-805),s.link('home'),true)aJ(t,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,jj}}end
s.heavy.place=function()local b=E.town()zq(b)if dd.stale(b,hE)then return function()dd.ready(b,hE)end,d(-928)end
end
local function sq(e,b,j)local c=a.st.hero
local f,g=w.at(b,j)local gP=function()end
if not f or w.condOf(g)==0 or w.stageOf(g)==2 and w.ownerOf(g)~=2 then
do
local hU=af.list[af.by.hut]e[#e+1]={'b',d(-929),function()s.go('project',{t=b.id,at=j,home=true,who='hero'})end,
d(-830)..a.money(w.cost(b,hU)*45//100+(w.ownerOf(g)==2 and 0 or w.land(b))+(f and a.Hall.razeCost(b,f)or 0)),c.town~=b.id and d(-930)or nil}if f then e[#e+1]={'s',a.F(d(-931),a.money(a.Hall.razeCost(b,f)))}end
end
if not f and w.ownerOf(g)==2 then
local K=w.land(b)*4//5
e[#e+1]={'b',d(-932),function()s.go('biz_open',{at=j})end}e[#e+1]={'b',d(-933),function()s.ask(d(-934),a.money(K),d(-823),function()
if b.gov<K then return d(-935)end
a.pay({b.id,'gov'},'hero',K,'sale');b.plots[j]=0;w.touch(b);s.back()return a.F(d(-936),a.money(K))
end)end,a.money(K),c.town~=b.id and d(-930)or nil}end
return
end
local aP=w.ownerOf(g)local cx=c.home and c.home.town==b.id and c.home.plot==j
if aP==2 then
e[#e+1]={'r',d(-937),cx and d(-938)or a.money(w.yield(b,j))..d(-818)}
if not cx then e[#e+1]=eB('sell',nil,j,nil,a.money(w.price(b,j)*4//5))end
if f.cap>0 and not cx and w.isOpen(b,j)then e[#e+1]=eB('move_in',nil,j)end
elseif aP==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-939),a.money(w.price(b,j))}
local aN=a.Life and a.Life.why(b,j)if aN and#aN>0 then e[#e+1]={'s',a.F(d(-940),table.concat(aN,', '))}end
if f.cap>0 and w.isOpen(b,j)then
e[#e+1]=eB('rent',nil,j,d(-941),a.money(w.rentAt(b,j))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(b,j)then e[#e+1]=eB('buy_home',nil,j,d(-942),a.money(w.price(b,j)))x6(e,'h',w.price(b,j),'buy_home',j,b.id*1000+j)else e[#e+1]=eB('buy',nil,j,nil,a.money(w.price(b,j)));x6(e,'b',w.price(b,j),'buy',j,b.id*1000+j)end
end
end
as.spot=function(j)local q,c,b=a.st,a.st.hero,E.town()local ah,az=yo(b,j)local e={{'h',ah},{'t',a.Civic.ward(b,w.wardOf(j))..'. '..az}}local f,g=w.at(b,j)if f and w.condOf(g)==0 then e[#e+1]={'note',Fd(b,j,f)}end
local k=#e
if f and w.isOpen(b,j)then
for C,i in ipairs(T.list)do
if i.tag and T.place(i,j)==j and T.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=eB(i,j)end
end
end
if c.job and c.job.town==b.id and c.job.plot==j then e[#e+1]=eB('shift')end
for C,y in ipairs(E.vacancies(b))do
if y.plot==j then e[#e+1]=eB('apply',nil,y,d(-943)..a.Work.title(b,j,y.tier),a.money(a.Work.weekPay(c,{town=b.id,plot=j,tier=y.tier}))..d(-818))end
end
end
sq(e,b,j)for C,a6 in ipairs(s.spotMore)do a6(e,b,j)end
if#e==k then e[#e+1]={'s',d(-944)}end
e[#e+1]={'b',d(-945),function()s.openWard(w.wardOf(j),j)end}
return e
end
local uQ={{'home',{'0ER','0ER'}},{'prod',{'0Eo','0Eo'}},{'trade',{'043','043'}},{'fun',{'0Ep','0Ep'}},{'care',{'0Eq','0Eq'}},{'civic',{'0Er','0Er'}},{'idle',{'0Es','0Es'}},{'land',{'0Et','0Et'}}}
local function wa(b,j)local f,g=w.at(b,j)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
as.city=function()local q,b=a.st,E.town()local o=w.scan(b)local r,u,B=w.labour(b)local e={{'h',w.name(b)..', '..w.class(b)},
{'r',d(-952),a.F(d(-953),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-954),B,r)},{'r',d(-955),tostring(r-u)},
{'r',d(-956),J.natName(J.natOf(b))..(b.cap and d(-925)or'')},{'r',d(-957),a.money(b.gov)},{'gap',6},{'t',d(-958)}}
table.insert(e,7,{'b',d(-959),function()s.go('local_history',b.id)end})local k={}for j=1,#b.plots do local ee=wa(b,j);k[ee]=(k[ee]or 0)+1 end
for C,ee in ipairs(uQ)do
if k[ee[1]]then e[#e+1]={'b',a.T(ee[2]),function()s.go('list',ee[1])end,tostring(k[ee[1]])}end
end
if w.rail(b)then e[#e+1]={'s',d(-960)}end
return e
end
as.list=function(ee)local b=E.town()local bN
for C,o in ipairs(uQ)do if o[1]==ee then bN=a.T(o[2])end end
local e={{'h',bN}}
local fD
for j=1,#b.plots do
if wa(b,j)==ee then
local f,g=w.at(b,j)local v=w.wardOf(j)if v~=fD then fD=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(b,v)}end
local eR
if not f then eR=a.money(w.land(b))else
eR=w.condOf(g)..'/10'if w.stageOf(g)==0 then eR=eR..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(b,j)..'/'..f.jobs)end
local aP=w.ownerOf(g)eR=eR..' · '..(aP==2 and d(-961)or aP==1 and d(-962)or a.money(w.price(b,j)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',j)end,eR}
end
end
return e
end
local lp=1
a.on('begin',function()lp=1 end)a.on('load',function()lp=1 end)as.hero=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'img',74,function(t,h,m)s.bold(h,m+2,E.name(c)..', '..E.age(),24)local oz=not c.home and d(-963)or c.home.town~=c.town and d(-964)
or c.home.own and d(-965)or c.home.kin and d(-966)or c.home.flat and d(-967)or d(-968)if c.job then oz=oz..' · '..a.money(a.Work.weekPay(c,c.job))..d(-969)
elseif c.mayor and q.civ and q.civ.of then oz=oz..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-969)end
s.text(h,m+38,s.wrap(oz,18,380)[1]or'',18)if c.look and a.Face then
a.Face.draw(t,404,m-2,0.62,c.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(t,h,m)local cW={d(-970),d(-971),d(-972),d(-973)}for f=1,4 do
local a8=8+(f-1)*117
s.btn(a8,m,113,40,cW[f],function()lp=f;s.page=1 end,false,lp==f)
end
end}}if lp==2 then
e[#e+1]={'r',d(-974),a.cap(a.T(af.edu[c.edu+1]))}e[#e+1]={'bar',d(-975),c.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(c.stats and c.stats[j]or 4)*10,c.stats and c.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-976),s.link('rpg')}e[#e+1]={'b',d(-977),s.link('face')}return e
elseif lp==3 and as.family then
local x=as.family()for f=2,#x do e[#e+1]=x[f]end
return e
elseif lp==4 then
local x=as.fate()e[#e+1]={'b',d(-978),s.link('deeds')}for f=3,#x do e[#e+1]=x[f]end
if#x<3 then e[#e+1]={'t',d(-979)}end
return e
end
a.Dashboard.rows(e,c,b)return e
end
local Ar={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local rp={{'0FK','0FK'},{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'}}
as.deals=function(cs)local e={{'h',d(-770)}}local my={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-985),s.link('people')}},{'g'},{'g',{d(-949),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local t=my[1];t[#t+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,u in ipairs(s.dealsMore)do
if not u[3]or u[3]()then local t=my[Ar[u[2]]or 4];t[#t+1]={a.T(u[1]),function()s.go(u[2])end}end
end
local cm=type(cs)=='number'and my[cs]
if cm then e[1]={'h',a.T(rp[cs])};e[#e+1]=cm
else
e[#e+1]={'s',a.T(rp[1])};e[#e+1]=my[1]local aK={'g'}for k=2,#my do if#my[k]>1 then aK[#aK+1]={a.T(rp[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-986)};e[#e+1]=aK
end
local c=a.st.hero
local bw=E.rumour(E.town())if not cs and not E.post(c)and bw then e[#e+1]={'s',a.F(d(-987),w.name(bw))}end
return e
end
as.dead=function()
local c=a.st.hero
local v=c.dead
return{{'h',d(-988)},{'t',a.F(d(-989),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-974),a.T(af.edu[c.edu+1])},{'r',d(-990),tostring(c.shifts)},{'r',d(-991),a.money(c.cash+c.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
as.flat=function(i)local q,c=a.st,a.st.hero
local b=i and q.towns[i.t]local f=b and w.at(b,i.i)if not f or not w.roomAt(b,i.i)then return{{'h',d(-992)},{'t',d(-993)}}end
local K=T.flatPrice(b,i.i,i.n)local function nC()if c.cash<K then a.note(d(-994));return false end
T.sellFlat(c)a.pay('hero',{b.id,'biz'},K,'build')c.home={town=b.id,plot=i.i,flat=i.n}a.note(d(-995))
s.back()return true
end
local e={{'h',a.F(d(-996),i.n)},{'t',a.T(f.name)..', '..w.name(b)..a.F(d(-997),w.condOf(b.plots[i.i]))},{'r',d(-939),a.money(K)},
{'r',d(-998),a.money(T.flatFee(b,i.i,i.n))..d(-818)},{'s',d(-999)}}
local aK={'g'}for k=2,4 do aK[#aK+1]={a.F(d(-1000),k),function()i.n=k end,i.n==k}end
e[#e+1]=aK
local ds=c.town~=b.id and d(-930)or c.home and c.home.own and d(-1001)or nil
e[#e+1]={'b',a.F(d(-1002),a.money(K)),nC,nil,ds or c.cash<K and d(-994)or nil}if a.Money and not ds then e[#e+1]=a.Money.creditRow('h',K,nC)end
return e
end
end

end}
