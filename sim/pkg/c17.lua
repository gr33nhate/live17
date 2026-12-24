local zOo={}
do
local AJ,Am,Ao,CH,Db,E,FF,FU,FV,GM,L,N,Q,T,V,a,aP,aV,ae,ap,bc,bm,bz,c3,cI,ca,ck,cu,d,d0,dv,eg,fe,go,h1,h3,h6,hZ,hr,ic,iv,iw,jG,kA,nN,pE,ph,pi,qj,r2,rq,s,u2,ud,v3,vD,vE,vR,w,w_,x2,xX,zO,zZz=Sim.coldEnv[4377]()
zOo[1]=function(t,i)local q,c=a.st,a.st.hero
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or not iv:index(f.id)or w.condOf(g)==0 then
s.bold(16,92,d(-1492),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=jG(b,j)local l=Z.r
local aQ=w.ownerOf(g)==2
local eE=f.cap==0 and a.Biz and a.Biz.of(b,j)local aF=aQ and c.town==b.id and(f.cap>0 or eE)local I=h3(b,j)if zZz.bq2.key~=I then zZz.bq2={key=I,f=1,c=1,up=i.own and aQ and'own'or nil}end
zZz.bq2.f=V(zZz.bq2.f,1,#l);zZz.bq2.c=V(zZz.bq2.c,1,#l[zZz.bq2.f])local g3=u2(f)or eE
local a2=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(b)..d(-1493)..a2..(f.open and d(-1494)or d(-1495))..fe(l)..(g3 and(eE and d(-1496)or d(-1497))or''),16)
ap.show(t,w_(b,j,Z))local ks,bl,he,bA=xX(l)for x=1,#l do
for o=1,#l[x]do
local h,m=bA+(o-1)*bl,c3-x*he
if not zZz.bq2.up and not zZz.bq2.add and x==zZz.bq2.f and o==zZz.bq2.c then for p=3,5 do t:rect(h+p,m+p,bl-2*p,he-2*p)end end
s.hit(h,m,bl,he,function()zZz.bq2.f,zZz.bq2.c,zZz.bq2.up,zZz.bq2.add,zZz.bq2.pick=x,o,nil,nil,false end)
end
end
if aF and g3 then
for x=1,#l+1 do
if pE(Z,f,x,eE)then
local k=l[x]and#l[x]or 0
local h,m=bA+k*bl+(x==1 and 8 or bl//2-18),c3-x*he+he//2-18
if x==#l+1 then h,m=bA-46>4 and bA-46 or 6,N(ph,c3-#l*he-38)elseif x==1 then h=L(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()zZz.bq2.add,zZz.bq2.up,zZz.bq2.pick=x,nil,false end)end
end
end
local cn=a.said
if f.cap==0 then
local x=zZz.bq2.add
if x and aF and pE(Z,f,x,eE)then
s.bold(16,454,x==#l+1 and d(-1498)or x==1 and d(-1499)or d(-1500)..x,20)
cI(d(-1501),481,2)s.btn(8,530,464,54,d(-1502)..a.money(r2(b,f,x)),function()
if v3(b,j,x)then zZz.bq2.f,zZz.bq2.c,zZz.bq2.add=x,#jG(b,j).r[x],nil end
end,true)elseif zZz.bq2.pick and aF then
local B=0
for C,D in ipairs(a.Biz.rooms(b,j)or{})do
local h,m=8+B%3*156,454+B//3*40
if m<650 then
dv(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local k5=hZ(b,j)
k5.r[zZz.bq2.f]=k5.r[zZz.bq2.f]:sub(1,zZz.bq2.c-1)..D[1]..k5.r[zZz.bq2.f]:sub(zZz.bq2.c+1)aP.forget();zZz.bq2.pick=false
end
end)B=B+1
end
end
dv(t,8+B%3*156,454+B//3*40,152,38,d(-1021),nil,function()zZz.bq2.pick=false end)else
local cy=l[zZz.bq2.f]:sub(zZz.bq2.c,zZz.bq2.c)local ah,au=nN(cy)
s.bold(16,454,ah..(#l>1 and d(-1503)..zZz.bq2.f or''),20)cI(au,481,2)if cy=='e'and aF then s.btn(8,530,464,54,d(-1504),function()zZz.bq2.pick=true end,true)elseif a.Hall then a.Hall.panel(b,j,f,g,530)end
end
if cn then cI(cn,656,2)end
return
end
if zZz.bq2.pick and aF then
local B=0
for C,v in ipairs(vE)do
if g3 or not v[7]then
local h,m=8+B%3*156,454+B//3*40
dv(t,h,m,152,38,a.T(v[2]),a.money(v[3]*Q),function()if FV(b,j,zZz.bq2.f,zZz.bq2.c,v[1])then zZz.bq2.pick=false end end,l[zZz.bq2.f]:sub(zZz.bq2.c,zZz.bq2.c)==v[1])
B=B+1
end
end
dv(t,8+B%3*156,454+B//3*40,152,38,d(-1021),nil,function()zZz.bq2.pick=false end)if cn then cI(cn,656,2)end
return
end
local R={}for C,aC in ipairs(vR)do
local b0=ck(Z,aC[1])if b0 or aQ and not(aC[5]and a.year()<aC[5])then R[#R+1]=aC end
end
local b_=aQ and 464//(#R+1)or 93
for k,aC in ipairs(R)do
local h=8+(k-1)*b_
local b0=ck(Z,aC[1])dv(t,h,454,b_-3,40,a.T(aC[6]),not b0 and a.money(aC[3]*Q)or nil,function()zZz.bq2.up,zZz.bq2.add,zZz.bq2.sell=aC[1],nil,nil end,zZz.bq2.up==aC[1])if b0 then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1505),14)end
end
if aQ then dv(t,8+#R*b_,454,b_-3,40,d(-1506),nil,function()zZz.bq2.up,zZz.bq2.add,zZz.bq2.sell='own',nil,nil end,zZz.bq2.up=='own')end
local m=502
local x=zZz.bq2.add
if x and aF and pE(Z,f,x)then
s.bold(16,m,x==#l+1 and d(-1498)or x==1 and d(-1499)or d(-1507)..x,20)
cI(d(-1508),m+27,2)s.btn(8,m+76,464,54,d(-1509)..a.money(r2(b,f,x)),function()
if v3(b,j,x)then zZz.bq2.f,zZz.bq2.c,zZz.bq2.add=x,#jG(b,j).r[x],nil end
end,true)elseif zZz.bq2.up=='own'and aQ then
local cA,fZ=h6(b,j),not aF and d(-931)or nil
s.bold(16,m,zO(b,j,Z),18)if f.cap<=8 then
local a8=AJ(b,j,Z,2)
local function hK(a3)return function()if fZ then a.note(fZ)else a3()end end end
dv(t,8,m+24,152,40,d(-1510),nil,hK(function()GM(b,j)end),cA)dv(t,164,m+24,152,40,d(-1511),a.money(AJ(b,j,Z,1))..d(-1512),hK(function()Ao(b,j,1)end),not cA and Z.m==1)
dv(t,320,m+24,152,40,d(-1513),a8>0 and a.money(a8)..d(-1512)or d(-1514),hK(function()if a8>0 then Ao(b,j,2)else a.note(d(-1515))end
end),not cA and Z.m~=1 and x2(Z.r)>0)else cI(a.F(d(-1516),w.numOf(g),f.cap),m+24,2)end
if cA then
local c=a.st.hero
c.staff=c.staff or{}for k,r in ipairs{{'c',d(-1517),60},{'m',d(-1518),50}}do
local aA=E.pay(b,1)*r[3]//100
dv(t,8+(k-1)*232,m+70,228,42,r[2],c.staff[r[1]]and d(-1519)..a.money(aA)..d(-1512)or d(-1520)..a.money(aA)..d(-1512),function()c.staff[r[1]]=not c.staff[r[1]]or nil;a.note(c.staff[r[1]]and d(-1521)or d(-1522))end,c.staff[r[1]])
end
end
local K=w.price(b,j)*4//5
if a.Hall.razing(b,j)then cI(a.F(d(-1523),b.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1524),function()if a2<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1525))end end)
s.btn(124,m+118,112,48,d(-1526),function()if a.Hall.canRaze(b,f,g,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1527))end
end)s.btn(240,m+118,232,48,d(-1528)..a.money(K),function()
if fZ then a.note(fZ);return end
s.ask(d(-1529),a.money(K),d(-823),function()local aa,aj=T.run(T.by[cA and'sell_home'or'sell'],nil,not cA and j or nil)if aa then zZz.bq2={};s.back()end
return not aa and aj or nil
end)end)
elseif zZz.bq2.up then
local aC=kA[zZz.bq2.up]s.bold(16,m,Am(aC,b),20)cI(a.cap(a.T(aC[4]))..(aC[5]and a.year()<aC[5]and d(-1530)..aC[5]..d(-1531)or'')..'.',m+27,2)if ck(Z,aC[1])then s.text(16,m+90,d(-1532),18)
elseif aF then s.btn(8,m+76,464,54,d(-1533)..a.money(aC[3]*Q),function()CH(b,j,aC[1])end,true)end
else
local M=l[zZz.bq2.f]:sub(zZz.bq2.c,zZz.bq2.c)local v=iw[M]local p=ud(Z,zZz.bq2.f,zZz.bq2.c)s.bold(16,m,FF(M)..(v and', '..a.T(vD[p])or'')..(#l>1 and d(-1503)..zZz.bq2.f or''),20)
if v and aF then
for k=1,3 do
dv(t,8+(k-1)*156,m+24,152,36,a.cap(a.T(vD[k])),k>p and a.money(v[3]*Q*(pi[k]-pi[p])//100)or nil,function()FU(b,j,zZz.bq2.f,zZz.bq2.c,k)end,k==p)end
cI(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cI(v and a.cap(a.T(v[4]))..'.'or d(-1471),m+27,2)end
if aF then
local wh=M=='w'and h6(b,j)s.btn(8,m+76,wh and 228 or 464,54,v and d(-1534)or d(-1504),function()zZz.bq2.pick=true end,true)if wh then s.btn(244,m+76,228,54,d(-1535),function()Db(b,j)end)end
end
end
local h_=zZz.bq2.up=='own'and aQ and 676 or 646
if cn then cI(cn,h_-4,2)elseif not aQ then s.text(16,h_,d(-1536),16)elseif not aF then s.text(16,h_,d(-1537),16)
else
local jp=h1(b,j,h6(b,j))local n=jp>0 and d(-1538)..a.money(jp)..d(-1539)or g3 and d(-1540)or d(-1541)
s.text(16,h_,n,16)end
end
zOo[2]=function(i)return{{'img',0,function(t)bc(t,i)end}}end
zOo[3]=function(h,m,r,c,b_)ap.hatch(h,m,h,m+c,h+r,m+c,h+r,m,b_ or 3)end
zOo[4]=function(h,m,r,c)ae({h+2,m+c-3,h+r*0.4,m+4,h+r*0.6,m+c-5,h+r*0.75,m+5,h+r-2,m+c-3});bm(h,m,r,c)end
zOo[5]=function(h,r,b,t,n)local e=L(r-4,46)cu(h+2,t-20,3,20);bm(h+5,t-15,9,5);go(h+15,t-14,e-18,8,3);bm(h+5,t-14,e-6,9);cu(h+e-2,t-12,2,12);ae({h+5,t-4,h+e-2,t-4})
if r>58 then bm(h+r-12,t-11,10,11);ae({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
rq(h+aV(r/2)-7,b+6,15,17)end
zOo[6]=function(h,r,b,t,n,qr)ae({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})cu(h+6,t-25,9,4);bm(h+2,t-20,17,20);cu(h+6,t-12,9,7);ae({h+4,t-16,h+17,t-16})
if qr and r>50 then bm(h+21,t-33,13,33);ae({h+21,t-22,h+34,t-22});cu(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ae({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});ae({h+r-6,t-13,h+r-6,t});eg(p+7,t-17,2);bm(p+13,t-19,4,5)end
local m=b+15
for f=0,2 do bm(h+r-8-f*7,m-6-f%2*2,4,6+f%2*2)end
ae({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
zOo[7]=function(h,r,b,t,n)if r>60 then
if zZz.cY0>=1955 then bm(h+r-17,t-20,15,12);bm(h+r-15,t-18,9,8);ae({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bm(h+r-16,t-20,14,12);ca(h+r-14,t-18,10,8,2)end
ae({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
bz(h+16,t-2,true)local e=L(r-8,42)bm(h+2,t-14,5,12);bm(h+e-2,t-14,5,12);bm(h+7,t-9,e-9,6);go(h+8,t-19,e-11,9,5);bm(h+7,t-20,e-9,12)ae({h+4,t-2,h+4,t});ae({h+e,t-2,h+e,t})
ic(h+aV(r/2)-10,b+8,20,13)end
zOo[8]=function(h,r,b,t,n)local e=r>52 and r-22 or r-4
if r>52 then bz(h+r-11,t-1,true);bm(h+r-17,t-10,12,9);ae({h+r-18,t-10,h+r-18,t-22,h+r-15,t-22,h+r-15,t-10})end
local k=N(3,aV((t-b-10)/13))for f=0,k-1 do
local m=t-2-f*13
local g,b9,p={},false,h+4
while p<h+e-2 do
local c=7+(p*7+f*5+n)%4
if(p+f)%11~=0 then for B=0,1 do local i,u=m,m-c;if b9 then i,u=u,i end;b9=not b9;g[#g+1]=p+B;g[#g+1]=i;g[#g+1]=p+B;g[#g+1]=u end end
p=p+3
end
if#g>=4 then ae(g)end
ae({h+2,m+1,h+e,m+1})end
ae({h+2,t,h+2,t-k*13,h+e,t-k*13,h+e,t,h+e-1,t,h+e-1,t-k*13})end
zOo[9]=function(h,r,b,t,n)local e=L(r-4,48)cu(h+8,t-22,10,5);ae({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bm(h+e-16,t-23,11,6)cu(h+2,t-17,e,3);cu(h+5,t-14,3,14);cu(h+e-4,t-14,3,14);ae({h+8,t-5,h+e-4,t-5})
local m=b+10
ae({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cu(h+25,m,8,4);ae({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});ae({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
zOo[10]=function(h,r,b,t,n)local e=L(r-6,44)bz(h+12,t-1,true);bm(h+23,t-22,12,6);ae({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})cu(h+16,t-16,e-14,3);bm(h+e-10,t-13,11,12);ae({h+e-10,t-7,h+e+1,t-7});ae({h+18,t-13,h+18,t})ic(h+aV(r/2)-13,b+7,26,15)
end
zOo[11]=function(h,r,b,t,n)local e=L(r-14,36)cu(h+2,t-16,2,16);bm(h+4,t-13,7,4);bm(h+4,t-11,e-4,6);go(h+12,t-11,e-13,5,4);ae({h+e,t-5,h+e,t})bm(h+r-11,t-9,10,9);ae({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if n%2==0 then bz(h+r-6,t-10)end
rq(h+aV(r/2)-8,b+6,15,16)end
zOo[12]=function(h,r,b,t,n)local k=r>62 and 2 or 1
local e=k==2 and aV((r-8)/2)or L(r-4,46)for f=0,k-1 do
local p=h+2+f*(e+4)for B=0,1 do
local m=t-6-B*20
bm(p+3,m-7,7,4);bm(p+2,m-4,e-4,5)if(n+f+B)%3~=0 then hr(p+8,m-8,2);go(p+12,m-9,e-17,6,2);ae({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cu(p,t-36,2,36);cu(p+e-2,t-36,2,36)end
end
zOo[13]=function(h,r,b,t,n)local e=L(r-6,40)bz(h+e-8,t-10);bm(h+8,t-24,10,3);ae({h+13,t-21,h+13,t-17})cu(h+3,t-17,e,2);ca(h+4,t-14,e-2,14,5);bm(h+4,t-15,e-2,15)for f=0,1 do
local m=b+13+f*12
for p=0,aV((r-8)/8)-1 do local c=4+(p*3+f+n)%4;if(p+f)%3==0 then cu(h+4+p*8,m-c,5,c)else bm(h+4+p*8,m-c,5,c)end end
ae({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
zOo[14]=function(h,r,b,t,n)local o=h+16
eg(o,t-22,10);eg(o,t-22,4);for f=0,3 do local i=f*math.pi/4;ae({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
ae({o-4,t-32,h+r-14,b+9,h+r-12,b+13,o+8,t-14});eg(h+r-12,b+10,4)bm(h+4,t-12,24,12);go(h+5,t-11,22,10,3)if r>42 then bz(h+r-12,t)end
if r>60 then bm(h+r-32,t-8,9,8);bm(h+r-30,t-15,8,7)end
end
zOo[15]=function(h,r,b,t,n)ae({h+9,t-25,h+9,b});ae({h+11,t-25,h+11,b})
for f=0,2 do hr(h+6+f*4,t-24-f%2*2,2)end
cu(h+5,t-11,9,6);bm(h+2,t-21,16,21)for f=0,2 do local p=h+22+f*7;ae({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=L(r-24,44)local p=h+r-e
bz(p+e-12,t-23,true)cu(p+aV(e/2),t-23,e-aV(e/2),3);cu(p,t-11,e,3)
ae({p+e-2,t-20,p+e-2,t});ae({p+aV(e/2)+1,t-20,p+aV(e/2)+1,t-11});ae({p+2,t-8,p+2,t})if r>52 then bm(p+5,t-18,9,7);ae({p+5,t-15,p+14,t-15});ae({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
zOo[16]=function(h,r,b,t,n)local e=L(r-4,66)
local i=h+2
hr(i+aV(e*0.22),t-5,5);hr(i+aV(e*0.78),t-5,5)ae({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});ae({i+e*0.54,t-25,i+e*0.54,t-8})cu(i+e-3,t-14,3,3);ae({i+e*0.46,t-13,i+e*0.5,t-13})ae({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
d0({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})eg(h+8,b+11,6);eg(h+8,b+11,3)local m=b+16
for f=0,2 do bm(h+r-9-f*8,m-8,6,8)end
ae({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
zOo[17]=function(h,r,b,t,n)
qj(h+aV(r/2),b,6)local e=aV(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bm(p,t-9,e,4);ae({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(n+f)%2==0 then bz(p+8,t-4,true)end
end
if r>60 then rq(h+4,b+6,12,18)end
end
zOo[18]=function(h,r,b,t,n)local o=h+aV(r/2)
bm(o-14,t-14,28,14);go(o-13,t-13,26,4,2)ae({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for f=-1,1,2 do local p=o+f*11;cu(p-1,t-22,3,8);ae({p,t-23,p,t-27})end
ae({o-8,b+26,o-8,b+10,o-4,b+5,o+4,b+5,o+8,b+10,o+8,b+26,o-8,b+26})end
zOo[19]=function(h,r,b,t,n)
local o=h+aV(r/2)ae({o,b,o,b+6})ae({o-11,b+26,o-8,b+12,o-4,b+6,o+4,b+6,o+8,b+12,o+11,b+26,o-11,b+26});hr(o,b+29,2)ae({o+7,b+26,o+7,t-3,o+5,t,o+9,t})end
zOo[20]=function(h,r,b,t,n)bm(h+4,b+6,L(38,r-10),18);ae({h+8,b+11,h+20,b+11,h+8,b+16,h+26,b+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then cu(p,t-12,18,3);ae({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});bz(p+9,t-1,true)end
end
end
zOo[21]=function(h,r,b,t,n)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
cu(p,t-16,2,16);bm(p+2,t-11,28,5);ae({p+29,t-6,p+29,t})
if(n+f)%2==0 then hr(p+7,t-14,2);go(p+10,t-15,18,4,2)end
end
ae({h+r-8,b+6,h+r-8,b+18,h+r-8,b+11,h+r-13,b+11,h+r-3,b+11})end
zOo[22]=function(h,r,b,t,n)bm(h+4,t-14,32,4);ae({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});go(h+8,t-18,22,4,2)
qj(h+20,b,9);if r>48 then bz(h+r-10,t)end
end
zOo[23]=function(h,r,b,t,n)bm(h+3,t-9,24,5);if n%2==0 then bz(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do ae({p,b+2,p,t})end
ae({h+r-32,b+18,h+r-2,b+18})end
zOo[24]=function(h,r,b,t,n)bz(h+14,t-12)
cu(h+2,t-16,r-4,3);bm(h+2,t-13,r-4,13)for p=h+6,h+26,5 do ae({p,t-16,p,t-34})end
ae({h+4,t-34,h+28,t-34})if r>50 then bz(h+r-12,t)end
end
zOo[25]=function(h,r,b,t,n)for f=0,N(1,aV((r-6)/14))-1 do
for B=0,(n+f)%3 do local i,e=h+3+f*14,t-12-B*12;bm(i,e,12,12);ae({i,e,i+12,e+12})end
end
end
zOo[26]=function(h,r,b,t,n)local o=h+aV(r/2)bm(o-16,t-34,32,34);bm(o-13,t-31,26,28);eg(o,t-17,7);ae({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
zOo[27]=function(h,r,b,t,n)cu(h,b,r,4);cu(h,t-8,r,3)ae({h+2,b+4,h+12,t-11,h+2,t-11});ae({h+r-2,b+4,h+r-12,t-11,h+r-2,t-11})
bz(h+aV(r/2),t-8)end
zOo[28]=function(h,r,b,t,n)cu(h+3,t-15,r-8,3);ae({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for f=0,2 do local p=h+9+f*10;ae({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for f=0,3 do bm(h+6+f*8,b+8,5,7)end
ae({h+4,b+15,h+40,b+15})end
zOo[29]=function(h,r,b,t,n)bm(h+4,t-28,26,28);eg(h+17,t-19,4);cu(h+8,t-8,18,5)ae({h+24,t-28,h+24,b+6,h+r-4,b+6})if r>46 then bz(h+r-10,t)end
end
zOo[30]=function(h,r,b,t,n)for f=0,1 do local i=h+3+f*14;bm(i,t-10,12,10);ae({i+2,t-7,i+10,t-7})end
bm(h+10,t-20,12,10)if r>54 then local p=h+r-28;bm(p,t-16,20,9);ae({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bm(p+18,t-20,7,6)end
end
zOo[31]=function(h,r,b,t,n)bm(h+4,t-30,24,30);go(h+9,t-16,14,8,2);ae({h+8,t-30,h+12,b+4,h+20,b+4,h+24,t-30})
ae({h+r-18,b,h+r-18,t-26});ae({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then bz(h+36,t)end
end
zOo[32]=function(h,r,b,t,n)cu(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do eg(p,t-9,3)end
for p=h+8,h+r-12,14 do bm(p,t-21,7,7)end
bz(h+r-10,t-14);ae({h+4,b+8,h+r-4,b+8});qj(h+aV(r/2),b+8,4)end
zOo[33]=function(h,r,b,t,n)for p=h+4,h+r-18,14 do bm(p,t-12,11,7);ae({p+1,t-5,p+1,t,p+10,t-5,p+10,t});hr(p+5,t-14,2)end
bz(h+r-8,t);rq(h+aV(r/2)-7,b+6,14,15)end
zOo[34]=function(h,r,b,t,n)
bm(h+4,t-10,26,4);ae({h+8,t-6,h+8,t,h+26,t-6,h+26,t})ae({h+17,t-10,h+17,b+6,h+10,b+6});bm(h+6,b+6,9,12)cu(h+r-18,t-30,3,30);bm(h+r-15,t-30,12,26);bz(h+r-8,t)end
zOo[35]=function(h,r,b,t,n)for p=0,(r-8)//10 do
local i,fm=h+5+p*10,20+(n+p)%3*6
ae({i,t,i,t-fm});eg(i,t-fm-4,4);ae({i,t-fm//2,i+4,t-fm//2-4})end
bm(h+1,t-4,r-2,4)end
zOo[36]=function(h,r,b,t,n)local A=h+r//2
bm(A-28,t-14,56,14);bm(A-31,t-17,62,3);cu(A-3,t-46,7,32);bm(A-14,t-51,28,5)for p=-1,1,2 do ae({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
ae({A,t-54,A,t-68})end
zOo[37]=function(h,r,b,t,n)local A=h+r//2
bm(A-14,t-28,28,28);bm(A-18,t-32,36,4)cu(A-4,t-58,9,24);hr(A,t-64,5);ae({A+4,t-54,A+16,t-70});ae({A-4,t-54,A-12,t-42})ae({A-3,t-34,A-3,t-38});ae({A+3,t-34,A+3,t-38})
end
zOo[38]=function(h,r,b,t,n)go(h+2,t-34,r-4,34,3)local g={h+2,t-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=t-42;g[#g+1]=h+14+p*12;g[#g+1]=t-34 end
ae(g)end
zOo[39]=function(h,r,b,t,n)ap.tree(h+14,0,64,true)ae({h+r-12,t,h+r-12,t-60});ae({h+r-12,t-60,h+r-18,t-60});eg(h+r-19,t-56,4)
local A=h+r//2+4
cu(A-16,t-14,32,4);ae({A-14,t-10,A-14,t});ae({A+14,t-10,A+14,t})ae({A-16,t-14,A-16,t-26,A+16,t-26});bz(A-4,t-10,true)end
zOo[40]=function(h,r,b,t,n)local i,e=h+2,h+r-2
local g={i,t-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=t-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=t-46 end
ae(g);ae({i,t-46,i+8,t-60,e-8,t-60,e,t-46});ae({i+2,t-46,i+2,t});ae({e-2,t-46,e-2,t})bm(i+5,t-18,e-i-10,18)for p=0,3 do hr(i+12+p*9,t-22,4)end
bz(e-12,t-18)end
zOo[41]=function(h,r,b,t,n)local g={h+2,t}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=t-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=t-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=t
ae(g)for p=0,4 do hr(h+7+p*(r-4)//5,t-16-p*11,3)end
end
zOo[42]=function(h,r,b,t,n)ae({h+2,t-2,h+r-2,t-2});ae({h+r//2,t,h+r//2,t-6})if n%2==0 then bm(h+4,t-30,12,28);ae({h+4,t-30,h+10,t-24,h+10,t-2})end
hr(h+r//2+n%7*2,t-7,4);bz(h+r//2-14+n%5*3,t-2)
end
zOo[43]=function(h,r,b,t,n)ae({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bm(h+8,t-8,9,8);ae({h+8,t-8,h+12,t-14,h+17,t-8})ae({h,b+8,h+8,b,h,b+4,h+4,b,h,b+12,h+12,b})
end
zOo[44]=function(t,h,m,r,c,av,eY,a3,bv)t:rect(h,m,r,c)if bv then t:rect(h+1,m+1,r-2,c-2);t:rect(h+2,m+2,r-4,c-4)end
s.bold(h+5,m+3,av,s.width(av,16)>r-10 and 13 or 16)
if eY then s.text(h+5,m+22,eY,14)end
if a3 then s.hit(h,m,r,c,a3)end
end
end
do
local b4,q=Sim.coldEnv[4387]()
zOo[45]=function(b,j)local I=b.id*1000+j;return b4(b,j)and q().f[I]and I end
end
do
local a,mo=Sim.coldEnv[4388]()
zOo[46]=function(b,f)local X=a.st.civ and a.st.civ.of
if not(X and X.c==b.id)then return end
for C,dB in ipairs(mo)do
if dB[5]and(' '..dB[5]..' '):find(' '..f.id..' ',1,true)then return X.b[dB[1]]or 100,a.T(dB[2])end
end
end
end
do
local G,a,bU,d,kh,s,w=Sim.coldEnv[4400]()
zOo[47]=function(b,j,f,g,m)
local cl,az
if f.pub and a.Civic and a.Civic.keep then cl,az=a.Civic.keep(b,f)end
local n
if cl then
n=a.F(d(-10953),az,cl)..' '..(cl<100 and d(-10954)or cl>100 and d(-10955)or'')
elseif w.ownerOf(g)==2 then n=d(-10956)elseif kh(b,f,g)then n=d(-10957)
elseif f.pub then n=d(-10958)else n=d(-10959)end
local r=a.House.wallOf(b,j)
local zm=bU.razing(b,j)if zm then for p,dB in ipairs(s.wrap(a.F(d(-10960),zm[1]),16,448))do s.text(16,m+(p-1)*20,dB,16)end;return end
n=a.F(d(-10961),a.money(w.price(b,j)))..(r and a.F(d(-10962),a.lower(G(a.House.walls():get(r)[1])))or'')..n
for p,dB in ipairs(s.wrap(n,16,448))do if p<=2 then s.text(16,m+(p-1)*20,dB,16)end end
local l=b.rp and b.rp[j]if l then s.text(16,m+42,a.F(d(-10963),l[1]),16)end
if kh(b,f,g)then
local wo=bU.canRaze(b,f,g,j)
s.btn(8,m+64,wo and 228 or 464,54,d(-1524),function()s.go('repair',{t=b.id,i=j})end,true)if wo then s.btn(244,m+64,228,54,d(-1526),function()s.go('hall_raze',{t=b.id,i=j})end)end
end
end
end
do
local E,G,O,a,ag,aq,d,jI,qw,s,w=Sim.coldEnv[4385]()
zOo[48]=function(at)local q,c=a.st,a.st.hero
local S=c.job
local hv=q.towns[at]local e={{'h',d(-5075)}}local function g6()s.back();qw('trip',at)end
if not hv then e[2]={'b',d(-772),s.back};return e end
if not S then e[2]={'b',d(-1056),g6};return e end
local h2=q.towns[S.town]e[2]={'t',O.title(h2,S.plot,S.tier)..' ('..G(w.at(h2,S.plot).name)..')'}e[3]={'t',ag(d(-5076),aq(jI(c,S)),w.name(hv))}
e[4]={'b',ag(d(-5077),aq(a.Funds.net(h2,S.due))),function()E.lose({'09n','09n'});g6()end}local aF=(S.wks or 0)>=1 or S.tier>=2 or c.hasRec
e[5]={'b',d(-5078),function()S.leave=q.day+7;g6()end,nil,not aF and d(-5079)or nil}e[6]={'b',d(-5080),function()s.back()end}
return e
end
end
do
local _,a,c_,d,dn,nQ,s,wK=Sim.coldEnv[4402]()
zOo[49]=function()local c=a.st.hero
local e={{'h',d(-11036)},{'s',d(-11037)}}
if not c.keeps then e[#e+1]={'t',d(-11038)}end
for j,aU in ipairs(c_)do
local l=c.keeps and c.keeps[j]if l then
e[#e+1]={'b',a.T(aU),function()s.go('keepsake',j)end,a.T(dn[l.status])}
e[#e+1]={'s',a.st.y0+l.day//336 ..' · '..a.Town.name(a.st.towns[l.town])}end
end
return e
end
zOo[50]=function(j)local c=a.st.hero
local l=c.keeps and c.keeps[j]if not l then return s.screens.keeps()end
local e={{'h',a.T(c_[j])},{'r',a.Town.name(a.st.towns[l.town]),tostring(a.st.y0+l.day//336)},
{'r',a.T(dn[l.status]),a.F(d(-11039),l.gen)}}if l.who then e[#e+1]={'t',_.name(l.who)}end
if nQ(c,j)then
e[#e+1]=wK(j)e[#e+1]={'s',d(-11040)}for C,g in ipairs(c.pp)do if g.town==c.town then e[#e+1]=wK(j,g)end end
end
return e
end
end
do
local E,G,L,N,Q,V,W,a,ag,cO,d,dy,fc,gI,iI,iM,jX,op,q8,qk,s,ve,w=Sim.coldEnv[4381]()
zOo[51]=function(j)local q,c,x=a.st,W(),ag()local f=x.kids[j]if not f then return{{'h',d(-973)}}end
cO(f)local i=fc(f)local e={{'h',iM(f)..', '..i},{'s',(f.f and d(-3651)or d(-3652))..string.format('%02d.%02d.%d',f.b%28+1,f.b%336//28+1,q.y0+f.b//336)},
{'img',134,function(t,h,m)s.round(h,m,116,128)a.Face.draw(t,h+4,m+6,1.08,op(f),i,f.bond>=60 and 1 or f.bond<25 and 2 or nil)s.text(h+128,m+4,d(-3347)..f.bond..'/100',18)jX(t,h+128,m+28,320,f.bond)local n=i<7 and d(-3653)or d(-3654)..qk(f)..'.'
if f.lv then n=n..' '..d(-3655)..f.lv..'/100.'end
local cI=s.wrap(n,17,318)for k=1,L(#cI,4)do s.text(h+128,m+48+(k-1)*21,cI[k],17)end
end},{'s',d(-3656)..G(ve[f.ch])},{'img',84,function(t,h,m)
for B=1,6 do
local dh,dp=h+(B-1)%2*232,m+(B-1)//2*26
s.text(dh,dp,G(E.STATS[B][1]),16)t:rect(dh+138,dp+5,62,10)s.fill(dh+140,dp+7,58*f.st[B]//7,6)s.bold(dh+206,dp,tostring(f.st[B]),16)end
end}}if not f.away and i<18 then
e[#e+1]={'b',d(-3657),function()s.go('parenting',j)end,a.Household.style(f)}
end
if f.away then
e[#e+1]={'b',d(-531),function()a.pay('hero',{c.town,'gov'},3,'family')q.min=q.min+30
f.mail,f.bond=q.day,V(f.bond+4,0,100)a.note(d(-3658))end,a.span(30)..' · '..a.money(3),(f.mail or-9)>q.day-7 and d(-3659)
or not w.has(E.town(),'mail')and d(-461)or q8(30)or dy(3)or nil}if i>=18 then
local K=V(c.cash//10,10*Q,50000*Q)e[#e+1]={'b',d(-3660),function()
a.pay('hero','world',K,'family')f.cash,f.sent,f.bond=(f.cash or 0)+K,q.day,L(100,f.bond+7)a.note(iM(f)..': '..d(-3661)..a.money(K)..d(-3662))
end,a.money(K),(f.sent or-99)>q.day-60 and iM(f)..': '..d(-3663)or dy(K)or nil}e[#e+1]={'r',d(-3664),a.money(f.cash or 0)}end
elseif f.sch~=3 then
local function AF(aG,dz,a3)return function()q.min=q.min+aG;f.day=q.day;E.fx({energy=-dz});a3()end,not(iI()or not c.home)and d(-3665)or f.day==q.day and d(-3666)
or c.energy<dz+5 and d(-1448)or q8(aG)or nil
end
local a3,aj=AF(60,4,function()f.bond=V(f.bond+4,0,100)E.fx({mood=10})local B=a.rnd(6)local cq=a.rnd(14)==1 and gI(f,B)a.note(d(-3658)..(cq and' '..G(E.STATS[B][1])..' +1.'or''))
end)e[#e+1]={'b',i<10 and d(-3667)or d(-3668),a3,a.span(60),aj}if i>=8 then
a3,aj=AF(120,10,function()f.lv=L(N(5,c.skill*7//10),(f.lv or 0)+1)f.bond=V(f.bond+2,0,100)a.note(d(-976)..': '..f.lv..'/100')
end)e[#e+1]={'b',d(-3669),a3,a.span(120),aj}end
end
if not f.away then e[#e+1]={'b',d(-3670),function()s.go('upbring',j)end}end
e[#e+1]={'s',d(-3671)}
return e
end
end
do
local Ay,E,G,J,L,N,V,W,a,as,d,dO,dn,eN,ei,hT,p,pX,qt,s,uD,w=Sim.coldEnv[4389]()
zOo[52]=function()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
zOo[53]=function(z)local x=W().fame;return x and x[z]or 0 end
zOo[54]=function(a9)local q=a.st
local function l(f,k)return a.hash(q.seed,a9*131+17,870+f)%k+1 end
local n,u,m,h=l(1,10),l(2,10),a.year(),a.hash(q.seed,a9,97)
local ji=n<=3 and 1 or n<=7 and 2 or 3
local gf=(u<=2 and 1868+l(3,50)or u<=8 and 1920+l(3,75)or 9999)+(ji==3 and 25 or ji==1 and-15 or 0)return{harsh=ji,death=m<gf,life=not(ji==1 and m>=1975),top=(ji==1 and 21 or ji==2 and 25 or 30)*dO,k=ji==1 and 7 or ji==2 and 10 or 14,
board=(ji==1 and 12 or ji==2 and 18 or 25)*dO,bet=h%3,debt=h%4==0,indep=V(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
zOo[55]=function(b)local x=pX(b.id)return V(18+L(w.count(b,'police'),3)*14+(b.cap and 10 or 0)+(x<0 and 10 or-L(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
zOo[56]=function(b)local k=Ay(b or E.town())return k<25 and d(-7084)or k<45 and d(-7085)or k<65 and d(-7086)or d(-7087)
end
zOo[57]=function()local q,c,b8=a.st,W(),dn()
local a9=qt()local cm=eN.code(a9)local e={{'h',d(-7175)},{'s',J.natName(a9)..' · '..eN.risk()},{'t',(cm.bet==0 and d(-7176)or cm.bet==1 and d(-7177)or d(-7178))
..(cm.debt and d(-7179)or d(-7180))..(cm.indep>=7 and d(-7181)or d(-7182))},
{'b',d(-7183),s.link('lawcode')}}if c.jail then e[#e+1]={'b',d(-7041),function()s.home('prison')end}end
if(b8.prob or 0)>q.day then e[#e+1]={'s',d(-7184)..b8.prob-q.day}end
for C,ay in ipairs(b8.cs)do hT(e,ay,ay.nat==a9)end
if as.street and not c.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-7185),s.link('street')}end
return e
end
zOo[58]=function(v)if v>=90000 then return d(-7076)end
if v<60 then return v..d(-7077)end
local m,n=v//dO,''local A,i,e=(v-m*dO)//28,m%10,m%100
if m>0 then
n=m..(m==1 and d(-7078)or i==1 and e~=11 and d(-7079)or i>=2 and i<=4 and(e<12 or e>14)and d(-7080)or d(-7081))end
if A>0 and m<10 then n=n..(n~=''and' 'or'')..A..(A==1 and d(-7082)or d(-7083))end
return n
end
zOo[59]=function(b,k)local h=L(k,20000000)*100//N(20000,w.wage(b,420)*48)local l=L(h,40000)while l*l>h do l=(l+h//l)//2 end
return V(403*l//10,45,30*dO)end
zOo[60]=function()local a9,b=qt(),E.town()local cm,bM=eN.code(a9),w.wage(b,420)*48
local ca={{{'1mI','1mI'},12},{{'1fB','1fB'},270},{{'1f7','1f7'},500},{{'1f4','1f4'},6*dO},{{'1f2','1f2'},15*dO},{{'1mJ','1mJ'},2*dO},{{'1mK','1mK'},300},{{'1fE','1fE'},2*dO},
{d(-7189)..a.money(bM),uD(b,bM)},{d(-7189)..a.money(bM*100),uD(b,bM*100)}}return{{'h',d(-7190)},{'s',J.natName(a9)},{'t',(cm.harsh==1 and d(-7191)or cm.harsh==2 and d(-7192)or d(-7193))
..(cm.death and d(-7194)..(cm.harsh==1 and d(-7195)or'')..d(-7196)..(cm.harsh==3 and d(-7197)or'. ')or d(-7198))
..(cm.life and d(-7199)or d(-7200))..d(-7201)..ei(cm.top)..'.'},{'img',#ca*30+4,function(t,h,m,r)for j,l in ipairs(ca)do
local bf=m+j*30-26
s.text(h,bf,G(l[1]),18)s.bold(h+280,bf,'~ '..ei(L(cm.top,N(1,l[2]*cm.k//10))),18)t:line(h,bf+25,h+r,bf+25)end
end},{'s',d(-7202)}}
end
end
do
local E,O,a,d,s,vd,w,wA=Sim.coldEnv[4373]()
zOo[61]=function()local c_={d(-840),d(-841),d(-842),d(-843)}local e={{'h',d(-844)}}
e[#e+1]={'b',d(-845),s.link('compare')}for f=1,4 do e[#e+1]={'b',(O.on[f]and'[x]  'or'[  ]  ')..c_[f],function()O.toggle(f)end}end
return e
end
zOo[67]=function(ej)local b=E.town()local bQ
for C,o in ipairs(vd)do if o[1]==ej then bQ=a.T(o[2])end end
local e={{'h',bQ}}
local eI
for j=1,#b.plots do
if wA(b,j)==ej then
local f,g=w.at(b,j)local v=w.wardOf(j)if v~=eI then eI=v;e[#e+1]={'gap',6};e[#e+1]={'s',a.Civic.ward(b,v)}end
local eY
if not f then eY=a.money(w.land(b))else
eY=w.condOf(g)..'/10'if w.stageOf(g)==0 then eY=eY..' · '..(f.cap>0 and w.numOf(g)..'/'..f.cap or w.staff(b,j)..'/'..f.jobs)end
local aQ=w.ownerOf(g)eY=eY..' · '..(aQ==2 and d(-962)or aQ==1 and d(-963)or a.money(w.price(b,j)))end
e[#e+1]={'b',f and(w.condOf(g)==0 and d(-906)..a.lower(a.T(f.name))or a.T(f.name))or d(-904),function()s.go('spot',j)end,eY}
end
end
return e
end
end
do
zOo[62]=function(f)return 6+(f.jobs+f.cap)//8 end
end
do
local a,jG=Sim.coldEnv[4371]()
zOo[63]=function()local dQ=jG()a.st.mapView=dQ~=0 and dQ or nil
end
end
do
local G,a,aP,cY,d,fM,s,y7=Sim.coldEnv[4411]()
zOo[64]=function()local q,c,b=a.st,a.st.hero,aP.town()local e={{'h',d(-9001)},{'r',aP.name(),a.T(y7[a.Self.class(c)])},
{'g',{d(-11455),s.link('clan')},{d(-11391),s.link('estates')}},{'g',{d(-829),function()s.go('project',{t=b.id,home=true,who='hero'})end},{d(-11456),a.Plan.target}}}e[#e+1]={'b',d(-979),s.link('deeds')}
if(c.debt or 0)>0 then e[#e+1]={'b',d(-11457),s.link('fate'),a.money(c.debt)}end
local xH=q.heritage or{}for j=#xH,1,-1 do
local l=xH[j]e[#e+1]={'t',(l.person and a.People.name(l.person)or l.who)..' · '..cY(l)..' · '..a.years(l.age)..' · '..fM(l.cause)}
e[#e+1]={'r',a.T(y7[l.rank]),a.money(l.cash)..' · '..l.shifts..d(-1304)}end
e[#e+1]={'b',d(-960),function()s.go('local_history',b.id)end,G.name(b)}local q2=q.sites or{}for j=#q2,1,-1 do
local l=q2[j]
local ts=l.id and a.Civic.projectName(l.id)or a.T(a.K.list[a.K.by[l.kind]].name)..' №'..l.plot
e[#e+1]={'b',cY(l)..' · '..ts,function()s.go('local_history',l.town)end,G.name(q.towns[l.town])}end
return e
end
end
do
local O,R,U,a,d,s=Sim.coldEnv[4414]()
zOo[65]=function()local c=a.st.hero
local e={{'h',d(-11551)}}O.rows(e,c)e[#e+1]={'s',d(-11552)}
e[#e+1]=s.action('quiet')for j,u in ipairs(R)do
e[#e+1]={'b',a.T(u[1])..(c.favorite==j and' *'or''),function()s.go('pastime',j)end,a.T(U.SK[U.SKBY[u[2]]][2])..' · '..(c.hobbies and c.hobbies[j]or 0)}end
return e
end
end
do
local U,bc,ce,d,dx,hT,s=Sim.coldEnv[4374]()
zOo[66]=function()return bc(function()dx(d(-1017))hT(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local ee=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cq=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local v8=U.cap and cq or ee
local b_=U.lat and 1 or 2
local function ab(e_)local C,d_=U.edit:gsub('[^\128-\191]','')if d_<24 then U.edit=U.edit..e_;U.cap=(e_==' 'or e_=='-')end
end
for B=1,#v8//b_ do
local e_=v8:sub(1+(B-1)*b_,B*b_)ce(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,e_,function()ab(e_)end)end
ce(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)ce(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
ce(214,510,168,60,d(-1018),function()ab(' ')end)ce(386,510,86,60,'-',function()ab('-')end)ce(8,576,224,60,d(-1019),function()U.edit='';U.cap=true end)ce(238,576,234,60,d(-1020),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
ce(8,646,168,68,d(-1021),function()s.back()end)ce(182,646,290,68,d(-1022),function()local n=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if n~=''and g then g.name=n end
U.who=nil
s.back()end,true)end)end
end
do
local a,cQ,d,db,qg,s,sT=Sim.coldEnv[4412]()
zOo[68]=function()local c=a.st.hero
local e={{'h',d(-5097)},{'r',d(-11474),a.money(db.quote())},{'s',d(-11475)}}
if c.billed then e[#e+1]={'s',a.F(d(-11476),a.money(c.spent),c.skipped)}end
for j,u in ipairs(qg)do
local k=c.living and c.living[j]or 0
local aU=k==0 and d(-11477)or(k==1 and'+'or'++')..' '..a.money(cQ(j,k))
e[#e+1]={'b',a.T(u[1])..' · '..aU,function()c.living=c.living or{};c.living[j]=(k+1)%3
end,a.T(u[3]),k==0 and not sT(c,j)and(j==6 and d(-11478)or d(-11479))or nil}
end
e[#e+1]={'b',d(-11480),function()c.living=nil;c.unpaidLiving=nil;a.save()end}e[#e+1]={'b',d(-1022),function()a.save();s.back()end}return e
end
end
do
local AD,E,G,O,W,a,aH,ag,aq,d,dC,mf,mw,nc,s,ze=Sim.coldEnv[4386]()
zOo[69]=function(i)local c,b=W(),E.town()local M,al=i.k,i.c
local aQ=al*mf[M][i.d]//100
local k,l,dq=al-aQ,nc(M,i.d,i.y),mw[M][i.y]local r=AD(k,l,dq)
local gL=#mf[M]==1
local e={{'h',G(aH[M])},{'r',gL and d(-5377)or d(-940),aq(al)}}if not gL then
e[#e+1]={'t',d(-5378)}local t={'g'}for v,y in ipairs(mf[M])do t[#t+1]={y..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-5379)}local t={'g'}for m,y in ipairs(mw[M])do t[#t+1]={ag(d(-5380),y),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gL then e[#e+1]={'r',d(-5381),aq(aQ)}end
e[#e+1]={'r',d(-5382),aq(k)}
e[#e+1]={'r',d(-5383),dC(l)..d(-5384)}e[#e+1]={'r',d(-5385),aq(r)..d(-818)}e[#e+1]={'r',d(-5386),aq(aQ+r*dq*48)}local aj=ze(M,c,b,r,al)e[#e+1]={'t',aj and d(-5387)..aj or d(-5388)}
e[#e+1]={'s',d(-5389)}
e[#e+1]={'b',d(-5390),function()if O.credit(M,al,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ag(d(-5391),aq(r)))end
end,nil,aj or c.cash<aQ and ag(d(-5392),aq(aQ))or nil}return e
end
end
Sim.ov=zOo error('',0)
