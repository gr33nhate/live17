return{function()
do
local a=Sim
local a7,L,N,V=math.floor,math.min,math.max,a.clamp
local function bd(y)return math.floor(y+0.5)end
local d=a.L
local function e9(n,f,k)return a.hash(n,f)%k+1 end
local c2=12345
local ce={oy=0,pause=function()end}function ce.rollHero(k)c2=(c2*16807+11)%2147483647;return 1+c2//7%k end
function ce.cut(h,m,r,c)ce.g:rect(bd(h),bd(m),bd(r),bd(c),{fill=true,color=0})end
local dk={}a.Face=dk
dk.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},
{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local fN,Q=1,nil
local b9=true
local j2,jN=math.sin,math.cos
local function bt(g,cm)
local k,F=#g/2,{}local function ac(j)if cm then j=N(1,L(k,j))else j=(j-1)%k+1 end;return g[j*2-1],g[j*2]end
local f=k>18 and 2 or k>12 and 3 or 4
for j=1,cm and k-1 or k do
local b0,b8=ac(j-1);local a6,a3=ac(j);local a9,bp=ac(j+1);local cF,c8=ac(j+2)for p=0,f-1 do
local b=p/f;local zh,zi=b*b,b*b*b
F[#F+1]=0.5*(2*a6+(a9-b0)*b+(2*b0-5*a6+4*a9-cF)*zh+(3*a6-b0-3*a9+cF)*zi)F[#F+1]=0.5*(2*a3+(bp-b8)*b+(2*b8-5*a3+4*bp-c8)*zh+(3*a3-b8-3*bp+c8)*zi)end
end
if cm then F[#F+1],F[#F+2]=g[k*2-1],g[k*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cq(b)if#b>=4 then Q[#Q+1]=b end end
local function bL(p,en)for f=0,en or 1 do
local b={}for j=1,L(#p,120),2 do b[j]=bd(p[j]*fN)+(f==1 and 1 or f==3 and-1 or 0);b[j+1]=bd(p[j+1]*fN)+(f==2 and 1 or 0)end
cq(b)end
end
local function d6(O,en)for C,g in ipairs(O)do bL(g,en)end end
local function bZ(p,eU,po,id)local pc,fu=jN(id or 0),j2(id or 0)local g,bH,aT={},1e9,-1e9
for j=1,#p,2 do local h,m=p[j]*fN,p[j+1]*fN;g[j],g[j+1]=h*pc+m*fu,m*pc-h*fu;bH,aT=L(bH,g[j+1]),N(aT,g[j+1])end
local cm={}local function F(o)if#o.p>(b9 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cq(o.p)end end
local function aa(o,h,m)if id then h,m=bd(h*pc-m*fu),bd(h*fu+m*pc)end;o.p[#o.p+1]=h;o.p[#o.p+1]=m end
for m=a7(bH),a7(aT),eU do
local y,hG=m+0.5,{}for j=1,#g-3,2 do local e,v=g[j+1],g[j+3];if(e<=y)~=(v<=y)then hG[#hG+1]=g[j]+(y-e)/(v-e)*(g[j+2]-g[j])end end
table.sort(hG)local oo={}for j=1,#hG-1,2 do
local i,e=bd(hG[j]),bd(hG[j+1])-1
if po then
local c={}for C,o in ipairs(po)do for t=1,#o-3,2 do local A,k=o[t+1]*fN,o[t+3]*fN;if(A<=y)~=(k<=y)then c[#c+1]=bd((o[t]+(y/fN-o[t+1])/(o[t+3]-o[t+1])*(o[t+2]-o[t]))*fN)end end end
table.sort(c)for C,h in ipairs(c)do if h>i and h<e then oo[#oo+1]={i,h-1};i=h+1 end end
end
if e>=i then oo[#oo+1]={i,e}end
end
local by={}for C,n in ipairs(oo)do
local o
for f,D in ipairs(cm)do if D.a<=n[2]and D.b>=n[1]then o=table.remove(cm,f);break end end
if o and#o.p>108 then local k=#o.p;local b={p={o.p[k-1],o.p[k]},a=o.a,b=o.b,x=o.x};F(o);o=b end
if not o then o={p={},x=n[1]};aa(o,n[1],m)else
local b=V(o.x,N(o.a,n[1]),L(o.b,n[2]))if eU==1 then if b~=o.x then aa(o,b,m-1)end;aa(o,b,m);o.x=b end
end
local t,x=n[1],n[2];if(o.x-t)>(x-o.x)then t,x=x,t end
if eU>1 or t~=o.x then aa(o,t,m)end;aa(o,x,m)o.a,o.b,o.x=n[1],n[2],x;by[#by+1]=o
end
for C,D in ipairs(cm)do F(D)end
cm=by
end
for C,D in ipairs(cm)do F(D)end
end
local function dp(p,po)bZ(p,1,po)end
local function i5(p,id,eU)if b9 then bZ(p,eU or 3,nil,id or 0.8)end end
local function fK(p,aZ)local bH,aT=1e9,-1e9
for j=2,#p,2 do bH,aT=L(bH,p[j]),N(aT,p[j])end
bH=N(bH,aZ or bH)for m=a7(bH*fN),a7(aT*fN),3 do
local y,hG=(m+1.5)/fN,{}for j=1,#p-3,2 do local i,e,o,v=p[j],p[j+1],p[j+2],p[j+3];if(e<=y)~=(v<=y)then hG[#hG+1]=i+(y-e)/(v-e)*(o-i)end end
table.sort(hG)for j=1,#hG-1,2 do local i,e=bd(hG[j]*fN),bd(hG[j+1]*fN);if e>i then Q[#Q+1]={i,m,e-i,w=3}end end
end
end
local function dJ(h,m,r,c)Q[#Q+1]={bd(h*fN),bd(m*fN),N(1,bd(r*fN)),w=N(1,bd(c*fN))}end
local function DL(c)local F,k={},#c;for j=1,k,2 do F[#F+1]=50+c[j];F[#F+1]=c[j+1]end;for j=k-1,1,-2 do if c[j]>0 then F[#F+1]=50-c[j];F[#F+1]=c[j+1]end end;return F end
local function bX(g)local D={};for j=1,#g,2 do D[j],D[j+1]=100-g[j],g[j+1]end;return D end
local function hL(h,m,l,k,mZ)local g={};k=k or 12;for f=0,k do local i=f/k*6.2832;g[#g+1]=h+jN(i)*l;g[#g+1]=m+j2(i)*(mZ or l)end;return g end
local function kt(h,m,l)dp(hL(h,m,l,8))end
local AZ=a.data(141,8,8,nil)local AL={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local uU=a.data(149,16,16,nil)function dk.parse(n)local b={}for k in tostring(n or''):gmatch('%d+')do b[#b+1]=tonumber(k)end
for f,g in ipairs(dk.PARTS)do b[f]=N(1,L(g[2],b[f]or 1))end
return b
end
local uO={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local rj={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function dk.random(E8,n,gr)local function l(f,k)return n and e9(n,990+f,k)or ce.rollHero(k)end
local x=E8==2
local function er(f,b)return b[l(f,#b)]end
local eN=x and er(1,{6,7,8,9,10,14,15,16,7,14})or er(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local BY=uO[gr]and l(13,4)>1 and uO[gr]or x and er(10,{1,4,3,6,4})or er(10,{1,2,3,5,6,2})local FH=rj[gr]and l(14,5)<=(gr==24 and 4 or 2)and not(x and rj[gr]==4)and rj[gr]or l(11,3)==1 and(x and er(12,{2,9,6,3,9})or er(12,{2,3,4,5,2,12}))or 1
return table.concat({x and er(2,{1,2,4,5,7,8})or l(2,8),eN,l(3,3),x and er(4,{1,2,4,4,6,5})or er(4,{1,2,3,5,6,1}),x and er(5,{2,5,1,4,2})or l(5,6),x and er(6,{1,2,5,1,4})or l(6,6),x and er(7,{1,2,3,3,4,6})or er(7,{1,2,4,5,1,6}),x and 1 or l(8,2)==1 and 1 or l(9,9),BY,FH,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
local function a5(n)local k=7;for j=1,#(n or'')do k=(k*31+n:byte(j))%99991 end;return k end
local AO={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function k8(x,be,c6)local en=b9 and 1 or 0
local gi=(be>=58 and x[3]==1)and 3 or be>=66 and 3 or x[3]local aS=AO[x[11]]if be<15 then aS={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local f6,bB,DV,aU=aS[1],aS[2],64+aS[3],75+aS[4]
local eh=AZ:get(x[1])local r=eh[7]local dK,e=x[10],x[8]local eN=uU:get(x[2])or nil
if eN and eN[2]and(dK==4 or dK==5 or dK==10 or dK==11)and not eN[1]and not eN.two then eN=uU:get(2)end
local function hY(g,Fv,id)local q={}for f,p in ipairs(Fv or{})do q[f]=bt(p,true)end
if gi==1 then dp(g,b9 and q or nil)else fK(g);if gi==2 then if b9 then bZ(g,2,q,1.2)else bZ(g,2,nil,1.2)end else for C,p in ipairs(q)do bL(p,0)end end;bL(g,en)end
end
if eN and eN[1]then hY(bt(eN[1]),eN[4])end
local gO=eN and eN[1]
if gO then fK({38,74,62,74,63,100,37,100,38,74})end
d6({bt({39,78,38.5,90,34,96},true),bt({61,78,61.5,90,66,96},true)},en)bZ({40,80,60,80,61,92,54,94,40,87,40,80},b9 and 2 or 3)local o=x[9]local eS=bt({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cn={table.unpack(eS)};cn[#cn+1],cn[#cn+2]=0,113
if gO or o~=2 and o~=6 and o~=7 then fK(cn,not gO and 96)end
local FI={48,100,52,100,54,113,46,113,48,100}if o==1 then d6({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},en);kt(52.5,107,1);i5({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dp(cn);fK({37,91,50,114,63,91,50,98,37,91});d6({{37,91,43,103,50,99,57,103,63,91}},0);dp(FI);dJ(24,103,8,1);dJ(30,96,1,9);dJ(69,96,1,9)elseif o==3 then d6({bt({36,91,42,98,50,100,58,98,64,91},true),bt({33,94,40,102,50,104,60,102,67,94},true)},en);for f=0,5 do local h=8+f*14;bL({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then bZ(cn,3,{bt({34,93,41,106,50,110,59,106,66,93},true)},-0.6);fK(bt({36,90,42,104,50,108,58,104,64,90,50,98}));bL(bt({35,92,41,105,50,109,59,105,65,92},true),en);for f=0,6 do local i=0.5+f*0.357;kt(50+jN(i)*12,91+j2(i)*9,1.3)end
elseif o==5 then bZ(cn,2,nil,0.5);fK({37,91,50,114,63,91,50,98,37,91});d6({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},en)elseif o==6 then dp(cn);dp({37,84,63,84,65,97,35,97,37,84});dJ(38,90,24,1);dJ(38,94,24,1)
elseif o==7 then dp(cn);fK({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dJ(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dJ(p,100,14,1);dJ(p,103,14,1)end;dJ(34,97,1,8);dJ(65,97,1,8)elseif o==8 then d6({{37,92,43,102,50,99,57,102,63,92}},en);dp({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dJ(33,101,3,3);dJ(64,101,3,3);dJ(43,109,14,1)
else d6({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},en);i5({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bL(bt({33,94,34,106,42,110,44,107},true),2);bL(bt({67,94,68,103,66,108},true),2);kt(66,109,2.4)end
bL(eS,en)for C,p in ipairs({-1,1})do local t=bt({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gO then fK(t)end;bL(t,en);if b9 then bL(bt({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local y0=bt(DL(eh));fK(y0,not gO and 74)local E9={50+eh[5]+0.5,eh[6],50+eh[7],eh[8],50+eh[9],eh[10],50+eh[11],eh[12],50+eh[13],eh[14],50+eh[13]-4,eh[14]-2,50+eh[11]-6,eh[12]-3,50+eh[9]-9,eh[10],50+eh[7]-5,eh[8]+3,50+eh[5]-3,eh[6]+2}
i5(bt(E9),0.85);bL(y0,en)local t=x[4]for C,p in ipairs({-1,1})do
local h=50+p*f6
local function _(...)local b={...};for j=1,#b,2 do b[j]=h+p*b[j];b[j+1]=bB+b[j+1]end;return b end
local c=t==2 and 4.2 or t==3 and 2 or t==5 and 2.6 or 3.3
local cC=t==6 and bt(_(-6.5,1.5,-2,-2.6,3,-c-0.4,7.5,-2.2),true)or t==5 and bt(_(-6.5,-0.6,-2,-c,3,-c+0.4,7,1.4),true)or bt(_(-6.5,0.8,-2.5,-c+0.3,2.5,-c,7,-0.2),true)
local dL=bt(_(-6.5,0.8,-2,c*0.75,3,c*0.7,7,t==6 and-2 or t==5 and 1.4 or-0.2),true)local xd=t==2 and 2.7 or 2.4
dp(hL(h,bB-(t==3 and 0.2 or 0.5),xd,10,L(xd,c-0.4)))if b9 then dJ(h-1.3,bB-1.9,1.1,1.1)end
bL(cC,b9 and 2 or dk.coarse and 0 or 1);if not dk.coarse then bL(dL,0)end
if b9 and t~=3 then bL(bt(_(-5,-c-1.2,1,-c-2.6,7,-c+0.2),true),0)end
if t==4 then d6({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if t==5 or be>=50 then bL(bt(_(-5,c+1.8,1,c+3.6,6,c+1.4),true),0)end
if b9 then i5(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=x[5]local b=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dp(bt(_(-8,i,0,A,8.5,H,1,A+b,-7.5,i+b)))
end
local k=x[6]local jU=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cI=DV+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local a6=k==3 and 4.5 or k==6 and 4.5 or 2.6
local EL=k==5 and bt({52.5,cI-8,53,cI-5},true)or bt({53.5,bB-2,50+a6-(k==2 and 0.6 or 0),(bB+cI)/2-1,k==6 and 51 or 52.5,cI-5,54,cI-2},true)
bL(EL,k==3 and en or 0)if k==5 then bL(hL(50,cI-2.5,4,12,3.6),0)end
bL(bt({50-jU,cI-3,50-jU-0.6,cI,50-jU+2,cI+1.2,47.5,cI+0.4,50,cI+2,52.5,cI+0.4,50+jU-2,cI+1.2,50+jU+0.6,cI,50+jU,cI-3},true),0)dp(hL(50-jU*0.52,cI+0.4,1.5,8,0.9));dp(hL(50+jU*0.52,cI+0.4,1.5,8,0.9))
i5({53,bB+4,56,cI-6,50+jU+2,cI-2,53.5,cI-3,53,bB+4},0.6,2)if b9 then d6({{49,cI+4,48.6,aU-4},{51,cI+4,51.4,aU-4}},0)end
local A=c6==1 and(x[7]==6 and 6 or 2)or c6==2 and 5 or x[7]local O,l,da=-1,-1,0
if A==2 or A==6 then O,l,da=-2.6,-2.6,1.2 elseif A==4 then O,l=0.6,-3 elseif A==5 then O,l,da=2,2,-0.6 end
if A==6 then
local D=bt({39,aU+O,50,aU-0.5,61,aU+l,57,aU+5,50,aU+7,43,aU+5});dp(D);dJ(42.5,aU+0.6,15,2)else
local ug=A==3 and 3.6 or 2
dp(bt({40,aU+O,46,aU-ug,50,aU-ug+1,54,aU-ug,60,aU+l,55,aU+da+0.7,50,aU+da+1,45,aU+da+0.7}))
bL(bt({39,aU+O,45,aU+da+0.6,50,aU+da+0.8,55,aU+da+0.6,61,aU+l},true),en)bL(bt({43.5,aU+da+(A==3 and 4 or 3),50,aU+da+(A==3 and 6 or 4.6),56.5,aU+da+(A==3 and 4 or 3)},true),0)end
if b9 and e~=4 and e~=5 and e~=8 then i5({45,aU+7,55,aU+7,53,aU+9.5,47,aU+9.5,45,aU+7},0,2)end
if A==2 and b9 then d6({bt({37,aU-5,35,aU-2,36,aU+1},true),bt({63,aU-5,65,aU-2,64,aU+1},true)},0)end
local fh=eh[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bt({50-r+0.5,50,50-r,66,34,84+fh+v*0.5,42,94+fh+v,50,97+fh+v,58,94+fh+v,66,84+fh+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aU-6,50,aU-5,39,aU-6,50-r+5,62})
hY(g,{{30,70,37,84+fh,43,93+fh+v},{42,84,46,92+fh+v},{57,84,54,93+fh+v},{70,70,63,84+fh,58,92+fh+v}})local D=hL(50,aU+1.5,9.5,12,4.6);fK(D);dp(bt({42,aU+O*0.4,50,aU-1,58,aU+l*0.4,50,aU+1.6}));bL(bt({44,aU+3.4,50,aU+4.8,56,aU+3.4},true),0)
elseif e==4 then hY(bt({43,aU+7,50,aU+5.5,57,aU+7,56,93+fh,50,99+fh,44,93+fh}),{{47,aU+8,48,96+fh},{53,aU+8,52,96+fh}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,m=50+jN(i)*p,66+j2(i)*(20+fh-f%2*5);if m>aU+3 or h<38 or h>62 then bL({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};hY(p and bX(g)or g)end end
if e==2 or e==5 or e==8 then hY(bt({50,aU-6.5,57,aU-6,64,aU-0.5,56,aU-1.5,50,aU-2.4,44,aU-1.5,36,aU-0.5,43,aU-6}),{{43,aU-2,47,aU-5},{57,aU-2,53,aU-5}})
elseif e==3 or e==9 then hY(bt({50,aU-6,57,aU-5.6,65,aU-7,70,aU-10,69,aU-4,60,aU-0.6,50,aU-2.2,40,aU-0.6,31,aU-4,30,aU-10,35,aU-7,43,aU-5.6}))end
if be>=40 then d6({bt({42.5,cI,37.5,aU-4,37,aU+1},true),bt({57.5,cI,62.5,aU-4,63,aU+1},true)},0)end
if be>=52 then d6({bt({37,33,50,31.5,63,33},true),bt({40,29,50,27.5,60,29},true)},0)end
if be>=60 then for C,p in ipairs({-1,1})do local h=50+p*(f6+8);d6({{h,bB-1,h+p*4,bB-4},{h,bB+1,h+p*4.5,bB+1},{h,bB+3,h+p*4,bB+5.5}},0)end;d6({bt({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;kt(h,cI-5+p*7%5,0.45)end
elseif f==3 then kt(62,aU-3,1.3)elseif f==4 then d6({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then d6({bt({50,84+fh,49.4,86+fh,50,88+fh},true),bt({35,71,33.6,74,35,77},true),bt({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bL({47.5,bB-9,48.6,bB-5},0);bL({52.5,bB-9,51.4,bB-5},0)end
if eN and eN[2]then
if eN[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+jN(i)*v;g[#g+1]=42+j2(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+jN(i)*25;g[#g+1]=43+j2(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+jN(i)*30,41+j2(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
hY(bt(g),q)else
local g=bt(eN[2]=='parted'and AL or eN[2]);hY(g,eN[3]);if eN.two then hY(bX(g))end
end
if eN.bun then hY(hL(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eN.crown then for p=0,8 do local i=3.5+p*0.348;hY(hL(50+jN(i)*31,36+j2(i)*31,5.6,10,4.4))end end
if eN.braid then for p=0,4 do hY(hL(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dp({76,102,84,102,84,105,76,105,76,102})end
end
if dK==2 then for C,p in ipairs({-1,1})do bL(hL(50+p*f6,bB,8.6,18),en);bL({50+p*(f6+8.6),bB-1,50+p*r,bB-3},en)end;bL(bt({50-f6+8.4,bB-1,50,bB-3,50+f6-8.4,bB-1},true),en)elseif dK==3 then for C,p in ipairs({-1,1})do local h=50+p*f6;bL({h-9,bB-6,h+9,bB-6,h+7.5,bB+6,h-7.5,bB+6,h-9,bB-6},3);dp({h-9.5,bB-7,h+9.5,bB-7,h+9,bB-4.5,h-9,bB-4.5,h-9.5,bB-7});bL({50+p*(f6+9),bB-5,50+p*r,bB-4},2)end;bL({47,bB-3.5,53,bB-3.5},2)
elseif dK==4 then local g=bt({14,31,15,14,34,2,66,1,86,13,86,31,50,25});fK(g);bZ(g,2,{bt({24,24,34,10,52,6},true),bt({60,23,68,12,76,12},true)},0.9);bL(g,en);dp(bt({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dK==5 then dp({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bt({32,12,36,3,44,1},true)});dp(bt({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dJ(25,17,50,1);dJ(25,20.5,50,1)
elseif dK==6 then
local g=bt({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});fK(g);bL(g,en);d6({bt({26,30,38,16,58,10},true),bt({18,60,20,78,34,92},true),bt({82,60,80,78,66,92},true),bt({46,94,40,104,36,108},true),bt({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;kt(50+jN(i)*34,46+j2(i)*36,1.6)end
elseif dK==7 then d6({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dK==8 then dp(hL(50-f6,bB,8.6,14,7.6));d6({{50-f6-7,bB-4,50-r,bB-12},{50-f6+6,bB-5,50+r-2,25}},2)
elseif dK==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bL({h,58,h,61},0);kt(h,64,2.6);if b9 then dJ(h-1.2,62.6,1,1)end end
elseif dK==10 then local g=bt({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});fK(g);bL(g,en);d6({bt({36,18,34,4,30,-2},true),bt({50,16,50,2},true),bt({64,18,66,4,70,-2},true)},0);bL(bt({23,20,50,16,77,20},true),en)
elseif dK==11 then dp(bt({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};fK(g);bL(g,en);kt(50,10,3);dJ(48.5,4,3,10);dJ(46,7.5,8,2.4);dp(bt({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dK==13 then for C,p in ipairs({-1,1})do dp(hL(50+p*f6,bB,9,14,7.4))end;d6({{50-f6,bB-3,50+f6,bB-3},{50-f6-8,bB-2,50-r,bB-4},{50+f6+8,bB-2,50+r,bB-4}},1)elseif dK==12 then dp(bt({58,aU+1,70,aU+6,72,aU+3,82,aU+3,81,aU+14,73,aU+14,71,aU+9,58,aU+3.5}));dJ(74,aU+3.4,6,1);d6({bt({77,aU,80,aU-6,76,aU-12,80,aU-18},true)},0)end
end
local dV,fs={},{}function dk.draw(u,h,m,iE,xz,be,c6)ce.g=u
ce.pause(3)be=be or 30
local kk=be<15 and 10 or be>=66 and 66 or be>=60 and 60 or be>=58 and 58 or be>=52 and 52 or be>=50 and 50 or be>=40 and 40 or 30
local I=iE..':'..tostring(xz)..':'..kk..':'..(c6 or 0)
local O=dV[I]if not O then
fN,Q,b9=iE,{},iE>=0.7 and not dk.coarse
k8(dk.parse(xz),kk,c6)ce.pause(3)O={}for f,g in ipairs(Q)do
if f%60==0 then ce.pause(1)end
local e={g.w or 0}for j=1,#g do e[j+1]=V(g[j]+40,0,255)end
O[f]=string.pack('>s2',string.char(table.unpack(e)))
end
Q=nil
O=table.concat(O)dV[I]=O;fs[#fs+1]=I
if#fs>4 then dV[table.remove(fs,1)]=nil end
end
h,m=bd(h),bd(m)local ac=1
while ac<=#O do
local k=string.unpack('>I2',O,ac)local eE=ac+2
ac=eE+k
local r=O:byte(eE)if r>0 then local i,e,o=O:byte(eE+1,eE+3);ce.cut(h+i-40,m+e-40,o-40,r)
else
local b,D={O:byte(eE+1,ac-1)},m+ce.oy-40
for j=1,#b,2 do b[j],b[j+1]=b[j]+h-40,b[j+1]+D end
ce.g:polyline(b)end
end
end
function dk.forget()dV,fs={},{}end
dk.hash=a5
dk.dice=ce.rollHero
function dk.seed(k)c2=k%2147483647+1 end
function dk.hero(u,h,m,iE,c,c6)
c=c or a.st.hero
dk.draw(u,h,m,iE,c.look,c.age or a.Hero.age(),c6)end
function dk.who(u,h,m,iE,g,c6)if not g.look then g.look=dk.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dk.draw(u,h,m,iE,g.look,g.age or 30,c6)end
end
do
local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aO,b_,k4,oK=480,800,16,86,706
local nh=700
local wL={}local function sD(k)local x=wL[k]if not x then
local ag=ctx and ctx.fonts
local ad,y=pcall(function()return ag:size(k)end)
x=ad and y or ag and ag.small
wL[k]=x
end
return x
end
s.font=sD
local function hb(n,k)local x=sD(k);return x and x.measure and x:measure(n)or#n*k//2 end
s.width=hb
local u
local function at(h,m,n,k)u:text(h,m,n,{font=sD(k)})end
s.text=at
local function cV(h,m,r,c)u:rect(h,m,r,c,{fill=true})end
s.fill=cV
function s.round(h,m,r,c,l)l=l or 8
if l*2>c then l=c//2 end
local p=l*3//10
u:polyline({h+l,m,h+r-l,m,h+r-p,m+p,h+r,m+l,h+r,m+c-l,h+r-p,m+c-p,h+r-l,m+c,h+l,m+c,h+p,m+c-p,h,m+c-l,h,m+l,h+p,m+p,h+l,m})end
local function li(h,m,r,c,l)l=l or 8
u:polyline({h+l-2,m+c+1,h+r-l+2,m+c+1,h+r-l,m+c+2,h+l,m+c+2})
end
function s.paper(h,m,r,c)u:rect(h,m,r,c,{fill=true,color=0})end
local oF,ne={},0
local function j9(n,k,r)local I=k..':'..r..':'..n
local F=oF[I]if F then return F end
F={}for kJ in(n..'\n'):gmatch('(.-)\n')do
local aD=''for f_ in kJ:gmatch('%S+')do
local fY=aD==''and f_ or aD..' '..f_
if aD~=''and hb(fY,k)>r then F[#F+1]=aD;aD=f_ else aD=fY end
end
F[#F+1]=aD
end
if ne>=96 then oF,ne={},0 end
ne=ne+1
oF[I]=F
return F
end
s.wrap=j9
a.on('begin',function()s.hits={}end);a.on('load',function()s.hits={}end)
s.TIGHT=3000
function s.lean(ai)if ai=='map'and a.TownArt then a.TownArt.forget()elseif ai=='place'and a.Map then a.Map.forget()end
if ai~='house'and ai~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.memKB()<s.TIGHT-150 then return end
if ai~='map'and a.Map then a.Map.forget()end
if ai~='place'and a.TownArt then a.TownArt.forget()end
a.collect()end
function s.pad(e,gA,dt,gG)gA=math.max(0,gA)if dt()>gA then gG(gA)end
e[#e+1]={'img',282,function(u,h,m,r)local K=dt()
s.round(h,m,r,48);s.mid(h,r,m+9,a.money(K*100),26,true)local function I(o,l,Dg,aR,a4)s.btn(h+o*90,m+58+l*56,Dg,46,aR,a4)end
local function aa(k,xR)return function()local y=dt();gG(y>(gA-k)//xR and gA or y*xR+k)end end
for k=1,9 do I((k-1)%3,(k-1)//3,84,tostring(k),aa(k,10))end
I(0,3,84,'0',aa(0,10));I(1,3,84,'00',aa(0,100));I(2,3,84,d(-761),function()gG(dt()//10)end)I(3,0,178,d(-762),function()gG(gA)end);I(3,1,178,d(-763),function()gG(gA//2)end)I(3,2,178,d(-764),function()gG(gA//10)end);I(3,3,178,d(-765),function()gG(0)end)
end}end
function s.tabs(cW,bP,bC)return{'img',48,function(u,h,m,r)local dO=(r-(#cW-1)*4)//#cW
for f,n in ipairs(cW)do s.btn(h+(f-1)*(dO+4),m,dO,40,n,function()s.page=1;bC(f)end,false,bP==f)end
end}end
local lJ=0
function s.sum(bO,at,gA,aR,a4)lJ=0;s.go('sum',{bO,at,gA,aR,a4})end
s.screens.sum=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return lJ end,function(y)lJ=y end)e[#e+1]={'b',i[4]..' '..a.money(lJ*100),function()local k=lJ*100
s.back();lJ=0
local l=i[5](k)if type(l)=='string'then a.note(l)end
a.save()end,nil,lJ<1 and d(-766)or nil}return e
end
function s.ask(bO,at,aR,a4,cu,Eh)s.go('ask',{bO,at,aR,a4,cu,Eh})end
function s.go(ai,cu)
local e0=s.stack[#s.stack]if e0 then e0.page=s.page end
s.stack[#s.stack+1]={ai,cu};s.page=1;oF,ne={},0;s.lean(ai)end
function s.link(ai)return function()s.go(ai)end
end
function s.back()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;oF,ne={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
function s.home(ai,cu)s.stack={};s.go(ai or'town',cu)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dB(h,m,r,c,a4)s.hits[#s.hits+1]={h,m,r,c,a4}end
s.hit=dB
local function fW(e)local M=e[1]
if M=='h'then e.lines=j9(e[2],26,J-2*b_);return#e.lines*32+8
elseif M=='t'then e.lines=j9(e[2],20,J-2*b_);return#e.lines*26+6
elseif M=='note'then e.lines=j9(e[2],20,J-2*b_-20);return#e.lines*26+22
elseif M=='s'then e.lines=j9(e[2],16,J-2*b_);return#e.lines*21+4
elseif M=='r'then
e.up=hb(e[2],20)>162
e.lines=j9(tostring(e[3]or''),20,J-2*b_-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=hb(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eQ=e[4]and hb(e[4],16)+14 or 0
e.lines=j9(e[2],20,J-2*b_-24-eQ)e.why=e[5]and j9(e[5],16,J-2*b_-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function Cg(e,m)local M=e[1]if M=='h'then
for j,aD in ipairs(e.lines)do at(b_,m+(j-1)*32,aD,26)end
elseif M=='t'then
for j,aD in ipairs(e.lines)do at(b_,m+(j-1)*26,aD,20)end
elseif M=='note'then
local c=#e.lines*26+12
s.round(b_,m,J-2*b_,c,6);cV(b_+5,m+6,3,c-12)for j,aD in ipairs(e.lines)do at(b_+16,m+6+(j-1)*26,aD,20)end
elseif M=='s'then
for j,aD in ipairs(e.lines)do at(b_,m+(j-1)*21,aD,16)end
elseif M=='r'then
at(b_,m,e[2],20)if e.up then m=m+26 end
for j,aD in ipairs(e.lines)do at(b_+170,m+(j-1)*26,aD,20)end
elseif M=='bar'then
local y=a.clamp(e[3],0,100)at(b_,m,e[2],20)if e.up then m=m+28 end
s.round(b_+170,m+5,222,16,5)if y>0 then cV(b_+173,m+8,math.max(2,y*216//100),10)end
at(b_+402,m,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local h9=tostring(e[6]or e[3])at(b_,m,e[2],20)s.bold(J-b_-hb(h9,20),m-1,h9,20)s.scale(b_+12,m+30,J-2*b_-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local c=#e.lines*26+16
local dq=e[5]~=nil
if dq then u:line(b_+8,m+c-1,J-b_-8,m+c-1)else s.round(b_,m,J-2*b_,c);li(b_,m,J-2*b_,c)end
for j,aD in ipairs(e.lines)do at(b_+12,m+8+(j-1)*26,aD,20)end
if e[4]then at(J-b_-10-hb(e[4],16),m+11,e[4],16)end
if e.why then for j,aD in ipairs(e.why)do at(b_+12,m+c+2+(j-1)*21,aD,16)end end
if not dq and e[3]then dB(b_,m,J-2*b_,c,e[3])end
elseif M=='g'then
local bh=(J-2*b_-12)//2
for k=2,#e do
local h,bl=b_+(k%2)*(bh+12),m+(k-2)//2*52
s.round(h,bl,bh,44);li(h,bl,bh,44)if e[k][3]then s.round(h+3,bl+3,bh-6,38,6);cV(h+10,bl+18,8,8)end
local n=e[k][1]local dM=hb(n,20)>bh-16 and 16 or 20
at(h+(bh-hb(n,dM))//2,bl+(dM==20 and 10 or 13),n,dM)dB(h,bl,bh,44,e[k][2])end
elseif M=='img'then e[3](u,b_,m,J-2*b_,e[2])end
end
local function iX(h,m,n,k)at(h,m,n,k);at(h+1,m,n,k)end
s.bold=iX
function s.scale(h,m,r,j,k,d3,eB,gG)if k<2 then return end
local ac=h+(r-1)*(a.clamp(j,1,k)-1)//(k-1)if ac>h then cV(h,m+12,ac-h,5)end
u:rect(h,m+12,r,5)local kF=k>21 and 21 or k
for f=1,kF do local b=h+(r-1)*(f-1)//(kF-1);u:line(b,m+19,b,m+24)end
cV(ac-9,m,19,29);s.paper(ac-7,m+2,15,25)for f=-3,3,3 do u:line(ac+f,m+7,ac+f,m+21)end
at(h-4,m+30,d3,16);at(h+r+4-hb(eB,16),m+30,eB,16)local d8=math.max(0,h-14)dB(d8,m-8,math.min(479,h+r+14)-d8,52,function(cv)gG(a.clamp(((cv-h)*(k-1)+(r-1)//2)//(r-1)+1,1,k))end)
end
local function da(h,r,m,n,k,hn)local qT=h+(r-hb(n,k))//2;if hn then iX(qT,m,n,k)else at(qT,m,n,k)end end
s.mid=da
function s.btn(h,m,r,c,aR,a4,hn,bm)s.round(h,m,r,c)if bm then cV(h+8,m+c-5,r-16,3)else li(h,m,r,c)end
if hn then s.round(h+3,m+3,r-6,c-6,6)end
local dM=hb(aR,20)>r-12 and 16 or 20
da(h,r,m+(c-dM)//2-3,aR,dM,hn or bm)if a4 then dB(h,m,r,c,a4)end
end
s.foot=li
local function tB(h,m,c)local g,bX={},false
for f=0,c do
local r=(c//2-math.abs(f-c//2))*3//2
local i,e=h,h+r
if bX then i,e=e,i end;bX=not bX
g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f
end
u:polyline(g)end
local function pf(h,m,bo)local v=bo and-1 or 1
for p=0,1 do u:polyline({h-v*4+p,m-8,h+v*4+p,m,h-v*4+p,m+8})end
end
s.chevron=pf
local l8={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bi()local q=a.st
local c=q and q.hero
local ax=s.stack[#s.stack]if s.plain[ax[1]]then return end
if not c or s.bare[ax[1]]then
iX(b_,8,'Life17',20)
u:line(0,38,J,38)if#s.stack>1 then
s.btn(b_,738,140,48,d(-772),function()s.back()end)end
return
end
iX(8,7,a.clock(),20)iX(78,7,a.money(c.cash),20)local h=J-8
local bW=h
for C,y in ipairs{{d(-773),c.mood,25},{d(-774),c.food,25},{d(-775),c.energy,25},{d(-776),c.health,35}}do
local n=y[1]..' '..y[2]local fp=y[2]<y[3]local r=hb(n,17)h=h-r
if fp then iX(h,9,n,17);u:rect(h-4,5,r+8,26)else at(h,9,n,17)end
h=h-12
end
if s.screens.body and ax[1]~='body'then dB(h,0,bW-h,34,s.link('body'))end
u:line(0,34,J,34);u:line(0,35,J,35)
local nD=#s.stack>1
if nD then
pf(22,57,true)dB(0,36,60,44,function()s.back()end)else
for f=0,2 do cV(14,47+f*9,32,4)end
dB(0,36,60,44,s.link('menu'))end
cV(60,36,2,44)iX(70,39,a.weekdayName(),17)at(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)
cV(198,36,2,44)local S=c.job
local mE=a.Hero.post(c)or d(-777)mE=a.cap(mE)local Dm=a.Town.name(a.Hero.town())if hb(mE,17)>138 then mE=j9(mE,17,138)[1]end
iX(208,39,mE,17);at(208,58,Dm,16)dB(200,36,150,44,function()s.home('deals');s.go('work')end)
for j=1,2 do
local a6=352+(j-1)*64
cV(a6,36,2,44)for f=1,j do tB(a6+33-j*7+(f-1)*13,41,14)end
da(a6,64,59,j==1 and d(-778)or d(-779),16,true)dB(a6,36,64,44,function()a.Day.live(j==1 and 1 or 7)end)end
u:line(0,80,J,80);u:line(0,81,J,81)
u:line(0,oK-1,J,oK-1)local kO=s.stack[1][1]for j,b3 in ipairs(l8)do
local a6=(j-1)*96
local bm=kO==b3[1]if bm then cV(a6+8,oK,80,6)end
da(a6,96,774,a.T(b3[2]),16,bm)dB(a6,oK,96,94,function()s.home(b3[1])end)end
if s.pages>1 then
local m,dO=656,150
s.round(b_,m,dO,42);pf(b_+22,m+21,true);da(b_+20,dO-20,m+10,d(-780),20)dB(b_,m,dO,42,function()s.page=(s.page-2)%s.pages+1 end)da(0,J,m+10,s.page..' / '..s.pages,20)s.round(J-b_-dO,m,dO,42);li(J-b_-dO,m,dO,42);pf(J-b_-22,m+21);da(J-b_-dO,dO-20,m+10,d(-781),20)
dB(J-b_-dO,m,dO,42,function()s.page=s.page%s.pages+1 end)end
end
local function za(jJ,li)local g1,ba,fc={{}},1,0
for k,e in ipairs(jJ)do
e.tall=e.tall or fW(e)local eg=jJ[k+1]local bU=e.tall+((e[1]=='h'or e[1]=='s'and eg and eg[1]=='b')and eg and(eg.tall or fW(eg))or 0)
if e.keep then
for B=k+1,k+e.keep do
local aI=jJ[B]aI.tall=aI.tall or fW(aI)bU=bU+aI.tall
end
end
if fc>0 and fc+bU>li-k4 then ba=ba+1;g1[ba]={};fc=0 end
if not(e[1]=='gap'and fc==0)then
g1[ba][#g1[ba]+1]=e
fc=fc+e.tall
end
end
return g1
end
function s.draw(rZ)u=rZ
s.hits={}u:clear(0)local ax=s.stack[#s.stack]if not ax then return end
if a.st and a.st.hero and not s.bare[ax[1]]and not s.plain[ax[1]]then
for j,b3 in ipairs(l8)do a.Map.pic(u,b3[1],(j-1)*96+48,743)end
end
if s.busy then bi();da(0,J,380,s.busy,22,true);s.hits={};return end
local jJ=s.screens[ax[1]](ax[2])or{}local bc=a.saveError and d(-782)or a.said
if bc and(ax[1]=='start'or ax[1]=='hero'or not(jJ[1]and jJ[1][1]=='img'))then table.insert(jJ,2,{'note',bc})end
local o2=not(a.st and a.st.hero)or s.bare[ax[1]]local g1=za(jJ,o2 and 730+k4-46 or 700)if#g1>1 and not o2 then g1=za(jJ,650)end
s.pages=#g1
if s.page>s.pages then s.page=s.pages end
if o2 and s.pages>1 then
local fT=s.page<s.pages and d(-781)or d(-783)
s.btn(J-b_-140,738,140,48,fT,function()s.page=s.page%s.pages+1 end,true)end
bi()local Bz=s.hits
s.hits={}local m=o2 and 46 or k4
for C,e in ipairs(g1[s.page])do Cg(e,m);m=m+e.tall end
for C,c in ipairs(Bz)do s.hits[#s.hits+1]=c end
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
function s.swipe(az,y)local bx=math.abs(az)+math.abs(y)local ax=s.stack[#s.stack]if bx>30 and ax and ax[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(az,y);return true end
if bx>90 and s.pages>1 then
local v=(math.abs(az)>math.abs(y)and az or y)<0 and 1 or-1
s.page=a.clamp(s.page+v,1,s.pages)return true
end
return false
end
function s.key(f)if f=='back'then return s.back()end
local ax=s.stack[#s.stack]if ax and ax[1]=='map'and a.Map and not a.Map.big then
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
local eH={lines={},peak=0,at=''}a.Log=eH
local kb,rl,AI='simlog.txt',60,40
local e0,gH,ul,zc=nil,0,false,false
local function ax()local b=s.stack[#s.stack];return b and b[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function aD(at)local O=eH.lines
O[#O+1]='d'..Y()..' '..ax()..' '..a.memKB()..'KB '..at
if#O>rl then table.remove(O,1)end
end
function eH.text()local c=a.st and a.st.hero
local f8='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' mem '..a.memKB()..'KB peak '..eH.peak..'KB ('..eH.at..')'
..(c and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#c.pp)or'')return f8..'\n== this session\n'..table.concat(eH.lines,'\n')..(e0 and('\n== the session before\n'..e0)or'')..'\n'end
function eH.keep()if not(zc and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(kb,eH.text())end)end
local xp,j_=nil,0
function eH.err(cZ,t,ic)if tostring(t)==xp then j_=j_+1;if j_==10 or j_==100 then aD('  the same again x'..j_)end;return end
xp,j_=tostring(t),0
aD('ERROR '..cZ..': '..tostring(t))
if ic then for b in tostring(ic):gmatch('[^\n]+')do if b:find('%.lua:%d')then aD('  '..b:gsub('^%s+',''):sub(1,120))end end end
eH.keep()end
function eH.note(at)aD(at)end
local ic
local function CN(t)ic=debug and debug.traceback and debug.traceback(tostring(t),2)or nil;return t end
function eH.call(cZ,a4,...)ic=nil
local ad,t
if xpcall then ad,t=xpcall(a4,CN,...)else ad,t=pcall(a4,...)end
if not ad then eH.err(cZ,t,ic)end
return ad,t
end
local lq=s.lean
function s.lean(ai)lq(ai)local pV=a.memKB()if pV>eH.peak then eH.peak,eH.at=pV,ai end
aD('> '..ai)gH=gH+1
if pV>=s.TIGHT and not ul then ul=true;aD('MEMORY near the end');eH.keep()elseif pV<s.TIGHT-200 then ul=false end
if gH%12==0 then eH.keep()end
end
function eH.start()local ad,n=pcall(function()return ctx.storage:read(kb)end)
if ad and type(n)=='string'then
local by=n:match('== this session\n(.-)\n== the session before')or n:match('== this session\n(.*)$')or''local Q={}for O in by:gmatch('[^\n]+')do Q[#Q+1]=O end
while#Q>AI do table.remove(Q,1)end
local eC=Q[#Q]or''
local f8=n:match('^[^\n]*')or''e0=f8..'\n'..table.concat(Q,'\n')..(eC:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')end
zc=true
aD('START '..a.ver)eH.keep()end
function eH.leave()aD('LEAVE');eH.keep()end
a.on('begin',function()aD('NEW LIFE year '..a.year())end)a.on('load',function()aD('LOADED')end)s.screens.log=function()local e={{'h',d(-784)},{'t',d(-785)}}
for O in eH.text():gmatch('[^\n]+')do e[#e+1]={'s',O}end
return e
end
end
do
local a=Sim
local ce={pause=function()end}local a7,L,N=math.floor,math.min,math.max
local function bd(y)return a7(y+0.5)end
local ap={out={},lod=0}a.Iso=ap
local iT,gM=16,30
local gP={}local gb,kg,f3,kh,jE={},0,0,479,799
local eW,kA,gD,jW=40,25,240,190
local vV,jK=0,0
local l_=(1<<gM)-1
function ap.begin(d8,bH,bW,aT,r,c,a9,bp)kg,f3,kh,jE=d8,bH,bW,aT
eW,kA,gD,jW=r,c,a9,bp
local k=(aT-bH+1)*iT
gb=table.create and table.create(k,1)or{}gP=table.create and table.create(k,1)or{}for f=0,k do gb[f],gP[f]=0,0 end
ap.out={}end
function ap.at(az,y)vV,jK=az,y end
local function _(az,y,H)az,y=az+vV,y+jK;return gD+(az-y)*eW,jW+(az+y)*kA-(H or 0)end
ap.P=_
local fw=0
local T,aB={},{}local function aI(g,k,bl)local i,e=1e9,-1e9
local cv,bu=g[k-1],g[k]for f=1,k,2 do
local h1,g2=g[f],g[f+1]
if(bu<=bl and g2>=bl)or(g2<=bl and bu>=bl)then
local h,H=cv,h1
if bu~=g2 then h=cv+(bl-bu)*(h1-cv)/(g2-bu);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cv,bu=h1,g2
end
return i,e
end
local function eq(g)local k=#g
local d3,eB=1e9,-1e9
for f=2,k,2 do local m=g[f];if m<d3 then d3=m end;if m>eB then eB=m end end
local bH,aT=N(f3,a7(d3+0.5)),L(jE,a7(eB+0.5))if bH>aT then return end
fw=fw+(aT-bH)*3
for m=bH,aT do T[m],aB[m]=1e9,-1e9 end
local cv,bu=g[k-1],g[k]for f=1,k,2 do
local h1,g2=g[f],g[f+1]
local eu,e4,fx,f1=cv,bu,h1,g2
if e4>f1 then eu,e4,fx,f1=fx,f1,eu,e4 end
local aZ,au=-(-e4//1)|0,f1//1|0
if aZ<bH then aZ=bH end;if au>aT then au=aT end
if e4==f1 then
if aZ==au then
if fx<eu then eu,fx=fx,eu end
if eu<T[aZ]then T[aZ]=eu end;if fx>aB[aZ]then aB[aZ]=fx end
end
elseif aZ<=au then
local v=(fx-eu)/(f1-e4)local h=eu+(aZ-e4)*v
for m=aZ,au do
if h<T[m]then T[m]=h end;if h>aB[m]then aB[m]=h end
h=h+v
end
end
cv,bu=h1,g2
end
if bH<d3 then T[bH],aB[bH]=aI(g,k,d3)end
if aT>eB then T[aT],aB[aT]=aI(g,k,eB)end
local ac=(bH-f3)*iT
for m=bH,aT do
local i,e=(T[m]+0.5)//1|0,(aB[m]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local na,q_=ac+i//gM,ac+e//gM
local A,t=l_<<(i%gM)&l_,l_>>(gM-1-e%gM)if na==q_ then gb[na]=gb[na]|(A&t)else
gb[na]=gb[na]|A
for r=na+1,q_-1 do gb[r]=l_ end
gb[q_]=gb[q_]|t
end
end
ac=ac+iT
end
end
ap.mark=eq
local bP
local function aa(h,m)local k=#bP
if k>=112 then local aZ=bP;bP={aZ[k-1],aZ[k]};k=2;ap.out[#ap.out+1]=bP end
bP[k+1]=h;bP[k+2]=m
end
local d6=0
local function eE(h,m)bP={h,m};ap.out[#ap.out+1]=bP;d6=d6+1;if d6>=150 then d6=0;ce.pause(1)end end
local function db(h,m)local k=#bP;if bP[k-1]~=h or bP[k]~=m then aa(h,m)end end
local function ae(g)if fw>2500 then fw=0;ce.pause(8)end
local gb,gP,kg,f3,kh,jE=gb,gP,kg,f3,kh,jE
local bm=false
local fx,f1=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local eu,e4=fx,f1
fx,f1=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local cF,c8=fx-eu,f1-e4
local k,A=cF<0 and-cF or cF,c8<0 and-c8 or c8
if A>k then k=A end
fw=fw+k+2
local qp=f==3 and 0 or 1
if e4<f3 and f1<f3 or e4>jE and f1>jE or eu<kg and fx<kg or eu>kh and fx>kh then
bm=false
elseif eu<kg or fx<kg or eu>kh or fx>kh or e4<f3 or f1<f3 or e4>jE or f1>jE then
local dc,di=k>0 and cF/k or 0,k>0 and c8/k or 0
local hX,gZ=eu,e4
for p=qp,k do
local h,m=(eu+dc*p+0.5)//1|0,(e4+di*p+0.5)//1|0
local r,jI=0,0
local c2=h>=kg and h<=kh and m>=f3 and m<=jE
if c2 then r=(m-f3)*iT+h//gM;jI=1<<(h%gM);c2=gb[r]&jI==0 end
if c2 then
if not bm then eE(h,m);bm=true end
gP[r]=gP[r]|jI
elseif bm then db(hX,gZ);bm=false end
hX,gZ=h,m
end
elseif cF==0 then
local b6=c8<0 and-1 or 1
local jI,so=1<<(eu%gM),b6*iT
local r=(e4+b6*qp-f3)*iT+eu//gM
for p=qp,k do
if gb[r]&jI==0 then
if not bm then eE(eu,e4+b6*p);bm=true end
gP[r]=gP[r]|jI
elseif bm then db(eu,e4+b6*(p-1));bm=false end
r=r+so
end
else
local dc,di=cF/k,c8/k
local an,hQ=eu+0.5,e4-f3+0.5
for p=qp,k do
local h,m=(an+dc*p)//1|0,(hQ+di*p)//1|0
local r,jI=m*iT+h//gM,1<<(h%gM)if gb[r]&jI==0 then
if not bm then eE(h,m+f3);bm=true end
gP[r]=gP[r]|jI
elseif bm then db((an+dc*(p-1))//1|0,((hQ+di*(p-1))//1|0)+f3);bm=false end
end
end
if bm then db(fx,f1)end
end
end
ap.path=ae
local function aD(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
ae(g)end
ap.line=aD
local function fe(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
eq(g)end
ap.cover=fe
local function i5(b0,b8,a6,a3,a9,bp,cF,c8,b6)if ap.lod>0 then b6=b6+ap.lod end
local d2=N(math.abs(a6-b0),math.abs(a3-b8),math.abs(a9-cF))
local k=a7(d2/b6)if k<1 then return end
local g,bX={},false
for f=1,k do
local b=f/(k+1)local bW,aT,cr,cs=b0+(a6-b0)*b,b8+(a3-b8)*b,cF+(a9-cF)*b,c8+(bp-c8)*b
if bX then bW,aT,cr,cs=cr,cs,bW,aT end
bX=not bX
g[#g+1]=bW;g[#g+1]=aT;g[#g+1]=cr;g[#g+1]=cs
end
ae(g)end
ap.hatch=i5
local function lD(i,e,o,v,b6)local b0,b8=_(i[1],i[2],i[3]);local a6,a3=_(e[1],e[2],e[3]);local a9,bp=_(o[1],o[2],o[3]);local cF,c8=_(v[1],v[2],v[3])i5(b0,b8,a6,a3,a9,bp,cF,c8,b6)end
local function Gh(b0,b8,a6,a3,H,c,k,r)
local g={}local d2=a6-b0
for f=1,k do
local o=b0+d2*f/(k+1)-r/2
for p=0,r-1 do
local h=o+p
local m=b8+(a3-b8)*(h-b0)/d2-H
local i,e=m,m-c
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=b8+(a3-b8)*(h-b0)/d2-H end
end
if#g>=4 then ae(g)end
end
local function cY(aW,bS,aJ,aX,fM,dU,D)D=D or{}local hX,gZ=_(aW,aX,fM);local g_,cH=_(aJ,aX,fM);local gF,mZ=_(aJ,bS,fM)local c=dU-fM
local x=D.fl or 1
local sy=c/x
local Gd=N(2,L(D.wh or 5,a7(sy*0.5)))if(D.nl or 0)>0 then for f=0,x-1 do Gh(hX,gZ,g_,cH,f*sy+sy*0.32,Gd,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then i5(g_,cH,gF,mZ,gF,mZ-c,g_,cH-c,D.dark or 3)end
aD({aW,aX,fM,aJ,aX,fM,aJ,bS,fM,aJ,bS,dU,aJ,aX,dU,aJ,aX,fM,aJ,aX,dU,aW,aX,dU,aW,aX,fM})fe({aW,aX,fM,aJ,aX,fM,aJ,bS,fM,aJ,bS,dU,aJ,aX,dU,aW,aX,dU})end
ap.walls=cY
local function it(aW,bS,aJ,aX,H,fF)
fF=fF or 0.06
aD({aW,aX,H,aW,bS,H,aJ,bS,H,aJ,aX,H,aW,aX,H})if fF>0 then aD({aW+fF,aX-fF,H,aW+fF,bS+fF,H,aJ-fF,bS+fF,H,aJ-fF,aX-fF,H,aW+fF,aX-fF,H})end
fe({aW,aX,H,aW,bS,H,aJ,bS,H,aJ,aX,H})end
ap.flat=it
local function hR(aW,bS,aJ,aX,H,l,rO,b6)
local t=0.035
aW,bS,aJ,aX=aW-t,bS-t,aJ+t,aX+t
b6=b6 or 3
if rO=='v'then
local A=(aW+aJ)/2
lD({aJ,aX,H},{aJ,bS,H},{A,bS,H+l},{A,aX,H+l},N(2,b6-1))aD({aW,aX,H,aJ,aX,H,A,aX,H+l,aW,aX,H,A,aX,H+l,A,bS,H+l,aJ,bS,H,aJ,aX,H})fe({aW,aX,H,aJ,aX,H,aJ,bS,H,A,bS,H+l,A,aX,H+l})
else
local A=(bS+aX)/2
lD({aW,aX,H},{aJ,aX,H},{aJ,A,H+l},{aW,A,H+l},b6+2)lD({aJ,aX,H},{aJ,bS,H},{aJ,A,H+l},{aJ,A,H+l},2)aD({aJ,bS,H,aJ,aX,H,aJ,A,H+l,aJ,bS,H,aJ,aX,H,aW,aX,H,aW,A,H+l,aJ,A,H+l})fe({aW,aX,H,aJ,aX,H,aJ,bS,H,aJ,A,H+l,aW,A,H+l})
end
end
ap.gable=hR
local function f9(aW,bS,aJ,aX,H,l,b6)local t=0.035
aW,bS,aJ,aX=aW-t,bS-t,aJ+t,aX+t
local mo,mp=aJ-aW,aX-bS
local i,e,o,v
if mo>=mp then i,e,o,v=aW+mp/2,bS+mp/2,aJ-mp/2,bS+mp/2 else i,e,o,v=aW+mo/2,aX-mo/2,aW+mo/2,bS+mo/2 end
b6=b6 or 3
local qh,jX={i,e,H+l},{o,v,H+l}if mo>=mp then
lD({aW,aX,H},{aJ,aX,H},jX,qh,b6+2);lD({aJ,aX,H},{aJ,bS,H},jX,jX,2)aD({aW,aX,H,aJ,aX,H,aJ,bS,H,o,v,H+l,aJ,aX,H,o,v,H+l,i,e,H+l,aW,aX,H})fe({aW,aX,H,aJ,aX,H,aJ,bS,H,o,v,H+l,i,e,H+l})else
lD({aW,aX,H},{aJ,aX,H},qh,qh,b6+2);lD({aJ,aX,H},{aJ,bS,H},jX,qh,2)
aD({aW,aX,H,aJ,aX,H,aJ,bS,H,o,v,H+l,i,e,H+l,aJ,aX,H,i,e,H+l,aW,aX,H})fe({aW,aX,H,aJ,aX,H,aJ,bS,H,o,v,H+l,i,e,H+l})end
end
ap.hip=f9
local function ET(az,y,l,fG,fM,dU,bM,pp)local h,m=_(az,y,0)local f=kA/eW
local g={}local function vD(a9,bp,kP,aZ,au,k)for p=0,k do local i=aZ+(au-aZ)*p/k;g[#g+1]=a9+kP*math.cos(i);g[#g+1]=bp+kP*f*math.sin(i)end end
local k=l>=7 and 8 or 4
if bM=='dome'or bM=='cone'then
local p={}local c=bM=='dome'and fG or fG*2
if bM=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fG*math.cos(i);p[#p+1]=m-dU-c*math.sin(i)end
else p={h-fG-1,m-dU,h,m-dU-c,h+fG+1,m-dU}end
for B=1,L(4,a7(fG/2))do local i=B/(a7(fG/2)+1);local b=bM=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fG*i;p[#p+1]=m-dU+1;p[#p+1]=h+fG*i;p[#p+1]=m-dU-c*b;p[#p+1]=h+fG*i;p[#p+1]=m-dU+1 end
ae(p)local A={}if bM=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fG*math.cos(i);A[#A+1]=m-dU-c*math.sin(i)end else A={h-fG-1,m-dU,h,m-dU-c,h+fG+1,m-dU}end
eq(A)else
vD(h,m-dU,fG,0,2*math.pi,2*k);ae(g);eq(g);g={}end
if(pp or 2)>0 and l>=2 then
local p,bX={},false
local i=l*0.25
while i<l do
local b=i/l
local bl=(1-b*b)^0.5*f
local bW,aT,cr,cs=h+i,m-fM+l*bl,h+fG*b,m-dU+fG*bl
if bX then bW,aT,cr,cs=cr,cs,bW,aT end
bX=not bX
p[#p+1]=bW;p[#p+1]=aT;p[#p+1]=cr;p[#p+1]=cs
i=i+(pp or 2)+ap.lod
end
if#p>=4 then ae(p)end
end
g={h-fG,m-dU}vD(h,m-fM,l,math.pi,0,k)g[#g+1]=h+fG;g[#g+1]=m-dU
ae(g);eq(g)end
ap.round=ET
local function pt(az,y,l,DD)local h,m=_(az,y,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*kA/eW*math.sin(i)end
ae(g);if DD then eq(g)end
end
ap.disc=pt
local function bk(az,y,n,mr)local h,m=_(az,y,0)if mr then
local g,r={},n*0.36
for p=0,3 do
local bl=m-n+n*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bl;g[#g+1]=h-i;g[#g+1]=bl+n*0.2;g[#g+1]=h+i;g[#g+1]=bl+n*0.2
g[#g+1]=h+1;g[#g+1]=bl+n*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bl+n*0.13
end
g[#g+1]=h;g[#g+1]=m-2;g[#g+1]=h;g[#g+1]=m
ae(g);eq({h,m-n,h-r,m-2,h+r,m-2})
else
local l=n*0.36
local bp=m-n*0.62
local g,A={h,m,h,bp+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+a7(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bp+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bl=bp+l*0.75-p
local iu=N(0,l*l-(bl-bp)*(bl-bp))^0.5
local i,e=h+iu*0.1,h+iu*0.9
if a7(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bl;g[#g+1]=e;g[#g+1]=bl
p=p+2+ap.lod
end
ae(g);eq(A);eq({h-1,m,h+1,m,h+1,bp,h-1,bp})end
end
ap.tree=bk
function ap.flag(az,y,H,c)
local h,m=_(az,y,H)ae({h,m,h,m-c,h+8,m-c+1,h+8,m-c+5,h,m-c+5,h,m-c+2,h+8,m-c+3})end
function ap.cross(az,y,H,n)local h,m=_(az,y,H)ae({h,m,h,m-n,h,m-n*0.65,h-n*0.3,m-n*0.65,h+n*0.3,m-n*0.65})end
function ap.redcross(az,y,H,n)local h,m=_(az,y,H)local i=n/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=m+p;g[#g+1]=h+i-2;g[#g+1]=m+p end
ae(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=m-i+2;g[#g+1]=h+p;g[#g+1]=m+i-2 end
ae(g)g={h-i,m-i,h+i,m-i,h+i,m+i,h-i,m+i,h-i,m-i}ae(g);eq(g)end
function ap.smoke(az,y,H,n)
local h,m=_(az,y,H)local g={}for p=0,3 do
local a9,bp,l=h+3+p*n*0.9,m-3-p*n*0.55,2+p*1.3
for i=0,5 do g[#g+1]=a9-l*math.cos(i*1.05);g[#g+1]=bp-l*math.sin(i*1.05)end
end
ae(g)end
function ap.car(az,y,rH)local h,m=_(az,y,0)local f=kA/eW*(rH and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=m+i*f-p;g[#g+1]=h+e;g[#g+1]=m+e*f-p end
ae(g)ae({h-3,m-3*f-4,h-2,m-2*f-6,h+2,m+2*f-6,h+3,m+3*f-4})eq({h-5,m-5*f-4,h+5,m+5*f-4,h+5,m+5*f,h-5,m-5*f})end
local Gn,Fn,FV=string.byte,string.pack,table.unpack
local oL,cj={},{}function ap.pack(g)local k=#g
local x=oL[k]if not x then x='>'..string.rep('I2',k);oL[k]=x end
for f=1,k do
local y=math.floor(g[f]+0.5)+1024
cj[f]=y<0 and 0 or y>65535 and 65535 or y
end
return Fn(x,FV(cj,1,k))end
local Fy,FN=string.unpack,table.pack
function ap.unpack(n)local k=#n//2
local x=oL[k]if not x then x='>'..string.rep('I2',k);oL[k]=x end
local g=FN(Fy(x,n))g[k+1],g.n=nil,nil
for B=1,k do g[B]=g[B]-1024 end
return g,k
end
function ap.show(u,F)for f=1,#F do
local g,k=F[f],nil
if type(g)=='string'then g,k=ap.unpack(g)else k=#g end
if k>=4 then u:polyline(g)elseif k==2 then u:line(g[1],g[2],g[1],g[2])end
end
end
function ap.tidy(cX)cX=cX or 18
local ka=13
local fk,k=ap.out,0
for C,g in ipairs(fk)do
local d2=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
d2=d2+(i>e and i or e);if d2>=3 then break end
end
if d2>=3 then k=k+1;fk[k]=g end
end
for j=#fk,k+1,-1 do fk[j]=nil end
ap.out,gb,T,aB,bP={},{},{},{},nil
local hl={}local function cq(h,m,y)local I=(m//ka)*64+h//ka;local o=hl[I];if not o then o={};hl[I]=o end;o[#o+1]=y end
for f=1,k do local g=fk[f];cq(g[1],g[2],f);cq(g[#g-1],g[#g],-f)end
local function F4(eu,e4,fx,f1,v)if v<=2 then return true end
local tg=0
local gP=gP
local dc,di=(fx-eu)/v,(f1-e4)/v
local an,hQ=eu+0.5,e4-f3+0.5
for p=1,v-1 do
local h=(an+dc*p)//1|0
if gP[((hQ+di*p)//1|0)*iT+h//gM]>>h%gM&1==0 then tg=tg+1;if tg>1 then return false end end
end
return true
end
local function DS(h,m)local aq,cQ=nil,cX+1
local a9,bp=h//ka,m//ka
for d4=0,2 do
for ky=bp-d4,bp+d4 do for kx=a9-d4,a9+d4 do
if d4==0 or ky==bp-d4 or ky==bp+d4 or kx==a9-d4 or kx==a9+d4 then
local o=hl[ky*64+kx]if o then
for B=#o,1,-1 do
local y=o[B]local f=y<0 and-y or y
if not fk[f]then o[B]=o[#o];o[#o]=nil
else
local g=fk[f]local cv,bu=g[1],g[2]if y<0 then cv,bu=g[#g-1],g[#g]end
local v=N(math.abs(cv-h),math.abs(bu-m))if v<cQ and F4(h,m,cv,bu,v)then aq,cQ=y,v end
end
end
end
end
end end
if aq and cQ<=d4*ka then break end
end
return aq
end
local cp,lL={},0
local bP
local uj=0
local function aa(h,m)if#bP>=112 then local i,e=bP[#bP-1],bP[#bP];bP={i,e};cp[#cp+1]=bP end
if bP[#bP-1]~=h or bP[#bP]~=m then bP[#bP+1]=h;bP[#bP+1]=m end
end
for n=1,k do
if fk[n]then
bP={};cp[#cp+1]=bP
local y=n
while y do
local f=y<0 and-y or y
local g=fk[f]fk[f]=false
if y>0 then
if#bP+#g<=112 then
local k,aZ=#bP,1
if k>0 and bP[k-1]==g[1]and bP[k]==g[2]then aZ=3 end
table.move(g,aZ,#g,k+1,bP)else for B=1,#g,2 do aa(g[B],g[B+1])end end
else for B=#g-1,1,-2 do aa(g[B],g[B+1])end end
uj=uj+1;if uj%25==0 then ce.pause(8)end
y=DS(bP[#bP-1],bP[#bP])end
while lL<#cp do
lL=lL+1
cp[lL]=ap.pack(cp[lL])end
end
end
ap.out=cp
gb,gP={},{}return cp
end
end
do
local a=Sim
local ap,af,w,bV,a5=a.Iso,a.K,a.Town,a.W,a.hash
local a7,L,N=math.floor,math.min,math.max
local function bd(y)return a7(y+0.5)end
local V=a.clamp
local cY,it,hR,f9,eL,bk,aD,fe,_=ap.walls,ap.flat,ap.gable,ap.hip,ap.round,ap.tree,ap.line,ap.cover,ap.P
local ei=6
local hf,iK,rc,k4,nh,rd=40,30,240,130,526,165
local dd={cache=nil}a.TownArt=dd
local function eb(az,y,r,v,c,l,rO,tp)hR(az,y,az+r,y+v,c,l,rO);cY(az,y,az+r,y+v,0,c,{nl=tp or 2,wh=4})end
local function et(aW,bS,aJ,aX,c,CF,tp,r)it(aW,bS,aJ,aX,c);cY(aW,bS,aJ,aX,0,c,{nl=tp,fl=CF,w=r or 2})end
local function B_(aW,aX,aJ,fM,dU,k)local b={}for f=0,k-1 do
local az=aW+(aJ-aW)*(f+0.5)/k
local h,m=_(az,aX,0)for p=0,2 do local i,e=m-fM,m-dU;if p%2==1 then i,e=e,i end;b[#b+1]=h-1+p;b[#b+1]=i;b[#b+1]=h-1+p;b[#b+1]=e end
if f<k-1 then local cr,cs=_(aW+(aJ-aW)*(f+1.5)/k,aX,0);b[#b+1]=h+1;b[#b+1]=m-dU;b[#b+1]=cr-1;b[#b+1]=cs-dU;b[#b+1]=cr-1;b[#b+1]=cs-fM end
end
ap.path(b)end
local function ov(aW,bS,aJ,aX,c,l,k)hR(aW,bS,aJ,aX,c,l,'v',3)B_(aW+0.02,aX,aJ-0.02,1,c-1,k)cY(aW,bS,aJ,aX,0,c,{})aD({aW-0.04,aX+0.05,0,aJ+0.04,aX+0.05,0,aJ+0.04,bS,0})end
local function lh(aW,bS,aJ,aX)local b={}
local function es(i,e,o,v,k)for f=0,k do local p=f/k;local az,y=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do b[#b+1]=az;b[#b+1]=y;b[#b+1]=H end end end
es(aW,aX,aJ,aX,7);es(aJ,aX,aJ,bS,7)aD(b)end
local function md(aW,bS,aJ,aX,k)local b={}for f=0,k do local az=aW+(aJ-aW)*f/k;local i,e=bS,aX;if f%2==1 then i,e=e,i end;for C,r in ipairs({az,i,0,az,e,0})do b[#b+1]=r end end
aD(b)end
local function hu(y)local b={}for f=0,10 do local az=f/10;for C,r in ipairs({az,y-0.03,0,az,y+0.07,0,az,y+0.04,0,L(1,az+0.1),y+0.04,0,L(1,az+0.1),y,0,az,y,0,az,y-0.03,0})do b[#b+1]=r end end
aD(b)end
local function lQ(aW,aJ,y,c,fZ)it(aW,y-0.05,aJ,y+0.05,c,0);cY(aW,y-0.05,aJ,y+0.05,1,c,{nl=fZ,wh=3,dark=2})end
local function rN(aW,aJ,y,H)local b={}for f=0,6 do local az=aW+(aJ-aW)*f/6;for C,r in ipairs(f%2==0 and{az,y,H,az,y+0.1,H-4}or{az,y+0.1,H-4,az,y,H})do b[#b+1]=r end end
for C,r in ipairs({aJ,y+0.1,H-4,aW,y+0.1,H-4,aW,y,H,aJ,y,H})do b[#b+1]=r end
aD(b);fe({aW,y,H,aJ,y,H,aJ,y+0.1,H-4,aW,y+0.1,H-4})
end
local function nG(az,y,c)local h,m=_(az,y,0)local b={}for p=0,3 do local i,e=m+p*0.6,m+p*0.6-c;if p%2==1 then i,e=e,i end;b[#b+1]=h+p;b[#b+1]=i;b[#b+1]=h+p;b[#b+1]=e end
ap.path(b)end
local function gQ()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do ap.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};ap.path({o[1],o[2]-p,v[1],v[2]-p})end
end
local aG={}aG[1]=function(n)bk(0.86,0.86,13);bk(0.62,0.92,12)ap.flag(0.5,0.4,24,14);f9(0.14,0.2,0.86,0.58,17,8);nG(0.5,0.58,7);cY(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
aG[2]=function()ap.flag(0.42,0.42,40,10);eL(0.42,0.42,9,9,20,29,'dome')
ov(0.3,0.5,0.56,0.8,15,7,4)et(0.1,0.16,0.88,0.6,18,2,8);bk(0.85,0.85,13);bk(0.1,0.9,12);return 46
end
aG[3]=function()ap.redcross(0.42,0.34,46,13)et(0.52,0.54,0.88,0.84,13,1,3);et(0.14,0.16,0.74,0.54,36,4,6);ap.car(0.3,0.8,true);bk(0.12,0.78,11);return 56
end
aG[22]=function()ap.redcross(0.4,0.4,30,11);et(0.16,0.2,0.7,0.62,21,2,5);bk(0.84,0.7,15);bk(0.8,0.88,12);bk(0.4,0.86,10);return 40 end
aG[23]=function()eb(0.12,0.18,0.6,0.36,15,10,'u',5);bk(0.84,0.36,15);bk(0.86,0.66,14);aD({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lh(0.08,0.1,0.94,0.92);return 34 end
aG[4]=function()ap.car(0.5,0.88,true);ap.flag(0.36,0.36,24,13)it(0.16,0.18,0.76,0.66,22);nG(0.46,0.66,8)cY(0.16,0.18,0.76,0.66,18,22,{dark=1});cY(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
aG[5]=function()it(0.14,0.56,0.86,0.8,11,0);lQ(0.2,0.5,0.7,7,5);lQ(0.55,0.85,0.7,7,5)
aD({0.16,0.8,0,0.16,0.8,11});aD({0.5,0.8,0,0.5,0.8,11});aD({0.84,0.8,0,0.84,0.8,11})et(0.14,0.16,0.6,0.4,14,1,5,3);bk(0.8,0.28,14);return 24
end
aG[6]=function()lQ(0.02,0.3,0.84,9,4);lQ(0.34,0.62,0.84,9,4);lQ(0.66,0.9,0.84,10,2);hu(0.84)
local h,m=_(0.5,0.56,33)f9(0.4,0.36,0.6,0.56,40,12);ap.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});cY(0.4,0.36,0.6,0.56,14,40,{})f9(0.08,0.28,0.92,0.58,14,8);cY(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
aG[7]=function()lQ(0.3,0.62,0.8,8,0);lQ(0.64,0.86,0.8,12,1);hu(0.8);eb(0.12,0.14,0.34,0.46,13,8,'v',1);eb(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
aG[8]=function()for f=2,0,-1 do et(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
aD({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aD({0.55,0.6,34,0.55,0.6,18})
eb(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
aG[9]=function(n)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bk(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if n%2==0 then
local h,m=_(0.5,0.5,34);ap.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});eL(0.5,0.5,3,3,8,34)
else eL(0.5,0.5,4,1,8,44)end
et(0.4,0.4,0.6,0.6,8,1,0);ap.disc(0.5,0.5,17);ap.disc(0.5,0.5,24)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bk(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
aG[10]=function()
local h,m=_(0.44,0.68,13);ap.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})f9(0.16,0.22,0.74,0.66,20,9);cY(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bk(0.86,0.56,14);bk(0.6,0.88,11);return 36
end
aG[20]=function(n,cU)local c=cU>=1950 and 52 or 34;et(0.24,0.22,0.68,0.64,c,a7(c/7),5);et(0.16,0.2,0.86,0.8,8,1,7);return c+6 end
aG[11]=function()f9(0.66,0.24,0.84,0.42,42,9);cY(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})it(0.12,0.26,0.64,0.68,17);for f=0,2 do local aW,aJ=0.16+f*0.16,0.27+f*0.16;aD({aW,0.68,0,aW,0.68,11,aJ,0.68,11,aJ,0.68,0,aW,0.68,4,aJ,0.68,4,aJ,0.68,8,aW,0.68,8})end
cY(0.12,0.26,0.64,0.68,0,17,{});ap.car(0.46,0.88,true);return 54
end
aG[12]=function()ov(0.2,0.14,0.8,0.7,19,12,6);bk(0.12,0.88,11);bk(0.9,0.82,12);return 38 end
aG[13]=function(n,C,C,cn)if not cn then ap.smoke(0.2,0.2,60,8);ap.smoke(0.4,0.2,50,7)end
eL(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aW,aJ=0.08+f*0.17,0.25+f*0.17
aD({aW,0.84,14,aW,0.84,23,aJ,0.84,14,aJ,0.38,14,aW,0.38,23,aW,0.84,23})local i,e={_(aW,0.84,23)},{_(aW,0.38,23)};local o,v={_(aJ,0.38,14)},{_(aJ,0.84,14)}ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fe({aW,0.84,14,aW,0.84,23,aW,0.38,23,aJ,0.38,14,aJ,0.84,14})
end
cY(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eL(0.2,0.2,4,3,0,60);eL(0.4,0.2,4,3,0,50);lh(0.04,0.04,0.96,0.95);return 62
end
aG[14]=function()local h,m=_(0.56,0.7,0)ap.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
ap.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})ap.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});ap.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
aD({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do aD({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
eb(0.14,0.1,0.42,0.34,10,10,'v',0);eL(0.78,0.26,3,3,0,22);return 30
end
aG[15]=function(C,C,C,cn)if not cn then ap.smoke(0.74,0.6,38,9)end
eL(0.74,0.64,14,9,0,36);eL(0.3,0.72,14,9,0,34)et(0.16,0.14,0.7,0.4,20,2,6);eL(0.84,0.2,3,2,0,54);return 56
end
aG[16]=function()eL(0.48,0.48,11,13,26,40,'cone')aD({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});eL(0.48,0.48,3,3,0,26)
eb(0.1,0.16,0.26,0.24,8,6,'u',1);bk(0.84,0.82,12);bk(0.14,0.82,13);return 68
end
aG[17]=function()for C,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=_(o[1],o[2],5);ap.path({h-13,m,h+13,m,h,m-8,h,m+8});eL(o[1],o[2],15,15,0,5)end;eb(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
aG[18]=function(n)for C,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=_(o[1],o[2],0);local l=o[3]local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
ap.mark(b)end
return 18
end
aG[19]=function(n)local c=n%3==0 and 24 or 15
rN(0.18,0.68,0.64,11)if c>20 then it(0.16,0.22,0.7,0.64,c)else f9(0.16,0.22,0.7,0.64,c,8)end
if c>20 then cY(0.16,0.22,0.7,0.64,12,c,{nl=5,wh=5})end
cY(0.16,0.22,0.7,0.64,0,L(c,12),{nl=3,w=5,wh=4});if c<=20 then cY(0.16,0.22,0.7,0.64,12,c,{})end
bk(0.86,0.5,12);bk(0.5,0.9,10);return c+10
end
aG[21]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do hR(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aD({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aD({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});et(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
aG.hall=function(n)ap.flag(0.46,0.5,70,12);f9(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);ap.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})cY(0.37,0.42,0.57,0.62,10,46,{});f9(0.1,0.2,0.88,0.6,20,9)cY(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bk(0.14,0.86,11);bk(0.86,0.84,12);return 82
end
aG.flat=function(n)et(0.18,0.22,0.82,0.54,60,9,7);bk(0.3,0.8,12);bk(0.7,0.82,13);ap.car(0.5,0.94,n%2==0);return 62 end
aG.bc=function(n)et(0.3,0.24,0.66,0.58,76,12,6,3);et(0.16,0.18,0.86,0.76,9,1,8);aD({0.48,0.4,76,0.48,0.4,92});ap.car(0.5,0.94,n%2==0);return 92 end
aG.sq=function()for f=0,3 do local i=0.8+f*1.57;bk(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;ap.disc(0.5,0.5,9);ap.disc(0.5,0.5,19);return 24 end
aG.bank=function()ov(0.22,0.2,0.78,0.72,22,10,5);ap.car(0.5,0.92,true);return 40 end
aG.club=function(n)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
et(0.14,0.2,0.74,0.64,18,1,0);nG(0.42,0.64,9);bk(0.88,0.7,13);return 34
end
aG.church=function(n)bk(0.86,0.86,14);bk(0.9,0.5,13)if n%2==0 then ap.cross(0.3,0.66,56,11);eL(0.3,0.66,8,8,34,46,'dome')else ap.cross(0.3,0.66,66,10);f9(0.2,0.56,0.4,0.76,38,28,2)end
cY(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});hR(0.34,0.2,0.7,0.72,17,14,'v',3);cY(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
aG.park=function(n)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bk(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);ap.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});ap.path({h-10,m+2,h-4,m+3})ap.disc(0.52,0.56,15,true);ap.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bk(o[1],o[2],o[3])end
return 26
end
local function j8(n,qP)local Q={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(Q)do if not(qP and(f+n)%2==0 or ap.lod>0 and f%3==2)then bk(o[1],o[2],15+(n*7+f*5)%7,(n+f*3)%5<3)end end
return 26
end
local function eM(n)local c=n%3
if c==0 then md(0.1,0.1,0.9,0.9,9)elseif c==1 then local b={};for f=0,9 do local y=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,y,0,e,y,0})do b[#b+1]=r end end;aD(b)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eL(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function mY(n)local function qY(aW,bS,aJ,aX,k,pp)local b,A={aW,bS,0},{}for f=0,k do local p=f/k;local H=f%2==0 and 15-(n+f)%3*3 or 5+(n+f)%4*2;for C,r in ipairs({aW+(aJ-aW)*p,bS+(aX-bS)*p,H})do b[#b+1]=r end end
for C,r in ipairs({aJ,aX,0,aW,bS,0})do b[#b+1]=r end
aD(b)if pp then local i,e,o,v={_(aW,bS,0)},{_(aJ,aX,0)},{_(aJ,aX,8)},{_(aW,bS,8)};ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fe(b)end
for f=0,3 do local h,m=_(0.2+f*0.2,0.84+(f%2)*0.06,0);ap.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
qY(0.2,0.66,0.72,0.66,4);qY(0.72,0.66,0.72,0.2,3,true)aD({0.3,0.3,0,0.6,0.5,16});qY(0.2,0.2,0.2,0.62,3);qY(0.2,0.2,0.72,0.2,4)return 24
end
local function zV(n)for f=0,3 do local h,m=_(0.25+(f*37+n*13)%50/100,0.25+(f*23+n*29)%55/100,0);ap.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
local function j7(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.7-f*0.22+(n+f)%3*0.1,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
local function f0()aD({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aD({0.3,0.3,55,0.3,0.3,34})
cY(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do aD({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
aD({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aD({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);ap.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
local function Gj()ap.smoke(0.8,0.3,40,7);eL(0.8,0.3,3,2,0,40);hR(0.1,0.16,0.4,0.84,13,9,'v');cY(0.1,0.16,0.4,0.84,0,13,{nl=2});hR(0.42,0.4,0.72,0.84,13,9,'v');cY(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function w6(az,y,l)
local h,m=_(az,y,0)local b={h-l,m,h-l*0.6,m-l*0.5,h-l*0.3,m-l*0.45,h,m-l*0.8,h+l*0.3,m-l*0.55,h+l*0.7,m-l*0.4,h+l,m,h-l,m}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,m-2-f%3*2,i+4,m-4-f%2*2,i+3,m-1})end
ap.mark(b)end
local b7={hut=function(n,C,C,C,y)
if y==2 then bk(0.84,0.72,15,true);eb(0.16,0.2,0.44,0.4,11,10,'v',2);md(0.14,0.72,0.56,0.9,6);md(0.66,0.14,0.92,0.5,4);return 28
elseif y==3 then eb(0.4,0.3,0.46,0.36,11,10,'u',2);eb(0.12,0.62,0.22,0.22,7,6,'v',0);bk(0.84,0.84,12);lh(0.08,0.08,0.94,0.94);return 26
elseif y==4 then bk(0.2,0.3,16);bk(0.8,0.8,13,true);eb(0.4,0.36,0.3,0.3,8,8,n%2==0 and'u'or'v',1);return 24
elseif y==5 then bk(0.84,0.3,14);eb(0.2,0.2,0.46,0.4,12,10,'v',2);it(0.2,0.6,0.66,0.8,7);for f=0,3 do aD({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;aD({0.66,0.6,0,0.66,0.6,7});return 28 end
bk(0.18,0.8,13);eb(0.28,0.24,0.5,0.4,12,11,n%2==0 and'u'or'v',3);lh(0.1,0.12,0.92,0.92);return 28
end,house=function(n,C,C,C,y)if y==2 then
eL(0.3,0.34,2,2,0,30);f9(0.16,0.2,0.7,0.66,15,9);cY(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bk(0.86,0.84,13);lh(0.08,0.08,0.94,0.94);return 30
elseif y==3 then
eb(0.2,0.22,0.46,0.44,12,18,'v',2);aD({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bk(0.84,0.3,14);md(0.6,0.72,0.92,0.92,4);return 34
elseif y==4 then eb(0.52,0.5,0.34,0.32,9,9,'u',2);eb(0.14,0.16,0.34,0.34,10,9,'v',1);bk(0.8,0.26,14);bk(0.24,0.78,12);return 28 end
bk(0.84,0.72,15);eb(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);md(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(n,C,C,C,y)if y==2 then
hR(0.08,0.3,0.92,0.6,9,7,'u',6);cY(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aD({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif y==3 then et(0.16,0.24,0.8,0.6,20,2,5);cY(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bk(0.3,0.84,12);bk(0.7,0.86,11);return 26
elseif y==4 then
hR(0.2,0.22,0.74,0.62,20,10,'v');cY(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aD({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bk(0.88,0.8,11);return 32 end
for f=2,0,-1 do eb(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bk(0.36,0.84,10);bk(0.74,0.86,11);return 30
end,tenement=function(n,C,C,C,y)if y==2 then et(0.14,0.2,0.84,0.5,34,4,8);cY(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eL(0.3,0.3,2,2,34,42);eL(0.7,0.3,2,2,34,42);bk(0.5,0.8,13);return 44
elseif y==3 then
et(0.12,0.14,0.4,0.86,30,4,3);et(0.4,0.14,0.88,0.4,30,4,6);bk(0.66,0.66,14);bk(0.8,0.84,11);return 34
elseif y==4 then
hR(0.16,0.22,0.82,0.52,30,9,'u',5);cY(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bk(0.3,0.8,12);return 42 end
et(0.14,0.2,0.84,0.5,32,4,8);bk(0.3,0.76,13);bk(0.62,0.8,14);return 36
end,block=function(n,C,C,C,y)if y==2 then et(0.3,0.3,0.7,0.66,78,12,4);bk(0.84,0.8,12);bk(0.16,0.86,13);ap.car(0.5,0.95,n%2==0);return 80
elseif y==3 then et(0.06,0.3,0.94,0.54,40,6,11);bk(0.3,0.8,12);bk(0.7,0.84,13);ap.car(0.5,0.95,true);return 42 end
et(0.2,0.24,0.8,0.56,54,8,7);bk(0.84,0.8,12);bk(0.5,0.86,13);ap.car(0.5,0.95,n%2==0);return 56
end,farm=function(n)bk(0.86,0.2,13);md(0.5,0.5,0.92,0.92,7);eb(0.1,0.56,0.3,0.3,8,8,'u',1);eb(0.14,0.14,0.4,0.3,11,9,'v',2);lh(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(n)for f=0,2 do local h,m=_(0.3+f*0.2,0.86-f*0.04,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=_(0.7,0.66,0);ap.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})aD({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});aD({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
eb(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(n)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
ap.smoke(0.2,0.2,30,6);eL(0.2,0.2,3,2,0,30);hR(0.1,0.28,0.76,0.52,12,9,'u',4);cY(0.1,0.28,0.76,0.52,0,12,{nl=0});bk(0.2,0.86,13,true);return 34
end,mine=function(n)w6(0.68,0.72,17);w6(0.3,0.8,12)aD({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})aD({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})eb(0.62,0.14,0.28,0.3,14,8,'v',1);eb(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=Gj,factory=function(n,m,o,cn)return aG[13](n,m,o,cn)end,plant=function(n,m,o,cn)return aG[15](n,m,o,cn)end,market=function()return aG[21]()end,shop=function(n)return aG[19](n)end,store=function(n,m)return aG[20](n,m)end,
tavern=function(n)rN(0.2,0.62,0.62,10);f9(0.16,0.2,0.7,0.6,14,9);cY(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);ap.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bk(0.86,0.36,13);return 26 end,cafe=function(n)rN(0.18,0.7,0.66,10);it(0.16,0.22,0.72,0.64,14);cY(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do ap.disc(0.3+f*0.2,0.86,4)end;bk(0.88,0.5,12);return 24 end,
restaurant=function(n)return aG.club(n)end,inn=function(n)eb(0.56,0.5,0.32,0.34,11,9,'u',2);f9(0.12,0.16,0.6,0.46,22,9);cY(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lh(0.08,0.08,0.94,0.94);return 34 end,bank=function()return aG.bank()end,
bath=function(n)ap.smoke(0.72,0.3,30,7);eL(0.72,0.3,3,2,0,30);eb(0.14,0.24,0.5,0.42,11,9,'u',2);eL(0.8,0.74,7,7,0,8);bk(0.2,0.86,12);return 34 end,church=function(n)return aG.church(n)end,club=function(n)ap.flag(0.4,0.4,22,12);f9(0.14,0.2,0.78,0.62,16,9);nG(0.46,0.62,8);cY(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bk(0.88,0.8,13);return 34 end,
cinema=function(n)return aG.club(n)end,theatre=function()return aG[12]()end,library=function()ov(0.3,0.5,0.62,0.74,13,6,3);et(0.16,0.18,0.8,0.52,18,2,6);bk(0.86,0.84,13);bk(0.14,0.86,12);return 30 end,stadium=function()ap.disc(0.5,0.5,34);ap.disc(0.5,0.5,26);ap.disc(0.5,0.5,16)
aD({0.5,0.26,0,0.5,0.74,0});ap.flag(0.14,0.14,0,16);ap.flag(0.86,0.14,0,16);return 18
end,park=function(n)return aG.park(n)end,school=function(n)return aG[1](n)end,college=function(n)ap.smoke(0.8,0.26,34,6);eL(0.8,0.26,3,2,0,34);it(0.12,0.2,0.7,0.6,24);nG(0.42,0.6,8);cY(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bk(0.84,0.8,13);return 40 end,
university=function()return aG[2]()end,clinic=function()return aG[22]()end,hospital=function()return aG[3]()end,pharmacy=function(n)ap.redcross(0.44,0.42,22,8);f9(0.2,0.24,0.68,0.6,14,8);cY(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bk(0.86,0.6,13);bk(0.3,0.88,11);return 32 end,
townhall=function(n)return aG.hall(n)end,post=function()return aG[10]()end,police=function()return aG[4]()end,fire=function()return aG[11]()end,court=function()ap.flag(0.5,0.44,30,12);ov(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(n)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});et(0.16,0.2,0.74,0.64,24,3,6);bk(0.88,0.76,12);return 36 end,
station=function()return aG[6]()end,depot=function()return aG[5]()end,port=function(n)for f=0,3 do local h,m=_(0.2+f*0.2,0.92,0);ap.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=_(0.6,0.78,0);ap.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});ap.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});ap.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
aD({0.06,0.66,0,0.94,0.66,0});for f=0,5 do aD({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
eb(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function Cr(b,v,n)local o=bV.raw(b.cells[v])if o=='f'or o=='H'then if n%3>0 then return j8(n,n%2==0)end
elseif o=='a'then if n%3==0 then return eM(n)end
elseif n%5==0 then return j8(n,true)end
return zV(n)end
local function Ck(b,v,k)local n=a5(a.st.seed,b.id*43+k,841)%1000
local f,g=w.at(b,k)if not f then return Cr(b,v,n)end
local dF=w.stageOf(g)
if dF==1 then return f0()end
if w.condOf(g)==0 then return mY(n)end
if dF==2 then gQ()end
local x=b7[f.id]return x and x(n,a.year(),1,dF==2,f.v)or 20
end
local function Eg(b,v,j,B,nd,q3)local n=a5(a.st.seed,b.id*53+v*400+(j+9)*20+B+9,843)%1000
if nd and B-j>=7 then return j7(n)end
if q3 and n%4==0 and ap.lod==0 then return j8(n,true)end
if n%3==0 then zV(n)end
end
local function k8(b,v)ap.begin(0,k4,479,nh,hf,iK,rc,rd)local fW={}local c3=b.cells[v]local nd,q3=false,false
for p=1,6 do
local bK=bV.side(c3,p)if bK and(bV.land(bK)=='w'or bV.river(c3,bK))then nd=true end
if bK and bV.land(bK)=='f'then q3=true end
end
for K=18,-8,-1 do
for j=N(-5,K-11),L(11,K+5)do
local B=K-j
local h,m=rc+(j-B)*hf,rd+(j+B+1)*iK
if h>-hf and h<480+hf and m>k4-iK and m<nh+iK+30 then
ap.at(j,B)if j>=0 and j<ei and B>=0 and B<ei then
local k=(v-1)*ei*ei+B*ei+j+1
fW[B*ei+j+1]=Ck(b,v,k)or 10
aD({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ap.lod>1 and(j+B)%2==0)then Eg(b,v,j,B,nd,q3)end
end
end
end
ap.at(0,0)
for f=0,3 do ap.car(0.6+(b.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do aD({i,6,0,i,11,0});aD({i,0,0,i,-6,0});aD({6,i,0,11,i,0});aD({0,i,0,-6,i,0})end
return ap.tidy(),fW
end
local function op(b,v)local K=0
for k=(v-1)*36+1,v*36 do local g=b.plots[k];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return b.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function dd.stale(b,v)return not(dd.cache and dd.cache.key==op(b,v))end
local function wE(b,v)return'art'..b.id..'_'..v..'.txt'end
local function cp(b,v,o)if not(ctx and ctx.storage)then return end
local bZ={o.key,table.concat(o.tall,',')}for f=1,#o.out do bZ[#bZ+1]=table.concat((ap.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(wE(b,v),table.concat(bZ,'\n'))end)end
local function pW(b,v,I)if not(ctx and ctx.storage)then return end
local ad,n=pcall(function()return ctx.storage:read(wE(b,v))end)if not ad or type(n)~='string'or n:sub(1,#I+1)~=I..'\n'then return end
local o,k={key=I,out={},tall={}},0
for aI in n:gmatch('[^\n]+',#I+2)do
k=k+1
local g=k==1 and o.tall or{}local f=0
for y in aI:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(y))end
if k>1 then o.out[k-1]=ap.pack(g)end
end
if#o.out>0 then return o end
end
function dd.ready(b,v)local o=dd.cache
local I=op(b,v)if o and o.key==I then return o end
dd.cache=nil
o=pW(b,v,I)if not o then
local F,fW
for Dr=0,3 do ap.lod=Dr;F,fW=k8(b,v);if#F<=800 then break end end
ap.lod=0
ap.out={}for k=1,36 do fW[k]=(fW[k]or 10)//1 end
o={key=I,out=F,tall=fW}cp(b,v,o)end
dd.cache=o
return o
end
function dd.forget()dd.cache=nil end
function dd.draw(u,b,v)local o=dd.ready(b,v)ap.show(u,o.out)return o
end
function dd.spot(k)local j,B=(k-1)%ei,(k-1)//ei;return rc+(j-B)*hf,rd+(j+B+1)*iK end
function dd.touch(h,m)local fW=dd.cache and dd.cache.tall or{}for K=2*ei-2,0,-1 do
for j=N(0,K-ei+1),L(ei-1,K)do
local k=(K-j)*ei+j+1
local a9,bp=dd.spot(k)local cF=math.abs(h-a9)if cF<=hf and m<=bp+iK*(1-cF/hf)and m>=bp-N((fW[k]or 0)*(cF<hf*0.62 and 1 or 0),iK*(1-cF/hf))then return k end
end
end
end
function dd.pick(u,k)local h,m=dd.spot(k)local c=dd.cache and dd.cache.tall[k]or 20
u:polyline({h-hf+3,m,h,m-iK+3,h+hf-3,m})for p=0,3 do u:polyline({h-hf+1+p,m,h,m+iK-1-p,h+hf-1-p,m})end
local bu=N(k4+24,m-c-4)local g,bX={},false
for f=0,16 do
local r=f<=7 and f or a7((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if bX then i,e=e,i end;bX=not bX
g[#g+1]=i;g[#g+1]=bu-f;g[#g+1]=e;g[#g+1]=bu-f
end
u:rect(h-9,bu-18,19,13,{fill=true,color=0});u:polyline(g);u:rect(h-2,bu-12,5,5,{fill=true,color=0})
end
function dd.label(u,k,n,aP)local h,m=dd.spot(k)local r=a.U.width(n,16)+(aP and 14 or 10)local hX,gZ=V(h-r//2,2,478-r),m+iK-15
if gZ+20>nh then gZ=nh-20 end
u:rect(hX,gZ,r,19,{fill=true,color=0});u:rect(hX,gZ,r,19)if aP then u:rect(hX,gZ,4,19,{fill=true})end
u:text(hX+(aP and 9 or 5),gZ,n,{font=a.U.font(16)})end
end
do
local a=Sim
local bV,w,a5=a.W,a.Town,a.hash
local R={big=false}a.Map=R
local a7,N,L,vr=math.floor,math.max,math.min,math.abs
local function bd(y)return a7(y+0.5)end
local V=a.clamp
local oX,oY,AE=80,575,319
local iR,iS={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}
local Z,fH,cb={},0,0
local ce={pause=function()end}function ce.cut(h,m,r,c)Z[#Z+1]={h,m,r,c,0}end
function ce.ink(h,m,r,c)Z[#Z+1]={h,m,r,c,1}end
function ce.box(h,m,r,c)Z[#Z+1]={h,m,r,c,3}end
local function aR(h,m,n,dM)Z[#Z+1]={h,m,n,dM,2}end
local function e9(j,n,k)return a5(cb,j,n)%k+1 end
local function J(j)local o=bV.raw(j);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(j)local o=bV.raw(j);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aB(j)local o=bV.raw(j);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function c7(j)local C,m=bV.xy(j);return m<bV.h//3 and 1 or 2 end
local function C5()return false end
local cM,pw=bV.side,bV.ekey
local nk,nl=700,56
local qP=false
local function bL(as)if#as<4 then return end
fH=fH+1
Z[#Z+1]=a.Iso.pack(as)
end
local function dp(h,m,r,c)fH=fH+1;ce.ink(h,m,r,c)end
local function BX(bW,aT,cr,cs)if bW>=0 and cr>=0 and bW<=479 and cr<=479 and aT>=oX and cs>=oX and aT<=oY and cs<=oY then
return a7(bW+0.5),a7(aT+0.5),a7(cr+0.5),a7(cs+0.5)end
local lK,ot,cF,c8=0,1,cr-bW,cs-aT
for n=1,4 do
local g=n==1 and-cF or n==2 and cF or n==3 and-c8 or c8
local p=n==1 and bW or n==2 and 479-bW or n==3 and aT-oX or oY-aT
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>ot then return nil elseif l>lK then lK=l end
else if l<lK then return nil elseif l<ot then ot=l end end
end
end
return bd(bW+lK*cF),bd(aT+lK*c8),bd(bW+ot*cF),bd(aT+ot*c8)end
local function gd()return{id={},x={},y={},nb={},n=0}end
local function zR(e_,h,m)local I=h*1024+m
local y=e_.id[I]if not y then y=e_.n+1;e_.n=y;e_.id[I]=y;e_.x[y],e_.y[y],e_.nb[y]=h,m,{}end
return y
end
local function dS(e_,bW,aT,cr,cs)bW,aT,cr,cs=BX(bW,aT,cr,cs)if not bW or(bW==cr and aT==cs)then return end
local i,e=zR(e_,bW,aT),zR(e_,cr,cs)local eY=e_.nb[i]for f=1,#eY do if eY[f]==e then return end end
local bK=e_.nb[e]eY[#eY+1]=e;bK[#bK+1]=i
end
local function yh(e_,as)for f=1,#as-3,2 do dS(e_,as[f],as[f+1],as[f+2],as[f+3])end end
local function iq(e_)local F,n7={},e_.nb
local function cq(y)if#F>=nl*2 then
local h,m=F[#F-1],F[#F]bL(F);F={h,m}end
F[#F+1]=e_.x[y];F[#F+1]=e_.y[y]
end
local function dT(y)local O=n7[y]local k=#O
local r=O[k]if not r then return end
O[k]=nil
local e=n7[r]local A=#e
for f=1,A do if e[f]==y then e[f]=e[A];e[A]=nil;break end end
return r
end
local function oC(n)local q={n}F={};cq(n)while#q>0 do
local y=q[#q]local r=dT(y)
if r then q[#q+1]=r;cq(r)else
local f=#q-1
while f>0 and#n7[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cq(q[B])end
else bL(F);F={};cq(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
bL(F);F={}ce.pause(1)end
for y=1,e_.n do if#n7[y]==1 then oC(y)end end
for y=1,e_.n do while#n7[y]>0 do oC(y)end end
end
local function cd(h,m,bZ)local as,bX={},false
for f=1,#bZ do
local i,e=h+bZ[f][1],h+bZ[f][2]if bX then i,e=e,i end
bX=not bX
local k=#as
as[k+1],as[k+2],as[k+3],as[k+4]=i,m+f-1,e,m+f-1
if#as>=nl*2 then bL(as);as={e,m+f-1}end
end
bL(as)end
local function yB(l,h,m)h,m=bd(h),bd(m)local I=(h+2048)*8192+m+2048
local y=l.id[I]if not y then y=l.n+1;l.n=y;l.id[I]=y;l.x[y],l.y[y],l.nb[y]=h,m,{}end
return y
end
local function oe(l,bW,aT,cr,cs)
local i,e=yB(l,bW,aT),yB(l,cr,cs)if i==e then return end
local eY=l.nb[i]for f=1,#eY do if eY[f]==e then return end end
eY[#eY+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function oh(l,cq,us,gH)gH=gH or 3
for y=1,l.n do
if y%50==0 then ce.pause(2)end
local bK,h,m=l.nb[y],l.x[y],l.y[y]if#bK==2 then
local b0,b8=(h+l.x[bK[1]])/2,(m+l.y[bK[1]])/2
local a6,a3=(h+l.x[bK[2]])/2,(m+l.y[bK[2]])/2
local hX,gZ=b0,b8
for f=1,gH do
local b=f/gH
local cv=(1-b)*(1-b)*b0+2*b*(1-b)*h+b*b*a6
local bu=(1-b)*(1-b)*b8+2*b*(1-b)*m+b*b*a3
if f<gH and us>0 then
local c=(h*31+m*17+f*53)%7-3
cv,bu=cv+c*us/3,bu+((c*5)%7-3)*us/3
end
cq(hX,gZ,cv,bu);hX,gZ=cv,bu
end
else
for f=1,#bK do cq((h+l.x[bK[f]])/2,(m+l.y[bK[f]])/2,h,m)end
end
end
end
local function wF(as,h,m,c)local r=bd(c*0.42)local k=#as
local function g(i,e)as[k+1],as[k+2]=i,e;k=k+2 end
g(h-r,m-3);g(h-bd(r*0.35),m-3-a7(c/3));g(h-bd(r*0.72),m-3-a7(c/3))g(h-bd(r*0.2),m-3-a7(c*0.66));g(h-bd(r*0.45),m-3-a7(c*0.66));g(h,m-3-c)local bX=false
for bl=2,c,2 do
local bF=bl<=c/3 and bl/(c/3)*0.45 or bl<=c*0.67 and 0.2+(bl-c/3)/(c/3)*0.52 or 0.35+(bl-c*0.67)/(c/3)*0.65
local i,e=h,h+bd(r*bF)if bX then i,e=e,i end
bX=not bX
g(i,m-3-c+bl);g(e,m-3-c+bl)end
g(h,m-3);g(h,m)end
local function xW(as,h,m,n)local k=#as
local function g(i,e)as[k+1],as[k+2]=h+bd(i*n),m+bd(e*n);k=k+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local function kV(Q)local f=1
if qP and#Q>4 then for B=#Q,1,-1 do if B%3==2 then table.remove(Q,B)end end end
while f<=#Q do
local b,k=Q[f],Q[f+1]local as={}local bA=k and not(b[4]and k[4])and vr(k[1]-b[1])<=24 and vr(k[2]-b[2])<=5
for B=f,bA and f+1 or f do
local az=Q[B]if az[4]then xW(as,az[1],az[2],az[3]/15)else wF(as,az[1],az[2],az[3])end
end
if#as<=nl*2 then bL(as);f=f+(bA and 2 or 1)else
as={}if b[4]then xW(as,b[1],b[2],b[3]/15)else wF(as,b[1],b[2],b[3])end
bL(as);f=f+1
end
end
end
local function jT(j,h,m,l,lS,uv,dl)local function B(f,k)return e9(j,930+f+l,k)-1 end
local as={h-lS,m+l}for f=3,1,-1 do as[#as+1]=h-bd(lS*f/4)+B(f,5)-2;as[#as+1]=m+bd(l*f/4)-B(f+4,4)end
as[#as+1]=h;as[#as+1]=m
local function ir(bl)return h+(bl-m)*uv/l end
for f=1,4 do
local bl=m+bd(l*f/4)-(f<4 and B(f+8,4)or 0)local oG=bd(ir(bl))+(f<4 and B(f+12,4)-1 or 0)if dl and oG>dl(bl)then break end
as[#as+1]=oG;as[#as+1]=bl
end
bL(as)as={}local bX=false
local gF=h
for f=0,l-5,3 do
if f%9==6 then gF=gF-2 elseif f>0 then gF=gF+(f%2==0 and 1 or 2)end
gF=N(h-2,L(gF,ir(m+f)-1))local d2=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dK,bB=gF,m+f
while bB-m-f<d2 and bB<m+l and not(dl and dK+uv/l*2>dl(bB+2))do bB=bB+2;dK=dK+uv/l*1.7 end
local i,e,o,v=gF,m+f,dK,bB
if bX then i,e,o,v=o,v,i,e end
bX=not bX
local k=#as
as[k+1],as[k+2],as[k+3],as[k+4]=bd(i),bd(e),bd(o),bd(v)end
if#as>nl*2 then for f=#as,nl*2+1,-1 do as[f]=nil end end
bL(as)if l>26 then
local dc,di=h-bd(lS*0.45),m+bd(l*0.55)
bL({h-3,m+bd(l*0.2),h-5,m+bd(l*0.38),dc+3,di-2,dc+2,di+bd(l*0.2),dc-3,m+bd(l*0.9),dc+2,di+bd(l*0.2),dc+5,m+bd(l*0.86),dc+3,di-2})end
end
local function ac(h,m,as)local F={}for f=1,#as,2 do F[f]=h+as[f];F[f+1]=m+as[f+1]end
bL(F)end
local function i8(h,m,r,c)local as={}for f=0,8 do
local b=f/8
as[#as+1]=h-r+bd(2*r*b);as[#as+1]=m-bd(c*math.sin(3.14*b)*(1.12-0.24*b))end
for f=7,3,-1 do
local b=f/8
local a9,bp=h-r+2*r*b,m-c*math.sin(3.14*b)*(1.12-0.24*b)local O=c*(0.25+0.09*(f%3)+0.05*f)
local k=#as
as[k+1],as[k+2],as[k+3],as[k+4],as[k+5],as[k+6]=bd(a9),bd(bp),bd(a9+3),bd(bp+O),bd(a9),bd(bp)end
bL(as)end
local dd={}function dd.house(h,m,r,c,l,fZ)fH=fH+1;ce.cut(h,m-c,r,c)local as,bX={},false
for f=0,l do
local ix=bd(f*0.8)local i,e=h-2+ix,h+r+1-ix
if bX then i,e=e,i end
bX=not bX
local k=#as
as[k+1],as[k+2],as[k+3],as[k+4]=i,m-c-f,e,m-c-f
end
bL(as)local q5=m-a7(c*0.55)bL({h,m-c,h,m,h+r-1,m,h+r-1,m-c})for f=1,fZ or 1 do dp(h+bd(r*f/((fZ or 1)+1))-1,q5-1,2,3)end
end
local A7=a.data(165,0,14,"|v1:01|v2:02|v3:03|t1:04|t2:05|t3:06|c1:07|c2:08|c3:09|c4:0A|gh:0B|mh:0C|mt:0D|mc:0E")local function FM(ai,h,m)local v=A7:get(ai,true)local function g0(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,c=v[4]:byte(f,f+3)local O=h+g0(g)-v[1]local l=L(480,O+g0(r));O=N(0,O)if l>O then fH=fH+1;ce.cut(O,m+g0(p)-v[2],l-O,g0(c))end
end
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for f=1,#b,2 do b[f],b[f+1]=V(g0(b[f])-v[1]+h,0,479),g0(b[f+1])-v[2]+m end
bL(b)end
end
local function Ci(j,h,m,kn)local z1=J(j)local function l(f,k)return e9(j,900+f,k)-1 end
if z1==0 then
local i,e=l(1,24)-12,l(2,16)-8
ac(h+i,m-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ac(h-i,m+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if e9(j,71,30)==1 then
ac(h,m-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ac(h,m-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif z1 then
for f=-2,2 do local O=24-math.abs(f)*5+l(f+5,6);ac(h+l(f+9,8)-4,m+f*8,{-O,0,O,0})end
if C5(j)then ac(h,m,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local mV,iW=G(j),aB(j)local nB=c7(j)==1
if kn then
if mV==3 then jT(j,h-20,m-30,20,13,13);jT(j,h+21,m+4,19,13,13)elseif iW==1 then
kV({{h-27,m-8,14,not nB and l(1,3)==0},{h-14,m-19,14},{h+14,m-18,15},{h+27,m-8,13,not nB and l(2,3)==0},{h-24,m+22,14},{h+23,m+23,14}})elseif mV==2 then i8(h-18,m-12,13,9);i8(h+18,m+20,13,8)
elseif iW==2 then ac(h,m,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ac(h,m,{10,22,26,13,30,16,14,25,10,22})elseif iW==3 then kV({{h-20,m-12,13,true},{h+22,m+22,13,true}})end
return
end
if mV==3 then
local x=l(3,3)if x==0 then
local g_,cH=h+18,m-8
jT(j,h-9,m-38,48,24,25,function(bl)return bl<cH and 999 or g_-(bl-cH)*15/30 end)jT(j,g_,cH,30,15,17)elseif x==1 then
local g_,cH=h-14,m-14
jT(j,g_,cH,36,20,20)jT(j,h+14,m-34,30,13,18)bL({h+8,m+4,h+14,m-2,h+20,m+5,h+28,m+14,h+20,m+7,h+23,m+14,h+16,m+3,h+17,m+12})
else
jT(j,h,m-40,34,18,20)jT(j,h-19,m-2,26,15,14);jT(j,h+18,m,25,14,15)end
if iW==1 then kV({{h-6,m+29,12},{h+5,m+33,12},{h+30,m+22,11}})end
elseif iW==1 then
local Q={}local bZ=mV==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}
if mV==2 then i8(h-12,m-20,18,12);i8(h+17,m-16,15,10)end
for p,qw in ipairs(bZ)do
for f=1,qw[2]do
local qT=h+(f-(qw[2]+1)/2)*qw[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
Q[#Q+1]={bd(qT),m+qw[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not nB and l(p*11+f,4)==0}
end
end
kV(Q)elseif mV==2 then
i8(h+4,m-12,22,13);i8(h-16,m+8,19,12);i8(h+18,m+12,18,11)if iW==3 then kV({{h-4,m+27,12,true},{h-28,m-8,12,true}})elseif iW==2 then ac(h,m,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif iW==2 then
local function qj(gD,jW,r,c,nF,b6)local as,bX={},false
local function p(az,y)return bd(h+gD+az+y*0.45),bd(m+jW+y-az*0.22)end
local function g(az,y)local i,e=p(az,y);as[#as+1]=i;as[#as+1]=e end
g(0,0);g(r,0);g(r,c);g(0,c);g(0,0)for f=b6,(nF and r or c)-1,b6 do
local i,e=nF and f or 0,nF and 0 or f
local o,v=nF and f or r,nF and c or f
if bX then i,e,o,v=o,v,i,e end
bX=not bX
g(i,e);g(o,v)end
bL(as)end
local x=l(4,2)==0
qj(-34,-12,26,17,x,4);qj(-4,-20,30,18,not x,3);qj(-24,10,22,17,not x,99);qj(3,3,25,18,x,5)
if l(5,3)==0 then dd.house(h-18,m+20,10,6,5)else kV({{h-14,m+24,12,true},{h-33,m+8,11,true}})end
elseif iW==3 then
for f=0,4 do ac(h+({-24,4,24,-10,15})[f+1]+l(f,7)-3,m+({-10,-20,-6,12,18})[f+1]+l(f+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if l(8,3)>0 then kV({{h-18,m+26,13,true},{h+3,m+2,14,true}})end
elseif iW==4 then
for f=0,2 do
local cF,c8=h+({-8,8,-10})[f+1],m+({-16,2,20})[f+1]ac(cF,c8,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local cF,c8,n=h+({-18,12,-6,22})[f+1],m+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local as={}for C,y in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do as[#as+1]=bd(y*n)end
ac(cF,c8,as)end
end
end
local function w7(Q,h,m,aL)local F={}if aL then
for f=1,#Q do local i,e=Q[f][1],Q[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(m-e)*0.3}}end
return F
end
local function BC(g,p)local as={}for f=0,4 do
local b=f/4
as[f+1]={(1-b)^2*g[1]+2*b*(1-b)*h+b*b*p[1],(1-b)^2*g[2]+2*b*(1-b)*m+b*b*p[2]}
end
return as
end
if#Q==1 then return{{Q[1],{h,m}}}end
F[1]=BC(Q[1],Q[2])local da=F[1][3]for f=3,#Q do F[f-1]={Q[f],da}end
return F
end
local function lw(as,D)local F={}for f=1,#as do
local i,e=as[N(1,f-1)],as[L(#as,f+1)]
local kW,kX=e[1]-i[1],e[2]-i[2]local d2=N(0.1,(kW*kW+kX*kX)^0.5)F[#F+1]=as[f][1]-kX/d2*D;F[#F+1]=as[f][2]+kW/d2*D
end
return F
end
local function rH(as,eU,a4)local bo=eU/2
for f=1,#as-1 do
local b0,b8,a6,a3=as[f][1],as[f][2],as[f+1][1],as[f+1][2]
local d2=((a6-b0)^2+(a3-b8)^2)^0.5
local v=bo
while v<d2 do
local b=v/d2
a4(b0+(a6-b0)*b,b8+(a3-b8)*b,-(a3-b8)/d2,(a6-b0)/d2)v=v+eU
end
bo=v-d2
end
end
local AM=a.data(179,0,18,"|map:01|place:02|hero:03|lady:04|deals:05|journal:06|flag:07|layers:08|aim:09|peak:0A|pine:0B|sea:0C|hut:0D|lorry:0E|bus:0F|train:0G|plane:0H|call:0I")function R.pic(u,ai,h,m)local v=AM:get(ai)if not v then return end
h,m=h-v[1]-40,m-v[2]-40
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for p=1,#b,2 do
local i,e=b[p],b[p+1]b[p],b[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+m
end
u:polyline(b)end
end
local function FL(b,j,pl)
local bD,l=w.pop(b),e9(j,77,6)local ye=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'mine')>0
if not pl then return bD>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bD<200 then return'v'..(l%3+1)end
if bD<1200 then return ye and't3'or't'..(l%2+1)end
if b.id==1 then return'c4'end
return ye and l>2 and'c3'or'c'..(l%2+1)end
local function Cl(j,h,m,b,ft)local pl=b.cells[1]==j
if ft then
if pl then dp(h-4,m-4,9,9)else dp(h-2,m-2,5,5)end
return
end
FM(FL(b,j,pl),h,m)end
local oN={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}
local function kE(h,m,cq)local f=1
while f<=#oN do
local aI,k=oN[f],1
while oN[f+k]and table.concat(oN[f+k],',')==table.concat(aI,',')do k=k+1 end
for B=1,#aI,2 do cq(h+aI[B],m+f-1,aI[B+1]-aI[B]+1,k)end
f=f+k
end
end
local function CX(h,m,D9)
local bu=D9 and(m-22)or m
ce.cut(h-13,bu-21,27,30)ce.ink(h-11,bu-19,23,23)local bZ={}for f=0,8 do local r=N(1,11-a7(f*1.3));bZ[#bZ+1]={-r,r}end
cd(h,bu+4,bZ)kE(h,bu-15,ce.cut)end
local ea
local function Ch(la,dE,mO,ic)local lG,bv,hu,aD,j7=gd(),gd(),gd(),gd(),gd()
local tI,tH,hy=gd(),gd(),{}local bE,kn={},{}local fj=bV.net()local function au(e_)return function(i,e,o,v)dS(e_,i,e,o,v)end end
local a9,bp=bV.xy(la)local qe=V(a9*80+bp%2*40,200,bV.w*80-240)bp=V(bp,3,bV.h-4)
ea={}for j=1,bV.w*bV.h do
local i,e=bV.xy(j)local h,m=240+i*80+e%2*40-qe,AE+(e-bp)*69
if h>=0 and h<480 and m>=107 and m<=530 then ea[#ea+1]={h,m,j}end
end
for f=1,#ea do
local h,m,j=ea[f][1],ea[f][2],ea[f][3]local hv,qu={},{}for v=1,6 do
local B,t=cM(j,v),v%6+1
local I=B and pw(j,B)local bW,aT,cr,cs=h+iR[v],m+iS[v],h+iR[t],m+iS[t]if B and not bE[I]then
bE[I]=true
if bV.river(j,B)then oe(tI,bW,aT,cr,cs)end
local eY,bK=bV.nat(j),bV.nat(B)if eY~=bK and eY>0 and bK>0 then
local b0,b8,a6,a3=bW+(cr-bW)/5,aT+(cs-aT)/5,cr-(cr-bW)/5,cs-(cs-aT)/5
dS(aD,b0,b8,a6,a3);dS(aD,b0+1,b8+1,a6+1,a3+1);dS(aD,b0,b8+2,a6,a3+2)end
if(J(j)==nil)~=(J(B)==nil)then
oe(tH,bW,aT,cr,cs)local iJ,q5=h,m
if J(j)==nil then iJ,q5=h+iR[v]+iR[t],m+iS[v]+iS[t]end
for p=1,2 do
local cv,bu=p==1 and bW or cr,p==1 and aT or cs
local hU=(cv+2048)*8192+bu+2048
local n=hy[hU]or{0,0,cv,bu};hy[hU]=n
n[1],n[2]=n[1]+(iJ-cv)/46,n[2]+(q5-bu)/46
end
hy[#hy+1]={bW,aT,cr,cs}end
end
if B then
local g_,cH=(bW+cr)/2,(aT+cs)/2
if fj.road[I]then hv[#hv+1]={g_,cH}end
if fj.rail[I]then qu[#qu+1]={g_,cH}end
if fj.road[I]then kn[j]=true end
end
end
local aL=bV.owner(j)if#hv>0 and R.on[2]then
for C,g in ipairs(w7(hv,h,m,aL))do yh(bv,lw(g,2.5));yh(bv,lw(g,-2.5))end
end
if#qu>0 and R.on[3]then
for C,g in ipairs(w7(qu,h,m,aL))do
local es,p={},lw(g,8)
for c=1,#p,2 do es[#es+1]={p[c],p[c+1]}end
local eC=es[1]rH(es,6,function(i,e,eg,cI)dS(hu,eC[1],eC[2],i,e);dS(hu,i,e,i+eg*3,e+cI*3);dS(hu,i,e,i-eg*3,e-cI*3)eC={i,e}end)dS(hu,eC[1],eC[2],es[#es][1],es[#es][2])
end
end
end
oh(tI,function(i,e,o,v)dS(lG,i-1,e-1,o-1,v-1);dS(lG,i+1,e+1,o+1,v+1)end,3)oh(tH,function(i,e,o,v)dS(aD,i,e,o,v);dS(aD,i,e+1,o,v+1)end,2.5)for p=5,15,5 do
local l=gd()for C,n in ipairs(hy)do
local i,e=hy[(n[1]+2048)*8192+n[2]+2048],hy[(n[3]+2048)*8192+n[4]+2048]
local xm,lp=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)oe(l,i[3]+i[1]/xm*p,i[4]+i[2]/xm*p,e[3]+e[1]/lp*p,e[4]+e[2]/lp*p)end
oh(l,p==15 and function(i,e,o,v)if a7(i+e)%3>0 then dS(j7,i,e,o,v)end end or au(j7),1)end
iq(aD);iq(lG);iq(bv);iq(hu)
aD,lG,bv,hu=nil,nil,nil,nil
tI,tH,hy,bE=nil,nil,nil,nil
a.collect()local hl=gd()for C,c3 in ipairs(ea)do
if J(c3[3])~=0 then
local h,m=c3[1],c3[2]for v=1,6 do
local t=v%6+1
local bW,aT,cr,cs=h+iR[v],m+iS[v],h+iR[t],m+iS[t]
local kW,kX=(cr-bW)/46,(cs-aT)/46
dS(hl,bW,aT,bW+kW*4,aT+kX*4);dS(hl,cr,cs,cr-kW*4,cs-kX*4)end
end
end
iq(hl);iq(j7)hl,j7=nil,nil
a.collect()local fm=0
for f=1,#ea do if bV.owner(ea[f][3])then fm=fm+1 end end
local ft=fm*30>nk-fH-120
local eW,kA,hp
for f=1,#ea do
local h,m,j=ea[f][1],ea[f][2],ea[f][3]local z=bV.owner(j)if z and h>=26 and h<=453 then Cl(j,h,m,a.st.towns[z],ft and j~=mO)end
if j==dE then
for p=0.94,0.84,-0.05 do
local as={}for v=1,7 do local t=(v-1)%6+1;as[#as+1]=V(bd(h+iR[t]*p),0,479);as[#as+1]=bd(m+iS[t]*p)end
bL(as)end
end
if j==mO then eW,kA,hp=h,m,z end
if ic then
for v=1,3 do
local B=cM(j,v)if B and ic[pw(j,B)]then
local kW,kX=iR[v]+iR[v%6+1],iS[v]+iS[v%6+1]for c=0,3 do
local cv,bu=bd(h+kW*c/4),bd(m+kX*c/4)if cv>3 and cv<476 and bu>oX+3 and bu<oY-3 then dp(cv-2,bu-2,5,5)end
end
end
end
end
end
local k=#ea
qP=(nk-fH)/N(1,k)<10
local xi=1
for C,p in ipairs({17,19,23})do if k%p~=0 then xi=p;break end end
for A=1,k do
if fH>=nk then break end
local o=ea[(A*xi)%k+1]local h,m,j=o[1],o[2],o[3]if h>=34 and h<=445 and not bV.owner(j)and(R.on[4]or J(j)~=nil)then
if nk-fH<(k-A+1)*3 then
local gD=kn[j]and 20 or 0
if J(j)==0 then if j%3==0 then ac(h,m,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif J(j)then ac(h,m,{-14,0,14,0})elseif G(j)==3 then ac(h-gD,m-gD/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})elseif aB(j)==1 then kV({{h-gD-6,m+8,13},{h-gD+7,m+9,12}})
elseif G(j)==2 then ac(h-gD,m+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
else Ci(j,h,m,kn[j])end
end
end
if eW and eW>16 and eW<463 then CX(eW,kA,hp)end
for f=1,#ea do
local h,m,j=ea[f][1],ea[f][2],ea[f][3]local z=bV.owner(j)if R.on[1]and z and a.st.towns[z].cells[1]==j and m>=118 and m<=524 then
local ai=w.name(a.st.towns[z])local r=L(150,a.U.width(ai,17)+14)local a3=m+18;local a6=V(h-r//2,6,(a3>298 and 416 or 474)-r)ce.cut(a6-1,a3-1,r+2,26);ce.box(a6,a3,r,24);ce.box(a6+1,a3+1,r-2,22)aR(a6+7,a3+2,ai,17)end
end
ce.cut(10,544,78,24);ce.box(10,544,78,24)
aR(22,546,bV.KM..a.L(' км',' km'),16)end
local function qf(j,dc,di)local i,e=bV.xy(j)return 10.001+(i+0.25+e%2*0.5)*dc,110.001+(e+0.5)*di
end
local function Cj(dE,mO,ic)local dc,di=460/bV.w,452/bV.h
local mk,lG,bv,hu,xo=gd(),gd(),gd(),gd(),gd()
local mT,kP=gd(),gd()local fj=bV.net()local dK,bB={},{}for v=1,6 do dK[v],bB[v]=iR[v]*dc/80,iS[v]*di/69 end
local function la(j)local h,m=qf(j,dc,di)return bd(h),bd(m)end
for j=1,bV.w*bV.h do
local h,m=qf(j,dc,di)for v=1,3 do
local B,t=cM(j,v),v+1
if B then
local I=pw(j,B)local yZ=(J(j)==nil)~=(J(B)==nil)if yZ or bV.river(j,B)then
local bW,aT,cr,cs=h+dK[v],m+bB[v],h+dK[t],m+bB[t]if yZ then oe(mT,bW,aT,cr,cs)else oe(kP,bW,aT,cr,cs)end
end
local eY,bK=bV.nat(j),bV.nat(B)
if eY~=bK and eY>0 and bK>0 then
local bW,aT,cr,cs=h+dK[v],m+bB[v],h+dK[t],m+bB[t]local b0,b8,a6,a3=bW+(cr-bW)/4,aT+(cs-aT)/4,cr-(cr-bW)/4,cs-(cs-aT)/4
dS(mk,b0,b8,a6,a3);dS(mk,b0+1,b8,a6+1,a3);dS(mk,b0,b8+1,a6,a3+1)end
local h1,g2=h+dK[v]+dK[t],m+bB[v]+bB[t]
if fj.road[I]then dS(bv,h,m,h1,g2);dS(bv,h,m,h,m+1);dS(bv,h,m+1,h1,g2+1)end
if fj.rail[I]then
dS(hu,h+2,m+3,h1+2,g2+3)local g_,cH=(h+h1)/2+2,(m+g2)/2+3
dS(hu,g_,cH,g_-(g2-m)*0.2,cH+(h1-h)*0.2)end
end
end
if J(j)==1 then dS(xo,h-dc/3,m,h+dc/3,m)end
end
oh(mT,function(i,e,o,v)dS(mk,i,e,o,v);dS(mk,i,e+1,o,v+1)end,1,3)iq(mk);iq(bv)oh(kP,function(i,e,o,v)dS(lG,i,e,o,v)end,1,3)iq(lG);iq(xo);iq(hu)for z,b in ipairs(a.st.towns)do
local h,m=la(b.cells[1])
local bD=w.pop(b)local b9=bD>=1200
dp(h-(b9 and 3 or 2),m-(b9 and 3 or 2),b9 and 7 or 5,b9 and 7 or 5)if z==1 then fH=fH+1;ce.box(h-6,m-6,13,13)end
end
for j=1,bV.w*bV.h do
local h,m=la(j)if ic then for v=1,3 do local B=cM(j,v);if B and ic[pw(j,B)]then dp(h-1,m-1,4,4)end end end
if j==dE then fH=fH+1;ce.box(h-8,m-8,17,17)end
end
for e=1,bV.h-1,2 do
local as={}for i=0,bV.w do
local j=i<bV.w and bV.idx(i,e)if j and J(j)==0 then
local h,m=qf(j,dc,di)local k=#as
as[k+1],as[k+2],as[k+3],as[k+4]=bd(h-dc*0.25),bd(m+1),bd(h+dc*0.25),bd(m-1)
else bL(as);as={}end
end
end
local fy=bV.w*bV.h
for k=1,fy do
if fH>=nk then break end
local j=(k*37)%fy+1
if J(j)==nil and not bV.owner(j)and not(fj and false)then
local h,m=la(j)if G(j)==3 then bL({h-5,m+4,h-1,m-4,h+5,m+4,h+2,m-1,h+1,m+3,h,m-2})
elseif aB(j)==1 then
if j%2==0 then bL({h-3,m+3,h-3,m-3,h-5,m+1,h-1,m+1,h-3,m-3,h-3,m+3,h+3,m+5,h+3,m-1,h+1,m+3,h+5,m+3,h+3,m-1})end
elseif G(j)==2 then if j%2==0 then bL({h-5,m+2,h-2,m-2,h+2,m-2,h+5,m+2})end end
end
end
if mO then local h,m=la(mO);ce.cut(h-10,m-27,21,22);ce.ink(h-9,m-26,19,18);kE(h,m-24,ce.cut);cd(h,m-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
for z,b in ipairs(a.st.towns)do
if w.pop(b)>=1200 or b.cells[1]==dE or b.cells[1]==mO then
local h,m=la(b.cells[1])local ai=w.name(b)local r=a.U.width(ai,14)+6
local a6,a3=V(h-r//2,2,478-r),m+8
ce.cut(a6,a3,r,17);aR(a6+3,a3,ai,14)end
end
end
local pX
R.on={true,true,true,true}function R.ready()local q=a.st
if not(q and q.hero)then return end
R.center=R.center or q.towns[q.hero.town].cells[1]R.pin=R.pin or q.towns[q.hero.town].cells[1]local bm=0
for f=1,4 do bm=bm*2+(R.on[f]and 1 or 0)end
local I=table.concat({bm,R.big and 1 or 0,R.center,R.sel or 0,R.pin,R.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':')if I==pX then return end
if R.rec then R.forget();a.collect()end
Z,fH,cb={},0,q.seed
local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,20000)end
if R.big then Cj(R.sel,R.pin,R.trace)else Ch(R.center,R.sel,R.pin,R.trace)end
R.rec,R.cells,pX=Z,ea,I
Z,ea={},nil
a.collect()end
function R.forget()pX,R.rec,R.cells=nil,nil,nil end
function R.draw(u)R.ready()local x=a.U.font
for f=1,#R.rec do
local g=R.rec[f]if type(g)=='string'then u:polyline((a.Iso.unpack(g)));goto next end
local l=g[5]if not l then u:polyline(g)elseif l==0 then u:rect(g[1],g[2],g[3],g[4],{fill=true,color=0})elseif l==1 then u:rect(g[1],g[2],g[3],g[4],{fill=true})
elseif l==3 then u:rect(g[1],g[2],g[3],g[4])else u:text(g[1],g[2],g[3],{font=x(g[4])})end::next::end
end
function R.hexAt(h,m)local aq,cQ
if R.big and pX then
local dc,di=460/bV.w,452/bV.h
for j=1,bV.w*bV.h do
local cv,bu=qf(j,dc,di)local v=(bd(cv)-h)^2+(bd(bu)-m)^2
if not cQ or v<cQ then aq,cQ=j,v end
end
if cQ and cQ<=20*20 then return aq end
return
end
for C,o in ipairs(R.cells or{})do
local v=(o[1]-h)^2+(o[2]-m)^2
if not cQ or v<cQ then aq,cQ=o[3],v end
end
if aq and cQ<=48*48 then return aq end
end
function R.swipe(az,y)if R.big then return end
if math.abs(az)>=math.abs(y)and math.abs(az)<40 then az=az<0 and-80 or 80 end
R.move(-bd(az/80),-bd(y/69))end
function R.move(cF,c8)local h,m=bV.xy(R.center)R.center=bV.idx(V(h+cF,2,bV.w-3),V(m+c8,3,bV.h-4))end
end
do
local a=Sim
local d,af,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local ar=s.screens
local function kS(i,j,h,aF,al)local F={}aF=aF or i.mins
al=al or T.costOf(i,E.town(),j or 0)if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function ey(i,j,h,aR,eQ,ek)if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,j,h)local function fa()local ad=T.run(i,j,h)
if ad and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif ad then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif ek then ek()end
end
end
local df=i.sure and function()s.ask(a.T(i.name)..'?',eQ or kS(i,j,h)or'',d(-787),fa)end or fa
return{'b',aR or a.T(i.name),df,eQ or kS(i,j,h),aj}end
s.action=ey
function s.moneyRow(i,j)if type(i)=='string'then i=T.by[i]end
local c=a.st.hero
local d0=i.id=='put'and c.cash or c.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(d0),d0,a.T(i.name),function(k)
local ad,aj=T.run(i,j,k)return not ad and aj or nil
end)end,a.money(d0),d0<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,j,1)}end
local function xY(e,M,al,z,h,I)
if not a.Money then return end
local c=a.st.hero
local k=al-a.Money.own(M,al)c.cash=c.cash+k
local aj=T.can(T.by[z],nil,h)c.cash=c.cash-k
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
local function Df(b,cJ)local bE,F={},{}for C,j in ipairs(w.find(b,cJ))do
local M=w.kindOf(b.plots[j])if not bE[M]then bE[M]=true;F[#F+1]=j end
end
return F
end
local function jl(u,gD,jW,n)local function _(Q)local F={}
for f=1,#Q,2 do F[f]=gD+Q[f]*n//100;F[f+1]=jW+Q[f+1]*n//100 end
return F
end
local function jo(Q,fK)u:polygon(_(Q),{fill=true,color=fK and 0 or nil})end
local function pt(h,m,l,fK)u:circle(gD+h*n//100,jW+m*n//100,l*n//100,{fill=true,color=fK and 0 or nil})end
pt(374,72,32)jo({240,150,440,250,240,350,40,250})u:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;u:line(gD+40*n//100,jW+(257+v)*n//100,gD+240*n//100,jW+(357+v)*n//100)end
jo({240,357,440,257,440,288,240,388})local function tj(cv,bu,O,lp,l,kL,t2)
jo({cv,bu-7,l+8,kL+3,O-8,lp+3},true)jo({cv,bu,l,kL,O,lp})local di=bu+t2
local function bm(d8,bH,b)return d8+(cv-d8)*(100-b)//100,bH+(bu-bH)*(100-b)//100 end
local b0,b8=bm(O,lp,t2*100//(lp-bu))local a6,a3=bm(l,kL,t2*100//(kL-bu))local r=a6-b0
jo({cv,bu+6,a6-5,a3,b0+r*78//100,di+9,b0+r*60//100,di-4,b0+r*42//100,di+12,b0+r*24//100,di-2,b0+5,b8},true)end
tj(210,56,96,228,326,222,56)tj(126,128,60,254,198,244,34)tj(320,112,246,240,412,250,40)local bf={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}
for f=1,#bf-5,3 do
local d8,bH,qW,bW,aT,oB=bf[f],bf[f+1],bf[f+2],bf[f+3],bf[f+4],bf[f+5]local cF,c8=bW-d8,aT-bH
local k=math.max(1,math.floor(math.sqrt(cF*cF+c8*c8)))local cv,bu=-c8*100//k,cF*100//k
jo({d8+cv*qW//200,bH+bu*qW//200,bW+cv*oB//200,aT+bu*oB//200,bW-cv*oB//200,aT-bu*oB//200,d8-cv*qW//200,bH-bu*qW//200},true)
pt(bW,aT,oB//2,true)end
local function mr(a9,aH,c)local function eh(t)local b=c//3
local as={a9,aH-c-t}local es={}for j=1,3 do
local m=aH-c+j*b-b//5
local iu=c*(4+j*5)//40
es[#es+1]={iu+t,m+t}if j<3 then es[#es+1]={iu*5//10+t,m-b//6+t}end
end
for C,p in ipairs(es)do as[#as+1]=a9+p[1];as[#as+1]=p[2]end
for j=#es,1,-1 do as[#as+1]=a9-es[j][1];as[#as+1]=es[j][2]end
return as
end
jo(eh(5),true)jo({a9-7,aH-8,a9+7,aH-8,a9+7,aH+12,a9-7,aH+12},true)jo(eh(0))jo({a9-3,aH-8,a9+3,aH-8,a9+3,aH+8,a9-3,aH+8})
end
mr(118,266,78);mr(170,298,52);mr(362,264,70);mr(318,302,44)end
ar.start=function()local e={{'img',424,function(u,h,m,r)jl(u,240-240*98//100,m-36,98)s.mid(0,480,m+358,'LIFE 17',44,true)s.mid(0,480,m+401,d(-792),20)
s.text(12,m-2,a.ver,14)end}}local r=a.saveTitle()if r then
if r==''then r=nil end
e[#e+1]={'b',r and d(-793)..r or d(-794),function()if a.load()then s.home(a.st.hero.dead and'dead'or'hero')else a.note(d(-795))end end}
end
e[#e+1]={'g',{d(-796),s.link('creator')},{d(-797),function()local U=a.Create
a.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis()//1)or 7)U.reroll();U.code='';U.origin=1+a.Face.dice(#a.Story.ORIGINS)-1
s.go('origin')end}}return e
end
ar.gen=function(bo)return{{'h',d(-798)},{'t',a.F(d(-799),bo or'')}}end
ar.cat=function(d9)local b=E.town()local ai
for C,o in ipairs(T.CATS)do if o[1]==d9 then ai=a.T(o[2])end end
local e,kI={{'h',ai}},{}for C,i in ipairs(T.list)do
if i.cat==d9 and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=ey(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(b,i.tag)then
local c=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else kI[#kI+1]=i end
elseif i.id=='letter'then
if not w.has(b,i.tag)then kI[#kI+1]=i end
else
local ac=Df(b,i.tag)for C,j in ipairs(ac)do e[#e+1]=ey(i,j,nil,a.T(w.at(b,j).name)..': '..a.T(i.name))end
if#ac==0 then kI[#kI+1]=i end
end
end
end
if#kI>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(kI)do
local z,ae=J.nearest(b.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-801),w.name(a.st.towns[z]),a.span(ae.mins))or d(-802))..'.'}
end
e[#e+1]={'b',d(-803),function()s.home('map')end}end
return e
end
ar.ask=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local n=i[4](i[5]);if type(n)=='string'then a.note(n)end;if not i[6]then a.save()end end},
{'b',d(-804),function()s.back()end}}end
ar.home=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'h',d(-805)}}local ab=c.home
if ab then
local gx=q.towns[ab.town]local f=w.at(gx,ab.plot)e[#e+1]={'t',a.T(f.name)..', '..w.name(gx)..'. '..(ab.kin and d(-806)
or ab.own and d(-807)or ab.flat and a.F(d(-808),ab.flat,a.money(T.flatFee(gx,ab.plot,ab.flat)))or a.F(d(-809),a.money(w.rentAt(gx,ab.plot))))}
else e[#e+1]={'t',d(-810)}end
a.Archive.rows(e)a.Bio.rows(e,c)if ab and ab.own then e[#e+1]={'b',d(-811),function()if a.House and a.st.hero.town==ab.town then a.House.ensure(q.towns[ab.town],ab.plot)end;s.go('house',{t=ab.town,i=ab.plot,own=true})end}end
if ar.estates then e[#e+1]={'b',d(-812),s.link('estates')}end
e[#e+1]={'s',d(-813)}
if ab and ab.town==b.id then e[#e+1]=ey('sleep_home')end
if w.has(b,'bed')then e[#e+1]=ey('sleep_inn',nil,nil,nil,a.T(w.at(b,w.find(b,'bed')[1]).name))else e[#e+1]={'s',d(-814)}end
for C,g in ipairs(c.pp)do if not T.can(T.by.stay,nil,g)then e[#e+1]=ey('stay',nil,g,a.F(d(-815),_.name(g)))end end
e[#e+1]=ey('sleep_out')e[#e+1]={'gap',8}for j=1,#b.plots do
local f,g=w.at(b,j)if f and f.cap>0 and w.ownerOf(g)==2 and w.isOpen(b,j)and not(ab and ab.town==b.id and ab.plot==j)then
e[#e+1]=ey('move_in',nil,j,a.F(d(-816),a.lower(a.T(f.name))))end
end
local aq=w.rooms(b,c.home)local de
for M=1,5 do
local j=aq[af.list[M].id]if j then
if not de then e[#e+1]={'t',d(-817)};de=true end
e[#e+1]=ey('rent',nil,j,a.T(w.at(b,j).name),a.money(w.rentAt(b,j))..d(-818))end
end
for M=1,5 do
local j=aq[af.list[M].id]if j and af.list[M].cap>8 then
if de~=2 then e[#e+1]={'t',d(-819)};de=2 end
local aI={'g'}for k=2,4 do aI[#aI+1]={a.F(d(-820),k,a.money(T.flatPrice(b,j,k))),function()s.go('flat',{t=b.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(w.at(b,j).name)}e[#e+1]=aI
end
end
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(c)))end)end,a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5)}
end
if not de then e[#e+1]={'t',d(-825)}end
if ab and(ab.rent or ab.kin)then e[#e+1]=ey('leave_home',nil,nil,ab.town~=b.id and a.F(d(-826),w.name(q.towns[ab.town]))or nil)end
if ab and ab.town==b.id and ab.own then e[#e+1]=ey('sell_home',nil,nil,nil,a.money(a.px(af.cost((w.at(b,ab.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(b)or ab and ab.own)and d(-827)or d(-828)}
local f=af.list[af.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(b,f)*45//100+w.land(b)),w.scan(b).free==0 and d(-831)or nil}
end
return e
end
local R,dd=a.Map,a.TownArt
local rn={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hK(u,m,c)s.round(8,m,464,c,10);s.round(10,m+2,460,c-4,8)end
local function aK(u,h,m,r,c,aR,a4,hn)s.btn(h,m,r,c,aR,a4,hn)end
ar.layers=function()local cW={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(R.on[f]and'[x]  'or'[  ]  ')..cW[f],function()R.on[f]=not R.on[f]end}end
return e
end
function s.mapAt(b,bj)R.sel=b.cells[bj and w.wardOf(bj)or 1]
R.center,R.big=R.sel,false
s.home('map')end
ar.spots=function()local q,c=a.st,a.st.hero
local e={{'h',d(-846)}}local function aI(b,at,bj)e[#e+1]={'b',at,function()s.mapAt(b,bj)end}end
e[#e+1]={'b',d(-845),s.link('compare')}
aI(E.town(),d(-847)..w.name(E.town()))if c.home then local b=q.towns[c.home.town];aI(b,d(-848)..w.name(b)..', '..a.T((w.at(b,c.home.plot)).name),c.home.plot)end
if c.job then local b=q.towns[c.job.town];aI(b,d(-849)..w.name(b)..', '..a.T((w.at(b,c.job.plot)).name),c.job.plot)end
if ar.estates then e[#e+1]={'b',d(-850),s.link('estates')}end
return e
end
ar.map=function()local q,c=a.st,a.st.hero
local bn=E.town()R.pin=bn.cells[1]R.center=R.center or R.pin
local function jl(u)R.draw(u)s.hit(0,82,480,494,function(h,m)
local j=R.hexAt(h,m)if not j then return end
R.sel=j
if R.big then R.big=false;R.center=j end
end)local es={{function(h,m)R.pic(u,'flag',h,m)end,s.link('spots')},{function(h,m)R.pic(u,'layers',h,m)end,s.link('layers')},{function(h,m)u:rect(h-10,m-1,21,3,{fill=true});u:rect(h-1,m-10,3,21,{fill=true})end,function()
if R.big then R.big=false;R.center=R.sel or R.pin;return end
local z=J.owner(R.sel or R.pin)if z==bn.id then s.openWard(w.wardAt(bn,R.sel or R.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,m)u:rect(h-10,m-1,21,3,{fill=true})end,function()R.big=true end},{function(h,m)R.pic(u,'aim',h,m)end,function()R.big=false;R.center=R.pin;R.sel=nil end}}
for f,e in ipairs(es)do
local a3=327+49*(f-1)s.paper(422,a3,52,45);s.round(422,a3,51,44)e[1](448,a3+22)s.hit(422,a3,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for j=1,3 do s.fill(427+j*9,313-j*8,6,j*8)end
s.hit(420,277,56,47,s.link('compare'))
local dE=R.sel or R.pin
local z=J.owner(dE)s.paper(0,577,480,128)hK(u,582,118)if a.said then
local cS=s.wrap(a.said,17,440)for f=1,math.min(#cS,5)do s.text(20,588+(f-1)*21,cS[f],17)end
s.hit(8,582,464,118,function()end)return
end
if z then
local b=q.towns[z]
local bD=w.pop(b)R.pic(u,bD<200 and'hut'or'place',42,640)u:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(b),22)s.text(88,620,a.F(d(-853),w.class(b),bD),17)if z==bn.id then
local v=w.wardAt(b,dE)
s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(b,v),16)aK(u,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aF=J.reach(bn.id)[z]s.text(88,644,aF and a.F(d(-856),a.span(aF))or d(-857),17)
local aR=a.Civic.ward(b,w.wardAt(b,dE))s.text(88,666,aR..(w.rail(b)and d(-858)or''),16)aK(u,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dE)R.pic(u,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
u:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(rn[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,jl}}
end
local dE,hE,qo
local function yI()dE,hE,qo=nil,1,nil end
a.on('begin',yI)a.on('load',yI)local function zg(b)if qo~=b.id or not b.cells[hE]then dE,hE,qo=nil,1,b.id end
end
function s.openWard(v,bj)
local b=E.town()if not b.cells[v]then return end
dE,hE,qo=bj,v,b.id
s.home('place')end
local AG={townhall=1,station=1,hospital=1,market=1,church=1}local Ac={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local function r6(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(Ac[o]))end
local AS=a.data(197,0,7,"|home:01|prod:02|trade:03|other:04|fall:05|biz:06|left:07")local function EU(b,j,f)local c=a.hash(b.id,j,77,a.st.seed or 0)local bH=a.st.y0
local km=bH-15-c%50
local Cy=km+4+c//7%math.max(1,bH-km-5)
local av={n=1+c//13%12,s=1+c//31%16}local k,x=_.pairs(av)local ew={km,a.T(k),a.T(x),a.lower(a.T(f.name)),Cy}local function er(I,lH)local Q=AS:get(I);return a.F(a.T(Q[1+c//lH%#Q]),table.unpack(ew))end
local d9=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local n=er(d9,3)..' '..er((d9=='prod'or d9=='trade')and c%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(b)if i and c%2==0 then n=er(d9,3)..' '..a.F(d(-901),i)end
return n..' '..er('left',11)end
local function yf(b,j)local c=a.st.hero
local f,g=w.at(b,j)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(b)))end
local dF,a0=w.stageOf(g),w.condOf(g)if a0==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local n
if dF==1 and a.Hall and a.Hall.selfSite(b,j)then n=d(-908)elseif dF==1 then n=a.F(d(-909),w.numOf(g))elseif dF==2 then n=d(-910)..r6(g)
elseif f.cap>0 then n=a.F(d(-911),w.numOf(g),f.cap)..r6(g)else n=a.F(d(-912),w.staff(b,j),f.jobs)..r6(g)end
local aP=w.ownerOf(g)if aP==2 then n=n..d(-913)elseif aP==1 then n=n..d(-914)end
if c.home and c.home.town==b.id and c.home.plot==j then n=n..d(-915)end
if c.job and c.job.town==b.id and c.job.plot==j then n=n..d(-916)end
return a.T(f.name),n
end
ar.place=function()local q,c,b=a.st,a.st.hero,E.town()
local qa=#b.cells
zg(b)if dE and w.wardOf(dE)~=hE then dE=nil end
local function jl(u)local k,h=qa+1,8
for v=1,k do
local dO=(464-(k-1)*6)//k
if qa==4 then dO=v==1 and 68 or v==k and 78 or 98 end
local aR=v<=qa and a.Civic.ward(b,v)or d(-917)
s.btn(h,88,dO,33,aR,v<=qa and function()hE=v;dE=nil end or s.link('city'),false,v==hE)h=h+dO+6
end
local o=dd.draw(u,b,hE)s.hit(0,126,480,404,function(h,m)local p=dd.touch(h,m)dE=p and(hE-1)*36+p or nil
end)local bE={}for p=1,36 do
local j=(hE-1)*36+p
local f=w.at(b,j)if f and w.isOpen(b,j)then
local b2=c.home and c.home.town==b.id and c.home.plot==j and d(-918)or c.job and c.job.town==b.id and c.job.plot==j and d(-919)if b2 then dd.label(u,p,b2,true)elseif AG[f.id]and not bE[f.id]and j~=dE then bE[f.id]=true;dd.label(u,p,a.T(f.name))end
end
end
if dE then dd.pick(u,dE-(hE-1)*36)end
s.paper(0,528,480,177)if a.said then
hK(u,534,166)local cS=s.wrap(a.said,17,440)for f=1,math.min(#cS,7)do s.text(20,542+(f-1)*21,cS[f],17)end
s.hit(8,534,464,166,function()end)return
end
if dE then
local ai,aD=yf(b,dE)s.bold(16,536,ai,22)local cS=s.wrap(aD,17,448)for f=1,math.min(#cS,3)do s.text(16,566+(f-1)*21,cS[f],17)end
local f,g=w.at(b,dE)local ac=dE
local cm=f and w.isOpen(b,dE)aK(u,12,644,224,52,cm and d(-920)or d(-921),function()s.go('spot',ac)end,true)
if cm and f.jobs>0 then aK(u,244,644,224,52,d(-922),s.link('work'))elseif cm and f.cap>0 then aK(u,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aK(u,244,644,224,52,d(-924),function()s.go('spot',ac)end)end
else
s.bold(16,536,w.name(b)..', '..w.class(b),22)s.text(16,566,J.natName(J.natOf(b))..(b.cap and d(-925)or'')..a.F(d(-926),w.pop(b)),17)s.text(16,590,d(-927),16)
aK(u,12,644,224,52,d(-805),s.link('home'),true)aK(u,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,jl}}end
s.heavy.place=function()local b=E.town()zg(b)if dd.stale(b,hE)then return function()dd.ready(b,hE)end,d(-928)end
end
local function sf(e,b,j)local c=a.st.hero
local f,g=w.at(b,j)local gO=function()end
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
local aP=w.ownerOf(g)local cz=c.home and c.home.town==b.id and c.home.plot==j
if aP==2 then
e[#e+1]={'r',d(-937),cz and d(-938)or a.money(w.yield(b,j))..d(-818)}
if not cz then e[#e+1]=ey('sell',nil,j,nil,a.money(w.price(b,j)*4//5))end
if f.cap>0 and not cz and w.isOpen(b,j)then e[#e+1]=ey('move_in',nil,j)end
elseif aP==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-939),a.money(w.price(b,j))}
local aN=a.Life and a.Life.why(b,j)if aN and#aN>0 then e[#e+1]={'s',a.F(d(-940),table.concat(aN,', '))}end
if f.cap>0 and w.isOpen(b,j)then
e[#e+1]=ey('rent',nil,j,d(-941),a.money(w.rentAt(b,j))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(b,j)then e[#e+1]=ey('buy_home',nil,j,d(-942),a.money(w.price(b,j)))xY(e,'h',w.price(b,j),'buy_home',j,b.id*1000+j)else e[#e+1]=ey('buy',nil,j,nil,a.money(w.price(b,j)));xY(e,'b',w.price(b,j),'buy',j,b.id*1000+j)end
end
end
ar.spot=function(j)local q,c,b=a.st,a.st.hero,E.town()local ai,aD=yf(b,j)local e={{'h',ai},{'t',a.Civic.ward(b,w.wardOf(j))..'. '..aD}}local f,g=w.at(b,j)if f and w.condOf(g)==0 then e[#e+1]={'note',EU(b,j,f)}end
local k=#e
if f and w.isOpen(b,j)then
for C,i in ipairs(T.list)do
if i.tag and T.place(i,j)==j and T.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,j)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=ey(i,j)end
end
end
if c.job and c.job.town==b.id and c.job.plot==j then e[#e+1]=ey('shift')end
for C,y in ipairs(E.vacancies(b))do
if y.plot==j then e[#e+1]=ey('apply',nil,y,d(-943)..a.Work.title(b,j,y.tier),a.money(a.Work.weekPay(c,{town=b.id,plot=j,tier=y.tier}))..d(-818))end
end
end
sf(e,b,j)for C,a4 in ipairs(s.spotMore)do a4(e,b,j)end
if#e==k then e[#e+1]={'s',d(-944)}end
e[#e+1]={'b',d(-945),function()s.openWard(w.wardOf(j),j)end}
return e
end
local uH={{'home',{'0ER','0ER'}},{'prod',{'0Eo','0Eo'}},{'trade',{'043','043'}},{'fun',{'0Ep','0Ep'}},{'care',{'0Eq','0Eq'}},{'civic',{'0Er','0Er'}},{'idle',{'0Es','0Es'}},{'land',{'0Et','0Et'}}}
local function v0(b,j)local f,g=w.at(b,j)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
ar.city=function()local q,b=a.st,E.town()local o=w.scan(b)local r,t,B=w.labour(b)local e={{'h',w.name(b)..', '..w.class(b)},
{'r',d(-952),a.F(d(-953),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-954),B,r)},{'r',d(-955),tostring(r-t)},
{'r',d(-956),J.natName(J.natOf(b))..(b.cap and d(-925)or'')},{'r',d(-957),a.money(b.gov)},{'gap',6},{'t',d(-958)}}
table.insert(e,7,{'b',d(-959),function()s.go('local_history',b.id)end})local k={}for j=1,#b.plots do local d9=v0(b,j);k[d9]=(k[d9]or 0)+1 end
for C,d9 in ipairs(uH)do
if k[d9[1]]then e[#e+1]={'b',a.T(d9[2]),function()s.go('list',d9[1])end,tostring(k[d9[1]])}end
end
if w.rail(b)then e[#e+1]={'s',d(-960)}end
return e
end
ar.list=function(d9)local b=E.town()local bO
for C,o in ipairs(uH)do if o[1]==d9 then bO=a.T(o[2])end end
local e={{'h',bO}}
local eC
for j=1,#b.plots do
if v0(b,j)==d9 then
local f,g=w.at(b,j)local v=w.wardOf(j)if v~=eC then eC=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(b,v)}end
local eQ
if not f then eQ=a.money(w.land(b))else
eQ=w.condOf(g)..'/10'if w.stageOf(g)==0 then eQ=eQ..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(b,j)..'/'..f.jobs)end
local aP=w.ownerOf(g)eQ=eQ..' · '..(aP==2 and d(-961)or aP==1 and d(-962)or a.money(w.price(b,j)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',j)end,eQ}
end
end
return e
end
local lk=1
a.on('begin',function()lk=1 end)a.on('load',function()lk=1 end)ar.hero=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'img',74,function(u,h,m)s.bold(h,m+2,E.name(c)..', '..E.age(),24)local oq=not c.home and d(-963)or c.home.town~=c.town and d(-964)
or c.home.own and d(-965)or c.home.kin and d(-966)or c.home.flat and d(-967)or d(-968)if c.job then oq=oq..' · '..a.money(a.Work.weekPay(c,c.job))..d(-969)
elseif c.mayor and q.civ and q.civ.of then oq=oq..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-969)end
s.text(h,m+38,s.wrap(oq,18,380)[1]or'',18)if c.look and a.Face then
a.Face.draw(u,404,m-2,0.62,c.look,E.age())
s.hit(400,m-2,70,74,s.link('face'))end
end},{'img',50,function(u,h,m)local cW={d(-970),d(-971),d(-972),d(-973)}for f=1,4 do
local a6=8+(f-1)*117
s.btn(a6,m,113,40,cW[f],function()lk=f;s.page=1 end,false,lk==f)
end
end}}if lk==2 then
e[#e+1]={'r',d(-974),a.cap(a.T(af.edu[c.edu+1]))}e[#e+1]={'bar',d(-975),c.skill}e[#e+1]={'gap',8}for j=1,6 do
e[#e+1]={'bar',a.T(E.STATS[j][1]),(c.stats and c.stats[j]or 4)*10,c.stats and c.stats[j]or 4}
e[#e+1]={'s',a.T(E.STATS[j][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-976),s.link('rpg')}e[#e+1]={'b',d(-977),s.link('face')}return e
elseif lk==3 and ar.family then
local x=ar.family()for f=2,#x do e[#e+1]=x[f]end
return e
elseif lk==4 then
local x=ar.fate()e[#e+1]={'b',d(-978),s.link('deeds')}for f=3,#x do e[#e+1]=x[f]end
if#x<3 then e[#e+1]={'t',d(-979)}end
return e
end
a.Dashboard.rows(e,c,b)return e
end
local Ad={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local re={{'0FK','0FK'},{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'}}
ar.deals=function(cu)local e={{'h',d(-770)}}local mu={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-985),s.link('people')}},{'g'},{'g',{d(-949),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local u=mu[1];u[#u+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,t in ipairs(s.dealsMore)do
if not t[3]or t[3]()then local u=mu[Ad[t[2]]or 4];u[#u+1]={a.T(t[1]),function()s.go(t[2])end}end
end
local cm=type(cu)=='number'and mu[cu]
if cm then e[1]={'h',a.T(re[cu])};e[#e+1]=cm
else
e[#e+1]={'s',a.T(re[1])};e[#e+1]=mu[1]local aI={'g'}for k=2,#mu do if#mu[k]>1 then aI[#aI+1]={a.T(re[k]),function()s.go('deals',k)end}end end
e[#e+1]={'s',d(-986)};e[#e+1]=aI
end
local c=a.st.hero
local bx=E.rumour(E.town())if not cu and not E.post(c)and bx then e[#e+1]={'s',a.F(d(-987),w.name(bx))}end
return e
end
ar.dead=function()
local c=a.st.hero
local v=c.dead
return{{'h',d(-988)},{'t',a.F(d(-989),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-974),a.T(af.edu[c.edu+1])},{'r',d(-990),tostring(c.shifts)},{'r',d(-991),a.money(c.cash+c.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
ar.flat=function(i)local q,c=a.st,a.st.hero
local b=i and q.towns[i.t]local f=b and w.at(b,i.i)if not f or not w.roomAt(b,i.i)then return{{'h',d(-992)},{'t',d(-993)}}end
local K=T.flatPrice(b,i.i,i.n)local function ny()if c.cash<K then a.note(d(-994));return false end
T.sellFlat(c)a.pay('hero',{b.id,'biz'},K,'build')c.home={town=b.id,plot=i.i,flat=i.n}a.note(d(-995))
s.back()return true
end
local e={{'h',a.F(d(-996),i.n)},{'t',a.T(f.name)..', '..w.name(b)..a.F(d(-997),w.condOf(b.plots[i.i]))},{'r',d(-939),a.money(K)},
{'r',d(-998),a.money(T.flatFee(b,i.i,i.n))..d(-818)},{'s',d(-999)}}
local aI={'g'}for k=2,4 do aI[#aI+1]={a.F(d(-1000),k),function()i.n=k end,i.n==k}end
e[#e+1]=aI
local dq=c.town~=b.id and d(-930)or c.home and c.home.own and d(-1001)or nil
e[#e+1]={'b',a.F(d(-1002),a.money(K)),ny,nil,dq or c.cash<K and d(-994)or nil}if a.Money and not dq then e[#e+1]=a.Money.creditRow('h',K,ny)end
return e
end
end

end}
