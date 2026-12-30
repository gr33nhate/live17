local zOo={}
do
local a,d,y=Sim.coldEnv[4108]()
zOo[1]=function(b,c,k,h)if not(h and y.isOpen(c,h))then return d(-627)end
if not y.roomAt(c,h)then return d(-628)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if b.cash<y.rentAt(c,h)then return a.F(d(-630),a.money(y.rentAt(c,h)))end
end
zOo[2]=function(b)if not b.home then return d(-642)end
if b.home.own then return d(-643)end end
zOo[3]=function(c)local b=a.st.hero
for k=1,#c.plots do
local g,f=y.at(c,k)if g and g.cap>0 and y.ownerOf(f)==2 and not(b.home and b.home.town==c.id and b.home.plot==k)then return k,y.isOpen(c,k)end
end
end
zOo[9]=function(c,k,j)local g=y.at(c,k);return y.price(c,k)*3*j//(2*g.cap)end
end
do
local E,_,a,ba,d,jQ,o6,s1,y=Sim.coldEnv[4109]()
zOo[4]=function(b,c,k,f)if not f or f.town~=c.id then return d(-728)end
end
zOo[5]=function(b,c,k,f)local am=ba(b,c,k,f)if am then return am end
if f.home==0 or not y.isOpen(c,f.home)then return d(-735)end
if f.rel<40 then return d(-736)end
end
zOo[10]=function(az,pT)local b=a.st.hero
if#b.pp>=_.MAX()then
local cJ
for j,p in ipairs(b.pp)do
if(pT or p.rel<=az.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not cJ or p.rel<b.pp[cJ].rel)then cJ=j end
end
if cJ then table.remove(b.pp,cJ)elseif not(az.lt or az.name)then return end
end
b.pp[#b.pp+1]=az
return az
end
zOo[11]=function(c,k,bc,pT)local b=a.st.hero
if a.rnd(100)>bc or not y.isOpen(c,k)then return end
local g,f=y.at(c,k)if g.cap>0 and y.numOf(f)==0 or g.cap==0 and y.staff(c,k)==0 and g.jobs==0 then return end
local n=a.rnd(100000)local az={f=n%2==0,n=n//2%12+1,s=n//24%#o6+1,age=17+n//400%45,town=c.id,rel=10,met=a.st.day,lent=0}for B,p in ipairs(b.pp)do if p.n==az.n and p.s==az.s and p.f==az.f then return end end
if g.cap>0 then az.home,az.work=k,jQ(c,n,false)
else az.work,az.home=(g.jobs>0 and y.staff(c,k)>0)and k or jQ(c,n,false),jQ(c,n,true)end
return _.add(az,pT)end
zOo[12]=function(f,v)if v>0 then
v=math.max(1,v+E.q(5))local b=a.st.hero
local cH=b.traits
if cH and((a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))or(cH.foreign and b.shifts<156))then v=math.max(1,v*6//10)end
end
f.rel=a.clamp(f.rel+v,0,100);f.last=a.st.day end
zOo[13]=function(b,c,k,f)s1(f,-4);E.night('friend');return a.F(d(-737),_.name(f))end
end
do
local E,X,_,a,ag,at,d,fg,s,y=Sim.coldEnv[4118]()
zOo[6]=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'h',d(-812)}}local ae=b.home
if ae then
local hn=q.towns[ae.town]local g=y.at(hn,ae.plot)e[#e+1]={'t',a.T(g.name)..', '..y.name(hn)..'. '..(ae.kin and a.People.withSister()and d(-16492)or ae.kin and d(-813)
or ae.own and d(-814)or ae.flat and a.F(d(-815),ae.flat,a.money(X.flatFee(hn,ae.plot,ae.flat)))or a.F(d(-816),a.money(y.rentAt(hn,ae.plot))))}
else e[#e+1]={'t',d(-817)}end
a.Archive.rows(e)a.Bio.rows(e,b)if ae and ae.own then e[#e+1]={'b',d(-818),function()if a.House and a.st.hero.town==ae.town then a.House.ensure(q.towns[ae.town],ae.plot)end;s.go('house',{t=ae.town,i=ae.plot,own=true})end}end
if at.estates then e[#e+1]={'b',d(-819),s.link('estates')}end
e[#e+1]={'s',d(-820)}
if ae and ae.town==c.id then e[#e+1]=fg('sleep_home')end
if y.has(c,'bed')then e[#e+1]=fg('sleep_inn',nil,nil,nil,a.T(y.at(c,y.find(c,'bed')[1]).name))else e[#e+1]={'s',d(-821)}end
for B,f in ipairs(b.pp)do if not X.can(X.by.stay,nil,f)then e[#e+1]=fg('stay',nil,f,a.F(d(-822),_.name(f)))end end
e[#e+1]=fg('sleep_out')e[#e+1]={'gap',8}for k=1,#c.plots do
local g,f=y.at(c,k)if g and g.cap>0 and y.ownerOf(f)==2 and y.isOpen(c,k)and not(ae and ae.town==c.id and ae.plot==k)then
e[#e+1]=fg('move_in',nil,k,a.F(d(-823),a.lower(a.T(g.name))))end
end
local an=y.rooms(c,b.home)local c8
for Q=1,5 do
local k=an[ag.list[Q].id]if k then
if not c8 then e[#e+1]={'t',d(-824)};c8=true end
e[#e+1]=fg('rent',nil,k,a.T(y.at(c,k).name),a.money(y.rentAt(c,k))..d(-825))end
end
for Q=1,5 do
local k=an[ag.list[Q].id]if k and ag.list[Q].cap>8 then
if c8~=2 then e[#e+1]={'t',d(-826)};c8=2 end
local aL={'g'}for j=2,4 do aL[#aL+1]={a.F(d(-827),j,a.money(X.flatPrice(c,k,j))),function()s.go('flat',{t=c.id,i=k,n=j})end}end
e[#e+1]={'s',a.T(y.at(c,k).name)}e[#e+1]=aL
end
end
if ae and ae.flat and ae.town==c.id then
e[#e+1]={'b',d(-828),function()s.ask(d(-829),a.money(X.flatPrice(c,ae.plot,ae.flat)*4//5),d(-830),function()return a.F(d(-831),a.money(X.sellFlat(b)))end)end,a.money(X.flatPrice(c,ae.plot,ae.flat)*4//5)}
end
if not c8 then e[#e+1]={'t',d(-832)}end
if ae and(ae.rent or ae.kin)then e[#e+1]=fg('leave_home',nil,nil,ae.town~=c.id and a.F(d(-833),y.name(q.towns[ae.town]))or nil)end
if ae and ae.town==c.id and ae.own then e[#e+1]=fg('sell_home',nil,nil,nil,a.money(a.px(ag.cost((y.at(c,ae.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(X.ownHome(c)or ae and ae.own)and d(-834)or d(-835)}
local g=ag.list[ag.by.hut]e[#e+1]={'b',d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end,d(-837)..a.money(y.cost(c,g)*45//100+y.land(c)),y.scan(c).free==0 and d(-838)or nil}
end
return e
end
end
do
local I,a,d,s,yU=Sim.coldEnv[4151]()
zOo[7]=function(e,b)if b.settled==b.town and(b.adjust or 0)>0 then
e[#e+1]={'bar',d(-12761),(56-b.adjust)*100//56}e[#e+1]={'s',a.F(d(-12762),(b.adjust+I.speed(b)-1)//I.speed(b))}
end
e[#e+1]={'b',d(-9772),s.link('wards')}if b.home and b.home.town==b.town then e[#e+1]=s.action('neighbours')end
end
zOo[17]=function(b,c)
local p=yU(b)if b.settled==b.town and(b.adjust or 0)>0 then b.adjust=math.max(1,b.adjust-5)end
local f=a.People.chance(c,b.home.plot,math.min(90,35+p.services*4+p.prestige*2))if f then f.rel=math.min(100,f.rel+6);return a.People.name(f)end
a.Mind.change(b,-2)
return d(-12760)end
end
do
local j3,y=Sim.coldEnv[4107]()
zOo[8]=function(c,bt)local g=c and bt and bt>0 and y.at(c,bt);return g and j3[g.id]end
end
do
local s=Sim.coldEnv[4112]()
zOo[14]=function(b4,av,aW,aZ,cL,HM)s.go('ask',{b4,av,aW,aZ,cL,HM})end
end
do
local a=Sim.coldEnv[4141]()
zOo[15]=function(h,bQ)local ii=h.hist;ii[#ii+1]={a.year(),bQ[1],bQ[2]};if#ii>6 then table.remove(ii,1)end end
end
do
local ak,al=Sim.coldEnv[4143]()
zOo[16]=function(L,i)i.key=L;return ak.push('dr'..#al:get(L).o,i)end
end
do
local Fe,Z,a=Sim.coldEnv[4161]()
zOo[18]=function(c,k,bc,pT)local f=Fe(c,k,bc,pT)local t=f and a.Rep.at(c,f.work)if t then f.rel=Z(f.rel+a.Rep.get(t)//10,0,100)end
return f
end
end
do
local a,dw,jI=Sim.coldEnv[4172]()
zOo[19]=function(z)if not z or not dw:find(' '..z..' ',1,true)then return end
local b=a.st.hero
local P=b.lastActs or{}b.lastActs=P
local k=jI(P,z)if k then table.remove(P,k)end
table.insert(P,1,z)P[5]=nil
end
end
do
local Ad,C7,CL,CN,Cd,E,F2,FS,FT,Fq,IF,IG,Ip,Jy,M,N,R,X,Z,a,a7,a8,aY,af,ag,ar,bB,bE,bR,cD,cc,ct,cy,d,d3,d6,dI,dT,dk,eG,fS,g5,hR,hX,i1,iA,iR,iY,ie,it,jV,jk,jl,kc,lJ,lM,lp,n6,qZ,q_,r1,rn,s,tL,vR,vl,wO,xK,xR,xX,xx,xy,y,z6,zZz=Sim.coldEnv[4123]()
zOo[20]=function(c,k,b1)return M(b1,2+a.hash(a.st.seed,hR(c,k),77)%4)end
zOo[21]=function(c,k)local g,f=y.at(c,k)local P=jk:get(g.id)or jk:get('hut')local fy=P[((g.v or 1)-1)%#P+1]or P[1]
local ac={k=f&63,r={},up='',inv=0,m=0,w=0,q=FT(c,k,g.cap)}for x=1,#fy do ac.r[x]=fy[x]end
local aD=a.st.plans and a.st.plans[hR(c,k)]if aD and aD.k==ac.k then ac.r={};for x=1,#aD.r do ac.r[x]=aD.r[x]end end
local de=a.year()for o in(fy.up or''):gmatch('.')do if lJ[o]and(not lJ[o][5]or de>=lJ[o][5])then ac.up=ac.up..o end end
return ac
end
zOo[22]=function(c,k)return d3(c,k)or d6(c,k)end
zOo[23]=function()local i=s.stack[#s.stack][2]local q=a.st
local c=q and i and q.towns[i.t]if not c then return end
local g,f=y.at(c,i.i)if not g or not jk:index(g.id)or y.condOf(f)==0 then return end
local ac=jV(c,i.i)if zZz.eA1 and zZz.eA1.key==it(c,i.i,ac,y.condOf(f))then return end
return function()n6(c,i.i,ac)end,d(-1797)end
zOo[27]=function(n)local j=0;for x=1,#n do j=j+#n[x]end;return j end
zOo[28]=function(ac,cP)if cP=='p'then return a.year()>=1912 end
if cP=='w'then return a.year()>=1925 end
if cP=='g'then local g=ag.list[ac.k or 0];return g~=nil and g.garden==true end
return ac.up:find(cP,1,true)~=nil
end
zOo[29]=function(ac,x,o)return tonumber((ac.ql and ac.ql[x]or''):sub(o,o))or 1 end
zOo[30]=function(g)return g.cap>0 and g.cap<=30 end
zOo[31]=function(h,m,r,b)af({h,m,h+r,m,h+r,m+b,h,m+b,h,m});dT({h,m,h+r,m,h+r,m+b,h,m+b})end
zOo[32]=function(h,m,r,b)
local f,cr={},false
if r>=b then for g=0,b-1 do local i,e=h,h+r-1;if cr then i,e=e,i end;cr=not cr;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
else for g=0,r-1 do local i,e=m,m+b-1;if cr then i,e=e,i end;cr=not cr;f[#f+1]=h+g;f[#f+1]=i;f[#f+1]=h+g;f[#f+1]=e end end
af(f);dT({h,m,h+r-1,m,h+r-1,m+b-1,h,m+b-1})end
zOo[33]=function(h,m,r,b,bN)ar.hatch(h,m,h+r,m,h+r,m+b,h,m+b,bN or 3)end
zOo[34]=function(h,m,n)local f,cr={},false
for g=-n,n do local p=a7((n*n-g*g)^0.5+0.5);local i,e=h-p,h+p;if cr then i,e=e,i end;cr=not cr;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
af(f);dT({h-n,m-n,h+n,m-n,h+n,m+n,h-n,m+n})end
zOo[35]=function(h,m,n)local f={};for g=0,10 do local i=g*math.pi/5;f[#f+1]=h+n*math.cos(i);f[#f+1]=m+n*math.sin(i)end;af(f)end
zOo[36]=function(h,t,BY)ie(h,t-(BY and 15 or 20),2)if BY then cD(h-2,t-12,5,7);af({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else cD(h-2,t-17,5,9);af({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
zOo[37]=function(h,m,r,b)af({h+r/2,m,h+r/2,m+b,h+r/2,m+b*0.4,h,m+b*0.4,h+r,m+b*0.4})af({h+1,m,h+4,m+b*0.5,h+1,m+b,h+2,m,h+1,m+b});af({h+r-1,m,h+r-4,m+b*0.5,h+r-1,m+b,h+r-2,m,h+r-1,m+b})bB(h,m,r,b);af({h-2,m+b+1,h+r+2,m+b+1})end
zOo[38]=function(h,m,j)af({h,m,h,m+j,h-5,m+j+5,h+5,m+j+5,h,m+j,h-3,m+j+4,h+3,m+j+4})end
zOo[39]=function(n)local dY=0
for x=1,#n do dY=N(dY,#n[x])end
local br=M(90,330//dY)local h_=M(76,(dk-qZ-62)//#n)return dY,br,h_,240-dY*br//2
end
zOo[40]=function(h,r,m,bl,ae)local i9=34
local i,e=h-9,h+r+9
local jz=M(a7(r/2)-4,34)if ae and bl>=3 then local f={};for p=0,3 do local bo,bC,n=h+r-18+p*8,m-i9-14-p*5,2+p;for g=0,5 do f[#f+1]=bo-n*math.cos(g*1.05);f[#f+1]=bC-n*math.sin(g*1.05)end end;af(f)end
if ae then bB(h+r-27,m-i9-10,12,4);g5(h+r-21,m-i9-6,5,22,2);bB(h+r-25,m-i9-6,8,24)end
eG(h+a7(r/2),m-15,6);af({h+a7(r/2)-6,m-15,h+a7(r/2)+6,m-15,h+a7(r/2),m-15,h+a7(r/2),m-21,h+a7(r/2),m-9});dT({h+a7(r/2)-7,m-22,h+a7(r/2)+7,m-22,h+a7(r/2)+7,m-8,h+a7(r/2)-7,m-8})for g=0,4 do
local bu=m-3-g*7
local J,kF=i+jz*(m-bu)/i9,e-jz*(m-bu)/i9
local f,p={J,bu},J+(g%2)*5
while p<kF-4 do f[#f+1]=p;f[#f+1]=bu;f[#f+1]=p;f[#f+1]=bu-4;f[#f+1]=p;f[#f+1]=bu;p=p+9 end
f[#f+1]=kF;f[#f+1]=bu
af(f)end
cD(i-2,m-2,e-i+5,3)af({i,m,i+jz,m-i9,e-jz,m-i9,e,m});af({i+jz,m-i9-1,e-jz,m-i9-1})
dT({i,m,i+jz,m-i9,e-jz,m-i9,e,m})end
zOo[41]=function(ac,g,bl,c,co)local n=ac.r
local dY,br,h_,a2=z6(n)zZz.de0=a.year()local aI=vl(c)local r9=aI and zZz.de0>=1950
local Bb,I3,pL=cy(ac,'p'),cy(ac,'s'),cy(ac,'g')local cs=g.open
ar.lod=0
if a.memKB()>a.COLD then
a.collect()a.coldTrim(a.COLD,true)if a.memKB()>a.COLD then a.Map.forget();a.TownArt.forget();a.collect()end
end
ar.begin(0,qZ-4,479,dk+20,1,0,0,dk)ar.at(0,0)for x=#n,1,-1 do
local aA=dk-(x-1)*h_
local a9=aA-h_
local j=#n[x]for o=1,j do
local eD=n[x]:sub(o,o)
local h=a2+(o-1)*br
local l=co+x*5+o*3
if cs then;(ct[eD]or ct.e)(h+5,br-9,a9+4,aA,l,r9)if o==1 then af({h-4,aA,h-4,aA-16,h-1,aA-16,h-1,aA});af({h-16,aA-10,h-4,aA-10})end
if o==j then af({h+br+1,aA,h+br+1,aA-16,h+br+4,aA-16,h+br+4,aA});af({h+br+4,aA-10,h+br+16,aA-10})end
elseif Bb and eD~='n'and eD~='s'and eD~='o'then r1(h+br//2+(eD=='l'and 24 or eD=='f'and 22 or 0),a9+4,3)end
if not cs then
if bl<5 then local p=h+8+l*7%(br-24);af({p,a9+4,p+5,a9+12,p+1,a9+18,p+7,a9+27,p+4,a9+34});af({p+5,a9+12,p+11,a9+15})end;(ct[eD]or ct[a.Biz and a.Biz.alias(eD)or'e']or ct.e)(h+5,br-9,a9+4,aA-5,l,r9)
if I3 and eD~='k'and eD~='p'and aI and br>70 then g5(h+br-17,aA-14,11,8,2);af({h+br-17,aA-14,h+br-6,aA-14,h+br-6,aA-6,h+br-17,aA-6,h+br-17,aA-14})end
local f={}for p=0,(br-8)//7 do local i=h+4+p*7;f[#f+1]=i;f[#f+1]=aA-4;f[#f+1]=i+3;f[#f+1]=aA-1;f[#f+1]=i+3;f[#f+1]=aA-4 end
af(f)cD(h-(o==1 and 2 or 1),a9,o==1 and 5 or 3,h_)if o==j then cD(h+br-2,a9,5,h_)end
cD(h-2,aA-1,br+5,3)if x==#n or o>#n[x+1]then cD(h-2,a9-1,br+5,4)end
end
dT({h,a9,h+br,a9,h+br,aA,h,aA})end
local ow=n[x+1]and#n[x+1]or 0
if x<#n and j>ow then
local i,e=a2+ow*br+4,a2+j*br
local f={}for p=0,(e-i)//8 do
local w=i+p*8
local u=M(e,w+8)f[#f+1]=w;f[#f+1]=a9-2;f[#f+1]=w;f[#f+1]=a9-13;f[#f+1]=u;f[#f+1]=a9-13;f[#f+1]=w;f[#f+1]=a9-13
f[#f+1]=w;f[#f+1]=a9-11;f[#f+1]=u;f[#f+1]=a9-11;f[#f+1]=w;f[#f+1]=a9-11;f[#f+1]=w;f[#f+1]=a9-2
end
af(f)end
end
local Cx=dk-#n*h_
if cs then elseif g.id=='block'then F2(a2,#n[#n]*br,Cx)else lp(a2,#n[#n]*br,Cx,bl,g.cap>0)end
if pL then for p=0,11 do local h=70+p*31;af({h,dk+14,h,dk+9,h-4,dk+6,h,dk+9,h+4,dk+6,h,dk+9,h,dk+5})end;af({60,dk+15,420,dk+15})end
if pL then ar.tree(60,0,46);ar.tree(24,0,58)else ar.tree(30,0,60);ar.tree(54,0,40,true)end
ar.tree(452,0,64,true);ar.tree(430,0,44,true)if Bb then af({400,dk,400,dk-150,402,dk-150,402,dk,402,dk-142,390,dk-142,413,dk-142});af({413,dk-142,440,dk-132,479,dk-136})end
local eI=qZ+40
af({30,eI,36,eI-8,46,eI-7,52,eI-14,64,eI-12,70,eI-6,80,eI-6,84,eI,30,eI});af({396,eI-20,401,eI-24,406,eI-20,411,eI-24,416,eI-20});af({424,eI-10,428,eI-13,432,eI-10,436,eI-13,440,eI-10})af({0,dk+1,479,dk+1});af({0,dk+2,479,dk+2})
ar.hatch(0,dk+4,479,dk+4,470,dk+18,-9,dk+18,9)local F=ar.tidy(16)ar.out={}return F
end
zOo[42]=function(c,k,ac,bl)return table.concat({c.id,k,ac.k,bl<3 and 0 or bl<5 and 1 or 2,a.year(),ac.up,table.concat(ac.r,','),vl(c)and 1 or 0},';')
end
zOo[43]=function(c,k,ac)local g,f=y.at(c,k)local bl=y.condOf(f)local L=it(c,k,ac,bl)if not(zZz.eA1 and zZz.eA1.key==L)then
zZz.eA1=nil
zZz.eA1={key=L,out=kc(ac,g,bl,c,a.hash(a.st.seed,hR(c,k),79)%97)}end
return zZz.eA1.out
end
zOo[44]=function(cP)if cP=='e'then return d(-1725),d(-1726)end
if jl[cP]then return a.T(jl[cP][2]),a.cap(a.T(jl[cP][4]))..'.'end
local h=cP:find('%u')and xR:get(cP)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cP)if e then return e[1],e[2]end
return'?',''end
zOo[45]=function(l,m,j)for p,aF in ipairs(s.wrap(l,17,444))do if p<=j then s.text(16,m+(p-1)*s.step(21,j,j*24),aF,17)end end
end
zOo[46]=function(t,i)local q,b=a.st,a.st.hero
local c,k=q.towns[i.t],i.i
local g,f=y.at(c,k)
if not g or not jk:index(g.id)or y.condOf(f)==0 then
s.bold(16,92,d(-1747),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local ac=jV(c,k)local n=ac.r
local aD=y.ownerOf(f)==2
local fe=g.cap==0 and a.Biz and a.Biz.of(c,k)
local ax=aD and b.town==c.id and(g.cap>0 or fe)local L=hR(c,k)if zZz.bG2.key~=L then zZz.bG2={key=L,f=1,c=1,up=i.own and aD and'own'or nil}end
zZz.bG2.f=Z(zZz.bG2.f,1,#n);zZz.bG2.c=Z(zZz.bG2.c,1,#n[zZz.bG2.f])local hP=wO(g)or fe
local bl=y.condOf(f)s.bold(16,87,a.T(g.name),22)
s.text(16,114,y.name(c)..d(-1748)..bl..(g.open and d(-1749)or d(-1750))..fS(n)..(hP and(fe and d(-1751)or d(-1752))or''),16)ar.show(t,n6(c,k,ac))
local dY,br,h_,a2=z6(n)for x=1,#n do
for o=1,#n[x]do
local h,m=a2+(o-1)*br,dk-x*h_
if not zZz.bG2.up and not zZz.bG2.add and x==zZz.bG2.f and o==zZz.bG2.c then for p=3,5 do t:rect(h+p,m+p,br-2*p,h_-2*p)end end
s.hit(h,m,br,h_,function()zZz.bG2.f,zZz.bG2.c,zZz.bG2.up,zZz.bG2.add,zZz.bG2.pick=x,o,nil,nil,false end)
end
end
if ax and hP then
for x=1,#n+1 do
if rn(ac,g,x,fe)then
local j=n[x]and#n[x]or 0
local h,m=a2+j*br+(x==1 and 8 or br//2-18),dk-x*h_+h_//2-18
if x==#n+1 then h,m=a2-46>4 and a2-46 or 6,N(qZ,dk-#n*h_-38)elseif x==1 then h=M(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()zZz.bG2.add,zZz.bG2.up,zZz.bG2.pick=x,nil,false end)end
end
end
local cd=a.said
if g.cap==0 then
local x=zZz.bG2.add
if x and ax and rn(ac,g,x,fe)then
s.bold(16,454,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1755)..x,20)
cc(d(-1756),481,2)s.btn(8,530,464,54,d(-1757)..a.money(tL(c,g,x)),function()
if xX(c,k,x)then zZz.bG2.f,zZz.bG2.c,zZz.bG2.add=x,#jV(c,k).r[x],nil end
end,true)elseif zZz.bG2.pick and ax then
local C=0
for B,D in ipairs(a.Biz.rooms(c,k)or{})do
local h,m=8+C%3*156,454+C//3*40
if m<650 then
dI(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local mf=iR(c,k)
mf.r[zZz.bG2.f]=mf.r[zZz.bG2.f]:sub(1,zZz.bG2.c-1)..D[1]..mf.r[zZz.bG2.f]:sub(zZz.bG2.c+1)aY.forget();zZz.bG2.pick=false
end
end)C=C+1
end
end
dI(t,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bG2.pick=false end)else
local cP=n[zZz.bG2.f]:sub(zZz.bG2.c,zZz.bG2.c)local ab,av=lM(cP)
s.bold(16,454,ab..(#n>1 and d(-1758)..zZz.bG2.f or''),20)cc(av,481,2)if cP=='e'and ax then s.btn(8,530,464,54,d(-1759),function()zZz.bG2.pick=true end,true)elseif a.Hall then a.Hall.panel(c,k,g,f,530)end
end
if cd then cc(cd,656,2)end
return
end
if zZz.bG2.pick and ax then
local C=0
for B,v in ipairs(xy)do
if hP or not v[7]then
local h,m=8+C%3*156,454+C//3*40
dI(t,h,m,152,38,a.T(v[2]),a.money(v[3]*R),function()if IG(c,k,zZz.bG2.f,zZz.bG2.c,v[1])then zZz.bG2.pick=false end end,n[zZz.bG2.f]:sub(zZz.bG2.c,zZz.bG2.c)==v[1])
C=C+1
end
end
dI(t,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bG2.pick=false end)if cd then cc(cd,656,2)end
return
end
local P={}for B,ay in ipairs(xK)do
local ca=cy(ac,ay[1])if ca or aD and not(ay[5]and a.year()<ay[5])then P[#P+1]=ay end
end
local bN=aD and 464//(#P+1)or 93
for j,ay in ipairs(P)do
local h=8+(j-1)*bN
local ca=cy(ac,ay[1])dI(t,h,454,bN-3,40,a.T(ay[6]),not ca and a.money(ay[3]*R)or nil,function()zZz.bG2.up,zZz.bG2.add,zZz.bG2.sell=ay[1],nil,nil end,zZz.bG2.up==ay[1])if ca then s.fill(h+6,481,30,4);s.text(h+42,472,d(-1760),14)end
end
if aD then dI(t,8+#P*bN,454,bN-3,40,d(-1761),nil,function()zZz.bG2.up,zZz.bG2.add,zZz.bG2.sell='own',nil,nil end,zZz.bG2.up=='own')end
local m=502
local x=zZz.bG2.add
if x and ax and rn(ac,g,x)then
s.bold(16,m,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1762)..x,20)
cc(d(-1763),m+27,2)s.btn(8,m+76,464,54,d(-1764)..a.money(tL(c,g,x)),function()
if xX(c,k,x)then zZz.bG2.f,zZz.bG2.c,zZz.bG2.add=x,#jV(c,k).r[x],nil end
end,true)elseif zZz.bG2.up=='own'and aD then
local cS,fM=i1(c,k),not ax and d(-944)or nil
s.bold(16,m,Cd(c,k,ac),18)if g.cap<=8 then
local a_=C7(c,k,ac,2)
local function iy(aZ)return function()if fM then a.note(fM)else aZ()end end end
dI(t,8,m+24,152,40,d(-1765),nil,iy(function()Jy(c,k)end),cS)dI(t,164,m+24,152,40,d(-1766),a.money(C7(c,k,ac,1))..d(-1767),iy(function()CN(c,k,1)end),not cS and ac.m==1)
dI(t,320,m+24,152,40,d(-1768),a_>0 and a.money(a_)..d(-1767)or d(-1769),iy(function()if a_>0 then CN(c,k,2)else a.note(d(-1770))end
end),not cS and ac.m~=1 and Ad(ac.r)>0)else cc(a.F(d(-1771),y.numOf(f),g.cap),m+24,2)end
if cS then
local b=a.st.hero
b.staff=b.staff or{}for j,r in ipairs{{'c',d(-1772),60},{'m',d(-1773),50}}do
local aB=E.pay(c,1)*r[3]//100
dI(t,8+(j-1)*232,m+70,228,42,r[2],b.staff[r[1]]and d(-1774)..a.money(aB)..d(-1767)or d(-1775)..a.money(aB)..d(-1767),function()b.staff[r[1]]=not b.staff[r[1]]or nil;a.note(b.staff[r[1]]and d(-1776)or d(-1777))end,b.staff[r[1]])
end
end
local O=y.price(c,k)*4//5
if a.Hall.razing(c,k)then cc(a.F(d(-1778),c.rz[k][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1779),function()if bl<10 then s.go('repair',{t=i.t,i=k})else a.note(d(-1780))end end)
s.btn(124,m+118,112,48,d(-1781),function()if a.Hall.canRaze(c,g,f,k)then s.go('hall_raze',{t=i.t,i=k})else a.note(d(-1782))end
end)s.btn(240,m+118,232,48,d(-1783)..a.money(O),function()
if fM then a.note(fM);return end
s.ask(d(-1784),a.money(O),d(-830),function()local W,am=X.run(X.by[cS and'sell_home'or'sell'],nil,not cS and k or nil)if W then zZz.bG2={};s.back()end
return not W and am or nil
end)end)
elseif zZz.bG2.up then
local ay=lJ[zZz.bG2.up]s.bold(16,m,CL(ay,c),20)cc(a.cap(a.T(ay[4]))..(ay[5]and a.year()<ay[5]and d(-1785)..ay[5]..d(-1786)or'')..'.',m+27,2)if cy(ac,ay[1])then s.text(16,m+90,d(-1787),18)
elseif ax then s.btn(8,m+76,464,54,d(-1788)..a.money(ay[3]*R),function()Fq(c,k,ay[1])end,true)end
else
local Q=n[zZz.bG2.f]:sub(zZz.bG2.c,zZz.bG2.c)local v=jl[Q]local p=vR(ac,zZz.bG2.f,zZz.bG2.c)s.bold(16,m,Ip(Q)..(v and', '..a.T(xx[p])or'')..(#n>1 and d(-1758)..zZz.bG2.f or''),20)
if v and ax then
for j=1,3 do
dI(t,8+(j-1)*156,m+(s.big()and 21 or 24),152,s.big()and 40 or 36,a.cap(a.T(xx[j])),j>p and a.money(v[3]*R*(q_[j]-q_[p])//100)or nil,function()IF(c,k,zZz.bG2.f,zZz.bG2.c,j)end,j==p)end
cc(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cc(v and a.cap(a.T(v[4]))..'.'or d(-1726),m+27,2)end
if ax then
local ya=Q=='w'and i1(c,k)s.btn(8,m+76,ya and 228 or 464,54,v and d(-1789)or d(-1759),function()zZz.bG2.pick=true end,true)
if ya then s.btn(244,m+76,228,54,d(-1790),function()FS(c,k)end)end
end
end
local iS=zZz.bG2.up=='own'and aD and 676 or 646
if cd then cc(cd,iS-4,2)elseif not aD then s.text(16,iS,d(-1791),16)
elseif not ax then s.text(16,iS,d(-1792),16)else
local ks=iY(c,k,i1(c,k))local l=ks>0 and d(-1793)..a.money(ks)..d(-1794)or hP and d(-1795)or d(-1796)
s.text(16,iS,l,16)end
end
zOo[47]=function(i)return{{'img',0,function(t)a8(t,i)end}}end
zOo[48]=function(h,m,r,b,bN)ar.hatch(h,m,h,m+b,h+r,m+b,h+r,m,bN or 3)end
zOo[49]=function(h,m,r,b)af({h+2,m+b-3,h+r*0.4,m+4,h+r*0.6,m+b-5,h+r*0.75,m+5,h+r-2,m+b-3});bB(h,m,r,b)end
zOo[50]=function(h,r,c,t,l)local e=M(r-4,46)cD(h+2,t-20,3,20);bB(h+5,t-15,9,5);g5(h+15,t-14,e-18,8,3);bB(h+5,t-14,e-6,9);cD(h+e-2,t-12,2,12);af({h+5,t-4,h+e-2,t-4})
if r>58 then bB(h+r-12,t-11,10,11);af({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
iA(h+a7(r/2)-7,c+6,15,17)end
zOo[51]=function(h,r,c,t,l,r9)af({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})cD(h+6,t-25,9,4);bB(h+2,t-20,17,20);cD(h+6,t-12,9,7);af({h+4,t-16,h+17,t-16})
if r9 and r>50 then bB(h+21,t-33,13,33);af({h+21,t-22,h+34,t-22});cD(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then af({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});af({h+r-6,t-13,h+r-6,t});eG(p+7,t-17,2);bB(p+13,t-19,4,5)end
local m=c+15
for g=0,2 do bB(h+r-8-g*7,m-6-g%2*2,4,6+g%2*2)end
af({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
zOo[52]=function(h,r,c,t,l)if r>60 then
if zZz.de0>=1955 then bB(h+r-17,t-20,15,12);bB(h+r-15,t-18,9,8);af({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bB(h+r-16,t-20,14,12);bR(h+r-14,t-18,10,8,2)end
af({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
bE(h+16,t-2,true)local e=M(r-8,42)bB(h+2,t-14,5,12);bB(h+e-2,t-14,5,12);bB(h+7,t-9,e-9,6);g5(h+8,t-19,e-11,9,5);bB(h+7,t-20,e-9,12)af({h+4,t-2,h+4,t});af({h+e,t-2,h+e,t})
hX(h+a7(r/2)-10,c+8,20,13)end
zOo[53]=function(h,r,c,t,l)local e=r>52 and r-22 or r-4
if r>52 then bE(h+r-11,t-1,true);bB(h+r-17,t-10,12,9);af({h+r-18,t-10,h+r-18,t-22,h+r-15,t-22,h+r-15,t-10})end
local j=N(3,a7((t-c-10)/13))for g=0,j-1 do
local m=t-2-g*13
local f,cr,p={},false,h+4
while p<h+e-2 do
local b=7+(p*7+g*5+l)%4
if(p+g)%11~=0 then for C=0,1 do local i,u=m,m-b;if cr then i,u=u,i end;cr=not cr;f[#f+1]=p+C;f[#f+1]=i;f[#f+1]=p+C;f[#f+1]=u end end
p=p+3
end
if#f>=4 then af(f)end
af({h+2,m+1,h+e,m+1})end
af({h+2,t,h+2,t-j*13,h+e,t-j*13,h+e,t,h+e-1,t,h+e-1,t-j*13})end
zOo[54]=function(h,r,c,t,l)local e=M(r-4,48)cD(h+8,t-22,10,5);af({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bB(h+e-16,t-23,11,6)cD(h+2,t-17,e,3);cD(h+5,t-14,3,14);cD(h+e-4,t-14,3,14);af({h+8,t-5,h+e-4,t-5})
local m=c+10
af({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cD(h+25,m,8,4);af({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});af({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
zOo[55]=function(h,r,c,t,l)local e=M(r-6,44)bE(h+12,t-1,true);bB(h+23,t-22,12,6);af({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})cD(h+16,t-16,e-14,3);bB(h+e-10,t-13,11,12);af({h+e-10,t-7,h+e+1,t-7});af({h+18,t-13,h+18,t})hX(h+a7(r/2)-13,c+7,26,15)
end
zOo[56]=function(h,r,c,t,l)local e=M(r-14,36)cD(h+2,t-16,2,16);bB(h+4,t-13,7,4);bB(h+4,t-11,e-4,6);g5(h+12,t-11,e-13,5,4);af({h+e,t-5,h+e,t})bB(h+r-11,t-9,10,9);af({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if l%2==0 then bE(h+r-6,t-10)end
iA(h+a7(r/2)-8,c+6,15,16)end
zOo[57]=function(h,r,c,t,l)local j=r>62 and 2 or 1
local e=j==2 and a7((r-8)/2)or M(r-4,46)for g=0,j-1 do
local p=h+2+g*(e+4)for C=0,1 do
local m=t-6-C*20
bB(p+3,m-7,7,4);bB(p+2,m-4,e-4,5)if(l+g+C)%3~=0 then ie(p+8,m-8,2);g5(p+12,m-9,e-17,6,2);af({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cD(p,t-36,2,36);cD(p+e-2,t-36,2,36)end
end
zOo[58]=function(h,r,c,t,l)local e=M(r-6,40)bE(h+e-8,t-10);bB(h+8,t-24,10,3);af({h+13,t-21,h+13,t-17})cD(h+3,t-17,e,2);bR(h+4,t-14,e-2,14,5);bB(h+4,t-15,e-2,15)for g=0,1 do
local m=c+13+g*12
for p=0,a7((r-8)/8)-1 do local b=4+(p*3+g+l)%4;if(p+g)%3==0 then cD(h+4+p*8,m-b,5,b)else bB(h+4+p*8,m-b,5,b)end end
af({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
zOo[59]=function(h,r,c,t,l)local o=h+16
eG(o,t-22,10);eG(o,t-22,4);for g=0,3 do local i=g*math.pi/4;af({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
af({o-4,t-32,h+r-14,c+9,h+r-12,c+13,o+8,t-14});eG(h+r-12,c+10,4)bB(h+4,t-12,24,12);g5(h+5,t-11,22,10,3)if r>42 then bE(h+r-12,t)end
if r>60 then bB(h+r-32,t-8,9,8);bB(h+r-30,t-15,8,7)end
end
zOo[60]=function(h,r,c,t,l)af({h+9,t-25,h+9,c});af({h+11,t-25,h+11,c})
for g=0,2 do ie(h+6+g*4,t-24-g%2*2,2)end
cD(h+5,t-11,9,6);bB(h+2,t-21,16,21)for g=0,2 do local p=h+22+g*7;af({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=M(r-24,44)local p=h+r-e
bE(p+e-12,t-23,true)cD(p+a7(e/2),t-23,e-a7(e/2),3);cD(p,t-11,e,3)
af({p+e-2,t-20,p+e-2,t});af({p+a7(e/2)+1,t-20,p+a7(e/2)+1,t-11});af({p+2,t-8,p+2,t})if r>52 then bB(p+5,t-18,9,7);af({p+5,t-15,p+14,t-15});af({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
zOo[61]=function(h,r,c,t,l)local e=M(r-4,66)
local i=h+2
ie(i+a7(e*0.22),t-5,5);ie(i+a7(e*0.78),t-5,5)af({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});af({i+e*0.54,t-25,i+e*0.54,t-8})cD(i+e-3,t-14,3,3);af({i+e*0.46,t-13,i+e*0.5,t-13})af({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
dT({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})eG(h+8,c+11,6);eG(h+8,c+11,3)local m=c+16
for g=0,2 do bB(h+r-9-g*8,m-8,6,8)end
af({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
zOo[62]=function(h,r,c,t,l)
r1(h+a7(r/2),c,6)local e=a7(r/2)-6
for g=0,1 do
local p=h+3+g*(e+4)bB(p,t-9,e,4);af({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(l+g)%2==0 then bE(p+8,t-4,true)end
end
if r>60 then iA(h+4,c+6,12,18)end
end
zOo[63]=function(h,r,c,t,l)local o=h+a7(r/2)
bB(o-14,t-14,28,14);g5(o-13,t-13,26,4,2)af({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for g=-1,1,2 do local p=o+g*11;cD(p-1,t-22,3,8);af({p,t-23,p,t-27})end
af({o-8,c+26,o-8,c+10,o-4,c+5,o+4,c+5,o+8,c+10,o+8,c+26,o-8,c+26})end
zOo[64]=function(h,r,c,t,l)
local o=h+a7(r/2)af({o,c,o,c+6})af({o-11,c+26,o-8,c+12,o-4,c+6,o+4,c+6,o+8,c+12,o+11,c+26,o-11,c+26});ie(o,c+29,2)af({o+7,c+26,o+7,t-3,o+5,t,o+9,t})end
zOo[65]=function(h,r,c,t,l)bB(h+4,c+6,M(38,r-10),18);af({h+8,c+11,h+20,c+11,h+8,c+16,h+26,c+16})
for g=0,1 do
local p=h+6+g*26
if p+20<h+r then cD(p,t-12,18,3);af({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});bE(p+9,t-1,true)end
end
end
zOo[66]=function(h,r,c,t,l)for g=0,r>66 and 1 or 0 do
local p=h+2+g*34
cD(p,t-16,2,16);bB(p+2,t-11,28,5);af({p+29,t-6,p+29,t})
if(l+g)%2==0 then ie(p+7,t-14,2);g5(p+10,t-15,18,4,2)end
end
af({h+r-8,c+6,h+r-8,c+18,h+r-8,c+11,h+r-13,c+11,h+r-3,c+11})end
zOo[67]=function(h,r,c,t,l)bB(h+4,t-14,32,4);af({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});g5(h+8,t-18,22,4,2)
r1(h+20,c,9);if r>48 then bE(h+r-10,t)end
end
zOo[68]=function(h,r,c,t,l)bB(h+3,t-9,24,5);if l%2==0 then bE(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do af({p,c+2,p,t})end
af({h+r-32,c+18,h+r-2,c+18})end
zOo[69]=function(h,r,c,t,l)bE(h+14,t-12)
cD(h+2,t-16,r-4,3);bB(h+2,t-13,r-4,13)for p=h+6,h+26,5 do af({p,t-16,p,t-34})end
af({h+4,t-34,h+28,t-34})if r>50 then bE(h+r-12,t)end
end
zOo[70]=function(h,r,c,t,l)for g=0,N(1,a7((r-6)/14))-1 do
for C=0,(l+g)%3 do local i,e=h+3+g*14,t-12-C*12;bB(i,e,12,12);af({i,e,i+12,e+12})end
end
end
zOo[71]=function(h,r,c,t,l)local o=h+a7(r/2)bB(o-16,t-34,32,34);bB(o-13,t-31,26,28);eG(o,t-17,7);af({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
zOo[72]=function(h,r,c,t,l)cD(h,c,r,4);cD(h,t-8,r,3)af({h+2,c+4,h+12,t-11,h+2,t-11});af({h+r-2,c+4,h+r-12,t-11,h+r-2,t-11})
bE(h+a7(r/2),t-8)end
zOo[73]=function(h,r,c,t,l)cD(h+3,t-15,r-8,3);af({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for g=0,2 do local p=h+9+g*10;af({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for g=0,3 do bB(h+6+g*8,c+8,5,7)end
af({h+4,c+15,h+40,c+15})end
zOo[74]=function(h,r,c,t,l)bB(h+4,t-28,26,28);eG(h+17,t-19,4);cD(h+8,t-8,18,5)af({h+24,t-28,h+24,c+6,h+r-4,c+6})if r>46 then bE(h+r-10,t)end
end
zOo[75]=function(h,r,c,t,l)for g=0,1 do local i=h+3+g*14;bB(i,t-10,12,10);af({i+2,t-7,i+10,t-7})end
bB(h+10,t-20,12,10)if r>54 then local p=h+r-28;bB(p,t-16,20,9);af({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bB(p+18,t-20,7,6)end
end
zOo[76]=function(h,r,c,t,l)bB(h+4,t-30,24,30);g5(h+9,t-16,14,8,2);af({h+8,t-30,h+12,c+4,h+20,c+4,h+24,t-30})
af({h+r-18,c,h+r-18,t-26});af({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then bE(h+36,t)end
end
zOo[77]=function(h,r,c,t,l)cD(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do eG(p,t-9,3)end
for p=h+8,h+r-12,14 do bB(p,t-21,7,7)end
bE(h+r-10,t-14);af({h+4,c+8,h+r-4,c+8});r1(h+a7(r/2),c+8,4)end
zOo[78]=function(h,r,c,t,l)for p=h+4,h+r-18,14 do bB(p,t-12,11,7);af({p+1,t-5,p+1,t,p+10,t-5,p+10,t});ie(p+5,t-14,2)end
bE(h+r-8,t);iA(h+a7(r/2)-7,c+6,14,15)end
zOo[79]=function(h,r,c,t,l)
bB(h+4,t-10,26,4);af({h+8,t-6,h+8,t,h+26,t-6,h+26,t})af({h+17,t-10,h+17,c+6,h+10,c+6});bB(h+6,c+6,9,12)cD(h+r-18,t-30,3,30);bB(h+r-15,t-30,12,26);bE(h+r-8,t)end
zOo[80]=function(h,r,c,t,l)for p=0,(r-8)//10 do
local i,fv=h+5+p*10,20+(l+p)%3*6
af({i,t,i,t-fv});eG(i,t-fv-4,4);af({i,t-fv//2,i+4,t-fv//2-4})end
bB(h+1,t-4,r-2,4)end
zOo[81]=function(h,r,c,t,l)local A=h+r//2
bB(A-28,t-14,56,14);bB(A-31,t-17,62,3);cD(A-3,t-46,7,32);bB(A-14,t-51,28,5)for p=-1,1,2 do af({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
af({A,t-54,A,t-68})end
zOo[82]=function(h,r,c,t,l)local A=h+r//2
bB(A-14,t-28,28,28);bB(A-18,t-32,36,4)cD(A-4,t-58,9,24);ie(A,t-64,5);af({A+4,t-54,A+16,t-70});af({A-4,t-54,A-12,t-42})af({A-3,t-34,A-3,t-38});af({A+3,t-34,A+3,t-38})
end
zOo[83]=function(h,r,c,t,l)g5(h+2,t-34,r-4,34,3)local f={h+2,t-34}for p=0,(r-4)//12 do f[#f+1]=h+8+p*12;f[#f+1]=t-42;f[#f+1]=h+14+p*12;f[#f+1]=t-34 end
af(f)end
zOo[84]=function(h,r,c,t,l)ar.tree(h+14,0,64,true)af({h+r-12,t,h+r-12,t-60});af({h+r-12,t-60,h+r-18,t-60});eG(h+r-19,t-56,4)
local A=h+r//2+4
cD(A-16,t-14,32,4);af({A-14,t-10,A-14,t});af({A+14,t-10,A+14,t})af({A-16,t-14,A-16,t-26,A+16,t-26});bE(A-4,t-10,true)end
zOo[85]=function(h,r,c,t,l)local i,e=h+2,h+r-2
local f={i,t-46}for p=0,(e-i)//10 do f[#f+1]=i+p*10+5;f[#f+1]=t-40;f[#f+1]=math.min(e,i+p*10+10);f[#f+1]=t-46 end
af(f);af({i,t-46,i+8,t-60,e-8,t-60,e,t-46});af({i+2,t-46,i+2,t});af({e-2,t-46,e-2,t})bB(i+5,t-18,e-i-10,18)for p=0,3 do ie(i+12+p*9,t-22,4)end
bE(e-12,t-18)end
zOo[86]=function(h,r,c,t,l)local f={h+2,t}for p=0,4 do f[#f+1]=h+2+p*(r-4)//5;f[#f+1]=t-10-p*11;f[#f+1]=h+2+(p+1)*(r-4)//5;f[#f+1]=t-10-p*11 end
f[#f+1]=h+r-2;f[#f+1]=t
af(f)for p=0,4 do ie(h+7+p*(r-4)//5,t-16-p*11,3)end
end
zOo[87]=function(h,r,c,t,l)af({h+2,t-2,h+r-2,t-2});af({h+r//2,t,h+r//2,t-6})if l%2==0 then bB(h+4,t-30,12,28);af({h+4,t-30,h+10,t-24,h+10,t-2})end
ie(h+r//2+l%7*2,t-7,4);bE(h+r//2-14+l%5*3,t-2)
end
zOo[88]=function(h,r,c,t,l)af({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bB(h+8,t-8,9,8);af({h+8,t-8,h+12,t-14,h+17,t-8})af({h,c+8,h+8,c,h,c+4,h+4,c,h,c+12,h+12,c})
end
zOo[89]=function(t,h,m,r,b,ai,ev,aZ,bn)t:rect(h,m,r,b)if bn then t:rect(h+1,m+1,r-2,b-2);t:rect(h+2,m+2,r-4,b-4)end
local u8,j=s.big(),s.width(ai,16)>r-10 and 13 or 16
if u8 and a.zh then
local n=ev and s.width(ev,14)or 0
if n>r-60 then ev,n=nil,0 end
s.bold(h+5,m+(b-24)//2,s.clip(ai,j,r-10-n),j)if ev then s.text(h+r-4-n,m+(b-24)//2,ev,14)end
else
s.bold(h+5,m+(u8 and 0 or 3),s.clip(ai,j,r-9),j)if ev then s.text(h+5,u8 and m+b-22 or m+22,s.clip(ev,14,r-8),14)end
end
if aZ then s.hit(h,m,r,b,aZ)end
end
end
do
local N,aU,ar,hH,ha,zZz=Sim.coldEnv[4114]()
zOo[24]=function(a2,a9,a0,aA,r,b,bo,bC)zZz.kz11=nil
zZz.lK2,zZz.gN3,zZz.lL4,zZz.kV5=a2,a9,a0,aA
zZz.eT6,zZz.jy9,zZz.dd8,zZz.dz7=r,b,bo,bC
local j=(aA-a9+1)*hH
zZz.gX1=table.create and table.create(j,1)or{}zZz.hI0=table.create and table.create(j,1)or{}for g=0,j do zZz.gX1[g],zZz.hI0[g]=0,0 end
ar.out={}end
zOo[25]=function(f,j,bu)local i,e=1e9,-1e9
local bF,bh=f[j-1],f[j]for g=1,j,2 do
local i7,hZ=f[g],f[g+1]if(bh<=bu and hZ>=bu)or(hZ<=bu and bh>=bu)then
local h,H=bF,i7
if bh~=hZ then h=bF+(bu-bh)*(i7-bF)/(hZ-bh);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
bF,bh=i7,hZ
end
return i,e
end
zOo[26]=function(dg)dg=dg or 18
local lE=13
local gt,j=ar.out,0
local dv,d9={},{}for B,l in ipairs(gt)do
local f=type(l)=='string'and ar.unpack(l)or l
local dp=0
for g=1,#f-3,2 do
local i,e=f[g+2]-f[g],f[g+3]-f[g+1]if i<0 then i=-i end;if e<0 then e=-e end
dp=dp+(i>e and i or e);if dp>=3 then break end
end
if dp>=3 then
j=j+1
gt[j]=type(l)=='string'and l or ar.pack(l)dv[j],d9[j]=f[1]+1024<<15|f[2]+1024,f[#f-1]+1024<<15|f[#f]+1024
end
end
for k=#gt,j+1,-1 do gt[k]=nil end
ar.out,zZz.gX1,zZz.X12,zZz.aC13,zZz.cj14={},{},{},{},nil
local l1={}local function cT(h,m,w)local L=(m//lE)*64+h//lE;local o=l1[L];if not o then o={};l1[L]=o end;o[#o+1]=w end
for g=1,j do
local i,e=dv[g],d9[g]cT((i>>15)-1024,(i&32767)-1024,g);cT((e>>15)-1024,(e&32767)-1024,-g)
end
local function jW(er,eZ,fB,fK,v)if v<=2 then return true end
local vk=0
local hI=zZz.hI0
local dG,dM=(fB-er)/v,(fK-eZ)/v
local as,iS=er+0.5,eZ-zZz.gN3+0.5
for p=1,v-1 do
local h=(as+dG*p)//1|0
if hI[((iS+dM*p)//1|0)*hH+h//ha]>>h%ha&1==0 then vk=vk+1;if vk>1 then return false end end
end
return true
end
local function Hk(h,m)local an,c9=nil,dg+1
local bo,bC=h//lE,m//lE
for eG=0,2 do
for l3=bC-eG,bC+eG do for l2=bo-eG,bo+eG do
if eG==0 or l3==bC-eG or l3==bC+eG or l2==bo-eG or l2==bo+eG then
local o=l1[l3*64+l2]if o then
for C=#o,1,-1 do
local w=o[C]local g=w<0 and-w or w
if not gt[g]then o[C]=o[#o];o[#o]=nil
else
local u=w<0 and d9[g]or dv[g]local bF,bh=(u>>15)-1024,(u&32767)-1024
local v=N(math.abs(bF-h),math.abs(bh-m))if v<c9 and jW(h,m,bF,bh,v)then an,c9=w,v end
end
end
end
end
end end
if an and c9<=eG*lE then break end
end
return an
end
local cA,nk={},0
local cj
local wA=0
local function ad(h,m)if#cj>=112 then local i,e=cj[#cj-1],cj[#cj];cj={i,e};cA[#cA+1]=cj end
if cj[#cj-1]~=h or cj[#cj]~=m then cj[#cj+1]=h;cj[#cj+1]=m end
end
for l=1,j do
if gt[l]then
cj={};cA[#cA+1]=cj
local w=l
while w do
local g=w<0 and-w or w
local f=ar.unpack(gt[g])gt[g]=false
if w>0 then
if#cj+#f<=112 then
local j,aR=#cj,1
if j>0 and cj[j-1]==f[1]and cj[j]==f[2]then aR=3 end
table.move(f,aR,#f,j+1,cj)
else for C=1,#f,2 do ad(f[C],f[C+1])end end
else for C=#f-1,1,-2 do ad(f[C],f[C+1])end end
wA=wA+1;if wA%25==0 then aU.pause(8)end
w=Hk(cj[#cj-1],cj[#cj])end
while nk<#cA do
nk=nk+1
cA[nk]=ar.pack(cA[nk])end
end
end
ar.out=cA
zZz.gX1,zZz.hI0={},{}return cA
end
end
do
local ce,q=Sim.coldEnv[4133]()
zOo[90]=function(c,k)local L=c.id*1000+k;return ce(c,k)and q().f[L]and L end
end
do
local a,nI=Sim.coldEnv[4134]()
zOo[91]=function(c,g)local Y=a.st.civ and a.st.civ.of
if not(Y and Y.c==c.id)then return end
for B,d4 in ipairs(nI)do
if d4[5]and(' '..d4[5]..' '):find(' '..g.id..' ',1,true)then return Y.b[d4[1]]or 100,a.T(d4[2])end
end
end
end
do
local G,a,b9,d,ll,s,y=Sim.coldEnv[4148]()
zOo[92]=function(c,k,g,f,m)
local cA,aF
if g.pub and a.Civic and a.Civic.keep then cA,aF=a.Civic.keep(c,g)end
local l
if cA then
l=a.F(d(-12632),aF,cA)..' '..(cA<100 and d(-12633)or cA>100 and d(-12634)or'')
elseif y.ownerOf(f)==2 then l=d(-12635)elseif ll(c,g,f)then l=d(-12636)
elseif g.pub then l=d(-12637)else l=d(-12638)end
local r=a.House.wallOf(c,k)
local BH=b9.razing(c,k)if BH then for p,d4 in ipairs(s.wrap(a.F(d(-12639),BH[1]),16,448))do s.text(16,m+(p-1)*s.step(20,2,42),d4,16)end;return end
l=a.F(d(-12640),a.money(y.price(c,k)))..(r and a.F(d(-12641),a.lower(G(a.House.walls():get(r)[1])))or'')..l
for p,d4 in ipairs(s.wrap(l,16,448))do if p<=2 then s.text(16,m+(p-1)*s.step(20,2,42),d4,16)end end
local n=c.rp and c.rp[k]if n then s.text(16,m+42,a.F(d(-12642),n[1]),16)end
if ll(c,g,f)then
local yh=b9.canRaze(c,g,f,k)
s.btn(8,m+64,yh and 228 or 464,54,d(-1779),function()s.go('repair',{t=c.id,i=k})end,true)if yh then s.btn(244,m+64,228,54,d(-1781),function()s.go('hall_raze',{t=c.id,i=k})end)end
end
end
end
Sim.ov=zOo error('',0)
