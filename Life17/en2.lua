local V=L17
do
local e=V.V
local x,cP,T,G,z,_=V.math.fl,V.math.abs,V.math.min,V.math.max,V.math.round,V.math.clamp
local af,bI,aC,aa=e.L,e.Ltbl,e.rand,e.roll
local fb={{30,20},{40,30},{50,40},{60,50}}local gE={'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local gD={'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}local gO={'вик','фельд','абад','елло','ов','ами'}local gN={'vik','feld','abad','ello','ov','ami'}local gQ={'','а','ен','о','ир','ис'}
local gP={'','a','en','o','ir','is'}local gJ={'Вель','Саар','Кан','Оль','Мир'}local gI={'Vel','Saar','Kan','Ol','Mir'}local gz={'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'}local gy={'Iron','Copper','Coal','Silver','Gold','Tin','Lead','Bauxite'}
local ig={'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'}local ie={'Cotton','Natural rubber','Timber','Grain','Fish','Sand','Oil'}local id={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'}local ic={'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Ct','Rb','Wd','Gr','Fi','Si','Oil'}
local gt={'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'}
local gs={'Steel','Cable','Coke','Contacts','Jewellery','Solder','Batteries','Thread','Clothing','Bandages','Rubber','Tyres','Toys','Watches','Irons','Tableware','Porcelain','Shotguns','Pistols','Cars','Trucks','Glass','Paper','Furniture','Ceramics','Tools','Pumps','Fabric','Cotton','Natural rubber','Aluminium','Aircraft','Trains'}
local go={'Холодный','Умеренный','Жаркий сухой','Тропический'}local gn={'Cold','Temperate','Hot dry','Tropical'}local gH={'Смешанный','Холодный','Умеренный','Жаркий'}local gG={'Mixed','Cold','Temperate','Hot'}local gq={'Лес','Поле','Луг','Пески','Скалы'}
local gp={'Forest','Fields','Meadow','Sand','Rocks'}local gS={'Равнина','Холмы','Горы'}local gR={'Plain','Hills','Mountains'}local cd,ce={40,40,0,-40,-40,0},{-23,23,46,23,-23,-46}e.temps={{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
e.unlock={[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}e.drive={1,2,3,6};e.cart={3,4,5,7};e.walk={5,6,6,7,8}e.sizeId,e.pending,e.cols,e.rows,e.totalHex=1,1,30,20,600
e.nations,e.density,e.nn,e.nd,e.chance,e.pendingChance=3,5,3,5,6,6
e.ocean,e.modern,e.civic,e.legacy=true,true,true,false
local bq,a_,an,bz,bj,b5,aZ,ew,dQ,bY
local K,I,cb,aI,dj,by={},{},{},{},{},{}local cm,ih,br,a0,c9,dT=nil,nil,{},0,{},{}local t={}local function dH(f)return bq[f]&0x7F end
local function dg(f)return(bq[f]>>7)&0x7F end
local function aQ(f)return(bq[f]>>14)&0x7 end
local function bJ(f)return(bq[f]>>17)&0x3 end
local function bo(f)return(bq[f]>>19)&0x1FF end
local function aW(f)local r=bq[f]&0x7F;return r<40 and 1 or r<70 and 2 or 3 end
local function aR(f)return a_[f]&0xF end
local function aE(f)local A=(a_[f]>>4)&0xFF;return A>0 and A or nil end
local function cc(f)return(a_[f]>>12)&0x7 end
local function B(f)local o=(a_[f]>>15)&0x3F;if o>0 then return o-1 end end
local function hI(f,r,ak,j,u,gW)bq[f]=(r&0x7F)|((ak&0x7F)<<7)|((j&0x7)<<14)|((u&0x3)<<17)|((gW&0x1FF)<<19)
end
local function hH(f,i)a_[f]=(a_[f]&~0xF)|(i&0xF)end
local function f5(f,A,g7)a_[f]=(a_[f]&~(0xFF<<4)&~(0x7<<12))|((A&0xFF)<<4)|(((g7 or 0)&0x7)<<12)end
local function eT(f,o)local h2=o==nil and 0 or(o+1)a_[f]=(a_[f]&~(0x3F<<15))|((h2&0x3F)<<15)
end
t.H,t.O,t.B,t.Z,t.A,t.T=dH,dg,aQ,bJ,bo,aW
t.C,t.S,t.N,t.W=aR,aE,cc,B
function t.P(f)return an and an[f]or 0 end
function t.setP(f,s)if an then an[f]=s end end
e.S=aE
function t.mineral(b)return bI(gz,gy,b)end
function t.goods(n)return bI(gt,gs,n)end
function t.profiles()return e.ru and gH or gG end
function t.cover(f)return bI(gq,gp,aQ(f))end
function t.terrain(f)return bI(gS,gR,aW(f))end
function t.climate(f)return bI(go,gn,(bJ(f)==3 and dg(f)>=55)and 4 or bJ(f))end
function t.title(i)return i and(e.ru and i.ru or i.en)or''end
function t.city(f)local A=aE(f);return A and K[A]or nil end
function t.country(f)return I[aR(f)]end
function t.product(a,b)return t.goods(a.items[b])end
function t.resize(k)
e.sizeId=k
e.cols,e.rows=fb[k][1],fb[k][2]e.totalHex=e.cols*e.rows
end
local function bH(f)return(f-1)%e.cols,x((f-1)/e.cols)end
local function aB(f,m)local aS=e.cols
local d=(f-1)//aS
local c=f-1-d*aS
if m==1 then if c+1<aS then return f+1 end;return end
if m==4 then if c>0 then return f-1 end;return end
if m==3 or m==5 then c=c+d%2-1 else c=c+d%2 end
if c<0 or c>=aS then return end
if m<4 then d=d+1;if d>=e.rows then return end else d=d-1;if d<0 then return end end
return d*aS+c+1
end
local function au(f,n)if f<n then return f*(e.totalHex+1)+n end
return n*(e.totalHex+1)+f
end
t.xy,t.near,t.ekey=bH,aB,au
function t.road(f,n)return bj and bj[au(f,n)]end
function t.railed(f,n)return b5 and b5[au(f,n)]end
function t.stream(f,n)return bz and bz[au(f,n)]end
function t.oreAt(f)return aZ and aZ[f]end
function t.farmAt(f)return bY and bY[f]end
function e.heat(f)local u=(bJ(f)==3 and dg(f)>=55)and 4 or bJ(f)local gU=B(f)~=nil and 0 or aW(f)==3 and 7 or aW(f)==2 and 2 or 0
return e.temps[u][e.current()]-gU
end
function t.temp(f)local k=e.heat(f);return(k>0 and'+'or'')..k..' °C'end
local function eC(f)return e.heat(f)<=0 end
local function eH(f)local o=B(f)return o~=nil and o~=0 and e.temps[cb[o].warm][e.current()]<=-3
end
t.frozen,t.ice=eC,eH
function t.shortPlace(f)if not a_ or not a_[f]then return'#'..tostring(f)end
local o=B(f)if o==0 then return t.title(I[0])end
if o then return af(false,'Lake ')..o end
local A=aE(f)if A then return t.title(K[A])end
return'#'..f
end
function t.name(f)local o=B(f)if o==0 then return t.title(I[0])end
if o then return af(false,'Lake ')..o end
local A=aE(f)if A then
local a=K[A]return t.title(a)..(#a.cells>1 and(' '..cc(f)..'/'..#a.cells)or'')end
return t.cover(f)..' / '..t.terrain(f)end
function t.roadname(D)local l=aI[D]if not l then return''end
local b=l[3]local hA=b==1 and'S'or b==2 and'P'or(b==3 and e.year<1935 and'R'or'M')
return hA..'-'..D
end
function e.decay(fE,ed)local dJ=G(0,e.year-ed)if dJ>=20 then return 0 end
return G(1,fE-x((fE-1)*dJ/19))end
function e.roadGrade(D)local g=aI[D]if not g then return 10 end
if g.since then return e.decay(g.start or 6,g.since)end
if not g.annual or g.annual==0 then return g.start or 8 end
local g3=g.paid/g.annual
return _(z((g.start or 8)+(e.year-e.base)*(g3-0.84)),1,10)end
function e.quality(D)local g=aI[D]if not g then return 1 end
if not g.state then
local fq=G(t.country(g[1]).damage or 0,t.country(g[2]).damage or 0)
local v,s=t.city(g[1]),t.city(g[2])if(v and v.ghost)or(s and s.ghost)then
local h_=v and(v.empty or(v.ghost and v.year))or e.base
local h1=s and(s.empty or(s.ghost and s.year))or e.base
g.since=T(h_,h1);g.state=5
elseif fq>35 and aa(D,209,100)<=fq+20 then g.state=4
else g.state=aa(D,207,3)end
g.start=({8,4,2,0,4})[g.state]+aa(D,932,({2,4,3,2,6})[g.state])end
if g.since then return e.roadGrade(D)==0 and 6 or 5 end
if not g.annual or e.year==e.base then return g.state end
local bN=e.roadGrade(D)return bN>=9 and 1 or bN<3 and 4 or g.state==2 and 2 or 3
end
function t.crossing(f,n)local bh,dF=B(f),B(n)if bh==0 or dF==0 then return 2 end
if bh or dF then return eH(bh and f or n)and 3 or 2 end
if t.stream(f,n)then
local bQ=t.road(f,n)if bQ and e.quality(bQ)~=6 then return 4 end
if eC(f)and eC(n)then return 3 end
return 2
end
return 1
end
function e.tech(n)return e.unlock[n]or 0 end
function e.motor()return e.year>=1890 end
function e.costRoad(aD)return(e.motor()and e.drive or e.cart)[aD]end
function e.cost(g,n,el)local D=t.road(g,n)if D then
local aD=e.quality(D)
if e.car then
local bd=e.costRoad(aD)if not bd then return nil end
if aI[D][3]>=4 and aD<=2 then return G(1,bd-1)end
return bd
end
if aD~=6 then return e.walk[aD]end
end
if e.car then return nil end
local i=t.crossing(g,n)if i==2 then return el and 10 or nil end
if i==3 then return 12 end
return(aW(n)==3 and 28 or aW(n)==2 and 15 or 8)+(aQ(n)==1 and 7 or 0)end
function t.distances(eX,el)by={}if not bq or not eX then return by end
by[eX]=0
local q={{eX}}local k,o=1,0
while k>0 do
e.pause(1)local j=q[1+o%36]
if not j or#j==0 then
o=o+1
else
local g=j[#j];j[#j]=nil;k=k-1
local fQ=by[g]local eq=(fQ>>8)&0x7FF
if eq==o then
local hG=fQ&0xFF
for m=1,6 do
local n=aB(g,m)if n then
local d5=by[n]local dN=d5 and((d5>>8)&0x7FF)or 2047
if dN>o then
local aq=e.cost(g,n,el)if aq then
local dq=T(2046,o+aq)local fO=T(254,hG+1)if not d5 or dq<dN or(dq==dN and fO<(d5&0xFF))then
if dq~=dN then
local f9=1+dq%36
local cK=q[f9]or{};q[f9]=cK;cK[#cK+1]=n;k=k+1
end
by[n]=fO|(dq<<8)|(g<<19)end
end
end
end
end
end
end
end
return by
end
function t.routeSteps(f)local h=by[f];return h and(h&0xFF)or nil end
function t.routeCost(f)local h=by[f];return h and((h>>8)&0x7FF)or nil end
function t.routeParent(f)local h=by[f];if not h then return nil end;local b4=(h>>19)&0xFFF;return b4>0 and b4 or nil end
function t.updateRoutes()t.distances(e.hero,e.boat);e.layerKey=nil end
function t.pickMode(F)e.car=(F==2);e.boat=(F==3);e.sheet=1 end
function t.ensureSafeShore()if not a_ or B(e.hero)==nil then return end
local q,bx,r={e.hero},{[e.hero]=true},1
while r<=#q do
local g=q[r];r=r+1
if B(g)==nil then e.hero=g;e.sel=g;e.center=g;return end
for m=1,6 do
local n=aB(g,m)if n and not bx[n]then bx[n]=true;q[#q+1]=n end
end
end
end
local function ga()local aU=e.totalHex
local g={}for f=1,aU do if f%32==0 then e.pause(4)end;g[f]=aC(100)end
for H=1,3 do
local j={}for f=1,aU do
if f%32==0 then e.pause(9)end
local A,b=2*g[f],2
for m=1,6 do local n=aB(f,m);if n then A=A+g[n];b=b+1 end end
j[f]=_(z((A/b-50)*1.45+50),0,100)end
g=j
end
return g
end
function t.gen(ec,hM)e.stage(1)local aU,aS,ai,co=e.totalHex,e.cols,e.rows,e.nations
bq,a_,an,bz,bj,b5,aZ,ew,dQ,bY={},{},{},{},{},{},{},{},{},{}K,I,cb,aI,dj,by={},{},{},{},{},{}e.S=aE
e.rng=G(1,e.seed%2147483647)e.stage(2)local dk,dr=ga(),ga()for f=1,aU do
if f%32==0 then e.pause(4)end
local H,d=bH(f)local fz=d*100/(ai-1)-dk[f]/5+aC(11)-6-(e.profile==2 and 35 or 0)local u=e.profile==4 and 3 or e.profile==3 and 2 or fz<25 and 1 or fz<65 and 2 or 3
local a=dk[f]<40 and 1 or dk[f]<70 and 2 or 3
local j=dr[f]>=57 and 1 or(dr[f]<32 and u==3)and 4 or a==3 and 5 or(dr[f]>29 and aC(3)>1)and 2 or 3
hI(f,dk[f],dr[f],j,u,49+aC(201))a_[f]=1
an[f]=0
end
dk,dr=nil,nil
if e.ocean then
local ev=x(ai*0.16)for c=0,aS-1 do
ev=_(ev+aC(3)-2,x(ai*0.10),x(ai*0.23))for d=ai-ev,ai-1 do eT(d*aS+c+1,0)end
end
end
for H=1,3+aC(5)+3*(e.sizeId-1)do
e.pause(8)local g,Z=nil,-1000
for H=1,45 do
local f=aC(aU);local aJ=dg(f)-dH(f)+aC(30)if B(f)==nil and aJ>Z then
local bf=true
for m=1,6 do local n=aB(f,m);if not n or B(n)~=nil then bf=false end end
if bf then g=f;Z=aJ end
end
end
if g then
local P={warm=1,cells={g}};cb[#cb+1]=P;eT(g,#cb)
for H=2,aC(5)do
local n=aB(g,aC(6))if n and B(n)==nil then eT(n,#cb);P.cells[#P.cells+1]=n end
end
for H,bW in ipairs(P.cells)do
for m=1,6 do local n=aB(bW,m);P.warm=G(P.warm,bJ(bW),n and bJ(n)or 0)end
end
end
end
local f3=4+aC(5)+2*(e.sizeId-1)for k=1,f3 do
local c=x((k-0.5)*aS/f3)+aC(2)-2
for d=aC(6)-1,ai-1 do
local f=d*aS+c+1
if f>=aU or B(f)~=nil or B(f+1)~=nil then break end
bz[au(f,f+1)]=k
if d<ai-1 then
local n=aB(f,2);local b0=aC(2)==1
if c<=1 then b0=false elseif c>=aS-3 then b0=true end
if not n or B(n)~=nil then break end
bz[au(b0 and f or(f+1),n)]=k
c=c+d%2-(b0 and 1 or 0)end
end
end
e.stage(3)for f=1,aU do
if B(f)==nil and aa(f,72,100)<=({10,27,55})[aW(f)]then
local s=aa(f,91,100)aZ[f]=s<=23 and 1 or s<=39 and 2 or s<=62 and 3 or s<=70 and 4 or s<=75 and 5 or s<=82 and 6 or s<=87 and 7 or 8
end
end
for k=1,co do I[k]={pop=0,area=0,forest=0,size=0,adj={},ids={}}end
local function hk()local Z,bO,q,cA,eI={},{},{},{},0
local c5=0
for f=1,aU do if B(f)==nil then c5=c5+1 end end
local f7={}local function fX(f,k,i)if not Z[f]or i<Z[f]then
eI=G(eI,i);Z[f]=i;bO[f]=k
local j=q[i]or{};q[i]=j;j[#j+1]=f
end
end
for k=1,co do
local d4,aJ
for H=1,36 do
local s=aC(aU);local c,d=bH(s)if B(s)==nil and c>1 and c<aS-2 and d>1 and d<ai-2 then
local d_=aU
for H,v in ipairs(f7)do local aF,aG=bH(v);d_=T(d_,(c-aF)^2+(d-aG)^2)end
local F=d_*(60+aC(55))if d_>0 and(not aJ or F>aJ)then d4=s;aJ=F end
end
end
if not d4 then return false end
f7[k]=d4;fX(d4,k,1)end
local cu=0
while c5>0 and cu<=eI and cu<aU*40 do
cu=cu+1;local j=q[cu]if j then
for H,f in ipairs(j)do
if not cA[f]and Z[f]==cu then
cA[f]=true;c5=c5-1;if c5%32==0 then e.pause(10)end
for m=1,6 do
local n=aB(f,m)if n and not cA[n]and B(n)==nil then
local hE=x(cP(dH(f)-dH(n))/9)+(aW(n)==3 and 6 or 0)fX(n,bO[f],cu+2+hE+aC(12)+(bz[au(f,n)]and 22 or 0))end
end
end
end
q[cu]=nil
end
end
local ay={0,0,0,0,0,0}for f=1,aU do if bO[f]then ay[bO[f]]=ay[bO[f]]+1 end end
for k=1,co do if ay[k]<29 then return false end end
for H,P in ipairs(cb)do
local aJ={0,0,0,0,0,0}for H,f in ipairs(P.cells)do
for m=1,6 do local n=aB(f,m);if n and B(n)==nil and bO[n]then aJ[bO[n]]=aJ[bO[n]]+1 end end
end
local db=1;for b=2,co do if aJ[b]>aJ[db]then db=b end end
for H,f in ipairs(P.cells)do bO[f]=db end
end
for f=1,aU do hH(f,B(f)==0 and 0 or(bO[f]or 1))end
return true
end
local e0=0
while not hk()do e0=e0+1;if e0>100 then break end end
I[0]={ru='Южный океан',en='South Ocean'}
local function ho(k)local i=I[k]local b=(e.seed%6+(k-1)*5)%6+1;i.culture=b
local g=aa(k,302,5);local aw,cV=gJ[g],gI[g]i.ru=({aw..'хейм',aw..'ская Лига','Аш-'..aw..'ан',aw..'орра',aw..'овье','Тай'..aw..'у'})[b]i.en=({cV..'heim',cV..' League','Ash-'..cV..'an',cV..'orra',cV..'ovia','Tai'..cV..'u'})[b]
i.grain,i.mines,i.land,i.bauxite,i.fuel,i.iron=0,0,0,nil,nil,nil
i.flag=1+(k+aa(1,319,6)-2)%6;i.symbol=aa(k,320,3)for f=1,aU do
if aR(f)==k and B(f)==nil then
i.land=i.land+1
if aQ(f)==2 then i.grain=i.grain+1 end
if aZ[f]then
i.mines=i.mines+1
if aZ[f]==8 then i.bauxite=f elseif aZ[f]==1 then i.iron=f elseif aZ[f]==3 then i.fuel=f end
end
end
end
end
for k=1,co do ho(k)end
e.stage(4)local function eQ(g,j,cl)local D=#aI+1
local ff=cl
if cl>=3 then
ff=e.base>=1935 and 4 or e.base>=1925 and 3 or 2
end
aI[D]={g,j,ff,targetKind=cl}return D
end
local function eS(g,j,D)
local b=au(g,j);local aX=bj[b]if not aX or aI[aX][3]<aI[D][3]then bj[b]=D end
end
local cS,c3,dC={},{},{}local function dW(g,j,D)if g==j then return end
D=D or eQ(g,j,(t.city(g).class>1 and t.city(j).class>1)and 3 or 2)local eq=aR(g)
local ep={{g}}cS[g]=0;dC[1]=g;local dB=1
local du,o=1,0
while du>0 do
local cQ=ep[1+o%18]if not cQ or#cQ==0 then
o=o+1
else
local f=cQ[#cQ];cQ[#cQ]=nil;du=du-1
if f==j then break end
if cS[f]==o then
if dB%32==0 then e.pause(8)end
for m=1,6 do
local n=aB(f,m)local aX=n and cS[n]if n and not(aX and aX<=o+1)and B(n)==nil and aR(n)==eq then
local aH=au(f,n)local ap=bj[aH]and 1 or((aW(n)==3 and 5 or aW(n))+(aQ(n)==1 and 1 or 0)+(bz[aH]and 8 or 0))local eM=o+ap
if not aX or eM<aX then
if not aX then dB=dB+1;dC[dB]=n end
cS[n]=eM;c3[n]=f
local f8=1+eM%18
local cK=ep[f8]or{};ep[f8]=cK;cK[#cK+1]=n;du=du+1
end
end
end
end
end
end
local J=j
while c3[J]do eS(J,c3[J],D);J=c3[J]end
for b=1,dB do local i=dC[b];cS[i]=nil;c3[i]=nil;dC[b]=nil end
end
local ek={50,10000,50000,250000,1000000,5000000,12000001}for k=1,co do
local i=I[k];local e_=e.density
for a=1,e_+x(e_*0.7)+1 do
e.pause(5)local u=aC(100)local bk=a>e_ and 1 or u<=38 and 2 or u<=70 and 3 or u<=92 and 4 or u<=98 and 5 or 6
if a==2 then bk=2 end
local hP=bk==6 and(4+aC(2))or G(1,bk-2+aC(2)-1)local bL
for H=1,800 do
local s=aC(aU)if aR(s)==k and not aE(s)and B(s)==nil and not aZ[s]then
local bf=true
for m=1,6 do local n=aB(s,m);if n and aE(n)and bk>1 then bf=false end end
if bf then bL=s;break end
end
end
if bL and#K<250 then
local D=#K+1
local s=(e.seed+D*73)%256;local h=s%16+1
local fn=i.culture;local ge=x((a-1)/16)+1
local aj={id=D,originId=D,ru=gE[h]..gO[fn]..gQ[ge],en=gD[h]..gN[fn]..gP[ge],cells={bL},country=k,
}K[D]=aj;i.ids[#i.ids+1]=D;f5(bL,D,1)for F=2,hP do
local cE,eB
for H,g in ipairs(aj.cells)do
for m=1,6 do
local j=aB(g,m)if j and aR(j)==k and B(j)==nil and not aE(j)and not aZ[j]then
local bf=true
for ah=1,6 do local v=aB(j,ah)and aE(aB(j,ah));if v and v~=D then bf=false end end
if bf then cE=j;eB=g;break end
end
end
if cE then break end
end
if cE then aj.cells[F]=cE;f5(cE,D,F);eS(eB,cE,eQ(eB,cE,1))else break end
end
bk=T(bk,#aj.cells+2);if bk==6 and#aj.cells<5 then bk=5 end
aj.class=bk
aj.pop=ek[bk]+aC(ek[bk+1]-ek[bk])-1
i.pop=i.pop+aj.pop
for F,g in ipairs(aj.cells)do
an[g]=x(aj.pop/#aj.cells)+(F<=aj.pop%#aj.cells and 1 or 0)end
if not i.cap or(bk>1 and aj.pop>K[i.cap].pop)then i.cap=D end
end
end
end
e.stage(5)
t.centuries()local dM={}for f=1,aU do
if f%32==0 then e.pause(4)end
if B(f)==nil then
local g=I[aR(f)];g.size=g.size+1;g.area=g.area+bo(f)if aQ(f)==1 then g.forest=g.forest+bo(f)end
for m=1,3 do
local n=aB(f,m)if n and B(n)==nil and aR(f)~=aR(n)then
local b=au(aR(f),aR(n))
local fo=aW(f)+aW(n)+(bz[au(f,n)]and 8 or 0)if not dM[b]or dM[b][3]>fo then dM[b]={f,n,fo}end
g.adj[aR(n)]=true;I[aR(n)].adj[aR(f)]=true
end
end
end
end
for H,i in ipairs(I)do
for F=2,#i.ids do
local g=K[i.ids[F]].cells[1];local aF,aG=bH(g);local Z,aJ
for n=1,F-1 do
local j=K[i.ids[n]].cells[1];local as,ao=bH(j)local aq=(aF-as)^2+(aG-ao)^2
if not aJ or aq<aJ then Z=j;aJ=aq end
end
dW(g,Z)if i.high>116 and F%3==0 then dW(g,K[i.cap].cells[1])end
end
end
for k=1,co do
for F=k+1,co do
local bM=dM[au(k,F)]
if bM then
local D=eQ(K[I[k].cap].cells[1],K[I[F].cap].cells[1],3)eS(bM[1],bM[2],D)dW(bM[1],K[t.country(bM[1]).cap].cells[1],D)dW(bM[2],K[t.country(bM[2]).cap].cells[1],D)
end
end
end
cS,c3,dC=nil,nil,nil
e.stage(6)t.buildIndustryAndRail()t.buildNets()if e.restoredDelta then t.restoreDelta(e.restoredDelta)end
if e.restored11 then
for D,l in ipairs(e.restored11)do
local a=K[D]if a then a.basePop=a.pop;a.live,a.children,a.seniors=l[1],l[2],l[3]end
end
end
for H,a in ipairs(K)do
if a.futureAir and e.year>=t.airYear()then a.air=true;a.futureAir=nil end
if a.live then
for F,bL in ipairs(a.cells)do an[bL]=x(a.live/#a.cells)+(F<=a.live%#a.cells and 1 or 0)end
end
end
if V.mods.civic and V.mods.civic.economy then V.mods.civic.economy()end
e.hero=K[aC(#K)].cells[1]if t.city(e.hero).ghost then e.hero=K[I[1].cap].cells[1]end
if ec and ec>=1 and ec<=aU then e.hero=ec end
e.sel,e.center=e.hero,e.hero
if not hM and e.Store then
local h7=e.Store.registerWorld('#'..e.seed)e.Store.offloadWorldHistory(h7,K)end
e.stage(9)t.updateRoutes()end
function t.airYear()return(e.gv or 1)>=2 and 1925 or 1910 end
function t.cityHex(D)local a=K[D];return a and a.cells[1]end
function t.buildNets()local aU=e.totalHex
for d3=1,2 do
local bx,dZ={},0
for H,a in ipairs(K)do
local a1=a.cells[1]if d3==2 then a1=a.stop or a1 end
if not bx[a1]then
dZ=dZ+1
local q,b={a1},1
bx[a1]=dZ
while b<=#q do
local f=q[b];b=b+1
if b%16==0 then e.pause(4)end
for m=1,6 do
local n=aB(f,m)if n and not bx[n]and((d3==1 and bj[au(f,n)])or(d3==2 and b5[au(f,n)]))then
bx[n]=dZ;q[#q+1]=n
end
end
end
end
if d3==1 then a.roadNet=bx[a1]else a.railNet=a.station and bx[a1]or nil end
end
end
local ay,Z={},1
for H,a in ipairs(K)do ay[a.roadNet]=(ay[a.roadNet]or 0)+1 end
for k,i in pairs(ay)do if i>(ay[Z]or 0)or(i==ay[Z]and k<Z)then Z=k end end
t.mainNet=Z
end
function t.restoreDelta(bE)local hz,dv=bE:match('^([^|]*)|?(.*)$')
local D=0
for eZ in hz:gmatch('[^;]+')do
D=D+1
local a,dt=K[D],tonumber(eZ:match('^(%d+)'))if a and dt then a.basePop=a.basePop or a.pop;a.live=dt end
end
for eZ in(dv or''):gmatch('[^;]+')do
local bQ,cl,hw,fk,ia=eZ:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
local l=aI[tonumber(bQ or 0)]if l then
l[3],l.overload=tonumber(cl),tonumber(hw)if fk~='0'then l.building,l.yearsLeft=tonumber(fk),tonumber(ia)end
l.changed=true
end
end
end
function t.centuries()dj={}local cM=(e.seed%800000+e.totalHex*7+e.profile*907+e.nations*137+e.density*83)+1
local function bX(k)cM=(cM%127773)*16807-x(cM/127773)*2836
if cM<=0 then cM=cM+2147483647 end
return 1+x(cM/2147483647*k)end
for H,i in ipairs(I)do
i.damage=bX(13);i.bonus=0;i.boom=e.base-66;i.flu=nil
i.tech=x(110*i.mines/G(1,i.land))+bX(27)+(i.iron and 13 or 0)+(i.bauxite and 12 or 0)
i.high=_(45+i.tech+x(85*i.grain/G(1,i.land)),65,175)end
for H,a in ipairs(K)do
a.founded=1220+bX(508);a.initial=a.pop;a.prewar=a.pop;a.preflu=a.pop
a.maxpop=a.pop;a.log={}end
local function aO(a,d,hp)a.log[#a.log+1]={d,a.pop,hp};a.maxpop=G(a.maxpop,a.pop)end
local fv=1775
for d=1775,e.base do
if(e.gv or 1)>=2 then
for H,i in ipairs(I)do i.damage=i.damage*0.985 end
end
if d>=fv and bX(100)<=e.chance then
local b=bX(100)local cx=b<=25 and'war'or b<=43 and'jobs'or b<=58 and'mine'or b<=69 and'flu'or b<=80 and'boom'or b<=90 and'trade'or'slump'
local eK=0
for H,i in ipairs(I)do
if cx=='flu'then i.flu=d;i.damage=i.damage+bX(11)elseif cx=='boom'then i.boom=_(d,e.base-86,e.base-7);i.bonus=i.bonus+9
elseif cx=='trade'then i.bonus=i.bonus+x(38*i.grain/G(1,i.land))+3
else i.damage=i.damage+x(55*i.mines/G(1,i.land))+4 end
end
for H,v in ipairs(K)do
if not v.ghost then
local aX=v.pop
if cx=='flu'then v.preflu=aX;v.pop=G(1,x(aX*(100-bX(15))/100));eK=eK+aX-v.pop
elseif cx=='boom'then v.pop=x(aX*(103+bX(12))/100)elseif cx=='slump'then v.pop=G(1,x(aX*(100-bX(8))/100))end
if aX~=v.pop then aO(v,d,cx)end
end
end
dj[#dj+1]={year=d,k=cx,lost=eK}fv=d+21
end
end
for H,i in ipairs(I)do
i.ids={};i.pop=0;i.cap=nil
i.damage=x(T(105,i.damage));i.high=T(180,i.high+i.bonus)i.inc=_(i.high-i.damage,22,170)
i.ind=T(100,x(i.tech*i.inc/92))i.developed=(i.inc>=98 and i.ind>=60)end
for D,a in ipairs(K)do
local i=I[a.country];i.ids[#i.ids+1]=D
if not a.ghost and(not i.cap or K[i.cap].pop<a.pop)then i.cap=D end
i.pop=i.pop+a.pop
for F,bL in ipairs(a.cells)do an[bL]=x(a.pop/#a.cells)+(F<=a.pop%#a.cells and 1 or 0)end
end
for H,i in ipairs(I)do
if i.developed and i.cap then
local er=K[i.cap]if e.base>=t.airYear()then er.air=true else er.futureAir=true end
if i.iron then er.factory=i.culture%2==0 and 2 or 1 end
end
end
end
function t.buildIndustryAndRail()
local aU=e.totalHex
local gb={}for H,a in ipairs(K)do
e.pause(1)local r=a.cells[1];local c,d=bH(r)a.now=({0,1,2,4,7,10})[a.class]+aa(r,81,a.class==1 and 1 or 3)-1
a.before=G(0,a.now-1);a.peak=a.pop;a.year=(e.base-46)+aa(r,85,33)a.items,a.inputs,a.from={},{},{}
if a.now>0 then
local Z,aJ
for ao=G(0,d-6),T(e.rows-1,d+6)do
for as=G(0,c-6),T(e.cols-1,c+6)do
local bW=ao*e.cols+as+1
if aZ[bW]and aR(bW)==a.country and not gb[bW]then
local di=(as-c)^2+(ao-d)^2
if not aJ or di<aJ then Z=bW;aJ=di end
end
end
end
if Z then gb[Z]=true;a.mine=Z;a.main=aZ[Z]==8 and 31 or aZ[Z]end
end
end
local dx={}for f=1,aU do
if f%32==0 then e.pause(4)end
if aZ[f]and aa(f,144,100)<=38 then dQ[f]=(aZ[f]+aa(f,145,7)-1)%8+1 end
if B(f)==nil and bJ(f)>1 and(aQ(f)==2 or(aE(f)and t.city(f).class==1))and aa(f,151,100)<=28 then
bY[f]=(bJ(f)==3 and dg(f)>=48)and 30 or 29
dx[#dx+1]=f
end
end
for H,a in ipairs(K)do
e.pause(1)local function cy(n,hx,hL)if e.tech(n)>e.base or#a.items>=a.now then return end
for H,bs in ipairs(a.items)do if bs==n then return end end
local b=#a.items+1;a.items[b]=n;a.inputs[b]=hx;a.from[b]=hL;return b
end
if a.mine then cy(a.main,nil,a.mine)end
if#dx>0 and a.now>=2 and aa(a.cells[1],131,3)==1 then
local bS=dx[aa(a.cells[1],132,#dx)]local h=cy(bY[bS]==29 and 8 or 11,nil,bS)if h and bY[bS]==29 then local q=cy(28,h);if q then cy(9,q);cy(10,q)end end
end
for n=14,27 do cy(n)end
for n=1,10 do cy(n)end
a.now=#a.items
end
b5={}for k=1,e.nations do
local i=I[k];local bA=K[i.cap]and K[i.cap].cells[1]if bA then
local q,cs,b={bA},{[bA]=0},1
while b<=#q do
if b%16==0 then e.pause(4)end
local f=q[b];b=b+1
for m=1,6 do
local n=aB(f,m)if n and not cs[n]and bj[au(f,n)]then q[#q+1]=n;cs[n]=f end
end
end
for D,a in ipairs(K)do
e.pause(1)if(a.country==k and a.class>1 and D~=i.cap)or(a.country>k and i.adj[a.country]and I[a.country].cap==D)then
local J=a.cells[1]
if cs[J]then
while J~=bA do
local b4=cs[J];b5[au(J,b4)]=true
if aE(J)then t.city(J).station=true;t.city(J).stop=J end
if aE(b4)then t.city(b4).station=true;t.city(b4).stop=b4 end
J=b4
end
end
end
end
end
end
for k=1,e.nations do
local i=I[k];i.plants=0
for H,D in ipairs(i.ids)do i.plants=i.plants+K[D].now end
i.focus=i.mines>i.grain and 2 or 1
end
end
function t.upgradeRoadsYearly()for D,l in ipairs(aI)do
local i=t.country(l[1])local v,s=t.city(l[1]),t.city(l[2])
local h4=(l.overload or 0)+(l.yearsLeft or 0)*10+l[3]*100
if v and s and not v.ghost and not s.ghost and(i.reserve or 0)>50000 then
if l.building then
l.yearsLeft=(l.yearsLeft or 1)-1
if l.yearsLeft<=0 then l[3]=l.building;l.building=nil;e.layerKey=nil end
elseif l[3]==2 and e.year>=1925 and(v.pop+s.pop)>45000 then
l.overload=(l.overload or 0)+1
if l.overload>=2 then l.building=3;l.yearsLeft=1;l.overload=0 end
elseif l[3]==3 and e.year>=1935 and i.developed and v.class>=3 and s.class>=3 then
l.overload=(l.overload or 0)+1
if l.overload>=2 then l.building=4;l.yearsLeft=3;l.overload=0 end
end
end
if(l.overload or 0)+(l.yearsLeft or 0)*10+l[3]*100~=h4 then l.changed=true end
end
end
local gM={{2047,1022,508,248,112,112,248,508,1022},{1022,1795,1277,1493,1493,1501,1217,1279,768,510},{112,504,1020,1018,2041,2047,2047,1022,508},{16,56,124,254,511,254,124,56,16},
{248,508,1022,2047,1365,762,372,168,32},{508,1022,771,891,891,891,771,1022,508},{112,248,508,1022,2047,1795,1915,1795,2047},{28,62,127,957,2046,1787,2047,991,462},{112,248,886,1795,1025,1795,1022,376,112,32},{32,112,248,508,1022,2047,1987,1022,508,248},
{112,248,508,1022,2047,508,1022,2047,112,112},{32,178,250,32,438,254,32,438,254,32,32},{0,124,766,2047,2039,2047,766,124,0},{0,12,62,126,252,504,1008,2046,2047},{16,48,120,120,252,510,1023,1023,510,252},{32,112,112,248,2047,2047,112,112,508,216},
{1022,2047,1795,1795,2047,1911,2047,1022,396,774},}local function hC(f)if aZ and aZ[f]then return aZ[f]end
local bh=B(f)if bh and bh~=0 and aa(f,47,100)<=2 then return 15 end
if bY and bY[f]then return bY[f]-20 end
if bh~=nil then return 13 end
if not aE(f)then
local en=aQ(f)if en==1 then return 11
elseif en==2 and aa(f,11,6)<=4 then return 12
elseif en==4 then return 14 end
end
return nil
end
function t.drawMiniIcon(f,at,S)if not bq or not bq[f]then return end
local a=t.city(f)e.pic(B(f)~=nil and'sea'or a and(a.class==1 and'hut'or'place')or aW(f)==3 and'peak'or'pine',at,S)
end
local de={{-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2}}local dX
function t.drawMan(c,d,bu,A)A=A or 1
if not dX then
local ai={}for b=1,#de do ai[b]={};for n=1,#de[b],2 do ai[b][n]=de[b][n];ai[b][n+1]=de[b][n+1]-de[b][n]+1 end end
dX=e.mergeRuns(ai)end
for b=1,#dX do local l=dX[b];bu(c+l[1]*A,d+l[2]*A,l[3]*A,l[4]*A)end
end
local function g8(c,d,hv)if e.follow then return end
local W=hv and(d-22)or d
e.cut(c-13,W-21,27,30)e.ink(c-11,W-19,23,23)
for b=0,8 do
local o=G(1,11-x(b*1.3))e.cut(c-o-2,W+4+b,2*o+5,1)e.ink(c-o,W+4+b,2*o+1,1)end
t.drawMan(c,W-15,e.cut)end
local df,cO=735,56
local gd=false
local ae=0
local function U(p)if#p<4 then return end
ae=ae+1
if e.g.polyline then e.g:polyline(p)
else for b=1,#p-3,2 do e.g:line(p[b],p[b+1],p[b+2],p[b+3])end end
end
local function b_(c,d,o,r)ae=ae+1;e.ink(c,d,o,r)end
local function g1(Q,L,ab,ac)if Q>=0 and ab>=0 and Q<=479 and ab<=479 and L>=0 and ac>=0 and L<=575 and ac<=575 then
return x(Q+0.5),x(L+0.5),x(ab+0.5),x(ac+0.5)
end
local dz,dA,aL,aT=0,1,ab-Q,ac-L
for A=1,4 do
local h=A==1 and-aL or A==2 and aL or A==3 and-aT or aT
local q=A==1 and Q or A==2 and 479-Q or A==3 and L or 575-L
if h==0 then if q<0 then return nil end
else
local l=q/h
if h<0 then if l>dA then return nil elseif l>dz then dz=l end
else if l<dz then return nil elseif l<dA then dA=l end end
end
end
return z(Q+dz*aL),z(L+dz*aT),z(Q+dA*aL),z(L+dA*aT)end
local function bm()return{id={},x={},y={},nb={},n=0}end
local function gi(ar,c,d)local aH=c*1024+d
local s=ar.id[aH]if not s then s=ar.n+1;ar.n=s;ar.id[aH]=s;ar.x[s],ar.y[s],ar.nb[s]=c,d,{}end
return s
end
local function am(ar,Q,L,ab,ac)Q,L,ab,ac=g1(Q,L,ab,ac)if not Q or(Q==ab and L==ac)then return end
local g,j=gi(ar,Q,L),gi(ar,ab,ac)local b2=ar.nb[g]for b=1,#b2 do if b2[b]==j then return end end
local bD=ar.nb[j]b2[#b2+1]=j;bD[#bD+1]=g
end
local function ds(ar,p)for b=1,#p-3,2 do am(ar,p[b],p[b+1],p[b+2],p[b+3])end end
local function bl(ar)local M,dp={},ar.nb
local function bu(s)if#M>=cO*2 then
local c,d=M[#M-1],M[#M]U(M);M={c,d}end
M[#M+1]=ar.x[s];M[#M+1]=ar.y[s]
end
local function hQ(s)local P=dp[s]local k=#P
local o=P[k]if not o then return end
P[k]=nil
local j=dp[o]local F=#j
for b=1,F do if j[b]==s then j[b]=j[F];j[F]=nil;break end end
return o
end
local function gj(A)local aD={A}M={};bu(A)while#aD>0 do
local s=aD[#aD]local o=hQ(s)
if o then aD[#aD+1]=o;bu(o)else
local b=#aD-1
while b>0 and#dp[aD[b]]==0 do b=b-1 end
if b==0 then break end
if#aD-b<=24 then for n=#aD-1,b,-1 do bu(aD[n])end
else U(M);M={};bu(aD[b])end
for n=#aD,b+1,-1 do aD[n]=nil end
end
end
U(M);M={}e.pause(1)end
for s=1,ar.n do if#dp[s]==1 then gj(s)end end
for s=1,ar.n do while#dp[s]>0 do gj(s)end end
end
local function eW(c,d,ai)local p,ag={},false
for b=1,#ai do
local g,j=c+ai[b][1],c+ai[b][2]if ag then g,j=j,g end
ag=not ag
local k=#p
p[k+1],p[k+2],p[k+3],p[k+4]=g,d+b-1,j,d+b-1
if#p>=cO*2 then U(p);p={j,d+b-1}end
end
U(p)end
local function cD()return{id={},x={},y={},nb={},n=0}end
local function f0(l,c,d)c,d=z(c),z(d)local aH=(c+2048)*8192+d+2048
local s=l.id[aH]if not s then s=l.n+1;l.n=s;l.id[aH]=s;l.x[s],l.y[s],l.nb[s]=c,d,{}end
return s
end
local function cH(l,Q,L,ab,ac)local g,j=f0(l,Q,L),f0(l,ab,ac)if g==j then return end
local b2=l.nb[g]for b=1,#b2 do if b2[b]==j then return end end
b2[#b2+1]=j;l.nb[j][#l.nb[j]+1]=g
end
local function cI(l,bu,e6,dy)dy=dy or 3
for s=1,l.n do
if s%50==0 then e.pause(2)end
local bD,c,d=l.nb[s],l.x[s],l.y[s]if#bD==2 then
local aF,aG=(c+l.x[bD[1]])/2,(d+l.y[bD[1]])/2
local as,ao=(c+l.x[bD[2]])/2,(d+l.y[bD[2]])/2
local cB,cC=aF,aG
for b=1,dy do
local a=b/dy
local al=(1-a)*(1-a)*aF+2*a*(1-a)*c+a*a*as
local W=(1-a)*(1-a)*aG+2*a*(1-a)*d+a*a*ao
if b<dy and e6>0 then
local r=(c*31+d*17+b*53)%7-3
al,W=al+r*e6/3,W+((r*5)%7-3)*e6/3
end
bu(cB,cC,al,W);cB,cC=al,W
end
else
for b=1,#bD do bu((c+l.x[bD[b]])/2,(d+l.y[bD[b]])/2,c,d)end
end
end
end
local function fx(p,c,d,r)
local o=z(r*0.42)local k=#p
local function h(g,j)p[k+1],p[k+2]=g,j;k=k+2 end
h(c-o,d-3);h(c-z(o*0.35),d-3-x(r/3));h(c-z(o*0.72),d-3-x(r/3))h(c-z(o*0.2),d-3-x(r*0.66));h(c-z(o*0.45),d-3-x(r*0.66));h(c,d-3-r)local ag=false
for O=2,r,2 do
local hS=O<=r/3 and O/(r/3)*0.45 or O<=r*0.67 and 0.2+(O-r/3)/(r/3)*0.52 or 0.35+(O-r*0.67)/(r/3)*0.65
local g,j=c,c+z(o*hS)if ag then g,j=j,g end
ag=not ag
h(g,d-3-r+O);h(j,d-3-r+O)end
h(c,d-3);h(c,d)end
local function fP(p,c,d,A)
local k=#p
local function h(g,j)p[k+1],p[k+2]=c+z(g*A),d+z(j*A);k=k+2 end
h(-1,0);h(-1,-5);h(-5,-5);h(-7,-8);h(-5,-11);h(-5,-14);h(-1,-16);h(3,-15);h(6,-12);h(7,-8);h(5,-5);h(1,-5)h(5,-6);h(6,-8);h(1,-7);h(6,-10);h(5,-12);h(1,-10);h(1,0)
end
local function ca(aN)local b=1
if gd and#aN>4 then for n=#aN,1,-1 do if n%3==2 then table.remove(aN,n)end end end
while b<=#aN do
local a,k=aN[b],aN[b+1]local p={}local fR=k and not(a[4]and k[4])and cP(k[1]-a[1])<=24 and cP(k[2]-a[2])<=5
for n=b,fR and b+1 or b do
local v=aN[n]if v[4]then fP(p,v[1],v[2],v[3]/15)else fx(p,v[1],v[2],v[3])end
end
if#p<=cO*2 then U(p);b=b+(fR and 2 or 1)else
p={}if a[4]then fP(p,a[1],a[2],a[3]/15)else fx(p,a[1],a[2],a[3])end
U(p);b=b+1
end
end
end
local function b1(f,c,d,l,e5,e7,dV)local function n(b,k)return aa(f,930+b+l,k)-1 end
local p={c-e5,d+l}for b=3,1,-1 do p[#p+1]=c-z(e5*b/4)+n(b,5)-2;p[#p+1]=d+z(l*b/4)-n(b+4,4)end
p[#p+1]=c;p[#p+1]=d
local function bM(O)return c+(O-d)*e7/l end
for b=1,4 do
local O=d+z(l*b/4)-(b<4 and n(b+8,4)or 0)local cN=z(bM(O))+(b<4 and n(b+12,4)-1 or 0)if dV and cN>dV(O)then break end
p[#p+1]=cN;p[#p+1]=O
end
U(p)p={}local ag=false
local bF=c
for b=0,l-5,3 do
if b%9==6 then bF=bF-2 elseif b>0 then bF=bF+(b%2==0 and 1 or 2)end
bF=G(c-2,T(bF,bM(d+b)-1))local aM=b<l*0.35 and l*0.62 or(l-b)*(0.55+n(b,5)/10)local bs,bt=bF,d+b
while bt-d-b<aM and bt<d+l and not(dV and bs+e7/l*2>dV(bt+2))do bt=bt+2;bs=bs+e7/l*1.7 end
local g,j,i,m=bF,d+b,bs,bt
if ag then g,j,i,m=i,m,g,j end
ag=not ag
local k=#p
p[k+1],p[k+2],p[k+3],p[k+4]=z(g),z(j),z(i),z(m)end
if#p>cO*2 then for b=#p,cO*2+1,-1 do p[b]=nil end end
U(p)if l>26 then
local aP,ba=c-z(e5*0.45),d+z(l*0.55)U({c-3,d+z(l*0.2),c-5,d+z(l*0.38),aP+3,ba-2,aP+2,ba+z(l*0.2),aP-3,d+z(l*0.9),aP+2,ba+z(l*0.2),aP+5,d+z(l*0.86),aP+3,ba-2})
end
end
local function ii(c,d,dl,ap,gV)local p,e1={},false
for g=-dl,dl,ap do p[#p+1]=c+g;p[#p+1]=d+(e1 and-gV or 0);e1=not e1 end
U(p)end
local function Y(c,d,p)local M={}for b=1,#p,2 do M[b]=c+p[b];M[b+1]=d+p[b+1]end
U(M)end
local function ci(c,d,o,r)local p={}for b=0,8 do
local a=b/8
p[#p+1]=c-o+z(2*o*a);p[#p+1]=d-z(r*math.sin(3.14*a)*(1.12-0.24*a))end
for b=7,3,-1 do
local a=b/8
local at,S=c-o+2*o*a,d-r*math.sin(3.14*a)*(1.12-0.24*a)local P=r*(0.25+0.09*(b%3)+0.05*b)
local k=#p
p[k+1],p[k+2],p[k+3],p[k+4],p[k+5],p[k+6]=z(at),z(S),z(at+3),z(S+P),z(at),z(S)end
U(p)end
local function fi(c,d,b)local ai=gM[b]if not ai then return end
local ar=bm()local function aY(l,i)local s=ai[l];return s and i>=0 and(s>>i)&1==1 end
for l=1,#ai do
for i=0,10 do
if aY(l,i)then
local al,W=c+i-5,d+l-6
if aY(l,i+1)then am(ar,al,W,al+1,W)end
if aY(l+1,i)then am(ar,al,W,al,W+1)end
end
end
end
bl(ar)end
local bp={}function bp.house(c,d,o,r,l,db)ae=ae+1;e.cut(c,d-r,o,r)local p,ag={},false
for b=0,l do
local fF=z(b*0.8)local g,j=c-2+fF,c+o+1-fF
if ag then g,j=j,g end
ag=not ag
local k=#p
p[k+1],p[k+2],p[k+3],p[k+4]=g,d-r-b,j,d-r-b
end
U(p)local ei=d-x(r*0.55)U({c,d-r,c,d,c+o-1,d,c+o-1,d-r})for b=1,db or 1 do b_(c+z(o*b/((db or 1)+1))-1,ei-1,2,3)end
end
function bp.block(c,d,o,r,hh)ae=ae+1;e.cut(c,d-r,o,r)U({c,d,c,d-r,c+o-1,d-r,c+o-1,d,c,d})U({c-1,d-r-1,c+o,d-r-1,c+o,d-r-2,c-1,d-r-2})local p,ag={},false
for cN=c+o-4,c+o-2 do
local g,j=d-r,d
if ag then g,j=j,g end
ag=not ag
p[#p+1]=cN;p[#p+1]=g;p[#p+1]=cN;p[#p+1]=j
end
U(p)for O=d-r+4,d-4,5 do
local a6={}for cN=c+3,c+o-7,4 do
a6[#a6+1]={cN,O}end
if#a6>0 then
local cr={}for b=1,#a6 do
local g,j=a6[b][1],a6[b][2]for H,s in ipairs({g,j,g,j+2,g,j})do cr[#cr+1]=s end
end
if#a6==1 then U(cr)else U({a6[1][1],O,a6[#a6][1]+1,O,a6[#a6][1]+1,O+1,a6[1][1],O+1})end
end
end
if hh then U({c+x(o/2),d-r,c+x(o/2),d-r-10,c+x(o/2)+8,d-r-8,c+x(o/2),d-r-6})end
end
function bp.church(c,d,o,r)ae=ae+1;e.cut(c,d-r,o,r)
U({c,d,c,d-r,c+o,d-r,c+o,d,c,d})local ai={}for b=0,r-1 do local q=x(b*(o/2+1)/r);ai[#ai+1]={-q,q}end
eW(c+x(o/2),d-2*r,ai)U({c+x(o/2),d-2*r,c+x(o/2),d-2*r-6,c+x(o/2),d-2*r-4,c+x(o/2)-2,d-2*r-4,c+x(o/2)+2,d-2*r-4})b_(c+x(o/2)-1,d-r+3,2,4)
end
function bp.plant(c,d,k,r,hN)local o=k*10
ae=ae+1;e.cut(c,d-r,o,r)local p={c,d,c,d-r}for b=0,k-1 do
local g=c+b*10
for H,s in ipairs({g,d-r-6,g+10,d-r})do p[#p+1]=s end
end
p[#p+1]=c+o;p[#p+1]=d;p[#p+1]=c;p[#p+1]=d
U(p)
for b=0,k-1 do
local g=c+b*10
U({g+1,d-r,g+1,d-r-5,g+3,d-r,g+3,d-r-4,g+5,d-r})end
U({c+3,d-5,c+o-3,d-5,c+o-3,d-3,c+3,d-3})b_(c+o-7,d-r-17,4,17)if hN then U({c+o-5,d-r-19,c+o-2,d-r-22,c+o+2,d-r-21,c+o+4,d-r-24,c+o+9,d-r-23,c+o+12,d-r-26,c+o+18,d-r-25,c+o+11,d-r-24,c+o+8,d-r-21,c+o+3,d-r-20,c+o,d-r-19,c+o-4,d-r-18})end
end
bp.stroke,bp.solid,bp.ink,bp.at,bp.trees,bp.hill=U,eW,b_,Y,ca,ci
t.Art=bp
local fe={v1={39,42,'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd','L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.'},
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
}local function hU(b3,c,d)local m=fe[b3]local function c0(j)return j-(j>92 and 41 or 40)end
for b=1,#m[4],4 do
local h,q,o,r=m[4]:byte(b,b+3)local P=c+c0(h)-m[1]local l=T(480,P+c0(o));P=G(0,P)if l>P then ae=ae+1;e.cut(P,d+c0(q)-m[2],l-P,c0(r))end
end
for o in m[3]:gmatch('%S+')do
local a={o:byte(1,-1)}for b=1,#a,2 do a[b],a[b+1]=_(c0(a[b])-m[1]+c,0,479),c0(a[b+1])-m[2]+d end
U(a)end
end
local function gg(f,a)if a.ghost then return'gh'end
local fU,l=a.now>0 and cc(f)==1,aa(f,77,6)if a.class==1 then return'v'..(l%3+1)end
if a.class==2 then return fU and't3'or't'..(l%2+1)end
if t.country(f).cap==aE(f)and cc(f)==1 then return'c4'end
return fU and l>2 and'c3'or'c'..(l%2+1)end
local fS=0
local function gf(f,a,cZ)if a.ghost or a.class==1 or cZ==0 or f==e.hero then return gg(f,a)end
if cc(f)==1 then return cZ<3 and gg(f,a)or't3'end
if cZ==1 then return't'..(aa(f,77,6)%2+1)end
end
local function g_(b0)for cZ=0,3 do
local k=0
for b=1,a0 do
local c,f=br[b]&0x1FF,(br[b]>>19)&0xFFF
local a=e.on[1]and t.city(f)if a and(c>=26 and c<=453 or f==e.hero)then
local b3=gf(f,a,cZ)if b3 then local m=fe[b3];local H,i=m[3]:gsub('%S+','');k=k+i+#m[4]//4 else k=k+24 end
end
end
fS=cZ
if k<=b0 then return end
end
end
local function fu(f,c,d,a)local b3=not e.mapLite and gf(f,a,fS)if b3 then hU(b3,c,d);return end
if a.ghost then Y(c,d,{-8,6,-8,-4,-3,0,0,-7,4,-1,8,-5,8,6,-8,6});return end
local a4=a.class>1
e.pic(a4 and'place'or'hut',c,d);ae=ae+(a4 and 24 or 9)end
local function g9(f,c,d,cR)local bh=B(f)local function l(b,k)return aa(f,900+b,k)-1 end
if bh==0 then
local g,j=l(1,24)-12,l(2,16)-8
Y(c+g,d-14+j,{-12,1,-8,-1,-4,1,0,-1,4,1,8,-1,12,1});Y(c-g,d+12+j,{-8,1,-4,-1,0,1,4,-1,8,1})if aa(f,71,30)==1 then
Y(c,d-4,{-13,4,14,3,10,10,-9,10,-13,4,0,4,0,-17,10,-2,1,-2,1,-15,0,-17,-8,0,-1,0})Y(c,d-4,{-9,6,10,6,9,8,-8,8})
end
return
elseif bh then
for b=-2,2 do local P=24-math.abs(b)*5+l(b+5,6);Y(c+l(b+9,8)-4,d+b*8,{-P,0,P,0})end
if eH(f)then Y(c,d,{-8,-8,8,8,0,0,8,-8,-8,8,0,0,0,-11,0,11,0,0,-11,0,11,0})end
return
end
local c4,bK=aW(f),aQ(f)local et=bJ(f)==1
if cR then
if c4==3 then b1(f,c-20,d-30,20,13,13);b1(f,c+21,d+4,19,13,13)elseif bK==1 then
ca({{c-27,d-8,14,not et and l(1,3)==0},{c-14,d-19,14},{c+14,d-18,15},{c+27,d-8,13,not et and l(2,3)==0},{c-24,d+22,14},{c+23,d+23,14}})elseif c4==2 then ci(c-18,d-12,13,9);ci(c+18,d+20,13,8)
elseif bK==2 then Y(c,d,{-34,-12,-18,-21,-14,-18,-30,-9,-26,-6,-10,-15});Y(c,d,{10,22,26,13,30,16,14,25,10,22})elseif bK==3 then ca({{c-20,d-12,13,true},{c+22,d+22,13,true}})end
return
end
if c4==3 then
local aq=l(3,3)if aq==0 then
local a9,a5=c+18,d-8
b1(f,c-9,d-38,48,24,25,function(O)return O<a5 and 999 or a9-(O-a5)*15/30 end)b1(f,a9,a5,30,15,17)elseif aq==1 then
local a9,a5=c-14,d-14
b1(f,a9,a5,36,20,20)b1(f,c+14,d-34,30,13,18)U({c+8,d+4,c+14,d-2,c+20,d+5,c+28,d+14,c+20,d+7,c+23,d+14,c+16,d+3,c+17,d+12})
else
b1(f,c,d-40,34,18,20)b1(f,c-19,d-2,26,15,14);b1(f,c+18,d,25,14,15)end
if bK==1 then ca({{c-6,d+29,12},{c+5,d+33,12},{c+30,d+22,11}})end
elseif bK==1 then
local aN={}local ai=c4==2 and{{-12,2,24},{4,4,18},{19,4,18},{33,2,18}}or{{-24,2,18},{-9,4,18},{6,4,18},{20,4,18},{33,2,18}}
if c4==2 then ci(c-12,d-20,18,12);ci(c+17,d-16,15,10)end
for q,eb in ipairs(ai)do
for b=1,eb[2]do
local hZ=c+(b-(eb[2]+1)/2)*eb[3]+(q%2==0 and 4 or-4)+l(q*7+b,5)-2
aN[#aN+1]={z(hZ),d+eb[1]+l(q*5+b,5)-2,13+l(q*3+b,4),not et and l(q*11+b,4)==0}
end
end
ca(aN)elseif c4==2 then
ci(c+4,d-12,22,13);ci(c-16,d+8,19,12);ci(c+18,d+12,18,11)if bK==3 then ca({{c-4,d+27,12,true},{c-28,d-8,12,true}})elseif bK==2 then Y(c,d,{-18,20,12,20,8,23,-14,23,-10,26,6,26})end
elseif bK==2 then
local function d2(bP,d0,o,r,dh,ap)local p,ag={},false
local function q(v,s)return z(c+bP+v+s*0.45),z(d+d0+s-v*0.22)end
local function h(v,s)local g,j=q(v,s);p[#p+1]=g;p[#p+1]=j end
h(0,0);h(o,0);h(o,r);h(0,r);h(0,0)for b=ap,(dh and o or r)-1,ap do
local g,j=dh and b or 0,dh and 0 or b
local i,m=dh and b or o,dh and r or b
if ag then g,j,i,m=i,m,g,j end
ag=not ag
h(g,j);h(i,m)end
U(p)end
local aq=l(4,2)==0
d2(-34,-12,26,17,aq,4);d2(-4,-20,30,18,not aq,3);d2(-24,10,22,17,not aq,99);d2(3,3,25,18,aq,5)
if l(5,3)==0 then bp.house(c-18,d+20,10,6,5)else ca({{c-14,d+24,12,true},{c-33,d+8,11,true}})end
elseif bK==3 then
for b=0,4 do Y(c+({-24,4,24,-10,15})[b+1]+l(b,7)-3,d+({-10,-20,-6,12,18})[b+1]+l(b+6,6)-3,{-5,-3,-2,2,-2,-5,0,2,2,-5,3,2,6,-3})end
if l(8,3)>0 then ca({{c-18,d+26,13,true},{c+3,d+2,14,true}})end
elseif bK==4 then
for b=0,2 do
local aL,aT=c+({-8,8,-10})[b+1],d+({-16,2,20})[b+1]Y(aL,aT,{-24,5,-14,-1,-5,-5,2,-4,5,1,12,4,22,5,12,4,5,1,9,-2,2,-4,6,-4,-5,-5,0,-1,-1,3,5,1})end
else
for b=0,3 do
local aL,aT,A=c+({-18,12,-6,22})[b+1],d+({-6,-14,20,14})[b+1],1+l(b+3,2)*0.3
local p={}for H,s in ipairs({-10,4,-8,-4,-2,-9,5,-7,9,-1,10,4,-10,4,2,4,1,-2,-2,-9,1,-2,5,-7,4,0,7,-4,6,2,9,-1,8,4})do p[#p+1]=z(s*A)end
Y(aL,aT,p)end
end
end
local function eG(aN,c,d,aj)local M={}if aj then
for b=1,#aN do local g,j=aN[b][1],aN[b][2];M[b]={{g,j},{g+(c-g)*0.3,j+(d-j)*0.3}}end
return M
end
local function gY(h,q)local p={}for b=0,4 do
local a=b/4
p[b+1]={(1-a)^2*h[1]+2*a*(1-a)*c+a*a*q[1],(1-a)^2*h[2]+2*a*(1-a)*d+a*a*q[2]}
end
return p
end
if#aN==1 then return{{aN[1],{c,d}}}end
M[1]=gY(aN[1],aN[2])local hr=M[1][3]for b=3,#aN do M[b-1]={aN[b],hr}end
return M
end
local function c1(p,ak)local M={}for b=1,#p do
local g,j=p[G(1,b-1)],p[T(#p,b+1)]
local cv,cw=j[1]-g[1],j[2]-g[2]local aM=G(0.1,(cv*cv+cw*cw)^0.5)M[#M+1]=p[b][1]-cw/aM*ak;M[#M+1]=p[b][2]+cv/aM*ak
end
return M
end
local function dK(p,fy,hj)local b0=fy/2
for b=1,#p-1 do
local aF,aG,as,ao=p[b][1],p[b][2],p[b+1][1],p[b+1][2]
local aM=((as-aF)^2+(ao-aG)^2)^0.5
local m=b0
while m<aM do
local a=m/aM
hj(aF+(as-aF)*a,aG+(ao-aG)*a,-(ao-aG)/aM,(as-aF)/aM)m=m+fy
end
b0=m-aM
end
end
local function fs()local bZ,c6,bw,b6,a7,e3=bm(),bm(),bm(),bm(),bm(),bm()
local f_,fY,fZ,cL=cD(),cD(),cD(),{}local bx,cR={},{}local function b9(ar)return function(g,j,i,m)am(ar,g,j,i,m)end end
for b=1,a0 do
local aO=br[b]local c,d,f=aO&0x1FF,(aO>>9)&0x3FF,(aO>>19)&0xFFF
local b7,ea,eh,fA={},{},{},nil
if b%6==0 then e.pause(2)end
for m=1,6 do
local n,ah=aB(f,m),m%6+1
local aH=n and au(f,n)local Q,L,ab,ac=c+cd[m],d+ce[m],c+cd[ah],d+ce[ah]if B(f)~=0 then
local cv,cw=(ab-Q)/46,(ac-L)/46
am(bZ,Q,L,Q+cv*4,L+cw*4);am(bZ,ab,ac,ab-cv*4,ac-cw*4)end
if n and not bx[aH]then
bx[aH]=true
if bz[aH]then cH(f_,Q,L,ab,ac)end
if(B(f)==nil)~=(B(n)==nil)then
cH(fY,Q,L,ab,ac)local gl,ei=c,d
if B(f)==nil then gl,ei=c+cd[m]+cd[ah],d+ce[m]+ce[ah]end
for q=1,2 do
local al,W=q==1 and Q or ab,q==1 and L or ac
local fJ=(al+2048)*8192+W+2048
local A=cL[fJ]or{0,0,al,W};cL[fJ]=A
A[1],A[2]=A[1]+(gl-al)/46,A[2]+(ei-W)/46
end
cL[#cL+1]={Q,L,ab,ac}elseif aR(f)~=aR(n)and B(f)==nil and B(n)==nil then cH(fZ,Q,L,ab,ac)end
end
if n then
local bQ,fG=e.on[2]and bj[aH],e.on[3]and b5[aH]
local a9,a5=(Q+ab)/2,(L+ac)/2
if bQ then
if aI[bQ].building or e.quality(bQ)==6 then eh[#eh+1]={a9,a5}else b7[#b7+1]={a9,a5};if aI[bQ][3]>=3 then fA=true end end
end
if fG then ea[#ea+1]={a9,a5}end
if bQ or fG then cR[f]=true end
end
end
local aj=e.on[1]and aE(f)
if#eh>0 then
for H,h in ipairs(eG(eh,c,d,aj))do
dK(h,8,function(g,j,cp,cq)am(bw,g-cq*2,j+cp*2,g+cq*2,j-cp*2)end)end
end
if#b7>0 then
for H,h in ipairs(eG(b7,c,d,aj))do
if e.mapLite then ds(bw,c1(h,0));ds(bw,c1(h,1))else ds(bw,c1(h,2.5));ds(bw,c1(h,-2.5))end
if fA and not e.mapLite then ds(bw,c1(h,0))end
end
end
if#ea>0 then
for H,h in ipairs(eG(ea,c,d,aj))do
local ak=#b7>0 and 8 or 0
local cY
local ct={}local q=c1(h,ak)for r=1,#q,2 do ct[#ct+1]={q[r],q[r+1]}end
cY=ct[1]dK(ct,6,function(g,j,cp,cq)
am(b6,cY[1],cY[2],g,j);am(b6,g,j,g+cp*3,j+cq*3);am(b6,g,j,g-cp*3,j-cq*3)cY={g,j}end)am(b6,cY[1],cY[2],ct[#ct][1],ct[#ct][2])end
end
end
cI(f_,function(g,j,i,m)am(c6,g-1,j-1,i-1,m-1);am(c6,g+1,j+1,i+1,m+1)end,3)
cI(fY,function(g,j,i,m)am(a7,g,j,i,m);am(a7,g,j+1,i,m+1)end,2.5)cI(fZ,function(g,j,i,m)local cp,cq=(m-j)*0.12,(g-i)*0.12
am(bZ,g,j,g+(i-g)*0.6,j+(m-j)*0.6);am(bZ,g+cp,j+cq,g+(i-g)*0.6+cp,j+(m-j)*0.6+cq)end,0)for q=5,e.mapLite and 0 or 15,5 do
local l=cD()for H,A in ipairs(cL)do
local g,j=cL[(A[1]+2048)*8192+A[2]+2048],cL[(A[3]+2048)*8192+A[4]+2048]local fK,fM=G(0.3,(g[1]^2+g[2]^2)^0.5),G(0.3,(j[1]^2+j[2]^2)^0.5)cH(l,g[3]+g[1]/fK*q,g[4]+g[2]/fK*q,j[3]+j[1]/fM*q,j[4]+j[2]/fM*q)
end
cI(l,q==15 and function(g,j,i,m)if x(g+j)%3>0 then am(e3,g,j,i,m)end end or b9(e3),1)end
bl(a7);bl(c6);bl(bw);bl(b6);bl(bZ);bl(e3)local bB,cj,fB
if not e.mapLite then g_(df-100-ae)end
for b=1,a0 do
local aO=br[b]local c,d,f=aO&0x1FF,(aO>>9)&0x3FF,(aO>>19)&0xFFF
local a=e.on[1]and t.city(f)if b%8==0 then e.pause(2)end
if a and c>=26 and c<=453 and f~=e.hero then fu(f,c,d,a)end
if a and f==e.hero then fu(f,c,d,a)end
if e.Great and c>=34 and c<=445 then e.Great.mark(f,c,d,Y)end
if a and cc(f)==1 and c>=26 and c<=440 and e.Town and e.person and#e.Town.tags(aE(f))>0 then
ae=ae+1;e.cut(c+19,d-37,17,20);b_(c+21,d-36,2,20);b_(c+23,d-36,11,8)end
if f==e.sel then
for q=0.94,0.84,-0.05 do
local p={}for m=1,7 do local ah=(m-1)%6+1;p[#p+1]=_(z(c+cd[ah]*q),0,479);p[#p+1]=z(d+ce[ah]*q)end
U(p)end
end
if f==e.hero then bB,cj,fB=c,d,a end
for m=1,6 do
local n=aB(f,m)if n and f<n and c9[au(f,n)]then
local cv,cw=cd[m]+cd[m%6+1],ce[m]+ce[m%6+1]for r=1,3 do
local al,W=z(c+cv*r/4),z(d+cw*r/4)if al>3 and al<476 then b_(al-2,W-2,5,5)end
end
end
end
end
local hD=((e.follow and 540 or df)-ae)/G(1,a0)gd=hD<10
local fH=1
for H,q in ipairs({17,19,23})do if a0%q~=0 then fH=q;break end end
for k=1,a0 do
if ae>=(e.follow and 540 or df)then break end
if k%4==0 then e.pause(2)end
local b=(k*fH)%a0+1
local aO=br[b]local c,d,f=aO&0x1FF,(aO>>9)&0x3FF,(aO>>19)&0xFFF
local aj=e.on[1]and aE(f)if c>=34 and c<=445 then
local eR=e.on[4]and hC(f)if eR then
local as,ao=aj and c-24 or c,aj and d+18 or d
fi(as,ao,eR)if dQ and dQ[f]then Y(as+10,ao,{-3,0,3,0,0,0,0,-3,0,3})end
if ew and ew[f]then Y(as,ao,{-9,8,9,-8})end
elseif e.on[5]and not aj and f~=e.hero and e.mapLite then
local bP=cR[f]and 20 or 0
if B(f)==0 then if f%3==0 then Y(c,d,{-8,1,-4,-1,0,1,4,-1,8,1})end
elseif B(f)then Y(c,d,{-14,0,14,0})elseif aW(f)==3 then Y(c-bP,d-bP/2,{-12,9,-1,-10,11,9,4,-2,1,4,-1,-10})
elseif aQ(f)==1 then ca({{c-bP-6,d+8,13},{c-bP+7,d+9,12}})elseif aW(f)==2 then Y(c-bP,d+4,{-12,3,-6,-3,1,-4,7,-1,12,3})end
elseif e.on[5]and not aj and f~=e.hero and not(e.Great and e.Great.busy(f))then
g9(f,c,d,cR[f])end
if aj and e.on[3]and K[aj]and K[aj].stop==f and not K[aj].ghost and not eR then fi(c+25,d+20,17)end
if e.on[7]and e.on[2]and cR[f]and not aj and f~=e.hero then
local Z
for m=1,6 do
local n=aB(f,m);local b7=n and bj[au(f,n)]if b7 and(not Z or aI[b7][3]>aI[Z][3])then Z=b7 end
end
if Z then ae=ae+3;e.cut(c-26,d-11,53,23);e.box(c-26,d-11,53,23);e.text(c-25,d-9,t.roadname(Z),51,16,true)end
end
if e.on[6]then
local fC=e.heat(f)if fC<=0 then Y(c+20,d-20,{-6,0,6,0,0,0,-3,-5,3,5,0,0,3,-5,-3,5})elseif fC<25 then Y(c+20,d-20,{-8,3,-8,-1,-4,-2,-2,-6,3,-6,5,-2,8,-1,8,3,-8,3})else Y(c+20,d-20,{-3,-3,3,-3,3,3,-3,3,-3,-3,-6,-6,-3,-3,3,-3,6,-6,3,-3,3,3,6,6,3,3,-3,3,-6,6})end
end
end
end
if bB and bB>16 and bB<463 then g8(bB,cj,fB)end
end
local function ft()local aP,ba=460/e.cols,452/e.rows
local es,eo,c6,bw,b6,fL=bm(),bm(),bm(),bm(),bm(),bm()local f2,f1,dw=cD(),cD(),cD()
local aS,ai,fg=e.cols,e.rows,e.totalHex
local function fW(f)local g,j=(f-1)%aS,(f-1)//aS;return 10.001+(g+0.25+j%2*0.5)*aP,110.001+(j+0.5)*ba end
local bs,bt={},{};for m=1,4 do bs[m],bt[m]=cd[m]*aP/80,ce[m]*ba/69 end
local hK,hJ=e.on[2],e.on[3]
for f=1,fg do
if f%60==0 then e.pause(4)end
local g,j=(f-1)%aS,(f-1)//aS
local c,d=10.001+(g+0.25+j%2*0.5)*aP,110.001+(j+0.5)*ba
local w=a_[f]local bh,bW=(w>>15)&0x3F,w&0xF
for m=1,3 do
local ah=m+1
local n
if m==1 then if g+1<aS then n=f+1 end
elseif j+1<ai then local i=g+j%2-(m==3 and 1 or 0);if i>=0 and i<aS then n=(j+1)*aS+i+1 end end
if n then
local aH=f*(fg+1)+n
local r=a_[n]local dF=(r>>15)&0x3F
local eU=(bh==0)~=(dF==0)local a7=not eU and bh==0 and dF==0 and bW~=r&0xF
if eU or a7 or bz[aH]then
local Q,L,ab,ac=c+bs[m],d+bt[m],c+bs[ah],d+bt[ah]if eU then cH(f2,Q,L,ab,ac)elseif a7 then cH(f1,Q,L,ab,ac)end
if bz[aH]then cH(dw,Q,L,ab,ac)end
end
local ef,hW=hK and bj[aH],hJ and b5[aH]local bv,bg=c+bs[m]+bs[ah],d+bt[m]+bt[ah]if ef and e.quality(ef)~=6 then
am(bw,c,d,bv,bg);am(bw,c,d,c,d+1);am(bw,c,d+1,bv,bg+1)end
if hW then
am(b6,c+2,d+3,bv+2,bg+3)
local a9,a5=(c+bv)/2+2,(d+bg)/2+3
if e.totalHex<=1200 then am(b6,a9,a5,a9-(bg-d)*0.2,a5+(bv-c)*0.2)end
end
end
end
if bh>1 then am(fL,c-aP/3,d,c+aP/3,d)end
end
local aD=e.totalHex>1200 and 2 or 3
cI(f2,function(g,j,i,m)am(es,g,j,i,m);am(es,g,j+1,i,m+1)end,1,aD)
cI(dw,function(g,j,i,m)am(c6,g,j,i,m)end,1,aD)local eu=0
cI(f1,function(g,j,i,m)eu=eu+1;if eu%3>0 then am(eo,g,j,i,m);am(eo,g+1,j,i+1,m)end end,0,2)bl(es);bl(bw);bl(eo);bl(c6);bl(fL);bl(b6)
local hV=next(c9)~=nil
for b=1,a0 do
local aO=br[b]local c,d,f=aO&0x1FF,(aO>>9)&0x3FF,(aO>>19)&0xFFF
if e.on[1]and aE(f)and cc(f)==1 then
local a4=t.city(f).class>=3
b_(c-(a4 and 3 or 2),d-(a4 and 3 or 2),a4 and 7 or 5,a4 and 7 or 5)if t.country(f).cap==aE(f)then ae=ae+1;e.box(c-6,d-6,13,13)end
end
if b%100==0 then e.pause(3)end
if hV then for m=1,3 do local n=aB(f,m);if n and c9[au(f,n)]then b_(c-1,d-1,4,4)end end end
if f==e.hero then e.cut(c-10,d-27,21,22);e.ink(c-9,d-26,19,18);t.drawMan(c,d-24,e.cut);eW(c,d-8,{{-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0}})end
if f==e.sel then ae=ae+1;e.box(c-8,d-8,17,17)end
end
for j=1,e.rows-1,2 do
local p={}e.pause(2)for g=0,e.cols do
local f=g<e.cols and 1+g+j*e.cols
if f and B(f)==0 and ae<df then
local c,d=fW(f)local k=#p
p[k+1],p[k+2],p[k+3],p[k+4]=z(c-aP*0.25),z(d+1),z(c+aP*0.25),z(d-1)
if#p>=cO*2 then U(p);p={}end
else U(p);p={}end
end
end
if e.on[5]then
local hc=G(1,x(e.totalHex/700))for k=1,e.totalHex do
if ae>=(e.follow and 540 or df)then break end
local f=(k*37)%e.totalHex+1
if k%60==0 then e.pause(3)end
if B(f)==nil and not aE(f)and aa(f,5,hc)==1 then
local c,d=fW(f);c,d=z(c),z(d)if aW(f)==3 then U({c-5,d+4,c-1,d-4,c+5,d+4,c+2,d-1,c+1,d+3,c,d-2})elseif aQ(f)==1 then U({c-3,d+3,c-3,d-3,c-5,d+1,c-1,d+1,c-3,d-3});U({c+3,d+5,c+3,d-1,c+1,d+3,c+5,d+3,c+3,d-1})
elseif aW(f)==2 and f%2==0 then U({c-5,d+2,c-2,d-1,c+2,d-1,c+5,d+2})end
end
end
end
end
function t.prepare()if e.screen~='map'and e.screen~='world'then
if a0>64 then br={};a0=0 end
return
end
if not bq then return end
local a4=(e.screen=='world')local fI=table.concat({e.screen,e.center,e.sel,e.hero,e.encode(),e.year,e.debug and 1 or 0,e.follow and e.follow.key or 0},':')
if e.layerKey==fI and cm then return end
local at,S=bH(e.center)local eN=_(at*80+S%2*40,200,e.cols*80-240)S=_(S,3,e.rows-4)c9={};a0=0;dT={}if a4 then for k=1,e.nations do dT[k]={x=0,y=0,k=0}end end
local cW=e.sel
if e.follow then
cW=nil
for b=e.follow.at,#e.follow.path-1 do c9[au(e.follow.path[b],e.follow.path[b+1])]=true end
end
while cW and t.routeParent(cW)do
local h=t.routeParent(cW)c9[au(cW,h)]=true;cW=h
end
for f=1,e.totalHex do
if f%200==0 then e.pause(3)end
local g,j=bH(f)local c,d=240+g*80+j%2*40-eN,319+(j-S)*69
if a4 then
c,d=z(10+(g+0.25+j%2*0.5)*460/e.cols),z(110+(j+0.5)*452/e.rows)local P=dT[aR(f)];if P then P.x=P.x+c;P.y=P.y+d;P.k=P.k+1 end
end
if c>=0 and c<480 and d>=107 and(a4 or d<=(e.follow and 470 or 530))then
a0=a0+1
br[a0]=(c&0x1FF)|((d&0x3FF)<<9)|(f<<19)end
end
for b=a0+1,#br do br[b]=nil end
e.tiles=br;e.tileCount=a0
if ctx and ctx.layers and cm~=false then
local aX=e.g
local bf=pcall(function()if not cm then cm=ctx.layers:create(480,576)end
local k,az=0,{}e.g={polyline=function(H,h)k=k+1;az[k]=h end,rect=function(H,c,d,o,r,aq)az[k+1],az[k+2],az[k+3],az[k+4],az[k+5]=c,d,o,r,aq or 0;k=k+5 end,line=function(H,g,j,i,m)k=k+1;az[k]={g,j,i,m}end,text=function(H,c,d,A,aq)az[k+1],az[k+2],az[k+3],az[k+4]=A,c,d,aq or 0;k=k+4 end,
}ae=0
if a4 then ft()else fs()end
e.g=aX
cm:draw(function(cn)cn:clear(0)local b=1
while b<=k do
local ak=az[b]local a=type(ak)if a=='table'then
if#ak==4 or not cn.polyline then for q=1,#ak-3,2 do cn:line(ak[q],ak[q+1],ak[q+2],ak[q+3])end else cn:polyline(ak)end
b=b+1
elseif a=='string'then
local aq=az[b+3]if aq==0 then cn:text(az[b+1],az[b+2],ak)else cn:text(az[b+1],az[b+2],ak,aq)end
b=b+4
else
local aq=az[b+4]if aq==0 then cn:rect(ak,az[b+1],az[b+2],az[b+3])else cn:rect(ak,az[b+1],az[b+2],az[b+3],aq)end
b=b+5
end
end
end)end)e.g=aX
if bf then e.layerKey=fI else cm=false end
end
end
function t.showmap(a4)if cm then
e.g:image(cm,0,0)else
ae=0
if a4 then ft()else fs()end
end
if a4 and e.on[1]then
for k,P in ipairs(dT)do
if P.k>0 then
local c,d=_(z(P.x/P.k),62,418),_(z(P.y/P.k),130,520)
e.cut(c-58,d-13,117,27);e.box(c-58,d-13,117,27)e.bold(c-55,d-10,t.title(I[k]),111,17,true)end
end
elseif not a4 then
if e.on[1]then
for b=1,a0 do
local aO=br[b]local c,d,f=aO&0x1FF,(aO>>9)&0x3FF,(aO>>19)&0xFFF
if aE(f)and cc(f)==1 and d>=118 and d<=524 then
local ao=d+18;local as=_(c-52,6,ao>298 and 314 or 366)e.cut(as-1,ao-1,107,26);e.card(as,ao,105,24,function()e.sel=f;e.layerKey=nil end)e.bold(as+3,ao+2,t.title(t.city(f)),99,17,true)end
end
end
local fp=B(e.center)==nil and I[aR(e.center)]or nil
if fp then
e.cut(10,84,134,30);e.card(10,84,133,29)e.ink(16,90,6,17);e.ink(22,90,5,8)e.bold(32,87,t.title(fp),106,19)end
e.cut(10,544,78,24);e.box(10,544,78,24)e.text(12,546,af(false,'10 km'),74,16,true)end
end
function t.travel(ad,Y,fT)
local A,i,P,r,k=e.screen,e.center,e.sel,e.hero,e.hitCount
local f=ad[Y]e.screen,e.center,e.sel,e.hero='map',f,f,f
e.follow={path=fT and{}or ad,at=Y,key=(fT and'p'or'r')..Y..'.'..ad[#ad]}local bf,ah=pcall(function()t.prepare();if not e.dry then t.showmap(false)end end)
e.screen,e.center,e.sel,e.hero,e.follow,e.hitCount=A,i,P,r,nil,k
if not bf then error(ah,0)end
if e.dry then error('ready',0)end
local at,S=bH(f)local eN=_(at*80+S%2*40,200,e.cols*80-240)S=_(S,3,e.rows-4)return function(b)local g,j=bH(b);return 240+g*80+j%2*40-eN,319+(j-S)*69 end
end
function t.roadPath(av,bf)local q,cs,b={av},{[av]=0},1
while b<=#q do
local f=q[b];b=b+1
if f~=av and bf(f)then local M={};while f~=0 do M[#M+1]=f;f=cs[f]end;return M end
for m=1,6 do local n=aB(f,m);if n and not cs[n]and bj[au(f,n)]then q[#q+1]=n;cs[n]=f end end
end
end
function t.layRail(ad)for b=1,#ad do
local f=ad[b]if b>1 then b5[au(f,ad[b-1])]=true end
local a=t.city(f);if a and not a.ghost then a.station=true;a.stop=a.stop or f end
end
t.buildNets();e.layerKey=nil
end
function t.paveRoad(ad,cl)
for b=2,#ad do local l=aI[bj[au(ad[b],ad[b-1])]];if l and l[3]<cl then l[3]=cl;l.building=nil;l.changed=true end end
e.layerKey=nil
end
function t.packWorldDelta()if not K or e.year<=e.base then return''end
local M,dv={},{}for f=1,#K do
local a=K[f]M[f]=string.format('%d',a.live or a.pop)end
for D,l in ipairs(aI)do
if l.changed then
dv[#dv+1]=string.format('%d:%d:%d:%d:%d',D,l[3],l.overload or 0,l.building or 0,l.yearsLeft or 0)end
end
return table.concat(M,';')..'|'..table.concat(dv,';')
end
t.Cities=function()return K end
t.Countries=function()return I end
t.drawCost=function()return ae end
t.Roads=function()return aI end
t.Events=function()return dj end
t.Lakes=function()return cb end
e.World=t
V.reg('world',t)
end
do
local e=V.V
local x,T,G,z=V.math.fl,V.math.min,V.math.max,V.math.round
local X={out={},lod=0}e.Iso=X
local bT,bc=16,30
local be={}local a8,cf,a3,cg,bU={},0,0,479,799
local bB,cj,bP,d0=40,25,240,190
local fl,fm=0,0
local dG=(1<<bc)-1
function X.begin(h9,bi,Q,L,o,r,at,S)cf,a3,cg,bU=h9,bi,Q,L
bB,cj,bP,d0=o,r,at,S
a8={}for b=0,(L-bi+1)*bT do a8[b]=0 end
be={}for b=0,(L-bi+1)*bT do be[b]=0 end
X.out={}end
function X.at(v,s)fl,fm=v,s end
local function an(v,s,u)v,s=v+fl,s+fm;return bP+(v-s)*bB,d0+(v+s)*cj-(u or 0)end
X.P=an
local dc=0
local bo,aQ={},{}local function a6(h,k,O)local g,j=1e9,-1e9
local al,W=h[k-1],h[k]for b=1,k,2 do
local bv,bg=h[b],h[b+1]if(W<=O and bg>=O)or(bg<=O and W>=O)then
local c,u=al,bv
if W~=bg then c=al+(O-W)*(bv-al)/(bg-W);u=c end
if c<g then g=c end;if u<g then g=u end;if c>j then j=c end;if u>j then j=u end
end
al,W=bv,bg
end
return g,j
end
local function bC(h)local k=#h
local dn,dm=1e9,-1e9
for b=2,k,2 do local d=h[b];if d<dn then dn=d end;if d>dm then dm=d end end
local bi,L=G(a3,x(dn+0.5)),T(bU,x(dm+0.5))if bi>L then return end
dc=dc+(L-bi)*3
for d=bi,L do bo[d],aQ[d]=1e9,-1e9 end
local al,W=h[k-1],h[k]for b=1,k,2 do
local bv,bg=h[b],h[b+1]local ax,aK,aV,a2=al,W,bv,bg
if aK>a2 then ax,aK,aV,a2=aV,a2,ax,aK end
local av,b9=-(-aK//1)|0,a2//1|0
if av<bi then av=bi end;if b9>L then b9=L end
if aK==a2 then
if av==b9 then
if aV<ax then ax,aV=aV,ax end
if ax<bo[av]then bo[av]=ax end;if aV>aQ[av]then aQ[av]=aV end
end
elseif av<=b9 then
local m=(aV-ax)/(a2-aK)local c=ax+(av-aK)*m
for d=av,b9 do
if c<bo[d]then bo[d]=c end;if c>aQ[d]then aQ[d]=c end
c=c+m
end
end
al,W=bv,bg
end
if bi<dn then bo[bi],aQ[bi]=a6(h,k,dn)end
if L>dm then bo[L],aQ[L]=a6(h,k,dm)end
local Y=(bi-a3)*bT
for d=bi,L do
local g,j=(bo[d]+0.5)//1|0,(aQ[d]+0.5)//1|0
if g<0 then g=0 end;if j>479 then j=479 end
if g<=j then
local da,eg=Y+g//bc,Y+j//bc
local F,ah=dG<<(g%bc)&dG,dG>>(bc-1-j%bc)if da==eg then a8[da]=a8[da]|(F&ah)
else
a8[da]=a8[da]|F
for o=da+1,eg-1 do a8[o]=dG end
a8[eg]=a8[eg]|ah
end
end
Y=Y+bT
end
end
X.mark=bC
local J
local function dI(c,d)local k=#J
if k>=112 then local av=J;J={av[k-1],av[k]};k=2;X.out[#X.out+1]=J end
J[k+1]=c;J[k+2]=d
end
local function a1(c,d)J={c,d};X.out[#X.out+1]=J end
local function ee(c,d)local k=#J;if J[k-1]~=c or J[k]~=d then dI(c,d)end end
local function ad(h)if dc>2500 then dc=0;e.pause(8)end
local a8,be,cf,a3,cg,bU=a8,be,cf,a3,cg,bU
local aY=false
local aV,a2=(h[1]+0.5)//1|0,(h[2]+0.5)//1|0
for b=3,#h-1,2 do
local ax,aK=aV,a2
aV,a2=(h[b]+0.5)//1|0,(h[b+1]+0.5)//1|0
local aL,aT=aV-ax,a2-aK
local k,F=aL<0 and-aL or aL,aT<0 and-aT or aT
if F>k then k=F end
dc=dc+k+2
local d8=b==3 and 0 or 1
if aK<a3 and a2<a3 or aK>bU and a2>bU or ax<cf and aV<cf or ax>cg and aV>cg then
aY=false
elseif ax<cf or aV<cf or ax>cg or aV>cg or aK<a3 or a2<a3 or aK>bU or a2>bU then
local aP,ba=k>0 and aL/k or 0,k>0 and aT/k or 0
local cB,cC=ax,aK
for q=d8,k do
local c,d=(ax+aP*q+0.5)//1|0,(aK+ba*q+0.5)//1|0
local o,bV=0,0
local eA=c>=cf and c<=cg and d>=a3 and d<=bU
if eA then o=(d-a3)*bT+c//bc;bV=1<<(c%bc);eA=a8[o]&bV==0 end
if eA then
if not aY then a1(c,d);aY=true end
be[o]=be[o]|bV
elseif aY then ee(cB,cC);aY=false end
cB,cC=c,d
end
elseif aL==0 then
local ap=aT<0 and-1 or 1
local bV,ha=1<<(ax%bc),ap*bT
local o=(aK+ap*d8-a3)*bT+ax//bc
for q=d8,k do
if a8[o]&bV==0 then
if not aY then a1(ax,aK+ap*q);aY=true end
be[o]=be[o]|bV
elseif aY then ee(ax,aK+ap*(q-1));aY=false end
o=o+ha
end
else
local aP,ba=aL/k,aT/k
local dR,dS=ax+0.5,aK-a3+0.5
for q=d8,k do
local c,d=(dR+aP*q)//1|0,(dS+ba*q)//1|0
local o,bV=d*bT+c//bc,1<<(c%bc)
if a8[o]&bV==0 then
if not aY then a1(c,d+a3);aY=true end
be[o]=be[o]|bV
elseif aY then ee((dR+aP*(q-1))//1|0,((dS+ba*(q-1))//1|0)+a3);aY=false end
end
end
if aY then ee(aV,a2)end
end
end
X.path=ad
local function a7(a)local h={}for b=1,#a,3 do h[#h+1],h[#h+2]=an(a[b],a[b+1],a[b+2])end
ad(h)end
X.line=a7
local function cz(a)local h={}for b=1,#a,3 do h[#h+1],h[#h+2]=an(a[b],a[b+1],a[b+2])end
bC(h)end
X.cover=cz
local function eF(aF,aG,as,ao,at,S,aL,aT,ap)if X.lod>0 then ap=ap+X.lod end
local aM=G(math.abs(as-aF),math.abs(ao-aG),math.abs(at-aL))
local k=x(aM/ap)if k<1 then return end
local h,ag={},false
for b=1,k do
local a=b/(k+1)local Q,L,ab,ac=aF+(as-aF)*a,aG+(ao-aG)*a,aL+(at-aL)*a,aT+(S-aT)*a
if ag then Q,L,ab,ac=ab,ac,Q,L end
ag=not ag
h[#h+1]=Q;h[#h+1]=L;h[#h+1]=ab;h[#h+1]=ac
end
ad(h)end
X.hatch=eF
local function cG(g,j,i,m,ap)local aF,aG=an(g[1],g[2],g[3]);local as,ao=an(j[1],j[2],j[3]);local at,S=an(i[1],i[2],i[3]);local aL,aT=an(m[1],m[2],m[3])eF(aF,aG,as,ao,at,S,aL,aT,ap)end
local function h8(aF,aG,as,ao,u,r,k,o)
local h={}local aM=as-aF
for b=1,k do
local i=aF+aM*b/(k+1)-o/2
for q=0,o-1 do
local c=i+q
local d=aG+(ao-aG)*(c-aF)/aM-u
local g,j=d,d-r
if q%2==1 then g,j=j,g end
h[#h+1]=c;h[#h+1]=g;h[#h+1]=c;h[#h+1]=j
end
if o%2==1 then local c=i+o-1;h[#h+1]=c;h[#h+1]=aG+(ao-aG)*(c-aF)/aM-u end
end
if#h>=4 then ad(h)end
end
local function h3(N,R,E,C,bb,aA,ak)ak=ak or{}local cB,cC=an(N,C,bb);local a9,a5=an(E,C,bb);local bF,f4=an(E,R,bb)local r=aA-bb
local aq=ak.fl or 1
local ex=r/aq
local h6=G(2,T(ak.wh or 5,x(ex*0.5)))if(ak.nl or 0)>0 then for b=0,aq-1 do h8(cB,cC,a9,a5,b*ex+ex*0.32,h6,ak.nl,ak.w or 2)end end
if(ak.dark or 3)>0 then eF(a9,a5,bF,f4,bF,f4-r,a9,a5-r,ak.dark or 3)end
a7({N,C,bb,E,C,bb,E,R,bb,E,R,aA,E,C,aA,E,C,bb,E,C,aA,N,C,aA,N,C,bb})cz({N,C,bb,E,C,bb,E,R,bb,E,R,aA,E,C,aA,N,C,aA})end
X.walls=h3
local function hi(N,R,E,C,u,bn)
bn=bn or 0.06
a7({N,C,u,N,R,u,E,R,u,E,C,u,N,C,u})if bn>0 then a7({N+bn,C-bn,u,N+bn,R+bn,u,E-bn,R+bn,u,E-bn,C-bn,u,N+bn,C-bn,u})end
cz({N,C,u,N,R,u,E,R,u,E,C,u})end
X.flat=hi
local function hl(N,R,E,C,u,l,gX,ap)
local ah=0.035
N,R,E,C=N-ah,R-ah,E+ah,C+ah
ap=ap or 3
if gX=='v'then
local F=(N+E)/2
cG({E,C,u},{E,R,u},{F,R,u+l},{F,C,u+l},G(2,ap-1))a7({N,C,u,E,C,u,F,C,u+l,N,C,u,F,C,u+l,F,R,u+l,E,R,u,E,C,u})cz({N,C,u,E,C,u,E,R,u,F,R,u+l,F,C,u+l})
else
local F=(R+C)/2
cG({N,C,u},{E,C,u},{E,F,u+l},{N,F,u+l},ap+2)cG({E,C,u},{E,R,u},{E,F,u+l},{E,F,u+l},2)a7({E,R,u,E,C,u,E,F,u+l,E,R,u,E,C,u,N,C,u,N,F,u+l,E,F,u+l})cz({N,C,u,E,C,u,E,R,u,E,F,u+l,N,F,u+l})
end
end
X.gable=hl
local function hm(N,R,E,C,u,l,ap)local ah=0.035
N,R,E,C=N-ah,R-ah,E+ah,C+ah
local cT,cU=E-N,C-R
local g,j,i,m
if cT>=cU then g,j,i,m=N+cU/2,R+cU/2,E-cU/2,R+cU/2 else g,j,i,m=N+cT/2,C-cT/2,N+cT/2,R+cT/2 end
ap=ap or 3
local d1,cr={g,j,u+l},{i,m,u+l}if cT>=cU then
cG({N,C,u},{E,C,u},cr,d1,ap+2);cG({E,C,u},{E,R,u},cr,cr,2)a7({N,C,u,E,C,u,E,R,u,i,m,u+l,E,C,u,i,m,u+l,g,j,u+l,N,C,u})cz({N,C,u,E,C,u,E,R,u,i,m,u+l,g,j,u+l})else
cG({N,C,u},{E,C,u},d1,d1,ap+2);cG({E,C,u},{E,R,u},cr,d1,2)
a7({N,C,u,E,C,u,E,R,u,i,m,u+l,g,j,u+l,E,C,u,g,j,u+l,N,C,u})cz({N,C,u,E,C,u,E,R,u,i,m,u+l,g,j,u+l})end
end
X.hip=hm
local function hF(v,s,l,aw,bb,aA,bA,fr)local c,d=an(v,s,0)local b=cj/bB
local h={}local function fh(at,S,dw,av,b9,k)for q=0,k do local g=av+(b9-av)*q/k;h[#h+1]=at+dw*math.cos(g);h[#h+1]=S+dw*b*math.sin(g)end end
local k=l>=7 and 8 or 4
if bA=='dome'or bA=='cone'then
local q={}local r=bA=='dome'and aw or aw*2
if bA=='dome'then for n=0,8 do local g=math.pi*(1-n/8);q[#q+1]=c+aw*math.cos(g);q[#q+1]=d-aA-r*math.sin(g)end
else q={c-aw-1,d-aA,c,d-aA-r,c+aw+1,d-aA}end
for n=1,T(4,x(aw/2))do local g=n/(x(aw/2)+1);local a=bA=='dome'and(1-g*g)^0.5 or 1-g
q[#q+1]=c+aw*g;q[#q+1]=d-aA+1;q[#q+1]=c+aw*g;q[#q+1]=d-aA-r*a;q[#q+1]=c+aw*g;q[#q+1]=d-aA+1 end
ad(q)local F={}if bA=='dome'then for n=0,8 do local g=math.pi*(1-n/8);F[#F+1]=c+aw*math.cos(g);F[#F+1]=d-aA-r*math.sin(g)end else F={c-aw-1,d-aA,c,d-aA-r,c+aw+1,d-aA}end
bC(F)else
fh(c,d-aA,aw,0,2*math.pi,2*k);ad(h);bC(h);h={}end
if(fr or 2)>0 and l>=2 then
local q,ag={},false
local g=l*0.25
while g<l do
local a=g/l
local O=(1-a*a)^0.5*b
local Q,L,ab,ac=c+g,d-bb+l*O,c+aw*a,d-aA+aw*O
if ag then Q,L,ab,ac=ab,ac,Q,L end
ag=not ag
q[#q+1]=Q;q[#q+1]=L;q[#q+1]=ab;q[#q+1]=ac
g=g+(fr or 2)+X.lod
end
if#q>=4 then ad(q)end
end
h={c-aw,d-aA}fh(c,d-bb,l,math.pi,0,k)h[#h+1]=c+aw;h[#h+1]=d-aA
ad(h);bC(h)end
X.round=hF
local function g6(v,s,l,hq)local c,d=an(v,s,0)
local h={}for q=0,12 do local g=math.pi*q/6;h[#h+1]=c+l*math.cos(g);h[#h+1]=d+l*cj/bB*math.sin(g)end
ad(h);if hq then bC(h)end
end
X.disc=g6
local function hX(v,s,A,hg)local c,d=an(v,s,0)if hg then
local h,o={},A*0.36
for q=0,3 do
local O=d-A+A*0.27*q
local g=o*(0.25+q*0.25)h[#h+1]=c+g*0.45;h[#h+1]=O;h[#h+1]=c-g;h[#h+1]=O+A*0.2;h[#h+1]=c+g;h[#h+1]=O+A*0.2
h[#h+1]=c+1;h[#h+1]=O+A*0.05;h[#h+1]=c+g*0.8;h[#h+1]=O+A*0.13
end
h[#h+1]=c;h[#h+1]=d-2;h[#h+1]=c;h[#h+1]=d
ad(h);bC({c,d-A,c-o,d-2,c+o,d-2})
else
local l=A*0.36
local S=d-A*0.62
local h,F={c,d,c,S+l},{}for q=0,9 do
local g=math.pi/2+q*math.pi*2/9
local n=l*(0.92+(q*7+x(c))%3*0.1)h[#h+1]=c+n*math.cos(g);h[#h+1]=S+n*math.sin(g);F[#F+1]=h[#h-1];F[#F+1]=h[#h]end
local q=1
while q<l*1.5 do
local O=S+l*0.75-q
local dl=G(0,l*l-(O-S)*(O-S))^0.5
local g,j=c+dl*0.1,c+dl*0.9
if x(q/2)%2==1 then g,j=j,g end
h[#h+1]=g;h[#h+1]=O;h[#h+1]=j;h[#h+1]=O
q=q+2+X.lod
end
ad(h);bC(F);bC({c-1,d,c+1,d,c+1,S,c-1,S})end
end
X.tree=hX
function X.flag(v,s,u,r)
local c,d=an(v,s,u)ad({c,d,c,d-r,c+8,d-r+1,c+8,d-r+5,c,d-r+5,c,d-r+2,c+8,d-r+3})end
function X.cross(v,s,u,A)local c,d=an(v,s,u)ad({c,d,c,d-A,c,d-A*0.65,c-A*0.3,d-A*0.65,c+A*0.3,d-A*0.65})end
function X.redcross(v,s,u,A)local c,d=an(v,s,u)local g=A/2
local h={}for q=-1,1 do h[#h+1]=c-g+2;h[#h+1]=d+q;h[#h+1]=c+g-2;h[#h+1]=d+q end
ad(h);h={}for q=-1,1 do h[#h+1]=c+q;h[#h+1]=d-g+2;h[#h+1]=c+q;h[#h+1]=d+g-2 end
ad(h)h={c-g,d-g,c+g,d-g,c+g,d+g,c-g,d+g,c-g,d-g}ad(h);bC(h)end
function X.smoke(v,s,u,A)
local c,d=an(v,s,u)local h={}for q=0,3 do
local at,S,l=c+3+q*A*0.9,d-3-q*A*0.55,2+q*1.3
for g=0,5 do h[#h+1]=at-l*math.cos(g*1.05);h[#h+1]=S-l*math.sin(g*1.05)end
end
ad(h)end
function X.car(v,s,dK)local c,d=an(v,s,0)local b=cj/bB*(dK and 1 or-1)local h={}
for q=0,3 do local g,j=-5,5;if q%2==1 then g,j=j,g end;h[#h+1]=c+g;h[#h+1]=d+g*b-q;h[#h+1]=c+j;h[#h+1]=d+j*b-q end
ad(h)ad({c-3,d-3*b-4,c-2,d-2*b-6,c+2,d+2*b-6,c+3,d+3*b-4})bC({c-5,d-5*b-4,c+5,d+5*b-4,c+5,d+5*b,c-5,d-5*b})end
function X.show(M)
if e.dry then error('ready',0)end
local w=e.g
for b=1,#M do
local h=M[b]if#h>=4 then if w.polyline then w:polyline(h)else for n=1,#h-3,2 do w:line(h[n],h[n+1],h[n+2],h[n+3])end end
elseif#h==2 then e.g:line(h[1],h[2],h[1],h[2])end
end
end
function X.tidy(eP)eP=eP or 18
local dd=13
local bS,k={},0
for H,h in ipairs(X.out)do
local aM=0
for b=1,#h-3,2 do
local g,j=h[b+2]-h[b],h[b+3]-h[b+1]if g<0 then g=-g end;if j<0 then j=-j end
aM=aM+(g>j and g or j);if aM>=3 then break end
end
if aM>=3 then k=k+1;bS[k]=h end
end
local bZ,cA={},{}local function bu(c,d,s)local aH=(d//dd)*64+c//dd;local i=bZ[aH];if not i then i={};bZ[aH]=i end;i[#i+1]=s end
for b=1,k do local h=bS[b];bu(h[1],h[2],b);bu(h[#h-1],h[#h],-b)end
local function ef(ax,aK,aV,a2,m)if m<=2 then return true end
local eL=0
local be=be
local aP,ba=(aV-ax)/m,(a2-aK)/m
local dR,dS=ax+0.5,aK-a3+0.5
for q=1,m-1 do
local c=(dR+aP*q)//1|0
if be[((dS+ba*q)//1|0)*bT+c//bc]>>c%bc&1==0 then eL=eL+1;if eL>1 then return false end end
end
return true
end
local function hu(c,d)local Z,em=nil,eP+1
local at,S=c//dd,d//dd
for bR=0,2 do
for eE=S-bR,S+bR do for eD=at-bR,at+bR do
if bR==0 or eE==S-bR or eE==S+bR or eD==at-bR or eD==at+bR then
local i=bZ[eE*64+eD]if i then
for n=#i,1,-1 do
local s=i[n]local b=s<0 and-s or s
if cA[b]then i[n]=i[#i];i[#i]=nil
else
local h=bS[b]local al,W=h[1],h[2]if s<0 then al,W=h[#h-1],h[#h]end
local m=G(math.abs(al-c),math.abs(W-d))if m<em and ef(c,d,al,W,m)then Z,em=s,m end
end
end
end
end
end end
if Z and em<=bR*dd then break end
end
return Z
end
local ck={}local J
local e2=0
local function dI(c,d)if#J>=112 then local g,j=J[#J-1],J[#J];J={g,j};ck[#ck+1]=J end
if J[#J-1]~=c or J[#J]~=d then J[#J+1]=c;J[#J+1]=d end
end
for A=1,k do
if not cA[A]then
J={};ck[#ck+1]=J
local s=A
while s do
local b=s<0 and-s or s
local h=bS[b]cA[b]=true
if s>0 then
if#J+#h<=112 then
local k,av=#J,1
if k>0 and J[k-1]==h[1]and J[k]==h[2]then av=3 end
table.move(h,av,#h,k+1,J)else for n=1,#h,2 do dI(h[n],h[n+1])end end
else for n=#h-1,1,-2 do dI(h[n],h[n+1])end end
e2=e2+1;if e2%25==0 then e.pause(8)end
s=hu(J[#J-1],J[#J])end
end
end
for b,h in ipairs(ck)do ck[b]={table.unpack(h)}end
X.out=ck
a8,be={},{}return ck
end
V.reg('iso',{reset=function()end})
end
do
local e=V.V
local x,cP,T,G,z,_=V.math.fl,V.math.abs,V.math.min,V.math.max,V.math.round,V.math.clamp
local af,bI,aa=e.L,e.Ltbl,e.roll
local B=e.World
local gC={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local gB={'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum','Factories','Airport','Power station','Water works','Sewage plant','Waste service','Shop','Office','Shopping mall','Maternity clinic','Nursing home'}
local gv={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local gu={'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'}
local gx={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local gw={'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'}
local gL={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local gK={'Groceries','Bakery','Clothing','Hardware','Books','Electronics','Pharmacy','Outdoor gear','Auto parts','Second-hand'}
local gF={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local gA={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local fa={19,20,21,13}local fc={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local fd={__index=function(a,b)local f=fc[b];if f then return rawget(a,f)end end,__newindex=function(a,b,s)rawset(a,fc[b]or b,s)end,}local e8={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local gm={__index=function(a,b)local f=e8[b];if f then return rawget(a,f)end end,
__newindex=function(a,b,s)rawset(a,e8[b]or b,s)end,}local e9={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local ej={}for cX,b3 in ipairs(e9)do ej[b3]=cX end
local gr={__index=function(a,b)local f=ej[b];if f then return rawget(a,f)end end,__newindex=function(a,b,s)rawset(a,ej[b]or b,s)end,}local y={}function y.counts()local m={}
for f=1,#e9 do m[f]=0 end
return setmetatable(m,gr)end
function y.addCounts(di,bS)for f=1,32 do di[f]=di[f]+bS[f]end
end
function y.pickLocal(a,A,k)local r=a.cells[1]return aa(r,7000+A*37+(A*r)%853,k)end
e.pickLocal=y.pickLocal
function y.mayor(a,hB)
if not hB and a and a.id and e.Owner and e.Owner.vacant(a.id)>0 then return af(false,'being chosen')end
if a and a.id and e.Politics and e.Politics.mayorCid==a.id and e.person then
return e.person.name
end
local v=(a.originId or a.id or 1)+(e.Power and a.id and e.Power.epoch(a.id)*37 or 0)
local g=(e.seed+v*5)%16+1
local j=(x((e.seed%256+v*5)/16)+v*3)%16+1
return bI(gv,gu,g)..' '..bI(gx,gw,j)end
e.mayor=y.mayor
function y.placeName(b)if b==5 and e.year<1900 then return af(false,'Coach station')end
if b==21 and e.year<1955 then return af(false,'Market hall')end
return bI(gC,gB,b)or''end
function y.nuclear(a)local I=B.Countries()return e.year>=1960 and not a.ghost and I[a.country].developed and a.class>=3 and y.pickLocal(a,773,4)==1
end
function y.utility(a,b)local I=B.Countries()if b==15 then
if(a.startFall or e.year+1)-1<1885 then return af(false,'Steam boiler house')end
if y.nuclear(a)then return af(false,'Nuclear power station')end
for H,f in ipairs(a.cells)do
for m=1,6 do local n=B.near(f,m);if n and B.stream(f,n)then return af(false,'Hydropower station')end end
end
return(e.year<1950 or I[a.country].fuel)and af(false,'Coal power plant')or af(false,'Gas power plant')end
if b==16 then return af(false,'Water pumping')end
if b==17 then return af(false,'Sewage treatment')end
if b==18 then return(e.year>=1900 and I[a.country].high>135 and a.class>2)and af(false,'Waste incinerator')or af(false,'Landfill')end
return y.placeName(b)end
e.utility=y.utility
function y.amount(a,b)local I=B.Countries()local fw=(a.startFall or e.year+1)-1
if(b==14 and fw<1910)or(b>=6 and b<=8 and fw<1830)then return 0 end
local bd=a.ghost and a.peak or a.basePop or a.pop
local o=I[a.country].high or I[a.country].inc or 90
if b==22 or b==23 then
if a.class==1 then return(b==23 and bd>=3000 and o>95 and aa(a.cells[1],412,5)==1)and 1 or 0 end
if bd<(b==22 and 12000 or 8000)and aa(a.cells[1],410+b,4)>1 then return 0 end
return _(1+x(bd*o/(b==22 and 9500000 or 6800000)),1,96)end
if b>=15 and b<=18 then return 1 end
if b==13 then return a.ghost and(a.was or 0)or a.now end
if b==14 then return a.air and 1 or 0 end
if b==6 then return a.station and 1 or 0 end
if b==7 then return(I[a.country].developed and a.station and(a.class>=4 or I[a.country].cap==a.id))and 1 or 0 end
if b==8 then return(a.station and a.now>1)and 1 or 0 end
if b==9 then return a.class==1 and(aa(a.cells[1],225,4)==1 and 1 or 0)or T(4,a.class-1)end
if a.class==1 then
if b==2 or b==12 then return 0 end
return(aa(a.cells[1],220+b,1000)<=o*({2,0,0.3,0.6,1,0,0,0,0,3,0.5,0})[b]and bd>700)and 1 or 0
end
if b==5 then return G(1,x(a.class*o/215))end
if b==2 and(a.class<3 or(a.class==3 and o<85))then return 0 end
local ht=({5,1,2,2,1,1,1,1,1,3,2,1})[b]or 1
return T(96,x((a.class-1)^2*o*ht/155+aa(a.cells[1],233+b,100)/100))end
function y.yearBuilt(a,b,v)local hb=b==14 and 1910 or b==5 and 1900 or(b>=6 and b<=8)and 1830 or(b==21 and 1955)or 0
local bE
if a.ghost then bE=G(a.founded or 1750,(a.startFall or 1950)-1-y.pickLocal(a,b*1000+v,62))elseif b==13 then bE=G(a.founded or 1800,e.tech(a.items[v]or 1),(e.base-66)+aa(a.cells[1],13501+v*9,64))elseif b>=19 then bE=(e.base-67)+y.pickLocal(a,b*500+v,66)
else bE=(e.base-88)+y.pickLocal(a,b*1000+v,86)end
return G(hb,T(e.year,bE))end
e.yearBuilt=y.yearBuilt
function y.private(b)return b==13 or(b>=19 and b<=21)end
function y.shopProfile(a,v)if a.class==1 and v==1 then return 1,af(false,'Village general store')end
local cX=v==1 and 1 or v==2 and 7 or y.pickLocal(a,v+2500,10)if cX==6 and e.year<V.cfg.techYears.mobile then
return 4,af(false,'Haberdashery')end
if cX==9 and e.year<1920 then
return 4,(e.modernTown(a.id)and af(false,'Garage & car hire')or e.year>=1945 and af(false,'Car & cart repairs')or af(false,'Saddlery & smithy'))
end
return cX,bI(gL,gK,cX)..' №'..v
end
function y.staff(w,v)if not w or v>w.open or not w.filled then return 0,0 end
local function f6(s)return x(s/w.open)+(v<=s%w.open and 1 or 0)end
return f6(w.filled),f6(w.slots)end
e.staff=y.staff
function y.company(a,b,v)
local I=B.Countries()local w=a.business and a.business[b]if not w then return 0,0,0,0,e.base,e.base,0,5 end
local c8=b*501+v
local a1=y.pickLocal(a,c8+660,5)+5
local ch=v>w.open and(a.empty or(e.base+1-y.pickLocal(a,c8+12,26)))or nil
local ib=y.yearBuilt(a,b,v)
local o=I[a.country].inc or 80
local bG=ch and e.decay(a1,ch)or _(z(a1+o/35+y.pickLocal(a,c8+92,4)-5),1,10)local cJ=ch and 0 or x(a.market*w.weight*(67+y.pickLocal(a,c8+10,44)+bG)/100)if V.mods.business and V.mods.business.getOwnedOverride then
local eO=V.mods.business.getOwnedOverride(a.id,b,v)if eO then
cJ=eO.annualSales
bG=eO.condition
end
end
local eY=x(1.0*cJ*I[a.country].rate/100)local h0=x(cJ*(4.0+y.pickLocal(a,c8+73,6))/100)local gk=ch and 0 or G(1,T(x(a.pop*0.05),x(cJ/(30000+y.pickLocal(a,c8+5,30000)))))
if w.filled then gk=y.staff(w,v)end
return cJ,eY,h0,bG,ch,ib,gk,a1
end
e.company=y.company
function y.commerce(a)local I=B.Countries()local i=I[a.country];local k=a.class
local bd=a.ghost and a.peak or a.pop
a.business={};a.tax=0.0;a.turnover=0.0;a.firms=0;a.privateCost=0
local e4=0
for H,b in ipairs(fa)do
local ay,o
if b==19 then ay=T(96,1+x(bd/1800)+y.pickLocal(a,91,k)-1);o=1
elseif b==20 then ay=k>=2 and T(54,1+x(bd/8500))or 0;o=3
elseif b==21 then ay=(k>=3 and e.year>=1910)and T(15,1+x(bd/110000))or 0;o=18
else ay=a.ghost and(a.was or 0)or G(a.now,a.before or 0);o=14 end
if ay>0 then
local gT=a.ghost and 0 or b==13 and a.now or G(b==19 and 1 or 0,ay-x(ay*G(0,100-i.inc)/260))a.business[b]=setmetatable({ay,gT,o,0.0,0.0,0,0},gm)e4=e4+o*ay
end
end
a.market=a.pop*(2630.0+i.inc*70+a.now*90+y.pickLocal(a,57,850))/G(1,e4)for H,b in ipairs(fa)do
local w=a.business[b]if w then
for v=1,w.open do
if v%16==0 then e.pause(4)end
local cJ,eY,g2=y.company(a,b,v)w.tax=w.tax+eY;w.sales=w.sales+cJ;a.privateCost=a.privateCost+g2
end
a.firms=a.firms+w.open;a.tax=a.tax+w.tax;a.turnover=a.turnover+w.sales
end
end
if V.mods.business and V.mods.business.getNewFirmsCityDelta then
local hd,he=V.mods.business.getNewFirmsCityDelta(a.id,i.rate)a.turnover=a.turnover+hd
a.tax=a.tax+he
end
end
e.commerce=y.commerce
function y.condition(a,b,v)if y.private(b)then
local H,H,H,r,ch,H,H,a1=y.company(a,b,v)return ch and(r==0 and 6 or 5)or r>=9 and 2 or r>=5 and 3 or 4,r,ch,a1
end
local w=a.services and a.services[b]
if not w or v>w.open then
local ed=a.empty or(e.base-10)local aJ=e.decay(6,ed)return aJ==0 and 6 or 5,aJ,ed,6
end
local bG=w.health
if w.count>1 then
local dJ=T(1,(e.year+1-y.yearBuilt(a,b,v))/20)bG=_(96+(bG-96)*dJ+y.pickLocal(a,b*1000+v,17)-9,4,100)
end
local bN=_(z(bG/10),1,10)return(bN==10 and y.yearBuilt(a,b,v)>=e.year-7)and 1 or bN>=8 and 2 or bN>=5 and 3 or 4,bN
end
e.condition=y.condition
function y.resolve(a)local I=B.Countries()local i=I[a.country];local dt=a.pop;local bd=a.ghost and a.peak or dt
a.style=y.pickLocal(a,11,5)a.birth=(a.empty or e.base)-32-y.pickLocal(a,12,36)a.support=_(48+x((i.inc-85)/2)+y.pickLocal(a,14,55)-26-(a.origin and 20 or 0),1,99)a.tenure=(a.empty or e.base)-T(y.pickLocal(a,17,15),(a.empty or e.base)-a.birth-27)
local b8,eJ,dL={},{},{}a.services=b8
local bE=0
for b=1,23 do
local ay=y.private(b)and 0 or y.amount(a,b)if ay>0 then
local fN=gF[b]*(60+y.pickLocal(a,350+b,80))bE=bE+fN*ay
local hf=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[a.style]
local gZ=(hf==b and 49 or 0)+y.pickLocal(a,520+b,37)-19
eJ[b],dL[b]=fN,gZ
b8[b]=setmetatable({ay,ay,77+y.pickLocal(a,83+b,22),0,0,0,0,0,0,0,0},fd)end
end
local dY=0.0
for b=1,23 do
local w=b8[b]if w then
w.unit=G(80,x(bd*(335+2.15*i.high)*eJ[b]/G(1,bE)+eJ[b]*0.08))
dY=dY+1.0*w.unit*w.count
end
end
a.need=a.ghost and 0 or dY
a.spend,a.repairs,a.closed,a.waterUse,a.powerUse,a.trash=0.0,0.0,0,0,0,0
if a.ghost then
for H,w in pairs(b8)do w.open=0;w.health=0;a.closed=a.closed+w.count end
a.cover,a.med,a.risk,a.doctors=0,0,0,0
return
end
a.cover=T(100,x(a.income*100.0/G(1,dY)))for b=1,23 do
local w=b8[b]if w then
if a.cover<80 and dL[b]<5 and b~=13 and b~=6 and b~=14 then
local g4=_((80-a.cover-dL[b])/100,0,0.7)w.open=w.count-x(w.count*g4)end
a.closed=a.closed+w.count-w.open
local fj=1.0*w.open*w.unit
local ez=_(a.cover/100.0*(1+dL[b]/200.0),0.15,1.0)local c2=x(fj*ez)local h5=5.7+y.pickLocal(a,400+b,26)/10
w.health=_(w.health+6*(1.25*ez-h5*(1-ez)),4,100)w.cost=c2;w.repair=G(0,c2-x(fj*0.68))
w.kw=x(w.unit/35)+2;w.m3=x(w.unit/145)+1;w.kg=x(w.unit/24)+5
a.spend=a.spend+c2;a.repairs=a.repairs+w.repair
a.powerUse=a.powerUse+w.kw*w.open;a.waterUse=a.waterUse+w.m3*w.open;a.trash=a.trash+w.kg*w.open
end
end
local function c7(b)local w=b8[b];if not w or w.count==0 then return 0 end
return z(w.health*w.open/w.count)end
a.power=c7(15)a.water=z(c7(16)*(0.38+0.0062*a.power))a.sewer=z(c7(17)*(0.45+0.0055*a.power))a.waste=c7(18)local hY=b8[2]and c7(2)or(a.class==1 and 24 or 40)a.med=z(c7(3)*(0.4+0.006*hY)*(0.6+0.004*a.power))
a.doctors=x(a.med*(b8[3]and b8[3].count or 0)*0.54)a.risk=_(z(100-(a.water*0.26+a.sewer*0.21+a.waste*0.2+a.med*0.26+a.power*0.07)),1,99)a.cases=x(dt*a.risk/1900)end
e.resolve=y.resolve
function y.setOpen(a,b,k)if a.open0~=a.services then a.open0,a.openN=a.services,{}end
if a.openN[b]==nil then a.openN[b]=a.services[b].open end
a.services[b].open=k
end
function y.newService(a,b)if not a.services[b]then
a.services[b]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},fd)a.services[b].built=1
end
return a.services[b]end
function e.modernTown(g0)
local a=B.Cities()[g0 or 0]if not a or a.ghost then return false end
local fD=(B.Countries()[a.country]or{}).inc or 80
local av=a.class>=3 and 1925 or a.class==2 and 1938 or 1968
return e.year>=av+(fD<50 and 22 or fD<75 and 8 or 0)end
function y.census(a)if a.openN and a.open0==a.services then for b,k in pairs(a.openN)do a.services[b].open=k end;a.openN={}end
local I=B.Countries()local m=y.counts();a.d=m
if a.ghost then return end
local i=I[a.country];local h=a.pop
local function cF(g,j)return y.pickLocal(a,3020+g,j)end
local d9=(a.gradeCount or 0)>0 and(a.gradeSum/a.gradeCount)or 6
local d7=_(0.52*i.inc+0.27*a.cover+1.6*d9+1.2*a.now+cF(2,15)-20,5,100)
m.pop=h;m.towns=1
m.kids=a.children or z(h*(140+cF(3,82)+d7*0.41)/1000)m.old=a.seniors or z(h*(105+cF(4,85)+(a.class==1 and 45 or 0)+0.23*(100-d7))/1000)m.adults=G(1,h-m.kids-m.old)m.outside=z(m.adults*(0.10+cF(5,8)/100))local dU=G(1,m.adults-m.outside)
local dP=0
for b=1,23 do
local w=a.services[b]or a.business[b]if w then
if y.private(b)then
w.slots=w.open==0 and 0 or G(w.open,z(w.sales/(b==13 and 21500 or b==19 and 55000 or 31000)))else
w.slots=w.open==0 and 0 or G(w.open,z(w.open*gA[b]*(0.42+0.58*w.health/100)*T(1,(a.basePop or h)/3500)))
end
dP=dP+w.slots
end
end
local hR=z(dU*(0.62+0.003*d7))local hn=G(0,hR-dP)m.jobs=dP+hn
if V.mods.business and V.mods.business.getNewFirmsJobs then
m.jobs=m.jobs+V.mods.business.getNewFirmsJobs(a.id)end
m.work=T(m.jobs,dU)
m.seek=G(0,dU-m.work)local eV,ey=0,0
for b=1,23 do
local w=a.services[b]or a.business[b]if w then
eV=eV+w.slots
local gh=z(1.0*eV*m.work/G(1,m.jobs))w.filled=gh-ey;ey=gh
if y.private(b)then m.private=m.private+w.filled else m.public=m.public+w.filled end
end
end
m.own=G(0,m.work-ey)local dD=m.seek/G(1,dU)local c_=_(d7-35*dD,0,100)m.poor=z(h*_(0.52-0.0045*c_+dD*0.42,0.04,0.82))m.rich=T(h-m.poor,z(h*(0.015+0.00155*c_)))m.middle=G(0,h-m.rich-m.poor)
m.pay=1.0*m.work*z(205+c_*19+cF(10,160))m.road=_(z(d9),1,10)m.clean=_(z(1+9*(0.28*a.water+0.33*a.sewer+0.39*a.waste)/100-T(3,(a.now or 0)*0.9)-(c_<40 and 1.5 or 0)-cF(21,4)*0.8),1,10)local d6=a.services[4]local hy=(d6 and d6.open>0)and((d6.health/100)*T(1,d6.filled*400/G(1,h)))or 0
m.safe=_(z(3.4+3*hy+c_*0.032-4.8*dD+cF(11,17)*0.1-0.9),1,10)m.crimes=x(h*(11-m.safe)*0.003)m.doctors=a.doctors
m.care=_(z(1+5.1*a.med/100+1.4*T(1,m.doctors*900/G(1,h))+0.08*d9),1,10)V.emit('city_mod',a,m)m.safeSum,m.careSum,m.cleanSum,m.roadsSum=m.safe*h,m.care*h,m.clean*h,d9*h
m.births=x(m.adults*(8+c_*0.1+m.care*0.4)/1000)m.deaths=T(h-1,x(h*(4+(10-m.care)*0.8+(10-m.clean)*0.4)/1000))end
e.census=y.census
function y.meanWeeklyWage(a)if not a or a.ghost or not a.d or a.d.work<=0 then return nil end
return _(z((a.d.pay/a.d.work)/34),22,68)
end
function y.econState(a)if not a or a.ghost or not a.d then
return{id='ghost',tag=af(false,'Abandoned'),mult=0,ratio=0,desc=af(false,'Settlement stands abandoned.')}end
local hT=G(1,(a.d.work or 0)+(a.d.seek or 0))
local dD=(a.d.seek or 0)/hT
local hO=22+(a.cover or 72)*0.22+(1.0-dD)*16+T(10,(a.now or 0)*3)+((a.class or 1)>=3 and 4 or 0)local g5=(((e.seed or 1)+(a.id or 1)*37+x((e.year or 1932)/2)*13)%41)-20
local bG=z(hO+g5+(a.econMod or 0))if bG>=66 then
return{id='boom',tag=af(false,'Booming'),mult=1.18,ratio=1.0,desc=af(false,'Economic boom: plants and offices are actively hiring (+18% pay).')}elseif bG>=51 then
return{id='stable',tag=af(false,'Stable'),mult=1.00,ratio=0.80,
desc=af(false,'Steady local economy with normal wages and openings.')}elseif bG>=39 then
return{id='stagnant',tag=af(false,'Stagnant'),mult=0.88,ratio=0.45,desc=af(false,'Local stagnation: few open positions and modest pay (-12%).')}
else
return{id='decline',tag=af(false,'In decline'),mult=0.75,ratio=0.22,desc=af(false,'Economic decline: scarce jobs (-25% pay); locals look to neighboring towns.')}
end
end
function y.monthlyRoomRent(a)local o=y.meanWeeklyWage(a)if not o then return nil end
local hs=o*52/12
return G(18,z(hs*V.cfg.rentShareOfWage))end
function y.economy()local K,I,aI=B.Cities(),B.Countries(),B.Roads()
for H,a in ipairs(K)do
if not a.basePop then a.basePop=a.pop end
a.pop=a.live or a.basePop
end
e.stage(7)for k,i in ipairs(I)do
i.central=(e.seed+k)%2==0;i.rate=7+aa(k,917,4);i.share=14+aa(k,918,12)i.tax,i.turnover,i.income,i.need,i.spend,i.repairs,i.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local dE=0.0
for H,D in ipairs(i.ids)do
e.pause(2)local a=K[D]a.ruin=a.empty and(e.year>=a.empty+20)or false
y.commerce(a)i.tax=i.tax+a.tax;i.turnover=i.turnover+a.turnover
a.claim=a.ghost and 0 or(a.pop*(135.0-T(40,a.class*6))+12000)dE=dE+a.claim
end
local fV=x(i.tax*(100.0-i.share)/100)local dO,c2=0.0,0.0
for H,D in ipairs(i.ids)do
local a=K[D]a.sent=i.central and a.tax or x(1.0*a.tax*i.share/100)if i.central and dE>0 then
dO=dO+a.claim
local gc=dO==dE and fV or x(fV*(dO/dE))
a.grant=gc-c2;c2=gc
else a.grant=0 end
a.income=a.tax-a.sent+a.grant
i.income=i.income+a.income
end
i.reserve=i.tax-i.income
i.roadNeed,i.roadPaid=0,0
end
for D,g in ipairs(aI)do
local i=B.country(g[1]);local q=e.quality(D)local c,d=B.xy(g[1]);local v,s=B.xy(g[2])
g.annual=q>=5 and 0 or(1+cP(c-v)+cP(d-s))*({3000,12000,26000,41000})[g[3]or 2]i.roadNeed=(i.roadNeed or 0)+g.annual
end
for H,g in ipairs(aI)do
local i=B.country(g[1])g.paid=x(g.annual*T(1,x((i.reserve or 0)*0.6)/G(1,i.roadNeed or 1)))i.roadPaid=(i.roadPaid or 0)+g.paid
end
for H,a in ipairs(K)do
e.pause(3);y.resolve(a)local i=I[a.country]i.need=i.need+a.need;i.spend=i.spend+a.spend;i.repairs=i.repairs+a.repairs;i.closed=i.closed+a.closed
a.gradeCount,a.gradeSum=0,0
end
e.stage(8)for D,g in ipairs(aI)do
local v,s=B.city(g[1]),B.city(g[2])local bN=e.roadGrade(D)if v then v.gradeCount=v.gradeCount+1;v.gradeSum=v.gradeSum+bN end
if s and s~=v then s.gradeCount=s.gradeCount+1;s.gradeSum=s.gradeSum+bN end
end
e.world=y.counts()for H,i in ipairs(I)do i.d=y.counts()end
for H,a in ipairs(K)do
e.pause(2)y.census(a)y.addCounts(I[a.country].d,a.d)end
for H,i in ipairs(I)do i.pop=i.d.pop;y.addCounts(e.world,i.d)end
end
function y.refresh()if e.quiet then return end
local K,I=B.Cities(),B.Countries()
e.world=y.counts()for H,i in ipairs(I)do i.d=y.counts()end
for H,a in ipairs(K)do
e.pause(1)y.census(a)y.addCounts(I[a.country].d,a.d)end
for H,i in ipairs(I)do i.pop=i.d.pop;y.addCounts(e.world,i.d)end
end
function y.yearEnd()
local K=B.Cities()for H,a in ipairs(K)do
if not a.ghost and a.d then
a.live=G(10,a.d.pop+a.d.births-a.d.deaths)a.pop=a.live
for F,bL in ipairs(a.cells)do B.setP(bL,x(a.pop/#a.cells)+(F<=a.pop%#a.cells and 1 or 0))end
if e.year>=B.airYear()and a.futureAir then a.air=true;a.futureAir=nil end
end
end
B.upgradeRoadsYearly()y.economy()end
e.Civic=y
V.reg('civic',{economy=y.economy,year_end=y.yearEnd})
end
