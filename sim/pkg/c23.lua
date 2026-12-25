local zOo={}
do
local E,J,X,a,ag,d,eU,pq,y=Sim.coldEnv[5899]()
zOo[1]=function(b,c,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(b.bank))end
zOo[2]=function(b)b.paper=a.st.day//7;return d(-527)end
zOo[3]=function(b,c,j,f)if not f or not f.rel then return d(-532)end
if f.town==c.id then return d(-533)end
if not y.has(a.st.towns[f.town],'mail')then return d(-534)end
if f.last==a.st.day then return d(-535)end
end
zOo[4]=function(b,c,j,f)f.rel=a.clamp(f.rel+3,0,100);f.last=a.st.day;return a.F(d(-536),a.People.name(f))end
zOo[5]=function(b)if a.weekday()==7 then return d(-539)end
if b.ill then return d(-540)end
if b.clean<10 then return d(-541)end
end
zOo[6]=function(b,c)local T=b.job
local g=y.at(c,T.plot)T.due=T.due+(a.Work and a.Work.shiftPay(b,T)or E.pay(c,T.tier,T.plot)//6)b.did.shift=a.st.day
b.shifts=b.shifts+1
if a.Story then a.Story.shift(c.id)end
if b.skill<ag.tier[T.tier].top and b.mood>=15 and b.shifts%((8-E.q(3))*T.tier)==0 then b.skill=b.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if g.risk and a.rnd(10000)<=a.risk(g.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},b.town)return d(-543)
end
return a.F(d(-544),a.money(T.due))end
zOo[7]=function(b,c,j)local g,r=y.at(c,j),X.season(c,j)local k=X.ODD*r[5]//100
a.pay({c.id,g.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})b.stock=b.stock+r[8]local l=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');l=l..d(-582)end
return l
end
zOo[8]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[9]=function()if a.Echo and a.rnd(100)<=22 then a.Echo.luxury()end end
zOo[10]=function()pq(3);eU();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end
zOo[11]=function(b)eU()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end
zOo[12]=function(b)if(b.oilY or-9)>a.year()-5 then return d(-592)end end
zOo[13]=function(b)b.oilY=a.year();pq(5);E.fx({mood=14});return d(-593)end
zOo[14]=function(b)pq(8);eU()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end
zOo[15]=function(b,c)if not b.home.own or b.home.flat then return d(-598)end
if(b.ballD or-99)>a.st.day-60 then return d(-599)end
end
zOo[16]=function(b,c)b.ballD=a.st.day;pq(15);E.fx({mood=24});eU()for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=math.min(100,f.rel+6)end end
return d(-600)
end
zOo[17]=function(b,c)if b.font and b.font[c.id]then return d(-602)end end
zOo[18]=function(b,c)b.font=b.font or{};b.font[c.id]=a.year();pq(40);E.fx({mood=30})a.news({'09R','09R'},c.id,E.name(b))return d(-604)
end
zOo[19]=function(b)local A=a.month();if A<5 or A>6 then return d(-608)end;if b.dacha==a.year()then return d(-609)end end
zOo[20]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cZ=E.nextTier(g,T.tier)if not cZ then return d(-620)end
if a.st.day-T.asked<28 and T.asked>0 then return d(-621)end
return E.unfit(cZ,c,T.plot)end
zOo[21]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cZ=E.nextTier(g,T.tier)
T.asked=a.st.day
if a.rnd(100)>25+(b.skill-ag.tier[cZ].skill)+a.Self.regard(c)*5+a.Perks.bonus('work')+a.Rep.hire(c,T.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(b)or 0)then return d(-622)end
T.tier=cZ
a.Check.cnt('promo')return a.F(d(-623),a.T(ag.tier[cZ].name),a.money(E.pay(c,cZ,T.plot)))end
zOo[22]=function()E.lose({'09n','09n'});return d(-625)end
zOo[23]=function(c,j,k)return y.rentAt(c,j)*k//4 end
zOo[24]=function(b)local ae=b.home
if not(ae and ae.flat)then return 0 end
local c=a.st.towns[ae.town]local N=y.at(c,ae.plot)and X.flatPrice(c,ae.plot,ae.flat)*4//5 or 0
if N>0 then a.pay({c.id,'biz'},'hero',N,'sale')end
b.home=nil
return N
end
zOo[25]=function(b,c,j,h)local g=y.at(c,h)a.pay('hero',{c.id,'biz'},y.rentAt(c,h),'rent')X.sellFlat(b)b.home={town=c.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(g.name),a.money(y.rentAt(c,h)))
end
zOo[26]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)X.sellFlat(b)b.home={town=c.id,plot=h,own=true}if a.Bio then a.Bio.mile('home',y.pair(c))end
return a.F(d(-637),a.T(g.name))
end
zOo[27]=function(b)if not b.home.own then return d(-639)end end
zOo[28]=function(b,c)local g,f=y.at(c,b.home.plot)
local N=y.price(c,b.home.plot)*4//5
a.pay({c.id,'biz'},'hero',N,'house')c.plots[b.home.plot]=f&~(3<<16)y.touch(c)b.home=nil
return a.F(d(-640),a.money(N))end
zOo[29]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,g.cap>0 and'folk'or'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)
return a.F(d(-654),a.T(g.name))end
zOo[30]=function(b,c,j,h)local g,f=y.at(c,h or 0)if not g or y.ownerOf(f)~=2 then return d(-656)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-657)end
end
zOo[31]=function(b,c,j,h)local N=y.price(c,h)*4//5
a.pay({c.id,'biz'},'hero',N,'house')c.plots[h]=c.plots[h]&~(3<<16)y.touch(c)return a.F(d(-658),a.money(N))end
zOo[32]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=X.ownHome(c)end
if not h then return d(-660)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if not y.isOpen(c,h)then return d(-661)end
end
zOo[33]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=X.ownHome(c)end
X.sellFlat(b)b.home={town=c.id,plot=h,own=true}
if a.Bio then a.Bio.mile('home',y.pair(c))end
return d(-662)end
zOo[34]=function(b,c,j,h)local bF
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bF=n end end
if not bF then return d(-670)end
local aG,dw,ht=J.leg(bF,h.mode)if not aG then return d(-671)end
if a.st.min+aG>a.DAY then return d(-672)end
if b.cash<dw then return a.F(d(-256),a.money(dw))end
ht=E.tire(ht,not h.mode.tag)
if b.energy<ht then return d(-673)end
end
zOo[35]=function(b,c,j,h)local bF
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bF=n end end
local aG,dw,ht=J.leg(bF,h.mode)a.st.min=a.st.min+aG
if dw>0 then a.pay('hero',h.mode.tag and{c.id,'gov'}or{c.id,'folk'},dw,'fare')end
b.energy=b.energy-E.tire(ht,not h.mode.tag)E.fx({food=-aG//40})b.town=h.to
b.seen[h.to]=true
return a.F(d(-674),y.name(a.st.towns[h.to]),a.span(aG))
end
end
do
local E,G0,a,ab,bc,d,kw,sN,y=Sim.coldEnv[5900]()
zOo[36]=function(f)local c=a.st.towns[f.town]local F={(f.kin==1 and d(-715)or f.kin==2 and d(-716)or'')..a.F(d(-717),f.age,y.name(c))}F[#F+1]=f.work>0 and a.F(d(-718),a.T(y.at(c,f.work).name))or d(-719)
F[#F+1]=f.home>0 and a.F(d(-720),a.T(y.at(c,f.home).name))or d(-721)if f.lent>0 then F[#F+1]=a.F(d(-722),a.money(f.lent))end
return table.concat(F,' ')end
zOo[37]=function(b)for B,f in ipairs(b.pp)do if f.kin then return end end
local ae=b.home
if not(ae and ae.kin)then return end
ae.kin=nil
local c=a.st.towns[ae.town]local g,f=y.at(c,ae.plot)if g.cap<=8 and y.isOpen(c,ae.plot)then
ae.own=true
a.st.outside=a.st.outside+y.numOf(f)c.plots[ae.plot]=(f&~(255<<8))|2<<16
y.touch(c)a.news({'0BJ','0BJ'},c.id)else
ae.rent,ae.owe=true,0
a.news({'0BK','0BK'},c.id)
end
end
zOo[38]=function()local q,b=a.st,a.st.hero
for k=#b.pp,1,-1 do
local f=b.pp[k]f.age=f.age+1
local c=q.towns[f.town]if f.age>62 and a.rnd(1000)<=(f.age-60)*(f.age-60)//4 then
a.news({'0BM','0BM'},0,ab.pairs(f))if a.Archive then
if f.kin==2 then a.Archive.keep(2,f)
elseif not f.kin and not f.mate and f.rel>=60 and q.day-(f.met or q.day)>=336 then a.Archive.keep(5,f)end
end
table.remove(b.pp,k)G0(b)elseif f.work==0 and f.age<60 and not f.kin then
local r,B,C=y.labour(c)if C>=r then f.work=kw(c,f.n*7+q.day,false)else
local al,fc
for z,p in ipairs(q.towns)do
local AO,B,AN=y.labour(p)if z~=f.town and AN-AO>(fc or 0)then al,fc=z,AN-AO end
end
if al then
a.news({'0BN','0BN'},0,y.pair(q.towns[al]),ab.pairs(f))
f.town=al
f.work,f.home=kw(q.towns[al],f.n,false),kw(q.towns[al],f.s,true)end
end
end
end
end
zOo[39]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.last==a.st.day then return d(-730)end
end
zOo[40]=function(b,c,j,f)sN(f,4);return a.F(d(-731),ab.name(f))end
zOo[41]=function(b,c,j,f)sN(f,10);return a.F(d(-733),ab.name(f))end
zOo[42]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.work==0 or not y.isOpen(c,f.work)then return d(-739)end
if f.rel<30 then return d(-736)end
end
zOo[43]=function(b,c,j,f)local g=y.at(c,f.work)for B,w in ipairs(E.vacancies(c))do
if w.plot==f.work and not E.unfit(w.tier,c,w.plot)then
b.tried[E.vacancyKey(c,w)]=nil
return a.F(d(-740),a.T(g.name),a.Work.title(c,w.plot,w.tier))
end
end
return a.F(d(-741),a.T(g.name))end
zOo[44]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.lent>0 then return d(-743)end
if f.rel<60 then return d(-744)end
if f.work==0 then return d(-745)end
end
zOo[45]=function(b,c,j,f)a.pay({c.id,'folk'},'hero',200,'loan');f.lent,f.lentDay=200,a.st.day
return a.F(d(-746),ab.name(f))end
zOo[46]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.lent==0 then return d(-748)end
if b.cash<f.lent then return d(-226)end
end
zOo[47]=function(b,c,j,f)a.pay('hero',{c.id,'folk'},f.lent,'loan');f.lent=0;sN(f,5)if a.Memory then a.Memory.remember(f,'paid');a.Self.deed('honest')end
return d(-749)
end
end
do
zOo[48]=function(l)local k=7;for j=1,#(l or'')do k=(k*31+l:byte(j))%99991 end;return k end
end
do
local a,s,zZz=Sim.coldEnv[5903]()
zOo[49]=function(b0,av,fa,aX,a_)zZz.m43=0;s.go('sum',{b0,av,fa,aX,a_})end
zOo[50]=function(g)local as=s.stack[#s.stack]if g=='back'then
if as and as[1]=='map'and#s.stack==1 and a.Map and a.Map.big then a.Map.big=false;return true end
return s.back()end
if as and as[1]=='map'and a.Map and not a.Map.big then
local v=({left={-1,0},right={1,0},up={0,-1},down={0,1}})[g]if v then a.Map.move(v[1],v[2]);return true end
end
if s.pages>1 then
if g=='down'or g=='right'then s.page=s.page%s.pages+1
elseif g=='up'or g=='left'then s.page=(s.page-2)%s.pages+1 end
end
return true
end
end
do
local P,a6,aF,ab,ap,bu,cw,eJ,e_,fj,hy,jW,jc,mZ,my,nF,nc,zl=Sim.coldEnv[5906]()
zOo[51]=function()eJ(0.12,0.18,0.6,0.36,15,10,'u',5);bu(0.84,0.36,15);bu(0.86,0.66,14);aF({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});my(0.08,0.1,0.94,0.92);return 34 end
zOo[52]=function()nc(0.3,0.62,0.8,8,0);nc(0.64,0.86,0.8,12,1);mZ(0.8);eJ(0.12,0.14,0.34,0.46,13,8,'v',1);eJ(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
zOo[53]=function()for g=2,0,-1 do e_(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
aF({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aF({0.55,0.6,34,0.55,0.6,18})
eJ(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
zOo[54]=function(l)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bu(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if l%2==0 then
local h,m=ab(0.5,0.5,34);ap.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});fj(0.5,0.5,3,3,8,34)
else fj(0.5,0.5,4,1,8,44)end
e_(0.4,0.4,0.6,0.6,8,1,0);ap.disc(0.5,0.5,17);ap.disc(0.5,0.5,24)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bu(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
zOo[55]=function()local h,m=ab(0.56,0.7,0)ap.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
ap.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})ap.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});ap.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});ap.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
aF({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do aF({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
eJ(0.14,0.1,0.42,0.34,10,10,'v',0);fj(0.78,0.26,3,3,0,22);return 30
end
zOo[56]=function(B,B,B,cE)if not cE then ap.smoke(0.74,0.6,38,9)end
fj(0.74,0.64,14,9,0,36);fj(0.3,0.72,14,9,0,34)e_(0.16,0.14,0.7,0.4,20,2,6);fj(0.84,0.2,3,2,0,54);return 56
end
zOo[57]=function()fj(0.48,0.48,11,13,26,40,'cone')aF({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});fj(0.48,0.48,3,3,0,26)
eJ(0.1,0.16,0.26,0.24,8,6,'u',1);bu(0.84,0.82,12);bu(0.14,0.82,13);return 68
end
zOo[58]=function()for B,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=ab(o[1],o[2],5);ap.path({h-13,m,h+13,m,h,m-8,h,m+8});fj(o[1],o[2],15,15,0,5)end;eJ(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
zOo[59]=function(l)for B,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=ab(o[1],o[2],0);local n=o[3]local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}ap.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;ap.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
ap.mark(c)end
return 18
end
zOo[60]=function(l)e_(0.18,0.22,0.82,0.54,60,9,7);bu(0.3,0.8,12);bu(0.7,0.82,13);ap.car(0.5,0.94,l%2==0);return 62 end
zOo[61]=function(l)e_(0.3,0.24,0.66,0.58,76,12,6,3);e_(0.16,0.18,0.86,0.76,9,1,8);aF({0.48,0.4,76,0.48,0.4,92});ap.car(0.5,0.94,l%2==0);return 92 end
zOo[62]=function()for g=0,3 do local i=0.8+g*1.57;bu(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;ap.disc(0.5,0.5,9);ap.disc(0.5,0.5,19);return 24 end
zOo[63]=function(l)local b=l%3
if b==0 then nF(0.1,0.1,0.9,0.9,9)elseif b==1 then local c={};for g=0,9 do local w=0.1+g*0.09;local i,e=0.1,0.9;if g%2==1 then i,e=e,i end;for B,r in ipairs({i,w,0,e,w,0})do c[#c+1]=r end end;aF(c)else for g=0,2 do for p=0,2 do if(g+p)%2==0 then fj(0.22+g*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
zOo[64]=function(l)for g=0,2 do local h,m=ab(0.3+g*0.2,0.7-g*0.22+(l+g)%3*0.1,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
zOo[65]=function(az,w,n)
local h,m=ab(az,w,0)local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}ap.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;ap.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
ap.mark(c)end
zOo[66]=function(l,B,B,B,w)if w==2 then e_(0.3,0.3,0.7,0.66,78,12,4);bu(0.84,0.8,12);bu(0.16,0.86,13);ap.car(0.5,0.95,l%2==0);return 80
elseif w==3 then e_(0.06,0.3,0.94,0.54,40,6,11);bu(0.3,0.8,12);bu(0.7,0.84,13);ap.car(0.5,0.95,true);return 42 end
e_(0.2,0.24,0.8,0.56,54,8,7);bu(0.84,0.8,12);bu(0.5,0.86,13);ap.car(0.5,0.95,l%2==0);return 56
end
zOo[67]=function(l)for g=0,2 do local h,m=ab(0.3+g*0.2,0.86-g*0.04,0);ap.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=ab(0.7,0.66,0);ap.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})aF({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});aF({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
eJ(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end
zOo[68]=function(l)zl(0.68,0.72,17);zl(0.3,0.8,12)aF({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})aF({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})eJ(0.62,0.14,0.28,0.3,14,8,'v',1);eJ(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end
zOo[69]=function(l)for g=0,3 do local h,m=ab(0.2+g*0.2,0.92,0);ap.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=ab(0.6,0.78,0);ap.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});ap.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});ap.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
aF({0.06,0.66,0,0.94,0.66,0});for g=0,5 do aF({0.1+g*0.16,0.66,0,0.1+g*0.16,0.66,-5})end
eJ(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end
zOo[70]=function(u,k)local h,m=cw.spot(k)local b=cw.cache and cw.cache.tall[k]or 20
u:polyline({h-hy+3,m,h,m-jc+3,h+hy-3,m})
for p=0,3 do u:polyline({h-hy+1+p,m,h,m+jc-1-p,h+hy-1-p,m})end
local bJ=P(jW+24,m-b-4)local f,co={},false
for g=0,16 do
local r=g<=7 and g or a6((7.5*7.5-(g-9)*(g-9))^0.5+0.5)if g>7 then r=P(0,r)end
local i,e=h-r,h+r
if co then i,e=e,i end;co=not co
f[#f+1]=i;f[#f+1]=bJ-g;f[#f+1]=e;f[#f+1]=bJ-g
end
u:rect(h-9,bJ-18,19,13,{fill=true,color=0});u:polyline(f);u:rect(h-2,bJ-12,5,5,{fill=true,color=0})end
end
do
local I,aW,bX,zZz=Sim.coldEnv[5907]()
zOo[71]=function(cd,ce,a9,a2,Ga)cd,ce,a9,a2=aW(cd),aW(ce),aW(a9),aW(a2)local b1=Ga and 1 or 0
bX({cd,ce,a9,a2,a9+1,a2+b1,cd+1,ce+b1,cd,ce+1+b1,a9,a2+1+b1})
end
zOo[72]=function(q)local dS=(q.mapView or 0)&47
I.plain=dS&32~=0
q.mapView=dS~=0 and dS or nil
for g=1,4 do I.on[g]=dS&(1<<(g-1))==0 end
end
zOo[73]=function()if zZz.fz20 then for B,L in pairs({zZz.fz20[1],zZz.fz20[2],zZz.dY19.img,zZz.lk11})do pcall(function()L:release()end)end end
zZz.fz20,zZz.dY19,zZz.lk11,zZz.p810=nil,nil,nil,{}
I.forget()end
zOo[74]=function(k)if k then zZz.e49=k;zZz.mH17=nil end return zZz.e49 end
end
do
local E,I,a,ag,d,mp,s,y=Sim.coldEnv[5909]()
zOo[75]=function()local k=a.Story and a.Story.lived()or 0
if k>=17 then return d(-797)end
if k>0 then return a.F(d(-798),k)end
return d(-799)end
zOo[76]=function(c,bw)I.sel=c.cells[bw and y.wardOf(bw)or 1]I.center,I.big=I.sel,false
s.home('map')end
zOo[77]=function()if a.POOL<a.RICH then return end
if s.fontAhead()then return function()s.fontAhead(true)end,'fonts','spare'end
local O=a.Log.ahead
if O and a.coldAhead(O)then return function()a.coldAhead(O,true)end,'code','spare'end
end
zOo[78]=function()if a.POOL<a.RICH or s.fontAhead()or not a.st.hero or a.st.hero.dead or not I.layered()then return end
local bM=I.next(true)if bM then return bM,d(-942),'spare'end
return mp()end
zOo[79]=function()
local b=a.st.hero
local v=b.dead
return{{'h',d(-1002)},{'t',a.F(d(-1003),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),y.name(a.st.towns[v.town]))},
{'r',d(-988),a.T(ag.edu[b.edu+1])},{'r',d(-1004),tostring(b.shifts)},{'r',d(-1005),a.money(b.cash+b.bank)},{'gap',10},{'b',d(-803),function()s.home('start')end}}
end
end
do
local A3,E,V,dH=Sim.coldEnv[5910]()
zOo[80]=function()
local f={sex=dH.dice(2),stats={2,2,2,2,2,2}}f.age=16+math.min(dH.dice(40),dH.dice(40))A3(f)for B=1,E.POINTS-12 do
local g=dH.dice(6)while f.stats[g]>=E.TOP do g=g%6+1 end
f.stats[g]=f.stats[g]+1
end
f.look=dH.random(f.sex)V.p=f
return f
end
end
do
local a,hB=Sim.coldEnv[5912]()
zOo[81]=function(K,aL,i)local O=hB:get(K)if not O or not i then return aL end
if not i.vn then
local q=a.st
q.vary=q.vary or{}local k=(q.vary[K]or-1)+1
if k>#O then k=0 end
q.vary[K],i.vn=k,k
end
return O[i.vn]or aL
end
end
do
local AR,E,ET,J,M,P,R,S,W,_,a,aC,aJ,ag,aw,bL,bg,cH,cU,d,d2,eE,iW,jR,n0,pT,rn,uF,vJ,xb,y=Sim.coldEnv[5913]()
zOo[82]=function(aq,aR)local a4,aP=a.Self.apply(aq,{town=a.st.towns[aR or S().town],unit=R,from='world',to='world',pay='story'})if not a4 then a.note(aP);return false end
return true
end
zOo[83]=function(aR,z,an,bg)return cH({civicWork=z,price=an and an*R,fame=bg,mark='generous'},aR)
end
zOo[84]=function(B,g)local b=S()if g=='cash'then return b.cash//R
elseif g=='debt'then return(b.debt or 0)//R
elseif g=='stress'then return 100-b.mood
elseif g=='weeksExp'then return b.shifts//6
elseif g=='home'or g=='startCid'then return b.born or b.town
elseif g=='edu'then return b.edu+1
elseif g=='rations'then return b.stock//2
elseif xb[g]then return b[g]end
end
zOo[85]=function(B,g,w)local b=S()if g=='cash'then
cH({cash=w-b.cash//R})elseif g=='debt'then b.debt=w>0 and w*R or nil
elseif g=='stress'then cH({mood=100-w-b.mood})elseif g=='energy'or g=='mood'then cH({[g]=w-b[g]})elseif g=='health'then cH({health=w-b.health})elseif g=='home'then b.born=w
elseif g=='edu'then b.edu=W(P(b.edu,w-1),0,3)elseif g=='rations'then cH({stock=w*2-b.stock})elseif g=='hasRec'then cH({rec=w})elseif g=='tent'and w then cH({itemId=7})elseif g=='bagType'and w>0 then a.Things.pack(w)elseif g=='meds'then for B=1,w do cH({itemId=2})end
elseif g=='housing'then if w=='none'then bL.homeless(b)end
elseif g=='noKin'then b.noKin=w;if w then bL.alone(b)end
elseif xb[g]then b[g]=w
else error('unknown story effect: '..g)end
end
zOo[86]=function(b)for j=#b.pp,1,-1 do if b.pp[j].kin then table.remove(b.pp,j)end end
if b.home and b.home.kin then b.home=nil end
end
zOo[87]=function(b)if b.home and not b.home.own then b.home=nil end end
zOo[88]=function(B,k)local b=S()if b.cash<k*R then a.note(a.F(d(-256),a.money(k*R)));return false end
cH({cash=-k})return true
end
zOo[89]=function(aR,bk)local b,c=S(),a.st.towns[aR]local al
for j=1,#c.plots do
local g,p=y.at(c,j)if g and g.cap>0 and g.cap<=8 and y.isOpen(c,j)and y.ownerOf(p)==0 then al=j;break end
end
if not al then al=y.build(c,ag.by.house,true,2)end
if not al then return end
local p=c.plots[al]a.st.outside=a.st.outside+y.numOf(p)c.plots[al]=y.setCond((p&~(255<<8))|2<<16,bk)y.touch(c)b.home={town=aR,plot=al,own=true}end
zOo[90]=function(aR)local b=S()local ae=b.home
if ae and ae.own and ae.town==aR then return{cond=y.condOf(a.st.towns[aR].plots[ae.plot])}end
end
zOo[91]=function(l)local ae=S().home
local j=l.plot or ae and ae.own and ae.town==l.home and ae.plot
local p=j and a.st.towns[l.home].plots[j]if p and y.ownerOf(p)==2 then return y.condOf(p)end
bL.close(l)a.news({'0J3','0J3'},0)
return 0
end
zOo[92]=function(l)if l.id=='rebuild'then return l.localSh or 0 end
return math.max(0,S().shifts-(l.wk or 0))end
zOo[93]=function(aH)local l=a.st.story
if l and l.id=='rebuild'and l.ch==1 and not l.pend and l.home==aH then l.localSh=(l.localSh or 0)+1 end
end
zOo[94]=function()local l=a.st.story
if l and l.id=='exile'and l.ch==1 and not l.pend then
l.wk=S().shifts
a.news({'0J4','0J4'},0)end
end
zOo[95]=function()return((S().debt or 0)+R-1)//R end
zOo[96]=function(aR)local c,ae=a.st.towns[aR],S().home
local uN=0
for j,f in ipairs(c.plots)do
if y.isOpen(c,j)and y.ownerOf(f)~=2 and not(ae and ae.plot==j)then
local g=y.at(c,j)
if g.cap>0 then uN=uN+1 end
if g.id=='clinic'or g.id=='hospital'or g.cap>0 and uN%2==0 then
y.close(c,j,'disaster')c.plots[j]=y.setCond(c.plots[j],0)end
end
end
c.projects={untilDay=a.st.day+5*336}y.touch(c)end
zOo[97]=function(aR,mP,AE)
local bt,aN,g,rv={[aR]=true},{aR},1,{}while aN[g]do
local i=aN[g];g=g+1
for B,n in ipairs(J.roadsOf(i))do
local e=n[1]==i and n[2]or n[1]if not bt[e]then
bt[e]=true;aN[#aN+1]=e
local c=a.st.towns[e]if not AE or AE(c)then rv[#rv+1]=e end
end
end
end
return rv[M(mP,#rv)]or aN[M(mP+1,#aN)]or aR
end
zOo[98]=function(d_,dT,lc,aR,B2,Ja)local b=S()for B,p in ipairs(b.pp)do
if type(p.name)=='table'and p.name[1]==d_ then p.role,p.town,p.rel=lc,aR,P(p.rel,B2);return p end
end
local ek=Ja or false
for aa in('Анна Вера Марта Марфа Мария Нина Роза'):gmatch('%S+')do if d_:find(aa,1,true)then ek=true end end
local p={name={d_,dT},role=lc,f=ek,sibling=d_:find('Сестра',1,true)and true or nil,n=1,s=1,age=30+a.hash(#d_,aR)%30,town=aR,rel=B2,
met=a.st.day,lent=0,home=0,work=0}return a.People.add(p,true)end
zOo[99]=function(aR,p)local b,c=S(),a.st.towns[aR]b.noKin=nil;b.born=aR
p.f,p.kin=true,3
for j=1,#c.plots do
local g=y.at(c,j)if g and g.cap>0 and y.isOpen(c,j)then p.home=j;b.home={town=aR,plot=j,kin=true};break end
end
end
zOo[100]=function()local b=S()return b.home and(b.home.rent or b.home.own)and b.home.town==b.town
end
zOo[101]=function()local D={};for z,c in ipairs(a.st.towns)do D[#D+1]={z,y.pop(c)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
zOo[102]=function()local D=AR()for B,i in ipairs(D)do
local c=a.st.towns[i[1]]if i[2]>0 and not y.has(c,'heal1')and#E.vacancies(c)==0 then return c.id end
end
return D[1][1]end
zOo[103]=function()local D=AR();return D[#D//3+a.rnd(P(1,#D//5))][1]end
zOo[104]=function()local al=1
for B,c in ipairs(a.st.towns)do if y.scan(c).prod>y.scan(a.st.towns[al]).prod then al=c.id end end
return al
end
zOo[105]=function(f)f.cash,f.rations,f.edu=6,4,1
d2(14)end
zOo[106]=function(f,aR)f.cash,f.rations,f.noKin=16,3,true
uF(aR,2)ET(aR)d2(8)end
zOo[107]=function(f)f.cash=110;cH({body={'legs',1},itemId=15});f.stats[6]=M(10,f.stats[6]+1)end
zOo[108]=function(f)f.cash=95;f.traits.scar=true;f.stats[2]=M(10,f.stats[2]+1)end
zOo[109]=function(f)f.cash=58;cH({body={'lungs',1}});f.meds=2;f.health=78 end
zOo[110]=function(f,aR)f.cash=40;cH({body={'ears',2}});d2(26)
cU('Мастер Аким','Master Akim',d(-1235),aR,48)end
zOo[111]=function(f,aR)f.cash=24
f.debt=180
for g=#S().pp,1,-1 do if S().pp[g].kin==2 then table.remove(S().pp,g)end end
end
zOo[112]=function(f,aR)f.cash,f.traits.record,f.noKin,f.housing=11,true,true,'none'f.stats[1]=M(10,f.stats[1]+1);f.tent=true;f.rations=3
cU('Гриша Сиплый','Hoarse Gregory',d(-1240),aR,40)end
zOo[113]=function(f,aR)f.cash,f.noKin=20,true
uF(aR,1)end
zOo[114]=function(f)f.cash,f.traits.foreign,f.noKin,f.housing=9,true,true,'none'f.tent,f.rations=true,4;f.stats[2]=M(10,f.stats[2]+1)end
zOo[115]=function(f)f.cash,f.noKin,f.housing=19,true,'none'end
zOo[116]=function(f,aR)
f.cash,f.bagType,f.rations,f.stress,f.health=22,3,5,38,80
f.stats[1],f.stats[2]=M(10,f.stats[1]+1),M(10,f.stats[2]+1);f.tent=true;f.traits.shell=true
end
zOo[117]=function(f,aR)f.cash,f.noKin,f.housing,f.bagType=46,true,'none',2
d2(16);d2(8)cU('Боцман Рябой','Pockmarked Boatswain',d(-1251),aR,42)end
zOo[118]=function(f)f.cash,f.noKin,f.outcast,f.edu=14,true,true,P(3,f.edu or 1);f.housing='none';f.stats[5]=M(10,f.stats[5]+1);cH({itemId=4})end
zOo[119]=function(f)f.cash,f.rations=12,1;f.stats[6]=M(10,f.stats[6]+2);f.mood=60;d2(18)end
zOo[120]=function(f)f.cash,f.traits.foreign,f.traits.record,f.noKin,f.housing=30,true,true,true,'none'f.edu=P(3,f.edu or 1);d2(20);f.rations=3
end
zOo[121]=function(f,aR)f.cash,f.rations,f.noKin=18,6,true
d2(24)uF(aR,5)
f.debt=140
end
zOo[122]=function()return{t={'0Ju','0Ju'},{x={'0Jv',
'0Jv'},o={{{'0Jw','0Jw'}}},aim={'0Jx','0Jx'},
start=function(l,aR)l.cid=iW(aR,2)end,done=function(f,l)return _(l.cid)end},{x={'0Jy','0Jy'},
o={{mark='greedy',{'0Jz','0Jz'},function(f)f.cash=f.cash+30 end},{mark='generous',{'0J+','0J+'},function(f,l)cU('Евсей','Yevsey',d(-1279),l.cid,62);f.hasRec=true;aw(f,10);l.n=1 end},
{{'0K0','0K0'},function(f,l)cU('Евсей','Yevsey',d(-1279),l.cid,45);d2(10);d2(6);l.n=2 end}},aim={'0K1','0K1'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0K2','0K2'},
xs={[0]={'0K3','0K3'},
[2]={'0K4','0K4'}},
o={{{'0K5','0K5'},function(f,l)f.cash=f.cash+(l.n==1 and 70 or l.n==2 and 45 or 12);aw(f,15)end}}}}end
zOo[123]=function()return{t={'0K6','0K6'},{x={'0K7',
'0K7'},o=jR,aim={'0K8','0K8'},
start=function(l,aR)l.home=aR;l.cid=iW(aR,1,function(c)return y.pop(c)>=400 end)end,done=function(f)return f.cash>=25 end},{x={'0K9',
'0K9'},o={{{'0KA','0KA'},function(f,l)if not n0(l.home,'well',20,20)then return false end
f.energy=P(5,f.energy-20);l.n=1;aw(f,10)aJ(d(-1291),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0KC','0KC'}}},aim={'0KD','0KD'},done=function(f,l)return _(l.cid)end},
{x={'0KE','0KE'},
o=jR,aim={'0KF','0KF'},weeks=4,done=function(f,l)return vJ()and eE(f,l,4)end},{x={'0KG',
'0KG'},xs={{'0KH',
'0KH'}},o={{{'0KI','0KI'},function(f,l)cU('Земляк Тихон','Tikhon from home',d(-1299),l.cid,58);aw(f,12)end},
{{'0KK','0KK'},function(f,l)if not aC(f,15)then return false end;bg(l.home,15);aw(f,18)end}}}}end
zOo[124]=function()return{t={'0KL','0KL'},{x={'0KM',
'0KM'},o={{mark='kind',{'0KN','0KN'},function(f,l)f.energy=P(5,f.energy-25);bg(l.home,8)end}},
start=function(l,aR)l.home=aR;l.cid=aR end,aim={'0KO','0KO'},weeks=3,done=function(f,l)local b=pT(l.home);return _(l.home)and eE(f,l,3)or(b and b.cond>=4)end},
{x={'0KP','0KP'},
o={{{'0KQ','0KQ'},function(f,l)if not n0(l.home,'water',15,15)then return false end end},{{'0KR','0KR'},function(f,l)if not n0(l.home,'clinic',15,15)then return false end end},
{{'0KS','0KS'},function(f,l)if not n0(l.home,'patrol',5,12)then return false end;f.stress=W(f.stress+8,0,100)end}},aim={'0KT','0KT'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and _(l.home)end},
{x={'0KU','0KU'},
o={{{'0KV','0KV'},function(f,l)bg(l.home,35);f.hasRec=true end},{{'0KW','0KW'},function(f)aw(f,20)end}}}}end
zOo[125]=function()return{t={'0KX','0KX'},
{x={'0KY','0KY'},
o={{{'0KZ','0KZ'}}},aim={'0Jx','0Jx'},start=function(l,aR)l.cid=iW(aR,1,function(c)return y.count(c,'workshop')>0 end)end,done=function(f,l)return _(l.cid)end},{x={'0Ka',
'0Ka'},o={{{'0Kb','0Kb'},function(f)d2(14);d2(10)end},
{{'0Kc','0Kc'},function(f)if not aC(f,10)then return false end
local dg,b=a.BodyParts,S()local z=dg.get(b,'legs')>=1 and 15 or dg.get(b,'ears')>=1 and 16 or dg.get(b,'lungs')>=1 and 17 or 4
cH({itemId=z})a.news({'0Kd','0Kd'},0,a.Things.name(z))
end},{{'0Ke','0Ke'},function(f,l)cU('Вера из артели','Vera of the workshop',d(-1321),l.cid,64);f.hasRec=true;aw(f,10)end}},aim={'0Kg','0Kg'},weeks=12,done=function(f,l)return eE(f,l,12)end},
{x={'0Kh','0Kh'},
o={{{'0Ki','0Ki'},function(f)local o=S().town;cU('Ученик Мишка','Misha the pupil',d(-1325),o,60);bg(o,12);aw(f,20)end},{{'0Kk','0Kk'},function(f)aw(f,10)end}}}}end
zOo[126]=function()return{t={'0Kl','0Kl'},{x={'0Km','0Km'},
o={{{'0Kn','0Kn'},function(f,l)l.n=1;bg(S().town,6);aw(f,8)end},{{'0Ko','0Ko'},function(f)d2(12)end}},aim={'0Kp','0Kp'},weeks=6,done=function(f,l)return eE(f,l,6)end},
{x={'0Kq','0Kq'},
xs={{'0Kr','0Kr'}},
o={{{'0Ks','0Ks'},function(f)if not aC(f,15)then return false end;bg(S().town,22);aw(f,8)end},{{'0Kt','0Kt'},function(f)f.hasRec=true;aw(f,4)end}},aim={'0Ku','0Ku'},
done=function()for B,p in ipairs(S().pp)do if not p.kin and p.rel>=60 then return true end end end},{x={'0Kv','0Kv'},
o={{{'0Kw','0Kw'},function(f)aw(f,25);cU('Роза','Rosa',d(-1339),S().town,62)end},{{'0Ky','0Ky'},function(f)aw(f,15);bg(S().town,8)end}}}}end
zOo[127]=function()return{t={'0Kz','0Kz'},{x={'0K+','0K+'},
start=function(l,aR)l.cid=iW(aR,1,function(c)return y.scan(c).prod==0 end)end,o={{{'0K-','0K-'}},{{'0L0','0L0'},function(f)a.note(d(-1345));aw(f,5)end}},
aim={'0KD','0KD'},done=function(f,l)return _(l.cid)end},{x={'0L2',
'0L2'},o={{{'0L3','0L3'},function()cH({health=10,mood=-2})end},
{{'0L4','0L4'},function(f)aw(f,12)end}},aim={'0L5','0L5'},days=84,here=true,done=function(f,l)return(l.localDays or 0)>=84 and _(l.cid)end},{x={'0L6',
'0L6'},o={{{'0L7','0L7'},function(f,l)a.BodyParts.set(S(),'lungs',0,true);cU('Соседка Марта','Martha next door',d(-1352),l.cid,62);aw(f,15)end},
{{'0L9','0L9'},function(f)a.BodyParts.set(S(),'lungs',0,true);aw(f,25)end}}}}end
zOo[128]=function()return{t={'0LA','0LA'},{x={'0LB',
'0LB'},o={{{'0LC','0LC'},function()d2(10)end},
{{'0LD','0LD'},function(f)d2(6);aw(f,6)end}},aim={'0LE','0LE'},done=function()return S().skill>=40 end},{x={'0LF',
'0LF'},o={{mark='kind',{'0LG','0LG'},function(f)bg(S().town,12);aw(f,14)end},
{{'0LH','0LH'},function(f)f.hasRec=true;d2(8)end}},aim={'0LI','0LI'},weeks=10,done=function(f,l)return eE(f,l,10)end},{x={'0LJ',
'0LJ'},o={{{'0LK','0LK'},function(f)aw(f,25)end},{{'0LL','0LL'},function(f)aw(f,12);d2(8)end}}}}end
zOo[129]=function()return{t={'0LM','0LM'},{x={'0LN','0LN'},
o=jR,aim={'0LO','0LO'},start=function(l,aR)l.cid=aR end,done=function()return rn()<=90 end},{x={'0LP',
'0LP'},o={{mark='crook',{'0LQ','0LQ'},function(f,l)
f.debt=0
if a.rnd(100)<=40 then cH({case={'carry',70,14,3}},l.cid);a.note(d(-1371))else a.note(d(-1372))end
end},{{'0LT','0LT'},function(f)aw(f,5);f.hasRec=true end}},aim={'0LU','0LU'},done=function()return rn()<=0 end},{x={'0LV',
'0LV'},o={{{'0LW','0LW'},function(f,l)aw(f,30);cU('Лазарь','Lazar',d(-1377),l.cid,60)end}}}}end
zOo[130]=function()return{t={'0LY','0LY'},{x={'0LZ','0LZ'},
o={{{'0La','0La'}},{{'0Lb','0Lb'},function(f,l)l.n=1;f.stress=W(f.stress+8,0,100)a.note(d(-1382))end}},
start=function(l,aR)l.cid=iW(aR,2)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},{x={'0Ld',
'0Ld'},o={{mark='honest',{'0Le','0Le'},function(f,l)cU('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1385),l.cid,58);aw(f,12);l.n=2 end},
{{'0Lg','0Lg'},function(f,l)cU('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1385),l.cid,48);f.stress=W(f.stress+6,0,100)end},{{'0Lh','0Lh'},function(f,l)if not aC(f,15)then return false end;cU('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1385),l.cid,52);aw(f,6)end}},
aim={'0Li','0Li'},weeks=8,done=function(f,l)return eE(f,l,8)end},{x={'0Lj',
'0Lj'},o={{{'0Lk','0Lk'},function(f)f.traits.shell=nil;aw(f,25)end},
{{'0Ll','0Ll'},function(f)if not aC(f,8)then return false end;f.traits.shell=nil;aw(f,22);f.hasRec=true end}}}}end
zOo[131]=function()return{t={'0Lm','0Lm'},{x={'0Ln',
'0Ln'},o=jR,start=function(l,aR)l.cid=iW(aR,2,function(c)return J.around(c,'w')>0 end)end,aim={'0Lo','0Lo'},weeks=4,done=function(f,l)return vJ()and eE(f,l,4)end},
{x={'0Lp','0Lp'},
o={{{'0Lq','0Lq'}},{ends=true,{'0Lr','0Lr'},function(f)aw(f,6)a.note(d(-1398))end}},aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},
{x={'0Lt','0Lt'},
o={{{'0Lu','0Lu'},function(f)f.cash=f.cash+65;aw(f,10)end},{{'0Lv','0Lv'},function(f,l)cU('Боцман Рябой','Pockmarked Boatswain',d(-1402),l.cid,72);bg(l.cid,25);f.cash=f.cash+20;aw(f,20)end}}}}end
zOo[132]=function()return{t={'0Lx','0Lx'},{x={'0Ly',
'0Ly'},o=jR,start=function(l,aR)l.cid=aR end,aim={'0Lz','0Lz'},weeks=10,done=function(f,l)return eE(f,l,10)end},
{x={'0L+','0L+'},
o={{{'0L-','0L-'},function(f,l)l.n=1;aw(f,6)end},{{'08J','08J'},function(f,l)l.n=2 end},{{'0M0','0M0'},function(f,l)l.n=3;f.stress=W(f.stress+10,0,100)end}},aim={'0M1','0M1'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0M2','0M2'},
xs={{'0M3','0M3'},
{'0M4','0M4'}},
o={{{'0M5','0M5'},function(f)f.cash=f.cash+150;aw(f,10)end},{{'0M6','0M6'},function(f,l)if not n0(l.cid,'gift',nil,35)then return false end;f.hasRec=true;aw(f,22)end}}}}end
zOo[133]=function()return{t={'0M7','0M7'},{x={'0M8','0M8'},
o={{{'0M9','0M9'}}},start=function(l,aR)l.cid=iW(aR,2,function(c)return y.pop(c)>=400 end)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},{x={'0MA',
'0MA'},o={{{'0MB','0MB'},function(f,l)f.cash=f.cash+28;f.energy=P(5,f.energy-20);bg(l.cid,8);l.n=1 end},
{{'0MC','0MC'},function(f,l)d2(15);f.hasRec=true;l.n=2;aw(f,8)end},{{'0MD','0MD'},function(f,l)if not aC(f,30)then return false end;l.n=3;aw(f,18)end}},aim={'0ME','0ME'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0MF','0MF'},
xs={{'0MG','0MG'},
{'0MH','0MH'},
{'0MI','0MI'}},
o={{{'0MJ','0MJ'},function(f)f.cash=f.cash+120;bg(S().town,20);aw(f,10)end},{{'0MK','0MK'},function(f)bg(S().town,35);aw(f,28)end}}}}end
end
Sim.ov=zOo error('',0)
