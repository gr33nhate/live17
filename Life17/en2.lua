local aT=L17
do
local d=aT.V
local C,dQ,aV,S,A,a0=aT.math.fl,aT.math.abs,aT.math.min,aT.math.max,aT.math.round,aT.math.clamp
local dO,cW,au,aA=d.L,d.Ltbl,d.rand,d.roll
local ey={{30,20},{40,30},{50,40},{60,50}}local fH={'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local fG={'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}local fO={'вик','фельд','абад','елло','ов','ами'}local fN={'vik','feld','abad','ello','ov','ami'}local fQ={'','а','ен','о','ир','ис'}
local fP={'','a','en','o','ir','is'}local fL={'Вель','Саар','Кан','Оль','Мир'}local fK={'Vel','Saar','Kan','Ol','Mir'}local fF={'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'}local fE={'Iron','Copper','Coal','Silver','Gold','Tin','Lead','Bauxite'}
local gY={'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'}local gX={'Cotton','Natural rubber','Timber','Grain','Fish','Sand','Oil'}local gW={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'}local gV={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Ct','Rb','Wd','Gr','Fi','Si','Oil'}
local fD={'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'}
local fC={'Steel','Cable','Coke','Contacts','Jewellery','Solder','Batteries','Thread','Clothing','Bandages','Rubber','Tyres','Toys','Watches','Irons','Tableware','Porcelain','Shotguns','Pistols','Cars','Trucks','Glass','Paper','Furniture','Ceramics','Tools','Pumps','Fabric','Cotton','Natural rubber','Aluminium','Aircraft','Trains'}
local fz={'Холодный','Умеренный','Жаркий сухой','Тропический'}local fy={'Cold','Temperate','Hot dry','Tropical'}local fJ={'Смешанный','Холодный','Умеренный','Жаркий'}local fI={'Mixed','Cold','Temperate','Hot'}local fB={'Лес','Поле','Луг','Пески','Скалы'}
local fA={'Forest','Fields','Meadow','Sand','Rocks'}local fS={'Равнина','Холмы','Горы'}local fR={'Plain','Hills','Mountains'}local b_,b0={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}d.temps={{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
d.unlock={[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}d.drive={1,2,3,6};d.cart={3,4,5,7};d.walk={5,6,6,7,8}d.sizeId,d.pending,d.cols,d.rows,d.totalHex=1,1,30,20,600
d.nations,d.density,d.nn,d.nd,d.chance,d.pendingChance=3,5,3,5,6,6
d.ocean,d.modern,d.civic,d.legacy=true,true,true,false
local bk,aU,af,bs,bc,bU,aR,d2,dq,bO
local F,ai,bZ,aS,c_,br={},{},{},{},{},{}local b8,gZ,bC,aY,cR,dt=nil,nil,{},0,{},{}local s={}local function dj(c)return bk[c]&0x7F end
local function cY(c)return(bk[c]>>7)&0x7F end
local function aH(c)return(bk[c]>>14)&0x7 end
local function bA(c)return(bk[c]>>17)&0x3 end
local function bi(c)return(bk[c]>>19)&0x1FF end
local function aO(c)local q=bk[c]&0x7F;return q<40 and 1 or q<70 and 2 or 3 end
local function aI(c)return aU[c]&0xF end
local function aw(c)local v=(aU[c]>>4)&0xFF;return v>0 and v or nil end
local function cl(c)return(aU[c]>>12)&0x7 end
local function I(c)local p=(aU[c]>>15)&0x3F;if p>0 then return p-1 end end
local function gv(c,q,ac,i,u,fW)bk[c]=(q&0x7F)|((ac&0x7F)<<7)|((i&0x7)<<14)|((u&0x3)<<17)|((fW&0x1FF)<<19)
end
local function gu(c,j)aU[c]=(aU[c]&~0xF)|(j&0xF)end
local function fn(c,v,f1)aU[c]=(aU[c]&~(0xFF<<4)&~(0x7<<12))|((v&0xFF)<<4)|(((f1 or 0)&0x7)<<12)end
local function el(c,p)local gN=p==nil and 0 or(p+1)aU[c]=(aU[c]&~(0x3F<<15))|((gN&0x3F)<<15)
end
s.H,s.O,s.B,s.Z,s.A,s.T=dj,cY,aH,bA,bi,aO
s.C,s.S,s.N,s.W=aI,aw,cl,I
function s.P(c)return af and af[c]or 0 end
function s.setP(c,t)if af then af[c]=t end end
d.S=aw
function s.mineral(e)return cW(fF,fE,e)end
function s.goods(m)return cW(fD,fC,m)end
function s.profiles()return d.ru and fJ or fI end
function s.cover(c)return cW(fB,fA,aH(c))end
function s.terrain(c)return cW(fS,fR,aO(c))end
function s.climate(c)return cW(fz,fy,(bA(c)==3 and cY(c)>=55)and 4 or bA(c))end
function s.title(j)return j and(d.ru and j.ru or j.en)or''end
function s.city(c)local v=aw(c);return v and F[v]or nil end
function s.country(c)return ai[aI(c)]end
function s.product(h,e)return s.goods(h.items[e])end
function s.resize(l)
d.sizeId=l
d.cols,d.rows=ey[l][1],ey[l][2]d.totalHex=d.cols*d.rows
end
local function bz(c)return(c-1)%d.cols,C((c-1)/d.cols)end
local function at(c,r)local aJ=d.cols
local b=(c-1)//aJ
local a=c-1-b*aJ
if r==1 then if a+1<aJ then return c+1 end;return end
if r==4 then if a>0 then return c-1 end;return end
if r==3 or r==5 then a=a+b%2-1 else a=a+b%2 end
if a<0 or a>=aJ then return end
if r<4 then b=b+1;if b>=d.rows then return end else b=b-1;if b<0 then return end end
return b*aJ+a+1
end
local function an(c,m)if c<m then return c*(d.totalHex+1)+m end
return m*(d.totalHex+1)+c
end
s.xy,s.near,s.ekey=bz,at,an
function s.road(c,m)return bc and bc[an(c,m)]end
function s.railed(c,m)return bU and bU[an(c,m)]end
function s.stream(c,m)return bs and bs[an(c,m)]end
function s.oreAt(c)return aR and aR[c]end
function s.farmAt(c)return bO and bO[c]end
function d.heat(c)local u=(bA(c)==3 and cY(c)>=55)and 4 or bA(c)local fU=I(c)~=nil and 0 or aO(c)==3 and 7 or aO(c)==2 and 2 or 0
return d.temps[u][d.current()]-fU
end
function s.temp(c)local l=d.heat(c);return(l>0 and'+'or'')..l..' °C'end
local function d6(c)return d.heat(c)<=0 end
local function eb(c)local p=I(c)return p~=nil and p~=0 and d.temps[bZ[p].warm][d.current()]<=-3
end
s.frozen,s.ice=d6,eb
function s.shortPlace(c)if not aU or not aU[c]then return'#'..tostring(c)end
local p=I(c)if p==0 then return s.title(ai[0])end
if p then return dO(false,'Lake ')..p end
local v=aw(c)if v then return s.title(F[v])end
return'#'..c
end
function s.name(c)local p=I(c)if p==0 then return s.title(ai[0])end
if p then return dO(false,'Lake ')..p end
local v=aw(c)if v then
local h=F[v]return s.title(h)..(#h.cells>1 and(' '..cl(c)..'/'..#h.cells)or'')end
return s.cover(c)..' / '..s.terrain(c)end
function s.roadname(B)local k=aS[B]if not k then return''end
local e=k[3]local gn=e==1 and'S'or e==2 and'P'or(e==3 and d.year<1935 and'R'or'M')
return gn..'-'..B
end
function d.decay(eY,gy)local eA=S(0,d.year-gy)if eA>=20 then return 0 end
return S(1,eY-C((eY-1)*eA/19))end
function d.roadGrade(B)local f=aS[B]if not f then return 10 end
if f.since then return d.decay(f.start or 6,f.since)end
if not f.annual or f.annual==0 then return f.start or 8 end
local f_=f.paid/f.annual
return a0(A((f.start or 8)+(d.year-d.base)*(f_-0.84)),1,10)end
function d.quality(B)local f=aS[B]if not f then return 1 end
if not f.state then
local eK=S(s.country(f[1]).damage or 0,s.country(f[2]).damage or 0)
local z,t=s.city(f[1]),s.city(f[2])if(z and z.ghost)or(t and t.ghost)then
local gL=z and(z.empty or(z.ghost and z.year))or d.base
local gM=t and(t.empty or(t.ghost and t.year))or d.base
f.since=aV(gL,gM);f.state=5
elseif eK>35 and aA(B,209,100)<=eK+20 then f.state=4
else f.state=aA(B,207,3)end
f.start=({8,4,2,0,4})[f.state]+aA(B,932,({2,4,3,2,6})[f.state])end
if f.since then return d.roadGrade(B)==0 and 6 or 5 end
if not f.annual or d.year==d.base then return f.state end
local eT=d.roadGrade(B)return eT>=9 and 1 or eT<3 and 4 or f.state==2 and 2 or 3
end
function s.crossing(c,m)local ba,dh=I(c),I(m)if ba==0 or dh==0 then return 2 end
if ba or dh then return eb(ba and c or m)and 3 or 2 end
if s.stream(c,m)then
local bG=s.road(c,m)if bG and d.quality(bG)~=6 then return 4 end
if d6(c)and d6(m)then return 3 end
return 2
end
return 1
end
function d.tech(m)return d.unlock[m]or 0 end
function d.motor()return d.year>=1890 end
function d.costRoad(av)return(d.motor()and d.drive or d.cart)[av]end
function d.cost(f,m,dR)local B=s.road(f,m)if B then
local av=d.quality(B)
if d.car then
local dS=d.costRoad(av)if not dS then return nil end
if aS[B][3]>=4 and av<=2 then return S(1,dS-1)end
return dS
end
if av~=6 then return d.walk[av]end
end
if d.car then return nil end
local j=s.crossing(f,m)if j==2 then return dR and 10 or nil end
if j==3 then return 12 end
return(aO(m)==3 and 28 or aO(m)==2 and 15 or 8)+(aH(m)==1 and 7 or 0)end
function s.distances(eo,dR)br={}if not bk or not eo then return br end
br[eo]=0
local o={{eo}}local l,p=1,0
while l>0 do
d.pause(1)local i=o[1+p%36]
if not i or#i==0 then
p=p+1
else
local f=i[#i];i[#i]=nil;l=l-1
local e8=br[f]local dX=(e8>>8)&0x7FF
if dX==p then
local gt=e8&0xFF
for r=1,6 do
local m=at(f,r)if m then
local dE=br[m]local dp=dE and((dE>>8)&0x7FF)or 2047
if dp>p then
local aj=d.cost(f,m,dR)if aj then
local c5=aV(2046,p+aj)local e6=aV(254,gt+1)if not dE or c5<dp or(c5==dp and e6<(dE&0xFF))then
if c5~=dp then
local fq=1+c5%36
local cx=o[fq]or{};o[fq]=cx;cx[#cx+1]=m;l=l+1
end
br[m]=e6|(c5<<8)|(f<<19)end
end
end
end
end
end
end
end
return br
end
function s.routeSteps(c)local g=br[c];return g and(g&0xFF)or nil end
function s.routeCost(c)local g=br[c];return g and((g>>8)&0x7FF)or nil end
function s.routeParent(c)local g=br[c];if not g then return nil end;local bT=(g>>19)&0xFFF;return bT>0 and bT or nil end
function s.updateRoutes()s.distances(d.hero,d.boat);d.layerKey=nil end
function s.pickMode(y)d.car=(y==2);d.boat=(y==3);d.sheet=1 end
function s.ensureSafeShore()if not aU or I(d.hero)==nil then return end
local o,bq,q={d.hero},{[d.hero]=true},1
while q<=#o do
local f=o[q];q=q+1
if I(f)==nil then d.hero=f;d.sel=f;d.center=f;return end
for r=1,6 do
local m=at(f,r)if m and not bq[m]then bq[m]=true;o[#o+1]=m end
end
end
end
local function fr()local aL=d.totalHex
local f={}for c=1,aL do if c%32==0 then d.pause(4)end;f[c]=au(100)end
for K=1,3 do
local i={}for c=1,aL do
if c%32==0 then d.pause(9)end
local v,e=2*f[c],2
for r=1,6 do local m=at(c,r);if m then v=v+f[m];e=e+1 end end
i[c]=a0(A((v/e-50)*1.45+50),0,100)end
f=i
end
return f
end
function s.gen(dI,gA)d.stage(1)local aL,aJ,aa,ca=d.totalHex,d.cols,d.rows,d.nations
bk,aU,af,bs,bc,bU,aR,d2,dq,bO={},{},{},{},{},{},{},{},{},{}F,ai,bZ,aS,c_,br={},{},{},{},{},{}d.S=aw
d.rng=S(1,d.seed%2147483647)d.stage(2)local c0,c6=fr(),fr()for c=1,aL do
if c%32==0 then d.pause(4)end
local K,b=bz(c)local eU=b*100/(aa-1)-c0[c]/5+au(11)-6-(d.profile==2 and 35 or 0)local u=d.profile==4 and 3 or d.profile==3 and 2 or eU<25 and 1 or eU<65 and 2 or 3
local h=c0[c]<40 and 1 or c0[c]<70 and 2 or 3
local i=c6[c]>=57 and 1 or(c6[c]<32 and u==3)and 4 or h==3 and 5 or(c6[c]>29 and au(3)>1)and 2 or 3
gv(c,c0[c],c6[c],i,u,49+au(201))aU[c]=1
af[c]=0
end
c0,c6=nil,nil
if d.ocean then
local d1=C(aa*0.16)for a=0,aJ-1 do
d1=a0(d1+au(3)-2,C(aa*0.10),C(aa*0.23))for b=aa-d1,aa-1 do el(b*aJ+a+1,0)end
end
end
for K=1,3+au(5)+3*(d.sizeId-1)do
d.pause(8)local f,U=nil,-1000
for K=1,45 do
local c=au(aL);local aM=cY(c)-dj(c)+au(30)if I(c)==nil and aM>U then
local a8=true
for r=1,6 do local m=at(c,r);if not m or I(m)~=nil then a8=false end end
if a8 then f=c;U=aM end
end
end
if f then
local L={warm=1,cells={f}};bZ[#bZ+1]=L;el(f,#bZ)
for K=2,au(5)do
local m=at(f,au(6))if m and I(m)==nil then el(m,#bZ);L.cells[#L.cells+1]=m end
end
for K,bL in ipairs(L.cells)do
for r=1,6 do local m=at(bL,r);L.warm=S(L.warm,bA(bL),m and bA(m)or 0)end
end
end
end
local fl=4+au(5)+2*(d.sizeId-1)for l=1,fl do
local a=C((l-0.5)*aJ/fl)+au(2)-2
for b=au(6)-1,aa-1 do
local c=b*aJ+a+1
if c>=aL or I(c)~=nil or I(c+1)~=nil then break end
bs[an(c,c+1)]=l
if b<aa-1 then
local m=at(c,2);local cp=au(2)==1
if a<=1 then cp=false elseif a>=aJ-3 then cp=true end
if not m or I(m)~=nil then break end
bs[an(cp and c or(c+1),m)]=l
a=a+b%2-(cp and 1 or 0)end
end
end
d.stage(3)for c=1,aL do
if I(c)==nil and aA(c,72,100)<=({10,27,55})[aO(c)]then
local t=aA(c,91,100)aR[c]=t<=23 and 1 or t<=39 and 2 or t<=62 and 3 or t<=70 and 4 or t<=75 and 5 or t<=82 and 6 or t<=87 and 7 or 8
end
end
for l=1,ca do ai[l]={pop=0,area=0,forest=0,size=0,adj={},ids={}}end
local function ga()local U,bE,o,co,ec={},{},{},{},0
local cP=0
for c=1,aL do if I(c)==nil then cP=cP+1 end end
local fo={}local function fe(c,l,j)if not U[c]or j<U[c]then
ec=S(ec,j);U[c]=j;bE[c]=l
local i=o[j]or{};o[j]=i;i[#i+1]=c
end
end
for l=1,ca do
local dD,aM
for K=1,36 do
local t=au(aL);local a,b=bz(t)if I(t)==nil and a>1 and a<aJ-2 and b>1 and b<aa-2 then
local dy=aL
for K,z in ipairs(fo)do local ax,ay=bz(z);dy=aV(dy,(a-ax)^2+(b-ay)^2)end
local y=dy*(60+au(55))if dy>0 and(not aM or y>aM)then dD=t;aM=y end
end
end
if not dD then return false end
fo[l]=dD;fe(dD,l,1)end
local ch=0
while cP>0 and ch<=ec and ch<aL*40 do
ch=ch+1;local i=o[ch]if i then
for K,c in ipairs(i)do
if not co[c]and U[c]==ch then
co[c]=true;cP=cP-1;if cP%32==0 then d.pause(10)end
for r=1,6 do
local m=at(c,r)if m and not co[m]and I(m)==nil then
local gr=C(dQ(dj(c)-dj(m))/9)+(aO(m)==3 and 6 or 0)fe(m,bE[c],ch+2+gr+au(12)+(bs[an(c,m)]and 22 or 0))end
end
end
end
o[ch]=nil
end
end
local bM={0,0,0,0,0,0}for c=1,aL do if bE[c]then bM[bE[c]]=bM[bE[c]]+1 end end
for l=1,ca do if bM[l]<29 then return false end end
for K,L in ipairs(bZ)do
local aM={0,0,0,0,0,0}for K,c in ipairs(L.cells)do
for r=1,6 do local m=at(c,r);if m and I(m)==nil and bE[m]then aM[bE[m]]=aM[bE[m]]+1 end end
end
local cT=1;for e=2,ca do if aM[e]>aM[cT]then cT=e end end
for K,c in ipairs(L.cells)do bE[c]=cT end
end
for c=1,aL do gu(c,I(c)==0 and 0 or(bE[c]or 1))end
return true
end
local er=0
while not ga()do er=er+1;if er>100 then break end end
ai[0]={ru='Южный океан',en='South Ocean'}
local function gd(l)local j=ai[l]local e=(d.seed%6+(l-1)*5)%6+1;j.culture=e
local f=aA(l,302,5);local ao,cH=fL[f],fK[f]j.ru=({ao..'хейм',ao..'ская Лига','Аш-'..ao..'ан',ao..'орра',ao..'овье','Тай'..ao..'у'})[e]j.en=({cH..'heim',cH..' League','Ash-'..cH..'an',cH..'orra',cH..'ovia','Tai'..cH..'u'})[e]
j.grain,j.mines,j.land,j.bauxite,j.fuel,j.iron=0,0,0,nil,nil,nil
j.flag=1+(l+aA(1,319,6)-2)%6;j.symbol=aA(l,320,3)for c=1,aL do
if aI(c)==l and I(c)==nil then
j.land=j.land+1
if aH(c)==2 then j.grain=j.grain+1 end
if aR[c]then
j.mines=j.mines+1
if aR[c]==8 then j.bauxite=c elseif aR[c]==1 then j.iron=c elseif aR[c]==3 then j.fuel=c end
end
end
end
end
for l=1,ca do gd(l)end
d.stage(4)local function ei(f,i,b7)local B=#aS+1
local ez=b7
if b7>=3 then
ez=d.base>=1935 and 4 or d.base>=1925 and 3 or 2
end
aS[B]={f,i,ez,targetKind=b7}return B
end
local function ek(f,i,B)
local e=an(f,i);local aP=bc[e]if not aP or aS[aP][3]<aS[B][3]then bc[e]=B end
end
local cE,cN,dg={},{},{}local function dv(f,i,B)if f==i then return end
B=B or ei(f,i,(s.city(f).class>1 and s.city(i).class>1)and 3 or 2)local dX=aI(f)
local dW={{f}}cE[f]=0;dg[1]=f;local df=1
local c8,p=1,0
while c8>0 do
local cC=dW[1+p%18]if not cC or#cC==0 then
p=p+1
else
local c=cC[#cC];cC[#cC]=nil;c8=c8-1
if c==i then break end
if cE[c]==p then
if df%32==0 then d.pause(8)end
for r=1,6 do
local m=at(c,r)local aP=m and cE[m]if m and not(aP and aP<=p+1)and I(m)==nil and aI(m)==dX then
local az=an(c,m)local ah=bc[az]and 1 or((aO(m)==3 and 5 or aO(m))+(aH(m)==1 and 1 or 0)+(bs[az]and 8 or 0))local ef=p+ah
if not aP or ef<aP then
if not aP then df=df+1;dg[df]=m end
cE[m]=ef;cN[m]=c
local fp=1+ef%18
local cx=dW[fp]or{};dW[fp]=cx;cx[#cx+1]=m;c8=c8+1
end
end
end
end
end
end
local D=i
while cN[D]do ek(D,cN[D],B);D=cN[D]end
for e=1,df do local j=dg[e];cE[j]=nil;cN[j]=nil;dg[e]=nil end
end
local dP={50,10000,50000,250000,1000000,5000000,12000001}for l=1,ca do
local j=ai[l];local eq=d.density
for h=1,eq+C(eq*0.7)+1 do
d.pause(5)local u=au(100)local be=h>eq and 1 or u<=38 and 2 or u<=70 and 3 or u<=92 and 4 or u<=98 and 5 or 6
if h==2 then be=2 end
local gC=be==6 and(4+au(2))or S(1,be-2+au(2)-1)local b3
for K=1,800 do
local t=au(aL)if aI(t)==l and not aw(t)and I(t)==nil and not aR[t]then
local a8=true
for r=1,6 do local m=at(t,r);if m and aw(m)and be>1 then a8=false end end
if a8 then b3=t;break end
end
end
if b3 and#F<250 then
local B=#F+1
local t=(d.seed+B*73)%256;local g=t%16+1
local eH=j.culture;local fu=C((h-1)/16)+1
local ab={id=B,originId=B,ru=fH[g]..fO[eH]..fQ[fu],en=fG[g]..fN[eH]..fP[fu],cells={b3},country=l,
}F[B]=ab;j.ids[#j.ids+1]=B;fn(b3,B,1)for y=2,gC do
local ct,d5
for K,f in ipairs(ab.cells)do
for r=1,6 do
local i=at(f,r)if i and aI(i)==l and I(i)==nil and not aw(i)and not aR[i]then
local a8=true
for _=1,6 do local z=at(i,_)and aw(at(i,_));if z and z~=B then a8=false end end
if a8 then ct=i;d5=f;break end
end
end
if ct then break end
end
if ct then ab.cells[y]=ct;fn(ct,B,y);ek(d5,ct,ei(d5,ct,1))else break end
end
be=aV(be,#ab.cells+2);if be==6 and#ab.cells<5 then be=5 end
ab.class=be
ab.pop=dP[be]+au(dP[be+1]-dP[be])-1
j.pop=j.pop+ab.pop
for y,f in ipairs(ab.cells)do
af[f]=C(ab.pop/#ab.cells)+(y<=ab.pop%#ab.cells and 1 or 0)end
if not j.cap or(be>1 and ab.pop>F[j.cap].pop)then j.cap=B end
end
end
end
d.stage(5)
s.centuries()local dn={}for c=1,aL do
if c%32==0 then d.pause(4)end
if I(c)==nil then
local f=ai[aI(c)];f.size=f.size+1;f.area=f.area+bi(c)if aH(c)==1 then f.forest=f.forest+bi(c)end
for r=1,3 do
local m=at(c,r)if m and I(m)==nil and aI(c)~=aI(m)then
local e=an(aI(c),aI(m))
local eI=aO(c)+aO(m)+(bs[an(c,m)]and 8 or 0)if not dn[e]or dn[e][3]>eI then dn[e]={c,m,eI}end
f.adj[aI(m)]=true;ai[aI(m)].adj[aI(c)]=true
end
end
end
end
for K,j in ipairs(ai)do
for y=2,#j.ids do
local f=F[j.ids[y]].cells[1];local ax,ay=bz(f);local U,aM
for m=1,y-1 do
local i=F[j.ids[m]].cells[1];local al,ag=bz(i)local aj=(ax-al)^2+(ay-ag)^2
if not aM or aj<aM then U=i;aM=aj end
end
dv(f,U)if j.high>116 and y%3==0 then dv(f,F[j.cap].cells[1])end
end
end
for l=1,ca do
for y=l+1,ca do
local bD=dn[an(l,y)]
if bD then
local B=ei(F[ai[l].cap].cells[1],F[ai[y].cap].cells[1],3)ek(bD[1],bD[2],B)dv(bD[1],F[s.country(bD[1]).cap].cells[1],B)dv(bD[2],F[s.country(bD[2]).cap].cells[1],B)
end
end
end
cE,cN,dg=nil,nil,nil
d.stage(6)s.buildIndustryAndRail()s.buildNets()if d.restoredDelta then s.restoreDelta(d.restoredDelta)end
if d.restored11 then
for B,k in ipairs(d.restored11)do
local h=F[B]if h then h.basePop=h.pop;h.live,h.children,h.seniors=k[1],k[2],k[3]end
end
end
for K,h in ipairs(F)do
if h.futureAir and d.year>=s.airYear()then h.air=true;h.futureAir=nil end
if h.live then
for y,b3 in ipairs(h.cells)do af[b3]=C(h.live/#h.cells)+(y<=h.live%#h.cells and 1 or 0)end
end
end
if aT.mods.civic and aT.mods.civic.economy then aT.mods.civic.economy()end
d.hero=F[au(#F)].cells[1]if s.city(d.hero).ghost then d.hero=F[ai[1].cap].cells[1]end
if dI and dI>=1 and dI<=aL then d.hero=dI end
d.sel,d.center=d.hero,d.hero
if not gA and d.Store then
local gR=d.Store.registerWorld('#'..d.seed)d.Store.offloadWorldHistory(gR,F)end
d.stage(9)s.updateRoutes()end
function s.airYear()return(d.gv or 1)>=2 and 1925 or 1910 end
function s.cityHex(B)local h=F[B];return h and h.cells[1]end
function s.buildNets()local aL=d.totalHex
for dC=1,2 do
local bq,dx={},0
for K,h in ipairs(F)do
local by=h.cells[1]if dC==2 then by=h.stop or by end
if not bq[by]then
dx=dx+1
local o,e={by},1
bq[by]=dx
while e<=#o do
local c=o[e];e=e+1
if e%16==0 then d.pause(4)end
for r=1,6 do
local m=at(c,r)if m and not bq[m]and((dC==1 and bc[an(c,m)])or(dC==2 and bU[an(c,m)]))then
bq[m]=dx;o[#o+1]=m
end
end
end
end
if dC==1 then h.roadNet=bq[by]else h.railNet=h.station and bq[by]or nil end
end
end
local bM,U={},1
for K,h in ipairs(F)do bM[h.roadNet]=(bM[h.roadNet]or 0)+1 end
for l,j in pairs(bM)do if j>(bM[U]or 0)or(j==bM[U]and l<U)then U=l end end
s.mainNet=U
end
function s.restoreDelta(go)local gm,c9=go:match('^([^|]*)|?(.*)$')
local B=0
for ep in gm:gmatch('[^;]+')do
B=B+1
local h,fc=F[B],tonumber(ep:match('^(%d+)'))if h and fc then h.basePop=h.basePop or h.pop;h.live=fc end
end
for ep in(c9 or''):gmatch('[^;]+')do
local bG,b7,gk,eE,gU=ep:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
local k=aS[tonumber(bG or 0)]if k then
k[3],k.overload=tonumber(b7),tonumber(gk)if eE~='0'then k.building,k.yearsLeft=tonumber(eE),tonumber(gU)end
k.changed=true
end
end
end
function s.centuries()c_={}local cz=(d.seed%800000+d.totalHex*7+d.profile*907+d.nations*137+d.density*83)+1
local function bN(l)cz=(cz%127773)*16807-C(cz/127773)*2836
if cz<=0 then cz=cz+2147483647 end
return 1+C(cz/2147483647*l)end
for K,j in ipairs(ai)do
j.damage=bN(13);j.bonus=0;j.boom=d.base-66;j.flu=nil
j.tech=C(110*j.mines/S(1,j.land))+bN(27)+(j.iron and 13 or 0)+(j.bauxite and 12 or 0)
j.high=a0(45+j.tech+C(85*j.grain/S(1,j.land)),65,175)end
for K,h in ipairs(F)do
h.founded=1220+bN(508);h.initial=h.pop;h.prewar=h.pop;h.preflu=h.pop
h.maxpop=h.pop;h.log={}end
local function aF(h,b,ge)h.log[#h.log+1]={b,h.pop,ge};h.maxpop=S(h.maxpop,h.pop)end
local eQ=1775
for b=1775,d.base do
if(d.gv or 1)>=2 then
for K,j in ipairs(ai)do j.damage=j.damage*0.985 end
end
if b>=eQ and bN(100)<=d.chance then
local e=bN(100)local ck=e<=25 and'war'or e<=43 and'jobs'or e<=58 and'mine'or e<=69 and'flu'or e<=80 and'boom'or e<=90 and'trade'or'slump'
local ed=0
for K,j in ipairs(ai)do
if ck=='flu'then j.flu=b;j.damage=j.damage+bN(11)elseif ck=='boom'then j.boom=a0(b,d.base-86,d.base-7);j.bonus=j.bonus+9
elseif ck=='trade'then j.bonus=j.bonus+C(38*j.grain/S(1,j.land))+3
else j.damage=j.damage+C(55*j.mines/S(1,j.land))+4 end
end
for K,z in ipairs(F)do
if not z.ghost then
local aP=z.pop
if ck=='flu'then z.preflu=aP;z.pop=S(1,C(aP*(100-bN(15))/100));ed=ed+aP-z.pop
elseif ck=='boom'then z.pop=C(aP*(103+bN(12))/100)elseif ck=='slump'then z.pop=S(1,C(aP*(100-bN(8))/100))end
if aP~=z.pop then aF(z,b,ck)end
end
end
c_[#c_+1]={year=b,k=ck,lost=ed}eQ=b+21
end
end
for K,j in ipairs(ai)do
j.ids={};j.pop=0;j.cap=nil
j.damage=C(aV(105,j.damage));j.high=aV(180,j.high+j.bonus)j.inc=a0(j.high-j.damage,22,170)
j.ind=aV(100,C(j.tech*j.inc/92))j.developed=(j.inc>=98 and j.ind>=60)end
for B,h in ipairs(F)do
local j=ai[h.country];j.ids[#j.ids+1]=B
if not h.ghost and(not j.cap or F[j.cap].pop<h.pop)then j.cap=B end
j.pop=j.pop+h.pop
for y,b3 in ipairs(h.cells)do af[b3]=C(h.pop/#h.cells)+(y<=h.pop%#h.cells and 1 or 0)end
end
for K,j in ipairs(ai)do
if j.developed and j.cap then
local dY=F[j.cap]if d.base>=s.airYear()then dY.air=true else dY.futureAir=true end
if j.iron then dY.factory=j.culture%2==0 and 2 or 1 end
end
end
end
function s.buildIndustryAndRail()
local aL=d.totalHex
local fs={}for K,h in ipairs(F)do
d.pause(1)local q=h.cells[1];local a,b=bz(q)h.now=({0,1,2,4,7,10})[h.class]+aA(q,81,h.class==1 and 1 or 3)-1
h.before=S(0,h.now-1);h.peak=h.pop;h.year=(d.base-46)+aA(q,85,33)h.items,h.inputs,h.from={},{},{}
if h.now>0 then
local U,aM
for ag=S(0,b-6),aV(d.rows-1,b+6)do
for al=S(0,a-6),aV(d.cols-1,a+6)do
local bL=ag*d.cols+al+1
if aR[bL]and aI(bL)==h.country and not fs[bL]then
local eP=(al-a)^2+(ag-b)^2
if not aM or eP<aM then U=bL;aM=eP end
end
end
end
if U then fs[U]=true;h.mine=U;h.main=aR[U]==8 and 31 or aR[U]end
end
end
local db={}for c=1,aL do
if c%32==0 then d.pause(4)end
if aR[c]and aA(c,144,100)<=38 then dq[c]=(aR[c]+aA(c,145,7)-1)%8+1 end
if I(c)==nil and bA(c)>1 and(aH(c)==2 or(aw(c)and s.city(c).class==1))and aA(c,151,100)<=28 then
bO[c]=(bA(c)==3 and cY(c)>=48)and 30 or 29
db[#db+1]=c
end
end
for K,h in ipairs(F)do
d.pause(1)local function cm(m,gl,gz)if d.tech(m)>d.base or#h.items>=h.now then return end
for K,bl in ipairs(h.items)do if bl==m then return end end
local e=#h.items+1;h.items[e]=m;h.inputs[e]=gl;h.from[e]=gz;return e
end
if h.mine then cm(h.main,nil,h.mine)end
if#db>0 and h.now>=2 and aA(h.cells[1],131,3)==1 then
local cg=db[aA(h.cells[1],132,#db)]local g=cm(bO[cg]==29 and 8 or 11,nil,cg)if g and bO[cg]==29 then local o=cm(28,g);if o then cm(9,o);cm(10,o)end end
end
for m=14,27 do cm(m)end
for m=1,10 do cm(m)end
h.now=#h.items
end
bU={}for l=1,d.nations do
local j=ai[l];local bt=F[j.cap]and F[j.cap].cells[1]if bt then
local o,ce,e={bt},{[bt]=0},1
while e<=#o do
if e%16==0 then d.pause(4)end
local c=o[e];e=e+1
for r=1,6 do
local m=at(c,r)if m and not ce[m]and bc[an(c,m)]then o[#o+1]=m;ce[m]=c end
end
end
for B,h in ipairs(F)do
d.pause(1)if(h.country==l and h.class>1 and B~=j.cap)or(h.country>l and j.adj[h.country]and ai[h.country].cap==B)then
local D=h.cells[1]
if ce[D]then
while D~=bt do
local bT=ce[D];bU[an(D,bT)]=true
if aw(D)then s.city(D).station=true;s.city(D).stop=D end
if aw(bT)then s.city(bT).station=true;s.city(bT).stop=bT end
D=bT
end
end
end
end
end
end
for l=1,d.nations do
local j=ai[l];j.plants=0
for K,B in ipairs(j.ids)do j.plants=j.plants+F[B].now end
j.focus=j.mines>j.grain and 2 or 1
end
end
function s.upgradeRoadsYearly()for B,k in ipairs(aS)do
local j=s.country(k[1])local z,t=s.city(k[1]),s.city(k[2])
local gP=(k.overload or 0)+(k.yearsLeft or 0)*10+k[3]*100
if z and t and not z.ghost and not t.ghost and(j.reserve or 0)>50000 then
if k.building then
k.yearsLeft=(k.yearsLeft or 1)-1
if k.yearsLeft<=0 then k[3]=k.building;k.building=nil;d.layerKey=nil end
elseif k[3]==2 and d.year>=1925 and(z.pop+t.pop)>45000 then
k.overload=(k.overload or 0)+1
if k.overload>=2 then k.building=3;k.yearsLeft=1;k.overload=0 end
elseif k[3]==3 and d.year>=1935 and j.developed and z.class>=3 and t.class>=3 then
k.overload=(k.overload or 0)+1
if k.overload>=2 then k.building=4;k.yearsLeft=3;k.overload=0 end
end
end
if(k.overload or 0)+(k.yearsLeft or 0)*10+k[3]*100~=gP then k.changed=true end
end
end
local fM={{2047,1022,508,248,112,112,248,508,1022},{1022,1795,1277,1493,1493,1501,1217,1279,768,510},{112,504,1020,1018,2041,2047,2047,1022,508},{16,56,124,254,511,254,124,56,16},
{248,508,1022,2047,1365,762,372,168,32},{508,1022,771,891,891,891,771,1022,508},{112,248,508,1022,2047,1795,1915,1795,2047},{28,62,127,957,2046,1787,2047,991,462},{112,248,886,1795,1025,1795,1022,376,112,32},{32,112,248,508,1022,2047,1987,1022,508,248},
{112,248,508,1022,2047,508,1022,2047,112,112},{32,178,250,32,438,254,32,438,254,32,32},{0,124,766,2047,2039,2047,766,124,0},{0,12,62,126,252,504,1008,2046,2047},{16,48,120,120,252,510,1023,1023,510,252},{32,112,112,248,2047,2047,112,112,508,216},
{1022,2047,1795,1795,2047,1911,2047,1022,396,774},}local function gp(c)if aR and aR[c]then return aR[c]end
local ba=I(c)if ba and ba~=0 and aA(c,47,100)<=2 then return 15 end
if bO and bO[c]then return bO[c]-20 end
if ba~=nil then return 13 end
if not aw(c)then
local dU=aH(c)if dU==1 then return 11
elseif dU==2 and aA(c,11,6)<=4 then return 12
elseif dU==4 then return 14 end
end
return nil
end
function s.drawMiniIcon(c,am,O)if not bk or not bk[c]then return end
local h=s.city(c)d.pic(I(c)~=nil and'sea'or h and(h.class==1 and'hut'or'place')or aO(c)==3 and'peak'or'pine',am,O)
end
local cX={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}local dw
function s.drawMan(a,b,bn,v)v=v or 1
if not dw then
local aa={}for e=1,#cX do aa[e]={};for m=1,#cX[e],2 do aa[e][m]=cX[e][m];aa[e][m+1]=cX[e][m+1]-cX[e][m]+1 end end
dw=d.mergeRuns(aa)end
for e=1,#dw do local k=dw[e];bn(a+k[1]*v,b+k[2]*v,k[3]*v,k[4]*v)end
end
local function f2(a,b,gj)if d.follow then return end
local Q=gj and(b-22)or b
d.cut(a-13,Q-21,27,30)d.ink(a-11,Q-19,23,23)
for e=0,8 do
local p=S(1,11-C(e*1.3))d.cut(a-p-2,Q+4+e,2*p+5,1)d.ink(a-p,Q+4+e,2*p+1,1)end
s.drawMan(a,Q-15,d.cut)end
local dk,cB=735,56
local ft=false
local Z=0
local function P(n)if#n<4 then return end
Z=Z+1
if d.g.polyline then d.g:polyline(n)
else for e=1,#n-3,2 do d.g:line(n[e],n[e+1],n[e+2],n[e+3])end end
end
local function bQ(a,b,p,q)Z=Z+1;d.ink(a,b,p,q)end
local function fZ(M,E,V,W)if M>=0 and V>=0 and M<=479 and V<=479 and E>=0 and W>=0 and E<=575 and W<=575 then
return C(M+0.5),C(E+0.5),C(V+0.5),C(W+0.5)
end
local dd,de,aC,aK=0,1,V-M,W-E
for v=1,4 do
local g=v==1 and-aC or v==2 and aC or v==3 and-aK or aK
local o=v==1 and M or v==2 and 479-M or v==3 and E or 575-E
if g==0 then if o<0 then return nil end
else
local k=o/g
if g<0 then if k>de then return nil elseif k>dd then dd=k end
else if k<dd then return nil elseif k<de then de=k end end
end
end
return A(M+dd*aC),A(E+dd*aK),A(M+de*aC),A(E+de*aK)end
local function bg()return{id={},x={},y={},nb={},n=0}end
local function fv(ak,a,b)local az=a*1024+b
local t=ak.id[az]if not t then t=ak.n+1;ak.n=t;ak.id[az]=t;ak.x[t],ak.y[t],ak.nb[t]=a,b,{}end
return t
end
local function ae(ak,M,E,V,W)M,E,V,W=fZ(M,E,V,W)if not M or(M==V and E==W)then return end
local f,i=fv(ak,M,E),fv(ak,V,W)local bS=ak.nb[f]for e=1,#bS do if bS[e]==i then return end end
local bw=ak.nb[i]bS[#bS+1]=i;bw[#bw+1]=f
end
local function c7(ak,n)for e=1,#n-3,2 do ae(ak,n[e],n[e+1],n[e+2],n[e+3])end end
local function bf(ak)local G,c4={},ak.nb
local function bn(t)if#G>=cB*2 then
local a,b=G[#G-1],G[#G]P(G);G={a,b}end
G[#G+1]=ak.x[t];G[#G+1]=ak.y[t]
end
local function gD(t)local L=c4[t]local l=#L
local p=L[l]if not p then return end
L[l]=nil
local i=c4[p]local y=#i
for e=1,y do if i[e]==t then i[e]=i[y];i[y]=nil;break end end
return p
end
local function fw(v)local av={v}G={};bn(v)while#av>0 do
local t=av[#av]local p=gD(t)
if p then av[#av+1]=p;bn(p)else
local e=#av-1
while e>0 and#c4[av[e]]==0 do e=e-1 end
if e==0 then break end
if#av-e<=24 then for m=#av-1,e,-1 do bn(av[m])end
else P(G);G={};bn(av[e])end
for m=#av,e+1,-1 do av[m]=nil end
end
end
P(G);G={}d.pause(1)end
for t=1,ak.n do if#c4[t]==1 then fw(t)end end
for t=1,ak.n do while#c4[t]>0 do fw(t)end end
end
local function en(a,b,aa)local n,Y={},false
for e=1,#aa do
local f,i=a+aa[e][1],a+aa[e][2]if Y then f,i=i,f end
Y=not Y
local l=#n
n[l+1],n[l+2],n[l+3],n[l+4]=f,b+e-1,i,b+e-1
if#n>=cB*2 then P(n);n={i,b+e-1}end
end
P(n)end
local function cs()return{id={},x={},y={},nb={},n=0}end
local function fi(k,a,b)a,b=A(a),A(b)local az=(a+2048)*8192+b+2048
local t=k.id[az]if not t then t=k.n+1;k.n=t;k.id[az]=t;k.x[t],k.y[t],k.nb[t]=a,b,{}end
return t
end
local function cv(k,M,E,V,W)local f,i=fi(k,M,E),fi(k,V,W)if f==i then return end
local bS=k.nb[f]for e=1,#bS do if bS[e]==i then return end end
bS[#bS+1]=i;k.nb[i][#k.nb[i]+1]=f
end
local function cw(k,bn,ew,dc)dc=dc or 3
for t=1,k.n do
if t%50==0 then d.pause(2)end
local bw,a,b=k.nb[t],k.x[t],k.y[t]if#bw==2 then
local ax,ay=(a+k.x[bw[1]])/2,(b+k.y[bw[1]])/2
local al,ag=(a+k.x[bw[2]])/2,(b+k.y[bw[2]])/2
local cq,cr=ax,ay
for e=1,dc do
local h=e/dc
local ad=(1-h)*(1-h)*ax+2*h*(1-h)*a+h*h*al
local Q=(1-h)*(1-h)*ay+2*h*(1-h)*b+h*h*ag
if e<dc and ew>0 then
local q=(a*31+b*17+e*53)%7-3
ad,Q=ad+q*ew/3,Q+((q*5)%7-3)*ew/3
end
bn(cq,cr,ad,Q);cq,cr=ad,Q
end
else
for e=1,#bw do bn((a+k.x[bw[e]])/2,(b+k.y[bw[e]])/2,a,b)end
end
end
end
local function eR(n,a,b,q)
local p=A(q*0.42)local l=#n
local function g(f,i)n[l+1],n[l+2]=f,i;l=l+2 end
g(a-p,b-3);g(a-A(p*0.35),b-3-C(q/3));g(a-A(p*0.72),b-3-C(q/3))g(a-A(p*0.2),b-3-C(q*0.66));g(a-A(p*0.45),b-3-C(q*0.66));g(a,b-3-q)local Y=false
for J=2,q,2 do
local gE=J<=q/3 and J/(q/3)*0.45 or J<=q*0.67 and 0.2+(J-q/3)/(q/3)*0.52 or 0.35+(J-q*0.67)/(q/3)*0.65
local f,i=a,a+A(p*gE)if Y then f,i=i,f end
Y=not Y
g(f,b-3-q+J);g(i,b-3-q+J)end
g(a,b-3);g(a,b)end
local function e7(n,a,b,v)
local l=#n
local function g(f,i)n[l+1],n[l+2]=a+A(f*v),b+A(i*v);l=l+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)
end
local function bY(aE)local e=1
if ft and#aE>4 then for m=#aE,1,-1 do if m%3==2 then table.remove(aE,m)end end end
while e<=#aE do
local h,l=aE[e],aE[e+1]local n={}local e9=l and not(h[4]and l[4])and dQ(l[1]-h[1])<=24 and dQ(l[2]-h[2])<=5
for m=e,e9 and e+1 or e do
local z=aE[m]if z[4]then e7(n,z[1],z[2],z[3]/15)else eR(n,z[1],z[2],z[3])end
end
if#n<=cB*2 then P(n);e=e+(e9 and 2 or 1)else
n={}if h[4]then e7(n,h[1],h[2],h[3]/15)else eR(n,h[1],h[2],h[3])end
P(n);e=e+1
end
end
end
local function bR(c,a,b,k,ev,ex,du)local function m(e,l)return aA(c,930+e+k,l)-1 end
local n={a-ev,b+k}for e=3,1,-1 do n[#n+1]=a-A(ev*e/4)+m(e,5)-2;n[#n+1]=b+A(k*e/4)-m(e+4,4)end
n[#n+1]=a;n[#n+1]=b
local function bD(J)return a+(J-b)*ex/k end
for e=1,4 do
local J=b+A(k*e/4)-(e<4 and m(e+8,4)or 0)local cA=A(bD(J))+(e<4 and m(e+12,4)-1 or 0)if du and cA>du(J)then break end
n[#n+1]=cA;n[#n+1]=J
end
P(n)n={}local Y=false
local bx=a
for e=0,k-5,3 do
if e%9==6 then bx=bx-2 elseif e>0 then bx=bx+(e%2==0 and 1 or 2)end
bx=S(a-2,aV(bx,bD(b+e)-1))local aD=e<k*0.35 and k*0.62 or(k-e)*(0.55+m(e,5)/10)local bl,bm=bx,b+e
while bm-b-e<aD and bm<b+k and not(du and bl+ex/k*2>du(bm+2))do bm=bm+2;bl=bl+ex/k*1.7 end
local f,i,j,r=bx,b+e,bl,bm
if Y then f,i,j,r=j,r,f,i end
Y=not Y
local l=#n
n[l+1],n[l+2],n[l+3],n[l+4]=A(f),A(i),A(j),A(r)end
if#n>cB*2 then for e=#n,cB*2+1,-1 do n[e]=nil end end
P(n)if k>26 then
local aG,a4=a-A(ev*0.45),b+A(k*0.55)P({a-3,b+A(k*0.2),a-5,b+A(k*0.38),aG+3,a4-2,aG+2,a4+A(k*0.2),aG-3,b+A(k*0.9),aG+2,a4+A(k*0.2),aG+5,b+A(k*0.86),aG+3,a4-2})
end
end
local function g_(a,b,c1,ah,fV)local n,es={},false
for f=-c1,c1,ah do n[#n+1]=a+f;n[#n+1]=b+(es and-fV or 0);es=not es end
P(n)end
local function T(a,b,n)local G={}for e=1,#n,2 do G[e]=a+n[e];G[e+1]=b+n[e+1]end
P(G)end
local function b4(a,b,p,q)local n={}for e=0,8 do
local h=e/8
n[#n+1]=a-p+A(2*p*h);n[#n+1]=b-A(q*math.sin(3.14*h)*(1.12-0.24*h))end
for e=7,3,-1 do
local h=e/8
local am,O=a-p+2*p*h,b-q*math.sin(3.14*h)*(1.12-0.24*h)local L=q*(0.25+0.09*(e%3)+0.05*e)
local l=#n
n[l+1],n[l+2],n[l+3],n[l+4],n[l+5],n[l+6]=A(am),A(O),A(am+3),A(O+L),A(am),A(O)end
P(n)end
local function eD(a,b,e)local aa=fM[e]if not aa then return end
local ak=bg()local function aQ(k,j)local t=aa[k];return t and j>=0 and(t>>j)&1==1 end
for k=1,#aa do
for j=0,10 do
if aQ(k,j)then
local ad,Q=a+j-5,b+k-6
if aQ(k,j+1)then ae(ak,ad,Q,ad+1,Q)end
if aQ(k+1,j)then ae(ak,ad,Q,ad,Q+1)end
end
end
end
bf(ak)end
local bj={}function bj.house(a,b,p,q,k,cT)Z=Z+1;d.cut(a,b-q,p,q)local n,Y={},false
for e=0,k do
local eZ=A(e*0.8)local f,i=a-2+eZ,a+p+1-eZ
if Y then f,i=i,f end
Y=not Y
local l=#n
n[l+1],n[l+2],n[l+3],n[l+4]=f,b-q-e,i,b-q-e
end
P(n)local dN=b-C(q*0.55)P({a,b-q,a,b,a+p-1,b,a+p-1,b-q})for e=1,cT or 1 do bQ(a+A(p*e/((cT or 1)+1))-1,dN-1,2,3)end
end
function bj.block(a,b,p,q,f7)Z=Z+1;d.cut(a,b-q,p,q)P({a,b,a,b-q,a+p-1,b-q,a+p-1,b,a,b})P({a-1,b-q-1,a+p,b-q-1,a+p,b-q-2,a-1,b-q-2})local n,Y={},false
for cA=a+p-4,a+p-2 do
local f,i=b-q,b
if Y then f,i=i,f end
Y=not Y
n[#n+1]=cA;n[#n+1]=f;n[#n+1]=cA;n[#n+1]=i
end
P(n)for J=b-q+4,b-4,5 do
local a_={}for cA=a+3,a+p-7,4 do
a_[#a_+1]={cA,J}end
if#a_>0 then
local cd={}for e=1,#a_ do
local f,i=a_[e][1],a_[e][2]for K,t in ipairs({f,i,f,i+2,f,i})do cd[#cd+1]=t end
end
if#a_==1 then P(cd)else P({a_[1][1],J,a_[#a_][1]+1,J,a_[#a_][1]+1,J+1,a_[1][1],J+1})end
end
end
if f7 then P({a+C(p/2),b-q,a+C(p/2),b-q-10,a+C(p/2)+8,b-q-8,a+C(p/2),b-q-6})end
end
function bj.church(a,b,p,q)Z=Z+1;d.cut(a,b-q,p,q)
P({a,b,a,b-q,a+p,b-q,a+p,b,a,b})local aa={}for e=0,q-1 do local o=C(e*(p/2+1)/q);aa[#aa+1]={-o,o}end
en(a+C(p/2),b-2*q,aa)P({a+C(p/2),b-2*q,a+C(p/2),b-2*q-6,a+C(p/2),b-2*q-4,a+C(p/2)-2,b-2*q-4,a+C(p/2)+2,b-2*q-4})bQ(a+C(p/2)-1,b-q+3,2,4)
end
function bj.plant(a,b,l,q,gB)local p=l*10
Z=Z+1;d.cut(a,b-q,p,q)local n={a,b,a,b-q}for e=0,l-1 do
local f=a+e*10
for K,t in ipairs({f,b-q-6,f+10,b-q})do n[#n+1]=t end
end
n[#n+1]=a+p;n[#n+1]=b;n[#n+1]=a;n[#n+1]=b
P(n)
for e=0,l-1 do
local f=a+e*10
P({f+1,b-q,f+1,b-q-5,f+3,b-q,f+3,b-q-4,f+5,b-q})end
P({a+3,b-5,a+p-3,b-5,a+p-3,b-3,a+3,b-3})bQ(a+p-7,b-q-17,4,17)if gB then P({a+p-5,b-q-19,a+p-2,b-q-22,a+p+2,b-q-21,a+p+4,b-q-24,a+p+9,b-q-23,a+p+12,b-q-26,a+p+18,b-q-25,a+p+11,b-q-24,a+p+8,b-q-21,a+p+3,b-q-20,a+p,b-q-19,a+p-4,b-q-18})end
end
bj.stroke,bj.solid,bj.ink,bj.at,bj.trees,bj.hill=P,en,bQ,T,bY,b4
s.Art=bj
local fT={v1={39,42,'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.'},
v2={39,42,'E?G?G@E@EAGAGBEBECHC@C@D?DIDIEJEAEAFKFKGLGBGCGCHLHIHIICICNFN<N<H=H=G=H<H<NENEJENCNCIGIGJGIIIIJVJVKWKJKKKKLWLWMXMLMLNYNYO YOZOMONONQ[QNQNVHVKVKWMWMXLXLYMYMZLZL[M[M]K]K^L^G^I^I_J_J`I`IaJaJ^K^K]L]LVNVNQPQPWOWWWSWSXPXPYQYQZPZP[Q[Q]P]P^Q^Q_P_P`O` O`R`RaOaObRbR`Q`QWRWRTRWTWTRTWVWVVVWPWPQRQRRRQVQVRVQXQXTVTXTXVXQZQZS[S[T[SZSZPPP _BhBhCiC^C`C`DjDjEkE`EaEaFlFlGbGbHmHbHbMZMlMhMhNfNfOhOhPfPfQkQ^Q^R]RlRlSmS_S_TnTnU`U`VoVaVaWaVcVcWpWpXbXbYqYbYbaXapaXaXX XXXa]a]`^`^_]_]^^^^]]]]adadZdafaf]fahahZhajaj_jalal]j]l]lZlananZnapapZpababYfYfZfYjYjZjQhQhMZMZG[G[F[GZGZMdMdIdMfMfKfMhM hMhIhMjMjIjMlMlIlMbMbHfHfI TCTDUDUESESFTFTGUGUHVHSH 0D4D4E5E3E4E4F5F5G4G4H5H5I4I4J5J3J3K4K/K1K1L2L2M1M1N2N ^I_I_J^J^K_K ?J@J@K?K?L@L 3P>P>Q?Q2Q4Q4R@R@SAS4S5S5TATAUBU5U6U6V6U8U8VCVCW7W7XDX7X7`.`C`.`.W.`2`2_3_3^2^2]3]3[2[2`9`9Y9`;`;[;`=`=Y=`?`?Y?`A`AYA`C` C`CYC`7`7X;X;Y FPFU IRKRKSISJSJT 0e4e 9e=e BeFe KeOe TeXe ^ebe geke','E:+.0@d./Fg.1Ld..Rk..Xl.._k.0ed,'},
v3={39,42,'k4k5l5j5j6l6l7i7i8k8k9h9h:g:j:i:i;g;g<f<i<h<h=c=c>f>f?a?a@g@gAaAaBgBgCiC`C`DbDbE_E_FaFaG^G^H]HaHaI]I]J[JaJ^J^K[K[L^L]L]M ]M]J`J`KaKaL`L`P`CdCdDkDkEmEdEdFgFgGdGdHgHgIhIdIdJhJhKdKdLhLhMdMdNhNhOdOdPhPhQiQaQdQdEiEiFoFoGpGkGmGmHpHoHoIoFmFmEkEkDiD iDiCgCg@f@f=h=h>h=d=d< X8X9Z9Z:]:W:X:X;_;_<a<Z<]<]=a=`=`>_> 6@6A7A7B5B5C6C6E7E5E5F8F8G9G4G4H4G6G6H7H7I8I5I5J4J8J8K1K5K5L6L6M5M5K2K2J HCQCQDRDGDIDIESESFTFIFJFJGUGUHKHKIVIKIKNDNUNDNDHEHEGEHDHDNMNMJMNONOLONQNQJQNSNSJSNUNUJUNKNKIOIOJ =E=F>F<F<G=G=I>I<I<J?J>J>K=K=L<L?L?M@M9M9N:N:O9O9P=P1P1Q0Q>Q>R?R2R2S@S@T3T3UAU4U4V4U6U6VBVBW5W5XBX5X5`,`B`,`,W,`0`0_1_1^ 1^0^0]1]1[0[0`7`7Y7`9`9[9`;`;Y;`=`=^=`?`?[=[?[?Y?`A`A_B_B^A^A]B]B[A[AZBZBYAYA`5`5X9X9Y9X=X=Y=P:P:M<M<N=N=M:M:L9L GJHJHKGKGLHL QP^P^Q_QPQRQRR`R`SaSRSSSSTaTaUbUSUTUTVTUVUVVcVcWUWUXdXUXU`L`c`L`L^L`W`WYW`Y`Y[Y`[`[Y[`^`^^^````[^[`[`Y``b`b_c_c^b^b]c]c[ c[b[bZcZcYbYb`U`UXYXYYYX^X^Y mTnTnUpUpVqVoVpVpWqWqXrXpXpYrYqYqZpZp[q[o[o]p]k]m]m^n^n_m_m`n`n]m]m[l[ HWJWJXKXIXJXJYKYKZJZJ[K[K]I]I^J^E^G^G_H_H`G`GaHa PYQYQZPZP[Q[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','X4<.W:;.5@a.1Fh.0Lb.,Rn.,Xo.,_k.'},
t1={39,42,'V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@n@nAoAcAdAdBoBoCpCeCeDqDqEfEfFrFqFqGpGqGqIdIeIeJpJpKqKfKfLrLrMsMgMhMhOtOhOhRhOjOjPlPlQjQjRlRkRkSjSjTnTbTbUaUoUoVpVcVcW cWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rc rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOnOnRnOpOpPpOrOrPsPsQrQrRsRpRrRrSsSsTrTrUsUsVrVrNsNjNjOhOhHbHoHcHcGbG .B.C-C-D bBbCaCaD AECECFBF `E`K KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q `N`T 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP cPePeQcQdQdR [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_','T4..B:B.,@n.,Fo.2Lk.-Ro.)Xt.)_s.'},
t2={39,42,'G=Q=Q>F>F?E?Q?E?EFE?K?K@Q@N@NAKAKBJBNBNCQCKCKDJDQDQEJEJFGFQFHFHEGEHEHCICGCGBHBHFJFJDKDKCPCPBQBQAPA Y?d?d@e@Y@Z@ZAeAeBfB[B[CgCgD]D]EgE]E]K_KVKVDVK_K_F_K]K]EaEaF 6@?@?A@A6A7A7B@B@CAC8C8DBDBE9E9FCF=F=G=F?F?K@K XAXBWBWC 5B5C4C4D kBqBqCrCjCjDjClClDsDlDlElDnDnEtEtFnFpFpGuGqGqHqGsGsHtHtIsIsJtJtKsKsLtLpLqLqJ .C0C0D1D/D0D0E1E1F0F0H/H;H/H/I+I-I-J.J-J-K-I/I/H1H1I=I<I<J2J3J3K=K=L>L3L4L4M?M5M5O@O5O5V6V-V-N-V5V5O7O7U7O9O9P9O;O;R;O=O =O=P=O?O?R=R?R?N7N XFZFZGXGYGYH GHPHPIGIGJPJ cHnHnIbIbJaJnJaJaRaJjJjKnKkKkLjLjMkMkNjNnNnOjOjPnPkPkQjQjRnRnSjSjTnTnUjUjVnVmVmWjWkWkXlXlRmRmQnQnRkRkNmNmMnMnLmL EKELCLTLTMVMAMBMBNUNBNBPAPEPEQAQARERCRCSASATET:T:U9UFUFVGV;V;WHWHXIX<X=X=YIY>Y>[I[>[>c5cJc5c5Z6Z6Y6Z5Z5c9c9b:b:a9a9`:`:_ :_9_9c@c@]@cBcB_BcDcD]DcFcFaFcHcH_F_H_H]HcJcJ_Jc>c>[B[B]B[F[F]FZIZ@Z@[>[>TATAPBPBNUNUWRWSWSPSWUWUMTMTLRLRK cMdMdNcN fMgMgNfN 0P2P2Q0Q1Q1R HPIPIQHQHRIRISHSHTITIUHUIUIV LPLV OPPPPQOQORPRPSOSOTPTPUOUPUPV cQdQdRcR fQgQgRfR YTeTeUfUXUZUZVgVgWhWZW[W[XiXiYjY]Y^Y^[k[^[^cTcjcTcTZUZUYUZTZTcXcXbYbYaXaX`Y`Y_X_Xc`c`]`cbcb_bcdcd]dcfcfafchch_f_h_h]hcjc jcj]jc^c^[b[b]b[f[f]fZjZ`Z pWtWtXuXsXtXtYuYuZtZt[u[u]t]t^u^s^s_t_o_q_q`r`raqaqbrb OXQXQYRYPYQYQZRZR[Q[Q]R]R^P^P_Q_L_N_N`O`OaNaNbOb 0f4f 9f=f BfFf KfOf TfXf ^fbf gfkf','E:G..@o.+Fs.-Lp.-Rp.5Xi.5_h.0ed,'},
t3={39,42,'v3v4u4u5v5v8u8v8v; V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 r5s5r5r7t7p7p8q8p8p9o9p9p;q;q<u<r<r=p=q=q@r@rAqAqBrBrCqCqDrDrEqEqFrFrGqGqHrHrIqIqJrJrKqKqLrLpLpMrMrNnNnOsO_O_U_OjOjPkPkQ kQlQiQiRlRkRkSjSjTnTbTbUaUoUoVpVcVcWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_ n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOsOsWsOdOdN_N_M`M_M_KaKaLbLbMcMbMbLaLaK_K_J_OfOfNhNgNgM gMfMfKhKhLhKfKfJfOjOjNlNlMjMjLlLlKkKkJlJjJjIlIlHjHjGlGlFjFjElElDjDjClClBjBjAlAl@n@j@n@nAn@l@l?k?k>j>j=k=k<m<m=n=n>o>m>m; m;l;m;m:n: B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@h@hAcAdAdBhBhCeCeDhDhEfEfFhFfFfGfFhFhG .B.C-C-D bBbCaCaD AECECFBF KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP aRdRaRaS nRqRqSpS [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_','v.).T4J.B:].,@o.,Fo.2Lj.-Ro.)Xt.)_s.'},
c1={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0_2P2P9L9L>R>R=R>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8 E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(..<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c2={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_DZDZEYEYD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._. _.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(I.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c3={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_D_EYEYF]FZFZGYGYH_H_IYIYH]H]G]H_H_F_HZHZD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7 ]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3 G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5s5d5d6c6r6c6cIc6l6l7o7n7n8l8l9p9m9m:l:l;k;l;l=m=m>q>q?l?m?mBqBqCmCmDqDoDoEmEmFqFqGmGmHnHnImIsInInJmJmKnKnLmLmMnMnN nNlNlOnOnPjPjQoQZQZSZQoQoRsRsSuSoSoTrTrUpUpVrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pdrdr`rdtdtcucubtbtaua uau`t`t_u_u^t^tdndn]r]r^rSuSuNvNqNqQqNsNsOsMqMvMuMuLqLqKtKtJqJqNuNuSsSsQsRoRoQ`Q`PZPZO[OZOZM]M]N^N^O_O^O^N]N]MZMZLZQbQbP bPdPcPcObObMdMdNdMbMbLbQfQfPhPhOfOfNhNhMgMgLhLfLfKhKhJfJfIhIhHfHfGhGhFfFfEhEhDfDfChChBiBfBfAeAiAgAg@f@f?g?g>i>e>i>i?j?j@ j@k@i@i>f>f=e=e>h>h=i=i<j<i<i>g>gQjQjPlPlNmNmFqFqEqFoFo@oBqBq@qBmBm=l=l6q6q7r7r9v9r9r:q:r:r=r5s5s4v4 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH .H.I/I.I.J 1H1I2I1I1J 6L7L7M6M 9L:L:M9M 9P:P:Q9Q gThThUgU jTmTkTkUjU VUbUbVcVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f] f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(I.<.K.,4s.,:o.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
c4={39,42,'@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0U0U+W+W*U*Z*Z)[)U)U(W(W+U+U2P2P9L9L>R>R=R>I>I<G<G; G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa','>(F.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.'},
gh={39,42,'I<I=H=H?G?G@F@FAGAFAFS NANBOBMBOBOEPEPFOFPFPHQHQIRIPIPJQJQS .F.Q 3F3G2G2H1H1I TFUFTFTHVHUHUITITJSJTJTR jFjGiGjGjHkHkIlIlJkJlJlQ JHKHKIJIJJKJKKJK bHcHbHbIaIaJ`J`KaK_K_L`L_L_Q 7K9K9M:M:N9N:N:Q 2L3L3M2M2N3N3O2O dMeMeNdNdOeOePdP ?PBPAPAQ@Q 9T9U8U8V9V8V8W7W7X6X6Y7Y6Y6a VTVa fUfa ^V_V_W`W]W]XZXZYZX]X]W`W`XaXaYbYbZcZ AWAXBX?X?Y<Y<Z=Z;Z;[<[<];];^<^<Y?Y?XBXBYCYCZEZE[F[D[E[E]F]Fa ]Z^Z^[][]]^]^^]^ ._1_0_0`/` N`Q`P`PaOa k`n`m`mala 2e5e >eAe JeMe VeYe cefe','G:+.F@3..Fg..Lg.7RW.6XX.._i.2e],'},
mh={5,5,'-(-).),),*+*/*/+0+*+*,),1,1-)-)11110-0-/1/1.-.',''},mt={8,7,'2)3)3*4*1*1+0+5+5,0,0-5-5.0.0/1/10)0)181)1)4*4*5)58584,4,38382,2,5*5*4)4)13130505/4/411110.0./*/+/+.-.,.,-',''},mc={10,9,'2(2,5,/,/-5-/-//2/2050/0/25253/3/55556/6/85859/9/:5:5828272848475758/8/525242545445455/5/222212242415152/2/0404/5/5.4.40 40202. 7/</<07072<2<37375<5<67678<8<9797:<:<8:8:7:8<8<7<87875:5:4:5<5<4<57572:2:1:2<2<1 (1-1-2(2(4-4-5(5(7-7+7+8(8(:-:+:+9+:-:-8-:(:(7+7+6+7-7-6-7(7(4+4+3+4-4-3',''},
}local function gG(gh,a,b)local r=fT[gh]local function cL(i)return i-(i>92 and 41 or 40)end
for e=1,#r[4],4 do
local g,o,p,q=r[4]:byte(e,e+3)local L=a+cL(g)-r[1]local k=aV(480,L+cL(p));L=S(0,L)if k>L then Z=Z+1;d.cut(L,b+cL(o)-r[2],k-L,cL(q))end
end
for p in r[3]:gmatch('%S+')do
local h={p:byte(1,-1)}for e=1,#h,2 do h[e],h[e+1]=a0(cL(h[e])-r[1]+a,0,479),cL(h[e+1])-r[2]+b end
P(h)end
end
local function gF(c,h)if h.ghost then return'gh'end
local fb,k=h.now>0 and cl(c)==1,aA(c,77,6)if h.class==1 then return'v'..(k%3+1)end
if h.class==2 then return fb and't3'or't'..(k%2+1)end
if s.country(c).cap==aw(c)and cl(c)==1 then return'c4'end
return fb and k>2 and'c3'or'c'..(k%2+1)end
local function eO(c,a,b,h)if not d.mapLite then gG(gF(c,h),a,b);return end
if h.ghost then T(a,b,{-8,6,-8,-4,-3,0,0,-7,4,-1,8,-5,8,6,-8,6});return end
d.pic(h.class==1 and'hut'or'place',a,b);Z=Z+20
end
local function f3(c,a,b,cD)local ba=I(c)local function k(e,l)return aA(c,900+e,l)-1 end
if ba==0 then
local f,i=k(1,24)-12,k(2,16)-8
T(a+f,b-14+i,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});T(a-f,b+12+i,{-8,1,-4,-1,0,1,4,-1,8,1})
if aA(c,71,30)==1 then
T(a,b-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})T(a,b-4,{-9,6,10,6,9,8,-8,8})end
return
elseif ba then
for e=-2,2 do local L=24-math.abs(e)*5+k(e+5,6);T(a+k(e+9,8)-4,b+e*8,{-L,0,L,0})end
if eb(c)then T(a,b,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local cO,bB=aO(c),aH(c)local d_=bA(c)==1
if cD then
if cO==3 then bR(c,a-20,b-30,20,13,13);bR(c,a+21,b+4,19,13,13)elseif bB==1 then
bY({{a-27,b-8,14,not d_ and k(1,3)==0},{a-14,b-19,14},{a+14,b-18,15},{a+27,b-8,13,not d_ and k(2,3)==0},{a-24,b+22,14},{a+23,b+23,14}})
elseif cO==2 then b4(a-18,b-12,13,9);b4(a+18,b+20,13,8)elseif bB==2 then T(a,b,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});T(a,b,{10,22,26,13,30,16,14,25,10,22})elseif bB==3 then bY({{a-20,b-12,13,true},{a+22,b+22,13,true}})end
return
end
if cO==3 then
local aj=k(3,3)if aj==0 then
local a3,aZ=a+18,b-8
bR(c,a-9,b-38,48,24,25,function(J)return J<aZ and 999 or a3-(J-aZ)*15/30 end)bR(c,a3,aZ,30,15,17)elseif aj==1 then
local a3,aZ=a-14,b-14
bR(c,a3,aZ,36,20,20)bR(c,a+14,b-34,30,13,18)
P({a+8,b+4,a+14,b-2,a+20,b+5,a+28,b+14,a+20,b+7,a+23,b+14,a+16,b+3,a+17,b+12})else
bR(c,a,b-40,34,18,20)bR(c,a-19,b-2,26,15,14);bR(c,a+18,b,25,14,15)end
if bB==1 then bY({{a-6,b+29,12},{a+5,b+33,12},{a+30,b+22,11}})end
elseif bB==1 then
local aE={}local aa=cO==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if cO==2 then b4(a-12,b-20,18,12);b4(a+17,b-16,15,10)end
for o,dH in ipairs(aa)do
for e=1,dH[2]do
local gK=a+(e-(dH[2]+1)/2)*dH[3]+(o%2==0 and 4 or-4)+k(o*7+e,5)-2
aE[#aE+1]={A(gK),b+dH[1]+k(o*5+e,5)-2,13+k(o*3+e,4),not d_ and k(o*11+e,4)==0}end
end
bY(aE)elseif cO==2 then
b4(a+4,b-12,22,13);b4(a-16,b+8,19,12);b4(a+18,b+12,18,11)
if bB==3 then bY({{a-4,b+27,12,true},{a-28,b-8,12,true}})elseif bB==2 then T(a,b,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif bB==2 then
local function dB(bF,dz,p,q,cZ,ah)local n,Y={},false
local function o(z,t)return A(a+bF+z+t*0.45),A(b+dz+t-z*0.22)end
local function g(z,t)local f,i=o(z,t);n[#n+1]=f;n[#n+1]=i end
g(0,0);g(p,0);g(p,q);g(0,q);g(0,0)for e=ah,(cZ and p or q)-1,ah do
local f,i=cZ and e or 0,cZ and 0 or e
local j,r=cZ and e or p,cZ and q or e
if Y then f,i,j,r=j,r,f,i end
Y=not Y
g(f,i);g(j,r)
end
P(n)end
local aj=k(4,2)==0
dB(-34,-12,26,17,aj,4);dB(-4,-20,30,18,not aj,3);dB(-24,10,22,17,not aj,99);dB(3,3,25,18,aj,5)if k(5,3)==0 then bj.house(a-18,b+20,10,6,5)else bY({{a-14,b+24,12,true},{a-33,b+8,11,true}})end
elseif bB==3 then
for e=0,4 do T(a+({-24,4,24,-10,15})[e+1]+k(e,7)-3,b+({-10,-20,-6,12,18})[e+1]+k(e+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if k(8,3)>0 then bY({{a-18,b+26,13,true},{a+3,b+2,14,true}})end
elseif bB==4 then
for e=0,2 do
local aC,aK=a+({-8,8,-10})[e+1],b+({-16,2,20})[e+1]
T(aC,aK,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for e=0,3 do
local aC,aK,v=a+({-18,12,-6,22})[e+1],b+({-6,-14,20,14})[e+1],1+k(e+3,2)*0.3
local n={}for K,t in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do n[#n+1]=A(t*v)end
T(aC,aK,n)end
end
end
local function ea(aE,a,b,ab)local G={}if ab then
for e=1,#aE do local f,i=aE[e][1],aE[e][2];G[e]={{f,i},{f+(a-f)*0.3,i+(b-i)*0.3}}end
return G
end
local function fY(g,o)local n={}for e=0,4 do
local h=e/4
n[e+1]={(1-h)^2*g[1]+2*h*(1-h)*a+h*h*o[1],(1-h)^2*g[2]+2*h*(1-h)*b+h*h*o[2]}
end
return n
end
if#aE==1 then return{{aE[1],{a,b}}}end
G[1]=fY(aE[1],aE[2])local gg=G[1][3]for e=3,#aE do G[e-1]={aE[e],gg}end
return G
end
local function cM(n,ac)local G={}for e=1,#n do
local f,i=n[S(1,e-1)],n[aV(#n,e+1)]
local ci,cj=i[1]-f[1],i[2]-f[2]local aD=S(0.1,(ci*ci+cj*cj)^0.5)G[#G+1]=n[e][1]-cj/aD*ac;G[#G+1]=n[e][2]+ci/aD*ac
end
return G
end
local function dm(n,eS,f9)local cp=eS/2
for e=1,#n-1 do
local ax,ay,al,ag=n[e][1],n[e][2],n[e+1][1],n[e+1][2]
local aD=((al-ax)^2+(ag-ay)^2)^0.5
local r=cp
while r<aD do
local h=r/aD
f9(ax+(al-ax)*h,ay+(ag-ay)*h,-(ag-ay)/aD,(al-ax)/aD)r=r+eS
end
cp=r-aD
end
end
local function eM()local bP,cQ,bp,bV,a1,eu=bg(),bg(),bg(),bg(),bg(),bg()
local fh,ff,fg,cy=cs(),cs(),cs(),{}local bq,cD={},{}local function bX(ak)return function(f,i,j,r)ae(ak,f,i,j,r)end end
for e=1,aY do
local aF=bC[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local bW,dG,dM,eV={},{},{},nil
if e%6==0 then d.pause(2)end
for r=1,6 do
local m,_=at(c,r),r%6+1
local az=m and an(c,m)local M,E,V,W=a+b_[r],b+b0[r],a+b_[_],b+b0[_]if I(c)~=0 then
local ci,cj=(V-M)/46,(W-E)/46
ae(bP,M,E,M+ci*4,E+cj*4);ae(bP,V,W,V-ci*4,W-cj*4)end
if m and not bq[az]then
bq[az]=true
if bs[az]then cv(fh,M,E,V,W)end
if(I(c)==nil)~=(I(m)==nil)then
cv(ff,M,E,V,W)local fx,dN=a,b
if I(c)==nil then fx,dN=a+b_[r]+b_[_],b+b0[r]+b0[_]end
for o=1,2 do
local ad,Q=o==1 and M or V,o==1 and E or W
local e2=(ad+2048)*8192+Q+2048
local v=cy[e2]or{0,0,ad,Q};cy[e2]=v
v[1],v[2]=v[1]+(fx-ad)/46,v[2]+(dN-Q)/46
end
cy[#cy+1]={M,E,V,W}elseif aI(c)~=aI(m)and I(c)==nil and I(m)==nil then cv(fg,M,E,V,W)end
end
if m then
local bG,e_=d.on[2]and bc[az],d.on[3]and bU[az]
local a3,aZ=(M+V)/2,(E+W)/2
if bG then
if aS[bG].building or d.quality(bG)==6 then dM[#dM+1]={a3,aZ}else bW[#bW+1]={a3,aZ};if aS[bG][3]>=3 then eV=true end end
end
if e_ then dG[#dG+1]={a3,aZ}end
if bG or e_ then cD[c]=true end
end
end
local ab=d.on[1]and aw(c)
if#dM>0 then
for K,g in ipairs(ea(dM,a,b,ab))do
dm(g,8,function(f,i,cb,cc)ae(bp,f-cc*2,i+cb*2,f+cc*2,i-cb*2)end)end
end
if#bW>0 then
for K,g in ipairs(ea(bW,a,b,ab))do
if d.mapLite then c7(bp,cM(g,0));c7(bp,cM(g,1))else c7(bp,cM(g,2.5));c7(bp,cM(g,-2.5))end
if eV and not d.mapLite then c7(bp,cM(g,0))end
end
end
if#dG>0 then
for K,g in ipairs(ea(dG,a,b,ab))do
local ac=#bW>0 and 8 or 0
local cK
local cf={}local o=cM(g,ac)for q=1,#o,2 do cf[#cf+1]={o[q],o[q+1]}end
cK=cf[1]dm(cf,6,function(f,i,cb,cc)
ae(bV,cK[1],cK[2],f,i);ae(bV,f,i,f+cb*3,i+cc*3);ae(bV,f,i,f-cb*3,i-cc*3)cK={f,i}end)ae(bV,cK[1],cK[2],cf[#cf][1],cf[#cf][2])end
end
end
cw(fh,function(f,i,j,r)ae(cQ,f-1,i-1,j-1,r-1);ae(cQ,f+1,i+1,j+1,r+1)end,3)
cw(ff,function(f,i,j,r)ae(a1,f,i,j,r);ae(a1,f,i+1,j,r+1)end,2.5)cw(fg,function(f,i,j,r)local cb,cc=(r-i)*0.12,(f-j)*0.12
ae(bP,f,i,f+(j-f)*0.6,i+(r-i)*0.6);ae(bP,f+cb,i+cc,f+(j-f)*0.6+cb,i+(r-i)*0.6+cc)end,0)for o=5,d.mapLite and 0 or 15,5 do
local k=cs()for K,v in ipairs(cy)do
local f,i=cy[(v[1]+2048)*8192+v[2]+2048],cy[(v[3]+2048)*8192+v[4]+2048]local e3,e5=S(0.3,(f[1]^2+f[2]^2)^0.5),S(0.3,(i[1]^2+i[2]^2)^0.5)cv(k,f[3]+f[1]/e3*o,f[4]+f[2]/e3*o,i[3]+i[1]/e5*o,i[4]+i[2]/e5*o)
end
cw(k,o==15 and function(f,i,j,r)if C(f+i)%3>0 then ae(eu,f,i,j,r)end end or bX(eu),1)end
bf(a1);bf(cQ);bf(bp);bf(bV);bf(bP);bf(eu)local bu,b5,eW
for e=1,aY do
local aF=bC[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local h=d.on[1]and s.city(c)if e%8==0 then d.pause(2)end
if h and a>=26 and a<=453 and c~=d.hero then eO(c,a,b,h)end
if h and c==d.hero then eO(c,a,b,h)end
if d.Great and a>=34 and a<=445 then d.Great.mark(c,a,b,T)end
if h and cl(c)==1 and a>=26 and a<=440 and d.Town and d.person and#d.Town.tags(aw(c))>0 then
Z=Z+1;d.cut(a+19,b-37,17,20);bQ(a+21,b-36,2,20);bQ(a+23,b-36,11,8)end
if c==d.sel then
for o=0.94,0.84,-0.05 do
local n={}for r=1,7 do local _=(r-1)%6+1;n[#n+1]=a0(A(a+b_[_]*o),0,479);n[#n+1]=A(b+b0[_]*o)end
P(n)end
end
if c==d.hero then bu,b5,eW=a,b,h end
for r=1,6 do
local m=at(c,r)if m and c<m and cR[an(c,m)]then
local ci,cj=b_[r]+b_[r%6+1],b0[r]+b0[r%6+1]for q=1,3 do
local ad,Q=A(a+ci*q/4),A(b+cj*q/4)if ad>3 and ad<476 then bQ(ad-2,Q-2,5,5)end
end
end
end
end
local gq=((d.follow and 540 or dk)-Z)/S(1,aY)
ft=gq<10
local e0=1
for K,o in ipairs({17,19,23})do if aY%o~=0 then e0=o;break end end
for l=1,aY do
if Z>=(d.follow and 540 or dk)then break end
if l%4==0 then d.pause(2)end
local e=(l*e0)%aY+1
local aF=bC[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local ab=d.on[1]and aw(c)if a>=34 and a<=445 then
local ej=d.on[4]and gp(c)if ej then
local al,ag=ab and a-24 or a,ab and b+18 or b
eD(al,ag,ej)if dq and dq[c]then T(al+10,ag,{-3,0,3,0,0,0,0,-3,0,3})end
if d2 and d2[c]then T(al,ag,{-9,8,9,-8})end
elseif d.on[5]and not ab and c~=d.hero and d.mapLite then
local bF=cD[c]and 20 or 0
if I(c)==0 then if c%3==0 then T(a,b,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif I(c)then T(a,b,{-14,0,14,0})elseif aO(c)==3 then T(a-bF,b-bF/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})elseif aH(c)==1 then bY({{a-bF-6,b+8,13},{a-bF+7,b+9,12}})
elseif aO(c)==2 then T(a-bF,b+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
elseif d.on[5]and not ab and c~=d.hero and not(d.Great and d.Great.busy(c))then
f3(c,a,b,cD[c])end
if ab and d.on[3]and F[ab]and F[ab].stop==c and not F[ab].ghost and not ej then eD(a+25,b+20,17)end
if d.on[7]and d.on[2]and cD[c]and not ab and c~=d.hero then
local U
for r=1,6 do
local m=at(c,r);local bW=m and bc[an(c,m)]if bW and(not U or aS[bW][3]>aS[U][3])then U=bW end
end
if U then Z=Z+3;d.cut(a-26,b-11,53,23);d.box(a-26,b-11,53,23);d.text(a-25,b-9,s.roadname(U),51,16,true)end
end
if d.on[6]then
local eX=d.heat(c)if eX<=0 then T(a+20,b-20,{-6,0,6,0,0,0,-3,-5,3,5,0,0,3,-5,-3,5})elseif eX<25 then T(a+20,b-20,{-8,3,-8,-1,-4,-2,-2,-6,3,-6,5,-2,8,-1,8,3,-8,3})else T(a+20,b-20,{-3,-3,3,-3,3,3,-3,3,-3,-3,-6,-6,-3,-3,3,-3,6,-6,3,-3,3,3,6,6,3,3,-3,3,-6,6})end
end
end
end
if bu and bu>16 and bu<463 then f2(bu,b5,eW)end
end
local function eN()local aG,a4=460/d.cols,452/d.rows
local dZ,dV,cQ,bp,bV,e4=bg(),bg(),bg(),bg(),bg(),bg()local fk,fj,da=cs(),cs(),cs()
local aJ,aa,eB=d.cols,d.rows,d.totalHex
local function fd(c)local f,i=(c-1)%aJ,(c-1)//aJ;return 10.001+(f+0.25+i%2*0.5)*aG,110.001+(i+0.5)*a4 end
local bl,bm={},{};for r=1,4 do bl[r],bm[r]=b_[r]*aG/80,b0[r]*a4/69 end
local gx,gw=d.on[2],d.on[3]
for c=1,eB do
if c%60==0 then d.pause(4)end
local f,i=(c-1)%aJ,(c-1)//aJ
local a,b=10.001+(f+0.25+i%2*0.5)*aG,110.001+(i+0.5)*a4
local cJ=aU[c]local ba,bL=(cJ>>15)&0x3F,cJ&0xF
for r=1,3 do
local _=r+1
local m
if r==1 then if f+1<aJ then m=c+1 end
elseif i+1<aa then local j=f+i%2-(r==3 and 1 or 0);if j>=0 and j<aJ then m=(i+1)*aJ+j+1 end end
if m then
local az=c*(eB+1)+m
local q=aU[m]local dh=(q>>15)&0x3F
local em=(ba==0)~=(dh==0)local a1=not em and ba==0 and dh==0 and bL~=q&0xF
if em or a1 or bs[az]then
local M,E,V,W=a+bl[r],b+bm[r],a+bl[_],b+bm[_]if em then cv(fk,M,E,V,W)elseif a1 then cv(fj,M,E,V,W)end
if bs[az]then cv(da,M,E,V,W)end
end
local dK,gI=gx and bc[az],gw and bU[az]local bo,a9=a+bl[r]+bl[_],b+bm[r]+bm[_]if dK and d.quality(dK)~=6 then
ae(bp,a,b,bo,a9);ae(bp,a,b,a,b+1);ae(bp,a,b+1,bo,a9+1)end
if gI then
ae(bV,a+2,b+3,bo+2,a9+3)
local a3,aZ=(a+bo)/2+2,(b+a9)/2+3
if d.totalHex<=1200 then ae(bV,a3,aZ,a3-(a9-b)*0.2,aZ+(bo-a)*0.2)end
end
end
end
if ba>1 then ae(e4,a-aG/3,b,a+aG/3,b)end
end
local av=d.totalHex>1200 and 2 or 3
cw(fk,function(f,i,j,r)ae(dZ,f,i,j,r);ae(dZ,f,i+1,j,r+1)end,1,av)
cw(da,function(f,i,j,r)ae(cQ,f,i,j,r)end,1,av)local d0=0
cw(fj,function(f,i,j,r)d0=d0+1;if d0%3>0 then ae(dV,f,i,j,r);ae(dV,f+1,i,j+1,r)end end,0,2)bf(dZ);bf(bp);bf(dV);bf(cQ);bf(e4);bf(bV)
local gH=next(cR)~=nil
for e=1,aY do
local aF=bC[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
if d.on[1]and aw(c)and cl(c)==1 then
local bd=s.city(c).class>=3
bQ(a-(bd and 3 or 2),b-(bd and 3 or 2),bd and 7 or 5,bd and 7 or 5)if s.country(c).cap==aw(c)then Z=Z+1;d.box(a-6,b-6,13,13)end
end
if e%100==0 then d.pause(3)end
if gH then for r=1,3 do local m=at(c,r);if m and cR[an(c,m)]then bQ(a-1,b-1,4,4)end end end
if c==d.hero then d.cut(a-10,b-27,21,22);d.ink(a-9,b-26,19,18);s.drawMan(a,b-24,d.cut);en(a,b-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
if c==d.sel then Z=Z+1;d.box(a-8,b-8,17,17)end
end
for i=1,d.rows-1,2 do
local n={}d.pause(2)for f=0,d.cols do
local c=f<d.cols and 1+f+i*d.cols
if c and I(c)==0 and Z<dk then
local a,b=fd(c)local l=#n
n[l+1],n[l+2],n[l+3],n[l+4]=A(a-aG*0.25),A(b+1),A(a+aG*0.25),A(b-1)
if#n>=cB*2 then P(n);n={}end
else P(n);n={}end
end
end
if d.on[5]then
local f5=S(1,C(d.totalHex/700))for l=1,d.totalHex do
if Z>=(d.follow and 540 or dk)then break end
local c=(l*37)%d.totalHex+1
if l%60==0 then d.pause(3)end
if I(c)==nil and not aw(c)and aA(c,5,f5)==1 then
local a,b=fd(c);a,b=A(a),A(b)if aO(c)==3 then P({a-5,b+4,a-1,b-4,a+5,b+4,a+2,b-1,a+1,b+3,a,b-2})elseif aH(c)==1 then P({a-3,b+3,a-3,b-3,a-5,b+1,a-1,b+1,a-3,b-3});P({a+3,b+5,a+3,b-1,a+1,b+3,a+5,b+3,a+3,b-1})
elseif aO(c)==2 and c%2==0 then P({a-5,b+2,a-2,b-1,a+2,b-1,a+5,b+2})end
end
end
end
end
function s.prepare()if d.screen~='map'and d.screen~='world'then
if aY>64 then bC={};aY=0 end
return
end
if not bk then return end
local bd=(d.screen=='world')local e1=table.concat({d.screen,d.center,d.sel,d.hero,d.encode(),d.year,d.debug and 1 or 0,d.follow and d.follow.key or 0},':')
if d.layerKey==e1 and b8 then return end
local am,O=bz(d.center)local eg=a0(am*80+O%2*40,200,d.cols*80-240)O=a0(O,3,d.rows-4)cR={};aY=0;dt={}if bd then for l=1,d.nations do dt[l]={x=0,y=0,k=0}end end
local cI=d.sel
if d.follow then
cI=nil
for e=d.follow.at,#d.follow.path-1 do cR[an(d.follow.path[e],d.follow.path[e+1])]=true end
end
while cI and s.routeParent(cI)do
local g=s.routeParent(cI)cR[an(cI,g)]=true;cI=g
end
for c=1,d.totalHex do
if c%200==0 then d.pause(3)end
local f,i=bz(c)local a,b=240+f*80+i%2*40-eg,319+(i-O)*69
if bd then
a,b=A(10+(f+0.25+i%2*0.5)*460/d.cols),A(110+(i+0.5)*452/d.rows)local L=dt[aI(c)];if L then L.x=L.x+a;L.y=L.y+b;L.k=L.k+1 end
end
if a>=0 and a<480 and b>=107 and(bd or b<=(d.follow and 470 or 530))then
aY=aY+1
bC[aY]=(a&0x1FF)|((b&0x3FF)<<9)|(c<<19)end
end
for e=aY+1,#bC do bC[e]=nil end
d.tiles=bC;d.tileCount=aY
if ctx and ctx.layers and b8~=false then
local aP=d.g
local a8=pcall(function()if not b8 then b8=ctx.layers:create(480,576)end
local l,aq=0,{}d.g={polyline=function(K,g)l=l+1;aq[l]=g end,rect=function(K,a,b,p,q,aj)aq[l+1],aq[l+2],aq[l+3],aq[l+4],aq[l+5]=a,b,p,q,aj or 0;l=l+5 end,line=function(K,f,i,j,r)l=l+1;aq[l]={f,i,j,r}end,text=function(K,a,b,v,aj)aq[l+1],aq[l+2],aq[l+3],aq[l+4]=v,a,b,aj or 0;l=l+4 end,
}Z=0
if bd then eN()else eM()end
d.g=aP
b8:draw(function(b9)b9:clear(0)local e=1
while e<=l do
local ac=aq[e]local h=type(ac)if h=='table'then
if#ac==4 or not b9.polyline then for o=1,#ac-3,2 do b9:line(ac[o],ac[o+1],ac[o+2],ac[o+3])end else b9:polyline(ac)end
e=e+1
elseif h=='string'then
local aj=aq[e+3]if aj==0 then b9:text(aq[e+1],aq[e+2],ac)else b9:text(aq[e+1],aq[e+2],ac,aj)end
e=e+4
else
local aj=aq[e+4]if aj==0 then b9:rect(ac,aq[e+1],aq[e+2],aq[e+3])else b9:rect(ac,aq[e+1],aq[e+2],aq[e+3],aj)end
e=e+5
end
end
end)end)d.g=aP
if a8 then d.layerKey=e1 else b8=false end
end
end
function s.showmap(bd)if b8 then
d.g:image(b8,0,0)else
Z=0
if bd then eN()else eM()end
end
if bd and d.on[1]then
for l,L in ipairs(dt)do
if L.k>0 then
local a,b=a0(A(L.x/L.k),62,418),a0(A(L.y/L.k),130,520)
d.cut(a-58,b-13,117,27);d.box(a-58,b-13,117,27)d.bold(a-55,b-10,s.title(ai[l]),111,17,true)end
end
elseif not bd then
if d.on[1]then
for e=1,aY do
local aF=bC[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
if aw(c)and cl(c)==1 and b>=118 and b<=524 then
local ag=b+18;local al=a0(a-52,6,ag>298 and 314 or 366)d.cut(al-1,ag-1,107,26);d.card(al,ag,105,24,function()d.sel=c;d.layerKey=nil end)d.bold(al+3,ag+2,s.title(s.city(c)),99,17,true)end
end
end
local eJ=I(d.center)==nil and ai[aI(d.center)]or nil
if eJ then
d.cut(10,84,134,30);d.card(10,84,133,29)d.ink(16,90,6,17);d.ink(22,90,5,8)d.bold(32,87,s.title(eJ),106,19)end
d.cut(10,544,78,24);d.box(10,544,78,24)d.text(12,546,dO(false,'10 km'),74,16,true)end
end
function s.travel(X,T,fa)
local v,j,L,q,l=d.screen,d.center,d.sel,d.hero,d.hitCount
local c=X[T]d.screen,d.center,d.sel,d.hero='map',c,c,c
d.follow={path=fa and{}or X,at=T,key=(fa and'p'or'r')..T..'.'..X[#X]}local a8,_=pcall(function()s.prepare();if not d.dry then s.showmap(false)end end)
d.screen,d.center,d.sel,d.hero,d.follow,d.hitCount=v,j,L,q,nil,l
if not a8 then error(_,0)end
if d.dry then error('ready',0)end
local am,O=bz(c)local eg=a0(am*80+O%2*40,200,d.cols*80-240)O=a0(O,3,d.rows-4)return function(e)local f,i=bz(e);return 240+f*80+i%2*40-eg,319+(i-O)*69 end
end
function s.roadPath(as,a8)local o,ce,e={as},{[as]=0},1
while e<=#o do
local c=o[e];e=e+1
if c~=as and a8(c)then local G={};while c~=0 do G[#G+1]=c;c=ce[c]end;return G end
for r=1,6 do local m=at(c,r);if m and not ce[m]and bc[an(c,m)]then o[#o+1]=m;ce[m]=c end end
end
end
function s.layRail(X)for e=1,#X do
local c=X[e]if e>1 then bU[an(c,X[e-1])]=true end
local h=s.city(c);if h and not h.ghost then h.station=true;h.stop=h.stop or c end
end
s.buildNets();d.layerKey=nil
end
function s.paveRoad(X,b7)
for e=2,#X do local k=aS[bc[an(X[e],X[e-1])]];if k and k[3]<b7 then k[3]=b7;k.building=nil;k.changed=true end end
d.layerKey=nil
end
function s.packWorldDelta()if not F or d.year<=d.base then return''end
local G,c9={},{}for c=1,#F do
local h=F[c]G[c]=string.format('%d',h.live or h.pop)end
for B,k in ipairs(aS)do
if k.changed then
c9[#c9+1]=string.format('%d:%d:%d:%d:%d',B,k[3],k.overload or 0,k.building or 0,k.yearsLeft or 0)end
end
return table.concat(G,';')..'|'..table.concat(c9,';')
end
s.Cities=function()return F end
s.Countries=function()return ai end
s.drawCost=function()return Z end
s.Roads=function()return aS end
s.Events=function()return c_ end
s.Lakes=function()return bZ end
d.World=s
aT.reg('world',s)
end
do
local d=aT.V
local C,aV,S,A=aT.math.fl,aT.math.min,aT.math.max,aT.math.round
local R={out={},lod=0}d.Iso=R
local bI,a6=16,30
local a7={}local a2,b1,aX,b2,bJ={},0,0,479,799
local bu,b5,bF,dz=40,25,240,190
local eF,eG=0,0
local di=(1<<a6)-1
function R.begin(gT,bb,M,E,p,q,am,O)b1,aX,b2,bJ=gT,bb,M,E
bu,b5,bF,dz=p,q,am,O
a2={}for e=0,(E-bb+1)*bI do a2[e]=0 end
a7={}for e=0,(E-bb+1)*bI do a7[e]=0 end
R.out={}end
function R.at(z,t)eF,eG=z,t end
local function af(z,t,u)z,t=z+eF,t+eG;return bF+(z-t)*bu,dz+(z+t)*b5-(u or 0)end
R.P=af
local cU=0
local bi,aH={},{}local function a_(g,l,J)local f,i=1e9,-1e9
local ad,Q=g[l-1],g[l]for e=1,l,2 do
local bo,a9=g[e],g[e+1]if(Q<=J and a9>=J)or(a9<=J and Q>=J)then
local a,u=ad,bo
if Q~=a9 then a=ad+(J-Q)*(bo-ad)/(a9-Q);u=a end
if a<f then f=a end;if u<f then f=u end;if a>i then i=a end;if u>i then i=u end
end
ad,Q=bo,a9
end
return f,i
end
local function bv(g)local l=#g
local c3,c2=1e9,-1e9
for e=2,l,2 do local b=g[e];if b<c3 then c3=b end;if b>c2 then c2=b end end
local bb,E=S(aX,C(c3+0.5)),aV(bJ,C(c2+0.5))if bb>E then return end
cU=cU+(E-bb)*3
for b=bb,E do bi[b],aH[b]=1e9,-1e9 end
local ad,Q=g[l-1],g[l]for e=1,l,2 do
local bo,a9=g[e],g[e+1]local ap,aB,aN,aW=ad,Q,bo,a9
if aB>aW then ap,aB,aN,aW=aN,aW,ap,aB end
local as,bX=-(-aB//1)|0,aW//1|0
if as<bb then as=bb end;if bX>E then bX=E end
if aB==aW then
if as==bX then
if aN<ap then ap,aN=aN,ap end
if ap<bi[as]then bi[as]=ap end;if aN>aH[as]then aH[as]=aN end
end
elseif as<=bX then
local r=(aN-ap)/(aW-aB)local a=ap+(as-aB)*r
for b=as,bX do
if a<bi[b]then bi[b]=a end;if a>aH[b]then aH[b]=a end
a=a+r
end
end
ad,Q=bo,a9
end
if bb<c3 then bi[bb],aH[bb]=a_(g,l,c3)end
if E>c2 then bi[E],aH[E]=a_(g,l,c2)end
local T=(bb-aX)*bI
for b=bb,E do
local f,i=(bi[b]+0.5)//1|0,(aH[b]+0.5)//1|0
if f<0 then f=0 end;if i>479 then i=479 end
if f<=i then
local cS,dL=T+f//a6,T+i//a6
local y,_=di<<(f%a6)&di,di>>(a6-1-i%a6)if cS==dL then a2[cS]=a2[cS]|(y&_)
else
a2[cS]=a2[cS]|y
for p=cS+1,dL-1 do a2[p]=di end
a2[dL]=a2[dL]|_
end
end
T=T+bI
end
end
R.mark=bv
local D
local function dl(a,b)local l=#D
if l>=112 then local as=D;D={as[l-1],as[l]};l=2;R.out[#R.out+1]=D end
D[l+1]=a;D[l+2]=b
end
local function by(a,b)D={a,b};R.out[#R.out+1]=D end
local function dJ(a,b)local l=#D;if D[l-1]~=a or D[l]~=b then dl(a,b)end end
local function X(g)if cU>2500 then cU=0;d.pause(8)end
local a2,a7,b1,aX,b2,bJ=a2,a7,b1,aX,b2,bJ
local aQ=false
local aN,aW=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for e=3,#g-1,2 do
local ap,aB=aN,aW
aN,aW=(g[e]+0.5)//1|0,(g[e+1]+0.5)//1|0
local aC,aK=aN-ap,aW-aB
local l,y=aC<0 and-aC or aC,aK<0 and-aK or aK
if y>l then l=y end
cU=cU+l+2
local dF=e==3 and 0 or 1
if aB<aX and aW<aX or aB>bJ and aW>bJ or ap<b1 and aN<b1 or ap>b2 and aN>b2 then
aQ=false
elseif ap<b1 or aN<b1 or ap>b2 or aN>b2 or aB<aX or aW<aX or aB>bJ or aW>bJ then
local aG,a4=l>0 and aC/l or 0,l>0 and aK/l or 0
local cq,cr=ap,aB
for o=dF,l do
local a,b=(ap+aG*o+0.5)//1|0,(aB+a4*o+0.5)//1|0
local p,bK=0,0
local d4=a>=b1 and a<=b2 and b>=aX and b<=bJ
if d4 then p=(b-aX)*bI+a//a6;bK=1<<(a%a6);d4=a2[p]&bK==0 end
if d4 then
if not aQ then by(a,b);aQ=true end
a7[p]=a7[p]|bK
elseif aQ then dJ(cq,cr);aQ=false end
cq,cr=a,b
end
elseif aC==0 then
local ah=aK<0 and-1 or 1
local bK,f4=1<<(ap%a6),ah*bI
local p=(aB+ah*dF-aX)*bI+ap//a6
for o=dF,l do
if a2[p]&bK==0 then
if not aQ then by(ap,aB+ah*o);aQ=true end
a7[p]=a7[p]|bK
elseif aQ then dJ(ap,aB+ah*(o-1));aQ=false end
p=p+f4
end
else
local aG,a4=aC/l,aK/l
local dr,ds=ap+0.5,aB-aX+0.5
for o=dF,l do
local a,b=(dr+aG*o)//1|0,(ds+a4*o)//1|0
local p,bK=b*bI+a//a6,1<<(a%a6)
if a2[p]&bK==0 then
if not aQ then by(a,b+aX);aQ=true end
a7[p]=a7[p]|bK
elseif aQ then dJ((dr+aG*(o-1))//1|0,((ds+a4*(o-1))//1|0)+aX);aQ=false end
end
end
if aQ then dJ(aN,aW)end
end
end
R.path=X
local function a1(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=af(h[e],h[e+1],h[e+2])end
X(g)end
R.line=a1
local function cn(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=af(h[e],h[e+1],h[e+2])end
bv(g)end
R.cover=cn
local function d9(ax,ay,al,ag,am,O,aC,aK,ah)if R.lod>0 then ah=ah+R.lod end
local aD=S(math.abs(al-ax),math.abs(ag-ay),math.abs(am-aC))
local l=C(aD/ah)if l<1 then return end
local g,Y={},false
for e=1,l do
local h=e/(l+1)local M,E,V,W=ax+(al-ax)*h,ay+(ag-ay)*h,aC+(am-aC)*h,aK+(O-aK)*h
if Y then M,E,V,W=V,W,M,E end
Y=not Y
g[#g+1]=M;g[#g+1]=E;g[#g+1]=V;g[#g+1]=W
end
X(g)end
R.hatch=d9
local function cu(f,i,j,r,ah)local ax,ay=af(f[1],f[2],f[3]);local al,ag=af(i[1],i[2],i[3]);local am,O=af(j[1],j[2],j[3]);local aC,aK=af(r[1],r[2],r[3])d9(ax,ay,al,ag,am,O,aC,aK,ah)end
local function gS(ax,ay,al,ag,u,q,l,p)
local g={}local aD=al-ax
for e=1,l do
local j=ax+aD*e/(l+1)-p/2
for o=0,p-1 do
local a=j+o
local b=ay+(ag-ay)*(a-ax)/aD-u
local f,i=b,b-q
if o%2==1 then f,i=i,f end
g[#g+1]=a;g[#g+1]=f;g[#g+1]=a;g[#g+1]=i
end
if p%2==1 then local a=j+p-1;g[#g+1]=a;g[#g+1]=ay+(ag-ay)*(a-ax)/aD-u end
end
if#g>=4 then X(g)end
end
local function gO(H,N,x,w,a5,ar,ac)ac=ac or{}local cq,cr=af(H,w,a5);local a3,aZ=af(x,w,a5);local bx,fm=af(x,N,a5)local q=ar-a5
local aj=ac.fl or 1
local d3=q/aj
local gQ=S(2,aV(ac.wh or 5,C(d3*0.5)))if(ac.nl or 0)>0 then for e=0,aj-1 do gS(cq,cr,a3,aZ,e*d3+d3*0.32,gQ,ac.nl,ac.w or 2)end end
if(ac.dark or 3)>0 then d9(a3,aZ,bx,fm,bx,fm-q,a3,aZ-q,ac.dark or 3)end
a1({H,w,a5,x,w,a5,x,N,a5,x,N,ar,x,w,ar,x,w,a5,x,w,ar,H,w,ar,H,w,a5})cn({H,w,a5,x,w,a5,x,N,a5,x,N,ar,x,w,ar,H,w,ar})end
R.walls=gO
local function f8(H,N,x,w,u,bh)
bh=bh or 0.06
a1({H,w,u,H,N,u,x,N,u,x,w,u,H,w,u})if bh>0 then a1({H+bh,w-bh,u,H+bh,N+bh,u,x-bh,N+bh,u,x-bh,w-bh,u,H+bh,w-bh,u})end
cn({H,w,u,H,N,u,x,N,u,x,w,u})end
R.flat=f8
local function gb(H,N,x,w,u,k,fX,ah)
local _=0.035
H,N,x,w=H-_,N-_,x+_,w+_
ah=ah or 3
if fX=='v'then
local y=(H+x)/2
cu({x,w,u},{x,N,u},{y,N,u+k},{y,w,u+k},S(2,ah-1))a1({H,w,u,x,w,u,y,w,u+k,H,w,u,y,w,u+k,y,N,u+k,x,N,u,x,w,u})cn({H,w,u,x,w,u,x,N,u,y,N,u+k,y,w,u+k})
else
local y=(N+w)/2
cu({H,w,u},{x,w,u},{x,y,u+k},{H,y,u+k},ah+2)cu({x,w,u},{x,N,u},{x,y,u+k},{x,y,u+k},2)a1({x,N,u,x,w,u,x,y,u+k,x,N,u,x,w,u,H,w,u,H,y,u+k,x,y,u+k})cn({H,w,u,x,w,u,x,N,u,x,y,u+k,H,y,u+k})
end
end
R.gable=gb
local function gc(H,N,x,w,u,k,ah)local _=0.035
H,N,x,w=H-_,N-_,x+_,w+_
local cF,cG=x-H,w-N
local f,i,j,r
if cF>=cG then f,i,j,r=H+cG/2,N+cG/2,x-cG/2,N+cG/2 else f,i,j,r=H+cF/2,w-cF/2,H+cF/2,N+cF/2 end
ah=ah or 3
local dA,cd={f,i,u+k},{j,r,u+k}if cF>=cG then
cu({H,w,u},{x,w,u},cd,dA,ah+2);cu({x,w,u},{x,N,u},cd,cd,2)a1({H,w,u,x,w,u,x,N,u,j,r,u+k,x,w,u,j,r,u+k,f,i,u+k,H,w,u})cn({H,w,u,x,w,u,x,N,u,j,r,u+k,f,i,u+k})else
cu({H,w,u},{x,w,u},dA,dA,ah+2);cu({x,w,u},{x,N,u},cd,dA,2)
a1({H,w,u,x,w,u,x,N,u,j,r,u+k,f,i,u+k,x,w,u,f,i,u+k,H,w,u})cn({H,w,u,x,w,u,x,N,u,j,r,u+k,f,i,u+k})end
end
R.hip=gc
local function gs(z,t,k,ao,a5,ar,bt,eL)local a,b=af(z,t,0)local e=b5/bu
local g={}local function eC(am,O,da,as,bX,l)for o=0,l do local f=as+(bX-as)*o/l;g[#g+1]=am+da*math.cos(f);g[#g+1]=O+da*e*math.sin(f)end end
local l=k>=7 and 8 or 4
if bt=='dome'or bt=='cone'then
local o={}local q=bt=='dome'and ao or ao*2
if bt=='dome'then for m=0,8 do local f=math.pi*(1-m/8);o[#o+1]=a+ao*math.cos(f);o[#o+1]=b-ar-q*math.sin(f)end
else o={a-ao-1,b-ar,a,b-ar-q,a+ao+1,b-ar}end
for m=1,aV(4,C(ao/2))do local f=m/(C(ao/2)+1);local h=bt=='dome'and(1-f*f)^0.5 or 1-f
o[#o+1]=a+ao*f;o[#o+1]=b-ar+1;o[#o+1]=a+ao*f;o[#o+1]=b-ar-q*h;o[#o+1]=a+ao*f;o[#o+1]=b-ar+1 end
X(o)local y={}if bt=='dome'then for m=0,8 do local f=math.pi*(1-m/8);y[#y+1]=a+ao*math.cos(f);y[#y+1]=b-ar-q*math.sin(f)end else y={a-ao-1,b-ar,a,b-ar-q,a+ao+1,b-ar}end
bv(y)else
eC(a,b-ar,ao,0,2*math.pi,2*l);X(g);bv(g);g={}end
if(eL or 2)>0 and k>=2 then
local o,Y={},false
local f=k*0.25
while f<k do
local h=f/k
local J=(1-h*h)^0.5*e
local M,E,V,W=a+f,b-a5+k*J,a+ao*h,b-ar+ao*J
if Y then M,E,V,W=V,W,M,E end
Y=not Y
o[#o+1]=M;o[#o+1]=E;o[#o+1]=V;o[#o+1]=W
f=f+(eL or 2)+R.lod
end
if#o>=4 then X(o)end
end
g={a-ao,b-ar}eC(a,b-a5,k,math.pi,0,l)g[#g+1]=a+ao;g[#g+1]=b-ar
X(g);bv(g)end
R.round=gs
local function f0(z,t,k,gf)local a,b=af(z,t,0)
local g={}for o=0,12 do local f=math.pi*o/6;g[#g+1]=a+k*math.cos(f);g[#g+1]=b+k*b5/bu*math.sin(f)end
X(g);if gf then bv(g)end
end
R.disc=f0
local function gJ(z,t,v,f6)local a,b=af(z,t,0)if f6 then
local g,p={},v*0.36
for o=0,3 do
local J=b-v+v*0.27*o
local f=p*(0.25+o*0.25)g[#g+1]=a+f*0.45;g[#g+1]=J;g[#g+1]=a-f;g[#g+1]=J+v*0.2;g[#g+1]=a+f;g[#g+1]=J+v*0.2
g[#g+1]=a+1;g[#g+1]=J+v*0.05;g[#g+1]=a+f*0.8;g[#g+1]=J+v*0.13
end
g[#g+1]=a;g[#g+1]=b-2;g[#g+1]=a;g[#g+1]=b
X(g);bv({a,b-v,a-p,b-2,a+p,b-2})
else
local k=v*0.36
local O=b-v*0.62
local g,y={a,b,a,O+k},{}for o=0,9 do
local f=math.pi/2+o*math.pi*2/9
local m=k*(0.92+(o*7+C(a))%3*0.1)g[#g+1]=a+m*math.cos(f);g[#g+1]=O+m*math.sin(f);y[#y+1]=g[#g-1];y[#y+1]=g[#g]end
local o=1
while o<k*1.5 do
local J=O+k*0.75-o
local c1=S(0,k*k-(J-O)*(J-O))^0.5
local f,i=a+c1*0.1,a+c1*0.9
if C(o/2)%2==1 then f,i=i,f end
g[#g+1]=f;g[#g+1]=J;g[#g+1]=i;g[#g+1]=J
o=o+2+R.lod
end
X(g);bv(y);bv({a-1,b,a+1,b,a+1,O,a-1,O})end
end
R.tree=gJ
function R.flag(z,t,u,q)
local a,b=af(z,t,u)X({a,b,a,b-q,a+8,b-q+1,a+8,b-q+5,a,b-q+5,a,b-q+2,a+8,b-q+3})end
function R.cross(z,t,u,v)local a,b=af(z,t,u)X({a,b,a,b-v,a,b-v*0.65,a-v*0.3,b-v*0.65,a+v*0.3,b-v*0.65})end
function R.redcross(z,t,u,v)local a,b=af(z,t,u)local f=v/2
local g={}for o=-1,1 do g[#g+1]=a-f+2;g[#g+1]=b+o;g[#g+1]=a+f-2;g[#g+1]=b+o end
X(g);g={}for o=-1,1 do g[#g+1]=a+o;g[#g+1]=b-f+2;g[#g+1]=a+o;g[#g+1]=b+f-2 end
X(g)g={a-f,b-f,a+f,b-f,a+f,b+f,a-f,b+f,a-f,b-f}X(g);bv(g)end
function R.smoke(z,t,u,v)
local a,b=af(z,t,u)local g={}for o=0,3 do
local am,O,k=a+3+o*v*0.9,b-3-o*v*0.55,2+o*1.3
for f=0,5 do g[#g+1]=am-k*math.cos(f*1.05);g[#g+1]=O-k*math.sin(f*1.05)end
end
X(g)end
function R.car(z,t,dm)local a,b=af(z,t,0)local e=b5/bu*(dm and 1 or-1)local g={}
for o=0,3 do local f,i=-5,5;if o%2==1 then f,i=i,f end;g[#g+1]=a+f;g[#g+1]=b+f*e-o;g[#g+1]=a+i;g[#g+1]=b+i*e-o end
X(g)X({a-3,b-3*e-4,a-2,b-2*e-6,a+2,b+2*e-6,a+3,b+3*e-4})bv({a-5,b-5*e-4,a+5,b+5*e-4,a+5,b+5*e,a-5,b-5*e})end
function R.show(G)
if d.dry then error('ready',0)end
local cJ=d.g
for e=1,#G do
local g=G[e]if#g>=4 then if cJ.polyline then cJ:polyline(g)else for m=1,#g-3,2 do cJ:line(g[m],g[m+1],g[m+2],g[m+3])end end
elseif#g==2 then d.g:line(g[1],g[2],g[1],g[2])end
end
end
function R.tidy(eh)eh=eh or 18
local cV=13
local cg,l={},0
for K,g in ipairs(R.out)do
local aD=0
for e=1,#g-3,2 do
local f,i=g[e+2]-g[e],g[e+3]-g[e+1]if f<0 then f=-f end;if i<0 then i=-i end
aD=aD+(f>i and f or i);if aD>=3 then break end
end
if aD>=3 then l=l+1;cg[l]=g end
end
local bP,co={},{}local function bn(a,b,t)local az=(b//cV)*64+a//cV;local j=bP[az];if not j then j={};bP[az]=j end;j[#j+1]=t end
for e=1,l do local g=cg[e];bn(g[1],g[2],e);bn(g[#g-1],g[#g],-e)end
local function dK(ap,aB,aN,aW,r)if r<=2 then return true end
local ee=0
local a7=a7
local aG,a4=(aN-ap)/r,(aW-aB)/r
local dr,ds=ap+0.5,aB-aX+0.5
for o=1,r-1 do
local a=(dr+aG*o)//1|0
if a7[((ds+a4*o)//1|0)*bI+a//a6]>>a%a6&1==0 then ee=ee+1;if ee>1 then return false end end
end
return true
end
local function gi(a,b)local U,dT=nil,eh+1
local am,O=a//cV,b//cV
for bH=0,2 do
for d8=O-bH,O+bH do for d7=am-bH,am+bH do
if bH==0 or d8==O-bH or d8==O+bH or d7==am-bH or d7==am+bH then
local j=bP[d8*64+d7]if j then
for m=#j,1,-1 do
local t=j[m]local e=t<0 and-t or t
if co[e]then j[m]=j[#j];j[#j]=nil
else
local g=cg[e]local ad,Q=g[1],g[2]if t<0 then ad,Q=g[#g-1],g[#g]end
local r=S(math.abs(ad-a),math.abs(Q-b))if r<dT and dK(a,b,ad,Q,r)then U,dT=t,r end
end
end
end
end
end end
if U and dT<=bH*cV then break end
end
return U
end
local b6={}local D
local et=0
local function dl(a,b)if#D>=112 then local f,i=D[#D-1],D[#D];D={f,i};b6[#b6+1]=D end
if D[#D-1]~=a or D[#D]~=b then D[#D+1]=a;D[#D+1]=b end
end
for v=1,l do
if not co[v]then
D={};b6[#b6+1]=D
local t=v
while t do
local e=t<0 and-t or t
local g=cg[e]co[e]=true
if t>0 then
if#D+#g<=112 then
local l,as=#D,1
if l>0 and D[l-1]==g[1]and D[l]==g[2]then as=3 end
table.move(g,as,#g,l+1,D)else for m=1,#g,2 do dl(g[m],g[m+1])end end
else for m=#g-1,1,-2 do dl(g[m],g[m+1])end end
et=et+1;if et%25==0 then d.pause(8)end
t=gi(D[#D-1],D[#D])end
end
end
for e,g in ipairs(b6)do b6[e]={table.unpack(g)}end
R.out=b6
a2,a7={},{}return b6
end
aT.reg('iso',{reset=function()end})
end
