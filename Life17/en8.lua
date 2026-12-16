local G=L17
do
local a=G.V
local K,ac,F,S,aM=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local c,ae=a.L,a.roll
local C,N,b1,b0,Y=a.World,a.Civic,a.Know,a.Hero,a.Items
local function X(s)return c(s[1],s[2])end
local bC,cX=6,6
local at=bC*cX
local j={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=j
local a5={}local function ay()return a.elapsed or 0 end
local function bp()a5={};a.dirty=true end
j.touch=bp
local bB={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local co={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad, the rich are not'}},{'homes',{false,'Housing'},24,5,{false,'treasury +$24 a week'}},
{21,{false,'Market hall'},18,4,{false,'treasury +$18 a week'}},{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},
{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},
{12,{false,'Museum'},-4,4,{false,'a place to go'}},{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'treasury +$30 a week'}},
{'bc',{false,'Business centre'},40,2,{false,'treasury +$40 a week, offices and an exchange'},1925},{13,{false,'Plant'},34,1,{false,'treasury +$34 a week, and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},
{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}j.MUN=co
local be={}for y,M in ipairs(co)do be[tostring(M[1])]=M end
j.MKEY=be
local bD={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function j.districts(i)return i.ghost and 1 or aM(i.class or 1,1,4)end
j.LAND=bD
local function a9(d)local v=j.own[d];if not v then v={};j.own[d]=v end;return v end
local function cE(h)local O,ao={},h-1
local b4,p,v=K(ao/at)*at,ao%at%bC,K(ao%at/bC)
for c8=-1,1 do for bh=-1,1 do
local n,u=p+bh,v+c8
if(bh~=0 or c8~=0)and n>=0 and n<bC and u>=0 and u<cX then O[#O+1]=b4+u*bC+n+1 end
end end
return O
end
function j.plan(d)local p=a5[d]local bT=a.Past and K(a.Past.ruinLevel(d)/10)*10 or 0
if p and p.y==a.year and p.z==bT then return p end
local i=C.Cities()[d]local l=j.districts(i)*at
p={y=a.year,n=l,z=bT,shown={}}a5[d]=p
local Q=a9(d)local cz=a.Works and a.Works.gone[d]or{}local function by(b,cx,H)local bl=cx and at or l
local q=ae(d*131+H,811,bl)for W=0,bl-1 do
local h=(q+W*7-1)%bl+1
if bl%7==0 then h=(q+W-1)%bl+1 end
if not p[h]and not Q[h]then p[h]=b;return h end
end
end
if not i.ghost then
by({t='hall'},true,1);if not cz['church:1']then by({t='church'},true,2)end
if i.class>=2 then by({t='bank'},true,3);if not cz['park:1']then by({t='park'},true,4)end;by({t='club'},true,5)end
end
local b6=K(l*(i.class==1 and 0.42 or 0.5))local cH=0
local a1={}for g=1,23 do local A=i.services and i.services[g]or i.business and i.business[g];if A then a1[g]=A.open-(a.Works and not N.private(g)and select(2,a.Works.gains(d,g))or 0)end end
for B=1,24 do
for g=1,23 do
local A=i.services and i.services[g]or i.business and i.business[g]local bl=g==19 and 24 or g==20 and 12 or 5
if A and not A.built and B<=A.count and B<=bl and(B==1 or cH<b6)then
local aJ=false
local ds=cz[g..':'..B]local dg=not ds and a1[g]>0
if dg then a1[g]=a1[g]-1 end
for y,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==d and k.acqK==g and k.acqU==B then aJ=true end end
if not aJ and(B==1 and g<=12 or ae(d*17+g*100+B,816,100)>bT*0.7)then
p.shown[g]=(p.shown[g]or 0)+1
if ds~='x'then by({t='obj',k=g,u=B,open=dg},B==1 and g~=13,g*100+B)end
cH=cH+1
end
end
end
end
local en=i.d and i.d.poor and i.d.pop and i.d.poor/F(1,i.d.pop)or 0.3
for h=1,l do
if not p[h]then
local m=ae(d*977+h,812,100)local o=i.class==1 and 46 or 62
if i.ghost then p[h]={t=m<50 and'ruin'or'wood'}elseif bT>0 and ae(d*29+h,817,100)<=bT*0.8 then p[h]={t='ruin'}
elseif m<=o then p[h]={t='house',c=aM(10-ae(d*13+h,813,6)-S(en*4)+ae(d+h*3,814,3),1,10)}elseif m<=o+12 then p[h]={t='wood'}elseif m<=o+24 then p[h]={t='free'}elseif m<=o+34 then p[h]={t='field'}else p[h]={t='ruin'}end
end
end
for h,b in pairs(Q)do if h<=l then p[h]=b.k=='alt'and{t=b.tt,c=b.cc}or{t='own',o=b}end end
return p
end
local function et(d,k)if(k.acqK or 0)<=0 then return nil end
local Q,g,aj=a9(d),k.acqK,nil
for h,b in pairs(Q)do if b.f==k.id then if b.k~='firm'then return nil end;aj=h end end
local ez=aj and Q[aj]if aj then Q[aj]=nil end
k.acqK=0;a5[d]=nil
local Z=j.plan(d)
k.acqK=g;if aj then Q[aj]=ez end
a5[d]=nil
for h=1,Z.n do local b=Z[h];if b.t=='obj'and b.k==g and b.u==k.acqU then return h,aj end end
end
function j.settle(d)local Q,c_=a9(d),{}local i=C.Cities()[d]if not i or i.ghost then return end
for y,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==d and not k.at and(k.acqK or 0)>0 then
k.at=true
local h,a8=et(d,k)if h and h~=a8 then if a8 then Q[a8]=nil end;Q[h]={k='firm',f=k.id};bp()end
end
end
local Z=j.plan(d)local bH=false
local function cg(R,b)for y,bc in ipairs({'free','field','wood','ruin','house'})do
for y,h in ipairs(R)do
if Z[h]and Z[h].t==bc and not Q[h]then Q[h]=b;bH=true;Z[h]={t='own',o=b};return h end
end
end
end
local b3
local function cq()if not b3 then b3={};local q=ae(d,815,Z.n);for W=0,Z.n-1 do b3[W+1]=(q+W*5-1)%Z.n+1 end end
return b3
end
for y,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==d then
c_[k.id]=true
local aj,bW=nil,0
for h,b in pairs(Q)do if b.f==k.id then if b.k=='firm'then aj=h elseif b.k=='shop'and not b.w then bW=bW+1 end end end
local m=not aj and a.Block.want;if m and m[1]==d and Q[m[2]]and Q[m[2]].k=='lot'and not Q[m[2]].b then aj=m[2];Q[aj]={k='firm',f=k.id};a.Block.want=nil;bH=true end
if not aj then aj=cg(cq(),{k='firm',f=k.id})end
if aj and not a.Biz.retail(k)and not k.illegal then
while bW<(k.ext or k.level or 1)-(k.ext and 0 or 1)do
local R=cE(aj)for h,b in pairs(Q)do if b.f==k.id and b.k=='shop'then for y,W in ipairs(cE(h))do R[#R+1]=W end end end
if not(cg(R,{k='shop',f=k.id})or cg(cq(),{k='shop',f=k.id}))then break end
bW=bW+1
end
end
end
end
local bw,bc=0,#Y.props(d)for h,b in pairs(Q)do
if b.f and not c_[b.f]then Q[h]=nil;bH=true
elseif b.k=='home'and not b.w then
if bw<bc then bw=bw+1 else Q[h]=nil;bH=true end
end
end
while bw<bc and cg(cq(),{k='home'})do bw=bw+1 end
if bH then bp()end
end
function j.rank(d,g,B)local l=B
for H,s in pairs(a.Works and a.Works.gone[d]or{})do local n,u=H:match('^(%d+):(%d+)$');if s and tonumber(n)==g and tonumber(u)<B then l=l-1 end end
return l
end
function j.grade(d,g,B)local i=C.Cities()[d]local aE=a.Works and a.Works.gone[d]and a.Works.gone[d][g..':'..B]if aE then return F(1,7-ae(d*7+g*31+B,821,3)-K((ay()-(tonumber(aE)or 0))/130)),a.year end
if not N.private(g)then B=j.rank(d,g,B)end
local y,A,aZ=N.condition(i,g,B)A=A or 5
if not aZ and not N.private(g)and not i.ghost then
A=A-ae(d*7+g*31+B,821,4)+1
if a.Mayor then for y,dd in ipairs(a.Mayor.LINES)do for y,m in ipairs(dd[4]or{})do if m==g then A=A-K(F(0,100-a.Mayor.level(d,dd[1]))/40)end end end end
A=F(1,A)end
local bu=j.fix[d]and j.fix[d][g..':'..B]if bu and not aZ then A=ac(10,A+F(0,4-K((ay()-bu)/180)))end
return A,aZ
end
local function cR(A)return A>=9 and c(false,'excellent')or A>=7 and c(false,'good')or A>=5 and c(false,'fair')or A>=3 and c(false,'poor')or c(false,'dangerous')
end
j.word=cR
local function aX(d)return a.Politics and a.Politics.mayorCid==d end
function j.fixCost(d,g,A)return 8+S((10-A)*a.Works.wage(d)*((g==2 or g==3 or g>=14)and 0.8 or 0.5))end
function j.repair(d,g,B)local br=a.Politics
local A,aZ=j.grade(d,g,B)
if not aX(d)or aZ or A>=9 then return false,c(false,'No repair needed.')end
local bg=j.fixCost(d,g,A)local y,a2=br.ensureCityGov(d)if a2<bg then return false,c(false,'The treasury has ')..a.dollars(a2)..'.'end
return G.tx(function()br.treasury[d]=a2-bg
j.fix[d]=j.fix[d]or{};j.fix[d][g..':'..B]=ay()br.changeApproval(d,2)N.refresh();bp()a.log(c(false,'Mayor'),N.placeName(g)..c(false,': repaired, -$')..bg..c(false,' of the treasury.'))
return true
end)end
function j.revenue(d)local l=0
for y,b in pairs(j.own[d]or{})do if b.k=='m'and not b.w then l=l+be[b.s][3]end end
return l
end
function j.store(k)for y,b in pairs(j.own[k.cid]or{})do if b.k=='store'and b.f==k.id and not b.w then return true end end
return false
end
local function cS(d)return Y.homePrice(C.Cities()[d])or 400 end
function j.landPrice(d,h)local b=j.plan(d)[h]local q=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[b.t]or b.t=='house'and 0.16+0.04*(b.c or 5)return q and F(8,S(cS(d)*q*(h<=at and 1.25 or 1)))
end
local ca
function j.firmNear(d,h)local Q=j.own[d]or{}for y,W in ipairs(cE(h))do
local b=Q[W]if b and b.f and(b.k=='firm'or b.k=='shop'or b.k=='store')then
for l,k in ipairs(a.Biz.firms)do if k.id==b.f and not a.Biz.retail(k)and not k.illegal and k.cond>0 then return k,l end end
end
end
end
ca=j.firmNear
function j.buyLand(d,h)local w,b=a.person,j.plan(d)[h]local av=j.landPrice(d,h)if not av then return false,c(false,'This plot is not for sale.')end
if w.cash<av then return false,c(false,'You are short of ')..a.dollars(av-w.cash)..'.'end
return G.tx(function()w.cash=w.cash-av
a9(d)[h]={k='lot',b=b.t~='free'and b.t or nil,c=av}bp()a.log(c(false,'Land'),c(false,'Bought a plot in ')..C.title(C.Cities()[d])..', '..a.dollars(av)..'.')return true
end)
end
local function a6(t,aa)return a.Works.start(t,aa or a.Works.offers(t)[2])end
function j.clearLand(d,h,aa)local b=a9(d)[h]if not b or b.w or b.k=='lot'and not b.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[b.k]then return false end
return a6(a.Works.plan(d,h,'raze',nil,'me'),aa)
end
function j.buildCost(d,an,k)if an=='shop'then return a.Biz.upgradeCost(k)elseif an=='store'then return 220
elseif an:sub(1,2)=='g:'then return a.Block.price(d,an)elseif an=='home'then return S(cS(d)*0.75)else return S(cS(d)*0.95)end
end
function j.shopsPlanned(k)local l=0
for y,b in pairs(j.own[k.cid]or{})do if b.k=='shop'and b.f==k.id and b.w then l=l+1 end end
return l
end
function j.canBuild(d,h,an)local b=a9(d)[h]if not b or b.k~='lot'then return false end
if b.b then return false,c(false,'Clear the plot first.')end
local k=(an=='shop'or an=='store')and ca(d,h)if(an=='shop'or an=='store')and not k then return false,c(false,'Your plant is not next to this plot.')end
if an=='shop'and a.Plant.total(k)+j.shopsPlanned(k)+(k.b and 1 or 0)>=a.Plant.limit(k)then return false,c(false,'The plant cannot take more rooms.')end
return true
end
function j.build(d,h,an,aa)local ab,M=j.canBuild(d,h,an)if not ab then return false,M end
return a6(a.Works.plan(d,h,'build',an,'me'),aa)end
function j.sellLot(d,h)local b=a9(d)[h]if not b or b.w or(b.k~='lot'and b.k~='rent'and b.k~='block')then return false end
return G.tx(function()local bK=K((b.c or 20)*0.75)a.person.cash=a.person.cash+bK
a9(d)[h]=(b.k=='rent'or b.k=='block')and nil or(not b.b and{k='clear'}or nil)bp()a.err=c(false,'Sold for ')..a.dollars(bK)..'.'return true
end)end
function j.canCity(d,h)
local b=j.plan(d)[h]if not aX(d)or not(bD[b.t]or b.t=='own'and b.o.k=='clear')then return false end
if b.t=='house'and(b.c or 5)>2 then return false,c(false,'A sound house stands here. Pull it down first.')end
return true
end
function j.cityBuild(d,h,H,aa)local ab,M=j.canCity(d,h)if not ab or not be[H]then return false,M end
return a6(a.Works.plan(d,h,'build',H,'city'),aa)end
function j.site(d)j.settle(d)local Z=j.plan(d)for y,bc in ipairs({'clear','free','ruin','field','wood','house'})do
for h=1,Z.n do
local b=Z[h]if b.t==bc and(bc~='house'or(b.c or 5)<=2)or bc=='clear'and b.t=='own'and b.o.k=='clear'then return h end
end
end
end
function j.autoBuild(d,H,aa)local h=j.site(d)if not h then return false,c(false,'There is no free land left in the town.')end
return j.cityBuild(d,h,H,aa)end
function j.menu(d,e,el,aj)local R={}for y,M in ipairs(co)do if not M[6]or a.year>=M[6]then R[#R+1]=M end end
local n,u=a.pager(aj,#R,el)return R,n,u
end
function j.ownName(b)if b.k=='m'then return b.mn and a.Alive.monument(b.mn)or X(be[b.s][2])end
if b.k=='block'or b.k:sub(1,2)=='g:'then return a.Block.name(b)end
local az={firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return X(az[b.k]or az.clear)end
local function dy(w,aP)local bs={}for d,Q in pairs(j.own)do
local i=C.Cities()[d]for h,b in pairs(Q)do
if b.w then
if a.Works.tick(d,b,aP)then
b.w,b.mw,b.ct,b.cw,b.st=nil,nil,nil,nil,nil;a5={}local ad=j.ownName(b)
if b.k=='raze'then bs[#bs+1]=function()a.Works.cleared(d,h,b)end
elseif b.k=='shop'then
for y,k in ipairs(a.Biz.firms)do
if k.id==b.f then
local eo=a.Biz.nextWorkshopProduct(k)a.Plant.rooms(k);k.ext=(k.ext or 0)+1;a.Plant.grow(k);k.cond=ac(10,(k.cond or 8)+1)
ad=c(false,'workshop #')..k.level..(k.level<=3 and' ('..eo..')'or'')..c(false,'. It needs workers')k.lastEvent=c(false,'Opened ')..ad..'.'end
end
elseif b.k:sub(1,2)=='g:'then a.Block.made(b)elseif b.k=='home'then
local bR=N.monthlyRoomRent(i)or 40
Y.addProp(d,{cond=10,upkeep=F(4,S(bR*0.18)),tenant=false,rentRate=bR,tp=4,f=1})elseif b.k=='m'then
if b.mv then bs[#bs+1]=function()a.Works.moved(d,b)end
elseif b.s=='social'then local n,u=a.Works.social(d,h);a.Politics.changeApproval(d,n-u);ad=ad..c(false,'. The poor +')..n..c(false,'%, the well-off -')..u..'%'
elseif not b.ci then a.Politics.changeApproval(d,be[b.s][4])end
local q=tonumber(b.s)if q==1 and i.services and not i.services[1]then ad=ad..c(false,'. It opens with the new year')end
N.refresh()end
if not b.ci or d==C.S(a.hero)then a.log(c(false,'Building'),c(false,'Finished: ')..ad..'.')end
if aP and not b.ci and not aP.stopReason then aP.stopReason=c(false,'Building finished: ')..ad..'.'end
end
elseif b.k=='rent'and not b.g and i and not i.ghost then
local l=S((Y.weeklyRoomRent(i)or 6)*1.5)w.cash=w.cash+l
if aP then aP.earned=(aP.earned or 0)+l end
end
end
end
for y,aO in ipairs(bs)do aO()end
if#bs>0 then bp();N.refresh()end
end
j.week=dy
local function eb(d,Z,z)local a4,dn=a.TownArt,{}local cZ,dO={},nil
if d==C.S(a.hero)and a.Owner then cZ,dO=a.Owner.notice(d)end
for l=1,at do
local b=Z[(z-1)*at+l]if b.t=='own'then
local m=b.o
local q=tonumber(m.s)or m.s
local b6=m.w and(m.k=='raze'and c(false,'razing ')or c(false,'works '))..m.w or m.k=='m'and X(bB[q]or{false,'Homes'})or({lot=c(false,'plot'),firm=c(false,'firm'),shop=c(false,'shop'),store=c(false,'store'),rent=c(false,'rent'),block=c(false,'mine'),home=c(false,'home')})[m.k]
if b6 then a4.label(l,b6,m.k~='m'and m.k~='clear')end
else
local g=b.t=='obj'and b.k or b.t
if cZ[(z-1)*at+l]then a4.label(l,c(false,'for sale'),true)elseif a4.named(b,not dn[g])then dn[g]=true;a4.label(l,X(bB[g]))end
end
end
end
local dH={{false,'Centre'},{false,'Suburb'},{false,'Riverside'},{false,'Outskirts'}}
local function cv(d,h,am)local i,b=C.Cities()[d],j.plan(d)[h]local w,bM=a.person,aX(d)local ah={}local function J(a0,aO)if#ah<4 then ah[#ah+1]={a0,aO}end end
local function aR(aO)return function()local ab,M=aO();if M or not ab then a.err=a.err or not ab and(M or c(false,'Not now.'))or nil end end end
local function ba(cC,bf,d6)return function()if w.cash<bf then a.err=c(false,'You need ')..a.dollars(bf)..'.';return end
if not a.Week.spend(cC)then return end
G.tx(function()w.cash=w.cash-bf;a.err=d6()end)end
end
local function bG(l,M)w.stress=F(0,(w.stress or 0)-l);w.mood=ac(100,(w.mood or 60)+M)end
local function c4()if bM then J(c(false,'Build for the town'),function()j.mode='city';a.page=1 end)end
end
local function cd()if bM then J(c(false,'Decide its fate'),a.go('orders'))end end
local function bU(m)J(m.town and c(false,'Ask the mayor to sell')or c(false,'See the owner'),function()a.Owner.go(d,h)end)end
local function bX(n,H)return function()a.Works.tender(a.Works.plan(d,h,n,H,'me'))end end
local function bE(n,H)return' · '..c(false,'about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,h,n,H,'me')))end
if b.t=='obj'then
local A,aZ=j.grade(d,b.k,b.u)
local ad=b.k==19 and select(2,N.shopProfile(i,b.u))or b.k>=15 and b.k<=18 and N.utility(i,b.k)or b.k==13 and(N.placeName(13):gsub('ы$','')..': '..(i.items[b.u]and C.product(i,b.u)or''))or N.placeName(b.k)local ar=c(false,'Built in ')..N.yearBuilt(i,b.k,b.u)..c(false,', condition ')..cR(A)..', '..A..'/10. '
if not b.open then ar=ar..c(false,'Closed.')else
local ea=i.services and i.services[b.k]or i.business and i.business[b.k]local l=N.staff(ea,N.private(b.k)and b.u or j.rank(d,b.k,b.u))if(l or 0)>0 then ar=ar..c(false,'Staff ')..l..c(false,'. ')end
if N.private(b.k)then local q,cN=N.company(i,b.k,b.u);ar=ar..c(false,'Turnover ')..a.dollars(S(q))..c(false,' a year, tax ')..a.dollars(S(cN))..'.'end
end
if am and b.open then
local g=b.k
if g==1 or g==2 then J(c(false,'Study'),function()a.open('edu_law',1)end)
elseif g==3 or g==22 then J(c(false,'See a doctor'),a.go('clinic'))elseif g==5 or g==6 or g==14 then J(c(false,'Tickets'),function()a.open('transit',1)end)elseif g==19 or g==21 then J(c(false,'Go in'),a.go('shop'))elseif g==13 then J(c(false,'Jobs here'),function()a.open('jobs',1)end)
elseif g==20 then J(c(false,'Vacancies'),function()a.open('jobs',2)end)elseif g==9 then J(c(false,'Have a look · 30 min'),ba(30,0,function()bG(5,5);return c(false,'You stood and read the plaque. Stress -5.')end))
elseif g==12 then J(c(false,'Visit · 1 h, $1'),ba(60,1,function()bG(8,8);if w.museumDay~=ay()then w.museumDay=ay();b0.gainCraft(w,13,1)end;return c(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local m=a.Owner.of(d,h)if m then ar=ar..(m.town and c(false,' Town property: talk to the mayor.')or c(false,' Owner: ')..m.name..(a.Owner.sells(m)and c(false,', sells.')or'.'));if am then bU(m)end end
if a.Works.can(d,h)then cd()end
return ad,ar,ah
elseif b.t=='own'then
local m=b.o
local ad=j.ownName(m)if m.w then
local aJ=m.py~='c'if m.st then
if aJ or bM then J(c(false,'Hire somebody else'),function()a.Works.tender(a.Works.plan(d,h,'go',nil,aJ and'me'or'city'))end)end
return ad,c(false,'The contractor vanished with the advance, the work has stopped.'),ah
end
if m.cw then
J(c(false,'Send one more'),aR(function()return a.Works.crew(d,h,1)end))if m.cw.n>0 then J(c(false,'Recall one'),aR(function()return a.Works.crew(d,h,-1)end))end
return ad,c(false,'Your own people at work: ')..m.cw.n..(m.cw.n>0 and c(false,'. Weeks left: ')..m.w or c(false,'. The work has stopped'))..'.',ah
end
return ad,(m.ct and m.ct.n..c(false,', people ')..m.ct.p..'. 'or'')..c(false,'Weeks left: ')..m.w..'.'..(m.ct and m.ct.r>0 and c(false,' Still to pay ')..a.dollars(m.ct.r)..'.'or'')..(m.ct and m.ct.w and c(false,' Stopped: no money.')or'')..(m.mv and c(false,' Then the old building goes.')or''),ah
end
if m.k=='m'then
if m.s=='bc'and am then J(c(false,'The exchange'),function()a.open('stock',1)end);J(c(false,'Vacancies'),function()a.open('jobs',2)end)end
if(m.s=='park'or m.s=='sq')and am then J(c(false,'Take a walk · 1 h'),ba(60,0,function()bG(10,6);return c(false,'An hour without hurry. Stress -10.')end))end
cd();local E=a.Owner.of(d,h);if am and E then bU(E)end
return ad,(m.mn and c(false,'Bronze, flowers and a pigeon on the head.')or c(false,'Built by the town: ')..X(be[m.s][5])..'.'),ah
elseif m.k=='firm'or m.k=='shop'or m.k=='store'then
local k,l
for W,T in ipairs(a.Biz.firms)do if T.id==m.f then k,l=T,W end end
if not k then return ad,'',ah end
J(c(false,'Run the business'),function()a.Biz.selIdx=l;a.open('business',1)end)if a.Plant.has(k)and m.k=='firm'then J(c(false,'The building'),function()a.Plant.open(k)end)end
local d9=not a.Biz.retail(k)and not k.illegal
if m.k=='firm'and am then J(c(false,'Close and clear'),function()a.confirm(c(false,'Close it to pull it down?'),k.name..c(false,': you will get ')..a.dollars(a.Biz.liquidationValue(k))..c(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),aR(function()return a.Power.shut(d,h)end),c(false,'Close'))
end)end
if m.k~='firm'and am then J(c(false,'Pull down')..bE('raze'),bX('raze'))end
return m.k=='firm'and k.name or ad,c(false,'Cash ')..a.dollars(k.cash)..c(false,', workshops ')..(k.level or 1)..c(false,', gear ')..k.cond..'/10. '
..(not d9 and c(false,'Departments are added inside the building.')or a.Plant.total(k)>=a.Plant.limit(k)and c(false,'The plant is complete.')or c(false,'A workshop can be added to the building or put on a neighbouring plot.')),ah
elseif m.k=='home'then
local aJ=a.Works.homeAt(d,h)if not aJ then return ad,'',ah end
if am then J(c(false,'Manage'),function()a.estate=aJ;a.screen='estate'end);J(c(false,'Rooms'),function()a.estate=aJ;a.screen='home_up'end);J(c(false,'Floors'),function()a.Block.open(d,h)end);J(c(false,'Pull down')..bE('raze'),bX('raze'))end
return a.Market.homeName(aJ),c(false,'Condition ')..aJ.cond..'/10. '..(aJ.tenant and c(false,'Let to tenants.')or''),ah
elseif m.k=='rent'or m.k=='block'then
if am then J(c(false,'Floors and rooms'),function()a.Block.open(d,h)end);J(c(false,'Sell'),function()a.confirm(c(false,'Sell the building?'),c(false,'You will get ')..a.dollars(K((m.c or 20)*0.75))..'.',aR(function()return j.sellLot(d,h)end),c(false,'Sell'))end);J(c(false,'Pull down')..bE('raze'),bX('raze'))end
return ad,c(false,'Tenants pay ')..a.dollars(m.g and a.Block.income(d,m)or S((Y.weeklyRoomRent(i)or 6)*1.5))..c(false,' a week.'),ah
elseif m.k=='lot'then
if am then
if m.b then J((m.b=='house'and c(false,'Pull down')or m.b=='bld'and c(false,'Pull down')or m.b=='wood'and c(false,'Fell it')or c(false,'Clear'))..bE('raze'),bX('raze'))
if m.b=='house'or m.b=='bld'then J(c(false,'Convert it · ')..a.dollars(a.Block.takeCost(d)),function()a.Block.take(d,h)end)end
else
local k=ca(d,h)local function u(a0,an)J(a0..bE('build',an),function()local ab,M=j.canBuild(d,h,an);if ab then bX('build',an)()else a.err=M end end)end
if k and a.Plant.total(k)+j.shopsPlanned(k)<a.Plant.limit(k)then u(c(false,'Workshop'),'shop')end
if k and not j.store(k)then u(c(false,'Warehouse'),'store')end
J(c(false,'Build...'),function()a.Block.raise(d,h)end)end
if#ah<4 then J(c(false,'Sell'),function()a.confirm(c(false,'Sell the plot?'),c(false,'You will get ')..a.dollars(K((m.c or 20)*0.75))..'.',aR(function()return j.sellLot(d,h)end),c(false,'Sell'))end)end
end
return ad,m.b and(c(false,'On it: ')..a.lower(m.bk and N.placeName(m.bk)~=''and N.placeName(m.bk)or X(bB[m.bk]or bD[m.b]))..c(false,'. It must be cleared before building.'))or c(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),ah
end
c4();local E=a.Owner.of(d,h);if am and E then bU(E)end
return ad,c(false,'Town land.'),ah
elseif bB[b.t]then
local g=b.t
local ey=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[g]
if am then
if g=='hall'then J(bM and c(false,'To your office')or c(false,'Go in'),a.go('politics'))elseif g=='bank'then J(c(false,'Go in'),function()a.open('edu_law',2)end)elseif g=='club'then J(c(false,'Go in'),function()a.open('underworld',1)end)
elseif g=='park'then J(c(false,'Take a walk · 1 h'),ba(60,0,function()bG(10,6);return c(false,'An hour without hurry. Stress -10.')end))else J(c(false,'Sit in silence · 30 min'),ba(30,0,function()bG(6,3);return c(false,'Candles and silence. Stress -6.')end))end
end
if g=='park'or g=='church'then cd()end
local E=a.Owner.of(d,h);if am and E then bU(E)end
return X(bB[g]),X(ey),ah
end
local av=j.landPrice(d,h)local ar=b.t=='house'and(c(false,'Condition ')..cR(b.c or 5)..', '..(b.c or 5)..'/10. ')or''
if av then
ar=ar..(a.Works.razeMan(b)>0 and(c(false,'Clearing about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,h,'raze',nil,'me')))..'. ')or'')local k=ca(d,h)if k then ar=ar..c(false,'Your plant is next door: a workshop fits here.')end
local m=a.Owner.of(d,h)if m then
local aU=a.Owner.notice(d)[h]ar=ar..(aU and b.t=='house'and c(false,'For sale: ')..a.lower(X(aU.h[1]))..c(false,', condition ')..aU.cond..c(false,'/10, rooms ')..aU.rooms..'. 'or a.Owner.sells(m)and c(false,'For sale for ')..a.dollars(a.Owner.price(m))..'. 'or c(false,'Not for sale, but you may ask. '))..(m.town and c(false,'Town land.')or c(false,'Owner: ')..m.name..'.')
if am then
if aU and b.t=='house'then J(c(false,'Buy · ')..a.dollars(aU.price),function()a.confirm(c(false,'Buy: ')..X(aU.h[1])..'?',c(false,'Condition ')..aU.cond..c(false,'/10, rooms ')..aU.rooms..'.',aR(function()return a.Market.buyHome(d,aU)end),c(false,'Buy'))end)end
bU(m)end
elseif am then
J(c(false,'Buy · ')..a.dollars(av),function()a.confirm(c(false,'Buy the plot?'),X(bD[b.t])..'. '..c(false,'Price ')..a.dollars(av)..c(false,', you have ')..a.dollars(w.cash)..'.',aR(function()return j.buyLand(d,h)end),c(false,'Buy'))
end)end
if b.t~='house'or(b.c or 5)<=2 then c4()end
if bM and b.t~='free'then cd()end
end
return X(bD[b.t]),ar,ah
end
j.describe=cv
function j.nameOf(d,h)return(cv(d,h,false))end
local function dw()local d=j.cid or C.S(a.hero)
local i=d and C.Cities()[d]if not i then return nil end
return d,i,d==C.S(a.hero)end
function j.show(d,h)j.cid=d;j.mode=nil;j.back=nil
j.settle(d)if h then j.sel=h;j.d=K((h-1)/at)+1 end
a.screen='town'end
function j.showFirm(k)
j.settle(k.cid)for h,b in pairs(j.own[k.cid]or{})do if b.k=='firm'and b.f==k.id then return j.show(k.cid,h)end end
j.show(k.cid)end
local function d3()local d,i,am=dw()if not d then a.screen='map';return end
j.settle(d)local l=j.districts(i)
j.d=aM(j.d or 1,1,l)local Z=j.plan(d)if not j.sel or K((j.sel-1)/at)+1~=j.d or not Z[j.sel]then j.sel=(j.d-1)*at+1;for h=(j.d-1)*at+1,j.d*at do if Z[h].t=='own'or Z[h].t=='hall'then j.sel=h;break end end end
a.header(C.title(i)..': '..c(false,'town plan'),(a.Past and a.Past.ruinText(d)and c(false,'After the disaster: ')..a.Past.ruinText(d)or c(false,'Tap a building or a plot'))..(am and''or c(false,' · you are away, look only')))
local E=K(464/(l+1))for g=1,l do
a.btn(8+(g-1)*E,68,E-4,42,X(dH[g]),function()j.d=g;j.sel=nil;j.mode=nil end)if g==j.d then a.ink(12+(g-1)*E,103,E-12,4)end
end
a.btn(8+l*E,68,E,42,c(false,'Figures'),function()a.open('town_sum',1)end)
a.tabCount,a.tabActions=l,{}for g=1,l do a.tabActions[g]=function()j.d=g;j.sel=nil;j.mode=nil;a.filter=g end end
a.filter=j.d
local a4,ce=a.TownArt,a.oy
a.oy=0
a4.draw(d,j.d,Z)a4.pick((j.sel-1)%at+1)eb(d,Z,j.d)a.hit(0,130,480,396,function(f,e)
local g=f and a4.touch(f,e)if g then j.sel=(j.d-1)*at+g;j.mode=nil end
end,'plan')a.oy=ce
if j.mode=='city'and aX(d)then
local y,a2=a.Politics.ensureCityGov(d)a.bold(16,511,c(false,'What to build? Treasury ')..a.dollars(a2),448,19)
local R,n,u=j.menu(d,0,6,635)for g=n,u do
local M=R[g]local t=a.Works.plan(d,j.sel,'build',tostring(M[1]),'city')a.btn(8+(g-n)%2*234,532+K((g-n)/2)*34,230,32,X(M[2])..' '..a.dollars(a.Works.usual(d,t)),function()local ab,T=j.canCity(d,j.sel)
if ab then a.Works.tender(t)else a.err=T or c(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local ad,ar,ah=cv(d,j.sel,am)a.bold(16,511,ad,448,21)a.wrap(ar,536,448,21,#ah>2 and 2 or 3)for g,n in ipairs(ah)do
local du=#ah>2
local ec=#ah%2==1 and g==#ah
a.btn(8+(g-1)%2*234,(du and 584 or 614)+K((g-1)/2)*50,ec and 464 or 230,du and 46 or 60,n[1],n[2])end
a.bottom(a.go(j.back or'place'))end
local function d0()local d,i,am=dw()if not d then a.screen='map';return end
local z,br=i.d,a.Politics
a.header(c(false,'Figures: ')..C.title(i),aX(d)and c(false,'your town')or c(false,'mayor ')..N.mayor(i))a.tabs({c(false,'People'),c(false,'Buildings'),c(false,'Money')})local e=212
local function af(n,u)a.text(16,e,n,290,19);a.bold(300,e,tostring(u),168,19,true);e=e+31 end
local function aq(l)l=S(l or 0);local q=tostring(l);while true do local g;q,g=q:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if g==0 then break end end;return q end
if i.ghost or not z then a.wrap(c(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
af(c(false,'People'),aq(z.pop));af(c(false,'Children'),aq(z.kids));af(c(false,'Adults'),aq(z.adults));af(c(false,'Elderly'),aq(z.old))a.line(16,e,464,e);e=e+8
af(c(false,'At work'),aq(z.work));af(c(false,'Looking for work'),aq(z.seek));af(c(false,'Public service'),aq(z.public));af(c(false,'In private firms'),aq(z.private))
a.line(16,e,464,e);e=e+8
af(c(false,'Poor'),aq(z.poor));af(c(false,'Middle'),aq(z.middle));af(c(false,'Rich'),aq(z.rich))a.line(16,e,464,e);e=e+8
af(c(false,'Born and died in a year'),aq(z.births)..' / '..aq(z.deaths));af(c(false,'Doctors'),aq(z.doctors));af(c(false,'Crimes in a year'),aq(z.crimes))
a.text(16,e+2,c(false,'Care ')..z.care..c(false,' · clean ')..z.clean..c(false,' · safety ')..z.safe..c(false,' · roads ')..z.road,448,18)elseif a.filter==2 then
local R={}for g=1,23 do
local A=i.services and i.services[g]or i.business and i.business[g]
if A and A.count>0 then
local a7,de,aQ,M=11,1,0,0
for B=1,ac(A.open,5)do local m=j.grade(d,g,B);aQ=aQ+m;M=M+1;if m<a7 then a7,de=m,B end end
R[#R+1]={k=g,n=A.count,o=A.open,low=a7,u=de,avg=M>0 and S(aQ/M)or 0}end
end
local n,u=a.pager(716,#R,8)
for m=n,u do
local T=R[m]a.card(8,e-4,464,58,function()local Z=j.plan(d)for h=1,Z.n do if Z[h].t=='obj'and Z[h].k==T.k and Z[h].u==T.u then j.show(d,h);return end end
a.err=c(false,'It is not on the plan.')end)
a.bold(18,e+2,N.placeName(T.k),290,19)a.bold(316,e+2,T.o..(T.n>T.o and c(false,' of ')..T.n or''),120,19,true)a.text(18,e+28,T.avg>0 and(c(false,'average condition ')..T.avg..'/10'..(T.low<5 and c(false,' · worst ')..T.low..c(false,', needs repair')or''))or c(false,'closed'),440,16)
a.bold(446,e+8,'›',22,26)e=e+62
end
else
af(c(false,'Firms'),aq(i.firms));af(c(false,'Turnover a year'),'$'..aq(i.turnover));af(c(false,'Taxes a year'),'$'..aq(i.tax))for y,g in ipairs({19,20,21,13})do local A=i.business and i.business[g];if A then af('  '..N.placeName(g)..' · '..A.open,'$'..aq(A.tax))end end
a.line(16,e,464,e);e=e+8
if aX(d)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16 then
local cN,a2,dL=br.ensureCityGov(d)local ep,es,ei=br.cityBudgetNumbers(d)af(c(false,'Town treasury'),a.dollars(a2));af(c(false,'Local tax'),cN..'%');af(c(false,'Weekly revenue'),a.dollars(ep));af(c(false,'Weekly spending'),a.dollars(es))
af(c(false,'  mayor\'s buildings'),a.dollars(j.revenue(d)));af(c(false,'Weekly result'),a.dollars(ei));af(c(false,'Approval'),dL..'%')if aX(d)and am then a.btn(8,e+6,464,54,c(false,'To the mayor\'s office'),a.go('politics'))end
else a.wrap(c(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),e+4,444,24)end
end
a.bottom(a.go('town'))end
function j.tags(d)local O,i={},C.Cities()[d]
local w=a.person
local cG=#Y.props(d)if cG>0 then O[#O+1]=cG==1 and c(false,'your home')or c(false,'your homes: ')..cG elseif Y.lease and Y.lease.cid==d then O[#O+1]=c(false,'rented room')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==d then O[#O+1]=c(false,'job')end
if a.Politics and a.Politics.mayorCid==d then O[#O+1]=c(false,'you are the mayor')end
local bJ=0
for y,k in ipairs(a.Biz and a.Biz.firms or{})do if k.cid==d then bJ=bJ+1;if bJ==1 then O[#O+1]=k.name end end end
if bJ>1 then O[#O+1]=c(false,'more firms: ')..(bJ-1)end
local c3={}for y,p in ipairs(i.cells)do c3[p]=true end
for y,s in ipairs(a.Transit and a.Transit.vehicles or{})do if c3[s.hex]then O[#O+1]=a.Transit.name(s)end end
for y,b in pairs(j.own[d]or{})do if b.k=='lot'or b.k=='rent'then O[#O+1]=c(false,'land');break end end
local m=a.Family and a.Family.p
if m and m.cid==d then O[#O+1]=m.n end
if w and w.home==d and not w.noKin then O[#O+1]=c(false,'family')end
return O
end
local function dK(bu)local l=ay()-bu
return l<=0 and c(false,'today')or l<60 and l..c(false,' days ago')or l<720 and K(l/30)..c(false,' months ago')or K(l/365)..c(false,' years ago')
end
local function d_()a.header(c(false,'My places'),c(false,'Tap to see it on the map'))a.tabs({c(false,'Mine'),c(false,'Been there')})local R={}for d,i in ipairs(C.Cities())do
if a.filter==1 then
local cP=j.tags(d)if#cP>0 then R[#R+1]={hex=i.cells[1],cid=d,name=C.title(i),sub=table.concat(cP,', '),key=-#cP}end
elseif b1.seenDay[d]and b1.visited[d]then
R[#R+1]={hex=i.cells[1],cid=d,name=C.title(i),sub=c(false,'last time ')..dK(b1.seenDay[d]),key=-b1.seenDay[d]}
end
end
if a.filter==1 then
for y,s in ipairs(a.Transit and a.Transit.vehicles or{})do
if not C.S(s.hex)then R[#R+1]={hex=s.hex,name=a.Transit.name(s),sub=c(false,'left on the way: ')..C.name(s.hex),key=0}end
end
end
table.sort(R,function(n,u)if n.key==u.key then return n.hex<u.hex end;return n.key<u.key end)
if#R==0 then a.wrap(c(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local n,u=a.pager(716,#R,6)for g=n,u do
local T=R[g]local e=208+(g-n)*83
local aj=T.hex==a.hero or T.cid and T.cid==C.S(a.hero)a.card(8,e,464,77);a.hit(8,e,aj and 464 or 334,77,function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil;a.screen='map'end)a.bold(18,e+7,T.name,310,21)a.wrap(T.sub,e+34,310,19,2)
if aj then a.text(344,e+26,c(false,'you are here'),120,18,true)else a.btn(344,e+10,122,56,c(false,'Go there'),function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil
if T.cid and C.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function dY()local w=a.person
local q=S(w.stress or 0)local d=C.S(a.hero)local i=d and C.Cities()[d]if i and i.ghost then d,i=nil,nil end
a.header(c(false,'Nerves: ')..q..c(false,' of 100'),q>=70 and c(false,'the limit: crafts grow half as fast, illness is easier')or q>=45 and c(false,'tension is building, time to rest')or c(false,'all calm'))
a.box(8,72,464,18);a.ink(10,74,K(460*aM(q,0,100)/100),14)local y,eq=a.Week.shelterInfo(w)local bj=w.housing
local ej=(bj=='own'or bj=='relatives')and 8 or bj=='rent'and 5 or 2
local aS=c(false,'A night now takes off ')..ej..' ('..eq..c(false,'; 8 in your own house, 5 under a roof, 2 outdoors). ')
if a.Week.tempo=='hard'then aS=aS..c(false,'The hard pace adds 6 with every shift. ')end
if w.traits and w.traits.shell then aS=aS..c(false,'Shell shock adds 2 a day. ')end
if(w.rentDebt or 0)>0 then aS=aS..c(false,'The housing debt gives no peace either. ')end
aS=aS..c(false,'Quarrels, raids, debts and hard decisions cost nerves too.')local e=a.wrap(aS,100,444,23,6)+8
a.bold(16,e,c(false,'What helps now:'),448,19);e=e+28
local function b2(a0,cC,bf,c6,d5,eg)
a.btn(8,e,464,52,a0,function()if w.cash<bf then a.err=c(false,'You need ')..a.dollars(bf)..'.';return end
if not a.Week.spend(cC)then return end
G.tx(function()w.cash=w.cash-bf;w.stress=F(0,(w.stress or 0)-c6);w.satiety=ac(100,w.satiety+d5);w.mood=ac(100,(w.mood or 60)+eg);a.err=c(false,'That helped: stress -')..c6..'.'end)
end)e=e+57
end
if a.Week.tempo=='hard'then a.btn(8,e,464,52,c(false,'Slow down at work'),function()G.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=c(false,'You now work at a normal pace.')end);e=e+57 end
if i then
b2(c(false,'Park · 1 h · stress -10'),60,0,10,-2,6)b2(c(false,'Bar · 1 h 30 min, $4 · stress -18'),90,4,18,12,10)if i.class>=2 then b2(c(false,'Restaurant · 1 h 30 min, $9 · stress -14'),90,9,14,65,14)end
a.btn(8,e,464,52,c(false,'Talk to people · stress -3 each'),function()a.open('place',3)end);e=e+57
else
b2(c(false,'Sit by the fire · 1 h · stress -7'),60,0,7,0,4)end
if e<626 then a.btn(8,e,464,52,c(false,'A day of rest · stress -12'),function()G.tx(function()a.Week.restDay()end)end);e=e+57 end
a.bottom(a.go('hero'))end
local function dl()j.own,j.fix,j.cid,j.sel,j.d,j.mode={},{},nil,nil,1,nil;a5={}end
G.reg('town',{reset=dl,week_end=dy,year_end=function()a5={}end,extra=function()return{o=j.own,f=j.fix}end,
setExtra=function(f)dl()j.own,j.fix=f.o or{},f.f or{}if(next(j.own)or next(j.fix))and#C.Cities()>0 then N.refresh()end
end,screens={town=d3,town_sum=d0,spots=d_,nerves=dY},})
end
do
local a=G.V
local x=a.Iso
local K,ac,F,S,aM=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local ae=a.roll
local C=a.World
local ag,bv,bi,aW,ax,I,U,cu,_=x.walls,x.flat,x.gable,x.hip,x.round,x.tree,x.line,x.cover,x.P
local az=6
local aC,aT,cl,cp,bZ,cm=40,30,240,130,526,165
local as={tall={},cache=nil}a.TownArt=as
local function aG(B,s,E,z,o,v,dM,cF)bi(B,s,B+E,s+z,o,v,dM);ag(B,s,B+E,s+z,0,o,{nl=cF or 2,wh=4})end
local function ak(D,aw,L,al,o,d4,cF,E)bv(D,aw,L,al,o);ag(D,aw,L,al,0,o,{nl=cF,fl=d4,w=E or 2})end
local function dT(D,al,L,dE,cU,l)local i={}for g=0,l-1 do
local B=D+(L-D)*(g+0.5)/l
local f,e=_(B,al,0)for m=0,2 do local n,u=e-dE,e-cU;if m%2==1 then n,u=u,n end;i[#i+1]=f-1+m;i[#i+1]=n;i[#i+1]=f-1+m;i[#i+1]=u end
if g<l-1 then local dC,dD=_(D+(L-D)*(g+1.5)/l,al,0);i[#i+1]=f+1;i[#i+1]=e-cU;i[#i+1]=dC-1;i[#i+1]=dD-cU;i[#i+1]=dC-1;i[#i+1]=dD-dE end
end
x.path(i)end
local function cO(D,aw,L,al,o,v,l)bi(D,aw,L,al,o,v,'v',3)dT(D+0.02,al,L-0.02,1,o-1,l)ag(D,aw,L,al,0,o,{})U({D-0.04,al+0.05,0,L+0.04,al+0.05,0,L+0.04,aw,0})end
local function b9(D,aw,L,al)local i={}
local function dr(n,u,p,z,l)for g=0,l do local m=g/l;local B,s=n+(p-n)*m,u+(z-u)*m;for y,ao in ipairs({3,5,0,3})do i[#i+1]=B;i[#i+1]=s;i[#i+1]=ao end end end
dr(D,al,L,al,7);dr(L,al,L,aw,7)U(i)end
local function cs(D,aw,L,al,l)local i={}for g=0,l do local B=D+(L-D)*g/l;local n,u=aw,al;if g%2==1 then n,u=u,n end;for y,E in ipairs({B,n,0,B,u,0})do i[#i+1]=E end end
U(i)end
local function di(s)local i={}for g=0,10 do local B=g/10;for y,E in ipairs({B,s-0.03,0,B,s+0.07,0,B,s+0.04,0,ac(1,B+0.1),s+0.04,0,ac(1,B+0.1),s,0,B,s,0,B,s-0.03,0})do i[#i+1]=E end end
U(i)end
local function bq(D,L,s,o,eB)bv(D,s-0.05,L,s+0.05,o,0);ag(D,s-0.05,L,s+0.05,1,o,{nl=eB,wh=3,dark=2})end
local function c0(D,L,s,ao)local i={}for g=0,6 do local B=D+(L-D)*g/6;for y,E in ipairs(g%2==0 and{B,s,ao,B,s+0.1,ao-4}or{B,s+0.1,ao-4,B,s,ao})do i[#i+1]=E end end
for y,E in ipairs({L,s+0.1,ao-4,D,s+0.1,ao-4,D,s,ao,L,s,ao})do i[#i+1]=E end
U(i);cu({D,s,ao,L,s,ao,L,s+0.1,ao-4,D,s+0.1,ao-4})
end
local function cw(B,s,o)local f,e=_(B,s,0)local i={}for m=0,3 do local n,u=e+m*0.6,e+m*0.6-o;if m%2==1 then n,u=u,n end;i[#i+1]=f+m;i[#i+1]=n;i[#i+1]=f+m;i[#i+1]=u end
x.path(i)end
local function aZ()local n,u={_(0.1,0.9,4)},{_(0.9,0.9,20)}for m=0,1 do x.path({n[1],n[2]-m,u[1],u[2]-m});local p,z={_(0.1,0.9,22)},{_(0.9,0.9,2)};x.path({p[1],p[2]-m,z[1],z[2]-m})end
end
local P={}P[1]=function(q)I(0.86,0.86,13);I(0.62,0.92,12)x.flag(0.5,0.4,24,14);aW(0.14,0.2,0.86,0.58,17,8);cw(0.5,0.58,7);ag(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
P[2]=function()x.flag(0.42,0.42,40,10);ax(0.42,0.42,9,9,20,29,'dome')
cO(0.3,0.5,0.56,0.8,15,7,4)ak(0.1,0.16,0.88,0.6,18,2,8);I(0.85,0.85,13);I(0.1,0.9,12);return 46
end
P[3]=function()x.redcross(0.42,0.34,46,13)ak(0.52,0.54,0.88,0.84,13,1,3);ak(0.14,0.16,0.74,0.54,36,4,6);x.car(0.3,0.8,true);I(0.12,0.78,11);return 56
end
P[22]=function()x.redcross(0.4,0.4,30,11);ak(0.16,0.2,0.7,0.62,21,2,5);I(0.84,0.7,15);I(0.8,0.88,12);I(0.4,0.86,10);return 40 end
P[23]=function()aG(0.12,0.18,0.6,0.36,15,10,'u',5);I(0.84,0.36,15);I(0.86,0.66,14);U({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});b9(0.08,0.1,0.94,0.92);return 34 end
P[4]=function()x.car(0.5,0.88,true);x.flag(0.36,0.36,24,13)bv(0.16,0.18,0.76,0.66,22);cw(0.46,0.66,8)ag(0.16,0.18,0.76,0.66,18,22,{dark=1});ag(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
P[5]=function()bv(0.14,0.56,0.86,0.8,11,0);bq(0.2,0.5,0.7,7,5);bq(0.55,0.85,0.7,7,5)
U({0.16,0.8,0,0.16,0.8,11});U({0.5,0.8,0,0.5,0.8,11});U({0.84,0.8,0,0.84,0.8,11})ak(0.14,0.16,0.6,0.4,14,1,5,3);I(0.8,0.28,14);return 24
end
P[6]=function()bq(0.02,0.3,0.84,9,4);bq(0.34,0.62,0.84,9,4);bq(0.66,0.9,0.84,10,2);di(0.84)
local f,e=_(0.5,0.56,33)aW(0.4,0.36,0.6,0.56,40,12);x.path({f-6,e-6,f-2,e-5,f-2,e,f-6,e-1,f-6,e-6,f-4,e-3,f-3,e-4});ag(0.4,0.36,0.6,0.56,14,40,{})aW(0.08,0.28,0.92,0.58,14,8);ag(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
P[7]=function()bq(0.3,0.62,0.8,8,0);bq(0.64,0.86,0.8,12,1);di(0.8);aG(0.12,0.14,0.34,0.46,13,8,'v',1);aG(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
P[8]=function()for g=2,0,-1 do ak(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
U({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});U({0.55,0.6,34,0.55,0.6,18})
aG(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
P[9]=function(q)for g=0,5 do local n=g*1.05+0.5;if math.sin(n)+math.cos(n)>0 then I(0.5+0.38*math.cos(n),0.5+0.38*math.sin(n),8)end end
if q%2==0 then
local f,e=_(0.5,0.5,34);x.path({f,e-13,f-2,e-11,f-2,e-8,f+2,e-8,f+2,e-11,f,e-13,f,e-8,f-4,e-5,f+6,e-9,f-4,e-5,f-2,e,f+2,e,f+3,e-7});ax(0.5,0.5,3,3,8,34)
else ax(0.5,0.5,4,1,8,44)end
ak(0.4,0.4,0.6,0.6,8,1,0);x.disc(0.5,0.5,17);x.disc(0.5,0.5,24)for g=0,5 do local n=g*1.05+0.5;if math.sin(n)+math.cos(n)<=0 then I(0.5+0.38*math.cos(n),0.5+0.38*math.sin(n),8)end end
return 46
end
P[10]=function()
local f,e=_(0.44,0.68,13);x.path({f-7,e-4,f+5,e+3,f+5,e-5,f-7,e-12,f-7,e-4,f-7,e-12,f-1,e-3,f+5,e-5})aW(0.16,0.22,0.74,0.66,20,9);ag(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});I(0.86,0.56,14);I(0.6,0.88,11);return 36
end
P[20]=function(q,cT)local o=cT>=1950 and 52 or 34;ak(0.24,0.22,0.68,0.64,o,K(o/7),5);ak(0.16,0.2,0.86,0.8,8,1,7);return o+6 end
P[11]=function()aW(0.66,0.24,0.84,0.42,42,9);ag(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bv(0.12,0.26,0.64,0.68,17);for g=0,2 do local D,L=0.16+g*0.16,0.27+g*0.16;U({D,0.68,0,D,0.68,11,L,0.68,11,L,0.68,0,D,0.68,4,L,0.68,4,L,0.68,8,D,0.68,8})end
ag(0.12,0.26,0.64,0.68,0,17,{});x.car(0.46,0.88,true);return 54
end
P[12]=function()cO(0.2,0.14,0.8,0.7,19,12,6);I(0.12,0.88,11);I(0.9,0.82,12);return 38 end
P[13]=function(q,y,y,aE)if not aE then x.smoke(0.2,0.2,60,8);x.smoke(0.4,0.2,50,7)end
ax(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local D,L=0.08+g*0.17,0.25+g*0.17
U({D,0.84,14,D,0.84,23,L,0.84,14,L,0.38,14,D,0.38,23,D,0.84,23})local n,u={_(D,0.84,23)},{_(D,0.38,23)};local p,z={_(L,0.38,14)},{_(L,0.84,14)}x.hatch(n[1],n[2],u[1],u[2],p[1],p[2],z[1],z[2],4);cu({D,0.84,14,D,0.84,23,D,0.38,23,L,0.38,14,L,0.84,14})
end
ag(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});ax(0.2,0.2,4,3,0,60);ax(0.4,0.2,4,3,0,50);b9(0.04,0.04,0.96,0.95);return 62
end
P[14]=function()local f,e=_(0.56,0.7,0)x.path({f-20,e-12,f-22,e-20,f-18,e-19,f-13,e-12,f+12,e+3,f+16,e+7,f+10,e+7,f-18,e-9,f-20,e-12})
x.path({f-2,e-5,f+12,e-15,f+17,e-14,f+6,e-1});x.path({f-5,e-2,f-16,e+8,f-11,e+9,f+4,e+3,f-6,e-2,f-15,e+8})x.mark({f-22,e-20,f-18,e-19,f-13,e-12,f+16,e+7,f+10,e+7,f-18,e-9});x.mark({f-2,e-5,f+12,e-15,f+17,e-14,f+6,e-1});x.mark({f-5,e-2,f-16,e+8,f-11,e+9,f+4,e+3})
U({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do U({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
aG(0.14,0.1,0.42,0.34,10,10,'v',0);ax(0.78,0.26,3,3,0,22);return 30
end
P[15]=function(y,y,y,aE)if not aE then x.smoke(0.74,0.6,38,9)end
ax(0.74,0.64,14,9,0,36);ax(0.3,0.72,14,9,0,34)ak(0.16,0.14,0.7,0.4,20,2,6);ax(0.84,0.2,3,2,0,54);return 56
end
P[16]=function()ax(0.48,0.48,11,13,26,40,'cone')U({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});ax(0.48,0.48,3,3,0,26)
aG(0.1,0.16,0.26,0.24,8,6,'u',1);I(0.84,0.82,12);I(0.14,0.82,13);return 68
end
P[17]=function()for y,p in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local f,e=_(p[1],p[2],5);x.path({f-13,e,f+13,e,f,e-8,f,e+8});ax(p[1],p[2],15,15,0,5)end;aG(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
P[18]=function(q)for y,p in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local f,e=_(p[1],p[2],0);local v=p[3]local i={f-v,e,f-v*0.6,e-v*0.5,f-v*0.3,e-v*0.45,f,e-v*0.8,f+v*0.3,e-v*0.55,f+v*0.7,e-v*0.4,f+v,e,f-v,e}x.path(i);for g=0,4 do local n=f-v*0.6+g*v*0.3;x.path({n,e-2-g%3*2,n+4,e-4-g%2*2,n+3,e-1})end
x.mark(i)end
return 18
end
P[19]=function(q)local o=q%3==0 and 24 or 15
c0(0.18,0.68,0.64,11)if o>20 then bv(0.16,0.22,0.7,0.64,o)else aW(0.16,0.22,0.7,0.64,o,8)end
if o>20 then ag(0.16,0.22,0.7,0.64,12,o,{nl=5,wh=5})end
ag(0.16,0.22,0.7,0.64,0,ac(o,12),{nl=3,w=5,wh=4});if o<=20 then ag(0.16,0.22,0.7,0.64,12,o,{})end
I(0.86,0.5,12);I(0.5,0.9,10);return o+10
end
P[21]=function()for y,p in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do bi(p[1],p[2],p[1]+0.32,p[2]+0.24,8,6,'u',2);U({p[1],p[2]+0.24,0,p[1],p[2]+0.24,8});U({p[1]+0.32,p[2]+0.24,0,p[1]+0.32,p[2]+0.24,8});ak(p[1]+0.03,p[2]+0.05,p[1]+0.29,p[2]+0.2,4,1,0)end
return 22
end
P.hall=function(q)x.flag(0.46,0.5,70,12);aW(0.37,0.42,0.57,0.62,46,24,2)local f,e=_(0.47,0.62,38);x.path({f-3,e-3,f+3,e,f+3,e+5,f-3,e+2,f-3,e-3,f,e+1,f+1,e-2})ag(0.37,0.42,0.57,0.62,10,46,{});aW(0.1,0.2,0.88,0.6,20,9)ag(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});I(0.14,0.86,11);I(0.86,0.84,12);return 82
end
P.flat=function(q)ak(0.18,0.22,0.82,0.54,60,9,7);I(0.3,0.8,12);I(0.7,0.82,13);x.car(0.5,0.94,q%2==0);return 62 end
P.bc=function(q)ak(0.3,0.24,0.66,0.58,76,12,6,3);ak(0.16,0.18,0.86,0.76,9,1,8);U({0.48,0.4,76,0.48,0.4,92});x.car(0.5,0.94,q%2==0);return 92 end
P.sq=function()for g=0,3 do local n=0.8+g*1.57;I(0.5+0.36*math.cos(n),0.5+0.36*math.sin(n),12)end;x.disc(0.5,0.5,9);x.disc(0.5,0.5,19);return 24 end
P.bank=function()cO(0.22,0.2,0.78,0.72,22,10,5);x.car(0.5,0.92,true);return 40 end
P.club=function(q)local n,u={_(0.2,0.62,22)},{_(0.66,0.62,22)}x.path({n[1],n[2],u[1],u[2],u[1],u[2]-9,n[1],n[2]-9,n[1],n[2],n[1]+3,n[2]-3,n[1]+6,n[2]-4,u[1]-5,u[2]-7,u[1]-3,u[2]-3});x.mark({n[1],n[2],u[1],u[2],u[1],u[2]-9,n[1],n[2]-9})
ak(0.14,0.2,0.74,0.64,18,1,0);cw(0.42,0.64,9);I(0.88,0.7,13);return 34
end
P.church=function(q)I(0.86,0.86,14);I(0.9,0.5,13)if q%2==0 then x.cross(0.3,0.66,56,11);ax(0.3,0.66,8,8,34,46,'dome')else x.cross(0.3,0.66,66,10);aW(0.2,0.56,0.4,0.76,38,28,2)end
ag(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});bi(0.34,0.2,0.7,0.72,17,14,'v',3);ag(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
P.park=function(q)for y,p in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do I(p[1],p[2],p[3])end
local f,e=_(0.52,0.56,0);x.path({f-6,e-2,f-1,e-2,f+4,e,f+9,e});x.path({f-10,e+2,f-4,e+3})x.disc(0.52,0.56,15,true);x.disc(0.52,0.56,18)for y,p in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do I(p[1],p[2],p[3])end
return 26
end
local function c7(q,p,aF,cT)if aF>=3 and cT>=1958 and q%5==0 then ak(0.2,0.24,0.8,0.56,54,8,7);I(0.84,0.8,12);I(0.5,0.86,13);return 56
elseif aF>=3 and q%5<=1 or aF==2 and q%6==0 then
ak(0.14,0.2,0.84,0.5,32,4,8);I(0.3,0.76,13);I(0.62,0.8,14);x.car(0.5,0.95,true);return 36
elseif aF>=2 and q%5==2 then
for g=2,0,-1 do aG(0.12+g*0.25,0.22,0.23,0.4,16,10,'v',2)end
I(0.36,0.84,10);I(0.74,0.86,11);return 30
elseif q%5==3 then
I(0.84,0.72,15);aG(0.16,0.2,0.5,0.42,13,11,q%2==0 and'u'or'v',3);cs(0.14,0.72,0.56,0.9,7);return 30
elseif q%5==4 then
aG(0.52,0.5,0.34,0.32,9,9,'u',2);aG(0.14,0.16,0.34,0.34,10,9,'v',1);I(0.8,0.26,14);I(0.24,0.78,12);return 28
end
I(0.18,0.8,13);aG(0.28,0.24,0.5,0.4,12,11,'u',3);b9(0.1,0.12,0.92,0.92);return 28
end
local function dB(q,ew)
local R={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,p in ipairs(R)do if not(ew and(g+q)%2==0 or x.lod>0 and g%3==2)then I(p[1],p[2],15+(q*7+g*5)%7,(q+g*3)%5<3)end end
return 26
end
local function c9(q)local o=q%3
if o==0 then cs(0.1,0.1,0.9,0.9,9)elseif o==1 then local i={};for g=0,9 do local s=0.1+g*0.09;local n,u=0.1,0.9;if g%2==1 then n,u=u,n end;for y,E in ipairs({n,s,0,u,s,0})do i[#i+1]=E end end;U(i)else for g=0,2 do for m=0,2 do if(g+m)%2==0 then ax(0.22+g*0.28,0.22+m*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function cK(q)local function cj(D,aw,L,al,l,dU)local i,M={D,aw,0},{}for g=0,l do local m=g/l;local ao=g%2==0 and 15-(q+g)%3*3 or 5+(q+g)%4*2;for y,E in ipairs({D+(L-D)*m,aw+(al-aw)*m,ao})do i[#i+1]=E end end
for y,E in ipairs({L,al,0,D,aw,0})do i[#i+1]=E end
U(i)if dU then local n,u,p,z={_(D,aw,0)},{_(L,al,0)},{_(L,al,8)},{_(D,aw,8)};x.hatch(n[1],n[2],u[1],u[2],p[1],p[2],z[1],z[2],3)end
cu(i)end
for g=0,3 do local f,e=_(0.2+g*0.2,0.84+(g%2)*0.06,0);x.path({f-4,e,f-1,e-4,f+3,e-3,f+5,e,f-4,e})end
cj(0.2,0.66,0.72,0.66,4);cj(0.72,0.66,0.72,0.2,3,true)U({0.3,0.3,0,0.6,0.5,16});cj(0.2,0.2,0.2,0.62,3);cj(0.2,0.2,0.72,0.2,4)return 24
end
local function cQ(q)for g=0,3 do local f,e=_(0.25+(g*37+q*13)%50/100,0.25+(g*23+q*29)%55/100,0);x.path({f-4,e-4,f-1,e,f-1,e-6,f,e,f+3,e-5})end;return 6 end
local function eA(q)for g=0,2 do local f,e=_(0.3+g*0.2,0.7-g*0.22+(q+g)%3*0.1,0);x.path({f-12,e,f-7,e-2,f-2,e,f+3,e-2,f+8,e})end;return 2 end
local function eC()U({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});U({0.3,0.3,55,0.3,0.3,34})
ag(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do U({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
U({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});U({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local f,e=_(0.46,0.86,0);x.path({f-9,e,f-3,e-5,f+3,e-5,f+9,e,f-9,e});return 60
end
local function eh(o)local dp=o and a.Home and a.Home.shape and a.Home.shape(o)or{2}local k,E=#dp,0
for y,l in ipairs(dp)do E=F(E,l)end
local z=0.16+E*0.11
local cB=4+k*9
local D=0.5-z/2
if o and a.Market and not a.Market.hasYard(o)then ak(0.18,0.2,0.8,0.56,36,4,7);I(0.4,0.8,12)
return 40 end
I(0.88,0.78,14);aW(D,0.24,D+z,0.62,cB,10);ag(D,0.24,D+z,0.62,0,cB,{nl=ac(8,E+1),fl=k,wh=5});cs(0.16,0.74,0.6,0.9,7)return cB+14
end
as.KIND=P
local function d2(d,i,h,b)local q=ae(d*43+h,841,1000)local aF=i.class or 1
if b.t=='obj'then local k=P[b.k];local o=20;if not b.open then aZ()end;if k then o=k(q,a.year,aF,not b.open)end;return o end
if b.t=='own'then
local m=b.o
if m.w and m.k=='raze'then U({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});U({0.4,0.26,47,0.4,0.26,26});return F(52,cK(q))end
if m.w then return eC()end
if m.k=='m'then local g=tonumber(m.s)or m.s;if g=='homes'or g=='social'then ak(0.12,0.5,0.86,0.74,26,3,8);ak(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(P[g]or P[20])(q,a.year,aF)end
if m.k=='firm'then
for y,k in ipairs(a.Biz.firms)do if k.id==m.f then local g=not a.Biz.retail(k)and 13 or k.fmt==1 and 21 or 19;return P[g](q,a.year,aF,k.cond<=0 or k.conserved)end end
return cQ(q)elseif m.k=='shop'then x.smoke(0.8,0.3,40,7);ax(0.8,0.3,3,2,0,40);bi(0.1,0.16,0.4,0.84,13,9,'v');ag(0.1,0.16,0.4,0.84,0,13,{nl=2});bi(0.42,0.4,0.72,0.84,13,9,'v');ag(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then bi(0.1,0.16,0.88,0.7,15,10,'u',4);U({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});ag(0.1,0.16,0.88,0.7,0,15,{});x.car(0.5,0.88,true);return 30
elseif m.k=='block'then local l=#m.g;ak(0.14,0.2,0.84,0.6,l*10+4,l,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then c0(0.2,0.78,0.6,9)end;x.car(0.5,0.92,true);return l*10+8
elseif m.k=='rent'then ak(0.14,0.2,0.84,0.6,38,4,8,3);I(0.4,0.86,12);return 42
elseif m.k=='home'then
return eh(a.Works.homeAt(d,h))end
local f,e=_(0.5,0.78,0);x.path({f,e,f,e-12,f-9,e-12,f-9,e-20,f+9,e-20,f+9,e-12,f,e-12});x.mark({f-9,e-20,f+9,e-20,f+9,e-12,f-9,e-12})b9(0.08,0.08,0.93,0.93)if m.b=='house'then return c7(q,4,aF,a.year)elseif m.b=='wood'then return dB(q)elseif m.b=='ruin'then return cK(q)elseif m.b=='field'then return c9(q)
elseif m.b=='bld'and P[m.bk]then aZ();return P[m.bk](q,a.year,aF,true)or 20 end
return 20
end
if P[b.t]then return P[b.t](q,a.year,aF)end
if b.t=='wood'then return dB(q)elseif b.t=='field'then return c9(q)elseif b.t=='ruin'then return cK(q)elseif b.t=='house'then return c7(q,b.c or 5,aF,a.year)end
return cQ(q)end
local function ek(d,i,z,h,W)local q=ae(d*53+z*400+(h+9)*20+W+9,843,1000)if z==3 and W-h>=6 or z~=3 and(i.class or 1)<=2 and i.river and W-h>=8 then return eA(q)end
if q%3==0 then cQ(q)end
end
local dG={[3]=1,[6]=1,hall=1}local function dP(d,i,z,Z)
x.begin(0,cp,479,bZ,aC,aT,cl,cm)local bo={}for aQ=18,-8,-1 do
for h=F(-5,aQ-11),ac(11,aQ+5)do
local W=aQ-h
local f,e=cl+(h-W)*aC,cm+(h+W+1)*aT
if f>-aC and f<480+aC and e>cp-aT and e<bZ+aT+30 then
x.at(h,W)if h>=0 and h<az and W>=0 and W<az then
local l=(z-1)*az*az+W*az+h+1
bo[W*az+h+1]=d2(d,i,l,Z[l])or 10
U({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(x.lod>1 and(h+W)%2==0)then ek(d,i,z,h,W)end
end
end
end
x.at(0,0)if not i.ghost then
for g=0,3 do x.car(0.6+(d*7+g*31)%50/10,({3,1,5,2})[g+1],true)end
for y,n in ipairs({2.96,3.04})do U({n,6,0,n,11,0});U({n,0,0,n,-6,0});U({6,n,0,11,n,0});U({0,n,0,-6,n,0})end
end
return x.tidy(),bo
end
function as.draw(d,z,Z)local p=as.cache
if not p or p.plan~=Z or p.d~=z or p.cid~=d then
local i=C.Cities()[d]
local O,bo
for ed=0,3 do x.lod=ed;O,bo=dP(d,i,z,Z);if#O<=800 then break end end
x.lod=0
p={plan=Z,d=z,cid=d,out=O,tall=bo}as.cache=p
end
x.show(p.out)return p
end
function as.spot(l)local h,W=(l-1)%az,K((l-1)/az);return cl+(h-W)*aC,cm+(h+W+1)*aT end
function as.touch(f,e)local bo=as.cache and as.cache.tall or{}for aQ=2*az-2,0,-1 do
for h=F(0,aQ-az+1),ac(az-1,aQ)do
local l=(aQ-h)*az+h+1
local aH,c5=as.spot(l)local bh=math.abs(f-aH)if bh<=aC and e<=c5+aT*(1-bh/aC)and e>=c5-F((bo[l]or 0)*(bh<aC*0.62 and 1 or 0),aT*(1-bh/aC))then return l end
end
end
end
function as.pick(l)local f,e=as.spot(l)local o=as.cache and as.cache.tall[l]or 20
a.g:polyline({f-aC+3,e,f,e-aT+3,f+aC-3,e})for m=0,3 do a.g:polyline({f-aC+1+m,e,f,e+aT-1-m,f+aC-1-m,e})end
local bz=F(cp+24,e-o-4)local w,cy={},false
for g=0,16 do
local E=g<=7 and g or K((7.5*7.5-(g-9)*(g-9))^0.5+0.5)if g>7 then E=F(0,E)end
local n,u=f-E,f+E
if cy then n,u=u,n end;cy=not cy
w[#w+1]=n;w[#w+1]=bz-g;w[#w+1]=u;w[#w+1]=bz-g
end
a.cut(f-9,bz-18,19,13);a.g:polyline(w);a.cut(f-2,bz-12,5,5)end
function as.label(l,q,Q)
local f,e=as.spot(l)local E=15+K(utf8.len(q)*9.6)local cc,bx=aM(f-K(E/2),2,478-E),e+aT-15
if bx+20>bZ then bx=bZ-20 end
a.cut(cc,bx,E,19);a.box(cc,bx,E,19)if Q then a.ink(cc,bx,4,19)end
a.text(cc+(Q and 5 or 2),bx,q,E-(Q and 6 or 4),16,true)end
function as.named(b,cx)return dG[b.t=='obj'and b.k or b.t]and cx end
G.reg('townart',{reset=function()as.cache=nil end})
end
do
local a=G.V
local K,ac,F,S,aM=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local c,ae=a.L,a.roll
local C,N,Y,j=a.World,a.Civic,a.Items,a.Town
local function X(s)return c(s[1],s[2])end
local function ay()return a.elapsed or 0 end
local function aL(l)return-K(-l)end
local function b7(l)return a.Scene.dice(l)end
local r={gone={},job=nil,dir=nil}a.Works=r
local function aX(d)return a.Politics.mayorCid==d end
local function Q(d)local v=j.own[d];if not v then v={};j.own[d]=v end;return v end
function r.wage(d)return aM(S((N.meanWeeklyWage(C.Cities()[d])or 30)*0.75),14,50)end
local cn={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}r.MAN=cn
function r.razeMan(b)local g=b.t=='obj'and b.k or b.t=='own'and(b.o.k=='m'and(tonumber(b.o.s)or b.o.s)or b.o.k=='lot'and(b.o.bk or b.o.b)or b.o.k)or b.t
if g=='house'then return 8+K((b.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[g]or F(4,aL((cn[g]or 16)/2))
end
function r.buildMat(d,au)return S(au*r.wage(d)*0.4)end
function r.razeMat(d,au)return S(au*r.wage(d)*0.1)end
function r.usual(d,t)return S(t.mw*r.wage(d)*1.25+t.mat)end
function r.plan(d,h,n,H,bm)local b=j.plan(d)[h]
local ck=r.wage(d)local t={cid=d,i=h,a=n,key=H,pay=bm,mw=0,mat=0}if n=='raze'or n=='move'then
local au=r.razeMan(b)if n=='raze'then t.mw,t.mat=au,r.razeMat(d,au)else t.mat=S(au*ck*1.35);t.rmw=au end
if b.t=='house'and bm=='city'then t.mat=t.mat+r.comp(d,h)end
end
if n=='build'or n=='move'then
local au
if bm=='city'then au=cn[tonumber(H)or H]or 20;t.mat=t.mat+r.buildMat(d,au)if n=='build'then local v=r.razeMan(b);au=au+v;if b.t=='house'then t.mat=t.mat+r.comp(d,h)end end
else
local p=j.buildCost(d,H,j.firmNear(d,h))
au=F(4,S(p*0.52/ck));t.mat=S(p*0.35)end
t.mw=t.mw+au
end
if n=='go'then t.mw=F(1,aL(b.o.mw or 1));t.mat=0 end
return t
end
function r.comp(d,h)return S((j.landPrice(d,h)or 60)*0.6)end
local dF={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},
{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},
}function r.offers(t)local O,ck,u={},r.wage(t.cid),K(ay()/14)local q=t.cid*1000+t.i
for g=1,3 do
local function v(m,l)return ae(q+g*7,u*5+861+m,l)end
local l=g==1 and 1+v(1,3)or g==2 and 4+v(1,3)or 9+v(1,5)l=ac(l,F(g+1,aL(t.mw/(g==3 and 1.2 or 2))))
local dz=F(1,aL(t.mw/l))local ee=g==1 and 7+v(2,8)or g==2 and 20+v(2,10)or 38+v(2,17)local av=S(l*dz*ck*(g==1 and 0.9 or g==3 and 1.15 or 1)*(1+ee/100)+t.mat)O[g]={name=dF[g][v(3,5)],n=l,weeks=dz,price=av,first=aL(av*0.4),k=g,
late=g==1 and 48+v(4,17)or g==2 and 22+v(4,13)or 5+v(4,8),scam=g==1 and 1+v(5,2)or g==2 and 1 or 0,early=g==1 and 0 or g==2 and 8+v(6,7)or 32+v(6,16)}end
return O
end
local function bQ(b,d)if b.py=='c'then local y,ex=a.Politics.ensureCityGov(d);return ex end
local k=r.firm(b.f)
return a.person.cash+(k and F(0,k.cash)or 0)end
local function bm(b,d,l)if b.py=='c'then a.Politics.treasury[d]=a.Politics.treasury[d]-l
else local k=r.firm(b.f);if k then a.Biz.payFrom(k,l)else a.person.cash=a.person.cash-l end end
end
function r.firm(aB)for l,k in ipairs(a.Biz and a.Biz.firms or{})do if k.id==aB then return k,l end end end
function r.away(k)local l=0
for y,b in pairs(j.own[k.cid]or{})do if b.w and b.cw and b.cw.f==k.id then l=l+b.cw.n end end
if k.b and k.b.cw then l=l+k.b.cw.n end
return ac(l,k.workers or 0)end
function r.hands(d)local c1,aD
for y,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==d and not k.illegal and k.cond>0 then local l=(k.workers or 0)-r.away(k);if l>(aD or 0)then c1,aD=k,l end end
end
return c1,aD or 0
end
local cW=0.75
function r.crewWeeks(au,l)return F(1,aL(au/(l*cW)))end
function r.crew(d,h,z)local b=Q(d)[h]
if not b or not b.cw then return false end
local k=r.firm(b.cw.f)if not k or z>0 and(k.workers or 0)-r.away(k)<1 then return false,c(false,'There are no free workers.')end
if b.cw.n+z<0 then return false end
return G.tx(function()b.cw.n=b.cw.n+z;if b.cw.n>0 then b.w=r.crewWeeks(b.mw,b.cw.n)end;return true end)
end
function r.gains(d,g)local l=0
for y,b in pairs(j.own[d]or{})do if b.k=='m'and not b.w and b.s==tostring(g)then l=l+1 end end
local A=C.Cities()[d].services[g]return l,l*(A and not A.built and F(1,S(A.count/5))or 1)end
function r.loss(d,g)local i=C.Cities()[d]
local A=i.services and i.services[g]local aI,a_,cI=0,r.gains(d,g)for H,s in pairs(r.gone[d]or{})do if s and tonumber(H:match('^(%d+):'))==g then aI=aI+1 end end
local aV=A and not A.built and(aI>0 and j.plan(d).shown[g]or ac(5,A.count))or 0
return aI>0 and aM((aI-a_)/F(1,aV),0,1)or 0,aI,a_,aV,cI
end
function r.lacks(d,g)return r.loss(d,g)>=1 end
local cV={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function r.anger(d,h,dS)local b=j.plan(d)[h]local i=C.Cities()[d]local g=b.t=='obj'and b.k or b.t=='own'and b.o.k=='m'and(tonumber(b.o.s)or b.o.s)or b.t
if b.t=='house'then return 3+K((b.c or 5)*0.7)end
if g=='park'or g=='sq'then return 5+(i.class or 1)elseif g=='church'then return 14 elseif g=='homes'or g=='flat'or g=='social'then return 9 end
local n=cV[g]if not n then return b.t=='obj'and N.private(g)and 10 or 0 end
if b.t=='obj'and not b.open then return 1 end
local y,aI,a_,aV=r.loss(d,g)local a1=aV-aI+a_-1
if b.t=='own'and aV==0 then a1=a_-1 end
local l=a1>=F(1,aV)and 1 or a1>=1 and F(2,S(n[1]/(a1+1)))or n[1]
return dS and F(1,S(l*0.6))or l
end
function r.mood(d)local l=0
for g,n in pairs(cV)do local q=r.loss(d,g);if q>0 then l=l-n[2]*q end end
return l
end
function r.social(d,h)local z=C.Cities()[d].d
local dh=F(1,z.pop)return 2+S(z.poor/dh*22),S((z.rich+z.middle*0.25)/dh*(h<=36 and 26 or 12))
end
function r.can(d,h,n)local b=j.plan(d)[h]if not aX(d)then return false end
if b.t=='obj'then
if N.private(b.k)then if a.Power.dirty()and n~='close'and n~='move'then return true end;return false,c(false,'It is a private business. The town cannot pull it down.')end
if b.k>=5 and b.k<=8 or b.k==14 then return false,c(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if n=='raze'and b.t=='house'then
local y,y,cr=a.Politics.ensureCityGov(d)
if(b.c or 5)>2 and cr<50 then return false,c(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if b.t=='own'then return b.o.k=='m'and not b.o.w end
return n=='raze'and(b.t=='park'or b.t=='church'or b.t=='ruin'or b.t=='wood'or b.t=='field')
end
local function bL(b)return b.t=='obj'and b.k..':'..b.u or(b.t=='park'or b.t=='church')and b.t..':1'or nil end
local function bV(d,H,s)r.gone[d]=r.gone[d]or{};r.gone[d][H]=s;if not next(r.gone[d])then r.gone[d]=nil end end
function r.drop(d,b)local g=bL(b);if g then bV(d,g,'x')end end
function r.close(d,h)local ab,M=r.can(d,h,'close');if not ab then return false,M end
local b=j.plan(d)[h]if b.t~='obj'then return false end
local H=bL(b)local aE=(r.gone[d]or{})[H]if not aE and not b.open then return false,c(false,'It is already closed for lack of money.')end
if aE and j.grade(d,b.k,b.u)<=1 then return false,c(false,'The building has fallen apart. It can only be pulled down.')end
local l=r.anger(d,h,true)return G.tx(function()if aE then bV(d,H,nil);a.Politics.changeApproval(d,2)else bV(d,H,ay());a.Politics.changeApproval(d,-l)end
N.refresh();j.touch()a.log(c(false,'Mayor'),N.placeName(b.k)..(aE and c(false,': open again.')or c(false,': closed, approval -')..l..'%.'))return true
end)end
function r.start(t,aa)local d,h=t.cid,t.i
local b=j.plan(d)[h]local v
local p=Q(d)[h]local aA=t.pay=='city'local k=not aA and(t.key=='shop'or t.key=='store')and j.firmNear(d,h)or nil
local bt=0
if t.a=='raze'then
if aA then local ab,M=r.can(d,h,'raze');if not ab then return false,M end;bt=(b.t=='ruin'or b.t=='wood'or b.t=='field')and 0 or r.anger(d,h)end
v={k='raze',to=aA and'clear'or'lot',c=p and p.c or nil,b=p and p.b or nil,bk=p and p.bk or nil}elseif t.a=='build'then
if aA then v={k='m',s=t.key};if b.t=='house'then bt=r.anger(d,h)end else v={k=t.key,f=k and k.id or nil,c=(p and p.c or 0)+r.usual(d,t)}end
elseif t.a=='move'then
local ab,M=r.can(d,h,'move');if not ab then return false,M end
local W=j.site(d)if not W then return false,c(false,'There is no free land left in the town.')end
v={k='m',s=t.key,mv=h,rw=t.rmw}
h=W
else v=p end
if not v then return false end
local bz=aA and'c'or nil
local bF={py=v.py or bz,f=v.f or k and k.id}local bg=aa.crew and t.mat or aa.first
if bQ(bF,d)<bg then return false,(bF.py=='c'and c(false,'The treasury has ')..a.dollars(bQ(bF,d))..c(false,', you need ')or c(false,'You need '))..a.dollars(bg)..'.'end
local cA
if aa.crew then
local aD
cA,aD=r.hands(d)if aA or not cA or aa.crew>aD then return false,c(false,'There are no free workers.')end
end
return G.tx(function()bm(bF,d,bg)v.py=bF.py
v.mw=t.mw;v.st=nil
if aa.crew then v.cw={f=cA.id,n=aa.crew};v.ct=nil;v.w=r.crewWeeks(t.mw,aa.crew)
else
local ba=aa.price-aa.first
v.cw=nil;v.w=aa.weeks
v.ct={n=X(aa.name),p=aa.n,r=ba,q=aL(ba/aa.weeks),d=aa.late,s=aa.scam,e=aa.early,t=aa.weeks}end
if t.a=='raze'then
local H=bL(b)if H then bV(d,H,'x')end
if not aA and b.t=='own'then
local m=b.o
if m.k=='home'then local o=r.homeAt(d,h);if o then Y.removeProp(d,o)end
elseif m.k=='shop'then local T=r.firm(m.f);if T then a.Plant.rooms(T);T.ext=F(0,(T.ext or 1)-1);a.Plant.shrink(T);v.b=nil end end
end
end
Q(d)[h]=v
if bt>0 then a.Politics.changeApproval(d,-bt)end
if aA and b.t=='obj'and N.private(b.k)then a.Mayor.susp=ac(100,a.Mayor.susp+14)end
j.touch();N.refresh()local an=v.k=='raze'and c(false,'demolition')or v.mv and c(false,'moving: ')..a.lower(j.ownName(v))or j.ownName(v)a.log(aA and c(false,'Mayor')or c(false,'Building'),c(false,'Started: ')..an..', '..(v.ct and v.ct.n or c(false,'own workers'))..c(false,', weeks: ')..v.w..(bt>0 and c(false,'. Approval -')..bt..'%'or'')..'.')
j.sel=h;j.d=K((h-1)/36)+1
return true
end)end
function r.homeAt(d,h)local aD,l={},0
for y,o in ipairs(Y.props(d))do if o.at==h then return o elseif not(o.at and Q(d)[o.at]and Q(d)[o.at].k=='home')then aD[#aD+1]=o end end
for W=1,h do local f=Q(d)[W];if f and f.k=='home'and not f.w then local bk;for y,o in ipairs(Y.props(d))do if o.at==W then bk=true end end;if not bk then l=l+1 end end end
return aD[l]end
function r.tick(d,b,aP)if not b.mw then b.w=b.w-1;return b.w<=0 end
local dA=b.k=='raze'and c(false,'Demolition')or j.ownName(b)local function cf(q,eu)a.log(c(false,'Building'),dA..': '..q);if eu and aP and not aP.stopReason then aP.stopReason=dA..': '..q end end
if b.cw then
local k=r.firm(b.cw.f)local l=k and ac(b.cw.n,k.workers or 0)or 0
b.cw.n=l
if l<=0 then return false end
b.mw=F(0,b.mw-l*cW)if b.mw<=0 then return true end
b.w=r.crewWeeks(b.mw,l)return false
end
local p=b.ct
if not p then return false end
if not p.g then
p.g=1
if b7(1000)<=p.s*10 then
cf(p.n..c(false,' vanished with the advance. Find somebody else.'),true)b.ct,b.st=nil,1
return false
end
end
local b8=ac(p.q,p.r)if b8>0 then
if bQ(b,d)<b8 then
if not p.w then p.w=1;cf(c(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
p.w=nil;bm(b,d,b8);p.r=p.r-b8
end
b.mw=F(0,b.mw-p.p)if b.mw>0 then
if not p.l and b.mw<=p.p and b7(100)<=p.e then
if p.r>0 then bm(b,d,ac(p.r,F(0,bQ(b,d))))end
cf(p.n..c(false,': finished a week early.'))
return true
end
b.w=F(1,aL(b.mw/p.p))return false
end
if not p.l and b7(100)<=p.d then
p.l=1
local l=b7(F(1,aL(p.t/2)))b.mw=l*p.p;b.w=l
cf(p.n..c(false,' are late. More weeks: ')..l..'.',true)return false
end
return true
end
function r.cleared(d,h,b)
if b.b=='wood'and b.to=='lot'then a.person.cash=a.person.cash+6 end
Q(d)[h]=b.to=='clear'and{k='clear'}or{k='lot',c=b.c}end
function r.moved(d,b)local h=b.mv
local a8=j.plan(d)[h]local H=a8 and bL(a8)if H then bV(d,H,'x')end
local l=F(4,ac(8,b.rw or 8))
Q(d)[h]={k='raze',to='clear',py='c',mw=b.rw or 8,w=aL((b.rw or 8)/l),ct={n=c(false,'The same builders'),p=l,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}b.mv,b.rw=nil,nil
end
local function dR(i,z)local d=i.id
if i.ghost or not d then return end
local aK,bn,aN=0,0,0
local cb={}for H,s in pairs(r.gone[d]or{})do local g=tonumber(H:match('^(%d+):'));if g then if not N.private(g)then cb[g]=true end elseif H=='park:1'and s then aN=aN-1 end end
for y,b in pairs(j.own[d]or{})do
if b.k=='m'and not b.w then
local g=tonumber(b.s)
if g and not N.private(g)then cb[g]=true elseif b.s=='park'then aN=aN+1 end
end
end
for g in pairs(cb)do
local bb,aI,a_,aV,cI=r.loss(d,g)if a_>0 and not i.services[g]then N.newService(i,g)end
local A=i.services[g]if A then
if A.built then N.setOpen(i,g,a_)else N.setOpen(i,g,(aI>=aV and 0 or aL(A.open*(1-aI/aV)))+cI)end
end
local bP=F(0,a_-aI)if g==3 then aK=aK+bP*(aV==0 and 3 or 1)-bb*4 elseif g==22 then aK=aK+bP-bb
elseif g==4 or g==11 then bn=bn+bP-bb*(g==4 and 3 or 2)elseif g==15 then aK=aK-bb;bn=bn-bb*2
elseif g==16 then aN=aN+bP-bb*3;aK=aK-bb
elseif g==17 or g==18 then aN=aN+bP-bb*(g==17 and 4 or 3)end
end
for H,bu in pairs(j.fix[d]or{})do
if ay()-bu<360 then
local g=tonumber(H:match('^%d+'))if g==3 or g==22 then aK=aK+0.5 elseif g==4 or g==11 then bn=bn+0.5 elseif g>=15 and g<=18 then aN=aN+0.5 end
end
end
if next(cb)then j.touch()end
local function J(k,l)if l~=0 then z[k]=aM((z[k]or 5)+K(ac(3,l)+0.5),0,10)end end
J('care',aK);J('safe',bn);J('clean',aN)end
function r.tender(t)r.job=t;a.err=nil;a.screen='tender'end
local function dt(t)
if t.a=='sec'then return c(false,'Extension')end
local b=j.plan(t.cid)[t.i]if t.a=='build'then return c(false,'Build: ')..(t.pay=='city'and X(j.MKEY[t.key][2])or({shop=c(false,'workshop'),store=c(false,'warehouse'),home=c(false,'house'),rent=c(false,'tenement')})[t.key]or a.Block.label(t.key))end
if t.a=='move'then return c(false,'Move: ')..j.nameOf(t.cid,t.i)end
if t.a=='go'then return c(false,'Finish what was begun')end
if b.t=='own'and b.o.k=='lot'and b.o.b and b.o.b~='wood'then return(b.o.b=='house'and c(false,'Pull down: ')or c(false,'Clear: '))..a.lower(X(j.LAND[b.o.b]))end
return(b.t=='own'and b.o.b=='wood'or b.t=='wood')and c(false,'Fell the grove')or c(false,'Pull down: ')..j.nameOf(t.cid,t.i)end
local function d1()local t=r.job
if not t then a.screen='town';return end
local d=t.cid
local aA=t.pay=='city'
local dk=Q(d)[t.i]local ef=bQ({py=aA and'c'or nil,f=t.fid or dk and dk.f or(t.key=='shop'or t.key=='store')and(j.firmNear(d,t.i)or{}).id or nil},d)a.header(dt(t),(aA and c(false,'treasury ')or c(false,'you have '))..a.dollars(ef)..c(false,' · a worker gets ')..a.dollars(r.wage(d))..c(false,'/wk'))
local function a6(aa)if t.a=='sec'then
local ab,M=a.Plant.begin(t,aa)if ab then r.job=nil;a.screen='plant'else a.err=M or c(false,'Not now.')end
return
end
local ab,M=r.start(t,aa)if ab then r.job=nil;a.screen='town';j.cid=d;j.mode=nil else a.err=M or c(false,'Not now.')end
end
local e=74
local bS=(t.a=='raze'or t.a=='build'and j.plan(d)[t.i].t=='house')and aA and r.anger(d,t.i)or 0
local bj=(j.plan(d)[t.i]or{}).t
if bj=='ruin'or bj=='wood'or bj=='field'then bS=0 end
for y,k in ipairs(r.offers(t))do
a.card(8,e,464,130)a.bold(18,e+7,X(k.name),440,20)a.text(18,e+35,c(false,'people ')..k.n..c(false,' · weeks ')..k.weeks..c(false,' · total ')..a.dollars(k.price),440,19)a.text(18,e+61,c(false,'may be late: ')..k.late..'%'..(k.early>0 and k.weeks>1 and c(false,' · early: ')..k.early..'%'or''),440,17)
a.text(18,e+85,k.scam>0 and c(false,'may vanish')or c(false,'never let down'),270,17)a.text(18,e+106,k.scam>0 and c(false,'with the advance: ')..k.scam..'%'or c(false,'anybody'),270,17)a.btn(266,e+82,198,42,c(false,'Advance ')..a.dollars(k.first),function()
a.confirm(dt(t)..'?',X(k.name)..c(false,': advance ')..a.dollars(k.first)..c(false,' now, the rest ')..a.dollars(k.price-k.first)..c(false,' in weekly parts.')..(bS>0 and c(false,' Approval -')..bS..'%.'or''),function()a6(k)end,c(false,'Hire'))
end)e=e+136
end
if not aA then
local k,aD=r.hands(d)a.bold(16,e+4,c(false,'With your own workers'),448,19)if k then
a.text(16,e+30,k.name..c(false,': free ')..aD..c(false,' · materials ')..a.dollars(t.mat),448,17)
local f=8
for y,l in ipairs({1,3,6})do
if l==1 or l<=aD then
a.btn(f,e+54,150,50,l..c(false,' ppl · ')..r.crewWeeks(t.mw,l)..c(false,' wk'),function()a6({crew=l})end)f=f+157
end
end
a.wrap(c(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),e+112,444,20,3)
else a.wrap(c(false,'You need a business in this town with workers to spare.'),e+30,444,21,2)end
else
a.wrap((bS>0 and c(false,'People will be angry: approval -')..bS..'%. 'or'')
..(t.a=='move'and c(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or t.key=='social'and(function()local n,u=r.social(d,t.i);return c(false,'When it is finished, the poor add +')..n..c(false,'%, the well-off neighbours take -')..u..'%.'end)()
or c(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),e+6,444,22,5)end
a.bottom(a.go(t.a=='sec'and'plant'or'town'))
end
local function dZ()local d,h=j.cid or C.S(a.hero),j.sel
if not d or not h or not aX(d)then a.screen='town';return end
local b=j.plan(d)[h]local ad=j.nameOf(d,h)local y,a2,cr=a.Politics.ensureCityGov(d)a.header(ad,c(false,'treasury ')..a.dollars(a2)..c(false,' · approval ')..cr..'%')
local e=76
local function bO(a0,cM,aO)a.card(8,e,464,92,aO)a.bold(18,e+8,a0,436,21)a.wrap(cM,e+37,436,22,2)e=e+100
end
local function aR(aO)return function()local ab,M=aO();if not ab then a.err=M or c(false,'Not now.')end end end
local ab,aS=r.can(d,h,'raze')
if not ab then a.wrap(aS or c(false,'The town can do nothing with this plot.'),84,444,25);a.bottom(a.go('town'));return end
local n=r.anger(d,h)local em=b.t=='ruin'or b.t=='wood'or b.t=='field'local dj=r.plan(d,h,'raze',nil,'city')
local H=b.t=='obj'and tostring(b.k)or b.t=='own'and b.o.s or b.t
local aE=b.t=='obj'and r.gone[d]and r.gone[d][bL(b)]local cL=b.t=='obj'and N.private(b.k)if j.MKEY[H]and not cL then
local df=r.plan(d,h,'move',H,'city')bO(c(false,'Move · about ')..a.dollars(r.usual(d,df)),c(false,'build a new one on free land, then pull this down; nobody is hurt'),function()r.tender(df)end)
end
if b.t=='obj'and not cL then
local A=j.grade(d,b.k,b.u)if b.open and A<9 then bO(c(false,'Repair · ')..a.dollars(j.fixCost(d,b.k,A)),c(false,'condition ')..A..c(false,'/10, will rise by 4; approval +2%'),aR(function()return j.repair(d,b.k,b.u)end))end
if aE then bO(c(false,'Open again'),c(false,'condition ')..A..c(false,'/10, approval +2%; the service will cost money again'),aR(function()return r.close(d,h)end))elseif b.open then bO(c(false,'Close · approval -')..r.anger(d,h,true)..'%',c(false,'free and saves the budget, but the building decays and falls apart in about two years'),aR(function()return r.close(d,h)end))end
end
local ev=em and c(false,'nobody minds')or c(false,'approval -')..n..'%'local dN=cL and c(false,'; the owner will complain, auditors may notice')or b.t=='obj'and n>=5 and c(false,'; the town has no other')or b.t=='house'and c(false,'; the price includes paying off the tenants')or''
bO(c(false,'Pull down · about ')..a.dollars(r.usual(d,dj)),ev..dN,function()r.tender(dj)end)a.wrap(c(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),e+6,444,23,3)
a.bottom(a.go('town'))end
G.reg('works',{reset=function()r.gone,r.job={},nil end,city_mod=dR,extra=function()return{g=r.gone}end,setExtra=function(f)r.gone,r.job=f.g or{},nil;if next(r.gone)and#C.Cities()>0 then N.refresh();j.touch()end end,
screens={tender=d1,orders=dZ},})
end
do
local a=G.V
local K,ac,F,S,aM=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local c,ae=a.L,a.roll
local C,N,b0,Y,ai=a.World,a.Civic,a.Hero,a.Items,a.Transit
local function X(s)return c(s[1],s[2])end
local function dJ(A)return a.Town and a.Town.word(A)or''end
local V={sold={},seen={}}a.Market=V
local function ay()return a.elapsed or 0 end
local b_={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}V.CARS=b_
local dI={cart=2,car=6,boat=15}function ai.spec(s)return b_[s.m or dI[s.kind]or 2]end
function ai.name(s)local q=b_[s.m or 0]return q and X(q[3])or s.kind=='car'and c(false,'Automobile')or s.kind=='cart'and c(false,'Cart')or c(false,'Boat')
end
function ai.hexHours(s,d8)local q=ai.spec(s);return q[d8 and 8 or 7]end
function ai.tank(s)return F(1,ai.spec(s)[10])end
function ai.fixCost(s)local d7=Y.ownedHome[C.S(a.hero)or 0]return F(4,S(ai.spec(s)[6]*0.045*(a.Home.has(d7,'garage')and 0.5 or 1)))
end
function ai.value(s)return F(3,S(ai.spec(s)[6]*(0.1+0.055*s.cond)))end
local function c2(z)return K(ay()/z)+(a.year or 0)*3 end
local cY={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function V.vehicles(d)local i=C.Cities()[d]if not i or i.ghost then return{}end
local u,O=c2(14),{}local b5={}local dq=false
for y,p in ipairs(i.cells)do for z=1,6 do local l=C.near(p,z);if l and C.W(l)~=nil then dq=true end end end
for y,q in ipairs(b_)do
if a.year>=q[4]and a.year<=q[5]+22 and(q[2]~='boat'or dq)then b5[#b5+1]=q end
end
local l=3+ac(3,i.class)local bY={}for g=1,l do
local q=b5[ae(d*71+g,u+91,#b5)]if q and not bY[q[1]]then
bY[q[1]]=true
local aY=a.year<=q[5]and ae(d*73+g,u+92,3)==1 and(q[2]~='car'or i.class>=2)
local bI=aY and 10 or 1+ae(d*79+g,u+93,8)local dm=aY and 10 or ac(9,bI+ae(d*83+g,u+94,3)-1)local a8=a.year>q[5]and 0.8 or 1
local av=F(4,S(q[6]*(aY and 1 or(0.16+0.065*dm))*a8*(88+ae(d*89+g,u+95,27))/100))local H=d..':'..u..':'..q[1]
if not V.sold[H]then O[#O+1]={s=q,new=aY,cond=bI,said=dm,price=av,key=H,who=cY[ae(d+g*7,u+96,#cY)]}end
end
end
return O
end
function V.sharp(w)return b0.craftLevel(w,6)>=20 or b0.craftLevel(w,19)>=20 end
function V.buyVehicle(b)
local w=a.person
if w.cash<b.price then return false,c(false,'You are short of ')..a.dollars(b.price-w.cash)..'.'end
return G.tx(function()w.cash=w.cash-b.price
V.sold[b.key]=ay()local ci=1
for y,s in ipairs(ai.vehicles)do ci=F(ci,s.id+1)end
ai.vehicles[#ai.vehicles+1]={id=ci,kind=b.s[2],hex=a.hero,cond=b.cond,fuel=b.s[2]=='car'and K(b.s[10]/(b.new and 1 or 3))or 0,m=b.s[1]}ai.activeVid=ci;ai.syncHere()a.log(c(false,'Purchase'),X(b.s[3])..', '..a.dollars(b.price)..'.')
if b.said>b.cond then a.err=c(false,'It turned out the condition is not ')..b.said..c(false,' but ')..b.cond..'/10.'end
return true
end)end
function V.sellVehicle(s)local bK=ai.value(s)return G.tx(function()a.person.cash=a.person.cash+bK
for g,T in ipairs(ai.vehicles)do if T==s then table.remove(ai.vehicles,g);break end end
ai.activeVid=0;ai.syncHere();C.updateRoutes()a.err=c(false,'Sold for ')..a.dollars(bK)..'.'return true
end)end
local function dQ(f,e,q)
local ap,ce=C.Art,a.oy
e=e+ce;a.oy=0
local aB,g=q[1],q[2]local function bd(aH,v)ap.stroke({aH-v,e,aH-K(v*0.7),e-K(v*0.7),aH,e-v,aH+K(v*0.7),e-K(v*0.7),aH+v,e,aH+K(v*0.7),e+K(v*0.7),aH,e+v,aH-K(v*0.7),e+K(v*0.7),aH-v,e});ap.ink(aH-1,e-1,3,3)end
if aB==1 or aB==9 then
bd(f+12,10);bd(f+46,10)ap.stroke({f+12,e,f+22,e-16,f+40,e-16,f+28,e,f+12,e,f+22,e-16,f+20,e-20,f+26,e-20,f+22,e-16,f+28,e,f+40,e-16,f+46,e,f+39,e-22,f+45,e-24})if aB==9 then ap.ink(f+24,e-12,14,9);ap.ink(f+18,e-22,18,4)end
elseif g=='cart'then
bd(f+14,9);bd(f+46,9)ap.stroke({f+4,e-10,f+58,e-10,f+62,e-22,f+2,e-22,f+4,e-10,f+4,e-16,f+60,e-16})if aB==4 then ap.stroke({f+4,e-22,f+6,e-38,f+20,e-43,f+44,e-43,f+58,e-38,f+60,e-22,f+44,e-22,f+44,e-43,f+20,e-43,f+20,e-22})elseif aB==3 then ap.stroke({f+4,e-22,f+8,e-36,f+30,e-38,f+34,e-30,f+14,e-22})end
ap.stroke({f+60,e-14,f+74,e-12})elseif g=='boat'then
ap.stroke({f+2,e-8,f+70,e-8,f+60,e+4,f+12,e+4,f+2,e-8,f+12,e-4,f+66,e-4})if aB==16 then ap.stroke({f+34,e-8,f+34,e-44,f+60,e-12,f+34,e-12,f+34,e-40,f+14,e-12,f+34,e-12})elseif aB==17 then ap.stroke({f+24,e-8,f+28,e-20,f+46,e-20,f+50,e-8,f+37,e-8,f+37,e-20})end
ap.stroke({f-2,e+8,f+8,e+6,f+18,e+8,f+28,e+6,f+38,e+8,f+48,e+6,f+58,e+8,f+70,e+6})elseif aB==8 or aB==14 then
bd(f+14,8);bd(f+58,8)ap.stroke({f+2,e-5,f+2,e-30,f+42,e-30,f+42,e-5,f+2,e-5,f+2,e-22,f+42,e-22,f+42,e-14,f+2,e-14})ap.stroke({f+44,e-5,f+44,e-28,f+58,e-28,f+63,e-16,f+72,e-14,f+72,e-5,f+44,e-5});ap.stroke({f+48,e-17,f+48,e-24,f+56,e-24,f+59,e-17,f+48,e-17})
else
local a7=aB==13 or aB==10 or aB==12
bd(f+15,8);bd(f+56,8)ap.stroke({f+2,e-4,f+2,e-15,f+14,e-18,f+20,e-(a7 and 29 or 33),f+(a7 and 42 or 46),e-(a7 and 29 or 33),f+(a7 and 52 or 48),e-18,f+70,e-14,f+72,e-4,f+2,e-4,f+2,e-10,f+72,e-10})ap.stroke({f+19,e-18,f+23,e-27,f+32,e-27,f+32,e-18,f+19,e-18});ap.stroke({f+35,e-18,f+35,e-27,f+42,e-27,f+46,e-18,f+35,e-18})
end
a.oy=ce
end
local function dV()local d,w=C.S(a.hero),a.person
local i=d and C.Cities()[d]if not i or i.ghost then a.screen='map';return end
a.header(c(false,'Vehicle market'),c(false,'Wallet ')..a.dollars(w.cash)..c(false,' · offers change every two weeks'))
local R=V.vehicles(d)if#R==0 then a.wrap(c(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local n,u=a.pager(632,#R,4)for g=n,u do
local b=R[g]
local q,e=b.s,70+(g-n)*138
local bk=b.new or V.sharp(w)or V.seen[b.key]a.card(8,e,464,132)dQ(20,e+56,q)a.bold(108,e+8,X(q[3]),240,20)a.bold(352,e+8,a.dollars(b.price),112,20,true)a.text(108,e+34,b.new and c(false,'new, 10/10')or bk and(c(false,'checked: ')..b.cond..'/10')or(c(false,'the owner says ')..b.said..'/10'),250,17)
a.text(108,e+56,X(q[13])..(b.new and''or' · '..X(b.who)),356,16)a.text(18,e+80,c(false,'cargo +')..q[11]..c(false,' kg')..(q[10]>0 and c(false,' · tank ')..q[10]or''),216,16)a.text(18,e+102,c(false,'an hour: ')..K(5/q[8]+0.5)..c(false,' km on a road'),216,16)
if not bk then
a.btn(236,e+80,112,46,c(false,'Check $3'),function()if w.cash<3 then a.err=c(false,'You need $3.');return end
G.tx(function()w.cash=w.cash-3;V.seen[b.key]=ay()end)a.err=b.cond<b.said and c(false,'The mechanic shook his head: really ')..b.cond..'/10.'or c(false,'The mechanic nodded: the owner is honest.')
end)end
a.btn(352,e+80,112,46,c(false,'Buy'),function()a.confirm(c(false,'Buy: ')..X(q[3])..'?',c(false,'Price ')..a.dollars(b.price)..c(false,', condition ')..(bk and b.cond or b.said)..'/10'..(bk and''or c(false,' by the owner\'s word'))..c(false,'. You have ')..a.dollars(w.cash)..'.',function()
local ab,M=V.buyVehicle(b);if ab then a.open('transit',2)else a.err=M end
end,c(false,'Buy'))end)end
a.bottom(a.go('transit'))end
local a3={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}V.HOMES=a3
function V.homeName(o)return o and o.tp and a3[o.tp]and X(a3[o.tp][1])or c(false,'Own house')end
function V.hasYard(o)return not o.tp or a3[o.tp]==nil or a3[o.tp][4]end
function V.homes(d)local i=C.Cities()[d]local b4=i and not i.ghost and Y.homePrice(i)if not b4 then return{}end
local u,O,bY=c2(28),{},{}for g=1,3+ac(3,i.class)do
local bA=ae(d*61+g,u+71,#a3)local dv=ae(d*71+g,u+74,#a3[bA][8])local o=a3[bA]if i.class>=o[6]and not bY[bA]then
bY[bA]=true
local bI=1+ae(d*67+g,u+72,9)local H='h'..d..':'..u..':'..bA
if not V.sold[H]then
local cJ=0
for y,m in ipairs(o[8][dv])do cJ=cJ+m end
O[#O+1]={tp=bA,h=o,shape=o[8][dv],rooms=cJ,cond=bI,key=H,price=F(20,S(b4*o[2]*(0.34+0.07*bI)*(90+ae(d+g,u+73,21))/100))}end
end
end
table.sort(O,function(f,e)return f.price<e.price end)
return O
end
function V.buyHome(d,b)local w,i=a.person,C.Cities()[d]if w.cash<b.price then return false,c(false,'You are short of ')..a.dollars(b.price-w.cash)..'.'end
return G.tx(function()w.cash=w.cash-b.price
local bR=S((N.monthlyRoomRent(i)or 40)*b.h[2])
local ch={}for g in pairs(b.h[5])do ch[g]=1 end
local aY={cond=b.cond,upkeep=F(4,S(bR*0.18)),tenant=false,rentRate=bR,tp=b.tp,f=b.h[2],up=ch}a.Home.rooms(aY,b.shape)for h,o in pairs(a.Owner.notice(d))do if o~=true and o.key==b.key then aY.at=h end end
a.estate=Y.addProp(d,aY)if aY.at then a.Town.own[d]=a.Town.own[d]or{};a.Town.own[d][aY.at]={k='home'};a.Town.touch()end
V.sold[b.key]=ay()a.log(c(false,'Home'),X(b.h[1])..', '..C.title(i)..c(false,': bought for ')..a.dollars(b.price)..'.')
return true
end)end
local function da(f,e,er,eD)a.House.facade(f,e,er,eD)end
local function dX()local d,w=C.S(a.hero),a.person
local i=d and C.Cities()[d]if not i or i.ghost then a.screen='map';return end
a.header(c(false,'Homes for sale'),C.title(i)..c(false,' · wallet ')..a.dollars(w.cash)..c(false,' · new every month'))
local R=V.homes(d)if#R==0 then a.wrap(c(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local n,u=a.pager(632,#R,4)for g=n,u do
local b=R[g]local e=70+(g-n)*138
a.card(8,e,464,132)
da(14,e+84,b.shape,b.h[4])a.bold(104,e+8,X(b.h[1]),250,20)a.bold(356,e+8,a.dollars(b.price),108,20,true)a.text(104,e+34,c(false,'rooms ')..b.rooms..(#b.shape>1 and c(false,', floors ')..#b.shape or'')..c(false,' · cond. ')..b.cond..'/10'..(b.h[4]and c(false,' · yard')or''),356,17)
a.text(104,e+56,X(b.h[7]),356,16)local f={}for y,B in ipairs(a.Home and a.Home.UP or{})do if b.h[5][B[1]]then f[#f+1]=a.lower(a.Home.upName(B,d))end end
for y,B in ipairs(a.Home and a.Home.ROOMS or{})do if b.h[5][B[1]]then f[#f+1]=a.lower(X(B[2]))end end
a.text(18,e+94,#f>0 and c(false,'included: ')..table.concat(f,', ')or b.cond<4 and c(false,'needs a lot of repair')or'',326,16)
a.btn(352,e+80,112,46,c(false,'Buy'),function()a.confirm(c(false,'Buy: ')..X(b.h[1])..'?',c(false,'Price ')..a.dollars(b.price)..c(false,', condition ')..b.cond..c(false,'/10. You have ')..a.dollars(w.cash)..'.',function()
local ab,M=V.buyHome(d,b);if ab then a.screen='estate'else a.err=M end
end,c(false,'Buy'))end)end
a.bottom(a.go('housing'))end
local function dW()local o,d=a.Home.target()if not o then a.screen=C.S(a.hero)and'housing'or'map';return end
local w,i=a.person,C.Cities()[d]
local ch=o.up or{}local dc=o==Y.ownedHome[d]and w.housing=='own'a.header(V.homeName(o),C.title(i)..c(false,' · condition ')..o.cond..'/10 · '..dJ(o.cond))a.card(8,72,464,96)da(14,160,a.Home.shape(o),V.hasYard(o))
a.text(116,82,c(false,'Upkeep $')..F(1,S(o.upkeep/4))..c(false,' a week'),348,18)a.text(116,108,c(false,'Would sell for ')..a.dollars(Y.homeValue(d,o)),348,18)a.bold(116,134,o.tenant and(o.cond>=3 and c(false,'Income $')..Y.rentIncome(o,i)..c(false,' a week')or c(false,'No tenants: needs repair'))or dc and c(false,'You live here')or c(false,'Empty'),348,19)
a.bold(16,182,c(false,'How it is used'),448,19)local function cD(e,bN,a0,cM,aO)a.card(8,e,464,58,aO)if bN then a.box(11,e+3,458,52);a.box(12,e+4,456,50)end
a.bold(20,e+6,(bN and'● 'or'')..a0,440,19)a.text(20,e+32,cM,440,16)end
cD(210,dc,c(false,'I live here'),c(false,'your own home: +75 energy, stress -8 a night'),function()if a.Home.ownRooms(o)==0 then a.err=c(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
G.tx(function()Y.moveInto(d,o)end)end)cD(274,o.tenant and o.mode==nil,c(false,'Let to a family'),'$'..Y.rentIncome(o,i,'family')..c(false,' a week, calm wear'),function()if o.cond<3 then a.err=c(false,'Repair first: at least 3/10.');return end
G.tx(function()o.tenant,o.mode=true,nil;Y.syncHousing()end)if w.housing=='none'then a.err=c(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local ct=a.Home.roomIncome(o,i)cD(338,o.tenant and o.mode~=nil,c(false,'Let room by room'),ct>0 and('$'..ct..c(false,' a week, rooms let: ')..a.Home.count(o,'rent')+a.Home.count(o,'dorm')+a.Home.count(o,'shop')+a.Home.count(o,'plant'))or c(false,'first set rooms aside for it'),function()
if o.cond<3 then a.err=c(false,'Repair first: at least 3/10.');return end
local function bN()G.tx(function()o.tenant,o.mode=true,'rooms';Y.syncHousing()end)end
if ct>0 then bN()else
local l,av,a6=a.Home.allLet(o,'rent')
a.confirm(c(false,'Turn every room into one to let?'),c(false,'Rooms: ')..l..c(false,', price ')..a.dollars(av)..c(false,'. One by one they can be changed in Rooms.'),function()if a6()then bN()end end,c(false,'Do it'))
end
end)a.btn(8,408,228,56,c(false,'Repair $')..Y.repairCost(d,o)..' (+1)',function()local p=Y.repairCost(d,o)if o.cond>=10 then a.err=c(false,'It is in top condition.');return end
if w.cash<p then a.err=c(false,'Not enough money.');return end
G.tx(function()w.cash=w.cash-p;o.cond=o.cond+1;o.wear=0 end)end)a.btn(244,408,228,56,c(false,'Rooms')..': '..a.Home.total(o),a.go('home_up'))if not ch.furn then a.btn(8,470,464,52,c(false,'Furniture for tenants · $22 (+20% rent)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,c(false,'Furnished for tenants: +20% rent.'),448,18)end
a.btn(8,530,464,52,c(false,'Sell for ')..a.dollars(Y.homeValue(d,o)),function()local s=Y.homeValue(d,o)a.confirm(c(false,'Sell it?'),V.homeName(o)..c(false,'. You will get ')..a.dollars(s)..c(false,'. The deal cannot be undone.'),function()
G.tx(function()w.cash=w.cash+s;Y.removeProp(d,o);a.estate=nil;a.log(c(false,'Home'),V.homeName(o)..', '..C.title(i)..c(false,': sold for ')..a.dollars(s)..'.')end)a.open('housing',2)end,c(false,'Sell'))end)a.wrap(c(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
G.reg('market',{reset=function()V.sold,V.seen={},{}end,week_end=function()for y,i in ipairs({V.sold,V.seen})do for g,z in pairs(i)do if ay()-z>60 then i[g]=nil end end end
for y,s in ipairs(ai.vehicles)do
local o=Y.ownedHome[C.S(s.hex)or 0]if not a.Home.has(o,'garage')then
s.wear=(s.wear or 0)+1
if s.wear>=20 then s.wear=0;s.cond=F(1,s.cond-1)end
end
end
end,extra=function()local dx,db={},{}for y,s in ipairs(ai.vehicles)do dx[s.id]={m=s.m,w=s.wear}end
for d,o in pairs(Y.ownedHome)do db[d]={t=o.tp,f=o.f,m=o.mode,r=o.r,a=o.at}end
return{v=dx,h=db,s=V.sold,e=V.seen}end,setExtra=function(f)V.sold,V.seen=f.s or{},f.e or{}for y,s in ipairs(ai.vehicles)do local n=f.v and f.v[s.id];if n then s.m,s.wear=n.m,n.w end end
for d,n in pairs(f.h or{})do local o=Y.ownedHome[d];if o then o.tp,o.f,o.mode,o.r,o.at=n.t,n.f,n.m,n.r,n.a end end
end,screens={cars=dV,homes=dX,estate=dW},})
end
