return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,y,E,W,s,ab,aj=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at=s.screens
local V,M,P=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local cE=a.Story and a.Story.sums or function(l)return l end
local f2={}a.Family=f2
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local function ah()local q=a.st
local x=q.fam
if not x then x={kids={},gap=q.day+20,gen=1};q.fam=x end
return x
end
local function gk()for B,f in ipairs(S().pp)do if f.mate then return f end end end
local function k_(k)for B,f in ipairs(S().pp)do if f.kin==k then return f end end end
local eM=zCc(6236);
f2.kidAge=eM
local jo=zCc(3639);
local function sJ(p)local b=S();return p and p.mate>=2 and b.home and b.home.town==p.town or false end
local b7=zCc(6237);
local fM={s=1}local gQ=zCc(6238);
local rM=zCc(6239);
local ox=zCc(6240);
local sX=zCc(6241);
local ve=zCc(6242);
local yI=zCc(6243);
local uV=zCc(6244);
local dP=zCc(6245);
local gG=zCc(6246);
local iM=zCc(6247);
local sC=zCc(6248);
local u1=zCc(6249);
local pF=zCc(6250);
local u4=zCc(6251);
local wH={{'0uC','0uC'},{'0uD','0uD'},{'0uE','0uE'},
{'0uF','0uF'},{'0uG','0uG'},{'0uH','0uH'}}local c2=zCc(6401);
local hj=zCc(6402);
f2.kidName,f2.age,f2.lift,f2.mate=gQ,eM,hj,gk
local fX=zCc(6403);
local cb=zCc(6404);
local gH=zCc(6405);
local o7=a.People.cases
local jw=zCc(6406);
local l0=zCc(6407);
local aJ=zCc(6408);
local dI=zCc(6409);
local lI=zCc(6410);
local q7=zCc(6411);
local yr,yl zZz.yl0=yl;zZz.yr1=yr;
local G9={__index=zCc(6412)}local function a7(z,Gj)aj.def('f_'..z,setmetatable({Gj,z},G9))end
local IX=zCc(6413);
local aQ=zCc(6414);
local function di()return aj.waiting()==0 end
local function wr()return gk()end
local I8=zCc(6415);
local function I9(i)return k_(i.kin)end
local hL=zCc(6416);
local yn=zCc(6417);
f2.canCourt=zCc(6418);
local EM=zCc(6419);
s.personMore[#s.personMore+1]=zCc(6420)
local pp=zCc(6421);
local qN
function f2.kid(ei,du,k)return qN(ei,du,k)end
qN=zCc(6422)
local hb=zCc(6423);
local Ad=zCc(6424);
local mf={who=wr}a7('love_first',zCc(6425))local Co=zCc(6426);
a7('wedding',zCc(6427))a7('quarrel_money',zCc(6428))a7('quarrel_time',zCc(6429))a7('partner_ill',zCc(6430))a7('partner_offer',zCc(6431))
a7('partner_day',zCc(6432))a7('leaving',zCc(6433))a7('expecting',zCc(6434))local xW=zCc(6435);
a7('born',zCc(6436))a7('adopt',zCc(6437))
local e1={who=I8}a7('k1',zCc(6438))
a7('k3',zCc(6439))
a7('k5',zCc(6440))a7('k7',zCc(6441))
a7('k9',zCc(6442))a7('k11',zCc(6443))a7('k13',zCc(6444))a7('k15',zCc(6445))
local BV=zCc(6446);
a7('k18',zCc(6447))
a7('k_letter',zCc(6448))a7('k_wed',zCc(6449))
local za=zCc(6450);
a7('gk_born',zCc(6451))
a7('gk_first',zCc(6452))
a7('gk_why',zCc(6453))
a7('gk_summer',zCc(6454))a7('gk_glass',zCc(6455))
a7('gk_ask',zCc(6456))a7('gk_grown',zCc(6457))
a7('gk_tea',zCc(6458))
local y1=zCc(6459);
a7('k_help',zCc(6460))
local tg={who=I9}a7('kin_ill',zCc(6461))
a7('kin_parcel',zCc(6462))
a7('kin_help',zCc(6463))
a7('kin_dead',zCc(6464))a7('kin_house',zCc(6465))local jT={priv=14*R,board=24*R,tut=8*R}local function c3(i)return i.v end
a7('kn_snob',zCc(6466))
a7('kn_night',zCc(6467))
a7('kn_gift',zCc(6468))a7('kn_fight',zCc(6469))
a7('kn_talk',zCc(6470))a7('kn_widow',zCc(6471))
a7('kn_far',zCc(6472))
local function rc(b,x,p)local hv,fG,kb,xM=0,0,0,false
local oG=sJ(p)if oG then hv,kb=7,1 end
for B,g in ipairs(x.kids)do
if not g.away then
local i=eM(g)if g.sch~=3 then
kb=kb+1
if i<7 then hv,fG=hv+3,fG+20 elseif i<16 then hv,fG=hv+5,fG+30 else hv,fG=hv+3,fG+10 end
end
if i<3 then xM=true end
if i<=18 then fG=fG+(g.sch==2 and jT.priv or g.sch==3 and jT.board or 0)+(g.tut and jT.tut or 0)end
end
end
local ae=b.home
if ae and ae.rent and kb>0 then
local c=a.st.towns[ae.town]if y.isOpen(c,ae.plot)then fG=fG+y.rentAt(c,ae.plot)*M(kb,4)//5 end
end
local aB=0
if oG and not xM and p.work>0 then
local c=a.st.towns[p.town]if y.isOpen(c,p.work)then aB=y.wage(c,ag.tier[tonumber(y.at(c,p.work).tiers:sub(1,1))].pay)end
end
local n6=0
for B,g in ipairs(x.kids)do n6=n6+uV(b,g)end
return hv,fG,aB,n6
end
f2.costs=rc
local FO=zCc(2324);
local wT={{'first',1,3},{'why',4,6},{'summer',7,11},{'glass',8,12},{'ask',14,17},{'grown',18,24},{'tea',2,16}}
local n7=zCc(2325);
local jS={1,3,5,7,9,11,13,15,18}local gu={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local g3=zCc(2326);
a.on('week',g3)a.on('year',zCc(6473))local wx=ab.year
ab.year=zCc(6474)
f2.heirs=zCc(5428);
local yw=zCc(6475);
local It=zCc(6476);
local rT=zCc(6477);
f2.continueAs=zCc(6478);
local nz={{'0zH','0zH'},{'0zI','0zI'},{'0zJ','0zJ'}}
local CL={{'0zK','0zK'},{'0zL','0zL'},{'016','016'},{'017','017'}}local tb={{'0zM','0zM'},{'015','015'},{'016','016'},{'017','017'}}local rQ=zCc(6479);
local kM=zCc(6480);
local function du(k)return a.F(d(-3929),k)end
local sU=zCc(6481);
local Gv=zCc(6482);
at.family=zCc(3640)
s.dealsMore[#s.dealsMore+1]={{'0FQ','0FQ'},'family'}at.kid=zCc(4356)
at.upbring=zCc(5636)
local dC=zCc(3641);
at.tree=zCc(3642)
s.bare.heir=true
at.heir=zCc(3919)
local pc=at.dead
at.dead=zCc(6483)

Sim.coldEnv[2334]=function()return E,FO,M,P,R,S,a,aQ,ah,di,eM,gk,gu,jS,k_,n7,rc,sJ,uV,wT,yI end
Sim.coldEnv[3614]=function()return E,G,Gv,M,R,S,a,aQ,ab,ah,at,b7,d,dC,du,eM,gQ,gk,jo,k_,nz,pp,rM,rQ,rc,s,uV,ve,y end
Sim.coldEnv[3870]=function()return E,G,S,a,ab,ah,b7,c2,d,eM,f2,fM,gQ,gk,rQ,s,u4,wH,yw end
Sim.coldEnv[4382]=function()return E,G,M,P,R,S,V,a,ah,c2,d,dP,eM,gQ,hj,jo,kM,pF,rQ,s,sC,wH,y end
Sim.coldEnv[5406]=function()return ah,eM,gk end
Sim.coldEnv[5662]=function()return E,P,S,a,ah,d,dP,eM,gQ,gk,jT,rQ,rc,sU,y end
Sim.coldEnv[6174]=function()return E,S,a,ab,ag,b7,d,dP,eM,fM,gk,sX,u1,ve,y end
Sim.coldEnv[6430]=function()return Ad,BV,CL,Co,E,EM,G,IX,It,M,P,R,S,V,W,a,aJ,aQ,ab,ah,aj,b7,c2,c3,cE,cb,d,dI,dP,e1,eM,f2,fM,fX,gG,gH,gQ,gk,hL,hb,hj,iM,jo,jw,k_,l0,lI,mf,o7,ox,pF,pc,pp,q7,qN,rM,rT,s,sC,sX,tb,tg,u1,u4,wr,wx,xW,y,y1,yn,yw,za,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
a.FORMAT,a.STEPS=1,{}local oW='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-'local m3={}for j=1,64 do m3[oW:byte(j)]=j-1 end
local uo={['\\']='\\\\',['"']='\\"',['\n']='\\n'}local function FZ(i,e)return tostring(i)<tostring(e)end
local function vn(w,k,eB,F)local nL,A={},0
F[#F+1]='#'..eB..k..':'for j=1,k do
local h=w[j]for g=eB-1,0,-1 do A=A+1;nL[A]=oW:byte((h>>6*g&63)+1)end
if A>=64 or j==k then F[#F+1]=string.char(table.unpack(nL,1,A));A=0 end
end
end
local function cR(w,F,j1)
if#F>=192 then
a.room()j1[#j1+1]=table.concat(F)for j=#F,1,-1 do F[j]=nil end
end
local m8=type(w)if m8=='number'then F[#F+1]=string.format('%d',w)elseif m8=='boolean'then F[#F+1]=w and'T'or'F'elseif m8=='string'then F[#F+1]='"'..w:gsub('[\\"\n]',uo)..'"'
elseif m8=='table'then
local k,ap=0,0
while true do
local h=w[k+1]if h==nil then break end
k=k+1
ap=ap and math.type(h)=='integer'and h>=0 and h<16777216 and(h>ap and h or ap)end
local fV
for g in pairs(w)do if not(math.type(g)=='integer'and g>=1 and g<=k)then fV=fV or{};fV[#fV+1]=g end end
if not fV then
if k==2 and w[1]==w[2]and type(w[1])=='string'and w[1]:find('^\11...$')then F[#F+1]='@'..w[1]:sub(2);return end
if k>=6 and ap then return vn(w,k,ap<4096 and 2 or 4,F)end
end
F[#F+1]='{'for j=1,k do
if j>1 and w[j]==w[j-1]and type(w[j])=='string'then F[#F+1]='='else cR(w[j],F,j1)end
F[#F+1]=','end
if fV then
table.sort(fV,FZ)for B,g in ipairs(fV)do
if type(g)=='string'then assert(g:match('^[%a_][%w_:]*$'),'invalid save key: '..g)else assert(math.type(g)=='integer','invalid save index')end
F[#F+1]=type(g)=='number'and'['..g..']='or g..'='
cR(w[g],F,j1);F[#F+1]=','end
end
F[#F+1]='}'else error('cannot be saved: '..m8)end
end
function a.dump(w)a.room()local F,j1={},{}cR(w,F,j1)a.room()local d1=table.concat(F)if#j1==0 then return d1 end
j1[#j1+1]=d1
F=nil
a.room()return table.concat(j1)end
local function dW(l,j)local o=l:sub(j,j)if o=='{'then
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
if not K and o=='='then w,j=c[k],j+1 else w,j=dW(l,j)end
if K then c[K]=w else k=k+1;c[k]=w end
if l:byte(j)~=44 then error('missing comma')end
j=j+1
end
elseif o=='"'then
local C=j+1
while true do
local p=l:find('["\\]',C)if l:sub(p,p)=='"'then
local fy=l:sub(j+1,p-1)if fy:find('\\',1,true)then fy=fy:gsub('\\(.)',function(u)return u=='n'and'\n'or u end)end
return fy,p+1
end
C=p+2
end
elseif o=='@'then
local dM='\11'..l:sub(j+1,j+3)
return{dM,dM},j+4
elseif o=='#'then
local eB,bU,Z=l:match('^([24])(%d+):()',j+1)eB,bU=tonumber(eB),tonumber(bU)local c,c_={},Z+eB*bU
assert(c_<=#l+1,'a list is cut short')local k=0
while Z<c_ do
if eB==2 then
local i,e=l:byte(Z,Z+1)
k=k+1;c[k]=m3[i]<<6|m3[e]else
local i,e,v,u=l:byte(Z,Z+3)k=k+1;c[k]=m3[i]<<18|m3[e]<<12|m3[v]<<6|m3[u]end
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
function a.parse(l,aO,as)local c,j=dW(l,aO or 1)assert(j==(as or#l)+1,'trailing save data')return c
end
local ls,nn,oS='sim.txt','simb.txt','simhead.txt'local p6,kK,iO zZz.iO0=iO;zZz.p61=p6;zZz.kK2=kK;
local function kr(aa)
a.room()local Y,l,be=pcall(ctx.storage.read,ctx.storage,aa)if not Y and a.short(l)or Y and l==nil and be=='out_of_memory'then
a.relief()Y,l=pcall(ctx.storage.read,ctx.storage,aa)end
if Y and type(l)=='string'then return l end
end
function a.writeFile(aa,ji)
if not ji then return false end
local gg=ctx.storage
local Y,fL,be=pcall(gg.write,gg,aa,ji)if not Y or fL==false or fL==nil and be then return false end
if gg.size then
local dS,k=pcall(gg.size,gg,aa)if dS and k then return k==#ji end
end
return kr(aa)==ji
end
local function yc(l,k,aO,as)local w,j=k,aO or 1
as=as or#l
while j+15<=as do
local i,e,o,v=string.unpack('<i4i4i4i4',l,j)w=((((w*33+i)*33+e)*33+o)*33+v)&0xffffffff
j=j+16
end
for C=j,as do w=(w*33+l:byte(C))&0xffffffff end
return(w~(w>>16))&0x7fffffff
end
local pS=zCc(5399);
local t_=zCc(5400);
local fg=zCc(6484);
local w4='a save of a newer version'local t6=zCc(6485);
local mG zZz.mG3=mG;
local function z6()return a.st and a.st.day*1440+a.st.min end
local B3=zCc(6486);
a.saved=zCc(5401);
local function wg()
local b=a.st.hero
zZz.iO0={v=a.FORMAT,name=b.name,n=b.n,s=b.s,sex=b.sex,age=a.Hero.age(),year=a.year()}local ji=a.dump(zZz.iO0)if kr(oS)~=ji and not a.writeFile(oS,ji)then
pcall(ctx.storage.remove,ctx.storage,oS)if a.Log then a.Log.err('save','header write failed')end
end
end
a.saveTitle=zCc(5396);
function a.prepareSave()if zZz.kK2 or not(ctx and ctx.storage)then return end
local i,x,e,t=t_()if pS(i)then zZz.kK2=fg(i)and x or t
elseif e then zZz.kK2=t end
end
function a.sealed(fy,k)return'S2'..fy..'\n!'..yc(fy,k)..'\n#'..k end
local function yi(fy)a.prepareSave()local kV=zZz.kK2==nn and ls or nn
local k=zZz.p61+1
if not a.writeFile(kV,a.sealed(fy,k))then return false end
zZz.p61,zZz.kK2=k,kV
return true
end
local function A8()a.st.build=a.ver
local fy=a.dump(a.st)a.collect()return yi(fy)end
local yM=zCc(6487);
function a.save()if not(a.st and a.st.hero)or a.st.hero.dead or not(ctx and ctx.storage)then return false end
local en=a.Log and a.Log.clock()local Y,fL=pcall(a.fire,'beforeSave')if Y then Y,fL=pcall(A8)end
if not Y and a.short(fL)or Y and not fL and a.POOL<2500 then a.relief();Y,fL=pcall(A8)end
if not Y or not fL then return yM(fL)end
a.saveError,zZz.mG3=nil,z6()wg()a.fire('saved')if a.Log then a.Log.took('save',en);a.Log.keep()end
return true
end
a.readFile=zCc(3337);
a.keepFile=zCc(5183);
local zr=zCc(6488);
a.restore=zCc(6489);
a.load=zCc(6490);
a.forget=zCc(6491);

Sim.coldEnv[3359]=function()return a,kr end
Sim.coldEnv[5151]=function()return a end
Sim.coldEnv[5407]=function()return a,kr,ls,nn,oS,pS,t_,zZz end
Sim.coldEnv[6431]=function()return B3,a,fg,kr,ls,nn,oS,pS,t6,t_,w4,wg,yM,yc,yi,z6,zr,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at=s.screens
local M,P,V=math.min,math.max,a.clamp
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
'7 1 100 0 9999 280 2 2 200 kgh7','7 1 100 0 9999 160 8 8 0 ngh8','7 1 100 0 9999 480 11 10 300 kgh9',}local kC=a.data(727,79,79,nil)local Dy=a.data(806,11,11,nil)local g5=a.data(817,18,18,nil)local nu=a.data(835,20,20,nil)local wM={{'077','077'},{'0Br','0Br'},{'0EZ','0EZ'},{'12Y','12Y'},{'12Z','12Z'},{'12a','12a'},{'12b','12b'},{'12c','12c'}}local xr={'12d','12d'}
local C0={[0]=0,8,18,40,65}local eR=#h4
local nR=1 zZz.nR0=nR;
local function c8()local q=a.st
local t=q.gear
if not t then t={w={},off={},loc={},b={},used={},cars={},cs={},bag=0,mech=0,mon=0};q.gear=t end
return t
end
local function jY()local b=a.st.hero;local e=b.things;if not e then e={};b.things=e end;return e end
local function aE(j)return a.T(nu:get(j))end
local ia=zCc(5434);
local function lM(z,x)return h4[z]:find(x,-9)~=nil end
local function li(z)return h4[z]and h4[z]:match('o(%w)')end
local function aa(z)return a.T(kC:get(z)[1])end
local function j2(k)return k%10==0 and tostring(k//10)or k//10 ..'.'..k%10 end
local function aU(z)local k=a.st.hero.things;k=k and k[z];return type(k)=='number'and k or 0 end
local function h1(z)local e,t,l=jY(),c8(),li(z)if not l or aU(z)<=0 or t.off[z]then return false end
for g in pairs(e)do if g<z and aU(g)>0 and not t.off[g]and li(g)==l then return false end end
return true
end
local fY=zCc(3135);
local nO=zCc(3136);
local fd=zCc(3137);
local gj=zCc(6492);
local b3=zCc(6493);
local eo=zCc(6494);
local function jo(c)local ae=a.st.hero.home;return ae~=nil and ae.town==c.id end
local function bs(bN,i)a.news(bN,0,i)end
local mb
local function kY(c)local q=a.st
if mb and mb.t==c.id and mb.day==q.day and mb.seed==q.seed then return mb end
local bK=y.pop(c)local B,m=J.xy(c.cells[1])local gJ=y.count(c,'factory')+y.count(c,'plant')+y.count(c,'workshop')>0
mb={t=c.id,day=q.day,seed=q.seed,cls=bK<150 and 1 or bK<1500 and 2 or 3,food=y.has(c,'food'),goods=y.has(c,'goods'),med=y.has(c,'medicine')or y.has(c,'heal1'),z=M(3,m*3//J.h+1),sea=y.count(c,'fishery')+y.count(c,'port')>0,made=gJ,mart=y.count(c,'market')>0 or y.has(c,'ads'),pay=y.wage(c,100)}
return mb
end
local function gT()return a.year()*12+a.month()end
local function zU(c,z,ah)return ah.made and lM(z,'M')and a.hash(c.id,z,7)%3==0 end
local hr=zCc(5162);
local bm=zCc(5435);
local c3=zCc(5163);
local sa=zCc(5164);
local cD=zCc(5165);
local cx=zCc(5436);
local o5=zCc(5172);
local HS=zCc(5173);
local dd=zCc(5166);
local Cd=zCc(6495);
local Ew=zCc(6496);
function fi.fx(ar,c)a.Self.apply(ar,{why='ill',town=c,unit=1,to='biz',pay='goods'})end
local iq=zCc(6497);
local E6=zCc(6498);
function fi.pack(bS)c8().bag=P(c8().bag,bS)end
function fi.has(z)return aU(z)>0 end
fi.worn,fi.give,fi.take,fi.name=h1,b3,eo,aa
fi.bonus=zCc(5670);
function fi.mech()return c8().mech end
a.on('week',zCc(2327))a.on('night',function(ca)
local q=a.st
local b=q.hero
if not b or b.dead then return end
if ca=='street'and aU(7)>0 then E.fx({health=a.winter()and 3 or 1,mood=3,energy=15})end
local cP=b.ill
if cP and cP.days==0 and cP.sev==1 and a.winter()and(h1(17)or aU(29)>0 or aU(76)>0)and a.rnd(100)<=40 then
b.ill=nil
local k=q.news[1]if k and k[3]==E.illNews[1]then k[3],k[4]=xr[1],xr[2]end
end
end)local H5=W.by.shift.run
W.by.shift.run=zCc(6499)
local Ec=W.by.apply.run
W.by.apply.run=zCc(5671)
local rv=zCc(6500);
local l8=zCc(6501);
function fi.worth()local k,o=0,0;for B,w in ipairs(c8().cars)do k,o=k+l8(w),o+1 end return k,o end
local function H2()return c8().mech>=20 end
local fS=zCc(6502);
local f0=zCc(6503);
local mU=zCc(6504);
local hm zZz.hm1=hm;
local vi=zCc(3372);
local Ev=zCc(6505);
local HV=zCc(6506);
local hX=zCc(6507);
local HR=zCc(6508);
fi.unable=zCc(6509);
fi.ride=zCc(6510);
local xq={cond='c',fuel='fuel',town='t'}fi.vehicle=zCc(5446);
local HC=zCc(6657);
fi.fixCost=zCc(6658);
local uH=W.by.go.run
W.by.go.run=zCc(6659)
aj.def('th_break',{t={'13F','13F'},x=zCc(6660),o={{zCc(6661),
zCc(6662),can=zCc(6663)},
{function(i)return a.F(d(-4310),a.money(i.p))end,zCc(6664),can=zCc(6665)},{{'13P','13P'},function()
mU(150)return d(-4314)
end}}})local cA=zCc(5174);
local function hR(m,b)s.round(8,m,464,b,10)end
local p3=zCc(3373);
local function jF(h,m,l,r)local k=s.width(l,16)>r and 14 or 16;s.text(h,m,s.clip(l,k,r),k)end
local H4=zCc(5167);
local IT=zCc(6666);
at.shop=zCc(5168)
at.bag=zCc(3138)
at.th_store=zCc(5433)
local FT=zCc(3374);
at.cars=zCc(3375)
at.garage=zCc(3842)
s.dealsMore[#s.dealsMore+1]={{'14O','14O'},'bag'}
s.dealsMore[#s.dealsMore+1]={{'13f','13f'},'shop',function()local ah=kY(E.town());return ah.food or ah.goods end}s.spotMore[#s.spotMore+1]=zCc(5195)
s.personMore[#s.personMore+1]=zCc(6667)

Sim.coldEnv[2336]=function()return E,J,M,P,V,a,aU,bs,c8,eo,fi,gT,h1,ia,jY,jo,kC,kY,lM end
Sim.coldEnv[3104]=function()return C0,E,E6,a,aE,aU,c8,cA,d,fY,fd,g5,h1,h4,hR,ia,iq,j2,jY,jo,kC,kY,lM,li,nO,s end
Sim.coldEnv[3360]=function()return Dy,E,Ev,FT,H2,J,M,P,a,aE,c8,cA,d,g5,hR,jF,kY,p3,s,vi,zZz end
Sim.coldEnv[3872]=function()return E,HC,HR,HV,J,M,a,aU,c8,cA,d,eo,g5,hR,hX,kY,l8,rv,s,y end
Sim.coldEnv[5152]=function()return E,H4,HS,IT,P,V,a,aU,b3,bm,c3,c8,cA,cD,cx,d,dd,eR,eo,fY,fd,fi,gT,gj,h1,h4,hR,ia,iq,j2,jF,jo,kC,kY,li,o5,p3,s,sa,wM,y,zU,zZz end
Sim.coldEnv[5408]=function()return E,a,aU,aa,b3,c8,cA,d,eR,eo,g5,gT,gj,h1,h4,hr,jY,jo,kY,nO,xq end
Sim.coldEnv[5664]=function()return E,Ec,M,a,aU,d,fi,jY,kC end
Sim.coldEnv[6432]=function()return Cd,E,H5,J,M,P,V,W,a,aE,aU,ag,b3,bs,c8,cD,d,eo,f0,fS,fY,fd,fi,g5,gT,gj,h1,ia,jY,jo,kC,l8,lM,li,mU,nO,rv,y end
Sim.coldEnv[6688]=function()return Cd,E,Ew,J,M,V,W,a,aE,aU,aa,aj,c3,c8,cA,d,eo,f0,fS,fi,g5,h1,h4,hR,ia,jF,kC,lM,mU,nO,p3,rv,s,uH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.Scene
local at,V,ai,G,ah=s.screens,a.clamp,a.rnd,a.T,a.F
local R=a.Story and a.Story.RATE or 40
local aC={}a.Body=aC
local function S()return a.st.hero end
local jS=a.data(855,0,31,"|b_side:01|b_heart:02|b_gas:03|b_river:04|b_mush:05|b_dog:06|b_roof:07|b_bone:08|care_4:09|care_3:0A|care_2:0B|care_1:0C|te_o:0D|te_thrift:0E|te_brave:0F|te_kind:0G|te_hard:0H|te_jail:0I|te_road:0J|te_wary:0K|te_merry:0L|te_grump:0M|te_hands:0N|te_work:0O|te_lone:0P|te_light:0Q|te_ill:0R|te_star:0S|te_risk:0T|te_urge:0U|te_idle:0V")local e0=a.data(886,0,23,"|heart:01|tb:02|ulcer:03|tumor:04|sugar:05|back:06|leg:07|arm:08|head:09|burn:0A|cut:0B|ribs:0C|stage:0D|maim:0E|cause:0F|luck:0G|names:0H|risk:0I|odds:0J|care:0K|course:0L|rank:0M|craft:0N")local aK=a.data(909,0,16,"|thrift:01|brave:02|kind:03|hard:04|jail:05|road:06|wary:07|merry:08|grump:09|hands:0A|work:0B|lone:0C|light:0D|ill:0E|star:0F|risk:0G")local s0={'heart','tb','ulcer','tumor','sugar','back'}local kI={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}local pq=0 zZz.pq0=pq;
local aJ=zCc(4679);
local aB=zCc(2328);
local d4=E.employer
local cD=zCc(3592);
local cT=zCc(6668);
local function aI(z,eG,aa,c)c.id,c.cat,c.name=z,eG,aa
c.mins,c.cost,c.tire,c.from,c.to=c.mins or 0,c.cost or 0,c.tire or 0,0,c.to or a.DAY+1
W.list[#W.list+1]=c
W.by[z]=c
end
local cr=zCc(3593);
local dr=zCc(5153);
setmetatable(E.CAUSE,{__index=function(B,g)return e0:get('cause')[g]end})aC.kill=zCc(6669);
local n0=zCc(6670);
aC.catch=zCc(6671);
local a9=zCc(6672);
local c3=zCc(6673);
aC.hurt=zCc(6674);
aC.maim=zCc(6675);
aC.road=zCc(6676);
local function xD()local i=E.age()if i<50 then return 0 end
return((i>=60 and(i-58)*(i-58)//4 or 0)+(i-48)//2)*(170-S().health*10//13)//100
end
local fA=zCc(3360);
aI('exam','care',{'18w','18w'},{tag='heal1',mins=120,cost=8*R,week=true,to=720,test=function()return cD()end,
run=zCc(6677)})aI('cast','care',{'18z','18z'},{tag='heal1',mins=120,cost=12*R,week=true,to=720,
test=zCc(5385),run=zCc(6678)})local CP=600
local ri=zCc(3594);
aI('calldoc','care',{'191','191'},{mins=180,week=true,to=600,cost=zCc(3595),
test=zCc(3596),run=zCc(6679)})aI('queue','care',{'199','199'},{tag='heal1',mins=300,week=true,to=480,
test=zCc(3597),run=zCc(6680)})aI('cure',nil,{'19C','19C'},{mins=240,week=true,to=720,test=zCc(3382),run=zCc(6681)})aI('nap','rest',{'19J','19J'},{mins=120,once=true,fx={energy=12},done={'19K','19K'}})
aI('bedday','rest',{'19L','19L'},{home=true,once=true,test=zCc(3368),run=zCc(6682)})
aI('guest','food',{'19O','19O'},{mins=120,need={regard=-2,why={'19P','19P'}},test=zCc(3383),run=zCc(6683)})do
local i=W.by.doctor
local qf=i.test
i.test=function(b,...)return qf(b,...)or cD()end
end
local hO=zCc(2329);
local ar=zCc(2330);
local Ey=zCc(4680);
local dt=zCc(2331);
local qG={__index=zCc(4681)}for z in('b_side b_heart b_gas b_river b_mush b_dog b_roof b_bone care_1 care_2 care_3 care_4 te_urge te_idle'):gmatch('%S+')do aj.def(z,setmetatable({id=z},qG))end
for B,g in ipairs(kI)do aj.def('te_'..g,setmetatable({id='te_'..g},qG))end
function aC.temper()local b=S()b.tm=b.tm or{c={},have={},no={}}return b.tm
end
function aC.lived(g,k)local o=aC.temper().c;o[g]=(o[g]or 0)+(k or 1)end
aC.has=zCc(6684);
aC.give=zCc(6685);
local DM={talk={'honest',4},scare={'kind',-5},fight={'brave',4},run={'brave',-4},sneak={'honest',-4}}
aC.points=zCc(6686);
aC.odds=zCc(4906);
aC.try=zCc(4907);
local function bf(b)return b.fame and b.fame[b.town]or 0 end
local bU=zCc(2332);
local HF=zCc(5157);
local Iy=zCc(2333);
local ze=zCc(3907);
local A4=zCc(4682);
local function K(z,i)return z=='tk_req'and i and i.tpl and z..':'..i.tpl or z end
local function nd(w,i)if type(w)=='function'then return w(i)end return G(w)end
local w6={'19U','19U'}local Ca=zCc(4683);
local vQ=at.scene
at.scene=zCc(4684)
local Ho=aj.push
function aj.push(z,i)local q=a.st
local aZ,v=q and q.habit,aj.defs[z]local u=aZ and not aZ.off and v and q.hero and not q.hero.dead and not aC.busy and aZ.on[K(z,i)]
if u then
i=i or{}local D=v.o and v.o[u.i]local aX=D and nd(D[1],i)or''local fg,fG=aX:match('%$(%d+)%.?(%d*)')local N=fg and tonumber(fg)*100+(tonumber(fG)or 0)or 0
if(D or not v.o)and not(D and D.can and D.can(i))and N*4<=q.hero.cash then
aC.busy=true
local F=D and D[2]and D[2](i)aC.busy=nil
if F~=false then
a.news({'19W','19W'},0,type(v.t)=='table'and v.t or{'19X','19X'},D and type(D[1])=='table'and D[1]or{'19Y','19Y'})return true
end
end
end
return Ho(z,i)end
at.habits=zCc(3908)
aC.craftName=zCc(5651);
aC.craftPair=zCc(6687);
local function t0(g)return a.Work.craftId(g)end
aC.jobCraft=t0
function aC.craft(z)local o=S().crafts;return(o and o[z]or 0)//100 end
aC.craftBonus=zCc(5652);
local gX=zCc(6688);
aC.gain=zCc(6689);
do
local i=W.by.shift
local sp=i.run
i.run=function(b,c,j,h)local bx,g=d4(b)local T,FH=b.job,b.hurt.work or 0
local av=sp(b,c,j,h)if b.dead or b.job~=T then return av end
local z=t0(g)local cu=aC.craft(z)aC.gain(z,math.max(10,40-cu//3+E.q(3)*4)//(b.mood<30 and 2 or 1))if(b.hurt.work or 0)>FH then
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
local cW=W.by.go
local uH=cW.run
cW.run=function(b,...)local A=a.st.min
local av=uH(b,...)local f5=aC.road(a.st.min-A)return f5 and f5~=''and av..' '..f5 or av
end
end
at.crafts=zCc(3608)
local qD,mc={8,12,18,14,20},{18*R,42*R,95*R,46*R,85*R}local hm=zCc(5417);
local zJ=zCc(6690);
aI('enrol',nil,{'19m','19m'},{mins=60,test=zCc(5418),run=zCc(6691)})aI('seminar','study',{'19r','19r'},{tag='study3',mins=180,cost=35*R,tire=16,once=true,week=true,
test=zCc(5386),run=zCc(6692)})
for cu=1,3 do
local i=W.by['study'..cu]i.name,i.mins,i.cost,i.tire,i.from,i.week={'19u','19u'},120,0,16,0,nil
i.test=function(b)local o=b.course
if not o or o.lv~=cu then return d(-4729)end
if o.town~=b.town then return d(-4730)end
end
i.run=zJ
end
at.study=zCc(5419)
aC.near=zCc(3598);
do
local eG=at.cat
at.cat=function(o)if o=='study'then return at.study()elseif o=='care'then return at.body()end return eG(o)end
end
local wE={doctor=true,ward=true,medicine=true,exam=true,cast=true,cure=true}local fd=zCc(3361);
aC.cover=zCc(6693);
do
local q4,sp=W.can,W.run
W.can=function(i,j,h)
if not wE[i.id]then return q4(i,j,h)end
local b=S()local k=fd()b.cash=b.cash+k
local am,Q=q4(i,j,h)b.cash=b.cash-k
return am,Q
end
W.run=function(i,j,h)if not wE[i.id]or W.can(i,j,h)then return sp(i,j,h)end
local b=S()local ao
if i.id=='cure'then local u=b.ail and b.ail[h];ao=u and c3(h,u.s)or 0
else ao=W.costOf(i,E.town(),W.place(i,j))or 0 end
local cA=aC.cover(ao)local Y,av,Q=sp(i,j,h)if Y and cA~=''then av=(av or'')..cA;a.note(av)end
return Y,av,Q
end
end
local CW={'body','clinic','care'}local uO=zCc(3599);
at.clinic=zCc(3600)
at.body=zCc(3362)
at.care=zCc(3369)
at.temper=zCc(5425)
s.selfMore=s.selfMore or{}
at.self=zCc(5154)
table.insert(s.dealsMore,{{'1Az','1Az'},'self'})table.insert(s.dealsMore,{{'1B0','1B0'},'body'})function aC.clocks()local b=S()
b.bd=b.bd or{next=a.st.day+200+ai(300),seen={},care={}}return b.bd
end
local GJ=E.night
function E.night(ca)local b,ir=S(),a.weekday()local o,BU=b.course,b.energy
if o and ir>=2 and ir<=4 and not b.jail and not b.army then
if ca~='ward'and(o.kind>3 or b.town==o.town and hm(E.town(),o.lv))and b.energy>=14 and not(b.ill and b.ill.sev==2)then zJ(b)
else o.miss=o.miss+1 end
end
GJ(ca)if b.dead then return end
local c6,_=aC.clocks(),a.st.day
if b.inj then b.energy=math.max(0,b.energy-5*b.inj.g)end
for B,u in pairs(b.ail or{})do if u.s>=2 and not n0(u)then b.energy=math.max(0,b.energy-(u.s==3 and 10 or 4))end end
if a.winter()and ai(100000)<=a.risk(30*(BU<30 and 16 or 10)//10*(E.age()>60 and 5 or 2)//2)then
aC.stop=aC.hurt(ai(2)==1 and'leg'or'arm',{'1B1','1B1'},'cold')end
if ai(1000000)<=a.risk(2)then return aC.kill('luck',e0:get('luck')[ai(4)])end
if b.jail or b.army or aj.waiting()>0 or _-(c6.any or-99)<4 then return end
for B,g in ipairs{1,4,3,2}do
local cX=g==1 and b.health<=35 or g==4 and b.mood<=25 or g==3 and b.food<=25 and b.stock==0 or g==2 and BU<=18
if cX and _-(c6.care[g]or-99)>=(a.st.detail==3 and 28 or 56)and aj.push('care_'..g,{})then
c6.care[g],c6.any=_,_
return
end
end
end
local function Je(b,g)local i,cX=E.age(),b.mood<35
if g=='heart'then return(i<40 and 10 or i<55 and 90 or i<70 and 280 or 500)*(200-b.mood)//100
elseif g=='tb'then return(a.year()<1950 and 110 or 25)*(b.clean<20 and 16 or 10)//10*(b.home and 1 or 3)*(a.BodyParts.get(b,'lungs')+1)*(b.food<35 and 16 or 10)//10
elseif g=='ulcer'then return 30*(cX and 5 or 2)//2*(b.food<40 and 2 or 1)elseif g=='tumor'then return i<40 and 4 or i<60 and 90 or 260
elseif g=='sugar'then return i<40 and 12 or 110 end
return(i>=50 and 300 or 40)+(b.job and b.job.tier==1 and 250 or 0)end
a.on('week',zCc(2334))local wx=E.newYear
E.newYear=zCc(6694);
local ak=a.Day
local eY=ak.one
function ak.one()if not aC.stop and aj.waiting()==0 then eY()end end

Sim.coldEnv[2337]=function()return E,G,HF,Iy,Je,R,S,V,a,aB,aC,aJ,aK,ai,aj,ar,bU,bf,cD,cT,d4,e0,hO,kI,n0,s,s0,xD,y,zZz end
Sim.coldEnv[3361]=function()return E,G,S,W,a,a9,ah,c3,cD,cr,d,d4,dr,e0,fA,n0,s,s0,uO,xD,y end
Sim.coldEnv[3617]=function()return CP,CW,E,G,J,S,W,a,aC,ah,cD,cr,d,e0,gX,ri,s,uO,y end
Sim.coldEnv[3873]=function()return a,aj,d,nd,ze end
Sim.coldEnv[4641]=function()return A4,Ca,E,Ey,G,K,R,S,a,aC,aJ,ah,aj,bf,d,dt,jS,vQ,w6,y,ze,zZz end
Sim.coldEnv[4897]=function()return E,V,aC,ai end
Sim.coldEnv[5153]=function()return E,G,aC,aK,ah,ai,d,dr,kI,s end
Sim.coldEnv[5409]=function()return E,G,R,S,a,aB,aC,aK,ag,ah,cD,cr,d,d4,dr,e0,hm,kI,mc,qD,s,y end
Sim.coldEnv[5665]=function()return G,aC,e0,t0 end
Sim.coldEnv[6689]=function()return DM,E,G,R,S,V,a,a9,aB,aC,aK,ah,ai,c3,cT,d,d4,e0,hm,mc,qD,ri,wx,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,W,s,ab,aj=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,V,P,M,ah,G,au=s.screens,a.clamp,math.max,math.min,a.F,a.T,a.money
local R=40
local I={}a.Work=I
local cS,d8,rE,cj=nil,0,nil,1 zZz.rE0=rE;zZz.cj1=cj;zZz.cS2=cS;zZz.d83=d8;
local tr=a.data(925,0,37,"|farm:01|fishery:02|sawmill:03|mine:04|workshop:05|factory:06|plant:07|market:08|shop:09|store:0A|tavern:0B|cafe:0C|restaurant:0D|inn:0E|bank:0F|bath:0G|club:0H|cinema:0I|theatre:0J|library:0K|stadium:0L|park:0M|school:0N|college:0O|university:0P|clinic:0Q|hospital:0R|pharmacy:0S|townhall:0T|post:0U|police:0V|fire:0W|court:0X|paper:0Y|station:0Z|depot:0a|port:0b")function I.craftId(g)local n=g and tr:get(g.id)return n and n[1]or 10
end
local wF=a.data(962,8,8,nil)
local qz=a.data(970,0,16,"|tune:01|quiz:02|seek:03|cut:04|dx:05|scale:06|pipes:07|lathe:08|till:09|ledger:0A|order:0B|truth:0C|field:0D|load:0E|lock:0F|run:0G")local wS=a.data(986,16,16,nil)local wR={'510 market','510 market','0 shop','0','0 tavern','0 shop','0','0','609 farm','0','0','1103','d shop','d','d','d'}local aK=a.data(1002,0,5,"|work:01|study:02|fair:03|audit:04|aid:05")local s_=a.data(1007,21,21,nil)local iw=a.data(1028,0,81,"|e1:01|e2:02|e3:03|e4:04|e5:05|e6:06|e7:07|e8:08|e9:09|j1:0A|j2:0B|j3:0C|j4:0D|n1:0E|n2:0F|n3:0G|n4:0H|n5:0I|n6:0J|n7:0K|n8:0L|n9:0M|n10:0N|n11:0O|n12:0P|n13:0Q|n14:0R|n15:0S|n16:0T|n17:0U|n18:0V|n19:0W|n20:0X|n22:0Y|n23:0Z|n24:0a|n25:0b|n26:0c|n27:0d|n28:0e|n29:0f|n30:0g|n31:0h|n33:0i|n34:0j|n35:0k|n36:0l|n37:0m|n38:0n|n39:0o|n40:0p|n41:0q|n42:0r|n43:0s|n44:0t|n45:0u|n46:0v|n47:0w|n48:0x|n49:0y|n50:0z|n51:0+|n52:0-|n53:10|n54:11|r1:12|r2:13|r3:14|r4:15|r5:16|r6:17|r7:18|r8:19|tof:1A|te1:1B|te2:1C|te3:1D|te4:1E|hc:1F|ht:1G|hcl:1H")local function bP()local q=a.st
local r=q.wk
if not r then
r={tempo=2,ev=-30,ei=0,gig=-1,hl=-9,hn=q.day+10,hk=0,h3=0,log={},tn=q.day+21,tno=0,tw=q.day+14,rn=0,rest=0,rem=0,road=0}q.wk=r
end
return r
end
local tw=zCc(5653);
function I.resetTab()zZz.cj1=1 end
local function jB(c,bw)local g=y.at(c,bw);return g and tr:get(g.id),g end
local CX={farm=-15,fishery=-5,sawmill=5,mine=25,workshop=0,factory=10,plant=15,market=-10,shop=-10,store=-5,tavern=-10,cafe=-10,restaurant=0,inn=-10,bank=15,bath=-10,club=0,cinema=-5,theatre=5,library=-5,stadium=0,park=-15,school=0,college=5,university=10,clinic=0,hospital=5,pharmacy=5,townhall=10,post=-5,police=10,
fire=15,court=20,paper=5,station=10,depot=5,port=10}I.payPct=zCc(5654);
I.title=zCc(5655);
I.postName=zCc(5656);
local fR=zCc(5657);
local d4=E.boss
local b3=zCc(3892);
local function Ay(b,bS)return V((b.skill-ag.tier[bS].skill)//3,0,25)end
local ky=zCc(3605);
I.shiftPay=zCc(6695);
I.weekPay=ky
I.week=bP
local n8=zCc(3893);
local bf=zCc(6696);
local jj=zCc(5672);
local ar=zCc(6697);
local f0=zCc(3894);
local DG='ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'local fS=zCc(3895);
I.caught=zCc(6698);
local ow=zCc(3896);
local ck=zCc(6699);
local By
local function gV(j)return{function(i)return ck(G(iw:get(i.id).o[j][1]),i)end,function(i)
local D=iw:get(i.id).o[j]local b=a.st.hero
local u,av,AD=D[2],D[3],''if D.need and b.cash<D.need*R then a.note(ah(d(-256),au(D.need*R)));return false end
if D.q and a.rnd(100)>45+E.q(D.q)*10+D.add*6 or D.odds and a.rnd(100)<=D.odds then u,av=D.bad,D.bt end
if D.act then AD=By(D.act,i)end
local l=u and ar(u)or''av=AD..(av and ck(G(av),i)or'')return av..(l~=''and(av~=''and'\n'or'')..l or'')end}end
local jc={gV(1),gV(2),gV(3)}for k=1,3 do
local D={}for j=1,k do D[j]=jc[j]end
aj.def('wk'..k,{t=zCc(6700),x=zCc(6701),o=D})
end
I.happen=zCc(2335);
local Bj=W.by.shift
local GU=Bj.run
Bj.run=zCc(6702)
local vk=E.unfit
E.unfit=zCc(5658);
local dI=W.by.apply
local r1,GP=dI.test,dI.run
dI.test=zCc(5659)
dI.run=zCc(5673)
local AP=W.by.raise
local GT=AP.run
AP.run=zCc(6703)
local GS=E.night
function E.night(ca)local q,b=a.st,a.st.hero
local T,r=b.job,q.wk
local cO=T and T.due or 0
if T and((T.leave or 0)>=q.day or r and(r.run or r.trip and r.trip.on))then b.did.shift=q.day end
GS(ca)if cO>0 and q.day%7==6 then zZz.d83=zZz.d83+cO end
end
local zg=zCc(6704);
I.hard=zCc(6705);
local vi=zCc(3889);
local y8=zCc(3886);
local bt=zCc(3890);
local y7=zCc(3897);
at.gigs=zCc(3891)
local ih=zCc(6706);
local sK=zCc(6707);
local B1=zCc(6708);
By=zCc(6709)
local zb=zCc(6710);
local IN=zCc(6711);
local IM=zCc(6712);
at.mission=zCc(4397)
local kF={lorry=3,bus=2,train=1}I.mode=zCc(4674);
local HN=zCc(6713);
local vP=zCc(6714);
local t1=zCc(6715);
local A5=zCc(6716);
local kP=zCc(6717);
at.run=zCc(4675)
local wC={64,59,45,24,0,-24,-45,-59,-64,-59,-45,-24,0,24,45,59}local HQ=zCc(5676);
at.work_done=zCc(5677)
local e5=zCc(5660);
local i7=zCc(5661);
local zH=zCc(5662);
at.work=zCc(5663)
local r0=s.go
function s.go(aa,cJ)
local q=a.st
local b=q and q.hero
local T=b and b.job
if aa=='trip'and T and type(cJ)=='number'and T.town==b.town and cJ~=b.town and(T.leave or 0)<q.day and not(q.wk and(q.wk.trip or q.wk.run))and not b.dead then aa='job_leave'end
return r0(aa,cJ)
end
at.job_leave=zCc(4353)
local ak=a.Day
local yd=zCc(3872);
a.on('load',yd)a.on('begin',function()yd()a.st.wk=nil
end)local mz zZz.mz4=mz;
local GZ=zCc(6718);
aj.onward=GZ
aj.left=zCc(6719);
function aj.halt()zZz.mz4=nil end
a.on('clear',aj.halt)
local Er=zCc(6720);
local function gN(n,c_)local b,r=a.st.hero,bP()zZz.mz4=nil
if b.dead then a.forget();s.home('dead');return end
r.rem=n.want-n.n
n.stop,n.paid,n.ru=c_,zZz.d83,a.ru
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
local ap=s.stack[#s.stack]if not c_ and r.rem>0 and aj.waiting()>0 then
if ap[1]=='week_report'and#s.stack>1 then s.back();ap=s.stack[#s.stack]end
zZz.mz4={st=a.st,top=ap[1],day=a.st.day,ill=b.ill,job=b.job,home=b.home,hc=r.hc,trip=r.trip,health=b.health}elseif not c_ and n.want==7 and r.rem<=0 then
if ap[1]=='week_report'and#s.stack>1 then s.back()end
if not a.saveError then a.note(Er(n))end
elseif ap[1]~='week_report'then s.go('week_report')else s.page=1 end
end
local function o0(q,n)if q~=a.st then return end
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
local i=W.by.doctor
if cP.sev==2 or b.army or b.jail or q.way or W.can(i)or b.cash-W.costOf(i,E.town(),W.place(i))<f.floor or not W.run(i)or b.ill then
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
or b.food<=0 and d(-5813)or zZz.rE0 or aC.stop~=''and aC.stop or(n.want>1 and a.Plan.stop(b))or nil
if not c_ and not E.works(b)and b.cash<20*R and q.day>=(r.pd or 0)and not(b.jail or b.army)then
r.pd=q.day+14
c_=d(-5814)
end
if c_ or aj.waiting()>0 or b.army or q.way then break end
end
aC.stop=nil
if c_ or n.n>=n.want or aj.waiting()>0 or b.army or q.way then return gN(n,c_)end
n.paid=zZz.d83
r.rem,r.report=n.want-n.n,nil
if not a.save()then return end
local function ks()if s.busyGo~=ks then return end
s.busy,s.busyGo=nil,nil
if a.st~=q then return end
local Y,be=a.Log.call('plan',o0,q,n)if not Y then a.err=be;a.note(tostring(be))end
if not s.busy and not b.dead then a.Story.tick();aj.tick()end
s.redraw()end
s.busy,s.busyGo=d(-5815)..' '..n.n,ks
if ctx.after then
local Y,w,be=pcall(ctx.after,ctx,30,ks)if Y and w~=false and not be then return end
end
ks()end
function ak.live(k,ks)local q,b=a.st,a.st.hero
if not b or b.dead or s.busy or k<=0 then return end
zZz.d83,zZz.rE0,a.Body.stop=0,nil,nil
local r=bP()
local n=ks and(r.pending or r.report)if n and n.want-n.n==k and n.day+n.n==q.day then
zZz.d83=n.paid or 0
n.inflow=(n.inflow or 0)+(n.pauseinflow or 0)n.outflow=(n.outflow or 0)+(n.pauseoutflow or 0)n.pauseinflow,n.pauseoutflow=nil,nil
else
n={stress=b.stress or 0,want=M(28,k),n=0,cash=b.cash+b.bank,hl=b.health,en=b.energy,fd=b.food,
md=b.mood,sk=b.skill,sh=b.shifts,day=q.day,tasks0=a.Plan.get().count or 0}end
r.pending,r.report=n,nil
o0(q,n)end
local og=zCc(6721);
at.week_plan=zCc(5639)
at.week_report=zCc(5641)
a.on('week',zCc(2336))a.on('night',function()local q,b=a.st,a.st.hero
if not b or b.dead then return end
local _=q.day
if _%7==0 then E.fx({mood=4})end
local r=q.wk
if not r then return end
local o,n=r.trip,r.run
if o then
sK(o)if not o.on then
if _>o.s+3 then r.trip=nil end
elseif b.town==o.c and _-1<=o.e then
b3(d4()or'world',o.m,'trip')if _%7~=0 then
local T=b.job
if T then
T.due,T.wn=T.due+I.shiftPay(b,T),(T.wn or 0)+1
b.workDay=_-1
a.Career.shift(b,q.towns[T.town],_-1)end
if o.d~=_-1 then o.p=o.p+1 end
end
if _==o.e then zZz.rE0=d(-5846)end
elseif _>o.e+4 then
r.trip=nil
a.news({'1RN','1RN'},0)end
end
if n then
if b.town~=n.to or _>n.day+5 then r.run=nil else b3(d4()or'world',40,'trip')end
end
end)local gC=s.dealsMore
gC[#gC+1]={{'1Od','1Od'},'gigs'}gC[#gC+1]={{'1QJ','1QJ'},'week_plan'}gC[#gC+1]={{'1P4','1P4'},'mission',function()return a.st.wk and a.st.wk.trip~=nil end}

Sim.coldEnv[2338]=function()return E,I,J,M,P,R,a,aK,ab,aj,au,b3,bP,iw,jB,qz,y end
Sim.coldEnv[3618]=function()return Ay,E,P,a,y end
Sim.coldEnv[3874]=function()return DG,E,G,I,M,P,R,V,W,a,ah,au,b3,bP,bf,bt,d,f0,fR,fS,jB,jj,n8,ow,qz,s,vi,wR,wS,y,y7,y8,zZz end
Sim.coldEnv[4386]=function()return E,G,I,IM,IN,P,a,aK,ah,au,bP,ck,d,ih,jj,ky,r0,s,sK,s_,y,zb end
Sim.coldEnv[4642]=function()return A5,G,HN,I,P,R,a,ah,au,bP,d,d4,jB,kF,kP,s,tw,vP,wF,y end
Sim.coldEnv[5666]=function()return Ay,CX,E,G,GP,HQ,I,P,W,a,ag,ah,ak,au,bP,d,e5,fR,i7,jB,jj,ky,og,r1,s,tr,tw,vk,wC,y,zH,zg,zZz end
Sim.coldEnv[6690]=function()return B1,E,G,GT,GU,I,J,M,P,R,V,W,a,aK,ab,ag,ah,aj,ak,ar,au,b3,bP,bf,ck,d,d4,f0,fS,ih,iw,jB,jj,kF,ky,n8,ow,qz,s,sK,s_,t1,vP,y,zb,zg,zZz end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,G,ah,ag,J,y,E,W,s,ab,aj=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local at,bg,V,au,aB=s.screens,a.hash,a.clamp,a.money,a.pay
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
local function cE(l)return a.Story.sums(l)end
local gG=zCc(6722);
local a9=zCc(6723);
a.moneyOdds=a9
local function d6(k)return a.rnd(100)<=k end
local gv=zCc(6724);
local DZ=zCc(6725);
local bD=zCc(5196);
local yO=zCc(4642);
local yL=zCc(4643);
local jW=a.data(1109,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aK={g={'1S+','1S+'},s={'1S-','1S-'},b={'1T0','1T0'},h={'1T1','1T1'},m={'1T2','1T2'}}local u0=zCc(3332);
local iP=zCc(6726);
I.limit=zCc(3333);
local Eo=zCc(6727);
function I.owed()local k=0;for B,L in ipairs(dD().ln)do k=k+L.p end return k end
function I.papers()local A,k=dD(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function I.billMax()return a.px(400*R)end
I.bill=zCc(3601);
I.medical=zCc(6728);
local fP=zCc(6729);
local Hy=zCc(6730);
local ku=zCc(6731);
local zs=zCc(6732);
I.service=zCc(3334);
local Gc=zCc(6733);
local dY=zCc(6734);
at.bank=zCc(3335)
local vp=zCc(5402);
local q_=zCc(5403);
local jw=zCc(5404);
local oZ=zCc(5405);
local fH=zCc(4609);
local wu=zCc(6735);
I.buy=zCc(6736);
I.sell=zCc(6737);
local bt=zCc(6738);
local j5=zCc(6739);
local b3=zCc(6740);
local Gt=zCc(6741);
local GM=zCc(5406);
local yb=zCc(5407);
local ya=zCc(5408);
local ci=zCc(6742);
local cj=1 zZz.cj0=cj;
at.stock=zCc(5409)
at.paper=zCc(4610)
local HT=W.by.sell.run
W.by.sell.run=zCc(6743)
local FL=zCc(6744);
local ds=zCc(6745);
aj.def('sx_meet',{t={'1Uc','1Uc'},
x=zCc(6746),
o={{function()return cE(d(-6056))end,zCc(6747)},
{{'1Uh','1Uh'},zCc(6748)},
{{'1Uj','1Uj'},zCc(6749)}}})aj.def('sx_tip',{t={'1Ul','1Ul'},
x=zCc(6750),o={{function()return cE(d(-6065))end,zCc(6751)},
{{'1Uq','1Uq'},function()E.fx({mood=1});return d(-6069)end}}})local pY=y.price
local f4=zCc(3128);
local iY=zCc(5197);
y.price=zCc(3129);
local pD=zCc(6752);
local cy=zCc(6753);
local cD=zCc(6754);
local yh=zCc(6755);
local AG=zCc(6756);
local jZ=zCc(6757);
local EJ=zCc(6758);
local mX=zCc(6759);
for B,z in ipairs{'buy','buy_home'}do
local i=W.by[z]local qf,dt=i.test,i.run
i.test=function(b,c,j,h)local p=z=='buy'and h and iY(c,h)if p and not(p.d.a or p.ad)then return d(-6090)end
return qf(b,c,j,h)end
i.run=function(b,c,j,h)local A,K=dD(),c.id*1000+h
local v=A.o[K]local w=v and v.a and pY(c,h)local F=dt(b,c,j,h)A.o[K]=w and v.a<w*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local nk={h={20,30,50},b={40,50,60},g={0}}
local nC={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local om=zCc(6760);
local Cp=zCc(6761);
function I.own(Q,ao)return ao*nk[Q][1]//100 end
local x3=zCc(6762);
local AZ=zCc(6763);
I.credit=zCc(6764);
I.creditRow=zCc(6765);
at.loan=zCc(4391)
local kZ=zCc(6766);
local N=0 zZz.N1=N;
at.owner=zCc(4408)
at.bid=zCc(3336)
at.ads=zCc(3130)
local Hz=zCc(4644);
local kL=zCc(6767);
at.press_man=zCc(4645)
a.on('week',zCc(2337))local function ad(bN,aa,i5)s.dealsMore[#s.dealsMore+1]={bN,aa,i5}end
ad({'1TA','1TA'},'bank')ad({'1Tz','1Tz'},'stock')
ad({'1Vz','1Vz'},'ads')ad({'1WT','1WT'},'press_man',function()return y.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=zCc(5198)

Sim.coldEnv[2339]=function()return E,FL,Gc,Gt,a,aj,bg,fH,kL,y end
Sim.coldEnv[3107]=function()return E,G,a,ag,au,bg,d,f4,pY,s,y end
Sim.coldEnv[3363]=function()return E,Eo,G,Hy,I,M,P,R,S,V,a,aK,ah,au,cE,d,dD,dY,gv,iP,iY,jW,jZ,kZ,s,u0,y,zs,zZz end
Sim.coldEnv[3619]=function()return dD end
Sim.coldEnv[4387]=function()return AG,AZ,Cp,DZ,E,EJ,G,I,M,S,W,a,a9,aK,ab,ah,au,cD,d,dY,gG,iY,jW,kZ,mX,nC,nk,om,pD,s,y,yL,yO,yh,zZz end
Sim.coldEnv[4643]=function()return E,G,Hz,I,M,P,R,S,V,a,aB,ab,ah,au,bD,bf,bt,cE,d,d6,dD,dY,fH,gG,j5,jW,jw,kL,oZ,q_,s,wu,y,yL,yO,ya,yb end
Sim.coldEnv[5155]=function()return a,ab,bD,bg,d,dD,f4,iY,s,y end
Sim.coldEnv[5411]=function()return E,G,GM,J,M,P,R,S,a,aB,ag,ah,au,bg,ci,d,dD,gv,jW,jw,oZ,q_,s,vp,wu,y,ya,yb,zZz end
Sim.coldEnv[6691]=function()return AG,AZ,Cp,E,G,HT,I,J,M,P,R,S,V,W,a,aB,aK,ah,aj,au,b3,bf,bg,cD,cE,ci,cy,d,d6,dD,ds,fH,fP,gG,iP,j5,jW,jw,ku,nC,nk,om,pD,pY,q_,s,u0,x3,y,yh,zs end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,J,y,E,s,ab,aj,W=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local at,V,G,ah,au,bg,aB=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local M,P=math.min,math.max
local aC={}a.Biz=aC
local ak=a.data(1127,63,63,nil)local function q()local l=a.st.biz
if not l then l={f={},sk={},nx=0,id=1};a.st.biz=l end
return l
end
local function S()return a.st.hero end
local function g1()return a.st.day end
local im=zCc(3349);
local function ci(c,j)
local f=c and c.plots[j]local g=f and f>>16&3==2 and ag.list[f&63]if g and g.cap==0 then return g end
end
local Z=zCc(3350);
local FU=zCc(6768);
local C4,jR=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do jR[z]=37+k end
local tq={'mine','farm','sawmill','fishery','factory'}local function bf(z,k)a.Self.fame(z,k)end
local x0=zCc(3355);
local ac=zCc(6769);
local bD=zCc(6770);
local a9=a.moneyOdds
local cH=zCc(6771);
local dP=zCc(6772);
local b3=zCc(6773);
local d8=zCc(6774);
local function fV()local F={}for K in pairs(q().f)do F[#F+1]=K end
table.sort(F)return F
end
local b0=zCc(6775);
local ec=zCc(6776);
local nX=zCc(3345);
local pv=zCc(6777);
local cU=zCc(3343);
local hZ=zCc(6778);
local gT=zCc(6779);
local sG=zCc(6780);
local f9=zCc(6781);
local je={s=4,p=5,l=8,d=5,w=5}local Cf=zCc(6782);
aC.pct=zCc(6783);
local kz=y.yield
y.yield=zCc(6784);
local aL=zCc(6785);
local z9=zCc(6786);
local aA=zCc(6787);
local ck=zCc(6913);
local ctx=zCc(6914);
local qT=zCc(6915);
local eU=zCc(6916);
local bk=zCc(6917);
local CY={[5]='bribe',[34]='extortion',[32]='bribe'}local aQ
local sa=zCc(6918);
local Fv=zCc(6919);
local dI=zCc(6920);
aC.apply=dI
local tW=zCc(6921);
local uX=zCc(6922);
local aX=zCc(6923);
local mg={}for k=1,4 do mg[k]={function(i)return aX(i,k)end,function(i)return tW(i,k)end}end
aj.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return ck(G(ak:get(i.k).x),i)end,who=aA,o=setmetatable({},{__index=zCc(6924)})})aQ=zCc(6925)
local eC=zCc(6926);
local Hm=zCc(6927);
local l3=zCc(6928);
local aJ=zCc(6929);
local HG=zCc(6930);
local En=zCc(6931);
local H1=zCc(2338);
local function l5(k4)local l=q()for B,c in ipairs(k4 and{k4}or a.st.towns)do
for j,f in ipairs(c.plots)do
local K=c.id*1000+j
if l.f[K]and(l.f[K].k~=f&63 or not ci(c,j))then l.f[K]=nil end
if ci(c,j)then ac(K)end
end
end
end
a.on('week',function()local b,l=a.st.hero,q()if not b or b.dead then return end
l5()for B,K in ipairs(fV())do
local c,j,g,x=Z(K)if x and y.stageOf(c.plots[j])~=1 then En(K,x,c,j,g)end
end
H1(l,b,g1())
end)local lD=zCc(6932);
aC.build=lD
function aC.start(c,j)ac(c.id*1000+j)end
local function dZ(c,Q,Z)return function()s.go('project',{t=c.id,at=Z,kinds={ag.list[Q].id},who='hero',biz=true})end end
local aP=zCc(3117);
local hI=zCc(6933);
local qu='0123456789!#&/:;<=>@_{|}~,'local C1={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local qt={}for k=1,#qu do qt[qu:sub(k,k)]=k end
aC.of=zCc(4186);
aC.alias=zCc(6934);
aC.room=zCc(6935);
aC.fitting=zCc(6936);
aC.cells=zCc(6937);
aC.rooms=zCc(6938);
local cD=zCc(6939);
local Ig=zCc(6940);
local kU=zCc(6941);
local jZ=zCc(6942);
local HW=zCc(6943);
local HU=zCc(6944);
local lO=zCc(6945);
local gO=zCc(6946);
local xS=zCc(3346);
at.biz=zCc(3344)
at.biz_one=zCc(3352)
at.biz_rival=zCc(3358)
at.biz_gear=zCc(3351)
local function EO()aC.br=aC.br%5+1 end
at.biz_open=zCc(3356)
at.biz_big=zCc(3347)
at.biz_stake=zCc(3359)
s.dealsMore[#s.dealsMore+1]={{'1fN','1fN'},'biz'}s.spotMore[#s.spotMore+1]=zCc(5199)

Sim.coldEnv[2340]=function()return M,P,V,a,aQ,ak,au,b3 end
Sim.coldEnv[3108]=function()return J,a,d,y end
Sim.coldEnv[3364]=function()return Cf,E,EO,G,HU,HW,Ig,M,P,S,Z,a,a9,aC,aL,aP,ab,ag,ak,au,b0,bD,bg,cD,cU,ci,d,dZ,eC,eU,f9,fV,g1,gO,gT,hI,hZ,im,jR,jZ,kU,l5,lO,nX,q,s,tq,x0,xS,y,z9 end
Sim.coldEnv[4132]=function()return ci,q end
Sim.coldEnv[5156]=function()return ac,cU,ci,d,s,y end
Sim.coldEnv[6692]=function()return C4,FU,G,M,P,S,V,a,aB,aC,ak,au,bD,bg,cU,ci,d,dP,f9,g1,gT,im,jR,je,kz,q,s,sG,tq,x0,y end
Sim.coldEnv[6948]=function()return C1,CY,Cf,E,Fv,G,HG,Hm,M,P,S,V,W,Z,a,aA,aB,aC,aJ,aL,aQ,ab,ac,ag,ah,aj,ak,au,b0,b3,bD,bf,bg,bk,cH,ci,ck,ctx,d,d8,dI,dP,eU,ec,g1,gT,hI,im,jR,l3,mg,nX,pv,q,qT,qt,qu,s,sG,sa,uX,y,z9 end
end

end}
