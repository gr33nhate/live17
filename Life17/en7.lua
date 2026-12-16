local E=L17
do
local a=E.V
local I,_,F,T,aH=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local b=a.L
local C,aN,Q,dZ,bb=a.World,a.Hero,a.Items,a.Store,a.Scene
if not bb then return end
local aR=bb.dice
local function W(r)return b(r[1],r[2])end
local B={gap=30,mon=nil,workDay=-1,free=300}a.Home=B
local cB={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}B.UP=cB
local cy,c8,dX=12,6,4
B.MAX_ROOMS=cy
local da={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}B.ROOMS=da
local bP={}for x,s in ipairs(da)do bP[s[1]]=s end
function B.roomName(f)return f=='empty'and b(false,'Empty room')or W(bP[f][2])end
function B.total(h)local l=0;for x,j in ipairs(B.rooms(h))do l=l+#j end;return l end
function B.count(h,aD)local l=0;for x,j in ipairs(B.rooms(h))do for x,f in ipairs(j)do if f==aD then l=l+1 end end end;return l end
function B.shape(h)local k={};for f,j in ipairs(B.rooms(h))do k[f]=#j end;return k end
local function dD(h)local s,ah=h.r,h.up
for x,f in ipairs({'bath','garage'})do
if ah[f]then
ah[f]=nil
local l,ab=0,nil
for x,j in ipairs(s)do l=l+#j end
for p,r in ipairs(s[1])do if r=='empty'then ab=p end end
if not ab and l<cy and#s[1]<c8 then ab=#s[1]+1 end
if not ab then for x,cU in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for p,r in ipairs(s[1])do if r==cU then ab=ab or p end end end end
if ab then s[1][ab]=f end
end
end
end
function B.rooms(h,b8)if h.r then if h.up and(h.up.bath or h.up.garage)then dD(h)end;return h.r end
local cw=a.Market
b8=b8 or h.tp and cw and cw.HOMES[h.tp]and cw.HOMES[h.tp][8][1]or{2,1}local aU,s={},{}for j,l in ipairs(b8)do s[j]={};for p=1,l do s[j][p]='empty';aU[#aU+1]={j,p}end end
local ah=h.up or{}local function br(aD)for x,dH in ipairs({'empty','living','kitchen','bed'})do
if dH=='bed'and aD=='rent'then return end
for x,q in ipairs(aU)do if s[q[1]][q[2]]==dH then s[q[1]][q[2]]=aD;return end end
end
end
if#aU>1 then s[#s][#s[#s]]='bed';br('kitchen');if#aU>2 then br('living')end else s[1][1]='bed'end
for x,f in ipairs({'work','books','nursery','lodger'})do if ah[f]then br(f=='lodger'and'rent'or f);ah[f]=nil end end
if ah.beds then for x,q in ipairs(aU)do s[q[1]][q[2]]='dorm'end;ah.beds=nil end
if h.mode=='beds'then h.mode='rooms'end
h.r=s
if h.up and(h.up.bath or h.up.garage)then dD(h)end
return s
end
local bo={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function B.ownRooms(h)local l=0;for x,j in ipairs(B.rooms(h))do for x,f in ipairs(j)do if not bo[f]then l=l+1 end end end;return l end
function B.roomIncome(h,k)if not k or k.ghost then return 0 end
local ah,N=h.up or{},{}
for x,j in ipairs(B.rooms(h))do for x,f in ipairs(j)do
if bo[f]then
local r=bo[f]if f=='shop'then r=r*(0.6+0.2*(k.class or 1))elseif f=='plant'then r=r*(ah.power and 1.2 or 0.8)else r=r*(ah.furn and 1.2 or 1)end
N[#N+1]=r
end
end end
table.sort(N,function(o,v)return o>v end)
local aF=0
for f,r in ipairs(N)do aF=aF+r*(f>6 and 0.7 or 1)end
if aF==0 then return 0 end
return F(1,T((Q.weeklyRoomRent(k)or 6)*aF*(0.5+0.06*h.cond)*(1+(ah.pipes and 0.12 or 0)+(ah.power and 0.08 or 0)+(ah.stove and 0.05 or 0))))end
local function cV(h,ag)
local q=a.person
if h.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if q.cash<ag then a.err=b(false,'You are short of ')..a.dollars(ag-q.cash)..'.';return false end
return true
end
function B.setRoom(h,j,p,aD)local ad,y=B.rooms(h)[j],bP[aD]if not ad or not ad[p]or not y or ad[p]==aD then return false end
if y[7]and not a.Market.hasYard(h)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if y[6]and a.year<y[6]then a.err=b(false,'Not invented yet. Wait until ')..y[6]..b(false,'.');return false end
if y[5]and j>1 then a.err=b(false,'Only on the ground floor.');return false end
if bo[aD]and not bo[ad[p]]and not h.tenant and h==B.here()and B.ownRooms(h)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not cV(h,y[3])then return false end
return E.tx(function()
local q=a.person
q.cash=q.cash-y[3];ad[p]=aD
q.mood=aH((q.mood or 60)+3,0,100)return true
end)end
function B.allLet(h,aD)local l=0
for x,j in ipairs(B.rooms(h))do for x,f in ipairs(j)do if not bo[f]then l=l+1 end end end
local ag=l*bP[aD][3]return l,ag,function()
if not cV(h,ag)then return false end
return E.tx(function()a.person.cash=a.person.cash-ag
for x,j in ipairs(h.r)do for p,f in ipairs(j)do if not bo[f]then j[p]=aD end end end
return true
end)end
end
function B.canAdd(h,j)local s=B.rooms(h)if not a.Market.hasYard(h)or B.total(h)>=cy then return false end
if j==#s+1 then return j<=dX end
return s[j]~=nil and#s[j]<(j==1 and c8 or#s[j-1])end
function B.addCost(c,j)return F(16,T((Q.homePrice(C.Cities()[c])or 300)*(j>1 and 0.19 or 0.22)))end
function B.addRoom(h,c,j)local ag=B.addCost(c,j)
if not B.canAdd(h,j)or not cV(h,ag)then return false end
return E.tx(function()a.person.cash=a.person.cash-ag
local s=B.rooms(h)s[j]=s[j]or{}s[j][#s[j]+1]='empty'h.f=(h.f or 1)+0.18
h.upkeep=(h.upkeep or 4)+1
a.log(b(false,'Home'),(j>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..B.total(h)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function B.upName(z,c)if z[1]=='stove'then return a.modernTown(c)and b(false,'Radiators')or b(false,'A new stove')end
if z[1]=='garden'and a.modernTown(c)then return b(false,'Garden and greenhouse')end
if z[1]=='power'and a.year>=1945 then return b(false,'New wiring')end
return W(z[2])end
function B.target()local c=C.S(a.hero)if not c then return nil end
for x,h in ipairs(Q.props(c))do if h==a.estate then return h,c end end
return B.here()
end
function B.here()local q,c=a.person,C.S(a.hero)local h=c and Q.ownedHome[c]if h and not h.tenant and q.housing=='own'then return h,c end
end
function B.has(h,f)return h~=nil and B.count(h,f)>0 end
local function au(h,f)return h and(h.up and h.up[f]or bP[f]and B.count(h,f)>0)end
local function dK(q)local dJ,bw=4,0
for p,r in pairs(q.crafts or{})do if r>bw then dJ,bw=p,r end end
return dJ,bw
end
function B.buildKey(f)for i,z in ipairs(cB)do if z[1]==f then return B.build(i)end end end
function B.build(i)local z,q=cB[i],a.person
local h,c=B.target()
if not h or au(h,z[1])then return false end
if z[5]and a.year<z[5]then a.err=b(false,'Not invented yet. Wait until ')..z[5]..b(false,'.');return false end
if h.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if q.cash<z[3]then a.err=b(false,'You are short of ')..a.dollars(z[3]-q.cash);return false end
return E.tx(function()q.cash=q.cash-z[3]h.up=h.up or{};h.up[z[1]]=1
q.mood=aH((q.mood or 60)+8,0,100)a.log(b(false,'Home'),B.upName(z,c)..b(false,': done.'))
return true
end)end
function B.evening()local q=a.person
local h=B.here()if not au(h,'work')then return false end
if B.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if q.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return E.tx(function()local p,bw=dK(q)local a5=2+I(bw/12)+aR(2)B.workDay=a.elapsed
q.energy=q.energy-15;q.cash=q.cash+a5
aN.gainCraft(q,p,1)a.err=aN.craftName(p)..': +$'..a5..b(false,', craft +1')
return true
end)end
bb.ext.cond=function(x,r)local h=B.here();if h then h.cond=aH(h.cond+r,1,10);return b(false,'House ')..(r>0 and'+'or'')..r..'.'end end
bb.add({leak={t={false,'Dripping'},x={false,'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
o={{{false,'Hire a roofer · $14'},{cash=-14,cond=1},{false,'He found a nest in the roof and carefully worked around it.'}},{{false,'Climb up yourself'},function(q,o)local aa=aR(100)<=45+(q.crafts[4]or 0);return bb.fx(q,aa and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},o)..(aa and b(false,' Dry! Almost.')or b(false,' You came down faster than you went up.'))end},{{false,'Put another basin'},{cond=-1,stress=4},{false,'At night the house plays the basins. The tune is dull.'}}}},
mice={t={false,'Mice'},x={false,'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
o={{{false,'Get a cat'},{mood=8,stress=-4,cash=-2},{false,'The cat looked at the mice, at you, and went to sleep. But the mice left.'}},{{false,'Block the holes'},{energy=-12,craft={4,1}},{false,'Nineteen holes. You left the twentieth out of respect.'}}}},
wall={t={false,'Behind the wallpaper'},x={false,'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
o={{{false,'Open the niche'},function(q,o)local s=aR(3);return bb.fx(q,s==1 and{cash=18,mood=8}or s==2 and{mood=10}or{cond=-1},o)..(s==1 and b(false,' There was a jar of coins.')or s==2 and b(false,' There was a tin soldier. He had waited long enough.')or b(false,' There was a pipe. Now it is in the room.'))end},{{false,'Keep the drawing and paper over'},{mood=8,stress=-5},{false,'You framed the drawing. It shows this very house, with a flag.'}}}},
lodger={t={false,'The lodger'},x={false,'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},more={{false,'The instrument is already outside, in the rain.'},{false,'He plays, in his own words, "almost".'}},
o={{{false,'Yes'},{mood=12,stress=-8,fame=2},{false,'Passers-by now stop under your windows. Some with a slipper in hand.'}},{{false,'Yes, for $6'},{cash=6,mood=4},{false,'He paid at once and played something ironic.'}},{{false,'No'},{mood=-4},{false,'The piano was taken away. In the evenings he drums his fingers on the table.'}}}},
orchard={t={false,'Harvest'},x={false,'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
o={{{false,'Give to the neighbours'},{trust=8,fame=4,mood=8},{false,'For a month you were treated to your own apples in various pies.'}},{{false,'Take to the market'},{cash=11,energy=-14},{false,'Everything was sold. Even the wormy ones, "for honesty".'}},{{false,'Make jam'},{rations=4,energy=-10},{false,'Twenty jars. There were nineteen lids.'}}}},
guests={t={false,'Visitors asking'},x={false,'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
o={{{false,'Give the society $25'},{cash=-25,fame=14,mood=8},{false,'The shelter got new blankets. And your surname, misspelled.'}},{{false,'Give the inventor $30'},function(q,o)if q.cash<30 then a.err=b(false,'You need $30.');return false end;local aa=aR(5)<=2;return bb.fx(q,{cash=aa and 45 or-30,mood=4},o)..(aa and b(false,' The potato peeler sells! Here is your share.')or b(false,' The machine took off. It was a potato peeler.'))end},{{false,'See nobody'},{fame=-4,stress=-2},{false,'They argued outside for a long time about whose fault it was.'}}}},
})local function cs(q,av)for x,V in ipairs(Q.allProps())do
local c,h=V[1],V[2]local k=C.Cities()[c]if not h.tenant and h.cond>=3 then
local l=B.roomIncome(h,k)if l>0 then
q.cash=q.cash+l;h.wear=(h.wear or 0)+1
if av then av.earned=av.earned+l end
end
end
if au(h,'garden')and a.current()>=5 and a.current()<=10 and c==C.S(a.hero)then
local by=dZ.swapActiveTown(c)if(by.locker[1]or 0)<12 then by.locker[1]=(by.locker[1]or 0)+2;by.dirty=true end
end
end
local h=B.here()if h then
local dE=B.count(h,'books')
if dE>0 then local p,bw=dK(q);if bw>0 then aN.gainCraft(q,p,_(2,dE))end end
if au(h,'gym')then aN.heal(q,1)end
if au(h,'office')then aN.gainCraft(q,16,1)end
if au(h,'stove')and(a.current()>=11 or a.current()<=3)then aN.heal(q,1)end
if au(h,'pipes')then aN.heal(q,2)end
if au(h,'nursery')and a.Family then for x,f in ipairs(a.Family.atHome())do f.bond=_(100,f.bond+1)end end
end
if(a.elapsed or 0)<B.gap then return end
local ap={}if h then
ap={'mice','wall'}if h.cond<=7 then ap[#ap+1]='leak';ap[#ap+1]='leak'end
if au(h,'rent')then ap[#ap+1]='lodger'end
if au(h,'garden')and(a.current()==9 or a.current()==8)then ap[#ap+1]='orchard';ap[#ap+1]='orchard'end
end
if q.cash>=600 and C.S(a.hero)then ap[#ap+1]='guests'end
if#ap>0 and aR(3)==1 then
local f=ap[aR(#ap)]
if f~=B.last and bb.push(f,{})then B.last=f;B.gap=(a.elapsed or 0)+35+aR(30)end
end
end
function B.monthTax(q)local cK=-1
cK=cK+#Q.allProps()return F(0,T((q.cash-B.free)*0.015))+F(0,cK)*4
end
local function be(q,av)
local h=B.here()if h then
if au(h,'stove')and(a.current()>=11 or a.current()<=3)then q.energy=_(100,q.energy+5)end
if au(h,'bed')then q.energy=_(100,q.energy+4)end
if au(h,'kitchen')then q.satiety=_(100,q.satiety+5)end
if au(h,'living')then q.mood=_(100,(q.mood or 60)+2)end
if au(h,'gym')then q.stress=F(0,(q.stress or 0)-1)end
if au(h,'plant')then q.mood=F(0,(q.mood or 60)-2)end
if au(h,'power')then q.mood=_(100,(q.mood or 60)+2)end
if au(h,'pipes')then q.stress=F(0,(q.stress or 0)-1)end
if au(h,'bath')then q.stress=F(0,(q.stress or 0)-3)end
end
local K=a.current()if B.mon~=K then
if B.mon then
local bA=_(q.cash,B.monthTax(q))if bA>0 then q.cash=q.cash-bA;if av then av.tax=(av.tax or 0)+bA end end
end
B.mon=K
end
end
local function ed()local h,c=B.target()if not h then a.screen=C.S(a.hero)and'housing'or'map';return end
a.House.screen(h,c)end
local function b3()B.gap,B.mon,B.workDay,B.last=30,nil,-1,nil end
E.reg('home',{reset=b3,day_step=be,week_end=cs,extra=function()local ah={}for c,h in pairs(Q.ownedHome)do if h.up then ah[c]=h.up end end
return{u=ah,g=B.gap,m=B.mon,w=B.workDay,l=B.last}end,setExtra=function(g)b3()for c,ah in pairs(g.u or{})do if Q.ownedHome[c]then Q.ownedHome[c].up=ah end end
B.gap,B.mon,B.workDay,B.last=g.g or(a.elapsed or 0)+30,g.m,g.w or-1,g.l
end,screens={home_up=ed},})
end
do
local a=E.V
local I,_,F,T,aH=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local b,aj=a.L,a.roll
local C,P,ce,aN,Q=a.World,a.Civic,a.Know,a.Hero,a.Items
local function W(r)return b(r[1],r[2])end
local bN,db=6,6
local az=bN*db
local m={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=m
local bd={}local function aE()return a.elapsed or 0 end
local function bB()bd={};a.dirty=true end
m.touch=bB
local bM={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local cz={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad, the rich are not'}},{'homes',{false,'Housing'},24,5,{false,'treasury +$24 a week'}},
{21,{false,'Market hall'},18,4,{false,'treasury +$18 a week'}},{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},
{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},
{12,{false,'Museum'},-4,4,{false,'a place to go'}},{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'treasury +$30 a week'}},
{'bc',{false,'Business centre'},40,2,{false,'treasury +$40 a week, offices and an exchange'},1925},{13,{false,'Plant'},34,1,{false,'treasury +$34 a week, and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},
{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}m.MUN=cz
local bn={}for x,K in ipairs(cz)do bn[tostring(K[1])]=K end
m.MKEY=bn
local bO={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function m.districts(k)return k.ghost and 1 or aH(k.class or 1,1,4)end
m.LAND=bO
local function bi(c)local s=m.own[c];if not s then s={};m.own[c]=s end;return s end
local function cQ(i)local R,as={},i-1
local cf,p,s=I(as/az)*az,as%az%bN,I(as%az/bN)
for dm=-1,1 do for bq=-1,1 do
local o,v=p+bq,s+dm
if(bq~=0 or dm~=0)and o>=0 and o<bN and v>=0 and v<db then R[#R+1]=cf+v*bN+o+1 end
end end
return R
end
function m.plan(c)local p=bd[c]local b5=a.Past and I(a.Past.ruinLevel(c)/10)*10 or 0
if p and p.y==a.year and p.z==b5 then return p end
local k=C.Cities()[c]local l=m.districts(k)*az
p={y=a.year,n=l,z=b5,shown={},at={}}bd[c]=p
local S=bi(c)local cM=a.Works and a.Works.gone[c]or{}local function bJ(d,br,J)local bv=br and az or l
local t=aj(c*131+J,811,bv)
for Z=0,bv-1 do
local i=(t+Z*7-1)%bv+1
if bv%7==0 then i=(t+Z-1)%bv+1 end
if not p[i]and not S[i]then p[i]=d;if d.k then p.at[d.k..':'..d.u]=i end;return i end
end
end
if not k.ghost then
bJ({t='hall'},true,1);if not cM['church:1']then bJ({t='church'},true,2)end
if k.class>=2 then bJ({t='bank'},true,3);if not cM['park:1']then bJ({t='park'},true,4)end;bJ({t='club'},true,5)end
end
local cg=I(l*(k.class==1 and 0.42 or 0.5))local cT=0
local a8={}for f=1,23 do local D=k.services and k.services[f]or k.business and k.business[f];if D then a8[f]=D.open-(a.Works and not P.private(f)and select(2,a.Works.gains(c,f))or 0)end end
for z=1,24 do
for f=1,23 do
local D=k.services and k.services[f]or k.business and k.business[f]local bv=f==19 and 24 or f==20 and 12 or 5
if D and not D.built and z<=D.count and z<=bv and(z==1 or cT<cg)then
local aT=false
local by=cM[f..':'..z]local dv=not by and a8[f]>0
if dv then a8[f]=a8[f]-1 end
for x,j in ipairs(a.Biz and a.Biz.firms or{})do if j.cid==c and j.acqK==f and j.acqU==z then aT=true end end
if not aT and(z==1 and f<=12 or aj(c*17+f*100+z,816,100)>b5*0.7)then
p.shown[f]=(p.shown[f]or 0)+1
if by~='x'then bJ({t='obj',k=f,u=z,open=dv},z==1 and f~=13,f*100+z)end
cT=cT+1
end
end
end
end
local eB=k.d and k.d.poor and k.d.pop and k.d.poor/F(1,k.d.pop)or 0.3
local ah={};for y=1,l/az do ah[y]=a.Ward and a.Ward.shift(c,y)or 0 end
for i=1,l do
if not p[i]then
local n=aj(c*977+i,812,100)local h=k.class==1 and 46 or 62
if k.ghost then p[i]={t=n<50 and'ruin'or'wood'}
elseif b5>0 and aj(c*29+i,817,100)<=b5*0.8 then p[i]={t='ruin'}elseif n<=h then p[i]={t='house',c=aH(10-aj(c*13+i,813,6)-T(eB*4)+aj(c+i*3,814,3)+ah[I((i-1)/az)+1],1,10)}elseif n<=h+12 then p[i]={t='wood'}elseif n<=h+24 then p[i]={t='free'}
elseif n<=h+34 then p[i]={t='field'}else p[i]={t='ruin'}end
end
end
for i,d in pairs(S)do if i<=l then p[i]=d.k=='alt'and{t=d.tt,c=d.cc}or{t='own',o=d}end end
return p
end
local function eF(c,j)if(j.acqK or 0)<=0 then return nil end
local S,f,ab=bi(c),j.acqK,nil
for i,d in pairs(S)do if d.f==j.id then if d.k~='firm'then return nil end;ab=i end end
local eL=ab and S[ab]if ab then S[ab]=nil end
j.acqK=0;bd[c]=nil
local ac=m.plan(c)j.acqK=f;if ab then S[ab]=eL end
bd[c]=nil
for i=1,ac.n do local d=ac[i];if d.t=='obj'and d.k==f and d.u==j.acqU then return i,ab end end
end
function m.settle(c)local S,de=bi(c),{}local k=C.Cities()[c]if not k or k.ghost then return end
for x,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==c and not j.at and(j.acqK or 0)>0 then
j.at=true
local i,bh=eF(c,j)if i and i~=bh then if bh then S[bh]=nil end;S[i]={k='firm',f=j.id};bB()end
end
end
local ac=m.plan(c)local bT=false
local function cp(N,d)for x,bl in ipairs({'free','field','wood','ruin','house'})do
for x,i in ipairs(N)do
if ac[i]and ac[i].t==bl and not S[i]then S[i]=d;bT=true;ac[i]={t='own',o=d};return i end
end
end
end
local aU
local function cC()if not aU then aU={};local t=aj(c,815,ac.n);for Z=0,ac.n-1 do aU[Z+1]=(t+Z*5-1)%ac.n+1 end end
return aU
end
for x,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==c then
de[j.id]=true
local ab,b9=nil,0
for i,d in pairs(S)do if d.f==j.id then if d.k=='firm'then ab=i elseif d.k=='shop'and not d.w then b9=b9+1 end end end
local n=not ab and a.Block.want;if n and n[1]==c and S[n[2]]and S[n[2]].k=='lot'and not S[n[2]].b then ab=n[2];S[ab]={k='firm',f=j.id};a.Block.want=nil;bT=true end
if not ab then ab=cp(cC(),{k='firm',f=j.id})end
if ab and not a.Biz.retail(j)and not j.illegal then
while b9<(j.ext or j.level or 1)-(j.ext and 0 or 1)do
local N=cQ(ab)for i,d in pairs(S)do if d.f==j.id and d.k=='shop'then for x,Z in ipairs(cQ(i))do N[#N+1]=Z end end end
if not(cp(N,{k='shop',f=j.id})or cp(cC(),{k='shop',f=j.id}))then break end
b9=b9+1
end
end
end
end
local bH,bl=0,#Q.props(c)for i,d in pairs(S)do
if d.f and not de[d.f]then S[i]=nil;bT=true
elseif d.k=='home'and not d.w then
if bH<bl then bH=bH+1 else S[i]=nil;bT=true end
end
end
while bH<bl and cp(cC(),{k='home'})do bH=bH+1 end
if bT then bB()end
end
function m.rank(c,f,z)local l=z
for J,r in pairs(a.Works and a.Works.gone[c]or{})do local o,v=J:match('^(%d+):(%d+)$');if r and tonumber(o)==f and tonumber(v)<z then l=l-1 end end
return l
end
function m.grade(c,f,z)local k=C.Cities()[c]
local aM=a.Works and a.Works.gone[c]and a.Works.gone[c][f..':'..z]if aM then return F(1,7-aj(c*7+f*31+z,821,3)-I((aE()-(tonumber(aM)or 0))/130)),a.year end
local S=z
if not P.private(f)then z=m.rank(c,f,z)end
local x,D,a6=P.condition(k,f,z)
D=D or 5
if not a6 and not P.private(f)and not k.ghost then
D=D-aj(c*7+f*31+z,821,4)+1
if a.Mayor then for x,ds in ipairs(a.Mayor.LINES)do for x,n in ipairs(ds[4]or{})do if n==f then D=D-I(F(0,100-a.Mayor.level(c,ds[1]))/40)end end end end
local i=a.Ward and m.plan(c).at[f..':'..S]
if i then D=D+T(a.Ward.shift(c,a.Ward.of(i))*0.7)end
D=aH(D,1,10)end
local be=m.fix[c]and m.fix[c][f..':'..z]if be and not a6 then D=_(10,D+F(0,4-I((aE()-be)/180)))end
return D,a6
end
local function c3(D)return D>=9 and b(false,'excellent')or D>=7 and b(false,'good')or D>=5 and b(false,'fair')or D>=3 and b(false,'poor')or b(false,'dangerous')
end
m.word=c3
local function a3(c)return a.Politics and a.Politics.mayorCid==c end
function m.fixCost(c,f,D)return 8+T((10-D)*a.Works.wage(c)*((f==2 or f==3 or f>=14)and 0.8 or 0.5))end
function m.repair(c,f,z)local bD=a.Politics
local D,a6=m.grade(c,f,z)
if not a3(c)or a6 or D>=9 then return false,b(false,'No repair needed.')end
local bp=m.fixCost(c,f,D)local x,a9=bD.ensureCityGov(c)if a9<bp then return false,b(false,'The treasury has ')..a.dollars(a9)..'.'end
return E.tx(function()bD.treasury[c]=a9-bp
m.fix[c]=m.fix[c]or{};m.fix[c][f..':'..z]=aE()bD.changeApproval(c,2)P.refresh();bB()a.log(b(false,'Mayor'),P.placeName(f)..b(false,': repaired, -$')..bp..b(false,' of the treasury.'))
return true
end)end
function m.revenue(c)local l=0
for x,d in pairs(m.own[c]or{})do if d.k=='m'and not d.w then l=l+bn[d.s][3]end end
return l
end
function m.store(j)for x,d in pairs(m.own[j.cid]or{})do if d.k=='store'and d.f==j.id and not d.w then return true end end
return false
end
local function c4(c)return Q.homePrice(C.Cities()[c])or 400 end
function m.landPrice(c,i)local d=m.plan(c)[i]local t=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[d.t]or d.t=='house'and 0.16+0.04*(d.c or 5)return t and F(8,T(c4(c)*t*a.Ward.land(c,i)))
end
local cj
function m.firmNear(c,i)local S=m.own[c]or{}for x,Z in ipairs(cQ(i))do
local d=S[Z]if d and d.f and(d.k=='firm'or d.k=='shop'or d.k=='store')then
for l,j in ipairs(a.Biz.firms)do if j.id==d.f and not a.Biz.retail(j)and not j.illegal and j.cond>0 then return j,l end end
end
end
end
cj=m.firmNear
function m.buyLand(c,i)local q,d=a.person,m.plan(c)[i]local ag=m.landPrice(c,i)if not ag then return false,b(false,'This plot is not for sale.')end
if q.cash<ag then return false,b(false,'You are short of ')..a.dollars(ag-q.cash)..'.'end
return E.tx(function()q.cash=q.cash-ag
bi(c)[i]={k='lot',b=d.t~='free'and d.t or nil,c=ag}bB()a.log(b(false,'Land'),b(false,'Bought a plot in ')..C.title(C.Cities()[c])..', '..a.dollars(ag)..'.')return true
end)
end
local function bf(w,af)return a.Works.start(w,af or a.Works.offers(w)[2])end
function m.clearLand(c,i,af)local d=bi(c)[i]if not d or d.w or d.k=='lot'and not d.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[d.k]then return false end
return bf(a.Works.plan(c,i,'raze',nil,'me'),af)
end
function m.buildCost(c,ar,j)if ar=='shop'then return a.Biz.upgradeCost(j)elseif ar=='store'then return 220
elseif ar:sub(1,2)=='g:'then return a.Block.price(c,ar)elseif ar=='home'then return T(c4(c)*0.75)else return T(c4(c)*0.95)end
end
function m.shopsPlanned(j)local l=0
for x,d in pairs(m.own[j.cid]or{})do if d.k=='shop'and d.f==j.id and d.w then l=l+1 end end
return l
end
function m.canBuild(c,i,ar)local d=bi(c)[i]if not d or d.k~='lot'then return false end
if d.b then return false,b(false,'Clear the plot first.')end
local j=(ar=='shop'or ar=='store')and cj(c,i)if(ar=='shop'or ar=='store')and not j then return false,b(false,'Your plant is not next to this plot.')end
if ar=='shop'and a.Plant.total(j)+m.shopsPlanned(j)+(j.b and 1 or 0)>=a.Plant.limit(j)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
function m.build(c,i,ar,af)local aa,K=m.canBuild(c,i,ar)if not aa then return false,K end
return bf(a.Works.plan(c,i,'build',ar,'me'),af)end
function m.sellLot(c,i)local d=bi(c)[i]if not d or d.w or(d.k~='lot'and d.k~='rent'and d.k~='block')then return false end
return E.tx(function()local bW=I((d.c or 20)*0.75)a.person.cash=a.person.cash+bW
bi(c)[i]=(d.k=='rent'or d.k=='block')and nil or(not d.b and{k='clear'}or nil)bB()a.err=b(false,'Sold for ')..a.dollars(bW)..'.'return true
end)end
function m.canCity(c,i)
local d=m.plan(c)[i]if not a3(c)or not(bO[d.t]or d.t=='own'and d.o.k=='clear')then return false end
if d.t=='house'and(d.c or 5)>2 then return false,b(false,'A sound house stands here. Pull it down first.')end
return true
end
function m.cityBuild(c,i,J,af)local aa,K=m.canCity(c,i)if not aa or not bn[J]then return false,K end
return bf(a.Works.plan(c,i,'build',J,'city'),af)end
function m.site(c)m.settle(c)local ac=m.plan(c)for x,bl in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,ac.n do
local d=ac[i]if d.t==bl and(bl~='house'or(d.c or 5)<=2)or bl=='clear'and d.t=='own'and d.o.k=='clear'then return i end
end
end
end
function m.autoBuild(c,J,af)local i=m.site(c)if not i then return false,b(false,'There is no free land left in the town.')end
return m.cityBuild(c,i,J,af)end
function m.menu(c,e,eA,ab)local N={}for x,K in ipairs(cz)do if not K[6]or a.year>=K[6]then N[#N+1]=K end end
local o,v=a.pager(ab,#N,eA)return N,o,v
end
function m.ownName(d)if d.k=='m'then return d.mn and a.Alive.monument(d.mn)or W(bn[d.s][2])end
if d.k=='block'or d.k:sub(1,2)=='g:'then return a.Block.name(d)end
local aG={firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return W(aG[d.k]or aG.clear)end
local function cs(q,av)local bE={}for c,S in pairs(m.own)do
local k=C.Cities()[c]for i,d in pairs(S)do
if d.w then
if a.Works.tick(c,d,av)then
d.w,d.mw,d.ct,d.cw,d.st=nil,nil,nil,nil,nil;bd={}local ai=m.ownName(d)
if d.k=='raze'then bE[#bE+1]=function()a.Works.cleared(c,i,d)end
elseif d.k=='shop'then
for x,j in ipairs(a.Biz.firms)do
if j.id==d.f then
local eC=a.Biz.nextWorkshopProduct(j)a.Plant.rooms(j);j.ext=(j.ext or 0)+1;a.Plant.grow(j);j.cond=_(10,(j.cond or 8)+1)
ai=b(false,'workshop #')..j.level..(j.level<=3 and' ('..eC..')'or'')..b(false,'. It needs workers')j.lastEvent=b(false,'Opened ')..ai..'.'end
end
elseif d.k:sub(1,2)=='g:'then a.Block.made(d)elseif d.k=='home'then
local b2=P.monthlyRoomRent(k)or 40
Q.addProp(c,{cond=10,upkeep=F(4,T(b2*0.18)),tenant=false,rentRate=b2,tp=4,f=1})elseif d.k=='m'then
if d.mv then bE[#bE+1]=function()a.Works.moved(c,d)end
elseif d.s=='social'then local o,v=a.Works.social(c,i);a.Politics.changeApproval(c,o-v);ai=ai..b(false,'. The poor +')..o..b(false,'%, the well-off -')..v..'%'
elseif not d.ci then a.Politics.changeApproval(c,bn[d.s][4])end
local t=tonumber(d.s)if t==1 and k.services and not k.services[1]then ai=ai..b(false,'. It opens with the new year')end
P.refresh()end
if not d.ci or c==C.S(a.hero)then a.log(b(false,'Building'),b(false,'Finished: ')..ai..'.')end
if av and not d.ci and not av.stopReason then av.stopReason=b(false,'Building finished: ')..ai..'.'end
end
elseif d.k=='rent'and not d.g and k and not k.ghost then
local l=T((Q.weeklyRoomRent(k)or 6)*1.5)q.cash=q.cash+l
if av then av.earned=(av.earned or 0)+l end
end
end
end
for x,aY in ipairs(bE)do aY()end
if#bE>0 then bB();P.refresh()end
end
m.week=cs
local function er(c,ac,y)local bc,dB=a.TownArt,{}local dd,d4={},nil
if c==C.S(a.hero)and a.Owner then dd,d4=a.Owner.notice(c)end
for l=1,az do
local d=ac[(y-1)*az+l]if d.t=='own'then
local n=d.o
local t=tonumber(n.s)or n.s
local cg=n.w and(n.k=='raze'and b(false,'razing ')or b(false,'works '))..n.w or n.k=='m'and W(bM[t]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[n.k]
if cg then bc.label(l,cg,n.k~='m'and n.k~='clear')end
else
local f=d.t=='obj'and d.k or d.t
if dd[(y-1)*az+l]then bc.label(l,b(false,'for sale'),true)elseif bc.named(d,not dB[f])then dB[f]=true;bc.label(l,W(bM[f]))end
end
end
end
local function cI(c,i,aq)
local k,d=C.Cities()[c],m.plan(c)[i]local q,bY=a.person,a3(c)local al={}local function M(bu,aY)if#al<4 then al[#al+1]={bu,aY}end end
local function aZ(aY)return function()local aa,K=aY();if K or not aa then a.err=a.err or not aa and(K or b(false,'Not now.'))or nil end end end
local function bj(ev,cG,em)return function()if q.cash<cG then a.err=b(false,'You need ')..a.dollars(cG)..'.';return end
if not a.Week.spend(ev)then return end
E.tx(function()q.cash=q.cash-cG;a.err=em()end)end
end
local function bS(l,K)q.stress=F(0,(q.stress or 0)-l);q.mood=_(100,(q.mood or 60)+K)end
local function dj()if bY then M(b(false,'Build for the town'),function()m.mode='city';a.page=1 end)end
end
local function cm()if bY then M(b(false,'Decide its fate'),a.go('orders'))end end
local function b6(n)M(n.town and b(false,'Ask the mayor to sell')or b(false,'See the owner'),function()a.Owner.go(c,i)end)end
local function ca(o,J)return function()a.Works.tender(a.Works.plan(c,i,o,J,'me'))end end
local function bQ(o,J)return' · '..b(false,'about ')..a.dollars(a.Works.usual(c,a.Works.plan(c,i,o,J,'me')))end
if d.t=='obj'then
local D,a6=m.grade(c,d.k,d.u)
local ai=d.k==19 and select(2,P.shopProfile(k,d.u))or d.k>=15 and d.k<=18 and P.utility(k,d.k)or d.k==13 and(P.placeName(13):gsub('ы$','')..': '..(k.items[d.u]and C.product(k,d.u)or''))or P.placeName(d.k)local ax=b(false,'Built in ')..P.yearBuilt(k,d.k,d.u)..b(false,', condition ')..c3(D)..', '..D..'/10. '
if not d.open then ax=ax..b(false,'Closed.')else
local eq=k.services and k.services[d.k]or k.business and k.business[d.k]local l=P.staff(eq,P.private(d.k)and d.u or m.rank(c,d.k,d.u))if(l or 0)>0 then ax=ax..b(false,'Staff ')..l..b(false,'. ')end
if P.private(d.k)then local t,bA=P.company(k,d.k,d.u);ax=ax..b(false,'Turnover ')..a.dollars(T(t))..b(false,' a year, tax ')..a.dollars(T(bA))..'.'end
end
if aq and d.open then
local f=d.k
if f==1 or f==2 then M(b(false,'Study'),function()a.open('edu_law',1)end)
elseif f==3 or f==22 then M(b(false,'See a doctor'),a.go('clinic'))elseif f==5 or f==6 or f==14 then M(b(false,'Tickets'),function()a.open('transit',1)end)elseif f==19 or f==21 then M(b(false,'Go in'),a.go('shop'))elseif f==13 then M(b(false,'Jobs here'),function()a.open('jobs',1)end)
elseif f==20 then M(b(false,'Vacancies'),function()a.open('jobs',2)end)elseif f==9 then M(b(false,'Have a look · 30 min'),bj(30,0,function()bS(5,5);return b(false,'You stood and read the plaque. Stress -5.')end))
elseif f==12 then M(b(false,'Visit · 1 h, $1'),bj(60,1,function()bS(8,8);if q.museumDay~=aE()then q.museumDay=aE();aN.gainCraft(q,13,1)end;return b(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local n=a.Owner.of(c,i)if n then ax=ax..(n.town and b(false,' Town property: talk to the mayor.')or b(false,' Owner: ')..n.name..(a.Owner.sells(n)and b(false,', sells.')or'.'));if aq then b6(n)end end
if a.Works.can(c,i)then cm()end
return ai,ax,al
elseif d.t=='own'then
local n=d.o
local ai=m.ownName(n)if n.w then
local aT=n.py~='c'if n.st then
if aT or bY then M(b(false,'Hire somebody else'),function()a.Works.tender(a.Works.plan(c,i,'go',nil,aT and'me'or'city'))end)end
return ai,b(false,'The contractor vanished with the advance, the work has stopped.'),al
end
if n.cw then
M(b(false,'Send one more'),aZ(function()return a.Works.crew(c,i,1)end))if n.cw.n>0 then M(b(false,'Recall one'),aZ(function()return a.Works.crew(c,i,-1)end))end
return ai,b(false,'Your own people at work: ')..n.cw.n..(n.cw.n>0 and b(false,'. Weeks left: ')..n.w or b(false,'. The work has stopped'))..'.',al
end
return ai,(n.ct and n.ct.n..b(false,', people ')..n.ct.p..'. 'or'')..b(false,'Weeks left: ')..n.w..'.'..(n.ct and n.ct.r>0 and b(false,' Still to pay ')..a.dollars(n.ct.r)..'.'or'')..(n.ct and n.ct.w and b(false,' Stopped: no money.')or'')..(n.mv and b(false,' Then the old building goes.')or''),al
end
if n.k=='m'then
if n.s=='bc'and aq then M(b(false,'The exchange'),function()a.open('stock',1)end);M(b(false,'Vacancies'),function()a.open('jobs',2)end)end
if(n.s=='park'or n.s=='sq')and aq then M(b(false,'Take a walk · 1 h'),bj(60,0,function()bS(10,6);return b(false,'An hour without hurry. Stress -10.')end))end
cm();local H=a.Owner.of(c,i);if aq and H then b6(H)end
return ai,(n.mn and b(false,'Bronze, flowers and a pigeon on the head.')or b(false,'Built by the town: ')..W(bn[n.s][5])..'.'),al
elseif n.k=='firm'or n.k=='shop'or n.k=='store'then
local j,l
for Z,V in ipairs(a.Biz.firms)do if V.id==n.f then j,l=V,Z end end
if not j then return ai,'',al end
M(b(false,'Run the business'),function()a.Biz.selIdx=l;a.open('business',1)end)if a.Plant.has(j)and n.k=='firm'then M(b(false,'The building'),function()a.Plant.open(j)end)end
local ep=not a.Biz.retail(j)and not j.illegal
if n.k=='firm'and aq then M(b(false,'Close and clear'),function()a.confirm(b(false,'Close it to pull it down?'),j.name..b(false,': you will get ')..a.dollars(a.Biz.liquidationValue(j))..b(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),aZ(function()return a.Power.shut(c,i)end),b(false,'Close'))
end)end
if n.k~='firm'and aq then M(b(false,'Pull down')..bQ('raze'),ca('raze'))end
return n.k=='firm'and j.name or ai,b(false,'Cash ')..a.dollars(j.cash)..b(false,', workshops ')..(j.level or 1)..b(false,', gear ')..j.cond..'/10. '
..(not ep and b(false,'Departments are added inside the building.')or a.Plant.total(j)>=a.Plant.limit(j)and b(false,'The plant is complete.')or b(false,'A workshop can be added to the building or put on a neighbouring plot.')),al
elseif n.k=='home'then
local aT=a.Works.homeAt(c,i)if not aT then return ai,'',al end
if aq then M(b(false,'Manage'),function()a.estate=aT;a.screen='estate'end);M(b(false,'Rooms'),function()a.estate=aT;a.screen='home_up'end);M(b(false,'Floors'),function()a.Block.open(c,i)end);M(b(false,'Pull down')..bQ('raze'),ca('raze'))end
return a.Market.homeName(aT),b(false,'Condition ')..aT.cond..'/10. '..(aT.tenant and b(false,'Let to tenants.')or''),al
elseif n.k=='rent'or n.k=='block'then
if aq then M(b(false,'Floors and rooms'),function()a.Block.open(c,i)end);M(b(false,'Sell'),function()a.confirm(b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(I((n.c or 20)*0.75))..'.',aZ(function()return m.sellLot(c,i)end),b(false,'Sell'))end);M(b(false,'Pull down')..bQ('raze'),ca('raze'))end
return ai,b(false,'Tenants pay ')..a.dollars(n.g and a.Block.income(c,n)or T((Q.weeklyRoomRent(k)or 6)*1.5))..b(false,' a week.'),al
elseif n.k=='lot'then
if aq then
if n.b then M((n.b=='house'and b(false,'Pull down')or n.b=='bld'and b(false,'Pull down')or n.b=='wood'and b(false,'Fell it')or b(false,'Clear'))..bQ('raze'),ca('raze'))
if n.b=='house'or n.b=='bld'then M(b(false,'Convert it · ')..a.dollars(a.Block.takeCost(c)),function()a.Block.take(c,i)end)end
else
local j=cj(c,i)local function v(bu,ar)M(bu..bQ('build',ar),function()local aa,K=m.canBuild(c,i,ar);if aa then ca('build',ar)()else a.err=K end end)end
if j and a.Plant.total(j)+m.shopsPlanned(j)<a.Plant.limit(j)then v(b(false,'Workshop'),'shop')end
if j and not m.store(j)then v(b(false,'Warehouse'),'store')end
M(b(false,'Build...'),function()a.Block.raise(c,i)end)end
if#al<4 then M(b(false,'Sell'),function()a.confirm(b(false,'Sell the plot?'),b(false,'You will get ')..a.dollars(I((n.c or 20)*0.75))..'.',aZ(function()return m.sellLot(c,i)end),b(false,'Sell'))end)end
end
return ai,n.b and(b(false,'On it: ')..a.lower(n.bk and P.placeName(n.bk)~=''and P.placeName(n.bk)or W(bM[n.bk]or bO[n.b]))..b(false,'. It must be cleared before building.'))or b(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),al
end
dj();local H=a.Owner.of(c,i);if aq and H then b6(H)end
return ai,b(false,'Town land.'),al
elseif bM[d.t]then
local f=d.t
local eK=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[f]
if aq then
if f=='hall'then M(bY and b(false,'To your office')or b(false,'Go in'),a.go('politics'))elseif f=='bank'then M(b(false,'Go in'),function()a.open('bank',1)end)elseif f=='club'then M(b(false,'Go in'),function()a.open('underworld',1)end)
elseif f=='park'then M(b(false,'Take a walk · 1 h'),bj(60,0,function()bS(10,6);return b(false,'An hour without hurry. Stress -10.')end))else M(b(false,'Sit in silence · 30 min'),bj(30,0,function()bS(6,3);return b(false,'Candles and silence. Stress -6.')end))end
end
if f=='park'or f=='church'then cm()end
local H=a.Owner.of(c,i);if aq and H then b6(H)end
return W(bM[f]),W(eK),al
end
local ag=m.landPrice(c,i)local ax=d.t=='house'and(b(false,'Condition ')..c3(d.c or 5)..', '..(d.c or 5)..'/10. ')or''
if ag then
ax=ax..(a.Works.razeMan(d)>0 and(b(false,'Clearing about ')..a.dollars(a.Works.usual(c,a.Works.plan(c,i,'raze',nil,'me')))..'. ')or'')local j=cj(c,i)if j then ax=ax..b(false,'Your plant is next door: a workshop fits here.')end
local n=a.Owner.of(c,i)if n then
local a0=a.Owner.notice(c)[i]ax=ax..(a0 and d.t=='house'and b(false,'For sale: ')..a.lower(W(a0.h[1]))..b(false,', condition ')..a0.cond..b(false,'/10, rooms ')..a0.rooms..'. 'or a.Owner.sells(n)and b(false,'For sale for ')..a.dollars(a.Owner.price(n))..'. 'or b(false,'Not for sale, but you may ask. '))..(n.town and b(false,'Town land.')or b(false,'Owner: ')..n.name..'.')
if aq then
if a0 and d.t=='house'then M(b(false,'Buy · ')..a.dollars(a0.price),function()a.confirm(b(false,'Buy: ')..W(a0.h[1])..'?',b(false,'Condition ')..a0.cond..b(false,'/10, rooms ')..a0.rooms..'.',aZ(function()return a.Market.buyHome(c,a0)end),b(false,'Buy'))end)end
b6(n)end
elseif aq then
M(b(false,'Buy · ')..a.dollars(ag),function()a.confirm(b(false,'Buy the plot?'),W(bO[d.t])..'. '..b(false,'Price ')..a.dollars(ag)..b(false,', you have ')..a.dollars(q.cash)..'.',aZ(function()return m.buyLand(c,i)end),b(false,'Buy'))
end)end
if d.t~='house'or(d.c or 5)<=2 then dj()end
if bY and d.t~='free'then cm()end
end
return W(bO[d.t]),ax,al
end
m.describe=cI
function m.nameOf(c,i)return(cI(c,i,false))end
local function dN()local c=m.cid or C.S(a.hero)
local k=c and C.Cities()[c]if not k then return nil end
return c,k,c==C.S(a.hero)end
function m.show(c,i)m.cid=c;m.mode=nil;m.back=nil
m.settle(c)if i then m.sel=i;m.d=I((i-1)/az)+1 end
a.screen='town'end
function m.showFirm(j)
m.settle(j.cid)for i,d in pairs(m.own[j.cid]or{})do if d.k=='firm'and d.f==j.id then return m.show(j.cid,i)end end
m.show(j.cid)end
local function ek()local c,k,aq=dN()if not c then a.screen='map';return end
m.settle(c)local l=m.districts(k)
m.d=aH(m.d or 1,1,l)local ac=m.plan(c)if not m.sel or I((m.sel-1)/az)+1~=m.d or not ac[m.sel]then m.sel=(m.d-1)*az+1;for i=(m.d-1)*az+1,m.d*az do if ac[i].t=='own'or ac[i].t=='hall'then m.sel=i;break end end end
a.header(C.title(k)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(c)and b(false,'After the disaster: ')..a.Past.ruinText(c)or b(false,'Tap a building or a plot'))..(aq and''or b(false,' · you are away, look only')))
local H=I(464/(l+1))for f=1,l do
a.btn(8+(f-1)*H,68,H-4,42,a.Ward.name(c,f),function()m.d=f;m.sel=nil;m.mode=nil end)if f==m.d then a.ink(12+(f-1)*H,103,H-12,4)end
end
a.btn(8+l*H,68,H,42,b(false,'A list'),function()a.Ward.show(c,m.d)end)
a.tabCount,a.tabActions=l,{}for f=1,l do a.tabActions[f]=function()m.d=f;m.sel=nil;m.mode=nil;a.filter=f end end
a.filter=m.d
local bc,cn=a.TownArt,a.oy
a.oy=0
bc.draw(c,m.d,ac)bc.pick((m.sel-1)%az+1)er(c,ac,m.d)a.hit(0,130,480,396,function(g,e)
local f=g and bc.touch(g,e)if f then m.sel=(m.d-1)*az+f;m.mode=nil end
end,'plan')a.oy=cn
if m.mode=='city'and a3(c)then
local x,a9=a.Politics.ensureCityGov(c)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(a9),448,19)
local N,o,v=m.menu(c,0,6,635)for f=o,v do
local K=N[f]local w=a.Works.plan(c,m.sel,'build',tostring(K[1]),'city')a.btn(8+(f-o)%2*234,532+I((f-o)/2)*34,230,32,W(K[2])..' '..a.dollars(a.Works.usual(c,w)),function()local aa,V=m.canCity(c,m.sel)
if aa then a.Works.tender(w)else a.err=V or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local ai,ax,al=cI(c,m.sel,aq)a.bold(16,511,ai,448,21)a.wrap(ax,536,448,21,#al>2 and 2 or 3)for f,o in ipairs(al)do
local dL=#al>2
local es=#al%2==1 and f==#al
a.btn(8+(f-1)%2*234,(dL and 584 or 614)+I((f-1)/2)*50,es and 464 or 230,dL and 46 or 60,o[1],o[2])end
a.bottom(a.go(m.back or'place'))end
local function eh()local c,k,aq=dN()if not c then a.screen='map';return end
local y,bD=k.d,a.Politics
a.header(b(false,'Figures: ')..C.title(k),a3(c)and b(false,'your town')or b(false,'mayor ')..P.mayor(k))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local e=212
local function ad(o,v)a.text(16,e,o,290,19);a.bold(300,e,tostring(v),168,19,true);e=e+31 end
local function aw(l)l=T(l or 0);local t=tostring(l);while true do local f;t,f=t:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if f==0 then break end end;return t end
if k.ghost or not y then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
ad(b(false,'People'),aw(y.pop));ad(b(false,'Children'),aw(y.kids));ad(b(false,'Adults'),aw(y.adults));ad(b(false,'Elderly'),aw(y.old))a.line(16,e,464,e);e=e+8
ad(b(false,'At work'),aw(y.work));ad(b(false,'Looking for work'),aw(y.seek));ad(b(false,'Public service'),aw(y.public));ad(b(false,'In private firms'),aw(y.private))
a.line(16,e,464,e);e=e+8
ad(b(false,'Poor'),aw(y.poor));ad(b(false,'Middle'),aw(y.middle));ad(b(false,'Rich'),aw(y.rich))a.line(16,e,464,e);e=e+8
ad(b(false,'Born and died in a year'),aw(y.births)..' / '..aw(y.deaths));ad(b(false,'Doctors'),aw(y.doctors));ad(b(false,'Crimes in a year'),aw(y.crimes))
a.text(16,e+2,b(false,'Care ')..y.care..b(false,' · clean ')..y.clean..b(false,' · safety ')..y.safe..b(false,' · roads ')..y.road,448,18)elseif a.filter==2 then
local N={}for f=1,23 do
local D=k.services and k.services[f]or k.business and k.business[f]
if D and D.count>0 then
local bg,dt,aF,K=11,1,0,0
for z=1,_(D.open,5)do local n=m.grade(c,f,z);aF=aF+n;K=K+1;if n<bg then bg,dt=n,z end end
N[#N+1]={k=f,n=D.count,o=D.open,low=bg,u=dt,avg=K>0 and T(aF/K)or 0}end
end
local o,v=a.pager(716,#N,8)
for n=o,v do
local V=N[n]a.card(8,e-4,464,58,function()local ac=m.plan(c)for i=1,ac.n do if ac[i].t=='obj'and ac[i].k==V.k and ac[i].u==V.u then m.show(c,i);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,e+2,P.placeName(V.k),290,19)a.bold(316,e+2,V.o..(V.n>V.o and b(false,' of ')..V.n or''),120,19,true)a.text(18,e+28,V.avg>0 and(b(false,'average condition ')..V.avg..'/10'..(V.low<5 and b(false,' · worst ')..V.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,e+8,'›',22,26)e=e+62
end
else
ad(b(false,'Firms'),aw(k.firms));ad(b(false,'Turnover a year'),'$'..aw(k.turnover));ad(b(false,'Taxes a year'),'$'..aw(k.tax))for x,f in ipairs({19,20,21,13})do local D=k.business and k.business[f];if D then ad('  '..P.placeName(f)..' · '..D.open,'$'..aw(D.tax))end end
a.line(16,e,464,e);e=e+8
if a3(c)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==c and a.Jobs.current.craftId==16 then
local bA,a9,d1=bD.ensureCityGov(c)local eD,eE,ey=bD.cityBudgetNumbers(c)ad(b(false,'Town treasury'),a.dollars(a9));ad(b(false,'Local tax'),bA..'%');ad(b(false,'Weekly revenue'),a.dollars(eD));ad(b(false,'Weekly spending'),a.dollars(eE))
ad(b(false,'  mayor\'s buildings'),a.dollars(m.revenue(c)));ad(b(false,'Weekly result'),a.dollars(ey));ad(b(false,'Approval'),d1..'%')if a3(c)and aq then a.btn(8,e+6,464,54,b(false,'To the mayor\'s office'),a.go('politics'))end
else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),e+4,444,24)end
end
a.bottom(a.go('town'))end
function m.tags(c)local R,k={},C.Cities()[c]
local q=a.person
local cS=#Q.props(c)if cS>0 then R[#R+1]=cS==1 and b(false,'your home')or b(false,'your homes: ')..cS elseif Q.lease and Q.lease.cid==c then R[#R+1]=b(false,'rented room')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==c then R[#R+1]=b(false,'job')end
if a.Politics and a.Politics.mayorCid==c then R[#R+1]=b(false,'you are the mayor')end
local bV=0
for x,j in ipairs(a.Biz and a.Biz.firms or{})do if j.cid==c then bV=bV+1;if bV==1 then R[#R+1]=j.name end end end
if bV>1 then R[#R+1]=b(false,'more firms: ')..(bV-1)end
local di={}for x,p in ipairs(k.cells)do di[p]=true end
for x,r in ipairs(a.Transit and a.Transit.vehicles or{})do if di[r.hex]then R[#R+1]=a.Transit.name(r)end end
for x,d in pairs(m.own[c]or{})do if d.k=='lot'or d.k=='rent'then R[#R+1]=b(false,'land');break end end
local n=a.Family and a.Family.p
if n and n.cid==c then R[#R+1]=n.n end
if q and q.home==c and not q.noKin then R[#R+1]=b(false,'family')end
return R
end
local function d0(be)local l=aE()-be
return l<=0 and b(false,'today')or l<60 and l..b(false,' days ago')or l<720 and I(l/30)..b(false,' months ago')or I(l/365)..b(false,' years ago')
end
local function eg()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local N={}for c,k in ipairs(C.Cities())do
if a.filter==1 then
local c1=m.tags(c)if#c1>0 then N[#N+1]={hex=k.cells[1],cid=c,name=C.title(k),sub=table.concat(c1,', '),key=-#c1}end
elseif ce.seenDay[c]and ce.visited[c]then
N[#N+1]={hex=k.cells[1],cid=c,name=C.title(k),sub=b(false,'last time ')..d0(ce.seenDay[c]),key=-ce.seenDay[c]}
end
end
if a.filter==1 then
for x,r in ipairs(a.Transit and a.Transit.vehicles or{})do
if not C.S(r.hex)then N[#N+1]={hex=r.hex,name=a.Transit.name(r),sub=b(false,'left on the way: ')..C.name(r.hex),key=0}end
end
end
table.sort(N,function(o,v)if o.key==v.key then return o.hex<v.hex end;return o.key<v.key end)
if#N==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local o,v=a.pager(716,#N,6)for f=o,v do
local V=N[f]local e=208+(f-o)*83
local ab=V.hex==a.hero or V.cid and V.cid==C.S(a.hero)a.card(8,e,464,77);a.hit(8,e,ab and 464 or 334,77,function()a.sel,a.center,a.layerKey=V.hex,V.hex,nil;a.screen='map'end)a.bold(18,e+7,V.name,310,21)a.wrap(V.sub,e+34,310,19,2)
if ab then a.text(344,e+26,b(false,'you are here'),120,18,true)else a.btn(344,e+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=V.hex,V.hex,nil
if V.cid and C.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function b3()m.own,m.fix,m.cid,m.sel,m.d,m.mode={},{},nil,nil,1,nil;bd={}end
E.reg('town',{reset=b3,week_end=cs,year_end=function()bd={}end,extra=function()return{o=m.own,f=m.fix}end,
setExtra=function(g)b3()m.own,m.fix=g.o or{},g.f or{}if(next(m.own)or next(m.fix))and#C.Cities()>0 then P.refresh()end
end,screens={town=ek,town_sum=eh,spots=eg},})
end
do
local a=E.V
local A=a.Iso
local I,_,F,T,aH=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local aj=a.roll
local C=a.World
local ak,bG,bs,a2,aC,L,X,cH,ae=A.walls,A.flat,A.gable,A.hip,A.round,A.tree,A.line,A.cover,A.P
local aG=6
local aK,a_,cu,cA,cc,cv=40,30,240,130,526,165
local ay={tall={},cache=nil}a.TownArt=ay
local function aP(z,r,H,y,h,s,d2,cR)bs(z,r,z+H,r+y,h,s,d2);ak(z,r,z+H,r+y,0,h,{nl=cR or 2,wh=4})end
local function an(G,aB,O,ao,h,el,cR,H)bG(G,aB,O,ao,h);ak(G,aB,O,ao,0,h,{nl=cR,fl=el,w=H or 2})end
local function d9(G,ao,O,dU,c6,l)local k={}for f=0,l-1 do
local z=G+(O-G)*(f+0.5)/l
local g,e=ae(z,ao,0)for n=0,2 do local o,v=e-dU,e-c6;if n%2==1 then o,v=v,o end;k[#k+1]=g-1+n;k[#k+1]=o;k[#k+1]=g-1+n;k[#k+1]=v end
if f<l-1 then local dS,dT=ae(G+(O-G)*(f+1.5)/l,ao,0);k[#k+1]=g+1;k[#k+1]=e-c6;k[#k+1]=dS-1;k[#k+1]=dT-c6;k[#k+1]=dS-1;k[#k+1]=dT-dU end
end
A.path(k)end
local function c0(G,aB,O,ao,h,s,l)bs(G,aB,O,ao,h,s,'v',3)d9(G+0.02,ao,O-0.02,1,h-1,l)ak(G,aB,O,ao,0,h,{})X({G-0.04,ao+0.05,0,O+0.04,ao+0.05,0,O+0.04,aB,0})end
local function ci(G,aB,O,ao)local k={}
local function dG(o,v,p,y,l)for f=0,l do local n=f/l;local z,r=o+(p-o)*n,v+(y-v)*n;for x,as in ipairs({3,5,0,3})do k[#k+1]=z;k[#k+1]=r;k[#k+1]=as end end end
dG(G,ao,O,ao,7);dG(O,ao,O,aB,7)X(k)end
local function cE(G,aB,O,ao,l)local k={}for f=0,l do local z=G+(O-G)*f/l;local o,v=aB,ao;if f%2==1 then o,v=v,o end;for x,H in ipairs({z,o,0,z,v,0})do k[#k+1]=H end end
X(k)end
local function dx(r)local k={}for f=0,10 do local z=f/10;for x,H in ipairs({z,r-0.03,0,z,r+0.07,0,z,r+0.04,0,_(1,z+0.1),r+0.04,0,_(1,z+0.1),r,0,z,r,0,z,r-0.03,0})do k[#k+1]=H end end
X(k)end
local function bC(G,O,r,h,eO)bG(G,r-0.05,O,r+0.05,h,0);ak(G,r-0.05,O,r+0.05,1,h,{nl=eO,wh=3,dark=2})end
local function df(G,O,r,as)local k={}for f=0,6 do local z=G+(O-G)*f/6;for x,H in ipairs(f%2==0 and{z,r,as,z,r+0.1,as-4}or{z,r+0.1,as-4,z,r,as})do k[#k+1]=H end end
for x,H in ipairs({O,r+0.1,as-4,G,r+0.1,as-4,G,r,as,O,r,as})do k[#k+1]=H end
X(k);cH({G,r,as,O,r,as,O,r+0.1,as-4,G,r+0.1,as-4})
end
local function cJ(z,r,h)local g,e=ae(z,r,0)local k={}for n=0,3 do local o,v=e+n*0.6,e+n*0.6-h;if n%2==1 then o,v=v,o end;k[#k+1]=g+n;k[#k+1]=o;k[#k+1]=g+n;k[#k+1]=v end
A.path(k)end
local function a6()local o,v={ae(0.1,0.9,4)},{ae(0.9,0.9,20)}for n=0,1 do A.path({o[1],o[2]-n,v[1],v[2]-n});local p,y={ae(0.1,0.9,22)},{ae(0.9,0.9,2)};A.path({p[1],p[2]-n,y[1],y[2]-n})end
end
local U={}U[1]=function(t)L(0.86,0.86,13);L(0.62,0.92,12)A.flag(0.5,0.4,24,14);a2(0.14,0.2,0.86,0.58,17,8);cJ(0.5,0.58,7);ak(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
U[2]=function()A.flag(0.42,0.42,40,10);aC(0.42,0.42,9,9,20,29,'dome')
c0(0.3,0.5,0.56,0.8,15,7,4)an(0.1,0.16,0.88,0.6,18,2,8);L(0.85,0.85,13);L(0.1,0.9,12);return 46
end
U[3]=function()A.redcross(0.42,0.34,46,13)an(0.52,0.54,0.88,0.84,13,1,3);an(0.14,0.16,0.74,0.54,36,4,6);A.car(0.3,0.8,true);L(0.12,0.78,11);return 56
end
U[22]=function()A.redcross(0.4,0.4,30,11);an(0.16,0.2,0.7,0.62,21,2,5);L(0.84,0.7,15);L(0.8,0.88,12);L(0.4,0.86,10);return 40 end
U[23]=function()aP(0.12,0.18,0.6,0.36,15,10,'u',5);L(0.84,0.36,15);L(0.86,0.66,14);X({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});ci(0.08,0.1,0.94,0.92);return 34 end
U[4]=function()A.car(0.5,0.88,true);A.flag(0.36,0.36,24,13)bG(0.16,0.18,0.76,0.66,22);cJ(0.46,0.66,8)ak(0.16,0.18,0.76,0.66,18,22,{dark=1});ak(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
U[5]=function()bG(0.14,0.56,0.86,0.8,11,0);bC(0.2,0.5,0.7,7,5);bC(0.55,0.85,0.7,7,5)
X({0.16,0.8,0,0.16,0.8,11});X({0.5,0.8,0,0.5,0.8,11});X({0.84,0.8,0,0.84,0.8,11})an(0.14,0.16,0.6,0.4,14,1,5,3);L(0.8,0.28,14);return 24
end
U[6]=function()bC(0.02,0.3,0.84,9,4);bC(0.34,0.62,0.84,9,4);bC(0.66,0.9,0.84,10,2);dx(0.84)
local g,e=ae(0.5,0.56,33)a2(0.4,0.36,0.6,0.56,40,12);A.path({g-6,e-6,g-2,e-5,g-2,e,g-6,e-1,g-6,e-6,g-4,e-3,g-3,e-4});ak(0.4,0.36,0.6,0.56,14,40,{})a2(0.08,0.28,0.92,0.58,14,8);ak(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
U[7]=function()bC(0.3,0.62,0.8,8,0);bC(0.64,0.86,0.8,12,1);dx(0.8);aP(0.12,0.14,0.34,0.46,13,8,'v',1);aP(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
U[8]=function()for f=2,0,-1 do an(0.12+f*0.26,0.7,0.34+f*0.26,0.84,8+(f%2)*8,1+f%2,0)end
X({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});X({0.55,0.6,34,0.55,0.6,18})
aP(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
U[9]=function(t)for f=0,5 do local o=f*1.05+0.5;if math.sin(o)+math.cos(o)>0 then L(0.5+0.38*math.cos(o),0.5+0.38*math.sin(o),8)end end
if t%2==0 then
local g,e=ae(0.5,0.5,34);A.path({g,e-13,g-2,e-11,g-2,e-8,g+2,e-8,g+2,e-11,g,e-13,g,e-8,g-4,e-5,g+6,e-9,g-4,e-5,g-2,e,g+2,e,g+3,e-7});aC(0.5,0.5,3,3,8,34)
else aC(0.5,0.5,4,1,8,44)end
an(0.4,0.4,0.6,0.6,8,1,0);A.disc(0.5,0.5,17);A.disc(0.5,0.5,24)for f=0,5 do local o=f*1.05+0.5;if math.sin(o)+math.cos(o)<=0 then L(0.5+0.38*math.cos(o),0.5+0.38*math.sin(o),8)end end
return 46
end
U[10]=function()
local g,e=ae(0.44,0.68,13);A.path({g-7,e-4,g+5,e+3,g+5,e-5,g-7,e-12,g-7,e-4,g-7,e-12,g-1,e-3,g+5,e-5})a2(0.16,0.22,0.74,0.66,20,9);ak(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});L(0.86,0.56,14);L(0.6,0.88,11);return 36
end
U[20]=function(t,c5)local h=c5>=1950 and 52 or 34;an(0.24,0.22,0.68,0.64,h,I(h/7),5);an(0.16,0.2,0.86,0.8,8,1,7);return h+6 end
U[11]=function()a2(0.66,0.24,0.84,0.42,42,9);ak(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bG(0.12,0.26,0.64,0.68,17);for f=0,2 do local G,O=0.16+f*0.16,0.27+f*0.16;X({G,0.68,0,G,0.68,11,O,0.68,11,O,0.68,0,G,0.68,4,O,0.68,4,O,0.68,8,G,0.68,8})end
ak(0.12,0.26,0.64,0.68,0,17,{});A.car(0.46,0.88,true);return 54
end
U[12]=function()c0(0.2,0.14,0.8,0.7,19,12,6);L(0.12,0.88,11);L(0.9,0.82,12);return 38 end
U[13]=function(t,x,x,aM)if not aM then A.smoke(0.2,0.2,60,8);A.smoke(0.4,0.2,50,7)end
aC(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local G,O=0.08+f*0.17,0.25+f*0.17
X({G,0.84,14,G,0.84,23,O,0.84,14,O,0.38,14,G,0.38,23,G,0.84,23})local o,v={ae(G,0.84,23)},{ae(G,0.38,23)};local p,y={ae(O,0.38,14)},{ae(O,0.84,14)}A.hatch(o[1],o[2],v[1],v[2],p[1],p[2],y[1],y[2],4);cH({G,0.84,14,G,0.84,23,G,0.38,23,O,0.38,14,O,0.84,14})
end
ak(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aC(0.2,0.2,4,3,0,60);aC(0.4,0.2,4,3,0,50);ci(0.04,0.04,0.96,0.95);return 62
end
U[14]=function()local g,e=ae(0.56,0.7,0)A.path({g-20,e-12,g-22,e-20,g-18,e-19,g-13,e-12,g+12,e+3,g+16,e+7,g+10,e+7,g-18,e-9,g-20,e-12})
A.path({g-2,e-5,g+12,e-15,g+17,e-14,g+6,e-1});A.path({g-5,e-2,g-16,e+8,g-11,e+9,g+4,e+3,g-6,e-2,g-15,e+8})A.mark({g-22,e-20,g-18,e-19,g-13,e-12,g+16,e+7,g+10,e+7,g-18,e-9});A.mark({g-2,e-5,g+12,e-15,g+17,e-14,g+6,e-1});A.mark({g-5,e-2,g-16,e+8,g-11,e+9,g+4,e+3})
X({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for f=0,4 do X({0.05+f*0.2,0.73,0,0.15+f*0.2,0.73,0})end
aP(0.14,0.1,0.42,0.34,10,10,'v',0);aC(0.78,0.26,3,3,0,22);return 30
end
U[15]=function(x,x,x,aM)if not aM then A.smoke(0.74,0.6,38,9)end
aC(0.74,0.64,14,9,0,36);aC(0.3,0.72,14,9,0,34)an(0.16,0.14,0.7,0.4,20,2,6);aC(0.84,0.2,3,2,0,54);return 56
end
U[16]=function()aC(0.48,0.48,11,13,26,40,'cone')X({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aC(0.48,0.48,3,3,0,26)
aP(0.1,0.16,0.26,0.24,8,6,'u',1);L(0.84,0.82,12);L(0.14,0.82,13);return 68
end
U[17]=function()for x,p in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local g,e=ae(p[1],p[2],5);A.path({g-13,e,g+13,e,g,e-8,g,e+8});aC(p[1],p[2],15,15,0,5)end;aP(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
U[18]=function(t)for x,p in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local g,e=ae(p[1],p[2],0);local s=p[3]local k={g-s,e,g-s*0.6,e-s*0.5,g-s*0.3,e-s*0.45,g,e-s*0.8,g+s*0.3,e-s*0.55,g+s*0.7,e-s*0.4,g+s,e,g-s,e}A.path(k);for f=0,4 do local o=g-s*0.6+f*s*0.3;A.path({o,e-2-f%3*2,o+4,e-4-f%2*2,o+3,e-1})end
A.mark(k)end
return 18
end
U[19]=function(t)local h=t%3==0 and 24 or 15
df(0.18,0.68,0.64,11)if h>20 then bG(0.16,0.22,0.7,0.64,h)else a2(0.16,0.22,0.7,0.64,h,8)end
if h>20 then ak(0.16,0.22,0.7,0.64,12,h,{nl=5,wh=5})end
ak(0.16,0.22,0.7,0.64,0,_(h,12),{nl=3,w=5,wh=4});if h<=20 then ak(0.16,0.22,0.7,0.64,12,h,{})end
L(0.86,0.5,12);L(0.5,0.9,10);return h+10
end
U[21]=function()for x,p in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do bs(p[1],p[2],p[1]+0.32,p[2]+0.24,8,6,'u',2);X({p[1],p[2]+0.24,0,p[1],p[2]+0.24,8});X({p[1]+0.32,p[2]+0.24,0,p[1]+0.32,p[2]+0.24,8});an(p[1]+0.03,p[2]+0.05,p[1]+0.29,p[2]+0.2,4,1,0)end
return 22
end
U.hall=function(t)A.flag(0.46,0.5,70,12);a2(0.37,0.42,0.57,0.62,46,24,2)local g,e=ae(0.47,0.62,38);A.path({g-3,e-3,g+3,e,g+3,e+5,g-3,e+2,g-3,e-3,g,e+1,g+1,e-2})ak(0.37,0.42,0.57,0.62,10,46,{});a2(0.1,0.2,0.88,0.6,20,9)ak(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});L(0.14,0.86,11);L(0.86,0.84,12);return 82
end
U.flat=function(t)an(0.18,0.22,0.82,0.54,60,9,7);L(0.3,0.8,12);L(0.7,0.82,13);A.car(0.5,0.94,t%2==0);return 62 end
U.bc=function(t)an(0.3,0.24,0.66,0.58,76,12,6,3);an(0.16,0.18,0.86,0.76,9,1,8);X({0.48,0.4,76,0.48,0.4,92});A.car(0.5,0.94,t%2==0);return 92 end
U.sq=function()for f=0,3 do local o=0.8+f*1.57;L(0.5+0.36*math.cos(o),0.5+0.36*math.sin(o),12)end;A.disc(0.5,0.5,9);A.disc(0.5,0.5,19);return 24 end
U.bank=function()c0(0.22,0.2,0.78,0.72,22,10,5);A.car(0.5,0.92,true);return 40 end
U.club=function(t)local o,v={ae(0.2,0.62,22)},{ae(0.66,0.62,22)}A.path({o[1],o[2],v[1],v[2],v[1],v[2]-9,o[1],o[2]-9,o[1],o[2],o[1]+3,o[2]-3,o[1]+6,o[2]-4,v[1]-5,v[2]-7,v[1]-3,v[2]-3});A.mark({o[1],o[2],v[1],v[2],v[1],v[2]-9,o[1],o[2]-9})
an(0.14,0.2,0.74,0.64,18,1,0);cJ(0.42,0.64,9);L(0.88,0.7,13);return 34
end
U.church=function(t)L(0.86,0.86,14);L(0.9,0.5,13)if t%2==0 then A.cross(0.3,0.66,56,11);aC(0.3,0.66,8,8,34,46,'dome')else A.cross(0.3,0.66,66,10);a2(0.2,0.56,0.4,0.76,38,28,2)end
ak(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});bs(0.34,0.2,0.7,0.72,17,14,'v',3);ak(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
U.park=function(t)for x,p in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do L(p[1],p[2],p[3])end
local g,e=ae(0.52,0.56,0);A.path({g-6,e-2,g-1,e-2,g+4,e,g+9,e});A.path({g-10,e+2,g-4,e+3})A.disc(0.52,0.56,15,true);A.disc(0.52,0.56,18)for x,p in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do L(p[1],p[2],p[3])end
return 26
end
local function dl(t,p,aO,c5)if aO>=3 and c5>=1958 and t%5==0 then an(0.2,0.24,0.8,0.56,54,8,7);L(0.84,0.8,12);L(0.5,0.86,13);return 56
elseif aO>=3 and t%5<=1 or aO==2 and t%6==0 then
an(0.14,0.2,0.84,0.5,32,4,8);L(0.3,0.76,13);L(0.62,0.8,14);A.car(0.5,0.95,true);return 36
elseif aO>=2 and t%5==2 then
for f=2,0,-1 do aP(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end
L(0.36,0.84,10);L(0.74,0.86,11);return 30
elseif t%5==3 then
L(0.84,0.72,15);aP(0.16,0.2,0.5,0.42,13,11,t%2==0 and'u'or'v',3);cE(0.14,0.72,0.56,0.9,7);return 30
elseif t%5==4 then
aP(0.52,0.5,0.34,0.32,9,9,'u',2);aP(0.14,0.16,0.34,0.34,10,9,'v',1);L(0.8,0.26,14);L(0.24,0.78,12);return 28
end
L(0.18,0.8,13);aP(0.28,0.24,0.5,0.4,12,11,'u',3);ci(0.1,0.12,0.92,0.92);return 28
end
local function dR(t,eI)
local N={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,p in ipairs(N)do if not(eI and(f+t)%2==0 or A.lod>0 and f%3==2)then L(p[1],p[2],15+(t*7+f*5)%7,(t+f*3)%5<3)end end
return 26
end
local function dn(t)local h=t%3
if h==0 then cE(0.1,0.1,0.9,0.9,9)elseif h==1 then local k={};for f=0,9 do local r=0.1+f*0.09;local o,v=0.1,0.9;if f%2==1 then o,v=v,o end;for x,H in ipairs({o,r,0,v,r,0})do k[#k+1]=H end end;X(k)else for f=0,2 do for n=0,2 do if(f+n)%2==0 then aC(0.22+f*0.28,0.22+n*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function cY(t)local function cr(G,aB,O,ao,l,ea)local k,K={G,aB,0},{}for f=0,l do local n=f/l;local as=f%2==0 and 15-(t+f)%3*3 or 5+(t+f)%4*2;for x,H in ipairs({G+(O-G)*n,aB+(ao-aB)*n,as})do k[#k+1]=H end end
for x,H in ipairs({O,ao,0,G,aB,0})do k[#k+1]=H end
X(k)if ea then local o,v,p,y={ae(G,aB,0)},{ae(O,ao,0)},{ae(O,ao,8)},{ae(G,aB,8)};A.hatch(o[1],o[2],v[1],v[2],p[1],p[2],y[1],y[2],3)end
cH(k)end
for f=0,3 do local g,e=ae(0.2+f*0.2,0.84+(f%2)*0.06,0);A.path({g-4,e,g-1,e-4,g+3,e-3,g+5,e,g-4,e})end
cr(0.2,0.66,0.72,0.66,4);cr(0.72,0.66,0.72,0.2,3,true)X({0.3,0.3,0,0.6,0.5,16});cr(0.2,0.2,0.2,0.62,3);cr(0.2,0.2,0.72,0.2,4)return 24
end
local function c2(t)for f=0,3 do local g,e=ae(0.25+(f*37+t*13)%50/100,0.25+(f*23+t*29)%55/100,0);A.path({g-4,e-4,g-1,e,g-1,e-6,g,e,g+3,e-5})end;return 6 end
local function eM(t)for f=0,2 do local g,e=ae(0.3+f*0.2,0.7-f*0.22+(t+f)%3*0.1,0);A.path({g-12,e,g-7,e-2,g-2,e,g+3,e-2,g+8,e})end;return 2 end
local function eP()X({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});X({0.3,0.3,55,0.3,0.3,34})
ak(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do X({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
X({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});X({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local g,e=ae(0.46,0.86,0);A.path({g-9,e,g-3,e-5,g+3,e-5,g+9,e,g-9,e});return 60
end
local function ex(h)local dC=h and a.Home and a.Home.shape and a.Home.shape(h)or{2}local j,H=#dC,0
for x,l in ipairs(dC)do H=F(H,l)end
local y=0.16+H*0.11
local cO=4+j*9
local G=0.5-y/2
if h and a.Market and not a.Market.hasYard(h)then an(0.18,0.2,0.8,0.56,36,4,7);L(0.4,0.8,12)
return 40 end
L(0.88,0.78,14);a2(G,0.24,G+y,0.62,cO,10);ak(G,0.24,G+y,0.62,0,cO,{nl=_(8,H+1),fl=j,wh=5});cE(0.16,0.74,0.6,0.9,7)return cO+14
end
ay.KIND=U
local function ej(c,k,i,d)local t=aj(c*43+i,841,1000)local aO=k.class or 1
if d.t=='obj'then local j=U[d.k];local h=20;if not d.open then a6()end;if j then h=j(t,a.year,aO,not d.open)end;return h end
if d.t=='own'then
local n=d.o
if n.w and n.k=='raze'then X({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});X({0.4,0.26,47,0.4,0.26,26});return F(52,cY(t))end
if n.w then return eP()end
if n.k=='m'then local f=tonumber(n.s)or n.s;if f=='homes'or f=='social'then an(0.12,0.5,0.86,0.74,26,3,8);an(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(U[f]or U[20])(t,a.year,aO)end
if n.k=='firm'then
for x,j in ipairs(a.Biz.firms)do if j.id==n.f then local f=not a.Biz.retail(j)and 13 or j.fmt==1 and 21 or 19;return U[f](t,a.year,aO,j.cond<=0 or j.conserved)end end
return c2(t)elseif n.k=='shop'then A.smoke(0.8,0.3,40,7);aC(0.8,0.3,3,2,0,40);bs(0.1,0.16,0.4,0.84,13,9,'v');ak(0.1,0.16,0.4,0.84,0,13,{nl=2});bs(0.42,0.4,0.72,0.84,13,9,'v');ak(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif n.k=='store'then bs(0.1,0.16,0.88,0.7,15,10,'u',4);X({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});ak(0.1,0.16,0.88,0.7,0,15,{});A.car(0.5,0.88,true);return 30
elseif n.k=='block'then local l=#n.g;an(0.14,0.2,0.84,0.6,l*10+4,l,7,3);if math.abs(n.g[1][1])>=2 and math.abs(n.g[1][1])<=4 then df(0.2,0.78,0.6,9)end;A.car(0.5,0.92,true);return l*10+8
elseif n.k=='rent'then an(0.14,0.2,0.84,0.6,38,4,8,3);L(0.4,0.86,12);return 42
elseif n.k=='home'then
return ex(a.Works.homeAt(c,i))end
local g,e=ae(0.5,0.78,0);A.path({g,e,g,e-12,g-9,e-12,g-9,e-20,g+9,e-20,g+9,e-12,g,e-12});A.mark({g-9,e-20,g+9,e-20,g+9,e-12,g-9,e-12})ci(0.08,0.08,0.93,0.93)if n.b=='house'then return dl(t,4,aO,a.year)elseif n.b=='wood'then return dR(t)elseif n.b=='ruin'then return cY(t)elseif n.b=='field'then return dn(t)
elseif n.b=='bld'and U[n.bk]then a6();return U[n.bk](t,a.year,aO,true)or 20 end
return 20
end
if U[d.t]then return U[d.t](t,a.year,aO)end
if d.t=='wood'then return dR(t)elseif d.t=='field'then return dn(t)elseif d.t=='ruin'then return cY(t)elseif d.t=='house'then return dl(t,d.c or 5,aO,a.year)end
return c2(t)end
local function ez(c,k,y,i,Z)local t=aj(c*53+y*400+(i+9)*20+Z+9,843,1000)if y==3 and Z-i>=6 or y~=3 and(k.class or 1)<=2 and k.river and Z-i>=8 then return eM(t)end
if t%3==0 then c2(t)end
end
local dW={[3]=1,[6]=1,hall=1}local function d5(c,k,y,ac)
A.begin(0,cA,479,cc,aK,a_,cu,cv)local bz={}for aF=18,-8,-1 do
for i=F(-5,aF-11),_(11,aF+5)do
local Z=aF-i
local g,e=cu+(i-Z)*aK,cv+(i+Z+1)*a_
if g>-aK and g<480+aK and e>cA-a_ and e<cc+a_+30 then
A.at(i,Z)if i>=0 and i<aG and Z>=0 and Z<aG then
local l=(y-1)*aG*aG+Z*aG+i+1
bz[Z*aG+i+1]=ej(c,k,l,ac[l])or 10
X({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(A.lod>1 and(i+Z)%2==0)then ez(c,k,y,i,Z)end
end
end
end
A.at(0,0)if not k.ghost then
for f=0,3 do A.car(0.6+(c*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for x,o in ipairs({2.96,3.04})do X({o,6,0,o,11,0});X({o,0,0,o,-6,0});X({6,o,0,11,o,0});X({0,o,0,-6,o,0})end
end
return A.tidy(),bz
end
function ay.draw(c,y,ac)local p=ay.cache
if not p or p.plan~=ac or p.d~=y or p.cid~=c then
local k=C.Cities()[c]
local R,bz
for et=0,3 do A.lod=et;R,bz=d5(c,k,y,ac);if#R<=800 then break end end
A.lod=0
p={plan=ac,d=y,cid=c,out=R,tall=bz}ay.cache=p
end
A.show(p.out)return p
end
function ay.spot(l)local i,Z=(l-1)%aG,I((l-1)/aG);return cu+(i-Z)*aK,cv+(i+Z+1)*a_ end
function ay.touch(g,e)local bz=ay.cache and ay.cache.tall or{}for aF=2*aG-2,0,-1 do
for i=F(0,aF-aG+1),_(aG-1,aF)do
local l=(aF-i)*aG+i+1
local aQ,dk=ay.spot(l)local bq=math.abs(g-aQ)if bq<=aK and e<=dk+a_*(1-bq/aK)and e>=dk-F((bz[l]or 0)*(bq<aK*0.62 and 1 or 0),a_*(1-bq/aK))then return l end
end
end
end
function ay.pick(l)local g,e=ay.spot(l)local h=ay.cache and ay.cache.tall[l]or 20
a.g:polyline({g-aK+3,e,g,e-a_+3,g+aK-3,e})for n=0,3 do a.g:polyline({g-aK+1+n,e,g,e+a_-1-n,g+aK-1-n,e})end
local bK=F(cA+24,e-h-4)local q,cL={},false
for f=0,16 do
local H=f<=7 and f or I((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then H=F(0,H)end
local o,v=g-H,g+H
if cL then o,v=v,o end;cL=not cL
q[#q+1]=o;q[#q+1]=bK-f;q[#q+1]=v;q[#q+1]=bK-f
end
a.cut(g-9,bK-18,19,13);a.g:polyline(q);a.cut(g-2,bK-12,5,5)end
function ay.label(l,t,S)
local g,e=ay.spot(l)local H=15+I(utf8.len(t)*9.6)local cl,bI=aH(g-I(H/2),2,478-H),e+a_-15
if bI+20>cc then bI=cc-20 end
a.cut(cl,bI,H,19);a.box(cl,bI,H,19)if S then a.ink(cl,bI,4,19)end
a.text(cl+(S and 5 or 2),bI,t,H-(S and 6 or 4),16,true)end
function ay.named(d,br)return dW[d.t=='obj'and d.k or d.t]and br end
E.reg('townart',{reset=function()ay.cache=nil end})
end
do
local a=E.V
local I,_,F,T,aH=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local b,aj=a.L,a.roll
local C,P,Q,m=a.World,a.Civic,a.Items,a.Town
local function W(r)return b(r[1],r[2])end
local function aE()return a.elapsed or 0 end
local function aW(l)return-I(-l)end
local function aR(l)return a.Scene.dice(l)end
local u={gone={},job=nil,dir=nil}a.Works=u
local function a3(c)return a.Politics.mayorCid==c end
local function S(c)local s=m.own[c];if not s then s={};m.own[c]=s end;return s end
function u.wage(c)return aH(T((P.meanWeeklyWage(C.Cities()[c])or 30)*0.75),14,50)end
local cx={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}u.MAN=cx
function u.razeMan(d)local f=d.t=='obj'and d.k or d.t=='own'and(d.o.k=='m'and(tonumber(d.o.s)or d.o.s)or d.o.k=='lot'and(d.o.bk or d.o.b)or d.o.k)or d.t
if f=='house'then return 8+I((d.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[f]or F(4,aW((cx[f]or 16)/2))
end
function u.buildMat(c,aA)return T(aA*u.wage(c)*0.4)end
function u.razeMat(c,aA)return T(aA*u.wage(c)*0.1)end
function u.usual(c,w)return T(w.mw*u.wage(c)*1.25+w.mat)end
function u.plan(c,i,o,J,a5)local d=m.plan(c)[i]
local ct=u.wage(c)local w={cid=c,i=i,a=o,key=J,pay=a5,mw=0,mat=0}if o=='raze'or o=='move'then
local aA=u.razeMan(d)if o=='raze'then w.mw,w.mat=aA,u.razeMat(c,aA)else w.mat=T(aA*ct*1.35);w.rmw=aA end
if d.t=='house'and a5=='city'then w.mat=w.mat+u.comp(c,i)end
end
if o=='build'or o=='move'then
local aA
if a5=='city'then aA=cx[tonumber(J)or J]or 20;w.mat=w.mat+u.buildMat(c,aA)if o=='build'then local s=u.razeMan(d);aA=aA+s;if d.t=='house'then w.mat=w.mat+u.comp(c,i)end end
else
local p=m.buildCost(c,J,m.firmNear(c,i))
aA=F(4,T(p*0.52/ct));w.mat=T(p*0.35)end
w.mw=w.mw+aA
end
if o=='go'then w.mw=F(1,aW(d.o.mw or 1));w.mat=0 end
return w
end
function u.comp(c,i)return T((m.landPrice(c,i)or 60)*0.6)end
local dV={{{false,'The Dawn crew'},{false,'Kuzin brothers'},{false,'Good Luck & Co'},{false,'Uncle Pasha\'s crew'},{false,'Two with a crowbar and one more'}},
{{false,'Lindberg Builders'},{false,'Plumb Line Ltd'},{false,'Gordeyev Builders'},{false,'Brick Office'},{false,'Weber\'s men'}},{{false,'Monolith Trust'},{false,'Colossus Company'},{false,'House of Van Dyck'},{false,'Progress Society'},{false,'Orlov Engineers'}},
}function u.offers(w)local R,ct,v={},u.wage(w.cid),I(aE()/14)local t=w.cid*1000+w.i
for f=1,3 do
local function s(n,l)return aj(t+f*7,v*5+861+n,l)end
local l=f==1 and 1+s(1,3)or f==2 and 4+s(1,3)or 9+s(1,5)l=_(l,F(f+1,aW(w.mw/(f==3 and 1.2 or 2))))
local dP=F(1,aW(w.mw/l))local eu=f==1 and 7+s(2,8)or f==2 and 20+s(2,10)or 38+s(2,17)local ag=T(l*dP*ct*(f==1 and 0.9 or f==3 and 1.15 or 1)*(1+eu/100)+w.mat)R[f]={name=dV[f][s(3,5)],n=l,weeks=dP,price=ag,first=aW(ag*0.4),k=f,
late=f==1 and 48+s(4,17)or f==2 and 22+s(4,13)or 5+s(4,8),scam=f==1 and 1+s(5,2)or f==2 and 1 or 0,early=f==1 and 0 or f==2 and 8+s(6,7)or 32+s(6,16)}end
return R
end
local function b1(d,c)if d.py=='c'then local x,eJ=a.Politics.ensureCityGov(c);return eJ end
local j=u.firm(d.f)
return a.person.cash+(j and F(0,j.cash)or 0)end
local function a5(d,c,l)if d.py=='c'then a.Politics.treasury[c]=a.Politics.treasury[c]-l
else local j=u.firm(d.f);if j then a.Biz.payFrom(j,l)else a.person.cash=a.person.cash-l end end
end
function u.firm(aJ)for l,j in ipairs(a.Biz and a.Biz.firms or{})do if j.id==aJ then return j,l end end end
function u.away(j)local l=0
for x,d in pairs(m.own[j.cid]or{})do if d.w and d.cw and d.cw.f==j.id then l=l+d.cw.n end end
if j.b and j.b.cw then l=l+j.b.cw.n end
return _(l,j.workers or 0)end
function u.hands(c)local dg,aL
for x,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==c and not j.illegal and j.cond>0 then local l=(j.workers or 0)-u.away(j);if l>(aL or 0)then dg,aL=j,l end end
end
return dg,aL or 0
end
local c9=0.75
function u.crewWeeks(aA,l)return F(1,aW(aA/(l*c9)))end
function u.crew(c,i,y)local d=S(c)[i]
if not d or not d.cw then return false end
local j=u.firm(d.cw.f)if not j or y>0 and(j.workers or 0)-u.away(j)<1 then return false,b(false,'There are no free workers.')end
if d.cw.n+y<0 then return false end
return E.tx(function()d.cw.n=d.cw.n+y;if d.cw.n>0 then d.w=u.crewWeeks(d.mw,d.cw.n)end;return true end)
end
function u.gains(c,f)local l=0
for x,d in pairs(m.own[c]or{})do if d.k=='m'and not d.w and d.s==tostring(f)then l=l+1 end end
local D=C.Cities()[c].services[f]return l,l*(D and not D.built and F(1,T(D.count/5))or 1)end
function u.loss(c,f)local k=C.Cities()[c]
local D=k.services and k.services[f]local aS,a7,cW=0,u.gains(c,f)for J,r in pairs(u.gone[c]or{})do if r and tonumber(J:match('^(%d+):'))==f then aS=aS+1 end end
local a1=D and not D.built and(aS>0 and m.plan(c).shown[f]or _(5,D.count))or 0
return aS>0 and aH((aS-a7)/F(1,a1),0,1)or 0,aS,a7,a1,cW
end
function u.lacks(c,f)return u.loss(c,f)>=1 end
local c7={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function u.anger(c,i,d8)local d=m.plan(c)[i]local k=C.Cities()[c]local f=d.t=='obj'and d.k or d.t=='own'and d.o.k=='m'and(tonumber(d.o.s)or d.o.s)or d.t
if d.t=='house'then return 3+I((d.c or 5)*0.7)end
if f=='park'or f=='sq'then return 5+(k.class or 1)elseif f=='church'then return 14 elseif f=='homes'or f=='flat'or f=='social'then return 9 end
local o=c7[f]if not o then return d.t=='obj'and P.private(f)and 10 or 0 end
if d.t=='obj'and not d.open then return 1 end
local x,aS,a7,a1=u.loss(c,f)local a8=a1-aS+a7-1
if d.t=='own'and a1==0 then a8=a7-1 end
local l=a8>=F(1,a1)and 1 or a8>=1 and F(2,T(o[1]/(a8+1)))or o[1]
return d8 and F(1,T(l*0.6))or l
end
function u.mood(c)local l=0
for f,o in pairs(c7)do local t=u.loss(c,f);if t>0 then l=l-o[2]*t end end
return l
end
function u.social(c,i)local y=C.Cities()[c].d
local dw=F(1,y.pop)return 2+T(y.poor/dw*22),T((y.rich+y.middle*0.25)/dw*(i<=36 and 26 or 12))
end
function u.can(c,i,o)local d=m.plan(c)[i]if not a3(c)then return false end
if d.t=='obj'then
if P.private(d.k)then if a.Power.dirty()and o~='close'and o~='move'then return true end;return false,b(false,'It is a private business. The town cannot pull it down.')end
if d.k>=5 and d.k<=8 or d.k==14 then return false,b(false,'Stations and the airfield belong to the country, not the town.')end
return true
end
if o=='raze'and d.t=='house'then
local x,x,cD=a.Politics.ensureCityGov(c)
if(d.c or 5)>2 and cD<50 then return false,b(false,'The council protects sound houses while approval is below 50%.')end
return true
end
if d.t=='own'then return d.o.k=='m'and not d.o.w end
return o=='raze'and(d.t=='park'or d.t=='church'or d.t=='ruin'or d.t=='wood'or d.t=='field')
end
local function bX(d)return d.t=='obj'and d.k..':'..d.u or(d.t=='park'or d.t=='church')and d.t..':1'or nil end
local function b7(c,J,r)u.gone[c]=u.gone[c]or{};u.gone[c][J]=r;if not next(u.gone[c])then u.gone[c]=nil end end
function u.drop(c,d)local f=bX(d);if f then b7(c,f,'x')end end
function u.close(c,i)local aa,K=u.can(c,i,'close');if not aa then return false,K end
local d=m.plan(c)[i]if d.t~='obj'then return false end
local J=bX(d)local aM=(u.gone[c]or{})[J]if not aM and not d.open then return false,b(false,'It is already closed for lack of money.')end
if aM and m.grade(c,d.k,d.u)<=1 then return false,b(false,'The building has fallen apart. It can only be pulled down.')end
local l=u.anger(c,i,true)return E.tx(function()if aM then b7(c,J,nil);a.Politics.changeApproval(c,2)else b7(c,J,aE());a.Politics.changeApproval(c,-l)end
P.refresh();m.touch()a.log(b(false,'Mayor'),P.placeName(d.k)..(aM and b(false,': open again.')or b(false,': closed, approval -')..l..'%.'))return true
end)end
function u.start(w,af)local c,i=w.cid,w.i
local d=m.plan(c)[i]local s
local p=S(c)[i]local aI=w.pay=='city'local j=not aI and(w.key=='shop'or w.key=='store')and m.firmNear(c,i)or nil
local bF=0
if w.a=='raze'then
if aI then local aa,K=u.can(c,i,'raze');if not aa then return false,K end;bF=(d.t=='ruin'or d.t=='wood'or d.t=='field')and 0 or u.anger(c,i)end
s={k='raze',to=aI and'clear'or'lot',c=p and p.c or nil,b=p and p.b or nil,bk=p and p.bk or nil}elseif w.a=='build'then
if aI then s={k='m',s=w.key};if d.t=='house'then bF=u.anger(c,i)end else s={k=w.key,f=j and j.id or nil,c=(p and p.c or 0)+u.usual(c,w)}end
elseif w.a=='move'then
local aa,K=u.can(c,i,'move');if not aa then return false,K end
local Z=m.site(c)if not Z then return false,b(false,'There is no free land left in the town.')end
s={k='m',s=w.key,mv=i,rw=w.rmw}
i=Z
else s=p end
if not s then return false end
local bK=aI and'c'or nil
local bR={py=s.py or bK,f=s.f or j and j.id}local bp=af.crew and w.mat or af.first
if b1(bR,c)<bp then return false,(bR.py=='c'and b(false,'The treasury has ')..a.dollars(b1(bR,c))..b(false,', you need ')or b(false,'You need '))..a.dollars(bp)..'.'end
local cN
if af.crew then
local aL
cN,aL=u.hands(c)if aI or not cN or af.crew>aL then return false,b(false,'There are no free workers.')end
end
return E.tx(function()a5(bR,c,bp)s.py=bR.py
s.mw=w.mw;s.st=nil
if af.crew then s.cw={f=cN.id,n=af.crew};s.ct=nil;s.w=u.crewWeeks(w.mw,af.crew)
else
local bj=af.price-af.first
s.cw=nil;s.w=af.weeks
s.ct={n=W(af.name),p=af.n,r=bj,q=aW(bj/af.weeks),d=af.late,s=af.scam,e=af.early,t=af.weeks}end
if w.a=='raze'then
local J=bX(d)if J then b7(c,J,'x')end
if not aI and d.t=='own'then
local n=d.o
if n.k=='home'then local h=u.homeAt(c,i);if h then Q.removeProp(c,h)end
elseif n.k=='shop'then local V=u.firm(n.f);if V then a.Plant.rooms(V);V.ext=F(0,(V.ext or 1)-1);a.Plant.shrink(V);s.b=nil end end
end
end
S(c)[i]=s
if bF>0 then a.Politics.changeApproval(c,-bF)end
if aI and d.t=='obj'and P.private(d.k)then a.Mayor.susp=_(100,a.Mayor.susp+14)end
m.touch();P.refresh()local ar=s.k=='raze'and b(false,'demolition')or s.mv and b(false,'moving: ')..a.lower(m.ownName(s))or m.ownName(s)a.log(aI and b(false,'Mayor')or b(false,'Building'),b(false,'Started: ')..ar..', '..(s.ct and s.ct.n or b(false,'own workers'))..b(false,', weeks: ')..s.w..(bF>0 and b(false,'. Approval -')..bF..'%'or'')..'.')
m.sel=i;m.d=I((i-1)/36)+1
return true
end)end
function u.homeAt(c,i)local aL,l={},0
for x,h in ipairs(Q.props(c))do if h.at==i then return h elseif not(h.at and S(c)[h.at]and S(c)[h.at].k=='home')then aL[#aL+1]=h end end
for Z=1,i do local g=S(c)[Z];if g and g.k=='home'and not g.w then local bt;for x,h in ipairs(Q.props(c))do if h.at==Z then bt=true end end;if not bt then l=l+1 end end end
return aL[l]end
function u.tick(c,d,av)if not d.mw then d.w=d.w-1;return d.w<=0 end
local dQ=d.k=='raze'and b(false,'Demolition')or m.ownName(d)local function co(t,eG)a.log(b(false,'Building'),dQ..': '..t);if eG and av and not av.stopReason then av.stopReason=dQ..': '..t end end
if d.cw then
local j=u.firm(d.cw.f)local l=j and _(d.cw.n,j.workers or 0)or 0
d.cw.n=l
if l<=0 then return false end
d.mw=F(0,d.mw-l*c9)if d.mw<=0 then return true end
d.w=u.crewWeeks(d.mw,l)return false
end
local p=d.ct
if not p then return false end
if not p.g then
p.g=1
if aR(1000)<=p.s*10 then
co(p.n..b(false,' vanished with the advance. Find somebody else.'),true)d.ct,d.st=nil,1
return false
end
end
local ch=_(p.q,p.r)if ch>0 then
if b1(d,c)<ch then
if not p.w then p.w=1;co(b(false,'there is nothing to pay with, the work has stopped.'),true)end
return false
end
p.w=nil;a5(d,c,ch);p.r=p.r-ch
end
d.mw=F(0,d.mw-p.p)if d.mw>0 then
if not p.l and d.mw<=p.p and aR(100)<=p.e then
if p.r>0 then a5(d,c,_(p.r,F(0,b1(d,c))))end
co(p.n..b(false,': finished a week early.'))
return true
end
d.w=F(1,aW(d.mw/p.p))return false
end
if not p.l and aR(100)<=p.d then
p.l=1
local l=aR(F(1,aW(p.t/2)))d.mw=l*p.p;d.w=l
co(p.n..b(false,' are late. More weeks: ')..l..'.',true)return false
end
return true
end
function u.cleared(c,i,d)
if d.b=='wood'and d.to=='lot'then a.person.cash=a.person.cash+6 end
S(c)[i]=d.to=='clear'and{k='clear'}or{k='lot',c=d.c}end
function u.moved(c,d)local i=d.mv
local bh=m.plan(c)[i]local J=bh and bX(bh)if J then b7(c,J,'x')end
local l=F(4,_(8,d.rw or 8))
S(c)[i]={k='raze',to='clear',py='c',mw=d.rw or 8,w=aW((d.rw or 8)/l),ct={n=b(false,'The same builders'),p=l,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}d.mv,d.rw=nil,nil
end
local function d7(k,y)local c=k.id
if k.ghost or not c then return end
local aV,bx,aX=0,0,0
local ck={}for J,r in pairs(u.gone[c]or{})do local f=tonumber(J:match('^(%d+):'));if f then if not P.private(f)then ck[f]=true end elseif J=='park:1'and r then aX=aX-1 end end
for x,d in pairs(m.own[c]or{})do
if d.k=='m'and not d.w then
local f=tonumber(d.s)
if f and not P.private(f)then ck[f]=true elseif d.s=='park'then aX=aX+1 end
end
end
for f in pairs(ck)do
local bk,aS,a7,a1,cW=u.loss(c,f)if a7>0 and not k.services[f]then P.newService(k,f)end
local D=k.services[f]if D then
if D.built then P.setOpen(k,f,a7)else P.setOpen(k,f,(aS>=a1 and 0 or aW(D.open*(1-aS/a1)))+cW)end
end
local b0=F(0,a7-aS)if f==3 then aV=aV+b0*(a1==0 and 3 or 1)-bk*4 elseif f==22 then aV=aV+b0-bk
elseif f==4 or f==11 then bx=bx+b0-bk*(f==4 and 3 or 2)elseif f==15 then aV=aV-bk;bx=bx-bk*2
elseif f==16 then aX=aX+b0-bk*3;aV=aV-bk
elseif f==17 or f==18 then aX=aX+b0-bk*(f==17 and 4 or 3)end
end
for J,be in pairs(m.fix[c]or{})do
if aE()-be<360 then
local f=tonumber(J:match('^%d+'))if f==3 or f==22 then aV=aV+0.5 elseif f==4 or f==11 then bx=bx+0.5 elseif f>=15 and f<=18 then aX=aX+0.5 end
end
end
if next(ck)then m.touch()end
local function M(j,l)if l~=0 then y[j]=aH((y[j]or 5)+I(_(3,l)+0.5),0,10)end end
M('care',aV);M('safe',bx);M('clean',aX)end
function u.tender(w)u.job=w;a.err=nil;a.screen='tender'end
local function dI(w)
if w.a=='sec'then return b(false,'Extension')end
local d=m.plan(w.cid)[w.i]if w.a=='build'then return b(false,'Build: ')..(w.pay=='city'and W(m.MKEY[w.key][2])or({shop=b(false,'workshop'),store=b(false,'warehouse'),home=b(false,'house'),rent=b(false,'tenement')})[w.key]or a.Block.label(w.key))end
if w.a=='move'then return b(false,'Move: ')..m.nameOf(w.cid,w.i)end
if w.a=='go'then return b(false,'Finish what was begun')end
if d.t=='own'and d.o.k=='lot'and d.o.b and d.o.b~='wood'then return(d.o.b=='house'and b(false,'Pull down: ')or b(false,'Clear: '))..a.lower(W(m.LAND[d.o.b]))end
return(d.t=='own'and d.o.b=='wood'or d.t=='wood')and b(false,'Fell the grove')or b(false,'Pull down: ')..m.nameOf(w.cid,w.i)end
local function ei()local w=u.job
if not w then a.screen='town';return end
local c=w.cid
local aI=w.pay=='city'
local dz=S(c)[w.i]local ew=b1({py=aI and'c'or nil,f=w.fid or dz and dz.f or(w.key=='shop'or w.key=='store')and(m.firmNear(c,w.i)or{}).id or nil},c)a.header(dI(w),(aI and b(false,'treasury ')or b(false,'you have '))..a.dollars(ew)..b(false,' · a worker gets ')..a.dollars(u.wage(c))..b(false,'/wk'))
local function bf(af)if w.a=='sec'then
local aa,K=a.Plant.begin(w,af)if aa then u.job=nil;a.screen='plant'else a.err=K or b(false,'Not now.')end
return
end
local aa,K=u.start(w,af)if aa then u.job=nil;a.screen='town';m.cid=c;m.mode=nil else a.err=K or b(false,'Not now.')end
end
local e=74
local b4=(w.a=='raze'or w.a=='build'and m.plan(c)[w.i].t=='house')and aI and u.anger(c,w.i)or 0
local aD=(m.plan(c)[w.i]or{}).t
if aD=='ruin'or aD=='wood'or aD=='field'then b4=0 end
for x,j in ipairs(u.offers(w))do
a.card(8,e,464,130)a.bold(18,e+7,W(j.name),440,20)a.text(18,e+35,b(false,'people ')..j.n..b(false,' · weeks ')..j.weeks..b(false,' · total ')..a.dollars(j.price),440,19)a.text(18,e+61,b(false,'may be late: ')..j.late..'%'..(j.early>0 and j.weeks>1 and b(false,' · early: ')..j.early..'%'or''),440,17)
a.text(18,e+85,j.scam>0 and b(false,'may vanish')or b(false,'never let down'),270,17)a.text(18,e+106,j.scam>0 and b(false,'with the advance: ')..j.scam..'%'or b(false,'anybody'),270,17)a.btn(266,e+82,198,42,b(false,'Advance ')..a.dollars(j.first),function()
a.confirm(dI(w)..'?',W(j.name)..b(false,': advance ')..a.dollars(j.first)..b(false,' now, the rest ')..a.dollars(j.price-j.first)..b(false,' in weekly parts.')..(b4>0 and b(false,' Approval -')..b4..'%.'or''),function()bf(j)end,b(false,'Hire'))
end)e=e+136
end
if not aI then
local j,aL=u.hands(c)a.bold(16,e+4,b(false,'With your own workers'),448,19)if j then
a.text(16,e+30,j.name..b(false,': free ')..aL..b(false,' · materials ')..a.dollars(w.mat),448,17)
local g=8
for x,l in ipairs({1,3,6})do
if l==1 or l<=aL then
a.btn(g,e+54,150,50,l..b(false,' ppl · ')..u.crewWeeks(w.mw,l)..b(false,' wk'),function()bf({crew=l})end)g=g+157
end
end
a.wrap(b(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),e+112,444,20,3)
else a.wrap(b(false,'You need a business in this town with workers to spare.'),e+30,444,21,2)end
else
a.wrap((b4>0 and b(false,'People will be angry: approval -')..b4..'%. 'or'')
..(w.a=='move'and b(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or w.key=='social'and(function()local o,v=u.social(c,w.i);return b(false,'When it is finished, the poor add +')..o..b(false,'%, the well-off neighbours take -')..v..'%.'end)()
or b(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),e+6,444,22,5)end
a.bottom(a.go(w.a=='sec'and'plant'or'town'))
end
local function ef()local c,i=m.cid or C.S(a.hero),m.sel
if not c or not i or not a3(c)then a.screen='town';return end
local d=m.plan(c)[i]local ai=m.nameOf(c,i)local x,a9,cD=a.Politics.ensureCityGov(c)a.header(ai,b(false,'treasury ')..a.dollars(a9)..b(false,' · approval ')..cD..'%')
local e=76
local function b_(bu,c_,aY)a.card(8,e,464,92,aY)a.bold(18,e+8,bu,436,21)a.wrap(c_,e+37,436,22,2)e=e+100
end
local function aZ(aY)return function()local aa,K=aY();if not aa then a.err=K or b(false,'Not now.')end end end
local aa,eN=u.can(c,i,'raze')
if not aa then a.wrap(eN or b(false,'The town can do nothing with this plot.'),84,444,25);a.bottom(a.go('town'));return end
local o=u.anger(c,i)local cU=d.t=='ruin'or d.t=='wood'or d.t=='field'local dy=u.plan(c,i,'raze',nil,'city')
local J=d.t=='obj'and tostring(d.k)or d.t=='own'and d.o.s or d.t
local aM=d.t=='obj'and u.gone[c]and u.gone[c][bX(d)]local cZ=d.t=='obj'and P.private(d.k)if m.MKEY[J]and not cZ then
local du=u.plan(c,i,'move',J,'city')b_(b(false,'Move · about ')..a.dollars(u.usual(c,du)),b(false,'build a new one on free land, then pull this down; nobody is hurt'),function()u.tender(du)end)
end
if d.t=='obj'and not cZ then
local D=m.grade(c,d.k,d.u)if d.open and D<9 then b_(b(false,'Repair · ')..a.dollars(m.fixCost(c,d.k,D)),b(false,'condition ')..D..b(false,'/10, will rise by 4; approval +2%'),aZ(function()return m.repair(c,d.k,d.u)end))end
if aM then b_(b(false,'Open again'),b(false,'condition ')..D..b(false,'/10, approval +2%; the service will cost money again'),aZ(function()return u.close(c,i)end))elseif d.open then b_(b(false,'Close · approval -')..u.anger(c,i,true)..'%',b(false,'free and saves the budget, but the building decays and falls apart in about two years'),aZ(function()return u.close(c,i)end))end
end
local eH=cU and b(false,'nobody minds')or b(false,'approval -')..o..'%'local d3=cZ and b(false,'; the owner will complain, auditors may notice')or d.t=='obj'and o>=5 and b(false,'; the town has no other')or d.t=='house'and b(false,'; the price includes paying off the tenants')or''
b_(b(false,'Pull down · about ')..a.dollars(u.usual(c,dy)),eH..d3,function()u.tender(dy)end)a.wrap(b(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),e+6,444,23,3)
a.bottom(a.go('town'))end
E.reg('works',{reset=function()u.gone,u.job={},nil end,city_mod=d7,extra=function()return{g=u.gone}end,setExtra=function(g)u.gone,u.job=g.g or{},nil;if next(u.gone)and#C.Cities()>0 then P.refresh();m.touch()end end,
screens={tender=ei,orders=ef},})
end
do
local a=E.V
local I,_,F,T,aH=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local b,aj=a.L,a.roll
local C,P,aN,Q,am=a.World,a.Civic,a.Hero,a.Items,a.Transit
local function W(r)return b(r[1],r[2])end
local function d_(D)return a.Town and a.Town.word(D)or''end
local Y={sold={},seen={}}a.Market=Y
local function aE()return a.elapsed or 0 end
local cd={{1,'cart',{false,'"Swift" bicycle'},1890,2100,22,1.5,1.1,0,0,10,15,{false,'light, needs no hay'}},{2,'cart',{false,'Farm cart'},0,1960,38,2.0,1.7,0,0,60,90,{false,'carries a lot, moves slowly'}},
{3,'cart',{false,'Sprung chaise'},0,1945,66,1.5,1.1,0,0,40,60,{false,'quick, made for travel'}},{4,'cart',{false,'Covered wagon'},0,1945,88,2.1,1.8,0,0,120,190,{false,'almost a house on wheels'}},
{5,'car',{false,'Forward T'},1910,1930,260,1.1,0.75,14,18,90,140,{false,'simple and tough'}},{6,'car',{false,'Fallow'},1928,1952,340,1.0,0.6,18,20,110,170,{false,'a family car'}},{7,'car',{false,'Volant Luxe'},1932,1960,620,0.9,0.5,24,24,120,190,{false,'fast and expensive'}},
{8,'car',{false,'Percheron lorry'},1924,1962,480,1.2,0.8,9,26,320,520,{false,'a lorry for business'}},{9,'car',{false,'Grasshopper motorcycle'},1920,2100,140,0.9,0.55,12,12,15,20,{false,'cheap and breezy'}},
{10,'car',{false,'Dawn'},1954,1986,420,0.9,0.45,15,24,120,200,{false,'a reliable town car'}},{11,'car',{false,'Boar off-roader'},1947,2100,560,0.8,0.6,4,28,170,260,{false,'not afraid of bad roads'}},
{12,'car',{false,'Pony'},1958,1992,250,1.0,0.55,20,16,70,110,{false,'tiny, but your own'}},{13,'car',{false,'Meridian'},1978,2100,720,0.8,0.35,16,30,140,230,{false,'made for long roads'}},{14,'car',{false,'Atlas truck'},1960,2100,900,1.0,0.6,8,36,650,1100,{false,'carries a whole workshop'}},
{15,'boat',{false,'Punt'},0,2100,30,2.2,2.2,0,0,40,60,{false,'for lakes and quiet shores'}},{16,'boat',{false,'Sailing boat'},0,2100,74,1.4,1.4,0,0,70,110,{false,'goes under sail'}},{17,'boat',{false,'Seagull launch'},1918,2100,280,0.8,0.8,0,0,90,140,{false,'the fastest on water'}},
}Y.CARS=cd
local dY={cart=2,car=6,boat=15}function am.spec(r)return cd[r.m or dY[r.kind]or 2]end
function am.name(r)local t=cd[r.m or 0]return t and W(t[3])or r.kind=='car'and b(false,'Automobile')or r.kind=='cart'and b(false,'Cart')or b(false,'Boat')
end
function am.hexHours(r,eo)local t=am.spec(r);return t[eo and 8 or 7]end
function am.tank(r)return F(1,am.spec(r)[10])end
function am.fixCost(r)local en=Q.ownedHome[C.S(a.hero)or 0]return F(4,T(am.spec(r)[6]*0.045*(a.Home.has(en,'garage')and 0.5 or 1)))
end
function am.value(r)return F(3,T(am.spec(r)[6]*(0.1+0.055*r.cond)))end
local function dh(y)return I(aE()/y)+(a.year or 0)*3 end
local dc={{false,'the pharmacist\'s widow'},{false,'a retired captain'},{false,'a garage at the edge of town'},{false,'a physics teacher'},{false,'the heirs'},{false,'a hill farmer'},{false,'a former cabman'},{false,'a dealer'}}
function Y.vehicles(c)local k=C.Cities()[c]if not k or k.ghost then return{}end
local v,R=dh(14),{}local ap={}local dF=false
for x,p in ipairs(k.cells)do for y=1,6 do local l=C.near(p,y);if l and C.W(l)~=nil then dF=true end end end
for x,t in ipairs(cd)do
if a.year>=t[4]and a.year<=t[5]+22 and(t[2]~='boat'or dF)then ap[#ap+1]=t end
end
local l=3+_(3,k.class)local cb={}for f=1,l do
local t=ap[aj(c*71+f,v+91,#ap)]if t and not cb[t[1]]then
cb[t[1]]=true
local a4=a.year<=t[5]and aj(c*73+f,v+92,3)==1 and(t[2]~='car'or k.class>=2)
local bU=a4 and 10 or 1+aj(c*79+f,v+93,8)local dA=a4 and 10 or _(9,bU+aj(c*83+f,v+94,3)-1)local bh=a.year>t[5]and 0.8 or 1
local ag=F(4,T(t[6]*(a4 and 1 or(0.16+0.065*dA))*bh*(88+aj(c*89+f,v+95,27))/100))local J=c..':'..v..':'..t[1]
if not Y.sold[J]then R[#R+1]={s=t,new=a4,cond=bU,said=dA,price=ag,key=J,who=dc[aj(c+f*7,v+96,#dc)]}end
end
end
return R
end
function Y.sharp(q)return aN.craftLevel(q,6)>=20 or aN.craftLevel(q,19)>=20 end
function Y.buyVehicle(d)
local q=a.person
if q.cash<d.price then return false,b(false,'You are short of ')..a.dollars(d.price-q.cash)..'.'end
return E.tx(function()q.cash=q.cash-d.price
Y.sold[d.key]=aE()local cq=1
for x,r in ipairs(am.vehicles)do cq=F(cq,r.id+1)end
am.vehicles[#am.vehicles+1]={id=cq,kind=d.s[2],hex=a.hero,cond=d.cond,fuel=d.s[2]=='car'and I(d.s[10]/(d.new and 1 or 3))or 0,m=d.s[1]}am.activeVid=cq;am.syncHere()a.log(b(false,'Purchase'),W(d.s[3])..', '..a.dollars(d.price)..'.')
if d.said>d.cond then a.err=b(false,'It turned out the condition is not ')..d.said..b(false,' but ')..d.cond..'/10.'end
return true
end)end
function Y.sellVehicle(r)local bW=am.value(r)return E.tx(function()a.person.cash=a.person.cash+bW
for f,V in ipairs(am.vehicles)do if V==r then table.remove(am.vehicles,f);break end end
am.activeVid=0;am.syncHere();C.updateRoutes()a.err=b(false,'Sold for ')..a.dollars(bW)..'.'return true
end)end
local function d6(g,e,t)
local at,cn=C.Art,a.oy
e=e+cn;a.oy=0
local aJ,f=t[1],t[2]local function bm(aQ,s)at.stroke({aQ-s,e,aQ-I(s*0.7),e-I(s*0.7),aQ,e-s,aQ+I(s*0.7),e-I(s*0.7),aQ+s,e,aQ+I(s*0.7),e+I(s*0.7),aQ,e+s,aQ-I(s*0.7),e+I(s*0.7),aQ-s,e});at.ink(aQ-1,e-1,3,3)end
if aJ==1 or aJ==9 then
bm(g+12,10);bm(g+46,10)at.stroke({g+12,e,g+22,e-16,g+40,e-16,g+28,e,g+12,e,g+22,e-16,g+20,e-20,g+26,e-20,g+22,e-16,g+28,e,g+40,e-16,g+46,e,g+39,e-22,g+45,e-24})if aJ==9 then at.ink(g+24,e-12,14,9);at.ink(g+18,e-22,18,4)end
elseif f=='cart'then
bm(g+14,9);bm(g+46,9)at.stroke({g+4,e-10,g+58,e-10,g+62,e-22,g+2,e-22,g+4,e-10,g+4,e-16,g+60,e-16})if aJ==4 then at.stroke({g+4,e-22,g+6,e-38,g+20,e-43,g+44,e-43,g+58,e-38,g+60,e-22,g+44,e-22,g+44,e-43,g+20,e-43,g+20,e-22})elseif aJ==3 then at.stroke({g+4,e-22,g+8,e-36,g+30,e-38,g+34,e-30,g+14,e-22})end
at.stroke({g+60,e-14,g+74,e-12})elseif f=='boat'then
at.stroke({g+2,e-8,g+70,e-8,g+60,e+4,g+12,e+4,g+2,e-8,g+12,e-4,g+66,e-4})if aJ==16 then at.stroke({g+34,e-8,g+34,e-44,g+60,e-12,g+34,e-12,g+34,e-40,g+14,e-12,g+34,e-12})elseif aJ==17 then at.stroke({g+24,e-8,g+28,e-20,g+46,e-20,g+50,e-8,g+37,e-8,g+37,e-20})end
at.stroke({g-2,e+8,g+8,e+6,g+18,e+8,g+28,e+6,g+38,e+8,g+48,e+6,g+58,e+8,g+70,e+6})elseif aJ==8 or aJ==14 then
bm(g+14,8);bm(g+58,8)at.stroke({g+2,e-5,g+2,e-30,g+42,e-30,g+42,e-5,g+2,e-5,g+2,e-22,g+42,e-22,g+42,e-14,g+2,e-14})at.stroke({g+44,e-5,g+44,e-28,g+58,e-28,g+63,e-16,g+72,e-14,g+72,e-5,g+44,e-5});at.stroke({g+48,e-17,g+48,e-24,g+56,e-24,g+59,e-17,g+48,e-17})
else
local bg=aJ==13 or aJ==10 or aJ==12
bm(g+15,8);bm(g+56,8)at.stroke({g+2,e-4,g+2,e-15,g+14,e-18,g+20,e-(bg and 29 or 33),g+(bg and 42 or 46),e-(bg and 29 or 33),g+(bg and 52 or 48),e-18,g+70,e-14,g+72,e-4,g+2,e-4,g+2,e-10,g+72,e-10})at.stroke({g+19,e-18,g+23,e-27,g+32,e-27,g+32,e-18,g+19,e-18});at.stroke({g+35,e-18,g+35,e-27,g+42,e-27,g+46,e-18,g+35,e-18})
end
a.oy=cn
end
local function eb()local c,q=C.S(a.hero),a.person
local k=c and C.Cities()[c]if not k or k.ghost then a.screen='map';return end
a.header(b(false,'Vehicle market'),b(false,'Wallet ')..a.dollars(q.cash)..b(false,' · offers change every two weeks'))
local N=Y.vehicles(c)if#N==0 then a.wrap(b(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local o,v=a.pager(632,#N,4)for f=o,v do
local d=N[f]
local t,e=d.s,70+(f-o)*138
local bt=d.new or Y.sharp(q)or Y.seen[d.key]a.card(8,e,464,132)d6(20,e+56,t)a.bold(108,e+8,W(t[3]),240,20)a.bold(352,e+8,a.dollars(d.price),112,20,true)a.text(108,e+34,d.new and b(false,'new, 10/10')or bt and(b(false,'checked: ')..d.cond..'/10')or(b(false,'the owner says ')..d.said..'/10'),250,17)
a.text(108,e+56,W(t[13])..(d.new and''or' · '..W(d.who)),356,16)a.text(18,e+80,b(false,'cargo +')..t[11]..b(false,' kg')..(t[10]>0 and b(false,' · tank ')..t[10]or''),216,16)a.text(18,e+102,b(false,'an hour: ')..I(5/t[8]+0.5)..b(false,' km on a road'),216,16)
if not bt then
a.btn(236,e+80,112,46,b(false,'Check $3'),function()if q.cash<3 then a.err=b(false,'You need $3.');return end
E.tx(function()q.cash=q.cash-3;Y.seen[d.key]=aE()end)a.err=d.cond<d.said and b(false,'The mechanic shook his head: really ')..d.cond..'/10.'or b(false,'The mechanic nodded: the owner is honest.')
end)end
a.btn(352,e+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..W(t[3])..'?',b(false,'Price ')..a.dollars(d.price)..b(false,', condition ')..(bt and d.cond or d.said)..'/10'..(bt and''or b(false,' by the owner\'s word'))..b(false,'. You have ')..a.dollars(q.cash)..'.',function()
local aa,K=Y.buyVehicle(d);if aa then a.open('transit',2)else a.err=K end
end,b(false,'Buy'))end)end
a.bottom(a.go('transit'))end
local ba={{{false,'Attic room'},0.30,1,false,{},1,{false,'a low ceiling and the best view in town'},{{1}}},
{{false,'Flat'},0.62,2,false,{},2,{false,'two rooms, the neighbours hear everything'},{{2}}},{{false,'Old cottage'},0.55,2,true,{garden=1},1,{false,'it creaks, but has an apple tree'},{{2},{1,1}}},
{{false,'House'},1.0,3,true,{},1,{false,'solid walls and a yard'},{{2,1},{3}}},{{false,'Large flat'},1.15,4,false,{books=1},3,{false,'tall windows, parquet, a library'},{{4}}},{{false,'House with a workshop'},1.3,4,true,{work=1},1,{false,'the former owner was a joiner'},{{4},{2,2},{3,1}}},
{{false,'Mansion'},2.6,8,true,{stove=1,books=1,garden=1},2,{false,'stucco, a garden and echoing halls'},{{4,4},{3,3,2}}},{{false,'Long barrack'},0.95,6,true,{},1,{false,'one floor, six doors in a row'},{{6}}},
{{false,'Long two-storey house'},2.4,10,true,{stove=1},2,{false,'two floors of five rooms, fit for an inn'},{{5,5}}},{{false,'Tenement house'},3.0,12,true,{pipes=1},3,{false,'twelve rooms, four floors and an eternal draught on the stairs'},{{3,3,3,3},{4,4,4}}},
{{false,'Tower house'},0.9,3,true,{},1,{false,'one room per floor: tea is upstairs'},{{1,1,1},{1,1,1,1}}},}Y.HOMES=ba
function Y.homeName(h)return h and h.tp and ba[h.tp]and W(ba[h.tp][1])or b(false,'Own house')end
function Y.hasYard(h)return not h.tp or ba[h.tp]==nil or ba[h.tp][4]end
function Y.homes(c)local k=C.Cities()[c]local cf=k and not k.ghost and Q.homePrice(k)if not cf then return{}end
local v,R,cb=dh(28),{},{}for f=1,3+_(3,k.class)do
local bL=aj(c*61+f,v+71,#ba)local dM=aj(c*71+f,v+74,#ba[bL][8])local h=ba[bL]if k.class>=h[6]and not cb[bL]then
cb[bL]=true
local bU=1+aj(c*67+f,v+72,9)local J='h'..c..':'..v..':'..bL
if not Y.sold[J]then
local cX=0
for x,n in ipairs(h[8][dM])do cX=cX+n end
R[#R+1]={tp=bL,h=h,shape=h[8][dM],rooms=cX,cond=bU,key=J,price=F(20,T(cf*h[2]*(0.34+0.07*bU)*(90+aj(c+f,v+73,21))/100))}end
end
end
table.sort(R,function(g,e)return g.price<e.price end)
return R
end
function Y.buyHome(c,d)local q,k=a.person,C.Cities()[c]if q.cash<d.price then return false,b(false,'You are short of ')..a.dollars(d.price-q.cash)..'.'end
return E.tx(function()q.cash=q.cash-d.price
local b2=T((P.monthlyRoomRent(k)or 40)*d.h[2])
local ah={}for f in pairs(d.h[5])do ah[f]=1 end
local a4={cond=d.cond,upkeep=F(4,T(b2*0.18)),tenant=false,rentRate=b2,tp=d.tp,f=d.h[2],up=ah}a.Home.rooms(a4,d.shape)for i,h in pairs(a.Owner.notice(c))do if h~=true and h.key==d.key then a4.at=i end end
a.estate=Q.addProp(c,a4)if a4.at then a.Town.own[c]=a.Town.own[c]or{};a.Town.own[c][a4.at]={k='home'};a.Town.touch()end
Y.sold[d.key]=aE()a.log(b(false,'Home'),W(d.h[1])..', '..C.title(k)..b(false,': bought for ')..a.dollars(d.price)..'.')
return true
end)end
local function dp(g,e,b8,eQ)a.House.facade(g,e,b8,eQ)end
local function ee()local c,q=C.S(a.hero),a.person
local k=c and C.Cities()[c]if not k or k.ghost then a.screen='map';return end
a.header(b(false,'Homes for sale'),C.title(k)..b(false,' · wallet ')..a.dollars(q.cash)..b(false,' · new every month'))
local N=Y.homes(c)if#N==0 then a.wrap(b(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local o,v=a.pager(632,#N,4)for f=o,v do
local d=N[f]local e=70+(f-o)*138
a.card(8,e,464,132)
dp(14,e+84,d.shape,d.h[4])a.bold(104,e+8,W(d.h[1]),250,20)a.bold(356,e+8,a.dollars(d.price),108,20,true)a.text(104,e+34,b(false,'rooms ')..d.rooms..(#d.shape>1 and b(false,', floors ')..#d.shape or'')..b(false,' · cond. ')..d.cond..'/10'..(d.h[4]and b(false,' · yard')or''),356,17)
a.text(104,e+56,W(d.h[7]),356,16)local g={}for x,z in ipairs(a.Home and a.Home.UP or{})do if d.h[5][z[1]]then g[#g+1]=a.lower(a.Home.upName(z,c))end end
for x,z in ipairs(a.Home and a.Home.ROOMS or{})do if d.h[5][z[1]]then g[#g+1]=a.lower(W(z[2]))end end
a.text(18,e+94,#g>0 and b(false,'included: ')..table.concat(g,', ')or d.cond<4 and b(false,'needs a lot of repair')or'',326,16)
a.btn(352,e+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..W(d.h[1])..'?',b(false,'Price ')..a.dollars(d.price)..b(false,', condition ')..d.cond..b(false,'/10. You have ')..a.dollars(q.cash)..'.',function()
local aa,K=Y.buyHome(c,d);if aa then a.screen='estate'else a.err=K end
end,b(false,'Buy'))end)end
a.bottom(a.go('housing'))end
local function ec()local h,c=a.Home.target()if not h then a.screen=C.S(a.hero)and'housing'or'map';return end
local q,k=a.person,C.Cities()[c]
local ah=h.up or{}local dr=h==Q.ownedHome[c]and q.housing=='own'a.header(Y.homeName(h),C.title(k)..b(false,' · condition ')..h.cond..'/10 · '..d_(h.cond))a.card(8,72,464,96)dp(14,160,a.Home.shape(h),Y.hasYard(h))
a.text(116,82,b(false,'Upkeep $')..F(1,T(h.upkeep/4))..b(false,' a week'),348,18)a.text(116,108,b(false,'Would sell for ')..a.dollars(Q.homeValue(c,h)),348,18)a.bold(116,134,h.tenant and(h.cond>=3 and b(false,'Income $')..Q.rentIncome(h,k)..b(false,' a week')or b(false,'No tenants: needs repair'))or dr and b(false,'You live here')or b(false,'Empty'),348,19)
a.bold(16,182,b(false,'How it is used'),448,19)local function cP(e,bZ,bu,c_,aY)a.card(8,e,464,58,aY)if bZ then a.box(11,e+3,458,52);a.box(12,e+4,456,50)end
a.bold(20,e+6,(bZ and'● 'or'')..bu,440,19)a.text(20,e+32,c_,440,16)end
cP(210,dr,b(false,'I live here'),b(false,'your own home: +75 energy, stress -8 a night'),function()if a.Home.ownRooms(h)==0 then a.err=b(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
E.tx(function()Q.moveInto(c,h)end)end)cP(274,h.tenant and h.mode==nil,b(false,'Let to a family'),'$'..Q.rentIncome(h,k,'family')..b(false,' a week, calm wear'),function()if h.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
E.tx(function()h.tenant,h.mode=true,nil;Q.syncHousing()end)if q.housing=='none'then a.err=b(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local cF=a.Home.roomIncome(h,k)cP(338,h.tenant and h.mode~=nil,b(false,'Let room by room'),cF>0 and('$'..cF..b(false,' a week, rooms let: ')..a.Home.count(h,'rent')+a.Home.count(h,'dorm')+a.Home.count(h,'shop')+a.Home.count(h,'plant'))or b(false,'first set rooms aside for it'),function()
if h.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
local function bZ()E.tx(function()h.tenant,h.mode=true,'rooms';Q.syncHousing()end)end
if cF>0 then bZ()else
local l,ag,bf=a.Home.allLet(h,'rent')
a.confirm(b(false,'Turn every room into one to let?'),b(false,'Rooms: ')..l..b(false,', price ')..a.dollars(ag)..b(false,'. One by one they can be changed in Rooms.'),function()if bf()then bZ()end end,b(false,'Do it'))
end
end)a.btn(8,408,228,56,b(false,'Repair $')..Q.repairCost(c,h)..' (+1)',function()local p=Q.repairCost(c,h)if h.cond>=10 then a.err=b(false,'It is in top condition.');return end
if q.cash<p then a.err=b(false,'Not enough money.');return end
E.tx(function()q.cash=q.cash-p;h.cond=h.cond+1;h.wear=0 end)end)a.btn(244,408,228,56,b(false,'Rooms')..': '..a.Home.total(h),a.go('home_up'))if not ah.furn then a.btn(8,470,464,52,b(false,'Furniture for tenants · $22 (+20% rent)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b(false,'Furnished for tenants: +20% rent.'),448,18)end
a.btn(8,530,464,52,b(false,'Sell for ')..a.dollars(Q.homeValue(c,h)),function()local r=Q.homeValue(c,h)a.confirm(b(false,'Sell it?'),Y.homeName(h)..b(false,'. You will get ')..a.dollars(r)..b(false,'. The deal cannot be undone.'),function()
E.tx(function()q.cash=q.cash+r;Q.removeProp(c,h);a.estate=nil;a.log(b(false,'Home'),Y.homeName(h)..', '..C.title(k)..b(false,': sold for ')..a.dollars(r)..'.')end)a.open('housing',2)end,b(false,'Sell'))end)a.wrap(b(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
E.reg('market',{reset=function()Y.sold,Y.seen={},{}end,week_end=function()for x,k in ipairs({Y.sold,Y.seen})do for f,y in pairs(k)do if aE()-y>60 then k[f]=nil end end end
for x,r in ipairs(am.vehicles)do
local h=Q.ownedHome[C.S(r.hex)or 0]if not a.Home.has(h,'garage')then
r.wear=(r.wear or 0)+1
if r.wear>=20 then r.wear=0;r.cond=F(1,r.cond-1)end
end
end
end,extra=function()local dO,dq={},{}for x,r in ipairs(am.vehicles)do dO[r.id]={m=r.m,w=r.wear}end
for c,h in pairs(Q.ownedHome)do dq[c]={t=h.tp,f=h.f,m=h.mode,r=h.r,a=h.at}end
return{v=dO,h=dq,s=Y.sold,e=Y.seen}end,setExtra=function(g)Y.sold,Y.seen=g.s or{},g.e or{}for x,r in ipairs(am.vehicles)do local o=g.v and g.v[r.id];if o then r.m,r.wear=o.m,o.w end end
for c,o in pairs(g.h or{})do local h=Q.ownedHome[c];if h then h.tp,h.f,h.mode,h.r,h.at=o.t,o.f,o.m,o.r,o.a end end
end,screens={cars=eb,homes=ee,estate=ec},})
end
