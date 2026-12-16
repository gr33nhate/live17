local t=L17
do
local c=t.V
local I,T,x,C=t.math.fl,t.math.min,t.math.max,t.math.round
local Y={out={},lod=0}c.Iso=Y
local bw,aQ=16,30
local aT={}local aO,bR,aI,bS,bx={},0,0,479,799
local ce,cf,e6,e7=40,25,240,190
local eD,cJ=0,0
local c4=(1<<aQ)-1
function Y.begin(hn,ak,bO,ad,u,G,at,af)bR,aI,bS,bx=hn,ak,bO,ad
ce,cf,e6,e7=u,G,at,af
aO={}for d=0,(ad-ak+1)*bw do aO[d]=0 end
aT={}for d=0,(ad-ak+1)*bw do aT[d]=0 end
Y.out={}end
function Y.at(F,v)eD,cJ=F,v end
local function aa(F,v,m)F,v=F+eD,v+cJ;return e6+(F-v)*ce,e7+(F+v)*cf-(m or 0)end
Y.P=aa
local cH=0
local bP,bQ={},{}local function fd(a,l,aB)local i,s=1e9,-1e9
local be,a2=a[l-1],a[l]for d=1,l,2 do
local cz,b4=a[d],a[d+1]if(a2<=aB and b4>=aB)or(b4<=aB and a2>=aB)then
local g,m=be,cz
if a2~=b4 then g=be+(aB-a2)*(cz-be)/(b4-a2);m=g end
if g<i then i=g end;if m<i then i=m end;if g>s then s=g end;if m>s then s=m end
end
be,a2=cz,b4
end
return i,s
end
local function bc(a)local l=#a
local cR,cN=1e9,-1e9
for d=2,l,2 do local j=a[d];if j<cR then cR=j end;if j>cN then cN=j end end
local ak,ad=x(aI,I(cR+0.5)),T(bx,I(cN+0.5))if ak>ad then return end
cH=cH+(ad-ak)*3
for j=ak,ad do bP[j],bQ[j]=1e9,-1e9 end
local be,a2=a[l-1],a[l]for d=1,l,2 do
local cz,b4=a[d],a[d+1]local aj,as,aA,aH=be,a2,cz,b4
if as>aH then aj,as,aA,aH=aA,aH,aj,as end
local an,cm=-(-as//1)|0,aH//1|0
if an<ak then an=ak end;if cm>ad then cm=ad end
if as==aH then
if an==cm then
if aA<aj then aj,aA=aA,aj end
if aj<bP[an]then bP[an]=aj end;if aA>bQ[an]then bQ[an]=aA end
end
elseif an<=cm then
local k=(aA-aj)/(aH-as)local g=aj+(an-as)*k
for j=an,cm do
if g<bP[j]then bP[j]=g end;if g>bQ[j]then bQ[j]=g end
g=g+k
end
end
be,a2=cz,b4
end
if ak<cR then bP[ak],bQ[ak]=fd(a,l,cR)end
if ad>cN then bP[ad],bQ[ad]=fd(a,l,cN)end
local by=(ak-aI)*bw
for j=ak,ad do
local i,s=(bP[j]+0.5)//1|0,(bQ[j]+0.5)//1|0
if i<0 then i=0 end;if s>479 then s=479 end
if i<=s then
local cG,dD=by+i//aQ,by+s//aQ
local B,Q=c4<<(i%aQ)&c4,c4>>(aQ-1-s%aQ)if cG==dD then aO[cG]=aO[cG]|(B&Q)
else
aO[cG]=aO[cG]|B
for u=cG+1,dD-1 do aO[u]=c4 end
aO[dD]=aO[dD]|Q
end
end
by=by+bw
end
end
Y.mark=bc
local L
local function ac(g,j)local l=#L
if l>=112 then local an=L;L={an[l-1],an[l]};l=2;Y.out[#Y.out+1]=L end
L[l+1]=g;L[l+2]=j
end
local function bK(g,j)L={g,j};Y.out[#Y.out+1]=L end
local function dz(g,j)local l=#L;if L[l-1]~=g or L[l]~=j then ac(g,j)end end
local function ay(a)if cH>2500 then cH=0;c.pause(8)end
local aO,aT,bR,aI,bS,bx=aO,aT,bR,aI,bS,bx
local aX=false
local aA,aH=(a[1]+0.5)//1|0,(a[2]+0.5)//1|0
for d=3,#a-1,2 do
local aj,as=aA,aH
aA,aH=(a[d]+0.5)//1|0,(a[d+1]+0.5)//1|0
local aM,aV=aA-aj,aH-as
local l,B=aM<0 and-aM or aM,aV<0 and-aV or aV
if B>l then l=B end
cH=cH+l+2
local ds=d==3 and 0 or 1
if as<aI and aH<aI or as>bx and aH>bx or aj<bR and aA<bR or aj>bS and aA>bS then
aX=false
elseif aj<bR or aA<bR or aj>bS or aA>bS or as<aI or aH<aI or as>bx or aH>bx then
local cD,cE=l>0 and aM/l or 0,l>0 and aV/l or 0
local dj,dk=aj,as
for h=ds,l do
local g,j=(aj+cD*h+0.5)//1|0,(as+cE*h+0.5)//1|0
local u,bz=0,0
local dY=g>=bR and g<=bS and j>=aI and j<=bx
if dY then u=(j-aI)*bw+g//aQ;bz=1<<(g%aQ);dY=aO[u]&bz==0 end
if dY then
if not aX then bK(g,j);aX=true end
aT[u]=aT[u]|bz
elseif aX then dz(dj,dk);aX=false end
dj,dk=g,j
end
elseif aM==0 then
local aw=aV<0 and-1 or 1
local bz,gh=1<<(aj%aQ),aw*bw
local u=(as+aw*ds-aI)*bw+aj//aQ
for h=ds,l do
if aO[u]&bz==0 then
if not aX then bK(aj,as+aw*h);aX=true end
aT[u]=aT[u]|bz
elseif aX then dz(aj,as+aw*(h-1));aX=false end
u=u+gh
end
else
local cD,cE=aM/l,aV/l
local df,dg=aj+0.5,as-aI+0.5
for h=ds,l do
local g,j=(df+cD*h)//1|0,(dg+cE*h)//1|0
local u,bz=j*bw+g//aQ,1<<(g%aQ)
if aO[u]&bz==0 then
if not aX then bK(g,j+aI);aX=true end
aT[u]=aT[u]|bz
elseif aX then dz((df+cD*(h-1))//1|0,((dg+cE*(h-1))//1|0)+aI);aX=false end
end
end
if aX then dz(aA,aH)end
end
end
Y.path=ay
local function bo(b)local a={}for d=1,#b,3 do a[#a+1],a[#a+2]=aa(b[d],b[d+1],b[d+2])end
ay(a)end
Y.line=bo
local function cc(b)local a={}for d=1,#b,3 do a[#a+1],a[#a+2]=aa(b[d],b[d+1],b[d+2])end
bc(a)end
Y.cover=cc
local function bm(aR,aS,a6,aZ,at,af,aM,aV,aw)if Y.lod>0 then aw=aw+Y.lod end
local bn=x(math.abs(a6-aR),math.abs(aZ-aS),math.abs(at-aM))
local l=I(bn/aw)if l<1 then return end
local a,bl={},false
for d=1,l do
local b=d/(l+1)local bO,ad,co,cp=aR+(a6-aR)*b,aS+(aZ-aS)*b,aM+(at-aM)*b,aV+(af-aV)*b
if bl then bO,ad,co,cp=co,cp,bO,ad end
bl=not bl
a[#a+1]=bO;a[#a+1]=ad;a[#a+1]=co;a[#a+1]=cp
end
ay(a)end
Y.hatch=bm
local function ci(i,s,f,k,aw)local aR,aS=aa(i[1],i[2],i[3]);local a6,aZ=aa(s[1],s[2],s[3]);local at,af=aa(f[1],f[2],f[3]);local aM,aV=aa(k[1],k[2],k[3])bm(aR,aS,a6,aZ,at,af,aM,aV,aw)end
local function hm(aR,aS,a6,aZ,m,G,l,u)
local a={}local bn=a6-aR
for d=1,l do
local f=aR+bn*d/(l+1)-u/2
for h=0,u-1 do
local g=f+h
local j=aS+(aZ-aS)*(g-aR)/bn-m
local i,s=j,j-G
if h%2==1 then i,s=s,i end
a[#a+1]=g;a[#a+1]=i;a[#a+1]=g;a[#a+1]=s
end
if u%2==1 then local g=f+u-1;a[#a+1]=g;a[#a+1]=aS+(aZ-aS)*(g-aR)/bn-m end
end
if#a>=4 then ay(a)end
end
local function hi(S,U,E,D,aP,al,Z)Z=Z or{}local dj,dk=aa(S,D,aP);local d6,d7=aa(E,D,aP);local ff,dv=aa(E,U,aP)local G=al-aP
local K=Z.fl or 1
local dU=G/K
local hl=x(2,T(Z.wh or 5,I(dU*0.5)))if(Z.nl or 0)>0 then for d=0,K-1 do hm(dj,dk,d6,d7,d*dU+dU*0.32,hl,Z.nl,Z.w or 2)end end
if(Z.dark or 3)>0 then bm(d6,d7,ff,dv,ff,dv-G,d6,d7-G,Z.dark or 3)end
bo({S,D,aP,E,D,aP,E,U,aP,E,U,al,E,D,al,E,D,aP,E,D,al,S,D,al,S,D,aP})cc({S,D,aP,E,D,aP,E,U,aP,E,U,al,E,D,al,S,D,al})end
Y.walls=hi
local function gv(S,U,E,D,m,a3)
a3=a3 or 0.06
bo({S,D,m,S,U,m,E,U,m,E,D,m,S,D,m})if a3>0 then bo({S+a3,D-a3,m,S+a3,U+a3,m,E-a3,U+a3,m,E-a3,D-a3,m,S+a3,D-a3,m})end
cc({S,D,m,S,U,m,E,U,m,E,D,m})end
Y.flat=gv
local function gx(S,U,E,D,m,o,fY,aw)
local Q=0.035
S,U,E,D=S-Q,U-Q,E+Q,D+Q
aw=aw or 3
if fY=='v'then
local B=(S+E)/2
ci({E,D,m},{E,U,m},{B,U,m+o},{B,D,m+o},x(2,aw-1))bo({S,D,m,E,D,m,B,D,m+o,S,D,m,B,D,m+o,B,U,m+o,E,U,m,E,D,m})cc({S,D,m,E,D,m,E,U,m,B,U,m+o,B,D,m+o})
else
local B=(U+D)/2
ci({S,D,m},{E,D,m},{E,B,m+o},{S,B,m+o},aw+2)ci({E,D,m},{E,U,m},{E,B,m+o},{E,B,m+o},2)bo({E,U,m,E,D,m,E,B,m+o,E,U,m,E,D,m,S,D,m,S,B,m+o,E,B,m+o})cc({S,D,m,E,D,m,E,U,m,E,B,m+o,S,B,m+o})
end
end
Y.gable=gx
local function gB(S,U,E,D,m,o,aw)local Q=0.035
S,U,E,D=S-Q,U-Q,E+Q,D+Q
local cs,ct=E-S,D-U
local i,s,f,k
if cs>=ct then i,s,f,k=S+ct/2,U+ct/2,E-ct/2,U+ct/2 else i,s,f,k=S+cs/2,D-cs/2,S+cs/2,U+cs/2 end
aw=aw or 3
local dn,dp={i,s,m+o},{f,k,m+o}if cs>=ct then
ci({S,D,m},{E,D,m},dp,dn,aw+2);ci({E,D,m},{E,U,m},dp,dp,2)bo({S,D,m,E,D,m,E,U,m,f,k,m+o,E,D,m,f,k,m+o,i,s,m+o,S,D,m})cc({S,D,m,E,D,m,E,U,m,f,k,m+o,i,s,m+o})else
ci({S,D,m},{E,D,m},dn,dn,aw+2);ci({E,D,m},{E,U,m},dp,dn,2)
bo({S,D,m,E,D,m,E,U,m,f,k,m+o,i,s,m+o,E,D,m,i,s,m+o,S,D,m})cc({S,D,m,E,D,m,E,U,m,f,k,m+o,i,s,m+o})end
end
Y.hip=gB
local function g1(F,v,o,aG,aP,al,bh,eJ)local g,j=aa(F,v,0)local d=cf/ce
local a={}local function ey(at,af,fe,an,cm,l)for h=0,l do local i=an+(cm-an)*h/l;a[#a+1]=at+fe*math.cos(i);a[#a+1]=af+fe*d*math.sin(i)end end
local l=o>=7 and 8 or 4
if bh=='dome'or bh=='cone'then
local h={}local G=bh=='dome'and aG or aG*2
if bh=='dome'then for ab=0,8 do local i=math.pi*(1-ab/8);h[#h+1]=g+aG*math.cos(i);h[#h+1]=j-al-G*math.sin(i)end
else h={g-aG-1,j-al,g,j-al-G,g+aG+1,j-al}end
for ab=1,T(4,I(aG/2))do local i=ab/(I(aG/2)+1);local b=bh=='dome'and(1-i*i)^0.5 or 1-i
h[#h+1]=g+aG*i;h[#h+1]=j-al+1;h[#h+1]=g+aG*i;h[#h+1]=j-al-G*b;h[#h+1]=g+aG*i;h[#h+1]=j-al+1 end
ay(h)local B={}if bh=='dome'then for ab=0,8 do local i=math.pi*(1-ab/8);B[#B+1]=g+aG*math.cos(i);B[#B+1]=j-al-G*math.sin(i)end else B={g-aG-1,j-al,g,j-al-G,g+aG+1,j-al}end
bc(B)else
ey(g,j-al,aG,0,2*math.pi,2*l);ay(a);bc(a);a={}end
if(eJ or 2)>0 and o>=2 then
local h,bl={},false
local i=o*0.25
while i<o do
local b=i/o
local aB=(1-b*b)^0.5*d
local bO,ad,co,cp=g+i,j-aP+o*aB,g+aG*b,j-al+aG*aB
if bl then bO,ad,co,cp=co,cp,bO,ad end
bl=not bl
h[#h+1]=bO;h[#h+1]=ad;h[#h+1]=co;h[#h+1]=cp
i=i+(eJ or 2)+Y.lod
end
if#h>=4 then ay(h)end
end
a={g-aG,j-al}ey(g,j-aP,o,math.pi,0,l)a[#a+1]=g+aG;a[#a+1]=j-al
ay(a);bc(a)end
Y.round=g1
local function ge(F,v,o,gM)local g,j=aa(F,v,0)
local a={}for h=0,12 do local i=math.pi*h/6;a[#a+1]=g+o*math.cos(i);a[#a+1]=j+o*cf/ce*math.sin(i)end
ay(a);if gM then bc(a)end
end
Y.disc=ge
local function hd(F,v,H,gu)local g,j=aa(F,v,0)if gu then
local a,u={},H*0.36
for h=0,3 do
local aB=j-H+H*0.27*h
local i=u*(0.25+h*0.25)a[#a+1]=g+i*0.45;a[#a+1]=aB;a[#a+1]=g-i;a[#a+1]=aB+H*0.2;a[#a+1]=g+i;a[#a+1]=aB+H*0.2
a[#a+1]=g+1;a[#a+1]=aB+H*0.05;a[#a+1]=g+i*0.8;a[#a+1]=aB+H*0.13
end
a[#a+1]=g;a[#a+1]=j-2;a[#a+1]=g;a[#a+1]=j
ay(a);bc({g,j-H,g-u,j-2,g+u,j-2})
else
local o=H*0.36
local af=j-H*0.62
local a,B={g,j,g,af+o},{}for h=0,9 do
local i=math.pi/2+h*math.pi*2/9
local ab=o*(0.92+(h*7+I(g))%3*0.1)a[#a+1]=g+ab*math.cos(i);a[#a+1]=af+ab*math.sin(i);B[#B+1]=a[#a-1];B[#B+1]=a[#a]end
local h=1
while h<o*1.5 do
local aB=af+o*0.75-h
local eQ=x(0,o*o-(aB-af)*(aB-af))^0.5
local i,s=g+eQ*0.1,g+eQ*0.9
if I(h/2)%2==1 then i,s=s,i end
a[#a+1]=i;a[#a+1]=aB;a[#a+1]=s;a[#a+1]=aB
h=h+2+Y.lod
end
ay(a);bc(B);bc({g-1,j,g+1,j,g+1,af,g-1,af})end
end
Y.tree=hd
function Y.flag(F,v,m,G)
local g,j=aa(F,v,m)ay({g,j,g,j-G,g+8,j-G+1,g+8,j-G+5,g,j-G+5,g,j-G+2,g+8,j-G+3})end
function Y.cross(F,v,m,H)local g,j=aa(F,v,m)ay({g,j,g,j-H,g,j-H*0.65,g-H*0.3,j-H*0.65,g+H*0.3,j-H*0.65})end
function Y.redcross(F,v,m,H)local g,j=aa(F,v,m)local i=H/2
local a={}for h=-1,1 do a[#a+1]=g-i+2;a[#a+1]=j+h;a[#a+1]=g+i-2;a[#a+1]=j+h end
ay(a);a={}for h=-1,1 do a[#a+1]=g+h;a[#a+1]=j-i+2;a[#a+1]=g+h;a[#a+1]=j+i-2 end
ay(a)a={g-i,j-i,g+i,j-i,g+i,j+i,g-i,j+i,g-i,j-i}ay(a);bc(a)end
function Y.smoke(F,v,m,H)
local g,j=aa(F,v,m)local a={}for h=0,3 do
local at,af,o=g+3+h*H*0.9,j-3-h*H*0.55,2+h*1.3
for i=0,5 do a[#a+1]=at-o*math.cos(i*1.05);a[#a+1]=af-o*math.sin(i*1.05)end
end
ay(a)end
function Y.car(F,v,fX)local g,j=aa(F,v,0)local d=cf/ce*(fX and 1 or-1)local a={}
for h=0,3 do local i,s=-5,5;if h%2==1 then i,s=s,i end;a[#a+1]=g+i;a[#a+1]=j+i*d-h;a[#a+1]=g+s;a[#a+1]=j+s*d-h end
ay(a)ay({g-3,j-3*d-4,g-2,j-2*d-6,g+2,j+2*d-6,g+3,j+3*d-4})bc({g-5,j-5*d-4,g+5,j+5*d-4,g+5,j+5*d,g-5,j-5*d})end
function Y.show(P)
if c.dry then error('ready',0)end
local r=c.g
for d=1,#P do
local a=P[d]if#a>=4 then if r.polyline then r:polyline(a)else for ab=1,#a-3,2 do r:line(a[ab],a[ab+1],a[ab+2],a[ab+3])end end
elseif#a==2 then c.g:line(a[1],a[2],a[1],a[2])end
end
end
function Y.tidy(eb)eb=eb or 18
local cI=13
local b7,l={},0
for O,a in ipairs(Y.out)do
local bn=0
for d=1,#a-3,2 do
local i,s=a[d+2]-a[d],a[d+3]-a[d+1]if i<0 then i=-i end;if s<0 then s=-s end
bn=bn+(i>s and i or s);if bn>=3 then break end
end
if bn>=3 then l=l+1;b7[l]=a end
end
local dZ,dS={},{}local function cW(g,j,v)local bE=(j//cI)*64+g//cI;local f=dZ[bE];if not f then f={};dZ[bE]=f end;f[#f+1]=v end
for d=1,l do local a=b7[d];cW(a[1],a[2],d);cW(a[#a-1],a[#a],-d)end
local function hj(aj,as,aA,aH,k)if k<=2 then return true end
local d5=0
local aT=aT
local cD,cE=(aA-aj)/k,(aH-as)/k
local df,dg=aj+0.5,as-aI+0.5
for h=1,k-1 do
local g=(df+cD*h)//1|0
if aT[((dg+cE*h)//1|0)*bw+g//aQ]>>g%aQ&1==0 then d5=d5+1;if d5>1 then return false end end
end
return true
end
local function gS(g,j)local dL,dK=nil,eb+1
local at,af=g//cI,j//cI
for br=0,2 do
for d0=af-br,af+br do for d_=at-br,at+br do
if br==0 or d0==af-br or d0==af+br or d_==at-br or d_==at+br then
local f=dZ[d0*64+d_]if f then
for ab=#f,1,-1 do
local v=f[ab]local d=v<0 and-v or v
if dS[d]then f[ab]=f[#f];f[#f]=nil
else
local a=b7[d]local be,a2=a[1],a[2]if v<0 then be,a2=a[#a-1],a[#a]end
local k=x(math.abs(be-g),math.abs(a2-j))if k<dK and hj(g,j,be,a2,k)then dL,dK=v,k end
end
end
end
end
end end
if dL and dK<=br*cI then break end
end
return dL
end
local b_={}local L
local ek=0
local function ac(g,j)if#L>=112 then local i,s=L[#L-1],L[#L];L={i,s};b_[#b_+1]=L end
if L[#L-1]~=g or L[#L]~=j then L[#L+1]=g;L[#L+1]=j end
end
for H=1,l do
if not dS[H]then
L={};b_[#b_+1]=L
local v=H
while v do
local d=v<0 and-v or v
local a=b7[d]dS[d]=true
if v>0 then
if#L+#a<=112 then
local l,an=#L,1
if l>0 and L[l-1]==a[1]and L[l]==a[2]then an=3 end
table.move(a,an,#a,l+1,L)else for ab=1,#a,2 do ac(a[ab],a[ab+1])end end
else for ab=#a-1,1,-2 do ac(a[ab],a[ab+1])end end
ek=ek+1;if ek%25==0 then c.pause(8)end
v=gS(L[#L-1],L[#L])end
end
end
for d,a in ipairs(b_)do b_[d]={table.unpack(a)}end
Y.out=b_
aO,aT={},{}return b_
end
t.reg('iso',{reset=function()end})
end
do
local c=t.V
local I,ex,T,x,C,J=t.math.fl,t.math.abs,t.math.min,t.math.max,t.math.round,t.math.clamp
local e,bg,ba=c.L,c.Ltbl,c.roll
local M=c.World
local fM={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local fL={'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum','Factories','Airport','Power station','Water works','Sewage plant','Waste service','Shop','Office','Shopping mall','Maternity clinic','Nursing home'}
local fH={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local fG={'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'}
local fJ={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local fI={'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'}
local fR={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local fQ={'Groceries','Bakery','Clothing','Hardware','Books','Electronics','Pharmacy','Outdoor gear','Auto parts','Second-hand'}
local fN={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local fK={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local eu={19,20,21,13}local ev={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local ew={__index=function(b,d)local p=ev[d];if p then return rawget(b,p)end end,__newindex=function(b,d,v)rawset(b,ev[d]or d,v)end,}local ep={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local fz={__index=function(b,d)local p=ep[d];if p then return rawget(b,p)end end,
__newindex=function(b,d,v)rawset(b,ep[d]or d,v)end,}local er={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local dE={}for bZ,aE in ipairs(er)do dE[aE]=bZ end
local fB={__index=function(b,d)local p=dE[d];if p then return rawget(b,p)end end,__newindex=function(b,d,v)rawset(b,dE[d]or d,v)end,}local n={}function n.counts()local k={}
for p=1,#er do k[p]=0 end
return setmetatable(k,fB)end
function n.addCounts(eL,b7)for p=1,32 do eL[p]=eL[p]+b7[p]end
end
function n.pickLocal(b,H,l)local G=b.cells[1]return ba(G,7000+H*37+(H*G)%853,l)end
c.pickLocal=n.pickLocal
function n.mayor(b,gY)
if not gY and b and b.id and c.Owner and c.Owner.vacant(b.id)>0 then return e(false,'being chosen')end
if b and b.id and c.Politics and c.Politics.mayorCid==b.id and c.person then
return c.person.name
end
local F=(b.originId or b.id or 1)+(c.Power and b.id and c.Power.epoch(b.id)*37 or 0)
local i=(c.seed+F*5)%16+1
local s=(I((c.seed%256+F*5)/16)+F*3)%16+1
return bg(fH,fG,i)..' '..bg(fJ,fI,s)end
c.mayor=n.mayor
function n.placeName(d)if d==5 and c.year<1900 then return e(false,'Coach station')end
if d==21 and c.year<1955 then return e(false,'Market hall')end
return bg(fM,fL,d)or''end
function n.nuclear(b)local _=M.Countries()return c.year>=1960 and not b.ghost and _[b.country].developed and b.class>=3 and n.pickLocal(b,773,4)==1
end
function n.utility(b,d)local _=M.Countries()if d==15 then
if(b.startFall or c.year+1)-1<1885 then return e(false,'Steam boiler house')end
if n.nuclear(b)then return e(false,'Nuclear power station')end
for O,p in ipairs(b.cells)do
for k=1,6 do local ab=M.near(p,k);if ab and M.stream(p,ab)then return e(false,'Hydropower station')end end
end
return(c.year<1950 or _[b.country].fuel)and e(false,'Coal power plant')or e(false,'Gas power plant')end
if d==16 then return e(false,'Water pumping')end
if d==17 then return e(false,'Sewage treatment')end
if d==18 then return(c.year>=1900 and _[b.country].high>135 and b.class>2)and e(false,'Waste incinerator')or e(false,'Landfill')end
return n.placeName(d)end
c.utility=n.utility
function n.amount(b,d)local _=M.Countries()local eM=(b.startFall or c.year+1)-1
if(d==14 and eM<1910)or(d>=6 and d<=8 and eM<1830)then return 0 end
local aD=b.ghost and b.peak or b.basePop or b.pop
local u=_[b.country].high or _[b.country].inc or 90
if d==22 or d==23 then
if b.class==1 then return(d==23 and aD>=3000 and u>95 and ba(b.cells[1],412,5)==1)and 1 or 0 end
if aD<(d==22 and 12000 or 8000)and ba(b.cells[1],410+d,4)>1 then return 0 end
return J(1+I(aD*u/(d==22 and 9500000 or 6800000)),1,96)end
if d>=15 and d<=18 then return 1 end
if d==13 then return b.ghost and(b.was or 0)or b.now end
if d==14 then return b.air and 1 or 0 end
if d==6 then return b.station and 1 or 0 end
if d==7 then return(_[b.country].developed and b.station and(b.class>=4 or _[b.country].cap==b.id))and 1 or 0 end
if d==8 then return(b.station and b.now>1)and 1 or 0 end
if d==9 then return b.class==1 and(ba(b.cells[1],225,4)==1 and 1 or 0)or T(4,b.class-1)end
if b.class==1 then
if d==2 or d==12 then return 0 end
return(ba(b.cells[1],220+d,1000)<=u*({2,0,0.3,0.6,1,0,0,0,0,3,0.5,0})[d]and aD>700)and 1 or 0
end
if d==5 then return x(1,I(b.class*u/215))end
if d==2 and(b.class<3 or(b.class==3 and u<85))then return 0 end
local bH=({5,1,2,2,1,1,1,1,1,3,2,1})[d]or 1
return T(96,I((b.class-1)^2*u*bH/155+ba(b.cells[1],233+d,100)/100))end
function n.yearBuilt(b,d,F)local gi=d==14 and 1910 or d==5 and 1900 or(d>=6 and d<=8)and 1830 or(d==21 and 1955)or 0
local ao
if b.ghost then ao=x(b.founded or 1750,(b.startFall or 1950)-1-n.pickLocal(b,d*1000+F,62))elseif d==13 then ao=x(b.founded or 1800,c.tech(b.items[F]or 1),(c.base-66)+ba(b.cells[1],13501+F*9,64))elseif d>=19 then ao=(c.base-67)+n.pickLocal(b,d*500+F,66)
else ao=(c.base-88)+n.pickLocal(b,d*1000+F,86)end
return x(gi,T(c.year,ao))end
c.yearBuilt=n.yearBuilt
function n.private(d)return d==13 or(d>=19 and d<=21)end
function n.shopProfile(b,F)if b.class==1 and F==1 then return 1,e(false,'Village general store')end
local bZ=F==1 and 1 or F==2 and 7 or n.pickLocal(b,F+2500,10)if bZ==6 and c.year<t.cfg.techYears.mobile then
return 4,e(false,'Haberdashery')end
if bZ==9 and c.year<1920 then
return 4,(c.modernTown(b.id)and e(false,'Garage & car hire')or c.year>=1945 and e(false,'Car & cart repairs')or e(false,'Saddlery & smithy'))
end
return bZ,bg(fR,fQ,bZ)..' №'..F
end
function n.staff(r,F)if not r or F>r.open or not r.filled then return 0,0 end
local function dy(v)return I(v/r.open)+(F<=v%r.open and 1 or 0)end
return dy(r.filled),dy(r.slots)end
c.staff=n.staff
function n.company(b,d,F)
local _=M.Countries()local r=b.business and b.business[d]if not r then return 0,0,0,0,c.base,c.base,0,5 end
local cF=d*501+F
local bK=n.pickLocal(b,cF+660,5)+5
local bV=F>r.open and(b.empty or(c.base+1-n.pickLocal(b,cF+12,26)))or nil
local ho=n.yearBuilt(b,d,F)
local u=_[b.country].inc or 80
local bf=bV and c.decay(bK,bV)or J(C(bK+u/35+n.pickLocal(b,cF+92,4)-5),1,10)local cj=bV and 0 or I(b.market*r.weight*(67+n.pickLocal(b,cF+10,44)+bf)/100)if t.mods.business and t.mods.business.getOwnedOverride then
local ea=t.mods.business.getOwnedOverride(b.id,d,F)if ea then
cj=ea.annualSales
bf=ea.condition
end
end
local ee=I(1.0*cj*_[b.country].rate/100)local hg=I(cj*(4.0+n.pickLocal(b,cF+73,6))/100)local fw=bV and 0 or x(1,T(I(b.pop*0.05),I(cj/(30000+n.pickLocal(b,cF+5,30000)))))
if r.filled then fw=n.staff(r,F)end
return cj,ee,hg,bf,bV,ho,fw,bK
end
c.company=n.company
function n.commerce(b)local _=M.Countries()local f=_[b.country];local l=b.class
local aD=b.ghost and b.peak or b.pop
b.business={};b.tax=0.0;b.turnover=0.0;b.firms=0;b.privateCost=0
local el=0
for O,d in ipairs(eu)do
local aU,u
if d==19 then aU=T(96,1+I(aD/1800)+n.pickLocal(b,91,l)-1);u=1
elseif d==20 then aU=l>=2 and T(54,1+I(aD/8500))or 0;u=3
elseif d==21 then aU=(l>=3 and c.year>=1910)and T(15,1+I(aD/110000))or 0;u=18
else aU=b.ghost and(b.was or 0)or x(b.now,b.before or 0);u=14 end
if aU>0 then
local fV=b.ghost and 0 or d==13 and b.now or x(d==19 and 1 or 0,aU-I(aU*x(0,100-f.inc)/260))b.business[d]=setmetatable({aU,fV,u,0.0,0.0,0,0},fz)el=el+u*aU
end
end
b.market=b.pop*(2630.0+f.inc*70+b.now*90+n.pickLocal(b,57,850))/x(1,el)for O,d in ipairs(eu)do
local r=b.business[d]if r then
for F=1,r.open do
if F%16==0 then c.pause(4)end
local cj,ee,f8=n.company(b,d,F)r.tax=r.tax+ee;r.sales=r.sales+cj;b.privateCost=b.privateCost+f8
end
b.firms=b.firms+r.open;b.tax=b.tax+r.tax;b.turnover=b.turnover+r.sales
end
end
if t.mods.business and t.mods.business.getNewFirmsCityDelta then
local gp,gq=t.mods.business.getNewFirmsCityDelta(b.id,f.rate)b.turnover=b.turnover+gp
b.tax=b.tax+gq
end
end
c.commerce=n.commerce
function n.condition(b,d,F)if n.private(d)then
local O,O,O,G,bV,O,O,bK=n.company(b,d,F)return bV and(G==0 and 6 or 5)or G>=9 and 2 or G>=5 and 3 or 4,G,bV,bK
end
local r=b.services and b.services[d]
if not r or F>r.open then
local fk=b.empty or(c.base-10)local fg=c.decay(6,fk)return fg==0 and 6 or 5,fg,fk,6
end
local bf=r.health
if r.count>1 then
local ae=T(1,(c.year+1-n.yearBuilt(b,d,F))/20)bf=J(96+(bf-96)*ae+n.pickLocal(b,d*1000+F,17)-9,4,100)
end
local cd=J(C(bf/10),1,10)return(cd==10 and n.yearBuilt(b,d,F)>=c.year-7)and 1 or cd>=8 and 2 or cd>=5 and 3 or 4,cd
end
c.condition=n.condition
function n.resolve(b)local _=M.Countries()local f=_[b.country];local e9=b.pop;local aD=b.ghost and b.peak or e9
b.style=n.pickLocal(b,11,5)b.birth=(b.empty or c.base)-32-n.pickLocal(b,12,36)b.support=J(48+I((f.inc-85)/2)+n.pickLocal(b,14,55)-26-(b.origin and 20 or 0),1,99)b.tenure=(b.empty or c.base)-T(n.pickLocal(b,17,15),(b.empty or c.base)-b.birth-27)
local a4,d4,c6={},{},{}b.services=a4
local ao=0
for d=1,23 do
local aU=n.private(d)and 0 or n.amount(b,d)if aU>0 then
local e_=fN[d]*(60+n.pickLocal(b,350+d,80))ao=ao+e_*aU
local gs=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[b.style]
local fZ=(gs==d and 49 or 0)+n.pickLocal(b,520+d,37)-19
d4[d],c6[d]=e_,fZ
a4[d]=setmetatable({aU,aU,77+n.pickLocal(b,83+d,22),0,0,0,0,0,0,0,0},ew)end
end
local dl=0.0
for d=1,23 do
local r=a4[d]if r then
r.unit=x(80,I(aD*(335+2.15*f.high)*d4[d]/x(1,ao)+d4[d]*0.08))
dl=dl+1.0*r.unit*r.count
end
end
b.need=b.ghost and 0 or dl
b.spend,b.repairs,b.closed,b.waterUse,b.powerUse,b.trash=0.0,0.0,0,0,0,0
if b.ghost then
for O,r in pairs(a4)do r.open=0;r.health=0;b.closed=b.closed+r.count end
b.cover,b.med,b.risk,b.doctors=0,0,0,0
return
end
b.cover=T(100,I(b.income*100.0/x(1,dl)))for d=1,23 do
local r=a4[d]if r then
if b.cover<80 and c6[d]<5 and d~=13 and d~=6 and d~=14 then
local am=J((80-b.cover-c6[d])/100,0,0.7)r.open=r.count-I(r.count*am)end
b.closed=b.closed+r.count-r.open
local eB=1.0*r.open*r.unit
local dX=J(b.cover/100.0*(1+c6[d]/200.0),0.15,1.0)local cx=I(eB*dX)local hk=5.7+n.pickLocal(b,400+d,26)/10
r.health=J(r.health+6*(1.25*dX-hk*(1-dX)),4,100)r.cost=cx;r.repair=x(0,cx-I(eB*0.68))
r.kw=I(r.unit/35)+2;r.m3=I(r.unit/145)+1;r.kg=I(r.unit/24)+5
b.spend=b.spend+cx;b.repairs=b.repairs+r.repair
b.powerUse=b.powerUse+r.kw*r.open;b.waterUse=b.waterUse+r.m3*r.open;b.trash=b.trash+r.kg*r.open
end
end
local function cC(d)local r=a4[d];if not r or r.count==0 then return 0 end
return C(r.health*r.open/r.count)end
b.power=cC(15)b.water=C(cC(16)*(0.38+0.0062*b.power))b.sewer=C(cC(17)*(0.45+0.0055*b.power))b.waste=cC(18)local he=a4[2]and cC(2)or(b.class==1 and 24 or 40)b.med=C(cC(3)*(0.4+0.006*he)*(0.6+0.004*b.power))
b.doctors=I(b.med*(a4[3]and a4[3].count or 0)*0.54)b.risk=J(C(100-(b.water*0.26+b.sewer*0.21+b.waste*0.2+b.med*0.26+b.power*0.07)),1,99)b.cases=I(e9*b.risk/1900)end
c.resolve=n.resolve
function n.setOpen(b,d,l)if b.open0~=b.services then b.open0,b.openN=b.services,{}end
if b.openN[d]==nil then b.openN[d]=b.services[d].open end
b.services[d].open=l
end
function n.newService(b,d)if not b.services[d]then
b.services[d]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},ew)b.services[d].built=1
end
return b.services[d]end
function c.modernTown(w)
local b=M.Cities()[w or 0]if not b or b.ghost then return false end
local eW=(M.Countries()[b.country]or{}).inc or 80
local an=b.class>=3 and 1925 or b.class==2 and 1938 or 1968
return c.year>=an+(eW<50 and 22 or eW<75 and 8 or 0)end
function n.census(b)if b.openN and b.open0==b.services then for d,l in pairs(b.openN)do b.services[d].open=l end;b.openN={}end
local _=M.Countries()local k=n.counts();b.d=k
if b.ghost then return end
local f=_[b.country];local a=b.pop
local function ch(i,s)return n.pickLocal(b,3020+i,s)end
local dt=(b.gradeCount or 0)>0 and(b.gradeSum/b.gradeCount)or 6
local dr=J(0.52*f.inc+0.27*b.cover+1.6*dt+1.2*b.now+ch(2,15)-20,5,100)
k.pop=a;k.towns=1
k.kids=b.children or C(a*(140+ch(3,82)+dr*0.41)/1000)k.old=b.seniors or C(a*(105+ch(4,85)+(b.class==1 and 45 or 0)+0.23*(100-dr))/1000)k.adults=x(1,a-k.kids-k.old)k.outside=C(k.adults*(0.10+ch(5,8)/100))local di=x(1,k.adults-k.outside)
local dc=0
for d=1,23 do
local r=b.services[d]or b.business[d]if r then
if n.private(d)then
r.slots=r.open==0 and 0 or x(r.open,C(r.sales/(d==13 and 21500 or d==19 and 55000 or 31000)))else
r.slots=r.open==0 and 0 or x(r.open,C(r.open*fK[d]*(0.42+0.58*r.health/100)*T(1,(b.basePop or a)/3500)))
end
dc=dc+r.slots
end
end
local g8=C(di*(0.62+0.003*dr))local gD=x(0,g8-dc)k.jobs=dc+gD
if t.mods.business and t.mods.business.getNewFirmsJobs then
k.jobs=k.jobs+t.mods.business.getNewFirmsJobs(b.id)end
k.work=T(k.jobs,di)
k.seek=x(0,di-k.work)local ed,dV=0,0
for d=1,23 do
local r=b.services[d]or b.business[d]if r then
ed=ed+r.slots
local fu=C(1.0*ed*k.work/x(1,k.jobs))r.filled=fu-dV;dV=fu
if n.private(d)then k.private=k.private+r.filled else k.public=k.public+r.filled end
end
end
k.own=x(0,k.work-dV)local cY=k.seek/x(1,di)local cu=J(dr-35*cY,0,100)k.poor=C(a*J(0.52-0.0045*cu+cY*0.42,0.04,0.82))k.rich=T(a-k.poor,C(a*(0.015+0.00155*cu)))k.middle=x(0,a-k.rich-k.poor)
k.pay=1.0*k.work*C(205+cu*19+ch(10,160))k.road=J(C(dt),1,10)k.clean=J(C(1+9*(0.28*b.water+0.33*b.sewer+0.39*b.waste)/100-T(3,(b.now or 0)*0.9)-(cu<40 and 1.5 or 0)-ch(21,4)*0.8),1,10)local dq=b.services[4]local gW=(dq and dq.open>0)and((dq.health/100)*T(1,dq.filled*400/x(1,a)))or 0
k.safe=J(C(3.4+3*gW+cu*0.032-4.8*cY+ch(11,17)*0.1-0.9),1,10)k.crimes=I(a*(11-k.safe)*0.003)k.doctors=b.doctors
k.care=J(C(1+5.1*b.med/100+1.4*T(1,k.doctors*900/x(1,a))+0.08*dt),1,10)t.emit('city_mod',b,k)k.safeSum,k.careSum,k.cleanSum,k.roadsSum=k.safe*a,k.care*a,k.clean*a,dt*a
k.births=I(k.adults*(8+cu*0.1+k.care*0.4)/1000)k.deaths=T(a-1,I(a*(4+(10-k.care)*0.8+(10-k.clean)*0.4)/1000))end
c.census=n.census
function n.meanWeeklyWage(b)if not b or b.ghost or not b.d or b.d.work<=0 then return nil end
return J(C((b.d.pay/b.d.work)/34),22,68)
end
function n.econState(b)if not b or b.ghost or not b.d then
return{id='ghost',tag=e(false,'Abandoned'),mult=0,ratio=0,desc=e(false,'Settlement stands abandoned.')}end
local hb=x(1,(b.d.work or 0)+(b.d.seek or 0))
local cY=(b.d.seek or 0)/hb
local g7=22+(b.cover or 72)*0.22+(1.0-cY)*16+T(10,(b.now or 0)*3)+((b.class or 1)>=3 and 4 or 0)local gb=(((c.seed or 1)+(b.id or 1)*37+I((c.year or 1932)/2)*13)%41)-20
local bf=C(g7+gb+(b.econMod or 0))if bf>=66 then
return{id='boom',tag=e(false,'Booming'),mult=1.18,ratio=1.0,desc=e(false,'Economic boom: plants and offices are actively hiring (+18% pay).')}elseif bf>=51 then
return{id='stable',tag=e(false,'Stable'),mult=1.00,ratio=0.80,
desc=e(false,'Steady local economy with normal wages and openings.')}elseif bf>=39 then
return{id='stagnant',tag=e(false,'Stagnant'),mult=0.88,ratio=0.45,desc=e(false,'Local stagnation: few open positions and modest pay (-12%).')}
else
return{id='decline',tag=e(false,'In decline'),mult=0.75,ratio=0.22,desc=e(false,'Economic decline: scarce jobs (-25% pay); locals look to neighboring towns.')}
end
end
function n.monthlyRoomRent(b)local u=n.meanWeeklyWage(b)if not u then return nil end
local gO=u*52/12
return x(18,C(gO*t.cfg.rentShareOfWage))end
function n.economy()local ax,_,ec=M.Cities(),M.Countries(),M.Roads()
for O,b in ipairs(ax)do
if not b.basePop then b.basePop=b.pop end
b.pop=b.live or b.basePop
end
c.stage(7)for l,f in ipairs(_)do
f.central=(c.seed+l)%2==0;f.rate=7+ba(l,917,4);f.share=14+ba(l,918,12)f.tax,f.turnover,f.income,f.need,f.spend,f.repairs,f.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local cZ=0.0
for O,bD in ipairs(f.ids)do
c.pause(2)local b=ax[bD]b.ruin=b.empty and(c.year>=b.empty+20)or false
n.commerce(b)f.tax=f.tax+b.tax;f.turnover=f.turnover+b.turnover
b.claim=b.ghost and 0 or(b.pop*(135.0-T(40,b.class*6))+12000)cZ=cZ+b.claim
end
local a1=I(f.tax*(100.0-f.share)/100)local da,cx=0.0,0.0
for O,bD in ipairs(f.ids)do
local b=ax[bD]b.sent=f.central and b.tax or I(1.0*b.tax*f.share/100)if f.central and cZ>0 then
da=da+b.claim
local fq=da==cZ and a1 or I(a1*(da/cZ))
b.grant=fq-cx;cx=fq
else b.grant=0 end
b.income=b.tax-b.sent+b.grant
f.income=f.income+b.income
end
f.reserve=f.tax-f.income
f.roadNeed,f.roadPaid=0,0
end
for bD,i in ipairs(ec)do
local f=M.country(i[1]);local h=c.quality(bD)local g,j=M.xy(i[1]);local F,v=M.xy(i[2])
i.annual=h>=5 and 0 or(1+ex(g-F)+ex(j-v))*({3000,12000,26000,41000})[i[3]or 2]f.roadNeed=(f.roadNeed or 0)+i.annual
end
for O,i in ipairs(ec)do
local f=M.country(i[1])i.paid=I(i.annual*T(1,I((f.reserve or 0)*0.6)/x(1,f.roadNeed or 1)))f.roadPaid=(f.roadPaid or 0)+i.paid
end
for O,b in ipairs(ax)do
c.pause(3);n.resolve(b)local f=_[b.country]f.need=f.need+b.need;f.spend=f.spend+b.spend;f.repairs=f.repairs+b.repairs;f.closed=f.closed+b.closed
b.gradeCount,b.gradeSum=0,0
end
c.stage(8)for bD,i in ipairs(ec)do
local F,v=M.city(i[1]),M.city(i[2])local cd=c.roadGrade(bD)if F then F.gradeCount=F.gradeCount+1;F.gradeSum=F.gradeSum+cd end
if v and v~=F then v.gradeCount=v.gradeCount+1;v.gradeSum=v.gradeSum+cd end
end
c.world=n.counts()for O,f in ipairs(_)do f.d=n.counts()end
for O,b in ipairs(ax)do
c.pause(2)n.census(b)n.addCounts(_[b.country].d,b.d)end
for O,f in ipairs(_)do f.pop=f.d.pop;n.addCounts(c.world,f.d)end
end
function n.refresh()if c.quiet then return end
local ax,_=M.Cities(),M.Countries()
c.world=n.counts()for O,f in ipairs(_)do f.d=n.counts()end
for O,b in ipairs(ax)do
c.pause(1)n.census(b)n.addCounts(_[b.country].d,b.d)end
for O,f in ipairs(_)do f.pop=f.d.pop;n.addCounts(c.world,f.d)end
end
function n.yearEnd()
local ax=M.Cities()for O,b in ipairs(ax)do
if not b.ghost and b.d then
b.live=x(10,b.d.pop+b.d.births-b.d.deaths)b.pop=b.live
for B,f2 in ipairs(b.cells)do M.setP(f2,I(b.pop/#b.cells)+(B<=b.pop%#b.cells and 1 or 0))end
if c.year>=M.airYear()and b.futureAir then b.air=true;b.futureAir=nil end
end
end
M.upgradeRoadsYearly()n.economy()end
c.Civic=n
t.reg('civic',{economy=n.economy,year_end=n.yearEnd})
end
do
local c=t.V
local I,T,x,C,J=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local e,bk,bv=c.L,c.esc,c.unesc
local M=c.World
local y={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function fh(fp)
if not fp then return''end
local P={}for d,K in pairs(fp)do
P[#P+1]=table.concat({bk(d),bk(tostring(K.val or'')),K.obsDay or 0,K.gotDay or 0,bk(K.src or''),K.conf or 1,bk(tostring(K.oldVal or'')),K.oldDay or 0},'~')end
return table.concat(P,'\n')end
local function gd(ao)
local P={}if not ao or ao==''then return P end
for bo in ao:gmatch('[^\n]+')do
local a={}for ef in(bo..'~'):gmatch('([^~]*)~')do a[#a+1]=ef end
if a[1]and a[1]~=''then
P[bv(a[1])]={val=bv(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=bv(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and bv(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return P
end
function y.ensureCity(w)if not w or w<=0 then return nil end
if y.activeCid==w and y.facts[w]then return y.facts[w]end
if y.activeCid and y.facts[y.activeCid]and c.Store then
c.Store.writeCityNotes(y.activeCid,fh(y.facts[y.activeCid]))y.facts[y.activeCid]=nil
end
y.activeCid=w
local ao=c.Store and c.Store.readCityNotes(w)or nil
y.facts[w]=gd(ao)return y.facts[w]end
function y.record(w,dA,ei,b7,f7,cS)local cr=y.ensureCity(w)if not cr then return end
local L=cr[dA]local eF=f7 and 2 or 1
local e4=c.elapsed or 0
cS=cS or e4
if L then
if L.conf==2 and eF<2 and cS<=L.obsDay then
L.oldVal=tostring(ei);L.oldDay=cS
return
end
if tostring(L.val)~=tostring(ei)then
L.oldVal=L.val;L.oldDay=L.obsDay
end
end
cr[dA]={val=tostring(ei),obsDay=cS,gotDay=e4,
src=b7 or e(false,'in person'),conf=eF,oldVal=L and L.oldVal or nil,oldDay=L and L.oldDay or 0,}c.dirty=true
end
function y.get(w,dA)local cr=y.ensureCity(w)return cr and cr[dA]or nil
end
function y.isStale(eN,eY)if not eN then return true end
local ae=(c.elapsed or 0)-(eN.obsDay or 0)local gH=eY=='vacancy'and t.cfg.vacancyFreshDays or eY=='price'and t.cfg.priceFreshDays or 30
return ae>gH
end
function y.onArrive(w)if not w or w<=0 then return end
if not y.visited[w]then y.visited[w]=c.elapsed or 0 end
y.seenDay[w]=c.elapsed or 0
y.ensureCity(w)end
function y.level(w)local b=w and M.Cities()[w]if not b then return 0 end
if y.visited[w]or M.S(c.hero)==w or(c.year or 1932)>=1990 then return 2 end
if y.seenDay[w]or(c.year or 1932)>=1920 then return 1 end
if b.country==M.C(c.hero)or(b.pop or 0)>=18000 or(b.class or 1)>=3 then return 1 end
local _=M.Countries()if _[b.country]and _[b.country].cap==w then return 1 end
if c.hero and b.cells and b.cells[1]then
local ce,cf=M.xy(c.hero);local at,af=M.xy(b.cells[1])
if(math.abs(ce-at)+math.abs(cf-af))<=20 then return 1 end
end
return 0
end
function y.approxPop(b,aW)if not b or b.ghost then return e(false,'deserted')end
local a=b.pop or 0
if(aW or 1)>=2 or c.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..e(false,'M')end
if a>=1000 then
local d=C(a/100)/10
local H=(d==I(d))and tostring(I(d))or string.format('%.1f',d)return H..e(false,'k')end
return a..e(false,' pop.')elseif aW==1 then
if a>=1000000 then return'~'..C(a/1000000)..e(false,'M')elseif a>=90000 then return'~'..(C(a/10000)*10)..e(false,'k')
elseif a>=10000 then return'~'..(C(a/5000)*5)..e(false,'k')elseif a>=1500 then return'~'..x(2,C(a/1000))..e(false,'k')else return e(false,'<1.5k')end
end
return a>=15000 and e(false,'large')or e(false,'small')end
function y.publicSummary(w)
local b=w and M.Cities()[w]if not b then return nil end
local n=c.Civic
local aW=y.level(w)local cU=y.approxPop(b,aW)local a8=n and n.econState and n.econState(b)or{id='stable',tag=e(false,'Normal'),desc=''}local eZ=b.ghost and e(false,'Ruins')or b.class==1 and e(false,'Village')or e(false,'City')
local gw=b.ghost and e(false,'Ruins')or b.class==1 and e(false,'Village')or b.class>=3 and e(false,'Major city')or e(false,'Town')if b.ghost then
return{lvl=aW,popStr=cU,econTag=a8.tag,mapSub=eZ..' · '..cU,lines={e(false,'Once inhabited, the settlement now stands deserted.'),
e(false,'Clinics, shops and schools are closed.'),}}end
local eS=b.services and b.services[3]and b.services[3].open>0
local eV=b.services and b.services[2]and b.services[2].open>0
local eR=(b.class or 1)>=2
local gy=b.services and b.services[1]and b.services[1].open>0
local bM={}if eS then bM[#bM+1]=e(false,'Clinic')end
if eV then bM[#bM+1]=e(false,'Uni')elseif eR then bM[#bM+1]=e(false,'College')end
if b.station then bM[#bM+1]=e(false,'Rail')end
local cn=n and n.meanWeeklyWage and n.meanWeeklyWage(b)or 28
local fW=C(cn*(a8.mult or 1.0))local gI=gw..' ('..cU..e(false,' pop.). ')..(a8.desc or'')..(aW>=1 and(e(false,' Avg pay: ~$')..fW..e(false,'/wk.'))or'')local gf=eS and e(false,'Healthcare: hospital is open with doctors on duty.')
or(b.services and b.services[3])and e(false,'Healthcare: local hospital is currently closed.')or e(false,'Healthcare: no hospital here — locals travel to nearby towns.')
local gk=eV and e(false,'Education: has school, college, and a University!')or eR and e(false,'Education: school and trade college open (no University).')
or gy and e(false,'Education: local school only.')or e(false,'Education: no schools or colleges here.')local gC=(b.now or 0)>0 and(e(false,'Industry: ')..M.product(b,1)..((b.now or 0)>1 and(', '..M.product(b,2))or''))
or e(false,'Economy: small shops and local farms')local eg=b.air and e(false,' · Rail & airport')or b.station and e(false,' · Rail station')or e(false,' · Road access')
if c.Prison and c.Prison.has(w)then eg=eg..e(false,' · Prison')end
return{lvl=aW,popStr=cU,econTag=a8.tag,badge=table.concat(bM,' · '),mapSub=eZ..' · '..cU..' · '..a8.tag,lines={gI,gf,gk,gC..eg},
}end
function y.verbalThemes(b)if not b then return{}end
if b.ghost then
local gQ=e(false,'Streets stand empty, shutters nailed shut.')return{{e(false,'Cleanliness'),gQ},{e(false,'Health & care'),e(false,'No one left to treat the sick.')},
{e(false,'Comfort'),e(false,'All public utilities have stopped.')},{e(false,'Safety'),e(false,'No patrols; houses stand abandoned.')},}end
local k=b.d
local f4=k.clean>=8 and e(false,'Streets and yards are tidy; water runs steadily.')
or k.clean>=5 and e(false,'Main streets are clean, though water cuts happen in the evening.')or e(false,'Trash piles up by houses and locals complain about unsafe water.')
local g5=(b.risk or 50)>=58 and e(false,'Many people cough in queues. ')or e(false,'Passers-by look healthy. ')local gg=not b.services[3]and e(false,'There is no hospital in this settlement.')
or b.services[3].open==0 and e(false,'The local hospital is closed.')or k.care>=7 and e(false,'Locals praise the doctors; admissions are open.')or e(false,'Doctors see patients, but the queue stretches outside.')
local ez=C((k.clean+k.care+k.safe)/3)local f6=ez>=7 and e(false,'Overall living feels comfortable. ')or ez>=5 and e(false,'Daily life is modest but manageable. ')or e(false,'Life here is rough and services struggle. ')
local gX=(b.power or 0)>=65 and e(false,'Power runs without outages.')or e(false,'Evening outages are common.')local eU=b.services[4]and b.services[4].open>0
local dx
if k.safe>=8 then
dx=eU and e(false,'A patrol watches the square; evenings are calm.')
or e(false,'Evenings on the streets are quiet and calm.')elseif k.crimes>0 then
dx=(eU and e(false,'Patrols are rare; ')or e(false,'There is no police post here; '))..e(false,'at the market people warn to watch your pockets.')
else
dx=e(false,'The mood is cautious, though no thefts are reported.')end
return{{e(false,'Cleanliness'),f4},{e(false,'Health & care'),g5..gg},{e(false,'Comfort'),f6..gX},
{e(false,'Safety'),dx},}end
function y.addContact(aE,du,w,fs)for O,f in ipairs(y.contacts)do
if f.name==aE and f.cid==w then
f.trust=J((f.trust or 50)+(fs or 0),0,100)c.dirty=true
return f
end
end
local bq={id=#y.contacts+1,name=aE,role=du,cid=w,trust=J(14+(fs or 0),0,100)}
y.contacts[#y.contacts+1]=bq
c.dirty=true
return bq
end
function y.cityScale(b)if not b or b.ghost or not b.d then return{}end
local n,k,a4=c.Civic,b.d,b.services or{}local function aF(d)return a4[d]~=nil and a4[d].open>0 end
local function c_(l,i,s,f,Q)return l>=8 and i or l>=6 and s or l>=4 and f or Q end
local a8=n.econState(b)local fc=c.Items and c.Items.weeklyRoomRent and c.Items.weeklyRoomRent(b)or 8
local cn=C((n.meanWeeklyWage(b)or 25)*(a8.mult or 1))local P={}local function ac(...)local o={...}if c.Story and c.Story.whyTown then o[5]=o[5]..c.Story.whyTown(b.id or M.S(b.cells[1]),o[1])end
P[#P+1]=o
end
ac('clean',e(false,'Cleanliness'),J(k.clean,1,10),c_(k.clean,e(false,'tidy streets, clean water'),e(false,'mostly clean'),e(false,'rubbish and water cuts'),e(false,'dirty, better boil the water')),
e(false,'Water ')..C(b.water or 0)..e(false,'%, sewage ')..C(b.sewer or 0)..e(false,'%, rubbish removal ')..C(b.waste or 0)..'%.'..((b.now or 0)>=2 and e(false,' Factories smoke.')or''),k.clean<=3 and e(false,'You fall ill noticeably more often.')or e(false,'No harm to your health.'),
{{e(false,'Housing'),'housing'},{e(false,'Town Hall'),'politics'}})local dN=aF(3)and J(k.care,1,10)or T(3,J(k.care,1,10))ac('care',e(false,'Medicine'),dN,not a4[3]and e(false,'no hospital here')or not aF(3)and e(false,'the hospital is closed')
or c_(dN,e(false,'good doctors, no queues'),e(false,'open every day'),e(false,'queues from dawn'),e(false,'almost never any room')),aF(3)and(e(false,'Doctors in town: ')..(k.doctors or 0)..'.')or e(false,'People go to other towns for treatment.'),
dN<=3 and e(false,'Illness is dangerous here: keep medicine in your bag.')or e(false,'A visit costs from $6; once a week there is a free queue.'),{{e(false,'Clinic'),'clinic'},{e(false,'Buy medicine'),'shop'}})
ac('safe',e(false,'Safety'),J(k.safe,1,10),c_(k.safe,e(false,'calm evenings'),e(false,'rare thefts'),e(false,'watch your pockets'),e(false,'stay home after dark')),
(aF(4)and e(false,'Police are at work. ')or e(false,'No police. '))..e(false,'Incidents a year: ')..c.num(k.crimes or 0)..'.',k.safe>=7 and e(false,'The law is strict: offenders are almost surely caught.')or e(false,'Raids are rarer, but so is help.'),
{{e(false,'Law and court'),'law',1},{e(false,'Town Hall'),'politics'}})local cg=a8.id=='boom'and 9 or a8.id=='stable'and 7 or a8.id=='stagnant'and 4 or 2
if cn>=40 then cg=cg+1 elseif cn<22 then cg=cg-1 end
cg=J(cg,1,10)ac('work',e(false,'Work'),cg,c.lower(a8.tag)..e(false,', about $')..cn..e(false,' a week'),
a8.desc,(b.now or 0)>0 and(e(false,'Main industry: ')..M.product(b,1)..'.')or e(false,'No factories: shops, farms and workshops.'),{{e(false,'Vacancies'),'jobs',1},{e(false,'Own business'),'business',2}})
local fj=cn>0 and(fc+14)/cn or 1
local fb=J(C(11-fj*12),1,10)ac('price',e(false,'Prices'),fb,c_(fb,e(false,'cheap to live'),e(false,'bearable'),e(false,'dear for a newcomer'),e(false,'hard to afford'))..e(false,', a room $')..fc,
e(false,'A room and plain food take ')..J(C(fj*100),5,200)..e(false,'% of the usual wage.'),e(false,'A dorm bed costs a third less than a room.'),
{{e(false,'Housing'),'housing'},{e(false,'Shops'),'shop'}})local dT=aF(2)and 10 or(b.class or 1)>=2 and 6 or aF(1)and 4 or 1
ac('edu',e(false,'Education'),dT,aF(2)and e(false,'there is a university')or dT==6 and e(false,'school and college')or dT==4 and e(false,'a school only')or e(false,'nowhere to study'),
e(false,'A diploma opens jobs that pay one and a half to two times more.'),aF(2)and e(false,'You can get a degree here.')or e(false,'You will have to travel for a university.'),
{{e(false,'Study'),'edu_law',1},{e(false,'Newspaper'),'press'}})local e2=not b.roadNet or b.roadNet==M.mainNet
local dB=J(1+(e2 and 3 or 0)+(b.station and 3 or 0)+(b.air and 2 or 0)+((k.road or 5)>=7 and 1 or 0),1,10)ac('way',e(false,'Transport'),dB,(b.air and e(false,'train, coach, plane'))or(b.station and e(false,'there is a station'))or(e2 and e(false,'road and coach only'))or e(false,'hardly any roads'),
e(false,'Road quality ')..(k.road or 5)..'/10.',dB<=4 and e(false,'Leaving is harder: try lifts or your own cart.')or e(false,'Neighbouring towns are easy to reach.'),
{{e(false,'Tickets'),'transit',1},{e(false,'Hitchhike'),'transit',3}})local eE=J(C((k.clean+k.care+k.safe)/3*0.7+(b.power or 50)/100*3),1,10)ac('comf',e(false,'Comfort'),eE,c_(eE,e(false,'pleasant to live in'),e(false,'ordinary life'),e(false,'modest life'),e(false,'life is hard')),
(b.power or 0)>=65 and e(false,'Power runs without outages.')or e(false,'The lights go out in the evenings.'),e(false,'Combines cleanliness, medicine, safety and power.'),
{{e(false,'Go for a walk'),'go_walk'},{e(false,'People'),'place',3}})return P
end
function y.visitedCityIds()local P={}for w in pairs(y.visited)do P[#P+1]=w end
return P
end
function y.pack()if y.activeCid and y.facts[y.activeCid]and c.Store then
c.Store.writeCityNotes(y.activeCid,fh(y.facts[y.activeCid]))end
local ej={}for w,k in pairs(y.visited)do
ej[#ej+1]=w..':'..k..':'..(y.seenDay[w]or k)end
local dO={}for O,f in ipairs(y.contacts)do
dO[#dO+1]=table.concat({bk(f.name),bk(f.role),f.cid,f.trust},':')
end
return table.concat(ej,',')..'|'..table.concat(dO,';')end
function y.unpack(ao)y.visited,y.seenDay,y.facts,y.contacts,y.activeCid={},{},{},{},nil
if not ao or ao==''then return end
local hh,f9=ao:match('^([^|]*)|(.*)$')for d3 in(hh or''):gmatch('[^,]+')do
local w,gt,g3=d3:match('^(%d+):(%d+):(%d+)$')if w then w=tonumber(w);y.visited[w]=tonumber(gt);y.seenDay[w]=tonumber(g3)end
end
for d3 in(f9 or''):gmatch('[^;]+')do
local e3,g0,w,dB=d3:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if e3 then
y.contacts[#y.contacts+1]={id=#y.contacts+1,name=bv(e3),role=bv(g0),cid=tonumber(w),trust=tonumber(dB)}end
end
end
c.Know=y
t.reg('knowledge',y)
end
do
local c=t.V
local I,T,x,C,J=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local e,bg=c.L,c.Ltbl
local M,n,y=c.World,c.Civic,c.Know
local c3={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local c2={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local dG={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local dF={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local dI={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fU={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local N={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function N.friendTier(b8)b8=b8 or 10
if b8>=80 then return e(false,'Close friend')
elseif b8>=55 then return e(false,'Friend')elseif b8>=30 then return e(false,'Buddy')elseif b8>=12 then return e(false,'Acquaintance')else return e(false,'Stranger')end
end
function N.findTrust(w,aE)for O,f in ipairs(y.contacts)do
if f.cid==w and f.name==aE then return f.trust or 15 end
end
return 10
end
function N.bond(cw,l)local f=y.addContact(cw.name,cw.role,cw.cid,0)local bE=cw.cid..':'..cw.name
local eP=N.talkDay[bE]~=(c.elapsed or 0)local fa=f.trust or 14
if eP then
N.talkDay[bE]=c.elapsed or 0
f.trust=J(fa+(c.Story and c.Story.trustGain(c.person,l)or l),0,100)end
if fa<55 and f.trust>=55 then
c.log(e(false,'Friends'),e(false,'A new friend: ')..cw.name..'.')end
return f,eP
end
function N.townPeople(w)
local b=M.Cities()[w]if not b or b.ghost then return{}end
local A,ca=c.Hero,c.Jobs
local dQ=c.Under and c.Under.deadNpcs or{}local a_={}for bb=1,5 do
local b6,bC,bX,fv=w*61+bb*17,nil,nil,nil
for O=0,4 do
bX=(b6%2==0)local cL=bX and bg(c2,dF,(b6%#c2)+1)
or bg(c3,dG,(b6%#c3)+1)local fm=n.mayor({originId=w*13+bb*7}):match('%S+$')or''bC=cL..' '..fm
if bX then
local e5;for O,f in ipairs(y.contacts)do if f.name==bC then e5=true end end
if not e5 and not dQ[bC]then bC=cL..' '..c.Family.surname(fm,true)end
end
if not dQ[bC]then break end
if c.Owner and c.Owner.gone(bC)>0 then fv=true;break end
b6=b6+1009
end
if not fv and not dQ[bC]then
local ae=20+(b6*3)%42
local cy,cA,bj
if bb<=2 and ca and ca.current and ca.current.cid==w then
bj=ca.current.craftId or 3
cy=e(false,'Coworker')cA=(bb==1 and e(false,'Colleague · ')or e(false,'Senior · '))..A.craftName(bj)elseif bb==1 then
bj=1
cy=e(false,'Workshop')cA=A.craftName(bj)
elseif bb==2 then
bj=(b.now>0 and ca and ca.craftForCityPlant and ca.craftForCityPlant(b))or 4
cy=e(false,'Factory gate')cA=A.craftName(bj)elseif bb==3 or bb==4 then
bj=bb==3 and 9 or((w+bb)%8+1)cy=e(false,'At cafe')
cA=bb==3 and e(false,'Cafe host')or(e(false,'Local · ')..A.craftName(bj))else
bj=12
cy=e(false,'Neighbor')cA=(b.services and b.services[3]and b.services[3].open>0)and e(false,'Clinic medic')or e(false,'Old-timer')
end
local hc=bg(dI,fU,(b6%#dI)+1)local b8=N.findTrust(w,bC)a_[#a_+1]={slot=bb,cid=w,name=bC,age=ae,place=cy,role=cA,craftId=bj,trait=hc,tr=(b6%#dI)+1,trust=b8,fem=bX,
}end
end
return a_
end
function N.tryTriggerFriendRequest(cQ,de)if N.pendingReq then return true end
if c.jailed and c.jailed()then return false end
local dm=c.elapsed or 0
if not de and(dm-(N.lastReqDay or-40))<28 then return false end
local eH=M.S(c.hero)local cK={}for bZ,f in ipairs(y.contacts)do
local gG=N.friendReqDay[f.name]or-99
if(f.trust or 0)>=32 and f.cid==eH and(de or(dm-gG)>=56)then
cK[#cK+1]={idx=bZ,c=f}end
end
if#cK==0 then return false end
if not de and c.rollHero(100)>22 then return false end
local e8=cK[c.rollHero(#cK)]local f=e8.c
local a=c.person
local cP=c.Politics and c.Politics.mayorCid==eH
local eT=c.Jobs and c.Jobs.current~=nil
local a1={1,2,3,4}if eT then a1[#a1+1]=5 end
if cP or(a and a.hasRec)then a1[#a1+1]=6 end
local az=a1[c.rollHero(#a1)]if az==N.lastReqTpl and#a1>1 then
az=a1[1]==az and a1[2]or a1[1]end
N.lastReqTpl=az
N.lastReqDay=dm
N.friendReqDay[f.name]=dm
local gc=(eT and x(6,C(c.Jobs.current.weeklyPay/5)))or 10
local W=az==1 and(24+c.rollHero(5)*6)or az==2 and 30
or az==3 and 10
or az==4 and 8
or az==5 and gc
or 16
N.pendingReq={idx=e8.idx,name=f.name,role=f.role,cid=f.cid,
tpl=az,amt=W,}if not de and c.Habit and c.Habit.settleFriend()then return false end
if cQ then
cQ.stopReason=e(false,'Friend ('..f.name..') asks for help!')end
c.screen='friend_req'return true
end
local en={{false,'money for a doctor'},{false,'a deposit for a room'},{false,'repairs'},{false,'moving house'},{false,'covering a shift'}}N.ASKS=en
local function eK(cl)
local av=N.pendingReq;local a=c.person
if not av or not a then c.screen='place';return end
local f=y.contacts[av.idx]local dP=f and f.trust or 40
local az=av.tpl or 1
local W=av.amt or 24
local d1=x(4,C(W*0.4))if not cl then c.header(e(false,'A friend asks'),av.name..' · '..N.friendTier(dP)..' '..dP..'/100')end
local bB,b9,b0,bU,bT,b2,b1
if az==1 then
bB=e(false,'"Family medical emergency — I urgently need $'..W..' for two weeks. Times are tight, can you lend it?"')
bU=a.cash>=W
bT=a.cash>=d1
b9=e(false,'Lend $'..W..' (+14 trust, delay risk)')b0=e(false,'Give $'..d1..' gift (+4 trust)')b2=function()
a.cash=a.cash-W
local gZ=(dP>=72)or(c.rollHero(100)<=75)N.owedReturns[#N.owedReturns+1]={name=av.name,amt=gZ and W or C(W*0.5),fullAmt=W,dueDay=(c.elapsed or 0)+14}if f then f.trust=J(f.trust+14,0,100)end
c.log(e(false,'Friends'),e(false,'Lent $'..W..' to '..av.name))
end
b1=function()a.cash=a.cash-d1
if f then f.trust=J(f.trust+4,0,100)end
end
elseif az==2 then
bB=e(false,'"Landlord threatens eviction — need a $'..W..' guarantee deposit for two weeks!"')
bU=a.cash>=W
bT=a.cash>=10
b9=e(false,'Post $'..W..' deposit (+10 stress, +15 trust)')b0=e(false,'Chip in -$10 only (-2 trust)')b2=function()
a.cash=a.cash-W;a.stress=J((a.stress or 0)+10,0,100)local cb=(c.rollHero(100)<=80)and W or C(W*0.6)N.owedReturns[#N.owedReturns+1]={name=av.name,amt=cb,fullAmt=W,dueDay=(c.elapsed or 0)+14}if f then f.trust=J(f.trust+15,0,100)end
c.log(e(false,'Friends'),e(false,'Backed '..av.name..' with $'..W))end
b1=function()a.cash=a.cash-10;if f then f.trust=x(0,f.trust-2)end
end
elseif az==3 then
bB=e(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..W..' in hardware — exhausting work..."')bU=a.cash>=W and a.energy>=30 and a.health>25
bT=a.cash>=(W+8)b9=e(false,'Haul yourself (-$'..W..', -34 en, +18 stress)')
b0=e(false,'Pay movers (-$'..(W+8)..', save health)')b2=function()a.cash=a.cash-W;a.energy=x(0,a.energy-34)a.stress=J((a.stress or 0)+18,0,100);a.health=x(1,a.health-4)if f then f.trust=J(f.trust+14,0,100)end
c.log(e(false,'Friends'),e(false,'Heavy repair for '..av.name))end
b1=function()a.cash=a.cash-(W+8);if f then f.trust=J(f.trust+8,0,100)end
end
elseif az==4 then
bB=e(false,
'"Moving elderly parents across town — need $'..W..' for transport and heavy lifting on stairs."')bU=a.cash>=W and a.energy>=26
bT=a.energy>=18
b9=e(false,'Pay & lift (-$'..W..', -28 en, +14 stress)')
b0=e(false,'Help 1h (-16 en, +6 stress, -3 trust)')b2=function()a.cash=a.cash-W;a.energy=x(0,a.energy-28);a.stress=J((a.stress or 0)+14,0,100)if c.EduLaw and c.EduLaw.course then c.EduLaw.course.missed=(c.EduLaw.course.missed or 0)+1 end
if f then f.trust=J(f.trust+12,0,100)end
c.log(e(false,'Friends'),e(false,'Helped '..av.name..' move house.'))end
b1=function()a.energy=x(0,a.energy-16);a.stress=J((a.stress or 0)+6,0,100)
if f then f.trust=x(0,f.trust-3)end
end
elseif az==5 then
bB=e(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..W..')?"')
bU=(a.cash>=W or(c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1))and a.energy>=24
bT=true
b9=e(false,'Cover shift (-$'..W..', +15 stress, +15 trust)')b0=e(false,'Plead with foreman (+8 stress, -4 trust)')
b2=function()if c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1 then
c.Jobs.current.shiftsDone=c.Jobs.current.shiftsDone-1
else
a.cash=x(0,a.cash-W)end
a.energy=x(0,a.energy-24);a.stress=J((a.stress or 0)+15,0,100)if f then f.trust=J(f.trust+15,0,100)end
c.log(e(false,'Friends'),e(false,'Covered shift for '..av.name))end
b1=function()a.stress=J((a.stress or 0)+8,0,100);if f then f.trust=x(0,f.trust-4)end
end
else
local cP=c.Politics and c.Politics.mayorCid==av.cid
bB=cP
and e(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or e(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')bU=true
bT=a.cash>=14
b9=cP and e(false,'Waive fine (-8% approval, +14 trust)')
or e(false,'Spend recommendation (+12 stress, +14 trust)')b0=e(false,'Give $14 toward the fine honestly (+5 trust)')b2=function()if cP and c.Politics and c.Politics.changeApproval then
c.Politics.changeApproval(av.cid,-8)else
a.hasRec=false;a.stress=J((a.stress or 0)+12,0,100)end
if f then f.trust=J(f.trust+14,0,100)end
c.log(e(false,'Friends'),e(false,'Risked reputation for '..av.name))
end
b1=function()a.cash=a.cash-14;if f then f.trust=J(f.trust+5,0,100)end
end
end
local dd=(az==6)and 20 or 18
if cl then
if cl~=3 and not(cl==1 and bU and a.cash>=W*4 or cl==2 and bT and a.cash>=W*2)then return false end
if cl==1 then b2()elseif cl==2 then b1()elseif f then f.trust=x(0,f.trust-dd)end
N.pendingReq=nil;return true
end
if c.Talk then bB=c.Talk.request(av,bB)end
c.card(8,68,116,124);c.Face.who(13,74,1.06,{name=av.name,cid=av.cid,role=av.role},2)local j=x(250,c.wrapAt(bB,136,76,332,27)+20)local function dW()N.pendingReq=nil
if c.Week and c.Week.lastReport and not c.Week.lastReport.seen then
c.screen='week_report'else
c.screen='place'end
end
local function dR(p,gE)if c.Habit and en[az]then c.Habit.friend(az,p,gE)end end
c.btn(8,j,464,70,b9,function()if not bU then
c.err=e(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
t.tx(function()b2();dR(1,b9);dW()end)end)c.btn(8,j+80,464,70,b0,function()if not bT then
c.err=e(false,'Cannot afford partial help either — must refuse.')
return
end
t.tx(function()b1();dR(2,b0);dW()end)end)c.btn(8,j+160,464,70,e(false,'Refuse (-'..dd..' trust)'),function()t.tx(function()if f then f.trust=x(0,f.trust-dd)end
c.log(e(false,'Friends'),e(false,'Refused '..av.name..' (-'..dd..' trust).'))
dR(3,e(false,'Refuse'));dW()end)end)end
function N.settle(p)return eK(p)end
c.Social=N
t.reg('social',{townPeople=N.townPeople,tryTriggerFriendRequest=N.tryTriggerFriendRequest,day_step=function(a,cQ)
for p=#N.owedReturns,1,-1 do
local bp=N.owedReturns[p]if(c.elapsed or 0)>=bp.dueDay then
a.cash=a.cash+bp.amt
if bp.fullAmt and bp.amt<bp.fullAmt then
c.log(e(false,'Friends'),e(false,bp.name..' could only repay $'..bp.amt..' of $'..bp.fullAmt..'.'))
else
c.log(e(false,'Friends'),e(false,bp.name..' repaid $'..bp.amt..'!'))end
table.remove(N.owedReturns,p)end
end
end,week_end=function(a,cQ)local cv=c.elapsed or 0
for O,f in ipairs(y.contacts)do
local gF=N.talkDay[f.cid..':'..f.name]or-99
if(f.trust or 0)>15 and cv-gF>14 then f.trust=f.trust-1 end
end
for d,k in pairs(N.talkDay)do if cv-k>60 then N.talkDay[d]=nil end end
N.tryTriggerFriendRequest(cQ)end,extra=function()return{ow=N.owedReturns,pr=N.pendingReq,ld=N.lastReqDay,lt=N.lastReqTpl,fd=N.friendReqDay,hd=N.helpedDay,td=N.talkDay}
end,setExtra=function(g)N.owedReturns,N.pendingReq=g.ow or{},g.pr
N.lastReqDay,N.lastReqTpl=g.ld or-40,g.lt or 0
N.friendReqDay,N.helpedDay,N.talkDay=g.fd or{},g.hd or{},g.td or{}N.selectedNpc,N.lastLine=nil,nil
end,screens={friend_req=eK},})
end
do
local c=t.V
local I,T,x,C,J=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local e,bg,bk,bv=c.L,c.Ltbl,c.esc,c.unesc
local M=c.World
local c3={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local dG={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local c2={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local dF={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local fF={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fE={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local fT={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fS={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local fD={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fC={'Healthy','Mild illness','Severe illness','Critical condition'}
local A={}function A.statNames()return c.ru and fT or fS end
function A.illName(gL)return bg(fD,fC,(gL or 0)+1)end
function A.rollName(a)local cL=a.sex==1 and(c.ru and c3 or dG)or(c.ru and c2 or dF)local e0=c.ru and fF or fE
local d=c.rollHero(#e0)a.name=cL[c.rollHero(#cL)]..' '..e0[d]..(c.ru and a.sex==2 and(d==3 or d==4 or d>=7)and'а'or'')end
function A.reroll()c.hr=1+((c.hr or 19)+I(c.now())%99991+c.seq*17+c.start*103)%100001
local a={sex=c.rollHero(2),age=17+T(c.rollHero(40),c.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}A.rollName(a)for O=1,15 do
local d=c.rollHero(6)while a.stats[d]>=9 do d=d%6+1 end
a.stats[d]=a.stats[d]+1
end
a.look=c.Face and c.Face.random(a.sex)or nil
c.candidate=a
return a
end
function A.freePoints(a)local H=a.stats
return 33-(H[1]+H[2]+H[3]+H[4]+H[5]+H[6])end
function A.birthYear(a)return c.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function A.age(a)if not a then return 22 end
local aZ=a.birthY or A.birthYear(a)local eI=c.current()return c.year-aZ-((eI<(a.m or 7)or(eI==(a.m or 7)and c.day<(a.day or 1)))and 1 or 0)
end
function A.spawn(f1)local ax=M.Cities()local bF={}for bD,b in ipairs(ax)do
if not b.ghost and b.pop>0 and(not b.roadNet or b.roadNet==M.mainNet)then bF[#bF+1]=bD end
end
local a=f1 or c.person or A.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or c.rollHero(12)
a.day=a.day or c.rollHero(28)a.birthY=A.birthYear(a)local bY=bF[c.rollHero(#bF)]for O=1,12 do
local ft=bF[c.rollHero(#bF)]if(ax[ft].founded or 1500)<=a.birthY then bY=ft;break end
end
a.home=bY
local bL=c.rollHero(3)==1 and bF[c.rollHero(#bF)]or bY
local cq=t.mods.story
if cq and cq.pickTown then
local dC,gR=cq.pickTown(bF)if dC then bL=dC;if gR then bY=dC;a.home=dC end end
end
a.startCid=bL
a.start=ax[bL].cells[1]c.hero,c.sel,c.center=a.start,a.start,a.start
local cO=ax[bY]local eO=c.rollHero(100)a.familyTier=eO<=20 and 3 or eO<=68 and 2 or 1
local gz=cO.services and cO.services[1]and cO.services[1].open>0
a.edu=1
if gz and(a.familyTier>=2 or c.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cO.services[2]and cO.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and c.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+c.rollHero(60))or a.familyTier==2 and(28+c.rollHero(30))or(8+c.rollHero(14))
a.chronic=c.rollHero(4)==1 and 1 or 0
a.housing=bL==bY and'relatives'or'none'a.homeCid=bL==bY and bY or 0
a.health=92
a.energy=90
a.satiety=85
a.mood=72
a.stress=10
a.happy=72
a.illness=0
a.sleepDebt=0
a.rations=2
a.meds=a.chronic>0 and 1 or 0
a.bagType=1
a.skills={work=a.edu>=3 and 20 or 5,nav=5,drive=0,count=a.stats[4]*4}a.crafts=a.crafts or{}a.travel=0
a.alive=true
a.weeksExp,a.hasRec,a.rentDebt,a.traits=0,false,0,{}c.person=a
c.logbook={}if c.log then
c.log('',e(false,
a.name..' begins adult life in '..M.title(ax[bL])..'.'))end
if c.Know then c.Know.onArrive(bL)end
if c.Store then c.Store.swapActiveTown(bL)end
if cq and cq.begin then cq.begin(a,bL)end
if c.Family then c.Family.begin(a)end
return a
end
local fx={[0]=0,8,18,40,65}local fy={[0]=0.0,0.4,0.8,1.6,2.6}function A.maxVolume(a)local O,cJ=0,0
if t.mods.transit and t.mods.transit.cargoBonus then O,cJ=t.mods.transit.cargoBonus()end
return t.cfg.baseBagLiters+(fx[a.bagType or 0]or 0)+(cJ or 0)
end
function A.trait(a,aE)return a and a.traits and a.traits[aE]end
function A.maxWeight(a)local dM=(A.trait(a,'lame')and-4 or 0)+(c.Odds and c.Odds.has('pack')and 10 or 0)if t.mods.transit and t.mods.transit.cargoBonus then dM=dM+(t.mods.transit.cargoBonus()or 0)end
return t.cfg.baseCarryKg+t.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(dM or 0)end
function A.curWeight(a)local aD=fy[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if t.mods.items_housing and t.mods.items_housing.bagWeight then
aD=aD+t.mods.items_housing.bagWeight()end
return C(aD*10)/10
end
function A.curVolume(a)local aD=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if t.mods.items_housing and t.mods.items_housing.bagVolume then
aD=aD+t.mods.items_housing.bagVolume()
end
return C(aD*10)/10
end
function A.stepEnergy(a,gA)local gn=a.stats and a.stats[2]or 5
local gJ=J(A.curWeight(a)/x(1,A.maxWeight(a)),0,1.5)local bH=(1.25-0.05*gn)*(1+0.4*gJ)if A.trait(a,'lame')then bH=bH*(t.mods.items_housing and c.Items.hasItem(15)and 1.2 or 1.5)end
if c.Maim then bH=bH*c.Maim.step(a)end
local dJ=math.ceil(gA*bH)if(a.illness or 0)==1 then return math.ceil(dJ*1.25)elseif(a.illness or 0)>=2 then return dJ*2 end
return dJ
end
function A.healthCap(a)local ae=A.age(a)local bh=100-x(0,ae-50)-x(0,ae-70)
if A.trait(a,'lungs')then bh=bh-10 end
return J(bh,25,100)end
function A.heal(a,l)if a.health<A.healthCap(a)then a.health=T(A.healthCap(a),a.health+l)end
end
function A.illnessRisk(a,bs)local o,em=2,{}local function ac(l,g2,gm)o=o+l;em[#em+1]=e(g2,gm)end
local b=M.city(c.hero)local B=c.current()if B==12 or B<=2 then
if c.Items and c.Items.hasItem(17)then o=o+0 else ac(2,'зима без тёплой одежды','winter without a coat')end
end
if b and b.d and b.d.clean<=3 then ac(3,'грязный город','dirty town')end
if a.satiety<30 then ac(6,'недоедание','hunger')end
if a.energy<20 then ac(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then ac(3,'нервы','stress')end
if A.age(a)>55 then ac(2,'возраст','age')end
if A.trait(a,'lungs')then ac(4,'слабые лёгкие','weak lungs')end
if bs=='open'then ac(c.heat(c.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if c.Events and c.Events.illnessRisk then
local Q=c.Events.illnessRisk(M.S(c.hero))if Q>0 then ac(Q,'эпидемия','epidemic')end
end
if c.Odds and c.Odds.has('hard')then o=C(o/2)end
return o,em
end
function A.sleepNight(a,bs,hq)local bq=bs=='home'and t.cfg.sleepHome
or bs=='dorm'and t.cfg.sleepDorm
or(bs=='tent'or bs=='ride')and t.cfg.sleepTent
or t.cfg.sleepOpen
if c.Odds then bq=bq+(c.Odds.has('wind')and 8 or 0);if c.Odds.has('nine')and a.illness==0 then A.heal(a,1)end end
local cB=bs~='open'
if c.heat(c.hero)<=0 and not cB then
bq=I(bq*0.5);a.health=x(0,a.health-6)end
if a.satiety<25 then bq=I(bq*0.65);a.health=x(0,a.health-3)end
a.energy=J(a.energy+bq,0,100)a.stress=x(0,C((a.stress or 0)*(bs=='home'and 0.86 or cB and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=x(0,a.health-5)end
if a.illness==0 then
if cB and a.satiety>=35 then A.heal(a,1)end
if c.rollHero(1000)<=A.illnessRisk(a,bs)then
a.illness=1
c.log(e(false,'Health'),e(false,'You caught a chill and feel weak.'))
end
elseif a.illness==1 then
local ga=bs=='home'and 40 or cB and 25 or 5
local o=c.rollHero(100)if o<=ga then a.illness=0
elseif o>(cB and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif cB and a.satiety>=35 and c.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=x(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=J(C((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local B=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=J(B>60 and B-x(1,I((B-60)*0.1))or B<50 and B+1 or B,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function A.birthday(a)a.age=A.age(a)if a.stats and c.Odds then c.Odds.birthday(a)end
a.health=T(a.health,A.healthCap(a))
end
function A.migrateFrom11(go,hp)local d8,gU,f_=(go or''):match('^|([^|]+)|([%d,]+)|(.*)$')local i={}for v in(gU or''):gmatch('%d+')do i[#i+1]=tonumber(v)end
local a=A.reroll()if d8 and#i==10 then
a.name,a.sex,a.age=d8,i[1],i[2]
a.stats={5,J(i[3],1,10),5,5,5,J(i[4],1,10)}a.m,a.day,a.home,a.start,a.travel=i[6],i[7],i[8],i[9],i[10]a.skills={work=10,nav=i[4]*8,drive=i[5]*8,count=20}end
c.person=A.spawn(a)if d8 and#i==10 then c.hero=i[9];c.sel=i[9];c.center=i[9]end
c.logbook={}for k in(f_ or''):gmatch('[^;]+')do c.logbook[#c.logbook+1]=k end
end
function A.bioLines(a)local ax,_=M.Cities(),M.Countries()local d2=ax[a.home or 1]or ax[1]local bu=ax[a.startCid or 1]or d2
local gl=({e(false,'Basic literacy (left school early)'),
e(false,'Secondary school certificate'),e(false,'Trade school graduate'),e(false,'University degree'),})[a.edu or 1]local gr=({e(false,'The family was poor; day labor began early.'),
e(false,'A modest working family without debts or luxuries.'),e(false,'A well-off family able to fund a solid start.'),})[a.familyTier or 2]local gP=a.startCid~=a.home
and e(false,'Moved before starting out to ')..M.title(bu)..'.'or a.outcast and e(false,'The family lives here too, but the door is shut.')or a.noKin and e(false,'No family is left here.')
or e(false,'The family lives here too.')local f3=(a.chronic or 0)>0
and e(false,'Trait: dust in barns and workshops triggers coughing fits.')or e(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,M.title(d2),M.title(_[d2.country])),gr,e(false,'Education: ')..gl,gP,f3,}end
local c0={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fA={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function A.craftName(w)return(c.ru and c0 or fA)[w or 3]or c0[3]end
function A.brainy(f)return f~=nil and(f>=11 and f<=16 or f==22)end
function A.craftCount()return#c0 end
function A.craftLevel(a,w)return(a and a.crafts and a.crafts[w])or 0 end
function A.craftWageBonusPct(a,w)local aW=A.craftLevel(a,w)local bH=A.brainy(w)and 0.40 or 0.25
return I(aW*bH)
end
function A.craftRankTitle(aW)if aW>=90 then return e(false,'Grandmaster')elseif aW>=70 then return e(false,'Senior Master')elseif aW>=45 then return e(false,'Master')elseif aW>=20 then return e(false,'Journeyman')else return e(false,'Apprentice')end
end
function A.gainCraft(a,w,b3)if not a or not w or w<1 or w>#c0 then return 0 end
a.crafts=a.crafts or{}local L=a.crafts[w]or 0
b3=b3 or 1;if b3>0 and c.Odds and c.Odds.has('learn')then b3=b3+I(b3/2)+(b3%2==1 and(c.elapsed or 0)%2 or 0)end
local d9=J(L+b3,0,100)
a.crafts[w]=d9
a.skills.work=x(a.skills.work or 5,d9)return d9
end
function A.pack()local a=c.person
if not a then return''end
local H=a.stats or{5,5,5,5,5,5}for O,d in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[d]=C(a[d]or 0)end
local c9={}for d,v in pairs(a.crafts or{})do if v>0 then c9[#c9+1]=d..':'..v end end
table.sort(c9)return table.concat({bk(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,H[1],H[2],H[3],H[4],H[5],H[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,bk(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,bk(table.concat(c9,';'))},',')
end
function A.unpack(ao)if not ao or ao==''then A.spawn();return end
local b={}for ef in(ao..','):gmatch('([^,]*),')do b[#b+1]=ef end
if#b<30 then A.spawn();return end
local eG={}if b[34]and b[34]~=''then
for gV in bv(b[34]):gmatch('[^;]+')do
local d,v=gV:match('^(%d+):(%d+)$')if d then eG[tonumber(d)]=tonumber(v)end
end
end
c.person={name=bv(b[1]),sex=tonumber(b[2])or 1,age=tonumber(b[3])or 22,m=tonumber(b[4])or 7,day=tonumber(b[5])or 1,birthY=tonumber(b[6])or 1910,stats={tonumber(b[7]),tonumber(b[8]),tonumber(b[9]),tonumber(b[10]),tonumber(b[11]),tonumber(b[12])},
home=tonumber(b[13])or 1,startCid=tonumber(b[14])or 1,start=tonumber(b[15])or 1,familyTier=tonumber(b[16])or 2,edu=tonumber(b[17])or 1,cash=tonumber(b[18])or 0,chronic=tonumber(b[19])or 0,housing=bv(b[20]),homeCid=tonumber(b[21])or 0,health=tonumber(b[22])or 90,energy=tonumber(b[23])or 90,satiety=tonumber(b[24])or 80,
mood=tonumber(b[25])or 70,stress=tonumber(b[26])or 0,happy=tonumber(b[27])or 70,illness=tonumber(b[28])or 0,rations=tonumber(b[29])or 0,meds=tonumber(b[30])or 0,bagType=tonumber(b[31])or 1,tent=tonumber(b[32])==1,alive=tonumber(b[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=eG,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local eo={}for d in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do eo[d]=true end
function A.extra()local P={}for d,v in pairs(c.person or{})do if not eo[d]and type(d)=='string'then P[d]=v end end
return P
end
function A.setExtra(b)if not c.person then return end
for d,v in pairs(b)do c.person[d]=v end
c.person.traits=c.person.traits or{}
end
c.Hero=A
t.reg('hero_health',A)
end
do
local c=t.V
local I,T,x,C,J=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local e,ba=c.L,c.roll
local A=c.Hero
local V={}c.Face=V
V.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local aC,a_=1,nil
local aJ=true
local bJ,bA=math.sin,math.cos
local function z(a,aF)
local l,P=#a/2,{}local function by(p)if aF then p=x(1,T(l,p))else p=(p-1)%l+1 end;return a[p*2-1],a[p*2]end
local d=l>18 and 2 or l>12 and 3 or 4
for p=1,aF and l-1 or l do
local aR,aS=by(p-1);local a6,aZ=by(p);local at,af=by(p+1);local aM,aV=by(p+2)for h=0,d-1 do
local b=h/d;local fn,fo=b*b,b*b*b
P[#P+1]=0.5*(2*a6+(at-aR)*b+(2*aR-5*a6+4*at-aM)*fn+(3*a6-aR-3*at+aM)*fo)P[#P+1]=0.5*(2*aZ+(af-aS)*b+(2*aS-5*aZ+4*af-aV)*fn+(3*aZ-aS-3*af+aV)*fo)end
end
if aF then P[#P+1],P[#P+2]=a[l*2-1],a[l*2]else P[#P+1],P[#P+2]=P[1],P[2]end
return P
end
local function cW(b)if#b>=4 then a_[#a_+1]=b end end
local function X(h,ag)for d=0,ag or 1 do
local b={}for p=1,T(#h,120),2 do b[p]=C(h[p]*aC)+(d==1 and 1 or d==3 and-1 or 0);b[p+1]=C(h[p+1]*aC)+(d==2 and 1 or 0)end
cW(b)end
end
local function ar(aN,ag)for O,a in ipairs(aN)do X(a,ag)end end
local function b5(h,cM,db,bN)local c7,dw=bA(bN or 0),bJ(bN or 0)local a,ak,ad={},1e9,-1e9
for p=1,#h,2 do local g,j=h[p]*aC,h[p+1]*aC;a[p],a[p+1]=g*c7+j*dw,j*c7-g*dw;ak,ad=T(ak,a[p+1]),x(ad,a[p+1])end
local aF={}local function P(f)if#f.p>(aJ and 2 or 4)or#f.p==4 and math.abs(f.p[3]-f.p[1])>2 then cW(f.p)end end
local function ac(f,g,j)if bN then g,j=C(g*c7-j*dw),C(g*dw+j*c7)end;f.p[#f.p+1]=g;f.p[#f.p+1]=j end
for j=I(ak),I(ad),cM do
local v,a5=j+0.5,{}for p=1,#a-3,2 do local s,k=a[p+1],a[p+3];if(s<=v)~=(k<=v)then a5[#a5+1]=a[p]+(v-s)/(k-s)*(a[p+2]-a[p])end end
table.sort(a5)local cX={}for p=1,#a5-1,2 do
local i,s=C(a5[p]),C(a5[p+1])-1
if db then
local G={}for O,f in ipairs(db)do for Q=1,#f-3,2 do local B,l=f[Q+1]*aC,f[Q+3]*aC;if(B<=v)~=(l<=v)then G[#G+1]=C((f[Q]+(v/aC-f[Q+1])/(f[Q+3]-f[Q+1])*(f[Q+2]-f[Q]))*aC)end end end
table.sort(G)for O,g in ipairs(G)do if g>i and g<s then cX[#cX+1]={i,g-1};i=g+1 end end
end
if s>=i then cX[#cX+1]={i,s}end
end
local cv={}for O,H in ipairs(cX)do
local f
for d,Z in ipairs(aF)do if Z.a<=H[2]and Z.b>=H[1]then f=table.remove(aF,d);break end end
if f and#f.p>108 then local l=#f.p;local b={p={f.p[l-1],f.p[l]},a=f.a,b=f.b,x=f.x};P(f);f=b end
if not f then f={p={},x=H[1]};ac(f,H[1],j)else
local b=J(f.x,x(f.a,H[1]),T(f.b,H[2]))if cM==1 then if b~=f.x then ac(f,b,j-1)end;ac(f,b,j);f.x=b end
end
local Q,K=H[1],H[2];if(f.x-Q)>(K-f.x)then Q,K=K,Q end
if cM>1 or Q~=f.x then ac(f,Q,j)end;ac(f,K,j)f.a,f.b,f.x=H[1],H[2],K;cv[#cv+1]=f
end
for O,Z in ipairs(aF)do P(Z)end
aF=cv
end
for O,Z in ipairs(aF)do P(Z)end
end
local function ah(h,db)b5(h,1,db)end
local function bm(h,bN,cM)if aJ then b5(h,cM or 3,nil,bN or 0.8)end end
local function aY(h,an)local ak,ad=1e9,-1e9
for p=2,#h,2 do ak,ad=T(ak,h[p]),x(ad,h[p])end
ak=x(ak,an or ak)for j=I(ak*aC),I(ad*aC),3 do
local v,a5=(j+1.5)/aC,{}for p=1,#h-3,2 do local i,s,f,k=h[p],h[p+1],h[p+2],h[p+3];if(s<=v)~=(k<=v)then a5[#a5+1]=i+(v-s)/(k-s)*(f-i)end end
table.sort(a5)for p=1,#a5-1,2 do local i,s=C(a5[p]*aC),C(a5[p+1]*aC);if s>i then a_[#a_+1]={i,j,s-i,w=3}end end
end
end
local function am(g,j,u,G)a_[#a_+1]={C(g*aC),C(j*aC),x(1,C(u*aC)),w=x(1,C(G*aC))}end
local function gN(G)local P,l={},#G;for p=1,l,2 do P[#P+1]=50+G[p];P[#P+1]=G[p+1]end;for p=l-1,1,-2 do if G[p]>0 then P[#P+1]=50-G[p];P[#P+1]=G[p+1]end end;return P end
local function bl(a)local Z={};for p=1,#a,2 do Z[p],Z[p+1]=100-a[p],a[p+1]end;return Z end
local function a7(g,j,o,l,dv)local a={};l=l or 12;for d=0,l do local i=d/l*6.2832;a[#a+1]=g+bA(i)*o;a[#a+1]=j+bJ(i)*(dv or o)end;return a end
local function bW(g,j,o)ah(a7(g,j,o,8))end
local fP={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local c5={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local et={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},c5,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,c5,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,c5,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,c5,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function V.parse(H)local b={}for l in tostring(H or''):gmatch('%d+')do b[#b+1]=tonumber(l)end
for d,a in ipairs(V.PARTS)do b[d]=x(1,T(a[2],b[d]or 1))end
return b
end
local eq={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local dH={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function V.random(g4,H,bi)local function o(d,l)return H and ba(H,990+d,l)or c.rollHero(l)end
local K=g4==2
local function a0(d,b)return b[o(d,#b)]end
local aq=K and a0(1,{6,7,8,9,10,14,15,16,7,14})or a0(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local f5=eq[bi]and o(13,4)>1 and eq[bi]or K and a0(10,{1,4,3,6,4})or a0(10,{1,2,3,5,6,2})local g9=dH[bi]and o(14,5)<=(bi==24 and 4 or 2)and not(K and dH[bi]==4)and dH[bi]or o(11,3)==1 and(K and a0(12,{2,9,6,3,9})or a0(12,{2,3,4,5,2,12}))or 1
return table.concat({K and a0(2,{1,2,4,5,7,8})or o(2,8),aq,o(3,3),K and a0(4,{1,2,4,4,6,5})or a0(4,{1,2,3,5,6,1}),K and a0(5,{2,5,1,4,2})or o(5,6),K and a0(6,{1,2,5,1,4})or o(6,6),K and a0(7,{1,2,3,3,4,6})or a0(7,{1,2,4,5,1,6}),K and 1 or o(8,2)==1 and 1 or o(9,9),f5,g9,o(15,7),o(16,2)==1 and 1 or o(17,6)},'.')
end
local function dh(H)local l=7;for p=1,#(H or'')do l=(l*31+H:byte(p))%99991 end;return l end
function V.of(a)if not a.look then a.look=V.random(a.sex,dh(a.name))end
local b=a.traits
if b and(b.eye or b.blind)then local h=V.parse(a.look);h[10]=b.blind and 13 or 8;return table.concat(h,'.')end
return a.look
end
local es={}for l in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do es[l]=true end
function V.full(aE,w)
if aE:find(' ')then return aE end
local c1=c.Family
if c1 and c1.p and c1.p.n:match('^%S+')==aE then return c1.p.n end
if c.Social and w then for O,h in ipairs(c.Social.townPeople(w))do if h.name:match('^%S+')==aE then return h.name,h end end end
for O,f in ipairs(c.Know.contacts)do if f.name:match('^%S+')==aE then return f.name,f end end
return aE
end
function V.who(g,j,ck,Z,bG)local aE,h=V.full(Z.name,Z.cid)local bX,bi,ae=Z.fem,Z.craftId or h and h.craftId,Z.age or h and h.age
if bX==nil then bX=es[aE:match('^%S+')or'']or false end
local du=Z.role or h and h.role
if not bi and du then for d=1,c.Hero.craftCount()do if du:find(c.Hero.craftName(d),1,true)then bi=d;break end end end
local G=dh(aE)V.draw(g,j,ck,Z.look or V.random(bX and 2 or 1,G,bi),ae or 24+G%38,bG)end
function V.kid(d)if not d.look then
local G,i=dh(d.n)+(d.b or 0),V.parse(V.of(c.person))local h=c.Family and c.Family.p
local s=h and V.parse(V.random(h.f and 2 or 1,dh(h.n)))or V.parse(V.random(d.f and 2 or 1,G+5))
local f=V.parse(V.random(d.f and 2 or 1,G))for O,ab in ipairs({1,3,4,5,6,7,11})do f[ab]=ba(G,60+ab,2)==1 and i[ab]or s[ab]end
f[8],f[10]=1,1
d.look=table.concat(f,'.')end
return d.look
end
local fO={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function f0(K,ae,bG)local ag=aJ and 1 or 0
local fi=(ae>=58 and K[3]==1)and 3 or ae>=66 and 3 or K[3]local cV=fO[K[11]]if ae<15 then cV={12.6,55,1,1};K[8],K[9],K[10],K[1]=1,K[9]%2==1 and 3 or 1,1,K[1]%2==1 and 2 or 3;if K[4]==3 then K[4]=2 end;if K[5]==3 then K[5]=5 end end
local aK,R,gT,q=cV[1],cV[2],64+cV[3],75+cV[4]local ap=fP[K[1]]local u=ap[7]local aL,s=K[10],K[8]local aq=et[K[2]]or nil
if aq and aq[2]and(aL==4 or aL==5 or aL==10 or aL==11)and not aq[1]and not aq.two then aq=et[2]end
local function a9(a,g6,bN)
local bu={}for d,h in ipairs(g6 or{})do bu[d]=z(h,true)end
if fi==1 then ah(a,aJ and bu or nil)else aY(a);if fi==2 then if aJ then b5(a,2,bu,1.2)else b5(a,2,nil,1.2)end else for O,h in ipairs(bu)do X(h,0)end end;X(a,ag)end
end
if aq and aq[1]then a9(z(aq[1]),aq[4])end
local cb=aq and aq[1]if cb then aY({38,74,62,74,63,100,37,100,38,74})end
ar({z({39,78,38.5,90,34,96},true),z({61,78,61.5,90,66,96},true)},ag)b5({40,80,60,80,61,92,54,94,40,87,40,80},aJ and 2 or 3)local f=K[9]local eC=z({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bt={table.unpack(eC)};bt[#bt+1],bt[#bt+2]=0,113
if cb or f~=2 and f~=6 and f~=7 then aY(bt,not cb and 96)end
local ha={48,100,52,100,54,113,46,113,48,100}if f==1 then ar({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ag);bW(52.5,107,1);bm({70,96,95,102,100,113,76,113,70,96})
elseif f==2 then ah(bt);aY({37,91,50,114,63,91,50,98,37,91});ar({{37,91,43,103,50,99,57,103,63,91}},0);ah(ha);am(24,103,8,1);am(30,96,1,9);am(69,96,1,9)elseif f==3 then ar({z({36,91,42,98,50,100,58,98,64,91},true),z({33,94,40,102,50,104,60,102,67,94},true)},ag);for d=0,5 do local g=8+d*14;X({g,111,g+4,105,g+8,111,g+12,105},0)end
elseif f==4 then b5(bt,3,{z({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aY(z({36,90,42,104,50,108,58,104,64,90,50,98}));X(z({35,92,41,105,50,109,59,105,65,92},true),ag);for d=0,6 do local i=0.5+d*0.357;bW(50+bA(i)*12,91+bJ(i)*9,1.3)end
elseif f==5 then b5(bt,2,nil,0.5);aY({37,91,50,114,63,91,50,98,37,91});ar({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ag)elseif f==6 then ah(bt);ah({37,84,63,84,65,97,35,97,37,84});am(38,90,24,1);am(38,94,24,1)
elseif f==7 then ah(bt);aY({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for d=0,2 do am(49,103+d*4,2.4,2.4)end;for O,h in ipairs({8,78})do am(h,100,14,1);am(h,103,14,1)end;am(34,97,1,8);am(65,97,1,8)elseif f==8 then ar({{37,92,43,102,50,99,57,102,63,92}},ag);ah({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});am(33,101,3,3);am(64,101,3,3);am(43,109,14,1)
else ar({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ag);bm({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);X(z({33,94,34,106,42,110,44,107},true),2);X(z({67,94,68,103,66,108},true),2);bW(66,109,2.4)end
X(eC,ag)for O,h in ipairs({-1,1})do local Q=z({50+h*(u-2),46,50+h*(u+3),43,50+h*(u+5.5),48,50+h*(u+3.5),56,50+h*(u-1),61});if cb then aY(Q)end;X(Q,ag);if aJ then X(z({50+h*(u+3),47,50+h*(u+0.5),51,50+h*(u+2.5),55},true),0)end end
local fl=z(gN(ap));aY(fl,not cb and 74)local dy={50+ap[5]+0.5,ap[6],50+ap[7],ap[8],50+ap[9],ap[10],50+ap[11],ap[12],50+ap[13],ap[14],50+ap[13]-4,ap[14]-2,50+ap[11]-6,ap[12]-3,50+ap[9]-9,ap[10],50+ap[7]-5,ap[8]+3,50+ap[5]-3,ap[6]+2}
bm(z(dy),0.85);X(fl,ag)local Q=K[4]for O,h in ipairs({-1,1})do
local g=50+h*aK
local function aa(...)local b={...};for p=1,#b,2 do b[p]=g+h*b[p];b[p+1]=R+b[p+1]end;return b end
local G=Q==2 and 4.2 or Q==3 and 2 or Q==5 and 2.6 or 3.3
local hf=Q==6 and z(aa(-6.5,1.5,-2,-2.6,3,-G-0.4,7.5,-2.2),true)or Q==5 and z(aa(-6.5,-0.6,-2,-G,3,-G+0.4,7,1.4),true)or z(aa(-6.5,0.8,-2.5,-G+0.3,2.5,-G,7,-0.2),true)
local gK=z(aa(-6.5,0.8,-2,G*0.75,3,G*0.7,7,Q==6 and-2 or Q==5 and 1.4 or-0.2),true)local eX=Q==2 and 2.7 or 2.4
ah(a7(g,R-(Q==3 and 0.2 or 0.5),eX,10,T(eX,G-0.4)))if aJ then am(g-1.3,R-1.9,1.1,1.1)end
X(hf,aJ and 2 or V.coarse and 0 or 1);if not V.coarse then X(gK,0)end
if aJ and Q~=3 then X(z(aa(-5,-G-1.2,1,-G-2.6,7,-G+0.2),true),0)end
if Q==4 then ar({aa(6.5,-0.4,10,-3),aa(4.5,-2.4,7.5,-5.6),aa(2,-3.2,3.6,-6.4)},0)end
if Q==5 or ae>=50 then X(z(aa(-5,G+1.8,1,G+3.6,6,G+1.4),true),0)end
if aJ then bm(aa(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),h>0 and 0.9 or 2.2,2)end
local o=K[5]local b=o==3 and 3.6 or o==5 and 1 or o==6 and 3 or 2.2
local i,B,m=-9.5,-10.5,-7.5
if o==2 then i,B,m=-8.5,-12.5,-8 elseif o==4 then i,B,m=-11.5,-10.5,-6 elseif o==6 then i,B,m=-7,-10,-10.5 elseif o==1 then i,B,m=-9.5,-10,-9 end
ah(z(aa(-8,i,0,B,8.5,m,1,B+b,-7.5,i+b)))
end
local l=K[6]local bI=l==4 and 7 or l==5 and 5 or l==1 and 4.2 or 5.2
local ai=gT+(l==2 and 2 or l==3 and 2.5 or l==1 and-1 or 0)local a6=l==3 and 4.5 or l==6 and 4.5 or 2.6
local g_=l==5 and z({52.5,ai-8,53,ai-5},true)or z({53.5,R-2,50+a6-(l==2 and 0.6 or 0),(R+ai)/2-1,l==6 and 51 or 52.5,ai-5,54,ai-2},true)
X(g_,l==3 and ag or 0)if l==5 then X(a7(50,ai-2.5,4,12,3.6),0)end
X(z({50-bI,ai-3,50-bI-0.6,ai,50-bI+2,ai+1.2,47.5,ai+0.4,50,ai+2,52.5,ai+0.4,50+bI-2,ai+1.2,50+bI+0.6,ai,50+bI,ai-3},true),0)ah(a7(50-bI*0.52,ai+0.4,1.5,8,0.9));ah(a7(50+bI*0.52,ai+0.4,1.5,8,0.9))
bm({53,R+4,56,ai-6,50+bI+2,ai-2,53.5,ai-3,53,R+4},0.6,2)if aJ then ar({{49,ai+4,48.6,q-4},{51,ai+4,51.4,q-4}},0)end
local B=bG==1 and(K[7]==6 and 6 or 2)or bG==2 and 5 or K[7]local aN,o,bd=-1,-1,0
if B==2 or B==6 then aN,o,bd=-2.6,-2.6,1.2 elseif B==4 then aN,o=0.6,-3 elseif B==5 then aN,o,bd=2,2,-0.6 end
if B==6 then
local Z=z({39,q+aN,50,q-0.5,61,q+o,57,q+5,50,q+7,43,q+5});ah(Z);am(42.5,q+0.6,15,2)else
local eh=B==3 and 3.6 or 2
ah(z({40,q+aN,46,q-eh,50,q-eh+1,54,q-eh,60,q+o,55,q+bd+0.7,50,q+bd+1,45,q+bd+0.7}))
X(z({39,q+aN,45,q+bd+0.6,50,q+bd+0.8,55,q+bd+0.6,61,q+o},true),ag)X(z({43.5,q+bd+(B==3 and 4 or 3),50,q+bd+(B==3 and 6 or 4.6),56.5,q+bd+(B==3 and 4 or 3)},true),0)end
if aJ and s~=4 and s~=5 and s~=8 then bm({45,q+7,55,q+7,53,q+9.5,47,q+9.5,45,q+7},0,2)end
if B==2 and aJ then ar({z({37,q-5,35,q-2,36,q+1},true),z({63,q-5,65,q-2,64,q+1},true)},0)end
local au=ap[16]-89
if s==5 or s==8 then
local k=s==8 and 14 or 0
local a=z({50-u+0.5,50,50-u,66,34,84+au+k*0.5,42,94+au+k,50,97+au+k,58,94+au+k,66,84+au+k*0.5,50+u,66,50+u-0.5,50,50+u-5,62,61,q-6,50,q-5,39,q-6,50-u+5,62})
a9(a,{{30,70,37,84+au,43,93+au+k},{42,84,46,92+au+k},{57,84,54,93+au+k},{70,70,63,84+au,58,92+au+k}})local Z=a7(50,q+1.5,9.5,12,4.6);aY(Z);ah(z({42,q+aN*0.4,50,q-1,58,q+o*0.4,50,q+1.6}));X(z({44,q+3.4,50,q+4.8,56,q+3.4},true),0)
elseif s==4 then a9(z({43,q+7,50,q+5.5,57,q+7,56,93+au,50,99+au,44,93+au}),{{47,q+8,48,96+au},{53,q+8,52,96+au}})elseif s==6 then for d=0,33 do local i=0.2+d*0.083;local h=u-4-d%3*3;local g,j=50+bA(i)*h,66+bJ(i)*(20+au-d%2*5);if j>q+3 or g<38 or g>62 then X({g,j,g+0.4,j+1.6},0)end end
elseif s==7 or s==9 then for O,h in ipairs({false,true})do local a={50-u-0.5,42,50-u+4,42,50-u+6,64,50-u+8,72,50-u+2,70,50-u-0.5,42};a9(h and bl(a)or a)end end
if s==2 or s==5 or s==8 then a9(z({50,q-6.5,57,q-6,64,q-0.5,56,q-1.5,50,q-2.4,44,q-1.5,36,q-0.5,43,q-6}),{{43,q-2,47,q-5},{57,q-2,53,q-5}})
elseif s==3 or s==9 then a9(z({50,q-6,57,q-5.6,65,q-7,70,q-10,69,q-4,60,q-0.6,50,q-2.2,40,q-0.6,31,q-4,30,q-10,35,q-7,43,q-5.6}))end
if ae>=40 then ar({z({42.5,ai,37.5,q-4,37,q+1},true),z({57.5,ai,62.5,q-4,63,q+1},true)},0)end
if ae>=52 then ar({z({37,33,50,31.5,63,33},true),z({40,29,50,27.5,60,29},true)},0)end
if ae>=60 then for O,h in ipairs({-1,1})do local g=50+h*(aK+8);ar({{g,R-1,g+h*4,R-4},{g,R+1,g+h*4.5,R+1},{g,R+3,g+h*4,R+5.5}},0)end;ar({z({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local d=K[12]if d==2 then for h=0,10 do local g=h%2==0 and 34+h*1.1 or 56+h*1.1;bW(g,ai-5+h*7%5,0.45)end
elseif d==3 then bW(62,q-3,1.3)elseif d==4 then ar({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif d==5 then ar({z({50,84+au,49.4,86+au,50,88+au},true),z({35,71,33.6,74,35,77},true),z({65,71,66.4,74,65,77},true)},0)
elseif d==6 then X({47.5,R-9,48.6,R-5},0);X({52.5,R-9,51.4,R-5},0)end
if aq and aq[2]then
if aq[2]=='curls'then
local a={}for h=0,14 do local i=3.35+h*0.253;local k=h%2==0 and 38 or 32;a[#a+1]=50+bA(i)*k;a[#a+1]=42+bJ(i)*(k+2)end
for h=7,0,-1 do local i=3.4+h*0.5;a[#a+1]=50+bA(i)*25;a[#a+1]=43+bJ(i)*(h%2==0 and 17 or 22)end
local bu={};for h=0,6 do local i=3.6+h*0.4;local g,j=50+bA(i)*30,41+bJ(i)*29;bu[#bu+1]={g-3,j+2,g-1,j-2,g+3,j-1,g+2,j+3}end
a9(z(a),bu)else
local a=z(aq[2]);a9(a,aq[3]);if aq.two then a9(bl(a))end
end
if aq.bun then a9(a7(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if aq.crown then for h=0,8 do local i=3.5+h*0.348;a9(a7(50+bA(i)*31,36+bJ(i)*31,5.6,10,4.4))end end
if aq.braid then for h=0,4 do a9(a7(81-h*0.6,62+h*9,6.4-h*0.5,10,5.4),{{78-h,60+h*9,83-h,65+h*9}})end;ah({76,102,84,102,84,105,76,105,76,102})end
end
if aL==2 then for O,h in ipairs({-1,1})do X(a7(50+h*aK,R,8.6,18),ag);X({50+h*(aK+8.6),R-1,50+h*u,R-3},ag)end;X(z({50-aK+8.4,R-1,50,R-3,50+aK-8.4,R-1},true),ag)elseif aL==3 then for O,h in ipairs({-1,1})do local g=50+h*aK;X({g-9,R-6,g+9,R-6,g+7.5,R+6,g-7.5,R+6,g-9,R-6},3);ah({g-9.5,R-7,g+9.5,R-7,g+9,R-4.5,g-9,R-4.5,g-9.5,R-7});X({50+h*(aK+9),R-5,50+h*u,R-4},2)end;X({47,R-3.5,53,R-3.5},2)
elseif aL==4 then local a=z({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aY(a);b5(a,2,{z({24,24,34,10,52,6},true),z({60,23,68,12,76,12},true)},0.9);X(a,ag);ah(z({19,31,50,24,81,31,76,37,50,32,24,37}))elseif aL==5 then ah({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{z({32,12,36,3,44,1},true)});ah(z({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));am(25,17,50,1);am(25,20.5,50,1)
elseif aL==6 then
local a=z({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aY(a);X(a,ag);ar({z({26,30,38,16,58,10},true),z({18,60,20,78,34,92},true),z({82,60,80,78,66,92},true),z({46,94,40,104,36,108},true),z({54,94,60,104,66,108},true)},0)
for h=0,10 do local i=3+h*0.33;bW(50+bA(i)*34,46+bJ(i)*36,1.6)end
elseif aL==7 then ar({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif aL==8 then ah(a7(50-aK,R,8.6,14,7.6));ar({{50-aK-7,R-4,50-u,R-12},{50-aK+6,R-5,50+u-2,25}},2)
elseif aL==9 then for O,h in ipairs({-1,1})do local g=50+h*(u+3.5);X({g,58,g,61},0);bW(g,64,2.6);if aJ then am(g-1.2,62.6,1,1)end end
elseif aL==10 then local a=z({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aY(a);X(a,ag);ar({z({36,18,34,4,30,-2},true),z({50,16,50,2},true),z({64,18,66,4,70,-2},true)},0);X(z({23,20,50,16,77,20},true),ag)
elseif aL==11 then ah(z({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aY(a);X(a,ag);bW(50,10,3);am(48.5,4,3,10);am(46,7.5,8,2.4);ah(z({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif aL==13 then for O,h in ipairs({-1,1})do ah(a7(50+h*aK,R,9,14,7.4))end;ar({{50-aK,R-3,50+aK,R-3},{50-aK-8,R-2,50-u,R-4},{50+aK+8,R-2,50+u,R-4}},1)elseif aL==12 then ah(z({58,q+1,70,q+6,72,q+3,82,q+3,81,q+14,73,q+14,71,q+9,58,q+3.5}));am(74,q+3.4,6,1);ar({z({77,q,80,q-6,76,q-12,80,q-18},true)},0)end
end
local c8,cT={},{}function V.draw(g,j,ck,e1,ae,bG)ae=ae or 30
local eA=ae<15 and 10 or ae>=66 and 66 or ae>=60 and 60 or ae>=58 and 58 or ae>=52 and 52 or ae>=50 and 50 or ae>=40 and 40 or 30
local bE=ck..':'..tostring(e1)..':'..eA..':'..(bG or 0)
local aN=c8[bE]if not aN then
aC,a_,aJ=ck,{},ck>=0.7 and not V.coarse
f0(V.parse(e1),eA,bG)aN={}for d,a in ipairs(a_)do
local s={a.w or 0}for p=1,#a do s[p+1]=J(a[p]+40,0,255)end
aN[d]=string.char(table.unpack(s))end
a_=nil
c8[bE]=aN;cT[#cT+1]=bE
if#cT>8 then c8[table.remove(cT,1)]=nil end
end
g,j=C(g),C(j)for O,a in ipairs(aN)do
local u=a:byte(1)if u>0 then local i,s,f=a:byte(2,4);c.cut(g+i-40,j+s-40,f-40,u)else
local b,Z={a:byte(2,-1)},j+c.oy-40
for p=1,#b,2 do b[p],b[p+1]=b[p]+g-40,b[p+1]+Z end
c.g:polyline(b)end
end
end
function V.forget()c8,cT={},{}end
function A.portrait(g,j,a,ck,bG)V.draw(g,j,ck,V.of(a),a.birthY and A.age(a)or a.age,bG)end
local function gj()local a=c.candidate or c.person
if not a then c.screen='start';return end
local K=V.parse(V.of(a))c.header(e(false,'Appearance'))local fr=280
if c.frameOn then
fr=238
c.box(160,70,160,164);V.draw(175,84,1.3,a.look,a.age2 or A.age(a))else
c.box(144,66,192,206);V.draw(160,88,1.6,a.look,a.age2 or a.age)end
c.btn(8,84,128,60,e(false,'Random'),function()a.look=V.random(a.sex);c.dirty=true end)c.btn(344,84,128,60,a.age2 and e(false,'Now')or e(false,'Grow old'),function()a.age2=not a.age2 and 70 or nil end)for d,k in ipairs(V.PARTS)do
local g,j=8+(d-1)%2*236,fr+I((d-1)/2)*72
local function bN(l)K[d]=(K[d]-1+l)%k[2]+1;a.look=table.concat(K,'.');c.dirty=true end
c.text(g,j,e(k[1][1],k[1][2]),228,16,true)c.btn(g,j+20,72,46,'‹',function()bN(-1)end)c.bold(g+74,j+33,K[d]..' / '..k[2],80,18,true)c.btn(g+156,j+20,72,46,'›',function()bN(1)end)
end
if not c.frameOn then c.btn(8,724,464,64,e(false,'Done'),function()a.age2=nil;if c.candidate then c.screen='creator'else c.dirty=true;c.screen='hero'end end)end
end
t.reg('face',{screens={face=gj}})
end
