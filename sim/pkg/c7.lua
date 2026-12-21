return{function()
do
local a=Sim
local d,af,J,w,E,T,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local V,L,N,a5=a.clamp,math.min,math.max,a.hash
local a1={}a.Towns=a1
E.CAUSE.ruin={'1nC','1nC'}local cP=a.data(1226,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function Z(c)local q=a.st
q.tl=q.tl or{}local l=q.tl[c.id]if not l then l={};q.tl[c.id]=l end
return l
end
local function hy(bB,c,...)if a.Press and a.Press.note then a.Press.note('town',bB,c.id,...)else a.news(bB,c.id,...)end
end
local function iQ(c)return a.Civic and a.Civic.scales and a.Civic.scales(c)end
local function gN(c,I)local l=Z(c)if l[I]==nil then
local b=a5(a.st.seed,c.id,I=='m'and 1 or I=='w'and 2 or 3,8801)l[I]=I=='m'and 12+b%50 or I=='w'and 25+b%40 or 30+b%30
end
return l[I]end
local mg={mine='m',sawmill='w',fishery='f'}function a1.dry(c,z)local I=mg[z];return I and gN(c,I)<=0 end
function a1.left(c,z)local I=mg[z]if not I then return end
local k,cq=gN(c,I),N(1,w.count(c,z))local m=k//cq
return a.T(cP:get('left')[m<=0 and 1 or m<=3 and 2 or m<=7 and 3 or m<=14 and 4 or 5])end
local Cd=w.build
function w.build(c,M,...)
local f=af.list[M]if f and mg[f.id]and a.st and a.st.tl and a1.dry(c,f.id)then return end
local h9=select(2,...)if h9~=2 and not a1.allow and a1.gone(c)then return end
return Cd(c,M,...)end
local function b1(c)local b=a.st.hero;return a.Echo and b and not b.dead and b.town==c.id end
local function CK(c,l)local cC=cP:get('res')for C,I in ipairs{'m','w','f'}do
local v=cC[I]local z=v[1]local cq=w.count(c,z)local k=gN(c,I)if cq==0 then
if I=='w'and k<60 and a.year()%2==0 then l[I]=k+1 elseif I=='f'and k<60 then l[I]=k+1 end
elseif k>0 then
k=N(0,k-cq+(I=='f'and 1 or 0))l[I]=k
if k<=0 then
hy(v[3],c,w.pair(c))for j=1,#c.plots do
local h1,g=w.at(c,j)if h1 and h1.id==z and w.stageOf(g)~=2 then w.close(c,j,'dry')end
end
elseif k//cq<=2 and l.warn~=I then
l.warn=I
hy(v[4],c,w.pair(c))
if b1(c)then a.Echo.push('tl_warn',{})end
end
end
end
end
local function FU(c,l)local m=a.year()if l.sick or m-(l.sy or-99)<4 or w.pop(c)<30 then return end
local cm=iQ(c)local sm,pA=cm and cm.care or 4,cm and cm.clean or 5
local aI=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aI=300 end
local aX=aI*V(22-sm-pA,2,20)//12*(a.Rules and a.Rules.pct(c,'sick')or 100)//100
if a5(a.st.seed,c.id,m,8802)%1000>=aX then return end
local R,bE=cP:get('sick'),{}for f,u in ipairs(R)do if m>=u[4]and m<=u[5]then bE[#bE+1]=f end end
if#bE==0 then return end
a1.outbreak(c,(m>=1918 and m<=1920)and 4 or bE[a5(a.st.seed,c.id,m,8803)%#bE+1])end
function a1.outbreak(c,f,a0)local l,m=Z(c),a.year()local cm=iQ(c)local sm=cm and cm.care or 4
local R=cP:get('sick')local u=R[f]
l.sick,l.sk,l.sy=4+a5(a.st.seed,c.id,m,8804)%7,f,m
local iz=w.pop(c)*u[3]*(14-sm)//10000
if iz>0 then w.leave(c,iz);a.st.outside=N(0,a.st.outside-iz)end
if a0 then hy({'1o8','1o8'},c,w.pair(c),u[1],w.pair(a0))
else hy(u[2],c,w.pair(c))end
if b1(c)then a.Echo.push('tl_sick',{})end
end
function a1.sick(c)local l=a.st.tl and a.st.tl[c.id];return l and l.sick and l.sk or nil end
local function FT(c,l,b)if not l.sick then return end
l.sick=l.sick-1
if l.sick<=0 then l.sick=nil;return end
if b and b.town==c.id and not b.ill and not b.dead and not b.jail and a.rnd(100)<=V(16-b.health//10,3,14)then
b.ill={sev=2,days=0,len=10}a.news({'1o9','1o9'},c.id,cP:get('sick')[l.sk][1])
if a.Body then a.Body.stop=a.T(cP:get('sick')[l.sk][1])end
end
end
function a1.tax(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id and X.tax then return X.tax end
return c.tax or 10
end
function w.pull(c)return V(100-(a1.tax(c)-10)*8,40,140)end
function a1.lean(c)
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)return u==4 and 2 or u==3 and 1 or 0
end
local function Gf(c)local X=a.st.civ and a.st.civ.of
if X and X.c==c.id then return end
local iS,fv=c.tax or 10,a1.lean(c)local v=fv==2 and 1 or fv==0 and(iS>10 and-1 or iS<10 and 1)or 0
if a5(a.st.seed,c.id,a.year(),8805)%4==0 then v=v+a5(a.st.seed,c.id,a.year(),8806)%3-1 end
c.tax=V(iS+v,6,16)if c.tax>iS and b1(c)then a.Echo.push('tl_tax',{})end
end
local function Cx(c,b)if not b or b.dead or b.jail or b.army or b.town~=c.id or b.cash<500 then return end
local cm=iQ(c)local ii=cm and cm.safe or 5
local aX=ii>=8 and 2 or(9-ii)*(9-ii)*2
if b.traits and b.traits.wary then aX=aX//2 end
aX=aX*(a.Rules and a.Rules.pct(c,'crime')or 100)//100
if a.rnd(1000)>aX then return end
local R=cP:get('theft')
local f=b.home and b.home.town==c.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local K=L(b.cash,N(500,b.cash*(5+a.rnd(15))//100))a.pay('hero',{c.id,'folk'},K,'theft')a.news(R[f],c.id,a.money(K))if a.Body then a.Body.stop=a.F(a.T(R[f]),a.money(K));if a.Body.lived then a.Body.lived('robbed')end end
end
local function of(c,l)return N(0,a5(a.st.seed,c.id,8810)%4-(l.died or 0))end
local function jl(o)return o.prod+o.trade==0 end
local function Di(c,l)local o=w.scan(c)if not l.gone and jl(o)and o.res<=3 and#c.plots>0 and(o.shut+o.ruins)>0 then
l.gone,l.razed=a.year(),nil
local i,e=a5(a.st.seed,c.id,8811)%6+1,a5(a.st.seed,c.id,8812)%6+1
l.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(a5(a.st.seed,c.id,8813)%2==0 and'5'or nil)hy(cP:get('gone'),c,w.pair(c))if b1(c)then a.Echo.push('tl_empty',{})end
elseif l.gone and not(jl(o)and o.res<=3)then
l.gone,l.who,l.razed=nil,nil,nil
hy(cP:get('back'),c,w.pair(c))end
end
function a1.gone(c)local l=a.st and a.st.tl and a.st.tl[c.id];return l and l.gone end
local DR=w.leave
function w.leave(c,k)local l=a.st and a.st.tl and a.st.tl[c.id]
local o=w.scan(c)if l and not a1.forced and jl(o)then
local aF=o.res-of(c,l)if aF<=0 then return end
if k>aF then k=aF end
end
return DR(c,k)end
local function Dj(c,l)local m,o=a.year(),w.scan(c)if o.res>0 and a5(a.st.seed,c.id,m,8814)%7==0 then
l.died=(l.died or 0)+1
a1.forced=true;w.leave(c,1);a1.forced=nil
a.st.outside=N(0,a.st.outside-1)end
local dp=m-l.gone
local fc=a5(a.st.seed,c.id,m,8815)%100
local M
if J.around(c,'f')>0 and gN(c,'w')>=20 then M='sawmill'elseif J.around(c,'w')>0 and gN(c,'f')>=20 then M='fishery'
elseif J.around(c,'p')>0 then M='farm'else M='workshop'end
local aX=2+(M~='farm'and M~='workshop'and 4 or 0)+(w.rail(c)and 3 or 0)if dp>=5 and fc<aX then
a1.allow=true
local j=w.build(c,af.by[M],true)for C=1,2 do w.build(c,af.by.hut,true)end
a1.allow=nil
if j then
w.settle(c,8+a5(a.st.seed,c.id,m,8816)%6)l.gone,l.who,l.razed=nil,nil,nil
hy(cP:get('revive'),c,w.pair(c),a.lower(a.T(af.list[af.by[M]].name)))end
return
end
if dp>=20 and m>=1920 and not l.razed and fc>=95 then
local b=a.st.hero
for j=1,#c.plots do
local g=c.plots[j]if g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2 then c.plots[j]=0 end
end
w.touch(c)l.razed=m
hy(cP:get('raze'),c,w.pair(c))end
end
local hQ,sl={},nil
local function wQ()hQ,sl={},nil end
a.on('begin',wQ);a.on('load',wQ)
function a1.capital(c)if sl~=a.st then hQ,sl={},a.st end
local a9=c.nat or 1
local o=hQ[a9]if o==nil then
o=false
for C,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==a9 then o=h end end
hQ[a9]=o
end
return o or nil
end
function a1.people(c)local l=Z(c)
if not l.np or l.npy~=a.year()then
local k,a9=0,c.nat or 1
for C,h in ipairs(a.st.towns)do if(h.nat or 1)==a9 then k=k+w.pop(h)end end
l.np,l.npy=k,a.year()end
return l.np
end
function a1.market(c)local l=Z(c)local A=a.st.day//28
if l.mm==A then return l.mr,l.mk and a.st.towns[l.mk],l.mkm,l.mrl end
local bF,ar,nK,pq=w.pop(c),nil,0,false
for C,bs in ipairs(J.roadsOf(c.id))do
local D=a.st.towns[bs[1]==c.id and bs[2]or bs[1]]local cp=w.pop(D)if cp>bF and(not ar or cp*100//(bs[3]+20)>w.pop(ar)*100//(nK+20))then ar,nK,pq=D,bs[3],bs[4]==1 end
end
local cZ
if not ar then
cZ=#J.roadsOf(c.id)==0 and 40 or(w.rail(c)or c.cap)and 100 or 94
elseif pq then cZ=96
else
cZ=V(92-nK//4+(a.year()>=1928 and 4 or 0),50,92)local gF=a.month()if gF==3 or gF==4 then cZ=cZ-15 end
end
l.mm,l.mr,l.mk,l.mkm,l.mrl=A,cZ,ar and ar.id or nil,nK,pq
return cZ,ar,nK,pq
end
local jK,o5={},nil
a.on('begin',function()jK,o5={},nil end);a.on('load',function()jK,o5={},nil end)local function uJ(z)local q=a.st
if o5~=q then jK,o5={},q end
local b=q and q.hero
local X=q and q.civ and q.civ.of
return b and(b.town==z or X and X.c==z)end
local tX=a.pay
function a.pay(a0,au,K,aL)tX(a0,au,K,aL)if not a.st then return end
for fm=1,2 do
local i=fm==1 and a0 or au
if type(i)=='table'and i[2]=='gov'and uJ(i[1])then
local l=jK[i[1]]if not l then l={};jK[i[1]]=l end
do
local lH=l.lg
if not lH then lH={};l.lg=lH end
local I=(fm==1 and'-'or'+')..aL
local o=(lH[I..'_c']or 0)+K
lH[I]=(lH[I]or 0)+o//100
lH[I..'_c']=o%100
end
end
end
end
local GL=w.week
function w.week(c,dE)if not dE then
if uJ(c.id)then local l=jK[c.id]or{};jK[c.id]=l;l.lw,l.lg=l.lg,{}else jK[c.id]=nil end
end
return GL(c,dE)end
local BM=a.data(1238,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
function a1.ledger(e,c)uJ(c.id)local l=jK[c.id]local b6=l and l.lw
if not b6 then e[#e+1]={'s',d(-7320)};return end
e[#e+1]={'h',d(-7321)}
local mN,F=0,0
for C,oF in ipairs{'+','-'}do
for I,x in pairs(b6)do
if I:sub(1,1)==oF and not I:find('_c',1,true)and x>0 then
local r=BM:get(I:sub(2))e[#e+1]={'r',(oF=='+'and'+ 'or'- ')..(r and a.T(r)or I:sub(2)),a.money(x*100)}if oF=='+'then mN=mN+x else F=F+x end
end
end
end
e[#e+1]={'r',d(-5108),(mN>=F and'+'or'-')..a.money((mN>=F and mN-F or F-mN)*100)}end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
for C,c in ipairs(q.towns)do
local l=Z(c)FT(c,l,b)
Di(c,l)end
local c=q.towns[b and b.town or 0]if c then Cx(c,b)end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
for C,c in ipairs(q.towns)do
local l=Z(c)CK(c,l)if l.gone then Dj(c,l)end
if(c.red or 0)>=26 then
local bE
for j=#c.plots,1,-1 do
local f,g=w.at(c,j)if not bE and f and f.cat=='prod'and w.stageOf(g)==0 and w.ownerOf(g)~=2 and not((f.tags or''):find('food',1,true)and#w.find(c,'food')<2)then bE=j end
end
if bE then
local C,eo=a1.market(c)hy({'1oQ','1oQ'},c,w.pair(c),w.at(c,bE).name,
eo and a.F(d(-7323),w.name(eo))or'')w.close(c,bE,'bust')end
end
c.red=0
FU(c,l)Gf(c)end
end)local function zh(c)local A=a.month()local mZ=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local l=a.st.tl and a.st.tl[c.id]if l and l.sick then mZ=mZ+20 end
return mZ
end
for C,z in ipairs{'buy_food','meal'}do
local i=T.by[z]if i then
local aI=i.cost
i.cost=function(c,j)local o=type(aI)=='function'and aI(c,j)or aI;return o*zh(c or E.town())//100 end
end
end
local function sF(c,j)local g=c.plots[j]return g and g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2
end
local function my(c,j,jt)if a1.gone(c)then return false end
local b=a.st.hero
local cm=iQ(c)local ii=cm and cm.safe or 5
if a.rnd(100)>V(ii*5+(jt and-10 or 0),4,45)then return false end
local em=L(b.cash,300+ii*120)local aQ=w.ownerOf(c.plots[j])
if em>0 then a.pay('hero',{c.id,aQ==1 and'gov'or'biz'},em,'fine')end
return a.F(a.T(cP:get('caught')[aQ==1 and 1 or 2]),a.money(em))end
local function aD(z,ah,el)el.id,el.cat,el.name=z,'ruin',ah
el.mins,el.cost,el.tire=el.mins or 0,0,el.tire or 0
el.from,el.to=el.from or 0,el.to or a.DAY+1
T.by[z]=el
return el
end
local function c0(c,j)return a.lower(a.T(w.at(c,j).name))end
aD('ruin_look',{'1oS','1oS'},{mins=120,tire=15,from=60,to=780,
test=function(b,c,C,j)if not sF(c,j)then return d(-7325)end
if b.did['ruin'..c.id..':'..j]==a.st.day then return d(-7326)end
end,run=function(b,c,C,j)
b.did['ruin'..c.id..':'..j]=a.st.day
local aj=my(c,j)if aj then return aj end
local l=Z(c)local bH=(l.ex or''):find(','..j..',',1,true)if not bH then l.ex=(l.ex or',')..j..',';if#l.ex>200 then l.ex=','..j..','end end
local gb,m9=a1.gone(c),w.condOf(c.plots[j])==0
local R,K=cP:get('find'),0
local r={}for f,u in ipairs(R)do
local k=gb and u[2]or u[3]if bH and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then k=0 end
if m9 and u[1]=='hurt'then k=k*2 end
r[f]=k;K=K+k
end
local fc,f=a.rnd(K),1
while fc>r[f]do fc=fc-r[f];f=f+1 end
local u,cv=R[f],''local bJ=u[1]if bJ=='coin'then
local k=(gb and 400 or 150)+a.rnd(gb and 1600 or 500)a.pay('world','hero',k,'find');cv=a.money(k)elseif bJ=='tins'then b.stock=L(21,b.stock+3)elseif bJ=='letters'then E.fx({mood=5});cv=(l.gone or a.year())-5-a.rnd(30)
elseif bJ=='photo'then E.fx({mood=2})elseif bJ=='hurt'then E.fx({health=f==8 and-8 or-14,mood=-3},'ruin')elseif bJ=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),w.at(c,j).name and a.T(w.at(c,j).name)or'',cv)end})aD('ruin_sleep',{'1oV','1oV'},{
test=function(b,c,C,j)if not sF(c,j)then return d(-7325)end end,run=function(b,c,C,j)local aj=my(c,j,true)if aj then E.night('street');return aj..' '..d(-7328)end
local ah=c0(c,j)E.night('ruin')b.energy=L(b.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(cP:get('night')[a.winter()and 2 or 1]),ah)end})aD('ruin_folk',{'1oX','1oX'},{mins=90,from=180,to=780,
test=function(b,c)local l=a.st.tl and a.st.tl[c.id]if not(l and l.gone and l.who)then return d(-7330)end
if(l.vis or-99)>a.st.day-7 then return d(-7331)end
end,run=function(b,c)local l=Z(c)l.vis=a.st.day
local c8={}for k in l.who:gmatch('%d+')do c8[#c8+1]=tonumber(k)end
local f=c8[a.st.day//7%#c8+1]E.fx({mood=6})if f==4 or f==2 then b.stock=L(21,b.stock+1)end
return a.T(cP:get('folk')[f][2])end})
local function ou(i,j,et)local aj=T.can(i,nil,j)return{'b',a.T(i.name),function()local ac=T.run(i,nil,j)if a.st.hero.dead then a.forget();s.home('dead')elseif ac and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,aj}end
local function cH(e,c)
local l=a.st.tl and a.st.tl[c.id]if l and l.gone then
e[#e+1]={'note',a.F(d(-7332),l.gone)..(l.razed and d(-7333)or'')}
if l.who then
local cY={}for k in l.who:gmatch('%d+')do cY[#cY+1]=a.T(cP:get('folk')[tonumber(k)][1])end
e[#e+1]={'s',d(-7334)..table.concat(cY,d(-7335))..'.'}e[#e+1]=ou(T.by.ruin_folk)end
e[#e+1]={'s',d(-7336)}
end
if l and l.sick then e[#e+1]={'note',a.F(d(-7337),a.lower(a.T(cP:get('sick')[l.sk][1])))}end
e[#e+1]={'r',d(-7338),a1.tax(c)..'%'}
local bN=a1.capital(c)if bN and a1.ntax then e[#e+1]={'r',d(-7339),a1.ntax(c)..'%'}end
if w.scan(c).prod>0 then
local cZ,eo,bS,ib=a1.market(c)e[#e+1]={'s',not eo and(cZ<50 and d(-7340)or d(-7341))
or a.F(ib and d(-7342)or cZ>=75 and d(-7343)
or d(-7344),w.name(eo),bS)}if a.month()==3 or a.month()==4 then if eo and not ib and not(a.State and a.State.has(c,'mud'))then e[#e+1]={'s',d(-7345)}end end
end
local g=w.pull(c)e[#e+1]={'s',g>=110 and d(-7346)or g<=80 and d(-7347)or d(-7348)}
if a1.lean(c)>=1 then e[#e+1]={'s',a1.lean(c)==2 and d(-7349)or d(-7350)}end
for C,z in ipairs{'mine','sawmill','fishery'}do
if w.count(c,z)>0 or a.st.tl and a.st.tl[c.id]and a.st.tl[c.id][mg[z]]and a1.dry(c,z)then
local v=cP:get('res')[mg[z]]e[#e+1]={'r',a.T(v[2]),a1.left(c,z)}end
end
local mZ=zh(c)if mZ~=100 then e[#e+1]={'s',mZ>100 and d(-7351)or d(-7352)}end
end
local ls=s.screens.city
s.screens.city=function()local e=ls()cH(e,E.town())a1.ledger(e,E.town())return e
end
s.spotMore[#s.spotMore+1]=function(e,c,j)local f=w.at(c,j)if sF(c,j)then
e[#e+1]={'s',a1.gone(c)and d(-7353)
or w.ownerOf(c.plots[j])==1 and d(-7354)or d(-7355)}
e[#e+1]=ou(T.by.ruin_look,j)e[#e+1]=ou(T.by.ruin_sleep,j)end
local bi=f and a1.left(c,f.id)if bi then e[#e+1]={'r',a.T(cP:get('res')[mg[f.id]][2]),bi}end
end
local mj=a.data(1252,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local function on()local k,bH={},{}for C,c in ipairs(a.st.towns)do local f=J.natOf(c);if not bH[f]then bH[f]=true;k[#k+1]=f end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
local function x1()local q=a.st
if not q or q.past then return end
local ce,bG,a9,F=q.seed,q.y0,on(),{}local m=bG-50
while m<bG-1 do
local l=a5(ce,m,7101)local M=({'w','s','c','h','f','w','s'})[l%7+1]local i,e=a9[l//7%#a9+1],a9[l//70%#a9+1]if i==e then e=a9[(l//70+1)%#a9+1]end
local FS,aL=cP:get('sick'),l//700%5+1
if M=='s'then
aL=nil
for f,u in ipairs(FS)do if u[4]<=m and m<=u[5]and(not aL or l%2==0)then aL=f end end
if not aL then M='h'end
end
if M=='f'then e=a5(ce,m,7102)%#q.towns+1 end
F[#F+1]=m..' '..M..' '..i..' '..e..' '..(aL or 1)..' '..(2+l//3500%4)
m=m+4+l//5%9
end
q.past=F
end
a.on('begin',x1)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1p8','1p8'},function(e)local q=a.st
x1()e[#e+1]={'note',a.T(mj:get('n'))}for j=#(q.past or{}),1,-1 do
local m,f,i,o,aL,dX=q.past[j]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
i,o,aL=tonumber(i),tonumber(o),tonumber(aL)local n
if f=='w'then n=a.F(a.T(mj:get('w')),J.natName(i),J.natName(o),a.T(mj:get('why')[aL]),dX)elseif f=='s'then n=a.F(a.T(mj:get('s')),a.T(cP:get('sick')[aL][1]),J.natName(i))elseif f=='f'then n=a.F(a.T(mj:get('f')),w.name(q.towns[o]or q.towns[1]))
else n=a.F(a.T(mj:get(f)),J.natName(i))end
e[#e+1]={'s',m..'. '..n}end
end}end
do
local a=Sim
local d,s,E,w,J,am=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ag,V,N,L,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local Q=a.Story and a.Story.RATE or 40
local as=s.screens
local function W()return a.st.hero end
local function dz(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1260,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function cI()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function n2()local q=a.st
local A=q and q.mil
local y=A and A.f
return y and y.war and q.hero and not q.hero.dead and y or nil
end
local function bw(z,k)a.Self.fame(z,k)end
local function cD(bB,...)if a.Press then a.Press.note('life',bB,0,...)else a.news(bB,0,...)end end
local function bR(cQ,K,aL)if cQ~='world'then K=L(K,N(0,a.st.towns[cQ[1]][cQ[2]]))end
if K>0 then a.pay(cQ,'hero',K,aL)end
return K
end
local function d0(cQ,K,aL)K=L(K,N(0,W().cash))if K>0 then a.pay('hero',cQ,K,aL)end
return K
end
local function e0(a9)a9=a9 or J.natOf(E.town())for z,c in ipairs(a.st.towns)do if c.cap and(c.nat or 1)==a9 then return{z,'gov'}end end
return{1,'gov'}end
local function hT(M)if a.Law then a.Law.crime(M,W().town,0);return true end end
local function mw(aG,nX)if a.st.min+aG>a.DAY then return d(-466)end
if nX and W().energy<nX+5 then return d(-7572)end
end
local function hI(aG,nX)a.st.min=a.st.min+aG
if nX then E.fx({energy=-nX})end
end
local function fh(z,i,bM)local hm=a.Games and a.Games[z]if hm then return hm(i,bM)end
bM(V(i.base+ai(41)-21,0,100))end
local function aX(aI)return aI>=66 and d(-7573)or aI>=52 and d(-7574)or aI>=40 and d(-4267)or d(-4956)
end
local function tT(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local function nG(e,z,k)local x=V((e.pop[z]or 0)+k,0,1000)e.pop[z]=x>0 and x or nil
end
local function ol(e,k)for C,A in ipairs(e.m)do A.h=V(A.h+k,0,100)end end
local function an(c)local b=W()local z=b.town
a.Self.apply(c,{as={cash='_',pop='_',band='_',muz='_'}})if c.cash then
if c.cash>0 then bR({z,'folk'},c.cash*Q,'scene')else d0({z,'biz'},-c.cash*Q,'scene')end
end
local e=a.st.band
if e then
if c.pop then for f in pairs(e.pop)do nG(e,f,c.pop*10)end;nG(e,z,c.pop*10)end
if c.band then ol(e,c.band);e.tie=V(e.tie+c.band//2,0,100)end
if c.muz then e.sk=L(100,e.sk+c.muz)end
end
end
local jL={}a.Maim=jL
local c3=a.BodyParts
local aH={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local function z2(f)local A=aH[f]or f=='eye'and{'eyes',2}if A then return c3.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[f]return v and v[1]or a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f}end
local function cj(f)local b=W()if f=='eye'then return c3.get(b,'eyes')==2 and 1 or nil end
local A=aH[f]if not A then local c=b.traits;return c and c[f]or nil end
if c3.get(b,A[1])~=A[2]then return nil end
return b.aid and b.aid[A[1]]and 2 or 1
end
jL.has=cj
function jL.any()return c3.marked(W())end
function jL.unfit(bI)local b=W()if bI<3 then local aj=c3.able(b,'see');if aj then return aj end end
if bI==1 then local aj=c3.able(b,'heavy');if aj then return aj end end
end
local aM
function jL.give(f,jF,aL)local b,A=W(),cI()local c=b.traits
if not c then c={};b.traits=c end
local bM
if f=='eye'then
local u=c3.get(b,'eyes')if u>=3 then return end
bM=c3.set(b,'eyes',u>=2 and 3 or 2)
if u>=2 then f='blind'end
elseif aH[f]then bM=c3.set(b,aH[f][1],aH[f][2])elseif not c[f]then c[f]=true;bM=true end
if not bM then return end
E.fx({health=-L(15,N(0,b.health-8)),mood=-25},jF and'war'or'ill')if jF then A.pen=N(A.pen or 0,w.wage(E.town(),420)*35//100)end
local br=aH[f]and aH[f][1]or f=='eye'and'eyes'if br then cD({'1sN','1sN'},c3.name(br),c3.word(b,br),aL and(G(aL)..' ')or'')else cD({'1sO','1sO'},a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f})end
if b.job and E.unfit(b.job.tier,a.st.towns[b.job.town],b.job.plot)then E.lose({'1sP','1sP'})end
if jF and not n2()then aM('maimed',{tr=f})end
return f
end
local function iF(M,k)if a.Body and a.Body.hurt then return a.Body.hurt(M)end
E.fx({health=-L(k,N(0,W().health-6))},'war')end
local tR=E.unfit
function E.unfit(bI,c,bn)return jL.unfit(bI)or tR(bI,c,bn)end
E.CAUSE.war={'1sQ','1sQ'}local function BU(c,f)local b,A=W(),cI()local cO=w.wage(c,420)*(f=='blind'and 16 or 8)//5
local c6=f~='blind'and A.vet
local aT=(f=='arm'and d(-7579)or f=='leg'and d(-7580)or d(-7581))..(c6 and d(-7582)or a.money(cO))
local aj=mw(f=='blind'and 300 or 180)or not c6 and b.cash<cO and ag(d(-3978),a.money(cO))return{'b',aT,function()hI(f=='blind'and 300 or 180)if c6 then local i=e0();cO=L(cO,N(0,a.st.towns[i[1]].gov));if i[1]~=c.id then a.pay(i,{c.id,'gov'},cO,'care')end
else a.pay('hero',{c.id,'gov'},cO,'care')end
if f=='blind'then
if dz(a.year()>=1970 and 93 or 75)then
A.cat=nil
c3.set(b,'eyes',1,true)cD({'1sV','1sV'})a.note(d(-7584))
else a.note(d(-7585))end
return
end
c3.give(b,aH[f][1])a.note(f=='arm'and d(-7586)
or d(-7587))end,nil,aj or nil}end
local rP={420,560,900,1400,1900}local function gi(l)return ak:get('rank')[l]end
local function jF()
local q,A=a.st,cI()local a_=a.Press and a.Press.active('war',q.hero.town)if not a_ then return end
local r=A.w
if not r or r.at~=a_.at or r.d0~=a_.left+q.day//7 then
local f_=q.nn or 1
local i=J.natOf(q.towns[a_.at]or E.town())r={at=a_.at,d0=a_.left+q.day//7,a=i,b=f_>1 and(i+a.hash(q.seed,a_.at,q.day,89)%(f_-1))%f_+1 or 0,tilt=0}
A.w=r
end
return r
end
local function r5(a9)local r=jF()return r and(r.b==0 or r.a==a9 or r.b==a9)and r or nil
end
local function sO(nl)local b,A=W(),cI()local r=nl and jF()if r then r.called=true end
if A.f then
if nl and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-7588)end
if b.mayor then return d(-7589)end
if b.jail then return d(-7590)end
local bg=E.age()if bg<18 then if r then r.called=nil end;return d(-7591)end
if bg>50 then return d(-1671)end
if c3.able(b,'army')then
return d(-7592)..d(-7593)..d(-7594)end
local B=b.job
if B then
E.settle(B)
B.wn=0
b.job=nil
end
A.f={r=A.mil or b.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=nl and B or nil,nat=J.natOf(E.town()),town=b.town,war=nl or nil}b.army=true
cD(nl and{'1sh','1sh'}or{'1si','1si'})
if nl then s.home('front')end
return d(-7588)end
local function h3()cI().f=nil;W().army=nil end
local function gy()local b=W()b.health,b.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
local function Df(bt)local b,A=W(),cI()local y=A.f
if not y then return end
local kF=y.r>=4
local fp=bt>=78 and 3 or bt>=52 and 2 or bt>=28 and 1 or 0
local dF=kF and 0 or fp==0 and 3 or fp==1 and ai(2)or fp==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(kF and 5 or 1)+fp])}y.sum,y.n,y.q,y.at=y.sum+fp,y.n+1,ai(3),a.st.day+21
A.dr=L(100,A.dr+5+fp*2)E.fx({mood=-8})if not kF then
E.fx({health=-L(dF*14,N(0,b.health-12))},'war')if dF>=3 and dz(a.year()<1943 and 14 or 9)then
cD({'1sj','1sj'})return gy()end
if dz(dF>=3 and 55 or dF==2 and 14 or dF==1 and 3 or 0)then
local f=jL.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if f then F[#F+1]=d(-7598)..' '..G(z2(f))..d(-7599);y.home=true end
elseif dF>=3 then
F[#F+1]=d(-7600)iF(ai(2)==1 and'cut'or'ribs',0)end
if fp>0 and dF<2 and dz(20)then y.med=N(y.med or 0,2)end
if dF>=3 and not y.home and ai(2)==1 then y.home=true end
elseif fp==0 and dz(5)then
cD({'1sn','1sn'})return gy()end
if fp==3 then y.med=N(y.med or 0,kF and 3 or 1)end
if fp>=2 and y.r~=3 and y.r~=5 and dz(fp==3 and 75 or 35)then
y.r=y.r+1
F[#F+1]=d(-7602)..G(gi(y.r))..'.'
elseif fp==3 and y.r==3 and b.edu>=2 and ai(3)==1 then
y.r=4
F[#F+1]=d(-7603)end
if y.n>3 or y.home then y.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(fp*2-3)*(kF and 6 or 2)*(y.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
local function B4()local A=cI()local y=A.f
local kF=y.r>=4
local ch=V(y.n-(A.dr>=45 and 1 or 0),1,3)fh(kF and'command'or'soldier',{id='front',lv=ch,hard=true,base=56+(kF and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-ch*6},Df)
end
local function ab()local b,A=W(),cI()local y=A.f
A.mil=N(A.mil or 0,y.r)bR(e0(y.nat),(30+y.r*15)*Q,'army')A.vet={y=a.year(),m=y.med or A.vet and A.vet.m or 0}if y.med then
A.dr=L(100,A.dr+4)bw(b.town,y.med*5)cD({'1sq','1sq'},gi(y.r),ak:get('med')[y.med])
else cD({'1sr','1sr'},gi(y.r))end
local B=y.job
local c=B and a.st.towns[B.town]local be
if y.pro and not y.home and not jL.any()then
y.war,y.over,y.med=nil,nil,nil
be=d(-7606)
else
h3()if y.pro then be=d(-7607)end
if B and B.town==b.town and w.isOpen(c,B.plot)and not E.unfit(B.tier,c,B.plot)then
B.miss=0;b.job=B
be=d(-7608)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for C,f in ipairs{'blind','leg','arm','eye'}do if cj(f)then A.seen1=true;aM('maimed',{tr=f});break end end
end
a.save()s.home('hero')
if be then a.note(be)end
end
local function CD()local b,A=W(),cI()local jF=A.f.war
h3()A.mil=nil
cD({'1sv','1sv'})s.home('hero')if not jF then
bw(b.town,-4)return a.note(d(-7503))
end
if dz(48+p(3)*6+p(6)*4)then
bw(b.town,-10)a.note(d(-7610))
else
if not hT('desert')then bw(b.town,-20);b.traits=b.traits or{};b.traits.record=true end
a.note(d(-7611))end
end
local function CU(bt)local A=cI()local y=A.f
A.dr=L(100,A.dr+1+bt//34)
local n=bt>=70 and d(-7612)or bt>=35 and d(-7613)
or d(-7614)if y and bt>=60 and y.r<3 and A.dr>=y.r*30 and dz(15)then
y.r=y.r+1
n=n..' '..d(-7602)..G(gi(y.r))..'.'
end
a.note(n..' '..d(-7615)..A.dr..'.')end
local function Gu(t,h,m,r,b)local H=m+b-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for f=0,2 do for u=0,3 do tT(t,h+316+f*44+u*5,m+38-u*9-f*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for f=0,3 do
local i=h+246+f*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for l=0,2 do for f=0,6 do tT(t,h+240+f*30+l%2*14,H-9-l*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for f=0,1 do
local i,e=h+136+f*52,H-22-f*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for f=1,22 do t:line(h+f*20,H+5,h+f*20-12,H+26)end
end
as.front=function(gu)local b,A=W(),cI()local y=A.f
if not y then return{{'h',d(-7616)},{'t',d(-7617)}}end
if gu then
return{{'h',y.war and d(-7618)or d(-7619)},
{'t',y.war and d(-7620)
or d(-7621)},{'b',y.war and d(-7622)or d(-7623),CD},{'b',d(-1285),function()s.back()end}}end
local e={{'h',y.war and d(-7624)or d(-7616)},
{'s',d(-7625)..G(gi(y.r))..(y.war and d(-7626)..y.n-1 ..d(-7627)or d(-7628)..a.money(w.wage(E.town(),rP[y.r]))..d(-818))},{'img',190,Gu}}if not y.war then
e[#e+1]={'t',d(-7629)}e[#e+1]={'s',d(-7630)..b.health..d(-7631)..A.dr}
e[#e+1]={'b',d(-7632),function()hI(180,20);b.did.drill=a.st.day
fh('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},CU)end,nil,b.did.drill==a.st.day and d(-468)or b.town~=y.town and d(-7633)or mw(180,20)or nil}
e[#e+1]={'b',d(-7502),function()s.go('front',true)end}return e
end
if y.over then
e[#e+1]={'t',y.home and d(-7634)
or d(-7635)}if y.med then e[#e+1]={'t',d(-7636)..G(ak:get('med')[y.med])..'.'}end
e[#e+1]={'b',d(-7637),ab}return e
end
local bi=y.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(y.n-1)*3+y.q])}e[#e+1]={'t',y.r>=4 and d(-7638)or d(-7639)}
e[#e+1]={'s',d(-7630)..b.health..d(-7631)..A.dr}e[#e+1]={'b',d(-7640),B4,nil,bi>0 and ag(d(-7641),bi)or nil}
e[#e+1]={'b',d(-7642),function()s.go('front',true)end}return e
end
local qr=s.go
function s.go(ah,cv)if n2()and ah~='front'and ah~='scene'and ah~='menu'and not s.bare[ah]then
local av=s.stack[#s.stack]
if av and av[1]=='front'then return end
ah,cv='front',nil
end
return qr(ah,cv)end
local EB=a.Day.live
function a.Day.live(k,jA)local y=n2()if not y then
EB(k,jA)if n2()then s.home('front')end
return
end
local q,b=a.st,a.st.hero
local Cz=q.day
for C=1,k do
if q.day>=y.at or y.over or b.dead then break end
b.food,b.ill=100,nil
if b.health<45 then b.health=45 end
E.night('ward')end
if b.dead then a.forget();s.home('dead');return end
a.save()a.note(ag(d(-7643),q.day-Cz))
end
local pe={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local function xo(c,f)for cK in pe[f][1]:gmatch('%S+')do if w.has(c,cK)then return cK end end
end
local function yN(c,f,k)return N(3*Q,w.wage(c,420)//5*(80+k*45)//100*pe[f][3]//100*(100+p(5)*4)//100)
end
local function y7(f,k)local l=pe[f]return 58+p(1)*l[4]+p(2)*l[5]//2+p(3)*l[6]+cI().dr//5-k*7-(f==3 and 3 or 0)end
local function Fn(c,f)local b,A=W(),cI()if not xo(c,f)then return d(-7644)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-7645)..v..'.'end
if c3.able(W(),'fight')then return d(-7646)end
if b.ill then return d(-7647)end
if b.health<45 then return d(-7648)end
if b.energy<35 then return d(-7649)end
return mw(120)end
local function w1(c,f,ng)local b,A=W(),cI()local k=L(9,A.rr[f]+1)local aA,cK=yN(c,f,k),xo(c,f)fh('fight',{kind=f,n=k,lv=2+k,base=y7(f,k)},function(bt)local f3,tp=bt>=50,bt>=82 or bt<18
local gA={c.id,'folk'}
local n
hI(120,22);A.rlast=a.st.day
if f<3 then bw(c.id,f3 and 3 or 1)end
A.dr=L(100,A.dr+(f3 and 3 or 1))local tz=L((100-bt)*26//100*pe[f][2]//100,N(0,b.health-6))E.fx({health=-tz},'work')if f3 then
A.rw=A.rw+1;A.rr[f]=L(9,A.rr[f]+1)local bY=bR(f==3 and gA or{c.id,cK=='drink'and'biz'or'gov'},aA,'prize')+bR(gA,ng,'bet')
A.rwon=A.rwon+bY
E.fx({mood=12})n=(tp and d(-7650)or d(-7651))..d(-7652)..a.money(bY)..'.'if k==9 and not A.rch[f]then
A.rch[f]=true
cD(f==3 and{'1tb','1tb'}or{'1tc','1tc'},ak:get('kind')[f][1])n=n..d(-7655)end
else
A.rl=A.rl+1
if A.rr[f]>0 and ai(2)==1 then A.rr[f]=A.rr[f]-1 end
d0(gA,ng,'bet')local bY=f<3 and bR({c.id,cK=='drink'and'biz'or'gov'},aA*3//10,'prize')or 0
n=(tp and d(-7656)or d(-7657))..(bY>0 and d(-7658)..a.money(bY)..'.'or'')
if tp and dz(20+k*3+(f==3 and 20 or 0))then
iF(({'ribs','head','arm'})[ai(3)],8)n=n..' '..d(-7659)end
end
if tz>0 then n=n..d(-7660)..tz..'.'end
if f==3 and dz(10-p(6)*2)then
if not hT('fights')then d0({c.id,'gov'},20*Q,'fine')end
n=n..d(-7661)end
cD({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[f][1],ak:get('foe')[k][1],f3 and{'1tk','1tk'}or{'1tl','1tl'})
a.save()a.note(n)end)end
local w7={}as.ring=function()local b,A,c=W(),cI(),E.town()local e={{'h',d(-7664)},{'s',d(-7665)..A.rw..d(-7666)..A.rl..(A.rwon>0 and d(-7667)..a.money(A.rwon)or'')..d(-7631)..A.dr}}
for f=1,3 do
local k=L(9,A.rr[f]+1)local eb,du,aA=ak:get('kind')[f],ak:get('foe')[k],yN(c,f,k)local aw=w7[k*4+f]if not aw then aw={n=k,s=f+3,age=22+k*2};w7[k*4+f]=aw end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aw)s.bold(h+88,m+2,G(eb[1])..(A.rch[f]and d(-7668)or d(-7669)..k..d(-7670)),20)
for j,ay in ipairs(s.wrap(G(eb[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,ay,16)end end
s.text(h+88,m+70,G(du[1])..d(-7671).. 2+k..d(-7672)..a.money(aA),16)end}local aj=Fn(c,f)if aj then e[#e+1]={'s',aj}else
e[#e+1]={'s',a.cap(G(du[2]))..'. '..d(-7673)..aX(y7(f,k))..'.'}local aJ={'g',{d(-7674),function()w1(c,f,0)end}}local ng=L(b.cash,aA*2)if ng>=2*Q then aJ[3]={d(-7675)..a.money(ng),function()w1(c,f,ng)end}end
e[#e+1]=aJ
end
end
e[#e+1]={'s',d(-7676)}return e
end
local b3,bE,gu=1,nil,nil
local function kC()return a.st.band end
local function lG(e)local n,k=e.sk*50,0
for C,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then n=n+k*30//#e.m+e.tie*20 else n=n+e.sk*15 end
return V(n//1000,0,10)end
local function b7(e)local i,fE=0,0
for z,c in ipairs(a.st.towns)do
local g=w.pop(c)local r=g<150 and 1 or g<1500 and 2 or 3
i,fE=i+(e.pop[z]or 0)*r,fE+r
end
e.f=fE>0 and i//(fE*10)or 0
return e.f
end
local function yU(y)return y>=60 and d(-7677)or y>=35 and d(-7678)or y>=15 and d(-7679)or y>=4 and d(-7680)or d(-7681)
end
local function bP(n)return'«'..G(ak:get('ta')[n.a])..' '..G(ak:get('tb')[n.b])..'»'end
local function ar(e)local av
for C,n in ipairs(e.songs)do if not av or n.q*10+n.h>av.q*10+av.h then av=n end end
return av
end
local function Do(c,en)if en[5]==''then return 0 end
for cK in en[5]:gmatch('%S+')do if w.has(c,cK)then return w.find(c,cK)[1]end end
end
local function wE(e,c,f,en)local g=e.pop[c.id]or 0
local k=f==1 and en[2]//2 or en[2]*V(300+g*8//10-(f-2)*70,60,1000)//1000
if e.last[c.id]and a.st.day-e.last[c.id]<28 then k=k*45//100 end
return N(3,L(k,w.pop(c)//4))end
local function E0(e,c,f,en)local b=W()if#e.songs<2 then return d(-7682)end
if e.last[c.id]and a.st.day-e.last[c.id]<3 then return d(-7683)end
if(e.pop[c.id]or 0)<en[6]*10 then return d(-7684)..en[6]..d(-7685)..(e.pop[c.id]or 0)//10 ..'.'end
if b.cash<en[3]*Q then return d(-7686)..a.money(en[3]*Q)..'.'end
if a.st.min>780 then return d(-7687)end
return mw(180,26)end
local function tZ(e,c,f)local b=W()local en=ak:get('hall')[f]local k,ch=wE(e,c,f,en),lG(e)local av=ar(e)fh('gig',{hall=f,crowd=k,level=ch,base=34+ch*5+p(5)*3+(av and av.q or 0)},function(bt)
local Y,z=a.st.day,c.id
local az=e.last[z]and Y-e.last[z]<28
d0({z,en[8]},en[3]*Q,'rent')local bY=k*en[4]*Q//100*(f==1 and bt*16//10 or 40+bt*8//10)//100
local b1=bR({z,'folk'},bY*10//(10+#e.m*2),'concert')local co=bt*(6+f*4)//10*(az and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bt<30 and 40 or 0)
hI(180,26)E.fx({mood=bt*22//100-10})nG(e,z,co)if co>0 then
for C,l in ipairs(J.roadsOf(z))do nG(e,l[1]==z and l[2]or l[1],co*3//10)end
end
e.last[z],e.n,e.best=Y,e.n+1,N(e.best,k)ol(e,bt>50 and 6 or-4)e.sk=L(100,e.sk+2)for C,n in ipairs(e.songs)do n.h=L(100,n.h+n.q*bt//100*en[7]//2)end
if co>20 then bw(z,co//30)end
local n=(bt>75 and d(-7688)or bt>50 and d(-7689)or bt>30 and d(-7690)or d(-7691))..'. '..G(ak:get(bt>50 and'good'or'bad')[ai(5)])..' '..d(-7692)..k..d(-7693)..a.money(b1)..d(-7694)..(co>=0 and'+'or'')..co//10 ..d(-7695)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Y
local go=0
for o,v in pairs(e.tour)do if Y-v>70 then e.tour[o]=nil else go=go+1 end end
if go>=5 then
e.tour={}local po=bR('world',(20+b7(e)*4)*Q,'concert')for o in pairs(e.pop)do nG(e,o,50)end
cD({'1uG','1uG'})
n=n..' '..d(-7697)..a.money(po)..d(-7698)end
b7(e)cD({'1uJ','1uJ'},en[1],k,'+'..a.money(b1))
a.save()a.note(n)end)end
local function Fg(e)hI(120,14);e.reh=a.st.day
e.sk=L(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ai(4),0,100);ol(e,1)for C,A in ipairs(e.m)do if ai(3)==1 then A.sk=L(100,A.sk+1)end end
a.note(#e.m==0 and d(-7700)or d(-7701)..e.tie..'.')
end
local function pD(e,f)local b=W()hI(180,18);e.wr=a.st.day
local n={a=ai(10),b=ai(12),k=f,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(b.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=n
e.sk=L(100,e.sk+1)a.note(bP(n)..': '..(n.q>=9 and d(-7702)or n.q>=6 and d(-7703)or n.q>=4 and d(-7704)or d(-7705)))
end
local function Ff(e,c)if a.year()<1900 then return d(-7706)end
if#e.songs<4 then return d(-7707)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-7708)..v..'.'end
if W().cash<60*Q then return ag(d(-7709),a.money(60*Q))end
if w.pop(c)<1500 then return d(-7710)end
end
local function m5(e,c)local n,K=ar(e),0
a.pay('hero',{c.id,'biz'},60*Q,'record');e.rd=a.st.day
for C,h in ipairs(e.songs)do K=K+h.q end
e.recs[#e.recs+1]={a=n.a,b=n.b,q=K*5//#e.songs+lG(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cD({'1uV','1uV'})a.note(d(-7712)..bP(n)..d(-7713))
end
local function m_(e,c)local F,gF={},a.st.day//28
for f=1,3 do
local l=a.hash(a.st.seed,c.id*71+f*13,gF,31)local A={f=l%2==1,n=l//2%12+1,s=l//24%16+1,i=l//400%7+1,sk=15+l//2800%60,h=70,age=20+l//170000%30}local ea
for C,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then ea=true end end
if not ea then F[#F+1]=A end
end
return F
end
local function br(e,f)table.remove(e.m,f);e.tie=N(5,e.tie-10)end
local function dJ(t,h,m,r,b)local e=kC()local dd=h+r//2
t:rect(h,m,r,b);s.fill(h,m,r,4)for u=-1,1,2 do
local o=dd+u*(r//2)t:polyline({o,m+4,o-u*92,m+4,o-u*84,m+44,o-u*60,m+82,o-u*34,m+96,o-u*50,m+126,o,m+126})
for f=1,6 do t:polyline({o-u*f*13,m+16,o-u*f*10,m+50,o-u*f*5,m+94})end
end
for f=0,7 do
local i=h+f*r//8
t:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
t:line(h+76,m+110,h+r-76,m+110)for f=0,10 do t:line(h+86+f*28,m+110,h+44+f*36,m+126)end
t:rect(h+26,m+126,r-52,12)local k=1+(e and#e.m or 0)for f=1,k do
local cw=dd+(2*f-k-1)*34-27
if f==(k+1)//2 then a.Face.hero(t,cw,m+44,0.54)else a.Face.who(t,cw,m+44,0.54,e.m[f>(k+1)//2 and f-1 or f])end
end
for f=0,12 do
local i=h+20+f*34
tT(t,i,m+b-16,9,8);t:polyline({i-14,m+b,i-12,m+b-5,i+12,m+b-5,i+14,m+b})
end
end
local function F9(j)local n=ak:get('style')[j];return a.year()>=n[2]and a.year()<=n[3]end
as.band=function()local b,e,c=W(),kC(),E.town()local Y=a.st.day
if not e then
bE=bE or{n=1,s=1}return{{'h',d(-7714)},{'s',d(-7715)},{'img',176,dJ},
{'t',d(-7716)},
{'b',d(-7717)..G(ak:get('names')[bE.n]),function()bE.n=bE.n%10+1 end},{'b',d(-7718)..a.lower(G(ak:get('style')[bE.s][1])),function()repeat bE.s=bE.s%8+1 until F9(bE.s)end},{'b',d(-7719),function()
a.st.band={nm=bE.n,st=bE.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Y+20,reh=-1,best=0,f=0}cD({'1ue','1ue'},ak:get('names')[bE.n])bE=nil
end}}end
local bo=e.pop[c.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',yU(e.f)..d(-7721)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-7722)..e.sk..(#e.m>0 and d(-7723)..e.tie or'')},{'bar',d(-7724),e.f},
{'s',(e.roy or 0)>0 and d(-7725)..a.money(e.roy)..d(-1477)or d(-7726)}}F[#F+1]=s.tabs({d(-7727),d(-7728),d(-7729),d(-7730)},b3,function(f)b3,gu=f,nil end)
local function aa(h)F[#F+1]=h end
if b3==1 then
aa({'img',176,dJ})aa({'t',d(-7731)..bo//10 ..d(-7732)..(e.last[c.id]and Y-e.last[c.id]<28 and d(-7733)or d(-7734))})
for f=1,5 do
local en=ak:get('hall')[f]if Do(c,en)then
local aj=E0(e,c,f,en)aa({'b',G(en[1]),function()tZ(e,c,f)end,d(-7735)..wE(e,c,f,en)..(en[3]>0 and d(-7736)..a.money(en[3]*Q)or''),aj or nil})end
end
aa({'b',d(-7737),function()Fg(e)end,nil,e.reh==Y and d(-7738)or mw(120,14)or nil})elseif b3==2 then
local hC=J.roadsOf(c.id)
if#hC==0 then aa({'t',d(-7739)})end
for k,l in ipairs(hC)do
if k<=8 then
local z=l[1]==c.id and l[2]or l[1]local pZ=not e.last[z]or Y-e.last[z]>=28
aa({'b',w.name(a.st.towns[z]),function()s.go('trip',z)end,d(-7740)..(e.pop[z]or 0)//10 ..(pZ and''or d(-7741))})end
end
elseif b3==3 then
if#e.songs==0 then aa({'t',d(-7742)})
else
aa({'img',#e.songs*30,function(t,h,m)local j4=ak:get('songk')for f,n in ipairs(e.songs)do
local bf=m+(f-1)*30
s.text(h,bf+2,bP(n)..', '..G(j4[n.k]),16)for j=1,10 do if j<=n.q then s.fill(h+316+j*13,bf+4,9,12)else t:rect(h+316+j*13,bf+4,9,12)end end
end
end})end
local dT=e.wr and 6-(Y-e.wr)or 0
local aj=dT>0 and d(-7743)..dT..'.'or mw(180,18)if aj then aa({'s',aj})else
local aJ={'g'}for f=1,3 do aJ[f+1]={d(-7744)..G(ak:get('songk')[f]),function()pD(e,f)end}end
aa(aJ)end
aa({'b',ag(d(-7745),a.money(60*Q)),function()m5(e,c)end,nil,Ff(e,c)})aa({'s',d(-7746)})
else
local ti=ak:get('inst')local function aJ(A,aT,a8)aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(ti[A.i])..' '..A.sk..d(-7747)..(a8 and''or d(-7748)..A.h),16)
end})aa({'b',aT,a8})end
for f,A in ipairs(e.m)do
aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(ti[A.i])..' '..A.sk..d(-7748)..A.h,16)s.btn(h+336,m+8,112,44,d(-7749),function()
s.ask(d(-7750),a.People.name(A)..d(-7751),d(-7749),function()br(e,f);ol(e,-6)end)end)end})end
if#e.m<4 then
local O=m_(e,c)
aa({'s',#O>0 and d(-7752)or d(-7753)})for C,A in ipairs(O)do
aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(ti[A.i])..d(-7754)..A.sk..d(-7747),16)s.btn(h+336,m+8,112,44,d(-7755),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-7756))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-7757))end)end})end
else aa({'s',d(-7758)})end
end
return F
end
local uY={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local function bc(i)return ak:get(i.k or'draft')end
local function aO(x,i)local n=G(x)if n:find('[{$]')then
local aw=i.m
local k=aw and a.People.name(aw)or i.tr and a.cap(G(z2(i.tr)))..d(-7599)or i.c and a.money(i.c)or''
n=n:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aw and aw.f and m or h end)n=n:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*Q)end)end
return n
end
local Bu={go=function()return sO(true)end,quit=function()h3();cI().mil=nil end,
hide=function()local r=cI().w
if r then r.called=true end
if dz(45+p(6)*8+p(3)*4)then return end
hT('dodge')return G(ak:get('draft').o[2].alt)..' '..sO(true)end,run=function()local r=jF();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end,
fixtake=function(i)local A=cI()bR({W().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for f=1,3 do A.rr[f]=N(0,A.rr[f]-1)end
end,fixno=function()return not dz(33-p(6)*5)end,fixwin=function(i)local A=cI()A.rlast=a.st.day
if dz(38+p(1)*6+p(3)*4)then bR({W().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end,radio=function()local e=kC();return e~=nil and ai(10)<=lG(e)+2 end,letgo=function(i)local e=kC()for f,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then br(e,f);break end end
end,}local function BX(i,j)
local D=bc(i).o[j]a.Self.deed(D.mark)local l=D.sp and Bu[D.sp](i)if type(l)=='string'then return l end
if l==false then
if D.fx2 then an(D.fx2)end
return aO(D.alt,i)end
if D[2]then an(D[2])end
return D[3]and aO(D[3],i)or nil
end
local function fx(j)return{function(i)return aO(bc(i).o[j][1],i)end,function(i)return BX(i,j)end,can=function(i)
local D=bc(i).o[j]if D[2]and D[2].cash and W().cash<-D[2].cash*Q then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-7759)end
end}end
local lh={fx(1),fx(2),fx(3)}local function el(z,k)am.def(z,{t=function(i)return G(bc(i).t)end,x=function(i)return aO(bc(i).x,i)end,o={table.unpack(lh,1,k)}})end
el('draft',3);el('army1',1);el('army2',2);el('army3',3)
aM=function(f,i)i=i or{}i.k=f
return am.push('army'..#ak:get(f).o,i)end
local function GM(b,e)local Y=a.st.day
for o,x in pairs(e.pop)do
local k=x>50 and x*985//1000 or x-2
e.pop[o]=k>5 and k or nil
end
local y,K=b7(e),0
for f=#e.recs,1,-1 do
local l=e.recs[f]
K=K+l.q*(20+y*9)*l.w//400*Q//100
l.w=l.w-1
if l.w<=0 then table.remove(e.recs,f)end
end
e.roy=K
if K>0 then bR('world',K,'record')end
for C,n in ipairs(e.songs)do n.h=N(0,n.h-1)end
if#e.m>0 then
local jl=999
for C,v in pairs(e.last)do jl=L(jl,Y-v)end
if jl>35 then ol(e,-4)end
for f=#e.m,1,-1 do
if e.m[f].h<=10 then
cD({'1vG','1vG'},a.People.pairs(e.m[f]))br(e,f)end
end
end
if e.n>0 and Y>=e.next and not b.army and not b.jail and am.waiting()==0 then
e.next=Y+21+ai(21)local u=uY[ai(#uY)]local f,pW=u:match('^([%w_]+):?(%a*)$')if f~=e.sc and(#e.m>0 or not pW:find('g'))and(y>=8 or not pW:find('b'))and(a.year()>=1924 or pW~='r')then
e.sc=f
local A=e.m[1]and e.m[ai(#e.m)]aM(f,pW:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local A=cI()local Y=q.day
local a9=J.natOf(E.town())if A.pen then
bR(e0(),A.pen,'pension')if not A.pen1 then A.pen1=true;aM('pension_first')end
end
if E.age()>=65 and not cj('blind')and ai(4000)==1 then
A.cat=true
a.news({'1vH','1vH'},0)jL.give('blind')end
local y=A.f
if y then
bR(e0(y.nat),w.wage(q.towns[y.town]or E.town(),rP[y.r]),'army')
if not y.war and b.town~=y.town and J.natOf(E.town())~=y.nat then
h3()a.news({'1vI','1vI'},0)end
end
local r=r5(y and y.nat or a9)if r then
if y then
if not y.war and not y.call and am.waiting()==0 then y.call=true;aM('army_call')end
elseif r.run then
if Y>=r.run then
r.run=nil
if a9~=r.side then
r.gone=true
a.news({'1vJ','1vJ'},0)
else hT('dodge');aM('patrol')end
end
elseif r.gone then
if a9==r.side and ai(3)==1 then r.gone=nil;hT('dodge');aM('patrol')end
elseif not r.called and b.sex~=2 and not b.jail and not b.mayor and E.age()>=18 and E.age()<=40 and am.waiting()==0 and ai(8)==1 then
am.push('draft',{})end
elseif A.w and not jF()then
r,A.w=A.w,nil
local zT=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local f3,g5=zT>=0 and r.a or r.b,zT>=0 and r.b or r.a
if r.b>0 then
local i,e=e0(g5),e0(f3)local K=N(0,q.towns[i[1]].gov)//20
if K>0 and i[1]~=e[1]then a.pay(i,e,K,'war')end
cD({'1vK','1vK'},J.NATIONS[(f3+q.seed)%#J.NATIONS+1])end
if y and y.war then y.over=true end
end
if A.rw>=3 and Y-A.rlast<=40 and not b.army and not b.jail and am.waiting()==0 and ai(9)==1 then
local K=L((15+A.rw*4)*Q,N(0,E.town().folk//4))if K>0 then aM('ring_fix',{c=K})end
end
local e=q.band
if e then GM(b,e)end
end)a.on('begin',function()a.st.mil,a.st.band=nil,nil;b3,bE,gu=1,nil,nil end)s.dealsMore[#s.dealsMore+1]={{'1t0','1t0'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'1tm','1tm'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1uY','1uY'},'band'}s.spotMore[#s.spotMore+1]=function(e,c,j)if not w.isOpen(c,j)then return end
local e5=' '..(w.at(c,j).tags or'')..' 'local b=W()if e5:find(' heal1 ',1,true)or e5:find(' heal2 ',1,true)then c3.aids(e,c)end
if e5:find(' heal2 ',1,true)then
for C,f in ipairs{'arm','leg'}do if cj(f)==1 then e[#e+1]=BU(c,f)end end
end
if e5:find(' sport ',1,true)or e5:find(' dance ',1,true)or e5:find(' drink ',1,true)then
e[#e+1]={'b',d(-7765),s.link('ring')}
end
if e5:find(' dance ',1,true)or e5:find(' show ',1,true)or e5:find(' drink ',1,true)or e5:find(' coffee ',1,true)or e5:find(' sport ',1,true)then
local cR=kC()e[#e+1]={'b',cR and'«'..G(ak:get('names')[cR.nm])..'»: '..yU(cR.f)or d(-7766),function()b3=1;s.go('band')end}
end
if c.cap and e5:find(' office ',1,true)and not b.army then
local r=r5(J.natOf(c))e[#e+1]={'b',r and d(-7767)or d(-7768),function()
a.note(sO(r and true or false))end,r and''or a.money(w.wage(c,rP[cI().mil or 1]))..d(-818)}end
end
a.Army={front=n2,war=r5}end
do
local a=Sim
local d,w,E,s,T=a.L,a.Town,a.Hero,a.U,a.A
local V,N,a5=a.clamp,math.max,a.hash
local a6={}a.Rules=a6
local eC={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local hl={}for f,u in ipairs(eC)do hl[u[1]]=f end
local cP=a.data(1290,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bv(c,z)return c.rul and c.rul[z]end
local function gz(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
function a6.on(c,z)return bv(c,z)~=nil end
function a6.scales(c,v)if not c.rul then return end
for z in pairs(c.rul)do
local u=eC[hl[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local AD={trade=7,sick=11,crime=12}function a6.pct(c,bJ)local k,mz=100,AD[bJ]if bJ=='trade'and c.projects then k=k+a.Civic.localBonus(c,'econ')end
if not c.rul then return k end
for z in pairs(c.rul)do local u=eC[hl[z]];if u then k=k+u[mz]end end
return N(10,k)end
local z3=a.Towns.trade
a.Towns.trade=function(c)return a6.pct(c,'trade')*(z3 and z3(c)or 100)//100 end
local pw=T.can
function T.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bv(E.town(),'dry')then return d(-7829),'other'end
return pw(i,j,h)end
local function si(c,z,Fa)c.rul=c.rul or{}c.rul[z]=a.st.day
w.touch(c)if not Fa then
local r=cP:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],c.id,w.pair(c))else a.news(r[5],c.id,w.pair(c))end
end
end
local function mB(c,z)if c.rul then c.rul[z]=nil;if not next(c.rul)then c.rul=nil end end
w.touch(c)end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for C,c in ipairs(q.towns)do
if c.rul then
local al,da=0,0
for z,Y in pairs(c.rul)do
local u=eC[hl[z]]if u then
al=al+u[10]local dK=(q.day-Y)//7
da=da+(dK<12 and u[8]or dK<52 and u[8]//2 or 0)end
end
local K=w.pop(c)*(al<0 and-al or al)//100
if K>0 then
if al>0 then a.pay({c.id,'gov'},{c.id,'folk'},math.min(K,N(0,c.gov)),'rules')
else a.pay({c.id,'biz'},{c.id,'gov'},math.min(K,N(0,c.biz)),'rules')end
end
if X and X.c==c.id and da~=0 then X.acc=(X.acc or 0)+da end
end
end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local X=q.civ and q.civ.of
for C,c in ipairs(q.towns)do
if not(X and X.c==c.id)and w.pop(c)>=60 then
local wR=m>=1919 and m<=1933 and a5(q.seed,c.nat or 1,9001)%3==0
if wR and not bv(c,'dry')then si(c,'dry',not c.cap)elseif not wR and bv(c,'dry')then mB(c,'dry')end
local l=a5(q.seed,c.id,m,9002)%100
local u=eC[a5(q.seed,c.id,m,9003)%#eC+1]if l<8 and u[1]~='dry'and gz(u)and not bv(c,u[1])then si(c,u[1],true)elseif l>=95 and c.rul then
for C,ih in ipairs(eC)do local z=ih[1];if c.rul[z]and z~='dry'then mB(c,z);break end end
end
end
end
end)local function cY(c)
local F={}for C,u in ipairs(eC)do if bv(c,u[1])then F[#F+1]=a.lower(a.T(cP:get(u[1])[1]))end end
return F
end
s.screens.rules=function()local q,b=a.st,a.st.hero
local X=q.civ and q.civ.of
local c=X and q.towns[X.c]local e={{'h',d(-7830)}}
if not c or b.town~=c.id then e[2]={'t',d(-7831)};return e end
e[#e+1]={'t',d(-7832)}e[#e+1]={'s',a.F(d(-7833),X.appr,a.money(c.gov))}
for C,u in ipairs(eC)do
if gz(u)then
local z,r=u[1],cP:get(u[1])local Y=bv(c,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-7834)..a.T(r[3])}e[#e+1]={'s',d(-7835)..a.T(r[4])}local al=w.pop(c)*u[10]//100
if al~=0 then e[#e+1]={'r',al>0 and d(-7836)or d(-7837),a.money(al<0 and-al or al)..d(-1477)}end
local dT=Y and q.day-Y<28 and d(-7838)
or X.rday==q.day and d(-7839)or nil
e[#e+1]={'b',Y and d(-7840)or d(-7841),function()X.rday=q.day
if Y then
mB(c,z)X.appr=V(X.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-7842),X.appr))else
si(c,z)X.appr=V(X.appr+u[9],0,100)a.note(a.F(d(-7843),X.appr))
end
end,Y and d(-7844)or nil,dT}end
end
return e
end
local tQ=s.screens.office
s.screens.office=function()local e=tQ()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-7845),s.link('rules')})end
return e
end
local ls=s.screens.city
s.screens.city=function()local e=ls()local c=E.town()local k=cY(c)if k[1]then e[#e+1]={'s',d(-7846)..table.concat(k,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,J,w,E,T,s,P,a5,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local as,L,N=s.screens,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local a6={}a.Road=a6
local g0,b3=nil,1
E.CAUSE.road={'1wd','1wd'}
local function G(x)if type(x)=='table'then return d(x[1],x[2])end return d(x)end
local function cn(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
local function aO(n)a.note(n);return false end
local function bv()local q=a.st
if g0 and g0.st~=q then g0=nil end
local b=q and q.hero
if not b or b.dead then return end
if q.way and(b.jail or b.army)then q.way=nil end
return g0 or q.way
end
local function fh(z,eD,bM)local hm=a.Games
if hm and hm[z]then return hm[z](eD,bM)end
bM(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
function a6.wheels()local b=a.st.hero
local x=a.Things and a.Things.vehicle and a.Things.vehicle()or b.ride
if type(x)=='table'and(x.town==nil or x.town==b.town)then return x end
end
local hB=a6.wheels
local function uF(x)return x.name and G(x.name)or x.kind=='car'and d(-7848)or x.kind=='cart'and d(-7849)or d(-7850)end
local function kn(a9)local lf=a.Law;return lf and lf.wanted and lf.wanted(a9)end
local vb=a.data(1302,18,18,nil)local Bd={{'1yH','1yH'},{'1yI','1yI'},{'1yJ','1yJ'},{'1yK','1yK'},{'1yL','1yL'}}
local function dM(r,h)local q,b=a.st,a.st.hero
local n=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=L(b.cash,b.cash*h.rob//100+Q)if k>0 then a.pay('hero',{b.town,'folk'},k,'road');n=' '..d(-7958)..a.money(k)..'.'end
end
local x=r.m=='ride'and hB()if x and h.k then x.cond=N(0,x.cond+h.k)end
if x and h.fix then q.min=L(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');n=n..' '..d(-7959)end
if b.health<3 then b.health=3 end
return n
end
local function Gd(h)local n={}local function r(x,ds,dw)if x and x~=0 then n[#n+1]=d(ds,dw)..' '..(x>0 and'+'or'')..x end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then n[#n+1]=(h.c>0 and'+'or'')..a.money(h.c*Q)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return n[1]and' ('..table.concat(n,', ')..')'or''
end
local function g4(r)return a.st.roads[r.r]end
local function dt(r)return g4(r)[5][r.i]end
local function fJ(r)return r.d==1 and#g4(r)[5]or 1 end
local function od(r)return J.owner(dt(r))==a.st.hero.town end
local function bi(r)return math.abs(fJ(r)-r.i)+r.rest end
local function zj(r)local b=a.st.hero
local ae=J.route(b.town,r.to,'foot')local l=ae and ae.legs[1]if not l then return false end
for f,p in ipairs(a.st.roads)do if p==l then r.r=f end end
r.d=l[1]==b.town and 1 or-1
r.i=r.d==1 and 1 or#l[5]local bS=0
for C,p in ipairs(ae.legs)do bS=bS+p[3]end
r.rest=(bS-l[3])//J.KM
return true
end
local vM={per=0,add=0,fare=0,tire=0}local function r4(au,z)local b=a.st.hero
vM.id=z
for C,l in ipairs(J.roadsOf(b.town))do
if l[1]==au or l[2]==au then T.by.go.run(b,E.town(),nil,{to=au,mode=vM});return end
end
b.town=au;b.seen[au]=true
end
local function qh()P.center,P.sel,P.big=E.town().cells[1],nil,false
P.pin=P.center
end
local vK={{'1yO','1yO'},{'1qj','1qj'},{'1yP','1yP'},{'1qd','1qd'},{'1yQ','1yQ'}}local vw,uV,AQ={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local function iV(r,j)local l=a5(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if l<6 then return 1 end
if a.winter()then return l<8 and 4 or l==8 and 5 or 3 end
return l<9 and 2 or 3
end
local function BT(r)local j,u=r.i+r.d,fJ(r)local f,k=iV(r,j),0
while(u-j)*r.d>=0 and iV(r,j)==f do k=k+1;j=j+r.d end
return G(vK[f])..d(-7963)..N(1,k)..((u-j)*r.d>=0 and d(-7964)..G(vK[iV(r,j)])or d(-7965))end
local function jx(r,f)local dZ=g4(r)[5][r.i+r.d]local ef=iV(r,r.i+r.d)local o=J.raw(dZ)
local xw=o=='h'or o=='H'or o=='m'local x=r.m=='ride'and hB()if not x then
local aG=(xw and 100 or o=='f'and 85 or 75)*vw[ef]//100
local u=E.tire(ef==4 and 3 or 2,true)if f==2 then return aG*7//10,N(1,u*3//2),3+(xw and 4 or 0)+uV[ef],0 end
return aG,u,ef==5 and 3 or 0,0
end
local jY=x.kind=='car'local aG=(x.mins or jY and 12 or 30)*(f==2 and 75 or f==3 and 130 or 100)//100*vw[ef]//100
local e4=2+uV[ef]//2
e4=(f==2 and e4*(80+AQ[ef])//100 or f==3 and e4*4//10 or e4)+(x.cond<4 and 4 or 0)return aG,f==2 and 2 or 1,e4,jY and(f==2 and 2 or 1)or 0
end
local function hs(r,aL)local q,b=a.st,a.st.hero
q.way=nil
local B=r.job
if B and b.town==B[5]then
local cG=r.road-B[2]local k=cG<=0 and B[1]or cG<=60 and B[1]//2 or 0
k=V(k,0,N(0,q.towns[B[4]].folk))if k>0 then a.pay({B[4],'folk'},'hero',k,'parcel')end
aL=(aL and aL..' 'or'')..(k==0 and d(-7966)or cG>0 and d(-7967)..a.money(k)..'.'or d(-7968)..a.money(k)..'.')
end
qh()a.save()s.home('place')if aL then a.note(aL)end
end
local function jC(a9,aN)local q,b=a.st,a.st.hero
q.way,g0=nil,nil
if b.town~=aN then r4(aN,'law')end
qh()s.home('place')a.note(d(-7969))
local lf=a.Law
local y=lf and(lf.border or lf.arrest)if y then y(a9,aN)else
local em=L(b.cash,50*Q)if em>0 then a.pay('hero',{aN,'gov'},em,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'1yY','1yY'},0,J.natName(a9),a.money(em))
end
a.save()end
function a6.start(A,au)local q,b=a.st,a.st.hero
if bv()or au==b.town then return false end
local x
if A=='ride'then
x=hB()if not x or x.cond<=0 then return aO(d(-7971))end
if x.kind=='boat'then return aO(d(-7972))end
local aj=a.Things and a.Things.unable and a.Things.unable()if aj then return aO(aj)end
end
local r={m=A,to=au,q=0,sp=1,road=0}if not zj(r)then return aO(d(-7973))end
q.way=r
local k=bi(r)if k>=4 then r.ask={k*10+a.rnd(2)*Q,k*(x and(x.mins or x.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),b.town,au}end
s.home('way')return true
end
local function z5(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-7974))end
function a6.stop()local r=a.st.way
if not r or r.ev then return end
local x=r.m=='ride'and hB()
if od(r)then hs(r)elseif r.m=='ride'and not(x and x.cond>0 and(x.kind~='car'or(x.fuel or 0)>0))then r.m='foot';a.note(d(-7975))else z5(r)end
end
function a6.go(f)local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local x
if r.m=='ride'then
x=hB()if not x or x.cond<=0 then return aO(d(-7976))end
if x.kind=='car'and(x.fuel or 0)<=0 then return aO(d(-7977))end
end
local dZ=g4(r)[5][r.i+r.d]local fZ,bV=J.nat(dt(r)),J.nat(dZ)if fZ~=bV and fZ>0 and bV>0 and r.pass~=dZ then r.ev='b';return true end
local aG,u,e4,xc=jx(r,f)if q.min+aG>a.DAY then return aO(d(-7978))end
if b.energy-u<5 then return aO(d(-7979))end
r.sp,r.ask=f,nil
r.road=r.road+aG;q.min=q.min+aG
b.energy=b.energy-u
E.fx({food=-(aG//40)})r.i=r.i+r.d
if x and xc>0 then x.fuel=N(0,(x.fuel or 0)-xc)end
local dH
if e4>0 and a.rnd(100)<=e4 then
if x then
fh('drive',{v=x,pace=f},function(bt)if bt>=50 then return end
x.cond=N(0,x.cond-2)a.note(x.cond==0 and d(-7976)
or x.kind=='car'and d(-7980)or d(-7981))end)else E.fx({health=-3},'road');if b.health<3 then b.health=3 end;dH=d(-7982)end
end
if r.i==fJ(r)then
local l=g4(r)local aN=r.d==1 and l[2]or l[1]if aN~=b.town then r4(aN,x and x.kind or'foot')end
if x and x.town then x.town=b.town end
if b.town==r.to or not zj(r)then hs(r,dH);return true end
dH=(dH and dH..' 'or'')..d(-7983)..w.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=x and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=x and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dH then a.note(dH)end
return true
end
local function zr(r)local o=J.raw(g4(r)[5][r.i+r.d])
local k=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-7984)or k>=42 and d(-7985)
or d(-7986)end
local function pp(r,f)local q,b=a.st,a.st.hero
local l=g4(r)local dZ=l[5][r.i+r.d]local a9,bx=J.nat(dZ),r.d==1 and l[2]or l[1]
if f==3 then return z5(r)end
r.ev=nil
if f==1 then
q.min=L(a.DAY-1,q.min+15)if kn(a9)then return jC(a9,bx)end
r.pass=dZ
return a.note(a.F(d(-7987),J.natName(a9)))
end
q.min=L(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=zr(r)then
r.pass=dZ
return a.note(d(-7988))
end
if kn(a9)then return jC(a9,bx)end
local em=L(b.cash,5*Q)if em>0 then a.pay('hero',{bx,'gov'},em,'fine')end
r.pass=dZ
a.note(a.F(d(-7989),a.money(em)))
end
function a6.answer(f)local r,b=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return pp(r,f)end
local D=vb:get(r.ev)[f+1]local h=D[2]if(h.c or 0)<0 and b.cash<-h.c*Q then return aO(d(-7990))end
if(h.r or 0)<0 and b.stock<1 then return aO(d(-7991))end
local d9=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not d9 then h=D[5]end
r.ev=nil
a.note(G(d9 and D[3]or D[6])..dM(r,h)..Gd(h))
end
function a6.rest()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aO(d(-7992))end
if b.energy>=96 and b.food>60 then return aO(d(-7993))end
local r6=b.food<70 and b.stock>0
if r6 then b.stock=b.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=r6 and 40 or 0,mood=1})a.note(r6 and d(-7994)or d(-7995))
end
function a6.night()local q,b,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local x=r.m=='ride'and hB()local n
if od(r)and T.run(T.by.sleep_inn)then n=d(-7996)elseif x and x.kind=='car'then E.night('friend');n=d(-7997)
elseif b.things and b.things[7]then E.night('friend');n=d(-7998)else E.night('street');n=d(-7999)end
if b.dead then a.forget();s.home('dead');return end
r.q=L(r.q+2,6)if b.ill and b.ill.sev>=2 then n=d(-8000)end
a.save()a.note(n)end
function a6.service()
local b,x,c=a.st.hero,hB(),E.town()if not x then return end
local r=a.st.way
local aN=not r or od(r)local zL=x.tank or 20
if x.kind=='car'and(x.fuel or 0)<zL then
if not aN then return aO(d(-8001))end
if b.cash<5*Q then return aO(cn(d(-8002)))end
a.pay('hero',{c.id,'biz'},5*Q,'fuel');x.fuel=zL
elseif x.cond>=9 then return aO(d(-8003))elseif b.things and(b.things[9]or 0)>0 then b.things[9]=b.things[9]>1 and b.things[9]-1 or nil;x.cond=L(10,x.cond+4)
elseif not aN then return aO(d(-8004))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*Q
if b.cash<k then return aO(d(-8005)..a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair');x.cond=L(10,x.cond+4)end
a.note(d(-8006))end
function a6.onward()local r=a.st.way
if not r then return end
for C=1,40 do
if not a6.go(r.sp)or a.st.way~=r or r.ev or a.said or od(r)or iV(r,r.i+r.d)~=iV(r)then break end
end
end
local pd={}a.on('begin',function()pd={}end);a.on('load',function()pd={}end)local function cZ(ib)local q=a.st
local a0=q.hero.town
local o=pd[ib and 2 or 1]if o and o.from==a0 and o.st==q then return o end
o={from=a0,st=q,km={[a0]=0},prev={}}
local bS,bM=o.km,{}while true do
local ad
for z=1,#q.towns do if bS[z]and not bM[z]and(not ad or bS[z]<bS[ad])then ad=z end end
if not ad then break end
bM[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
if not ib or l[4]==1 then
local bV=l[1]==ad and l[2]or l[1]local v=bS[ad]+l[3]
if not bS[bV]or v<bS[bV]then bS[bV]=v;o.prev[bV]=l end
end
end
end
pd[ib and 2 or 1]=o
return o
end
local function xR(o,au)local F,ad={},au
while ad~=o.from do local l=o.prev[ad];table.insert(F,1,l);ad=l[1]==ad and l[2]or l[1]end
return F
end
local mn={{'bus','depot',{'1z7','1z7'},'bus',{'1z8','1z8'}},
{'train','station',{'1z9','1z9'},'train',{'1zA','1zA'}},{'ship','port',{'1zB','1zB'},'sea',{'1zC','1zC'}},{'air',nil,{'1zD','1zD'},'plane',{'1zE','1zE'}}}
local function q9(f,au)local q=a.st
local i,e=E.town(),q.towns[au]local bS,aG,dc,hd
if f==1 then
if a.year()<1928 or not(w.has(i,'bus')and w.has(e,'bus'))then return end
bS=cZ().km[au]if not bS then return end
aG,dc,hd=bS*2+20,bS*3,6
elseif f==2 then
bS=cZ(true).km[au]if not bS then return end
if not(w.has(i,'train')and w.has(e,'train'))then return 0,0,-1 end
aG,dc,hd=bS+30,bS*4,8
elseif f==3 then
if w.count(i,'port')==0 or w.count(e,'port')==0 then return end
bS=J.dist(i.cells[1],e.cells[1])*J.KM
aG,dc,hd=bS*3+40,bS*2,6
else
bS=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or bS<40 or w.pop(i)<1500 or w.pop(e)<1500 then return end
aG,dc,hd=bS//4+45,N(18*Q,bS*8),5
end
local k=a5(q.seed,q.day,i.id*32+au,f)%hd
local c6=f==2 and a.Trade.pass(i.id,au)
return c6 and 0 or a.Living.fare(a.px(N(3*Q,dc))),aG,f==2 and k+1 or k
end
a6.ticket=q9
local function FI(c,M)local dB=M and a.K.by[M]for j=1,#c.plots do
local g=c.plots[j]if dB and w.kindOf(g)==dB and w.isOpen(c,j)then
local D=w.ownerOf(g)
return D==2 and'hero'or{c.id,D==1 and'gov'or'biz'}end
end
return{c.id,'gov'}end
local function uz(au,aG,gP,z,iM,fU)local q,b=a.st,a.st.hero
local a0,oi=b.town,q.min
local a9,df,k=J.natOf(E.town()),nil,1
if fU then
for C,l in ipairs(fU)do
local bV=l[1]==b.town and l[2]or l[1]local qn=J.natOf(q.towns[bV])r4(bV,z)k=k+#l[5]-1
if qn~=a9 and kn(qn)then df=qn;break end
a9=qn
end
else
b.town=au;b.seen[au]=true
k=J.dist(q.towns[a0].cells[1],q.towns[au].cells[1])+1
if J.natOf(q.towns[au])~=a9 and kn(J.natOf(q.towns[au]))then df=J.natOf(q.towns[au])end
end
b.energy=N(0,b.energy-gP)E.fx({food=-(aG//40)})if oi+aG>a.DAY then
E.night('inn')if b.dead then a.forget();s.home('dead');return end
q.min=V(oi+aG-a.DAY,0,a.DAY-60)else q.min=oi+aG end
if df then return jC(df,b.town)end
qh()
if k>=3 then g0={st=q,m=iM,legs=fU,from=a0,to=b.town,n=k,at=1,step=(k+13)//14,t0=oi,t1=oi+aG,nat=J.natOf(q.towns[a0])}end
a.save()s.home('place')if b.prom then a.Secret.arrival()end
a.note(a.F(d(-674),w.name(E.town()),a.span(aG)))
end
function a6.travel(au,aG,gP,iM)if bv()or not cZ().km[au]or au==a.st.hero.town then return false end
uz(au,aG,gP or 0,iM or'bus',iM or'bus',xR(cZ(),au))return true
end
function a6.buy(f,au)local q,b=a.st,a.st.hero
if bv()then return end
local dc,aG,hd=q9(f,au)
if not dc or hd<=0 then return aO(d(-8015))end
local jt=q.min+aG>a.DAY
if jt and(f==4 or aG>a.DAY)then return aO(d(-672))end
if jt then dc=dc+4*Q end
if b.cash<dc then return aO(d(-8016))end
local gP=E.tire(V(aG//60,2,16))if b.energy<gP then return aO(d(-673))end
if f==4 and a.rnd(100)<=10 then
q.min=L(a.DAY-1,q.min+60)return aO(d(-8017))end
local bk=FI(E.town(),mn[f][2])if bk~='hero'then a.pay('hero',bk,dc,'fare')end
uz(au,aG,gP,mn[f][1],mn[f][4],f<=2 and xR(cZ(f==2),au)or nil)end
local function gD(au)local q,c=a.st,E.town()local hC=J.roadsOf(c.id)if#hC==0 then return false,d(-8018)end
if q.min>=900 then return false,d(-8019)end
local m=a.year()local ev=V((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+L(3,#hC)*10+E.q(5)*6,5,85)local l=a5(q.seed,q.day*16+q.min//60,c.id,911)
if l%100>=ev then return false,d(-8020),nil,ev end
local ae=au and au~=c.id and J.route(c.id,au,'foot')local bs=ae and ae.legs[1]or hC[l//100%#hC+1]
local j0=bs[1]==c.id and bs[2]or bs[1]return true,d(-8021)..w.name(q.towns[j0]),bs,ev
end
function a6.lift(au)local q,b=a.st,a.st.hero
if bv()then return end
local ac,C,bs=gD(au)if not ac then return end
local aG=bs[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aG>a.DAY then return aO(d(-672))end
uz(bs[1]==b.town and bs[2]or bs[1],aG,E.tire(N(1,bs[3]//10)),'cart','lorry',{bs})
end
local function C6(y,f)local q=a.st
if y.legs then
local ad,k=y.from,f-1
for C,l in ipairs(y.legs)do
local g=l[5]local xd=l[1]==ad
if k<=#g-1 then return xd and g[1+k]or g[#g-k]end
k=k-(#g-1);ad=xd and l[2]or l[1]end
return q.towns[y.to].cells[1]end
local bj,aE=J.xy(q.towns[y.from].cells[1])
local cU,cV=J.xy(q.towns[y.to].cells[1])local v=y.n-1
return J.idx((bj*(v-f+1)+cU*(f-1)+v//2)//v,(aE*(v-f+1)+cV*(f-1)+v//2)//v)end
local function dW()g0=nil
qh()s.home('place')end
function a6.tick()local y=g0
if not y then return end
y.at=y.at+y.step
if y.at>=y.n then dW()end
end
local function ip(y)if y.wait or y.hand then return end
local ac,l,u=pcall(function()return ctx:after(450,function()y.wait=nil
local av=s.stack[#s.stack]if g0~=y or not av or av[1]~='way'then return end
a6.tick();s.redraw()end)end)
if ac and l~=false and not u then y.wait=true else y.hand=true end
end
local function qy(t,f)local aJ=0
for m=100,410,f==3 and 22 or 40 do
aJ=aJ+1
for h=14+aJ*23%46,466,(f==3 or f==4)and 116 or 58 do
if f==2 then t:line(h,m,h-6,m+13)elseif f==3 then t:line(h,m,L(474,h+70),m)
elseif f==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
local function cH(F,n,fY)for C,O in ipairs(s.wrap(n,16,448))do if#F<fY then F[#F+1]=O end end
end
local Bp={{'1zM','1zM'},{'1zN','1zN'},{'1zO','1zO'},{'1zP','1zP'},
{'1zQ','1zQ'},{'1zR','1zR'},{'1zS','1zS'},
{'1zT','1zT'},{'1zU','1zU'},{'1zV','1zV'}}
local function jw(t)local q,b,r,y=a.st,a.st.hero,a.st.way,g0
local o=y and C6(y,L(y.at,y.n))or dt(r)P.big,P.center,P.pin=false,o,o
P.quick=true
local ac,b8=pcall(P.draw,t)P.quick=false
if not ac then error(b8,0)end
local x=not y and r.m=='ride'and hB()
local iM=y and y.m or x and(x.kind=='car'and'call'or'lorry')if iM then
for C,p in ipairs(P.cells or{})do
if p[3]==o then
local h,m,av=V(p[1],34,446),p[2],J.owner(o)and 46 or 22
s.paper(h-30,m-av,60,av+16);t:rect(h-30,m-av,60,av+16);t:rect(h-29,m-av+1,58,av+14)
P.pic(t,iM,h,m-2)end
end
end
if r and not y and iV(r)>1 then qy(t,iV(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)if y then
local br=(L(y.at,y.n)-1)*100//(y.n-1)local DA=(y.t0+(y.t1-y.t0)*br//100)//60%16+6
s.bold(16,436,w.name(q.towns[y.from])..' - '..w.name(q.towns[y.to]),20)
s.text(16,462,d(-8032)..string.format('%02d:00',DA),16)t:rect(16,486,448,16)if br>0 then s.fill(19,489,442*br//100,10)end
local f=y.m=='plane'and 5 or y.m=='sea'and 8 or 1
local n=G(Bp[f+br*(f==1 and 4 or 3)//101])local a9=J.nat(o)
if a9>0 and a9~=y.nat then n=a.F(d(-8033),J.natName(a9))end
local F={}cH(F,n,3)for k=1,#F do s.text(16,512+(k-1)*22,F[k],16)end
if y.hand then s.btn(8,600,464,44,d(-8034),a6.tick)else ip(y)end
s.btn(8,652,464,44,d(-8035),dW)return
end
local jY=x and x.kind=='car'local k=bi(r)s.bold(16,434,(x and uF(x)..': 'or d(-8036))..w.name(q.towns[r.to]),17)local n=d(-8037)..k..' · '..k*J.KM..d(-8038)
s.text(464-s.width(n,15),436,n,15)s.text(16,455,x and(jY and d(-8039)..' '..(x.fuel or 0)..'/'..(x.tank or 20)..' · 'or'')..d(-6029)..' '..x.cond..'/10'or d(-8040)..b.stock..' · '..(b.things and b.things[7]and d(-8041)or d(-8042)),15)
t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and vb:get(r.ev)local gg={}if u then
n=G(u[1])for f=1,2 do gg[f]={cn(G(u[f+1][1])),f}end
else
local a9=J.nat(g4(r)[5][r.i+r.d])local C,l5=zr(r)n=a.F(d(-8043),J.natName(a9))
..(kn(a9)and' '..d(-8044)or'')..(x and''or' '..l5)gg[1]={d(-8045),1}if not x then gg[2]={d(-8046),2}end
gg[#gg+1]={d(-8047),3}end
cH(F,n,#gg==2 and 6 or 4)for f=1,#F do s.text(16,479+(f-1)*20,F[f],16)end
for f,D in ipairs(gg)do s.btn(8,700-(#gg-f+1)*48,464,42,D[1],function()a6.answer(D[2])end)end
return
end
if a.said then cH(F,a.said,4)end
local dZ=g4(r)[5][r.i+r.d]if#F<3 then
cH(F,d(-8048)..BT(r)..'.',4)local i={}local kE=J.raw(dZ)if kE=='m'then i[#i+1]=d(-8049)elseif kE=='h'or kE=='H'then i[#i+1]=d(-8050)end
if kE=='f'or kE=='H'then i[#i+1]=d(-8051)end
if J.river(o,dZ)then i[#i+1]=d(-8052)end
i[#i+1]=d(-8053)if J.nat(dZ)~=J.nat(o)and r.pass~=dZ then i[#i+1]=d(-8054)end
if q.min>=840 then i[#i+1]=d(-8055)end
if J.owner(dZ)then i[#i+1]=w.name(q.towns[J.owner(dZ)])end
cH(F,d(-8056)..table.concat(i,', ')..'.',4)end
local B=r.job
if B then
local A=B[2]-r.road
cH(F,A>=0 and d(-8057)..a.span(A)..d(-8058)or d(-8059)..-A,4)
elseif r.ask then cH(F,d(-8060)..G(Bd[r.ask[3]])..'.',4)end
for f=1,#F do s.text(16,477+(f-1)*18,F[f],16)end
local fy=x and{3,1,2}or{1,2}local bl=x and 152 or 230
for p,f in ipairs(fy)do
local h=8+(p-1)*(bl+4)local aG,u,e4=jx(r,f)
s.round(h,552,bl,54);s.foot(h,552,bl,54)s.mid(h,bl,554,f==2 and d(-8061)or f==3 and d(-8062)or x and d(-8063)or d(-8064),17,true)s.mid(h,bl,573,a.span(aG)..d(-8065)..u,15)s.mid(h,bl,589,e4==0 and d(-8066)or e4<=4 and d(-8067)or e4<=10 and d(-8068)or d(-8069),15)
s.hit(h,552,bl,54,function()a6.go(f)end)end
local aB={{d(-8070),a6.rest},{d(-8071),a6.night}}if x then aB[3]={jY and(x.fuel or 0)<(x.tank or 20)and d(-8072)or d(-1523),a6.service}end
aB[#aB+1]={x and d(-8073)or d(-8074),a6.onward}
local dU=(468-#aB*4)//#aB
for f,e in ipairs(aB)do s.btn(8+(f-1)*(dU+4),614,dU,38,e[1],e[2])end
local iz=r.m=='ride'and not(x and x.cond>0 and(not jY or(x.fuel or 0)>0))local En=r.ask and 206 or 416
s.btn(8,658,En,40,od(r)and d(-8075)..w.name(E.town())or iz and d(-8076)or d(-8047),a6.stop)
if r.ask then s.btn(218,658,206,40,d(-8077)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
as.way=function()if bv()then return{{'img',0,jw}}end
return{{'h',d(-7728)},{'b',d(-1055),function()s.home('place')end}}
end
as.roadrules=function()return{{'h',d(-7728)},{'t',d(-8078)},{'t',d(-8079)},
{'t',d(-8080)},{'t',d(-8081)}}
end
as.trip=function(au)local q,b,c=a.st,a.st.hero,E.town()local ht=q.towns[au]local e={{'h',a.F(d(-8082),w.name(ht))}}if bv()then e[2]={'t',d(-8083)};return e end
if au==c.id then e[2]={'t',d(-8084)};return e end
local ae=J.route(c.id,au,'foot')local rf,bS,ad={},0,c.id
for C,l in ipairs(ae and ae.legs or{})do
ad=l[1]==ad and l[2]or l[1]bS=bS+l[3]if ad~=au then rf[#rf+1]=w.name(q.towns[ad])end
end
local a9=J.natOf(ht)e[#e+1]={'t',a.F(d(-8085),a.cap(w.class(ht)),w.pop(ht),J.natName(a9),bS)
..(#rf>0 and' '..a.F(d(-8086),table.concat(rf,', '))or'')..(a9~=J.natOf(c)and' '..d(-8087)..(kn(a9)and' '..d(-8088)or'')or'')}
e[#e+1]={'b',d(-8089),function()a6.start('foot',au)end,a.span(bS*15),not ae and d(-670)or nil}local x=hB()if x then e[#e+1]={'b',d(-8090)..uF(x),function()a6.start('ride',au)end,nil,not ae and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8091),d(-8092),d(-8093)},b3,function(f)b3=f end)if b3==1 then
local di
for f=1,4 do
local dc,aG,hd=q9(f,au)if dc then
di=true
if hd<0 then e[#e+1]={'b',d(-8094),nil,nil,d(-8095)}
else
local jt=q.min+aG>a.DAY
e[#e+1]={'b',G(mn[f][3])..' · '..(jt and d(-8096)or G(mn[f][5])),function()a6.buy(f,au)end,a.money(dc+(jt and 4*Q or 0)),hd==0 and d(-8097)or nil}e[#e+1]={'s',d(-8098)..a.span(aG)..(jt and d(-8099)or'')..(hd>0 and' · '..d(-8100)..hd or'')}
end
end
end
if not di then e[#e+1]={'t',d(-8101)}end
e[#e+1]={'s',d(-8102)}
e[#e+1]={'b',d(-8103),s.link('tickets')}elseif b3==2 then
if x then
local jY=x.kind=='car'e[#e+1]={'t',uF(x)..': '..d(-4047)..x.cond..'/10'..(jY and d(-8104)..(x.fuel or 0)..'/'..(x.tank or 20)or'')}
if jY and(x.fuel or 0)<(x.tank or 20)then e[#e+1]={'b',cn(d(-8105)),a6.service}elseif x.cond<9 then e[#e+1]={'b',d(-4049)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*Q),a6.service}end
else e[#e+1]={'t',d(-4055)}end
if as.cars then e[#e+1]={'b',d(-8106),s.link('cars')}end
else
local ac,dH,bs,ev=gD(au)e[#e+1]={'t',dH}if ev then e[#e+1]={'s',ev>=55 and d(-8107)or ev>=35 and d(-8108)or d(-8109)}end
if ac then e[#e+1]={'b',d(-8110)..w.name(q.towns[bs[1]==c.id and bs[2]or bs[1]]),function()a6.lift(au)end,a.span(bs[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8111),function()
if q.min+60>=a.DAY then return aO(d(-8019))end
q.min=q.min+60;b.energy=N(0,b.energy-3)end}end
return e
end
as.tickets=function()local q,c=a.st,E.town()
local e={{'h',d(-8112)}}local ca={}for z=1,#q.towns do
if z~=c.id then
local ar,nJ,mu
for f=1,4 do
local dc,aG,hd=q9(f,z)if dc and hd>=0 and(not ar or dc<ar)then ar,nJ,mu=dc,f,aG end
end
if ar then ca[#ca+1]={z,ar,nJ,mu}end
end
end
table.sort(ca,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#ca==0 then e[2]={'t',d(-8113)}end
for C,l in ipairs(ca)do
local p=q.towns[l[1]]e[#e+1]={'b',w.name(p),function()b3=1
s.back()local av=s.stack[#s.stack]if av[1]=='trip'then av[2]=l[1]else s.go('trip',l[1])end
end,d(-830)..a.money(l[2])}e[#e+1]={'s',G(mn[l[3]][3])..' · ~'..a.span(l[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
local ab=s.home
function s.home(ah,cv)if bv()and not s.bare[ah or'town']then ah,cv='way',nil end
return ab(ah,cv)end
local cA=a.Day.live
function a.Day.live(k,jA)if g0 then if g0.st==a.st then return dW()end g0=nil end
if bv()then return a6.night()end
return cA(k,jA)end
a.on('begin',function()g0=nil;if a.st then a.st.way=nil end end)end
do
local a=Sim
local d,s,w,E,af,_,am,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local nE={}a.Ties=nE
local function G(x)if type(x)=='table'then return d(x[1],x[2])end return x end
local function ai(k)return a.rnd(k)end
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1320,48,48,nil)local function k7()
local q=a.st
local c=q.ties
if not c then c={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=c end
return c
end
local function gm(f)for C,g in ipairs(W().pp)do if g.lt==f then return g end end end
local function f8(h)return h and not h.st and h end
local function ph(h)return a.year()-h.by end
local function bP(h)return ak:get(1)[h.p or h.k][h.r]end
local function cD(bB,g,h)local i,e=_.pairs(g);a.Press.note('life',bB,0,i,e,h)end
local function be(h,bB)local hv=h.hist;hv[#hv+1]={a.year(),bB[1],bB[2]};if#hv>6 then table.remove(hv,1)end end
local function q4(c,dB)local l,k,bE=ai(100000),0,0
for j=1,#c.plots do
if w.isOpen(c,j)then
local f,g=w.at(c,j)if dB=='home'and f.cap>0 and w.numOf(g)>0 or dB=='work'and f.jobs>0 or dB:find(' '..f.id..' ',1,true)then
k=k+1
if a.hash(l,k)%k==0 then bE=j end
end
end
end
return bE
end
local function S(g,jX)local r=q4(a.st.towns[g.town],ak:get(48)[jX]or'work');if r>0 then g.work=r end end
local function eo(i,ic,D0,jX)local c=E.town()local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=c.id,rel=ic,met=Y(),last=Y(),lent=0,home=q4(c,'home'),work=q4(c,'work'),lt=D0}
S(g,jX)return _.add(g,true)end
local function mB(g)local lP=W().pp;for j=#lP,1,-1 do if lP[j]==g then table.remove(lP,j)end end end
local function eE()local c=E.town()for j=1,#c.plots do
local g=c.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then return j,af.list[g&63]end
end
end
local function yp()local b=W();return b.home and b.home.own and b.home.town==b.town and b.home.plot end
local dD=E.boss
local function mt(dz,dQ)return N(dQ,L(W().cash//Q*dz//100,50000))*Q end
local nN=a.People.cases
local function aO(x,i,n,f)
local gO=G(x)if gO:find('{',1,true)then
local ah=_.name(i)local t,bk=nN(ah:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or G(A)or''gO=gO:gsub('{(%a)}',{n=ah,g=t,v=bk,m=A,s=a.money(n or 0),k=tostring(f or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return a.Story.sums((gO:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')))end
local function aX(p,u)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if u then k=k-((p[6]or 0)>0 and u.h//p[6]or 0)+((p[7]or 0)>0 and u.d//p[7]or 0)-(p[8]or 0)*u.r end
return V(k,5,92)end
local function cQ(ah,i)local b=W()return ah=='world'and'world'or ah=='boss'and dD()or{ah=='pal'and i.c or b.town,ah=='pal'and'folk'or ah=='boss'and'biz'or ah}end
local function bR(bk,k)if bk~='world'and a.st.towns[bk[1]][bk[2]]<k then if bk[2]=='folk'then bk='world'else k=N(0,a.st.towns[bk[1]][bk[2]])end end
if k>0 then a.pay(bk,'hero',k,'tie')end
return k
end
local function q6(D,i)if D.n then return D.n*Q end
if D.b then return mt(D.b[1],D.b[2])end
if D.wk then local C,aA=dD();return(aA or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
local function dv(k)return a.F(d(-256),a.money(k))end
local function bw(k)a.Self.fame(W().town,k)end
local function xq(u,k)u.h=V(u.h+k,0,100);return k<0 and d(-8560)or d(-8561)end
local function cN(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)
if k>0 then g.last=Y()end
return k>=8 and d(-8562)or k<=-8 and d(-8563)or nil
end
local pm,yz,pN,pO
local function dM(D,i,n0)local b,c,q=W(),k7(),a.st
local u,y,A,o,r=f8(c.e),c.f,q.mon,q.civ,D.w
local n=q6(D,i)if D.pay and b.cash<n then a.note(dv(n));return false end
local h=(not D.q or ai(100)<=aX(D.q,u))and(not D.ch or ai(100)<=D.ch)and(not D.dn or u and u.d>=D.dn)and(not r or r=='dirty'and(b.traits and b.traits.record and ai(3)==1 or q.law and q.law.cs[1])
or r=='sound'and eE()and w.condOf(E.town().plots[eE()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and b.cash>=n)and D or D.no or{}if h~=D then n=q6(h,i)end
local F,f,g,B={},nil,i.lt and gm(i.lt),b.job
local function aa(x)if x then F[#F+1]=x end end
if h.act then
local l,aL=nE.act(h.act,h,i,n,u,y,g)if l==false then a.note(aL);return false end
if math.type(l)=='integer'then n=l else aa(l)end
end
if h.pay then a.pay('hero',cQ(h.pay,i),n,'tie')end
if h.lose then n=L(n,b.cash);if n>0 then a.pay('hero',cQ(h.lose,i),n,'tie')end end
if h.get then n=bR(cQ(h.get,i),n)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and B then local C,aA=dD();B.plus=(B.plus or 0)-aA*h.cut//100 end
if h.deal and eE()then c.deal={b.town,h.deal[1],Y()+h.deal[2]*7}end
local j=h.burn and(eE()or yp())if j then local l0=E.town();l0.plots[j]=w.setCond(l0.plots[j],N(1,w.condOf(l0.plots[j])-3));w.touch(l0)end
j=h.case
if j then a.Law.open(b.town,j[1],j[2]*Q,j[3],j[4])end
j=h.hurt
if j then a.Body.hurt(j[1]=='any'and({'ribs','arm','head'})[ai(3)]or j[1],j[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=V(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=L(100,(o.susp or 0)+h.susp)end
j=h.kid and q.fam and q.fam.kids[i.k or 1]if j then j.bond=V((j.bond or 50)+h.kid,0,100)end
for C,p in ipairs(h.mate and b.pp or{})do if p.mate then p.love=V((p.love or 50)+h.mate,0,100)end end
if h.jail and b.jail then b.jail.left=N(2,b.jail.left*(100-h.jail)//100)end
if u and h.dirt then f=h.dirt+(h.dr and ai(h.dr)or 0);u.d=V(u.d+f,0,100)end
if u and h.rank then u.r=V(u.r+h.rank,1,4)end
if h.up and y and y.r<4 then y.r=y.r+1;i.m=bP(y);be(y,i.m)end
if h.later then c.fn=Y()+h.later+ai(200)end
if h.wait then c.en=Y()+h.wait+ai(150)end
local x=h.xs and h.xs[ai(#h.xs)]or h.x
if x then table.insert(F,1,aO(x,i,n,f))end
aa(h.make and pm('e',i,h.make))
aa(h.met and pm('f',i,h.met))if h.pal then
c.en=Y()+300+ai(200)local p=eo(i,35)if p then aa(a.F(d(-8564),_.name(p)))end
end
x=h.hate and u and xq(u,h.hate)aa(n0 and x)aa(h.cl and g and i.lt=='f'and cN(g,h.cl))
return F[1]and table.concat(F,' ')or d(-3338)end
local function ll(h,g)return{f=h.f,n=h.n,s=h.s,age=ph(h),c=g and g.town or W().town,lt=h.p and'e'or'f'}end
function pm(f,i,A,gi)local c,az,du,v=k7(),gm(f),f=='e',Y()
if az then az.lt=nil end
local bg=du and i.lt=='f'and V(E.age()-4+ai(9),17,60)or i.age
local jX=du and A[2+ai(#A-2)]or({'doc','bar','sea','stage'})[ai(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-bg,r=gi or 1,b=v,hist={},used={}}c[f]=h
if du then h.p,h.h,h.d,h.why,h.nx=jX,A[1],0,A[2],v+150+ai(120)
else h.k,c.fn=jX,v+170+ai(150);be(h,{'25r','25r'})end
local g=eo({f=i.f,n=i.n,s=i.s,age=bg},du and 15 or A,f,jX)i.lt,i.c=f,g.town
cD(du and{'25s','25s'}or{'25t','25t'},g)
return du and d(-8568)or d(-8569)end
function yz(j3,g)
local c=k7()local u=c.e
u.h=0;pN(j3 and'kin'or'peace');c.ea=Y()+200
E.fx({mood=20})if g then
g.rel,g.last=N(g.rel,50),Y()cD(j3 and{'25w','25w'}or{'25x','25x'},g)
end
return d(-8572)end
function pN(q)local c=k7()c.e.st,c.en=q,Y()+1500+ai(1200)if q=='dead'or q=='shot'then c.e.over=a.year();local g=gm('e');if g then mB(g)end end
end
function pO()local c=k7()local y,g=c.f,gm('f')y.st,y.over,c.fn='dead',a.year(),Y()+1100+ai(700)be(y,{'25z','25z'})if g then cD({'25+','25+'},g);mB(g)end
end
function nE.act(aD,h,i,n,u,y,g)
local b,c=W(),k7()local v,gw=Y(),a.st.law and a.st.law.cs[1]if aD=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ai(12),i.s%16+1,V(E.age()-2+ai(6),18,50),nil
elseif aD=='peace'or aD=='kin'then return u and yz(aD=='kin',g)or nil
elseif aD=='ally'then
local bA=c.e
if bA.p=='law'and gw then gw.days,gw.fine=N(3,gw.days//2),gw.fine//2;return G(h.t1)end
if bA.p=='trade'and eE()then c.deal={b.town,130,v+84};return G(h.t2)end
if bA.p=='power'then bw(14);b.hasRec=true;return G(h.t3)end
return aO(h.t4,i,bR(cQ('folk',i),(15*bA.r+ai(20))*Q))
elseif aD=='shoot'and u then
if ai(100)<=V(aX({30,3,3,6,3}),20,80)then
if g then cD({'25-','25-'},g)end
pN('shot')if ai(100)<=45 then a.Law.open(b.town,'murder',300*Q,90,14);return G(h.t1)end
return G(h.t2)end
if ai(100)<=35 then a.Body.kill('luck',h.t3);return d(-8576)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..xq(u,-60)elseif(aD=='jail4'or aD=='jail3')and u then
local s_=aD=='jail4'u.d,u.r,u.away=0,s_ and 1 or N(1,u.r-2),v+(s_ and 1344 or 1008)
if g then cD(s_ and{'261','261'}or{'262','262'},g);g.work=0 end
elseif aD=='quiet'and u then u.quiet=v+672
elseif aD=='heir'then c.eh={c.e.p,v+500+ai(900),c.e.s}
elseif aD=='me'then y.me,y.md=(y.me or 0)+n,v+540
elseif aD=='paid'then y.me,y.md=nil,nil
elseif aD=='year'then y.md=v+336
elseif aD=='back'or aD=='come'then
y.st,y.did,c.fn=nil,nil,v+120
if g then
g.rel=aD=='come'and 58 or 40
if aD=='come'then g.town,g.home=b.town,q4(E.town(),'home');S(g,y.k)end
end
elseif aD=='gone'then pO()elseif aD=='near'then eo(i,60)elseif aD=='loan'then
if y.me then return false,d(-8579)end
if g.rel<30 then return false,d(-8580)end
local k=bR(cQ('pal',i),({40,120,350,900})[y.r]*Q)y.me,y.md=k,v+336
return k
elseif aD=='fav'then
if g.rel<40 then return false,d(-8581)end
if v-(y.fav or-999)<180 then return false,d(-8582)end
local s3,l,f=ak:get(46)[y.k],y.r,y.k
local fH=b.fame and b.fame[b.town]or 0
local aj=f=='doc'and b.health>=90 and 3 or f=='bar'and(not gw and 3 or gw.helped and 4)or f=='stage'and fH>=75 and 3
if aj then return false,G(s3[aj])end
y.fav=v
if f=='doc'then E.fx({health=8+l*5});if l>=3 then b.inj=nil end
elseif f=='bar'then gw.helped,gw.fine,gw.days=1,gw.fine*(9-l)//10,N(1,gw.days*(9-l)//10)elseif f=='sea'then return aO(s3[2],i,bR(cQ('folk',i),12*l*l*(50+ai(100)*10//7)//100*Q))else bw(2+l*2)end
return G(s3[2])end
end
local function bc(i)return ak:get(i.key)end
local D,n0={},nil
for j=1,3 do
D[j]={function(i)local p=bc(i).o[j]local n=aO(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not n:find(d(-5995),1,true)then n=n..d(-5996)end
return n
end,function(i)n0=i.key<28;local l=dM(bc(i).o[j],i,n0);local h=l and k7()[n0 and'e'or'f'];if h and h.hist then h.last=i.key end;return l end,
can=function(i)local p=bc(i).o[j];local n=p.pay and q6(p,i);if n and W().cash<n then return dv(n)end end}end
local el={t=function(i)return G(bc(i).t)end,x=function(i)return aO(bc(i).x,i)end,o=D,who=function(i)local g=i.lt and gm(i.lt);return g and g.n==i.n and g.s==i.s and g or i end}
am.def('tie3',el)am.def('tie2',setmetatable({o={D[1],D[2]}},{__index=el}))local function aM(I,i)i.key=I;return am.push('tie'..#ak:get(I).o,i)end
nE.push=aM
local function aa(aF,h,z,k,av)if z~=h.last and(h.used[z]or 0)<av then for C=1,k do aF[#aF+1]=z end end end
local function EN(u,b)local aF,j,f={},eE()aa(aF,u,10,1,3)if b.mayor then aa(aF,u,19,3,3)elseif b.job then aa(aF,u,11,1,3)end
local ab=j or yp()if u.p=='law'then aa(aF,u,13,2,3);if u.r>=2 then aa(aF,u,12,3,3)end
elseif u.p=='trade'then if j then if f.cat=='trade'then aa(aF,u,14,3,3)end;aa(aF,u,15,2,3)elseif b.job and not b.mayor and u.r>=3 then aa(aF,u,16,3,3)end
elseif u.p=='power'then if ab then aa(aF,u,17,3,3)end
else aa(aF,u,20,3,3);if ab and u.h>=55 then aa(aF,u,21,2,3)end end
return aF
end
local function GN(c,b)local u,g,v=c.e,gm('e'),Y()if c.eh and v>=c.eh[2]and not f8(u)then
local h=c.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=b.town}
c.eh=nil
pm('e',i,{45,'blood',h[1]},2)i.m=bP(c.e)return aM(9,i)end
if not f8(u)then
if u and u.st~='dead'and u.st~='shot'and g and v>=(c.ea or 0)and ai(4)==1 then c.ea=v+700+ai(500);return aM(25,ll(u,g))end
local bg=E.age()if v<c.en or bg<18 or bg>=68 then return end
local aF={4,5,6}if b.job and(b.job.wn or 0)>=6 then aF[4],aF[5]=3,3 end
if eE()then aF[#aF+1]=7;aF[#aF+1]=7 end
for C,p in ipairs(b.pp)do if p.mate then aF[#aF+1]=8 end end
if aM(a.Self.choose(aF,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=V(bg-4+ai(9),17,60),c=b.town})then c.en=v+260+ai(200)end
return
end
if not g then g=eo(u,15,'e',u.p);g.age=ph(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=ll(u,g)local d5=a.st.civ and a.st.civ.camp
if d5 and d5.c==b.town and u.p=='power'and u.voted~=d5.day then u.voted=d5.day;return aM(18,i)end
if u.news then u.news=nil;i.m=bP(u);return aM(9,i)end
if v<u.nx or J.natOf(a.st.towns[g.town])~=J.natOf(E.town())then return end
u.nx=v+280+ai(220)-u.h
local mE=a.st.fam
for j,eb in ipairs(mE and not u.kin and mE.kids or{})do
if a.Family.kidAge(eb)>=19 and not eb.away and ai(3)==1 then u.kin=1;i.m,i.k=(_.pairs({f=eb.f,n=eb.n,s=1})),j;return aM(24,i)end
end
if u.h<=18 then return aM(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aM(26,i)end
if u.weak then u.weak=nil;i.v=mt(8,12);i.m=i.v;return aM(22,i)end
local aF=EN(u,b)if not aF[1]then u.used={};u.nx=v+700+ai(400);return aM(u.h>=50 and 26 or 23,i)end
local f=a.Self.choose(aF,'en')u.used[f]=(u.used[f]or 0)+1
be(u,ak:get(f).t)i.v=(f==13 or f==17)and mt(3,8)or f==15 and mt(5,20)or nil
i.m=i.v
return aM(f,i)end
local function GQ(c,b)local y,g,v=c.f,gm('f'),Y()if c.fl then local i=c.fl;c.fl=nil;return aM(44,i)end
if y and not y.st and not g then pO()end
if not y or y.st=='dead'then
local bg=E.age()if v>=c.fn and bg>=17 and bg<(y and 45 or 62)and aM(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=V(bg-3+ai(5),16,70),c=b.town})then c.fn=v+200 end
return
end
if not g then return end
y.cl=g.rel
local i,I=ll(y,g),nil
if y.st then
if v>=c.fn and(y.far or 0)<3 then y.far,c.fn,i.v,i.m=(y.far or 0)+1,v+1500,20*Q,20*Q;return aM(40,i)end
return
end
if g.rel>=35 and v-(y.aid or-999)>420 then
if b.cash<8*Q and not y.me then I=36;i.v=(10+10*y.r)*Q;i.m=i.v
elseif b.health<35 and g.town==b.town then I=37 end
if I then y.aid=v;be(y,ak:get(I).t);return aM(I,i)end
end
if y.me and v>=(y.md or 0)then y.md,i.v,i.m=v+200,y.me,y.me;return aM(39,i)end
if v<c.fn or g.town~=b.town then return end
y.told=(y.told or 0)+1
c.fn=v+200+ai(240)+L(y.told,18)*24
local aF={}if y.r<4 then aa(aF,y,32,3,2)end
for C,p in ipairs(b.pp)do if(p.mate or 0)>=2 and v-y.b>1400 then aa(aF,y,33,1,1)end end
for j,eb in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(eb)<12 then aa(aF,y,34,4,1);i.k=i.k or j end end
if f8(c.e)and c.e.h>=30 then aa(aF,y,38,3,1)end
if E.age()>=58 then aa(aF,y,41,4,2)end
I=aF[1]and aF[ai(#aF)]if I and aM(I,i)then y.used[I]=(y.used[I]or 0)+1;be(y,ak:get(I).t)end
end
a.on('week',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.army or q.way or am.waiting()>0 then return end
local c=k7()c.pf,c.pn,c.pm=b.sex==2,b.n,b.name
local y,g=f8(c.f),gm('f')if not b.jail then if not GN(c,b)then GQ(c,b)end
elseif y and g and g.rel>=25 and(y.jail or-999)<q.day-300 and ai(3)==1 then y.jail=q.day;be(y,ak:get(35).t);aM(35,ll(y,g))end
end)a.on('year',function()local q=a.st
local b,c=q.hero,q.ties
if not b or b.dead or not c then return end
for C,f in ipairs{'e','f'}do
local h,g=c[f],gm(f)if h and h.st~='dead'and h.st~='shot'then
local i,du=ph(h),f=='e'if g then g.age=i end
local eD=ll(h,g)
if not g and(du or not h.st)or i>57 and ai(1000)<=(i-56)*(du and 13 or 11)then
if du then
local C5=not h.st
if g then cD({'267','267'},g)end
pN('dead')if C5 then eD.m=bP(h);aM(27,eD)end
elseif not h.st and g and g.town==b.town and g.rel>=45 and not b.jail and aM(42,eD)then
else
local cf=h.st
pO()if not cf then aM(43,eD)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ai(100)<=(du and 30 or 16)then
h.r=h.r+1
if du and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
be(h,bP(h))if g then S(g,h.p or h.k);cD({'268','268'},g,bP(h))end
elseif h.r>1 and ai(100)<=(du and 12 or 7)then h.r=h.r-1;if du then h.weak=1 else be(h,{'269','269'})end end
if du then h.h=N(0,h.h-1)elseif g then
if g.rel>12 and g.rel<28 then cD({'26A','26A'},g)end
if g.rel<=12 then
h.st,c.fn='lost',q.day+1000+ai(1200)be(h,{'26B','26B'})cD({'26C','26C'},g)end
end
end
end
end
end)a.on('begin',function()local q=a.st
local c,b=q and q.ties,q and q.hero
if not c or not b or c.d0==b.day0 then return end
local y,je,kJ=f8(c.f),gm('f'),gm('e')if je then je.lt=nil end
if kJ then kJ.lt=nil end
if y and(y.cl or 0)>=35 then c.fl={f=y.f,n=y.n,s=y.s,age=ph(y),c=b.town,m=c.pm and c.pm:match('^%S+')or(_.pairs({f=c.pf,n=c.pn or 1,s=1})),v=mt(5,60)}end
c.d0,c.f,c.e,c.eh,c.fn,c.en=b.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end)local jH=w.yield
function w.yield(c,j)local m=jH(c,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==c.id and q.day<v[3]and c.plots[j]>>16&3==2 and af.list[c.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
local EL=a.Law.open
function a.Law.open(...)local ax=EL(...)local c=a.st.ties
local u,y=c and f8(c.e),c and f8(c.f)local kJ,je=u and gm('e'),y and gm('f')local k=(kJ and u.p=='law'and u.r>=3 and 125 or 100)*(je and y.k=='bar'and y.r>=2 and je.rel>=35 and 96-y.r*3 or 100)//100
if k~=100 and not ax.tie then
ax.tie,ax.days,ax.fine=1,ax.days*k//100,ax.fine*k//100
cD(k>100 and{'26D','26D'}or{'26E','26E'},k>100 and kJ or je)
end
return ax
end
local function da(h,g)local o,v=g and g.rel or 0,Y()local b=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or b>=75 and 7 or b>=45 and 8 or b>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
local function j_(f,j,i,al)local b,q=W(),a.st
local h=q.ties[f]local D=ak:get(f=='e'and 28 or 45)[j]if al>0 then a.pay('hero',{b.town,'folk'},al,'tie')end
local l=dM(D,i,f=='e')if not l then return end
q.min,h.did=q.min+120,q.day
a.note(l)a.Press.note('life',f=='e'and{'26F','26F'}or{'26G','26G'},0,D[1]or ak:get(46)[h.k][1])
if b.dead then a.forget();s.home('dead')end
end
local function ys(f)local du,c,b,v=f=='e',a.st.ties,W(),Y()local h=c and c[f]local e={{'h',du and d(-8593)or d(-2493)}}if not h then e[2]={'t',du and d(-8594)or d(-8595)};return e end
local g=gm(f)local p,i,o=g or ll(h),ll(h,g),nil
e[2]={'img',104,function(t,ba,a7)a.Face.who(t,ba,a7,0.85,p)s.bold(ba+104,a7+6,_.name(p),20)s.text(ba+104,a7+34,a.cap(G(bP(h)))..', '..(h.over or a.year())-h.by..d(-8596),17)s.text(ba+104,a7+58,da(h,g),16)
end}if du then
if not h.st then e[3]={'bar',d(-8597),h.h};e[4]={'bar',d(-8598),h.d}end
e[#e+1]={'t',aO(ak:get(2)[h.why],i)}elseif g then
o=w.name(a.st.towns[g.town])e[3]={'s',d(-8599)..o..(g.wed and d(-8600)..g.wed or'')}
e[4]={'bar',d(-8601),g.rel}end
for k=#h.hist,N(1,#h.hist-2),-1 do local l=h.hist[k];e[#e+1]={'s',l[1]..'  '..d(l[2],l[3])}end
if h.st or not g then
if not du then e[#e+1]={'t',h.st=='dead'and d(-8602)
or d(-8603)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-8604),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',du and d(-8605)or h.me and d(-8606)..a.money(h.me)or''}local dT=(du and 28 or 14)-v+(h.did or-99)local aj=dT>0 and a.F(d(-8607),dT)
or b.jail and d(-8608)or(b.army or a.st.way)and d(-8609)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(du and 28 or 45))do
if du or j<6 or h.me then
local al=du and(D.cost and mt(2,12)*h.r or 0)or q6(D,i)local k=D.q and aX(D.q,h)or 100
local fT=D.here and g.town~=b.town and a.F(d(-8610),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()j_(f,j,i,du and al or 0)end,du and(al>0 and a.money(al)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or fT and d(-8611)or j==4 and d(-8612)..a.money(({40,120,350,900})[h.r]*Q)..d(-8613)
or D.pay and a.money(al)or d(-8614),du and h.d<(D.need or 0)and a.F(d(-8615),D.need)or fT or aj or(du or D.pay)and al>b.cash and dv(al)or nil}end
end
return e
end
as.foe=function()return ys('e')end
as.friend=function()return ys('f')end
s.dealsMore[#s.dealsMore+1]={{'0cz','0cz'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'26H','26H'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=function(e,g)
local c=a.st.ties
local h=g.lt and c and c[g.lt]if not h then return end
e[#e+1]={'s',a.cap(G(bP(h)))..' · '..da(h,g)}e[#e+1]={'b',g.lt=='e'and d(-8616)or d(-8617),function()s.go(g.lt=='e'and'foe'or'friend')end}
end
function nE.words()local q=a.st
local c=q and q.ties
if not c then return nil end
local R,ds,y,u,je,kJ={},a.ru,f8(c.f),c.e,gm('f'),gm('e')local r={y and je and je.rel>=55 and{'26g','26g'},
u and kJ and(u.st and{'26h','26h'}or{'26i','26i'})}
for j=1,2 do
if r[j]then
local bB={}bB[1]=aO(r[j],j==1 and je or kJ);bB[2]=bB[1]R[#R+1]=bB
end
end
return R[1]and R or nil
end
end

end}
