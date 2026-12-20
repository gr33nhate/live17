return{function()
do
local Sim=Sim
local a7,L,N,V=math.floor,math.min,math.max,Sim.clamp
local function bd(y)return math.floor(y+0.5)end
local d=Sim.L
local function e8(m,f,j)return Sim.hash(m,f)%j+1 end
local c1=12345
local cf={oy=0,pause=function()end}function cf.rollHero(j)c1=(c1*16807+11)%2147483647;return 1+c1//7%j end
function cf.cut(h,n,r,c)cf.g:rect(bd(h),bd(n),bd(r),bd(c),{fill=true,color=0})end
local dh={}Sim.Face=dh
dh.PARTS={{{'0Bk','0Bk'},8},{{'0Bl','0Bl'},16},{{'0Bm','0Bm'},3},{{'02i','02i'},6},{{'0Bn','0Bn'},6},{{'0Bo','0Bo'},6},{{'0Bp','0Bp'},6},{{'0Bq','0Bq'},9},{{'0Br','0Br'},9},{{'0Bs','0Bs'},13},
{{'0Bt','0Bt'},7},{{'0Bu','0Bu'},6},}local a,Q=1,nil
local b9=true
local jZ,jI=math.sin,math.cos
local function bt(g,cn)local j,F=#g/2,{}local function ac(k)if cn then k=N(1,L(j,k))else k=(k-1)%j+1 end;return g[k*2-1],g[k*2]end
local f=j>18 and 2 or j>12 and 3 or 4
for k=1,cn and j-1 or j do
local b0,b8=ac(k-1);local a3,a4=ac(k);local a9,bp=ac(k+1);local cG,c6=ac(k+2)for p=0,f-1 do
local b=p/f;local y7,y8=b*b,b*b*b
F[#F+1]=0.5*(2*a3+(a9-b0)*b+(2*b0-5*a3+4*a9-cG)*y7+(3*a3-b0-3*a9+cG)*y8)
F[#F+1]=0.5*(2*a4+(bp-b8)*b+(2*b8-5*a4+4*bp-c6)*y7+(3*a4-b8-3*bp+c6)*y8)end
end
if cn then F[#F+1],F[#F+2]=g[j*2-1],g[j*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function cs(b)if#b>=4 then Q[#Q+1]=b end end
local function bK(p,el)
for f=0,el or 1 do
local b={}for k=1,L(#p,120),2 do b[k]=bd(p[k]*a)+(f==1 and 1 or f==3 and-1 or 0);b[k+1]=bd(p[k+1]*a)+(f==2 and 1 or 0)end
cs(b)end
end
local function d6(O,el)for C,g in ipairs(O)do bK(g,el)end end
local function bZ(p,eS,pj,ia)local o9,ft=jI(ia or 0),jZ(ia or 0)
local g,bG,aT={},1e9,-1e9
for k=1,#p,2 do local h,n=p[k]*a,p[k+1]*a;g[k],g[k+1]=h*o9+n*ft,n*o9-h*ft;bG,aT=L(bG,g[k+1]),N(aT,g[k+1])end
local cn={}local function F(o)if#o.p>(b9 and 2 or 4)or#o.p==4 and math.abs(o.p[3]-o.p[1])>2 then cs(o.p)end end
local function aa(o,h,n)if ia then h,n=bd(h*o9-n*ft),bd(h*ft+n*o9)end;o.p[#o.p+1]=h;o.p[#o.p+1]=n end
for n=a7(bG),a7(aT),eS do
local y,hB=n+0.5,{}for k=1,#g-3,2 do local e,v=g[k+1],g[k+3];if(e<=y)~=(v<=y)then hB[#hB+1]=g[k]+(y-e)/(v-e)*(g[k+2]-g[k])end end
table.sort(hB)local om={}for k=1,#hB-1,2 do
local i,e=bd(hB[k]),bd(hB[k+1])-1
if pj then
local c={}
for C,o in ipairs(pj)do for t=1,#o-3,2 do local A,j=o[t+1]*a,o[t+3]*a;if(A<=y)~=(j<=y)then c[#c+1]=bd((o[t]+(y/a-o[t+1])/(o[t+3]-o[t+1])*(o[t+2]-o[t]))*a)end end end
table.sort(c)for C,h in ipairs(c)do if h>i and h<e then om[#om+1]={i,h-1};i=h+1 end end
end
if e>=i then om[#om+1]={i,e}end
end
local bw={}for C,m in ipairs(om)do
local o
for f,D in ipairs(cn)do if D.a<=m[2]and D.b>=m[1]then o=table.remove(cn,f);break end end
if o and#o.p>108 then local j=#o.p;local b={p={o.p[j-1],o.p[j]},a=o.a,b=o.b,x=o.x};F(o);o=b end
if not o then o={p={},x=m[1]};aa(o,m[1],n)else
local b=V(o.x,N(o.a,m[1]),L(o.b,m[2]))if eS==1 then if b~=o.x then aa(o,b,n-1)end;aa(o,b,n);o.x=b end
end
local t,x=m[1],m[2];if(o.x-t)>(x-o.x)then t,x=x,t end
if eS>1 or t~=o.x then aa(o,t,n)end;aa(o,x,n)
o.a,o.b,o.x=m[1],m[2],x;bw[#bw+1]=o
end
for C,D in ipairs(cn)do F(D)end
cn=bw
end
for C,D in ipairs(cn)do F(D)end
end
local function dm(p,pj)bZ(p,1,pj)end
local function i_(p,ia,eS)if b9 then bZ(p,eS or 3,nil,ia or 0.8)end end
local function fJ(p,aZ)
local bG,aT=1e9,-1e9
for k=2,#p,2 do bG,aT=L(bG,p[k]),N(aT,p[k])end
bG=N(bG,aZ or bG)for n=a7(bG*a),a7(aT*a),3 do
local y,hB=(n+1.5)/a,{}for k=1,#p-3,2 do local i,e,o,v=p[k],p[k+1],p[k+2],p[k+3];if(e<=y)~=(v<=y)then hB[#hB+1]=i+(y-e)/(v-e)*(o-i)end end
table.sort(hB)for k=1,#hB-1,2 do local i,e=bd(hB[k]*a),bd(hB[k+1]*a);if e>i then Q[#Q+1]={i,n,e-i,w=3}end end
end
end
local function dK(h,n,r,c)Q[#Q+1]={bd(h*a),bd(n*a),N(1,bd(r*a)),w=N(1,bd(c*a))}end
local function DA(c)local F,j={},#c;for k=1,j,2 do F[#F+1]=50+c[k];F[#F+1]=c[k+1]end;for k=j-1,1,-2 do if c[k]>0 then F[#F+1]=50-c[k];F[#F+1]=c[k+1]end end;return F end
local function bX(g)local D={};for k=1,#g,2 do D[k],D[k+1]=100-g[k],g[k+1]end;return D end
local function hF(h,n,l,j,mV)local g={};j=j or 12;for f=0,j do local i=f/j*6.2832;g[#g+1]=h+jI(i)*l;g[#g+1]=n+jZ(i)*(mV or l)end;return g end
local function kq(h,n,l)dm(hF(h,n,l,8))end
local AP={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local oP={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local uP={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},oP,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,oP,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,oP,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,oP,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function dh.parse(m)local b={}for j in tostring(m or''):gmatch('%d+')do b[#b+1]=tonumber(j)end
for f,g in ipairs(dh.PARTS)do b[f]=N(1,L(g[2],b[f]or 1))end
return b
end
local uJ={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local rf={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function dh.random(EX,m,gq)local function l(f,j)return m and e8(m,990+f,j)or cf.rollHero(j)end
local x=EX==2
local function ep(f,b)return b[l(f,#b)]end
local eU=x and ep(1,{6,7,8,9,10,14,15,16,7,14})or ep(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local BP=uJ[gq]and l(13,4)>1 and uJ[gq]or x and ep(10,{1,4,3,6,4})or ep(10,{1,2,3,5,6,2})local Fv=rf[gq]and l(14,5)<=(gq==24 and 4 or 2)and not(x and rf[gq]==4)and rf[gq]or l(11,3)==1 and(x and ep(12,{2,9,6,3,9})or ep(12,{2,3,4,5,2,12}))or 1
return table.concat({x and ep(2,{1,2,4,5,7,8})or l(2,8),eU,l(3,3),x and ep(4,{1,2,4,4,6,5})or ep(4,{1,2,3,5,6,1}),x and ep(5,{2,5,1,4,2})or l(5,6),x and ep(6,{1,2,5,1,4})or l(6,6),x and ep(7,{1,2,3,3,4,6})or ep(7,{1,2,4,5,1,6}),x and 1 or l(8,2)==1 and 1 or l(9,9),BP,Fv,l(15,7),l(16,2)==1 and 1 or l(17,6)},'.')
end
local function a6(m)local j=7;for k=1,#(m or'')do j=(j*31+m:byte(k))%99991 end;return j end
local AE={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function k6(x,be,c4)local el=b9 and 1 or 0
local gh=(be>=58 and x[3]==1)and 3 or be>=66 and 3 or x[3]local aS=AE[x[11]]if be<15 then aS={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local f5,bC,DK,aU=aS[1],aS[2],64+aS[3],75+aS[4]
local ef=AP[x[1]]local r=ef[7]local dL,e=x[10],x[8]local eU=uP[x[2]]or nil
if eU and eU[2]and(dL==4 or dL==5 or dL==10 or dL==11)and not eU[1]and not eU.two then eU=uP[2]end
local function hT(g,Fj,ia)local q={}for f,p in ipairs(Fj or{})do q[f]=bt(p,true)end
if gh==1 then dm(g,b9 and q or nil)else fJ(g);if gh==2 then if b9 then bZ(g,2,q,1.2)else bZ(g,2,nil,1.2)end else for C,p in ipairs(q)do bK(p,0)end end;bK(g,el)end
end
if eU and eU[1]then hT(bt(eU[1]),eU[4])end
local gN=eU and eU[1]
if gN then fJ({38,74,62,74,63,100,37,100,38,74})end
d6({bt({39,78,38.5,90,34,96},true),bt({61,78,61.5,90,66,96},true)},el)bZ({40,80,60,80,61,92,54,94,40,87,40,80},b9 and 2 or 3)local o=x[9]local eP=bt({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local co={table.unpack(eP)};co[#co+1],co[#co+2]=0,113
if gN or o~=2 and o~=6 and o~=7 then fJ(co,not gN and 96)end
local Fw={48,100,52,100,54,113,46,113,48,100}if o==1 then d6({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},el);kq(52.5,107,1);i_({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dm(co);fJ({37,91,50,114,63,91,50,98,37,91});d6({{37,91,43,103,50,99,57,103,63,91}},0);dm(Fw);dK(24,103,8,1);dK(30,96,1,9);dK(69,96,1,9)elseif o==3 then d6({bt({36,91,42,98,50,100,58,98,64,91},true),bt({33,94,40,102,50,104,60,102,67,94},true)},el);for f=0,5 do local h=8+f*14;bK({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then bZ(co,3,{bt({34,93,41,106,50,110,59,106,66,93},true)},-0.6);fJ(bt({36,90,42,104,50,108,58,104,64,90,50,98}));bK(bt({35,92,41,105,50,109,59,105,65,92},true),el);for f=0,6 do local i=0.5+f*0.357;kq(50+jI(i)*12,91+jZ(i)*9,1.3)end
elseif o==5 then bZ(co,2,nil,0.5);fJ({37,91,50,114,63,91,50,98,37,91});d6({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},el)elseif o==6 then dm(co);dm({37,84,63,84,65,97,35,97,37,84});dK(38,90,24,1);dK(38,94,24,1)
elseif o==7 then dm(co);fJ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dK(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dK(p,100,14,1);dK(p,103,14,1)end;dK(34,97,1,8);dK(65,97,1,8)elseif o==8 then d6({{37,92,43,102,50,99,57,102,63,92}},el);dm({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dK(33,101,3,3);dK(64,101,3,3);dK(43,109,14,1)
else d6({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},el);i_({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bK(bt({33,94,34,106,42,110,44,107},true),2);bK(bt({67,94,68,103,66,108},true),2);kq(66,109,2.4)end
bK(eP,el)for C,p in ipairs({-1,1})do local t=bt({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gN then fJ(t)end;bK(t,el);if b9 then bK(bt({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local yS=bt(DA(ef));fJ(yS,not gN and 74)local EY={50+ef[5]+0.5,ef[6],50+ef[7],ef[8],50+ef[9],ef[10],50+ef[11],ef[12],50+ef[13],ef[14],50+ef[13]-4,ef[14]-2,50+ef[11]-6,ef[12]-3,50+ef[9]-9,ef[10],50+ef[7]-5,ef[8]+3,50+ef[5]-3,ef[6]+2}
i_(bt(EY),0.85);bK(yS,el)local t=x[4]for C,p in ipairs({-1,1})do
local h=50+p*f5
local function _(...)local b={...};for k=1,#b,2 do b[k]=h+p*b[k];b[k+1]=bC+b[k+1]end;return b end
local c=t==2 and 4.2 or t==3 and 2 or t==5 and 2.6 or 3.3
local cD=t==6 and bt(_(-6.5,1.5,-2,-2.6,3,-c-0.4,7.5,-2.2),true)or t==5 and bt(_(-6.5,-0.6,-2,-c,3,-c+0.4,7,1.4),true)or bt(_(-6.5,0.8,-2.5,-c+0.3,2.5,-c,7,-0.2),true)
local dN=bt(_(-6.5,0.8,-2,c*0.75,3,c*0.7,7,t==6 and-2 or t==5 and 1.4 or-0.2),true)local w3=t==2 and 2.7 or 2.4
dm(hF(h,bC-(t==3 and 0.2 or 0.5),w3,10,L(w3,c-0.4)))if b9 then dK(h-1.3,bC-1.9,1.1,1.1)end
bK(cD,b9 and 2 or dh.coarse and 0 or 1);if not dh.coarse then bK(dN,0)end
if b9 and t~=3 then bK(bt(_(-5,-c-1.2,1,-c-2.6,7,-c+0.2),true),0)end
if t==4 then d6({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if t==5 or be>=50 then bK(bt(_(-5,c+1.8,1,c+3.6,6,c+1.4),true),0)end
if b9 then i_(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=x[5]local b=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dm(bt(_(-8,i,0,A,8.5,H,1,A+b,-7.5,i+b)))
end
local j=x[6]local jQ=j==4 and 7 or j==5 and 5 or j==1 and 4.2 or 5.2
local cJ=DK+(j==2 and 2 or j==3 and 2.5 or j==1 and-1 or 0)local a3=j==3 and 4.5 or j==6 and 4.5 or 2.6
local Ez=j==5 and bt({52.5,cJ-8,53,cJ-5},true)or bt({53.5,bC-2,50+a3-(j==2 and 0.6 or 0),(bC+cJ)/2-1,j==6 and 51 or 52.5,cJ-5,54,cJ-2},true)
bK(Ez,j==3 and el or 0)if j==5 then bK(hF(50,cJ-2.5,4,12,3.6),0)end
bK(bt({50-jQ,cJ-3,50-jQ-0.6,cJ,50-jQ+2,cJ+1.2,47.5,cJ+0.4,50,cJ+2,52.5,cJ+0.4,50+jQ-2,cJ+1.2,50+jQ+0.6,cJ,50+jQ,cJ-3},true),0)dm(hF(50-jQ*0.52,cJ+0.4,1.5,8,0.9));dm(hF(50+jQ*0.52,cJ+0.4,1.5,8,0.9))
i_({53,bC+4,56,cJ-6,50+jQ+2,cJ-2,53.5,cJ-3,53,bC+4},0.6,2)if b9 then d6({{49,cJ+4,48.6,aU-4},{51,cJ+4,51.4,aU-4}},0)end
local A=c4==1 and(x[7]==6 and 6 or 2)or c4==2 and 5 or x[7]local O,l,c9=-1,-1,0
if A==2 or A==6 then O,l,c9=-2.6,-2.6,1.2 elseif A==4 then O,l=0.6,-3 elseif A==5 then O,l,c9=2,2,-0.6 end
if A==6 then
local D=bt({39,aU+O,50,aU-0.5,61,aU+l,57,aU+5,50,aU+7,43,aU+5});dm(D);dK(42.5,aU+0.6,15,2)else
local ub=A==3 and 3.6 or 2
dm(bt({40,aU+O,46,aU-ub,50,aU-ub+1,54,aU-ub,60,aU+l,55,aU+c9+0.7,50,aU+c9+1,45,aU+c9+0.7}))
bK(bt({39,aU+O,45,aU+c9+0.6,50,aU+c9+0.8,55,aU+c9+0.6,61,aU+l},true),el)bK(bt({43.5,aU+c9+(A==3 and 4 or 3),50,aU+c9+(A==3 and 6 or 4.6),56.5,aU+c9+(A==3 and 4 or 3)},true),0)end
if b9 and e~=4 and e~=5 and e~=8 then i_({45,aU+7,55,aU+7,53,aU+9.5,47,aU+9.5,45,aU+7},0,2)end
if A==2 and b9 then d6({bt({37,aU-5,35,aU-2,36,aU+1},true),bt({63,aU-5,65,aU-2,64,aU+1},true)},0)end
local ff=ef[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bt({50-r+0.5,50,50-r,66,34,84+ff+v*0.5,42,94+ff+v,50,97+ff+v,58,94+ff+v,66,84+ff+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aU-6,50,aU-5,39,aU-6,50-r+5,62})
hT(g,{{30,70,37,84+ff,43,93+ff+v},{42,84,46,92+ff+v},{57,84,54,93+ff+v},{70,70,63,84+ff,58,92+ff+v}})local D=hF(50,aU+1.5,9.5,12,4.6);fJ(D);dm(bt({42,aU+O*0.4,50,aU-1,58,aU+l*0.4,50,aU+1.6}));bK(bt({44,aU+3.4,50,aU+4.8,56,aU+3.4},true),0)
elseif e==4 then hT(bt({43,aU+7,50,aU+5.5,57,aU+7,56,93+ff,50,99+ff,44,93+ff}),{{47,aU+8,48,96+ff},{53,aU+8,52,96+ff}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,n=50+jI(i)*p,66+jZ(i)*(20+ff-f%2*5);if n>aU+3 or h<38 or h>62 then bK({h,n,h+0.4,n+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};hT(p and bX(g)or g)end end
if e==2 or e==5 or e==8 then hT(bt({50,aU-6.5,57,aU-6,64,aU-0.5,56,aU-1.5,50,aU-2.4,44,aU-1.5,36,aU-0.5,43,aU-6}),{{43,aU-2,47,aU-5},{57,aU-2,53,aU-5}})
elseif e==3 or e==9 then hT(bt({50,aU-6,57,aU-5.6,65,aU-7,70,aU-10,69,aU-4,60,aU-0.6,50,aU-2.2,40,aU-0.6,31,aU-4,30,aU-10,35,aU-7,43,aU-5.6}))end
if be>=40 then d6({bt({42.5,cJ,37.5,aU-4,37,aU+1},true),bt({57.5,cJ,62.5,aU-4,63,aU+1},true)},0)end
if be>=52 then d6({bt({37,33,50,31.5,63,33},true),bt({40,29,50,27.5,60,29},true)},0)end
if be>=60 then for C,p in ipairs({-1,1})do local h=50+p*(f5+8);d6({{h,bC-1,h+p*4,bC-4},{h,bC+1,h+p*4.5,bC+1},{h,bC+3,h+p*4,bC+5.5}},0)end;d6({bt({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;kq(h,cJ-5+p*7%5,0.45)end
elseif f==3 then kq(62,aU-3,1.3)elseif f==4 then d6({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then d6({bt({50,84+ff,49.4,86+ff,50,88+ff},true),bt({35,71,33.6,74,35,77},true),bt({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bK({47.5,bC-9,48.6,bC-5},0);bK({52.5,bC-9,51.4,bC-5},0)end
if eU and eU[2]then
if eU[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+jI(i)*v;g[#g+1]=42+jZ(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+jI(i)*25;g[#g+1]=43+jZ(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,n=50+jI(i)*30,41+jZ(i)*29;q[#q+1]={h-3,n+2,h-1,n-2,h+3,n-1,h+2,n+3}end
hT(bt(g),q)else
local g=bt(eU[2]);hT(g,eU[3]);if eU.two then hT(bX(g))end
end
if eU.bun then hT(hF(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eU.crown then for p=0,8 do local i=3.5+p*0.348;hT(hF(50+jI(i)*31,36+jZ(i)*31,5.6,10,4.4))end end
if eU.braid then for p=0,4 do hT(hF(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dm({76,102,84,102,84,105,76,105,76,102})end
end
if dL==2 then for C,p in ipairs({-1,1})do bK(hF(50+p*f5,bC,8.6,18),el);bK({50+p*(f5+8.6),bC-1,50+p*r,bC-3},el)end;bK(bt({50-f5+8.4,bC-1,50,bC-3,50+f5-8.4,bC-1},true),el)elseif dL==3 then for C,p in ipairs({-1,1})do local h=50+p*f5;bK({h-9,bC-6,h+9,bC-6,h+7.5,bC+6,h-7.5,bC+6,h-9,bC-6},3);dm({h-9.5,bC-7,h+9.5,bC-7,h+9,bC-4.5,h-9,bC-4.5,h-9.5,bC-7});bK({50+p*(f5+9),bC-5,50+p*r,bC-4},2)end;bK({47,bC-3.5,53,bC-3.5},2)
elseif dL==4 then local g=bt({14,31,15,14,34,2,66,1,86,13,86,31,50,25});fJ(g);bZ(g,2,{bt({24,24,34,10,52,6},true),bt({60,23,68,12,76,12},true)},0.9);bK(g,el);dm(bt({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dL==5 then dm({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bt({32,12,36,3,44,1},true)});dm(bt({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dK(25,17,50,1);dK(25,20.5,50,1)
elseif dL==6 then
local g=bt({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});fJ(g);bK(g,el);d6({bt({26,30,38,16,58,10},true),bt({18,60,20,78,34,92},true),bt({82,60,80,78,66,92},true),bt({46,94,40,104,36,108},true),bt({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;kq(50+jI(i)*34,46+jZ(i)*36,1.6)end
elseif dL==7 then d6({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dL==8 then dm(hF(50-f5,bC,8.6,14,7.6));d6({{50-f5-7,bC-4,50-r,bC-12},{50-f5+6,bC-5,50+r-2,25}},2)
elseif dL==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bK({h,58,h,61},0);kq(h,64,2.6);if b9 then dK(h-1.2,62.6,1,1)end end
elseif dL==10 then local g=bt({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});fJ(g);bK(g,el);d6({bt({36,18,34,4,30,-2},true),bt({50,16,50,2},true),bt({64,18,66,4,70,-2},true)},0);bK(bt({23,20,50,16,77,20},true),el)
elseif dL==11 then dm(bt({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};fJ(g);bK(g,el);kq(50,10,3);dK(48.5,4,3,10);dK(46,7.5,8,2.4);dm(bt({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dL==13 then for C,p in ipairs({-1,1})do dm(hF(50+p*f5,bC,9,14,7.4))end;d6({{50-f5,bC-3,50+f5,bC-3},{50-f5-8,bC-2,50-r,bC-4},{50+f5+8,bC-2,50+r,bC-4}},1)elseif dL==12 then dm(bt({58,aU+1,70,aU+6,72,aU+3,82,aU+3,81,aU+14,73,aU+14,71,aU+9,58,aU+3.5}));dK(74,aU+3.4,6,1);d6({bt({77,aU,80,aU-6,76,aU-12,80,aU-18},true)},0)end
end
local dX,fr={},{}function dh.draw(u,h,n,iB,xo,be,c4)cf.g=u
cf.pause(3)be=be or 30
local kh=be<15 and 10 or be>=66 and 66 or be>=60 and 60 or be>=58 and 58 or be>=52 and 52 or be>=50 and 50 or be>=40 and 40 or 30
local I=iB..':'..tostring(xo)..':'..kh..':'..(c4 or 0)
local O=dX[I]if not O then
a,Q,b9=iB,{},iB>=0.7 and not dh.coarse
k6(dh.parse(xo),kh,c4)cf.pause(3)O={}for f,g in ipairs(Q)do
if f%60==0 then cf.pause(1)end
local e={g.w or 0}for k=1,#g do e[k+1]=V(g[k]+40,0,255)end
O[f]=string.pack('>s2',string.char(table.unpack(e)))
end
Q=nil
O=table.concat(O)dX[I]=O;fr[#fr+1]=I
if#fr>4 then dX[table.remove(fr,1)]=nil end
end
h,n=bd(h),bd(n)local ac=1
while ac<=#O do
local j=string.unpack('>I2',O,ac)local eC=ac+2
ac=eC+j
local r=O:byte(eC)if r>0 then local i,e,o=O:byte(eC+1,eC+3);cf.cut(h+i-40,n+e-40,o-40,r)
else
local b,D={O:byte(eC+1,ac-1)},n+cf.oy-40
for k=1,#b,2 do b[k],b[k+1]=b[k]+h-40,b[k+1]+D end
cf.g:polyline(b)end
end
end
function dh.forget()dX,fr={},{}end
dh.hash=a6
dh.dice=cf.rollHero
function dh.seed(j)c1=j%2147483647+1 end
function dh.hero(u,h,n,iB,c,c4)
c=c or Sim.st.hero
dh.draw(u,h,n,iB,c.look,c.age or Sim.Hero.age(),c4)end
function dh.who(u,h,n,iB,g,c4)if not g.look then g.look=dh.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dh.draw(u,h,n,iB,g.look,g.age or 30,c4)
end
end
do
local a=Sim
local d=a.L
local s={stack={},hits={},page=1,pages=1,screens={},heavy={}}a.U=s
local J,aO,b_,k3,oH=480,800,16,86,706
local nd=700
local wC={}local function sx(j)local x=wC[j]if not x then
local af=ctx and ctx.fonts
local ag,y=pcall(function()return af:size(j)end)
x=ag and y or af and af.small
wC[j]=x
end
return x
end
s.font=sx
local function ha(m,j)local x=sx(j);return x and x.measure and x:measure(m)or#m*j//2 end
s.width=ha
local u
local function at(h,n,m,j)u:text(h,n,m,{font=sx(j)})end
s.text=at
local function cV(h,n,r,c)u:rect(h,n,r,c,{fill=true})end
s.fill=cV
function s.round(h,n,r,c,l)l=l or 8
if l*2>c then l=c//2 end
local p=l*3//10
u:polyline({h+l,n,h+r-l,n,h+r-p,n+p,h+r,n+l,h+r,n+c-l,h+r-p,n+c-p,h+r-l,n+c,h+l,n+c,h+p,n+c-p,h,n+c-l,h,n+l,h+p,n+p,h+l,n})end
local function lh(h,n,r,c,l)l=l or 8
u:polyline({h+l-2,n+c+1,h+r-l+2,n+c+1,h+r-l,n+c+2,h+l,n+c+2})
end
function s.paper(h,n,r,c)u:rect(h,n,r,c,{fill=true,color=0})end
local oC,na={},0
local function j4(m,j,r)local I=j..':'..r..':'..m
local F=oC[I]if F then return F end
F={}for kG in(m..'\n'):gmatch('(.-)\n')do
local aB=''for fZ in kG:gmatch('%S+')do
local fX=aB==''and fZ or aB..' '..fZ
if aB~=''and ha(fX,j)>r then F[#F+1]=aB;aB=fZ else aB=fX end
end
F[#F+1]=aB
end
if na>=96 then oC,na={},0 end
na=na+1
oC[I]=F
return F
end
s.wrap=j4
a.on('begin',function()s.hits={}end);a.on('load',function()s.hits={}end)
s.TIGHT=3000
function s.lean(ai)if ai=='map'and a.TownArt then a.TownArt.forget()elseif ai=='place'and a.Map then a.Map.forget()end
if ai~='house'and ai~='repair'and a.House then a.House.forget()end
if a.memKB()<s.TIGHT then return end
a.collect()if a.memKB()<s.TIGHT-150 then return end
if ai~='map'and a.Map then a.Map.forget()end
if ai~='place'and a.TownArt then a.TownArt.forget()end
a.collect()end
function s.pad(e,gz,dt,gF)gz=math.max(0,gz)if dt()>gz then gF(gz)end
e[#e+1]={'img',282,function(u,h,n,r)local K=dt()
s.round(h,n,r,48);s.mid(h,r,n+9,a.money(K*100),26,true)local function I(o,l,C6,aR,a5)s.btn(h+o*90,n+58+l*56,C6,46,aR,a5)end
local function aa(j,xG)return function()local y=dt();gF(y>(gz-j)//xG and gz or y*xG+j)end end
for j=1,9 do I((j-1)%3,(j-1)//3,84,tostring(j),aa(j,10))end
I(0,3,84,'0',aa(0,10));I(1,3,84,'00',aa(0,100));I(2,3,84,d(-761),function()gF(dt()//10)end)I(3,0,178,d(-762),function()gF(gz)end);I(3,1,178,d(-763),function()gF(gz//2)end)I(3,2,178,d(-764),function()gF(gz//10)end);I(3,3,178,d(-765),function()gF(0)end)
end}end
function s.tabs(cW,bO,bD)return{'img',48,function(u,h,n,r)local dQ=(r-(#cW-1)*4)//#cW
for f,m in ipairs(cW)do s.btn(h+(f-1)*(dQ+4),n,dQ,40,m,function()s.page=1;bD(f)end,false,bO==f)end
end}end
local lH=0
function s.sum(bN,at,gz,aR,a5)lH=0;s.go('sum',{bN,at,gz,aR,a5})end
s.screens.sum=function(i)if not i then return{{'h',''}}end
local e={{'h',i[1]}}if i[2]then e[2]={'s',i[2]}end
s.pad(e,i[3]//100,function()return lH end,function(y)lH=y end)e[#e+1]={'b',i[4]..' '..a.money(lH*100),function()local j=lH*100
s.back();lH=0
local l=i[5](j)if type(l)=='string'then a.note(l)end
a.save()end,nil,lH<1 and d(-766)or nil}return e
end
function s.ask(bN,at,aR,a5,ct,D7)s.go('ask',{bN,at,aR,a5,ct,D7})end
function s.go(ai,ct)
local e7=s.stack[#s.stack]if e7 then e7.page=s.page end
s.stack[#s.stack+1]={ai,ct};s.page=1;oC,na={},0;s.lean(ai)end
function s.link(ai)return function()s.go(ai)end
end
function s.back()if#s.stack>1 then s.stack[#s.stack]=nil;s.page=s.stack[#s.stack].page or 1;oC,na={},0;s.lean(s.stack[#s.stack][1]);return true end
return false
end
function s.home(ai,ct)s.stack={};s.go(ai or'town',ct)end
function s.redraw()if ctx and ctx.invalidate then pcall(ctx.invalidate,ctx)end end
local function dC(h,n,r,c,a5)s.hits[#s.hits+1]={h,n,r,c,a5}end
s.hit=dC
local function fV(e)local M=e[1]
if M=='h'then e.lines=j4(e[2],26,J-2*b_);return#e.lines*32+8
elseif M=='t'then e.lines=j4(e[2],20,J-2*b_);return#e.lines*26+6
elseif M=='note'then e.lines=j4(e[2],20,J-2*b_-20);return#e.lines*26+22
elseif M=='s'then e.lines=j4(e[2],16,J-2*b_);return#e.lines*21+4
elseif M=='r'then
e.up=ha(e[2],20)>162
e.lines=j4(tostring(e[3]or''),20,J-2*b_-170)return#e.lines*26+2+(e.up and 26 or 0)elseif M=='bar'then e.up=ha(e[2],20)>162;return e.up and 56 or 28
elseif M=='slide'then return 80
elseif M=='gap'then return e[2]or 10
elseif M=='b'then
local eM=e[4]and ha(e[4],16)+14 or 0
e.lines=j4(e[2],20,J-2*b_-24-eM)e.why=e[5]and j4(e[5],16,J-2*b_-24)or nil
return#e.lines*26+16+(e.why and#e.why*21 or 0)+8
elseif M=='g'then return((#e-1)+1)//2*52
elseif M=='img'then return e[2]end
return 0
end
local function B7(e,n)local M=e[1]if M=='h'then
for k,aB in ipairs(e.lines)do at(b_,n+(k-1)*32,aB,26)end
elseif M=='t'then
for k,aB in ipairs(e.lines)do at(b_,n+(k-1)*26,aB,20)end
elseif M=='note'then
local c=#e.lines*26+12
s.round(b_,n,J-2*b_,c,6);cV(b_+5,n+6,3,c-12)for k,aB in ipairs(e.lines)do at(b_+16,n+6+(k-1)*26,aB,20)end
elseif M=='s'then
for k,aB in ipairs(e.lines)do at(b_,n+(k-1)*21,aB,16)end
elseif M=='r'then
at(b_,n,e[2],20)if e.up then n=n+26 end
for k,aB in ipairs(e.lines)do at(b_+170,n+(k-1)*26,aB,20)end
elseif M=='bar'then
local y=a.clamp(e[3],0,100)at(b_,n,e[2],20)if e.up then n=n+28 end
s.round(b_+170,n+5,222,16,5)if y>0 then cV(b_+173,n+8,math.max(2,y*216//100),10)end
at(b_+402,n,tostring(e[4]or e[3]),20)
elseif M=='slide'then
local h6=tostring(e[6]or e[3])at(b_,n,e[2],20)s.bold(J-b_-ha(h6,20),n-1,h6,20)s.scale(b_+12,n+30,J-2*b_-24,e[3],e[4],e[7]or'1',e[8]or tostring(e[4]),e[5])elseif M=='b'then
local c=#e.lines*26+16
local dS=e[5]~=nil
if dS then u:line(b_+8,n+c-1,J-b_-8,n+c-1)else s.round(b_,n,J-2*b_,c);lh(b_,n,J-2*b_,c)end
for k,aB in ipairs(e.lines)do at(b_+12,n+8+(k-1)*26,aB,20)end
if e[4]then at(J-b_-10-ha(e[4],16),n+11,e[4],16)end
if e.why then for k,aB in ipairs(e.why)do at(b_+12,n+c+2+(k-1)*21,aB,16)end end
if not dS and e[3]then dC(b_,n,J-2*b_,c,e[3])end
elseif M=='g'then
local bh=(J-2*b_-12)//2
for j=2,#e do
local h,bl=b_+(j%2)*(bh+12),n+(j-2)//2*52
s.round(h,bl,bh,44);lh(h,bl,bh,44)if e[j][3]then s.round(h+3,bl+3,bh-6,38,6);cV(h+10,bl+18,8,8)end
local m=e[j][1]local dO=ha(m,20)>bh-16 and 16 or 20
at(h+(bh-ha(m,dO))//2,bl+(dO==20 and 10 or 13),m,dO)dC(h,bl,bh,44,e[j][2])end
elseif M=='img'then e[3](u,b_,n,J-2*b_,e[2])end
end
local function iS(h,n,m,j)at(h,n,m,j);at(h+1,n,m,j)end
s.bold=iS
function s.scale(h,n,r,k,j,d3,ez,gF)if j<2 then return end
local ac=h+(r-1)*(a.clamp(k,1,j)-1)//(j-1)if ac>h then cV(h,n+12,ac-h,5)end
u:rect(h,n+12,r,5)local kC=j>21 and 21 or j
for f=1,kC do local b=h+(r-1)*(f-1)//(kC-1);u:line(b,n+19,b,n+24)end
cV(ac-9,n,19,29);s.paper(ac-7,n+2,15,25)for f=-3,3,3 do u:line(ac+f,n+7,ac+f,n+21)end
at(h-4,n+30,d3,16);at(h+r+4-ha(ez,16),n+30,ez,16)local d8=math.max(0,h-14)dC(d8,n-8,math.min(479,h+r+14)-d8,52,function(cu)gF(a.clamp(((cu-h)*(j-1)+(r-1)//2)//(r-1)+1,1,j))end)
end
local function c9(h,r,n,m,j,hl)local qP=h+(r-ha(m,j))//2;if hl then iS(qP,n,m,j)else at(qP,n,m,j)end end
s.mid=c9
function s.btn(h,n,r,c,aR,a5,hl,bm)s.round(h,n,r,c)if bm then cV(h+8,n+c-5,r-16,3)else lh(h,n,r,c)end
if hl then s.round(h+3,n+3,r-6,c-6,6)end
local dO=ha(aR,20)>r-12 and 16 or 20
c9(h,r,n+(c-dO)//2-3,aR,dO,hl or bm)if a5 then dC(h,n,r,c,a5)end
end
s.foot=lh
local function tw(h,n,c)local g,bX={},false
for f=0,c do
local r=(c//2-math.abs(f-c//2))*3//2
local i,e=h,h+r
if bX then i,e=e,i end;bX=not bX
g[#g+1]=i;g[#g+1]=n+f;g[#g+1]=e;g[#g+1]=n+f
end
u:polyline(g)end
local function pc(h,n,bo)local v=bo and-1 or 1
for p=0,1 do u:polyline({h-v*4+p,n-8,h+v*4+p,n,h-v*4+p,n+8})end
end
s.chevron=pc
local nn={{'map',{'0B-','0B-'}},{'place',{'0C0','0C0'}},{'hero',{'0C1','0C1'}},{'deals',{'0C2','0C2'}},{'journal',{'0C3','0C3'}}}
local A5={{'00D','00D'},{'00E','00E'},{'00F','00F'},{'00G','00G'},{'00H','00H'},{'00I','00I'},{'00J','00J'}}s.bare={start=true,new=true,gen=true,dead=true}s.plain={}s.dealsMore,s.spotMore,s.personMore={},{},{}local function bi()local q=a.st
local c=q and q.hero
local ax=s.stack[#s.stack]if s.plain[ax[1]]then return end
if not c or s.bare[ax[1]]then
iS(b_,8,'Life17',20)u:line(0,38,J,38)if#s.stack>1 then
s.btn(b_,738,140,48,d(-772),function()s.back()end)end
return
end
iS(8,7,a.clock(),20)iS(78,7,a.money(c.cash),20)
local h=J-8
local bV=h
for C,y in ipairs{{d(-773),c.mood,25},{d(-774),c.food,25},{d(-775),c.energy,25},{d(-776),c.health,35}}do
local m=y[1]..' '..y[2]local fn=y[2]<y[3]local r=ha(m,17)h=h-r
if fn then iS(h,9,m,17);u:rect(h-4,5,r+8,26)else at(h,9,m,17)end
h=h-12
end
if s.screens.body and ax[1]~='body'then dC(h,0,bV-h,34,s.link('body'))end
u:line(0,34,J,34);u:line(0,35,J,35)local nA=#s.stack>1
if nA then
pc(22,57,true)dC(0,36,60,44,function()s.back()end)else
for f=0,2 do cV(14,47+f*9,32,4)end
dC(0,36,60,44,s.link('menu'))
end
cV(60,36,2,44)iS(70,39,a.T(A5[a.weekday()]),17)at(70,58,string.format('%02d.%02d.%d',q.day%28+1,a.month(),a.year()),16)cV(198,36,2,44)local R=c.job
local mB=a.Hero.post(c)or d(-777)mB=a.cap(mB)local Dc=a.Town.name(a.Hero.town())
if ha(mB,17)>138 then mB=j4(mB,17,138)[1]end
iS(208,39,mB,17);at(208,58,Dc,16)dC(200,36,150,44,function()s.home('deals');s.go('work')end)for k=1,2 do
local a3=352+(k-1)*64
cV(a3,36,2,44)for f=1,k do tw(a3+33-k*7+(f-1)*13,41,14)end
c9(a3,64,59,k==1 and d(-778)or d(-779),16,true)dC(a3,36,64,44,function()a.Day.live(k==1 and 1 or 7)end)end
u:line(0,80,J,80);u:line(0,81,J,81)u:line(0,oH-1,J,oH-1)local kL=s.stack[1][1]for k,b5 in ipairs(nn)do
local a3=(k-1)*96
local bm=kL==b5[1]if bm then cV(a3+8,oH,80,6)end
a.Map.pic(u,b5[1],a3+48,743)c9(a3,96,774,a.T(b5[2]),16,bm)dC(a3,oH,96,94,function()s.home(b5[1])end)end
if s.pages>1 then
local n,dQ=656,150
s.round(b_,n,dQ,42);pc(b_+22,n+21,true);c9(b_+20,dQ-20,n+10,d(-780),20)
dC(b_,n,dQ,42,function()s.page=(s.page-2)%s.pages+1 end)c9(0,J,n+10,s.page..' / '..s.pages,20)s.round(J-b_-dQ,n,dQ,42);lh(J-b_-dQ,n,dQ,42);pc(J-b_-22,n+21);c9(J-b_-dQ,dQ-20,n+10,d(-781),20)dC(J-b_-dQ,n,dQ,42,function()s.page=s.page%s.pages+1 end)
end
end
local function y1(jE,lh)local g0,ba,fa={{}},1,0
for j,e in ipairs(jE)do
e.tall=e.tall or fV(e)local ee=jE[j+1]local bT=e.tall+((e[1]=='h'or e[1]=='s'and ee and ee[1]=='b')and ee and(ee.tall or fV(ee))or 0)if e.keep then
for B=j+1,j+e.keep do
local aI=jE[B]aI.tall=aI.tall or fV(aI)bT=bT+aI.tall
end
end
if fa>0 and fa+bT>lh-k3 then ba=ba+1;g0[ba]={};fa=0 end
if not(e[1]=='gap'and fa==0)then
g0[ba][#g0[ba]+1]=e
fa=fa+e.tall
end
end
return g0
end
function s.draw(rU)
u=rU
s.hits={}u:clear(0)local ax=s.stack[#s.stack]if not ax then return end
if s.busy then bi();c9(0,J,380,s.busy,22,true);s.hits={};return end
local jE=s.screens[ax[1]](ax[2])or{}local bc=a.saveError and d(-782)or a.said
if bc and(ax[1]=='start'or ax[1]=='hero'or not(jE[1]and jE[1][1]=='img'))then table.insert(jE,2,{'note',bc})end
local o0=not(a.st and a.st.hero)or s.bare[ax[1]]local g0=y1(jE,o0 and 730+k3-46 or 700)if#g0>1 and not o0 then g0=y1(jE,650)end
s.pages=#g0
if s.page>s.pages then s.page=s.pages end
if o0 and s.pages>1 then
local fS=s.page<s.pages and d(-781)or d(-783)s.btn(J-b_-140,738,140,48,fS,function()s.page=s.page%s.pages+1 end,true)end
local n=o0 and 46 or k3
for C,e in ipairs(g0[s.page])do B7(e,n);n=n+e.tall end
bi()end
function s.tap(h,n)for j=#s.hits,1,-1 do
local c=s.hits[j]if h>=c[1]and h<c[1]+c[3]and n>=c[2]and n<c[2]+c[4]then
a.said=nil
c[5](h,n)return true
end
end
return false
end
function s.swipe(az,y)local bB=math.abs(az)+math.abs(y)
local ax=s.stack[#s.stack]if bB>30 and ax and ax[1]=='map'and a.Map and not a.Map.big then a.said=nil;a.Map.swipe(az,y);return true end
if bB>90 and s.pages>1 then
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
local eE={lines={},peak=0,at=''}a.Log=eE
local j6,rh,Az='simlog.txt',60,40
local e7,gG,ug,y3=nil,0,false,false
local function ax()local b=s.stack[#s.stack];return b and b[1]or'-'end
local function Y()return a.st and a.st.day or 0 end
local function aB(at)local O=eE.lines
O[#O+1]='d'..Y()..' '..ax()..' '..a.memKB()..'KB '..at
if#O>rh then table.remove(O,1)end
end
function eE.text()local c=a.st and a.st.hero
local f7='LifeSim '..a.ver..' bank '..tostring(a.bankMode)..' mem '..a.memKB()..'KB peak '..eE.peak..'KB ('..eE.at..')'..(c and(' year '..a.year()..' age '..a.Hero.age()..' towns '..#a.st.towns..' people '..#c.pp)or'')
return f7..'\n== this session\n'..table.concat(eE.lines,'\n')..(e7 and('\n== the session before\n'..e7)or'')..'\n'end
function eE.keep()if not(y3 and ctx and ctx.storage)then return end
pcall(function()ctx.storage:write(j6,eE.text())end)
end
local xf,jW=nil,0
function eE.err(cZ,t,h9)if tostring(t)==xf then jW=jW+1;if jW==10 or jW==100 then aB('  the same again x'..jW)end;return end
xf,jW=tostring(t),0
aB('ERROR '..cZ..': '..tostring(t))if h9 then for b in tostring(h9):gmatch('[^\n]+')do if b:find('%.lua:%d')then aB('  '..b:gsub('^%s+',''):sub(1,120))end end end
eE.keep()end
function eE.note(at)aB(at)end
local h9
local function CD(t)h9=debug and debug.traceback and debug.traceback(tostring(t),2)or nil;return t end
function eE.call(cZ,a5,...)h9=nil
local ag,t
if xpcall then ag,t=xpcall(a5,CD,...)else ag,t=pcall(a5,...)end
if not ag then eE.err(cZ,t,h9)end
return ag,t
end
local lp=s.lean
function s.lean(ai)lp(ai)local pR=a.memKB()if pR>eE.peak then eE.peak,eE.at=pR,ai end
aB('> '..ai)gG=gG+1
if pR>=s.TIGHT and not ug then ug=true;aB('MEMORY near the end');eE.keep()
elseif pR<s.TIGHT-200 then ug=false end
if gG%12==0 then eE.keep()end
end
function eE.start()local ag,m=pcall(function()return ctx.storage:read(j6)end)if ag and type(m)=='string'then
local bw=m:match('== this session\n(.-)\n== the session before')or m:match('== this session\n(.*)$')or''
local Q={}for O in bw:gmatch('[^\n]+')do Q[#Q+1]=O end
while#Q>Az do table.remove(Q,1)end
local eA=Q[#Q]or''local f7=m:match('^[^\n]*')or''e7=f7..'\n'..table.concat(Q,'\n')..(eA:find('LEAVE',1,true)and''or'\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')
end
y3=true
aB('START '..a.ver)eE.keep()end
function eE.leave()aB('LEAVE');eE.keep()end
a.on('begin',function()aB('NEW LIFE year '..a.year())end)a.on('load',function()aB('LOADED')end)s.screens.log=function()local e={{'h',d(-784)},
{'t',d(-785)}}for O in eE.text():gmatch('[^\n]+')do e[#e+1]={'s',O}end
return e
end
end
do
local a=Sim
local cf={pause=function()end}local a7,L,N=math.floor,math.min,math.max
local function bd(y)return a7(y+0.5)end
local ap={out={},lod=0}a.Iso=ap
local iO,gL=16,30
local gO={}local ga,kd,f2,ke,jy={},0,0,479,799
local fO,ky,gC,jS=40,25,240,190
local vO,jF=0,0
local lX=(1<<gL)-1
function ap.begin(d8,bG,bV,aT,r,c,a9,bp)kd,f2,ke,jy=d8,bG,bV,aT
fO,ky,gC,jS=r,c,a9,bp
local j=(aT-bG+1)*iO
ga=table.create and table.create(j,1)or{}gO=table.create and table.create(j,1)or{}for f=0,j do ga[f],gO[f]=0,0 end
ap.out={}end
function ap.at(az,y)vO,jF=az,y end
local function _(az,y,H)az,y=az+vO,y+jF;return gC+(az-y)*fO,jS+(az+y)*ky-(H or 0)end
ap.P=_
local fv=0
local T,aC={},{}local function aI(g,j,bl)local i,e=1e9,-1e9
local cu,bu=g[j-1],g[j]for f=1,j,2 do
local hX,g1=g[f],g[f+1]
if(bu<=bl and g1>=bl)or(g1<=bl and bu>=bl)then
local h,H=cu,hX
if bu~=g1 then h=cu+(bl-bu)*(hX-cu)/(g1-bu);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cu,bu=hX,g1
end
return i,e
end
local function eo(g)local j=#g
local d3,ez=1e9,-1e9
for f=2,j,2 do local n=g[f];if n<d3 then d3=n end;if n>ez then ez=n end end
local bG,aT=N(f2,a7(d3+0.5)),L(jy,a7(ez+0.5))if bG>aT then return end
fv=fv+(aT-bG)*3
for n=bG,aT do T[n],aC[n]=1e9,-1e9 end
local cu,bu=g[j-1],g[j]for f=1,j,2 do
local hX,g1=g[f],g[f+1]
local et,e2,fw,f0=cu,bu,hX,g1
if e2>f0 then et,e2,fw,f0=fw,f0,et,e2 end
local aZ,au=-(-e2//1)|0,f0//1|0
if aZ<bG then aZ=bG end;if au>aT then au=aT end
if e2==f0 then
if aZ==au then
if fw<et then et,fw=fw,et end
if et<T[aZ]then T[aZ]=et end;if fw>aC[aZ]then aC[aZ]=fw end
end
elseif aZ<=au then
local v=(fw-et)/(f0-e2)local h=et+(aZ-e2)*v
for n=aZ,au do
if h<T[n]then T[n]=h end;if h>aC[n]then aC[n]=h end
h=h+v
end
end
cu,bu=hX,g1
end
if bG<d3 then T[bG],aC[bG]=aI(g,j,d3)end
if aT>ez then T[aT],aC[aT]=aI(g,j,ez)end
local ac=(bG-f2)*iO
for n=bG,aT do
local i,e=(T[n]+0.5)//1|0,(aC[n]+0.5)//1|0
if i<0 then i=0 end;if e>479 then e=479 end
if i<=e then
local m6,qW=ac+i//gL,ac+e//gL
local A,t=lX<<(i%gL)&lX,lX>>(gL-1-e%gL)if m6==qW then ga[m6]=ga[m6]|(A&t)else
ga[m6]=ga[m6]|A
for r=m6+1,qW-1 do ga[r]=lX end
ga[qW]=ga[qW]|t
end
end
ac=ac+iO
end
end
ap.mark=eo
local bO
local function aa(h,n)local j=#bO
if j>=112 then local aZ=bO;bO={aZ[j-1],aZ[j]};j=2;ap.out[#ap.out+1]=bO end
bO[j+1]=h;bO[j+2]=n
end
local d6=0
local function eC(h,n)bO={h,n};ap.out[#ap.out+1]=bO;d6=d6+1;if d6>=150 then d6=0;cf.pause(1)end end
local function es(h,n)local j=#bO;if bO[j-1]~=h or bO[j]~=n then aa(h,n)end end
local function ad(g)if fv>2500 then fv=0;cf.pause(8)end
local ga,gO,kd,f2,ke,jy=ga,gO,kd,f2,ke,jy
local bm=false
local fw,f0=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for f=3,#g-1,2 do
local et,e2=fw,f0
fw,f0=(g[f]+0.5)//1|0,(g[f+1]+0.5)//1|0
local cG,c6=fw-et,f0-e2
local j,A=cG<0 and-cG or cG,c6<0 and-c6 or c6
if A>j then j=A end
fv=fv+j+2
local ql=f==3 and 0 or 1
if e2<f2 and f0<f2 or e2>jy and f0>jy or et<kd and fw<kd or et>ke and fw>ke then
bm=false
elseif et<kd or fw<kd or et>ke or fw>ke or e2<f2 or f0<f2 or e2>jy or f0>jy then
local da,df=j>0 and cG/j or 0,j>0 and c6/j or 0
local hS,gY=et,e2
for p=ql,j do
local h,n=(et+da*p+0.5)//1|0,(e2+df*p+0.5)//1|0
local r,jD=0,0
local c1=h>=kd and h<=ke and n>=f2 and n<=jy
if c1 then r=(n-f2)*iO+h//gL;jD=1<<(h%gL);c1=ga[r]&jD==0 end
if c1 then
if not bm then eC(h,n);bm=true end
gO[r]=gO[r]|jD
elseif bm then es(hS,gY);bm=false end
hS,gY=h,n
end
elseif cG==0 then
local cc=c6<0 and-1 or 1
local jD,si=1<<(et%gL),cc*iO
local r=(e2+cc*ql-f2)*iO+et//gL
for p=ql,j do
if ga[r]&jD==0 then
if not bm then eC(et,e2+cc*p);bm=true end
gO[r]=gO[r]|jD
elseif bm then es(et,e2+cc*(p-1));bm=false end
r=r+si
end
else
local da,df=cG/j,c6/j
local an,hK=et+0.5,e2-f2+0.5
for p=ql,j do
local h,n=(an+da*p)//1|0,(hK+df*p)//1|0
local r,jD=n*iO+h//gL,1<<(h%gL)if ga[r]&jD==0 then
if not bm then eC(h,n+f2);bm=true end
gO[r]=gO[r]|jD
elseif bm then es((an+da*(p-1))//1|0,((hK+df*(p-1))//1|0)+f2);bm=false end
end
end
if bm then es(fw,f0)end
end
end
ap.path=ad
local function aB(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
ad(g)end
ap.line=aB
local function fc(b)local g={}for f=1,#b,3 do g[#g+1],g[#g+2]=_(b[f],b[f+1],b[f+2])end
eo(g)end
ap.cover=fc
local function i_(b0,b8,a3,a4,a9,bp,cG,c6,cc)if ap.lod>0 then cc=cc+ap.lod end
local d2=N(math.abs(a3-b0),math.abs(a4-b8),math.abs(a9-cG))
local j=a7(d2/cc)if j<1 then return end
local g,bX={},false
for f=1,j do
local b=f/(j+1)local bV,aT,cv,cw=b0+(a3-b0)*b,b8+(a4-b8)*b,cG+(a9-cG)*b,c6+(bp-c6)*b
if bX then bV,aT,cv,cw=cv,cw,bV,aT end
bX=not bX
g[#g+1]=bV;g[#g+1]=aT;g[#g+1]=cv;g[#g+1]=cw
end
ad(g)end
ap.hatch=i_
local function lC(i,e,o,v,cc)local b0,b8=_(i[1],i[2],i[3]);local a3,a4=_(e[1],e[2],e[3]);local a9,bp=_(o[1],o[2],o[3]);local cG,c6=_(v[1],v[2],v[3])i_(b0,b8,a3,a4,a9,bp,cG,c6,cc)end
local function F5(b0,b8,a3,a4,H,c,j,r)
local g={}local d2=a3-b0
for f=1,j do
local o=b0+d2*f/(j+1)-r/2
for p=0,r-1 do
local h=o+p
local n=b8+(a4-b8)*(h-b0)/d2-H
local i,e=n,n-c
if p%2==1 then i,e=e,i end
g[#g+1]=h;g[#g+1]=i;g[#g+1]=h;g[#g+1]=e
end
if r%2==1 then local h=o+r-1;g[#g+1]=h;g[#g+1]=b8+(a4-b8)*(h-b0)/d2-H end
end
if#g>=4 then ad(g)end
end
local function cY(aV,bR,aJ,aW,fL,dW,D)D=D or{}local hS,gY=_(aV,aW,fL);local gZ,cI=_(aJ,aW,fL);local gE,mV=_(aJ,bR,fL)local c=dW-fL
local x=D.fl or 1
local ss=c/x
local F1=N(2,L(D.wh or 5,a7(ss*0.5)))if(D.nl or 0)>0 then for f=0,x-1 do F5(hS,gY,gZ,cI,f*ss+ss*0.32,F1,D.nl,D.w or 2)end end
if(D.dark or 3)>0 then i_(gZ,cI,gE,mV,gE,mV-c,gZ,cI-c,D.dark or 3)end
aB({aV,aW,fL,aJ,aW,fL,aJ,bR,fL,aJ,bR,dW,aJ,aW,dW,aJ,aW,fL,aJ,aW,dW,aV,aW,dW,aV,aW,fL})fc({aV,aW,fL,aJ,aW,fL,aJ,bR,fL,aJ,bR,dW,aJ,aW,dW,aV,aW,dW})end
ap.walls=cY
local function ip(aV,bR,aJ,aW,H,fE)
fE=fE or 0.06
aB({aV,aW,H,aV,bR,H,aJ,bR,H,aJ,aW,H,aV,aW,H})if fE>0 then aB({aV+fE,aW-fE,H,aV+fE,bR+fE,H,aJ-fE,bR+fE,H,aJ-fE,aW-fE,H,aV+fE,aW-fE,H})end
fc({aV,aW,H,aV,bR,H,aJ,bR,H,aJ,aW,H})end
ap.flat=ip
local function hL(aV,bR,aJ,aW,H,l,rJ,cc)
local t=0.035
aV,bR,aJ,aW=aV-t,bR-t,aJ+t,aW+t
cc=cc or 3
if rJ=='v'then
local A=(aV+aJ)/2
lC({aJ,aW,H},{aJ,bR,H},{A,bR,H+l},{A,aW,H+l},N(2,cc-1))aB({aV,aW,H,aJ,aW,H,A,aW,H+l,aV,aW,H,A,aW,H+l,A,bR,H+l,aJ,bR,H,aJ,aW,H})fc({aV,aW,H,aJ,aW,H,aJ,bR,H,A,bR,H+l,A,aW,H+l})
else
local A=(bR+aW)/2
lC({aV,aW,H},{aJ,aW,H},{aJ,A,H+l},{aV,A,H+l},cc+2)lC({aJ,aW,H},{aJ,bR,H},{aJ,A,H+l},{aJ,A,H+l},2)aB({aJ,bR,H,aJ,aW,H,aJ,A,H+l,aJ,bR,H,aJ,aW,H,aV,aW,H,aV,A,H+l,aJ,A,H+l})fc({aV,aW,H,aJ,aW,H,aJ,bR,H,aJ,A,H+l,aV,A,H+l})
end
end
ap.gable=hL
local function f8(aV,bR,aJ,aW,H,l,cc)local t=0.035
aV,bR,aJ,aW=aV-t,bR-t,aJ+t,aW+t
local mk,ml=aJ-aV,aW-bR
local i,e,o,v
if mk>=ml then i,e,o,v=aV+ml/2,bR+ml/2,aJ-ml/2,bR+ml/2 else i,e,o,v=aV+mk/2,aW-mk/2,aV+mk/2,bR+mk/2 end
cc=cc or 3
local qd,jT={i,e,H+l},{o,v,H+l}if mk>=ml then
lC({aV,aW,H},{aJ,aW,H},jT,qd,cc+2);lC({aJ,aW,H},{aJ,bR,H},jT,jT,2)aB({aV,aW,H,aJ,aW,H,aJ,bR,H,o,v,H+l,aJ,aW,H,o,v,H+l,i,e,H+l,aV,aW,H})fc({aV,aW,H,aJ,aW,H,aJ,bR,H,o,v,H+l,i,e,H+l})else
lC({aV,aW,H},{aJ,aW,H},qd,qd,cc+2);lC({aJ,aW,H},{aJ,bR,H},jT,qd,2)
aB({aV,aW,H,aJ,aW,H,aJ,bR,H,o,v,H+l,i,e,H+l,aJ,aW,H,i,e,H+l,aV,aW,H})fc({aV,aW,H,aJ,aW,H,aJ,bR,H,o,v,H+l,i,e,H+l})end
end
ap.hip=f8
local function EH(az,y,l,fF,fL,dW,bL,pk)local h,n=_(az,y,0)local f=ky/fO
local g={}local function vw(a9,bp,kM,aZ,au,j)for p=0,j do local i=aZ+(au-aZ)*p/j;g[#g+1]=a9+kM*math.cos(i);g[#g+1]=bp+kM*f*math.sin(i)end end
local j=l>=7 and 8 or 4
if bL=='dome'or bL=='cone'then
local p={}local c=bL=='dome'and fF or fF*2
if bL=='dome'then for B=0,8 do local i=math.pi*(1-B/8);p[#p+1]=h+fF*math.cos(i);p[#p+1]=n-dW-c*math.sin(i)end
else p={h-fF-1,n-dW,h,n-dW-c,h+fF+1,n-dW}end
for B=1,L(4,a7(fF/2))do local i=B/(a7(fF/2)+1);local b=bL=='dome'and(1-i*i)^0.5 or 1-i
p[#p+1]=h+fF*i;p[#p+1]=n-dW+1;p[#p+1]=h+fF*i;p[#p+1]=n-dW-c*b;p[#p+1]=h+fF*i;p[#p+1]=n-dW+1 end
ad(p)local A={}if bL=='dome'then for B=0,8 do local i=math.pi*(1-B/8);A[#A+1]=h+fF*math.cos(i);A[#A+1]=n-dW-c*math.sin(i)end else A={h-fF-1,n-dW,h,n-dW-c,h+fF+1,n-dW}end
eo(A)else
vw(h,n-dW,fF,0,2*math.pi,2*j);ad(g);eo(g);g={}end
if(pk or 2)>0 and l>=2 then
local p,bX={},false
local i=l*0.25
while i<l do
local b=i/l
local bl=(1-b*b)^0.5*f
local bV,aT,cv,cw=h+i,n-fL+l*bl,h+fF*b,n-dW+fF*bl
if bX then bV,aT,cv,cw=cv,cw,bV,aT end
bX=not bX
p[#p+1]=bV;p[#p+1]=aT;p[#p+1]=cv;p[#p+1]=cw
i=i+(pk or 2)+ap.lod
end
if#p>=4 then ad(p)end
end
g={h-fF,n-dW}vw(h,n-fL,l,math.pi,0,j)g[#g+1]=h+fF;g[#g+1]=n-dW
ad(g);eo(g)end
ap.round=EH
local function po(az,y,l,Ds)local h,n=_(az,y,0)
local g={}for p=0,12 do local i=math.pi*p/6;g[#g+1]=h+l*math.cos(i);g[#g+1]=n+l*ky/fO*math.sin(i)end
ad(g);if Ds then eo(g)end
end
ap.disc=po
local function bk(az,y,m,mn)local h,n=_(az,y,0)if mn then
local g,r={},m*0.36
for p=0,3 do
local bl=n-m+m*0.27*p
local i=r*(0.25+p*0.25)g[#g+1]=h+i*0.45;g[#g+1]=bl;g[#g+1]=h-i;g[#g+1]=bl+m*0.2;g[#g+1]=h+i;g[#g+1]=bl+m*0.2
g[#g+1]=h+1;g[#g+1]=bl+m*0.05;g[#g+1]=h+i*0.8;g[#g+1]=bl+m*0.13
end
g[#g+1]=h;g[#g+1]=n-2;g[#g+1]=h;g[#g+1]=n
ad(g);eo({h,n-m,h-r,n-2,h+r,n-2})
else
local l=m*0.36
local bp=n-m*0.62
local g,A={h,n,h,bp+l},{}for p=0,9 do
local i=math.pi/2+p*math.pi*2/9
local B=l*(0.92+(p*7+a7(h))%3*0.1)g[#g+1]=h+B*math.cos(i);g[#g+1]=bp+B*math.sin(i);A[#A+1]=g[#g-1];A[#A+1]=g[#g]end
local p=1
while p<l*1.5 do
local bl=bp+l*0.75-p
local iq=N(0,l*l-(bl-bp)*(bl-bp))^0.5
local i,e=h+iq*0.1,h+iq*0.9
if a7(p/2)%2==1 then i,e=e,i end
g[#g+1]=i;g[#g+1]=bl;g[#g+1]=e;g[#g+1]=bl
p=p+2+ap.lod
end
ad(g);eo(A);eo({h-1,n,h+1,n,h+1,bp,h-1,bp})end
end
ap.tree=bk
function ap.flag(az,y,H,c)
local h,n=_(az,y,H)ad({h,n,h,n-c,h+8,n-c+1,h+8,n-c+5,h,n-c+5,h,n-c+2,h+8,n-c+3})end
function ap.cross(az,y,H,m)local h,n=_(az,y,H)ad({h,n,h,n-m,h,n-m*0.65,h-m*0.3,n-m*0.65,h+m*0.3,n-m*0.65})end
function ap.redcross(az,y,H,m)local h,n=_(az,y,H)local i=m/2
local g={}for p=-1,1 do g[#g+1]=h-i+2;g[#g+1]=n+p;g[#g+1]=h+i-2;g[#g+1]=n+p end
ad(g);g={}for p=-1,1 do g[#g+1]=h+p;g[#g+1]=n-i+2;g[#g+1]=h+p;g[#g+1]=n+i-2 end
ad(g)g={h-i,n-i,h+i,n-i,h+i,n+i,h-i,n+i,h-i,n-i}ad(g);eo(g)end
function ap.smoke(az,y,H,m)
local h,n=_(az,y,H)local g={}for p=0,3 do
local a9,bp,l=h+3+p*m*0.9,n-3-p*m*0.55,2+p*1.3
for i=0,5 do g[#g+1]=a9-l*math.cos(i*1.05);g[#g+1]=bp-l*math.sin(i*1.05)end
end
ad(g)end
function ap.car(az,y,rC)local h,n=_(az,y,0)local f=ky/fO*(rC and 1 or-1)local g={}
for p=0,3 do local i,e=-5,5;if p%2==1 then i,e=e,i end;g[#g+1]=h+i;g[#g+1]=n+i*f-p;g[#g+1]=h+e;g[#g+1]=n+e*f-p end
ad(g)ad({h-3,n-3*f-4,h-2,n-2*f-6,h+2,n+2*f-6,h+3,n+3*f-4})eo({h-5,n-5*f-4,h+5,n+5*f-4,h+5,n+5*f,h-5,n-5*f})end
local Gb,Fb,FJ=string.byte,string.pack,table.unpack
local oI,ck={},{}function ap.pack(g)local j=#g
local x=oI[j]if not x then x='>'..string.rep('I2',j);oI[j]=x end
for f=1,j do
local y=math.floor(g[f]+0.5)+1024
ck[f]=y<0 and 0 or y>65535 and 65535 or y
end
return Fb(x,FJ(ck,1,j))end
local Fm,FB=string.unpack,table.pack
function ap.unpack(m)local j=#m//2
local x=oI[j]if not x then x='>'..string.rep('I2',j);oI[j]=x end
local g=FB(Fm(x,m))g[j+1],g.n=nil,nil
for B=1,j do g[B]=g[B]-1024 end
return g,j
end
function ap.show(u,F)for f=1,#F do
local g,j=F[f],nil
if type(g)=='string'then g,j=ap.unpack(g)else j=#g end
if j>=4 then u:polyline(g)elseif j==2 then u:line(g[1],g[2],g[1],g[2])end
end
end
function ap.tidy(cX)cX=cX or 18
local j5=13
local fi,j=ap.out,0
for C,g in ipairs(fi)do
local d2=0
for f=1,#g-3,2 do
local i,e=g[f+2]-g[f],g[f+3]-g[f+1]if i<0 then i=-i end;if e<0 then e=-e end
d2=d2+(i>e and i or e);if d2>=3 then break end
end
if d2>=3 then j=j+1;fi[j]=g end
end
for k=#fi,j+1,-1 do fi[k]=nil end
ap.out,ga,T,aC,bO={},{},{},{},nil
local hM={}local function cs(h,n,y)local I=(n//j5)*64+h//j5;local o=hM[I];if not o then o={};hM[I]=o end;o[#o+1]=y end
for f=1,j do local g=fi[f];cs(g[1],g[2],f);cs(g[#g-1],g[#g],-f)end
local function FT(et,e2,fw,f0,v)if v<=2 then return true end
local tb=0
local gO=gO
local da,df=(fw-et)/v,(f0-e2)/v
local an,hK=et+0.5,e2-f2+0.5
for p=1,v-1 do
local h=(an+da*p)//1|0
if gO[((hK+df*p)//1|0)*iO+h//gL]>>h%gL&1==0 then tb=tb+1;if tb>1 then return false end end
end
return true
end
local function DH(h,n)local aq,cQ=nil,cX+1
local a9,bp=h//j5,n//j5
for d4=0,2 do
for kw=bp-d4,bp+d4 do for kv=a9-d4,a9+d4 do
if d4==0 or kw==bp-d4 or kw==bp+d4 or kv==a9-d4 or kv==a9+d4 then
local o=hM[kw*64+kv]if o then
for B=#o,1,-1 do
local y=o[B]local f=y<0 and-y or y
if not fi[f]then o[B]=o[#o];o[#o]=nil
else
local g=fi[f]local cu,bu=g[1],g[2]if y<0 then cu,bu=g[#g-1],g[#g]end
local v=N(math.abs(cu-h),math.abs(bu-n))if v<cQ and FT(h,n,cu,bu,v)then aq,cQ=y,v end
end
end
end
end
end end
if aq and cQ<=d4*j5 then break end
end
return aq
end
local cr,lJ={},0
local bO
local ue=0
local function aa(h,n)if#bO>=112 then local i,e=bO[#bO-1],bO[#bO];bO={i,e};cr[#cr+1]=bO end
if bO[#bO-1]~=h or bO[#bO]~=n then bO[#bO+1]=h;bO[#bO+1]=n end
end
for m=1,j do
if fi[m]then
bO={};cr[#cr+1]=bO
local y=m
while y do
local f=y<0 and-y or y
local g=fi[f]fi[f]=false
if y>0 then
if#bO+#g<=112 then
local j,aZ=#bO,1
if j>0 and bO[j-1]==g[1]and bO[j]==g[2]then aZ=3 end
table.move(g,aZ,#g,j+1,bO)else for B=1,#g,2 do aa(g[B],g[B+1])end end
else for B=#g-1,1,-2 do aa(g[B],g[B+1])end end
ue=ue+1;if ue%25==0 then cf.pause(8)end
y=DH(bO[#bO-1],bO[#bO])end
while lJ<#cr do
lJ=lJ+1
cr[lJ]=ap.pack(cr[lJ])end
end
end
ap.out=cr
ga,gO={},{}return cr
end
end
do
local a=Sim
local ap,ae,w,bU,a6=a.Iso,a.K,a.Town,a.W,a.hash
local a7,L,N=math.floor,math.min,math.max
local function bd(y)return a7(y+0.5)end
local V=a.clamp
local cY,ip,hL,f8,eI,bk,aB,fc,_=ap.walls,ap.flat,ap.gable,ap.hip,ap.round,ap.tree,ap.line,ap.cover,ap.P
local eg=6
local he,iH,q8,k3,nd,q9=40,30,240,130,526,165
local db={cache=nil}a.TownArt=db
local function ea(az,y,r,v,c,l,rJ,tk)hL(az,y,az+r,y+v,c,l,rJ);cY(az,y,az+r,y+v,0,c,{nl=tk or 2,wh=4})end
local function er(aV,bR,aJ,aW,c,Cw,tk,r)ip(aV,bR,aJ,aW,c);cY(aV,bR,aJ,aW,0,c,{nl=tk,fl=Cw,w=r or 2})end
local function BR(aV,aW,aJ,fL,dW,j)local b={}for f=0,j-1 do
local az=aV+(aJ-aV)*(f+0.5)/j
local h,n=_(az,aW,0)for p=0,2 do local i,e=n-fL,n-dW;if p%2==1 then i,e=e,i end;b[#b+1]=h-1+p;b[#b+1]=i;b[#b+1]=h-1+p;b[#b+1]=e end
if f<j-1 then local cv,cw=_(aV+(aJ-aV)*(f+1.5)/j,aW,0);b[#b+1]=h+1;b[#b+1]=n-dW;b[#b+1]=cv-1;b[#b+1]=cw-dW;b[#b+1]=cv-1;b[#b+1]=cw-fL end
end
ap.path(b)end
local function ot(aV,bR,aJ,aW,c,l,j)hL(aV,bR,aJ,aW,c,l,'v',3)BR(aV+0.02,aW,aJ-0.02,1,c-1,j)cY(aV,bR,aJ,aW,0,c,{})aB({aV-0.04,aW+0.05,0,aJ+0.04,aW+0.05,0,aJ+0.04,bR,0})end
local function lg(aV,bR,aJ,aW)local b={}
local function eq(i,e,o,v,j)for f=0,j do local p=f/j;local az,y=i+(o-i)*p,e+(v-e)*p;for C,H in ipairs({3,5,0,3})do b[#b+1]=az;b[#b+1]=y;b[#b+1]=H end end end
eq(aV,aW,aJ,aW,7);eq(aJ,aW,aJ,bR,7)aB(b)end
local function l9(aV,bR,aJ,aW,j)local b={}for f=0,j do local az=aV+(aJ-aV)*f/j;local i,e=bR,aW;if f%2==1 then i,e=e,i end;for C,r in ipairs({az,i,0,az,e,0})do b[#b+1]=r end end
aB(b)end
local function hZ(y)local b={}for f=0,10 do local az=f/10;for C,r in ipairs({az,y-0.03,0,az,y+0.07,0,az,y+0.04,0,L(1,az+0.1),y+0.04,0,L(1,az+0.1),y,0,az,y,0,az,y-0.03,0})do b[#b+1]=r end end
aB(b)end
local function lO(aV,aJ,y,c,fY)ip(aV,y-0.05,aJ,y+0.05,c,0);cY(aV,y-0.05,aJ,y+0.05,1,c,{nl=fY,wh=3,dark=2})end
local function rI(aV,aJ,y,H)local b={}for f=0,6 do local az=aV+(aJ-aV)*f/6;for C,r in ipairs(f%2==0 and{az,y,H,az,y+0.1,H-4}or{az,y+0.1,H-4,az,y,H})do b[#b+1]=r end end
for C,r in ipairs({aJ,y+0.1,H-4,aV,y+0.1,H-4,aV,y,H,aJ,y,H})do b[#b+1]=r end
aB(b);fc({aV,y,H,aJ,y,H,aJ,y+0.1,H-4,aV,y+0.1,H-4})
end
local function nD(az,y,c)local h,n=_(az,y,0)local b={}for p=0,3 do local i,e=n+p*0.6,n+p*0.6-c;if p%2==1 then i,e=e,i end;b[#b+1]=h+p;b[#b+1]=i;b[#b+1]=h+p;b[#b+1]=e end
ap.path(b)end
local function gP()local i,e={_(0.1,0.9,4)},{_(0.9,0.9,20)}for p=0,1 do ap.path({i[1],i[2]-p,e[1],e[2]-p});local o,v={_(0.1,0.9,22)},{_(0.9,0.9,2)};ap.path({o[1],o[2]-p,v[1],v[2]-p})end
end
local aG={}aG[1]=function(m)bk(0.86,0.86,13);bk(0.62,0.92,12)ap.flag(0.5,0.4,24,14);f8(0.14,0.2,0.86,0.58,17,8);nD(0.5,0.58,7);cY(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
aG[2]=function()ap.flag(0.42,0.42,40,10);eI(0.42,0.42,9,9,20,29,'dome')
ot(0.3,0.5,0.56,0.8,15,7,4)er(0.1,0.16,0.88,0.6,18,2,8);bk(0.85,0.85,13);bk(0.1,0.9,12);return 46
end
aG[3]=function()ap.redcross(0.42,0.34,46,13)er(0.52,0.54,0.88,0.84,13,1,3);er(0.14,0.16,0.74,0.54,36,4,6);ap.car(0.3,0.8,true);bk(0.12,0.78,11);return 56
end
aG[22]=function()ap.redcross(0.4,0.4,30,11);er(0.16,0.2,0.7,0.62,21,2,5);bk(0.84,0.7,15);bk(0.8,0.88,12);bk(0.4,0.86,10);return 40 end
aG[23]=function()ea(0.12,0.18,0.6,0.36,15,10,'u',5);bk(0.84,0.36,15);bk(0.86,0.66,14);aB({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});lg(0.08,0.1,0.94,0.92);return 34 end
aG[4]=function()ap.car(0.5,0.88,true);ap.flag(0.36,0.36,24,13)ip(0.16,0.18,0.76,0.66,22);nD(0.46,0.66,8)cY(0.16,0.18,0.76,0.66,18,22,{dark=1});cY(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
aG[5]=function()ip(0.14,0.56,0.86,0.8,11,0);lO(0.2,0.5,0.7,7,5);lO(0.55,0.85,0.7,7,5)
aB({0.16,0.8,0,0.16,0.8,11});aB({0.5,0.8,0,0.5,0.8,11});aB({0.84,0.8,0,0.84,0.8,11})er(0.14,0.16,0.6,0.4,14,1,5,3);bk(0.8,0.28,14);return 24
end
aG[6]=function()lO(0.02,0.3,0.84,9,4);lO(0.34,0.62,0.84,9,4);lO(0.66,0.9,0.84,10,2);hZ(0.84)
local h,n=_(0.5,0.56,33)f8(0.4,0.36,0.6,0.56,40,12);ap.path({h-6,n-6,h-2,n-5,h-2,n,h-6,n-1,h-6,n-6,h-4,n-3,h-3,n-4});cY(0.4,0.36,0.6,0.56,14,40,{})f8(0.08,0.28,0.92,0.58,14,8);cY(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
aG[7]=function()lO(0.3,0.62,0.8,8,0);lO(0.64,0.86,0.8,12,1);hZ(0.8);ea(0.12,0.14,0.34,0.46,13,8,'v',1);ea(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
aG[8]=function()for f=2,0,-1 do er(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
aB({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aB({0.55,0.6,34,0.55,0.6,18})
ea(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
aG[9]=function(m)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bk(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if m%2==0 then
local h,n=_(0.5,0.5,34);ap.path({h,n-13,h-2,n-11,h-2,n-8,h+2,n-8,h+2,n-11,h,n-13,h,n-8,h-4,n-5,h+6,n-9,h-4,n-5,h-2,n,h+2,n,h+3,n-7});eI(0.5,0.5,3,3,8,34)
else eI(0.5,0.5,4,1,8,44)end
er(0.4,0.4,0.6,0.6,8,1,0);ap.disc(0.5,0.5,17);ap.disc(0.5,0.5,24)for f=0,5 do local i=f*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bk(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
aG[10]=function()
local h,n=_(0.44,0.68,13);ap.path({h-7,n-4,h+5,n+3,h+5,n-5,h-7,n-12,h-7,n-4,h-7,n-12,h-1,n-3,h+5,n-5})f8(0.16,0.22,0.74,0.66,20,9);cY(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bk(0.86,0.56,14);bk(0.6,0.88,11);return 36
end
aG[20]=function(m,cU)local c=cU>=1950 and 52 or 34;er(0.24,0.22,0.68,0.64,c,a7(c/7),5);er(0.16,0.2,0.86,0.8,8,1,7);return c+6 end
aG[11]=function()f8(0.66,0.24,0.84,0.42,42,9);cY(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})ip(0.12,0.26,0.64,0.68,17);for f=0,2 do local aV,aJ=0.16+f*0.16,0.27+f*0.16;aB({aV,0.68,0,aV,0.68,11,aJ,0.68,11,aJ,0.68,0,aV,0.68,4,aJ,0.68,4,aJ,0.68,8,aV,0.68,8})end
cY(0.12,0.26,0.64,0.68,0,17,{});ap.car(0.46,0.88,true);return 54
end
aG[12]=function()ot(0.2,0.14,0.8,0.7,19,12,6);bk(0.12,0.88,11);bk(0.9,0.82,12);return 38 end
aG[13]=function(m,C,C,co)if not co then ap.smoke(0.2,0.2,60,8);ap.smoke(0.4,0.2,50,7)end
eI(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aV,aJ=0.08+f*0.17,0.25+f*0.17
aB({aV,0.84,14,aV,0.84,23,aJ,0.84,14,aJ,0.38,14,aV,0.38,23,aV,0.84,23})local i,e={_(aV,0.84,23)},{_(aV,0.38,23)};local o,v={_(aJ,0.38,14)},{_(aJ,0.84,14)}ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fc({aV,0.84,14,aV,0.84,23,aV,0.38,23,aJ,0.38,14,aJ,0.84,14})
end
cY(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eI(0.2,0.2,4,3,0,60);eI(0.4,0.2,4,3,0,50);lg(0.04,0.04,0.96,0.95);return 62
end
aG[14]=function()local h,n=_(0.56,0.7,0)ap.path({h-20,n-12,h-22,n-20,h-18,n-19,h-13,n-12,h+12,n+3,h+16,n+7,h+10,n+7,h-18,n-9,h-20,n-12})
ap.path({h-2,n-5,h+12,n-15,h+17,n-14,h+6,n-1});ap.path({h-5,n-2,h-16,n+8,h-11,n+9,h+4,n+3,h-6,n-2,h-15,n+8})ap.mark({h-22,n-20,h-18,n-19,h-13,n-12,h+16,n+7,h+10,n+7,h-18,n-9});ap.mark({h-2,n-5,h+12,n-15,h+17,n-14,h+6,n-1});ap.mark({h-5,n-2,h-16,n+8,h-11,n+9,h+4,n+3})
aB({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do aB({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
ea(0.14,0.1,0.42,0.34,10,10,'v',0);eI(0.78,0.26,3,3,0,22);return 30
end
aG[15]=function(C,C,C,co)if not co then ap.smoke(0.74,0.6,38,9)end
eI(0.74,0.64,14,9,0,36);eI(0.3,0.72,14,9,0,34)er(0.16,0.14,0.7,0.4,20,2,6);eI(0.84,0.2,3,2,0,54);return 56
end
aG[16]=function()eI(0.48,0.48,11,13,26,40,'cone')aB({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});eI(0.48,0.48,3,3,0,26)
ea(0.1,0.16,0.26,0.24,8,6,'u',1);bk(0.84,0.82,12);bk(0.14,0.82,13);return 68
end
aG[17]=function()for C,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,n=_(o[1],o[2],5);ap.path({h-13,n,h+13,n,h,n-8,h,n+8});eI(o[1],o[2],15,15,0,5)end;ea(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
aG[18]=function(m)for C,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,n=_(o[1],o[2],0);local l=o[3]local b={h-l,n,h-l*0.6,n-l*0.5,h-l*0.3,n-l*0.45,h,n-l*0.8,h+l*0.3,n-l*0.55,h+l*0.7,n-l*0.4,h+l,n,h-l,n}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,n-2-f%3*2,i+4,n-4-f%2*2,i+3,n-1})end
ap.mark(b)end
return 18
end
aG[19]=function(m)local c=m%3==0 and 24 or 15
rI(0.18,0.68,0.64,11)if c>20 then ip(0.16,0.22,0.7,0.64,c)else f8(0.16,0.22,0.7,0.64,c,8)end
if c>20 then cY(0.16,0.22,0.7,0.64,12,c,{nl=5,wh=5})end
cY(0.16,0.22,0.7,0.64,0,L(c,12),{nl=3,w=5,wh=4});if c<=20 then cY(0.16,0.22,0.7,0.64,12,c,{})end
bk(0.86,0.5,12);bk(0.5,0.9,10);return c+10
end
aG[21]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do hL(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);aB({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});aB({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});er(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
aG.hall=function(m)ap.flag(0.46,0.5,70,12);f8(0.37,0.42,0.57,0.62,46,24,2)local h,n=_(0.47,0.62,38);ap.path({h-3,n-3,h+3,n,h+3,n+5,h-3,n+2,h-3,n-3,h,n+1,h+1,n-2})cY(0.37,0.42,0.57,0.62,10,46,{});f8(0.1,0.2,0.88,0.6,20,9)cY(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bk(0.14,0.86,11);bk(0.86,0.84,12);return 82
end
aG.flat=function(m)er(0.18,0.22,0.82,0.54,60,9,7);bk(0.3,0.8,12);bk(0.7,0.82,13);ap.car(0.5,0.94,m%2==0);return 62 end
aG.bc=function(m)er(0.3,0.24,0.66,0.58,76,12,6,3);er(0.16,0.18,0.86,0.76,9,1,8);aB({0.48,0.4,76,0.48,0.4,92});ap.car(0.5,0.94,m%2==0);return 92 end
aG.sq=function()for f=0,3 do local i=0.8+f*1.57;bk(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;ap.disc(0.5,0.5,9);ap.disc(0.5,0.5,19);return 24 end
aG.bank=function()ot(0.22,0.2,0.78,0.72,22,10,5);ap.car(0.5,0.92,true);return 40 end
aG.club=function(m)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
er(0.14,0.2,0.74,0.64,18,1,0);nD(0.42,0.64,9);bk(0.88,0.7,13);return 34
end
aG.church=function(m)bk(0.86,0.86,14);bk(0.9,0.5,13)if m%2==0 then ap.cross(0.3,0.66,56,11);eI(0.3,0.66,8,8,34,46,'dome')else ap.cross(0.3,0.66,66,10);f8(0.2,0.56,0.4,0.76,38,28,2)end
cY(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});hL(0.34,0.2,0.7,0.72,17,14,'v',3);cY(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
aG.park=function(m)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bk(o[1],o[2],o[3])end
local h,n=_(0.52,0.56,0);ap.path({h-6,n-2,h-1,n-2,h+4,n,h+9,n});ap.path({h-10,n+2,h-4,n+3})ap.disc(0.52,0.56,15,true);ap.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bk(o[1],o[2],o[3])end
return 26
end
local function j3(m,qL)local Q={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(Q)do if not(qL and(f+m)%2==0 or ap.lod>0 and f%3==2)then bk(o[1],o[2],15+(m*7+f*5)%7,(m+f*3)%5<3)end end
return 26
end
local function eJ(m)local c=m%3
if c==0 then l9(0.1,0.1,0.9,0.9,9)elseif c==1 then local b={};for f=0,9 do local y=0.1+f*0.09;local i,e=0.1,0.9;if f%2==1 then i,e=e,i end;for C,r in ipairs({i,y,0,e,y,0})do b[#b+1]=r end end;aB(b)else for f=0,2 do for p=0,2 do if(f+p)%2==0 then eI(0.22+f*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function mU(m)local function qU(aV,bR,aJ,aW,j,pk)local b,A={aV,bR,0},{}for f=0,j do local p=f/j;local H=f%2==0 and 15-(m+f)%3*3 or 5+(m+f)%4*2;for C,r in ipairs({aV+(aJ-aV)*p,bR+(aW-bR)*p,H})do b[#b+1]=r end end
for C,r in ipairs({aJ,aW,0,aV,bR,0})do b[#b+1]=r end
aB(b)if pk then local i,e,o,v={_(aV,bR,0)},{_(aJ,aW,0)},{_(aJ,aW,8)},{_(aV,bR,8)};ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fc(b)end
for f=0,3 do local h,n=_(0.2+f*0.2,0.84+(f%2)*0.06,0);ap.path({h-4,n,h-1,n-4,h+3,n-3,h+5,n,h-4,n})end
qU(0.2,0.66,0.72,0.66,4);qU(0.72,0.66,0.72,0.2,3,true)aB({0.3,0.3,0,0.6,0.5,16});qU(0.2,0.2,0.2,0.62,3);qU(0.2,0.2,0.72,0.2,4)return 24
end
local function zL(m)for f=0,3 do local h,n=_(0.25+(f*37+m*13)%50/100,0.25+(f*23+m*29)%55/100,0);ap.path({h-4,n-4,h-1,n,h-1,n-6,h,n,h+3,n-5})end;return 6 end
local function kX(m)for f=0,2 do local h,n=_(0.3+f*0.2,0.7-f*0.22+(m+f)%3*0.1,0);ap.path({h-12,n,h-7,n-2,h-2,n,h+3,n-2,h+8,n})end;return 2 end
local function f_()aB({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aB({0.3,0.3,55,0.3,0.3,34})
cY(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do aB({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
aB({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aB({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,n=_(0.46,0.86,0);ap.path({h-9,n,h-3,n-5,h+3,n-5,h+9,n,h-9,n});return 60
end
local function F7()ap.smoke(0.8,0.3,40,7);eI(0.8,0.3,3,2,0,40);hL(0.1,0.16,0.4,0.84,13,9,'v');cY(0.1,0.16,0.4,0.84,0,13,{nl=2});hL(0.42,0.4,0.72,0.84,13,9,'v');cY(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
local function wX(az,y,l)
local h,n=_(az,y,0)local b={h-l,n,h-l*0.6,n-l*0.5,h-l*0.3,n-l*0.45,h,n-l*0.8,h+l*0.3,n-l*0.55,h+l*0.7,n-l*0.4,h+l,n,h-l,n}ap.path(b);for f=0,4 do local i=h-l*0.6+f*l*0.3;ap.path({i,n-2-f%3*2,i+4,n-4-f%2*2,i+3,n-1})end
ap.mark(b)end
local b7={hut=function(m,C,C,C,y)
if y==2 then bk(0.84,0.72,15,true);ea(0.16,0.2,0.44,0.4,11,10,'v',2);l9(0.14,0.72,0.56,0.9,6);l9(0.66,0.14,0.92,0.5,4);return 28
elseif y==3 then ea(0.4,0.3,0.46,0.36,11,10,'u',2);ea(0.12,0.62,0.22,0.22,7,6,'v',0);bk(0.84,0.84,12);lg(0.08,0.08,0.94,0.94);return 26
elseif y==4 then bk(0.2,0.3,16);bk(0.8,0.8,13,true);ea(0.4,0.36,0.3,0.3,8,8,m%2==0 and'u'or'v',1);return 24
elseif y==5 then bk(0.84,0.3,14);ea(0.2,0.2,0.46,0.4,12,10,'v',2);ip(0.2,0.6,0.66,0.8,7);for f=0,3 do aB({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;aB({0.66,0.6,0,0.66,0.6,7});return 28 end
bk(0.18,0.8,13);ea(0.28,0.24,0.5,0.4,12,11,m%2==0 and'u'or'v',3);lg(0.1,0.12,0.92,0.92);return 28
end,house=function(m,C,C,C,y)if y==2 then
eI(0.3,0.34,2,2,0,30);f8(0.16,0.2,0.7,0.66,15,9);cY(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bk(0.86,0.84,13);lg(0.08,0.08,0.94,0.94);return 30
elseif y==3 then
ea(0.2,0.22,0.46,0.44,12,18,'v',2);aB({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bk(0.84,0.3,14);l9(0.6,0.72,0.92,0.92,4);return 34
elseif y==4 then ea(0.52,0.5,0.34,0.32,9,9,'u',2);ea(0.14,0.16,0.34,0.34,10,9,'v',1);bk(0.8,0.26,14);bk(0.24,0.78,12);return 28 end
bk(0.84,0.72,15);ea(0.16,0.2,0.5,0.42,13,11,m%2==0 and'u'or'v',3);l9(0.14,0.72,0.56,0.9,7);return 30
end,rows=function(m,C,C,C,y)if y==2 then
hL(0.08,0.3,0.92,0.6,9,7,'u',6);cY(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});aB({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif y==3 then er(0.16,0.24,0.8,0.6,20,2,5);cY(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bk(0.3,0.84,12);bk(0.7,0.86,11);return 26
elseif y==4 then
hL(0.2,0.22,0.74,0.62,20,10,'v');cY(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})aB({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bk(0.88,0.8,11);return 32 end
for f=2,0,-1 do ea(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bk(0.36,0.84,10);bk(0.74,0.86,11);return 30
end,tenement=function(m,C,C,C,y)if y==2 then er(0.14,0.2,0.84,0.5,34,4,8);cY(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eI(0.3,0.3,2,2,34,42);eI(0.7,0.3,2,2,34,42);bk(0.5,0.8,13);return 44
elseif y==3 then
er(0.12,0.14,0.4,0.86,30,4,3);er(0.4,0.14,0.88,0.4,30,4,6);bk(0.66,0.66,14);bk(0.8,0.84,11);return 34
elseif y==4 then
hL(0.16,0.22,0.82,0.52,30,9,'u',5);cY(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bk(0.3,0.8,12);return 42 end
er(0.14,0.2,0.84,0.5,32,4,8);bk(0.3,0.76,13);bk(0.62,0.8,14);return 36
end,block=function(m,C,C,C,y)if y==2 then er(0.3,0.3,0.7,0.66,78,12,4);bk(0.84,0.8,12);bk(0.16,0.86,13);ap.car(0.5,0.95,m%2==0);return 80
elseif y==3 then er(0.06,0.3,0.94,0.54,40,6,11);bk(0.3,0.8,12);bk(0.7,0.84,13);ap.car(0.5,0.95,true);return 42 end
er(0.2,0.24,0.8,0.56,54,8,7);bk(0.84,0.8,12);bk(0.5,0.86,13);ap.car(0.5,0.95,m%2==0);return 56
end,farm=function(m)bk(0.86,0.2,13);l9(0.5,0.5,0.92,0.92,7);ea(0.1,0.56,0.3,0.3,8,8,'u',1);ea(0.14,0.14,0.4,0.3,11,9,'v',2);lg(0.06,0.06,0.95,0.95);return 26 end,
fishery=function(m)for f=0,2 do local h,n=_(0.3+f*0.2,0.86-f*0.04,0);ap.path({h-12,n,h-7,n-2,h-2,n,h+3,n-2,h+8,n})end
local h,n=_(0.7,0.66,0);ap.path({h-12,n-2,h+12,n-2,h+8,n+4,h-8,n+4,h-12,n-2,h,n-2,h,n-20,h+9,n-5,h,n-5})aB({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});aB({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
ea(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end,sawmill=function(m)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
ap.smoke(0.2,0.2,30,6);eI(0.2,0.2,3,2,0,30);hL(0.1,0.28,0.76,0.52,12,9,'u',4);cY(0.1,0.28,0.76,0.52,0,12,{nl=0});bk(0.2,0.86,13,true);return 34
end,mine=function(m)wX(0.68,0.72,17);wX(0.3,0.8,12)aB({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})aB({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})ea(0.62,0.14,0.28,0.3,14,8,'v',1);ea(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end,workshop=F7,factory=function(m,n,o,co)return aG[13](m,n,o,co)end,plant=function(m,n,o,co)return aG[15](m,n,o,co)end,market=function()return aG[21]()end,shop=function(m)return aG[19](m)end,store=function(m,n)return aG[20](m,n)end,
tavern=function(m)rI(0.2,0.62,0.62,10);f8(0.16,0.2,0.7,0.6,14,9);cY(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,n=_(0.8,0.8,0);ap.path({h-6,n,h-6,n-8,h+6,n-8,h+6,n,h-6,n,h-6,n-4,h+6,n-4});bk(0.86,0.36,13);return 26 end,cafe=function(m)rI(0.18,0.7,0.66,10);ip(0.16,0.22,0.72,0.64,14);cY(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do ap.disc(0.3+f*0.2,0.86,4)end;bk(0.88,0.5,12);return 24 end,
restaurant=function(m)return aG.club(m)end,inn=function(m)ea(0.56,0.5,0.32,0.34,11,9,'u',2);f8(0.12,0.16,0.6,0.46,22,9);cY(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lg(0.08,0.08,0.94,0.94);return 34 end,bank=function()return aG.bank()end,
bath=function(m)ap.smoke(0.72,0.3,30,7);eI(0.72,0.3,3,2,0,30);ea(0.14,0.24,0.5,0.42,11,9,'u',2);eI(0.8,0.74,7,7,0,8);bk(0.2,0.86,12);return 34 end,church=function(m)return aG.church(m)end,club=function(m)ap.flag(0.4,0.4,22,12);f8(0.14,0.2,0.78,0.62,16,9);nD(0.46,0.62,8);cY(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bk(0.88,0.8,13);return 34 end,
cinema=function(m)return aG.club(m)end,theatre=function()return aG[12]()end,library=function()ot(0.3,0.5,0.62,0.74,13,6,3);er(0.16,0.18,0.8,0.52,18,2,6);bk(0.86,0.84,13);bk(0.14,0.86,12);return 30 end,stadium=function()ap.disc(0.5,0.5,34);ap.disc(0.5,0.5,26);ap.disc(0.5,0.5,16)
aB({0.5,0.26,0,0.5,0.74,0});ap.flag(0.14,0.14,0,16);ap.flag(0.86,0.14,0,16);return 18
end,park=function(m)return aG.park(m)end,school=function(m)return aG[1](m)end,college=function(m)ap.smoke(0.8,0.26,34,6);eI(0.8,0.26,3,2,0,34);ip(0.12,0.2,0.7,0.6,24);nD(0.42,0.6,8);cY(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bk(0.84,0.8,13);return 40 end,
university=function()return aG[2]()end,clinic=function()return aG[22]()end,hospital=function()return aG[3]()end,pharmacy=function(m)ap.redcross(0.44,0.42,22,8);f8(0.2,0.24,0.68,0.6,14,8);cY(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bk(0.86,0.6,13);bk(0.3,0.88,11);return 32 end,
townhall=function(m)return aG.hall(m)end,post=function()return aG[10]()end,police=function()return aG[4]()end,fire=function()return aG[11]()end,court=function()ap.flag(0.5,0.44,30,12);ot(0.16,0.16,0.84,0.72,22,12,7);return 44 end,paper=function(m)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});er(0.16,0.2,0.74,0.64,24,3,6);bk(0.88,0.76,12);return 36 end,
station=function()return aG[6]()end,depot=function()return aG[5]()end,port=function(m)for f=0,3 do local h,n=_(0.2+f*0.2,0.92,0);ap.path({h-10,n,h-5,n-2,h,n,h+5,n-2,h+10,n})end
local h,n=_(0.6,0.78,0);ap.path({h-20,n-3,h+20,n-3,h+14,n+5,h-14,n+5,h-20,n-3});ap.path({h-6,n-3,h-6,n-11,h+8,n-11,h+8,n-3});ap.path({h+2,n-11,h+2,n-20,h+6,n-20,h+6,n-11})
aB({0.06,0.66,0,0.94,0.66,0});for f=0,5 do aB({0.1+f*0.16,0.66,0,0.1+f*0.16,0.66,-5})end
ea(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end,}local function Ci(b,v,m)local o=bU.raw(b.cells[v])if o=='f'or o=='H'then if m%3>0 then return j3(m,m%2==0)end
elseif o=='a'then if m%3==0 then return eJ(m)end
elseif m%5==0 then return j3(m,true)end
return zL(m)end
local function Cb(b,v,j)local m=a6(a.st.seed,b.id*43+j,841)%1000
local f,g=w.at(b,j)if not f then return Ci(b,v,m)end
local dG=w.stageOf(g)
if dG==1 then return f_()end
if w.condOf(g)==0 then return mU(m)end
if dG==2 then gP()end
local x=b7[f.id]return x and x(m,a.year(),1,dG==2,f.v)or 20
end
local function D6(b,v,k,B,m9,q_)local m=a6(a.st.seed,b.id*53+v*400+(k+9)*20+B+9,843)%1000
if m9 and B-k>=7 then return kX(m)end
if q_ and m%4==0 and ap.lod==0 then return j3(m,true)end
if m%3==0 then zL(m)end
end
local function k6(b,v)ap.begin(0,k3,479,nd,he,iH,q8,q9)local fV={}local dk=b.cells[v]local m9,q_=false,false
for p=1,6 do
local b4=bU.side(dk,p)if b4 and(bU.land(b4)=='w'or bU.river(dk,b4))then m9=true end
if b4 and bU.land(b4)=='f'then q_=true end
end
for K=18,-8,-1 do
for k=N(-5,K-11),L(11,K+5)do
local B=K-k
local h,n=q8+(k-B)*he,q9+(k+B+1)*iH
if h>-he and h<480+he and n>k3-iH and n<nd+iH+30 then
ap.at(k,B)if k>=0 and k<eg and B>=0 and B<eg then
local j=(v-1)*eg*eg+B*eg+k+1
fV[B*eg+k+1]=Cb(b,v,j)or 10
aB({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ap.lod>1 and(k+B)%2==0)then D6(b,v,k,B,m9,q_)end
end
end
end
ap.at(0,0)
for f=0,3 do ap.car(0.6+(b.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do aB({i,6,0,i,11,0});aB({i,0,0,i,-6,0});aB({6,i,0,11,i,0});aB({0,i,0,-6,i,0})end
return ap.tidy(),fV
end
local function on(b,v)local K=0
for j=(v-1)*36+1,v*36 do local g=b.plots[j];K=(K*31+(g&255)+(g~=0 and g>>18&15==0 and 7 or 0))%1000003 end
return b.id..':'..v..':'..a.st.seed..':'..K..':'..a.ver
end
function db.stale(b,v)return not(db.cache and db.cache.key==on(b,v))end
local function ww(b,v)return'art'..b.id..'_'..v..'.txt'end
local function cr(b,v,o)if not(ctx and ctx.storage)then return end
local bZ={o.key,table.concat(o.tall,',')}for f=1,#o.out do bZ[#bZ+1]=table.concat((ap.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(ww(b,v),table.concat(bZ,'\n'))end)end
local function pS(b,v,I)if not(ctx and ctx.storage)then return end
local ag,m=pcall(function()return ctx.storage:read(ww(b,v))end)if not ag or type(m)~='string'or m:sub(1,#I+1)~=I..'\n'then return end
local o,j={key=I,out={},tall={}},0
for aI in m:gmatch('[^\n]+',#I+2)do
j=j+1
local g=j==1 and o.tall or{}local f=0
for y in aI:gmatch('-?%d+')do f=f+1;g[f]=math.tointeger(tonumber(y))end
if j>1 then o.out[j-1]=ap.pack(g)end
end
if#o.out>0 then return o end
end
function db.ready(b,v)local o=db.cache
local I=on(b,v)if o and o.key==I then return o end
db.cache=nil
o=pS(b,v,I)if not o then
local F,fV
for Dh=0,3 do ap.lod=Dh;F,fV=k6(b,v);if#F<=800 then break end end
ap.lod=0
ap.out={}for j=1,36 do fV[j]=(fV[j]or 10)//1 end
o={key=I,out=F,tall=fV}cr(b,v,o)end
db.cache=o
return o
end
function db.forget()db.cache=nil end
function db.draw(u,b,v)local o=db.ready(b,v)ap.show(u,o.out)return o
end
function db.spot(j)local k,B=(j-1)%eg,(j-1)//eg;return q8+(k-B)*he,q9+(k+B+1)*iH end
function db.touch(h,n)local fV=db.cache and db.cache.tall or{}for K=2*eg-2,0,-1 do
for k=N(0,K-eg+1),L(eg-1,K)do
local j=(K-k)*eg+k+1
local a9,bp=db.spot(j)local cG=math.abs(h-a9)if cG<=he and n<=bp+iH*(1-cG/he)and n>=bp-N((fV[j]or 0)*(cG<he*0.62 and 1 or 0),iH*(1-cG/he))then return j end
end
end
end
function db.pick(u,j)local h,n=db.spot(j)local c=db.cache and db.cache.tall[j]or 20
u:polyline({h-he+3,n,h,n-iH+3,h+he-3,n})for p=0,3 do u:polyline({h-he+1+p,n,h,n+iH-1-p,h+he-1-p,n})end
local bu=N(k3+24,n-c-4)local g,bX={},false
for f=0,16 do
local r=f<=7 and f or a7((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then r=N(0,r)end
local i,e=h-r,h+r
if bX then i,e=e,i end;bX=not bX
g[#g+1]=i;g[#g+1]=bu-f;g[#g+1]=e;g[#g+1]=bu-f
end
u:rect(h-9,bu-18,19,13,{fill=true,color=0});u:polyline(g);u:rect(h-2,bu-12,5,5,{fill=true,color=0})
end
function db.label(u,j,m,aP)local h,n=db.spot(j)local r=a.U.width(m,16)+(aP and 14 or 10)local hS,gY=V(h-r//2,2,478-r),n+iH-15
if gY+20>nd then gY=nd-20 end
u:rect(hS,gY,r,19,{fill=true,color=0});u:rect(hS,gY,r,19)if aP then u:rect(hS,gY,4,19,{fill=true})end
u:text(hS+(aP and 9 or 5),gY,m,{font=a.U.font(16)})end
end
do
local a=Sim
local bU,w,a6=a.W,a.Town,a.hash
local S={big=false}a.Map=S
local a7,N,L,vm=math.floor,math.max,math.min,math.abs
local function bd(y)return a7(y+0.5)end
local V=a.clamp
local oV,oW,Av=80,575,319
local kb,kc={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}local Z,fG,cb={},0,0
local cf={pause=function()end}function cf.cut(h,n,r,c)Z[#Z+1]={h,n,r,c,0}end
function cf.ink(h,n,r,c)Z[#Z+1]={h,n,r,c,1}end
function cf.box(h,n,r,c)Z[#Z+1]={h,n,r,c,3}end
local function aR(h,n,m,dO)Z[#Z+1]={h,n,m,dO,2}end
local function e8(k,m,j)return a6(cb,k,m)%j+1 end
local function J(k)local o=bU.raw(k);if o=='s'then return 0 elseif o=='l'then return 1 end end
local function G(k)local o=bU.raw(k);return o=='m'and 3 or(o=='h'or o=='H')and 2 or 1 end
local function aC(k)local o=bU.raw(k);return(o=='f'or o=='H')and 1 or o=='a'and 2 or o=='p'and 3 or 5 end
local function c5(k)local C,n=bU.xy(k);return n<bU.h//3 and 1 or 2 end
local function CW()return false end
local ci,pr=bU.side,bU.ekey
local nh,ni=700,56
local qL=false
local function bK(as)if#as<4 then return end
fG=fG+1
Z[#Z+1]=a.Iso.pack(as)end
local function dm(h,n,r,c)fG=fG+1;cf.ink(h,n,r,c)end
local function BO(bV,aT,cv,cw)if bV>=0 and cv>=0 and bV<=479 and cv<=479 and aT>=oV and cw>=oV and aT<=oW and cw<=oW then
return a7(bV+0.5),a7(aT+0.5),a7(cv+0.5),a7(cw+0.5)end
local lI,op,cG,c6=0,1,cv-bV,cw-aT
for m=1,4 do
local g=m==1 and-cG or m==2 and cG or m==3 and-c6 or c6
local p=m==1 and bV or m==2 and 479-bV or m==3 and aT-oV or oW-aT
if g==0 then if p<0 then return nil end
else
local l=p/g
if g<0 then if l>op then return nil elseif l>lI then lI=l end
else if l<lI then return nil elseif l<op then op=l end end
end
end
return bd(bV+lI*cG),bd(aT+lI*c6),bd(bV+op*cG),bd(aT+op*c6)end
local function ix()return{id={},x={},y={},nb={},n=0}end
local function zH(eY,h,n)local I=h*1024+n
local y=eY.id[I]
if not y then y=eY.n+1;eY.n=y;eY.id[I]=y;eY.x[y],eY.y[y],eY.nb[y]=h,n,{}end
return y
end
local function dU(eY,bV,aT,cv,cw)bV,aT,cv,cw=BO(bV,aT,cv,cw)if not bV or(bV==cv and aT==cw)then return end
local i,e=zH(eY,bV,aT),zH(eY,cv,cw)local eW=eY.nb[i]
for f=1,#eW do if eW[f]==e then return end end
local b4=eY.nb[e]eW[#eW+1]=e;b4[#b4+1]=i
end
local function x6(eY,as)for f=1,#as-3,2 do dU(eY,as[f],as[f+1],as[f+2],as[f+3])end end
local function il(eY)local F,n4={},eY.nb
local function cs(y)if#F>=ni*2 then
local h,n=F[#F-1],F[#F]bK(F);F={h,n}end
F[#F+1]=eY.x[y];F[#F+1]=eY.y[y]end
local function dV(y)local O=n4[y]local j=#O
local r=O[j]if not r then return end
O[j]=nil
local e=n4[r]local A=#e
for f=1,A do if e[f]==y then e[f]=e[A];e[A]=nil;break end end
return r
end
local function oz(m)local q={m}F={};cs(m)while#q>0 do
local y=q[#q]local r=dV(y)if r then q[#q+1]=r;cs(r)else
local f=#q-1
while f>0 and#n4[q[f]]==0 do f=f-1 end
if f==0 then break end
if#q-f<=24 then for B=#q-1,f,-1 do cs(q[B])end
else bK(F);F={};cs(q[f])end
for B=#q,f+1,-1 do q[B]=nil end
end
end
bK(F);F={}cf.pause(1)end
for y=1,eY.n do if#n4[y]==1 then oz(y)end end
for y=1,eY.n do while#n4[y]>0 do oz(y)end end
end
local function ce(h,n,bZ)local as,bX={},false
for f=1,#bZ do
local i,e=h+bZ[f][1],h+bZ[f][2]
if bX then i,e=e,i end
bX=not bX
local j=#as
as[j+1],as[j+2],as[j+3],as[j+4]=i,n+f-1,e,n+f-1
if#as>=ni*2 then bK(as);as={e,n+f-1}end
end
bK(as)end
local function n6()return{id={},x={},y={},nb={},n=0}end
local function ys(l,h,n)
h,n=bd(h),bd(n)local I=(h+2048)*8192+n+2048
local y=l.id[I]if not y then y=l.n+1;l.n=y;l.id[I]=y;l.x[y],l.y[y],l.nb[y]=h,n,{}end
return y
end
local function oc(l,bV,aT,cv,cw)local i,e=ys(l,bV,aT),ys(l,cv,cw)if i==e then return end
local eW=l.nb[i]for f=1,#eW do if eW[f]==e then return end end
eW[#eW+1]=e;l.nb[e][#l.nb[e]+1]=i
end
local function of(l,cs,un,gG)gG=gG or 3
for y=1,l.n do
if y%50==0 then cf.pause(2)end
local b4,h,n=l.nb[y],l.x[y],l.y[y]if#b4==2 then
local b0,b8=(h+l.x[b4[1]])/2,(n+l.y[b4[1]])/2
local a3,a4=(h+l.x[b4[2]])/2,(n+l.y[b4[2]])/2
local hS,gY=b0,b8
for f=1,gG do
local b=f/gG
local cu=(1-b)*(1-b)*b0+2*b*(1-b)*h+b*b*a3
local bu=(1-b)*(1-b)*b8+2*b*(1-b)*n+b*b*a4
if f<gG and un>0 then
local c=(h*31+n*17+f*53)%7-3
cu,bu=cu+c*un/3,bu+((c*5)%7-3)*un/3
end
cs(hS,gY,cu,bu);hS,gY=cu,bu
end
else
for f=1,#b4 do cs((h+l.x[b4[f]])/2,(n+l.y[b4[f]])/2,h,n)end
end
end
end
local function wx(as,h,n,c)local r=bd(c*0.42)local j=#as
local function g(i,e)as[j+1],as[j+2]=i,e;j=j+2 end
g(h-r,n-3);g(h-bd(r*0.35),n-3-a7(c/3));g(h-bd(r*0.72),n-3-a7(c/3))
g(h-bd(r*0.2),n-3-a7(c*0.66));g(h-bd(r*0.45),n-3-a7(c*0.66));g(h,n-3-c)local bX=false
for bl=2,c,2 do
local bE=bl<=c/3 and bl/(c/3)*0.45 or bl<=c*0.67 and 0.2+(bl-c/3)/(c/3)*0.52 or 0.35+(bl-c*0.67)/(c/3)*0.65
local i,e=h,h+bd(r*bE)if bX then i,e=e,i end
bX=not bX
g(i,n-3-c+bl);g(e,n-3-c+bl)end
g(h,n-3);g(h,n)end
local function xL(as,h,n,m)local j=#as
local function g(i,e)as[j+1],as[j+2]=h+bd(i*m),n+bd(e*m);j=j+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local function kT(Q)local f=1
if qL and#Q>4 then for B=#Q,1,-1 do if B%3==2 then table.remove(Q,B)end end end
while f<=#Q do
local b,j=Q[f],Q[f+1]local as={}local bz=j and not(b[4]and j[4])and vm(j[1]-b[1])<=24 and vm(j[2]-b[2])<=5
for B=f,bz and f+1 or f do
local az=Q[B]if az[4]then xL(as,az[1],az[2],az[3]/15)else wx(as,az[1],az[2],az[3])end
end
if#as<=ni*2 then bK(as);f=f+(bz and 2 or 1)else
as={}if b[4]then xL(as,b[1],b[2],b[3]/15)else wx(as,b[1],b[2],b[3])end
bK(as);f=f+1
end
end
end
local function jP(k,h,n,l,lQ,uq,di)local function B(f,j)return e8(k,930+f+l,j)-1 end
local as={h-lQ,n+l}for f=3,1,-1 do as[#as+1]=h-bd(lQ*f/4)+B(f,5)-2;as[#as+1]=n+bd(l*f/4)-B(f+4,4)end
as[#as+1]=h;as[#as+1]=n
local function lf(bl)return h+(bl-n)*uq/l end
for f=1,4 do
local bl=n+bd(l*f/4)-(f<4 and B(f+8,4)or 0)local oD=bd(lf(bl))+(f<4 and B(f+12,4)-1 or 0)if di and oD>di(bl)then break end
as[#as+1]=oD;as[#as+1]=bl
end
bK(as)as={}local bX=false
local gE=h
for f=0,l-5,3 do
if f%9==6 then gE=gE-2 elseif f>0 then gE=gE+(f%2==0 and 1 or 2)end
gE=N(h-2,L(gE,lf(n+f)-1))local d2=f<l*0.35 and l*0.62 or(l-f)*(0.55+B(f,5)/10)local dL,bC=gE,n+f
while bC-n-f<d2 and bC<n+l and not(di and dL+uq/l*2>di(bC+2))do bC=bC+2;dL=dL+uq/l*1.7 end
local i,e,o,v=gE,n+f,dL,bC
if bX then i,e,o,v=o,v,i,e end
bX=not bX
local j=#as
as[j+1],as[j+2],as[j+3],as[j+4]=bd(i),bd(e),bd(o),bd(v)end
if#as>ni*2 then for f=#as,ni*2+1,-1 do as[f]=nil end end
bK(as)if l>26 then
local da,df=h-bd(lQ*0.45),n+bd(l*0.55)
bK({h-3,n+bd(l*0.2),h-5,n+bd(l*0.38),da+3,df-2,da+2,df+bd(l*0.2),da-3,n+bd(l*0.9),da+2,df+bd(l*0.2),da+5,n+bd(l*0.86),da+3,df-2})end
end
local function ac(h,n,as)local F={}for f=1,#as,2 do F[f]=h+as[f];F[f+1]=n+as[f+1]end
bK(F)end
local function i1(h,n,r,c)local as={}for f=0,8 do
local b=f/8
as[#as+1]=h-r+bd(2*r*b);as[#as+1]=n-bd(c*math.sin(3.14*b)*(1.12-0.24*b))end
for f=7,3,-1 do
local b=f/8
local a9,bp=h-r+2*r*b,n-c*math.sin(3.14*b)*(1.12-0.24*b)local O=c*(0.25+0.09*(f%3)+0.05*f)
local j=#as
as[j+1],as[j+2],as[j+3],as[j+4],as[j+5],as[j+6]=bd(a9),bd(bp),bd(a9+3),bd(bp+O),bd(a9),bd(bp)end
bK(as)end
local db={}function db.house(h,n,r,c,l,fY)fG=fG+1;cf.cut(h,n-c,r,c)local as,bX={},false
for f=0,l do
local it=bd(f*0.8)local i,e=h-2+it,h+r+1-it
if bX then i,e=e,i end
bX=not bX
local j=#as
as[j+1],as[j+2],as[j+3],as[j+4]=i,n-c-f,e,n-c-f
end
bK(as)local q1=n-a7(c*0.55)bK({h,n-c,h,n,h+r-1,n,h+r-1,n-c})for f=1,fY or 1 do dm(h+bd(r*f/((fY or 1)+1))-1,q1-1,2,3)end
end
local AX=a.data(141,0,14,{v1=1,v2=2,v3=3,t1=4,t2=5,t3=6,c1=7,c2=8,c3=9,c4=10,gh=11,mh=12,mt=13,mc=14})local function FA(ai,h,n)local v=AX:get(ai,true)local function g_(e)return e-(e>92 and 41 or 40)end
for f=1,#v[4],4 do
local g,p,r,c=v[4]:byte(f,f+3)local O=h+g_(g)-v[1]local l=L(480,O+g_(r));O=N(0,O)if l>O then fG=fG+1;cf.cut(O,n+g_(p)-v[2],l-O,g_(c))end
end
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for f=1,#b,2 do b[f],b[f+1]=V(g_(b[f])-v[1]+h,0,479),g_(b[f+1])-v[2]+n end
bK(b)end
end
local function B9(k,h,n,kk)local zS=J(k)local function l(f,j)return e8(k,900+f,j)-1 end
if zS==0 then
local i,e=l(1,24)-12,l(2,16)-8
ac(h+i,n-14+e,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ac(h-i,n+12+e,{-8,1,-4,-1,0,1,4,-1,8,1})if e8(k,71,30)==1 then
ac(h,n-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ac(h,n-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif zS then
for f=-2,2 do local O=24-math.abs(f)*5+l(f+5,6);ac(h+l(f+9,8)-4,n+f*8,{-O,0,O,0})end
if CW(k)then ac(h,n,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local mQ,iR=G(k),aC(k)local ny=c5(k)==1
if kk then
if mQ==3 then jP(k,h-20,n-30,20,13,13);jP(k,h+21,n+4,19,13,13)elseif iR==1 then
kT({{h-27,n-8,14,not ny and l(1,3)==0},{h-14,n-19,14},{h+14,n-18,15},{h+27,n-8,13,not ny and l(2,3)==0},{h-24,n+22,14},{h+23,n+23,14}})elseif mQ==2 then i1(h-18,n-12,13,9);i1(h+18,n+20,13,8)
elseif iR==2 then ac(h,n,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ac(h,n,{10,22,26,13,30,16,14,25,10,22})elseif iR==3 then kT({{h-20,n-12,13,true},{h+22,n+22,13,true}})end
return
end
if mQ==3 then
local x=l(3,3)if x==0 then
local gZ,cI=h+18,n-8
jP(k,h-9,n-38,48,24,25,function(bl)return bl<cI and 999 or gZ-(bl-cI)*15/30 end)jP(k,gZ,cI,30,15,17)elseif x==1 then
local gZ,cI=h-14,n-14
jP(k,gZ,cI,36,20,20)jP(k,h+14,n-34,30,13,18)bK({h+8,n+4,h+14,n-2,h+20,n+5,h+28,n+14,h+20,n+7,h+23,n+14,h+16,n+3,h+17,n+12})
else
jP(k,h,n-40,34,18,20)jP(k,h-19,n-2,26,15,14);jP(k,h+18,n,25,14,15)end
if iR==1 then kT({{h-6,n+29,12},{h+5,n+33,12},{h+30,n+22,11}})end
elseif iR==1 then
local Q={}local bZ=mQ==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}
if mQ==2 then i1(h-12,n-20,18,12);i1(h+17,n-16,15,10)end
for p,qt in ipairs(bZ)do
for f=1,qt[2]do
local qP=h+(f-(qt[2]+1)/2)*qt[3]+(p%2==0 and 4 or-4)+l(p*7+f,5)-2
Q[#Q+1]={bd(qP),n+qt[1]+l(p*5+f,5)-2,13+l(p*3+f,4),not ny and l(p*11+f,4)==0}
end
end
kT(Q)elseif mQ==2 then
i1(h+4,n-12,22,13);i1(h-16,n+8,19,12);i1(h+18,n+12,18,11)if iR==3 then kT({{h-4,n+27,12,true},{h-28,n-8,12,true}})elseif iR==2 then ac(h,n,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif iR==2 then
local function qf(gC,jS,r,c,nC,cc)local as,bX={},false
local function p(az,y)return bd(h+gC+az+y*0.45),bd(n+jS+y-az*0.22)end
local function g(az,y)local i,e=p(az,y);as[#as+1]=i;as[#as+1]=e end
g(0,0);g(r,0);g(r,c);g(0,c);g(0,0)for f=cc,(nC and r or c)-1,cc do
local i,e=nC and f or 0,nC and 0 or f
local o,v=nC and f or r,nC and c or f
if bX then i,e,o,v=o,v,i,e end
bX=not bX
g(i,e);g(o,v)end
bK(as)end
local x=l(4,2)==0
qf(-34,-12,26,17,x,4);qf(-4,-20,30,18,not x,3);qf(-24,10,22,17,not x,99);qf(3,3,25,18,x,5)
if l(5,3)==0 then db.house(h-18,n+20,10,6,5)else kT({{h-14,n+24,12,true},{h-33,n+8,11,true}})end
elseif iR==3 then
for f=0,4 do ac(h+({-24,4,24,-10,15})[f+1]+l(f,7)-3,n+({-10,-20,-6,12,18})[f+1]+l(f+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if l(8,3)>0 then kT({{h-18,n+26,13,true},{h+3,n+2,14,true}})end
elseif iR==4 then
for f=0,2 do
local cG,c6=h+({-8,8,-10})[f+1],n+({-16,2,20})[f+1]ac(cG,c6,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for f=0,3 do
local cG,c6,m=h+({-18,12,-6,22})[f+1],n+({-6,-14,20,14})[f+1],1+l(f+3,2)*0.3
local as={}for C,y in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do as[#as+1]=bd(y*m)end
ac(cG,c6,as)end
end
end
local function wY(Q,h,n,aL)local F={}if aL then
for f=1,#Q do local i,e=Q[f][1],Q[f][2];F[f]={{i,e},{i+(h-i)*0.3,e+(n-e)*0.3}}end
return F
end
local function Bs(g,p)local as={}for f=0,4 do
local b=f/4
as[f+1]={(1-b)^2*g[1]+2*b*(1-b)*h+b*b*p[1],(1-b)^2*g[2]+2*b*(1-b)*n+b*b*p[2]}
end
return as
end
if#Q==1 then return{{Q[1],{h,n}}}end
F[1]=Bs(Q[1],Q[2])local c9=F[1][3]for f=3,#Q do F[f-1]={Q[f],c9}end
return F
end
local function lv(as,D)local F={}for f=1,#as do
local i,e=as[N(1,f-1)],as[L(#as,f+1)]
local kU,kV=e[1]-i[1],e[2]-i[2]local d2=N(0.1,(kU*kU+kV*kV)^0.5)F[#F+1]=as[f][1]-kV/d2*D;F[#F+1]=as[f][2]+kU/d2*D
end
return F
end
local function rC(as,eS,a5)local bo=eS/2
for f=1,#as-1 do
local b0,b8,a3,a4=as[f][1],as[f][2],as[f+1][1],as[f+1][2]
local d2=((a3-b0)^2+(a4-b8)^2)^0.5
local v=bo
while v<d2 do
local b=v/d2
a5(b0+(a3-b0)*b,b8+(a4-b8)*b,-(a4-b8)/d2,(a3-b0)/d2)v=v+eS
end
bo=v-d2
end
end
local AC=a.data(155,0,18,{map=1,place=2,hero=3,lady=4,deals=5,journal=6,flag=7,layers=8,aim=9,peak=10,pine=11,sea=12,hut=13,lorry=14,bus=15,train=16,plane=17,call=18})function S.pic(u,ai,h,n)local v=AC:get(ai)if not v then return end
h,n=h-v[1]-40,n-v[2]-40
for r in v[3]:gmatch('%S+')do
local b={r:byte(1,-1)}for p=1,#b,2 do
local i,e=b[p],b[p+1]b[p],b[p+1]=i-(i>92 and 1 or 0)+h,e-(e>92 and 1 or 0)+n
end
u:polyline(b)end
end
local function Fz(b,k,pg)
local bA,l=w.pop(b),e8(k,77,6)local x3=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'mine')>0
if not pg then return bA>=1500 and't'..(l%2+1)or'v'..(l%3+1)end
if bA<200 then return'v'..(l%3+1)end
if bA<1200 then return x3 and't3'or't'..(l%2+1)end
if b.id==1 then return'c4'end
return x3 and l>2 and'c3'or'c'..(l%2+1)end
local function Cc(k,h,n,b,fs)local pg=b.cells[1]==k
if fs then
if pg then dm(h-4,n-4,9,9)else dm(h-2,n-2,5,5)end
return
end
FA(Fz(b,k,pg),h,n)end
local oK={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}
local function kB(h,n,cs)local f=1
while f<=#oK do
local aI,j=oK[f],1
while oK[f+j]and table.concat(oK[f+j],',')==table.concat(aI,',')do j=j+1 end
for B=1,#aI,2 do cs(h+aI[B],n+f-1,aI[B+1]-aI[B]+1,j)end
f=f+j
end
end
local function CN(h,n,DZ)
local bu=DZ and(n-22)or n
cf.cut(h-13,bu-21,27,30)cf.ink(h-11,bu-19,23,23)local bZ={}for f=0,8 do local r=N(1,11-a7(f*1.3));bZ[#bZ+1]={-r,r}end
ce(h,bu+4,bZ)kB(h,bu-15,cf.cut)end
local ej
local function B8(k8,dF,mK,h9)local hM,mR,by,hZ,aB,kX=ix(),ix(),ix(),ix(),ix(),ix()
local yr,yq,h5=n6(),n6(),{}local bH,kk={},{}local fh=bU.net()local function au(eY)return function(i,e,o,v)dU(eY,i,e,o,v)end end
local a9,bp=bU.xy(k8)local qa=V(a9*80+bp%2*40,200,bU.w*80-240)bp=V(bp,3,bU.h-4)
ej={}for k=1,bU.w*bU.h do
local i,e=bU.xy(k)local h,n=240+i*80+e%2*40-qa,Av+(e-bp)*69
if h>=0 and h<480 and n>=107 and n<=530 then ej[#ej+1]={h,n,k}end
end
for f=1,#ej do
local h,n,k=ej[f][1],ej[f][2],ej[f][3]local g2,qr={},{}for v=1,6 do
local B,t=ci(k,v),v%6+1
local I=B and pr(k,B)local bV,aT,cv,cw=h+kb[v],n+kc[v],h+kb[t],n+kc[t]if J(k)~=0 then
local kU,kV=(cv-bV)/46,(cw-aT)/46
dU(hM,bV,aT,bV+kU*4,aT+kV*4);dU(hM,cv,cw,cv-kU*4,cw-kV*4)end
if B and not bH[I]then
bH[I]=true
if bU.river(k,B)then oc(yr,bV,aT,cv,cw)end
local eW,b4=bU.nat(k),bU.nat(B)if eW~=b4 and eW>0 and b4>0 then
local b0,b8,a3,a4=bV+(cv-bV)/5,aT+(cw-aT)/5,cv-(cv-bV)/5,cw-(cw-aT)/5
dU(aB,b0,b8,a3,a4);dU(aB,b0+1,b8+1,a3+1,a4+1);dU(aB,b0,b8+2,a3,a4+2)
end
if(J(k)==nil)~=(J(B)==nil)then
oc(yq,bV,aT,cv,cw)local iG,q1=h,n
if J(k)==nil then iG,q1=h+kb[v]+kb[t],n+kc[v]+kc[t]end
for p=1,2 do
local cu,bu=p==1 and bV or cv,p==1 and aT or cw
local hP=(cu+2048)*8192+bu+2048
local m=h5[hP]or{0,0,cu,bu};h5[hP]=m
m[1],m[2]=m[1]+(iG-cu)/46,m[2]+(q1-bu)/46
end
h5[#h5+1]={bV,aT,cv,cw}end
end
if B then
local gZ,cI=(bV+cv)/2,(aT+cw)/2
if fh.road[I]then g2[#g2+1]={gZ,cI}end
if fh.rail[I]then qr[#qr+1]={gZ,cI}end
if fh.road[I]then kk[k]=true end
end
end
local aL=bU.owner(k)
if#g2>0 and S.on[2]then
for C,g in ipairs(wY(g2,h,n,aL))do x6(by,lv(g,2.5));x6(by,lv(g,-2.5))end
end
if#qr>0 and S.on[3]then
for C,g in ipairs(wY(qr,h,n,aL))do
local eq,p={},lv(g,8)for c=1,#p,2 do eq[#eq+1]={p[c],p[c+1]}end
local eA=eq[1]rC(eq,6,function(i,e,ee,cJ)dU(hZ,eA[1],eA[2],i,e);dU(hZ,i,e,i+ee*3,e+cJ*3);dU(hZ,i,e,i-ee*3,e-cJ*3)eA={i,e}end)dU(hZ,eA[1],eA[2],eq[#eq][1],eq[#eq][2])end
end
end
of(yr,function(i,e,o,v)dU(mR,i-1,e-1,o-1,v-1);dU(mR,i+1,e+1,o+1,v+1)end,3)
of(yq,function(i,e,o,v)dU(aB,i,e,o,v);dU(aB,i,e+1,o,v+1)end,2.5)for p=5,15,5 do
local l=n6()for C,m in ipairs(h5)do
local i,e=h5[(m[1]+2048)*8192+m[2]+2048],h5[(m[3]+2048)*8192+m[4]+2048]local xc,lo=N(0.3,(i[1]^2+i[2]^2)^0.5),N(0.3,(e[1]^2+e[2]^2)^0.5)
oc(l,i[3]+i[1]/xc*p,i[4]+i[2]/xc*p,e[3]+e[1]/lo*p,e[4]+e[2]/lo*p)end
of(l,p==15 and function(i,e,o,v)if a7(i+e)%3>0 then dU(kX,i,e,o,v)end end or au(kX),1)end
il(aB);il(mR);il(by);il(hZ);il(hM);il(kX)
local fk=0
for f=1,#ej do if bU.owner(ej[f][3])then fk=fk+1 end end
local fs=fk*30>nh-fG-120
local fO,ky,hn
for f=1,#ej do
local h,n,k=ej[f][1],ej[f][2],ej[f][3]local z=bU.owner(k)if z and h>=26 and h<=453 then Cc(k,h,n,a.st.towns[z],fs and k~=mK)end
if k==dF then
for p=0.94,0.84,-0.05 do
local as={}for v=1,7 do local t=(v-1)%6+1;as[#as+1]=V(bd(h+kb[t]*p),0,479);as[#as+1]=bd(n+kc[t]*p)end
bK(as)end
end
if k==mK then fO,ky,hn=h,n,z end
if h9 then
for v=1,3 do
local B=ci(k,v)if B and h9[pr(k,B)]then
local kU,kV=kb[v]+kb[v%6+1],kc[v]+kc[v%6+1]for c=0,3 do
local cu,bu=bd(h+kU*c/4),bd(n+kV*c/4)if cu>3 and cu<476 and bu>oV+3 and bu<oW-3 then dm(cu-2,bu-2,5,5)end
end
end
end
end
end
local j=#ej
qL=(nh-fG)/N(1,j)<10
local w8=1
for C,p in ipairs({17,19,23})do if j%p~=0 then w8=p;break end end
for A=1,j do
if fG>=nh then break end
local o=ej[(A*w8)%j+1]local h,n,k=o[1],o[2],o[3]if h>=34 and h<=445 and not bU.owner(k)and(S.on[4]or J(k)~=nil)then
if nh-fG<(j-A+1)*3 then
local gC=kk[k]and 20 or 0
if J(k)==0 then if k%3==0 then ac(h,n,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif J(k)then ac(h,n,{-14,0,14,0})elseif G(k)==3 then ac(h-gC,n-gC/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})elseif aC(k)==1 then kT({{h-gC-6,n+8,13},{h-gC+7,n+9,12}})elseif G(k)==2 then ac(h-gC,n+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
else B9(k,h,n,kk[k])end
end
end
if fO and fO>16 and fO<463 then CN(fO,ky,hn)end
for f=1,#ej do
local h,n,k=ej[f][1],ej[f][2],ej[f][3]local z=bU.owner(k)if S.on[1]and z and a.st.towns[z].cells[1]==k and n>=118 and n<=524 then
local ai=w.name(a.st.towns[z])local r=L(150,a.U.width(ai,17)+14)
local a4=n+18;local a3=V(h-r//2,6,(a4>298 and 416 or 474)-r)cf.cut(a3-1,a4-1,r+2,26);cf.box(a3,a4,r,24);cf.box(a3+1,a4+1,r-2,22)aR(a3+7,a4+2,ai,17)end
end
cf.cut(10,544,78,24);cf.box(10,544,78,24)aR(22,546,bU.KM..a.L(' км',' km'),16)end
local function qb(k,da,df)
local i,e=bU.xy(k)return 10.001+(i+0.25+e%2*0.5)*da,110.001+(e+0.5)*df
end
local function Ca(dF,mK,h9)local da,df=460/bU.w,452/bU.h
local mg,mR,by,hZ,xe=ix(),ix(),ix(),ix(),ix()local mP,kM=n6(),n6()
local fh=bU.net()local dL,bC={},{}for v=1,6 do dL[v],bC[v]=kb[v]*da/80,kc[v]*df/69 end
local function k8(k)local h,n=qb(k,da,df)return bd(h),bd(n)end
for k=1,bU.w*bU.h do
local h,n=qb(k,da,df)for v=1,3 do
local B,t=ci(k,v),v+1
if B then
local I=pr(k,B)local yQ=(J(k)==nil)~=(J(B)==nil)if yQ or bU.river(k,B)then
local bV,aT,cv,cw=h+dL[v],n+bC[v],h+dL[t],n+bC[t]if yQ then oc(mP,bV,aT,cv,cw)else oc(kM,bV,aT,cv,cw)end
end
local eW,b4=bU.nat(k),bU.nat(B)if eW~=b4 and eW>0 and b4>0 then
local bV,aT,cv,cw=h+dL[v],n+bC[v],h+dL[t],n+bC[t]local b0,b8,a3,a4=bV+(cv-bV)/4,aT+(cw-aT)/4,cv-(cv-bV)/4,cw-(cw-aT)/4
dU(mg,b0,b8,a3,a4);dU(mg,b0+1,b8,a3+1,a4);dU(mg,b0,b8+1,a3,a4+1)end
local hX,g1=h+dL[v]+dL[t],n+bC[v]+bC[t]if fh.road[I]then dU(by,h,n,hX,g1);dU(by,h,n,h,n+1);dU(by,h,n+1,hX,g1+1)end
if fh.rail[I]then
dU(hZ,h+2,n+3,hX+2,g1+3)local gZ,cI=(h+hX)/2+2,(n+g1)/2+3
dU(hZ,gZ,cI,gZ-(g1-n)*0.2,cI+(hX-h)*0.2)end
end
end
if J(k)==1 then dU(xe,h-da/3,n,h+da/3,n)end
end
of(mP,function(i,e,o,v)dU(mg,i,e,o,v);dU(mg,i,e+1,o,v+1)end,1,3)
il(mg);il(by)of(kM,function(i,e,o,v)dU(mR,i,e,o,v)end,1,3)il(mR);il(xe);il(hZ)for z,b in ipairs(a.st.towns)do
local h,n=k8(b.cells[1])local bA=w.pop(b)local b9=bA>=1200
dm(h-(b9 and 3 or 2),n-(b9 and 3 or 2),b9 and 7 or 5,b9 and 7 or 5)
if z==1 then fG=fG+1;cf.box(h-6,n-6,13,13)end
end
for k=1,bU.w*bU.h do
local h,n=k8(k)if h9 then for v=1,3 do local B=ci(k,v);if B and h9[pr(k,B)]then dm(h-1,n-1,4,4)end end end
if k==dF then fG=fG+1;cf.box(h-8,n-8,17,17)end
end
for e=1,bU.h-1,2 do
local as={}for i=0,bU.w do
local k=i<bU.w and bU.idx(i,e)if k and J(k)==0 then
local h,n=qb(k,da,df)local j=#as
as[j+1],as[j+2],as[j+3],as[j+4]=bd(h-da*0.25),bd(n+1),bd(h+da*0.25),bd(n-1)else bK(as);as={}end
end
end
local fy=bU.w*bU.h
for j=1,fy do
if fG>=nh then break end
local k=(j*37)%fy+1
if J(k)==nil and not bU.owner(k)and not(fh and false)then
local h,n=k8(k)if G(k)==3 then bK({h-5,n+4,h-1,n-4,h+5,n+4,h+2,n-1,h+1,n+3,h,n-2})elseif aC(k)==1 then
if k%2==0 then bK({h-3,n+3,h-3,n-3,h-5,n+1,h-1,n+1,h-3,n-3,h-3,n+3,h+3,n+5,h+3,n-1,h+1,n+3,h+5,n+3,h+3,n-1})end
elseif G(k)==2 then if k%2==0 then bK({h-5,n+2,h-2,n-2,h+2,n-2,h+5,n+2})end end
end
end
if mK then local h,n=k8(mK);cf.cut(h-10,n-27,21,22);cf.ink(h-9,n-26,19,18);kB(h,n-24,cf.cut);ce(h,n-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
for z,b in ipairs(a.st.towns)do
if w.pop(b)>=1200 or b.cells[1]==dF or b.cells[1]==mK then
local h,n=k8(b.cells[1])local ai=w.name(b)local r=a.U.width(ai,14)+6
local a3,a4=V(h-r//2,2,478-r),n+8
cf.cut(a3,a4,r,17);aR(a3+3,a4,ai,14)end
end
end
local pT
S.on={true,true,true,true}
function S.ready()local q=a.st
if not(q and q.hero)then return end
S.center=S.center or q.towns[q.hero.town].cells[1]S.pin=S.pin or q.towns[q.hero.town].cells[1]local bm=0
for f=1,4 do bm=bm*2+(S.on[f]and 1 or 0)end
local I=table.concat({bm,S.big and 1 or 0,S.center,S.sel or 0,S.pin,S.traceId or 0,q.day//28,a.ru and 1 or 0,q.seed},':')
if I==pT then return end
S.forget()Z,fG,cb={},0,q.seed
local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,20000)end
if S.big then Ca(S.sel,S.pin,S.trace)else B8(S.center,S.sel,S.pin,S.trace)end
S.rec,S.cells,pT=Z,ej,I
Z,ej={},nil
end
function S.forget()pT,S.rec,S.cells=nil,nil,nil end
function S.draw(u)S.ready()local x=a.U.font
for f=1,#S.rec do
local g=S.rec[f]if type(g)=='string'then u:polyline((a.Iso.unpack(g)));goto next end
local l=g[5]if not l then u:polyline(g)
elseif l==0 then u:rect(g[1],g[2],g[3],g[4],{fill=true,color=0})elseif l==1 then u:rect(g[1],g[2],g[3],g[4],{fill=true})elseif l==3 then u:rect(g[1],g[2],g[3],g[4])else u:text(g[1],g[2],g[3],{font=x(g[4])})end::next::end
end
function S.hexAt(h,n)local aq,cQ
if S.big and pT then
local da,df=460/bU.w,452/bU.h
for k=1,bU.w*bU.h do
local cu,bu=qb(k,da,df)local v=(bd(cu)-h)^2+(bd(bu)-n)^2
if not cQ or v<cQ then aq,cQ=k,v end
end
if cQ and cQ<=20*20 then return aq end
return
end
for C,o in ipairs(S.cells or{})do
local v=(o[1]-h)^2+(o[2]-n)^2
if not cQ or v<cQ then aq,cQ=o[3],v end
end
if aq and cQ<=48*48 then return aq end
end
function S.swipe(az,y)if S.big then return end
if math.abs(az)>=math.abs(y)and math.abs(az)<40 then az=az<0 and-80 or 80 end
S.move(-bd(az/80),-bd(y/69))end
function S.move(cG,c6)local h,n=bU.xy(S.center)
S.center=bU.idx(V(h+cG,2,bU.w-3),V(n+c6,3,bU.h-4))end
end
do
local a=Sim
local d,ae,J,w,E,T,s,_=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People
local ar=s.screens
local function kQ(i,k,h,aF,al)local F={}aF=aF or i.mins
al=al or T.costOf(i,E.town(),k or 0)
if T.start(i)>a.st.min then F[#F+1]=d(-786)..a.clock(T.start(i))end
if aF>0 then F[#F+1]=a.span(aF)end
if al>0 then F[#F+1]=a.money(al)end
return#F>0 and table.concat(F,' · ')or nil
end
local function ex(i,k,h,aR,eM,eh)
if type(i)=='string'then i=T.by[i]end
local aj=T.can(i,k,h)local function e9()local ag=T.run(i,k,h)if ag and a.Pulse then a.Pulse.recent(i.id)end
if a.st.hero.dead then a.forget();s.home('dead')elseif ag then
if i.cat=='sleep'or i.id=='ward'or i.id=='stay'then a.save();s.home('hero')elseif eh then eh()end
end
end
local c8=i.sure and function()s.ask(a.T(i.name)..'?',eM or kQ(i,k,h)or'',d(-787),e9)end or e9
return{'b',aR or a.T(i.name),c8,eM or kQ(i,k,h),aj}end
s.action=ex
function s.moneyRow(i,k)if type(i)=='string'then i=T.by[i]end
local c=a.st.hero
local d0=i.id=='put'and c.cash or c.bank
return{'b',a.T(i.name),function()s.sum(a.T(i.name),(i.id=='put'and d(-788)or d(-789))..a.money(d0),d0,a.T(i.name),function(j)local ag,aj=T.run(i,k,j)return not ag and aj or nil
end)end,a.money(d0),d0<=0 and(i.id=='put'and d(-790)or d(-791))or T.can(i,k,1)}end
local function xN(e,M,al,z,h,I)if not a.Money then return end
local c=a.st.hero
local j=al-a.Money.own(M,al)
c.cash=c.cash+j
local aj=T.can(T.by[z],nil,h)c.cash=c.cash-j
if not aj then e[#e+1]=a.Money.creditRow(M,al,function()return T.run(T.by[z],nil,h)and true or false end,I)end
end
local function C5(b,cK)local bH,F={},{}for C,k in ipairs(w.find(b,cK))do
local M=w.kindOf(b.plots[k])if not bH[M]then bH[M]=true;F[#F+1]=k end
end
return F
end
local function je(u,gC,jS,m)local function _(Q)local F={}for f=1,#Q,2 do F[f]=gC+Q[f]*m//100;F[f+1]=jS+Q[f+1]*m//100 end
return F
end
local function jh(Q,fJ)u:polygon(_(Q),{fill=true,color=fJ and 0 or nil})end
local function po(h,n,l,fJ)u:circle(gC+h*m//100,jS+n*m//100,l*m//100,{fill=true,color=fJ and 0 or nil})end
po(374,72,32)jh({240,150,440,250,240,350,40,250})
u:polygon(_({40,257,240,357,240,388,40,288}),{})for f=1,2 do local v=f*10;u:line(gC+40*m//100,jS+(257+v)*m//100,gC+240*m//100,jS+(357+v)*m//100)end
jh({240,357,440,257,440,288,240,388})local function te(cu,bu,O,lo,l,kI,tX)jh({cu,bu-7,l+8,kI+3,O-8,lo+3},true)
jh({cu,bu,l,kI,O,lo})local df=bu+tX
local function bm(d8,bG,b)return d8+(cu-d8)*(100-b)//100,bG+(bu-bG)*(100-b)//100 end
local b0,b8=bm(O,lo,tX*100//(lo-bu))local a3,a4=bm(l,kI,tX*100//(kI-bu))local r=a3-b0
jh({cu,bu+6,a3-5,a4,b0+r*78//100,df+9,b0+r*60//100,df-4,b0+r*42//100,df+12,b0+r*24//100,df-2,b0+5,b8},true)
end
te(210,56,96,228,326,222,56)te(126,128,60,254,198,244,34)te(320,112,246,240,412,250,40)local bf={236,346,24,140,300,18,300,268,13,236,244,9,276,226,5}for f=1,#bf-5,3 do
local d8,bG,qS,bV,aT,oy=bf[f],bf[f+1],bf[f+2],bf[f+3],bf[f+4],bf[f+5]local cG,c6=bV-d8,aT-bG
local j=math.max(1,math.floor(math.sqrt(cG*cG+c6*c6)))local cu,bu=-c6*100//j,cG*100//j
jh({d8+cu*qS//200,bG+bu*qS//200,bV+cu*oy//200,aT+bu*oy//200,bV-cu*oy//200,aT-bu*oy//200,d8-cu*qS//200,bG-bu*qS//200},true)po(bV,aT,oy//2,true)end
local function mn(a9,aH,c)
local function ef(t)local b=c//3
local as={a9,aH-c-t}local eq={}for k=1,3 do
local n=aH-c+k*b-b//5
local iq=c*(4+k*5)//40
eq[#eq+1]={iq+t,n+t}if k<3 then eq[#eq+1]={iq*5//10+t,n-b//6+t}end
end
for C,p in ipairs(eq)do as[#as+1]=a9+p[1];as[#as+1]=p[2]end
for k=#eq,1,-1 do as[#as+1]=a9-eq[k][1];as[#as+1]=eq[k][2]end
return as
end
jh(ef(5),true)jh({a9-7,aH-8,a9+7,aH-8,a9+7,aH+12,a9-7,aH+12},true)jh(ef(0))jh({a9-3,aH-8,a9+3,aH-8,a9+3,aH+8,a9-3,aH+8})end
mn(118,266,78);mn(170,298,52);mn(362,264,70);mn(318,302,44)
end
ar.start=function()local e={{'img',424,function(u,h,n,r)je(u,240-240*98//100,n-36,98)s.mid(0,480,n+358,'LIFE 17',44,true)s.mid(0,480,n+401,d(-792),20)s.text(12,n-2,a.ver,14)end}}
local r=a.saveTitle()if r then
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
local e,kF={{'h',ai}},{}for C,i in ipairs(T.list)do
if i.cat==d9 and T.shown(i)then
if not i.tag then
if i.id~='letter'then e[#e+1]=ex(i)end
elseif i.id=='put'or i.id=='take'then
if w.has(b,i.tag)then
local c=a.st.hero
e[#e+1]=s.moneyRow(i,nil)else kF[#kF+1]=i end
elseif i.id=='letter'then
if not w.has(b,i.tag)then kF[#kF+1]=i end
else
local ac=C5(b,i.tag)for C,k in ipairs(ac)do e[#e+1]=ex(i,k,nil,a.T(w.at(b,k).name)..': '..a.T(i.name))end
if#ac==0 then kF[#kF+1]=i end
end
end
end
if#kF>0 then
e[#e+1]={'gap',8}
e[#e+1]={'t',d(-800)}for C,i in ipairs(kF)do
local z,ad=J.nearest(b.id,i.tag)e[#e+1]={'s',a.T(i.name)..' — '..(z and a.F(d(-801),w.name(a.st.towns[z]),a.span(ad.mins))or d(-802))..'.'}
end
e[#e+1]={'b',d(-803),function()s.home('map')end}end
return e
end
ar.ask=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local m=i[4](i[5]);if type(m)=='string'then a.note(m)end;if not i[6]then a.save()end end},
{'b',d(-804),function()s.back()end}}end
ar.home=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'h',d(-805)}}local ab=c.home
if ab then
local gw=q.towns[ab.town]local f=w.at(gw,ab.plot)e[#e+1]={'t',a.T(f.name)..', '..w.name(gw)..'. '..(ab.kin and d(-806)
or ab.own and d(-807)or ab.flat and a.F(d(-808),ab.flat,a.money(T.flatFee(gw,ab.plot,ab.flat)))or a.F(d(-809),a.money(w.rentAt(gw,ab.plot))))}
else e[#e+1]={'t',d(-810)}end
a.Archive.rows(e)a.Bio.rows(e,c)if ab and ab.own then e[#e+1]={'b',d(-811),function()if a.House and a.st.hero.town==ab.town then a.House.ensure(q.towns[ab.town],ab.plot)end;s.go('house',{t=ab.town,i=ab.plot,own=true})end}end
if ar.estates then e[#e+1]={'b',d(-812),s.link('estates')}end
e[#e+1]={'s',d(-813)}
if ab and ab.town==b.id then e[#e+1]=ex('sleep_home')end
if w.has(b,'bed')then e[#e+1]=ex('sleep_inn',nil,nil,nil,a.T(w.at(b,w.find(b,'bed')[1]).name))else e[#e+1]={'s',d(-814)}end
for C,g in ipairs(c.pp)do if not T.can(T.by.stay,nil,g)then e[#e+1]=ex('stay',nil,g,a.F(d(-815),_.name(g)))end end
e[#e+1]=ex('sleep_out')e[#e+1]={'gap',8}for k=1,#b.plots do
local f,g=w.at(b,k)if f and f.cap>0 and w.ownerOf(g)==2 and w.isOpen(b,k)and not(ab and ab.town==b.id and ab.plot==k)then
e[#e+1]=ex('move_in',nil,k,a.F(d(-816),a.lower(a.T(f.name))))end
end
local aq=w.rooms(b,c.home)local dc
for M=1,5 do
local k=aq[ae.list[M].id]if k then
if not dc then e[#e+1]={'t',d(-817)};dc=true end
e[#e+1]=ex('rent',nil,k,a.T(w.at(b,k).name),a.money(w.rentAt(b,k))..d(-818))end
end
for M=1,5 do
local k=aq[ae.list[M].id]if k and ae.list[M].cap>8 then
if dc~=2 then e[#e+1]={'t',d(-819)};dc=2 end
local aI={'g'}for j=2,4 do aI[#aI+1]={a.F(d(-820),j,a.money(T.flatPrice(b,k,j))),function()s.go('flat',{t=b.id,i=k,n=j})end}end
e[#e+1]={'s',a.T(w.at(b,k).name)}e[#e+1]=aI
end
end
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',d(-821),function()s.ask(d(-822),a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5),d(-823),function()return a.F(d(-824),a.money(T.sellFlat(c)))end)end,a.money(T.flatPrice(b,ab.plot,ab.flat)*4//5)}
end
if not dc then e[#e+1]={'t',d(-825)}end
if ab and(ab.rent or ab.kin)then e[#e+1]=ex('leave_home',nil,nil,ab.town~=b.id and a.F(d(-826),w.name(q.towns[ab.town]))or nil)end
if ab and ab.town==b.id and ab.own then e[#e+1]=ex('sell_home',nil,nil,nil,a.money(a.px(ae.cost((w.at(b,ab.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(T.ownHome(b)or ab and ab.own)and d(-827)or d(-828)}
local f=ae.list[ae.by.hut]e[#e+1]={'b',d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end,d(-830)..a.money(w.cost(b,f)*45//100+w.land(b)),w.scan(b).free==0 and d(-831)or nil}
end
return e
end
local S,db=a.Map,a.TownArt
local rj={s={'0D0','0D0'},l={'0D1','0D1'},p={'0D2','0D2'},a={'0D3','0D3'},f={'0D4','0D4'},h={'0D5','0D5'},H={'0D6','0D6'},m={'0D7','0D7'}}local function hE(u,n,c)s.round(8,n,464,c,10);s.round(10,n+2,460,c-4,8)end
local function aK(u,h,n,r,c,aR,a5,hl)s.btn(h,n,r,c,aR,a5,hl)end
ar.layers=function()local cW={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(S.on[f]and'[x]  'or'[  ]  ')..cW[f],function()S.on[f]=not S.on[f]end}end
return e
end
function s.mapAt(b,bj)S.sel=b.cells[bj and w.wardOf(bj)or 1]
S.center,S.big=S.sel,false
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
local bn=E.town()S.pin=bn.cells[1]S.center=S.center or S.pin
local function je(u)S.draw(u)s.hit(0,82,480,494,function(h,n)
local k=S.hexAt(h,n)if not k then return end
S.sel=k
if S.big then S.big=false;S.center=k end
end)local eq={{function(h,n)S.pic(u,'flag',h,n)end,s.link('spots')},{function(h,n)S.pic(u,'layers',h,n)end,s.link('layers')},{function(h,n)u:rect(h-10,n-1,21,3,{fill=true});u:rect(h-1,n-10,3,21,{fill=true})end,function()
if S.big then S.big=false;S.center=S.sel or S.pin;return end
local z=J.owner(S.sel or S.pin)if z==bn.id then s.openWard(w.wardAt(bn,S.sel or S.pin))elseif z then a.note(d(-851))
else a.note(d(-852))end
end},{function(h,n)u:rect(h-10,n-1,21,3,{fill=true})end,function()S.big=true end},{function(h,n)S.pic(u,'aim',h,n)end,function()S.big=false;S.center=S.pin;S.sel=nil end}}
for f,e in ipairs(eq)do
local a4=327+49*(f-1)s.paper(422,a4,52,45);s.round(422,a4,51,44)e[1](448,a4+22)s.hit(422,a4,51,44,e[2])end
s.paper(420,277,56,47)s.round(422,278,51,44)for k=1,3 do s.fill(427+k*9,313-k*8,6,k*8)end
s.hit(420,277,56,47,s.link('compare'))
local dF=S.sel or S.pin
local z=J.owner(dF)s.paper(0,577,480,128)hE(u,582,118)if a.said then
local cS=s.wrap(a.said,17,440)for f=1,math.min(#cS,5)do s.text(20,588+(f-1)*21,cS[f],17)end
s.hit(8,582,464,118,function()end)return
end
if z then
local b=q.towns[z]
local bA=w.pop(b)S.pic(u,bA<200 and'hut'or'place',42,640)u:rect(76,592,1,98,{fill=true})s.bold(88,590,w.name(b),22)s.text(88,620,a.F(d(-853),w.class(b),bA),17)if z==bn.id then
local v=w.wardAt(b,dF)
s.text(88,644,d(-854),17)s.text(88,666,a.Civic.ward(b,v),16)aK(u,316,596,146,90,d(-855),function()s.openWard(v)end,true)else
local aF=J.reach(bn.id)[z]s.text(88,644,aF and a.F(d(-856),a.span(aF))or d(-857),17)
local aR=a.Civic.ward(b,w.wardAt(b,dF))s.text(88,666,aR..(w.rail(b)and d(-858)or''),16)aK(u,316,596,146,90,d(-859),function()s.go('trip',z)end,true)end
else
local o=J.raw(dF)S.pic(u,(o=='s'or o=='l')and'sea'or o=='m'and'peak'or'pine',42,640)
u:rect(76,592,1,98,{fill=true})s.bold(88,590,a.T(rj[o]),22)s.text(88,620,d(-860),17)s.text(88,644,d(-861),16)end
end
return{{'img',0,je}}
end
local dF,hz,qk
local function yz()dF,hz,qk=nil,1,nil end
a.on('begin',yz)a.on('load',yz)local function y6(b)if qk~=b.id or not b.cells[hz]then dF,hz,qk=nil,1,b.id end
end
function s.openWard(v,bj)
local b=E.town()if not b.cells[v]then return end
dF,hz,qk=bj,v,b.id
s.home('place')end
local Ax={townhall=1,station=1,hospital=1,market=1,church=1}local z2={[0]={'0DU','0DU'},{'0DV','0DV'},{'0DW','0DW'},{'0DW','0DW'},{'0DX','0DX'},{'0DX','0DX'},
{'0DY','0DY'},{'0DY','0DY'},{'0DZ','0DZ'},{'0DZ','0DZ'},{'0Da','0Da'}}local function r1(g)local o=w.condOf(g);return a.F(d(-869),o,a.T(z2[o]))end
local AI=a.data(173,0,7,{home=1,prod=2,trade=3,other=4,fall=5,biz=6,left=7})local function EI(b,k,f)local c=a.hash(b.id,k,77,a.st.seed or 0)local bG=a.st.y0
local kj=bG-15-c%50
local Cp=kj+4+c//7%math.max(1,bG-kj-5)
local av={n=1+c//13%12,s=1+c//31%16}local j,x=_.pairs(av)local ev={kj,a.T(j),a.T(x),a.lower(a.T(f.name)),Cp}local function ep(I,lF)local Q=AI:get(I);return a.F(a.T(Q[1+c//lF%#Q]),table.unpack(ev))end
local d9=(f.cat=='home'or f.cat=='prod'or f.cat=='trade')and f.cat or'other'
local m=ep(d9,3)..' '..ep((d9=='prod'or d9=='trade')and c%3==0 and'biz'or'fall',5)local i=a.Civic and a.Civic.ruin and a.Civic.ruin(b)if i and c%2==0 then m=ep(d9,3)..' '..a.F(d(-901),i)end
return m..' '..ep('left',11)end
local function x4(b,k)local c=a.st.hero
local f,g=w.at(b,k)if not f and g~=0 then return d(-902),d(-903)end
if not f then return d(-904),a.F(d(-905),a.money(w.land(b)))end
local dG,a0=w.stageOf(g),w.condOf(g)if a0==0 then return d(-906)..a.lower(a.T(f.name)),d(-907)end
local m
if dG==1 and a.Hall and a.Hall.selfSite(b,k)then m=d(-908)elseif dG==1 then m=a.F(d(-909),w.numOf(g))elseif dG==2 then m=d(-910)..r1(g)
elseif f.cap>0 then m=a.F(d(-911),w.numOf(g),f.cap)..r1(g)else m=a.F(d(-912),w.staff(b,k),f.jobs)..r1(g)end
local aP=w.ownerOf(g)if aP==2 then m=m..d(-913)elseif aP==1 then m=m..d(-914)end
if c.home and c.home.town==b.id and c.home.plot==k then m=m..d(-915)end
if c.job and c.job.town==b.id and c.job.plot==k then m=m..d(-916)end
return a.T(f.name),m
end
ar.place=function()local q,c,b=a.st,a.st.hero,E.town()
local p6=#b.cells
y6(b)if dF and w.wardOf(dF)~=hz then dF=nil end
local function je(u)local j,h=p6+1,8
for v=1,j do
local dQ=(464-(j-1)*6)//j
if p6==4 then dQ=v==1 and 68 or v==j and 78 or 98 end
local aR=v<=p6 and a.Civic.ward(b,v)or d(-917)
s.btn(h,88,dQ,33,aR,v<=p6 and function()hz=v;dF=nil end or s.link('city'),false,v==hz)h=h+dQ+6
end
local o=db.draw(u,b,hz)s.hit(0,126,480,404,function(h,n)local p=db.touch(h,n)dF=p and(hz-1)*36+p or nil
end)local bH={}for p=1,36 do
local k=(hz-1)*36+p
local f=w.at(b,k)if f and w.isOpen(b,k)then
local b2=c.home and c.home.town==b.id and c.home.plot==k and d(-918)or c.job and c.job.town==b.id and c.job.plot==k and d(-919)if b2 then db.label(u,p,b2,true)elseif Ax[f.id]and not bH[f.id]and k~=dF then bH[f.id]=true;db.label(u,p,a.T(f.name))end
end
end
if dF then db.pick(u,dF-(hz-1)*36)end
s.paper(0,528,480,177)if a.said then
hE(u,534,166)local cS=s.wrap(a.said,17,440)for f=1,math.min(#cS,7)do s.text(20,542+(f-1)*21,cS[f],17)end
s.hit(8,534,464,166,function()end)return
end
if dF then
local ai,aB=x4(b,dF)s.bold(16,536,ai,22)local cS=s.wrap(aB,17,448)for f=1,math.min(#cS,3)do s.text(16,566+(f-1)*21,cS[f],17)end
local f,g=w.at(b,dF)local ac=dF
local cn=f and w.isOpen(b,dF)aK(u,12,644,224,52,cn and d(-920)or d(-921),function()s.go('spot',ac)end,true)
if cn and f.jobs>0 then aK(u,244,644,224,52,d(-922),s.link('work'))elseif cn and f.cap>0 then aK(u,244,644,224,52,d(-923),s.link('home'))elseif not f or w.condOf(g)==0 then aK(u,244,644,224,52,d(-924),function()s.go('spot',ac)end)end
else
s.bold(16,536,w.name(b)..', '..w.class(b),22)s.text(16,566,J.natName(J.natOf(b))..(b.cap and d(-925)or'')..a.F(d(-926),w.pop(b)),17)s.text(16,590,d(-927),16)
aK(u,12,644,224,52,d(-805),s.link('home'),true)aK(u,244,644,224,52,d(-919),s.link('work'))end
end
return{{'img',0,je}}end
s.heavy.place=function()local b=E.town()y6(b)if db.stale(b,hz)then return function()db.ready(b,hz)end,d(-928)end
end
local function sa(e,b,k)local c=a.st.hero
local f,g=w.at(b,k)local gN=function()end
if not f or w.condOf(g)==0 or w.stageOf(g)==2 and w.ownerOf(g)~=2 then
do
local hP=ae.list[ae.by.hut]e[#e+1]={'b',d(-929),function()s.go('project',{t=b.id,at=k,home=true,who='hero'})end,
d(-830)..a.money(w.cost(b,hP)*45//100+(w.ownerOf(g)==2 and 0 or w.land(b))+(f and a.Hall.razeCost(b,f)or 0)),c.town~=b.id and d(-930)or nil}if f then e[#e+1]={'s',a.F(d(-931),a.money(a.Hall.razeCost(b,f)))}end
end
if not f and w.ownerOf(g)==2 then
local K=w.land(b)*4//5
e[#e+1]={'b',d(-932),function()s.go('biz_open',{at=k})end}e[#e+1]={'b',d(-933),function()s.ask(d(-934),a.money(K),d(-823),function()
if b.gov<K then return d(-935)end
a.pay({b.id,'gov'},'hero',K,'sale');b.plots[k]=0;w.touch(b);s.back()return a.F(d(-936),a.money(K))
end)end,a.money(K),c.town~=b.id and d(-930)or nil}end
return
end
local aP=w.ownerOf(g)local cA=c.home and c.home.town==b.id and c.home.plot==k
if aP==2 then
e[#e+1]={'r',d(-937),cA and d(-938)or a.money(w.yield(b,k))..d(-818)}
if not cA then e[#e+1]=ex('sell',nil,k,nil,a.money(w.price(b,k)*4//5))end
if f.cap>0 and not cA and w.isOpen(b,k)then e[#e+1]=ex('move_in',nil,k)end
elseif aP==0 and w.stageOf(g)~=1 then
e[#e+1]={'r',d(-939),a.money(w.price(b,k))}
local aN=a.Life and a.Life.why(b,k)if aN and#aN>0 then e[#e+1]={'s',a.F(d(-940),table.concat(aN,', '))}end
if f.cap>0 and w.isOpen(b,k)then
e[#e+1]=ex('rent',nil,k,d(-941),a.money(w.rentAt(b,k))..d(-818))
end
if f.cap>0 and f.cap<=8 and w.numOf(g)==0 and w.isOpen(b,k)then e[#e+1]=ex('buy_home',nil,k,d(-942),a.money(w.price(b,k)))xN(e,'h',w.price(b,k),'buy_home',k,b.id*1000+k)else e[#e+1]=ex('buy',nil,k,nil,a.money(w.price(b,k)));xN(e,'b',w.price(b,k),'buy',k,b.id*1000+k)end
end
end
ar.spot=function(k)local q,c,b=a.st,a.st.hero,E.town()local ai,aB=x4(b,k)local e={{'h',ai},{'t',a.Civic.ward(b,w.wardOf(k))..'. '..aB}}local f,g=w.at(b,k)if f and w.condOf(g)==0 then e[#e+1]={'note',EI(b,k,f)}end
local j=#e
if f and w.isOpen(b,k)then
for C,i in ipairs(T.list)do
if i.tag and T.place(i,k)==k and T.shown(i)then
if i.id=='put'or i.id=='take'then
e[#e+1]=s.moneyRow(i,k)elseif i.id=='letter'then e[#e+1]={'b',a.T(i.name),s.link('people')}elseif i.id=='build_home'then e[#e+1]={'b',a.T(i.name),s.link('home')}
else e[#e+1]=ex(i,k)end
end
end
if c.job and c.job.town==b.id and c.job.plot==k then e[#e+1]=ex('shift')end
for C,y in ipairs(E.vacancies(b))do
if y.plot==k then e[#e+1]=ex('apply',nil,y,d(-943)..a.Work.title(b,k,y.tier),a.money(a.Work.weekPay(c,{town=b.id,plot=k,tier=y.tier}))..d(-818))end
end
end
sa(e,b,k)for C,a5 in ipairs(s.spotMore)do a5(e,b,k)end
if#e==j then e[#e+1]={'s',d(-944)}end
e[#e+1]={'b',d(-945),function()s.openWard(w.wardOf(k),k)end}
return e
end
local uC={{'home',{'0ER','0ER'}},{'prod',{'0Eo','0Eo'}},{'trade',{'043','043'}},{'fun',{'0Ep','0Ep'}},{'care',{'0Eq','0Eq'}},{'civic',{'0Er','0Er'}},{'idle',{'0Es','0Es'}},{'land',{'0Et','0Et'}}}
local function vU(b,k)local f,g=w.at(b,k)if not f then return'land'end
if w.stageOf(g)==2 then return'idle'end
return f.cat
end
ar.city=function()local q,b=a.st,E.town()local o=w.scan(b)local r,t,B=w.labour(b)local e={{'h',w.name(b)..', '..w.class(b)},
{'r',d(-952),a.F(d(-953),o.res,o.cap-o.res)},{'r',d(-919),a.F(d(-954),B,r)},{'r',d(-955),tostring(r-t)},
{'r',d(-956),J.natName(J.natOf(b))..(b.cap and d(-925)or'')},{'r',d(-957),a.money(b.gov)},{'gap',6},{'t',d(-958)}}
table.insert(e,7,{'b',d(-959),function()s.go('local_history',b.id)end})local j={}for k=1,#b.plots do local d9=vU(b,k);j[d9]=(j[d9]or 0)+1 end
for C,d9 in ipairs(uC)do
if j[d9[1]]then e[#e+1]={'b',a.T(d9[2]),function()s.go('list',d9[1])end,tostring(j[d9[1]])}end
end
if w.rail(b)then e[#e+1]={'s',d(-960)}end
return e
end
ar.list=function(d9)local b=E.town()local bN
for C,o in ipairs(uC)do if o[1]==d9 then bN=a.T(o[2])end end
local e={{'h',bN}}
local eA
for k=1,#b.plots do
if vU(b,k)==d9 then
local f,g=w.at(b,k)local v=w.wardOf(k)if v~=eA then eA=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(b,v)}end
local eM
if not f then eM=a.money(w.land(b))else
eM=w.condOf(g)..'/10'if w.stageOf(g)==0 then eM=eM..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(b,k)..'/'..f.jobs)end
local aP=w.ownerOf(g)eM=eM..' · '..(aP==2 and d(-961)or aP==1 and d(-962)or a.money(w.price(b,k)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',k)end,eM}
end
end
return e
end
local lj=1
a.on('begin',function()lj=1 end)a.on('load',function()lj=1 end)ar.hero=function()local q,c,b=a.st,a.st.hero,E.town()local e={{'img',74,function(u,h,n)s.bold(h,n+2,E.name(c)..', '..E.age(),24)local oo=not c.home and d(-963)or c.home.town~=c.town and d(-964)
or c.home.own and d(-965)or c.home.kin and d(-966)or c.home.flat and d(-967)or d(-968)if c.job then oo=oo..' · '..a.money(a.Work.weekPay(c,c.job))..d(-969)
elseif c.mayor and q.civ and q.civ.of then oo=oo..' · '..a.money(a.Civic.salary(q.towns[q.civ.of.c]))..d(-969)end
s.text(h,n+38,s.wrap(oo,18,380)[1]or'',18)if c.look and a.Face then
a.Face.draw(u,404,n-2,0.62,c.look,E.age())
s.hit(400,n-2,70,74,s.link('face'))end
end},{'img',50,function(u,h,n)local cW={d(-970),d(-971),d(-972),d(-973)}for f=1,4 do
local a3=8+(f-1)*117
s.btn(a3,n,113,40,cW[f],function()lj=f;s.page=1 end,false,lj==f)
end
end}}if lj==2 then
e[#e+1]={'r',d(-974),a.cap(a.T(ae.edu[c.edu+1]))}e[#e+1]={'bar',d(-975),c.skill}e[#e+1]={'gap',8}for k=1,6 do
e[#e+1]={'bar',a.T(E.STATS[k][1]),(c.stats and c.stats[k]or 4)*10,c.stats and c.stats[k]or 4}
e[#e+1]={'s',a.T(E.STATS[k][2])}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-976),s.link('rpg')}e[#e+1]={'b',d(-977),s.link('face')}return e
elseif lj==3 and ar.family then
local x=ar.family()for f=2,#x do e[#e+1]=x[f]end
return e
elseif lj==4 then
local x=ar.fate()e[#e+1]={'b',d(-978),s.link('deeds')}for f=3,#x do e[#e+1]=x[f]end
if#x<3 then e[#e+1]={'t',d(-979)}end
return e
end
a.Dashboard.rows(e,c,b)return e
end
local z4={chapters=1,duties=2,testament=2,leisure=1,living=3,compare=4,legacy=2,budget=3,shop=1,bag=1,gigs=1,week_plan=1,dares=2,dream=2,opus=2,estates=2,family=2,friend=2,foe=2,self=2,body=2,aims=2,clan=2,
bank=3,stock=3,biz=3,ads=3,press_man=3,street=5,under=5,ring=5,band=5,front=5}local ra={{'0FK','0FK'},{'0FL','0FL'},{'0FM','0FM'},{'0FN','0FN'},{'0FO','0FO'}}
ar.deals=function(ct)local e={{'h',d(-770)}}local mq={{'g',{d(-919),s.link('work')}},{'g',{d(-805),s.link('home')},{d(-985),s.link('people')}},{'g'},{'g',{d(-949),s.link('city')}},{'g'}}
for C,o in ipairs(T.CATS)do local u=mq[1];u[#u+1]={a.T(o[2]),function()s.go('cat',o[1])end}end
for C,t in ipairs(s.dealsMore)do
if not t[3]or t[3]()then local u=mq[z4[t[2]]or 4];u[#u+1]={a.T(t[1]),function()s.go(t[2])end}end
end
local cn=type(ct)=='number'and mq[ct]
if cn then e[1]={'h',a.T(ra[ct])};e[#e+1]=cn
else
e[#e+1]={'s',a.T(ra[1])};e[#e+1]=mq[1]local aI={'g'}for j=2,#mq do if#mq[j]>1 then aI[#aI+1]={a.T(ra[j]),function()s.go('deals',j)end}end end
e[#e+1]={'s',d(-986)};e[#e+1]=aI
end
local c=a.st.hero
local bB=E.rumour(E.town())if not ct and not E.post(c)and bB then e[#e+1]={'s',a.F(d(-987),w.name(bB))}end
return e
end
ar.dead=function()
local c=a.st.hero
local v=c.dead
return{{'h',d(-988)},{'t',a.F(d(-989),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),w.name(a.st.towns[v.town]))},
{'r',d(-974),a.T(ae.edu[c.edu+1])},{'r',d(-990),tostring(c.shifts)},{'r',d(-991),a.money(c.cash+c.bank)},{'gap',10},{'b',d(-796),function()s.home('start')end}}
end
ar.flat=function(i)local q,c=a.st,a.st.hero
local b=i and q.towns[i.t]local f=b and w.at(b,i.i)if not f or not w.roomAt(b,i.i)then return{{'h',d(-992)},{'t',d(-993)}}end
local K=T.flatPrice(b,i.i,i.n)local function nv()if c.cash<K then a.note(d(-994));return false end
T.sellFlat(c)a.pay('hero',{b.id,'biz'},K,'build')c.home={town=b.id,plot=i.i,flat=i.n}a.note(d(-995))
s.back()return true
end
local e={{'h',a.F(d(-996),i.n)},{'t',a.T(f.name)..', '..w.name(b)..a.F(d(-997),w.condOf(b.plots[i.i]))},{'r',d(-939),a.money(K)},
{'r',d(-998),a.money(T.flatFee(b,i.i,i.n))..d(-818)},{'s',d(-999)}}
local aI={'g'}for j=2,4 do aI[#aI+1]={a.F(d(-1000),j),function()i.n=j end,i.n==j}end
e[#e+1]=aI
local dS=c.town~=b.id and d(-930)or c.home and c.home.own and d(-1001)or nil
e[#e+1]={'b',a.F(d(-1002),a.money(K)),nv,nil,dS or c.cash<K and d(-994)or nil}if a.Money and not dS then e[#e+1]=a.Money.creditRow('h',K,nv)end
return e
end
end

end}
