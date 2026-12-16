local H=L17
do
local a=H.V
local aq=a.Iso
local ag,L,t,am,dL=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.abs
local c=a.L
local ac,a5=aq.path,aq.mark
local _={}a.Pen=_
local ao,ay,be=math.sin,math.cos,math.pi
local bE,bo={},{}
function _.show(aa,dI,dJ,aW,aX,a2,bj)local P=bE[aa]if not P then
bj=bj or{0.5,0.5,0,0}aq.begin(dI,dJ,aW,aX,bj[1],bj[2],bj[3],bj[4]);aq.at(0,0)local dl=aq.lod;aq.lod=0
a2()aq.lod=dl
P=aq.tidy(14);aq.out={}bE[aa]=P;bo[#bo+1]=aa
if#bo>4 then bE[table.remove(bo,1)]=nil end
end
if a.dry then return end
aq.show(P)end
function _.forget()bE,bo={},{}end
local function by(f,d,K,G)ac({f,d,f+K,d,f+K,d+G,f,d+G,f,d});a5({f,d,f+K,d,f+K,d+G,f,d+G})end
local function cg(b,dB)
for R=1,dB or 2 do
local x,u={},#b
for g=1,u,2 do
local e,m=b[g],b[g+1];local k,y=b[g+2]or b[1],b[g+3]or b[2]local V=#x;x[V+1],x[V+2],x[V+3],x[V+4]=e*0.75+k*0.25,m*0.75+y*0.25,e*0.25+k*0.75,m*0.25+y*0.75
end
b=x
end
return b
end
local function an(b,bg,cO,ai)
local cb,b6=1e9,-1e9
for g=2,#b,2 do cb=L(cb,b[g]);b6=t(b6,b[g])end
local aR,b4,cv={},false,0
local function P()if#aR>=4 then ac(aR)end;aR={}end
for d=ag(cb)+1,ag(b6),bg do
local aL,u={},#b
for g=1,u,2 do
local e,m,k,y=b[g],b[g+1],b[g+2]or b[1],b[g+3]or b[2]
if(m<=d)~=(y<=d)then aL[#aL+1]=e+(k-e)*(d-m)/(y-m)end
end
table.sort(aL)if#aL~=cv then P()end
cv=#aL
for g=1,#aL-1,2 do
local e,m=aL[g],aL[g+1]if cO then e=e+(m-e)*(1-cO)*(1+(d*7%5-2)*0.12);if ai then m=m-(m-e)*ai end end
if m-e>=1 then
if b4 then e,m=m,e end;b4=not b4
if#aL>2 then ac({e,d,m,d})else local V=#aR;aR[V+1],aR[V+2],aR[V+3],aR[V+4]=e,d,m,d end
end
end
end
P()end
local function Z(b,ab,cT)if cT then b=cg(b,cT)end
if ab==1 then an(b,1)elseif ab==3 then an(b,3,0.45)elseif ab==4 then an(b,3)end
local x={};for g=1,#b do x[g]=b[g]end;x[#x+1]=b[1];x[#x+1]=b[2]ac(x);a5(b)end
local function cM(f,d,e,m,u)local b={};u=u or 14;for g=0,u-1 do local h=g/u*2*be;b[#b+1]=f+e*ay(h);b[#b+1]=d+(m or e)*ao(h)end;return b end
local function a0(f,d,E,ab,m)Z(cM(f,d,E,m,E>60 and 44 or E>12 and 20 or 12),ab or 1)end
local function ca(aW,aX,aS,a9,ba,aG,ab)local y=t(1,((a9-aW)^2+(ba-aX)^2)^0.5);local e,m=(a9-aW)/y,(ba-aX)/y
Z({aW-e*aS*0.6-m*aS,aX-m*aS*0.6+e*aS,a9+e*aG*0.6-m*aG,ba+m*aG*0.6+e*aG,a9+e*aG-0,ba+m*aG,a9+e*aG*0.6+m*aG,ba+m*aG*0.6-e*aG,aW-e*aS*0.6+m*aS,aX-m*aS*0.6-e*aS},ab)
end
local function dv(f,d,K,G,bg)for e=bg,K+G-1,bg do ac({f+L(e,K),d+t(0,e-K),f+t(0,e-G),d+L(e,G)})end
end
local function dj(f,d,K,G,bg)aq.hatch(f,d,f,d+G,f+K,d+G,f+K,d,bg or 3)end
_.box,_.shape,_.ball,_.limb,_.slope,_.lines,_.oval,_.soft,_.path,_.mark=by,Z,a0,ca,dv,dj,cM,cg,ac,a5
function _.solid(f,d,K,G)Z({f,d,f+K,d,f+K,d+G,f,d+G},1)end
function _.tree(f,d,p,dd)aq.tree(f+d,d-f,p,dd)end
function _.man(f,w,G,F)F=F or{}local g=G/100
local function n(e)return f+e*g end
local function o(m)return w-m*g end
local y,a1=F.face or 1,F.coat or 1
local bx=F.arms or{15,46,-15,46}local function cP(ci,bD,v,ab)local cH,cI=(ci+bD)/2+(bD>=ci and 3 or-3),(74+v)/2-5
a0(n(bD),o(v),t(1,3.4*g),2);ca(n(cH),o(cI),3.8*g,n(bD),o(v),3*g,ab);ca(n(ci),o(73),4.8*g,n(cH),o(cI),4*g,ab)end
if F.hold then F.hold(n,o,g)end
cP(9*y,bx[1]*y,bx[2],a1)local v=89
if F.hat=='cap'then Z({n(-8),o(v+3),n(-7),o(v+9),n(0),o(v+11),n(7),o(v+9),n(8),o(v+4),n(8+5*y),o(v+3),n(-8+5*L(0,y)),o(v+3)},1)elseif F.hat=='bowler'then Z({n(-12),o(v+3),n(12),o(v+3),n(12),o(v+5),n(7),o(v+5),n(6),o(v+11),n(-6),o(v+11),n(-7),o(v+5),n(-12),o(v+5)},1)
elseif F.hat=='top'then Z({n(-12),o(v+3),n(12),o(v+3),n(12),o(v+5),n(7),o(v+5),n(7),o(v+18),n(-7),o(v+18),n(-7),o(v+5),n(-12),o(v+5)},1)elseif F.hat=='helm'then Z({n(-9),o(v+2),n(9),o(v+2),n(8),o(v+8),n(1),o(v+12),n(0),o(v+16),n(-1),o(v+12),n(-8),o(v+8)},3)
elseif F.hat=='scarf'then Z({n(-8),o(v-8),n(-9),o(v+4),n(0),o(v+10),n(9),o(v+4),n(8),o(v-8),n(5),o(v-2),n(5),o(v+3),n(-5),o(v+3),n(-5),o(v-2)},4)elseif F.fem then Z({n(-9),o(v-6),n(-9),o(v+5),n(-3),o(v+10),n(4),o(v+10),n(9),o(v+5),n(9),o(v-6),n(6),o(v-2),n(5),o(v+4),n(-5),o(v+4),n(-6),o(v-2)},1)
else Z({n(-8),o(v),n(-7),o(v+7),n(0),o(v+10),n(7),o(v+7),n(8),o(v),n(5),o(v+4),n(-5),o(v+4)},1)end
if F.back then a0(n(0),o(v),7.4*g,1)else
if G>=60 then ac({n(2*y-3),o(v),n(2*y-1),o(v)});ac({n(2*y+2),o(v),n(2*y+4),o(v)});ac({n(2*y),o(v-4),n(2*y+3),o(v-4)})end
a0(n(0),o(v),7.4*g,2,8*g)end
if a1~=2 and G>=56 and not F.back then Z({n(-3),o(80),n(3),o(80),n(1),o(66),n(0),o(64)},2)end
if F.belt then Z({n(-9),o(53),n(9),o(53),n(9),o(50),n(-9),o(50)},a1==1 and 2 or 1)end
if F.fem then Z({n(-9),o(78),n(9),o(78),n(8),o(60),n(15),o(16),n(-15),o(16),n(-8),o(60)},a1)
else Z({n(-10),o(78),n(10),o(78),n(11),o(60),n(11),o(44),n(-11),o(44),n(-11),o(60)},a1)end
local dk=F.legs or(a1==1 and 4 or 1)local dz=F.step and 7 or 0
for p=-1,1,2 do local as=p*(5+dz)Z({n(as-3),o(3),n(as+3+4*t(0,y)),o(3),n(as+3+4*t(0,y)),o(0),n(as-3-4*t(0,-y)),o(0),n(as-3-4*t(0,-y)),o(3)},1)
Z({n(p*5-4.4),o(F.fem and 17 or 45),n(p*5+4.4),o(F.fem and 17 or 45),n(as+3.4),o(3),n(as-3.4),o(3)},F.fem and 2 or dk)end
cP(-9*y,bx[3]*y,bx[4],a1)end
function _.house(f,w,p,ae)local K,y,G,E=p,p*0.6,p*(ae and 0.9 or 0.45),p*0.42
Z({f-K*0.24,w-G*0.2-1,f-K*0.24,w,f-K*0.08,w,f-K*0.08,w-G*(ae and 0.35 or 0.7),f-K*0.24,w-G*(ae and 0.35 or 0.7)},1)
for O=0,ae and 2 or 0 do for g=0,1 do local e,m=f-K*0.5+K*(0.12+g*0.5),w-G*(ae and 0.42+O*0.2 or 0.75);if not(O==0 and g==0 and not ae)then by(e,m,K*0.16,p*0.13)end end end
by(f+K*0.2,w-G-E-p*0.16,p*0.1,E*0.7)local e,m,k=f-K*0.56,f+K*0.5,w-G
Z({e,k,e+y*0.35,k-E,m+y*0.1,k-E,m,k},4)
aq.hatch(m,k,m+y*0.5,k-3,m+y*0.5,w-3,m,w,3);ac({m,w,m+y*0.5,w-4,m+y*0.5,k-4,m+y*0.1,k-E});a5({m,w,m+y*0.5,w-4,m+y*0.5,k-4,m+y*0.1,k-E,m,k})by(f-K*0.5,k,K,G)end
function _.water(f,d,e,m)for g=-1,1 do ac({f-e*0.5+g*5,d+g*m*0.42,f+e*0.4+g*4,d+g*m*0.42})end;Z(cg({f-e,d+2,f-e*0.5,d-m,f+e*0.4,d-m*0.8,f+e,d-2,f+e*0.6,d+m,f-e*0.5,d+m*0.8}),2)end
function _.wheat(f,d)local b={};for g=-1,1 do local e=f+g*8;for x,z in ipairs({e,d,e,d-15,e-3,d-19,e,d-12,e+3,d-18,e,d-9,e-4,d-14,e,d-7,e,d})do b[#b+1]=z end end;ac(b)end
function _.hill(f,d,K,G)local b={};for g=0,8 do local B=g/8;b[#b+1]=f-K+2*K*B;b[#b+1]=d-G*ao(be*B)end;for g=5,7 do local B=g/8;local e,m=f-K+2*K*B,d-G*ao(be*B);ac({e,m+2,e+4,m+G*0.55});ac({e-5,m+1,e,m+G*0.6})end;ac(b);a5(b)end
function _.lamp(f,w,G)Z({f-7,w-G,f+7,w-G,f+5,w-G+14,f-5,w-G+14},2);Z({f-9,w-G,f,w-G-7,f+9,w-G},1)for g=0,6 do local e=be*(0.1+g*0.8/6);ac({f+ay(e)*14,w-G+8+ao(e)*12,f+ay(e)*30,w-G+8+ao(e)*26})end
_.solid(f-1.5,w-G+14,3,G-14);_.solid(f-5,w-5,10,5)
end
local cs={{'ù '},{'öFÓÖğwT'},{'Ğ¥*EQe'},{'Ğ‘ÿ!'}}function _.seal(a8,dH)local f,d=240,190
_.show('seal'..a8,60,92,420,290,function()if a8==0 then
for h=-1,1,2 do local e=f+h*40
for g=0,4 do ac({e-24,d-46+g*20+h*3,e+24,d-46+g*20+h*3})end
local a4,cL=f+h*9,f+h*78
Z({cL,d-72+h*4,a4+h*4,d-72-h*4,a4-4,d-50,a4+5,d-30,a4-5,d-8,a4+6,d+14,a4-4,d+36,a4+3,d+66,cL,d+70+h*4},h>0 and 3 or 2)
end
return
end
for x=0,5 do ac({f-19,d-8+x,f-6,d+8+x,f+22,d-22+x})end
a5({f-20,d-8,f-6,d+14,f+23,d-22,f+22,d-16});a5({f-20,d-9,f-5,d+6,f-6,d+14})a0(f,d-2,33,2);a0(f,d-2,37,1)if a8==3 then a0(f,d-2,43,2)end
if a8>=2 then for h=-1,1,2 do for g=0,8 do
local e=be*(0.42-g*0.12);local aO,aP=f+h*ay(e)*60,d-2+ao(e)*60
local dD,z=-ao(e)*h,-ay(e)*-1
local aA,aB=h*(ay(e)*0.55+ao(e)*0.85),ao(e)*0.55-ay(e)*0.85
Z({aO,aP,aO+aA*9-aB*5,aP+aB*9+aA*5,aO+aA*21,aP+aB*21,aO+aA*9+aB*5,aP+aB*9-aA*5},h*(dD+z)>0 and 1 or 3,1)
aA,aB=h*(-ay(e)*0.5+ao(e)*0.8),-ao(e)*0.5-ay(e)*0.8
Z({aO,aP,aO+aA*7-aB*4,aP+aB*7+aA*4,aO+aA*15,aP+aB*15,aO+aA*7+aB*4,aP+aB*7-aA*4},1,1)end end end
for h=-1,1,2 do Z({f+h*4,d+36,f+h*26,d+30,f+h*40,d+84,f+h*27,d+78,f+h*20,d+90},h>0 and 4 or 2)end
if a8==3 then for g=0,35 do local e=g*be/18;local E,p=g%2==0 and 92 or 100,g%2==0 and 112 or 106;if ao(e)<0.75 then ac({f+ay(e)*E,d+ao(e)*E*0.9,f+ay(e)*p,d+ao(e)*p*0.9})end end end
end)a.bold(10,296-a.oy,dH or c(cs[a8+1][1],cs[a8+1][2]),460,30,true)
end
local af={over=nil,seen={}}a.Rules=af
local bt={}af.PAGE=bt
function af.add(aa,dn,...)bt[aa]={dn,...}end
function af.page(aa,d)local cp={{'Ğ§ÆÏe'},{'ı '},{'Ğ§r ySÒ'}}
local E=bt[aa]for g=2,#E do
a.bold(16,d,c(cp[g-1][1],cp[g-1][2]),448,22);a.ink(16,d+30,60,2)d=a.wrap(c(E[g][1],E[g][2]),d+36,444,24)+12
end
return d
end
function af.gate(aa)local E=bt[aa]if af.seen[aa]and af.over~=aa then return false end
a.header(c(E[1][1],E[1][2]),c(''))af.page(aa,84)a.btn(8,600,464,70,c('À'),function()af.seen[aa]=1;af.over=nil;a.dirty=true end)return true
end
function af.mark(aa,f,d,a2)f,d=f or 440,d or 67
a.cut(f,d,30,28);a.box(f,d,30,28);a.bold(f,d+3,'?',30,20,true)
a.hit(f,d,30,28,a2 or function()af.over=aa end,'?')end
H.reg('art',{reset=function()af.over,af.seen=nil,{}end,extra=function()return af.seen end,setExtra=function(f)af.over,af.seen=nil,f or{}end,})
end
do
local a=H.V
local C,au,bv,c0=a.Scene,a.Jobs,a.Transit,a.Week
if not(C and au and bv)then return end
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c=a.L
local s,aH,aZ,T=a.World,a.Civic,a.Know,a.Hero
local J=C.dice
local function S(z)return c(z[1],z[2])end
local function D()return a.elapsed or 0 end
local r={cur=nil,next=21,no=0,road=0,work=14,count=0}a.Trip=r
function r.away()local k=r.cur;return k~=nil and s.S(a.hero)==k.c end
function r.hotel(j)local k=r.cur;if a.Runs and a.Runs.cur and a.Runs.cur.at and j==a.Runs.cur.to then return true end;return k~=nil and j~=nil and j==k.c and D()<=k.e+1 end
local function ak()local k=r.cur;return k and t(0,k.e-D())or 0 end
local aN={work={{'pÃ+jY'},{'Ğ¢ËÅTõKV+øFAÏ@ QVF~h+éCQ ìCÔ.'},5},
study={{' '},{'Ğ£KVZsQFhK DXV+A yøCDK~UÕ.'},8},fair={{'pÔDÕ'},{'À^yFhtäõA TñTHùELTÊVäo~UIéë'},4},
audit={{'ÅGï'},{'ö ËOğ yøWCYİÒ& yøËHĞ NSwI.'},5},aid={{' ÿ'},{'Ğ¢ËWCPzÃ[ßÈ eFJ+M.'},6},
}r.KIND=aN
local cZ={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bQ={{{'Ğ uJIé+DeÅEóÕ'},4,22,3,4,{craft=2},{'úpUMIÜMfIÌH÷ìeÚÁğDèë'},{stress=6},{'Ğ›OsUM+ÜMÎIrHöG&uJòr øZ.'},'work'},
{{'Ğ§& tÈADJ'},2,6,2,5,'pal',{'ı Ur DTÏRË JTMAFÍEz N.'},{mood=4},{'Ğ“Vh^AEáMHĞ¢êCLÖe.'},'work'},
{{'úDPÒWBeÏõ&@'},6,34,3,0,{stress=8},{'ùñõ jY tHöWÌFCNUd.'},nil,nil,'work'},{{'÷L&æÛÈ ó@G'},2,10,4,4,{fame=2,mood=6},{'ú& ñçFŞÁF]QäTM[ûşQü.'},{stress=10,p=-1},{'ÀJ TMdyHú ÑZ MACA@.'},'work'},
{{'ÙÄÊÁFÆVhİ'},5,14,2,0,{craft=2},{'Ğ¢UJIy^fFMCÄMApôUë'},nil,nil,'study'},{{'öNR SMZ M'},4,12,2,4,{craft=2},{'ùé]dOBDBÉËHĞ—PEZWfIë'},{energy=-4},{'öiÏòpàÛOHĞ‘Ì~TIáBfæU.'},'study'},
{{'ÙÊ×ŞÅGÑ„wh'},1,6,3,4,{fame=1,mood=6},{'ÀGÑ„whÚXMäTM[ûöKÑÆAtIrü.'},{stress=6},{'úzWBDJOøCUèHöCéCòpeD.'},'study'},
{{'ÀZñIÎ=ÅE'},3,8,2,5,'pal',{'öiuÑŠòA]yø&ËALÌ.'},{mood=4},{'Ğ¢NIÉLOUC×Á.'},'study'},
{{'úAC^y'},4,18,2,0,{mood=8},{'öRQAÏF~JdDKTÕFATÕF~JdKÁ ÍM.'},nil,nil,'fair'},
{{'öDÊ&×ÍED@Ø'},5,20,3,5,{fame=2},{'ı u=  D@BXHı-ÆÕ^sCuJøäD.'},{stress=5},{'ÀYò×H÷Ş^FCwI×.'},'fair'},
{{'Ğ ÊTñç'},2,8,2,5,'pal',{'úÏ TñÕRËRNÏò wZWBu*ë'},{mood=-2},{'ıñTAJòUH÷ÁK ÃÈ.'},'fair'},
{{'ÀY~UIVóÕ &Î='},2,8,4,6,{craft=3},{'Ğ§X&EUG GÓpÏHöË P^.'},{p=-2,stress=8},{'öfÚŞ^AÔHú@IÌ×F×Á.'},'fair'},
{{'ÀYİIC]ÛÈ'},5,16,2,4,{craft=2},{'úóäKCã Õ^AtIJ.'},{stress=6},{'ÀFOFOÍHĞ—PENIKLã.'},'audit'},
{{'ÀNwSÊApÛ'},4,22,2,0,{mood=2},{'ÀEËstFpÛCDE*äYpÁ]dT.'},nil,nil,'audit'},
{{'Ğ VhåÛVÿT'},2,6,3,5,'pal',{'ú M ÑàE×ŞBUCY.'},{stress=4},{'úæHĞ˜òñ@IÈ.'},'audit'},{{'ÀoİIyïKAÉjUS'},1,2,-4,0,'bribe',{'ıyïKÁçFpCQ.'},nil,nil,'audit'},
{{'ÀoİIõ ñN='},6,28,3,0,{fame=3,craft=2},{'ÀÎ=O jÁ D*HÀGDELVhS.'},nil,nil,'aid'},{{'úÑŠÊMOCh'},5,22,3,2,{trust=3,mood=6},{'ÙP^AøËFÁZätÈ&VZ.'},{health=-4},{'ş* JHúJÓfRQAL ÃAßÈë'},'aid'},
{{'ùåtÈ&tÁ'},3,12,2,5,'pal',{'Ğ§NÖs@IyALJòéCf.'},{mood=2},{'úAAìRÁ QHùCPMEóV.'},'aid'},
{{'ÀàİIEéZæî'},2,6,0,0,{stress=-12,mood=8},{'öij^ÄIGÓ]DßF]ßE~QÎ.'},nil,nil},{{'úáAAÜóøiZ+Ç$4'},1,2,0,0,'gift',{'ÀGØøRJ BfHöÕ WÍEë'},nil,nil},
}r.ACT=bQ
local cq={{''},{' ø'},{''},{'ø'},{''}}local function bZ(e,m)local aW,aX=s.xy(s.Cities()[e].cells[1]);local a9,ba=s.xy(s.Cities()[m].cells[1])
return t(1,math.abs(aW-a9)+math.abs(aX-ba))end
local function b8(e,m)local aC
for R,bL in ipairs(bv.listTickets(e,m))do if bL.hours>0 and bL.seats>=0 and(not aC or bL.hours<aC)then aC=bL.hours end end
return ah(aC or am(bZ(e,m)*0.6),2,30)
end
r.hours=b8
function r.place(ai,ab)local df=s.Cities()[ai]local al={}for j,B in ipairs(s.Cities())do
if j~=ai and not B.ghost and B.country==df.country then
local A=ab=='work'and(B.now or 0)>0 or ab=='study'and B.services and B.services[2]and B.services[2].open>0
or ab=='fair'and B.class>=2 or ab=='audit'or ab=='aid'if A then al[#al+1]={j,bZ(ai,j)-B.class*(ab=='fair'and 14 or 3)+J(16)}end
end
end
if#al==0 then return nil end
table.sort(al,function(e,m)return e[2]<m[2]end)return al[J(L(3,#al))][1]
end
local function dp()local Q,b=au.current,a.person
if not Q or r.cur or D()<r.next or(Q.weeksWorked or 0)<3 or(b.illness or 0)>0 or s.S(a.hero)~=Q.cid then return false end
if(a.Politics and a.Politics.mayorCid>0)or(Q.tier or 1)<2 and J(4)>1 then return false end
local b9=cZ[au.role(Q.roleId)[2]]if not b9 then return false end
local g=b9[J(#b9)]local j=r.place(Q.cid,g)if not j then return false end
r.next=D()+75+J(60)return C.push('trip_offer',{c=j,k=g,m=t(2,am(Q.weeklyPay*0.06)),n=aN[g][3]+J(3)})
end
local function bB(j,ab,az,c6,b2)local ai=s.S(a.hero)local G=b8(ai,j)r.cur={c=j,h=ai,k=ab,s=D(),e=D()+az+ag(G/20),p=0,n=5+ag(az/2),d=-1,u={},f=b2,m=c6}local Q=au.current
if Q and not b2 then Q.leaveUntil=r.cur.e+4 end
r.quiet=true
local A=bv.ride(G,'ride',s.Cities()[j].cells[1])r.quiet=nil
if not A then r.cur=nil;return false end
r.cur.e=D()+az
if Q and not b2 then Q.leaveUntil=r.cur.e+4 end
a.Items.syncHousing()a.log(c('ıZôGT'),s.title(s.Cities()[j])..', '..S(aN[ab][1])..c(', : ')..az..'.')
return true
end
r.go=bB
function r.shift()local k,Q,b=r.cur,au.current,a.person
if not k or D()>k.e then return 0 end
if Q and not k.f then Q.lastShiftDay=D();Q.shiftsDone=(Q.shiftsDone or 0)+1 end
if k.d~=D()then k.p=k.p+1;b.energy=t(0,b.energy-14)end
b.cash=b.cash+(k.m or 0)return 1
end
function r.act(W)local k,e,b=r.cur,bQ[W],a.person
if not k or not r.away()or k.u[W]then return false end
if D()>k.e then a.err=c('÷GRQFLBZ.');return false end
if b.energy<e[3]+4 then a.err=c('ùCPzYGDHÀN@ñë');return false end
if e[6]=='gift'and b.cash<4 then a.err=c('ù $4.');return false end
if not c0.spend(e[2]*60)then return false end
return H.tx(function()k.u[W]=1
b.energy=t(0,b.energy-e[3])local A=e[5]==0 or J(12)<=(b.stats[e[5]]or 5)+2
local as,cj,a7=A and e[6]or e[8],A and e[7]or e[9],A and e[4]or 0
local p=S(cj)local c5=au.current and au.current.craftId or 11
if as=='pal'then
local u=aH.mayor({originId=k.c*31+W*7+D()})aZ.addContact(u,S(cq[J(#cq)]),k.c,14)p=p..c(' ùV+]Z[')..u..'.'elseif as=='bribe'then
local u=8+J(10);b.cash=b.cash+u;b.mood=t(0,(b.mood or 60)-8);p=p..' +$'..u..'.'if J(100)<=25 and a.EduLaw then a.EduLaw.openCase(k.c,c('öİíAŞï'),90,14,3);p=p..c(' ö .')end
elseif as=='gift'then b.cash=b.cash-4;k.g=1
elseif as then
local h={}for g,z in pairs(as)do if g=='p'then a7=z elseif g=='craft'then h.craft={c5,z}else h[g]=z end end
p=p..' '..C.fx(b,h,{})end
if a7~=0 then k.p=t(0,k.p+a7);if a7>0 then k.d=D()end end
r.msg=p..(a7~=0 and c(' ş: ')..(a7>0 and'+'or'')..a7..'.'or'')
return true
end)end
function r.grade()local k=r.cur;local x=k.p/k.n;return x<0.6 and 1 or x<1 and 2 or x<1.5 and 3 or 4 end
local function dc()local k,Q,b=r.cur,au.current,a.person
local w=r.grade()r.cur,r.msg=nil,nil
r.count=r.count+1
local p=''
if k.g then
for R,g in ipairs(aZ.contacts)do if g.cid==k.h then g.trust=ah((g.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=L(100,(a.Family.p.love or 50)+6)end
b.mood=ah((b.mood or 60)+4,0,100)p=c(' Ğ“ÜóøË uJVMÄ.')
end
if k.f then
for R,O in ipairs(a.Biz.firms)do if O.id==k.f then
local V=({1,1.12,1.25,1.4})[w]if V>1 then O.deal={m=V,w=8};p=p..c(' Ğ—:  +')..am((V-1)*100)..c('%WBÎrI=Q.')end
end end
elseif Q then
local ce=am(Q.weeklyPay*({0,0.1,0.25,0.45})[w])if ce>0 then b.cash=b.cash+ce;p=p..c(' À $')..ce..'.'end
local ck=({0,1,3,6})[w]+(k.k=='study'and w>1 and 3 or 0)if ck>0 then T.gainCraft(b,Q.craftId or 3,ck);p=p..' '..T.craftName(Q.craftId or 3)..' +'..ck..'.'end
if w==4 or w==3 and k.k=='study'then
b.hasRec=true
if(Q.raises or 0)<6 then Q.basePay=(Q.basePay or Q.weeklyPay)+(w==4 and 3 or 2);Q.raises=(Q.raises or 0)+1;Q.weeklyPay=au.effectivePay(b,Q.basePay,Q.craftId or 3);p=p..c(' Ğ–MVôCNI$')..Q.weeklyPay..c('RW=Qõ.')end
elseif w==1 then b.stress=L(100,(b.stress or 0)+10);r.next=D()+90 end
Q.leaveUntil=0
end
a.log(c('ıZôGT'),({c('öNÏÄIA r.'),c('÷ÑŠÖ^FTRë'),c('şQEQe.'),c('÷ÑŠÖ^Atÿë')})[w])
C.push('trip_end',{c=k.c,g=w,m=p})end
function r.back()local k=r.cur
if not k then return false end
return H.tx(function()local j=s.S(a.hero)r.quiet=true
local A=j==k.h or bv.ride(b8(j or k.c,k.h),'ride',s.Cities()[k.h].cells[1])r.quiet=nil
if not A then return true end
dc();a.Items.syncHousing()a.screen=C.q[1]and'scene'or'place'return true
end)end
function r.owner(O)local ai,b=s.S(a.hero),a.person
if r.cur then a.err=c('öiéCÚÖë');return false end
if not ai or ai~=O.cid then a.err=c('úJøiKpÛCQ[LÖCØ.');return false end
if O.deal then a.err=c('ÙT&ÅGRDAÿÁWCÔL@.');return false end
local j=r.place(ai,'fair')if not j then a.err=c('öD×ÚÌÜAU:Wé@æîÚßCR+DJë');return false end
local bA=14+am(bZ(ai,j)*1.2)+4*aN.fair[3]
a.confirm(c('ÀVÖAVWBÔDÕ?'),s.title(s.Cities()[j])..c(', : ')..aN.fair[3]..c('HĞ‘^UFD@äÜOø[')..a.dollars(bA)..c('HĞ§r ØCÑŠÖSFrğßCjTVWBÎrI=Q.'),function()
if b.cash+t(0,O.cash)<bA then a.err=c('ù ')..a.dollars(bA)..'.';return end
au.guardLeaveTown(s.Cities()[j].cells[1],function()H.tx(function()a.Biz.payFrom(O,bA);if bB(j,'fair',aN.fair[3],0,O.id)then a.screen='mission'end;return true end)end)
end,c('Ğ•'))end
C.add({trip_offer={must=true,t={'ıZôGT'},x={'öfRqõK yhHû÷uJwHĞ“î {c}HĞ‘^zAÜOøBB]&ÁFñÈCT+@FZPBZBLêÁü.'},
o=function(R,e)local g=aN[e.k]return{{{'Ğ•Ñ…Ğ°Ñ‚ÑŒ '..S(g[1])..' Â· Ğ´Ğ½ĞµĞ¹ '..e.n..', Ğ¿Ğ¾ $'..e.m,'Go '..(g[1][2]or'')..' Â· '..e.n..' days, $'..e.m..' each'},function()r.no=0;if not bB(e.c,e.k,e.n,e.m)then return false end;if a.person.alive then a.screen='scene'end;return S(g[2])end,{'öWBtHşQBKEÛCûĞœtü.'}},
{{'ÀGåñÈCLß'},function(b)if J(12)<=(b.stats[5]or 5)+1 then e.m=e.m+t(1,am(e.m*0.6))else b.stress=L(100,(b.stress or 0)+4)end
if not bB(e.c,e.k,e.n,e.m)then return false end;if b.alive then a.screen='scene'end;return c('÷: $')..e.m..'. '..S(g[2])end,{'À~hVMÄIALM.'}},
{{'ú'},function(b)r.no=r.no+1;r.next=D()+45*r.no;b.stress=L(100,(b.stress or 0)+3);return r.no>1 and c('ÙÄMA UJHĞ—ÊKèë')or''end,{'ÀMÅrOsèJHÀ~Nòu[ÍEArYô.'}},
}end},trip_end={must=true,quiet=true,t={'ş'},x={'Ğ“î {c} ÜMdBãZR]H{m}'},more=nil,o=function(R,e)return{{({{'ÀGXÊELÖ'},{'Ğ fTÊs&V'},{'Ğ fTÊBéóZ'},{'Ğ fTÊ=Qõ'}})[e.g],{mood=e.g*3,stress=-4},({{'÷Ş^AßEELYHÀàYBB*.'},{'ûùhMeüFTMAÔHöfÚÌ.'},{'÷MAOPQeHşCO.'},{'ıÅİOøCDhduGB==r.'}})[e.g]}}end},
road_chess={t={'À  '},x={'÷ìoWŞ JD^ Ñ„áHötEÛAWÍEXyTFtEÑ„NWÁDã.'},
o={{{'÷'},function(b,e)local A=J(12)<=(b.stats[4]or 5)+1;return C.fx(b,{mood=A and 10 or 5,stress=-8},e)..(A and c(' öRò]ÁDãH÷ìo& .')or c(' Ğœ .'))end},{{'ÀŞåJTÊE'},{trust=3,mood=6},{'úÅGM Ñs*&* JäAJWC~QR ãe.'}},{{'÷'},{energy=10},{'öË&OÎFÆiy.'}}}},
road_cards={t={'öwÁÛdZO'},x={'Ğ¢GC TÅ=ÛõKJIûŞDEìFEXÛÃüHıXYB O&×FÁÛ.'},
o={{{'÷ Â· $6'},function(b,e)if b.cash<6 then a.err=c('ù $6.');return false end;local A=J(10)<=2;return C.fx(b,{cash=A and 14 or-6},e)..(A and c(' úAÉêMHöRòpDôøõ Jë')or c(' ÀİIVHöRQACİ.'))end},{{'ÀÊŞYOT'},{fame=2,stress=3},{'ÀGYO&Q UÁ.'}},{{'úïÏd ãÏ'},{mood=2},{'ö ãÉLF*BAOTàEu].'}}}},
road_child={t={'Ğ§é+èÁe'},x={'ĞœM zİAQ Zäuÿ^FÆÍEËBûfÅoÁüHĞ­ÆECDôøA]j.'},
o={{{'Ğ˜ÊËÅEq]'},{energy=-12,trust=5,fame=3,mood=8},{'ùòRy-tJHúpÄMBÍEË ë'}},{{'ıhåGZäÊÇ$1'},{cash=-1,mood=10},{'ĞœËBoÛHĞœMÅ=D^Rf T DGEÃ.'}},{{'÷ÊZ'},{stress=3},{'şÈRÏäÜMRhõ ÃÕ.'}}}},
road_stop={t={'÷'},x={'öN=AjQE*F^AMEN×F^AÏ DQñOHĞ“VhKJeH÷ éCBf.'},
o={{{'Ğ˜ ÿ'},{energy=-20,fame=3,mood=6},{'Ğ­Æ Ï+DQñOHĞ fD^AAÍ.'}},{{'Ğ tAWB'},{trust=4,mood=6,stress=-5},{'ı ~JOõRyğ Ye&rÁHşVßÓe.'}},{{'Ğ PÒ&WMOZÚÖØ'},{stress=6},{'ú&àf^Ò&ErHÀÖ DsMë'}}}},
road_case={t={'Ğ§rYôWC~'},x={'öi~áòrYôFBË é:W~FÑ„JäqdN.'},o={{{'öNÏIp×M'},{mood=8,fame=3,energy=-6},{'÷oÅÛMäuOM NHöËRÃ^A^UiAq rYô.'}},{{'ÀGÊÑ„J'},{cash=11,mood=-6},{'Ğ§NRi~D^HúpÛFÉàqFRN.'}}}},
road_song={t={'ÀwdEL*ì'},x={'ÀÚÁHĞ“GEAYÏä CwõHşEîBÿÁsM.'},o={{{'À'},{mood=10,stress=-10},{'ı yøs*ARfğEBXÎBAYpoLì.'}},{{'À=êåÃõÅwõ'},function(b,e)return C.fx(b,J(2)==1 and{mood=8,trust=3}or{stress=4},e)..c(' ú MäÑHĞœ~ TMdKë')end},{{'Ğ¢'},{stress=5},{'ùñõRiLMAWB* ÕUë'}}}},
road_buffet={t={'÷íİIÏ'},x={'ùBNGÉhõKqÁe+T& GLHÙ&@sEL=ÍEq]HÀG× éCDÏ Yó J.'},
o={{{'Ğ‘ÊBT+Ç$1'},function(b,e)if b.cash<1 then a.err=c('ù $1.');return false end;local A=J(12)<=(b.stats[3]or 5)+3;return C.fx(b,A and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},e)..(A and c(' Ğ£QHöwIqyRË jU.')or c(' ÀÖRiàMApÍF TR ë'))end},{{'ıå ãeFÆØKÇ$2'},{cash=-2,satiety=20,rations=1},{'şMAXÁÈ+àèøäVU.'}},{{'ùõ'},{mood=2,satiety=-3},{'Ğ­ÆêCreE=.'}}}},
road_talk={t={'Ğ VhR r~'},x={'÷zLfHĞ“XÎ&ïRÃ&Ş^[ûĞRiiL@ò×õ FwòiM?ü'},
o={{{'ûÀ<|> ü'},{mood=-3,stress=-8},{'ûĞ˜ üF~U^AïH÷MEÍCu.'}},{{'ûùü'},{mood=10},{'ö&ËA^ÄFTğDE~U^.'}},{{'÷QÊFÆS'},{stress=2},{'Ğ£GRCQMAFÆM.'}}}},
job_boss={t={'Ğ— '},x={'ùMO jXQäÜ^RË õFÊAjÄÕ ûĞ¢ßEOÍEÉGü.'},o={{{'ùtALã'},function(b,e)local A=J(12)<=(b.stats[4]or 5)+2;return C.fx(b,A and{fame=3,cash=6,energy=-14}or{stress=10},e)..(A and c(' ùMORNÏdA=Qõ OÍEÉàWHÀ~ZÚFÆÁWBtë')or c(' öiGÏÌ.'))end},{{'ùÍEÉGP'},{stress=-4,mood=3},{'ÀÊŞMB=QõHĞœWCÃÏ.'}},{{'úDåÚJ'},{trust=8,stress=-6},{'öfğKLóÊpTZ õ^ë'}}}},
job_new={t={'ù'},x={'ıRËÅoD^AVTHú jÄqzTCqCVFõdûü.'},o={{{'Ğ£åT&=U'},function(b,e)local Q=au.current;return C.fx(b,{energy=-10,trust=5,craft={Q and Q.craftId or 3,2}},e)end,{'úÑŠFÔWòuD@Ïõ Õswİ^U+ØeD.'}},{{'úJåBqJÈ&ïZ'},{mood=10},{'öNÏdRNH÷ qJÈ&ïZ.'}},{{'şÊLÓ~U'},{stress=-3},{'Ğ§NÖ wø y J~MRAO.'}}}},
job_idea={t={'ú  '},x={'ÀEN ÃBŞYK×IÛeEMJHÀYÄMAéCGë'},o={{{'÷TÊ'},{fame=4,stress=5,mood=6},{'Ğ¢]HÀ~ZğMNÚM<|>RË ÃÕ.'}},{{'ÀJå'},{energy=-8,craft={6,2}},{'Ğ¢ÃÅGQA uYHùÆÉMFr oVM.'}},{{'ÀYÄÊUÁ'},{stress=8},{'Ğ¢ÃÅGQHĞ‘MNBNw^.'}}}},
job_feast={t={'Ğ®^+yh'},x={'ùáòDXFÔw^AD@UHöWRÚUHùÎ ÓÉq.'},o={{{'÷TÊÜ'},function(b,e)local A=J(12)<=(b.stats[5]or 5)+2;return C.fx(b,A and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},e)..(A and c(' ÷ÄIØCğMN.')or c(' Ğ¢ÜğsÌFr NOë'))end},{{'Ğ¢ø'},{mood=14,energy=-10,stress=-10},{'öiAÉMFÆUHĞ¢NI]õKë'}},{{'Ğ•DIA]õP'},{satiety=35,mood=4},{'÷MK sãÛZRJ.'}}}},
})local bu={'chess','cards','child','stop','case','song','buffet','talk'}function r.met(G)if r.quiet or a.Runs and a.Runs.quiet or G<3 or D()<r.road or J(100)>55 or not a.person.alive then return end
local g=bu[J(#bu)]if g==r.last then g=bu[J(#bu)]end
if C.push('road_'..g,{c=s.S(a.hero)})then r.last=g;r.road=D()+6;a.screen='scene'end
end
local ct={'job_boss','job_new','job_idea','job_feast'}local function dF()if dp()then return end
local Q=au.current
if Q and not r.cur and D()>=r.work and(Q.weeksWorked or 0)>=2 and J(3)==1 then
local g=ct[J(#ct)]if g~=r.lastw and C.push(g,{f=J(2)==1})then r.lastw=g;r.work=D()+40+J(30)end
end
end
local function bn(R,ax)local k=r.cur
if not k then return end
local aw=s.S(a.hero)if D()==k.e and aw==k.c and ax and not ax.stopReason then ax.stopReason=c('ıZôGíjy@HÀhBZ.')end
if D()>k.e+4 then
r.cur=nil
a.log(c('ıZôGT'),c('öWCïÏÄI&G.'))if aw~=k.h then a.Items.onHexEnter(a.hero)end
end
end
local function dt()local k=r.cur
if not k then a.screen=s.S(a.hero)and'place'or'map';return end
local cN=D()>=k.e
a.header(c('ıZôGT'),s.title(s.Cities()[k.c])..c(' ÇÜMÎI+')..ak())a.bold(16,76,c('÷'),100,19)for g=1,k.n do local K=ag(300/k.n);local f=120+(g-1)*K;if g<=k.p then a.ink(f,80,K-5,14)else a.box(f,80,K-5,14)end end
a.bold(424,76,k.p..'/'..k.n,50,19)local d=a.wrap(r.msg or S(aN[k.k][2])..c(' Ğ ñ+@IÖsQ êCØÁKYÓñ.'),106,444,22,5)+8
if r.away()then
for W,e in ipairs(bQ)do
if(not e[10]or e[10]==k.k)and d<560 then
local cB=k.u[W]a.card(8,d,464,58,not cB and not cN and function()r.act(W)end or nil)a.bold(18,d+6,S(e[1]),440,18)a.text(18,d+31,cB and c('éCQe')or e[2]..c('  ÇYGDI-')..e[3]..(e[4]>0 and c(' Â·  +')..e[4]or e[4]<0 and c(' Â·  ')..e[4]or'')..(e[5]>0 and c(' ÇTÚÖÁ')or''),440,16)
d=d+64
end
end
else a.wrap(c('öWCæîCZôGçHöNÏdZ+êÓ~õØF* Pİ.'),d,444,24);d=d+80 end
local w=r.grade()a.btn(8,622,464,58,c('öNÏdZ+Ç')..({c(''),c(' '),c(''),c('ÿ')})[w],function()
if cN or w>=3 then r.back()else a.confirm(c('öNÏdJCGT?'),c('şQEÿÁWCQe[rALAÉU.'),r.back,c('ö'))end
end)a.bottom(a.go('place'))
end
H.reg('trips',{reset=function()r.cur,r.msg,r.next,r.no,r.road,r.work,r.count=nil,nil,21,0,0,14,0 end,week_end=dF,day_step=bn,extra=function()return{c=r.cur,n=r.next,o=r.no,r=r.road,w=r.work,k=r.count}end,
setExtra=function(f)r.msg=nil;r.cur,r.next,r.no,r.road,r.work,r.count=f.c,f.n or D()+21,f.o or 0,f.r or 0,f.w or D()+14,f.k or 0;if r.cur then a.Items.syncHousing()end end,deal_cards=function(bm)local k=r.cur
if k then bm[#bm+1]={c('ıZôGTF')..s.title(s.Cities()[k.c])..': '..k.p..'/'..k.n..c(',  ')..ak(),a.go('mission')}end
end,screens={mission=dt},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c,ad=a.L,a.roll
local s,aH,aZ,T,cY,C,bT=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local J=C.dice
local function S(z)return c(z[1],z[2])end
local q={own={},before={},life={},seen={},ruin=nil}a.Past=q
local bY,cy
local function D()return a.elapsed or 0 end
local function aJ(u)local k=s.Countries()[u];return k and s.title(k)or'?'end
local function bC(b,V,O)return b.sex==2 and O or V end
local bV={{'BLÏõæJOø'},{'BÃOç'},{'BŞÌäLÌÈ'},{'-BÔDQBpJ'},{'BÈCrÌ'}}
local at={{'÷JdÌJT'},{'ÀhV+o'},{'ı '},{'Ğ— '}}function q.world()local aa=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bY and cy==aa then return bY end
local P,aM={},s.Countries()local u=#aM
for g=1,4 do
local d=a.base-84+(g-1)*20+ad(g,901,13)if ad(g,902,100)<=(g==4 and 85 or 72)and u>0 then
local e,m=ad(g,903,u),nil
for Q=0,u-1 do local f=(e+Q+ad(g,904,u))%u+1;if f~=e and(not m or aM[e].adj and aM[e].adj[f])then m=f;if aM[e].adj and aM[e].adj[f]then break end end end
local h=L(a.base-1,d+1+ad(g,905,5))if d<a.base-1 then P[#P+1]={k='war',y=d,e=h,a=e,b=m,w=m and(ad(g,906,2)==1 and e or m)or e,why=ad(g,907,#bV)}end
end
end
for g=1,3 do
if ad(g,911,100)<=80 then local d=a.base-76+(g-1)*25+ad(g,912,18);if d<a.base then P[#P+1]={k='flu',y=d,e=L(a.base-1,d+ad(g,913,2)-1),nm=ad(g,914,#at)}end end
if ad(g,915,100)<=70 then local d=a.base-70+(g-1)*24+ad(g,916,16);if d<a.base then P[#P+1]={k='slump',y=d,e=L(a.base-1,d+1+ad(g,917,3))}end end
end
for k=1,u do
for g=1,2 do if ad(k*10+g,921,100)<=45 then local d=a.base-66+(g-1)*32+ad(k*10+g,922,26);if d<a.base then P[#P+1]={k='hunger',y=d,e=d,a=k}end end end
end
table.sort(P,function(f,d)if f.y==d.y then return f.k<d.k end;return f.y<d.y end)bY,cy=P,aa
return P
end
local function dx(h)return h.y==h.e and tostring(h.y)or h.y..'-'..h.e end
function q.eventText(h)if h.k=='war'then
if not h.b then return c('Ğ“JØTR]F')..aJ(h.a)end
return c('ö: ')..aJ(h.a)..c('  ')..aJ(h.b)..', '..S(bV[h.why or 1])..c('HÀu=[')..aJ(h.w)elseif h.k=='flu'then return S(at[h.nm])..c('FÑrRE DJ]')
elseif h.k=='slump'then return c('ĞœG×+oÄFjYiDİ')end
return c('ùG+AXYF')..aJ(h.a)end
local function aw(h,k)return h.k=='war'and(h.a==k or h.b==k)or h.k=='hunger'and h.a==k or h.k=='flu'or h.k=='slump'end
function q.recentWar(k,dK)local aC
for R,al in ipairs({q.world(),q.own})do for R,h in ipairs(al)do if h.k=='war'and aw(h,k)and a.year-h.e<=dK then aC=h end end end
return aC
end
local cm={war={'Ğ¤GKŞÁ NÖæîsqHĞ¦Q áÚAÉÜMÎFLVpSQWCïÏf.'},
quake={'Ğ—rUOC^ÎI*&ÕHĞ£DòJFwßED@äFÆRÚë'},fire={'Àê Á KÛB&Û GCãFLíÉÁÒR èÕH÷hQECUAZV.'},
flood={'À~ÏÅGMEeõHöYBBB=QõäwBOOCÌøRtC ÜË.'},}local cX={war={''},quake={''},fire={'ß+L'},flood={'ŞáÅ~È'}}
function q.makeRuin(j)local B=s.Cities()[j]local cl=q.recentWar(B.country,9)local g=cl and'war'or({'quake','fire','flood'})[ad(j,931,3)]q.ruin={cid=j,k=g,y=cl and cl.e or a.base-1,n=B.pop}local aw=#q.before+1;while aw>1 and q.before[aw-1][1]>q.ruin.y do aw=aw-1 end
table.insert(q.before,aw,{q.ruin.y,s.title(B)..': '..S(cm[g])})B.basePop=B.basePop or B.pop
B.live=t(60,ag(B.pop*0.42));B.children,B.seniors=nil,nil
end
function q.ruinText(j)local E=q.ruin
if not E or E.cid~=j or q.ruinLevel(j)<=0 then return nil end
return S(cX[E.k])..', '..E.y,S(cm[E.k])..c(' şE=iwI^A')..a.num(E.n)..c(' .')end
function q.ruinLevel(j)for R,V in ipairs(bT.mods)do if V.cid==j and V.ruin and V.left>0 then return ag(100*V.left/V.total)end end
return 0
end
local function ds(B,y)local Y=q.ruinLevel(B.id or 0)if Y<=0 or B.ghost then return end
for g,w in pairs(B.services)do
local dg=g==1 and Y<85 or g==10 or g==4 and Y<70 or g==3 and Y<55 or g==16 or Y<25
aH.setOpen(B,g,dg and t(1,w.open-ag(w.open*Y/130))or 0)
end
end
local c_={{1,{''},1},{2,{' e+DN'},1},{3,{'wrR DN'},1},{4,{''},1},{5,{' '},1},{5,{'DßÿZ'},1},{6,{'OZÅA]'},1,1905},{7,{' õ'},1},{7,{' ÿ'},1},
{8,{'ÚCAp~Zsh'},1},{9,{' '},1},{9,{'JeZ& ~Z'},1},{10,{'hOZäÑ„]ÿZ'},1},{11,{'UVYZR yh'},2},{12,{'OìGRğßOø'},1},{12,{'Ñ„'},3},{13,{'SQrRsN'},2},{14,{'Är W~o'},2},
{15,{'æî+U'},2},{16,{' JFAAP'},2},{17,{'yÁGWBÌO'},1,1910,1},{18,{'YŞYZ'},1,1900,1},{19,{'Ñ„Á'},1,1925,1},{20,{'pÕÉDXV'},1},{20,{'ÅTF@B ÁWñ'},1},{21,{'pDG'},1},{23,{' Ñ„Ñ„'},1,1895},
{25,{'ìÁGäpq'},1},{26,{'páø+Y'},1,1800,1},{22,{'pÔÄSQZ ø@è'},3,1965},}local bR={village={fam=1,only=1,who={''},jobs={{8,{'ÚCAp~Zsh'}},{4,{'~OZÅEÎ='}}}},
lame={fam=3,unfit=1,child={9,{'Ğ£M{a}& HùàBGfFÓL-×r.'}}},face={fam=3,last={2,{'ÀêRsZHöwòL={}FÌøEDAÉQ.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'pjYFÅ'}},{6,{'   ø'}}},last={1,{'ıQIKjYàEHöJWÄM ûOI×üäLNÏsq.'}}},
deaf={unfit=1,jobs={{7,{' ÿ'}}},child={6,{'ÀÎChAŞM&HĞœ DM FMøiDMAë'}}},debt={fam=1,noDad=1,last={0,{'Ğ£N ~øHúDMÄIÑ„Ë^FqdBA$180sX.'}}},
prison={stop=3,last={2,{'÷HşBYBBèÁFSM{a} ç[ Ë 4112.'}}},heir={last={0,{'ÀÄEK~o[×õG]dÁíÜ^BZHú ÁCJCÉM{a}.'}}},
refugee={last={0,{'Ğ“JOøBeõFYó QWB×&&Î=ZH÷Î=ÚïÏWj.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'÷ÄMA DHĞ¨óQIÜ^FLAjJÌ.'}}},
sailor={fam=2,jobs={{26,{'PGZWBûĞ§ü'}},{6,{' óZ ~QOAûĞ§çü'}}},last={0,{'ûĞ§Õü&ÄMApNÍHötC Zô.'}}},
outcast={fam=3,edu=3,who={'Ñ„'},jobs={{16,{'LÁÈ&UÁğÛ~hSQeEuÿtq'}},{11,{' yhC~ø[LÄFSFu='}}},last={0,{'÷hB ~øZÅAÜHÙÿOCNÄMAEwNì.'}}},
artist={fam=1,jobs={{5,{'ÀÄM{a}RwAAJø'},0,1},{5,{'Ğ fÄM{a} AECç'},0,1}},last={1,{'ı=Sh jJ õ TÏ BXR $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'SQr&VweD'}},{15,{'æUFXyíEJq'}}},last={0,{'úpDPFYó&FYó rYôHöMABJOø.'}}},
farmer={fam=1,who={''},jobs={{8,{'p×+rCtCs=Z'}}},last={1,{'Ğ£Ns=HúDMÄILF*BAjÛ]Rğôë'}}},
}local co={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function q.noDad(aQ)return bR[aQ]and bR[aQ].noDad~=nil end
function q.compose(b,j,aQ)local aE,ch,U=aQ=='plain',aQ=='soldier',bR[aQ]or{}
if U.fam then b.familyTier=U.fam end
if U.only then b.edu=U.only elseif U.edu or b.familyTier==3 then b.edu=t(U.edu or 2,b.edu or 1)end
q.before,b.vet,b.noDad={},nil,nil
local P=q.before
local b7=s.Cities()[b.home]local aM=b7.country
local N=b.birthY
local du=N*13+(b.day or 1)*31+(b.m or 7)*7+b.stats[1]*3+b.stats[4]+(a.hr or 1)%997
local g=0
local function E(u)g=g+1;return ad(du+g*17,940+g%37,u)end
local function M(d,dr,da)P[#P+1]={d,c(dr,da)}end
local K=bC(b,'','Ğ°')local function w(V,O)return bC(b,V,O)end
local cC=b.familyTier or 2
local bM=cC==1 and({{''},{'ÃíAJç'},{'Á'}})[E(3)]or cC==2 and({{''},{'ø'},{''},{''}})[E(4)]or({{''},{'ÛQøB]'},{''}})[E(3)]
bM=U.who or bM
M(N,'Ğ Ğ¾Ğ´Ğ¸Ğ»'..w('ÑÑ','Ğ°ÑÑŒ')..' Ğ² Ğ³. '..s.title(b7)..', Ğ² ÑĞµĞ¼ÑŒĞµ '..S(bM)..'.','Born in '..s.title(b7)..', the child of '..tostring(bM[2])..'.')local a6,a3,aD,bb=U.orphan~=nil,false,nil,nil
local bf=0
local function bH(z)local p=S(z);if a.ru then p=p:gsub('{a}',K):gsub('{Ğ¸Ğ¼}',w('Ğ¸Ğ¼','ĞµĞ¹'))end;return p end
if U.child then P[#P+1]={N+U.child[1],bH(U.child[2])}end
if a6 then M(N+7,'Ğ Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹ Ğ½Ğµ ÑÑ‚Ğ°Ğ»Ğ¾. Ğ¡ ÑĞµÑÑ‚Ñ€Ğ¾Ğ¹ Ñ€Ğ°Ğ·Ğ²ĞµĞ»Ğ¸ Ğ¿Ğ¾ Ñ€Ğ°Ğ·Ğ½Ñ‹Ğ¼ Ğ¿Ñ€Ğ¸ÑÑ‚Ğ°Ğ¼.','The parents were gone. The sister was sent to another orphanage.')end
local al={}for R,h in ipairs(q.world())do if aw(h,aM)and h.e>=N and h.y<a.year then al[#al+1]=h end end
local function dm(h)return h.k=='war'and h.b~=nil and h.w~=aM end
local cR=false
local function cQ(d)if cR then return end
cR=true
if(b.edu or 1)>=2 then M(L(d,N+16),'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..K..' ÑˆĞºĞ¾Ğ»Ñƒ.','Finished school.')else M(L(d,N+12),'Ğ¨ĞºĞ¾Ğ»Ñƒ Ğ¿Ñ€Ğ¸Ñˆ'..'Ğ»Ğ¾ÑÑŒ Ğ±Ñ€Ğ¾ÑĞ¸Ñ‚ÑŒ: Ğ½Ğ°Ğ´Ğ¾ Ğ±Ñ‹Ğ»Ğ¾ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ñ‚ÑŒ.','Had to leave school and work.')end
end
local function dC(h,av)a3=true
local p,O=t(h.y,N+18),h.e
aD,bb=p,O
local aI=E(5)if b.sex==2 and aI<=2 then aI=3 end
local aF=({{' '},{''},{''},{'A]ä~J'},{''}})[aI]
if b.sex==2 and aI==3 then aF={'=tG'}end
if(b.edu or 1)>=3 and not U.edu and p<=N+22 and E(100)<=70 then
b.edu=2
M(p,'Ğ£Ñ‡Ğ¸Ğ»'..w('ÑÑ','Ğ°ÑÑŒ')..' Ğ² ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ğ¾Ğ¹Ğ½Ğ° Ğ½Ğµ Ğ´Ğ°Ğ»Ğ° Ğ·Ğ°ĞºĞ¾Ğ½Ñ‡Ğ¸Ñ‚ÑŒ: Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..S(aF)..'.','Was at college, but the war cut it short: the front, '..tostring(aF[2])..'.')
else M(p,'Ğ’Ğ¾Ğ¹Ğ½Ğ°: '..aJ(h.a)..(h.b and' Ğ¸ '..aJ(h.b)or'')..'. Ğ£Ñˆ'..w('Ñ‘Ğ»','Ğ»Ğ°')..' Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚, '..S(aF)..'.','War: '..aJ(h.a)..(h.b and' and '..aJ(h.b)or'')..'. Went to the front, '..tostring(aF[2])..'.')end
local bs=t(1,O-p+1)T.gainCraft(b,24,L(46,16+bs*6+(aI==2 and 8 or 0)))
if aI==3 then T.gainCraft(b,12,14)elseif aI==4 then T.gainCraft(b,6,12);T.gainCraft(b,19,12)elseif aI==5 then T.gainCraft(b,17,14)end
b.stats[2]=L(10,b.stats[2]+1)local b0=ch and 60 or E(100)if b0<=28 then
M(L(O,p+1),'Ğ Ğ°Ğ½ĞµĞ½Ğ¸Ğµ. Ğ§ĞµÑ‚Ñ‹Ñ€Ğµ Ğ¼ĞµÑÑÑ†Ğ° Ğ² Ğ³Ğ¾ÑĞ¿Ğ¸Ñ‚Ğ°Ğ»Ğµ, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ ÑĞ½Ğ¾Ğ²Ğ° ÑÑ‚Ñ€Ğ¾Ğ¹.','Wounded. Four months in hospital, then back to the ranks.');if aE then b.health=84 end
elseif b0<=38 and aE then
M(L(O,p+1),'ĞšĞ¾Ğ½Ñ‚ÑƒĞ·Ğ¸Ñ Ğ¿Ğ¾Ğ´ Ğ¾Ğ±ÑÑ‚Ñ€ĞµĞ»Ğ¾Ğ¼. Ğ¡ Ñ‚ĞµÑ… Ğ¿Ğ¾Ñ€ Ğ¿Ğ»Ğ¾Ñ…Ğ¾ ÑĞ¿Ğ¸Ñ‚'..w('ÑÑ','ÑÑ')..'.','Shell shock under fire. Sleep has been poor since.');b.traits.shell=true;b.stress=26
elseif b0<=44 and aE then
M(L(O,p+1),'ĞÑĞºĞ¾Ğ»Ğ¾Ğº Ğ² ĞºĞ¾Ğ»ĞµĞ½Ğµ. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¾Ğ²Ğ°Ğ»Ğ¸, Ñ…Ñ€Ğ¾Ğ¼Ğ¾Ñ‚Ğ° Ğ¾ÑÑ‚Ğ°Ğ»Ğ°ÑÑŒ.','A splinter in the knee. Discharged with a limp.');b.traits.lame=true
end
local cV=not dm(h)local bd=E(100)<=24+(aI==2 and 14 or 0)b.vet={y=O,w=cV and 1 or 0,m=bd and 1 or 0}if cV then M(O,'ĞŸĞ¾Ğ±ĞµĞ´Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..w('ÑÑ','Ğ°ÑÑŒ')..(bd and' Ñ Ğ¼ĞµĞ´Ğ°Ğ»ÑŒÑ: Ğ² Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²Ğ°ÑÑ‚ÑÑ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼Ğ¸.'or' Ğ´Ğ¾Ğ¼Ğ¾Ğ¹: Ğ²ĞµÑ‚ĞµÑ€Ğ°Ğ½Ğ¾Ğ² Ğ·Ğ´ĞµÑÑŒ ÑƒĞ²Ğ°Ğ¶Ğ°ÑÑ‚.'),'Victory. Came home'..(bd and' with a medal: people greet you first.'or': veterans are respected here.'))
else M(O,'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾Ğ¸Ğ³Ñ€Ğ°Ğ½Ğ°. Ğ’ĞµÑ€Ğ½ÑƒĞ»'..w('ÑÑ','Ğ°ÑÑŒ')..' Ñ‚Ğ¸Ñ…Ğ¾: Ğ¾ Ñ„Ñ€Ğ¾Ğ½Ñ‚Ğµ Ğ·Ğ´ĞµÑÑŒ Ğ½Ğµ ÑĞ¿Ñ€Ğ°ÑˆĞ¸Ğ²Ğ°ÑÑ‚. ĞĞ¾ ÑÑ‚Ñ€ĞµĞ»ÑÑ‚ÑŒ Ğ¸ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ñ‚ÑŒ Ğ½Ğ°ÑƒÑ‡'..w('Ğ¸Ğ»ÑÑ','Ğ¸Ğ»Ğ°ÑÑŒ')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for R,h in ipairs(al)do
local av=h.y-N
local cu=h.e-N
if h.k=='war'then
local bJ=b.familyTier==3
if cu<16 then
local x=E(100)if bJ and(x>40 or not aE)then M(t(N+1,h.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ¾ÑĞ»ÑŒ Ğ·Ğ°ĞºĞ¾Ğ»Ğ¾Ñ‚Ğ¸Ğ»Ğ¸ Ğ´Ğ¾ÑĞºĞ°Ğ¼Ğ¸ Ğ¸ Ğ³Ğ¾Ğ´ Ğ¶Ğ¸Ğ»Ğ¸ Ğ½Ğ° Ğ´Ğ°Ñ‡Ğµ.','War. The piano was boarded up and the family spent a year in the country.')
elseif aE and x<=12 and not a6 then
a6=true;M(t(N,h.y),'Ğ’ Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ğ¾Ğ³Ğ¸Ğ±Ğ»Ğ¸ Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»Ğ¸. Ğ”Ğ°Ğ»ÑŒÑˆĞµ Ğ´ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼.','Both parents were killed in the war. Then came the orphanage.')elseif aE and x<=40 then M(t(N,h.y),'ĞÑ‚ĞµÑ† ÑƒÑˆÑ‘Ğ» Ğ½Ğ° Ğ²Ğ¾Ğ¹Ğ½Ñƒ Ğ¸ Ğ½Ğµ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ. ĞœĞ°Ñ‚ÑŒ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»Ğ° Ğ² Ğ´Ğ²Ğµ ÑĞ¼ĞµĞ½Ñ‹.','Father went to war and never returned. Mother worked two shifts.');b.noDad=true;b.familyTier=t(1,b.familyTier-1)
elseif x<=70 then M(t(N+1,h.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ­Ğ²Ğ°ĞºÑƒĞ°Ñ†Ğ¸Ñ, Ñ‡ÑƒĞ¶Ğ¾Ğ¹ Ğ´Ğ²Ğ¾Ñ€, Ñ…Ğ»ĞµĞ± Ğ¿Ğ¾ ĞºĞ°Ñ€Ñ‚Ğ¾Ñ‡ĞºĞ°Ğ¼.','War. Evacuation, a strange yard, bread on coupons.');b.stats[2]=L(10,b.stats[2]+1)else M(t(N+1,h.y),'Ğ’Ğ¾Ğ¹Ğ½Ğ° Ğ¿Ñ€Ğ¾ÑˆĞ»Ğ° ÑÑ‚Ğ¾Ñ€Ğ¾Ğ½Ğ¾Ğ¹, Ğ½Ğ¾ Ğ¸Ğ³Ñ€ÑƒÑˆĞºĞ¸ Ğ±Ñ‹Ğ»Ğ¸ Ğ¸Ğ· Ğ³Ğ¸Ğ»ÑŒĞ·.','The war passed at a distance, but the toys were shell cases.')end
elseif not a3 and cu>=18 and av<=42 and b.age>h.e-N-1 then
cQ(h.y)local x=ch and(h.e>=a.year-3 and 1 or 75)or E(100)if U.unfit then M(t(h.y,N+18),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. ĞšĞ¾Ğ¼Ğ¸ÑÑĞ¸Ñ Ğ¿Ğ¾ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°, Ğ²Ğ·Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ° Ğ¸ Ğ½Ğ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ²Ğ·ÑĞ»Ğ°.','War. The medical board looked, sighed and did not send you to the front.')
elseif x<=(b.sex==2 and 38 or 62)then dC(h,av)elseif bJ and x<=88 then M(t(h.y,N+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ğ²Ğµ'..w('Ğ»','Ğ»Ğ°')..' Ğ² Ğ¾Ñ‚Ğ´ĞµĞ»Ğµ ÑĞ½Ğ°Ğ±Ğ¶ĞµĞ½Ğ¸Ñ: Ğ±ÑƒĞ¼Ğ°Ğ³Ğ¸, Ğ¿ĞµÑ‡Ğ°Ñ‚Ğ¸ Ğ¸ Ñ‡ÑƒĞ¶Ğ¸Ğµ ÑĞ°Ğ¿Ğ¾Ğ³Ğ¸.','Spent the war in the supply office: papers, stamps and other people\'s boots.');T.gainCraft(b,11,14)
elseif bJ then M(t(h.y,N+18),'ĞĞ° Ñ„Ñ€Ğ¾Ğ½Ñ‚ Ğ½Ğµ Ğ¿Ğ¾Ğ¿Ğ°Ğ»'..K..': ÑĞµĞ¼ĞµĞ¹Ğ½Ñ‹Ğ¹ Ğ²Ñ€Ğ°Ñ‡ Ğ½Ğ°ÑˆÑ‘Ğ» Ğ¿Ğ»Ğ¾ÑĞºĞ¾ÑÑ‚Ğ¾Ğ¿Ğ¸Ğµ ÑÑ€Ğ°Ğ·Ñƒ Ñ‚Ñ€Ñ‘Ñ… ÑÑ‚ĞµĞ¿ĞµĞ½ĞµĞ¹.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif x<=88 and U.jobs then M(t(h.y,N+16),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ñ‹ Ğ¿Ñ€Ğ¸Ğ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ, Ğ»ÑĞ´ĞµĞ¹ ÑƒĞ±Ğ°Ğ²Ğ¸Ğ»Ğ¾ÑÑŒ.','War. More work and fewer people to do it.')
elseif x<=88 then M(t(h.y,N+16),'Ğ’Ğ¾Ğ¹Ğ½Ñƒ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..K..' Ğ½Ğ° Ğ·Ğ°Ğ²Ğ¾Ğ´Ğµ: Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ñ‡Ğ°ÑĞ¾Ğ² Ñƒ ÑÑ‚Ğ°Ğ½ĞºĞ°.','Spent the war in a factory: twelve hours a day at the machine.');T.gainCraft(b,3,16);b.stress=18
else M(t(h.y,N+18),'ĞÑ‚ Ğ¿Ñ€Ğ¸Ğ·Ñ‹Ğ²Ğ° ÑĞºÑ€Ñ‹Ğ»'..w('ÑÑ','Ğ°ÑÑŒ')..' Ñƒ Ğ»ĞµÑĞ¾Ñ€ÑƒĞ±Ğ¾Ğ². ĞĞ± ÑÑ‚Ğ¾Ğ¼ Ğ½Ğµ Ñ€Ğ°ÑÑĞºĞ°Ğ·Ñ‹Ğ²Ğ°ĞµÑ‚.','Hid from the draft with lumberjacks. Does not talk about it.');T.gainCraft(b,4,14)end
elseif not a3 and av>17 then M(h.y,'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ”ĞµĞ¶ÑƒÑ€ÑÑ‚Ğ²Ğ° Ğ½Ğ° ĞºÑ€Ñ‹ÑˆĞ°Ñ…, Ğ¿Ğ¸ÑÑŒĞ¼Ğ° Ğ¸ Ğ¾Ñ‡ĞµÑ€ĞµĞ´Ğ¸.','War. Night watches on the roofs, letters and queues.')elseif not a3 and bJ then M(t(h.y,N+14),'Ğ’Ğ¾Ğ¹Ğ½Ğ°. Ğ£Ñ€Ğ¾ĞºĞ¸ Ğ¿ĞµÑ€ĞµĞ½ĞµÑĞ»Ğ¸ Ğ² Ğ¿Ğ¾Ğ´Ğ²Ğ°Ğ», Ğ´Ğ¸ĞºÑ‚Ğ°Ğ½Ñ‚Ñ‹ Ğ¿Ğ¸ÑĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ğ´ ÑĞ¸Ñ€ĞµĞ½Ñƒ.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not a3 then M(t(h.y,N+14),'Ğ’Ğ¾ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´, Ğ½Ğ¾Ñ€Ğ¼Ğ° Ğ²Ğ·Ñ€Ğ¾ÑĞ»Ğ¾Ğ³Ğ¾ Ğ¸ Ğ¿Ğ°Ñ‘Ğº Ğ¿Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ĞºĞ°.','A war plant: an adult quota and a teenager\'s ration.');T.gainCraft(b,3,8)end
elseif h.k=='flu'then
local x=E(100)if av<=15 and aE and x<=26 and not a6 then a6=true;M(t(N+1,h.y),S(at[h.nm])..' ÑƒĞ½ĞµÑĞ»Ğ° Ñ€Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ĞµĞ¹. Ğ”ĞµÑ‚ÑĞºĞ¸Ğ¹ Ğ´Ğ¾Ğ¼, ĞºĞ¾Ğ¹ĞºĞ° Ñƒ Ğ¾ĞºĞ½Ğ°.',S(at[h.nm])..' took both parents. An orphanage, a bed by the window.')
elseif x<=50 and aE and x>42 then M(t(N+1,h.y),S(at[h.nm])..': Ğ±Ğ¾Ğ»ĞµĞ»'..K..' Ñ‚ÑĞ¶ĞµĞ»Ğ¾, Ğ»Ñ‘Ğ³ĞºĞ¸Ğµ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ ÑĞ»Ğ°Ğ±Ñ‹Ğ¼Ğ¸.',S(at[h.nm])..': a hard illness that left weak lungs.');b.traits.lungs=true
elseif x<=75 and av>17 then M(t(N+1,h.y),S(at[h.nm])..'. ĞŸĞ¾Ğ²ÑĞ·ĞºĞ¸, Ğ¿ÑƒÑÑ‚Ñ‹Ğµ ÑƒĞ»Ğ¸Ñ†Ñ‹, Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ° Ñ‡ĞµÑ€ĞµĞ· Ğ´ĞµĞ½ÑŒ.',S(at[h.nm])..'. Masks, empty streets, work every other day.')
elseif x<=75 then M(t(N+1,h.y),S(at[h.nm])..'. ĞŸĞ¾Ğ»Ğ³Ğ¾Ğ´Ğ° Ğ±ĞµĞ· ÑˆĞºĞ¾Ğ»Ñ‹ Ğ¸ Ğ³Ğ¾ÑÑ‚ĞµĞ¹.',S(at[h.nm])..'. Half a year without school or visitors.')elseif av>=16 then M(h.y,S(at[h.nm])..': Ğ¿Ğ¾Ğ¼Ğ¾Ğ³Ğ°Ğ»'..K..' Ğ² Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğµ, Ğ½Ğ¾ÑĞ¸Ğ»'..K..' Ğ²Ñ‘Ğ´Ñ€Ğ° Ğ¸ Ğ¿Ğ¸ÑÑŒĞ¼Ğ°.',S(at[h.nm])..': helped in the hospital, carrying buckets and letters.');T.gainCraft(b,12,10)end
elseif h.k=='slump'then
if av<=16 and aE and E(100)<=55 then M(t(N+1,h.y),'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ: Ğ¾Ñ‚ĞµÑ† Ğ¿Ğ¾Ñ‚ĞµÑ€ÑĞ» Ğ¼ĞµÑÑ‚Ğ¾, Ğ¼ĞµĞ±ĞµĞ»ÑŒ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»Ğ¸.','The crisis: father lost his job and the furniture was sold.');b.familyTier=t(1,b.familyTier-1)elseif av>16 and bf>=1 then bf=bf+1;if bf==2 then M(h.y,'ĞĞ¿ÑÑ‚ÑŒ ĞºÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ¡Ğ±ĞµÑ€ĞµĞ¶ĞµĞ½Ğ¸Ñ ÑĞ³Ğ¾Ñ€ĞµĞ»Ğ¸ Ğ·Ğ° Ğ¼ĞµÑÑÑ†, Ñ€ÑƒĞºĞ¸ Ğ¾ÑÑ‚Ğ°Ğ»Ğ¸ÑÑŒ.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif av>16 and b.familyTier==3 then bf=1;M(h.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. ĞÑ‚ĞµÑ† Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ» '..(h.y<1920 and'Ğ²Ñ‚Ğ¾Ñ€Ğ¾Ğ¹ ÑĞºĞ¸Ğ¿Ğ°Ğ¶'or'Ğ²Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñƒ')..' Ğ¸ Ğ½ĞµĞ´ĞµĞ»Ñ Ğ½Ğ¸ Ñ ĞºĞµĞ¼ Ğ½Ğµ Ñ€Ğ°Ğ·Ğ³Ğ¾Ğ²Ğ°Ñ€Ğ¸Ğ²Ğ°Ğ».','The crisis. Father sold the second '..(h.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif av>16 then bf=1;M(h.y,'ĞšÑ€Ğ¸Ğ·Ğ¸Ñ. Ğ‘Ñ€Ğ°Ğ»'..w('ÑÑ','Ğ°ÑÑŒ')..' Ğ·Ğ° Ğ»ÑĞ±ÑƒÑ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ: Ñ€Ğ°Ğ·Ğ³Ñ€ÑƒĞ·ĞºĞ°, Ğ³Ğ°Ğ·ĞµÑ‚Ñ‹, Ğ´Ğ²Ğ¾Ñ€.','The crisis. Took any work: unloading, newspapers, yards.');T.gainCraft(b,10,8)end
elseif h.k=='hunger'and E(100)<=70 then
if b.familyTier==3 then M(t(N+1,h.y),'ĞĞµÑƒÑ€Ğ¾Ğ¶Ğ°Ğ¹. Ğš Ğ¾Ğ±ĞµĞ´Ñƒ Ğ¿Ğ¾Ğ´Ğ°Ğ²Ğ°Ğ»Ğ¸ ÑĞµÑ€Ñ‹Ğ¹ Ñ…Ğ»ĞµĞ± Ğ¸ Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ²Ğ¸Ğ´, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°Ğº Ğ¼Ğ¾Ğ´Ğ½Ğ¾.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif b.familyTier==2 then M(t(N+1,h.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ¥Ğ»ĞµĞ± Ñ€ĞµĞ·Ğ°Ğ»Ğ¸ Ğ½Ğ¸Ñ‚ĞºĞ¾Ğ¹, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ½Ğµ Ğ±Ñ‹Ğ»Ğ¾ ĞºÑ€Ğ¾ÑˆĞµĞº.','A hungry year. Bread was cut with a thread to save the crumbs.')else M(t(N+1,h.y),'Ğ“Ğ¾Ğ»Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ğ³Ğ¾Ğ´. Ğ’Ğ°Ñ€Ğ¸Ğ»Ğ¸ Ğ»ĞµĞ±ĞµĞ´Ñƒ Ğ¸ Ğ±ĞµÑ€ĞµĞ³Ğ»Ğ¸ ÑĞ¾Ğ»ÑŒ.','A hungry year. Goosefoot soup, and salt was precious.')end
if av<=14 and b.familyTier<3 then b.stats[1]=t(2,b.stats[1]-1);b.stats[2]=L(10,b.stats[2]+1)end
end
end
if N+16<a.year then cQ(N+16)end
if ch and not a3 then
aD,bb=a.year-2,a.year-1
M(a.year-2,'ĞŸĞ¾Ğ³Ñ€Ğ°Ğ½Ğ¸Ñ‡Ğ½Ğ°Ñ Ğ²Ğ¾Ğ¹Ğ½Ğ°. Ğ’ Ğ³Ğ°Ğ·ĞµÑ‚Ğ°Ñ… Ğ¾ Ğ½ĞµĞ¹ Ñ‚Ñ€Ğ¸ ÑÑ‚Ñ€Ğ¾ĞºĞ¸, Ğ²Ğ°Ğ¼ Ñ…Ğ²Ğ°Ñ‚Ğ¸Ğ»Ğ¾ Ğ½Ğ° Ğ²ÑÑ Ğ¶Ğ¸Ğ·Ğ½ÑŒ.','A border war. Three lines in the papers, enough for a lifetime.');T.gainCraft(b,24,24)
elseif b.age>=20 and not a3 and not U.unfit and not a6 and b.sex~=2 and E(100)<=45 then M(N+19,'ĞÑ‚ÑĞ»ÑƒĞ¶Ğ¸Ğ» ÑÑ€Ğ¾Ñ‡Ğ½ÑƒÑ: ĞºĞ°Ñ€Ğ°ÑƒĞ»Ñ‹, ĞºĞ°Ñ€Ñ‚Ğ¾ÑˆĞºĞ°, ÑÑ‚Ñ€ĞµĞ»ÑŒĞ±Ñ‹.','Served his term: guard duty, potatoes, target practice.');T.gainCraft(b,24,10)end
local bc=N+((b.edu or 1)>=4 and 22 or 19)
if aD and aD<=bc and bb>=N+17 then bc=L(a.year-1,t(bc,bb+2))end
if(b.edu or 1)>=4 then M(bc,'Ğ”Ğ¸Ğ¿Ğ»Ğ¾Ğ¼ ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚Ğ°.','A university degree.')elseif b.edu==3 then M(bc,'ĞĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»'..K..' ĞºĞ¾Ğ»Ğ»ĞµĞ´Ğ¶.','Finished college.')end
if a6 then
b.noKin,b.familyTier=true,1
b.edu=L(b.edu or 1,2)b.stats[2]=L(10,b.stats[2]+1)if E(100)<=45 then M(N+15,'Ğ£Ğ»Ğ¸Ñ‡Ğ½Ğ°Ñ ĞºĞ¾Ğ¼Ğ¿Ğ°Ğ½Ğ¸Ñ: Ğ½Ğ°ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ²Ğ°Ñ‚ÑŒ Ñ‡ÑƒĞ¶Ğ¸Ğµ Ğ·Ğ°Ğ¼ĞºĞ¸ Ğ¸ Ğ´ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ÑĞ·Ñ‹Ğº Ğ·Ğ° Ğ·ÑƒĞ±Ğ°Ğ¼Ğ¸.','A street gang taught how to open locks and keep quiet.');T.gainCraft(b,24,6);T.gainCraft(b,3,6)end
b.cash=12+E(14)if b.housing=='relatives'then b.housing,b.homeCid='none',0 end
elseif aE and b.familyTier==1 and b.cash>24 then b.cash=14+E(10)end
local d=b.edu>=3 and bc+1 or N+16
local aj,bF={},a.year-(U.stop or 0)for R,x in ipairs(U.jobs or{})do aj[#aj+1]=x end
if not U.jobs then for R,x in ipairs(c_)do if not(b.familyTier==3 and co[x[1]])and(b.edu or 1)>=x[3]and(x[4]or 0)<=a.year-4 and not(x[5]==1 and b.sex==2 and N<1935)then aj[#aj+1]=x end end end
if b.edu>=3 and not U.jobs then for cE=#aj,1,-1 do if aj[cE][3]<2 and E(3)~=1 then table.remove(aj,cE)end end end
local ai=d
while d<bF-1 and#aj>0 and#P<15 do
if aD and d>=aD and d<=bb then d=bb+1;if d>=bF-1 then break end end
local bI=U.jobs and 1 or E(#aj);for R=1,6 do if not U.jobs and(aj[bI][4]or 0)>d then bI=bI%#aj+1 end end
local x=table.remove(aj,bI);if not U.jobs and(x[4]or 0)>d then break end
local u=L(bF-d,(d==ai and 1 or 2)+E(b.edu>=3 and 11 or 8))if U.jobs and#aj==0 then u=bF-d end
local cw=aD and d<aD and d+u>aD
if cw then u=aD-d;if U.jobs and#aj==0 then aj[1]=x end end
local Y=ah(am(u*4+E(7)-t(0,a.year-d-u)*0.5),4,62)T.gainCraft(b,x[1],Y)
local ak=not U.jobs and not cw and d+u<a.year-1
local br=ak and({{'Ù=OCjáÌ.'},{'Ğ¥ó Jh^Ò.'},{'ĞĞ°Ğ´Ğ¾ĞµĞ»Ğ¾, ÑƒÑˆ'..w('Ñ‘Ğ»','Ğ»Ğ°')..'.','Grew tired of it and left.'},{'÷.'},co[x[1]]and{'Ğ˜DÃ@KJOKEÚ.'}or{'öL]z=EAÖ u.'}})[E(5)]or nil
local bs=u==1 and c('')or a.years(u)if U.jobs and x[4]then P[#P+1]={d,bH(x[2])..', '..bs..'.'}else M(d,'Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ»'..K..' '..bH(x[2])..', '..bs..'.'..(br and' '..S(br)or''),'Worked '..tostring(x[2][2])..', '..bs..'.'..(br and' '..tostring(br[2])or''))end
b.lastCraft=not ak and x[1]or b.lastCraft
d=d+u+(E(3)==1 and 1 or 0)end
b.weeksExp=t(b.weeksExp or 0,L(10,t(0,b.age-18)))if U.last then P[#P+1]={t(N+17,a.year-U.last[1]),bH(U.last[2])}end
if b.startCid~=b.home and aQ~='refugee'and aQ~='exile'then M(a.year,'ĞŸĞµÑ€ĞµĞµĞ·Ğ´ Ğ² Ğ³. '..s.title(s.Cities()[j])..'.','Moved to '..s.title(s.Cities()[j])..'.')end
local bW={};for W,h in ipairs(P)do bW[h]=W end
table.sort(P,function(e,m)if e[1]==m[1]then return bW[e]<bW[m]end;return e[1]<m[1]end)for W=2,#P do if P[W][1]==N and P[W][2]:find(c('Ğ '),1,true)then table.insert(P,1,table.remove(P,W))end end
q.add(c('ùMEËÜİQe+O[')..s.title(s.Cities()[j])..'.',true)end
function q.hero(b)local z=b and b.vet;return z and z.w==1 and(z.m==1 and 14 or 8)or 0 end
function q.vetText(b)local z=b and b.vet
if not z then return nil end
return z.w==1 and(z.m==1 and c('Ğ“GRÈF=M')or c('öUJFL=SQ'))or c('öUJÅGJeRÈ')end
function q.add(cj,ae)q.life[#q.life+1]={D(),a.year,cj,ae and 1 or nil}
if#q.life>60 then for W=2,#q.life do if not q.life[W][4]then table.remove(q.life,W);return end end;table.remove(q.life,2)end
a.dirty=true
end
function q.standing(dM)local b=a.person
local cn,a_,U,bS=a.EduLaw,a.Politics,a.Biz,a.Jobs
if cn and(cn.prisonDays or 0)>0 then return c('Ğ—õÁ')end
if a_ and a_.mayorCid>0 then return c('ĞœÑ . ')..s.title(s.Cities()[a_.mayorCid])end
local ae,u,cz
for R,O in ipairs(U and U.firms or{})do if O.illegal then cz=true else u=(u or 0)+1;if not ae or O.fmt*10+(O.level or 1)>ae.fmt*10+(ae.level or 1)then ae=O end end end
if ae then
local dG=ae.fmt==9 and c('Ğ¥ó Oï')or ae.fmt>=5 and((ae.level or 1)>=3 and c('Ğ—')or c('öÛQø Ñ„oç'))or ae.fmt>=3 and c('Ğ¥ ')or c('À=oOPQ')
return dG..(u>1 and c(', : ')..u or'')end
if cz then return c('Ğ¢@×+Qø')end
if bS and bS.current then return bS.current.posTitle or b.jobTitle or''end
if b.traits and b.traits.record and q.freed then return c('Ğ‘ õÁ')end
return q.vetText(b)or bT.originTitle()end
local function dw()local b=a.person
local b3,Y=0,0
for R,O in ipairs(a.Biz and a.Biz.firms or{})do if not O.illegal then b3=b3+1;Y=t(Y,not a.Biz.retail(O)and(O.level or 1)or 0)end end
local aY=a.Family
local cF=0
for k,z in pairs(b.crafts or{})do if z>=75 then cF=k end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=b3,l=Y,h=#cY.allProps(),e=b.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aY and aY.p and aY.p.st or 0,k=aY and#aY.kids or 0,n=aY and#aY.kin or 0,r=b.cash>=2000 and 1 or 0,w=cF,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function dE(b)local p,F=dw(),q.seen
local bk=a.Family
if F.m then
if p.m~=F.m then
if p.m>0 then q.add(c('Ğ˜'..bC(b,'','Ğ°')..' Ñ . ')..s.title(s.Cities()[p.m])..'.',true);C.push('fate_mayor',{c=p.m})else q.add(c('Ğ‘ßCÉÑæH')..s.title(s.Cities()[F.m])..'.',true)end
end
if p.f>F.f and not F.f1 then p.f1=1;q.add(c('÷×ÁsQ[DM')..(a.ru and bC(b,'','Ğ°')or'')..c('Å=oOPQr.'),true);C.push('fate_firm',{c=s.S(a.hero)})elseif p.f>F.f then q.add(c('Ğ•ÿÁ YÓQFÍ[')..p.f..'.')end
if p.f==0 and F.f>0 then q.add(c('ÀÎ=CQEjá.'),true)end
if p.l>=3 and(F.l or 0)<3 and not F.l3 then p.l3=1;q.add(c('ÙYRGsEÁ øV.'),true);C.push('fate_plant',{c=s.S(a.hero)})end
if p.h>F.h then q.add(p.h==1 and c('ı@E×Á ^Á.')or c('ù=ÜADMEß[')..p.h..'.',p.h==1)end
if p.e>F.e then q.add(p.e==4 and c('ÀX@sZ OïSU.')or p.e==3 and c('úy@ X=.')or c('ÀX@ ßÈ+PtP.'),true)end
if p.j>F.j then q.add(c('ÀoVhäõ[')..a.EduLaw.prisonDays..c(' .'),true)elseif p.j<F.j then q.freed=D();q.add(c('÷VBpuYë'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then C.push('fate_free',{c=s.S(a.hero)})end end
if p.s>F.s and bk.p then q.add(p.s==3 and c('÷: ')..bk.p.n..'.'or p.s==2 and c('Ğ–ÁCt[')..bk.p.n..'.'or c('Ğ : ')..bk.p.n..'.',p.s==3)elseif p.s<F.s then q.add(c('ö&VBYó QVRsZë'),true)end
if p.k>F.k then q.add(c('Ğ Y^dèÁe[')..bk.kids[p.k].n..'.',true)end
if p.n<F.n then q.add(c('ùCDMEÌàEQVT.'),true)end
if p.r>F.r and not F.r1 then p.r1=1;q.add(c('ÀNÔC$2000WBÃT.'),true);C.push('fate_rich',{c=s.S(a.hero)})end
if p.w>0 and F.w==0 then q.add(c('ĞœDN&×ÍEQ[')..T.craftName(p.w)..'.',true)end
if p.v>F.v and not F.v1 then p.v1=1;q.add(c('öTdXeD[')..(a.Jobs.current.posTitle or'')..'.',true)end
if p.u>F.u then q.add(c('ÀVOC O[')..a.Under.rankTitle()..'.',true)end
end
for R,g in ipairs({'f1','l3','r1','v1'})do p[g]=p[g]or F[g]end
q.seen=p
end
C.add({fate_mayor={t={'ıõAK*Ø'},x={'öËRÃ^Aõ JG& ã~Hú OÍEÉ~áqUHĞ—PE TóUBéCñN=FBpDXCíû÷GeüFLW+ÿÁ Y]FêCû÷GeüH÷ ÍE]Á?'},
o={{{'úAîÅZ'},{mood=8,energy=-12,fame=8},{'ıRNRiMATõ ÅEO.'}},{{'öÊWMOV'},{craft={16,5},stress=5},{'öCjï^FÆ OÚãHú]VAVË.'}},{{'úáIËô'},{mood=16,stress=-10,cash=-5},{'ÀGíLMBÚz=ÿÍEÑJ.'}}}},
fate_firm={t={'÷×RwT'},x={'ĞœM jy^RwÕHùBRBÑ„Ë^FÖ ãFAKÑàEreEDJe[NIÁFÆSdBÑ+ïõFqë'},
o={{{'ÀNÔ+@IJ~ÊËZ'},{craft={9,5},energy=-14,mood=8},{'ÀNÔ+LÕPQILŞ^&Ø& ì+ÕõáFÆoÎIÊ&Î=.'}},{{'ÀÊwIqM'},{cash=-6,fame=8,mood=10},{'÷ÑŠQAÁFÕ^AMHùENIf ]õ.'}},{{'úDåNõ yU&'},{mood=12,stress=-6},{'úpKL DZHĞ˜eBÔ&W&VUUw.'}}}},
fate_plant={t={'Ğ¢ '},x={'Ğ¢NIîÅGUdEqræÕHĞ ñCOõKçFËijáqõKÑ„hñçHşQÍødŞS:&QC-OIAWf.'},
o={{{'ÀÜGåDXVõ Ç$40'},{cash=-40,fame=14,mood=8},{'÷ TMdFrR tJÉ]ŞHĞ tJ uQÒ.'}},{{'ÀYİIr MVôCJVEÇ$25'},{cash=-25,fame=8,stress=-5},{'ù=Qõ OÆÉM.'}},{{'öÌE~TP'},{stress=6,fame=1},{'şQÍødÛHùBjhCL^fIToPJFVßÓLê.'}}}},
fate_free={t={'Ğ—B*Ë'},x={'ö*BjáÄIBeHö TÉJTFpÌøCuÈ+@[-ÆÃUÒ&shOZFzZHùÆÉ~SHıBN?'},
o={{{'ùÊte'},{mood=10,stress=-12},{'ÀNÔ+~Tğ NÖ fHö*+NÖsqHĞ¢U+M õ.'}},{{'ùA]Z  TN'},{cash=10,stress=6,craft={24,3}},{'ÀZàò@ËH÷ÁFTMFoõKLZ.'}},{{'ÀGDEAA~U'},{mood=18,stress=-18,energy=-8},{'úTMÎFÆNdBÑÆrRGÌ.'}}}},
fate_rich={t={'ş '},x={'öiNwSMAqHĞ ôCìçCiMAßE é JVJHş@AKpDXCAXPFÓT-Æe]SQe.'},
o={{{'úêåAXP'},{stress=-6,mood=6},{'ĞœXÊTMÎIÃFr S.'}},{{'ıÜõFéóFìAÇ$45'},{cash=-45,mood=26,stress=-16},{'úÑ„øôKoRf Bà-ÆqeHöWCL^.'}},{{'ÀZñIoõ Ç$60'},{cash=-60,fame=18,mood=14},{'şUA]oVMAfH÷ *e+ALr-Æ ×DZ.'}}}},
draft={t={'ÀVtT'},x={'ö]HùBDXCÌD&ÅPõ[SdjBRÎrFUIACêÕä@ğQHĞ—BãZ -ÆéCLÁ.'},
o={{{'Ğ˜ApÑ„GK(Bwø)'},function(b)return q.serve(b,60)end},{{'úÕSdÇ$80'},{cash=-80,stress=8,mood=-8},{'öJWÁ RfğXÖF]qOd~*WCM&Ë.'}},
{{'ùB×@È+jY'},{craft={3,6},energy=-20,stress=10,cash=8},{'ş@øÊfVRs@IiñSCYÓAÆHıByEUSFCÉP.'}}}},
})function q.serve(b,az)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c('ĞœÑBÉoqõ.');return false end
local aK,cf,cA=a.Jobs and a.Jobs.current,b.cash,b.rentDebt
if aK then a.Jobs.quit();aK.shiftsDone,aK.owed,cf=0,0,b.cash end
local ar=a.noEvents;a.noEvents=true
local ax=a.Week.newLedger(b)for R=1,az do
b.satiety=t(b.satiety,60);b.energy=t(b.energy,60);b.illness=0;b.health=t(b.health,45)ax.stopReason=nil;b.cash,b.rentDebt=t(b.cash,cf),cA
if a.Week.passNight(ax,'dorm')=='dead'then break end
end
a.noEvents=ar
if not b.alive then return''end
T.gainCraft(b,24,18);b.cash=t(b.cash,cf)+45;b.rentDebt=cA
b.stress=ah((b.stress or 0)+28,0,100)local P,x='',J(100)local bd=J(100)<=25+T.craftLevel(b,24)/4
if x<=5 then b.alive=false;b.health=0;b.deathCause='violence';a.EduLaw.checkDeathBio();return c('öWCïÏÄ.')
elseif x<=30 then b.health=t(20,b.health-30);P=c('Ğ ôO[wøRæÎSMH')end
if aK and s.S(a.hero)==aK.cid then a.Jobs.current=aK;b.job,b.jobTitle=aK.roleId,aK.posTitle..' Â· '..(aK.employer or'');P=P..c('ĞœtEpJ~CJOÌH')end
b.vet={y=a.year,w=1,m=bd and 1 or 0,live=1}q.add(c('Ğ¤. ')..P,true)return c('şBwøBFhAAÈFK~*+OK H')..P..(bd and c('ùBÃA=MH')or'')..c('Ğ§r ySÒR]FèKÖRf.')
end
function q.warStart(ar)local k=ar.co
local u=#s.Countries()ar.foe=u>1 and(k+J(u-1)-1)%u+1 or nil
ar.y0=a.year
end
function q.warEnd(ar)local bO=J(100)<=55
local h={k='war',y=ar.y0 or a.year,e=a.year,a=ar.co,b=ar.foe,w=(bO or not ar.foe)and ar.co or ar.foe,why=1+(ar.y0 or 0)%#bV}
q.own[#q.own+1]=h
local b=a.person
if b and b.vet and b.vet.live then
b.vet.live=nil;b.vet.w=bO and 1 or 0
q.add(bO and c('öpÔJ]:RæîCfRDèõKTæG.')or c('öpŞJ]HúW+DJõÒWCVhS.'),true)
if bO and s.S(a.hero)then a.Politics.addFame(s.S(a.hero),b.vet.m==1 and 25 or 14)end
end
a.log(c('Ğœ'),q.eventText(h)..'.')end
local function c8()local b=a.person
a.header(c('÷'),q.standing())a.tabs({c('Ğœ '),c('ş '),c('Ğ˜DhdJ')})
local an={}if a.filter==1 then for W=#q.life,1,-1 do local h=q.life[W];an[#an+1]={h[2],h[3],h[4]}end
elseif a.filter==2 then for R,h in ipairs(q.before)do an[#an+1]={h[1],h[2]}end
else
for R,dh in ipairs({q.world(),q.own})do for R,h in ipairs(dh)do an[#an+1]={dx(h),q.eventText(h)..'.',aw(h,s.C(a.hero))and h.k~='slump'and h.k~='flu'and 1 or nil}end end
table.sort(an,function(e,m)return tostring(e[1])>tostring(m[1])end)end
if#an==0 then a.wrap(a.filter==2 and c('ú ÑZæGCDáCAÉJOÄ.')or c('À .'),216,444,26)end
local cd=D()==0 and bT.pending
local e,m=a.pager(cd and 640 or 716,#an,cd and 6 or 7)if cd then a.btn(8,700,464,64,c('şM[NÔ+@'),a.go('story'))end
for g=e,m do
local d,h=208+(g-e)*71,an[g]local bN=#tostring(h[1])>4
a.bold(16,d+2,tostring(h[1]),bN and 96 or 56,bN and 17 or 20)a.ink(bN and 116 or 78,d+2,h[3]and 6 or 2,60)local f=bN and 130 or 94
a.wrapAt(h[2],f,d,470-f,21,3)end
a.bottom(a.go('hero'))end
local function aT()q.own,q.before,q.life,q.seen,q.ruin,q.freed={},{},{},{},nil,nil end
H.reg('past',{reset=aT,city_mod=ds,day_step=function(b)if b.alive then dE(b)end end,extra=function()return{w=q.own,b=q.before,l=q.life,s=q.seen,r=q.ruin,f=q.freed,v=a.person and a.person.vet}end,setExtra=function(f)aT()
q.own,q.before,q.life,q.seen,q.ruin,q.freed=f.w or{},f.b or{},f.l or{},f.s or{},f.r,f.f
if a.person then a.person.vet=f.v end
if q.ruin and#s.Cities()>0 then aH.refresh()end
end,screens={life=c8},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c=a.L
local s,aZ,T,C,ap=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local J=C.dice
local function S(z)return c(z[1],z[2])end
local i={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=i
local function D()return a.elapsed or 0 end
function a.jailed()return(ap.prisonDays or 0)>0 end
local cW={{'quiet',{'÷ '},{'Ni-4Rs@FJpVß]'}},
{'work',{'Ğ ~Ê ø'},{'$1  ,  +,  '}},{'books',{'Ğ‘'},{'JEA]íJDFNi-3Rs@'}},
{'gym',{'şhäo'},{'^BAOCJÒF*'}},{'gang',{'şNPdPÈ'},{' +,  -,  '}},
{'dig',{'Ğ“~VåLÍ'},{' Á,   : +20 '}},}C.ext.resp=function(R,z)i.resp=ah(i.resp+z,0,100);return c('Ğ£ ')..(z>0 and'+'or'')..z..'.'end
C.ext.guard=function(R,z)i.guard=ah(i.guard+z,0,100);return c('ú ')..(z>0 and'+'or'')..z..'.'end
C.ext.days=function(R,z)if not a.jailed()then return end;ap.prisonDays=t(1,ap.prisonDays+z);return(z>0 and c('÷ +')or c('÷ '))..z..c(' .')end
local function b1(b,e,de,c1)local A=J(100)<=30+b.stats[1]*4+T.craftLevel(b,24)/2
return C.fx(b,A and de or c1,e)..(A and c(' ö .')or c(' öEße.'))end
C.add({jail_first={jail=true,t={'ı'},x={'şïIjáfIìFÆ]ÍØHĞ¨tIFİIæÛH÷ìFWX~ hrFçqzptEsï[ûùV@ç&Kp×HĞ˜òtIÆTP?ü'},
o={{{'Ğ›Isï'},{guard=4,health=-3,resp=2},{'ù=QõRiMA×HúÅoY^ GÓ o.'}},{{'Ğ fTÊDhõ'},{resp=10,mood=6},{'÷MAEJHĞœtEMA ã][BŞXOë'}},{{'ûĞ•D[LóÒü'},function(b,e)return b1(b,e,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'À'},x={'Ğ—* &Î=+TNijJR ä~SFÆUHöwIDX êC~SHĞ›êAjNÌ.'},
o={{{'öNÏI^'},function(b,e)return b1(b,e,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'úÊAhõÚVÏ'},{satiety=-14,resp=6},{'ú JDNÒHùjBoÁ&.'}},{{'ÀÊJÏ'},{guard=10,resp=-16},{'Ğ¥RNÏÌHĞ VhiBDXZ Dò]X.'}}}},
jail_letter={jail=true,t={'À'},x={'ıyïKáKAj@ o×HÀñN ]ZFCDGAÔJiNOËFPEÜMeCøQZR[ZBêFÎ= jÁæÒFf .'},
o={{{'ÀNSÊA~US'},{stress=-14,mood=12},{'úziÄMAAJHÀEÒRECÍ.'}},{{'Ğ§SÊ TN'},{resp=8,stress=-8},{'Ğ—BdNMAHĞ˜drRJòXÎVOr.'}}}},
jail_shiv={jail=true,t={'ú'},x={'ùñõÅNïÏòõ TNHÀYR PJZ PñTHöRSCÁRNÔFBQV& hrÚr-Æ~oKÚXã.'},
o={{{'öİIp'},{days=7,resp=22,guard=-14},{'ıøNFXYäçİãsqRs@HĞ—PEpNIoáì.'}},{{'ûù Áü'},{guard=-4,resp=2,stress=8},{'ùCLï^FÓAÉTM.'}},{{'ÀTÊpÎ='},{guard=14,resp=-26,health=-8},{'öfÅNQAsÃõ TNH÷sÁ BJë'}}}},
jail_chess={jail=true,t={'À&WMOZ'},x={'ùMO õiÿUF r&JI PHöC~TMÄ:RJIfeFŞJIueHşÎíéCJD@.'},
o={{{'Ğ˜JIte'},function(b,e)local A=J(12)<=b.stats[4];return C.fx(b,A and{guard=16,resp=8}or{guard=8,mood=4},e)..(A and c(' ĞœKpoøPZ YHú XM ÏFLZÚŞ^ èq.')or c(' öiŞJòJ×Hú ÑÆøO.'))end},{{'À'},{guard=10,mood=-4},{'ú jU^HùErğEoİe.'}},{{'ú'},{resp=5},{'ö TNCYu^HşÎíENBDBD.'}}}},
jail_card={jail=true,t={'ı  '},x={'ıXYBÔ@B çBALJ@BÁHùBy&FeAAñN=Is.'},
o={{{'÷tIJ'},function(b,e)local A=J(2)==1;return C.fx(b,A and{resp=8,satiety=12}or{satiety=-8,stress=4},e)..(A and c(' öRJòVõsËäÑŠQAÁ.')or c(' ùÎAÌHĞ¥*Còeç.'))end},{{'÷åÃ'},{resp=6,stress=-4},{'÷&KLC.'}}}},
jail_riot={jail=true,t={'Ğ‘'},x={'Ğ˜ DXV+UKÄçHı-ÆLÁ PJF-Æ~á éõsïHúJp~D^BR*ËäDGSÒ.'},
o={{{'Ğ£tAJ@àEJOT'},{guard=30,days=-10,resp=-8,health=-4},{'úÚMRË ÃÕ NÖ èÁÕHĞ‘ALò]ï.'}},{{'ÙNUdAP'},{stress=8},{'ı ÃÅEõäT.'}},{{'Ğ‘ '},{resp=28,guard=-30,days=14,health=-10},{'öiŞNMÄIeHúW+KJTÊßë'}}}},
jail_teach={jail=true,t={'Ğ“'},x={'÷ìo&&Î=+AMdÁLZ[yWCzSPH÷* zr SMAÃFAyÚèqUFÆJÌ.'},
o={{{'Ğ£åÍEEJ'},{craft={13,6},resp=10,mood=10},{'ÀNÔ yÅGÁ&×+oVhH÷TM[û÷ÛÓ]Äeü.'}},{{'Ğ§SÊr&ËZ'},{resp=5,stress=-6},{'öiSMAteHşCÕÈCt.'}}}},
jail_deal={jail=true,t={'À'},x={'Ğ§QVR *rÅMÆoÁWBØOF~RiÍEÉ]UHûöUF~ÖÁCrYôHúó JHĞÚíf wIOÆÉGUü.'},
o={{{'÷àfSÒ'},{cash=18,resp=20,guard=-8,stress=6},{'öËÅN=MAUiAéõ Ñ„Ë^õ.'}},{{'ú'},{stress=4,mood=4},{'úWCuQÒHú jÄM.'}}}},
})C.add({jail_back={jail=true,t={'÷ '},x={'÷ì& hrsCÉ^ÒHûıÕsNMHÀYÕFJØFŞJÌüHùBD@CÁ ÿÁRAjÃç.'},
o={{{'ú '},{resp=12,mood=4},{'öËWM^AõFÁeFTÅoVh.'}},{{'úJILÕ'},function(b,e)local A=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return C.fx(b,A and{resp=14,stress=-6}or{resp=2,satiety=-6},e)..(A and c(' ÀYíïÏfFAW+Y.')or c(' Ğ¢NIAYEÉqë'))end},{{'Ğ›IÌøZ  D@'},{stress=-4,guard=4},{'ÙÃAoÎIŞXS.'}}}},
jail_rat={jail=true,t={'ıáBĞœP^Ø'},x={'ıáBoYKTRNFSdsïAAzJVhHıËNBLS[eK^AÕU.'},
o={{{'şQSdh'},{satiety=-5,mood=12},{'ùBURN powBVøHúK]MOT.'}},{{'Ğ£åÁWÎåjÄç'},function(b,e)local A=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return C.fx(b,A and{resp=16,mood=6}or{mood=2},e)..(A and c(' ÀñBjJ~MHĞ‘NÁKG.')or c(' ÙÄÕ pÑŠQHöFŞÛ.'))end}}},
jail_tooth={jail=true,t={'Ğ—'},x={'Ğ£&Î=BJEÿÁÕHöJğz UïFBÍYdİOøHĞ•DIOTFïIAtIVUV.'},
o={{{'öİÒ&ËZ'},{craft={12,4},resp=12,stress=4},{'Ğ—RUQR hhHúJpLBè×.'}},{{'Ğ¢èVÊJ'},{guard=-6,resp=8},{'÷MA+TGHöJÅoÁR ìT.'}}}},
jail_choir={jail=true,t={'Ğ¥'},x={'÷ÿ@O&uJzh ÅJOÕHĞ¢@*WUFtIBZÿíAYó ñ@IGç+@O.'},
o={{{'À'},{craft={25,4},guard=8,mood=8},{'ùBÔãW~CwÏEDHĞ ÁTF&êMOõFU.'}},{{'ÀN×JÊ~'},{guard=5,stress=-4},{'öiNïÏòCJHùÆÉjU^.'}}}},
jail_wall={jail=true,t={'÷  '},x={'Ğ—BD@+-ÆÔDçqzÕHĞ¢AeAL YÓAÆCV.'},o={{{'Ğ uJIV'},function(b,e)local A=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if A then i.dig=L(100,i.dig+12)end;return A and c('ûı U&qüHıäJBPUÒ.')or c('öYKûTüHöêeFyÅGDEXY@.')end},{{'ÀÜÊ ~U'},{mood=10,stress=-4},{'öiu@ÄIô~ZH÷ÄIuFNÖ U ç.'}},{{'÷TÊJ'},{guard=14,resp=-18},{'÷ÅèJ^ÒHĞ¢pTMfIéë'}}}},
jail_cook={jail=true,t={'ÀV jXQ'},x={'ÀV&ÁF~=&×ÍHùBÕÉoDBÄãFã ÃiALVpT.'},
o={{{'öDÊ ~'},{craft={20,6},resp=12,satiety=18,guard=6},{'şuAŞ^AØCRç.'}},{{'Ğ£ '},{resp=6,satiety=6},{'Ğ•EQ^AOFpÎr.'}}}},
jail_tailor={jail=true,t={'ĞœWMOT'},x={'ùMO JDXDQFB~ jJHú DK hhCANKõAÃT.'},
o={{{'Ğ fDåÔ'},{craft={2,5},guard=16},{'ùB~CysMHöNÔCBY.'}},{{'ÙåÚÛÕ Mu'},{resp=18,guard=-6,mood=10},{'Ğ˜hWÁ ÁFàBM Hı DMAXS.'}}}},
jail_snow={jail=true,t={'ş'},x={'ùBŞCMAPHşh M@çFEßFJO Áz^Cf.'},
o={{{'Ğ ~Ê ~Õ'},{health=4,guard=6,stress=-8},{'Ğ ALOÌFÆyAÃç.'}},{{'÷å]MOT'},{resp=12,guard=-4,mood=8},{'öQÚêHúu@Ó~Hú&ËÅoY^&~U.'}}}},
jail_judge={jail=true,t={'÷-'},x={'ùV&Î=&Ëğ&ÁHĞ“VhSFÆM B@FAŞKïõõ Õ.'},
o={{{'Ğ£DåBGAJq'},{craft={14,8},resp=-2},{'ú JJRCQEBNBA]ÁRWÁ AçHşCq.'}},{{'Ğ£DGår&'},{resp=14,mood=8},{'ÀoVh^A õÚVHúMVÊyWCDM.'}}}},
jail_boots={jail=true,t={'÷'},x={'Ğ§QV YKpXõäÜzLHĞ¥*FLAÖ DhH÷~KpORë'},
o={{{'Ğ‘*dBO'},function(b,e)return b1(b,e,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'À=êåè'},{resp=8},{'öJ QV&sNeWàHúR Yó.'}}}},
jail_doctor={jail=true,t={'Ğ‘ßOT'},x={'şãh DMäuáHûĞ–Muit?ü Ğ¢Ë DCŞDAAãÓpèÕ.'},
o={{{'ıİI=SQe'},function(b,e)local A=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return C.fx(b,A and{health=10,stress=-12}or{guard=-5,stress=3},e)..(A and c(' ù=Qd èçHÀGYiQAq Ìe.')or c(' ûıQIPJÈFİ+üFjÄMsãh.'))end},{{'ÀZñIr&ğßÈ'},{craft={12,6},guard=10},{'úW^RfğóVÊAXP.'}}}},
jail_paint={jail=true,t={'À'},x={'úJOÅGK]oVÊtÅEÄOõHúÄO[ûJqü.'},o={{{'ù'},{guard=12,mood=6},{'ùtBTMFÆLêH÷qBÉ~Of.'}},{{'öİIZRNÁ'},{satiety=16,resp=6},{'Ğ ÄVMAUGHùÎRQ XÈ.'}}}},
jail_bird={jail=true,t={'Àø  '},x={'ö h MUQBMíAÉêz]AÔYHödõBXzBÁ X.'},
o={{{'öDåNÖ ãÓJe'},{mood=14,resp=6},{'Ğ£UQHö KN OÆÉÃMÒ.'}},{{'ÙLOFCãe'},function(b,e)i.dig=L(100,i.dig+10);return C.fx(b,{mood=4},e)..c(' ÀøBLTMB*HúDMÎIDÊyë')end}}},
})local bU={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function i.has(j)local B=s.Cities()[j]return B and not B.ghost and(s.Countries()[B.country].cap==j or B.class>=3 and a.roll(j,611,3)==1)or false
end
function i.town(j)if not j or i.has(j)then return j end
local f,d=s.xy(s.cityHex(j));local aC,bX
for g,B in ipairs(s.Cities())do if B.country==s.Cities()[j].country and i.has(g)then local e,m=s.xy(s.cityHex(g));local y=(e-f)^2+(m-d)^2;if not bX or y<bX then aC,bX=g,y end end end
return aC or j
end
function i.enter(az)local j=s.S(a.hero)local bi=az>7 and i.town(j)or j
i.from=nil
if bi and bi~=j then
i.from=j
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=s.cityHex(bi);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();s.updateRoutes()aZ.onArrive(bi);if a.Store.swapActiveTown then a.Store.swapActiveTown(bi)end
a.log(c('÷'),c('öRræîCõWUHĞ­ìLFRyC èÁFfÅoÖòæî ')..s.title(s.Cities()[bi])..'.')end
i.act,i.resp,i.guard,i.dig,i.total,i.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,az,0
i.terms,i.asked,i.next=i.terms+1,-99,D()+8+J(4)C.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local a_=a.Politics
if a_ then
for j,O in pairs(a_.fame)do a_.fame[j]=O<0 and O or ag(O*0.45)end
if a.Mayor then a.Mayor.fall(c('ÀoVhRD^R&^:RißCÉÑ.'))end
end
for R,k in ipairs(aZ.contacts)do k.trust=t(5,ag((k.trust or 14)*0.75))end
if i.terms<=2 then C.push(i.terms==2 and'jail_back'or'jail_first',{})else i.next=D()+3 end
end
function i.parole()local b=a.person
if i.served*2<i.total then return false,c('ÀGåêeF~ÚVÏ&GT.')end
if D()-i.asked<14 then return false,c('ıZÄ&uJUdJRsC=Q.')end
return H.tx(function()i.asked=D()local c2=ah(i.guard-10+b.stats[5]*2+ag(T.craftLevel(b,14)/3)-i.terms*8,3,92)if J(100)<=c2 then
ap.prisonDays=1
a.err=c('ıZÄ&àf^f[jBÔ&uYÈ.')else a.err=c('ıZÄd~TMHÀZàõKJ~BA*C~eO& Je.')end
return true
end)end
function i.escape()return H.tx(function()i.e=a.Escape.new();a.screen='escape';return true end)end
function i.escaped(A)local b=a.person
return H.tx(function()i.e=nil
if A then
local ak=ap.prisonDays
ap.prisonDays=0
local j=s.S(a.hero)or 1
ap.openCase(j,c('À'),200,L(120,ak+40),10)if a.Past then a.Past.add(c('ÀuÍ  õHĞ¢NIf ÿK Ñ+DJë'),true)end
a.err=c('öWBXHĞ—BwİI+CNwIJOø.')
a.screen=s.S(a.hero)and'place'or'map'else
i.dig=20;i.guard=t(0,i.guard-30)ap.prisonDays=L(160,ap.prisonDays+25);i.total=i.total+25;b.health=t(8,b.health-10)a.err=c('À  . ÷ +25 .');a.screen='prison'
end
return true
end)end
local function bn(b)if not a.jailed()then
if i.from and i.total>0 then local u=8;b.cash=b.cash+u;a.err=c('ö&uYÈHöRæîC')..s.title(s.city(a.hero))..c('Fp*sZRMA$8.');a.log(c('Ğ¢õ'),a.err);i.from=nil end
return
end
i.served=i.served+1
local e=i.act
local function bh(u)b.stress=ah((b.stress or 0)+u,0,100)end
if e=='quiet'then bh(-4);if i.served%3==0 then i.guard=L(100,i.guard+1)end
elseif e=='work'then b.cash=b.cash+1;bh(-1);i.guard=L(100,i.guard+1);if i.served%4==0 then T.gainCraft(b,3,1)end
elseif e=='books'then bh(-3);if i.served%3==0 then T.gainCraft(b,i.served%2==0 and 14 or 13,1)end
elseif e=='gym'then bh(-2);T.heal(b,1);if i.served%4==0 then T.gainCraft(b,24,1)end;a.Odds.grow(1,3)elseif e=='gang'then
i.resp=L(100,i.resp+1);if i.served%2==0 then i.guard=t(0,i.guard-1)end
if i.served%5==0 then T.gainCraft(b,24,1)end
elseif e=='dig'then
i.dig=L(100,i.dig+4+ag(b.stats[1]/4));bh(1)if J(100)<=(i.guard<35 and 5 or 3)then
ap.prisonDays=L(160,ap.prisonDays+20);i.total=i.total+20;i.dig,i.guard,i.act=0,t(0,i.guard-25),'quiet'
a.log(c('Ğ¢õ'),c('Ğ› . ÷ +20 .'))end
end
if i.resp<12 and J(12)==1 then b.health=t(8,b.health-6);bh(6);a.log(c('Ğ¢õ'),c('ùñõ ~uJòYEALÕ.'))end
if D()>=i.next and ap.prisonDays>2 and not C.q[1]then
i.told=i.told or{}local ak={};for W,x in ipairs(bU)do if not i.told[W]then ak[#ak+1]=W end end
if#ak==0 then i.told={};for W=1,#bU do ak[W]=W end end
local W=ak[J(#ak)];local g=bU[W]
if C.push(g,{})then i.told[W]=1;i.last=g;i.next=D()+7+J(6)end
end
end
local function c7()local b=a.person
if not a.jailed()then a.screen=s.S(a.hero)and'place'or'map';return end
if i.e then a.screen='escape';return end
local y=ap.prisonDays
a.header(c('Ğ¢õBîB')..s.title(s.city(a.hero)),c('ÜMÎI')..y..c(' .  ')..t(i.total,y+i.served)..(i.terms>1 and c(' Â·&GWZN ')..i.terms or''))
a.bar(70,c('Ğ—'),b.health,100)a.bar(102,c('ù'),b.stress or 0,100)a.bar(134,c('Ğ£'),i.resp,100)a.bar(166,c('ú'),i.guard,100)a.bold(16,202,c('Ğ§r jİiO'),448,19)
for W,e in ipairs(cW)do
local d=230+(W-1)*60
local cK=i.act==e[1]a.card(8,d,464,55,function()H.tx(function()i.act=e[1]end)end)if cK then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(cK and'â— 'or'')..S(e[2])..(e[1]=='dig'and i.dig>0 and' Â· '..i.dig..'%'or''),440,19)
a.text(20,d+30,S(e[3]),440,16)end
a.btn(8,598,228,56,c('ÀGå@'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,y>7 and c('ù')or c('şEyøBGT'),function()a.Week.advanceTurn(L(7,y))end)
if i.dig>=100 then a.btn(8,660,228,56,c('Ğ‘!'),function()a.confirm(c('Ğ‘ÊÍYWñõ?'),c('Ğ•òLõFGRJDzp25sHĞ•òÁFfğKÄÊ Ñ+DJë'),i.escape,c('Ğ‘'))end)
else a.btn(8,660,228,56,c('ÀGåÎGe'),function()local A,V=i.parole();if not A then a.err=V end end)end
a.btn(244,660,228,56,c('Ğœõ'),a.go('menu'))a.text(16,728,c('ùBXCQBKÖRfH÷ÜIjGzÑoõ'),448,17)
a.text(16,750,c('AéWBAY.'),448,17)end
local function aT()i.from,i.e=nil,nil;i.act,i.resp,i.guard,i.dig,i.total,i.served,i.terms,i.asked,i.next,i.last='quiet',15,50,0,0,0,0,-99,0,nil end
H.reg('prison',{reset=aT,day_step=bn,extra=function()return{a=i.act,r=i.resp,g=i.guard,d=i.dig,t=i.total,s=i.served,n=i.terms,k=i.asked,x=i.next,l=i.last,f=i.from,e=i.e}end,setExtra=function(f)aT();i.from,i.e=f.f,f.e;i.act,i.resp,i.guard,i.dig,i.total,i.served,i.terms,i.asked,i.next,i.last=f.a or'quiet',f.r or 15,f.g or 50,f.d or 0,f.t or 0,f.s or 0,f.n or 0,f.k or-99,f.x or 0,f.l end,
screens={prison=c7},})
end
do
local a=H.V
local ag,L,t,am,ah=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local c,ad=a.L,a.roll
local s,aH,aZ,T,C,I=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local J=C.dice
local function S(z)return c(z[1],z[2])end
local function D()return a.elapsed or 0 end
local l={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=l
local bl={{'care',{'Ğ‘ø'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'ÀXøFLÈ'},0.18,{4,11},2,'safe'},{'clean',{'öYBAhT'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'ÀÎudAoõ'},0.12,{23},3,nil},
}l.LINES=bl
function l.level(j,aa)local m=l.budget[j];return m and m[aa]or 100 end
local function b_(B,X)if not X[4]or X[1]=='social'then return true end
for R,g in ipairs(X[4])do local w=B.services[g];if w and w.count>0 then return true end end
return false
end
function l.cost(j,X,Y)local B=s.Cities()[j]if not b_(B,X)then return 0 end
local aU,u=0,0
for R,g in ipairs(X[4]or{})do if B.services[g]then u=u+1;aU=aU+a.Works.loss(j,g)end end
return am(I.potential(j)*0.92*X[3]*(Y or l.level(j,X[1]))/100*(u>0 and 1-0.8*aU/u or 1))
end
function l.spending(j)local u=0;for R,X in ipairs(bl)do u=u+l.cost(j,X)end;return u+(l.debt>0 and I.mayorCid==j and 24 or 0)end
function l.change(j,aa,y)if I.mayorCid~=j then return false end
local cU=l.level(j,aa)local Y=ah(cU+y,0,150)
if Y==cU then return false end
return H.tx(function()l.budget[j]=l.budget[j]or{}l.budget[j][aa]=Y~=100 and Y or nil
if y<0 then I.changeApproval(j,-2)end
aH.refresh();a.Town.touch()if Y==0 then a.log(c('ĞœÑ'),c('Ğ¤]GqOCÜôV@[')..aa..'.')end
return true
end)end
function l.mood(j)local u,B=0,s.Cities()[j]for R,X in ipairs(bl)do
if b_(B,X)then u=u+X[5]*(l.level(j,X[1])-100)/100
elseif X[1]=='care'or X[1]=='edu'then u=u-0.5 end
end
return u+a.Works.mood(j)end
local function c3(B,y)
local m=l.budget[B.id or 0]if not m or B.ghost then return end
for R,X in ipairs(bl)do
local Y=m[X[1]]if Y then
local O=X[6]if O then y[O]=ah((y[O]or 5)+am((Y-100)/25*(O=='care'and 0.9 or 0.7)),0,10)end
if Y<50 and X[4]then for R,g in ipairs(X[4])do local w=B.services[g];if w then aH.setOpen(B,g,Y==0 and 0 or math.ceil(w.open/2))end end end
end
end
end
function l.deposit(j)return 50+(s.Cities()[j].class or 1)*35 end
function l.checks(j)local b=a.person
local b5=a.Past and a.Past.hero(b)or 0
local cJ=b5>0 and 35 or 45
local c4=not(b.traits and b.traits.record)or D()-(a.Past and a.Past.freed or 0)>=1095
return{{c('PtKX'),(b.edu or 1)>=2},{c('teDI')..I.getFame(j)..c('  ')..cJ,I.getFame(j)>=cJ},{c('LYBD')..(b5>0 and c(' (GõRÈWCÏe)')or''),b5>0 or(b.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c('ÁC ÑZæî'),b.housing~='none'and b.homeCid==j},{c('zÜABL=OC3æY'),c4},{c('zQB&'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(' ')..a.dollars(l.deposit(j)),b.cash>=l.deposit(j)},}end
function l.nominate(j)for R,k in ipairs(l.checks(j))do if not k[2]then return false,c('ùCÔL@EV[')..k[1]..'.'end end
if I.mayorCid>0 then return false,c('ö  Ñ.')end
if D()-I.lastRunDay<182 then return false,c('÷=õÿCÔhiNÖ ')..(182-D()+I.lastRunDay)..c(' .')end
return H.tx(function()local b=a.person
b.cash=b.cash-l.deposit(j)I.lastRunDay=D()l.camp={cid=j,day=D()+28,pts=0,deb=D()+12}
a.log(c('ö'),c('öiTØK ÑáHĞ“XÎVOCNÖ 4W=QFNO ')..aH.mayor(s.Cities()[j])..'.')return true
end)end
C.ext.appr=function(R,z)local k=I.mayorCid;if k>0 then I.changeApproval(k,z);return c('úuèOC')..(z>0 and'+'or'')..z..'%.'end end
C.ext.treas=function(R,z)local k=I.mayorCid;if k>0 then I.ensureCityGov(k);I.treasury[k]=I.treasury[k]+z;return c('ı ')..(z>0 and'+$'or'-$')..math.abs(z)..'.'end end
C.ext.susp=function(R,z)l.susp=ah(l.susp+z,0,100);return z>0 and c('ú ÑZ àKP.')or nil end
C.ext.votes=function(R,z)if l.camp then l.camp.pts=l.camp.pts+z;return c('Ğ“ ')..(z>0 and'+'or'')..z..'.'end end
C.add({debate={t={'ş'},x={'Ğ—MÚyFÅNZ RMÿøH÷NO UdAVhS[ûĞ ÆÔFuD@eFQMAd*Ø?ü Ğ—MÚ×JqUdRË.'},
o={{{'ùÊøÑ„á'},function(b,e)local A=J(12)<=b.stats[4];return C.fx(b,{votes=A and 8 or-3,stress=5},e)..(A and c(' öMÿøi~ê^Aø.')or c(' ùBU+øÑ„C-ÆÏ.'))end},
{{'À'},function(b,e)local A=J(12)<=b.stats[5];return C.fx(b,{votes=A and 9 or-4},e)..(A and c(' ÷dØCNOHÀ~ZÚMQ.')or c(' Ğ¨ÕÚòMe.'))end},
{{'ÀoLOIr DG'},{votes=4,fame=-3,stress=8},{'úÅoLORËR ~UHĞ—M ÜMdVX@ u.'}},{{'Ğ fTÊE×'},function(b,e)local G=a.Past and a.Past.hero(b)or 0;return C.fx(b,{votes=G>0 and 11 or b.vet and-5 or-6},e)..(G>0 and c(' Ğ—MRDM.')or b.vet and c(' úÅGJeRÉÊÉ~İ.')or c(' ÷Ş^FCÔ&é^HöEQV.'))end}}},
m_bribe={t={'ı'},x={'ÀY MK  ãpAjqzpDXCyïHöWÁ $120äUBpÜF ~*+Ü DKTsq.'},
o={{{'ö'},{cash=120,susp=28,treas=-70},{'ĞœÜÚDGİHúóHùïeë'}},{{'öNÏIAUQ'},{appr=7,stress=4},{'ÀY&TMFÆÑÆòÑ„~àJÑ„H÷UQAjÄM.'}},{{'úÊ TÏ'},{treas=120,appr=3,susp=4},{'Ğ‘MNsXEÄMFT ÑÆ]PHùM ûŞü.'}}}},
m_nurse={t={'Ğ‘QCMP'},x={'Ğœ=ÁDioòL ãpÖ oTF NÎËHĞ­ÆéFr oHÀGÒKoÕäV+ãÛ.'},
o={{{'şÊ$60  TÈ'},{treas=-60,appr=8},{'öË Ü^ANÎHĞ§+ ~ÌÈ.'}},{{'ÀuÿÊRw'},{appr=-3,stress=4},{'úAjÄMAqCuÿOH÷sP.'}},{{'Ğ£Xåjóÿø'},{appr=-12,treas=15},{'Ğ§NÖW=QõRğßOøCZğEQÊX.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘QÁ  Ùè&zNHÙYsÁKUIMàVäLVÏsHşèh éCKÅoÁe+A~oKpf.'},
o={{{'ÙDåDåÑ„^á'},{appr=9,treas=-30},{'÷ÍÚQQHşèh êë'}},{{'öİI jYB$80R TÏ'},{treas=80,appr=-5},{'Ğ¢NIÑÆ]qUdûÑXàwç&hü.'}},{{'ıår '},{treas=-12,appr=-1,mood=4},{'ĞœEy^ÎIDèFrs.'}}}},
m_dogs={t={'÷uRŞ'},x={'÷ìdjBáeHÀXVpîBèzÁ JFÃdLVphKAMBr @.'},
o={{{'ÀÜGåoõKÇ$40 TÈ'},{treas=-40,appr=6},{'şè*W]^A@ÿÏF~JdLOKÅE@Ë.'}},{{'Ğ ÊE×J'},{appr=4,energy=-8},{'úÏRRòHör@eHúpìWCSU.'}},{{'ùÍEÉQP'},{appr=-4},{'öê DANIDèzf  ÑoAT Je.'}}}},
m_press={t={'Ğ–'},x={'ĞœXY+èLÁ&JqUFßED^WV+Ñ„yìäLr yÚêWBqÍEtHıJØW~Vë'},
o={{{'ÀTÊCU'},function(b,e)return C.fx(b,l.susp>20 and{appr=-10,susp=12}or{appr=8},e)..(l.susp>20 and c(' úWÁR O Ìë')or c(' ÷PRBÕe+AteHöËÚï^.'))end},{{'ö'},{appr=-6,stress=4},{'ùjBÑ„yìğWBN×+LÎë'}},{{'À=êårsXeD'},{susp=8,treas=-15},{'ú&àf^ÒHĞ˜ DMÅÄÊjUÓéë'}}}},
m_evict={t={'şZWBe'},x={'ÀYWVõ ÌøWEtAZFCÁKDÃBæJõHÀGKLÄôFJh éCèUÒ.'},
o={{{'ÀGtAÌøR uY'},{treas=-35,appr=8},{'Ğ£ÌøBÔBoqdAËdJqRæîë'}},{{'ÀNwQåÁ Frğ'},{treas=-20,appr=4},{'Ğ“JIMBpN=r&@ë'}},{{'÷'},{appr=-10,treas=20},{'Ğ£ÌøBHÀE+Lr-ÆYKDG.'}}}},
m_party={t={'÷XÈ+Ü'},x={'ĞœOD j=zpfHĞ“VhİFy èUFZsÊ@ÍHĞ•ÿÁæVhİFy õKáMÕäÉõKè.'},
o={{{'ÀVÖApèÕ'},{treas=90,energy=-10,mood=8},{'úÚMğ~eä&DÌHş@AoòÅİOø.'}},{{'ÀTÊßOøä'},{treas=50,appr=6},{'ú tÓMR HĞ­ÆLà.'}},{{'ÀJäè'},{treas=-20,appr=2},{'ú&M& ~áAÛjHöeFÆ.'}}}},
})local cr={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function l.fall(cG)l.camp=nil
if I.mayorCid<=0 then return end
I.mayorCid=0;I.lastRunDay=D()a.person.jobTitle=nil
I.lastActionMsg=cG
l.susp,l.took,l.terms,l.debt=0,0,0,0
a.log(c('ú'),cG)end
function l.onCase(cx,az)if l.camp then
l.camp=nil
a.log(c('ö'),c('öf&òR* -BXVeEQ.'))end
local j=I.mayorCid
if j<=0 then return end
I.changeApproval(j,-25)a.log(c('÷'),c('Ğ“U:WBÑBjQAQF')..a.lower(cx)..c('HúuèOC-25%.'))if az>=21 or I.approval[j]<35 then l.fall(c('÷VzRf&sXeDAEØ[')..a.lower(cx)..'.')end
end
function l.reelect(b,j)local R,R,bw=I.ensureCityGov(j)local aU=ah(am(bw*0.82+8-l.susp/4)+J(9)-5,5,92)l.terms=l.terms+1
if l.terms>=3 then l.fall(c('Ğ¢AGíLj[EjyğßCQHĞ“îğÛYoKf.'));return end
if aU>=51 then
I.termWeeksLeft=52
a.log(c('ö'),c('öfÅNJÌ[')..aU..'%.')if a.Past then a.Past.add(c('ÀNJOCÑG[')..aU..'%.')end
else l.fall(c('÷G ãy@FÔhiŞJÈ[')..aU..'%.')end
end
local function bn(b,ax)local k=l.camp
if not k then return end
if D()>=k.deb and not k.done and s.S(a.hero)==k.cid then k.done=1;C.push('debate',{c=k.cid})end
if D()>=k.day then
l.camp=nil
I.campPts=k.pts
if s.S(a.hero)~=k.cid then I.lastActionMsg=c('öfWCEæîCs@IÔ*:RfWCJÌ.');a.log(c('ö'),I.lastActionMsg)
else I.runForMayor(k.cid,true)end
I.campPts=nil
if ax then ax.stopReason=I.lastActionMsg end
end
end
function l.week(b,j,ax)local u=l.mood(j)if I.approval[j]>65 then u=u-1 end
if s.S(a.hero)~=j then l.away=l.away+1;if l.away>=2 then u=u-4 end else l.away=0 end
if l.debt>0 then l.debt=t(0,l.debt-21)end
l.susp=t(0,l.susp-1)if l.susp>8 and J(100)<=l.susp/4 then
a.EduLaw.openCase(j,c('ö'),120+l.took*2,45,7)if ax then ax.stopReason=c('Ğ WB=RİãHù]@&.')end
l.susp=0
return 0
end
if D()>=l.next and s.S(a.hero)==j and I.mayorCid==j then
local g=cr[J(#cr)]if g~=l.last and C.push(g,{c=j})then l.last=g;l.next=D()+12+J(12)end
end
return u
end
local function c9()local j=I.mayorCid
local b=a.person
if j<=0 or s.S(a.hero)~=j then a.screen='politics';return end
local B=s.Cities()[j]local dA,bq,bw=I.ensureCityGov(j)local dq,dy,bG=I.cityBudgetNumbers(j)local function aV(a2)return function()local A,V=a2();if not A then a.err=V or c('÷ .')end end end
a.header(c('ĞœÑ: ')..s.title(B),c(' ')..a.dollars(bq)..(bG>=0 and' +'or' ')..bG..c('/= ÇYuèOC')..bw..'%')a.tabs({c('Ğ‘õ'),c('÷'),c('ş'),c('Ğ“')})
if a.filter==1 then
local d=206
for R,X in ipairs(bl)do
local Y,db=l.level(j,X[1]),b_(B,X)a.bold(14,d+4,S(X[2]),226,19)if db then
for g=1,6 do local f=14+(g-1)*26;if Y>=g*25 then a.ink(f,d+33,22,12)else a.box(f,d+33,22,12)end end
a.text(176,d+29,Y..'%',64,18)
a.bold(240,d+16,'$'..l.cost(j,X),74,20,true)a.btn(318,d+4,74,48,'-',aV(function()return l.change(j,X[1],-25)end))a.btn(398,d+4,74,48,'+',aV(function()return l.change(j,X[1],25)end))else
a.text(14,d+30,c('æîCUFõAÖK&Î='),296,16)
a.btn(318,d+4,154,48,c('ÀÜGS'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,c('ù ')..dA..'%',226,20)a.btn(244,d+4,110,48,'-2%',aV(function()return I.adjustTax(j,-2)end))a.btn(362,d+4,110,48,'+2%',aV(function()return I.adjustTax(j,2)end))
d=d+60
a.text(14,d,c(' $')..dq..c(' ÇJYi$')..dy..c(' Â·  ')..(bG>=0 and'+'or'')..bG..c('RW=Qõ'),452,18)local cc=l.mood(j)a.wrap(c('ùDGOCKõU[')..(cc==0 and'0'or(cc>0 and'+'or'')..string.format('%.1f',cc))..c('%RW=QõHùC50%ÚVpèO+jáqUÒFA0% jáqõÒRë'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local al,e,m=a.Town.menu(j,0,7,606)local cS=a.Town.site(j)for x=e,m do
local V=al[x]local p=V[1]local w=type(p)=='number'and(B.services[p]or B.business[p])local bz,bP=0,nil
for R,F in pairs(a.Town.own[j]or{})do if F.k=='m'and F.s==tostring(p)then if F.w then bP=L(bP or 99,F.w)else bz=bz+1 end end end
local cD=p=='park'and bz+((B.class or 1)>=2 and not(a.Works.gone[j]or{})['park:1']and 1 or 0)or t(w and w.open or 0,bz)a.bold(14,d+3,S(V[2]),300,19)a.text(14,d+28,(bP and(c('DGSÒF=Q[')..bP)or(cD>0 and c(': ')..cD or c('')))..' Â· '..S(V[5]),316,16)
local aF=cS and a.Works.plan(j,cS,'build',tostring(p),'city')a.btn(336,d+2,136,48,aF and a.dollars(a.Works.usual(j,aF))or c('zrÌ'),function()if aF then a.Works.tender(aF)else a.err=c('÷uYe+ròæîCÉÜMÎ[-Æ]Et.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,c('ÀÛ:&eFry'),function()a.Town.show(j)end)a.btn(244,664,228,56,c('ö '),function()a.Town.cid=j;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c('ú'),bw,100)a.text(16,246,c('şEÔ*W=Q[')..I.termWeeksLeft..c(' ÇMVôC$')..I.mayorSalary()..c('/ Â·  ')..(l.terms+1)..c('  3'),448,17)
local d=276
local function m(di,a2)a.btn(8,d,464,54,di,a2);d=d+60 end
m(c('À  Â· 3  Â·  +4'),aV(function()if D()-l.meet<7 then return false,c('ÀoÁÈ+@IJRW=Qõ.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()l.meet=D();I.changeApproval(j,4);T.gainCraft(b,16,2);b.stress=L(100,(b.stress or 0)+5);a.err=c('÷* QVFoøÊÎrIŞäYpÛYeD.');return true end)
end))m(c('ÀGå@Í  DXøiÇ2 '),aV(function()if D()-l.grant<90 then return false,c('ÀGåêÓJR AwøHĞ•ÿÁ ')..(90-D()+l.grant)..c(' .')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()l.grant=D()local A=J(100)<=35+ag(T.craftLevel(b,16)/2)+b.stats[5]*2
local u=120+(B.class or 1)*110
if A then I.treasury[j]=bq+u;a.err=c('÷XøBMB')..a.dollars(u)..'.'else a.err=c('÷XøB~U^[ûşNSwü.')end
return true
end)end))m(l.debt>0 and c('Ğ“î+jÁ[ÜMÎI')..a.dollars(l.debt)or c('öİIî+jÁ $600'),aV(function()if l.debt>0 then return false,c('Ğ“fSdE$24RW=Qõ.')end
return H.tx(function()l.debt=690;I.treasury[j]=bq+600;a.err=c('ıpLL@HöJKE$24RW=Qõ.');return true end)end))m(c('öİI TÈ&C$60'),function()
a.confirm(c('ÙDåÃÕR TÏ?'),c('ş@AqFÓèdêz]A=HĞ¢àBF~DíAELhBwø õ.'),aV(function()
if bq<60 then return false,c('ı .')end
return H.tx(function()I.treasury[j]=bq-60;b.cash=b.cash+60;l.took=l.took+60;l.susp=L(100,l.susp+22);a.err=c('ùÆÉjU^HıUÒ.');return true end)
end),c('ö'))end)m(c('Ğ£A ~DÕ'),function()a.confirm(c('Ğ£AÚDBÑJ?'),c('÷=õÿCÔhWCJCr NÖÚY.'),function()H.tx(function()l.fall(c('öiò ~DÕ&Ë.'))end);a.screen='politics'end,c('Ğ£'))
end)if I.lastActionMsg then d=a.wrap(I.lastActionMsg,d+6,444,22,3)end
a.wrap(c('úuèOCOC22% ^ATpOC-$300:&VzOzfHşC=QAÉîBêCDKXÎV.'),t(d+6,660),444,21,3)
else
local y=B.d
local d=212
local function bK(u,z)a.bold(16,d,u,170,19);for g=1,10 do local f=190+(g-1)*22;if g<=z then a.ink(f,d+4,18,14)else a.box(f,d+4,18,14)end end;a.bold(416,d,tostring(z),50,20,true);d=d+36 end
bK(c('Ğœø'),y.care);bK(c('Ğ§'),y.clean);bK(c('À'),y.safe);bK(c('ş'),y.road)
d=d+6
local function bp(e,m)a.text(16,d,e,270,18);a.bold(280,d,tostring(m),186,19,true);d=d+30 end
bp(c('Ğ–'),a.num(y.pop));bp(c('Ğ˜ÿ '),a.num(y.seek));bp(c('Ğ‘'),a.num(y.poor));bp(c('À'),a.num(B.firms))
bp(c('Ğ Y^ÎIANEBY'),a.num(y.births)..' / '..a.num(y.deaths))local E,br=a.Past.ruinText(j)if E then d=a.wrap(c('Ğ“îRÎD]ÌqUÒ[')..E..'.',d+4,444,22,2)end
a.btn(8,648,228,60,c('ÀÛæ*Ø'),function()a.Town.show(j)end)
a.btn(244,648,228,60,c('ÀX]&YT'),function()a.Town.cid=j;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function aT()l.budget,l.camp,l.susp,l.took,l.terms,l.next,l.meet,l.grant,l.debt,l.away,l.last={},nil,0,0,0,0,-99,-99,0,0,nil end
H.reg('mayor',{reset=aT,day_step=bn,city_mod=c3,extra=function()return{b=l.budget,c=l.camp,s=l.susp,t=l.took,n=l.terms,x=l.next,m=l.meet,g=l.grant,d=l.debt,a=l.away,l=l.last}end,setExtra=function(f)aT()l.budget,l.camp,l.susp,l.took,l.terms,l.next,l.meet,l.grant,l.debt,l.away,l.last=f.b or{},f.c,f.s or 0,f.t or 0,f.n or 0,f.x or 0,f.m or-99,f.g or-99,f.d or 0,f.a or 0,f.l
if next(l.budget)and#s.Cities()>0 then aH.refresh()end
end,deal_cards=function(bm)if l.camp then bm[#bm+1]={c('öhiÑBNÖ ')..t(0,l.camp.day-D())..c('sHÇBf ')..I.pollSupport(l.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=c9},})
end
