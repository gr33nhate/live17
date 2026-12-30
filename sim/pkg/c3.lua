return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d=a.L
a.FORMAT,a.STEPS=1,{}local o7='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'local na={}for k=1,64 do na[o7:byte(k)]=k-1 end
local uz={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function Gu(i,e)return tostring(i)<tostring(e)end
local function vy(w,j,dV,F)local nU,A={},0
F[#F+1]='#'..dV..j..':'for k=1,j do
local h=w[k]for g=dV-1,0,-1 do A=A+1;nU[A]=o7:byte((h>>6*g&63)+1)end
if A>=64 or k==j then F[#F+1]=string.char(table.unpack(nU,1,A));A=0 end
end
end
local function cT(w,F,kc)
if#F>=192 then
a.room()kc[#kc+1]=table.concat(F)for k=#F,1,-1 do F[k]=nil end
end
local nf=type(w)if nf=='number'then F[#F+1]=string.format('%d',w)elseif nf=='boolean'then F[#F+1]=w and'T'or'F'elseif nf=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',uz)..'"'
elseif nf=='table'then
local j,al=0,0
while true do
local h=w[j+1]if h==nil then break end
j=j+1
al=al and math.type(h)=='integer'and h>=0 and h<16777216 and(h>al and h or al)end
local fX
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=j)then fX=fX or{};fX[#fX+1]=g end end
if not fX then
if j==2 and w[1]==w[2]and type(w[1])=='string'and w[1]:find('^\11...$')then F[#F+1]='@'..w[1]:sub(2);return end
if j>=6 and al then return vy(w,j,al<4096 and 2 or 4,F)end
end
F[#F+1]='{'for k=1,j do
if k>1 and w[k]==w[k-1]and type(w[k])=='string'then F[#F+1]='='else cT(w[k],F,kc)end
F[#F+1]=','end
if fX then
table.sort(fX,Gu)for B,g in ipairs(fX)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='
cT(w[g],F,kc);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..nf)end
end
function a.dump(w)a.room()local F,kc={},{}cT(w,F,kc)a.room()local d9=table.concat(F)if#kc==0 then return d9 end
kc[#kc+1]=d9
F=nil
a.room()return table.concat(kc)end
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
local fz=l:sub(k+1,p-1)if fz:find('\\',1,true)then fz=fz:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fz,p+1
end
C=p+2
end
elseif o=='@'then
local dQ='\11'..l:sub(k+1,k+3)
return{dQ,dQ},k+4
elseif o=='#'then
local dV,bX,V=l:match('^([24])(%d+):()',k+1)dV,bX=tonumber(dV),tonumber(bX)local c,c0={},V+dV*bX
assert(c0<=#l+1,'a list is cut short')local j=0
while V<c0 do
if dV==2 then
local i,e=l:byte(V,V+1)
j=j+1;c[j]=na[i]<<6|na[e]else
local i,e,v,u=l:byte(V,V+3)j=j+1;c[j]=na[i]<<18|na[e]<<12|na[v]<<6|na[u]end
V=V+dV
end
return c,c0
elseif o=='T'then return true,k+1
elseif o=='F'then return false,k+1
else
local i,e=l:find('^-?%d+',k)
return assert(math.tointeger(l:sub(i,e))),e+1
end
end
function a.parse(l,aR,as)local c,k=d3(l,aR or 1)assert(k==(as or#l)+1,'trailing save data')return c
end
local lE,nw,o2='sim.txt','simb.txt','simhead.txt'local ql,kV,iU zZz.iU0=iU;zZz.ql1=ql;zZz.kV2=kV;
local function kC(ab)
a.room()local W,l,a3=pcall(ctx.storage.read,ctx.storage,ab)if not W and a.short(l)or W and l==nil and a3=='out_of_memory'then
a.relief()W,l=pcall(ctx.storage.read,ctx.storage,ab)end
if W and type(l)=='string'then return l end
end
function a.writeFile(ab,jo)
if not jo then return false end
local gh=ctx.storage
local W,fM,a3=pcall(gh.write,gh,ab,jo)if not W or fM==false or fM==nil and a3 then return false end
if gh.size then
local dZ,j=pcall(gh.size,gh,ab)if dZ and j then return j==#jo end
end
return kC(ab)==jo
end
local function ys(l,j,aR,as)local w,k=j,aR or 1
as=as or#l
while k+15<=as do
local i,e,o,v=string.unpack('<i4i4i4i4',l,k)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
k=k+16
end
for C=k,as do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local p5=zCc(5384);
local t9=zCc(5385);
local fj=zCc(6502);
local xi='a save of a newer version'local ug=zCc(6503);
local mO zZz.mO3=mO;
local function Av()return a.st and a.st.day*1440+a.st.min end
local Cv=zCc(6504);
a.saved=zCc(5386);
local function wt()
local b=a.st.hero
zZz.iU0={v=a.FORMAT,name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local jo=a.dump(zZz.iU0)if kC(o2)~=jo and not a.writeFile(o2,jo)then
pcall(ctx.storage.remove,ctx.storage,o2)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5381);
function a.prepareSave()if zZz.kV2 or not(ctx and ctx.storage)then return end
local i,x,e,t=t9()if p5(i)then zZz.kV2=fj(i)and x or t
elseif e then zZz.kV2=t end
end
function a.sealed(fz,j)return'S2'..fz..'\n!'..ys(fz,j)..'\n#'..j end
local function yy(fz)a.prepareSave()local k7=zZz.kV2==nw and lE or nw
local j=zZz.ql1+1
if not a.writeFile(k7,a.sealed(fz,j))then return false end
zZz.ql1,zZz.kV2=j,k7
return true
end
local function Bz()a.st.build=a.ver
local fz=a.dump(a.st)a.collect()return yy(fz)end
local y2=zCc(6505);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ev=a.Log and a.Log.clock()local W,fM=pcall(a.fire,'beforeSave')if W then W,fM=pcall(Bz)end
if not W and a.short(fM)or W and not fM and a.POOL<2500 then a.relief();W,fM=pcall(Bz)end
if not W or not fM then return y2(fM)end
a.saveError,zZz.mO3=nil,Av()wt()a.fire('saved')if a.Log then a.Log.took('save',ev);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5175);
local zM=zCc(6506);
a.restore=zCc(6507);
a.load=zCc(6508);
a.forget=zCc(6509);

Sim.coldEnv[3360]=function()return a,kC end
Sim.coldEnv[5152]=function()return a end
Sim.coldEnv[5408]=function()return a,kC,lE,nw,o2,p5,t9,zZz end
Sim.coldEnv[6432]=function()return Av,Cv,a,d,fj,kC,lE,nw,o2,p5,t9,ug,wt,xi,y2,ys,yy,zM,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at=s.screens
local M,N,Y=math.min,math.max,a.clamp
local fl={}a.Things=fl
local h9={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local kN=a.data(727,79,79,nil)local D1=a.data(806,11,11,nil)local g9=a.data(817,18,18,nil)local nD=a.data(835,20,20,nil)local wZ={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xH={'12d','12d'}
local Dt={[0]=0,8,18,40,65}local dl=#h9
local n_=1 zZz.n_0=n_;
local function da()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function j7()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aF(k)return a.T(nD:get(k))end
local ih=zCc(5419);
local function lX(z,x)return h9[z]:find(x,-9)~=nil end
local function lt(z)return h9[z]and h9[z]:match('o(%w)')end
local function ab(z)return a.T(kN:get(z)[1])end
local function kd(j)return j%10==0 and tostring(j//10)or j//10 ..'.'..j%10 end
local function aE(z)local j=a.st.hero.things;j=j and j[z];return type(j)=='number'and j or 0 end
local function h6(z)local e,t,l=j7(),da(),lt(z)if not l or aE(z)<=0 or t.off[z]then return false end
for g in pairs(e)do if g<z and aE(g)>0 and not t.off[g]and lt(g)==l then return false end end
return true
end
local f_=zCc(3135);
local nX=zCc(3136);
local fh=zCc(3137);
local gk=zCc(6510);
local b5=zCc(6511);
local ew=zCc(6512);
local function iV(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bw(bO,i)a.news(bO,0,i)end
local ml
local function la(c)local q=a.st
if ml and ml.t==c.id and ml.day==q.day and ml.seed==q.seed then return ml end
local bM=y.pop(c)local B,m=K.xy(c.cells[1])local gL=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
ml={t=c.id,day=q.day,seed=q.seed,cls=bM<150 and 1 or bM<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//K.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gL,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return ml
end
local function gW()return a.year()*12+a.month()end
local function Ah(c,z,ah)return ah.made and lX(z,'M')and a.hash(c.id,z,7)%3==0 end
local hw=zCc(5155);
local bp=zCc(5420);
local c4=zCc(5156);
local sk=zCc(5157);
local cF=zCc(5158);
local cz=zCc(5421);
local pg=zCc(5165);
local Iq=zCc(5166);
local dg=zCc(5159);
local CF=zCc(6513);
local E0=zCc(6514);
function fl.fx(ar,c)a.Self.apply(ar,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iw=zCc(6515);
local FD=zCc(6516);
function fl.pack(bV)da().bag=N(da().bag,bV)end
function fl.has(z)return aE(z)>0 end
fl.worn,fl.give,fl.take,fl.name=h6,b5,ew,ab
fl.bonus=zCc(5664);
function fl.mech()return da().mech end
a.on('week',zCc(2327))a.on('night',function(b8)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if b8=='street'and aE(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cR=b.ill
if cR and cR.days==0 and cR.sev==1 and a.winter()and(h6(17)or aE(29)>0 or aE(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local j=q.news[1]if j and j[3]==E.illNews[1]then j[3],j[4]=xH[1],xH[2]end
end
end)local IF=X.by.shift.run
X.by.shift.run=zCc(6517)
local EH=X.by.apply.run
X.by.apply.run=zCc(5665)
local rF=zCc(6518);
local mi=zCc(6519);
function fl.worth()local j,o=0,0;for B,w in ipairs(da().cars)do j,o=j+mi(w),o+1 end return j,o end
local function IC()return da().mech>=20 end
local fT=zCc(6520);
local f2=zCc(6521);
local m0=zCc(6522);
local hq zZz.hq1=hq;
local vs=zCc(3372);
local E_=zCc(6657);
local It=zCc(6658);
local h1=zCc(6659);
local Ip=zCc(6660);
fl.unable=zCc(6661);
fl.ride=zCc(6662);
local xG={cond='c',fuel='fuel',town='t'}fl.vehicle=zCc(5431);
local H9=zCc(6663);
fl.fixCost=zCc(6664);
local uR=X.by.go.run
X.by.go.run=zCc(6665)
aj.def('th_break',{t={'13F','13F'},x=zCc(6666),o={{zCc(6667),
zCc(6668),can=zCc(6669)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6670),can=zCc(6671)},{{'13P','13P'},function()
m0(150)return d(-4314)
end}}})local cc=zCc(5167);
local function hW(m,b)s.round(8,m,464,b,10)end
local qh=zCc(3373);
local function gH(h,m,l,r)local j=(a.zh or s.width(l,16)>r)and 14 or 16;s.text(h,m,s.clip(l,j,r),j)end
local IE=zCc(5160);
local Js=zCc(6672);
at.shop=zCc(5161)
at.bag=zCc(3138)
at.th_store=zCc(5418)
local Go=zCc(3374);
at.cars=zCc(3375)
at.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=la(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5187)
s.personMore[#s.personMore+1]=zCc(6673)

Sim.coldEnv[2337]=function()return E,K,M,N,Y,a,aE,bw,da,ew,fl,gW,h6,iV,ih,j7,kN,lX,la end
Sim.coldEnv[3105]=function()return Dt,E,FD,a,aE,aF,cc,d,da,f_,fh,g9,h6,h9,hW,iV,ih,iw,j7,kN,kd,lX,la,lt,nX,s end
Sim.coldEnv[3361]=function()return D1,E,E_,Go,IC,K,M,N,a,aF,cc,d,da,g9,gH,hW,la,qh,s,vs,zZz end
Sim.coldEnv[3873]=function()return E,H9,Ip,It,K,M,a,aE,cc,d,da,ew,g9,h1,hW,la,mi,rF,s,y end
Sim.coldEnv[5153]=function()return Ah,E,IE,Iq,Js,N,Y,a,aE,b5,bp,c4,cF,cc,cz,d,da,dg,dl,ew,f_,fh,fl,gH,gW,gk,h6,h9,hW,iV,ih,iw,kN,kd,la,lt,pg,qh,s,sk,wZ,y,zZz end
Sim.coldEnv[5409]=function()return E,a,aE,ab,b5,cc,d,da,dl,ew,g9,gW,gk,h6,h9,hw,iV,j7,la,nX,xG end
Sim.coldEnv[5665]=function()return E,EH,M,a,aE,d,fl,j7,kN end
Sim.coldEnv[6433]=function()return CF,E,IF,K,M,N,X,Y,a,aE,aF,ag,b5,bw,cF,d,da,ew,f_,fh,fl,g9,gW,gk,h6,iV,ih,j7,kN,lX,lt,y end
Sim.coldEnv[6689]=function()return CF,E,E0,K,M,X,Y,a,aE,aF,ab,aj,bw,c4,cc,d,da,ew,f2,fT,fl,g9,gH,h6,h9,hW,ih,kN,lX,m0,mi,nX,qh,rF,s,uR,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at,Y,ai,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function S()return a.st.hero end
local j2=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local e5=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aL=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local s9={'heart','tb','ulcer','tumor','sugar','back'}local kT={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local pE=0 zZz.pE0=pE;
local aK=zCc(4679);
local aB=zCc(2328);
local ed=E.employer
local cF=zCc(3592);
local cV=zCc(6674);
local function aJ(z,eL,ab,c)c.id,c.cat,c.name=z,eL,ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
X.list[#X.list+1]=c
X.by[z]=c
end
local cq=zCc(3593);
local dv=zCc(5146);
setmetatable(E.CAUSE,{__index=function(B,g)return e5:get('cause')[g]end})aC.kill=zCc(6675);
local ob=zCc(6676);
aC.catch=zCc(6677);
local bc=zCc(6678);
local c4=zCc(6679);
aC.hurt=zCc(6680);
aC.maim=zCc(6681);
aC.road=zCc(6682);
local function xT()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fB=zCc(3360);
aJ('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cF()end,
run=zCc(6683)})aJ('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5212),run=zCc(6684)})local Di=600
local rv=zCc(3594);
aJ('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6685)})aJ('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6686)})aJ('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6687)})aJ('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aJ('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6688)})
aJ('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6689)})do
local i=X.by.doctor
local qu=i.test
i.test=function(b,...)return qu(b,...)or cF()end
end
local hT=zCc(2329);
local ar=zCc(2330);
local E2=zCc(4680);
local dy=zCc(2331);
local qT={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do aj.def(z,setmetatable({id=z},qT))end
for B,g in ipairs(kT)do aj.def('te_'..g,setmetatable({id='te_'..g},qT))end
function aC.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aC.lived(g,j)local o=aC.temper().c;o[g]=(o[g]or 0)+(j or 1)end
aC.has=zCc(6690);
aC.give=zCc(6691);
local Ef={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aC.points=zCc(6692);
aC.odds=zCc(4906);
aC.try=zCc(4907);
local function bi(b)return b.fame and b.fame[b.town]or 0 end
local bX=zCc(2332);
local Ic=zCc(5150);
local I6=zCc(2333);
local zy=zCc(3907);
local Bv=zCc(4682);
local function L(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nk(w,i)if type(w)=='function'then return w(i)end return G(w)end
local xk={'19U','19U'}local CC=zCc(4683);
local v_=at.scene
at.scene=zCc(4684)
local HW=aj.push
function aj.push(z,i)local q=a.st
local aX,v=q and q.habit,aj.defs[z]local u=aX and not aX.off and v and q.hero and not q.hero.dead and not aC.busy and aX.on[L(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aY=D and nk(D[1],i)or''local fj,fH=aY:match('%$(%d+)%.?(%d*)')local O=fj and tonumber(fj)*100+(tonumber(fH)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and O*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return HW(z,i)end
at.habits=zCc(3908)
aC.craftName=zCc(5645);
aC.craftPair=zCc(6693);
local function ua(g)return a.Work.craftId(g)end
aC.jobCraft=ua
function aC.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aC.craftBonus=zCc(5646);
local g0=zCc(6694);
aC.gain=zCc(6695);
do
local i=X.by.shift
local sz=i.run
i.run=function(b,c,k,h)local bA,g=ed(b)local T,Gc=b.job,b.hurt.work or 0
local av=sz(b,c,k,h)if b.dead or b.job~=T then return av end
local z=ua(g)local cv=aC.craft(z)aC.gain(z,math.max(10,40-cv//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>Gc then
if ai(100)<=1 then
aC.kill('work',{'19e','19e'})return av
end
local O=math.min(E.pay(c,T.tier,T.plot),c[bA[2]])if O>0 then a.pay(bA,'hero',O,'wages')end
av=aC.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ah(d(-4713),a.money(O))if ai(100)<=(T.tier==1 and 7 or 4)then
local Q=b.inj and b.inj.k
av=aC.maim(Q=='burn'and'eye'or Q=='leg'and'leg'or'arm',{'19g','19g'})end
end
return av
end
local cM=X.by.go
local uR=cM.run
cM.run=function(b,...)local A=a.st.min
local av=uR(b,...)local f6=aC.road(a.st.min-A)return f6 and f6~=''and av..' '..f6 or av
end
end
at.crafts=zCc(3608)
local qR,mm={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local hq=zCc(5402);
local z5=zCc(6696);
aJ('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5403),run=zCc(6697)})aJ('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5213),run=zCc(6698)})
for cv=1,3 do
local i=X.by['study'..cv]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cv then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=z5
end
at.study=zCc(5404)
aC.near=zCc(3598);
do
local eL=at.cat
at.cat=function(o)if o=='study'then return at.study()elseif o=='care'then return at.body()end return eL(o)end
end
local wR={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fh=zCc(3361);
aC.cover=zCc(6699);
do
local ri,sz=X.can,X.run
X.can=function(i,k,h)
if not wR[i.id]then return ri(i,k,h)end
local b=S()local j=fh()b.cash=b.cash+j
local am,Q=ri(i,k,h)b.cash=b.cash-j
return am,Q
end
X.run=function(i,k,h)if not wR[i.id]or X.can(i,k,h)then return sz(i,k,h)end
local b=S()local ap
if i.id=='cure'then local u=b.ail and b.ail[h];ap=u and c4(h,u.s)or 0
else ap=X.costOf(i,E.town(),X.place(i,k))or 0 end
local cc=aC.cover(ap)local W,av,Q=sz(i,k,h)if W and cc~=''then av=(av or'')..cc;a.note(av)end
return W,av,Q
end
end
local Do={'body','clinic','care'}local uY=zCc(3599);
at.clinic=zCc(3600)
at.body=zCc(3362)
at.care=zCc(3369)
at.temper=zCc(5410)
s.selfMore=s.selfMore or{}
at.self=zCc(5147)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aC.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local Hf=E.night
function E.night(b8)local b,ix=S(),a.weekday()local o,Cl=b.course,b.energy
if o and ix>=2 and ix<=4 and not b.jail and not b.army then
if b8~='ward'and(o.kind>3 or not a.st.way and b.town==o.town and hq(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then z5(b)
else o.miss=o.miss+1 end
end
Hf(b8)if b.dead then return end
local c8,aa=aC.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,u in pairs(b.ail or{})do if u.s>=2 and not ob(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(Cl<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(ai(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if ai(1000000)<=a.risk(2)then return aC.kill('luck',e5:get('luck')[ai(4)])end
if b.jail or b.army or aj.waiting()>0 or aa-(c8.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cJ=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and Cl<=18
if cJ and aa-(c8.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and aj.push('care_'..g,{})then
c8.care[g],c8.any=aa,aa
return
end
end
end
local function JO(b,g)local i,cJ=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cJ and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wK=E.newYear
E.newYear=zCc(6700);
local ak=a.Day
local e2=ak.one
function ak.one()if not aC.stop and aj.waiting()==0 then e2()end end

Sim.coldEnv[2338]=function()return E,G,I6,Ic,JO,R,S,Y,a,aB,aC,aK,aL,ai,aj,ar,bX,bi,cF,cV,e5,ed,hT,kT,ob,s,s9,xT,y,zZz end
Sim.coldEnv[3362]=function()return E,G,S,X,a,ah,bc,c4,cF,cq,d,dv,e5,ed,fB,ob,s,s9,uY,xT,y end
Sim.coldEnv[3618]=function()return Di,Do,E,G,K,S,X,a,aC,ah,cF,cq,d,e5,g0,rv,s,uY,y end
Sim.coldEnv[3874]=function()return a,aj,d,nk,zy end
Sim.coldEnv[4642]=function()return Bv,CC,E,E2,G,L,R,S,a,aC,aK,ah,aj,bi,d,dy,j2,v_,xk,y,zy,zZz end
Sim.coldEnv[4898]=function()return E,Y,aC,ai end
Sim.coldEnv[5154]=function()return E,G,aC,aL,ah,ai,cF,d,dv,kT,s end
Sim.coldEnv[5410]=function()return E,G,R,S,a,aB,aC,aL,ag,ah,cq,d,dv,e5,ed,hq,kT,mm,qR,s,y end
Sim.coldEnv[5666]=function()return G,aC,e5,ua end
Sim.coldEnv[6690]=function()return E,Ef,G,R,S,Y,a,aB,aC,aL,ah,ai,bc,c4,cV,d,e5,ed,hq,mm,qR,rv,wK,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,X,s,_,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,Y,N,M,ah,G,au=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cU,ei,rO,cm=nil,0,nil,1 zZz.cm0=cm;zZz.cU1=cU;zZz.ei2=ei;zZz.rO3=rO;
local tz=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and tz:get(g.id)return n and n[1]or 10
end
local wS=a.data(962,8,8,nil)
local qN=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local w4=a.data(986,16,16,nil)local w3={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aL=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local s8=a.data(1007,21,21,nil)local iD=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bS()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local tG=zCc(5647);
function I.resetTab()zZz.cm0=1 end
local function jK(c,bt)local g=y.at(c,bt);return g and tz:get(g.id),g end
local Dp={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5648);
I.title=zCc(5649);
I.postName=zCc(5650);
local fS=zCc(5651);
local ed=E.boss
local b5=zCc(3892);
local function AY(b,bV)return Y((b.skill-ag.tier[bV].skill)//3,0,25)end
local kI=zCc(3605);
I.shiftPay=zCc(6701);
I.weekPay=kI
I.week=bS
local oj=zCc(3893);
local bi=zCc(6702);
local jp=zCc(5666);
local ar=zCc(6703);
local f2=zCc(3894);
local D9='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fT=zCc(3895);
I.caught=zCc(6704);
local oH=zCc(3896);
local ck=zCc(6705);
local B_
local function gY(k)return{function(i)return ck(G(iD:get(i.id).o[k][1]),i)end,function(i)
local D=iD:get(i.id).o[k]local b=a.st.hero
local u,av,A2=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),au(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,av=D.bad,D.bt end
if D.act then A2=B_(D.act,i)end
local l=u and ar(u)or''av=A2..(av and ck(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local ji={gY(1),gY(2),gY(3)}for j=1,3 do
local D={}for k=1,j do D[k]=ji[k]end
aj.def('wk'..j,{t=zCc(6706),x=zCc(6707),o=D})
end
I.happen=zCc(2335);
local BK=X.by.shift
local Hr=BK.run
BK.run=zCc(6708)
local vu=E.unfit
E.unfit=zCc(5652);
local dM=X.by.apply
local sb,Hm=dM.test,dM.run
dM.test=zCc(5653)
dM.run=zCc(5667)
local Be=X.by.raise
local Hq=Be.run
Be.run=zCc(6709)
local Hp=E.night
function E.night(b8)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cQ=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
Hp(b8)if cQ>0 and q.day%7==6 then zZz.ei2=zZz.ei2+cQ end
end
local zA=zCc(6710);
I.hard=zCc(6711);
local vs=zCc(3889);
local zr=zCc(3886);
local bx=zCc(3890);
local zq=zCc(3897);
at.gigs=zCc(3891)
local ip=zCc(6712);
local sT=zCc(6713);
local Ct=zCc(6714);
B_=zCc(6715)
local zv=zCc(6716);
local Jm=zCc(6717);
local Jl=zCc(6718);
at.mission=zCc(4397)
local kQ={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local Ik=zCc(6719);
local vZ=zCc(6720);
local ub=zCc(6721);
local Bw=zCc(6722);
local k0=zCc(6723);
at.run=zCc(4675)
local wP={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local Io=zCc(5670);
at.work_done=zCc(5671)
local fa=zCc(5654);
local je=zCc(5655);
local z2=zCc(5656);
at.work=zCc(5657)
local sa=s.go
function s.go(ab,cK)local q=a.st
local b=q and q.hero
local T=b and b.job
if ab=='trip'and T and type(cK)=='number'and T.town==b.town and cK~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then ab='job_leave'end
return sa(ab,cK)end
at.job_leave=zCc(4353)
local ak=a.Day
local yt=zCc(3872);
a.on('load',yt)a.on('begin',function()yt()a.st.wk=nil
end)local mJ zZz.mJ4=mJ;
local Hw=zCc(6724);
aj.onward=Hw
aj.left=zCc(6725);
function aj.halt()zZz.mJ4=nil end
a.on('clear',aj.halt)
local EW=zCc(6726);
local function gQ(n,c0)local b,r=a.st.hero,bS()zZz.mJ4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=c0,zZz.ei2,a.tongueNo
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
if not a.saveError then a.note((c0 and c0..' 'or'')..a.dateText()..' · '..a.Funds.signed(n.diff)..(n.done>0 and d(-5806)or''))end
return
end
local al=s.stack[#s.stack]if not c0 and r.rem>0 and aj.waiting()>0 then
if al[1]=='week_report'and#s.stack>1 then s.back();al=s.stack[#s.stack]end
zZz.mJ4={st=a.st,top=al[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not c0 and n.want==7 and r.rem<=0 then
if al[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(EW(n))end
elseif al[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function pc(q,n)if q~=a.st then return end
local b,r,aC=q.hero,bS(),a.Body
local c0
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
for B=1,M(n.want-n.n,7)do
if aj.waiting()>0 or q.story and q.story.pend and not q.story.off then
c0=d(-5807);break
end
local aa,cR,T,ae=q.day,b.ill,b.job,b.home
if n.want>1 then
local f=a.Plan.get()
if f.auto and cR then
local i=X.by.doctor
if cR.sev==2 or b.army or b.jail or q.way or X.can(i)or b.cash-X.costOf(i,E.town(),X.place(i))<f.floor or not X.run(i)or b.ill then
c0=d(-5808);break
end
n.visits=(n.visits or 0)+1
if aj.waiting()>0 or b.dead then break end
end
if f.quiet then a.Plan.running=n end
end
if a.Plan.running then
local W,a3=pcall(ak.one)a.Plan.running=nil
if not W then error(a3)end
else ak.one()end
n.n=n.n+q.day-aa
c0=b.dead and''or q.day==aa and d(-5809)
or b.ill and(not cR and(n.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and n.want>1)and d(-5810)or T and not b.job and d(-5811)or ae and not b.home and d(-5812)
or b.food<=0 and d(-5813)or zZz.rO3 or aC.stop~=''and aC.stop or(n.want>1 and a.Plan.stop(b))or nil
if not c0 and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
c0=d(-5814)
end
if c0 or aj.waiting()>0 or b.army or q.way then break end
end
aC.stop=nil
if c0 or n.n>=n.want or aj.waiting()>0 or b.army or q.way then return gQ(n,c0)end
n.paid=zZz.ei2
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function kD()if s.busyGo~=kD then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local W,a3=a.Log.call('plan',pc,q,n)if not W then a.err=a3;a.note(tostring(a3))end
if not s.busy and not b.dead then a.Story.tick();aj.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,kD
if ctx.after then
local W,w,a3=pcall(ctx.after,ctx,30,kD)if W and w~=false and not a3 then return end
end
kD()end
function ak.live(j,kD)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or j<=0 then return end
zZz.ei2,zZz.rO3,a.Body.stop=0,nil,nil
local r=bS()
local n=kD and(r.pending or r.report)if n and n.want-n.n==j and n.day+n.n==q.day then
zZz.ei2=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,j),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
pc(q,n)end
local ot=zCc(6727);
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
sT(o)if not o.on then
if aa>o.s+3 then r.trip=nil end
elseif b.town==o.c and aa-1<=o.e then
b5(ed()or'world',o.m,'trip')if aa%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=aa-1
a.Career.shift(b,q.towns[T.town],aa-1)end
if o.d~=aa-1 then o.p=o.p+1 end
end
if aa==o.e then zZz.rO3=d(-5846)end
elseif aa>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or aa>n.day+5 then r.run=nil else b5(ed()or'world',40,'trip')end
end
end)local gD=s.dealsMore
gD[#gD+1]={{'1Od','1Od'},'gigs'}gD[#gD+1]={{'1QJ','1QJ'},'week_plan'}gD[#gD+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2339]=function()return E,I,K,M,N,R,_,a,aL,aj,au,b5,bS,iD,jK,qN,y end
Sim.coldEnv[3619]=function()return AY,E,N,a,y end
Sim.coldEnv[3875]=function()return D9,E,G,I,M,N,R,X,Y,a,ah,au,b5,bS,bi,bx,d,f2,fS,fT,jK,jp,oH,oj,qN,s,vs,w3,w4,y,zq,zr,zZz end
Sim.coldEnv[4387]=function()return E,G,I,Jl,Jm,N,a,aL,ah,au,bS,ck,d,ip,jp,kI,s,s8,sT,sa,y,zv end
Sim.coldEnv[4643]=function()return Bw,G,I,Ik,N,R,a,ah,au,bS,d,ed,jK,k0,kQ,s,tG,vZ,wS,y end
Sim.coldEnv[5667]=function()return AY,Dp,E,G,Hm,I,Io,N,X,a,ag,ah,ak,au,bS,d,fS,fa,jK,je,jp,kI,ot,s,sb,tG,tz,vu,wP,y,z2,zA,zZz end
Sim.coldEnv[6691]=function()return Ct,E,G,Hq,Hr,I,K,M,N,R,X,Y,_,a,aL,ag,ah,aj,ak,ar,au,b5,bS,bi,ck,d,ed,f2,fT,iD,ip,jK,jp,kI,kQ,oH,oj,qN,s,s8,sT,ub,vZ,y,zA,zv,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,K,y,E,X,s,_,aj=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,bj,Y,au,aB=s.screens,a.hash,a.clamp,a.money,a.pay
local M,N=math.min,math.max
local R=40
local I={}a.Money=I
local function dH()
local l=a.st
local A=l.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};l.mon=A end
return A
end
local function S()return a.st.hero end
local bi=zCc(4641);
local function cG(l)return a.Story.sums(l)end
local gI=zCc(6728);
local bc=zCc(6729);
a.moneyOdds=bc
local function ef(j)return a.rnd(100)<=j end
local gv=zCc(6730);
local Es=zCc(6731);
local bE=zCc(5188);
local y5=zCc(4642);
local y1=zCc(4643);
local j6=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aL={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local va=zCc(3332);
local iW=zCc(6732);
I.limit=zCc(3333);
local ET=zCc(6733);
function I.owed()local j=0;for B,J in ipairs(dH().ln)do j=j+J.p end return j end
function I.papers()local A,j=dH(),0;for k,D in pairs(A.own)do local p=A.a[k];if p then j=j+D.n*p.p end end return j end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6734);
local fI=zCc(6735);
local H5=zCc(6736);
local v2 zZz.v20=v2;
local Bo=zCc(6737);
local kF=zCc(6738);
local zN=zCc(6739);
I.service=zCc(3334);
local GI=zCc(6740);
local d5=zCc(6741);
at.bank=zCc(3335)
local vA=zCc(5387);
local rd=zCc(5388);
local jE=zCc(5389);
local pa=zCc(5390);
local eZ=zCc(4609);
local wH=zCc(6742);
I.buy=zCc(6743);
I.sell=zCc(6744);
local bx=zCc(6745);
local js=zCc(6746);
local b5=zCc(6747);
local G_=zCc(6748);
local Hi=zCc(5391);
local yr=zCc(5392);
local yq=zCc(5393);
local cl=zCc(6749);
local cm=1 zZz.cm1=cm;
at.stock=zCc(5394)
at.paper=zCc(4610)
local Ir=X.by.sell.run
X.by.sell.run=zCc(6750)
local Iu=X.by.sell_home.run
X.by.sell_home.run=zCc(6751)
a.on('begin',zCc(2337))local Gg=zCc(6752);
local dw=zCc(6753);
aj.def('sx_meet',{t={'1Uc','1Uc'},x=zCc(6754),
o={{function()return cG(d(-6056))end,zCc(6755)},
{{'1Uh','1Uh'},zCc(6756)},
{{'1Uj','1Uj'},zCc(6757)}}})aj.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6758),o={{function()return cG(d(-6065))end,zCc(6759)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local qb=y.price
local f5=zCc(3128);
local i4=zCc(5189);
y.price=zCc(3129);
local pR=zCc(6760);
local cA=zCc(6761);
local cF=zCc(6762);
local yx=zCc(6763);
local A5=zCc(6764);
local j8=zCc(6765);
local Fe=zCc(6766);
local m3=zCc(6767);
for B,z in ipairs{'buy','buy_home'}do
local i=X.by[z]local qu,dy=i.test,i.run
i.test=function(b,c,k,h)local p=z=='buy'and h and i4(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qu(b,c,k,h)end
i.run=function(b,c,k,h)local A,L=dH(),c.id*1000+h
local v=A.o[L]local w=v and v.a and qb(c,h)local F=dy(b,c,k,h)A.o[L]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local nt={h={20,30,50},b={40,50,60},g={0}}
local nL={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local oA=zCc(6768);
local CR=zCc(6769);
function I.own(Q,ap)return ap*nt[Q][1]//100 end
local yi=zCc(6770);
local Bp=zCc(6771);
I.credit=zCc(6772);
I.creditRow=zCc(6773);
at.loan=zCc(4391)
local lb=zCc(6774);
local O=0 zZz.O2=O;
at.owner=zCc(4408)
at.bid=zCc(3336)
at.ads=zCc(3130)
local H6=zCc(4644);
local kW=zCc(6775);
at.press_man=zCc(4645)
a.on('week',function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local aa,c=q.day,E.town()if A.ln[1]then GI(b,A)end
if A.a then
G_(A)if next(A.own)and eZ()and aj.waiting()==0 and bj(q.seed,aa,5,71)%30==0 then
local k=2+bj(q.seed,aa,6,71)%(#A.a-1)if A.a[k].k==2 and not A.a[k].dead then aj.push('sx_tip',{i=k})end
end
end
if next(A.ipo)then Gg(b,A)end
for L,v in pairs(A.o)do
local a6=aa-(v.u or 0)if v.paid then if not v.f and a6>=336 then A.o[L]=nil end
elseif a6>56 then A.o[L]=nil end
end
local C=A.j[c.id]if C and C.r~=0 and(C.hush or 0)<aa and y.has(c,'ads')and a.rnd(6)==1 then
if(C.paid or 0)>aa or C.r>=25 then kW(c,C,true)elseif C.r<=-25 then kW(c,C,false)end
end
end)local function ad(bO,ab,jc)s.dealsMore[#s.dealsMore+1]={bO,ab,jc}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(6776)

Sim.coldEnv[2340]=function()return a end
Sim.coldEnv[3108]=function()return E,G,a,ag,au,bj,d,f5,qb,s,y end
Sim.coldEnv[3364]=function()return E,ET,G,H5,I,M,N,R,S,Y,a,aL,ah,au,cG,d,d5,dH,gv,i4,iW,j6,j8,lb,s,va,y,zN,zZz end
Sim.coldEnv[3620]=function()return dH end
Sim.coldEnv[4388]=function()return A5,Bp,CR,E,Es,Fe,G,I,M,S,X,_,a,aL,ah,au,bc,cF,d,d5,gI,i4,j6,lb,m3,nL,nt,oA,pR,s,y,y1,y5,yx,zZz end
Sim.coldEnv[4644]=function()return E,G,H6,I,M,N,R,S,Y,_,a,aB,ah,au,bE,bi,bx,cG,d,d5,dH,eZ,ef,gI,j6,jE,js,kW,pa,rd,s,wH,y,y1,y5,yq,yr end
Sim.coldEnv[5156]=function()return a,bE,bj,dH,f5,y end
Sim.coldEnv[5412]=function()return E,G,Hi,K,M,N,R,S,a,aB,ag,ah,au,bj,cl,d,dH,gv,j6,jE,pa,rd,s,vA,wH,y,yq,yr,zZz end
Sim.coldEnv[6692]=function()return A5,Bo,Bp,CR,E,G,I,Ir,Iu,K,M,N,R,S,X,Y,_,a,aB,aL,ah,aj,au,b5,bi,bj,cA,cF,cG,cl,d,dH,dw,eZ,ef,fI,gI,i4,iW,j6,jE,js,kF,nL,nt,oA,pR,qb,rd,s,va,y,yi,yx,zN,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,K,y,E,s,_,aj,X=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local at,Y,G,ah,au,bj,aB=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,N=math.min,math.max
local aC={}a.Biz=aC
local ak=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g5()return a.st.day end
local iu=zCc(3349);
local function cl(c,k)
local f=c and c.plots[k]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local V=zCc(3350);
local Gp=zCc(6777);
local Dy,j1=' workshop factory plant ',{}
for j,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do j1[z]=37+j end
local ty={'mine','farm','sawmill','fishery','factory'}local function bi(z,j)a.Self.fame(z,j)end
local yf=zCc(3355);
local ac=zCc(6778);
local bE=zCc(6779);
local bc=a.moneyOdds
local cI=zCc(6780);
local dT=zCc(6781);
local b5=zCc(6782);
local ei=zCc(6783);
local function fX()local F={}for L in pairs(q().f)do F[#F+1]=L end
table.sort(F)return F
end
local b3=zCc(6784);
local em=zCc(6913);
local n6=zCc(3345);
local pJ=zCc(6914);
local cW=zCc(3343);
local h3=zCc(6915);
local gW=zCc(6916);
local sP=zCc(6917);
local gb=zCc(6918);
local jk={s=4,p=5,l=8,d=5,w=5}local CH=zCc(6919);
aC.pct=zCc(6920);
local kJ=y.yield
y.yield=zCc(6921);
local aM=zCc(6922);
local Ay=zCc(6923);
local aA=zCc(6924);
local ck=zCc(6925);
local ctx=zCc(6926);
local q6=zCc(6927);
local eX=zCc(6928);
local bl=zCc(6929);
local Dq={[5]='bribe',[34]='extortion',[32]='bribe'}local aS
local sk=zCc(6930);
local F0=zCc(6931);
local dM=zCc(6932);
aC.apply=dM
local t5=zCc(6933);
local u6=zCc(6934);
local aY=zCc(6935);
local mq={}for j=1,4 do mq[j]={function(i)return aY(i,j)end,function(i)return t5(i,j)end}end
aj.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return ck(G(ak:get(i.k).x),i)end,who=aA,o=setmetatable({},{__index=zCc(6936)})})aS=zCc(6937)
local eq=zCc(6938);
local HU=zCc(6939);
local md=zCc(6940);
local aK=zCc(6941);
local Id=zCc(6942);
local ES=zCc(6943);
local IB=zCc(2338);
local function mg(lg)local l=q()for B,c in ipairs(lg and{lg}or a.st.towns)do
for k,f in ipairs(c.plots)do
local L=c.id*1000+k
if l.f[L]and(l.f[L].k~=f&63 or not cl(c,k))then l.f[L]=nil end
if cl(c,k)then ac(L)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
mg()for B,L in ipairs(fX())do
local c,k,g,x=V(L)if x and y.stageOf(c.plots[k])~=1 then ES(L,x,c,k,g)end
end
IB(l,b,g5())
end)local kb=zCc(6944);
aC.build=kb
function aC.start(c,k)ac(c.id*1000+k)end
local function d6(c,Q,V)return function()s.go('project',{t=c.id,at=V,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aP=zCc(3117);
local hN=zCc(6945);
local qI='0123456789!#&/:;<=>@_{|}~,'local Dv={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qH={}for j=1,#qI do qH[qI:sub(j,j)]=j end
aC.of=zCc(4186);
aC.alias=zCc(6946);
aC.room=zCc(6947);
aC.fitting=zCc(6948);
aC.cells=zCc(6949);
aC.rooms=zCc(6950);
local cF=zCc(6951);
local IP=zCc(6952);
local k6=zCc(6953);
local j8=zCc(6954);
local Iv=zCc(6955);
local Is=zCc(6956);
local lZ=zCc(6957);
local f8=zCc(6958);
local x6=zCc(3346);
at.biz=zCc(3344)
at.biz_one=zCc(3352)
at.biz_rival=zCc(3358)
at.biz_gear=zCc(3351)
local function Fk()aC.br=aC.br%5+1 end
at.biz_open=zCc(3356)
at.biz_big=zCc(3347)
at.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5190)

Sim.coldEnv[2341]=function()return M,N,Y,a,aS,ak,au,b5 end
Sim.coldEnv[3109]=function()return K,a,d,y end
Sim.coldEnv[3365]=function()return Ay,CH,E,Fk,G,IP,Is,Iv,M,N,S,V,_,a,aC,aM,aP,ag,ak,au,b3,bE,bc,bj,cF,cW,cl,d,d6,eX,eq,f8,fX,g5,gW,gb,h3,hN,iu,j1,j8,k6,lZ,mg,n6,q,s,ty,x6,y,yf end
Sim.coldEnv[4133]=function()return cl,q end
Sim.coldEnv[5157]=function()return ac,cW,cl,d,s,y end
Sim.coldEnv[6693]=function()return Dy,G,Gp,M,N,S,a,aB,aC,ak,au,bj,cl,d,dT,iu,q,y,yf end
Sim.coldEnv[6949]=function()return Ay,CH,Dq,Dv,E,F0,G,HU,Id,M,N,S,V,X,Y,_,a,aA,aB,aC,aK,aM,aS,ac,ag,ah,aj,ak,au,b3,b5,bE,bi,bj,bl,cI,cW,ck,cl,ctx,d,dM,dT,eX,ei,em,g5,gW,gb,hN,iu,j1,jk,kJ,md,mq,n6,pJ,q,q6,qH,qI,s,sP,sk,ty,u6,y end
end

end}
