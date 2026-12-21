return{function()
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as=s.screens
local L,N,V=math.min,math.max,a.clamp
local eN={}a.Things=eN
local ho={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local jJ=a.data(683,79,79,nil)local Bt=a.data(762,11,11,nil)local gr=a.data(773,18,18,nil)local mh=a.data(791,20,20,nil)local u8={{'077','077'},{'0Br','0Br'},{'0EM','0EM'},{'0zZ','0zZ'},{'0za','0za'},{'0zb','0zb'},{'0zc','0zc'},{'0zd','0zd'}}local vI={'0ze','0ze'}
local A0={[0]=0,8,18,40,65}local er=#ho
local mA=1
local function cS()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function i4()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function ay(j)return a.T(mh:get(j))end
local function hw(z)local v,o,n,m,H,g,fl,O,k,y=ho[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(n),tonumber(m),tonumber(H),tonumber(g),tonumber(fl),tonumber(O),tonumber(k),y
end
local function kK(z,y)return ho[z]:find(y,-9)~=nil end
local function kk(z)return ho[z]and ho[z]:match('o(%w)')end
local function ah(z)return a.T(jJ:get(z)[1])end
local function i9(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aQ(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function hk(z)local e,t,n=i4(),cS(),kk(z)if not n or aQ(z)<=0 or t.off[z]then return false end
for f in pairs(e)do if f<z and aQ(f)>0 and not t.off[f]and kk(f)==n then return false end end
return true
end
local function fW()local fl,O=0,0
for z in pairs(i4())do
local k=aQ(z)if ho[z]and k>0 then
local C,C,C,C,C,C,r,x=hw(z)if hk(z)then k=k-1 end
fl,O=fl+r*k,O+x*k
end
end
return fl,O
end
local function mx()local t,b=cS(),a.st.hero;local x=t.cars[t.car or 0];if x and x.t==b.town then return x end end
local function eI()local b,t=a.st.hero,cS()local fl=80+20*(b.stats and b.stats[1]or 4)-(b.body and a.BodyParts.works(b,'legs')>=1 and 40 or 0)local O=40+A0[t.bag]*10
local x=mx()if x then local o=gr:get(x.m);fl,O=fl+o.kg*10,O+o.l*10 end
return fl,O
end
local function fI(z)
local n=kk(z)if n and aQ(z)==0 then
local c6=true
for f in pairs(i4())do if hk(f)and kk(f)==n then c6=false end end
if c6 then return end
end
local C,C,C,C,C,C,r,x=hw(z)local fl,O=fW()local eo,kW=eI()if fl+r>eo then return d(-3945)end
if O+x>kW then return d(-3946)end
end
local function bR(z,dK)local e,t=i4(),cS()local k=aQ(z)e[z]=k+1
if k==0 then
local C,C,C,C,C,C,C,C,fV=hw(z)if fV>0 then t.w[z]=dK or fV end
if z==4 then a.st.hero.dress=100 end
end
end
local function d0(z)local e,t=i4(),cS()local k=aQ(z)if k<=0 then return false end
local C,C,C,C,C,C,C,C,fV=hw(z)e[z]=k>1 and k-1 or nil
t.w[z]=k>1 and fV>0 and fV or nil
if k==1 then t.off[z]=nil end
return true
end
local function iE(c)local ab=a.st.hero.home;return ab~=nil and ab.town==c.id end
local function be(bB,i)a.news(bB,0,i)end
local lc
local function j2(c)local q=a.st
if lc and lc.t==c.id and lc.day==q.day and lc.seed==q.seed then return lc end
local bF=w.pop(c)local C,m=J.xy(c.cells[1])local f4=w.count(c,'factory')+w.count(c,'plant')+w.count(c,'workshop')>0
lc={t=c.id,day=q.day,seed=q.seed,cls=bF<150 and 1 or bF<1500 and 2 or 3,food=w.has(c,'food'),goods=w.has(c,'goods'),med=w.has(c,'medicine')or w.has(c,'heal1'),z=L(3,m*3//J.h+1),sea=w.count(c,'fishery')+w.count(c,'port')>0,made=f4,mart=w.count(c,'market')>0 or w.has(c,'ads'),pay=w.wage(c,100)}
return lc
end
local function gf()return a.year()*12+a.month()end
local function x2(c,z,ag)return ag.made and kK(z,'M')and a.hash(c.id,z,7)%3==0 end
local function gN(c,z,ag,dk)local v,eQ,bH,a0,au,C,C,C,C,aV=hw(z)local m=a.year()if m<a0 or m>au then return 0 end
if v==1 then if not ag.food then return 0 end elseif v==5 then if not ag.med then return 0 end elseif not ag.goods then return 0 end
if z<18 then return ag.cls>=eQ and 3+(c.id+z)%6 or 0 end
local bo=aV:match('h(%d)')if bo then return c.id%10==tonumber(bo)and 4 or 0 end
if x2(c,z,ag)then return 6+c.id%4 end
if ag.cls<eQ or ag.cls==1 and v==4 then return 0 end
local eZ=bH-(ag.cls==1 and 22 or ag.cls==2 and 6 or 0)if aV:find('S',1,true)then eZ=eZ+(ag.z==3 and 45 or ag.z==1 and-22 or 0)end
if aV:find('Z',1,true)and ag.z~=3 then eZ=eZ-40 end
if aV:find('E',1,true)then eZ=eZ+(ag.sea and 45 or-35)end
if aV:find('W',1,true)then local A=a.month();eZ=eZ+(A>=4 and A<=9 and 25 or-35)end
if(a.hash(c.id*97+z*13,5)%100+a.hash(c.id*89+z*7,dk)%100)//2>=eZ then return 0 end
return 2+a.hash(c.id+z,dk+9)%4+(ag.cls>=3 and 2 or 0)end
local function bi(c,z)local ag,t=j2(c),cS()
local p=ag.q
if not p then
p={}local dk=gf()for f=1,er do p[f]=gN(c,f,ag,dk)end
ag.q=p
end
return p[z]-(t.b[c.id*100+z]or 0)end
local function cO(c,z)local ag=j2(c)local C,C,C,C,C,g,C,C,C,aV=hw(z)local A=100
if z>=18 then
local bo=aV:match('h(%d)')if bo then A=c.id%10==tonumber(bo)and 80 or 145
else
local hx=x2(c,z,ag)A=hx and 65 or 85+a.hash(c.id*53+z,8)%31
if ag.cls==1 and not hx then A=A*112//100 end
if aV:find('S',1,true)then A=A*(ag.z==3 and 60 or ag.z==1 and 160 or 100)//100 end
end
end
return N(1,a.px(g*A//100*ag.pay//100)),g
end
local function qC(c,z)
local g=cO(c,z)local C,C,C,C,C,C,C,C,fV,aV=hw(z)if z<18 then return N(1,g*55//100)end
if aV:find('h%d')then return N(1,g*8//10)end
if z==68 then return g*3//4 end
local r=cS().w[z]return N(1,g*(fV>0 and r and V(r*100//fV,20,100)or 100)//200)
end
local function cr()local b=a.st.hero
if b.jail or b.army or b.dead then return d(-3947)end
if a.st.min>=720 then return a.F(d(-465),a.clock(720))end
end
local function cj(z)
if z==1 then return a.st.hero.stock>=2 end
local bI=ho[z]:match('b(%d)')if bI then return cS().bag==tonumber(bI)end
return aQ(z)>0
end
local function nM(c,z,fT)local b,t=a.st.hero,cS()local aj=cr()if aj then return aj end
if bi(c,z)<=0 then return d(-3948)end
local g=cO(c,z)if b.cash<g then return d(-3949)end
local bI=ho[z]:match('b(%d)')if bI then
if tonumber(bI)<=t.bag then return d(-3950)end
elseif z==1 then
if b.stock>18 then return d(-471)end
elseif not fT then
if z==7 and aQ(7)>0 then return d(-3951)end
aj=fI(z)if aj then return aj end
end
local cB=not fT and kk(z)and aQ(z)==0
a.pay('hero',{c.id,'biz'},g,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)+1
if bI then t.bag=tonumber(bI)elseif z==1 then b.stock=b.stock+2
elseif fT then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-3952)else
local c5=aQ(z)==0
bR(z)
local u=jJ:get(z)if c5 and u.start then eN.fx(u.start,c)end
if cB and hk(z)then return a.T(u[1])..d(-3953)end
end
end
local function FD(c,z)local b,t=a.st.hero,cS()
local aj=cr()if aj then return aj end
if not cj(z)or ho[z]:find('b%d')then return d(-3954)end
local aA=qC(c,z)if c.biz<aA then return d(-3955)end
if z==1 then b.stock=b.stock-2 else d0(z)end
a.pay({c.id,'biz'},'hero',aA,'goods')t.b[c.id*100+z]=(t.b[c.id*100+z]or 0)-1
end
local function fe(c)local t,F,ag=cS(),{},j2(c)if w.count(c,'market')==0 then return F end
local dk,m=gf(),a.year()for f=1,ag.cls+1 do
local z=18+a.hash(c.id*41+f*17,dk+3)%(er-17)
for C=18,er do
local C,C,C,a0,au,g,C,C,fV,aV=hw(z)if aV:sub(1,1)=='k'and fV>=30 and not aV:find('h%d')and g>=200 and m>=a0 and m<=au+25 then break end
z=z>=er and 18 or z+1
end
local ja=t.used[c.id*100+z]for C,D in ipairs(F)do ja=ja or D==z end
if not ja then F[#F+1]=z end
end
return F
end
local function Ae(c,z)local C,C,C,C,C,g=hw(z);return N(1,g*(30+a.hash(z+c.id,gf())%20)//100)end
local function Cg(c,z)local b,t=a.st.hero,cS()local aj=cr()if aj then return aj end
local g=Ae(c,z)if b.cash<g then return d(-3949)end
if aQ(z)>0 then return d(-3956)end
local ab=kK(z,'H')and iE(c)if not ab and fI(z)then return d(-3957)end
local CV=a.hash(z*3+c.id,gf()+1)%100<22
a.pay('hero',{c.id,'folk'},g,'goods')t.used[c.id*100+z]=true
if CV then return d(-3958)end
if ab then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;return d(-3952)end
local C,C,C,C,C,C,C,C,fV=hw(z)bR(z,N(4,fV//2))return d(-3959)end
function eN.fx(an,c)a.Self.apply(an,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local function hI(z)local b,c=a.st.hero,E.town()
if aQ(z)<=0 then return end
local u=jJ:get(z)local at=a.T(u[1])..'. 'if z==2 then
local x7=T.by.medicine
local aj=x7.test(b)if aj then return aj end
d0(z)return x7.run(b)end
if not kK(z,'n')then return end
local an=u.fx or{}if an.food and b.food>=96 and not an.mood then return d(-3960)end
d0(z)if u.lottery then
local l=a.rnd(1000)local f3=(l<=2 and 250 or l<=12 and 40 or l<=50 and 10 or l<=143 and 3 or 0)*40
if f3==0 then E.fx({mood=-1});return at..ay(12+a.rnd(3))end
a.pay('world','hero',f3,'lottery')E.fx({mood=f3>=400 and 12 or 5})return at..a.money(f3)..d(-3961)
end
eN.fx(an,c)at=at..a.T(u[2])..'.'if u.risk and a.rnd(100)<=u.risk[1]then eN.fx(u.risk[2],c);at=at..' '..a.T(u.risk[3])end
local fu=u.kids and a.st.fam and a.st.fam.kids
if fu and fu[1]then
for C,f in ipairs(fu)do if f.bond then f.bond=V(f.bond+u.kids,0,100)end end
at=at..d(-3962)end
if u.guide then
local bx,i,e=J.reach(b.town)for z,v in pairs(bx)do
if z~=b.town and not b.seen[z]then
if not i or v<bx[i]then i,e=z,i elseif not e or v<bx[e]then e=z end
end
end
for f=1,2 do
local o=a.st.towns[f==1 and i or e or 0]
if o then
local C,gj=w.rooms(o,b.home)local n=a.F(d(-3963),w.name(o),a.money(E.pay(o,1)),gj and a.money(gj)or d(-3964))be({'0zz','0zz'},n)
at=at..(f==1 and d(-3966)or'; ')..n
end
end
end
return at
end
local function CT(z)local t,n=cS(),kk(z)if not n or aQ(z)<=0 then return end
if hk(z)then
t.off[z]=true
local fl,O=fW()local eo,kW=eI()if fl>eo or O>kW then t.off[z]=nil;return d(-3967)end
else
t.off[z]=nil
for f in pairs(i4())do if f~=z and kk(f)==n then t.off[f]=true end end
if z==4 then a.st.hero.dress=100 end
end
end
function eN.pack(bI)cS().bag=N(cS().bag,bI)end
function eN.has(z)return aQ(z)>0 end
eN.worn,eN.give,eN.take,eN.name=hk,bR,d0,ah
function eN.bonus(M)local k=0
for z in pairs(i4())do
if z>=18 and aQ(z)>0 then local x=jJ:get(z)[M];k=k+(x==true and 1 or x or 0)end
end
return L(k,30)end
function eN.mech()return cS().mech end
a.on('week',function()local q=a.st
local b=q.hero
if not b or b.dead then return end
local t,e,c=cS(),i4(),E.town()local dk=gf()if t.mon~=dk then t.mon,t.b,t.used=dk,{},{}end
if t.cb~=q.day//14 then t.cb,t.cs=q.day//14,{}end
local ag,ab=j2(c),iE(c)local K={mood=0,stress=0,health=0,energy=0,cash=0,food=0}local gv,A=0,a.month()
local function fP(z,Cj)local u=jJ:get(z)local bv=not(u.hot and(A<6 or A>8))and not(u.cold and not a.winter())and not(u.hands and not(b.job and b.job.tier==1))and not(u.water and not(ag.sea or J.around(c,'w')>0))and not(kK(z,'H')and not ab)if bv then
for f,x in pairs(u.wk or K)do if u.wk then K[f]=K[f]+x end end
if u.craft and(q.day//7)%u.craft==0 then gv=gv+1 end
if u.bad and a.rnd(100)<=u.bad[1]then eN.fx(u.bad[2],c);be(u.bad[3])end
end
if not Cj then return end
local g5=u.lose
if g5 and a.rnd(100)<=g5[1]and not(g5[3]and ag.cls<g5[3])and not b.jail then d0(z);be(g5[2]);return end
local C,v,C,C,C,C,C,C,fV=hw(z)local r=(t.w[z]or(fV>0 and fV or 50))-1
t.w[z]=r
if r<=0 then
d0(z)be(v==4 and{'0+0','0+0'}or z==65 and{'0+1','0+1'}or v==5 and{'0+2','0+2'}or{'0+3','0+3'},{u[1][1],u[1][2]})
end
end
local c8={}for z in pairs(e)do if z>=18 and aQ(z)>0 and not kK(z,'n')then c8[#c8+1]=z end end
table.sort(c8)for C,z in ipairs(c8)do fP(z,true)end
if ab then
c8={}for I,k in pairs(t.loc)do if I//100==c.id and k>0 and I%100>=18 and kK(I%100,'H')and aQ(I%100)==0 then c8[#c8+1]=I%100 end end
table.sort(c8)for C,z in ipairs(c8)do fP(z)end
end
eN.fx({mood=V(K.mood,-5,7),stress=V(K.stress,-7,5),health=K.health>0 and L(2,K.health)or nil,energy=V(K.energy,-8,8),food=V(K.food,0,14),cash=K.cash~=0 and K.cash or nil},c)
if gv>0 and b.skill<45 then b.skill=b.skill+L(2,gv)end
if hk(4)then b.dress=100 end
for C,x in ipairs(t.cars)do
if not(b.home and b.home.town==x.t and a.House and a.House.has('garage'))then
x.w=x.w+1
if x.w>=20 then x.w=0;x.c=N(1,x.c-1)end
end
end
end)a.on('night',function(c0)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if c0=='street'and aQ(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cz=b.ill
if cz and cz.days==0 and cz.sev==1 and a.winter()and(hk(17)or aQ(29)>0 or aQ(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=vI[1],vI[2]end
end
end)local FR=T.by.shift.run
T.by.shift.run=function(b,c,j,h)local F=FR(b,c,j,h)local S=b.job
if S and S.tier==1 and hk(3)then b.energy=L(100,b.energy+4)end
if S and aQ(5)>0 and b.shifts%12==0 and b.skill<af.tier[S.tier].top then b.skill=b.skill+1 end
if aQ(6)>0 and b.shifts%3==0 then local t=cS();if t.mech<45 then t.mech=t.mech+1 end end
return F
end
local BZ=T.by.apply.run
T.by.apply.run=function(b,c,j,h)local F=BZ(b,c,j,h)
if b.tried[E.vacancyKey(c,h)]and a.rnd(100)<=eN.bonus('job')*3 then
b.tried[E.vacancyKey(c,h)]=nil
F=F..' '..d(-3972)end
return F
end
local function pV(x)return N(160,gr:get(x.m).cost*45//1000//((iE(E.town())and a.House and a.House.has('garage'))and 2 or 1))end
local function la(x)return N(120,gr:get(x.m).cost*(100+55*x.c)//1000)end
function eN.worth()local k,o=0,0;for C,x in ipairs(cS().cars)do k,o=k+la(x),o+1 end return k,o end
local function FO()return cS().mech>=20 end
local function fh(z,eD,bM)
if a.Games and a.Games[z]then return a.Games[z](eD,bM)end
bM(V(10+cS().mech+E.q(3)*8+E.q(4)*4+a.rnd(50),0,100))end
local function fp(bt)return bt<30 and 0 or bt<55 and 1 or bt<80 and 2 or 3 end
local function lN(k)local q=a.st;q.min=L(a.DAY,q.min+k)end
local gG
local function tP(c)local e,t=a.st.day//14,cS()if not(gG and gG.t==c.id and gG.b==e and gG.seed==a.st.seed)then
local ag,m,aF,bH=j2(c),a.year(),{},{}gG={t=c.id,b=e,seed=a.st.seed}for A=1,gr.n do
local o=gr:get(A)if m>=o.from and m<=o.to+22 and(o.k~='boat'or ag.sea or J.around(c,'w')>0)then aF[#aF+1]=A end
end
for f=1,ag.mart and#aF>0 and 3+ag.cls or 0 do
local A=aF[a.hash(c.id*71+f,e+91)%#aF+1]if not bH[A]then
bH[A]=true
local o=gr:get(A)local mW=m<=o.to and a.hash(c.id*73+f,e+92)%3==0 and(o.k~='car'or ag.cls>=2)local a2=mW and 10 or 2+a.hash(c.id*79+f,e+93)%8
local cl=mW and 10 or L(9,a2+a.hash(c.id*83+f,e+94)%3)gG[#gG+1]={m=A,new=mW,cond=a2,said=cl,who=a.hash(c.id+f*7,e+96)%8+1,price=N(160,o.cost*(mW and 1000 or 160+65*cl)//1000*(m>o.to and 80 or 100)//100*(89+a.hash(c.id*89+f,e+95)%27)//100)}
end
end
end
local F={}for C,D in ipairs(gG)do if t.cs[c.id*100+D.m]~=2 then F[#F+1]=D end end
return F
end
local function Cf(c,D)local b,t=a.st.hero,cS()if b.cash<D.price then return a.F(d(-3973),a.money(D.price-b.cash))end
if#t.cars>=4 then return d(-3974)end
a.pay('hero',{c.id,D.new and'biz'or'folk'},D.price,'vehicle')t.cs[c.id*100+D.m]=2
t.cars[#t.cars+1]={m=D.m,c=D.cond,t=c.id,w=0}
t.car=#t.cars
be({'0+7','0+7'},a.T(gr:get(D.m)[1])..', '..a.money(D.price))if D.said>D.cond then return a.F(d(-3976),D.said,D.cond)end
end
local function FG(j)local t,c=cS(),E.town()local x=t.cars[j]if not x or x.t~=c.id then return end
local bY=la(x)local aw=c.biz>=bY and'biz'or c.folk>=bY and'folk'if not aw then return d(-3977)end
a.pay({c.id,aw},'hero',bY,'vehicle')table.remove(t.cars,j)t.car=t.cars[1]and 1 or nil
return a.F(d(-658),a.money(bY))end
local function hg(x)local b,c=a.st.hero,E.town()local k=pV(x)if x.c>=9 then return d(-1524)end
if b.cash<k then return a.F(d(-3978),a.money(k))end
a.pay('hero',{c.id,'biz'},k,'repair')x.c=L(10,x.c+4)return d(-3979)end
local function FC(x)
local q,b,t=a.st,a.st.hero,cS()if x.c>=9 then return d(-1524)end
if t.fix==q.day then return d(-3980)end
if b.energy<22 then return d(-3981)end
if q.min+120>a.DAY then return d(-466)end
t.fix=q.day
lN(120)b.energy=b.energy-12
fh(gr:get(x.m).k=='car'and a.rnd(3)>1 and'motor'or'wheel',{id='fix_home',lv=t.mech},function(bt)local k=fp(bt)
x.c=V(x.c+({-1,2,4,6})[k+1],1,10)t.mech=L(100,t.mech+k)a.note(k==0 and d(-3982)or a.F(d(-3983),k,x.c))
end)end
function eN.unable(o)if not o then local x=mx();o=x and gr:get(x.m)end
if not o then return end
local c3,b=a.BodyParts,a.st.hero
if o.k=='car'then return c3.able(b,'drive')end
if o.k=='cart'and o.kg<=10 then return c3.able(b,'cycle')end
return c3.able(b,'see')
end
function eN.ride(bs)local t,x=cS(),mx()if not x then return end
local o=gr:get(x.m)if eN.unable(o)then return end
if o.k=='boat'and bs then
for f=1,2 do local p=a.st.towns[bs[f]];if w.count(p,'fishery')+w.count(p,'port')==0 and J.around(p,'w')==0 then return end end
end
return{id='own',name=o[1],per=o.per,add=10,fare=o.fare,tire=o.tire,own=t.car}end
local vH={cond='c',fuel='fuel',town='t'}function eN.vehicle()local x=mx()if not x then return end
local o=gr:get(x.m)return setmetatable({},{__index=function(C,f)
if f=='cond'then return x.c elseif f=='town'then return x.t elseif f=='kind'then return o.k elseif f=='name'then return o[1]elseif f=='tank'then return o.k=='car'and 20 or nil elseif f=='fuel'then return o.k=='car'and(x.fuel or 20)or nil end
end,__newindex=function(C,f,h)if vH[f]then x[vH[f]]=h end end})
end
local function Fl(e,bs,au,aT,ad)local A=eN.ride(bs)if not A then return end
local aG,dc=J.leg(bs,A)if a.Road and gr:get(mx().m).k~='boat'then
table.insert(e,ad or#e+1,{'b',aT..a.T(A.name),function()a.Road.start('ride',au)end,a.span(aG)})
return
end
local i,h=T.by.go,{to=au,mode=A}table.insert(e,ad or#e+1,{'b',aT..a.T(A.name),function()local ac=T.run(i,nil,h)if a.st.hero.dead then a.forget();s.home('dead')elseif ac then
local o=E.town().cells[1]if a.Map then a.Map.pin,a.Map.center=o,o end
s.home('map')end
end,a.span(aG)..(dc>0 and' · '..a.money(dc)or''),T.can(i,nil,h)})end
function eN.fixCost()local x=mx();return x and pV(x)end
local s7=T.by.go.run
T.by.go.run=function(b,c,j,h)local CX=b.energy
local F=s7(b,c,j,h)local A=h.mode
if A.id=='foot'and aQ(28)>0 then b.energy=b.energy+(CX-b.energy)*15//100 end
local x=A.own and cS().cars[A.own]if x then
x.t,x.w=b.town,x.w+1
local o=gr:get(x.m)local wm=o.brk==0 and o.k=='cart'if a.rnd(100)<=(wm and 12-x.c or o.brk*(13-x.c)//10)then am.push('th_break',{s=a.rnd(wm and 2 or 4),p=pV(x)})end
end
return F
end
am.def('th_break',{t={'0+G','0+G'},x=function(i)return ay(8+i.s)..(i.tried and' '..d(-3985)or'')end,o={{function(i)return i.s<=2 and d(-3986)or d(-3987)end,
function(i)local t=cS()fh(i.s<=2 and'wheel'or'motor',{id='fix_way',lv=t.mech},function(bt)local k=fp(bt)local at
if k==0 and i.s>2 and d0(9)then k=1;at=d(-3988)end
local aG=({40,35,25,15})[k+1]lN(aG)E.fx({energy=-5})if k>0 then
t.mech=L(100,t.mech+k)at=(at or'')..a.F(d(-3989),k,aG)else
at=d(-3990)
am.push('th_break',{s=i.s,p=i.p,tried=true})end
local u=a.st.scenes and a.st.scenes[1]if u and u.id=='th_break'then u.out=at else a.note(at)end
end)return false
end,can=function(i)if i.tried then return d(-3985)end end},
{function(i)return a.F(d(-3991),a.money(i.p))end,function(i)a.pay('hero',{a.st.hero.town,'biz'},i.p,'repair')lN(50)return d(-3992)
end,can=function(i)if a.st.hero.cash<i.p then return a.F(d(-3993),a.money(i.p))end end},{{'0+Q','0+Q'},function()
lN(150)return d(-3995)
end}}})local function cl(at)if at then a.note(at)end end
local function jy(m,b)s.round(8,m,464,b,10)end
local function oA(m,n,k,g3)local h=464-s.width(n,k);if g3 then s.bold(h,m,n,k)else s.text(h,m,n,k)end end
local function k4(h,m,n,r)s.text(h,m,n,s.width(n,16)>r and 14 or 16)end
local function FQ(c,z,m,gW)local u=jJ:get(z)local aU,aI=cO(c,z)local C,C,C,C,C,C,fl,O,fV,aV=hw(z)local qG,b1=bi(c,z),cj(z)local by,bI=aV:sub(1,1)=='n',aV:find('b%d')jy(m,88)s.bold(16,m+5,a.T(u[1]),20)oA(m+7,i9(fl)..d(-3996)..i9(O)..d(-3997)..(z>=18 and(aU*5<=aI*4 and d(-3998)or aU*4>=aI*5 and d(-3999))or''),16)
if u[2]then k4(16,m+27,a.T(u[2]),446)end
local r=b1 and fV>0 and cS().w[z]s.text(16,m+58,(qG>0 and qG..d(-4000)or'')..(r and d(-4001)..r or b1 and(hk(z)and d(-4002)or d(-4003))or''),16)if b1 and(by or z==2)then s.btn(138,m+44,100,40,d(-4004),function()cl(hI(z))end)
elseif qG>0 and not bI and not by and z>1 and not gW and iE(c)then s.btn(138,m+44,100,40,d(-4005),function()cl(nM(c,z,true))end)end
if gW then return end
if b1 and not bI then s.btn(241,m+44,114,40,d(-4006)..a.money(qC(c,z)),function()cl(FD(c,z))end)end
if qG>0 then s.btn(358,m+44,112,40,d(-4007)..a.money(aU),function()cl(nM(c,z))end,true)end
end
local function GD(c,z,m,gW)local u=jJ:get(z)jy(m,88)s.bold(16,m+5,a.T(u[1]),20)oA(m+7,d(-4008)..a.money((cO(c,z))),16)
k4(16,m+27,a.T(u[2]),446)s.text(16,m+58,d(-4009),16)if not gW then s.btn(344,m+44,126,40,d(-4007)..a.money(Ae(c,z)),function()cl(Cg(c,z))end,true)end
end
as.shop=function()
local c=E.town()local ag,t=j2(c),cS()local R,k={},{0,0,0,0,0,0,0,0}for z=1,er do
if bi(c,z)>0 or cj(z)then
local v=ho[z]:byte(1)-48
k[v]=k[v]+1
if v==mA then R[#R+1]=z end
end
end
local he=fe(c)k[8]=#he
if mA==8 then R=he end
local fl,O=fW()local eo,kW=eI()local gW=cr()local e={{'h',ag.goods and d(-4010)or d(-4011)},{'s',d(-4012)..i9(fl)..'/'..i9(eo)..d(-4013)..i9(O)..'/'..i9(kW)..d(-4014)..a.money(c.biz)},
{'img',94,function(C,C,m)for f=1,8 do s.btn(8+(f-1)%4*117,m+(f-1)//4*45,113,41,a.T(u8[f])..' '..k[f],function()mA=f;s.page=1 end,nil,f==mA)end
end}}if gW then e[#e+1]={'s',gW}end
if#R==0 then
e[#e+1]={'t',d(-4015)}
end
for C,z in ipairs(R)do
e[#e+1]={'img',93,function(C,C,m)if mA==8 then GD(c,z,m,gW)else FQ(c,z,m,gW)end end}end
return e
end
as.bag=function()local c=E.town()local t,uu,ag=cS(),i4(),j2(c)local fl,O=fW()local eo,kW=eI()
local e={{'h',ay(16+t.bag)},{'bar',d(-4016)..i9(eo)..d(-4017),fl*100//eo,i9(fl)},{'bar',d(-4018)..i9(kW)..d(-4019),O*100//kW,i9(O)},{'gap',6}}a.Archive.rows(e)local c8={}for z in pairs(uu)do if ho[z]and aQ(z)>0 then c8[#c8+1]=z end end
table.sort(c8,function(h,m)local g,p=hk(h),hk(m);if g~=p then return g end;return h<m end)if#c8==0 then e[#e+1]={'t',d(-4020)}end
for C,z in ipairs(c8)do
e[#e+1]={'img',72,function(C,C,m)
local u,bv,p=jJ:get(z),hk(z),aQ(z)local r=t.w[z]local aD=(kK(z,'n')or z==2)and d(-4004)or kk(z)and(bv and d(-4021)or d(-4022))jy(m,66)s.bold(18,m+6,(bv and d(-4023)or'')..a.T(u[1])..(p>1 and' x'..p or''),20)
local n=(r and d(-4024)..r..(u[2]and' · 'or'')or'')..(u[2]and a.T(u[2])or'')for f,aJ in ipairs(s.wrap(n,14,aD and 312 or 440))do if f<=2 then s.text(18,m+14+f*16,aJ,14)end end
if aD then s.btn(338,m+9,128,48,aD,function()if kk(z)then cl(CT(z))else cl(hI(z))end end)end
end}end
e[#e+1]={'gap',6}if ag.food or ag.goods then e[#e+1]={'b',ag.goods and d(-4010)or d(-4011),s.link('shop')}end
e[#e+1]={'b',d(-4025),s.link('th_store'),nil,not iE(c)and d(-462)or nil}
e[#e+1]={'b',d(-4026),s.link('garage')}return e
end
as.th_store=function()local c=E.town()local t,uu=cS(),i4()local e={{'h',d(-4025)}}if not iE(c)then e[#e+1]={'t',d(-462)};return e end
local c8={}for I,k in pairs(t.loc)do if I//100==c.id and k>0 then c8[#c8+1]=I%100 end end
table.sort(c8)for C,z in ipairs(c8)do
local I=c.id*100+z
e[#e+1]={'b',d(-4027)..ah(z)..' x'..t.loc[I],function()if z==7 and aQ(7)>0 then return cl(d(-3951))end
if fI(z)then return cl(d(-3957))end
t.loc[I]=t.loc[I]>1 and t.loc[I]-1 or nil
bR(z)end}end
c8={}for z in pairs(uu)do if ho[z]and aQ(z)>(hk(z)and 1 or 0)then c8[#c8+1]=z end end
table.sort(c8)
if#c8>0 then e[#e+1]={'gap',8}end
for C,z in ipairs(c8)do
e[#e+1]={'b',d(-4028)..ah(z),function()local r=t.w[z]if d0(z)then t.loc[c.id*100+z]=(t.loc[c.id*100+z]or 0)+1;if aQ(z)==0 then t.w[z]=nil elseif r then t.w[z]=r end end
end}end
if#e==1 then e[#e+1]={'t',d(-4020)}end
return e
end
local function DD(p1,o,h,m)local r,j=o.w,o.i
for f=1,#r,2 do
local bb,l=h+r[f],r[f+1]local p=l*7//10
p1:polyline({bb-l,m,bb-p,m-p,bb,m-l,bb+p,m-p,bb+l,m,bb+p,m+p,bb,m+l,bb-p,m+p,bb-l,m})
s.fill(bb-1,m-1,3,3)end
for C,n in ipairs(Bt:get(o.s))do
local g={}for f=1,#n,2 do g[f],g[f+1]=h+n[f],m+n[f+1]end
p1:polyline(g)end
for f=1,#j,4 do s.fill(h+j[f],m+j[f+1],j[f+2],j[f+3])end
end
as.cars=function()local c,b=E.town(),a.st.hero
local t,R=cS(),tP(c)
local e={{'h',d(-4029)},{'s',d(-4030)}}if#R==0 then e[#e+1]={'t',d(-4031)}end
for C,D in ipairs(R)do
e[#e+1]={'img',138,function(p1,C,m)local o=gr:get(D.m)local I=c.id*100+D.m
local jo=D.new or FO()or t.cs[I]==1
jy(m,132)DD(p1,o,20,m+56)s.bold(108,m+8,a.T(o[1]),20)oA(m+8,a.money(D.price),20,true)s.text(108,m+34,D.new and d(-4032)or jo and d(-4033)..D.cond..'/10'or d(-4034)..D.said..'/10',17)
k4(108,m+56,a.T(o[2])..(D.new and''or' · '..ay(D.who)),356)s.text(18,m+80,d(-4035)..o.kg..d(-4017),16)s.text(18,m+102,d(-4036).. 60//o.per..d(-4037),16)if not jo then
s.btn(236,m+80,112,46,d(-4038)..a.money(120),function()
if b.cash<120 then return cl(a.F(d(-3978),a.money(120)))end
a.pay('hero',{c.id,'biz'},120,'repair')t.cs[I]=1
cl(D.cond<D.said and a.F(d(-4039),D.cond)or d(-4040))
end)end
s.btn(352,m+80,112,46,d(-4041),function()s.ask(table.unpack({d(-4042)..a.T(o[1])..'?',a.F(d(-4043),a.money(D.price),jo and D.cond or D.said,jo and''or d(-4044),a.money(b.cash)),
d(-4041),function()local aj=Cf(c,D);if t.cs[I]==2 then s.go('garage')end;return aj end}))end,true)end}end
return e
end
as.garage=function()local c,b=E.town(),a.st.hero
local t,ag=cS(),j2(c)local e={{'h',d(-4026)}}if t.mech>0 then e[#e+1]={'r',d(-4045),t.mech}end
local bo
for j,x in ipairs(t.cars)do
local ad=x.t==c.id
bo=bo or ad
e[#e+1]={'img',ad and 168 or 70,function(C,C,m)local o=gr:get(x.m)jy(m,ad and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4046)or''),20)s.text(16,m+33,d(-4047)..x.c..'/10'..d(-4048)..o.kg..d(-4017)..(ad and''or' · '..w.name(a.st.towns[x.t])),17)
if not ad then return end
local h,bf=14,m+56
local function cd(aT,a8)s.btn(h,bf,148,46,aT,a8);h=h+152;if h>400 then h,bf=14,bf+52 end end
if x.c<9 then
if ag.made then cd(d(-4049)..a.money(pV(x)),function()cl(hg(x))end)end
if o.k~='boat'then cd(d(-4050),function()cl(FC(x))end)
elseif aQ(9)>0 then cd(d(-4051),function()d0(9);x.c=L(10,x.c+3)end)end
end
if j~=t.car then cd(d(-4052),function()t.car=j end)end
cd(d(-4006)..a.money(la(x)),function()s.ask(table.unpack({d(-4053)..a.T(o[1])..'?',a.F(d(-4054),a.money(la(x))),d(-823),function()return FG(j)end}))
end)end}end
if not bo then e[#e+1]={'t',d(-4055)}end
if bo then
for C,l in ipairs(J.roadsOf(c.id))do
local au=l[1]==c.id and l[2]or l[1]
Fl(e,l,au,w.name(a.st.towns[au])..': ')end
end
e[#e+1]={'b',d(-4029),s.link('cars'),nil,not ag.mart and d(-461)or nil}return e
end
s.dealsMore[#s.dealsMore+1]={{'0-O','0-O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'0+g','0+g'},'shop',function()local ag=j2(E.town());return ag.food or ag.goods end}s.spotMore[#s.spotMore+1]=function(e,c,j)local f=w.at(c,j)if not f or not w.isOpen(c,j)or c.id~=a.st.hero.town then return end
local e5=f.tags or''
local v=e5:find('goods',1,true)and 2 or e5:find('food',1,true)and 1 or(e5:find('medicine',1,true)or e5:find('heal1',1,true))and 5
if v then e[#e+1]={'b',a.T(u8[v])..d(-4057),function()mA=v;s.go('shop')end}end
if f.id=='market'or f.id=='paper'then e[#e+1]={'b',d(-4029),s.link('cars')}end
if f.id=='workshop'and cS().cars[1]then e[#e+1]={'b',d(-4026),s.link('garage')}end
end
s.personMore[#s.personMore+1]=function(e,g)local b=a.st.hero
if not g.rel or g.town~=b.town or b.things==nil then return end
local k=0
for z in pairs(b.things)do
if k<4 and ho[z]and aQ(z)>(hk(z)and 1 or 0)and kK(z,'g')then
k=k+1
e[#e+1]={'b',d(-4058)..ah(z),function()local u=jJ:get(z)local cT=g.tr or a.Talk and a.Talk.temper(g)or 1
local C,C,C,C,C,al=hw(z)local ey=u.like and u.like:find(tostring(cT),1,true)and 2 or(z+cT)%5==0 and 0 or 1
local v=ey==0 and-2 or(ey==2 and 10 or 5)+L(ey*3,al//80)d0(z)g.giftDay=a.st.day
g.rel=V(g.rel+v,0,100)if g.mate and g.love and v>0 then g.love=V(g.love+v//2,0,100)end
cl(a.F(d(-4059),a.T(u[1]),(v>0 and'+'or'')..v))
end,nil,a.st.day-(g.giftDay or-99)<7 and d(-2512)or nil}end
end
end
end
do
local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as,V,ai,G,ag=s.screens,a.clamp,a.rnd,a.T,a.F
local Q=a.Story and a.Story.RATE or 40
local aB={}a.Body=aB
local function W()return a.st.hero end
local iZ=a.data(811,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local eK=a.data(842,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aH=a.data(865,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local rs={'heart','tb','ulcer','tumor','sugar','back'}local jQ={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local n3=0
local function aO(g,i)local n=G(g):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end)
return(n:gsub('{(%a)}',function(f)return f=='g'and a.money(n3)or f=='m'and i and i.v and a.money(i.v)or nil end))end
local function aA(k,aw,aL)local b=W()local c=a.st.towns[b.town]local bk={c.id,aw or(k>0 and'folk'or'biz')}if k>0 then
k=math.max(0,math.min(k,c[bk[2]]))
a.pay(bk,'hero',k,aL or'luck')else
k=-math.max(0,math.min(-k,b.cash))a.pay('hero',bk,-k,aL or'cure')end
return k
end
local dD=E.employer
local function cr(cK)local c=E.town()if not w.has(c,cK or'heal1')then return d(-4344)end
if a.Press and a.Press.active and a.Press.active('epidemic',c.id)and a.hash(a.st.seed,a.st.day,c.id,77)%100<45 then
return d(-4345)end
end
local function cD(bB,...)a.news(bB,0,...);aB.stop=a.newsText(a.st.news[1])end
local function aD(z,ej,ah,c)c.id,c.cat,c.name=z,ej,ah
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
T.list[#T.list+1]=c
T.by[z]=c
end
local function cd(z,h,aT,et)local i=T.by[z]local al=T.costOf(i,E.town(),0)
return{'b',aT or G(i.name),function()local ac=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ac and et then et()end
end,(i.mins>0 and a.span(i.mins)or'')..(al>0 and' · '..a.money(al)or''),(T.can(i,nil,h))}end
local function c9(aT,ah,cv)return{'b',aT,function()s.go(ah,cv)end}end
setmetatable(E.CAUSE,{__index=function(C,f)return eK:get('cause')[f]end})function aB.kill(fG,be)local b=W()b.health,b.hurt=0,{[fG]=100}E.die()if b.dead then b.dead.note=be end
end
local function mK(u)return(u.h or 0)>a.st.day end
function aB.catch(f,bH)
local b=W()b.ail=b.ail or{}local u=b.ail[f]or{s=1}b.ail[f]=u
if bH then u.v=true end
local br=a.BodyParts.AIL[f]if br=='heart'or br=='back'or br=='stomach'then a.BodyParts.set(b,br,1)end
if br=='lungs'and a.BodyParts.get(b,'lungs')==0 then a.BodyParts.set(b,'lungs',1)end
return u
end
local function aX(f,n)local m=a.year()if f=='heart'then return 0,m<1950 and 65 or m<1980 and 80 or 93,0
elseif f=='tb'then if m<1946 then return 34-n*6,45,0 end return 96-n*4,4,0
elseif f=='ulcer'then return m<1945 and 80 or 93,10,m<1930 and 6 or m<1945 and 3 or 1
elseif f=='tumor'then return V(50+(m-1930)//2-n*14,8,85),12,(m<1945 and 6 or 2)+n
elseif f=='sugar'then return 0,m<1923 and 35 or 95,0 end
return 10,80,0
end
local function cO(f,n)return a.medCost(eK:get(f).p*Q*(7+n*3)//10)end
function aB.hurt(f,aL,fG)local b,v=W(),eK:get(f)if b.inj and b.inj.w>=v.w then return''end
b.inj={k=f,w=v.w,g=v.g}
E.fx({health=-math.min(8*v.g,math.max(0,b.health-8)),energy=-20},fG or'work')a.news({'13w','13w'},0,v.n,aL or'')return G(v.n)..'. '..(aL and G(aL)or'')end
function aB.maim(f,aL)if not(a.Maim and a.Maim.give(f,false,aL))then return''end
return aB.stop
end
function aB.road(aG)if ai(1000000)>aG*(a.year()<1960 and 26 or 20)//10 then return end
if ai(100)<=14 then
return aB.kill('crash',eK:get('cause').crash)or''end
local aL={'13x','13x'}local n=aB.hurt(({'ribs','head','leg','arm'})[ai(4)],aL,'crash')
if ai(100)<=7 then n=aB.maim(({'leg','lame','eye','arm'})[ai(4)],aL)end
return n
end
local function vV()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-W().health*10//13)//100
end
local function e4()local b,a6,K,aL=W(),eK:get('risk'),0,{}
local function r(k,ah)if k>0 then K=K+k;aL[#aL+1]={k,ah}end end
r(vV(),a6.age)for C,f in ipairs(rs)do
local u=b.ail and b.ail[f]if u and(u.v or u.s>=2)and not mK(u)then
local v=eK:get(f)r(u.s==3 and math.min(900,v.d*40)or u.s==2 and v.d*9 or v.d*5//2,v.n)
end
end
if b.job then local C,f=dD(b);r(f and f.risk and b.job.tier<=2 and f.risk*4 or 0,a6.work)end
r(b.health<40 and(40-b.health)*8 or 0,a6.weak)r(b.ill and b.ill.sev==2 and 240 or 0,a6.ill)r(b.food<20 and 150 or 0,a6.hunger)r(b.home and 0 or 40,a6.street)r(6,a6.chance)table.sort(aL,function(h,m)return h[1]>m[1]end)
local n=''for j=1,math.min(4,#aL)do n=n..(j>1 and', 'or'')..a.lower(G(aL[j][2]))end
K=a.risk(K)return G(a6[K<10 and 1 or K<50 and 2 or K<150 and 3 or 4]),n
end
aD('exam','care',{'13y','13y'},{tag='heal1',mins=120,cost=8*Q,week=true,to=720,test=function()return cr()end,
run=function(b)local k=0
b.exam=a.st.day
for C,u in pairs(b.ail or{})do if not u.v then k=k+1;u.v=true end end
return k>0 and d(-4349)
or d(-4350)end})aD('cast','care',{'13-','13-'},{tag='heal1',mins=120,cost=12*Q,week=true,to=720,
test=function(b)if not b.inj then return d(-4352)end
if b.inj.c then return d(-4353)end
return cr()end,run=function(b)b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10)return d(-4354)
end})local AR=600
local function pK()local u=aB.near('heal1')[1]if u and u[1]<=AR then return a.st.towns[u[2]],u[1]end
end
aD('calldoc','care',{'143','143'},{mins=180,week=true,to=600,cost=function()local C,A=pK();return 40+(A or 0)//6 end,
test=function(b)if w.has(E.town(),'heal1')then return d(-4356)end
if not pK()then return d(-4357)end
if b.ill and b.ill.sev==2 then return d(-4358)end
if not b.ill and not(b.inj and not b.inj.c)and b.health>=E.top()-10 then return d(-506)end
end,run=function(b)local a0=pK()local F={}if b.ill then b.ill=nil;E.fx({health=6});F[#F+1]=d(-4359)else E.fx({health=8});F[#F+1]=d(-4360)end
if b.inj and not b.inj.c then b.inj.c,b.inj.w=true,math.max(1,(b.inj.w*6+9)//10);F[#F+1]=d(-4361)end
return a.F(d(-4362),w.name(a0),table.concat(F,', '))end})aD('queue','care',{'14B','14B'},{tag='heal1',mins=300,week=true,to=480,
test=function(b)if a.st.day-(b.bd and b.bd.free or-9)<7 then return d(-4364)end
if not b.ill and b.health>=E.top()-10 then return d(-506)end
if b.ill and b.ill.sev==2 and not w.has(E.town(),'heal2')then return d(-505)end
return cr()end,run=function(b)aB.clocks().free=a.st.day
local cz=b.ill
if cz then cz.sev,cz.len=1,cz.days+(cz.sev==2 and 6 or 4)end
E.fx({health=5})return d(-4365)
end})aD('cure',nil,{'14E','14E'},{mins=240,week=true,to=720,test=function(b,c,j,f)local u=b.ail and b.ail[f]if not u then return d(-4367)end
if mK(u)then return d(-4368)end
local aj=cr(eK:get(f).op and'heal2'or'heal1')if aj then return aj end
if b.cash<cO(f,u.s)then return ag(d(-256),a.money(cO(f,u.s)))end
end,run=function(b,c,j,f)local u,v=b.ail[f],eK:get(f)
aA(-cO(f,u.s),'gov')local gx,ob,gy=aX(f,u.s)if ai(100)<=gy then
aB.kill('table',{'14H','14H'})return''end
if v.op then b.energy=math.max(5,b.energy-40)end
local p,n=ai(100)if p<=gx then
b.ail[f]=nil;n=d(-4370)if f=='ulcer'or f=='back'then a.BodyParts.set(b,a.BodyParts.AIL[f],0,true)end
elseif p<=gx+ob then u.h,u.s=a.st.day+168,math.max(1,u.s-1);n=d(-4371)
else n=d(-4372)end
a.news({'{1}{2}','{1}{2}'},0,v.n,n)return G(v.n)..n
end})aD('nap','rest',{'14L','14L'},{mins=120,once=true,fx={energy=12},done={'14M','14M'}})
aD('bedday','rest',{'14N','14N'},{home=true,once=true,test=function()if a.st.min>240 then return d(-4376)end end,run=function()a.st.min=a.DAY-120;E.fx({health=3,energy=30,mood=10});return d(-4377)end})
aD('guest','food',{'14Q','14Q'},{mins=120,need={regard=-2,why={'14R','14R'}},test=function(b)
for C,g in ipairs(b.pp)do if g.town==b.town and(g.rel or 0)>=30 then return end end
return d(-4380)end,run=function(b)local o=aB.clocks()local cG=a.st.day-(o.guest or-9)<6
o.guest=a.st.day
if cG then return d(-4381)end
E.fx({food=25,mood=-3})return d(-4382)
end})do
local i=T.by.doctor
local oM=i.test
i.test=function(b,...)return oM(b,...)or cr()end
end
local function g8(o)if type(o)=='number'then return o end
local b,m,ac=W(),a.year(),not cr()if o=='side'then return ac and(m<1945 and 3 or 1)or 12
elseif o=='heart'then return ac and(m<1960 and 8 or 4)or 18
elseif o=='noclinic'then return ac and 0 or 100
elseif o=='river'then return math.max(2,7-E.q(2)-b.energy//20)elseif o=='roof'then return math.max(1,3-E.q(3)//2)elseif o=='gas'then return math.max(1,4-E.q(6)-E.q(4)//2)elseif o=='slip'then return(4-E.q(3))*8 end
return aB.odds(o=='wits'and 4 or 6,o=='wits'and 12 or 8)end
local function an(y,i)local b=W()local a3=a.Self.apply(y,{as={cash='_',gain='_',bet='_',trait='_',ill='_'},floor=5,why='ill'})local o=y.cash and aA(a.px(y.cash*Q),y.who)or y.bet and aA(-i.v,'folk')or 0
if y.gain then n3=aA((y.gain[1]+ai(y.gain[2]))*Q);o=n3 end
if y.bet==3 then n3=aA(i.v*3);o=o+n3 end
if o~=0 then a3[#a3+1]=(o>0 and'+'or'')..a.money(o)end
local F=#a3>0 and'\n'..a.Self.words(a3)or''if y.hurt then F=F..'\n'..aB.hurt(y.hurt,nil,'ill')end
if y.cut then a.BodyParts.set(b,y.cut,1)end
if y.ill then b.ill={sev=y.ill,days=0,len=6}end
if y.trait then aB.give(i.q)end
if y.shun then aB.temper().no[i.q]=true end
return F
end
local function Ci(D,i)local y=D[2]if D.need and not w.has(E.town(),D.need)then return d(-461)end
local o=y.bet and i.v or y.cash and y.cash<0 and not D.soft and a.px(-y.cash*Q)if o and W().cash<o then return ag(d(-256),a.money(o))end
end
local function dl(D,i)local gy,jT,y,at=D.die,D.alt,D[2],D[3]
if gy and ai(100)<=a.risk(g8(gy[1]))then aB.kill(gy[2],gy[3]);return G(gy[3])end
if jT and ai(100)<=g8(jT[1])then y,at=jT[2]or y,jT[3]or at end
if y.open then
table.remove(a.st.scenes,1)s.stack[#s.stack]={'care',y.open}a.note(G(at))return false
end
local ei=an(y,i)return aO(at,i)..ei
end
local pa={__index=function(v,f)local g=iZ:get(v.id)if f=='t'then return g.t
elseif f=='x'then return function(i)return aO(g.x,i)end
elseif f=='o'then
local F={}for j,D in ipairs(g.o or iZ:get('te_o').o)do
F[j]={function(i)return aO(D[1],i)end,function(i)return dl(D,i)end,can=function(i)return Ci(D,i)end}end
return F
end
end}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do am.def(z,setmetatable({id=z},pa))end
for C,f in ipairs(jQ)do am.def('te_'..f,setmetatable({id='te_'..f},pa))end
function aB.temper()local b=W()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aB.lived(f,k)local o=aB.temper().c;o[f]=(o[f]or 0)+(k or 1)end
function aB.has(f)local b=a.st and a.st.hero;return b and b.tm and b.tm.have[f]end
function aB.give(f)local ea,v=aB.temper().have,aH:get(f)ea[f]=a.year()if v.op then ea[v.op]=nil end
a.news({'14V','14V'},0,v.n)end
local BE={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
function aB.points(bJ)local k=0
for f in pairs(aB.temper().have)do k=k+(aH:get(f).p[bJ]or 0)end
local cT=BE[bJ]if cT then k=k+a.clamp(a.Self.trail(cT[1]),-3,3)*cT[2]//2 end
return k
end
function aB.odds(j,aI,bJ)return V(aI+(E.q(j)+5)*6+(bJ and aB.points(bJ)or 0),8,93)end
function aB.try(j,aI,bJ)return ai(100)<=aB.odds(j,aI,bJ)end
local function bw(b)return b.fame and b.fame[b.town]or 0 end
local function b7(b)local n=aB.temper()local r,dt,iU,av,k=n.was,b.jail,b.cash+b.bank,0,0
local function aa(f,l7)if l7 then aB.lived(f)end end
aa('poor',iU<15*Q);aa('cell',dt);aa('glad',b.mood>=78 and not dt);aa('sad',b.mood<35);aa('sick',b.ill or b.inj)local vW=not dt
for C,g in ipairs(b.pp)do if g.mate or not g.kin and(g.rel or 0)>=55 then vW=false end end
aa('alone',vW);aa('fame',bw(b)>=50)
if r then
aa('toil',b.job and b.shifts-r.s>=6)aa('hurt',b.health<=r.h-14 and b.health<70)aa('swing',r.c>=100*Q and(iU>r.c*8//5 or iU<r.c//2))end
for C in pairs(b.seen)do k=k+1 end
for C,x in pairs(b.crafts or{})do if x>av then av=x end end
n.c.towns,n.c.craft=k,av//100
n.was={h=b.health,c=iU,s=b.shifts}end
local function Fo(n)local k,O=0,{}for C in pairs(n.have)do k=k+1 end
if k>=5 then return end
for C,f in ipairs(jQ)do
local v=aH:get(f)local bY=n.c[v.need[1]]or 0
if not n.have[f]and not n.no[f]and bY>=v.need[2]and not(v.op and n.have[v.op]and bY*10<(n.c[aH:get(v.op).need[1]]or 0)*13)then O[#O+1]=f end
end
return O[1]and O[ai(#O)]end
local function Gg(b)local n,Y=aB.temper(),a.st.day
b7(b)for C,f in ipairs(jQ)do local r=n.have[f]and aH:get(f).w;if r then E.fx(r,'gloom')end end
if n.have.thrift and ai(4)==1 and b.stock<20 then b.stock=b.stock+1 end
if not b.jail and not b.army then
if n.have.hands then aA((2+ai(5))*Q,'folk','wages')end
if n.have.work and b.job and b.job.town==b.town then aA(E.pay(E.town(),b.job.tier,b.job.plot)*6//100,dD(b)[2],'wages')end
end
if n.have.road then
if n.at==b.town then n.stay=(n.stay or 0)+1;if n.stay>45 then E.fx({mood=-2})end else n.at,n.stay=b.town,0 end
end
if am.waiting()>0 or b.jail or b.army or ai(3)>1 then return end
local f=Y-(n.d or-999)>=120 and Fo(n)if f then n.d=Y;am.push('te_'..f,{q=f})elseif n.have.light and not n.u1 and ai(30)==1 then n.u1=true;am.push('te_urge',{})elseif n.have.risk and ai(40)==1 and b.cash>=10*Q and Y-(n.u2 or-999)>900 then
n.u2=Y
am.push('te_idle',{v=V(b.cash//10,5*Q,2000*Q)})end
end
local function xn()local q=a.st
q.habit=q.habit or{on={},seen={},no={}}return q.habit
end
local function y9(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
local function I(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function l1(x,i)if type(x)=='function'then return x(i)end return G(x)end
local vn={'14W','14W'}local function Ab(u)return y9(u.id)and not(u.id:find('^care_')and u.i==4)end
local uh=as.scene
as.scene=function()local e=uh()local u=a.st.scenes and a.st.scenes[1]if not u or not am.defs[u.id]then return e end
local aP,f,k=xn(),I(u.id,u.a),0
if u.out then
if u.i and Ab(u)and not aP.off and not aP.on[f]then
table.insert(e,#e,{'b',d(-4385),function()
aP.no[f],aP.seen[f],aP.on[f]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(vn)end})end
return e
end
for B=1,#e do
local se=e[B]local a8=se[1]=='b'and se[3]if a8 then
k=k+1
local j=k
se[3]=function()local b=W()local lp,ah=b.cash,bw(b)u.i=j
a8()if b.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local wI,wJ=b.cash-lp,bw(b)-ah
if wJ>=3 and wI<=0 then aB.lived('good')elseif wJ<=-3 and wI>=0 then aB.lived('bad')end
if not Ab(u)or aP.off or aP.no[f]or aP.on[f]then return end
local n=aP.seen[f]if n and n[1]==j then n[2]=n[2]+1 else n={j,1};aP.seen[f]=n end
if n[2]>=y9(u.id)then
aP.on[f],aP.seen[f]={i=j,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(vn)end
end
end
end
end
return e
end
local E7=am.push
function am.push(z,i)local q=a.st
local aP,v=q and q.habit,am.defs[z]local u=aP and not aP.off and v and q.hero and not q.hero.dead and not aB.busy and aP.on[I(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aT=D and l1(D[1],i)or''local oX,e8=aT:match('%$(%d+)%.?(%d*)')local K=oX and tonumber(oX)*100+(tonumber(e8)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and K*4<=q.hero.cash then
aB.busy=true
local F=D and D[2]and D[2](i)aB.busy=nil
if F~=false then
a.news({'14Y','14Y'},0,type(v.t)=='table'and v.t or{'14Z','14Z'},D and type(D[1])=='table'and D[1]or{'14a','14a'})return true
end
end
end
return E7(z,i)end
as.habits=function()local aP=xn()local e={{'h',d(-4389)},{'t',d(-4390)}}
local e2={}for f in pairs(aP.on)do e2[#e2+1]=f end
table.sort(e2)for C,f in ipairs(e2)do
local u=aP.on[f]local v=am.defs[u.id]local ac,bP=pcall(l1,v and v.t,u.a)local D=v and v.o and v.o[u.i]local Ez,aT=pcall(l1,D and D[1]or'',u.a)e[#e+1]={'b',ac and bP or u.id,function()aP.on[f]=nil;aP.no[f]=true end,nil}
e[#e+1]={'s',Ez and aT or''}end
if#e2==0 then e[#e+1]={'t',d(-4391)}end
e[#e+1]={'gap',8}e[#e+1]={'b',aP.off and d(-4392)or d(-4393),function()aP.off=not aP.off or nil end}return e
end
function aB.craftName(z)return G(eK:get('craft')[z])end
local function su(f)return a.Work.craftId(f)end
aB.jobCraft=su
function aB.craft(z)local o=W().crafts;return(o and o[z]or 0)//100 end
function aB.craftBonus(f,aI)local z=su(f)return aI*aB.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
local function gi(ch)return G(eK:get('rank')[ch>=90 and 5 or ch>=70 and 4 or ch>=45 and 3 or ch>=20 and 2 or 1])end
function aB.gain(z,ao)local b=W()b.crafts=b.crafts or{}b.crafts[z]=math.min(10000,(b.crafts[z]or 0)+ao)end
do
local i=T.by.shift
local qQ=i.run
i.run=function(b,c,j,h)local bk,f=dD(b)local S,Dq=b.job,b.hurt.work or 0
local at=qQ(b,c,j,h)if b.dead or b.job~=S then return at end
local z=su(f)local ch=aB.craft(z)aB.gain(z,math.max(10,40-ch//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>Dq then
if ai(100)<=1 then
aB.kill('work',{'14g','14g'})return at
end
local K=math.min(E.pay(c,S.tier,S.plot),c[bk[2]])if K>0 then a.pay(bk,'hero',K,'wages')end
at=aB.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ag(d(-4395),a.money(K))if ai(100)<=(S.tier==1 and 7 or 4)then
local M=b.inj and b.inj.k
at=aB.maim(M=='burn'and'eye'or M=='leg'and'leg'or'arm',{'14i','14i'})end
end
return at
end
local dj=T.by.go
local s7=dj.run
dj.run=function(b,...)local A=a.st.min
local at=s7(b,...)local fs=aB.road(a.st.min-A)return fs and fs~=''and at..' '..fs or at
end
end
as.crafts=function()local b=W()local e={{'h',d(-4397)},{'s',d(-4398)}}
local U=eK:get('craft')for z=1,#U do
local ch=aB.craft(z)if ch>0 then
e[#e+1]={'bar',G(U[z]),ch}e[#e+1]={'s',gi(ch)}end
end
if#e==2 then e[#e+1]={'t',d(-4399)}end
return e
end
local o7,ld={8,12,18,14,20},{18*Q,42*Q,95*Q,46*Q,85*Q}local function gG(c,ch)if w.has(c,'study'..ch)then return ch end
if ch==2 and a.year()>=1978 and w.has(c,'mail')then return 4 end
if ch==3 and a.year()>=1998 and w.has(c,'mail')and w.has(c,'bank')then return 5 end
end
local function xS(b)local o=b.course
o.done=o.done+1
if o.done<o.need then return ag(d(-4400),o.done,o.need)end
b.edu,b.learnt,b.course=o.lv,0,nil
b.stats[4]=math.min(10,b.stats[4]+1)cD({'14n','14n'},eK:get('course')[o.kind],b.stats[4])
return aB.stop
end
aD('enrol',nil,{'14o','14o'},{mins=60,test=function(b,c,j,h)local M=b.edu<3 and gG(c,b.edu+1)if b.course or not M then return d(-4403)end
if h then
if not(b.job and b.job.town==c.id)then return d(-4404)end
if c[dD(b)[2]]<ld[M]then return d(-4405)end
elseif b.cash<ld[M]then return ag(d(-256),a.money(ld[M]))end
end,run=function(b,c,j,h)local M=gG(c,b.edu+1)a.pay(h and dD(b)or'hero',{c.id,'gov'},ld[M],'study')b.course={lv=b.edu+1,kind=M,town=c.id,need=math.max(4,o7[M]-math.max(0,E.q(4))),done=0,miss=0}if h then b.bond={w=8,fee=ld[M],town=c.id,plot=b.job.plot}end
return d(-4406)end})aD('seminar','study',{'14t','14t'},{tag='study3',mins=180,cost=35*Q,tire=16,once=true,week=true,
test=function(b)if b.edu<3 then return d(-4408)end end,run=function()aB.gain(13,500);aB.gain(14,300);return d(-4409)end})
for ch=1,3 do
local i=T.by['study'..ch]i.name,i.mins,i.cost,i.tire,i.from,i.week={'14w','14w'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=ch then return d(-4411)end
if o.town~=b.town then return d(-4412)end
end
i.run=xS
end
as.study=function()local b,c,U=W(),E.town(),eK:get('course')local e={{'h',d(-458)},{'r',d(-974),a.cap(G(af.edu[b.edu+1]))..ag(d(-4413),b.edu+1,b.stats[4])}}
local o=b.course
local function aa(h)e[#e+1]=h end
if o then
local p=a.st.towns[o.town]aa({'t',G(U[o.kind])..' · '..w.name(p)})aa({'bar',d(-4414),o.done*100//o.need,o.done..'/'..o.need})if o.town==c.id or o.kind>3 then
aa({'t',ag(d(-4415),o.miss)})
if o.kind<=3 then aa(cd('study'..o.lv,nil,d(-4416)))end
else
aa({'t',ag(d(-4417),o.miss)})
local aj=not gG(c,o.lv)and d(-4403)or b.cash<12*Q and ag(d(-256),a.money(12*Q))or nil
aa({'b',d(-4418),function()aA(-12*Q,'gov','study');o.town,o.kind=c.id,gG(c,o.lv)end,a.money(12*Q),aj})
aa(c9(d(-4419)..w.name(p),'trip',o.town))end
aa(c9(d(-4420),'ask',{d(-4421),d(-4422),d(-4423),function()b.course=nil end}))
if b.bond then aa({'s',ag(d(-4424),b.bond.w)})end
return e
end
if b.edu>=3 then
aa({'t',d(-4425)})
if w.has(c,'study3')then aa(cd('seminar'))end
return e
end
local ch=b.edu+1
local M=gG(c,ch)if M then
aa({'t',G(U[M])})aa({'s',ag(d(-4426),o7[M])})
aa(cd('enrol',nil,d(-4427)..' · '..a.money(ld[M])))if b.job then aa(cd('enrol',true,d(-4428)))end
else
aa({'t',(ch==3 and d(-4429)or ch==2 and d(-4430)or d(-4431))..d(-4432)})
end
if M~=ch then
local cN=aB.near('study'..ch)if cN[1]then aa({'t',d(-4433)})end
for C,u in ipairs(cN)do aa({'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,d(-4434)..a.money(ld[ch])})end
end
return e
end
function aB.near(cK)local a0,F=W().town,{}local lv=J.reach(a0)for z,p in ipairs(a.st.towns)do
if z~=a0 and lv[z]and w.has(p,cK)then F[#F+1]={lv[z],z}end
end
table.sort(F,function(h,m)return h[1]<m[1]end)for j=#F,5,-1 do F[j]=nil end
return F
end
do
local ej=as.cat
as.cat=function(o)if o=='study'then return as.study()elseif o=='care'then return as.body()end return ej(o)end
end
local u0={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local function eI()local b,P=W(),a.Money
return b.bank+(P and P.medical and math.max(0,P.billMax()-P.bill())or 0)end
function aB.cover(al)local b,P=W(),a.Money
local dv=al-b.cash
if dv<=0 then return''end
local F=''local e=math.min(dv,b.bank)if e>0 then a.pay('bank','hero',e,'deposit');dv=dv-e;F=ag(d(-4435),a.money(e))end
if dv>0 and P and P.medical then
P.medical(dv)F=F..ag(d(-4436),a.money(dv))end
return F
end
do
local pw,qQ=T.can,T.run
T.can=function(i,j,h)
if not u0[i.id]then return pw(i,j,h)end
local b=W()local k=eI()b.cash=b.cash+k
local aj,M=pw(i,j,h)b.cash=b.cash-k
return aj,M
end
T.run=function(i,j,h)if not u0[i.id]or T.can(i,j,h)then return qQ(i,j,h)end
local b=W()local al
if i.id=='cure'then local u=b.ail and b.ail[h];al=u and cO(h,u.s)or 0
else al=T.costOf(i,E.town(),T.place(i,j))or 0 end
local cl=aB.cover(al)local ac,at,M=qQ(i,j,h)if ac and cl~=''then at=(at or'')..cl;a.note(at)end
return ac,at,M
end
end
local AW={'body','clinic','care'}local function te(bQ)return s.tabs({d(-4437),d(-4438),d(-4439)},bQ=='body'and 1 or bQ=='clinic'and 2 or 3,
function(j)s.stack[#s.stack]={AW[j]}end)end
as.clinic=function()local b,c=W(),E.town()local cz=b.ill
local e={{'h',d(-457)},te('clinic'),{'bar',d(-457),b.health},{'t',(cz and(cz.sev==2 and d(-4440)or d(-4441)..ag(d(-4442),math.max(1,cz.len-cz.days)))or d(-4443))},
{'s',w.name(c)..': '..(cr()or d(-4444))}}local function ab()a.save();s.home('hero')end
local v8=a.Money and a.Money.bill and a.Money.bill()or 0
e[#e+1]={'s',(v8>0 and ag(d(-4445),a.money(v8))or'')
..d(-4446)}if w.has(c,'heal1')then
e[#e+1]=cd('doctor',nil,d(-4447))
e[#e+1]=cd('queue')if b.inj and not b.inj.c then e[#e+1]=cd('cast')end
end
if cz and w.has(c,'medicine')then e[#e+1]=cd('medicine')end
if w.has(c,'heal2')then e[#e+1]=cd('ward',nil,nil,ab)end
local wM=not w.has(c,'heal1')and pK()if wM then e[#e+1]=cd('calldoc',nil,ag(d(-4448),w.name(wM)))end
e[#e+1]={'gap',8}e[#e+1]={'t',w.has(c,'heal1')and d(-4449)or d(-4450)}local cN=aB.near('heal1')local GK=cz and cz.sev==2 or b.health<=35
for C,u in ipairs(cN)do
e[#e+1]={'b',w.name(a.st.towns[u[2]])..' · '..a.span(u[1]),function()s.go('trip',u[2])end,GK and d(-4451)or d(-1996)}
end
if not cN[1]then e[#e+1]={'s',d(-4452)}end
return e
end
as.body=function()local b=W()local fB,aL=e4()local e={{'h',d(-457)},te('body'),{'s',ag(d(-4453),E.age(),E.top())},{'bar',d(-457),b.health},
{'t',d(-4454)..fB..'.'},{'s',d(-4455)..aL..'.'},{'gap',6}}local k=#e
local function aa(h)e[#e+1]=h end
if b.ill then aa(c9((b.ill.sev==2 and d(-4440)or d(-4441))..d(-4456),'clinic'))end
local p=b.inj
if p then
aa({'t',G(eK:get(p.k).n)..ag(d(-4457),p.w)..(p.c and d(-4458)or'')})if not p.c then aa(cd('cast'))end
end
local Bm=eK:get('stage')for C,f in ipairs(rs)do
local u=b.ail and b.ail[f]
if u and(u.v or u.s>=2)then
local v=eK:get(f)local ah=G(v.n)aa({'t',ah..' · '..G(Bm[u.s])})if mK(u)then aa({'s',ag(d(-4459),u.h-a.st.day)})else
aa({'s',G(v.s)})local aj=T.can(T.by.cure,nil,f)aa({'b',d(-4460),function()
local gx,ob,gy=aX(f,u.s)local ir=eK:get('odds')local function r(x)return G(ir[x>=80 and 1 or x>=50 and 2 or x>=20 and 3 or x>0 and 4 or 5])end
s.go('ask',{ah,a.cap(G(v.c))..', '..a.money(cO(f,u.s))..d(-4461)..r(gx)..d(-4462)..r(math.min(100-gx,ob))
..(gy>0 and d(-4463)..(gy>=5 and d(-4464)or d(-4268))or'')..'.'..(b.cash<cO(f,u.s)and d(-4465)or''),d(-4466),
function()T.run(T.by.cure,nil,f);if b.dead then a.forget();s.home('dead')end end})end,a.money(cO(f,u.s)),aj})end
end
end
if#e==k then aa({'t',d(-4467)})end
aa({'gap',6})local c3=a.BodyParts
aa({'t',d(-4468)})for C,O in ipairs(c3.lines(b))do aa({'r',O[1],O[2]})end
local cr=c3.closed(b)if cr~=''then aa({'s',d(-4469)..cr..'.'})end
if b.exam then aa({'s',ag(d(-4470),a.st.day-b.exam)})end
aa(cd('exam'))return e
end
as.care=function(f)local b,c=W(),E.town()f=f or(b.health<=50 and 1 or b.food<=30 and 3 or b.energy<=30 and 2 or 4)local U=eK:get('care')local x=({b.health,b.energy,b.food,b.mood})[f]local t=s.tabs({G(U[1][1]),G(U[2][1]),G(U[3][1]),G(U[4][1])},f,function(j)s.stack[#s.stack][2]=j end)
local e={{'h',d(-457)},te('care'),t,{'bar',f==4 and d(-4471)or G(U[f][1]),x},{'s',G(U[f][2])},{'t',d(-4472)}}local function aa(z)local i=T.by[z];if i and(not i.tag or w.has(c,i.tag))then e[#e+1]=cd(z)end end
local c8=({'medicine stroll bedday','nap coffee bedday','snack meal dine guest buy_food','walk drink wash dine stroll bedday'})[f]for z in c8:gmatch('%S+')do aa(z)end
if f==2 then e[#e+1]=c9(d(-4473),'home')end
if f==4 then e[#e+1]=c9(d(-4474),'people')end
return e
end
as.temper=function()local ea=aB.temper().have
local e={{'h',d(-4475)},{'s',d(-4476)}}for C,f in ipairs(jQ)do
if ea[f]then
local v=aH:get(f)e[#e+1]={'r',G(v.n),tostring(ea[f])}e[#e+1]={'s',G(v.d)}end
end
table.insert(e,3,{'t',#e>2 and d(-4477)
or d(-4478)})return e
end
s.selfMore=s.selfMore or{}
as.self=function()local k=0
for C in pairs(aB.temper().have)do k=k+1 end
local e={{'h',d(-4479)},{'s',E.name()},c9(ag(d(-4480),k),'temper'),c9(d(-457),'body'),c9(d(-4481),'care'),c9(d(-4397),'crafts'),c9(d(-4389),'habits')}
for C,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=c9(G(u[1]),u[2])end end
return e
end
table.insert(s.dealsMore,{{'15-','15-'},'self'})table.insert(s.dealsMore,{{'162','162'},'body'})function aB.clocks()local b=W()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local Es=E.night
function E.night(c0)local b,hK=W(),a.weekday()local o,zU=b.course,b.energy
if o and hK>=2 and hK<=4 and not b.jail and not b.army then
if c0~='ward'and(o.kind>3 or b.town==o.town and gG(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then xS(b)
else o.miss=o.miss+1 end
end
Es(c0)if b.dead then return end
local cR,Y=aB.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for C,u in pairs(b.ail or{})do if u.s>=2 and not mK(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(zU<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aB.stop=aB.hurt(ai(2)==1 and'leg'or'arm',{'163','163'},'cold')end
if ai(1000000)<=a.risk(2)then return aB.kill('luck',eK:get('luck')[ai(4)])end
if b.jail or b.army or am.waiting()>0 or Y-(cR.any or-99)<4 then return end
for C,f in ipairs{1,4,3,2}do
local dQ=f==1 and b.health<=35 or f==4 and b.mood<=25 or f==3 and b.food<=25 and b.stock==0 or f==2 and zU<=18
if dQ and Y-(cR.care[f]or-99)>=12 and am.push('care_'..f,{})then
cR.care[f],cR.any=Y,Y
return
end
end
end
local function GZ(b,f)local i,dQ=E.age(),b.mood<35
if f=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif f=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif f=='ulcer'then return 30*(dQ and 5 or 2)//2*(b.food<40 and 2 or 1)elseif f=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif f=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',function()local b,Y=W(),a.st.day
if b.dead then return end
local cR,p=aB.clocks(),b.inj
if p then
local az=a.year()<1943
if not p.c and(p.k=='cut'or p.k=='burn')and not(b.ill and b.ill.sev==2)and ai(100)<=(az and 14 or 6)then
b.ill={sev=2,days=0,len=6}cD({'164','164'})
elseif not p.c and p.k=='cut'and b.ill and b.ill.sev==2 and ai(100)<=(az and 16 or 5)then
aB.maim(ai(2)==1 and'arm'or'leg',{'165','165'})end
p.w=p.w-1
if p.w<=0 then
b.inj=nil
local k=p.k=='leg'and 2 or p.k=='arm'and 3
if not p.c and k and ai(100)<=30 then
b.stats[k]=math.max(1,b.stats[k]-1)cD({'166','166'},eK:get(p.k).n,E.STATS[k][1])else cD({'167','167'},eK:get(p.k).n)end
end
end
if ai(48000)<=a.risk(vV())then
local az=E.age()>=65
return aB.kill(az and'age'or'heart',az and{'168','168'}or{'169','169'})
end
for C,f in ipairs(rs)do
local u=b.ail and b.ail[f]if not u then
local e4=GZ(b,f)if b.pred==f and((b.stress or 0)>=60 or b.food<30)then e4=e4+e4//2 end
if ai(480000)<=a.risk(e4)then aB.catch(f)end
elseif mK(u)then
elseif u.s==3 then
local v=eK:get(f)
E.fx({health=-1},f)if ai(1000)<=a.risk(v.d)then return aB.kill(f,{'16A','16A'})end
elseif ai(1000)<=(f=='tumor'and 40 or 13)then
local v=eK:get(f)u.s,u.v=u.s+1,true
cD({'{1}: {2}. {3}','{1}: {2}. {3}'},v.n,v.s,u.s==3 and{'16B','16B'}or{'16C','16C'})
end
end
if Y>=cR.next and not b.jail and not b.army then
local p4=b.ail and b.ail.heart
local O={}for z in('b_side b_gas b_river b_mush b_dog b_roof b_bone'):gmatch('%S+')do
local ad=cR.seen[z]if z=='b_side'and a.BodyParts.get(b,'appendix')==0 and ai(80)==1 or z~='b_side'and(not ad or Y-ad>6720)then O[#O+1]=z end
end
local z=p4 and p4.s>=2 and not mK(p4)and ai(3)==1 and'b_heart'or not p4 and E.age()>=48 and ai(9)==1 and'b_heart'or O[1]and a.Self.choose(O)if not z then cR.next=Y+60 elseif am.push(z,{})then cR.seen[z],cR.next=Y,Y+900+ai(900)end
end
Gg(b)local fF=b.bond
if fF then
local S,c=b.job,a.st.towns[fF.town]if S and S.town==fF.town and S.plot==fF.plot then
fF.w=fF.w-1
if fF.w<=0 then b.bond=nil end
else
b.bond=nil
if w.isOpen(c,fF.plot)then
local K=math.min(b.cash,fF.fee*fF.w//8)
a.pay('hero',{c.id,w.at(c,fF.plot).pub and'gov'or'biz'},K,'study')a.news({'16D','16D'},0,a.money(K))end
end
end
end)local uT=E.newYear
function E.newYear()local b=W()
local xt,iF=b.health,b.hurt
uT()if b.health==0 and xt>0 and b.hurt.age==100 then b.health,b.hurt=xt,iF end
end
local ak=a.Day
local ez=ak.one
function ak.one()if not aB.stop and am.waiting()==0 then ez()end end
end
do
local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,V,N,L,ag,G,ap=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local Q=40
local P={}a.Work=P
local cC,dI,p3,b3=nil,0,nil,1
local rS=a.data(881,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function P.craftId(f)local l=f and rS:get(f.id)return l and l[1]or 10
end
local u1=a.data(918,8,8,nil)
local rD=a.data(926,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local vd=a.data(942,16,16,nil)local vc={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aH=a.data(958,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local rr=a.data(963,21,21,nil)local iu=a.data(984,0,29,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|r1:0E|r2:0F|r3:0G|r4:0H|r5:0I|r6:0J|r7:0K|r8:0L|tof:0M|te1:0N|te2:0O|te3:0P|te4:0Q|hc:0R|ht:0S|hcl:0T")local function bL()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local function rW(x)if type(x)=='string'then return d(x,x)end return G(x)end
function P.resetTab()b3=1 end
local function iO(c,bn)local f=w.at(c,bn);return f and rS:get(f.id),f end
local AX={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}function P.payPct(c,bn,bI)local l,f=iO(c,bn)if not f then return 100 end
local k=100+(AX[f.id]or 0)+(l and l[2]==3 and 5 or 0)local O=l and l[5+bI]return k+(O and l.rate and l.rate[bI*10+bn%#O+1]or 0)
end
function P.title(c,bn,bI)local f=w.at(c,bn)return P.postName(f and f.id,bn,bI,a.year())end
function P.postName(z,bn,bI,cW)local l=z and rS:get(z)local O=l and l[5+bI]if not O then return a.cap(G(af.tier[bI].name))end
if l.was and bI==2 and cW<1912 then return rW(l.was)end
return rW(O[bn%#O+1])end
local function gv(l)return l and a.Body.craftName(l[1])or d(-975)end
local dD=E.boss
local function bR(cQ,k,aL)if k>0 then
if cQ~='world'then k=L(k,N(0,a.st.towns[cQ[1]][cQ[2]]))end
if k>0 then a.pay(cQ,'hero',k,aL)end
elseif k<0 then
k=-L(-k,N(0,a.st.hero.cash))if k<0 then a.pay('hero',cQ,-k,aL)end
end
return k
end
local function yD(b,bI)return V((b.skill-af.tier[bI].skill)//3,0,25)end
local function jG(b,S,nk)local c=a.st.towns[S.town]local aI=E.pay(c,S.tier,S.plot)
if S.tier>=2 and c.scarcity then aI=aI+aI*c.scarcity//100 end
local rh=aI+a.Body.craftBonus(w.at(c,S.plot),aI)nk=nk or(a.st.wk and a.st.wk.tempo)or 2
local iB=nk==3 and rh*15//100 or nk==1 and-(rh//10)or 0
if a.Career.spec(b,S)then iB=iB+aI*5//100 end
return N(0,rh+rh*yD(b,S.tier)//100+iB+(S.plus or 0))end
function P.shiftPay(b,S,nk)local fd=jG(b,S,nk)return fd//6+((S.wn or 0)%6<fd%6 and 1 or 0)end
P.weekPay=jG
P.week=bL
local function mR(k)local b=a.st.hero
k=L(100,b.skill+k)-b.skill
if k<=0 then return''end
b.skill=b.skill+k
return' '..gv(b.job and iO(a.st.towns[b.job.town],b.job.plot))..' +'..k..'.'end
local function bw(k)a.Self.fame(a.st.hero.town,k)end
local function iz()if a.st.hero.dead then a.forget();s.home('dead');return true end end
local function an(u)local b,F=a.st.hero,{}local cQ,aA=dD()local o=(u.cash or 0)*Q+(u.pay or 0)*(aA or 420)//100
if o~=0 then
o=bR(cQ or{b.town,'biz'},o,'bonus')if o~=0 then F[1]=(o>0 and'+'or'-')..ap(o>0 and o or-o)end
end
a.Self.apply(u,{as={en='energy',st='stress',hp='health',cash='_',pay='_',skill='_',raise='_'},why='work',parts=F})
local n=a.Self.words(F)if u.skill then n=n..mR((u.skill+1)//2)end
local S=b.job
if u.raise and S and(S.raises or 0)<6 then
S.plus,S.raises=(S.plus or 0)+u.raise*Q,(S.raises or 0)+1
n=n..' '..ag(d(-4923),ap(jG(b,S)))
end
return(n:gsub('^ ',''))end
local function fp(bt)return bt<35 and 0 or bt<60 and 1 or bt<85 and 2 or 3 end
local By='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local function fh(z,eD,bM)
local hm=a.Games
if hm and hm[z]then return hm[z](eD,bM)end
local b=a.st.hero
bM(V(20+b.skill*2//5+E.q(tonumber(By:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
function P.caught(c,lr,em,b_)local k=-bR({c.id,'gov'},-em*Q,'fine')
bw(-6)a.news({'1Cy','1Cy'},c.id,lr,ap(k))return ag(d(-4925),ap(k))end
local function qW(n,M,at,bP)cC={s=n,k=M,g=at,t=bP}s.go('work_done')end
local function cX(n,i)if n:find('$',1,true)and a.Story then n=a.Story.sums(n)end
if n:find('<',1,true)then
local d7=i.f
if d7==nil then d7=a.st.hero.sex==2 end
n=n:gsub('<(.-)|(.-)>',d7 and'%2'or'%1')end
if n:find('{',1,true)then
local C,aA,C,f=dD()aA=aA or 420
n=n:gsub('{(%w)}',function(o)if o=='c'then return w.name(a.st.towns[i.c])
elseif o=='e'then return f and G(f.name)or''elseif o=='w'then return G(aH:get(i.kd)[1])elseif o=='m'then return type(i.m)=='number'and ap(i.m)or i.m or''elseif o=='q'or o=='h'then return G(rD:get(i.kd)[o=='q'and 2 or 3])elseif o=='1'then return ap(aA*16//100)elseif o=='2'then return ap(aA*8//100)elseif o=='3'then return ap(aA*12//100)end
return tostring(i[o]or'')end)end
return n
end
local zy
local function gg(j)return{function(i)return cX(G(iu:get(i.id).o[j][1]),i)end,function(i)local D=iu:get(i.id).o[j]local b=a.st.hero
local u,at,yI=D[2],D[3],''if D.need and b.cash<D.need*Q then a.note(ag(d(-256),ap(D.need*Q)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,at=D.bad,D.bt end
if D.act then yI=zy(D.act,i)end
local n=u and an(u)or''at=yI..(at and cX(G(at),i)or'')return at..(n~=''and(at~=''and'\n'or'')..n or'')end}
end
local ir={gg(1),gg(2),gg(3)}for k=1,3 do
local D={}for j=1,k do D[j]=ir[j]end
am.def('wk'..k,{t=function(i)local v=iu:get(i.id);return G(i.t2 and v.t2 or v.t)end,x=function(i)return cX(G(iu:get(i.id).x),i)end,o=D})end
local zm=T.by.shift
local EF=zm.run
zm.run=function(b,c,j,h)local S,en=b.job,b.health
local ci=S.due
local n=EF(b,c,j,h)if b.dead or b.job~=S then return n end
local r,q=bL(),a.st
if r.tempo==3 then b.energy=N(0,b.energy-8);E.fx({mood=-2})elseif r.tempo==1 and b.skill<af.tier[S.tier].top and a.rnd(10)==1 then b.skill=b.skill+1 end
S.wn=(S.wn or 0)+1
b.workDay=q.day
a.Career.shift(b,c)local l,f=iO(c,S.plot)if l and(l[1]==15 or l[1]==16)and a.weekday()==6 then bw(1)end
if S.due>ci and b.health>=en then n=ag(d(-544),ap(S.due))end
if a.weekday()==3 and q.day-r.ev>=(q.detail==1 and 75 or q.detail==3 and 20 or 40)and am.waiting()==0 and a.rnd(100)<=40 and not(b.jail or b.army)then
local O={}for k=1,9 do if k~=r.ei then O[#O+1]=k end end
local bE=a.Self.choose(O,'wk')if am.push('wk3',{id='e'..bE,t2=l and l[2]==1 or nil})then r.ev,r.ei=q.day,bE end
end
return n
end
local tR=E.unfit
function E.unfit(bI,c,bn)local aj=tR(bI,c,bn)local l=c and bn and iO(c,bn)local h=l and l[5]if not aj and bI==2 and(h=='lorry'or h=='bus'or h=='train')then
aj=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')
if aj then return aj end
end
if aj or bI<3 then return aj end
local bK=bI==4 and 208 or 40
local zi=a.st.hero.shifts//6+N(0,E.age()-22)*26
if zi<bK then return ag(d(-4926),bK-zi)end
end
local dM=T.by.apply
local qs,EA=dM.test,dM.run
dM.test=function(b,c,j,h)if b.mayor then return d(-4927)end
if b.jail then return d(-4928)end
local f=w.at(c,h.plot)if f and b.traits and b.traits.record and(f.id=='court'or f.id=='bank'or f.id=='police'or f.id=='townhall')and a.st.day-(b.freed or b.day0)<1008 then
return d(-4929)
end
return qs(b,c,j,h)end
dM.run=function(b,c,j,h)local n=EA(b,c,j,h)local S=b.job
if S and S.since==a.st.day and S.plot==h.plot and S.tier==h.tier and S.due==0 then
return ag(d(-4930),P.title(c,h.plot,h.tier),G(w.at(c,h.plot).name),ap(jG(b,S)))
elseif b.tried[E.vacancyKey(c,h)]then
local uw=not b.hasRec and d(-4931)or b.shifts<72 and d(-4932)or d(-4933)if(b.dress or 0)<=50 then uw=uw..d(-4934)end
return n..' '..uw..'.'end
return n
end
local yT=T.by.raise
local EE=yT.run
yT.run=function(b,c)local bI=b.job.tier
local n=EE(b,c)local S=b.job
if S.tier~=bI then a.Bio.post(b);return ag(d(-4935),P.title(c,S.plot,S.tier),ap(jG(b,S)))end
return n
end
local ED=E.night
function E.night(c0)local q,b=a.st,a.st.hero
local S,r=b.job,q.wk
local ci=S and S.due or 0
if S and((S.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
ED(c0)if ci>0 and q.day%7==6 then dI=dI+ci end
end
local function xp()local q,b,r=a.st,a.st.hero,bL()local S=b.job
if not(S and S.town==b.town and iO(q.towns[S.town],S.plot))then return d(-463)end
if q.day-r.hl<7 and not r.hc then return ag(d(-4936),N(1,7-(q.day-r.hl)))end
if b.energy<20 then return d(-4937)end
end
function P.hard()local aj=xp()if aj then return a.note(aj)end
local q,b,r=a.st,a.st.hero,bL()local M=r.hc or iO(q.towns[b.job.town],b.job.plot)[3]
b.energy=b.energy-8
r.hc,r.hl,r.hn=nil,q.day,N(r.hn,q.day+14+a.rnd(14))fh(M,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,hard=true},function(bt)local n=fp(bt)if#r.log<4 and(n==3 and a.rnd(2)==1 or n==0 and a.rnd(3)==1)then r.log[#r.log+1]={k=M,s=n,d=q.day+15+a.rnd(40)}end
r.hk=r.hk+1
local at=''local cQ,aA=dD()if cQ then
local k=n>0 and bR(cQ,N(Q,aA*({4,9,16})[n]//100),'bonus')or 0
if k>0 then at=ag(d(-4938),ap(k))end
at=at..mR(({1,1,2,4})[n+1])if n==0 then E.fx({mood=-8});at=at..d(-4939)end
if n==3 then
E.fx({mood=8});bw(2);r.h3=r.h3+1
at=at..d(-4940)if r.h3%5==0 then b.hasRec=true;at=at..d(-4941)end
end
end
qW(n,M,at)
end)end
local function tP(c)local F,fe,gF,Y={},{},a.month(),a.st.day
for f=1,24 do
local j=a.hash(a.st.seed,Y,c.id*37+f,981)%#vc+1
if not fe[j]then
fe[j]=true
local n=vc[j]local A,bK=tonumber(n:match('^%d+'))or 0,n:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and gF>=i and gF<=e or i>e and(gF>=i or gF<=e))and(n:sub(1,1)=='d')==(#F==3)and(not bK or w.count(c,bK)>0)then
F[#F+1]=j
if#F==4 then break end
end
end
end
return F
end
local function xi(c,B)return N(2*Q,E.pay(c,1)//6*B[6]//10)end
local function bH(c,aI)return aI+(w.count(c,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
local function xh(j,gH)local q,b,c,r=a.st,a.st.hero,E.town(),bL()local B=vd:get(j)if r.gig==q.day then return a.note(d(-4942))end
if b.energy<B[5]+6 then return a.note(d(-4943))end
if q.min+B[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,b.energy=q.day,q.min+B[4],b.energy-B[5]
E.fx({food=-5})local function bM(bt)local n=gH and 1 or fp(bt)local v=B[8]local k=bR({c.id,'biz'},xi(c,B)*({25,75,100,135})[n+1]//100,'gig')local at=k>0 and ag(d(-4944),ap(k))or d(-4945)
at=at..(n>0 and mR(n)or'')if n==3 then
E.fx({mood=6})if not v then bw(2);at=at..d(-4940)end
end
if v then
if a.rnd(100)<=bH(c,v[2]+(n==0 and 14 or n==3 and-8 or 0))then at=at..d(-4946)..(P.caught(c,v[1],v[3],v[4])or'')
else at=at..d(-4947)end
end
a.news({'1DK','1DK'},c.id,B[1])qW(n,B[3],gH and d(-4949)..' '..at or at,G(B[1]))
end
if gH then return bM(0)end
fh(B[3],{lv=b.skill>=45 and 3 or b.skill>=15 and 2 or 1,dark=B[8]and true or nil},bM)end
as.gigs=function()local q,b,c,r=a.st,a.st.hero,E.town(),bL()local e={{'h',d(-4950)},{'s',w.name(c)..d(-4951)},
{'t',r.gig==q.day and d(-4952)or d(-4953)}}
for C,j in ipairs(tP(c))do
local B=vd:get(j)local v=B[8]local e4=v and bH(c,v[2])e[#e+1]={'s',G(B[2])..' '..a.span(B[4])..d(-4954)..B[5]..' · '..G(rD:get(B[3])[4])..(v and d(-4955)..(e4<12 and d(-4956)or e4<22 and d(-4957)or d(-4958))or'')}
e[#e+1]={'b',G(B[1]),function()xh(j)end,d(-4959)..ap(xi(c,B)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-4960),function()xh(j,true)end}end
end
local yk=w.find(c,'odd')
if#yk>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-4961)}for C,j in ipairs(yk)do
local aj,r=T.can(T.by.odd,j),T.season(c,j)e[#e+1]={'b',G(r[3]),function()T.run(T.by.odd,j);iz()end,G(w.at(c,j).name)..' · '..ap(T.ODD*r[5]//100)..((r[9]or 0)>0 and d(-4962)or''),aj}
end
end
return e
end
local function hB(au)local b,r=a.st.hero,bL()if b.town==au then return true end
local bs,ar,mu,dc
for C,l in ipairs(J.roadsOf(b.town))do if l[1]==au or l[2]==au then bs=l end end
if not bs then return false,d(-670)end
for C,A in ipairs(J.MODES)do
local aG,y=J.leg(bs,A)if aG and(not ar or aG<ar)then ar,mu,dc=aG,A,y end
end
local cQ=dD()or'world'local vU=bR(cQ,dc,'fare')local ac,aL=T.run(T.by.go,nil,{to=au,mode=mu})if not ac or b.town~=au then
if vU>0 then a.pay('hero',cQ,L(vU,b.cash),'fare')end
return false,aL
end
if mu.tag and a.st.day>=r.road and am.waiting()==0 and a.rnd(100)<=55 and not b.dead then
local f=a.rnd(8)if f==r.rl then f=f%8+1 end
if am.push(f==5 and'wk2'or'wk3',{id='r'..f,c=au})then r.rl,r.road=f,a.st.day+6 end
end
return true
end
local function rc(o)
local b=a.st.hero
if not o.on and b.town==o.c then
o.on,o.e=true,a.st.day+o.days
bR(dD()or'world',o.m,'trip')end
end
local function z4(i)local r,b=bL(),a.st.hero
r.tno=0
local o={c=i.c,h=b.town,k=i.kd,s=a.st.day,e=a.st.day+i.n+3,days=i.n,p=0,n=5+i.n//2,d=-1,u={},m=i.m}
r.trip=o
local ac=hB(i.c)rc(o)return G(aH:get(i.kd)[2])..' '..(o.on and d(-4963)or d(-4964))
end
zy=function(aD,i)local r,b=bL(),a.st.hero
if aD=='go'then return z4(i)elseif aD=='more'then
if a.rnd(100)<=51+E.q(5)*10 then i.m=i.m+N(Q,i.m*6//10)else E.fx({mood=-4})end
return ag(d(-4965),ap(i.m))..z4(i)..' '
elseif aD=='no'then
r.tno=r.tno+1;r.tn=a.st.day+45*r.tno
return r.tno>1 and d(-4966)or''end
r.hc=i.kd
return''end
local function xk(o)local p=o.p*10//o.n;return p<6 and 1 or p<10 and 2 or p<15 and 3 or 4 end
local function Gx()local r,b,q=bL(),a.st.hero,a.st
local o,S=r.trip,b.job
local t=xk(o)r.trip,r.tc=nil,(r.tc or 0)+1
local n=''if o.g then
for C,g in ipairs(b.pp)do if g.town==o.h then g.rel=V(g.rel+3,0,100)end end
E.fx({mood=4})n=d(-4967)
end
if S then
local cQ,aA=dD()local k=bR(cQ,aA*({0,10,25,45})[t]//100,'bonus')if k>0 then n=n..ag(d(-4968),ap(k))end
local co=({0,1,3,6})[t]+(o.k=='study'and t>1 and 3 or 0)if co>0 then n=n..mR(co)end
if t==4 or t==3 and o.k=='study'then n=n..' '..an({rec=1,raise=t==4 and 3 or 2})
elseif t==1 then E.fx({mood=-10});r.tn=q.day+90 end
end
a.news(t==1 and{'1Df','1Df'}or t==2 and{'1Dg','1Dg'}or t==3 and{'1Dh','1Dh'}or{'1Di','1Di'},b.town)
am.push('wk1',{id='te'..t,c=o.c,m=n})end
local function Gw(j)local r,b,q=bL(),a.st.hero,a.st
local o,i=r.trip,rr:get(j)if q.day>o.e then return a.note(d(-4973))end
if b.energy<i[3]+4 then return a.note(d(-4974))end
if q.min+i[2]*60>a.DAY then return a.note(d(-466))end
local u,at,ao=i[6],i[7],i[4]if u.gift and b.cash<4*Q then return a.note(ag(d(-256),ap(4*Q)))end
q.min,b.energy,o.u[j]=q.min+i[2]*60,b.energy-i[3],1
if i[5]>0 and a.rnd(100)>57+E.q(i[5])*10 then u,at,ao=i[8]or{},i[9],0 end
local n=G(at)local c=q.towns[o.c]if u.pal then
local aw=_.chance(c,w.find(c,'bed')[1]or 1,100)if aw then n=n..ag(d(-4975),_.name(aw))end
elseif u.bribe then
local k=bR({c.id,'biz'},(8+a.rnd(10))*Q,'bribe')E.fx({mood=-8});n=n..' +'..ap(k)..'.'if a.rnd(100)<=25 then n=n..d(-4976)..(P.caught(c,{'1Dn','1Dn'},90,14)or'')end
elseif u.gift then bR({c.id,'biz'},-4*Q,'gift');o.g=1
else
local l=an(u)if l~=''then n=n..' '..l end
ao=u.p or ao
end
if ao~=0 then
o.p=N(0,o.p+ao)if ao>0 then o.d=q.day end
n=n..ag(d(-4978),(ao>0 and'+'or'')..ao)end
a.note(n)end
as.mission=function()local q,b,r=a.st,a.st.hero,bL()local o=r.trip
local e={{'h',d(-4979)}}if not o then e[2]={'t',d(-4980)};return e end
rc(o)local ht=q.towns[o.c]
e[2]={'s',w.name(ht)..', '..G(aH:get(o.k)[1])..d(-4981)..N(0,o.e-q.day)}e[3]={'img',30,function(t,h,m,hK)s.bold(h,m,d(-4982),19)local bl=280//o.n
for f=1,o.n do
local ba=h+104+(f-1)*bl
if f<=o.p then s.fill(ba,m+4,bl-5,14)else t:rect(ba,m+4,bl-5,14)end
end
s.bold(h+hK-50,m,o.p..'/'..o.n,19)end}local ab=function()local ac,aL=hB(o.h)if iz()then return end
if ac then Gx();s.back()elseif aL then a.note(aL)end
end
if not o.on then
e[4]={'t',ag(d(-4983),w.name(ht))}
e[5]={'b',d(-669),function()local ac,aL=hB(o.c);if iz()then return end;rc(o);if not ac and aL then a.note(aL)end end}e[6]={'b',d(-2303),function()r.trip=nil;s.back()end}return e
end
if b.town==o.c then
e[4]={'t',G(aH:get(o.k)[2])..d(-4984)}
for j=1,rr.n do
local i=rr:get(j)if not i[10]or i[10]==o.k then
local fe=o.u[j]e[#e+1]={'s',fe and d(-4985)or i[2]..d(-4986)..i[3]..(i[4]~=0 and d(-4987)..(i[4]>0 and'+'or'')..i[4]or'')..(i[5]>0 and d(-4988)or'')}
e[#e+1]={'b',cX(G(i[1]),o),function()Gw(j)end,nil,fe and''or nil}end
end
else e[4]={'t',b.town==o.h and d(-4989)or d(-4990)}end
local t=xk(o)e[#e+1]={'b',d(-4991)..(t==1 and d(-4992)or t==2 and d(-4993)or t==3 and d(-4994)or d(-4995)),ab,nil,nil}if t<3 and q.day<o.e then e[#e+1]={'s',d(-4996)}end
return e
end
local nB={lorry=3,bus=2,train=1}function P.mode()local b=a.st.hero
local S=b.job
if not S or S.tier<2 then return end
local l=iO(a.st.towns[S.town],S.plot)local h=l and l[5]if not h then return end
if nB[h]then return S.tier==2 and not(l.was and a.year()<1912)and h or nil end
return'call',h
end
local function Fw(c,bO)local R={}for C,l in ipairs(J.roadsOf(c.id))do if bO~='train'or l[4]==1 then R[#R+1]=l end end
table.sort(R,function(i,e)if i[3]~=e[3]then return i[3]<e[3]end return i[1]+i[2]<e[1]+e[2]end)local k=#R
if k>3 then R={R[1],R[(k+1)//2],R[k]}end
if bL().rn<6 and#R>2 then R[3]=nil end
return R
end
local function ug(aG,gU)local q,b=a.st,a.st.hero
if b.ill then return d(-540)end
if b.energy<30 then return d(-4997)end
if q.min>600 or q.min+aG>a.DAY then return d(-4998)end
if not gU and(b.did.shift==q.day or a.weekday()==7)then return d(-468)end
end
local function sv()local q,b=a.st,a.st.hero
local S=b.job
if S and b.did.shift~=q.day and a.weekday()<=6 then
b.did.shift,b.shifts,b.workDay=q.day,b.shifts+1,q.day
a.Career.shift(b,q.towns[S.town])a.Story.shift(b.town)S.due,S.wn=S.due+P.shiftPay(b,S),(S.wn or 0)+1
end
end
local function za(au,bS,bO,gU)local q,b,r=a.st,a.st.hero,bL()local aG=bS*nB[bO]+20
local aj=ug(aG,gU)if aj then return a.note(aj)end
local a0=b.town
fh('run',{m=bO,km=bS},function(bt)local cG,fW,dH=N(0,70-bt)*aG//100,V(50+bt//2+a.rnd(12),0,100),''
q.min=q.min+aG
b.energy=N(5,b.energy-E.tire(15+aG//30))E.fx({food=-aG//40})if bt<18 and a.rnd(100)<=35 then
fW,cG=N(0,fW-35),cG+50
if a.rnd(100)<=5 then
b.health,b.hurt,r.run=0,{work=100},nil
a.news({'1E7','1E7'},0)
E.die()return iz()end
E.fx({health=-L(20,N(0,b.health-10))},'work')dH=d(-5000)end
b.town,b.seen[au]=au,true
sv()local o=r.run
if not gU then
local C,aA=dD()r.run={h=a0,to=au,m=bO,km=bS,late=cG,load=fW,day=q.day,pay=N(3*Q,(aA or 420)*(10+aG*16//600)//100)}
bR(dD()or'world',40,'trip')return a.note(dH..ag(d(-5001),w.name(q.towns[au]))..(cG>5 and ag(d(-5002),cG)or d(-5003))..'.')end
cG,fW=cG+o.late,(fW+o.load)//2
local t=3-(cG>10 and 1 or 0)-(cG>45 and 1 or 0)-(cG>120 and 1 or 0)-(fW<75 and 1 or 0)-(fW<45 and 1 or 0)if t<0 then t=0 end
local k=bR(dD()or{au,'biz'},o.pay*({20,60,100,135})[t+1]//100,'wages')r.run,r.rn=nil,r.rn+1
local n=dH..(t==0 and d(-5004)or t==1 and d(-5005)or t==2 and d(-5006)or d(-5007))
..' '..(cG>5 and ag(d(-5008),cG)or d(-5009))..'. '..(bO=='lorry'and d(-5010)or bO=='bus'and d(-5011)or d(-5012))..': '..fW..'%. '
..ag(d(-5013),ap(k))..mR((2+t)//2)if r.rn%6==0 and r.rn<=18 then n=n..d(-5014)end
a.news({'1EN','1EN'},au,w.pair(q.towns[o.to]),ap(k))
qW(t,'run',n)if a.Echo and a.rnd(100)<=30 then a.Echo.push('rn_'..(bO=='train'and 5+a.rnd(2)or a.rnd(5)),{})end
end)end
local function jX()local q,b,r=a.st,a.st.hero,bL()if b.energy<15 then return a.note(d(-5016))end
if q.min+240>a.DAY then return a.note(d(-466))end
local C,aA,c=dD()local M=iO(c,b.job.plot)[3]q.min,r.rest=q.min+240,q.day+10
b.energy=N(5,b.energy-E.tire(20))fh(M,{lv=b.skill<30 and 1 or b.skill<60 and 2 or 3,call=true},function(bt)
local n=fp(bt)local k=bR(dD()or'world',N(3*Q,aA*6//100)*({20,60,100,135})[n+1]//100,'wages')if n>1 then bw(n-1)end
qW(n,M,ag(d(-5013),ap(k))..mR((2+n)//2))end)end
as.run=function()local q,b,r=a.st,a.st.hero,bL()
local o=r.run
if o and b.town~=o.to then r.run=nil;o=nil end
if o then
local bS,bO=o.km,o.m
return{{'h',w.name(q.towns[o.h])..' — '..w.name(q.towns[o.to])},{'t',ag(d(-5017),w.name(q.towns[o.to]))},
{'b',d(-5018),function()za(o.h,bS,bO,true)end,a.span(bS*nB[bO]+20),ug(bS*nB[bO]+20,true)},{'b',d(-5019),function()s.home('place')end}}end
local bO,bJ=P.mode()local e={{'h',bO=='call'and d(-5020)or d(-5021)}}
local S=b.job
if not bO or S.town~=b.town then e[2]={'t',d(-463)};return e end
local c=q.towns[S.town]if bO=='call'then
if q.day<r.rest then e[2]={'t',ag(d(-5022),r.rest-q.day)}
else
e[2]={'t',a.cap(rW(bJ))..'.'}e[3]={'b',d(-5023),jX,a.span(240)}end
e[#e+1]={'s',d(-5024)}
return e
end
e[2]={'s',d(-5025)..r.rn}local R=Fw(c,bO)local C,aA=dD()for C,l in ipairs(R)do
local au=l[1]==c.id and l[2]or l[1]local aG=l[3]*nB[bO]+20
e[#e+1]={'s',l[3]..d(-5026)..a.span(aG)..' · '..(bO=='lorry'and d(-5027)..G(u1:get(a.hash(q.day,au,5)%u1.n+1))
or bO=='train'and d(-5028)or d(-5029))}e[#e+1]={'b',w.name(q.towns[au]),function()za(au,l[3],bO)end,ap(N(3*Q,aA*(10+aG*16//600)//100)),ug(aG)}
end
e[#e+1]=#R==0 and{'t',d(-5030)}or{'s',d(-5031)}
return e
end
local uZ={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local function FA(t,h,m,r)local l=cC
local n,bb,bp=l.s,h+r//2,m+78
local function ad(j,qH)return bb+uZ[j%16+1]*qH//64,bp+uZ[(j+12)%16+1]*qH//64 end
local function ee(qH)local g={}
for j=0,16 do g[#g+1],g[#g+2]=ad(j,qH)end
t:polyline(g)end
if l.t then s.mid(h,r,m,l.t,17)end
if n==0 then
for u=-1,1,2 do
local i,j,D=bb+u*40,bb+u*9,bb+u*78
for f=0,4 do t:line(i-24,bp-40+f*18+u*3,i+24,bp-40+f*18+u*3)end
t:polyline({D,bp-60+u*4,j+u*4,bp-60-u*4,j-4,bp-40,j+5,bp-22,j-5,bp-4,j+6,bp+14,j-4,bp+32,j+3,bp+54,D,bp+58+u*4,D,bp-60+u*4})
end
else
for p=0,4 do t:polyline({bb-19,bp-8+p,bb-6,bp+8+p,bb+22,bp-22+p})end
ee(33);ee(37)if n==3 then ee(42)end
for j=0,15 do
if j~=4 and j~=12 then
if n>=2 then
local b4,cg=ad(j,52)local ba,a7=ad(j+(j>4 and j<12 and 1 or-1),60)local b0,b5=(a7-cg)//4,(b4-ba)//4
t:polyline({b4,cg,(b4+ba)//2+b0,(cg+a7)//2+b5,ba,a7,(b4+ba)//2-b0,(cg+a7)//2-b5,b4,cg})
end
if n==3 and(j>6 and j<15 or j<2)then local b4,cg=ad(j,68);local ba,a7=ad(j,76);t:line(b4,cg,ba,a7)end
end
end
for u=-1,1,2 do t:polyline({bb+u*4,bp+36,bb+u*22,bp+32,bb+u*34,bp+70,bb+u*23,bp+64,bb+u*17,bp+74,bb+u*4,bp+36})end
end
s.mid(h,r,m+160,l.k=='run'and''or n==0 and d(-5032)or n==1 and d(-5033)or n==2 and d(-5034)or d(-5035),26,true)
end
as.work_done=function()local l=cC
local e={}if l then e[1]={'img',196,FA};e[2]={'t',l.g}else e[1]={'h',d(-919)}end
e[#e+1]={'gap',8}e[#e+1]={'b',d(-1055),function()cC=nil;s.back()end}return e
end
local function eF(z,j,h,aT,eW)
local i=T.by[z]return{'b',aT or G(i.name),function()T.run(i,j,h);iz()end,eW,(T.can(i,j,h))}end
local function il()return s.tabs({d(-5036),d(-5037),d(-5038),d(-5039)},b3,function(j)b3=j end)end
local function xQ(e,c,fY)local q=a.st
local R=E.leads(c,fY)for C,u in ipairs(R)do
local p,ar=q.towns[u.id],u.best
e[#e+1]={'s',w.name(p)..d(-5040)..a.span(u.mins)..' · '..G(w.at(p,ar.plot).name)..d(-5041)..u.n}
e[#e+1]={'b',P.title(p,ar.plot,ar.tier),function()s.go('trip',u.id)end,ap(jG(a.st.hero,{town=p.id,plot=ar.plot,tier=ar.tier}))..d(-818)}end
if#R==0 then e[#e+1]={'t',d(-5042)}end
return e
end
as.work=function()local q,b,c,r=a.st,a.st.hero,E.town(),bL()local e={{'h',d(-919)},il()}if b3==4 then
e[3]={'t',d(-5043)}if b.paper~=q.day//7 then
e[4]={'s',d(-5044)}e[5]=T.by.paper and eF('paper')or{'b',d(-5045),s.link('press')}return e
end
return xQ(e,c,15)end
local S=b.job
if S then
local h0=q.towns[S.town]
local l,f=iO(h0,S.plot)local dz=yD(b,S.tier)e[#e+1]={'t',P.title(h0,S.plot,S.tier)..' · '..(S.tier==4 and d(-5046)or S.tier==3 and d(-5047)or S.tier==2 and d(-5048)or d(-5049))}
e[#e+1]={'s',G(f.name)..(h0~=c and', '..w.name(h0)or'')..' · '..ap(jG(b,S))..d(-818)..(dz>0 and' (+'..dz..'%)'or'')}e[#e+1]={'s',gv(l)..': '..b.skill..'/100 · '..ag(d(-5050),S.wn or 0,ap(S.due),S.miss)}
e[#e+1]=eF('shift')e[#e+1]={'g',{d(-5051),s.link('career')},{d(-5052),s.link('team')}}e[#e+1]={'b',d(-5053),s.link('trade_skill')}if r.run or P.mode()then e[#e+1]={'b',r.run and d(-5054)or P.mode()=='call'and d(-5055)or d(-5021),s.link('run')}end
if l and h0==c then e[#e+1]={'b',(q.day-r.hl>=7 or r.hc)and d(-4907)or d(-5056),P.hard,nil,xp()}end
local dZ=E.nextTier(f,S.tier)if dZ and h0==c then e[#e+1]=eF('raise',nil,nil,d(-5057)..P.title(h0,S.plot,dZ),ap(jG(b,{town=h0.id,plot=S.plot,tier=dZ,plus=S.plus}))..d(-818))end
if r.trip then e[#e+1]={'b',d(-4979),s.link('mission')}end
e[#e+1]={'g',{d(-5058),s.link('week_plan')},{d(-5059),function()s.ask(d(-5060),d(-5061),d(-5062),function()return(select(2,T.run(T.by.quit)))end)end}}
elseif q.civ and q.civ.of and q.towns[q.civ.of.c]then
local X=q.civ.of
e[#e+1]={'t',E.post(b)..d(-5063)}e[#e+1]={'s',ag(d(-5064),ap(a.Civic.salary(q.towns[X.c])),X.left)}
e[#e+1]={'b',d(-5065),s.link('office')}return e
else
e[#e+1]={'t',ag(d(-5066),G(af.edu[b.edu+1]),b.skill)}end
e[#e+1]={'gap',6}local oT,ij=E.vacancies(c),0
for C,x in ipairs(oT)do
local l,f=iO(c,x.plot)local fW=x.tier>=3 and 1 or l and l[2]or 2
if(f.cat=='civic'and f.pub and 3 or(x.tier>=3 or fW==1)and 2 or 1)==b3 then
ij=ij+1
e[#e+1]={'s',G(f.name)..' · '..(fW==3 and d(-5067)or fW==2 and d(-5068)or d(-5069))
..d(-5070)..G(af.edu[af.tier[x.tier].edu+1])..' · '..gv(l)}e[#e+1]=eF('apply',nil,x,P.title(c,x.plot,x.tier),ap(jG(b,{town=c.id,plot=x.plot,tier=x.tier}))..d(-818))end
end
if ij<=1 then
e[#e+1]={'t',ij==0 and d(-5071)
or d(-5072)}xQ(e,c,2)end
e[#e+1]={'b',d(-5073),s.link('gigs')}return e
end
local qr=s.go
function s.go(ah,cv)
local q=a.st
local b=q and q.hero
local S=b and b.job
if ah=='trip'and S and type(cv)=='number'and S.town==b.town and cv~=b.town and(S.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then ah='job_leave'end
return qr(ah,cv)
end
as.job_leave=function(au)local q,b=a.st,a.st.hero
local S=b.job
local ht=q.towns[au]local e={{'h',d(-5074)}}local function h3()s.back();qr('trip',au)end
if not ht then e[2]={'b',d(-772),s.back};return e end
if not S then e[2]={'b',d(-1055),h3};return e end
local h0=q.towns[S.town]e[2]={'t',P.title(h0,S.plot,S.tier)..' ('..G(w.at(h0,S.plot).name)..')'}e[3]={'t',ag(d(-5075),ap(jG(b,S)),w.name(ht))}
e[4]={'b',ag(d(-5076),ap(a.Funds.net(h0,S.due))),function()E.lose({'09n','09n'});h3()end}local aF=(S.wks or 0)>=1 or S.tier>=2 or b.hasRec
e[5]={'b',d(-5077),function()S.leave=q.day+7;h3()end,nil,not aF and d(-5078)or nil}e[6]={'b',d(-5079),function()s.back()end}
return e
end
local ak=a.Day
local function wt()cC,dI,p3,b3=nil,0,nil,1;a.Plan.running=nil end
a.on('load',wt)a.on('begin',function()wt()a.st.wk=nil
end)local function hs(l,df)local b,r=a.st.hero,bL()if b.dead then a.forget();s.home('dead');return end
r.rem=l.want-l.n
l.stop,l.paid,l.ru=df,dI,a.ru
l.balance,l.diff=b.cash,b.cash+b.bank-l.cash
l.done,l.skill,l.after=b.shifts-l.sh,b.skill,{b.health,b.energy,b.food,b.mood}l.tasks=(a.Plan.get().count or 0)-l.tasks0
l.press=b.stress or 0
r.pending=nil
if l.want>1 then
local i=b.reviews or{}b.reviews=i
if i[1]and i[1][1]==l.day then table.remove(i,1)end
table.insert(i,1,{l.day,l.n,l.diff,b.health-l.hl,b.mood-l.md,b.skill-l.sk,l.press-(l.stress or 0)})i[7]=nil
end
r.report=l
a.save()if l.want==1 then
if not a.saveError then a.note((df and df..' 'or'')..a.dateText()..' · '..a.Funds.signed(l.diff)
..(l.done>0 and d(-5080)or''))end
elseif s.stack[#s.stack][1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function nH(q,l)if q~=a.st then return end
local b,r,aB=q.hero,bL(),a.Body
local df
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
for C=1,L(l.want-l.n,7)do
if am.waiting()>0 or q.story and q.story.pend and not q.story.off then
df=d(-5081);break
end
local Y,cz,S,ab=q.day,b.ill,b.job,b.home
if l.want>1 then
local g=a.Plan.get()
if g.auto and cz then
local i=T.by.doctor
if cz.sev==2 or b.army or b.jail or q.way or T.can(i)or b.cash-T.costOf(i,E.town(),T.place(i))<g.floor or not T.run(i)or b.ill then
df=d(-5082);break
end
l.visits=(l.visits or 0)+1
if am.waiting()>0 or b.dead then break end
end
if g.quiet then a.Plan.running=l end
end
if a.Plan.running then
local ac,b8=pcall(ak.one)a.Plan.running=nil
if not ac then error(b8)end
else ak.one()end
l.n=l.n+q.day-Y
df=b.dead and''or q.day==Y and d(-5083)
or b.ill and(not cz and(l.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and l.want>1)and d(-5084)or S and not b.job and d(-5085)or ab and not b.home and d(-5086)
or b.food<=0 and d(-5087)or p3 or aB.stop~=''and aB.stop or(l.want>1 and a.Plan.stop(b))or nil
if not df and not E.works(b)and b.cash<20*Q and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
df=d(-5088)
end
if df or am.waiting()>0 or b.army or q.way then break end
end
aB.stop=nil
if df or l.n>=l.want or am.waiting()>0 or b.army or q.way then return hs(l,df)end
l.paid=dI
r.rem,r.report=l.want-l.n,nil
if not a.save()then return end
local function jA()if s.busyGo~=jA then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local ac,b8=a.Log.call('plan',nH,q,l)if not ac then a.err=b8;a.note(tostring(b8))end
if not s.busy and not b.dead then a.Story.tick();am.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5089)..' '..l.n,jA
if ctx.after then
local ac,x,b8=pcall(ctx.after,ctx,30,jA)if ac and x~=false and not b8 then return end
end
jA()end
function ak.live(k,jA)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or k<=0 then return end
dI,p3,a.Body.stop=0,nil,nil
local r=bL()
local l=jA and(r.pending or r.report)if l and l.want-l.n==k and l.day+l.n==q.day then
dI=l.paid or 0
l.inflow=(l.inflow or 0)+(l.pauseinflow or 0)l.outflow=(l.outflow or 0)+(l.pauseoutflow or 0)l.pauseinflow,l.pauseoutflow=nil,nil
else
l={stress=b.stress or 0,want=L(28,k),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=l,nil
nH(q,l)end
local function mY(t,h,m,hK)local r=bL()local bl=(hK-12)//3
for j=1,3 do
s.btn(h+(j-1)*(bl+6),m,bl,42,j==1 and d(-5090)or j==2 and d(-5091)or d(-5092),function()r.tempo=j end,nil,r.tempo==j)
end
end
as.week_plan=function()local q,b,c,r=a.st,a.st.hero,E.town(),bL()local S,ab=b.job,b.home
local y=a.Funds.forecast()local e={{'h',d(-5058)},{'b',d(-5093),s.link('budget'),a.Funds.signed(y.net)},
{'s',a.F(d(-5094),ap(y.pay),ap(y.rent),ap(y.food))},{'s',a.F(d(-5095),y.shifts)}}
if y.living>0 then e[#e+1]={'b',d(-5096),s.link('living'),ap(y.living)}end
if y.short then e[#e+1]={'s',d(-5097)}end
if S then
e[#e+1]={'img',50,mY}
e[#e+1]={'s',r.tempo==1 and d(-5098)or r.tempo==3 and d(-5099)or d(-5100)}local kL=ab and ab.town==c.id and 100 or a.winter()and 40 or 60
local al=E.tire(45,S.tier==1)+(r.tempo==3 and 8 or 0)e[#e+1]={'s',a.F(d(-5101),al,kL)}else e[#e+1]={'g',{d(-5102),s.link('work')},{d(-4950),s.link('gigs')}}end
a.Plan.rows(e)if r.rem>0 then e[#e+1]={'b',d(-5103)..r.rem,function()ak.live(r.rem,true)end}end
e[#e+1]={'g',{d(-5104),function()ak.live(7)end},{d(-5105),function()ak.live(28)end}}
if r.report then e[#e+1]={'b',d(-5106),s.link('week_report')}end
return e
end
as.week_report=function()local b,r=a.st.hero,bL()local l=r.report
local e={{'h',l and ag(d(-5107),l.n)or d(-5108)}}if l then
if l.stop and l.stop~=''then e[#e+1]={'note',l.ru==a.ru and l.stop or d(-5109)}end
e[#e+1]={'b',d(-5110),s.link('budget'),a.Funds.signed(l.diff)}e[#e+1]={'s',a.F(d(-5111),l.done,ap(l.paid),l.tasks)}
if l.inflow or l.outflow then e[#e+1]={'s',ag(d(-5112),ap(l.inflow or 0),ap(l.outflow or 0))}end
if l.visits or l.minor then e[#e+1]={'s',ag(d(-5113),l.visits or 0,l.minor or 0)}end
if l.press then e[#e+1]={'s',d(-301)..' '..(l.stress or 0)..' → '..l.press}end
if l.skill>l.sk then e[#e+1]={'s',d(-2560)..(l.skill-l.sk)}end
local function bK(aT,by,cf)e[#e+1]={'bar',aT..(by~=cf and(by>cf and' +'or' ')..by-cf or''),by}end
bK(d(-457),l.after[1],l.hl);bK(d(-4271),l.after[2],l.en)bK(d(-4273),l.after[3],l.fd);bK(d(-5114),l.after[4],l.md)if b.ill then
e[#e+1]={'t',d(-5115)}
e[#e+1]={'b',d(-4447),s.link('clinic')}elseif not E.works(b)then e[#e+1]={'b',d(-919),s.link('work')}elseif b.food<35 then e[#e+1]={'b',d(-455),function()s.go('cat','food')end}end
if r.rem>0 then e[#e+1]={'b',d(-5116)..r.rem,function()ak.live(r.rem,true)end}end
end
e[#e+1]={'b',d(-5117),function()s.back()end}return e
end
a.on('week',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local r,Y,S=bL(),q.day,b.job
local l,c
if S then
c=q.towns[S.town]l=iO(c,S.plot)if(S.wn or 0)>=3 then
local k=(S.wks or 0)+1
S.wks=k
if k%4==0 then b.hasRec=true end
if k==4 and b.town==c.id then
local aw=_.chance(c,S.plot,100)if aw then aw.rel=aw.rel+10;a.news({'1F+','1F+'},c.id,_.full(aw))end
end
if k%96==0 and b.stats then
local f=l and(l[2]==3 and 1 or l[2]==2 and 2 or 4)or 2
if b.stats[f]<6 then b.stats[f]=b.stats[f]+1 end
end
end
S.wn=0
end
if b.jail or b.army then return end
for f=#r.log,1,-1 do
local u=r.log[f]if Y>=u.d and am.waiting()==0 and(u.s==3 or S)then table.remove(r.log,f);am.push('wk2',{id=u.s==3 and'ht'or'hcl',kd=u.k});break end
end
if S and b.town==c.id and not r.trip and not r.run and not b.ill then
local uN=S.wks or 0
if Y>=r.tn and uN>=3 and not b.mayor and l and l[4]~=''and(S.tier>=2 or a.rnd(4)==1)then
local j4,R={},{}for f in l[4]:gmatch('%a+')do j4[#j4+1]=f end
for C,bs in ipairs(J.roadsOf(c.id))do
local p=q.towns[bs[1]==c.id and bs[2]or bs[1]]if J.natOf(p)==J.natOf(c)and w.has(p,'bed')then R[#R+1]=p.id end
end
if R[1]then
local eb=j4[a.rnd(#j4)]r.tn=Y+75+a.rnd(60)if am.push('wk3',{id='tof',c=R[a.rnd(#R)],kd=eb,n=aH:get(eb)[3]+a.rnd(3),m=40+E.pay(c,S.tier,S.plot)*6//100})then return end
end
end
if Y>=r.tw and am.waiting()==0 and uN>=2 and a.rnd(3)==1 then
local f=a.Self.choose({1,2,3,4},'wj')if f~=r.tl and am.push('wk3',{id='j'..f,f=a.rnd(2)==1})then r.tl,r.tw=f,Y+(q.detail==1 and 140 or q.detail==3 and 40 or 70)+a.rnd(30)end
elseif l and Y>=r.hn and Y-r.hl>=7 and uN>=1 and am.waiting()==0 and rD:get(l[3])[2]then
if am.push('wk2',{id='hc',kd=l[3]})then r.hn=Y+(28+a.rnd(21))*L(3,1+r.hk//15)end
end
end
if not S and b.cash<6*Q and b.health>15 then
local k=bR({b.town,'biz'},E.pay(E.town(),1)*(30+E.q(1)*2)//100,'wages')b.energy=N(10,b.energy-12)
if k>0 and Y>=(r.poor or 0)then
r.poor=Y+28
a.news({'1F-','1F-'},b.town,ap(k))end
end
end)a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local Y=q.day
if Y%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,l=r.trip,r.run
if o then
rc(o)if not o.on then
if Y>o.s+3 then r.trip=nil end
elseif b.town==o.c and Y-1<=o.e then
bR(dD()or'world',o.m,'trip')if Y%7~=0 then
local S=b.job
if S then
S.due,S.wn=S.due+P.shiftPay(b,S),(S.wn or 0)+1
b.workDay=Y-1
a.Career.shift(b,q.towns[S.town],Y-1)end
if o.d~=Y-1 then o.p=o.p+1 end
end
if Y==o.e then p3=d(-5120)end
elseif Y>o.e+4 then
r.trip=nil
a.news({'1G1','1G1'},0)end
end
if l then
if b.town~=l.to or Y>l.day+5 then r.run=nil else bR(dD()or'world',40,'trip')end
end
end)local fX=s.dealsMore
fX[#fX+1]={{'1DM','1DM'},'gigs'}fX[#fX+1]={{'1F2','1F2'},'week_plan'}fX[#fX+1]={{'1Dp','1Dp'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}
end

end}
