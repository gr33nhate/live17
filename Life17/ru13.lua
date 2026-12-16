local z=L17
do
local b=z.V
local V,aa,H,ab,P,at=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local c,B,k,aN,aD=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local n,X,I,o=B.G,B.finish,B.act,b.Scene.dice
local y,ap,bg,U=b.World,b.Hero,b.Transit,b.Gigs
local aL,aG,aA=math.sin,math.cos,math.pi
local function A(x)return c(x[1],x[2])end
local function M()return b.elapsed or 0 end
n.wire={name={'÷ ù'},at={438,64}}aN.add('wire',n.wire.name,{'÷uOIT^í rÇ+JOP]ZçCVJ.'},
{'øSC&íFLZRuSCÆX*YàC&ñuO^[w@BJq&MO^EÏHÀGXAjòÍTõëBjÆXK[IMêHøMB&[^ÆX*ÛWJeUëEÑZçÅF×U ÆÕU.'},
{'ÀGXéQCSHĞ§]hCòÊMFRCùhT.'})local ce,cf={0,1,0,-1},{-1,0,1,0}function n.wire.new(a,Y)local h,Q,s=Y==1 and 5 or 6,Y==3 and 6 or 5,Y==1 and 3 or 4
local au
for ac=1,60 do
if ac%4==0 then b.pause(3)end
local a9,aI,am={},{},0
for C=1,s do
local aJ
for C=1,12 do
local K=o(h*Q)if not a9[K]then
local e,bs,bP={K},{[K]=true},4+o(5)while#e<bP do
local af={}for J=1,4 do local f,g=(K-1)%h+ce[J],V((K-1)/h)+cf[J];local D=1+f+g*h
if f>=0 and f<h and g>=0 and g<Q and not a9[D]and not bs[D]then
local b3=0;for r=1,4 do local q,G=f+ce[r],g+cf[r];if q>=0 and q<h and G>=0 and G<Q and bs[1+q+G*h]then b3=b3+1 end end
if b3==1 then af[#af+1]=D end
end end
if#af==0 then break end
K=af[o(#af)];bs[K]=true;e[#e+1]=K
end
local q,G=e[1],e[#e]if#e>=4 and at((q-1)%h-(G-1)%h)+at(V((q-1)/h)-V((G-1)/h))>=2 then aJ=e;break end
end
end
if not aJ then break end
for C,p in ipairs(aJ)do a9[p]=true end
aI[#aI+1]=aJ;am=am+#aJ-1
end
if#aI==s and(not au or am>au.all)then au={list=aI,used=a9,all=am};if am>=s*4.6 then break end end
end
if not au then au={list={{1,2,3,4},{h+1,h+2,h+3,h+4},{2*h+1,2*h+2,2*h+3,2*h+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=h,Q,{},{},{},0
for d,e in ipairs(au.list)do a.p[d]={e[1],e[#e]};a.l[d]={}end
for p=1,h*Q do if not au.used[p]and o(5)<=2 and#au.list==s then a.b[#a.b+1]=p end end
a.m=au.all+7-Y;a.look=o(99999);a.sol=au.list
end
local function bu(a,p)for d,e in ipairs(a.p)do if e[1]==p or e[2]==p then return d,true end;for C,D in ipairs(a.l[d])do if D==p then return d,false end end end
for C,D in ipairs(a.b)do if D==p then return 0,true end end
end
function n.wire.left(a)local s=a.m-a.cut;for C,S in ipairs(a.l)do s=s-H(0,#S-1)end;return s end
local function bJ(a,d)local S,e=a.l[d],a.p[d];return#S>1 and(S[#S]==e[1]or S[#S]==e[2])end
n.wire.joined=bJ
function n.wire.tap(a,p)local d,cS=bu(a,p)
local K=a.at
local S=K and a.l[K]if S and#S>0 and p~=S[#S]and(not d or d==K and cS and S[1]~=p)and not bJ(a,K)then
local q=S[#S];local f,g,O,x=(q-1)%a.w,V((q-1)/a.w),(p-1)%a.w,V((p-1)/a.w)if f~=O and g~=x then b.err=c('ÀGX ÁKZEÏ:RïFO @B.');return end
local s=H(at(O-f),at(x-g));local aT,aU=(O>f and 1 or O<f and-1 or 0),(x>g and 1 or x<g and-1 or 0)for i=1,s do local D=1+f+aT*i+(g+aU*i)*a.w;local af,r=bu(a,D);if af and not(D==p and af==K and r)then b.err=c('Ğ¢]pZHÀGXAj+fTQŞ.');return end end
if s>n.wire.left(a)then b.err=c('ÀGXéQCW@ŞH÷OSCÓ=.');return end
for i=1,s do S[#S+1]=1+f+aT*i+(g+aU*i)*a.w end
if bJ(a,K)then
a.at=nil
local am=true;for j=1,#a.p do am=am and bJ(a,j)end
if am then X(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,c('Ğ©Áwz@OW*dSF[OKBzSŞHĞ˜ UFBÑÃ~áD.'))end
end
return
end
if not d or d==0 then b.err=not K and c('÷YMAYSC&í @BÇ+JOP.')or c('÷õAÆX j+Ì.');return end
local an=a.l[d]if cS then
if#an==1 and an[1]==p then a.l[d]={};a.at=nil;return end
if#an>1 then a.cut=a.cut+1 end
a.l[d]={p};a.at=d
else for j,D in ipairs(an)do if D==p then if j<#an then for u=#an,j+1,-1 do an[u]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then X(0,c('ıQìAtÖÇêHĞ¥ÛpÁ Fyá.'))end
end
local function dk(d,f,g)if d==1 then
k.path({f-5,g-2,f-2,g-10,f,g-3,f+2,g-10,f+5,g-2});k.box(f-5,g+8,10,9);k.path({f-5,g+12,f+5,g+12});k.ball(f,g-4,13,2)elseif d==2 then
k.ball(f,g+14,3,1);k.shape({f-15,g+10,f-10,g+2,f-9,g-8,f-3,g-15,f+3,g-15,f+9,g-8,f+10,g+2,f+15,g+10},3)
elseif d==3 then
k.ball(f,g-3,3,1);for j=0,2 do local q=j*2.094+0.4;k.shape(k.oval(f+aG(q)*8,g-3+aL(q)*8,6,5,8),4)end;k.ball(f,g-3,15,2);k.solid(f-9,g+13,18,4)else
k.ball(f-5,g-1,7,4);k.solid(f+6,g-7,8,3);k.ball(f+10,g+4,3,1);k.box(f-16,g-13,32,27)
end
end
local function ds(a)local i=V(aa(438/a.w,400/a.h));return i,V(240-i*a.w/2),130 end
local function dO(d,aZ,cb,a_,cc)local bp=cb==cc;local q,G=aa(aZ,a_),aa(cb,cc);local s=H(at(aZ-a_),at(cb-cc))if d==1 then if bp then b.ink(q,G-3,s,7)else b.ink(q-3,G,7,s)end
elseif d==2 then if bp then b.ink(q,G-5,s,3);b.ink(q,G+3,s,3)else b.ink(q-5,G,3,s);b.ink(q+3,G,3,s)end
elseif d==3 then for j=0,s-8,14 do if bp then b.ink(q+j,G-4,9,9)else b.ink(q-4,G+j,9,9)end end
else if bp then b.ink(q,G-1,s,3)else b.ink(q-1,G,3,s)end;for j=4,s-4,14 do if bp then b.ink(q+j,G-6,3,13)else b.ink(q-6,G+j,13,3)end end end
end
function n.wire.draw(a,g)local i,by,bz=ds(a)local dw=n.wire.left(a)b.text(16,70,c('ÀGXAtQF*')..dw..c(' sÖÇWt')..a.cut,410,19)local function K(p)return by+((p-1)%a.w+0.5)*i,bz+(V((p-1)/a.w)+0.5)*i end
k.show('wire'..a.look,8,116,471,548,function()for d,e in ipairs(a.p)do for r=1,2 do
local f,u=K(e[r]);local l=i/2-8
if r==1 then dk(d,f,u)else k.solid(f-4,u-16,8,5);k.solid(f-4,u+12,8,5);k.shape({f-9,u-11,f+9,u-11,f+9,u+12,f-9,u+12},2)end
k.box(f-l,u-l,l*2,l*2);k.box(f-l-3,u-l-3,l*2+6,l*2+6)
end end
for C,p in ipairs(a.b)do local f,u=K(p);local l=i/2-5
for j=0,2 do k.path({f-l,u-l+12+j*(l*0.6),f+l*0.2,u-l+9+j*(l*0.6),f+l,u-l+13+j*(l*0.6)})end
k.shape({f-l,u-l,f+l,u-l,f+l,u+l,f-l,u+l},4)end
for p=1,a.w*a.h do local f,u=K(p);k.ball(f,u,3,1)end
for r=0,3 do k.ball(r%2==0 and by-4 or by+i*a.w+4,r<2 and bz-4 or bz+i*a.h+4,4,2)end
k.box(by-10,bz-10,i*a.w+20,i*a.h+20);k.box(by-13,bz-13,i*a.w+26,i*a.h+26)end)b.oy=b.oy or 0;local af=b.oy;b.oy=0
for d,S in ipairs(a.l)do
for j=2,#S do local aZ,bA=K(S[j-1]);local a_,bB=K(S[j]);local l=i/2-5
local C,dp=bu(a,S[j-1]);local C,dq=bu(a,S[j]);local aT,aU=(a_>aZ and 1 or a_<aZ and-1 or 0),(bB>bA and 1 or bB<bA and-1 or 0)if dp then aZ,bA=aZ+aT*l,bA+aU*l end;if dq then a_,bB=a_-aT*l,bB-aU*l end
dO(d,aZ,bA,a_,bB)end
for j,D in ipairs(S)do local C,r=bu(a,D);if not r then local f,u=K(D);local cE=a.at==d and j==#S;local l=cE and 11 or 6;b.ink(f-l,u-l,l*2+1,l*2+1);if cE then b.cut(f-6,u-6,13,13)end end end
end
for d,e in ipairs(a.p)do for r=1,2 do local f,u=K(e[r]);local l=i/2-8
b.cut(f+l-19,u-l+1,18,20);b.bold(f+l-20,u-l+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==e[r]then for j=4,6 do b.box(f-l-j,u-l-j,(l+j)*2,(l+j)*2)end end
end end
for p=1,a.w*a.h do local f,u=K(p);b.hit(f-i/2,u-i/2,i,i,I(function()n.wire.tap(a,p)end),'nail '..p)end
b.oy=af
b.wrap(a.at and c('öuSCÆX ')..a.at..c(' wCr]CVG.')or c('øSC&í BuSCÆX wÇ+JOPõ r]CVG.'),534,444,23,2)
b.btn(8,594,464,58,c('ÚËzdçàDJ'),I(function()a.quit=1;X(0,c('÷ÔÆÁ zdHöfLNMBDÇå.'))end))end
n.wheel={name={'÷OIWÍ'},at={438,64}}
aN.add('wheel',n.wheel.name,{'÷ßIWÍFLäæpVCBUIEV.'},{'÷YMA&CñSCCßI:RNSCDzhKBYSC&åHĞ¢BqBÑÃYHıõ NÁKDõFàEOàÔZåFzAİeÔõõF×ÏÔÈË@åHÚiSC&+G*&ÈjÌfTOF&W^C+THÚZ]+J.'},
{'ØVCQeõKÅ-YÅFNÜ XqåFYCWÍELuÁ.'})local cn={{{'ıõ'},2},{{'Ğœ'},3},{{'Ğ¢'},2}}function n.wheel.new(a,Y)
a.t,a.n,a.tool,a.bad,a.snap,a.skew,a.seq=29+Y*4,{},1,0,0,0,{}for d=1,5 do a.n[d]=aa(3,o(Y+2)-1)end;if Y>1 then a.n[o(5)]=3 end
a.slope,a.soft=o(2)==1,o(2)==1
end
local function aF(a,s)a.t=a.t-s;if a.t<=0 and not a.stars then X(0,c('÷PHıyÍEÙwBK+FLC&Ì.'))return true end end
function n.wheel.nut(a,d)if a.up then
for C,j in ipairs(a.seq)do if j==d then b.err=c('Ğ­AğCQÌÙ.');return end end
local bx=a.seq[#a.seq];a.seq[#a.seq+1]=d
if bx and(at(bx-d)==1 or at(bx-d)==4)and#a.seq<5 then a.skew=a.skew+1;a.msg=c('÷uHıyÍEILP.')else a.msg=c('Ğ› .')end
if#a.seq==5 then
local r=a.bad+a.snap+(a.skew>0 and 1 or 0)X(r==0 and 3 or r==1 and 2 or 1,a.skew>0 and c('Ğ•UH÷ì@UFTwÖTFWZJ~JÕ.')or c('úD@FLDMFLMH÷ÙGCWÍEEtOwQ.'))
else aF(a,1)end
return
end
local l=a.n[d]if l<0 then b.err=c('Ğ­AğCñeY.');return end
if a.tool==2 then if l==0 then b.err=c('Ğ—ÍIî.');return end;a.n[d]=l-1;a.msg=c('ĞœEpPEBLEtÇ.')
elseif a.tool==1 then
if o(100)<=({100,88,45,12})[l+1]+(aD.s(1)-5)*4 then a.n[d]=-1;a.msg=c('À!')else a.msg=c('øBrÅHıõ ñW@FWDBpLOÓ.')end
else
a.n[d]=-1
if o(100)<=l*15 then a.snap=a.snap+1;a.msg=c('Ğ¥zDÌÈHĞ“ìñAÅCE@W.')else a.msg=c('Ğ¢zAÓYFLær=^zVH÷M.')end
if a.snap>=3 then X(0,c('Ğ¢Á @wUHıyÍENSë&eOFËÙwP.'));return end
end
aF(a,cn[a.tool][2])end
function n.wheel.jack(a)local b0=true;for d=1,5 do b0=b0 and a.n[d]<0 end
if not b0 then a.bad=a.bad+1;a.msg=c('ÀXÓFABNQFBWÍEzSŞRÅCrõHúD@BÖJV.');aF(a,5);return end
if a.slope and not a.stones then a.bad=a.bad+1;a.stones=1;a.msg=c('Ğœ&ELQ@Ir+JÙHÚMFLÈ@BTO.');aF(a,8);return end
if a.soft and not a.board then a.bad=a.bad+1;a.board=1;a.msg=c('şJKÁéõFà&DMHøB+å.');aF(a,6);return end
a.up=1;a.msg=c('ØVC&ÅHĞ¢òIQOCBNÜ XÌ.');aF(a,4)
end
function n.wheel.draw(a,g)local ao,W,ag=240,290,128
b.text(16,70,c('şEVF*')..a.t,200,19)b.wrapAt((a.slope and c('şGAÁKL ÈH')or c('ĞœÅEGVH'))..(a.soft and c('ú .')or c('Ğ— Á.')),16,94,410,20,2)
k.show('wheel'..(a.up or 0)..(a.slope and 1 or 0)..(a.stones or 0)..(a.board or 0),8,140,471,452,function()local F=440
if a.stones then k.ball(86,F-14,18,3,14);k.ball(400,F-12,16,3,12)end
if a.up then
k.solid(392,F-62,40,6);k.path({396,F-12,430,F-34,396,F-34,430,F-56});k.path({430,F-12,396,F-34});k.path({430,F-34,396,F-56});k.box(390,F-12,44,8)
end
if a.board then k.box(372,F-4,84,8);k.path({380,F,440,F+1})end
k.ball(ao,W,15,1)for d=0,4 do local q=d*2*aA/5-aA/2;k.ball(ao+aG(q)*52,W+aL(q)*52,20,2)end
k.ball(ao,W,80,2);k.ball(ao,W,86,a.up and 2 or 3)for d=0,23 do local q=d*aA/12;k.path({ao+aG(q)*(ag-12),W+aL(q)*(ag-12),ao+aG(q+0.07)*(ag-1),W+aL(q+0.07)*(ag-1)})end
if a.up then k.ball(ao,W,ag-14,4);k.ball(ao,W,ag,2)else k.ball(ao,W,ag-14,4);k.shape(k.oval(ao,W+4,ag+4,ag-3,40),2)end
k.slope(20,152,440,20,7)local e={8,172};for d=0,16 do local q=aA+d*aA/16;e[#e+1]=ao+aG(q)*(ag+22);e[#e+1]=W+8+aL(q)*(ag+24)end
e[#e+1]=471;e[#e+1]=298;e[#e+1]=471;e[#e+1]=144;e[#e+1]=8;e[#e+1]=144;e[#e+1]=8;e[#e+1]=298
k.path({8,298,ao-ag-22,298});k.path({ao+ag+22,298,471,298});k.path({8,160,471,160})local j={};for d=0,24 do local q=aA+d*aA/24;j[#j+1]=ao+aG(q)*(ag+22);j[#j+1]=W+8+aL(q)*(ag+24)end;k.path(j)
local cR=a.slope and 10 or 0
for r=0,2 do k.path({8,F-cR+r,471,F+cR*0.3+r})end
if a.soft then for d=0,12 do k.path({20+d*36,F+8,26+d*36,F+2,32+d*36,F+8})end end
end)local af=b.oy;b.oy=0
for d=1,5 do
local q=(d-1)*2*aA/5-aA/2;local f,u=ab(ao+aG(q)*52),ab(W+aL(q)*52)
local b8=false;for C,j in ipairs(a.seq)do b8=b8 or j==d end
local e={};for r=0,6 do e[#e+1]=ab(f+aG(r*aA/3)*12);e[#e+1]=ab(u+aL(r*aA/3)*12)end
b.g:polyline(e)if(a.up and b8)or(not a.up and a.n[d]>=0)then b.ink(f-6,u-6,13,13)end
if not a.up and a.n[d]>0 then for r=1,a.n[d]do local G=q+(r-(a.n[d]+1)/2)*0.32;b.ink(ab(ao+aG(G)*79)-3,ab(W+aL(G)*79)-3,7,7)end end
b.hit(f-25,u-25,50,50,I(function()n.wheel.nut(a,d)end),'nut '..d)end
b.oy=af
if a.msg then b.wrap(a.msg,430,444,22,2)end
if a.up then b.text(16,492,c('Ğ—QÌÃ*')..#a.seq..c('  5'),448,20);b.wrap(c('øàC&BNÜ XÌFj&ñuO.'),522,444,24,2);return end
for d,v in ipairs(cn)do
local f=8+(d-1)*156
b.btn(f,480,152,54,A(v[1])..' Â· '..v[2]..c(' '),I(function()a.tool=d end));if a.tool==d then for j=2,4 do b.box(f+j,480+j,152-j*2,54-j*2)end end
end
b.btn(8,540,228,50,a.stones and c('ı ')or c('ÀXÈæTBs2'),I(function()if not a.stones then a.stones=1;aF(a,2)end end))
b.btn(244,540,228,50,a.board and c('ş ')or c('ÀXÈæ+qs2'),I(function()if not a.board then a.board=1;aF(a,2)end end))b.btn(8,596,464,58,c('ÀXßI+JZ]BO'),I(function()n.wheel.jack(a)end))
end
n.motor={name={'Ğœ '},at={438,64}}aN.add('motor',n.motor.name,{'øFÃÈMFpOIBpÅ.'},{'÷ïqIhYFOqIÄİHøSC&zwAUMõ*SF+EBEÑZçÅHĞ“MìYK+ÈFÅwUH÷Èà&AUMFEWZG^+ÈFALC=Á ğCUHøSC&UMIBpOCÁ.'},
{'ÀGïìBÌFp&[ôHøYCrNuÉ*ÙwDÇ.'})local bD={{{'Ğ‘'},{'ı'},{'ø'},{'Ğ¤'},{'ıõ'}},{{'Ğ‘'},{'À'},{'ı'},{'Ğ¢Á'},{'÷'}}}
function n.motor.new(a,Y)local s=Y==1 and 1 or Y==2 and o(2)or 2
a.f,a.s={},{};while#a.f<s do local q,G=o(2),o(5);if not a.f[1]or a.f[1][1]~=q or a.f[1][2]~=G then a.f[#a.f+1]={q,G}end end
a.all,a.t,a.wrong,a.looks=s,14+s*21,0,0
end
local function cr(a,l,d)for p,m in ipairs(a.f)do if m[1]==l and m[2]==d then return p end end end
function n.motor.flows(a,l,d)for j=1,d do if cr(a,l,j)then return false end end;return true end
local function aH(l,d)return l*10+d end
local function b9(a,s)a.t=a.t-s;if a.t<=0 and not a.stars then X(0,c('Ğ§rÆÁFÏZ UHıLKpİBÓEBLMBàDJ.'));return true end end
function n.motor.look(a,l,d)if a.s[aH(l,d)]then return end;a.looks=a.looks+1;a.s[aH(l,d)]=n.motor.flows(a,l,d)and 1 or 2;a.msg=a.s[aH(l,d)]==1 and c('şÈHĞ—YSFEÑZçÅAÁ ùP.')or c('÷EBVHÀyì-ÃJ.');b9(a,3)end
function n.motor.swap(a)local l,d=a.pr,a.pk;if not l then return end
local p=cr(a,l,d);a.pr,a.pk=nil,nil
if p then
table.remove(a.f,p);for j=1,5 do if a.s[aH(l,j)]==2 then a.s[aH(l,j)]=nil end end
a.msg=c('÷ÙJ~UMIJMItzTHú&BAVQ.')
else a.wrong=a.wrong+1;a.msg=c('÷ÓFLiPB&U*ùPHÚä@BVõFMW.')end
b9(a,8)end
function n.motor.start(a)if#a.f==0 then X(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,c('Ğ§ÌFLM Bpd[@ GVHÀùRUPFfZCL.'));return end
a.msg=n.motor.sign(a);b9(a,2)end
function n.motor.sign(a)local q,G=not n.motor.flows(a,1,5),not n.motor.flows(a,2,5)return q and G and c('øCQeUFBCBÁÉ*=KBhYFBÄİ.')or q and c('Ğ˜AÅFAB*hÛj+XS.')or c('Ğ‘hV]UFAÄfU.')
end
local function dE(l,d,f,g)if l==1 then
if d==1 then k.solid(f-5,g-24,10,5);k.path({f-20,g+4,f+20,g+4});k.shape({f-26,g-14,f-18,g-19,f+18,g-19,f+26,g-14,f+26,g+18,f-26,g+18},3)elseif d==2 then k.solid(f-14,g-20,28,6);k.solid(f-2,g-14,5,12);k.ball(f,g+4,10,2);k.box(f-26,g-2,52,12)
elseif d==3 then k.limb(f-8,g-4,3,f-24,g-22,3,2);k.ball(f,g,8,1);k.ball(f,g,20,3)elseif d==4 then for j=-2,2 do k.path({f+j*6,g-10,f+j*6,g+16})end;k.solid(f-18,g-18,36,6);k.shape({f-16,g-12,f+16,g-12,f+13,g+20,f-13,g+20},2)else k.ball(f,g-14,18,4,6);k.box(f-10,g-10,20,12);k.shape({f-20,g+2,f+20,g+2,f+14,g+20,f-14,g+20},3);k.solid(f-24,g-2,8,4)end
else
if d==1 then k.solid(f-18,g-22,8,7);k.solid(f+10,g-22,8,7);k.path({f-18,g,f-8,g});k.path({f+8,g,f+18,g});k.path({f+13,g-5,f+13,g+5});k.box(f-25,g-15,50,34)elseif d==2 then for r=0,2 do k.path({f-26,g+r,f-14,g-12+r,f-2,g+r,f+10,g+12+r,f+26,g-4+r})end;k.ball(f-25,g,4,1);k.ball(f+25,g-4,4,1)
elseif d==3 then for j=0,5 do k.path({f-15,g-12+j*5,f+15,g-9+j*5})end;k.solid(f-5,g-24,10,8);k.box(f-15,g-16,30,36)elseif d==4 then for j=-2,2 do k.solid(f+j*8-2,g-24+at(j)*3,5,9)end;k.shape({f-22,g-8,f-14,g-16,f+14,g-16,f+22,g-8,f+22,g+4,f-22,g+4},1);k.box(f-10,g+4,20,16)
else for j=-1,1 do local q=f+j*16;k.solid(q-2,g-24,4,8);k.box(q-4,g-16,8,14);k.solid(q-6,g-2,12,7);k.path({q,g+5,q,g+16,q+5,g+18})end end
end
end
function n.motor.draw(a,g)b.text(16,70,c('úDMIÌ*')..a.t,400,19)local function K(l,d)return 46+(d-1)*79,l==1 and 196 or 346 end
k.show('motor',8,116,471,448,function()for l=1,2 do for d=1,5 do local f,u=K(l,d);dE(l,d,f,u)end end
k.ball(438,196,12,1);for d=0,3 do local q=d*aA/2+0.6;k.shape(k.oval(438+aG(q)*20,196+aL(q)*20,11,9,8),2)end
for d=0,2 do local G=250+d*46;for j=0,3 do k.path({412,G+8+j*8,464,G+8+j*8})end;k.box(410,G,56,40)end
k.shape({404,152,471,152,471,402,404,402},2);k.lines(404,402,67,14,3);k.box(404,402,67,14)for l=1,2 do local u=l==1 and 196 or 346;for r=0,l==1 and 5 or 1 do if l==2 or r==0 or r==5 then k.path({20,u+34+r,404,u+34+r})end end
for d=1,5 do local f=K(l,d);k.path({f,u+22,f,u+34})end end
end)local af=b.oy;b.oy=0
for l=1,2 do
b.bold(14,l==1 and 132 or 282,l==1 and c('Ğ‘')or c('Ğ˜'),200,17)for d=1,5 do
local f,u=K(l,d)if a.pr==l and a.pk==d then for j=0,2 do b.box(f-36+j,u-30+j,72-j*2,58-j*2)end end
local i=a.s[aH(l,d)];local ar=f+26
b.cut(ar-13,u+24,26,26);b.box(ar-13,u+24,26,26);b.box(ar-12,u+25,24,24)if i==1 then b.g:polyline({ar-7,u+37,ar-2,u+43,ar+8,u+30});b.g:polyline({ar-7,u+38,ar-2,u+44,ar+8,u+31})elseif i==2 then for r=0,1 do b.line(ar-7+r,u+30,ar+7+r,u+44);b.line(ar+7+r,u+30,ar-7+r,u+44)end
else b.ink(ar-2,u+35,5,5)end
b.text(f-38,u+54,A(bD[l][d]),76,13,true)b.hit(f-38,u-32,76,54,I(function()a.pr,a.pk=l,d end),'part '..l..d)b.hit(ar-22,u+22,44,34,I(function()n.motor.look(a,l,d)end),'look '..l..d)end
end
b.oy=af
b.wrap(a.msg or n.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and c('Ğ—: ')..b.lower(A(bD[a.pr][a.pk]))..c(' Â· 8 ')or c('Ğ§ZfpOFYSC&UM'),I(function()if a.pr then n.motor.swap(a)end end))b.btn(8,582,464,68,c('ØÅBs2 '),I(function()n.motor.start(a)end))
end
local ad={}b.Fix=ad
local bE={wheel={{'Ğ¥ÈLFBà&pGMHıyÍED@.'},{'ıyÍEEÒE İHøAÁ]YÄ×ûVü.'}},motor={{'ĞœZ TÌ BpyMFÃLO Ö.'},{'ÀX TLZR+ÌÈFBDME×å=W.'}}}
function ad.breakdown(a,a5)a.broken=a5 or(o(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..A(bE[a.broken][o(2)])end
local function cO()local e=b.person;local s=H(ap.craftLevel(e,6),ap.craftLevel(e,19));return s>=35 and 1 or s>=12 and 2 or 3 end
ad.level=cO
function ad.begin(a5,du,ah,dz)if B.cur and not B.cur.stars then B.kept=B.cur end
B.cur=nil
local F={id=du,lv=cO(),back=ah,hard=1};for d,x in pairs(dz or{})do F[d]=x end
return B.gig(a5,F)end
function ad.price(a,ah)local D=b.Jobs.current;local x=ah=='way'and bg.getVehicle(a.v);return x and bg.fixCost(x)or H(2,ab((D and D.weeklyPay or 30)*0.12))end
local function cF(a,ah,v)if ah=='run'then b.Runs.lose(a,v)else b.Way.apply(a,{t=v})end end
function ad.self(a,ah)if a.tried then return false end;return z.tx(function()a.msg=nil;return ad.begin(a.broken,'fix_'..ah,ah)end)end
function ad.hire(a,ah)
local s=ad.price(a,ah)if b.person.cash<s then b.err=c('ĞœDN ÆK')..b.dollars(s)..c('H÷ZERrU.');return false end
return z.tx(function()b.person.cash=b.person.cash-s;cF(a,ah,50);a.broken,a.tried=nil,nil;a.msg=c('ĞœDN íMFÌFDÌ XÛJHşhB AZFÃM åÕ.');return true end)
end
function ad.wait(a,ah)return z.tx(function()if ah=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else cF(a,ah,150)end
a.broken,a.tried=nil,nil;a.msg=c('Ğ§NÜ ArÓO]áAEM PwrõáHş= jF È[FÃLÏUCuõÿ.');return true
end)end
function ad.panel(a,g,ah)if a.tried then g=b.wrap(c('÷BjJ@ÄHúäÁëàDN.'),g,444,22,2)+4 end
local aX=560
if not a.tried then b.btn(8,aX,464,56,a.broken=='wheel'and c('÷OIWÍEÏ')or c('Ğ˜ËLÈqÏ'),function()ad.self(a,ah)end)end
b.btn(8,aX+62,464,56,c('öËàDNAs50 F')..b.dollars(ad.price(a,ah)),function()ad.hire(a,ah)end)b.btn(8,aX+124,464,56,c('Ğ–ËLV^LÏÿBs2,5 '),function()ad.wait(a,ah)end)
end
function ad.service(x)local e,s=b.person,bg.fixCost(x)if x.cond>=9 then b.err=c('Ğ§OI=ód.');return false end
if e.cash<s then b.err=c('ø ')..b.dollars(s)..'.';return false end
return z.tx(function()e.cash=e.cash-s;x.cond=aa(10,x.cond+4);bg.syncHere();b.err=c('ÚOÓH÷ÁKÓ=CÄìLÈÏ.');return true end)
end
function ad.garage(x)local e=b.person
if x.cond>=9 then b.err=c('Ğ§OI=ód.');return false end
if ad.day==M()then b.err=c('÷XRfğCMBL àV.');return false end
if e.energy<22 then b.err=c('øğ×22 XGD.');return false end
if not b.Week.spend(120)then return false end
return z.tx(function()ad.day=M();e.energy=e.energy-12;return ad.begin(x.kind=='car'and o(3)>1 and'motor'or'wheel','fix_home','transit',{v=x.id})end)end
U.NAMES.fix_run,U.NAMES.fix_way,U.NAMES.fix_home={'ø '},{'ø '},{'÷[BzT'}
local function bX(R)if R>0 then ap.gainCraft(b.person,6,R);return ap.craftName(6)..' +'..R..'. 'end;return''end
local bC={40,35,25,15}function U.ENDS.fix_run(a,R)local l=b.Runs.cur;if not l then return''end
b.Runs.lose(l,bC[R+1]);l.msg=nil
if R>0 then l.broken,l.tried=nil,nil;return bX(R)..c('Ğ£ : ')..bC[R+1]..'.'end
l.tried=1;return c('øğh àDNFAÛNÁKh.')end
function U.ENDS.fix_way(a,R)
local l=b.Way.cur;if not l then return''end
b.Way.apply(l,{t=bC[R+1],e=-5});l.msg=nil
if R>0 then l.broken,l.tried=nil,nil;return bX(R)..c('Ğ£ : ')..bC[R+1]..'.'end
l.tried=1;return c('øğh àDNFAÛNÁKh.')
end
function U.ENDS.fix_home(a,R,F)local x=bg.getVehicle(F.v);if not x then return''end
local s=({-1,2,4,6})[R+1];x.cond=P(x.cond+s,1,10);bg.syncHere()return R==0 and c('÷MEğHĞ¢òIZEZNÄ.')or bX(R)..c('÷îO*')..x.cond..'/10.'
end
B.ROLE[34],B.ROLE[31],B.ROLE[110],B.ROLE[32],B.ROLE[33],B.ROLE[85]='motor','load','load','wheel','wheel','wheel'B.BY[17]='wire'B.CALL.wire={'ö V[]+CVFA@ùfğCÑŠMBBNKÊLBtzT.'}
B.CALL.wheel={'ıyÍE&ÖXFÇrNÜ áFBLKÆR.'}B.CALL.motor={'Ğœ&ÇZAySHşÇZ LìU.'}
B.THANKS.wire={'ö +FCfÌBÆXFE L BJqjòdPH÷uBXKiU.'}B.THANKS.wheel={'Ğ¨Ñ„ÁFWZGRfä@BWÍFíM TQFÃ×ÿÁ zÈ.'}
B.THANKS.motor={'ĞœZFWZİRfLÓFòIpXSëKÕHö]òuMBíÔBqàÊ.'}U.GAME.wire,U.GAME.wheel,U.GAME.motor={'ÑoÍT~ù'},{''},{''}
U.JOB[#U.JOB+1]={'shed',{'ÀGÅBÔtJ'},{'Ğ¥ÛSëVFWGAÑoÅe.'},'wire',150,12,1.1,17,nil,nil,nil,1895}U.JOB[#U.JOB+1]={'flat',{'ıyÍEqÖÉ'},{'÷eY~à&îSF=ÅANKÑ„Y.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
U.JOB[#U.JOB+1]={'tractor',{'úæJZ'},{'÷ZKRÍÉHö TjğC@B=+FÆ@BjU.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
z.reg('repair',{reset=function()ad.day=nil end})
end
do
local b=z.V
local V,aa,H,ab,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c,B,k,aN,aD=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local n,X,I,o=B.G,B.finish,B.act,b.Scene.dice
local U,bc=b.Gigs,b.EduLaw
local function A(x)return c(x[1],x[2])end
local a0={{{'Ğ¤Á ı'},false,52,1,{'Ğ£Á rÈÿBßOwÊHÀßOwGÒFÍKTwÁ.'},{
{{'ş'},{'öÎ Võ ÙåFAtÙC.'},{'Ğ¢^Võ ÛO jİqEJ.'}},{{'÷åÿwUMÊ'},{'ÀoV@ WZH÷JMFNqBDMV.'},{'Ğ‘GqjíÁrzdFt.'}},
{{'÷'},{'ö JCîKZ-ÃL ÆDÁ^BÅS.'},{'ÀX ÆDÁéJCWXHĞ¯ AYİM.'}},
{{'÷'},{'ıy~KÈÿBuÁKwç[GÙ.'},{'ıy~WáUëqğRGFNÜ Óù.'}}}},{{'ı Ğœõ'},true,44,2,{'ÀGÕMASP]@Uf&W=ù UHı=ù UAjñîŞFhBjïÌÊ.'},{
{{'ÚåQP'},{'ö A@UAtNHöKO.'},{'Ğ‘@UfÆÕMAhÿ&ÒC&dÈ.'}},{{'Ğ¢Ñ„'},{'ØT &@UfLÄÛÁ zW.'},{'ØTM ğYFQ@ Põ.'}},
{{'ıù '},{'öÊR=ÁÛ&zd^hILCÆÕ.'},{'øAÁ ÁCÍIX XBBCCA+ÊJ.'}},{{'Ğ'},{'ú&JMAqh~+Ìõ Q.'},{'öÍIZKN &L@AEVFÃWùAjU.'}}}},
{{'÷Á ş'},false,29,2,{'Ğ£M Je^BJÁ GtE+àFEÏçLÑŠÜÕ.'},{{{'ödV[Q'},{'Ğ£Yõ d*ÛÿÁ LÊX@ Aõ.'},{'Ğ£ ZçAGÕHĞ­ZKÇUërGO.'}},
{{'À'},{'şÁ EEåOHĞ›ùEpLOÊ.'},{'öÁ zdFÛPHĞ­ZKUIjU.'}},{{'Ğ¤'},{'øAYV]JeCYBçÑ„Jå.'},{'Ğ¤JìrJe~q&BJNAPT.'}},
{{'Ğ‘Ñ„ù '},{'úRÍIN eDMŞFÃJe^ÆÿCP.'},{'şEpİ~Î qh~BÊM EWT.'}}}},
{{'ö Ğ¢'},true,61,1,{'ÀXOA&ÒäCWÙ-ó&[HĞ–õBpU@ENÜ =Îõ.'},{{{'Ğ¥ìóY'},{'Ğœ^WKieUë&Ğ¦pHĞ­ZKieUë&.'},{'ıiFTUŞFÁ-ÙBÏHúÛLÎ KÊÒ.'}},
{{'÷ZGRäê'},{'ú&[ArXV^WVFÒArzd.'},{'ıq~Æï@HĞ¢]EpO.'}},{{'ö'},{'Ğ£ WA&ÒäC=KJAóY.'},{'Ğ¨J]&ÅHÀGDEWALÓ.'}},
{{'ĞœMwruhù'},{'Ğ‘ìTMAW*ûĞ¢NFä=IPêü.'},{'ıZth éTHúÛM ju=ù.'}}}},
{{'Ğ Ğ ù'},false,38,3,{'ÀX ÖDhÌõ ÊåFZfLæDJåH÷dPABñu.'},{{{'÷J[^h'},{'÷qÛ[@ AB~ELJ.'},{'÷JìW@ItÆÈ]ÍùFÛp ÆS.'}},
{{'À'},{'ØdPItÁ Ê JH÷EÙwjU.'},{'øMIrÆXêHĞ¯ LTM F×&dP.'}},
{{'÷u-Ê[O'},{'øTÌjR=r ÊBõÏCÇÈ.'},{'úRÙÿ@  ~Ï^FA[^jP.'}},
{{'Ğ‘@Ô&LÜ'},{'Ğ‘@Ôåh pJ=FtXÛW=ù.'},{'ÀE@UqÛézd]dèCÍIh.'}}}},{{'Ğ¯ ö'},false,24,3,{'úJ@ TqùTHıÈfÇ+MBJSPF×MFEíÒ.'},{
{{'ı'},{'ĞœìLÊHĞ­ÃFBVrZK.'},{'Ğ“JSPI HĞ­ZKÅSëJ[.'}},
{{'÷'},{'Ğ¯ NM çAzTHĞ TtDMëqhFLXS.'},{'Ğ TtDMëqhHĞ•qÛM.'}},
{{'Ğ¥ìWQ'},{'ØQ@ ALXAòÁFÍIPõ.'},{'öÍIN Û qh~LF~îA+.'}},{{'Ú^Ñ„êJ'},{'ÚZU*ûĞ¢FĞ¯Fü.'},{'ÚZU*ûĞ‘DÇFĞ“oü.'}}}},
{{'ú Ğ—'},true,35,2,{'Ğ›@AdGÛVRX^LR+]ÑÓJHĞ“GjD[MBô~ÇJV.'},{{{'Ğ'},{'÷ &JAqh~T.'},{'Ğ¢Jf&JAqhF+GCBYîÿ.'}},
{{'Ğ‘'},{'ö@ eùËÈHĞ‘yUIòÅMFtU.'},{'Ğœj&Å×TM*ûĞ­ÃGFSCRJü.'}},
{{'Ğ­'},{'øAÑU*ûúKôdHĞ˜ KÑZçZü.'},{'øAÑUCPWF×ÅV*û÷Gü.'}},{{'Àÿù'},{'ĞœfJÓMBL ÍOHĞ ùKÿMë&V.'},{'Ğ­ÓR@ Á ^ÁFÛBM rTñ.'}}}},
{{'Ğ˜ Ğ“'},false,47,1,{'Ğ¢BXAÒÕM ô~AdèêCá*[OéWÈWFWAàUŞ.'},{{{'Ğ—'},{'öNÁìDÁAL çÏy.'},{'ĞœyIq=çKoêFWÈW KBBÁ.'}},
{{'úLÕ^O'},{'Ğ¯RÎ ç&=HúÛàÌ BÆ@ ßHĞ‘Eo.'},{'øAj Pwrİ^G+.'}},
{{'Ğ– '},{'ÀXÄIdFÇ~õ.'},{'ÀEMéCBÛMéyOù.'}},{{'Ğ§ÿ'},{'úÛíV@ DPBBÆ@ ûpü.'},{'Ğ§fÈMÄIHĞ¯ +ÊMFàAqÑJ.'}}}},
}B.CASES=a0
local db={{'şAGCU^BìrJGHãCwqjíMëOÃtè.'},{'Ğ£ÿN ğC[Å@FÕCrGd.'},{'öÍIdè LÄM ÄErÆ^EOOHĞ•DIX&Ê.'}}
local c0={{'Ğ­ÃğCU^JHÀGCAÎAKÍIFtCLZÿ.'},{'ÚDJÕ~DMIÜ O GtBÜRNéõ.'},{'øA+ÆCÄHÀGZW LïÕU*ÄIGW.'}}
local da={{'úY~FÖÉ^+éÊFÖÉ^W.'}}local ch={{'úDæruÇO'},{'Ğ¨Ñ„'},{'Ğ˜JSPÉCJi'},{'Ğ¢õ'}}
local cY={{'ÚZÔÈEtÈEBioKÏ.'},{'úUŞF×BtÁ]jeUŞ.'},{'şÖÔPFBPIXSŞ.'}}
local c3={{'ÀÙÔhFLZ]áFLZ]M Õ.'},{'ıJ=ÔBÆKXHĞ¢U^äT.'},{'özRLYUFZFÖDhVFî V.'}}
local c9={{'Ğ‘àqLÎM*NOAÿÁ Ì.'},{'øîÿHÀQFQFVCßVFÁ &Å.'}}local dc={['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
n.judge={name={'÷VCpuO'},at={438,64}}aN.add('judge',n.judge.name,{'Ğ SFVh BPFBYYæLXÿCYTpO.'},{'Ğ¥XthFó]UŞHöËUP~îKXFYË&=ç[ÆBZH÷uBUï ÅIù*ÍBYÕSFBÖõŞHÀÙ~àAJTÔÖ ÖîßPDe.'},
{'ØWÛñUÔÖVCYTpOH÷áõÿCÖîßPDAÎõKç&DhIóFiáõÿC&DhIDGHúSŞRRjğCôd.'})
function n.judge.new(a,Y)a.n=o(#a0);if B.lastCase==a.n then a.n=a.n%#a0+1 end;B.lastCase=a.n
a.g=o(100)<=55 and 1 or 0
a.lie,a.s={},{}local bZ=Y==1 and 1 or Y==2 and o(2)or 2
while bZ>0 do local d=o(4);if not a.lie[d]then a.lie[d]=1;bZ=bZ-1 end end
for d=1,4 do a.lie[d]=a.lie[d]or 0;a.s[d]=0 end;a.s[5]=0
a.cir=o(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=o(3);a.left=6;a.lv=Y;a.r=o(3)a.eye=o(100)<=20+aD.s(6)*7 and 1 or 0
end
function n.judge.right(a)return P(1+a0[a.n][4]+a.cir,1,4)end
function n.judge.ask(a,d)if a.s[d]>=(d==5 and 1 or 2)then return end
if a.left<=0 then b.err=c('öÇRÈ*LAÇQ.');return end
a.s[d]=a.s[d]+1;a.left=a.left-1
end
function n.judge.rule(a,x)if x==9 then X(1,c('şPEïÌB+QPõH÷+QPIïÌ q&MqB+Ì.'));return end
local J=x>0 and math.abs(x-n.judge.right(a))or 0
if a.g==1 and x==0 then X(0,c('úD@BVVdHöóG]ÛíMR]ùUFBÑÃğCôd.'))
elseif a.g==0 and x>0 then X(0,c('ú@B=VVdHĞ§NÜ =Îõ YÁëYîÿFAÄEKôBíEJ.'))elseif x==0 then X(3,c('øVhHĞ§Pw+çÄM åFi~&Aq=çtzT.'))
else X(J==0 and 3 or J==1 and 2 or 1,J==0 and c('öVhFBYTpOCENHĞ—M yADMFÕCFÃM.')or x>n.judge.right(a)and c('öVhF×fLd@ÄHö UCYKûPÜY~zTü.')or c('öVhF×iÎMëWHÀXÌ DVJÑ„D.'))end
end
local function co(j,g,b2)b.box(8,g,104,118);b.Face.who(10,g+2,1,{name=A(j[1]),fem=j[2],age=j[3]},b2)b.bold(122,g+2,A(j[1]),300,21)end
function n.judge.draw(a,g)local j=a0[a.n]co(j,72,2)b.wrapAt(A(j[5]),122,102,346,22,4)if a.vote then
b.wrap(c('ØWÛÖ×ñUU*')..b.lower(A(ch[1+j[4]]))..'. '..(a.s[5]>0 and(a.cir<0 and c('úîßPDAáõ.')or a.cir>0 and c('úîßPDAiáõ.')or c('úÖ ÖîßPDtU.'))or c('úîßPDRfjM.')),200,444,24,3)
b.btn(8,280,464,58,c('ø'),I(function()n.judge.rule(a,0)end))b.text(16,348,c('ö:'),448,19)for d=1,4 do b.btn(8,374+(d-1)*56,464,50,A(ch[d]),I(function()n.judge.rule(a,d)end))end
b.btn(8,602,228,50,c('øA++eO'),I(function()n.judge.rule(a,9)end))
b.btn(244,602,228,50,c('Ğ•ÿÁ '),I(function()a.vote=nil end))return
end
local L=198
for d=1,5 do
local i,h=a.s[d],j[6][d]local bM=dc[a.n..':'..d]b.card(8,L,464,72,(i==0 or i==1 and d<5)and I(function()n.judge.ask(a,d)end)or nil)
if d==5 then
b.bold(18,L+6,c('÷JìÖ ÖîßPDe'),330,18)b.wrapAt(i==0 and c('ÀGSËs1 X')or A((a.cir<0 and db or a.cir>0 and c0 or da)[a.cir==0 and 1 or a.ct]),18,L+29,444,20,2)else
b.bold(18,L+6,A(h[1]),300,18)
if i==0 then b.wrapAt(bM and c('Ğ˜æs1 X')or c('öËs1 X'),18,L+29,444,20,2)elseif i==1 then
b.wrapAt(A(h[(a.g==1)==(a.lie[d]==0)and 2 or 3]),18,L+29,444,20,2)b.text(306,L+7,a.eye==1 and a.lie[d]==1 and not bM and c('iXKÊAsYQ')or bM and c('Æïæs1 X')or c('YËs1 X'),156,14,true)
else
b.text(306,L+7,(a.g==1)==(a.lie[d]==0)and c('d[S:RVh')or c('d[S*=Vh'),156,14,true)b.wrapAt(bM and A(c9[a.lie[d]==1 and 1 or 2])or A((a.lie[d]==1 and c3 or cY)[(a.r+d)%3+1]),18,L+29,444,20,2)
end
end
L=L+76
end
b.bold(16,584,c('Ğ¥: ')..a.left,110,20)b.text(126,586,a.lv==1 and c('ÁKZ-ÃXÛ Uï')or a.lv==2 and c('KXÛ@B[C Uï')or c('K[C Uï'),340,17)
b.btn(8,612,464,52,c('ö=DBíd['),I(function()a.vote=1 end))end
local bb={{1,{'÷UPIÎRÁ  YHúVFJÕFÒXK&zõ Óù.'}},
{1,{'÷UPOùAMAdÈHú&KÒ]FAîAJe.'}},{1,{'÷ZG ÁŞFÃjMHÀGZW ñäh rçÈFLCY.'}},
{1,{'÷uRÎ LÏçVõFB=HĞ›ÉéqVIjÖÿM.'}},{1,{'Ğ˜[wpLO ÓùHúÛpLYÔôFÃ+h qh.'}},
{2,{'øAÅCYBòQqrOùMBLÏd.'}},{2,{'øTÌjL^å@RNÁåFwBÑ„Y.'}},
{2,{'ÚCdëL^B~jÒX@  +à.'}},{2,{'ö TàjM ÊÛÕOFYoñeÉ^Kzê.'}},
{2,{'øA+ÆCL^efYM JVCÇ.'}},{3,{'ÀX^íYÁ:R  BXÈHØWÛXÛRô.'}},
{3,{'şFLRNÌëAÖW^BLZqLMŞHĞ­ÃOóçjhU.'}},{3,{'÷~LÏçÊÔtU]HÀGqjÖJÿËOàO.'}},
{3,{'ÀX^ÆKÆDSHú=OCÆÿËjLVÏóV.'}},{3,{'ÀXÏRôYùËÔBAHĞ—YSFG.'}},
{4,{'ö WCL^L@ [qALuO.'}},{4,{'ş~LÏçJéTfFd[ßFÒİM.'}},{4,{'ÀX^jõKòHşPCÒX.'}},
{4,{'ÀGRÌI&ÑBHĞ§ÅÉCõBÙê jVŞ.'}},{4,{'ö ÑZ]dèCÓW]VçÅOFBZ-Ã+h iUS.'}},
}B.CLAIM=bb
local bE={{'şÆæUP'},{'úÑŠOIL-Æî'},{'úJSëwNù'},{'ÀGÅ*wÎqjiVSŞ'}}local c6={{'÷UPIÙUŞéÓùFY BÖDhV]O.'},{'úÑŠ=OCÙWCÆîFÃÖOPIpÄM çô.'},{'Ğ¢U^íŞÉ^+DM QFuÏ^LÆ@ qUd.'},{'÷~ñÊ@ŞHúOPIP EDÊ.'}}
local c5={{'÷UPITMëÁCeHĞ—M ÑÃpU@.'},{'Ğ§]+CfÖÑŠÓFRV=CM.'},{'ÀoŞÉCLiPB&áHúVÇhV.'},{'ÀGÅ iÈÁH÷~LÆ@ jU.'}}
local c2={{'ÀoŞÉCôX~+ZÉ*õßFWAÈK&È.'},{'ÀoŞÉCôX~ÇÍhOê*õKVCÖÑŠ=O.'},{'ÀoŞÉCôX~ê*LÈ&íARÌT.'},{'ÀoŞÉCôX~ZGßŞ*õßFWAiôTõKÓ=.'}}
n.plead={name={'Ğ  ÿ'},at={438,64}}aN.add('plead',n.plead.name,{'Ğ£uæi~fôIíŞÉ  YùQ.'},{'úOPIíuÁKßI+XHøATRNSCiU*ÊçUP~+ÆSFL+SPÌõRÿIÖÑŠOF&ÅWCiUCEPF&LîG=CÆÅHöNÉ^iÔíXK íŞÉF=ïÉ^XKXVdHúÛJ Ï×LñÿQŞ*A=ïÉ iUAi.'},
{'Ğ£ íŞÉ [RåFÛYÄÛï*õ^iUFÍBïhFíXKGHşÍßIdÈñtByCÑÃÅÿ~Lu.'})
function n.plead.new(a,Y)a.c,a.j,a.i,a.like,a.n={},4-Y,1,o(4),o(#a0)local a9,bW={},{}while#a.c<5 do local d=o(#bb);local v=bb[d][1];if not a9[d]and(bW[v]or 0)<2 then a9[d]=1;bW[v]=(bW[v]or 0)+1;a.c[#a.c+1]=d end end
end
function n.plead.reply(a,d)local cN=bb[a.c[a.i]][1]==d
local s=cN and(d==a.like and 3 or 2)or(o(100)<=aD.s(5)*5 and 0 or-1)a.j=P(a.j+s,0,12);a.msg=A((cN and c6 or c5)[d]);a.i=a.i+1;a.two=nil
if a.i>5 then
local h=a.j
X(h>=10 and 3 or h>=7 and 2 or h>=5 and 1 or 0,a.msg..' '..c('Ğ—AeríŞÉ*')..h..'. '..(h>=7 and c('øCVh! Ğ—M SF~ÿÔyZ.')or h>=5 and c('öVhF×pğeÔOO.')or c('öVhHöf+çÖJBà.')))
end
end
function n.plead.confer(a)if a.ask then return end
local v,aI=bb[a.c[a.i]][1],{}for d=1,4 do if d~=v then aI[#aI+1]=d end end
table.remove(aI,o(3));a.ask=1;a.two={aI[1],aI[2]}end
function n.plead.draw(a,g)local j=a0[a.n]co(j,72,a.j>=7 and 1 or a.j>=4 and 2 or 3)
b.wrapAt(A(c2[a.like]),122,102,346,21,4)k.show('jury'..a.j,8,210,471,304,function()k.solid(8,297,463,5)for d=1,12 do
local f,u=48+(d-1)%6*76,d<=6 and 263 or 232;if d>6 then f=f+20 end
local cx=d<=a.j
if d<=6 then k.box(f-30,283,60,14)end
k.ball(f,u,13,cx and 1 or 2)
k.shape({f-20,u+34,f-15,u+17,f+15,u+17,f+20,u+34},cx and 1 or 2)end
end)b.text(16,302,c('Ğ— : ')..a.j..c('  12FÌ×ô')..c(' Â·  ')..aa(5,a.i)..c('  5'),448,18)local L=328
if a.msg then L=b.wrap(a.msg,L,444,21,2)+6 end
b.bold(16,L,c('ú:'),300,18)b.wrap(A(bb[a.c[aa(5,a.i)]][2]),L+24,444,23,3)for d=1,4 do
local dB=a.two and(a.two[1]==d or a.two[2]==d)local G=470+(d-1)*38
if dB then b.text(20,G+7,A(bE[d])..c('*jLÏU'),440,17)else b.btn(8,G,464,35,A(bE[d]),I(function()n.plead.reply(a,d)end))end
end
if not a.ask then b.btn(8,626,464,38,c('ÚñÿQërLpÿSÉ]sXÛJ'),I(function()n.plead.confer(a)end))end
end
B.ROLE[18],B.ROLE[114],B.ROLE[115],B.ROLE[19]='plead','plead','judge','judge'B.CALL.judge={'şPE&ôX*UCUPFBZ-Ã O íÁHĞ—M ğCLÈFÑ„ÔZ.'}
B.CALL.plead={'ÀoŞÉCğCPFLpÿSÉ^NKerAzTHúOPIZKTJÕ.'}B.THANKS.judge={'øAÓùCe]LÈOÄIÖ*BZFWçf@FBZFWçUHĞ“[ßFÒEJuÓ[.'}
B.THANKS.plead={'ö ^LpÿSÉ^iİ ÊqBYM GR]=HÀG rTî.'}U.GAME.judge,U.GAME.plead={''},{'ÿ'}
U.JOB[#U.JOB+1]={'jury',{'ÀoŞÉ^&XÛh'},{'úYùËPwğCñÊÉHöfYùQFBerKwÖu.'},'judge',180,8,0.7,14}
U.NAMES.own_case={'öCÖDhVCÎ'}function U.ENDS.own_case(a,R)local a6=bc.legalCase;if not a6 then return''end
a6.speech=({-6,6,16,26})[R+1]return R==0 and c('÷~pÄM ûYäeÔ&[Áü BLNÌ.')or c('Ğ IíÖÿ@BwÎHú&LÏÔthIÕ.')
end
function bc.defend()local a6=bc.legalCase
if not a6 or a6.speech then return false end
if b.person.energy<20 then b.err=c('øğ×20 XGD.');return false end
if not b.Week.spend(120)then return false end
return z.tx(function()b.person.energy=b.person.energy-10;return B.gig('plead',{id='own_case',lv=a6.prisonDays>30 and 3 or a6.prisonDays>10 and 2 or 1,back='law',hard=1})end)
end
z.reg('court',{reset=function()B.lastCase=nil end})
end
do
local b=z.V
local V,aa,H,ab,P,at=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local c,B,k,aN,aD,T=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local n,X,I,o=B.G,B.finish,B.act,T.dice
local y,ap,U,aj,bc=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function A(x)return c(x[1],x[2])end
local function M()return b.elapsed or 0 end
local E,t={},{}b.Army,b.Maim=E,t
local ax={arm={{'øÔzê'},{'÷@ABÈWDIhC&2HĞ¢ÁÊ~JiABzIpİFLì=KÆp.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›WDIBÒVÓ[DIhHĞ¨R[CPFrÆÜ]ó.'},{{3,2},{2,1}}},eye={{'øÔÊp'},{'öíßChC&2HöXSP]BtDG^j[.'},{{6,2}}},
blind={{'÷'},{'öíßChC&4HãiAZEÙFCõKBd[ß*WÊFJFPÑ„FTFJeH÷ÏqAzIP.'},{{6,4}}},
}t.KIND=ax
for d,J in pairs(ax)do b.Story.TRAITS[d]={J[1],J[2]}end
function t.has(e,d)local v=e and e.traits;return v and v[d]or nil end
function t.any(e)for d in pairs(ax)do if t.has(e,d)then return true end end return false end
function t.give(e,d,aY,dN)local v=e.traits
if d=='eye'and v.eye then d='blind'end
if d=='deaf'or d=='shell'or d=='lame'then v[d]=v[d]or true
else
if v[d]then return nil end
v[d]=1
for C,j in ipairs(ax[d][3])do e.stats[j[1]]=H(1,e.stats[j[1]]-j[2])end
end
e.health=H(8,e.health-15);e.mood=P((e.mood or 60)-25,0,100);e.stress=P((e.stress or 0)+25,0,100)
if dN then e.pension=H(e.pension or 0,ab((b.Civic.meanWeeklyWage(y.Cities()[y.S(b.hero)or e.startCid or 1])or 20)*0.35))end
local i=(aY and aY..' 'or'')..A(b.Story.TRAITS[d][1])..c('*ÑÃYôÕ.')aj.add(i,true);b.log(c('Ğ£'),i)
local D=b.Jobs.current
if D and not E.f then local ak=t.unfit(e,D.roleId,D.craftId,D.load);if ak then b.Jobs.quit();i=i..' '..c('÷ JZ^íÈIÆDSŞ.')end end
if not E.f then T.push('maimed',{n=i})end
return i
end
local cX={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function t.unfit(e,aK,bh,b_)local bF,bY,cv,cq=t.has(e,'arm'),t.has(e,'leg'),t.has(e,'eye'),t.has(e,'blind')if cq and not(cX[aK]or bh==25 or bh==13 or bh==16 or bh==15)then return c('ÌfÊp')end
if cv and(bh==19 or aK==60)then return c('rXO]Ê]AzIjõ')end
if bF and(aK==14 or aK==15 or aK==72 or aK==50)then return c('ÌfÖCzê')end
if bF==1 and((b_ or 1)>=2 or bh==19 or aK==60)then return c('Ü ÆÜArÑ]jJSŞ')end
if bY==1 and(b_ or 1)>=2 then return c('Ü ÆÜAÍIhI&V jÆîß')end
if(bF or bY)and(b_ or 1)>=3 then return c('ÓW]P')end
if(bF or bY or cv or cq)and aK and aK>=116 and aK<=118 then return c('tDG^jN')end
end
function t.noWheel(e)return t.has(e,'blind')and c('öfjSC+GHĞ•DI@UFLBBz.')or t.has(e,'arm')==1 and c('úV^zW^zIjNQHøğh ÆÜ.')or nil end
function t.step(e)return(t.has(e,'leg')==2 and 1.3 or t.has(e,'leg')and 2 or 1)*(t.has(e,'blind')and 1.4 or 1)end
function t.price()return H(12,ab((b.Civic.meanWeeklyWage(y.Cities()[y.S(b.hero)or 1])or 20)*1.6))end
function t.aid(d)local e,s=b.person,t.price()
local a3=e.vet and true
if not a3 and e.cash<s then b.err=c('ø ')..b.dollars(s)..'.';return false end
if not b.Week.spend(180)then return false end
return z.tx(function()if not a3 then e.cash=e.cash-s end
e.traits[d]=2;for C,j in ipairs(ax[d][3])do e.stats[j[1]]=aa(10,e.stats[j[1]]+1)end
b.Body.msg=d=='arm'and c('ÀGÜ oKB+GeUëAzqòÒHÀoÒUCA=Îõ.')or c('ÀGÜ DKEÏî[^GCLHĞ—QEfÁC.')
return true
end)end
function t.sight()local e,s=b.person,t.price()*2
if e.cash<s then b.err=c('ø ')..b.dollars(s)..'.';return false end
if not b.Week.spend(300)then return false end
return z.tx(function()e.cash=e.cash-s
if o(100)<=(b.year>=1970 and 93 or 75)then e.traits.blind,e.cat=nil,nil;e.stats[6]=aa(10,e.stats[6]+3);b.Body.msg=c('ÚqÓHÀN[FÃfÎF-ÃBBìY O.');aj.add(c('Ğ—ÇOCïÌÈ.'),true)
else b.Body.msg=c('øCLÏÈHöJ +ç zBByM.')end
return true
end)end
function t.rows(e,g)for C,d in ipairs({'arm','leg'})do if t.has(e,d)==1 then
b.btn(8,g,464,52,(d=='arm'and c('ÀGÜ zBs')or c('ÀGÜ VBs'))..(e.vet and c('UJqÍQV')or b.dollars(t.price())),function()t.aid(d)end);g=g+58
end end
if t.has(e,'blind')and e.cat and b.year>=1950 then b.btn(8,g,464,52,c('úJù~&Êp s')..b.dollars(t.price()*2),t.sight);g=g+58 end
return g
end
T.add({maimed={big=true,must=true,t={'ş '},x={'{n} ÀNõ =ÎõRCd[KÁLZFTwÃfSHÚZ]Y+uÔBFBe.'},o={
{{'Ğ£SŞRôqpV['},{mood=8,stress=-8,energy=-12},{'øAU^hIfpMBÌGHøAÍß^ğ.'}},{{'øBÙê CBLd[S'},{mood=14,stress=-14},{'Ğ˜ TMIùPCTÑ„HĞ¨KÙFÃ+GÒCJ=õ.'}},
{{'ØİIZİ'},{mood=-8,stress=6},{'Ğ§NÜ =Îõ ZfiİAñuTHĞ‘Ü DTFrL.'}}}},pension_first={t={'À'},x={'ÀoAàArÇ~Q:R]YYó&h~EõHö JÑ„CûíYü Z-ÃÒP JÒ]LNW*ûĞ XYü.'},o={{{'ãÄQŞ'},{mood=5},{'şhBKíXæTõ =Îõ.'}}}}})
local function ca(e)if not e.alive then return end
if e.pension then e.cash=e.cash+e.pension;if not e.pen1 then e.pen1=1;T.push('pension_first')end end
if b.noEvents then return end
if ap.age(e)>=60 and not e.traits.blind and b.Body.lot(0.045)then
e.cat=1;t.give(e,'blind',c('Ğœ P X AXFTwäGCNMFBXYfG]L.'))
end
E.week(e)end
local aM,aC,aO,W,ay,al=64,44,16,96,7,8
n.soldier={name={'À '},at={440,480}}aN.add('soldier',n.soldier.name,{'şBEJÍW^JBYïHĞ›CÒ]BjtXVå.'},
{'Ğ—AXRfÎUC &ñuõõ UåHĞ¨oW^LTpVFåAÔæÁKtÑZ]XFzd]ióVFåAÁKYHöRGCBj+äõFY +äÁHĞ›ÁALDIz=HøSC&Á:RÓBLUKJQFMBÒDPFBÛ&X pySHøSC&J=Vç+FZfòQHÀG[ÈqÇKXÛX.'},
{'Ğ¢BJÉ:RRVŞKrLHĞ¢ÁÊ~J&ÏÔDQë&õ H÷ VZ^QìWáUŞ.'})local function av(f,g)return f+(g-1)*ay end
local function cK(a,f,g)for d,F in ipairs(a.ne)do if F[1]==f and g==1 and F[2]==1 then return d end end end
local function cJ(a,f,g)for d,m in ipairs(a.fr)do if m[1]==f and m[2]==g then return d end end end
function n.soldier.aim(a)a.aim,a.sh={},{}for d,F in ipairs(a.ne)do
if F[2]==1 then
if F[3]>0 then F[3]=F[3]-1
else
local bw,cT=a.x,a.y
if o(5)<=2 and#a.fr>0 then local m=a.fr[o(#a.fr)];if m[3]==1 then bw,cT=m[1],m[2]end end
if o(2)==1 then for g=2,al do a.aim[av(bw,g)]=d end;if a.lv>1 then local i=bw+(o(2)==1 and 1 or-1);if i>=1 and i<=ay then for g=2,al do a.aim[av(i,g)]=d end end end
else local l=P(cT-o(2)+1,2,al);for f=H(1,bw-2),aa(ay,bw+2)do a.aim[av(f,l)]=d end end
end
end
end
for C=1,a.lv do if o(3)>1 then local f,g=P(a.x+o(5)-3,1,ay),P(a.y+o(4)-3,2,al-1);a.sh[#a.sh+1]=av(f,g)end end
end
function n.soldier.new(a,Y)
a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=Y,{},{},{},2,17-Y,0,0,nil
for g=1,al do for f=1,ay do a.m[av(f,g)]=g>1 and g<al and(o(100)<=24 and 1 or o(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,al
local a3={1,2,3,4,5,6,7}for C=1,Y+1 do local d=o(#a3);a.ne[#a.ne+1]={table.remove(a3,d),1,0}end
for d=1,3 do a.fr[d]={({2,3,6})[d],al,1}end
n.soldier.aim(a)end
local function cV(a,aY)a.hit=a.hit+1
a.msg=aY
if a.hit>=3 then X(0,c('şMCfLOCZE=EB-ÃzBL T.'));return true end
end
local c1={{'úEHĞ¢NUIÏVF[ËZ.'},{'Ğ£Õ@EtHĞ¤AíALÈq&ô.'}}local function bl(a)
if a.stars then return end
local p=av(a.x,a.y)local cI=a.low
for C,i in ipairs(a.sh)do
if i==p and not a.stars then if o(100)<=(a.m[p]==1 and 55 or cI and 60 or 85)then if cV(a,c('÷Y Á +HĞ—RDMA]BPA&e.'))then return end end end
for C,m in ipairs(a.fr)do if m[3]==1 and av(m[1],m[2])==i and o(100)<=65 then m[3]=0 end end
if i>ay and i<=ay*(al-1)then a.m[i]=1 end
end
if a.aim[p]and a.m[p]~=1 and a.y<al then
if o(100)<=P((cI and 32 or 78)-(aD.s(3)-5)*4,10,92)then if cV(a,A(c1[aa(2,a.hit+1)]))then return end else a.msg=a.msg or c('ÀBÆB+Fry]NÍ.')end
end
for C,m in ipairs(a.fr)do if m[3]==1 and m[2]>1 then
local q=av(m[1],m[2])if a.aim[q]and a.m[q]~=1 and m[2]<al and o(100)<=45 then m[3]=0
else
local aB=m[2]-1
if aB==1 and cK(a,m[1],1)then
elseif not cJ(a,m[1],aB)and not(m[1]==a.x and aB==a.y)and o(10)<=(a.m[q]==1 and 5 or 8)and a.m[av(m[1],aB)]~=2 then m[2]=aB
elseif a.m[av(m[1],aB)]==2 and o(2)==1 then a.m[av(m[1],aB)]=0 end
end
end end
a.low=nil;a.t=a.t-1
if a.y==1 then
local aB=0;for C,m in ipairs(a.fr)do if m[3]==1 then aB=aB+1 end end
local s=(a.hit==0 and 2 or a.hit==1 and 1 or 0)+(aB>=2 and 1 or 0)+(a.sv>0 and 1 or 0)X(s>=3 and 3 or s>=1 and 2 or 1,c('Ğ¢JRÙHö =^YÄIáFÿÁ ÁFBÄE&ğ]HøAV Zeoÿ*')..aB..c('  3.'));return
end
if a.t<=0 then X(1,c('÷PHúCîGÉRNÌÄIÕFiåAYMFBÖCYMBÑÃ.'));return end
n.soldier.aim(a)end
function n.soldier.tap(a,f,g)
a.msg=nil
local F=cK(a,f,g)if F then
local j=a.ne[F]if H(at(f-a.x),at(g-a.y))<=2 and a.gr>0 then a.gr=a.gr-1
if o(100)<=70+aD.s(3)*3 then j[2]=0;for p,d in pairs(a.aim)do if d==F then a.aim[p]=nil end end;a.msg=c('Ğ“JQAAZVHÀÁKpyM YôÕ.')else a.msg=c('Ğ“JQAòPUPH÷VFTwÙ]@Ä.')end
elseif o(100)<=42+aD.s(6)*5 then j[3]=1;for p,d in pairs(a.aim)do if d==F then a.aim[p]=nil end end;a.msg=c('ÀÁwíÌŞHĞ¥X É.')else a.msg=c('ĞœÏHÀÁwLàM.')end
return bl(a)end
local m=cJ(a,f,g)if H(at(f-a.x),at(g-a.y))>1 then b.err=c('Ğ¢yE&ñuõõ Uå.');return end
if m then
if a.fr[m][3]==0 then a.fr[m][3]=1;a.sv=a.sv+1;a.msg=c('ÀNMHúÛTMFÃ+hR][.');return bl(a)end
b.err=c('Ğ¢ .');return
end
if f==a.x and g==a.y then a.low=1;return bl(a)end
if a.m[av(f,g)]==2 then a.m[av(f,g)]=0;a.msg=c('ÀG[ÈìÌABJÊ.');return bl(a)end
a.x,a.y=f,g;bl(a)
end
local function cz(f,g,bV,dm)if dm then b.ink(f-13,g+8,26,4);b.box(f-18,g+4,9,8);b.line(f-4,g-8,f+4,g-8);b.line(f,g-12,f,g-4);return end
local e={f-12,g-2,f-10,g-10,f-4,g-15,f+4,g-15,f+10,g-10,f+12,g-2,f-12,g-2}b.cut(f-12,g-15,24,32)if bV then b.ink(f-10,g-10,21,8);b.ink(f-5,g-14,11,4);b.ink(f-9,g+7,19,9)else b.box(f-9,g+7,19,9)end
b.g:polyline(e);b.box(f-6,g-2,13,9)end
function n.soldier.draw(a,g)local af=b.oy;b.oy=0
b.box(aO-2,W-2,aM*ay+4,aC*al+4);b.box(aO-3,W-3,aM*ay+6,aC*al+6)for d,L in ipairs({W+aC-7,W+aC*(al-1)+4})do
local e={};for j=0,14 do e[#e+1]=aO+j*32;e[#e+1]=L+(j%2)*4 end;b.g:polyline(e);for r=1,#e,2 do e[r+1]=e[r+1]+3 end;b.g:polyline(e)
end
for L=1,al do for f=1,ay do
local p=av(f,L);local O,x=aO+(f-0.5)*aM,W+V((L-0.5)*aC)if a.aim[p]and L<al then for j=0,5 do b.line(O-30+j*10,x+20,O-20+j*10,x-20)end end
if a.m[p]==1 then local e,l={},{};for j=0,10 do local q=j*0.6283;e[#e+1]=ab(O+math.cos(q)*25);e[#e+1]=ab(x+3+math.sin(q)*14);l[#l+1]=ab(O+math.cos(q)*17);l[#l+1]=ab(x+5+math.sin(q)*8)end;b.cut(O-17,x-6,34,18);b.g:polyline(e);b.g:polyline(l)
elseif a.m[p]==2 then for j=-1,1 do b.line(O+j*18-8,x-8,O+j*18+8,x+8);b.line(O+j*18+8,x-8,O+j*18-8,x+8)end;b.line(O-28,x,O+28,x)end
end end
for C,i in ipairs(a.sh)do local f,L=(i-1)%ay+1,V((i-1)/ay)+1;local O,x=aO+(f-0.5)*aM,W+V((L-0.5)*aC);for l=17,18 do local e={};for j=0,12 do e[#e+1]=ab(O+math.cos(j*0.5236)*l);e[#e+1]=ab(x+math.sin(j*0.5236)*l)end;b.g:polyline(e)end;b.ink(O-2,x-21,4,8);b.ink(O-2,x+14,4,8);b.ink(O-22,x-2,8,4);b.ink(O+14,x-2,8,4)end
for C,F in ipairs(a.ne)do local O,x=aO+(F[1]-0.5)*aM,W+aC/2
if F[2]==1 then b.ink(O-20,x-8,40,14);b.cut(O-12,x-3,24,4);b.ink(O-3,x+4,6,12);if F[3]>0 then b.cut(O-18,x-6,36,3)end else b.line(O-18,x-8,O+18,x+8);b.line(O+18,x-8,O-18,x+8)end
end
for C,m in ipairs(a.fr)do cz(aO+(m[1]-0.5)*aM,W+V((m[2]-0.5)*aC),false,m[3]==0)end
cz(aO+(a.x-0.5)*aM,W+V((a.y-0.5)*aC),true)for L=1,al do for f=1,ay do b.hit(aO+(f-1)*aM,W+(L-1)*aC,aM,aC,I(function()n.soldier.tap(a,f,L)end),f..':'..L)end end
b.oy=af
b.bold(16,446,c('Ğ : ')..a.hit..c('  3'),170,18);b.text(186,447,c('  ')..a.t..c(' sJYK')..a.gr,240,17)
b.wrap(a.msg or c('öéÁV^THĞ¨oT*õAôárKDPßHız*õAÁKY.'),474,410,23,3)b.btn(8,552,228,56,c('Ğ—'),I(function()a.msg=nil;a.low=1;bl(a)end))
b.btn(244,552,228,56,c('úLBYp'),I(function()X(0,c('öRNÌÄIt[õ JõHøÃOóçjTMFBÑÃEV.'))end))end
local bQ={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}n.command={name={'ı '},at={440,64}}aN.add('command',n.command.name,{'ÀGËÑ„GKi~éXV]ÅC@BiXÌIçwWùqÅç.'},
{'öJ YïFÒROHöNSCáîwBiÕeCíT*BthHĞ§ÄE&Ñ„ÊCÑÃQMÉFRJAÅEÄA[ÆFLì=KJuêHãuìLTÔB@FBCJ dZKÕFDPWHúGßëó*y]Bdè ÕõKeFrBÇìXFWfÿÁ X.'},
{'øõ íTfÄLõŞH÷JOeõë@fB=VçÕHĞ¢BAòÁ &XV]áDCÑÃÆİtBLuFBAYp JGHĞ—AT]QMV]ŞAP.'})
function n.command.plan(a)local au,aX
for d,i in ipairs(a.s)do i.hit=nil;local s=i.e-i.u-(i.p>0 and-1 or 0)-bQ[i.t][2]*0.5+o(3);if i.e>=2 and(not aX or s>aX)then au,aX=d,s end end
if au and(aX>=1 or o(3)>1)then a.s[au].hit=1 end
if a.lv==3 and o(2)==1 then local d=o(5);if a.s[d].e>=3 then a.s[d].hit=1 end end
end
function n.command.new(a,Y)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=Y,{},4,3,1,3,0,3,{}for d=1,5 do a.s[d]={u=2,e=2+(o(3)==1 and 1 or 0)-(o(4)==1 and 1 or 0),p=0,t=o(5)}end
for C=1,Y do local i=a.s[o(5)];i.e=i.e+1 end
a.er=1+Y
n.command.plan(a)
end
local c8={add=function(a,i)if a.r<1 then return c('Ğ ÜNtD.')end;if i.u>=6 then return c('Ğ‘yCÍIjLÅSŞ.')end;a.r=a.r-1;i.u=i.u+1 end,back=function(a,i)if i.u<1 then return c('Ğ—ÍIOWçU.')end;a.r=a.r+1;i.u=i.u-1;i.atk=nil end,
see=function(a,i)if i.see then return c('Ğ—ÍIğCiP.')end;i.see=1 end,gun=function(a,i)if a.gun<1 then return c('÷YfW@Ä.')end;a.gun=a.gun-1;i.e=H(0,i.e-1);i.fire=1;i.see=1 end,dig=function(a,i)if i.dig then return c('Ğ—ÍIğCWMÄ.')end;if i.u<1 then return c('Ğ—ÍIOWçU.')end;i.dig=1;i.atk=nil end,
atk=function(a,i)if i.atk then return c('ÀoT ğCiÕ.')end;if i.u<1 then return c('Ğ—ÍIOWçU.')end;i.atk=1 end,}function n.command.order(a,af)if a.o<1 then b.err=c('øAôX~íTtyCU*ÕC[T]V.');return end
local ak=c8[af](a,a.s[a.sel]);if ak then b.err=ak;return end
a.o=a.o-1
end
function n.command.night(a)local aE={}local function bt(d)return c('Ğ£áîw')..d..': 'end
local cG=ab((aD.s(4)-5)/3)for d,i in ipairs(a.s)do
local cC=bQ[i.t][2]if i.atk then
local q,J=i.u+o(3)-1+(i.fire and 1 or 0)+H(0,cG),i.e+(i.hit and 0 or cC)+o(3)-1
if i.e==0 or q>J then i.p=i.p+1;i.e=H(0,i.e-1);if i.e>0 and o(3)==1 then i.u=i.u-1;a.lost=a.lost+1 end;i.dig=nil;aE[#aE+1]=bt(d)..c('ÆÌÄ.')
else local s=J-q>=3 and 2 or 1;s=aa(s,i.u);i.u=i.u-s;a.lost=a.lost+s;if q==J then i.e=H(0,i.e-1)end;aE[#aE+1]=bt(d)..c('QìpÌÊ.')end
elseif i.hit then
local q,J=i.e+o(3)-1,i.u>0 and i.u+cC+(i.dig and 1 or 0)+o(3)-1+H(0,cG)or 0
if i.u==0 then i.p=i.p-2;aE[#aE+1]=bt(d)..c('J ÆÁ EîqÅ.')elseif q>J then i.p=i.p-1;i.u=i.u-1;a.lost=a.lost+1;i.dig=nil;aE[#aE+1]=bt(d)..c('.')else i.e=H(0,i.e-1);aE[#aE+1]=bt(d)..c(' .')end
end
i.atk,i.fire=nil,nil
end
if a.er>0 and o(3)>1 then a.er=a.er-1;local bk=1;for d,i in ipairs(a.s)do if i.e<a.s[bk].e then bk=d end end;a.s[bk].e=a.s[bk].e+1;if a.s[bk].see then a.s[bk].see=nil end end
local aW,cU,cH=0,nil,nil
for C,i in ipairs(a.s)do aW=aW+i.p;if i.p>=3 then cU=1 elseif i.p<=-3 then cH=1 end end
local bU=c(' øCïÌÄIQMV*')..a.lost..'.'a.log=aE;a.d=a.d+1;a.o=3;a.sum=aW
if cH then X(0,c('Ğ¤GKÆeHĞ¨Ù ÜM &PFTqpB&Dy.')..bU)
elseif cU then X(a.lost<=3 and 3 or 2,c('ÀGİ! öJ iXSFG~åOHıBd.')..bU)elseif a.d>6 then X(aW>=3 and 3 or aW>=1 and 2 or aW>=-1 and 1 or 0,(aW>=1 and c('Ğ›O~ÌÊIòÁHøATCÑÃZÿ&TJÕ.')or aW>=-1 and c('öÁ DMILBÙ]HıGCõ.')or c('Ğ›O~ZÊHö]íMBõ PJ.'))..bU)
else n.command.plan(a)end
end
local as,aS,cj,cm=91,12,250,26
local function dv(v,f,g)if v==2 then for d=0,4 do local q,G=f+({-28,-10,8,26,-1})[d+1],g+({0,-5,2,-3,9})[d+1];k.shape({q-8,G+8,q,G-10,q+8,G+8},3)end
elseif v==3 then for d=0,2 do k.path({f-34+d*8,g+10-d*8,f-14+d*4,g-2-d*6,f+14-d*4,g-2-d*6,f+34-d*8,g+10-d*8})end
elseif v==4 then for r=-1,1,2 do k.path({f-45,g+r*5,f-22,g-5+r*5,f,g+3+r*5,f+22,g-5+r*5,f+45,g+r*5})end
elseif v==5 then k.house(f-18,g+10,18,14);k.house(f+14,g+10,22,16)end
end
local function cD(v,f,g)local aP=pcall(dv,v,f,g);if not aP and v==5 then for d=0,1 do local q=f-24+d*28;k.shape({q,g+10,q,g-4,q+10,g-12,q+20,g-4,q+20,g+10},3);k.solid(q+7,g+2,6,8)end end end
local function cw(f,g,i,bV)b.cut(f-20,g-13,40,26);b.box(f-20,g-13,40,26);b.box(f-19,g-12,38,24)if bV then b.ink(f-17,g-10,10,20)else b.line(f-18,g-11,f-8,g+11);b.line(f-8,g-11,f-18,g+11);b.line(f-7,g-11,f-7,g+11)end
b.bold(f-6,g-11,i,24,18,true)
end
function n.command.draw(a,g)local aH='';for C,i in ipairs(a.s)do aH=aH..i.t..':'..i.p..','end
b.text(16,70,c('ş ')..a.d..c('  6 síTt')..a.o..c(' sÇNt')..a.r..c(' sMLt')..a.gun,420,17)
k.show('staff'..aH,8,112,471,392,function()local e,j={},{}for d,i in ipairs(a.s)do local f,u=aS+(d-1)*as,cj-i.p*cm;e[#e+1]=f;e[#e+1]=u;e[#e+1]=f+as;e[#e+1]=u
for r=0,7 do k.path({f+4+r*11,u-2,f+10+r*11,u-10})end
cD(i.t,f+as/2,u-34);cD(i.t,f+as/2,u+72)
end
for r=0,2 do local u={};for p=1,#e,2 do u[p],u[p+1]=e[p],e[p+1]+r end;k.path(u)end
for d=1,4 do for r=0,13 do k.path({aS+d*as,116+r*20,aS+d*as,124+r*20})end end
k.box(aS-3,113,as*5+6,278);k.box(aS-1,115,as*5+2,274)end)local af=b.oy;b.oy=0
for d,i in ipairs(a.s)do
local f,u=aS+(d-1)*as+as/2,cj-i.p*cm
cw(f,P(u-66,130,360),(i.see)and tostring(i.e)or'?',false)cw(f,P(u+34,130,374),tostring(i.u),true)if i.dig then for r=0,4 do b.box(f-34+r*14,u+8,13,7)end end
if i.atk then for r=-2,2 do b.line(f+32+r,u+30,f+32+r,u-14)end;for r=0,9 do b.line(f+32-r,u-14+r,f+32+r,u-14+r)end end
if i.hit and i.see then for r=-1,1 do b.line(f-32+r,u-46,f-32+r,u+4)end;for r=0,9 do b.line(f-32-r,u+4-r,f-32+r,u+4-r)end end
if a.sel==d then for r=1,3 do b.box(aS+(d-1)*as+r,115+r,as-r*2,274-r*2)end end
b.hit(aS+(d-1)*as,114,as,276,I(function()a.sel=d end),'sector '..d)
end
b.oy=af
local i=a.s[a.sel];local v=bQ[i.t]local L=372
b.bold(16,L,c('Ğ£áîw')..a.sel..': '..A(v[1])..(v[2]>0 and c(',  +')..v[2]or''),250,18)b.text(266,L+1,i.see and(i.hit and c('J dZKÕ!')or c('J îS'))or c('ÃRJF=ÅV'),200,16)
if#a.log>0 then b.wrap(table.concat(a.log,' '),L+26,444,20,3)else b.wrap(c('öBÑ„ÊBÁÉFOHöNSCáîwBiÕCíT.'),L+26,444,20,3)end
local cW={{'add',c('À')},{'back',c('ö ')},{'see',c('Ğ ')},{'gun',c('Ğ')},{'dig',c('ú')},{'atk',c('Ğ')}}
for d,G in ipairs(cW)do b.btn(8+(d-1)%3*156,466+V((d-1)/3)*52,152,46,G[2],I(function()n.command.order(a,G[1])end))end
b.btn(8,574,464,60,c('ø*ÄLOIíT'),I(function()n.command.night(a)end))end
local bS={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function E.war()local w=y.S(b.hero);for C,ae in ipairs(b.Events.list)do if ae.k=='war'and(ae.co==nil or ae.co==y.C(b.hero)or ae.cid==w)then return ae end end end
function E.inArmy()local D=b.Jobs.current;return D and D.roleId>=116 and D.roleId<=120 and D.roleId or nil end
function E.locked()return E.f~=nil end
local bD={{{'ÀNe~=Î*áKWQHıËTMIÊÉRhÉ]ÇÍÈ.'},{'ı~iDMFQEÅ +MHĞœzUCL à BdX.'},{'ö ÙCVe~TÙH÷Ùzõ iMBLezF&=^DMÄIß&YO.'}},
{{'şIUõ =ÎõH÷LBK[^õ BXKiÎV.'},{'øõ rZ^îGfPHĞœPX~YWàFÈAğ.'},{'ÀoALÙHı-ÃíMBVêFBëGA ÖğÕU.'}},
{{'Ğ“[ßFÑÃLu=CYDOHö Æ^J ZCd[@.'},{'öÍYFBY O^Á^LÁK[GVHúCîGfõ.'},{'ıZ-ÃL@ &zDïCHúRÁ JCíTp.'}},
}function E.start(e)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=c('ĞœÑAjíeõ.');return false end
local an=E.inArmy()local ak=not an and t.unfit(e,116,24,3)or(t.has(e,'blind')or e.traits.lame)and c('tDG^jN')
if ak then return c('ıÄ~LiPAB+ÌÊ*')..ak..c('HöriD@B+Ï.')end
if E.f then return''end
local bq,dG=nil,e.cash
if not an and b.Jobs.current then bq=b.Jobs.current;b.Jobs.quit();bq.shiftsDone,bq.owed=0,0;e.cash=dG end
E.f={r=an or e.mil or(e.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bq,debt=e.rentDebt,cid=y.S(b.hero),q=o(3),was=an}b.screen='front'return c('öRMBLFÈqBVNH÷LBM.')
end
local function dA(e,dj)local m=E.f
local ae=b.noEvents;b.noEvents=true
local bj,D,a2=b.Week.newLedger(e),b.Jobs.current,e.cash
if m.was then b.Jobs.current=nil end
for C=1,dj do
e.satiety=H(e.satiety,60);e.energy=H(e.energy,60);e.illness=0;e.health=H(e.health,45)
bj.stopReason=nil;e.cash,e.rentDebt=H(e.cash,a2),m.debt
if b.Week.passNight(bj,'dorm')=='dead'then break end
end
if m.was then b.Jobs.current=D end
b.noEvents=ae
end
function E.fighting()local a=B.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function E.battle()local m,e=E.f,b.person
if not m or m.over then return false end
if E.fighting()then b.screen='hands';return true end
return z.tx(function()dA(e,19)if not e.alive then E.f=nil;b.screen='bio_end';return true end
e.energy,e.satiety=90,80
if B.cur and not B.cur.stars then B.cur=nil end
local b4=ap.craftLevel(e,24)return B.gig(m.r>=119 and'command'or'soldier',{id='front',lv=P(m.n-(b4>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function ct(e,aY)e.alive=false;e.health=0;e.deathCause='violence';e.deathNote=aY;E.f=nil;bc.checkDeathBio()end
local ci={{'uMIûĞ—AJGDü'},{'uMIAôOCZeoÿ'},{'hFÁ^B&Ê'}}U.NAMES.front={'ø Ñ„'}function U.ENDS.front(a,R)
local m,e=E.f,b.person
if not m then return''end
local aw={}m.sum=m.sum+R;m.n=m.n+1;m.q=o(3)e.stress=P((e.stress or 0)+8,0,100);ap.gainCraft(e,24,5+R*2)if a.k=='soldier'then
e.health=H(12,e.health-a.hit*14)if a.hit>=3 and o(100)<=(b.year<1943 and 14 or 9)then ct(e,c('øCïÌërL~.'));return c('öJBÎMBÃÏÓ.')end
local ak=a.hit>=3 and 55 or a.hit==2 and 14 or a.hit==1 and 3 or 0
if o(100)<=ak then
local d=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[o(10)]local i=t.give(e,d,c('ã=OC&Ñ„G.'),true);if i then aw[#aw+1]=i;m.home=1 end
elseif a.hit>=3 then aw[#aw+1]=c('ĞœÍù dSMFBVAùP.');b.Body.hurt(e,o(2)==1 and'cut'or'ribs','')end
if a.sv and a.sv>0 and R>0 then m.med=H(m.med or 0,2)end
if a.hit>=3 and not m.home and o(2)==1 then m.home=1 end
elseif R==0 and o(100)<=5 then ct(e,c('÷Y LMéÙ.'));return c('÷Y LMéÙ.')end
if R==3 then m.med=H(m.med or 0,m.r>=119 and 3 or 1)end
if R>=2 and m.r~=118 and m.r~=120 and o(100)<=(R==3 and 75 or 35)then m.r=m.r+1;aw[#aw+1]=c('örLÒ@*')..A(bS[m.r])..'.'elseif R==3 and m.r==118 and(e.edu or 1)>=3 and o(3)==1 then m.r=119;aw[#aw+1]=c('ö]MBL:RfLWO.')end
if m.n>3 or m.home then m.over=1 end
local ae=E.war();if ae then ae.tilt=P((ae.tilt or 0)+(R-1.5)*(m.r>=119 and 6 or 1.5),-25,25)end
return table.concat(aw,' ')end
function E.home()local m,e=E.f,b.person;if not m then return false end
return z.tx(function()e.mil=H(e.mil or 0,m.r);e.cash=e.cash+30+(m.r-115)*15;e.rentDebt=m.debt
e.vet={y=b.year,w=e.vet and not E.war()and e.vet.w or 1,m=m.med and 1 or e.vet and e.vet.m or 0,live=E.war()and 1 or nil}if m.med then ap.gainCraft(e,24,4);if m.cid then b.Politics.addFame(m.cid,m.med*5)end end
local i=c('Ğ¤GKLpHĞ§*')..A(bS[m.r])..(m.med and c('FYJÕ*')..A(ci[m.med])or'')..'.'
aj.add(i,true);b.log(c('Ğ'),i)if m.job and y.S(b.hero)==m.job.cid and not b.Jobs.current and not t.unfit(e,m.job.roleId,m.job.craftId,m.job.load)then b.Jobs.current=m.job;e.job,e.jobTitle=m.job.roleId,m.job.posTitle..' Â· '..(m.job.employer or'');b.err=c('ĞœÅE&JiCñJOÓ.')
elseif m.was and b.Jobs.current then
if t.unfit(e,m.was,24,b.Jobs.current.load)then b.Jobs.quit();b.err=c('örÆX@BEğfrLÁZ]Bh.')elseif m.r>m.was then E.promote(m.r)end
end
local ae=E.war();if ae then ae.served=1 end
E.f=nil;b.screen=y.S(b.hero)and'place'or'map'local ak;for C,d in ipairs({'blind','leg','arm','eye'})do if not ak and t.has(e,d)and not e.seen1 then ak=d end end
if ak and e.pension then e.seen1=1;T.push('maimed',{n=A(ax[ak][1])..'.'})end
return true
end)end
function E.promote(l)local D=b.Jobs.current;local j=b.Jobs.role(l);if not D or not j then return end
local bx=b.Jobs.role(D.roleId);local d=j[6]/bx[6]D.roleId,D.posTitle,D.tier,D.load=l,c(j[4],j[5]),j[3],j[8];D.basePay=ab((D.basePay or D.weeklyPay)*d);D.weeklyPay=ab(D.weeklyPay*d)
b.person.job,b.person.jobTitle=l,D.posTitle..' Â· '..(D.employer or'')end
function E.desert()local m,e=E.f,b.person;if not m or m.over then return false end
return z.tx(function()local w=m.cid or e.startCid or 1
if m.was and b.Jobs.current then b.Jobs.quit()end
E.f=nil;b.screen=y.S(b.hero)and'place'or'map'
aj.add(c('Ğ£Á rÑ„GAÜ JÇO.'),true);e.mil=nil
if aD.hit((aD.sneak(48)))then b.err=c('Ğ¢BVBÍ]BğBJHörjYÓF×&ÈÿICjXS.');b.Politics.addFame(w,-10)
else b.err=c('ÀQzIDU@RrRZGçJ.');bc.openCase(w,c('şÜND['),60,40,2)end
return true
end)end
local function dn()local m,e=E.f,b.person
if not m then b.screen=y.S(b.hero)and'place'or'map';return end
b.header(c('Ğ¤'),c(': ')..A(bS[m.r])..c(' sÁtLpB')..m.n-1 ..c('  3'))k.show('front'..aa(3,m.n),8,88,471,330,function()k.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});k.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for l=0,2 do for d=0,6 do k.shape(k.oval(276+d*30+l%2*14,292-l*17,17,9,12),l==1 and 3 or 2)end end
for d=0,3 do local f=262+d*64;k.path({f,246,f+20,206});k.path({f+20,246,f,206});k.path({f-8,232,f+60,222});k.path({f-8,218,f+60,234})end
k.solid(62,224,8,76);k.box(40,252,52,48);k.shape({20,252,66,218,112,252},3)
for d=0,2 do local f=330+d*46;for j=0,3 do k.ball(f+j*5,170-j*15-d*6,7+j*3,j%2==0 and 2 or 4,6+j*2)end end
k.path({8,196,90,182,180,190,280,178,380,188,471,180})k.path({120,120,128,112,136,118,144,112,152,120});k.path({176,138,182,132,188,137,194,132,200,138})
for r=0,2 do k.path({8,301+r,471,301+r})end;k.lines(8,304,463,22,5)end)local g=322
if m.over then
g=b.wrap(m.home and c('şRR&W@*V@êFLÜFPCÆDO.')or c('ö GRPHøA[MCJÔÅFBOÃjYUFtTW].'),g,444,26,4)+8
if m.med then g=b.wrap(c('÷RB+Ï^uÔ')..A(ci[m.med])..'.',g,444,26,2)+6 end
b.btn(8,600,464,70,c('ş'),E.home)return
end
g=b.wrap(A(bD[m.n][m.q]),g,444,26,4)+8
b.wrap(m.r>=119 and c('öòuBJOHöTBWàUCÒ.')or c('Ğ§NÜ B=ÎBQTHöCÎE+BEZ^J.'),g,444,24,2)
b.text(16,520,c('Ğ— ')..e.health..c(' Â·  ')..ap.craftLevel(e,24),448,18)b.btn(8,552,464,70,E.fighting()and c('öNÌŞé')or c('ö '),E.battle)if E.fighting()then return end
b.btn(8,632,464,54,c('Ğ£BVõ NÜ Í'),function()b.confirm(c('şÜNGQ?'),c('Ğ•BLàõFÔHĞ•BjLàõFLOIUC.'),E.desert,c('Ğ£'))end)
end
T.add({army_call={big=true,t={'Ğ§DILßAEÇ['},x={'öYHöAáDIXKôXHøAÊùq=íÒ×FÕCä&d[oKÖÉ]dÈñ.'},o={
{{'Ğ˜BÅCEô'},function(e)return E.start(e)end},{{'ÀXËtiäå'},function(e)b.Jobs.quit();b.Politics.addFame(y.S(b.hero)or e.startCid,-8);e.mil=nil;return c('ãLKíByáHĞ§NOAXy@B[.')end}}}})
function E.week(e)local ae=E.war()if ae and E.inArmy()and not E.f and not ae.served and not T.q[1]and y.S(b.hero)then ae.served=1;T.push('army_call',{})end
end
B.ROLE[116],B.ROLE[117],B.ROLE[118],B.ROLE[119],B.ROLE[120]='seek','seek','truth','truth','truth'
B.CALL.soldier,B.CALL.command={'ãUAUP*LJ.'},{'ıAJÈYFTJÕBDİ.'}B.THANKS.soldier,B.THANKS.command={'úVLáOÛYÁRrNÜ BdGÕHÀoÁrqõ Ñ„å.'},{'÷yÕKiMR]ÅI&İFrTî^L W.'}
U.GAME.soldier,U.GAME.command={''},{'Wà+eO'}z.reg('army',{reset=function()E.f=nil end,week_end=ca,extra=function()return{f=E.f}end,setExtra=function(f)E.f=f.f end,screens={front=dn},})
end
do
local b=z.V
local c,T,bn=b.L,b.Scene,b.Days
local o,ac,bI=T.dice,bn.try,T.fx
local function A(x)return c(x[1],x[2])end
local function b1(dJ,dr,dt,ak,df)return function(e,q)if o(100)<=dJ then return A(dt)..' '..bI(e,dr,q)end;return A(df)..' '..bI(e,ak,q)end end
T.add({q_circus={t={'÷ÈÛ&'},x={'Ğ¦wíMFAÈÛjÔtÑ„dHúÛòdè@ ÓùFBGSPIioK&erTw&ùMä.'},o={
{{'ÀuÈæÈqå'},ac(6,{mood=16,fame=4},{mood=4,satiety=-5},{'÷ÈÛLÁ AeFTwAT=.'},{'Ğ‘qÈRHĞ˜ .'})},
{{'ú '},{energy=-4,mood=3},{'öE[CerÖM JÑ„.'}}}},q_petard={t={'ãUAjUP'},x={'øAJOCñuê^MwLÁ JUHú&pPABòuMHöCiK&e:RfÓ.'},o={
{{'ÀXBBLiU'},function(e,q)local l=o(100)if l<=3 and b.Maim then return c('ãUAòuMAÖJV.')..' '..(b.Maim.give(e,'eye',c('ÀJOÉ^Ñ„Nï.'))or'')end
if l<=25 then return c('Ğ‘ÌÈHĞ‘GBiJD.')..' '..bI(e,{health=-7,mood=4,stress=5},q)end
return c('Ğ¤S@IiPHĞœMwJáGeFçËerÖÊ.')..' '..bI(e,{fame=3,mood=6},q)end},
{{'úÅBô LM'},{mood=5,fame=3},{'Ğ‘ÌENÜ ÌHÚDJMAZEe.'}}}},q_twin={t={'öríBAzdd'},x={'øÜYWù ÖOàÔerBÊU*û÷! Ğ–[!ü öz ğCÖJUëYèFZ-ÃLM AV.'},o={
{{'ÀÖI÷VRN'},ac(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{'÷FTeUŞFGEPHĞ¢òIBÒ.'},{'ö JRÍPRÁ ÷.'})},
{{'÷TËJ'},{mood=4,fame=2},{'úBÿÁ JFAÅVDHö×Á J×Ò@.'}}}},q_flat={t={'Ğ§ğCÄÏ'},x={'öR ÿwLMEÄEjeHıïKiİHÀNe~DGT*ûĞ•BfÑÃSFü.'},o={
{{'ú=DBEÇ'},{energy=-5,mood=8,fame=2},{'Ğ­Ã ÇùKZÙHûĞ‘ü Y@*AàÈ.'}},{{'À'},{energy=-14,mood=10,stress=-6},{'ıÕF=ÅVFQEEÒE.'}}}},
q_bees={t={'Ğ ^&MW='},x={'øAe]L+WOCLrG^ÁHĞ“KÎSFLFiK@Á.'},o={{{'÷ßItWGqÏ'},ac(3,{cash=8,mood=12},{health=-7,stress=8},{'ÀôOwpQ@ BLÈOŞRHÀÁÊ]Z.'},{'şd[SëjÒÈHøròIyFó].'})},
{{'ØİI×BQ'},{stress=3},{'ıRNqUPHıeA jDG@.'}}}},q_piano={t={'Ğ I&ÅOù'},x={'Ğ§UïE=KGI&ß^ÑÙHøAU]BLÓFÃ G.'},o={
{{'ÀXäæ'},ac(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{'Ø=ÓHĞ¥ìJAXV^zWFzd^Q@.'},{'Ğ I+M Eò[çÑÙAH÷ W.'})},
{{'ÀuÈæ@'},{mood=7},{'Ğ¨qùO ZEG.'}}}},q_chess={t={'Ğ¨Qéï'},x={'÷ÙowJÔ]rÖ^BÆİeUHû÷SÍIAPFBh~p@ü.'},o={
{{'÷JI&A+ÊJ'},ac(4,{cash=2,mood=10},{cash=-2,mood=3},{'ĞœK&oùQ]XH÷ÙowLÆ@ pÄQ.'},{'úÛLTMR]XfBÁ J×ÒJ.'})},
{{'ÀGDELiU'},{stress=-8,mood=4},{'Ğ§ÁÉCYMBeËPHöNRP G.'}}}},q_ring={t={'ıù  '},x={'öfiå@BBIjÈMB:éCyZCWùErYÄõ ûøôÕHøCÅü.'},o={
{{'öNÌITõ'},{fame=5,satiety=20,mood=8},{'÷eAñîSŞHö]ÕõK ÕGF×ÒRÁ J×çÆeU.'}},{{'À'},{cash=16,mood=-6},{'ÀTIOë&zdHĞ“[ßFwHĞ“[oKÑÃT.'}}}},
q_vote={t={'÷L qWÈê'},x={'ş[CLßFó^U oKJHörKtB&UCJ.'},o={{{'ÀoBtUÇ'},{energy=-12,mood=10,fame=4},{'ÀNÒ]oÌ ñuFZfpyMHø.'}},
{{'Ğ æôáFEdÈ'},ac(5,{fame=3,mood=6},{fame=-2,mood=4},{'öfYMBÖ VJHúhÉ U.'},{'ÀUBerpLOÓ.'})}}},
q_ladder={t={'ĞœM BuG'},x={'÷ïqoÌBûNÄüHıAïqoáKûNÄüFÖ×ğCLV.'},o={{{'ÀİÌItîGÌ'},ac(3,{mood=8},{mood=-6,stress=6},{'öuEMEÕFCfÓHĞ¢òIÙ]îKPÁÉ^u L.'},{'ÀİÌBZ×LRuGHĞ—PÁÉR]Á.'})},
{{'ÚiUIï'},b1(50,{mood=6,cash=3},{'Ğ­ÃAêDHĞœM OëÇ~+ÊJ.'},{health=-5,stress=4},{'Ğ­ÃEuG.'})}}},q_film={t={'ÀG^VN ô'},when=1910,x={'øAÈÿBOàõKTÌHĞ ÄÁ oKtzL*ûö! şFÒ! Ğ˜SCTwÖVF×ü.'},o={
{{'À'},ac(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{'örä@BtT=HĞ¦P UCôåFBCe.'},{'÷B[ôYùËJHúä@BÖå.'})},
{{'úÑŠOIÇÄÁq'},{mood=8,energy=-4},{'úÛpÄMRÁ BÒNÌRÁ.'}}}},q_swap={t={'Ğ§ğ^óX'},x={'Ğ§XRFAÌBBÑ„JTFdIB@HĞ“yILWhFÛKÕV.'},o={
{{'øBÑ„åOT'},{mood=12,energy=-6,fame=2},{'úÛJ@@R óXÛBïÌ ùPHöÌBÁRÊV.'}},{{'ÚÆËÑ„årÏ'},ac(3,{cash=7,mood=12},{mood=4,stress=4},{'Ğ“yIÄÜHĞ¨AL&ÏU.'},{'Ğ“yIÄÜH÷ô.'})}}},
q_frost={t={'ÀMÃ&=d'},cold=1,x={'ıZ-ÃYÎ &=dìGCMÃrpÄW*ûıqyXVFNSHúÛíÒü.'},o={
{{'ößIBäæ[Á äG'},{health=3,mood=10},{'÷=dRR]äG]MÃDM L &e.'}},{{'ÚÍæ+]Ñ„'},{mood=12,fame=3,cash=-1},{'ı q&=dCÄPBLFeÇBBáO.'}}}},
q_heat={t={'Ğ¤ÙÛiİ'},hot=1,x={'Ğ–AÙTFÃ~JÇ@ ôCMHşUBåõŞéÑ„Ù=FUBLäCpõ.'},o={
{{'Ğ—MÜIEtX'},{stress=-16,mood=14,fame=-1},{'Ğ§NÜ ÌéÑ„ÙjîALÈ&JÒ.'}},{{'ÀGÕËÁ'},ac(2,{cash=9,energy=-12},{energy=-14,cash=1},{'ãÆMBÁFõáRX.'},{'Ğ›Á Jä JCÆ.'})}}},
q_goat={t={'ı  '},x={'ıApAtTùPåõ ÊqBÅ MNêCOHĞ¥ÛLó-ÃjU.'},o={
{{'öÅBW'},{fame=1,mood=3},{'Ğ¥ÛJDG@ŞHØAÇ.'}},{{'ÀXË^ÿÁ Z'},{cash=6,mood=8},{'Ğ¥ÛyALMR]zåHö zCBh.'}}}},
q_ghost={t={'÷éD='},x={'Ğ¢Uõ VItDhCDQHĞ ×teHöÓ[Frp.'},o={{{'ÚDËtiU'},{mood=10,stress=-4},{'úTMëñu-áñÿ*ÆïFSCBÒHĞ¢òIÁCáée.'}},
{{'öËLFÍ~BWÙ'},{cash=-4,stress=-8},{'À .'}}}},q_match={t={'÷'},x={'øÜYWà~ÕAiPAeFfBÖFpÄMAtOqBTM*ûĞ“XSÍHĞ§UïFÅIáñü.'},o={
{{'ÀoBtUï'},b1(55,{mood=14,stress=-8,satiety=20},{'öfíÄIjE[zFQEwDyHÀGdtMBrÖ.'},{mood=2,stress=6},{'úÄIÇñHşAáAerQMBwz.'})},
{{'÷ÆSFÃpÄM'},{mood=8},{'ûĞ£BGüHĞ­ÃÁ.'}}}},q_debtor={t={'÷Ùİ^+O'},x={'Ğ§PwòM ÓùFZRNÌIe]+HöfqOóçjXMM.'},o={
{{'ö'},{cash=11,mood=2,stress=4},{'øuPõRfMBZGdFWZİ^íÁKA+d.'}},{{'ú'},{fame=4,mood=8,rec=1},{'úÛJTM Ö ÑZRôHĞ¢òIeRNKt+.'}}}},
q_lamp={t={'Ğ¤ '},x={'öEÁ]eMCVHıZ-Ã&ÿIÿÔïFZ-ÃLÁFZfjEDJVHÚõK=È.'},o={
{{'À'},{mood=14,stress=-12},{'ıAÔMFOÃjiP JXSŞ.'}},{{'ÚOIÏ'},ac(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{'ıeM USŞHö]àMB W.'},{'÷U@ÄI=+dFBZEÒ.'})}}},
q_lost={t={'ÀiNÉ^M'},x={'ĞœMwÔßBRrAzqBTM*ûĞ¯RrYÁHĞ¢òIuSü.'},o={{{'Ğ˜Ëç+'},{energy=-10,mood=14,fame=6},{'ş]YÁëEpqÓVHĞ‘ÓVtMBBe.'}},
{{'úÅBtáî'},{mood=4,fame=2},{'ıRNqÛWà+MRô]áDW.'}}}},q_stamp={t={'ÀËÆM'},x={'ö JCÄÜAQHĞ‘Ü =Á P~OŞFNUIBiİIõHúNuIEÊ.'},o={
{{'öÇË TZê'},ac(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{'úÁRP ZDF×OÃjpU@.'},{'øAU^eCËÆGÊ.'})},
{{'Ğ˜ËYîÿõ'},ac(6,{raise=4,skl=3},{energy=-12,stress=4},{'Ğ•õ WyBÇBt.'},{'øBBÙFPõDIBpOCEÁ ÆHÀQBU.'})}}},
q_paint={t={'ÚÇKÑJ'},x={'ØTw+[h LUF×ÆKJIX×EB+æ.'},o={{{'÷ÎQFTwÆŞ'},{bonus=25,mood=-3},{'Ğ¢òIÛioKXO].'}},
{{'úîßI'},ac(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{'ıSwYM EÊÉ]Ö]ÜY.'},{'ÚÇKLÍ@BÓù]wD=H÷&LGP.'})}}},
q_guard={t={'Ğ¨B&Ê'},x={'øFYFBZ-ÃXKAÿTHĞ¥XKBU.'},o={{{'ÚBrÑ„YÁ'},ac(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{'ö p@ëBÖJ+MŞR]TwèV.'},{'Ğ­Ã uuI ùTHúÛZCjM.'})},
{{'Ğ“GESËä'},{skl=1,mood=8},{'øAU^DJOùCZ-ÃMŞ.'}}}},q_parade={t={'÷'},x={'ÀoM ÆïõÿHĞ£ =çÏVFBÛÿÔI&È.'},o={
{{'úËGEBjEÎ'},ac(5,{raise=5,fame=3},{fine=15,stress=6},{'úÛpÄM*ûĞ‘XHĞ“éNüHĞ­ÃLM.'},{'úÛÆ@FCôïHöfLTMB&åõ.'})},
{{'öDËtpO^'},{mood=4,skl=1},{'úÛLM@ pO^ AGVD.'}}}},q_string={t={'Ğ›ÌADzY'},x={'÷Nu&WùNÙFYFBÈUëDzYHö MCZ-ÃTM ûüRÅEe.'},o={
{{'Ğ˜JI&äŞ'},ac(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{'øÄMFÃÑÃVe~WÊHĞ¢òIRrÆŞKh×Ù.'},{'ĞœPX~+AEWùF×jëBjXY.'})},
{{'ãTË=+'},ac(5,{fame=5,mood=10},{mood=-5,stress=6},{'÷ÄIÙFÃEqpÓ.'},{'ØëZEGÿHĞ§NÜ Ì.'})}}},
q_find={t={'Ğ§Z-ÃL ÈQ'},x={'Ğ›QAÌÊHÀX VBFBÛjpÄÛB&Wd.'},o={{{'úİIÅCEô'},b1(50,{bonus=50,mood=10},{'ĞœUHãÎ@BLGÌFowî EóJ.'},{mood=12},{'öÌBÿÁ X&ÈQABpÄT*ûıCü.'})},
{{'ØWËBíBVõ'},ac(6,{cash=25,stress=8},{health=-5,stress=12},{'ÀoBòÒHöZİ]íÁ YMO.'},{'øõ Ù]WMBğCXYùËPHöÓ[FtNu.'})}}},
q_defend={t={'ÀXpÿSÉ^íMŞ'},x={'Ğ—AÌqEpuO~LpÿSÉ^U*ûöÖÿ-ÃÑÃüH÷~ğCXS.'},o={
{{'ÚÆæòN'},ac(0,{skl=4,raise=3},{stress=8,skl=2},{'Ğ—AòNtRNÌ JhVCBL@ LXAÅEßBU.'},{'÷éòNCLÖuM BL+PHøEjR.'})},
{{'÷ÎËFÃjJM'},{bonus=20,stress=12},{'öJÓHúÛíMRR CLÑ„P.'}}}},})for C,d in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bn.STREET[#bn.STREET+1]=d end
local bf=bn.TRADE
bf[16],bf[23],bf[24],bf[25],bf[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bf[14]={'d_case','q_defend'}function bn.fits(d)local J,Q=T.defs[d],b.heat(b.hero)return not(J.cold and Q>-1 or J.hot and Q<22 or J.when and b.year<J.when or d=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local ag=b.Runs.EV
local function N(ai,r)if ag[ai]then ag[ai][#ag[ai]+1]=r end end
for C,ai in ipairs({'lorry','bus','call'})do
N(ai,{{'öòuB+GÉCJHúBWõFZfYFCWMBóJ.'},{{'Ğ–ËrO'},{t=20,m=3,z=-6},{'Ğ£dD@Bá] áOTFYhVçÙ].'}},{{'úÑŠËELõ'},{t=4,l=-6,z=4},{'ÀyCTMIdG+HĞ§Fe]oÌÓ.'}}})
N(ai,{{'øAòÁDCÇÓGÿwÙùUHşOCîKBiS.'},{{'À'},{t=12,m=10},{'úÛLÈOëBÆD@RròÒ.'}},{{'ÀGËL å'},{t=1,z=2},{'öfLMBtÙ.'}}})
N(ai,{{'øAÖjàYF-L =Á ZáKVHøBà.'},{{'úäVSëBLÏ'},{t=18,m=10},{'ú+@Bõ &ÍßHøBTMB.'}},{{'ÚMæBQ'},{m=-4},{'øBiU@BÅHöfjMFÃVBÙwõ.'}}})
N(ai,{{'Ğ“BKNÜ +GqDGHÚuO^äV@ëBioK&e VN.'},{{'ÀGDæô'},{t=8,m=4},{'ÀGÓHÚuO^êÌ.'}},{{'ÀoQëwJõ'},{t=2,l=-4},{'ãÄIÙHĞ“IjD@ BJ.'}}})
end
local cg=b.Way.EV
local function ba(ai,r)cg[ai][#cg[ai]+1]=r end
ba('foot',{{'ÚuBL~îKïHÀGDEïItJFÜ +à.'},{{'ö'},{m=10,st=-8},{'÷ Z^îGfÙWCCLF×YDGOCzd.'}},{{'À'},{m=6,t=5},{'øÃjiİHöÓ[DIOóçjîS.'}}})
ba('foot',{{'ıBÖuõKL NÁ^BàKe]ÈW.'},{{'÷ÅIrO'},{t=40,s=35,m=8},{'ıeFMFÇù BV[DBABX.'}},{{'ÚÏIWS'},{t=90,e=-14,c=4,m=5},{'ÀGBAÕHØQ@BBY@BZæW.'}}})
ba('foot',{{'ĞœMBDGKpzqBÇõKQqAÆX*XqÙÌ.'},{{'ãTËÙÌ'},{m=10,st=-10},{'Ğ›CDMEeHĞ¢&ÁKjMCz.'}},{{'ÀNBè'},{t=10,h=-1},{'ĞœİCVFQEÙ&Be.'}}})
ba('foot',{{'øADyCÖÑŠO*ûúîGVFMCNÍVü.'},{{'ÚBîGV'},{t=20,m=5},{'Ğ‘ENÍV*=+FJAB-ÃÙùõÿCù.'}},{{'şÄËûhü'},{m=8},{'÷uõÿ^OwäV@ëBLJ@ .'}}})
ba('wheels',{{'øAÏDRDU@ÄICPHøBX&jDÔrJHĞ£ O ğCÖÿ^WDÁ.'},{{'À'},{t=15,m=8},{'Ğ‘G@BÏUHú&MAtÇåFBÖALÜB+äQ.'}},{{'Ğ˜Ëè'},{t=35,k=-1},{'Ğ‘è HĞ +]rÙÓW^ûèAUü.'}}})
ba('wheels',{{'şNhT~àìE&+GHörz@BJê.'},{{'ıæôçL=V'},{c=-3,s=30,m=10,t=25},{'÷qJVwLÍ@B&NMHĞ¢òIÑÃJO.'}},{{'Ğœuh×ËY['},{t=15},{'øAÒÜCtåCYÄI[CU^BUHöNÌÓ.'}}})
ba('wheels',{{'Ğ£ +GBîKHÀGDEFÁÊFB =Á U.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀG BpÄìûXÛåñwrPTüHöfLD@BÅV.'}},{{'ÀXGæG'},{m=10,t=5},{'ıZ-Ãuõÿ^LÅ dód.'}}})
z.reg('chance',{})
end
do
local b=z.V
local V,aa,H,ab,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c,T=b.L,b.Scene
local y,ap,o=b.World,b.Hero,T.dice
local function M()return b.elapsed or 0 end
local Z={last={}}b.Care=Z
local bd={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function A(x)return c(x[1],x[2])end
local function bO(e,d)return ab(d==1 and e.health or d==2 and e.energy or d==3 and e.satiety or e.stress or 0)end
local function ak(e,d)local x=bO(e,d);if d==4 then return x>=70 end;return x<=({35,18,25})[d]end
local function I(br,dy,a2,bi,cu)
return{br,function()local e=b.person
if e.cash<a2 then b.err=c('ø ')..b.dollars(a2)..'.';return end
if not b.Week.spend(dy)then return end
z.tx(function()e.cash=e.cash-a2
e.stress=P((e.stress or 0)-(bi.n or 0),0,100);e.satiety=P(e.satiety+(bi.s or 0),0,100)
e.energy=P(e.energy+(bi.e or 0),0,100);e.mood=P((e.mood or 60)+(bi.m or 0),0,100)if bi.h then ap.heal(e,bi.h)end
if cu then cu(e)end
b.err=b.err or c('÷ .')end)end}end
local function a4(br,i,dM)return{br,function()b.open(i,dM or 1)end}end
local function b6(br)return{br,function()z.tx(function()b.Week.restDay()end)end}end
local function cM(d)local e,w=b.person,y.S(b.hero)local v=w and y.Cities()[w];if v and v.ghost then w,v=nil,nil end
local aw={}local function N(f)if f and#aw<7 then aw[#aw+1]=f end end
local cP=b.Week.tempo=='hard'and{c('÷æ Ji'),function()z.tx(function()b.Week.tempo='normal';b.weekTempo='normal'end);b.err=c('Ğ¢òIJiUCtÖV].')end}local bq=b.Jobs.current
if d==4 then
N(cP)if v then
N(I(c('Àws1  sNf-10'),60,0,{n=10,m=6,s=-2}))N(I(c('Ğ‘ s1  30 F$4 sNf-18'),90,4,{n=18,m=10,s=12}))N(I(c('Ğ‘ Â· 2 , $3 Â·  -15,  +5'),120,3,{n=15,m=8,e=5,s=-6}))
if v.class>=2 then N(I(c('Ğ ÅJÛs1  30 F$9 sNf-14'),90,9,{n=14,m=14,s=65}))end
N(a4(c('ı õ*ÍuAsNf-3'),'place',3))else N(I(c('ÚUIq~s1  sNf-7'),60,0,{n=7,m=4}))end
N(b6(c('şhIiAsNf-12')))elseif d==3 then
if(e.rations or 0)>0 then N({c('÷ÑŠÅIÁwsÅI')..e.rations,function()b.UI.eatRation()end})end
if v then
N(I(c('÷ Â· 45 , $2 Â·  +42'),45,2,{s=42,m=5}))
if v.class>=2 then N(I(c('Ğ  Â· 1  30 , $9 Â·  +65'),90,9,{s=65,m=14,n=14}))end
N(I(c('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if Z.guest and M()-Z.guest<6 then b.person.satiety=H(0,b.person.satiety-25);b.err=c('örğCW@B&ÑZ^=ÎHşMBIBLiPB&á.')else b.err=c('øW@HĞ˜ JTMBEC[ByÜO.')end;Z.guest=M()end))
N(a4(c('ıæué+G'),'shop'))end
N(a4(c('Ğ•DIyCT^h*ÊÛu'),'week_plan'))elseif d==2 then
N(cP)if e.napDay~=M()then N({c('À Â· 2  Â·  +')..(z.cfg.napEnergy or 12),function()if not b.Week.spend(120)then return end;z.tx(function()e.napDay=M();e.energy=P(e.energy+(z.cfg.napEnergy or 12),0,100)end);b.err=c('şAáATwCÌ.')end})end
if v and Z.cup~=M()then N(I(c('ı Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()Z.cup=M()end))end
N({c('Ğ›IËEôá'),function()b.Week.advanceTurn(1)end})
N(b6(c('şhIiAÜ h')))if w and e.housing~='own'then N(a4(c('Ğ–@Á L*ñÛ'),'housing'))end
else
if(e.meds or 0)>0 and(e.illness or 0)>0 then N({c('ÀoßITDEsÅI')..e.meds,function()b.UI.takeMeds()end})end
N(a4(c('Ğ§ÃyKBTwS'),'body'))if v then N(a4(c('ı '),'clinic'))end
if v and Z.walk~=M()then N(I(c('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()Z.walk=M()end))end
N(b6(c('şhItLDP')))N(a4(c('ÀSQë*ÊÛu'),'week_plan'))end
return aw
end
local function aY(e,d)local C,dI,cy=b.Week.shelterInfo(e)if d==4 then
local s=(e.housing=='own'or e.housing=='relatives')and 8 or e.housing=='rent'and 5 or 2
return c('Ğ§]yF]ğHÚC70 ÇÍEJDÁK[Cuh=CBCpyUHøIAOàÔ')..s..c('FYzõKÁ^F+FñfBo.')..(e.traits and e.traits.shell and c(' ı~+Ô2éh.')or'')
elseif d==3 then return c('÷ZDIJSëT^hHĞœhC35*ñÛğCB+GCXSHøyIÑÃdX.')elseif d==2 then return c('Ğ‘XGDI[JÿÔñH÷áRfVUCÙ*')..b.lower(tostring(dI))..(type(cy)=='number'and', +'..cy or'')..c('H÷&iOàÔK32 E56.')end
return c('Ğ—+GCJKyÜOFdXFJfBVB&ÓùHãDÁK×uhV*ñFuFJ.')end
local function bG()local e=b.person
local d=P(b.filter or 4,1,4)b.header(c('ıwô~íÅBtL+'),A(bd[d])..': '..bO(e,d)..c('  100'))b.tabs({A(bd[1]),A(bd[2]),A(bd[3]),A(bd[4])})b.box(8,206,464,18);b.ink(10,208,V(460*P(bO(e,d),0,100)/100),14)
local g=b.wrap(aY(e,d),232,444,22,4)+8
b.bold(16,g,c('Ğ§ÃLÏÔôá:'),448,19);g=g+27
for C,l in ipairs(cM(d))do if g+48<=700 then b.btn(8,g,464,48,l[1],l[2]);g=g+53 end end
b.bottom(b.go('hero'))end
local function b4()b.screen='care';b.filter=4;bG()end
local function am(d)return{{'ÚTËCLÖ'},function()b.Scene.after=function()b.open('care',d)end;return c('öf+DMBÓîwBÒÄMFÃLÏU.')end}end
local function bH(d)return function(e)if o(3)>1 then return c('÷EjÆÈF×BğCjDM.')end
if d==4 then e.mood=P((e.mood or 60)-8,0,100);e.stress=aa(100,e.stress+6);return c('öóGRfYoMB&MåHöMìÆyMFñuBU.')end
if d==1 then e.health=H(8,e.health-4);return c('ıRNqDMEğHúORuÁKpÄ.')end
e.health=H(8,e.health-3);return c('ö Êp LPEE&ÅOùHÚÎFiD@.')end end
T.add({care_4={t={'øNf&uP'},x={'Ğ§OwDÌFBfLİÌÓHĞ›ìOKEäTÛàHÚAZ-ÃÎQFLìjÎMIÏ.'},o={
{{'ö Fwõ]s$4'},{cash=-4,stress=-20,mood=10,satiety=8},{'Ğ¢U^ZD  AÌHĞ•çoM.'}},{{'Ğ‘~BOws$3'},{cash=-3,stress=-18,energy=4},{'öRBJÉFÁê^BOWqOóçj+É.'}},
{{'ĞœÌIzW'},bH(4)},am(4)}},care_3={t={'Ğ–[KYLYÔEô'},x={'öfLMBô~&ZFÃSUChõéğ]=HöH÷RJO.'},o={
{{'÷ZÈe~s$2'},{cash=-2,satiety=45,mood=5},{'Ğ©FTFWLHĞ–IïÌÊI&Å.'}},{{'ØBwYW]û&Ìåü'},{satiety=26,stress=3},{'ĞœÌìpABÙPê.'}},
{{'Ğ—QÌIÇh'},bH(3)},am(3)}},care_2={t={'÷@ jDM'},x={'öfPBpËÌGwBLÓFÃÆEeùËÌHĞ¨ÌGwjpp.'},o={
{{'úÆSëBÒQŞ'},{energy=34,stress=-6,trust=-2},{'÷MBÙFÃñuBDMBÆïS.'}},{{'ıÑ„FÿÁ WÑ„Cs$1'},{cash=-1,energy=14,stress=8},{'Ğ BGQFQEDG.'}},
{{'Ğ¢'},bH(2)},am(2)}},care_1={t={'Ğ—+GCÕÁ'},x={'øAZG^DhCfäV@ÄILõQŞR+HöA&ÅOùCU.'},o={
{{'şZ &+]s$8'},{cash=-8,health=12},{'şZ LMF+Ì BÆÄM ZFÃfBÙwM.'}},{{'şAéLDPBrV'},{health=7,energy=12,mood=-3,trust=-2},{'Ğ‘Ûí=AñuTHúÛKBKXVÅe.'}},
{{'÷ Á'},bH(1)},am(1)}},})local function di(e,bj)if not e.alive or b.noEvents or b.Army and b.Army.f or not y.S(b.hero)or b.EduLaw.prisonDays>0 or T.q[1]or b.Way and b.Way.cur then return end
local v=y.city(b.hero);if not v or v.ghost then return end
for C,d in ipairs({1,4,3,2})do
if ak(e,d)and M()-(Z.last[d]or-99)>=12 and M()-(Z.any or-99)>=4 then
Z.last[d],Z.any=M(),M();T.push('care_'..d,{})if bj and not bj.stopReason then bj.stopReason=A(bd[d])..': '..bO(e,d)..'.'end
return
end
end
end
Z.remedies=cM
z.reg('care',{reset=function()Z.last,Z.any,Z.guest,Z.cup,Z.walk={},nil,nil,nil,nil end,day_step=di,extra=function()return{l=Z.last,a=Z.any,g=Z.guest}end,setExtra=function(f)Z.last,Z.any,Z.guest=f.l or{},f.a,f.g end,screens={care=bG,nerves=b4}})
end
do
local b=z.V
local V,aa,H,ab,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c,dH=b.L,b.roll
local y,cZ,ap,T,be,bo,a1,de,aj=b.World,b.Civic,b.Hero,b.Scene,b.Story,b.Events,b.Items,b.Week,b.Past
local o=T.dice
local function A(x)return c(x[1],x[2])end
local function M()return b.elapsed or 0 end
local function az(w)return y.title(y.Cities()[w])end
local function aQ(e,b2,dL)e.mood=P((e.mood or 60)+b2,0,100);e.stress=P((e.stress or 0)+dL,0,100)end
local function aV(w,s)if b.Politics then b.Politics.addFame(w,s)end end
local _
local function bT()return{hits={},plan=nil,met={}}end
_=bT()local aR={}b.Doom=aR
function aR.hits()return _.hits end
local function a7(cB,aP,l)local bN,j={[cB]=0},{cB};local d=1
while j[d]do local p=j[d];d=d+1
if aP(p)then return p end
if bN[p]<(l or 1)then for J=1,6 do local D=y.near(p,J);if D and not bN[D]then bN[D]=bN[p]+1;j[#j+1]=D end end end
end
end
local ax={tsunami={{'Ğ¦'},{'÷YMAÏCÈFBUBLMBÖJIİHÚZ]×ïÌÈIÒCİHø=çdèA{c} yCU.'},150,0.55,45,function(Q)return a7(Q,function(p)return y.W(p)==0 end)end},
quake={{'Ğ—'},{'÷GwôåH÷YMAphPALÕFLZ]pyMHö dèC{c} DMIîßITÕ~U~DY.'},130,0.62,40,function(Q)return a7(Q,function(p)return y.T(p)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“JF&WZzõRX@BÑåFÆÌÊHø dG+]{c} U^hIVFBr=AÁKN^=.'},170,0.5,35,function(Q)return a7(Q,function(p)return y.T(p)==3 end)end},
storm={{'Ğ£'},{'öUN  İBrdèA{c} BÈ@ éñu=]LFLBELå.'},60,0.85,25,function()return true end},blaze={{'öPê^L'},{'ØdPI&ÊCóHı qdèA{c} DME[ChFAzfó^îKTwÍ.'},100,0.75,30,function(C,v)return v.class>=2 end},
dam={{'ÀGİtiÉ'},{'Ài&ÒCdèA{c} jÒNMAÍÉHöXAíAVõ BpJAÏDFfBòÒCÑÙ.'},110,0.7,35,function(Q)return a7(Q,function(p)return y.W(p)and y.W(p)~=0 or y.T(p)==2 end)end},
stone={{'Ğœ'},{'ö LhIY dG+]{c} DMEAyùHú×ME&İVÌõ ÈÿHÀGÑ„ÍñAuKEôçJ.'},80,0.8,20,function(Q)return dH(Q,771,4)==1 end},
}local c4={'tsunami','quake','volcano','storm','blaze','dam','stone'}aR.KIND=ax
local function aF(e,s)if e.energy<s+4 then b.err=c('ø .');return false end;e.energy=e.energy-s;return true end
local c7={{{'öÙêËõ^ pMt(30 @)'},function(e,ae)
if not aF(e,30)then return false end
local s=1+o(4);aV(ae.cid,14);aQ(e,12,8);ap.gainCraft(e,12,3)if aj then aj.add(c('Ğ‘uAtdèC')..az(ae.cid)..c('HĞ˜-L pMRRÙÿ@Bõ*')..s..'.')end
b.err=c('öRÙÿ@Bõ*')..s..c('HúÛÆ@FYİKBDy.')end},{{'÷Ë[Á +G'},function(e)_.keep=M();aQ(e,-6,4);b.err=c('öR=BóXFWABó-ÃÏe.')end},
{{'Ğ£B dèArhù'},function(e)e.satiety=H(10,(e.satiety or 50)-15);aQ(e,-8,6);b.err=c('şGAL&PHöNSC&TFåA.')end},
}for d,J in pairs(ax)do bo.KINDS[d]={weeks=4,care=-1,econ=-4,t=J[1],x=J[2],e={'Ğ“èézY &VçÍù*LÈ&ÇO^pİÙFÌfzêFAùhfBõB.'},o=c7}end
function aR.strike(a5,w)local J,v,e=ax[a5],y.Cities()[w],b.person
if not J or not v or v.ghost then return false end
local cA=y.S(b.hero)==w and not(b.jailed and b.jailed())for p=#be.mods,1,-1 do local ai=be.mods[p];if ai.cid==w and ai.ruin then table.remove(be.mods,p)end end
_.hits[w]={k=a5,d=M(),y=b.year,n=v.live or v.pop}be.mods[#be.mods+1]={cid=w,clean=-5,care=-5,safe=-3,econ=-26,left=J[3],total=J[3],ruin=1}v.basePop=v.basePop or v.pop;v.live=H(40,V((v.live or v.pop)*J[4]));v.pop=v.live;v.children,v.seniors=nil,nil
local an=a1.ownedHome[w];local bK
if an then an.cond=H(1,(an.cond or 5)-3-o(4));an.tenant=false;bK=c('ö +]LÇÁ.')end
for C,m in ipairs(b.Biz.firms)do if m.cid==w then m.cond=H(1,m.cond-4);m.stock=V(m.stock/3);m.idle=2;bK=c('öCÎELDJM.')end end
for C,a in ipairs(b.Know.contacts)do if a.cid==w then a.trust=P((a.trust or 20)+(cA and 8 or 0),0,100)end end
bo.spawn(a5,w)b.layerKey=nil
if bK then b.log(c('À'),az(w)..': '..bK)end
if cA then
if a1.lease and a1.lease.cid==w and o(2)==1 then a1.lease=nil;a1.syncHousing()end
local dK=b.Goods and b.Goods.has('safe')and 8 or 0
if o(100)<=J[5]-dK then e.health=H(4,e.health-14-o(16));b.Body.hurt(e,({'ribs','arm','leg','head'})[o(4)],A(J[1])..'.')end
if e.alive and o(100)<=2 then b.Body.die('luck',A(J[1])..c('HĞ“è DG@BÅBU.'));return true end
if aj then aj.add(A(J[1])..': '..az(w)..c('HöfBÙ.'),true)end
end
return true
end
function aR.text(w)local Q=_.hits[w]if not Q or aj.ruinLevel(w)<=0 then return nil end
return A(ax[Q.k][1])..', '..Q.y,T.say(ax[Q.k][2],{c=w})..c(' şEufÍI@B')..b.num(Q.n)..c(' .')
end
local dD=aj.ruinText
function aj.ruinText(w)local q,G=aR.text(w);if q then return q,G end;return dD(w)end
T.add({dm_omen={thing=true,t={'÷ÖBXß'},x={'Ğ“è {c}FJ=CGH÷ÖByAXKE+GFAOBWêHÀù =KEóJ=çH÷ÙoBiKBÖJõK.'},o={
{{'÷ßËhBBÿBLÒ'},function(e)_.keep=M();aQ(e,0,6);return c('÷uBÄHúÛÆ@FÏ×BBçN.')end},
{{'Ğ£Ë&=Îõ'},{stress=-2},{'Ğ‘@UfÅI&[MFGAÅI&THĞ ËDG.'}},{{'ÀuuæJ'},function(e)if o(10)<=e.stats[5]then _.warn=true;aV(y.S(b.hero)or 1,8);return c('öRMBBiİBLMHøAŞê^á.')end;return c('÷UIpÄM*û÷ÖêHÀoÃwuOõü.')end}}},
dm_come={t={'Ğ“èFWZGçU'},x={'öfSMBÖ ÑZF×tUCjEpH{c}*ÓùAYYUŞFA+Ïtq=Á UHĞ£ WXùANuHûöfLÏË@BiU?ü'},o={
{{'ãJIpMfs25 @'},function(e)if not aF(e,25)then return false end;local a=y.S(b.hero);aV(a,10);aQ(e,10,0);for C,ai in ipairs(be.mods)do if ai.cid==a and ai.ruin then ai.left=H(1,ai.left-6)end end;return c('ıRNqiİÊIùP~ÓùHÀX =^YBÒÍqûúİZü.')end},
{{'úËhB& s$20'},{cash=-20,fame=12,mood=10,honor=3},{'Ğ¥ JMBAáHö]ZCMBåñ.'}},{{'Ğ˜QFÃDMIÜ '},function(e)local s=6+o(24);e.cash=e.cash+s;aQ(e,-14,10);if b.Street then local i=b.Street.get();i.rep=aa(100,i.rep+2)end;if o(4)==1 then b.EduLaw.openCase(y.S(b.hero),c('ĞœèÁD['),60,30,3);return c('ø ')..b.dollars(s)..c('HÚZRrYÁ Qz.')end;return c('ø ')..b.dollars(s)..c('éUW^W@.')end},
{{'ÀGDEÆBEÓù'},{mood=-8},{'øADhCP*ûĞœfqÁHıõ Ù]ü.'}}}},})local dC=a1.onHexEnter
function a1.onHexEnter(Q)dC(Q)
local a=y.S(Q);local j=a and _.hits[a]if j and aj.ruinLevel(a)>25 and _.met[a]~=j.d and j.d<M()then _.met[a]=j.d;if T.push('dm_come',{c=a})then _.door=true end end
end
function aR.door()if _.door then _.door=nil;return T.q[1]~=nil end end
local function dl(e)
local r=_.plan
if r then
if M()<r.d then return end
_.plan=nil
if r.c==y.S(b.hero)and _.warn then _.warn=nil;aV(r.c,15)end
local a2=e.cash
aR.strike(r.k,r.c)if e.alive and r.c==y.S(b.hero)and not(_.keep and M()-_.keep<15)then local s=aa(V(a2*0.2),150);if s>0 then e.cash=e.cash-s;b.log(c('À'),c('ÀX pM]DMI')..b.dollars(s))end end
return
end
if M()<60 or o(64)>1 or bo.pending then return end
local am=y.Cities()local w=o(7)==1 and y.S(b.hero)or o(#am)local v=am[w]if v.ghost or aj.ruinLevel(w)>0 then return end
local aP={}for C,d in ipairs(c4)do if ax[d][6](v.cells[1],v)then aP[#aP+1]=d end end
if#aP==0 then return end
_.plan={k=aP[o(#aP)],c=w,d=M()+7+o(7)}if w==y.S(b.hero)and o(3)>1 then T.push('dm_omen',{c=w})end
end
local n={list={},next=90}local t={}b.Great=t
local aq={rail={{'Ğ–PÜY~+G'},90,{'LÜAEÏçdGÕ'},1840},
road={{'Ğ‘y~+G'},70,{'ô*ËDÇCB'},1900},dam={{'Ài&rÑGäù'},110,{'JiABÔRôçJ'},1890},
light={{'Ğœ'},40,{'ÜÉ^N BZd'},0},mast={{'Ğ '},60,{'ÊAJVSëM'},1922},air={{'ĞÑ'},100,{'yÁéy^'},1925},
stat={{'Ğœ'},35,{'d+DIBíÜCrÑ„ZJÙ'},0},park={{'ØLuO'},45,{'DR BY'},1880},star={{'ú'},55,{'ÁÉFWfBÉCV'},0},
}local bR={'rail','road','dam','light','mast','air','stat','park','star'}t.WORK=aq
local c_={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function t.mast()for C,h in ipairs(n.list)do if h.k=='mast'and h.e then return true end end end
local function K(w,d)for C,h in ipairs(n.list)do if h.c==w and(not d or h.k==d)then return h end end end
t.of=K
local function b7(w,d)local Q=y.cityHex(w)if d=='rail'or d=='road'then return Q end
local cQ={};for C,h in ipairs(n.list)do cQ[h.h]=true end
local function a3(p)if y.S(p)or y.W(p)~=nil or cQ[p]then return false end;for J=1,6 do local D=y.near(p,J);if D and y.road(p,D)then return false end end;return true end
local bP={light=function(p)return a7(p,function(D)return y.W(D)==0 end)end,star=function(p)return y.T(p)>=2 end,dam=function(p)return y.T(p)>=2 or a7(p,function(D)return y.W(D)end)end,park=function(p)return y.B(p)==1 or y.T(p)==3 end,air=function(p)return y.T(p)==1 end}
return a7(Q,function(p)return a3(p)and(not bP[d]or bP[d](p))end,2)end
local function aJ(w,d)return y.roadPath(y.cityHex(w),d=='rail'and function(p)local a=y.S(p);return a and a~=w and y.Cities()[a].station end or function(p)local a=y.S(p);return a and a~=w and y.Cities()[a].class>=aa(3,y.Cities()[w].class+1)end)end
function t.fits(w,d)local v,h=y.Cities()[w],aq[d]if v.ghost or b.year<h[4]or K(w,d)then return false end
if d=='rail'then return not v.station and aJ(w,d)~=nil end
if d=='air'then return not v.air and v.class>=2 and b7(w,d)~=nil end
if d=='road'then return aJ(w,d)~=nil end
return b7(w,d)~=nil
end
local function bL(h)return aq[h.k][2]end
function t.start(w,d,bs)local h={k=d,c=w,h=b7(w,d),p=0,y=b.year,me=0,st=0,my=bs or nil}n.list[#n.list+1]=h;b.layerKey=nil
b.log(c('öPT~DGT'),A(aq[d][1])..': '..az(w)..c('HãifYMÄ.'))
bo.news=A(aq[d][1])..': '..az(w)return h
end
local function cp(h)local v=y.Cities()[h.c]if h.k=='rail'then local j=aJ(h.c,'rail');if h.r then j=h.r elseif j then h.r=j end;if j then y.layRail(j)end
elseif h.k=='air'then v.air,v.futureAir=true,nil
elseif h.k=='road'and not h.r then h.r=aJ(h.c,'road');if h.r then y.paveRoad(h.r,4)end end
end
function t.name(h)return A(aq[h.k][1])..(h.nm and' Â«'..h.nm..'Â»'or'')end
local function X(h)h.e=b.year;cp(h)if h.me>=25 then h.nm=b.person.name;aV(h.c,25);aQ(b.person,20,-15);if aj then aj.add(c('şDGV*')..A(aq[h.k][1])..', '..az(h.c)..c('HøASCeC.'))end end
b.log(c('öPT~DGT'),t.name(h)..', '..az(h.c)..c('*iİZHĞ¢òIÍI')..A(aq[h.k][3])..'.')bo.news=t.name(h)..': '..az(h.c);b.layerKey=nil;cZ.refresh()if y.S(b.hero)==h.c then T.push('gw_open',{n=A(aq[h.k][1]),c=h.c})end
end
local function bv(h,s)h.p=h.p+s;if h.p>=bL(h)and not h.e then X(h)end end
function t.give(h,s)local e=b.person
if e.cash<s then b.err=c('øCQÔ=.');return false end
return z.tx(function()e.cash=e.cash-s;h.me=h.me+V(s/8);aV(h.c,H(1,V(s/25)));b.err=c('şhBBtUHörpÄMBtOqÕSP.');bv(h,s/8);return true end)
end
function t.work(h)local e=b.person
if y.S(b.hero)~=h.c then b.err=c('÷GìtdèC')..az(h.c)..'.';return false end
if h.day==M()then b.err=c('÷&ğCiJiY.');return false end
if e.energy<30 then b.err=c('øğ×30 XGD.');return false end
if not de.spend(300)then return false end
return z.tx(function()h.day=M();e.energy=e.energy-26;local cL=6+y.Cities()[h.c].class;e.cash=e.cash+cL;h.me=h.me+1;ap.gainCraft(e,4,1)b.err=c('÷  : +')..b.dollars(cL)..'. '..A(({{'öfLÈ@BDEYùËêó^BXRÌÓ*L O]M Á.'},{'ÀGJ YoñM yùCÅELÄ.'},{'÷ ÍR×ñuO^dèHúÛàÔPÁ.'}})[o(3)])
bv(h,1.5);if o(5)==1 then T.push('gw_'..({'find','risk','song'})[o(3)],{c=h.c,n=A(aq[h.k][1])})end
return true
end)end
t.COST=150
function t.propose(w,d)local e=b.person
local dx=b.Politics and b.Politics.mayorCid==w
if#n.list>0 then for C,h in ipairs(n.list)do if h.c==w and not h.e then b.err=c('Ğ“è ğCDGSHşCPêCDGBJqÛjLU.');return false end end end
if not dx and b.Politics and b.Politics.getFame(w)<25 then b.err=c('öRõFWAKQ*Ì&ÅVDI25.');return false end
if e.cash<t.COST then b.err=c('ÀGKBòÒRV*')..b.dollars(t.COST)..'.';return false end
return z.tx(function()e.cash=e.cash-t.COST;local h=t.start(w,d,true);h.me=15;bv(h,12);aV(w,8);b.err=c('Ğ§NÁ íÓHÀNÒ^Wwp@BÒ.');return true end)end
local function dh()for C,h in ipairs(n.list)do if h.c==y.S(b.hero)and not h.e then return h end end end
local function bm(s)return function()local h=dh();if h then bv(h,s)end end end
T.add({gw_open={t={'ú'},x={'úÅFhZTFÇI&ñGwÌH{n}*dZ[HøOùfjÇFhqòİAWp.'},o={
{{'Ğ‘Itò[]'},{mood=12,fame=3},{'øAÖÿ^Ñ„ZJÑ„Bf+]rWHıqYõKáÿ.'}},{{'ÀoBVõFWAOWd'},{mood=10,stress=-14},{'÷ZG TM*ûĞ¯ ZCõõFWAü.'}}}},
gw_find={t={'ÀX Ñ„ÕhZ'},x={'ı L HöÌBÓY~ùF^ŞAUFB&DS.'},o={{{'úËt'},function(e)bm(-3)();aV(y.S(b.hero)or 1,8);aQ(e,10,0);return c('÷GìDMA&=ÎõHÀùADKL DÈFÍBLÆS.')end},{{'ÀèËez'},{cash=35,honor=-3},{'Ğe DÌ BÁ DÇCÖVd.'}},{{'ØGËÖJVF&áD'},function()bm(4)();return c('÷ Zç~BXV^eoHÀEUh]Vá]D&LÁ.')end}}},
gw_risk={t={'÷GwdS'},x={'ÀGJ U*Ï×UIwJOåFÍBjQFLìUÛQSŞ.'},o={{{'Ğ–QFWEY+'},function()bm(1)();return c('Ğ‘UÛQ@ŞHÀGJ ZF×LZ]D.')end},{{'Ğ£UIwJOå'},function(e)if o(2)==1 then bm(10)();return c('úÈHöfÿÁ +çÖX@BZKd.')end;bm(-12)();e.health=H(5,e.health-10);return c('Ğ£d P VõHĞ¥GFÃVõ.')end}}},
gw_song={t={'úu &Í'},x={'÷GwPwK&MCBuKHıZ-ÃpPFBJÛäV@ëLQ.'},o={
{{'À'},function(e)aQ(e,12,-12);bm(2)();return c('ÚCÖuAJiAAtÙ.')end},{{'ãTËEdèRO'},{fame=4,mood=6},{'÷MBBLTMBMù*ûĞRÛÏ^+ü.'}}}},
})local ck={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local cl={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local cd={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local dd={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function t.sign(d,f,g,a8)for C,j in ipairs(ck[d]or cd)do a8(f,g,j)end
for C,j in ipairs(cl[d]or cl.crane)do b.ink(f+j[1],g+j[2],j[3],j[4])end
end
function t.busy(p)for C,h in ipairs(n.list)do if h.h==p then return true end end end
local function dF(f,g,j)for d=1,#j-3,2 do b.line(f+j[d],g+j[d+1],f+j[d+2],g+j[d+3])end end
function t.mark(p,f,g,a8)for C,h in ipairs(n.list)do if h.h==p then
local i=not h.e and cd or ck[h.k]if i then
local aT,aU=0,0
if h.k=='rail'or h.k=='road'then aT,aU=-30,12 else b.cut(f-24,g-20,48,38)end
t.sign(not h.e and'crane'or h.k,f+aT,g+aU,a8)end
end end
local a=y.S(p)if a and aj.ruinLevel(a)>10 then
for C,j in ipairs(dd)do a8(f,g,j)end
b.cut(f+4,g-14,13,15);a8(f,g,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});a8(f,g,{6,2,15,-9});a8(f,g,{8,-8,14,2})end
end
function t.note(p)for C,h in ipairs(n.list)do if h.h==p and not y.S(p)then return t.name(h)..', '..az(h.c)..'. '..(h.e and c('úİÃt')..h.e..c('. şÁ: ')..A(aq[h.k][3])or c('÷GTFdZE&')..aa(99,V(h.p/bL(h)*100))..'%')..'.'end end
end
local function ca(e)if not b.noEvents and e.alive then dl(e)end
for C,h in ipairs(n.list)do if not h.e then bv(h,(0.5+y.Cities()[h.c].class*0.22)*(aj.ruinLevel(h.c)>30 and 0.3 or 1))end end
if b.noEvents or M()<n.next then return end
n.next=M()+420+o(420)
local b5=0;for C,h in ipairs(n.list)do if not h.e then b5=b5+1 end end
if b5>=3 or#n.list>=24 then return end
for C=1,12 do
local w=o(5)<=2 and y.S(b.hero)or o(#y.Cities());local d=bR[o(#bR)]if t.fits(w,d)and not(K(w)and not K(w).e)then t.start(w,d);return end
end
end
local function dg(v)for C,h in ipairs(n.list)do if h.c==v.id then
local F=h.e and c_[h.k]or{econ=7}v.econMod=(v.econMod or 0)+F.econ
for C,f in ipairs({'clean','care','safe'})do if F[f]and v.d[f]then v.d[f]=P(v.d[f]+F[f],1,10)end end
end end
end
local function bG()
local w,e=y.S(b.hero),b.person
if w and y.Cities()[w].ghost then w=nil end
b.header(c('öPêCDGê'),c('ZFÃäÁë&T'))for d,h in ipairs({'dam','light','crane','mast','star','stat','park'})do t.sign(h,42+(d-1)*66,122,dF)end
b.ink(8,140,464,2)b.tabs({c('Ğ˜KBîß'),c('À')})if t.sel and n.list[t.sel]then
local h=n.list[t.sel]b.bold(16,212,t.name(h),448,22);b.text(16,242,az(h.c)..(h.e and c(' siİÃt')..h.e or c(' sYQEt')..h.y),448,18)
b.bar(272,c('Ğ“'),h.e and 100 or aa(99,V(h.p/bL(h)*100)),100)local g=b.wrap(c('şÁ: ')..A(aq[h.k][3])..c('. ö  ')..h.me..(h.me>=25 and c('HĞ˜~Ô&S.')or c('  25FZf~LME&S.')),306,444,26)+10
if not h.e then
b.btn(8,g,464,60,c('úJiËhqs5 '),function()t.work(h)end)b.btn(8,g+68,228,60,c('ş $25'),function()t.give(h,25)end);b.btn(244,g+68,228,60,c('ş $100'),function()t.give(h,100)end)
end
b.btn(8,g+136,464,60,c('ÚTË&T'),function()b.sel,b.center,b.layerKey=h.h,h.h,nil;b.screen='map'end)b.bottom(function()t.sel=nil end);return
end
if b.filter==1 then
if#n.list==0 then b.wrap(c('ÚìOÃOóçPWçjDGSHãéX-AAÙWCNÁëDJYFAÏ×uÈæÏ.'),220,444,26)end
local q,G=b.pager(620,#n.list,6)for d=q,G do local h=n.list[#n.list+1-d];local g=208+(d-q)*67
b.card(8,g,464,61,function()t.sel=#n.list+1-d end)b.bold(20,g+7,t.name(h),440,19);b.text(20,g+34,az(h.c)..' Â· '..(h.e and c(' ')..h.e or c('dZE&')..aa(99,V(h.p/bL(h)*100))..'%'),440,17)end
elseif not w then b.wrap(c('ÀuÊËYEdèFAçÍIU.'),220,444,26)else
local g=b.wrap(az(w)..c('HÀGKBòÒRVrîK$150FMCdè DGK]X-oHĞ‘DÇFÍBLÏQ.'),210,444,24)+6
t.c=t.c and t.c.d==M()and t.c.i==w and t.c.n==#n.list and t.c or(function()local S={};for C,d in ipairs(bR)do if t.fits(w,d)then S[#S+1]=d end end;return{d=M(),i=w,n=#n.list,l=S}end)()for C,d in ipairs(t.c.l)do if g<650 then b.btn(8,g,464,44,A(aq[d][1]),function()
b.confirm(A(aq[d][1])..'?',c('Ğ“èqÑÃÕD*')..A(aq[d][3])..c('HĞ¦&eçÈA')..b.dollars(t.COST)..'.',function()if t.propose(w,d)then t.sel=#n.list end end,c('À'))end);g=g+49 end end
end
b.bottom(b.back)end
z.reg('great',{reset=function()_=bT();n={list={},next=90};t.sel,t.c=nil,nil end,week_end=ca,city_mod=dg,extra=function()return{q=_,g=n}end,setExtra=function(f)_=bT();for d,x in pairs(f.q or{})do _[d]=x end
n=f.g or{list={},next=M()+90};n.list=n.list or{};t.sel,t.c=nil,nil
if#y.Cities()>0 then for C,h in ipairs(n.list)do if h.e then cp(h)end end end
end,deal_cards=function(cs)cs[#cs+1]={c('öPêCDGBDJÉ'),function()t.sel=nil;b.open('great',1)end}end,screens={great=bG},})
end
