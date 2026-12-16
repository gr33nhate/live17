local aT=L17
do
local d=aT.V
local C,dS,aW,S,A,a1=aT.math.fl,aT.math.abs,aT.math.min,aT.math.max,aT.math.round,aT.math.clamp
local dQ,cY,au,av=d.L,d.Ltbl,d.rand,d.roll
local eA={{30,20},{40,30},{50,40},{60,50}}local fN={'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local fM={'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}local fU={'вик','фельд','абад','елло','ов','ами'}local fT={'vik','feld','abad','ello','ov','ami'}local fW={'','а','ен','о','ир','ис'}
local fV={'','a','en','o','ir','is'}local fR={'Вель','Саар','Кан','Оль','Мир'}local fQ={'Vel','Saar','Kan','Ol','Mir'}local fL={'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'}local fK={}
local g1={'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'}local g0={}local g_={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'}local gZ={}
local fJ={'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'}
local fI={}
local fF={'Холодный','Умеренный','Жаркий сухой','Тропический'}local fE={}local fP={'Смешанный','Холодный','Умеренный','Жаркий'}local fO={}local fH={'Лес','Поле','Луг','Пески','Скалы'}
local fG={}local fY={'Равнина','Холмы','Горы'}local fX={}local b1,b2={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}d.temps={{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
d.unlock={[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}d.drive={1,2,3,6};d.cart={3,4,5,7};d.walk={5,6,6,7,8}d.sizeId,d.pending,d.cols,d.rows,d.totalHex=1,1,30,20,600
d.nations,d.density,d.nn,d.nd,d.chance,d.pendingChance=3,5,3,5,6,6
d.ocean,d.modern,d.civic,d.legacy=true,true,true,false
local bk,aU,af,bt,bd,bV,aR,d4,ds,bO
local F,ai,b_,aS,c2,bs={},{},{},{},{},{}local ca,g2,bl,aV,cT,dv=nil,nil,{},0,{},{}local s={}local function dm(c)return bk[c]&0x7F end
local function c0(c)return(bk[c]>>7)&0x7F end
local function aH(c)return(bk[c]>>14)&0x7 end
local function bB(c)return(bk[c]>>17)&0x3 end
local function bi(c)return(bk[c]>>19)&0x1FF end
local function aO(c)local q=bk[c]&0x7F;return q<40 and 1 or q<70 and 2 or 3 end
local function aI(c)return aU[c]&0xF end
local function ax(c)local v=(aU[c]>>4)&0xFF;return v>0 and v or nil end
local function b0(c)return(aU[c]>>12)&0x7 end
local function I(c)local p=(aU[c]>>15)&0x3F;if p>0 then return p-1 end end
local function gA(c,q,ac,i,u,f0)bk[c]=(q&0x7F)|((ac&0x7F)<<7)|((i&0x7)<<14)|((u&0x3)<<17)|((f0&0x1FF)<<19)
end
local function gz(c,j)aU[c]=(aU[c]&~0xF)|(j&0xF)end
local function fr(c,v,f7)aU[c]=(aU[c]&~(0xFF<<4)&~(0x7<<12))|((v&0xFF)<<4)|(((f7 or 0)&0x7)<<12)end
local function en(c,p)local gR=p==nil and 0 or(p+1)aU[c]=(aU[c]&~(0x3F<<15))|((gR&0x3F)<<15)
end
s.H,s.O,s.B,s.Z,s.A,s.T=dm,c0,aH,bB,bi,aO
s.C,s.S,s.N,s.W=aI,ax,b0,I
function s.P(c)return af and af[c]or 0 end
function s.setP(c,t)if af then af[c]=t end end
d.S=ax
function s.mineral(e)return cY(fL,fK,e)end
function s.goods(m)return cY(fJ,fI,m)end
function s.profiles()return d.ru and fP or fO end
function s.cover(c)return cY(fH,fG,aH(c))end
function s.terrain(c)return cY(fY,fX,aO(c))end
function s.climate(c)return cY(fF,fE,(bB(c)==3 and c0(c)>=55)and 4 or bB(c))end
function s.title(j)return j and(d.ru and j.ru or j.en)or''end
function s.city(c)local v=ax(c);return v and F[v]or nil end
function s.country(c)return ai[aI(c)]end
function s.product(h,e)return s.goods(h.items[e])end
function s.resize(k)
d.sizeId=k
d.cols,d.rows=eA[k][1],eA[k][2]d.totalHex=d.cols*d.rows
end
local function bA(c)return(c-1)%d.cols,C((c-1)/d.cols)end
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
s.xy,s.near,s.ekey=bA,at,an
function s.road(c,m)return bd and bd[an(c,m)]end
function s.railed(c,m)return bV and bV[an(c,m)]end
function s.stream(c,m)return bt and bt[an(c,m)]end
function s.oreAt(c)return aR and aR[c]end
function s.farmAt(c)return bO and bO[c]end
function d.heat(c)local u=(bB(c)==3 and c0(c)>=55)and 4 or bB(c)local fZ=I(c)~=nil and 0 or aO(c)==3 and 7 or aO(c)==2 and 2 or 0
return d.temps[u][d.current()]-fZ
end
function s.temp(c)local k=d.heat(c);return(k>0 and'+'or'')..k..' °C'end
local function d8(c)return d.heat(c)<=0 end
local function ed(c)local p=I(c)return p~=nil and p~=0 and d.temps[b_[p].warm][d.current()]<=-3
end
s.frozen,s.ice=d8,ed
function s.shortPlace(c)if not aU or not aU[c]then return'#'..tostring(c)end
local p=I(c)if p==0 then return s.title(ai[0])end
if p then return dQ('� ')..p end
local v=ax(c)if v then return s.title(F[v])end
return'#'..c
end
function s.name(c)local p=I(c)if p==0 then return s.title(ai[0])end
if p then return dQ('� ')..p end
local v=ax(c)if v then
local h=F[v]return s.title(h)..(#h.cells>1 and(' '..b0(c)..'/'..#h.cells)or'')end
return s.cover(c)..' / '..s.terrain(c)end
function s.roadname(B)local l=aS[B]if not l then return''end
local e=l[3]local gs=e==1 and'S'or e==2 and'P'or(e==3 and d.year<1935 and'R'or'M')
return gs..'-'..B
end
function d.decay(e0,gD)local eD=S(0,d.year-gD)if eD>=20 then return 0 end
return S(1,e0-C((e0-1)*eD/19))end
function d.roadGrade(B)local f=aS[B]if not f then return 10 end
if f.since then return d.decay(f.start or 6,f.since)end
if not f.annual or f.annual==0 then return f.start or 8 end
local f5=f.paid/f.annual
return a1(A((f.start or 8)+(d.year-d.base)*(f5-0.84)),1,10)end
function d.quality(B)local f=aS[B]if not f then return 1 end
if not f.state then
local eN=S(s.country(f[1]).damage or 0,s.country(f[2]).damage or 0)
local z,t=s.city(f[1]),s.city(f[2])if(z and z.ghost)or(t and t.ghost)then
local gP=z and(z.empty or(z.ghost and z.year))or d.base
local gQ=t and(t.empty or(t.ghost and t.year))or d.base
f.since=aW(gP,gQ);f.state=5
elseif eN>35 and av(B,209,100)<=eN+20 then f.state=4
else f.state=av(B,207,3)end
f.start=({8,4,2,0,4})[f.state]+av(B,932,({2,4,3,2,6})[f.state])end
if f.since then return d.roadGrade(B)==0 and 6 or 5 end
if not f.annual or d.year==d.base then return f.state end
local eW=d.roadGrade(B)return eW>=9 and 1 or eW<3 and 4 or f.state==2 and 2 or 3
end
function s.crossing(c,m)local bb,dk=I(c),I(m)if bb==0 or dk==0 then return 2 end
if bb or dk then return ed(bb and c or m)and 3 or 2 end
if s.stream(c,m)then
local bG=s.road(c,m)if bG and d.quality(bG)~=6 then return 4 end
if d8(c)and d8(m)then return 3 end
return 2
end
return 1
end
function d.tech(m)return d.unlock[m]or 0 end
function d.motor()return d.year>=1890 end
function d.costRoad(aw)return(d.motor()and d.drive or d.cart)[aw]end
function d.cost(f,m,dT)local B=s.road(f,m)if B then
local aw=d.quality(B)
if d.car then
local dU=d.costRoad(aw)if not dU then return nil end
if aS[B][3]>=4 and aw<=2 then return S(1,dU-1)end
return dU
end
if aw~=6 then return d.walk[aw]end
end
if d.car then return nil end
local j=s.crossing(f,m)if j==2 then return dT and 10 or nil end
if j==3 then return 12 end
return(aO(m)==3 and 28 or aO(m)==2 and 15 or 8)+(aH(m)==1 and 7 or 0)end
function s.distances(eq,dT)bs={}if not bk or not eq then return bs end
bs[eq]=0
local o={{eq}}local k,p=1,0
while k>0 do
d.pause(1)local i=o[1+p%36]
if not i or#i==0 then
p=p+1
else
local f=i[#i];i[#i]=nil;k=k-1
local fb=bs[f]local dZ=(fb>>8)&0x7FF
if dZ==p then
local gy=fb&0xFF
for r=1,6 do
local m=at(f,r)if m then
local dG=bs[m]local dr=dG and((dG>>8)&0x7FF)or 2047
if dr>p then
local aj=d.cost(f,m,dT)if aj then
local c8=aW(2046,p+aj)local e9=aW(254,gy+1)if not dG or c8<dr or(c8==dr and e9<(dG&0xFF))then
if c8~=dr then
local fu=1+c8%36
local cy=o[fu]or{};o[fu]=cy;cy[#cy+1]=m;k=k+1
end
bs[m]=e9|(c8<<8)|(f<<19)end
end
end
end
end
end
end
end
return bs
end
function s.routeSteps(c)local g=bs[c];return g and(g&0xFF)or nil end
function s.routeCost(c)local g=bs[c];return g and((g>>8)&0x7FF)or nil end
function s.routeParent(c)local g=bs[c];if not g then return nil end;local bU=(g>>19)&0xFFF;return bU>0 and bU or nil end
function s.updateRoutes()s.distances(d.hero,d.boat);d.layerKey=nil end
function s.pickMode(y)d.car=(y==2);d.boat=(y==3);d.sheet=1 end
function s.ensureSafeShore()if not aU or I(d.hero)==nil then return end
local o,br,q={d.hero},{[d.hero]=true},1
while q<=#o do
local f=o[q];q=q+1
if I(f)==nil then d.hero=f;d.sel=f;d.center=f;return end
for r=1,6 do
local m=at(f,r)if m and not br[m]then br[m]=true;o[#o+1]=m end
end
end
end
local function fv()local aL=d.totalHex
local f={}for c=1,aL do if c%32==0 then d.pause(4)end;f[c]=au(100)end
for J=1,3 do
local i={}for c=1,aL do
if c%32==0 then d.pause(9)end
local v,e=2*f[c],2
for r=1,6 do local m=at(c,r);if m then v=v+f[m];e=e+1 end end
i[c]=a1(A((v/e-50)*1.45+50),0,100)end
f=i
end
return f
end
function s.gen(dK,gF)d.stage(1)local aL,aJ,aa,cc=d.totalHex,d.cols,d.rows,d.nations
bk,aU,af,bt,bd,bV,aR,d4,ds,bO={},{},{},{},{},{},{},{},{},{}F,ai,b_,aS,c2,bs={},{},{},{},{},{}d.S=ax
d.rng=S(1,d.seed%2147483647)d.stage(2)local c3,c9=fv(),fv()for c=1,aL do
if c%32==0 then d.pause(4)end
local J,b=bA(c)local eX=b*100/(aa-1)-c3[c]/5+au(11)-6-(d.profile==2 and 35 or 0)local u=d.profile==4 and 3 or d.profile==3 and 2 or eX<25 and 1 or eX<65 and 2 or 3
local h=c3[c]<40 and 1 or c3[c]<70 and 2 or 3
local i=c9[c]>=57 and 1 or(c9[c]<32 and u==3)and 4 or h==3 and 5 or(c9[c]>29 and au(3)>1)and 2 or 3
gA(c,c3[c],c9[c],i,u,49+au(201))aU[c]=1
af[c]=0
end
c3,c9=nil,nil
if d.ocean then
local d3=C(aa*0.16)for a=0,aJ-1 do
d3=a1(d3+au(3)-2,C(aa*0.10),C(aa*0.23))for b=aa-d3,aa-1 do en(b*aJ+a+1,0)end
end
end
for J=1,3+au(5)+3*(d.sizeId-1)do
d.pause(8)local f,U=nil,-1000
for J=1,45 do
local c=au(aL);local aM=c0(c)-dm(c)+au(30)if I(c)==nil and aM>U then
local a9=true
for r=1,6 do local m=at(c,r);if not m or I(m)~=nil then a9=false end end
if a9 then f=c;U=aM end
end
end
if f then
local L={warm=1,cells={f}};b_[#b_+1]=L;en(f,#b_)
for J=2,au(5)do
local m=at(f,au(6))if m and I(m)==nil then en(m,#b_);L.cells[#L.cells+1]=m end
end
for J,bL in ipairs(L.cells)do
for r=1,6 do local m=at(bL,r);L.warm=S(L.warm,bB(bL),m and bB(m)or 0)end
end
end
end
local fp=4+au(5)+2*(d.sizeId-1)for k=1,fp do
local a=C((k-0.5)*aJ/fp)+au(2)-2
for b=au(6)-1,aa-1 do
local c=b*aJ+a+1
if c>=aL or I(c)~=nil or I(c+1)~=nil then break end
bt[an(c,c+1)]=k
if b<aa-1 then
local m=at(c,2);local bR=au(2)==1
if a<=1 then bR=false elseif a>=aJ-3 then bR=true end
if not m or I(m)~=nil then break end
bt[an(bR and c or(c+1),m)]=k
a=a+b%2-(bR and 1 or 0)end
end
end
d.stage(3)for c=1,aL do
if I(c)==nil and av(c,72,100)<=({10,27,55})[aO(c)]then
local t=av(c,91,100)aR[c]=t<=23 and 1 or t<=39 and 2 or t<=62 and 3 or t<=70 and 4 or t<=75 and 5 or t<=82 and 6 or t<=87 and 7 or 8
end
end
for k=1,cc do ai[k]={pop=0,area=0,forest=0,size=0,adj={},ids={}}end
local function gg()local U,bE,o,cp,ee={},{},{},{},0
local cR=0
for c=1,aL do if I(c)==nil then cR=cR+1 end end
local fs={}local function fi(c,k,j)if not U[c]or j<U[c]then
ee=S(ee,j);U[c]=j;bE[c]=k
local i=o[j]or{};o[j]=i;i[#i+1]=c
end
end
for k=1,cc do
local dF,aM
for J=1,36 do
local t=au(aL);local a,b=bA(t)if I(t)==nil and a>1 and a<aJ-2 and b>1 and b<aa-2 then
local dA=aL
for J,z in ipairs(fs)do local ay,az=bA(z);dA=aW(dA,(a-ay)^2+(b-az)^2)end
local y=dA*(60+au(55))if dA>0 and(not aM or y>aM)then dF=t;aM=y end
end
end
if not dF then return false end
fs[k]=dF;fi(dF,k,1)end
local cj=0
while cR>0 and cj<=ee and cj<aL*40 do
cj=cj+1;local i=o[cj]if i then
for J,c in ipairs(i)do
if not cp[c]and U[c]==cj then
cp[c]=true;cR=cR-1;if cR%32==0 then d.pause(10)end
for r=1,6 do
local m=at(c,r)if m and not cp[m]and I(m)==nil then
local gw=C(dS(dm(c)-dm(m))/9)+(aO(m)==3 and 6 or 0)fi(m,bE[c],cj+2+gw+au(12)+(bt[an(c,m)]and 22 or 0))end
end
end
end
o[cj]=nil
end
end
local bM={0,0,0,0,0,0}for c=1,aL do if bE[c]then bM[bE[c]]=bM[bE[c]]+1 end end
for k=1,cc do if bM[k]<29 then return false end end
for J,L in ipairs(b_)do
local aM={0,0,0,0,0,0}for J,c in ipairs(L.cells)do
for r=1,6 do local m=at(c,r);if m and I(m)==nil and bE[m]then aM[bE[m]]=aM[bE[m]]+1 end end
end
local cV=1;for e=2,cc do if aM[e]>aM[cV]then cV=e end end
for J,c in ipairs(L.cells)do bE[c]=cV end
end
for c=1,aL do gz(c,I(c)==0 and 0 or(bE[c]or 1))end
return true
end
local et=0
while not gg()do et=et+1;if et>100 then break end end
ai[0]={ru='Южный океан',en='South Ocean'}
local function gj(k)local j=ai[k]local e=(d.seed%6+(k-1)*5)%6+1;j.culture=e
local f=av(k,302,5);local ao,cI=fR[f],fQ[f]j.ru=({ao..'хейм',ao..'ская Лига','Аш-'..ao..'ан',ao..'орра',ao..'овье','Тай'..ao..'у'})[e]j.en=({cI..'heim',cI..' League','Ash-'..cI..'an',cI..'orra',cI..'ovia','Tai'..cI..'u'})[e]
j.grain,j.mines,j.land,j.bauxite,j.fuel,j.iron=0,0,0,nil,nil,nil
j.flag=1+(k+av(1,319,6)-2)%6;j.symbol=av(k,320,3)for c=1,aL do
if aI(c)==k and I(c)==nil then
j.land=j.land+1
if aH(c)==2 then j.grain=j.grain+1 end
if aR[c]then
j.mines=j.mines+1
if aR[c]==8 then j.bauxite=c elseif aR[c]==1 then j.iron=c elseif aR[c]==3 then j.fuel=c end
end
end
end
end
for k=1,cc do gj(k)end
d.stage(4)local function ek(f,i,b9)local B=#aS+1
local eC=b9
if b9>=3 then
eC=d.base>=1935 and 4 or d.base>=1925 and 3 or 2
end
aS[B]={f,i,eC,targetKind=b9}return B
end
local function em(f,i,B)
local e=an(f,i);local aP=bd[e]if not aP or aS[aP][3]<aS[B][3]then bd[e]=B end
end
local cF,cP,dj={},{},{}local function dx(f,i,B)if f==i then return end
B=B or ek(f,i,(s.city(f).class>1 and s.city(i).class>1)and 3 or 2)local dZ=aI(f)
local dY={{f}}cF[f]=0;dj[1]=f;local di=1
local db,p=1,0
while db>0 do
local cD=dY[1+p%18]if not cD or#cD==0 then
p=p+1
else
local c=cD[#cD];cD[#cD]=nil;db=db-1
if c==i then break end
if cF[c]==p then
if di%32==0 then d.pause(8)end
for r=1,6 do
local m=at(c,r)local aP=m and cF[m]if m and not(aP and aP<=p+1)and I(m)==nil and aI(m)==dZ then
local aA=an(c,m)local ah=bd[aA]and 1 or((aO(m)==3 and 5 or aO(m))+(aH(m)==1 and 1 or 0)+(bt[aA]and 8 or 0))local eh=p+ah
if not aP or eh<aP then
if not aP then di=di+1;dj[di]=m end
cF[m]=eh;cP[m]=c
local ft=1+eh%18
local cy=dY[ft]or{};dY[ft]=cy;cy[#cy+1]=m;db=db+1
end
end
end
end
end
end
local D=i
while cP[D]do em(D,cP[D],B);D=cP[D]end
for e=1,di do local j=dj[e];cF[j]=nil;cP[j]=nil;dj[e]=nil end
end
local dR={50,10000,50000,250000,1000000,5000000,12000001}for k=1,cc do
local j=ai[k];local es=d.density
for h=1,es+C(es*0.7)+1 do
d.pause(5)local u=au(100)local be=h>es and 1 or u<=38 and 2 or u<=70 and 3 or u<=92 and 4 or u<=98 and 5 or 6
if h==2 then be=2 end
local gH=be==6 and(4+au(2))or S(1,be-2+au(2)-1)local b5
for J=1,800 do
local t=au(aL)if aI(t)==k and not ax(t)and I(t)==nil and not aR[t]then
local a9=true
for r=1,6 do local m=at(t,r);if m and ax(m)and be>1 then a9=false end end
if a9 then b5=t;break end
end
end
if b5 and#F<250 then
local B=#F+1
local t=(d.seed+B*73)%256;local g=t%16+1
local eK=j.culture;local fy=C((h-1)/16)+1
local ab={id=B,originId=B,ru=fN[g]..fU[eK]..fW[fy],en=fM[g]..fT[eK]..fV[fy],cells={b5},country=k,
}F[B]=ab;j.ids[#j.ids+1]=B;fr(b5,B,1)for y=2,gH do
local cu,d7
for J,f in ipairs(ab.cells)do
for r=1,6 do
local i=at(f,r)if i and aI(i)==k and I(i)==nil and not ax(i)and not aR[i]then
local a9=true
for _=1,6 do local z=at(i,_)and ax(at(i,_));if z and z~=B then a9=false end end
if a9 then cu=i;d7=f;break end
end
end
if cu then break end
end
if cu then ab.cells[y]=cu;fr(cu,B,y);em(d7,cu,ek(d7,cu,1))else break end
end
be=aW(be,#ab.cells+2);if be==6 and#ab.cells<5 then be=5 end
ab.class=be
ab.pop=dR[be]+au(dR[be+1]-dR[be])-1
j.pop=j.pop+ab.pop
for y,f in ipairs(ab.cells)do
af[f]=C(ab.pop/#ab.cells)+(y<=ab.pop%#ab.cells and 1 or 0)end
if not j.cap or(be>1 and ab.pop>F[j.cap].pop)then j.cap=B end
end
end
end
d.stage(5)
s.centuries()local dq={}for c=1,aL do
if c%32==0 then d.pause(4)end
if I(c)==nil then
local f=ai[aI(c)];f.size=f.size+1;f.area=f.area+bi(c)if aH(c)==1 then f.forest=f.forest+bi(c)end
for r=1,3 do
local m=at(c,r)if m and I(m)==nil and aI(c)~=aI(m)then
local e=an(aI(c),aI(m))
local eL=aO(c)+aO(m)+(bt[an(c,m)]and 8 or 0)if not dq[e]or dq[e][3]>eL then dq[e]={c,m,eL}end
f.adj[aI(m)]=true;ai[aI(m)].adj[aI(c)]=true
end
end
end
end
for J,j in ipairs(ai)do
for y=2,#j.ids do
local f=F[j.ids[y]].cells[1];local ay,az=bA(f);local U,aM
for m=1,y-1 do
local i=F[j.ids[m]].cells[1];local al,ag=bA(i)local aj=(ay-al)^2+(az-ag)^2
if not aM or aj<aM then U=i;aM=aj end
end
dx(f,U)if j.high>116 and y%3==0 then dx(f,F[j.cap].cells[1])end
end
end
for k=1,cc do
for y=k+1,cc do
local bD=dq[an(k,y)]
if bD then
local B=ek(F[ai[k].cap].cells[1],F[ai[y].cap].cells[1],3)em(bD[1],bD[2],B)dx(bD[1],F[s.country(bD[1]).cap].cells[1],B)dx(bD[2],F[s.country(bD[2]).cap].cells[1],B)
end
end
end
cF,cP,dj=nil,nil,nil
d.stage(6)s.buildIndustryAndRail()s.buildNets()if d.restoredDelta then s.restoreDelta(d.restoredDelta)end
if d.restored11 then
for B,l in ipairs(d.restored11)do
local h=F[B]if h then h.basePop=h.pop;h.live,h.children,h.seniors=l[1],l[2],l[3]end
end
end
for J,h in ipairs(F)do
if h.futureAir and d.year>=s.airYear()then h.air=true;h.futureAir=nil end
if h.live then
for y,b5 in ipairs(h.cells)do af[b5]=C(h.live/#h.cells)+(y<=h.live%#h.cells and 1 or 0)end
end
end
if aT.mods.civic and aT.mods.civic.economy then aT.mods.civic.economy()end
d.hero=F[au(#F)].cells[1]if s.city(d.hero).ghost then d.hero=F[ai[1].cap].cells[1]end
if dK and dK>=1 and dK<=aL then d.hero=dK end
d.sel,d.center=d.hero,d.hero
if not gF and d.Store then
local gV=d.Store.registerWorld('#'..d.seed)d.Store.offloadWorldHistory(gV,F)end
d.stage(9)s.updateRoutes()end
function s.airYear()return(d.gv or 1)>=2 and 1925 or 1910 end
function s.cityHex(B)local h=F[B];return h and h.cells[1]end
function s.buildNets()local aL=d.totalHex
for dE=1,2 do
local br,dz={},0
for J,h in ipairs(F)do
local bz=h.cells[1]if dE==2 then bz=h.stop or bz end
if not br[bz]then
dz=dz+1
local o,e={bz},1
br[bz]=dz
while e<=#o do
local c=o[e];e=e+1
if e%16==0 then d.pause(4)end
for r=1,6 do
local m=at(c,r)if m and not br[m]and((dE==1 and bd[an(c,m)])or(dE==2 and bV[an(c,m)]))then
br[m]=dz;o[#o+1]=m
end
end
end
end
if dE==1 then h.roadNet=br[bz]else h.railNet=h.station and br[bz]or nil end
end
end
local bM,U={},1
for J,h in ipairs(F)do bM[h.roadNet]=(bM[h.roadNet]or 0)+1 end
for k,j in pairs(bM)do if j>(bM[U]or 0)or(j==bM[U]and k<U)then U=k end end
s.mainNet=U
end
function s.restoreDelta(gt)local gr,dc=gt:match('^([^|]*)|?(.*)$')
local B=0
for er in gr:gmatch('[^;]+')do
B=B+1
local h,fg=F[B],tonumber(er:match('^(%d+)'))if h and fg then h.basePop=h.basePop or h.pop;h.live=fg end
end
for er in(dc or''):gmatch('[^;]+')do
local bG,b9,gp,eH,gY=er:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
local l=aS[tonumber(bG or 0)]if l then
l[3],l.overload=tonumber(b9),tonumber(gp)if eH~='0'then l.building,l.yearsLeft=tonumber(eH),tonumber(gY)end
l.changed=true
end
end
end
function s.centuries()c2={}local cA=(d.seed%800000+d.totalHex*7+d.profile*907+d.nations*137+d.density*83)+1
local function bN(k)cA=(cA%127773)*16807-C(cA/127773)*2836
if cA<=0 then cA=cA+2147483647 end
return 1+C(cA/2147483647*k)end
for J,j in ipairs(ai)do
j.damage=bN(13);j.bonus=0;j.boom=d.base-66;j.flu=nil
j.tech=C(110*j.mines/S(1,j.land))+bN(27)+(j.iron and 13 or 0)+(j.bauxite and 12 or 0)
j.high=a1(45+j.tech+C(85*j.grain/S(1,j.land)),65,175)end
for J,h in ipairs(F)do
h.founded=1220+bN(508);h.initial=h.pop;h.prewar=h.pop;h.preflu=h.pop
h.maxpop=h.pop;h.log={}end
local function aF(h,b,gk)h.log[#h.log+1]={b,h.pop,gk};h.maxpop=S(h.maxpop,h.pop)end
local eT=1775
for b=1775,d.base do
if(d.gv or 1)>=2 then
for J,j in ipairs(ai)do j.damage=j.damage*0.985 end
end
if b>=eT and bN(100)<=d.chance then
local e=bN(100)local cm=e<=25 and'war'or e<=43 and'jobs'or e<=58 and'mine'or e<=69 and'flu'or e<=80 and'boom'or e<=90 and'trade'or'slump'
local ef=0
for J,j in ipairs(ai)do
if cm=='flu'then j.flu=b;j.damage=j.damage+bN(11)elseif cm=='boom'then j.boom=a1(b,d.base-86,d.base-7);j.bonus=j.bonus+9
elseif cm=='trade'then j.bonus=j.bonus+C(38*j.grain/S(1,j.land))+3
else j.damage=j.damage+C(55*j.mines/S(1,j.land))+4 end
end
for J,z in ipairs(F)do
if not z.ghost then
local aP=z.pop
if cm=='flu'then z.preflu=aP;z.pop=S(1,C(aP*(100-bN(15))/100));ef=ef+aP-z.pop
elseif cm=='boom'then z.pop=C(aP*(103+bN(12))/100)elseif cm=='slump'then z.pop=S(1,C(aP*(100-bN(8))/100))end
if aP~=z.pop then aF(z,b,cm)end
end
end
c2[#c2+1]={year=b,k=cm,lost=ef}eT=b+21
end
end
for J,j in ipairs(ai)do
j.ids={};j.pop=0;j.cap=nil
j.damage=C(aW(105,j.damage));j.high=aW(180,j.high+j.bonus)j.inc=a1(j.high-j.damage,22,170)
j.ind=aW(100,C(j.tech*j.inc/92))j.developed=(j.inc>=98 and j.ind>=60)end
for B,h in ipairs(F)do
local j=ai[h.country];j.ids[#j.ids+1]=B
if not h.ghost and(not j.cap or F[j.cap].pop<h.pop)then j.cap=B end
j.pop=j.pop+h.pop
for y,b5 in ipairs(h.cells)do af[b5]=C(h.pop/#h.cells)+(y<=h.pop%#h.cells and 1 or 0)end
end
for J,j in ipairs(ai)do
if j.developed and j.cap then
local d_=F[j.cap]if d.base>=s.airYear()then d_.air=true else d_.futureAir=true end
if j.iron then d_.factory=j.culture%2==0 and 2 or 1 end
end
end
end
function s.buildIndustryAndRail()
local aL=d.totalHex
local fw={}for J,h in ipairs(F)do
d.pause(1)local q=h.cells[1];local a,b=bA(q)h.now=({0,1,2,4,7,10})[h.class]+av(q,81,h.class==1 and 1 or 3)-1
h.before=S(0,h.now-1);h.peak=h.pop;h.year=(d.base-46)+av(q,85,33)h.items,h.inputs,h.from={},{},{}
if h.now>0 then
local U,aM
for ag=S(0,b-6),aW(d.rows-1,b+6)do
for al=S(0,a-6),aW(d.cols-1,a+6)do
local bL=ag*d.cols+al+1
if aR[bL]and aI(bL)==h.country and not fw[bL]then
local eS=(al-a)^2+(ag-b)^2
if not aM or eS<aM then U=bL;aM=eS end
end
end
end
if U then fw[U]=true;h.mine=U;h.main=aR[U]==8 and 31 or aR[U]end
end
end
local de={}for c=1,aL do
if c%32==0 then d.pause(4)end
if aR[c]and av(c,144,100)<=38 then ds[c]=(aR[c]+av(c,145,7)-1)%8+1 end
if I(c)==nil and bB(c)>1 and(aH(c)==2 or(ax(c)and s.city(c).class==1))and av(c,151,100)<=28 then
bO[c]=(bB(c)==3 and c0(c)>=48)and 30 or 29
de[#de+1]=c
end
end
for J,h in ipairs(F)do
d.pause(1)local function cn(m,gq,gE)if d.tech(m)>d.base or#h.items>=h.now then return end
for J,bm in ipairs(h.items)do if bm==m then return end end
local e=#h.items+1;h.items[e]=m;h.inputs[e]=gq;h.from[e]=gE;return e
end
if h.mine then cn(h.main,nil,h.mine)end
if#de>0 and h.now>=2 and av(h.cells[1],131,3)==1 then
local ci=de[av(h.cells[1],132,#de)]local g=cn(bO[ci]==29 and 8 or 11,nil,ci)if g and bO[ci]==29 then local o=cn(28,g);if o then cn(9,o);cn(10,o)end end
end
for m=14,27 do cn(m)end
for m=1,10 do cn(m)end
h.now=#h.items
end
bV={}for k=1,d.nations do
local j=ai[k];local bu=F[j.cap]and F[j.cap].cells[1]if bu then
local o,cg,e={bu},{[bu]=0},1
while e<=#o do
if e%16==0 then d.pause(4)end
local c=o[e];e=e+1
for r=1,6 do
local m=at(c,r)if m and not cg[m]and bd[an(c,m)]then o[#o+1]=m;cg[m]=c end
end
end
for B,h in ipairs(F)do
d.pause(1)if(h.country==k and h.class>1 and B~=j.cap)or(h.country>k and j.adj[h.country]and ai[h.country].cap==B)then
local D=h.cells[1]
if cg[D]then
while D~=bu do
local bU=cg[D];bV[an(D,bU)]=true
if ax(D)then s.city(D).station=true;s.city(D).stop=D end
if ax(bU)then s.city(bU).station=true;s.city(bU).stop=bU end
D=bU
end
end
end
end
end
end
for k=1,d.nations do
local j=ai[k];j.plants=0
for J,B in ipairs(j.ids)do j.plants=j.plants+F[B].now end
j.focus=j.mines>j.grain and 2 or 1
end
end
function s.upgradeRoadsYearly()for B,l in ipairs(aS)do
local j=s.country(l[1])local z,t=s.city(l[1]),s.city(l[2])
local gT=(l.overload or 0)+(l.yearsLeft or 0)*10+l[3]*100
if z and t and not z.ghost and not t.ghost and(j.reserve or 0)>50000 then
if l.building then
l.yearsLeft=(l.yearsLeft or 1)-1
if l.yearsLeft<=0 then l[3]=l.building;l.building=nil;d.layerKey=nil end
elseif l[3]==2 and d.year>=1925 and(z.pop+t.pop)>45000 then
l.overload=(l.overload or 0)+1
if l.overload>=2 then l.building=3;l.yearsLeft=1;l.overload=0 end
elseif l[3]==3 and d.year>=1935 and j.developed and z.class>=3 and t.class>=3 then
l.overload=(l.overload or 0)+1
if l.overload>=2 then l.building=4;l.yearsLeft=3;l.overload=0 end
end
end
if(l.overload or 0)+(l.yearsLeft or 0)*10+l[3]*100~=gT then l.changed=true end
end
end
local fS={{2047,1022,508,248,112,112,248,508,1022},{1022,1795,1277,1493,1493,1501,1217,1279,768,510},{112,504,1020,1018,2041,2047,2047,1022,508},{16,56,124,254,511,254,124,56,16},
{248,508,1022,2047,1365,762,372,168,32},{508,1022,771,891,891,891,771,1022,508},{112,248,508,1022,2047,1795,1915,1795,2047},{28,62,127,957,2046,1787,2047,991,462},{112,248,886,1795,1025,1795,1022,376,112,32},{32,112,248,508,1022,2047,1987,1022,508,248},
{112,248,508,1022,2047,508,1022,2047,112,112},{32,178,250,32,438,254,32,438,254,32,32},{0,124,766,2047,2039,2047,766,124,0},{0,12,62,126,252,504,1008,2046,2047},{16,48,120,120,252,510,1023,1023,510,252},{32,112,112,248,2047,2047,112,112,508,216},
{1022,2047,1795,1795,2047,1911,2047,1022,396,774},}local function gu(c)if aR and aR[c]then return aR[c]end
local bb=I(c)if bb and bb~=0 and av(c,47,100)<=2 then return 15 end
if bO and bO[c]then return bO[c]-20 end
if bb~=nil then return 13 end
if not ax(c)then
local dW=aH(c)if dW==1 then return 11
elseif dW==2 and av(c,11,6)<=4 then return 12
elseif dW==4 then return 14 end
end
return nil
end
function s.drawMiniIcon(c,am,O)if not bk or not bk[c]then return end
local h=s.city(c)d.pic(I(c)~=nil and'sea'or h and(h.class==1 and'hut'or'place')or aO(c)==3 and'peak'or'pine',am,O)
end
local cZ={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}local dy
function s.drawMan(a,b,bo,v)v=v or 1
if not dy then
local aa={}for e=1,#cZ do aa[e]={};for m=1,#cZ[e],2 do aa[e][m]=cZ[e][m];aa[e][m+1]=cZ[e][m+1]-cZ[e][m]+1 end end
dy=d.mergeRuns(aa)end
for e=1,#dy do local l=dy[e];bo(a+l[1]*v,b+l[2]*v,l[3]*v,l[4]*v)end
end
local function f8(a,b,go)if d.follow then return end
local Q=go and(b-22)or b
d.cut(a-13,Q-21,27,30)d.ink(a-11,Q-19,23,23)
for e=0,8 do
local p=S(1,11-C(e*1.3))d.cut(a-p-2,Q+4+e,2*p+5,1)d.ink(a-p,Q+4+e,2*p+1,1)end
s.drawMan(a,Q-15,d.cut)end
local c_,cC=735,56
local fx=false
local Y=0
local function P(n)if#n<4 then return end
Y=Y+1
if d.g.polyline then d.g:polyline(n)
else for e=1,#n-3,2 do d.g:line(n[e],n[e+1],n[e+2],n[e+3])end end
end
local function bQ(a,b,p,q)Y=Y+1;d.ink(a,b,p,q)end
local function f4(M,E,V,W)if M>=0 and V>=0 and M<=479 and V<=479 and E>=0 and W>=0 and E<=575 and W<=575 then
return C(M+0.5),C(E+0.5),C(V+0.5),C(W+0.5)
end
local dg,dh,aC,aK=0,1,V-M,W-E
for v=1,4 do
local g=v==1 and-aC or v==2 and aC or v==3 and-aK or aK
local o=v==1 and M or v==2 and 479-M or v==3 and E or 575-E
if g==0 then if o<0 then return nil end
else
local l=o/g
if g<0 then if l>dh then return nil elseif l>dg then dg=l end
else if l<dg then return nil elseif l<dh then dh=l end end
end
end
return A(M+dg*aC),A(E+dg*aK),A(M+dh*aC),A(E+dh*aK)end
local function bg()return{id={},x={},y={},nb={},n=0}end
local function fB(ak,a,b)local aA=a*1024+b
local t=ak.id[aA]if not t then t=ak.n+1;ak.n=t;ak.id[aA]=t;ak.x[t],ak.y[t],ak.nb[t]=a,b,{}end
return t
end
local function ae(ak,M,E,V,W)M,E,V,W=f4(M,E,V,W)if not M or(M==V and E==W)then return end
local f,i=fB(ak,M,E),fB(ak,V,W)local bT=ak.nb[f]for e=1,#bT do if bT[e]==i then return end end
local bx=ak.nb[i]bT[#bT+1]=i;bx[#bx+1]=f
end
local function da(ak,n)for e=1,#n-3,2 do ae(ak,n[e],n[e+1],n[e+2],n[e+3])end end
local function bf(ak)local G,c7={},ak.nb
local function bo(t)if#G>=cC*2 then
local a,b=G[#G-1],G[#G]P(G);G={a,b}end
G[#G+1]=ak.x[t];G[#G+1]=ak.y[t]
end
local function gI(t)local L=c7[t]local k=#L
local p=L[k]if not p then return end
L[k]=nil
local i=c7[p]local y=#i
for e=1,y do if i[e]==t then i[e]=i[y];i[y]=nil;break end end
return p
end
local function fC(v)local aw={v}G={};bo(v)while#aw>0 do
local t=aw[#aw]local p=gI(t)
if p then aw[#aw+1]=p;bo(p)else
local e=#aw-1
while e>0 and#c7[aw[e]]==0 do e=e-1 end
if e==0 then break end
if#aw-e<=24 then for m=#aw-1,e,-1 do bo(aw[m])end
else P(G);G={};bo(aw[e])end
for m=#aw,e+1,-1 do aw[m]=nil end
end
end
P(G);G={}d.pause(1)end
for t=1,ak.n do if#c7[t]==1 then fC(t)end end
for t=1,ak.n do while#c7[t]>0 do fC(t)end end
end
local function ep(a,b,aa)local n,Z={},false
for e=1,#aa do
local f,i=a+aa[e][1],a+aa[e][2]if Z then f,i=i,f end
Z=not Z
local k=#n
n[k+1],n[k+2],n[k+3],n[k+4]=f,b+e-1,i,b+e-1
if#n>=cC*2 then P(n);n={i,b+e-1}end
end
P(n)end
local function ct()return{id={},x={},y={},nb={},n=0}end
local function fm(l,a,b)a,b=A(a),A(b)local aA=(a+2048)*8192+b+2048
local t=l.id[aA]if not t then t=l.n+1;l.n=t;l.id[aA]=t;l.x[t],l.y[t],l.nb[t]=a,b,{}end
return t
end
local function cw(l,M,E,V,W)local f,i=fm(l,M,E),fm(l,V,W)if f==i then return end
local bT=l.nb[f]for e=1,#bT do if bT[e]==i then return end end
bT[#bT+1]=i;l.nb[i][#l.nb[i]+1]=f
end
local function cx(l,bo,ey,df)df=df or 3
for t=1,l.n do
if t%50==0 then d.pause(2)end
local bx,a,b=l.nb[t],l.x[t],l.y[t]if#bx==2 then
local ay,az=(a+l.x[bx[1]])/2,(b+l.y[bx[1]])/2
local al,ag=(a+l.x[bx[2]])/2,(b+l.y[bx[2]])/2
local cq,cr=ay,az
for e=1,df do
local h=e/df
local ad=(1-h)*(1-h)*ay+2*h*(1-h)*a+h*h*al
local Q=(1-h)*(1-h)*az+2*h*(1-h)*b+h*h*ag
if e<df and ey>0 then
local q=(a*31+b*17+e*53)%7-3
ad,Q=ad+q*ey/3,Q+((q*5)%7-3)*ey/3
end
bo(cq,cr,ad,Q);cq,cr=ad,Q
end
else
for e=1,#bx do bo((a+l.x[bx[e]])/2,(b+l.y[bx[e]])/2,a,b)end
end
end
end
local function eU(n,a,b,q)
local p=A(q*0.42)local k=#n
local function g(f,i)n[k+1],n[k+2]=f,i;k=k+2 end
g(a-p,b-3);g(a-A(p*0.35),b-3-C(q/3));g(a-A(p*0.72),b-3-C(q/3))g(a-A(p*0.2),b-3-C(q*0.66));g(a-A(p*0.45),b-3-C(q*0.66));g(a,b-3-q)local Z=false
for K=2,q,2 do
local gJ=K<=q/3 and K/(q/3)*0.45 or K<=q*0.67 and 0.2+(K-q/3)/(q/3)*0.52 or 0.35+(K-q*0.67)/(q/3)*0.65
local f,i=a,a+A(p*gJ)if Z then f,i=i,f end
Z=not Z
g(f,b-3-q+K);g(i,b-3-q+K)end
g(a,b-3);g(a,b)end
local function fa(n,a,b,v)
local k=#n
local function g(f,i)n[k+1],n[k+2]=a+A(f*v),b+A(i*v);k=k+2 end
g(-1,0);g(-1,-5);g(-5,-5);g(-7,-8);g(-5,-11);g(-5,-14);g(-1,-16);g(3,-15);g(6,-12);g(7,-8);g(5,-5);g(1,-5)g(5,-6);g(6,-8);g(1,-7);g(6,-10);g(5,-12);g(1,-10);g(1,0)
end
local function bZ(aE)local e=1
if fx and#aE>4 then for m=#aE,1,-1 do if m%3==2 then table.remove(aE,m)end end end
while e<=#aE do
local h,k=aE[e],aE[e+1]local n={}local fc=k and not(h[4]and k[4])and dS(k[1]-h[1])<=24 and dS(k[2]-h[2])<=5
for m=e,fc and e+1 or e do
local z=aE[m]if z[4]then fa(n,z[1],z[2],z[3]/15)else eU(n,z[1],z[2],z[3])end
end
if#n<=cC*2 then P(n);e=e+(fc and 2 or 1)else
n={}if h[4]then fa(n,h[1],h[2],h[3]/15)else eU(n,h[1],h[2],h[3])end
P(n);e=e+1
end
end
end
local function bS(c,a,b,l,ex,ez,dw)local function m(e,k)return av(c,930+e+l,k)-1 end
local n={a-ex,b+l}for e=3,1,-1 do n[#n+1]=a-A(ex*e/4)+m(e,5)-2;n[#n+1]=b+A(l*e/4)-m(e+4,4)end
n[#n+1]=a;n[#n+1]=b
local function bD(K)return a+(K-b)*ez/l end
for e=1,4 do
local K=b+A(l*e/4)-(e<4 and m(e+8,4)or 0)local cB=A(bD(K))+(e<4 and m(e+12,4)-1 or 0)if dw and cB>dw(K)then break end
n[#n+1]=cB;n[#n+1]=K
end
P(n)n={}local Z=false
local by=a
for e=0,l-5,3 do
if e%9==6 then by=by-2 elseif e>0 then by=by+(e%2==0 and 1 or 2)end
by=S(a-2,aW(by,bD(b+e)-1))local aD=e<l*0.35 and l*0.62 or(l-e)*(0.55+m(e,5)/10)local bm,bn=by,b+e
while bn-b-e<aD and bn<b+l and not(dw and bm+ez/l*2>dw(bn+2))do bn=bn+2;bm=bm+ez/l*1.7 end
local f,i,j,r=by,b+e,bm,bn
if Z then f,i,j,r=j,r,f,i end
Z=not Z
local k=#n
n[k+1],n[k+2],n[k+3],n[k+4]=A(f),A(i),A(j),A(r)end
if#n>cC*2 then for e=#n,cC*2+1,-1 do n[e]=nil end end
P(n)if l>26 then
local aG,a5=a-A(ex*0.45),b+A(l*0.55)P({a-3,b+A(l*0.2),a-5,b+A(l*0.38),aG+3,a5-2,aG+2,a5+A(l*0.2),aG-3,b+A(l*0.9),aG+2,a5+A(l*0.2),aG+5,b+A(l*0.86),aG+3,a5-2})
end
end
local function g3(a,b,c4,ah,f_)local n,eu={},false
for f=-c4,c4,ah do n[#n+1]=a+f;n[#n+1]=b+(eu and-f_ or 0);eu=not eu end
P(n)end
local function T(a,b,n)local G={}for e=1,#n,2 do G[e]=a+n[e];G[e+1]=b+n[e+1]end
P(G)end
local function b6(a,b,p,q)local n={}for e=0,8 do
local h=e/8
n[#n+1]=a-p+A(2*p*h);n[#n+1]=b-A(q*math.sin(3.14*h)*(1.12-0.24*h))end
for e=7,3,-1 do
local h=e/8
local am,O=a-p+2*p*h,b-q*math.sin(3.14*h)*(1.12-0.24*h)local L=q*(0.25+0.09*(e%3)+0.05*e)
local k=#n
n[k+1],n[k+2],n[k+3],n[k+4],n[k+5],n[k+6]=A(am),A(O),A(am+3),A(O+L),A(am),A(O)end
P(n)end
local function eG(a,b,e)local aa=fS[e]if not aa then return end
local ak=bg()local function aQ(l,j)local t=aa[l];return t and j>=0 and(t>>j)&1==1 end
for l=1,#aa do
for j=0,10 do
if aQ(l,j)then
local ad,Q=a+j-5,b+l-6
if aQ(l,j+1)then ae(ak,ad,Q,ad+1,Q)end
if aQ(l+1,j)then ae(ak,ad,Q,ad,Q+1)end
end
end
end
bf(ak)end
local bj={}function bj.house(a,b,p,q,l,cV)Y=Y+1;d.cut(a,b-q,p,q)local n,Z={},false
for e=0,l do
local e1=A(e*0.8)local f,i=a-2+e1,a+p+1-e1
if Z then f,i=i,f end
Z=not Z
local k=#n
n[k+1],n[k+2],n[k+3],n[k+4]=f,b-q-e,i,b-q-e
end
P(n)local dP=b-C(q*0.55)P({a,b-q,a,b,a+p-1,b,a+p-1,b-q})for e=1,cV or 1 do bQ(a+A(p*e/((cV or 1)+1))-1,dP-1,2,3)end
end
function bj.block(a,b,p,q,gd)Y=Y+1;d.cut(a,b-q,p,q)P({a,b,a,b-q,a+p-1,b-q,a+p-1,b,a,b})P({a-1,b-q-1,a+p,b-q-1,a+p,b-q-2,a-1,b-q-2})local n,Z={},false
for cB=a+p-4,a+p-2 do
local f,i=b-q,b
if Z then f,i=i,f end
Z=not Z
n[#n+1]=cB;n[#n+1]=f;n[#n+1]=cB;n[#n+1]=i
end
P(n)for K=b-q+4,b-4,5 do
local a0={}for cB=a+3,a+p-7,4 do
a0[#a0+1]={cB,K}end
if#a0>0 then
local cf={}for e=1,#a0 do
local f,i=a0[e][1],a0[e][2]for J,t in ipairs({f,i,f,i+2,f,i})do cf[#cf+1]=t end
end
if#a0==1 then P(cf)else P({a0[1][1],K,a0[#a0][1]+1,K,a0[#a0][1]+1,K+1,a0[1][1],K+1})end
end
end
if gd then P({a+C(p/2),b-q,a+C(p/2),b-q-10,a+C(p/2)+8,b-q-8,a+C(p/2),b-q-6})end
end
function bj.church(a,b,p,q)Y=Y+1;d.cut(a,b-q,p,q)
P({a,b,a,b-q,a+p,b-q,a+p,b,a,b})local aa={}for e=0,q-1 do local o=C(e*(p/2+1)/q);aa[#aa+1]={-o,o}end
ep(a+C(p/2),b-2*q,aa)P({a+C(p/2),b-2*q,a+C(p/2),b-2*q-6,a+C(p/2),b-2*q-4,a+C(p/2)-2,b-2*q-4,a+C(p/2)+2,b-2*q-4})bQ(a+C(p/2)-1,b-q+3,2,4)
end
function bj.plant(a,b,k,q,gG)local p=k*10
Y=Y+1;d.cut(a,b-q,p,q)local n={a,b,a,b-q}for e=0,k-1 do
local f=a+e*10
for J,t in ipairs({f,b-q-6,f+10,b-q})do n[#n+1]=t end
end
n[#n+1]=a+p;n[#n+1]=b;n[#n+1]=a;n[#n+1]=b
P(n)
for e=0,k-1 do
local f=a+e*10
P({f+1,b-q,f+1,b-q-5,f+3,b-q,f+3,b-q-4,f+5,b-q})end
P({a+3,b-5,a+p-3,b-5,a+p-3,b-3,a+3,b-3})bQ(a+p-7,b-q-17,4,17)if gG then P({a+p-5,b-q-19,a+p-2,b-q-22,a+p+2,b-q-21,a+p+4,b-q-24,a+p+9,b-q-23,a+p+12,b-q-26,a+p+18,b-q-25,a+p+11,b-q-24,a+p+8,b-q-21,a+p+3,b-q-20,a+p,b-q-19,a+p-4,b-q-18})end
end
bj.stroke,bj.solid,bj.ink,bj.at,bj.trees,bj.hill=P,ep,bQ,T,bZ,b6
s.Art=bj
local eB={v1={39,42,'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.'},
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
}local function gK(cs,a,b)local r=eB[cs]local function cN(i)return i-(i>92 and 41 or 40)end
for e=1,#r[4],4 do
local g,o,p,q=r[4]:byte(e,e+3)local L=a+cN(g)-r[1]local l=aW(480,L+cN(p));L=S(0,L)if l>L then Y=Y+1;d.cut(L,b+cN(o)-r[2],l-L,cN(q))end
end
for p in r[3]:gmatch('%S+')do
local h={p:byte(1,-1)}for e=1,#h,2 do h[e],h[e+1]=a1(cN(h[e])-r[1]+a,0,479),cN(h[e+1])-r[2]+b end
P(h)end
end
local function fA(c,h)if h.ghost then return'gh'end
local ff,l=h.now>0 and b0(c)==1,av(c,77,6)if h.class==1 then return'v'..(l%3+1)end
if h.class==2 then return ff and't3'or't'..(l%2+1)end
if s.country(c).cap==ax(c)and b0(c)==1 then return'c4'end
return ff and l>2 and'c3'or'c'..(l%2+1)end
local fd=0
local function fz(c,h,cM)if h.ghost or h.class==1 or cM==0 or c==d.hero then return fA(c,h)end
if b0(c)==1 then return cM<3 and fA(c,h)or't3'end
if cM==1 then return't'..(av(c,77,6)%2+1)end
end
local function f3(bR)for cM=0,3 do
local k=0
for e=1,aV do
local a,c=bl[e]&0x1FF,(bl[e]>>19)&0xFFF
local h=d.on[1]and s.city(c)if h and(a>=26 and a<=453 or c==d.hero)then
local cs=fz(c,h,cM)if cs then local r=eB[cs];local J,j=r[3]:gsub('%S+','');k=k+j+#r[4]//4 else k=k+24 end
end
end
fd=cM
if k<=bR then return end
end
end
local function eR(c,a,b,h)local cs=not d.mapLite and fz(c,h,fd)if cs then gK(cs,a,b);return end
if h.ghost then T(a,b,{-8,6,-8,-4,-3,0,0,-7,4,-1,8,-5,8,6,-8,6});return end
local aZ=h.class>1
d.pic(aZ and'place'or'hut',a,b);Y=Y+(aZ and 24 or 9)end
local function f9(c,a,b,cE)local bb=I(c)local function l(e,k)return av(c,900+e,k)-1 end
if bb==0 then
local f,i=l(1,24)-12,l(2,16)-8
T(a+f,b-14+i,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});T(a-f,b+12+i,{-8,1,-4,-1,0,1,4,-1,8,1})if av(c,71,30)==1 then
T(a,b-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})T(a,b-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif bb then
for e=-2,2 do local L=24-math.abs(e)*5+l(e+5,6);T(a+l(e+9,8)-4,b+e*8,{-L,0,L,0})end
if ed(c)then T(a,b,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local cQ,bC=aO(c),aH(c)local d1=bB(c)==1
if cE then
if cQ==3 then bS(c,a-20,b-30,20,13,13);bS(c,a+21,b+4,19,13,13)elseif bC==1 then
bZ({{a-27,b-8,14,not d1 and l(1,3)==0},{a-14,b-19,14},{a+14,b-18,15},{a+27,b-8,13,not d1 and l(2,3)==0},{a-24,b+22,14},{a+23,b+23,14}})elseif cQ==2 then b6(a-18,b-12,13,9);b6(a+18,b+20,13,8)
elseif bC==2 then T(a,b,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});T(a,b,{10,22,26,13,30,16,14,25,10,22})elseif bC==3 then bZ({{a-20,b-12,13,true},{a+22,b+22,13,true}})end
return
end
if cQ==3 then
local aj=l(3,3)if aj==0 then
local a4,a_=a+18,b-8
bS(c,a-9,b-38,48,24,25,function(K)return K<a_ and 999 or a4-(K-a_)*15/30 end)bS(c,a4,a_,30,15,17)elseif aj==1 then
local a4,a_=a-14,b-14
bS(c,a4,a_,36,20,20)bS(c,a+14,b-34,30,13,18)P({a+8,b+4,a+14,b-2,a+20,b+5,a+28,b+14,a+20,b+7,a+23,b+14,a+16,b+3,a+17,b+12})
else
bS(c,a,b-40,34,18,20)bS(c,a-19,b-2,26,15,14);bS(c,a+18,b,25,14,15)end
if bC==1 then bZ({{a-6,b+29,12},{a+5,b+33,12},{a+30,b+22,11}})end
elseif bC==1 then
local aE={}local aa=cQ==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}
if cQ==2 then b6(a-12,b-20,18,12);b6(a+17,b-16,15,10)end
for o,dJ in ipairs(aa)do
for e=1,dJ[2]do
local gO=a+(e-(dJ[2]+1)/2)*dJ[3]+(o%2==0 and 4 or-4)+l(o*7+e,5)-2
aE[#aE+1]={A(gO),b+dJ[1]+l(o*5+e,5)-2,13+l(o*3+e,4),not d1 and l(o*11+e,4)==0}
end
end
bZ(aE)elseif cQ==2 then
b6(a+4,b-12,22,13);b6(a-16,b+8,19,12);b6(a+18,b+12,18,11)if bC==3 then bZ({{a-4,b+27,12,true},{a-28,b-8,12,true}})elseif bC==2 then T(a,b,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif bC==2 then
local function dD(bF,dB,p,q,c1,ah)local n,Z={},false
local function o(z,t)return A(a+bF+z+t*0.45),A(b+dB+t-z*0.22)end
local function g(z,t)local f,i=o(z,t);n[#n+1]=f;n[#n+1]=i end
g(0,0);g(p,0);g(p,q);g(0,q);g(0,0)for e=ah,(c1 and p or q)-1,ah do
local f,i=c1 and e or 0,c1 and 0 or e
local j,r=c1 and e or p,c1 and q or e
if Z then f,i,j,r=j,r,f,i end
Z=not Z
g(f,i);g(j,r)end
P(n)end
local aj=l(4,2)==0
dD(-34,-12,26,17,aj,4);dD(-4,-20,30,18,not aj,3);dD(-24,10,22,17,not aj,99);dD(3,3,25,18,aj,5)
if l(5,3)==0 then bj.house(a-18,b+20,10,6,5)else bZ({{a-14,b+24,12,true},{a-33,b+8,11,true}})end
elseif bC==3 then
for e=0,4 do T(a+({-24,4,24,-10,15})[e+1]+l(e,7)-3,b+({-10,-20,-6,12,18})[e+1]+l(e+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if l(8,3)>0 then bZ({{a-18,b+26,13,true},{a+3,b+2,14,true}})end
elseif bC==4 then
for e=0,2 do
local aC,aK=a+({-8,8,-10})[e+1],b+({-16,2,20})[e+1]T(aC,aK,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for e=0,3 do
local aC,aK,v=a+({-18,12,-6,22})[e+1],b+({-6,-14,20,14})[e+1],1+l(e+3,2)*0.3
local n={}for J,t in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do n[#n+1]=A(t*v)end
T(aC,aK,n)end
end
end
local function ec(aE,a,b,ab)local G={}if ab then
for e=1,#aE do local f,i=aE[e][1],aE[e][2];G[e]={{f,i},{f+(a-f)*0.3,i+(b-i)*0.3}}end
return G
end
local function f2(g,o)local n={}for e=0,4 do
local h=e/4
n[e+1]={(1-h)^2*g[1]+2*h*(1-h)*a+h*h*o[1],(1-h)^2*g[2]+2*h*(1-h)*b+h*h*o[2]}
end
return n
end
if#aE==1 then return{{aE[1],{a,b}}}end
G[1]=f2(aE[1],aE[2])local gm=G[1][3]for e=3,#aE do G[e-1]={aE[e],gm}end
return G
end
local function cO(n,ac)local G={}for e=1,#n do
local f,i=n[S(1,e-1)],n[aW(#n,e+1)]
local ck,cl=i[1]-f[1],i[2]-f[2]local aD=S(0.1,(ck*ck+cl*cl)^0.5)G[#G+1]=n[e][1]-cl/aD*ac;G[#G+1]=n[e][2]+ck/aD*ac
end
return G
end
local function dp(n,eV,gf)local bR=eV/2
for e=1,#n-1 do
local ay,az,al,ag=n[e][1],n[e][2],n[e+1][1],n[e+1][2]
local aD=((al-ay)^2+(ag-az)^2)^0.5
local r=bR
while r<aD do
local h=r/aD
gf(ay+(al-ay)*h,az+(ag-az)*h,-(ag-az)/aD,(al-ay)/aD)r=r+eV
end
bR=r-aD
end
end
local function eP()local bP,cS,bq,bW,a2,ew=bg(),bg(),bg(),bg(),bg(),bg()
local fl,fj,fk,cz=ct(),ct(),ct(),{}local br,cE={},{}local function bY(ak)return function(f,i,j,r)ae(ak,f,i,j,r)end end
for e=1,aV do
local aF=bl[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local bX,dI,dO,eY={},{},{},nil
if e%6==0 then d.pause(2)end
for r=1,6 do
local m,_=at(c,r),r%6+1
local aA=m and an(c,m)local M,E,V,W=a+b1[r],b+b2[r],a+b1[_],b+b2[_]if I(c)~=0 then
local ck,cl=(V-M)/46,(W-E)/46
ae(bP,M,E,M+ck*4,E+cl*4);ae(bP,V,W,V-ck*4,W-cl*4)end
if m and not br[aA]then
br[aA]=true
if bt[aA]then cw(fl,M,E,V,W)end
if(I(c)==nil)~=(I(m)==nil)then
cw(fj,M,E,V,W)local fD,dP=a,b
if I(c)==nil then fD,dP=a+b1[r]+b1[_],b+b2[r]+b2[_]end
for o=1,2 do
local ad,Q=o==1 and M or V,o==1 and E or W
local e5=(ad+2048)*8192+Q+2048
local v=cz[e5]or{0,0,ad,Q};cz[e5]=v
v[1],v[2]=v[1]+(fD-ad)/46,v[2]+(dP-Q)/46
end
cz[#cz+1]={M,E,V,W}elseif aI(c)~=aI(m)and I(c)==nil and I(m)==nil then cw(fk,M,E,V,W)end
end
if m then
local bG,e2=d.on[2]and bd[aA],d.on[3]and bV[aA]
local a4,a_=(M+V)/2,(E+W)/2
if bG then
if aS[bG].building or d.quality(bG)==6 then dO[#dO+1]={a4,a_}else bX[#bX+1]={a4,a_};if aS[bG][3]>=3 then eY=true end end
end
if e2 then dI[#dI+1]={a4,a_}end
if bG or e2 then cE[c]=true end
end
end
local ab=d.on[1]and ax(c)
if#dO>0 then
for J,g in ipairs(ec(dO,a,b,ab))do
dp(g,8,function(f,i,cd,ce)ae(bq,f-ce*2,i+cd*2,f+ce*2,i-cd*2)end)end
end
if#bX>0 then
for J,g in ipairs(ec(bX,a,b,ab))do
if d.mapLite then da(bq,cO(g,0));da(bq,cO(g,1))else da(bq,cO(g,2.5));da(bq,cO(g,-2.5))end
if eY and not d.mapLite then da(bq,cO(g,0))end
end
end
if#dI>0 then
for J,g in ipairs(ec(dI,a,b,ab))do
local ac=#bX>0 and 8 or 0
local cL
local ch={}local o=cO(g,ac)for q=1,#o,2 do ch[#ch+1]={o[q],o[q+1]}end
cL=ch[1]dp(ch,6,function(f,i,cd,ce)
ae(bW,cL[1],cL[2],f,i);ae(bW,f,i,f+cd*3,i+ce*3);ae(bW,f,i,f-cd*3,i-ce*3)cL={f,i}end)ae(bW,cL[1],cL[2],ch[#ch][1],ch[#ch][2])end
end
end
cx(fl,function(f,i,j,r)ae(cS,f-1,i-1,j-1,r-1);ae(cS,f+1,i+1,j+1,r+1)end,3)
cx(fj,function(f,i,j,r)ae(a2,f,i,j,r);ae(a2,f,i+1,j,r+1)end,2.5)cx(fk,function(f,i,j,r)local cd,ce=(r-i)*0.12,(f-j)*0.12
ae(bP,f,i,f+(j-f)*0.6,i+(r-i)*0.6);ae(bP,f+cd,i+ce,f+(j-f)*0.6+cd,i+(r-i)*0.6+ce)end,0)for o=5,d.mapLite and 0 or 15,5 do
local l=ct()for J,v in ipairs(cz)do
local f,i=cz[(v[1]+2048)*8192+v[2]+2048],cz[(v[3]+2048)*8192+v[4]+2048]local e6,e8=S(0.3,(f[1]^2+f[2]^2)^0.5),S(0.3,(i[1]^2+i[2]^2)^0.5)cw(l,f[3]+f[1]/e6*o,f[4]+f[2]/e6*o,i[3]+i[1]/e8*o,i[4]+i[2]/e8*o)
end
cx(l,o==15 and function(f,i,j,r)if C(f+i)%3>0 then ae(ew,f,i,j,r)end end or bY(ew),1)end
bf(a2);bf(cS);bf(bq);bf(bW);bf(bP);bf(ew)local bv,b7,eZ
if not d.mapLite then f3(c_-100-Y)end
for e=1,aV do
local aF=bl[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local h=d.on[1]and s.city(c)if e%8==0 then d.pause(2)end
if h and a>=26 and a<=453 and c~=d.hero then eR(c,a,b,h)end
if h and c==d.hero then eR(c,a,b,h)end
if d.Great and a>=34 and a<=445 then d.Great.mark(c,a,b,T)end
if h and b0(c)==1 and a>=26 and a<=440 and d.Town and d.person and#d.Town.tags(ax(c))>0 then
Y=Y+1;d.cut(a+19,b-37,17,20);bQ(a+21,b-36,2,20);bQ(a+23,b-36,11,8)end
if c==d.sel then
for o=0.94,0.84,-0.05 do
local n={}for r=1,7 do local _=(r-1)%6+1;n[#n+1]=a1(A(a+b1[_]*o),0,479);n[#n+1]=A(b+b2[_]*o)end
P(n)end
end
if c==d.hero then bv,b7,eZ=a,b,h end
for r=1,6 do
local m=at(c,r)if m and c<m and cT[an(c,m)]then
local ck,cl=b1[r]+b1[r%6+1],b2[r]+b2[r%6+1]for q=1,3 do
local ad,Q=A(a+ck*q/4),A(b+cl*q/4)if ad>3 and ad<476 then bQ(ad-2,Q-2,5,5)end
end
end
end
end
local gv=((d.follow and 540 or c_)-Y)/S(1,aV)fx=gv<10
local e3=1
for J,o in ipairs({17,19,23})do if aV%o~=0 then e3=o;break end end
for k=1,aV do
if Y>=(d.follow and 540 or c_)then break end
if k%4==0 then d.pause(2)end
local e=(k*e3)%aV+1
local aF=bl[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
local ab=d.on[1]and ax(c)if a>=34 and a<=445 then
local el=d.on[4]and gu(c)if el then
local al,ag=ab and a-24 or a,ab and b+18 or b
eG(al,ag,el)if ds and ds[c]then T(al+10,ag,{-3,0,3,0,0,0,0,-3,0,3})end
if d4 and d4[c]then T(al,ag,{-9,8,9,-8})end
elseif d.on[5]and not ab and c~=d.hero and d.mapLite then
local bF=cE[c]and 20 or 0
if I(c)==0 then if c%3==0 then T(a,b,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif I(c)then T(a,b,{-14,0,14,0})elseif aO(c)==3 then T(a-bF,b-bF/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})
elseif aH(c)==1 then bZ({{a-bF-6,b+8,13},{a-bF+7,b+9,12}})elseif aO(c)==2 then T(a-bF,b+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
elseif d.on[5]and not ab and c~=d.hero and not(d.Great and d.Great.busy(c))then
f9(c,a,b,cE[c])end
if ab and d.on[3]and F[ab]and F[ab].stop==c and not F[ab].ghost and not el then eG(a+25,b+20,17)end
if d.on[7]and d.on[2]and cE[c]and not ab and c~=d.hero then
local U
for r=1,6 do
local m=at(c,r);local bX=m and bd[an(c,m)]if bX and(not U or aS[bX][3]>aS[U][3])then U=bX end
end
if U then Y=Y+3;d.cut(a-26,b-11,53,23);d.box(a-26,b-11,53,23);d.text(a-25,b-9,s.roadname(U),51,16,true)end
end
if d.on[6]then
local e_=d.heat(c)if e_<=0 then T(a+20,b-20,{-6,0,6,0,0,0,-3,-5,3,5,0,0,3,-5,-3,5})elseif e_<25 then T(a+20,b-20,{-8,3,-8,-1,-4,-2,-2,-6,3,-6,5,-2,8,-1,8,3,-8,3})else T(a+20,b-20,{-3,-3,3,-3,3,3,-3,3,-3,-3,-6,-6,-3,-3,3,-3,6,-6,3,-3,3,3,6,6,3,3,-3,3,-6,6})end
end
end
end
if bv and bv>16 and bv<463 then f8(bv,b7,eZ)end
end
local function eQ()local aG,a5=460/d.cols,452/d.rows
local d0,dX,cS,bq,bW,e7=bg(),bg(),bg(),bg(),bg(),bg()local fo,fn,dd=ct(),ct(),ct()
local aJ,aa,eE=d.cols,d.rows,d.totalHex
local function fh(c)local f,i=(c-1)%aJ,(c-1)//aJ;return 10.001+(f+0.25+i%2*0.5)*aG,110.001+(i+0.5)*a5 end
local bm,bn={},{};for r=1,4 do bm[r],bn[r]=b1[r]*aG/80,b2[r]*a5/69 end
local gC,gB=d.on[2],d.on[3]
for c=1,eE do
if c%60==0 then d.pause(4)end
local f,i=(c-1)%aJ,(c-1)//aJ
local a,b=10.001+(f+0.25+i%2*0.5)*aG,110.001+(i+0.5)*a5
local cK=aU[c]local bb,bL=(cK>>15)&0x3F,cK&0xF
for r=1,3 do
local _=r+1
local m
if r==1 then if f+1<aJ then m=c+1 end
elseif i+1<aa then local j=f+i%2-(r==3 and 1 or 0);if j>=0 and j<aJ then m=(i+1)*aJ+j+1 end end
if m then
local aA=c*(eE+1)+m
local q=aU[m]local dk=(q>>15)&0x3F
local eo=(bb==0)~=(dk==0)local a2=not eo and bb==0 and dk==0 and bL~=q&0xF
if eo or a2 or bt[aA]then
local M,E,V,W=a+bm[r],b+bn[r],a+bm[_],b+bn[_]if eo then cw(fo,M,E,V,W)elseif a2 then cw(fn,M,E,V,W)end
if bt[aA]then cw(dd,M,E,V,W)end
end
local dM,gM=gC and bd[aA],gB and bV[aA]local bp,ba=a+bm[r]+bm[_],b+bn[r]+bn[_]if dM and d.quality(dM)~=6 then
ae(bq,a,b,bp,ba);ae(bq,a,b,a,b+1);ae(bq,a,b+1,bp,ba+1)end
if gM then
ae(bW,a+2,b+3,bp+2,ba+3)
local a4,a_=(a+bp)/2+2,(b+ba)/2+3
if d.totalHex<=1200 then ae(bW,a4,a_,a4-(ba-b)*0.2,a_+(bp-a)*0.2)end
end
end
end
if bb>1 then ae(e7,a-aG/3,b,a+aG/3,b)end
end
local aw=d.totalHex>1200 and 2 or 3
cx(fo,function(f,i,j,r)ae(d0,f,i,j,r);ae(d0,f,i+1,j,r+1)end,1,aw)
cx(dd,function(f,i,j,r)ae(cS,f,i,j,r)end,1,aw)local d2=0
cx(fn,function(f,i,j,r)d2=d2+1;if d2%3>0 then ae(dX,f,i,j,r);ae(dX,f+1,i,j+1,r)end end,0,2)bf(d0);bf(bq);bf(dX);bf(cS);bf(e7);bf(bW)
local gL=next(cT)~=nil
for e=1,aV do
local aF=bl[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
if d.on[1]and ax(c)and b0(c)==1 then
local aZ=s.city(c).class>=3
bQ(a-(aZ and 3 or 2),b-(aZ and 3 or 2),aZ and 7 or 5,aZ and 7 or 5)if s.country(c).cap==ax(c)then Y=Y+1;d.box(a-6,b-6,13,13)end
end
if e%100==0 then d.pause(3)end
if gL then for r=1,3 do local m=at(c,r);if m and cT[an(c,m)]then bQ(a-1,b-1,4,4)end end end
if c==d.hero then d.cut(a-10,b-27,21,22);d.ink(a-9,b-26,19,18);s.drawMan(a,b-24,d.cut);ep(a,b-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
if c==d.sel then Y=Y+1;d.box(a-8,b-8,17,17)end
end
for i=1,d.rows-1,2 do
local n={}d.pause(2)for f=0,d.cols do
local c=f<d.cols and 1+f+i*d.cols
if c and I(c)==0 and Y<c_ then
local a,b=fh(c)local k=#n
n[k+1],n[k+2],n[k+3],n[k+4]=A(a-aG*0.25),A(b+1),A(a+aG*0.25),A(b-1)
if#n>=cC*2 then P(n);n={}end
else P(n);n={}end
end
end
if d.on[5]then
local gb=S(1,C(d.totalHex/700))for k=1,d.totalHex do
if Y>=(d.follow and 540 or c_)then break end
local c=(k*37)%d.totalHex+1
if k%60==0 then d.pause(3)end
if I(c)==nil and not ax(c)and av(c,5,gb)==1 then
local a,b=fh(c);a,b=A(a),A(b)if aO(c)==3 then P({a-5,b+4,a-1,b-4,a+5,b+4,a+2,b-1,a+1,b+3,a,b-2})elseif aH(c)==1 then P({a-3,b+3,a-3,b-3,a-5,b+1,a-1,b+1,a-3,b-3});P({a+3,b+5,a+3,b-1,a+1,b+3,a+5,b+3,a+3,b-1})
elseif aO(c)==2 and c%2==0 then P({a-5,b+2,a-2,b-1,a+2,b-1,a+5,b+2})end
end
end
end
end
function s.prepare()if d.screen~='map'and d.screen~='world'then
if aV>64 then bl={};aV=0 end
return
end
if not bk then return end
local aZ=(d.screen=='world')local e4=table.concat({d.screen,d.center,d.sel,d.hero,d.encode(),d.year,d.debug and 1 or 0,d.follow and d.follow.key or 0},':')
if d.layerKey==e4 and ca then return end
local am,O=bA(d.center)local ei=a1(am*80+O%2*40,200,d.cols*80-240)O=a1(O,3,d.rows-4)cT={};aV=0;dv={}if aZ then for k=1,d.nations do dv[k]={x=0,y=0,k=0}end end
local cJ=d.sel
if d.follow then
cJ=nil
for e=d.follow.at,#d.follow.path-1 do cT[an(d.follow.path[e],d.follow.path[e+1])]=true end
end
while cJ and s.routeParent(cJ)do
local g=s.routeParent(cJ)cT[an(cJ,g)]=true;cJ=g
end
for c=1,d.totalHex do
if c%200==0 then d.pause(3)end
local f,i=bA(c)local a,b=240+f*80+i%2*40-ei,319+(i-O)*69
if aZ then
a,b=A(10+(f+0.25+i%2*0.5)*460/d.cols),A(110+(i+0.5)*452/d.rows)local L=dv[aI(c)];if L then L.x=L.x+a;L.y=L.y+b;L.k=L.k+1 end
end
if a>=0 and a<480 and b>=107 and(aZ or b<=(d.follow and 470 or 530))then
aV=aV+1
bl[aV]=(a&0x1FF)|((b&0x3FF)<<9)|(c<<19)end
end
for e=aV+1,#bl do bl[e]=nil end
d.tiles=bl;d.tileCount=aV
if ctx and ctx.layers and ca~=false then
local aP=d.g
local a9=pcall(function()if not ca then ca=ctx.layers:create(480,576)end
local k,aq=0,{}d.g={polyline=function(J,g)k=k+1;aq[k]=g end,rect=function(J,a,b,p,q,aj)aq[k+1],aq[k+2],aq[k+3],aq[k+4],aq[k+5]=a,b,p,q,aj or 0;k=k+5 end,line=function(J,f,i,j,r)k=k+1;aq[k]={f,i,j,r}end,text=function(J,a,b,v,aj)aq[k+1],aq[k+2],aq[k+3],aq[k+4]=v,a,b,aj or 0;k=k+4 end,
}Y=0
if aZ then eQ()else eP()end
d.g=aP
ca:draw(function(cb)cb:clear(0)local e=1
while e<=k do
local ac=aq[e]local h=type(ac)if h=='table'then
if#ac==4 or not cb.polyline then for o=1,#ac-3,2 do cb:line(ac[o],ac[o+1],ac[o+2],ac[o+3])end else cb:polyline(ac)end
e=e+1
elseif h=='string'then
local aj=aq[e+3]if aj==0 then cb:text(aq[e+1],aq[e+2],ac)else cb:text(aq[e+1],aq[e+2],ac,aj)end
e=e+4
else
local aj=aq[e+4]if aj==0 then cb:rect(ac,aq[e+1],aq[e+2],aq[e+3])else cb:rect(ac,aq[e+1],aq[e+2],aq[e+3],aj)end
e=e+5
end
end
end)end)d.g=aP
if a9 then d.layerKey=e4 else ca=false end
end
end
function s.showmap(aZ)if ca then
d.g:image(ca,0,0)else
Y=0
if aZ then eQ()else eP()end
end
if aZ and d.on[1]then
for k,L in ipairs(dv)do
if L.k>0 then
local a,b=a1(A(L.x/L.k),62,418),a1(A(L.y/L.k),130,520)
d.cut(a-58,b-13,117,27);d.box(a-58,b-13,117,27)d.bold(a-55,b-10,s.title(ai[k]),111,17,true)end
end
elseif not aZ then
if d.on[1]then
for e=1,aV do
local aF=bl[e]local a,b,c=aF&0x1FF,(aF>>9)&0x3FF,(aF>>19)&0xFFF
if ax(c)and b0(c)==1 and b>=118 and b<=524 then
local ag=b+18;local al=a1(a-52,6,ag>298 and 314 or 366)d.cut(al-1,ag-1,107,26);d.card(al,ag,105,24,function()d.sel=c;d.layerKey=nil end)d.bold(al+3,ag+2,s.title(s.city(c)),99,17,true)end
end
end
local eM=I(d.center)==nil and ai[aI(d.center)]or nil
if eM then
d.cut(10,84,134,30);d.card(10,84,133,29)d.ink(16,90,6,17);d.ink(22,90,5,8)d.bold(32,87,s.title(eM),106,19)end
d.cut(10,544,78,24);d.box(10,544,78,24)d.text(12,546,dQ('10 '),74,16,true)end
end
function s.travel(X,T,fe)
local v,j,L,q,k=d.screen,d.center,d.sel,d.hero,d.hitCount
local c=X[T]d.screen,d.center,d.sel,d.hero='map',c,c,c
d.follow={path=fe and{}or X,at=T,key=(fe and'p'or'r')..T..'.'..X[#X]}local a9,_=pcall(function()s.prepare();if not d.dry then s.showmap(false)end end)
d.screen,d.center,d.sel,d.hero,d.follow,d.hitCount=v,j,L,q,nil,k
if not a9 then error(_,0)end
if d.dry then error('ready',0)end
local am,O=bA(c)local ei=a1(am*80+O%2*40,200,d.cols*80-240)O=a1(O,3,d.rows-4)return function(e)local f,i=bA(e);return 240+f*80+i%2*40-ei,319+(i-O)*69 end
end
function s.roadPath(as,a9)local o,cg,e={as},{[as]=0},1
while e<=#o do
local c=o[e];e=e+1
if c~=as and a9(c)then local G={};while c~=0 do G[#G+1]=c;c=cg[c]end;return G end
for r=1,6 do local m=at(c,r);if m and not cg[m]and bd[an(c,m)]then o[#o+1]=m;cg[m]=c end end
end
end
function s.layRail(X)for e=1,#X do
local c=X[e]if e>1 then bV[an(c,X[e-1])]=true end
local h=s.city(c);if h and not h.ghost then h.station=true;h.stop=h.stop or c end
end
s.buildNets();d.layerKey=nil
end
function s.paveRoad(X,b9)
for e=2,#X do local l=aS[bd[an(X[e],X[e-1])]];if l and l[3]<b9 then l[3]=b9;l.building=nil;l.changed=true end end
d.layerKey=nil
end
function s.packWorldDelta()if not F or d.year<=d.base then return''end
local G,dc={},{}for c=1,#F do
local h=F[c]G[c]=string.format('%d',h.live or h.pop)end
for B,l in ipairs(aS)do
if l.changed then
dc[#dc+1]=string.format('%d:%d:%d:%d:%d',B,l[3],l.overload or 0,l.building or 0,l.yearsLeft or 0)end
end
return table.concat(G,';')..'|'..table.concat(dc,';')
end
s.Cities=function()return F end
s.Countries=function()return ai end
s.drawCost=function()return Y end
s.Roads=function()return aS end
s.Events=function()return c2 end
s.Lakes=function()return b_ end
d.World=s
aT.reg('world',s)
end
do
local d=aT.V
local C,aW,S,A=aT.math.fl,aT.math.min,aT.math.max,aT.math.round
local R={out={},lod=0}d.Iso=R
local bI,a7=16,30
local a8={}local a3,b3,aY,b4,bJ={},0,0,479,799
local bv,b7,bF,dB=40,25,240,190
local eI,eJ=0,0
local dl=(1<<a7)-1
function R.begin(gX,bc,M,E,p,q,am,O)b3,aY,b4,bJ=gX,bc,M,E
bv,b7,bF,dB=p,q,am,O
a3={}for e=0,(E-bc+1)*bI do a3[e]=0 end
a8={}for e=0,(E-bc+1)*bI do a8[e]=0 end
R.out={}end
function R.at(z,t)eI,eJ=z,t end
local function af(z,t,u)z,t=z+eI,t+eJ;return bF+(z-t)*bv,dB+(z+t)*b7-(u or 0)end
R.P=af
local cW=0
local bi,aH={},{}local function a0(g,k,K)local f,i=1e9,-1e9
local ad,Q=g[k-1],g[k]for e=1,k,2 do
local bp,ba=g[e],g[e+1]if(Q<=K and ba>=K)or(ba<=K and Q>=K)then
local a,u=ad,bp
if Q~=ba then a=ad+(K-Q)*(bp-ad)/(ba-Q);u=a end
if a<f then f=a end;if u<f then f=u end;if a>i then i=a end;if u>i then i=u end
end
ad,Q=bp,ba
end
return f,i
end
local function bw(g)local k=#g
local c6,c5=1e9,-1e9
for e=2,k,2 do local b=g[e];if b<c6 then c6=b end;if b>c5 then c5=b end end
local bc,E=S(aY,C(c6+0.5)),aW(bJ,C(c5+0.5))if bc>E then return end
cW=cW+(E-bc)*3
for b=bc,E do bi[b],aH[b]=1e9,-1e9 end
local ad,Q=g[k-1],g[k]for e=1,k,2 do
local bp,ba=g[e],g[e+1]local ap,aB,aN,aX=ad,Q,bp,ba
if aB>aX then ap,aB,aN,aX=aN,aX,ap,aB end
local as,bY=-(-aB//1)|0,aX//1|0
if as<bc then as=bc end;if bY>E then bY=E end
if aB==aX then
if as==bY then
if aN<ap then ap,aN=aN,ap end
if ap<bi[as]then bi[as]=ap end;if aN>aH[as]then aH[as]=aN end
end
elseif as<=bY then
local r=(aN-ap)/(aX-aB)local a=ap+(as-aB)*r
for b=as,bY do
if a<bi[b]then bi[b]=a end;if a>aH[b]then aH[b]=a end
a=a+r
end
end
ad,Q=bp,ba
end
if bc<c6 then bi[bc],aH[bc]=a0(g,k,c6)end
if E>c5 then bi[E],aH[E]=a0(g,k,c5)end
local T=(bc-aY)*bI
for b=bc,E do
local f,i=(bi[b]+0.5)//1|0,(aH[b]+0.5)//1|0
if f<0 then f=0 end;if i>479 then i=479 end
if f<=i then
local cU,dN=T+f//a7,T+i//a7
local y,_=dl<<(f%a7)&dl,dl>>(a7-1-i%a7)if cU==dN then a3[cU]=a3[cU]|(y&_)
else
a3[cU]=a3[cU]|y
for p=cU+1,dN-1 do a3[p]=dl end
a3[dN]=a3[dN]|_
end
end
T=T+bI
end
end
R.mark=bw
local D
local function dn(a,b)local k=#D
if k>=112 then local as=D;D={as[k-1],as[k]};k=2;R.out[#R.out+1]=D end
D[k+1]=a;D[k+2]=b
end
local function bz(a,b)D={a,b};R.out[#R.out+1]=D end
local function dL(a,b)local k=#D;if D[k-1]~=a or D[k]~=b then dn(a,b)end end
local function X(g)if cW>2500 then cW=0;d.pause(8)end
local a3,a8,b3,aY,b4,bJ=a3,a8,b3,aY,b4,bJ
local aQ=false
local aN,aX=(g[1]+0.5)//1|0,(g[2]+0.5)//1|0
for e=3,#g-1,2 do
local ap,aB=aN,aX
aN,aX=(g[e]+0.5)//1|0,(g[e+1]+0.5)//1|0
local aC,aK=aN-ap,aX-aB
local k,y=aC<0 and-aC or aC,aK<0 and-aK or aK
if y>k then k=y end
cW=cW+k+2
local dH=e==3 and 0 or 1
if aB<aY and aX<aY or aB>bJ and aX>bJ or ap<b3 and aN<b3 or ap>b4 and aN>b4 then
aQ=false
elseif ap<b3 or aN<b3 or ap>b4 or aN>b4 or aB<aY or aX<aY or aB>bJ or aX>bJ then
local aG,a5=k>0 and aC/k or 0,k>0 and aK/k or 0
local cq,cr=ap,aB
for o=dH,k do
local a,b=(ap+aG*o+0.5)//1|0,(aB+a5*o+0.5)//1|0
local p,bK=0,0
local d6=a>=b3 and a<=b4 and b>=aY and b<=bJ
if d6 then p=(b-aY)*bI+a//a7;bK=1<<(a%a7);d6=a3[p]&bK==0 end
if d6 then
if not aQ then bz(a,b);aQ=true end
a8[p]=a8[p]|bK
elseif aQ then dL(cq,cr);aQ=false end
cq,cr=a,b
end
elseif aC==0 then
local ah=aK<0 and-1 or 1
local bK,ga=1<<(ap%a7),ah*bI
local p=(aB+ah*dH-aY)*bI+ap//a7
for o=dH,k do
if a3[p]&bK==0 then
if not aQ then bz(ap,aB+ah*o);aQ=true end
a8[p]=a8[p]|bK
elseif aQ then dL(ap,aB+ah*(o-1));aQ=false end
p=p+ga
end
else
local aG,a5=aC/k,aK/k
local dt,du=ap+0.5,aB-aY+0.5
for o=dH,k do
local a,b=(dt+aG*o)//1|0,(du+a5*o)//1|0
local p,bK=b*bI+a//a7,1<<(a%a7)
if a3[p]&bK==0 then
if not aQ then bz(a,b+aY);aQ=true end
a8[p]=a8[p]|bK
elseif aQ then dL((dt+aG*(o-1))//1|0,((du+a5*(o-1))//1|0)+aY);aQ=false end
end
end
if aQ then dL(aN,aX)end
end
end
R.path=X
local function a2(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=af(h[e],h[e+1],h[e+2])end
X(g)end
R.line=a2
local function co(h)local g={}for e=1,#h,3 do g[#g+1],g[#g+2]=af(h[e],h[e+1],h[e+2])end
bw(g)end
R.cover=co
local function eb(ay,az,al,ag,am,O,aC,aK,ah)if R.lod>0 then ah=ah+R.lod end
local aD=S(math.abs(al-ay),math.abs(ag-az),math.abs(am-aC))
local k=C(aD/ah)if k<1 then return end
local g,Z={},false
for e=1,k do
local h=e/(k+1)local M,E,V,W=ay+(al-ay)*h,az+(ag-az)*h,aC+(am-aC)*h,aK+(O-aK)*h
if Z then M,E,V,W=V,W,M,E end
Z=not Z
g[#g+1]=M;g[#g+1]=E;g[#g+1]=V;g[#g+1]=W
end
X(g)end
R.hatch=eb
local function cv(f,i,j,r,ah)local ay,az=af(f[1],f[2],f[3]);local al,ag=af(i[1],i[2],i[3]);local am,O=af(j[1],j[2],j[3]);local aC,aK=af(r[1],r[2],r[3])eb(ay,az,al,ag,am,O,aC,aK,ah)end
local function gW(ay,az,al,ag,u,q,k,p)
local g={}local aD=al-ay
for e=1,k do
local j=ay+aD*e/(k+1)-p/2
for o=0,p-1 do
local a=j+o
local b=az+(ag-az)*(a-ay)/aD-u
local f,i=b,b-q
if o%2==1 then f,i=i,f end
g[#g+1]=a;g[#g+1]=f;g[#g+1]=a;g[#g+1]=i
end
if p%2==1 then local a=j+p-1;g[#g+1]=a;g[#g+1]=az+(ag-az)*(a-ay)/aD-u end
end
if#g>=4 then X(g)end
end
local function gS(H,N,x,w,a6,ar,ac)ac=ac or{}local cq,cr=af(H,w,a6);local a4,a_=af(x,w,a6);local by,fq=af(x,N,a6)local q=ar-a6
local aj=ac.fl or 1
local d5=q/aj
local gU=S(2,aW(ac.wh or 5,C(d5*0.5)))if(ac.nl or 0)>0 then for e=0,aj-1 do gW(cq,cr,a4,a_,e*d5+d5*0.32,gU,ac.nl,ac.w or 2)end end
if(ac.dark or 3)>0 then eb(a4,a_,by,fq,by,fq-q,a4,a_-q,ac.dark or 3)end
a2({H,w,a6,x,w,a6,x,N,a6,x,N,ar,x,w,ar,x,w,a6,x,w,ar,H,w,ar,H,w,a6})co({H,w,a6,x,w,a6,x,N,a6,x,N,ar,x,w,ar,H,w,ar})end
R.walls=gS
local function ge(H,N,x,w,u,bh)
bh=bh or 0.06
a2({H,w,u,H,N,u,x,N,u,x,w,u,H,w,u})if bh>0 then a2({H+bh,w-bh,u,H+bh,N+bh,u,x-bh,N+bh,u,x-bh,w-bh,u,H+bh,w-bh,u})end
co({H,w,u,H,N,u,x,N,u,x,w,u})end
R.flat=ge
local function gh(H,N,x,w,u,l,f1,ah)
local _=0.035
H,N,x,w=H-_,N-_,x+_,w+_
ah=ah or 3
if f1=='v'then
local y=(H+x)/2
cv({x,w,u},{x,N,u},{y,N,u+l},{y,w,u+l},S(2,ah-1))a2({H,w,u,x,w,u,y,w,u+l,H,w,u,y,w,u+l,y,N,u+l,x,N,u,x,w,u})co({H,w,u,x,w,u,x,N,u,y,N,u+l,y,w,u+l})
else
local y=(N+w)/2
cv({H,w,u},{x,w,u},{x,y,u+l},{H,y,u+l},ah+2)cv({x,w,u},{x,N,u},{x,y,u+l},{x,y,u+l},2)a2({x,N,u,x,w,u,x,y,u+l,x,N,u,x,w,u,H,w,u,H,y,u+l,x,y,u+l})co({H,w,u,x,w,u,x,N,u,x,y,u+l,H,y,u+l})
end
end
R.gable=gh
local function gi(H,N,x,w,u,l,ah)local _=0.035
H,N,x,w=H-_,N-_,x+_,w+_
local cG,cH=x-H,w-N
local f,i,j,r
if cG>=cH then f,i,j,r=H+cH/2,N+cH/2,x-cH/2,N+cH/2 else f,i,j,r=H+cG/2,w-cG/2,H+cG/2,N+cG/2 end
ah=ah or 3
local dC,cf={f,i,u+l},{j,r,u+l}if cG>=cH then
cv({H,w,u},{x,w,u},cf,dC,ah+2);cv({x,w,u},{x,N,u},cf,cf,2)a2({H,w,u,x,w,u,x,N,u,j,r,u+l,x,w,u,j,r,u+l,f,i,u+l,H,w,u})co({H,w,u,x,w,u,x,N,u,j,r,u+l,f,i,u+l})else
cv({H,w,u},{x,w,u},dC,dC,ah+2);cv({x,w,u},{x,N,u},cf,dC,2)
a2({H,w,u,x,w,u,x,N,u,j,r,u+l,f,i,u+l,x,w,u,f,i,u+l,H,w,u})co({H,w,u,x,w,u,x,N,u,j,r,u+l,f,i,u+l})end
end
R.hip=gi
local function gx(z,t,l,ao,a6,ar,bu,eO)local a,b=af(z,t,0)local e=b7/bv
local g={}local function eF(am,O,dd,as,bY,k)for o=0,k do local f=as+(bY-as)*o/k;g[#g+1]=am+dd*math.cos(f);g[#g+1]=O+dd*e*math.sin(f)end end
local k=l>=7 and 8 or 4
if bu=='dome'or bu=='cone'then
local o={}local q=bu=='dome'and ao or ao*2
if bu=='dome'then for m=0,8 do local f=math.pi*(1-m/8);o[#o+1]=a+ao*math.cos(f);o[#o+1]=b-ar-q*math.sin(f)end
else o={a-ao-1,b-ar,a,b-ar-q,a+ao+1,b-ar}end
for m=1,aW(4,C(ao/2))do local f=m/(C(ao/2)+1);local h=bu=='dome'and(1-f*f)^0.5 or 1-f
o[#o+1]=a+ao*f;o[#o+1]=b-ar+1;o[#o+1]=a+ao*f;o[#o+1]=b-ar-q*h;o[#o+1]=a+ao*f;o[#o+1]=b-ar+1 end
X(o)local y={}if bu=='dome'then for m=0,8 do local f=math.pi*(1-m/8);y[#y+1]=a+ao*math.cos(f);y[#y+1]=b-ar-q*math.sin(f)end else y={a-ao-1,b-ar,a,b-ar-q,a+ao+1,b-ar}end
bw(y)else
eF(a,b-ar,ao,0,2*math.pi,2*k);X(g);bw(g);g={}end
if(eO or 2)>0 and l>=2 then
local o,Z={},false
local f=l*0.25
while f<l do
local h=f/l
local K=(1-h*h)^0.5*e
local M,E,V,W=a+f,b-a6+l*K,a+ao*h,b-ar+ao*K
if Z then M,E,V,W=V,W,M,E end
Z=not Z
o[#o+1]=M;o[#o+1]=E;o[#o+1]=V;o[#o+1]=W
f=f+(eO or 2)+R.lod
end
if#o>=4 then X(o)end
end
g={a-ao,b-ar}eF(a,b-a6,l,math.pi,0,k)g[#g+1]=a+ao;g[#g+1]=b-ar
X(g);bw(g)end
R.round=gx
local function f6(z,t,l,gl)local a,b=af(z,t,0)
local g={}for o=0,12 do local f=math.pi*o/6;g[#g+1]=a+l*math.cos(f);g[#g+1]=b+l*b7/bv*math.sin(f)end
X(g);if gl then bw(g)end
end
R.disc=f6
local function gN(z,t,v,gc)local a,b=af(z,t,0)if gc then
local g,p={},v*0.36
for o=0,3 do
local K=b-v+v*0.27*o
local f=p*(0.25+o*0.25)g[#g+1]=a+f*0.45;g[#g+1]=K;g[#g+1]=a-f;g[#g+1]=K+v*0.2;g[#g+1]=a+f;g[#g+1]=K+v*0.2
g[#g+1]=a+1;g[#g+1]=K+v*0.05;g[#g+1]=a+f*0.8;g[#g+1]=K+v*0.13
end
g[#g+1]=a;g[#g+1]=b-2;g[#g+1]=a;g[#g+1]=b
X(g);bw({a,b-v,a-p,b-2,a+p,b-2})
else
local l=v*0.36
local O=b-v*0.62
local g,y={a,b,a,O+l},{}for o=0,9 do
local f=math.pi/2+o*math.pi*2/9
local m=l*(0.92+(o*7+C(a))%3*0.1)g[#g+1]=a+m*math.cos(f);g[#g+1]=O+m*math.sin(f);y[#y+1]=g[#g-1];y[#y+1]=g[#g]end
local o=1
while o<l*1.5 do
local K=O+l*0.75-o
local c4=S(0,l*l-(K-O)*(K-O))^0.5
local f,i=a+c4*0.1,a+c4*0.9
if C(o/2)%2==1 then f,i=i,f end
g[#g+1]=f;g[#g+1]=K;g[#g+1]=i;g[#g+1]=K
o=o+2+R.lod
end
X(g);bw(y);bw({a-1,b,a+1,b,a+1,O,a-1,O})end
end
R.tree=gN
function R.flag(z,t,u,q)
local a,b=af(z,t,u)X({a,b,a,b-q,a+8,b-q+1,a+8,b-q+5,a,b-q+5,a,b-q+2,a+8,b-q+3})end
function R.cross(z,t,u,v)local a,b=af(z,t,u)X({a,b,a,b-v,a,b-v*0.65,a-v*0.3,b-v*0.65,a+v*0.3,b-v*0.65})end
function R.redcross(z,t,u,v)local a,b=af(z,t,u)local f=v/2
local g={}for o=-1,1 do g[#g+1]=a-f+2;g[#g+1]=b+o;g[#g+1]=a+f-2;g[#g+1]=b+o end
X(g);g={}for o=-1,1 do g[#g+1]=a+o;g[#g+1]=b-f+2;g[#g+1]=a+o;g[#g+1]=b+f-2 end
X(g)g={a-f,b-f,a+f,b-f,a+f,b+f,a-f,b+f,a-f,b-f}X(g);bw(g)end
function R.smoke(z,t,u,v)
local a,b=af(z,t,u)local g={}for o=0,3 do
local am,O,l=a+3+o*v*0.9,b-3-o*v*0.55,2+o*1.3
for f=0,5 do g[#g+1]=am-l*math.cos(f*1.05);g[#g+1]=O-l*math.sin(f*1.05)end
end
X(g)end
function R.car(z,t,dp)local a,b=af(z,t,0)local e=b7/bv*(dp and 1 or-1)local g={}
for o=0,3 do local f,i=-5,5;if o%2==1 then f,i=i,f end;g[#g+1]=a+f;g[#g+1]=b+f*e-o;g[#g+1]=a+i;g[#g+1]=b+i*e-o end
X(g)X({a-3,b-3*e-4,a-2,b-2*e-6,a+2,b+2*e-6,a+3,b+3*e-4})bw({a-5,b-5*e-4,a+5,b+5*e-4,a+5,b+5*e,a-5,b-5*e})end
function R.show(G)
if d.dry then error('ready',0)end
local cK=d.g
for e=1,#G do
local g=G[e]if#g>=4 then if cK.polyline then cK:polyline(g)else for m=1,#g-3,2 do cK:line(g[m],g[m+1],g[m+2],g[m+3])end end
elseif#g==2 then d.g:line(g[1],g[2],g[1],g[2])end
end
end
function R.tidy(ej)ej=ej or 18
local cX=13
local ci,k={},0
for J,g in ipairs(R.out)do
local aD=0
for e=1,#g-3,2 do
local f,i=g[e+2]-g[e],g[e+3]-g[e+1]if f<0 then f=-f end;if i<0 then i=-i end
aD=aD+(f>i and f or i);if aD>=3 then break end
end
if aD>=3 then k=k+1;ci[k]=g end
end
local bP,cp={},{}local function bo(a,b,t)local aA=(b//cX)*64+a//cX;local j=bP[aA];if not j then j={};bP[aA]=j end;j[#j+1]=t end
for e=1,k do local g=ci[e];bo(g[1],g[2],e);bo(g[#g-1],g[#g],-e)end
local function dM(ap,aB,aN,aX,r)if r<=2 then return true end
local eg=0
local a8=a8
local aG,a5=(aN-ap)/r,(aX-aB)/r
local dt,du=ap+0.5,aB-aY+0.5
for o=1,r-1 do
local a=(dt+aG*o)//1|0
if a8[((du+a5*o)//1|0)*bI+a//a7]>>a%a7&1==0 then eg=eg+1;if eg>1 then return false end end
end
return true
end
local function gn(a,b)local U,dV=nil,ej+1
local am,O=a//cX,b//cX
for bH=0,2 do
for ea=O-bH,O+bH do for d9=am-bH,am+bH do
if bH==0 or ea==O-bH or ea==O+bH or d9==am-bH or d9==am+bH then
local j=bP[ea*64+d9]if j then
for m=#j,1,-1 do
local t=j[m]local e=t<0 and-t or t
if cp[e]then j[m]=j[#j];j[#j]=nil
else
local g=ci[e]local ad,Q=g[1],g[2]if t<0 then ad,Q=g[#g-1],g[#g]end
local r=S(math.abs(ad-a),math.abs(Q-b))if r<dV and dM(a,b,ad,Q,r)then U,dV=t,r end
end
end
end
end
end end
if U and dV<=bH*cX then break end
end
return U
end
local b8={}local D
local ev=0
local function dn(a,b)if#D>=112 then local f,i=D[#D-1],D[#D];D={f,i};b8[#b8+1]=D end
if D[#D-1]~=a or D[#D]~=b then D[#D+1]=a;D[#D+1]=b end
end
for v=1,k do
if not cp[v]then
D={};b8[#b8+1]=D
local t=v
while t do
local e=t<0 and-t or t
local g=ci[e]cp[e]=true
if t>0 then
if#D+#g<=112 then
local k,as=#D,1
if k>0 and D[k-1]==g[1]and D[k]==g[2]then as=3 end
table.move(g,as,#g,k+1,D)else for m=1,#g,2 do dn(g[m],g[m+1])end end
else for m=#g-1,1,-2 do dn(g[m],g[m+1])end end
ev=ev+1;if ev%25==0 then d.pause(8)end
t=gn(D[#D-1],D[#D])end
end
end
for e,g in ipairs(b8)do b8[e]={table.unpack(g)}end
R.out=b8
a3,a8={},{}return b8
end
aT.reg('iso',{reset=function()end})
end
