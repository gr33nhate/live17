return function()
local m=L17
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,bP,aj,aw=b.World,b.Civic,b.Know,b.Hero,b.Items
local function R(v)return f(v[1],v[2])end
local bH,eh=6,6
local a5=bH*eh
local w={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=w
local at={}local function N()return b.elapsed or 0 end
local function cw()at={};b.dirty=true end
w.touch=cw
local cW={[1]={'–®'},[2]={'ı–£–ó'},[3]={'–ë˘'},[4]={'¿˘'},[5]={'–ê'},[6]={'ı'},
[7]={'˝'},[8]={'–¢'},[9]={'¿'},[10]={'¿'},[11]={'¿'},[12]={'–ú'},[13]={'–ó'},[14]={'–ê—ç'},[15]={'˜˘'},[16]={'ı'},[17]={'˙'},[18]={'˜'},
[19]={'–ú'},[20]={'˛'},[21]={'–†'},[22]={'–†'},[23]={'¿ˆ'},hall={'–†'},bank={'–ë'},flat={'˛'},bc={'˙—Ñ'},sq={'˜'},club={'˛'},park={'¿'},church={'˜'},
}local dn={{'park',{'¿'},-4,5,{' +1'}},{1,{'–®'},-6,7,{'YBÂe'}},{3,{'–ë˘'},-8,7,{'˘ +1'}},{4,{'–£D‘“˘'},-6,4,{' +1'}},
{11,{'¿ '},-5,5,{' +1'}},{'social',{'˜˘JdC~¡'},-6,0,{'Ni=Õ'}},{'homes',{'–ñ '},24,5,{'UC…Ê'}},{21,{'–†'},18,4,{'pU[K Ê'}},
{16,{'ı'},-6,5,{' +1'}},{17,{'˙'},-6,4,{' +1'}},{18,{'˜'},-3,0,{' +1'}},{15,{'–≠˘'},-8,5,{' ADÒÁ'},1885},
{22,{'–†'},-5,6,{'˘ +1'}},{23,{'¿ˆ'},-4,5,{'q&BE◊Ó'}},{10,{'¿'},-3,3,{'KBÂe'}},{12,{'–ú'},-4,4,{'∆IÀBXT'}},
{2,{'–£OÍTV'},-10,8,{'œPP e'}},{'flat',{'–úd…Õ*Z'},30,6,{'UC…Ê'}},{'bc',{'–ë-˘'},40,2,{'√piA'},1925},
{13,{'–ó'},34,1,{'N&BA'}},{'sq',{'˜'},-2,3,{'SAAe'}},{9,{'¿'},-1,2,{'YAÏC'}},}w.MUN=dn
local b2={}
for F,ak in ipairs(dn)do b2[tostring(ak[1])]=ak end
w.MKEY=b2
function w.effect(d,ak)local r=b.Politics.big(d,ak[3])return R(ak[5])..' ¬∑ '..(r>0 and'+'or'')..b.Purse.short(r)..f('/')end
local cB={free={'¿'},wood={'–†ˇ'},field={'˙'},ruin={'–†'},bld={'–ó'},house={'–ñ '}}
function w.districts(l)return l.ghost and 1 or ad(l.class or 1,1,4)end
w.LAND=cB
local function bN(d)local y=w.own[d];if not y then y={};w.own[d]=y end;return y end
local function eG(t)local O,aF={},t-1
local fE,n,y=H(aF/a5)*a5,aF%a5%bH,H(aF%a5/bH)
for ev=-1,1 do for b3=-1,1 do
local q,s=n+b3,y+ev
if(b3~=0 or ev~=0)and q>=0 and q<bH and s>=0 and s<eh then O[#O+1]=fE+s*bH+q+1 end
end end
return O
end
function w.plan(d)local n=at[d]local cO=b.Past and H(b.Past.ruinLevel(d)/10)*10 or 0
if n and n.y==b.year and n.z==cO then return n end
local l=z.Cities()[d]local r=w.districts(l)*a5
n={y=b.year,n=r,z=cO,shown={},at={}}at[d]=n
local ap=bN(d)local dF=b.Works and b.Works.gone[d]or{}local function cq(i,dE,X)local b7=dE and a5 or r
local x=ac(d*131+X,811,b7)
for M=0,b7-1 do
local t=(x+M*7-1)%b7+1
if b7%7==0 then t=(x+M-1)%b7+1 end
if not n[t]and not ap[t]then n[t]=i;if i.k then n.at[i.k..':'..i.u]=t end;return t end
end
end
if not l.ghost then
cq({t='hall'},true,1);if not dF['church:1']then cq({t='church'},true,2)end
if l.class>=2 then cq({t='bank'},true,3);if not dF['park:1']then cq({t='park'},true,4)end;cq({t='club'},true,5)end
end
local fG=H(r*(l.class==1 and 0.42 or 0.5))local dU=0
local aT={}for g=1,23 do local e=l.services and l.services[g]or l.business and l.business[g];if e then aT[g]=e.open-(b.Works and not W.private(g)and select(2,b.Works.gains(d,g))or 0)end end
for Q=1,24 do
for g=1,23 do
local e=l.services and l.services[g]or l.business and l.business[g]local b7=g==19 and 24 or g==20 and 12 or 5
if e and not e.built and Q<=e.count and Q<=b7 and(Q==1 or dU<fG)then
local bi=false
local e0=dF[g..':'..Q]local eK=not e0 and aT[g]>0
if eK then aT[g]=aT[g]-1 end
for F,h in ipairs(b.Biz and b.Biz.firms or{})do if h.cid==d and h.acqK==g and h.acqU==Q then bi=true end end
if not bi and(Q==1 and g<=12 or ac(d*17+g*100+Q,816,100)>cO*0.7)then
n.shown[g]=(n.shown[g]or 0)+1
if e0~='x'then cq({t='obj',k=g,u=Q,open=eK},Q==1 and g~=13,g*100+Q)end
dU=dU+1
end
end
end
end
local gp=l.d and l.d.poor and l.d.pop and l.d.poor/B(1,l.d.pop)or 0.3
local e4={};for K=1,r/a5 do e4[K]=b.Ward and b.Ward.shift(d,K)or 0 end
for t=1,r do
if not n[t]then
local k=ac(d*977+t,812,100)local u=l.class==1 and 46 or 62
if l.ghost then n[t]={t=k<50 and'ruin'or'wood'}
elseif cO>0 and ac(d*29+t,817,100)<=cO*0.8 then n[t]={t='ruin'}elseif k<=u then n[t]={t='house',c=ad(10-ac(d*13+t,813,6)-P(gp*4)+ac(d+t*3,814,3)+e4[H((t-1)/a5)+1],1,10)}elseif k<=u+12 then n[t]={t='wood'}elseif k<=u+24 then n[t]={t='free'}
elseif k<=u+34 then n[t]={t='field'}else n[t]={t='ruin'}end
end
end
for t,i in pairs(ap)do if t<=r then n[t]=i.k=='alt'and{t=i.tt,c=i.cc}or{t='own',o=i}end end
return n
end
local function gC(d,h)if(h.acqK or 0)<=0 then return nil end
local ap,g,aD=bN(d),h.acqK,nil
for t,i in pairs(ap)do if i.f==h.id then if i.k~='firm'then return nil end;aD=t end end
local cy=aD and ap[aD]if aD then ap[aD]=nil end
h.acqK=0;at[d]=nil
local bp=w.plan(d)h.acqK=g;if aD then ap[aD]=cy end
at[d]=nil
for t=1,bp.n do local i=bp[t];if i.t=='obj'and i.k==g and i.u==h.acqU then return t,aD end end
end
function w.settle(...)return(m.F[4035]or m.cold(4035,function()return aw,w,b,z,eG,bN,ac,gC,cw end))(...)end
function w.rank(d,g,Q)local r=Q
for X,v in pairs(b.Works and b.Works.gone[d]or{})do local q,s=X:match('^(%d+):(%d+)$');if v and tonumber(q)==g and tonumber(s)<Q then r=r-1 end end
return r
end
function w.grade(d,g,Q)local l=z.Cities()[d]
local cr=b.Works and b.Works.gone[d]and b.Works.gone[d][g..':'..Q]if cr then return B(1,7-ac(d*7+g*31+Q,821,3)-H((N()-(tonumber(cr)or 0))/130)),b.year end
local ap=Q
if not W.private(g)then Q=w.rank(d,g,Q)end
local F,e,bQ=W.condition(l,g,Q)
e=e or 5
if not bQ and not W.private(g)and not l.ghost then
e=e-ac(d*7+g*31+Q,821,4)+1
if b.Mayor then for F,ay in ipairs(b.Mayor.LINES)do for F,k in ipairs(ay[4]or{})do if k==g then e=e-H(B(0,100-b.Mayor.level(d,ay[1]))/40)end end end end
local t=b.Ward and w.plan(d).at[g..':'..ap]
if t then e=e+P(b.Ward.shift(d,b.Ward.of(t))*0.7)end
e=ad(e,1,10)end
local a2=w.fix[d]and w.fix[d][g..':'..Q]if a2 and not bQ then e=E(10,e+B(0,4-H((N()-a2)/180)))end
return e,bQ
end
local function d2(e)return e>=9 and f('')or e>=7 and f('')or e>=5 and f('')or e>=3 and f('')or f('')
end
w.word=d2
local function bU(d)return b.Politics and b.Politics.mayorCid==d end
function w.fixCost(d,g,e)return b.Politics.big(d,8+(10-e)*b.Works.wage(d)*((g==2 or g==3 or g>=14)and 0.8 or 0.5))end
function w.repair(...)return(m.F[4036]or m.cold(4036,function()return m,W,f,w,b,bU,N,cw end))(...)end
function w.revenue(d)local r=0
for F,i in pairs(w.own[d]or{})do if i.k=='m'and not i.w then r=r+b.Politics.big(d,b2[i.s][3])end end
return r
end
function w.store(h)for F,i in pairs(w.own[h.cid]or{})do if i.k=='store'and i.f==h.id and not i.w then return true end end
return false
end
local function d3(d)return aw.homePrice(z.Cities()[d])or 400 end
function w.far(d,t)if t>a5 then return nil end
local n=w.plan(d)if not n.hall then for M=1,a5 do if n[M]and n[M].t=='hall'then n.hall=M;break end end;n.hall=n.hall or 15 end
local q,s=t-1,n.hall-1
return B(math.abs(q%bH-s%bH),math.abs(H(q/bH)-H(s/bH)))end
local fl,fp={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function w.near(d,t)local r=w.far(d,t);return r and fl[ad(r,1,5)]or 1 end
function w.land(d,t)return d3(d)*0.045*b.Ward.land(d,t)*w.near(d,t)*(fp[z.Cities()[d].class or 1]or 1)end
function w.address(d,t)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[w.near(d,t)]or 0)end
function w.landPrice(d,t)local i=w.plan(d)[t]local x=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[i.t]return x and B(8,P(w.land(d,t)*x+(i.t=='house'and d3(d)*b.Ward.land(d,t)*(0.12+0.04*(i.c or 5))or 0)))
end
local c5
function w.firmNear(d,t)local ap=w.own[d]or{}for F,M in ipairs(eG(t))do
local i=ap[M]if i and i.f and(i.k=='firm'or i.k=='shop'or i.k=='store')then
for r,h in ipairs(b.Biz.firms)do if h.id==i.f and not b.Biz.retail(h)and not h.illegal and h.cond>0 then return h,r end end
end
end
end
c5=w.firmNear
function w.buyLand(...)return(m.F[4037]or m.cold(4037,function()return m,f,w,b,z,bN,cw end))(...)end
local function b6(an,bM)return b.Works.start(an,bM or b.Works.offers(an)[2])end
function w.clearLand(d,t,bM)local i=bN(d)[t]if not i or i.w or i.k=='lot'and not i.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[i.k]then return false end
return b6(b.Works.plan(d,t,'raze',nil,'me'),bM)
end
function w.buildCost(d,aI,h)if aI=='shop'then return b.Biz.upgradeCost(h)elseif aI=='store'then return 220*(h and b.Biz.size(h)or 1)elseif aI:sub(1,2)=='g:'then return b.Block.price(d,aI)elseif aI=='home'then return P(d3(d)*0.75)else return b.Block.price(d,'rent')end
end
function w.shopsPlanned(h)local r=0
for F,i in pairs(w.own[h.cid]or{})do if i.k=='shop'and i.f==h.id and i.w then r=r+1 end end
return r
end
function w.canBuild(d,t,aI)local i=bN(d)[t]if not i or i.k~='lot'then return false end
if i.b then return false,f('˜+JBNDTCD.')end
local h=(aI=='shop'or aI=='store')and c5(d,t)if(aI=='shop'or aI=='store')and not h then return false,f('–†ZW …ŒEqX.')end
if aI=='shop'and b.Plant.total(h)+w.shopsPlanned(h)+(h.b and 1 or 0)>=b.Plant.limit(h)then return false,f('–ë„CKˇO*qXWCKV.')end
return true
end
function w.build(d,t,aI,bM)local aZ,ak=w.canBuild(d,t,aI)if not aZ then return false,ak end
return b6(b.Works.plan(d,t,'build',aI,'me'),bM)end
function w.sellLot(d,t)local i=bN(d)[t]if not i or i.w or i.add or(i.k~='lot'and i.k~='rent'and i.k~='block')then return false end
return m.tx(function()local cH=b.Block.value(d,t)b.person.cash=b.person.cash+cH
bN(d)[t]=(i.k=='rent'or i.k=='block')and nil or(not i.b and{k='clear'}or nil)cw()b.err=f('¿HﬁÿB')..b.dollars(cH)..'.'return true
end)end
function w.askSell(d,t)
local i=bN(d)[t];local r=b.Block.value(d,t)b.confirm(i.k=='lot'and f('¿H»D?')or f('¿H»ﬁO?'),f('ıiKTC')..b.dollars(r)..(i.g and f('Ô@E')..b.dollars(i.c or 0)..f('Fqt')..(i.oc or 70)..f('%F‡OC')..(i.q or 8)..'/10'or'')..'.',
function()b.screen='town';local aZ=w.sellLot(d,t);if not aZ then b.err=b.err or f('˜ .')end end,f('¿'))end
function w.canCity(d,t)local i=w.plan(d)[t]if not bU(d)or not(cB[i.t]or i.t=='own'and i.o.k=='clear')then return false end
if i.t=='house'and(i.c or 5)>2 then return false,f('–óyIÁ*ZG˜+JBŒE+E∆.')end
return true
end
function w.cityBuild(d,t,X,bM)local aZ,ak=w.canCity(d,t)if not aZ or not b2[X]then return false,ak end
return b6(b.Works.plan(d,t,'build',X,'city'),bM)end
function w.site(d)w.settle(d)local bp=w.plan(d)for F,cT in ipairs({'clear','free','ruin','field','wood','house'})do
for t=1,bp.n do
local i=bp[t]if i.t==cT and(cT~='house'or(i.c or 5)<=2)or cT=='clear'and i.t=='own'and i.o.k=='clear'then return t end
end
end
end
function w.autoBuild(d,X,bM)local t=w.site(d)if not t then return false,f('˜wXd*sÚÂeC≈‡JŸ.')end
return w.cityBuild(d,t,X,bM)end
function w.menu(d,c,gn,aD)
local bg={}for F,ak in ipairs(dn)do if not ak[6]or b.year>=ak[6]then bg[#bg+1]=ak end end
local q,s=b.pager(aD,#bg,gn)return bg,q,s
end
function w.ownName(i)if i.k=='m'then return i.mn and b.Alive.monument(i.mn)or R(b2[i.s][2])end
if i.k=='block'or i.k:sub(1,2)=='g:'then return b.Block.name(i)end
local bt={floor={'¯DHË—ç·'},firm={'ı '},shop={'ı ˘'},store={'˜ '},home={'ı '},rent={'˝XÕ*Z'},lot={'ı '},clear={'¿'},raze={'˜'}}
return R(bt[i.k]or bt.clear)end
local function bX(p,ao)local cg={}for d,ap in pairs(w.own)do
local l=z.Cities()[d]for t,i in pairs(ap)do
if i.w then
if b.Works.tick(d,i,ao)then
i.w,i.mw,i.ct,i.cw,i.st=nil,nil,nil,nil,nil;at={}local au=w.ownName(i)
if i.k=='raze'then cg[#cg+1]=function()b.Works.cleared(d,t,i)end
elseif i.k=='shop'then
for F,h in ipairs(b.Biz.firms)do
if h.id==i.f then
local gq=b.Biz.nextWorkshopProduct(h)b.Plant.rooms(h);h.ext=(h.ext or 0)+1;b.Plant.grow(h);h.cond=E(10,(h.cond or 8)+1)
au=f('˘ ‚Ññ')..h.level..(h.level<=3 and' ('..gq..')'or'')..f('G¯ÏiN')h.lastEvent=f('˙ ')..au..'.'end
end
elseif i.k:sub(1,2)=='g:'or i.k=='rent'then b.Block.made(i)elseif i.k=='home'then
local eQ=P((W.monthlyRoomRent(l)or 40)*w.address(d,t))aw.addProp(d,{cond=10,upkeep=B(4,P(eQ*0.18)),tenant=false,rentRate=eQ,tp=4,f=1})elseif i.k=='m'then
if i.mv then cg[#cg+1]=function()b.Works.moved(d,i)end
elseif i.s=='social'then local q,s=b.Works.social(d,t);b.Politics.changeApproval(d,q-s);au=au..f('. –ë +')..q..f('%F‡⁄RÕC-')..s..'%'
elseif not i.ci then b.Politics.changeApproval(d,b2[i.s][4])end
local x=tonumber(i.s)if x==1 and l.services and not l.services[1]then au=au..f('G˙HVÃ^WUEX')end
W.refresh()end
if not i.ci or d==z.S(b.hero)then b.log(f('˜'),f('–ì: ')..au..'.')end
if ao and not i.ci and not ao.stopReason then ao.stopReason=f('˜HËq√@]')..au..'.'end
end
elseif i.k=='rent'and not i.g and l and not l.ghost then b.Block.grid(d,t)end
end
end
for F,a8 in ipairs(cg)do a8()end
if#cg>0 then cw();W.refresh()end
end
w.week=bX
local function gf(...)return(m.F[4038]or m.cold(4038,function()return cW,f,a5,R,b,z end))(...)end
local function dA(d,t,aY)
local l,i=z.Cities()[d],w.plan(d)[t]local p,cK=b.person,bU(d)local aM={}local function aa(dL,a8)if#aM<4 then aM[#aM+1]={dL,a8}end end
local function cR(a8)return function()local aZ,ak=a8();if ak or not aZ then b.err=b.err or not aZ and(ak or f('˜ .'))or nil end end end
local function cN(gi,dw,f8)return function()if p.cash<dw then b.err=f('¯ ')..b.dollars(dw)..'.';return end
if not b.Week.spend(gi)then return end
m.tx(function()p.cash=p.cash-dw;b.err=f8()end)end
end
local function cE(r,ak)p.stress=B(0,(p.stress or 0)-r);p.mood=E(100,(p.mood or 60)+ak)end
local function es()if cK then aa(f('¿‡HﬂMeﬁ'),function()w.mode='city';b.page=1 end)end
end
local function db()if cK then aa(f('–† '),b.go('orders'))end end
local function cP(k)aa(k.town and f('˛ —ç« EKÀ')or f('˛ '),function()b.Owner.go(d,t)end)end
local function cQ(q,X)return function()b.Works.tender(b.Works.plan(d,t,q,X,'me'))end end
local function cD(q,X)return' ¬∑ '..f(' ')..b.dollars(b.Works.usual(d,b.Works.plan(d,t,q,X,'me')))end
if i.t=='obj'then
local e,bQ=w.grade(d,i.k,i.u)
local au=i.k==19 and select(2,W.shopProfile(l,i.u))or i.k>=15 and i.k<=18 and W.utility(l,i.k)or i.k==13 and(W.placeName(13):gsub('—ã$','')..': '..(l.items[i.u]and z.product(l,i.u)or''))or W.placeName(i.k)local aG=f('¿‡H@EÂ')..W.yearBuilt(l,i.k,i.u)..f('F‡OC')..d2(e)..', '..e..'/10. '
if not i.open then aG=aG..f('–ó.')else
local gb=l.services and l.services[i.k]or l.business and l.business[i.k]local r=W.staff(gb,W.private(i.k)and i.u or w.rank(d,i.k,i.u))if(r or 0)>0 then aG=aG..f('–†ˆ ')..r..f(' . ')end
if W.private(i.k)then local x,gE=W.company(l,i.k,i.u);aG=aG..f('˙ ')..b.dollars(P(x))..f('P XFJ ')..b.dollars(P(gE))..'.'end
end
if aY and i.open then
local g=i.k
if g==1 or g==2 then aa(f('–£'),function()b.open('edu_law',1)end)
elseif g==3 or g==22 then aa(f('˛ '),b.go('clinic'))elseif g==5 or g==6 or g==14 then aa(f('–ë'),function()b.open('transit',1)end)elseif g==19 or g==21 then aa(f('ı'),b.go('shop'))elseif g==13 then aa(f('–† '),function()b.open('jobs',1)end)
elseif g==20 then aa(f('ı'),function()b.open('jobs',2)end)elseif g==9 then aa(f('˙&VI›30 '),cN(30,0,function()cE(5,5);return f('¿‡“F”Ú·“ÀG¯Li-5.')end))
elseif g==12 then aa(f('‰A›1 F$1'),cN(60,1,function()cE(8,8);if p.museumDay~=N()then p.museumDay=N();aj.gainCraft(p,13,1)end;return f('–¢ . ¯ -8,  +1.')end))end
end
local k=b.Owner.of(d,t)if k then aG=aG..(k.town and f(' –óﬁOCeﬁFUpﬂ —çH.')or f(' –•: ')..k.name..(b.Owner.sells(k)and f('F”ﬁ¡.')or'.'));if aY then cP(k)end end
if b.Works.can(d,t)then db()end
return au,aG,aM
elseif i.t=='own'then
local k=i.o
local au=w.ownName(k)if k.w then
local bi=k.py~='c'if k.st then
if bi or cK then aa(f('¯Ò⁄I«'),function()b.Works.tender(b.Works.plan(d,t,'go',nil,bi and'me'or'city'))end)end
return au,f('¿XÌr’^ …ZFN&BDT.'),aM
end
if k.cw then
local dI=b.Works.firm(k.cw.f);local aF=dI and(dI.workers>=100 and 20 or dI.workers>=20 and 5)or 1
aa(f('˙Nﬂˇ¡]')..aF,cR(function()return b.Works.crew(d,t,aF)end))
if k.cw.n>0 then aa(f('ıLƒIÂ˘]')..E(aF,k.cw.n),cR(function()return b.Works.crew(d,t,-E(aF,k.cw.n))end))end
return au,f('–†&ˆMœFRU]')..k.cw.n..(k.cw.n>0 and f('G˙DJŸI=R]')..k.w or f('G–†&BDT'))..'.',aM
end
return au,(k.ct and k.ct.n..f(', ˆ ')..k.ct.p..'. 'or'')..f('˙DJŸI=R]')..k.w..'.'..(k.ct and k.ct.r>0 and f(' –ïˇ¡ qQﬂ')..b.dollars(k.ct.r)..'.'or'')..(k.ct and k.ct.w and f(' –†&BDT:W @Œ.')or'')..(k.mv and f(' ¿&Z^yMDHCﬁOÙ')or''),aM
end
if k.k=='m'then
if k.s=='bc'and aY then aa(f('–ë'),function()b.open('stock',1)end);aa(f('ı'),function()b.open('jobs',2)end)end
if(k.s=='park'or k.s=='sq')and aY then aa(f('¿ ¬∑ 1 '),cN(60,0,function()cE(10,6);return f('–ßf ’^ÁG¯Li-10.')end))end
db();local o=b.Owner.of(d,t);if aY and o then cP(o)end
return au,(k.mn and f('–ëHqF˘ViAYIoYUÙ')or f('¿‡H@EeZ]')..w.effect(d,b2[k.s])..'.'),aM
elseif k.k=='firm'or k.k=='shop'or k.k=='store'then
local h,r
for M,A in ipairs(b.Biz.firms)do if A.id==k.f then h,r=A,M end end
if not h then return au,'',aM end
aa(f('–£N⁄IRZ'),function()b.Biz.selIdx=r;b.open('business',1)end)if b.Plant.has(h)and k.k=='firm'then aa(f('–ó'),function()b.Plant.open(h)end)end
local ga=not b.Biz.retail(h)and not h.illegal
if k.k=='firm'and aY then aa(f('‰ÊIK^d'),function()b.confirm(f('‰ÊIREK^d?'),h.name..f(':PiKTC')..b.dollars(b.Biz.liquidationValue(h))..f(' BSFU‹DÒÁG–óﬁOC‡ÒVÃPj‘^dFRE≈Íƒ.'),cR(function()return b.Power.shut(d,t)end),f('–ó'))
end)end
if k.k~='firm'and aY then aa(f('˜')..cD('raze'),cQ('raze'))end
return k.k=='firm'and h.name or au,f('˛ ')..b.dollars(h.cash)..f(', ˘ ')..(h.level or 1)..f('FDÒA')..h.cond..'/10. '
..(not ga and f('˙RiwˆM^jZ ﬁO.')or b.Plant.total(h)>=b.Plant.limit(h)and f('‰X‘DH@ ˘RZ.')or f('–¶ ÿhDHﬂÌﬁOˆ ~AKDﬂoŸ=s DÙ')),aM
elseif k.k=='home'then
local bi=b.Works.homeAt(d,t)if not bi then return au,'',aM end
if aY then aa(f('–£'),function()b.estate=bi;b.screen='estate'end);aa(f('˛'),function()b.estate=bi;b.screen='home_up'end);aa(f('–≠'),function()b.Block.open(d,t)end);aa(f('˜')..cD('raze'),cQ('raze'))end
return b.Market.homeName(bi),f('˜‡OC')..bi.cond..'/10. '..(bi.tenant and f('˜ﬁÿ~˘j.')or''),aM
elseif k.k=='rent'or k.k=='block'then
if aY then aa(f('–≠·AAKˇO'),function()b.Block.open(d,t)end);if not k.add then aa(f('¿'),function()w.askSell(d,t)end)end;aa(f('˜')..cD('raze'),cQ('raze'))end
return au,f('–ñ~˘iQM')..b.dollars((function()b.Block.grid(d,t);return b.Block.income(d,k)end)())..f('PW=RˆFqt')..(k.oc or 70)..'%.'..(k.add and f(' ¯Í DHM—ç·.')or''),aM
elseif k.k=='lot'then
if aY then
if k.b then aa((k.b=='house'and f('˜∆AZ')or k.b=='bld'and f('˜')or k.b=='wood'and f('ı')or f('–†'))..cD('raze'),cQ('raze'))if k.b=='house'or k.b=='bld'then aa(f('¿L=R»K^œ¡ ›')..b.dollars(b.Block.takeCost(d,k.b)),function()b.Block.take(d,t)end)end
else
local h=c5(d,t)local function s(dL,aI)aa(dL..cD('build',aI),function()local aZ,ak=w.canBuild(d,t,aI);if aZ then cQ('build',aI)()else b.err=ak end end)end
if h and b.Plant.total(h)+w.shopsPlanned(h)<b.Plant.limit(h)then s(f('–¶'),'shop')end
if h and not w.store(h)then s(f('˜'),'store')end
aa(f('¿‡HT...'),function()b.Block.raise(d,t)end)end
if#aM<4 then aa(f('¿'),function()w.askSell(d,t)end)end
end
return au,k.b and(f('¯B¡ DT]')..b.lower(k.bk and W.placeName(k.bk)~=''and W.placeName(k.bk)or R(cW[k.bk]or cB[k.b]))..f('G¿L= DH√*DWENDT.'))or f('–£DÌDFÿDHTG˜◊PœCM‡À^WBqX.'),aM
end
es();local o=b.Owner.of(d,t);if aY and o then cP(o)end
return au,f('–ós[eﬁ.'),aM
elseif cW[i.t]then
local g=i.t
local cS=({hall={'–ú—çF÷pF…SAAˆ eﬁ.'},bank={'˛=TiAQ.'},club={'˜·ÁFqFh.'},park={'˜SÁF“iAp∆uEœy@G–óyIKS…ˆÃWL÷.'},church={'–¢F”◊dF œZ.'}})[g]
if aY then
if g=='hall'then aa(cK and f('ı ')or f('ı'),b.go('politics'))elseif g=='bank'then aa(f('ı'),function()b.open('bank',1)end)elseif g=='club'then aa(f('ı'),function()b.open('underworld',1)end)
elseif g=='park'then aa(f('¿ ¬∑ 1 '),cN(60,0,function()cE(10,6);return f('–ßf ’^ÁG¯Li-10.')end))else aa(f('¿ŸVIÂ≈›30 '),cN(30,0,function()cE(6,3);return f('˜F+G¯Li-6.')end))end
end
if g=='park'or g=='church'then db()end
local o=b.Owner.of(d,t);if aY and o then cP(o)end
return R(cW[g]),R(cS),aM
end
local ca=w.landPrice(d,t)local aG=i.t=='house'and(f('˜‡OC')..d2(i.c or 5)..', '..(i.c or 5)..'/10. ')or''
if ca then
local c3=w.far(d,t)if c3 and c3<=3 then aG=aG..(c3==1 and f('–†Z^ NFs^j[eG')or f('˝ENA…JU]')..c3..'. ')end
aG=aG..(b.Works.razeMan(i)>0 and(f('–†fDËYE')..b.dollars(b.Works.usual(d,b.Works.plan(d,t,'raze',nil,'me')))..'. ')or'')
local h=c5(d,t)if h then aG=aG..f('–†ZP qX]yIÿKDﬂ˘.')end
local k=b.Owner.of(d,t)if k then
local bv=b.Owner.notice(d)[t]aG=aG..(bv and i.t=='house'and f('¿Hﬁ¡Ã]')..b.lower(R(bv.h[1]))..f('F‡OC')..bv.cond..f('/10FZ+M')..bv.rooms..'. '
or b.Owner.sells(k)and f('¿Hﬁ¡[B')..b.dollars(b.Owner.price(k))..'. 'or f('¯C”ﬁ¡ÃFÿ”ﬂdG'))..(k.town and f('–ós[eﬁ.')or f('–•: ')..k.name..'.')
if aY then
if bv and i.t=='house'then aa(f('˛ﬂ›')..b.dollars(bv.price),function()b.confirm(f('˛: ')..R(bv.h[1])..'?',f('˜‡OC')..bv.cond..f('/10FZ+M')..bv.rooms..'.',cR(function()return b.Market.buyHome(d,bv)end),f('˛'))end)end
cP(k)end
elseif aY then
aa(f('˛ﬂ›')..b.dollars(ca),function()b.confirm(f('˛ﬂD?'),R(cB[i.t])..'. '..f('–¶ ')..b.dollars(ca)..f(',   ')..b.dollars(p.cash)..'.',cR(function()return w.buyLand(d,t)end),f('˛'))
end)end
if i.t~='house'or(i.c or 5)<=2 then es()end
if cK and i.t~='free'then db()end
end
return R(cB[i.t]),aG,aM
end
w.describe=dA
function w.nameOf(d,t)return(dA(d,t,false))end
local function e5()local d=w.cid or z.S(b.hero)
local l=d and z.Cities()[d]if not l then return nil end
return d,l,d==z.S(b.hero)end
function w.show(d,t)w.cid=d;w.mode=nil;w.back=nil
w.settle(d)if t then w.sel=t;w.d=H((t-1)/a5)+1 end
b.screen='town'end
function w.showFirm(h)
w.settle(h.cid)for t,i in pairs(w.own[h.cid]or{})do if i.k=='firm'and i.f==h.id then return w.show(h.cid,t)end end
w.show(h.cid)end
local function fZ(...)return(m.F[4039]or m.cold(4039,function()return f,a5,R,w,b,z,ad,dA,H,gf,bU,e5 end))(...)end
local function fW(...)return(m.F[4040]or m.cold(4040,function()return W,f,w,b,z,bU,E,P,e5 end))(...)end
function w.tags(d)local O,l={},z.Cities()[d]local p=b.person
local dQ=#aw.props(d)if dQ>0 then O[#O+1]=dQ==1 and f(' ¡')or f('…C~¡]')..dQ elseif aw.lease and aw.lease.cid==d then O[#O+1]=f('OVC~¡')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==d then O[#O+1]=f('')end
if b.Politics and b.Politics.mayorCid==d then O[#O+1]=f(' —ç')end
local bK=0
for F,h in ipairs(b.Biz and b.Biz.firms or{})do if h.cid==d then bK=bK+1;if bK==1 then O[#O+1]=h.name end end end
if bK>1 then O[#O+1]=f('Aˇ¡zR]')..(bK-1)end
local eq={}for F,n in ipairs(l.cells)do eq[n]=true end
for F,v in ipairs(b.Transit and b.Transit.vehicles or{})do if eq[v.hex]then O[#O+1]=b.Transit.name(v)end end
for F,i in pairs(w.own[d]or{})do if i.k=='lot'or i.k=='rent'then O[#O+1]=f('');break end end
local k=b.Family and b.Family.p
if k and k.cid==d then O[#O+1]=k.n end
if p and p.home==d and not p.noKin then O[#O+1]=f('')end
return O
end
local function fz(a2)local r=N()-a2
return r<=0 and f('')or r<60 and r..f('zG+q')or r<720 and H(r/30)..f(' yG+q')or H(r/365)..f(' . ')
end
local function fU(...)return(m.F[4041]or m.cold(4041,function()return bP,f,w,b,z,fz end))(...)end
local function a_()w.own,w.fix,w.cid,w.sel,w.d,w.mode={},{},nil,nil,1,nil;at={}end
m.reg('town',{reset=a_,week_end=bX,year_end=function()at={}end,extra=function()return{o=w.own,f=w.fix}end,
setExtra=function(a)a_()w.own,w.fix=a.o or{},a.f or{}if(next(w.own)or next(w.fix))and#z.Cities()>0 then W.refresh()end
end,screens={town=fZ,town_sum=fW,spots=fU},})
end
do
local b=m.V
local I=b.Iso
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local ac=b.roll
local z=b.World
local aE,cj,cG,bz,aW,ai,ar,dz,j=I.walls,I.flat,I.gable,I.hip,I.round,I.tree,I.line,I.cover,I.P
local bt=6
local b1,cd,d7,cf,dl,d8=40,30,240,130,526,165
local aV={tall={},cache=nil}b.TownArt=aV
local function bR(Q,v,o,K,u,y,fC,dP)cG(Q,v,Q+o,v+K,u,y,fC);aE(Q,v,Q+o,v+K,0,u,{nl=dP or 2,wh=4})end
local function aP(af,bD,ah,aU,u,f5,dP,o)cj(af,bD,ah,aU,u);aE(af,bD,ah,aU,0,u,{nl=dP,fl=f5,w=o or 2})end
local function fI(af,aU,ah,fa,d4,r)local l={}for g=0,r-1 do
local Q=af+(ah-af)*(g+0.5)/r
local a,c=j(Q,aU,0)for k=0,2 do local q,s=c-fa,c-d4;if k%2==1 then q,s=s,q end;l[#l+1]=a-1+k;l[#l+1]=q;l[#l+1]=a-1+k;l[#l+1]=s end
if g<r-1 then local bE,bF=j(af+(ah-af)*(g+1.5)/r,aU,0);l[#l+1]=a+1;l[#l+1]=c-d4;l[#l+1]=bE-1;l[#l+1]=bF-d4;l[#l+1]=bE-1;l[#l+1]=bF-fa end
end
I.path(l)end
local function d0(af,bD,ah,aU,u,y,r)cG(af,bD,ah,aU,u,y,'v',3)fI(af+0.02,aU,ah-0.02,1,u-1,r)aE(af,bD,ah,aU,0,u,{})ar({af-0.04,aU+0.05,0,ah+0.04,aU+0.05,0,ah+0.04,bD,0})end
local function c4(af,bD,ah,aU)local l={}
local function eX(q,s,n,K,r)for g=0,r do local k=g/r;local Q,v=q+(n-q)*k,s+(K-s)*k;for F,aF in ipairs({3,5,0,3})do l[#l+1]=Q;l[#l+1]=v;l[#l+1]=aF end end end
eX(af,aU,ah,aU,7);eX(ah,aU,ah,bD,7)ar(l)end
local function du(af,bD,ah,aU,r)local l={}for g=0,r do local Q=af+(ah-af)*g/r;local q,s=bD,aU;if g%2==1 then q,s=s,q end;for F,o in ipairs({Q,q,0,Q,s,0})do l[#l+1]=o end end
ar(l)end
local function eP(v)local l={}for g=0,10 do local Q=g/10;for F,o in ipairs({Q,v-0.03,0,Q,v+0.07,0,Q,v+0.04,0,E(1,Q+0.1),v+0.04,0,E(1,Q+0.1),v,0,Q,v,0,Q,v-0.03,0})do l[#l+1]=o end end
ar(l)end
local function cb(af,ah,v,u,cz)cj(af,v-0.05,ah,v+0.05,u,0);aE(af,v-0.05,ah,v+0.05,1,u,{nl=cz,wh=3,dark=2})end
local function em(af,ah,v,aF)local l={}for g=0,6 do local Q=af+(ah-af)*g/6;for F,o in ipairs(g%2==0 and{Q,v,aF,Q,v+0.1,aF-4}or{Q,v+0.1,aF-4,Q,v,aF})do l[#l+1]=o end end
for F,o in ipairs({ah,v+0.1,aF-4,af,v+0.1,aF-4,af,v,aF,ah,v,aF})do l[#l+1]=o end
ar(l);dz({af,v,aF,ah,v,aF,ah,v+0.1,aF-4,af,v+0.1,aF-4})
end
local function cF(Q,v,u)local a,c=j(Q,v,0)local l={}for k=0,3 do local q,s=c+k*0.6,c+k*0.6-u;if k%2==1 then q,s=s,q end;l[#l+1]=a+k;l[#l+1]=q;l[#l+1]=a+k;l[#l+1]=s end
I.path(l)end
local function bQ()local q,s={j(0.1,0.9,4)},{j(0.9,0.9,20)}for k=0,1 do I.path({q[1],q[2]-k,s[1],s[2]-k});local n,K={j(0.1,0.9,22)},{j(0.9,0.9,2)};I.path({n[1],n[2]-k,K[1],K[2]-k})end
end
local ag={}ag[1]=function(x)ai(0.86,0.86,13);ai(0.62,0.92,12)I.flag(0.5,0.4,24,14);bz(0.14,0.2,0.86,0.58,17,8);cF(0.5,0.58,7);aE(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ag[2]=function()I.flag(0.42,0.42,40,10);aW(0.42,0.42,9,9,20,29,'dome')
d0(0.3,0.5,0.56,0.8,15,7,4)aP(0.1,0.16,0.88,0.6,18,2,8);ai(0.85,0.85,13);ai(0.1,0.9,12);return 46
end
ag[3]=function()I.redcross(0.42,0.34,46,13)aP(0.52,0.54,0.88,0.84,13,1,3);aP(0.14,0.16,0.74,0.54,36,4,6);I.car(0.3,0.8,true);ai(0.12,0.78,11);return 56
end
ag[22]=function()I.redcross(0.4,0.4,30,11);aP(0.16,0.2,0.7,0.62,21,2,5);ai(0.84,0.7,15);ai(0.8,0.88,12);ai(0.4,0.86,10);return 40 end
ag[23]=function()bR(0.12,0.18,0.6,0.36,15,10,'u',5);ai(0.84,0.36,15);ai(0.86,0.66,14);ar({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});c4(0.08,0.1,0.94,0.92);return 34 end
ag[4]=function()I.car(0.5,0.88,true);I.flag(0.36,0.36,24,13)cj(0.16,0.18,0.76,0.66,22);cF(0.46,0.66,8)aE(0.16,0.18,0.76,0.66,18,22,{dark=1});aE(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ag[5]=function()cj(0.14,0.56,0.86,0.8,11,0);cb(0.2,0.5,0.7,7,5);cb(0.55,0.85,0.7,7,5)
ar({0.16,0.8,0,0.16,0.8,11});ar({0.5,0.8,0,0.5,0.8,11});ar({0.84,0.8,0,0.84,0.8,11})aP(0.14,0.16,0.6,0.4,14,1,5,3);ai(0.8,0.28,14);return 24
end
ag[6]=function()cb(0.02,0.3,0.84,9,4);cb(0.34,0.62,0.84,9,4);cb(0.66,0.9,0.84,10,2);eP(0.84)
local a,c=j(0.5,0.56,33)bz(0.4,0.36,0.6,0.56,40,12);I.path({a-6,c-6,a-2,c-5,a-2,c,a-6,c-1,a-6,c-6,a-4,c-3,a-3,c-4});aE(0.4,0.36,0.6,0.56,14,40,{})bz(0.08,0.28,0.92,0.58,14,8);aE(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ag[7]=function()cb(0.3,0.62,0.8,8,0);cb(0.64,0.86,0.8,12,1);eP(0.8);bR(0.12,0.14,0.34,0.46,13,8,'v',1);bR(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
ag[8]=function()for g=2,0,-1 do aP(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
ar({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});ar({0.55,0.6,34,0.55,0.6,18})
bR(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
ag[9]=function(x)for g=0,5 do local q=g*1.05+0.5;if math.sin(q)+math.cos(q)>0 then ai(0.5+0.38*math.cos(q),0.5+0.38*math.sin(q),8)end end
if x%2==0 then
local a,c=j(0.5,0.5,34);I.path({a,c-13,a-2,c-11,a-2,c-8,a+2,c-8,a+2,c-11,a,c-13,a,c-8,a-4,c-5,a+6,c-9,a-4,c-5,a-2,c,a+2,c,a+3,c-7});aW(0.5,0.5,3,3,8,34)
else aW(0.5,0.5,4,1,8,44)end
aP(0.4,0.4,0.6,0.6,8,1,0);I.disc(0.5,0.5,17);I.disc(0.5,0.5,24)for g=0,5 do local q=g*1.05+0.5;if math.sin(q)+math.cos(q)<=0 then ai(0.5+0.38*math.cos(q),0.5+0.38*math.sin(q),8)end end
return 46
end
ag[10]=function()
local a,c=j(0.44,0.68,13);I.path({a-7,c-4,a+5,c+3,a+5,c-5,a-7,c-12,a-7,c-4,a-7,c-12,a-1,c-3,a+5,c-5})bz(0.16,0.22,0.74,0.66,20,9);aE(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});ai(0.86,0.56,14);ai(0.6,0.88,11);return 36
end
ag[20]=function(x,gP)local u=gP>=1950 and 52 or 34;aP(0.24,0.22,0.68,0.64,u,H(u/7),5);aP(0.16,0.2,0.86,0.8,8,1,7);return u+6 end
ag[11]=function()bz(0.66,0.24,0.84,0.42,42,9);aE(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})cj(0.12,0.26,0.64,0.68,17);for g=0,2 do local af,ah=0.16+g*0.16,0.27+g*0.16;ar({af,0.68,0,af,0.68,11,ah,0.68,11,ah,0.68,0,af,0.68,4,ah,0.68,4,ah,0.68,8,af,0.68,8})end
aE(0.12,0.26,0.64,0.68,0,17,{});I.car(0.46,0.88,true);return 54
end
ag[12]=function()d0(0.2,0.14,0.8,0.7,19,12,6);ai(0.12,0.88,11);ai(0.9,0.82,12);return 38 end
ag[13]=function(x,F,F,cr)if not cr then I.smoke(0.2,0.2,60,8);I.smoke(0.4,0.2,50,7)end
aW(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local af,ah=0.08+g*0.17,0.25+g*0.17
ar({af,0.84,14,af,0.84,23,ah,0.84,14,ah,0.38,14,af,0.38,23,af,0.84,23})local q,s={j(af,0.84,23)},{j(af,0.38,23)};local n,K={j(ah,0.38,14)},{j(ah,0.84,14)}I.hatch(q[1],q[2],s[1],s[2],n[1],n[2],K[1],K[2],4);dz({af,0.84,14,af,0.84,23,af,0.38,23,ah,0.38,14,ah,0.84,14})
end
aE(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aW(0.2,0.2,4,3,0,60);aW(0.4,0.2,4,3,0,50);c4(0.04,0.04,0.96,0.95);return 62
end
ag[14]=function()local a,c=j(0.56,0.7,0)I.path({a-20,c-12,a-22,c-20,a-18,c-19,a-13,c-12,a+12,c+3,a+16,c+7,a+10,c+7,a-18,c-9,a-20,c-12})
I.path({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});I.path({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3,a-6,c-2,a-15,c+8})I.mark({a-22,c-20,a-18,c-19,a-13,c-12,a+16,c+7,a+10,c+7,a-18,c-9});I.mark({a-2,c-5,a+12,c-15,a+17,c-14,a+6,c-1});I.mark({a-5,c-2,a-16,c+8,a-11,c+9,a+4,c+3})
ar({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do ar({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
bR(0.14,0.1,0.42,0.34,10,10,'v',0);aW(0.78,0.26,3,3,0,22);return 30
end
ag[15]=function(F,F,F,cr)if not cr then I.smoke(0.74,0.6,38,9)end
aW(0.74,0.64,14,9,0,36);aW(0.3,0.72,14,9,0,34)aP(0.16,0.14,0.7,0.4,20,2,6);aW(0.84,0.2,3,2,0,54);return 56
end
ag[16]=function()aW(0.48,0.48,11,13,26,40,'cone')ar({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aW(0.48,0.48,3,3,0,26)
bR(0.1,0.16,0.26,0.24,8,6,'u',1);ai(0.84,0.82,12);ai(0.14,0.82,13);return 68
end
ag[17]=function()for F,n in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local a,c=j(n[1],n[2],5);I.path({a-13,c,a+13,c,a,c-8,a,c+8});aW(n[1],n[2],15,15,0,5)end;bR(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
ag[18]=function(x)for F,n in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local a,c=j(n[1],n[2],0);local y=n[3]local l={a-y,c,a-y*0.6,c-y*0.5,a-y*0.3,c-y*0.45,a,c-y*0.8,a+y*0.3,c-y*0.55,a+y*0.7,c-y*0.4,a+y,c,a-y,c}I.path(l);for g=0,4 do local q=a-y*0.6+g*y*0.3;I.path({q,c-2-g%3*2,q+4,c-4-g%2*2,q+3,c-1})end
I.mark(l)end
return 18
end
ag[19]=function(x)local u=x%3==0 and 24 or 15
em(0.18,0.68,0.64,11)if u>20 then cj(0.16,0.22,0.7,0.64,u)else bz(0.16,0.22,0.7,0.64,u,8)end
if u>20 then aE(0.16,0.22,0.7,0.64,12,u,{nl=5,wh=5})end
aE(0.16,0.22,0.7,0.64,0,E(u,12),{nl=3,w=5,wh=4});if u<=20 then aE(0.16,0.22,0.7,0.64,12,u,{})end
ai(0.86,0.5,12);ai(0.5,0.9,10);return u+10
end
ag[21]=function()for F,n in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do cG(n[1],n[2],n[1]+0.32,n[2]+0.24,8,6,'u',2);ar({n[1],n[2]+0.24,0,n[1],n[2]+0.24,8});ar({n[1]+0.32,n[2]+0.24,0,n[1]+0.32,n[2]+0.24,8});aP(n[1]+0.03,n[2]+0.05,n[1]+0.29,n[2]+0.2,4,1,0)end
return 22
end
ag.hall=function(x)I.flag(0.46,0.5,70,12);bz(0.37,0.42,0.57,0.62,46,24,2)local a,c=j(0.47,0.62,38);I.path({a-3,c-3,a+3,c,a+3,c+5,a-3,c+2,a-3,c-3,a,c+1,a+1,c-2})aE(0.37,0.42,0.57,0.62,10,46,{});bz(0.1,0.2,0.88,0.6,20,9)aE(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});ai(0.14,0.86,11);ai(0.86,0.84,12);return 82
end
ag.flat=function(x)aP(0.18,0.22,0.82,0.54,60,9,7);ai(0.3,0.8,12);ai(0.7,0.82,13);I.car(0.5,0.94,x%2==0);return 62 end
ag.bc=function(x)aP(0.3,0.24,0.66,0.58,76,12,6,3);aP(0.16,0.18,0.86,0.76,9,1,8);ar({0.48,0.4,76,0.48,0.4,92});I.car(0.5,0.94,x%2==0);return 92 end
ag.sq=function()for g=0,3 do local q=0.8+g*1.57;ai(0.5+0.36*math.cos(q),0.5+0.36*math.sin(q),12)end;I.disc(0.5,0.5,9);I.disc(0.5,0.5,19);return 24 end
ag.bank=function()d0(0.22,0.2,0.78,0.72,22,10,5);I.car(0.5,0.92,true);return 40 end
ag.club=function(x)local q,s={j(0.2,0.62,22)},{j(0.66,0.62,22)}I.path({q[1],q[2],s[1],s[2],s[1],s[2]-9,q[1],q[2]-9,q[1],q[2],q[1]+3,q[2]-3,q[1]+6,q[2]-4,s[1]-5,s[2]-7,s[1]-3,s[2]-3});I.mark({q[1],q[2],s[1],s[2],s[1],s[2]-9,q[1],q[2]-9})
aP(0.14,0.2,0.74,0.64,18,1,0);cF(0.42,0.64,9);ai(0.88,0.7,13);return 34
end
ag.church=function(x)ai(0.86,0.86,14);ai(0.9,0.5,13)if x%2==0 then I.cross(0.3,0.66,56,11);aW(0.3,0.66,8,8,34,46,'dome')else I.cross(0.3,0.66,66,10);bz(0.2,0.56,0.4,0.76,38,28,2)end
aE(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});cG(0.34,0.2,0.7,0.72,17,14,'v',3);aE(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ag.park=function(x)for F,n in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do ai(n[1],n[2],n[3])end
local a,c=j(0.52,0.56,0);I.path({a-6,c-2,a-1,c-2,a+4,c,a+9,c});I.path({a-10,c+2,a-4,c+3})I.disc(0.52,0.56,15,true);I.disc(0.52,0.56,18)for F,n in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do ai(n[1],n[2],n[3])end
return 26
end
local function f_(...)return(m.F[4042]or m.cold(4042,function()return I,du,bR,c4,aP,ai end))(...)end
local function gM(x,gF)
local bg={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for g,n in ipairs(bg)do if not(gF and(g+x)%2==0 or I.lod>0 and g%3==2)then ai(n[1],n[2],15+(x*7+g*5)%7,(x+g*3)%5<3)end end
return 26
end
local function f1(x)local u=x%3
if u==0 then du(0.1,0.1,0.9,0.9,9)elseif u==1 then local l={};for g=0,9 do local v=0.1+g*0.09;local q,s=0.1,0.9;if g%2==1 then q,s=s,q end;for F,o in ipairs({q,v,0,s,v,0})do l[#l+1]=o end end;ar(l)else for g=0,2 do for k=0,2 do if(g+k)%2==0 then aW(0.22+g*0.28,0.22+k*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function gt(...)return(m.F[4043]or m.cold(4043,function()return I,j,dz,ar end))(...)end
local function e7(x)for g=0,3 do local a,c=j(0.25+(g*37+x*13)%50/100,0.25+(g*23+x*29)%55/100,0);I.path({a-4,c-4,a-1,c,a-1,c-6,a,c,a+3,c-5})end;return 6 end
local function gL(x)for g=0,2 do local a,c=j(0.3+g*0.2,0.7-g*0.22+(x+g)%3*0.1,0);I.path({a-12,c,a-7,c-2,a-2,c,a+3,c-2,a+8,c})end;return 2 end
local function gN()ar({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});ar({0.3,0.3,55,0.3,0.3,34})
aE(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do ar({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
ar({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});ar({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local a,c=j(0.46,0.86,0);I.path({a-9,c,a-3,c-5,a+3,c-5,a+9,c,a-9,c});return 60
end
local function gk(...)return(m.F[4044]or m.cold(4044,function()return b,du,bz,B,E,aP,ai,aE end))(...)end
aV.KIND=ag
local function fY(...)return(m.F[4045]or m.cold(4045,function()return I,ag,j,b,em,bQ,aW,f_,c4,f1,cG,ar,B,gk,ac,gt,aP,ai,aE,e7,gM,gN end))(...)end
local function gm(d,l,K,t,M)local x=ac(d*53+K*400+(t+9)*20+M+9,843,1000)if K==3 and M-t>=6 or K~=3 and(l.class or 1)<=2 and l.river and M-t>=8 then return gL(x)end
if x%3==0 then e7(x)end
end
local fh={[3]=1,[6]=1,hall=1}local function ch(...)return(m.F[4046]or m.cold(4046,function()return dl,d7,d8,b1,cd,I,bt,cf,fY,ar,B,E,gm end))(...)end
function aV.draw(d,K,bp)local n=aV.cache
if not n or n.plan~=bp or n.d~=K or n.cid~=d then
local l=z.Cities()[d]
local O,df
for dN=0,3 do I.lod=dN;O,df=ch(d,l,K,bp);if#O<=800 then break end end
I.lod=0
n={plan=bp,d=K,cid=d,out=O,tall=df}aV.cache=n
end
I.show(n.out)return n
end
function aV.spot(r)local t,M=(r-1)%bt,H((r-1)/bt);return d7+(t-M)*b1,d8+(t+M+1)*cd end
function aV.touch(a,c)local df=aV.cache and aV.cache.tall or{}for d_=2*bt-2,0,-1 do
for t=B(0,d_-bt+1),E(bt-1,d_)do
local r=(d_-t)*bt+t+1
local fJ,eu=aV.spot(r)local b3=math.abs(a-fJ)if b3<=b1 and c<=eu+cd*(1-b3/b1)and c>=eu-B((df[r]or 0)*(b3<b1*0.62 and 1 or 0),cd*(1-b3/b1))then return r end
end
end
end
function aV.pick(...)return(m.F[4047]or m.cold(4047,function()return aV,b1,cd,cf,b,H,B end))(...)end
function aV.label(r,x,ap)
local a,c=aV.spot(r)local o=15+H(utf8.len(x)*9.6)local da,co=ad(a-H(o/2),2,478-o),c+cd-15
if co+20>dl then co=dl-20 end
b.cut(da,co,o,19);b.box(da,co,o,19)if ap then b.ink(da,co,4,19)end
b.text(da+(ap and 5 or 2),co,x,o-(ap and 6 or 4),16,true)end
function aV.named(i,dE)return fh[i.t=='obj'and i.k or i.t]and dE end
m.reg('townart',{reset=function()aV.cache=nil end})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,aw,w=b.World,b.Civic,b.Items,b.Town
local function R(v)return f(v[1],v[2])end
local function N()return b.elapsed or 0 end
local function a1(r)return-H(-r)end
local function ab(r)return b.Scene.dice(r)end
local L={gone={},job=nil,dir=nil}b.Works=L
local function bU(d)return b.Politics.mayorCid==d end
local function ap(d)local y=w.own[d];if not y then y={};w.own[d]=y end;return y end
function L.wage(d)return ad(P((W.meanWeeklyWage(z.Cities()[d])or 30)*0.75),14,50)end
local dm={[1]=24,[2]=44,[3]=36,[4]=18,[9]=6,[10]=14,[11]=16,[12]=22,[15]=46,[16]=22,[17]=28,[18]=14,[21]=18,[22]=22,[23]=18,park=10,homes=34,social=30,church=40,rent=34,home=24,store=10,shop=18,
}L.MAN=dm
function L.razeMan(i)local g=i.t=='obj'and i.k or i.t=='own'and(i.o.k=='m'and(tonumber(i.o.s)or i.o.s)or i.o.k=='lot'and(i.o.bk or i.o.b)or i.o.k)or i.t
if g=='house'then return 8+H((i.c or 5)/2)end
return({wood=3,field=2,ruin=5,free=0,clear=0})[g]or B(4,a1((dm[g]or 16)/2))
end
function L.buildMat(d,b8)return P(b8*L.wage(d)*0.4)end
function L.razeMat(d,b8)return P(b8*L.wage(d)*0.1)end
function L.big(an)if an.pay=='city'then return nil end
if b.Block.large(an)then return 4 end
local h=an.fid and L.firm(an.fid)or not an.fid and an.a=='build'and(an.key=='shop'or an.key=='store')and w.firmNear(an.cid,an.i)
return h and b.Biz.size(h)or 1
end
function L.k(an)return L.big(an)or b.Politics.k(an.cid)end
local function eH(r)local x=1;while r/x>=1000 do x=x*10 end;return P(r/x)*x end
function L.usual(d,an)local r=an.mw*L.wage(d)*1.25+an.mat;return an.pay=='city'and eH(r*b.Politics.k(d))or P(r)end
function L.plan(...)return(m.F[4048]or m.cold(4048,function()return dm,L,w,b,a1,B,P end))(...)end
function L.comp(d,t)return P(E(w.landPrice(d,t)or 60,(aw.homePrice(z.Cities()[d])or 400)*2)*0.6)end
local fe={{{'–êRI˚–†fV¸'},{'–ë ˛'},{'–ê ˚–ê¸'},{'–ë  ¿'},{'˝œC ZZ‹ˇ¡ X'}},
{{'˛ÈpB–õL'},{'–¢Uhˇ∆E˚–£H@¸'},{'˜HTRI–ìp'},{'˛ ˚˛¸'},{'–úDLBıL'}},{{'–¢∆ ˚–úÈYT¸'},{'˛ZO[˚˛YŸ¸'},{'˝ ı ˝'},{'˙ˇ∆E˚¿Hy¸'},{'–ò@LdCˆE˙U'}},
}function L.offers(...)return(m.F[4049]or m.cold(4049,function()return fe,L,a1,H,B,E,eH,N,ac,P end))(...)end
local function bV(i,d)if i.py=='c'then local F,gJ=b.Politics.ensureCityGov(d);return gJ end
local h=L.firm(i.f)return b.person.cash+(h and B(0,h.cash)or 0)
end
local function dT(i,d,r)if i.py=='c'then b.Politics.treasury[d]=b.Politics.treasury[d]-r
else local h=L.firm(i.f);if h then b.Biz.payFrom(h,r)else b.person.cash=b.person.cash-r end end
end
function L.firm(bA)for r,h in ipairs(b.Biz and b.Biz.firms or{})do if h.id==bA then return h,r end end end
function L.away(h)local r=0
for F,i in pairs(w.own[h.cid]or{})do if i.w and i.cw and i.cw.f==h.id then r=r+i.cw.n end end
if h.b and h.b.cw then r=r+h.b.cw.n end
return E(r,h.workers or 0)end
function L.hands(d)local a7,b4
for F,h in ipairs(b.Biz and b.Biz.firms or{})do
if h.cid==d and not h.illegal and h.cond>0 then local r=(h.workers or 0)-L.away(h);if r>(b4 or 0)then a7,b4=h,r end end
end
return a7,b4 or 0
end
local ef=0.75
function L.crewWeeks(b8,r)return B(1,a1(b8/(r*ef)))end
function L.crew(d,t,K)local i=ap(d)[t]
if not i or not i.cw then return false end
local h=L.firm(i.cw.f)if not h or K>0 and(h.workers or 0)-L.away(h)<K then return false,f('˜wXÕ NWV.')end
if i.cw.n+K<0 then return false end
return m.tx(function()i.cw.n=i.cw.n+K;if i.cw.n>0 then i.w=L.crewWeeks(i.mw,i.cw.n)end;return true end)
end
function L.gains(d,g)local r=0
for F,i in pairs(w.own[d]or{})do if i.k=='m'and not i.w and i.s==tostring(g)then r=r+1 end end
local e=z.Cities()[d].services[g]return r,r*(e and not e.built and B(1,P(e.count/5))or 1)end
function L.loss(d,g)local l=z.Cities()[d]
local e=l.services and l.services[g]local bh,ck,dV=0,L.gains(d,g)for X,v in pairs(L.gone[d]or{})do if v and tonumber(X:match('^(%d+):'))==g then bh=bh+1 end end
local cl=e and not e.built and(bh>0 and w.plan(d).shown[g]or E(5,e.count))or 0
return bh>0 and ad((bh-ck)/B(1,cl),0,1)or 0,bh,ck,cl,dV
end
function L.lacks(d,g)return L.loss(d,g)>=1 end
local d5={[1]={12,1.5},[2]={8,0.5},[3]={16,2.5},[4]={8,1},[9]={5,0},[10]={5,0.5},[11]={7,1},[12]={5,0.3},[15]={14,3},[16]={16,3},[17]={12,2},[18]={8,1.5},[22]={8,1},[23]={8,0.7}}
function L.anger(...)return(m.F[4050]or m.cold(4050,function()return d5,W,L,w,z,H,B,P end))(...)end
function L.mood(d)local r=0
for g,q in pairs(d5)do local x=L.loss(d,g);if x>0 then r=r-q[2]*x end end
return r
end
function L.social(d,t)local K=z.Cities()[d].d
local eN=B(1,K.pop)return 2+P(K.poor/eN*22),P((K.rich+K.middle*0.25)/eN*(t<=36 and 26 or 12))
end
function L.can(d,t,q)local i=w.plan(d)[t]if not bU(d)then return false end
if i.t=='obj'then
if W.private(i.k)then if b.Power.dirty()and q~='close'and q~='move'then return true end;return false,f('–≠tDdCRG–ìe ŒE∆A≈V.')end
if i.k>=5 and i.k<=8 or i.k==14 then return false,f('˜·˘AA—çHHuh+MDNFB≈e.')end
return true
end
if q=='raze'and i.t=='house'then
local F,F,fA=b.Politics.ensureCityGov(d)
if(i.c or 5)>2 and fA<50 then return false,f('˜U ≈ﬁD^dﬂ√C~¡FKËXwOCOC50%.')end
return true
end
if i.t=='own'then return i.o.k=='m'and not i.o.w end
return q=='raze'and(i.t=='park'or i.t=='church'or i.t=='ruin'or i.t=='wood'or i.t=='field')
end
local function cI(i)return i.t=='obj'and i.k..':'..i.u or(i.t=='park'or i.t=='church')and i.t..':1'or nil end
local function dd(d,X,v)L.gone[d]=L.gone[d]or{};L.gone[d][X]=v;if not next(L.gone[d])then L.gone[d]=nil end end
function L.drop(d,i)local g=cI(i);if g then dd(d,g,'x')end end
function L.close(...)return(m.F[4051]or m.cold(4051,function()return m,W,f,L,w,b,cI,N,dd end))(...)end
function L.start(...)return(m.F[4052]or m.cold(4052,function()return m,W,aw,f,L,R,w,b,a1,H,cI,B,E,ap,dT,bV,dd end))(...)end
function L.homeAt(d,t)local b4,r={},0
for F,u in ipairs(aw.props(d))do if u.at==t then return u elseif not(u.at and ap(d)[u.at]and ap(d)[u.at].k=='home')then b4[#b4+1]=u end end
for M=1,t do local a=ap(d)[M];if a and a.k=='home'and not a.w then local c8;for F,u in ipairs(aw.props(d))do if u.at==M then c8=true end end;if not c8 then r=r+1 end end end
return b4[r]end
function L.tick(d,i,ao)if not i.mw then i.w=i.w-1;return i.w<=0 end
local e8=i.k=='raze'and f('˜')or w.ownName(i)local function _(x,de)b.log(f('˜'),e8..': '..x);if de and ao and not ao.stopReason then ao.stopReason=e8..': '..x end end
if i.cw then
local h=L.firm(i.cw.f)local r=h and E(i.cw.n,h.workers or 0)or 0
i.cw.n=r
if r<=0 then return false end
i.mw=B(0,i.mw-r*ef)if i.mw<=0 then return true end
i.w=L.crewWeeks(i.mw,r)return false
end
local n=i.ct
if not n then return false end
if not n.g then
n.g=1
if ab(1000)<=n.s*10 then
_(n.n..f(' r’Ú∆C …ZG–òˇTC«.'),true)i.ct,i.st=nil,1
return false
end
end
local c2=E(n.q,n.r)if c2>0 then
if bV(i,d)<c2 then
if not n.w then n.w=1;_(f('QﬂsFN&BDT.'),true)end
return false
end
n.w=nil;dT(i,d,c2);n.r=n.r-c2
end
i.mw=B(0,i.mw-n.p)if i.mw>0 then
if not n.l and i.mw<=n.p and ab(100)<=n.e then
if n.r>0 then dT(i,d,E(n.r,B(0,bV(i,d))))end
_(n.n..f(']q√~Ao=Rˆ NCHS.'))
return true
end
i.w=B(1,a1(i.mw/n.p))return false
end
if not n.l and ab(100)<=n.d then
n.l=1
local r=ab(B(1,a1(n.t/2)))i.mw=r*n.p;i.w=r
_(n.n..f('WCRG–ïˇ¡W=R]')..r..'.',true)return false
end
return true
end
function L.cleared(d,t,i)
if i.b=='wood'and i.to=='lot'then b.person.cash=b.person.cash+6 end
ap(d)[t]=i.to=='clear'and{k='clear'}or{k='lot',c=i.c}end
function L.moved(d,i)local t=i.mv
local eJ=w.plan(d)[t]local X=eJ and cI(eJ)if X then dd(d,X,'x')end
local r=B(4,E(8,i.rw or 8))
ap(d)[t]={k='raze',to='clear',py='c',mw=i.rw or 8,w=a1((i.rw or 8)/r),ct={n=f('–¢CCDHTR'),p=r,r=0,q=0,d=20,s=0,e=0,g=1,t=2}}i.mv,i.rw=nil,nil
end
local function dx(l,K)local d=l.id
if l.ghost or not d then return end
local bm,ba,bn=0,0,0
local bT={}for X,v in pairs(L.gone[d]or{})do local g=tonumber(X:match('^(%d+):'));if g then if not W.private(g)then bT[g]=true end elseif X=='park:1'and v then bn=bn-1 end end
for F,i in pairs(w.own[d]or{})do
if i.k=='m'and not i.w then
local g=tonumber(i.s)
if g and not W.private(g)then bT[g]=true elseif i.s=='park'then bn=bn+1 end
end
end
for g in pairs(bT)do
local aL,bh,ck,cl,dV=L.loss(d,g)if ck>0 and not l.services[g]then W.newService(l,g)end
local e=l.services[g]if e then
if e.built then W.setOpen(l,g,ck)else W.setOpen(l,g,(bh>=cl and 0 or a1(e.open*(1-bh/cl)))+dV)end
end
local bB=B(0,ck-bh)if g==3 then bm=bm+bB*(cl==0 and 3 or 1)-aL*4 elseif g==22 then bm=bm+bB-aL
elseif g==4 or g==11 then ba=ba+bB-aL*(g==4 and 3 or 2)elseif g==15 then bm=bm-aL;ba=ba-aL*2
elseif g==16 then bn=bn+bB-aL*3;bm=bm-aL
elseif g==17 or g==18 then bn=bn+bB-aL*(g==17 and 4 or 3)end
end
for X,a2 in pairs(w.fix[d]or{})do
if N()-a2<360 then
local g=tonumber(X:match('^%d+'))if g==3 or g==22 then bm=bm+0.5 elseif g==4 or g==11 then ba=ba+0.5 elseif g>=15 and g<=18 then bn=bn+0.5 end
end
end
if next(bT)then w.touch()end
local function aa(h,r)if r~=0 then K[h]=ad((K[h]or 5)+H(E(3,r)+0.5),0,10)end end
aa('care',bm);aa('safe',ba);aa('clean',bn)end
function L.tender(an)L.job=an;b.err=nil;b.screen='tender'end
local function gH(...)return(m.F[4053]or m.cold(4053,function()return f,R,w,b end))(...)end
local function fX(...)return(m.F[4054]or m.cold(4054,function()return f,L,R,w,b,ap,bV,gH end))(...)end
local function fS(...)return(m.F[4055]or m.cold(4055,function()return W,f,L,w,b,z,cI,bU end))(...)end
m.reg('works',{reset=function()L.gone,L.job={},nil end,city_mod=dx,extra=function()return{g=L.gone}end,setExtra=function(a)L.gone,L.job=a.g or{},nil;if next(L.gone)and#z.Cities()>0 then W.refresh();w.touch()end end,
screens={tender=fX,orders=fS},})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,aj,aw,ax=b.World,b.Civic,b.Hero,b.Items,b.Transit
local function R(v)return f(v[1],v[2])end
local function fv(e)return b.Town and b.Town.word(e)or''end
local as={sold={},seen={}}b.Market=as
local function N()return b.elapsed or 0 end
local cX={{1,'cart',{'ıRŸ= ˚˜h¸'},1890,2100,22,1.5,1.1,0,0,10,15,{'ŒEA’^@'}},{2,'cart',{'–¢'},0,1960,38,2.0,1.7,0,0,60,90,{'œMdF= =@d'}},
{3,'cart',{'–†yp+[hS'},0,1945,66,1.5,1.1,0,0,40,60,{'ÓDNF[K’'}},{4,'cart',{'˛ —Ñ'},0,1945,88,2.1,1.8,0,0,120,190,{'KAZWBY¡'}},
{5,'car',{'˚–§-–¢¸'},1910,1930,260,1.1,0.75,14,18,90,140,{'”D[A'}},{6,'car',{'˚–õ¸'},1928,1952,340,1.0,0.6,18,20,110,170,{'s+[ŒU'}},{7,'car',{'˚ı –õˆ¸'},1932,1960,620,0.9,0.5,24,24,120,190,{'ÓDN[Ae'}},
{8,'car',{'¿YpË˚–ëTˆ¸'},1924,1962,480,1.2,0.8,9,26,320,520,{'«Uz[R'}},{9,'car',{'–ú˘ ˚˛¸'},1920,2100,140,0.9,0.55,12,12,15,20,{'¡EAPVH'}},
{10,'car',{'˚–ó¸'},1954,1986,420,0.9,0.45,15,24,120,200,{'+¡+[eS'}},{11,'car',{'˚˛ 4√ó4¸'},1947,2100,560,0.8,0.6,4,28,170,260,{'≈T[’e'}},
{12,'car',{'˚¿¸'},1958,1992,250,1.0,0.55,20,16,70,110,{'H+Fÿœ'}},{13,'car',{'˚–ú¸'},1978,2100,720,0.8,0.35,16,30,140,230,{'J[eBÂN‡'}},{14,'car',{'–ì«UÌ˚–ê◊¸'},1960,2100,900,1.0,0.6,8,36,650,1100,{'œM˘R*˘'}},
{15,'boat',{'¿ŸXÈS'},0,2100,30,2.2,2.2,0,0,40,60,{'[¡‹ LŒU'}},{16,'boat',{'¿«+[XS'},0,2100,74,1.4,1.4,0,0,70,110,{'XMKu«Z'}},{17,'boat',{'˛ ˚–ß¸'},1918,2100,280,0.8,0.8,0,0,90,140,{'j*ÓDÊWBX'}},
}as.CARS=cX
local fm={cart=2,car=6,boat=15}function ax.spec(v)return cX[v.m or fm[v.kind]or 2]end
function ax.name(v)local x=cX[v.m or 0]return x and R(x[3])or v.kind=='car'and f('–ê')or v.kind=='cart'and f('¿')or f('–õ')
end
function ax.hexHours(v,dG)local x=ax.spec(v);return x[dG and 8 or 7]end
function ax.tank(v)return B(1,ax.spec(v)[10])end
function ax.fixCost(v)local f9=aw.ownedHome[z.S(b.hero)or 0]return B(4,P(ax.spec(v)[6]*0.045*(b.Home.has(f9,'garage')and 0.5 or 1)))
end
function ax.value(v)return B(3,P(ax.spec(v)[6]*(0.1+0.055*v.cond)))end
local function eo(K)return H(N()/K)+(b.year or 0)*3 end
local fw={{' '},{'&Dd*STÒ'},{'NWB÷’'},{'TRI—ÑÁ'},{'+=OÁ'},{'—ÑLL^ YU'},{'Ó*·D'},{'ZrÈL'}}
function as.vehicles(...)return(m.F[4056]or m.cold(4056,function()return cX,as,b,z,fw,eo,B,E,ac,P end))(...)end
function as.sharp(p)return aj.craftLevel(p,6)>=20 or aj.craftLevel(p,19)>=20 end
function as.buyVehicle(...)return(m.F[4057]or m.cold(4057,function()return m,f,as,R,ax,b,H,B,N end))(...)end
function as.sellVehicle(v)local cH=ax.value(v)return m.tx(function()b.person.cash=b.person.cash+cH
for g,A in ipairs(ax.vehicles)do if A==v then table.remove(ax.vehicles,g);break end end
ax.activeVid=0;ax.syncHere();z.updateRoutes()b.err=f('¿HﬁÿB')..b.dollars(cH)..'.'return true
end)end
local function fH(...)return(m.F[4058]or m.cold(4058,function()return b,z,H end))(...)end
local function fN(...)return(m.F[4059]or m.cold(4059,function()return m,f,as,R,b,z,fH,H,N end))(...)end
local cc={{{'˛ZQBÂÒ'},0.30,1,false,{},1,{'OÁ*KY‹PP e'},{{1}}},
{{'˛'},0.62,2,false,{},2,{'CZQFŸ=AM¡'},{{2}}},{{'˜·Ê*Z'},0.55,2,true,{garden=1},1,{'hTFQE È'},{{2},{1,1}}},
{{'˝'},1.0,3,true,{},1,{'ÁCD@iAp'},{{2,1},{3}}},{{'–ë„[…N'},1.15,4,false,{books=1},3,{'÷ÁC+FVF“&S'},{{4}}},{{'˝Z^ DL√'},1.3,4,true,{work=1},1,{'O* Ó DYH'},{{4},{2,2},{3,1}}},
{{'˙'},2.6,8,true,{stove=1,books=1,garden=1},2,{'O+F‹—çEÂ√hN'},{{4,4},{3,3,2}}},{{'˝“Õ*N'},0.95,6,true,{},1,{'X —ç·F∆IÍP '},{{6}}},
{{'˝“Õ*—ç·Õ*Z'},2.4,10,true,{stove=1},2,{'B—ç·BE⁄IZQF&I‡O˘ &Ê…'},{{5,5}}},{{'˝XÕ*Z'},3.0,12,true,{pipes=1},3,{'@˘»ZQFVC—ç·BAÕ^œWB∆O˘'},{{3,3,3,3},{4,4,4}}},
{{'˝-'},0.9,3,true,{},1,{'EZQCo—ç·]Bs XMÍ'},{{1,1,1},{1,1,1,1}}},}as.HOMES=cc
function as.homeName(u)return u and u.tp and cc[u.tp]and R(cc[u.tp][1])or f('˜wD@Õ*Z')end
function as.hasYard(u)return not u.tp or cc[u.tp]==nil or cc[u.tp][4]end
function as.homes(...)return(m.F[4060]or m.cold(4060,function()return cc,aw,as,z,eo,B,E,ac,P end))(...)end
function as.buyHome(...)return(m.F[4061]or m.cold(4061,function()return m,W,aw,f,as,R,b,z,B,N,P end))(...)end
local function ey(a,c,bk,bG)b.House.facade(a,c,bk,bG)end
local function fP(...)return(m.F[4062]or m.cold(4062,function()return f,as,R,b,z,ey end))(...)end
local function fO(...)return(m.F[4063]or m.cold(4063,function()return m,aw,f,as,fv,b,z,ey,B,P end))(...)end
m.reg('market',{reset=function()as.sold,as.seen={},{}end,week_end=function()for F,l in ipairs({as.sold,as.seen})do for g,K in pairs(l)do if N()-K>60 then l[g]=nil end end end
for F,v in ipairs(ax.vehicles)do
local u=aw.ownedHome[z.S(v.hex)or 0]if not b.Home.has(u,'garage')then
v.wear=(v.wear or 0)+1
if v.wear>=20 then v.wear=0;v.cond=B(1,v.cond-1)end
end
end
end,extra=function()local e6,ez={},{}for F,v in ipairs(ax.vehicles)do e6[v.id]={m=v.m,w=v.wear}end
for d,u in pairs(aw.ownedHome)do ez[d]={t=u.tp,f=u.f,m=u.mode,r=u.r,a=u.at}end
return{v=e6,h=ez,s=as.sold,e=as.seen}end,setExtra=function(a)as.sold,as.seen=a.s or{},a.e or{}for F,v in ipairs(ax.vehicles)do local q=a.v and a.v[v.id];if q then v.m,v.wear=q.m,q.w end end
for d,q in pairs(a.h or{})do local u=aw.ownedHome[d];if u then u.tp,u.f,u.mode,u.r,u.at=q.t,q.f,q.m,q.r,q.a end end
end,screens={cars=fN,homes=fP,estate=fO},})
end
do
local b=m.V
local I,aK=b.Iso,b.Home
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,aw=b.World,b.Items
local function R(v)return f(v[1],v[2])end
local T={f=1,c=1,up=nil,pick=false}
b.House=T
local C,aX,ai=I.path,I.mark,I.tree
local function U(a,c,o,u)C({a,c,a+o,c,a+o,c+u,a,c+u,a,c});aX({a,c,a+o,c,a+o,c+u,a,c+u})end
local function V(a,c,o,u)local p,bx={},false
if o>=u then for g=0,u-1 do local q,s=a,a+o-1;if bx then q,s=s,q end;bx=not bx;p[#p+1]=q;p[#p+1]=c+g;p[#p+1]=s;p[#p+1]=c+g end
else for g=0,o-1 do local q,s=c,c+u-1;if bx then q,s=s,q end;bx=not bx;p[#p+1]=a+g;p[#p+1]=q;p[#p+1]=a+g;p[#p+1]=s end end
C(p);aX({a,c,a+o-1,c,a+o-1,c+u-1,a,c+u-1})end
local function bb(a,c,o,u,bl)I.hatch(a,c,a+o,c,a+o,c+u,a,c+u,bl or 3)end
local function aC(a,c,o,u,bl)I.hatch(a,c,a,c+u,a+o,c+u,a+o,c,bl or 3)end
local function aS(a,c,y)local p,bx={},false
for g=-y,y do local k=H((y*y-g*g)^0.5+0.5);local q,s=a-k,a+k;if bx then q,s=s,q end;bx=not bx;p[#p+1]=q;p[#p+1]=c+g;p[#p+1]=s;p[#p+1]=c+g end
C(p);aX({a-y,c-y,a+y,c-y,a+y,c+y,a-y,c+y})end
local function aB(a,c,y)local p={};for g=0,10 do local q=g*math.pi/5;p[#p+1]=a+y*math.cos(q);p[#p+1]=c+y*math.sin(q)end;C(p)end
local function aA(a,e,eY)aS(a,e-(eY and 15 or 20),2)if eY then V(a-2,e-12,5,7);C({a+2,e-6,a+7,e-6,a+7,e,a+8,e,a+8,e-7,a+2,e-7})
else V(a-2,e-17,5,9);C({a-2,e-8,a-2,e,a-1,e,a-1,e-8,a+2,e-8,a+2,e,a+1,e,a+1,e-8})end
end
local function eM(a,c,o,u)C({a+2,c+u-3,a+o*0.4,c+4,a+o*0.6,c+u-5,a+o*0.75,c+5,a+o-2,c+u-3});U(a,c,o,u)end
local function cU(a,c,o,u)C({a+o/2,c,a+o/2,c+u,a+o/2,c+u*0.4,a,c+u*0.4,a+o,c+u*0.4})
C({a+1,c,a+4,c+u*0.5,a+1,c+u,a+2,c,a+1,c+u});C({a+o-1,c,a+o-4,c+u*0.5,a+o-1,c+u,a+o-2,c,a+o-1,c+u})U(a,c,o,u);C({a-2,c+u+1,a+o+2,c+u+1})end
local function gg(a,c,r)C({a,c,a,c+r,a-5,c+r+5,a+5,c+r+5,a,c+r,a-3,c+r+4,a+3,c+r+4})end
local aJ={}T.DRAW=aJ
function aJ.bed(a,o,l,e,x)local s=E(o-4,46)V(a+2,e-20,3,20);U(a+5,e-15,9,5);bb(a+15,e-14,s-18,8,3);U(a+5,e-14,s-6,9);V(a+s-2,e-12,2,12);C({a+5,e-4,a+s-2,e-4})if o>58 then U(a+o-12,e-11,10,11);C({a+o-7,e-11,a+o-7,e-16,a+o-11,e-16,a+o-9,e-22,a+o-5,e-22,a+o-3,e-16,a+o-7,e-16})end
cU(a+H(o/2)-7,l+6,15,17)end
function aJ.kitchen(...)return(m.F[4064]or m.cold(4064,function()return U,C,aB,V end))(...)end
function aJ.living(...)return(m.F[4065]or m.cold(4065,function()return b,H,U,E,C,aA,eM,aC,bb end))(...)end
function aJ.books(...)return(m.F[4066]or m.cold(4066,function()return H,U,B,C,aA end))(...)end
function aJ.work(...)return(m.F[4067]or m.cold(4067,function()return U,E,C,V end))(...)end
function aJ.nursery(...)return(m.F[4068]or m.cold(4068,function()return aS,H,U,E,C,V end))(...)end
function aJ.gym(a,o,l,e,x)local n=a+13
C({n,l,n,l+12});U(n-6,l+12,12,26);bb(n,l+13,6,24,2);aA(a+29,e)if o>46 then local k=a+o-13;V(k-2,e-6,3,6);V(k+8,e-6,3,6);C({k,e-3,k+9,e-3})end
C({a+o-12,l+8,a+o-12,e-12,a+o-4,e-12,a+o-4,l+8,a+o-4,l+14,a+o-12,l+14,a+o-12,l+20,a+o-4,l+20,a+o-4,l+26,a+o-12,l+26})
end
function aJ.office(a,o,l,e,x)local s=E(o-6,44)aA(a+12,e-1,true);U(a+23,e-22,12,6);C({a+25,e-22,a+25,e-28,a+33,e-28,a+33,e-22})V(a+16,e-16,s-14,3);U(a+s-10,e-13,11,12);C({a+s-10,e-7,a+s+1,e-7});C({a+18,e-13,a+18,e})
eM(a+H(o/2)-13,l+7,26,15)end
function aJ.rent(a,o,l,e,x)local s=E(o-14,36)V(a+2,e-16,2,16);U(a+4,e-13,7,4);U(a+4,e-11,s-4,6);bb(a+12,e-11,s-13,5,4);C({a+s,e-5,a+s,e})U(a+o-11,e-9,10,9);C({a+o-8,e-9,a+o-8,e-12,a+o-4,e-12,a+o-4,e-9})
if x%2==0 then aA(a+o-6,e-10)end
cU(a+H(o/2)-8,l+6,15,16)end
function aJ.dorm(a,o,l,e,x)local r=o>62 and 2 or 1
local s=r==2 and H((o-8)/2)or E(o-4,46)for g=0,r-1 do
local k=a+2+g*(s+4)for M=0,1 do
local c=e-6-M*20
U(k+3,c-7,7,4);U(k+2,c-4,s-4,5)
if(x+g+M)%3~=0 then aS(k+8,c-8,2);bb(k+12,c-9,s-17,6,2);C({k+11,c-4,k+12,c-9,k+s-5,c-8,k+s-3,c-4})end
end
V(k,e-36,2,36);V(k+s-2,e-36,2,36)end
end
function aJ.shop(a,o,l,e,x)local s=E(o-6,40)aA(a+s-8,e-10);U(a+8,e-24,10,3);C({a+13,e-21,a+13,e-17})
V(a+3,e-17,s,2);aC(a+4,e-14,s-2,14,5);U(a+4,e-15,s-2,15)for g=0,1 do
local c=l+13+g*12
for k=0,H((o-8)/8)-1 do local u=4+(k*3+g+x)%4;if(k+g)%3==0 then V(a+4+k*8,c-u,5,u)else U(a+4+k*8,c-u,5,u)end end
C({a+2,c,a+o-3,c,a+o-3,c+1,a+2,c+1})
end
end
function aJ.plant(a,o,l,e,x)local n=a+16
aB(n,e-22,10);aB(n,e-22,4);for g=0,3 do local q=g*math.pi/4;C({n-10*math.cos(q),e-22-10*math.sin(q),n+10*math.cos(q),e-22+10*math.sin(q)})end
C({n-4,e-32,a+o-14,l+9,a+o-12,l+13,n+8,e-14});aB(a+o-12,l+10,4)
U(a+4,e-12,24,12);bb(a+5,e-11,22,10,3)if o>42 then aA(a+o-12,e)end
if o>60 then U(a+o-32,e-8,9,8);U(a+o-30,e-15,8,7)end
end
function aJ.bath(...)return(m.F[4069]or m.cold(4069,function()return aS,H,U,E,C,aA,V end))(...)end
function aJ.garage(...)return(m.F[4070]or m.cold(4070,function()return aS,H,U,aX,E,C,aB,V end))(...)end
function aJ.hall(a,o,l,e,x)U(a+2,e-46,20,46);U(a+6,e-40,12,14);U(a+6,e-20,12,14);aS(a+19,e-22,1)if o>44 then
C({a+o-12,e,a+o-12,e-44,a+o-18,e-48,a+o-12,e-40,a+o-6,e-48});C({a+o-17,e,a+o-7,e})bb(a+o-22,e-40,8,22,2);C({a+o-22,e-40,a+o-18,e-46,a+o-14,e-40,a+o-14,e-18,a+o-22,e-18,a+o-22,e-40})end
if o>62 then U(a+28,e-44,11,22);C({a+30,e-30,a+37,e-40})end
end
function aJ.empty(a,o,l,e,x)C({a+o-14,e,a+o-9,e-34,a+o-8,e-34,a+o-3,e,a+o-8,e-34,a+o-6,e-14,a+o-12,e-14,a+o-10,e-24,a+o-7,e-24,a+o-5,e-6,a+o-13,e-6})U(a+8,e-8,9,8);C({a+8,e-8,a+12,e-14,a+17,e-8})C({a,l+8,a+8,l,a,l+4,a+4,l,a,l+12,a+12,l})
end
local a4,cf=404,88
local at
local function cm(u)local y=aK.rooms(u)local aQ=0
for F,h in ipairs(y)do aQ=B(aQ,#h)end
local bG=b.Market.hasYard(u)local aN=E(90,H(330/aQ))local aO=E(76,H((a4-cf-(bG and 62 or 52))/#y))local a3=240-H(aQ*aN/2)
return y,aQ,aN,aO,a3,bG
end
local function gr(...)return(m.F[4071]or m.cold(4071,function()return b,H,U,aX,E,C,aB,bb,V end))(...)end
local function ch(...)return(m.F[4072]or m.cold(4072,function()return a4,aJ,aK,I,b,H,gg,cm,aX,E,C,gr,bb,V,ai end))(...)end
local function X(u,d)local l={d,u.cond,b.year,u.tp or 0,u.tenant and 1 or 0}
for F,h in ipairs(aK.rooms(u))do l[#l+1]=table.concat(h,',')end
for F,Q in ipairs(aK.UP)do l[#l+1]=u.up and u.up[Q[1]]and'1'or'0'end
return table.concat(l,';')end
function T.facade(...)return(m.F[4073]or m.cold(4073,function()return b,H,B,E end))(...)end
local function bB(a,c,a8)
b.cut(a,c,36,36);b.box(a,c,36,36);b.box(a+1,c+1,34,34);b.ink(a+9,c+16,18,4);b.ink(a+16,c+9,4,18)b.hit(a,c,36,36,a8,'+')end
function T.screen(u,d)local y,aQ,aN,aO,a3,bG=cm(u)local p,l=b.person,z.Cities()[d]if T.h~=u then T.h,T.f,T.c,T.up,T.pick,T.add=u,1,1,nil,false,nil end
T.f=ad(T.f,1,#y);T.c=ad(T.c,1,#y[T.f])b.header(b.Market.homeName(u),z.title(l)..f(' ¬∑^‡OC')..u.cond..f('/10 ›Z+M')..aK.total(u)..(bG and f('  12')or''))local g=X(u,d)
if not at or at.k~=g then at={k=g,out=ch(u,d)}end
local dS=b.oy
b.oy=0
I.show(at.out)for h,a9 in ipairs(y)do for n in ipairs(a9)do
local a,c=a3+(n-1)*aN,a4-h*aO
if not T.up and not T.add and h==T.f and n==T.c then for k=3,5 do b.box(a+k,c+k,aN-2*k,aO-2*k)end end
b.hit(a,c,aN,aO,function()T.f,T.c,T.up,T.add,T.pick=h,n,nil,nil,false end,'room '..h..':'..n)end end
if bG then for h=1,#y+1 do if aK.canAdd(u,h)then
local r=y[h]and#y[h]or 0
local a,c=a3+r*aN+(h==1 and 8 or H(aN/2)-18),a4-h*aO+H(aO/2)-18
if h==#y+1 then a,c=a3-46>4 and a3-46 or 6,B(88,a4-#y*aO-38)elseif h==1 then a=E(438,a)end
bB(a,c,function()T.add,T.up,T.pick=h,nil,false end)end end end
b.oy=dS
if T.pick then
local M=0
for F,K in ipairs(aK.ROOMS)do if bG or not K[7]then
M=M+1
local a,c=8+(M-1)%2*234,412+H((M-1)/2)*39
b.btn(a,c,230,37,R(K[2])..' ¬∑ $'..K[3],function()if aK.setRoom(u,T.f,T.c,K[1])then T.pick=false end end)end end
b.bottom(b.go('estate'));return
end
local r=0
for F,Q in ipairs(aK.UP)do
if bG or Q[1]~='garden'then
local a,c=8+r%4*117,412+H(r/4)*40
local gc=u.up and u.up[Q[1]]local au=({stove=f('–¢'),garden=f('˜'),furn=f('–ú'),power=f('˜'),pipes=f('ı')})[Q[1]]b.box(a,c,113,37);if T.up==Q[1]then b.box(a+1,c+1,111,35);b.box(a+2,c+2,109,33)end
b.text(a+4,c+8,au..(gc and' ‚óè'or' $'..Q[3]),105,17,true)b.hit(a,c,113,37,function()T.up,T.add=Q[1],nil end,au)r=r+1
end
end
local c=r>4 and 498 or 460
if T.add and aK.canAdd(u,T.add)then
local n=aK.addCost(d,T.add)b.bold(16,c,T.add==#y+1 and f('¯ —ç')or T.add==1 and f('¿hDHËÀ')or f('˛ZQBo—ç·C')..T.add,448,21)
b.wrap(f('˝Z DÒ oXƒ ZQ „FE12G–ßtW*VFTCKZ.'),c+27,444,21,2)b.btn(8,c+76,464,56,f('¿‡HﬂZQ ›')..b.dollars(n),function()
local h=T.add
if aK.addRoom(u,d,h)then T.f,T.c,T.add=h,#u.r[h],nil end
end)elseif T.up then
local Q
for F,A in ipairs(aK.UP)do if A[1]==T.up then Q=A end end
b.bold(16,c,aK.upName(Q,d),448,21)b.wrap(b.upper(R(Q[4]))..(Q[5]and b.year<Q[5]and f('G¿TÃP ')..Q[5]..f(' ')or'')..'.',c+27,444,21,2)
if u.up and u.up[Q[1]]then b.text(16,c+90,f('–£ .'),448,19)else b.btn(8,c+76,464,56,f('¿H∆A›$')..Q[3],function()aK.buildKey(Q[1])end)end
else
local aH=y[T.f][T.c]local K
for F,A in ipairs(aK.ROOMS)do if A[1]==aH then K=A end end
b.bold(16,c,aK.roomName(aH)..(#y>1 and f(' ¬∑ —ç ')..T.f or''),448,21)b.wrap(K and b.upper(R(K[4]))..'.'or f('–ìYCD@iA=E N√G–†TFtyIV.'),c+27,444,21,2)
local ew=aH=='work'and not u.tenant and u==aw.ownedHome[d]b.btn(8,c+76,ew and 228 or 464,56,K and f('˜OI++O')or f('–ßtyIV?'),function()T.pick=true end)if ew then b.btn(244,c+76,228,56,f('ıL BN&*›3 '),aK.evening)end
local eA=aK.roomIncome(u,l)b.text(16,c+142,eA>0 and f('˛ZQiK^ﬁ*hdÃM$')..eA..f('PW=Rˆ.')or bG and f('–ó +  :  .')or f('˛…« NﬂR]BD@^Ÿ=.'),448,17)
end
b.bottom(b.go('estate'))end
T.pen={frame=U,solid=V,shade=bb,rows=aC,ball=aS,ring=aB,person=aA,window=cU,plus=bB,DRAW=aJ}T.layout,T.build,T.BASE=cm,ch,a4
function T.forget()at=nil end
m.reg('house',{reset=function()at=nil;T.h=nil end})
end
do
local b=m.V
local T,al,a6,I=b.House,b.Biz,b.Works,b.Iso
if not(T and al and a6)then return end
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local a1=math.ceil
local f=b.L
local z,w=b.World,b.Town
local function R(v)return f(v[1],v[2])end
local j={f=1,c=1}b.Plant=j
local bj=T.pen
local U,V,bb,aC,aS,aB,aA,cU,bB=bj.frame,bj.solid,bj.shade,bj.rows,bj.ball,bj.ring,bj.person,bj.window,bj.plus
local C,aX=I.path,I.mark
local eg,d9=6,4
local ee={2,12,6,12,12,[9]=12}function j.limit(h)return ee[h.fmt]or 0 end
function j.has(h)return h~=nil and not h.illegal and ee[h.fmt]~=nil end
local fc={{'store',{'˜'},{'qÀË-5%'},{'qÀËCo5%FTˆ[…'},0.10},
{'office',{'˛'},{'KPzR'},{'’‘LIN&ˆMoB˘B~A∆I&RU „FTˆ['},0.12},{'canteen',{'˜'},{' +6%, '},{'ˆAN&ˆMo6% F…h*ADWBVI@'},0.10},
{'fix',{'–†'},{'dPœC'},{'wpUOC+…VÃPœC=@'},0.12},{'power',{'˜'},{' '},{'qXWCD¡F√BÂeC V'},0.16},
{'lab',{'˛ÈD«p'},{'˘ +$1'},{'R[eCo$1FTˆ[…'},0.18},{'dock',{'˙'},{'‡Ë-50%'},{'‡ËœCFKÀQRWB5% „'},0.12},
{'show',{'ı'},{' +8%'},{'KÀQRWB8% „FTˆ['},0.10},}local fg,fn={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local cY={{'bread',{'–•  '},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙œˇAA—Ñ«'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'¿ŸﬁFUÊ'},'pot',0.12,1,0.95,1},{'toys',{'–ò«AAO'},'ball',0.12,1,0.85,2},{'beauty',{'˝AAJÒL'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'–†EAOS'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßfiAY&'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local fj={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local br,b_={},{}for F,K in ipairs(cY)do br[K[1]]=K end
for F,K in ipairs(fc)do b_[K[1]]=K end
local ce={a=1,b=2,c=3}
local ff={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local fo={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local ea={{{'–ìp‹+UJ'},{'–¢SÕCDÒÁ'},{'–¢ÕCDÒÁ'},{'–õO[jKÁ'}},
{{'–†ÕCDÒÁ'},{'–úOyÁCDÒÁ'},{'–£pÕCDÒÁ'},{'–¢S˘Á*√L'}},{{'ıLDAA~'},{'¿'},{'˜YÕCDÒÁ'},{'–õO[NH'}},
{{'¿  '},{'¿H÷C&'},{'–ú=ÕCÕ'},{'–õO[H“…'}},{{'˜Y^pÁ'},{'¯j&ÕCDÒÁ'},{'˜@i€d^pÁ'},{'˜eÕ*√L'}},
}local fr={{'¿'},{'ıThiAS'},{'˜jwÏ…O'}}function j.gears(h)return al.retail(h)and fo or ff end
function j.gearName(h,r)return R((al.retail(h)and fr or ea[h.prof or 1]or ea[1])[r])end
local function bq(x)local g,e=x:match('^(%a+)(%d*)$');return g,tonumber(e)or 1 end
j.split=bq
function j.works(g)return ce[g]~=nil or br[g]~=nil end
function j.name(h,g)if g=='empty'then return f('¿DCKˇO')end
if ce[g]then local s=al.branchDef(h.prof or 1);return(b.ru and s[6]or s[7])[ce[g]]end
return R((br[g]or b_[g])[2])end
local fs={'ware','wear','furn','bread','tech'}local function ca(h)return al.FORMATS[h.fmt][4]end
function j.rooms(...)return(m.F[4074]or m.cold(4074,function()return al,cY,j,fs,b,ad end))(...)end
function j.total(h)local r=0;for F,y in ipairs(j.rooms(h))do r=r+#y end;return r end
function j.sync(h)local r=0
for F,y in ipairs(h.r)do for F,x in ipairs(y)do if j.works(bq(x))then r=r+1 end end end
h.level=B(1,r);h.st=nil
end
function j.stats(...)return(m.F[4075]or m.cold(4075,function()return al,br,j,b,z,a1,B,E,P,bq end))(...)end
function j.line(h)local O,eU={},{}for F,a9 in ipairs(j.rooms(h))do for F,A in ipairs(a9)do local g=bq(A);if j.works(g)and not eU[g]then eU[g]=true;O[#O+1]=j.name(h,g)end end end
return table.concat(O,', ')end
local function bV(h)return b.person.cash+B(0,h.cash)end
local function e_(h,r,a8)if bV(h)<r then b.err=f('¯ ')..b.dollars(r)..f('P SCA√RC∆Ù');return false end
return m.tx(function()al.payFrom(h,r);a8();j.sync(h);return true end)end
local function aL(h,g)if ce[g]then return 0.10+0.05*ce[g]end
return br[g]and br[g][4]or b_[g][5]end
function j.roomCost(h,g)return B(6,P(ca(h)*aL(h,g)))end
function j.gearCost(h,e)return B(5,P(ca(h)*j.gears(h)[e][6]))end
function j.setRoom(...)return(m.F[4076]or m.cold(4076,function()return b_,br,f,j,b,e_,bq end))(...)end
function j.setGear(h,q,n,e)local a9=j.rooms(h)[q]local g,cy=bq(a9 and a9[n]or'empty')local k=j.gears(h)[e]if not j.works(g)or not k or cy==e then return false end
if b.year<k[7]then b.err=f('–¢√EwpUO[ˇ¡WVG¿XTCE')..k[7]..f(' .');return false end
return e_(h,j.gearCost(h,e),function()a9[n]=g..e;h.cond=E(10,h.cond+1)b.log(f('˝'),h.name..': '..b.lower(j.gearName(h,e))..', '..b.lower(j.name(h,g))..'.')end)end
function j.canAdd(h,q)local y=j.rooms(h)if j.total(h)>=j.limit(h)or h.b then return false end
if q==#y+1 then return q<=d9 and j.limit(h)>2 end
return y[q]~=nil and#y[q]<(q==1 and eg or#y[q-1])end
function j.job(h,q)local r=j.total(h)local n=P(ca(h)*0.36*(1+0.12*(r-1))*(q>1 and 1.15 or 1))local s=h.b
if s then return{cid=h.cid,i=2000+h.id,a='sec',fid=h.id,fl=s.fl,mw=B(1,a1(s.mw)),mat=0}end
return{cid=h.cid,i=2000+h.id,a='sec',fid=h.id,fl=q,mw=B(3,P(n*0.5/a6.wage(h.cid))),mat=P(n*0.3)}end
function j.begin(...)return(m.F[4077]or m.cold(4077,function()return m,al,f,j,R,b,a6,a1,bV end))(...)end
local function eO(h,q,aI)local y=j.rooms(h)if q>1 and(not y[q-1]or#(y[q]or{})>=#y[q-1])then q=1 end
y[q]=y[q]or{}
y[q][#y[q]+1]=aI
j.sync(h)end
function j.grow(...)return(m.F[4078]or m.cold(4078,function()return al,cY,d9,j,eg,eO,bq end))(...)end
function j.shrink(h)local y=j.rooms(h)if j.total(h)<2 then return end
local cv=y[#y]local g=bq(cv[#cv])if j.works(g)and j.stats(h).n<=1 then return end
table.remove(cv);if#cv==0 then y[#y]=nil end
j.sync(h)end
local function bX(F,ao)for F,h in ipairs(al.firms)do
if h.b and h.cond>0 and a6.tick(h.cid,h.b,ao)then
eO(h,h.b.fl,'empty');h.b=nil
h.lastEvent=f('¿hDHË&UG–†TFtW*V.')b.log(f('˜'),h.name..f(']hDHË&U.'))if ao and not ao.stopReason then ao.stopReason=h.name..f(']hDHË&U.')end
end
end
end
local am={}function am.loaf(a,c)C({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});C({a+3,c-6,a+4,c-3});C({a+6,c-6,a+7,c-3})end
function am.sausage(a,c)for g=0,1 do V(a+1+g*5,c-9,3,8)end;C({a,c-11,a+10,c-11})end
function am.apple(a,c)aS(a+4,c-3,3);C({a+4,c-6,a+6,c-9})end
function am.coat(a,c)C({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});C({a+5,c-10,a+5,c})end
function am.boot(a,c)V(a+1,c-9,4,7);V(a+1,c-3,9,3)end
function am.pot(a,c)V(a+1,c-6,8,6);C({a-1,c-5,a+11,c-5});C({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function am.ball(a,c)aB(a+5,c-5,4);C({a+1,c-5,a+9,c-5})end
function am.bottle(a,c)for g=0,1 do U(a+g*6,c-6,4,6);C({a+2+g*6,c-6,a+2+g*6,c-10})end end
function am.chair(a,c)C({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function am.radio(a,c)U(a,c-8,11,8);aB(a+4,c-4,2);C({a+8,c-6,a+8,c-2})end
function am.watch(a,c)aB(a+5,c-5,5);C({a+5,c-8,a+5,c-5,a+7,c-4})end
function am.cup(a,c)U(a+1,c-5,6,5);C({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});C({a+3,c-7,a+4,c-10})end
function am.radiator(a,c)for g=0,3 do C({a+g*3,c,a+g*3,c-9,a+g*3+1,c-9,a+g*3+1,c})end;C({a,c-8,a+10,c-8});C({a,c-2,a+10,c-2})end
function am.tool(a,c)V(a,c-10,9,4);V(a+3,c-6,2,6)end
function am.roll(a,c)aB(a+3,c-4,4);C({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function am.crate(a,c)U(a,c-9,10,9);C({a,c-9,a+10,c});C({a,c,a+10,c-9})end
function am.can(a,c)for g=0,1 do U(a+g*6,c-8,5,8);V(a+g*6,c-6,5,3)end end
function am.battery(a,c)U(a,c-7,10,7);V(a+1,c-9,3,2);V(a+7,c-9,3,2);C({a,c-4,a+10,c-4})end
function am.wheel(a,c)aB(a+5,c-5,5);aS(a+5,c-5,1)end
local function gw(a,o,c,bS,r,gy)local bl=14
r=E(r or 9,H((o-6)/bl))local q=a+o-r*bl
for g=0,r-1 do if(g+(gy or 1))%4~=0 then am[bS](q+g*bl,c-1)end end
C({q-2,c,a+o-2,c});C({q-2,c+1,a+o-2,c+1})
end
local D={}D[1]={function(a,o,l,e)C({a+6,e-28,a+10,l,a+18,l,a+22,e-28,a+6,e-28});U(a+4,e-14,20,14);aC(a+5,e-13,18,12,4)C({a+8,e-14,a+11,e-21,a+13,e-16,a+16,e-23,a+20,e-14})local k=a+E(o-18,44);V(k-2,e-14,16,3);V(k+2,e-11,7,5);V(k-1,e-6,13,6);aA(k-10,e)
end,function(a,o,l,e)local s=E(o-18,40)U(a+3,e-34,s,34);for g=1,H(s/5)-1 do C({a+3+g*5,e-32,a+3+g*5,e-13})end
V(a+1,e-35,s+4,3);V(a+1,e-14,s+4,4);bb(a+4,e-24,s-2,10,2);aA(a+s+11,e-1,true)end,function(a,o,l,e)local s=E(o-14,44)
V(a+2,e-16,s,3);C({a+5,e-13,a+5,e,a+8,e-13});C({a+s-2,e-13,a+s-2,e,a+s-5,e-13})U(a-1+6,e-21,s-2,4);C({a+22,e-21,a+32,e-33,a+37,e-30,a+28,e-21,a+26,e-23});aA(a+s+7,e)end,function(a,o,l,e)C({a+2,e,a+2,e-22,a+6,e-29,a+15,e-32,a+24,e-29,a+28,e-22,a+28,e,a+2,e});C({a+9,e-6,a+9,e-15,a+15,e-19,a+21,e-15,a+21,e-6,a+9,e-6});bb(a+10,e-14,10,7,2)
C({a+13,e-32,a+13,l});C({a+17,e-32,a+17,l})if o>56 then local k=a+o-20;C({k,e,k-2,e-8,k,e-17,k+14,e-17,k+16,e-8,k+14,e,k,e});C({k-1,e-5,k+15,e-5});C({k-1,e-12,k+15,e-12})end
aA(a+35,e)end,function(a,o,l,e)local s=E(o-6,54)V(a+3,e-15,s,3);C({a+6,e-12,a+6,e});C({a+s,e-12,a+s,e})
for g=0,2 do aB(a+22+g*5,e-20,4)end
C({a+s-6,e-15,a+s-6,e-28,a+s-14,e-32,a+s-18,e-26,a+s-11,e-26,a+s-14,e-32});aA(a+12,e-1,true)end,}D[2]=function(a,o,l,e,s)local k=a+E(o-12,46)V(a+2,l+5,o-6,2);aB(a+14,l+6,6);aB(a+14,e-20,6)C({a+8,l+6,a+8,e-20});C({a+20,l+6,a+20,e-20})
V(a+5,e-13,40,4);V(a+7,e-9,5,9);V(a+37,e-9,5,9)U(a+8,e-26,13,13)if s==2 then for g=0,4 do C({a+24+g*4,e-13,a+24+g*4,e-25})end;C({a+22,e-25,a+42,e-25})elseif s==3 then aB(a+32,e-15,8);for g=0,5 do local q=g*1.05;C({a+32+8*math.cos(q),e-15+8*math.sin(q),a+32+10*math.cos(q+0.3),e-15+10*math.sin(q+0.3)})end
elseif s==4 then C({a+24,e-13,a+24,e-25,a+28,e-30,a+38,e-30,a+42,e-25,a+42,e-13});aB(a+33,e-21,3);C({a+33,e-30,a+33,e-36,a+37,e-36})else V(a+21,e-21,12,2);U(a+33,e-24,8,11)end
if o>58 then aA(a+o-9,e)end
end
D[3]=function(a,o,l,e,s)
local n=a+10
V(n-3,e-38,6,34);V(n-7,e-4,26,4);U(n+3,e-37,15,10);V(n+9,e-27,3,7);V(n+2,e-15,18,3);aB(n+22,e-32,4)if s==2 then aC(n+4,e-36,13,8,2)elseif s==4 then aB(n+11,e-18,5)else V(n+7,e-19,8,4)end
if o>50 then aA(n+32,e-1,true)end
if o>70 then U(a+o-14,e-22,12,22);C({a+o-14,e-15,a+o-2,e-15});C({a+o-14,e-8,a+o-2,e-8})end
end
D[4]=function(a,o,l,e,s,bS)V(a+2,e-14,o-5,2);V(a+2,e-7,o-5,2)for g=0,H((o-8)/9)-1 do aB(a+7+g*9,e-9,2)end
C({a+6,e-5,a+6,e});C({a+o-8,e-5,a+o-8,e})
for g=0,H((o-26)/17)do am[bS](a+4+g*17,e-15)end
local k=a+o-12
U(k-4,l+6,12,8);C({k+2,l+14,k+2,l+22,k-5,e-26,k-8,e-22,k-5,e-26,k-1,e-23})end
local L={}L[1]=function(a,o,l,e,bS)local s=E(o-6,46)aA(a+s-8,e-10);U(a+7,e-23,9,3);C({a+12,e-20,a+12,e-17})
V(a+3,e-17,s,2);aC(a+4,e-14,s-2,14,5);U(a+4,e-15,s-2,15)end
L[2]=function(a,o,l,e,bS)local s=E(o-5,62)aA(a+s-5,e-10);U(a+s-22,e-25,10,8);C({a+s-22,e-25,a+s-19,e-29,a+s-12,e-29,a+s-12,e-25})U(a+3,e-17,s,17);C({a+3,e-4,a+3+s,e-4})
for g=0,H((s-6)/15)-1 do am[bS](a+7+g*15,e-5)end
end
L[3]=function(a,o,l,e,bS)local s=o-22
for M=0,1 do for g=0,H(s/14)-1 do am[bS](a+5+g*14,e-4-M*15)end;C({a+3,e-3-M*15,a+3+s,e-3-M*15})end
C({a+2,e,a+2,e-32,a+4+s,e-32,a+4+s,e})aA(a+o-7,e);C({a+o-17,e-11,a+o-15,e-4,a+o-11,e-4,a+o-10,e-11,a+o-17,e-11})
end
local bu={}function bu.store(a,o,l,e,x)for M=0,2 do for g=0,H((o-6)/13)-1 do if(g*2+M+x)%5~=0 and not(M==2 and g%2==1)then U(a+3+g*13,e-12-M*13,12,12);C({a+3+g*13,e-7-M*13,a+15+g*13,e-7-M*13})end end end
end
bu.office=bj.DRAW.office
function bu.canteen(a,o,l,e,x)
for g=0,o>60 and 1 or 0 do local k=a+6+g*34;aA(k,e-1,true);V(k+9,e-13,14,2);C({k+16,e-11,k+16,e});am.cup(k+11,e-14)end
C({a+o-12,e-20,a+o-3,e-20});cU(a+H(o/2)-8,l+6,16,14)end
function bu.fix(a,o,l,e,x)bj.DRAW.work(a,o,l,e,x);if o>58 then aA(a+o-7,e)end
end
function bu.power(a,o,l,e,x)local n=a+18
aB(n,e-18,15);aB(n,e-18,12);aS(n,e-18,2)for g=0,2 do local q=g*1.05;C({n-12*math.cos(q),e-18-12*math.sin(q),n+12*math.cos(q),e-18+12*math.sin(q)})end
C({n,e-18,a+o-22,e-16});U(a+o-24,e-23,20,14);V(a+o-26,e-9,24,9);C({a+o-8,e-23,a+o-8,l});C({a+o-12,e-23,a+o-12,l})
end
function bu.lab(a,o,l,e,x)for g=0,o>62 and 1 or 0 do local k=a+4+g*36;C({k+12,e,k+17,e-14,k+22,e});C({k+8,e-12,k+24,e-32,k+28,e-28,k+12,e-8,k+8,e-12});C({k+14,e-16,k+22,e-26,k+23,e-21});aA(k+3,e)end
end
function bu.dock(a,o,l,e,x)U(a+o-34,e-40,32,40);aC(a+o-33,e-39,30,13,4)
am.crate(a+o-29,e-1);am.crate(a+o-17,e-1);am.crate(a+o-23,e-11);aA(a+o-44,e)if o>62 then am.crate(a+4,e-1);am.crate(a+4,e-11)end
end
function bu.show(a,o,l,e,x)U(a+3,l+8,o-8,e-l-16);C({a+8,l+30,a+22,l+12});C({a+13,l+32,a+27,l+14})
am.coat(a+14,e-12);aS(a+19,e-25,2);C({a+19,e-12,a+19,e-9});am.chair(a+o-26,e-9);C({a+3,e-9,a+o-5,e-9})C({a+o-12,l+8,a+o-12,l+14,a+o-16,l+18,a+o-8,l+18,a+o-12,l+14})end
bu.empty=bj.DRAW.empty
local a4,cf=404,88
local at
local function cm(h)
local y=j.rooms(h)local aQ=0
for F,a9 in ipairs(y)do aQ=B(aQ,#a9)end
local aN=E(90,H(336/aQ))local aO=E(76,H((a4-cf-54)/#y))return y,aQ,aN,aO,240-H(aQ*aN/2)end
local function cv(...)return(m.F[4079]or m.cold(4079,function()return H,U,aX,B,E,C,aB,P,V end))(...)end
local function ch(...)return(m.F[4080]or m.cold(4080,function()return a4,al,br,I,fj,ce,D,bu,L,aS,H,U,cm,aX,C,aC,gw,V,bq,cv end))(...)end
local function X(h)local l={h.id,h.cond<5 and 1 or 0,h.conserved and 1 or 0,b.year,h.b and h.b.fl or 0}for F,a9 in ipairs(j.rooms(h))do l[#l+1]=table.concat(a9,',')end
return table.concat(l,';')end
function j.open(h)j.h=nil;for r,A in ipairs(al.firms)do if A==h then al.selIdx=r end end;b.err=nil;b.screen='plant'end
local function eV()local h=al.firms[al.selIdx];return j.has(h)and h or nil end
local function dW()local h=eV()
if not h then b.screen='business';return end
local y,aQ,aN,aO,a3=cm(h)if j.h~=h.id then j.h,j.f,j.c,j.add=h.id,1,1,nil end
j.f=ad(j.f,1,#y);j.c=ad(j.c,1,#y[j.f])local dX=al.retail(h)b.header(h.name,z.title(z.Cities()[h.cid])..f(' ¬∑‘ˇO*')..j.total(h)..f('  ')..j.limit(h)..f(' ›wpUOC')..h.cond..'/10')
local g=X(h)if not at or at.k~=g then at={k=g,out=ch(h)}end
local dS=b.oy
b.oy=0
I.show(at.out)if dX then b.bold(a3+H(#y[#y]*aN/2)-73,a4-#y*aO-29,h.fmt==9 and f('–£¯–òı–ï–†–ú–ê–ì')or f('–ú–ê–ì–ê–ó–ò¯'),146,15,true)end
for q,a9 in ipairs(y)do for n in ipairs(a9)do
local a,c=a3+(n-1)*aN,a4-q*aO
if not j.add and q==j.f and n==j.c then for k=3,5 do b.box(a+k,c+k,aN-2*k,aO-2*k)end end
b.hit(a,c,aN,aO,function()j.f,j.c,j.add=q,n,nil end,'section '..q..':'..n)end end
if h.cond>0 then for q=1,#y+1 do if j.canAdd(h,q)then
local r=y[q]and#y[q]or 0
local a,c=a3+r*aN+(q==1 and 8 or H(aN/2)-18),a4-q*aO+H(aO/2)-18
if q==#y+1 then a,c=a3-46>4 and a3-46 or 6,B(88,a4-#y*aO-38)elseif q==1 then a=E(438,a)end
bB(a,c,function()j.add=q end)end end end
b.oy=dS
local c=412
local x=j.stats(h)local aH,e=bq(y[j.f][j.c])
if j.add and j.canAdd(h,j.add)then
local an=j.job(h,j.add)b.bold(16,c,j.add==#y+1 and f('¯ —ç')or j.add==1 and f('¿hDHËÀ')or f('¿hDHËo—ç·C')..j.add,448,21)b.wrap(f('¿‡HMKA~A…ANG–ßtj VFTF√Bq√Q.'),c+28,444,21,2)
b.btn(8,c+80,464,54,f('ıNIDHTR*›YE')..b.dollars(a6.usual(h.cid,an)),function()a6.tender(an)end)else
b.bold(16,c,j.name(h,aH)..(#y>1 and f(' ¬∑ —ç ')..j.f or''),448,21)local cS
if j.works(aH)then
local k,K=j.gears(h)[e],al.FORMATS[h.fmt]cS=j.gearName(h,e)..f('G–ú∆]')..B(1,a1(K[5]*k[1]))..f('F÷zE')..P(K[5]*K[6]*k[2])..f('PW=Rˆ.')..(br[aH]and(z.Cities()[h.cid].class or 1)<br[aH][7]and f(' –ìe JFLM.')or'')
else cS=b_[aH]and b.upper(R(b_[aH][4]))..'.'or f('–ìYCD@iA—çG–†TFtyIV.')end
b.wrap(cS,c+28,444,21,2)local e3=j.works(aH)b.btn(8,c+80,e3 and 228 or 464,54,aH=='empty'and f('–ßtyIV?')or f('¯'),function()j.mode='room';b.screen='plant_pick'end)
if e3 then b.btn(244,c+80,228,54,f('˙'),function()j.mode='gear';b.screen='plant_pick'end)end
end
if h.b then
local e1=h.b.st or h.b.cw and h.b.cw.n<1
b.text(16,c+146,e1 and f('˜HËDT.')or f('˜HTÃG˙DJŸI=R]')..h.b.w..(h.b.ct and h.b.ct.r>0 and f('Fˇ¡ qQﬂ')..b.dollars(h.b.ct.r)or'')..'.',448,18)
if e1 then b.btn(268,c+138,204,42,f('¯ ˆ'),function()a6.tender(j.job(h,h.b.fl))end)end
else b.text(16,c+146,f('ıŒE∆z[N ')..x.slots..f('F+ËÌ˘@C$')..x.val..'.',448,18)end
local gj=(h.hasManager and({2,3,12})[h.mgrTier]or 1)+x.order
b.wrap(x.teams>gj and f('˙ZWC=T]LV[VI÷«ÁG¯Ï@ Nˆˇ*~A√€N.')or dX and f('–†ÕC&Ri”ﬁˆM„Fs X+UÙ')or f('–†ÕCR[KOˆM˘@FX+U e L¡M@Ù'),c+172,444,20,2)
b.btn(8,c+218,228,52,f('¯B÷DÀ'),function()if b.Trip then b.Trip.owner(h)end end)if dX then b.btn(244,c+218,228,52,f('˛  ˆ'),function()b.open('business',1)end)else b.btn(244,c+218,228,52,f('–ó '),function()w.showFirm(h)end)end
b.bottom(function()b.open('business',1)end)end
local function cp(...)return(m.F[4081]or m.cold(4081,function()return b_,al,cY,fg,f,j,fn,R,b,z,H,bV,P,eV,bq end))(...)end
function j.forget()at=nil end
m.reg('plant',{reset=function()at=nil;j.h=nil end,
week_end=bX,extra=function()local O={}for F,h in ipairs(al.firms)do if h.r then O[h.id]={r=h.r,b=h.b,x=h.ext,d=h.deal}end end
return{f=O}end,setExtra=function(a)for F,h in ipairs(al.firms)do local q=a.f and a.f[h.id];if q then h.r,h.b,h.ext,h.deal=q.r,q.b,q.x,q.d;j.sync(h)end end
end,screens={plant=dW,plant_pick=cp},})
end
do
local b=m.V
local I=b.Iso
local H,E,B,P,gR=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.abs
local f=b.L
local C,aX=I.path,I.mark
local av={}b.Pen=av
local cs,c1,cM=math.sin,math.cos,math.pi
local c7,cL={},{}
function av.show(X,a3,gO,bY,bZ,a8,cx)local O=c7[X]if not O then
cx=cx or{0.5,0.5,0,0}I.begin(a3,gO,bY,bZ,cx[1],cx[2],cx[3],cx[4]);I.at(0,0)local dN=I.lod;I.lod=0
a8()I.lod=dN
O=I.tidy(14);I.out={}c7[X]=O;cL[#cL+1]=X
if#cL>4 then c7[table.remove(cL,1)]=nil end
end
if b.dry then return end
I.show(O)end
function av.forget()c7,cL={},{}end
local function en(a,c,o,u)C({a,c,a+o,c,a+o,c+u,a,c+u,a,c});aX({a,c,a+o,c,a+o,c+u,a,c+u})end
local function dY(p,gG)
for F=1,gG or 2 do
local k,r={},#p
for g=1,r,2 do
local q,s=p[g],p[g+1];local n,K=p[g+2]or p[1],p[g+3]or p[2]local ak=#k;k[ak+1],k[ak+2],k[ak+3],k[ak+4]=q*0.75+n*0.25,s*0.75+K*0.25,q*0.25+n*0.75,s*0.25+K*0.75
end
p=k
end
return p
end
local function aC(...)return(m.F[5001]or m.cold(5001,function()return H,B,E,C end))(...)end
local function bk(p,aH,eZ)if eZ then p=dY(p,eZ)end
if aH==1 then aC(p,1)elseif aH==3 then aC(p,3,0.45)elseif aH==4 then aC(p,3)end
local k={};for g=1,#p do k[g]=p[g]end;k[#k+1]=p[1];k[#k+1]=p[2]C(k);aX(p)end
local function eL(a,c,q,s,r)local p={};r=r or 14;for g=0,r-1 do local A=g/r*2*cM;p[#p+1]=a+q*c1(A);p[#p+1]=c+(s or q)*cs(A)end;return p end
local function aS(a,c,y,aH,s)bk(eL(a,c,y,s,y>60 and 44 or y>12 and 20 or 12),aH or 1)end
local function eD(bY,bZ,bW,bE,bF,bC,aH)local K=B(1,((bE-bY)^2+(bF-bZ)^2)^0.5);local q,s=(bE-bY)/K,(bF-bZ)/K
bk({bY-q*bW*0.6-s*bW,bZ-s*bW*0.6+q*bW,bE+q*bC*0.6-s*bC,bF+s*bC*0.6+q*bC,bE+q*bC-0,bF+s*bC,bE+q*bC*0.6+s*bC,bF+s*bC*0.6-q*bC,bY-q*bW*0.6+s*bW,bZ-s*bW*0.6-q*bW},aH)
end
local function gz(a,c,o,u,bl)for q=bl,o+u-1,bl do C({a+E(q,o),c+B(0,q-o),a+B(0,q-u),c+E(q,u)})end
end
local function gh(a,c,o,u,bl)I.hatch(a,c,a,c+u,a+o,c+u,a+o,c,bl or 3)end
av.box,av.shape,av.ball,av.limb,av.slope,av.lines,av.oval,av.soft,av.path,av.mark=en,bk,aS,eD,gz,gh,eL,dY,C,aX
function av.solid(a,c,o,u)bk({a,c,a+o,c,a+o,c+u,a,c+u},1)end
function av.tree(a,c,x,f4)I.tree(a+c,c-a,x,f4)end
function av.man(...)return(m.F[5002]or m.cold(5002,function()return aS,eD,B,E,C,bk end))(...)end
function av.house(...)return(m.F[5003]or m.cold(5003,function()return I,en,aX,C,bk end))(...)end
function av.water(a,c,q,s)for g=-1,1 do C({a-q*0.5+g*5,c+g*s*0.42,a+q*0.4+g*4,c+g*s*0.42})end;bk(dY({a-q,c+2,a-q*0.5,c-s,a+q*0.4,c-s*0.8,a+q,c-2,a+q*0.6,c+s,a-q*0.5,c+s*0.8}),2)end
function av.wheat(a,c)local p={};for g=-1,1 do local q=a+g*8;for k,v in ipairs({q,c,q,c-15,q-3,c-19,q,c-12,q+3,c-18,q,c-9,q-4,c-14,q,c-7,q,c})do p[#p+1]=v end end;C(p)end
function av.hill(a,c,o,u)local p={};for g=0,8 do local l=g/8;p[#p+1]=a-o+2*o*l;p[#p+1]=c-u*cs(cM*l)end;for g=5,7 do local l=g/8;local q,s=a-o+2*o*l,c-u*cs(cM*l);C({q,s+2,q+4,s+u*0.55});C({q-5,s+1,q,s+u*0.6})end;C(p);aX(p)end
function av.lamp(a,e,u)bk({a-7,e-u,a+7,e-u,a+5,e-u+14,a-5,e-u+14},2);bk({a-9,e-u,a,e-u-7,a+9,e-u},1)for g=0,6 do local q=cM*(0.1+g*0.8/6);C({a+c1(q)*14,e-u+8+cs(q)*12,a+c1(q)*30,e-u+8+cs(q)*26})end
av.solid(a-1.5,e-u+14,3,u-14);av.solid(a-5,e-5,10,5)
end
local fx={{'¯ '},{'ıFÿ’ yS'},{'–•eERd'},{'–ëˇ!'}}function av.seal(...)return(m.F[5004]or m.cold(5004,function()return f,av,b,fx,aS,c1,aX,C,cM,bk,cs end))(...)end
local aR={over=nil,seen={}}b.Rules=aR
local cZ={}aR.PAGE=cZ
function aR.add(X,au,...)cZ[X]={au,...}end
function aR.page(X,c)local ec={{'–ßtƒd'},{'˛ '},{'–ßs √TÃ'}}
local y=cZ[X]for g=2,#y do
b.bold(16,c,f(ec[g-1][1],ec[g-1][2]),448,22);b.ink(16,c+30,60,2)c=b.wrap(f(y[g][1],y[g][2]),c+36,444,24)+12
end
return c
end
function aR.gate(X)local y=cZ[X]if aR.seen[X]and aR.over~=X then return false end
b.header(f(y[1][1],y[1][2]),f(''))aR.page(X,84)b.btn(8,600,464,70,f('¿'),function()aR.seen[X]=1;aR.over=nil;b.dirty=true end)return true
end
function aR.mark(X,a,c,a8)a,c=a or 440,c or 67
b.cut(a,c,30,28);b.box(a,c,30,28);b.bold(a,c+3,'?',30,20,true)
b.hit(a,c,30,28,a8 or function()aR.over=X end,'?')end
m.reg('art',{reset=function()aR.over,aR.seen=nil,{}end,extra=function()return aR.seen end,setExtra=function(a)aR.over,aR.seen=nil,a or{}end,})
end
do
local b=m.V
local Z,bs,ax,fy=b.Scene,b.Jobs,b.Transit,b.Week
if not(Z and bs and ax)then return end
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local z,W,bP,aj=b.World,b.Civic,b.Know,b.Hero
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local function N()return b.elapsed or 0 end
local S={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=S
function S.away()local n=S.cur;return n~=nil and z.S(b.hero)==n.c end
function S.hotel(d)local n=S.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and d==b.Runs.cur.to then return true end;return n~=nil and d~=nil and d==n.c and N()<=n.e+1 end
local function aT()local n=S.cur;return n and B(0,n.e-N())or 0 end
local ag={work={{'o«*qX'},{'–¢juSˆMU*˘FAƒ@ RUF&p*ÏCR ·√C÷.'},5},
study={{' '},{'–£MUZzRFpMÂDYU*AÂ√˘CDM&VÀ.'},8},fair={{'o÷DÀ'},{'¿~ÕFp∆‹ˆA S€SG¯EKÎ»U‹h&VIÏÙ'},4},
audit={{'uHÍ√'},{'ı jO  √˘WCX⁄Ã^ √˘jG–†LTyI.'},5},aid={{' ˇ'},{'–¢jWCQ «]„Õ dFN*J.'},6},
}S.KIND=ag
local ft={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local dj={{{'–†wNIÏ*DduEÀ'},4,22,3,4,{craft=2},{'˙oVJI‡JfI“G˜·d‘¡ ÓDÙ'},{stress=6},{'–õOzVJ*‡JŸIsÔH^wÛs ˘Z.'},'work'},
{{'–ß^ ∆ÕADLj'},2,6,2,5,'pal',{'˛ Vs DSƒPj NÎÛ€FŒE ÂL.'},{mood=4},{'–ìUp~AEÊJG–¢CK’d.'},'work'},
{{'˙DQÃWBdƒˆ^@'},6,34,3,0,{stress=8},{'¯ˆ qX ∆ÔW“FCLV[.'},nil,nil,'work'},{{'˜K^ ◊Õ @H'},2,10,4,4,{fame=2,mood=6},{'˙^ ÁF”¡F+R‹ÎJ]˚˝R¸.'},{stress=10,p=-1},{'¿NÂÎJ[ÈG˙ —çZ ÛCA@.'},'work'},
{{'‰r»¡FtUp⁄'},5,14,2,0,{craft=2},{'–¢VNI√~fFJCrÛoÒVÙ'},nil,nil,'study'},{{'ıLP TJZ J'},4,12,2,4,{craft=2},{'¯Ï+[OBDB≈jG–óQEZWfIÙ'},{energy=-4},{'ıiƒÚo◊OG–ë“&SIÊBf V.'},'study'},
{{'‰»œ”uH—Ñyp'},1,6,3,4,{fame=1,mood=6},{'¿H—Ñyp‘YJ‹ÎJ]˚ıM—çtA∆Is¸.'},{stress=6},{'˙ ÓWBDNO˘CVÔCÏCÓÚodD.'},'study'},
{{'¿ZIŸ=uE'},3,8,2,5,'pal',{'ıiw—äÚA+√˘^jAK“.'},{mood=4},{'–¢LI≈KOVCœ¡.'},'study'},
{{'˙AC~Õ'},4,18,2,0,{mood=8},{'ıPRAƒF&N[DMS€ÀFAS€ÀF&N[M¡ ŒJ.'},nil,nil,'fair'},
{{'ıD»^œŒED@ﬁ'},5,20,3,5,{fame=2},{'˛ w=  D@BYG˛€-tÀ~zCwN˘‹D.'},{stress=5},{'¿XÚœG˜”~FCyIœ.'},'fair'},
{{'–†»S€Á'},2,8,2,5,'pal',{'˙ƒ S€ÀPjPLƒÚ yZWBweÙ'},{mood=-2},{'˛€SAÛVG˜¡MÓ «Õ.'},'fair'},
{{'¿X&VIUÀ ^Ÿ='},2,8,4,6,{craft=3},{'–ßY^EVH HÿoƒÔj Q~.'},{p=-2,stress=8},{'ıf‘”~A÷G˙@I“œFœ¡.'},'fair'},
{{'¿X⁄IC+◊Õ'},5,16,2,4,{craft=2},{'˙‹€MCÌÀ~A∆IN.'},{stress=6},{'¿FOFOŒG–óQELIMK.'},'audit'},
{{'¿LyT»Ao◊'},4,22,2,0,{mood=2},{'¿Ejz∆Fo◊CDEe‹Xo¡+[√S.'},nil,nil,'audit'},
{{'–†Upﬂ◊UˇS'},2,6,3,5,'pal',{'˙ J —ç€Eœ”BVCX.'},{stress=4},{'˙ G–òÚ@IÕ.'},'audit'},{{'¿h⁄I√ÍMA≈jVT'},1,2,-4,0,'bribe',{'˛ÈÍM¡ÁFoCR.'},nil,nil,'audit'},
{{'¿h⁄Iˆ L='},6,28,3,0,{fame=3,craft=2},{'¿Ÿ=O q¡ DeG¿HDEKUpT.'},nil,nil,'aid'},{{'˙—ä»JOCp'},5,22,3,2,{trust=3,mood=6},{'‰Q~A˘jF¡Z‹∆Õ^UZ.'},{health=-4},{'˝e NG˙NÿfPRAK «A„ÕÙ'},'aid'},
{{'¯ﬂ∆Õ^∆¡'},3,12,2,5,'pal',{'–ßL’z@IÈAKNÚÏCf.'},{mood=2},{'˙AA·P¡ RG¯CQJEU.'},'aid'},
{{'¿⁄IEÏZ e'},2,6,0,0,{stress=-12,mood=8},{'ıiq~rIHÿ+D„√F+„E&RŸ.'},nil,nil},{{'˙ÊAA‡˘iZ*›$4'},1,2,0,0,'gift',{'¿Hﬁ˘PJ BfÔÀ WŒEÙ'},nil,nil},
}S.ACT=dj
local fk={{''},{' ˘'},{''},{'˘'},{''}}local function dB(q,s)local bY,bZ=z.xy(z.Cities()[q].cells[1]);local bE,bF=z.xy(z.Cities()[s].cells[1])
return B(1,math.abs(bY-bE)+math.abs(bZ-bF))end
local function dK(q,s)local a7
for F,dg in ipairs(ax.listTickets(q,s))do if dg.hours>0 and dg.seats>=0 and(not a7 or dg.hours<a7)then a7=dg.hours end end
return ad(a7 or P(dB(q,s)*0.6),2,30)
end
S.hours=dK
function S.place(...)return(m.F[5005]or m.cold(5005,function()return z,ab,dB,E end))(...)end
local function gl()local M,p=bs.current,b.person
if not M or S.cur or N()<S.next or(M.weeksWorked or 0)<3 or(p.illness or 0)>0 or z.S(b.hero)~=M.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(M.tier or 1)<2 and ab(4)>1 then return false end
local bT=ft[bs.role(M.roleId)[2]]if not bT then return false end
local g=bT[ab(#bT)]local d=S.place(M.cid,g)if not d then return false end
S.next=N()+75+ab(60)return Z.push('trip_offer',{c=d,k=g,m=B(2,P(M.weeklyPay*0.06)),n=ag[g][3]+ab(3)})
end
local function b6(...)return(m.F[5006]or m.cold(5006,function()return bs,ag,f,R,ax,S,b,z,H,dK,N end))(...)end
S.go=b6
function S.shift()local n,M,p=S.cur,bs.current,b.person
if not n or N()>n.e then return 0 end
if M and not n.f then M.lastShiftDay=N();M.shiftsDone=(M.shiftsDone or 0)+1 end
if n.d~=N()then n.p=n.p+1;p.energy=B(0,p.energy-14)end
p.cash=p.cash+(n.m or 0)return 1
end
function S.act(...)return(m.F[5007]or m.cold(5007,function()return dj,m,W,bs,bP,f,fk,Z,R,S,b,fy,ab,B,N end))(...)end
function S.grade()local n=S.cur;local k=n.p/n.n;return k<0.6 and 1 or k<1 and 2 or k<1.5 and 3 or 4 end
local function f3(...)return(m.F[5008]or m.cold(5008,function()return aj,bs,bP,f,Z,S,b,ad,E,N,P end))(...)end
function S.back()local n=S.cur
if not n then return false end
return m.tx(function()local d=z.S(b.hero)S.quiet=true
local aZ=d==n.h or ax.ride(dK(d or n.c,n.h),'ride',z.Cities()[n.h].cells[1])S.quiet=nil
if not aZ then return true end
f3();b.Items.syncHousing()b.screen=Z.q[1]and'scene'or'place'return true
end)end
function S.owner(...)return(m.F[5009]or m.cold(5009,function()return m,bs,ag,f,S,b,z,dB,b6,B,P end))(...)end
Z.later('trip_offer:must trip_end:must:quiet road_chess road_cards road_child road_stop road_case road_song road_buffet road_talk job_boss job_new job_idea job_feast',105,function()return bs,ag,f,Z,R,S,b,ab,b6,B,E,N,P end)local c0={'chess','cards','child','stop','case','song','buffet','talk'}function S.met(u)if S.quiet or b.Runs and b.Runs.quiet or u<3 or N()<S.road or ab(100)>55 or not b.person.alive then return end
local g=c0[ab(#c0)]if g==S.last then g=c0[ab(#c0)]end
if Z.push('road_'..g,{c=z.S(b.hero)})then S.last=g;S.road=N()+6;b.screen='scene'end
end
local ej={'job_boss','job_new','job_idea','job_feast'}local function bX()if gl()then return end
local M=bs.current
if M and not S.cur and N()>=S.work and(M.weeksWorked or 0)>=2 and ab(3)==1 then
local g=ej[ab(#ej)]if g~=S.lastw and Z.push(g,{f=ab(2)==1})then S.lastw=g;S.work=N()+40+ab(30)end
end
end
local function a2(F,ao)local n=S.cur
if not n then return end
local aD=z.S(b.hero)if N()==n.e and aD==n.c and ao and not ao.stopReason then ao.stopReason=f('˛ZÒHËq√@G¿pBZ.')end
if N()>n.e+4 then
S.cur=nil
b.log(f('˛ZÒHS'),f('ıWCÍƒrI^H.'))if aD~=n.h then b.Items.onHexEnter(b.hero)end
end
end
local function dW(...)return(m.F[5010]or m.cold(5010,function()return dj,ag,f,R,S,b,z,H,aT,N end))(...)end
m.reg('trips',{reset=function()S.cur,S.msg,S.next,S.no,S.road,S.work,S.count=nil,nil,21,0,0,14,0 end,week_end=bX,day_step=a2,extra=function()return{c=S.cur,n=S.next,o=S.no,r=S.road,w=S.work,k=S.count}end,
setExtra=function(a)S.msg=nil;S.cur,S.next,S.no,S.road,S.work,S.count=a.c,a.n or N()+21,a.o or 0,a.r or 0,a.w or N()+14,a.k or 0;if S.cur then b.Items.syncHousing()end end,deal_cards=function(be)local n=S.cur
if n then be[#be+1]={f('˛ZÒHSF')..z.title(z.Cities()[n.c])..': '..n.p..'/'..n.n..f(',  ')..aT(),b.go('mission')}end
end,screens={mission=dW},})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,bP,aj,aw,Z,dp=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local J={own={},before={},life={},seen={},ruin=nil}b.Past=J
local at,et
local function N()return b.elapsed or 0 end
local function bo(r)local n=z.Countries()[r];return n and z.title(n)or'?'end
local function c6(p,ak,h)return p.sex==2 and h or ak end
local dr={{'BKƒˆ NO˘'},{'B«OÁ'},{'B”“‹K“Õ'},{'-B÷DRBoN'},{'BÕCs“'}}
local bc={{'˜L[“NS'},{'¿pU*h'},{'˛ '},{'–ó '}}function J.world()local X=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if at and et==X then return at end
local O,bO={},z.Countries()local r=#bO
for g=1,4 do
local c=b.base-84+(g-1)*20+ac(g,901,13)if ac(g,902,100)<=(g==4 and 85 or 72)and r>0 then
local q,s=ac(g,903,r),nil
for M=0,r-1 do local a=(q+M+ac(g,904,r))%r+1;if a~=q and(not s or bO[q].adj and bO[q].adj[a])then s=a;if bO[q].adj and bO[q].adj[a]then break end end end
local A=E(b.base-1,c+1+ac(g,905,5))if c<b.base-1 then O[#O+1]={k='war',y=c,e=A,a=q,b=s,w=s and(ac(g,906,2)==1 and q or s)or q,why=ac(g,907,#dr)}end
end
end
for g=1,3 do
if ac(g,911,100)<=80 then local c=b.base-76+(g-1)*25+ac(g,912,18);if c<b.base then O[#O+1]={k='flu',y=c,e=E(b.base-1,c+ac(g,913,2)-1),nm=ac(g,914,#bc)}end end
if ac(g,915,100)<=70 then local c=b.base-70+(g-1)*24+ac(g,916,16);if c<b.base then O[#O+1]={k='slump',y=c,e=E(b.base-1,c+1+ac(g,917,3))}end end
end
for n=1,r do
for g=1,2 do if ac(n*10+g,921,100)<=45 then local c=b.base-66+(g-1)*32+ac(n*10+g,922,26);if c<b.base then O[#O+1]={k='hunger',y=c,e=c,a=n}end end end
end
table.sort(O,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)at,et=O,X
return O
end
local function gB(A)return A.y==A.e and tostring(A.y)or A.y..'-'..A.e end
function J.eventText(A)if A.k=='war'then
if not A.b then return f('–ìNﬁSP+F')..bo(A.a)end
return f('ı: ')..bo(A.a)..f('  ')..bo(A.b)..', '..R(dr[A.why or 1])..f('G¿w=]')..bo(A.w)elseif A.k=='flu'then return R(bc[A.nm])..f('F—çsPE DN+')
elseif A.k=='slump'then return f('–úHœ*hrFqXiD⁄')end
return f('¯H*AYXF')..bo(A.a)end
local function aD(A,n)return A.k=='war'and(A.a==n or A.b==n)or A.k=='hunger'and A.a==n or A.k=='flu'or A.k=='slump'end
function J.recentWar(n,gQ)local a7
for F,bg in ipairs({J.world(),J.own})do for F,A in ipairs(bg)do if A.k=='war'and aD(A,n)and b.year-A.e<=gQ then a7=A end end end
return a7
end
local d6={war={'–§HM”¡ L’ ez…G–¶R Ê‘A≈‡JŸFKUoTRWCÍƒf.'},
quake={'–ósVOC~ŸIe^ÀG–£DÚNFy„ED@‹FtÓP‘Ù'},fire={'¿ ¡ M◊B^◊ HC€FKË≈¡ÃP ÀG˜pRECVAZU.'},
flood={'¿&ƒuHJEdˆÔXBBB=Rˆ‹yBOOC“˘P∆C ‡j.'},}local fd={war={''},quake={''},fire={'„*K'},flood={'”Êu&Õ'}}
function J.makeRuin(d)local l=z.Cities()[d]local d1=J.recentWar(l.country,9)local g=d1 and'war'or({'quake','fire','flood'})[ac(d,931,3)]J.ruin={cid=d,k=g,y=d1 and d1.e or b.base-1,n=l.pop}local aD=#J.before+1;while aD>1 and J.before[aD-1][1]>J.ruin.y do aD=aD-1 end
table.insert(J.before,aD,{J.ruin.y,z.title(l)..': '..R(d6[g])})l.basePop=l.basePop or l.pop
l.live=B(60,H(l.pop*0.42));l.children,l.seniors=nil,nil
end
function J.ruinText(d)local y=J.ruin
if not y or y.cid~=d or J.ruinLevel(d)<=0 then return nil end
return R(fd[y.k])..', '..y.y,R(d6[y.k])..f(' ˝E=iyI~A')..b.num(y.n)..f(' .')end
function J.ruinLevel(d)for F,ak in ipairs(dp.mods)do if ak.cid==d and ak.ruin and ak.left>0 then return H(100*ak.left/ak.total)end end
return 0
end
local function gu(l,K)local az=J.ruinLevel(l.id or 0)if az<=0 or l.ghost then return end
for g,e in pairs(l.services)do
local gd=g==1 and az<85 or g==10 or g==4 and az<70 or g==3 and az<55 or g==16 or az<25
W.setOpen(l,g,gd and B(1,e.open-H(e.open*az/130))or 0)
end
end
local fu={{1,{''},1},{2,{'Âd*DL√'},1},{3,{'ysP DL√'},1},{4,{''},1},{5,{' '},1},{5,{'D„ˇZ'},1},{6,{'OZuA+'},1,1905},{7,{' ˆ'},1},{7,{' ˇ'},1},
{8,{'‘CAo&Zzp'},1},{9,{' '},1},{9,{'NdZ^ &Z'},1},{10,{'pOZ‹—Ñ+ˇZ'},1},{11,{'VUXZP √p'},2},{12,{'O·HP „O˘'},1},{12,{'—Ñ'},3},{13,{'TRsPzL'},2},{14,{'rs W&h'},2},
{15,{'Âe√*V'},2},{16,{'ÂNFAAQ'},2},{17,{'È¡HWB“O'},1,1910,1},{18,{'X”XZ'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'oÀ≈DYU'},1},{20,{'uSF@B ¡W'},1},{21,{'oDH'},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'·¡H‹o…'},1},{26,{'oÊ˘√*X'},1,1800,1},{22,{'o÷rTRZ ˘@'},3,1965},}local dk={village={fam=1,only=1,who={''},jobs={{8,{'‘CAo&Zzp'}},{4,{'&OZuEŸ='}}}},
lame={fam=3,unfit=1,child={9,{'–£J{a}^ G¯BHfFÿK-œs.'}}},face={fam=3,last={2,{'¿PzZÔyÚK={}F“˘EDA≈R.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'oqXFu'}},{6,{'   ˘'}}},last={1,{'˛RIMqX√EÔNWrJ ˚OIœ¸‹KLƒz….'}}},
deaf={unfit=1,jobs={{7,{' ˇ'}}},child={6,{'¿ŸCpA”J^G–ú DJ FJ˘iDÛÙ'}}},debt={fam=1,noDad=1,last={0,{'–£L &˘G˙DJrI—Ñj~F…[BA$180zY.'}}},
prison={stop=3,last={2,{'˜G˝BXBB¡√FTJ{a} Á] j 4112.'}}},heir={last={0,{'¿rEM&h]œˆH+[¡Ë‡~BZG˙ ¡CNC≈J{a}.'}}},
refugee={last={0,{'–ìNO˘BdˆFX RWBœ^^Ÿ=ZG˜Ÿ=‘ÍƒWq.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'˜rÛ DG–®RI‡~FKAqJ.'}}},
sailor={fam=2,jobs={{26,{'QHZWB˚–ß¸'}},{6,{'ÂZ &ROA˚–ßÁ¸'}}},last={0,{'˚–ßÀ¸^rÛoLŒÔ∆C ZÒ.'}}},
outcast={fam=3,edu=3,who={'—Ñ'},jobs={{16,{'K¡Õ^V¡ ◊&pTRdEwˇ∆…'}},{11,{'Â√pC&˘]KrFTFw='}}},last={0,{'˜pB &˘ZuA‡G‰ˇOCLrÛEyL·.'}}},
artist={fam=1,jobs={{5,{'¿rJ{a}PyAA√N˘'},0,1},{5,{'–†frJ{a} AEC√Á'},0,1}},last={1,{'˛=Tp qJ ˆ Sƒ BYP $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'TRs^UydD'}},{15,{'ÂVFYÈËEN…'}}},last={0,{'˙oDQFX^FX sXÒÔÛBNO˘.'}}},
farmer={fam=1,who={''},jobs={{8,{'oœ*sC∆Cz=Z'}}},last={1,{'–£Lz=G˙DJrIKFeBAq◊+P ÒÙ'}}},
}local eb={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function J.noDad(bA)return dk[bA]and dk[bA].noDad~=nil end
function J.compose(p,d,bA)local by,dZ,aq=bA=='plain',bA=='soldier',dk[bA]or{}
if aq.fam then p.familyTier=aq.fam end
if aq.only then p.edu=aq.only elseif aq.edu or p.familyTier==3 then p.edu=B(aq.edu or 2,p.edu or 1)end
J.before,p.vet,p.noDad={},nil,nil
local O=J.before
local dJ=z.Cities()[p.home]local bO=dJ.country
local ae=p.birthY
local gv=ae*13+(p.day or 1)*31+(p.m or 7)*7+p.stats[1]*3+p.stats[4]+(b.hr or 1)%997
local g=0
local function y(r)g=g+1;return ac(gv+g*17,940+g%37,r)end
local function _(c,gs,f0)O[#O+1]={c,f(gs,f0)}end
local o=c6(p,'','–∞')local function e(ak,h)return c6(p,ak,h)end
local ex=p.familyTier or 2
local dh=ex==1 and({{''},{'«ËANÁ'},{'¡'}})[y(3)]or ex==2 and({{''},{'˘'},{''},{''}})[y(4)]or({{''},{'◊R˘B+'},{''}})[y(3)]
dh=aq.who or dh
_(ae,'–†–æ–¥–∏–ª'..e('—Å—è','–∞—Å—å')..' –≤ –≥. '..z.title(dJ)..', –≤ —Å–µ–º—å–µ '..R(dh)..'.','Born in '..z.title(dJ)..', the child of '..tostring(dh[2])..'.')local b9,b5,bw,ci=aq.orphan~=nil,false,nil,nil
local ct=0
local function ap(v)local x=R(v);if b.ru then x=x:gsub('{a}',o):gsub('{–∏–º}',e('–∏–º','–µ–π'))end;return x end
if aq.child then O[#O+1]={ae+aq.child[1],ap(aq.child[2])}end
if b9 then _(ae+7,'–†–æ–¥–∏—Ç–µ–ª–µ–π –Ω–µ —Å—Ç–∞–ª–æ. –° —Å–µ—Å—Ç—Ä–æ–π —Ä–∞–∑–≤–µ–ª–∏ –ø–æ —Ä–∞–∑–Ω—ã–º –ø—Ä–∏—é—Ç–∞–º.','The parents were gone. The sister was sent to another orphanage.')end
local bg={}for F,A in ipairs(J.world())do if aD(A,bO)and A.e>=ae and A.y<b.year then bg[#bg+1]=A end end
local function bh(A)return A.k=='war'and A.b~=nil and A.w~=bO end
local eT=false
local function eS(c)if eT then return end
eT=true
if(p.edu or 1)>=2 then _(E(c,ae+16),'–û–∫–æ–Ω—á–∏–ª'..o..' —à–∫–æ–ª—É.','Finished school.')else _(E(c,ae+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function gI(A,bd)b5=true
local x,h=B(A.y,ae+18),A.e
bw,ci=x,h
local bJ=y(5)if p.sex==2 and bJ<=2 then bJ=3 end
local an=({{' '},{''},{''},{'A+‹&N'},{''}})[bJ]
if p.sex==2 and bJ==3 then an={'=∆H'}end
if(p.edu or 1)>=3 and not aq.edu and x<=ae+22 and y(100)<=70 then
p.edu=2
_(x,'–£—á–∏–ª'..e('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..R(an)..'.','Was at college, but the war cut it short: the front, '..tostring(an[2])..'.')
else _(x,'–í–æ–π–Ω–∞: '..bo(A.a)..(A.b and' –∏ '..bo(A.b)or'')..'. –£—à'..e('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..R(an)..'.','War: '..bo(A.a)..(A.b and' and '..bo(A.b)or'')..'. Went to the front, '..tostring(an[2])..'.')end
local cV=B(1,h-x+1)aj.gainCraft(p,24,E(46,16+cV*6+(bJ==2 and 8 or 0)))
if bJ==3 then aj.gainCraft(p,12,14)elseif bJ==4 then aj.gainCraft(p,6,12);aj.gainCraft(p,19,12)elseif bJ==5 then aj.gainCraft(p,17,14)end
p.stats[2]=E(10,p.stats[2]+1)local dD=dZ and 60 or y(100)if dD<=28 then
_(E(h,x+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if by then p.health=84 end
elseif dD<=38 and by then
_(E(h,x+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..e('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');p.traits.shell=true;p.stress=26
elseif dD<=44 and by then
_(E(h,x+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');p.traits.lame=true
end
local e9=not bh(A)local dO=y(100)<=24+(bJ==2 and 14 or 0)p.vet={y=h,w=e9 and 1 or 0,m=dO and 1 or 0}if e9 then _(h,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..e('—Å—è','–∞—Å—å')..(dO and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(dO and' with a medal: people greet you first.'or': veterans are respected here.'))
else _(h,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..e('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..e('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for F,A in ipairs(bg)do
local bd=A.y-ae
local el=A.e-ae
if A.k=='war'then
local dc=p.familyTier==3
if el<16 then
local k=y(100)if dc and(k>40 or not by)then _(B(ae+1,A.y),'–í–æ–π–Ω–∞. –†–æ—è–ª—å –∑–∞–∫–æ–ª–æ—Ç–∏–ª–∏ –¥–æ—Å–∫–∞–º–∏ –∏ –≥–æ–¥ –∂–∏–ª–∏ –Ω–∞ –¥–∞—á–µ.','War. The piano was boarded up and the family spent a year in the country.')
elseif by and k<=12 and not b9 then
b9=true;_(B(ae,A.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')elseif by and k<=40 then _(B(ae,A.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');p.noDad=true;p.familyTier=B(1,p.familyTier-1)
elseif k<=70 then _(B(ae+1,A.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');p.stats[2]=E(10,p.stats[2]+1)else _(B(ae+1,A.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not b5 and el>=18 and bd<=42 and p.age>A.e-ae-1 then
eS(A.y)local k=dZ and(A.e>=b.year-3 and 1 or 75)or y(100)if aq.unfit then _(B(A.y,ae+18),'–í–æ–π–Ω–∞. –ö–æ–º–∏—Å—Å–∏—è –ø–æ—Å–º–æ—Ç—Ä–µ–ª–∞, –≤–∑–¥–æ—Ö–Ω—É–ª–∞ –∏ –Ω–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –≤–∑—è–ª–∞.','War. The medical board looked, sighed and did not send you to the front.')
elseif k<=(p.sex==2 and 38 or 62)then gI(A,bd)elseif dc and k<=88 then _(B(A.y,ae+16),'–í–æ–π–Ω—É –ø—Ä–æ–≤–µ'..e('–ª','–ª–∞')..' –≤ –æ—Ç–¥–µ–ª–µ —Å–Ω–∞–±–∂–µ–Ω–∏—è: –±—É–º–∞–≥–∏, –ø–µ—á–∞—Ç–∏ –∏ —á—É–∂–∏–µ —Å–∞–ø–æ–≥–∏.','Spent the war in the supply office: papers, stamps and other people\'s boots.');aj.gainCraft(p,11,14)
elseif dc then _(B(A.y,ae+18),'–ù–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –ø–æ–ø–∞–ª'..o..': —Å–µ–º–µ–π–Ω—ã–π –≤—Ä–∞—á –Ω–∞—à—ë–ª –ø–ª–æ—Å–∫–æ—Å—Ç–æ–ø–∏–µ —Å—Ä–∞–∑—É —Ç—Ä—ë—Ö —Å—Ç–µ–ø–µ–Ω–µ–π.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif k<=88 and aq.jobs then _(B(A.y,ae+16),'–í–æ–π–Ω–∞. –†–∞–±–æ—Ç—ã –ø—Ä–∏–±–∞–≤–∏–ª–æ—Å—å, –ª—é–¥–µ–π —É–±–∞–≤–∏–ª–æ—Å—å.','War. More work and fewer people to do it.')
elseif k<=88 then _(B(A.y,ae+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..o..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');aj.gainCraft(p,3,16);p.stress=18
else _(B(A.y,ae+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..e('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');aj.gainCraft(p,4,14)end
elseif not b5 and bd>17 then _(A.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not b5 and dc then _(B(A.y,ae+14),'–í–æ–π–Ω–∞. –£—Ä–æ–∫–∏ –ø–µ—Ä–µ–Ω–µ—Å–ª–∏ –≤ –ø–æ–¥–≤–∞–ª, –¥–∏–∫—Ç–∞–Ω—Ç—ã –ø–∏—Å–∞–ª–∏ –ø–æ–¥ —Å–∏—Ä–µ–Ω—É.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not b5 then _(B(A.y,ae+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');aj.gainCraft(p,3,8)end
elseif A.k=='flu'then
local k=y(100)if bd<=15 and by and k<=26 and not b9 then b9=true;_(B(ae+1,A.y),R(bc[A.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',R(bc[A.nm])..' took both parents. An orphanage, a bed by the window.')
elseif k<=50 and by and k>42 then _(B(ae+1,A.y),R(bc[A.nm])..': –±–æ–ª–µ–ª'..o..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',R(bc[A.nm])..': a hard illness that left weak lungs.');p.traits.lungs=true
elseif k<=75 and bd>17 then _(B(ae+1,A.y),R(bc[A.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',R(bc[A.nm])..'. Masks, empty streets, work every other day.')
elseif k<=75 then _(B(ae+1,A.y),R(bc[A.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',R(bc[A.nm])..'. Half a year without school or visitors.')elseif bd>=16 then _(A.y,R(bc[A.nm])..': –ø–æ–º–æ–≥–∞–ª'..o..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..o..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',R(bc[A.nm])..': helped in the hospital, carrying buckets and letters.');aj.gainCraft(p,12,10)end
elseif A.k=='slump'then
if bd<=16 and by and y(100)<=55 then _(B(ae+1,A.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');p.familyTier=B(1,p.familyTier-1)elseif bd>16 and ct>=1 then ct=ct+1;if ct==2 then _(A.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif bd>16 and p.familyTier==3 then ct=1;_(A.y,'–ö—Ä–∏–∑–∏—Å. –û—Ç–µ—Ü –ø—Ä–æ–¥–∞–ª '..(A.y<1920 and'–≤—Ç–æ—Ä–æ–π —ç–∫–∏–ø–∞–∂'or'–≤—Ç–æ—Ä—É—é –º–∞—à–∏–Ω—É')..' –∏ –Ω–µ–¥–µ–ª—é –Ω–∏ —Å –∫–µ–º –Ω–µ —Ä–∞–∑–≥–æ–≤–∞—Ä–∏–≤–∞–ª.','The crisis. Father sold the second '..(A.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif bd>16 then ct=1;_(A.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..e('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');aj.gainCraft(p,10,8)end
elseif A.k=='hunger'and y(100)<=70 then
if p.familyTier==3 then _(B(ae+1,A.y),'–ù–µ—É—Ä–æ–∂–∞–π. –ö –æ–±–µ–¥—É –ø–æ–¥–∞–≤–∞–ª–∏ —Å–µ—Ä—ã–π —Ö–ª–µ–± –∏ –¥–µ–ª–∞–ª–∏ –≤–∏–¥, —á—Ç–æ —Ç–∞–∫ –º–æ–¥–Ω–æ.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif p.familyTier==2 then _(B(ae+1,A.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –•–ª–µ–± —Ä–µ–∑–∞–ª–∏ –Ω–∏—Ç–∫–æ–π, —á—Ç–æ–±—ã –Ω–µ –±—ã–ª–æ –∫—Ä–æ—à–µ–∫.','A hungry year. Bread was cut with a thread to save the crumbs.')else _(B(ae+1,A.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')end
if bd<=14 and p.familyTier<3 then p.stats[1]=B(2,p.stats[1]-1);p.stats[2]=E(10,p.stats[2]+1)end
end
end
if ae+16<b.year then eS(ae+16)end
if dZ and not b5 then
bw,ci=b.year-2,b.year-1
_(b.year-2,'–ü–æ–≥—Ä–∞–Ω–∏—á–Ω–∞—è –≤–æ–π–Ω–∞. –í –≥–∞–∑–µ—Ç–∞—Ö –æ –Ω–µ–π —Ç—Ä–∏ —Å—Ç—Ä–æ–∫–∏, –≤–∞–º —Ö–≤–∞—Ç–∏–ª–æ –Ω–∞ –≤—Å—é –∂–∏–∑–Ω—å.','A border war. Three lines in the papers, enough for a lifetime.');aj.gainCraft(p,24,24)
elseif p.age>=20 and not b5 and not aq.unfit and not b9 and p.sex~=2 and y(100)<=45 then _(ae+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');aj.gainCraft(p,24,10)end
local cn=ae+((p.edu or 1)>=4 and 22 or 19)
if bw and bw<=cn and ci>=ae+17 then cn=E(b.year-1,B(cn,ci+2))end
if(p.edu or 1)>=4 then _(cn,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif p.edu==3 then _(cn,'–û–∫–æ–Ω—á–∏–ª'..o..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if b9 then
p.noKin,p.familyTier=true,1
p.edu=E(p.edu or 1,2)p.stats[2]=E(10,p.stats[2]+1)if y(100)<=45 then _(ae+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');aj.gainCraft(p,24,6);aj.gainCraft(p,3,6)end
p.cash=12+y(14)if p.housing=='relatives'then p.housing,p.homeCid='none',0 end
elseif by and p.familyTier==1 and p.cash>24 then p.cash=14+y(10)end
local c=p.edu>=3 and cn+1 or ae+16
local a0,c9={},b.year-(aq.stop or 0)for F,k in ipairs(aq.jobs or{})do a0[#a0+1]=k end
if not aq.jobs then for F,k in ipairs(fu)do if not(p.familyTier==3 and eb[k[1]])and(p.edu or 1)>=k[3]and(k[4]or 0)<=b.year-4 and not(k[5]==1 and p.sex==2 and ae<1935)then a0[#a0+1]=k end end end
if p.edu>=3 and not aq.jobs then for eB=#a0,1,-1 do if a0[eB][3]<2 and y(3)~=1 then table.remove(a0,eB)end end end
local f7=c
while c<c9-1 and#a0>0 and#O<15 do
if bw and c>=bw and c<=ci then c=ci+1;if c>=c9-1 then break end end
local cp=aq.jobs and 1 or y(#a0);for F=1,6 do if not aq.jobs and(a0[cp][4]or 0)>c then cp=cp%#a0+1 end end
local k=table.remove(a0,cp);if not aq.jobs and(k[4]or 0)>c then break end
local r=E(c9-c,(c==f7 and 1 or 2)+y(p.edu>=3 and 11 or 8))if aq.jobs and#a0==0 then r=c9-c end
local ep=bw and c<bw and c+r>bw
if ep then r=bw-c;if aq.jobs and#a0==0 then a0[1]=k end end
local az=ad(P(r*4+y(7)-B(0,b.year-c-r)*0.5),4,62)aj.gainCraft(p,k[1],az)
local aT=not aq.jobs and not ep and c+r<b.year-1
local di=aT and({{'‰=OCqÊ“.'},{'–• Np~Ã.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..e('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},eb[k[1]]and{'–òD«@MNOME‘.'}or{'ıK+ =EA’ w.'}})[y(5)]or nil
local cV=r==1 and f('')or b.years(r)if aq.jobs and k[4]then O[#O+1]={c,ap(k[2])..', '..cV..'.'}else _(c,'–†–∞–±–æ—Ç–∞–ª'..o..' '..ap(k[2])..', '..cV..'.'..(di and' '..R(di)or''),'Worked '..tostring(k[2][2])..', '..cV..'.'..(di and' '..tostring(di[2])or''))end
p.lastCraft=not aT and k[1]or p.lastCraft
c=c+r+(y(3)==1 and 1 or 0)end
p.weeksExp=B(p.weeksExp or 0,E(10,B(0,p.age-18)))if aq.last then O[#O+1]={B(ae+17,b.year-aq.last[1]),ap(aq.last[2])}end
if p.startCid~=p.home and bA~='refugee'and bA~='exile'then _(b.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..z.title(z.Cities()[d])..'.','Moved to '..z.title(z.Cities()[d])..'.')end
local ds={};for t,A in ipairs(O)do ds[A]=t end
table.sort(O,function(q,s)if q[1]==s[1]then return ds[q]<ds[s]end;return q[1]<s[1]end)for t=2,#O do if O[t][1]==ae and O[t][2]:find(f('–†'),1,true)then table.insert(O,1,table.remove(O,t))end end
J.add(f('¯JEj‡⁄Rd*O]')..z.title(z.Cities()[d])..'.',true)end
function J.hero(p)local v=p and p.vet;return v and v.w==1 and(v.m==1 and 14 or 8)or 0 end
function J.vetText(p)local v=p and p.vet
if not v then return nil end
return v.w==1 and(v.m==1 and f('–ìHPÕF=J')or f('ıVLÒFK=TR'))or f('ıVLÒuHNdPÕ')end
function J.add(aG,dv)J.life[#J.life+1]={N(),b.year,aG,dv and 1 or nil}
if#J.life>60 then for t=2,#J.life do if not J.life[t][4]then table.remove(J.life,t);return end end;table.remove(J.life,2)end
b.dirty=true
end
function J.standing(...)return(m.F[5011]or m.cold(5011,function()return f,J,dp,b,z end))(...)end
local function gA()local p=b.person
local bK,az=0,0
for F,h in ipairs(b.Biz and b.Biz.firms or{})do if not h.illegal then bK=bK+1;az=B(az,not b.Biz.retail(h)and(h.level or 1)or 0)end end
local b0=b.Family
local eE=0
for n,v in pairs(p.crafts or{})do if v>=75 then eE=n end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=bK,l=az,h=#aw.allProps(),e=p.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=b0 and b0.p and b0.p.st or 0,k=b0 and#b0.kids or 0,n=b0 and#b0.kin or 0,r=p.cash>=2000 and 1 or 0,w=eE,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function gK(p)local x,i=gA(),J.seen
local cA=b.Family
if i.m then
if x.m~=i.m then
if x.m>0 then J.add(f('–ò'..c6(p,'','–∞')..' —ç . ')..z.title(z.Cities()[x.m])..'.',true);Z.push('fate_mayor',{c=x.m})else J.add(f('–ë„C≈—ç G')..z.title(z.Cities()[i.m])..'.',true)end
end
if x.f>i.f and not i.f1 then x.f1=1;J.add(f('˜œ¡zR]DJ')..(b.ru and c6(p,'','–∞')or'')..f('u=hOQRs.'),true);Z.push('fate_firm',{c=z.S(b.hero)})elseif x.f>i.f then J.add(f('–ïˇ¡ XÿRFŒ]')..x.f..'.')end
if x.f==0 and i.f>0 then J.add(f('¿Ÿ=CREqÊ€.'),true)end
if x.l>=3 and(i.l or 0)<3 and not i.l3 then x.l3=1;J.add(f('‰XPHzE¡ ˘U.'),true);Z.push('fate_plant',{c=z.S(b.hero)})end
if x.h>i.h then J.add(x.h==1 and f('˛@Eœ¡ ~¡.')or f('¯=‡ADJE„]')..x.h..'.',x.h==1)end
if x.e>i.e then J.add(x.e==4 and f('¿Y@zZ OÍTV.')or x.e==3 and f('˙√@ Y=.')or f('¿Y@ „Õ*Q∆Q.'),true)end
if x.j>i.j then J.add(f('¿hUp‹ˆ]')..(b.Prison.kind=='death'and f('L+[Î')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif x.j<i.j then J.freed=N();J.add(f('˜UBowXÙ'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then Z.push('fate_free',{c=z.S(b.hero)})end end
if x.s>i.s and cA.p then J.add(x.s==3 and f('˜: ')..cA.p.n..'.'or x.s==2 and f('–ñ¡C∆]')..cA.p.n..'.'or f('–†: ')..cA.p.n..'.',x.s==3)elseif x.s<i.s then J.add(f('ı^UBX RUPzZÙ'),true)end
if x.k>i.k then J.add(f('–†X~[¡d]')..cA.kids[x.k].n..'.',true)end
if x.n<i.n then J.add(f('¯CDJE“√ERUS.'),true)end
if x.r>i.r and not i.r1 then x.r1=1;J.add(f('¿L÷C$2000WB«S.'),true);Z.push('fate_rich',{c=z.S(b.hero)})end
if x.w>0 and i.w==0 then J.add(f('–úDL^œŒER]')..aj.craftName(x.w)..'.',true)end
if x.v>i.v and not i.v1 then x.v1=1;J.add(f('ıS[YdD]')..(b.Jobs.current.posTitle or'')..'.',true)end
if x.u>i.u then J.add(f('¿UOCÂO]')..b.Under.rankTitle()..'.',true)end
end
for F,g in ipairs({'f1','l3','r1','v1'})do x[g]=x[g]or i[g]end
J.seen=x
end
Z.later('fate_mayor fate_firm fate_plant fate_free fate_rich draft',106,function()return J,Z,b end)function J.serve(...)return(m.F[5012]or m.cold(5012,function()return aj,f,J,b,z,ad,ab,B end))(...)end
function J.warStart(bf)local n=bf.co
local r=#z.Countries()bf.foe=r>1 and(n+ab(r-1)-1)%r+1 or nil
bf.y0=b.year
end
function J.warEnd(bf)local cz=ab(100)<=55+(bf.tilt or 0)local A={k='war',y=bf.y0 or b.year,e=b.year,a=bf.co,b=bf.foe,w=(cz or not bf.foe)and bf.co or bf.foe,why=1+(bf.y0 or 0)%#dr}
J.own[#J.own+1]=A
local p=b.person
if p and p.vet and p.vet.live then
p.vet.live=nil;p.vet.w=cz and 1 or 0
J.add(cz and f('ıo÷N+:P eCfPDˆMSÌH.')or f('ıo”N+G˙W*DNˆÃWCUpT.'),true)
if cz and z.S(b.hero)then b.Politics.addFame(z.S(b.hero),p.vet.m==1 and 25 or 14)end
end
b.log(f('–ú'),J.eventText(A)..'.')end
local function fQ()local p=b.person
b.header(f('˜'),J.standing())b.tabs({f('–ú '),f('˝ '),f('–òDh[N')})
local aC={}if b.filter==1 then for t=#J.life,1,-1 do local A=J.life[t];aC[#aC+1]={A[2],A[3],A[4]}end
elseif b.filter==2 then for F,A in ipairs(J.before)do aC[#aC+1]={A[1],A[2]}end
else
for F,ge in ipairs({J.world(),J.own})do for F,A in ipairs(ge)do aC[#aC+1]={gB(A),J.eventText(A)..'.',aD(A,z.C(b.hero))and A.k~='slump'and A.k~='flu'and 1 or nil}end end
table.sort(aC,function(q,s)return tostring(q[1])>tostring(s[1])end)end
if#aC==0 then b.wrap(b.filter==2 and f('˙ —çZ HCDÊCA≈NOr.')or f('¿ .'),216,444,26)end
local dR=N()==0 and dp.pending
local q,s=b.pager(dR and 640 or 716,#aC,dR and 6 or 7)if dR then b.btn(8,700,464,64,f('˝J]L÷*@'),b.go('story'))end
for g=q,s do
local c,A=208+(g-q)*71,aC[g]local aQ=#tostring(A[1])>4
b.bold(16,c+2,tostring(A[1]),aQ and 96 or 56,aQ and 17 or 20)b.ink(aQ and 116 or 78,c+2,A[3]and 6 or 2,60)local a=aQ and 130 or 94
b.wrapAt(A[2],a,c,470-a,21,3)end
b.bottom(b.go('hero'))end
local function a_()J.own,J.before,J.life,J.seen,J.ruin,J.freed={},{},{},{},nil,nil end
m.reg('past',{reset=a_,city_mod=gu,day_step=function(p)if p.alive then gK(p)end end,extra=function()return{w=J.own,b=J.before,l=J.life,s=J.seen,r=J.ruin,f=J.freed,v=b.person and b.person.vet}end,setExtra=function(a)a_()
J.own,J.before,J.life,J.seen,J.ruin,J.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if J.ruin and#z.Cities()>0 then W.refresh()end
end,screens={life=fQ},})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local z,bP,aj,Z,bI=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local G={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=G
local function N()return b.elapsed or 0 end
function b.jailed()return(bI.prisonDays or 0)>0 end
local fb={{'quiet',{'˜ '},{'Li-4Pz@FNoU„+'}},
{'work',{'–†&»Â˘'},{'$1  ,  +,  '}},{'books',{'–ë'},{'NEA+ËNDFLi-3Pz@'}},
{'gym',{'˝p‹h'},{'~BAOCNÃFe'}},{'gang',{'˝LQ[QÕ'},{' +,  -,  '}},
{'dig',{'–ì&UﬂKŒ'},{' ¡,   :  +10%'}},}Z.ext.resp=function(F,v)G.resp=ad(G.resp+v,0,100);return f('–£ ')..(v>0 and'+'or'')..v..'.'end
Z.ext.guard=function(F,v)G.guard=ad(G.guard+v,0,100);return f('˙ ')..(v>0 and'+'or'')..v..'.'end
Z.ext.days=function(F,v)if not b.jailed()then return end;bI.prisonDays=B(1,bI.prisonDays+v);return(v>0 and f('˜ +')or f('˜ '))..v..f(' .')end
local function f2(p,q,dG,fD)local aZ=ab(100)<=30+p.stats[1]*4+aj.craftLevel(p,24)/2
return Z.fx(p,aZ and dG or fD,q)..(aZ and f(' ı .')or f(' ıE„d.'))end
Z.later('jail_first:jail jail_bread:jail jail_letter:jail jail_shiv:jail jail_chess:jail jail_card:jail jail_riot:jail jail_teach:jail jail_deal:jail jail_back:jail jail_rat:jail jail_tooth:jail jail_choir:jail jail_wall:jail jail_cook:jail jail_tailor:jail jail_snow:jail jail_judge:jail jail_boots:jail jail_doctor:jail jail_paint:jail jail_bird:jail',107,function()return f,G,Z,b,ab,f2,E end)local dq={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function G.has(d)local l=z.Cities()[d]return l and not l.ghost and(z.Countries()[l.country].cap==d or l.class>=3 and b.roll(d,611,3)==1)or false
end
function G.town(d)if not d or G.has(d)then return d end
local a,c=z.xy(z.cityHex(d));local a7,dt
for g,l in ipairs(z.Cities())do if l.country==z.Cities()[d].country and G.has(g)then local q,s=z.xy(z.cityHex(g));local K=(q-a)^2+(s-c)^2;if not dt or K<dt then a7,dt=g,K end end end
return a7 or d
end
function G.enter(...)return(m.F[5013]or m.cold(5013,function()return bP,f,G,Z,b,z,ab,H,B,E,N end))(...)end
function G.parole(...)return(m.F[5014]or m.cold(5014,function()return m,bI,aj,f,G,b,ad,ab,H,N end))(...)end
function G.late(r)return B(r,H(E(G.total,9000)/10))end
function G.escape()return m.tx(function()G.e=b.Escape.new();b.screen='escape';return true end)end
function G.escaped(...)return(m.F[5015]or m.cold(5015,function()return m,bI,f,G,b,z,H,B,E end))(...)end
local function a2(p)if not b.jailed()then
if G.from and G.total>0 then local r=8;p.cash=p.cash+r;b.err=f('ı^wXÕÔP eC')..z.title(z.city(b.hero))..f('FoezZPÛ$8.');b.log(f('–¢ˆ'),b.err);G.from=nil end
return
end
G.served=G.served+1
local q=G.act
local function cu(r)p.stress=ad((p.stress or 0)+r,0,100)end
if q=='quiet'then cu(-4);if G.served%3==0 then G.guard=E(100,G.guard+1)end
elseif q=='work'then p.cash=p.cash+1;cu(-1);G.guard=E(100,G.guard+1);if G.served%4==0 then aj.gainCraft(p,3,1)end
elseif q=='books'then cu(-3);if G.served%3==0 then aj.gainCraft(p,G.served%2==0 and 14 or 13,1)end
elseif q=='gym'then cu(-2);aj.heal(p,1);if G.served%4==0 then aj.gainCraft(p,24,1)end;b.Odds.grow(1,3)elseif q=='gang'then
G.resp=E(100,G.resp+1);if G.served%2==0 then G.guard=B(0,G.guard-1)end
if G.served%5==0 then aj.gainCraft(p,24,1)end
elseif q=='dig'then
G.dig=E(100,G.dig+4+H(p.stats[1]/4));cu(1)if ab(100)<=(G.guard<35 and 5 or 3)then
local aa=G.late(20);bI.prisonDays=bI.prisonDays+aa;G.total=G.total+aa;G.dig,G.guard,G.act=0,B(0,G.guard-25),'quiet'
b.log(f('–¢ˆ'),f('–õ . ˜ +')..b.Code.span(aa)..'.')end
end
if G.resp<12 and ab(12)==1 then p.health=B(8,p.health-6);cu(6);b.log(f('–¢ˆ'),f('¯ˆ &wÛXEAKÀ.'))end
if N()>=G.next and bI.prisonDays>2 and not Z.q[1]then
G.told=G.told or{}local aT={};for t,k in ipairs(dq)do if not G.told[t]then aT[#aT+1]=t end end
if#aT==0 then G.told={};for t=1,#dq do aT[t]=t end end
local t=aT[ab(#aT)];local g=dq[t]
if Z.push(g,{})then G.told[t]=1;G.last=g;G.next=N()+7+ab(6)+H(E(G.total,9000)/60)end
end
end
local function fL(...)return(m.F[5016]or m.cold(5016,function()return fb,m,bI,f,G,R,b,z,E end))(...)end
local function a_()G.from,G.e=nil,nil;G.act,G.resp,G.guard,G.dig,G.total,G.served,G.terms,G.asked,G.next,G.last='quiet',15,50,0,0,0,0,-99,0,nil end
m.reg('prison',{reset=a_,day_step=a2,extra=function()return{a=G.act,r=G.resp,g=G.guard,d=G.dig,t=G.total,s=G.served,n=G.terms,k=G.asked,x=G.next,l=G.last,f=G.from,e=G.e}end,setExtra=function(a)a_();G.from,G.e=a.f,a.e;G.act,G.resp,G.guard,G.dig,G.total,G.served,G.terms,G.asked,G.next,G.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=fL},})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,bP,aj,Z,Y=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Politics
local ab=Z.dice
local function R(v)return f(v[1],v[2])end
local function N()return b.elapsed or 0 end
local D={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}b.Mayor=D
local cC={{'care',{'–ë˘'},0.24,{3,22},3,'care'},{'edu',{'–®  '},0.20,{1,2},2,nil},
{'safe',{'¿Y˘FKÕ'},0.18,{4,11},2,'safe'},{'clean',{'ıXBApS'},0.16,{16,17,18},2,'clean'},{'road',{'˝'},0.10,nil,1,'road'},{'social',{'¿Ÿw[Ahˆ'},0.12,{23},3,nil},
}D.LINES=cC
function D.level(d,X)local s=D.budget[d];return s and s[X]or 100 end
local function dC(l,ay)if not ay[4]or ay[1]=='social'then return true end
for F,g in ipairs(ay[4])do local e=l.services[g];if e and e.count>0 then return true end end
return false
end
function D.cost(d,ay,az)local l=z.Cities()[d]if not dC(l,ay)then return 0 end
local aL,r=0,0
for F,g in ipairs(ay[4]or{})do if l.services[g]then r=r+1;aL=aL+b.Works.loss(d,g)end end
return P(Y.base(d)*0.92*ay[3]*(az or D.level(d,ay[1]))/100*(r>0 and 1-0.8*aL/r or 1))
end
function D.spending(d)local r=0;for F,ay in ipairs(cC)do r=r+D.cost(d,ay)end;return r+(D.debt>0 and Y.mayorCid==d and D.debtWk or 0)end
function D.change(d,X,K)if Y.mayorCid~=d then return false end
local cy=D.level(d,X)local az=ad(cy+K,0,150)
if az==cy then return false end
return m.tx(function()D.budget[d]=D.budget[d]or{}D.budget[d][X]=az~=100 and az or nil
if K<0 then Y.changeApproval(d,-2)end
W.refresh();b.Town.touch()if az==0 then b.log(f('–ú—ç'),f('–§+H…OC‡ÒU@]')..X..'.')end
return true
end)end
function D.mood(d)local r,l=0,z.Cities()[d]for F,ay in ipairs(cC)do
if dC(l,ay)then r=r+ay[5]*(D.level(d,ay[1])-100)/100
elseif ay[1]=='care'or ay[1]=='edu'then r=r-0.5 end
end
return r+b.Works.mood(d)end
local function dx(l,K)
local s=D.budget[l.id or 0]if not s or l.ghost then return end
for F,ay in ipairs(cC)do
local az=s[ay[1]]if az then
local h=ay[6]if h then K[h]=ad((K[h]or 5)+P((az-100)/25*(h=='care'and 0.9 or 0.7)),0,10)end
if az<50 and ay[4]then for F,g in ipairs(ay[4])do local e=l.services[g];if e then W.setOpen(l,g,az==0 and 0 or math.ceil(e.open/2))end end end
end
end
end
function D.deposit(d)return 50+(z.Cities()[d].class or 1)*35 end
function D.checks(...)return(m.F[5017]or m.cold(5017,function()return f,D,Y,b,N end))(...)end
function D.nominate(...)return(m.F[5018]or m.cold(5018,function()return m,W,f,D,Y,b,z,N end))(...)end
Z.ext.appr=function(F,v)local n=Y.mayorCid;if n>0 then Y.changeApproval(n,v);return f('˙ ')..(v>0 and'+'or'')..v..'%.'end end
Z.ext.treas=function(F,v)local n=Y.mayorCid;if n>0 then Y.ensureCityGov(n);v=Y.big(n,v);Y.treasury[n]=Y.treasury[n]+v;return f('˛ ')..(v>0 and'+'or'')..b.dollars(v)..'.'end end
Z.ext.kick=function(p,v)local r=Y.big(B(1,Y.mayorCid),v);p.cash=p.cash+r;D.took=D.took+r;return f('ı ')..b.dollars(r)..'.'end
Z.ext.susp=function(F,v)D.susp=ad(D.susp+v,0,100);return v>0 and f('˙ —ç  .')or nil end
Z.ext.votes=function(F,v)if D.camp then D.camp.pts=D.camp.pts+v;return f('–ì ')..(v>0 and'+'or'')..v..'.'end end
Z.later('debate m_bribe m_nurse m_smoke m_dogs m_press m_evict m_party',108,function()return f,D,Z,b,ab end)local c_={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function D.fall(eF)D.camp=nil
if Y.mayorCid<=0 then return end
Y.mayorCid=0;Y.lastRunDay=N()b.person.jobTitle=nil
Y.lastActionMsg=eF
D.susp,D.took,D.terms,D.debt,D.debtWk=0,0,0,0,nil
b.log(f('˙'),eF)end
function D.onCase(er,fK)if D.camp then
D.camp=nil
b.log(f('ı'),f('ıf^ÚPeÂ-BYUdER.'))end
local d=Y.mayorCid
if d<=0 then return end
Y.changeApproval(d,-25)b.log(f('˜'),f('–ìV:WB—çBqRARF')..b.lower(er)..f('G˙wOC-25%.'))if fK>=21 or Y.approval[d]<35 then D.fall(f('˜U Pf^zYdDAEﬁ]')..b.lower(er)..'.')end
end
function D.reelect(p,d)local F,F,fB=Y.ensureCityGov(d)local aL=ad(P(fB*0.82+8-D.susp/4)+ab(9)-5,5,92)D.terms=D.terms+1
if D.terms>=3 then D.fall(f('–¢AHËKq]Eq√ƒ „CRG–ìe ◊XhMf.'));return end
if aL>=51 then
Y.termWeeksLeft=52
b.log(f('ı'),f('ıfuLJ]')..aL..'%.')if b.Past then b.Past.add(f('¿LNOC—çH]')..aL..'%.')end
else D.fall(f('˜HÌ√@F÷pi”NÕ]')..aL..'%.')end
end
local function a2(p,ao)local n=D.camp
if not n then return end
if N()>=n.deb and not n.done and z.S(b.hero)==n.cid then n.done=1;Z.push('debate',{c=n.cid})end
if N()>=n.day then
D.camp=nil
Y.campPts=n.pts
if z.S(b.hero)~=n.cid then Y.lastActionMsg=f('ıfWCÓEÂeCz@I÷e:PfWCJ.');b.log(f('ı'),Y.lastActionMsg)
else Y.runForMayor(n.cid,true)end
Y.campPts=nil
if ao then ao.stopReason=Y.lastActionMsg end
end
end
function D.week(...)return(m.F[5019]or m.cold(5019,function()return f,D,c_,Y,Z,b,z,ab,H,B,E,N end))(...)end
local function fR(...)return(m.F[5020]or m.cold(5020,function()return m,aj,f,cC,D,Y,R,b,z,ab,dC,H,B,E,N end))(...)end
local function a_()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last,D.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
m.reg('mayor',{reset=a_,day_step=a2,city_mod=dx,extra=function()return{b=D.budget,c=D.camp,s=D.susp,t=D.took,n=D.terms,x=D.next,m=D.meet,g=D.grant,d=D.debt,a=D.away,l=D.last,p=D.debtWk}end,setExtra=function(a)a_()D.budget,D.camp,D.susp,D.took,D.terms,D.next,D.meet,D.grant,D.debt,D.away,D.last=a.b or{},a.c,a.s or 0,a.t or 0,a.n or 0,a.x or 0,a.m or-99,a.g or-99,a.d or 0,a.a or 0,a.l
D.debtWk=a.p
if next(D.budget)and#z.Cities()>0 then W.refresh()end
end,deal_cards=function(be)if D.camp then be[#be+1]={f('ıpi—çBL’ ')..B(0,D.camp.day-N())..f('zG›Bf ')..Y.pollSupport(D.camp.cid)..'%',b.go('politics')}end
end,screens={mayor_office=fR},})
end
do
local b=m.V
local H,E,B,P,ad=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,ac=b.L,b.roll
local z,W,aw,w,a6,Y,D,al,Z=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function R(v)return f(v[1],v[2])end
local function N()return b.elapsed or 0 end
local ab=Z.dice
local j={}b.Power=j
local function a_()j.st,j.dirt,j.honor,j.next,j.know,j.fell,j.no,j.app,j.perm,j.deny,j.trail,j.deal,j.pick,j.ch,j.sack,j.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a_()function j.epoch(d)return d and j.fell[d]or 0 end
function j.law(d)return ac(z.Cities()[d].country or 1,971,10)end
function j.takes(d)local l=z.Cities()[d]if not l or l.ghost or Y.mayorCid==d then return false end
local cJ,ba=j.law(d),l.d and l.d.safe or 5
if cJ>=8 or ba>=9 then return false end
return ac(d*61+j.epoch(d),972,60)+(8-cJ)*5+(8-ba)*3>=44
end
local fi={{''},{' '},{''}}function j.lawWord(d)local r=j.law(d);return R(fi[r<=3 and 1 or r<=7 and 2 or 3])end
local function eR(d,dv)local r=5+j.law(d)*3+(z.Cities()[d].d.safe or 5);return ad(dv and H(r/2)or r,3,45)end
j.risk=eR
local function go(d,t)local b8=a6.razeMan(w.plan(d)[t])return P((z.Cities()[d].class or 1)*18+b8*2*a6.wage(d)*0.35+a6.anger(d,t)*7)
end
function j.price(d,k)local l=z.Cities()[d]local n=l.class or 1
local r=k.k=='chief'and 30+n*25 or k.k=='roof'and 40+n*40 or k.k=='plot'and go(d,k.i)or k.k=='case'and P(b.EduLaw.legalCase.fine*0.8+E(b.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(l.class or 1)*30)*(k.f==4 and 2 or 1)+B(0,60-j.chance(d,k.f,k.b,k.d))*2
return B(20,P(r/5)*5)end
function j.take(...)return(m.F[5021]or m.cold(5021,function()return W,w,a6 end))(...)end
function j.forSale(i)return i.t=='obj'and W.private(i.k)end
function j.unseat(d)j.fell[d]=(j.fell[d]or 0)+1;j.no[d]=nil;if j.app and j.app.c==d then j.app=nil end end
function j.canAsk(d,t)local i=w.plan(d)[t]
if Y.mayorCid==d then return false end
return i.t=='obj'and not(i.k>=5 and i.k<=8 or i.k==14)or i.t=='park'or i.t=='church'or i.t=='own'and i.o.k=='m'and not i.o.w
end
function j.buyPrice(d,t)local i=w.plan(d)[t]local l=z.Cities()[d]local bo=w.land(d,t)*1.3
local e,bQ=w.grade(d,i.k,i.u)local fF=(i.k==13 and al.FORMATS[5][4]or i.k==21 and 160000 or al.FORMATS[2][4])*(bQ and 0.6 or 0.6+e*0.05)return P((bo+fF)/5)*5
end
function j.buy(d,t)local i,p=w.plan(d)[t],b.person
if not j.forSale(i)then return false,f('–≠tﬁOC≈”ﬁ¡Ã.')end
local r=j.buyPrice(d,t)if p.cash<r then return false,f('¯CQ ')..b.dollars(r-p.cash)..'.'end
return m.tx(function()p.cash=p.cash-r
b.log(f('–ó'),f('ıÀ@E∆C DZ]')..W.placeName(i.k)..', '..b.dollars(r)..'.')
return j.take(d,t,r)end)end
function j.shut(...)return(m.F[5022]or m.cold(5022,function()return m,al,w,b,z,a6,B,P end))(...)end
local function dH(r)return r<=50 and 1 or r<=80 and 1.8 or 4 end
function j.chiefEra(d)return H((b.year+ac(d,975,4))/4)*100+j.epoch(d)*10+(j.sack[d]or 0)%10 end
function j.chief(d)return W.mayor({originId=d*23+j.chiefEra(d)%9973})end
function j.chiefTakes(d)local l=z.Cities()[d]if not l or l.ghost then return false end
local cJ,ba=j.law(d),l.d and l.d.safe or 5
if cJ>=9 or ba>=10 then return false end
return ac(d*67+j.chiefEra(d),976,60)+(8-cJ)*4+(8-ba)*3>=36
end
function j.knownChief(d)local n=j.ch[d];if n and n.e==j.chiefEra(d)and n.k then return n.k==1 end end
function j.chiefFee(d)return P((4+(z.Cities()[d].class or 1)*4)*dH(ac(d*71+j.chiefEra(d),977,100)))end
function j.paid(d)return b.Street and b.Street.get().cop[d]and true or false end
function j.roofed(d)local y=j.roof[d];if y and y.e==j.epoch(d)and y.t>N()then return y.t-N()end end
local function bL(k)return k.k=='chief'end
local function e2(d,k)if bL(k)then return j.chiefTakes(d)end;return j.takes(d)end
local function c8(d,k)if bL(k)then return j.knownChief(d)end;return j.known(d)end
local function eC(d,k,v)
if bL(k)then j.ch[d]={e=j.chiefEra(d),k=v,no=j.ch[d]and j.ch[d].no}else j.know[d]={j.epoch(d),v}end
end
local function eW(d,k)if bL(k)then return j.chief(d)end;return W.mayor(z.Cities()[d])end
local function cF(d,k)if bL(k)then local n=j.ch[d];return n and n.e==j.chiefEra(d)and n.no or-999 end;return j.no[d]or-999 end
local function gx(d,k)if bL(k)then local n=j.ch[d]or{};j.ch[d]={e=j.chiefEra(d),k=n.e==j.chiefEra(d)and n.k or nil,no=N()}else j.no[d]=N()end
end
function j.need(d,k)local e=bL(k)and dH(ac(d*71+j.chiefEra(d),977,100))or dH(ac(d*59+j.epoch(d),974,100))
return B(20,P(j.price(d,k)*e/5)*5)end
local function f6(d,k,r)return ad(P(eR(d)*j.need(d,k)/B(1,r)),3,45)end
function j.offer(...)return(m.F[5023]or m.cold(5023,function()return m,f,j,Y,b,z,ab,cF,f6,bL,eC,B,E,N,P,eW,gx,e2 end))(...)end
function j.ask(d,k)local p=b.person
if p.cash<5 then return false,f('¯Ïÿ$5WBˇOÙ')end
if not b.Week.spend(120)then return false,b.err end
return m.tx(function()p.cash=p.cash-5
eC(d,k or{},e2(d,k or{})and 1 or 0)
return true
end)end
function j.known(d)local g=j.know[d];if g and g[1]==j.epoch(d)then return g[2]==1 end end
function j.go(k)j.deal=k;j.msg=nil;b.screen='bribe'end
local function fM(...)return(m.F[5024]or m.cold(5024,function()return m,f,j,Y,w,b,z,ad,bL,c8,B,eW end))(...)end
local fq={3,1,1,1,2}function j.key(d,h,s)return d..':'..h..':'..s end
function j.needs(h)return h==3 or h==4 or h==5 end
function j.title(h,s)return b.lower(f(al.FORMATS[h][2],al.FORMATS[h][3]))..', '..b.lower(al.branchName(s))end
function j.granted(d,h,s)local a=j.perm[j.key(d,h,s)];return a and a.t>N()and a or nil end
function j.chance(...)return(m.F[5025]or m.cold(5025,function()return Y,fq,w,b,z,ad,B,E,P end))(...)end
function j.fee(d)return 8+(z.Cities()[d].class or 1)*8 end
function j.filterCost(h)return P(al.FORMATS[h][4]*0.22)end
function j.file(...)return(m.F[5026]or m.cold(5026,function()return m,f,j,b,ab,N end))(...)end
function j.answer(...)return(m.F[5027]or m.cold(5027,function()return f,j,b,ab,N end))(...)end
function j.sign(d,h,s,K)
local n=j.chance(d,h,s,K)return m.tx(function()j.perm[j.key(d,h,s)]={t=N()+180,d=K}local r=4+H(B(0,70-n)/6)Y.changeApproval(d,-r);D.susp=E(100,D.susp+12)b.err=f('¿XrdG–ìe —çtjV~]XwOC-')..r..'%.'
return true
end)end
function j.settle(h,a)local l=z.Cities()[h.cid]local K=ad(a and a.d or 1,1,w.districts(l))local bp=w.plan(h.cid)local x=ac(h.cid*7+h.id,973,36)for F,cT in ipairs({'free','field','wood','ruin','house'})do
for M=0,35 do
local t=(K-1)*36+(x+M-1)%36+1
if bp[t].t==cT then w.own[h.cid]=w.own[h.cid]or{};w.own[h.cid][t]={k='firm',f=h.id};w.touch();return t end
end
end
end
function j.open(...)return(m.F[5028]or m.cold(5028,function()return al,f,j,b end))(...)end
local function fT(...)return(m.F[5029]or m.cold(5029,function()return m,al,f,j,Y,w,b,z,ad,H,B,E,N end))(...)end
function j.clerk()local M=b.Jobs and b.Jobs.current;return M and M.craftId==16 and M or nil end
function j.office()return Y.mayorCid>0 and'mayor'or j.clerk()and'clerk'or nil end
function j.dirty()return j.st=='take'end
local function ek(v)if Y.mayorCid>0 then D.susp=ad(D.susp+v,0,100)else j.dirt=ad(j.dirt+v,0,100)end end
Z.ext.dirt=function(F,v)ek(v);return v>0 and f('˙ —ç  .')or nil end
Z.ext.honor=function(F,v)j.honor=j.honor+v end
Z.ext.pay=function(F,v)local M=j.clerk();if M then M.weeklyPay=P(M.weeklyPay*(1+v/100));return f('–ñ +')..v..'%.'end end
Z.later('g_permit g_land g_nephew g_folder g_black g_pie',109,function()return f,j,Y,Z,b,z,ek,ab end)local c_={'g_permit','g_land','g_nephew','g_folder'}function j.ousted(d)j.fell[d]=j.epoch(d)+1
b.log(f('˜'),f('–ú—çBÚB⁄Á]')..z.title(z.Cities()[d])..f('G¯U*—ç]')..W.mayor(z.Cities()[d])..'.')
end
local ei={{'honest',{'–ß'},{'¯ApUFA√ÍUG–†P Ay˘BhËA∆dDF—ç« ND¡MXwOFDÊC=iqÓ…ˆÃ.'}},
{'mid',{'˛‘TÃ'},{'˜jA≈”TFÿVCS*NuE∆.'}},{'take',{'–ë'},{'˛ˆW=RˆWyM@FÿND¡MhÌFBA„OG–ú—ç  &⁄IADdCﬁOÙ'}},
}function j.income(d)local n,M=z.Cities()[d].class or 1,j.clerk();return Y.mayorCid==d and 20+n*15 or 4+n*3+(M and M.tier or 1)*4 end
local function fV(...)return(m.F[5030]or m.cold(5030,function()return m,f,D,j,Y,ei,R,b,B end))(...)end
local function bX(p,ao)local function de(x)if ao and not ao.stopReason then ao.stopReason=x end end
for g=#j.trail,1,-1 do
local s=j.trail[g]s.w=s.w-1
if ab(1000)<=s.r*10/12 then
table.remove(j.trail,g)if s.h then j.sack[s.c]=(j.sack[s.c]or 0)+1;b.Street.get().cop[s.c]=nil;b.log(f('˜'),f('¯JOËK“˘AÚB⁄Á]')..z.title(z.Cities()[s.c])..'.')
elseif Y.mayorCid~=s.c then j.ousted(s.c)end
b.EduLaw.openCase(s.c,f('˝ '),s.s,20,7)de(s.h and f('ı⁄Ë◊:WJOËK“˘A“Ff ¡M.')or f('ı⁄Ë◊]—çB“Ff ¡M.'))
elseif s.w<=0 then table.remove(j.trail,g)end
end
local dy=b.Street.get().cop
for n,A in pairs(dy)do
local eI=j.chiefEra(n)if A==true then dy[n]=eI elseif A~=eI then dy[n]=nil;b.log(f('¿˘'),z.title(z.Cities()[n])..f(':WUWJO‘“˘F')..j.chief(n)..f('G˙ DÊ √Í· ÈWC+V.'))end
end
for n,y in pairs(j.roof)do if y.t<=N()or y.e~=j.epoch(n)then j.roof[n]=nil end end
for g,a in pairs(j.perm)do if a.t<=N()then j.perm[g]=nil end end
for g,K in pairs(j.deny)do if K<=N()then j.deny[g]=nil end end
local i=j.office()if not i then j.dirt=B(0,j.dirt-1);j.honor=0;return end
local d=i=='mayor'and Y.mayorCid or j.clerk().cid
local gD=0.5+j.law(d)/10
if j.st=='take'then
local r=j.income(d)p.cash=p.cash+r;if ao then ao.earned=(ao.earned or 0)+r end
j.honor=0
if i=='mayor'then D.susp,D.took=E(100,D.susp+3),D.took+r else j.dirt=E(100,j.dirt+3)end
elseif j.st=='honest'then
j.honor=j.honor+1
if i=='mayor'then D.susp=B(0,D.susp-1);if j.honor%2==0 then Y.changeApproval(d,1)end
else
j.dirt=B(0,j.dirt-2)if j.honor>=12 then
j.honor=0;local M=j.clerk();M.weeklyPay=P(M.weeklyPay*1.06);Y.addFame(d,4)
b.log(f('˜'),f('–óB∆ƒˆ^Ïuh~AJUÒ]')..b.dollars(M.weeklyPay)..f('PW=Rˆ.'))end
end
else j.dirt=B(0,j.dirt-1)end
if i=='clerk'and j.dirt>8 and ab(1000)<=j.dirt*2.2*gD then
b.EduLaw.openCase(d,f('ı'),60+j.dirt*2,30,7)b.Jobs.quit();j.dirt=0
de(f('¿HÍË+B=P⁄:PiY@F++@^.'))return
end
if N()>=j.next and z.S(b.hero)==d then
local K=i=='mayor'and D.susp or j.dirt
local g=K>=22 and ab(2)==1 and'g_black'or j.st=='honest'and ab(4)==1 and'g_pie'or c_[ab(#c_)]if g~=j.last and Z.push(g,{c=d})then j.last=g;j.next=N()+18+ab(16)end
end
end
local function a2(p,ao)if j.app and N()>=j.app.t then local x=j.answer();if ao and x and not ao.stopReason then ao.stopReason=x end end
end
local ed={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}m.reg('power',{reset=function()a_();j.last=nil end,week_end=bX,day_step=a2,extra=function()local a={};for F,g in ipairs(ed)do a[g]=j[g]end;return a end,
setExtra=function(a)a_();for F,g in ipairs(ed)do if a[g]~=nil then j[g]=a[g]end end end,deal_cards=function(be)if j.app then be[#be+1]={f('–†O]& *L’ ')..B(1,j.app.t-N()),function()j.pick={f=j.app.f,d=j.app.d};b.screen='permit'end}end
local i=j.office()if i then local x;for F,A in ipairs(ei)do if A[1]==j.st then x=R(A[2])end end;be[#be+1]={f('˜: ')..b.lower(x),b.go('stance')}end
local dM=b.EduLaw.legalCase
if dM and z.S(b.hero)==dM.cid and Y.mayorCid~=dM.cid then be[#be+1]={f('–ój⁄IREL’ —çN'),function()j.go({k='case'})end}end
end,screens={bribe=fM,permit=fT,stance=fV},})
end

end