local zOo={}
do
local E,J,V,a,ag,d,eT,px,y=Sim.coldEnv[5899]()
zOo[1]=function(b,c,j)local g,r=y.at(c,j),V.season(c,j)local k=V.ODD*r[5]//100
a.pay({c.id,g.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})b.stock=b.stock+r[8]local l=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');l=l..d(-582)end
return l
end
zOo[2]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[3]=function()if a.Echo and a.rnd(100)<=22 then a.Echo.luxury()end end
zOo[4]=function()px(3);eT();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end
zOo[5]=function(b)eT()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end
zOo[6]=function(b)if(b.oilY or-9)>a.year()-5 then return d(-592)end end
zOo[7]=function(b)b.oilY=a.year();px(5);E.fx({mood=14});return d(-593)end
zOo[8]=function(b)px(8);eT()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end
zOo[9]=function(b,c)if not b.home.own or b.home.flat then return d(-598)end
if(b.ballD or-99)>a.st.day-60 then return d(-599)end
end
zOo[10]=function(b,c)b.ballD=a.st.day;px(15);E.fx({mood=24});eT()for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=math.min(100,f.rel+6)end end
return d(-600)
end
zOo[11]=function(b,c)if b.font and b.font[c.id]then return d(-602)end end
zOo[12]=function(b,c)b.font=b.font or{};b.font[c.id]=a.year();px(40);E.fx({mood=30})a.news({'09R','09R'},c.id,E.name(b))return d(-604)
end
zOo[13]=function(b)local A=a.month();if A<5 or A>6 then return d(-608)end;if b.dacha==a.year()then return d(-609)end end
zOo[14]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cY=E.nextTier(g,T.tier)if not cY then return d(-620)end
if a.st.day-T.asked<28 and T.asked>0 then return d(-621)end
return E.unfit(cY,c,T.plot)end
zOo[15]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cY=E.nextTier(g,T.tier)
T.asked=a.st.day
if a.rnd(100)>25+(b.skill-ag.tier[cY].skill)+a.Self.regard(c)*5+a.Perks.bonus('work')+a.Rep.hire(c,T.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(b)or 0)then return d(-622)end
T.tier=cY
a.Check.cnt('promo')return a.F(d(-623),a.T(ag.tier[cY].name),a.money(E.pay(c,cY,T.plot)))end
zOo[16]=function()E.lose({'09n','09n'});return d(-625)end
zOo[17]=function(c,j,k)return y.rentAt(c,j)*k//4 end
zOo[18]=function(b)local ae=b.home
if not(ae and ae.flat)then return 0 end
local c=a.st.towns[ae.town]local N=y.at(c,ae.plot)and V.flatPrice(c,ae.plot,ae.flat)*4//5 or 0
if N>0 then a.pay({c.id,'biz'},'hero',N,'sale')end
b.home=nil
return N
end
zOo[19]=function(b,c,j,h)local g=y.at(c,h)a.pay('hero',{c.id,'biz'},y.rentAt(c,h),'rent')V.sellFlat(b)b.home={town=c.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(g.name),a.money(y.rentAt(c,h)))
end
zOo[20]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)V.sellFlat(b)b.home={town=c.id,plot=h,own=true}if a.Bio then a.Bio.mile('home',y.pair(c))end
return a.F(d(-637),a.T(g.name))
end
zOo[21]=function(b)if not b.home.own then return d(-639)end end
zOo[22]=function(b,c)local g,f=y.at(c,b.home.plot)
local N=y.price(c,b.home.plot)*4//5
a.pay({c.id,'biz'},'hero',N,'house')c.plots[b.home.plot]=f&~(3<<16)y.touch(c)b.home=nil
return a.F(d(-640),a.money(N))end
zOo[23]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,g.cap>0 and'folk'or'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)
return a.F(d(-654),a.T(g.name))end
zOo[24]=function(b,c,j,h)local g,f=y.at(c,h or 0)if not g or y.ownerOf(f)~=2 then return d(-656)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-657)end
end
zOo[25]=function(b,c,j,h)local N=y.price(c,h)*4//5
a.pay({c.id,'biz'},'hero',N,'house')c.plots[h]=c.plots[h]&~(3<<16)y.touch(c)return a.F(d(-658),a.money(N))end
zOo[26]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=V.ownHome(c)end
if not h then return d(-660)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if not y.isOpen(c,h)then return d(-661)end
end
zOo[27]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=V.ownHome(c)end
V.sellFlat(b)b.home={town=c.id,plot=h,own=true}
if a.Bio then a.Bio.mile('home',y.pair(c))end
return d(-662)end
zOo[28]=function(b,c,j,h)local bF
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bF=n end end
if not bF then return d(-670)end
local aF,dx,ht=J.leg(bF,h.mode)if not aF then return d(-671)end
if a.st.min+aF>a.DAY then return d(-672)end
if b.cash<dx then return a.F(d(-256),a.money(dx))end
ht=E.tire(ht,not h.mode.tag)
if b.energy<ht then return d(-673)end
end
zOo[29]=function(b,c,j,h)local bF
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bF=n end end
local aF,dx,ht=J.leg(bF,h.mode)a.st.min=a.st.min+aF
if dx>0 then a.pay('hero',h.mode.tag and{c.id,'gov'}or{c.id,'folk'},dx,'fare')end
b.energy=b.energy-E.tire(ht,not h.mode.tag)E.fx({food=-aF//40})b.town=h.to
b.seen[h.to]=true
return a.F(d(-674),y.name(a.st.towns[h.to]),a.span(aF))
end
end
do
local E,Hj,a,aa,bh,d,jJ,sT,y=Sim.coldEnv[5900]()
zOo[30]=function(p,jv)local c=a.st.towns[p.town]p.home,p.work=jJ(c,a.hash(#a.T(p.name),c.id),true),0
for r in(jv or''):gmatch('%S+')do
for j=1,#c.plots do
if y.isOpen(c,j)and y.at(c,j).id==r then p.work=j;return end
end
end
end
zOo[31]=function(f)local c=a.st.towns[f.town]local F={(f.kin==1 and d(-715)or f.kin==2 and d(-716)or'')..a.F(d(-16481),f.age,y.name(c))}
F[#F+1]=f.work>0 and a.F(d(-718),a.T(y.at(c,f.work).name))or d(-719)F[#F+1]=f.home>0 and a.F(d(-720),a.T(y.at(c,f.home).name))or d(-721)
if f.lent>0 then F[#F+1]=a.F(d(-722),a.money(f.lent))end
return table.concat(F,' ')end
zOo[32]=function(b,sy)for B,f in ipairs(b.pp)do if f.kin then return end end
local ae=b.home
if not(ae and ae.kin)then return end
ae.kin=nil
local c=a.st.towns[ae.town]local g,f=y.at(c,ae.plot)if g.cap<=8 and y.isOpen(c,ae.plot)then
ae.own=true
a.st.outside=a.st.outside+y.numOf(f)c.plots[ae.plot]=(f&~(255<<8))|2<<16
y.touch(c)a.news(sy and{'41Y','41Y'}or{'0BJ','0BJ'},c.id)
else
ae.rent,ae.owe=true,0
a.news(sy and{'41Z','41Z'}or{'0BK','0BK'},c.id)
end
end
zOo[33]=function()for B,f in ipairs(a.st.hero.pp)do if f.kin==3 then return true end end end
zOo[34]=function()local q,b=a.st,a.st.hero
for k=#b.pp,1,-1 do
local f=b.pp[k]f.age=f.age+1
local c=q.towns[f.town]if f.age>62 and a.rnd(1000)<=(f.age-60)*(f.age-60)//4 then
a.news((f.mate or 0)>=3 and(f.f and{'41a','41a'}or{'41b','41b'})
or f.mate and{'41c','41c'}or f.kin==1 and{'41d','41d'}or f.kin==2 and{'41e','41e'}
or f.sibling and(f.f and{'41f','41f'}or{'41g','41g'})or{'0BM','0BM'},0,aa.pairs(f))if a.Archive then
if f.kin==2 then a.Archive.keep(2,f)elseif not f.kin and not f.mate and f.rel>=60 and q.day-(f.met or q.day)>=336 then a.Archive.keep(5,f)end
end
table.remove(b.pp,k)Hj(b,f.kin==3)elseif f.work==0 and f.age>=17 and f.age<60 and not f.kin and not f.name then
local r,B,C=y.labour(c)
if C>=r then f.work=jJ(c,f.n*7+q.day,false)else
local al,fe
for z,p in ipairs(q.towns)do
local A_,B,AZ=y.labour(p)if z~=f.town and AZ-A_>(fe or 0)then al,fe=z,AZ-A_ end
end
if al then
a.news({'0BN','0BN'},0,y.pair(q.towns[al]),aa.pairs(f))
f.town=al
f.work,f.home=jJ(q.towns[al],f.n,false),jJ(q.towns[al],f.s,true)end
end
end
end
end
zOo[35]=function(b,c,j,f)local am=bh(b,c,j,f)if am then return am end
if f.last==a.st.day then return d(-730)end
end
zOo[36]=function(b,c,j,f)sT(f,4);return a.F(d(-731),aa.name(f))end
zOo[37]=function(b,c,j,f)sT(f,10);return a.F(d(-733),aa.name(f))end
zOo[38]=function(b,c,j,f)local am=bh(b,c,j,f)
if am then return am end
if f.work==0 or not y.isOpen(c,f.work)then return d(-739)end
if f.rel<30 then return d(-736)end
end
zOo[39]=function(b,c,j,f)
local g=y.at(c,f.work)for B,w in ipairs(E.vacancies(c))do
if w.plot==f.work and not E.unfit(w.tier,c,w.plot)then
b.tried[E.vacancyKey(c,w)]=nil
return a.F(d(-740),a.T(g.name),a.Work.title(c,w.plot,w.tier))
end
end
return a.F(d(-741),a.T(g.name))end
zOo[40]=function(b,c,j,f)local am=bh(b,c,j,f)if am then return am end
if f.lent>0 then return d(-743)end
if f.rel<60 then return d(-744)end
if f.work==0 then return d(-745)end
end
zOo[41]=function(b,c,j,f)a.pay({c.id,'folk'},'hero',200,'loan');f.lent,f.lentDay=200,a.st.day
return a.F(d(-746),aa.name(f))end
zOo[42]=function(b,c,j,f)local am=bh(b,c,j,f)if am then return am end
if f.lent==0 then return d(-748)end
if b.cash<f.lent then return d(-226)end
end
zOo[43]=function(b,c,j,f)a.pay('hero',{c.id,'folk'},f.lent,'loan');f.lent=0;sT(f,5)if a.Memory then a.Memory.remember(f,'paid');a.Self.deed('honest')end
return d(-749)
end
end
do
zOo[44]=function(l)local k=7;for j=1,#(l or'')do k=(k*31+l:byte(j))%99991 end;return k end
end
do
local a,s,zZz=Sim.coldEnv[5903]()
zOo[45]=function(b2,av,fc,aX,a0)zZz.m83=0;s.go('sum',{b2,av,fc,aX,a0})end
zOo[46]=function(g)local an=s.stack[#s.stack]if g=='back'then
if an and an[1]=='map'and#s.stack==1 and a.Map and a.Map.big then a.Map.big=false;return true end
return s.back()end
if an and an[1]=='map'and a.Map and not a.Map.big then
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
local P,a6,aE,aa,aq,bv,cx,eI,e_,fl,hy,jZ,jc,m1,mA,nJ,ng,zt=Sim.coldEnv[5906]()
zOo[47]=function()eI(0.12,0.18,0.6,0.36,15,10,'u',5);bv(0.84,0.36,15);bv(0.86,0.66,14);aE({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});mA(0.08,0.1,0.94,0.92);return 34 end
zOo[48]=function()ng(0.3,0.62,0.8,8,0);ng(0.64,0.86,0.8,12,1);m1(0.8);eI(0.12,0.14,0.34,0.46,13,8,'v',1);eI(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
zOo[49]=function()for g=2,0,-1 do e_(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
aE({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aE({0.55,0.6,34,0.55,0.6,18})
eI(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
zOo[50]=function(l)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)>0 then bv(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if l%2==0 then
local h,m=aa(0.5,0.5,34);aq.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});fl(0.5,0.5,3,3,8,34)
else fl(0.5,0.5,4,1,8,44)end
e_(0.4,0.4,0.6,0.6,8,1,0);aq.disc(0.5,0.5,17);aq.disc(0.5,0.5,24)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then bv(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
zOo[51]=function()local h,m=aa(0.56,0.7,0)aq.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
aq.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})aq.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});aq.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
aE({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do aE({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
eI(0.14,0.1,0.42,0.34,10,10,'v',0);fl(0.78,0.26,3,3,0,22);return 30
end
zOo[52]=function(B,B,B,cE)if not cE then aq.smoke(0.74,0.6,38,9)end
fl(0.74,0.64,14,9,0,36);fl(0.3,0.72,14,9,0,34)e_(0.16,0.14,0.7,0.4,20,2,6);fl(0.84,0.2,3,2,0,54);return 56
end
zOo[53]=function()fl(0.48,0.48,11,13,26,40,'cone')aE({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});fl(0.48,0.48,3,3,0,26)
eI(0.1,0.16,0.26,0.24,8,6,'u',1);bv(0.84,0.82,12);bv(0.14,0.82,13);return 68
end
zOo[54]=function()for B,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=aa(o[1],o[2],5);aq.path({h-13,m,h+13,m,h,m-8,h,m+8});fl(o[1],o[2],15,15,0,5)end;eI(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
zOo[55]=function(l)for B,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=aa(o[1],o[2],0);local n=o[3]local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}aq.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;aq.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
aq.mark(c)end
return 18
end
zOo[56]=function(l)e_(0.18,0.22,0.82,0.54,60,9,7);bv(0.3,0.8,12);bv(0.7,0.82,13);aq.car(0.5,0.94,l%2==0);return 62 end
zOo[57]=function(l)e_(0.3,0.24,0.66,0.58,76,12,6,3);e_(0.16,0.18,0.86,0.76,9,1,8);aE({0.48,0.4,76,0.48,0.4,92});aq.car(0.5,0.94,l%2==0);return 92 end
zOo[58]=function()for g=0,3 do local i=0.8+g*1.57;bv(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;aq.disc(0.5,0.5,9);aq.disc(0.5,0.5,19);return 24 end
zOo[59]=function(l)local b=l%3
if b==0 then nJ(0.1,0.1,0.9,0.9,9)elseif b==1 then local c={};for g=0,9 do local w=0.1+g*0.09;local i,e=0.1,0.9;if g%2==1 then i,e=e,i end;for B,r in ipairs({i,w,0,e,w,0})do c[#c+1]=r end end;aE(c)else for g=0,2 do for p=0,2 do if(g+p)%2==0 then fl(0.22+g*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
zOo[60]=function(l)for g=0,2 do local h,m=aa(0.3+g*0.2,0.7-g*0.22+(l+g)%3*0.1,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
zOo[61]=function(ay,w,n)
local h,m=aa(ay,w,0)local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}aq.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;aq.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
aq.mark(c)end
zOo[62]=function(l,B,B,B,w)if w==2 then e_(0.3,0.3,0.7,0.66,78,12,4);bv(0.84,0.8,12);bv(0.16,0.86,13);aq.car(0.5,0.95,l%2==0);return 80
elseif w==3 then e_(0.06,0.3,0.94,0.54,40,6,11);bv(0.3,0.8,12);bv(0.7,0.84,13);aq.car(0.5,0.95,true);return 42 end
e_(0.2,0.24,0.8,0.56,54,8,7);bv(0.84,0.8,12);bv(0.5,0.86,13);aq.car(0.5,0.95,l%2==0);return 56
end
zOo[63]=function(l)for g=0,2 do local h,m=aa(0.3+g*0.2,0.86-g*0.04,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=aa(0.7,0.66,0);aq.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})aE({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});aE({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
eI(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end
zOo[64]=function(l)zt(0.68,0.72,17);zt(0.3,0.8,12)aE({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})aE({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})eI(0.62,0.14,0.28,0.3,14,8,'v',1);eI(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end
zOo[65]=function(l)for g=0,3 do local h,m=aa(0.2+g*0.2,0.92,0);aq.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=aa(0.6,0.78,0);aq.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});aq.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});aq.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
aE({0.06,0.66,0,0.94,0.66,0});for g=0,5 do aE({0.1+g*0.16,0.66,0,0.1+g*0.16,0.66,-5})end
eI(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end
zOo[66]=function(t,k)local h,m=cx.spot(k)local b=cx.cache and cx.cache.tall[k]or 20
t:polyline({h-hy+3,m,h,m-jc+3,h+hy-3,m})
for p=0,3 do t:polyline({h-hy+1+p,m,h,m+jc-1-p,h+hy-1-p,m})end
local bJ=P(jZ+24,m-b-4)local f,cp={},false
for g=0,16 do
local r=g<=7 and g or a6((7.5*7.5-(g-9)*(g-9))^0.5+0.5)if g>7 then r=P(0,r)end
local i,e=h-r,h+r
if cp then i,e=e,i end;cp=not cp
f[#f+1]=i;f[#f+1]=bJ-g;f[#f+1]=e;f[#f+1]=bJ-g
end
t:rect(h-9,bJ-18,19,13,{fill=true,color=0});t:polyline(f);t:rect(h-2,bJ-12,5,5,{fill=true,color=0})end
end
do
local I,aW,bZ,zZz=Sim.coldEnv[5907]()
zOo[67]=function(cd,ce,ba,a_,Gs)cd,ce,ba,a_=aW(cd),aW(ce),aW(ba),aW(a_)local b4=Gs and 1 or 0
bZ({cd,ce,ba,a_,ba+1,a_+b4,cd+1,ce+b4,cd,ce+1+b4,ba,a_+1+b4})
end
zOo[68]=function(q)local dV=q.mapView or 0
I.plain=dV&32~=0
q.mapView=dV~=0 and dV or nil
for g=1,4 do I.on[g]=dV&(1<<(g-1))==0 end
end
zOo[69]=function()if zZz.fB20 then for B,L in pairs({zZz.fB20[1],zZz.fB20[2],zZz.d_19.img,zZz.ll11})do pcall(function()L:release()end)end end
zZz.fB20,zZz.d_19,zZz.ll11,zZz.qg10=nil,nil,nil,{}
I.forget()end
zOo[70]=function(k)if k then zZz.e69=k;zZz.mJ17=nil end return zZz.e69 end
end
do
local E,I,a,ag,d,mr,s,y=Sim.coldEnv[5909]()
zOo[71]=function()local k=a.Story and a.Story.lived()or 0
if k>=17 then return d(-797)end
if k>0 then return a.F(d(-798),k)end
return d(-799)end
zOo[72]=function(c,bq)I.sel=c.cells[bq and y.wardOf(bq)or 1]I.center,I.big=I.sel,false
s.home('map')end
zOo[73]=function()if a.POOL<a.RICH then return end
if s.fontAhead()then return function()s.fontAhead(true)end,'fonts','spare'end
local O=a.Log.ahead
if O and a.coldAhead(O)then return function()a.coldAhead(O,true)end,'code','spare'end
end
zOo[74]=function()if a.POOL<a.RICH or s.fontAhead()or not a.st.hero or a.st.hero.dead or not I.layered()then return end
local bL=I.next(true)if bL then return bL,d(-942),'spare'end
return mr()end
zOo[75]=function()
local b=a.st.hero
local v=b.dead
return{{'h',d(-1002)},{'t',a.F(d(-1003),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),y.name(a.st.towns[v.town]))},
{'r',d(-988),a.T(ag.edu[b.edu+1])},{'r',d(-1004),tostring(b.shifts)},{'r',d(-1005),a.money(b.cash+b.bank)},{'gap',10},{'b',d(-803),function()s.home('start')end}}
end
end
do
local Bg,E,U,dH=Sim.coldEnv[5910]()
zOo[76]=function()
local f={sex=dH.dice(2),stats={2,2,2,2,2,2}}f.age=16+math.min(dH.dice(40),dH.dice(40))Bg(f)for B=1,E.POINTS-12 do
local g=dH.dice(6)while f.stats[g]>=E.TOP do g=g%6+1 end
f.stats[g]=f.stats[g]+1
end
f.look=dH.random(f.sex)U.p=f
return f
end
end
do
local a,hB=Sim.coldEnv[5912]()
zOo[77]=function(K,aL,i)local O=hB:get(K)if not O or not i then return aL end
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
local A2,E,EW,Fb,G,J,M,P,R,S,W,Z,a,aB,aJ,ag,aw,bM,bf,cK,cy,d,d3,eD,iW,jU,n5,p0,pq,uH,vM,xe,y,yc=Sim.coldEnv[5913]()
zOo[78]=function(ar,aP)local a4,aR=a.Self.apply(ar,{town=a.st.towns[aP or S().town],unit=R,from='world',to='world',pay='story'})if not a4 then a.note(aR);return false end
return true
end
zOo[79]=function(aP,z,ap,bf)return cy({civicWork=z,price=ap and ap*R,fame=bf,mark='generous'},aP)
end
zOo[80]=function(B,g)local b=S()if g=='cash'then return b.cash//R
elseif g=='debt'then return(b.debt or 0)//R
elseif g=='stress'then return 100-b.mood
elseif g=='weeksExp'then return b.shifts//6
elseif g=='home'or g=='startCid'then return b.born or b.town
elseif g=='edu'then return b.edu+1
elseif g=='rations'then return b.stock//2
elseif xe[g]then return b[g]end
end
zOo[81]=function(B,g,w)local b=S()if g=='cash'then
cy({cash=w-b.cash//R})elseif g=='debt'then b.debt=w>0 and w*R or nil
elseif g=='stress'then cy({mood=100-w-b.mood})elseif g=='energy'or g=='mood'then cy({[g]=w-b[g]})elseif g=='health'then cy({health=w-b.health})elseif g=='home'then b.born=w
elseif g=='edu'then b.edu=W(P(b.edu,w-1),0,3)elseif g=='rations'then cy({stock=w*2-b.stock})elseif g=='hasRec'then cy({rec=w})elseif g=='tent'and w then cy({itemId=7})elseif g=='bagType'and w>0 then a.Things.pack(w)elseif g=='meds'then for B=1,w do cy({itemId=2})end
elseif g=='housing'then if w=='none'then bM.homeless(b)end
elseif g=='noKin'then b.noKin=w;if w then bM.alone(b)end
elseif xe[g]then b[g]=w
else error('unknown story effect: '..g)end
end
zOo[82]=function(b)for j=#b.pp,1,-1 do if b.pp[j].kin then table.remove(b.pp,j)end end
if b.home and b.home.kin then b.home=nil end
end
zOo[83]=function(b)if b.home and not b.home.own then b.home=nil end end
zOo[84]=function(B,k)local b=S()if b.cash<k*R then a.note(a.F(d(-256),a.money(k*R)));return false end
cy({cash=-k})return true
end
zOo[85]=function(aP,bk)local b,c=S(),a.st.towns[aP]local al
for j=1,#c.plots do
local g,p=y.at(c,j)if g and g.cap>0 and g.cap<=8 and y.isOpen(c,j)and y.ownerOf(p)==0 then al=j;break end
end
if not al then al=y.build(c,ag.by.house,true,2)end
if not al then return end
local p=c.plots[al]a.st.outside=a.st.outside+y.numOf(p)c.plots[al]=y.setCond((p&~(255<<8))|2<<16,bk)y.touch(c)b.home={town=aP,plot=al,own=true}end
zOo[86]=function(aP)local b=S()local ae=b.home
if ae and ae.own and ae.town==aP then return{cond=y.condOf(a.st.towns[aP].plots[ae.plot])}end
end
zOo[87]=function(l)local ae=S().home
local j=l.plot or ae and ae.own and ae.town==l.home and ae.plot
local p=j and a.st.towns[l.home].plots[j]if p and y.ownerOf(p)==2 then return y.condOf(p)end
l.ended=true
a.news({'0J3','0J3'},0)
return 0
end
zOo[88]=function(l)if l.id=='rebuild'then return l.localSh or 0 end
return math.max(0,S().shifts-(l.wk or 0))end
zOo[89]=function(aH)local l=a.st.story
if l and l.id=='rebuild'and l.ch==1 and not l.pend and l.home==aH then l.localSh=(l.localSh or 0)+1 end
end
zOo[90]=function()local l=a.st.story
if l and l.id=='exile'and l.ch==1 and not l.pend then
l.wk=S().shifts
a.news({'0J4','0J4'},0)end
end
zOo[91]=function()return((S().debt or 0)+R-1)//R end
zOo[92]=function(aP)local c,ae=a.st.towns[aP],S().home
local uP=0
for j,f in ipairs(c.plots)do
if y.isOpen(c,j)and y.ownerOf(f)~=2 and not(ae and ae.plot==j)then
local g=y.at(c,j)
if g.cap>0 then uP=uP+1 end
if g.id=='clinic'or g.id=='hospital'or g.cap>0 and uP%2==0 then
y.close(c,j,'disaster')c.plots[j]=y.setCond(c.plots[j],0)end
end
end
c.projects={untilDay=a.st.day+5*336}y.touch(c)end
zOo[93]=function(aP,mS,AQ)
local bu,aO,g,rA={[aP]=true},{aP},1,{}while aO[g]do
local i=aO[g];g=g+1
for B,n in ipairs(J.roadsOf(i))do
local e=n[1]==i and n[2]or n[1]if not bu[e]then
bu[e]=true;aO[#aO+1]=e
local c=a.st.towns[e]if y.pop(c)>0 and(not AQ or AQ(c))then rA[#rA+1]=e end
end
end
end
return rA[M(mS,#rA)]or aO[M(mS+1,#aO)]or aP
end
zOo[94]=function(g)local aN=E.age()local e4={akim={{'41k','41k'},{'0JJ','0JJ'},64,'workshop shop market'},grisha={{'41l','41l'},{'0JO','0JO'},aN+9},
boatswain={{'41m','41m'},{'0JZ','0JZ'},52,'port fishery'},yevsey={{'41n','41n'},{'0J-','0J-'},66,'shop market cafe'},tikhon={{'41o','41o'},{'0KJ','0KJ'},aN-1,'workshop farm market'},
vera={{'41p','41p'},{'0Kf','0Kf'},44,'workshop',1},misha={{'41q','41q'},{'0Kj','0Kj'},16},rosa={{'41r','41r'},{'0Kx','0Kx'},35,'paper shop market',1},martha={{'41s','41s'},{'0L8','0L8'},57,'market farm',1},
lazar={{'41t','41t'},{'0LX','0LX'},59,'bank market'},widow={{'41u','41u'},{'0Lf','0Lf'},33,'shop market cafe',1},hans={{'41v','41v'},{'0MZ','0MZ'},54,'police townhall'},
sasha={{'41w','41w'},{'0Kj','0Kj'},13},mrn={{'41x','41x'},{'0Ns','0Ns'},71},maria={{'41y','41y'},{'0Ny','0Ny'},28,'market',1},
nina={{'41z','41z'},{'0OD','0OD'},aN+2,'shop school market',1},}return e4[g]end
zOo[95]=function(g,aP,Cf,jE)local b,o=S(),type(g)=='table'and g or yc(g)jE=jE or o[2]for B,p in ipairs(b.pp)do
if type(p.name)=='table'and p.name[1]==o[1][1]then
if p.town~=aP then p.town=aP;a.People.settle(p,o[4])end
p.role,p.rel=G(jE),P(p.rel,Cf)return p
end
end
local p={name=o[1],role=G(jE),f=o[5]and true or false,sibling=g=='nina'or nil,n=1,s=1,age=o[3],town=aP,rel=Cf,met=a.st.day,lent=0,home=0,work=0}
a.People.settle(p,o[4])return a.People.add(p,true)end
zOo[96]=function(g)local k=yc(g)[1][1]for j,p in ipairs(S().pp)do if type(p.name)=='table'and p.name[1]==k then table.remove(S().pp,j);return end end
end
zOo[97]=function(aP,p)local b,c=S(),a.st.towns[aP]
b.noKin=nil;b.born=aP
p.f,p.kin=true,3
for j=1,#c.plots do
local g=y.at(c,j)if g and g.cap>0 and y.isOpen(c,j)then p.home=j;b.home={town=aP,plot=j,kin=true};break end
end
end
zOo[98]=function()local b=S()
return b.home and(b.home.rent or b.home.own)and b.home.town==b.town
end
zOo[99]=function()local D={};for z,c in ipairs(a.st.towns)do D[#D+1]={z,y.pop(c)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
zOo[100]=function()local D=A2()for B,i in ipairs(D)do
local c=a.st.towns[i[1]]if i[2]>0 and not y.has(c,'heal1')and#E.vacancies(c)==0 then return c.id end
end
for B,i in ipairs(D)do if i[2]>0 and not y.has(a.st.towns[i[1]],'heal1')then return i[1]end end
return D[1][1]end
zOo[101]=function(aP)local function kU(c)return a.Civic.scales(c).clean end
local al,an=nil,nil
local aN=kU(a.st.towns[aP])local function l7(c)return y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0 end
local bS=iW(aP,1,function(c)return not l7(c)and kU(c)>aN end)if bS~=aP and not l7(a.st.towns[bS])and kU(a.st.towns[bS])>aN then return bS end
for z,c in ipairs(a.st.towns)do
local o=kU(c)-(l7(c)and 5 or 0)if z~=aP and y.pop(c)>0 and(not an or o>an)then al,an=z,o end
end
return al or bS
end
zOo[102]=function()local D=A2();return D[#D//3+a.rnd(P(1,#D//5))][1]end
zOo[103]=function()local al=1
for B,c in ipairs(a.st.towns)do if y.scan(c).prod>y.scan(a.st.towns[al]).prod then al=c.id end end
return al
end
zOo[104]=function(f)f.cash,f.rations,f.edu=6,4,1
d3(14)end
zOo[105]=function(f,aP)f.cash,f.rations,f.noKin=16,3,true
uH(aP,2)Fb(aP)d3(8)end
zOo[106]=function(f)f.cash=110;cy({body={'legs',1},itemId=15});f.stats[6]=M(10,f.stats[6]+1)end
zOo[107]=function(f)f.cash=95;f.traits.scar=true;f.stats[2]=M(10,f.stats[2]+1)end
zOo[108]=function(f)f.cash=58;cy({body={'lungs',1}});f.meds=2;f.health=78 end
zOo[109]=function(f,aP)f.cash=40;cy({body={'ears',2}});d3(26)
a.School.tutor(cK('akim',aP,48),7,1200)end
zOo[110]=function(f,aP)f.cash=24
f.debt=180
for g=#S().pp,1,-1 do if S().pp[g].kin==2 then table.remove(S().pp,g)end end
end
zOo[111]=function(f,aP)f.cash,f.traits.record,f.noKin,f.housing=11,true,true,'none'f.stats[1]=M(10,f.stats[1]+1);f.tent=true;f.rations=3
cK('grisha',aP,40)end
zOo[112]=function(f,aP)f.cash,f.noKin=20,true
uH(aP,1)end
zOo[113]=function(f)f.cash,f.traits.foreign,f.noKin,f.housing=9,true,true,'none'f.tent,f.rations=true,4;f.stats[2]=M(10,f.stats[2]+1)
end
zOo[114]=function(f)f.cash,f.noKin,f.housing=19,true,'none'end
zOo[115]=function(f,aP)f.cash,f.bagType,f.rations,f.stress,f.health=22,3,5,38,80
f.stats[1],f.stats[2]=M(10,f.stats[1]+1),M(10,f.stats[2]+1);f.tent=true;f.traits.shell=true
end
zOo[116]=function(f,aP)f.cash,f.noKin,f.housing,f.bagType=46,true,'none',2
d3(16);d3(8)
cK('boatswain',aP,42)end
zOo[117]=function(f)f.cash,f.noKin,f.outcast,f.edu=14,true,true,P(3,f.edu or 1);f.housing='none';f.stats[5]=M(10,f.stats[5]+1);cy({itemId=4})end
zOo[118]=function(f)f.cash,f.rations=12,1;f.stats[6]=M(10,f.stats[6]+2);f.mood=60;d3(18)end
zOo[119]=function(f)f.cash,f.traits.foreign,f.traits.record,f.noKin,f.housing=30,true,true,true,'none'
f.edu=P(3,f.edu or 1);d3(20);f.rations=3
end
zOo[120]=function(f,aP)
f.cash,f.rations,f.noKin=18,6,true
d3(24)uH(aP,5)f.debt=140
end
zOo[121]=function()return{t={'0Ju','0Ju'},{x={'0Jv',
'0Jv'},o={{{'0Jw','0Jw'}}},aim={'0Jx','0Jx'},
start=function(l,aP)l.cid=iW(aP,2)end,done=function(f,l)return Z(l.cid)end},{x={'0Jy','0Jy'},
o={{mark='greedy',{'0Jz','0Jz'},function(f)f.cash=f.cash+30 end},{mark='generous',{'0J+','0J+'},function(f,l)cK('yevsey',l.cid,62);f.hasRec=true;aw(f,10);l.n=1 end},{{'0K0','0K0'},function(f,l)a.School.tutor(cK('yevsey',l.cid,45),20,800);d3(10);d3(6);l.n=2 end}},
aim={'0K1','0K1'},days=56,done=function(f,l)if a.st.day-l.day<56 then return false end;if Z(l.cid)then l.n=(l.n or 0)+10 end return true end},{x={'0K2',
'0K2'},xs={[0]={'420',
'420'},[2]={'0K4',
'0K4'},[10]={'421',
'421'},
[11]={'422','422'},
[12]={'423','423'}},
o={{{'0K5','0K5'},function(f,l)local k=(l.n or 0)%10;f.cash=f.cash+(k==1 and 70 or k==2 and 45 or 12);aw(f,15)end}}}}end
zOo[122]=function()return{t={'0K6','0K6'},{x={'424',
'424'},o=jU,aim={'0K8','0K8'},
start=function(l,aP)l.home=aP;l.cid=iW(aP,1,function(c)return y.pop(c)>=400 end)end,done=function(f)return f.cash>=25 end},{x={'0K9',
'0K9'},o={{{'0KA','0KA'},function(f,l)if not n5(l.home,'well',20,20)then return false end
f.energy=P(5,f.energy-20);l.n=1;aw(f,10)aJ(d(-1291),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0KC','0KC'}}},aim={'0KD','0KD'},done=function(f,l)return Z(l.cid)end},
{x={'0KE','0KE'},
o=jU,aim={'0KF','0KF'},weeks=4,done=function(f,l)return vM()and eD(f,l,4)end},{x={'0KG',
'0KG'},xs={{'0KH',
'0KH'}},o={{{'0KI','0KI'},function(f,l)cK('tikhon',l.cid,58);aw(f,12)end},
{{'0KK','0KK'},function(f,l)if not aB(f,15)then return false end;bf(l.home,15);aw(f,18)end}}}}end
zOo[123]=function()return{t={'0KL','0KL'},{x={'0KM',
'0KM'},o={{mark='kind',{'0KN','0KN'},function(f,l)f.energy=P(5,f.energy-25);bf(l.home,8)end}},
start=function(l,aP)l.home=aP;l.cid=aP end,aim={'0KO','0KO'},weeks=3,done=function(f,l)local b=p0(l.home);return Z(l.home)and eD(f,l,3)or(b and b.cond>=4)end},
{x={'0KP','0KP'},
o={{{'0KQ','0KQ'},function(f,l)if not n5(l.home,'water',15,15)then return false end end},{{'0KR','0KR'},function(f,l)if not n5(l.home,'clinic',15,15)then return false end end},
{{'0KS','0KS'},function(f,l)if not n5(l.home,'patrol',5,12)then return false end;f.stress=W(f.stress+8,0,100)end}},aim={'0KT','0KT'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and Z(l.home)end},
{x={'0KU','0KU'},
o={{{'0KV','0KV'},function(f,l)bf(l.home,35);f.hasRec=true end},{{'0KW','0KW'},function(f)aw(f,20)end}}}}end
zOo[124]=function()return{t={'0KX','0KX'},
{x={'0KY','0KY'},
o={{{'0KZ','0KZ'}}},aim={'0Jx','0Jx'},start=function(l,aP)l.cid=iW(aP,1,function(c)return y.count(c,'workshop')>0 end)end,done=function(f,l)return Z(l.cid)end},{x={'0Ka',
'0Ka'},o={{{'0Kb','0Kb'},function(f)a.Body.gain(4,900);a.note(d(-16472));d3(14);d3(10)end},
{{'0Kc','0Kc'},function(f)if not aB(f,10)then return false end
local di,b=a.BodyParts,S()local z=di.get(b,'legs')>=1 and 15 or di.get(b,'ears')>=1 and 16 or di.get(b,'lungs')>=1 and 17 or 4
for B,g in ipairs({z,5,17,4})do z=g;if(b.things and b.things[g]or 0)==0 then break end end
cy({itemId=z})a.news({'0Kd','0Kd'},0,a.Things.name(z))end},{{'0Ke','0Ke'},function(f,l)cK('vera',l.cid,64);f.hasRec=true;aw(f,10)end}},aim={'0Kg','0Kg'},weeks=12,done=function(f,l)return eD(f,l,12)end},
{x={'0Kh','0Kh'},
o={{{'0Ki','0Ki'},function(f)local o=S().town;cK('misha',o,60);bf(o,12);aw(f,20)end},{{'0Kk','0Kk'},function(f)aw(f,10)end}}}}end
zOo[125]=function()return{t={'0Kl','0Kl'},
{x={'0Km','0Km'},
o={{{'0Kn','0Kn'},function(f,l)l.n=1;cK('rosa',S().town,40);bf(S().town,6);aw(f,8)end},{{'0Ko','0Ko'},function(f)a.School.tutor(cK('rosa',S().town,40),23,600);d3(12)end}},
aim={'0Kp','0Kp'},weeks=6,done=function(f,l)return eD(f,l,6)end},{x={'0Kq',
'0Kq'},xs={{'0Kr',
'0Kr'}},o={{{'0Ks','0Ks'},function(f)if not aB(f,15)then return false end;bf(S().town,22);aw(f,8)end},
{{'0Kt','0Kt'},function(f)f.hasRec=true;aw(f,4)end}},aim={'0Ku','0Ku'},done=function()for B,p in ipairs(S().pp)do if not p.kin and p.rel>=60 then return true end end end},
{x={'0Kv','0Kv'},
o={{{'0Kw','0Kw'},function(f)aw(f,25);cK('rosa',S().town,62)end},{{'0Ky','0Ky'},function(f)aw(f,15);bf(S().town,8)end}}}}end
zOo[126]=function()return{t={'0Kz','0Kz'},
{x={'0K+','0K+'},
start=function(l,aP)l.cid1=aP;l.cid=EW(aP)end,o={{{'0K-','0K-'}},{{'0L0','0L0'},function(f)a.note(d(-1345));aw(f,5)end}},
aim={'0KD','0KD'},done=function(f,l)return Z(l.cid)end},{x={'0L2',
'0L2'},o={{{'0L3','0L3'},function()cy({health=10,mood=-2})end},
{{'0L4','0L4'},function(f)aw(f,12)end}},aim={'0L5','0L5'},days=84,here=true,done=function(f,l)return(l.localDays or 0)>=84 and Z(l.cid)end},{x={'0L6',
'0L6'},o={{{'0L7','0L7'},function(f,l)a.BodyParts.set(S(),'lungs',0,true);cK('martha',l.cid,62);aw(f,15)end},
{{'0L9','0L9'},function(f)a.BodyParts.set(S(),'lungs',0,true);aw(f,25)end}}}}end
zOo[127]=function()return{t={'0LA','0LA'},{x={'0LB',
'0LB'},o={{{'0LC','0LC'},function()d3(10)end},
{{'0LD','0LD'},function(f)d3(6);aw(f,6)end}},aim={'0LE','0LE'},done=function()return S().skill>=40 end},{x={'0LF',
'0LF'},o={{mark='kind',{'0LG','0LG'},function(f)bf(S().town,12);aw(f,14)end},
{{'0LH','0LH'},function(f)f.hasRec=true;d3(8)end}},aim={'0LI','0LI'},weeks=10,done=function(f,l)return eD(f,l,10)end},{x={'0LJ',
'0LJ'},o={{{'0LK','0LK'},function(f)cy({itemId=5});aw(f,25)end},{{'0LL','0LL'},function(f)cy({itemId=5});aw(f,12);d3(8)end}}}}end
zOo[128]=function()return{t={'0LM','0LM'},{x={'425','425'},
o=jU,aim={'0LO','0LO'},start=function(l,aP)l.cid=aP end,done=function()return pq()<=90 end},{x={'0LP',
'0LP'},o={{mark='crook',{'0LQ','0LQ'},function(f,l)
f.debt=0
if a.rnd(100)<=40 then cy({case={'carry',70,14,3}},l.cid);a.note(d(-1371))else a.note(d(-1372))end
end},{{'0LT','0LT'},function(f)aw(f,5);f.hasRec=true end}},aim={'0LU','0LU'},done=function()return pq()<=0 end},{x={'0LV',
'0LV'},o={{{'0LW','0LW'},function(f,l)aw(f,30);cK('lazar',l.cid,60)end}}}}end
zOo[129]=function()return{t={'0LY','0LY'},{x={'0LZ','0LZ'},
o={{{'0La','0La'}},{{'0Lb','0Lb'},function(f,l)l.n=1;f.stress=W(f.stress+8,0,100)a.note(d(-1382))end}},
start=function(l,aP)l.cid=iW(aP,2)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},{x={'0Ld',
'0Ld'},o={{mark='honest',{'0Le','0Le'},function(f,l)cK('widow',l.cid,58);aw(f,12);l.n=2 end},
{{'0Lg','0Lg'},function(f,l)cK('widow',l.cid,48);f.stress=W(f.stress+6,0,100)end},{{'0Lh','0Lh'},function(f,l)if not aB(f,15)then return false end;cK('widow',l.cid,52);aw(f,6)end}},
aim={'0Li','0Li'},weeks=8,done=function(f,l)return eD(f,l,8)end},{x={'0Lj',
'0Lj'},o={{{'0Lk','0Lk'},function(f)f.traits.shell=nil;aw(f,25)end},
{{'0Ll','0Ll'},function(f)if not aB(f,8)then return false end;f.traits.shell=nil;aw(f,22);f.hasRec=true end}}}}end
zOo[130]=function()return{t={'0Lm','0Lm'},{x={'0Ln',
'0Ln'},o=jU,start=function(l,aP)l.cid=iW(aP,2,function(c)return J.around(c,'w')>0 end)end,aim={'0Lo','0Lo'},weeks=4,done=function(f,l)return vM()and eD(f,l,4)end},
{x={'0Lp','0Lp'},
o={{{'0Lq','0Lq'}},{ends=true,{'0Lr','0Lr'},function(f)aw(f,6)a.note(d(-1398))end}},aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},
{x={'0Lt','0Lt'},
o={{{'0Lu','0Lu'},function(f)f.cash=f.cash+65;aw(f,10)end},{{'0Lv','0Lv'},function(f,l)cK('boatswain',l.cid,72,{'0Lw','0Lw'});bf(l.cid,25);f.cash=f.cash+20;aw(f,20)end}}}}end
zOo[131]=function()return{t={'0Lx','0Lx'},{x={'0Ly',
'0Ly'},o=jU,start=function(l,aP)l.cid=aP end,aim={'0Lz','0Lz'},weeks=10,done=function(f,l)return eD(f,l,10)end},
{x={'0L+','0L+'},
o={{{'0L-','0L-'},function(f,l)l.n=1;aw(f,6)end},{{'08J','08J'},function(f,l)l.n=2 end},{{'0M0','0M0'},function(f,l)l.n=3;f.stress=W(f.stress+10,0,100)end}},aim={'0M1','0M1'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0M2','0M2'},
xs={{'0M3','0M3'},
{'0M4','0M4'}},
o={{{'0M5','0M5'},function(f)f.cash=f.cash+150;aw(f,10)end},{{'0M6','0M6'},function(f,l)if not n5(l.cid,'gift',nil,35)then return false end;f.hasRec=true;aw(f,22)end}}}}end
end
Sim.ov=zOo error('',0)
