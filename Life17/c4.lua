return{function()
local o=L17
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,bR,aj,aw=b.World,b.Civic,b.Know,b.Hero,b.Items
local function R(v)return f(v[1],v[2])end
local bI,eh=6,6
local a8=bI*eh
local w={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=w
local at={}local function M()return b.elapsed or 0 end
local function cx()at={};b.dirty=true end
w.touch=cx
local cX={[1]={'0dC','0dC'},[2]={'0h1','0h1'},[3]={'09d','09d'},[4]={'0h2','0h2'},[5]={'0h3','0h3'},[6]={'0h4','0h4'},
[7]={'0h5','0h5'},[8]={'0h6','0h6'},[9]={'0h7','0h7'},[10]={'0h8','0h8'},[11]={'0h9','0h9'},[12]={'0hA','0hA'},[13]={'0hB','0hB'},[14]={'09i','09i'},[15]={'0hC','0hC'},[16]={'0hD','0hD'},[17]={'0hE','0hE'},[18]={'0hF','0hF'},
[19]={'0fq','0fq'},[20]={'09f','09f'},[21]={'0hG','0hG'},[22]={'0hH','0hH'},[23]={'0hI','0hI'},hall={'01z','01z'},bank={'08+','08+'},flat={'0hJ','0hJ'},bc={'0hK','0hK'},sq={'0hL','0hL'},club={'0hM','0hM'},park={'0hN','0hN'},church={'0hO','0hO'},
}local dn={{'park',{'0hN','0hN'},-4,5,{'0hP','0hP'}},{1,{'0dC','0dC'},-6,7,{'0hQ','0hQ'}},{3,{'09d','09d'},-8,7,{'0hR','0hR'}},{4,{'09c','09c'},-6,4,{'0hS','0hS'}},
{11,{'09b','09b'},-5,5,{'0hS','0hS'}},{'social',{'0hT','0hT'},-6,0,{'0hU','0hU'}},{'homes',{'0hV','0hV'},24,5,{'0hW','0hW'}},{21,{'0hX','0hX'},18,4,{'0hY','0hY'}},
{16,{'0hZ','0hZ'},-6,5,{'0hP','0hP'}},{17,{'0ha','0ha'},-6,4,{'0hP','0hP'}},{18,{'0hb','0hb'},-3,0,{'0hP','0hP'}},{15,{'09J','09J'},-8,5,{'0hc','0hc'},1885},
{22,{'0hd','0hd'},-5,6,{'0hR','0hR'}},{23,{'0hI','0hI'},-4,5,{'0he','0he'}},{10,{'09a','09a'},-3,3,{'0hf','0hf'}},{12,{'0hA','0hA'},-4,4,{'0hg','0hg'}},
{2,{'0A2','0A2'},-10,8,{'0hh','0hh'}},{'flat',{'0hi','0hi'},30,6,{'0hW','0hW'}},{'bc',{'093','093'},40,2,{'0hj','0hj'},1925},
{13,{'0hB','0hB'},34,1,{'0hk','0hk'}},{'sq',{'0hL','0hL'},-2,3,{'0hl','0hl'}},{9,{'0hm','0hm'},-1,2,{'0hn','0hn'}},}w.MUN=dn
local b4={}
for F,ak in ipairs(dn)do b4[tostring(ak[1])]=ak end
w.MKEY=b4
function w.effect(d,ak)local r=b.Politics.big(d,ak[3])return R(ak[5])..' · '..(r>0 and'+'or'')..b.Purse.short(r)..f(-369)end
local cC={free={'0ho','0ho'},wood={'0hp','0hp'},field={'0hq','0hq'},ruin={'0hr','0hr'},bld={'0hs','0hs'},house={'0ht','0ht'}}
function w.districts(m)return m.ghost and 1 or ad(m.class or 1,1,4)end
w.LAND=cC
local function bO(d)local y=w.own[d];if not y then y={};w.own[d]=y end;return y end
local function eG(t)local O,aF={},t-1
local fE,l,y=H(aF/a8)*a8,aF%a8%bI,H(aF%a8/bI)
for ev=-1,1 do for b5=-1,1 do
local n,s=l+b5,y+ev
if(b5~=0 or ev~=0)and n>=0 and n<bI and s>=0 and s<eh then O[#O+1]=fE+s*bI+n+1 end
end end
return O
end
function w.plan(d)local l=at[d]local cP=b.Past and H(b.Past.ruinLevel(d)/10)*10 or 0
if l and l.y==b.year and l.z==cP then return l end
local m=z.Cities()[d]local r=w.districts(m)*a8
l={y=b.year,n=r,z=cP,shown={},at={}}at[d]=l
local ap=bO(d)local dF=b.Works and b.Works.gone[d]or{}local function cr(j,dE,V)local b9=dE and a8 or r
local x=ac(d*131+V,811,b9)
for N=0,b9-1 do
local t=(x+N*7-1)%b9+1
if b9%7==0 then t=(x+N-1)%b9+1 end
if not l[t]and not ap[t]then l[t]=j;if j.k then l.at[j.k..':'..j.u]=t end;return t end
end
end
if not m.ghost then
cr({t='hall'},true,1);if not dF['church:1']then cr({t='church'},true,2)end
if m.class>=2 then cr({t='bank'},true,3);if not dF['park:1']then cr({t='park'},true,4)end;cr({t='club'},true,5)end
end
local fH=H(r*(m.class==1 and 0.42 or 0.5))local dU=0
local aV={}for g=1,23 do local e=m.services and m.services[g]or m.business and m.business[g];if e then aV[g]=e.open-(b.Works and not X.private(g)and select(2,b.Works.gains(d,g))or 0)end end
for Q=1,24 do
for g=1,23 do
local e=m.services and m.services[g]or m.business and m.business[g]local b9=g==19 and 24 or g==20 and 12 or 5
if e and not e.built and Q<=e.count and Q<=b9 and(Q==1 or dU<fH)then
local bk=false
local e0=dF[g..':'..Q]local eK=not e0 and aV[g]>0
if eK then aV[g]=aV[g]-1 end
for F,i in ipairs(b.Biz and b.Biz.firms or{})do if i.cid==d and i.acqK==g and i.acqU==Q then bk=true end end
if not bk and(Q==1 and g<=12 or ac(d*17+g*100+Q,816,100)>cP*0.7)then
l.shown[g]=(l.shown[g]or 0)+1
if e0~='x'then cr({t='obj',k=g,u=Q,open=eK},Q==1 and g~=13,g*100+Q)end
dU=dU+1
end
end
end
end
local gq=m.d and m.d.poor and m.d.pop and m.d.poor/B(1,m.d.pop)or 0.3
local e4={};for K=1,r/a8 do e4[K]=b.Ward and b.Ward.shift(d,K)or 0 end
for t=1,r do
if not l[t]then
local k=ac(d*977+t,812,100)local u=m.class==1 and 46 or 62
if m.ghost then l[t]={t=k<50 and'ruin'or'wood'}
elseif cP>0 and ac(d*29+t,817,100)<=cP*0.8 then l[t]={t='ruin'}elseif k<=u then l[t]={t='house',c=ad(10-ac(d*13+t,813,6)-P(gq*4)+ac(d+t*3,814,3)+e4[H((t-1)/a8)+1],1,10)}elseif k<=u+12 then l[t]={t='wood'}elseif k<=u+24 then l[t]={t='free'}
elseif k<=u+34 then l[t]={t='field'}else l[t]={t='ruin'}end
end
end
for t,j in pairs(ap)do if t<=r then l[t]=j.k=='alt'and{t=j.tt,c=j.cc}or{t='own',o=j}end end
return l
end
local function gD(d,i)if(i.acqK or 0)<=0 then return nil end
local ap,g,aD=bO(d),i.acqK,nil
for t,j in pairs(ap)do if j.f==i.id then if j.k~='firm'then return nil end;aD=t end end
local bP=aD and ap[aD]if aD then ap[aD]=nil end
i.acqK=0;at[d]=nil
local br=w.plan(d)i.acqK=g;if aD then ap[aD]=bP end
at[d]=nil
for t=1,br.n do local j=br[t];if j.t=='obj'and j.k==g and j.u==i.acqU then return t,aD end end
end
function w.settle(...)return(o.F[7020]or o.cold(7020,function()return aw,w,b,z,eG,bO,ac,gD,cx end))(...)end
function w.rank(d,g,Q)local r=Q
for V,v in pairs(b.Works and b.Works.gone[d]or{})do local n,s=V:match('^(%d+):(%d+)$');if v and tonumber(n)==g and tonumber(s)<Q then r=r-1 end end
return r
end
function w.grade(d,g,Q)local m=z.Cities()[d]
local cs=b.Works and b.Works.gone[d]and b.Works.gone[d][g..':'..Q]if cs then return B(1,7-ac(d*7+g*31+Q,821,3)-H((M()-(tonumber(cs)or 0))/130)),b.year end
local ap=Q
if not X.private(g)then Q=w.rank(d,g,Q)end
local F,e,bS=X.condition(m,g,Q)
e=e or 5
if not bS and not X.private(g)and not m.ghost then
e=e-ac(d*7+g*31+Q,821,4)+1
if b.Mayor then for F,ay in ipairs(b.Mayor.LINES)do for F,k in ipairs(ay[4]or{})do if k==g then e=e-H(B(0,100-b.Mayor.level(d,ay[1]))/40)end end end end
local t=b.Ward and w.plan(d).at[g..':'..ap]
if t then e=e+P(b.Ward.shift(d,b.Ward.of(t))*0.7)end
e=ad(e,1,10)end
local a3=w.fix[d]and w.fix[d][g..':'..Q]if a3 and not bS then e=E(10,e+B(0,4-H((M()-a3)/180)))end
return e,bS
end
local function d2(e)return e>=9 and f(-2808)or e>=7 and f(-2809)or e>=5 and f(-2810)or e>=3 and f(-2811)or f(-2812)
end
w.word=d2
local function bW(d)return b.Politics and b.Politics.mayorCid==d end
function w.fixCost(d,g,e)return b.Politics.big(d,8+(10-e)*b.Works.wage(d)*((g==2 or g==3 or g>=14)and 0.8 or 0.5))end
function w.repair(...)return(o.F[7021]or o.cold(7021,function()return o,X,f,w,b,bW,M,cx end))(...)end
function w.revenue(d)local r=0
for F,j in pairs(w.own[d]or{})do if j.k=='m'and not j.w then r=r+b.Politics.big(d,b4[j.s][3])end end
return r
end
function w.store(i)for F,j in pairs(w.own[i.cid]or{})do if j.k=='store'and j.f==i.id and not j.w then return true end end
return false
end
local function d3(d)return aw.homePrice(z.Cities()[d])or 400 end
function w.far(d,t)if t>a8 then return nil end
local l=w.plan(d)if not l.hall then for N=1,a8 do if l[N]and l[N].t=='hall'then l.hall=N;break end end;l.hall=l.hall or 15 end
local n,s=t-1,l.hall-1
return B(math.abs(n%bI-s%bI),math.abs(H(n/bI)-H(s/bI)))end
local fl,fp={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function w.near(d,t)local r=w.far(d,t);return r and fl[ad(r,1,5)]or 1 end
function w.land(d,t)return d3(d)*0.045*b.Ward.land(d,t)*w.near(d,t)*(fp[z.Cities()[d].class or 1]or 1)end
function w.address(d,t)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[w.near(d,t)]or 0)end
function w.landPrice(d,t)local j=w.plan(d)[t]local x=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[j.t]return x and B(8,P(w.land(d,t)*x+(j.t=='house'and d3(d)*b.Ward.land(d,t)*(0.12+0.04*(j.c or 5))or 0)))
end
local c6
function w.firmNear(d,t)local ap=w.own[d]or{}for F,N in ipairs(eG(t))do
local j=ap[N]if j and j.f and(j.k=='firm'or j.k=='shop'or j.k=='store')then
for r,i in ipairs(b.Biz.firms)do if i.id==j.f and not b.Biz.retail(i)and not i.illegal and i.cond>0 then return i,r end end
end
end
end
c6=w.firmNear
function w.buyLand(d,t)local q,j=b.person,w.plan(d)[t]local a4=w.landPrice(d,t)if not a4 then return false,f(-2817)end
if q.cash<a4 then return false,f(-1273)..b.dollars(a4-q.cash)..'.'end
return o.tx(function()q.cash=q.cash-a4
bO(d)[t]={k='lot',b=j.t~='free'and j.t or nil,c=a4}cx()b.log(f(-2818),f(-2819)..z.title(z.Cities()[d])..', '..b.dollars(a4)..'.')return true
end)
end
local function b8(an,bN)return b.Works.start(an,bN or b.Works.offers(an)[2])end
function w.clearLand(d,t,bN)local j=bO(d)[t]if not j or j.w or j.k=='lot'and not j.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[j.k]then return false end
return b8(b.Works.plan(d,t,'raze',nil,'me'),bN)
end
function w.buildCost(d,aI,i)if aI=='shop'then return b.Biz.upgradeCost(i)elseif aI=='store'then return 220*(i and b.Biz.size(i)or 1)elseif aI:sub(1,2)=='g:'then return b.Block.price(d,aI)elseif aI=='home'then return P(d3(d)*0.75)else return b.Block.price(d,'rent')end
end
function w.shopsPlanned(i)local r=0
for F,j in pairs(w.own[i.cid]or{})do if j.k=='shop'and j.f==i.id and j.w then r=r+1 end end
return r
end
function w.canBuild(d,t,aI)local j=bO(d)[t]if not j or j.k~='lot'then return false end
if j.b then return false,f(-2820)end
local i=(aI=='shop'or aI=='store')and c6(d,t)if(aI=='shop'or aI=='store')and not i then return false,f(-2821)end
if aI=='shop'and b.Plant.total(i)+w.shopsPlanned(i)+(i.b and 1 or 0)>=b.Plant.limit(i)then return false,f(-2822)end
return true
end
function w.build(d,t,aI,bN)local a_,ak=w.canBuild(d,t,aI)if not a_ then return false,ak end
return b8(b.Works.plan(d,t,'build',aI,'me'),bN)end
function w.sellLot(d,t)local j=bO(d)[t]if not j or j.w or j.add or(j.k~='lot'and j.k~='rent'and j.k~='block')then return false end
return o.tx(function()local cI=b.Block.value(d,t)b.person.cash=b.person.cash+cI
bO(d)[t]=(j.k=='rent'or j.k=='block')and nil or(not j.b and{k='clear'}or nil)cx()b.err=f(-2823)..b.dollars(cI)..'.'return true
end)end
function w.askSell(d,t)
local j=bO(d)[t];local r=b.Block.value(d,t)b.confirm(j.k=='lot'and f(-2824)or f(-2825),f(-848)..b.dollars(r)..(j.g and f(-2826)..b.dollars(j.c or 0)..f(-2827)..(j.oc or 70)..f(-2828)..(j.q or 8)..'/10'or'')..'.',
function()b.screen='town';local a_=w.sellLot(d,t);if not a_ then b.err=b.err or f(-2829)end end,f(-849))end
function w.canCity(d,t)local j=w.plan(d)[t]if not bW(d)or not(cC[j.t]or j.t=='own'and j.o.k=='clear')then return false end
if j.t=='house'and(j.c or 5)>2 then return false,f(-2830)end
return true
end
function w.cityBuild(d,t,V,bN)local a_,ak=w.canCity(d,t)if not a_ or not b4[V]then return false,ak end
return b8(b.Works.plan(d,t,'build',V,'city'),bN)end
function w.site(d)w.settle(d)local br=w.plan(d)for F,cU in ipairs({'clear','free','ruin','field','wood','house'})do
for t=1,br.n do
local j=br[t]if j.t==cU and(cU~='house'or(j.c or 5)<=2)or cU=='clear'and j.t=='own'and j.o.k=='clear'then return t end
end
end
end
function w.autoBuild(d,V,bN)local t=w.site(d)if not t then return false,f(-2831)end
return w.cityBuild(d,t,V,bN)end
function w.menu(d,c,go,aD)
local bi={}for F,ak in ipairs(dn)do if not ak[6]or b.year>=ak[6]then bi[#bi+1]=ak end end
local n,s=b.pager(aD,#bi,go)return bi,n,s
end
function w.ownName(j)if j.k=='m'then return j.mn and b.Alive.monument(j.mn)or R(b4[j.s][2])end
if j.k=='block'or j.k:sub(1,2)=='g:'then return b.Block.name(j)end
local bu={floor={'0iG','0iG'},firm={'0iH','0iH'},shop={'0iI','0iI'},store={'0iJ','0iJ'},home={'0iK','0iK'},rent={'0iL','0iL'},lot={'0iM','0iM'},clear={'0ho','0ho'},raze={'0iN','0iN'}}
return R(bu[j.k]or bu.clear)end
local function bZ(q,ao)local ch={}for d,ap in pairs(w.own)do
local m=z.Cities()[d]for t,j in pairs(ap)do
if j.w then
if b.Works.tick(d,j,ao)then
j.w,j.mw,j.ct,j.cw,j.st=nil,nil,nil,nil,nil;at={}local au=w.ownName(j)
if j.k=='raze'then ch[#ch+1]=function()b.Works.cleared(d,t,j)end
elseif j.k=='shop'then
for F,i in ipairs(b.Biz.firms)do
if i.id==j.f then
local gr=b.Biz.nextWorkshopProduct(i)b.Plant.rooms(i);i.ext=(i.ext or 0)+1;b.Plant.grow(i);i.cond=E(10,(i.cond or 8)+1)
au=f(-2840)..i.level..(i.level<=3 and' ('..gr..')'or'')..f(-2841)i.lastEvent=f(-2842)..au..'.'end
end
elseif j.k:sub(1,2)=='g:'or j.k=='rent'then b.Block.made(j)elseif j.k=='home'then
local eQ=P((X.monthlyRoomRent(m)or 40)*w.address(d,t))aw.addProp(d,{cond=10,upkeep=B(4,P(eQ*0.18)),tenant=false,rentRate=eQ,tp=4,f=1})elseif j.k=='m'then
if j.mv then ch[#ch+1]=function()b.Works.moved(d,j)end
elseif j.s=='social'then local n,s=b.Works.social(d,t);b.Politics.changeApproval(d,n-s);au=au..f(-2843)..n..f(-2844)..s..'%'
elseif not j.ci then b.Politics.changeApproval(d,b4[j.s][4])end
local x=tonumber(j.s)if x==1 and m.services and not m.services[1]then au=au..f(-2845)end
X.refresh()end
if not j.ci or d==z.S(b.hero)then b.log(f(-2846),f(-2847)..au..'.')end
if ao and not j.ci and not ao.stopReason then ao.stopReason=f(-2848)..au..'.'end
end
elseif j.k=='rent'and not j.g and m and not m.ghost then b.Block.grid(d,t)end
end
end
for F,bb in ipairs(ch)do bb()end
if#ch>0 then cx();X.refresh()end
end
w.week=bZ
local function gg(...)return(o.F[7022]or o.cold(7022,function()return cX,f,a8,R,b,z end))(...)end
local function dA(d,t,aZ)
local m,j=z.Cities()[d],w.plan(d)[t]local q,cL=b.person,bW(d)local aM={}local function aa(dL,bb)if#aM<4 then aM[#aM+1]={dL,bb}end end
local function cS(bb)return function()local a_,ak=bb();if ak or not a_ then b.err=b.err or not a_ and(ak or f(-2829))or nil end end end
local function cO(gj,dw,f9)return function()if q.cash<dw then b.err=f(-1073)..b.dollars(dw)..'.';return end
if not b.Week.spend(gj)then return end
o.tx(function()q.cash=q.cash-dw;b.err=f9()end)end
end
local function cF(r,ak)q.stress=B(0,(q.stress or 0)-r);q.mood=E(100,(q.mood or 60)+ak)end
local function es()if cL then aa(f(-2860),function()w.mode='city';b.page=1 end)end
end
local function dc()if cL then aa(f(-2861),b.go('orders'))end end
local function cQ(k)aa(k.town and f(-2862)or f(-2863),function()b.Owner.go(d,t)end)end
local function cR(n,V)return function()b.Works.tender(b.Works.plan(d,t,n,V,'me'))end end
local function cE(n,V)return' · '..f(-2864)..b.dollars(b.Works.usual(d,b.Works.plan(d,t,n,V,'me')))end
if j.t=='obj'then
local e,bS=w.grade(d,j.k,j.u)
local au=j.k==19 and select(2,X.shopProfile(m,j.u))or j.k>=15 and j.k<=18 and X.utility(m,j.k)or j.k==13 and(X.placeName(13):gsub('ы$','')..': '..(m.items[j.u]and z.product(m,j.u)or''))or X.placeName(j.k)local aG=f(-2865)..X.yearBuilt(m,j.k,j.u)..f(-2866)..d2(e)..', '..e..'/10. '
if not j.open then aG=aG..f(-2867)else
local gc=m.services and m.services[j.k]or m.business and m.business[j.k]local r=X.staff(gc,X.private(j.k)and j.u or w.rank(d,j.k,j.u))if(r or 0)>0 then aG=aG..f(-2868)..r..f(-2869)end
if X.private(j.k)then local x,gF=X.company(m,j.k,j.u);aG=aG..f(-2870)..b.dollars(P(x))..f(-2871)..b.dollars(P(gF))..'.'end
end
if aZ and j.open then
local g=j.k
if g==1 or g==2 then aa(f(-2872),function()b.open('edu_law',1)end)
elseif g==3 or g==22 then aa(f(-471),b.go('clinic'))elseif g==5 or g==6 or g==14 then aa(f(-1022),function()b.open('transit',1)end)elseif g==19 or g==21 then aa(f(-2873),b.go('shop'))elseif g==13 then aa(f(-2874),function()b.open('jobs',1)end)
elseif g==20 then aa(f(-154),function()b.open('jobs',2)end)elseif g==9 then aa(f(-2875),cO(30,0,function()cF(5,5);return f(-2876)end))
elseif g==12 then aa(f(-2877),cO(60,1,function()cF(8,8);if q.museumDay~=M()then q.museumDay=M();aj.gainCraft(q,13,1)end;return f(-2878)end))end
end
local k=b.Owner.of(d,t)if k then aG=aG..(k.town and f(-2879)or f(-2880)..k.name..(b.Owner.sells(k)and f(-2881)or'.'));if aZ then cQ(k)end end
if b.Works.can(d,t)then dc()end
return au,aG,aM
elseif j.t=='own'then
local k=j.o
local au=w.ownName(k)if k.w then
local bk=k.py~='c'if k.st then
if bk or cL then aa(f(-2882),function()b.Works.tender(b.Works.plan(d,t,'go',nil,bk and'me'or'city'))end)end
return au,f(-2883),aM
end
if k.cw then
local dI=b.Works.firm(k.cw.f);local aF=dI and(dI.workers>=100 and 20 or dI.workers>=20 and 5)or 1
aa(f(-2884)..aF,cS(function()return b.Works.crew(d,t,aF)end))
if k.cw.n>0 then aa(f(-2885)..E(aF,k.cw.n),cS(function()return b.Works.crew(d,t,-E(aF,k.cw.n))end))end
return au,f(-2886)..k.cw.n..(k.cw.n>0 and f(-2887)..k.w or f(-2888))..'.',aM
end
return au,(k.ct and k.ct.n..f(-2889)..k.ct.p..'. 'or'')..f(-2628)..k.w..'.'..(k.ct and k.ct.r>0 and f(-2890)..b.dollars(k.ct.r)..'.'or'')..(k.ct and k.ct.w and f(-2891)or'')..(k.mv and f(-2892)or''),aM
end
if k.k=='m'then
if k.s=='bc'and aZ then aa(f(-2893),function()b.open('stock',1)end);aa(f(-154),function()b.open('jobs',2)end)end
if(k.s=='park'or k.s=='sq')and aZ then aa(f(-2894),cO(60,0,function()cF(10,6);return f(-2895)end))end
dc();local p=b.Owner.of(d,t);if aZ and p then cQ(p)end
return au,(k.mn and f(-2896)or f(-2897)..w.effect(d,b4[k.s])..'.'),aM
elseif k.k=='firm'or k.k=='shop'or k.k=='store'then
local i,r
for N,A in ipairs(b.Biz.firms)do if A.id==k.f then i,r=A,N end end
if not i then return au,'',aM end
aa(f(-2898),function()b.Biz.selIdx=r;b.open('business',1)end)if b.Plant.has(i)and k.k=='firm'then aa(f(-2899),function()b.Plant.open(i)end)end
local gb=not b.Biz.retail(i)and not i.illegal
if k.k=='firm'and aZ then aa(f(-2900),function()b.confirm(f(-2901),i.name..f(-2902)..b.dollars(b.Biz.liquidationValue(i))..f(-2903),cS(function()return b.Power.shut(d,t)end),f(-549))
end)end
if k.k~='firm'and aZ then aa(f(-2904)..cE('raze'),cR('raze'))end
return k.k=='firm'and i.name or au,f(-1219)..b.dollars(i.cash)..f(-2905)..(i.level or 1)..f(-2906)..i.cond..'/10. '
..(not gb and f(-2907)or b.Plant.total(i)>=b.Plant.limit(i)and f(-2908)or f(-2909)),aM
elseif k.k=='home'then
local bk=b.Works.homeAt(d,t)if not bk then return au,'',aM end
if aZ then aa(f(-2910),function()b.estate=bk;b.screen='estate'end);aa(f(-2911),function()b.estate=bk;b.screen='home_up'end);aa(f(-2912),function()b.Block.open(d,t)end);aa(f(-2904)..cE('raze'),cR('raze'))end
return b.Market.homeName(bk),f(-2913)..bk.cond..'/10. '..(bk.tenant and f(-2914)or''),aM
elseif k.k=='rent'or k.k=='block'then
if aZ then aa(f(-2915),function()b.Block.open(d,t)end);if not k.add then aa(f(-849),function()w.askSell(d,t)end)end;aa(f(-2904)..cE('raze'),cR('raze'))end
return au,f(-2916)..b.dollars((function()b.Block.grid(d,t);return b.Block.income(d,k)end)())..f(-2917)..(k.oc or 70)..'%.'..(k.add and f(-2918)or''),aM
elseif k.k=='lot'then
if aZ then
if k.b then aa((k.b=='house'and f(-2919)or k.b=='bld'and f(-2904)or k.b=='wood'and f(-2920)or f(-2921))..cE('raze'),cR('raze'))if k.b=='house'or k.b=='bld'then aa(f(-2922)..b.dollars(b.Block.takeCost(d,k.b)),function()b.Block.take(d,t)end)end
else
local i=c6(d,t)local function s(dL,aI)aa(dL..cE('build',aI),function()local a_,ak=w.canBuild(d,t,aI);if a_ then cR('build',aI)()else b.err=ak end end)end
if i and b.Plant.total(i)+w.shopsPlanned(i)<b.Plant.limit(i)then s(f(-2923),'shop')end
if i and not w.store(i)then s(f(-2924),'store')end
aa(f(-2925),function()b.Block.raise(d,t)end)end
if#aM<4 then aa(f(-849),function()w.askSell(d,t)end)end
end
return au,k.b and(f(-2926)..b.lower(k.bk and X.placeName(k.bk)~=''and X.placeName(k.bk)or R(cX[k.bk]or cC[k.b]))..f(-2927))or f(-2928),aM
end
es();local p=b.Owner.of(d,t);if aZ and p then cQ(p)end
return au,f(-2929),aM
elseif cX[j.t]then
local g=j.t
local cT=({hall={'0jo','0jo'},bank={'0jp','0jp'},club={'0jq','0jq'},park={'0jr','0jr'},church={'0js','0js'}})[g]
if aZ then
if g=='hall'then aa(cL and f(-2935)or f(-2873),b.go('politics'))elseif g=='bank'then aa(f(-2873),function()b.open('bank',1)end)elseif g=='club'then aa(f(-2873),function()b.open('underworld',1)end)
elseif g=='park'then aa(f(-2894),cO(60,0,function()cF(10,6);return f(-2895)end))else aa(f(-2936),cO(30,0,function()cF(6,3);return f(-2937)end))end
end
if g=='park'or g=='church'then dc()end
local p=b.Owner.of(d,t);if aZ and p then cQ(p)end
return R(cX[g]),R(cT),aM
end
local a4=w.landPrice(d,t)local aG=j.t=='house'and(f(-2913)..d2(j.c or 5)..', '..(j.c or 5)..'/10. ')or''
if a4 then
local c4=w.far(d,t)if c4 and c4<=3 then aG=aG..(c4==1 and f(-2938)or f(-2939)..c4..'. ')end
aG=aG..(b.Works.razeMan(j)>0 and(f(-2940)..b.dollars(b.Works.usual(d,b.Works.plan(d,t,'raze',nil,'me')))..'. ')or'')
local i=c6(d,t)if i then aG=aG..f(-2941)end
local k=b.Owner.of(d,t)if k then
local bw=b.Owner.notice(d)[t]aG=aG..(bw and j.t=='house'and f(-2942)..b.lower(R(bw.h[1]))..f(-2866)..bw.cond..f(-2943)..bw.rooms..'. '
or b.Owner.sells(k)and f(-2944)..b.dollars(b.Owner.price(k))..'. 'or f(-2945))..(k.town and f(-2929)or f(-2946)..k.name..'.')
if aZ then
if bw and j.t=='house'then aa(f(-2947)..b.dollars(bw.price),function()b.confirm(f(-2948)..R(bw.h[1])..'?',f(-2913)..bw.cond..f(-2943)..bw.rooms..'.',cS(function()return b.Market.buyHome(d,bw)end),f(-837))end)end
cQ(k)end
elseif aZ then
aa(f(-2947)..b.dollars(a4),function()b.confirm(f(-2949),R(cC[j.t])..'. '..f(-1265)..b.dollars(a4)..f(-2950)..b.dollars(q.cash)..'.',cS(function()return w.buyLand(d,t)end),f(-837))
end)end
if j.t~='house'or(j.c or 5)<=2 then es()end
if cL and j.t~='free'then dc()end
end
return R(cC[j.t]),aG,aM
end
w.describe=dA
function w.nameOf(d,t)return(dA(d,t,false))end
local function e5()local d=w.cid or z.S(b.hero)
local m=d and z.Cities()[d]if not m then return nil end
return d,m,d==z.S(b.hero)end
function w.show(d,t)w.cid=d;w.mode=nil;w.back=nil
w.settle(d)if t then w.sel=t;w.d=H((t-1)/a8)+1 end
b.screen='town'end
function w.showFirm(i)
w.settle(i.cid)for t,j in pairs(w.own[i.cid]or{})do if j.k=='firm'and j.f==i.id then return w.show(i.cid,t)end end
w.show(i.cid)end
local function f_(...)return(o.F[7023]or o.cold(7023,function()return f,a8,R,w,b,z,ad,dA,H,gg,bW,e5 end))(...)end
local function fX(...)return(o.F[7024]or o.cold(7024,function()return X,f,w,b,z,bW,E,P,e5 end))(...)end
function w.tags(d)local O,m={},z.Cities()[d]local q=b.person
local dQ=#aw.props(d)if dQ>0 then O[#O+1]=dQ==1 and f(-2997)or f(-2998)..dQ elseif aw.lease and aw.lease.cid==d then O[#O+1]=f(-2999)end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==d then O[#O+1]=f(-3000)end
if b.Politics and b.Politics.mayorCid==d then O[#O+1]=f(-3001)end
local bL=0
for F,i in ipairs(b.Biz and b.Biz.firms or{})do if i.cid==d then bL=bL+1;if bL==1 then O[#O+1]=i.name end end end
if bL>1 then O[#O+1]=f(-3002)..(bL-1)end
local eq={}for F,l in ipairs(m.cells)do eq[l]=true end
for F,v in ipairs(b.Transit and b.Transit.vehicles or{})do if eq[v.hex]then O[#O+1]=b.Transit.name(v)end end
for F,j in pairs(w.own[d]or{})do if j.k=='lot'or j.k=='rent'then O[#O+1]=f(-3003);break end end
local k=b.Family and b.Family.p
if k and k.cid==d then O[#O+1]=k.n end
if q and q.home==d and not q.noKin then O[#O+1]=f(-3004)end
return O
end
local function fz(a3)local r=M()-a3
return r<=0 and f(-3005)or r<60 and r..f(-3006)or r<720 and H(r/30)..f(-3007)or H(r/365)..f(-3008)
end
local function fV(...)return(o.F[7025]or o.cold(7025,function()return bR,f,w,b,z,fz end))(...)end
local function a0()w.own,w.fix,w.cid,w.sel,w.d,w.mode={},{},nil,nil,1,nil;at={}end
o.reg('town',{reset=a0,week_end=bZ,year_end=function()at={}end,extra=function()return{o=w.own,f=w.fix}end,
setExtra=function(a)a0()w.own,w.fix=a.o or{},a.f or{}if(next(w.own)or next(w.fix))and#z.Cities()>0 then X.refresh()end
end,screens={town=f_,town_sum=fX,spots=fV},})
end
do
local b=o.V
local I=b.Iso
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local ac=b.roll
local z=b.World
local aE,ck,cH,bA,aX,ai,ar,dz,h=I.walls,I.flat,I.gable,I.hip,I.round,I.tree,I.line,I.cover,I.P
local bu=6
local b3,ce,d7,cg,dl,d8=40,30,240,130,526,165
local aS={tall={},cache=nil}b.TownArt=aS
local function bT(Q,v,p,K,u,y,fC,dP)cH(Q,v,Q+p,v+K,u,y,fC);aE(Q,v,Q+p,v+K,0,u,{nl=dP or 2,wh=4})end
local function aQ(af,bE,ah,aW,u,f6,dP,p)ck(af,bE,ah,aW,u);aE(af,bE,ah,aW,0,u,{nl=dP,fl=f6,w=p or 2})end
local function fJ(af,aW,ah,fa,d4,r)local m={}for g=0,r-1 do
local Q=af+(ah-af)*(g+0.5)/r
local a,c=h(Q,aW,0)for k=0,2 do local n,s=c-fa,c-d4;if k%2==1 then n,s=s,n end;m[#m+1]=a-1+k;m[#m+1]=n;m[#m+1]=a-1+k;m[#m+1]=s end
if g<r-1 then local bF,bG=h(af+(ah-af)*(g+1.5)/r,aW,0);m[#m+1]=a+1;m[#m+1]=c-d4;m[#m+1]=bF-1;m[#m+1]=bG-d4;m[#m+1]=bF-1;m[#m+1]=bG-fa end
end
I.path(m)end
local function d0(af,bE,ah,aW,u,y,r)cH(af,bE,ah,aW,u,y,'v',3)fJ(af+0.02,aW,ah-0.02,1,u-1,r)aE(af,bE,ah,aW,0,u,{})ar({af-0.04,aW+0.05,0,ah+0.04,aW+0.05,0,ah+0.04,bE,0})end
local function c5(af,bE,ah,aW)local m={}
local function eX(n,s,l,K,r)for g=0,r do local k=g/r;local Q,v=n+(l-n)*k,s+(K-s)*k;for F,aF in ipairs({3,5,0,3})do m[#m+1]=Q;m[#m+1]=v;m[#m+1]=aF end end end
eX(af,aW,ah,aW,7);eX(ah,aW,ah,bE,7)ar(m)end
local function du(af,bE,ah,aW,r)local m={}for g=0,r do local Q=af+(ah-af)*g/r;local n,s=bE,aW;if g%2==1 then n,s=s,n end;for F,p in ipairs({Q,n,0,Q,s,0})do m[#m+1]=p end end
ar(m)end
local function eP(v)local m={}for g=0,10 do local Q=g/10;for F,p in ipairs({Q,v-0.03,0,Q,v+0.07,0,Q,v+0.04,0,E(1,Q+0.1),v+0.04,0,E(1,Q+0.1),v,0,Q,v,0,Q,v-0.03,0})do m[#m+1]=p end end
ar(m)end
local function cc(af,ah,v,u,cA)ck(af,v-0.05,ah,v+0.05,u,0);aE(af,v-0.05,ah,v+0.05,1,u,{nl=cA,wh=3,dark=2})end
local function em(af,ah,v,aF)local m={}for g=0,6 do local Q=af+(ah-af)*g/6;for F,p in ipairs(g%2==0 and{Q,v,aF,Q,v+0.1,aF-4}or{Q,v+0.1,aF-4,Q,v,aF})do m[#m+1]=p end end
for F,p in ipairs({ah,v+0.1,aF-4,af,v+0.1,aF-4,af,v,aF,ah,v,aF})do m[#m+1]=p end
ar(m);dz({af,v,aF,ah,v,aF,ah,v+0.1,aF-4,af,v+0.1,aF-4})
end
local function cG(Q,v,u)local a,c=h(Q,v,0)local m={}for k=0,3 do local n,s=c+k*0.6,c+k*0.6-u;if k%2==1 then n,s=s,n end;m[#m+1]=a+k;m[#m+1]=n;m[#m+1]=a+k;m[#m+1]=s end
I.path(m)end
local function bS()local n,s={h(0.1,0.9,4)},{h(0.9,0.9,20)}for k=0,1 do I.path({n[1],n[2]-k,s[1],s[2]-k});local l,K={h(0.1,0.9,22)},{h(0.9,0.9,2)};I.path({l[1],l[2]-k,K[1],K[2]-k})end
end
local ag={}ag[1]=function(x)ai(0.86,0.86,13);ai(0.62,0.92,12)I.flag(0.5,0.4,24,14);bA(0.14,0.2,0.86,0.58,17,8);cG(0.5,0.58,7);aE(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ag[2]=function()I.flag(0.42,0.42,40,10);aX(0.42,0.42,9,9,20,29,'dome')
d0(0.3,0.5,0.56,0.8,15,7,4)aQ(0.1,0.16,0.88,0.6,18,2,8);ai(0.85,0.85,13);ai(0.1,0.9,12);return 46
end
ag[3]=function()I.redcross(0.42,0.34,46,13)aQ(0.52,0.54,0.88,0.84,13,1,3);aQ(0.14,0.16,0.74,0.54,36,4,6);I.car(0.3,0.8,true);ai(0.12,0.78,11);return 56
end
ag[22]=function()I.redcross(0.4,0.4,30,11);aQ(0.16,0.2,0.7,0.62,21,2,5);ai(0.84,0.7,15);ai(0.8,0.88,12);ai(0.4,0.86,10);return 40 end
ag[23]=function()bT(0.12,0.18,0.6,0.36,15,10,'u',5);ai(0.84,0.36,15);ai(0.86,0.66,14);ar({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});c5(0.08,0.1,0.94,0.92);return 34 end
ag[4]=function()I.car(0.5,0.88,true);I.flag(0.36,0.36,24,13)ck(0.16,0.18,0.76,0.66,22);cG(0.46,0.66,8)aE(0.16,0.18,0.76,0.66,18,22,{dark=1});aE(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ag[5]=function()ck(0.14,0.56,0.86,0.8,11,0);cc(0.2,0.5,0.7,7,5);cc(0.55,0.85,0.7,7,5)
ar({0.16,0.8,0,0.16,0.8,11});ar({0.5,0.8,0,0.5,0.8,11});ar({0.84,0.8,0,0.84,0.8,11})aQ(0.14,0.16,0.6,0.4,14,1,5,3);ai(0.8,0.28,14);return 24
end
ag[6]=function()cc(0.02,0.3,0.84,9,4);cc(0.34,0.62,0.84,9,4);cc(0.66,0.9,0.84,10,2);eP(0.84)
local a,c=h(0.5,0.56,33)bA(0.4,0.36,0.6,0.56,40,12);I.path({a-6,c-6,a-2,c-5,a-2,c,a-6,c-1,a-6,c-6,a-4,c-3,a-3,c-4});aE(0.4,0.36,0.6,0.56,14,40,{})bA(0.08,0.28,0.92,0.58,14,8);aE(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ag[7]=function()cc(0.3,0.62,0.8,8,0);cc(0.64,0.86,0.8,12,1);eP(0.8);bT(0.12,0.14,0.34,0.46,13,8,'v',1);bT(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
ag[8]=function()for g=2,0,-1 do aQ(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
ar({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});ar({0.55,0.6,34,0.55,0.6,18})
bT(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
ag[9]=function(x)for g=0,5 do local n=g*1.05+0.5;if math.sin(n)+math.cos(n)>0 then ai(0.5+0.38*math.cos(n),0.5+0.38*math.sin(n),8)end end
if x%2==0 then
local a,c=h(0.5,0.5,34);I.path({a,c-13,a-2,c-11,a-2,c-8,a+2,c-8,a+2,c-11,a,c-13,a,c-8,a-4,c-5,a+6,c-9,a-4,c-5,a-2,c,a+2,c,a+3,c-7});aX(0.5,0.5,3,3,8,34)
else aX(0.5,0.5,4,1,8,44)end
aQ(0.4,0.4,0.6,0.6,8,1,0);I.disc(0.5,0.5,17);I.disc(0.5,0.5,24)for g=0,5 do local n=g*1.05+0.5;if math.sin(n)+math.cos(n)<=0 then ai(0.5+0.38*math.cos(n),0.5+0.38*math.sin(n),8)end end
return 46
end
ag[10]=function()
local a,c=h(0.44,0.68,13);I.path({a-7,c-4,a+5,c+3,a+5,c-5,a-7,c-12,a-7,c-4,a-7,c-12,a-1,c-3,a+5,c-5})bA(0.16,0.22,0.74,0.66,20,9);aE(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});ai(0.86,0.56,14);ai(0.6,0.88,11);return 36
end
ag[20]=function(x,gQ)local u=gQ>=1950 and 52 or 34;aQ(0.24,0.22,0.68,0.64,u,H(u/7),5);aQ(0.16,0.2,0.86,0.8,8,1,7);return u+6 end
ag[11]=function()bA(0.66,0.24,0.84,0.42,42,9);aE(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})ck(0.12,0.26,0.64,0.68,17);for g=0,2 do local af,ah=0.16+g*0.16,0.27+g*0.16;ar({af,0.68,0,af,0.68,11,ah,0.68,11,ah,0.68,0,af,0.68,4,ah,0.68,4,ah,0.68,8,af,0.68,8})end
aE(0.12,0.26,0.64,0.68,0,17,{});I.car(0.46,0.88,true);return 54
end
ag[12]=function()d0(0.2,0.14,0.8,0.7,19,12,6);ai(0.12,0.88,11);ai(0.9,0.82,12);return 38 end
ag[13]=function(x,F,F,cs)if not cs then I.smoke(0.2,0.2,60,8);I.smoke(0.4,0.2,50,7)end
aX(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local af,ah=0.08+g*0.17,0.25+g*0.17
ar({af,0.84,14,af,0.84,23,ah,0.84,14,ah,0.38,14,af,0.38,23,af,0.84,23})local n,s={h(af,0.84,23)},{h(af,0.38,23)};local l,K={h(ah,0.38,14)},{h(ah,0.84,14)}I.hatch(n[1],n[2],s[1],s[2],l[1],l[2],K[1],K[2],4);dz({af,0.84,14,af,0.84,23,af,0.38,23,ah,0.38,14,ah,0.84,14})
end
aE(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aX(0.2,0.2,4,3,0,60);aX(0.4,0.2,4,3,0,50);c5(0.04,0.04,0.96,0.95);return 62
end
ag[14]=function()local a,c=h(0.56,0.7,0)I.path({a-20,c-12,a-22,c-20,a-18,c-19,a-13,c-12,a+12,c+3,a+16,c+7,a+10,c+7,a-18,c-9,a-20,c-12})
I.path({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});I.path({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3,a-6,c-2,a-15,c+8})I.mark({a-22,c-20,a-18,c-19,a-13,c-12,a+16,c+7,a+10,c+7,a-18,c-9});I.mark({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});I.mark({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3})
ar({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do ar({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
bT(0.14,0.1,0.42,0.34,10,10,'v',0);aX(0.78,0.26,3,3,0,22);return 30
end
ag[15]=function(F,F,F,cs)if not cs then I.smoke(0.74,0.6,38,9)end
aX(0.74,0.64,14,9,0,36);aX(0.3,0.72,14,9,0,34)aQ(0.16,0.14,0.7,0.4,20,2,6);aX(0.84,0.2,3,2,0,54);return 56
end
ag[16]=function()aX(0.48,0.48,11,13,26,40,'cone')ar({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aX(0.48,0.48,3,3,0,26)
bT(0.1,0.16,0.26,0.24,8,6,'u',1);ai(0.84,0.82,12);ai(0.14,0.82,13);return 68
end
ag[17]=function()for F,l in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,c=h(l[1],l[2],5);I.path({a-13,c,a+13,c,a,c-8,a,c+8});aX(l[1],l[2],15,15,0,5)end;bT(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
ag[18]=function(x)for F,l in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,c=h(l[1],l[2],0);local y=l[3]local m={a-y,c,a-y*0.6,c-y*0.5,a-y*0.3,c-y*0.45,a,c-y*0.8,a+y*0.3,c-y*0.55,a+y*0.7,c-y*0.4,a+y,c,a-y,c}I.path(m);for g=0,4 do local n=a-y*0.6+g*y*0.3;I.path({n,c-2-g%3*2,n+4,c-4-g%2*2,n+3,c-1})end
I.mark(m)end
return 18
end
ag[19]=function(x)local u=x%3==0 and 24 or 15
em(0.18,0.68,0.64,11)if u>20 then ck(0.16,0.22,0.7,0.64,u)else bA(0.16,0.22,0.7,0.64,u,8)end
if u>20 then aE(0.16,0.22,0.7,0.64,12,u,{nl=5,wh=5})end
aE(0.16,0.22,0.7,0.64,0,E(u,12),{nl=3,w=5,wh=4});if u<=20 then aE(0.16,0.22,0.7,0.64,12,u,{})end
ai(0.86,0.5,12);ai(0.5,0.9,10);return u+10
end
ag[21]=function()for F,l in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do cH(l[1],l[2],l[1]+0.32,l[2]+0.24,8,6,'u',2);ar({l[1],l[2]+0.24,0,l[1],l[2]+0.24,8});ar({l[1]+0.32,l[2]+0.24,0,l[1]+0.32,l[2]+0.24,8});aQ(l[1]+0.03,l[2]+0.05,l[1]+0.29,l[2]+0.2,4,1,0)end
return 22
end
ag.hall=function(x)I.flag(0.46,0.5,70,12);bA(0.37,0.42,0.57,0.62,46,24,2)local a,c=h(0.47,0.62,38);I.path({a-3,c-3,a+3,c,a+3,c+5,a-3,c+2,a-3,c-3,a,c+1,a+1,c-2})aE(0.37,0.42,0.57,0.62,10,46,{});bA(0.1,0.2,0.88,0.6,20,9)aE(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});ai(0.14,0.86,11);ai(0.86,0.84,12);return 82
end
ag.flat=function(x)aQ(0.18,0.22,0.82,0.54,60,9,7);ai(0.3,0.8,12);ai(0.7,0.82,13);I.car(0.5,0.94,x%2==0);return 62 end
ag.bc=function(x)aQ(0.3,0.24,0.66,0.58,76,12,6,3);aQ(0.16,0.18,0.86,0.76,9,1,8);ar({0.48,0.4,76,0.48,0.4,92});I.car(0.5,0.94,x%2==0);return 92 end
ag.sq=function()for g=0,3 do local n=0.8+g*1.57;ai(0.5+0.36*math.cos(n),0.5+0.36*math.sin(n),12)end;I.disc(0.5,0.5,9);I.disc(0.5,0.5,19);return 24 end
ag.bank=function()d0(0.22,0.2,0.78,0.72,22,10,5);I.car(0.5,0.92,true);return 40 end
ag.club=function(x)local n,s={h(0.2,0.62,22)},{h(0.66,0.62,22)}I.path({n[1],n[2],s[1],s[2],s[1],s[2]-9,n[1],n[2]-9,n[1],n[2],n[1]+3,n[2]-3,n[1]+6,n[2]-4,s[1]-5,s[2]-7,s[1]-3,s[2]-3});I.mark({n[1],n[2],s[1],s[2],s[1],s[2]-9,n[1],n[2]-9})
aQ(0.14,0.2,0.74,0.64,18,1,0);cG(0.42,0.64,9);ai(0.88,0.7,13);return 34
end
ag.church=function(x)ai(0.86,0.86,14);ai(0.9,0.5,13)if x%2==0 then I.cross(0.3,0.66,56,11);aX(0.3,0.66,8,8,34,46,'dome')else I.cross(0.3,0.66,66,10);bA(0.2,0.56,0.4,0.76,38,28,2)end
aE(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});cH(0.34,0.2,0.7,0.72,17,14,'v',3);aE(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ag.park=function(x)for F,l in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do ai(l[1],l[2],l[3])end
local a,c=h(0.52,0.56,0);I.path({a-6,c-2,a-1,c-2,a+4,c,a+9,c});I.path({a-10,c+2,a-4,c+3})I.disc(0.52,0.56,15,true);I.disc(0.52,0.56,18)for F,l in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do ai(l[1],l[2],l[3])end
return 26
end
local function f0(...)return(o.F[8001]or o.cold(8001,function()return I,du,bT,c5,aQ,ai end))(...)end
local function gN(x,gG)
local bi={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,l in ipairs(bi)do if not(gG and(g+x)%2==0 or I.lod>0 and g%3==2)then ai(l[1],l[2],15+(x*7+g*5)%7,(x+g*3)%5<3)end end
return 26
end
local function f2(x)local u=x%3
if u==0 then du(0.1,0.1,0.9,0.9,9)elseif u==1 then local m={};for g=0,9 do local v=0.1+g*0.09;local n,s=0.1,0.9;if g%2==1 then n,s=s,n end;for F,p in ipairs({n,v,0,s,v,0})do m[#m+1]=p end end;ar(m)else for g=0,2 do for k=0,2 do if(g+k)%2==0 then aX(0.22+g*0.28,0.22+k*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function gu(...)return(o.F[8002]or o.cold(8002,function()return I,h,dz,ar end))(...)end
local function e7(x)for g=0,3 do local a,c=h(0.25+(g*37+x*13)%50/100,0.25+(g*23+x*29)%55/100,0);I.path({a-4,c-4,a-1,c,a-1,c-6,a,c,a+3,c-5})end;return 6 end
local function gM(x)for g=0,2 do local a,c=h(0.3+g*0.2,0.7-g*0.22+(x+g)%3*0.1,0);I.path({a-12,c,a-7,c-2,a-2,c,a+3,c-2,a+8,c})end;return 2 end
local function gO()ar({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ar({0.3,0.3,55,0.3,0.3,34})
aE(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do ar({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
ar({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ar({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,c=h(0.46,0.86,0);I.path({a-9,c,a-3,c-5,a+3,c-5,a+9,c,a-9,c});return 60
end
local function gl(...)return(o.F[8003]or o.cold(8003,function()return b,du,bA,B,E,aQ,ai,aE end))(...)end
aS.KIND=ag
local function fZ(...)return(o.F[8004]or o.cold(8004,function()return I,ag,h,b,em,bS,aX,f0,c5,f2,cH,ar,B,gl,ac,gu,aQ,ai,aE,e7,gN,gO end))(...)end
local function gn(d,m,K,t,N)local x=ac(d*53+K*400+(t+9)*20+N+9,843,1000)if K==3 and N-t>=6 or K~=3 and(m.class or 1)<=2 and m.river and N-t>=8 then return gM(x)end
if x%3==0 then e7(x)end
end
local fh={[3]=1,[6]=1,hall=1}local function ci(...)return(o.F[8005]or o.cold(8005,function()return dl,d7,d8,b3,ce,I,bu,cg,fZ,ar,B,E,gn end))(...)end
function aS.draw(d,K,br)local l=aS.cache
if not l or l.plan~=br or l.d~=K or l.cid~=d then
local m=z.Cities()[d]
local O,dg
aS.cache=nil
for dN=0,3 do I.lod=dN;O,dg=ci(d,m,K,br);if#O<=800 then break end;O=nil;I.out={};b.tidy(true)end
I.lod=0
l={plan=br,d=K,cid=d,out=O,tall=dg}aS.cache=l
end
I.show(l.out)return l
end
function aS.spot(r)local t,N=(r-1)%bu,H((r-1)/bu);return d7+(t-N)*b3,d8+(t+N+1)*ce end
function aS.touch(a,c)local dg=aS.cache and aS.cache.tall or{}for d_=2*bu-2,0,-1 do
for t=B(0,d_-bu+1),E(bu-1,d_)do
local r=(d_-t)*bu+t+1
local fK,eu=aS.spot(r)local b5=math.abs(a-fK)if b5<=b3 and c<=eu+ce*(1-b5/b3)and c>=eu-B((dg[r]or 0)*(b5<b3*0.62 and 1 or 0),ce*(1-b5/b3))then return r end
end
end
end
function aS.pick(...)return(o.F[8006]or o.cold(8006,function()return aS,b3,ce,cg,b,H,B end))(...)end
function aS.label(r,x,ap)
local a,c=aS.spot(r)local p=15+H(utf8.len(x)*9.6)local db,cp=ad(a-H(p/2),2,478-p),c+ce-15
if cp+20>dl then cp=dl-20 end
b.cut(db,cp,p,19);b.box(db,cp,p,19)if ap then b.ink(db,cp,4,19)end
b.text(db+(ap and 5 or 2),cp,x,p-(ap and 6 or 4),16,true)end
function aS.named(j,dE)return fh[j.t=='obj'and j.k or j.t]and dE end
o.reg('townart',{reset=function()aS.cache=nil end})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,aw,w=b.World,b.Civic,b.Items,b.Town
local function R(v)return f(v[1],v[2])end
local function M()return b.elapsed or 0 end
local function a2(r)return-H(-r)end
local function ab(r)return b.Scene.dice(r)end
local L={gone={},job=nil,dir=nil}b.Works=L
local function bW(d)return b.Politics.mayorCid==d end
local function ap(d)local y=w.own[d];if not y then y={};w.own[d]=y end;return y end
function L.wage(d)return ad(P((X.meanWeeklyWage(z.Cities()[d])or 30)*0.75),14,50)end
local dm={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}L.MAN=dm
function L.razeMan(j)local g=j.t=='obj'and j.k or j.t=='own'and(j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.o.k=='lot'and(j.o.bk or j.o.b)or j.o.k)or j.t
if g=='house'then return 8+H((j.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[g]or B(4,a2((dm[g]or 16)/2))
end
function L.buildMat(d,ca)return P(ca*L.wage(d)*0.4)end
function L.razeMat(d,ca)return P(ca*L.wage(d)*0.1)end
function L.big(an)if an.pay=='city'then return nil end
if b.Block.large(an)then return 4 end
local i=an.fid and L.firm(an.fid)or not an.fid and an.a=='build'and(an.key=='shop'or an.key=='store')and w.firmNear(an.cid,an.i)
return i and b.Biz.size(i)or 1
end
function L.k(an)return L.big(an)or b.Politics.k(an.cid)end
local function eH(r)local x=1;while r/x>=1000 do x=x*10 end;return P(r/x)*x end
function L.usual(d,an)local r=an.mw*L.wage(d)*1.25+an.mat;return an.pay=='city'and eH(r*b.Politics.k(d))or P(r)end
function L.plan(...)return(o.F[8007]or o.cold(8007,function()return dm,L,w,b,a2,B,P end))(...)end
function L.comp(d,t)return P(E(w.landPrice(d,t)or 60,(aw.homePrice(z.Cities()[d])or 400)*2)*0.6)end
local fe={{{'0lA','0lA'},{'0lB','0lB'},{'0lC','0lC'},{'0lD','0lD'},{'0lE','0lE'}},
{{'0lF','0lF'},{'0lG','0lG'},{'0lH','0lH'},{'0lI','0lI'},{'0lJ','0lJ'}},{{'0lK','0lK'},{'0lL','0lL'},{'0lM','0lM'},{'0lN','0lN'},{'0lO','0lO'}},
}function L.offers(...)return(o.F[8008]or o.cold(8008,function()return fe,L,a2,H,B,E,eH,M,ac,P end))(...)end
local function bX(j,d)if j.py=='c'then local F,gK=b.Politics.ensureCityGov(d);return gK end
local i=L.firm(j.f)return b.person.cash+(i and B(0,i.cash)or 0)
end
local function dT(j,d,r)if j.py=='c'then b.Politics.treasury[d]=b.Politics.treasury[d]-r
else local i=L.firm(j.f);if i then b.Biz.payFrom(i,r)else b.person.cash=b.person.cash-r end end
end
function L.firm(bB)for r,i in ipairs(b.Biz and b.Biz.firms or{})do if i.id==bB then return i,r end end end
function L.away(i)local r=0
for F,j in pairs(w.own[i.cid]or{})do if j.w and j.cw and j.cw.f==i.id then r=r+j.cw.n end end
if i.b and i.b.cw then r=r+i.b.cw.n end
return E(r,i.workers or 0)end
function L.hands(d)local ba,b6
for F,i in ipairs(b.Biz and b.Biz.firms or{})do
if i.cid==d and not i.illegal and i.cond>0 then local r=(i.workers or 0)-L.away(i);if r>(b6 or 0)then ba,b6=i,r end end
end
return ba,b6 or 0
end
local ef=0.75
function L.crewWeeks(ca,r)return B(1,a2(ca/(r*ef)))end
function L.crew(d,t,K)local j=ap(d)[t]
if not j or not j.cw then return false end
local i=L.firm(j.cw.f)if not i or K>0 and(i.workers or 0)-L.away(i)<K then return false,f(-3033)end
if j.cw.n+K<0 then return false end
return o.tx(function()j.cw.n=j.cw.n+K;if j.cw.n>0 then j.w=L.crewWeeks(j.mw,j.cw.n)end;return true end)
end
function L.gains(d,g)local r=0
for F,j in pairs(w.own[d]or{})do if j.k=='m'and not j.w and j.s==tostring(g)then r=r+1 end end
local e=z.Cities()[d].services[g]return r,r*(e and not e.built and B(1,P(e.count/5))or 1)end
function L.loss(d,g)local m=z.Cities()[d]
local e=m.services and m.services[g]local bj,cl,dV=0,L.gains(d,g)for V,v in pairs(L.gone[d]or{})do if v and tonumber(V:match('^(%d+):'))==g then bj=bj+1 end end
local cm=e and not e.built and(bj>0 and w.plan(d).shown[g]or E(5,e.count))or 0
return bj>0 and ad((bj-cl)/B(1,cm),0,1)or 0,bj,cl,cm,dV
end
function L.lacks(d,g)return L.loss(d,g)>=1 end
local d5={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function L.anger(...)return(o.F[8009]or o.cold(8009,function()return d5,X,L,w,z,H,B,P end))(...)end
function L.mood(d)local r=0
for g,n in pairs(d5)do local x=L.loss(d,g);if x>0 then r=r-n[2]*x end end
return r
end
function L.social(d,t)local K=z.Cities()[d].d
local eN=B(1,K.pop)return 2+P(K.poor/eN*22),P((K.rich+K.middle*0.25)/eN*(t<=36 and 26 or 12))
end
function L.can(d,t,n)local j=w.plan(d)[t]if not bW(d)then return false end
if j.t=='obj'then
if X.private(j.k)then if b.Power.dirty()and n~='close'and n~='move'then return true end;return false,f(-3034)end
if j.k>=5 and j.k<=8 or j.k==14 then return false,f(-3035)end
return true
end
if n=='raze'and j.t=='house'then
local F,F,fA=b.Politics.ensureCityGov(d)
if(j.c or 5)>2 and fA<50 then return false,f(-3036)end
return true
end
if j.t=='own'then return j.o.k=='m'and not j.o.w end
return n=='raze'and(j.t=='park'or j.t=='church'or j.t=='ruin'or j.t=='wood'or j.t=='field')
end
local function cJ(j)return j.t=='obj'and j.k..':'..j.u or(j.t=='park'or j.t=='church')and j.t..':1'or nil end
local function de(d,V,v)L.gone[d]=L.gone[d]or{};L.gone[d][V]=v;if not next(L.gone[d])then L.gone[d]=nil end end
function L.drop(d,j)local g=cJ(j);if g then de(d,g,'x')end end
function L.close(...)return(o.F[8010]or o.cold(8010,function()return o,X,f,L,w,b,cJ,M,de end))(...)end
function L.start(...)return(o.F[8011]or o.cold(8011,function()return o,X,aw,f,L,R,w,b,a2,H,cJ,B,E,ap,dT,bX,de end))(...)end
function L.homeAt(d,t)local b6,r={},0
for F,u in ipairs(aw.props(d))do if u.at==t then return u elseif not(u.at and ap(d)[u.at]and ap(d)[u.at].k=='home')then b6[#b6+1]=u end end
for N=1,t do local a=ap(d)[N];if a and a.k=='home'and not a.w then local c9;for F,u in ipairs(aw.props(d))do if u.at==N then c9=true end end;if not c9 then r=r+1 end end end
return b6[r]end
function L.tick(d,j,ao)if not j.mw then j.w=j.w-1;return j.w<=0 end
local e8=j.k=='raze'and f(-2839)or w.ownName(j)local function _(x,df)b.log(f(-2846),e8..': '..x);if df and ao and not ao.stopReason then ao.stopReason=e8..': '..x end end
if j.cw then
local i=L.firm(j.cw.f)local r=i and E(j.cw.n,i.workers or 0)or 0
j.cw.n=r
if r<=0 then return false end
j.mw=B(0,j.mw-r*ef)if j.mw<=0 then return true end
j.w=L.crewWeeks(j.mw,r)return false
end
local l=j.ct
if not l then return false end
if not l.g then
l.g=1
if ab(1000)<=l.s*10 then
_(l.n..f(-3048),true)j.ct,j.st=nil,1
return false
end
end
local c3=E(l.q,l.r)if c3>0 then
if bX(j,d)<c3 then
if not l.w then l.w=1;_(f(-3049),true)end
return false
end
l.w=nil;dT(j,d,c3);l.r=l.r-c3
end
j.mw=B(0,j.mw-l.p)if j.mw>0 then
if not l.l and j.mw<=l.p and ab(100)<=l.e then
if l.r>0 then dT(j,d,E(l.r,B(0,bX(j,d))))end
_(l.n..f(-3050))
return true
end
j.w=B(1,a2(j.mw/l.p))return false
end
if not l.l and ab(100)<=l.d then
l.l=1
local r=ab(B(1,a2(l.t/2)))j.mw=r*l.p;j.w=r
_(l.n..f(-3051)..r..'.',true)return false
end
return true
end
function L.cleared(d,t,j)
if j.b=='wood'and j.to=='lot'then b.person.cash=b.person.cash+6 end
ap(d)[t]=j.to=='clear'and{k='clear'}or{k='lot',c=j.c}end
function L.moved(d,j)local t=j.mv
local eJ=w.plan(d)[t]local V=eJ and cJ(eJ)if V then de(d,V,'x')end
local r=B(4,E(8,j.rw or 8))
ap(d)[t]={k='raze',to='clear',py='c',mw=j.rw or 8,w=a2((j.rw or 8)/r),ct={n=f(-3052),p=r,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}j.mv,j.rw=nil,nil
end
local function dx(m,K)local d=m.id
if m.ghost or not d then return end
local bo,bc,bp=0,0,0
local bV={}for V,v in pairs(L.gone[d]or{})do local g=tonumber(V:match('^(%d+):'));if g then if not X.private(g)then bV[g]=true end elseif V=='park:1'and v then bp=bp-1 end end
for F,j in pairs(w.own[d]or{})do
if j.k=='m'and not j.w then
local g=tonumber(j.s)
if g and not X.private(g)then bV[g]=true elseif j.s=='park'then bp=bp+1 end
end
end
for g in pairs(bV)do
local aL,bj,cl,cm,dV=L.loss(d,g)if cl>0 and not m.services[g]then X.newService(m,g)end
local e=m.services[g]if e then
if e.built then X.setOpen(m,g,cl)else X.setOpen(m,g,(bj>=cm and 0 or a2(e.open*(1-bj/cm)))+dV)end
end
local bC=B(0,cl-bj)if g==3 then bo=bo+bC*(cm==0 and 3 or 1)-aL*4 elseif g==22 then bo=bo+bC-aL
elseif g==4 or g==11 then bc=bc+bC-aL*(g==4 and 3 or 2)elseif g==15 then bo=bo-aL;bc=bc-aL*2
elseif g==16 then bp=bp+bC-aL*3;bo=bo-aL
elseif g==17 or g==18 then bp=bp+bC-aL*(g==17 and 4 or 3)end
end
for V,a3 in pairs(w.fix[d]or{})do
if M()-a3<360 then
local g=tonumber(V:match('^%d+'))if g==3 or g==22 then bo=bo+0.5 elseif g==4 or g==11 then bc=bc+0.5 elseif g>=15 and g<=18 then bp=bp+0.5 end
end
end
if next(bV)then w.touch()end
local function aa(i,r)if r~=0 then K[i]=ad((K[i]or 5)+H(E(3,r)+0.5),0,10)end end
aa('care',bo);aa('safe',bc);aa('clean',bp)end
function L.tender(an)L.job=an;b.err=nil;b.screen='tender'end
local function gI(...)return(o.F[8012]or o.cold(8012,function()return f,R,w,b end))(...)end
local function fY(...)return(o.F[8013]or o.cold(8013,function()return f,L,R,w,b,ap,bX,gI end))(...)end
local function fT(...)return(o.F[8014]or o.cold(8014,function()return X,f,L,w,b,z,cJ,bW end))(...)end
o.reg('works',{reset=function()L.gone,L.job={},nil end,city_mod=dx,extra=function()return{g=L.gone}end,setExtra=function(a)L.gone,L.job=a.g or{},nil;if next(L.gone)and#z.Cities()>0 then X.refresh();w.touch()end end,
screens={tender=fY,orders=fT},})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,aj,aw,ax=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function R(v)return f(v[1],v[2])end
local function fv(e)return b.Town and b.Town.word(e)or''end
local as={sold={},seen={}}b.Market=as
local function M()return b.elapsed or 0 end
local cY={{1,'cart',{'0me','0me'},1890,2100,22,1.5,1.1,0,0,10,15,{'0mf','0mf'}},{2,'cart',{'0mg','0mg'},0,1960,38,2.0,1.7,0,0,60,90,{'0mh','0mh'}},
{3,'cart',{'0mi','0mi'},0,1945,66,1.5,1.1,0,0,40,60,{'0mj','0mj'}},{4,'cart',{'0mk','0mk'},0,1945,88,2.1,1.8,0,0,120,190,{'0ml','0ml'}},
{5,'car',{'0mm','0mm'},1910,1930,260,1.1,0.75,14,18,90,140,{'0mn','0mn'}},{6,'car',{'0mo','0mo'},1928,1952,340,1.0,0.6,18,20,110,170,{'0mp','0mp'}},{7,'car',{'0mq','0mq'},1932,1960,620,0.9,0.5,24,24,120,190,{'0mr','0mr'}},
{8,'car',{'0ms','0ms'},1924,1962,480,1.2,0.8,9,26,320,520,{'0mt','0mt'}},{9,'car',{'0mu','0mu'},1920,2100,140,0.9,0.55,12,12,15,20,{'0mv','0mv'}},
{10,'car',{'0mw','0mw'},1954,1986,420,0.9,0.45,15,24,120,200,{'0mx','0mx'}},{11,'car',{'0my','0my'},1947,2100,560,0.8,0.6,4,28,170,260,{'0mz','0mz'}},
{12,'car',{'0m+','0m+'},1958,1992,250,1.0,0.55,20,16,70,110,{'0m-','0m-'}},{13,'car',{'0n0','0n0'},1978,2100,720,0.8,0.35,16,30,140,230,{'0n1','0n1'}},{14,'car',{'0n2','0n2'},1960,2100,900,1.0,0.6,8,36,650,1100,{'0n3','0n3'}},
{15,'boat',{'0n4','0n4'},0,2100,30,2.2,2.2,0,0,40,60,{'0n5','0n5'}},{16,'boat',{'0n6','0n6'},0,2100,74,1.4,1.4,0,0,70,110,{'0n7','0n7'}},{17,'boat',{'0n8','0n8'},1918,2100,280,0.8,0.8,0,0,90,140,{'0n9','0n9'}},
}as.CARS=cY
local fm={cart=2,car=6,boat=15}function ax.spec(v)return cY[v.m or fm[v.kind]or 2]end
function ax.name(v)local x=cY[v.m or 0]return x and R(x[3])or v.kind=='car'and f(-3146)or v.kind=='cart'and f(-3147)or f(-3148)
end
function ax.hexHours(v,dG)local x=ax.spec(v);return x[dG and 8 or 7]end
function ax.tank(v)return B(1,ax.spec(v)[10])end
function ax.fixCost(v)local ga=aw.ownedHome[z.S(b.hero)or 0]return B(4,P(ax.spec(v)[6]*0.045*(b.Home.has(ga,'garage')and 0.5 or 1)))
end
function ax.value(v)return B(3,P(ax.spec(v)[6]*(0.1+0.055*v.cond)))end
local function eo(K)return H(M()/K)+(b.year or 0)*3 end
local fw={{'0nD','0nD'},{'0nE','0nE'},{'0nF','0nF'},{'0nG','0nG'},{'0nH','0nH'},{'0nI','0nI'},{'0nJ','0nJ'},{'0nK','0nK'}}
function as.vehicles(...)return(o.F[8015]or o.cold(8015,function()return cY,as,b,z,fw,eo,B,E,ac,P end))(...)end
function as.sharp(q)return aj.craftLevel(q,6)>=20 or aj.craftLevel(q,19)>=20 end
function as.buyVehicle(...)return(o.F[8016]or o.cold(8016,function()return o,f,as,R,ax,b,H,B,M end))(...)end
function as.sellVehicle(v)local cI=ax.value(v)return o.tx(function()b.person.cash=b.person.cash+cI
for g,A in ipairs(ax.vehicles)do if A==v then table.remove(ax.vehicles,g);break end end
ax.activeVid=0;ax.syncHere();z.updateRoutes()b.err=f(-2823)..b.dollars(cI)..'.'return true
end)end
local function fI(...)return(o.F[8017]or o.cold(8017,function()return b,z,H end))(...)end
local function fO(...)return(o.F[8018]or o.cold(8018,function()return o,f,as,R,b,z,fI,H,M end))(...)end
local cd={{{'0nd','0nd'},0.30,1,false,{},1,{'0ne','0ne'},{{1}}},
{{'0nf','0nf'},0.62,2,false,{},2,{'0ng','0ng'},{{2}}},{{'0nh','0nh'},0.55,2,true,{garden=1},1,{'0ni','0ni'},{{2},{1,1}}},
{{'0nj','0nj'},1.0,3,true,{},1,{'0nk','0nk'},{{2,1},{3}}},{{'0nl','0nl'},1.15,4,false,{books=1},3,{'0nm','0nm'},{{4}}},{{'0nn','0nn'},1.3,4,true,{work=1},1,{'0no','0no'},{{4},{2,2},{3,1}}},
{{'0np','0np'},2.6,8,true,{stove=1,books=1,garden=1},2,{'0nq','0nq'},{{4,4},{3,3,2}}},{{'0nr','0nr'},0.95,6,true,{},1,{'0ns','0ns'},{{6}}},
{{'0nt','0nt'},2.4,10,true,{stove=1},2,{'0nu','0nu'},{{5,5}}},{{'0nv','0nv'},3.0,12,true,{pipes=1},3,{'0nw','0nw'},{{3,3,3,3},{4,4,4}}},
{{'0nx','0nx'},0.9,3,true,{},1,{'0ny','0ny'},{{1,1,1},{1,1,1,1}}},}as.HOMES=cd
function as.homeName(u)return u and u.tp and cd[u.tp]and R(cd[u.tp][1])or f(-3197)end
function as.hasYard(u)return not u.tp or cd[u.tp]==nil or cd[u.tp][4]end
function as.homes(...)return(o.F[8019]or o.cold(8019,function()return cd,aw,as,z,eo,B,E,ac,P end))(...)end
function as.buyHome(...)return(o.F[8020]or o.cold(8020,function()return o,X,aw,f,as,R,b,z,B,M,P end))(...)end
local function ey(a,c,bm,bH)b.House.facade(a,c,bm,bH)end
local function fQ(...)return(o.F[8021]or o.cold(8021,function()return f,as,R,b,z,ey end))(...)end
local function fP(...)return(o.F[8022]or o.cold(8022,function()return o,aw,f,as,fv,b,z,ey,B,P end))(...)end
o.reg('market',{reset=function()as.sold,as.seen={},{}end,week_end=function()for F,m in ipairs({as.sold,as.seen})do for g,K in pairs(m)do if M()-K>60 then m[g]=nil end end end
for F,v in ipairs(ax.vehicles)do
local u=aw.ownedHome[z.S(v.hex)or 0]if not b.Home.has(u,'garage')then
v.wear=(v.wear or 0)+1
if v.wear>=20 then v.wear=0;v.cond=B(1,v.cond-1)end
end
end
end,extra=function()local e6,ez={},{}for F,v in ipairs(ax.vehicles)do e6[v.id]={m=v.m,w=v.wear}end
for d,u in pairs(aw.ownedHome)do ez[d]={t=u.tp,f=u.f,m=u.mode,r=u.r,a=u.at}end
return{v=e6,h=ez,s=as.sold,e=as.seen}end,setExtra=function(a)as.sold,as.seen=a.s or{},a.e or{}for F,v in ipairs(ax.vehicles)do local n=a.v and a.v[v.id];if n then v.m,v.wear=n.m,n.w end end
for d,n in pairs(a.h or{})do local u=aw.ownedHome[d];if u then u.tp,u.f,u.mode,u.r,u.at=n.t,n.f,n.m,n.r,n.a end end
end,screens={cars=fO,homes=fQ,estate=fP},})
end
do
local b=o.V
local I,aK=b.Iso,b.Home
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,aw=b.World,b.Items
local function R(v)return f(v[1],v[2])end
local T={f=1,c=1,up=nil,pick=false}
b.House=T
local C,aY,ai=I.path,I.mark,I.tree
local function U(a,c,p,u)C({a,c,a+p,c,a+p,c+u,a,c+u,a,c});aY({a,c,a+p,c,a+p,c+u,a,c+u})end
local function W(a,c,p,u)local q,by={},false
if p>=u then for g=0,u-1 do local n,s=a,a+p-1;if by then n,s=s,n end;by=not by;q[#q+1]=n;q[#q+1]=c+g;q[#q+1]=s;q[#q+1]=c+g end
else for g=0,p-1 do local n,s=c,c+u-1;if by then n,s=s,n end;by=not by;q[#q+1]=a+g;q[#q+1]=n;q[#q+1]=a+g;q[#q+1]=s end end
C(q);aY({a,c,a+p-1,c,a+p-1,c+u-1,a,c+u-1})end
local function bd(a,c,p,u,bn)I.hatch(a,c,a+p,c,a+p,c+u,a,c+u,bn or 3)end
local function aC(a,c,p,u,bn)I.hatch(a,c,a,c+u,a+p,c+u,a+p,c,bn or 3)end
local function aU(a,c,y)local q,by={},false
for g=-y,y do local k=H((y*y-g*g)^0.5+0.5);local n,s=a-k,a+k;if by then n,s=s,n end;by=not by;q[#q+1]=n;q[#q+1]=c+g;q[#q+1]=s;q[#q+1]=c+g end
C(q);aY({a-y,c-y,a+y,c-y,a+y,c+y,a-y,c+y})end
local function aB(a,c,y)local q={};for g=0,10 do local n=g*math.pi/5;q[#q+1]=a+y*math.cos(n);q[#q+1]=c+y*math.sin(n)end;C(q)end
local function aA(a,e,eY)aU(a,e-(eY and 15 or 20),2)if eY then W(a-2,e-12,5,7);C({a+2,e-6,a+7,e-6,a+7,e,a+8,e,a+8,e-7,a+2,e-7})
else W(a-2,e-17,5,9);C({a-2,e-8,a-2,e,a-1,e,a-1,e-8,a+2,e-8,a+2,e,a+1,e,a+1,e-8})end
end
local function eM(a,c,p,u)C({a+2,c+u-3,a+p*0.4,c+4,a+p*0.6,c+u-5,a+p*0.75,c+5,a+p-2,c+u-3});U(a,c,p,u)end
local function cV(a,c,p,u)C({a+p/2,c,a+p/2,c+u,a+p/2,c+u*0.4,a,c+u*0.4,a+p,c+u*0.4})
C({a+1,c,a+4,c+u*0.5,a+1,c+u,a+2,c,a+1,c+u});C({a+p-1,c,a+p-4,c+u*0.5,a+p-1,c+u,a+p-2,c,a+p-1,c+u})U(a,c,p,u);C({a-2,c+u+1,a+p+2,c+u+1})end
local function gh(a,c,r)C({a,c,a,c+r,a-5,c+r+5,a+5,c+r+5,a,c+r,a-3,c+r+4,a+3,c+r+4})end
local aJ={}T.DRAW=aJ
function aJ.bed(a,p,m,e,x)local s=E(p-4,46)W(a+2,e-20,3,20);U(a+5,e-15,9,5);bd(a+15,e-14,s-18,8,3);U(a+5,e-14,s-6,9);W(a+s-2,e-12,2,12);C({a+5,e-4,a+s-2,e-4})if p>58 then U(a+p-12,e-11,10,11);C({a+p-7,e-11,a+p-7,e-16,a+p-11,e-16,a+p-9,e-22,a+p-5,e-22,a+p-3,e-16,a+p-7,e-16})end
cV(a+H(p/2)-7,m+6,15,17)end
function aJ.kitchen(...)return(o.F[8023]or o.cold(8023,function()return U,C,aB,W end))(...)end
function aJ.living(...)return(o.F[9001]or o.cold(9001,function()return b,H,U,E,C,aA,eM,aC,bd end))(...)end
function aJ.books(...)return(o.F[9002]or o.cold(9002,function()return H,U,B,C,aA end))(...)end
function aJ.work(...)return(o.F[9003]or o.cold(9003,function()return U,E,C,W end))(...)end
function aJ.nursery(...)return(o.F[9004]or o.cold(9004,function()return aU,H,U,E,C,W end))(...)end
function aJ.gym(a,p,m,e,x)local l=a+13
C({l,m,l,m+12});U(l-6,m+12,12,26);bd(l,m+13,6,24,2);aA(a+29,e)if p>46 then local k=a+p-13;W(k-2,e-6,3,6);W(k+8,e-6,3,6);C({k,e-3,k+9,e-3})end
C({a+p-12,m+8,a+p-12,e-12,a+p-4,e-12,a+p-4,m+8,a+p-4,m+14,a+p-12,m+14,a+p-12,m+20,a+p-4,m+20,a+p-4,m+26,a+p-12,m+26})
end
function aJ.office(a,p,m,e,x)local s=E(p-6,44)aA(a+12,e-1,true);U(a+23,e-22,12,6);C({a+25,e-22,a+25,e-28,a+33,e-28,a+33,e-22})W(a+16,e-16,s-14,3);U(a+s-10,e-13,11,12);C({a+s-10,e-7,a+s+1,e-7});C({a+18,e-13,a+18,e})
eM(a+H(p/2)-13,m+7,26,15)end
function aJ.rent(a,p,m,e,x)local s=E(p-14,36)W(a+2,e-16,2,16);U(a+4,e-13,7,4);U(a+4,e-11,s-4,6);bd(a+12,e-11,s-13,5,4);C({a+s,e-5,a+s,e})U(a+p-11,e-9,10,9);C({a+p-8,e-9,a+p-8,e-12,a+p-4,e-12,a+p-4,e-9})
if x%2==0 then aA(a+p-6,e-10)end
cV(a+H(p/2)-8,m+6,15,16)end
function aJ.dorm(a,p,m,e,x)local r=p>62 and 2 or 1
local s=r==2 and H((p-8)/2)or E(p-4,46)for g=0,r-1 do
local k=a+2+g*(s+4)for N=0,1 do
local c=e-6-N*20
U(k+3,c-7,7,4);U(k+2,c-4,s-4,5)
if(x+g+N)%3~=0 then aU(k+8,c-8,2);bd(k+12,c-9,s-17,6,2);C({k+11,c-4,k+12,c-9,k+s-5,c-8,k+s-3,c-4})end
end
W(k,e-36,2,36);W(k+s-2,e-36,2,36)end
end
function aJ.shop(a,p,m,e,x)local s=E(p-6,40)aA(a+s-8,e-10);U(a+8,e-24,10,3);C({a+13,e-21,a+13,e-17})
W(a+3,e-17,s,2);aC(a+4,e-14,s-2,14,5);U(a+4,e-15,s-2,15)for g=0,1 do
local c=m+13+g*12
for k=0,H((p-8)/8)-1 do local u=4+(k*3+g+x)%4;if(k+g)%3==0 then W(a+4+k*8,c-u,5,u)else U(a+4+k*8,c-u,5,u)end end
C({a+2,c,a+p-3,c,a+p-3,c+1,a+2,c+1})
end
end
function aJ.plant(a,p,m,e,x)local l=a+16
aB(l,e-22,10);aB(l,e-22,4);for g=0,3 do local n=g*math.pi/4;C({l-10*math.cos(n),e-22-10*math.sin(n),l+10*math.cos(n),e-22+10*math.sin(n)})end
C({l-4,e-32,a+p-14,m+9,a+p-12,m+13,l+8,e-14});aB(a+p-12,m+10,4)
U(a+4,e-12,24,12);bd(a+5,e-11,22,10,3)if p>42 then aA(a+p-12,e)end
if p>60 then U(a+p-32,e-8,9,8);U(a+p-30,e-15,8,7)end
end
function aJ.bath(...)return(o.F[9005]or o.cold(9005,function()return aU,H,U,E,C,aA,W end))(...)end
function aJ.garage(...)return(o.F[9006]or o.cold(9006,function()return aU,H,U,aY,E,C,aB,W end))(...)end
function aJ.hall(a,p,m,e,x)U(a+2,e-46,20,46);U(a+6,e-40,12,14);U(a+6,e-20,12,14);aU(a+19,e-22,1)if p>44 then
C({a+p-12,e,a+p-12,e-44,a+p-18,e-48,a+p-12,e-40,a+p-6,e-48});C({a+p-17,e,a+p-7,e})bd(a+p-22,e-40,8,22,2);C({a+p-22,e-40,a+p-18,e-46,a+p-14,e-40,a+p-14,e-18,a+p-22,e-18,a+p-22,e-40})end
if p>62 then U(a+28,e-44,11,22);C({a+30,e-30,a+37,e-40})end
end
function aJ.empty(a,p,m,e,x)C({a+p-14,e,a+p-9,e-34,a+p-8,e-34,a+p-3,e,a+p-8,e-34,a+p-6,e-14,a+p-12,e-14,a+p-10,e-24,a+p-7,e-24,a+p-5,e-6,a+p-13,e-6})U(a+8,e-8,9,8);C({a+8,e-8,a+12,e-14,a+17,e-8})C({a,m+8,a+8,m,a,m+4,a+4,m,a,m+12,a+12,m})
end
local a6,cg=404,88
local at
local function cn(u)local y=aK.rooms(u)local aR=0
for F,i in ipairs(y)do aR=B(aR,#i)end
local bH=b.Market.hasYard(u)local aN=E(90,H(330/aR))local aO=E(76,H((a6-cg-(bH and 62 or 52))/#y))local a5=240-H(aR*aN/2)
return y,aR,aN,aO,a5,bH
end
local function gs(...)return(o.F[9007]or o.cold(9007,function()return b,H,U,aY,E,C,aB,bd,W end))(...)end
local function ci(...)return(o.F[9008]or o.cold(9008,function()return a6,aJ,aK,I,b,H,gh,cn,aY,E,C,gs,bd,W,ai end))(...)end
local function V(u,d)local m={d,u.cond,b.year,u.tp or 0,u.tenant and 1 or 0}
for F,i in ipairs(aK.rooms(u))do m[#m+1]=table.concat(i,',')end
for F,Q in ipairs(aK.UP)do m[#m+1]=u.up and u.up[Q[1]]and'1'or'0'end
return table.concat(m,';')end
function T.facade(...)return(o.F[9009]or o.cold(9009,function()return b,H,B,E end))(...)end
local function bC(a,c,bb)
b.cut(a,c,36,36);b.box(a,c,36,36);b.box(a+1,c+1,34,34);b.ink(a+9,c+16,18,4);b.ink(a+16,c+9,4,18)b.hit(a,c,36,36,bb,'+')end
function T.screen(u,d)local y,aR,aN,aO,a5,bH=cn(u)local q,m=b.person,z.Cities()[d]if T.h~=u then T.h,T.f,T.c,T.up,T.pick,T.add=u,1,1,nil,false,nil end
T.f=ad(T.f,1,#y);T.c=ad(T.c,1,#y[T.f])b.header(b.Market.homeName(u),z.title(m)..f(-3210)..u.cond..f(-3243)..aK.total(u)..(bH and f(-3244)or''))local g=V(u,d)
if not at or at.k~=g then at={k=g,out=ci(u,d)}end
local dS=b.oy
b.oy=0
I.show(at.out)for i,aP in ipairs(y)do for l in ipairs(aP)do
local a,c=a5+(l-1)*aN,a6-i*aO
if not T.up and not T.add and i==T.f and l==T.c then for k=3,5 do b.box(a+k,c+k,aN-2*k,aO-2*k)end end
b.hit(a,c,aN,aO,function()T.f,T.c,T.up,T.add,T.pick=i,l,nil,nil,false end,'room '..i..':'..l)end end
if bH then for i=1,#y+1 do if aK.canAdd(u,i)then
local r=y[i]and#y[i]or 0
local a,c=a5+r*aN+(i==1 and 8 or H(aN/2)-18),a6-i*aO+H(aO/2)-18
if i==#y+1 then a,c=a5-46>4 and a5-46 or 6,B(88,a6-#y*aO-38)elseif i==1 then a=E(438,a)end
bC(a,c,function()T.add,T.up,T.pick=i,nil,false end)end end end
b.oy=dS
if T.pick then
local N=0
for F,K in ipairs(aK.ROOMS)do if bH or not K[7]then
N=N+1
local a,c=8+(N-1)%2*234,412+H((N-1)/2)*39
b.btn(a,c,230,37,R(K[2])..' · $'..K[3],function()if aK.setRoom(u,T.f,T.c,K[1])then T.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local r=0
for F,Q in ipairs(aK.UP)do
if bH or Q[1]~='garden'then
local a,c=8+r%4*117,412+H(r/4)*40
local gd=u.up and u.up[Q[1]]local au=({stove=f(-3245),garden=f(-3246),furn=f(-3247),power=f(-3248),pipes=f(-2765)})[Q[1]]b.box(a,c,113,37);if T.up==Q[1]then b.box(a+1,c+1,111,35);b.box(a+2,c+2,109,33)end
b.text(a+4,c+8,au..(gd and' ●'or' $'..Q[3]),105,17,true)b.hit(a,c,113,37,function()T.up,T.add=Q[1],nil end,au)r=r+1
end
end
local c=r>4 and 498 or 460
if T.add and aK.canAdd(u,T.add)then
local l=aK.addCost(d,T.add)b.bold(16,c,T.add==#y+1 and f(-3249)or T.add==1 and f(-3250)or f(-3251)..T.add,448,21)
b.wrap(f(-3252),c+27,444,21,2)b.btn(8,c+76,464,56,f(-3253)..b.dollars(l),function()
local i=T.add
if aK.addRoom(u,d,i)then T.f,T.c,T.add=i,#u.r[i],nil end
end)elseif T.up then
local Q
for F,A in ipairs(aK.UP)do if A[1]==T.up then Q=A end end
b.bold(16,c,aK.upName(Q,d),448,21)b.wrap(b.upper(R(Q[4]))..(Q[5]and b.year<Q[5]and f(-3254)..Q[5]..f(-3255)or'')..'.',c+27,444,21,2)
if u.up and u.up[Q[1]]then b.text(16,c+90,f(-3256),448,19)else b.btn(8,c+76,464,56,f(-3257)..Q[3],function()aK.buildKey(Q[1])end)end
else
local aH=y[T.f][T.c]local K
for F,A in ipairs(aK.ROOMS)do if A[1]==aH then K=A end end
b.bold(16,c,aK.roomName(aH)..(#y>1 and f(-3258)..T.f or''),448,21)b.wrap(K and b.upper(R(K[4]))..'.'or f(-3259),c+27,444,21,2)
local ew=aH=='work'and not u.tenant and u==aw.ownedHome[d]b.btn(8,c+76,ew and 228 or 464,56,K and f(-3260)or f(-3261),function()T.pick=true end)if ew then b.btn(244,c+76,228,56,f(-3262),aK.evening)end
local eA=aK.roomIncome(u,m)b.text(16,c+142,eA>0 and f(-3263)..eA..f(-3264)or bH and f(-3265)or f(-3266),448,17)
end
b.bottom(b.go('estate'))end
T.pen={frame=U,solid=W,shade=bd,rows=aC,ball=aU,ring=aB,person=aA,window=cV,plus=bC,DRAW=aJ}T.layout,T.build,T.BASE=cn,ci,a6
function T.forget()at=nil end
o.reg('house',{reset=function()at=nil;T.h=nil end})
end
do
local b=o.V
local T,al,a9,I=b.House,b.Biz,b.Works,b.Iso
if not(T and al and a9)then return end
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local a2=math.ceil
local f=b.L
local z,w=b.World,b.Town
local function R(v)return f(v[1],v[2])end
local h={f=1,c=1}b.Plant=h
local bl=T.pen
local U,W,bd,aC,aU,aB,aA,cV,bC=bl.frame,bl.solid,bl.shade,bl.rows,bl.ball,bl.ring,bl.person,bl.window,bl.plus
local C,aY=I.path,I.mark
local eg,d9=6,4
local ee={2,12,6,12,12,[9]=12}function h.limit(i)return ee[i.fmt]or 0 end
function h.has(i)return i~=nil and not i.illegal and ee[i.fmt]~=nil end
local fc={{'store',{'0p3','0p3'},{'0p4','0p4'},{'0p5','0p5'},0.10},
{'office',{'09f','09f'},{'0p6','0p6'},{'0p7','0p7'},0.12},{'canteen',{'09Q','09Q'},{'0p8','0p8'},{'0p9','0p9'},0.10},
{'fix',{'0pA','0pA'},{'0pB','0pB'},{'0pC','0pC'},0.12},{'power',{'0pD','0pD'},{'0pE','0pE'},{'0pF','0pF'},0.16},
{'lab',{'0pG','0pG'},{'0pH','0pH'},{'0pI','0pI'},0.18},{'dock',{'0pJ','0pJ'},{'0pK','0pK'},{'0pL','0pL'},0.12},
{'show',{'0pM','0pM'},{'0pN','0pN'},{'0pO','0pO'},0.10},}local fg,fn={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cZ={{'bread',{'0pP','0pP'},'loaf',0.10,0,1.15,1},{'meat',{'0pQ','0pQ'},'sausage',0.14,1,1.05,1},{'fruit',{'0pR','0pR'},'apple',0.08,0,1.05,1},{'wear',{'05E','05E'},'coat',0.16,2,0.9,1},
{'shoes',{'0pS','0pS'},'boot',0.16,2,0.85,1},{'ware',{'0pT','0pT'},'pot',0.12,1,0.95,1},{'toys',{'0pU','0pU'},'ball',0.12,1,0.85,2},{'beauty',{'0pV','0pV'},'bottle',0.16,3,0.75,2},
{'furn',{'0ol','0ol'},'chair',0.22,4,0.65,2},{'tech',{'0pW','0pW'},'radio',0.28,5,0.7,2,1925},{'jewel',{'0pX','0pX'},'watch',0.34,7,0.5,3},{'cafe',{'0pY','0pY'},'cup',0.14,1,1,1},
}local fj={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local a7,b1={},{}for F,K in ipairs(cZ)do a7[K[1]]=K end
for F,K in ipairs(fc)do b1[K[1]]=K end
local cf={a=1,b=2,c=3}
local ff={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local fo={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local ea={{{'0pZ','0pZ'},{'0pa','0pa'},{'0pb','0pb'},{'0pc','0pc'}},
{{'0pd','0pd'},{'0pe','0pe'},{'0pf','0pf'},{'0pg','0pg'}},{{'0ph','0ph'},{'0pi','0pi'},{'0pj','0pj'},{'0pk','0pk'}},
{{'0pl','0pl'},{'0pm','0pm'},{'0pn','0pn'},{'0po','0po'}},{{'0pp','0pp'},{'0pq','0pq'},{'0pr','0pr'},{'0ps','0ps'}},
}local fr={{'0pt','0pt'},{'0pu','0pu'},{'0pv','0pv'}}function h.gears(i)return al.retail(i)and fo or ff end
function h.gearName(i,r)return R((al.retail(i)and fr or ea[i.prof or 1]or ea[1])[r])end
local function bs(x)local g,e=x:match('^(%a+)(%d*)$');return g,tonumber(e)or 1 end
h.split=bs
function h.works(g)return cf[g]~=nil or a7[g]~=nil end
function h.name(i,g)if g=='empty'then return f(-3322)end
if cf[g]then local s=al.branchDef(i.prof or 1);return(b.ru and s[6]or s[7])[cf[g]]end
return R((a7[g]or b1[g])[2])end
local fs={'ware','wear','furn','bread','tech'}local function a4(i)return al.FORMATS[i.fmt][4]end
function h.rooms(...)return(o.F[9010]or o.cold(9010,function()return al,cZ,h,fs,b,ad end))(...)end
function h.total(i)local r=0;for F,y in ipairs(h.rooms(i))do r=r+#y end;return r end
function h.sync(i)local r=0
for F,y in ipairs(i.r)do for F,x in ipairs(y)do if h.works(bs(x))then r=r+1 end end end
i.level=B(1,r);i.st=nil
end
function h.stats(...)return(o.F[9011]or o.cold(9011,function()return al,a7,h,b,z,a2,B,E,P,bs end))(...)end
function h.line(i)local O,eU={},{}for F,aP in ipairs(h.rooms(i))do for F,A in ipairs(aP)do local g=bs(A);if h.works(g)and not eU[g]then eU[g]=true;O[#O+1]=h.name(i,g)end end end
return table.concat(O,', ')end
local function bX(i)return b.person.cash+B(0,i.cash)end
local function e_(i,r,bb)if bX(i)<r then b.err=f(-1073)..b.dollars(r)..f(-3323);return false end
return o.tx(function()al.payFrom(i,r);bb();h.sync(i);return true end)end
local function aL(i,g)if cf[g]then return 0.10+0.05*cf[g]end
return a7[g]and a7[g][4]or b1[g][5]end
function h.roomCost(i,g)return B(6,P(a4(i)*aL(i,g)))end
function h.gearCost(i,e)return B(5,P(a4(i)*h.gears(i)[e][6]))end
function h.setRoom(i,n,l,g)local aP=h.rooms(i)[n]if not aP or not aP[l]or not(h.works(g)or b1[g])then return false end
local bP=bs(aP[l])if bP==g then return false end
if a7[g]and a7[g][8]and b.year<a7[g][8]then b.err=f(-3324)..a7[g][8]..f(-2688);return false end
if h.works(bP)and not h.works(g)and h.stats(i).n<=1 then b.err=f(-3325);return false end
return e_(i,h.roomCost(i,g),function()aP[l]=h.works(g)and g.. 1 or g end)
end
function h.setGear(i,n,l,e)local aP=h.rooms(i)[n]local g,bP=bs(aP and aP[l]or'empty')local k=h.gears(i)[e]if not h.works(g)or not k or bP==e then return false end
if b.year<k[7]then b.err=f(-3326)..k[7]..f(-2688);return false end
return e_(i,h.gearCost(i,e),function()aP[l]=g..e;i.cond=E(10,i.cond+1)b.log(f(-1119),i.name..': '..b.lower(h.gearName(i,e))..', '..b.lower(h.name(i,g))..'.')end)end
function h.canAdd(i,n)local y=h.rooms(i)if h.total(i)>=h.limit(i)or i.b then return false end
if n==#y+1 then return n<=d9 and h.limit(i)>2 end
return y[n]~=nil and#y[n]<(n==1 and eg or#y[n-1])end
function h.job(i,n)local r=h.total(i)local l=P(a4(i)*0.36*(1+0.12*(r-1))*(n>1 and 1.15 or 1))local s=i.b
if s then return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=s.fl,mw=B(1,a2(s.mw)),mat=0}end
return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=n,mw=B(3,P(l*0.5/a9.wage(i.cid))),mat=P(l*0.3)}end
function h.begin(...)return(o.F[9012]or o.cold(9012,function()return o,al,f,h,R,b,a9,a2,bX end))(...)end
local function eO(i,n,aI)local y=h.rooms(i)if n>1 and(not y[n-1]or#(y[n]or{})>=#y[n-1])then n=1 end
y[n]=y[n]or{}
y[n][#y[n]+1]=aI
h.sync(i)end
function h.grow(...)return(o.F[9013]or o.cold(9013,function()return al,cZ,d9,h,eg,eO,bs end))(...)end
function h.shrink(i)local y=h.rooms(i)if h.total(i)<2 then return end
local cw=y[#y]local g=bs(cw[#cw])if h.works(g)and h.stats(i).n<=1 then return end
table.remove(cw);if#cw==0 then y[#y]=nil end
h.sync(i)end
local function bZ(F,ao)for F,i in ipairs(al.firms)do
if i.b and i.cond>0 and a9.tick(i.cid,i.b,ao)then
eO(i,i.b.fl,'empty');i.b=nil
i.lastEvent=f(-3328)b.log(f(-2846),i.name..f(-3329))if ao and not ao.stopReason then ao.stopReason=i.name..f(-3329)end
end
end
end
local am={}function am.loaf(a,c)C({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});C({a+3,c-6,a+4,c-3});C({a+6,c-6,a+7,c-3})end
function am.sausage(a,c)for g=0,1 do W(a+1+g*5,c-9,3,8)end;C({a,c-11,a+10,c-11})end
function am.apple(a,c)aU(a+4,c-3,3);C({a+4,c-6,a+6,c-9})end
function am.coat(a,c)C({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});C({a+5,c-10,a+5,c})end
function am.boot(a,c)W(a+1,c-9,4,7);W(a+1,c-3,9,3)end
function am.pot(a,c)W(a+1,c-6,8,6);C({a-1,c-5,a+11,c-5});C({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function am.ball(a,c)aB(a+5,c-5,4);C({a+1,c-5,a+9,c-5})end
function am.bottle(a,c)for g=0,1 do U(a+g*6,c-6,4,6);C({a+2+g*6,c-6,a+2+g*6,c-10})end end
function am.chair(a,c)C({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function am.radio(a,c)U(a,c-8,11,8);aB(a+4,c-4,2);C({a+8,c-6,a+8,c-2})end
function am.watch(a,c)aB(a+5,c-5,5);C({a+5,c-8,a+5,c-5,a+7,c-4})end
function am.cup(a,c)U(a+1,c-5,6,5);C({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});C({a+3,c-7,a+4,c-10})end
function am.radiator(a,c)for g=0,3 do C({a+g*3,c,a+g*3,c-9,a+g*3+1,c-9,a+g*3+1,c})end;C({a,c-8,a+10,c-8});C({a,c-2,a+10,c-2})end
function am.tool(a,c)W(a,c-10,9,4);W(a+3,c-6,2,6)end
function am.roll(a,c)aB(a+3,c-4,4);C({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function am.crate(a,c)U(a,c-9,10,9);C({a,c-9,a+10,c});C({a,c,a+10,c-9})end
function am.can(a,c)for g=0,1 do U(a+g*6,c-8,5,8);W(a+g*6,c-6,5,3)end end
function am.battery(a,c)U(a,c-7,10,7);W(a+1,c-9,3,2);W(a+7,c-9,3,2);C({a,c-4,a+10,c-4})end
function am.wheel(a,c)aB(a+5,c-5,5);aU(a+5,c-5,1)end
local function gx(a,p,c,bU,r,gz)local bn=14
r=E(r or 9,H((p-6)/bn))local n=a+p-r*bn
for g=0,r-1 do if(g+(gz or 1))%4~=0 then am[bU](n+g*bn,c-1)end end
C({n-2,c,a+p-2,c});C({n-2,c+1,a+p-2,c+1})
end
local D={}D[1]={function(a,p,m,e)C({a+6,e-28,a+10,m,a+18,m,a+22,e-28,a+6,e-28});U(a+4,e-14,20,14);aC(a+5,e-13,18,12,4)C({a+8,e-14,a+11,e-21,a+13,e-16,a+16,e-23,a+20,e-14})local k=a+E(p-18,44);W(k-2,e-14,16,3);W(k+2,e-11,7,5);W(k-1,e-6,13,6);aA(k-10,e)
end,function(a,p,m,e)local s=E(p-18,40)U(a+3,e-34,s,34);for g=1,H(s/5)-1 do C({a+3+g*5,e-32,a+3+g*5,e-13})end
W(a+1,e-35,s+4,3);W(a+1,e-14,s+4,4);bd(a+4,e-24,s-2,10,2);aA(a+s+11,e-1,true)end,function(a,p,m,e)local s=E(p-14,44)
W(a+2,e-16,s,3);C({a+5,e-13,a+5,e,a+8,e-13});C({a+s-2,e-13,a+s-2,e,a+s-5,e-13})U(a-1+6,e-21,s-2,4);C({a+22,e-21,a+32,e-33,a+37,e-30,a+28,e-21,a+26,e-23});aA(a+s+7,e)end,function(a,p,m,e)C({a+2,e,a+2,e-22,a+6,e-29,a+15,e-32,a+24,e-29,a+28,e-22,a+28,e,a+2,e});C({a+9,e-6,a+9,e-15,a+15,e-19,a+21,e-15,a+21,e-6,a+9,e-6});bd(a+10,e-14,10,7,2)
C({a+13,e-32,a+13,m});C({a+17,e-32,a+17,m})if p>56 then local k=a+p-20;C({k,e,k-2,e-8,k,e-17,k+14,e-17,k+16,e-8,k+14,e,k,e});C({k-1,e-5,k+15,e-5});C({k-1,e-12,k+15,e-12})end
aA(a+35,e)end,function(a,p,m,e)local s=E(p-6,54)W(a+3,e-15,s,3);C({a+6,e-12,a+6,e});C({a+s,e-12,a+s,e})
for g=0,2 do aB(a+22+g*5,e-20,4)end
C({a+s-6,e-15,a+s-6,e-28,a+s-14,e-32,a+s-18,e-26,a+s-11,e-26,a+s-14,e-32});aA(a+12,e-1,true)end,}D[2]=function(a,p,m,e,s)local k=a+E(p-12,46)W(a+2,m+5,p-6,2);aB(a+14,m+6,6);aB(a+14,e-20,6)C({a+8,m+6,a+8,e-20});C({a+20,m+6,a+20,e-20})
W(a+5,e-13,40,4);W(a+7,e-9,5,9);W(a+37,e-9,5,9)U(a+8,e-26,13,13)if s==2 then for g=0,4 do C({a+24+g*4,e-13,a+24+g*4,e-25})end;C({a+22,e-25,a+42,e-25})elseif s==3 then aB(a+32,e-15,8);for g=0,5 do local n=g*1.05;C({a+32+8*math.cos(n),e-15+8*math.sin(n),a+32+10*math.cos(n+0.3),e-15+10*math.sin(n+0.3)})end
elseif s==4 then C({a+24,e-13,a+24,e-25,a+28,e-30,a+38,e-30,a+42,e-25,a+42,e-13});aB(a+33,e-21,3);C({a+33,e-30,a+33,e-36,a+37,e-36})else W(a+21,e-21,12,2);U(a+33,e-24,8,11)end
if p>58 then aA(a+p-9,e)end
end
D[3]=function(a,p,m,e,s)
local l=a+10
W(l-3,e-38,6,34);W(l-7,e-4,26,4);U(l+3,e-37,15,10);W(l+9,e-27,3,7);W(l+2,e-15,18,3);aB(l+22,e-32,4)if s==2 then aC(l+4,e-36,13,8,2)elseif s==4 then aB(l+11,e-18,5)else W(l+7,e-19,8,4)end
if p>50 then aA(l+32,e-1,true)end
if p>70 then U(a+p-14,e-22,12,22);C({a+p-14,e-15,a+p-2,e-15});C({a+p-14,e-8,a+p-2,e-8})end
end
D[4]=function(a,p,m,e,s,bU)W(a+2,e-14,p-5,2);W(a+2,e-7,p-5,2)for g=0,H((p-8)/9)-1 do aB(a+7+g*9,e-9,2)end
C({a+6,e-5,a+6,e});C({a+p-8,e-5,a+p-8,e})
for g=0,H((p-26)/17)do am[bU](a+4+g*17,e-15)end
local k=a+p-12
U(k-4,m+6,12,8);C({k+2,m+14,k+2,m+22,k-5,e-26,k-8,e-22,k-5,e-26,k-1,e-23})end
local L={}L[1]=function(a,p,m,e,bU)local s=E(p-6,46)aA(a+s-8,e-10);U(a+7,e-23,9,3);C({a+12,e-20,a+12,e-17})
W(a+3,e-17,s,2);aC(a+4,e-14,s-2,14,5);U(a+4,e-15,s-2,15)end
L[2]=function(a,p,m,e,bU)local s=E(p-5,62)aA(a+s-5,e-10);U(a+s-22,e-25,10,8);C({a+s-22,e-25,a+s-19,e-29,a+s-12,e-29,a+s-12,e-25})U(a+3,e-17,s,17);C({a+3,e-4,a+3+s,e-4})
for g=0,H((s-6)/15)-1 do am[bU](a+7+g*15,e-5)end
end
L[3]=function(a,p,m,e,bU)local s=p-22
for N=0,1 do for g=0,H(s/14)-1 do am[bU](a+5+g*14,e-4-N*15)end;C({a+3,e-3-N*15,a+3+s,e-3-N*15})end
C({a+2,e,a+2,e-32,a+4+s,e-32,a+4+s,e})aA(a+p-7,e);C({a+p-17,e-11,a+p-15,e-4,a+p-11,e-4,a+p-10,e-11,a+p-17,e-11})
end
local bv={}function bv.store(a,p,m,e,x)for N=0,2 do for g=0,H((p-6)/13)-1 do if(g*2+N+x)%5~=0 and not(N==2 and g%2==1)then U(a+3+g*13,e-12-N*13,12,12);C({a+3+g*13,e-7-N*13,a+15+g*13,e-7-N*13})end end end
end
bv.office=bl.DRAW.office
function bv.canteen(a,p,m,e,x)
for g=0,p>60 and 1 or 0 do local k=a+6+g*34;aA(k,e-1,true);W(k+9,e-13,14,2);C({k+16,e-11,k+16,e});am.cup(k+11,e-14)end
C({a+p-12,e-20,a+p-3,e-20});cV(a+H(p/2)-8,m+6,16,14)end
function bv.fix(a,p,m,e,x)bl.DRAW.work(a,p,m,e,x);if p>58 then aA(a+p-7,e)end
end
function bv.power(a,p,m,e,x)local l=a+18
aB(l,e-18,15);aB(l,e-18,12);aU(l,e-18,2)for g=0,2 do local n=g*1.05;C({l-12*math.cos(n),e-18-12*math.sin(n),l+12*math.cos(n),e-18+12*math.sin(n)})end
C({l,e-18,a+p-22,e-16});U(a+p-24,e-23,20,14);W(a+p-26,e-9,24,9);C({a+p-8,e-23,a+p-8,m});C({a+p-12,e-23,a+p-12,m})
end
function bv.lab(a,p,m,e,x)for g=0,p>62 and 1 or 0 do local k=a+4+g*36;C({k+12,e,k+17,e-14,k+22,e});C({k+8,e-12,k+24,e-32,k+28,e-28,k+12,e-8,k+8,e-12});C({k+14,e-16,k+22,e-26,k+23,e-21});aA(k+3,e)end
end
function bv.dock(a,p,m,e,x)U(a+p-34,e-40,32,40);aC(a+p-33,e-39,30,13,4)
am.crate(a+p-29,e-1);am.crate(a+p-17,e-1);am.crate(a+p-23,e-11);aA(a+p-44,e)if p>62 then am.crate(a+4,e-1);am.crate(a+4,e-11)end
end
function bv.show(a,p,m,e,x)U(a+3,m+8,p-8,e-m-16);C({a+8,m+30,a+22,m+12});C({a+13,m+32,a+27,m+14})
am.coat(a+14,e-12);aU(a+19,e-25,2);C({a+19,e-12,a+19,e-9});am.chair(a+p-26,e-9);C({a+3,e-9,a+p-5,e-9})C({a+p-12,m+8,a+p-12,m+14,a+p-16,m+18,a+p-8,m+18,a+p-12,m+14})end
bv.empty=bl.DRAW.empty
local a6,cg=404,88
local at
local function cn(i)
local y=h.rooms(i)local aR=0
for F,aP in ipairs(y)do aR=B(aR,#aP)end
local aN=E(90,H(336/aR))local aO=E(76,H((a6-cg-54)/#y))return y,aR,aN,aO,240-H(aR*aN/2)end
local function cw(...)return(o.F[9014]or o.cold(9014,function()return H,U,aY,B,E,C,aB,P,W end))(...)end
local function ci(...)return(o.F[9015]or o.cold(9015,function()return a6,al,a7,I,fj,cf,D,bv,L,aU,H,U,cn,aY,C,aC,gx,W,bs,cw end))(...)end
local function V(i)local m={i.id,i.cond<5 and 1 or 0,i.conserved and 1 or 0,b.year,i.b and i.b.fl or 0}for F,aP in ipairs(h.rooms(i))do m[#m+1]=table.concat(aP,',')end
return table.concat(m,';')end
function h.open(i)h.h=nil;for r,A in ipairs(al.firms)do if A==i then al.selIdx=r end end;b.err=nil;b.screen='plant'end
local function eV()local i=al.firms[al.selIdx];return h.has(i)and i or nil end
local function dW()local i=eV()
if not i then b.screen='business';return end
local y,aR,aN,aO,a5=cn(i)if h.h~=i.id then h.h,h.f,h.c,h.add=i.id,1,1,nil end
h.f=ad(h.f,1,#y);h.c=ad(h.c,1,#y[h.f])local dX=al.retail(i)b.header(i.name,z.title(z.Cities()[i.cid])..f(-3330)..h.total(i)..f(-466)..h.limit(i)..f(-3331)..i.cond..'/10')
local g=V(i)if not at or at.k~=g then at={k=g,out=ci(i)}end
local dS=b.oy
b.oy=0
I.show(at.out)if dX then b.bold(a5+H(#y[#y]*aN/2)-73,a6-#y*aO-29,i.fmt==9 and f(-3332)or f(-3333),146,15,true)end
for n,aP in ipairs(y)do for l in ipairs(aP)do
local a,c=a5+(l-1)*aN,a6-n*aO
if not h.add and n==h.f and l==h.c then for k=3,5 do b.box(a+k,c+k,aN-2*k,aO-2*k)end end
b.hit(a,c,aN,aO,function()h.f,h.c,h.add=n,l,nil end,'section '..n..':'..l)end end
if i.cond>0 then for n=1,#y+1 do if h.canAdd(i,n)then
local r=y[n]and#y[n]or 0
local a,c=a5+r*aN+(n==1 and 8 or H(aN/2)-18),a6-n*aO+H(aO/2)-18
if n==#y+1 then a,c=a5-46>4 and a5-46 or 6,B(88,a6-#y*aO-38)elseif n==1 then a=E(438,a)end
bC(a,c,function()h.add=n end)end end end
b.oy=dS
local c=412
local x=h.stats(i)local aH,e=bs(y[h.f][h.c])
if h.add and h.canAdd(i,h.add)then
local an=h.job(i,h.add)b.bold(16,c,h.add==#y+1 and f(-3249)or h.add==1 and f(-3250)or f(-3334)..h.add,448,21)b.wrap(f(-3335),c+28,444,21,2)
b.btn(8,c+80,464,54,f(-3336)..b.dollars(a9.usual(i.cid,an)),function()a9.tender(an)end)else
b.bold(16,c,h.name(i,aH)..(#y>1 and f(-3258)..h.f or''),448,21)local cT
if h.works(aH)then
local k,K=h.gears(i)[e],al.FORMATS[i.fmt]cT=h.gearName(i,e)..f(-3337)..B(1,a2(K[5]*k[1]))..f(-3338)..P(K[5]*K[6]*k[2])..f(-3264)..(a7[aH]and(z.Cities()[i.cid].class or 1)<a7[aH][7]and f(-3339)or'')
else cT=b1[aH]and b.upper(R(b1[aH][4]))..'.'or f(-3340)end
b.wrap(cT,c+28,444,21,2)local e3=h.works(aH)b.btn(8,c+80,e3 and 228 or 464,54,aH=='empty'and f(-3261)or f(-3341),function()h.mode='room';b.screen='plant_pick'end)
if e3 then b.btn(244,c+80,228,54,f(-3342),function()h.mode='gear';b.screen='plant_pick'end)end
end
if i.b then
local e1=i.b.st or i.b.cw and i.b.cw.n<1
b.text(16,c+146,e1 and f(-3343)or f(-3344)..i.b.w..(i.b.ct and i.b.ct.r>0 and f(-3345)..b.dollars(i.b.ct.r)or'')..'.',448,18)
if e1 then b.btn(268,c+138,204,42,f(-3346),function()a9.tender(h.job(i,i.b.fl))end)end
else b.text(16,c+146,f(-3347)..x.slots..f(-3348)..x.val..'.',448,18)end
local gk=(i.hasManager and({2,3,12})[i.mgrTier]or 1)+x.order
b.wrap(x.teams>gk and f(-3349)or dX and f(-3350)or f(-3351),c+172,444,20,2)
b.btn(8,c+218,228,52,f(-3352),function()if b.Trip then b.Trip.owner(i)end end)if dX then b.btn(244,c+218,228,52,f(-3353),function()b.open('business',1)end)else b.btn(244,c+218,228,52,f(-3354),function()w.showFirm(i)end)end
b.bottom(function()b.open('business',1)end)end
local function cq(...)return(o.F[9016]or o.cold(9016,function()return b1,al,cZ,fg,f,h,fn,R,b,z,H,bX,P,eV,bs end))(...)end
function h.forget()at=nil end
o.reg('plant',{reset=function()at=nil;h.h=nil end,
week_end=bZ,extra=function()local O={}for F,i in ipairs(al.firms)do if i.r then O[i.id]={r=i.r,b=i.b,x=i.ext,d=i.deal}end end
return{f=O}end,setExtra=function(a)for F,i in ipairs(al.firms)do local n=a.f and a.f[i.id];if n then i.r,i.b,i.ext,i.deal=n.r,n.b,n.x,n.d;h.sync(i)end end
end,screens={plant=dW,plant_pick=cq},})
end
do
local b=o.V
local I=b.Iso
local H,E,B,P,gS=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.abs
local f=b.L
local C,aY=I.path,I.mark
local av={}b.Pen=av
local ct,c2,cN=math.sin,math.cos,math.pi
local c8,cM={},{}
function av.show(V,a5,gP,b_,b0,bb,cy)local O=c8[V]if not O then
cy=cy or{0.5,0.5,0,0}I.begin(a5,gP,b_,b0,cy[1],cy[2],cy[3],cy[4]);I.at(0,0)local dN=I.lod;I.lod=0
bb()I.lod=dN
b.pause(4)O=I.tidy(14);I.out={}c8[V]=O;cM[#cM+1]=V
if#cM>4 then c8[table.remove(cM,1)]=nil end
end
if b.dry then return end
I.show(O)end
function av.forget()c8,cM={},{}end
local function en(a,c,p,u)C({a,c,a+p,c,a+p,c+u,a,c+u,a,c});aY({a,c,a+p,c,a+p,c+u,a,c+u})end
local function dY(q,gH)
for F=1,gH or 2 do
local k,r={},#q
for g=1,r,2 do
local n,s=q[g],q[g+1];local l,K=q[g+2]or q[1],q[g+3]or q[2]local ak=#k;k[ak+1],k[ak+2],k[ak+3],k[ak+4]=n*0.75+l*0.25,s*0.75+K*0.25,n*0.25+l*0.75,s*0.25+K*0.75
end
q=k
end
return q
end
local function aC(...)return(o.F[9017]or o.cold(9017,function()return H,B,E,C end))(...)end
local function bm(q,aH,eZ)if eZ then q=dY(q,eZ)end
if aH==1 then aC(q,1)elseif aH==3 then aC(q,3,0.45)elseif aH==4 then aC(q,3)end
local k={};for g=1,#q do k[g]=q[g]end;k[#k+1]=q[1];k[#k+1]=q[2]C(k);aY(q)end
local function eL(a,c,n,s,r)local q={};r=r or 14;for g=0,r-1 do local A=g/r*2*cN;q[#q+1]=a+n*c2(A);q[#q+1]=c+(s or n)*ct(A)end;return q end
local function aU(a,c,y,aH,s)bm(eL(a,c,y,s,y>60 and 44 or y>12 and 20 or 12),aH or 1)end
local function eD(b_,b0,bY,bF,bG,bD,aH)local K=B(1,((bF-b_)^2+(bG-b0)^2)^0.5);local n,s=(bF-b_)/K,(bG-b0)/K
bm({b_-n*bY*0.6-s*bY,b0-s*bY*0.6+n*bY,bF+n*bD*0.6-s*bD,bG+s*bD*0.6+n*bD,bF+n*bD-0,bG+s*bD,bF+n*bD*0.6+s*bD,bG+s*bD*0.6-n*bD,b_-n*bY*0.6+s*bY,b0-s*bY*0.6-n*bY},aH)
end
local function gA(a,c,p,u,bn)for n=bn,p+u-1,bn do C({a+E(n,p),c+B(0,n-p),a+B(0,n-u),c+E(n,u)})end
end
local function gi(a,c,p,u,bn)I.hatch(a,c,a,c+u,a+p,c+u,a+p,c,bn or 3)end
av.box,av.shape,av.ball,av.limb,av.slope,av.lines,av.oval,av.soft,av.path,av.mark=en,bm,aU,eD,gA,gi,eL,dY,C,aY
function av.solid(a,c,p,u)bm({a,c,a+p,c,a+p,c+u,a,c+u},1)end
function av.tree(a,c,x,f5)I.tree(a+c,c-a,x,f5)end
function av.man(...)return(o.F[9018]or o.cold(9018,function()return aU,eD,B,E,C,bm end))(...)end
function av.house(...)return(o.F[9019]or o.cold(9019,function()return I,en,aY,C,bm end))(...)end
function av.water(a,c,n,s)for g=-1,1 do C({a-n*0.5+g*5,c+g*s*0.42,a+n*0.4+g*4,c+g*s*0.42})end;bm(dY({a-n,c+2,a-n*0.5,c-s,a+n*0.4,c-s*0.8,a+n,c-2,a+n*0.6,c+s,a-n*0.5,c+s*0.8}),2)end
function av.wheat(a,c)local q={};for g=-1,1 do local n=a+g*8;for k,v in ipairs({n,c,n,c-15,n-3,c-19,n,c-12,n+3,c-18,n,c-9,n-4,c-14,n,c-7,n,c})do q[#q+1]=v end end;C(q)end
function av.hill(a,c,p,u)local q={};for g=0,8 do local m=g/8;q[#q+1]=a-p+2*p*m;q[#q+1]=c-u*ct(cN*m)end;for g=5,7 do local m=g/8;local n,s=a-p+2*p*m,c-u*ct(cN*m);C({n,s+2,n+4,s+u*0.55});C({n-5,s+1,n,s+u*0.6})end;C(q);aY(q)end
function av.lamp(a,e,u)bm({a-7,e-u,a+7,e-u,a+5,e-u+14,a-5,e-u+14},2);bm({a-9,e-u,a,e-u-7,a+9,e-u},1)for g=0,6 do local n=cN*(0.1+g*0.8/6);C({a+c2(n)*14,e-u+8+ct(n)*12,a+c2(n)*30,e-u+8+ct(n)*26})end
av.solid(a-1.5,e-u+14,3,u-14);av.solid(a-5,e-5,10,5)
end
local fx={{'0qh','0qh'},{'0qi','0qi'},{'0qj','0qj'},{'0qk','0qk'}}function av.seal(...)return(o.F[9020]or o.cold(9020,function()return f,av,b,fx,aU,c2,aY,C,cN,bm,ct end))(...)end
local aT={over=nil,seen={}}b.Rules=aT
local c_={}aT.PAGE=c_
function aT.add(V,au,...)c_[V]={au,...}end
local ec={{'0ql','0ql'},{'0qm','0qm'},{'0qn','0qn'}}function aT.page(V,c,fG)
local y,s=c_[V],{}for g=2,#y do s[#s+1]={f(ec[g-1][1],ec[g-1][2]),f(y[g][1],y[g][2])}end
local F,r=b.flow(s,c,fG or 760,'rules:'..V)return r
end
function aT.gate(V)local y=c_[V]if aT.seen[V]and aT.over~=V then return false end
b.header(f(y[1][1],y[1][2]),f(-3378))
aT.page(V,84,592)b.btn(8,600,464,70,f(-1681),function()aT.seen[V]=1;aT.over=nil;b.dirty=true end)return true
end
function aT.mark(V,a,c,bb)a,c=a or 440,c or 67
b.cut(a,c,30,28);b.box(a,c,30,28);b.bold(a,c+3,'?',30,20,true)
b.hit(a,c,30,28,bb or function()aT.over=V end,'?')end
o.reg('art',{reset=function()aT.over,aT.seen=nil,{}end,extra=function()return aT.seen end,setExtra=function(a)aT.over,aT.seen=nil,a or{}end,})
end
do
local b=o.V
local Z,bt,ax,fy=b.Scene,b.Jobs,b.Transit,b.Week
if not(Z and bt and ax)then return end
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f=b.L
local z,X,bR,aj=b.World,b.Civic,b.Know,b.Hero
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local function M()return b.elapsed or 0 end
local S={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=S
function S.away()local l=S.cur;return l~=nil and z.S(b.hero)==l.c end
function S.hotel(d)local l=S.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and d==b.Runs.cur.to then return true end;return l~=nil and d~=nil and d==l.c and M()<=l.e+1 end
local function aV()local l=S.cur;return l and B(0,l.e-M())or 0 end
local ag={work={{'0qp','0qp'},{'0qq','0qq'},5},
study={{'0qr','0qr'},{'0qs','0qs'},8},fair={{'0qt','0qt'},{'0qu','0qu'},4},
audit={{'0qv','0qv'},{'0qw','0qw'},5},aid={{'0qx','0qx'},{'0qy','0qy'},6},
}S.KIND=ag
local ft={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local dj={{{'0qz','0qz'},4,22,3,4,{craft=2},{'0q+','0q+'},{stress=6},{'0q-','0q-'},'work'},
{{'0r0','0r0'},2,6,2,5,'pal',{'0r1','0r1'},{mood=4},{'0r2','0r2'},'work'},
{{'0r3','0r3'},6,34,3,0,{stress=8},{'0r4','0r4'},nil,nil,'work'},{{'0r5','0r5'},2,10,4,4,{fame=2,mood=6},{'0r6','0r6'},{stress=10,p=-1},{'0r7','0r7'},'work'},
{{'0r8','0r8'},5,14,2,0,{craft=2},{'0r9','0r9'},nil,nil,'study'},{{'0rA','0rA'},4,12,2,4,{craft=2},{'0rB','0rB'},{energy=-4},{'0rC','0rC'},'study'},
{{'0rD','0rD'},1,6,3,4,{fame=1,mood=6},{'0rE','0rE'},{stress=6},{'0rF','0rF'},'study'},
{{'0rG','0rG'},3,8,2,5,'pal',{'0rH','0rH'},{mood=4},{'0rI','0rI'},'study'},
{{'0rJ','0rJ'},4,18,2,0,{mood=8},{'0rK','0rK'},nil,nil,'fair'},
{{'0rL','0rL'},5,20,3,5,{fame=2},{'0rM','0rM'},{stress=5},{'0rN','0rN'},'fair'},
{{'0rO','0rO'},2,8,2,5,'pal',{'0rP','0rP'},{mood=-2},{'0rQ','0rQ'},'fair'},
{{'0rR','0rR'},2,8,4,6,{craft=3},{'0rS','0rS'},{p=-2,stress=8},{'0rT','0rT'},'fair'},
{{'0rU','0rU'},5,16,2,4,{craft=2},{'0rV','0rV'},{stress=6},{'0rW','0rW'},'audit'},
{{'0rX','0rX'},4,22,2,0,{mood=2},{'0rY','0rY'},nil,nil,'audit'},
{{'0rZ','0rZ'},2,6,3,5,'pal',{'0ra','0ra'},{stress=4},{'0rb','0rb'},'audit'},{{'0rc','0rc'},1,2,-4,0,'bribe',{'0rd','0rd'},nil,nil,'audit'},
{{'0re','0re'},6,28,3,0,{fame=3,craft=2},{'0rf','0rf'},nil,nil,'aid'},{{'0rg','0rg'},5,22,3,2,{trust=3,mood=6},{'0rh','0rh'},{health=-4},{'0ri','0ri'},'aid'},
{{'0rj','0rj'},3,12,2,5,'pal',{'0rk','0rk'},{mood=2},{'0rl','0rl'},'aid'},
{{'0rm','0rm'},2,6,0,0,{stress=-12,mood=8},{'0rn','0rn'},nil,nil},{{'0ro','0ro'},1,2,0,0,'gift',{'0rp','0rp'},nil,nil},
}S.ACT=dj
local fk={{'0rq','0rq'},{'0rr','0rr'},{'0rs','0rs'},{'0rt','0rt'},{'0ru','0ru'}}local function dB(n,s)local b_,b0=z.xy(z.Cities()[n].cells[1]);local bF,bG=z.xy(z.Cities()[s].cells[1])
return B(1,math.abs(b_-bF)+math.abs(b0-bG))end
local function dK(n,s)local ba
for F,dh in ipairs(ax.listTickets(n,s))do if dh.hours>0 and dh.seats>=0 and(not ba or dh.hours<ba)then ba=dh.hours end end
return ad(ba or P(dB(n,s)*0.6),2,30)
end
S.hours=dK
function S.place(...)return(o.F[9021]or o.cold(9021,function()return z,ab,dB,E end))(...)end
local function gm()local N,q=bt.current,b.person
if not N or S.cur or M()<S.next or(N.weeksWorked or 0)<3 or(q.illness or 0)>0 or z.S(b.hero)~=N.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(N.tier or 1)<2 and ab(4)>1 then return false end
local bV=ft[bt.role(N.roleId)[2]]if not bV then return false end
local g=bV[ab(#bV)]local d=S.place(N.cid,g)if not d then return false end
S.next=M()+75+ab(60)return Z.push('trip_offer',{c=d,k=g,m=B(2,P(N.weeklyPay*0.06)),n=ag[g][3]+ab(3)})
end
local function b8(...)return(o.F[9022]or o.cold(9022,function()return bt,ag,f,R,ax,S,b,z,H,dK,M end))(...)end
S.go=b8
function S.shift()local l,N,q=S.cur,bt.current,b.person
if not l or M()>l.e then return 0 end
if N and not l.f then N.lastShiftDay=M();N.shiftsDone=(N.shiftsDone or 0)+1 end
if l.d~=M()then l.p=l.p+1;q.energy=B(0,q.energy-14)end
q.cash=q.cash+(l.m or 0)return 1
end
function S.act(...)return(o.F[9023]or o.cold(9023,function()return dj,o,X,bt,bR,f,fk,Z,R,S,b,fy,ab,B,M end))(...)end
function S.grade()local l=S.cur;local k=l.p/l.n;return k<0.6 and 1 or k<1 and 2 or k<1.5 and 3 or 4 end
local function f4(...)return(o.F[9024]or o.cold(9024,function()return aj,bt,bR,f,Z,S,b,ad,E,M,P end))(...)end
function S.back()local l=S.cur
if not l then return false end
return o.tx(function()local d=z.S(b.hero)S.quiet=true
local a_=d==l.h or ax.ride(dK(d or l.c,l.h),'ride',z.Cities()[l.h].cells[1])S.quiet=nil
if not a_ then return true end
f4();b.Items.syncHousing()b.screen=Z.q[1]and'scene'or'place'return true
end)end
function S.owner(...)return(o.F[9025]or o.cold(9025,function()return o,bt,ag,f,S,b,z,dB,b8,B,P end))(...)end
Z.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return bt,ag,f,Z,R,S,b,ab,b8,B,E,M,P end)local c1={'chess','cards','child','stop','case','song','buffet','talk'}function S.met(u)if S.quiet or b.Runs and b.Runs.quiet or u<3 or M()<S.road or ab(100)>55 or not b.person.alive then return end
local g=c1[ab(#c1)]if g==S.last then g=c1[ab(#c1)]end
if Z.push('road_'..g,{c=z.S(b.hero)})then S.last=g;S.road=M()+6;b.screen='scene'end
end
local ej={'job_boss','job_new','job_idea','job_feast'}local function bZ()if gm()then return end
local N=bt.current
if N and not S.cur and M()>=S.work and(N.weeksWorked or 0)>=2 and ab(3)==1 then
local g=ej[ab(#ej)]if g~=S.lastw and Z.push(g,{f=ab(2)==1})then S.lastw=g;S.work=M()+40+ab(30)end
end
end
local function a3(F,ao)local l=S.cur
if not l then return end
local aD=z.S(b.hero)if M()==l.e and aD==l.c and ao and not ao.stopReason then ao.stopReason=f(-3593)end
if M()>l.e+4 then
S.cur=nil
b.log(f(-3449),f(-3594))if aD~=l.h then b.Items.onHexEnter(b.hero)end
end
end
local function dW(...)return(o.F[9026]or o.cold(9026,function()return dj,ag,f,R,S,b,z,H,aV,M end))(...)end
o.reg('trips',{reset=function()S.cur,S.msg,S.next,S.no,S.road,S.work,S.count=nil,nil,21,0,0,14,0 end,week_end=bZ,day_step=a3,extra=function()return{c=S.cur,n=S.next,o=S.no,r=S.road,w=S.work,k=S.count}end,
setExtra=function(a)S.msg=nil;S.cur,S.next,S.no,S.road,S.work,S.count=a.c,a.n or M()+21,a.o or 0,a.r or 0,a.w or M()+14,a.k or 0;if S.cur then b.Items.syncHousing()end end,deal_cards=function(bg)local l=S.cur
if l then bg[#bg+1]={f(-3611)..z.title(z.Cities()[l.c])..': '..l.p..'/'..l.n..f(-3612)..aV(),b.go('mission')}end
end,screens={mission=dW},})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,bR,aj,aw,Z,dp=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local J={own={},before={},life={},seen={},ruin=nil}b.Past=J
local at,et
local function M()return b.elapsed or 0 end
local function bq(r)local l=z.Countries()[r];return l and z.title(l)or'?'end
local function c7(q,ak,i)return q.sex==2 and i or ak end
local dr={{'0uT','0uT'},{'0uU','0uU'},{'0uV','0uV'},{'0uW','0uW'},{'0uX','0uX'}}
local be={{'0uY','0uY'},{'0uZ','0uZ'},{'0ua','0ua'},{'0ub','0ub'}}function J.world()local V=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if at and et==V then return at end
local O,bQ={},z.Countries()local r=#bQ
for g=1,4 do
local c=b.base-84+(g-1)*20+ac(g,901,13)if ac(g,902,100)<=(g==4 and 85 or 72)and r>0 then
local n,s=ac(g,903,r),nil
for N=0,r-1 do local a=(n+N+ac(g,904,r))%r+1;if a~=n and(not s or bQ[n].adj and bQ[n].adj[a])then s=a;if bQ[n].adj and bQ[n].adj[a]then break end end end
local A=E(b.base-1,c+1+ac(g,905,5))if c<b.base-1 then O[#O+1]={k='war',y=c,e=A,a=n,b=s,w=s and(ac(g,906,2)==1 and n or s)or n,why=ac(g,907,#dr)}end
end
end
for g=1,3 do
if ac(g,911,100)<=80 then local c=b.base-76+(g-1)*25+ac(g,912,18);if c<b.base then O[#O+1]={k='flu',y=c,e=E(b.base-1,c+ac(g,913,2)-1),nm=ac(g,914,#be)}end end
if ac(g,915,100)<=70 then local c=b.base-70+(g-1)*24+ac(g,916,16);if c<b.base then O[#O+1]={k='slump',y=c,e=E(b.base-1,c+1+ac(g,917,3))}end end
end
for l=1,r do
for g=1,2 do if ac(l*10+g,921,100)<=45 then local c=b.base-66+(g-1)*32+ac(l*10+g,922,26);if c<b.base then O[#O+1]={k='hunger',y=c,e=c,a=l}end end end
end
table.sort(O,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)at,et=O,V
return O
end
local function gC(A)return A.y==A.e and tostring(A.y)or A.y..'-'..A.e end
function J.eventText(A)if A.k=='war'then
if not A.b then return f(-3622)..bq(A.a)end
return f(-3623)..bq(A.a)..f(-3624)..bq(A.b)..', '..R(dr[A.why or 1])..f(-3625)..bq(A.w)elseif A.k=='flu'then return R(be[A.nm])..f(-3626)
elseif A.k=='slump'then return f(-3627)end
return f(-3628)..bq(A.a)end
local function aD(A,l)return A.k=='war'and(A.a==l or A.b==l)or A.k=='hunger'and A.a==l or A.k=='flu'or A.k=='slump'end
function J.recentWar(l,gR)local ba
for F,bi in ipairs({J.world(),J.own})do for F,A in ipairs(bi)do if A.k=='war'and aD(A,l)and b.year-A.e<=gR then ba=A end end end
return ba
end
local d6={war={'0uj','0uj'},
quake={'0uk','0uk'},fire={'0ul','0ul'},
flood={'0um','0um'},}local fd={war={'0un','0un'},quake={'0uo','0uo'},fire={'0up','0up'},flood={'0uq','0uq'}}
function J.makeRuin(d)local m=z.Cities()[d]local d1=J.recentWar(m.country,9)local g=d1 and'war'or({'quake','fire','flood'})[ac(d,931,3)]J.ruin={cid=d,k=g,y=d1 and d1.e or b.base-1,n=m.pop}local aD=#J.before+1;while aD>1 and J.before[aD-1][1]>J.ruin.y do aD=aD-1 end
table.insert(J.before,aD,{J.ruin.y,z.title(m)..': '..R(d6[g])})m.basePop=m.basePop or m.pop
m.live=B(60,H(m.pop*0.42));m.children,m.seniors=nil,nil
end
function J.ruinText(d)local y=J.ruin
if not y or y.cid~=d or J.ruinLevel(d)<=0 then return nil end
return R(fd[y.k])..', '..y.y,R(d6[y.k])..f(-3637)..b.num(y.n)..f(-3638)end
function J.ruinLevel(d)for F,ak in ipairs(dp.mods)do if ak.cid==d and ak.ruin and ak.left>0 then return H(100*ak.left/ak.total)end end
return 0
end
local function gv(m,K)local az=J.ruinLevel(m.id or 0)if az<=0 or m.ghost then return end
for g,e in pairs(m.services)do
local ge=g==1 and az<85 or g==10 or g==4 and az<70 or g==3 and az<55 or g==16 or az<25
X.setOpen(m,g,ge and B(1,e.open-H(e.open*az/130))or 0)
end
end
local fu={{1,{'0ut','0ut'},1},{2,{'0uu','0uu'},1},{3,{'0uv','0uv'},1},{4,{'0uw','0uw'},1},{5,{'0ux','0ux'},1},{5,{'0uy','0uy'},1},{6,{'0uz','0uz'},1,1905},{7,{'0u+','0u+'},1},{7,{'0u-','0u-'},1},
{8,{'0v0','0v0'},1},{9,{'0v1','0v1'},1},{9,{'0v2','0v2'},1},{10,{'0v3','0v3'},1},{11,{'0v4','0v4'},2},{12,{'0v5','0v5'},1},{12,{'0v6','0v6'},3},{13,{'0v7','0v7'},2},{14,{'0v8','0v8'},2},
{15,{'0v9','0v9'},2},{16,{'0vA','0vA'},2},{17,{'0vB','0vB'},1,1910,1},{18,{'0vC','0vC'},1,1900,1},{19,{'0vD','0vD'},1,1925,1},{20,{'0vE','0vE'},1},{20,{'0vF','0vF'},1},{21,{'0vG','0vG'},1},{23,{'0vH','0vH'},1,1895},
{25,{'0vI','0vI'},1},{26,{'0vJ','0vJ'},1,1800,1},{22,{'0vK','0vK'},3,1965},}local dk={village={fam=1,only=1,who={'0vL','0vL'},jobs={{8,{'0v0','0v0'}},{4,{'0vM','0vM'}}}},
lame={fam=3,unfit=1,child={9,{'0vN','0vN'}}},face={fam=3,last={2,{'0vO','0vO'}}},
lungs={fam=2,unfit=1,jobs={{3,{'0vP','0vP'}},{6,{'0vQ','0vQ'}}},last={1,{'0vR','0vR'}}},
deaf={unfit=1,jobs={{7,{'0u-','0u-'}}},child={6,{'0vS','0vS'}}},debt={fam=1,noDad=1,last={0,{'0vT','0vT'}}},
prison={stop=3,last={2,{'0vU','0vU'}}},heir={last={0,{'0vV','0vV'}}},
refugee={last={0,{'0vW','0vW'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'0vX','0vX'}}},
sailor={fam=2,jobs={{26,{'0vY','0vY'}},{6,{'0vZ','0vZ'}}},last={0,{'0va','0va'}}},
outcast={fam=3,edu=3,who={'0vb','0vb'},jobs={{16,{'0vc','0vc'}},{11,{'0vd','0vd'}}},last={0,{'0ve','0ve'}}},
artist={fam=1,jobs={{5,{'0vf','0vf'},0,1},{5,{'0vg','0vg'},0,1}},last={1,{'0vh','0vh'}}},
exile={fam=2,edu=3,jobs={{13,{'0vi','0vi'}},{15,{'0vj','0vj'}}},last={0,{'0vk','0vk'}}},
farmer={fam=1,who={'0vL','0vL'},jobs={{8,{'0vl','0vl'}}},last={1,{'0vm','0vm'}}},
}local eb={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function J.noDad(bB)return dk[bB]and dk[bB].noDad~=nil end
function J.compose(q,d,bB)local bz,dZ,aq=bB=='plain',bB=='soldier',dk[bB]or{}
if aq.fam then q.familyTier=aq.fam end
if aq.only then q.edu=aq.only elseif aq.edu or q.familyTier==3 then q.edu=B(aq.edu or 2,q.edu or 1)end
J.before,q.vet,q.noDad={},nil,nil
local O=J.before
local dJ=z.Cities()[q.home]local bQ=dJ.country
local ae=q.birthY
local gw=ae*13+(q.day or 1)*31+(q.m or 7)*7+q.stats[1]*3+q.stats[4]+(b.hr or 1)%997
local g=0
local function y(r)g=g+1;return ac(gw+g*17,940+g%37,r)end
local function _(c,gt,f1)O[#O+1]={c,f(gt,f1)}end
local p=c7(q,'','а')local function e(ak,i)return c7(q,ak,i)end
local ex=q.familyTier or 2
local di=ex==1 and({{'0vn','0vn'},{'0vo','0vo'},{'0vp','0vp'}})[y(3)]or ex==2 and({{'0vq','0vq'},{'0vr','0vr'},{'0vs','0vs'},{'0vt','0vt'}})[y(4)]or({{'0vu','0vu'},{'0vv','0vv'},{'0vw','0vw'}})[y(3)]
di=aq.who or di
_(ae,'Родил'..e('ся','ась')..' в г. '..z.title(dJ)..', в семье '..R(di)..'.','Born in '..z.title(dJ)..', the child of '..tostring(di[2])..'.')local cb,b7,bx,cj=aq.orphan~=nil,false,nil,nil
local cu=0
local function ap(v)local x=R(v);if b.ru then x=x:gsub('{a}',p):gsub('{им}',e('им','ей'))end;return x end
if aq.child then O[#O+1]={ae+aq.child[1],ap(aq.child[2])}end
if cb then _(ae+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local bi={}for F,A in ipairs(J.world())do if aD(A,bQ)and A.e>=ae and A.y<b.year then bi[#bi+1]=A end end
local function bj(A)return A.k=='war'and A.b~=nil and A.w~=bQ end
local eT=false
local function eS(c)if eT then return end
eT=true
if(q.edu or 1)>=2 then _(E(c,ae+16),'Окончил'..p..' школу.','Finished school.')else _(E(c,ae+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function gJ(A,bf)b7=true
local x,i=B(A.y,ae+18),A.e
bx,cj=x,i
local bK=y(5)if q.sex==2 and bK<=2 then bK=3 end
local an=({{'0vx','0vx'},{'0vy','0vy'},{'0vz','0vz'},{'0v+','0v+'},{'0v-','0v-'}})[bK]
if q.sex==2 and bK==3 then an={'0w0','0w0'}end
if(q.edu or 1)>=3 and not aq.edu and x<=ae+22 and y(100)<=70 then
q.edu=2
_(x,'Учил'..e('ся','ась')..' в колледже, но война не дала закончить: фронт, '..R(an)..'.','Was at college, but the war cut it short: the front, '..tostring(an[2])..'.')
else _(x,'Война: '..bq(A.a)..(A.b and' и '..bq(A.b)or'')..'. Уш'..e('ёл','ла')..' на фронт, '..R(an)..'.','War: '..bq(A.a)..(A.b and' and '..bq(A.b)or'')..'. Went to the front, '..tostring(an[2])..'.')end
local cW=B(1,i-x+1)aj.gainCraft(q,24,E(46,16+cW*6+(bK==2 and 8 or 0)))
if bK==3 then aj.gainCraft(q,12,14)elseif bK==4 then aj.gainCraft(q,6,12);aj.gainCraft(q,19,12)elseif bK==5 then aj.gainCraft(q,17,14)end
q.stats[2]=E(10,q.stats[2]+1)local dD=dZ and 60 or y(100)if dD<=28 then
_(E(i,x+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if bz then q.health=84 end
elseif dD<=38 and bz then
_(E(i,x+1),'Контузия под обстрелом. С тех пор плохо спит'..e('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');q.traits.shell=true;q.stress=26
elseif dD<=44 and bz then
_(E(i,x+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');q.traits.lame=true
end
local e9=not bj(A)local dO=y(100)<=24+(bK==2 and 14 or 0)q.vet={y=i,w=e9 and 1 or 0,m=dO and 1 or 0}if e9 then _(i,'Победа. Вернул'..e('ся','ась')..(dO and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(dO and' with a medal: people greet you first.'or': veterans are respected here.'))
else _(i,'Война проиграна. Вернул'..e('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..e('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for F,A in ipairs(bi)do
local bf=A.y-ae
local el=A.e-ae
if A.k=='war'then
local dd=q.familyTier==3
if el<16 then
local k=y(100)if dd and(k>40 or not bz)then _(B(ae+1,A.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif bz and k<=12 and not cb then
cb=true;_(B(ae,A.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif bz and k<=40 then _(B(ae,A.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');q.noDad=true;q.familyTier=B(1,q.familyTier-1)
elseif k<=70 then _(B(ae+1,A.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');q.stats[2]=E(10,q.stats[2]+1)else _(B(ae+1,A.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not b7 and el>=18 and bf<=42 and q.age>A.e-ae-1 then
eS(A.y)local k=dZ and(A.e>=b.year-3 and 1 or 75)or y(100)if aq.unfit then _(B(A.y,ae+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif k<=(q.sex==2 and 38 or 62)then gJ(A,bf)elseif dd and k<=88 then _(B(A.y,ae+16),'Войну прове'..e('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');aj.gainCraft(q,11,14)
elseif dd then _(B(A.y,ae+18),'На фронт не попал'..p..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif k<=88 and aq.jobs then _(B(A.y,ae+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif k<=88 then _(B(A.y,ae+16),'Войну проработал'..p..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');aj.gainCraft(q,3,16);q.stress=18
else _(B(A.y,ae+18),'От призыва скрыл'..e('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');aj.gainCraft(q,4,14)end
elseif not b7 and bf>17 then _(A.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not b7 and dd then _(B(A.y,ae+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not b7 then _(B(A.y,ae+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');aj.gainCraft(q,3,8)end
elseif A.k=='flu'then
local k=y(100)if bf<=15 and bz and k<=26 and not cb then cb=true;_(B(ae+1,A.y),R(be[A.nm])..' унесла родителей. Детский дом, койка у окна.',R(be[A.nm])..' took both parents. An orphanage, a bed by the window.')
elseif k<=50 and bz and k>42 then _(B(ae+1,A.y),R(be[A.nm])..': болел'..p..' тяжело, лёгкие остались слабыми.',R(be[A.nm])..': a hard illness that left weak lungs.');q.traits.lungs=true
elseif k<=75 and bf>17 then _(B(ae+1,A.y),R(be[A.nm])..'. Повязки, пустые улицы, работа через день.',R(be[A.nm])..'. Masks, empty streets, work every other day.')
elseif k<=75 then _(B(ae+1,A.y),R(be[A.nm])..'. Полгода без школы и гостей.',R(be[A.nm])..'. Half a year without school or visitors.')elseif bf>=16 then _(A.y,R(be[A.nm])..': помогал'..p..' в больнице, носил'..p..' вёдра и письма.',R(be[A.nm])..': helped in the hospital, carrying buckets and letters.');aj.gainCraft(q,12,10)end
elseif A.k=='slump'then
if bf<=16 and bz and y(100)<=55 then _(B(ae+1,A.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');q.familyTier=B(1,q.familyTier-1)elseif bf>16 and cu>=1 then cu=cu+1;if cu==2 then _(A.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif bf>16 and q.familyTier==3 then cu=1;_(A.y,'Кризис. Отец продал '..(A.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(A.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif bf>16 then cu=1;_(A.y,'Кризис. Брал'..e('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');aj.gainCraft(q,10,8)end
elseif A.k=='hunger'and y(100)<=70 then
if q.familyTier==3 then _(B(ae+1,A.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif q.familyTier==2 then _(B(ae+1,A.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else _(B(ae+1,A.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if bf<=14 and q.familyTier<3 then q.stats[1]=B(2,q.stats[1]-1);q.stats[2]=E(10,q.stats[2]+1)end
end
end
if ae+16<b.year then eS(ae+16)end
if dZ and not b7 then
bx,cj=b.year-2,b.year-1
_(b.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');aj.gainCraft(q,24,24)
elseif q.age>=20 and not b7 and not aq.unfit and not cb and q.sex~=2 and y(100)<=45 then _(ae+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');aj.gainCraft(q,24,10)end
local co=ae+((q.edu or 1)>=4 and 22 or 19)
if bx and bx<=co and cj>=ae+17 then co=E(b.year-1,B(co,cj+2))end
if(q.edu or 1)>=4 then _(co,'Диплом университета.','A university degree.')elseif q.edu==3 then _(co,'Окончил'..p..' колледж.','Finished college.')end
if cb then
q.noKin,q.familyTier=true,1
q.edu=E(q.edu or 1,2)q.stats[2]=E(10,q.stats[2]+1)if y(100)<=45 then _(ae+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');aj.gainCraft(q,24,6);aj.gainCraft(q,3,6)end
q.cash=12+y(14)if q.housing=='relatives'then q.housing,q.homeCid='none',0 end
elseif bz and q.familyTier==1 and q.cash>24 then q.cash=14+y(10)end
local c=q.edu>=3 and co+1 or ae+16
local a1,da={},b.year-(aq.stop or 0)for F,k in ipairs(aq.jobs or{})do a1[#a1+1]=k end
if not aq.jobs then for F,k in ipairs(fu)do if not(q.familyTier==3 and eb[k[1]])and(q.edu or 1)>=k[3]and(k[4]or 0)<=b.year-4 and not(k[5]==1 and q.sex==2 and ae<1935)then a1[#a1+1]=k end end end
if q.edu>=3 and not aq.jobs then for eB=#a1,1,-1 do if a1[eB][3]<2 and y(3)~=1 then table.remove(a1,eB)end end end
local f8=c
while c<da-1 and#a1>0 and#O<15 do
if bx and c>=bx and c<=cj then c=cj+1;if c>=da-1 then break end end
local cq=aq.jobs and 1 or y(#a1);for F=1,6 do if not aq.jobs and(a1[cq][4]or 0)>c then cq=cq%#a1+1 end end
local k=table.remove(a1,cq);if not aq.jobs and(k[4]or 0)>c then break end
local r=E(da-c,(c==f8 and 1 or 2)+y(q.edu>=3 and 11 or 8))if aq.jobs and#a1==0 then r=da-c end
local ep=bx and c<bx and c+r>bx
if ep then r=bx-c;if aq.jobs and#a1==0 then a1[1]=k end end
local az=ad(P(r*4+y(7)-B(0,b.year-c-r)*0.5),4,62)aj.gainCraft(q,k[1],az)
local aV=not aq.jobs and not ep and c+r<b.year-1
local cz=aV and({{'0w1','0w1'},{'0w2','0w2'},{'Надоело, уш'..e('ёл','ла')..'.','Grew tired of it and left.'},{'0w3','0w3'},eb[k[1]]and{'0w4','0w4'}or{'0w5','0w5'}})[y(5)]or nil
local cW=r==1 and f(-3718)or b.years(r)if aq.jobs and k[4]then O[#O+1]={c,ap(k[2])..', '..cW..'.'}else _(c,'Работал'..p..' '..ap(k[2])..', '..cW..'.'..(cz and' '..R(cz)or''),'Worked '..tostring(k[2][2])..', '..cW..'.'..(cz and' '..tostring(cz[2])or''))end
q.lastCraft=not aV and k[1]or q.lastCraft
c=c+r+(y(3)==1 and 1 or 0)end
q.weeksExp=B(q.weeksExp or 0,E(10,B(0,q.age-18)))if aq.last then O[#O+1]={B(ae+17,b.year-aq.last[1]),ap(aq.last[2])}end
if q.startCid~=q.home and bB~='refugee'and bB~='exile'then _(b.year,'Переезд в г. '..z.title(z.Cities()[d])..'.','Moved to '..z.title(z.Cities()[d])..'.')end
local ds={};for t,A in ipairs(O)do ds[A]=t end
table.sort(O,function(n,s)if n[1]==s[1]then return ds[n]<ds[s]end;return n[1]<s[1]end)for t=2,#O do if O[t][1]==ae and O[t][2]:find(f(-3719),1,true)then table.insert(O,1,table.remove(O,t))end end
J.add(f(-3720)..z.title(z.Cities()[d])..'.',true)end
function J.hero(q)local v=q and q.vet;return v and v.w==1 and(v.m==1 and 14 or 8)or 0 end
function J.vetText(q)local v=q and q.vet
if not v then return nil end
return v.w==1 and(v.m==1 and f(-3721)or f(-3722))or f(-3723)end
function J.add(aG,dv)J.life[#J.life+1]={M(),b.year,aG,dv and 1 or nil}
if#J.life>60 then for t=2,#J.life do if not J.life[t][4]then table.remove(J.life,t);return end end;table.remove(J.life,2)end
b.dirty=true
end
function J.standing(...)return(o.F[9027]or o.cold(9027,function()return f,J,dp,b,z end))(...)end
local function gB()local q=b.person
local bL,az=0,0
for F,i in ipairs(b.Biz and b.Biz.firms or{})do if not i.illegal then bL=bL+1;az=B(az,not b.Biz.retail(i)and(i.level or 1)or 0)end end
local b2=b.Family
local eE=0
for l,v in pairs(q.crafts or{})do if v>=75 then eE=l end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=bL,l=az,h=#aw.allProps(),e=q.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=b2 and b2.p and b2.p.st or 0,k=b2 and#b2.kids or 0,n=b2 and#b2.kin or 0,r=q.cash>=2000 and 1 or 0,w=eE,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function gL(q)local x,j=gB(),J.seen
local cB=b.Family
if j.m then
if x.m~=j.m then
if x.m>0 then J.add(f('0wL'..c7(q,'','а')..'0wM','0wN')..z.title(z.Cities()[x.m])..'.',true);Z.push('fate_mayor',{c=x.m})else J.add(f(-3736)..z.title(z.Cities()[j.m])..'.',true)end
end
if x.f>j.f and not j.f1 then x.f1=1;J.add(f(-3737)..(b.ru and c7(q,'','а')or'')..f(-3738),true);Z.push('fate_firm',{c=z.S(b.hero)})elseif x.f>j.f then J.add(f(-3739)..x.f..'.')end
if x.f==0 and j.f>0 then J.add(f(-3740),true)end
if x.l>=3 and(j.l or 0)<3 and not j.l3 then x.l3=1;J.add(f(-3741),true);Z.push('fate_plant',{c=z.S(b.hero)})end
if x.h>j.h then J.add(x.h==1 and f(-3742)or f(-3743)..x.h..'.',x.h==1)end
if x.e>j.e then J.add(x.e==4 and f(-3744)or x.e==3 and f(-3745)or f(-3746),true)end
if x.j>j.j then J.add(f(-3747)..(b.Prison.kind=='death'and f(-3748)or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif x.j<j.j then J.freed=M();J.add(f(-3749),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then Z.push('fate_free',{c=z.S(b.hero)})end end
if x.s>j.s and cB.p then J.add(x.s==3 and f(-3750)..cB.p.n..'.'or x.s==2 and f(-3751)..cB.p.n..'.'or f(-3752)..cB.p.n..'.',x.s==3)elseif x.s<j.s then J.add(f(-3753),true)end
if x.k>j.k then J.add(f(-3754)..cB.kids[x.k].n..'.',true)end
if x.n<j.n then J.add(f(-3755),true)end
if x.r>j.r and not j.r1 then x.r1=1;J.add(f(-3756),true);Z.push('fate_rich',{c=z.S(b.hero)})end
if x.w>0 and j.w==0 then J.add(f(-3757)..aj.craftName(x.w)..'.',true)end
if x.v>j.v and not j.v1 then x.v1=1;J.add(f(-3758)..(b.Jobs.current.posTitle or'')..'.',true)end
if x.u>j.u then J.add(f(-3759)..b.Under.rankTitle()..'.',true)end
end
for F,g in ipairs({'f1','l3','r1','v1'})do x[g]=x[g]or j[g]end
J.seen=x
end
Z.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return J,Z,b end)function J.serve(...)return(o.F[10001]or o.cold(10001,function()return aj,f,J,b,z,ad,ab,B end))(...)end
function J.warStart(bh)local l=bh.co
local r=#z.Countries()bh.foe=r>1 and(l+ab(r-1)-1)%r+1 or nil
bh.y0=b.year
end
function J.warEnd(bh)local cA=ab(100)<=55+(bh.tilt or 0)local A={k='war',y=bh.y0 or b.year,e=b.year,a=bh.co,b=bh.foe,w=(cA or not bh.foe)and bh.co or bh.foe,why=1+(bh.y0 or 0)%#dr}
J.own[#J.own+1]=A
local q=b.person
if q and q.vet and q.vet.live then
q.vet.live=nil;q.vet.w=cA and 1 or 0
J.add(cA and f(-3815)or f(-3816),true)
if cA and z.S(b.hero)then b.Politics.addFame(z.S(b.hero),q.vet.m==1 and 25 or 14)end
end
b.log(f(-3817),J.eventText(A)..'.')end
local function fR()local q=b.person
b.header(f(-1732),J.standing())b.tabs({f(-3818),f(-3819),f(-3820)})
local aC={}if b.filter==1 then for t=#J.life,1,-1 do local A=J.life[t];aC[#aC+1]={A[2],A[3],A[4]}end
elseif b.filter==2 then for F,A in ipairs(J.before)do aC[#aC+1]={A[1],A[2]}end
else
for F,gf in ipairs({J.world(),J.own})do for F,A in ipairs(gf)do aC[#aC+1]={gC(A),J.eventText(A)..'.',aD(A,z.C(b.hero))and A.k~='slump'and A.k~='flu'and 1 or nil}end end
table.sort(aC,function(n,s)return tostring(n[1])>tostring(s[1])end)end
if#aC==0 then b.wrap(b.filter==2 and f(-3821)or f(-3822),216,444,26)end
local dR=M()==0 and dp.pending
local n,s=b.pager(dR and 640 or 716,#aC,dR and 6 or 7)if dR then b.btn(8,700,464,64,f(-3823),b.go('story'))end
for g=n,s do
local c,A=208+(g-n)*71,aC[g]local aR=#tostring(A[1])>4
b.bold(16,c+2,tostring(A[1]),aR and 96 or 56,aR and 17 or 20)b.ink(aR and 116 or 78,c+2,A[3]and 6 or 2,60)local a=aR and 130 or 94
b.wrapAt(A[2],a,c,470-a,21,3)end
b.bottom(b.go('hero'))end
local function a0()J.own,J.before,J.life,J.seen,J.ruin,J.freed={},{},{},{},nil,nil end
o.reg('past',{reset=a0,city_mod=gv,day_step=function(q)if q.alive then gL(q)end end,extra=function()return{w=J.own,b=J.before,l=J.life,s=J.seen,r=J.ruin,f=J.freed,v=b.person and b.person.vet}end,setExtra=function(a)a0()
J.own,J.before,J.life,J.seen,J.ruin,J.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if J.ruin and#z.Cities()>0 then X.refresh()end
end,screens={life=fR},})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f=b.L
local z,bR,aj,Z,bJ=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local G={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=G
local function M()return b.elapsed or 0 end
function b.jailed()return(bJ.prisonDays or 0)>0 end
local fb={{'quiet',{'0xm','0xm'},{'0xn','0xn'}},
{'work',{'0xo','0xo'},{'0xp','0xp'}},{'books',{'0xq','0xq'},{'0xr','0xr'}},
{'gym',{'0xs','0xs'},{'0xt','0xt'}},{'gang',{'0xu','0xu'},{'0xv','0xv'}},
{'dig',{'0xw','0xw'},{'0xx','0xx'}},}Z.ext.resp=function(F,v)G.resp=ad(G.resp+v,0,100);return f(-3836)..(v>0 and'+'or'')..v..'.'end
Z.ext.guard=function(F,v)G.guard=ad(G.guard+v,0,100);return f(-3837)..(v>0 and'+'or'')..v..'.'end
Z.ext.days=function(F,v)if not b.jailed()then return end;bJ.prisonDays=B(1,bJ.prisonDays+v);return(v>0 and f(-3838)or f(-3839))..v..f(-3840)end
local function f3(q,n,dG,fD)local a_=ab(100)<=30+q.stats[1]*4+aj.craftLevel(q,24)/2
return Z.fx(q,a_ and dG or fD,n)..(a_ and f(-3841)or f(-3842))end
Z.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return f,G,Z,b,ab,f3,E end)local dq={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function G.has(d)local m=z.Cities()[d]return m and not m.ghost and(z.Countries()[m.country].cap==d or m.class>=3 and b.roll(d,611,3)==1)or false
end
function G.town(d)if not d or G.has(d)then return d end
local a,c=z.xy(z.cityHex(d));local ba,dt
for g,m in ipairs(z.Cities())do if m.country==z.Cities()[d].country and G.has(g)then local n,s=z.xy(z.cityHex(g));local K=(n-a)^2+(s-c)^2;if not dt or K<dt then ba,dt=g,K end end end
return ba or d
end
function G.enter(...)return(o.F[10002]or o.cold(10002,function()return bR,f,G,Z,b,z,ab,H,B,E,M end))(...)end
function G.parole(...)return(o.F[10003]or o.cold(10003,function()return o,bJ,aj,f,G,b,ad,ab,H,M end))(...)end
function G.late(r)return B(r,H(E(G.total,9000)/10))end
function G.escape()return o.tx(function()G.e=b.Escape.new();b.screen='escape';return true end)end
function G.escaped(...)return(o.F[10004]or o.cold(10004,function()return o,bJ,f,G,b,z,H,B,E end))(...)end
local function a3(q)if not b.jailed()then
if G.from and G.total>0 then local r=8;q.cash=q.cash+r;b.err=f(-4001)..z.title(z.city(b.hero))..f(-4002);b.log(f(-4003),b.err);G.from=nil end
return
end
G.served=G.served+1
local n=G.act
local function cv(r)q.stress=ad((q.stress or 0)+r,0,100)end
if n=='quiet'then cv(-4);if G.served%3==0 then G.guard=E(100,G.guard+1)end
elseif n=='work'then q.cash=q.cash+1;cv(-1);G.guard=E(100,G.guard+1);if G.served%4==0 then aj.gainCraft(q,3,1)end
elseif n=='books'then cv(-3);if G.served%3==0 then aj.gainCraft(q,G.served%2==0 and 14 or 13,1)end
elseif n=='gym'then cv(-2);aj.heal(q,1);if G.served%4==0 then aj.gainCraft(q,24,1)end;b.Odds.grow(1,3)elseif n=='gang'then
G.resp=E(100,G.resp+1);if G.served%2==0 then G.guard=B(0,G.guard-1)end
if G.served%5==0 then aj.gainCraft(q,24,1)end
elseif n=='dig'then
G.dig=E(100,G.dig+4+H(q.stats[1]/4));cv(1)if ab(100)<=(G.guard<35 and 5 or 3)then
local aa=G.late(20);bJ.prisonDays=bJ.prisonDays+aa;G.total=G.total+aa;G.dig,G.guard,G.act=0,B(0,G.guard-25),'quiet'
b.log(f(-4003),f(-4004)..b.Code.span(aa)..'.')end
end
if G.resp<12 and ab(12)==1 then q.health=B(8,q.health-6);cv(6);b.log(f(-4003),f(-4005))end
if M()>=G.next and bJ.prisonDays>2 and not Z.q[1]then
G.told=G.told or{}local aV={};for t,k in ipairs(dq)do if not G.told[t]then aV[#aV+1]=t end end
if#aV==0 then G.told={};for t=1,#dq do aV[t]=t end end
local t=aV[ab(#aV)];local g=dq[t]
if Z.push(g,{})then G.told[t]=1;G.last=g;G.next=M()+7+ab(6)+H(E(G.total,9000)/60)end
end
end
local function fM(...)return(o.F[10005]or o.cold(10005,function()return fb,o,bJ,f,G,R,b,z,E end))(...)end
local function a0()G.from,G.e=nil,nil;G.act,G.resp,G.guard,G.dig,G.total,G.served,G.terms,G.asked,G.next,G.last='quiet',15,50,0,0,0,0,-99,0,nil end
o.reg('prison',{reset=a0,day_step=a3,extra=function()return{a=G.act,r=G.resp,g=G.guard,d=G.dig,t=G.total,s=G.served,n=G.terms,k=G.asked,x=G.next,l=G.last,f=G.from,e=G.e}end,setExtra=function(a)a0();G.from,G.e=a.f,a.e;G.act,G.resp,G.guard,G.dig,G.total,G.served,G.terms,G.asked,G.next,G.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=fM},})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,bR,aj,Z,Y=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local function M()return b.elapsed or 0 end
local D={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=D
local cD={{'care',{'0+v','0+v'},0.24,{3,22},3,'care'},{'edu',{'0+w','0+w'},0.20,{1,2},2,nil},
{'safe',{'0+x','0+x'},0.18,{4,11},2,'safe'},{'clean',{'0+y','0+y'},0.16,{16,17,18},2,'clean'},{'road',{'0+z','0+z'},0.10,nil,1,'road'},{'social',{'0++','0++'},0.12,{23},3,nil},
}D.LINES=cD
function D.level(d,V)local s=D.budget[d];return s and s[V]or 100 end
local function dC(m,ay)if not ay[4]or ay[1]=='social'then return true end
for F,g in ipairs(ay[4])do local e=m.services[g];if e and e.count>0 then return true end end
return false
end
function D.cost(d,ay,az)local m=z.Cities()[d]if not dC(m,ay)then return 0 end
local aL,r=0,0
for F,g in ipairs(ay[4]or{})do if m.services[g]then r=r+1;aL=aL+b.Works.loss(d,g)end end
return P(Y.base(d)*0.92*ay[3]*(az or D.level(d,ay[1]))/100*(r>0 and 1-0.8*aL/r or 1))
end
function D.spending(d)local r=0;for F,ay in ipairs(cD)do r=r+D.cost(d,ay)end;return r+(D.debt>0 and Y.mayorCid==d and D.debtWk or 0)end
function D.change(d,V,K)if Y.mayorCid~=d then return false end
local bP=D.level(d,V)local az=ad(bP+K,0,150)
if az==bP then return false end
return o.tx(function()D.budget[d]=D.budget[d]or{}D.budget[d][V]=az~=100 and az or nil
if K<0 then Y.changeApproval(d,-2)end
X.refresh();b.Town.touch()if az==0 then b.log(f(-882),f(-4031)..V..'.')end
return true
end)end
function D.mood(d)local r,m=0,z.Cities()[d]for F,ay in ipairs(cD)do
if dC(m,ay)then r=r+ay[5]*(D.level(d,ay[1])-100)/100
elseif ay[1]=='care'or ay[1]=='edu'then r=r-0.5 end
end
return r+b.Works.mood(d)end
local function dx(m,K)
local s=D.budget[m.id or 0]if not s or m.ghost then return end
for F,ay in ipairs(cD)do
local az=s[ay[1]]if az then
local i=ay[6]if i then K[i]=ad((K[i]or 5)+P((az-100)/25*(i=='care'and 0.9 or 0.7)),0,10)end
if az<50 and ay[4]then for F,g in ipairs(ay[4])do local e=m.services[g];if e then X.setOpen(m,g,az==0 and 0 or math.ceil(e.open/2))end end end
end
end
end
function D.deposit(d)return 50+(z.Cities()[d].class or 1)*35 end
function D.checks(...)return(o.F[10006]or o.cold(10006,function()return f,D,Y,b,M end))(...)end
function D.nominate(...)return(o.F[10007]or o.cold(10007,function()return o,X,f,D,Y,b,z,M end))(...)end
Z.ext.appr=function(F,v)local l=Y.mayorCid;if l>0 then Y.changeApproval(l,v);return f(-4042)..(v>0 and'+'or'')..v..'%.'end end
Z.ext.treas=function(F,v)local l=Y.mayorCid;if l>0 then Y.ensureCityGov(l);v=Y.big(l,v);Y.treasury[l]=Y.treasury[l]+v;return f(-903)..(v>0 and'+'or'')..b.dollars(v)..'.'end end
Z.ext.kick=function(q,v)local r=Y.big(B(1,Y.mayorCid),v);q.cash=q.cash+r;D.took=D.took+r;return f(-4043)..b.dollars(r)..'.'end
Z.ext.susp=function(F,v)D.susp=ad(D.susp+v,0,100);return v>0 and f(-4044)or nil end
Z.ext.votes=function(F,v)if D.camp then D.camp.pts=D.camp.pts+v;return f(-4045)..(v>0 and'+'or'')..v..'.'end end
Z.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return f,D,Z,b,ab end)local c0={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function D.fall(eF)D.camp=nil
if Y.mayorCid<=0 then return end
Y.mayorCid=0;Y.lastRunDay=M()b.person.jobTitle=nil
Y.lastActionMsg=eF
D.susp,D.took,D.terms,D.debt,D.debtWk=0,0,0,0,nil
b.log(f(-4116),eF)end
function D.onCase(er,fL)if D.camp then
D.camp=nil
b.log(f(-873),f(-4117))end
local d=Y.mayorCid
if d<=0 then return end
Y.changeApproval(d,-25)b.log(f(-1157),f(-4118)..b.lower(er)..f(-4119))if fL>=21 or Y.approval[d]<35 then D.fall(f(-4120)..b.lower(er)..'.')end
end
function D.reelect(q,d)local F,F,fB=Y.ensureCityGov(d)local aL=ad(P(fB*0.82+8-D.susp/4)+ab(9)-5,5,92)D.terms=D.terms+1
if D.terms>=3 then D.fall(f(-4121));return end
if aL>=51 then
Y.termWeeksLeft=52
b.log(f(-873),f(-4122)..aL..'%.')if b.Past then b.Past.add(f(-4123)..aL..'%.')end
else D.fall(f(-4124)..aL..'%.')end
end
local function a3(q,ao)local l=D.camp
if not l then return end
if M()>=l.deb and not l.done and z.S(b.hero)==l.cid then l.done=1;Z.push('debate',{c=l.cid})end
if M()>=l.day then
D.camp=nil
Y.campPts=l.pts
if z.S(b.hero)~=l.cid then Y.lastActionMsg=f(-4125);b.log(f(-873),Y.lastActionMsg)
else Y.runForMayor(l.cid,true)end
Y.campPts=nil
if ao then ao.stopReason=Y.lastActionMsg end
end
end
function D.week(...)return(o.F[10008]or o.cold(10008,function()return f,D,c0,Y,Z,b,z,ab,H,B,E,M end))(...)end
local function fS(...)return(o.F[10009]or o.cold(10009,function()return o,aj,f,cD,D,Y,R,b,z,ab,dC,H,B,E,M end))(...)end
local function a0()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last,D.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
o.reg('mayor',{reset=a0,day_step=a3,city_mod=dx,extra=function()return{b=D.budget,c=D.camp,s=D.susp,t=D.took,n=D.terms,x=D.next,m=D.meet,g=D.grant,d=D.debt,a=D.away,l=D.last,p=D.debtWk}end,setExtra=function(a)a0()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
D.debtWk=a.p
if next(D.budget)and#z.Cities()>0 then X.refresh()end
end,deal_cards=function(bg)if D.camp then bg[#bg+1]={f(-4177)..B(0,D.camp.day-M())..f(-4178)..Y.pollSupport(D.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fS},})
end
do
local b=o.V
local H,E,B,P,ad=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local f,ac=b.L,b.roll
local z,X,aw,w,a9,Y,D,al,Z=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function R(v)return f(v[1],v[2])end
local function M()return b.elapsed or 0 end
local ab=Z.dice
local h={}b.Power=h
local function a0()h.st,h.dirt,h.honor,h.next,h.know,h.fell,h.no,h.app,h.perm,h.deny,h.trail,h.deal,h.pick,h.ch,h.sack,h.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a0()function h.epoch(d)return d and h.fell[d]or 0 end
function h.law(d)return ac(z.Cities()[d].country or 1,971,10)end
function h.takes(d)local m=z.Cities()[d]if not m or m.ghost or Y.mayorCid==d then return false end
local cK,bc=h.law(d),m.d and m.d.safe or 5
if cK>=8 or bc>=9 then return false end
return ac(d*61+h.epoch(d),972,60)+(8-cK)*5+(8-bc)*3>=44
end
local fi={{'11J','11J'},{'0uL','0uL'},{'11K','11K'}}function h.lawWord(d)local r=h.law(d);return R(fi[r<=3 and 1 or r<=7 and 2 or 3])end
local function eR(d,dv)local r=5+h.law(d)*3+(z.Cities()[d].d.safe or 5);return ad(dv and H(r/2)or r,3,45)end
h.risk=eR
local function gp(d,t)local ca=a9.razeMan(w.plan(d)[t])return P((z.Cities()[d].class or 1)*18+ca*2*a9.wage(d)*0.35+a9.anger(d,t)*7)
end
function h.price(d,k)local m=z.Cities()[d]local l=m.class or 1
local r=k.k=='chief'and 30+l*25 or k.k=='roof'and 40+l*40 or k.k=='plot'and gp(d,k.i)or k.k=='case'and P(b.EduLaw.legalCase.fine*0.8+E(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(m.class or 1)*30)*(k.f==4 and 2 or 1)+B(0,60-h.chance(d,k.f,k.b,k.d))*2
return B(20,P(r/5)*5)end
function h.take(...)return(o.F[10010]or o.cold(10010,function()return X,w,a9 end))(...)end
function h.forSale(j)return j.t=='obj'and X.private(j.k)end
function h.unseat(d)h.fell[d]=(h.fell[d]or 0)+1;h.no[d]=nil;if h.app and h.app.c==d then h.app=nil end end
function h.canAsk(d,t)local j=w.plan(d)[t]
if Y.mayorCid==d then return false end
return j.t=='obj'and not(j.k>=5 and j.k<=8 or j.k==14)or j.t=='park'or j.t=='church'or j.t=='own'and j.o.k=='m'and not j.o.w
end
function h.buyPrice(d,t)local j=w.plan(d)[t]local m=z.Cities()[d]local bq=w.land(d,t)*1.3
local e,bS=w.grade(d,j.k,j.u)local fF=(j.k==13 and al.FORMATS[5][4]or j.k==21 and 160000 or al.FORMATS[2][4])*(bS and 0.6 or 0.6+e*0.05)return P((bq+fF)/5)*5
end
function h.buy(d,t)local j,q=w.plan(d)[t],b.person
if not h.forSale(j)then return false,f(-4181)end
local r=h.buyPrice(d,t)if q.cash<r then return false,f(-1273)..b.dollars(r-q.cash)..'.'end
return o.tx(function()q.cash=q.cash-r
b.log(f(-2818),f(-4182)..X.placeName(j.k)..', '..b.dollars(r)..'.')
return h.take(d,t,r)end)end
function h.shut(...)return(o.F[10011]or o.cold(10011,function()return o,al,w,b,z,a9,B,P end))(...)end
local function dH(r)return r<=50 and 1 or r<=80 and 1.8 or 4 end
function h.chiefEra(d)return H((b.year+ac(d,975,4))/4)*100+h.epoch(d)*10+(h.sack[d]or 0)%10 end
function h.chief(d)return X.mayor({originId=d*23+h.chiefEra(d)%9973})end
function h.chiefTakes(d)local m=z.Cities()[d]if not m or m.ghost then return false end
local cK,bc=h.law(d),m.d and m.d.safe or 5
if cK>=9 or bc>=10 then return false end
return ac(d*67+h.chiefEra(d),976,60)+(8-cK)*4+(8-bc)*3>=36
end
function h.knownChief(d)local l=h.ch[d];if l and l.e==h.chiefEra(d)and l.k then return l.k==1 end end
function h.chiefFee(d)return P((4+(z.Cities()[d].class or 1)*4)*dH(ac(d*71+h.chiefEra(d),977,100)))end
function h.paid(d)return b.Street and b.Street.get().cop[d]and true or false end
function h.roofed(d)local y=h.roof[d];if y and y.e==h.epoch(d)and y.t>M()then return y.t-M()end end
local function bM(k)return k.k=='chief'end
local function e2(d,k)if bM(k)then return h.chiefTakes(d)end;return h.takes(d)end
local function c9(d,k)if bM(k)then return h.knownChief(d)end;return h.known(d)end
local function eC(d,k,v)
if bM(k)then h.ch[d]={e=h.chiefEra(d),k=v,no=h.ch[d]and h.ch[d].no}else h.know[d]={h.epoch(d),v}end
end
local function eW(d,k)if bM(k)then return h.chief(d)end;return X.mayor(z.Cities()[d])end
local function cG(d,k)if bM(k)then local l=h.ch[d];return l and l.e==h.chiefEra(d)and l.no or-999 end;return h.no[d]or-999 end
local function gy(d,k)if bM(k)then local l=h.ch[d]or{};h.ch[d]={e=h.chiefEra(d),k=l.e==h.chiefEra(d)and l.k or nil,no=M()}else h.no[d]=M()end
end
function h.need(d,k)local e=bM(k)and dH(ac(d*71+h.chiefEra(d),977,100))or dH(ac(d*59+h.epoch(d),974,100))
return B(20,P(h.price(d,k)*e/5)*5)end
local function f7(d,k,r)return ad(P(eR(d)*h.need(d,k)/B(1,r)),3,45)end
function h.offer(...)return(o.F[10012]or o.cold(10012,function()return o,f,h,Y,b,z,ab,cG,f7,bM,eC,B,E,M,P,eW,gy,e2 end))(...)end
function h.ask(d,k)local q=b.person
if q.cash<5 then return false,f(-4201)end
if not b.Week.spend(120)then return false,b.err end
return o.tx(function()q.cash=q.cash-5
eC(d,k or{},e2(d,k or{})and 1 or 0)
return true
end)end
function h.known(d)local g=h.know[d];if g and g[1]==h.epoch(d)then return g[2]==1 end end
function h.go(k)h.deal=k;h.msg=nil;b.screen='bribe'end
local function fN(...)return(o.F[10013]or o.cold(10013,function()return o,f,h,Y,w,b,z,ad,bM,c9,B,eW end))(...)end
local fq={3,1,1,1,2}function h.key(d,i,s)return d..':'..i..':'..s end
function h.needs(i)return i==3 or i==4 or i==5 end
function h.title(i,s)return b.lower(f(al.FORMATS[i][2],al.FORMATS[i][3]))..', '..b.lower(al.branchName(s))end
function h.granted(d,i,s)local a=h.perm[h.key(d,i,s)];return a and a.t>M()and a or nil end
function h.chance(...)return(o.F[10014]or o.cold(10014,function()return Y,fq,w,b,z,ad,B,E,P end))(...)end
function h.fee(d)return 8+(z.Cities()[d].class or 1)*8 end
function h.filterCost(i)return P(al.FORMATS[i][4]*0.22)end
function h.file(...)return(o.F[10015]or o.cold(10015,function()return o,f,h,b,ab,M end))(...)end
function h.answer()local n=h.app
if not n then return end
h.app=nil
local g=h.key(n.c,n.f,n.b)local l,cz=h.chance(n.c,n.f,n.b,n.d,n.k)local x
if ab(100)<=l then h.perm[g]={t=M()+180,d=n.d,k=n.k};x=f(-4233)..h.title(n.f,n.b)..f(-4234)
else
h.deny[g..':'..n.d]=M()+60
local y;for F,a in ipairs(cz)do if a[1]<0 then y=f(a[2],a[3]);break end end
x=f(-652)..h.title(n.f,n.b)..(y and f(-4235)..y or'')..'.'end
b.log(f(-4231),x)return x
end
function h.sign(d,i,s,K)
local l=h.chance(d,i,s,K)return o.tx(function()h.perm[h.key(d,i,s)]={t=M()+180,d=K}local r=4+H(B(0,70-l)/6)Y.changeApproval(d,-r);D.susp=E(100,D.susp+12)b.err=f(-4236)..r..'%.'
return true
end)end
function h.settle(i,a)local m=z.Cities()[i.cid]local K=ad(a and a.d or 1,1,w.districts(m))local br=w.plan(i.cid)local x=ac(i.cid*7+i.id,973,36)for F,cU in ipairs({'free','field','wood','ruin','house'})do
for N=0,35 do
local t=(K-1)*36+(x+N-1)%36+1
if br[t].t==cU then w.own[i.cid]=w.own[i.cid]or{};w.own[i.cid][t]={k='firm',f=i.id};w.touch();return t end
end
end
end
function h.open(...)return(o.F[10016]or o.cold(10016,function()return al,f,h,b end))(...)end
local function fU(...)return(o.F[10017]or o.cold(10017,function()return o,al,f,h,Y,w,b,z,ad,H,B,E,M end))(...)end
function h.clerk()local N=b.Jobs and b.Jobs.current;return N and N.craftId==16 and N or nil end
function h.office()return Y.mayorCid>0 and'mayor'or h.clerk()and'clerk'or nil end
function h.dirty()return h.st=='take'end
local function ek(v)if Y.mayorCid>0 then D.susp=ad(D.susp+v,0,100)else h.dirt=ad(h.dirt+v,0,100)end end
Z.ext.dirt=function(F,v)ek(v);return v>0 and f(-4044)or nil end
Z.ext.honor=function(F,v)h.honor=h.honor+v end
Z.ext.pay=function(F,v)local N=h.clerk();if N then N.weeklyPay=P(N.weeklyPay*(1+v/100));return f(-4258)..v..'%.'end end
Z.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return f,h,Y,Z,b,z,ek,ab end)local c0={'g_permit','g_land','g_nephew','g_folder'}function h.ousted(d)h.fell[d]=h.epoch(d)+1
b.log(f(-1157),f(-4303)..z.title(z.Cities()[d])..f(-4304)..X.mayor(z.Cities()[d])..'.')
end
local ei={{'honest',{'13H','13H'},{'13I','13I'}},
{'mid',{'13J','13J'},{'13K','13K'}},{'take',{'13L','13L'},{'13M','13M'}},
}function h.income(d)local l,N=z.Cities()[d].class or 1,h.clerk();return Y.mayorCid==d and 20+l*15 or 4+l*3+(N and N.tier or 1)*4 end
local function fW(...)return(o.F[10018]or o.cold(10018,function()return o,f,D,h,Y,ei,R,b,B end))(...)end
local function bZ(q,ao)local function df(x)if ao and not ao.stopReason then ao.stopReason=x end end
for g=#h.trail,1,-1 do
local s=h.trail[g]s.w=s.w-1
if ab(1000)<=s.r*10/12 then
table.remove(h.trail,g)if s.h then h.sack[s.c]=(h.sack[s.c]or 0)+1;b.Street.get().cop[s.c]=nil;b.log(f(-1157),f(-4315)..z.title(z.Cities()[s.c])..'.')
elseif Y.mayorCid~=s.c then h.ousted(s.c)end
b.EduLaw.openCase(s.c,f(-4316),s.s,20,7)df(s.h and f(-4317)or f(-4318))
elseif s.w<=0 then table.remove(h.trail,g)end
end
local dy=b.Street.get().cop
for l,A in pairs(dy)do
local eI=h.chiefEra(l)if A==true then dy[l]=eI elseif A~=eI then dy[l]=nil;b.log(f(-2754),z.title(z.Cities()[l])..f(-4319)..h.chief(l)..f(-4320))end
end
for l,y in pairs(h.roof)do if y.t<=M()or y.e~=h.epoch(l)then h.roof[l]=nil end end
for g,a in pairs(h.perm)do if a.t<=M()then h.perm[g]=nil end end
for g,K in pairs(h.deny)do if K<=M()then h.deny[g]=nil end end
local j=h.office()if not j then h.dirt=B(0,h.dirt-1);h.honor=0;return end
local d=j=='mayor'and Y.mayorCid or h.clerk().cid
local gE=0.5+h.law(d)/10
if h.st=='take'then
local r=h.income(d)q.cash=q.cash+r;if ao then ao.earned=(ao.earned or 0)+r end
h.honor=0
if j=='mayor'then D.susp,D.took=E(100,D.susp+3),D.took+r else h.dirt=E(100,h.dirt+3)end
elseif h.st=='honest'then
h.honor=h.honor+1
if j=='mayor'then D.susp=B(0,D.susp-1);if h.honor%2==0 then Y.changeApproval(d,1)end
else
h.dirt=B(0,h.dirt-2)if h.honor>=12 then
h.honor=0;local N=h.clerk();N.weeklyPay=P(N.weeklyPay*1.06);Y.addFame(d,4)
b.log(f(-4321),f(-4322)..b.dollars(N.weeklyPay)..f(-3264))end
end
else h.dirt=B(0,h.dirt-1)end
if j=='clerk'and h.dirt>8 and ab(1000)<=h.dirt*2.2*gE then
b.EduLaw.openCase(d,f(-4127),60+h.dirt*2,30,7)b.Jobs.quit();h.dirt=0
df(f(-4323))return
end
if M()>=h.next and z.S(b.hero)==d then
local K=j=='mayor'and D.susp or h.dirt
local g=K>=22 and ab(2)==1 and'g_black'or h.st=='honest'and ab(4)==1 and'g_pie'or c0[ab(#c0)]if g~=h.last and Z.push(g,{c=d})then h.last=g;h.next=M()+18+ab(16)end
end
end
local function a3(q,ao)if h.app and M()>=h.app.t then local x=h.answer();if ao and x and not ao.stopReason then ao.stopReason=x end end
end
local ed={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}o.reg('power',{reset=function()a0();h.last=nil end,week_end=bZ,day_step=a3,extra=function()local a={};for F,g in ipairs(ed)do a[g]=h[g]end;return a end,
setExtra=function(a)a0();for F,g in ipairs(ed)do if a[g]~=nil then h[g]=a[g]end end end,deal_cards=function(bg)if h.app then bg[#bg+1]={f(-4324)..B(1,h.app.t-M()),function()h.pick={f=h.app.f,d=h.app.d};b.screen='permit'end}end
local j=h.office()if j then local x;for F,A in ipairs(ei)do if A[1]==h.st then x=R(A[2])end end;bg[#bg+1]={f(-4325)..b.lower(x),b.go('stance')}end
local dM=b.EduLaw.legalCase
if dM and z.S(b.hero)==dM.cid and Y.mayorCid~=dM.cid then bg[#bg+1]={f(-4326),function()h.go({k='case'})end}end
end,screens={bribe=fN,permit=fU,stance=fW},})
end

end}