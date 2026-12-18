return{[1]=function(aB,bn,_,b,bo,bp,bq,bs,bt,bu,ac,i,a,R,am,by,ae,bE,Q,z,ay,U,y)
return function(h,Y)
local g=a.person
if g.energy<4 then a.err=b(-5466);return false end
if not a.Week.spend(30)then return false end
g.energy=Q(0,g.energy-3)local aA,ag=h.tr,i.moodOf(h)local G=bq[Y][aA]
local d=ae(h)if i.last[d]==Y and G>0 then G=G-1 end
i.last[d]=Y
if Y=='complain'and ag==4 then G=3 elseif ag==4 and G>1 then G=G-1 elseif ag==1 and G==1 then G=2 end
local af=({[0]=-2,4,7,10})[G]i.said=nil
if Y=='joke'then
local X=R(100)<=30+(g.stats[5]or 5)*4+G*9+(a.Goods and a.Goods.bonus('joke')or 0)i.said=ay(bn,h)i.line=ay(X and bo or bt,h)af=X and 6+G*2 or(ag==4 or G==1)and-2 or 1
am(g,X and 7 or-2,X and-6 or 2)elseif Y=='life'then
local s=i.known[d]or 0
if s<5 and h.trust>=bu[s+1]and(G>0 or h.trust>=25)then
local bj=bp[s+1]i.known[d]=s+1
i.line=i.fill(bj[(U(h.cid*7+h.slot,40+s,#bj))],h)af=9
elseif s>=5 then i.line=b(-5467);af=4
else i.line=ay(aB.life,h);af=s==0 and 1 or 2 end
am(g,3,-3)elseif Y=='advice'then i.line=i.advice(h);am(g,2,-2)elseif G==0 then i.line=ay(aB[Y],h);am(g,-1,1)else
local bf=Y=='gossip'and a.Events and a.Events.news
if bf and R(4)==1 then i.line=b(-5468)..bf..b(-5469)else i.line=ay(bs[Y],h,aA)end
if Y=='complain'then am(g,2,-9)else am(g,4,-3)end
end
if af<0 then bE(h,-af)else
local T,at=ac.bond(h,y(af*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not at then a.err=b(-5470)end
end
if Y=='gossip'and G>0 and i.other and R(8)==1 then
for T,D in ipairs(_.contacts)do if D.name==i.other and D.cid==h.cid then D.trust=Q(0,(D.trust or 14)-3);i.said=b(-5471)..by(D.name)..b(-5472)end end
end
i.other=nil
if R(5)<=2 and i.askDay[d]~=z()then i.askDay[d]=z();i.question(h)end
return af
end
end,
[2]=function(aN,J,_,b,al,i,a,F)
return function(h,d)local v=aN[i.ask or 0];local t=v and v[2][d]
if not t then return false end
local g,au=a.person,t[4]if au and(au.cash or 0)<0 and g.cash<-au.cash then a.err=b(-1071);return false end
return J.tx(function()local s,aA=t[2],tostring(h.tr)if t[5]and t[5]:find(aA,1,true)then s=s+3 end
if t[6]and t[6]:find(aA,1,true)then s=s-4 end
local D=_.addContact(h.name,h.role,h.cid,0)D.trust=F((D.trust or 14)+s,0,100)local bS=au and al.fx(g,au,{n=h.name,f=h.fem,c=h.cid})or''i.said=nil
i.line=i.fill(t[3],h)..' '..b(-5473)..(s>0 and'+'or'')..s..'. '..bS
i.ask=nil
return true
end)end
end,
[3]=function(P,b,ac,i,a,Q,z)
return function(h)local g=a.person
if g.energy<10 then a.err=b(-5474);return end
if g.learnDay==a.elapsed then a.err=b(-5475);return end
if not a.Week.spend(60)then return end
g.learnDay=a.elapsed;g.energy=Q(0,g.energy-7)local bG=P.gainCraft(g,h.craftId,h.trust>=55 and 3 or 2)local an=a.Jobs and a.Jobs.current
if an and an.craftId==h.craftId then an.weeklyPay=a.Jobs.effectivePay(g,an.basePay,h.craftId)end
ac.bond(h,5)i.said=nil
i.line=P.craftName(h.craftId)..': '..(bG or P.craftLevel(g,h.craftId))..'/100. '..({b(-5476),b(-5477),b(-5478),b(-5479)})[z()%4+1]
end
end,
[4]=function(_,b,ac,i,a,u,F,z)
return function(h)local g=a.person
if g.cash<4 then a.err=b(-3453);return end
if not a.Week.spend(60)then return end
g.cash=g.cash-4;g.satiety=F((g.satiety or 50)+32,0,100);g.mood=F((g.mood or 60)+7,0,100)local T,at=ac.bond(h,13)
local bi=a.Items and a.Items.weeklyRoomRent(u.Cities()[h.cid])if bi then _.record(h.cid,'rent','$'..bi..b(-369),h.name,false)end
i.said=nil
i.line=not at and b(-5480)
or({b(-5481),b(-5482),b(-5483),b(-5484)})[z()%3+1]
end
end,
[5]=function(J,_,b,i,a,F,M,ae,ah,z,y)
return function(h,r)local W,g=a.Goods,a.person
local d=ae(h)if z()-(i.gift[d]or-99)<7 then a.err=b(-5488);return false end
local G,aY=W.liking(r,h.tr)
return J.tx(function()if not W.take(r)then return false end
i.gift[d]=z()local s=G==0 and-2 or ah(18,y((5+aY^0.5*2)*(G==2 and 1.4 or 0.8)))local D=_.addContact(h.name,h.role,h.cid,0)D.trust=F((D.trust or 14)+s,0,100)i.list,i.said=nil,nil
i.line=i.fill(G==2 and{'1Ln','1Ln'}or G==1 and{'1Lo','1Lo'}
or{'1Lp','1Lp'},h)..' '..b(-5473)..(s>0 and'+'or'')..s..'.'if a.Family and a.Family.p and a.Family.p.n==h.name and s>0 then a.Family.p.love=F(a.Family.p.love+M(s/2),0,100)end
return true
end)end
end,
[6]=function(aN,b,br,ac,x,bv,i,a,F,M,bA,ae,bD,bF,Q,ah)
return function()local h,g=ac.selectedNpc,a.person
if not h or not g then a.screen='place';return end
h.trust=ac.findTrust(h.cid,h.name);h.tr=h.tr or 1
local ag=i.moodOf(h)a.header(h.name,h.age..b(-5492)..h.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,h,ag==1 and 1 or ag==4 and 2 or nil)a.bold(134,72,ac.friendTier(h.trust),220,20);a.text(360,75,h.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,M(328*F(h.trust,0,100)/100),8)a.text(134,120,h.trait,332,18);a.text(134,145,b(-5493)..x(br[ag]),332,17)
a.text(134,170,h.place..b(-5494)..(i.known[ae(h)]or 0)..'/5',332,16)local c=210
if i.said then c=a.wrap(i.said,c,448,22,3)+4 end
if i.line then c=a.wrap(i.line,c,448,25,i.said and 4 or 6)+4 end
if i.ask then
c=a.wrap(i.askText,Q(c+4,300),448,26,5)+10
for d,t in ipairs(aN[i.ask][2])do a.btn(8,c,464,58,x(t[1]),function()i.answer(h,d)end);c=c+64 end
a.bottom(function()i.ask=nil end);return
end
if i.list then
local w=a.Goods.gifts()
a.bold(16,366,b(-5495),448,20)if#w==0 then a.wrap(b(-5496),396,448,25)end
for d=1,ah(8,#w)do local o=a.Items.def(w[d]);a.btn(8+(d-1)%2*236,396+M((d-1)/2)*58,228,52,b(o[2],o[3]),function()i.give(h,w[d])end)end
a.bottom(function()i.list=nil end);return
end
c=366
a.text(16,c-2,b(-5497),448,16)
for d,v in ipairs(bv)do a.btn(8+(d-1)%2*236,c+19+M((d-1)/2)*49,228,44,x(v[2]),function()i.say(h,v[1])end)end
c=c+219
local aa={{b(-5498),bD},{b(-5499),bF}}if a.Goods then aa[#aa+1]={b(-5500),function()i.list=true end}end
if h.trust>=55 then aa[#aa+1]={b(-5501),bA}end
local aj=a.Family
if aj and aj.p and aj.p.n==h.name then aa[#aa+1]={b(-2397),a.go('family')}elseif aj and aj.canCourt(h)then aa[#aa+1]={b(-5502),function()aj.court(h)end}end
local ap=#aa>4 and 152 or 228
local aW=#aa>4 and 3 or 2
for d,t in ipairs(aa)do a.btn(8+(d-1)%aW*(ap+4+(aW==2 and 4 or 0)),c+M((d-1)/aW)*49,ap,44,t[1],function()t[2](h)end)end
a.bottom(function()a.open('place',3)end)end
end,
[7]=function(W,a,u,bd,Q,aY,U,y)
return function(p,o)local e=W[o[1]]if not e or not p then return aY(p,o)end
local q=1
if e.here then q=p.id and p.id%10==e.here and 0.8 or 1.45
else
q=bd(p,e)and 0.65 or 1+(U((p.id or 1)*53+o[1],8,31)-16)/100
if p.class==1 and not bd(p,e)then q=q*1.12 end
if e.south then q=q*(u.Z(p.cells[1])==3 and 0.6 or u.Z(p.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then q=q*a.Events.priceMult(p,o[1])end
return Q(1,y(o[6]*q))end
end,
[8]=function(J,V,A,H,b,ar,a,u)
return function(n,r)local g,o,p=a.person,V[r],u.Cities()[n]if not g or not o or not p or p.ghost or not H.hasItem(r)then return false end
local S=ar.swapActiveTown(n)local aV=A.payout(p,r)if(S.cash or 0)<aV then return false,b(-365)end
return J.tx(function()if r==1 then g.rations=g.rations-1 elseif r==2 then g.meds=g.meds-1 elseif r==7 then g.tent=false
else A.take(r)end
g.cash=g.cash+aV;S.cash=S.cash-aV;S.stock[r]=(S.stock[r]or 0)+1;S.dirty=true
return true
end)end
end,
[9]=function(J,V,aC,W,A,H,_,b,al,x,a,u,F,R,ah,y)
return function(r)local g,e,o=a.person,W[r],V[r]if not e or e.k~='now'or(H.bag[r]or 0)<=0 then return false end
if e.fx.satiety and g.satiety>=96 and not e.fx.mood then a.err=b(-5667);return false end
return J.tx(function()
A.take(r)local p=''if e.lottery then
local ab=R(1000)local a2=ab<=2 and 250 or ab<=12 and 40 or ab<=50 and 10 or ab<=143 and 3 or 0
p=a2>0 and al.fx(g,{cash=a2,mood=a2>=10 and 12 or 5},{})..b(-5668)or al.fx(g,{mood=-1},{})..' '..({b(-5669),b(-5670),b(-5671)})[R(3)]
else
p=al.fx(g,e.fx,{})if e.risk and R(100)<=e.risk[1]then p=p..' '..al.fx(g,e.risk[2],{})..' '..x(e.risk[3])end
if e.kids and a.Family then local s=0;for T,d in ipairs(a.Family.atHome())do d.bond=F(d.bond+e.kids,0,100);s=s+1 end;if s>0 then p=p..b(-5672)end end
if e.guide then
local w,k,c={},u.xy(a.hero)for N,D in ipairs(u.Cities())do if not D.ghost and D.cells[1]and D.cells[1]~=a.hero and not _.visited[N]then local t,E=u.xy(D.cells[1]);w[#w+1]={math.abs(t-k)+math.abs(E-c),N}end end
table.sort(w,function(t,E)return t[1]==E[1]and t[2]<E[2]or t[1]<E[1]end)
for d=1,ah(2,#w)do
local D=u.Cities()[w[d][2]]_.record(w[d][2],'jobs',b(-5465)..y((aC.meanWeeklyWage(D)or 20)*(aC.econState(D).mult or 1))..b(-151),b(-5673),false)_.record(w[d][2],'rent','$'..H.weeklyRoomRent(D)..b(-369),b(-5673),false)
p=p..(d==1 and b(-5674)or', ')..u.title(D)end
if#w>0 then p=p..'.'end
end
end
A.line=b(o[2],o[3])..'. '..p
a.err=A.line
return true
end)end
end,
[10]=function(V,a3,a5,W,A,a,u,Q,bH,U,y)
return function(n)local w,p,aK={},u.Cities()[n],bH()if not p or p.ghost then return w end
for d=1,p.class+1 do
local r=a5-1+U(n*41+d*17,aK+3,a3)for T=1,a3 do local e,o=W[r],V[r];if e.k=='keep'and e.n>=30 and not e.here and o[6]>=5 and a.year>=o[7]and not(o[10]and a.year>o[10]+25)then break end;r=r>=#V and a5 or r+1 end
local ae=n..':'..aK..':'..r
if not A.sold[ae]then A.sold[ae]=nil;local aQ;for T,bK in ipairs(w)do aQ=aQ or bK.id==r end;if not aQ then w[#w+1]={id=r,key=ae,pr=Q(1,y(V[r][6]*(0.3+U(r+n,aK,20)/100))),dud=U(r*3+n,aK+1,100)<=22}end end
end
return w
end
end,
[11]=function(J,V,W,A,P,H,b,ar,a,M,Q)
return function(n,K)local g,o,e=a.person,V[K.id],W[K.id]if g.cash<K.pr then return false,b(-359)end
if(H.bag[K.id]or 0)>0 then return false,b(-5684)end
if not e.home and not H.canWear(K.id)and(P.curWeight(g)+o[4]>P.maxWeight(g)or P.curVolume(g)+o[5]>P.maxVolume(g))then return false,b(-383)end
return J.tx(function()g.cash=g.cash-K.pr;A.sold[K.key]=1
if e.home then local S=ar.swapActiveTown(n);S.locker[K.id]=(S.locker[K.id]or 0)+(K.dud and 0 or 1);S.dirty=true
elseif not K.dud then H.bag[K.id]=1;A.w[K.id]=Q(4,M(e.n/2))end
a.err=K.dud and b(-5685)or e.home and b(-395)or b(-5686)
return true
end)end
end,
[12]=function(V,aC,bl,W,A,P,H,b,ar,x,a,u,M)
return function()local n,p,g=u.S(a.hero),u.city(a.hero),a.person
if not n or not p then a.screen='place';return end
local S=A.restock(ar.swapActiveTown(n))local bJ=p.class==1 and not aC.has(p,19)a.header(bJ and b(-5687)or b(-165),b(-384)..P.curWeight(g)..'/'..P.maxWeight(g)..b(-385)..P.curVolume(g)..'/'..P.maxVolume(g)..b(-5688)..(S.cash or 0))
local aE={{},{},{},{},{},{},{},{}}for T,o in ipairs(V)do
if a.year>=o[7]and((S.stock[o[1]]or 0)>0 and H.sold(p,o[1])or H.hasItem(o[1]))then local w=aE[A.dep(o[1])];w[#w+1]=o end
end
local bN=A.used(n)aE[8]=bN
A.d=A.d or 1
for d=1,8 do
local k,c=8+(d-1)%4*117,68+M((d-1)/4)*45
a.btn(k,c,113,41,x(bl[d])..' '..#aE[d],function()A.d=d;a.page=1 end)if d==A.d then a.ink(k+5,c+35,103,4)end
end
local aJ=aE[A.d]if#aJ==0 then
a.wrap(p.ghost and b(-387)or b(-5689),190,444,26)
end
local t,E=a.pager(634,#aJ,5)for d=t,E do
local c=162+(d-t)*93
a.card(8,c,464,88)if A.d==8 then
local K=aJ[d];local o=V[K.id]a.bold(16,c+5,b(o[2],o[3]),300,19);a.text(318,c+7,b(-5690)..H.localPrice(p,o),146,16,true)a.text(16,c+28,H.note(K.id),446,16)
a.text(16,c+58,b(-5691),320,16)a.btn(344,c+46,126,40,b(-396)..K.pr,function()local X,q=A.buyUsed(n,K);if not X then a.err=q end end)else
local o=aJ[d];local r=o[1]local aX,aL,aG,e=H.localPrice(p,o),S.stock[r]or 0,H.hasItem(r),W[r]
local bR=e and(aX<=o[6]*0.8 and b(-5692)or aX>=o[6]*1.25 and b(-5693))or''a.bold(16,c+5,b(o[2],o[3]),270,19)a.text(288,c+7,o[4]..b(-388)..o[5]..b(-389)..bR,178,16,true)a.text(16,c+28,H.note(r),446,16)
local bc=aG and e and e.n and A.w[r]a.text(16,c+58,(aL>0 and aL..b(-390)or'')..(bc and b(-5694)..bc or aG and(H.worn(r)and b(-5695)or b(-5696))or''),120,16)local bg=e and e.k=='now'if aG and bg then a.btn(138,c+46,100,40,b(-5697),function()A.use(r)end)
elseif aL>0 and not o[9]and not bg then
a.btn(138,c+46,100,40,b(-394),function()local X,ax=H.buy(n,r,true);a.err=X and b(-395)or ax
end)end
if aG and not o[9]then a.btn(241,c+46,114,40,b(-392)..A.payout(p,r),function()local X,ax=H.sell(n,r);a.err=not X and(ax or b(-393))or nil end)end
if aL>0 then a.btn(358,c+46,112,40,b(-396)..aX,function()local X,ax=H.buy(n,r,false);if not X then a.err=ax end end)end
end
end
a.bottom(a.go('place'))end
end,
[13]=function(J,f,ai,P,b,x,a7,a8,a,aP,F,R,z,y,aZ,a0)
return function(d)if a0(18)then return false end
if f.wr and z()-f.wr<6 then a.err=b(-5765).. 6-(z()-f.wr)..'.';return false end
if not aP.spend(180)then return false end
return J.tx(function()local g=a.person
g.energy=g.energy-18;f.wr=z()local p=x(a7[R(#a7)])..' '..x(a8[R(#a8)])local bO=math.abs((g.mood or 60)-55)/15+(g.stress or 0)/40
local v=F(y(1+aZ()/16+(g.stats[4]+g.stats[6])/6+bO+R(4)-3),1,10)
if#f.songs>=8 then local ap=1;for N,O in ipairs(f.songs)do if O.q<f.songs[ap].q then ap=N end end;table.remove(f.songs,ap)end
f.songs[#f.songs+1]={t=p,k=d,q=v,h=0}P.gainCraft(g,ai,1)a.err='«'..p..'»: '..(v>=9 and b(-5766)or v>=6 and b(-5767)or v>=4 and b(-5768)or b(-5769))
a.log(b(-5757),b(-5770)..'«'..p..'».')return true
end)end
end,
[14]=function(f,aD,x,a,U)
return function(n)local aU,aw={},a.year*12+a.current()for d=1,3 do
local O=n*71+d*13
local ba=U(O,aw,2)==1
local s=x((ba and{{'1QB','1QB'},{'0bI','0bI'},{'1QC','1QC'},{'0bH','0bH'}}or{{'1QD','1QD'},{'1QE','1QE'},{'1QF','1QF'},{'1QG','1QG'}})[U(O,aw+3,4)])..' '..x(({{'1QH','1QH'},{'1QI','1QI'},{'1QJ','1QJ'},{'1QK','1QK'},{'1QL','1QL'},{'1QM','1QM'}})[U(O,aw+4,6)])
local bb;for T,q in ipairs(f.m)do if q.n==s then bb=true end end
if not bb then aU[#aU+1]={n=s,f=ba,i=U(O,aw+1,#aD),s=15+U(O,aw+2,60),h=70,c=n}end
end
return aU
end
end,
[15]=function(J,f,aq,Z,b,B,a,u,R,M,aS,z,y,a0)
return function(d)local g,n=a.person,u.S(a.hero)if not n or u.Cities()[n].ghost then return false end
local C=Z[d]if#f.songs<2 then a.err=b(-5811);return false end
if f.last[n]and z()-f.last[n]<3 then a.err=b(-5812);return false end
if(f.pop[n]or 0)<C[6]then a.err=b(-5813)..C[6]..b(-2950)..M(f.pop[n]or 0)..'.';return false end
if g.cash<C[3]then a.err=b(-5814)..a.dollars(C[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(-5815);return false end
if a0(26)then return false end
return J.tx(function()
g.cash=g.cash-C[3]local v={};for N=1,5 do v[N]=R(#aq);for an=1,N-1 do if v[an]==v[N]then v[N]=v[N]%#aq+1 end end end
f.gig={c=n,k=d,i=1,q=v,p=0,n=B.crowd(n,d),hall=12+y(aS()),air=70}a.screen='gig';return true
end)end
end,
[16]=function(J,f,aB,ai,bm,Z,P,b,B,x,a,u,aP,a9,bx,F,R,M,Q,bI,z,y,bP)
return function(t)local e,g=f.gig,a.person
if not e or e.done then return end
J.tx(function()if t==5 then if e.big then a.err=b(-5816);return false end;e.big=true end
local C,as,aM=B.effect(t)if e.air+as<0 then e.say=b(-5817)elseif aM then e.say=x(bm[t])elseif C>4 then e.say=b(-5818)else e.say=x(aB[t])end
C=C+R(5)-3
e.hall=F(e.hall+C,0,100);e.air=F(e.air+as,0,100);e.prev=t;e.p=e.p+(aM and 3 or 0)e.i=e.i+1
if e.i>5 then
local C=Z[e.k]local ad=F(e.hall/100,0,1)local bL=f.last[e.c]and z()-f.last[e.c]<28
local bz=y(e.n*C[4]/100*(e.k==1 and ad*1.6 or 0.4+ad*0.8))
local aT=y(bz/(1+#f.m*0.2))local ao=y(ad*(6+e.k*4)*(bL and 0.3 or 1)*(1-(f.pop[e.c]or 0)/160)-(ad<0.3 and 4 or 0))g.cash=g.cash+aT;g.energy=Q(3,g.energy-26);g.mood=F((g.mood or 60)+y(ad*16-4),0,100);g.stress=F((g.stress or 0)+y(6-ad*14),0,100)
a9(e.c,ao);if ao>0 then bP(e.c,ao)end
f.last[e.c]=z();f.n=f.n+1;f.best=Q(f.best,e.n);bI(ad>0.5 and 6 or-4)P.gainCraft(g,ai,2);for T,O in ipairs(f.songs)do O.h=bx(O.h+y(O.q*ad*C[2]^0.3/2))end
if a.Politics and ao>2 then a.Politics.addFame(e.c,M(ao/3))end
e.done,e.got,e.up,e.gr=true,aT,ao,ad
f.tour[e.c]=z()local s=0;for D,o in pairs(f.tour)do if z()-o>70 then f.tour[D]=nil else s=s+1 end end
if s>=5 then
f.tour={};f.tours=(f.tours or 0)+1
local bh=20+B.fame()*4;g.cash=g.cash+bh;e.tour=bh
for D in pairs(f.pop)do a9(D,5)end
if a.Past then a.Past.add(b(-5819))end
end
a.log(b(-5820),u.title(u.Cities()[e.c])..', '..a.lower(x(C[1]))..b(-5821)..e.n..', +'..a.dollars(aT)..'.')
aP.spend(180)end
return true
end)end
end,
[17]=function(J,f,b,a,u,aH,aS,z,y)
return function()local O,g=aH(),a.person
if a.year<1900 then a.err=b(-5822);return false end
if#f.songs<4 then a.err=b(-5823);return false end
if f.rd and z()-f.rd<120 then a.err=b(-5824).. 120-(z()-f.rd)..'.';return false end
if g.cash<60 then a.err=b(-5825);return false end
if u.city(a.hero).class<2 then a.err=b(-5826);return false end
return J.tx(function()g.cash=g.cash-60;f.rd=z()local v=0;for T,k in ipairs(f.songs)do v=v+k.q end;v=v/#f.songs*0.5+aS()*0.5
f.recs[#f.recs+1]={t=O.t,q=y(v*10),w=40}
if#f.recs>4 then table.remove(f.recs,1)end
a.err=b(-5827)..O.t..b(-5828)a.log(b(-5757),a.err);return true
end)
end
end,
[18]=function(a)
return function(N)local j=a.Pen
return function(l,m,d)
if N==1 then j.limb(l(4),m(70),0.8*d,l(30),m(78),0.8*d,1);j.ball(l(6),m(70),6*d,4,4*d);j.path({l(0),m(84),l(28),m(62)})elseif N==2 then j.ball(l(-20),m(52),10*d,2,2.5*d);j.ball(l(20),m(56),12*d,2,2*d);j.ball(l(0),m(26),17*d,3);j.box(l(-30),m(52),20*d,22*d);j.path({l(20),m(56),l(20),m(4)})
elseif N==3 then j.limb(l(14),m(96),1.4*d,l(14),m(54),1.6*d,1);j.shape({l(4),m(58),l(24),m(58),l(22),m(42),l(30),m(22),l(22),m(4),l(6),m(4),l(-2),m(22),l(6),m(42)},3,2)elseif N==4 then j.shape({l(8),m(84),l(30),m(84),l(38),m(90),l(38),m(76),l(30),m(81),l(8),m(81)},1);j.box(l(14),m(82),10*d,6*d)
elseif N==5 then for v=-3,3 do j.path({l(v*3),m(72),l(v*3),m(50)})end;j.box(l(-12),m(73),24*d,24*d);j.box(l(-18),m(75),6*d,28*d);j.box(l(12),m(75),6*d,28*d)elseif N==6 then j.box(l(-26),m(44),52*d,5*d);for v=0,8 do j.path({l(-24+v*6),m(44),l(-24+v*6),m(39)})end;j.shape({l(-28),m(39),l(28),m(39),l(28),m(4),l(-28),m(4)},4)
elseif N==7 then j.ball(l(12),m(80),2.6*d,1);j.path({l(12),m(79),l(12),m(2)});j.path({l(13),m(79),l(13),m(2)});j.path({l(4),m(1),l(20),m(1)})else j.limb(l(6),m(54),1.2*d,l(34),m(72),1.2*d,1);j.ball(l(4),m(53),4*d,1);j.ball(l(-3),m(50),9*d,3);j.ball(l(8),m(56),7*d,3)end
end
end
end,
[19]=function(f,a,F,M,bB,ah,y)
return function(c,e)local j=a.Pen
local s=1+#f.m;local be=e and M((e.hall or 0)/25)or 1
c=c+a.oy
local aF=F(y((e and e.n or 8)^0.5*1.3),4,17)j.show('stage'..s..be..aF..(e and e.i or 0),8,c,471,c+200,function()for az=0,1 do for d=1,aF-az do
local k=240+(d-(aF-az+1)/2)*448/aF;local L=c+186-az*13
if d*7%5<be then local I=d%2==0 and 1 or-1;j.limb(k+I*8,L+12,3,k+I*13,L-17,2.5,1);j.ball(k+I*13,L-20,3,2)end
local aR=(d*5+az)%4
if aR==0 then j.shape({k-14,L-3,k+14,L-3,k+14,L-5,k+8,L-5,k+7,L-12,k-7,L-12,k-8,L-5,k-14,L-5},1)elseif aR==1 then j.ball(k,L-9,4,1)end
j.ball(k,L,8,aR==3 and 2 or 1);j.shape({k-14,L+26,k-13,L+13,k-5,L+8,k+5,L+8,k+13,L+13,k+14,L+26},az==0 and 1 or 4)end end
j.lines(34,c+148,412,12,3);j.box(34,c+146,412,16);j.solid(30,c+143,420,4)for d=0,8 do local k=60+d*45;j.ball(k,c+141,6,2,4)end
for d=1,s do
local k=240+(d-(s+1)/2)*ah(86,330/s);local q=f.m[d-(d>(s+1)/2 and 1 or 0)];local av=d==M((s+1)/2)local p=av and a.person or q or f.m[1];if av then q=nil else q=f.m[d<M((s+1)/2)and d or d-1]end
j.man(k,c+141,92,{coat=av and 1 or d%2==0 and 3 or 2,legs=1,fem=av and a.person.female or q and q.f,hat=av and'bowler'or nil,arms=q and q.i==6 and{12,46,-14,46}or q and q.i==4 and{16,80,10,80}or{17,62,-4,54},hold=bB(q and q.i or 8),step=d%2==1})
end
for d=0,10 do j.path({90+d*30,c+122,46+d*39,c+143})end;j.path({80,c+122,400,c+122});j.mark({80,c+122,400,c+122,450,c+143,30,c+143})for I=-1,1 do for v=0,1 do j.ball(240+I*30,c+32+v+(I==0 and 5 or 0),4,2,6)end end
j.shape({196,c+40,284,c+40,264,c+50,216,c+50},3);for d=0,6 do j.path({208+d*11,c+50,208+d*11,c+56})end;j.path({240,c+20,240,c+40});j.path({200,c+40,240,c+20,280,c+40})
for I=-1,1,2 do local k=240+I*232
local g={k,c+6,k-I*96,c+6,k-I*88,c+50,k-I*62,c+92,k-I*34,c+108,k-I*52,c+143,k,c+143}for d=1,8 do j.path({k-I*d*11,c+20,k-I*d*9,c+56,k-I*d*4.4,c+106});j.path({k-I*d*4.4,c+110,k-I*d*6,c+143})end
j.shape({k,c+103,k-I*37,c+104,k-I*35,c+111,k,c+110},1);j.shape(g,2)
end
for d=0,7 do local k=8+d*58;j.shape({k,c+5,k+58,c+5,k+50,c+18,k+29,c+25,k+8,c+18},3,1)end
j.solid(8,c,464,5)j.path({120,c+122,120,c+90,170,c+78,210,c+92,262,c+72,310,c+90,360,c+80,360,c+122})j.ball(318,c+66,12,4);j.box(8,c,463,200)end)
end
end,
[20]=function(J,f,aq,a4,Z,b,B,x,a,u,aH,y,a_)
return function()local e=f.gig
if not e then a.screen='band';return end
if not e.done and a.Rules.gate('gig')then return end
if not e.done then B.effect(1)end
a.header(u.title(u.Cities()[e.c])..', '..a.lower(x(Z[e.k][1])),b(-5887)..e.n..(e.done and''or b(-5888)..e.i..b(-5889)))
a_(70,e)if a.dry then return end
if e.done then
a.bold(16,290,e.gr>0.75 and b(-5890)or e.gr>0.5 and b(-5891)or e.gr>0.3 and b(-5892)or b(-5893),448,28,true)local c=a.wrap((e.say or'')..' '..b(-5894)..a.dollars(e.got)..b(-5895)..(e.up>=0 and'+'or'')..e.up..b(-5896)..y(f.pop[e.c]or 0)..'.',340,444,28)
if e.tour then a.wrap(b(-5897)..a.dollars(e.tour)..b(-5898),c+8,444,28)end
a.btn(8,600,464,70,b(-5899),function()J.tx(function()f.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(-5900),e.hall,100);a.bar(304,b(-5901),e.air,100)a.Rules.mark('gig',440,332)a.wrap(e.say or b(-5902),332,414,20,2)
a.wrap(x(aq[e.q[e.i]][1]),378,444,23,2)local bk=e.i<5 and aq[e.q[e.i+1]][2]if bk then a.text(16,428,b(-5903)..a.lower(x(a4[bk]))..'.',448,16)end
for d,o in ipairs(a4)do
local bC=d==5 and aH()and'«'..aH().t..'»'or x(o);local c=452+(d-1)*46
local C,as,aM=B.effect(d)a.card(8,c,464,43,function()B.number(d)end)if aM then a.ink(16,c+15,12,12)end
a.bold(36,c+10,bC,236,18)a.text(272,c+11,d==5 and e.big and b(-5904)or b(-5905)..(C>=0 and'+'or'')..C..b(-5906)..(as>0 and'+'or'')..as,190,16)
end
end
end,
[21]=function(f,b,B,aO,ak,x,a,a_)
return function()a.header(b(-5757),b(-5907))f.pick=f.pick or{n=1,s=1}a_(72)local c=a.wrap(b(-5908),278,444,24)+8
local S=ak[f.pick.s]a.btn(8,c,464,60,b(-5909)..x(aO[f.pick.n])..' ›',function()f.pick.n=f.pick.n%#aO+1 end)a.btn(8,c+68,464,60,b(-5910)..a.lower(x(S[1]))..' ›',function()repeat f.pick.s=f.pick.s%#ak+1 until a.year>=ak[f.pick.s][2]and a.year<=ak[f.pick.s][3]end)
a.btn(8,c+136,464,70,b(-5911),function()B.start(x(aO[f.pick.n]),f.pick.s);f.pick=nil end)a.bottom(a.back)end
end,
[22]=function(f,Z,B,bw,u,z,y)
return function(n)local w={}for d,p in ipairs(u.Cities())do if d~=n and not p.ghost then
local E;for T,a1 in ipairs(bw.listTickets(n,d))do if a1.seats>0 and(not E or a1.fare<E.fare)then E=a1 end end
if E then
local at=not f.last[d]or z()-f.last[d]>=28
local aI=1;for T,C in ipairs(B.halls(d))do if(f.pop[d]or 0)>=Z[C][6]then aI=C end end
w[#w+1]={c=d,tk=E,cost=y(E.fare*(1+#f.m*0.2)),fresh=at,gain=y(B.crowd(d,aI)*Z[aI][4]/100/(1+#f.m*0.2))-Z[aI][3]}
end
end end
table.sort(w,function(t,E)if t.fresh~=E.fresh then return t.fresh end;local k,c=t.gain-t.cost,E.gain-E.cost;if k~=c then return k>c end;return t.c<E.c end)return w
end
end,
[23]=function(f,ai,Z,aD,a6,b,B,ak,x,a,u,Q,z,y,bM,aZ,bQ)
return function()if not f.on then return bQ()end
if f.gig then a.screen='gig';return end
local n,g=u.S(a.hero),a.person
if n and u.Cities()[n].ghost then n=nil end
a.header('«'..f.name..'»',B.rank()..b(-5913)..f.n)
a.text(16,78,x(ak[f.st][1])..b(-5914)..aZ()..(#f.m>0 and b(-5915)..f.tie or''),448,18)a.bar(106,b(-5916),B.fame(),100)a.text(16,132,(f.roy or 0)>0 and b(-5917)..a.dollars(f.roy)..b(-151)or b(-5918),448,17)
a.tabs({b(-5820),b(-5919),b(-5920),b(-5921)})if a.filter==1 then
if not n then a.wrap(b(-5922),220,444,26)else
local c=a.wrap(b(-5923)..y(f.pop[n]or 0)..b(-1915)..(f.last[n]and z()-f.last[n]<28 and b(-5924)or b(-5925)),214,444,24,3)+8
for T,d in ipairs(B.halls(n))do local C=Z[d]a.btn(8,c,464,62,x(C[1])..((f.pop[n]or 0)<C[6]and b(-5926)..C[6]or b(-5927)..B.crowd(n,d)..(C[3]>0 and b(-5928)..a.dollars(C[3])or'')),function()B.play(d)end);c=c+69 end
a.btn(8,620,464,60,b(-5929),B.rehearse)end
elseif a.filter==2 then
local w=n and bM(n)or{}if#w==0 then a.wrap(b(-5930),220,444,26)end
local t,E=a.pager(618,#w,5)for d=t,E do local ab=w[d];local c=208+(d-t)*80
a.card(8,c,464,74,function()B.go(ab)end)a.bold(20,c+11,u.title(u.Cities()[ab.c]),250,20)a.text(20,c+42,b(-5931)..y(f.pop[ab.c]or 0)..(ab.fresh and b(-5932)..a.dollars(Q(1,ab.gain))or b(-5933)),300,17)
a.bold(330,c+25,b(-5934)..a.dollars(ab.cost),130,18)end
elseif a.filter==3 then
for d,O in ipairs(f.songs)do local c=206+(d-1)*37
a.text(16,c+6,'«'..O.t..'», '..x(a6[O.k]),290,18)for v=1,10 do if v<=O.q then a.ink(316+v*14,c+9,10,12)else a.box(316+v*14,c+9,10,12)end end end
if#f.songs==0 then a.wrap(b(-5935),220,444,26)end
for d=1,3 do a.btn(8+(d-1)*157,512,150,60,b(-5936)..a.lower(x(a6[d])),function()B.compose(d)end)end
a.btn(8,582,464,60,b(-5937),B.record)a.text(16,650,b(-5938),448,17)else
local c=206
for d,q in ipairs(f.m)do
a.card(8,c,464,66);a.Face.who(13,c+3,0.54,{name=q.n,cid=q.c or 1,fem=q.f,craftId=ai},q.h>70 and 1 or q.h<30 and 2 or nil)a.bold(80,c+8,q.n,240,19);a.text(80,c+36,x(aD[q.i])..' '..q.s..b(-5939)..q.h,260,17)a.btn(352,c+10,112,46,b(-5940),function()a.confirm(b(-5941),q.n..b(-5942),function()B.fire(d)end)end)
c=c+71
end
if n and#f.m<4 then
local w=B.people(n)a.bold(16,c+2,#w>0 and b(-5943)or b(-5944),448,18);c=c+28
for T,q in ipairs(w)do if c<620 then
a.card(8,c,464,60);a.Face.who(13,c+2,0.48,{name=q.n,cid=q.c,fem=q.f,craftId=ai})a.bold(80,c+7,q.n,240,19);a.text(80,c+33,x(aD[q.i])..b(-5945)..q.s..b(-5946),260,17)a.btn(352,c+8,112,44,b(-5947),function()B.hire(q)end);c=c+65 end end
elseif not n then a.text(16,c+8,b(-5948),448,18)end
end
a.bottom(a.back)end
end}