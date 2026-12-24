return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local sZ={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function DV(i,e)return tostring(i)<tostring(e)end
local function cB(y,F,jb)if#F>=192 then
jb[#jb+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local l6=type(y)
if l6=='number'then F[#F+1]=string.format('%d',y)elseif l6=='boolean'then F[#F+1]=y and'T'or'F'elseif l6=='string'then F[#F+1]='"'..y:gsub('[\\"\n]',sZ)..'"'elseif l6=='table'then
F[#F+1]='{'local k=0
while y[k+1]~=nil do k=k+1 end
for j=1,k do cB(y[j],F,jb);F[#F+1]=','end
local e3
for f in pairs(y)do if not(math.type(f)=='integer'and f>=1 and f<=k)then e3=e3 or{};e3[#e3+1]=f end end
if e3 then
table.sort(e3,DV)for C,f in ipairs(e3)do
if type(f)=='string'then assert(f:match('^[%a_][%w_:]*$'),'invalid save key: '..f)
else assert(math.type(f)=='integer','invalid save index')end
F[#F+1]=type(f)=='number'and'['..f..']='or f..'='cB(y[f],F,jb);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..l6)end
end
function a.dump(y)a.room()local F,jb={},{}
cB(y,F,jb)local dE=table.concat(F)if#jb==0 then return dE end
jb[#jb+1]=dE
return table.concat(jb)end
local function dA(n,j)local o=n:sub(j,j)if o=='{'then
local b,k={},0
j=j+1
while true do
o=n:sub(j,j)if o=='}'then return b,j+1 end
local I
if o=='['then
local B=n:find(']',j,true)assert(n:sub(B+1,B+1)=='=');I=assert(math.tointeger(n:sub(j+1,B-1)));j=B+2
else
local i,e=n:find('^[%a_][%w_:]*=',j)if i then I=n:sub(i,e-1);j=e+1
elseif o=='e'and n:sub(j,j+4)=='ec_-='then
I,j='ec_-',j+5
end
end
local y
y,j=dA(n,j)if I then b[I]=y else k=k+1;b[k]=y end
if n:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local B=j+1
while true do
local p=n:find('["\\]',B)if n:sub(p,p)=='"'then
local fi=n:sub(j+1,p-1)if fi:find('\\',1,true)then fi=fi:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fi,p+1
end
B=p+2
end
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=n:find('^-?%d+',j)return assert(math.tointeger(n:sub(i,e))),e+1
end
end
function a.parse(n,aW,at)local b,j=dA(n,aW or 1)assert(j==(at or#n)+1,'trailing save data')
return b
end
local kw,mi,nH='sim.txt','simb.txt','simhead.txt'local oK,jU,hw zZz.hw0=hw;zZz.oK1=oK;zZz.jU2=jU;
local function jB(ah)a.room()local aa,n,bH=pcall(ctx.storage.read,ctx.storage,ah)if not aa and a.short(n)or aa and n==nil and bH=='out_of_memory'then
a.relief()
aa,n=pcall(ctx.storage.read,ctx.storage,ah)end
if aa and type(n)=='string'then return n end
end
function a.writeFile(ah,hW)if not hW then return false end
local aa,fE,bH=pcall(ctx.storage.write,ctx.storage,ah,hW)return aa and fE~=false and not(fE==nil and bH)and jB(ah)==hW
end
local function su(n,k,aW,at)local y,j=k,aW or 1
at=at or#n
while j+15<=at do
local i,e,o,v=string.unpack('<i4i4i4i4',n,j)y=((((y*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for B=j,at do y=(y*33+n:byte(B))&0xffffffff end
return(y~(y>>16))&0x7fffffff
end
local m2=zCc(5456);
local sA=zCc(5633);
local sH=zCc(6696);
local lK zZz.lK3=lK;
local function yo()return a.st and a.st.day*1440+a.st.min end
local uM=zCc(6697);
a.saved=zCc(5634);
local function uP()local c=a.st.hero
zZz.hw0={name=c.name,n=c.n,s=c.s,sex=c.sex,age=a.Hero.age(),year=a.year()}
local hW=a.dump(zZz.hw0)if jB(nH)~=hW and not a.writeFile(nH,hW)then
pcall(ctx.storage.remove,ctx.storage,nH)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5453);
function a.prepareSave()if zZz.jU2 or not(ctx and ctx.storage)then return end
local i,x,e,t=sA()if m2(i)then
e=nil
local aa,q=uM(i)if not aa and a.short(q)then
local sU,K=i:match('()\n!(%d+)\n#%d+$')aa=K and su(i,m2(i),3,sU-1)==tonumber(K)if not aa then error(q,0)end
end
zZz.jU2=aa and q and x or t
elseif e then zZz.jU2=t end
end
local function wI(fi)a.prepareSave()local j3=zZz.jU2==mi and kw or mi
local k=zZz.oK1+1
local hW='S1'..fi..'\n!'..su(fi,k)..'\n#'..k
if not a.writeFile(j3,hW)then return false end
zZz.oK1,zZz.jU2=k,j3
return true
end
local function zo()
a.st.build=a.ver
local fi=a.dump(a.st)a.collect()return wI(fi)end
local w8=zCc(6698);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local aa,fE=pcall(a.fire,'beforeSave')if aa then aa,fE=pcall(zo)end
if not aa and a.short(fE)or aa and not fE and a.POOL<2500 then a.relief();aa,fE=pcall(zo)end
if not aa or not fE then return w8(fE)end
a.saveError,zZz.lK3=nil,yo()uP()a.fire('saved')if a.Log then a.Log.keep()end
return true
end
a.readFile=zCc(3338);
a.keepFile=zCc(5404);
local xJ=zCc(6699);
a.restore=zCc(6700);
a.load=zCc(6701);
a.forget=zCc(6702);

Sim.coldEnv[3358]=function()return a,jB end
Sim.coldEnv[5406]=function()return a,jB,nH,zZz end
Sim.coldEnv[5662]=function()return jB,kw,m2,mi,sA,zZz end
Sim.coldEnv[6686]=function()return a,jB,kw,m2,mi,nH,sA,sH,su,uM,uP,w8,wI,xJ,yo,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as=s.screens
local L,N,V=math.min,math.max,a.clamp
local eP={}a.Things=eP
local hq={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local jL=a.data(683,79,79,nil)local BG=a.data(762,11,11,nil)local gw=a.data(773,18,18,nil)local mo=a.data(791,20,20,nil)local vj={{'077','077'},{'0Br','0Br'},{'0EM','0EM'},{'0za','0za'},{'0zb','0zb'},{'0zc','0zc'},{'0zd','0zd'},{'0ze','0ze'}}local vU={'0zf','0zf'}
local Bc={[0]=0,8,18,40,65}local er=#hq
local mG=1 zZz.mG0=mG;
local function cU()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function i7()local c=a.st.hero;local e=c.things;if not e then e={};c.things=e end;return e end
local function az(j)return a.T(mo:get(j))end
local function hy(z)local v,o,n,m,H,g,fp,P,k,x=hq[z]:match('(%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+)')return tonumber(v),tonumber(o),tonumber(n),tonumber(m),tonumber(H),tonumber(g),tonumber(fp),tonumber(P),tonumber(k),x
end
local function kP(z,x)return hq[z]:find(x,-9)~=nil end
local function ko(z)return hq[z]and hq[z]:match('o(%w)')end
local function ah(z)return a.T(jL:get(z)[1])end
local function jc(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aQ(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function hm(z)local e,t,n=i7(),cU(),ko(z)if not n or aQ(z)<=0 or t.off[z]then return false end
for f in pairs(e)do if f<z and aQ(f)>0 and not t.off[f]and ko(f)==n then return false end end
return true
end
local fA=zCc(3126);
local mD=zCc(3127);
local eK=zCc(3128);
local fO=zCc(6703);
local bR=zCc(6704);
local d3=zCc(6705);
local function iI(b)local ac=a.st.hero.home;return ac~=nil and ac.town==b.id end
local function be(bB,i)a.news(bB,0,i)end
local lh
local function j6(b)local q=a.st
if lh and lh.t==b.id and lh.day==q.day and lh.seed==q.seed then return lh end
local bE=w.pop(b)local C,m=J.xy(b.cells[1])local f9=w.count(b,'factory')+w.count(b,'plant')+w.count(b,'workshop')>0
lh={t=b.id,day=q.day,seed=q.seed,cls=bE<150 and 1 or bE<1500 and 2 or 3,food=w.has(b,'food'),goods=w.has(b,'goods'),med=w.has(b,'medicine')or w.has(b,'heal1'),z=L(3,m*3//J.h+1),sea=w.count(b,'fishery')+w.count(b,'port')>0,made=f9,mart=w.count(b,'market')>0 or w.has(b,'ads'),pay=w.wage(b,100)}
return lh
end
local function gj()return a.year()*12+a.month()end
local function yc(b,z,ag)return ag.made and kP(z,'M')and a.hash(b.id,z,7)%3==0 end
local gQ=zCc(5383);
local function bi(b,z)local ag,t=j6(b),cU()
local p=ag.q
if not p then
p={}local dl=gj()for f=1,er do p[f]=gQ(b,f,ag,dl)end
ag.q=p
end
return p[z]-(t.b[b.id*100+z]or 0)end
local cQ=zCc(5384);
local qH=zCc(5385);
local ct=zCc(5386);
local function ck(z)
if z==1 then return a.st.hero.stock>=2 end
local bJ=hq[z]:match('b(%d)')if bJ then return cU().bag==tonumber(bJ)end
return aQ(z)>0
end
local nU=zCc(5393);
local FO=zCc(5394);
local ff=zCc(5387);
local Aq=zCc(6706);
local Ct=zCc(6707);
function eP.fx(an,b)a.Self.apply(an,{why='ill',town=b,unit=1,to='biz',pay='goods'})end
local hK=zCc(6708);
local C5=zCc(6709);
function eP.pack(bJ)cU().bag=N(cU().bag,bJ)end
function eP.has(z)return aQ(z)>0 end
eP.worn,eP.give,eP.take,eP.name=hm,bR,d3,ah
eP.bonus=zCc(5905);
function eP.mech()return cU().mech end
a.on('week',zCc(2326))a.on('night',function(cM)
local q=a.st
local c=q.hero
if not c or c.dead then return end
if cM=='street'and aQ(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cz=c.ill
if cz and cz.days==0 and cz.sev==1 and a.winter()and(hm(17)or aQ(29)>0 or aQ(76)>0)and a.rnd(100)<=40 then
c.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=vU[1],vU[2]end
end
end)local F1=T.by.shift.run
T.by.shift.run=zCc(6710)
local Cb=T.by.apply.run
T.by.apply.run=zCc(5906)
local p2=zCc(6711);
local lf=zCc(6712);
function eP.worth()local k,o=0,0;for C,y in ipairs(cU().cars)do k,o=k+lf(y),o+1 end return k,o end
local function FZ()return cU().mech>=20 end
local fk=zCc(6713);
local ft=zCc(6714);
local lT=zCc(6715);
local gK zZz.gK1=gK;
local tY=zCc(3373);
local Cs=zCc(6716);
local FR=zCc(6717);
local hi=zCc(6718);
local FN=zCc(6719);
eP.unable=zCc(6720);
eP.ride=zCc(6721);
local vT={cond='c',fuel='fuel',town='t'}eP.vehicle=zCc(5675);
local Fx=zCc(6722);
eP.fixCost=zCc(6723);
local tg=T.by.go.run
T.by.go.run=zCc(6724)
am.def('th_break',{t={'0+H','0+H'},x=zCc(6725),o={{zCc(6726),
zCc(6727),can=zCc(6728)},
{function(i)return a.F(d(-3992),a.money(i.p))end,zCc(6729),can=zCc(6730)},{{'0+R','0+R'},function()
lT(150)return d(-3996)
end}}})local cn=zCc(5395);
local function jz(m,c)s.round(8,m,464,c,10)end
local oH=zCc(3374);
local function k9(h,m,n,r)s.text(h,m,n,s.width(n,16)>r and 14 or 16)end
local F0=zCc(5388);
local GO=zCc(6731);
as.shop=zCc(5389)
as.bag=zCc(3129)
as.th_store=zCc(5666)
local DP=zCc(3375);
as.cars=zCc(3376)
as.garage=zCc(3856)
s.dealsMore[#s.dealsMore+1]={{'0-P','0-P'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'0+h','0+h'},'shop',function()local ag=j6(E.town());return ag.food or ag.goods end}s.spotMore[#s.spotMore+1]=zCc(5416)
s.personMore[#s.personMore+1]=zCc(6732)

Sim.coldEnv[2335]=function()return E,J,L,N,V,a,aQ,be,cU,d3,eP,gj,hm,hy,i7,iI,j6,jL,kP end
Sim.coldEnv[3103]=function()return Bc,C5,E,a,aQ,az,cU,cn,d,eK,fA,gw,hK,hm,hq,hy,i7,iI,j6,jL,jc,jz,kP,ko,mD,s end
Sim.coldEnv[3359]=function()return BG,Cs,DP,E,FZ,J,L,N,a,az,cU,cn,d,gw,j6,jz,k9,oH,s,tY,zZz end
Sim.coldEnv[3871]=function()return E,FN,FR,Fx,J,L,a,aQ,cU,cn,d,d3,gw,hi,j6,jz,lf,p2,s,w end
Sim.coldEnv[5407]=function()return E,F0,FO,GO,N,V,a,aQ,bR,bi,cQ,cU,ck,cn,ct,d,d3,eK,eP,er,fA,fO,ff,gj,hK,hm,hq,hy,iI,j6,jL,jc,jz,k9,ko,nU,oH,qH,s,vj,w,yc,zZz end
Sim.coldEnv[5663]=function()return E,aQ,ah,bR,cU,cn,d,d3,fO,gw,hm,hq,i7,iI,mD,vT end
Sim.coldEnv[5919]=function()return Cb,E,L,a,aQ,d,eP,i7,jL end
Sim.coldEnv[6687]=function()return Aq,Ct,E,F1,J,L,N,T,V,a,aQ,af,ah,am,az,bR,be,cQ,cU,cn,ct,d,d3,eK,eP,fA,fO,fk,ft,gj,gw,hm,hq,hy,i7,iI,jL,jz,k9,kP,ko,lT,lf,mD,oH,p2,s,tg,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local as,V,ai,G,ag=s.screens,a.clamp,a.rnd,a.T,a.F
local Q=a.Story and a.Story.RATE or 40
local aB={}a.Body=aB
local function W()return a.st.hero end
local i2=a.data(811,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local eM=a.data(842,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aH=a.data(865,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local rx={'heart','tb','ulcer','tumor','sugar','back'}local jS={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local oc=0 zZz.oc0=oc;
local function aO(g,i)local n=G(g):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end)
return(n:gsub('{(%a)}',function(f)return f=='g'and a.money(zZz.oc0)or f=='m'and i and i.v and a.money(i.v)or nil end))end
local aA=zCc(2327);
local dH=E.employer
local ct=zCc(3601);
local cE=zCc(6733);
local function aD(z,ej,ah,b)b.id,b.cat,b.name=z,ej,ah
b.mins,b.cost,b.tire,b.from,b.to=b.mins or 0,b.cost or 0,b.tire or 0,0,b.to or a.DAY+1
T.list[#T.list+1]=b
T.by[z]=b
end
local ce=zCc(3602);
local c9=zCc(5190);
setmetatable(E.CAUSE,{__index=function(C,f)return eM:get('cause')[f]end})aB.kill=zCc(6734);
local mP=zCc(6735);
aB.catch=zCc(6736);
local aY=zCc(6737);
local cQ=zCc(6738);
aB.hurt=zCc(6739);
aB.maim=zCc(6740);
aB.road=zCc(6741);
local function v6()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-W().health*10//13)//100
end
local e5=zCc(3361);
aD('exam','care',{'13z','13z'},{tag='heal1',mins=120,cost=8*Q,week=true,to=720,test=function()return ct()end,
run=zCc(6742)})aD('cast','care',{'140','140'},{tag='heal1',mins=120,cost=12*Q,week=true,to=720,
test=zCc(5442),run=zCc(6743)})local A2=600
local pR=zCc(3603);
aD('calldoc','care',{'144','144'},{mins=180,week=true,to=600,cost=zCc(3604),
test=zCc(3605),run=zCc(6744)})aD('queue','care',{'14C','14C'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3606),run=zCc(6745)})aD('cure',nil,{'14F','14F'},{mins=240,week=true,to=720,test=zCc(3383),run=zCc(6746)})aD('nap','rest',{'14M','14M'},{mins=120,once=true,fx={energy=12},done={'14N','14N'}})
aD('bedday','rest',{'14O','14O'},{home=true,once=true,test=zCc(3369),run=zCc(6747)})
aD('guest','food',{'14R','14R'},{mins=120,need={regard=-2,why={'14S','14S'}},test=zCc(3384),run=zCc(6748)})do
local i=T.by.doctor
local oT=i.test
i.test=function(c,...)return oT(c,...)or ct()end
end
local hb=zCc(2328);
local an=zCc(2329);
local function Cv(D,i)local x=D[2]if D.need and not w.has(E.town(),D.need)then return d(-461)end
local o=x.bet and i.v or x.cash and x.cash<0 and not D.soft and a.px(-x.cash*Q)if o and W().cash<o then return ag(d(-256),a.money(o))end
end
local dm=zCc(2330);
local pg={__index=function(v,f)local g=i2:get(v.id)if f=='t'then return g.t
elseif f=='x'then return function(i)return aO(g.x,i)end
elseif f=='o'then
local F={}for j,D in ipairs(g.o or i2:get('te_o').o)do
F[j]={function(i)return aO(D[1],i)end,function(i)return dm(D,i)end,can=function(i)return Cv(D,i)end}end
return F
end
end}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do am.def(z,setmetatable({id=z},pg))end
for C,f in ipairs(jS)do am.def('te_'..f,setmetatable({id='te_'..f},pg))end
function aB.temper()local c=W()c.tm=c.tm or{c={},have={},no={}}return c.tm
end
function aB.lived(f,k)local o=aB.temper().c;o[f]=(o[f]or 0)+(k or 1)end
aB.has=zCc(6749);
aB.give=zCc(6750);
local BR={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aB.points=zCc(6751);
aB.odds=zCc(4944);
aB.try=zCc(4945);
local function bw(c)return c.fame and c.fame[c.town]or 0 end
local bV=zCc(2331);
local FA=zCc(5378);
local Gr=zCc(2332);
local xx=zCc(4102);
local zk=zCc(4899);
local function I(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function l9(y,i)if type(y)=='function'then return y(i)end return G(y)end
local vy={'14X','14X'}local An=zCc(4900);
local ur=as.scene
as.scene=zCc(4901)
local Fj=am.push
function am.push(z,i)local q=a.st
local aP,v=q and q.habit,am.defs[z]local u=aP and not aP.off and v and q.hero and not q.hero.dead and not aB.busy and aP.on[I(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aU=D and l9(D[1],i)or''local o2,e9=aU:match('%$(%d+)%.?(%d*)')local K=o2 and tonumber(o2)*100+(tonumber(e9)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and K*4<=q.hero.cash then
aB.busy=true
local F=D and D[2]and D[2](i)aB.busy=nil
if F~=false then
a.news({'14Z','14Z'},0,type(v.t)=='table'and v.t or{'14a','14a'},D and type(D[1])=='table'and D[1]or{'14b','14b'})return true
end
end
end
return Fj(z,i)end
as.habits=zCc(4103)
aB.craftName=zCc(5892);
local function sB(f)return a.Work.craftId(f)end
aB.jobCraft=sB
function aB.craft(z)local o=W().crafts;return(o and o[z]or 0)//100 end
function aB.craftBonus(f,aI)local z=sB(f)return aI*aB.craft(z)*((z>=11 and z<=16 or z==22)and 40 or 25)//10000
end
local gm=zCc(6752);
aB.gain=zCc(6753);
do
local i=T.by.shift
local qV=i.run
i.run=function(c,b,j,h)local bk,f=dH(c)local S,DC=c.job,c.hurt.work or 0
local au=qV(c,b,j,h)if c.dead or c.job~=S then return au end
local z=sB(f)local ci=aB.craft(z)aB.gain(z,math.max(10,40-ci//3+E.q(3)*4)//(c.mood<30 and 2 or 1))if(c.hurt.work or 0)>DC then
if ai(100)<=1 then
aB.kill('work',{'14h','14h'})return au
end
local K=math.min(E.pay(b,S.tier,S.plot),b[bk[2]])if K>0 then a.pay(bk,'hero',K,'wages')end
au=aB.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ag(d(-4396),a.money(K))if ai(100)<=(S.tier==1 and 7 or 4)then
local M=c.inj and c.inj.k
au=aB.maim(M=='burn'and'eye'or M=='leg'and'leg'or'arm',{'14j','14j'})end
end
return au
end
local dk=T.by.go
local tg=dk.run
dk.run=function(c,...)local A=a.st.min
local au=tg(c,...)local fw=aB.road(a.st.min-A)return fw and fw~=''and au..' '..fw or au
end
end
as.crafts=zCc(3617)
local pd,li={8,12,18,14,20},{18*Q,42*Q,95*Q,46*Q,85*Q}local gK=zCc(5650);
local x1=zCc(6754);
aD('enrol',nil,{'14p','14p'},{mins=60,test=zCc(5651),run=zCc(6755)})aD('seminar','study',{'14u','14u'},{tag='study3',mins=180,cost=35*Q,tire=16,once=true,week=true,
test=zCc(5443),run=zCc(6756)})
for ci=1,3 do
local i=T.by['study'..ci]i.name,i.mins,i.cost,i.tire,i.from,i.week={'14x','14x'},120,0,16,0,nil
i.test=function(c)local o=c.course
if not o or o.lv~=ci then return d(-4412)end
if o.town~=c.town then return d(-4413)end
end
i.run=x1
end
as.study=zCc(5652)
aB.near=zCc(3607);
do
local ej=as.cat
as.cat=function(o)if o=='study'then return as.study()elseif o=='care'then return as.body()end return ej(o)end
end
local vb={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local eK=zCc(3362);
aB.cover=zCc(6757);
do
local pD,qV=T.can,T.run
T.can=function(i,j,h)
if not vb[i.id]then return pD(i,j,h)end
local c=W()local k=eK()c.cash=c.cash+k
local aj,M=pD(i,j,h)c.cash=c.cash-k
return aj,M
end
T.run=function(i,j,h)if not vb[i.id]or T.can(i,j,h)then return qV(i,j,h)end
local c=W()local al
if i.id=='cure'then local u=c.ail and c.ail[h];al=u and cQ(h,u.s)or 0
else al=T.costOf(i,E.town(),T.place(i,j))or 0 end
local cn=aB.cover(al)local aa,au,M=qV(i,j,h)if aa and cn~=''then au=(au or'')..cn;a.note(au)end
return aa,au,M
end
end
local A7={'body','clinic','care'}local tn=zCc(3608);
as.clinic=zCc(3609)
as.body=zCc(3363)
as.care=zCc(3370)
as.temper=zCc(5658)
s.selfMore=s.selfMore or{}
as.self=zCc(5191)
table.insert(s.dealsMore,{{'160','160'},'self'})table.insert(s.dealsMore,{{'163','163'},'body'})function aB.clocks()local c=W()
c.bd=c.bd or{next=a.st.day+200+ai(300),seen={},care={}}return c.bd
end
local EE=E.night
function E.night(cM)local c,hM=W(),a.weekday()local o,z5=c.course,c.energy
if o and hM>=2 and hM<=4 and not c.jail and not c.army then
if cM~='ward'and(o.kind>3 or c.town==o.town and gK(E.town(),o.lv))and c.energy>=14 and not(c.ill and c.ill.sev==2)then x1(c)
else o.miss=o.miss+1 end
end
EE(cM)if c.dead then return end
local cT,Y=aB.clocks(),a.st.day
if c.inj then c.energy=math.max(0,c.energy-5*c.inj.g)end
for C,u in pairs(c.ail or{})do if u.s>=2 and not mP(u)then c.energy=math.max(0,c.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(z5<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aB.stop=aB.hurt(ai(2)==1 and'leg'or'arm',{'164','164'},'cold')end
if ai(1000000)<=a.risk(2)then return aB.kill('luck',eM:get('luck')[ai(4)])end
if c.jail or c.army or am.waiting()>0 or Y-(cT.any or-99)<4 then return end
for C,f in ipairs{1,4,3,2}do
local dT=f==1 and c.health<=35 or f==4 and c.mood<=25 or f==3 and c.food<=25 and c.stock==0 or f==2 and z5<=18
if dT and Y-(cT.care[f]or-99)>=12 and am.push('care_'..f,{})then
cT.care[f],cT.any=Y,Y
return
end
end
end
local function G9(c,f)local i,dT=E.age(),c.mood<35
if f=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-c.mood)//100
elseif f=='tb'then return(a.year()<1950 and 110 or 25)*(c.clean<20 and 16 or 10)//10*(c.home and 1 or 3)*(a.BodyParts.get(c,'lungs')+1)*(c.food<35 and 16 or 10)//10
elseif f=='ulcer'then return 30*(dT and 5 or 2)//2*(c.food<40 and 2 or 1)elseif f=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif f=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(c.job and c.job.tier==1 and 250 or 0)end
a.on('week',zCc(2333))local u3=E.newYear
E.newYear=zCc(6758);
local ak=a.Day
local ez=ak.one
function ak.one()if not aB.stop and am.waiting()==0 then ez()end end

Sim.coldEnv[2336]=function()return E,FA,G,G9,Gr,Q,V,W,a,aA,aB,aH,aO,ai,am,an,bV,bw,cE,ct,dH,eM,hb,jS,mP,rx,s,v6,w,zZz end
Sim.coldEnv[3360]=function()return E,G,T,W,a,aY,ag,c9,cQ,ce,ct,d,dH,e5,eM,mP,rx,s,tn,v6,w end
Sim.coldEnv[3616]=function()return A2,A7,E,G,J,T,W,a,aB,ag,ce,ct,d,eM,gm,pR,s,tn,w end
Sim.coldEnv[4128]=function()return a,am,d,l9,xx end
Sim.coldEnv[4896]=function()return An,E,G,I,V,W,a,aB,ai,am,bw,d,ur,vy,xx,zk end
Sim.coldEnv[5152]=function()return E,G,aB,ag,c9,d,s end
Sim.coldEnv[5408]=function()return aH,ai,ct,d,jS end
Sim.coldEnv[5664]=function()return E,G,Q,W,a,aA,aB,aH,af,ag,c9,ce,d,dH,eM,gK,jS,li,pd,s,w end
Sim.coldEnv[5920]=function()return G,eM end
Sim.coldEnv[6688]=function()return BR,E,G,Q,V,W,a,aA,aB,aH,aY,ag,ai,cE,cQ,d,dH,eM,gK,li,pR,pd,u3,w end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,T,s,_,am=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,V,N,L,ag,G,aq=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local Q=40
local O={}a.Work=O
local cD,dM,qa,b5=nil,0,nil,1 zZz.cD0=cD;zZz.dM1=dM;zZz.qa2=qa;zZz.b53=b5;
local rX=a.data(881,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function O.craftId(f)local l=f and rX:get(f.id)return l and l[1]or 10
end
local vc=a.data(918,8,8,nil)
local rI=a.data(926,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local vo=a.data(942,16,16,nil)local vn={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aH=a.data(958,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local rw=a.data(963,21,21,nil)local ix=a.data(984,0,29,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|r1:0E|r2:0F|r3:0G|r4:0H|r5:0I|r6:0J|r7:0K|r8:0L|tof:0M|te1:0N|te2:0O|te3:0P|te4:0Q|hc:0R|ht:0S|hcl:0T")local function bM()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local r0=zCc(5893);
function O.resetTab()zZz.b53=1 end
local function iS(b,bn)local f=w.at(b,bn);return f and rX:get(f.id),f end
local A8={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}function O.payPct(b,bn,bJ)local l,f=iS(b,bn)if not f then return 100 end
local k=100+(A8[f.id]or 0)+(l and l[2]==3 and 5 or 0)local P=l and l[5+bJ]return k+(P and l.rate and l.rate[bJ*10+bn%#P+1]or 0)
end
O.title=zCc(5894);
O.postName=zCc(5895);
local gA=zCc(5896);
local dH=E.boss
local bR=zCc(3902);
local function yO(c,bJ)return V((c.skill-af.tier[bJ].skill)//3,0,25)end
local jI=zCc(3614);
O.shiftPay=zCc(6759);
O.weekPay=jI
O.week=bM
local mX=zCc(3903);
local bw=zCc(6760);
local iD=zCc(5907);
local an=zCc(6761);
local ft=zCc(3904);
local BL='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fk=zCc(3905);
O.caught=zCc(6762);
local q0=zCc(3906);
local cZ=zCc(6763);
local zK
local function gk(j)return{function(i)return cZ(G(ix:get(i.id).o[j][1]),i)end,function(i)local D=ix:get(i.id).o[j]local c=a.st.hero
local u,au,yT=D[2],D[3],''if D.need and c.cash<D.need*Q then a.note(ag(d(-256),aq(D.need*Q)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,au=D.bad,D.bt end
if D.act then yT=zK(D.act,i)end
local n=u and an(u)or''au=yT..(au and cZ(G(au),i)or'')return au..(n~=''and(au~=''and'\n'or'')..n or'')end}
end
local iu={gk(1),gk(2),gk(3)}for k=1,3 do
local D={}for j=1,k do D[j]=iu[j]end
am.def('wk'..k,{t=zCc(6913),x=function(i)return cZ(G(ix:get(i.id).x),i)end,o=D})end
local zy=T.by.shift
local ER=zy.run
zy.run=zCc(6914)
local t_=E.unfit
function E.unfit(bJ,b,bn)local aj=t_(bJ,b,bn)local l=b and bn and iS(b,bn)local h=l and l[5]if not aj and bJ==2 and(h=='lorry'or h=='bus'or h=='train')then
aj=a.BodyParts.able(a.st.hero,h=='train'and'see'or'drive')
if aj then return aj end
end
if aj or bJ<3 then return aj end
local bL=bJ==4 and 208 or 40
local zu=a.st.hero.shifts//6+N(0,E.age()-22)*26
if zu<bL then return ag(d(-4927),bL-zu)end
end
local dP=T.by.apply
local qx,EM=dP.test,dP.run
dP.test=zCc(5897)
dP.run=zCc(5908)
local y4=T.by.raise
local EQ=y4.run
y4.run=zCc(6915)
local EP=E.night
function E.night(cM)local q,c=a.st,a.st.hero
local S,r=c.job,q.wk
local cj=S and S.due or 0
if S and((S.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then c.did.shift=q.day end
EP(cM)if cj>0 and q.day%7==6 then zZz.dM1=zZz.dM1+cj end
end
local xz=zCc(6916);
O.hard=zCc(6917);
local tY=zCc(3899);
local xs=zCc(3896);
local bI=zCc(3900);
local xr=zCc(3907);
as.gigs=zCc(3901)
local hD=zCc(6918);
local rh=zCc(6919);
local Ag=zCc(6920);
zK=zCc(6921)
local xu=zCc(6922);
local GI=zCc(6923);
local GH=zCc(6924);
as.mission=zCc(4614)
local nJ={lorry=3,bus=2,train=1}O.mode=zCc(4894);
local FI=zCc(6925);
local uq=zCc(6926);
local sC=zCc(6927);
local zl=zCc(6928);
local j_=zCc(6929);
as.run=zCc(4895)
local u9={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local FL=zCc(5911);
as.work_done=zCc(5912)
local eF=zCc(5898);
local iq=zCc(5899);
local x_=zCc(5900);
as.work=zCc(5901)
local qw=s.go
function s.go(ah,cw)
local q=a.st
local c=q and q.hero
local S=c and c.job
if ah=='trip'and S and type(cw)=='number'and S.town==c.town and cw~=c.town and(S.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not c.dead then ah='job_leave'end
return qw(ah,cw)
end
as.job_leave=zCc(4400)
local ak=a.Day
local wE=zCc(3883);
a.on('load',wE)a.on('begin',function()wE()a.st.wk=nil
end)local function hu(l,dg)local c,r=a.st.hero,bM()if c.dead then a.forget();s.home('dead');return end
r.rem=l.want-l.n
l.stop,l.paid,l.ru=dg,zZz.dM1,a.ru
l.balance,l.diff=c.cash,c.cash+c.bank-l.cash
l.done,l.skill,l.after=c.shifts-l.sh,c.skill,{c.health,c.energy,c.food,c.mood}l.tasks=(a.Plan.get().count or 0)-l.tasks0
l.press=c.stress or 0
r.pending=nil
if l.want>1 then
local i=c.reviews or{}c.reviews=i
if i[1]and i[1][1]==l.day then table.remove(i,1)end
table.insert(i,1,{l.day,l.n,l.diff,c.health-l.hl,c.mood-l.md,c.skill-l.sk,l.press-(l.stress or 0)})i[7]=nil
end
r.report=l
a.save()if l.want==1 then
if not a.saveError then a.note((dg and dg..' 'or'')..a.dateText()..' · '..a.Funds.signed(l.diff)
..(l.done>0 and d(-5081)or''))end
elseif s.stack[#s.stack][1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function nP(q,l)if q~=a.st then return end
local c,r,aB=q.hero,bM(),a.Body
local dg
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000)end
for C=1,L(l.want-l.n,7)do
if am.waiting()>0 or q.story and q.story.pend and not q.story.off then
dg=d(-5082);break
end
local Y,cz,S,ac=q.day,c.ill,c.job,c.home
if l.want>1 then
local g=a.Plan.get()
if g.auto and cz then
local i=T.by.doctor
if cz.sev==2 or c.army or c.jail or q.way or T.can(i)or c.cash-T.costOf(i,E.town(),T.place(i))<g.floor or not T.run(i)or c.ill then
dg=d(-5083);break
end
l.visits=(l.visits or 0)+1
if am.waiting()>0 or c.dead then break end
end
if g.quiet then a.Plan.running=l end
end
if a.Plan.running then
local aa,bH=pcall(ak.one)a.Plan.running=nil
if not aa then error(bH)end
else ak.one()end
l.n=l.n+q.day-Y
dg=c.dead and''or q.day==Y and d(-5084)
or c.ill and(not cz and(l.want==1 or not a.Plan.get().auto)or c.ill.sev==2 and l.want>1)and d(-5085)or S and not c.job and d(-5086)or ac and not c.home and d(-5087)
or c.food<=0 and d(-5088)or zZz.qa2 or aB.stop~=''and aB.stop or(l.want>1 and a.Plan.stop(c))or nil
if not dg and not E.works(c)and c.cash<20*Q and q.day>=(r.pd or 0)and not(c.jail or c.army)then
r.pd=q.day+14
dg=d(-5089)
end
if dg or am.waiting()>0 or c.army or q.way then break end
end
aB.stop=nil
if dg or l.n>=l.want or am.waiting()>0 or c.army or q.way then return hu(l,dg)end
l.paid=zZz.dM1
r.rem,r.report=l.want-l.n,nil
if not a.save()then return end
local function jC()if s.busyGo~=jC then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local aa,bH=a.Log.call('plan',nP,q,l)if not aa then a.err=bH;a.note(tostring(bH))end
if not s.busy and not c.dead then a.Story.tick();am.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5090)..' '..l.n,jC
if ctx.after then
local aa,y,bH=pcall(ctx.after,ctx,30,jC)if aa and y~=false and not bH then return end
end
jC()end
function ak.live(k,jC)local q,c=a.st,a.st.hero
if not c or c.dead or s.busy or k<=0 then return end
zZz.dM1,zZz.qa2,a.Body.stop=0,nil,nil
local r=bM()
local l=jC and(r.pending or r.report)if l and l.want-l.n==k and l.day+l.n==q.day then
zZz.dM1=l.paid or 0
l.inflow=(l.inflow or 0)+(l.pauseinflow or 0)l.outflow=(l.outflow or 0)+(l.pauseoutflow or 0)l.pauseinflow,l.pauseoutflow=nil,nil
else
l={stress=c.stress or 0,want=L(28,k),n=0,cash=c.cash+c.bank,hl=c.health,en=c.energy,fd=c.food,
md=c.mood,sk=c.skill,sh=c.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=l,nil
nP(q,l)end
local m5=zCc(6930);
as.week_plan=zCc(5684)
as.week_report=zCc(5686)
a.on('week',zCc(2334))a.on('night',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local Y=q.day
if Y%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,l=r.trip,r.run
if o then
rh(o)if not o.on then
if Y>o.s+3 then r.trip=nil end
elseif c.town==o.c and Y-1<=o.e then
bR(dH()or'world',o.m,'trip')if Y%7~=0 then
local S=c.job
if S then
S.due,S.wn=S.due+O.shiftPay(c,S),(S.wn or 0)+1
c.workDay=Y-1
a.Career.shift(c,q.towns[S.town],Y-1)end
if o.d~=Y-1 then o.p=o.p+1 end
end
if Y==o.e then zZz.qa2=d(-5121)end
elseif Y>o.e+4 then
r.trip=nil
a.news({'1G2','1G2'},0)end
end
if l then
if c.town~=l.to or Y>l.day+5 then r.run=nil else bR(dH()or'world',40,'trip')end
end
end)local f1=s.dealsMore
f1[#f1+1]={{'1DN','1DN'},'gigs'}f1[#f1+1]={{'1F3','1F3'},'week_plan'}f1[#f1+1]={{'1Dq','1Dq'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2337]=function()return E,J,L,N,Q,_,a,aH,am,aq,bM,bR,iS,rI,w end
Sim.coldEnv[3617]=function()return E,N,a,w,yO end
Sim.coldEnv[3873]=function()return BL,E,G,L,N,O,Q,T,V,a,ag,aq,bI,bM,bR,bw,d,fk,ft,gA,iD,iS,mX,q0,rI,s,tY,vn,vo,w,xr,xs,zZz end
Sim.coldEnv[4385]=function()return E,G,O,a,ag,aq,d,jI,qw,s,w end
Sim.coldEnv[4641]=function()return G,GH,GI,N,a,aH,ag,bM,cZ,d,hD,iD,rh,rw,s,w,xu end
Sim.coldEnv[4897]=function()return FI,G,N,O,Q,a,ag,aq,bM,d,dH,iS,j_,nJ,r0,s,uq,vc,w,zl end
Sim.coldEnv[5665]=function()return E,a,ag,ak,aq,bM,d,m5,s end
Sim.coldEnv[5921]=function()return E,EM,FL,G,O,T,a,af,ag,aq,bM,d,eF,gA,iD,iS,iq,jI,qx,r0,rX,s,u9,w,x_,xz,yO,zZz end
Sim.coldEnv[6689]=function()return G,Q,a,aH,ag,aq,bR,bw,d,dH,jI,mX,rI,w end
Sim.coldEnv[6945]=function()return Ag,E,EQ,ER,G,J,L,N,O,Q,T,V,_,a,aH,af,ag,am,an,aq,bM,bR,bw,d,dH,fk,ft,hD,iD,iS,ix,jI,mX,nJ,q0,rh,rw,s,sC,uq,w,xu,xz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ag,af,J,w,E,T,s,_,am=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,a6,V,aq,aA=s.screens,a.hash,a.clamp,a.money,a.pay
local L,N=math.min,math.max
local Q=40
local O={}a.Money=O
local function dl()
local n=a.st
local A=n.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};n.mon=A end
return A
end
local function W()return a.st.hero end
local bw=zCc(4658);
local function cp(n)return a.Story.sums(n)end
local gp=zCc(6931);
local aY=zCc(6932);
a.moneyOdds=aY
local function dJ(k)return a.rnd(100)<=k end
local gz=zCc(6933);
local B0=zCc(6934);
local bz=zCc(5417);
local xa=zCc(4659);
local w7=zCc(4660);
local i5=a.data(1013,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aH={g={'1Hf','1Hf'},s={'1Hg','1Hg'},b={'1Hh','1Hh'},h={'1Hi','1Hi'},m={'1Hj','1Hj'}}local tG=zCc(3333);
local h1=zCc(6935);
O.limit=zCc(3334);
local Cm=zCc(6936);
function O.owed()local k=0;for C,P in ipairs(dl().ln)do k=k+P.p end return k end
function O.papers()local A,k=dl(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function O.billMax()return a.px(400*Q)end
O.bill=zCc(3610);
O.medical=zCc(6937);
local gY=zCc(6938);
local Ft=zCc(6939);
local jE=zCc(6940);
local xK=zCc(6941);
O.service=zCc(3335);
local D7=zCc(6942);
local dC=zCc(6943);
as.bank=zCc(3336)
local t3=zCc(5635);
local py=zCc(5636);
local iO=zCc(5637);
local nN=zCc(5638);
local fb=zCc(4626);
local u0=zCc(6944);
O.buy=zCc(6945);
O.sell=zCc(6946);
local bI=zCc(6947);
local jf=zCc(6948);
local bR=zCc(6949);
local Eo=zCc(6950);
local EH=zCc(5639);
local wD=zCc(5640);
local wC=zCc(5641);
local b4=zCc(6951);
local b5=1 zZz.b50=b5;
as.stock=zCc(5642)
as.paper=zCc(4627)
local FP=T.by.sell.run
T.by.sell.run=zCc(6952)
local DH=zCc(6953);
local da=zCc(6954);
am.def('sx_meet',{t={'1JH','1JH'},
x=zCc(6955),
o={{function()return cp(d(-5331))end,zCc(6956)},
{{'1JM','1JM'},zCc(6957)},
{{'1JO','1JO'},zCc(6958)}}})am.def('sx_tip',{t={'1JQ','1JQ'},
x=zCc(6959),o={{function()return cp(d(-5340))end,zCc(6960)},
{{'1JV','1JV'},function()E.fx({mood=1});return d(-5344)end}}})local oC=w.price
local fv=zCc(3119);
local ib=zCc(5418);
w.price=zCc(3120);
local tD=zCc(6961);
local cl=zCc(6962);
local ct=zCc(6963);
local wH=zCc(6964);
local yW=zCc(6965);
local i8=zCc(6966);
local CF=zCc(6967);
local oB=zCc(6968);
for C,z in ipairs{'buy','buy_home'}do
local i=T.by[z]local oT,dm=i.test,i.run
i.test=function(c,b,j,h)local p=z=='buy'and h and ib(b,h)if p and not(p.d.a or p.ad)then return d(-5365)end
return oT(c,b,j,h)end
i.run=function(c,b,j,h)local A,I=dl(),b.id*1000+h
local v=A.o[I]local y=v and v.a and oC(b,h)local F=dm(c,b,j,h)A.o[I]=y and v.a<y*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local mf={h={20,30,50},b={40,50,60},g={0}}
local mw={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local nc=zCc(6969);
local AD=zCc(6970);
function O.own(M,al)return al*mf[M][1]//100 end
local wv=zCc(6971);
local ze=zCc(6972);
O.credit=zCc(6973);
O.creditRow=zCc(6974);
as.loan=zCc(4421)
local lG=zCc(6975);
local K=0 zZz.K1=K;
as.owner=zCc(4625)
as.bid=zCc(3337)
as.ads=zCc(3121)
local Fu=zCc(4661);
local jW=zCc(6976);
as.press_man=zCc(4865)
a.on('week',zCc(2335))local function ab(bB,ah,im)s.dealsMore[#s.dealsMore+1]={bB,ah,im}end
ab({'1Hr','1Hr'},'bank')ab({'1Ie','1Ie'},'stock')
ab({'1Ke','1Ke'},'ads')ab({'1L8','1L8'},'press_man',function()return w.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(5419)

Sim.coldEnv[2338]=function()return D7,DH,E,Eo,a,a6,am,fb,jW,w end
Sim.coldEnv[3106]=function()return E,G,a,a6,af,aq,d,fv,oC,s,w end
Sim.coldEnv[3362]=function()return Cm,E,Ft,G,L,N,O,Q,V,W,a,aH,ag,aq,cp,d,dC,dl,gz,h1,i5,i8,ib,lG,s,tG,w,xK,zZz end
Sim.coldEnv[3618]=function()return dl end
Sim.coldEnv[4386]=function()return AD,E,G,O,W,a,aH,ag,aq,d,dC,mf,mw,nc,s,ze end
Sim.coldEnv[4642]=function()return B0,CF,E,G,L,O,Q,T,W,_,a,aA,aY,ag,aq,bI,bw,bz,cp,ct,d,dC,dl,fb,gp,i5,iO,ib,jf,lG,nN,oB,py,s,tD,u0,w,w7,wC,wD,wH,xa,yW,zZz end
Sim.coldEnv[4898]=function()return E,Fu,G,L,N,Q,V,W,_,a,aA,ag,aq,d,dJ,dl,gp,i5,jW,w,w7,xa end
Sim.coldEnv[5410]=function()return _,a,a6,bz,d,dl,fv,ib,s,w end
Sim.coldEnv[5666]=function()return E,EH,G,J,L,N,Q,W,a,a6,aA,af,ag,aq,b4,d,dl,gz,i5,iO,nN,py,s,t3,u0,w,wC,wD,zZz end
Sim.coldEnv[6946]=function()return AD,E,FP,G,J,L,N,O,Q,T,V,W,a,a6,aA,aH,ag,am,aq,b4,bR,bw,cl,cp,ct,d,dJ,da,dl,fb,gY,gp,h1,i5,iO,jE,jf,mf,mw,nc,oC,py,s,tD,tG,w,wH,wv,xK,yW,ze end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,af,J,w,E,s,_,am,T=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local as,V,G,ag,aq,a6,aA=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local L,N=math.min,math.max
local aB={}a.Biz=aB
local ak=a.data(1031,63,63,nil)local function q()local n=a.st.biz
if not n then n={f={},sk={},nx=0,id=1};a.st.biz=n end
return n
end
local function W()return a.st.hero end
local function gr()return a.st.day end
local hJ=zCc(3350);
local function b4(b,j)
local g=b and b.plots[j]local f=g and g>>16&3==2 and af.list[g&63]if f and f.cap==0 then return f end
end
local ad=zCc(3351);
local DQ=zCc(6977);
local Bg,i1=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do i1[z]=37+k end
local rW={'mine','farm','sawmill','fishery','factory'}local function bw(z,k)a.Self.fame(z,k)end
local ws=zCc(3356);
local Z=zCc(6978);
local bz=zCc(6979);
local aY=a.moneyOdds
local cH=zCc(6980);
local dy=zCc(6981);
local bR=zCc(6982);
local dM=zCc(6983);
local function e3()local F={}for I in pairs(q().f)do F[#F+1]=I end
table.sort(F)return F
end
local bQ=zCc(6984);
local eb=zCc(6985);
local mL=zCc(3346);
local oh=zCc(6986);
local cG=zCc(3344);
local hk=zCc(6987);
local gj=zCc(6988);
local rd=zCc(6989);
local f2=zCc(6990);
local iw={s=4,p=5,l=8,d=5,w=5}local As=zCc(6991);
aB.pct=zCc(6992);
local jJ=w.yield
w.yield=zCc(6993);
local aI=zCc(6994);
local yp=zCc(6995);
local aw=zCc(6996);
local cZ=zCc(6997);
local ctx=zCc(6998);
local ps=zCc(6999);
local ev=zCc(7000);
local a2=zCc(7001);
local A9={[5]='bribe',[34]='extortion',[32]='bribe'}local aM
local qH=zCc(7002);
local Ds=zCc(7003);
local dP=zCc(7004);
aB.apply=dP
local sv=zCc(7005);
local tB=zCc(7006);
local aU=zCc(7007);
local lm={}for k=1,4 do lm[k]={function(i)return aU(i,k)end,function(i)return sv(i,k)end}end
am.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return cZ(G(ak:get(i.k).x),i)end,who=aw,o=setmetatable({},{__index=zCc(7008)})})aM=zCc(7009)
local fH=zCc(7010);
local Fh=zCc(7011);
local k6=zCc(7012);
local aO=zCc(7013);
local FB=zCc(7014);
local Cl=zCc(7169);
local FY=zCc(2336);
local function la(kd)local n=q()for C,b in ipairs(kd and{kd}or a.st.towns)do
for j,g in ipairs(b.plots)do
local I=b.id*1000+j
if n.f[I]and(n.f[I].k~=g&63 or not b4(b,j))then n.f[I]=nil end
if b4(b,j)then Z(I)end
end
end
end
a.on('week',function()local c,n=a.st.hero,q()if not c or c.dead then return end
la()for C,I in ipairs(e3())do
local b,j,f,x=ad(I)if x and w.stageOf(b.plots[j])~=1 then Cl(I,x,b,j,f)end
end
FY(n,c,gr())
end)local ls=zCc(7170);
aB.build=ls
function aB.start(b,j)Z(b.id*1000+j)end
local function jy(b,M,ad)return function()s.go('project',{t=b.id,at=ad,kinds={af.list[M].id},who='hero',biz=true})end end
local function aL(b,f)local k=f.need
return w.pop(b)<f.pop and d(-6006)or(k=='rail'and not w.rail(b)or k=='water'and J.around(b,'w')==0 or k=='forest'and J.around(b,'f')==0 or k=='hills'and J.around(b,'h')==0)
and d(-6007)or a.Towns and a.Towns.dry(b,f.id)and d(-6008)or nil
end
local g3=zCc(7171);
local o8='0123456789!#&/:;<=>@_{|}~,'local Bd={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local o7={}for k=1,#o8 do o7[o8:sub(k,k)]=k end
aB.of=zCc(4397);
aB.alias=zCc(7172);
aB.room=zCc(7173);
aB.fitting=zCc(7174);
aB.cells=zCc(7175);
aB.rooms=zCc(7176);
local ct=zCc(7177);
local Gb=zCc(7178);
local j2=zCc(7179);
local i8=zCc(7180);
local FS=zCc(7181);
local FQ=zCc(7182);
local kS=zCc(7183);
local gf=zCc(7184);
local wj=zCc(3347);
as.biz=zCc(3345)
as.biz_one=zCc(3353)
as.biz_rival=zCc(3359)
as.biz_gear=zCc(3352)
local function CL()aB.br=aB.br%5+1 end
as.biz_open=zCc(3357)
as.biz_big=zCc(3348)
as.biz_stake=zCc(3360)
s.dealsMore[#s.dealsMore+1]={{'1U3','1U3'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5420)

Sim.coldEnv[2339]=function()return L,N,V,a,aM,ak,aq,bR end
Sim.coldEnv[3363]=function()return As,CL,E,FQ,FS,G,Gb,L,N,W,_,a,a6,aB,aI,aL,aY,ad,af,ak,aq,b4,bQ,bz,cG,ct,d,e3,ev,f2,fH,g3,gf,gj,gr,hJ,hk,i1,i8,j2,jy,kS,la,mL,q,rW,s,w,wj,ws,yp end
Sim.coldEnv[4387]=function()return b4,q end
Sim.coldEnv[5411]=function()return Z,b4,cG,d,s,w end
Sim.coldEnv[6947]=function()return A9,As,Bg,DQ,Ds,E,Fh,G,L,N,V,W,_,a,a2,a6,aA,aB,aI,aM,aO,ad,ak,am,aq,aw,b4,bQ,bR,bw,bz,cG,cZ,ctx,d,dM,dP,dy,eb,ev,f2,gj,gr,hJ,i1,iw,jJ,k6,lm,mL,ps,q,qH,rW,rd,s,tB,w,ws end
Sim.coldEnv[7203]=function()return Bd,FB,G,L,N,T,V,W,Z,a,a6,aA,aB,aI,aM,ad,af,ag,ak,aq,b4,bR,bw,cH,cZ,d,dM,dP,dy,eb,g3,gj,gr,hJ,i1,mL,o7,o8,oh,q,rd,s,w,yp end
end

end}
