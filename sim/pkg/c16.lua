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
local E,a,aa,bh,d,jJ,oT,sT,y=Sim.coldEnv[4108]()
zOo[4]=function(b,c,j,f)if not f or f.town~=c.id then return d(-728)end
end
zOo[5]=function(b,c,j,f)local am=bh(b,c,j,f)if am then return am end
if f.home==0 or not y.isOpen(c,f.home)then return d(-735)end
if f.rel<40 then return d(-736)end
end
zOo[10]=function(aA,pE)local b=a.st.hero
if#b.pp>=aa.MAX()then
local cX
for k,p in ipairs(b.pp)do
if(pE or p.rel<=aA.rel)and not(p.lt or p.kin or p.sibling or p.mate or(p.lent or 0)>0 or a.Memory and a.Memory.protected(p))and(not cX or p.rel<b.pp[cX].rel)then cX=k end
end
if cX then table.remove(b.pp,cX)elseif not(aA.lt or aA.name)then return end
end
b.pp[#b.pp+1]=aA
return aA
end
zOo[11]=function(c,j,a9,pE)local b=a.st.hero
if a.rnd(100)>a9 or not y.isOpen(c,j)then return end
local g,f=y.at(c,j)if g.cap>0 and y.numOf(f)==0 or g.cap==0 and y.staff(c,j)==0 and g.jobs==0 then return end
local n=a.rnd(100000)local aA={f=n%2==0,n=n//2%12+1,s=n//24%#oT+1,age=17+n//400%45,town=c.id,rel=10,met=a.st.day,lent=0}for B,p in ipairs(b.pp)do if p.n==aA.n and p.s==aA.s and p.f==aA.f then return end end
if g.cap>0 then aA.home,aA.work=j,jJ(c,n,false)
else aA.work,aA.home=(g.jobs>0 and y.staff(c,j)>0)and j or jJ(c,n,false),jJ(c,n,true)end
return aa.add(aA,pE)end
zOo[12]=function(f,v)if v>0 then
v=math.max(1,v+E.q(5))local b=a.st.hero
local cG=b.traits
if cG and((a.BodyParts.works(b,'ears')>=2 and not(b.things and b.things[16]))or(cG.foreign and b.shifts<156))then v=math.max(1,v*6//10)end
end
f.rel=a.clamp(f.rel+v,0,100);f.last=a.st.day end
zOo[13]=function(b,c,j,f)sT(f,-4);E.night('friend');return a.F(d(-737),aa.name(f))end
end
do
local E,V,a,aa,ag,au,d,e7,s,y=Sim.coldEnv[4117]()
zOo[6]=function()local q,b,c=a.st,a.st.hero,E.town()local e={{'h',d(-812)}}local ae=b.home
if ae then
local hg=q.towns[ae.town]local g=y.at(hg,ae.plot)e[#e+1]={'t',a.T(g.name)..', '..y.name(hg)..'. '..(ae.kin and a.People.withSister()and d(-16492)or ae.kin and d(-813)
or ae.own and d(-814)or ae.flat and a.F(d(-815),ae.flat,a.money(V.flatFee(hg,ae.plot,ae.flat)))or a.F(d(-816),a.money(y.rentAt(hg,ae.plot))))}
else e[#e+1]={'t',d(-817)}end
a.Archive.rows(e)a.Bio.rows(e,b)if ae and ae.own then e[#e+1]={'b',d(-818),function()if a.House and a.st.hero.town==ae.town then a.House.ensure(q.towns[ae.town],ae.plot)end;s.go('house',{t=ae.town,i=ae.plot,own=true})end}end
if au.estates then e[#e+1]={'b',d(-819),s.link('estates')}end
e[#e+1]={'s',d(-820)}
if ae and ae.town==c.id then e[#e+1]=e7('sleep_home')end
if y.has(c,'bed')then e[#e+1]=e7('sleep_inn',nil,nil,nil,a.T(y.at(c,y.find(c,'bed')[1]).name))else e[#e+1]={'s',d(-821)}end
for B,f in ipairs(b.pp)do if not V.can(V.by.stay,nil,f)then e[#e+1]=e7('stay',nil,f,a.F(d(-822),aa.name(f)))end end
e[#e+1]=e7('sleep_out')e[#e+1]={'gap',8}for j=1,#c.plots do
local g,f=y.at(c,j)if g and g.cap>0 and y.ownerOf(f)==2 and y.isOpen(c,j)and not(ae and ae.town==c.id and ae.plot==j)then
e[#e+1]=e7('move_in',nil,j,a.F(d(-823),a.lower(a.T(g.name))))end
end
local al=y.rooms(c,b.home)local c6
for Q=1,5 do
local j=al[ag.list[Q].id]if j then
if not c6 then e[#e+1]={'t',d(-824)};c6=true end
e[#e+1]=e7('rent',nil,j,a.T(y.at(c,j).name),a.money(y.rentAt(c,j))..d(-825))end
end
for Q=1,5 do
local j=al[ag.list[Q].id]if j and ag.list[Q].cap>8 then
if c6~=2 then e[#e+1]={'t',d(-826)};c6=2 end
local aO={'g'}for k=2,4 do aO[#aO+1]={a.F(d(-827),k,a.money(V.flatPrice(c,j,k))),function()s.go('flat',{t=c.id,i=j,n=k})end}end
e[#e+1]={'s',a.T(y.at(c,j).name)}e[#e+1]=aO
end
end
if ae and ae.flat and ae.town==c.id then
e[#e+1]={'b',d(-828),function()s.ask(d(-829),a.money(V.flatPrice(c,ae.plot,ae.flat)*4//5),d(-830),function()return a.F(d(-831),a.money(V.sellFlat(b)))end)end,a.money(V.flatPrice(c,ae.plot,ae.flat)*4//5)}
end
if not c6 then e[#e+1]={'t',d(-832)}end
if ae and(ae.rent or ae.kin)then e[#e+1]=e7('leave_home',nil,nil,ae.town~=c.id and a.F(d(-833),y.name(q.towns[ae.town]))or nil)end
if ae and ae.town==c.id and ae.own then e[#e+1]=e7('sell_home',nil,nil,nil,a.money(a.px(ag.cost((y.at(c,ae.plot))))*4//5))end
do
e[#e+1]={'gap',8}e[#e+1]={'t',(V.ownHome(c)or ae and ae.own)and d(-834)or d(-835)}
local g=ag.list[ag.by.hut]e[#e+1]={'b',d(-836),function()s.go('project',{t=c.id,home=true,who='hero'})end,d(-837)..a.money(y.cost(c,g)*45//100+y.land(c)),y.scan(c).free==0 and d(-838)or nil}
end
return e
end
end
do
local I,a,d,s,yD=Sim.coldEnv[4150]()
zOo[7]=function(e,b)if b.settled==b.town and(b.adjust or 0)>0 then
e[#e+1]={'bar',d(-12761),(56-b.adjust)*100//56}e[#e+1]={'s',a.F(d(-12762),(b.adjust+I.speed(b)-1)//I.speed(b))}
end
e[#e+1]={'b',d(-9772),s.link('wards')}if b.home and b.home.town==b.town then e[#e+1]=s.action('neighbours')end
end
zOo[17]=function(b,c)
local p=yD(b)if b.settled==b.town and(b.adjust or 0)>0 then b.adjust=math.max(1,b.adjust-5)end
local f=a.People.chance(c,b.home.plot,math.min(90,35+p.services*4+p.prestige*2))if f then f.rel=math.min(100,f.rel+6);return a.People.name(f)end
a.Mind.change(b,-2)
return d(-12760)end
end
do
local jV,y=Sim.coldEnv[4106]()
zOo[8]=function(c,bq)local g=c and bq and bq>0 and y.at(c,bq);return g and jV[g.id]end
end
do
local s=Sim.coldEnv[4111]()
zOo[14]=function(b2,av,aX,a0,cJ,Hn)s.go('ask',{b2,av,aX,a0,cJ,Hn})end
end
do
local a=Sim.coldEnv[4140]()
zOo[15]=function(h,bN)local h9=h.hist;h9[#h9+1]={a.year(),bN[1],bN[2]};if#h9>6 then table.remove(h9,1)end end
end
do
local aj,ak=Sim.coldEnv[4142]()
zOo[16]=function(K,i)i.key=K;return aj.push('dr'..#ak:get(K).o,i)end
end
do
local EQ,W,a=Sim.coldEnv[4160]()
zOo[18]=function(c,j,a9,pE)local f=EQ(c,j,a9,pE)local t=f and a.Rep.at(c,f.work)if t then f.rel=W(f.rel+a.Rep.get(t)//10,0,100)end
return f
end
end
do
local a,dr,jC=Sim.coldEnv[4171]()
zOo[19]=function(z)if not z or not dr:find(' '..z..' ',1,true)then return end
local b=a.st.hero
local O=b.lastActs or{}b.lastActs=O
local j=jC(O,z)if j then table.remove(O,j)end
table.insert(O,1,z)O[5]=nil
end
end
do
local BP,CJ,Cm,Co,E,E0,FD,Fs,Ft,H_,I6,Ie,If,M,P,R,V,W,a,a6,a7,aZ,af,ag,aq,bD,bO,bz,cI,cf,cr,cz,d,dC,dM,dX,d_,dh,ex,fN,gZ,h6,hK,hQ,iJ,iQ,iU,ij,is,jO,jf,jg,lF,le,ly,nU,o2,q9,qL,qM,rR,s,tz,u9,vE,wA,xE,xg,xh,xs,xy,y,zN,zU,zZz=Sim.coldEnv[4122]()
zOo[20]=function(c,j,b_)return M(b_,2+a.hash(a.st.seed,hK(c,j),77)%4)end
zOo[21]=function(c,j)local g,f=y.at(c,j)local O=jf:get(g.id)or jf:get('hut')local fr=O[((g.v or 1)-1)%#O+1]or O[1]
local ac={k=f&63,r={},up='',inv=0,m=0,w=0,q=Ft(c,j,g.cap)}for x=1,#fr do ac.r[x]=fr[x]end
local aN=a.st.plans and a.st.plans[hK(c,j)]if aN and aN.k==ac.k then ac.r={};for x=1,#aN.r do ac.r[x]=aN.r[x]end end
local db=a.year()for o in(fr.up or''):gmatch('.')do if ly[o]and(not ly[o][5]or db>=ly[o][5])then ac.up=ac.up..o end end
return ac
end
zOo[22]=function(c,j)return dX(c,j)or d_(c,j)end
zOo[23]=function()local i=s.stack[#s.stack][2]local q=a.st
local c=q and i and q.towns[i.t]if not c then return end
local g,f=y.at(c,i.i)if not g or not jf:index(g.id)or y.condOf(f)==0 then return end
local ac=jO(c,i.i)if zZz.er1 and zZz.er1.key==ij(c,i.i,ac,y.condOf(f))then return end
return function()nU(c,i.i,ac)end,d(-1797)end
zOo[27]=function(n)local k=0;for x=1,#n do k=k+#n[x]end;return k end
zOo[28]=function(ac,cN)if cN=='p'then return a.year()>=1912 end
if cN=='w'then return a.year()>=1925 end
if cN=='g'then local g=ag.list[ac.k or 0];return g~=nil and g.garden==true end
return ac.up:find(cN,1,true)~=nil
end
zOo[29]=function(ac,x,o)return tonumber((ac.ql and ac.ql[x]or''):sub(o,o))or 1 end
zOo[30]=function(g)return g.cap>0 and g.cap<=30 end
zOo[31]=function(h,m,r,b)af({h,m,h+r,m,h+r,m+b,h,m+b,h,m});dM({h,m,h+r,m,h+r,m+b,h,m+b})end
zOo[32]=function(h,m,r,b)
local f,cp={},false
if r>=b then for g=0,b-1 do local i,e=h,h+r-1;if cp then i,e=e,i end;cp=not cp;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
else for g=0,r-1 do local i,e=m,m+b-1;if cp then i,e=e,i end;cp=not cp;f[#f+1]=h+g;f[#f+1]=i;f[#f+1]=h+g;f[#f+1]=e end end
af(f);dM({h,m,h+r-1,m,h+r-1,m+b-1,h,m+b-1})end
zOo[33]=function(h,m,r,b,bL)aq.hatch(h,m,h+r,m,h+r,m+b,h,m+b,bL or 3)end
zOo[34]=function(h,m,n)local f,cp={},false
for g=-n,n do local p=a6((n*n-g*g)^0.5+0.5);local i,e=h-p,h+p;if cp then i,e=e,i end;cp=not cp;f[#f+1]=i;f[#f+1]=m+g;f[#f+1]=e;f[#f+1]=m+g end
af(f);dM({h-n,m-n,h+n,m-n,h+n,m+n,h-n,m+n})end
zOo[35]=function(h,m,n)local f={};for g=0,10 do local i=g*math.pi/5;f[#f+1]=h+n*math.cos(i);f[#f+1]=m+n*math.sin(i)end;af(f)end
zOo[36]=function(h,t,BA)h6(h,t-(BA and 15 or 20),2)if BA then cI(h-2,t-12,5,7);af({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else cI(h-2,t-17,5,9);af({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
zOo[37]=function(h,m,r,b)af({h+r/2,m,h+r/2,m+b,h+r/2,m+b*0.4,h,m+b*0.4,h+r,m+b*0.4})af({h+1,m,h+4,m+b*0.5,h+1,m+b,h+2,m,h+1,m+b});af({h+r-1,m,h+r-4,m+b*0.5,h+r-1,m+b,h+r-2,m,h+r-1,m+b})bz(h,m,r,b);af({h-2,m+b+1,h+r+2,m+b+1})end
zOo[38]=function(h,m,k)af({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
zOo[39]=function(n)local eB=0
for x=1,#n do eB=P(eB,#n[x])end
local bo=M(90,330//eB)local hT=M(76,(dh-qL-62)//#n)return eB,bo,hT,240-eB*bo//2
end
zOo[40]=function(h,r,m,bk,ae)local i2=34
local i,e=h-9,h+r+9
local jt=M(a6(r/2)-4,34)if ae and bk>=3 then local f={};for p=0,3 do local bl,bA,n=h+r-18+p*8,m-i2-14-p*5,2+p;for g=0,5 do f[#f+1]=bl-n*math.cos(g*1.05);f[#f+1]=bA-n*math.sin(g*1.05)end end;af(f)end
if ae then bz(h+r-27,m-i2-10,12,4);gZ(h+r-21,m-i2-6,5,22,2);bz(h+r-25,m-i2-6,8,24)end
ex(h+a6(r/2),m-15,6);af({h+a6(r/2)-6,m-15,h+a6(r/2)+6,m-15,h+a6(r/2),m-15,h+a6(r/2),m-21,h+a6(r/2),m-9});dM({h+a6(r/2)-7,m-22,h+a6(r/2)+7,m-22,h+a6(r/2)+7,m-8,h+a6(r/2)-7,m-8})for g=0,4 do
local br=m-3-g*7
local L,kw=i+jt*(m-br)/i2,e-jt*(m-br)/i2
local f,p={L,br},L+(g%2)*5
while p<kw-4 do f[#f+1]=p;f[#f+1]=br;f[#f+1]=p;f[#f+1]=br-4;f[#f+1]=p;f[#f+1]=br;p=p+9 end
f[#f+1]=kw;f[#f+1]=br
af(f)end
cI(i-2,m-2,e-i+5,3)af({i,m,i+jt,m-i2,e-jt,m-i2,e,m});af({i+jt,m-i2-1,e-jt,m-i2-1})
dM({i,m,i+jt,m-i2,e-jt,m-i2,e,m})end
zOo[41]=function(ac,g,bk,c,cn)local n=ac.r
local eB,bo,hT,a2=zN(n)zZz.db0=a.year()local aH=u9(c)local rZ=aH and zZz.db0>=1950
local AO,ID,pw=cz(ac,'p'),cz(ac,'s'),cz(ac,'g')local cw=g.open
aq.lod=0
if a.memKB()>a.COLD then
a.collect()a.coldTrim(a.COLD,true)if a.memKB()>a.COLD then a.Map.forget();a.TownArt.forget();a.collect()end
end
aq.begin(0,qL-4,479,dh+20,1,0,0,dh)aq.at(0,0)for x=#n,1,-1 do
local az=dh-(x-1)*hT
local bi=az-hT
local k=#n[x]for o=1,k do
local eu=n[x]:sub(o,o)
local h=a2+(o-1)*bo
local l=cn+x*5+o*3
if cw then;(cr[eu]or cr.e)(h+5,bo-9,bi+4,az,l,rZ)if o==1 then af({h-4,az,h-4,az-16,h-1,az-16,h-1,az});af({h-16,az-10,h-4,az-10})end
if o==k then af({h+bo+1,az,h+bo+1,az-16,h+bo+4,az-16,h+bo+4,az});af({h+bo+4,az-10,h+bo+16,az-10})end
elseif AO and eu~='n'and eu~='s'and eu~='o'then rR(h+bo//2+(eu=='l'and 24 or eu=='f'and 22 or 0),bi+4,3)end
if not cw then
if bk<5 then local p=h+8+l*7%(bo-24);af({p,bi+4,p+5,bi+12,p+1,bi+18,p+7,bi+27,p+4,bi+34});af({p+5,bi+12,p+11,bi+15})end;(cr[eu]or cr[a.Biz and a.Biz.alias(eu)or'e']or cr.e)(h+5,bo-9,bi+4,az-5,l,rZ)
if ID and eu~='k'and eu~='p'and aH and bo>70 then gZ(h+bo-17,az-14,11,8,2);af({h+bo-17,az-14,h+bo-6,az-14,h+bo-6,az-6,h+bo-17,az-6,h+bo-17,az-14})end
local f={}for p=0,(bo-8)//7 do local i=h+4+p*7;f[#f+1]=i;f[#f+1]=az-4;f[#f+1]=i+3;f[#f+1]=az-1;f[#f+1]=i+3;f[#f+1]=az-4 end
af(f)cI(h-(o==1 and 2 or 1),bi,o==1 and 5 or 3,hT)if o==k then cI(h+bo-2,bi,5,hT)end
cI(h-2,az-1,bo+5,3)if x==#n or o>#n[x+1]then cI(h-2,bi-1,bo+5,4)end
end
dM({h,bi,h+bo,bi,h+bo,az,h,az})end
local oh=n[x+1]and#n[x+1]or 0
if x<#n and k>oh then
local i,e=a2+oh*bo+4,a2+k*bo
local f={}for p=0,(e-i)//8 do
local w=i+p*8
local u=M(e,w+8)f[#f+1]=w;f[#f+1]=bi-2;f[#f+1]=w;f[#f+1]=bi-13;f[#f+1]=u;f[#f+1]=bi-13;f[#f+1]=w;f[#f+1]=bi-13
f[#f+1]=w;f[#f+1]=bi-11;f[#f+1]=u;f[#f+1]=bi-11;f[#f+1]=w;f[#f+1]=bi-11;f[#f+1]=w;f[#f+1]=bi-2
end
af(f)end
end
local B8=dh-#n*hT
if cw then elseif g.id=='block'then FD(a2,#n[#n]*bo,B8)else le(a2,#n[#n]*bo,B8,bk,g.cap>0)end
if pw then for p=0,11 do local h=70+p*31;af({h,dh+14,h,dh+9,h-4,dh+6,h,dh+9,h+4,dh+6,h,dh+9,h,dh+5})end;af({60,dh+15,420,dh+15})end
if pw then aq.tree(60,0,46);aq.tree(24,0,58)else aq.tree(30,0,60);aq.tree(54,0,40,true)end
aq.tree(452,0,64,true);aq.tree(430,0,44,true)if AO then af({400,dh,400,dh-150,402,dh-150,402,dh,402,dh-142,390,dh-142,413,dh-142});af({413,dh-142,440,dh-132,479,dh-136})end
local ez=qL+40
af({30,ez,36,ez-8,46,ez-7,52,ez-14,64,ez-12,70,ez-6,80,ez-6,84,ez,30,ez});af({396,ez-20,401,ez-24,406,ez-20,411,ez-24,416,ez-20});af({424,ez-10,428,ez-13,432,ez-10,436,ez-13,440,ez-10})af({0,dh+1,479,dh+1});af({0,dh+2,479,dh+2})
aq.hatch(0,dh+4,479,dh+4,470,dh+18,-9,dh+18,9)local F=aq.tidy(16)aq.out={}return F
end
zOo[42]=function(c,j,ac,bk)return table.concat({c.id,j,ac.k,bk<3 and 0 or bk<5 and 1 or 2,a.year(),ac.up,table.concat(ac.r,','),u9(c)and 1 or 0},';')
end
zOo[43]=function(c,j,ac)local g,f=y.at(c,j)local bk=y.condOf(f)local K=ij(c,j,ac,bk)if not(zZz.er1 and zZz.er1.key==K)then
zZz.er1=nil
zZz.er1={key=K,out=lF(ac,g,bk,c,a.hash(a.st.seed,hK(c,j),79)%97)}end
return zZz.er1.out
end
zOo[44]=function(cN)if cN=='e'then return d(-1725),d(-1726)end
if jg[cN]then return a.T(jg[cN][2]),a.cap(a.T(jg[cN][4]))..'.'end
local h=cN:find('%u')and xy:get(cN)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cN)if e then return e[1],e[2]end
return'?',''end
zOo[45]=function(l,m,k)for p,aE in ipairs(s.wrap(l,17,444))do if p<=k then s.text(16,m+(p-1)*21,aE,17)end end
end
zOo[46]=function(t,i)
local q,b=a.st,a.st.hero
local c,j=q.towns[i.t],i.i
local g,f=y.at(c,j)if not g or not jf:index(g.id)or y.condOf(f)==0 then
s.bold(16,92,d(-1747),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local ac=jO(c,j)local n=ac.r
local aN=y.ownerOf(f)==2
local e5=g.cap==0 and a.Biz and a.Biz.of(c,j)local ax=aN and b.town==c.id and(g.cap>0 or e5)local K=hK(c,j)if zZz.bE2.key~=K then zZz.bE2={key=K,f=1,c=1,up=i.own and aN and'own'or nil}end
zZz.bE2.f=W(zZz.bE2.f,1,#n);zZz.bE2.c=W(zZz.bE2.c,1,#n[zZz.bE2.f])
local hI=wA(g)or e5
local bk=y.condOf(f)s.bold(16,87,a.T(g.name),22)s.text(16,114,y.name(c)..d(-1748)..bk..(g.open and d(-1749)or d(-1750))..fN(n)..(hI and(e5 and d(-1751)or d(-1752))or''),16)
aq.show(t,nU(c,j,ac))local eB,bo,hT,a2=zN(n)for x=1,#n do
for o=1,#n[x]do
local h,m=a2+(o-1)*bo,dh-x*hT
if not zZz.bE2.up and not zZz.bE2.add and x==zZz.bE2.f and o==zZz.bE2.c then for p=3,5 do t:rect(h+p,m+p,bo-2*p,hT-2*p)end end
s.hit(h,m,bo,hT,function()zZz.bE2.f,zZz.bE2.c,zZz.bE2.up,zZz.bE2.add,zZz.bE2.pick=x,o,nil,nil,false end)
end
end
if ax and hI then
for x=1,#n+1 do
if q9(ac,g,x,e5)then
local k=n[x]and#n[x]or 0
local h,m=a2+k*bo+(x==1 and 8 or bo//2-18),dh-x*hT+hT//2-18
if x==#n+1 then h,m=a2-46>4 and a2-46 or 6,P(qL,dh-#n*hT-38)elseif x==1 then h=M(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()zZz.bE2.add,zZz.bE2.up,zZz.bE2.pick=x,nil,false end)end
end
end
local cc=a.said
if g.cap==0 then
local x=zZz.bE2.add
if x and ax and q9(ac,g,x,e5)then
s.bold(16,454,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1755)..x,20)
cf(d(-1756),481,2)s.btn(8,530,464,54,d(-1757)..a.money(tz(c,g,x)),function()
if xE(c,j,x)then zZz.bE2.f,zZz.bE2.c,zZz.bE2.add=x,#jO(c,j).r[x],nil end
end,true)elseif zZz.bE2.pick and ax then
local C=0
for B,D in ipairs(a.Biz.rooms(c,j)or{})do
local h,m=8+C%3*156,454+C//3*40
if m<650 then
dC(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local l4=iJ(c,j)
l4.r[zZz.bE2.f]=l4.r[zZz.bE2.f]:sub(1,zZz.bE2.c-1)..D[1]..l4.r[zZz.bE2.f]:sub(zZz.bE2.c+1)aZ.forget();zZz.bE2.pick=false
end
end)C=C+1
end
end
dC(t,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bE2.pick=false end)else
local cN=n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)local ab,av=o2(cN)
s.bold(16,454,ab..(#n>1 and d(-1758)..zZz.bE2.f or''),20)cf(av,481,2)if cN=='e'and ax then s.btn(8,530,464,54,d(-1759),function()zZz.bE2.pick=true end,true)elseif a.Hall then a.Hall.panel(c,j,g,f,530)end
end
if cc then cf(cc,656,2)end
return
end
if zZz.bE2.pick and ax then
local C=0
for B,v in ipairs(xh)do
if hI or not v[7]then
local h,m=8+C%3*156,454+C//3*40
dC(t,h,m,152,38,a.T(v[2]),a.money(v[3]*R),function()if If(c,j,zZz.bE2.f,zZz.bE2.c,v[1])then zZz.bE2.pick=false end end,n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)==v[1])
C=C+1
end
end
dC(t,8+C%3*156,454+C//3*40,152,38,d(-1034),nil,function()zZz.bE2.pick=false end)if cc then cf(cc,656,2)end
return
end
local O={}for B,ay in ipairs(xs)do
local ca=cz(ac,ay[1])if ca or aN and not(ay[5]and a.year()<ay[5])then O[#O+1]=ay end
end
local bL=aN and 464//(#O+1)or 93
for k,ay in ipairs(O)do
local h=8+(k-1)*bL
local ca=cz(ac,ay[1])dC(t,h,454,bL-3,40,a.T(ay[6]),not ca and a.money(ay[3]*R)or nil,function()zZz.bE2.up,zZz.bE2.add,zZz.bE2.sell=ay[1],nil,nil end,zZz.bE2.up==ay[1])if ca then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1760),14)end
end
if aN then dC(t,8+#O*bL,454,bL-3,40,d(-1761),nil,function()zZz.bE2.up,zZz.bE2.add,zZz.bE2.sell='own',nil,nil end,zZz.bE2.up=='own')end
local m=502
local x=zZz.bE2.add
if x and ax and q9(ac,g,x)then
s.bold(16,m,x==#n+1 and d(-1753)or x==1 and d(-1754)or d(-1762)..x,20)
cf(d(-1763),m+27,2)s.btn(8,m+76,464,54,d(-1764)..a.money(tz(c,g,x)),function()
if xE(c,j,x)then zZz.bE2.f,zZz.bE2.c,zZz.bE2.add=x,#jO(c,j).r[x],nil end
end,true)elseif zZz.bE2.up=='own'and aN then
local cQ,gw=iU(c,j),not ax and d(-944)or nil
s.bold(16,m,BP(c,j,ac),18)if g.cap<=8 then
local a_=CJ(c,j,ac,2)
local function iq(a0)return function()if gw then a.note(gw)else a0()end end end
dC(t,8,m+24,152,40,d(-1765),nil,iq(function()I6(c,j)end),cQ)dC(t,164,m+24,152,40,d(-1766),a.money(CJ(c,j,ac,1))..d(-1767),iq(function()Co(c,j,1)end),not cQ and ac.m==1)
dC(t,320,m+24,152,40,d(-1768),a_>0 and a.money(a_)..d(-1767)or d(-1769),iq(function()if a_>0 then Co(c,j,2)else a.note(d(-1770))end
end),not cQ and ac.m~=1 and zU(ac.r)>0)else cf(a.F(d(-1771),y.numOf(f),g.cap),m+24,2)end
if cQ then
local b=a.st.hero
b.staff=b.staff or{}for k,r in ipairs{{'c',d(-1772),60},{'m',d(-1773),50}}do
local aB=E.pay(c,1)*r[3]//100
dC(t,8+(k-1)*232,m+70,228,42,r[2],b.staff[r[1]]and d(-1774)..a.money(aB)..d(-1767)or d(-1775)..a.money(aB)..d(-1767),function()b.staff[r[1]]=not b.staff[r[1]]or nil;a.note(b.staff[r[1]]and d(-1776)or d(-1777))end,b.staff[r[1]])
end
end
local N=y.price(c,j)*4//5
if a.Hall.razing(c,j)then cf(a.F(d(-1778),c.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1779),function()if bk<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1780))end end)
s.btn(124,m+118,112,48,d(-1781),function()if a.Hall.canRaze(c,g,f,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1782))end
end)s.btn(240,m+118,232,48,d(-1783)..a.money(N),function()
if gw then a.note(gw);return end
s.ask(d(-1784),a.money(N),d(-830),function()local Y,am=V.run(V.by[cQ and'sell_home'or'sell'],nil,not cQ and j or nil)if Y then zZz.bE2={};s.back()end
return not Y and am or nil
end)end)
elseif zZz.bE2.up then
local ay=ly[zZz.bE2.up]s.bold(16,m,Cm(ay,c),20)cf(a.cap(a.T(ay[4]))..(ay[5]and a.year()<ay[5]and d(-1785)..ay[5]..d(-1786)or'')..'.',m+27,2)if cz(ac,ay[1])then s.text(16,m+90,d(-1787),18)
elseif ax then s.btn(8,m+76,464,54,d(-1788)..a.money(ay[3]*R),function()E0(c,j,ay[1])end,true)end
else
local Q=n[zZz.bE2.f]:sub(zZz.bE2.c,zZz.bE2.c)local v=jg[Q]local p=vE(ac,zZz.bE2.f,zZz.bE2.c)s.bold(16,m,H_(Q)..(v and', '..a.T(xg[p])or'')..(#n>1 and d(-1758)..zZz.bE2.f or''),20)
if v and ax then
for k=1,3 do
dC(t,8+(k-1)*156,m+24,152,36,a.cap(a.T(xg[k])),k>p and a.money(v[3]*R*(qM[k]-qM[p])//100)or nil,function()Ie(c,j,zZz.bE2.f,zZz.bE2.c,k)end,k==p)end
cf(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cf(v and a.cap(a.T(v[4]))..'.'or d(-1726),m+27,2)end
if ax then
local xU=Q=='w'and iU(c,j)s.btn(8,m+76,xU and 228 or 464,54,v and d(-1789)or d(-1759),function()zZz.bE2.pick=true end,true)if xU then s.btn(244,m+76,228,54,d(-1790),function()Fs(c,j)end)end
end
end
local iK=zZz.bE2.up=='own'and aN and 676 or 646
if cc then cf(cc,iK-4,2)elseif not aN then s.text(16,iK,d(-1791),16)elseif not ax then s.text(16,iK,d(-1792),16)
else
local kk=iQ(c,j,iU(c,j))local l=kk>0 and d(-1793)..a.money(kk)..d(-1794)or hI and d(-1795)or d(-1796)
s.text(16,iK,l,16)end
end
zOo[47]=function(i)return{{'img',0,function(t)a7(t,i)end}}end
zOo[48]=function(h,m,r,b,bL)aq.hatch(h,m,h,m+b,h+r,m+b,h+r,m,bL or 3)end
zOo[49]=function(h,m,r,b)af({h+2,m+b-3,h+r*0.4,m+4,h+r*0.6,m+b-5,h+r*0.75,m+5,h+r-2,m+b-3});bz(h,m,r,b)end
zOo[50]=function(h,r,c,t,l)local e=M(r-4,46)cI(h+2,t-20,3,20);bz(h+5,t-15,9,5);gZ(h+15,t-14,e-18,8,3);bz(h+5,t-14,e-6,9);cI(h+e-2,t-12,2,12);af({h+5,t-4,h+e-2,t-4})
if r>58 then bz(h+r-12,t-11,10,11);af({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
is(h+a6(r/2)-7,c+6,15,17)end
zOo[51]=function(h,r,c,t,l,rZ)af({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})cI(h+6,t-25,9,4);bz(h+2,t-20,17,20);cI(h+6,t-12,9,7);af({h+4,t-16,h+17,t-16})
if rZ and r>50 then bz(h+21,t-33,13,33);af({h+21,t-22,h+34,t-22});cI(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then af({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});af({h+r-6,t-13,h+r-6,t});ex(p+7,t-17,2);bz(p+13,t-19,4,5)end
local m=c+15
for g=0,2 do bz(h+r-8-g*7,m-6-g%2*2,4,6+g%2*2)end
af({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
zOo[52]=function(h,r,c,t,l)if r>60 then
if zZz.db0>=1955 then bz(h+r-17,t-20,15,12);bz(h+r-15,t-18,9,8);af({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bz(h+r-16,t-20,14,12);bO(h+r-14,t-18,10,8,2)end
af({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
bD(h+16,t-2,true)local e=M(r-8,42)bz(h+2,t-14,5,12);bz(h+e-2,t-14,5,12);bz(h+7,t-9,e-9,6);gZ(h+8,t-19,e-11,9,5);bz(h+7,t-20,e-9,12)af({h+4,t-2,h+4,t});af({h+e,t-2,h+e,t})
hQ(h+a6(r/2)-10,c+8,20,13)end
zOo[53]=function(h,r,c,t,l)local e=r>52 and r-22 or r-4
if r>52 then bD(h+r-11,t-1,true);bz(h+r-17,t-10,12,9);af({h+r-18,t-10,h+r-18,t-22,h+r-15,t-22,h+r-15,t-10})end
local k=P(3,a6((t-c-10)/13))for g=0,k-1 do
local m=t-2-g*13
local f,cp,p={},false,h+4
while p<h+e-2 do
local b=7+(p*7+g*5+l)%4
if(p+g)%11~=0 then for C=0,1 do local i,u=m,m-b;if cp then i,u=u,i end;cp=not cp;f[#f+1]=p+C;f[#f+1]=i;f[#f+1]=p+C;f[#f+1]=u end end
p=p+3
end
if#f>=4 then af(f)end
af({h+2,m+1,h+e,m+1})end
af({h+2,t,h+2,t-k*13,h+e,t-k*13,h+e,t,h+e-1,t,h+e-1,t-k*13})end
zOo[54]=function(h,r,c,t,l)local e=M(r-4,48)cI(h+8,t-22,10,5);af({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bz(h+e-16,t-23,11,6)cI(h+2,t-17,e,3);cI(h+5,t-14,3,14);cI(h+e-4,t-14,3,14);af({h+8,t-5,h+e-4,t-5})
local m=c+10
af({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cI(h+25,m,8,4);af({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});af({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
zOo[55]=function(h,r,c,t,l)local e=M(r-6,44)bD(h+12,t-1,true);bz(h+23,t-22,12,6);af({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})cI(h+16,t-16,e-14,3);bz(h+e-10,t-13,11,12);af({h+e-10,t-7,h+e+1,t-7});af({h+18,t-13,h+18,t})hQ(h+a6(r/2)-13,c+7,26,15)
end
zOo[56]=function(h,r,c,t,l)local e=M(r-14,36)cI(h+2,t-16,2,16);bz(h+4,t-13,7,4);bz(h+4,t-11,e-4,6);gZ(h+12,t-11,e-13,5,4);af({h+e,t-5,h+e,t})bz(h+r-11,t-9,10,9);af({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if l%2==0 then bD(h+r-6,t-10)end
is(h+a6(r/2)-8,c+6,15,16)end
zOo[57]=function(h,r,c,t,l)local k=r>62 and 2 or 1
local e=k==2 and a6((r-8)/2)or M(r-4,46)for g=0,k-1 do
local p=h+2+g*(e+4)for C=0,1 do
local m=t-6-C*20
bz(p+3,m-7,7,4);bz(p+2,m-4,e-4,5)if(l+g+C)%3~=0 then h6(p+8,m-8,2);gZ(p+12,m-9,e-17,6,2);af({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cI(p,t-36,2,36);cI(p+e-2,t-36,2,36)end
end
zOo[58]=function(h,r,c,t,l)local e=M(r-6,40)bD(h+e-8,t-10);bz(h+8,t-24,10,3);af({h+13,t-21,h+13,t-17})cI(h+3,t-17,e,2);bO(h+4,t-14,e-2,14,5);bz(h+4,t-15,e-2,15)for g=0,1 do
local m=c+13+g*12
for p=0,a6((r-8)/8)-1 do local b=4+(p*3+g+l)%4;if(p+g)%3==0 then cI(h+4+p*8,m-b,5,b)else bz(h+4+p*8,m-b,5,b)end end
af({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
zOo[59]=function(h,r,c,t,l)local o=h+16
ex(o,t-22,10);ex(o,t-22,4);for g=0,3 do local i=g*math.pi/4;af({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
af({o-4,t-32,h+r-14,c+9,h+r-12,c+13,o+8,t-14});ex(h+r-12,c+10,4)bz(h+4,t-12,24,12);gZ(h+5,t-11,22,10,3)if r>42 then bD(h+r-12,t)end
if r>60 then bz(h+r-32,t-8,9,8);bz(h+r-30,t-15,8,7)end
end
zOo[60]=function(h,r,c,t,l)af({h+9,t-25,h+9,c});af({h+11,t-25,h+11,c})
for g=0,2 do h6(h+6+g*4,t-24-g%2*2,2)end
cI(h+5,t-11,9,6);bz(h+2,t-21,16,21)for g=0,2 do local p=h+22+g*7;af({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=M(r-24,44)local p=h+r-e
bD(p+e-12,t-23,true)cI(p+a6(e/2),t-23,e-a6(e/2),3);cI(p,t-11,e,3)
af({p+e-2,t-20,p+e-2,t});af({p+a6(e/2)+1,t-20,p+a6(e/2)+1,t-11});af({p+2,t-8,p+2,t})if r>52 then bz(p+5,t-18,9,7);af({p+5,t-15,p+14,t-15});af({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
zOo[61]=function(h,r,c,t,l)local e=M(r-4,66)
local i=h+2
h6(i+a6(e*0.22),t-5,5);h6(i+a6(e*0.78),t-5,5)af({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});af({i+e*0.54,t-25,i+e*0.54,t-8})cI(i+e-3,t-14,3,3);af({i+e*0.46,t-13,i+e*0.5,t-13})af({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
dM({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})ex(h+8,c+11,6);ex(h+8,c+11,3)local m=c+16
for g=0,2 do bz(h+r-9-g*8,m-8,6,8)end
af({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
zOo[62]=function(h,r,c,t,l)
rR(h+a6(r/2),c,6)local e=a6(r/2)-6
for g=0,1 do
local p=h+3+g*(e+4)bz(p,t-9,e,4);af({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(l+g)%2==0 then bD(p+8,t-4,true)end
end
if r>60 then is(h+4,c+6,12,18)end
end
zOo[63]=function(h,r,c,t,l)local o=h+a6(r/2)
bz(o-14,t-14,28,14);gZ(o-13,t-13,26,4,2)af({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for g=-1,1,2 do local p=o+g*11;cI(p-1,t-22,3,8);af({p,t-23,p,t-27})end
af({o-8,c+26,o-8,c+10,o-4,c+5,o+4,c+5,o+8,c+10,o+8,c+26,o-8,c+26})end
zOo[64]=function(h,r,c,t,l)
local o=h+a6(r/2)af({o,c,o,c+6})af({o-11,c+26,o-8,c+12,o-4,c+6,o+4,c+6,o+8,c+12,o+11,c+26,o-11,c+26});h6(o,c+29,2)af({o+7,c+26,o+7,t-3,o+5,t,o+9,t})end
zOo[65]=function(h,r,c,t,l)bz(h+4,c+6,M(38,r-10),18);af({h+8,c+11,h+20,c+11,h+8,c+16,h+26,c+16})
for g=0,1 do
local p=h+6+g*26
if p+20<h+r then cI(p,t-12,18,3);af({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});bD(p+9,t-1,true)end
end
end
zOo[66]=function(h,r,c,t,l)for g=0,r>66 and 1 or 0 do
local p=h+2+g*34
cI(p,t-16,2,16);bz(p+2,t-11,28,5);af({p+29,t-6,p+29,t})
if(l+g)%2==0 then h6(p+7,t-14,2);gZ(p+10,t-15,18,4,2)end
end
af({h+r-8,c+6,h+r-8,c+18,h+r-8,c+11,h+r-13,c+11,h+r-3,c+11})end
zOo[67]=function(h,r,c,t,l)bz(h+4,t-14,32,4);af({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});gZ(h+8,t-18,22,4,2)
rR(h+20,c,9);if r>48 then bD(h+r-10,t)end
end
zOo[68]=function(h,r,c,t,l)bz(h+3,t-9,24,5);if l%2==0 then bD(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do af({p,c+2,p,t})end
af({h+r-32,c+18,h+r-2,c+18})end
zOo[69]=function(h,r,c,t,l)bD(h+14,t-12)
cI(h+2,t-16,r-4,3);bz(h+2,t-13,r-4,13)for p=h+6,h+26,5 do af({p,t-16,p,t-34})end
af({h+4,t-34,h+28,t-34})if r>50 then bD(h+r-12,t)end
end
zOo[70]=function(h,r,c,t,l)for g=0,P(1,a6((r-6)/14))-1 do
for C=0,(l+g)%3 do local i,e=h+3+g*14,t-12-C*12;bz(i,e,12,12);af({i,e,i+12,e+12})end
end
end
zOo[71]=function(h,r,c,t,l)local o=h+a6(r/2)bz(o-16,t-34,32,34);bz(o-13,t-31,26,28);ex(o,t-17,7);af({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
zOo[72]=function(h,r,c,t,l)cI(h,c,r,4);cI(h,t-8,r,3)af({h+2,c+4,h+12,t-11,h+2,t-11});af({h+r-2,c+4,h+r-12,t-11,h+r-2,t-11})
bD(h+a6(r/2),t-8)end
zOo[73]=function(h,r,c,t,l)cI(h+3,t-15,r-8,3);af({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for g=0,2 do local p=h+9+g*10;af({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for g=0,3 do bz(h+6+g*8,c+8,5,7)end
af({h+4,c+15,h+40,c+15})end
zOo[74]=function(h,r,c,t,l)bz(h+4,t-28,26,28);ex(h+17,t-19,4);cI(h+8,t-8,18,5)af({h+24,t-28,h+24,c+6,h+r-4,c+6})if r>46 then bD(h+r-10,t)end
end
zOo[75]=function(h,r,c,t,l)for g=0,1 do local i=h+3+g*14;bz(i,t-10,12,10);af({i+2,t-7,i+10,t-7})end
bz(h+10,t-20,12,10)if r>54 then local p=h+r-28;bz(p,t-16,20,9);af({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bz(p+18,t-20,7,6)end
end
zOo[76]=function(h,r,c,t,l)bz(h+4,t-30,24,30);gZ(h+9,t-16,14,8,2);af({h+8,t-30,h+12,c+4,h+20,c+4,h+24,t-30})
af({h+r-18,c,h+r-18,t-26});af({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then bD(h+36,t)end
end
zOo[77]=function(h,r,c,t,l)cI(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do ex(p,t-9,3)end
for p=h+8,h+r-12,14 do bz(p,t-21,7,7)end
bD(h+r-10,t-14);af({h+4,c+8,h+r-4,c+8});rR(h+a6(r/2),c+8,4)end
zOo[78]=function(h,r,c,t,l)for p=h+4,h+r-18,14 do bz(p,t-12,11,7);af({p+1,t-5,p+1,t,p+10,t-5,p+10,t});h6(p+5,t-14,2)end
bD(h+r-8,t);is(h+a6(r/2)-7,c+6,14,15)end
zOo[79]=function(h,r,c,t,l)
bz(h+4,t-10,26,4);af({h+8,t-6,h+8,t,h+26,t-6,h+26,t})af({h+17,t-10,h+17,c+6,h+10,c+6});bz(h+6,c+6,9,12)cI(h+r-18,t-30,3,30);bz(h+r-15,t-30,12,26);bD(h+r-8,t)end
zOo[80]=function(h,r,c,t,l)for p=0,(r-8)//10 do
local i,fo=h+5+p*10,20+(l+p)%3*6
af({i,t,i,t-fo});ex(i,t-fo-4,4);af({i,t-fo//2,i+4,t-fo//2-4})end
bz(h+1,t-4,r-2,4)end
zOo[81]=function(h,r,c,t,l)local A=h+r//2
bz(A-28,t-14,56,14);bz(A-31,t-17,62,3);cI(A-3,t-46,7,32);bz(A-14,t-51,28,5)for p=-1,1,2 do af({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
af({A,t-54,A,t-68})end
zOo[82]=function(h,r,c,t,l)local A=h+r//2
bz(A-14,t-28,28,28);bz(A-18,t-32,36,4)cI(A-4,t-58,9,24);h6(A,t-64,5);af({A+4,t-54,A+16,t-70});af({A-4,t-54,A-12,t-42})af({A-3,t-34,A-3,t-38});af({A+3,t-34,A+3,t-38})
end
zOo[83]=function(h,r,c,t,l)gZ(h+2,t-34,r-4,34,3)local f={h+2,t-34}for p=0,(r-4)//12 do f[#f+1]=h+8+p*12;f[#f+1]=t-42;f[#f+1]=h+14+p*12;f[#f+1]=t-34 end
af(f)end
zOo[84]=function(h,r,c,t,l)aq.tree(h+14,0,64,true)af({h+r-12,t,h+r-12,t-60});af({h+r-12,t-60,h+r-18,t-60});ex(h+r-19,t-56,4)
local A=h+r//2+4
cI(A-16,t-14,32,4);af({A-14,t-10,A-14,t});af({A+14,t-10,A+14,t})af({A-16,t-14,A-16,t-26,A+16,t-26});bD(A-4,t-10,true)end
zOo[85]=function(h,r,c,t,l)local i,e=h+2,h+r-2
local f={i,t-46}for p=0,(e-i)//10 do f[#f+1]=i+p*10+5;f[#f+1]=t-40;f[#f+1]=math.min(e,i+p*10+10);f[#f+1]=t-46 end
af(f);af({i,t-46,i+8,t-60,e-8,t-60,e,t-46});af({i+2,t-46,i+2,t});af({e-2,t-46,e-2,t})bz(i+5,t-18,e-i-10,18)for p=0,3 do h6(i+12+p*9,t-22,4)end
bD(e-12,t-18)end
zOo[86]=function(h,r,c,t,l)local f={h+2,t}for p=0,4 do f[#f+1]=h+2+p*(r-4)//5;f[#f+1]=t-10-p*11;f[#f+1]=h+2+(p+1)*(r-4)//5;f[#f+1]=t-10-p*11 end
f[#f+1]=h+r-2;f[#f+1]=t
af(f)for p=0,4 do h6(h+7+p*(r-4)//5,t-16-p*11,3)end
end
zOo[87]=function(h,r,c,t,l)af({h+2,t-2,h+r-2,t-2});af({h+r//2,t,h+r//2,t-6})if l%2==0 then bz(h+4,t-30,12,28);af({h+4,t-30,h+10,t-24,h+10,t-2})end
h6(h+r//2+l%7*2,t-7,4);bD(h+r//2-14+l%5*3,t-2)
end
zOo[88]=function(h,r,c,t,l)af({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bz(h+8,t-8,9,8);af({h+8,t-8,h+12,t-14,h+17,t-8})af({h,c+8,h+8,c,h,c+4,h+4,c,h,c+12,h+12,c})
end
zOo[89]=function(t,h,m,r,b,an,ft,a0,by)t:rect(h,m,r,b)if by then t:rect(h+1,m+1,r-2,b-2);t:rect(h+2,m+2,r-4,b-4)end
local cq,k=s.big()and 3 or 0,s.width(an,16)>r-10 and 13 or 16
s.bold(h+5,m+3-cq,s.clip(an,k,r-9),k)if ft then s.text(h+5,m+22-cq,s.clip(ft,14,r-8),14)end
if a0 then s.hit(h,m,r,b,a0)end
end
end
do
local P,aU,aq,g3,hB,zZz=Sim.coldEnv[4113]()
zOo[24]=function(a2,bi,aY,az,r,b,bl,bA)zZz.kq11=nil
zZz.lz1,zZz.gK2,zZz.lA3,zZz.kL4=a2,bi,aY,az
zZz.eL8,zZz.js7,zZz.fq6,zZz.f_9=r,b,bl,bA
local k=(az-bi+1)*hB
zZz.gR5=table.create and table.create(k,1)or{}zZz.hC0=table.create and table.create(k,1)or{}for g=0,k do zZz.gR5[g],zZz.hC0[g]=0,0 end
aq.out={}end
zOo[25]=function(f,k,br)local i,e=1e9,-1e9
local cu,bJ=f[k-1],f[k]for g=1,k,2 do
local i_,hS=f[g],f[g+1]if(bJ<=br and hS>=br)or(hS<=br and bJ>=br)then
local h,H=cu,i_
if bJ~=hS then h=cu+(br-bJ)*(i_-cu)/(hS-bJ);H=h end
if h<i then i=h end;if H<i then i=H end;if h>e then e=h end;if H>e then e=H end
end
cu,bJ=i_,hS
end
return i,e
end
zOo[26]=function(dd)dd=dd or 18
local lt=13
local go,k=aq.out,0
local dq,d2={},{}for B,l in ipairs(go)do
local f=type(l)=='string'and aq.unpack(l)or l
local ej=0
for g=1,#f-3,2 do
local i,e=f[g+2]-f[g],f[g+3]-f[g+1]if i<0 then i=-i end;if e<0 then e=-e end
ej=ej+(i>e and i or e);if ej>=3 then break end
end
if ej>=3 then
k=k+1
go[k]=type(l)=='string'and l or aq.pack(l)dq[k],d2[k]=f[1]+1024<<15|f[2]+1024,f[#f-1]+1024<<15|f[#f]+1024
end
end
for j=#go,k+1,-1 do go[j]=nil end
aq.out,zZz.gR5,zZz.V12,zZz.aC13,zZz.ch14={},{},{},{},nil
local lQ={}local function cR(h,m,w)local K=(m//lt)*64+h//lt;local o=lQ[K];if not o then o={};lQ[K]=o end;o[#o+1]=w end
for g=1,k do
local i,e=dq[g],d2[g]cR((i>>15)-1024,(i&32767)-1024,g);cR((e>>15)-1024,(e&32767)-1024,-g)
end
local function jP(ei,eQ,fv,fE,v)if v<=2 then return true end
local u8=0
local hC=zZz.hC0
local dA,dF=(fv-ei)/v,(fE-eQ)/v
local ar,iK=ei+0.5,eQ-zZz.gK2+0.5
for p=1,v-1 do
local h=(ar+dA*p)//1|0
if hC[((iK+dF*p)//1|0)*hB+h//g3]>>h%g3&1==0 then u8=u8+1;if u8>1 then return false end end
end
return true
end
local function GX(h,m)local al,c7=nil,dd+1
local bl,bA=h//lt,m//lt
for ex=0,2 do
for lS=bA-ex,bA+ex do for lR=bl-ex,bl+ex do
if ex==0 or lS==bA-ex or lS==bA+ex or lR==bl-ex or lR==bl+ex then
local o=lQ[lS*64+lR]if o then
for C=#o,1,-1 do
local w=o[C]local g=w<0 and-w or w
if not go[g]then o[C]=o[#o];o[#o]=nil
else
local u=w<0 and d2[g]or dq[g]local cu,bJ=(u>>15)-1024,(u&32767)-1024
local v=P(math.abs(cu-h),math.abs(bJ-m))if v<c7 and jP(h,m,cu,bJ,v)then al,c7=w,v end
end
end
end
end
end end
if al and c7<=ex*lt then break end
end
return al
end
local cA,m9={},0
local ch
local wm=0
local function ad(h,m)if#ch>=112 then local i,e=ch[#ch-1],ch[#ch];ch={i,e};cA[#cA+1]=ch end
if ch[#ch-1]~=h or ch[#ch]~=m then ch[#ch+1]=h;ch[#ch+1]=m end
end
for l=1,k do
if go[l]then
ch={};cA[#cA+1]=ch
local w=l
while w do
local g=w<0 and-w or w
local f=aq.unpack(go[g])go[g]=false
if w>0 then
if#ch+#f<=112 then
local k,aQ=#ch,1
if k>0 and ch[k-1]==f[1]and ch[k]==f[2]then aQ=3 end
table.move(f,aQ,#f,k+1,ch)
else for C=1,#f,2 do ad(f[C],f[C+1])end end
else for C=#f-1,1,-2 do ad(f[C],f[C+1])end end
wm=wm+1;if wm%25==0 then aU.pause(8)end
w=GX(ch[#ch-1],ch[#ch])end
while m9<#cA do
m9=m9+1
cA[m9]=aq.pack(cA[m9])end
end
end
aq.out=cA
zZz.gR5,zZz.hC0={},{}return cA
end
end
do
local ck,q=Sim.coldEnv[4132]()
zOo[90]=function(c,j)local K=c.id*1000+j;return ck(c,j)and q().f[K]and K end
end
do
local a,nw=Sim.coldEnv[4133]()
zOo[91]=function(c,g)local X=a.st.civ and a.st.civ.of
if not(X and X.c==c.id)then return end
for B,dY in ipairs(nw)do
if dY[5]and(' '..dY[5]..' '):find(' '..g.id..' ',1,true)then return X.b[dY[1]]or 100,a.T(dY[2])end
end
end
end
do
local G,a,b9,d,k9,s,y=Sim.coldEnv[4147]()
zOo[92]=function(c,j,g,f,m)
local cA,aE
if g.pub and a.Civic and a.Civic.keep then cA,aE=a.Civic.keep(c,g)end
local l
if cA then
l=a.F(d(-12632),aE,cA)..' '..(cA<100 and d(-12633)or cA>100 and d(-12634)or'')
elseif y.ownerOf(f)==2 then l=d(-12635)elseif k9(c,g,f)then l=d(-12636)
elseif g.pub then l=d(-12637)else l=d(-12638)end
local r=a.House.wallOf(c,j)
local Bj=b9.razing(c,j)if Bj then for p,dY in ipairs(s.wrap(a.F(d(-12639),Bj[1]),16,448))do s.text(16,m+(p-1)*20,dY,16)end;return end
l=a.F(d(-12640),a.money(y.price(c,j)))..(r and a.F(d(-12641),a.lower(G(a.House.walls():get(r)[1])))or'')..l
for p,dY in ipairs(s.wrap(l,16,448))do if p<=2 then s.text(16,m+(p-1)*20,dY,16)end end
local n=c.rp and c.rp[j]if n then s.text(16,m+42,a.F(d(-12642),n[1]),16)end
if k9(c,g,f)then
local x0=b9.canRaze(c,g,f,j)
s.btn(8,m+64,x0 and 228 or 464,54,d(-1779),function()s.go('repair',{t=c.id,i=j})end,true)if x0 then s.btn(244,m+64,228,54,d(-1781),function()s.go('hall_raze',{t=c.id,i=j})end)end
end
end
end
Sim.ov=zOo error('',0)
