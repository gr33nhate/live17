return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
a.FORMAT,a.STEPS=1,{}local pd='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'local ng={}for k=1,64 do ng[pd:byte(k)]=k-1 end
local uB={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function GC(i,e)return tostring(i)<tostring(e)end
local function vE(w,j,dY,F)local nZ,A={},0
F[#F+1]='#'..dY..j..':'for k=1,j do
local h=w[k]for g=dY-1,0,-1 do A=A+1;nZ[A]=pd:byte((h>>6*g&63)+1)end
if A>=64 or k==j then F[#F+1]=string.char(table.unpack(nZ,1,A));A=0 end
end
end
local function cT(w,F,kd)
if#F>=192 then
a.room()kd[#kd+1]=table.concat(F)for k=#F,1,-1 do F[k]=nil end
end
local nl=type(w)if nl=='number'then F[#F+1]=string.format('%d',w)elseif nl=='boolean'then F[#F+1]=w and'T'or'F'elseif nl=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',uB)..'"'
elseif nl=='table'then
local j,ai=0,0
while true do
local h=w[j+1]if h==nil then break end
j=j+1
ai=ai and math.type(h)=='integer'and h>=0 and h<16777216 and(h>ai and h or ai)end
local f0
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=j)then f0=f0 or{};f0[#f0+1]=g end end
if not f0 then
if j==2 and w[1]==w[2]and type(w[1])=='string'and w[1]:find('^\11...$')then F[#F+1]='@'..w[1]:sub(2);return end
if j>=6 and ai then return vE(w,j,ai<4096 and 2 or 4,F)end
end
F[#F+1]='{'for k=1,j do
if k>1 and w[k]==w[k-1]and type(w[k])=='string'then F[#F+1]='='else cT(w[k],F,kd)end
F[#F+1]=','end
if f0 then
table.sort(f0,GC)for B,g in ipairs(f0)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='
cT(w[g],F,kd);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..nl)end
end
function a.dump(w)a.room()local F,kd={},{}cT(w,F,kd)a.room()local d9=table.concat(F)if#kd==0 then return d9 end
kd[#kd+1]=d9
F=nil
a.room()return table.concat(kd)end
local function d3(l,k)local o=l:sub(k,k)if o=='{'then
local c,j={},0
k=k+1
while true do
o=l:sub(k,k)if o=='}'then return c,k+1 end
local L
if o=='['then
local C=l:find(']',k,true)assert(l:sub(C+1,C+1)=='=');L=assert(math.tointeger(l:sub(k+1,C-1)));k=C+2
else
local i,e=l:find('^[%a_][%w_:]*=',k)if i then L=l:sub(i,e-1);k=e+1
end
end
local w
if not L and o=='='then w,k=c[j],k+1 else w,k=d3(l,k)end
if L then c[L]=w else j=j+1;c[j]=w end
if l:byte(k)~=44 then error('missing comma')end
k=k+1
end
elseif o=='"'then
local C=k+1
while true do
local p=l:find('["\\]',C)if l:sub(p,p)=='"'then
local fD=l:sub(k+1,p-1)if fD:find('\\',1,true)then fD=fD:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fD,p+1
end
C=p+2
end
elseif o=='@'then
local dT='\11'..l:sub(k+1,k+3)
return{dT,dT},k+4
elseif o=='#'then
local dY,bO,V=l:match('^([24])(%d+):()',k+1)dY,bO=tonumber(dY),tonumber(bO)local c,c1={},V+dY*bO
assert(c1<=#l+1,'a list is cut short')local j=0
while V<c1 do
if dY==2 then
local i,e=l:byte(V,V+1)
j=j+1;c[j]=ng[i]<<6|ng[e]else
local i,e,v,u=l:byte(V,V+3)j=j+1;c[j]=ng[i]<<18|ng[e]<<12|ng[v]<<6|ng[u]end
V=V+dY
end
return c,c1
elseif o=='T'then return true,k+1
elseif o=='F'then return false,k+1
else
local i,e=l:find('^-?%d+',k)
return assert(math.tointeger(l:sub(i,e))),e+1
end
end
function a.parse(l,aR,aq)local c,k=d3(l,aR or 1)assert(k==(aq or#l)+1,'trailing save data')return c
end
local lF,nB,o8='sim.txt','simb.txt','simhead.txt'local qr,kW,iW zZz.iW0=iW;zZz.qr1=qr;zZz.kW2=kW;
local function kD(ab)
a.room()local W,l,a3=pcall(ctx.storage.read,ctx.storage,ab)if not W and a.short(l)or W and l==nil and a3=='out_of_memory'then
a.relief()W,l=pcall(ctx.storage.read,ctx.storage,ab)end
if W and type(l)=='string'then return l end
end
function a.writeFile(ab,jq)
if not jq then return false end
local gk=ctx.storage
local W,fQ,a3=pcall(gk.write,gk,ab,jq)if not W or fQ==false or fQ==nil and a3 then return false end
if gk.size then
local d_,j=pcall(gk.size,gk,ab)if d_ and j then return j==#jq end
end
return kD(ab)==jq
end
local function yy(l,j,aR,aq)local w,k=j,aR or 1
aq=aq or#l
while k+15<=aq do
local i,e,o,v=string.unpack('<i4i4i4i4',l,k)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
k=k+16
end
for C=k,aq do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local qb=zCc(5384);
local ub=zCc(5385);
local eK=zCc(6500);
local xn='a save of a newer version'local ui=zCc(6501);
local mT zZz.mT3=mT;
local function AD()return a.st and a.st.day*1440+a.st.min end
local CF=zCc(6502);
a.saved=zCc(5386);
local function wy()
local b=a.st.hero
zZz.iW0={v=a.FORMAT,name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local jq=a.dump(zZz.iW0)if kD(o8)~=jq and not a.writeFile(o8,jq)then
pcall(ctx.storage.remove,ctx.storage,o8)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5381);
function a.prepareSave()if zZz.kW2 or not(ctx and ctx.storage)then return end
local i,x,e,t=ub()if qb(i)then zZz.kW2=eK(i)and x or t
elseif e then zZz.kW2=t end
end
function a.sealed(fD,j)return'S2'..fD..'\n!'..yy(fD,j)..'\n#'..j end
local function yE(fD)a.prepareSave()local k8=zZz.kW2==nB and lF or nB
local j=zZz.qr1+1
if not a.writeFile(k8,a.sealed(fD,j))then return false end
zZz.qr1,zZz.kW2=j,k8
return true
end
local function BJ()a.st.build=a.ver
local fD=a.dump(a.st)a.collect()return yE(fD)end
local y8=zCc(6503);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ew=a.Log and a.Log.clock()local W,fQ=pcall(a.fire,'beforeSave')if W then W,fQ=pcall(BJ)end
if not W and a.short(fQ)or W and not fQ and a.POOL<2500 then a.relief();W,fQ=pcall(BJ)end
if not W or not fQ then return y8(fQ)end
a.saveError,zZz.mT3=nil,AD()wy()a.fire('saved')if a.Log then a.Log.took('save',ew);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5175);
local zT=zCc(6504);
a.restore=zCc(6505);
a.load=zCc(6506);
a.forget=zCc(6507);

Sim.coldEnv[3360]=function()return a,kD end
Sim.coldEnv[5152]=function()return a end
Sim.coldEnv[5408]=function()return a,kD,lF,nB,o8,qb,ub,zZz end
Sim.coldEnv[6432]=function()return AD,CF,a,d,eK,kD,lF,nB,o8,qb,ub,ui,wy,xn,y8,yE,yy,zT,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,ak=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at=s.screens
local M,N,Z=math.min,math.max,a.clamp
local fc={}a.Things=fc
local ib={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local j_=a.data(727,79,79,nil)local xB=a.data(806,11,11,nil)local hb=a.data(817,18,18,nil)local nI=a.data(835,20,20,nil)local w3={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xN={'12d','12d'}
local DD={[0]=0,8,18,40,65}local dm=#ib
local n4=1 zZz.n40=n4;
local function db()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function j8()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aF(k)return a.T(nI:get(k))end
local ij=zCc(5419);
local function lZ(z,x)return ib[z]:find(x,-9)~=nil end
local function lu(z)return ib[z]and ib[z]:match('o(%w)')end
local function ab(z)return a.T(j_:get(z)[1])end
local function ke(j)return j%10==0 and tostring(j//10)or j//10 ..'.'..j%10 end
local function aD(z)local j=a.st.hero.things;j=j and j[z];return type(j)=='number'and j or 0 end
local function h8(z)local e,t,l=j8(),db(),lu(z)if not l or aD(z)<=0 or t.off[z]then return false end
for g in pairs(e)do if g<z and aD(g)>0 and not t.off[g]and lu(g)==l then return false end end
return true
end
local f3=zCc(3135);
local n1=zCc(3136);
local fn=zCc(3137);
local gn=zCc(6508);
local b6=zCc(6509);
local ex=zCc(6510);
local function iX(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bw(bP,i)a.news(bP,0,i)end
local mp
local function lb(c)local q=a.st
if mp and mp.t==c.id and mp.day==q.day and mp.seed==q.seed then return mp end
local bL=y.pop(c)local B,m=K.xy(c.cells[1])local gK=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
mp={t=c.id,day=q.day,seed=q.seed,cls=bL<150 and 1 or bL<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//K.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gK,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return mp
end
local function gW()return a.year()*12+a.month()end
local function Ap(c,z,ah)return ah.made and lZ(z,'M')and a.hash(c.id,z,7)%3==0 end
local hx=zCc(5155);
local bp=zCc(5420);
local c5=zCc(5156);
local sm=zCc(5157);
local cF=zCc(5158);
local cy=zCc(5421);
local pm=zCc(5165);
local Iy=zCc(5166);
local dh=zCc(5159);
local CP=zCc(6511);
local E9=zCc(6512);
function fc.fx(as,c)a.Self.apply(as,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iy=zCc(6513);
local FM=zCc(6514);
function fc.pack(bT)db().bag=N(db().bag,bT)end
function fc.has(z)return aD(z)>0 end
fc.worn,fc.give,fc.take,fc.name=h8,b6,ex,ab
fc.bonus=zCc(5664);
function fc.mech()return db().mech end
a.on('week',zCc(2327))a.on('night',function(b8)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if b8=='street'and aD(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cR=b.ill
if cR and cR.days==0 and cR.sev==1 and a.winter()and(h8(17)or aD(29)>0 or aD(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local j=q.news[1]if j and j[3]==E.illNews[1]then j[3],j[4]=xN[1],xN[2]end
end
end)local IN=X.by.shift.run
X.by.shift.run=zCc(6515)
local EQ=X.by.apply.run
X.by.apply.run=zCc(5665)
local rJ=zCc(6516);
local ml=zCc(6517);
function fc.worth()local j,o=0,0;for B,w in ipairs(db().cars)do j,o=j+ml(w),o+1 end return j,o end
local function IK()return db().mech>=20 end
local fX=zCc(6518);
local f6=zCc(6519);
local m6=zCc(6520);
local hr zZz.hr1=hr;
local vy=zCc(3372);
local E8=zCc(6521);
local IB=zCc(6657);
local h3=zCc(6658);
local Ix=zCc(6659);
fc.unable=zCc(6660);
fc.ride=zCc(6661);
local xM={cond='c',fuel='fuel',town='t'}fc.vehicle=zCc(5431);
local Ih=zCc(6662);
fc.fixCost=zCc(6663);
local uT=X.by.go.run
X.by.go.run=zCc(6664)
ak.def('th_break',{t={'13F','13F'},x=zCc(6665),o={{zCc(6666),
zCc(6667),can=zCc(6668)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6669),can=zCc(6670)},{{'13P','13P'},function()
m6(150)return d(-4314)
end}}})local cc=zCc(5167);
local function hY(m,b)s.round(8,m,464,b,10)end
local qn=zCc(3373);
local function g5(h,m,l,r)local j=(a.zh or s.width(l,16)>r)and 14 or 16;s.text(h,m,s.clip(l,j,r),j)end
local ve=zCc(6671);
local lM=zCc(6672);
local IM=zCc(5160);
local JA=zCc(6673);
at.shop=zCc(5161)
at.bag=zCc(3138)
at.th_store=zCc(5418)
local zR=zCc(3374);
fc.sign=zCc(6674);
at.cars=zCc(3375)
at.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=lb(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5187)
s.personMore[#s.personMore+1]=zCc(6675)

Sim.coldEnv[2337]=function()return E,K,M,N,Z,a,aD,bw,db,ex,fc,gW,h8,iX,ij,j8,j_,lZ,lb end
Sim.coldEnv[3105]=function()return DD,E,FM,a,aD,aF,cc,d,db,f3,fn,h8,hY,hb,iX,ib,ij,iy,j8,j_,ke,lZ,lb,lu,n1,s end
Sim.coldEnv[3361]=function()return E,E8,IK,K,M,N,a,aF,cc,d,db,g5,hY,hb,lb,qn,s,vy,xB,zR,zZz end
Sim.coldEnv[3873]=function()return E,IB,Ih,Ix,K,M,a,aD,cc,d,db,ex,h3,hY,hb,lb,ml,rJ,s,y end
Sim.coldEnv[5153]=function()return Ap,E,IM,Iy,JA,N,Z,a,aD,b6,bp,c5,cF,cc,cy,d,db,dh,dm,ex,f3,fc,fn,gW,gn,h8,hY,iX,ib,ij,iy,j_,ke,lM,lb,lu,pm,qn,s,sm,ve,w3,y,zZz end
Sim.coldEnv[5409]=function()return E,a,aD,ab,b6,cc,d,db,dm,ex,gW,gn,h8,hb,hx,iX,ib,j8,lb,n1,xM end
Sim.coldEnv[5665]=function()return E,EQ,M,a,aD,d,fc,j8,j_ end
Sim.coldEnv[6433]=function()return CP,E,IN,K,M,N,X,Z,a,aD,aF,ag,b6,bw,cF,d,db,ex,f3,fc,fn,gW,gn,h8,hb,iX,ij,j8,j_,lZ,lu,y end
Sim.coldEnv[6689]=function()return CP,E,E9,K,M,N,X,Z,a,aD,aF,ab,ak,c5,cc,d,db,ex,f6,fX,fc,g5,h8,hY,hb,ib,ij,j_,lM,lZ,m6,ml,n1,qn,rJ,s,uT,ve,xB,y,zR end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,ak=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at,Z,aj,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function S()return a.st.hero end
local j4=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local e9=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aM=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local tb={'heart','tb','ulcer','tumor','sugar','back'}local kU={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local pK=0 zZz.pK0=pK;
local aK=zCc(4679);
local aB=zCc(2328);
local ed=E.employer
local cF=zCc(3592);
local cV=zCc(6676);
local function aJ(z,eO,ab,c)c.id,c.cat,c.name=z,eO,ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
X.list[#X.list+1]=c
X.by[z]=c
end
local cq=zCc(3593);
local dx=zCc(5146);
setmetatable(E.CAUSE,{__index=function(B,g)return e9:get('cause')[g]end})aC.kill=zCc(6677);
local og=zCc(6678);
aC.catch=zCc(6679);
local bc=zCc(6680);
local c5=zCc(6681);
aC.hurt=zCc(6682);
aC.maim=zCc(6683);
aC.road=zCc(6684);
local function xZ()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fG=zCc(3360);
aJ('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cF()end,
run=zCc(6685)})aJ('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5212),run=zCc(6686)})local Ds=600
local rz=zCc(3594);
aJ('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6687)})aJ('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6688)})aJ('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6689)})aJ('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aJ('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6690)})
aJ('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6691)})do
local i=X.by.doctor
local qz=i.test
i.test=function(b,...)return qz(b,...)or cF()end
end
local hV=zCc(2329);
local as=zCc(2330);
local Fb=zCc(4680);
local dA=zCc(2331);
local qY={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do ak.def(z,setmetatable({id=z},qY))end
for B,g in ipairs(kU)do ak.def('te_'..g,setmetatable({id='te_'..g},qY))end
function aC.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aC.lived(g,j)local o=aC.temper().c;o[g]=(o[g]or 0)+(j or 1)end
aC.has=zCc(6692);
aC.give=zCc(6693);
local Ep={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aC.points=zCc(6694);
aC.odds=zCc(4906);
aC.try=zCc(4907);
local function bi(b)return b.fame and b.fame[b.town]or 0 end
local bO=zCc(2332);
local Ik=zCc(5150);
local Je=zCc(2333);
local zE=zCc(3907);
local BF=zCc(4682);
local function L(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nq(w,i)if type(w)=='function'then return w(i)end return G(w)end
local xp={'19U','19U'}local CM=zCc(4683);
local v5=at.scene
at.scene=zCc(4684)
local H3=ak.push
function ak.push(z,i)local q=a.st
local aY,v=q and q.habit,ak.defs[z]local u=aY and not aY.off and v and q.hero and not q.hero.dead and not aC.busy and aY.on[L(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aW=D and nq(D[1],i)or''local eK,fN=aW:match('%$(%d+)%.?(%d*)')local O=eK and tonumber(eK)*100+(tonumber(fN)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and O*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return H3(z,i)end
at.habits=zCc(3908)
aC.craftName=zCc(5645);
aC.craftPair=zCc(6695);
local function uc(g)return a.Work.craftId(g)end
aC.jobCraft=uc
function aC.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aC.craftBonus=zCc(5646);
local g0=zCc(6696);
aC.gain=zCc(6697);
do
local i=X.by.shift
local sB=i.run
i.run=function(b,c,k,h)local bz,g=ed(b)local T,Gl=b.job,b.hurt.work or 0
local av=sB(b,c,k,h)if b.dead or b.job~=T then return av end
local z=uc(g)local cv=aC.craft(z)aC.gain(z,math.max(10,40-cv//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>Gl then
if aj(100)<=1 then
aC.kill('work',{'19e','19e'})return av
end
local O=math.min(E.pay(c,T.tier,T.plot),c[bz[2]])if O>0 then a.pay(bz,'hero',O,'wages')end
av=aC.hurt(({'arm','cut','burn','leg','ribs'})[aj(5)],nil,'work')..ah(d(-4713),a.money(O))if aj(100)<=(T.tier==1 and 7 or 4)then
local Q=b.inj and b.inj.k
av=aC.maim(Q=='burn'and'eye'or Q=='leg'and'leg'or'arm',{'19g','19g'})end
end
return av
end
local cN=X.by.go
local uT=cN.run
cN.run=function(b,...)local A=a.st.min
local av=uT(b,...)local ga=aC.road(a.st.min-A)return ga and ga~=''and av..' '..ga or av
end
end
at.crafts=zCc(3608)
local qW,mq={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local hr=zCc(5402);
local Ac=zCc(6698);
aJ('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5403),run=zCc(6699)})aJ('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5213),run=zCc(6700)})
for cv=1,3 do
local i=X.by['study'..cv]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cv then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=Ac
end
at.study=zCc(5404)
aC.near=zCc(3598);
do
local eO=at.cat
at.cat=function(o)if o=='study'then return at.study()elseif o=='care'then return at.body()end return eO(o)end
end
local wW={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fn=zCc(3361);
aC.cover=zCc(6701);
do
local rm,sB=X.can,X.run
X.can=function(i,k,h)
if not wW[i.id]then return rm(i,k,h)end
local b=S()local j=fn()b.cash=b.cash+j
local am,Q=rm(i,k,h)b.cash=b.cash-j
return am,Q
end
X.run=function(i,k,h)if not wW[i.id]or X.can(i,k,h)then return sB(i,k,h)end
local b=S()local ap
if i.id=='cure'then local u=b.ail and b.ail[h];ap=u and c5(h,u.s)or 0
else ap=X.costOf(i,E.town(),X.place(i,k))or 0 end
local cc=aC.cover(ap)local W,av,Q=sB(i,k,h)if W and cc~=''then av=(av or'')..cc;a.note(av)end
return W,av,Q
end
end
local Dy={'body','clinic','care'}local u_=zCc(3599);
at.clinic=zCc(3600)
at.body=zCc(3362)
at.care=zCc(3369)
at.temper=zCc(5410)
s.selfMore=s.selfMore or{}
at.self=zCc(5147)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aC.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+aj(300),seen={},care={}}return b.bd
end
local Hm=E.night
function E.night(b8)local b,iz=S(),a.weekday()local o,Cv=b.course,b.energy
if o and iz>=2 and iz<=4 and not b.jail and not b.army then
if b8~='ward'and(o.kind>3 or not a.st.way and b.town==o.town and hr(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then Ac(b)
else o.miss=o.miss+1 end
end
Hm(b8)if b.dead then return end
local c9,aa=aC.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,u in pairs(b.ail or{})do if u.s>=2 and not og(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and aj(100000)<=a.risk(30*(Cv<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(aj(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if aj(1000000)<=a.risk(2)then return aC.kill('luck',e9:get('luck')[aj(4)])end
if b.jail or b.army or ak.waiting()>0 or aa-(c9.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cJ=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and Cv<=18
if cJ and aa-(c9.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and ak.push('care_'..g,{})then
c9.care[g],c9.any=aa,aa
return
end
end
end
local function JW(b,g)local i,cJ=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cJ and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wP=E.newYear
E.newYear=zCc(6702);
local al=a.Day
local e6=al.one
function al.one()if not aC.stop and ak.waiting()==0 then e6()end end

Sim.coldEnv[2338]=function()return E,G,Ik,JW,Je,R,S,Z,a,aB,aC,aK,aM,aj,ak,as,bO,bi,cF,cV,e9,ed,hV,kU,og,s,tb,xZ,y,zZz end
Sim.coldEnv[3362]=function()return E,G,S,X,a,ah,bc,c5,cF,cq,d,dx,e9,ed,fG,og,s,tb,u_,xZ,y end
Sim.coldEnv[3618]=function()return Ds,Dy,E,G,K,S,X,a,aC,ah,cF,cq,d,e9,g0,rz,s,u_,y end
Sim.coldEnv[3874]=function()return a,ak,d,nq,zE end
Sim.coldEnv[4642]=function()return BF,CM,E,Fb,G,L,R,S,a,aC,aK,ah,ak,bi,d,dA,j4,v5,xp,y,zE,zZz end
Sim.coldEnv[4898]=function()return E,Z,aC,aj end
Sim.coldEnv[5154]=function()return E,G,aC,aM,ah,aj,cF,d,dx,kU,s end
Sim.coldEnv[5410]=function()return E,G,R,S,a,aB,aC,aM,ag,ah,cq,d,dx,e9,ed,hr,kU,mq,qW,s,y end
Sim.coldEnv[5666]=function()return G,aC,e9,uc end
Sim.coldEnv[6690]=function()return E,Ep,G,R,S,Z,a,aB,aC,aM,ah,aj,bc,c5,cV,d,e9,ed,hr,mq,qW,rz,wP,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_,ak=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,Z,N,M,ah,G,au=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cU,ei,rR,cm=nil,0,nil,1 zZz.rR0=rR;zZz.cm1=cm;zZz.cU2=cU;zZz.ei3=ei;
local tB=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and tB:get(g.id)return n and n[1]or 10
end
local wX=a.data(962,8,8,nil)
local qS=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local w9=a.data(986,16,16,nil)local w8={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aM=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local ta=a.data(1007,21,21,nil)local iF=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bU()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local tI=zCc(5647);
function I.resetTab()zZz.cm1=1 end
local function jL(c,bt)local g=y.at(c,bt);return g and tB:get(g.id),g end
local Dz={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5648);
I.title=zCc(5649);
I.postName=zCc(5650);
local fW=zCc(5651);
local ed=E.boss
local b6=zCc(3892);
local function A7(b,bT)return Z((b.skill-ag.tier[bT].skill)//3,0,25)end
local kK=zCc(3605);
I.shiftPay=zCc(6703);
I.weekPay=kK
I.week=bU
local oo=zCc(3893);
local bi=zCc(6704);
local jr=zCc(5666);
local as=zCc(6705);
local f6=zCc(3894);
local Ej='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fX=zCc(3895);
I.caught=zCc(6706);
local oM=zCc(3896);
local cl=zCc(6707);
local B9
local function gY(k)return{function(i)return cl(G(iF:get(i.id).o[k][1]),i)end,function(i)
local D=iF:get(i.id).o[k]local b=a.st.hero
local u,av,Bc=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),au(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,av=D.bad,D.bt end
if D.act then Bc=B9(D.act,i)end
local l=u and as(u)or''av=Bc..(av and cl(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local jj={gY(1),gY(2),gY(3)}for j=1,3 do
local D={}for k=1,j do D[k]=jj[k]end
ak.def('wk'..j,{t=zCc(6708),x=zCc(6709),o=D})
end
I.happen=zCc(2335);
local BU=X.by.shift
local Hy=BU.run
BU.run=zCc(6710)
local vA=E.unfit
E.unfit=zCc(5652);
local dn=X.by.apply
local sd,Ht=dn.test,dn.run
dn.test=zCc(5653)
dn.run=zCc(5667)
local Bo=X.by.raise
local Hx=Bo.run
Bo.run=zCc(6711)
local Hw=E.night
function E.night(b8)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cQ=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
Hw(b8)if cQ>0 and q.day%7==6 then zZz.ei3=zZz.ei3+cQ end
end
local zG=zCc(6712);
I.hard=zCc(6713);
local vy=zCc(3889);
local zx=zCc(3886);
local bx=zCc(3890);
local zw=zCc(3897);
at.gigs=zCc(3891)
local ir=zCc(6714);
local sV=zCc(6715);
local CD=zCc(6716);
B9=zCc(6717)
local zB=zCc(6718);
local Ju=zCc(6719);
local Jt=zCc(6720);
at.mission=zCc(4397)
local kR={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local Is=zCc(6721);
local v4=zCc(6722);
local ud=zCc(6723);
local BG=zCc(6724);
local k1=zCc(6725);
at.run=zCc(4675)
local wU={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local Iw=zCc(5670);
at.work_done=zCc(5671)
local ff=zCc(5654);
local jf=zCc(5655);
local z9=zCc(5656);
at.work=zCc(5657)
local sc=s.go
function s.go(ab,cL)local q=a.st
local b=q and q.hero
local T=b and b.job
if ab=='trip'and T and type(cL)=='number'and T.town==b.town and cL~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then ab='job_leave'end
return sc(ab,cL)end
at.job_leave=zCc(4353)
local al=a.Day
local yz=zCc(3872);
a.on('load',yz)a.on('begin',function()yz()a.st.wk=nil
end)local mO zZz.mO4=mO;
local HD=zCc(6726);
ak.onward=HD
ak.left=zCc(6727);
function ak.halt()zZz.mO4=nil end
a.on('clear',ak.halt)
local E4=zCc(6728);
local function gQ(n,c1)local b,r=a.st.hero,bU()zZz.mO4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=c1,zZz.ei3,a.tongueNo
n.balance,n.diff=b.cash,b.cash+b.bank-n.cash
n.done,n.skill,n.after=b.shifts-n.sh,b.skill,{b.health,b.energy,b.food,b.mood}
n.tasks=(a.Plan.get().count or 0)-n.tasks0
n.press=b.stress or 0
r.pending=nil
if n.want>1 then
local i=b.reviews or{}b.reviews=i
if i[1]and i[1][1]==n.day then table.remove(i,1)end
table.insert(i,1,{n.day,n.n,n.diff,b.health-n.hl,b.mood-n.md,b.skill-n.sk,n.press-(n.stress or 0)})
i[7]=nil
end
r.report=n
a.save()if n.want==1 then
if not a.saveError then a.note((c1 and c1..' 'or'')..a.dateText()..' · '..a.Funds.signed(n.diff)..(n.done>0 and d(-5806)or''))end
return
end
local ai=s.stack[#s.stack]if not c1 and r.rem>0 and ak.waiting()>0 then
if ai[1]=='week_report'and#s.stack>1 then s.back();ai=s.stack[#s.stack]end
zZz.mO4={st=a.st,top=ai[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not c1 and n.want==7 and r.rem<=0 then
if ai[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(E4(n))end
elseif ai[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function pi(q,n)if q~=a.st then return end
local b,r,aC=q.hero,bU(),a.Body
local c1
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
for B=1,M(n.want-n.n,7)do
if ak.waiting()>0 or q.story and q.story.pend and not q.story.off then
c1=d(-5807);break
end
local aa,cR,T,ae=q.day,b.ill,b.job,b.home
if n.want>1 then
local f=a.Plan.get()
if f.auto and cR then
local i=X.by.doctor
if cR.sev==2 or b.army or b.jail or q.way or X.can(i)or b.cash-X.costOf(i,E.town(),X.place(i))<f.floor or not X.run(i)or b.ill then
c1=d(-5808);break
end
n.visits=(n.visits or 0)+1
if ak.waiting()>0 or b.dead then break end
end
if f.quiet then a.Plan.running=n end
end
if a.Plan.running then
local W,a3=pcall(al.one)a.Plan.running=nil
if not W then error(a3)end
else al.one()end
n.n=n.n+q.day-aa
c1=b.dead and''or q.day==aa and d(-5809)
or b.ill and(not cR and(n.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and n.want>1)and d(-5810)or T and not b.job and d(-5811)or ae and not b.home and d(-5812)
or b.food<=0 and d(-5813)or zZz.rR0 or aC.stop~=''and aC.stop or(n.want>1 and a.Plan.stop(b))or nil
if not c1 and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
c1=d(-5814)
end
if c1 or ak.waiting()>0 or b.army or q.way then break end
end
aC.stop=nil
if c1 or n.n>=n.want or ak.waiting()>0 or b.army or q.way then return gQ(n,c1)end
n.paid=zZz.ei3
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function kE()if s.busyGo~=kE then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local W,a3=a.Log.call('plan',pi,q,n)if not W then a.err=a3;a.note(tostring(a3))end
if not s.busy and not b.dead then a.Story.tick();ak.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,kE
if ctx.after then
local W,w,a3=pcall(ctx.after,ctx,30,kE)if W and w~=false and not a3 then return end
end
kE()end
function al.live(j,kE)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or j<=0 then return end
zZz.ei3,zZz.rR0,a.Body.stop=0,nil,nil
local r=bU()
local n=kE and(r.pending or r.report)if n and n.want-n.n==j and n.day+n.n==q.day then
zZz.ei3=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,j),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
pi(q,n)end
local ox=zCc(6729);
at.week_plan=zCc(5633)
at.week_report=zCc(5635)
a.on('week',zCc(2336))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local aa=q.day
if aa%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,n=r.trip,r.run
if o then
sV(o)if not o.on then
if aa>o.s+3 then r.trip=nil end
elseif b.town==o.c and aa-1<=o.e then
b6(ed()or'world',o.m,'trip')if aa%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=aa-1
a.Career.shift(b,q.towns[T.town],aa-1)end
if o.d~=aa-1 then o.p=o.p+1 end
end
if aa==o.e then zZz.rR0=d(-5846)end
elseif aa>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or aa>n.day+5 then r.run=nil else b6(ed()or'world',40,'trip')end
end
end)local eE=s.dealsMore
eE[#eE+1]={{'1Od','1Od'},'gigs'}eE[#eE+1]={{'1QJ','1QJ'},'week_plan'}eE[#eE+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2339]=function()return E,I,K,M,N,R,_,a,aM,ak,au,b6,bU,iF,jL,qS,y end
Sim.coldEnv[3619]=function()return A7,E,N,a,y end
Sim.coldEnv[3875]=function()return E,Ej,G,I,M,N,R,X,Z,a,ah,au,b6,bU,bi,bx,d,f6,fW,fX,jL,jr,oM,oo,qS,s,vy,w8,w9,y,zw,zx,zZz end
Sim.coldEnv[4387]=function()return E,G,I,Jt,Ju,N,a,aM,ah,au,bU,cl,d,ir,jr,kK,s,sV,sc,ta,y,zB end
Sim.coldEnv[4643]=function()return BG,G,I,Is,N,R,a,ah,au,bU,d,ed,jL,k1,kR,s,tI,v4,wX,y end
Sim.coldEnv[5667]=function()return A7,Dz,E,G,Ht,I,Iw,N,X,a,ag,ah,al,au,bU,d,fW,ff,jL,jf,jr,kK,ox,s,sd,tB,tI,vA,wU,y,z9,zG,zZz end
Sim.coldEnv[6691]=function()return CD,E,G,Hx,Hy,I,K,M,N,R,X,Z,_,a,aM,ag,ah,ak,al,as,au,b6,bU,bi,cl,d,ed,f6,fX,iF,ir,jL,jr,kK,kR,oM,oo,qS,s,sV,ta,ud,v4,y,zB,zG,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,K,y,E,X,s,_,ak=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,bj,Z,au,aB=s.screens,a.hash,a.clamp,a.money,a.pay
local M,N=math.min,math.max
local R=40
local I={}a.Money=I
local function dK()
local l=a.st
local A=l.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};l.mon=A end
return A
end
local function S()return a.st.hero end
local bi=zCc(4641);
local function cG(l)return a.Story.sums(l)end
local gH=zCc(6730);
local bc=zCc(6731);
a.moneyOdds=bc
local function ef(j)return a.rnd(100)<=j end
local gz=zCc(6732);
local EB=zCc(6733);
local bE=zCc(5188);
local zb=zCc(4642);
local y7=zCc(4643);
local j7=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aM={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local vd=zCc(3332);
local iY=zCc(6734);
I.limit=zCc(3333);
local E1=zCc(6735);
function I.owed()local j=0;for B,J in ipairs(dK().ln)do j=j+J.p end return j end
function I.papers()local A,j=dK(),0;for k,D in pairs(A.own)do local p=A.a[k];if p then j=j+D.n*p.p end end return j end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6736);
local fE=zCc(6737);
local Id=zCc(6738);
local v8 zZz.v80=v8;
local By=zCc(6739);
local kG=zCc(6740);
local zU=zCc(6741);
I.service=zCc(3334);
local GP=zCc(6742);
local d5=zCc(6743);
at.bank=zCc(3335)
local vG=zCc(5387);
local rh=zCc(5388);
local jF=zCc(5389);
local lM=zCc(5390);
local e1=zCc(4609);
local wM=zCc(6744);
I.buy=zCc(6745);
I.sell=zCc(6746);
local bx=zCc(6747);
local jt=zCc(6748);
local b6=zCc(6749);
local G6=zCc(6750);
local Hp=zCc(5391);
local yx=zCc(5392);
local yw=zCc(5393);
local cd=zCc(6751);
local cm=1 zZz.cm1=cm;
at.stock=zCc(5394)
at.paper=zCc(4610)
local Iz=X.by.sell.run
X.by.sell.run=zCc(6752)
local IC=X.by.sell_home.run
X.by.sell_home.run=zCc(6753)
a.on('begin',zCc(2337))local Gp=zCc(6754);
local dy=zCc(6755);
ak.def('sx_meet',{t={'1Uc','1Uc'},x=zCc(6756),
o={{function()return cG(d(-6056))end,zCc(6757)},
{{'1Uh','1Uh'},zCc(6758)},
{{'1Uj','1Uj'},zCc(6759)}}})ak.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6760),o={{function()return cG(d(-6065))end,zCc(6761)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local qh=y.price
local f9=zCc(3128);
local i6=zCc(5189);
y.price=zCc(3129);
local pX=zCc(6762);
local cA=zCc(6763);
local cF=zCc(6764);
local yD=zCc(6765);
local Bf=zCc(6766);
local j9=zCc(6767);
local Fn=zCc(6768);
local m9=zCc(6769);
for B,z in ipairs{'buy','buy_home'}do
local i=X.by[z]local qz,dA=i.test,i.run
i.test=function(b,c,k,h)local p=z=='buy'and h and i6(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qz(b,c,k,h)end
i.run=function(b,c,k,h)local A,L=dK(),c.id*1000+h
local v=A.o[L]local w=v and v.a and qh(c,h)local F=dA(b,c,k,h)A.o[L]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local ny={h={20,30,50},b={40,50,60},g={0}}
local nQ={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local oF=zCc(6770);
local C0=zCc(6771);
function I.own(Q,ap)return ap*ny[Q][1]//100 end
local yo=zCc(6772);
local Bz=zCc(6773);
I.credit=zCc(6774);
I.creditRow=zCc(6775);
at.loan=zCc(4391)
local lc=zCc(6776);
local O=0 zZz.O2=O;
at.owner=zCc(4408)
at.bid=zCc(3336)
at.ads=zCc(3130)
local Ie=zCc(4644);
local kX=zCc(6777);
at.press_man=zCc(4645)
a.on('week',function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local aa,c=q.day,E.town()if A.ln[1]then GP(b,A)end
if A.a then
G6(A)if next(A.own)and e1()and ak.waiting()==0 and bj(q.seed,aa,5,71)%30==0 then
local k=2+bj(q.seed,aa,6,71)%(#A.a-1)if A.a[k].k==2 and not A.a[k].dead then ak.push('sx_tip',{i=k})end
end
end
if next(A.ipo)then Gp(b,A)end
for L,v in pairs(A.o)do
local a6=aa-(v.u or 0)if v.paid then if not v.f and a6>=336 then A.o[L]=nil end
elseif a6>56 then A.o[L]=nil end
end
local C=A.j[c.id]if C and C.r~=0 and(C.hush or 0)<aa and y.has(c,'ads')and a.rnd(6)==1 then
if(C.paid or 0)>aa or C.r>=25 then kX(c,C,true)elseif C.r<=-25 then kX(c,C,false)end
end
end)local function ad(bP,ab,jd)s.dealsMore[#s.dealsMore+1]={bP,ab,jd}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(6778)

Sim.coldEnv[2340]=function()return a end
Sim.coldEnv[3108]=function()return E,G,a,ag,au,bj,d,f9,qh,s,y end
Sim.coldEnv[3364]=function()return E,E1,G,I,Id,M,N,R,S,Z,a,aM,ah,au,cG,d,d5,dK,gz,i6,iY,j7,j9,lc,s,vd,y,zU,zZz end
Sim.coldEnv[3620]=function()return dK end
Sim.coldEnv[4388]=function()return Bf,Bz,C0,E,EB,Fn,G,I,M,S,X,_,a,aM,ah,au,bc,cF,d,d5,gH,i6,j7,lc,m9,nQ,ny,oF,pX,s,y,y7,yD,zb,zZz end
Sim.coldEnv[4644]=function()return E,G,I,Ie,M,N,R,S,Z,_,a,aB,ah,au,bE,bi,bx,cG,d,d5,dK,e1,ef,gH,j7,jF,jt,kX,lM,rh,s,wM,y,y7,yw,yx,zb end
Sim.coldEnv[5156]=function()return a,bE,bj,dK,f9,y end
Sim.coldEnv[5412]=function()return E,G,Hp,K,M,N,R,S,a,aB,ag,ah,au,bj,cd,d,dK,gz,j7,jF,lM,rh,s,vG,wM,y,yw,yx,zZz end
Sim.coldEnv[6692]=function()return Bf,By,Bz,C0,E,G,I,IC,Iz,K,M,N,R,S,X,Z,_,a,aB,aM,ah,ak,au,b6,bi,bj,cA,cF,cG,cd,d,dK,dy,e1,ef,fE,gH,i6,iY,j7,jF,jt,kG,nQ,ny,oF,pX,qh,rh,s,vd,y,yD,yo,zU,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,s,_,ak,X=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local at,Z,G,ah,au,bj,aB=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,N=math.min,math.max
local aC={}a.Biz=aC
local al=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g7()return a.st.day end
local iw=zCc(3349);
local function cd(c,k)
local f=c and c.plots[k]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local V=zCc(3350);
local Gx=zCc(6779);
local DI,j3=' workshop factory plant ',{}
for j,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do j3[z]=37+j end
local tA={'mine','farm','sawmill','fishery','factory'}local function bi(z,j)a.Self.fame(z,j)end
local yl=zCc(3355);
local ac=zCc(6780);
local bE=zCc(6781);
local bc=a.moneyOdds
local cI=zCc(6782);
local dW=zCc(6783);
local b6=zCc(6784);
local ei=zCc(6785);
local function f0()local F={}for L in pairs(q().f)do F[#F+1]=L end
table.sort(F)return F
end
local b4=zCc(6913);
local em=zCc(6914);
local ob=zCc(3345);
local pP=zCc(6915);
local cW=zCc(3343);
local h5=zCc(6916);
local gW=zCc(6917);
local sR=zCc(6918);
local gf=zCc(6919);
local jl={s=4,p=5,l=8,d=5,w=5}local CR=zCc(6920);
aC.pct=zCc(6921);
local kL=y.yield
y.yield=zCc(6922);
local aN=zCc(6923);
local AG=zCc(6924);
local az=zCc(6925);
local cl=zCc(6926);
local ctx=zCc(6927);
local ra=zCc(6928);
local e_=zCc(6929);
local bl=zCc(6930);
local DA={[5]='bribe',[34]='extortion',[32]='bribe'}local aS
local sm=zCc(6931);
local F9=zCc(6932);
local dn=zCc(6933);
aC.apply=dn
local t7=zCc(6934);
local u9=zCc(6935);
local aW=zCc(6936);
local mu={}for j=1,4 do mu[j]={function(i)return aW(i,j)end,function(i)return t7(i,j)end}end
ak.def('bz',{t=function(i)return G(al:get(i.k).t)end,x=function(i)return cl(G(al:get(i.k).x),i)end,who=az,o=setmetatable({},{__index=zCc(6937)})})aS=zCc(6938)
local eq=zCc(6939);
local H1=zCc(6940);
local mg=zCc(6941);
local aK=zCc(6942);
local Il=zCc(6943);
local E0=zCc(6944);
local IJ=zCc(2338);
local function mj(li)local l=q()for B,c in ipairs(li and{li}or a.st.towns)do
for k,f in ipairs(c.plots)do
local L=c.id*1000+k
if l.f[L]and(l.f[L].k~=f&63 or not cd(c,k))then l.f[L]=nil end
if cd(c,k)then ac(L)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
mj()for B,L in ipairs(f0())do
local c,k,g,x=V(L)if x and y.stageOf(c.plots[k])~=1 then E0(L,x,c,k,g)end
end
IJ(l,b,g7())end)local kc=zCc(6945);
aC.build=kc
function aC.start(c,k)ac(c.id*1000+k)end
local function d6(c,Q,V)return function()s.go('project',{t=c.id,at=V,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aP=zCc(3117);
local hP=zCc(6946);
local qN='0123456789!#&/:;<=>@_{|}~,'local DF={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qM={}for j=1,#qN do qM[qN:sub(j,j)]=j end
aC.of=zCc(4186);
aC.alias=zCc(6947);
aC.room=zCc(6948);
aC.fitting=zCc(6949);
aC.cells=zCc(6950);
aC.rooms=zCc(6951);
local cF=zCc(6952);
local IX=zCc(6953);
local k7=zCc(6954);
local j9=zCc(6955);
local ID=zCc(6956);
local IA=zCc(6957);
local l1=zCc(6958);
local gc=zCc(6959);
local yc=zCc(3346);
at.biz=zCc(3344)
at.biz_one=zCc(3352)
at.biz_rival=zCc(3358)
at.biz_gear=zCc(3351)
local function Ft()aC.br=aC.br%5+1 end
at.biz_open=zCc(3356)
at.biz_big=zCc(3347)
at.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5190)

Sim.coldEnv[2341]=function()return M,N,Z,a,aS,al,au,b6 end
Sim.coldEnv[3109]=function()return K,a,d,y end
Sim.coldEnv[3365]=function()return AG,CR,E,Ft,G,IA,ID,IX,M,N,S,V,_,a,aC,aN,aP,ag,al,au,b4,bE,bc,bj,cF,cW,cd,d,d6,e_,eq,f0,g7,gW,gc,gf,h5,hP,iw,j3,j9,k7,l1,mj,ob,q,s,tA,y,yc,yl end
Sim.coldEnv[4133]=function()return cd,q end
Sim.coldEnv[5157]=function()return ac,cW,cd,d,s,y end
Sim.coldEnv[6693]=function()return DI,Gx,M,N,S,a,aB,aC,au,bj,cd,d,dW,iw,q,y,yl end
Sim.coldEnv[6949]=function()return AG,CR,DA,DF,E,F9,G,H1,Il,M,N,S,V,X,Z,_,a,aB,aC,aK,aN,aS,ac,ag,ah,ak,al,au,az,b4,b6,bE,bi,bj,bl,cI,cW,cd,cl,ctx,d,dW,dn,e_,ei,em,g7,gW,gf,hP,iw,j3,jl,kL,mg,mu,ob,pP,q,qM,qN,ra,s,sR,sm,tA,u9,y end
end

end}
