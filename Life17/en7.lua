local K=L17
do
local b=K.V
local A,N,H,W,aM=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local e,am=b.L,b.roll
local F,T,cv,cu,ad=b.World,b.Civic,b.Know,b.Hero,b.Items
local function aa(w)return e(w[1],w[2])end
local bh,dw=6,6
local ax=bh*dw
local r={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=r
local aO={}local function aK()return b.elapsed or 0 end
local function bV()aO={};b.dirty=true end
r.touch=bV
local b6={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local cV={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad'}},{'homes',{false,'Housing'},24,5,{false,'new flats'}},{21,{false,'Market hall'},18,4,{false,'trade under a roof'}},
{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},
{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},{12,{false,'Museum'},-4,4,{false,'a place to go'}},
{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'new flats'}},{'bc',{false,'Business centre'},40,2,{false,'offices and an exchange'},1925},
{13,{false,'Plant'},34,1,{false,'jobs and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}r.MUN=cV
local bD={}
for E,Q in ipairs(cV)do bD[tostring(Q[1])]=Q end
r.MKEY=bD
function r.effect(d,Q)local p=b.Politics.big(d,Q[3])return aa(Q[5])..' · '..(p>0 and'+'or'')..b.Purse.short(p)..e(false,'/wk')end
local b7={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function r.districts(i)return i.ghost and 1 or aM(i.class or 1,1,4)end
r.LAND=b7
local function bx(d)local v=r.own[d];if not v then v={};r.own[d]=v end;return v end
local function c9(l)local U,ao={},l-1
local cx,s,v=A(ao/ax)*ax,ao%ax%bh,A(ao%ax/bh)
for dH=-1,1 do for bH=-1,1 do
local m,q=s+bH,v+dH
if(bH~=0 or dH~=0)and m>=0 and m<bh and q>=0 and q<dw then U[#U+1]=cx+q*bh+m+1 end
end end
return U
end
function r.plan(d)local s=aO[d]local cm=b.Past and A(b.Past.ruinLevel(d)/10)*10 or 0
if s and s.y==b.year and s.z==cm then return s end
local i=F.Cities()[d]local p=r.districts(i)*ax
s={y=b.year,n=p,z=cm,shown={},at={}}aO[d]=s
local V=bx(d)local c4=b.Works and b.Works.gone[d]or{}local function b3(f,c3,M)local bO=c3 and ax or p
local u=am(d*131+M,811,bO)
for L=0,bO-1 do
local l=(u+L*7-1)%bO+1
if bO%7==0 then l=(u+L-1)%bO+1 end
if not s[l]and not V[l]then s[l]=f;if f.k then s.at[f.k..':'..f.u]=l end;return l end
end
end
if not i.ghost then
b3({t='hall'},true,1);if not c4['church:1']then b3({t='church'},true,2)end
if i.class>=2 then b3({t='bank'},true,3);if not c4['park:1']then b3({t='park'},true,4)end;b3({t='club'},true,5)end
end
local cB=A(p*(i.class==1 and 0.42 or 0.5))local dd=0
local bk={}for g=1,23 do local h=i.services and i.services[g]or i.business and i.business[g];if h then bk[g]=h.open-(b.Works and not T.private(g)and select(2,b.Works.gains(d,g))or 0)end end
for D=1,24 do
for g=1,23 do
local h=i.services and i.services[g]or i.business and i.business[g]local bO=g==19 and 24 or g==20 and 12 or 5
if h and not h.built and D<=h.count and D<=bO and(D==1 or dd<cB)then
local a1=false
local d7=c4[g..':'..D]local dU=not d7 and bk[g]>0
if dU then bk[g]=bk[g]-1 end
for E,n in ipairs(b.Biz and b.Biz.firms or{})do if n.cid==d and n.acqK==g and n.acqU==D then a1=true end end
if not a1 and(D==1 and g<=12 or am(d*17+g*100+D,816,100)>cm*0.7)then
s.shown[g]=(s.shown[g]or 0)+1
if d7~='x'then b3({t='obj',k=g,u=D,open=dU},D==1 and g~=13,g*100+D)end
dd=dd+1
end
end
end
end
local e2=i.d and i.d.poor and i.d.pop and i.d.poor/H(1,i.d.pop)or 0.3
local aX={};for C=1,p/ax do aX[C]=b.Ward and b.Ward.shift(d,C)or 0 end
for l=1,p do
if not s[l]then
local j=am(d*977+l,812,100)local o=i.class==1 and 46 or 62
if i.ghost then s[l]={t=j<50 and'ruin'or'wood'}
elseif cm>0 and am(d*29+l,817,100)<=cm*0.8 then s[l]={t='ruin'}elseif j<=o then s[l]={t='house',c=aM(10-am(d*13+l,813,6)-W(e2*4)+am(d+l*3,814,3)+aX[A((l-1)/ax)+1],1,10)}elseif j<=o+12 then s[l]={t='wood'}elseif j<=o+24 then s[l]={t='free'}
elseif j<=o+34 then s[l]={t='field'}else s[l]={t='ruin'}end
end
end
for l,f in pairs(V)do if l<=p then s[l]=f.k=='alt'and{t=f.tt,c=f.cc}or{t='own',o=f}end end
return s
end
local function e7(d,n)if(n.acqK or 0)<=0 then return nil end
local V,g,as=bx(d),n.acqK,nil
for l,f in pairs(V)do if f.f==n.id then if f.k~='firm'then return nil end;as=l end end
local fe=as and V[as]if as then V[as]=nil end
n.acqK=0;aO[d]=nil
local af=r.plan(d)n.acqK=g;if as then V[as]=fe end
aO[d]=nil
for l=1,af.n do local f=af[l];if f.t=='obj'and f.k==g and f.u==n.acqU then return l,as end end
end
function r.settle(d)local V,dz=bx(d),{}local i=F.Cities()[d]if not i or i.ghost then return end
for E,n in ipairs(b.Biz and b.Biz.firms or{})do
if n.cid==d and not n.at and(n.acqK or 0)>0 then
n.at=true
local l,bv=e7(d,n)if l and l~=bv then if bv then V[bv]=nil end;V[l]={k='firm',f=n.id};bV()end
end
end
local af=r.plan(d)local cc=false
local function cN(_,f)for E,bB in ipairs({'free','field','wood','ruin','house'})do
for E,l in ipairs(_)do
if af[l]and af[l].t==bB and not V[l]then V[l]=f;cc=true;af[l]={t='own',o=f};return l end
end
end
end
local cw
local function cW()if not cw then cw={};local u=am(d,815,af.n);for L=0,af.n-1 do cw[L+1]=(u+L*5-1)%af.n+1 end end
return cw
end
for E,n in ipairs(b.Biz and b.Biz.firms or{})do
if n.cid==d then
dz[n.id]=true
local as,cp=nil,0
for l,f in pairs(V)do if f.f==n.id then if f.k=='firm'then as=l elseif f.k=='shop'and not f.w then cp=cp+1 end end end
local j=not as and b.Block.want;if j and j[1]==d and V[j[2]]and V[j[2]].k=='lot'and not V[j[2]].b then as=j[2];V[as]={k='firm',f=n.id};b.Block.want=nil;cc=true end
if not as then as=cN(cW(),{k='firm',f=n.id})end
if as and not b.Biz.retail(n)and not n.illegal then
while cp<(n.ext or n.level or 1)-(n.ext and 0 or 1)do
local _=c9(as)for l,f in pairs(V)do if f.f==n.id and f.k=='shop'then for E,L in ipairs(c9(l))do _[#_+1]=L end end end
if not(cN(_,{k='shop',f=n.id})or cN(cW(),{k='shop',f=n.id}))then break end
cp=cp+1
end
end
end
end
local b0,bB=0,#ad.props(d)for l,f in pairs(V)do
if f.f and not dz[f.f]then V[l]=nil;cc=true
elseif f.k=='home'and not f.w then
if b0<bB then b0=b0+1 else V[l]=nil;cc=true end
end
end
while b0<bB and cN(cW(),{k='home'})do b0=b0+1 end
if cc then bV()end
end
function r.rank(d,g,D)local p=D
for M,w in pairs(b.Works and b.Works.gone[d]or{})do local m,q=M:match('^(%d+):(%d+)$');if w and tonumber(m)==g and tonumber(q)<D then p=p-1 end end
return p
end
function r.grade(d,g,D)local i=F.Cities()[d]
local aW=b.Works and b.Works.gone[d]and b.Works.gone[d][g..':'..D]if aW then return H(1,7-am(d*7+g*31+D,821,3)-A((aK()-(tonumber(aW)or 0))/130)),b.year end
local V=D
if not T.private(g)then D=r.rank(d,g,D)end
local E,h,bi=T.condition(i,g,D)
h=h or 5
if not bi and not T.private(g)and not i.ghost then
h=h-am(d*7+g*31+D,821,4)+1
if b.Mayor then for E,dQ in ipairs(b.Mayor.LINES)do for E,j in ipairs(dQ[4]or{})do if j==g then h=h-A(H(0,100-b.Mayor.level(d,dQ[1]))/40)end end end end
local l=b.Ward and r.plan(d).at[g..':'..V]
if l then h=h+W(b.Ward.shift(d,b.Ward.of(l))*0.7)end
h=aM(h,1,10)end
local bZ=r.fix[d]and r.fix[d][g..':'..D]if bZ and not bi then h=N(10,h+H(0,4-A((aK()-bZ)/180)))end
return h,bi
end
local function dr(h)return h>=9 and e(false,'excellent')or h>=7 and e(false,'good')or h>=5 and e(false,'fair')or h>=3 and e(false,'poor')or e(false,'dangerous')
end
r.word=dr
local function bl(d)return b.Politics and b.Politics.mayorCid==d end
function r.fixCost(d,g,h)return b.Politics.big(d,8+(10-h)*b.Works.wage(d)*((g==2 or g==3 or g>=14)and 0.8 or 0.5))end
function r.repair(d,g,D)local bp=b.Politics
local h,bi=r.grade(d,g,D)if not bl(d)or bi or h>=9 then return false,e(false,'No repair needed.')end
local bG=r.fixCost(d,g,h)local E,bn=bp.ensureCityGov(d)if bn<bG then return false,e(false,'The treasury has ')..b.dollars(bn)..'.'end
return K.tx(function()bp.treasury[d]=bn-bG
r.fix[d]=r.fix[d]or{};r.fix[d][g..':'..D]=aK()bp.changeApproval(d,2)T.refresh();bV()b.log(e(false,'Mayor'),T.placeName(g)..e(false,': repaired, -')..b.dollars(bG)..e(false,' of the treasury.'))
return true
end)end
function r.revenue(d)local p=0
for E,f in pairs(r.own[d]or{})do if f.k=='m'and not f.w then p=p+b.Politics.big(d,bD[f.s][3])end end
return p
end
function r.store(n)for E,f in pairs(r.own[n.cid]or{})do if f.k=='store'and f.f==n.id and not f.w then return true end end
return false
end
local function cR(d)return ad.homePrice(F.Cities()[d])or 400 end
function r.far(d,l)if l>ax then return nil end
local s=r.plan(d)if not s.hall then for L=1,ax do if s[L]and s[L].t=='hall'then s.hall=L;break end end;s.hall=s.hall or 15 end
local m,q=l-1,s.hall-1
return H(math.abs(m%bh-q%bh),math.abs(A(m/bh)-A(q/bh)))end
local em,eo={16,8,4,2,1.5},{0.7,1,1.7,3,4.5,7}function r.near(d,l)local p=r.far(d,l);return p and em[aM(p,1,5)]or 1 end
function r.land(d,l)return cR(d)*0.045*b.Ward.land(d,l)*r.near(d,l)*(eo[F.Cities()[d].class or 1]or 1)end
function r.address(d,l)return 1+(({[16]=0.6,[8]=0.4,[4]=0.2,[2]=0.1})[r.near(d,l)]or 0)end
function r.landPrice(d,l)local f=r.plan(d)[l]local u=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[f.t]return u and H(8,W(r.land(d,l)*u+(f.t=='house'and cR(d)*b.Ward.land(d,l)*(0.12+0.04*(f.c or 5))or 0)))
end
local cH
function r.firmNear(d,l)local V=r.own[d]or{}for E,L in ipairs(c9(l))do
local f=V[L]if f and f.f and(f.k=='firm'or f.k=='shop'or f.k=='store')then
for p,n in ipairs(b.Biz.firms)do if n.id==f.f and not b.Biz.retail(n)and not n.illegal and n.cond>0 then return n,p end end
end
end
end
cH=r.firmNear
function r.buyLand(d,l)local t,f=b.person,r.plan(d)[l]local aE=r.landPrice(d,l)if not aE then return false,e(false,'This plot is not for sale.')end
if t.cash<aE then return false,e(false,'You are short of ')..b.dollars(aE-t.cash)..'.'end
return K.tx(function()t.cash=t.cash-aE
bx(d)[l]={k='lot',b=f.t~='free'and f.t or nil,c=aE}bV()b.log(e(false,'Land'),e(false,'Bought a plot in ')..F.title(F.Cities()[d])..', '..b.dollars(aE)..'.')return true
end)
end
local function bs(y,ae)return b.Works.start(y,ae or b.Works.offers(y)[2])end
function r.clearLand(d,l,ae)local f=bx(d)[l]if not f or f.w or f.k=='lot'and not f.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[f.k]then return false end
return bs(b.Works.plan(d,l,'raze',nil,'me'),ae)
end
function r.buildCost(d,az,n)if az=='shop'then return b.Biz.upgradeCost(n)elseif az=='store'then return 220*(n and b.Biz.size(n)or 1)elseif az:sub(1,2)=='g:'then return b.Block.price(d,az)elseif az=='home'then return W(cR(d)*0.75)else return W(cR(d)*0.95)end
end
function r.shopsPlanned(n)local p=0
for E,f in pairs(r.own[n.cid]or{})do if f.k=='shop'and f.f==n.id and f.w then p=p+1 end end
return p
end
function r.canBuild(d,l,az)local f=bx(d)[l]if not f or f.k~='lot'then return false end
if f.b then return false,e(false,'Clear the plot first.')end
local n=(az=='shop'or az=='store')and cH(d,l)if(az=='shop'or az=='store')and not n then return false,e(false,'Your plant is not next to this plot.')end
if az=='shop'and b.Plant.total(n)+r.shopsPlanned(n)+(n.b and 1 or 0)>=b.Plant.limit(n)then return false,e(false,'The plant cannot take more rooms.')end
return true
end
function r.build(d,l,az,ae)local aj,Q=r.canBuild(d,l,az)if not aj then return false,Q end
return bs(b.Works.plan(d,l,'build',az,'me'),ae)end
function r.sellLot(d,l)local f=bx(d)[l]if not f or f.w or(f.k~='lot'and f.k~='rent'and f.k~='block')then return false end
return K.tx(function()local ce=A((f.c or 20)*0.75)b.person.cash=b.person.cash+ce
bx(d)[l]=(f.k=='rent'or f.k=='block')and nil or(not f.b and{k='clear'}or nil)bV()b.err=e(false,'Sold for ')..b.dollars(ce)..'.'return true
end)end
function r.canCity(d,l)
local f=r.plan(d)[l]if not bl(d)or not(b7[f.t]or f.t=='own'and f.o.k=='clear')then return false end
if f.t=='house'and(f.c or 5)>2 then return false,e(false,'A sound house stands here. Pull it down first.')end
return true
end
function r.cityBuild(d,l,M,ae)local aj,Q=r.canCity(d,l)if not aj or not bD[M]then return false,Q end
return bs(b.Works.plan(d,l,'build',M,'city'),ae)end
function r.site(d)r.settle(d)local af=r.plan(d)for E,bB in ipairs({'clear','free','ruin','field','wood','house'})do
for l=1,af.n do
local f=af[l]if f.t==bB and(bB~='house'or(f.c or 5)<=2)or bB=='clear'and f.t=='own'and f.o.k=='clear'then return l end
end
end
end
function r.autoBuild(d,M,ae)local l=r.site(d)if not l then return false,e(false,'There is no free land left in the town.')end
return r.cityBuild(d,l,M,ae)end
function r.menu(d,c,e0,as)local _={}for E,Q in ipairs(cV)do if not Q[6]or b.year>=Q[6]then _[#_+1]=Q end end
local m,q=b.pager(as,#_,e0)return _,m,q
end
function r.ownName(f)if f.k=='m'then return f.mn and b.Alive.monument(f.mn)or aa(bD[f.s][2])end
if f.k=='block'or f.k:sub(1,2)=='g:'then return b.Block.name(f)end
local aL={firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return aa(aL[f.k]or aL.clear)end
local function ed(t,a6)local bX={}for d,V in pairs(r.own)do
local i=F.Cities()[d]for l,f in pairs(V)do
if f.w then
if b.Works.tick(d,f,a6)then
f.w,f.mw,f.ct,f.cw,f.st=nil,nil,nil,nil,nil;aO={}local ai=r.ownName(f)
if f.k=='raze'then bX[#bX+1]=function()b.Works.cleared(d,l,f)end
elseif f.k=='shop'then
for E,n in ipairs(b.Biz.firms)do
if n.id==f.f then
local e3=b.Biz.nextWorkshopProduct(n)b.Plant.rooms(n);n.ext=(n.ext or 0)+1;b.Plant.grow(n);n.cond=N(10,(n.cond or 8)+1)
ai=e(false,'workshop #')..n.level..(n.level<=3 and' ('..e3..')'or'')..e(false,'. It needs workers')n.lastEvent=e(false,'Opened ')..ai..'.'end
end
elseif f.k:sub(1,2)=='g:'then b.Block.made(f)elseif f.k=='home'then
local ck=W((T.monthlyRoomRent(i)or 40)*r.address(d,l))
ad.addProp(d,{cond=10,upkeep=H(4,W(ck*0.18)),tenant=false,rentRate=ck,tp=4,f=1})elseif f.k=='m'then
if f.mv then bX[#bX+1]=function()b.Works.moved(d,f)end
elseif f.s=='social'then local m,q=b.Works.social(d,l);b.Politics.changeApproval(d,m-q);ai=ai..e(false,'. The poor +')..m..e(false,'%, the well-off -')..q..'%'
elseif not f.ci then b.Politics.changeApproval(d,bD[f.s][4])end
local u=tonumber(f.s)if u==1 and i.services and not i.services[1]then ai=ai..e(false,'. It opens with the new year')end
T.refresh()end
if not f.ci or d==F.S(b.hero)then b.log(e(false,'Building'),e(false,'Finished: ')..ai..'.')end
if a6 and not f.ci and not a6.stopReason then a6.stopReason=e(false,'Building finished: ')..ai..'.'end
end
elseif f.k=='rent'and not f.g and i and not i.ghost then
local p=W((ad.weeklyRoomRent(i)or 6)*1.5*r.address(d,l))t.cash=t.cash+p
if a6 then a6.earned=(a6.earned or 0)+p end
end
end
end
for E,aV in ipairs(bX)do aV()end
if#bX>0 then bV();T.refresh()end
end
r.week=ed
local function eQ(d,af,C)local bq,d2=b.TownArt,{}local dy,eu={},nil
if d==F.S(b.hero)and b.Owner then dy,eu=b.Owner.notice(d)end
for p=1,ax do
local f=af[(C-1)*ax+p]if f.t=='own'then
local j=f.o
local u=tonumber(j.s)or j.s
local cB=j.w and(j.k=='raze'and e(false,'razing ')or e(false,'works '))..j.w or j.k=='m'and aa(b6[u]or{false,'Homes'})or({lot=e(false,'plot'),firm=e(false,'firm'),shop=e(false,'shop'),store=e(false,'store'),rent=e(false,'rent'),block=e(false,'mine'),home=e(false,'home')})[j.k]
if cB then bq.label(p,cB,j.k~='m'and j.k~='clear')end
else
local g=f.t=='obj'and f.k or f.t
if dy[(C-1)*ax+p]then bq.label(p,e(false,'for sale'),true)elseif bq.named(f,not d2[g])then d2[g]=true;bq.label(p,aa(b6[g]))end
end
end
end
local function c1(d,l,aD)
local i,f=F.Cities()[d],r.plan(d)[l]local t,cg=b.person,bl(d)local ap={}local function R(bN,aV)if#ap<4 then ap[#ap+1]={bN,aV}end end
local function a9(aV)return function()local aj,Q=aV();if Q or not aj then b.err=b.err or not aj and(Q or e(false,'Not now.'))or nil end end end
local function by(eW,c_,eK)return function()if t.cash<c_ then b.err=e(false,'You need ')..b.dollars(c_)..'.';return end
if not b.Week.spend(eW)then return end
K.tx(function()t.cash=t.cash-c_;b.err=eK()end)end
end
local function cb(p,Q)t.stress=H(0,(t.stress or 0)-p);t.mood=N(100,(t.mood or 60)+Q)end
local function dF()if cg then R(e(false,'Build for the town'),function()r.mode='city';b.page=1 end)end
end
local function cK()if cg then R(e(false,'Decide its fate'),b.go('orders'))end end
local function cn(j)R(j.town and e(false,'Ask the mayor to sell')or e(false,'See the owner'),function()b.Owner.go(d,l)end)end
local function cq(m,M)return function()b.Works.tender(b.Works.plan(d,l,m,M,'me'))end end
local function b9(m,M)return' · '..e(false,'about ')..b.dollars(b.Works.usual(d,b.Works.plan(d,l,m,M,'me')))end
if f.t=='obj'then
local h,bi=r.grade(d,f.k,f.u)
local ai=f.k==19 and select(2,T.shopProfile(i,f.u))or f.k>=15 and f.k<=18 and T.utility(i,f.k)or f.k==13 and(T.placeName(13):gsub('ы$','')..': '..(i.items[f.u]and F.product(i,f.u)or''))or T.placeName(f.k)local aw=e(false,'Built in ')..T.yearBuilt(i,f.k,f.u)..e(false,', condition ')..dr(h)..', '..h..'/10. '
if not f.open then aw=aw..e(false,'Closed.')else
local eO=i.services and i.services[f.k]or i.business and i.business[f.k]local p=T.staff(eO,T.private(f.k)and f.u or r.rank(d,f.k,f.u))if(p or 0)>0 then aw=aw..e(false,'Staff ')..p..e(false,'. ')end
if T.private(f.k)then local u,dl=T.company(i,f.k,f.u);aw=aw..e(false,'Turnover ')..b.dollars(W(u))..e(false,' a year, tax ')..b.dollars(W(dl))..'.'end
end
if aD and f.open then
local g=f.k
if g==1 or g==2 then R(e(false,'Study'),function()b.open('edu_law',1)end)
elseif g==3 or g==22 then R(e(false,'See a doctor'),b.go('clinic'))elseif g==5 or g==6 or g==14 then R(e(false,'Tickets'),function()b.open('transit',1)end)elseif g==19 or g==21 then R(e(false,'Go in'),b.go('shop'))elseif g==13 then R(e(false,'Jobs here'),function()b.open('jobs',1)end)
elseif g==20 then R(e(false,'Vacancies'),function()b.open('jobs',2)end)elseif g==9 then R(e(false,'Have a look · 30 min'),by(30,0,function()cb(5,5);return e(false,'You stood and read the plaque. Stress -5.')end))
elseif g==12 then R(e(false,'Visit · 1 h, $1'),by(60,1,function()cb(8,8);if t.museumDay~=aK()then t.museumDay=aK();cu.gainCraft(t,13,1)end;return e(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local j=b.Owner.of(d,l)if j then aw=aw..(j.town and e(false,' Town property: talk to the mayor.')or e(false,' Owner: ')..j.name..(b.Owner.sells(j)and e(false,', sells.')or'.'));if aD then cn(j)end end
if b.Works.can(d,l)then cK()end
return ai,aw,ap
elseif f.t=='own'then
local j=f.o
local ai=r.ownName(j)if j.w then
local a1=j.py~='c'if j.st then
if a1 or cg then R(e(false,'Hire somebody else'),function()b.Works.tender(b.Works.plan(d,l,'go',nil,a1 and'me'or'city'))end)end
return ai,e(false,'The contractor vanished with the advance, the work has stopped.'),ap
end
if j.cw then
local bJ=b.Works.firm(j.cw.f);local ao=bJ and(bJ.workers>=100 and 20 or bJ.workers>=20 and 5)or 1
R(e(false,'Send more: ')..ao,a9(function()return b.Works.crew(d,l,ao)end))
if j.cw.n>0 then R(e(false,'Recall: ')..N(ao,j.cw.n),a9(function()return b.Works.crew(d,l,-N(ao,j.cw.n))end))end
return ai,e(false,'Your own people at work: ')..j.cw.n..(j.cw.n>0 and e(false,'. Weeks left: ')..j.w or e(false,'. The work has stopped'))..'.',ap
end
return ai,(j.ct and j.ct.n..e(false,', people ')..j.ct.p..'. 'or'')..e(false,'Weeks left: ')..j.w..'.'..(j.ct and j.ct.r>0 and e(false,' Still to pay ')..b.dollars(j.ct.r)..'.'or'')..(j.ct and j.ct.w and e(false,' Stopped: no money.')or'')..(j.mv and e(false,' Then the old building goes.')or''),ap
end
if j.k=='m'then
if j.s=='bc'and aD then R(e(false,'The exchange'),function()b.open('stock',1)end);R(e(false,'Vacancies'),function()b.open('jobs',2)end)end
if(j.s=='park'or j.s=='sq')and aD then R(e(false,'Take a walk · 1 h'),by(60,0,function()cb(10,6);return e(false,'An hour without hurry. Stress -10.')end))end
cK();local k=b.Owner.of(d,l);if aD and k then cn(k)end
return ai,(j.mn and e(false,'Bronze, flowers and a pigeon on the head.')or e(false,'Built by the town: ')..r.effect(d,bD[j.s])..'.'),ap
elseif j.k=='firm'or j.k=='shop'or j.k=='store'then
local n,p
for L,O in ipairs(b.Biz.firms)do if O.id==j.f then n,p=O,L end end
if not n then return ai,'',ap end
R(e(false,'Run the business'),function()b.Biz.selIdx=p;b.open('business',1)end)if b.Plant.has(n)and j.k=='firm'then R(e(false,'The building'),function()b.Plant.open(n)end)end
local eN=not b.Biz.retail(n)and not n.illegal
if j.k=='firm'and aD then R(e(false,'Close and clear'),function()b.confirm(e(false,'Close it to pull it down?'),n.name..e(false,': you will get ')..b.dollars(b.Biz.liquidationValue(n))..e(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),a9(function()return b.Power.shut(d,l)end),e(false,'Close'))
end)end
if j.k~='firm'and aD then R(e(false,'Pull down')..b9('raze'),cq('raze'))end
return j.k=='firm'and n.name or ai,e(false,'Cash ')..b.dollars(n.cash)..e(false,', workshops ')..(n.level or 1)..e(false,', gear ')..n.cond..'/10. '
..(not eN and e(false,'Departments are added inside the building.')or b.Plant.total(n)>=b.Plant.limit(n)and e(false,'The plant is complete.')or e(false,'A workshop can be added to the building or put on a neighbouring plot.')),ap
elseif j.k=='home'then
local a1=b.Works.homeAt(d,l)if not a1 then return ai,'',ap end
if aD then R(e(false,'Manage'),function()b.estate=a1;b.screen='estate'end);R(e(false,'Rooms'),function()b.estate=a1;b.screen='home_up'end);R(e(false,'Floors'),function()b.Block.open(d,l)end);R(e(false,'Pull down')..b9('raze'),cq('raze'))end
return b.Market.homeName(a1),e(false,'Condition ')..a1.cond..'/10. '..(a1.tenant and e(false,'Let to tenants.')or''),ap
elseif j.k=='rent'or j.k=='block'then
if aD then R(e(false,'Floors and rooms'),function()b.Block.open(d,l)end);R(e(false,'Sell'),function()b.confirm(e(false,'Sell the building?'),e(false,'You will get ')..b.dollars(A((j.c or 20)*0.75))..'.',a9(function()return r.sellLot(d,l)end),e(false,'Sell'))end);R(e(false,'Pull down')..b9('raze'),cq('raze'))end
return ai,e(false,'Tenants pay ')..b.dollars(j.g and b.Block.income(d,j)or W((ad.weeklyRoomRent(i)or 6)*1.5))..e(false,' a week.'),ap
elseif j.k=='lot'then
if aD then
if j.b then R((j.b=='house'and e(false,'Pull down')or j.b=='bld'and e(false,'Pull down')or j.b=='wood'and e(false,'Fell it')or e(false,'Clear'))..b9('raze'),cq('raze'))
if j.b=='house'or j.b=='bld'then R(e(false,'Convert it · ')..b.dollars(b.Block.takeCost(d)),function()b.Block.take(d,l)end)end
else
local n=cH(d,l)local function q(bN,az)R(bN..b9('build',az),function()local aj,Q=r.canBuild(d,l,az);if aj then cq('build',az)()else b.err=Q end end)end
if n and b.Plant.total(n)+r.shopsPlanned(n)<b.Plant.limit(n)then q(e(false,'Workshop'),'shop')end
if n and not r.store(n)then q(e(false,'Warehouse'),'store')end
R(e(false,'Build...'),function()b.Block.raise(d,l)end)end
if#ap<4 then R(e(false,'Sell'),function()b.confirm(e(false,'Sell the plot?'),e(false,'You will get ')..b.dollars(A((j.c or 20)*0.75))..'.',a9(function()return r.sellLot(d,l)end),e(false,'Sell'))end)end
end
return ai,j.b and(e(false,'On it: ')..b.lower(j.bk and T.placeName(j.bk)~=''and T.placeName(j.bk)or aa(b6[j.bk]or b7[j.b]))..e(false,'. It must be cleared before building.'))or e(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),ap
end
dF();local k=b.Owner.of(d,l);if aD and k then cn(k)end
return ai,e(false,'Town land.'),ap
elseif b6[f.t]then
local g=f.t
local fd=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[g]
if aD then
if g=='hall'then R(cg and e(false,'To your office')or e(false,'Go in'),b.go('politics'))elseif g=='bank'then R(e(false,'Go in'),function()b.open('bank',1)end)elseif g=='club'then R(e(false,'Go in'),function()b.open('underworld',1)end)
elseif g=='park'then R(e(false,'Take a walk · 1 h'),by(60,0,function()cb(10,6);return e(false,'An hour without hurry. Stress -10.')end))else R(e(false,'Sit in silence · 30 min'),by(30,0,function()cb(6,3);return e(false,'Candles and silence. Stress -6.')end))end
end
if g=='park'or g=='church'then cK()end
local k=b.Owner.of(d,l);if aD and k then cn(k)end
return aa(b6[g]),aa(fd),ap
end
local aE=r.landPrice(d,l)local aw=f.t=='house'and(e(false,'Condition ')..dr(f.c or 5)..', '..(f.c or 5)..'/10. ')or''
if aE then
local cF=r.far(d,l)if cF and cF<=3 then aw=aw..(cF==1 and e(false,'Next to the Town Hall, the dearest land. ')or e(false,'Blocks to the Town Hall: ')..cF..'. ')end
aw=aw..(b.Works.razeMan(f)>0 and(e(false,'Clearing about ')..b.dollars(b.Works.usual(d,b.Works.plan(d,l,'raze',nil,'me')))..'. ')or'')
local n=cH(d,l)if n then aw=aw..e(false,'Your plant is next door: a workshop fits here.')end
local j=b.Owner.of(d,l)if j then
local bb=b.Owner.notice(d)[l]aw=aw..(bb and f.t=='house'and e(false,'For sale: ')..b.lower(aa(bb.h[1]))..e(false,', condition ')..bb.cond..e(false,'/10, rooms ')..bb.rooms..'. '
or b.Owner.sells(j)and e(false,'For sale for ')..b.dollars(b.Owner.price(j))..'. 'or e(false,'Not for sale, but you may ask. '))..(j.town and e(false,'Town land.')or e(false,'Owner: ')..j.name..'.')
if aD then
if bb and f.t=='house'then R(e(false,'Buy · ')..b.dollars(bb.price),function()b.confirm(e(false,'Buy: ')..aa(bb.h[1])..'?',e(false,'Condition ')..bb.cond..e(false,'/10, rooms ')..bb.rooms..'.',a9(function()return b.Market.buyHome(d,bb)end),e(false,'Buy'))end)end
cn(j)end
elseif aD then
R(e(false,'Buy · ')..b.dollars(aE),function()b.confirm(e(false,'Buy the plot?'),aa(b7[f.t])..'. '..e(false,'Price ')..b.dollars(aE)..e(false,', you have ')..b.dollars(t.cash)..'.',a9(function()return r.buyLand(d,l)end),e(false,'Buy'))
end)end
if f.t~='house'or(f.c or 5)<=2 then dF()end
if cg and f.t~='free'then cK()end
end
return aa(b7[f.t]),aw,ap
end
r.describe=c1
function r.nameOf(d,l)return(c1(d,l,false))end
local function eb()local d=r.cid or F.S(b.hero)
local i=d and F.Cities()[d]if not i then return nil end
return d,i,d==F.S(b.hero)end
function r.show(d,l)r.cid=d;r.mode=nil;r.back=nil
r.settle(d)if l then r.sel=l;r.d=A((l-1)/ax)+1 end
b.screen='town'end
function r.showFirm(n)
r.settle(n.cid)for l,f in pairs(r.own[n.cid]or{})do if f.k=='firm'and f.f==n.id then return r.show(n.cid,l)end end
r.show(n.cid)end
local function eI()local d,i,aD=eb()if not d then b.screen='map';return end
r.settle(d)local p=r.districts(i)
r.d=aM(r.d or 1,1,p)local af=r.plan(d)if not r.sel or A((r.sel-1)/ax)+1~=r.d or not af[r.sel]then r.sel=(r.d-1)*ax+1;for l=(r.d-1)*ax+1,r.d*ax do if af[l].t=='own'or af[l].t=='hall'then r.sel=l;break end end end
b.header(F.title(i)..': '..e(false,'town plan'),(b.Past and b.Past.ruinText(d)and e(false,'After the disaster: ')..b.Past.ruinText(d)or e(false,'Tap a building or a plot'))..(aD and''or e(false,' · you are away, look only')))
local k=A(464/(p+1))for g=1,p do
b.btn(8+(g-1)*k,68,k-4,42,b.Ward.name(d,g),function()r.d=g;r.sel=nil;r.mode=nil end)if g==r.d then b.ink(12+(g-1)*k,103,k-12,4)end
end
b.btn(8+p*k,68,k,42,e(false,'A list'),function()b.Ward.show(d,r.d)end)
b.tabCount,b.tabActions=p,{}for g=1,p do b.tabActions[g]=function()r.d=g;r.sel=nil;r.mode=nil;b.filter=g end end
b.filter=r.d
local bq,bf=b.TownArt,b.oy
b.oy=0
bq.draw(d,r.d,af)bq.pick((r.sel-1)%ax+1)eQ(d,af,r.d)b.hit(0,130,480,396,function(a,c)
local g=a and bq.touch(a,c)if g then r.sel=(r.d-1)*ax+g;r.mode=nil end
end,'plan')b.oy=bf
if r.mode=='city'and bl(d)then
local E,bn=b.Politics.ensureCityGov(d)b.bold(16,511,e(false,'What to build? Treasury ')..b.dollars(bn),448,19)
local _,m,q=r.menu(d,0,6,635)for g=m,q do
local Q=_[g]local y=b.Works.plan(d,r.sel,'build',tostring(Q[1]),'city')b.btn(8+(g-m)%2*234,532+A((g-m)/2)*34,230,32,aa(Q[2])..' '..b.Purse.short(b.Works.usual(d,y)),function()local aj,O=r.canCity(d,r.sel)
if aj then b.Works.tender(y)else b.err=O or e(false,'Not here.')end
end)end
b.bottom(b.go('place'));return
end
local ai,aw,ap=c1(d,r.sel,aD)b.bold(16,511,ai,448,21)b.wrap(aw,536,448,21,#ap>2 and 2 or 3)for g,m in ipairs(ap)do
local d9=#ap>2
local eS=#ap%2==1 and g==#ap
b.btn(8+(g-1)%2*234,(d9 and 584 or 614)+A((g-1)/2)*50,eS and 464 or 230,d9 and 46 or 60,m[1],m[2])end
b.bottom(b.go(r.back or'place'))end
local function eF()local d,i,aD=eb()if not d then b.screen='map';return end
local C,bp=i.d,b.Politics
b.header(e(false,'Figures: ')..F.title(i),bl(d)and e(false,'your town')or e(false,'mayor ')..T.mayor(i))b.tabs({e(false,'People'),e(false,'Buildings'),e(false,'Money')})local c=212
local function al(m,q)b.text(16,c,m,290,19);b.bold(300,c,tostring(q),168,19,true);c=c+31 end
local function aH(p)p=W(p or 0);local u=tostring(p);while true do local g;u,g=u:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if g==0 then break end end;return u end
if i.ghost or not C then b.wrap(e(false,'Nobody lives here.'),212,444,26);b.bottom(b.go('town'));return end
if b.filter==1 then
al(e(false,'People'),aH(C.pop));al(e(false,'Children'),aH(C.kids));al(e(false,'Adults'),aH(C.adults));al(e(false,'Elderly'),aH(C.old))b.line(16,c,464,c);c=c+8
al(e(false,'At work'),aH(C.work));al(e(false,'Looking for work'),aH(C.seek));al(e(false,'Public service'),aH(C.public));al(e(false,'In private firms'),aH(C.private))
b.line(16,c,464,c);c=c+8
al(e(false,'Poor'),aH(C.poor));al(e(false,'Middle'),aH(C.middle));al(e(false,'Rich'),aH(C.rich))b.line(16,c,464,c);c=c+8
al(e(false,'Born and died in a year'),aH(C.births)..' / '..aH(C.deaths));al(e(false,'Doctors'),aH(b.Purse.doctors(d)));al(e(false,'Crimes in a year'),aH(C.crimes))
b.text(16,c+2,e(false,'Care ')..C.care..e(false,' · clean ')..C.clean..e(false,' · safety ')..C.safe..e(false,' · roads ')..C.road,448,18)elseif b.filter==2 then
local _={}for g=1,23 do
local h=i.services and i.services[g]or i.business and i.business[g]
if h and h.count>0 then
local bu,dR,a8,Q=11,1,0,0
for D=1,N(h.open,5)do local j=r.grade(d,g,D);a8=a8+j;Q=Q+1;if j<bu then bu,dR=j,D end end
_[#_+1]={k=g,n=h.count,o=h.open,low=bu,u=dR,avg=Q>0 and W(a8/Q)or 0}end
end
local m,q=b.pager(716,#_,8)
for j=m,q do
local O=_[j]b.card(8,c-4,464,58,function()local af=r.plan(d)for l=1,af.n do if af[l].t=='obj'and af[l].k==O.k and af[l].u==O.u then r.show(d,l);return end end
b.err=e(false,'It is not on the plan.')end)
b.bold(18,c+2,T.placeName(O.k),290,19)b.bold(316,c+2,O.o..(O.n>O.o and e(false,' of ')..O.n or''),120,19,true)b.text(18,c+28,O.avg>0 and(e(false,'average condition ')..O.avg..'/10'..(O.low<5 and e(false,' · worst ')..O.low..e(false,', needs repair')or''))or e(false,'closed'),440,16)
b.bold(446,c+8,'›',22,26)c=c+62
end
else
local n=bp.flow(d)local bT=b.Purse.short
al(e(false,'At work'),aH(n.work));al(e(false,'Average wage'),b.dollars(n.wage)..e(false,'/wk'));al(e(false,'All wages a week'),bT(n.pay))
al(e(false,'Firms'),aH(i.firms));al(e(false,'Their sales a week'),bT(n.sales))for E,g in ipairs({19,20,21,13})do local h=i.business and i.business[g];if h then al('  '..T.placeName(g)..' · '..h.open,bT(h.sales/bp.YEAR))end end
b.line(16,c,464,c);c=c+8
if bl(d)or b.Jobs and b.Jobs.current and b.Jobs.current.cid==d and b.Jobs.current.craftId==16 then
local dl,bn,er=bp.ensureCityGov(d)local e4,e6,eZ=bp.cityBudgetNumbers(d)al(e(false,'Town treasury'),bT(bn));al(e(false,'Local tax'),dl..'%');al(e(false,'Weekly revenue'),bT(e4));al(e(false,'Weekly spending'),bT(e6))
al(e(false,'Weekly result'),bT(eZ));al(e(false,'Approval'),er..'%')b.btn(8,c+4,464,48,e(false,'Where the money comes from and goes'),function()b.Purse.go('flow')end)else b.wrap(e(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),c+4,444,24)end
end
b.bottom(b.go('town'))end
function r.tags(d)local U,i={},F.Cities()[d]local t=b.person
local db=#ad.props(d)if db>0 then U[#U+1]=db==1 and e(false,'your home')or e(false,'your homes: ')..db elseif ad.lease and ad.lease.cid==d then U[#U+1]=e(false,'rented room')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==d then U[#U+1]=e(false,'job')end
if b.Politics and b.Politics.mayorCid==d then U[#U+1]=e(false,'you are the mayor')end
local cd=0
for E,n in ipairs(b.Biz and b.Biz.firms or{})do if n.cid==d then cd=cd+1;if cd==1 then U[#U+1]=n.name end end end
if cd>1 then U[#U+1]=e(false,'more firms: ')..(cd-1)end
local dE={}for E,s in ipairs(i.cells)do dE[s]=true end
for E,w in ipairs(b.Transit and b.Transit.vehicles or{})do if dE[w.hex]then U[#U+1]=b.Transit.name(w)end end
for E,f in pairs(r.own[d]or{})do if f.k=='lot'or f.k=='rent'then U[#U+1]=e(false,'land');break end end
local j=b.Family and b.Family.p
if j and j.cid==d then U[#U+1]=j.n end
if t and t.home==d and not t.noKin then U[#U+1]=e(false,'family')end
return U
end
local function eq(bZ)local p=aK()-bZ
return p<=0 and e(false,'today')or p<60 and p..e(false,' days ago')or p<720 and A(p/30)..e(false,' months ago')or A(p/365)..e(false,' years ago')
end
local function eE()b.header(e(false,'My places'),e(false,'Tap to see it on the map'))b.tabs({e(false,'Mine'),e(false,'Been there')})local _={}for d,i in ipairs(F.Cities())do
if b.filter==1 then
local dn=r.tags(d)if#dn>0 then _[#_+1]={hex=i.cells[1],cid=d,name=F.title(i),sub=table.concat(dn,', '),key=-#dn}end
elseif cv.seenDay[d]and cv.visited[d]then
_[#_+1]={hex=i.cells[1],cid=d,name=F.title(i),sub=e(false,'last time ')..eq(cv.seenDay[d]),key=-cv.seenDay[d]}
end
end
if b.filter==1 then
for E,w in ipairs(b.Transit and b.Transit.vehicles or{})do
if not F.S(w.hex)then _[#_+1]={hex=w.hex,name=b.Transit.name(w),sub=e(false,'left on the way: ')..F.name(w.hex),key=0}end
end
end
table.sort(_,function(m,q)if m.key==q.key then return m.hex<q.hex end;return m.key<q.key end)
if#_==0 then b.wrap(e(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local m,q=b.pager(716,#_,6)for g=m,q do
local O=_[g]local c=208+(g-m)*83
local as=O.hex==b.hero or O.cid and O.cid==F.S(b.hero)b.card(8,c,464,77);b.hit(8,c,as and 464 or 334,77,function()b.sel,b.center,b.layerKey=O.hex,O.hex,nil;b.screen='map'end)b.bold(18,c+7,O.name,310,21)b.wrap(O.sub,c+34,310,19,2)
if as then b.text(344,c+26,e(false,'you are here'),120,18,true)else b.btn(344,c+10,122,56,e(false,'Go there'),function()b.sel,b.center,b.layerKey=O.hex,O.hex,nil
if O.cid and F.S(b.hero)then b.open('transit',1)else b.screen='trip'end
end)end
end
b.bottom(b.go('map'))end
local function d_()r.own,r.fix,r.cid,r.sel,r.d,r.mode={},{},nil,nil,1,nil;aO={}end
K.reg('town',{reset=d_,week_end=ed,year_end=function()aO={}end,extra=function()return{o=r.own,f=r.fix}end,
setExtra=function(a)d_()r.own,r.fix=a.o or{},a.f or{}if(next(r.own)or next(r.fix))and#F.Cities()>0 then T.refresh()end
end,screens={town=eI,town_sum=eF,spots=eE},})
end
do
local b=K.V
local B=b.Iso
local A,N,H,W,aM=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local am=b.roll
local F=b.World
local an,b_,bI,bd,aJ,J,ab,c0,ah=B.walls,B.flat,B.gable,B.hip,B.round,B.tree,B.line,B.cover,B.P
local aL=6
local aU,ba,cS,b8,cs,cT=40,30,240,130,526,165
local aF={tall={},cache=nil}b.TownArt=aF
local function a_(D,w,k,C,o,v,es,da)bI(D,w,D+k,w+C,o,v,es);an(D,w,D+k,w+C,0,o,{nl=da or 2,wh=4})end
local function au(I,aI,S,av,o,eJ,da,k)b_(I,aI,S,av,o);an(I,aI,S,av,0,o,{nl=da,fl=eJ,w=k or 2})end
local function ey(I,av,S,ej,dt,p)local i={}for g=0,p-1 do
local D=I+(S-I)*(g+0.5)/p
local a,c=ah(D,av,0)for j=0,2 do local m,q=c-ej,c-dt;if j%2==1 then m,q=q,m end;i[#i+1]=a-1+j;i[#i+1]=m;i[#i+1]=a-1+j;i[#i+1]=q end
if g<p-1 then local eh,ei=ah(I+(S-I)*(g+1.5)/p,av,0);i[#i+1]=a+1;i[#i+1]=c-dt;i[#i+1]=eh-1;i[#i+1]=ei-dt;i[#i+1]=eh-1;i[#i+1]=ei-ej end
end
B.path(i)end
local function dm(I,aI,S,av,o,v,p)bI(I,aI,S,av,o,v,'v',3)ey(I+0.02,av,S-0.02,1,o-1,p)an(I,aI,S,av,0,o,{})ab({I-0.04,av+0.05,0,S+0.04,av+0.05,0,S+0.04,aI,0})end
local function cG(I,aI,S,av)local i={}
local function d5(m,q,s,C,p)for g=0,p do local j=g/p;local D,w=m+(s-m)*j,q+(C-q)*j;for E,ao in ipairs({3,5,0,3})do i[#i+1]=D;i[#i+1]=w;i[#i+1]=ao end end end
d5(I,av,S,av,7);d5(S,av,S,aI,7)ab(i)end
local function cY(I,aI,S,av,p)local i={}for g=0,p do local D=I+(S-I)*g/p;local m,q=aI,av;if g%2==1 then m,q=q,m end;for E,k in ipairs({D,m,0,D,q,0})do i[#i+1]=k end end
ab(i)end
local function dX(w)local i={}for g=0,10 do local D=g/10;for E,k in ipairs({D,w-0.03,0,D,w+0.07,0,D,w+0.04,0,N(1,D+0.1),w+0.04,0,N(1,D+0.1),w,0,D,w,0,D,w-0.03,0})do i[#i+1]=k end end
ab(i)end
local function bW(I,S,w,o,fh)b_(I,w-0.05,S,w+0.05,o,0);an(I,w-0.05,S,w+0.05,1,o,{nl=fh,wh=3,dark=2})end
local function dA(I,S,w,ao)local i={}for g=0,6 do local D=I+(S-I)*g/6;for E,k in ipairs(g%2==0 and{D,w,ao,D,w+0.1,ao-4}or{D,w+0.1,ao-4,D,w,ao})do i[#i+1]=k end end
for E,k in ipairs({S,w+0.1,ao-4,I,w+0.1,ao-4,I,w,ao,S,w,ao})do i[#i+1]=k end
ab(i);c0({I,w,ao,S,w,ao,S,w+0.1,ao-4,I,w+0.1,ao-4})
end
local function c2(D,w,o)local a,c=ah(D,w,0)local i={}for j=0,3 do local m,q=c+j*0.6,c+j*0.6-o;if j%2==1 then m,q=q,m end;i[#i+1]=a+j;i[#i+1]=m;i[#i+1]=a+j;i[#i+1]=q end
B.path(i)end
local function bi()local m,q={ah(0.1,0.9,4)},{ah(0.9,0.9,20)}for j=0,1 do B.path({m[1],m[2]-j,q[1],q[2]-j});local s,C={ah(0.1,0.9,22)},{ah(0.9,0.9,2)};B.path({s[1],s[2]-j,C[1],C[2]-j})end
end
local X={}X[1]=function(u)J(0.86,0.86,13);J(0.62,0.92,12)B.flag(0.5,0.4,24,14);bd(0.14,0.2,0.86,0.58,17,8);c2(0.5,0.58,7);an(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
X[2]=function()B.flag(0.42,0.42,40,10);aJ(0.42,0.42,9,9,20,29,'dome')
dm(0.3,0.5,0.56,0.8,15,7,4)au(0.1,0.16,0.88,0.6,18,2,8);J(0.85,0.85,13);J(0.1,0.9,12);return 46
end
X[3]=function()B.redcross(0.42,0.34,46,13)au(0.52,0.54,0.88,0.84,13,1,3);au(0.14,0.16,0.74,0.54,36,4,6);B.car(0.3,0.8,true);J(0.12,0.78,11);return 56
end
X[22]=function()B.redcross(0.4,0.4,30,11);au(0.16,0.2,0.7,0.62,21,2,5);J(0.84,0.7,15);J(0.8,0.88,12);J(0.4,0.86,10);return 40 end
X[23]=function()a_(0.12,0.18,0.6,0.36,15,10,'u',5);J(0.84,0.36,15);J(0.86,0.66,14);ab({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});cG(0.08,0.1,0.94,0.92);return 34 end
X[4]=function()B.car(0.5,0.88,true);B.flag(0.36,0.36,24,13)b_(0.16,0.18,0.76,0.66,22);c2(0.46,0.66,8)an(0.16,0.18,0.76,0.66,18,22,{dark=1});an(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
X[5]=function()b_(0.14,0.56,0.86,0.8,11,0);bW(0.2,0.5,0.7,7,5);bW(0.55,0.85,0.7,7,5)
ab({0.16,0.8,0,0.16,0.8,11});ab({0.5,0.8,0,0.5,0.8,11});ab({0.84,0.8,0,0.84,0.8,11})au(0.14,0.16,0.6,0.4,14,1,5,3);J(0.8,0.28,14);return 24
end
X[6]=function()bW(0.02,0.3,0.84,9,4);bW(0.34,0.62,0.84,9,4);bW(0.66,0.9,0.84,10,2);dX(0.84)
local a,c=ah(0.5,0.56,33)bd(0.4,0.36,0.6,0.56,40,12);B.path({a-6,c-6,a-2,c-5,a-2,c,a-6,c-1,a-6,c-6,a-4,c-3,a-3,c-4});an(0.4,0.36,0.6,0.56,14,40,{})bd(0.08,0.28,0.92,0.58,14,8);an(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
X[7]=function()bW(0.3,0.62,0.8,8,0);bW(0.64,0.86,0.8,12,1);dX(0.8);a_(0.12,0.14,0.34,0.46,13,8,'v',1);a_(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
X[8]=function()for g=2,0,-1 do au(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
ab({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});ab({0.55,0.6,34,0.55,0.6,18})
a_(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
X[9]=function(u)for g=0,5 do local m=g*1.05+0.5;if math.sin(m)+math.cos(m)>0 then J(0.5+0.38*math.cos(m),0.5+0.38*math.sin(m),8)end end
if u%2==0 then
local a,c=ah(0.5,0.5,34);B.path({a,c-13,a-2,c-11,a-2,c-8,a+2,c-8,a+2,c-11,a,c-13,a,c-8,a-4,c-5,a+6,c-9,a-4,c-5,a-2,c,a+2,c,a+3,c-7});aJ(0.5,0.5,3,3,8,34)
else aJ(0.5,0.5,4,1,8,44)end
au(0.4,0.4,0.6,0.6,8,1,0);B.disc(0.5,0.5,17);B.disc(0.5,0.5,24)for g=0,5 do local m=g*1.05+0.5;if math.sin(m)+math.cos(m)<=0 then J(0.5+0.38*math.cos(m),0.5+0.38*math.sin(m),8)end end
return 46
end
X[10]=function()
local a,c=ah(0.44,0.68,13);B.path({a-7,c-4,a+5,c+3,a+5,c-5,a-7,c-12,a-7,c-4,a-7,c-12,a-1,c-3,a+5,c-5})bd(0.16,0.22,0.74,0.66,20,9);an(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});J(0.86,0.56,14);J(0.6,0.88,11);return 36
end
X[20]=function(u,ds)local o=ds>=1950 and 52 or 34;au(0.24,0.22,0.68,0.64,o,A(o/7),5);au(0.16,0.2,0.86,0.8,8,1,7);return o+6 end
X[11]=function()bd(0.66,0.24,0.84,0.42,42,9);an(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})b_(0.12,0.26,0.64,0.68,17);for g=0,2 do local I,S=0.16+g*0.16,0.27+g*0.16;ab({I,0.68,0,I,0.68,11,S,0.68,11,S,0.68,0,I,0.68,4,S,0.68,4,S,0.68,8,I,0.68,8})end
an(0.12,0.26,0.64,0.68,0,17,{});B.car(0.46,0.88,true);return 54
end
X[12]=function()dm(0.2,0.14,0.8,0.7,19,12,6);J(0.12,0.88,11);J(0.9,0.82,12);return 38 end
X[13]=function(u,E,E,aW)if not aW then B.smoke(0.2,0.2,60,8);B.smoke(0.4,0.2,50,7)end
aJ(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local I,S=0.08+g*0.17,0.25+g*0.17
ab({I,0.84,14,I,0.84,23,S,0.84,14,S,0.38,14,I,0.38,23,I,0.84,23})local m,q={ah(I,0.84,23)},{ah(I,0.38,23)};local s,C={ah(S,0.38,14)},{ah(S,0.84,14)}B.hatch(m[1],m[2],q[1],q[2],s[1],s[2],C[1],C[2],4);c0({I,0.84,14,I,0.84,23,I,0.38,23,S,0.38,14,S,0.84,14})
end
an(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aJ(0.2,0.2,4,3,0,60);aJ(0.4,0.2,4,3,0,50);cG(0.04,0.04,0.96,0.95);return 62
end
X[14]=function()local a,c=ah(0.56,0.7,0)B.path({a-20,c-12,a-22,c-20,a-18,c-19,a-13,c-12,a+12,c+3,a+16,c+7,a+10,c+7,a-18,c-9,a-20,c-12})
B.path({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});B.path({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3,a-6,c-2,a-15,c+8})B.mark({a-22,c-20,a-18,c-19,a-13,c-12,a+16,c+7,a+10,c+7,a-18,c-9});B.mark({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});B.mark({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3})
ab({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do ab({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
a_(0.14,0.1,0.42,0.34,10,10,'v',0);aJ(0.78,0.26,3,3,0,22);return 30
end
X[15]=function(E,E,E,aW)if not aW then B.smoke(0.74,0.6,38,9)end
aJ(0.74,0.64,14,9,0,36);aJ(0.3,0.72,14,9,0,34)au(0.16,0.14,0.7,0.4,20,2,6);aJ(0.84,0.2,3,2,0,54);return 56
end
X[16]=function()aJ(0.48,0.48,11,13,26,40,'cone')ab({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aJ(0.48,0.48,3,3,0,26)
a_(0.1,0.16,0.26,0.24,8,6,'u',1);J(0.84,0.82,12);J(0.14,0.82,13);return 68
end
X[17]=function()for E,s in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,c=ah(s[1],s[2],5);B.path({a-13,c,a+13,c,a,c-8,a,c+8});aJ(s[1],s[2],15,15,0,5)end;a_(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
X[18]=function(u)for E,s in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,c=ah(s[1],s[2],0);local v=s[3]local i={a-v,c,a-v*0.6,c-v*0.5,a-v*0.3,c-v*0.45,a,c-v*0.8,a+v*0.3,c-v*0.55,a+v*0.7,c-v*0.4,a+v,c,a-v,c}B.path(i);for g=0,4 do local m=a-v*0.6+g*v*0.3;B.path({m,c-2-g%3*2,m+4,c-4-g%2*2,m+3,c-1})end
B.mark(i)end
return 18
end
X[19]=function(u)local o=u%3==0 and 24 or 15
dA(0.18,0.68,0.64,11)if o>20 then b_(0.16,0.22,0.7,0.64,o)else bd(0.16,0.22,0.7,0.64,o,8)end
if o>20 then an(0.16,0.22,0.7,0.64,12,o,{nl=5,wh=5})end
an(0.16,0.22,0.7,0.64,0,N(o,12),{nl=3,w=5,wh=4});if o<=20 then an(0.16,0.22,0.7,0.64,12,o,{})end
J(0.86,0.5,12);J(0.5,0.9,10);return o+10
end
X[21]=function()for E,s in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do bI(s[1],s[2],s[1]+0.32,s[2]+0.24,8,6,'u',2);ab({s[1],s[2]+0.24,0,s[1],s[2]+0.24,8});ab({s[1]+0.32,s[2]+0.24,0,s[1]+0.32,s[2]+0.24,8});au(s[1]+0.03,s[2]+0.05,s[1]+0.29,s[2]+0.2,4,1,0)end
return 22
end
X.hall=function(u)B.flag(0.46,0.5,70,12);bd(0.37,0.42,0.57,0.62,46,24,2)local a,c=ah(0.47,0.62,38);B.path({a-3,c-3,a+3,c,a+3,c+5,a-3,c+2,a-3,c-3,a,c+1,a+1,c-2})an(0.37,0.42,0.57,0.62,10,46,{});bd(0.1,0.2,0.88,0.6,20,9)an(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});J(0.14,0.86,11);J(0.86,0.84,12);return 82
end
X.flat=function(u)au(0.18,0.22,0.82,0.54,60,9,7);J(0.3,0.8,12);J(0.7,0.82,13);B.car(0.5,0.94,u%2==0);return 62 end
X.bc=function(u)au(0.3,0.24,0.66,0.58,76,12,6,3);au(0.16,0.18,0.86,0.76,9,1,8);ab({0.48,0.4,76,0.48,0.4,92});B.car(0.5,0.94,u%2==0);return 92 end
X.sq=function()for g=0,3 do local m=0.8+g*1.57;J(0.5+0.36*math.cos(m),0.5+0.36*math.sin(m),12)end;B.disc(0.5,0.5,9);B.disc(0.5,0.5,19);return 24 end
X.bank=function()dm(0.22,0.2,0.78,0.72,22,10,5);B.car(0.5,0.92,true);return 40 end
X.club=function(u)local m,q={ah(0.2,0.62,22)},{ah(0.66,0.62,22)}B.path({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9,m[1],m[2],m[1]+3,m[2]-3,m[1]+6,m[2]-4,q[1]-5,q[2]-7,q[1]-3,q[2]-3});B.mark({m[1],m[2],q[1],q[2],q[1],q[2]-9,m[1],m[2]-9})
au(0.14,0.2,0.74,0.64,18,1,0);c2(0.42,0.64,9);J(0.88,0.7,13);return 34
end
X.church=function(u)J(0.86,0.86,14);J(0.9,0.5,13)if u%2==0 then B.cross(0.3,0.66,56,11);aJ(0.3,0.66,8,8,34,46,'dome')else B.cross(0.3,0.66,66,10);bd(0.2,0.56,0.4,0.76,38,28,2)end
an(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});bI(0.34,0.2,0.7,0.72,17,14,'v',3);an(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
X.park=function(u)for E,s in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do J(s[1],s[2],s[3])end
local a,c=ah(0.52,0.56,0);B.path({a-6,c-2,a-1,c-2,a+4,c,a+9,c});B.path({a-10,c+2,a-4,c+3})B.disc(0.52,0.56,15,true);B.disc(0.52,0.56,18)for E,s in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do J(s[1],s[2],s[3])end
return 26
end
local function dG(u,s,aZ,ds)if aZ>=3 and ds>=1958 and u%5==0 then au(0.2,0.24,0.8,0.56,54,8,7);J(0.84,0.8,12);J(0.5,0.86,13);return 56
elseif aZ>=3 and u%5<=1 or aZ==2 and u%6==0 then
au(0.14,0.2,0.84,0.5,32,4,8);J(0.3,0.76,13);J(0.62,0.8,14);B.car(0.5,0.95,true);return 36
elseif aZ>=2 and u%5==2 then
for g=2,0,-1 do a_(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end
J(0.36,0.84,10);J(0.74,0.86,11);return 30
elseif u%5==3 then
J(0.84,0.72,15);a_(0.16,0.2,0.5,0.42,13,11,u%2==0 and'u'or'v',3);cY(0.14,0.72,0.56,0.9,7);return 30
elseif u%5==4 then
a_(0.52,0.5,0.34,0.32,9,9,'u',2);a_(0.14,0.16,0.34,0.34,10,9,'v',1);J(0.8,0.26,14);J(0.24,0.78,12);return 28
end
J(0.18,0.8,13);a_(0.28,0.24,0.5,0.4,12,11,'u',3);cG(0.1,0.12,0.92,0.92);return 28
end
local function eg(u,fa)
local _={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,s in ipairs(_)do if not(fa and(g+u)%2==0 or B.lod>0 and g%3==2)then J(s[1],s[2],15+(u*7+g*5)%7,(u+g*3)%5<3)end end
return 26
end
local function dJ(u)local o=u%3
if o==0 then cY(0.1,0.1,0.9,0.9,9)elseif o==1 then local i={};for g=0,9 do local w=0.1+g*0.09;local m,q=0.1,0.9;if g%2==1 then m,q=q,m end;for E,k in ipairs({m,w,0,q,w,0})do i[#i+1]=k end end;ab(i)else for g=0,2 do for j=0,2 do if(g+j)%2==0 then aJ(0.22+g*0.28,0.22+j*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function dh(u)local function cP(I,aI,S,av,p,ez)local i,Q={I,aI,0},{}for g=0,p do local j=g/p;local ao=g%2==0 and 15-(u+g)%3*3 or 5+(u+g)%4*2;for E,k in ipairs({I+(S-I)*j,aI+(av-aI)*j,ao})do i[#i+1]=k end end
for E,k in ipairs({S,av,0,I,aI,0})do i[#i+1]=k end
ab(i)if ez then local m,q,s,C={ah(I,aI,0)},{ah(S,av,0)},{ah(S,av,8)},{ah(I,aI,8)};B.hatch(m[1],m[2],q[1],q[2],s[1],s[2],C[1],C[2],3)end
c0(i)end
for g=0,3 do local a,c=ah(0.2+g*0.2,0.84+(g%2)*0.06,0);B.path({a-4,c,a-1,c-4,a+3,c-3,a+5,c,a-4,c})end
cP(0.2,0.66,0.72,0.66,4);cP(0.72,0.66,0.72,0.2,3,true)ab({0.3,0.3,0,0.6,0.5,16});cP(0.2,0.2,0.2,0.62,3);cP(0.2,0.2,0.72,0.2,4)return 24
end
local function dp(u)for g=0,3 do local a,c=ah(0.25+(g*37+u*13)%50/100,0.25+(g*23+u*29)%55/100,0);B.path({a-4,c-4,a-1,c,a-1,c-6,a,c,a+3,c-5})end;return 6 end
local function ff(u)for g=0,2 do local a,c=ah(0.3+g*0.2,0.7-g*0.22+(u+g)%3*0.1,0);B.path({a-12,c,a-7,c-2,a-2,c,a+3,c-2,a+8,c})end;return 2 end
local function fi()ab({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ab({0.3,0.3,55,0.3,0.3,34})
an(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do ab({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
ab({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ab({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,c=ah(0.46,0.86,0);B.path({a-9,c,a-3,c-5,a+3,c-5,a+9,c,a-9,c});return 60
end
local function eY(o)local d3=o and b.Home and b.Home.shape and b.Home.shape(o)or{2}local n,k=#d3,0
for E,p in ipairs(d3)do k=H(k,p)end
local C=0.16+k*0.11
local c5=4+n*9
local I=0.5-C/2
if o and b.Market and not b.Market.hasYard(o)then au(0.18,0.2,0.8,0.56,36,4,7);J(0.4,0.8,12)
return 40 end
J(0.88,0.78,14);bd(I,0.24,I+C,0.62,c5,10);an(I,0.24,I+C,0.62,0,c5,{nl=N(8,k+1),fl=n,wh=5});cY(0.16,0.74,0.6,0.9,7)return c5+14
end
aF.KIND=X
local function eH(d,i,l,f)local u=am(d*43+l,841,1000)local aZ=i.class or 1
if f.t=='obj'then local n=X[f.k];local o=20;if not f.open then bi()end;if n then o=n(u,b.year,aZ,not f.open)end;return o end
if f.t=='own'then
local j=f.o
if j.w and j.k=='raze'then ab({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});ab({0.4,0.26,47,0.4,0.26,26});return H(52,dh(u))end
if j.w then return fi()end
if j.k=='m'then local g=tonumber(j.s)or j.s;if g=='homes'or g=='social'then au(0.12,0.5,0.86,0.74,26,3,8);au(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(X[g]or X[20])(u,b.year,aZ)end
if j.k=='firm'then
for E,n in ipairs(b.Biz.firms)do if n.id==j.f then local g=not b.Biz.retail(n)and 13 or n.fmt==1 and 21 or 19;return X[g](u,b.year,aZ,n.cond<=0 or n.conserved)end end
return dp(u)elseif j.k=='shop'then B.smoke(0.8,0.3,40,7);aJ(0.8,0.3,3,2,0,40);bI(0.1,0.16,0.4,0.84,13,9,'v');an(0.1,0.16,0.4,0.84,0,13,{nl=2});bI(0.42,0.4,0.72,0.84,13,9,'v');an(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif j.k=='store'then bI(0.1,0.16,0.88,0.7,15,10,'u',4);ab({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});an(0.1,0.16,0.88,0.7,0,15,{});B.car(0.5,0.88,true);return 30
elseif j.k=='block'then local p=#j.g;au(0.14,0.2,0.84,0.6,p*10+4,p,7,3);if math.abs(j.g[1][1])>=2 and math.abs(j.g[1][1])<=4 then dA(0.2,0.78,0.6,9)end;B.car(0.5,0.92,true);return p*10+8
elseif j.k=='rent'then au(0.14,0.2,0.84,0.6,38,4,8,3);J(0.4,0.86,12);return 42
elseif j.k=='home'then
return eY(b.Works.homeAt(d,l))end
local a,c=ah(0.5,0.78,0);B.path({a,c,a,c-12,a-9,c-12,a-9,c-20,a+9,c-20,a+9,c-12,a,c-12});B.mark({a-9,c-20,a+9,c-20,a+9,c-12,a-9,c-12})cG(0.08,0.08,0.93,0.93)if j.b=='house'then return dG(u,4,aZ,b.year)elseif j.b=='wood'then return eg(u)elseif j.b=='ruin'then return dh(u)elseif j.b=='field'then return dJ(u)
elseif j.b=='bld'and X[j.bk]then bi();return X[j.bk](u,b.year,aZ,true)or 20 end
return 20
end
if X[f.t]then return X[f.t](u,b.year,aZ)end
if f.t=='wood'then return eg(u)elseif f.t=='field'then return dJ(u)elseif f.t=='ruin'then return dh(u)elseif f.t=='house'then return dG(u,f.c or 5,aZ,b.year)end
return dp(u)end
local function e_(d,i,C,l,L)local u=am(d*53+C*400+(l+9)*20+L+9,843,1000)if C==3 and L-l>=6 or C~=3 and(i.class or 1)<=2 and i.river and L-l>=8 then return ff(u)end
if u%3==0 then dp(u)end
end
local el={[3]=1,[6]=1,hall=1}local function cz(d,i,C,af)
B.begin(0,b8,479,cs,aU,ba,cS,cT)local bU={}for a8=18,-8,-1 do
for l=H(-5,a8-11),N(11,a8+5)do
local L=a8-l
local a,c=cS+(l-L)*aU,cT+(l+L+1)*ba
if a>-aU and a<480+aU and c>b8-ba and c<cs+ba+30 then
B.at(l,L)if l>=0 and l<aL and L>=0 and L<aL then
local p=(C-1)*aL*aL+L*aL+l+1
bU[L*aL+l+1]=eH(d,i,p,af[p])or 10
ab({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(B.lod>1 and(l+L)%2==0)then e_(d,i,C,l,L)end
end
end
end
B.at(0,0)if not i.ghost then
for g=0,3 do B.car(0.6+(d*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for E,m in ipairs({2.96,3.04})do ab({m,6,0,m,11,0});ab({m,0,0,m,-6,0});ab({6,m,0,11,m,0});ab({0,m,0,-6,m,0})end
end
return B.tidy(),bU
end
function aF.draw(d,C,af)local s=aF.cache
if not s or s.plan~=af or s.d~=C or s.cid~=d then
local i=F.Cities()[d]
local U,bU
for eT=0,3 do B.lod=eT;U,bU=cz(d,i,C,af);if#U<=800 then break end end
B.lod=0
s={plan=af,d=C,cid=d,out=U,tall=bU}aF.cache=s
end
B.show(s.out)return s
end
function aF.spot(p)local l,L=(p-1)%aL,A((p-1)/aL);return cS+(l-L)*aU,cT+(l+L+1)*ba end
function aF.touch(a,c)local bU=aF.cache and aF.cache.tall or{}for a8=2*aL-2,0,-1 do
for l=H(0,a8-aL+1),N(aL-1,a8)do
local p=(a8-l)*aL+l+1
local aQ,cC=aF.spot(p)local bH=math.abs(a-aQ)if bH<=aU and c<=cC+ba*(1-bH/aU)and c>=cC-H((bU[p]or 0)*(bH<aU*0.62 and 1 or 0),ba*(1-bH/aU))then return p end
end
end
end
function aF.pick(p)local a,c=aF.spot(p)local o=aF.cache and aF.cache.tall[p]or 20
b.g:polyline({a-aU+3,c,a,c-ba+3,a+aU-3,c})for j=0,3 do b.g:polyline({a-aU+1+j,c,a,c+ba-1-j,a+aU-1-j,c})end
local b4=H(b8+24,c-o-4)local t,at={},false
for g=0,16 do
local k=g<=7 and g or A((7.5*7.5-(g-9)*(g-9))^0.5+0.5)if g>7 then k=H(0,k)end
local m,q=a-k,a+k
if at then m,q=q,m end;at=not at
t[#t+1]=m;t[#t+1]=b4-g;t[#t+1]=q;t[#t+1]=b4-g
end
b.cut(a-9,b4-18,19,13);b.g:polyline(t);b.cut(a-2,b4-12,5,5)end
function aF.label(p,u,V)
local a,c=aF.spot(p)local k=15+A(utf8.len(u)*9.6)local cJ,b1=aM(a-A(k/2),2,478-k),c+ba-15
if b1+20>cs then b1=cs-20 end
b.cut(cJ,b1,k,19);b.box(cJ,b1,k,19)if V then b.ink(cJ,b1,4,19)end
b.text(cJ+(V and 5 or 2),b1,u,k-(V and 6 or 4),16,true)end
function aF.named(f,c3)return el[f.t=='obj'and f.k or f.t]and c3 end
K.reg('townart',{reset=function()aF.cache=nil end})
end
do
local b=K.V
local A,N,H,W,aM=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local e,am=b.L,b.roll
local F,T,ad,r=b.World,b.Civic,b.Items,b.Town
local function aa(w)return e(w[1],w[2])end
local function aK()return b.elapsed or 0 end
local function a4(p)return-A(-p)end
local function cD(p)return b.Scene.dice(p)end
local x={gone={},job=nil,dir=nil}b.Works=x
local function bl(d)return b.Politics.mayorCid==d end
local function V(d)local v=r.own[d];if not v then v={};r.own[d]=v end;return v end
function x.wage(d)return aM(W((T.meanWeeklyWage(F.Cities()[d])or 30)*0.75),14,50)end
local cU={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}x.MAN=cU
function x.razeMan(f)local g=f.t=='obj'and f.k or f.t=='own'and(f.o.k=='m'and(tonumber(f.o.s)or f.o.s)or f.o.k=='lot'and(f.o.bk or f.o.b)or f.o.k)or f.t
if g=='house'then return 8+A((f.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[g]or H(4,a4((cU[g]or 16)/2))
end
function x.buildMat(d,ay)return W(ay*x.wage(d)*0.4)end
function x.razeMat(d,ay)return W(ay*x.wage(d)*0.1)end
function x.big(y)if y.pay=='city'then return nil end
local n=y.fid and x.firm(y.fid)or not y.fid and y.a=='build'and(y.key=='shop'or y.key=='store')and r.firmNear(y.cid,y.i)
return n and b.Biz.size(n)or 1
end
function x.k(y)return x.big(y)or b.Politics.k(y.cid)end
local function dT(p)local u=1;while p/u>=1000 do u=u*10 end;return W(p/u)*u end
function x.usual(d,y)local p=y.mw*x.wage(d)*1.25+y.mat;return y.pay=='city'and dT(p*b.Politics.k(d))or W(p)end
function x.plan(d,l,m,M,bQ)local f=r.plan(d)[l]local cQ=x.wage(d)local y={cid=d,i=l,a=m,key=M,pay=bQ,mw=0,mat=0}if m=='raze'or m=='move'then
local ay=x.razeMan(f)if m=='raze'then y.mw,y.mat=ay,x.razeMat(d,ay)else y.mat=W(ay*cQ*1.35);y.rmw=ay end
if f.t=='house'and bQ=='city'then y.mat=y.mat+x.comp(d,l)end
end
if m=='build'or m=='move'then
local ay
if bQ=='city'then ay=cU[tonumber(M)or M]or 20;y.mat=y.mat+x.buildMat(d,ay)if m=='build'then local v=x.razeMan(f);ay=ay+v;if f.t=='house'then y.mat=y.mat+x.comp(d,l)end end
else
local s=r.buildCost(d,M,r.firmNear(d,l))ay=H(4,W(s*0.52/cQ));y.mat=W(s*0.35)end
y.mw=y.mw+ay
end
if m=='go'then y.mw=H(1,a4(f.o.mw or 1));y.mat=0 end
return y
end
function x.comp(d,l)return W((r.landPrice(d,l)or 60)*0.6)end
local ek={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},
{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},}function x.offers(y)local U,cQ,q={},x.wage(y.cid),A(aK()/14)
local u,cy=y.cid*1000+y.i,x.k(y)local dc=x.big(y)or 1
local ay,eV=y.mw/dc,y.mat/dc
for g=1,3 do
local function v(j,p)return am(u+g*7,q*5+861+j,p)end
local p=g==1 and 1+v(1,3)or g==2 and 4+v(1,3)or 9+v(1,5)p=N(p,H(g+1,a4(ay/(g==3 and 1.2 or 2))))
local ee=H(1,a4(ay/p))local eU=g==1 and 7+v(2,8)or g==2 and 20+v(2,10)or 38+v(2,17)local aE=W(p*ee*cQ*(g==1 and 0.9 or g==3 and 1.15 or 1)*(1+eU/100)+eV)if cy>1 then aE=dT(aE*cy)end
U[g]={name=ek[g][v(3,5)],n=p,pace=p*dc,men=y.pay=='city'and W(p*H(1,cy/12))or W(p*H(1,cy/2)),weeks=ee,price=aE,first=a4(aE*0.4),k=g,
late=g==1 and 48+v(4,17)or g==2 and 22+v(4,13)or 5+v(4,8),scam=g==1 and 1+v(5,2)or g==2 and 1 or 0,early=g==1 and 0 or g==2 and 8+v(6,7)or 32+v(6,16)}end
return U
end
local function cj(f,d)if f.py=='c'then local E,fc=b.Politics.ensureCityGov(d);return fc end
local n=x.firm(f.f)
return b.person.cash+(n and H(0,n.cash)or 0)end
local function bQ(f,d,p)if f.py=='c'then b.Politics.treasury[d]=b.Politics.treasury[d]-p
else local n=x.firm(f.f);if n then b.Biz.payFrom(n,p)else b.person.cash=b.person.cash-p end end
end
function x.firm(aR)for p,n in ipairs(b.Biz and b.Biz.firms or{})do if n.id==aR then return n,p end end end
function x.away(n)local p=0
for E,f in pairs(r.own[n.cid]or{})do if f.w and f.cw and f.cw.f==n.id then p=p+f.cw.n end end
if n.b and n.b.cw then p=p+n.b.cw.n end
return N(p,n.workers or 0)end
function x.hands(d)local dC,aN
for E,n in ipairs(b.Biz and b.Biz.firms or{})do
if n.cid==d and not n.illegal and n.cond>0 then local p=(n.workers or 0)-x.away(n);if p>(aN or 0)then dC,aN=n,p end end
end
return dC,aN or 0
end
local dv=0.75
function x.crewWeeks(ay,p)return H(1,a4(ay/(p*dv)))end
function x.crew(d,l,C)local f=V(d)[l]
if not f or not f.cw then return false end
local n=x.firm(f.cw.f)if not n or C>0 and(n.workers or 0)-x.away(n)<C then return false,e(false,'There are no free workers.')end
if f.cw.n+C<0 then return false end
return K.tx(function()f.cw.n=f.cw.n+C;if f.cw.n>0 then f.w=x.crewWeeks(f.mw,f.cw.n)end;return true end)
end
function x.gains(d,g)local p=0
for E,f in pairs(r.own[d]or{})do if f.k=='m'and not f.w and f.s==tostring(g)then p=p+1 end end
local h=F.Cities()[d].services[g]return p,p*(h and not h.built and H(1,W(h.count/5))or 1)end
function x.loss(d,g)local i=F.Cities()[d]
local h=i.services and i.services[g]local a0,bj,de=0,x.gains(d,g)for M,w in pairs(x.gone[d]or{})do if w and tonumber(M:match('^(%d+):'))==g then a0=a0+1 end end
local bc=h and not h.built and(a0>0 and r.plan(d).shown[g]or N(5,h.count))or 0
return a0>0 and aM((a0-bj)/H(1,bc),0,1)or 0,a0,bj,bc,de
end
function x.lacks(d,g)return x.loss(d,g)>=1 end
local du={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function x.anger(d,l,ex)local f=r.plan(d)[l]local i=F.Cities()[d]local g=f.t=='obj'and f.k or f.t=='own'and f.o.k=='m'and(tonumber(f.o.s)or f.o.s)or f.t
if f.t=='house'then return 3+A((f.c or 5)*0.7)end
if g=='park'or g=='sq'then return 5+(i.class or 1)elseif g=='church'then return 14 elseif g=='homes'or g=='flat'or g=='social'then return 9 end
local m=du[g]if not m then return f.t=='obj'and T.private(g)and 10 or 0 end
if f.t=='obj'and not f.open then return 1 end
local E,a0,bj,bc=x.loss(d,g)local bk=bc-a0+bj-1
if f.t=='own'and bc==0 then bk=bj-1 end
local p=bk>=H(1,bc)and 1 or bk>=1 and H(2,W(m[1]/(bk+1)))or m[1]
return ex and H(1,W(p*0.6))or p
end
function x.mood(d)local p=0
for g,m in pairs(du)do local u=x.loss(d,g);if u>0 then p=p-m[2]*u end end
return p
end
function x.social(d,l)local C=F.Cities()[d].d
local dW=H(1,C.pop)return 2+W(C.poor/dW*22),W((C.rich+C.middle*0.25)/dW*(l<=36 and 26 or 12))
end
function x.can(d,l,m)local f=r.plan(d)[l]if not bl(d)then return false end
if f.t=='obj'then
if T.private(f.k)then if b.Power.dirty()and m~='close'and m~='move'then return true end;return false,e(false,'It is a private business. The town cannot pull it down.')end
if f.k>=5 and f.k<=8 or f.k==14 then return false,e(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if m=='raze'and f.t=='house'then
local E,E,cX=b.Politics.ensureCityGov(d)
if(f.c or 5)>2 and cX<50 then return false,e(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if f.t=='own'then return f.o.k=='m'and not f.o.w end
return m=='raze'and(f.t=='park'or f.t=='church'or f.t=='ruin'or f.t=='wood'or f.t=='field')
end
local function cf(f)return f.t=='obj'and f.k..':'..f.u or(f.t=='park'or f.t=='church')and f.t..':1'or nil end
local function co(d,M,w)x.gone[d]=x.gone[d]or{};x.gone[d][M]=w;if not next(x.gone[d])then x.gone[d]=nil end end
function x.drop(d,f)local g=cf(f);if g then co(d,g,'x')end end
function x.close(d,l)local aj,Q=x.can(d,l,'close');if not aj then return false,Q end
local f=r.plan(d)[l]if f.t~='obj'then return false end
local M=cf(f)local aW=(x.gone[d]or{})[M]if not aW and not f.open then return false,e(false,'It is already closed for lack of money.')end
if aW and r.grade(d,f.k,f.u)<=1 then return false,e(false,'The building has fallen apart. It can only be pulled down.')end
local p=x.anger(d,l,true)return K.tx(function()if aW then co(d,M,nil);b.Politics.changeApproval(d,2)else co(d,M,aK());b.Politics.changeApproval(d,-p)end
T.refresh();r.touch()b.log(e(false,'Mayor'),T.placeName(f.k)..(aW and e(false,': open again.')or e(false,': closed, approval -')..p..'%.'))return true
end)end
function x.start(y,ae)local d,l=y.cid,y.i
local f=r.plan(d)[l]local v
local s=V(d)[l]local aP=y.pay=='city'local n=not aP and(y.key=='shop'or y.key=='store')and r.firmNear(d,l)or nil
local bY=0
if y.a=='raze'then
if aP then local aj,Q=x.can(d,l,'raze');if not aj then return false,Q end;bY=(f.t=='ruin'or f.t=='wood'or f.t=='field')and 0 or x.anger(d,l)end
v={k='raze',to=aP and'clear'or'lot',c=s and s.c or nil,b=s and s.b or nil,bk=s and s.bk or nil}elseif y.a=='build'then
if aP then v={k='m',s=y.key};if f.t=='house'then bY=x.anger(d,l)end else v={k=y.key,f=n and n.id or nil,c=(s and s.c or 0)+x.usual(d,y)}end
elseif y.a=='move'then
local aj,Q=x.can(d,l,'move');if not aj then return false,Q end
local L=r.site(d)if not L then return false,e(false,'There is no free land left in the town.')end
v={k='m',s=y.key,mv=l,rw=y.rmw}
l=L
else v=s end
if not v then return false end
local b4=aP and'c'or nil
local ca={py=v.py or b4,f=v.f or n and n.id}local bG=ae.crew and y.mat or ae.first
if cj(ca,d)<bG then return false,(ca.py=='c'and e(false,'The treasury has ')..b.dollars(cj(ca,d))..e(false,', you need ')or e(false,'You need '))..b.dollars(bG)..'.'end
local bJ
if ae.crew then
local aN
bJ,aN=x.hands(d)if aP or not bJ or ae.crew>aN then return false,e(false,'There are no free workers.')end
end
return K.tx(function()bQ(ca,d,bG)v.py=ca.py
v.mw=y.mw;v.st=nil
if ae.crew then v.cw={f=bJ.id,n=ae.crew};v.ct=nil;v.w=x.crewWeeks(y.mw,ae.crew)
else
local by=ae.price-ae.first
v.cw=nil;v.w=ae.weeks
v.ct={n=aa(ae.name),p=ae.pace or ae.n,r=by,q=a4(by/ae.weeks),d=ae.late,s=ae.scam,e=ae.early,t=ae.weeks}end
if y.a=='raze'then
local M=cf(f)if M then co(d,M,'x')end
if not aP and f.t=='own'then
local j=f.o
if j.k=='home'then local o=x.homeAt(d,l);if o then ad.removeProp(d,o)end
elseif j.k=='shop'then local O=x.firm(j.f);if O then b.Plant.rooms(O);O.ext=H(0,(O.ext or 1)-1);b.Plant.shrink(O);v.b=nil end end
end
end
V(d)[l]=v
if bY>0 then b.Politics.changeApproval(d,-bY)end
if aP and f.t=='obj'and T.private(f.k)then b.Mayor.susp=N(100,b.Mayor.susp+14)end
r.touch();T.refresh()local az=v.k=='raze'and e(false,'demolition')or v.mv and e(false,'moving: ')..b.lower(r.ownName(v))or r.ownName(v)b.log(aP and e(false,'Mayor')or e(false,'Building'),e(false,'Started: ')..az..', '..(v.ct and v.ct.n or e(false,'own workers'))..e(false,', weeks: ')..v.w..(bY>0 and e(false,'. Approval -')..bY..'%'or'')..'.')
r.sel=l;r.d=A((l-1)/36)+1
return true
end)end
function x.homeAt(d,l)local aN,p={},0
for E,o in ipairs(ad.props(d))do if o.at==l then return o elseif not(o.at and V(d)[o.at]and V(d)[o.at].k=='home')then aN[#aN+1]=o end end
for L=1,l do local a=V(d)[L];if a and a.k=='home'and not a.w then local bL;for E,o in ipairs(ad.props(d))do if o.at==L then bL=true end end;if not bL then p=p+1 end end end
return aN[p]end
function x.tick(d,f,a6)if not f.mw then f.w=f.w-1;return f.w<=0 end
local ef=f.k=='raze'and e(false,'Demolition')or r.ownName(f)local function cL(u,e8)b.log(e(false,'Building'),ef..': '..u);if e8 and a6 and not a6.stopReason then a6.stopReason=ef..': '..u end end
if f.cw then
local n=x.firm(f.cw.f)local p=n and N(f.cw.n,n.workers or 0)or 0
f.cw.n=p
if p<=0 then return false end
f.mw=H(0,f.mw-p*dv)if f.mw<=0 then return true end
f.w=x.crewWeeks(f.mw,p)return false
end
local s=f.ct
if not s then return false end
if not s.g then
s.g=1
if cD(1000)<=s.s*10 then
cL(s.n..e(false,' vanished with the advance. Find somebody else.'),true)f.ct,f.st=nil,1
return false
end
end
local cE=N(s.q,s.r)if cE>0 then
if cj(f,d)<cE then
if not s.w then s.w=1;cL(e(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
s.w=nil;bQ(f,d,cE);s.r=s.r-cE
end
f.mw=H(0,f.mw-s.p)if f.mw>0 then
if not s.l and f.mw<=s.p and cD(100)<=s.e then
if s.r>0 then bQ(f,d,N(s.r,H(0,cj(f,d))))end
cL(s.n..e(false,': finished a week early.'))
return true
end
f.w=H(1,a4(f.mw/s.p))return false
end
if not s.l and cD(100)<=s.d then
s.l=1
local p=cD(H(1,a4(s.t/2)))f.mw=p*s.p;f.w=p
cL(s.n..e(false,' are late. More weeks: ')..p..'.',true)return false
end
return true
end
function x.cleared(d,l,f)
if f.b=='wood'and f.to=='lot'then b.person.cash=b.person.cash+6 end
V(d)[l]=f.to=='clear'and{k='clear'}or{k='lot',c=f.c}end
function x.moved(d,f)local l=f.mv
local bv=r.plan(d)[l]local M=bv and cf(bv)if M then co(d,M,'x')end
local p=H(4,N(8,f.rw or 8))
V(d)[l]={k='raze',to='clear',py='c',mw=f.rw or 8,w=a4((f.rw or 8)/p),ct={n=e(false,'The same builders'),p=p,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}f.mv,f.rw=nil,nil
end
local function ew(i,C)local d=i.id
if i.ghost or not d then return end
local a3,bR,a5=0,0,0
local cI={}for M,w in pairs(x.gone[d]or{})do local g=tonumber(M:match('^(%d+):'));if g then if not T.private(g)then cI[g]=true end elseif M=='park:1'and w then a5=a5-1 end end
for E,f in pairs(r.own[d]or{})do
if f.k=='m'and not f.w then
local g=tonumber(f.s)
if g and not T.private(g)then cI[g]=true elseif f.s=='park'then a5=a5+1 end
end
end
for g in pairs(cI)do
local bA,a0,bj,bc,de=x.loss(d,g)if bj>0 and not i.services[g]then T.newService(i,g)end
local h=i.services[g]if h then
if h.built then T.setOpen(i,g,bj)else T.setOpen(i,g,(a0>=bc and 0 or a4(h.open*(1-a0/bc)))+de)end
end
local bw=H(0,bj-a0)if g==3 then a3=a3+bw*(bc==0 and 3 or 1)-bA*4 elseif g==22 then a3=a3+bw-bA
elseif g==4 or g==11 then bR=bR+bw-bA*(g==4 and 3 or 2)elseif g==15 then a3=a3-bA;bR=bR-bA*2
elseif g==16 then a5=a5+bw-bA*3;a3=a3-bA
elseif g==17 or g==18 then a5=a5+bw-bA*(g==17 and 4 or 3)end
end
for M,bZ in pairs(r.fix[d]or{})do
if aK()-bZ<360 then
local g=tonumber(M:match('^%d+'))if g==3 or g==22 then a3=a3+0.5 elseif g==4 or g==11 then bR=bR+0.5 elseif g>=15 and g<=18 then a5=a5+0.5 end
end
end
if next(cI)then r.touch()end
local function R(n,p)if p~=0 then C[n]=aM((C[n]or 5)+A(N(3,p)+0.5),0,10)end end
R('care',a3);R('safe',bR);R('clean',a5)end
function x.tender(y)x.job=y;b.err=nil;b.screen='tender'end
local function d8(y)
if y.a=='sec'then return e(false,'Extension')end
local f=r.plan(y.cid)[y.i]if y.a=='build'then return e(false,'Build: ')..(y.pay=='city'and aa(r.MKEY[y.key][2])or({shop=e(false,'workshop'),store=e(false,'warehouse'),home=e(false,'house'),rent=e(false,'tenement')})[y.key]or b.Block.label(y.key))end
if y.a=='move'then return e(false,'Move: ')..r.nameOf(y.cid,y.i)end
if y.a=='go'then return e(false,'Finish what was begun')end
if f.t=='own'and f.o.k=='lot'and f.o.b and f.o.b~='wood'then return(f.o.b=='house'and e(false,'Pull down: ')or e(false,'Clear: '))..b.lower(aa(r.LAND[f.o.b]))end
return(f.t=='own'and f.o.b=='wood'or f.t=='wood')and e(false,'Fell the grove')or e(false,'Pull down: ')..r.nameOf(y.cid,y.i)end
local function eG()local y=x.job
if not y then b.screen='town';return end
local d=y.cid
local aP=y.pay=='city'
local dZ=V(d)[y.i]local eX=cj({py=aP and'c'or nil,f=y.fid or dZ and dZ.f or(y.key=='shop'or y.key=='store')and(r.firmNear(d,y.i)or{}).id or nil},d)b.header(d8(y),(aP and e(false,'treasury ')or e(false,'you have '))..b.dollars(eX)..e(false,' · a worker gets ')..b.dollars(x.wage(d))..e(false,'/wk'))
local function bs(ae)if y.a=='sec'then
local aj,Q=b.Plant.begin(y,ae)if aj then x.job=nil;b.screen='plant'else b.err=Q or e(false,'Not now.')end
return
end
local aj,Q=x.start(y,ae)if aj then x.job=nil;b.screen='town';r.cid=d;r.mode=nil else b.err=Q or e(false,'Not now.')end
end
local c=74
local cl=(y.a=='raze'or y.a=='build'and r.plan(d)[y.i].t=='house')and aP and x.anger(d,y.i)or 0
local bK=(r.plan(d)[y.i]or{}).t
if bK=='ruin'or bK=='wood'or bK=='field'then cl=0 end
for E,n in ipairs(x.offers(y))do
b.card(8,c,464,130)b.bold(18,c+7,aa(n.name),440,20)b.text(18,c+35,e(false,'people ')..n.men..e(false,' · weeks ')..n.weeks..e(false,' · total ')..b.dollars(n.price),440,19)b.text(18,c+61,e(false,'may be late: ')..n.late..'%'..(n.early>0 and n.weeks>1 and e(false,' · early: ')..n.early..'%'or''),440,17)
b.text(18,c+85,n.scam>0 and e(false,'may vanish')or e(false,'never let down'),270,17)b.text(18,c+106,n.scam>0 and e(false,'with the advance: ')..n.scam..'%'or e(false,'anybody'),270,17)b.btn(266,c+82,198,42,e(false,'Advance ')..b.dollars(n.first),function()
b.confirm(d8(y)..'?',aa(n.name)..e(false,': advance ')..b.dollars(n.first)..e(false,' now, the rest ')..b.dollars(n.price-n.first)..e(false,' in weekly parts.')..(cl>0 and e(false,' Approval -')..cl..'%.'or''),function()bs(n)end,e(false,'Hire'))
end)c=c+136
end
if not aP then
local n,aN=x.hands(d)b.bold(16,c+4,e(false,'With your own workers'),448,19)if n then
b.text(16,c+30,n.name..e(false,': free ')..aN..e(false,' · materials ')..b.dollars(y.mat),448,17)
local a=8
for E,p in ipairs(aN>=100 and{20,60,100}or aN>=20 and{5,10,20}or{1,3,6})do
if p==1 or p<=aN then
b.btn(a,c+54,150,50,p..e(false,' ppl · ')..x.crewWeeks(y.mw,p)..e(false,' wk'),function()bs({crew=p})end)a=a+157
end
end
b.wrap(e(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),c+112,444,20,3)
else b.wrap(e(false,'You need a business in this town with workers to spare.'),c+30,444,21,2)end
else
b.wrap((cl>0 and e(false,'People will be angry: approval -')..cl..'%. 'or'')
..(y.a=='move'and e(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or y.key=='social'and(function()local m,q=x.social(d,y.i);return e(false,'When it is finished, the poor add +')..m..e(false,'%, the well-off neighbours take -')..q..'%.'end)()
or e(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),c+6,444,22,5)end
b.bottom(b.go(y.a=='sec'and'plant'or'town'))
end
local function eD()local d,l=r.cid or F.S(b.hero),r.sel
if not d or not l or not bl(d)then b.screen='town';return end
local f=r.plan(d)[l]local ai=r.nameOf(d,l)local E,bn,cX=b.Politics.ensureCityGov(d)b.header(ai,e(false,'treasury ')..b.dollars(bn)..e(false,' · approval ')..cX..'%')
local c=76
local function ci(bN,dk,aV)b.card(8,c,464,92,aV)b.bold(18,c+8,bN,436,21)b.wrap(dk,c+37,436,22,2)c=c+100
end
local function a9(aV)return function()local aj,Q=aV();if not aj then b.err=Q or e(false,'Not now.')end end end
local aj,fg=x.can(d,l,'raze')
if not aj then b.wrap(fg or e(false,'The town can do nothing with this plot.'),84,444,25);b.bottom(b.go('town'));return end
local m=x.anger(d,l)local e1=f.t=='ruin'or f.t=='wood'or f.t=='field'local dY=x.plan(d,l,'raze',nil,'city')
local M=f.t=='obj'and tostring(f.k)or f.t=='own'and f.o.s or f.t
local aW=f.t=='obj'and x.gone[d]and x.gone[d][cf(f)]local di=f.t=='obj'and T.private(f.k)if r.MKEY[M]and not di then
local dS=x.plan(d,l,'move',M,'city')ci(e(false,'Move · about ')..b.dollars(x.usual(d,dS)),e(false,'build a new one on free land, then pull this down; nobody is hurt'),function()x.tender(dS)end)
end
if f.t=='obj'and not di then
local h=r.grade(d,f.k,f.u)if f.open and h<9 then ci(e(false,'Repair · ')..b.dollars(r.fixCost(d,f.k,h)),e(false,'condition ')..h..e(false,'/10, will rise by 4; approval +2%'),a9(function()return r.repair(d,f.k,f.u)end))end
if aW then ci(e(false,'Open again'),e(false,'condition ')..h..e(false,'/10, approval +2%; the service will cost money again'),a9(function()return x.close(d,l)end))elseif f.open then ci(e(false,'Close · approval -')..x.anger(d,l,true)..'%',e(false,'free and saves the budget, but the building decays and falls apart in about two years'),a9(function()return x.close(d,l)end))end
end
local e9=e1 and e(false,'nobody minds')or e(false,'approval -')..m..'%'local et=di and e(false,'; the owner will complain, auditors may notice')or f.t=='obj'and m>=5 and e(false,'; the town has no other')or f.t=='house'and e(false,'; the price includes paying off the tenants')or''
ci(e(false,'Pull down · about ')..b.dollars(x.usual(d,dY)),e9..et,function()x.tender(dY)end)b.wrap(e(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),c+6,444,23,3)
b.bottom(b.go('town'))end
K.reg('works',{reset=function()x.gone,x.job={},nil end,city_mod=ew,extra=function()return{g=x.gone}end,setExtra=function(a)x.gone,x.job=a.g or{},nil;if next(x.gone)and#F.Cities()>0 then T.refresh();r.touch()end end,
screens={tender=eG,orders=eD},})
end
do
local b=K.V
local A,N,H,W,aM=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local e,am=b.L,b.roll
local F,T,cu,ad,aq=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function aa(w)return e(w[1],w[2])end
local function ep(h)return b.Town and b.Town.word(h)or''end
local ac={sold={},seen={}}b.Market=ac
local function aK()return b.elapsed or 0 end
local ct={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}ac.CARS=ct
local en={cart=2,car=6,boat=15}function aq.spec(w)return ct[w.m or en[w.kind]or 2]end
function aq.name(w)local u=ct[w.m or 0]return u and aa(u[3])or w.kind=='car'and e(false,'Automobile')or w.kind=='cart'and e(false,'Cart')or e(false,'Boat')
end
function aq.hexHours(w,eM)local u=aq.spec(w);return u[eM and 8 or 7]end
function aq.tank(w)return H(1,aq.spec(w)[10])end
function aq.fixCost(w)local eL=ad.ownedHome[F.S(b.hero)or 0]return H(4,W(aq.spec(w)[6]*0.045*(b.Home.has(eL,'garage')and 0.5 or 1)))
end
function aq.value(w)return H(3,W(aq.spec(w)[6]*(0.1+0.055*w.cond)))end
local function dD(C)return A(aK()/C)+(b.year or 0)*3 end
local dx={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function ac.vehicles(d)local i=F.Cities()[d]if not i or i.ghost then return{}end
local q,U=dD(14),{}local cA={}local d4=false
for E,s in ipairs(i.cells)do for C=1,6 do local p=F.near(s,C);if p and F.W(p)~=nil then d4=true end end end
for E,u in ipairs(ct)do
if b.year>=u[4]and b.year<=u[5]+22 and(u[2]~='boat'or d4)then cA[#cA+1]=u end
end
local p=3+N(3,i.class)local cr={}for g=1,p do
local u=cA[am(d*71+g,q+91,#cA)]if u and not cr[u[1]]then
cr[u[1]]=true
local be=b.year<=u[5]and am(d*73+g,q+92,3)==1 and(u[2]~='car'or i.class>=2)
local bF=be and 10 or 1+am(d*79+g,q+93,8)local d1=be and 10 or N(9,bF+am(d*83+g,q+94,3)-1)local bv=b.year>u[5]and 0.8 or 1
local aE=H(4,W(u[6]*(be and 1 or(0.16+0.065*d1))*bv*(88+am(d*89+g,q+95,27))/100))local M=d..':'..q..':'..u[1]
if not ac.sold[M]then U[#U+1]={s=u,new=be,cond=bF,said=d1,price=aE,key=M,who=dx[am(d+g*7,q+96,#dx)]}end
end
end
return U
end
function ac.sharp(t)return cu.craftLevel(t,6)>=20 or cu.craftLevel(t,19)>=20 end
function ac.buyVehicle(f)
local t=b.person
if t.cash<f.price then return false,e(false,'You are short of ')..b.dollars(f.price-t.cash)..'.'end
return K.tx(function()t.cash=t.cash-f.price
ac.sold[f.key]=aK()local cO=1
for E,w in ipairs(aq.vehicles)do cO=H(cO,w.id+1)end
aq.vehicles[#aq.vehicles+1]={id=cO,kind=f.s[2],hex=b.hero,cond=f.cond,fuel=f.s[2]=='car'and A(f.s[10]/(f.new and 1 or 3))or 0,m=f.s[1]}aq.activeVid=cO;aq.syncHere()b.log(e(false,'Purchase'),aa(f.s[3])..', '..b.dollars(f.price)..'.')
if f.said>f.cond then b.err=e(false,'It turned out the condition is not ')..f.said..e(false,' but ')..f.cond..'/10.'end
return true
end)end
function ac.sellVehicle(w)local ce=aq.value(w)return K.tx(function()b.person.cash=b.person.cash+ce
for g,O in ipairs(aq.vehicles)do if O==w then table.remove(aq.vehicles,g);break end end
aq.activeVid=0;aq.syncHere();F.updateRoutes()b.err=e(false,'Sold for ')..b.dollars(ce)..'.'return true
end)end
local function ev(a,c,u)
local aA,bf=F.Art,b.oy
c=c+bf;b.oy=0
local aR,g=u[1],u[2]local function bC(aQ,v)aA.stroke({aQ-v,c,aQ-A(v*0.7),c-A(v*0.7),aQ,c-v,aQ+A(v*0.7),c-A(v*0.7),aQ+v,c,aQ+A(v*0.7),c+A(v*0.7),aQ,c+v,aQ-A(v*0.7),c+A(v*0.7),aQ-v,c});aA.ink(aQ-1,c-1,3,3)end
if aR==1 or aR==9 then
bC(a+12,10);bC(a+46,10)aA.stroke({a+12,c,a+22,c-16,a+40,c-16,a+28,c,a+12,c,a+22,c-16,a+20,c-20,a+26,c-20,a+22,c-16,a+28,c,a+40,c-16,a+46,c,a+39,c-22,a+45,c-24})if aR==9 then aA.ink(a+24,c-12,14,9);aA.ink(a+18,c-22,18,4)end
elseif g=='cart'then
bC(a+14,9);bC(a+46,9)aA.stroke({a+4,c-10,a+58,c-10,a+62,c-22,a+2,c-22,a+4,c-10,a+4,c-16,a+60,c-16})if aR==4 then aA.stroke({a+4,c-22,a+6,c-38,a+20,c-43,a+44,c-43,a+58,c-38,a+60,c-22,a+44,c-22,a+44,c-43,a+20,c-43,a+20,c-22})elseif aR==3 then aA.stroke({a+4,c-22,a+8,c-36,a+30,c-38,a+34,c-30,a+14,c-22})end
aA.stroke({a+60,c-14,a+74,c-12})elseif g=='boat'then
aA.stroke({a+2,c-8,a+70,c-8,a+60,c+4,a+12,c+4,a+2,c-8,a+12,c-4,a+66,c-4})if aR==16 then aA.stroke({a+34,c-8,a+34,c-44,a+60,c-12,a+34,c-12,a+34,c-40,a+14,c-12,a+34,c-12})elseif aR==17 then aA.stroke({a+24,c-8,a+28,c-20,a+46,c-20,a+50,c-8,a+37,c-8,a+37,c-20})end
aA.stroke({a-2,c+8,a+8,c+6,a+18,c+8,a+28,c+6,a+38,c+8,a+48,c+6,a+58,c+8,a+70,c+6})elseif aR==8 or aR==14 then
bC(a+14,8);bC(a+58,8)aA.stroke({a+2,c-5,a+2,c-30,a+42,c-30,a+42,c-5,a+2,c-5,a+2,c-22,a+42,c-22,a+42,c-14,a+2,c-14})aA.stroke({a+44,c-5,a+44,c-28,a+58,c-28,a+63,c-16,a+72,c-14,a+72,c-5,a+44,c-5});aA.stroke({a+48,c-17,a+48,c-24,a+56,c-24,a+59,c-17,a+48,c-17})
else
local bu=aR==13 or aR==10 or aR==12
bC(a+15,8);bC(a+56,8)aA.stroke({a+2,c-4,a+2,c-15,a+14,c-18,a+20,c-(bu and 29 or 33),a+(bu and 42 or 46),c-(bu and 29 or 33),a+(bu and 52 or 48),c-18,a+70,c-14,a+72,c-4,a+2,c-4,a+2,c-10,a+72,c-10})aA.stroke({a+19,c-18,a+23,c-27,a+32,c-27,a+32,c-18,a+19,c-18});aA.stroke({a+35,c-18,a+35,c-27,a+42,c-27,a+46,c-18,a+35,c-18})
end
b.oy=bf
end
local function eA()local d,t=F.S(b.hero),b.person
local i=d and F.Cities()[d]if not i or i.ghost then b.screen='map';return end
b.header(e(false,'Vehicle market'),e(false,'Wallet ')..b.dollars(t.cash)..e(false,' · offers change every two weeks'))
local _=ac.vehicles(d)if#_==0 then b.wrap(e(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local m,q=b.pager(632,#_,4)for g=m,q do
local f=_[g]
local u,c=f.s,70+(g-m)*138
local bL=f.new or ac.sharp(t)or ac.seen[f.key]b.card(8,c,464,132)ev(20,c+56,u)b.bold(108,c+8,aa(u[3]),240,20)b.bold(352,c+8,b.dollars(f.price),112,20,true)b.text(108,c+34,f.new and e(false,'new, 10/10')or bL and(e(false,'checked: ')..f.cond..'/10')or(e(false,'the owner says ')..f.said..'/10'),250,17)
b.text(108,c+56,aa(u[13])..(f.new and''or' · '..aa(f.who)),356,16)b.text(18,c+80,e(false,'cargo +')..u[11]..e(false,' kg')..(u[10]>0 and e(false,' · tank ')..u[10]or''),216,16)b.text(18,c+102,e(false,'an hour: ')..A(5/u[8]+0.5)..e(false,' km on a road'),216,16)
if not bL then
b.btn(236,c+80,112,46,e(false,'Check $3'),function()if t.cash<3 then b.err=e(false,'You need $3.');return end
K.tx(function()t.cash=t.cash-3;ac.seen[f.key]=aK()end)b.err=f.cond<f.said and e(false,'The mechanic shook his head: really ')..f.cond..'/10.'or e(false,'The mechanic nodded: the owner is honest.')
end)end
b.btn(352,c+80,112,46,e(false,'Buy'),function()b.confirm(e(false,'Buy: ')..aa(u[3])..'?',e(false,'Price ')..b.dollars(f.price)..e(false,', condition ')..(bL and f.cond or f.said)..'/10'..(bL and''or e(false,' by the owner\'s word'))..e(false,'. You have ')..b.dollars(t.cash)..'.',function()
local aj,Q=ac.buyVehicle(f);if aj then b.open('transit',2)else b.err=Q end
end,e(false,'Buy'))end)end
b.bottom(b.go('transit'))end
local bo={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}ac.HOMES=bo
function ac.homeName(o)return o and o.tp and bo[o.tp]and aa(bo[o.tp][1])or e(false,'Own house')end
function ac.hasYard(o)return not o.tp or bo[o.tp]==nil or bo[o.tp][4]end
function ac.homes(d)local i=F.Cities()[d]local cx=i and not i.ghost and ad.homePrice(i)if not cx then return{}end
local q,U,cr=dD(28),{},{}for g=1,3+N(3,i.class)do
local b5=am(d*61+g,q+71,#bo)local ea=am(d*71+g,q+74,#bo[b5][8])local o=bo[b5]if i.class>=o[6]and not cr[b5]then
cr[b5]=true
local bF=1+am(d*67+g,q+72,9)local M='h'..d..':'..q..':'..b5
if not ac.sold[M]then
local df=0
for E,j in ipairs(o[8][ea])do df=df+j end
U[#U+1]={tp=b5,h=o,shape=o[8][ea],rooms=df,cond=bF,key=M,price=H(20,W(cx*o[2]*(0.34+0.07*bF)*(90+am(d+g,q+73,21))/100))}end
end
end
table.sort(U,function(a,c)return a.price<c.price end)
return U
end
function ac.buyHome(d,f)local t,i=b.person,F.Cities()[d]if t.cash<f.price then return false,e(false,'You are short of ')..b.dollars(f.price-t.cash)..'.'end
return K.tx(function()t.cash=t.cash-f.price
local ck=W((T.monthlyRoomRent(i)or 40)*f.h[2])
local aX={}for g in pairs(f.h[5])do aX[g]=1 end
local be={cond=f.cond,upkeep=H(4,W(ck*0.18)),tenant=false,rentRate=ck,tp=f.tp,f=f.h[2],up=aX}b.Home.rooms(be,f.shape)for l,o in pairs(b.Owner.notice(d))do if o~=true and o.key==f.key then be.at=l end end
b.estate=ad.addProp(d,be)if be.at then b.Town.own[d]=b.Town.own[d]or{};b.Town.own[d][be.at]={k='home'};b.Town.touch()end
ac.sold[f.key]=aK()b.log(e(false,'Home'),aa(f.h[1])..', '..F.title(i)..e(false,': bought for ')..b.dollars(f.price)..'.')
return true
end)end
local function dM(a,c,bS,aT)b.House.facade(a,c,bS,aT)end
local function eC()local d,t=F.S(b.hero),b.person
local i=d and F.Cities()[d]if not i or i.ghost then b.screen='map';return end
b.header(e(false,'Homes for sale'),F.title(i)..e(false,' · wallet ')..b.dollars(t.cash)..e(false,' · new every month'))
local _=ac.homes(d)if#_==0 then b.wrap(e(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local m,q=b.pager(632,#_,4)for g=m,q do
local f=_[g]local c=70+(g-m)*138
b.card(8,c,464,132)
dM(14,c+84,f.shape,f.h[4])b.bold(104,c+8,aa(f.h[1]),250,20)b.bold(356,c+8,b.dollars(f.price),108,20,true)b.text(104,c+34,e(false,'rooms ')..f.rooms..(#f.shape>1 and e(false,', floors ')..#f.shape or'')..e(false,' · cond. ')..f.cond..'/10'..(f.h[4]and e(false,' · yard')or''),356,17)
b.text(104,c+56,aa(f.h[7]),356,16)local a={}for E,D in ipairs(b.Home and b.Home.UP or{})do if f.h[5][D[1]]then a[#a+1]=b.lower(b.Home.upName(D,d))end end
for E,D in ipairs(b.Home and b.Home.ROOMS or{})do if f.h[5][D[1]]then a[#a+1]=b.lower(aa(D[2]))end end
b.text(18,c+94,#a>0 and e(false,'included: ')..table.concat(a,', ')or f.cond<4 and e(false,'needs a lot of repair')or'',326,16)
b.btn(352,c+80,112,46,e(false,'Buy'),function()b.confirm(e(false,'Buy: ')..aa(f.h[1])..'?',e(false,'Price ')..b.dollars(f.price)..e(false,', condition ')..f.cond..e(false,'/10. You have ')..b.dollars(t.cash)..'.',function()
local aj,Q=ac.buyHome(d,f);if aj then b.screen='estate'else b.err=Q end
end,e(false,'Buy'))end)end
b.bottom(b.go('housing'))end
local function eB()local o,d=b.Home.target()if not o then b.screen=F.S(b.hero)and'housing'or'map';return end
local t,i=b.person,F.Cities()[d]
local aX=o.up or{}local dP=o==ad.ownedHome[d]and t.housing=='own'b.header(ac.homeName(o),F.title(i)..e(false,' · condition ')..o.cond..'/10 · '..ep(o.cond))b.card(8,72,464,96)dM(14,160,b.Home.shape(o),ac.hasYard(o))
b.text(116,82,e(false,'Upkeep $')..H(1,W(o.upkeep/4))..e(false,' a week'),348,18)b.text(116,108,e(false,'Would sell for ')..b.dollars(ad.homeValue(d,o)),348,18)b.bold(116,134,o.tenant and(o.cond>=3 and e(false,'Income $')..ad.rentIncome(o,i)..e(false,' a week')or e(false,'No tenants: needs repair'))or dP and e(false,'You live here')or e(false,'Empty'),348,19)
b.bold(16,182,e(false,'How it is used'),448,19)local function c7(c,ch,bN,dk,aV)b.card(8,c,464,58,aV)if ch then b.box(11,c+3,458,52);b.box(12,c+4,456,50)end
b.bold(20,c+6,(ch and'● 'or'')..bN,440,19)b.text(20,c+32,dk,440,16)end
c7(210,dP,e(false,'I live here'),e(false,'your own home: +75 energy, stress -8 a night'),function()if b.Home.ownRooms(o)==0 then b.err=e(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
K.tx(function()ad.moveInto(d,o)end)end)c7(274,o.tenant and o.mode==nil,e(false,'Let to a family'),'$'..ad.rentIncome(o,i,'family')..e(false,' a week, calm wear'),function()if o.cond<3 then b.err=e(false,'Repair first: at least 3/10.');return end
K.tx(function()o.tenant,o.mode=true,nil;ad.syncHousing()end)if t.housing=='none'then b.err=e(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local cZ=b.Home.roomIncome(o,i)c7(338,o.tenant and o.mode~=nil,e(false,'Let room by room'),cZ>0 and('$'..cZ..e(false,' a week, rooms let: ')..b.Home.count(o,'rent')+b.Home.count(o,'dorm')+b.Home.count(o,'shop')+b.Home.count(o,'plant'))or e(false,'first set rooms aside for it'),function()
if o.cond<3 then b.err=e(false,'Repair first: at least 3/10.');return end
local function ch()K.tx(function()o.tenant,o.mode=true,'rooms';ad.syncHousing()end)end
if cZ>0 then ch()else
local p,aE,bs=b.Home.allLet(o,'rent')
b.confirm(e(false,'Turn every room into one to let?'),e(false,'Rooms: ')..p..e(false,', price ')..b.dollars(aE)..e(false,'. One by one they can be changed in Rooms.'),function()if bs()then ch()end end,e(false,'Do it'))
end
end)b.btn(8,408,228,56,e(false,'Repair $')..ad.repairCost(d,o)..' (+1)',function()local s=ad.repairCost(d,o)if o.cond>=10 then b.err=e(false,'It is in top condition.');return end
if t.cash<s then b.err=e(false,'Not enough money.');return end
K.tx(function()t.cash=t.cash-s;o.cond=o.cond+1;o.wear=0 end)end)b.btn(244,408,228,56,e(false,'Rooms')..': '..b.Home.total(o),b.go('home_up'))if not aX.furn then b.btn(8,470,464,52,e(false,'Furniture for tenants · $22 (+20% rent)'),function()b.Home.buildKey('furn')end)
else b.text(16,484,e(false,'Furnished for tenants: +20% rent.'),448,18)end
b.btn(8,530,464,52,e(false,'Sell for ')..b.dollars(ad.homeValue(d,o)),function()local w=ad.homeValue(d,o)b.confirm(e(false,'Sell it?'),ac.homeName(o)..e(false,'. You will get ')..b.dollars(w)..e(false,'. The deal cannot be undone.'),function()
K.tx(function()t.cash=t.cash+w;ad.removeProp(d,o);b.estate=nil;b.log(e(false,'Home'),ac.homeName(o)..', '..F.title(i)..e(false,': sold for ')..b.dollars(w)..'.')end)b.open('housing',2)end,e(false,'Sell'))end)b.wrap(e(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
b.bottom(function()b.open('housing',2)end)end
K.reg('market',{reset=function()ac.sold,ac.seen={},{}end,week_end=function()for E,i in ipairs({ac.sold,ac.seen})do for g,C in pairs(i)do if aK()-C>60 then i[g]=nil end end end
for E,w in ipairs(aq.vehicles)do
local o=ad.ownedHome[F.S(w.hex)or 0]if not b.Home.has(o,'garage')then
w.wear=(w.wear or 0)+1
if w.wear>=20 then w.wear=0;w.cond=H(1,w.cond-1)end
end
end
end,extra=function()local ec,dN={},{}for E,w in ipairs(aq.vehicles)do ec[w.id]={m=w.m,w=w.wear}end
for d,o in pairs(ad.ownedHome)do dN[d]={t=o.tp,f=o.f,m=o.mode,r=o.r,a=o.at}end
return{v=ec,h=dN,s=ac.sold,e=ac.seen}end,setExtra=function(a)ac.sold,ac.seen=a.s or{},a.e or{}for E,w in ipairs(aq.vehicles)do local m=a.v and a.v[w.id];if m then w.m,w.wear=m.m,m.w end end
for d,m in pairs(a.h or{})do local o=ad.ownedHome[d];if o then o.tp,o.f,o.mode,o.r,o.at=m.t,m.f,m.m,m.r,m.a end end
end,screens={cars=eA,homes=eC,estate=eB},})
end
do
local b=K.V
local B,aC=b.Iso,b.Home
local A,N,H,W,aM=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local e,am=b.L,b.roll
local F,ad=b.World,b.Items
local function aa(w)return e(w[1],w[2])end
local G={f=1,c=1,up=nil,pick=false}
b.House=G
local z,bP,J=B.path,B.mark,B.tree
local function P(a,c,k,o)z({a,c,a+k,c,a+k,c+o,a,c+o,a,c});bP({a,c,a+k,c,a+k,c+o,a,c+o})end
local function ag(a,c,k,o)local t,at={},false
if k>=o then for g=0,o-1 do local m,q=a,a+k-1;if at then m,q=q,m end;at=not at;t[#t+1]=m;t[#t+1]=c+g;t[#t+1]=q;t[#t+1]=c+g end
else for g=0,k-1 do local m,q=c,c+o-1;if at then m,q=q,m end;at=not at;t[#t+1]=a+g;t[#t+1]=m;t[#t+1]=a+g;t[#t+1]=q end end
z(t);bP({a,c,a+k-1,c,a+k-1,c+o-1,a,c+o-1})end
local function a7(a,c,k,o,dj)B.hatch(a,c,a+k,c,a+k,c+o,a,c+o,dj or 3)end
local function dg(a,c,k,o,dj)B.hatch(a,c,a,c+o,a+k,c+o,a+k,c,dj or 3)end
local function br(a,c,v)local t,at={},false
for g=-v,v do local j=A((v*v-g*g)^0.5+0.5);local m,q=a-j,a+j;if at then m,q=q,m end;at=not at;t[#t+1]=m;t[#t+1]=c+g;t[#t+1]=q;t[#t+1]=c+g end
z(t);bP({a-v,c-v,a+v,c-v,a+v,c+v,a-v,c+v})end
local function bz(a,c,v)local t={};for g=0,10 do local m=g*math.pi/5;t[#t+1]=a+v*math.cos(m);t[#t+1]=c+v*math.sin(m)end;z(t)end
local function bm(a,h,d6)br(a,h-(d6 and 15 or 20),2)if d6 then ag(a-2,h-12,5,7);z({a+2,h-6,a+7,h-6,a+7,h,a+8,h,a+8,h-7,a+2,h-7})
else ag(a-2,h-17,5,9);z({a-2,h-8,a-2,h,a-1,h,a-1,h-8,a+2,h-8,a+2,h,a+1,h,a+1,h-8})end
end
local function dV(a,c,k,o)z({a+2,c+o-3,a+k*0.4,c+4,a+k*0.6,c+o-5,a+k*0.75,c+5,a+k-2,c+o-3});P(a,c,k,o)end
local function dq(a,c,k,o)z({a+k/2,c,a+k/2,c+o,a+k/2,c+o*0.4,a,c+o*0.4,a+k,c+o*0.4})
z({a+1,c,a+4,c+o*0.5,a+1,c+o,a+2,c,a+1,c+o});z({a+k-1,c,a+k-4,c+o*0.5,a+k-1,c+o,a+k-2,c,a+k-1,c+o})P(a,c,k,o);z({a-2,c+o+1,a+k+2,c+o+1})end
local function eR(a,c,p)z({a,c,a,c+p,a-5,c+p+5,a+5,c+p+5,a,c+p,a-3,c+p+4,a+3,c+p+4})end
local aB={}G.DRAW=aB
function aB.bed(a,k,i,h,u)local q=N(k-4,46)ag(a+2,h-20,3,20);P(a+5,h-15,9,5);a7(a+15,h-14,q-18,8,3);P(a+5,h-14,q-6,9);ag(a+q-2,h-12,2,12);z({a+5,h-4,a+q-2,h-4})if k>58 then P(a+k-12,h-11,10,11);z({a+k-7,h-11,a+k-7,h-16,a+k-11,h-16,a+k-9,h-22,a+k-5,h-22,a+k-3,h-16,a+k-7,h-16})end
dq(a+A(k/2)-7,i+6,15,17)end
function aB.kitchen(a,k,i,h,u,c8)z({a+9,h-27,a+7,h-31,a+10,h-34,a+8,h-38})ag(a+6,h-25,9,4);P(a+2,h-20,17,20);ag(a+6,h-12,9,7);z({a+4,h-16,a+17,h-16})if c8 and k>50 then P(a+21,h-33,13,33);z({a+21,h-22,a+34,h-22});ag(a+23,h-19,2,6);a,k=a+14,k-14 end
local j=a+24
if k>44 then z({j,h,j,h-13,j-2,h-13,a+k-3,h-13,a+k-3,h-14,j-2,h-14,j-2,h-13});z({a+k-6,h-13,a+k-6,h});bz(j+7,h-17,2);P(j+13,h-19,4,5)end
local c=i+15
for g=0,2 do P(a+k-8-g*7,c-6-g%2*2,4,6+g%2*2)end
z({a+k-26,c,a+k-2,c,a+k-2,c+1,a+k-26,c+1})
end
function aB.living(a,k,i,h,u)if k>60 then
if b.year>=1955 then P(a+k-17,h-20,15,12);P(a+k-15,h-18,9,8);z({a+k-10,h-20,a+k-14,h-28,a+k-10,h-20,a+k-5,h-27})else P(a+k-16,h-20,14,12);dg(a+k-14,h-18,10,8,2)end
z({a+k-15,h-8,a+k-15,h,a+k-15,h-8,a+k-4,h-8,a+k-4,h})
end
bm(a+16,h-2,true)local q=N(k-8,42)P(a+2,h-14,5,12);P(a+q-2,h-14,5,12);P(a+7,h-9,q-9,6);a7(a+8,h-19,q-11,9,5);P(a+7,h-20,q-9,12)z({a+4,h-2,a+4,h});z({a+q,h-2,a+q,h})dV(a+A(k/2)-10,i+8,20,13)end
function aB.books(a,k,i,h,u)
local q=k>52 and k-22 or k-4
if k>52 then bm(a+k-11,h-1,true);P(a+k-17,h-10,12,9);z({a+k-18,h-10,a+k-18,h-22,a+k-15,h-22,a+k-15,h-10})end
local p=H(3,A((h-i-10)/13))for g=0,p-1 do
local c=h-2-g*13
local t,at,j={},false,a+4
while j<a+q-2 do
local o=7+(j*7+g*5+u)%4
if(j+g)%11~=0 then for L=0,1 do local m,O=c,c-o;if at then m,O=O,m end;at=not at;t[#t+1]=j+L;t[#t+1]=m;t[#t+1]=j+L;t[#t+1]=O end end
j=j+3
end
z(t);z({a+2,c+1,a+q,c+1})end
z({a+2,h,a+2,h-p*13,a+q,h-p*13,a+q,h,a+q-1,h,a+q-1,h-p*13})end
function aB.work(a,k,i,h,u)
local q=N(k-4,48)ag(a+8,h-22,10,5);z({a+13,h-22,a+13,h-27,a+9,h-27,a+17,h-27});P(a+q-16,h-23,11,6)ag(a+2,h-17,q,3);ag(a+5,h-14,3,14);ag(a+q-4,h-14,3,14);z({a+8,h-5,a+q-4,h-5})local c=i+10
z({a+6,c,a+20,c+4,a+20,c+9,a+18,c+7,a+16,c+8,a+14,c+6,a+12,c+7,a+10,c+5,a+8,c+5,a+6,c})
ag(a+25,c,8,4);z({a+28,c+4,a+28,c+14,a+29,c+14,a+29,c+4});z({a+38,c,a+38,c+8,a+36,c+13,a+40,c+13,a+39,c+8,a+39,c})end
function aB.nursery(a,k,i,h,u)local q=N(k-16,36)for g=0,5 do local j=a+3+g*q/5;z({j,h-4,j,h-20})end
z({a+2,h-20,a+3+q,h-20,a+3+q,h,a+3+q,h-4,a+2,h-4,a+2,h,a+2,h-20});ag(a+5,h-9,q-4,4)
P(a+k-9,h-7,7,7);P(a+k-8,h-14,6,6);br(a+k-14,h-3,3)local s=a+A(q/2)z({s,i,s,i+8,s-12,i+10,s-12,i+15,s-14,i+18,s-10,i+18,s-12,i+15,s-12,i+10,s,i+8,s,i+17,s-2,i+20,s+2,i+20,s,i+17,s,i+8,s+12,i+10,s+12,i+15,s+10,i+18,s+14,i+18,s+12,i+15})
end
function aB.gym(a,k,i,h,u)local s=a+13
z({s,i,s,i+12});P(s-6,i+12,12,26);a7(s,i+13,6,24,2);bm(a+29,h)if k>46 then local j=a+k-13;ag(j-2,h-6,3,6);ag(j+8,h-6,3,6);z({j,h-3,j+9,h-3})end
z({a+k-12,i+8,a+k-12,h-12,a+k-4,h-12,a+k-4,i+8,a+k-4,i+14,a+k-12,i+14,a+k-12,i+20,a+k-4,i+20,a+k-4,i+26,a+k-12,i+26})
end
function aB.office(a,k,i,h,u)local q=N(k-6,44)bm(a+12,h-1,true);P(a+23,h-22,12,6);z({a+25,h-22,a+25,h-28,a+33,h-28,a+33,h-22})ag(a+16,h-16,q-14,3);P(a+q-10,h-13,11,12);z({a+q-10,h-7,a+q+1,h-7});z({a+18,h-13,a+18,h})
dV(a+A(k/2)-13,i+7,26,15)end
function aB.rent(a,k,i,h,u)local q=N(k-14,36)ag(a+2,h-16,2,16);P(a+4,h-13,7,4);P(a+4,h-11,q-4,6);a7(a+12,h-11,q-13,5,4);z({a+q,h-5,a+q,h})P(a+k-11,h-9,10,9);z({a+k-8,h-9,a+k-8,h-12,a+k-4,h-12,a+k-4,h-9})
if u%2==0 then bm(a+k-6,h-10)end
dq(a+A(k/2)-8,i+6,15,16)end
function aB.dorm(a,k,i,h,u)local p=k>62 and 2 or 1
local q=p==2 and A((k-8)/2)or N(k-4,46)for g=0,p-1 do
local j=a+2+g*(q+4)for L=0,1 do
local c=h-6-L*20
P(j+3,c-7,7,4);P(j+2,c-4,q-4,5)
if(u+g+L)%3~=0 then br(j+8,c-8,2);a7(j+12,c-9,q-17,6,2);z({j+11,c-4,j+12,c-9,j+q-5,c-8,j+q-3,c-4})end
end
ag(j,h-36,2,36);ag(j+q-2,h-36,2,36)end
end
function aB.shop(a,k,i,h,u)local q=N(k-6,40)bm(a+q-8,h-10);P(a+8,h-24,10,3);z({a+13,h-21,a+13,h-17})
ag(a+3,h-17,q,2);dg(a+4,h-14,q-2,14,5);P(a+4,h-15,q-2,15)for g=0,1 do
local c=i+13+g*12
for j=0,A((k-8)/8)-1 do local o=4+(j*3+g+u)%4;if(j+g)%3==0 then ag(a+4+j*8,c-o,5,o)else P(a+4+j*8,c-o,5,o)end end
z({a+2,c,a+k-3,c,a+k-3,c+1,a+2,c+1})
end
end
function aB.plant(a,k,i,h,u)local s=a+16
bz(s,h-22,10);bz(s,h-22,4);for g=0,3 do local m=g*math.pi/4;z({s-10*math.cos(m),h-22-10*math.sin(m),s+10*math.cos(m),h-22+10*math.sin(m)})end
z({s-4,h-32,a+k-14,i+9,a+k-12,i+13,s+8,h-14});bz(a+k-12,i+10,4)
P(a+4,h-12,24,12);a7(a+5,h-11,22,10,3)if k>42 then bm(a+k-12,h)end
if k>60 then P(a+k-32,h-8,9,8);P(a+k-30,h-15,8,7)end
end
function aB.bath(a,k,i,h,u)z({a+9,h-25,a+9,i});z({a+11,h-25,a+11,i})for g=0,2 do br(a+6+g*4,h-24-g%2*2,2)end
ag(a+5,h-11,9,6);P(a+2,h-21,16,21)for g=0,2 do local j=a+22+g*7;z({j,h-32,j+3,h-36,j,h-40,j+3,h-44,j,h-48})end
local q=N(k-24,44)local j=a+k-q
bm(j+q-12,h-23,true)ag(j+A(q/2),h-23,q-A(q/2),3);ag(j,h-11,q,3)z({j+q-2,h-20,j+q-2,h});z({j+A(q/2)+1,h-20,j+A(q/2)+1,h-11});z({j+2,h-8,j+2,h})
if k>52 then P(j+5,h-18,9,7);z({j+5,h-15,j+14,h-15});z({j+9,h-18,j+6,h-25,j+9,h-18,j+9,h-27,j+9,h-18,j+13,h-25})end
end
function aB.garage(a,k,i,h,u)local q=N(k-4,66)local m=a+2
br(m+A(q*0.22),h-5,5);br(m+A(q*0.78),h-5,5)z({m+q*0.34,h-17,m+q*0.4,h-25,m+q*0.68,h-25,m+q*0.76,h-17});z({m+q*0.54,h-25,m+q*0.54,h-8})
ag(m+q-3,h-14,3,3);z({m+q*0.46,h-13,m+q*0.5,h-13})z({m,h-7,m,h-15,m+4,h-17,m+q*0.3,h-18,m+q*0.38,h-27,m+q*0.7,h-27,m+q*0.8,h-18,m+q,h-16,m+q,h-7,m,h-7})bP({m,h-7,m,h-16,m+q*0.3,h-18,m+q*0.38,h-27,m+q*0.7,h-27,m+q*0.8,h-18,m+q,h-16,m+q,h-7})
bz(a+8,i+11,6);bz(a+8,i+11,3)local c=i+16
for g=0,2 do P(a+k-9-g*8,c-8,6,8)end
z({a+k-28,c,a+k-2,c,a+k-2,c+1,a+k-28,c+1})end
function aB.hall(a,k,i,h,u)P(a+2,h-46,20,46);P(a+6,h-40,12,14);P(a+6,h-20,12,14);br(a+19,h-22,1)if k>44 then
z({a+k-12,h,a+k-12,h-44,a+k-18,h-48,a+k-12,h-40,a+k-6,h-48});z({a+k-17,h,a+k-7,h})a7(a+k-22,h-40,8,22,2);z({a+k-22,h-40,a+k-18,h-46,a+k-14,h-40,a+k-14,h-18,a+k-22,h-18,a+k-22,h-40})end
if k>62 then P(a+28,h-44,11,22);z({a+30,h-30,a+37,h-40})end
end
function aB.empty(a,k,i,h,u)z({a+k-14,h,a+k-9,h-34,a+k-8,h-34,a+k-3,h,a+k-8,h-34,a+k-6,h-14,a+k-12,h-14,a+k-10,h-24,a+k-7,h-24,a+k-5,h-6,a+k-13,h-6})P(a+8,h-8,9,8);z({a+8,h-8,a+12,h-14,a+17,h-8})z({a,i+8,a+8,i,a,i+4,a+4,i,a,i+12,a+12,i})
end
local Y,b8=404,88
local aO
local function c6(o)local v=aC.rooms(o)local aY=0
for E,n in ipairs(v)do aY=H(aY,#n)end
local aT=b.Market.hasYard(o)local Z=N(90,A(330/aY))local ak=N(76,A((Y-b8-(aT and 62 or 52))/#v))local aG=240-A(aY*Z/2)
return v,aY,Z,ak,aG,aT
end
local function e5(a,k,c,o,cM,bF)local a2=34
local m,q=a-9,a+k+9
local bt=N(A(k/2)-4,34)if bF>=3 and b.Home.lit then local t={};for j=0,3 do local aQ,cC,v=a+k-18+j*8,c-a2-14-j*5,2+j;for g=0,5 do t[#t+1]=aQ-v*math.cos(g*1.05);t[#t+1]=cC-v*math.sin(g*1.05)end end;z(t)end
P(a+k-27,c-a2-10,12,4);a7(a+k-21,c-a2-6,5,22,2);P(a+k-25,c-a2-6,8,24)bz(a+A(k/2),c-15,6);z({a+A(k/2)-6,c-15,a+A(k/2)+6,c-15,a+A(k/2),c-15,a+A(k/2),c-21,a+A(k/2),c-9});bP({a+A(k/2)-7,c-22,a+A(k/2)+7,c-22,a+A(k/2)+7,c-8,a+A(k/2)-7,c-8})
for g=0,4 do
local bg=c-3-g*7
local bM,d0=m+bt*(c-bg)/a2,q-bt*(c-bg)/a2
local t,j={bM,bg},bM+(g%2)*5
while j<d0-4 do t[#t+1]=j;t[#t+1]=bg;t[#t+1]=j;t[#t+1]=bg-4;t[#t+1]=j;t[#t+1]=bg;j=j+9 end
t[#t+1]=d0;t[#t+1]=bg
z(t)end
ag(m-2,c-2,q-m+5,3)z({m,c,m+bt,c-a2,q-bt,c-a2,q,c});z({m+bt,c-a2-1,q-bt,c-a2-1})
bP({m,c,m+bt,c-a2,q-bt,c-a2,q,c})end
local function cz(o,d,dK,dB)local v,aY,Z,ak,aG,aT=c6(o)local aX=o.up or{}local c8=b.modernTown(d)and b.year>=1950
B.begin(0,84,479,424,1,0,0,Y)B.at(0,0)local cM=A((o.rentRate or 7)*13+(o.tp or 0)*7)
if dK then dK(v,Z,ak,aG)end
for n=#v,1,-1 do
local aS=Y-(n-1)*ak
local ar=aS-ak
for s,g in ipairs(v[n])do
local a=aG+(s-1)*Z
local u=cM+n*5+s*3
if aX.power then if g~='nursery'and g~='shop'and g~='books'then eR(a+A(Z/2)+(g=='living'and 24 or g=='office'and 22 or 0),ar+4,3)end end
if o.cond<5 then local j=a+8+u*7%(Z-24);z({j,ar+4,j+5,ar+12,j+1,ar+18,j+7,ar+27,j+4,ar+34});z({j+5,ar+12,j+11,ar+15})end
aB[g](a+5,Z-9,ar+4,aS-5,u,c8)if aX.stove and g~='kitchen'and g~='plant'and b.modernTown(d)and Z>70 then a7(a+Z-17,aS-14,11,8,2);z({a+Z-17,aS-14,a+Z-6,aS-14,a+Z-6,aS-6,a+Z-17,aS-6,a+Z-17,aS-14})end
local t={}for j=0,A((Z-8)/7)do local m=a+4+j*7;for E,w in ipairs({m,aS-4,m+3,aS-1,m+3,aS-4})do t[#t+1]=w end end
z(t)if dB then dB(a,ar,Z,ak,n,s)end
ag(a-(s==1 and 2 or 1),ar,s==1 and 5 or 3,ak)if s==#v[n]then ag(a+Z-2,ar,5,ak)end
ag(a-2,aS-1,Z+5,3)
if n==#v or s>#v[n+1]then ag(a-2,ar-1,Z+5,4)end
bP({a,ar,a+Z,ar,a+Z,aS,a,aS})end
local b2=v[n+1]and#v[n+1]or 0
if n<#v and#v[n]>b2 then
local m,q=aG+b2*Z+4,aG+#v[n]*Z
local t={}for j=0,A((q-m)/8)do local w=m+j*8;for E,k in ipairs({w,ar-2,w,ar-13,N(q,w+8),ar-13,w,ar-13,w,ar-11,N(q,w+8),ar-11,w,ar-11,w,ar-2})do t[#t+1]=k end end
z(t)end
end
local fb=Y-#v*ak
if aT then
aC.lit=true
e5(aG,#v[#v]*Z,fb,0,cM,o.cond)if aX.garden then for g=0,11 do local a=70+g*31;z({a,Y+14,a,Y+9,a-4,Y+6,a,Y+9,a+4,Y+6,a,Y+9,a,Y+5})end;z({60,Y+15,420,Y+15})end
if aX.garden then J(60,0,46);J(24,0,58)else J(30,0,60);J(54,0,40,true)end
J(452,0,64,true);J(430,0,44,true)if aX.power then z({400,Y,400,Y-150,402,Y-150,402,Y,402,Y-142,390,Y-142,413,Y-142});z({413,Y-142,440,Y-132,479,Y-136})end
z({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});z({396,108,401,104,406,108,411,104,416,108});z({424,118,428,115,432,118,436,115,440,118})else
local c=Y-ak
for dL=0,4 do
local h=Y-dL*ak
for g=0,9 do
local a=8+g*47
if h-ak>60 then
if(g*3+dL+cM)%4==0 then a7(a+12,h-ak+14,24,ak-34,3)end
z({a+24,h-20,a+24,h-ak+14,a+24,h-ak+26,a+12,h-ak+26,a+36,h-ak+26});z({a+12,h-ak+14,a+36,h-ak+14,a+36,h-20,a+12,h-20,a+12,h-ak+14});z({a+9,h-19,a+39,h-19})end
end
z({2,h,477,h});z({2,h-3,477,h-3})
end
z({2,Y,2,84});z({477,Y,477,84})end
z({0,Y+1,479,Y+1});z({0,Y+2,479,Y+2})B.hatch(0,Y+4,479,Y+4,470,Y+18,-9,Y+18,9)return B.tidy(16)end
local function M(o,d)local i={d,o.cond,b.year,o.tp or 0,o.tenant and 1 or 0}
for E,n in ipairs(aC.rooms(o))do i[#i+1]=table.concat(n,',')end
for E,D in ipairs(aC.UP)do i[#i+1]=o.up and o.up[D[1]]and'1'or'0'end
return table.concat(i,';')end
function G.facade(a,c,bS,aT)local bf=b.oy
c=c+bf;b.oy=0
local aY=0
for E,p in ipairs(bS)do aY=H(aY,p)end
local Z,bE=N(20,A(80/aY)),N(18,A(46/#bS))if not aT then
b.box(a+8,c-62,68,62);for v=0,3 do for s=0,3 do if not(v==1 and s<#bS+aY-1)then b.box(a+15+s*15,c-56+v*15,8,9)else b.ink(a+15+s*15,c-56+v*15,8,9)end end end
b.oy=bf;return
end
local aG=a+42-A(aY*Z/2)
for n,p in ipairs(bS)do
b.box(aG,c-n*bE,p*Z,bE+1)for s=1,p do if n==1 and s==1 then b.ink(aG+A(Z/2)-3,c-bE+5,6,bE-5)else b.ink(aG+(s-1)*Z+A(Z/2)-3,c-n*bE+5,6,H(4,bE-10))end end
local b2=bS[n+1]or 0
if p>b2 then
local m,q,bg=aG+b2*Z-3,aG+p*Z+3,c-n*bE
local t,at={},false
for g=0,b2==0 and 12 or 2 do local bM,v=m+g,q-g;if bM>v then break end;if at then bM,v=v,bM end;at=not at;t[#t+1]=bM;t[#t+1]=bg-g;t[#t+1]=v;t[#t+1]=bg-g end
if b.g.polyline then b.g:polyline(t)end
end
end
b.line(a,c,a+84,c)b.oy=bf
end
local function bw(a,c,aV)
b.cut(a,c,36,36);b.box(a,c,36,36);b.box(a+1,c+1,34,34);b.ink(a+9,c+16,18,4);b.ink(a+16,c+9,4,18)b.hit(a,c,36,36,aV,'+')end
function G.screen(o,d)local v,aY,Z,ak,aG,aT=c6(o)local t,i=b.person,F.Cities()[d]if G.h~=o then G.h,G.f,G.c,G.up,G.pick,G.add=o,1,1,nil,false,nil end
G.f=aM(G.f,1,#v);G.c=aM(G.c,1,#v[G.f])b.header(b.Market.homeName(o),F.title(i)..e(false,' · condition ')..o.cond..e(false,'/10 · rooms ')..aC.total(o)..(aT and e(false,' of 12')or''))local g=M(o,d)
if not aO or aO.k~=g then aO={k=g,out=cz(o,d)}end
local bf=b.oy
b.oy=0
B.show(aO.out)for n,al in ipairs(v)do for s in ipairs(al)do
local a,c=aG+(s-1)*Z,Y-n*ak
if not G.up and not G.add and n==G.f and s==G.c then for j=3,5 do b.box(a+j,c+j,Z-2*j,ak-2*j)end end
b.hit(a,c,Z,ak,function()G.f,G.c,G.up,G.add,G.pick=n,s,nil,nil,false end,'room '..n..':'..s)end end
if aT then for n=1,#v+1 do if aC.canAdd(o,n)then
local p=v[n]and#v[n]or 0
local a,c=aG+p*Z+(n==1 and 8 or A(Z/2)-18),Y-n*ak+A(ak/2)-18
if n==#v+1 then a,c=aG-46>4 and aG-46 or 6,H(88,Y-#v*ak-38)elseif n==1 then a=N(438,a)end
bw(a,c,function()G.add,G.up,G.pick=n,nil,false end)end end end
b.oy=bf
if G.pick then
local L=0
for E,C in ipairs(aC.ROOMS)do if aT or not C[7]then
L=L+1
local a,c=8+(L-1)%2*234,412+A((L-1)/2)*39
b.btn(a,c,230,37,aa(C[2])..' · $'..C[3],function()if aC.setRoom(o,G.f,G.c,C[1])then G.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local p=0
for E,D in ipairs(aC.UP)do
if aT or D[1]~='garden'then
local a,c=8+p%4*117,412+A(p/4)*40
local eP=o.up and o.up[D[1]]local ai=({stove=e(false,'Heat'),garden=e(false,'Garden'),furn=e(false,'Furniture'),power=e(false,'Light'),pipes=e(false,'Water')})[D[1]]b.box(a,c,113,37);if G.up==D[1]then b.box(a+1,c+1,111,35);b.box(a+2,c+2,109,33)end
b.text(a+4,c+8,ai..(eP and' ●'or' $'..D[3]),105,17,true)b.hit(a,c,113,37,function()G.up,G.add=D[1],nil end,ai)p=p+1
end
end
local c=p>4 and 498 or 460
if G.add and aC.canAdd(o,G.add)then
local s=aC.addCost(d,G.add)b.bold(16,c,G.add==#v+1 and e(false,'A new floor')or G.add==1 and e(false,'An extension at the side')or e(false,'A room on floor ')..G.add,448,21)
b.wrap(e(false,'The house grows by a room, up to 12. You decide later what it will be.'),c+27,444,21,2)b.btn(8,c+76,464,56,e(false,'Build the room · ')..b.dollars(s),function()
local n=G.add
if aC.addRoom(o,d,n)then G.f,G.c,G.add=n,#o.r[n],nil end
end)elseif G.up then
local D
for E,O in ipairs(aC.UP)do if O[1]==G.up then D=O end end
b.bold(16,c,aC.upName(D,d),448,21)b.wrap(b.upper(aa(D[4]))..(D[5]and b.year<D[5]and e(false,'. Available from ')..D[5]..e(false,'')or'')..'.',c+27,444,21,2)
if o.up and o.up[D[1]]then b.text(16,c+90,e(false,'Already there.'),448,19)else b.btn(8,c+76,464,56,e(false,'Install · $')..D[3],function()aC.buildKey(D[1])end)end
else
local bK=v[G.f][G.c]local C
for E,O in ipairs(aC.ROOMS)do if O[1]==bK then C=O end end
b.bold(16,c,aC.roomName(bK)..(#v>1 and e(false,' · floor ')..G.f or''),448,21)b.wrap(C and b.upper(aa(C[4]))..'.'or e(false,'Bare walls and a bucket of paint. Decide what it will be.'),c+27,444,21,2)
local dI=bK=='work'and not o.tenant and o==ad.ownedHome[d]b.btn(8,c+76,dI and 228 or 464,56,C and e(false,'Change purpose')or e(false,'What will it be?'),function()G.pick=true end)if dI then b.btn(244,c+76,228,56,e(false,'An evening · 3 h'),aC.evening)end
local dO=aC.roomIncome(o,i)b.text(16,c+142,dO>0 and e(false,'Rooms let bring in $')..dO..e(false,' a week.')or aT and e(false,'The + sign on the picture adds a room.')or e(false,'A flat cannot grow: there are neighbours.'),448,17)
end
b.bottom(b.go('estate'))end
G.pen={frame=P,solid=ag,shade=a7,rows=dg,ball=br,ring=bz,person=bm,window=dq,plus=bw,DRAW=aB}G.layout,G.build,G.BASE=c6,cz,Y
K.reg('house',{reset=function()aO=nil;G.h=nil end})
end
