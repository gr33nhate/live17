return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,X,s,ab,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local W,M,P=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cF=a.Story and a.Story.sums or function(l)return l end
local f0={}a.Family=f0
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gg()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function k0(k)for B,f in ipairs(S().pp)do if f.kin==k then return f end end end
local eN=zCc(6240);
f0.kidAge=eN
local jp=zCc(3639);
local function sF(p)local b=S();return p and p.mate>=2 and b.home and b.home.town==p.town or false end
local b8=zCc(6241);
local fK={s=1}local gO=zCc(6242);
local rI=zCc(6243);
local ow=zCc(6244);
local sT=zCc(6245);
local vf=zCc(6246);
local yI=zCc(6247);
local uV=zCc(6248);
local dO=zCc(6249);
local gE=zCc(6250);
local iO=zCc(6251);
local sy=zCc(6252);
local u1=zCc(6401);
local pD=zCc(6402);
local u4=zCc(6403);
local wI={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c1=zCc(6404);
local hj=zCc(6405);
f0.kidName,f0.age,f0.lift,f0.mate=gO,eN,hj,gg
local fV=zCc(6406);
local cc=zCc(6407);
local gF=zCc(6408);
local o5=a.People.cases
local jx=zCc(6409);
local l0=zCc(6410);
local aJ=zCc(6411);
local dI=zCc(6412);
local lI=zCc(6413);
local q4=zCc(6414);
local yr,yl zZz.yl0=yl;zZz.yr1=yr;
local G7={__index=zCc(6415)}local function bb(z,Gg)aj.def('f_'..z,setmetatable({Gg,z},G7))end
local IV=zCc(6416);
local aQ=zCc(6417);
local function dh()return aj.waiting()==0 end
local function ws()return gg()end
local I6=zCc(6418);
local function I7(i)return k0(i.kin)end
local hL=zCc(6419);
local yn=zCc(6420);
f0.canCourt=zCc(6421);
local EJ=zCc(6422);
s.personMore[#s.personMore+1]=zCc(6423)
local pn=zCc(6424);
local qK
function f0.kid(ek,du,k)return qK(ek,du,k)end
qK=zCc(6425)
local hb=zCc(6426);
local Ad=zCc(6427);
local mf={who=ws}bb('love_first',zCc(6428))local Cn=zCc(6429);
bb('wedding',zCc(6430))bb('quarrel_money',zCc(6431))bb('quarrel_time',zCc(6432))bb('partner_ill',zCc(6433))bb('partner_offer',zCc(6434))
bb('partner_day',zCc(6435))bb('leaving',zCc(6436))bb('expecting',zCc(6437))local xY=zCc(6438);
bb('born',zCc(6439))bb('adopt',zCc(6440))
local e1={who=I6}bb('k1',zCc(6441))
bb('k3',zCc(6442))
bb('k5',zCc(6443))bb('k7',zCc(6444))
bb('k9',zCc(6445))bb('k11',zCc(6446))bb('k13',zCc(6447))bb('k15',zCc(6448))
local BV=zCc(6449);
bb('k18',zCc(6450))
bb('k_letter',zCc(6451))bb('k_wed',zCc(6452))
local za=zCc(6453);
bb('gk_born',zCc(6454))
bb('gk_first',zCc(6455))
bb('gk_why',zCc(6456))
bb('gk_summer',zCc(6457))bb('gk_glass',zCc(6458))
bb('gk_ask',zCc(6459))bb('gk_grown',zCc(6460))
bb('gk_tea',zCc(6461))
local y1=zCc(6462);
bb('k_help',zCc(6463))
local tc={who=I7}bb('kin_ill',zCc(6464))
bb('kin_parcel',zCc(6465))
bb('kin_help',zCc(6466))
bb('kin_dead',zCc(6467))bb('kin_house',zCc(6468))local jU={priv=14*R,board=24*R,tut=8*R}local function c2(i)return i.v end
bb('kn_snob',zCc(6469))
bb('kn_night',zCc(6470))
bb('kn_gift',zCc(6471))bb('kn_fight',zCc(6472))
bb('kn_talk',zCc(6473))bb('kn_widow',zCc(6474))
bb('kn_far',zCc(6475))
local function q9(b,x,p)local hv,fE,kc,xO=0,0,0,false
local oF=sF(p)if oF then hv,kc=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eN(g)if g.sch~=3 then
kc=kc+1
if i<7 then hv,fE=hv+3,fE+20 elseif i<16 then hv,fE=hv+5,fE+30 else hv,fE=hv+3,fE+10 end
end
if i<3 then xO=true end
if i<=18 then fE=fE+(g.sch==2 and jU.priv or g.sch==3 and jU.board or 0)+(g.tut and jU.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and kc>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fE=fE+y.rentAt(c,ae.plot)*M(kc,4)//5 end
end
local aC=0
if oF and not xO and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aC=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local n4=0
for B,g in ipairs(x.kids)do n4=n4+uV(b,g)end
return hv,fE,aC,n4
end
f0.costs=q9
local FL=zCc(2324);
local wU={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local n5=zCc(2325);
local jT={1,3,5,7,9,11,13,15,18}local gr={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g2=zCc(2326);
a.on('week',g2)a.on('year',zCc(6476))local wy=ab.year
ab.year=zCc(6477)
f0.heirs=zCc(5428);
local yw=zCc(6478);
local Ir=zCc(6479);
local rP=zCc(6480);
f0.continueAs=zCc(6481);
local nx={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}
local CK={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}local s7={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local rM=zCc(6482);
local kN=zCc(6483);
local function du(k)return a.F(d(-3929),k)end
local sQ=zCc(6484);
local Gs=zCc(6485);
at.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}at.kid=zCc(4356)
at.upbring=zCc(5636)
local dC=zCc(3641);
at.tree=zCc(3642)
s.bare.heir=true
at.heir=zCc(3919)
local pa=at.dead
at.dead=zCc(6486)

Sim.coldEnv[2334]=function()return E,FL,M,P,R,S,a,aQ,ah,dh,eN,gg,gr,jT,k0,n5,q9,sF,uV,wU,yI end
Sim.coldEnv[3614]=function()return E,G,Gs,M,R,S,a,aQ,ab,ah,at,b8,d,dC,du,eN,gO,gg,jp,k0,nx,pn,q9,rI,rM,s,uV,vf,y end
Sim.coldEnv[3870]=function()return E,G,S,a,ab,ah,b8,c1,d,eN,f0,fK,gO,gg,rM,s,u4,wI,yw end
Sim.coldEnv[4382]=function()return E,G,M,P,R,S,W,a,ah,c1,d,dO,eN,gO,hj,jp,kN,pD,rM,s,sy,wI,y end
Sim.coldEnv[5406]=function()return ah,eN,gg end
Sim.coldEnv[5662]=function()return E,P,S,a,ah,d,dO,eN,gO,gg,jU,q9,rM,sQ,y end
Sim.coldEnv[6174]=function()return E,S,a,ab,ag,b8,d,dO,eN,fK,sT,vf,y end
Sim.coldEnv[6430]=function()return Ad,BV,CK,Cn,E,EJ,G,IV,Ir,M,P,R,S,W,X,a,aJ,aQ,ab,ah,aj,b8,c1,c2,cF,cc,d,dI,dO,e1,eN,f0,fK,fV,gE,gF,gO,gg,hL,hb,hj,iO,jp,jx,k0,l0,lI,mf,o5,ow,pD,pa,pn,q4,qK,rI,rP,s,s7,sT,sy,tc,u1,u4,ws,wy,xY,y,y1,yn,yw,za,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local uo={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function FW(i,e)return tostring(i)<tostring(e)end
local function cQ(w,F,j2)if#F>=192 then
a.room()j2[#j2+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local m6=type(w)if m6=='number'then F[#F+1]=string.format('%d',w)elseif m6=='boolean'then F[#F+1]=w and'T'or'F'elseif m6=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',uo)..'"'elseif m6=='table'then
F[#F+1]='{'local k=0
while w[k+1]~=nil do k=k+1 end
for j=1,k do cQ(w[j],F,j2);F[#F+1]=','end
local fx
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=k)then fx=fx or{};fx[#fx+1]=g end end
if fx then
table.sort(fx,FW)for B,g in ipairs(fx)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)
else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='cQ(w[g],F,j2);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..m6)end
end
function a.dump(w)a.room()local F,j2={},{}
cQ(w,F,j2)a.room()local d1=table.concat(F)if#j2==0 then return d1 end
j2[#j2+1]=d1
F=nil
a.room()return table.concat(j2)end
local function dV(l,j)local o=l:sub(j,j)if o=='{'then
local c,k={},0
j=j+1
while true do
o=l:sub(j,j)if o=='}'then return c,j+1 end
local K
if o=='['then
local C=l:find(']',j,true)assert(l:sub(C+1,C+1)=='=');K=assert(math.tointeger(l:sub(j+1,C-1)));j=C+2
else
local i,e=l:find('^[%a_][%w_:]*=',j)if i then K=l:sub(i,e-1);j=e+1
elseif o=='e'and l:sub(j,j+4)=='ec_-='then
K,j='ec_-',j+5
end
end
local w
w,j=dV(l,j)if K then c[K]=w else k=k+1;c[k]=w end
if l:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local C=j+1
while true do
local p=l:find('["\\]',C)if l:sub(p,p)=='"'then
local fO=l:sub(j+1,p-1)if fO:find('\\',1,true)then fO=fO:gsub('\\(.)',function(t)return t=='n'and'\n'or t end)end
return fO,p+1
end
C=p+2
end
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=l:find('^-?%d+',j)return assert(math.tointeger(l:sub(i,e))),e+1
end
end
function a.parse(l,aO,ar)local c,j=dV(l,aO or 1)assert(j==(ar or#l)+1,'trailing save data')
return c
end
local ls,nl,oR='sim.txt','simb.txt','simhead.txt'local p3,kL,h9 zZz.h90=h9;zZz.p31=p3;zZz.kL2=kL;
local function ks(aa)a.room()local U,l,bf=pcall(ctx.storage.read,ctx.storage,aa)if not U and a.short(l)or U and l==nil and bf=='out_of_memory'then
a.relief()
U,l=pcall(ctx.storage.read,ctx.storage,aa)end
if U and type(l)=='string'then return l end
end
function a.writeFile(aa,iI)if not iI then return false end
local U,fJ,bf=pcall(ctx.storage.write,ctx.storage,aa,iI)return U and fJ~=false and not(fJ==nil and bf)and ks(aa)==iI
end
local function tT(l,k,aO,ar)local w,j=k,aO or 1
ar=ar or#l
while j+15<=ar do
local i,e,o,v=string.unpack('<i4i4i4i4',l,j)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for C=j,ar do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local oc=zCc(5399);
local tZ=zCc(5400);
local t5=zCc(6487);
local mG zZz.mG3=mG;
local function z6()return a.st and a.st.day*1440+a.st.min end
local we=zCc(6488);
a.saved=zCc(5401);
local function wh()local b=a.st.hero
zZz.h90={name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}
local iI=a.dump(zZz.h90)if ks(oR)~=iI and not a.writeFile(oR,iI)then
pcall(ctx.storage.remove,ctx.storage,oR)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5396);
function a.prepareSave()if zZz.kL2 or not(ctx and ctx.storage)then return end
local i,x,e,u=tZ()if oc(i)then
e=nil
local U,q=we(i)if not U and a.short(q)then
local uj,N=i:match('()\n!(%d+)\n#%d+$')U=N and tT(i,oc(i),3,uj-1)==tonumber(N)if not U then error(q,0)end
end
zZz.kL2=U and q and x or u
elseif e then zZz.kL2=u end
end
local function yi(fO)a.prepareSave()local kW=zZz.kL2==nl and ls or nl
local k=zZz.p31+1
local iI='S1'..fO..'\n!'..tT(fO,k)..'\n#'..k
if not a.writeFile(kW,iI)then return false end
zZz.p31,zZz.kL2=k,kW
return true
end
local function A8()
a.st.build=a.ver
local fO=a.dump(a.st)a.collect()return yi(fO)end
local yM=zCc(6489);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local ep=a.Log and a.Log.clock()local U,fJ=pcall(a.fire,'beforeSave')if U then U,fJ=pcall(A8)end
if not U and a.short(fJ)or U and not fJ and a.POOL<2500 then a.relief();U,fJ=pcall(A8)end
if not U or not fJ then return yM(fJ)end
a.saveError,zZz.mG3=nil,z6()wh()a.fire('saved')if a.Log then a.Log.took('save',ep);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5183);
local zr=zCc(6490);
a.restore=zCc(6491);
a.load=zCc(6492);
a.forget=zCc(6493);

Sim.coldEnv[3359]=function()return a,ks end
Sim.coldEnv[5151]=function()return a end
Sim.coldEnv[5407]=function()return a,ks,ls,nl,oR,oc,tZ,zZz end
Sim.coldEnv[6431]=function()return a,ks,ls,nl,oR,oc,t5,tT,tZ,we,wh,yM,yi,z6,zr,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at=s.screens
local M,P,W=math.min,math.max,a.clamp
local fg={}a.Things=fg
local h4={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local kD=a.data(727,79,79,nil)local Dx=a.data(806,11,11,nil)local g4=a.data(817,18,18,nil)local ns=a.data(835,20,20,nil)local wN={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xt={'12d','12d'}
local C_={[0]=0,8,18,40,65}local eS=#h4
local nO=1 zZz.nO0=nO;
local function c7()local q=a.st
local u=q.gear
if not u then u={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=u end
return u
end
local function jZ()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aF(j)return a.T(ns:get(j))end
local ib=zCc(5434);
local function lM(z,x)return h4[z]:find(x,-9)~=nil end
local function li(z)return h4[z]and h4[z]:match('o(%w)')end
local function aa(z)return a.T(kD:get(z)[1])end
local function j3(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aU(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function h1(z)local e,u,l=jZ(),c7(),li(z)if not l or aU(z)<=0 or u.off[z]then return false end
for g in pairs(e)do if g<z and aU(g)>0 and not u.off[g]and li(g)==l then return false end end
return true
end
local fW=zCc(3135);
local nL=zCc(3136);
local fc=zCc(3137);
local gf=zCc(6494);
local b2=zCc(6495);
local eq=zCc(6496);
local function jp(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bs(bN,i)a.news(bN,0,i)end
local mb
local function kZ(c)local q=a.st
if mb and mb.t==c.id and mb.day==q.day and mb.seed==q.seed then return mb end
local bK=y.pop(c)local B,m=J.xy(c.cells[1])local gH=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
mb={t=c.id,day=q.day,seed=q.seed,cls=bK<150 and 1 or bK<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//J.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gH,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return mb
end
local function gR()return a.year()*12+a.month()end
local function zU(c,z,ah)return ah.made and lM(z,'M')and a.hash(c.id,z,7)%3==0 end
local hr=zCc(5162);
local bm=zCc(5435);
local c2=zCc(5163);
local r6=zCc(5164);
local cE=zCc(5165);
local cy=zCc(5436);
local o3=zCc(5172);
local HQ=zCc(5173);
local dc=zCc(5166);
local Cc=zCc(6497);
local Eu=zCc(6498);
function fg.fx(aq,c)a.Self.apply(aq,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iq=zCc(6499);
local E3=zCc(6500);
function fg.pack(bS)c7().bag=P(c7().bag,bS)end
function fg.has(z)return aU(z)>0 end
fg.worn,fg.give,fg.take,fg.name=h1,b2,eq,aa
fg.bonus=zCc(5670);
function fg.mech()return c7().mech end
a.on('week',zCc(2327))a.on('night',function(cb)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if cb=='street'and aU(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cO=b.ill
if cO and cO.days==0 and cO.sev==1 and a.winter()and(h1(17)or aU(29)>0 or aU(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=xt[1],xt[2]end
end
end)local H3=X.by.shift.run
X.by.shift.run=zCc(6501)
local Ea=X.by.apply.run
X.by.apply.run=zCc(5671)
local rs=zCc(6502);
local l8=zCc(6503);
function fg.worth()local k,o=0,0;for B,w in ipairs(c7().cars)do k,o=k+l8(w),o+1 end return k,o end
local function H0()return c7().mech>=20 end
local fR=zCc(6504);
local fZ=zCc(6505);
local mT=zCc(6506);
local hm zZz.hm1=hm;
local vj=zCc(3372);
local Et=zCc(6507);
local HT=zCc(6508);
local hX=zCc(6509);
local HP=zCc(6510);
fg.unable=zCc(6511);
fg.ride=zCc(6657);
local xs={cond='c',fuel='fuel',town='t'}fg.vehicle=zCc(5446);
local HA=zCc(6658);
fg.fixCost=zCc(6659);
local uH=X.by.go.run
X.by.go.run=zCc(6660)
aj.def('th_break',{t={'13F','13F'},x=zCc(6661),o={{zCc(6662),
zCc(6663),can=zCc(6664)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6665),can=zCc(6666)},{{'13P','13P'},function()
mT(150)return d(-4314)
end}}})local cB=zCc(5174);
local function hR(m,b)s.round(8,m,464,b,10)end
local p0=zCc(3373);
local function jG(h,m,l,r)local k=s.width(l,16)>r and 14 or 16;s.text(h,m,s.clip(l,k,r),k)end
local H2=zCc(5167);
local IR=zCc(6667);
at.shop=zCc(5168)
at.bag=zCc(3138)
at.th_store=zCc(5433)
local FQ=zCc(3374);
at.cars=zCc(3375)
at.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=kZ(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5195)
s.personMore[#s.personMore+1]=zCc(6668)

Sim.coldEnv[2336]=function()return E,J,M,P,W,a,aU,bs,c7,eq,fg,gR,h1,ib,jZ,jp,kD,kZ,lM end
Sim.coldEnv[3104]=function()return C_,E,E3,a,aF,aU,c7,cB,d,fW,fc,g4,h1,h4,hR,ib,iq,j3,jZ,jp,kD,kZ,lM,li,nL,s end
Sim.coldEnv[3360]=function()return Dx,E,Et,FQ,H0,J,M,P,a,aF,c7,cB,d,g4,hR,jG,kZ,p0,s,vj,zZz end
Sim.coldEnv[3872]=function()return E,HA,HP,HT,J,M,a,aU,c7,cB,d,eq,g4,hR,hX,kZ,l8,rs,s,y end
Sim.coldEnv[5152]=function()return E,H2,HQ,IR,P,W,a,aU,b2,bm,c2,c7,cB,cE,cy,d,dc,eS,eq,fW,fc,fg,gR,gf,h1,h4,hR,ib,iq,j3,jG,jp,kD,kZ,li,o3,p0,r6,s,wN,y,zU,zZz end
Sim.coldEnv[5408]=function()return E,a,aU,aa,b2,c7,cB,d,eS,eq,g4,gR,gf,h1,h4,hr,jZ,jp,kZ,nL,xs end
Sim.coldEnv[5664]=function()return E,Ea,M,a,aU,d,fg,jZ,kD end
Sim.coldEnv[6432]=function()return Cc,E,H3,J,M,P,W,X,a,aF,aU,ag,b2,bs,c7,cE,d,eq,fR,fW,fZ,fc,fg,g4,gR,gf,h1,ib,jZ,jp,kD,l8,lM,li,mT,nL,rs,y end
Sim.coldEnv[6688]=function()return Cc,E,Eu,J,M,W,X,a,aF,aU,aa,aj,c2,c7,cB,d,eq,fR,fZ,fg,g4,h1,h4,hR,ib,jG,kD,lM,mT,nL,p0,rs,s,uH,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at,W,ai,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aD={}a.Body=aD
local function S()return a.st.hero end
local jT=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local fe=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aK=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local sX={'heart','tb','ulcer','tumor','sugar','back'}local kJ={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local po=0 zZz.po0=po;
local aJ=zCc(4679);
local aC=zCc(2328);
local d4=E.employer
local cE=zCc(3592);
local cS=zCc(6669);
local function aI(z,eH,aa,c)c.id,c.cat,c.name=z,eH,aa
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
X.list[#X.list+1]=c
X.by[z]=c
end
local cr=zCc(3593);
local dr=zCc(5153);
setmetatable(E.CAUSE,{__index=function(B,g)return fe:get('cause')[g]end})aD.kill=zCc(6670);
local nX=zCc(6671);
aD.catch=zCc(6672);
local a8=zCc(6673);
local c2=zCc(6674);
aD.hurt=zCc(6675);
aD.maim=zCc(6676);
aD.road=zCc(6677);
local function xF()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fy=zCc(3360);
aI('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cE()end,
run=zCc(6678)})aI('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5385),run=zCc(6679)})local CO=600
local rf=zCc(3594);
aI('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6680)})aI('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6681)})aI('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6682)})aI('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aI('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6683)})
aI('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6684)})do
local i=X.by.doctor
local qc=i.test
i.test=function(b,...)return qc(b,...)or cE()end
end
local hO=zCc(2329);
local aq=zCc(2330);
local Ew=zCc(4680);
local dt=zCc(2331);
local qD={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do aj.def(z,setmetatable({id=z},qD))end
for B,g in ipairs(kJ)do aj.def('te_'..g,setmetatable({id='te_'..g},qD))end
function aD.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aD.lived(g,k)local o=aD.temper().c;o[g]=(o[g]or 0)+(k or 1)end
aD.has=zCc(6685);
aD.give=zCc(6686);
local DK={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aD.points=zCc(6687);
aD.odds=zCc(4906);
aD.try=zCc(4907);
local function bg(b)return b.fame and b.fame[b.town]or 0 end
local b6=zCc(2332);
local HD=zCc(5157);
local Iw=zCc(2333);
local ze=zCc(3907);
local A4=zCc(4682);
local function K(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nb(w,i)if type(w)=='function'then return w(i)end return G(w)end
local w7={'19U','19U'}local B9=zCc(4683);
local vQ=at.scene
at.scene=zCc(4684)
local Hm=aj.push
function aj.push(z,i)local q=a.st
local aZ,v=q and q.habit,aj.defs[z]local t=aZ and not aZ.off and v and q.hero and not q.hero.dead and not aD.busy and aZ.on[K(z,i)]
if t then
i=i or{}local D=v.o and v.o[t.i]local aX=D and nb(D[1],i)or''local fM,fE=aX:match('%$(%d+)%.?(%d*)')local N=fM and tonumber(fM)*100+(tonumber(fE)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and N*4<=q.hero.cash then
aD.busy=true
local F=D and D[2]and D[2](i)aD.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return Hm(z,i)end
at.habits=zCc(3908)
aD.craftName=zCc(5651);
local function t_(g)return a.Work.craftId(g)end
aD.jobCraft=t_
function aD.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aD.craftBonus=zCc(5652);
local gW=zCc(6688);
aD.gain=zCc(6689);
do
local i=X.by.shift
local sl=i.run
i.run=function(b,c,j,h)local bx,g=d4(b)local T,FE=b.job,b.hurt.work or 0
local av=sl(b,c,j,h)if b.dead or b.job~=T then return av end
local z=t_(g)local cu=aD.craft(z)aD.gain(z,math.max(10,40-cu//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>FE then
if ai(100)<=1 then
aD.kill('work',{'19e','19e'})return av
end
local N=math.min(E.pay(c,T.tier,T.plot),c[bx[2]])if N>0 then a.pay(bx,'hero',N,'wages')end
av=aD.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ah(d(-4713),a.money(N))if ai(100)<=(T.tier==1 and 7 or 4)then
local Q=b.inj and b.inj.k
av=aD.maim(Q=='burn'and'eye'or Q=='leg'and'leg'or'arm',{'19g','19g'})end
end
return av
end
local cX=X.by.go
local uH=cX.run
cX.run=function(b,...)local A=a.st.min
local av=uH(b,...)local f3=aD.road(a.st.min-A)return f3 and f3~=''and av..' '..f3 or av
end
end
at.crafts=zCc(3608)
local qA,mc={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local hm=zCc(5417);
local zJ=zCc(6690);
aI('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5418),run=zCc(6691)})aI('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5386),run=zCc(6692)})
for cu=1,3 do
local i=X.by['study'..cu]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cu then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=zJ
end
at.study=zCc(5419)
aD.near=zCc(3598);
do
local eH=at.cat
at.cat=function(o)if o=='study'then return at.study()elseif o=='care'then return at.body()end return eH(o)end
end
local wF={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fc=zCc(3361);
aD.cover=zCc(6693);
do
local q1,sl=X.can,X.run
X.can=function(i,j,h)
if not wF[i.id]then return q1(i,j,h)end
local b=S()local k=fc()b.cash=b.cash+k
local am,Q=q1(i,j,h)b.cash=b.cash-k
return am,Q
end
X.run=function(i,j,h)if not wF[i.id]or X.can(i,j,h)then return sl(i,j,h)end
local b=S()local an
if i.id=='cure'then local t=b.ail and b.ail[h];an=t and c2(h,t.s)or 0
else an=X.costOf(i,E.town(),X.place(i,j))or 0 end
local cB=aD.cover(an)local U,av,Q=sl(i,j,h)if U and cB~=''then av=(av or'')..cB;a.note(av)end
return U,av,Q
end
end
local CV={'body','clinic','care'}local uO=zCc(3599);
at.clinic=zCc(3600)
at.body=zCc(3362)
at.care=zCc(3369)
at.temper=zCc(5425)
s.selfMore=s.selfMore or{}
at.self=zCc(5154)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aD.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local GG=E.night
function E.night(cb)local b,ir=S(),a.weekday()local o,BU=b.course,b.energy
if o and ir>=2 and ir<=4 and not b.jail and not b.army then
if cb~='ward'and(o.kind>3 or b.town==o.town and hm(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then zJ(b)
else o.miss=o.miss+1 end
end
GG(cb)if b.dead then return end
local c5,Z=aD.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,t in pairs(b.ail or{})do if t.s>=2 and not nX(t)then b.energy=math.max(0,b.energy-(t.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(BU<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aD.stop=aD.hurt(ai(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if ai(1000000)<=a.risk(2)then return aD.kill('luck',fe:get('luck')[ai(4)])end
if b.jail or b.army or aj.waiting()>0 or Z-(c5.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cY=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and BU<=18
if cY and Z-(c5.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and aj.push('care_'..g,{})then
c5.care[g],c5.any=Z,Z
return
end
end
end
local function Jc(b,g)local i,cY=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cY and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wy=E.newYear
E.newYear=zCc(6694);
local ak=a.Day
local eZ=ak.one
function ak.one()if not aD.stop and aj.waiting()==0 then eZ()end end

Sim.coldEnv[2337]=function()return E,G,HD,Iw,Jc,R,S,W,a,aC,aD,aJ,aK,ai,aj,aq,b6,bg,cE,cS,d4,fe,hO,kJ,nX,s,sX,xF,y,zZz end
Sim.coldEnv[3361]=function()return E,G,S,X,a,a8,ah,c2,cE,cr,d,d4,dr,fe,fy,nX,s,sX,uO,xF,y end
Sim.coldEnv[3617]=function()return CO,CV,E,G,J,S,X,a,aD,ah,cE,cr,d,fe,gW,rf,s,uO,y end
Sim.coldEnv[3873]=function()return a,aj,d,nb,ze end
Sim.coldEnv[4641]=function()return A4,B9,E,Ew,G,K,R,S,a,aD,aJ,ah,aj,bg,d,dt,jT,vQ,w7,y,ze,zZz end
Sim.coldEnv[4897]=function()return E,W,aD,ai end
Sim.coldEnv[5153]=function()return E,G,aD,aK,ah,ai,d,dr,kJ,s end
Sim.coldEnv[5409]=function()return E,G,R,S,a,aC,aD,aK,ag,ah,cE,cr,d,d4,dr,fe,hm,kJ,mc,qA,s,y end
Sim.coldEnv[5665]=function()return G,aD,fe,t_ end
Sim.coldEnv[6689]=function()return DK,E,G,R,S,W,a,a8,aC,aD,aK,ah,ai,c2,cS,d,d4,fe,hm,mc,qA,rf,wy,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,X,s,ab,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,W,P,M,ah,G,au=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cR,ea,rB,cj=nil,0,nil,1 zZz.cR0=cR;zZz.ea1=ea;zZz.rB2=rB;zZz.cj3=cj;
local tn=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and tn:get(g.id)return n and n[1]or 10
end
local wG=a.data(962,8,8,nil)
local qw=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local wT=a.data(986,16,16,nil)local wS={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aK=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local sW=a.data(1007,21,21,nil)local iw=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bP()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local ts=zCc(5653);
function I.resetTab()zZz.cj3=1 end
local function jC(c,bw)local g=y.at(c,bw);return g and tn:get(g.id),g end
local CW={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5654);
I.title=zCc(5655);
I.postName=zCc(5656);
local g9=zCc(5657);
local d4=E.boss
local b2=zCc(3892);
local function Ay(b,bS)return W((b.skill-ag.tier[bS].skill)//3,0,25)end
local kz=zCc(3605);
I.shiftPay=zCc(6695);
I.weekPay=kz
I.week=bP
local n6=zCc(3893);
local bg=zCc(6696);
local jk=zCc(5672);
local aq=zCc(6697);
local fZ=zCc(3894);
local DE='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fR=zCc(3895);
I.caught=zCc(6698);
local ov=zCc(3896);
local ck=zCc(6699);
local By
local function gU(j)return{function(i)return ck(G(iw:get(i.id).o[j][1]),i)end,function(i)
local D=iw:get(i.id).o[j]local b=a.st.hero
local t,av,AD=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),au(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then t,av=D.bad,D.bt end
if D.act then AD=By(D.act,i)end
local l=t and aq(t)or''av=AD..(av and ck(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local je={gU(1),gU(2),gU(3)}for k=1,3 do
local D={}for j=1,k do D[j]=je[j]end
aj.def('wk'..k,{t=zCc(6700),x=zCc(6701),o=D})
end
I.happen=zCc(2335);
local Bj=X.by.shift
local GR=Bj.run
Bj.run=zCc(6702)
local vl=E.unfit
E.unfit=zCc(5658);
local dI=X.by.apply
local rY,GM=dI.test,dI.run
dI.test=zCc(5659)
dI.run=zCc(5673)
local AP=X.by.raise
local GQ=AP.run
AP.run=zCc(6703)
local GP=E.night
function E.night(cb)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cx=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
GP(cb)if cx>0 and q.day%7==6 then zZz.ea1=zZz.ea1+cx end
end
local zg=zCc(6704);
I.hard=zCc(6705);
local vj=zCc(3889);
local y8=zCc(3886);
local bt=zCc(3890);
local y7=zCc(3897);
at.gigs=zCc(3891)
local ih=zCc(6706);
local sG=zCc(6707);
local B1=zCc(6708);
By=zCc(6709)
local zb=zCc(6710);
local IL=zCc(6711);
local IK=zCc(6712);
at.mission=zCc(4397)
local kG={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local HL=zCc(6713);
local vP=zCc(6714);
local t0=zCc(6715);
local A5=zCc(6716);
local kQ=zCc(6717);
at.run=zCc(4675)
local wD={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local HO=zCc(5676);
at.work_done=zCc(5677)
local e5=zCc(5660);
local i9=zCc(5661);
local zH=zCc(5662);
at.work=zCc(5663)
local rX=s.go
function s.go(aa,cK)
local q=a.st
local b=q and q.hero
local T=b and b.job
if aa=='trip'and T and type(cK)=='number'and T.town==b.town and cK~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then aa='job_leave'end
return rX(aa,cK)
end
at.job_leave=zCc(4353)
local ak=a.Day
local ye=zCc(3872);
a.on('load',ye)a.on('begin',function()ye()a.st.wk=nil
end)local mz zZz.mz4=mz;
local GW=zCc(6718);
aj.onward=GW
aj.left=zCc(6719);
function aj.halt()zZz.mz4=nil end
a.on('clear',aj.halt)
local Ep=zCc(6720);
local function gL(n,dj)local b,r=a.st.hero,bP()zZz.mz4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=dj,zZz.ea1,a.ru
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
if not a.saveError then a.note((dj and dj..' 'or'')..a.dateText()..' · '..a.Funds.signed(n.diff)..(n.done>0 and d(-5806)or''))end
return
end
local as=s.stack[#s.stack]if not dj and r.rem>0 and aj.waiting()>0 then
if as[1]=='week_report'and#s.stack>1 then s.back();as=s.stack[#s.stack]end
zZz.mz4={st=a.st,top=as[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not dj and n.want==7 and r.rem<=0 then
if as[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(Ep(n))end
elseif as[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function oZ(q,n)if q~=a.st then return end
local b,r,aD=q.hero,bP(),a.Body
local dj
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
for B=1,M(n.want-n.n,7)do
if aj.waiting()>0 or q.story and q.story.pend and not q.story.off then
dj=d(-5807);break
end
local Z,cO,T,ae=q.day,b.ill,b.job,b.home
if n.want>1 then
local f=a.Plan.get()
if f.auto and cO then
local i=X.by.doctor
if cO.sev==2 or b.army or b.jail or q.way or X.can(i)or b.cash-X.costOf(i,E.town(),X.place(i))<f.floor or not X.run(i)or b.ill then
dj=d(-5808);break
end
n.visits=(n.visits or 0)+1
if aj.waiting()>0 or b.dead then break end
end
if f.quiet then a.Plan.running=n end
end
if a.Plan.running then
local U,bf=pcall(ak.one)a.Plan.running=nil
if not U then error(bf)end
else ak.one()end
n.n=n.n+q.day-Z
dj=b.dead and''or q.day==Z and d(-5809)
or b.ill and(not cO and(n.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and n.want>1)and d(-5810)or T and not b.job and d(-5811)or ae and not b.home and d(-5812)
or b.food<=0 and d(-5813)or zZz.rB2 or aD.stop~=''and aD.stop or(n.want>1 and a.Plan.stop(b))or nil
if not dj and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
dj=d(-5814)
end
if dj or aj.waiting()>0 or b.army or q.way then break end
end
aD.stop=nil
if dj or n.n>=n.want or aj.waiting()>0 or b.army or q.way then return gL(n,dj)end
n.paid=zZz.ea1
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function kt()if s.busyGo~=kt then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local U,bf=a.Log.call('plan',oZ,q,n)if not U then a.err=bf;a.note(tostring(bf))end
if not s.busy and not b.dead then a.Story.tick();aj.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,kt
if ctx.after then
local U,w,bf=pcall(ctx.after,ctx,30,kt)if U and w~=false and not bf then return end
end
kt()end
function ak.live(k,kt)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or k<=0 then return end
zZz.ea1,zZz.rB2,a.Body.stop=0,nil,nil
local r=bP()
local n=kt and(r.pending or r.report)if n and n.want-n.n==k and n.day+n.n==q.day then
zZz.ea1=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,k),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
oZ(q,n)end
local of=zCc(6721);
at.week_plan=zCc(5639)
at.week_report=zCc(5641)
a.on('week',zCc(2336))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local Z=q.day
if Z%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,n=r.trip,r.run
if o then
sG(o)if not o.on then
if Z>o.s+3 then r.trip=nil end
elseif b.town==o.c and Z-1<=o.e then
b2(d4()or'world',o.m,'trip')if Z%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=Z-1
a.Career.shift(b,q.towns[T.town],Z-1)end
if o.d~=Z-1 then o.p=o.p+1 end
end
if Z==o.e then zZz.rB2=d(-5846)end
elseif Z>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or Z>n.day+5 then r.run=nil else b2(d4()or'world',40,'trip')end
end
end)local gA=s.dealsMore
gA[#gA+1]={{'1Od','1Od'},'gigs'}gA[#gA+1]={{'1QJ','1QJ'},'week_plan'}gA[#gA+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2338]=function()return E,I,J,M,P,R,a,aK,ab,aj,au,b2,bP,iw,jC,qw,y end
Sim.coldEnv[3618]=function()return Ay,E,P,a,y end
Sim.coldEnv[3874]=function()return DE,E,G,I,M,P,R,W,X,a,ah,au,b2,bP,bg,bt,d,fR,fZ,g9,jC,jk,n6,ov,qw,s,vj,wS,wT,y,y7,y8,zZz end
Sim.coldEnv[4386]=function()return E,G,I,IK,IL,P,a,aK,ah,au,bP,ck,d,ih,jk,kz,rX,s,sG,sW,y,zb end
Sim.coldEnv[4642]=function()return A5,G,HL,I,P,R,a,ah,au,bP,d,d4,jC,kG,kQ,s,ts,vP,wG,y end
Sim.coldEnv[5666]=function()return Ay,CW,E,G,GM,HO,I,P,X,a,ag,ah,ak,au,bP,d,e5,g9,i9,jC,jk,kz,of,rY,s,tn,ts,vl,wD,y,zH,zg,zZz end
Sim.coldEnv[6690]=function()return B1,E,G,GQ,GR,I,J,M,P,R,W,X,a,aK,ab,ag,ah,aj,ak,aq,au,b2,bP,bg,ck,d,d4,fR,fZ,ih,iw,jC,jk,kG,kz,n6,ov,qw,s,sG,sW,t0,vP,y,zb,zg,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,J,y,E,X,s,ab,aj=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,bh,W,au,aC=s.screens,a.hash,a.clamp,a.money,a.pay
local M,P=math.min,math.max
local R=40
local I={}a.Money=I
local function dD()
local l=a.st
local A=l.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};l.mon=A end
return A
end
local function S()return a.st.hero end
local bg=zCc(4641);
local function cF(l)return a.Story.sums(l)end
local gE=zCc(6722);
local a8=zCc(6723);
a.moneyOdds=a8
local function d7(k)return a.rnd(100)<=k end
local gs=zCc(6724);
local DX=zCc(6725);
local bD=zCc(5196);
local yO=zCc(4642);
local yL=zCc(4643);
local jX=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aK={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local u0=zCc(3332);
local iQ=zCc(6726);
I.limit=zCc(3333);
local Em=zCc(6727);
function I.owed()local k=0;for B,L in ipairs(dD().ln)do k=k+L.p end return k end
function I.papers()local A,k=dD(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6728);
local fP=zCc(6729);
local Hw=zCc(6730);
local kv=zCc(6731);
local zs=zCc(6732);
I.service=zCc(3334);
local F9=zCc(6733);
local dX=zCc(6734);
at.bank=zCc(3335)
local vp=zCc(5402);
local qX=zCc(5403);
local jx=zCc(5404);
local oX=zCc(5405);
local fF=zCc(4609);
local wv=zCc(6735);
I.buy=zCc(6736);
I.sell=zCc(6737);
local bt=zCc(6738);
local j6=zCc(6739);
local b2=zCc(6740);
local Gq=zCc(6741);
local GJ=zCc(5406);
local yd=zCc(5407);
local yc=zCc(5408);
local ci=zCc(6742);
local cj=1 zZz.cj0=cj;
at.stock=zCc(5409)
at.paper=zCc(4610)
local HR=X.by.sell.run
X.by.sell.run=zCc(6743)
local FI=zCc(6744);
local ds=zCc(6745);
aj.def('sx_meet',{t={'1Uc','1Uc'},
x=zCc(6746),
o={{function()return cF(d(-6056))end,zCc(6747)},
{{'1Uh','1Uh'},zCc(6748)},
{{'1Uj','1Uj'},zCc(6749)}}})aj.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6750),o={{function()return cF(d(-6065))end,zCc(6751)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local pV=y.price
local f2=zCc(3128);
local iZ=zCc(5197);
y.price=zCc(3129);
local pB=zCc(6752);
local cz=zCc(6753);
local cE=zCc(6754);
local yh=zCc(6755);
local AG=zCc(6756);
local j_=zCc(6757);
local EG=zCc(6758);
local mW=zCc(6759);
for B,z in ipairs{'buy','buy_home'}do
local i=X.by[z]local qc,dt=i.test,i.run
i.test=function(b,c,j,h)local p=z=='buy'and h and iZ(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qc(b,c,j,h)end
i.run=function(b,c,j,h)local A,K=dD(),c.id*1000+h
local v=A.o[K]local w=v and v.a and pV(c,h)local F=dt(b,c,j,h)A.o[K]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local ni={h={20,30,50},b={40,50,60},g={0}}
local nA={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local ol=zCc(6760);
local Co=zCc(6761);
function I.own(Q,an)return an*ni[Q][1]//100 end
local x5=zCc(6762);
local AZ=zCc(6763);
I.credit=zCc(6764);
I.creditRow=zCc(6765);
at.loan=zCc(4391)
local k_=zCc(6766);
local N=0 zZz.N1=N;
at.owner=zCc(4408)
at.bid=zCc(3336)
at.ads=zCc(3130)
local Hx=zCc(4644);
local kM=zCc(6767);
at.press_man=zCc(4645)
a.on('week',zCc(2337))local function ad(bN,aa,i7)s.dealsMore[#s.dealsMore+1]={bN,aa,i7}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(5198)

Sim.coldEnv[2339]=function()return E,F9,FI,Gq,a,aj,bh,fF,kM,y end
Sim.coldEnv[3107]=function()return E,G,a,ag,au,bh,d,f2,pV,s,y end
Sim.coldEnv[3363]=function()return E,Em,G,Hw,I,M,P,R,S,W,a,aK,ah,au,cF,d,dD,dX,gs,iQ,iZ,jX,j_,k_,s,u0,y,zs,zZz end
Sim.coldEnv[3619]=function()return dD end
Sim.coldEnv[4387]=function()return AG,AZ,Co,DX,E,EG,G,I,M,S,X,a,a8,aK,ab,ah,au,cE,d,dX,gE,iZ,jX,k_,mW,nA,ni,ol,pB,s,y,yL,yO,yh,zZz end
Sim.coldEnv[4643]=function()return E,G,Hx,I,M,P,R,S,W,a,aC,ab,ah,au,bD,bg,bt,cF,d,d7,dD,dX,fF,gE,j6,jX,jx,kM,oX,qX,s,wv,y,yL,yO,yc,yd end
Sim.coldEnv[5155]=function()return a,ab,bD,bh,d,dD,f2,iZ,s,y end
Sim.coldEnv[5411]=function()return E,G,GJ,J,M,P,R,S,a,aC,ag,ah,au,bh,ci,d,dD,gs,jX,jx,oX,qX,s,vp,wv,y,yc,yd,zZz end
Sim.coldEnv[6691]=function()return AG,AZ,Co,E,G,HR,I,J,M,P,R,S,W,X,a,aC,aK,ah,aj,au,b2,bg,bh,cE,cF,ci,cz,d,d7,dD,ds,fF,fP,gE,iQ,j6,jX,jx,kv,nA,ni,ol,pB,pV,qX,s,u0,x5,y,yh,zs end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,s,ab,aj,X=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local at,W,G,ah,au,bh,aC=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,P=math.min,math.max
local aD={}a.Biz=aD
local ak=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g0()return a.st.day end
local im=zCc(3349);
local function ci(c,j)
local f=c and c.plots[j]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local _=zCc(3350);
local FR=zCc(6768);
local C3,jS=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do jS[z]=37+k end
local tm={'mine','farm','sawmill','fishery','factory'}local function bg(z,k)a.Self.fame(z,k)end
local x2=zCc(3355);
local ac=zCc(6769);
local bD=zCc(6770);
local a8=a.moneyOdds
local cI=zCc(6771);
local dO=zCc(6772);
local b2=zCc(6773);
local ea=zCc(6774);
local function fx()local F={}for K in pairs(q().f)do F[#F+1]=K end
table.sort(F)return F
end
local b0=zCc(6775);
local ee=zCc(6776);
local nT=zCc(3345);
local pt=zCc(6777);
local cV=zCc(3343);
local hZ=zCc(6778);
local gR=zCc(6779);
local sC=zCc(6780);
local f6=zCc(6781);
local jg={s=4,p=5,l=8,d=5,w=5}local Ce=zCc(6782);
aD.pct=zCc(6783);
local kA=y.yield
y.yield=zCc(6784);
local aL=zCc(6785);
local z9=zCc(6786);
local aB=zCc(6913);
local ck=zCc(6914);
local ctx=zCc(6915);
local qQ=zCc(6916);
local eV=zCc(6917);
local bk=zCc(6918);
local CX={[5]='bribe',[34]='extortion',[32]='bribe'}local aQ
local r6=zCc(6919);
local Fs=zCc(6920);
local dI=zCc(6921);
aD.apply=dI
local tU=zCc(6922);
local uX=zCc(6923);
local aX=zCc(6924);
local mg={}for k=1,4 do mg[k]={function(i)return aX(i,k)end,function(i)return tU(i,k)end}end
aj.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return ck(G(ak:get(i.k).x),i)end,who=aB,o=setmetatable({},{__index=zCc(6925)})})aQ=zCc(6926)
local eD=zCc(6927);
local Hk=zCc(6928);
local l3=zCc(6929);
local aJ=zCc(6930);
local HE=zCc(6931);
local El=zCc(6932);
local H_=zCc(2338);
local function l5(k5)local l=q()for B,c in ipairs(k5 and{k5}or a.st.towns)do
for j,f in ipairs(c.plots)do
local K=c.id*1000+j
if l.f[K]and(l.f[K].k~=f&63 or not ci(c,j))then l.f[K]=nil end
if ci(c,j)then ac(K)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
l5()for B,K in ipairs(fx())do
local c,j,g,x=_(K)if x and y.stageOf(c.plots[j])~=1 then El(K,x,c,j,g)end
end
H_(l,b,g0())
end)local lD=zCc(6933);
aD.build=lD
function aD.start(c,j)ac(c.id*1000+j)end
local function dY(c,Q,_)return function()s.go('project',{t=c.id,at=_,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aP=zCc(3117);
local hI=zCc(6934);
local qr='0123456789!#&/:;<=>@_{|}~,'local C0={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qq={}for k=1,#qr do qq[qr:sub(k,k)]=k end
aD.of=zCc(4186);
aD.alias=zCc(6935);
aD.room=zCc(6936);
aD.fitting=zCc(6937);
aD.cells=zCc(6938);
aD.rooms=zCc(6939);
local cE=zCc(6940);
local Ie=zCc(6941);
local kV=zCc(6942);
local j_=zCc(6943);
local HU=zCc(6944);
local HS=zCc(6945);
local lO=zCc(6946);
local gM=zCc(6947);
local xU=zCc(3346);
at.biz=zCc(3344)
at.biz_one=zCc(3352)
at.biz_rival=zCc(3358)
at.biz_gear=zCc(3351)
local function EL()aD.br=aD.br%5+1 end
at.biz_open=zCc(3356)
at.biz_big=zCc(3347)
at.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5199)

Sim.coldEnv[2340]=function()return M,P,W,a,aQ,ak,au,b2 end
Sim.coldEnv[3108]=function()return J,a,d,y end
Sim.coldEnv[3364]=function()return Ce,E,EL,G,HS,HU,Ie,M,P,S,_,a,a8,aD,aL,aP,ab,ag,ak,au,b0,bD,bh,cE,cV,ci,d,dY,eD,eV,f6,fx,g0,gM,gR,hI,hZ,im,jS,j_,kV,l5,lO,nT,q,s,tm,x2,xU,y,z9 end
Sim.coldEnv[4132]=function()return ci,q end
Sim.coldEnv[5156]=function()return ac,cV,ci,d,s,y end
Sim.coldEnv[6692]=function()return C3,FR,G,M,P,S,W,a,aC,aD,ak,au,bh,cV,ci,d,dO,f6,g0,gR,im,jS,jg,kA,q,s,sC,tm,x2,y end
Sim.coldEnv[6948]=function()return C0,CX,Ce,E,Fs,G,HE,Hk,M,P,S,W,X,_,a,aB,aC,aD,aJ,aL,aQ,ab,ac,ag,ah,aj,ak,au,b0,b2,bD,bg,bh,bk,cI,ci,ck,ctx,d,dI,dO,eV,ea,ee,g0,gR,hI,im,jS,l3,mg,nT,pt,q,qQ,qq,qr,r6,s,sC,uX,y,z9 end
end

end}
