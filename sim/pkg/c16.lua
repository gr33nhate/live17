local zOo={}
do
local a,d,y=Sim.coldEnv[4107]()
zOo[1]=function(b,c,j,h)if not(h and y.isOpen(c,h))then return d(-627)end
if not y.roomAt(c,h)then return d(-628)end
if b.home and b.home.town==c.id and b.home.plot==h then return d(-629)end
if b.cash<y.rentAt(c,h)then return a.F(d(-630),a.money(y.rentAt(c,h)))end
end
zOo[2]=function(b)if not b.home then return d(-642)end
if b.home.own then return d(-643)end end
zOo[3]=function(c)local b=a.st.hero
for j=1,#c.plots do
local g,f=y.at(c,j)if g and g.cap>0 and y.ownerOf(f)==2 and not(b.home and b.home.town==c.id and b.home.plot==j)then return j,y.isOpen(c,j)end
end
end
zOo[9]=function(c,j,k)local g=y.at(c,j);return y.price(c,j)*3*k//(2*g.cap)end
end
do
local E,a,ab,bc,d,kw,oQ,sN,y=Sim.coldEnv[4108]()
zOo[4]=function(b,c,j,f)if not f or f.town~=c.id then return d(-728)end
end
zOo[5]=function(b,c,j,f)local am=bc(b,c,j,f)if am then return am end
if f.home==0 or not y.isOpen(c,f.home)then return d(-735)end
if f.rel<40 then return d(-736)end
end
zOo[10]=function(aB,px)local b=a.st.hero
if#b.pp>=ab.MAX()then
local cY
for k,p in ipairs(b.pp)do
if(px or p.rel<=aB.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not cY or p.rel<b.pp[cY].rel)then cY=k end
end
if cY then table.remove(b.pp,cY)elseif not(aB.lt or aB.name)then return end
end
b.pp[#b.pp+1]=aB
return aB
end
zOo[11]=function(c,j,a8,px)local b=a.st.hero
if a.rnd(100)>a8 or not y.isOpen(c,j)then return end
local g,f=y.at(c,j)if g.cap>0 and y.numOf(f)==0 or g.cap==0 and y.staff(c,j)==0 and g.jobs==0 then return end
local n=a.rnd(100000)local aB={f=n%2==0,n=n//2%12+1,s=n//24%#oQ+1,age=17+n//400%45,town=c.id,rel=10,met=a.st.day,lent=0}
for B,p in ipairs(b.pp)do if p.n==aB.n and p.s==aB.s and p.f==aB.f then return end end
if g.cap>0 then aB.home,aB.work=j,kw(c,n,false)else aB.work,aB.home=(g.jobs>0 and y.staff(c,j)>0)and j or kw(c,n,false),kw(c,n,true)end
return ab.add(aB,px)
end
zOo[12]=function(f,v)if v>0 then
v=math.max(1,v+E.q(5))local b=a.st.hero
local cG=b.traits
if cG and((a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))or(cG.foreign and b.shifts<156))then v=math.max(1,v*6//10)end
end
f.rel=a.clamp(f.rel+v,0,100);f.last=a.st.day end
zOo[13]=function(b,c,j,f)sN(f,-4);E.night('friend');return a.F(d(-737),ab.name(f))end
end
do
local E,X,a,ab,ag,at,d,e5,s,y=Sim.coldEnv[4117]()
zOo[6]=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'h',d(-812)}}local ae=b.home
if ae then
local hh=q.towns[ae.town]local g=y.at(hh,ae.plot)e[#e+1]={'t',a.T(g.name)..', '..y.name(hh)..'. '..(ae.kin and d(-813)
or ae.own and d(-814)or ae.flat and a.F(d(-815),ae.flat,a.money(X.flatFee(hh,ae.plot,ae.flat)))or a.F(d(-816),a.money(y.rentAt(hh,ae.plot))))}
else e[#e+1]={'t',d(-817)}end
a.Archive.rows(e)a.Bio.rows(e,b)if ae and ae.own then e[#e+1]={'b',d(-818),function()if a.House and a.st.hero.town==ae.town then a.House.ensure(q.towns[ae.town],ae.plot)end;s.go('house',{t=ae.town,i=ae.plot,own=true})end}end
if at.estates then e[#e+1]={'b',d(-819),s.link('estates')}end
e[#e+1]={'s',d(-820)}
if ae and ae.town==c.id then e[#e+1]=e5('sleep_home')end
if y.has(c,'bed')then e[#e+1]=e5('sleep_inn',nil,nil,nil,a.T(y.at(c,y.find(c,'bed')[1]).name))else e[#e+1]={'s',d(-821)}end
for B,f in ipairs(b.pp)do if not X.can(X.by.stay,nil,f)then e[#e+1]=e5('stay',nil,f,a.F(d(-822),ab.name(f)))end end
e[#e+1]=e5('sleep_out')e[#e+1]={'gap',8}for j=1,#c.plots do
local g,f=y.at(c,j)if g and g.cap>0 and y.ownerOf(f)==2 and y.isOpen(c,j)and not(ae and ae.town==c.id and ae.plot==j)then
e[#e+1]=e5('move_in',nil,j,a.F(d(-823),a.lower(a.T(g.name))))end
end
local al=y.rooms(c,b.home)local dB
for Q=1,5 do
local j=al[ag.list[Q].id]if j then
if not dB then e[#e+1]={'t',d(-824)};dB=true end
e[#e+1]=e5('rent',nil,j,a.T(y.at(c,j).name),a.money(y.rentAt(c,j))..d(-825))end
end
for Q=1,5 do
local j=al[ag.list[Q].id]if j and ag.list[Q].cap>8 then
if dB~=2 then e[#e+1]={'t',d(-826)};dB=2 end
local aN={'g'}for k=2,4 do aN[#aN+1]={a.F(d(-827),k,a.money(X.flatPrice(c,j,k))),function()s.go('flat',{t=c.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(y.at(c,j).name)}e[#e+1]=aN
end
end
if ae and ae.flat and ae.town==c.id then
e[#e+1]={'b',d(-828),function()s.ask(d(-829),a.money(X.flatPrice(c,ae.plot,ae.flat)*4//5),d(-830),function()return a.F(d(-831),a.money(X.sellFlat(b)))end)end,a.money(X.flatPrice(c,ae.plot,ae.flat)*4//5)}
end
if not dB then e[#e+1]={'t',d(-832)}end
if ae and(ae.rent or ae.kin)then e[#e+1]=e5('leave_home',nil,nil,ae.town~=c.id and a.F(d(-833),y.name(q.towns[ae.town]))or nil)end
if ae and ae.town==c.id and ae.own then e[#e+1]=e5('sell_home',nil,nil,nil,a.money(a.px(ag.cost((y.at(c,ae.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(X.ownHome(c)or ae and ae.own)and d(-834)or d(-835)}
local g=ag.list[ag.by.hut]e[#e+1]={'b',d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end,d(-837)..a.money(y.cost(c,g)*45//100+y.land(c)),y.scan(c).free==0 and d(-838)or nil}
end
return e
end
end
do
local I,a,d,s,yx=Sim.coldEnv[4150]()
zOo[7]=function(e,b)if b.settled==b.town and(b.adjust or 0)>0 then
e[#e+1]={'bar',d(-12761),(56-b.adjust)*100//56}e[#e+1]={'s',a.F(d(-12762),(b.adjust+I.speed(b)-1)//I.speed(b))}
end
e[#e+1]={'b',d(-9772),s.link('wards')}if b.home and b.home.town==b.town then e[#e+1]=s.action('neighbours')end
end
zOo[17]=function(b,c)
local p=yx(b)if b.settled==b.town and(b.adjust or 0)>0 then b.adjust=math.max(1,b.adjust-5)end
local f=a.People.chance(c,b.home.plot,math.min(90,35+p.services*4+p.prestige*2))if f then f.rel=math.min(100,f.rel+6);return a.People.name(f)end
a.Mind.change(b,-2)
return d(-12760)end
end
do
local jS,y=Sim.coldEnv[4106]()
zOo[8]=function(c,bw)local g=c and bw and bw>0 and y.at(c,bw);return g and jS[g.id]end
end
do
local s=Sim.coldEnv[4111]()
zOo[14]=function(b0,av,aX,a_,cK,G4)s.go('ask',{b0,av,aX,a_,cK,G4})end
end
do
local a=Sim.coldEnv[4140]()
zOo[15]=function(h,bN)local ia=h.hist;ia[#ia+1]={a.year(),bN[1],bN[2]};if#ia>6 then table.remove(ia,1)end end
end
do
local aj,ak=Sim.coldEnv[4142]()
zOo[16]=function(K,i)i.key=K;return aj.push('dr'..#ak:get(K).o,i)end
end
do
local Ez,W,a=Sim.coldEnv[4160]()
zOo[18]=function(c,j,a8,px)local f=Ez(c,j,a8,px)local u=f and a.Rep.at(c,f.work)if u then f.rel=W(f.rel+a.Rep.get(u)//10,0,100)end
return f
end
end
do
local a,dq,jA=Sim.coldEnv[4171]()
zOo[19]=function(z)if not z or not dq:find(' '..z..' ',1,true)then return end
local b=a.st.hero
local O=b.lastActs or{}b.lastActs=O
local j=jA(O,z)if j then table.remove(O,j)end
table.insert(O,1,z)O[5]=nil
end
end
do
local B8,BC,Ca,Cv,E,E9,EI,Fa,Fk,HI,HW,HX,IP,M,P,R,W,X,a,a6,aZ,af,ag,ap,bD,bO,bb,by,cJ,cf,cq,cy,d,d9,dC,dV,dY,df,ez,fL,gZ,h6,hK,hQ,iL,iQ,iU,ij,is,jL,jf,jg,lD,ld,lw,nP,oX,q2,qE,qF,rL,s,tu,u8,vB,wx,xC,xd,xe,xq,xw,y,zE,zK,zZz=Sim.coldEnv[4122]()
zOo[20]=function(c,j,bY)return M(bY,2+a.hash(a.st.seed,hK(c,j),77)%4)end
zOo[21]=function(c,j)local g,f=y.at(c,j)local O=jf:get(g.id)or jf:get('hut')local fp=O[((g.v or 1)-1)%#O+1]or O[1]
local ac={k=f&63,r={},up='',inv=0,m=0,w=0,q=Fa(c,j,g.cap)}for x=1,#fp do ac.r[x]=fp[x]end
local aU=a.st.plans and a.st.plans[hK(c,j)]if aU and aU.k==ac.k then ac.r={};for x=1,#aU.r do ac.r[x]=aU.r[x]end end
local c9=a.year()for o in(fp.up or''):gmatch('.')do if lw[o]and(not lw[o][5]or c9>=lw[o][5])then ac.up=ac.up..o end end
return ac
end
zOo[22]=function(c,j)return dV(c,j)or dY(c,j)end
zOo[23]=function()local i=s.stack[#s.stack][2]local q=a.st
local c=q and i and q.towns[i.t]if not c then return end
local g,f=y.at(c,i.i)if not g or not jf:index(g.id)or y.condOf(f)==0 then return end
local ac=jL(c,i.i)if zZz.et1 and zZz.et1.key==ij(c,i.i,ac,y.condOf(f))then return end
return function()nP(c,i.i,ac)end,d(-1797)end
zOo[27]=function(n)local k=0;for x=1,#n do k=k+#n[x]end;return k end
zOo[28]=function(ac,cN)if cN=='p'then return a.year()>=1912 end
if cN=='w'then return a.year()>=1925 end
if cN=='g'then local g=ag.list[ac.k or 0];return g~=nil and g.garden==true end
return ac.up:find(cN,1,true)~=nil
end
zOo[29]=function(ac,x,o)return tonumber((ac.ql and ac.ql[x]or''):sub(o,o))or 1 end
zOo[30]=function(g)return g.cap>0 and g.cap<=30 end
zOo[31]=function(h,m,r,b)af({h,m,h+r,m,h+r,m+b,h,m+b,h,m});d9({h,m,h+r,m,h+r,m+b,h,m+b})end
zOo[32]=function(h,m,r,b)
local f,co={},false
if r>=b then for g=0,b-1 do local i,e=h,h+r-1;if co then i,e=e,i end;co=not co;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
else for g=0,r-1 do local i,e=m,m+b-1;if co then i,e=e,i end;co=not co;f[#f+1]=h+g;f[#f+1]=i;f[#f+1]=h+g;f[#f+1]=e end end
af(f);d9({h,m,h+r-1,m,h+r-1,m+b-1,h,m+b-1})end
zOo[33]=function(h,m,r,b,bM)ap.hatch(h,m,h+r,m,h+r,m+b,h,m+b,bM or 3)end
zOo[34]=function(h,m,n)local f,co={},false
for g=-n,n do local p=a6((n*n-g*g)^0.5+0.5);local i,e=h-p,h+p;if co then i,e=e,i end;co=not co;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
af(f);d9({h-n,m-n,h+n,m-n,h+n,m+n,h-n,m+n})end
zOo[35]=function(h,m,n)local f={};for g=0,10 do local i=g*math.pi/5;f[#f+1]=h+n*math.cos(i);f[#f+1]=m+n*math.sin(i)end;af(f)end
zOo[36]=function(h,u,Bn)h6(h,u-(Bn and 15 or 20),2)if Bn then cJ(h-2,u-12,5,7);af({h+2,u-6,h+7,u-6,h+7,u,h+8,u,h+8,u-7,h+2,u-7})else cJ(h-2,u-17,5,9);af({h-2,u-8,h-2,u,h-1,u,h-1,u-8,h+2,u-8,h+2,u,h+1,u,h+1,u-8})end
end
zOo[37]=function(h,m,r,b)af({h+r/2,m,h+r/2,m+b,h+r/2,m+b*0.4,h,m+b*0.4,h+r,m+b*0.4})af({h+1,m,h+4,m+b*0.5,h+1,m+b,h+2,m,h+1,m+b});af({h+r-1,m,h+r-4,m+b*0.5,h+r-1,m+b,h+r-2,m,h+r-1,m+b})by(h,m,r,b);af({h-2,m+b+1,h+r+2,m+b+1})end
zOo[38]=function(h,m,k)af({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
zOo[39]=function(n)local gm=0
for x=1,#n do gm=P(gm,#n[x])end
local bo=M(90,330//gm)local hT=M(76,(df-qE-62)//#n)return gm,bo,hT,240-gm*bo//2
end
zOo[40]=function(h,r,m,bk,ae)local i3=34
local i,e=h-9,h+r+9
local js=M(a6(r/2)-4,34)if ae and bk>=3 then local f={};for p=0,3 do local bl,bA,n=h+r-18+p*8,m-i3-14-p*5,2+p;for g=0,5 do f[#f+1]=bl-n*math.cos(g*1.05);f[#f+1]=bA-n*math.sin(g*1.05)end end;af(f)end
if ae then by(h+r-27,m-i3-10,12,4);gZ(h+r-21,m-i3-6,5,22,2);by(h+r-25,m-i3-6,8,24)end
ez(h+a6(r/2),m-15,6);af({h+a6(r/2)-6,m-15,h+a6(r/2)+6,m-15,h+a6(r/2),m-15,h+a6(r/2),m-21,h+a6(r/2),m-9});d9({h+a6(r/2)-7,m-22,h+a6(r/2)+7,m-22,h+a6(r/2)+7,m-8,h+a6(r/2)-7,m-8})for g=0,4 do
local bq=m-3-g*7
local L,ku=i+js*(m-bq)/i3,e-js*(m-bq)/i3
local f,p={L,bq},L+(g%2)*5
while p<ku-4 do f[#f+1]=p;f[#f+1]=bq;f[#f+1]=p;f[#f+1]=bq-4;f[#f+1]=p;f[#f+1]=bq;p=p+9 end
f[#f+1]=ku;f[#f+1]=bq
af(f)end
cJ(i-2,m-2,e-i+5,3)af({i,m,i+js,m-i3,e-js,m-i3,e,m});af({i+js,m-i3-1,e-js,m-i3-1})
d9({i,m,i+js,m-i3,e-js,m-i3,e,m})end
zOo[41]=function(ac,g,bk,c,cm)local n=ac.r
local gm,bo,hT,a1=zE(n)zZz.c90=a.year()local aH=u8(c)local rT=aH and zZz.c90>=1950
local AC,Il,pp=cy(ac,'p'),cy(ac,'s'),cy(ac,'g')local cv=g.open
ap.lod=0
if a.memKB()>a.COLD then
a.collect()a.coldTrim(a.COLD,true)if a.memKB()>a.COLD then a.Map.forget();a.TownArt.forget();a.collect()end
end
ap.begin(0,qE-4,479,df+20,1,0,0,df)ap.at(0,0)for x=#n,1,-1 do
local aA=df-(x-1)*hT
local bi=aA-hT
local k=#n[x]for o=1,k do
local ew=n[x]:sub(o,o)
local h=a1+(o-1)*bo
local l=cm+x*5+o*3
if cv then;(cq[ew]or cq.e)(h+5,bo-9,bi+4,aA,l,rT)if o==1 then af({h-4,aA,h-4,aA-16,h-1,aA-16,h-1,aA});af({h-16,aA-10,h-4,aA-10})end
if o==k then af({h+bo+1,aA,h+bo+1,aA-16,h+bo+4,aA-16,h+bo+4,aA});af({h+bo+4,aA-10,h+bo+16,aA-10})end
elseif AC and ew~='n'and ew~='s'and ew~='o'then rL(h+bo//2+(ew=='l'and 24 or ew=='f'and 22 or 0),bi+4,3)end
if not cv then
if bk<5 then local p=h+8+l*7%(bo-24);af({p,bi+4,p+5,bi+12,p+1,bi+18,p+7,bi+27,p+4,bi+34});af({p+5,bi+12,p+11,bi+15})end;(cq[ew]or cq[a.Biz and a.Biz.alias(ew)or'e']or cq.e)(h+5,bo-9,bi+4,aA-5,l,rT)
if Il and ew~='k'and ew~='p'and aH and bo>70 then gZ(h+bo-17,aA-14,11,8,2);af({h+bo-17,aA-14,h+bo-6,aA-14,h+bo-6,aA-6,h+bo-17,aA-6,h+bo-17,aA-14})end
local f={}for p=0,(bo-8)//7 do local i=h+4+p*7;f[#f+1]=i;f[#f+1]=aA-4;f[#f+1]=i+3;f[#f+1]=aA-1;f[#f+1]=i+3;f[#f+1]=aA-4 end
af(f)cJ(h-(o==1 and 2 or 1),bi,o==1 and 5 or 3,hT)if o==k then cJ(h+bo-2,bi,5,hT)end
cJ(h-2,aA-1,bo+5,3)if x==#n or o>#n[x+1]then cJ(h-2,bi-1,bo+5,4)end
end
d9({h,bi,h+bo,bi,h+bo,aA,h,aA})end
local oe=n[x+1]and#n[x+1]or 0
if x<#n and k>oe then
local i,e=a1+oe*bo+4,a1+k*bo
local f={}for p=0,(e-i)//8 do
local w=i+p*8
local t=M(e,w+8)f[#f+1]=w;f[#f+1]=bi-2;f[#f+1]=w;f[#f+1]=bi-13;f[#f+1]=t;f[#f+1]=bi-13;f[#f+1]=w;f[#f+1]=bi-13
f[#f+1]=w;f[#f+1]=bi-11;f[#f+1]=t;f[#f+1]=bi-11;f[#f+1]=w;f[#f+1]=bi-11;f[#f+1]=w;f[#f+1]=bi-2
end
af(f)end
end
local BW=df-#n*hT
if cv then elseif g.id=='block'then Fk(a1,#n[#n]*bo,BW)else ld(a1,#n[#n]*bo,BW,bk,g.cap>0)end
if pp then for p=0,11 do local h=70+p*31;af({h,df+14,h,df+9,h-4,df+6,h,df+9,h+4,df+6,h,df+9,h,df+5})end;af({60,df+15,420,df+15})end
if pp then ap.tree(60,0,46);ap.tree(24,0,58)else ap.tree(30,0,60);ap.tree(54,0,40,true)end
ap.tree(452,0,64,true);ap.tree(430,0,44,true)if AC then af({400,df,400,df-150,402,df-150,402,df,402,df-142,390,df-142,413,df-142});af({413,df-142,440,df-132,479,df-136})end
local eB=qE+40
af({30,eB,36,eB-8,46,eB-7,52,eB-14,64,eB-12,70,eB-6,80,eB-6,84,eB,30,eB});af({396,eB-20,401,eB-24,406,eB-20,411,eB-24,416,eB-20});af({424,eB-10,428,eB-13,432,eB-10,436,eB-13,440,eB-10})af({0,df+1,479,df+1});af({0,df+2,479,df+2})
ap.hatch(0,df+4,479,df+4,470,df+18,-9,df+18,9)local F=ap.tidy(16)ap.out={}return F
end
zOo[42]=function(c,j,ac,bk)return table.concat({c.id,j,ac.k,bk<3 and 0 or bk<5 and 1 or 2,a.year(),ac.up,table.concat(ac.r,','),u8(c)and 1 or 0},';')
end
zOo[43]=function(c,j,ac)local g,f=y.at(c,j)local bk=y.condOf(f)local K=ij(c,j,ac,bk)if not(zZz.et1 and zZz.et1.key==K)then
zZz.et1=nil
zZz.et1={key=K,out=lD(ac,g,bk,c,a.hash(a.st.seed,hK(c,j),79)%97)}end
return zZz.et1.out
end
zOo[44]=function(cN)if cN=='e'then return d(-1725),d(-1726)end
if jg[cN]then return a.T(jg[cN][2]),a.cap(a.T(jg[cN][4]))..'.'end
local h=cN:find('%u')and xw:get(cN)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cN)if e then return e[1],e[2]end
return'?',''end
zOo[45]=function(l,m,k)for p,aF in ipairs(s.wrap(l,17,444))do if p<=k then s.text(16,m+(p-1)*21,aF,17)end end
end
zOo[46]=function(u,i)
local q,b=a.st,a.st.hero
local c,j=q.towns[i.t],i.i
local g,f=y.at(c,j)if not g or not jf:index(g.id)or y.condOf(f)==0 then
s.bold(16,92,d(-1747),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local ac=jL(c,j)local n=ac.r
local aU=y.ownerOf(f)==2
local e3=g.cap==0 and a.Biz and a.Biz.of(c,j)local ax=aU and b.town==c.id and(g.cap>0 or e3)local K=hK(c,j)if zZz.bE2.key~=K then zZz.bE2={key=K,f=1,c=1,up=i.own and aU and'own'or nil}end
zZz.bE2.f=W(zZz.bE2.f,1,#n);zZz.bE2.c=W(zZz.bE2.c,1,#n[zZz.bE2.f])
local hI=wx(g)or e3
local bk=y.condOf(f)s.bold(16,87,a.T(g.name),22)s.text(16,114,y.name(c)..d(-1748)..bk..(g.open and d(-1749)or d(-1750))..fL(n)..(hI and(e3 and d(-1751)or d(-1752))or''),16)
ap.show(u,nP(c,j,ac))local gm,bo,hT,a1=zE(n)for x=1,#n do
for o=1,#n[x]do
local h,m=a1+(o-1)*bo,df-x*hT
if not zZz.bE2.up and not zZz.bE2.add and x==zZz.bE2.f and o==zZz.bE2.c then for p=3,5 do u:rect(h+p,m+p,bo-2*p,hT-2*p)end end
s.hit(h,m,bo,hT,function()zZz.bE2.f,zZz.bE2.c,zZz.bE2.up,zZz.bE2.add,zZz.bE2.pick=x,o,nil,nil,false end)
end
end
if ax and hI then
for x=1,#n+1 do
if q2(ac,g,x,e3)then
local k=n[x]and#n[x]or 0
local h,m=a1+k*bo+(x==1 and 8 or bo//2-18),df-x*hT+hT//2-18
if x==#n+1 then h,m=a1-46>4 and a1-46 or 6,P(qE,df-#n*hT-38)elseif x==1 then h=M(438,h)end
s.paper(h,m,36,36);u:rect(h,m,36,36);u:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()zZz.bE2.add,zZz.bE2.up,zZz.bE2.pick=x,nil,false end)end
end
end
local cB=a.said
if g.cap==0 then
local x=zZz.bE2.add
if x and ax and q2(ac,g,x,e3)then
s.bold(16,454,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1755)..x,20)
cf(d(-1756),481,2)s.btn(8,530,464,54,d(-1757)..a.money(tu(c,g,x)),function()
if xC(c,j,x)then zZz.bE2.f,zZz.bE2.c,zZz.bE2.add=x,#jL(c,j).r[x],nil end
end,true)elseif zZz.bE2.pick and ax then
local C=0
for B,D in ipairs(a.Biz.rooms(c,j)or{})do
local h,m=8+C%3*156,454+C//3*40
if m<650 then
dC(u,h,m,152,38,D[2],D[3],function()if D[4]()then
local l2=iL(c,j)
l2.r[zZz.bE2.f]=l2.r[zZz.bE2.f]:sub(1,zZz.bE2.c-1)..D[1]..l2.r[zZz.bE2.f]:sub(zZz.bE2.c+1)aZ.forget();zZz.bE2.pick=false
end
end)C=C+1
end
end
dC(u,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bE2.pick=false end)else
local cN=n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)local aa,av=oX(cN)
s.bold(16,454,aa..(#n>1 and d(-1758)..zZz.bE2.f or''),20)cf(av,481,2)if cN=='e'and ax then s.btn(8,530,464,54,d(-1759),function()zZz.bE2.pick=true end,true)elseif a.Hall then a.Hall.panel(c,j,g,f,530)end
end
if cB then cf(cB,656,2)end
return
end
if zZz.bE2.pick and ax then
local C=0
for B,v in ipairs(xe)do
if hI or not v[7]then
local h,m=8+C%3*156,454+C//3*40
dC(u,h,m,152,38,a.T(v[2]),a.money(v[3]*R),function()if HX(c,j,zZz.bE2.f,zZz.bE2.c,v[1])then zZz.bE2.pick=false end end,n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)==v[1])
C=C+1
end
end
dC(u,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bE2.pick=false end)if cB then cf(cB,656,2)end
return
end
local O={}for B,az in ipairs(xq)do
local b9=cy(ac,az[1])if b9 or aU and not(az[5]and a.year()<az[5])then O[#O+1]=az end
end
local bM=aU and 464//(#O+1)or 93
for k,az in ipairs(O)do
local h=8+(k-1)*bM
local b9=cy(ac,az[1])dC(u,h,454,bM-3,40,a.T(az[6]),not b9 and a.money(az[3]*R)or nil,function()zZz.bE2.up,zZz.bE2.add,zZz.bE2.sell=az[1],nil,nil end,zZz.bE2.up==az[1])if b9 then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1760),14)end
end
if aU then dC(u,8+#O*bM,454,bM-3,40,d(-1761),nil,function()zZz.bE2.up,zZz.bE2.add,zZz.bE2.sell='own',nil,nil end,zZz.bE2.up=='own')end
local m=502
local x=zZz.bE2.add
if x and ax and q2(ac,g,x)then
s.bold(16,m,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1762)..x,20)
cf(d(-1763),m+27,2)s.btn(8,m+76,464,54,d(-1764)..a.money(tu(c,g,x)),function()
if xC(c,j,x)then zZz.bE2.f,zZz.bE2.c,zZz.bE2.add=x,#jL(c,j).r[x],nil end
end,true)elseif zZz.bE2.up=='own'and aU then
local cP,gt=iU(c,j),not ax and d(-944)or nil
s.bold(16,m,BC(c,j,ac),18)if g.cap<=8 then
local a2=Cv(c,j,ac,2)
local function iq(a_)return function()if gt then a.note(gt)else a_()end end end
dC(u,8,m+24,152,40,d(-1765),nil,iq(function()IP(c,j)end),cP)dC(u,164,m+24,152,40,d(-1766),a.money(Cv(c,j,ac,1))..d(-1767),iq(function()Ca(c,j,1)end),not cP and ac.m==1)
dC(u,320,m+24,152,40,d(-1768),a2>0 and a.money(a2)..d(-1767)or d(-1769),iq(function()if a2>0 then Ca(c,j,2)else a.note(d(-1770))end
end),not cP and ac.m~=1 and zK(ac.r)>0)else cf(a.F(d(-1771),y.numOf(f),g.cap),m+24,2)end
if cP then
local b=a.st.hero
b.staff=b.staff or{}for k,r in ipairs{{'c',d(-1772),60},{'m',d(-1773),50}}do
local aC=E.pay(c,1)*r[3]//100
dC(u,8+(k-1)*232,m+70,228,42,r[2],b.staff[r[1]]and d(-1774)..a.money(aC)..d(-1767)or d(-1775)..a.money(aC)..d(-1767),function()b.staff[r[1]]=not b.staff[r[1]]or nil;a.note(b.staff[r[1]]and d(-1776)or d(-1777))end,b.staff[r[1]])
end
end
local N=y.price(c,j)*4//5
if a.Hall.razing(c,j)then cf(a.F(d(-1778),c.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1779),function()if bk<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1780))end end)
s.btn(124,m+118,112,48,d(-1781),function()if a.Hall.canRaze(c,g,f,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1782))end
end)s.btn(240,m+118,232,48,d(-1783)..a.money(N),function()
if gt then a.note(gt);return end
s.ask(d(-1784),a.money(N),d(-830),function()local U,am=X.run(X.by[cP and'sell_home'or'sell'],nil,not cP and j or nil)if U then zZz.bE2={};s.back()end
return not U and am or nil
end)end)
elseif zZz.bE2.up then
local az=lw[zZz.bE2.up]s.bold(16,m,B8(az,c),20)cf(a.cap(a.T(az[4]))..(az[5]and a.year()<az[5]and d(-1785)..az[5]..d(-1786)or'')..'.',m+27,2)if cy(ac,az[1])then s.text(16,m+90,d(-1787),18)
elseif ax then s.btn(8,m+76,464,54,d(-1788)..a.money(az[3]*R),function()EI(c,j,az[1])end,true)end
else
local Q=n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)local v=jg[Q]local p=vB(ac,zZz.bE2.f,zZz.bE2.c)s.bold(16,m,HI(Q)..(v and', '..a.T(xd[p])or'')..(#n>1 and d(-1758)..zZz.bE2.f or''),20)
if v and ax then
for k=1,3 do
dC(u,8+(k-1)*156,m+24,152,36,a.cap(a.T(xd[k])),k>p and a.money(v[3]*R*(qF[k]-qF[p])//100)or nil,function()HW(c,j,zZz.bE2.f,zZz.bE2.c,k)end,k==p)end
cf(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cf(v and a.cap(a.T(v[4]))..'.'or d(-1726),m+27,2)end
if ax then
local xS=Q=='w'and iU(c,j)s.btn(8,m+76,xS and 228 or 464,54,v and d(-1789)or d(-1759),function()zZz.bE2.pick=true end,true)if xS then s.btn(244,m+76,228,54,d(-1790),function()E9(c,j)end)end
end
end
local iM=zZz.bE2.up=='own'and aU and 676 or 646
if cB then cf(cB,iM-4,2)elseif not aU then s.text(16,iM,d(-1791),16)elseif not ax then s.text(16,iM,d(-1792),16)
else
local ki=iQ(c,j,iU(c,j))local l=ki>0 and d(-1793)..a.money(ki)..d(-1794)or hI and d(-1795)or d(-1796)
s.text(16,iM,l,16)end
end
zOo[47]=function(i)return{{'img',0,function(u)bb(u,i)end}}end
zOo[48]=function(h,m,r,b,bM)ap.hatch(h,m,h,m+b,h+r,m+b,h+r,m,bM or 3)end
zOo[49]=function(h,m,r,b)af({h+2,m+b-3,h+r*0.4,m+4,h+r*0.6,m+b-5,h+r*0.75,m+5,h+r-2,m+b-3});by(h,m,r,b)end
zOo[50]=function(h,r,c,u,l)local e=M(r-4,46)cJ(h+2,u-20,3,20);by(h+5,u-15,9,5);gZ(h+15,u-14,e-18,8,3);by(h+5,u-14,e-6,9);cJ(h+e-2,u-12,2,12);af({h+5,u-4,h+e-2,u-4})
if r>58 then by(h+r-12,u-11,10,11);af({h+r-7,u-11,h+r-7,u-16,h+r-11,u-16,h+r-9,u-22,h+r-5,u-22,h+r-3,u-16,h+r-7,u-16})end
is(h+a6(r/2)-7,c+6,15,17)end
zOo[51]=function(h,r,c,u,l,rT)af({h+9,u-27,h+7,u-31,h+10,u-34,h+8,u-38})cJ(h+6,u-25,9,4);by(h+2,u-20,17,20);cJ(h+6,u-12,9,7);af({h+4,u-16,h+17,u-16})
if rT and r>50 then by(h+21,u-33,13,33);af({h+21,u-22,h+34,u-22});cJ(h+23,u-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then af({p,u,p,u-13,p-2,u-13,h+r-3,u-13,h+r-3,u-14,p-2,u-14,p-2,u-13});af({h+r-6,u-13,h+r-6,u});ez(p+7,u-17,2);by(p+13,u-19,4,5)end
local m=c+15
for g=0,2 do by(h+r-8-g*7,m-6-g%2*2,4,6+g%2*2)end
af({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
zOo[52]=function(h,r,c,u,l)if r>60 then
if zZz.c90>=1955 then by(h+r-17,u-20,15,12);by(h+r-15,u-18,9,8);af({h+r-10,u-20,h+r-14,u-28,h+r-10,u-20,h+r-5,u-27})else by(h+r-16,u-20,14,12);bO(h+r-14,u-18,10,8,2)end
af({h+r-15,u-8,h+r-15,u,h+r-15,u-8,h+r-4,u-8,h+r-4,u})end
bD(h+16,u-2,true)local e=M(r-8,42)by(h+2,u-14,5,12);by(h+e-2,u-14,5,12);by(h+7,u-9,e-9,6);gZ(h+8,u-19,e-11,9,5);by(h+7,u-20,e-9,12)af({h+4,u-2,h+4,u});af({h+e,u-2,h+e,u})
hQ(h+a6(r/2)-10,c+8,20,13)end
zOo[53]=function(h,r,c,u,l)local e=r>52 and r-22 or r-4
if r>52 then bD(h+r-11,u-1,true);by(h+r-17,u-10,12,9);af({h+r-18,u-10,h+r-18,u-22,h+r-15,u-22,h+r-15,u-10})end
local k=P(3,a6((u-c-10)/13))for g=0,k-1 do
local m=u-2-g*13
local f,co,p={},false,h+4
while p<h+e-2 do
local b=7+(p*7+g*5+l)%4
if(p+g)%11~=0 then for C=0,1 do local i,t=m,m-b;if co then i,t=t,i end;co=not co;f[#f+1]=p+C;f[#f+1]=i;f[#f+1]=p+C;f[#f+1]=t end end
p=p+3
end
if#f>=4 then af(f)end
af({h+2,m+1,h+e,m+1})end
af({h+2,u,h+2,u-k*13,h+e,u-k*13,h+e,u,h+e-1,u,h+e-1,u-k*13})end
zOo[54]=function(h,r,c,u,l)local e=M(r-4,48)cJ(h+8,u-22,10,5);af({h+13,u-22,h+13,u-27,h+9,u-27,h+17,u-27});by(h+e-16,u-23,11,6)cJ(h+2,u-17,e,3);cJ(h+5,u-14,3,14);cJ(h+e-4,u-14,3,14);af({h+8,u-5,h+e-4,u-5})
local m=c+10
af({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cJ(h+25,m,8,4);af({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});af({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
zOo[55]=function(h,r,c,u,l)local e=M(r-6,44)bD(h+12,u-1,true);by(h+23,u-22,12,6);af({h+25,u-22,h+25,u-28,h+33,u-28,h+33,u-22})cJ(h+16,u-16,e-14,3);by(h+e-10,u-13,11,12);af({h+e-10,u-7,h+e+1,u-7});af({h+18,u-13,h+18,u})hQ(h+a6(r/2)-13,c+7,26,15)
end
zOo[56]=function(h,r,c,u,l)local e=M(r-14,36)cJ(h+2,u-16,2,16);by(h+4,u-13,7,4);by(h+4,u-11,e-4,6);gZ(h+12,u-11,e-13,5,4);af({h+e,u-5,h+e,u})by(h+r-11,u-9,10,9);af({h+r-8,u-9,h+r-8,u-12,h+r-4,u-12,h+r-4,u-9})if l%2==0 then bD(h+r-6,u-10)end
is(h+a6(r/2)-8,c+6,15,16)end
zOo[57]=function(h,r,c,u,l)local k=r>62 and 2 or 1
local e=k==2 and a6((r-8)/2)or M(r-4,46)for g=0,k-1 do
local p=h+2+g*(e+4)for C=0,1 do
local m=u-6-C*20
by(p+3,m-7,7,4);by(p+2,m-4,e-4,5)if(l+g+C)%3~=0 then h6(p+8,m-8,2);gZ(p+12,m-9,e-17,6,2);af({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cJ(p,u-36,2,36);cJ(p+e-2,u-36,2,36)end
end
zOo[58]=function(h,r,c,u,l)local e=M(r-6,40)bD(h+e-8,u-10);by(h+8,u-24,10,3);af({h+13,u-21,h+13,u-17})cJ(h+3,u-17,e,2);bO(h+4,u-14,e-2,14,5);by(h+4,u-15,e-2,15)for g=0,1 do
local m=c+13+g*12
for p=0,a6((r-8)/8)-1 do local b=4+(p*3+g+l)%4;if(p+g)%3==0 then cJ(h+4+p*8,m-b,5,b)else by(h+4+p*8,m-b,5,b)end end
af({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
zOo[59]=function(h,r,c,u,l)local o=h+16
ez(o,u-22,10);ez(o,u-22,4);for g=0,3 do local i=g*math.pi/4;af({o-10*math.cos(i),u-22-10*math.sin(i),o+10*math.cos(i),u-22+10*math.sin(i)})end
af({o-4,u-32,h+r-14,c+9,h+r-12,c+13,o+8,u-14});ez(h+r-12,c+10,4)by(h+4,u-12,24,12);gZ(h+5,u-11,22,10,3)if r>42 then bD(h+r-12,u)end
if r>60 then by(h+r-32,u-8,9,8);by(h+r-30,u-15,8,7)end
end
zOo[60]=function(h,r,c,u,l)af({h+9,u-25,h+9,c});af({h+11,u-25,h+11,c})
for g=0,2 do h6(h+6+g*4,u-24-g%2*2,2)end
cJ(h+5,u-11,9,6);by(h+2,u-21,16,21)for g=0,2 do local p=h+22+g*7;af({p,u-32,p+3,u-36,p,u-40,p+3,u-44,p,u-48})end
local e=M(r-24,44)local p=h+r-e
bD(p+e-12,u-23,true)cJ(p+a6(e/2),u-23,e-a6(e/2),3);cJ(p,u-11,e,3)
af({p+e-2,u-20,p+e-2,u});af({p+a6(e/2)+1,u-20,p+a6(e/2)+1,u-11});af({p+2,u-8,p+2,u})if r>52 then by(p+5,u-18,9,7);af({p+5,u-15,p+14,u-15});af({p+9,u-18,p+6,u-25,p+9,u-18,p+9,u-27,p+9,u-18,p+13,u-25})end
end
zOo[61]=function(h,r,c,u,l)local e=M(r-4,66)
local i=h+2
h6(i+a6(e*0.22),u-5,5);h6(i+a6(e*0.78),u-5,5)af({i+e*0.34,u-17,i+e*0.4,u-25,i+e*0.68,u-25,i+e*0.76,u-17});af({i+e*0.54,u-25,i+e*0.54,u-8})cJ(i+e-3,u-14,3,3);af({i+e*0.46,u-13,i+e*0.5,u-13})af({i,u-7,i,u-15,i+4,u-17,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7,i,u-7})
d9({i,u-7,i,u-16,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7})ez(h+8,c+11,6);ez(h+8,c+11,3)local m=c+16
for g=0,2 do by(h+r-9-g*8,m-8,6,8)end
af({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
zOo[62]=function(h,r,c,u,l)
rL(h+a6(r/2),c,6)local e=a6(r/2)-6
for g=0,1 do
local p=h+3+g*(e+4)by(p,u-9,e,4);af({p+1,u-5,p+1,u,p+1,u-5,p+e-1,u-5,p+e-1,u})if(l+g)%2==0 then bD(p+8,u-4,true)end
end
if r>60 then is(h+4,c+6,12,18)end
end
zOo[63]=function(h,r,c,u,l)local o=h+a6(r/2)
by(o-14,u-14,28,14);gZ(o-13,u-13,26,4,2)af({o,u-16,o,u-36,o,u-30,o-6,u-30,o+6,u-30})for g=-1,1,2 do local p=o+g*11;cJ(p-1,u-22,3,8);af({p,u-23,p,u-27})end
af({o-8,c+26,o-8,c+10,o-4,c+5,o+4,c+5,o+8,c+10,o+8,c+26,o-8,c+26})end
zOo[64]=function(h,r,c,u,l)
local o=h+a6(r/2)af({o,c,o,c+6})af({o-11,c+26,o-8,c+12,o-4,c+6,o+4,c+6,o+8,c+12,o+11,c+26,o-11,c+26});h6(o,c+29,2)af({o+7,c+26,o+7,u-3,o+5,u,o+9,u})end
zOo[65]=function(h,r,c,u,l)by(h+4,c+6,M(38,r-10),18);af({h+8,c+11,h+20,c+11,h+8,c+16,h+26,c+16})
for g=0,1 do
local p=h+6+g*26
if p+20<h+r then cJ(p,u-12,18,3);af({p+2,u-9,p+2,u,p+2,u-9,p+16,u-9,p+16,u});bD(p+9,u-1,true)end
end
end
zOo[66]=function(h,r,c,u,l)for g=0,r>66 and 1 or 0 do
local p=h+2+g*34
cJ(p,u-16,2,16);by(p+2,u-11,28,5);af({p+29,u-6,p+29,u})
if(l+g)%2==0 then h6(p+7,u-14,2);gZ(p+10,u-15,18,4,2)end
end
af({h+r-8,c+6,h+r-8,c+18,h+r-8,c+11,h+r-13,c+11,h+r-3,c+11})end
zOo[67]=function(h,r,c,u,l)by(h+4,u-14,32,4);af({h+8,u-10,h+8,u,h+8,u-10,h+32,u-10,h+32,u});gZ(h+8,u-18,22,4,2)
rL(h+20,c,9);if r>48 then bD(h+r-10,u)end
end
zOo[68]=function(h,r,c,u,l)by(h+3,u-9,24,5);if l%2==0 then bD(h+12,u-4,true)end
for p=h+r-30,h+r-4,5 do af({p,c+2,p,u})end
af({h+r-32,c+18,h+r-2,c+18})end
zOo[69]=function(h,r,c,u,l)bD(h+14,u-12)
cJ(h+2,u-16,r-4,3);by(h+2,u-13,r-4,13)for p=h+6,h+26,5 do af({p,u-16,p,u-34})end
af({h+4,u-34,h+28,u-34})if r>50 then bD(h+r-12,u)end
end
zOo[70]=function(h,r,c,u,l)for g=0,P(1,a6((r-6)/14))-1 do
for C=0,(l+g)%3 do local i,e=h+3+g*14,u-12-C*12;by(i,e,12,12);af({i,e,i+12,e+12})end
end
end
zOo[71]=function(h,r,c,u,l)local o=h+a6(r/2)by(o-16,u-34,32,34);by(o-13,u-31,26,28);ez(o,u-17,7);af({o-7,u-17,o+7,u-17,o,u-17,o,u-24,o,u-10})end
zOo[72]=function(h,r,c,u,l)cJ(h,c,r,4);cJ(h,u-8,r,3)af({h+2,c+4,h+12,u-11,h+2,u-11});af({h+r-2,c+4,h+r-12,u-11,h+r-2,u-11})
bD(h+a6(r/2),u-8)end
zOo[73]=function(h,r,c,u,l)cJ(h+3,u-15,r-8,3);af({h+5,u-12,h+5,u,h+5,u-12,h+r-7,u-12,h+r-7,u})for g=0,2 do local p=h+9+g*10;af({p,u-15,p-4,u-20,p-1,u-24,p-1,u-29,p+1,u-29,p+1,u-24,p+4,u-20,p,u-15})end
for g=0,3 do by(h+6+g*8,c+8,5,7)end
af({h+4,c+15,h+40,c+15})end
zOo[74]=function(h,r,c,u,l)by(h+4,u-28,26,28);ez(h+17,u-19,4);cJ(h+8,u-8,18,5)af({h+24,u-28,h+24,c+6,h+r-4,c+6})if r>46 then bD(h+r-10,u)end
end
zOo[75]=function(h,r,c,u,l)for g=0,1 do local i=h+3+g*14;by(i,u-10,12,10);af({i+2,u-7,i+10,u-7})end
by(h+10,u-20,12,10)if r>54 then local p=h+r-28;by(p,u-16,20,9);af({p+2,u-7,p+2,u,p+2,u-7,p+17,u-7,p+17,u});by(p+18,u-20,7,6)end
end
zOo[76]=function(h,r,c,u,l)by(h+4,u-30,24,30);gZ(h+9,u-16,14,8,2);af({h+8,u-30,h+12,c+4,h+20,c+4,h+24,u-30})
af({h+r-18,c,h+r-18,u-26});af({h+r-26,u-26,h+r-10,u-26,h+r-13,u-18,h+r-23,u-18,h+r-26,u-26})if r>50 then bD(h+36,u)end
end
zOo[77]=function(h,r,c,u,l)cJ(h+3,u-14,r-8,3);for p=h+6,h+r-8,9 do ez(p,u-9,3)end
for p=h+8,h+r-12,14 do by(p,u-21,7,7)end
bD(h+r-10,u-14);af({h+4,c+8,h+r-4,c+8});rL(h+a6(r/2),c+8,4)end
zOo[78]=function(h,r,c,u,l)for p=h+4,h+r-18,14 do by(p,u-12,11,7);af({p+1,u-5,p+1,u,p+10,u-5,p+10,u});h6(p+5,u-14,2)end
bD(h+r-8,u);is(h+a6(r/2)-7,c+6,14,15)end
zOo[79]=function(h,r,c,u,l)
by(h+4,u-10,26,4);af({h+8,u-6,h+8,u,h+26,u-6,h+26,u})af({h+17,u-10,h+17,c+6,h+10,c+6});by(h+6,c+6,9,12)cJ(h+r-18,u-30,3,30);by(h+r-15,u-30,12,26);bD(h+r-8,u)end
zOo[80]=function(h,r,c,u,l)for p=0,(r-8)//10 do
local i,fm=h+5+p*10,20+(l+p)%3*6
af({i,u,i,u-fm});ez(i,u-fm-4,4);af({i,u-fm//2,i+4,u-fm//2-4})end
by(h+1,u-4,r-2,4)end
zOo[81]=function(h,r,c,u,l)local A=h+r//2
by(A-28,u-14,56,14);by(A-31,u-17,62,3);cJ(A-3,u-46,7,32);by(A-14,u-51,28,5)for p=-1,1,2 do af({A,u-54,A+p*10,u-64,A+p*18,u-58,A+p*24,u-18})end
af({A,u-54,A,u-68})end
zOo[82]=function(h,r,c,u,l)local A=h+r//2
by(A-14,u-28,28,28);by(A-18,u-32,36,4)cJ(A-4,u-58,9,24);h6(A,u-64,5);af({A+4,u-54,A+16,u-70});af({A-4,u-54,A-12,u-42})af({A-3,u-34,A-3,u-38});af({A+3,u-34,A+3,u-38})
end
zOo[83]=function(h,r,c,u,l)gZ(h+2,u-34,r-4,34,3)local f={h+2,u-34}for p=0,(r-4)//12 do f[#f+1]=h+8+p*12;f[#f+1]=u-42;f[#f+1]=h+14+p*12;f[#f+1]=u-34 end
af(f)end
zOo[84]=function(h,r,c,u,l)ap.tree(h+14,0,64,true)af({h+r-12,u,h+r-12,u-60});af({h+r-12,u-60,h+r-18,u-60});ez(h+r-19,u-56,4)
local A=h+r//2+4
cJ(A-16,u-14,32,4);af({A-14,u-10,A-14,u});af({A+14,u-10,A+14,u})af({A-16,u-14,A-16,u-26,A+16,u-26});bD(A-4,u-10,true)end
zOo[85]=function(h,r,c,u,l)local i,e=h+2,h+r-2
local f={i,u-46}for p=0,(e-i)//10 do f[#f+1]=i+p*10+5;f[#f+1]=u-40;f[#f+1]=math.min(e,i+p*10+10);f[#f+1]=u-46 end
af(f);af({i,u-46,i+8,u-60,e-8,u-60,e,u-46});af({i+2,u-46,i+2,u});af({e-2,u-46,e-2,u})by(i+5,u-18,e-i-10,18)for p=0,3 do h6(i+12+p*9,u-22,4)end
bD(e-12,u-18)end
zOo[86]=function(h,r,c,u,l)local f={h+2,u}for p=0,4 do f[#f+1]=h+2+p*(r-4)//5;f[#f+1]=u-10-p*11;f[#f+1]=h+2+(p+1)*(r-4)//5;f[#f+1]=u-10-p*11 end
f[#f+1]=h+r-2;f[#f+1]=u
af(f)for p=0,4 do h6(h+7+p*(r-4)//5,u-16-p*11,3)end
end
zOo[87]=function(h,r,c,u,l)af({h+2,u-2,h+r-2,u-2});af({h+r//2,u,h+r//2,u-6})if l%2==0 then by(h+4,u-30,12,28);af({h+4,u-30,h+10,u-24,h+10,u-2})end
h6(h+r//2+l%7*2,u-7,4);bD(h+r//2-14+l%5*3,u-2)
end
zOo[88]=function(h,r,c,u,l)af({h+r-14,u,h+r-9,u-34,h+r-8,u-34,h+r-3,u,h+r-8,u-34,h+r-6,u-14,h+r-12,u-14,h+r-10,u-24,h+r-7,u-24,h+r-5,u-6,h+r-13,u-6})by(h+8,u-8,9,8);af({h+8,u-8,h+12,u-14,h+17,u-8})af({h,c+8,h+8,c,h,c+4,h+4,c,h,c+12,h+12,c})
end
zOo[89]=function(u,h,m,r,b,as,fr,a_,bz)u:rect(h,m,r,b)if bz then u:rect(h+1,m+1,r-2,b-2);u:rect(h+2,m+2,r-4,b-4)end
local cp,k=s.big()and 3 or 0,s.width(as,16)>r-10 and 13 or 16
s.bold(h+5,m+3-cp,s.clip(as,k,r-9),k)if fr then s.text(h+5,m+22-cp,s.clip(fr,14,r-8),14)end
if a_ then s.hit(h,m,r,b,a_)end
end
end
do
local P,aT,ap,g3,hB,zZz=Sim.coldEnv[4113]()
zOo[24]=function(a1,bi,aY,aA,r,b,bl,bA)zZz.ko11=nil
zZz.lx1,zZz.gI2,zZz.ly3,zZz.kK4=a1,bi,aY,aA
zZz.eM6,zZz.jr9,zZz.fo8,zZz.fX7=r,b,bl,bA
local k=(aA-bi+1)*hB
zZz.gQ5=table.create and table.create(k,1)or{}zZz.hC0=table.create and table.create(k,1)or{}for g=0,k do zZz.gQ5[g],zZz.hC0[g]=0,0 end
ap.out={}end
zOo[25]=function(f,k,bq)local i,e=1e9,-1e9
local ct,bJ=f[k-1],f[k]for g=1,k,2 do
local i0,hS=f[g],f[g+1]if(bJ<=bq and hS>=bq)or(hS<=bq and bJ>=bq)then
local h,H=ct,i0
if bJ~=hS then h=ct+(bq-bJ)*(i0-ct)/(hS-bJ);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
ct,bJ=i0,hS
end
return i,e
end
zOo[26]=function(db)db=db or 18
local lr=13
local gk,k=ap.out,0
local dp,d1={},{}for B,l in ipairs(gk)do
local f=type(l)=='string'and ap.unpack(l)or l
local el=0
for g=1,#f-3,2 do
local i,e=f[g+2]-f[g],f[g+3]-f[g+1]if i<0 then i=-i end;if e<0 then e=-e end
el=el+(i>e and i or e);if el>=3 then break end
end
if el>=3 then
k=k+1
gk[k]=type(l)=='string'and l or ap.pack(l)dp[k],d1[k]=f[1]+1024<<15|f[2]+1024,f[#f-1]+1024<<15|f[#f]+1024
end
end
for j=#gk,k+1,-1 do gk[j]=nil end
ap.out,zZz.gQ5,zZz.X12,zZz.aD13,zZz.b714={},{},{},{},nil
local lO={}local function cQ(h,m,w)local K=(m//lr)*64+h//lr;local o=lO[K];if not o then o={};lO[K]=o end;o[#o+1]=w end
for g=1,k do
local i,e=dp[g],d1[g]cQ((i>>15)-1024,(i&32767)-1024,g);cQ((e>>15)-1024,(e&32767)-1024,-g)
end
local function jM(ej,eR,ft,fC,v)if v<=2 then return true end
local u7=0
local hC=zZz.hC0
local dz,dF=(ft-ej)/v,(fC-eR)/v
local aq,iM=ej+0.5,eR-zZz.gI2+0.5
for p=1,v-1 do
local h=(aq+dz*p)//1|0
if hC[((iM+dF*p)//1|0)*hB+h//g3]>>h%g3&1==0 then u7=u7+1;if u7>1 then return false end end
end
return true
end
local function GE(h,m)local al,c5=nil,db+1
local bl,bA=h//lr,m//lr
for ez=0,2 do
for lQ=bA-ez,bA+ez do for lP=bl-ez,bl+ez do
if ez==0 or lQ==bA-ez or lQ==bA+ez or lP==bl-ez or lP==bl+ez then
local o=lO[lQ*64+lP]if o then
for C=#o,1,-1 do
local w=o[C]local g=w<0 and-w or w
if not gk[g]then o[C]=o[#o];o[#o]=nil
else
local t=w<0 and d1[g]or dp[g]local ct,bJ=(t>>15)-1024,(t&32767)-1024
local v=P(math.abs(ct-h),math.abs(bJ-m))if v<c5 and jM(h,m,ct,bJ,v)then al,c5=w,v end
end
end
end
end
end end
if al and c5<=ez*lr then break end
end
return al
end
local cz,m5={},0
local b7
local wj=0
local function ad(h,m)if#b7>=112 then local i,e=b7[#b7-1],b7[#b7];b7={i,e};cz[#cz+1]=b7 end
if b7[#b7-1]~=h or b7[#b7]~=m then b7[#b7+1]=h;b7[#b7+1]=m end
end
for l=1,k do
if gk[l]then
b7={};cz[#cz+1]=b7
local w=l
while w do
local g=w<0 and-w or w
local f=ap.unpack(gk[g])gk[g]=false
if w>0 then
if#b7+#f<=112 then
local k,aO=#b7,1
if k>0 and b7[k-1]==f[1]and b7[k]==f[2]then aO=3 end
table.move(f,aO,#f,k+1,b7)
else for C=1,#f,2 do ad(f[C],f[C+1])end end
else for C=#f-1,1,-2 do ad(f[C],f[C+1])end end
wj=wj+1;if wj%25==0 then aT.pause(8)end
w=GE(b7[#b7-1],b7[#b7])end
while m5<#cz do
m5=m5+1
cz[m5]=ap.pack(cz[m5])end
end
end
ap.out=cz
zZz.gQ5,zZz.hC0={},{}return cz
end
end
do
local ci,q=Sim.coldEnv[4132]()
zOo[90]=function(c,j)local K=c.id*1000+j;return ci(c,j)and q().f[K]and K end
end
do
local a,ns=Sim.coldEnv[4133]()
zOo[91]=function(c,g)local Y=a.st.civ and a.st.civ.of
if not(Y and Y.c==c.id)then return end
for B,dW in ipairs(ns)do
if dW[5]and(' '..dW[5]..' '):find(' '..g.id..' ',1,true)then return Y.b[dW[1]]or 100,a.T(dW[2])end
end
end
end
do
local G,a,b5,d,k7,s,y=Sim.coldEnv[4147]()
zOo[92]=function(c,j,g,f,m)
local cz,aF
if g.pub and a.Civic and a.Civic.keep then cz,aF=a.Civic.keep(c,g)end
local l
if cz then
l=a.F(d(-12632),aF,cz)..' '..(cz<100 and d(-12633)or cz>100 and d(-12634)or'')
elseif y.ownerOf(f)==2 then l=d(-12635)elseif k7(c,g,f)then l=d(-12636)
elseif g.pub then l=d(-12637)else l=d(-12638)end
local r=a.House.wallOf(c,j)
local A6=b5.razing(c,j)if A6 then for p,dW in ipairs(s.wrap(a.F(d(-12639),A6[1]),16,448))do s.text(16,m+(p-1)*20,dW,16)end;return end
l=a.F(d(-12640),a.money(y.price(c,j)))..(r and a.F(d(-12641),a.lower(G(a.House.walls():get(r)[1])))or'')..l
for p,dW in ipairs(s.wrap(l,16,448))do if p<=2 then s.text(16,m+(p-1)*20,dW,16)end end
local n=c.rp and c.rp[j]if n then s.text(16,m+42,a.F(d(-12642),n[1]),16)end
if k7(c,g,f)then
local xZ=b5.canRaze(c,g,f,j)
s.btn(8,m+64,xZ and 228 or 464,54,d(-1779),function()s.go('repair',{t=c.id,i=j})end,true)if xZ then s.btn(244,m+64,228,54,d(-1781),function()s.go('hall_raze',{t=c.id,i=j})end)end
end
end
end
Sim.ov=zOo error('',0)
