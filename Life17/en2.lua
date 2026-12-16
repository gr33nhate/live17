local aH=L17
do
local d=aH.V
local B,dC,az,K,A,aO=aH.math.fl,aH.math.abs,aH.math.min,aH.math.max,aH.math.round,aH.math.clamp
local dA,cK,ao,au=d.L,d.Ltbl,d.rand,d.roll
local em={{30,20},{40,30},{50,40},{60,50}}local fw={'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local fv={'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}local fD={'вик','фельд','абад','елло','ов','ами'}local fC={'vik','feld','abad','ello','ov','ami'}local fF={'','а','ен','о','ир','ис'}
local fE={'','a','en','o','ir','is'}local fA={'Вель','Саар','Кан','Оль','Мир'}local fz={'Vel','Saar','Kan','Ol','Mir'}local fu={'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'}local ft={'Iron','Copper','Coal','Silver','Gold','Tin','Lead','Bauxite'}
local gJ={'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'}local gI={'Cotton','Natural rubber','Timber','Grain','Fish','Sand','Oil'}local gH={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'}local gG={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Ct','Rb','Wd','Gr','Fi','Si','Oil'}
local fs={'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'}
local fr={'Steel','Cable','Coke','Contacts','Jewellery','Solder','Batteries','Thread','Clothing','Bandages','Rubber','Tyres','Toys','Watches','Irons','Tableware','Porcelain','Shotguns','Pistols','Cars','Trucks','Glass','Paper','Furniture','Ceramics','Tools','Pumps','Fabric','Cotton','Natural rubber','Aluminium','Aircraft','Trains'}
local fo={'Холодный','Умеренный','Жаркий сухой','Тропический'}local fn={'Cold','Temperate','Hot dry','Tropical'}local fy={'Смешанный','Холодный','Умеренный','Жаркий'}local fx={'Mixed','Cold','Temperate','Hot'}local fq={'Лес','Поле','Луг','Пески','Скалы'}
local fp={'Forest','Fields','Meadow','Sand','Rocks'}local fH={'Равнина','Холмы','Горы'}local fG={'Plain','Hills','Mountains'}local bd,be={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}d.temps={{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
d.unlock={[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}d.drive={1,2,3,6};d.cart={3,4,5,7};d.walk={5,6,6,7,8}d.sizeId,d.pending,d.cols,d.rows,d.totalHex=1,1,30,20,600
d.nations,d.density,d.nn,d.nd,d.chance,d.pendingChance=3,5,3,5,6,6
d.ocean,d.modern,d.civic,d.legacy=true,true,true,false
local a3,aN,ad,bo,aT,bH,aF,dQ,de,bB
local G,ai,bL,aG,cQ,bc={},{},{},{},{},{}local bT,gK,br,aI,c4,dg=nil,nil,{},0,{},{}local r={}local function c7(c)return a3[c]&0x7F end
local function cM(c)return(a3[c]>>7)&0x7F end
local function bb(c)return(a3[c]>>14)&0x7 end
local function bp(c)return(a3[c]>>17)&0x3 end
local function dz(c)return(a3[c]>>19)&0x1FF end
local function aE(c)local q=a3[c]&0x7F;return q<40 and 1 or q<70 and 2 or 3 end
local function aq(c)return aN[c]&0xF end
local function ar(c)local v=(aN[c]>>4)&0xFF;return v>0 and v or nil end
local function b8(c)return(aN[c]>>12)&0x7 end
local function F(c)local p=(aN[c]>>15)&0x3F;if p>0 then return p-1 end end
local function gk(c,q,aL,k,u,fL)a3[c]=(q&0x7F)|((aL&0x7F)<<7)|((k&0x7)<<14)|((u&0x3)<<17)|((fL&0x1FF)<<19)
end
local function gj(c,i)aN[c]=(aN[c]&~0xF)|(i&0xF)end
local function e9(c,v,fR)aN[c]=(aN[c]&~(0xFF<<4)&~(0x7<<12))|((v&0xFF)<<4)|(((fR or 0)&0x7)<<12)end
local function d9(c,p)local gx=p==nil and 0 or(p+1)aN[c]=(aN[c]&~(0x3F<<15))|((gx&0x3F)<<15)
end
r.H,r.O,r.B,r.Z,r.A,r.T=c7,cM,bb,bp,dz,aE
r.C,r.S,r.N,r.W=aq,ar,b8,F
function r.P(c)return ad and ad[c]or 0 end
function r.setP(c,t)if ad then ad[c]=t end end
d.S=ar
function r.mineral(e)return cK(fu,ft,e)end
function r.goods(l)return cK(fs,fr,l)end
function r.profiles()return d.ru and fy or fx end
function r.cover(c)return cK(fq,fp,bb(c))end
function r.terrain(c)return cK(fH,fG,aE(c))end
function r.climate(c)return cK(fo,fn,(bp(c)==3 and cM(c)>=55)and 4 or bp(c))end
function r.title(i)return i and(d.ru and i.ru or i.en)or''end
function r.city(c)local v=ar(c);return v and G[v]or nil end
function r.country(c)return ai[aq(c)]end
function r.product(h,e)return r.goods(h.items[e])end
function r.resize(n)
d.sizeId=n
d.cols,d.rows=em[n][1],em[n][2]d.totalHex=d.cols*d.rows
end
local function ba(c)return(c-1)%d.cols,B((c-1)/d.cols)end
local function am(c,s)local bg,Y=d.cols,d.rows
local a,b=(c-1)%bg,B((c-1)/bg)if s==1 then a=a+1
elseif s==4 then a=a-1
else
a=a+b%2-((s==3 or s==5)and 1 or 0)b=b+(s<4 and 1 or-1)end
if a>=0 and a<bg and b>=0 and b<Y then return b*bg+a+1 end
end
local function ag(c,l)local f,k=az(c,l),K(c,l)return f*(d.totalHex+1)+k
end
r.xy,r.near,r.ekey=ba,am,ag
function r.road(c,l)return aT and aT[ag(c,l)]end
function r.railed(c,l)return bH and bH[ag(c,l)]end
function r.stream(c,l)return bo and bo[ag(c,l)]end
function r.oreAt(c)return aF and aF[c]end
function r.farmAt(c)return bB and bB[c]end
function d.heat(c)local u=(bp(c)==3 and cM(c)>=55)and 4 or bp(c)
local fJ=F(c)~=nil and 0 or aE(c)==3 and 7 or aE(c)==2 and 2 or 0
return d.temps[u][d.current()]-fJ
end
function r.temp(c)local n=d.heat(c);return(n>0 and'+'or'')..n..' °C'end
local function dT(c)return d.heat(c)<=0 end
local function dZ(c)local p=F(c)return p~=nil and p~=0 and d.temps[bL[p].warm][d.current()]<=-3
end
r.frozen,r.ice=dT,dZ
function r.shortPlace(c)if not aN or not aN[c]then return'#'..tostring(c)end
local p=F(c)if p==0 then return r.title(ai[0])end
if p then return dA(false,'Lake ')..p end
local v=ar(c)if v then return r.title(G[v])end
return'#'..c
end
function r.name(c)local p=F(c)if p==0 then return r.title(ai[0])end
if p then return dA(false,'Lake ')..p end
local v=ar(c)if v then
local h=G[v]return r.title(h)..(#h.cells>1 and(' '..b8(c)..'/'..#h.cells)or'')end
return r.cover(c)..' / '..r.terrain(c)
end
function r.roadname(C)local j=aG[C]if not j then return''end
local e=j[3]local gc=e==1 and'S'or e==2 and'P'or(e==3 and d.year<1935 and'R'or'M')return gc..'-'..C
end
function d.decay(eL,gl)local eo=K(0,d.year-gl)if eo>=20 then return 0 end
return K(1,eL-B((eL-1)*eo/19))end
function d.roadGrade(C)local f=aG[C]if not f then return 10 end
if f.since then return d.decay(f.start or 6,f.since)end
if not f.annual or f.annual==0 then return f.start or 8 end
local fP=f.paid/f.annual
return aO(A((f.start or 8)+(d.year-d.base)*(fP-0.84)),1,10)
end
function d.quality(C)local f=aG[C]if not f then return 1 end
if not f.state then
local ex=K(r.country(f[1]).damage or 0,r.country(f[2]).damage or 0)local z,t=r.city(f[1]),r.city(f[2])if(z and z.ghost)or(t and t.ghost)then
local gv=z and(z.empty or(z.ghost and z.year))or d.base
local gw=t and(t.empty or(t.ghost and t.year))or d.base
f.since=az(gv,gw);f.state=5
elseif ex>35 and au(C,209,100)<=ex+20 then f.state=4
else f.state=au(C,207,3)end
f.start=({8,4,2,0,4})[f.state]+au(C,932,({2,4,3,2,6})[f.state])end
if f.since then return d.roadGrade(C)==0 and 6 or 5 end
if not f.annual or d.year==d.base then return f.state end
local eG=d.roadGrade(C)return eG>=9 and 1 or eG<3 and 4 or f.state==2 and 2 or 3
end
function r.crossing(c,l)local aR,c5=F(c),F(l)if aR==0 or c5==0 then return 2 end
if aR or c5 then return dZ(aR and c or l)and 3 or 2 end
if r.stream(c,l)then
local bx=r.road(c,l)if bx and d.quality(bx)~=6 then return 4 end
if dT(c)and dT(l)then return 3 end
return 2
end
return 1
end
function d.tech(l)return d.unlock[l]or 0 end
function d.motor()return d.year>=1890 end
function d.costRoad(ap)return(d.motor()and d.drive or d.cart)[ap]end
function d.cost(f,l,dD)local C=r.road(f,l)if C then
local ap=d.quality(C)if d.car then
local dE=d.costRoad(ap)if not dE then return nil end
if aG[C][3]>=4 and ap<=2 then return K(1,dE-1)end
return dE
end
if ap~=6 then return d.walk[ap]end
end
if d.car then return nil end
local i=r.crossing(f,l)if i==2 then return dD and 10 or nil end
if i==3 then return 12 end
return(aE(l)==3 and 28 or aE(l)==2 and 15 or 8)+(bb(l)==1 and 7 or 0)end
function r.distances(eb,dD)bc={}if not a3 or not eb then return bc end
bc[eb]=0
local o={{eb}}local n,p=1,0
while n>0 do
d.pause(1)local k=o[1+p%36]if not k or#k==0 then
p=p+1
else
local f=k[#k];k[#k]=nil;n=n-1
local eX=bc[f]local dK=(eX>>8)&0x7FF
if dK==p then
local gi=eX&0xFF
for s=1,6 do
local l=am(f,s)if l then
local dt=bc[l]local dd=dt and((dt>>8)&0x7FF)or 2047
if dd>p then
local aJ=d.cost(f,l,dD)if aJ then
local cT=az(2046,p+aJ)local eV=az(254,gi+1)if not dt or cT<dd or(cT==dd and eV<(dt&0xFF))then
if cT~=dd then
local fc=1+cT%36
local ck=o[fc]or{};o[fc]=ck;ck[#ck+1]=l;n=n+1
end
bc[l]=eV|(cT<<8)|(f<<19)end
end
end
end
end
end
end
end
return bc
end
function r.routeSteps(c)local g=bc[c];return g and(g&0xFF)or nil end
function r.routeCost(c)local g=bc[c];return g and((g>>8)&0x7FF)or nil end
function r.routeParent(c)local g=bc[c];if not g then return nil end;local bG=(g>>19)&0xFFF;return bG>0 and bG or nil end
function r.updateRoutes()r.distances(d.hero,d.boat);d.layerKey=nil end
function r.pickMode(D)d.car=(D==2);d.boat=(D==3);d.sheet=1 end
function r.ensureSafeShore()if not aN or F(d.hero)==nil then return end
local o,a9,q={d.hero},{[d.hero]=true},1
while q<=#o do
local f=o[q];q=q+1
if F(f)==nil then d.hero=f;d.sel=f;d.center=f;return end
for s=1,6 do
local l=am(f,s)if l and not a9[l]then a9[l]=true;o[#o+1]=l end
end
end
end
local function fd()local aA=d.totalHex
local f={}for c=1,aA do if c%32==0 then d.pause(4)end;f[c]=ao(100)end
for P=1,3 do
local k={}for c=1,aA do
if c%32==0 then d.pause(9)end
local v,e=2*f[c],2
for s=1,6 do local l=am(c,s);if l then v=v+f[l];e=e+1 end end
k[c]=aO(A((v/e-50)*1.45+50),0,100)end
f=k
end
return f
end
function r.gen(dw,gn)d.stage(1)
local aA,bg,Y,bU=d.totalHex,d.cols,d.rows,d.nations
a3,aN,ad,bo,aT,bH,aF,dQ,de,bB={},{},{},{},{},{},{},{},{},{}G,ai,bL,aG,cQ,bc={},{},{},{},{},{}d.S=ar
d.rng=K(1,d.seed%2147483647)d.stage(2)local cR,cU=fd(),fd()
for c=1,aA do
if c%32==0 then d.pause(4)end
local P,b=ba(c)local eH=b*100/(Y-1)-cR[c]/5+ao(11)-6-(d.profile==2 and 35 or 0)local u=d.profile==4 and 3 or d.profile==3 and 2 or eH<25 and 1 or eH<65 and 2 or 3
local h=cR[c]<40 and 1 or cR[c]<70 and 2 or 3
local k=cU[c]>=57 and 1 or(cU[c]<32 and u==3)and 4 or h==3 and 5 or(cU[c]>29 and ao(3)>1)and 2 or 3
gk(c,cR[c],cU[c],k,u,49+ao(201))aN[c]=1
ad[c]=0
end
cR,cU=nil,nil
if d.ocean then
local dP=B(Y*0.16)for a=0,bg-1 do
dP=aO(dP+ao(3)-2,B(Y*0.10),B(Y*0.23))for b=Y-dP,Y-1 do d9(b*bg+a+1,0)end
end
end
for P=1,3+ao(5)+3*(d.sizeId-1)do
d.pause(8)local f,R=nil,-1000
for P=1,45 do
local c=ao(aA);local aC=cM(c)-c7(c)+ao(30)if F(c)==nil and aC>R then
local aV=true
for s=1,6 do local l=am(c,s);if not l or F(l)~=nil then aV=false end end
if aV then f=c;R=aC end
end
end
if f then
local J={warm=1,cells={f}};bL[#bL+1]=J;d9(f,#bL)
for P=2,ao(5)do
local l=am(f,ao(6))if l and F(l)==nil then d9(l,#bL);J.cells[#J.cells+1]=l end
end
for P,cb in ipairs(J.cells)do
for s=1,6 do local l=am(cb,s);J.warm=K(J.warm,bp(cb),l and bp(l)or 0)end
end
end
end
local e7=4+ao(5)+2*(d.sizeId-1)for n=1,e7 do
local a=B((n-0.5)*bg/e7)+ao(2)-2
for b=ao(6)-1,Y-1 do
local c=b*bg+a+1
if c>=aA or F(c)~=nil or F(c+1)~=nil then break end
bo[ag(c,c+1)]=n
if b<Y-1 then
local l=am(c,2);local ce=ao(2)==1
if a<=1 then ce=false elseif a>=bg-3 then ce=true end
if not l or F(l)~=nil then break end
bo[ag(ce and c or(c+1),l)]=n
a=a+b%2-(ce and 1 or 0)end
end
end
d.stage(3)for c=1,aA do
if F(c)==nil and au(c,72,100)<=({10,27,55})[aE(c)]then
local t=au(c,91,100)aF[c]=t<=23 and 1 or t<=39 and 2 or t<=62 and 3 or t<=70 and 4 or t<=75 and 5 or t<=82 and 6 or t<=87 and 7 or 8
end
end
for n=1,bU do ai[n]={pop=0,area=0,forest=0,size=0,adj={},ids={}}end
local function fZ()local R,bv,o,cd,d_={},{},{},{},0
local cG=0
for c=1,aA do if F(c)==nil then cG=cG+1 end end
local fa={}local function e0(c,n,i)if not R[c]or i<R[c]then
d_=K(d_,i);R[c]=i;bv[c]=n
local k=o[i]or{};o[i]=k;k[#k+1]=c
end
end
for n=1,bU do
local ds,aC
for P=1,36 do
local t=ao(aA);local a,b=ba(t)if F(t)==nil and a>1 and a<bg-2 and b>1 and b<Y-2 then
local dm=aA
for P,z in ipairs(fa)do local as,at=ba(z);dm=az(dm,(a-as)^2+(b-at)^2)end
local D=dm*(60+ao(55))if dm>0 and(not aC or D>aC)then ds=t;aC=D end
end
end
if not ds then return false end
fa[n]=ds;e0(ds,n,1)end
local b0=0
while cG>0 and b0<=d_ and b0<aA*40 do
b0=b0+1;local k=o[b0]if k then
for P,c in ipairs(k)do
if not cd[c]and R[c]==b0 then
cd[c]=true;cG=cG-1;if cG%32==0 then d.pause(10)end
for s=1,6 do
local l=am(c,s)if l and not cd[l]and F(l)==nil then
local gg=B(dC(c7(c)-c7(l))/9)+(aE(l)==3 and 6 or 0)e0(l,bv[c],b0+2+gg+ao(12)+(bo[ag(c,l)]and 22 or 0))end
end
end
end
o[b0]=nil
end
end
local bz={0,0,0,0,0,0}for c=1,aA do if bv[c]then bz[bv[c]]=bz[bv[c]]+1 end end
for n=1,bU do if bz[n]<29 then return false end end
for P,J in ipairs(bL)do
local aC={0,0,0,0,0,0}for P,c in ipairs(J.cells)do
for s=1,6 do local l=am(c,s);if l and F(l)==nil and bv[l]then aC[bv[l]]=aC[bv[l]]+1 end end
end
local cI=1;for e=2,bU do if aC[e]>aC[cI]then cI=e end end
for P,c in ipairs(J.cells)do bv[c]=cI end
end
for c=1,aA do gj(c,F(c)==0 and 0 or(bv[c]or 1))end
return true
end
local ef=0
while not fZ()do ef=ef+1;if ef>100 then break end end
ai[0]={ru='Южный океан',en='South Ocean'}
local function f1(n)local i=ai[n]local e=(d.seed%6+(n-1)*5)%6+1;i.culture=e
local f=au(n,302,5);local al,cw=fA[f],fz[f]i.ru=({al..'хейм',al..'ская Лига','Аш-'..al..'ан',al..'орра',al..'овье','Тай'..al..'у'})[e]i.en=({cw..'heim',cw..' League','Ash-'..cw..'an',cw..'orra',cw..'ovia','Tai'..cw..'u'})[e]
i.grain,i.mines,i.land,i.bauxite,i.fuel,i.iron=0,0,0,nil,nil,nil
i.flag=1+(n+au(1,319,6)-2)%6;i.symbol=au(n,320,3)for c=1,aA do
if aq(c)==n and F(c)==nil then
i.land=i.land+1
if bb(c)==2 then i.grain=i.grain+1 end
if aF[c]then
i.mines=i.mines+1
if aF[c]==8 then i.bauxite=c elseif aF[c]==1 then i.iron=c elseif aF[c]==3 then i.fuel=c end
end
end
end
end
for n=1,bU do f1(n)end
d.stage(4)local function d6(f,k,bS)local C=#aG+1
local en=bS
if bS>=3 then
en=d.base>=1935 and 4 or d.base>=1925 and 3 or 2
end
aG[C]={f,k,en,targetKind=bS}return C
end
local function d8(f,k,C)
local e=ag(f,k);local aQ=aT[e]if not aQ or aG[aQ][3]<aG[C][3]then aT[e]=C end
end
local ct,cE,c3={},{},{}local function di(f,k,C)if f==k then return end
C=C or d6(f,k,(r.city(f).class>1 and r.city(k).class>1)and 3 or 2)local dK=aq(f)
local dJ={{f}}ct[f]=0;c3[1]=f;local c2=1
local cW,p=1,0
while cW>0 do
local cr=dJ[1+p%18]if not cr or#cr==0 then
p=p+1
else
local c=cr[#cr];cr[#cr]=nil;cW=cW-1
if c==k then break end
if ct[c]==p then
if c2%32==0 then d.pause(8)end
for s=1,6 do
local l=am(c,s)if l and F(l)==nil and aq(l)==dK then
local av=aT[ag(c,l)]and 1 or((aE(l)==3 and 5 or aE(l))+(bb(l)==1 and 1 or 0)+(bo[ag(c,l)]and 8 or 0))local d2=p+av
local aQ=ct[l]if not aQ or d2<aQ then
if not aQ then c2=c2+1;c3[c2]=l end
ct[l]=d2;cE[l]=c
local fb=1+d2%18
local ck=dJ[fb]or{};dJ[fb]=ck;ck[#ck+1]=l;cW=cW+1
end
end
end
end
end
end
local y=k
while cE[y]do d8(y,cE[y],C);y=cE[y]end
for e=1,c2 do local i=c3[e];ct[i]=nil;cE[i]=nil;c3[e]=nil end
end
local dB={50,10000,50000,250000,1000000,5000000,12000001}
for n=1,bU do
local i=ai[n];local ee=d.density
for h=1,ee+B(ee*0.7)+1 do
d.pause(5)local u=ao(100)local aX=h>ee and 1 or u<=38 and 2 or u<=70 and 3 or u<=92 and 4 or u<=98 and 5 or 6
if h==2 then aX=2 end
local gp=aX==6 and(4+ao(2))or K(1,aX-2+ao(2)-1)
local bN
for P=1,800 do
local t=ao(aA)if aq(t)==n and not ar(t)and F(t)==nil and not aF[t]then
local aV=true
for s=1,6 do local l=am(t,s);if l and ar(l)and aX>1 then aV=false end end
if aV then bN=t;break end
end
end
if bN and#G<250 then
local C=#G+1
local t=(d.seed+C*73)%256;local g=t%16+1
local eu=i.culture;local fg=B((h-1)/16)+1
local Z={id=C,originId=C,ru=fw[g]..fD[eu]..fF[fg],en=fv[g]..fC[eu]..fE[fg],cells={bN},country=n,}G[C]=Z;i.ids[#i.ids+1]=C;e9(bN,C,1)for D=2,gp do
local cg,dS
for P,f in ipairs(Z.cells)do
for s=1,6 do
local k=am(f,s)if k and aq(k)==n and F(k)==nil and not ar(k)and not aF[k]then
local aV=true
for S=1,6 do local z=am(k,S)and ar(am(k,S));if z and z~=C then aV=false end end
if aV then cg=k;dS=f;break end
end
end
if cg then break end
end
if cg then Z.cells[D]=cg;e9(cg,C,D);d8(dS,cg,d6(dS,cg,1))else break end
end
aX=az(aX,#Z.cells+2);if aX==6 and#Z.cells<5 then aX=5 end
Z.class=aX
Z.pop=dB[aX]+ao(dB[aX+1]-dB[aX])-1
i.pop=i.pop+Z.pop
for D,f in ipairs(Z.cells)do
ad[f]=B(Z.pop/#Z.cells)+(D<=Z.pop%#Z.cells and 1 or 0)end
if not i.cap or(aX>1 and Z.pop>G[i.cap].pop)then i.cap=C end
end
end
end
d.stage(5)r.centuries()local dc={}for c=1,aA do
if c%32==0 then d.pause(4)end
if F(c)==nil then
local f=ai[aq(c)];f.size=f.size+1;f.area=f.area+dz(c)if bb(c)==1 then f.forest=f.forest+dz(c)end
for s=1,3 do
local l=am(c,s)if l and F(l)==nil and aq(c)~=aq(l)then
local e=ag(aq(c),aq(l))local ev=aE(c)+aE(l)+(bo[ag(c,l)]and 8 or 0)if not dc[e]or dc[e][3]>ev then dc[e]={c,l,ev}end
f.adj[aq(l)]=true;ai[aq(l)].adj[aq(c)]=true
end
end
end
end
for P,i in ipairs(ai)do
for D=2,#i.ids do
local f=G[i.ids[D]].cells[1];local as,at=ba(f);local R,aC
for l=1,D-1 do
local k=G[i.ids[l]].cells[1];local aj,af=ba(k)local aJ=(as-aj)^2+(at-af)^2
if not aC or aJ<aC then R=k;aC=aJ end
end
di(f,R)if i.high>116 and D%3==0 then di(f,G[i.cap].cells[1])end
end
end
for n=1,bU do
for D=n+1,bU do
local bs=dc[ag(n,D)]if bs then
local C=d6(G[ai[n].cap].cells[1],G[ai[D].cap].cells[1],3)
d8(bs[1],bs[2],C)di(bs[1],G[r.country(bs[1]).cap].cells[1],C)di(bs[2],G[r.country(bs[2]).cap].cells[1],C)end
end
end
ct,cE,c3=nil,nil,nil
d.stage(6)r.buildIndustryAndRail()r.buildNets()
if d.restoredDelta then r.restoreDelta(d.restoredDelta)end
if d.restored11 then
for C,j in ipairs(d.restored11)do
local h=G[C]if h then h.basePop=h.pop;h.live,h.children,h.seniors=j[1],j[2],j[3]end
end
end
for P,h in ipairs(G)do
if h.futureAir and d.year>=r.airYear()then h.air=true;h.futureAir=nil end
if h.live then
for D,bN in ipairs(h.cells)do ad[bN]=B(h.live/#h.cells)+(D<=h.live%#h.cells and 1 or 0)end
end
end
if aH.mods.civic and aH.mods.civic.economy then aH.mods.civic.economy()end
d.hero=G[ao(#G)].cells[1]if r.city(d.hero).ghost then d.hero=G[ai[1].cap].cells[1]end
if dw and dw>=1 and dw<=aA then d.hero=dw end
d.sel,d.center=d.hero,d.hero
if not gn and d.Store then
local gC=d.Store.registerWorld('#'..d.seed)d.Store.offloadWorldHistory(gC,G)end
d.stage(9)r.updateRoutes()
end
function r.airYear()return(d.gv or 1)>=2 and 1925 or 1910 end
function r.cityHex(C)local h=G[C];return h and h.cells[1]end
function r.buildNets()local aA=d.totalHex
for dr=1,2 do
local a9,dl={},0
for P,h in ipairs(G)do
local cm=h.cells[1]
if dr==2 then cm=h.stop or cm end
if not a9[cm]then
dl=dl+1
local o,e={cm},1
a9[cm]=dl
while e<=#o do
local c=o[e];e=e+1
if e%16==0 then d.pause(4)end
for s=1,6 do
local l=am(c,s)if l and not a9[l]and((dr==1 and aT[ag(c,l)])or(dr==2 and bH[ag(c,l)]))then
a9[l]=dl;o[#o+1]=l
end
end
end
end
if dr==1 then h.roadNet=a9[cm]else h.railNet=h.station and a9[cm]or nil end
end
end
local bz,R={},1
for P,h in ipairs(G)do bz[h.roadNet]=(bz[h.roadNet]or 0)+1 end
for n,i in pairs(bz)do if i>(bz[R]or 0)or(i==bz[R]and n<R)then R=n end end
r.mainNet=R
end
function r.restoreDelta(gd)local gb,cX=gd:match('^([^|]*)|?(.*)$')local C=0
for ed in gb:gmatch('[^;]+')do
C=C+1
local h,e_=G[C],tonumber(ed:match('^(%d+)'))if h and e_ then h.basePop=h.basePop or h.pop;h.live=e_ end
end
for ed in(cX or''):gmatch('[^;]+')do
local bx,bS,f8,er,gF=ed:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')local j=aG[tonumber(bx or 0)]if j then
j[3],j.overload=tonumber(bS),tonumber(f8)if er~='0'then j.building,j.yearsLeft=tonumber(er),tonumber(gF)end
j.changed=true
end
end
end
function r.centuries()cQ={}local cn=(d.seed%800000+d.totalHex*7+d.profile*907+d.nations*137+d.density*83)+1
local function bA(n)cn=(cn%127773)*16807-B(cn/127773)*2836
if cn<=0 then cn=cn+2147483647 end
return 1+B(cn/2147483647*n)end
for P,i in ipairs(ai)do
i.damage=bA(13);i.bonus=0;i.boom=d.base-66;i.flu=nil
i.tech=B(110*i.mines/K(1,i.land))+bA(27)+(i.iron and 13 or 0)+(i.bauxite and 12 or 0)i.high=aO(45+i.tech+B(85*i.grain/K(1,i.land)),65,175)
end
for P,h in ipairs(G)do
h.founded=1220+bA(508);h.initial=h.pop;h.prewar=h.pop;h.preflu=h.pop
h.maxpop=h.pop;h.log={}end
local function ax(h,b,f2)h.log[#h.log+1]={b,h.pop,f2};h.maxpop=K(h.maxpop,h.pop)end
local eD=1775
for b=1775,d.base do
if(d.gv or 1)>=2 then
for P,i in ipairs(ai)do i.damage=i.damage*0.985 end
end
if b>=eD and bA(100)<=d.chance then
local e=bA(100)local b3=e<=25 and'war'or e<=43 and'jobs'or e<=58 and'mine'or e<=69 and'flu'or e<=80 and'boom'or e<=90 and'trade'or'slump'local d0=0
for P,i in ipairs(ai)do
if b3=='flu'then i.flu=b;i.damage=i.damage+bA(11)elseif b3=='boom'then i.boom=aO(b,d.base-86,d.base-7);i.bonus=i.bonus+9
elseif b3=='trade'then i.bonus=i.bonus+B(38*i.grain/K(1,i.land))+3
else i.damage=i.damage+B(55*i.mines/K(1,i.land))+4 end
end
for P,z in ipairs(G)do
if not z.ghost then
local aQ=z.pop
if b3=='flu'then z.preflu=aQ;z.pop=K(1,B(aQ*(100-bA(15))/100));d0=d0+aQ-z.pop
elseif b3=='boom'then z.pop=B(aQ*(103+bA(12))/100)elseif b3=='slump'then z.pop=K(1,B(aQ*(100-bA(8))/100))end
if aQ~=z.pop then ax(z,b,b3)end
end
end
cQ[#cQ+1]={year=b,k=b3,lost=d0}eD=b+21
end
end
for P,i in ipairs(ai)do
i.ids={};i.pop=0;i.cap=nil
i.damage=B(az(105,i.damage));i.high=az(180,i.high+i.bonus)i.inc=aO(i.high-i.damage,22,170)
i.ind=az(100,B(i.tech*i.inc/92))i.developed=(i.inc>=98 and i.ind>=60)end
for C,h in ipairs(G)do
local i=ai[h.country];i.ids[#i.ids+1]=C
if not h.ghost and(not i.cap or G[i.cap].pop<h.pop)then i.cap=C end
i.pop=i.pop+h.pop
for D,bN in ipairs(h.cells)do ad[bN]=B(h.pop/#h.cells)+(D<=h.pop%#h.cells and 1 or 0)end
end
for P,i in ipairs(ai)do
if i.developed and i.cap then
local dL=G[i.cap]if d.base>=r.airYear()then dL.air=true else dL.futureAir=true end
if i.iron then dL.factory=i.culture%2==0 and 2 or 1 end
end
end
end
function r.buildIndustryAndRail()
local aA=d.totalHex
local fe={}for P,h in ipairs(G)do
d.pause(1)local q=h.cells[1];local a,b=ba(q)h.now=({0,1,2,4,7,10})[h.class]+au(q,81,h.class==1 and 1 or 3)-1
h.before=K(0,h.now-1);h.peak=h.pop;h.year=(d.base-46)+au(q,85,33)h.items,h.inputs,h.from={},{},{}
if h.now>0 then
local R,aC
for af=K(0,b-6),az(d.rows-1,b+6)do
for aj=K(0,a-6),az(d.cols-1,a+6)do
local cb=af*d.cols+aj+1
if aF[cb]and aq(cb)==h.country and not fe[cb]then
local eC=(aj-a)^2+(af-b)^2
if not aC or eC<aC then R=cb;aC=eC end
end
end
end
if R then fe[R]=true;h.mine=R;h.main=aF[R]==8 and 31 or aF[R]end
end
end
local cZ={}for c=1,aA do
if c%32==0 then d.pause(4)end
if aF[c]and au(c,144,100)<=38 then de[c]=(aF[c]+au(c,145,7)-1)%8+1 end
if F(c)==nil and bp(c)>1 and(bb(c)==2 or(ar(c)and r.city(c).class==1))and au(c,151,100)<=28 then
bB[c]=(bp(c)==3 and cM(c)>=48)and 30 or 29
cZ[#cZ+1]=c
end
end
for P,h in ipairs(G)do
d.pause(1)local function ca(l,f9,gm)if d.tech(l)>d.base or#h.items>=h.now then return end
for P,cy in ipairs(h.items)do if cy==l then return end end
local e=#h.items+1;h.items[e]=l;h.inputs[e]=f9;h.from[e]=gm;return e
end
if h.mine then ca(h.main,nil,h.mine)end
if#cZ>0 and h.now>=2 and au(h.cells[1],131,3)==1 then
local b_=cZ[au(h.cells[1],132,#cZ)]local g=ca(bB[b_]==29 and 8 or 11,nil,b_)if g and bB[b_]==29 then local o=ca(28,g);if o then ca(9,o);ca(10,o)end end
end
for l=14,27 do ca(l)end
for l=1,10 do ca(l)end
h.now=#h.items
end
bH={}for n=1,d.nations do
local i=ai[n];local bf=G[i.cap]and G[i.cap].cells[1]if bf then
local o,bY,e={bf},{[bf]=0},1
while e<=#o do
if e%16==0 then d.pause(4)end
local c=o[e];e=e+1
for s=1,6 do
local l=am(c,s)if l and not bY[l]and aT[ag(c,l)]then o[#o+1]=l;bY[l]=c end
end
end
for C,h in ipairs(G)do
d.pause(1)if(h.country==n and h.class>1 and C~=i.cap)or(h.country>n and i.adj[h.country]and ai[h.country].cap==C)then
local y=h.cells[1]
if bY[y]then
while y~=bf do
local bG=bY[y];bH[ag(y,bG)]=true
if ar(y)then r.city(y).station=true;r.city(y).stop=y end
if ar(bG)then r.city(bG).station=true;r.city(bG).stop=bG end
y=bG
end
end
end
end
end
end
for n=1,d.nations do
local i=ai[n];i.plants=0
for P,C in ipairs(i.ids)do i.plants=i.plants+G[C].now end
i.focus=i.mines>i.grain and 2 or 1
end
end
function r.upgradeRoadsYearly()for C,j in ipairs(aG)do
local i=r.country(j[1])local z,t=r.city(j[1]),r.city(j[2])
local gz=(j.overload or 0)+(j.yearsLeft or 0)*10+j[3]*100
if z and t and not z.ghost and not t.ghost and(i.reserve or 0)>50000 then
if j.building then
j.yearsLeft=(j.yearsLeft or 1)-1
if j.yearsLeft<=0 then j[3]=j.building;j.building=nil;d.layerKey=nil end
elseif j[3]==2 and d.year>=1925 and(z.pop+t.pop)>45000 then
j.overload=(j.overload or 0)+1
if j.overload>=2 then j.building=3;j.yearsLeft=1;j.overload=0 end
elseif j[3]==3 and d.year>=1935 and i.developed and z.class>=3 and t.class>=3 then
j.overload=(j.overload or 0)+1
if j.overload>=2 then j.building=4;j.yearsLeft=3;j.overload=0 end
end
end
if(j.overload or 0)+(j.yearsLeft or 0)*10+j[3]*100~=gz then j.changed=true end
end
end
local fB={{2047,1022,508,248,112,112,248,508,1022},{1022,1795,1277,1493,1493,1501,1217,1279,768,510},{112,504,1020,1018,2041,2047,2047,1022,508},{16,56,124,254,511,254,124,56,16},
{248,508,1022,2047,1365,762,372,168,32},{508,1022,771,891,891,891,771,1022,508},{112,248,508,1022,2047,1795,1915,1795,2047},{28,62,127,957,2046,1787,2047,991,462},{112,248,886,1795,1025,1795,1022,376,112,32},{32,112,248,508,1022,2047,1987,1022,508,248},
{112,248,508,1022,2047,508,1022,2047,112,112},{32,178,250,32,438,254,32,438,254,32,32},{0,124,766,2047,2039,2047,766,124,0},{0,12,62,126,252,504,1008,2046,2047},{16,48,120,120,252,510,1023,1023,510,252},{32,112,112,248,2047,2047,112,112,508,216},
{1022,2047,1795,1795,2047,1911,2047,1022,396,774},}local function ge(c)if aF and aF[c]then return aF[c]end
local aR=F(c)if aR and aR~=0 and au(c,47,100)<=2 then return 15 end
if bB and bB[c]then return bB[c]-20 end
if aR~=nil then return 13 end
if not ar(c)then
local dG=bb(c)if dG==1 then return 11
elseif dG==2 and au(c,11,6)<=4 then return 12
elseif dG==4 then return 14 end
end
return nil
end
function r.drawMiniIcon(c,ak,M)if not a3 or not a3[c]then return end
local h=r.city(c)d.pic(F(c)~=nil and'sea'or h and(h.class==1 and'hut'or'place')or aE(c)==3 and'peak'or'pine',ak,M)
end
local cL={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}local dk
function r.drawMan(a,b,a6,v)v=v or 1
if not dk then
local Y={}for e=1,#cL do Y[e]={};for l=1,#cL[e],2 do Y[e][l]=cL[e][l];Y[e][l+1]=cL[e][l+1]-cL[e][l]+1 end end
dk=d.mergeRuns(Y)end
for e=1,#dk do local j=dk[e];a6(a+j[1]*v,b+j[2]*v,j[3]*v,j[4]*v)end
end
local function fS(a,b,f7)if d.follow then return end
local T=f7 and(b-22)or b
d.cut(a-13,T-21,27,30)d.ink(a-11,T-19,23,23)
for e=0,8 do
local p=K(1,11-B(e*1.3))d.cut(a-p-2,T+4+e,2*p+5,1)d.ink(a-p,T+4+e,2*p+1,1)end
r.drawMan(a,T-15,d.cut)end
local c8,cp=735,56
local ff=false
local W=0
local function N(m)if#m<4 then return end
W=W+1
if d.g.polyline then d.g:polyline(m)
else for e=1,#m-3,2 do d.g:line(m[e],m[e+1],m[e+2],m[e+3])end end
end
local function bD(a,b,p,q)W=W+1;d.ink(a,b,p,q)end
local function fO(Q,O,_,aa)local c0,c1,aU,aZ=0,1,_-Q,aa-O
for v=1,4 do
local g=v==1 and-aU or v==2 and aU or v==3 and-aZ or aZ
local o=v==1 and Q or v==2 and 479-Q or v==3 and O or 575-O
if g==0 then if o<0 then return nil end
else
local j=o/g
if g<0 then if j>c1 then return nil elseif j>c0 then c0=j end
else if j<c0 then return nil elseif j<c1 then c1=j end end
end
end
return A(Q+c0*aU),A(O+c0*aZ),A(Q+c1*aU),A(O+c1*aZ)
end
local function a_()return{id={},x={},y={},nb={},n=0}end
local function fi(ah,a,b)local aB=a*1024+b
local t=ah.id[aB]if not t then t=ah.n+1;ah.n=t;ah.id[aB]=t;ah.x[t],ah.y[t],ah.nb[t]=a,b,{}end
return t
end
local function ac(ah,Q,O,_,aa)
Q,O,_,aa=fO(Q,O,_,aa)if not Q or(Q==_ and O==aa)then return end
local f,k=fi(ah,Q,O),fi(ah,_,aa)local bF=ah.nb[f]for e=1,#bF do if bF[e]==k then return end end
local bj=ah.nb[k]bF[#bF+1]=k;bj[#bj+1]=f
end
local function cV(ah,m)for e=1,#m-3,2 do ac(ah,m[e],m[e+1],m[e+2],m[e+3])end end
local function aY(ah)local fh,E={},{}local function a6(t)if#E>=cp*2 then
local a,b=E[#E-1],E[#E]N(E);E={a,b}end
E[#E+1]=ah.x[t];E[#E+1]=ah.y[t]end
local function bO(t)local J=ah.nb[t]for e=1,#J do
local p=J[e]local S=t<p and t*8192+p or p*8192+t
if not fh[S]then return p,S end
end
end
local function fk(v)local ap={v}E={};a6(v)while#ap>0 do
local t=ap[#ap]local p,S=bO(t)if p then fh[S]=true;ap[#ap+1]=p;a6(p)else
local e=#ap-1
while e>0 and not bO(ap[e])do e=e-1 end
if e==0 then break end
if#ap-e<=24 then for l=#ap-1,e,-1 do a6(ap[l])end
else N(E);E={};a6(ap[e])end
for l=#ap,e+1,-1 do ap[l]=nil end
end
end
N(E);E={}end
for t=1,ah.n do if#ah.nb[t]==1 and bO(t)then fk(t)end end
for t=1,ah.n do while bO(t)do fk(t)end end
end
local function ea(a,b,Y)local m,V={},false
for e=1,#Y do
local f,k=a+Y[e][1],a+Y[e][2]if V then f,k=k,f end
V=not V
local n=#m
m[n+1],m[n+2],m[n+3],m[n+4]=f,b+e-1,k,b+e-1
if#m>=cp*2 then N(m);m={k,b+e-1}end
end
N(m)end
local function cf()return{id={},x={},y={},nb={},n=0}end
local function e4(j,a,b)a,b=A(a),A(b)local aB=(a+2048)*8192+b+2048
local t=j.id[aB]if not t then t=j.n+1;j.n=t;j.id[aB]=t;j.x[t],j.y[t],j.nb[t]=a,b,{}end
return t
end
local function ci(j,Q,O,_,aa)local f,k=e4(j,Q,O),e4(j,_,aa)
if f==k then return end
local bF=j.nb[f]for e=1,#bF do if bF[e]==k then return end end
bF[#bF+1]=k;j.nb[k][#j.nb[k]+1]=f
end
local function cj(j,a6,ej,c_)c_=c_ or 3
for t=1,j.n do
local bj,a,b=j.nb[t],j.x[t],j.y[t]if#bj==2 then
local as,at=(a+j.x[bj[1]])/2,(b+j.y[bj[1]])/2
local aj,af=(a+j.x[bj[2]])/2,(b+j.y[bj[2]])/2
local bt,bu=as,at
for e=1,c_ do
local h=e/c_
local ab=(1-h)*(1-h)*as+2*h*(1-h)*a+h*h*aj
local T=(1-h)*(1-h)*at+2*h*(1-h)*b+h*h*af
if e<c_ and ej>0 then
local q=(a*31+b*17+e*53)%7-3
ab,T=ab+q*ej/3,T+((q*5)%7-3)*ej/3
end
a6(bt,bu,ab,T);bt,bu=ab,T
end
else
for e=1,#bj do a6((a+j.x[bj[e]])/2,(b+j.y[bj[e]])/2,a,b)end
end
end
end
local function eE(m,a,b,q)local p=A(q*0.42)local n=#m
local function g(f,k)m[n+1],m[n+2]=f,k;n=n+2 end
g(a-p,b-3);g(a-A(p*0.35),b-3-B(q/3));g(a-A(p*0.72),b-3-B(q/3))
g(a-A(p*0.2),b-3-B(q*0.66));g(a-A(p*0.45),b-3-B(q*0.66));g(a,b-3-q)local V=false
for I=2,q,2 do
local gq=I<=q/3 and I/(q/3)*0.45 or I<=q*0.67 and 0.2+(I-q/3)/(q/3)*0.52 or 0.35+(I-q*0.67)/(q/3)*0.65
local f,k=a,a+A(p*gq)if V then f,k=k,f end
V=not V
g(f,b-3-q+I);g(k,b-3-q+I)end
g(a,b-3);g(a,b)end
local function eW(m,a,b,v)local n=#m
local function g(f,k)m[n+1],m[n+2]=a+A(f*v),b+A(k*v);n=n+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)
g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)end
local function bK(aw)local e=1
if ff and#aw>4 then for l=#aw,1,-1 do if l%3==2 then table.remove(aw,l)end end end
while e<=#aw do
local h,n=aw[e],aw[e+1]local m={}local eY=n and not(h[4]and n[4])and dC(n[1]-h[1])<=24 and dC(n[2]-h[2])<=5
for l=e,eY and e+1 or e do
local z=aw[l]if z[4]then eW(m,z[1],z[2],z[3]/15)else eE(m,z[1],z[2],z[3])end
end
if#m<=cp*2 then N(m);e=e+(eY and 2 or 1)else
m={}if h[4]then eW(m,h[1],h[2],h[3]/15)else eE(m,h[1],h[2],h[3])end
N(m);e=e+1
end
end
end
local function bE(c,a,b,j,ei,ek,dh)local function l(e,n)return au(c,930+e+j,n)-1 end
local m={a-ei,b+j}for e=3,1,-1 do m[#m+1]=a-A(ei*e/4)+l(e,5)-2;m[#m+1]=b+A(j*e/4)-l(e+4,4)end
m[#m+1]=a;m[#m+1]=b
local function bs(I)return a+(I-b)*ek/j end
for e=1,4 do
local I=b+A(j*e/4)-(e<4 and l(e+8,4)or 0)local co=A(bs(I))+(e<4 and l(e+12,4)-1 or 0)if dh and co>dh(I)then break end
m[#m+1]=co;m[#m+1]=I
end
N(m)m={}local V=false
local bm=a
for e=0,j-5,3 do
if e%9==6 then bm=bm-2 elseif e>0 then bm=bm+(e%2==0 and 1 or 2)end
bm=K(a-2,az(bm,bs(b+e)-1))local ay=e<j*0.35 and j*0.62 or(j-e)*(0.55+l(e,5)/10)local cy,cz=bm,b+e
while cz-b-e<ay and cz<b+j and not(dh and cy+ek/j*2>dh(cz+2))do cz=cz+2;cy=cy+ek/j*1.7 end
local f,k,i,s=bm,b+e,cy,cz
if V then f,k,i,s=i,s,f,k end
V=not V
local n=#m
m[n+1],m[n+2],m[n+3],m[n+4]=A(f),A(k),A(i),A(s)end
if#m>cp*2 then for e=#m,cp*2+1,-1 do m[e]=nil end end
N(m)if j>26 then
local aD,a1=a-A(ei*0.45),b+A(j*0.55)
N({a-3,b+A(j*0.2),a-5,b+A(j*0.38),aD+3,a1-2,aD+2,a1+A(j*0.2),aD-3,b+A(j*0.9),aD+2,a1+A(j*0.2),aD+5,b+A(j*0.86),aD+3,a1-2})end
end
local function gL(a,b,cS,av,fK)local m,eg={},false
for f=-cS,cS,av do m[#m+1]=a+f;m[#m+1]=b+(eg and-fK or 0);eg=not eg end
N(m)end
local function ae(a,b,m)local E={}for e=1,#m,2 do E[e]=a+m[e];E[e+1]=b+m[e+1]end
N(E)end
local function bP(a,b,p,q)local m={}for e=0,8 do
local h=e/8
m[#m+1]=a-p+A(2*p*h);m[#m+1]=b-A(q*math.sin(3.14*h)*(1.12-0.24*h))
end
for e=7,3,-1 do
local h=e/8
local ak,M=a-p+2*p*h,b-q*math.sin(3.14*h)*(1.12-0.24*h)local J=q*(0.25+0.09*(e%3)+0.05*e)local n=#m
m[n+1],m[n+2],m[n+3],m[n+4],m[n+5],m[n+6]=A(ak),A(M),A(ak+3),A(M+J),A(ak),A(M)
end
N(m)end
local function eq(a,b,e)local Y=fB[e]if not Y then return end
local ah=a_()local function bk(j,i)local t=Y[j];return t and i>=0 and(t>>i)&1==1 end
for j=1,#Y do
for i=0,10 do
if bk(j,i)then
local ab,T=a+i-5,b+j-6
if bk(j,i+1)then ac(ah,ab,T,ab+1,T)end
if bk(j+1,i)then ac(ah,ab,T,ab,T+1)end
end
end
end
aY(ah)end
local a2={}function a2.house(a,b,p,q,j,cI)W=W+1;d.cut(a,b-q,p,q)local m,V={},false
for e=0,j do
local eM=A(e*0.8)local f,k=a-2+eM,a+p+1-eM
if V then f,k=k,f end
V=not V
local n=#m
m[n+1],m[n+2],m[n+3],m[n+4]=f,b-q-e,k,b-q-e
end
N(m)local dy=b-B(q*0.55)N({a,b-q,a,b,a+p-1,b,a+p-1,b-q})for e=1,cI or 1 do bD(a+A(p*e/((cI or 1)+1))-1,dy-1,2,3)end
end
function a2.block(a,b,p,q,fW)W=W+1;d.cut(a,b-q,p,q)
N({a,b,a,b-q,a+p-1,b-q,a+p-1,b,a,b})N({a-1,b-q-1,a+p,b-q-1,a+p,b-q-2,a-1,b-q-2})local m,V={},false
for co=a+p-4,a+p-2 do
local f,k=b-q,b
if V then f,k=k,f end
V=not V
m[#m+1]=co;m[#m+1]=f;m[#m+1]=co;m[#m+1]=k
end
N(m)
for I=b-q+4,b-4,5 do
local aM={}for co=a+3,a+p-7,4 do
aM[#aM+1]={co,I}end
if#aM>0 then
local bX={}for e=1,#aM do
local f,k=aM[e][1],aM[e][2]for P,t in ipairs({f,k,f,k+2,f,k})do bX[#bX+1]=t end
end
if#aM==1 then N(bX)else N({aM[1][1],I,aM[#aM][1]+1,I,aM[#aM][1]+1,I+1,aM[1][1],I+1})end
end
end
if fW then N({a+B(p/2),b-q,a+B(p/2),b-q-10,a+B(p/2)+8,b-q-8,a+B(p/2),b-q-6})end
end
function a2.church(a,b,p,q)W=W+1;d.cut(a,b-q,p,q)N({a,b,a,b-q,a+p,b-q,a+p,b,a,b})local Y={}for e=0,q-1 do local o=B(e*(p/2+1)/q);Y[#Y+1]={-o,o}end
ea(a+B(p/2),b-2*q,Y)N({a+B(p/2),b-2*q,a+B(p/2),b-2*q-6,a+B(p/2),b-2*q-4,a+B(p/2)-2,b-2*q-4,a+B(p/2)+2,b-2*q-4})bD(a+B(p/2)-1,b-q+3,2,4)end
function a2.plant(a,b,n,q,go)local p=n*10
W=W+1;d.cut(a,b-q,p,q)local m={a,b,a,b-q}
for e=0,n-1 do
local f=a+e*10
for P,t in ipairs({f,b-q-6,f+10,b-q})do m[#m+1]=t end
end
m[#m+1]=a+p;m[#m+1]=b;m[#m+1]=a;m[#m+1]=b
N(m)for e=0,n-1 do
local f=a+e*10
N({f+1,b-q,f+1,b-q-5,f+3,b-q,f+3,b-q-4,f+5,b-q})end
N({a+3,b-5,a+p-3,b-5,a+p-3,b-3,a+3,b-3})
bD(a+p-7,b-q-17,4,17)if go then N({a+p-5,b-q-19,a+p-2,b-q-22,a+p+2,b-q-21,a+p+4,b-q-24,a+p+9,b-q-23,a+p+12,b-q-26,a+p+18,b-q-25,a+p+11,b-q-24,a+p+8,b-q-21,a+p+3,b-q-20,a+p,b-q-19,a+p-4,b-q-18})end
end
a2.stroke,a2.solid,a2.ink,a2.at,a2.trees,a2.hill=N,ea,bD,ae,bK,bP
r.Art=a2
local fI={v1={39,42,'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.'},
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
}local function gs(f5,a,b)local s=fI[f5]local function cC(k)return k-(k>92 and 41 or 40)end
for e=1,#s[4],4 do
local g,o,p,q=s[4]:byte(e,e+3)local J=a+cC(g)-s[1]local j=az(480,J+cC(p));J=K(0,J)if j>J then W=W+1;d.cut(J,b+cC(o)-s[2],j-J,cC(q))end
end
for p in s[3]:gmatch('%S+')do
local h={p:byte(1,-1)}for e=1,#h,2 do h[e],h[e+1]=aO(cC(h[e])-s[1]+a,0,479),cC(h[e+1])-s[2]+b end
N(h)end
end
local function gr(c,h)if h.ghost then return'gh'end
local eZ,j=h.now>0 and b8(c)==1,au(c,77,6)if h.class==1 then return'v'..(j%3+1)end
if h.class==2 then return eZ and't3'or't'..(j%2+1)end
if r.country(c).cap==ar(c)and b8(c)==1 then return'c4'end
return eZ and j>2 and'c3'or'c'..(j%2+1)end
local function eB(c,a,b,h)if not d.mapLite then gs(gr(c,h),a,b);return end
if h.ghost then ae(a,b,{-8,6,-8,-4,-3,0,0,-7,4,-1,8,-5,8,6,-8,6});return end
d.pic(h.class==1 and'hut'or'place',a,b);W=W+20
end
local function fT(c,a,b,cs)local aR=F(c)local function j(e,n)return au(c,900+e,n)-1 end
if aR==0 then
local f,k=j(1,24)-12,j(2,16)-8
ae(a+f,b-14+k,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});ae(a-f,b+12+k,{-8,1,-4,-1,0,1,4,-1,8,1})
if au(c,71,30)==1 then
ae(a,b-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})ae(a,b-4,{-9,6,10,6,9,8,-8,8})end
return
elseif aR then
for e=-2,2 do local J=24-math.abs(e)*5+j(e+5,6);ae(a+j(e+9,8)-4,b+e*8,{-J,0,J,0})end
if dZ(c)then ae(a,b,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local cF,bq=aE(c),bb(c)local dN=bp(c)==1
if cs then
if cF==3 then bE(c,a-20,b-30,20,13,13);bE(c,a+21,b+4,19,13,13)elseif bq==1 then
bK({{a-27,b-8,14,not dN and j(1,3)==0},{a-14,b-19,14},{a+14,b-18,15},{a+27,b-8,13,not dN and j(2,3)==0},{a-24,b+22,14},{a+23,b+23,14}})
elseif cF==2 then bP(a-18,b-12,13,9);bP(a+18,b+20,13,8)elseif bq==2 then ae(a,b,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});ae(a,b,{10,22,26,13,30,16,14,25,10,22})elseif bq==3 then bK({{a-20,b-12,13,true},{a+22,b+22,13,true}})end
return
end
if cF==3 then
local aJ=j(3,3)if aJ==0 then
local aP,aK=a+18,b-8
bE(c,a-9,b-38,48,24,25,function(I)return I<aK and 999 or aP-(I-aK)*15/30 end)bE(c,aP,aK,30,15,17)elseif aJ==1 then
local aP,aK=a-14,b-14
bE(c,aP,aK,36,20,20)bE(c,a+14,b-34,30,13,18)
N({a+8,b+4,a+14,b-2,a+20,b+5,a+28,b+14,a+20,b+7,a+23,b+14,a+16,b+3,a+17,b+12})else
bE(c,a,b-40,34,18,20)bE(c,a-19,b-2,26,15,14);bE(c,a+18,b,25,14,15)end
if bq==1 then bK({{a-6,b+29,12},{a+5,b+33,12},{a+30,b+22,11}})end
elseif bq==1 then
local aw={}local Y=cF==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}if cF==2 then bP(a-12,b-20,18,12);bP(a+17,b-16,15,10)end
for o,dv in ipairs(Y)do
for e=1,dv[2]do
local gu=a+(e-(dv[2]+1)/2)*dv[3]+(o%2==0 and 4 or-4)+j(o*7+e,5)-2
aw[#aw+1]={A(gu),b+dv[1]+j(o*5+e,5)-2,13+j(o*3+e,4),not dN and j(o*11+e,4)==0}end
end
bK(aw)elseif cF==2 then
bP(a+4,b-12,22,13);bP(a-16,b+8,19,12);bP(a+18,b+12,18,11)
if bq==3 then bK({{a-4,b+27,12,true},{a-28,b-8,12,true}})elseif bq==2 then ae(a,b,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif bq==2 then
local function dq(bw,dn,p,q,cP,av)local m,V={},false
local function o(z,t)return A(a+bw+z+t*0.45),A(b+dn+t-z*0.22)end
local function g(z,t)local f,k=o(z,t);m[#m+1]=f;m[#m+1]=k end
g(0,0);g(p,0);g(p,q);g(0,q);g(0,0)for e=av,(cP and p or q)-1,av do
local f,k=cP and e or 0,cP and 0 or e
local i,s=cP and e or p,cP and q or e
if V then f,k,i,s=i,s,f,k end
V=not V
g(f,k);g(i,s)
end
N(m)end
local aJ=j(4,2)==0
dq(-34,-12,26,17,aJ,4);dq(-4,-20,30,18,not aJ,3);dq(-24,10,22,17,not aJ,99);dq(3,3,25,18,aJ,5)if j(5,3)==0 then a2.house(a-18,b+20,10,6,5)else bK({{a-14,b+24,12,true},{a-33,b+8,11,true}})end
elseif bq==3 then
for e=0,4 do ae(a+({-24,4,24,-10,15})[e+1]+j(e,7)-3,b+({-10,-20,-6,12,18})[e+1]+j(e+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if j(8,3)>0 then bK({{a-18,b+26,13,true},{a+3,b+2,14,true}})end
elseif bq==4 then
for e=0,2 do
local aU,aZ=a+({-8,8,-10})[e+1],b+({-16,2,20})[e+1]
ae(aU,aZ,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for e=0,3 do
local aU,aZ,v=a+({-18,12,-6,22})[e+1],b+({-6,-14,20,14})[e+1],1+j(e+3,2)*0.3
local m={}for P,t in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do m[#m+1]=A(t*v)end
ae(aU,aZ,m)end
end
end
local function dY(aw,a,b,Z)local E={}if Z then
for e=1,#aw do local f,k=aw[e][1],aw[e][2];E[e]={{f,k},{f+(a-f)*0.3,k+(b-k)*0.3}}end
return E
end
local function fN(g,o)local m={}for e=0,4 do
local h=e/4
m[e+1]={(1-h)^2*g[1]+2*h*(1-h)*a+h*h*o[1],(1-h)^2*g[2]+2*h*(1-h)*b+h*h*o[2]}
end
return m
end
if#aw==1 then return{{aw[1],{a,b}}}end
E[1]=fN(aw[1],aw[2])local f4=E[1][3]for e=3,#aw do E[e-1]={aw[e],f4}end
return E
end
local function cD(m,aL)local E={}for e=1,#m do
local f,k=m[K(1,e-1)],m[az(#m,e+1)]
local b1,b2=k[1]-f[1],k[2]-f[2]local ay=K(0.1,(b1*b1+b2*b2)^0.5)E[#E+1]=m[e][1]-b2/ay*aL;E[#E+1]=m[e][2]+b1/ay*aL
end
return E
end
local function db(m,eF,fY)local ce=eF/2
for e=1,#m-1 do
local as,at,aj,af=m[e][1],m[e][2],m[e+1][1],m[e+1][2]
local ay=((aj-as)^2+(af-at)^2)^0.5
local s=ce
while s<ay do
local h=s/ay
fY(as+(aj-as)*h,at+(af-at)*h,-(af-at)/ay,(aj-as)/ay)s=s+eF
end
ce=s-ay
end
end
local function ez()local bC,cH,a8,bI,a5,eh=a_(),a_(),a_(),a_(),a_(),a_()
local e3,e1,e2,cl=cf(),cf(),cf(),{}local a9,cs={},{}local function ec(ah)return function(f,k,i,s)ac(ah,f,k,i,s)end end
for e=1,aI do
local ax=br[e]local a,b,c=ax&0x1FF,(ax>>9)&0x3FF,(ax>>19)&0xFFF
local bJ,du,dx,eI={},{},{},nil
for s=1,6 do
local l,S=am(c,s),s%6+1
local aB=l and ag(c,l)local Q,O,_,aa=a+bd[s],b+be[s],a+bd[S],b+be[S]if F(c)~=0 then
local b1,b2=(_-Q)/46,(aa-O)/46
ac(bC,Q,O,Q+b1*4,O+b2*4);ac(bC,_,aa,_-b1*4,aa-b2*4)end
if l and not a9[aB]then
a9[aB]=true
if bo[aB]then ci(e3,Q,O,_,aa)end
if(F(c)==nil)~=(F(l)==nil)then
ci(e1,Q,O,_,aa)local fm,dy=a,b
if F(c)==nil then fm,dy=a+bd[s]+bd[S],b+be[s]+be[S]end
for o=1,2 do
local ab,T=o==1 and Q or _,o==1 and O or aa
local eQ=(ab+2048)*8192+T+2048
local v=cl[eQ]or{0,0,ab,T};cl[eQ]=v
v[1],v[2]=v[1]+(fm-ab)/46,v[2]+(dy-T)/46
end
cl[#cl+1]={Q,O,_,aa}elseif aq(c)~=aq(l)and F(c)==nil and F(l)==nil then ci(e2,Q,O,_,aa)end
end
if l then
local bx,eN=d.on[2]and aT[aB],d.on[3]and bH[aB]
local aP,aK=(Q+_)/2,(O+aa)/2
if bx then
if aG[bx].building or d.quality(bx)==6 then dx[#dx+1]={aP,aK}else bJ[#bJ+1]={aP,aK};if aG[bx][3]>=3 then eI=true end end
end
if eN then du[#du+1]={aP,aK}end
if bx or eN then cs[c]=true end
end
end
local Z=d.on[1]and ar(c)
if#dx>0 then
for P,g in ipairs(dY(dx,a,b,Z))do
db(g,8,function(f,k,bV,bW)ac(a8,f-bW*2,k+bV*2,f+bW*2,k-bV*2)end)end
end
if#bJ>0 then
for P,g in ipairs(dY(bJ,a,b,Z))do
if d.mapLite then cV(a8,cD(g,0));cV(a8,cD(g,1))else cV(a8,cD(g,2.5));cV(a8,cD(g,-2.5))end
if eI and not d.mapLite then cV(a8,cD(g,0))end
end
end
if#du>0 then
for P,g in ipairs(dY(du,a,b,Z))do
local aL=#bJ>0 and 8 or 0
local cA
local bZ={}local o=cD(g,aL)for q=1,#o,2 do bZ[#bZ+1]={o[q],o[q+1]}end
cA=bZ[1]db(bZ,6,function(f,k,bV,bW)
ac(bI,cA[1],cA[2],f,k);ac(bI,f,k,f+bV*3,k+bW*3);ac(bI,f,k,f-bV*3,k-bW*3)cA={f,k}end)ac(bI,cA[1],cA[2],bZ[#bZ][1],bZ[#bZ][2])end
end
end
cj(e3,function(f,k,i,s)ac(cH,f-1,k-1,i-1,s-1);ac(cH,f+1,k+1,i+1,s+1)end,3)
cj(e1,function(f,k,i,s)ac(a5,f,k,i,s);ac(a5,f,k+1,i,s+1)end,2.5)cj(e2,function(f,k,i,s)local bV,bW=(s-k)*0.12,(f-i)*0.12
ac(bC,f,k,f+(i-f)*0.6,k+(s-k)*0.6);ac(bC,f+bV,k+bW,f+(i-f)*0.6+bV,k+(s-k)*0.6+bW)end,0)for o=5,d.mapLite and 0 or 15,5 do
local j=cf()for P,v in ipairs(cl)do
local f,k=cl[(v[1]+2048)*8192+v[2]+2048],cl[(v[3]+2048)*8192+v[4]+2048]local eR,eT=K(0.3,(f[1]^2+f[2]^2)^0.5),K(0.3,(k[1]^2+k[2]^2)^0.5)ci(j,f[3]+f[1]/eR*o,f[4]+f[2]/eR*o,k[3]+k[1]/eT*o,k[4]+k[2]/eT*o)
end
cj(j,o==15 and function(f,k,i,s)if B(f+k)%3>0 then ac(eh,f,k,i,s)end end or ec(eh),1)end
aY(a5);aY(cH);aY(a8);aY(bI);aY(bC);aY(eh)local bh,bQ,eJ
for e=1,aI do
local ax=br[e]local a,b,c=ax&0x1FF,(ax>>9)&0x3FF,(ax>>19)&0xFFF
local h=d.on[1]and r.city(c)if h and a>=26 and a<=453 and c~=d.hero then eB(c,a,b,h)end
if h and c==d.hero then eB(c,a,b,h)end
if d.Great and a>=34 and a<=445 then d.Great.mark(c,a,b,ae)end
if h and b8(c)==1 and a>=26 and a<=440 and d.Town and d.person and#d.Town.tags(ar(c))>0 then
W=W+1;d.cut(a+19,b-37,17,20);bD(a+21,b-36,2,20);bD(a+23,b-36,11,8)end
if c==d.sel then
for o=0.94,0.84,-0.05 do
local m={}for s=1,7 do local S=(s-1)%6+1;m[#m+1]=aO(A(a+bd[S]*o),0,479);m[#m+1]=A(b+be[S]*o)end
N(m)end
end
if c==d.hero then bh,bQ,eJ=a,b,h end
for s=1,6 do
local l=am(c,s)if l and c<l and c4[ag(c,l)]then
local b1,b2=bd[s]+bd[s%6+1],be[s]+be[s%6+1]for q=1,3 do
local ab,T=A(a+b1*q/4),A(b+b2*q/4)if ab>3 and ab<476 then bD(ab-2,T-2,5,5)end
end
end
end
end
local gf=((d.follow and 540 or c8)-W)/K(1,aI)
ff=gf<10
local eO=1
for P,o in ipairs({17,19,23})do if aI%o~=0 then eO=o;break end end
for n=1,aI do
if W>=(d.follow and 540 or c8)then break end
local e=(n*eO)%aI+1
local ax=br[e]local a,b,c=ax&0x1FF,(ax>>9)&0x3FF,(ax>>19)&0xFFF
local Z=d.on[1]and ar(c)
if a>=34 and a<=445 then
local d7=d.on[4]and ge(c)if d7 then
local aj,af=Z and a-24 or a,Z and b+18 or b
eq(aj,af,d7)if de and de[c]then ae(aj+10,af,{-3,0,3,0,0,0,0,-3,0,3})end
if dQ and dQ[c]then ae(aj,af,{-9,8,9,-8})end
elseif d.on[5]and not Z and c~=d.hero and d.mapLite then
local bw=cs[c]and 20 or 0
if F(c)==0 then if c%3==0 then ae(a,b,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif F(c)then ae(a,b,{-14,0,14,0})elseif aE(c)==3 then ae(a-bw,b-bw/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})elseif bb(c)==1 then bK({{a-bw-6,b+8,13},{a-bw+7,b+9,12}})
elseif aE(c)==2 then ae(a-bw,b+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
elseif d.on[5]and not Z and c~=d.hero and not(d.Great and d.Great.busy(c))then
fT(c,a,b,cs[c])end
if Z and d.on[3]and G[Z]and G[Z].stop==c and not G[Z].ghost and not d7 then eq(a+25,b+20,17)end
if d.on[7]and d.on[2]and cs[c]and not Z and c~=d.hero then
local R
for s=1,6 do
local l=am(c,s);local bJ=l and aT[ag(c,l)]if bJ and(not R or aG[bJ][3]>aG[R][3])then R=bJ end
end
if R then W=W+3;d.cut(a-26,b-11,53,23);d.box(a-26,b-11,53,23);d.text(a-25,b-9,r.roadname(R),51,16,true)end
end
if d.on[6]then
local eK=d.heat(c)if eK<=0 then ae(a+20,b-20,{-6,0,6,0,0,0,-3,-5,3,5,0,0,3,-5,-3,5})elseif eK<25 then ae(a+20,b-20,{-8,3,-8,-1,-4,-2,-2,-6,3,-6,5,-2,8,-1,8,3,-8,3})else ae(a+20,b-20,{-3,-3,3,-3,3,3,-3,3,-3,-3,-6,-6,-3,-3,3,-3,6,-6,3,-3,3,3,6,6,3,3,-3,3,-6,6})end
end
end
end
if bh and bh>16 and bh<463 then fS(bh,bQ,eJ)end
end
local function eA()local aD,a1=460/d.cols,452/d.rows
local dM,dI,cH,a8,bI,eS=a_(),a_(),a_(),a_(),a_(),a_()local e6,e5,cY=cf(),cf(),cf()
local function d4(c)local f,k=ba(c);return 10.001+(f+0.25+k%2*0.5)*aD,110.001+(k+0.5)*a1 end
for c=1,d.totalHex do
local a,b=d4(c)local aR=F(c)for s=1,3 do
local l,S=am(c,s),s%6+1
if l then
local aB=ag(c,l)local Q,O,_,aa=a+bd[s]*aD/80,b+be[s]*a1/69,a+bd[S]*aD/80,b+be[S]*a1/69
local c5=F(l)if(aR==nil)~=(c5==nil)then ci(e6,Q,O,_,aa)elseif aq(c)~=aq(l)and aR==nil and c5==nil then ci(e5,Q,O,_,aa)end
if bo[aB]then ci(cY,Q,O,_,aa)end
local a7,bl=a+(bd[s]+bd[S])*aD/80,b+(be[s]+be[S])*a1/69
if d.on[2]and aT[aB]and d.quality(aT[aB])~=6 then
ac(a8,a,b,a7,bl);ac(a8,a,b,a,b+1);ac(a8,a,b+1,a7,bl+1)end
if d.on[3]and bH[aB]then
ac(bI,a+2,b+3,a7+2,bl+3)local aP,aK=(a+a7)/2+2,(b+bl)/2+3
if d.totalHex<=1200 then ac(bI,aP,aK,aP-(bl-b)*0.2,aK+(a7-a)*0.2)end
end
end
end
if aR and aR~=0 then ac(eS,a-aD/3,b,a+aD/3,b)end
end
local ap=d.totalHex>1200 and 2 or 3
cj(e6,function(f,k,i,s)ac(dM,f,k,i,s);ac(dM,f,k+1,i,s+1)end,1,ap)cj(cY,function(f,k,i,s)ac(cH,f,k,i,s)end,1,ap)local dO=0
cj(e5,function(f,k,i,s)dO=dO+1;if dO%3>0 then ac(dI,f,k,i,s);ac(dI,f+1,k,i+1,s)end end,0,2)
aY(dM);aY(a8);aY(dI);aY(cH);aY(eS);aY(bI)for e=1,aI do
local ax=br[e]local a,b,c=ax&0x1FF,(ax>>9)&0x3FF,(ax>>19)&0xFFF
if d.on[1]and ar(c)and b8(c)==1 then
local aW=r.city(c).class>=3
bD(a-(aW and 3 or 2),b-(aW and 3 or 2),aW and 7 or 5,aW and 7 or 5)
if r.country(c).cap==ar(c)then W=W+1;d.box(a-6,b-6,13,13)end
end
for s=1,3 do local l=am(c,s);if l and c4[ag(c,l)]then bD(a-1,b-1,4,4)end end
if c==d.hero then d.cut(a-10,b-27,21,22);d.ink(a-9,b-26,19,18);r.drawMan(a,b-24,d.cut);ea(a,b-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
if c==d.sel then W=W+1;d.box(a-8,b-8,17,17)end
end
for k=1,d.rows-1,2 do
local m={}for f=0,d.cols do
local c=f<d.cols and 1+f+k*d.cols
if c and F(c)==0 and W<c8 then
local a,b=d4(c)local n=#m
m[n+1],m[n+2],m[n+3],m[n+4]=A(a-aD*0.25),A(b+1),A(a+aD*0.25),A(b-1)
if#m>=cp*2 then N(m);m={}end
else N(m);m={}end
end
end
if d.on[5]then
local fU=K(1,B(d.totalHex/700))for n=1,d.totalHex do
if W>=(d.follow and 540 or c8)then break end
local c=(n*37)%d.totalHex+1
if F(c)==nil and not ar(c)and au(c,5,fU)==1 then
local a,b=d4(c);a,b=A(a),A(b)if aE(c)==3 then N({a-5,b+4,a-1,b-4,a+5,b+4,a+2,b-1,a+1,b+3,a,b-2})elseif bb(c)==1 then N({a-3,b+3,a-3,b-3,a-5,b+1,a-1,b+1,a-3,b-3});N({a+3,b+5,a+3,b-1,a+1,b+3,a+5,b+3,a+3,b-1})elseif aE(c)==2 and c%2==0 then N({a-5,b+2,a-2,b-1,a+2,b-1,a+5,b+2})end
end
end
end
end
function r.prepare()if d.screen~='map'and d.screen~='world'then
if aI>64 then br={};aI=0 end
return
end
if not a3 then return end
local aW=(d.screen=='world')local eP=table.concat({d.screen,d.center,d.sel,d.hero,d.encode(),d.year,d.debug and 1 or 0},':')
if d.layerKey==eP and bT then return end
local ak,M=ba(d.center)local d3=aO(ak*80+M%2*40,200,d.cols*80-240)M=aO(M,3,d.rows-4)c4={};aI=0;dg={}if aW then for n=1,d.nations do dg[n]={x=0,y=0,k=0}end end
local cx=d.sel
if d.follow then
cx=nil
for e=d.follow.at,#d.follow.path-1 do c4[ag(d.follow.path[e],d.follow.path[e+1])]=true end
end
while cx and r.routeParent(cx)do
local g=r.routeParent(cx)c4[ag(cx,g)]=true;cx=g
end
for c=1,d.totalHex do
local f,k=ba(c)
local a,b=240+f*80+k%2*40-d3,319+(k-M)*69
if aW then
a,b=A(10+(f+0.25+k%2*0.5)*460/d.cols),A(110+(k+0.5)*452/d.rows)local J=dg[aq(c)];if J then J.x=J.x+a;J.y=J.y+b;J.k=J.k+1 end
end
if a>=0 and a<480 and b>=107 and(aW or b<=(d.follow and 470 or 530))then
aI=aI+1
br[aI]=(a&0x1FF)|((b&0x3FF)<<9)|(c<<19)end
end
for e=aI+1,#br do br[e]=nil end
d.tiles=br;d.tileCount=aI
if ctx and ctx.layers and bT~=false then
local aQ=d.g
local aV=pcall(function()if not bT then bT=ctx.layers:create(480,576)end
bT:draw(function(eU)eU:clear(0)d.g=eU
W=0
if aW then eA()else ez()end
end)end)d.g=aQ
if aV then d.layerKey=eP else bT=false end
end
end
function r.showmap(aW)if bT then
d.g:image(bT,0,0)else
W=0
if aW then eA()else ez()end
end
if aW and d.on[1]then
for n,J in ipairs(dg)do
if J.k>0 then
local a,b=aO(A(J.x/J.k),62,418),aO(A(J.y/J.k),130,520)d.cut(a-58,b-13,117,27);d.box(a-58,b-13,117,27)d.bold(a-55,b-10,r.title(ai[n]),111,17,true)end
end
elseif not aW then
if d.on[1]then
for e=1,aI do
local ax=br[e]local a,b,c=ax&0x1FF,(ax>>9)&0x3FF,(ax>>19)&0xFFF
if ar(c)and b8(c)==1 and b>=118 and b<=524 then
local af=b+18;local aj=aO(a-52,6,af>298 and 314 or 366)d.cut(aj-1,af-1,107,26);d.card(aj,af,105,24,function()d.sel=c;d.layerKey=nil end)
d.bold(aj+3,af+2,r.title(r.city(c)),99,17,true)end
end
end
local ew=F(d.center)==nil and ai[aq(d.center)]or nil
if ew then
d.cut(10,84,134,30);d.card(10,84,133,29)d.ink(16,90,6,17);d.ink(22,90,5,8)d.bold(32,87,r.title(ew),106,19)
end
d.cut(10,544,78,24);d.box(10,544,78,24)d.text(12,546,dA(false,'10 km'),74,16,true)end
end
function r.travel(X,ae,ga)local v,i,J,q,n=d.screen,d.center,d.sel,d.hero,d.hitCount
local c=X[ae]d.screen,d.center,d.sel,d.hero,d.layerKey='map',c,c,c,nil
d.follow={path=ga and{}or X,at=ae}local aV,S=pcall(function()r.prepare();r.showmap(false)end)d.screen,d.center,d.sel,d.hero,d.follow,d.layerKey,d.hitCount=v,i,J,q,nil,nil,n
if not aV then error(S,0)end
local ak,M=ba(c)local d3=aO(ak*80+M%2*40,200,d.cols*80-240)
M=aO(M,3,d.rows-4)return function(e)local f,k=ba(e);return 240+f*80+k%2*40-d3,319+(k-M)*69 end
end
function r.roadPath(a4,aV)local o,bY,e={a4},{[a4]=0},1
while e<=#o do
local c=o[e];e=e+1
if c~=a4 and aV(c)then local E={};while c~=0 do E[#E+1]=c;c=bY[c]end;return E end
for s=1,6 do local l=am(c,s);if l and not bY[l]and aT[ag(c,l)]then o[#o+1]=l;bY[l]=c end end
end
end
function r.layRail(X)for e=1,#X do
local c=X[e]if e>1 then bH[ag(c,X[e-1])]=true end
local h=r.city(c);if h and not h.ghost then h.station=true;h.stop=h.stop or c end
end
r.buildNets();d.layerKey=nil
end
function r.paveRoad(X,bS)for e=2,#X do local j=aG[aT[ag(X[e],X[e-1])]];if j and j[3]<bS then j[3]=bS;j.building=nil;j.changed=true end end
d.layerKey=nil
end
function r.packWorldDelta()if not G or d.year<=d.base then return''end
local E,cX={},{}for c=1,#G do
local h=G[c]E[c]=string.format('%d',h.live or h.pop)end
for C,j in ipairs(aG)do
if j.changed then
cX[#cX+1]=string.format('%d:%d:%d:%d:%d',C,j[3],j.overload or 0,j.building or 0,j.yearsLeft or 0)end
end
return table.concat(E,';')..'|'..table.concat(cX,';')
end
r.Cities=function()return G end
r.Countries=function()return ai end
r.drawCost=function()return W end
r.Roads=function()return aG end
r.Events=function()return cQ end
r.Lakes=function()return bL end
d.World=r
aH.reg('world',r)
end
do
local d=aH.V
local B,az,K,A=aH.math.fl,aH.math.min,aH.math.max,aH.math.round
local U={out={},lod=0}d.Iso=U
local cN,bn=16,30
local cq={}local cB,c9,bM,da,cO={},0,0,479,799
local bh,bQ,bw,dn=40,25,240,190
local es,et=0,0
local c6=(1<<bn)-1
function U.begin(gE,el,Q,O,p,q,ak,M)c9,bM,da,cO=gE,el,Q,O
bh,bQ,bw,dn=p,q,ak,M
cB={}for e=0,(O-el+1)*cN do cB[e]=0 end
cq={}for e=0,(O-el+1)*cN do cq[e]=0 end
U.out={}end
function U.at(z,t)es,et=z,t end
local function ad(z,t,u)z,t=z+es,t+et;return bw+(z-t)*bh,dn+(z+t)*bQ-(u or 0)end
U.P=ad
local function bi(g)local n=#g
local dj,df=1e9,-1e9
for e=2,n,2 do if g[e]<dj then dj=g[e]end;if g[e]>df then df=g[e]end end
for b=K(bM,B(dj+0.5)),az(cO,B(df+0.5))do
local f,k=1e9,-1e9
local I=az(df,K(dj,b))local ab,T=g[n-1],g[n]for e=1,n,2 do
local a7,bl=g[e],g[e+1]
if(T<=I and bl>=I)or(bl<=I and T>=I)then
if T==bl then
if ab<f then f=ab end;if a7<f then f=a7 end;if ab>k then k=ab end;if a7>k then k=a7 end
else
local a=ab+(I-T)*(a7-ab)/(bl-T)if a<f then f=a end;if a>k then k=a end
end
end
ab,T=a7,bl
end
f,k=K(0,B(f+0.5)),az(479,B(k+0.5))
if f<=k then
local aM=(b-bM)*cN
local fj,fl=f//bn,k//bn
for p=fj,fl do
local D=c6
if p==fj then D=D&(c6<<(f%bn))end
if p==fl then D=D&(c6>>(bn-1-k%bn))end
cB[aM+p]=cB[aM+p]|(D&c6)end
end
end
end
U.mark=bi
local function X(g)local E=U.out
local y
local bt,bu
local function b9(a,b)if not y or#y>=112 then
local a4=y
y={}if a4 then y[1],y[2]=a4[#a4-1],a4[#a4]end
E[#E+1]=y
end
y[#y+1]=a;y[#y+1]=b
end
local bk=false
for e=1,#g-3,2 do
local b4,b6,b5,b7=B(g[e]+0.5),B(g[e+1]+0.5),B(g[e+2]+0.5),B(g[e+3]+0.5)
local n=K(math.abs(b5-b4),math.abs(b7-b6))if b6<bM and b7<bM or b6>cO and b7>cO or b4<c9 and b5<c9 or b4>da and b5>da then
if bk and(y[#y-1]~=bt or y[#y]~=bu)then b9(bt,bu)end
bk,n=false,-1
end
local aD,a1=n>0 and(b5-b4)/n or 0,n>0 and(b7-b6)/n or 0
for o=(e==1 and 0 or 1),n do
local a,b=(b4+aD*o+0.5)//1|0,(b6+a1*o+0.5)//1|0
local p,dH=0,0
local bO=a>=c9 and a<=da and b>=bM and b<=cO
if bO then p=(b-bM)*cN+a//bn;dH=1<<(a%bn);bO=cB[p]&dH==0 end
if bO then
if not bk then y=nil;b9(a,b);bk=true end
bt,bu=a,b
cq[p]=cq[p]|dH
elseif bk then
if y[#y-1]~=bt or y[#y]~=bu then b9(bt,bu)end
bk=false
end
end
if bk and(y[#y-1]~=b5 or y[#y]~=b7)then b9(b5,b7)end
end
end
U.path=X
local function a5(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=ad(h[e],h[e+1],h[e+2])end
X(g)end
U.line=a5
local function cc(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=ad(h[e],h[e+1],h[e+2])end
bi(g)end
U.cover=cc
local function dX(as,at,aj,af,ak,M,aU,aZ,av)if U.lod>0 then av=av+U.lod end
local ay=K(math.abs(aj-as),math.abs(af-at),math.abs(ak-aU))
local n=B(ay/av)if n<1 then return end
local g,V={},false
for e=1,n do
local h=e/(n+1)local Q,O,_,aa=as+(aj-as)*h,at+(af-at)*h,aU+(ak-aU)*h,aZ+(M-aZ)*h
if V then Q,O,_,aa=_,aa,Q,O end
V=not V
g[#g+1]=Q;g[#g+1]=O;g[#g+1]=_;g[#g+1]=aa
end
X(g)end
U.hatch=dX
local function ch(f,k,i,s,av)local as,at=ad(f[1],f[2],f[3]);local aj,af=ad(k[1],k[2],k[3]);local ak,M=ad(i[1],i[2],i[3]);local aU,aZ=ad(s[1],s[2],s[3])dX(as,at,aj,af,ak,M,aU,aZ,av)end
local function gD(as,at,aj,af,u,q,n,p)
local g={}local ay=aj-as
for e=1,n do
local i=as+ay*e/(n+1)-p/2
for o=0,p-1 do
local a=i+o
local b=at+(af-at)*(a-as)/ay-u
local f,k=b,b-q
if o%2==1 then f,k=k,f end
g[#g+1]=a;g[#g+1]=f;g[#g+1]=a;g[#g+1]=k
end
if p%2==1 then local a=i+p-1;g[#g+1]=a;g[#g+1]=at+(af-at)*(a-as)/ay-u end
end
if#g>=4 then X(g)end
end
local function gy(H,L,x,w,aS,an,aL)aL=aL or{}local bt,bu=ad(H,w,aS);local aP,aK=ad(x,w,aS);local bm,e8=ad(x,L,aS)local q=an-aS
local aJ=aL.fl or 1
local dR=q/aJ
local gB=K(2,az(aL.wh or 5,B(dR*0.5)))if(aL.nl or 0)>0 then for e=0,aJ-1 do gD(bt,bu,aP,aK,e*dR+dR*0.32,gB,aL.nl,aL.w or 2)end end
if(aL.dark or 3)>0 then dX(aP,aK,bm,e8,bm,e8-q,aP,aK-q,aL.dark or 3)end
a5({H,w,aS,x,w,aS,x,L,aS,x,L,an,x,w,an,x,w,aS,x,w,an,H,w,an,H,w,aS})cc({H,w,aS,x,w,aS,x,L,aS,x,L,an,x,w,an,H,w,an})end
U.walls=gy
local function fX(H,L,x,w,u,a0)
a0=a0 or 0.06
a5({H,w,u,H,L,u,x,L,u,x,w,u,H,w,u})if a0>0 then a5({H+a0,w-a0,u,H+a0,L+a0,u,x-a0,L+a0,u,x-a0,w-a0,u,H+a0,w-a0,u})end
cc({H,w,u,H,L,u,x,L,u,x,w,u})end
U.flat=fX
local function f_(H,L,x,w,u,j,fM,av)
local S=0.035
H,L,x,w=H-S,L-S,x+S,w+S
av=av or 3
if fM=='v'then
local D=(H+x)/2
ch({x,w,u},{x,L,u},{D,L,u+j},{D,w,u+j},K(2,av-1))a5({H,w,u,x,w,u,D,w,u+j,H,w,u,D,w,u+j,D,L,u+j,x,L,u,x,w,u})cc({H,w,u,x,w,u,x,L,u,D,L,u+j,D,w,u+j})
else
local D=(L+w)/2
ch({H,w,u},{x,w,u},{x,D,u+j},{H,D,u+j},av+2)ch({x,w,u},{x,L,u},{x,D,u+j},{x,D,u+j},2)a5({x,L,u,x,w,u,x,D,u+j,x,L,u,x,w,u,H,w,u,H,D,u+j,x,D,u+j})cc({H,w,u,x,w,u,x,L,u,x,D,u+j,H,D,u+j})
end
end
U.gable=f_
local function f0(H,L,x,w,u,j,av)local S=0.035
H,L,x,w=H-S,L-S,x+S,w+S
local cu,cv=x-H,w-L
local f,k,i,s
if cu>=cv then f,k,i,s=H+cv/2,L+cv/2,x-cv/2,L+cv/2 else f,k,i,s=H+cu/2,w-cu/2,H+cu/2,L+cu/2 end
av=av or 3
local dp,bX={f,k,u+j},{i,s,u+j}if cu>=cv then
ch({H,w,u},{x,w,u},bX,dp,av+2);ch({x,w,u},{x,L,u},bX,bX,2)a5({H,w,u,x,w,u,x,L,u,i,s,u+j,x,w,u,i,s,u+j,f,k,u+j,H,w,u})cc({H,w,u,x,w,u,x,L,u,i,s,u+j,f,k,u+j})else
ch({H,w,u},{x,w,u},dp,dp,av+2);ch({x,w,u},{x,L,u},bX,dp,2)
a5({H,w,u,x,w,u,x,L,u,i,s,u+j,f,k,u+j,x,w,u,f,k,u+j,H,w,u})cc({H,w,u,x,w,u,x,L,u,i,s,u+j,f,k,u+j})end
end
U.hip=f0
local function gh(z,t,j,al,aS,an,bf,ey)local a,b=ad(z,t,0)local e=bQ/bh
local g={}local function ep(ak,M,cY,a4,ec,n)for o=0,n do local f=a4+(ec-a4)*o/n;g[#g+1]=ak+cY*math.cos(f);g[#g+1]=M+cY*e*math.sin(f)end end
local n=j>=7 and 8 or 4
if bf=='dome'or bf=='cone'then
local o={}local q=bf=='dome'and al or al*2
if bf=='dome'then for l=0,8 do local f=math.pi*(1-l/8);o[#o+1]=a+al*math.cos(f);o[#o+1]=b-an-q*math.sin(f)end
else o={a-al-1,b-an,a,b-an-q,a+al+1,b-an}end
for l=1,az(4,B(al/2))do local f=l/(B(al/2)+1);local h=bf=='dome'and(1-f*f)^0.5 or 1-f
o[#o+1]=a+al*f;o[#o+1]=b-an+1;o[#o+1]=a+al*f;o[#o+1]=b-an-q*h;o[#o+1]=a+al*f;o[#o+1]=b-an+1 end
X(o)local D={}if bf=='dome'then for l=0,8 do local f=math.pi*(1-l/8);D[#D+1]=a+al*math.cos(f);D[#D+1]=b-an-q*math.sin(f)end else D={a-al-1,b-an,a,b-an-q,a+al+1,b-an}end
bi(D)else
ep(a,b-an,al,0,2*math.pi,2*n);X(g);bi(g);g={}end
if(ey or 2)>0 and j>=2 then
local o,V={},false
local f=j*0.25
while f<j do
local h=f/j
local I=(1-h*h)^0.5*e
local Q,O,_,aa=a+f,b-aS+j*I,a+al*h,b-an+al*I
if V then Q,O,_,aa=_,aa,Q,O end
V=not V
o[#o+1]=Q;o[#o+1]=O;o[#o+1]=_;o[#o+1]=aa
f=f+(ey or 2)+U.lod
end
if#o>=4 then X(o)end
end
g={a-al,b-an}ep(a,b-aS,j,math.pi,0,n)g[#g+1]=a+al;g[#g+1]=b-an
X(g);bi(g)end
U.round=gh
local function fQ(z,t,j,f3)local a,b=ad(z,t,0)
local g={}for o=0,12 do local f=math.pi*o/6;g[#g+1]=a+j*math.cos(f);g[#g+1]=b+j*bQ/bh*math.sin(f)end
X(g);if f3 then bi(g)end
end
U.disc=fQ
local function gt(z,t,v,fV)local a,b=ad(z,t,0)if fV then
local g,p={},v*0.36
for o=0,3 do
local I=b-v+v*0.27*o
local f=p*(0.25+o*0.25)g[#g+1]=a+f*0.45;g[#g+1]=I;g[#g+1]=a-f;g[#g+1]=I+v*0.2;g[#g+1]=a+f;g[#g+1]=I+v*0.2
g[#g+1]=a+1;g[#g+1]=I+v*0.05;g[#g+1]=a+f*0.8;g[#g+1]=I+v*0.13
end
g[#g+1]=a;g[#g+1]=b-2;g[#g+1]=a;g[#g+1]=b
X(g);bi({a,b-v,a-p,b-2,a+p,b-2})
else
local j=v*0.36
local M=b-v*0.62
local g,D={a,b,a,M+j},{}for o=0,9 do
local f=math.pi/2+o*math.pi*2/9
local l=j*(0.92+(o*7+B(a))%3*0.1)g[#g+1]=a+l*math.cos(f);g[#g+1]=M+l*math.sin(f);D[#D+1]=g[#g-1];D[#D+1]=g[#g]end
local o=1
while o<j*1.5 do
local I=M+j*0.75-o
local cS=K(0,j*j-(I-M)*(I-M))^0.5
local f,k=a+cS*0.1,a+cS*0.9
if B(o/2)%2==1 then f,k=k,f end
g[#g+1]=f;g[#g+1]=I;g[#g+1]=k;g[#g+1]=I
o=o+2+U.lod
end
X(g);bi(D);bi({a-1,b,a+1,b,a+1,M,a-1,M})end
end
U.tree=gt
function U.flag(z,t,u,q)
local a,b=ad(z,t,u)X({a,b,a,b-q,a+8,b-q+1,a+8,b-q+5,a,b-q+5,a,b-q+2,a+8,b-q+3})end
function U.cross(z,t,u,v)local a,b=ad(z,t,u)X({a,b,a,b-v,a,b-v*0.65,a-v*0.3,b-v*0.65,a+v*0.3,b-v*0.65})end
function U.redcross(z,t,u,v)local a,b=ad(z,t,u)local f=v/2
local g={}for o=-1,1 do g[#g+1]=a-f+2;g[#g+1]=b+o;g[#g+1]=a+f-2;g[#g+1]=b+o end
X(g);g={}for o=-1,1 do g[#g+1]=a+o;g[#g+1]=b-f+2;g[#g+1]=a+o;g[#g+1]=b+f-2 end
X(g)g={a-f,b-f,a+f,b-f,a+f,b+f,a-f,b+f,a-f,b-f}X(g);bi(g)end
function U.smoke(z,t,u,v)
local a,b=ad(z,t,u)local g={}for o=0,3 do
local ak,M,j=a+3+o*v*0.9,b-3-o*v*0.55,2+o*1.3
for f=0,5 do g[#g+1]=ak-j*math.cos(f*1.05);g[#g+1]=M-j*math.sin(f*1.05)end
end
X(g)end
function U.car(z,t,db)local a,b=ad(z,t,0)local e=bQ/bh*(db and 1 or-1)local g={}
for o=0,3 do local f,k=-5,5;if o%2==1 then f,k=k,f end;g[#g+1]=a+f;g[#g+1]=b+f*e-o;g[#g+1]=a+k;g[#g+1]=b+k*e-o end
X(g)X({a-3,b-3*e-4,a-2,b-2*e-6,a+2,b+2*e-6,a+3,b+3*e-4})bi({a-5,b-5*e-4,a+5,b+5*e-4,a+5,b+5*e,a-5,b-5*e})end
function U.show(E)
local dU=d.g
for e=1,#E do
local g=E[e]if#g>=4 then if dU.polyline then dU:polyline(g)else for l=1,#g-3,2 do dU:line(g[l],g[l+1],g[l+2],g[l+3])end end
elseif#g==2 then d.g:line(g[1],g[2],g[1],g[2])end
end
end
function U.tidy(d5)d5=d5 or 18
local cJ=13
local b_,n={},0
for P,g in ipairs(U.out)do
local ay=0
for e=1,#g-3,2 do ay=ay+K(math.abs(g[e+2]-g[e]),math.abs(g[e+3]-g[e+1]))end
if ay>=3 then n=n+1;b_[n]=g end
end
local bC,cd={},{}local function a6(a,b,t)local aB=(b//cJ)*64+a//cJ;local i=bC[aB];if not i then i={};bC[aB]=i end;i[#i+1]=t end
for e=1,n do local g=b_[e];a6(g[1],g[2],e);a6(g[#g-1],g[#g],-e)end
local function gA(b4,b6,b5,b7,s)if s<=2 then return true end
local d1=0
local aD,a1=(b5-b4)/s,(b7-b6)/s
for o=1,s-1 do
local a,b=(b4+aD*o+0.5)//1|0,(b6+a1*o+0.5)//1|0
if(cq[(b-bM)*cN+a//bn]>>(a%bn))&1==0 then d1=d1+1;if d1>1 then return false end end
end
return true
end
local function f6(a,b)local R,dF=nil,d5+1
local ak,M=a//cJ,b//cJ
for by=0,2 do
for dW=M-by,M+by do for dV=ak-by,ak+by do
if by==0 or dW==M-by or dW==M+by or dV==ak-by or dV==ak+by then
local i=bC[dW*64+dV]if i then
for l=#i,1,-1 do
local t=i[l]local e=t<0 and-t or t
if cd[e]then i[l]=i[#i];i[#i]=nil
else
local g=b_[e]local ab,T=g[1],g[2]if t<0 then ab,T=g[#g-1],g[#g]end
local s=K(math.abs(ab-a),math.abs(T-b))if s<dF and gA(a,b,ab,T,s)then R,dF=t,s end
end
end
end
end
end end
if R and dF<=by*cJ then break end
end
return R
end
local bR={}local y
local function b9(a,b)if#y>=112 then local f,k=y[#y-1],y[#y];y={f,k};bR[#bR+1]=y end
if y[#y-1]~=a or y[#y]~=b then y[#y+1]=a;y[#y+1]=b end
end
for v=1,n do
if not cd[v]then
y={};bR[#bR+1]=y
local t=v
while t do
local e=t<0 and-t or t
local g=b_[e]cd[e]=true
if t>0 then for l=1,#g,2 do b9(g[l],g[l+1])end else for l=#g-1,1,-2 do b9(g[l],g[l+1])end end
t=f6(y[#y-1],y[#y])end
end
end
for e,g in ipairs(bR)do bR[e]={table.unpack(g)}end
U.out=bR
cB,cq={},{}return bR
end
aH.reg('iso',{reset=function()end})
end
