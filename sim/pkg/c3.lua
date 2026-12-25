return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,V,s,aa,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au=s.screens
local W,M,P=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cF=a.Story and a.Story.sums or function(l)return l end
local f3={}a.Family=f3
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gj()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function k2(k)for B,f in ipairs(S().pp)do if f.kin==k then return f end end end
local eM=zCc(6237);
f3.kidAge=eM
local iP=zCc(3639);
local function sL(p)local b=S();return not E.held(b)and p and p.mate>=2 and b.home and b.home.town==p.town or false end
local bY=zCc(6238);
local fM={s=1}local gP=zCc(6239);
local rO=zCc(6240);
local oz=zCc(6241);
local sZ=zCc(6242);
local vg=zCc(6243);
local yO=zCc(6244);
local uX=zCc(6245);
local dP=zCc(6246);
local gG=zCc(6247);
local iM=zCc(6248);
local sE=zCc(6249);
local u3=zCc(6250);
local pK=zCc(6401);
local u6=zCc(6402);
local wL={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c2=zCc(6403);
local hi=zCc(6404);
f3.kidName,f3.age,f3.lift,f3.mate=gP,eM,hi,gj
local fX=zCc(6405);
local bS=zCc(6406);
local gH=zCc(6407);
local pb=a.People.cases
local jz=zCc(6408);
local l2=zCc(6409);
local aJ=zCc(6410);
local dI=zCc(6411);
local lK=zCc(6412);
local rb=zCc(6413);
local yw,yq zZz.yq0=yq;zZz.yw1=yw;
local Hp={__index=zCc(6414)}local function a7(z,Gz)aj.def('f_'..z,setmetatable({Gz,z},Hp))end
local Jc=zCc(6415);
local aS=zCc(6416);
local function dj()return aj.waiting()==0 end
local function wv()return gj()end
local Jo=zCc(6417);
local function Jp(i)return k2(i.kin)end
local hL=zCc(6418);
local ys=zCc(6419);
f3.canCourt=zCc(6420);
local E1=zCc(6421);
s.personMore[#s.personMore+1]=zCc(6422)
local pu=zCc(6423);
local qR
function f3.kid(dR,dv,k)return qR(dR,dv,k)end
qR=zCc(6424)
local ha=zCc(6425);
local Ap=zCc(6426);
local mh={who=wv}a7('love_first',zCc(6427))local CB=zCc(6428);
a7('wedding',zCc(6429))a7('quarrel_money',zCc(6430))a7('quarrel_time',zCc(6431))a7('partner_ill',zCc(6432))a7('partner_offer',zCc(6433))
a7('partner_day',zCc(6434))a7('leaving',zCc(6435))a7('expecting',zCc(6436))local x_=zCc(6437);
a7('born',zCc(6438))a7('adopt',zCc(6439))
local e2={who=Jo}a7('k1',zCc(6440))
a7('k3',zCc(6441))
a7('k5',zCc(6442))a7('k7',zCc(6443))
a7('k9',zCc(6444))a7('k11',zCc(6445))a7('k13',zCc(6446))a7('k15',zCc(6447))
local B7=zCc(6448);
a7('k18',zCc(6449))
a7('k_letter',zCc(6450))a7('k_wed',zCc(6451))
local zi=zCc(6452);
a7('gk_born',zCc(6453))
a7('gk_first',zCc(6454))
a7('gk_why',zCc(6455))
a7('gk_summer',zCc(6456))a7('gk_glass',zCc(6457))
a7('gk_ask',zCc(6458))a7('gk_grown',zCc(6459))
a7('gk_tea',zCc(6460))
local y9=zCc(6461);
a7('k_help',zCc(6462))
local tg={who=Jp}a7('kin_ill',zCc(6463))
a7('kin_parcel',zCc(6464))
a7('kin_help',zCc(6465))
a7('kin_dead',zCc(6466))a7('kin_house',zCc(6467))local jX={priv=14*R,board=24*R,tut=8*R}local function c3(i)return i.v end
a7('kn_snob',zCc(6468))
a7('kn_night',zCc(6469))
a7('kn_gift',zCc(6470))a7('kn_fight',zCc(6471))
a7('kn_talk',zCc(6472))a7('kn_widow',zCc(6473))
a7('kn_far',zCc(6474))
local function rf(b,x,p)local hv,fG,ke,xQ=0,0,0,false
local oI=sL(p)if oI then hv,ke=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eM(g)if g.sch~=3 then
ke=ke+1
if i<7 then hv,fG=hv+3,fG+20 elseif i<16 then hv,fG=hv+5,fG+30 else hv,fG=hv+3,fG+10 end
end
if i<3 then xQ=true end
if i<=18 then fG=fG+(g.sch==2 and jX.priv or g.sch==3 and jX.board or 0)+(g.tut and jX.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and ke>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fG=fG+y.rentAt(c,ae.plot)*M(ke,4)//5 end
end
local aB=0
if oI and not xQ and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aB=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local n8=0
for B,g in ipairs(x.kids)do n8=n8+uX(b,g)end
return hv,fG,aB,n8
end
f3.costs=rf
local F2=zCc(2324);
local wX={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local n9=zCc(2325);
local jW={1,3,5,7,9,11,13,15,18}local gu={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g2=zCc(2326);
a.on('week',g2)a.on('year',zCc(6475))local wB=aa.year
aa.year=zCc(6476)
f3.heirs=zCc(5428);
local yC=zCc(6477);
local IJ=zCc(6478);
local rV=zCc(6479);
f3.continueAs=zCc(6480);
local nB={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}local CZ={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}
local oU={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local rS=zCc(6481);
local kO=zCc(6482);
local function dv(k)return a.F(d(-3929),k)end
local sW=zCc(6483);
local GL=zCc(6484);
au.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}au.kid=zCc(4356)
au.upbring=zCc(5635)
local dC=zCc(3641);
au.tree=zCc(3642)
s.bare.heir=true
au.heir=zCc(3919)
local pg=au.dead
au.dead=zCc(6485)

Sim.coldEnv[2334]=function()return E,F2,M,P,R,S,a,aS,ah,dj,eM,gj,gu,iP,jW,k2,n9,rf,sL,uX,wX,yO end
Sim.coldEnv[3614]=function()return E,G,GL,M,R,S,a,aS,aa,ah,au,bY,d,dC,dv,eM,gP,gj,iP,k2,nB,pu,rO,rS,rf,s,uX,vg,y end
Sim.coldEnv[3870]=function()return E,G,S,a,aa,ah,bY,c2,d,eM,f3,fM,gP,gj,rS,s,u6,wL,yC end
Sim.coldEnv[4382]=function()return E,G,M,P,R,S,W,a,ah,c2,d,dP,eM,gP,hi,iP,kO,pK,rS,s,sE,wL,y end
Sim.coldEnv[5406]=function()return ah,eM,gj end
Sim.coldEnv[5662]=function()return E,P,S,a,ah,d,dP,eM,gP,gj,jX,rS,rf,sW,y end
Sim.coldEnv[6174]=function()return E,S,a,aa,ag,bY,d,dP,eM,fM,sZ,vg,y end
Sim.coldEnv[6430]=function()return Ap,B7,CB,CZ,E,E1,G,IJ,Jc,M,P,R,S,V,W,a,aJ,aS,aa,ah,aj,bS,bY,c2,c3,cF,d,dI,dP,e2,eM,f3,fM,fX,gG,gH,gP,gj,hL,ha,hi,iM,iP,jz,k2,l2,lK,mh,oU,oz,pK,pb,pg,pu,qR,rO,rV,rb,s,sE,sZ,tg,u3,u6,wB,wv,x_,y,y9,yC,ys,zi,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
a.FORMAT,a.STEPS=1,{}local o_='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'local m5={}for j=1,64 do m5[o_:byte(j)]=j-1 end
local uq={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function Gd(i,e)return tostring(i)<tostring(e)end
local function vq(w,k,eB,F)local nN,A={},0
F[#F+1]='#'..eB..k..':'for j=1,k do
local h=w[j]for g=eB-1,0,-1 do A=A+1;nN[A]=o_:byte((h>>6*g&63)+1)end
if A>=64 or j==k then F[#F+1]=string.char(table.unpack(nN,1,A));A=0 end
end
end
local function cR(w,F,j5)
if#F>=192 then
a.room()j5[#j5+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local na=type(w)if na=='number'then F[#F+1]=string.format('%d',w)elseif na=='boolean'then F[#F+1]=w and'T'or'F'elseif na=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',uq)..'"'
elseif na=='table'then
local k,an=0,0
while true do
local h=w[k+1]if h==nil then break end
k=k+1
an=an and math.type(h)=='integer'and h>=0 and h<16777216 and(h>an and h or an)end
local fV
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=k)then fV=fV or{};fV[#fV+1]=g end end
if not fV then
if k==2 and w[1]==w[2]and type(w[1])=='string'and w[1]:find('^\11...$')then F[#F+1]='@'..w[1]:sub(2);return end
if k>=6 and an then return vq(w,k,an<4096 and 2 or 4,F)end
end
F[#F+1]='{'for j=1,k do
if j>1 and w[j]==w[j-1]and type(w[j])=='string'then F[#F+1]='='else cR(w[j],F,j5)end
F[#F+1]=','end
if fV then
table.sort(fV,Gd)for B,g in ipairs(fV)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='
cR(w[g],F,j5);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..na)end
end
function a.dump(w)a.room()local F,j5={},{}cR(w,F,j5)a.room()local d2=table.concat(F)if#j5==0 then return d2 end
j5[#j5+1]=d2
F=nil
a.room()return table.concat(j5)end
local function dX(l,j)local o=l:sub(j,j)if o=='{'then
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
if not K and o=='='then w,j=c[k],j+1 else w,j=dX(l,j)end
if K then c[K]=w else k=k+1;c[k]=w end
if l:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local C=j+1
while true do
local p=l:find('["\\]',C)if l:sub(p,p)=='"'then
local fx=l:sub(j+1,p-1)if fx:find('\\',1,true)then fx=fx:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fx,p+1
end
C=p+2
end
elseif o=='@'then
local dM='\11'..l:sub(j+1,j+3)
return{dM,dM},j+4
elseif o=='#'then
local eB,bV,Z=l:match('^([24])(%d+):()',j+1)eB,bV=tonumber(eB),tonumber(bV)local c,c_={},Z+eB*bV
assert(c_<=#l+1,'a list is cut short')local k=0
while Z<c_ do
if eB==2 then
local i,e=l:byte(Z,Z+1)
k=k+1;c[k]=m5[i]<<6|m5[e]else
local i,e,v,u=l:byte(Z,Z+3)k=k+1;c[k]=m5[i]<<18|m5[e]<<12|m5[v]<<6|m5[u]end
Z=Z+eB
end
return c,c_
elseif o=='T'then return true,j+1
elseif o=='F'then return false,j+1
else
local i,e=l:find('^-?%d+',j)
return assert(math.tointeger(l:sub(i,e))),e+1
end
end
function a.parse(l,aQ,as)local c,j=dX(l,aQ or 1)assert(j==(as or#l)+1,'trailing save data')return c
end
local lu,np,oV='sim.txt','simb.txt','simhead.txt'local qb,kM,iO zZz.iO0=iO;zZz.qb1=qb;zZz.kM2=kM;
local function ku(ab)
a.room()local Y,l,be=pcall(ctx.storage.read,ctx.storage,ab)if not Y and a.short(l)or Y and l==nil and be=='out_of_memory'then
a.relief()Y,l=pcall(ctx.storage.read,ctx.storage,ab)end
if Y and type(l)=='string'then return l end
end
function a.writeFile(ab,jk)
if not jk then return false end
local gf=ctx.storage
local Y,fL,be=pcall(gf.write,gf,ab,jk)if not Y or fL==false or fL==nil and be then return false end
if gf.size then
local dT,k=pcall(gf.size,gf,ab)if dT and k then return k==#jk end
end
return ku(ab)==jk
end
local function yh(l,k,aQ,as)local w,j=k,aQ or 1
as=as or#l
while j+15<=as do
local i,e,o,v=string.unpack('<i4i4i4i4',l,j)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for C=j,as do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local pX=zCc(5399);
local t0=zCc(5400);
local fg=zCc(6486);
local w8='a save of a newer version'local t7=zCc(6487);
local mI zZz.mI3=mI;
local function Ai()return a.st and a.st.day*1440+a.st.min end
local Cg=zCc(6488);
a.saved=zCc(5401);
local function wk()
local b=a.st.hero
zZz.iO0={v=a.FORMAT,name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local jk=a.dump(zZz.iO0)if ku(oV)~=jk and not a.writeFile(oV,jk)then
pcall(ctx.storage.remove,ctx.storage,oV)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5396);
function a.prepareSave()if zZz.kM2 or not(ctx and ctx.storage)then return end
local i,x,e,t=t0()if pX(i)then zZz.kM2=fg(i)and x or t
elseif e then zZz.kM2=t end
end
function a.sealed(fx,k)return'S2'..fx..'\n!'..yh(fx,k)..'\n#'..k end
local function yn(fx)a.prepareSave()local kY=zZz.kM2==np and lu or np
local k=zZz.qb1+1
if not a.writeFile(kY,a.sealed(fx,k))then return false end
zZz.qb1,zZz.kM2=k,kY
return true
end
local function Bl()a.st.build=a.ver
local fx=a.dump(a.st)a.collect()return yn(fx)end
local yS=zCc(6489);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local en=a.Log and a.Log.clock()local Y,fL=pcall(a.fire,'beforeSave')if Y then Y,fL=pcall(Bl)end
if not Y and a.short(fL)or Y and not fL and a.POOL<2500 then a.relief();Y,fL=pcall(Bl)end
if not Y or not fL then return yS(fL)end
a.saveError,zZz.mI3=nil,Ai()wk()a.fire('saved')if a.Log then a.Log.took('save',en);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5183);
local zA=zCc(6490);
a.restore=zCc(6491);
a.load=zCc(6492);
a.forget=zCc(6493);

Sim.coldEnv[3359]=function()return a,ku end
Sim.coldEnv[5151]=function()return a end
Sim.coldEnv[5407]=function()return a,ku,lu,np,oV,pX,t0,zZz end
Sim.coldEnv[6431]=function()return Ai,Cg,a,fg,ku,lu,np,oV,pX,t0,t7,w8,wk,yS,yh,yn,zA,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local au=s.screens
local M,P,W=math.min,math.max,a.clamp
local fi={}a.Things=fi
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
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local kE=a.data(727,79,79,nil)local DN=a.data(806,11,11,nil)local g4=a.data(817,18,18,nil)local nw=a.data(835,20,20,nil)local wQ={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xv={'12d','12d'}
local De={[0]=0,8,18,40,65}local eR=#h4
local nT=1 zZz.nT0=nT;
local function c9()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function j1()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aE(j)return a.T(nw:get(j))end
local ia=zCc(5434);
local function lO(z,x)return h4[z]:find(x,-9)~=nil end
local function lj(z)return h4[z]and h4[z]:match('o(%w)')end
local function ab(z)return a.T(kE:get(z)[1])end
local function j6(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aN(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function h1(z)local e,t,l=j1(),c9(),lj(z)if not l or aN(z)<=0 or t.off[z]then return false end
for g in pairs(e)do if g<z and aN(g)>0 and not t.off[g]and lj(g)==l then return false end end
return true
end
local fY=zCc(3135);
local nQ=zCc(3136);
local fe=zCc(3137);
local gi=zCc(6494);
local b5=zCc(6495);
local eo=zCc(6496);
local function iP(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bt(bN,i)a.news(bN,0,i)end
local md
local function k0(c)local q=a.st
if md and md.t==c.id and md.day==q.day and md.seed==q.seed then return md end
local bK=y.pop(c)local B,m=J.xy(c.cells[1])local gJ=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
md={t=c.id,day=q.day,seed=q.seed,cls=bK<150 and 1 or bK<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//J.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gJ,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return md
end
local function gS()return a.year()*12+a.month()end
local function z4(c,z,ah)return ah.made and lO(z,'M')and a.hash(c.id,z,7)%3==0 end
local hr=zCc(5162);
local bm=zCc(5435);
local c3=zCc(5163);
local sc=zCc(5164);
local cE=zCc(5165);
local cz=zCc(5436);
local o9=zCc(5172);
local H7=zCc(5173);
local de=zCc(5166);
local Cq=zCc(6497);
local EL=zCc(6498);
function fi.fx(ar,c)a.Self.apply(ar,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iq=zCc(6499);
local Fm=zCc(6500);
function fi.pack(bT)c9().bag=P(c9().bag,bT)end
function fi.has(z)return aN(z)>0 end
fi.worn,fi.give,fi.take,fi.name=h1,b5,eo,ab
fi.bonus=zCc(5669);
function fi.mech()return c9().mech end
a.on('week',zCc(2327))a.on('night',function(b8)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if b8=='street'and aN(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cP=b.ill
if cP and cP.days==0 and cP.sev==1 and a.winter()and(h1(17)or aN(29)>0 or aN(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=xv[1],xv[2]end
end
end)local Im=V.by.shift.run
V.by.shift.run=zCc(6501)
local Er=V.by.apply.run
V.by.apply.run=zCc(5670)
local rx=zCc(6502);
local ma=zCc(6503);
function fi.worth()local k,o=0,0;for B,w in ipairs(c9().cars)do k,o=k+ma(w),o+1 end return k,o end
local function Ij()return c9().mech>=20 end
local fS=zCc(6504);
local f1=zCc(6505);
local mW=zCc(6506);
local hl zZz.hl1=hl;
local vk=zCc(3372);
local EK=zCc(6507);
local Ia=zCc(6508);
local hX=zCc(6509);
local H6=zCc(6510);
fi.unable=zCc(6511);
fi.ride=zCc(6657);
local xu={cond='c',fuel='fuel',town='t'}fi.vehicle=zCc(5446);
local HS=zCc(6658);
fi.fixCost=zCc(6659);
local uJ=V.by.go.run
V.by.go.run=zCc(6660)
aj.def('th_break',{t={'13F','13F'},x=zCc(6661),o={{zCc(6662),
zCc(6663),can=zCc(6664)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6665),can=zCc(6666)},{{'13P','13P'},function()
mW(150)return d(-4314)
end}}})local cc=zCc(5174);
local function hR(m,b)s.round(8,m,464,b,10)end
local p8=zCc(3373);
local function i7(h,m,l,r)local k=s.width(l,16)>r and 14 or 16;s.text(h,m,s.clip(l,k,r),k)end
local Il=zCc(5167);
local I8=zCc(6667);
au.shop=zCc(5168)
au.bag=zCc(3138)
au.th_store=zCc(5433)
local F7=zCc(3374);
au.cars=zCc(3375)
au.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=k0(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5195)
s.personMore[#s.personMore+1]=zCc(6668)

Sim.coldEnv[2336]=function()return E,J,M,P,W,a,aN,bt,c9,eo,fi,gS,h1,iP,ia,j1,k0,kE,lO end
Sim.coldEnv[3104]=function()return De,E,Fm,a,aE,aN,c9,cc,d,fY,fe,g4,h1,h4,hR,iP,ia,iq,j1,j6,k0,kE,lO,lj,nQ,s end
Sim.coldEnv[3360]=function()return DN,E,EK,F7,Ij,J,M,P,a,aE,c9,cc,d,g4,hR,i7,k0,p8,s,vk,zZz end
Sim.coldEnv[3872]=function()return E,H6,HS,Ia,J,M,a,aN,c9,cc,d,eo,g4,hR,hX,k0,ma,rx,s,y end
Sim.coldEnv[5152]=function()return E,H7,I8,Il,P,W,a,aN,b5,bm,c3,c9,cE,cc,cz,d,de,eR,eo,fY,fe,fi,gS,gi,h1,h4,hR,i7,iP,ia,iq,j6,k0,kE,lj,o9,p8,s,sc,wQ,y,z4,zZz end
Sim.coldEnv[5408]=function()return E,a,aN,ab,b5,c9,cc,d,eR,eo,g4,gS,gi,h1,h4,hr,iP,j1,k0,nQ,xu end
Sim.coldEnv[5664]=function()return E,Er,M,a,aN,d,fi,j1,kE end
Sim.coldEnv[6432]=function()return Cq,E,Im,J,M,P,V,W,a,aE,aN,ag,b5,bt,c9,cE,d,eo,f1,fS,fY,fe,fi,g4,gS,gi,h1,iP,ia,j1,kE,lO,lj,mW,ma,nQ,rx,y end
Sim.coldEnv[6688]=function()return Cq,E,EL,J,M,V,W,a,aE,aN,ab,aj,c3,c9,cc,d,eo,f1,fS,fi,g4,h1,h4,hR,i7,ia,kE,lO,mW,nQ,p8,rx,s,uJ,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local au,W,ai,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function S()return a.st.hero end
local jW=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local e1=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aK=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local s2={'heart','tb','ulcer','tumor','sugar','back'}local kK={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local pv=0 zZz.pv0=pv;
local aJ=zCc(4679);
local aB=zCc(2328);
local d5=E.employer
local cE=zCc(3592);
local cT=zCc(6669);
local function aI(z,eG,ab,c)c.id,c.cat,c.name=z,eG,ab
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
V.list[#V.list+1]=c
V.by[z]=c
end
local cs=zCc(3593);
local ds=zCc(5153);
setmetatable(E.CAUSE,{__index=function(B,g)return e1:get('cause')[g]end})aC.kill=zCc(6670);
local n2=zCc(6671);
aC.catch=zCc(6672);
local a9=zCc(6673);
local c3=zCc(6674);
aC.hurt=zCc(6675);
aC.maim=zCc(6676);
aC.road=zCc(6677);
local function xH()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fA=zCc(3360);
aI('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cE()end,
run=zCc(6678)})aI('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5385),run=zCc(6679)})local C2=600
local rl=zCc(3594);
aI('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6680)})aI('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6681)})aI('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6682)})aI('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aI('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6683)})
aI('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6684)})do
local i=V.by.doctor
local qk=i.test
i.test=function(b,...)return qk(b,...)or cE()end
end
local hO=zCc(2329);
local ar=zCc(2330);
local EN=zCc(4680);
local du=zCc(2331);
local qK={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do aj.def(z,setmetatable({id=z},qK))end
for B,g in ipairs(kK)do aj.def('te_'..g,setmetatable({id='te_'..g},qK))end
function aC.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aC.lived(g,k)local o=aC.temper().c;o[g]=(o[g]or 0)+(k or 1)end
aC.has=zCc(6685);
aC.give=zCc(6686);
local D0={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aC.points=zCc(6687);
aC.odds=zCc(4906);
aC.try=zCc(4907);
local function bf(b)return b.fame and b.fame[b.town]or 0 end
local bV=zCc(2332);
local HV=zCc(5157);
local IO=zCc(2333);
local zm=zCc(3907);
local Bh=zCc(4682);
local function K(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nf(w,i)if type(w)=='function'then return w(i)end return G(w)end
local xa={'19U','19U'}local Cn=zCc(4683);
local vT=au.scene
au.scene=zCc(4684)
local HE=aj.push
function aj.push(z,i)local q=a.st
local aZ,v=q and q.habit,aj.defs[z]local u=aZ and not aZ.off and v and q.hero and not q.hero.dead and not aC.busy and aZ.on[K(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aX=D and nf(D[1],i)or''local fg,fG=aX:match('%$(%d+)%.?(%d*)')local N=fg and tonumber(fg)*100+(tonumber(fG)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and N*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return HE(z,i)end
au.habits=zCc(3908)
aC.craftName=zCc(5650);
aC.craftPair=zCc(6688);
local function t1(g)return a.Work.craftId(g)end
aC.jobCraft=t1
function aC.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aC.craftBonus=zCc(5651);
local gW=zCc(6689);
aC.gain=zCc(6690);
do
local i=V.by.shift
local sr=i.run
i.run=function(b,c,j,h)local bx,g=d5(b)local T,FW=b.job,b.hurt.work or 0
local av=sr(b,c,j,h)if b.dead or b.job~=T then return av end
local z=t1(g)local cv=aC.craft(z)aC.gain(z,math.max(10,40-cv//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>FW then
if ai(100)<=1 then
aC.kill('work',{'19e','19e'})return av
end
local N=math.min(E.pay(c,T.tier,T.plot),c[bx[2]])if N>0 then a.pay(bx,'hero',N,'wages')end
av=aC.hurt(({'arm','cut','burn','leg','ribs'})[ai(5)],nil,'work')..ah(d(-4713),a.money(N))if ai(100)<=(T.tier==1 and 7 or 4)then
local Q=b.inj and b.inj.k
av=aC.maim(Q=='burn'and'eye'or Q=='leg'and'leg'or'arm',{'19g','19g'})end
end
return av
end
local cW=V.by.go
local uJ=cW.run
cW.run=function(b,...)local A=a.st.min
local av=uJ(b,...)local f5=aC.road(a.st.min-A)return f5 and f5~=''and av..' '..f5 or av
end
end
au.crafts=zCc(3608)
local qI,me={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local hl=zCc(5417);
local zT=zCc(6691);
aI('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5418),run=zCc(6692)})aI('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5386),run=zCc(6693)})
for cv=1,3 do
local i=V.by['study'..cv]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cv then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=zT
end
au.study=zCc(5419)
aC.near=zCc(3598);
do
local eG=au.cat
au.cat=function(o)if o=='study'then return au.study()elseif o=='care'then return au.body()end return eG(o)end
end
local wI={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fe=zCc(3361);
aC.cover=zCc(6694);
do
local q8,sr=V.can,V.run
V.can=function(i,j,h)
if not wI[i.id]then return q8(i,j,h)end
local b=S()local k=fe()b.cash=b.cash+k
local am,Q=q8(i,j,h)b.cash=b.cash-k
return am,Q
end
V.run=function(i,j,h)if not wI[i.id]or V.can(i,j,h)then return sr(i,j,h)end
local b=S()local ap
if i.id=='cure'then local u=b.ail and b.ail[h];ap=u and c3(h,u.s)or 0
else ap=V.costOf(i,E.town(),V.place(i,j))or 0 end
local cc=aC.cover(ap)local Y,av,Q=sr(i,j,h)if Y and cc~=''then av=(av or'')..cc;a.note(av)end
return Y,av,Q
end
end
local C9={'body','clinic','care'}local uQ=zCc(3599);
au.clinic=zCc(3600)
au.body=zCc(3362)
au.care=zCc(3369)
au.temper=zCc(5425)
s.selfMore=s.selfMore or{}
au.self=zCc(5154)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aC.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local GZ=E.night
function E.night(b8)local b,ir=S(),a.weekday()local o,B6=b.course,b.energy
if o and ir>=2 and ir<=4 and not b.jail and not b.army then
if b8~='ward'and(o.kind>3 or not a.st.way and b.town==o.town and hl(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then zT(b)
else o.miss=o.miss+1 end
end
GZ(b8)if b.dead then return end
local c7,_=aC.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,u in pairs(b.ail or{})do if u.s>=2 and not n2(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(B6<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(ai(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if ai(1000000)<=a.risk(2)then return aC.kill('luck',e1:get('luck')[ai(4)])end
if b.jail or b.army or aj.waiting()>0 or _-(c7.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cX=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and B6<=18
if cX and _-(c7.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and aj.push('care_'..g,{})then
c7.care[g],c7.any=_,_
return
end
end
end
local function Jt(b,g)local i,cX=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cX and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wB=E.newYear
E.newYear=zCc(6695);
local ak=a.Day
local eZ=ak.one
function ak.one()if not aC.stop and aj.waiting()==0 then eZ()end end

Sim.coldEnv[2337]=function()return E,G,HV,IO,Jt,R,S,W,a,aB,aC,aJ,aK,ai,aj,ar,bV,bf,cE,cT,d5,e1,hO,kK,n2,s,s2,xH,y,zZz end
Sim.coldEnv[3361]=function()return E,G,S,V,a,a9,ah,c3,cE,cs,d,d5,ds,e1,fA,n2,s,s2,uQ,xH,y end
Sim.coldEnv[3617]=function()return C2,C9,E,G,J,S,V,a,aC,ah,cE,cs,d,e1,gW,rl,s,uQ,y end
Sim.coldEnv[3873]=function()return a,aj,d,nf,zm end
Sim.coldEnv[4641]=function()return Bh,Cn,E,EN,G,K,R,S,a,aC,aJ,ah,aj,bf,d,du,jW,vT,xa,y,zm,zZz end
Sim.coldEnv[4897]=function()return E,W,aC,ai end
Sim.coldEnv[5153]=function()return E,G,aC,aK,ah,ai,d,ds,kK,s end
Sim.coldEnv[5409]=function()return E,G,R,S,a,aB,aC,aK,ag,ah,cE,cs,d,d5,ds,e1,hl,kK,me,qI,s,y end
Sim.coldEnv[5665]=function()return G,aC,e1,t1 end
Sim.coldEnv[6689]=function()return D0,E,G,R,S,W,a,a9,aB,aC,aK,ah,ai,c3,cT,d,d5,e1,hl,me,qI,rl,wB,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,V,s,aa,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au,W,P,M,ah,G,at=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cS,d9,rG,cl=nil,0,nil,1 zZz.rG0=rG;zZz.cl1=cl;zZz.cS2=cS;zZz.d93=d9;
local ts=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and ts:get(g.id)return n and n[1]or 10
end
local wJ=a.data(962,8,8,nil)
local qE=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local wW=a.data(986,16,16,nil)local wV={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aK=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local s1=a.data(1007,21,21,nil)local iw=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bP()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local tx=zCc(5652);
function I.resetTab()zZz.cl1=1 end
local function jF(c,bq)local g=y.at(c,bq);return g and ts:get(g.id),g end
local Da={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5653);
I.title=zCc(5654);
I.postName=zCc(5655);
local fR=zCc(5656);
local d5=E.boss
local b5=zCc(3892);
local function AK(b,bT)return W((b.skill-ag.tier[bT].skill)//3,0,25)end
local kA=zCc(3605);
I.shiftPay=zCc(6696);
I.weekPay=kA
I.week=bP
local oa=zCc(3893);
local bf=zCc(6697);
local jl=zCc(5671);
local ar=zCc(6698);
local f1=zCc(3894);
local DV='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fS=zCc(3895);
I.caught=zCc(6699);
local oy=zCc(3896);
local cj=zCc(6700);
local BL
local function gU(j)return{function(i)return cj(G(iw:get(i.id).o[j][1]),i)end,function(i)
local D=iw:get(i.id).o[j]local b=a.st.hero
local u,av,AP=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),at(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,av=D.bad,D.bt end
if D.act then AP=BL(D.act,i)end
local l=u and ar(u)or''av=AP..(av and cj(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local je={gU(1),gU(2),gU(3)}for k=1,3 do
local D={}for j=1,k do D[j]=je[j]end
aj.def('wk'..k,{t=zCc(6701),x=zCc(6702),o=D})
end
I.happen=zCc(2335);
local Bw=V.by.shift
local G9=Bw.run
Bw.run=zCc(6703)
local vm=E.unfit
E.unfit=zCc(5657);
local dI=V.by.apply
local r3,G4=dI.test,dI.run
dI.test=zCc(5658)
dI.run=zCc(5672)
local A0=V.by.raise
local G8=A0.run
A0.run=zCc(6704)
local G7=E.night
function E.night(b8)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cO=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
G7(b8)if cO>0 and q.day%7==6 then zZz.d93=zZz.d93+cO end
end
local zo=zCc(6705);
I.hard=zCc(6706);
local vk=zCc(3889);
local zg=zCc(3886);
local bu=zCc(3890);
local zf=zCc(3897);
au.gigs=zCc(3891)
local ih=zCc(6707);
local sM=zCc(6708);
local Ce=zCc(6709);
BL=zCc(6710)
local zj=zCc(6711);
local I2=zCc(6712);
local I1=zCc(6713);
au.mission=zCc(4397)
local kH={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local H2=zCc(6714);
local vS=zCc(6715);
local t2=zCc(6716);
local Bi=zCc(6717);
local kR=zCc(6718);
au.run=zCc(4675)
local wG={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local H5=zCc(5675);
au.work_done=zCc(5676)
local e7=zCc(5659);
local i9=zCc(5660);
local zQ=zCc(5661);
au.work=zCc(5662)
local r2=s.go
function s.go(ab,cJ)
local q=a.st
local b=q and q.hero
local T=b and b.job
if ab=='trip'and T and type(cJ)=='number'and T.town==b.town and cJ~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then ab='job_leave'end
return r2(ab,cJ)
end
au.job_leave=zCc(4353)
local ak=a.Day
local yi=zCc(3872);
a.on('load',yi)a.on('begin',function()yi()a.st.wk=nil
end)local mB zZz.mB4=mB;
local He=zCc(6719);
aj.onward=He
aj.left=zCc(6720);
function aj.halt()zZz.mB4=nil end
a.on('clear',aj.halt)
local EG=zCc(6721);
local function gN(n,c_)local b,r=a.st.hero,bP()zZz.mB4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=c_,zZz.d93,a.ru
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
if not a.saveError then a.note((c_ and c_..' 'or'')..a.dateText()..' · '..a.Funds.signed(n.diff)..(n.done>0 and d(-5806)or''))end
return
end
local an=s.stack[#s.stack]if not c_ and r.rem>0 and aj.waiting()>0 then
if an[1]=='week_report'and#s.stack>1 then s.back();an=s.stack[#s.stack]end
zZz.mB4={st=a.st,top=an[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not c_ and n.want==7 and r.rem<=0 then
if an[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(EG(n))end
elseif an[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function o4(q,n)if q~=a.st then return end
local b,r,aC=q.hero,bP(),a.Body
local c_
if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget)end
for B=1,M(n.want-n.n,7)do
if aj.waiting()>0 or q.story and q.story.pend and not q.story.off then
c_=d(-5807);break
end
local _,cP,T,ae=q.day,b.ill,b.job,b.home
if n.want>1 then
local f=a.Plan.get()
if f.auto and cP then
local i=V.by.doctor
if cP.sev==2 or b.army or b.jail or q.way or V.can(i)or b.cash-V.costOf(i,E.town(),V.place(i))<f.floor or not V.run(i)or b.ill then
c_=d(-5808);break
end
n.visits=(n.visits or 0)+1
if aj.waiting()>0 or b.dead then break end
end
if f.quiet then a.Plan.running=n end
end
if a.Plan.running then
local Y,be=pcall(ak.one)a.Plan.running=nil
if not Y then error(be)end
else ak.one()end
n.n=n.n+q.day-_
c_=b.dead and''or q.day==_ and d(-5809)
or b.ill and(not cP and(n.want==1 or not a.Plan.get().auto)or b.ill.sev==2 and n.want>1)and d(-5810)or T and not b.job and d(-5811)or ae and not b.home and d(-5812)
or b.food<=0 and d(-5813)or zZz.rG0 or aC.stop~=''and aC.stop or(n.want>1 and a.Plan.stop(b))or nil
if not c_ and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
c_=d(-5814)
end
if c_ or aj.waiting()>0 or b.army or q.way then break end
end
aC.stop=nil
if c_ or n.n>=n.want or aj.waiting()>0 or b.army or q.way then return gN(n,c_)end
n.paid=zZz.d93
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function kv()if s.busyGo~=kv then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local Y,be=a.Log.call('plan',o4,q,n)if not Y then a.err=be;a.note(tostring(be))end
if not s.busy and not b.dead then a.Story.tick();aj.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,kv
if ctx.after then
local Y,w,be=pcall(ctx.after,ctx,30,kv)if Y and w~=false and not be then return end
end
kv()end
function ak.live(k,kv)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or k<=0 then return end
zZz.d93,zZz.rG0,a.Body.stop=0,nil,nil
local r=bP()
local n=kv and(r.pending or r.report)if n and n.want-n.n==k and n.day+n.n==q.day then
zZz.d93=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,k),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
o4(q,n)end
local oi=zCc(6722);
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
sM(o)if not o.on then
if _>o.s+3 then r.trip=nil end
elseif b.town==o.c and _-1<=o.e then
b5(d5()or'world',o.m,'trip')if _%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=_-1
a.Career.shift(b,q.towns[T.town],_-1)end
if o.d~=_-1 then o.p=o.p+1 end
end
if _==o.e then zZz.rG0=d(-5846)end
elseif _>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or _>n.day+5 then r.run=nil else b5(d5()or'world',40,'trip')end
end
end)local gC=s.dealsMore
gC[#gC+1]={{'1Od','1Od'},'gigs'}gC[#gC+1]={{'1QJ','1QJ'},'week_plan'}gC[#gC+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2338]=function()return E,I,J,M,P,R,a,aK,aa,aj,at,b5,bP,iw,jF,qE,y end
Sim.coldEnv[3618]=function()return AK,E,P,a,y end
Sim.coldEnv[3874]=function()return DV,E,G,I,M,P,R,V,W,a,ah,at,b5,bP,bf,bu,d,f1,fR,fS,jF,jl,oa,oy,qE,s,vk,wV,wW,y,zf,zg,zZz end
Sim.coldEnv[4386]=function()return E,G,I,I1,I2,P,a,aK,ah,at,bP,cj,d,ih,jl,kA,r2,s,s1,sM,y,zj end
Sim.coldEnv[4642]=function()return Bi,G,H2,I,P,R,a,ah,at,bP,d,d5,jF,kH,kR,s,tx,vS,wJ,y end
Sim.coldEnv[5666]=function()return AK,Da,E,G,G4,H5,I,P,V,a,ag,ah,ak,at,bP,d,e7,fR,i9,jF,jl,kA,oi,r3,s,ts,tx,vm,wG,y,zQ,zo,zZz end
Sim.coldEnv[6690]=function()return Ce,E,G,G8,G9,I,J,M,P,R,V,W,a,aK,aa,ag,ah,aj,ak,ar,at,b5,bP,bf,cj,d,d5,f1,fS,ih,iw,jF,jl,kA,kH,oa,oy,qE,s,s1,sM,t2,vS,y,zj,zo,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,J,y,E,V,s,aa,aj=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local au,bg,W,at,aB=s.screens,a.hash,a.clamp,a.money,a.pay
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
local bf=zCc(4641);
local function cF(l)return a.Story.sums(l)end
local gG=zCc(6723);
local a9=zCc(6724);
a.moneyOdds=a9
local function d7(k)return a.rnd(100)<=k end
local gv=zCc(6725);
local Ed=zCc(6726);
local bD=zCc(5196);
local yV=zCc(4642);
local yR=zCc(4643);
local j_=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aK={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local u2=zCc(3332);
local iQ=zCc(6727);
I.limit=zCc(3333);
local ED=zCc(6728);
function I.owed()local k=0;for B,L in ipairs(dD().ln)do k=k+L.p end return k end
function I.papers()local A,k=dD(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6729);
local fH=zCc(6730);
local HO=zCc(6731);
local vW zZz.vW0=vW;
local Ba=zCc(6732);
local kx=zCc(6733);
local zB=zCc(6734);
I.service=zCc(3334);
local Gr=zCc(6735);
local dZ=zCc(6736);
au.bank=zCc(3335)
local vs=zCc(5402);
local q3=zCc(5403);
local jz=zCc(5404);
local o2=zCc(5405);
local eW=zCc(4609);
local wy=zCc(6737);
I.buy=zCc(6738);
I.sell=zCc(6739);
local bu=zCc(6740);
local jo=zCc(6741);
local b5=zCc(6742);
local GJ=zCc(6743);
local G1=zCc(5406);
local yg=zCc(5407);
local yf=zCc(5408);
local ck=zCc(6744);
local cl=1 zZz.cl1=cl;
au.stock=zCc(5409)
au.paper=zCc(4610)
local H8=V.by.sell.run
V.by.sell.run=zCc(6745)
local Ib=V.by.sell_home.run
V.by.sell_home.run=zCc(6746)
a.on('begin',zCc(2337))local F_=zCc(6747);
local dt=zCc(6748);
aj.def('sx_meet',{t={'1Uc','1Uc'},x=zCc(6749),
o={{function()return cF(d(-6056))end,zCc(6750)},
{{'1Uh','1Uh'},zCc(6751)},
{{'1Uj','1Uj'},zCc(6752)}}})aj.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6753),o={{function()return cF(d(-6065))end,zCc(6754)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local p2=y.price
local f4=zCc(3128);
local iZ=zCc(5197);
y.price=zCc(3129);
local pI=zCc(6755);
local cA=zCc(6756);
local cE=zCc(6757);
local ym=zCc(6758);
local AS=zCc(6759);
local j2=zCc(6760);
local EZ=zCc(6761);
local mZ=zCc(6762);
for B,z in ipairs{'buy','buy_home'}do
local i=V.by[z]local qk,du=i.test,i.run
i.test=function(b,c,j,h)local p=z=='buy'and h and iZ(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qk(b,c,j,h)end
i.run=function(b,c,j,h)local A,K=dD(),c.id*1000+h
local v=A.o[K]local w=v and v.a and p2(c,h)local F=du(b,c,j,h)A.o[K]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local nm={h={20,30,50},b={40,50,60},g={0}}
local nE={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local oo=zCc(6763);
local CC=zCc(6764);
function I.own(Q,ap)return ap*nm[Q][1]//100 end
local x7=zCc(6765);
local Bb=zCc(6766);
I.credit=zCc(6767);
I.creditRow=zCc(6768);
au.loan=zCc(4391)
local k1=zCc(6769);
local N=0 zZz.N2=N;
au.owner=zCc(4408)
au.bid=zCc(3336)
au.ads=zCc(3130)
local HP=zCc(4644);
local kN=zCc(6770);
au.press_man=zCc(4645)
a.on('week',function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local _,c=q.day,E.town()if A.ln[1]then Gr(b,A)end
if A.a then
GJ(A)if next(A.own)and eW()and aj.waiting()==0 and bg(q.seed,_,5,71)%30==0 then
local j=2+bg(q.seed,_,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then aj.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then F_(b,A)end
for K,v in pairs(A.o)do
local a5=_-(v.u or 0)if v.paid then if not v.f and a5>=336 then A.o[K]=nil end
elseif a5>56 then A.o[K]=nil end
end
local C=A.j[c.id]if C and C.r~=0 and(C.hush or 0)<_ and y.has(c,'ads')and a.rnd(6)==1 then
if(C.paid or 0)>_ or C.r>=25 then kN(c,C,true)elseif C.r<=-25 then kN(c,C,false)end
end
end)local function ad(bN,ab,i6)s.dealsMore[#s.dealsMore+1]={bN,ab,i6}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(6771)

Sim.coldEnv[2339]=function()return a end
Sim.coldEnv[3107]=function()return E,G,a,ag,at,bg,d,f4,p2,s,y end
Sim.coldEnv[3363]=function()return E,ED,G,HO,I,M,P,R,S,W,a,aK,ah,at,cF,d,dD,dZ,gv,iQ,iZ,j2,j_,k1,s,u2,y,zB,zZz end
Sim.coldEnv[3619]=function()return dD end
Sim.coldEnv[4387]=function()return AS,Bb,CC,E,EZ,Ed,G,I,M,S,V,a,a9,aK,aa,ah,at,cE,d,dZ,gG,iZ,j_,k1,mZ,nE,nm,oo,pI,s,y,yR,yV,ym,zZz end
Sim.coldEnv[4643]=function()return E,G,HP,I,M,P,R,S,W,a,aB,aa,ah,at,bD,bf,bu,cF,d,d7,dD,dZ,eW,gG,j_,jo,jz,kN,o2,q3,s,wy,y,yR,yV,yf,yg end
Sim.coldEnv[5155]=function()return a,bD,bg,dD,f4,y end
Sim.coldEnv[5411]=function()return E,G,G1,J,M,P,R,S,a,aB,ag,ah,at,bg,ck,d,dD,gv,j_,jz,o2,q3,s,vs,wy,y,yf,yg,zZz end
Sim.coldEnv[6691]=function()return AS,Ba,Bb,CC,E,G,H8,I,Ib,J,M,P,R,S,V,W,a,aB,aK,aa,ah,aj,at,b5,bf,bg,cA,cE,cF,ck,d,d7,dD,dt,eW,fH,gG,iQ,iZ,j_,jo,jz,kx,nE,nm,oo,p2,pI,q3,s,u2,x7,y,ym,zB,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,s,aa,aj,V=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local au,W,G,ah,at,bg,aB=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,P=math.min,math.max
local aC={}a.Biz=aC
local ak=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g0()return a.st.day end
local im=zCc(3349);
local function ck(c,j)
local f=c and c.plots[j]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local Z=zCc(3350);
local F8=zCc(6772);
local Di,jV=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do jV[z]=37+k end
local tr={'mine','farm','sawmill','fishery','factory'}local function bf(z,k)a.Self.fame(z,k)end
local x4=zCc(3355);
local ac=zCc(6773);
local bD=zCc(6774);
local a9=a.moneyOdds
local cH=zCc(6775);
local dP=zCc(6776);
local b5=zCc(6777);
local d9=zCc(6778);
local function fV()local F={}for K in pairs(q().f)do F[#F+1]=K end
table.sort(F)return F
end
local b2=zCc(6779);
local ed=zCc(6780);
local nZ=zCc(3345);
local pA=zCc(6781);
local cU=zCc(3343);
local hZ=zCc(6782);
local gS=zCc(6783);
local sI=zCc(6784);
local ga=zCc(6785);
local jg={s=4,p=5,l=8,d=5,w=5}local Cs=zCc(6786);
aC.pct=zCc(6787);
local kB=y.yield
y.yield=zCc(6913);
local aL=zCc(6914);
local Al=zCc(6915);
local aA=zCc(6916);
local cj=zCc(6917);
local ctx=zCc(6918);
local qX=zCc(6919);
local eU=zCc(6920);
local bk=zCc(6921);
local Db={[5]='bribe',[34]='extortion',[32]='bribe'}local aS
local sc=zCc(6922);
local FK=zCc(6923);
local dI=zCc(6924);
aC.apply=dI
local tX=zCc(6925);
local uZ=zCc(6926);
local aX=zCc(6927);
local mi={}for k=1,4 do mi[k]={function(i)return aX(i,k)end,function(i)return tX(i,k)end}end
aj.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return cj(G(ak:get(i.k).x),i)end,who=aA,o=setmetatable({},{__index=zCc(6928)})})aS=zCc(6929)
local eC=zCc(6930);
local HC=zCc(6931);
local l5=zCc(6932);
local aJ=zCc(6933);
local HW=zCc(6934);
local EC=zCc(6935);
local Ii=zCc(2338);
local function l8(k6)local l=q()for B,c in ipairs(k6 and{k6}or a.st.towns)do
for j,f in ipairs(c.plots)do
local K=c.id*1000+j
if l.f[K]and(l.f[K].k~=f&63 or not ck(c,j))then l.f[K]=nil end
if ck(c,j)then ac(K)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
l8()for B,K in ipairs(fV())do
local c,j,g,x=Z(K)if x and y.stageOf(c.plots[j])~=1 then EC(K,x,c,j,g)end
end
Ii(l,b,g0())
end)local lF=zCc(6936);
aC.build=lF
function aC.start(c,j)ac(c.id*1000+j)end
local function d_(c,Q,Z)return function()s.go('project',{t=c.id,at=Z,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aR=zCc(3117);
local hI=zCc(6937);
local qz='0123456789!#&/:;<=>@_{|}~,'local Df={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qy={}for k=1,#qz do qy[qz:sub(k,k)]=k end
aC.of=zCc(4186);
aC.alias=zCc(6938);
aC.room=zCc(6939);
aC.fitting=zCc(6940);
aC.cells=zCc(6941);
aC.rooms=zCc(6942);
local cE=zCc(6943);
local Iw=zCc(6944);
local kX=zCc(6945);
local j2=zCc(6946);
local Ic=zCc(6947);
local H9=zCc(6948);
local lQ=zCc(6949);
local f7=zCc(6950);
local xW=zCc(3346);
au.biz=zCc(3344)
au.biz_one=zCc(3352)
au.biz_rival=zCc(3358)
au.biz_gear=zCc(3351)
local function E3()aC.br=aC.br%5+1 end
au.biz_open=zCc(3356)
au.biz_big=zCc(3347)
au.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5198)

Sim.coldEnv[2340]=function()return M,P,W,a,aS,ak,at,b5 end
Sim.coldEnv[3108]=function()return J,a,d,y end
Sim.coldEnv[3364]=function()return Al,Cs,E,E3,G,H9,Ic,Iw,M,P,S,Z,a,a9,aC,aL,aR,aa,ag,ak,at,b2,bD,bg,cE,cU,ck,d,d_,eC,eU,f7,fV,g0,gS,ga,hI,hZ,im,j2,jV,kX,l8,lQ,nZ,q,s,tr,x4,xW,y end
Sim.coldEnv[4132]=function()return ck,q end
Sim.coldEnv[5156]=function()return ac,cU,ck,d,s,y end
Sim.coldEnv[6692]=function()return Di,F8,G,M,P,S,W,a,aB,aC,ak,at,bg,cU,ck,d,dP,g0,gS,ga,im,jV,jg,q,s,sI,tr,x4,y end
Sim.coldEnv[6948]=function()return Al,Cs,Db,Df,E,FK,G,HC,HW,M,P,S,V,W,Z,a,aA,aB,aC,aJ,aL,aS,aa,ac,ag,ah,aj,ak,at,b2,b5,bD,bf,bg,bk,cH,cj,ck,ctx,d,d9,dI,dP,eU,ed,g0,gS,hI,im,jV,kB,l5,mi,nZ,pA,q,qX,qy,qz,s,sI,sc,uZ,y end
end

end}
