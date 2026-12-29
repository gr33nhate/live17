local zOo={}
do
local C0,E,a,a3,ac,cM,eX,h5=Sim.coldEnv[5895]()
zOo[1]=function(b,z,cv,hd)local e=ac(b)local aG=e[z]or 0
if cv==aG or(cv<aG and not hd)then return false end
local f=a3(z)local q=f.st
for B,l in ipairs({{q[aG+1],1},{q[cv+1],-1}})do
local v=l[1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+l[2]*v[j+1],1,10)end
end
e[z]=cv>0 and cv or nil
if b.aid and b.aid[z]then
local ld=a3(z)if ld.aid and aG>0 and aG<=ld.aid[1]then local v=q[aG+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]-v[j+1],1,10)end end
if cv>(ld.aid and ld.aid[1]or 0)or cv<aG then b.aid[z]=nil
else local v=q[cv+1];for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end end
end
return true
end
zOo[2]=function(b,z)ac(b)if b.aid[z]then return end
b.aid[z]=true
local f,w=a3(z),cM.get(b,z)
if f.aid and w>0 and w<=f.aid[1]then
local v=f.st[w+1]for j=1,#v,2 do b.stats[v[j]]=a.clamp(b.stats[v[j]]+v[j+1],1,10)end
end
end
zOo[3]=function(b,z)local f=a3(z);return f.lv[cM.get(b,z)+1]end
zOo[4]=function()local b=a.st and a.st.hero
if not b or b.dead then return end
local i=E.age()local ii=function(f)a.news(f,0)end
if i>=40 and cM.get(b,'eyes')==0 and eX(i>=55 and 120 or 60)then
cM.set(b,'eyes',1);ii({'03S','03S'})end
if i>=60 and cM.get(b,'ears')==0 and eX(i>=72 and 90 or 40)then
cM.set(b,'ears',1);ii({'03T','03T'})end
local T=b.job
local g=T and a.Town.at(a.st.towns[T.town],T.plot)local Ft=g and C0[g.id]
if i>=45 and cM.get(b,'lungs')<2 and eX((Ft and 25 or 4)*(cM.get(b,'lungs')+1))then
cM.set(b,'lungs',2);ii({'03U','03U'})
end
end
zOo[5]=function(z,cv)
local f=h5[z]return{f.n[1]..': '..f.lv[cv+1][1],f.n[2]..': '..f.lv[cv+1][2]}end
end
do
local E,J,V,a,ag,d,eW,pB,y=Sim.coldEnv[5900]()
zOo[6]=function(b)if b.skill<30 then b.skill=b.skill+1 end;return d(-493)end
zOo[7]=function(b)if b.ill then b.ill=nil;E.fx({health=6});return d(-507)end
E.fx({health=10});return d(-508)
end
zOo[8]=function(b)b.ill=nil
for B=1,5 do
if b.dead then break end
E.fx({food=40,health=5});E.night('ward')end
return d(-511)end
zOo[9]=function(b,c,j,h)a.pay('hero','bank',h,'deposit');return a.F(d(-522),a.money(b.bank))end
zOo[10]=function(b,c,j,h)if(h or 0)<=0 or b.bank<h then return d(-524)end end
zOo[11]=function(b,c,j,h)a.pay('bank','hero',h,'deposit');return a.F(d(-525),a.money(b.bank))end
zOo[12]=function(b)b.paper=a.st.day//7;return d(-527)end
zOo[13]=function(b,c,j,f)if not f or not f.rel then return d(-532)end
if f.town==c.id then return d(-533)end
if not y.has(a.st.towns[f.town],'mail')then return d(-534)end
if f.last==a.st.day then return d(-535)end
end
zOo[14]=function(b,c,j,f)f.rel=a.clamp(f.rel+3,0,100);f.last=a.st.day;return a.F(d(-536),a.People.name(f))end
zOo[15]=function(b)if a.weekday()==7 then return d(-539)end
if b.ill then return d(-540)end
if b.clean<10 then return d(-541)end
end
zOo[16]=function(b,c)local T=b.job
local g=y.at(c,T.plot)T.due=T.due+(a.Work and a.Work.shiftPay(b,T)or E.pay(c,T.tier,T.plot)//6)b.did.shift=a.st.day
b.shifts=b.shifts+1
if a.Story then a.Story.shift(c.id)end
if b.skill<ag.tier[T.tier].top and b.mood>=15 and b.shifts%((8-E.q(3))*T.tier)==0 then b.skill=b.skill+1 end
E.fx({food=-10,mood=-2,clean=-5})if g.risk and a.rnd(10000)<=a.risk(g.risk*2)then
E.fx({health=-25},'work')a.news({'08U','08U'},b.town)return d(-543)
end
return a.F(d(-544),a.money(T.due))end
zOo[17]=function(b,c,j)local g,r=y.at(c,j),V.season(c,j)local k=V.ODD*r[5]//100
a.pay({c.id,g.pub and'gov'or'biz'},'hero',k,'wages')
E.fx({food=r[6]-6,mood=r[7],clean=-5})b.stock=b.stock+r[8]local l=a.T(r[3])..'. '..a.T(r[4])..' '..a.F(d(-580),a.money(k))..(r[8]>0 and a.F(d(-581),r[8])or'')if(r[9]or 0)>0 and a.rnd(100)<=r[9]then E.fx({health=-7},'work');l=l..d(-582)end
return l
end
zOo[18]=function(k)a.Self.fame(a.st.hero.town,k)end
zOo[19]=function()if a.Echo and a.rnd(100)<=22 then a.Echo.luxury()end end
zOo[20]=function()pB(3);eW();return a.T(({{'098','098'},{'099','099'}})[a.rnd(2)])end
zOo[21]=function(b)eW()if a.rnd(100)<=13+a.Hero.q(6)*3 then a.pay('world','hero',1600*6,'win');return a.F(d(-587),a.money(9600))end
return d(-588)end
zOo[22]=function(b)if(b.oilY or-9)>a.year()-5 then return d(-592)end end
zOo[23]=function(b)b.oilY=a.year();pB(5);E.fx({mood=14});return d(-593)end
zOo[24]=function(b)pB(8);eW()if a.rnd(100)<=8 then E.fx({health=-12},'road');return d(-595)end
E.fx({mood=26});return d(-596)end
zOo[25]=function(b,c)if not b.home.own or b.home.flat then return d(-598)end
if(b.ballD or-99)>a.st.day-60 then return d(-599)end
end
zOo[26]=function(b,c)b.ballD=a.st.day;pB(15);E.fx({mood=24});eW()for B,f in ipairs(b.pp)do if f.town==c.id then f.rel=math.min(100,f.rel+6)end end
return d(-600)
end
zOo[27]=function(b,c)if b.font and b.font[c.id]then return d(-602)end end
zOo[28]=function(b,c)b.font=b.font or{};b.font[c.id]=a.year();pB(40);E.fx({mood=30})a.news({'09R','09R'},c.id,E.name(b))return d(-604)
end
zOo[29]=function(b)local A=a.month();if A<5 or A>6 then return d(-608)end;if b.dacha==a.year()then return d(-609)end end
zOo[30]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cY=E.nextTier(g,T.tier)if not cY then return d(-620)end
if a.st.day-T.asked<28 and T.asked>0 then return d(-621)end
return E.unfit(cY,c,T.plot)end
zOo[31]=function(b,c)local T=b.job
local g=y.at(c,T.plot)local cY=E.nextTier(g,T.tier)
T.asked=a.st.day
if a.rnd(100)>25+(b.skill-ag.tier[cY].skill)+a.Self.regard(c)*5+a.Perks.bonus('work')+a.Rep.hire(c,T.plot)//2+a.Check.q(10)*3+(a.Career and a.Career.support(b)or 0)then return d(-622)end
T.tier=cY
a.Check.cnt('promo')return a.F(d(-623),a.T(ag.tier[cY].name),a.money(E.pay(c,cY,T.plot)))end
zOo[32]=function()E.lose({'09n','09n'});return d(-625)end
zOo[33]=function(c,j,k)return y.rentAt(c,j)*k//4 end
zOo[34]=function(b)local ae=b.home
if not(ae and ae.flat)then return 0 end
local c=a.st.towns[ae.town]local O=y.at(c,ae.plot)and V.flatPrice(c,ae.plot,ae.flat)*4//5 or 0
if O>0 then a.pay({c.id,'biz'},'hero',O,'sale')end
b.home=nil
return O
end
zOo[35]=function(b,c,j,h)local g=y.at(c,h)a.pay('hero',{c.id,'biz'},y.rentAt(c,h),'rent')V.sellFlat(b)b.home={town=c.id,plot=h,rent=true,owe=0}return a.F(d(-631),a.T(g.name),a.money(y.rentAt(c,h)))
end
zOo[36]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)V.sellFlat(b)b.home={town=c.id,plot=h,own=true}if a.Bio then a.Bio.mile('home',y.pair(c))end
return a.F(d(-637),a.T(g.name))
end
zOo[37]=function(b)if not b.home.own then return d(-639)end end
zOo[38]=function(b,c)local g,f=y.at(c,b.home.plot)
local O=y.price(c,b.home.plot)*4//5
a.pay({c.id,'biz'},'hero',O,'house')c.plots[b.home.plot]=f&~(3<<16)y.touch(c)b.home=nil
return a.F(d(-640),a.money(O))end
zOo[39]=function(b,c,j,h)local g,f=y.at(c,h)a.pay('hero',{c.id,g.cap>0 and'folk'or'biz'},y.price(c,h),'house')c.plots[h]=f|2<<16
y.touch(c)
return a.F(d(-654),a.T(g.name))end
zOo[40]=function(b,c,j,h)local g,f=y.at(c,h or 0)if not g or y.ownerOf(f)~=2 then return d(-656)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-657)end
end
zOo[41]=function(b,c,j,h)local O=y.price(c,h)*4//5
a.pay({c.id,'biz'},'hero',O,'house')c.plots[h]=c.plots[h]&~(3<<16)y.touch(c)return a.F(d(-658),a.money(O))end
zOo[42]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=V.ownHome(c)end
if not h then return d(-660)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if not y.isOpen(c,h)then return d(-661)end
end
zOo[43]=function(b,c,j,h)local g,f
if h then g,f=y.at(c,h)end
if not(g and g.cap>0 and y.ownerOf(f)==2)then h=V.ownHome(c)end
V.sellFlat(b)b.home={town=c.id,plot=h,own=true}
if a.Bio then a.Bio.mile('home',y.pair(c))end
return d(-662)end
zOo[44]=function(b,c,j,h)local bH
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bH=n end end
if not bH then return d(-670)end
local aF,dB,hw=J.leg(bH,h.mode)if not aF then return d(-671)end
if a.st.min+aF>a.DAY then return d(-672)end
if b.cash<dB then return a.F(d(-256),a.money(dB))end
hw=E.tire(hw,not h.mode.tag)
if b.energy<hw then return d(-673)end
end
zOo[45]=function(b,c,j,h)local bH
for B,n in ipairs(J.roadsOf(c.id))do if n[1]==h.to or n[2]==h.to then bH=n end end
local aF,dB,hw=J.leg(bH,h.mode)a.st.min=a.st.min+aF
if dB>0 then a.pay('hero',h.mode.tag and{c.id,'gov'}or{c.id,'folk'},dB,'fare')end
b.energy=b.energy-E.tire(hw,not h.mode.tag)E.fx({food=-aF//40})b.town=h.to
b.seen[h.to]=true
return a.F(d(-674),y.name(a.st.towns[h.to]),a.span(aF))
end
end
do
local E,Hn,a,aa,bj,d,jN,sV,y=Sim.coldEnv[5901]()
zOo[46]=function(p,jz)local c=a.st.towns[p.town]p.home,p.work=jN(c,a.hash(#a.T(p.name),c.id),true),0
for r in(jz or''):gmatch('%S+')do
for j=1,#c.plots do
if y.isOpen(c,j)and y.at(c,j).id==r then p.work=j;return end
end
end
end
zOo[47]=function(f)local c=a.st.towns[f.town]local F={(f.kin==1 and d(-715)or f.kin==2 and d(-716)or'')..a.F(d(-16481),f.age,y.name(c))}
F[#F+1]=f.work>0 and a.F(d(-718),a.T(y.at(c,f.work).name))or d(-719)F[#F+1]=f.home>0 and a.F(d(-720),a.T(y.at(c,f.home).name))or d(-721)
if f.lent>0 then F[#F+1]=a.F(d(-722),a.money(f.lent))end
return table.concat(F,' ')end
zOo[48]=function(b,sA)for B,f in ipairs(b.pp)do if f.kin then return end end
local ae=b.home
if not(ae and ae.kin)then return end
ae.kin=nil
local c=a.st.towns[ae.town]local g,f=y.at(c,ae.plot)if g.cap<=8 and y.isOpen(c,ae.plot)then
ae.own=true
a.st.outside=a.st.outside+y.numOf(f)c.plots[ae.plot]=(f&~(255<<8))|2<<16
y.touch(c)a.news(sA and{'41Y','41Y'}or{'0BJ','0BJ'},c.id)
else
ae.rent,ae.owe=true,0
a.news(sA and{'41Z','41Z'}or{'0BK','0BK'},c.id)
end
end
zOo[49]=function()for B,f in ipairs(a.st.hero.pp)do if f.kin==3 then return true end end end
zOo[50]=function()local q,b=a.st,a.st.hero
for k=#b.pp,1,-1 do
local f=b.pp[k]f.age=f.age+1
local c=q.towns[f.town]if f.age>62 and a.rnd(1000)<=(f.age-60)*(f.age-60)//4 then
a.news((f.mate or 0)>=3 and(f.f and{'41a','41a'}or{'41b','41b'})
or f.mate and{'41c','41c'}or f.kin==1 and{'41d','41d'}or f.kin==2 and{'41e','41e'}
or f.sibling and(f.f and{'41f','41f'}or{'41g','41g'})or{'0BM','0BM'},0,aa.pairs(f))if a.Archive then
if f.kin==2 then a.Archive.keep(2,f)elseif not f.kin and not f.mate and f.rel>=60 and q.day-(f.met or q.day)>=336 then a.Archive.keep(5,f)end
end
table.remove(b.pp,k)Hn(b,f.kin==3)elseif f.work==0 and f.age>=17 and f.age<60 and not f.kin and not f.name then
local r,B,C=y.labour(c)
if C>=r then f.work=jN(c,f.n*7+q.day,false)else
local am,fh
for z,p in ipairs(q.towns)do
local A2,B,A1=y.labour(p)if z~=f.town and A1-A2>(fh or 0)then am,fh=z,A1-A2 end
end
if am then
a.news({'0BN','0BN'},0,y.pair(q.towns[am]),aa.pairs(f))
f.town=am
f.work,f.home=jN(q.towns[am],f.n,false),jN(q.towns[am],f.s,true)end
end
end
end
end
zOo[51]=function(b,c,j,f)local an=bj(b,c,j,f)if an then return an end
if f.last==a.st.day then return d(-730)end
end
zOo[52]=function(b,c,j,f)sV(f,4);return a.F(d(-731),aa.name(f))end
zOo[53]=function(b,c,j,f)sV(f,10);return a.F(d(-733),aa.name(f))end
zOo[54]=function(b,c,j,f)local an=bj(b,c,j,f)
if an then return an end
if f.work==0 or not y.isOpen(c,f.work)then return d(-739)end
if f.rel<30 then return d(-736)end
end
zOo[55]=function(b,c,j,f)
local g=y.at(c,f.work)for B,w in ipairs(E.vacancies(c))do
if w.plot==f.work and not E.unfit(w.tier,c,w.plot)then
b.tried[E.vacancyKey(c,w)]=nil
return a.F(d(-740),a.T(g.name),a.Work.title(c,w.plot,w.tier))
end
end
return a.F(d(-741),a.T(g.name))end
zOo[56]=function(b,c,j,f)local an=bj(b,c,j,f)if an then return an end
if f.lent>0 then return d(-743)end
if f.rel<60 then return d(-744)end
if f.work==0 then return d(-745)end
end
zOo[57]=function(b,c,j,f)a.pay({c.id,'folk'},'hero',200,'loan');f.lent,f.lentDay=200,a.st.day
return a.F(d(-746),aa.name(f))end
zOo[58]=function(b,c,j,f)local an=bj(b,c,j,f)if an then return an end
if f.lent==0 then return d(-748)end
if b.cash<f.lent then return d(-226)end
end
zOo[59]=function(b,c,j,f)a.pay('hero',{c.id,'folk'},f.lent,'loan');f.lent=0;sV(f,5)if a.Memory then a.Memory.remember(f,'paid');a.Self.deed('honest')end
return d(-749)
end
end
do
zOo[60]=function(l)local k=7;for j=1,#(l or'')do k=(k*31+l:byte(j))%99991 end;return k end
end
do
local a,s,zZz=Sim.coldEnv[5904]()
zOo[61]=function(b3,av,ff,aY,a0)zZz.na3=0;s.go('sum',{b3,av,ff,aY,a0})end
zOo[62]=function(g)local al=s.stack[#s.stack]if g=='back'then
if al and al[1]=='map'and#s.stack==1 and a.Map and a.Map.big then a.Map.big=false;return true end
return s.back()end
if al and al[1]=='map'and a.Map and not a.Map.big then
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
local N,a7,aE,aa,aq,by,cx,e2,eN,fo,hB,j2,jf,m3,mE,nL,ni,zv=Sim.coldEnv[5907]()
zOo[63]=function()eN(0.12,0.18,0.6,0.36,15,10,'u',5);by(0.84,0.36,15);by(0.86,0.66,14);aE({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});mE(0.08,0.1,0.94,0.92);return 34 end
zOo[64]=function()ni(0.3,0.62,0.8,8,0);ni(0.64,0.86,0.8,12,1);m3(0.8);eN(0.12,0.14,0.34,0.46,13,8,'v',1);eN(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
zOo[65]=function()for g=2,0,-1 do e2(0.12+g*0.26,0.7,0.34+g*0.26,0.84,8+(g%2)*8,1+g%2,0)end
aE({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});aE({0.55,0.6,34,0.55,0.6,18})
eN(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
zOo[66]=function(l)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)>0 then by(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
if l%2==0 then
local h,m=aa(0.5,0.5,34);aq.path({h,m-13,h-2,m-11,h-2,m-8,h+2,m-8,h+2,m-11,h,m-13,h,m-8,h-4,m-5,h+6,m-9,h-4,m-5,h-2,m,h+2,m,h+3,m-7});fo(0.5,0.5,3,3,8,34)
else fo(0.5,0.5,4,1,8,44)end
e2(0.4,0.4,0.6,0.6,8,1,0);aq.disc(0.5,0.5,17);aq.disc(0.5,0.5,24)for g=0,5 do local i=g*1.05+0.5;if math.sin(i)+math.cos(i)<=0 then by(0.5+0.38*math.cos(i),0.5+0.38*math.sin(i),8)end end
return 46
end
zOo[67]=function()local h,m=aa(0.56,0.7,0)aq.path({h-20,m-12,h-22,m-20,h-18,m-19,h-13,m-12,h+12,m+3,h+16,m+7,h+10,m+7,h-18,m-9,h-20,m-12})
aq.path({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.path({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3,h-6,m-2,h-15,m+8})aq.mark({h-22,m-20,h-18,m-19,h-13,m-12,h+16,m+7,h+10,m+7,h-18,m-9});aq.mark({h-2,m-5,h+12,m-15,h+17,m-14,h+6,m-1});aq.mark({h-5,m-2,h-16,m+8,h-11,m+9,h+4,m+3})
aE({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for g=0,4 do aE({0.05+g*0.2,0.73,0,0.15+g*0.2,0.73,0})end
eN(0.14,0.1,0.42,0.34,10,10,'v',0);fo(0.78,0.26,3,3,0,22);return 30
end
zOo[68]=function(B,B,B,cF)if not cF then aq.smoke(0.74,0.6,38,9)end
fo(0.74,0.64,14,9,0,36);fo(0.3,0.72,14,9,0,34)e2(0.16,0.14,0.7,0.4,20,2,6);fo(0.84,0.2,3,2,0,54);return 56
end
zOo[69]=function()fo(0.48,0.48,11,13,26,40,'cone')aE({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});fo(0.48,0.48,3,3,0,26)
eN(0.1,0.16,0.26,0.24,8,6,'u',1);by(0.84,0.82,12);by(0.14,0.82,13);return 68
end
zOo[70]=function()for B,o in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local h,m=aa(o[1],o[2],5);aq.path({h-13,m,h+13,m,h,m-8,h,m+8});fo(o[1],o[2],15,15,0,5)end;eN(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
zOo[71]=function(l)for B,o in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local h,m=aa(o[1],o[2],0);local n=o[3]local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}aq.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;aq.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
aq.mark(c)end
return 18
end
zOo[72]=function(l)e2(0.18,0.22,0.82,0.54,60,9,7);by(0.3,0.8,12);by(0.7,0.82,13);aq.car(0.5,0.94,l%2==0);return 62 end
zOo[73]=function(l)e2(0.3,0.24,0.66,0.58,76,12,6,3);e2(0.16,0.18,0.86,0.76,9,1,8);aE({0.48,0.4,76,0.48,0.4,92});aq.car(0.5,0.94,l%2==0);return 92 end
zOo[74]=function()for g=0,3 do local i=0.8+g*1.57;by(0.5+0.36*math.cos(i),0.5+0.36*math.sin(i),12)end;aq.disc(0.5,0.5,9);aq.disc(0.5,0.5,19);return 24 end
zOo[75]=function(l)local b=l%3
if b==0 then nL(0.1,0.1,0.9,0.9,9)elseif b==1 then local c={};for g=0,9 do local w=0.1+g*0.09;local i,e=0.1,0.9;if g%2==1 then i,e=e,i end;for B,r in ipairs({i,w,0,e,w,0})do c[#c+1]=r end end;aE(c)else for g=0,2 do for p=0,2 do if(g+p)%2==0 then fo(0.22+g*0.28,0.22+p*0.28,4,4,0,3,'dome')end end end end
return 10
end
zOo[76]=function(l)for g=0,2 do local h,m=aa(0.3+g*0.2,0.7-g*0.22+(l+g)%3*0.1,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end;return 2 end
zOo[77]=function(ay,w,n)
local h,m=aa(ay,w,0)local c={h-n,m,h-n*0.6,m-n*0.5,h-n*0.3,m-n*0.45,h,m-n*0.8,h+n*0.3,m-n*0.55,h+n*0.7,m-n*0.4,h+n,m,h-n,m}aq.path(c);for g=0,4 do local i=h-n*0.6+g*n*0.3;aq.path({i,m-2-g%3*2,i+4,m-4-g%2*2,i+3,m-1})end
aq.mark(c)end
zOo[78]=function(l,B,B,B,w)if w==2 then e2(0.3,0.3,0.7,0.66,78,12,4);by(0.84,0.8,12);by(0.16,0.86,13);aq.car(0.5,0.95,l%2==0);return 80
elseif w==3 then e2(0.06,0.3,0.94,0.54,40,6,11);by(0.3,0.8,12);by(0.7,0.84,13);aq.car(0.5,0.95,true);return 42 end
e2(0.2,0.24,0.8,0.56,54,8,7);by(0.84,0.8,12);by(0.5,0.86,13);aq.car(0.5,0.95,l%2==0);return 56
end
zOo[79]=function(l)for g=0,2 do local h,m=aa(0.3+g*0.2,0.86-g*0.04,0);aq.path({h-12,m,h-7,m-2,h-2,m,h+3,m-2,h+8,m})end
local h,m=aa(0.7,0.66,0);aq.path({h-12,m-2,h+12,m-2,h+8,m+4,h-8,m+4,h-12,m-2,h,m-2,h,m-20,h+9,m-5,h,m-5})aE({0.3,0.62,0,0.3,0.62,12,0.56,0.62,12,0.56,0.62,0});aE({0.3,0.62,12,0.43,0.62,3,0.56,0.62,12})
eN(0.14,0.14,0.44,0.32,10,9,'u',2);return 26
end
zOo[80]=function(l)zv(0.68,0.72,17);zv(0.3,0.8,12)aE({0.36,0.44,0,0.42,0.4,44,0.56,0.44,0,0.5,0.4,44,0.42,0.4,44,0.46,0.4,52,0.5,0.4,44,0.86,0.3,14})aE({0.38,0.44,14,0.54,0.44,14,0.4,0.44,28,0.52,0.44,28})eN(0.62,0.14,0.28,0.3,14,8,'v',1);eN(0.1,0.12,0.3,0.24,9,7,'u',2);return 54
end
zOo[81]=function(l)for g=0,3 do local h,m=aa(0.2+g*0.2,0.92,0);aq.path({h-10,m,h-5,m-2,h,m,h+5,m-2,h+10,m})end
local h,m=aa(0.6,0.78,0);aq.path({h-20,m-3,h+20,m-3,h+14,m+5,h-14,m+5,h-20,m-3});aq.path({h-6,m-3,h-6,m-11,h+8,m-11,h+8,m-3});aq.path({h+2,m-11,h+2,m-20,h+6,m-20,h+6,m-11})
aE({0.06,0.66,0,0.94,0.66,0});for g=0,5 do aE({0.1+g*0.16,0.66,0,0.1+g*0.16,0.66,-5})end
eN(0.12,0.14,0.5,0.3,12,8,'u',3);return 28
end
zOo[82]=function(t,k)local h,m=cx.spot(k)local b=cx.cache and cx.cache.tall[k]or 20
t:polyline({h-hB+3,m,h,m-jf+3,h+hB-3,m})
for p=0,3 do t:polyline({h-hB+1+p,m,h,m+jf-1-p,h+hB-1-p,m})end
local bg=N(j2+24,m-b-4)local f,cq={},false
for g=0,16 do
local r=g<=7 and g or a7((7.5*7.5-(g-9)*(g-9))^0.5+0.5)if g>7 then r=N(0,r)end
local i,e=h-r,h+r
if cq then i,e=e,i end;cq=not cq
f[#f+1]=i;f[#f+1]=bg-g;f[#f+1]=e;f[#f+1]=bg-g
end
t:rect(h-9,bg-18,19,13,{fill=true,color=0});t:polyline(f);t:rect(h-2,bg-12,5,5,{fill=true,color=0})end
end
do
local I,aW,b_,zZz=Sim.coldEnv[5908]()
zOo[83]=function(ce,cf,bb,a_,Gw)ce,cf,bb,a_=aW(ce),aW(cf),aW(bb),aW(a_)local b5=Gw and 1 or 0
b_({ce,cf,bb,a_,bb+1,a_+b5,ce+1,cf+b5,ce,cf+1+b5,bb,a_+1+b5})
end
zOo[84]=function(q)local d0=q.mapView or 0
I.plain=d0&32~=0
q.mapView=d0~=0 and d0 or nil
for g=1,4 do I.on[g]=d0&(1<<(g-1))==0 end
end
zOo[85]=function()if zZz.fD20 then for B,L in pairs({zZz.fD20[1],zZz.fD20[2],zZz.d519.img,zZz.lq11})do pcall(function()L:release()end)end end
zZz.fD20,zZz.d519,zZz.lq11,zZz.qk10=nil,nil,nil,{}
I.forget()end
zOo[86]=function(k)if k then zZz.e99=k;zZz.mM17=nil end return zZz.e99 end
end
do
local E,I,a,ag,d,mv,s,y=Sim.coldEnv[5910]()
zOo[87]=function()local k=a.Story and a.Story.lived()or 0
if k>=17 then return d(-797)end
if k>0 then return a.F(d(-798),k)end
return d(-799)end
zOo[88]=function(c,bt)I.sel=c.cells[bt and y.wardOf(bt)or 1]I.center,I.big=I.sel,false
s.home('map')end
zOo[89]=function()if a.POOL<a.RICH then return end
if s.fontAhead()then return function()s.fontAhead(true)end,'fonts','spare'end
local P=a.Log.ahead
if P and a.coldAhead(P)then return function()a.coldAhead(P,true)end,'code','spare'end
end
zOo[90]=function()if a.POOL<a.RICH or s.fontAhead()or not a.st.hero or a.st.hero.dead or not I.layered()then return end
local bM=I.next(true)if bM then return bM,d(-942),'spare'end
return mv()end
zOo[91]=function()
local b=a.st.hero
local v=b.dead
return{{'h',d(-1002)},{'t',a.F(d(-1003),v.age,a.T(E.CAUSE[v.cause]or E.CAUSE.ill),y.name(a.st.towns[v.town]))},
{'r',d(-988),a.T(ag.edu[b.edu+1])},{'r',d(-1004),tostring(b.shifts)},{'r',d(-1005),a.money(b.cash+b.bank)},{'gap',10},{'b',d(-803),function()s.home('start')end}}
end
end
do
local Bj,E,U,dL=Sim.coldEnv[5911]()
zOo[92]=function()
local f={sex=dL.dice(2),stats={2,2,2,2,2,2}}f.age=16+math.min(dL.dice(40),dL.dice(40))Bj(f)for B=1,E.POINTS-12 do
local g=dL.dice(6)while f.stats[g]>=E.TOP do g=g%6+1 end
f.stats[g]=f.stats[g]+1
end
f.look=dL.random(f.sex)U.p=f
return f
end
end
do
local a,hE=Sim.coldEnv[5913]()
zOo[93]=function(K,aM,i)local P=hE:get(K)if not P or not i then return aM end
if not i.vn then
local q=a.st
q.vary=q.vary or{}local k=(q.vary[K]or-1)+1
if k>#P then k=0 end
q.vary[K],i.vn=k,k
end
return P[i.vn]or aM
end
end
do
local A5,E,EZ,Ff,G,J,M,N,R,S,X,Z,a,aB,aJ,ag,aw,bN,bh,cK,cy,d,d9,eI,iZ,jY,n8,p4,uJ,vN,xf,y,yd=Sim.coldEnv[5914]()
zOo[94]=function(ar,aP)local a4,aR=a.Self.apply(ar,{town=a.st.towns[aP or S().town],unit=R,from='world',to='world',pay='story'})if not a4 then a.note(aR);return false end
return true
end
zOo[95]=function(aP,z,ap,bh)return cy({civicWork=z,price=ap and ap*R,fame=bh,mark='generous'},aP)
end
zOo[96]=function(B,g)local b=S()if g=='cash'then return b.cash//R
elseif g=='debt'then return(b.debt or 0)//R
elseif g=='stress'then return 100-b.mood
elseif g=='weeksExp'then return b.shifts//6
elseif g=='home'or g=='startCid'then return b.born or b.town
elseif g=='edu'then return b.edu+1
elseif g=='rations'then return b.stock//2
elseif xf[g]then return b[g]end
end
zOo[97]=function(B,g,w)local b=S()if g=='cash'then
cy({cash=w-b.cash//R})elseif g=='debt'then b.debt=w>0 and w*R or nil
elseif g=='stress'then cy({mood=100-w-b.mood})elseif g=='energy'or g=='mood'then cy({[g]=w-b[g]})elseif g=='health'then cy({health=w-b.health})elseif g=='home'then b.born=w
elseif g=='edu'then b.edu=X(N(b.edu,w-1),0,3)elseif g=='rations'then cy({stock=w*2-b.stock})elseif g=='hasRec'then cy({rec=w})elseif g=='tent'and w then cy({itemId=7})elseif g=='bagType'and w>0 then a.Things.pack(w)elseif g=='meds'then for B=1,w do cy({itemId=2})end
elseif g=='housing'then if w=='none'then bN.homeless(b)end
elseif g=='noKin'then b.noKin=w;if w then bN.alone(b)end
elseif xf[g]then b[g]=w
else error('unknown story effect: '..g)end
end
zOo[98]=function(b)for j=#b.pp,1,-1 do if b.pp[j].kin then table.remove(b.pp,j)end end
if b.home and b.home.kin then b.home=nil end
end
zOo[99]=function(b)if b.home and not b.home.own then b.home=nil end end
zOo[100]=function(B,k)local b=S()if b.cash<k*R then a.note(a.F(d(-256),a.money(k*R)));return false end
cy({cash=-k})return true
end
zOo[101]=function(aP,bl)local b,c=S(),a.st.towns[aP]local am
for j=1,#c.plots do
local g,p=y.at(c,j)if g and g.cap>0 and g.cap<=8 and y.isOpen(c,j)and y.ownerOf(p)==0 then am=j;break end
end
if not am then am=y.build(c,ag.by.house,true,2)end
if not am then return end
local p=c.plots[am]a.st.outside=a.st.outside+y.numOf(p)c.plots[am]=y.setCond((p&~(255<<8))|2<<16,bl)y.touch(c)b.home={town=aP,plot=am,own=true}end
zOo[102]=function(aP)local b=S()local ae=b.home
if ae and ae.own and ae.town==aP then return{cond=y.condOf(a.st.towns[aP].plots[ae.plot])}end
end
zOo[103]=function(l)local ae=S().home
local j=l.plot or ae and ae.own and ae.town==l.home and ae.plot
local p=j and a.st.towns[l.home].plots[j]if p and y.ownerOf(p)==2 then return y.condOf(p)end
l.ended=true
a.news({'0J3','0J3'},0)
return 0
end
zOo[104]=function(l)if l.id=='rebuild'then return l.localSh or 0 end
return math.max(0,S().shifts-(l.wk or 0))end
zOo[105]=function(aH)local l=a.st.story
if l and l.id=='rebuild'and l.ch==1 and not l.pend and l.home==aH then l.localSh=(l.localSh or 0)+1 end
end
zOo[106]=function()local l=a.st.story
if l and l.id=='exile'and l.ch==1 and not l.pend then
l.wk=S().shifts
a.news({'0J4','0J4'},0)end
end
zOo[107]=function()return((S().debt or 0)+R-1)//R end
zOo[108]=function(aP)local c,ae=a.st.towns[aP],S().home
local uR=0
for j,f in ipairs(c.plots)do
if y.isOpen(c,j)and y.ownerOf(f)~=2 and not(ae and ae.plot==j)then
local g=y.at(c,j)
if g.cap>0 then uR=uR+1 end
if g.id=='clinic'or g.id=='hospital'or g.cap>0 and uR%2==0 then
y.close(c,j,'disaster')c.plots[j]=y.setCond(c.plots[j],0)end
end
end
c.projects={untilDay=a.st.day+5*336}y.touch(c)end
zOo[109]=function(aP,mU,AT)
local bx,aO,g,rC={[aP]=true},{aP},1,{}while aO[g]do
local i=aO[g];g=g+1
for B,n in ipairs(J.roadsOf(i))do
local e=n[1]==i and n[2]or n[1]if not bx[e]then
bx[e]=true;aO[#aO+1]=e
local c=a.st.towns[e]if y.pop(c)>0 and(not AT or AT(c))then rC[#rC+1]=e end
end
end
end
return rC[M(mU,#rC)]or aO[M(mU+1,#aO)]or aP
end
zOo[110]=function(g)local aK=E.age()local e7={akim={{'41k','41k'},{'0JJ','0JJ'},64,'workshop shop market'},grisha={{'41l','41l'},{'0JO','0JO'},aK+9},
boatswain={{'41m','41m'},{'0JZ','0JZ'},52,'port fishery'},yevsey={{'41n','41n'},{'0J-','0J-'},66,'shop market cafe'},tikhon={{'41o','41o'},{'0KJ','0KJ'},aK-1,'workshop farm market'},
vera={{'41p','41p'},{'0Kf','0Kf'},44,'workshop',1},misha={{'41q','41q'},{'0Kj','0Kj'},16},rosa={{'41r','41r'},{'0Kx','0Kx'},35,'paper shop market',1},martha={{'41s','41s'},{'0L8','0L8'},57,'market farm',1},
lazar={{'41t','41t'},{'0LX','0LX'},59,'bank market'},widow={{'41u','41u'},{'0Lf','0Lf'},33,'shop market cafe',1},hans={{'41v','41v'},{'0MZ','0MZ'},54,'police townhall'},
sasha={{'41w','41w'},{'0Kj','0Kj'},13},mrn={{'41x','41x'},{'0Ns','0Ns'},71},maria={{'41y','41y'},{'0Ny','0Ny'},28,'market',1},
nina={{'41z','41z'},{'0OD','0OD'},aK+2,'shop school market',1},}return e7[g]end
zOo[111]=function(g,aP,Ci,jI)local b,o=S(),type(g)=='table'and g or yd(g)jI=jI or o[2]for B,p in ipairs(b.pp)do
if type(p.name)=='table'and p.name[1]==o[1][1]then
if p.town~=aP then p.town=aP;a.People.settle(p,o[4])end
p.role,p.rel=G(jI),N(p.rel,Ci)return p
end
end
local p={name=o[1],role=G(jI),f=o[5]and true or false,sibling=g=='nina'or nil,n=1,s=1,age=o[3],town=aP,rel=Ci,met=a.st.day,lent=0,home=0,work=0}
a.People.settle(p,o[4])return a.People.add(p,true)end
zOo[112]=function(g)local k=yd(g)[1][1]for j,p in ipairs(S().pp)do if type(p.name)=='table'and p.name[1]==k then table.remove(S().pp,j);return end end
end
zOo[113]=function(aP,p)local b,c=S(),a.st.towns[aP]
b.noKin=nil;b.born=aP
p.f,p.kin=true,3
for j=1,#c.plots do
local g=y.at(c,j)if g and g.cap>0 and y.isOpen(c,j)then p.home=j;b.home={town=aP,plot=j,kin=true};break end
end
end
zOo[114]=function()local b=S()
return b.home and(b.home.rent or b.home.own)and b.home.town==b.town
end
zOo[115]=function()local D={};for z,c in ipairs(a.st.towns)do D[#D+1]={z,y.pop(c)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
zOo[116]=function()local D=A5()for B,i in ipairs(D)do
local c=a.st.towns[i[1]]if i[2]>0 and not y.has(c,'heal1')and#E.vacancies(c)==0 then return c.id end
end
for B,i in ipairs(D)do if i[2]>0 and not y.has(a.st.towns[i[1]],'heal1')then return i[1]end end
return D[1][1]end
zOo[117]=function(aP)local function kZ(c)return a.Civic.scales(c).clean end
local am,al=nil,nil
local aK=kZ(a.st.towns[aP])local function mb(c)return y.count(c,'factory')+y.count(c,'plant')+y.count(c,'mine')>0 end
local bT=iZ(aP,1,function(c)return not mb(c)and kZ(c)>aK end)if bT~=aP and not mb(a.st.towns[bT])and kZ(a.st.towns[bT])>aK then return bT end
for z,c in ipairs(a.st.towns)do
local o=kZ(c)-(mb(c)and 5 or 0)if z~=aP and y.pop(c)>0 and(not al or o>al)then am,al=z,o end
end
return am or bT
end
zOo[118]=function()local D=A5();return D[#D//3+a.rnd(N(1,#D//5))][1]end
zOo[119]=function()local am=1
for B,c in ipairs(a.st.towns)do if y.scan(c).prod>y.scan(a.st.towns[am]).prod then am=c.id end end
return am
end
zOo[120]=function(f)f.cash,f.rations,f.edu=6,4,1
d9(14)end
zOo[121]=function(f,aP)f.cash,f.rations,f.noKin=16,3,true
uJ(aP,2)Ff(aP)d9(8)end
zOo[122]=function(f)f.cash=110;cy({body={'legs',1},itemId=15});f.stats[6]=M(10,f.stats[6]+1)end
zOo[123]=function(f)f.cash=95;f.traits.scar=true;f.stats[2]=M(10,f.stats[2]+1)end
zOo[124]=function(f)f.cash=58;cy({body={'lungs',1}});f.meds=2;f.health=78 end
zOo[125]=function(f,aP)f.cash=40;cy({body={'ears',2}});d9(26)
a.School.tutor(cK('akim',aP,48),7,1200)end
zOo[126]=function(f,aP)f.cash=24
f.debt=180
for g=#S().pp,1,-1 do if S().pp[g].kin==2 then table.remove(S().pp,g)end end
end
zOo[127]=function(f,aP)f.cash,f.traits.record,f.noKin,f.housing=11,true,true,'none'f.stats[1]=M(10,f.stats[1]+1);f.tent=true;f.rations=3
cK('grisha',aP,40)end
zOo[128]=function(f,aP)f.cash,f.noKin=20,true
uJ(aP,1)end
zOo[129]=function(f)f.cash,f.traits.foreign,f.noKin,f.housing=9,true,true,'none'f.tent,f.rations=true,4;f.stats[2]=M(10,f.stats[2]+1)
end
zOo[130]=function(f)f.cash,f.noKin,f.housing=19,true,'none'end
zOo[131]=function(f,aP)f.cash,f.bagType,f.rations,f.stress,f.health=22,3,5,38,80
f.stats[1],f.stats[2]=M(10,f.stats[1]+1),M(10,f.stats[2]+1);f.tent=true;f.traits.shell=true
end
zOo[132]=function(f,aP)f.cash,f.noKin,f.housing,f.bagType=46,true,'none',2
d9(16);d9(8)
cK('boatswain',aP,42)end
zOo[133]=function(f)f.cash,f.noKin,f.outcast,f.edu=14,true,true,N(3,f.edu or 1);f.housing='none';f.stats[5]=M(10,f.stats[5]+1);cy({itemId=4})end
zOo[134]=function(f)f.cash,f.rations=12,1;f.stats[6]=M(10,f.stats[6]+2);f.mood=60;d9(18)end
zOo[135]=function(f)f.cash,f.traits.foreign,f.traits.record,f.noKin,f.housing=30,true,true,true,'none'
f.edu=N(3,f.edu or 1);d9(20);f.rations=3
end
zOo[136]=function(f,aP)
f.cash,f.rations,f.noKin=18,6,true
d9(24)uJ(aP,5)f.debt=140
end
zOo[137]=function()return{t={'0Ju','0Ju'},{x={'0Jv',
'0Jv'},o={{{'0Jw','0Jw'}}},aim={'0Jx','0Jx'},
start=function(l,aP)l.cid=iZ(aP,2)end,done=function(f,l)return Z(l.cid)end},{x={'0Jy','0Jy'},
o={{mark='greedy',{'0Jz','0Jz'},function(f)f.cash=f.cash+30 end},{mark='generous',{'0J+','0J+'},function(f,l)cK('yevsey',l.cid,62);f.hasRec=true;aw(f,10);l.n=1 end},{{'0K0','0K0'},function(f,l)a.School.tutor(cK('yevsey',l.cid,45),20,800);d9(10);d9(6);l.n=2 end}},
aim={'0K1','0K1'},days=56,done=function(f,l)if a.st.day-l.day<56 then return false end;if Z(l.cid)then l.n=(l.n or 0)+10 end return true end},{x={'0K2',
'0K2'},xs={[0]={'420',
'420'},[2]={'0K4',
'0K4'},[10]={'421',
'421'},
[11]={'422','422'},
[12]={'423','423'}},
o={{{'0K5','0K5'},function(f,l)local k=(l.n or 0)%10;f.cash=f.cash+(k==1 and 70 or k==2 and 45 or 12);aw(f,15)end}}}}end
zOo[138]=function()return{t={'0K6','0K6'},{x={'424',
'424'},o=jY,aim={'0K8','0K8'},
start=function(l,aP)l.home=aP;l.cid=iZ(aP,1,function(c)return y.pop(c)>=400 end)end,done=function(f)return f.cash>=25 end},{x={'0K9',
'0K9'},o={{{'0KA','0KA'},function(f,l)if not n8(l.home,'well',20,20)then return false end
f.energy=N(5,f.energy-20);l.n=1;aw(f,10)aJ(d(-1291),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0KC','0KC'}}},aim={'0KD','0KD'},done=function(f,l)return Z(l.cid)end},
{x={'0KE','0KE'},
o=jY,aim={'0KF','0KF'},weeks=4,done=function(f,l)return vN()and eI(f,l,4)end},{x={'0KG',
'0KG'},xs={{'0KH',
'0KH'}},o={{{'0KI','0KI'},function(f,l)cK('tikhon',l.cid,58);aw(f,12)end},
{{'0KK','0KK'},function(f,l)if not aB(f,15)then return false end;bh(l.home,15);aw(f,18)end}}}}end
zOo[139]=function()return{t={'0KL','0KL'},{x={'0KM',
'0KM'},o={{mark='kind',{'0KN','0KN'},function(f,l)f.energy=N(5,f.energy-25);bh(l.home,8)end}},
start=function(l,aP)l.home=aP;l.cid=aP end,aim={'0KO','0KO'},weeks=3,done=function(f,l)local b=p4(l.home);return Z(l.home)and eI(f,l,3)or(b and b.cond>=4)end},
{x={'0KP','0KP'},
o={{{'0KQ','0KQ'},function(f,l)if not n8(l.home,'water',15,15)then return false end end},{{'0KR','0KR'},function(f,l)if not n8(l.home,'clinic',15,15)then return false end end},
{{'0KS','0KS'},function(f,l)if not n8(l.home,'patrol',5,12)then return false end;f.stress=X(f.stress+8,0,100)end}},aim={'0KT','0KT'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and Z(l.home)end},
{x={'0KU','0KU'},
o={{{'0KV','0KV'},function(f,l)bh(l.home,35);f.hasRec=true end},{{'0KW','0KW'},function(f)aw(f,20)end}}}}end
zOo[140]=function()return{t={'0KX','0KX'},
{x={'0KY','0KY'},
o={{{'0KZ','0KZ'}}},aim={'0Jx','0Jx'},start=function(l,aP)l.cid=iZ(aP,1,function(c)return y.count(c,'workshop')>0 end)end,done=function(f,l)return Z(l.cid)end},{x={'0Ka',
'0Ka'},o={{{'0Kb','0Kb'},function(f)a.Body.gain(4,900);a.note(d(-16472));d9(14);d9(10)end},
{{'0Kc','0Kc'},function(f)if not aB(f,10)then return false end
local dk,b=a.BodyParts,S()local z=dk.get(b,'legs')>=1 and 15 or dk.get(b,'ears')>=1 and 16 or dk.get(b,'lungs')>=1 and 17 or 4
for B,g in ipairs({z,5,17,4})do z=g;if(b.things and b.things[g]or 0)==0 then break end end
cy({itemId=z})a.news({'0Kd','0Kd'},0,a.Things.name(z))end},{{'0Ke','0Ke'},function(f,l)cK('vera',l.cid,64);f.hasRec=true;aw(f,10)end}},aim={'0Kg','0Kg'},weeks=12,done=function(f,l)return eI(f,l,12)end},
{x={'0Kh','0Kh'},
o={{{'0Ki','0Ki'},function(f)local o=S().town;cK('misha',o,60);bh(o,12);aw(f,20)end},{{'0Kk','0Kk'},function(f)aw(f,10)end}}}}end
zOo[141]=function()return{t={'0Kl','0Kl'},
{x={'0Km','0Km'},
o={{{'0Kn','0Kn'},function(f,l)l.n=1;cK('rosa',S().town,40);bh(S().town,6);aw(f,8)end},{{'0Ko','0Ko'},function(f)a.School.tutor(cK('rosa',S().town,40),23,600);d9(12)end}},
aim={'0Kp','0Kp'},weeks=6,done=function(f,l)return eI(f,l,6)end},{x={'0Kq',
'0Kq'},xs={{'0Kr',
'0Kr'}},o={{{'0Ks','0Ks'},function(f)if not aB(f,15)then return false end;bh(S().town,22);aw(f,8)end},
{{'0Kt','0Kt'},function(f)f.hasRec=true;aw(f,4)end}},aim={'0Ku','0Ku'},done=function()for B,p in ipairs(S().pp)do if not p.kin and p.rel>=60 then return true end end end},
{x={'0Kv','0Kv'},
o={{{'0Kw','0Kw'},function(f)aw(f,25);cK('rosa',S().town,62)end},{{'0Ky','0Ky'},function(f)aw(f,15);bh(S().town,8)end}}}}end
zOo[142]=function()return{t={'0Kz','0Kz'},
{x={'0K+','0K+'},
start=function(l,aP)l.cid1=aP;l.cid=EZ(aP)end,o={{{'0K-','0K-'}},{{'0L0','0L0'},function(f)a.note(d(-1345));aw(f,5)end}},
aim={'0KD','0KD'},done=function(f,l)return Z(l.cid)end},{x={'0L2',
'0L2'},o={{{'0L3','0L3'},function()cy({health=10,mood=-2})end},
{{'0L4','0L4'},function(f)aw(f,12)end}},aim={'0L5','0L5'},days=84,here=true,done=function(f,l)return(l.localDays or 0)>=84 and Z(l.cid)end},{x={'0L6',
'0L6'},o={{{'0L7','0L7'},function(f,l)a.BodyParts.set(S(),'lungs',0,true);cK('martha',l.cid,62);aw(f,15)end},
{{'0L9','0L9'},function(f)a.BodyParts.set(S(),'lungs',0,true);aw(f,25)end}}}}end
zOo[143]=function()return{t={'0LA','0LA'},{x={'0LB',
'0LB'},o={{{'0LC','0LC'},function()d9(10)end},
{{'0LD','0LD'},function(f)d9(6);aw(f,6)end}},aim={'0LE','0LE'},done=function()return S().skill>=40 end},{x={'0LF',
'0LF'},o={{mark='kind',{'0LG','0LG'},function(f)bh(S().town,12);aw(f,14)end},
{{'0LH','0LH'},function(f)f.hasRec=true;d9(8)end}},aim={'0LI','0LI'},weeks=10,done=function(f,l)return eI(f,l,10)end},{x={'0LJ',
'0LJ'},o={{{'0LK','0LK'},function(f)cy({itemId=5});aw(f,25)end},{{'0LL','0LL'},function(f)cy({itemId=5});aw(f,12);d9(8)end}}}}end
end
Sim.ov=zOo error('',0)
