return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,V,s,aa,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au=s.screens
local X,M,N=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cG=a.Story and a.Story.sums or function(l)return l end
local f4={}a.Family=f4
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gk()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function k7(k)for B,f in ipairs(S().pp)do if f.kin==k then return f end end end
local eR=zCc(6403);
f4.kidAge=eR
local iS=zCc(3639);
local function sN(p)local b=S();return not E.held(b)and p and p.mate>=2 and b.home and b.home.town==p.town or false end
local bZ=zCc(6404);
local fO={s=1}local gR=zCc(6405);
local rQ=zCc(6406);
local oC=zCc(6407);
local s0=zCc(6408);
local vi=zCc(6409);
local yP=zCc(6410);
local uZ=zCc(6411);
local dT=zCc(6412);
local gI=zCc(6413);
local iP=zCc(6414);
local sG=zCc(6415);
local u5=zCc(6416);
local pO=zCc(6417);
local u8=zCc(6418);
local wM={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c3=zCc(6419);
local hl=zCc(6420);
f4.kidName,f4.age,f4.lift,f4.mate=gR,eR,hl,gk
local fZ=zCc(6421);
local bT=zCc(6422);
local gJ=zCc(6423);
local pe=a.People.cases
local jD=zCc(6424);
local l6=zCc(6425);
local aJ=zCc(6426);
local dM=zCc(6427);
local lO=zCc(6428);
local rf=zCc(6429);
local yx,yr zZz.yr0=yr;zZz.yx1=yx;
local Ht={__index=zCc(6430)}local function a8(z,GD)aj.def('f_'..z,setmetatable({GD,z},Ht))end
local Jg=zCc(6431);
local aS=zCc(6432);
local function dm()return aj.waiting()==0 end
local function ww()return gk()end
local Js=zCc(6433);
local function Jt(i)return k7(i.kin)end
local hO=zCc(6434);
local yt=zCc(6435);
f4.canCourt=zCc(6436);
local E5=zCc(6437);
s.personMore[#s.personMore+1]=zCc(6438)
local py=zCc(6439);
local qV
function f4.kid(dX,dz,k)return qV(dX,dz,k)end
qV=zCc(6440)
local hd=zCc(6441);
local As=zCc(6442);
local ml={who=ww}a8('love_first',zCc(6443))local CE=zCc(6444);
a8('wedding',zCc(6445))a8('quarrel_money',zCc(6446))a8('quarrel_time',zCc(6447))a8('partner_ill',zCc(6448))a8('partner_offer',zCc(6449))
a8('partner_day',zCc(6450))a8('leaving',zCc(6451))a8('expecting',zCc(6452))local x0=zCc(6453);
a8('born',zCc(6454))a8('adopt',zCc(6455))
local e5={who=Js}a8('k1',zCc(6456))
a8('k3',zCc(6457))
a8('k5',zCc(6458))a8('k7',zCc(6459))
a8('k9',zCc(6460))a8('k11',zCc(6461))a8('k13',zCc(6462))a8('k15',zCc(6463))
local Ca=zCc(6464);
a8('k18',zCc(6465))
a8('k_letter',zCc(6466))a8('k_wed',zCc(6467))
local zj=zCc(6468);
a8('gk_born',zCc(6469))
a8('gk_first',zCc(6470))
a8('gk_why',zCc(6471))
a8('gk_summer',zCc(6472))a8('gk_glass',zCc(6473))
a8('gk_ask',zCc(6474))a8('gk_grown',zCc(6475))
a8('gk_tea',zCc(6476))
local za=zCc(6477);
a8('k_help',zCc(6478))
local ti={who=Jt}a8('kin_ill',zCc(6479))
a8('kin_parcel',zCc(6480))
a8('kin_help',zCc(6481))
a8('kin_dead',zCc(6482))a8('kin_house',zCc(6483))local j0={priv=14*R,board=24*R,tut=8*R}local function c4(i)return i.v end
a8('kn_snob',zCc(6484))
a8('kn_night',zCc(6485))
a8('kn_gift',zCc(6486))a8('kn_fight',zCc(6487))
a8('kn_talk',zCc(6488))a8('kn_widow',zCc(6489))
a8('kn_far',zCc(6490))
local function rj(b,x,p)local hy,fI,ki,xR=0,0,0,false
local oL=sN(p)if oL then hy,ki=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eR(g)if g.sch~=3 then
ki=ki+1
if i<7 then hy,fI=hy+3,fI+20 elseif i<16 then hy,fI=hy+5,fI+30 else hy,fI=hy+3,fI+10 end
end
if i<3 then xR=true end
if i<=18 then fI=fI+(g.sch==2 and j0.priv or g.sch==3 and j0.board or 0)+(g.tut and j0.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and ki>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fI=fI+y.rentAt(c,ae.plot)*M(ki,4)//5 end
end
local aB=0
if oL and not xR and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aB=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local ob=0
for B,g in ipairs(x.kids)do ob=ob+uZ(b,g)end
return hy,fI,aB,ob
end
f4.costs=rj
local F6=zCc(2324);
local wY={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local oc=zCc(2325);
local j_={1,3,5,7,9,11,13,15,18}local gv={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g4=zCc(2326);
a.on('week',g4)a.on('year',zCc(6491))local wC=aa.year
aa.year=zCc(6492)
f4.heirs=zCc(5428);
local yD=zCc(6493);
local IN=zCc(6494);
local rX=zCc(6495);
f4.continueAs=zCc(6496);
local nD={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}local C1={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}
local oX={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local rU=zCc(6497);
local kT=zCc(6498);
local function dz(k)return a.F(d(-3929),k)end
local sY=zCc(6499);
local GP=zCc(6500);
au.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}au.kid=zCc(4356)
au.upbring=zCc(5635)
local dG=zCc(3641);
au.tree=zCc(3642)
s.bare.heir=true
au.heir=zCc(3919)
local pj=au.dead
au.dead=zCc(6501)

Sim.coldEnv[2335]=function()return E,F6,M,N,R,S,a,aS,ah,dm,eR,gk,gv,iS,j_,k7,oc,rj,sN,uZ,wY,yP end
Sim.coldEnv[3615]=function()return E,G,GP,M,R,S,a,aS,aa,ah,au,bZ,d,dG,dz,eR,gR,gk,iS,k7,nD,py,rQ,rU,rj,s,uZ,vi,y end
Sim.coldEnv[3871]=function()return E,G,S,a,aa,ah,bZ,c3,d,eR,f4,fO,gR,gk,rU,s,u8,wM,yD end
Sim.coldEnv[4383]=function()return E,G,M,N,R,S,X,a,ah,c3,d,dT,eR,gR,hl,iS,kT,pO,rU,s,sG,wM,y end
Sim.coldEnv[5407]=function()return ah,eR,gk end
Sim.coldEnv[5663]=function()return E,N,S,a,ah,d,dT,eR,gR,gk,j0,rU,rj,sY,y end
Sim.coldEnv[6431]=function()return As,C1,CE,Ca,E,E5,G,IN,Jg,M,N,R,S,V,X,a,aJ,aS,aa,ag,ah,aj,bT,bZ,c3,c4,cG,d,dM,dT,e5,eR,f4,fO,fZ,gI,gJ,gR,gk,hO,hd,hl,iP,iS,jD,k7,l6,lO,ml,oC,oX,pO,pe,pj,py,qV,rQ,rX,rf,s,s0,sG,ti,u5,u8,vi,wC,ww,x0,y,yD,yt,za,zj,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
a.FORMAT,a.STEPS=1,{}local o2='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'local m7={}for j=1,64 do m7[o2:byte(j)]=j-1 end
local us={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function Gh(i,e)return tostring(i)<tostring(e)end
local function vs(w,k,dV,F)local nP,A={},0
F[#F+1]='#'..dV..k..':'for j=1,k do
local h=w[j]for g=dV-1,0,-1 do A=A+1;nP[A]=o2:byte((h>>6*g&63)+1)end
if A>=64 or j==k then F[#F+1]=string.char(table.unpack(nP,1,A));A=0 end
end
end
local function cR(w,F,j9)
if#F>=192 then
a.room()j9[#j9+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local nc=type(w)if nc=='number'then F[#F+1]=string.format('%d',w)elseif nc=='boolean'then F[#F+1]=w and'T'or'F'elseif nc=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',us)..'"'
elseif nc=='table'then
local k,al=0,0
while true do
local h=w[k+1]if h==nil then break end
k=k+1
al=al and math.type(h)=='integer'and h>=0 and h<16777216 and(h>al and h or al)end
local fX
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=k)then fX=fX or{};fX[#fX+1]=g end end
if not fX then
if k==2 and w[1]==w[2]and type(w[1])=='string'and w[1]:find('^\11...$')then F[#F+1]='@'..w[1]:sub(2);return end
if k>=6 and al then return vs(w,k,al<4096 and 2 or 4,F)end
end
F[#F+1]='{'for j=1,k do
if j>1 and w[j]==w[j-1]and type(w[j])=='string'then F[#F+1]='='else cR(w[j],F,j9)end
F[#F+1]=','end
if fX then
table.sort(fX,Gh)for B,g in ipairs(fX)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='
cR(w[g],F,j9);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..nc)end
end
function a.dump(w)a.room()local F,j9={},{}cR(w,F,j9)a.room()local d8=table.concat(F)if#j9==0 then return d8 end
j9[#j9+1]=d8
F=nil
a.room()return table.concat(j9)end
local function d2(l,j)local o=l:sub(j,j)if o=='{'then
local c,k={},0
j=j+1
while true do
o=l:sub(j,j)if o=='}'then return c,j+1 end
local K
if o=='['then
local C=l:find(']',j,true)assert(l:sub(C+1,C+1)=='=');K=assert(math.tointeger(l:sub(j+1,C-1)));j=C+2
else
local i,e=l:find('^[%a_][%w_:]*=',j)if i then K=l:sub(i,e-1);j=e+1
end
end
local w
if not K and o=='='then w,j=c[k],j+1 else w,j=d2(l,j)end
if K then c[K]=w else k=k+1;c[k]=w end
if l:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local C=j+1
while true do
local p=l:find('["\\]',C)if l:sub(p,p)=='"'then
local fz=l:sub(j+1,p-1)if fz:find('\\',1,true)then fz=fz:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fz,p+1
end
C=p+2
end
elseif o=='@'then
local dQ='\11'..l:sub(j+1,j+3)
return{dQ,dQ},j+4
elseif o=='#'then
local dV,bW,Z=l:match('^([24])(%d+):()',j+1)dV,bW=tonumber(dV),tonumber(bW)local c,c0={},Z+dV*bW
assert(c0<=#l+1,'a list is cut short')local k=0
while Z<c0 do
if dV==2 then
local i,e=l:byte(Z,Z+1)
k=k+1;c[k]=m7[i]<<6|m7[e]else
local i,e,v,u=l:byte(Z,Z+3)k=k+1;c[k]=m7[i]<<18|m7[e]<<12|m7[v]<<6|m7[u]end
Z=Z+dV
end
return c,c0
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=l:find('^-?%d+',j)
return assert(math.tointeger(l:sub(i,e))),e+1
end
end
function a.parse(l,aQ,as)local c,j=d2(l,aQ or 1)assert(j==(as or#l)+1,'trailing save data')return c
end
local lz,nr,oY='sim.txt','simb.txt','simhead.txt'local qf,kR,iR zZz.iR0=iR;zZz.qf1=qf;zZz.kR2=kR;
local function ky(ab)
a.room()local W,l,a6=pcall(ctx.storage.read,ctx.storage,ab)if not W and a.short(l)or W and l==nil and a6=='out_of_memory'then
a.relief()W,l=pcall(ctx.storage.read,ctx.storage,ab)end
if W and type(l)=='string'then return l end
end
function a.writeFile(ab,jn)
if not jn then return false end
local gg=ctx.storage
local W,fN,a6=pcall(gg.write,gg,ab,jn)if not W or fN==false or fN==nil and a6 then return false end
if gg.size then
local dZ,k=pcall(gg.size,gg,ab)if dZ and k then return k==#jn end
end
return ky(ab)==jn
end
local function yi(l,k,aQ,as)local w,j=k,aQ or 1
as=as or#l
while j+15<=as do
local i,e,o,v=string.unpack('<i4i4i4i4',l,j)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for C=j,as do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local p0=zCc(5399);
local t2=zCc(5400);
local fj=zCc(6502);
local w9='a save of a newer version'local t9=zCc(6503);
local mL zZz.mL3=mL;
local function Al()return a.st and a.st.day*1440+a.st.min end
local Cj=zCc(6504);
a.saved=zCc(5401);
local function wl()
local b=a.st.hero
zZz.iR0={v=a.FORMAT,name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local jn=a.dump(zZz.iR0)if ky(oY)~=jn and not a.writeFile(oY,jn)then
pcall(ctx.storage.remove,ctx.storage,oY)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5396);
function a.prepareSave()if zZz.kR2 or not(ctx and ctx.storage)then return end
local i,x,e,t=t2()if p0(i)then zZz.kR2=fj(i)and x or t
elseif e then zZz.kR2=t end
end
function a.sealed(fz,k)return'S2'..fz..'\n!'..yi(fz,k)..'\n#'..k end
local function yo(fz)a.prepareSave()local k2=zZz.kR2==nr and lz or nr
local k=zZz.qf1+1
if not a.writeFile(k2,a.sealed(fz,k))then return false end
zZz.qf1,zZz.kR2=k,k2
return true
end
local function Bo()a.st.build=a.ver
local fz=a.dump(a.st)a.collect()return yo(fz)end
local yT=zCc(6505);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local et=a.Log and a.Log.clock()local W,fN=pcall(a.fire,'beforeSave')if W then W,fN=pcall(Bo)end
if not W and a.short(fN)or W and not fN and a.POOL<2500 then a.relief();W,fN=pcall(Bo)end
if not W or not fN then return yT(fN)end
a.saveError,zZz.mL3=nil,Al()wl()a.fire('saved')if a.Log then a.Log.took('save',et);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5183);
local zC=zCc(6506);
a.restore=zCc(6507);
a.load=zCc(6508);
a.forget=zCc(6509);

Sim.coldEnv[3360]=function()return a,ky end
Sim.coldEnv[5152]=function()return a end
Sim.coldEnv[5408]=function()return a,ky,lz,nr,oY,p0,t2,zZz end
Sim.coldEnv[6432]=function()return Al,Cj,a,fj,ky,lz,nr,oY,p0,t2,t9,w9,wl,yT,yi,yo,zC,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local au=s.screens
local M,N,X=math.min,math.max,a.clamp
local fl={}a.Things=fl
local h7={'1 1 100 1850 9999 24 5 7 0 x','5 2 100 1850 9999 30 1 2 0 x','2 1 100 1850 9999 440 12 25 0 xo1','2 2 100 1850 9999 1120 14 30 0 xo1',
'3 1 100 1850 9999 720 25 30 0 x','4 2 100 1850 9999 360 8 10 0 x','6 2 100 1850 9999 960 28 60 0 x','6 3 100 1925 9999 2200 65 120 0 x','6 2 100 1910 9999 880 32 40 0 x','3 3 100 2000 9999 2600 2 3 0 x','6 1 100 1850 9999 320 4 0 0 xb1','6 2 100 1910 9999 640 8 0 0 xb2',
'6 2 100 1920 9999 1360 16 0 0 xb3','6 3 100 1955 9999 2480 26 0 0 xb4','5 1 100 1850 9999 240 7 10 0 xo3','5 3 100 1930 9999 1920 4 4 0 xo4','2 1 100 1850 9999 880 18 35 0 xo2','1 1 95 0 9999 40 4 5 0 n','1 1 55 0 9999 80 7 8 0 nE','1 2 45 1870 9999 160 10 14 0 ngS',
'1 2 70 0 9999 120 2 3 0 ng','1 1 70 0 9999 80 1 2 0 ng','1 2 75 1860 9999 160 4 8 0 ng','1 1 50 0 9999 160 9 7 0 ng','1 2 65 0 9999 200 12 10 0 ng','1 1 70 0 9999 120 8 7 0 ng','1 1 80 0 9999 120 2 3 0 ng','2 1 70 0 9999 560 16 30 45 kMo5',
'2 1 60 0 9999 240 5 12 30 kMo6','2 2 55 0 9999 360 3 40 40 kgMo7','2 2 45 0 9999 320 1 2 50 kgMo8','2 1 75 0 9999 160 6 15 50 k','2 1 55 0 9999 120 1 8 24 kZo7','2 2 60 1860 9999 280 2 2 10 kg','2 1 65 0 9999 200 3 4 35 k','3 2 45 0 9999 640 18 80 200 kM',
'3 2 45 1898 1965 1360 70 200 250 kH','3 1 55 1926 9999 1200 50 140 250 kHM','3 2 60 1951 9999 3400 140 600 300 kH','3 1 50 1870 9999 1520 90 250 260 kHM','3 1 55 0 9999 240 8 15 150 kgM','3 2 40 1895 9999 1280 11 16 180 k','3 1 65 1893 1975 320 20 50 120 kHM','3 1 55 0 9999 160 30 100 120 kgH',
'3 1 40 0 9999 80 32 90 500 kg','3 2 50 1905 9999 960 1 1 220 kgMo0','3 1 65 0 9999 200 10 30 70 k','4 1 70 0 9999 200 15 20 3 kgM','4 1 60 0 9999 120 3 3 12 kgM','4 1 55 0 9999 280 6 8 12 kM','4 1 55 0 9999 320 9 10 12 kM','4 2 45 0 9999 480 14 15 14 kM',
'4 1 60 0 9999 200 7 9 14 kg','4 2 45 1895 9999 360 8 10 12 kM','4 1 65 1850 9999 120 3 4 0 n','5 1 70 0 1962 160 3 3 0 n','5 1 70 1936 9999 240 1 1 6 k','5 1 65 1840 9999 120 4 4 5 kE','5 1 70 1860 9999 200 1 1 0 n','5 2 45 1890 9999 240 1 1 0 n',
'5 1 80 1865 9999 160 3 6 0 nM','6 1 80 0 9999 80 2 3 12 ko9','6 1 60 1900 9999 240 4 4 60 kM','6 1 60 1907 9999 280 8 13 80 kM','7 1 70 0 9999 80 3 20 1 fgW','7 1 60 0 9999 160 5 12 0 ngM','7 2 45 0 9999 280 3 6 150 fgM','7 2 40 0 9999 1200 1 1 400 kgMoa',
'7 1 80 1860 9999 80 0 0 0 n','7 1 100 0 9999 120 5 6 0 ngh0','7 1 100 0 9999 80 2 3 200 fgh1','7 1 100 0 9999 200 15 16 0 ngh2','7 1 100 0 9999 360 1 2 60 kgh3o8','7 1 100 0 9999 320 6 10 300 fgh4','7 1 100 0 9999 240 4 4 0 ngh5','7 1 100 0 9999 400 5 12 80 kgh6o8',
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local kJ=a.data(727,79,79,nil)local DQ=a.data(806,11,11,nil)local g6=a.data(817,18,18,nil)local ny=a.data(835,20,20,nil)local wR={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xw={'12d','12d'}
local Dh={[0]=0,8,18,40,65}local dl=#h7
local nV=1 zZz.nV0=nV;
local function da()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function j4()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aE(j)return a.T(ny:get(j))end
local ie=zCc(5434);
local function lS(z,x)return h7[z]:find(x,-9)~=nil end
local function lo(z)return h7[z]and h7[z]:match('o(%w)')end
local function ab(z)return a.T(kJ:get(z)[1])end
local function ka(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aK(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function h4(z)local e,t,l=j4(),da(),lo(z)if not l or aK(z)<=0 or t.off[z]then return false end
for g in pairs(e)do if g<z and aK(g)>0 and not t.off[g]and lo(g)==l then return false end end
return true
end
local f_=zCc(3135);
local nS=zCc(3136);
local fh=zCc(3137);
local gj=zCc(6510);
local b6=zCc(6511);
local eu=zCc(6512);
local function iS(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bw(bO,i)a.news(bO,0,i)end
local mh
local function k5(c)local q=a.st
if mh and mh.t==c.id and mh.day==q.day and mh.seed==q.seed then return mh end
local bL=y.pop(c)local B,m=J.xy(c.cells[1])local gL=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
mh={t=c.id,day=q.day,seed=q.seed,cls=bL<150 and 1 or bL<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//J.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gL,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return mh
end
local function gU()return a.year()*12+a.month()end
local function z7(c,z,ah)return ah.made and lS(z,'M')and a.hash(c.id,z,7)%3==0 end
local hu=zCc(5162);
local bp=zCc(5435);
local c4=zCc(5163);
local se=zCc(5164);
local cF=zCc(5165);
local cz=zCc(5436);
local pc=zCc(5172);
local Ib=zCc(5173);
local dg=zCc(5166);
local Ct=zCc(6513);
local EO=zCc(6514);
function fl.fx(ar,c)a.Self.apply(ar,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iu=zCc(6515);
local Fq=zCc(6516);
function fl.pack(bU)da().bag=N(da().bag,bU)end
function fl.has(z)return aK(z)>0 end
fl.worn,fl.give,fl.take,fl.name=h4,b6,eu,ab
fl.bonus=zCc(5669);
function fl.mech()return da().mech end
a.on('week',zCc(2327))a.on('night',function(b9)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if b9=='street'and aK(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cP=b.ill
if cP and cP.days==0 and cP.sev==1 and a.winter()and(h4(17)or aK(29)>0 or aK(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=xw[1],xw[2]end
end
end)local Iq=V.by.shift.run
V.by.shift.run=zCc(6517)
local Eu=V.by.apply.run
V.by.apply.run=zCc(5670)
local rz=zCc(6518);
local me=zCc(6519);
function fl.worth()local k,o=0,0;for B,w in ipairs(da().cars)do k,o=k+me(w),o+1 end return k,o end
local function In()return da().mech>=20 end
local fU=zCc(6657);
local f2=zCc(6658);
local mY=zCc(6659);
local ho zZz.ho1=ho;
local vm=zCc(3372);
local EN=zCc(6660);
local Ie=zCc(6661);
local h_=zCc(6662);
local Ia=zCc(6663);
fl.unable=zCc(6664);
fl.ride=zCc(6665);
local xv={cond='c',fuel='fuel',town='t'}fl.vehicle=zCc(5446);
local HW=zCc(6666);
fl.fixCost=zCc(6667);
local uL=V.by.go.run
V.by.go.run=zCc(6668)
aj.def('th_break',{t={'13F','13F'},x=zCc(6669),o={{zCc(6670),
zCc(6671),can=zCc(6672)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6673),can=zCc(6674)},{{'13P','13P'},function()
mY(150)return d(-4314)
end}}})local cd=zCc(5174);
local function hU(m,b)s.round(8,m,464,b,10)end
local qc=zCc(3373);
local function ja(h,m,l,r)local k=s.width(l,16)>r and 14 or 16;s.text(h,m,s.clip(l,k,r),k)end
local Ip=zCc(5167);
local Jc=zCc(6675);
au.shop=zCc(5168)
au.bag=zCc(3138)
au.th_store=zCc(5433)
local Gb=zCc(3374);
au.cars=zCc(3375)
au.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=k5(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5195)
s.personMore[#s.personMore+1]=zCc(6676)

Sim.coldEnv[2337]=function()return E,J,M,N,X,a,aK,bw,da,eu,fl,gU,h4,iS,ie,j4,k5,kJ,lS end
Sim.coldEnv[3105]=function()return Dh,E,Fq,a,aE,aK,cd,d,da,f_,fh,g6,h4,h7,hU,iS,ie,iu,j4,k5,kJ,ka,lS,lo,nS,s end
Sim.coldEnv[3361]=function()return DQ,E,EN,Gb,In,J,M,N,a,aE,cd,d,da,g6,hU,ja,k5,qc,s,vm,zZz end
Sim.coldEnv[3873]=function()return E,HW,Ia,Ie,J,M,a,aK,cd,d,da,eu,g6,hU,h_,k5,me,rz,s,y end
Sim.coldEnv[5153]=function()return E,Ib,Ip,Jc,N,X,a,aK,b6,bp,c4,cF,cd,cz,d,da,dg,dl,eu,f_,fh,fl,gU,gj,h4,h7,hU,iS,ie,iu,ja,k5,kJ,ka,lo,pc,qc,s,se,wR,y,z7,zZz end
Sim.coldEnv[5409]=function()return E,a,aK,ab,b6,cd,d,da,dl,eu,g6,gU,gj,h4,h7,hu,iS,j4,k5,nS,xv end
Sim.coldEnv[5665]=function()return E,Eu,M,a,aK,d,fl,j4,kJ end
Sim.coldEnv[6433]=function()return Ct,E,Iq,J,M,N,V,X,a,aE,aK,ag,b6,bw,cF,d,da,eu,f_,fh,fl,g6,gU,gj,h4,iS,ie,j4,kJ,lS,lo,y end
Sim.coldEnv[6689]=function()return Ct,E,EO,J,M,V,X,a,aE,aK,ab,aj,bw,c4,cd,d,da,eu,f2,fU,fl,g6,h4,h7,hU,ie,ja,kJ,lS,mY,me,nS,qc,rz,s,uL,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local au,X,ai,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function S()return a.st.hero end
local j_=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local e4=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aL=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local s4={'heart','tb','ulcer','tumor','sugar','back'}local kP={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local pz=0 zZz.pz0=pz;
local aJ=zCc(4679);
local aB=zCc(2328);
local eb=E.employer
local cF=zCc(3592);
local cT=zCc(6677);
local function aI(z,eL,ab,c)c.id,c.cat,c.name=z,eL,ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
V.list[#V.list+1]=c
V.by[z]=c
end
local ct=zCc(3593);
local dv=zCc(5153);
setmetatable(E.CAUSE,{__index=function(B,g)return e4:get('cause')[g]end})aC.kill=zCc(6678);
local n5=zCc(6679);
aC.catch=zCc(6680);
local ba=zCc(6681);
local c4=zCc(6682);
aC.hurt=zCc(6683);
aC.maim=zCc(6684);
aC.road=zCc(6685);
local function xI()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fC=zCc(3360);
aI('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cF()end,
run=zCc(6686)})aI('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5385),run=zCc(6687)})local C5=600
local rp=zCc(3594);
aI('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6688)})aI('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6689)})aI('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6690)})aI('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aI('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6691)})
aI('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6692)})do
local i=V.by.doctor
local qo=i.test
i.test=function(b,...)return qo(b,...)or cF()end
end
local hR=zCc(2329);
local ar=zCc(2330);
local EQ=zCc(4680);
local dy=zCc(2331);
local qO={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do aj.def(z,setmetatable({id=z},qO))end
for B,g in ipairs(kP)do aj.def('te_'..g,setmetatable({id='te_'..g},qO))end
function aC.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aC.lived(g,k)local o=aC.temper().c;o[g]=(o[g]or 0)+(k or 1)end
aC.has=zCc(6693);
aC.give=zCc(6694);
local D3={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aC.points=zCc(6695);
aC.odds=zCc(4906);
aC.try=zCc(4907);
local function bh(b)return b.fame and b.fame[b.town]or 0 end
local bW=zCc(2332);
local HZ=zCc(5157);
local IS=zCc(2333);
local zo=zCc(3907);
local Bk=zCc(4682);
local function K(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nh(w,i)if type(w)=='function'then return w(i)end return G(w)end
local xb={'19U','19U'}local Cq=zCc(4683);
local vU=au.scene
au.scene=zCc(4684)
local HI=aj.push
function aj.push(z,i)local q=a.st
local aX,v=q and q.habit,aj.defs[z]local u=aX and not aX.off and v and q.hero and not q.hero.dead and not aC.busy and aX.on[K(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aY=D and nh(D[1],i)or''local fj,fI=aY:match('%$(%d+)%.?(%d*)')local O=fj and tonumber(fj)*100+(tonumber(fI)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and O*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return HI(z,i)end
au.habits=zCc(3908)
aC.craftName=zCc(5650);
aC.craftPair=zCc(6696);
local function t3(g)return a.Work.craftId(g)end
aC.jobCraft=t3
function aC.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aC.craftBonus=zCc(5651);
local gY=zCc(6697);
aC.gain=zCc(6698);
do
local i=V.by.shift
local st=i.run
i.run=function(b,c,j,h)local bA,g=eb(b)local T,F_=b.job,b.hurt.work or 0
local av=st(b,c,j,h)if b.dead or b.job~=T then return av end
local z=t3(g)local cv=aC.craft(z)aC.gain(z,math.max(10,40-cv//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>F_ then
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
local cW=V.by.go
local uL=cW.run
cW.run=function(b,...)local A=a.st.min
local av=uL(b,...)local f6=aC.road(a.st.min-A)return f6 and f6~=''and av..' '..f6 or av
end
end
au.crafts=zCc(3608)
local qM,mi={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local ho=zCc(5417);
local zW=zCc(6699);
aI('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5418),run=zCc(6700)})aI('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5386),run=zCc(6701)})
for cv=1,3 do
local i=V.by['study'..cv]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cv then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=zW
end
au.study=zCc(5419)
aC.near=zCc(3598);
do
local eL=au.cat
au.cat=function(o)if o=='study'then return au.study()elseif o=='care'then return au.body()end return eL(o)end
end
local wJ={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fh=zCc(3361);
aC.cover=zCc(6702);
do
local rc,st=V.can,V.run
V.can=function(i,j,h)
if not wJ[i.id]then return rc(i,j,h)end
local b=S()local k=fh()b.cash=b.cash+k
local an,Q=rc(i,j,h)b.cash=b.cash-k
return an,Q
end
V.run=function(i,j,h)if not wJ[i.id]or V.can(i,j,h)then return st(i,j,h)end
local b=S()local ap
if i.id=='cure'then local u=b.ail and b.ail[h];ap=u and c4(h,u.s)or 0
else ap=V.costOf(i,E.town(),V.place(i,j))or 0 end
local cd=aC.cover(ap)local W,av,Q=st(i,j,h)if W and cd~=''then av=(av or'')..cd;a.note(av)end
return W,av,Q
end
end
local Dc={'body','clinic','care'}local uS=zCc(3599);
au.clinic=zCc(3600)
au.body=zCc(3362)
au.care=zCc(3369)
au.temper=zCc(5425)
s.selfMore=s.selfMore or{}
au.self=zCc(5154)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aC.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local G2=E.night
function E.night(b9)local b,iv=S(),a.weekday()local o,B9=b.course,b.energy
if o and iv>=2 and iv<=4 and not b.jail and not b.army then
if b9~='ward'and(o.kind>3 or not a.st.way and b.town==o.town and ho(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then zW(b)
else o.miss=o.miss+1 end
end
G2(b9)if b.dead then return end
local c8,_=aC.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,u in pairs(b.ail or{})do if u.s>=2 and not n5(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(B9<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(ai(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if ai(1000000)<=a.risk(2)then return aC.kill('luck',e4:get('luck')[ai(4)])end
if b.jail or b.army or aj.waiting()>0 or _-(c8.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cX=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and B9<=18
if cX and _-(c8.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and aj.push('care_'..g,{})then
c8.care[g],c8.any=_,_
return
end
end
end
local function Jx(b,g)local i,cX=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cX and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wC=E.newYear
E.newYear=zCc(6703);
local ak=a.Day
local e1=ak.one
function ak.one()if not aC.stop and aj.waiting()==0 then e1()end end

Sim.coldEnv[2338]=function()return E,G,HZ,IS,Jx,R,S,X,a,aB,aC,aJ,aL,ai,aj,ar,bW,bh,cF,cT,e4,eb,hR,kP,n5,s,s4,xI,y,zZz end
Sim.coldEnv[3362]=function()return E,G,S,V,a,ah,ba,c4,cF,ct,d,dv,e4,eb,fC,n5,s,s4,uS,xI,y end
Sim.coldEnv[3618]=function()return C5,Dc,E,G,J,S,V,a,aC,ah,cF,ct,d,e4,gY,rp,s,uS,y end
Sim.coldEnv[3874]=function()return a,aj,d,nh,zo end
Sim.coldEnv[4642]=function()return Bk,Cq,E,EQ,G,K,R,S,a,aC,aJ,ah,aj,bh,d,dy,j_,vU,xb,y,zo,zZz end
Sim.coldEnv[4898]=function()return E,X,aC,ai end
Sim.coldEnv[5154]=function()return E,G,aC,aL,ah,ai,d,dv,kP,s end
Sim.coldEnv[5410]=function()return E,G,R,S,a,aB,aC,aL,ag,ah,cF,ct,d,dv,e4,eb,ho,kP,mi,qM,s,y end
Sim.coldEnv[5666]=function()return G,aC,e4,t3 end
Sim.coldEnv[6690]=function()return D3,E,G,R,S,X,a,aB,aC,aL,ah,ai,ba,c4,cT,d,e4,eb,ho,mi,qM,rp,wC,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au,X,N,M,ah,G,at=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cS,eg,rI,cm=nil,0,nil,1 zZz.cm0=cm;zZz.cS1=cS;zZz.eg2=eg;zZz.rI3=rI;
local tu=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and tu:get(g.id)return n and n[1]or 10
end
local wK=a.data(962,8,8,nil)
local qI=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local wX=a.data(986,16,16,nil)local wW={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aL=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local s3=a.data(1007,21,21,nil)local iA=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bQ()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local tz=zCc(5652);
function I.resetTab()zZz.cm0=1 end
local function jJ(c,bt)local g=y.at(c,bt);return g and tu:get(g.id),g end
local Dd={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5653);
I.title=zCc(5654);
I.postName=zCc(5655);
local fT=zCc(5656);
local eb=E.boss
local b6=zCc(3892);
local function AN(b,bU)return X((b.skill-ag.tier[bU].skill)//3,0,25)end
local kE=zCc(3605);
I.shiftPay=zCc(6704);
I.weekPay=kE
I.week=bQ
local od=zCc(3893);
local bh=zCc(6705);
local jo=zCc(5671);
local ar=zCc(6706);
local f2=zCc(3894);
local DY='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fU=zCc(3895);
I.caught=zCc(6707);
local oB=zCc(3896);
local ck=zCc(6708);
local BO
local function gW(j)return{function(i)return ck(G(iA:get(i.id).o[j][1]),i)end,function(i)
local D=iA:get(i.id).o[j]local b=a.st.hero
local u,av,AS=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),at(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,av=D.bad,D.bt end
if D.act then AS=BO(D.act,i)end
local l=u and ar(u)or''av=AS..(av and ck(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local jh={gW(1),gW(2),gW(3)}for k=1,3 do
local D={}for j=1,k do D[j]=jh[j]end
aj.def('wk'..k,{t=zCc(6709),x=zCc(6710),o=D})
end
I.happen=zCc(2335);
local Bz=V.by.shift
local Hd=Bz.run
Bz.run=zCc(6711)
local vo=E.unfit
E.unfit=zCc(5657);
local dM=V.by.apply
local r5,G8=dM.test,dM.run
dM.test=zCc(5658)
dM.run=zCc(5672)
local A3=V.by.raise
local Hc=A3.run
A3.run=zCc(6712)
local Hb=E.night
function E.night(b9)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cO=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
Hb(b9)if cO>0 and q.day%7==6 then zZz.eg2=zZz.eg2+cO end
end
local zq=zCc(6713);
I.hard=zCc(6714);
local vm=zCc(3889);
local zh=zCc(3886);
local bx=zCc(3890);
local zg=zCc(3897);
au.gigs=zCc(3891)
local il=zCc(6715);
local sO=zCc(6716);
local Ch=zCc(6717);
BO=zCc(6718)
local zl=zCc(6719);
local I6=zCc(6720);
local I5=zCc(6721);
au.mission=zCc(4397)
local kM={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local H6=zCc(6722);
local vT=zCc(6723);
local t4=zCc(6724);
local Bl=zCc(6725);
local kW=zCc(6726);
au.run=zCc(4675)
local wH={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local H9=zCc(5675);
au.work_done=zCc(5676)
local fa=zCc(5659);
local jc=zCc(5660);
local zT=zCc(5661);
au.work=zCc(5662)
local r4=s.go
function s.go(ab,cJ)
local q=a.st
local b=q and q.hero
local T=b and b.job
if ab=='trip'and T and type(cJ)=='number'and T.town==b.town and cJ~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then ab='job_leave'end
return r4(ab,cJ)
end
au.job_leave=zCc(4353)
local ak=a.Day
local yj=zCc(3872);
a.on('load',yj)a.on('begin',function()yj()a.st.wk=nil
end)local mF zZz.mF4=mF;
local Hi=zCc(6727);
aj.onward=Hi
aj.left=zCc(6728);
function aj.halt()zZz.mF4=nil end
a.on('clear',aj.halt)
local EJ=zCc(6729);
local function gP(n,c0)local b,r=a.st.hero,bQ()zZz.mF4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=c0,zZz.eg2,a.ru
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
zZz.mF4={st=a.st,top=al[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not c0 and n.want==7 and r.rem<=0 then
if al[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(EJ(n))end
elseif al[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function o7(q,n)if q~=a.st then return end
local b,r,aC=q.hero,bQ(),a.Body
local c0
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
for B=1,M(n.want-n.n,7)do
if aj.waiting()>0 or q.story and q.story.pend and not q.story.off then
c0=d(-5807);break
end
local _,cP,T,ae=q.day,b.ill,b.job,b.home
if n.want>1 then
local f=a.Plan.get()
if f.auto and cP then
local i=V.by.doctor
if cP.sev==2 or b.army or b.jail or q.way or V.can(i)or b.cash-V.costOf(i,E.town(),V.place(i))<f.floor or not V.run(i)or b.ill then
c0=d(-5808);break
end
n.visits=(n.visits or 0)+1
if aj.waiting()>0 or b.dead then break end
end
if f.quiet then a.Plan.running=n end
end
if a.Plan.running then
local W,a6=pcall(ak.one)a.Plan.running=nil
if not W then error(a6)end
else ak.one()end
n.n=n.n+q.day-_
c0=b.dead and''or q.day==_ and d(-5809)
or b.ill and(not cP and(n.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and n.want>1)and d(-5810)or T and not b.job and d(-5811)or ae and not b.home and d(-5812)
or b.food<=0 and d(-5813)or zZz.rI3 or aC.stop~=''and aC.stop or(n.want>1 and a.Plan.stop(b))or nil
if not c0 and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
c0=d(-5814)
end
if c0 or aj.waiting()>0 or b.army or q.way then break end
end
aC.stop=nil
if c0 or n.n>=n.want or aj.waiting()>0 or b.army or q.way then return gP(n,c0)end
n.paid=zZz.eg2
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function kz()if s.busyGo~=kz then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local W,a6=a.Log.call('plan',o7,q,n)if not W then a.err=a6;a.note(tostring(a6))end
if not s.busy and not b.dead then a.Story.tick();aj.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,kz
if ctx.after then
local W,w,a6=pcall(ctx.after,ctx,30,kz)if W and w~=false and not a6 then return end
end
kz()end
function ak.live(k,kz)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or k<=0 then return end
zZz.eg2,zZz.rI3,a.Body.stop=0,nil,nil
local r=bQ()
local n=kz and(r.pending or r.report)if n and n.want-n.n==k and n.day+n.n==q.day then
zZz.eg2=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,k),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
o7(q,n)end
local ol=zCc(6730);
au.week_plan=zCc(5638)
au.week_report=zCc(5640)
a.on('week',zCc(2336))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local _=q.day
if _%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,n=r.trip,r.run
if o then
sO(o)if not o.on then
if _>o.s+3 then r.trip=nil end
elseif b.town==o.c and _-1<=o.e then
b6(eb()or'world',o.m,'trip')if _%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=_-1
a.Career.shift(b,q.towns[T.town],_-1)end
if o.d~=_-1 then o.p=o.p+1 end
end
if _==o.e then zZz.rI3=d(-5846)end
elseif _>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or _>n.day+5 then r.run=nil else b6(eb()or'world',40,'trip')end
end
end)local gE=s.dealsMore
gE[#gE+1]={{'1Od','1Od'},'gigs'}gE[#gE+1]={{'1QJ','1QJ'},'week_plan'}gE[#gE+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2339]=function()return E,I,J,M,N,R,a,aL,aa,aj,at,b6,bQ,iA,jJ,qI,y end
Sim.coldEnv[3619]=function()return AN,E,N,a,y end
Sim.coldEnv[3875]=function()return DY,E,G,I,M,N,R,V,X,a,ah,at,b6,bQ,bh,bx,d,f2,fT,fU,jJ,jo,oB,od,qI,s,vm,wW,wX,y,zg,zh,zZz end
Sim.coldEnv[4387]=function()return E,G,I,I5,I6,N,a,aL,ah,at,bQ,ck,d,il,jo,kE,r4,s,s3,sO,y,zl end
Sim.coldEnv[4643]=function()return Bl,G,H6,I,N,R,a,ah,at,bQ,d,eb,jJ,kM,kW,s,tz,vT,wK,y end
Sim.coldEnv[5667]=function()return AN,Dd,E,G,G8,H9,I,N,V,a,ag,ah,ak,at,bQ,d,fT,fa,jJ,jc,jo,kE,ol,r5,s,tu,tz,vo,wH,y,zT,zq,zZz end
Sim.coldEnv[6691]=function()return Ch,E,G,Hc,Hd,I,J,M,N,R,V,X,a,aL,aa,ag,ah,aj,ak,ar,at,b6,bQ,bh,ck,d,eb,f2,fU,iA,il,jJ,jo,kE,kM,oB,od,qI,s,s3,sO,t4,vT,y,zl,zq,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,J,y,E,V,s,aa,aj=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au,bi,X,at,aB=s.screens,a.hash,a.clamp,a.money,a.pay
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
local bh=zCc(4641);
local function cG(l)return a.Story.sums(l)end
local gI=zCc(6731);
local ba=zCc(6732);
a.moneyOdds=ba
local function ed(k)return a.rnd(100)<=k end
local gw=zCc(6733);
local Eg=zCc(6734);
local bE=zCc(5196);
local yW=zCc(4642);
local yS=zCc(4643);
local j3=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aL={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local u4=zCc(3332);
local iT=zCc(6735);
I.limit=zCc(3333);
local EG=zCc(6736);
function I.owed()local k=0;for B,L in ipairs(dH().ln)do k=k+L.p end return k end
function I.papers()local A,k=dH(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6737);
local fJ=zCc(6738);
local HS=zCc(6739);
local vX zZz.vX0=vX;
local Bd=zCc(6740);
local kB=zCc(6741);
local zD=zCc(6742);
I.service=zCc(3334);
local Gv=zCc(6743);
local d4=zCc(6744);
au.bank=zCc(3335)
local vu=zCc(5402);
local q7=zCc(5403);
local jD=zCc(5404);
local o5=zCc(5405);
local eZ=zCc(4609);
local wz=zCc(6745);
I.buy=zCc(6746);
I.sell=zCc(6747);
local bx=zCc(6748);
local jr=zCc(6749);
local b6=zCc(6750);
local GN=zCc(6751);
local G5=zCc(5406);
local yh=zCc(5407);
local yg=zCc(5408);
local cl=zCc(6752);
local cm=1 zZz.cm1=cm;
au.stock=zCc(5409)
au.paper=zCc(4610)
local Ic=V.by.sell.run
V.by.sell.run=zCc(6753)
local If=V.by.sell_home.run
V.by.sell_home.run=zCc(6754)
a.on('begin',zCc(2337))local F3=zCc(6755);
local dw=zCc(6756);
aj.def('sx_meet',{t={'1Uc','1Uc'},x=zCc(6757),
o={{function()return cG(d(-6056))end,zCc(6758)},
{{'1Uh','1Uh'},zCc(6759)},
{{'1Uj','1Uj'},zCc(6760)}}})aj.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6761),o={{function()return cG(d(-6065))end,zCc(6762)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local p6=y.price
local f5=zCc(3128);
local i1=zCc(5197);
y.price=zCc(3129);
local pM=zCc(6763);
local cA=zCc(6764);
local cF=zCc(6765);
local yn=zCc(6766);
local AV=zCc(6767);
local j5=zCc(6768);
local E1=zCc(6769);
local m0=zCc(6770);
for B,z in ipairs{'buy','buy_home'}do
local i=V.by[z]local qo,dy=i.test,i.run
i.test=function(b,c,j,h)local p=z=='buy'and h and i1(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qo(b,c,j,h)end
i.run=function(b,c,j,h)local A,K=dH(),c.id*1000+h
local v=A.o[K]local w=v and v.a and p6(c,h)local F=dy(b,c,j,h)A.o[K]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local no={h={20,30,50},b={40,50,60},g={0}}
local nG={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local ou=zCc(6771);
local CF=zCc(6772);
function I.own(Q,ap)return ap*no[Q][1]//100 end
local x8=zCc(6773);
local Be=zCc(6774);
I.credit=zCc(6775);
I.creditRow=zCc(6776);
au.loan=zCc(4391)
local k6=zCc(6777);
local O=0 zZz.O2=O;
au.owner=zCc(4408)
au.bid=zCc(3336)
au.ads=zCc(3130)
local HT=zCc(4644);
local kS=zCc(6778);
au.press_man=zCc(4645)
a.on('week',function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local _,c=q.day,E.town()if A.ln[1]then Gv(b,A)end
if A.a then
GN(A)if next(A.own)and eZ()and aj.waiting()==0 and bi(q.seed,_,5,71)%30==0 then
local j=2+bi(q.seed,_,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then aj.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then F3(b,A)end
for K,v in pairs(A.o)do
local a5=_-(v.u or 0)if v.paid then if not v.f and a5>=336 then A.o[K]=nil end
elseif a5>56 then A.o[K]=nil end
end
local C=A.j[c.id]if C and C.r~=0 and(C.hush or 0)<_ and y.has(c,'ads')and a.rnd(6)==1 then
if(C.paid or 0)>_ or C.r>=25 then kS(c,C,true)elseif C.r<=-25 then kS(c,C,false)end
end
end)local function ad(bO,ab,i9)s.dealsMore[#s.dealsMore+1]={bO,ab,i9}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(6779)

Sim.coldEnv[2340]=function()return a end
Sim.coldEnv[3108]=function()return E,G,a,ag,at,bi,d,f5,p6,s,y end
Sim.coldEnv[3364]=function()return E,EG,G,HS,I,M,N,R,S,X,a,aL,ah,at,cG,d,d4,dH,gw,i1,iT,j3,j5,k6,s,u4,y,zD,zZz end
Sim.coldEnv[3620]=function()return dH end
Sim.coldEnv[4388]=function()return AV,Be,CF,E,E1,Eg,G,I,M,S,V,a,aL,aa,ah,at,ba,cF,d,d4,gI,i1,j3,k6,m0,nG,no,ou,pM,s,y,yS,yW,yn,zZz end
Sim.coldEnv[4644]=function()return E,G,HT,I,M,N,R,S,X,a,aB,aa,ah,at,bE,bh,bx,cG,d,d4,dH,eZ,ed,gI,j3,jD,jr,kS,o5,q7,s,wz,y,yS,yW,yg,yh end
Sim.coldEnv[5156]=function()return a,bE,bi,dH,f5,y end
Sim.coldEnv[5412]=function()return E,G,G5,J,M,N,R,S,a,aB,ag,ah,at,bi,cl,d,dH,gw,j3,jD,o5,q7,s,vu,wz,y,yg,yh,zZz end
Sim.coldEnv[6692]=function()return AV,Bd,Be,CF,E,G,I,Ic,If,J,M,N,R,S,V,X,a,aB,aL,aa,ah,aj,at,b6,bh,bi,cA,cF,cG,cl,d,dH,dw,eZ,ed,fJ,gI,i1,iT,j3,jD,jr,kB,nG,no,ou,p6,pM,q7,s,u4,x8,y,yn,zD,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,s,aa,aj,V=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local au,X,G,ah,at,bi,aB=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,N=math.min,math.max
local aC={}a.Biz=aC
local ak=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g2()return a.st.day end
local is=zCc(3349);
local function cl(c,j)
local f=c and c.plots[j]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local Z=zCc(3350);
local Gc=zCc(6780);
local Dl,jZ=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do jZ[z]=37+k end
local tt={'mine','farm','sawmill','fishery','factory'}local function bh(z,k)a.Self.fame(z,k)end
local x5=zCc(3355);
local ac=zCc(6781);
local bE=zCc(6782);
local ba=a.moneyOdds
local cI=zCc(6783);
local dT=zCc(6784);
local b6=zCc(6785);
local eg=zCc(6786);
local function fX()local F={}for K in pairs(q().f)do F[#F+1]=K end
table.sort(F)return F
end
local b3=zCc(6913);
local ek=zCc(6914);
local n1=zCc(3345);
local pE=zCc(6915);
local cU=zCc(3343);
local h1=zCc(6916);
local gU=zCc(6917);
local sK=zCc(6918);
local gb=zCc(6919);
local jj={s=4,p=5,l=8,d=5,w=5}local Cv=zCc(6920);
aC.pct=zCc(6921);
local kF=y.yield
y.yield=zCc(6922);
local aM=zCc(6923);
local Ao=zCc(6924);
local aA=zCc(6925);
local ck=zCc(6926);
local ctx=zCc(6927);
local q0=zCc(6928);
local eX=zCc(6929);
local bl=zCc(6930);
local De={[5]='bribe',[34]='extortion',[32]='bribe'}local aS
local se=zCc(6931);
local FO=zCc(6932);
local dM=zCc(6933);
aC.apply=dM
local tZ=zCc(6934);
local u0=zCc(6935);
local aY=zCc(6936);
local mm={}for k=1,4 do mm[k]={function(i)return aY(i,k)end,function(i)return tZ(i,k)end}end
aj.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return ck(G(ak:get(i.k).x),i)end,who=aA,o=setmetatable({},{__index=zCc(6937)})})aS=zCc(6938)
local eH=zCc(6939);
local HG=zCc(6940);
local l9=zCc(6941);
local aJ=zCc(6942);
local H_=zCc(6943);
local EF=zCc(6944);
local Im=zCc(2338);
local function mc(lb)local l=q()for B,c in ipairs(lb and{lb}or a.st.towns)do
for j,f in ipairs(c.plots)do
local K=c.id*1000+j
if l.f[K]and(l.f[K].k~=f&63 or not cl(c,j))then l.f[K]=nil end
if cl(c,j)then ac(K)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
mc()for B,K in ipairs(fX())do
local c,j,g,x=Z(K)if x and y.stageOf(c.plots[j])~=1 then EF(K,x,c,j,g)end
end
Im(l,b,g2())
end)local j8=zCc(6945);
aC.build=j8
function aC.start(c,j)ac(c.id*1000+j)end
local function d5(c,Q,Z)return function()s.go('project',{t=c.id,at=Z,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aR=zCc(3117);
local hL=zCc(6946);
local qD='0123456789!#&/:;<=>@_{|}~,'local Di={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qC={}for k=1,#qD do qC[qD:sub(k,k)]=k end
aC.of=zCc(4186);
aC.alias=zCc(6947);
aC.room=zCc(6948);
aC.fitting=zCc(6949);
aC.cells=zCc(6950);
aC.rooms=zCc(6951);
local cF=zCc(6952);
local IA=zCc(6953);
local k1=zCc(6954);
local j5=zCc(6955);
local Ig=zCc(6956);
local Id=zCc(6957);
local lU=zCc(6958);
local f8=zCc(6959);
local xX=zCc(3346);
au.biz=zCc(3344)
au.biz_one=zCc(3352)
au.biz_rival=zCc(3358)
au.biz_gear=zCc(3351)
local function E7()aC.br=aC.br%5+1 end
au.biz_open=zCc(3356)
au.biz_big=zCc(3347)
au.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5198)

Sim.coldEnv[2341]=function()return M,N,X,a,aS,ak,at,b6 end
Sim.coldEnv[3109]=function()return J,a,d,y end
Sim.coldEnv[3365]=function()return Ao,Cv,E,E7,G,IA,Id,Ig,M,N,S,Z,a,aC,aM,aR,aa,ag,ak,at,b3,bE,ba,bi,cF,cU,cl,d,d5,eH,eX,f8,fX,g2,gU,gb,h1,hL,is,j5,jZ,k1,lU,mc,n1,q,s,tt,x5,xX,y end
Sim.coldEnv[4133]=function()return cl,q end
Sim.coldEnv[5157]=function()return ac,cU,cl,d,s,y end
Sim.coldEnv[6693]=function()return Dl,Gc,M,N,S,a,aB,aC,at,bi,cl,d,dT,is,q,x5,y end
Sim.coldEnv[6949]=function()return Ao,Cv,De,Di,E,FO,G,HG,H_,M,N,S,V,X,Z,a,aA,aB,aC,aJ,aM,aS,aa,ac,ag,ah,aj,ak,at,b3,b6,bE,bh,bi,bl,cI,cU,ck,cl,ctx,d,dM,dT,eX,eg,ek,g2,gU,gb,hL,is,jZ,jj,kF,l9,mm,n1,pE,q,q0,qC,qD,s,sK,se,tt,u0,y end
end

end}
