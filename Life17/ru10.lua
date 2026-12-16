local L=L17
do
local b=L.V
local b6,U,aH,aG=b.House,b.Biz,b.Works,b.Iso
if not(b6 and U and aH)then return end
local Q,B,y,_,ai=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local a9=math.ceil
local d=b.L
local x,cN=b.World,b.Town
local function J(G)return d(G[1],G[2])end
local k={f=1,c=1}b.Plant=k
local au=b6.pen
local V,I,cs,ah,a1,ag,am,di,c8=au.frame,au.solid,au.shade,au.rows,au.ball,au.ring,au.person,au.window,au.plus
local s,bN=aG.path,aG.mark
local b9,b3=6,4
local b7={2,12,6,12,12,[9]=12}function k.limit(f)return b7[f.fmt]or 0 end
function k.has(f)return f~=nil and not f.illegal and b7[f.fmt]~=nil end
local cA={{'store',{'˜'},{' -5%'},{'ZÿMK“z^ 5%,Bﬁ&ıhK@'},0.10},
{'office',{'˝'},{'’AK~'},{'ÊQP”√&ı^K@ ¯LJ “F‹ÕXd*“,Bﬁ&ıhK'},0.12},{'canteen',{'˜'},{' +6%, '},{'ıÍ”√&ı^ 6% “W@+LB&‡^ rF»e“'},0.10},
{'fix',{'–†'},{'TA]VrË'},{'√ƒ’@UL=@OhA]Vfe⁄'},0.12},{'power',{'˜'},{' '},{'Z]«A◊¡WY[AÃEÕDOBO'},0.16},
{'lab',{'˝NƒHœ'},{'¯ +$1'},{'ÕJwEË^ $1,Bﬁ&ıhK@'},0.18},{'dock',{'˙'},{'’◊M -50%'},{'’◊MA]K“z,Qÿoz^ 5%d*“'},0.12},
{'show',{'ˆ'},{' +8%'},{'ÿoz^ 8%d*“,Bﬁ&ıhK'},0.10},}local cD,cG={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local bj={{'bread',{'–•zLdMz'},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙—â  —Ñ'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'t[W‘H@œ'},'pot',0.12,1,0.95,1},{'toys',{'–òƒ≈LÁU'},'ball',0.12,1,0.85,2},{'beauty',{'˛L Ô~P'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'ÙÍL oUM'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßyL XH'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local cF={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local af,aS={},{}for D,E in ipairs(bj)do af[E[1]]=E end
for D,E in ipairs(cA)do aS[E[1]]=E end
local aU={a=1,b=2,c=3}
local cC={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local cH={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local b5={{{'ÒL^Y@*'},{'–¢M∆B&≈'},{'–¢∆B&≈'},{'–õ '}},
{{'–†∆B&≈'},{'–úU‡≈B&≈'},{'–£∆B&≈'},{'–¢M¯≈ÏP'}},{{'ˆP◊≈LC'},{'¿'},{'˜H∆B&≈'},{'–õU”E'}},
{{'¿ﬁL…∆'},{'¿EÛVY'},{'–úf∆V„∆'},{'–õU EJ@'}},{{'˜HB√≈'},{'‰iH∆B&≈'},{'˜e HTB√≈'},{'˜√E∆ÏP'}},
}local cI={{'¿'},{'ˆÀ+∆L M'},{'˜iÎ@U'}}function k.gears(f)return U.retail(f)and cH or cC end
function k.gearName(f,w)return J((U.retail(f)and cI or b5[f.prof or 1]or b5[1])[w])end
local function aC(j)local i,c=j:match('^(%a+)(%d*)$');return i,tonumber(c)or 1 end
k.split=aC
function k.works(i)return aU[i]~=nil or af[i]~=nil end
function k.name(f,i)if i=='empty'then return d('¿HQ—âU')end
if aU[i]then local v=U.branchDef(f.prof or 1);return(b.ru and v[6]or v[7])[aU[i]]end
return J((af[i]or aS[i])[2])end
local cJ={'ware','wear','furn','bread','tech'}local function bQ(f)return U.FORMATS[f.fmt][4]end
function k.rooms(f)if f.r then return f.r end
local w,r=ai(f.level or 1,1,5),{{}}if f.fmt==9 then r={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif U.retail(f)then
local ba=cJ[f.prof or 1]if ba=='tech'and b.year<1925 or f.fmt==1 and ba=='furn'then ba='ware'end
r[1][1]=ba.. 1
for D,E in ipairs(bj)do if#r[1]<w and E[1]~=ba and E[7]==1 then r[1][#r[1]+1]=E[1].. 1 end end
else for i=1,w do r[1][i]=({'a','b','c','a','b'})[i].. 1 end end
f.r=r
if not U.retail(f)then f.ext=f.ext or w-1 end
k.sync(f)return r
end
function k.total(f)local w=0;for D,r in ipairs(k.rooms(f))do w=w+#r end;return w end
function k.sync(f)local w=0
for D,r in ipairs(f.r)do for D,j in ipairs(r)do if k.works(aC(j))then w=w+1 end end end
f.level=y(1,w);f.st=nil
end
function k.stats(f)local r=k.rooms(f)local q=x.Cities()[f.cid]local bD=q and q.class or 1
if f.st and f.st.y==b.year and f.st.cl==bD then return f.st end
local E,b4=U.FORMATS[f.fmt],k.gears(f)local j={y=b.year,cl=bD,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local aY,bA={},{}for D,Y in ipairs(r)do for D,n in ipairs(Y)do
local i,c=aC(n)j.total=j.total+1
if k.works(i)then
local p,a2=b4[c]or b4[1],af[i]j.n=j.n+1
aY[i]=(aY[i]or 0)+1
if aY[i]==1 then j.kinds=j.kinds+1 end
local bC=E[5]*E[6]*p[2]j.slots=j.slots+y(1,a9(E[5]*p[1]))
j.cap=j.cap+bC
local bX=bC*p[4]*y(0.35,1-0.09*(j.n-1))*(aY[i]>1 and(a2 and 0.6 or 0.9)or 1)if a2 then bX=bX*a2[6]*(bD<a2[7]and 0.5 or 1)end
j.dem=j.dem+bX
j.val=j.val+bC*(p[3]+(a2 and a2[5]or 0))j.wear=j.wear+p[5]else bA[i]=(bA[i]or 0)+1 end
end end
local function h(i,ad)return B(bA[i]or 0,ad)end
j.val=_(j.val/y(1,j.cap))+(U.retail(f)and 0 or(j.kinds-1))+h('lab',2)j.dem=j.dem*(1+0.08*h('show',2)+0.05*h('dock',1))j.work=1+0.06*h('canteen',1)j.calm=1-0.33*h('canteen',1)j.wear=j.wear/y(1,j.n)*(h('fix',1)>0 and 0.5 or 1)
j.raw=1-0.05*h('store',2)j.del=h('dock',1)>0 and 0.5 or 1
j.power=h('power',1)>0
j.order=2*h('office',2)j.teams=U.retail(f)and a9(j.n/3)or j.n
j.keep=y(0,j.total-1)*y(1,_(E[11]*0.25))f.st=j
return j
end
function k.line(f)local K,aY={},{}for D,Y in ipairs(k.rooms(f))do for D,n in ipairs(Y)do local i=aC(n);if k.works(i)and not aY[i]then aY[i]=true;K[#K+1]=k.name(f,i)end end end
return table.concat(K,', ')end
local function aX(f)return b.person.cash+y(0,f.cash)end
local function cu(f,w,cY)if aX(f)<w then b.err=d('˘ ')..b.dollars(w)..d('A MLÏ“*AN.');return false end
return L.tx(function()U.payFrom(f,w);cY();k.sync(f);return true end)end
local function dc(f,i)if aU[i]then return 0.10+0.05*aU[i]end
return af[i]and af[i][4]or aS[i][5]end
function k.roomCost(f,i)return y(6,_(bQ(f)*dc(f,i)))end
function k.gearCost(f,c)return y(5,_(bQ(f)*k.gears(f)[c][6]))end
function k.setRoom(f,h,l,i)local Y=k.rooms(f)[h]if not Y or not Y[l]or not(k.works(i)or aS[i])then return false end
local br=aC(Y[l])if br==i then return false end
if af[i]and af[i][8]and b.year<af[i][8]then b.err=d('–¢YS —â¡«›[ıGt’Íow ')..af[i][8]..d(' .');return false end
if k.works(br)and not k.works(i)and k.stats(f).n<=1 then b.err=d('–≠HQf⁄VÂHWÕKXpI@O.');return false end
return cu(f,k.roomCost(f,i),function()Y[l]=k.works(i)and i.. 1 or i end)
end
function k.setGear(f,h,l,c)local Y=k.rooms(f)[h]local i,br=aC(Y and Y[l]or'empty')local p=k.gears(f)[c]if not k.works(i)or not p or br==c then return false end
if b.year<p[7]then b.err=d('–¢YSR√ƒ’@U —â¡DOGt’Íow ')..p[7]..d(' .');return false end
return cu(f,k.gearCost(f,c),function()Y[l]=i..c;f.cond=B(10,f.cond+1)b.log(d('˛'),f.name..': '..b.lower(k.gearName(f,c))..', '..b.lower(k.name(f,i))..'.')end)end
function k.canAdd(f,h)local r=k.rooms(f)if k.total(f)>=k.limit(f)or f.b then return false end
if h==#r+1 then return h<=b3 and k.limit(f)>2 end
return r[h]~=nil and#r[h]<(h==1 and b9 or#r[h-1])end
function k.job(f,h)local w=k.total(f)local l=_(bQ(f)*0.36*(1+0.12*(w-1))*(h>1 and 1.15 or 1))local v=f.b
if v then return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=v.fl,mw=y(1,a9(v.mw)),mat=0}end
return{cid=f.cid,i=2000+f.id,a='sec',fid=f.id,fl=h,mw=y(3,_(l*0.5/aH.wage(f.cid))),mat=_(l*0.3)}end
function k.begin(aj,ae)local f=aH.firm(aj.fid)if not f or not f.b and not k.canAdd(f,aj.fl)then return false end
local aR=ae.crew and aj.mat or ae.first
if aX(f)<aR then return false,d('˘ ')..b.dollars(aR)..'.'end
if ae.crew and ae.crew>(f.workers or 0)-aH.away(f)then return false,d('˜]√∆”√ﬁDO.')end
return L.tx(function()U.payFrom(f,aR)
local R={k='shop',f=f.id,fl=aj.fl,mw=aj.mw}if ae.crew then R.cw={f=f.id,n=ae.crew};R.w=aH.crewWeeks(aj.mw,ae.crew)else local co=ae.price-ae.first;R.w=ae.weeks;R.ct={n=J(ae.name),p=ae.n,r=co,q=a9(co/ae.weeks),d=ae.late,s=ae.scam,e=ae.early,t=ae.weeks}end
f.b=R
b.log(d('˜'),f.name..d(':^„&ÈNEM,Df*s')..R.w..'.')return true
end)end
local function cn(f,h,b_)local r=k.rooms(f)if h>1 and(not r[h-1]or#(r[h]or{})>=#r[h-1])then h=1 end
r[h]=r[h]or{}
r[h][#r[h]+1]=b_
k.sync(f)end
function k.grow(f)local r=k.rooms(f)if k.total(f)>=k.limit(f)then return false end
local bd={}for D,Y in ipairs(r)do for D,n in ipairs(Y)do bd[aC(n)]=true end end
local i=not bd.a and'a'or not bd.b and'b'or not bd.c and'c'or'a'
if U.retail(f)then i='bread';for D,E in ipairs(bj)do if not bd[E[1]]and E[7]==1 then i=E[1];break end end end
for h=1,b3 do if h==#r+1 or r[h]and#r[h]<(h==1 and b9 or#r[h-1])then cn(f,h,i.. 1);return true end end
end
function k.shrink(f)local r=k.rooms(f)if k.total(f)<2 then return end
local a7=r[#r]local i=aC(a7[#a7])if k.works(i)and k.stats(f).n<=1 then return end
table.remove(a7);if#a7==0 then r[#r]=nil end
k.sync(f)end
local function bZ(D,aB)for D,f in ipairs(U.firms)do
if f.b and f.cond>0 and aH.tick(f.cid,f.b,aB)then
cn(f,f.b.fl,'empty');f.b=nil
f.lastEvent=d('¿+NEMÃH@G–†oWHA«dO.')b.log(d('˜'),f.name..d(':ÈNEMÃH@.'))if aB and not aB.stopReason then aB.stopReason=f.name..d(':ÈNEMÃH@.')end
end
end
end
local P={}function P.loaf(a,g)s({a,g,a,g-4,a+2,g-7,a+8,g-7,a+10,g-4,a+10,g,a,g});s({a+3,g-6,a+4,g-3});s({a+6,g-6,a+7,g-3})end
function P.sausage(a,g)for i=0,1 do I(a+1+i*5,g-9,3,8)end;s({a,g-11,a+10,g-11})end
function P.apple(a,g)a1(a+4,g-3,3);s({a+4,g-6,a+6,g-9})end
function P.coat(a,g)s({a+3,g-10,a+7,g-10,a+10,g-6,a+8,g-5,a+8,g,a+2,g,a+2,g-5,a,g-6,a+3,g-10});s({a+5,g-10,a+5,g})end
function P.boot(a,g)I(a+1,g-9,4,7);I(a+1,g-3,9,3)end
function P.pot(a,g)I(a+1,g-6,8,6);s({a-1,g-5,a+11,g-5});s({a+1,g-8,a+8,g-8,a+5,g-8,a+5,g-10})end
function P.ball(a,g)ag(a+5,g-5,4);s({a+1,g-5,a+9,g-5})end
function P.bottle(a,g)for i=0,1 do V(a+i*6,g-6,4,6);s({a+2+i*6,g-6,a+2+i*6,g-10})end end
function P.chair(a,g)s({a+1,g,a+1,g-10,a+2,g-10,a+2,g-5,a+8,g-5,a+8,g,a+7,g,a+7,g-4,a+2,g-4,a+2,g})end
function P.radio(a,g)V(a,g-8,11,8);ag(a+4,g-4,2);s({a+8,g-6,a+8,g-2})end
function P.watch(a,g)ag(a+5,g-5,5);s({a+5,g-8,a+5,g-5,a+7,g-4})end
function P.cup(a,g)V(a+1,g-5,6,5);s({a+7,g-4,a+9,g-4,a+9,g-1,a+7,g-1});s({a+3,g-7,a+4,g-10})end
function P.radiator(a,g)for i=0,3 do s({a+i*3,g,a+i*3,g-9,a+i*3+1,g-9,a+i*3+1,g})end;s({a,g-8,a+10,g-8});s({a,g-2,a+10,g-2})end
function P.tool(a,g)I(a,g-10,9,4);I(a+3,g-6,2,6)end
function P.roll(a,g)ag(a+3,g-4,4);s({a+3,g-8,a+10,g-8,a+10,g,a+3,g})end
function P.crate(a,g)V(a,g-9,10,9);s({a,g-9,a+10,g});s({a,g,a+10,g-9})end
function P.can(a,g)for i=0,1 do V(a+i*6,g-8,5,8);I(a+i*6,g-6,5,3)end end
function P.battery(a,g)V(a,g-7,10,7);I(a+1,g-9,3,2);I(a+7,g-9,3,2);s({a,g-4,a+10,g-4})end
function P.wheel(a,g)ag(a+5,g-5,5);a1(a+5,g-5,1)end
local function bS(a,o,g,aA,w,dd)local bT=14
w=B(w or 9,Q((o-6)/bT))local h=a+o-w*bT
for i=0,w-1 do if(i+(dd or 1))%4~=0 then P[aA](h+i*bT,g-1)end end
s({h-2,g,a+o-2,g});s({h-2,g+1,a+o-2,g+1})
end
local aV={}aV[1]={function(a,o,q,c)s({a+6,c-28,a+10,q,a+18,q,a+22,c-28,a+6,c-28});V(a+4,c-14,20,14);ah(a+5,c-13,18,12,4)s({a+8,c-14,a+11,c-21,a+13,c-16,a+16,c-23,a+20,c-14})local p=a+B(o-18,44);I(p-2,c-14,16,3);I(p+2,c-11,7,5);I(p-1,c-6,13,6);am(p-10,c)
end,function(a,o,q,c)local v=B(o-18,40)V(a+3,c-34,v,34);for i=1,Q(v/5)-1 do s({a+3+i*5,c-32,a+3+i*5,c-13})end
I(a+1,c-35,v+4,3);I(a+1,c-14,v+4,4);cs(a+4,c-24,v-2,10,2);am(a+v+11,c-1,true)end,function(a,o,q,c)local v=B(o-14,44)
I(a+2,c-16,v,3);s({a+5,c-13,a+5,c,a+8,c-13});s({a+v-2,c-13,a+v-2,c,a+v-5,c-13})V(a-1+6,c-21,v-2,4);s({a+22,c-21,a+32,c-33,a+37,c-30,a+28,c-21,a+26,c-23});am(a+v+7,c)end,function(a,o,q,c)s({a+2,c,a+2,c-22,a+6,c-29,a+15,c-32,a+24,c-29,a+28,c-22,a+28,c,a+2,c});s({a+9,c-6,a+9,c-15,a+15,c-19,a+21,c-15,a+21,c-6,a+9,c-6});cs(a+10,c-14,10,7,2)
s({a+13,c-32,a+13,q});s({a+17,c-32,a+17,q})if o>56 then local p=a+o-20;s({p,c,p-2,c-8,p,c-17,p+14,c-17,p+16,c-8,p+14,c,p,c});s({p-1,c-5,p+15,c-5});s({p-1,c-12,p+15,c-12})end
am(a+35,c)end,function(a,o,q,c)local v=B(o-6,54)I(a+3,c-15,v,3);s({a+6,c-12,a+6,c});s({a+v,c-12,a+v,c})
for i=0,2 do ag(a+22+i*5,c-20,4)end
s({a+v-6,c-15,a+v-6,c-28,a+v-14,c-32,a+v-18,c-26,a+v-11,c-26,a+v-14,c-32});am(a+12,c-1,true)end,}aV[2]=function(a,o,q,c,v)local p=a+B(o-12,46)I(a+2,q+5,o-6,2);ag(a+14,q+6,6);ag(a+14,c-20,6)s({a+8,q+6,a+8,c-20});s({a+20,q+6,a+20,c-20})
I(a+5,c-13,40,4);I(a+7,c-9,5,9);I(a+37,c-9,5,9)V(a+8,c-26,13,13)if v==2 then for i=0,4 do s({a+24+i*4,c-13,a+24+i*4,c-25})end;s({a+22,c-25,a+42,c-25})elseif v==3 then ag(a+32,c-15,8);for i=0,5 do local h=i*1.05;s({a+32+8*math.cos(h),c-15+8*math.sin(h),a+32+10*math.cos(h+0.3),c-15+10*math.sin(h+0.3)})end
elseif v==4 then s({a+24,c-13,a+24,c-25,a+28,c-30,a+38,c-30,a+42,c-25,a+42,c-13});ag(a+33,c-21,3);s({a+33,c-30,a+33,c-36,a+37,c-36})else I(a+21,c-21,12,2);V(a+33,c-24,8,11)end
if o>58 then am(a+o-9,c)end
end
aV[3]=function(a,o,q,c,v)
local l=a+10
I(l-3,c-38,6,34);I(l-7,c-4,26,4);V(l+3,c-37,15,10);I(l+9,c-27,3,7);I(l+2,c-15,18,3);ag(l+22,c-32,4)if v==2 then ah(l+4,c-36,13,8,2)elseif v==4 then ag(l+11,c-18,5)else I(l+7,c-19,8,4)end
if o>50 then am(l+32,c-1,true)end
if o>70 then V(a+o-14,c-22,12,22);s({a+o-14,c-15,a+o-2,c-15});s({a+o-14,c-8,a+o-2,c-8})end
end
aV[4]=function(a,o,q,c,v,aA)I(a+2,c-14,o-5,2);I(a+2,c-7,o-5,2)for i=0,Q((o-8)/9)-1 do ag(a+7+i*9,c-9,2)end
s({a+6,c-5,a+6,c});s({a+o-8,c-5,a+o-8,c})
for i=0,Q((o-26)/17)do P[aA](a+4+i*17,c-15)end
local p=a+o-12
V(p-4,q+6,12,8);s({p+2,q+14,p+2,q+22,p-5,c-26,p-8,c-22,p-5,c-26,p-1,c-23})end
local bl={}bl[1]=function(a,o,q,c,aA)local v=B(o-6,46)am(a+v-8,c-10);V(a+7,c-23,9,3);s({a+12,c-20,a+12,c-17})
I(a+3,c-17,v,2);ah(a+4,c-14,v-2,14,5);V(a+4,c-15,v-2,15)end
bl[2]=function(a,o,q,c,aA)local v=B(o-5,62)am(a+v-5,c-10);V(a+v-22,c-25,10,8);s({a+v-22,c-25,a+v-19,c-29,a+v-12,c-29,a+v-12,c-25})V(a+3,c-17,v,17);s({a+3,c-4,a+3+v,c-4})
for i=0,Q((v-6)/15)-1 do P[aA](a+7+i*15,c-5)end
end
bl[3]=function(a,o,q,c,aA)local v=o-22
for A=0,1 do for i=0,Q(v/14)-1 do P[aA](a+5+i*14,c-4-A*15)end;s({a+3,c-3-A*15,a+3+v,c-3-A*15})end
s({a+2,c,a+2,c-32,a+4+v,c-32,a+4+v,c})am(a+o-7,c);s({a+o-17,c-11,a+o-15,c-4,a+o-11,c-4,a+o-10,c-11,a+o-17,c-11})
end
local aD={}function aD.store(a,o,q,c,j)for A=0,2 do for i=0,Q((o-6)/13)-1 do if(i*2+A+j)%5~=0 and not(A==2 and i%2==1)then V(a+3+i*13,c-12-A*13,12,12);s({a+3+i*13,c-7-A*13,a+15+i*13,c-7-A*13})end end end
end
aD.office=au.DRAW.office
function aD.canteen(a,o,q,c,j)
for i=0,o>60 and 1 or 0 do local p=a+6+i*34;am(p,c-1,true);I(p+9,c-13,14,2);s({p+16,c-11,p+16,c});P.cup(p+11,c-14)end
s({a+o-12,c-20,a+o-3,c-20});di(a+Q(o/2)-8,q+6,16,14)end
function aD.fix(a,o,q,c,j)au.DRAW.work(a,o,q,c,j);if o>58 then am(a+o-7,c)end
end
function aD.power(a,o,q,c,j)local l=a+18
ag(l,c-18,15);ag(l,c-18,12);a1(l,c-18,2)for i=0,2 do local h=i*1.05;s({l-12*math.cos(h),c-18-12*math.sin(h),l+12*math.cos(h),c-18+12*math.sin(h)})end
s({l,c-18,a+o-22,c-16});V(a+o-24,c-23,20,14);I(a+o-26,c-9,24,9);s({a+o-8,c-23,a+o-8,q});s({a+o-12,c-23,a+o-12,q})
end
function aD.lab(a,o,q,c,j)for i=0,o>62 and 1 or 0 do local p=a+4+i*36;s({p+12,c,p+17,c-14,p+22,c});s({p+8,c-12,p+24,c-32,p+28,c-28,p+12,c-8,p+8,c-12});s({p+14,c-16,p+22,c-26,p+23,c-21});am(p+3,c)end
end
function aD.dock(a,o,q,c,j)V(a+o-34,c-40,32,40);ah(a+o-33,c-39,30,13,4)
P.crate(a+o-29,c-1);P.crate(a+o-17,c-1);P.crate(a+o-23,c-11);am(a+o-44,c)if o>62 then P.crate(a+4,c-1);P.crate(a+4,c-11)end
end
function aD.show(a,o,q,c,j)V(a+3,q+8,o-8,c-q-16);s({a+8,q+30,a+22,q+12});s({a+13,q+32,a+27,q+14})
P.coat(a+14,c-12);a1(a+19,c-25,2);s({a+19,c-12,a+19,c-9});P.chair(a+o-26,c-9);s({a+3,c-9,a+o-5,c-9})s({a+o-12,q+8,a+o-12,q+14,a+o-16,q+18,a+o-8,q+18,a+o-12,q+14})end
aD.empty=au.DRAW.empty
local Z,cK=404,88
local aJ
local function ck(f)
local r=k.rooms(f)local av=0
for D,Y in ipairs(r)do av=y(av,#Y)end
local W=B(90,Q(336/av))local ab=B(76,Q((Z-cK-54)/#r))return r,av,W,ab,240-Q(av*W/2)end
local function a7(f,a,o,g,c7)if c7 then
local w=y(1,_(o/45))
local j=o/w
local as=a+o-20
I(as,g-60,11,60);I(as-2,g-62,15,3)if f.cond>0 and not f.conserved then for i=0,2 do ag(as+10+i*9,g-66-i*5,4+i)end end
bN({as-2,g-62,as+13,g-62,as+13,g,as-2,g})for i=0,w-1 do
local h=a+i*j
s({h,g,h,g-22,h+j,g,h,g});for p=1,3 do s({h+3,g-3-p*4,h+j*(1-(3+p*4)/22)-3,g-3-p*4})end
s({h+1,g-22,h+1,g});bN({h,g,h,g-22,h+j,g})end
I(a-4,g-2,o+8,4)else
local v=B(o+6,150)local h=a+Q((o-v)/2)V(h,g-30,v,20);V(h+2,g-28,v-4,16);s({h+10,g-10,h+10,g-4});s({h+v-10,g-10,h+v-10,g-4})I(a-5,g-4,o+10,5);s({a-2,g-7,a+o+2,g-7})
end
end
local function cQ(f)local r,av,W,ab,aw=ck(f)local aZ=U.retail(f)aG.begin(0,84,479,424,1,0,0,Z)aG.at(0,0)for h=#r,1,-1 do
local ax=Z-(h-1)*ab
local ak=ax-ab
for l,n in ipairs(r[h])do
local a,i,w=aw+(l-1)*W,aC(n)local j=f.id*3+h*5+l*3
local aQ,o,q,c=a+5,W-9,ak+4,ax-5
if f.cond<5 then local p=a+8+j*7%(W-24);s({p,ak+4,p+5,ak+12,p+1,ak+18,p+7,ak+27})end
if aU[i]then
local aA=cF[f.prof or 1][aU[i]]if w==1 then aV[1][f.prof or 1](aQ,o,q,c)elseif w==4 then aV[4](aQ,o,q,c,f.prof,aA)else aV[w](aQ,o,q,c,f.prof)end
if ab>60 then bS(aQ+o-(w==4 and 30 or 44),w==4 and 14 or 44,q+18,aA,w==4 and 0 or 3,0)end
elseif af[i]then
bl[w](aQ,o,q,c,af[i][3])if w<3 then if ab>58 then bS(aQ,o,q+14,af[i][3],9,j);end;bS(aQ,o,q+(ab>58 and 29 or 14),af[i][3],9,j+2)end
else aD[i](aQ,o,q,c,j)end
if not aZ then s({a+4,ax-4,a+W-4,ax-4})else local e={};for p=0,Q((W-8)/8)do local G=a+4+p*8;for D,dn in ipairs({G,ax-4,G,ax-1,G,ax-4})do e[#e+1]=dn end end;s(e)end
I(a-(l==1 and 2 or 1),ak,l==1 and 5 or 3,ab)if l==#r[h]then I(a+W-2,ak,5,ab)end
I(a-2,ax-1,W+5,3)if h==#r or l>#r[h+1]then I(a-2,ak-1,W+5,4)end
bN({a,ak,a+W,ak,a+W,ax,a,ax})end
local bf=r[h+1]and#r[h+1]or 0
if h<#r and#r[h]>bf then local e,v=aw+bf*W+4,aw+#r[h]*W;s({e,ak-9,v,ak-9,v,ak-2});s({e,ak-5,v,ak-5})end
end
a7(f,aw,#r[#r]*W,Z-#r*ab,not aZ)if f.b then
local w=f.b.fl
local a=aw+#(r[w]or{})*W+6
local g=Z-(w-1)*ab
if a+46<478 then s({a,g,a,g-56});s({a+40,g,a+40,g-56});for i=1,3 do s({a-3,g-i*17,a+43,g-i*17})end;s({a,g,a+40,g-17,a,g-34,a+40,g-51});I(a+8,g-22,16,4)end
end
s({14,Z,14,Z-62,24,Z-66,24,Z-62})aG.tree(466,0,52)if aw>70 then if aZ then aG.tree(44,0,46,true)else local c=Z;a1(28,c-4,4);a1(58,c-4,4);V(38,c-26,28,18);ah(39,c-25,26,16,6);s({20,c-5,20,c-14,25,c-22,37,c-22,37,c-5,20,c-5})end end
s({0,Z+1,479,Z+1});s({0,Z+2,479,Z+2})aG.hatch(0,Z+4,479,Z+4,470,Z+18,-9,Z+18,9)return aG.tidy(16)end
local function bp(f)local q={f.id,f.cond<5 and 1 or 0,f.conserved and 1 or 0,b.year,f.b and f.b.fl or 0}for D,Y in ipairs(k.rooms(f))do q[#q+1]=table.concat(Y,',')end
return table.concat(q,';')end
function k.open(f)k.h=nil;for w,n in ipairs(U.firms)do if n==f then U.selIdx=w end end;b.err=nil;b.screen='plant'end
local function cr()local f=U.firms[U.selIdx];return k.has(f)and f or nil end
local function bR()local f=cr()
if not f then b.screen='business';return end
local r,av,W,ab,aw=ck(f)if k.h~=f.id then k.h,k.f,k.c,k.add=f.id,1,1,nil end
k.f=ai(k.f,1,#r);k.c=ai(k.c,1,#r[k.f])local aZ=U.retail(f)b.header(f.name,x.title(x.Cities()[f.cid])..d('qQ—âU ')..k.total(f)..d('  ')..k.limit(f)..d('qR√ƒ’@UV')..f.cond..'/10')
local i=bp(f)if not aJ or aJ.k~=i then aJ={k=i,out=cQ(f)}end
local c6=b.oy
b.oy=0
aG.show(aJ.out)if aZ then b.bold(aw+Q(#r[#r]*W/2)-73,Z-#r*ab-29,f.fmt==9 and d('–£˘–òˆ–ï–†–ú–ê–ì')or d('–ú–ê–ì–êˇ–ò˘'),146,15,true)end
for h,Y in ipairs(r)do for l in ipairs(Y)do
local a,g=aw+(l-1)*W,Z-h*ab
if not k.add and h==k.f and l==k.c then for p=3,5 do b.box(a+p,g+p,W-2*p,ab-2*p)end end
b.hit(a,g,W,ab,function()k.f,k.c,k.add=h,l,nil end,'section '..h..':'..l)end end
if f.cond>0 then for h=1,#r+1 do if k.canAdd(f,h)then
local w=r[h]and#r[h]or 0
local a,g=aw+w*W+(h==1 and 8 or Q(W/2)-18),Z-h*ab+Q(ab/2)-18
if h==#r+1 then a,g=aw-46>4 and aw-46 or 6,y(88,Z-#r*ab-38)elseif h==1 then a=B(438,a)end
c8(a,g,function()k.add=h end)end end end
b.oy=c6
local g=412
local j=k.stats(f)local X,c=aC(r[k.f][k.c])
if k.add and k.canAdd(f,k.add)then
local aj=k.job(f,k.add)b.bold(16,g,k.add==#r+1 and d('˘ —ç')or k.add==1 and d('¿+NEMB√ÿ')or d('¿+NEM^ﬂ&V')..k.add,448,21)b.wrap(d('tNEQﬁ≈LJA”√ﬁG–ßH &dOWroWY[pY„.'),g+28,444,21,2)
b.btn(8,g+80,464,54,d('ÓIFBEozqRYX ')..b.dollars(aH.usual(f.cid,aj)),function()aH.tender(aj)end)else
b.bold(16,g,k.name(f,X)..(#r>1 and d(' ¬∑ —ç ')..k.f or''),448,21)local bV
if k.works(X)then
local p,E=k.gears(f)[c],U.FORMATS[f.fmt]bV=k.gearName(f,c)..d('. –ú: ')..y(1,a9(E[5]*p[1]))..d(', w ').._(E[5]*E[6]*p[2])..d('  ı.')..(af[X]and(x.Cities()[f.cid].class or 1)<af[X][7]and d(' ÒE»WPCX‘.')or'')
else bV=aS[X]and b.upper(J(aS[X][4]))..'.'or d('ÒBeLﬂ‘G–†oWH ÕudO.')end
b.wrap(bV,g+28,444,21,2)local cw=k.works(X)b.btn(8,g+80,cw and 228 or 464,54,X=='empty'and d('–ßH ÕudO?')or d('‰=‡U'),function()k.mode='room';b.screen='plant_pick'end)
if cw then b.btn(244,g+80,228,54,d('˙√ƒ’@U'),function()k.mode='gear';b.screen='plant_pick'end)end
end
if f.b then
local cv=f.b.st or f.b.cw and f.b.cw.n<1
b.text(16,g+146,cv and d('˜EMBHÀ.')or d('˜EÀhG˙◊XuDf*s')..f.b.w..(f.b.ct and f.b.ct.r>0 and d('W—â¡p~Œ ')..b.dollars(f.b.ct.r)or'')..'.',448,18)
if cv then b.btn(268,g+138,204,42,d('˘ ı'),function()aH.tender(k.job(f,f.b.fl))end)end
else b.text(16,g+146,d('ˆS»NK”√ﬁ ')..j.slots..d(',^MÁ ¯eV$')..j.val..'.',448,18)end
local c4=(f.hasManager and({2,3,12})[f.mgrTier]or 1)+j.order
b.wrap(j.teams>c4 and d('˙TDVfŒsPOh rF ƒ≈G˘ejIı—âLJÏHI.')or aZ and d('Ù∆‹Õ›[ıd*“W‡RÍ=YÛ.')or d('Ù∆LÕJQU€ı ¯e,RÍ=YÛÃEdP¡»e“.'),g+172,444,20,2)
b.btn(8,g+218,228,52,d('‰ ◊ÿ'),function()if b.Trip then b.Trip.owner(f)end end)if aZ then b.btn(244,g+218,228,52,d('˝  ı'),function()b.open('business',1)end)else b.btn(244,g+218,228,52,d('ˇ '),function()cN.showFirm(f)end)end
b.bottom(function()b.open('business',1)end)end
local function a4()local f=cr()if not f then b.screen='business';return end
local Y=k.rooms(f)[k.f]local n=Y and Y[k.c]if not n then b.screen='plant';return end
local X,c=aC(n)local cc=b.go('plant')if k.mode=='gear'and k.works(X)then
b.header(d('˙√ƒ’@U'),k.name(f,X))local g=78
for w,p in ipairs(k.gears(f))do
local c2=b.year<p[7]b.card(8,g,464,116)b.bold(18,g+8,k.gearName(f,w),440,20)local K=_((p[2]-1)*100)local q={}if K~=0 then q[#q+1]=d(' ')..(K>0 and'+'or'')..K..'%'end
if p[1]<1 then q[#q+1]=d('ıÕA]Ve“')end
if p[3]>0 then q[#q+1]=d('¯ +$')..p[3]end
if p[4]>1 then q[#q+1]=d(' +').._((p[4]-1)*100)..'%'end
if p[5]>1 and#q<3 then q[#q+1]=d('TdNr')end
b.wrap(#q>0 and b.upper(table.concat(q,', '))..'.'or d('˛¡“]L›HG–õ€Fh«‡.'),g+34,440,18,2)if w==c then b.text(18,g+84,d('˜HÀBy'),440,18)elseif c2 then b.text(18,g+84,d('tÀhA ')..p[7]..d(' '),440,18)
else b.btn(264,g+70,200,42,d('˝ ¬∑ ')..b.dollars(k.gearCost(f,w)),function()if k.setGear(f,k.f,k.c,w)then b.screen='plant'end end)end
g=g+124
end
b.wrap(d('˜&ER√ƒ’@UL¡^ XG¿~L MK~,QHLÏ“*M.'),g+4,444,21,2)
b.bottom(cc);return
end
b.header(d('–ßH ÕudO?'),d('MLÏ“¡s')..b.dollars(aX(f)))local aa={}if U.retail(f)then for D,E in ipairs(bj)do aa[#aa+1]={E[1],E[8]and b.year<E[8]and d(' ')..E[8]..d(' ')or(x.Cities()[f.cid].class or 1)<E[7]and d(' ')or E[5]>0 and d('’EË^ $')..E[5]or d('P MKe')}end
else for D,i in ipairs({'a','b','c'})do aa[#aa+1]={i,d('¯')}end end
for D,i in ipairs(U.retail(f)and cG or cD)do aa[#aa+1]={i,J(aS[i][3])}end
for A,E in ipairs(aa)do
local a,g=8+(A-1)%2*234,76+Q((A-1)/2)*67
b.card(a,g,230,61,function()if E[1]==X or k.setRoom(f,k.f,k.c,E[1])then b.screen='plant'end end)
b.bold(a+10,g+7,k.name(f,E[1]),212,18)b.text(a+10,g+34,(E[1]==X and d('')or b.dollars(k.roomCost(f,E[1])))..' ¬∑ '..E[2],212,16)end
b.bottom(cc)end
L.reg('plant',{reset=function()aJ=nil;k.h=nil end,week_end=bZ,extra=function()
local K={}for D,f in ipairs(U.firms)do if f.r then K[f.id]={r=f.r,b=f.b,x=f.ext,d=f.deal}end end
return{f=K}end,setExtra=function(a)for D,f in ipairs(U.firms)do local h=a.f and a.f[f.id];if h then f.r,f.b,f.ext,f.deal=h.r,h.b,h.x,h.d;k.sync(f)end end
end,
screens={plant=bR,plant_pick=a4},})
end
do
local b=L.V
local F,ar,bm,cO=b.Scene,b.Jobs,b.Transit,b.Week
if not(F and ar and bm)then return end
local Q,B,y,_,ai=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local d=b.L
local x,bi,a_,S=b.World,b.Civic,b.Know,b.Hero
local H=F.dice
local function J(G)return d(G[1],G[2])end
local function M()return b.elapsed or 0 end
local t={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=t
function t.away()local l=t.cur;return l~=nil and x.S(b.hero)==l.c end
function t.hotel(z)local l=t.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and z==b.Runs.cur.to then return true end;return l~=nil and z~=nil and z==l.c and M()<=l.e+1 end
local function al()local l=t.cur;return l and y(0,l.e-M())or 0 end
local aP={work={{'=KƒSp]'},{'–¢CMıÚÛ ¯,LDe…XWYHœjËAÕ &YVÎÛ.'},5},
study={{' '},{'–£„Ú]KWYABHX]LAÏ¯B&‹Oÿ.'},8},fair={{'= ◊ÿ'},{'¿*∆,RNL ıÍB MHM·G‰’QMZF H@LÈirF….'},4},
audit={{'›PY'},{'ˆ &iUd€ÔÏ¯«B‘hBÏ¯·GÙPou ÷‘.'},5},aid={{'=Qi—â'},{'–¢DV@&O ƒ:d*∆»TS,AI‡»X.'},6},
}t.KIND=aP
local cL={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local bv={{{'ÙIF…B&TQA÷ÿ'},4,22,3,4,{craft=2},{'˙=KO*R◊~u J⁄G˜&TQ¡dNr.'},{stress=6},{'–õUKOzR◊XuBGˆ‡EBIJA ¯‘.'},'work'},
{{'–ßB»N∆·»NI·'},2,6,2,5,'pal',{'˝ rFB&MŸA”MZJ HW‡SDOA…Po.'},{mood=4},{'Ò]+JR œG–¢ËQzT.'},'work'},
{{'˙◊Fh^ÚŸıBe'},6,34,3,0,{stress=8},{'˘ıp]…N⁄GÓ^JWVPOhC.'},nil,nil,'work'},{{'˜B ~∆LeE'},2,10,4,4,{fame=2,mood=6},{'˙BR≈,›¡,^ÕLBMZs˚˛~oÌ'},{stress=10,p=-1},{'¿IRMZhRG˙ﬂHj=JAV+Be.'},'work'},
{{'ˇFA¡WHÃ]'},5,14,2,0,{craft=2},{'–¢OIÏﬁ~u,K*“CJ^»O.'},nil,nil,'study'},{{'ˆPA…&*Tpz'},4,12,2,4,{craft=2},{'˘=ÁUÔBH~DV&GˇH ’^~u “.'},{energy=-4},{'ÓjŸJ^R~zUG–ëJoMjœ~Ay ÔH.'},'study'},
{{'ˇ[FAE›—ÑÂƒ'},1,6,3,4,{fame=1,mood=6},{'¿E—ÑÂQi„LBMZs˚ˆﬂHL ÂF o€Ì'},{stress=6},{'˙Od^BIU¯VOrGˆVVJ^KTH.'},'study'},
{{'tiBfQCo'},3,8,2,5,'pal',{'ÓR—äJL^Y⁄¯B·QJ.'},{mood=4},{'–¢P«QU€OA]¡.'},'study'},
{{'˙√÷AC*∆'},4,18,2,0,{mood=8},{'ÓAÕJ»ŸWYHI…NÀ MHÿ,L MHÿWYHI‹«¡jÔ~.'},nil,nil,'fair'},
{{'ˆ◊FjB]SBe['},5,20,3,5,{fame=2},{'˝RfjBe[ HG˝H-H ÿKËRI¯LB.'},{stress=5},{'t’JK]G˜EJWVÕuC].'},'fair'},
{{'Ù[F MH≈'},2,8,2,5,'pal',{'˙Ÿ MHÿAAPŸJB r^R√Eo.'},{mood=-2},{'˝HM·LIJKOG˜¡dÁƒ∆.'},'fair'},
{{'tirFÚÿjBf'},2,8,4,6,{craft=3},{'–ß‘BXAOE ET^»ŸGˆ @÷X.'},{p=-2,stress=8},{'ˆyQEJ ÷G˙eAJ],A]¡.'},'fair'},
{{'tFA^~∆'},5,16,2,4,{craft=2},{'˙ÍL H V ÿJ “F”.'},{stress=6},{'¿*WﬁU,D‡SGˇH oP Q’.'},'audit'},
{{'¿PÂﬁ&F»≈^B~Õ'},4,22,2,0,{mood=2},{'td€ÔKN,^B~ÕBHBELR=jÍ¡=ÏM.'},nil,nil,'audit'},
{{'ÙS]+FÁ~’—âM'},2,6,3,5,'pal',{'˙ [ﬂHSAE…OVS[.'},{stress=4},{'˙ ‘G–òJRej∆.'},'audit'},{{'¿+FÏPLDVZOŒ'},1,2,-4,0,'bribe',{'˝P ¡≈,^KVËX.'},nil,nil,'audit'},
{{'¿+FAıRPf'},6,28,3,0,{fame=3,craft=2},{'tfUp¡BHEG¿EHQS]+F.'},nil,nil,'aid'},{{'˙—äFK*UK]œ'},5,22,3,2,{trust=3,mood=6},{'ˇ~÷J ¯·W¡’L…N∆BX].'},{health=-4},{'˛E”XG˙ITAyAJQ ƒ≈d*∆.'},'aid'},
{{'‰Œ»N∆BN¡'},3,12,2,5,'pal',{'–ßPÊKeRUQIJjËAy.'},{mood=2},{'˙UL &A¡jJG˘V@&XdH.'},'aid'},
{{'tFQ…ÃE'},2,6,0,0,{stress=-12,mood=8},{'ÓpÍJu ET^H*Y,^Y*Y ‘oXu.'},nil,nil},{{'˙œ≈LÃN¯wiq $4'},1,2,0,0,'gift',{'¿E[¯ IpAyGˆÿj«S “.'},nil,nil},
}t.ACT=bv
local b8={{''},{' ¯'},{''},{'¯'},{'~√IM'}}local function bF(h,v)local dj,ax=x.xy(x.Cities()[h].cells[1]);local dk,dl=x.xy(x.Cities()[v].cells[1])
return y(1,math.abs(dj-dk)+math.abs(ax-dl))end
local function bL(h,v)local aE
for D,bq in ipairs(bm.listTickets(h,v))do if bq.hours>0 and bq.seats>=0 and(not aE or bq.hours<aE)then aE=bq.hours end end
return ai(aE or _(bF(h,v)*0.6),2,30)
end
t.hours=bL
function t.place(ap,X)local c_=x.Cities()[ap]local aa={}for z,q in ipairs(x.Cities())do
if z~=ap and not q.ghost and q.country==c_.country then
local C=X=='work'and(q.now or 0)>0 or X=='study'and q.services and q.services[2]and q.services[2].open>0
or X=='fair'and q.class>=2 or X=='audit'or X=='aid'if C then aa[#aa+1]={z,bF(ap,z)-q.class*(X=='fair'and 14 or 3)+H(16)}end
end
end
if#aa==0 then return nil end
table.sort(aa,function(h,v)return h[2]<v[2]end)return aa[H(B(3,#aa))][1]
end
local function c5()local A,e=ar.current,b.person
if not A or t.cur or M()<t.next or(A.weeksWorked or 0)<3 or(e.illness or 0)>0 or x.S(b.hero)~=A.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(A.tier or 1)<2 and H(4)>1 then return false end
local bM=cL[ar.role(A.roleId)[2]]if not bM then return false end
local i=bM[H(#bM)]local z=t.place(A.cid,i)if not z then return false end
t.next=M()+75+H(60)return F.push('trip_offer',{c=z,k=i,m=y(2,_(A.weeklyPay*0.06)),n=aP[i][3]+H(3)})
end
local function bn(z,X,aK,cT,bI)local ap=x.S(b.hero)local as=bL(ap,z)t.cur={c=z,h=ap,k=X,s=M(),e=M()+aK+Q(as/20),p=0,n=5+Q(aK/2),d=-1,u={},f=bI,m=cT}local A=ar.current
if A and not bI then A.leaveUntil=t.cur.e+4 end
t.quiet=true
local C=bm.ride(as,'ride',x.Cities()[z].cells[1])t.quiet=nil
if not C then t.cur=nil;return false end
t.cur.e=M()+aK
if A and not bI then A.leaveUntil=t.cur.e+4 end
b.Items.syncHousing()b.log(d('˝€ÍEM'),x.title(x.Cities()[z])..', '..J(aP[X][1])..d(', : ')..aK..'.')
return true
end
t.go=bn
function t.shift()local l,A,e=t.cur,ar.current,b.person
if not l or M()>l.e then return 0 end
if A and not l.f then A.lastShiftDay=M();A.shiftsDone=(A.shiftsDone or 0)+1 end
if l.d~=M()then l.p=l.p+1;e.energy=y(0,e.energy-14)end
e.cash=e.cash+(l.m or 0)return 1
end
function t.act(T)local l,h,e=t.cur,bv[T],b.person
if not l or not t.away()or l.u[T]then return false end
if M()>l.e then b.err=d('˜E “,QIwi.');return false end
if e.energy<h[3]+4 then b.err=d('˘V@&OdENG¿PTo.');return false end
if h[6]=='gift'and e.cash<4 then b.err=d('˘ $4.');return false end
if not cO.spend(h[2]*60)then return false end
return L.tx(function()l.u[T]=1
e.energy=y(0,e.energy-h[3])local C=h[5]==0 or H(12)<=(e.stats[h[5]]or 5)+2
local bc,bU,aW=C and h[6]or h[8],C and h[7]or h[9],C and h[4]or 0
local j=J(bU)local cS=ar.current and ar.current.craftId or 11
if bc=='pal'then
local w=bi.mayor({originId=l.c*31+T*7+M()})a_.addContact(w,J(b8[H(#b8)]),l.c,14)j=j..d(' ˘Û =Ys')..w..'.'elseif bc=='bribe'then
local w=8+H(10);e.cash=e.cash+w;e.mood=y(0,(e.mood or 60)-8);j=j..' +$'..w..'.'if H(100)<=25 and b.EduLaw then b.EduLaw.openCase(l.c,d('ˆMÈ›P'),90,14,3);j=j..d(' ˆyAÕJ.')end
elseif bc=='gift'then e.cash=e.cash-4;l.g=1
elseif bc then
local n={}for i,G in pairs(bc)do if i=='p'then aW=G elseif i=='craft'then n.craft={cS,G}else n[i]=G end end
j=j..' '..F.fx(e,n,{})end
if aW~=0 then l.p=y(0,l.p+aW);if aW>0 then l.d=M()end end
t.msg=j..(aW~=0 and d(' ˛: ')..(aW>0 and'+'or'')..aW..'.'or'')
return true
end)end
function t.grade()local l=t.cur;local p=l.p/l.n;return p<0.6 and 1 or p<1 and 2 or p<1.5 and 3 or 4 end
local function cX()local l,A,e=t.cur,ar.current,b.person
local c=t.grade()t.cur,t.msg=nil,nil
t.count=t.count+1
local j=''
if l.g then
for D,i in ipairs(a_.contacts)do if i.cid==l.h then i.trust=ai((i.trust or 20)+3,0,100)end end
if b.Family and b.Family.p then b.Family.p.love=B(100,(b.Family.p.love or 50)+6)end
e.mood=ai((e.mood or 60)+4,0,100)j=d(' ÒN¯RI’@Ju.')
end
if l.f then
for D,f in ipairs(b.Biz.firms)do if f.id==l.f then
local ad=({1,1.12,1.25,1.4})[c]if ad>1 then f.deal={m=ad,w=8};j=j..d(' ˇ:  +').._((ad-1)*100)..d('%^ADf*.')end
end end
elseif A then
local bP=_(A.weeklyPay*({0,0.1,0.25,0.45})[c])if bP>0 then e.cash=e.cash+bP;j=j..d(' ¿ $')..bP..'.'end
local bW=({0,1,3,6})[c]+(l.k=='study'and c>1 and 3 or 0)if bW>0 then S.gainCraft(e,A.craftId or 3,bW);j=j..' '..S.craftName(A.craftId or 3)..' +'..bW..'.'end
if c==4 or c==3 and l.k=='study'then
e.hasRec=true
if(A.raises or 0)<6 then A.basePay=(A.basePay or A.weeklyPay)+(c==4 and 3 or 2);A.raises=(A.raises or 0)+1;A.weeklyPay=ar.effectivePay(e,A.basePay,A.craftId or 3);j=j..d(' –ñX@VoP $')..A.weeklyPay..d('  ı.')end
elseif c==1 then e.stress=B(100,(e.stress or 0)+10);t.next=M()+90 end
A.leaveUntil=0
end
b.log(d('˝€ÍEM'),({d('ˆPŸJuDB….'),d('˜—äÊÍJWMA.'),d('˛XBÕ~T.'),d('˜—äÊÍJdzN—â.')})[c])
F.push('trip_end',{c=l.c,g=c,m=j})end
function t.back()local l=t.cur
if not l then return false end
return L.tx(function()local z=x.S(b.hero)t.quiet=true
local C=z==l.h or bm.ride(bL(z or l.c,l.h),'ride',x.Cities()[l.h].cells[1])t.quiet=nil
if not C then return true end
cX();b.Items.syncHousing()b.screen=F.q[1]and'scene'or'place'return true
end)end
function t.owner(f)local ap,e=x.S(b.hero),b.person
if t.cur then b.err=d('ÓjËAQÊ.');return false end
if not ap or ap~=f.cid then b.err=d('˙I¯ z^B~ÕK~:QÊV[.');return false end
if f.deal then b.err=d('ˇMB›X ◊≈ —â¡« e.');return false end
local z=t.place(ap,'fair')if not z then b.err=d('Ó◊]QJNDO:DeÃEQ√*“AA“BI⁄.');return false end
local aR=14+_(bF(ap,z)*1.2)+4*aP.fair[3]
b.confirm(d('tÊ÷ H@^ ◊ÿ?'),x.title(x.Cities()[z])..d(', : ')..aP.fair[3]..d('G–ëO,BeLÃNU¯s')..b.dollars(aR)..d('G–ßj[⁄B—äÊÍoWod*VZM^ADf*.'),function()
if e.cash+y(0,f.cash)<aR then b.err=d('˘ ')..b.dollars(aR)..'.';return end
ar.guardLeaveTown(x.Cities()[z].cells[1],function()L.tx(function()b.Biz.payFrom(f,aR);if bn(z,'fair',aP.fair[3],0,f.id)then b.screen='mission'end;return true end)end)
end,d('–ï'))end
F.add({trip_offer={must=true,t={'˝€ÍEM'},x={'ˆy @ıAÏHƒG˚˜IouGÒE {c}G–ëOLÃNU¯p^B¡,BH∆VMKeWY=&w€Q’¡Ì'},
o=function(D,h)local i=aP[h.k]return{{{'–ï—Ö–∞—Ç—å '..J(i[1])..' ¬∑ –¥–Ω–µ–π '..h.n..', –ø–æ $'..h.m,'Go '..(i[1][2]or'')..' ¬∑ '..h.n..' days, $'..h.m..' each'},function()t.no=0;if not bn(h.c,h.k,h.n,h.m)then return false end;if b.person.alive then b.screen='scene'end;return J(i[2])end,{'Ó^»NG˛~ AA~V˚–úÂHÌ'}},
{{'¿EŒBH∆Q√*“'},function(e)if H(12)<=(e.stats[5]or 5)+1 then h.m=h.m+y(1,_(h.m*0.6))else e.stress=B(100,(e.stress or 0)+4)end
if not bn(h.c,h.k,h.n,h.m)then return false end;if e.alive then b.screen='scene'end;return d('˜: $')..h.m..'. '..J(i[2])end,{'tHS@JuLQJ.'}},
{{'˙MZFh'},function(e)t.no=t.no+1;t.next=M()+45*t.no;e.stress=B(100,(e.stress or 0)+3);return t.no>1 and d('ˇJA OIGˇ@Fd rË.')or''end,{'tCzUKrHIGtPJR√sSL…i[.'}},
}end},trip_end={must=true,quiet=true,t={'˛'},x={'ÒE {c}R◊hpRTAS=G{m}'},more=nil,o=function(D,h)return{{({{'¿Ei„FRQÊ'},{'–†yMZFAKBX@'},{'–†yMZFpjÎT'},{'–†yM@FDfı'}})[h.g],{mood=h.g*3,stress=-4},({{'˜EJ H*Y›QSGtS[d~ ‘E.'},{'˚˘€*T¸,BMZJ GˆyQJ.'},{'˜JAU€o*TG˛V„U.'},{'˝CU¯LH+RE~»ff.'}})[h.g]}}end},
road_chess={t={'tﬁB €&·'},x={'˜&+^E÷”◊ —ÑœGˆÂH ~j«SBXM,AÂH —ÑP^¡H.'},
o={{{'˜'},function(e,h)local C=H(12)<=(e.stats[4]or 5)+1;return F.fx(e,{mood=C and 10 or 5,stress=-8},h)..(C and d(' ÓAJ^¡HG˜&+B .')or d(' –ú .'))end},{{'tEŒ”MZFRB'},{trust=3,mood=6},{'˙›ﬂwEBE”LD”«BirART.'}},{{'˜'},{energy=10},{'ˆBUXuWH Ï.'}}}},
road_cards={t={'ˆÂ¡~ÏU'},x={'–¢EAÁMCf~ÔıBIF ˚EH &,Qw~ƒ¸G˝X[jDB]W¡~.'},
o={{{'˜ ¬∑ $6'},function(e,h)if e.cash<6 then b.err=d('˘ $6.');return false end;local C=H(10)<=2;return F.fx(e,{cash=C and 14 or-6},h)..(C and d(' ˙U«RÎ[JGÓ J^B&¯ı”“.')or d(' ¿F GÓAÕJACF.'))end},{{'t@F›]UM'},{fame=2,stress=3},{'¿E]UB…O¡.'}},{{'˙PŸFhÁRŸ'},{mood=2},{'ˆR⁄QzWYE@LDMYSR€=.'}}}},
road_child={t={'–ß ¡'},x={'–ú*ﬁ OC÷B ’LB—âWH S»€ ˚yÈ¡¸G–≠HdXKB&¯^Z.'},
o={{{'–òMF»QAS='},{energy=-12,trust=5,fame=3,mood=8},{'‰JAAS⁄-rHI⁄G˙=LM~ S & Ë.'}},{{'˝ŒCEYL [Fq $1'},{cash=-1,mood=10},{'–ú€È~G–ú*ﬁCf◊Ay MB&ESKƒÔ.'}},{{'˜[FKT'},{stress=3},{'˛∆A’ŸLw◊AHƒıÁƒÿ.'}}}},
road_stop={t={'˜'},x={'ˆPfpXwE,LJjXKP],LJjŸBrXUGÒ]”TG˜HjËK@…y.'},
o={{{'–ò÷”ﬁ—âF'},{energy=-20,fame=3,mood=6},{'–≠HdjŸBrXUG–†yﬁNJL S.'}},{{'ÙN…^A'},{trust=4,mood=6,stress=-5},{'˝‹IzUıASdRTB¡G˛]*T T.'}},{{'–†ÔFhB^„*UYQÊ['},{stress=6},{'˙B~hBAGtÊBHK*“.'}}}},
road_case={t={'–ßi[DVH'},x={'Ó‹œJ…i[W &…:ÚW—ÑIL Î@…P.'},o={{{'ˆPŸF^AZ'},{mood=8,fame=3,energy=-6},{'˜+C~MLRU€…PGˆAƒﬁJdOLA…i[.'}},{{'¿E[F —ÑI'},{cash=11,mood=-6},{'–ßP ‹NJG˙=j~,«R@uWAP.'}}}},
road_song={t={'¿ÂwQ]E&'},x={'tﬁQ¡G–ìEYLRŸL  ËCÂıG˛ÃE[ —â¡KzY.'},o={{{'¿'},{mood=10,stress=-10},{'˝Ï¯wEjAydXK@ÃXLR= +&.'}},{{'¿fXŒKƒıCÂı'},function(e,h)return F.fx(e,H(2)==1 and{mood=8,trust=3}or{stress=4},h)..d(' ˙ =LﬂG–ú÷RMZh H Ë.')end},{{'–¢'},{stress=5},{'˘ı Q€JB^AHE ÿO.'}}}},
road_buffet={t={'˜HMCF»Ÿ'},x={'‰CPEVHıA¡T MHYBjEGˇBewQf⁄SAS=G¿E]jËBNŸRÍ”.'},
o={{{'–ëFp MHYq $1'},function(e,h)if e.cash<1 then b.err=d('˘ $1.');return false end;local C=H(12)<=(e.stats[3]or 5)+3;return F.fx(e,C and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},h)..(C and d(' –£JGˆuASApO.')or d(' tÊ w=J^d,B MHYA .'))end},{{'˝ŒARTWHKq $2'},{cash=-2,satiety=20,rations=1},{'˛JB¡∆Rr¯LBO.'}},{{'˘ı'},{mood=2,satiety=-3},{'–≠H HË«TS [.'}}}},
road_talk={t={'ÙS]A oTo'},x={'˜OQyGÒXBPAƒBEs˚–ê dQeJB]ı ÎWÂJdKJ?¸'},
o={{{'˚¿<|> ¸'},{mood=-3,stress=-8},{'˚–ò ¸,‹OJBPG˜&X z‡R√.'}},{{'˚˘¸'},{mood=10},{'ÓB·jÍJuWMdNE‹OJ.'}},{{'˜Õ~FAWHBo'},{stress=2},{'–£EAK~JAWHBJ.'}}}},
job_boss={t={'ˇB&“S'},x={'‰„*Up√zLR◊AÁıﬁ,C„FLpÿ ˚–¢*YD‡SDVEÔoÌ'},o={{{'‰NQ’'},function(e,h)local C=H(12)<=(e.stats[4]or 5)+2;return F.fx(e,C and{fame=3,cash=6,energy=-14}or{stress=10},h)..(C and d(' ‰„*UAPŸhLDfıD‡SDVi^÷GtHQWHA¡^»N.')or d(' Ó EŸJ.'))end},{{'˘‡SDVEÔF'},{stress=-4,mood=3},{'¿„F›z~DfıG–úDVƒŸ.'}},{{'˙NŒAQI“'},{trust=8,stress=-6},{'ˆydA·=F^ M’ ız.'}}}},
job_new={t={'˘'},x={'˝AÈ◊JÚMG˙p@O M’A“BX],Aı„ ˚Ì'},o={{{'–£Œ MBfO'},function(e,h)local A=ar.current;return F.fx(e,{energy=-10,trust=5,craft={A and A.craftId or 3,2}},h)end,{'˙—ä, ^JBNeŸıRÿKh÷O⁄KTN.'}},{{'˙IŒpÁ@I∆BPX'},{mood=10},{'ˆPŸhÁAPG˜Á@I∆BPX.'}},{{'˛FBYTBirF'},{stress=-3},{'–ßPÊ»h¯R”√&A·KËU·.'}}}},
job_idea={t={'˙MA…PoË'},x={'t…Po ƒ›‘ÀB] ~TSdÔoIGtJjVE.'},o={{{'˜MZFA'},{fame=4,stress=5,mood=6},{'–¢=GtHdÔPQ<|>A ƒÿ.'}},{{'tIŒ ÷‘'},{energy=-8,craft={6,2}},{'–¢ƒ›JAR‘G˘HDV=W‡ +Y@J.'}},{{'tF…O¡'},{stress=8},{'–¢ƒ›JG–ëÔoICPÂÍJ.'}}}},
job_feast={t={'–ÆzÏHœ'},x={'‰œJBH, ÂJBeÔOGˆ«AQOG˘ T«A.'},o={{{'˜MZF HN'},function(e,h)local C=H(12)<=(e.stats[5]or 5)+2;return F.fx(e,C and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},h)..(C and d(' ˜JuKËAdÔP.')or d(' –¢NdKJ⁄W‡ PU.'))end},{{'–¢¯'},{mood=14,energy=-10,stress=-10},{'ÓLDV=JWHjOG–¢P =ıA.'}},{{'–ïFL^ı[F'},{satiety=35,mood=4},{'˜~d w~ﬁYA‡I.'}}}},
})local bk={'chess','cards','child','stop','case','song','buffet','talk'}function t.met(as)if t.quiet or b.Runs and b.Runs.quiet or as<3 or M()<t.road or H(100)>55 or not b.person.alive then return end
local i=bk[H(#bk)]if i==t.last then i=bk[H(#bk)]end
if F.push('road_'..i,{c=x.S(b.hero)})then t.last=i;t.road=M()+6;b.screen='scene'end
end
local ca={'job_boss','job_new','job_idea','job_feast'}local function bZ()if c5()then return end
local A=ar.current
if A and not t.cur and M()>=t.work and(A.weeksWorked or 0)>=2 and H(3)==1 then
local i=ca[H(#ca)]if i~=t.lastw and F.push(i,{f=H(2)==1})then t.lastw=i;t.work=M()+40+H(30)end
end
end
local function bE(D,aB)local l=t.cur
if not l then return end
local a0=x.S(b.hero)if M()==l.e and a0==l.c and aB and not aB.stopReason then aB.stopReason=d('˝€ÍEMpY‡=GtIwi.')end
if M()>l.e+4 then
t.cur=nil
b.log(d('˝€ÍEM'),d('Ó«APŸJuABE.'))if a0~=l.h then b.Items.onHexEnter(b.hero)end
end
end
local function bR()local l=t.cur
if not l then b.screen=x.S(b.hero)and'place'or'map';return end
local bf=M()>=l.e
b.header(d('˝€ÍEM'),x.title(x.Cities()[l.c])..d('qR◊XuK⁄ ')..al())b.bold(16,76,d('˜'),100,19)for i=1,l.n do local o=Q(300/l.n);local a=120+(i-1)*o;if i<=l.p then b.ink(a,80,o-5,14)else b.box(a,80,o-5,14)end end
b.bold(424,76,l.p..'/'..l.n,50,19)local g=b.wrap(t.msg or J(aP[l.k][2])..d(' Ù√ﬁKedÊK HËK¡RTRY.'),106,444,22,5)+8
if t.away()then
for T,h in ipairs(bv)do
if(not h[10]or h[10]==l.k)and g<560 then
local ch=l.u[T]b.card(8,g,464,58,not ch and not bf and function()t.act(T)end or nil)b.bold(18,g+6,J(h[1]),440,18)b.text(18,g+31,ch and d('ËBÕ~T')or h[2]..d('…qdEF -')..h[3]..(h[4]>0 and d(' ¬∑  +')..h[4]or h[4]<0 and d(' ¬∑  ')..h[4]or'')..(h[5]>0 and d('q MQÊ¡')or''),440,16)
g=g+64
end
end
else b.wrap(d('Ó«AÃEVY€ÍE≈GˆPŸFhwi iT‹ı[,wER~.'),g,444,24);g=g+80 end
local c=t.grade()b.btn(8,622,464,58,d('ˆPŸFhwiq ')..({d(''),d(' '),d(''),d('—â')})[c],function()
if bf or c>=3 then t.back()else b.confirm(d('ˆPŸFh”“BEM?'),d('˛X —â¡«BÕ~T:Cr·Q÷DVO.'),t.back,d('ˆPŸFh'))end
end)b.bottom(b.go('place'))
end
L.reg('trips',{reset=function()t.cur,t.msg,t.next,t.no,t.road,t.work,t.count=nil,nil,21,0,0,14,0 end,week_end=bZ,day_step=bE,extra=function()return{c=t.cur,n=t.next,o=t.no,r=t.road,w=t.work,k=t.count}end,
setExtra=function(a)t.msg=nil;t.cur,t.next,t.no,t.road,t.work,t.count=a.c,a.n or M()+21,a.o or 0,a.r or 0,a.w or M()+14,a.k or 0;if t.cur then b.Items.syncHousing()end end,deal_cards=function(cd)local l=t.cur
if l then cd[#cd+1]={d('˝€ÍEMW')..x.title(x.Cities()[l.c])..': '..l.p..'/'..l.n..d(',  ')..al(),b.go('mission')}end
end,screens={mission=bR},})
end
do
local b=L.V
local Q,B,y,_,ai=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local d,ac=b.L,b.roll
local x,bi,a_,S,cE,F,bx=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local H=F.dice
local function J(G)return d(G[1],G[2])end
local u={own={},before={},life={},seen={},ruin=nil}b.Past=u
local aJ,ce
local function M()return b.elapsed or 0 end
local function aM(w)local l=x.Countries()[w];return l and x.title(l)or'?'end
local function bo(e,ad,f)return e.sex==2 and f or ad end
local bz={{'ZBŸı IU¯'},{'Z ƒU≈'},{'Z›JLQJ∆'},{'-Z Nr~^CIÕ'},{'Z z∆VJ'}}
local aq={{'˜I J‘IM'},{'tHÛ +'},{'˝ '},{'ˇ '}}function u.world()local bp=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if aJ and ce==bp then return aJ end
local K,aO={},x.Countries()local w=#aO
for i=1,4 do
local g=b.base-84+(i-1)*20+ac(i,901,13)if ac(i,902,100)<=(i==4 and 85 or 72)and w>0 then
local h,v=ac(i,903,w),nil
for A=0,w-1 do local a=(h+A+ac(i,904,w))%w+1;if a~=h and(not v or aO[h].adj and aO[h].adj[a])then v=a;if aO[h].adj and aO[h].adj[a]then break end end end
local n=B(b.base-1,g+1+ac(i,905,5))if g<b.base-1 then K[#K+1]={k='war',y=g,e=n,a=h,b=v,w=v and(ac(i,906,2)==1 and h or v)or h,why=ac(i,907,#bz)}end
end
end
for i=1,3 do
if ac(i,911,100)<=80 then local g=b.base-76+(i-1)*25+ac(i,912,18);if g<b.base then K[#K+1]={k='flu',y=g,e=B(b.base-1,g+ac(i,913,2)-1),nm=ac(i,914,#aq)}end end
if ac(i,915,100)<=70 then local g=b.base-70+(i-1)*24+ac(i,916,16);if g<b.base then K[#K+1]={k='slump',y=g,e=B(b.base-1,g+1+ac(i,917,3))}end end
end
for l=1,w do
for i=1,2 do if ac(l*10+i,921,100)<=45 then local g=b.base-66+(i-1)*32+ac(l*10+i,922,26);if g<b.base then K[#K+1]={k='hunger',y=g,e=g,a=l}end end end
end
table.sort(K,function(a,g)if a.y==g.y then return a.k<g.k end;return a.y<g.y end)aJ,ce=K,bp
return K
end
local function df(n)return n.y==n.e and tostring(n.y)or n.y..'-'..n.e end
function u.eventText(n)if n.k=='war'then
if not n.b then return d('–ìI[MA=W')..aM(n.a)end
return d('ˆ: ')..aM(n.a)..d('›÷ ')..aM(n.b)..', '..J(bz[n.why or 1])..d('Gt[s')..aM(n.w)elseif n.k=='flu'then return J(aq[n.nm])..d('W—çÕ·AABI=')
elseif n.k=='slump'then return d('–úE]Á+WZ]BH')end
return d('˘ELÃXW')..aM(n.a)end
local function a0(n,l)return n.k=='war'and(n.a==l or n.b==l)or n.k=='hunger'and n.a==l or n.k=='flu'or n.k=='slump'end
function u.recentWar(l,dm)local aE
for D,aa in ipairs({u.world(),u.own})do for D,n in ipairs(aa)do if n.k=='war'and a0(n,l)and b.year-n.e<=dm then aE=n end end end
return aE
end
local b1={war={'–§E›¡…PÊÃEK@G–¶ÁœQ÷«R◊Xu,QX= Îoz«APŸ~u.'},
quake={'ˇOUKJXuBEBÿG–£HJ”,«Y*YBeL oWHdAQz.'},fire={'t ¡‹B~[ÁB~ EBH,QMDV¡hA rÿG˜SrXKVOwi.'},
flood={'¿X÷Ÿ›@XÚıGˆ[j~pDfıLj⁄~DUVJ¯ANB i◊·.'},}local cB={war={''},quake={''},fire={'√*Q'},flood={'EœCX÷∆'}}
function u.makeRuin(z)local q=x.Cities()[z]local bY=u.recentWar(q.country,9)local i=bY and'war'or({'quake','fire','flood'})[ac(z,931,3)]u.ruin={cid=z,k=i,y=bY and bY.e or b.base-1,n=q.pop}u.before[#u.before+1]={u.ruin.y,x.title(q)..': '..J(b1[i])}
q.basePop=q.basePop or q.pop
q.live=y(60,Q(q.pop*0.42));q.children,q.seniors=nil,nil
end
function u.ruinText(z)local r=u.ruin
if not r or r.cid~=z or u.ruinLevel(z)<=0 then return nil end
return J(cB[r.k])..', '..r.y,J(b1[r.k])..d(' ˛df Õu ÎJ ')..b.num(r.n)..d(' .')
end
function u.ruinLevel(z)for D,ad in ipairs(bx.mods)do if ad.cid==z and ad.ruin and ad.left>0 then return Q(100*ad.left/ad.total)end end
return 0
end
local function da(q,E)local at=u.ruinLevel(q.id or 0)if at<=0 or q.ghost then return end
for i,c in pairs(q.services)do
local c0=i==1 and at<85 or i==10 or i==4 and at<70 or i==3 and at<55 or i==16 or at<25
bi.setOpen(q,i,c0 and y(1,c.open-Q(c.open*at/130))or 0)end
end
local cM={{1,{'YËUY'},1},{2,{' T»NPY'},1},{3,{'zrA»NPY'},1},{4,{''},1},
{5,{'Ã„I'},1},{5,{'NY*—âY'},1},{6,{'UYÈ»='},1,1905},{7,{' ı'},1},{7,{' —â'},1},{8,{'QzL^BYTK]r'},1},{9,{'ZÈ~Y'},1},{9,{'ITﬁYB XY'},1},{10,{']UYL —Ñ=—âY'},1},
{11,{'‡H]’AÏHr'},2},{12,{'U&EAd*U¯'},1},{12,{'—Ñ'},3},{13,{'ﬁozAKP⁄'},2},{14,{'rjÚ&+'},2},
{15,{'ÃEY ÔO'},2},{16,{'jIW€LC„÷'},2},{17,{'i¡E^ JU'},1,1910,1},{18,{']’E]ﬁY'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'= ÿ⁄BHX]'},1},{20,{'CM⁄,B=B ¡Úﬁ'},1},{21,{' '},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'&¡EL^B@'},1},{26,{'= œ¯Y X'},1,1800,1},{22,{'= ﬁJo*T ¯er'},3,1965},}function u.compose(e,z,aL,ct)u.before,e.vet={},nil
local K=u.before
local bK=x.Cities()[e.home]local aO=bK.country
local O=e.birthY
local db=O*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(b.hr or 1)%997
local i=0
local function r(w)i=i+1;return ac(db+i*17,940+i%37,w)end
local function N(g,c9,cW)K[#K+1]={g,d(c9,cW)}end
local o=bo(e,'','–∞')local function c(ad,f)return bo(e,ad,f)end
local ci=e.familyTier or 2
local cx=ci==1 and({{''},{'ƒﬁMLCI≈'},{'¡'}})[r(3)]or ci==2 and({{''},{'ﬁo*U¯'},{''},{'€U◊'}})[r(4)]or({{''},{'~Õ*¯»Ô='},{''}})[r(3)]
N(O,'–†–æ–¥–∏–ª'..c('—Å—è','–∞—Å—å')..' –≤ –≥. '..x.title(bK)..', –≤ —Å–µ–º—å–µ '..J(cx)..'.','Born in '..x.title(bK)..', the child of '..tostring(cx[2])..'.')local be,dp,bb=false,nil,false
local bh=0
local aa={}for D,n in ipairs(u.world())do if a0(n,aO)and n.e>=O and n.y<b.year then aa[#aa+1]=n end end
local function c3(n)return n.k=='war'and n.b~=nil and n.w~=aO end
local cq=false
local function cp(g)if cq then return end
cq=true
if(e.edu or 1)>=2 then N(B(g,O+16),'–û–∫–æ–Ω—á–∏–ª'..o..' —à–∫–æ–ª—É.','Finished school.')else N(B(g,O+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function dg(n,ay)bb=true
local j,f=y(n.y,O+18),n.e
local aI=r(5)if e.sex==2 and aI<=2 then aI=3 end
local aj=({{' '},{'IfﬁY'},{''},{'+»=L iHI'},{''}})[aI]
if e.sex==2 and aI==3 then aj={''}end
if(e.edu or 1)>=3 and j<=O+22 and r(100)<=70 then
e.edu=2
N(j,'–£—á–∏–ª'..c('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..J(aj)..'.','Was at college, but the war cut it short: the front, '..tostring(aj[2])..'.')
else N(j,'–í–æ–π–Ω–∞: '..aM(n.a)..(n.b and' –∏ '..aM(n.b)or'')..'. –£—à'..c('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..J(aj)..'.','War: '..aM(n.a)..(n.b and' and '..aM(n.b)or'')..'. Went to the front, '..tostring(aj[2])..'.')end
local bu=y(1,f-j+1)S.gainCraft(e,24,B(46,16+bu*6+(aI==2 and 8 or 0)))
if aI==3 then S.gainCraft(e,12,14)elseif aI==4 then S.gainCraft(e,6,12);S.gainCraft(e,19,12)elseif aI==5 then S.gainCraft(e,17,14)end
e.stats[2]=B(10,e.stats[2]+1)local bG=ct and 60 or r(100)if bG<=28 then
N(B(f,j+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if aL then e.health=84 end
elseif bG<=38 and aL then
N(B(f,j+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..c('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif bG<=44 and aL then
N(B(f,j+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local cy=not c3(n)local a3=r(100)<=24+(aI==2 and 14 or 0)e.vet={y=f,w=cy and 1 or 0,m=a3 and 1 or 0}if cy then N(f,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..c('—Å—è','–∞—Å—å')..(a3 and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(a3 and' with a medal: people greet you first.'or': veterans are respected here.'))
else N(f,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..c('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..c('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for D,n in ipairs(aa)do
local ay=n.y-O
local cb=n.e-O
if n.k=='war'then
if cb<16 then
local p=r(100)if aL and p<=12 and not be then
be=true;N(y(O,n.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')
elseif aL and p<=40 then N(y(O,n.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');e.familyTier=y(1,e.familyTier-1)elseif p<=70 then N(y(O+1,n.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=B(10,e.stats[2]+1)
else N(y(O+1,n.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not bb and cb>=18 and ay<=42 and e.age>n.e-O-1 then
cp(n.y)local p=ct and 1 or r(100)if p<=(e.sex==2 and 38 or 62)then dg(n,ay)
elseif p<=88 then N(y(n.y,O+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..o..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');S.gainCraft(e,3,16);e.stress=18
else N(y(n.y,O+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..c('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');S.gainCraft(e,4,14)end
elseif not bb and ay>17 then N(n.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not bb then N(y(n.y,O+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');S.gainCraft(e,3,8)end
elseif n.k=='flu'then
local p=r(100)if ay<=15 and aL and p<=26 and not be then be=true;N(y(O+1,n.y),J(aq[n.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',J(aq[n.nm])..' took both parents. An orphanage, a bed by the window.')elseif p<=50 and aL and p>42 then N(y(O+1,n.y),J(aq[n.nm])..': –±–æ–ª–µ–ª'..o..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',J(aq[n.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif p<=75 and ay>17 then N(y(O+1,n.y),J(aq[n.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',J(aq[n.nm])..'. Masks, empty streets, work every other day.')elseif p<=75 then N(y(O+1,n.y),J(aq[n.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',J(aq[n.nm])..'. Half a year without school or visitors.')
elseif ay>=16 then N(n.y,J(aq[n.nm])..': –ø–æ–º–æ–≥–∞–ª'..o..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..o..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',J(aq[n.nm])..': helped in the hospital, carrying buckets and letters.');S.gainCraft(e,12,10)end
elseif n.k=='slump'then
if ay<=16 and aL and r(100)<=55 then N(y(O+1,n.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');e.familyTier=y(1,e.familyTier-1)
elseif ay>16 and bh>=1 then bh=bh+1;if bh==2 then N(n.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif ay>16 then bh=1;N(n.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..c('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');S.gainCraft(e,10,8)end
elseif n.k=='hunger'and r(100)<=70 then
N(y(O+1,n.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')if ay<=14 then e.stats[1]=y(2,e.stats[1]-1);e.stats[2]=B(10,e.stats[2]+1)end
end
end
if O+16<b.year then cp(O+16)end
if e.age>=20 and not bb and e.sex~=2 and r(100)<=45 then N(O+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');S.gainCraft(e,24,10)end
if(e.edu or 1)>=4 then N(O+22,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif e.edu==3 then N(O+19,'–û–∫–æ–Ω—á–∏–ª'..o..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if be then
e.noKin,e.familyTier=true,1
e.edu=B(e.edu or 1,2)e.stats[2]=B(10,e.stats[2]+1)if r(100)<=45 then N(O+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');S.gainCraft(e,24,6);S.gainCraft(e,3,6)end
e.cash=12+r(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif aL and e.familyTier==1 and e.cash>24 then e.cash=14+r(10)end
local g=O+(e.edu>=4 and 23 or e.edu==3 and 20 or 16)if e.vet and e.vet.y>=g and e.vet.y-g<8 then g=e.vet.y+1 end
local aF={}
for D,p in ipairs(cM)do if(e.edu or 1)>=p[3]and(p[4]or 0)<=b.year-4 and not(p[5]==1 and e.sex==2 and O<1935)then aF[#aF+1]=p end end
if e.edu>=3 then for cj=#aF,1,-1 do if aF[cj][3]<2 and r(3)~=1 then table.remove(aF,cj)end end end
local ap=g
while g<b.year-1 and#aF>0 and#K<15 do
local a4=r(#aF);for D=1,6 do if(aF[a4][4]or 0)>g then a4=a4%#aF+1 end end
local p=table.remove(aF,a4);if(p[4]or 0)>g then break end
local w=B(b.year-g,(g==ap and 1 or 2)+r(e.edu>=3 and 11 or 8))local at=ai(_(w*4+r(7)-y(0,b.year-g-w)*0.5),4,62)
S.gainCraft(e,p[1],at)local al=g+w<b.year-1
local bs=al and({{'–úNPÿıpœJ.'},{'–•”+h.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..c('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},{'–òNƒe IıwBQ.'}})[r(5)]or nil
local bu=w==1 and d('')or b.years(w)N(g,'–†–∞–±–æ—Ç–∞–ª'..o..' '..J(p[2])..', '..bu..'.'..(bs and' '..J(bs)or''),'Worked '..tostring(p[2][2])..', '..bu..'.'..(bs and' '..tostring(bs[2])or''))e.lastCraft=not al and p[1]or e.lastCraft
g=g+w+(r(3)==1 and 1 or 0)
end
e.weeksExp=y(e.weeksExp or 0,B(10,y(0,e.age-18)))if e.startCid~=e.home then N(b.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..x.title(x.Cities()[z])..'.','Moved to '..x.title(x.Cities()[z])..'.')end
table.sort(K,function(h,v)if h[1]==v[1]then return h[2]<v[2]end;return h[1]<v[1]end)
for T=2,#K do if K[T][1]==O and K[T][2]:find(d('–†'),1,true)then table.insert(K,1,table.remove(K,T))end end
u.add(d('‰„XBiHo*T ÎUs')..x.title(x.Cities()[z])..'.',true)end
function u.hero(e)local G=e and e.vet;return G and G.w==1 and(G.m==1 and 14 or 8)or 0 end
function u.vetText(e)local G=e and e.vet
if not G then return nil end
return G.w==1 and(G.m==1 and d('–ìEA∆W[*')or d('ˆOI,Qfo*'))or d('ˆOI›ITA∆')
end
function u.add(bU,az)u.life[#u.life+1]={M(),b.year,bU,az and 1 or nil}if#u.life>60 then for T=2,#u.life do if not u.life[T][4]then table.remove(u.life,T);return end end;table.remove(u.life,2)end
b.dirty=true
end
function u.standing(dq)
local e=b.person
local b2,k,b0,bw=b.EduLaw,b.Politics,b.Biz,b.Jobs
if b2 and(b2.prisonDays or 0)>0 then return d('ˇı¡')end
if k and k.mayorCid>0 then return d('–ú—ç . ')..x.title(x.Cities()[k.mayorCid])end
local az,w,cf
for D,f in ipairs(b0 and b0.firms or{})do if f.illegal then cf=true else w=(w or 0)+1;if not az or f.fmt*10+(f.level or 1)>az.fmt*10+(az.level or 1)then az=f end end end
if az then
local b_=az.fmt==9 and d('–•jUP€Ô')or az.fmt>=5 and((az.level or 1)>=3 and d('ˇ')or d('ˆ~Õz¯ —Ñ+≈'))or az.fmt>=3 and d('–•»NPY')or d('¿f+U€o*')
return b_..(w>1 and d(', : ')..w or'')end
if cf then return d('–¢e]Kz¯')end
if bw and bw.current then return bw.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and u.freed then return d('–ë ı¡')end
return u.vetText(e)or bx.originTitle()end
local function de()local e=b.person
local bJ,at=0,0
for D,f in ipairs(b.Biz and b.Biz.firms or{})do if not f.illegal then bJ=bJ+1;at=y(at,not b.Biz.retail(f)and(f.level or 1)or 0)end end
local aT=b.Family
local cl=0
for l,G in pairs(e.crafts or{})do if G>=75 then cl=l end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=bJ,l=at,h=#cE.allProps(),e=e.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aT and aT.p and aT.p.st or 0,k=aT and#aT.kids or 0,n=aT and#aT.kin or 0,r=e.cash>=2000 and 1 or 0,w=cl,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function dh(e)local j,R=de(),u.seen
local a8=b.Family
if R.m then
if j.m~=R.m then
if j.m>0 then u.add(d('–ò'..bo(e,'','–∞')..' —ç . ')..x.title(x.Cities()[j.m])..'.',true);F.push('fate_mayor',{c=j.m})else u.add(d('–ë*“DV—ç G')..x.title(x.Cities()[R.m])..'.',true)end
end
if j.f>R.f and not R.f1 then j.f1=1;u.add(d('˜]¡KX:B&')..(b.ru and bo(e,'','–∞')or'')..d('Cf+U€oz.'),true);F.push('fate_firm',{c=x.S(b.hero)})elseif j.f>R.f then u.add(d('–ï—â¡RTKX,ASs')..j.f..'.')end
if j.f==0 and R.f>0 then u.add(d('tf⁄KXpœH.'),true)end
if j.l>=3 and(R.l or 0)<3 and not R.l3 then j.l3=1;u.add(d('ˇ] Ew ¡ ¯‘.'),true);F.push('fate_plant',{c=x.S(b.hero)})end
if j.h>R.h then u.add(j.h==1 and d('˝zTB]¡ Î*¡.')or d('˘fÎiNB&Xd*“s')..j.h..'.',j.h==1)end
if j.e>R.e then u.add(j.e==4 and d('teKXjUPÀO.')or j.e==3 and d('˙YeÏf.')or d('te Y*∆ o◊.'),true)end
if j.j>R.j then u.add(d('¿+S]L ı€s')..b.EduLaw.prisonDays..d(' .'),true)elseif j.j<R.j then u.freed=M();u.add(d('˜T@^B]√Õ.'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then F.push('fate_free',{c=x.S(b.hero)})end end
if j.s>R.s and a8.p then u.add(j.s==3 and d('˜: ')..a8.p.n..'.'or j.s==2 and d('–ñ¡oANs')..a8.p.n..'.'or d('–†: ')..a8.p.n..'.',j.s==3)elseif j.s<R.s then u.add(d('ÓBT@RÍ…XAw.'),true)end
if j.k>R.k then u.add(d('–†Íh r¡Ts')..a8.kids[j.k].n..'.',true)end
if j.n<R.n then u.add(d('˘B&XdJYS…XM.'),true)end
if j.r>R.r and not R.r1 then j.r1=1;u.add(d('¿PÛV$2000^ ƒM.'),true);F.push('fate_rich',{c=x.S(b.hero)})end
if j.w>0 and R.w==0 then u.add(d('–úNPB]SK~s')..S.craftName(j.w)..'.',true)end
if j.v>R.v and not R.v1 then j.v1=1;u.add(d('ÓMwTFs')..(b.Jobs.current.posTitle or'')..'.',true)end
if j.u>R.u then u.add(d('tÛ“UA oUs')..b.Under.rankTitle()..'.',true)end
end
for D,i in ipairs({'f1','l3','r1','v1'})do j[i]=j[i]or R[i]end
u.seen=j
end
F.add({fate_mayor={t={'˝ıﬁ‹ÃE['},x={'ˆAƒﬁJÁı”EB XYFG˙D‡S«‹œ@OGˇHj MOjËRPfW^BHzCM ˚˜ET¸,Q« —â¡R=WHV˚˜ET¸G˜…S^¡o?'},
o={{{'˙√÷ÃECY'},{mood=8,energy=-12,fame=8},{'˝AP  =J Mı QLU.'}},{{'Ó@FA^„*UY'},{craft={16,5},stress=5},{'ˆVZPJWHjDQ’G˙Í=YÛ·BX@·.'}},{{'˙ '},{mood=16,stress=-10,cash=-5},{'¿EMQ~AQOCf—âS»—çI.'}}}},
fate_firm={t={'˜] ÂM'},x={'–úpYﬁ ÂÿG‰«A —Ñ·JWÊR√,L‹ﬂHS«TSBITsoPA¡WHBÀhpﬂHKPı,A“.'},
o={{{'¿PÛKe”√&FBi'},{craft={9,5},energy=-14,mood=8},{'¿PÛQÿo*QEB[B &Y ÿıœWHÈXudFÁBf.'}},{{'t@FAuÁ@&'},{cash=-6,fame=8,mood=10},{'˜—äJA¡WÿJ»XG˘ oPAy =ı.'}},{{'˙◊ŒCPı iOB'},{mood=12,stress=-6},{'˙= zÀQBoXG–òT[ B«BOOu.'}}}},
fate_plant={t={'–¢ '},x={'–¢PÃE›OhQA“ ÿGÙ√ﬁBU€ı ≈,Kpœ@ı —ÑH≈G˛zÔ¯›À:BÕ~VH-ULK^.'},
o={{{'tNEŒBHXıq $40'},{cash=-40,fame=14,mood=8},{'˜RMZh “W‡A rHI⁄^E÷G–†ÂHIRÕh.'}},{{'tFA X@VI]q $25'},{cash=-25,fame=8,stress=-5},{'˘fıDH«R@.'}},{{'ˆJ]‹MZF'},{stress=6,fame=1},{'˛zÔ¯j~G‰p√rQ~u M+MI,w]*TQ‘.'}}}},
fate_free={t={'ˇAE&·'},x={'ˆE&pœJupBTGˆ M€⁄BIM,^jJ¯R∆KesH-H ƒÔOhBK]UY,CO z√G˘H«Bi+G˝[ oP?'},
o={{{'‰„F…NT'},{mood=10,stress=-12},{'¿PÛ‹Md…PÊ…yGˆHE…PÊK@G–¢OK…ı.'}},{{'‰÷ =YL MP'},{cash=10,stress=6,craft={24,3}},{'tiJKeÔ·G˜¡,BMZJ,ÈıQH.'}},{{'¿EHL÷LBirF'},{mood=18,stress=-18,energy=-8},{'˙MZXuWHKPpﬂHAr EJ.'}}}},
fate_rich={t={'˛ '},x={'ÓCPÂﬁ&JK@GÙV&≈Bd@J H*YA…Î”S]IG˛e z^BHzL i„,Ú M-H»TS=ﬁo*T.'},
o={{{'˙XŒL i„F'},{stress=-6,mood=6},{'–ú„FRMZXu ƒ⁄W‡ÏŒ.'}},{{'˝NıWÎW&q $45'},{cash=-45,mood=26,stress=-16},{'˙—Ñ¯ÈAypÏS-HATSGÓ«B+J.'}},{{'tiÈıq $60'},{cash=-60,fame=18,mood=14},{'˛O^+@JAyG˜ÏETLQ‡-HB ]H.'}}}},
draft={t={'¿'},x={'ˆ=G‰BHVJNBC„FısŒhpIAA,LFÈBVXÿLBed*GˇRTÁH-HjËQ¡.'},
o={{{'–ò÷^ —ÑE (@»h¯)'},function(e)return u.serve(e,60)end},{{'˙ÿŒhq $80'},{cash=-80,stress=8,mood=-8},{'ˆI^¡jAydz,^@UÏHEDV=B.'}},
{{'‰Ae∆p]'},{craft={3,6},energy=-20,stress=10,cash=8},{'˛=¯F…yAKe  HﬁoRTL H ËG˝[RT OÀW“«K€F.'}}}},
})function u.serve(e,aK)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=d('–ú—çI«È@ı.');return false end
local aN,aX,cg=b.Jobs and b.Jobs.current,e.cash,e.rentDebt
if aN then b.Jobs.quit();aN.shiftsDone,aN.owed,aX=0,0,e.cash end
local ao=b.noEvents;b.noEvents=true
local aB=b.Week.newLedger(e)for D=1,aK do
e.satiety=y(e.satiety,60);e.energy=y(e.energy,60);e.illness=0;e.health=y(e.health,45)aB.stopReason=nil;e.cash,e.rentDebt=y(e.cash,aX),cg
if b.Week.passNight(aB,'dorm')=='dead'then break end
end
b.noEvents=ao
if not e.alive then return''end
S.gainCraft(e,24,18);e.cash=y(e.cash,aX)+45;e.rentDebt=cg
e.stress=ai((e.stress or 0)+28,0,100)local K,p='',H(100)local a3=H(100)<=25+S.craftLevel(e,24)/4
if p<=5 then e.alive=false;e.health=0;e.deathCause='violence';b.EduLaw.checkDeathBio();return d('Ó«APŸJu.')
elseif p<=30 then e.health=y(20,e.health-30);K=d('Ù⁄Ush¯AÃ&zG')end
if aN and x.S(b.hero)==aN.cid then b.Jobs.current=aN;e.job,e.jobTitle=aN.roleId,aN.posTitle..' ¬∑ '..(aN.employer or'');K=K..d('–úÂH^”√oBIUJG')end
e.vet={y=b.year,w=1,m=a3 and 1 or 0,live=1}u.add(d('–§. ')..K,true)return d('˛@»h¯ W€‘≈L ÷∆,‹ÏHE UAjG')..K..(a3 and d('‰ ƒÍ»[*G')or'')..d('–ßÏÀhA=WrdÊAy.')
end
function u.warStart(ao)local l=ao.co
local w=#x.Countries()ao.foe=w>1 and(l+H(w-1)-1)%w+1 or nil
ao.y0=b.year
end
function u.warEnd(ao)local bt=H(100)<=55
local n={k='war',y=ao.y0 or b.year,e=b.year,a=ao.co,b=ao.foe,w=(bt or not ao.foe)and ao.co or ao.foe,why=1+(ao.y0 or 0)%#bz}
u.own[#u.own+1]=n
local e=b.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=bt and 1 or 0
u.add(bt and d('ˆ= I=:AÃEÕAyANr„ı M E.')or d('ˆ=›I=G˙«B&IıhDVS]+F.'),true)
if bt and x.S(b.hero)then b.Politics.addFame(x.S(b.hero),e.vet.m==1 and 25 or 14)end
end
b.log(d('–ú'),u.eventText(n)..'.')end
local function cV()local e=b.person
b.header(d('˜'),u.standing())b.tabs({d('–ú '),d('˛^„~'),d('–òH+»I')})
local ah={}if b.filter==1 then for T=#u.life,1,-1 do local n=u.life[T];ah[#ah+1]={n[2],n[3],n[4]}end
elseif b.filter==2 then for D,n in ipairs(u.before)do ah[#ah+1]={n[1],n[2]}end
else
for D,c1 in ipairs({u.world(),u.own})do for D,n in ipairs(c1)do ah[#ah+1]={df(n),u.eventText(n)..'.',a0(n,x.C(b.hero))and n.k~='slump'and n.k~='flu'and 1 or nil}end end
table.sort(ah,function(h,v)return tostring(h[1])>tostring(v[1])end)end
if#ah==0 then b.wrap(b.filter==2 and d('˙ﬂH EB&œV€«BIUJu.')or d('tMCH.'),216,444,26)end
local bO=M()==0 and bx.pending
local h,v=b.pager(bO and 640 or 716,#ah,bO and 6 or 7)if bO then b.btn(8,700,464,64,d('˛*“:CPÛKe'),b.go('story'))end
for i=h,v do
local g,n=208+(i-h)*71,ah[i]local av=#tostring(n[1])>4
b.bold(16,g+2,tostring(n[1]),av and 96 or 56,av and 17 or 20)b.ink(av and 116 or 78,g+2,n[3]and 6 or 2,60)local a=av and 130 or 94
b.wrapAt(n[2],a,g,470-a,21,3)end
b.bottom(b.go('hero'))end
local function bg()u.own,u.before,u.life,u.seen,u.ruin,u.freed={},{},{},{},nil,nil end
L.reg('past',{reset=bg,city_mod=da,day_step=function(e)if e.alive then dh(e)end end,extra=function()return{w=u.own,b=u.before,l=u.life,s=u.seen,r=u.ruin,f=u.freed,v=b.person and b.person.vet}end,setExtra=function(a)bg()
u.own,u.before,u.life,u.seen,u.ruin,u.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if u.ruin and#x.Cities()>0 then bi.refresh()end
end,screens={life=cV},})
end
do
local b=L.V
local Q,B,y,_,ai=L.math.fl,L.math.min,L.math.max,L.math.round,L.math.clamp
local d=b.L
local x,a_,S,F,an=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local H=F.dice
local function J(G)return d(G[1],G[2])end
local m={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=m
local function M()return b.elapsed or 0 end
function b.jailed()return(an.prisonDays or 0)>0 end
local cz={{'quiet',{'˜ÕF ÷‘'},{'PÛ -4AKe,RI=w]*='}},
{'work',{'Ù√&FA ¯'},{'$1  ,  +,  '}},{'books',{'–ë'},{'I]L^M”N,DPÛ -3AKe'}},
{'gym',{'˛  '},{'~LjUKIFhW’E'}},{'gang',{'˛PFhd~∆'},{' +,  -,  '}},
{'dig',{'ÒHŒQ'},{' ¡,   : +20 '}},}F.ext.resp=function(D,G)m.resp=ai(m.resp+G,0,100);return d('–£@ËUV')..(G>0 and'+'or'')..G..'.'end
F.ext.guard=function(D,G)m.guard=ai(m.guard+G,0,100);return d('˙ ')..(G>0 and'+'or'')..G..'.'end
F.ext.days=function(D,G)if not b.jailed()then return end;an.prisonDays=y(1,an.prisonDays+G);return(G>0 and d('˜ +')or d('˜ '))..G..d(' .')end
local function bH(e,h,cZ,cP)local C=H(100)<=30+e.stats[1]*4+S.craftLevel(e,24)/2
return F.fx(e,C and cZ or cP,h)..(C and d(' ÓjHJ.')or d(' ÓXd*T.'))end
F.add({jail_first={jail=true,t={'˝'},x={'˛Ppœ~u &WH^[G–®ÂFÏ,CFC ~G˜&,B^YX YrW≈@O^»ÂHjKPs˚˘e≈BÀ^B]G–òJ ÂF…HBMZF?¸'},
o={{{'–õ  '},{guard=4,health=-3,resp=2},{'˘fı L„JB]G˙È‘Í ETA +.'}},{{'–†yMZFLH+ı'},{resp=10,mood=6},{'˜JwjIG–úÂHKJjR=:p›’ËU.'}},{{'˚–ïF:Qh¸'},function(e,h)return bH(e,h,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'¿'},x={'ˇ’ELBf⁄ MPpIA zLBi+WHdOGˆuBH HËBi+G–õ≈pPJ.'},
o={{{'ˆPŸFBX'},function(e,h)return bH(e,h,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'˙[FLAHƒıQXŸ'},{satiety=-14,resp=6},{'˙”NPhG‰ZIÈ¡B.'}},{{'t@FRIŸ'},{guard=10,resp=-16},{'–•zAPŸJGÙS]œpBHXB÷J^’S.'}}}},
jail_letter={jail=true,t={'¿'},x={'˝PAœLpzeÁ+]GtP =Y,KBE≈ €I∆…PU~·WZHR◊*TV¯JYA“:w€w,Bfp¡ h,Ay .'},
o={{{'¿Pﬁ&FL‹OŒ'},{stress=-14,mood=12},{'˙O CJ +A‡IG¿E h X “AS.'}},{{'–ß&FA MP'},{resp=8,stress=-8},{'ˇ hCPÎ@JAG–ò  IJÃX@U.'}}}},
jail_shiv={jail=true,t={'˙'},x={'˘ıCPPŸJAı MPGtA»IpHMGÓAÀV¡APÛW…XB YrQ‡-HBi+AQHX.'},
o={{{'ˆF^B'},{days=7,resp=22,guard=-14},{'˝¯PW‘XL ≈HK@AKeGˇHB= oPÈœ&.'}},{{'˚˘ ¡¸'},{guard=-4,resp=2,stress=8},{'˘QPJ,ÚL«wMZJ.'}},{{'tMZF^B['},{guard=14,resp=-26,health=-8},{'ˆyCPJAKƒı MPG˜w¡ [”“.'}}}},
jail_chess={jail=true,t={'¿÷B^„*UY'},x={'‰„*U ıL—âO,BÁBIFA €Gˆ‹MZJu: IFRyT,›IFRTG˛MjVI◊z=.'},
o={{{'–òIF…NT'},function(e,h)local C=H(12)<=e.stats[4];return F.fx(e,C and{guard=16,resp=8}or{guard=8,mood=4},h)..(C and d(' –ú^ +¯H ‘G˙ i„»Ÿ,QHQE r@.')or d(' Ó›IJÁI]G˙ﬂHR¯U.'))end},{{'t[Fh'},{guard=10,mood=-4},{'˙pOG˘ dXÈT.'}},{{'˙MZFh'},{resp=5},{'ˆ MPR’+JG˛MwA‡IBH~C◊.'}}}},
jail_card={jail=true,t={'˝  '},x={'˝X[ zz=L»≈LQI“=B¡XG‰ÏŸB,Ú≈LRPfAK.'},
o={{{'˜ÂFLIF'},function(e,h)local C=H(2)==1;return F.fx(e,C and{resp=8,satiety=12}or{satiety=-8,stress=4},h)..(C and d(' Ó IJCYıKLB—äJ ¡.')or d(' ˘≈jJG–•EVJÚ≈.'))end},{{'˜ŒLƒ'},{resp=6,stress=-4},{'˜BÀBY⁄A.'}}}},
jail_riot={jail=true,t={'–ë'},x={'–òBHX] O»≈G˝H-HQ¡»IWH-H‹œ…ıKPG˙I=‹N~ÁAE&LBEÀh.'},
o={{{'–£N”⁄TSRIUM'},{guard=30,days=-10,resp=-8,health=-4},{'˙QA ƒÿ…PÊ r¡ÿG–ë€QJ^P.'}},{{'ˇPFhL [F'},{stress=8},{'˝jƒCX ÔıL M“.'}},{{'–ëFAPf'},{resp=28,guard=-30,days=14,health=-10},{'Ó›PJuÚG˙«d”M@Fw*“.'}}}},
jail_teach={jail=true,t={'–ì'},x={'˜&+BBf⁄Ï≈B=h ¡H:RDVO…&FG˜E O …&JKƒ,LRQ’r@OWHAIJ.'},
o={{{'–£Œ SQA‡I'},{craft={13,6},resp=10,mood=10},{'¿PÛR›¡B]ÈS]G˜MZs˚˜~T^TÌ'}},{{'–ß&F Bi'},{resp=5,stress=-6},{'Ó…&J…NTG˛ËBÿ∆V◊.'}}}},
jail_deal={jail=true,t={'¿fXËU'},x={'–ßXA ‘E“C*HÈ¡^B[UW‘  SDV=OG˚ÓO,‹Ê¡V‡i[G˙Í”G–êQMAy ÕuDHDVEOÌ'},
o={{{'˜~Œh'},{cash=18,resp=20,guard=-8,stress=6},{'ˆCP[JBÔOL…ı —Ñ·Jı.'}},{{'˙MZFh'},{stress=4,mood=4},{'˙«RÕhG˙p.'}}}},
})F.add({jail_back={jail=true,t={'˜T@ Õu'},x={'˜&B YrKËDVÍhG˚˝ÿKPJGtÿ,CI[,›IJ¸G‰BeA¡ —â¡Apƒ≈.'},
o={{{'˙FB&'},{resp=12,mood=4},{'ˆ^JJ…ıW¡TSWMÈS].'}},{{'˙IFQÿ'},function(e,h)local C=b.Odds.hit((b.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return F.fx(e,C and{resp=14,stress=-6}or{resp=2,satiety=-6},h)..(C and d(' tMAPŸ~u,LB«RÕX.')or d(' –¢PLRÕX«A“.'))end},{{'–õ J¯ÁBe'},{stress=-4,guard=4},{'ˇƒ≈ÈXu›’Œ.'}}}},
jail_rat={jail=true,t={'˝œ –ú÷*['},x={'˝œÈ‘À MAP,BÀhjKPLBO”S]œG˝IB+:wTÀLJBÿ„O.'},
o={{{'˛JFhÏY'},{satiety=-5,mood=12},{'‰ OAPR=È⁄~CS¯G˙^„*UM.'}},{{'–£Œ ¡ÚŒp≈'},function(e,h)local C=b.Odds.hit((b.Odds.calc(25,{{k=4,w=5}})));return F.fx(e,C and{resp=16,mood=6}or{mood=2},h)..(C and d(' t&pI√&~G–ëP¡BE.')or d(' ˇÿR=B—ä~GˆÍi,›~.'))end}}},
jail_tooth={jail=true,t={'ˇ'},x={'–£B[”X —â¡ÿGˆIdOA…OPWBSCU¯G–ïFDÀM,KPL “FBOﬁY.'},
o={{{'ˆFhBi'},{craft={12,4},resp=12,stress=4},{'ˇ OAÏ+’G˙I=Q~ r].'}},{{'–¢r√@FAI„'},{guard=-6,resp=8},{'˜„JA MEGˆIÈ¡A &M.'}}}},
jail_choir={jail=true,t={'–•'},x={'˜—âeUBIO ‘ÁCIUÿG–¢TEDOWÂFK@AX—âMLRÍRe E≈ ieU.'},
o={{{'¿'},{craft={25,4},guard=8,mood=8},{'‰ YÚVrŸXBoXG–†¡MWBzUı,DO.'}},{{'¿P]Iﬁ@FÚ'},{guard=5,stress=-4},{'ÓCPPŸJKBIG˘HDVZO.'}}}},
jail_wall={jail=true,t={'˜  '},x={'ˇBoTÁH-H N≈@O ÿG–¢+ÚﬁQRTL H ËBX].'},o={{{'ÙIFBX]'},function(e,h)local C=b.Odds.hit((b.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if C then m.dig=B(100,m.dig+12)end;return C and d('˚˝ OBz@¸G˝LCI[ &Oh.')or d('Ó‘À ˚M¸GˆiT,R›HÃXe.')end},{{'tN„FA‹O'},{mood=10,stress=-4},{'ÓReJu ⁄’HG˜JuRWPÊ»O ≈„.'}},{{'˜MZFRI⁄'},{guard=14,resp=-18},{'˜CrI÷hG–¢=RMZ~u Ë.'}}}},
jail_cook={jail=true,t={'t@p√z'},x={'t@B¡,‹[B]SG‰ ÿV+◊»WÁƒLQX= M.'},
o={{{'ˆ◊FÁÏ'},{craft={20,6},resp=12,satiety=18,guard=6},{'˛≈›JKËB ≈.'}},{{'–£ '},{resp=6,satiety=6},{'–ïSKJJDÀY,^A.'}}}},
jail_tailor={jail=true,t={'–úÍ^„*UM'},x={'‰„*U”HNWBipIG˙BHÀAÏ+’rLKPÀdı≈ ƒM·.'},
o={{{'–†y◊Œ Û'},{craft={2,5},guard=16},{'‰BirRKGˆPÛVZÃ.'}},{{'ˇŒAQ~ÿ X'},{resp=18,guard=-6,mood=10},{'–òH^¡ ¡WY[A»ÍG˝B&JBJF.'}}}},
jail_snow={jail=true,t={'˛'},x={'‰›KJ XG˛]»e≈,«√d*,RIU»¡OB*⁄Ay.'},
o={{{'Ù√&FAR‘ÿ'},{health=4,guard=6,stress=-8},{'–†≈AUJWHRU ƒ≈.'}},{{'˜zŒ^„*UM'},{resp=12,guard=-4,mood=8},{'Ó“Q‘G˙eT Î]G˙BÈ‘ÍBirF.'}}}},
jail_judge={jail=true,t={'˜-'},x={'˘ÛBfBdB¡GÒ]+WHBp»e“,L›ÀAPııÏÿ.'},
o={{{'–£NŒpjE≈CI@'},{craft={14,8},resp=-2},{'˙”IA“KXK@A‡IL^¡AD¡ +R≈G˛A.'}},{{'–£NEŒ B'},{resp=14,mood=8},{'¿+S]+JÁ»FıQXG˙X@FR«B&.'}}}},
jail_boots={jail=true,t={'˜'},x={'–ßXj‘À^AıLR◊OBG–•E,Q÷dÊLH+G˜i^DA.'},
o={{{'–ëEFhpD'},function(e,h)return bH(e,h,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'¿fXŒ r'},{resp=8},{'ÓI…XBKPTÚSG˙ARÍ.'}}}},
jail_doctor={jail=true,t={'–ë'},x={'˛Hj◊LwœG˚–ñX ÂF?¸ –¢…N›NULRT^ rÿ.'},
o={{{'˝Fjfo*T'},function(e,h)local C=b.Odds.hit((b.Odds.calc(30,{{k=5,w=5}})));return F.fx(e,C and{health=10,stress=-12}or{guard=-5,stress=3},h)..(C and d(' ˘fj r≈G¿E‘ ÕJA JT.')or d(' ˚˝“* oI*∆,C ¸WZwH.'))end},{{'ti Bd*∆·'},{craft={12,6},guard=10},{'˙^ﬁAydH@FL i„F.'}}}},
jail_paint={jail=true,t={'¿'},x={'˙IU›À^+@F«NQRUıG˙Us˚I@Ì'},o={{{'‰+@F'},{guard=12,mood=6},{'˘◊BMZ~WHQ‘G˜@«‹U~u.'}},{{'ˆF z√AP¡'},{satiety=16,resp=6},{'–†@JAOEG˘ “Ïz÷∆.'}}}},
jail_bird={jail=true,t={'¿÷¯AÏ+’r'},x={'ˆÏpO~ ÔMLDViO^÷ ‘Gˆh ı€dzOp«¡ i„.'},
o={{{'ÓNŒ…PÊRTCI‡T'},{mood=14,resp=6},{'–£O~Gˆ HAPDHDVƒÔh.'}},{{'ˇUFWÕRT'},function(e,h)m.dig=B(100,m.dig+10);return F.fx(e,{mood=4},h)..d(' ¿÷¯QMZ~wEG˙◊XuB&F H“.')end}}},
})local by={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function m.has(z)local q=x.Cities()[z]return q and not q.ghost and(x.Countries()[q.country].cap==z or q.class>=3 and b.roll(z,611,3)==1)or false
end
function m.town(z)if not z or m.has(z)then return z end
local a,g=x.xy(x.cityHex(z));local aE,bB
for i,q in ipairs(x.Cities())do if q.country==x.Cities()[z].country and m.has(i)then local h,v=x.xy(x.cityHex(i));local E=(h-a)^2+(v-g)^2;if not bB or E<bB then aE,bB=i,E end end end
return aE or z
end
function m.enter(aK)local z=x.S(b.hero)local a6=aK>7 and m.town(z)or z
m.from=nil
if a6 and a6~=z then
m.from=z
if b.Runs then b.Runs.cur=nil end;if b.Trip then b.Trip.cur=nil end
b.hero=x.cityHex(a6);b.sel,b.center=b.hero,b.hero
b.Items.onHexEnter(b.hero);b.Transit.syncHere();x.updateRoutes()a_.onArrive(a6);if b.Store.swapActiveTown then b.Store.swapActiveTown(a6)end
b.log(d('˜'),d('ˆA“ÃEVıDOG–≠&,AAS⁄B r¡Y,AyÈÊJAÃE ')..x.title(x.Cities()[a6])..'.')end
m.act,m.resp,m.guard,m.dig,m.total,m.served='quiet',15+B(25,(b.Under and b.Under.rank or 0)*10),50,0,aK,0
m.terms,m.asked,m.next=m.terms+1,-99,M()+8+H(4)F.q={}if b.Events then b.Events.pending=nil end
if b.Social then b.Social.pendingReq=nil end
local k=b.Politics
if k then
for z,f in pairs(k.fame)do k.fame[z]=f<0 and f or Q(f*0.45)end
if b.Mayor then b.Mayor.fall(d('¿+S]ANAB: d*“DV—ç.'))end
end
for D,l in ipairs(a_.contacts)do l.trust=y(5,Q((l.trust or 14)*0.75))end
if m.terms<=2 then F.push(m.terms==2 and'jail_back'or'jail_first',{})else m.next=M()+3 end
end
function m.parole()local e=b.person
if m.served*2<m.total then return false,d('¿EŒ iT,‹ÕQXŸBEM.')end
if M()-m.asked<14 then return false,d('˝·BIOh”AKDfJ.')end
return L.tx(function()m.asked=M()local cR=ai(m.guard-10+e.stats[5]*2+Q(S.craftLevel(e,14)/3)-m.terms*8,3,92)if H(100)<=cR then
an.prisonDays=1
b.err=d('˝·B~~u:pI B]√∆.')else b.err=d('˝·‹MZ~GtiÔı”√&L ‘E‹T“UBRIT.')end
return true
end)end
function m.escape()local e=b.person
return L.tx(function()local C=H(100)<=45+e.stats[2]*3+Q(S.craftLevel(e,24)/4)if C then
local al=an.prisonDays
an.prisonDays=0
local z=x.S(b.hero)or 1
an.openCase(z,d('¿'),200,B(120,al+40),10)
if b.Past then b.Past.add(d('tL ıG–¢PAyL—âAﬂHBI⁄.'),true)end
b.err=d('Ó^AzGˇKhFK⁄ “CPÂ IU¯.')
b.screen=x.S(b.hero)and'place'or'map'else
m.dig=20;m.guard=y(0,m.guard-30)an.prisonDays=B(160,an.prisonDays+25);m.total=m.total+25;e.health=y(8,e.health-10)b.err=d('¿  . ˜ +25 .')
end
return true
end)end
local function bE(e)if not b.jailed()then
if m.from and m.total>0 then local w=8;e.cash=e.cash+w;b.err=d('ÓB]√∆GÓAÃEV')..x.title(x.city(b.hero))..d(',^wEwi [J $8.');b.log(d('–¢ı'),b.err);m.from=nil end
return
end
m.served=m.served+1
local h=m.act
local function a5(w)e.stress=ai((e.stress or 0)+w,0,100)end
if h=='quiet'then a5(-4);if m.served%3==0 then m.guard=B(100,m.guard+1)end
elseif h=='work'then e.cash=e.cash+1;a5(-1);m.guard=B(100,m.guard+1);if m.served%4==0 then S.gainCraft(e,3,1)end
elseif h=='books'then a5(-3);if m.served%3==0 then S.gainCraft(e,m.served%2==0 and 14 or 13,1)end
elseif h=='gym'then a5(-2);S.heal(e,1);if m.served%4==0 then S.gainCraft(e,24,1)end;b.Odds.grow(1,3)elseif h=='gang'then
m.resp=B(100,m.resp+1);if m.served%2==0 then m.guard=y(0,m.guard-1)end
if m.served%5==0 then S.gainCraft(e,24,1)end
elseif h=='dig'then
m.dig=B(100,m.dig+4+Q(e.stats[1]/4));a5(1)if H(100)<=(m.guard<35 and 5 or 3)then
an.prisonDays=B(160,an.prisonDays+20);m.total=m.total+20;m.dig,m.guard,m.act=0,y(0,m.guard-25),'quiet'
b.log(d('–¢ı'),d('–õ . ˜ +20 .'))end
end
if m.resp<12 and H(12)==1 then e.health=y(8,e.health-6);a5(6);b.log(d('–¢ı'),d('˘ıRHIJRÕXLQÿ.'))end
if M()>=m.next and an.prisonDays>2 and not F.q[1]then
m.told=m.told or{}local al={};for T,p in ipairs(by)do if not m.told[T]then al[#al+1]=T end end
if#al==0 then m.told={};for T=1,#by do al[T]=T end end
local T=al[H(#al)];local i=by[T]
if F.push(i,{})then m.told[T]=1;m.last=i;m.next=M()+7+H(6)end
end
end
local function cU()local e=b.person
if not b.jailed()then b.screen=x.S(b.hero)and'place'or'map';return end
local E=an.prisonDays
b.header(d('–¢ı€ÃE[ ')..x.title(x.city(b.hero)),d('◊Xu ')..E..d(' .  ')..y(m.total,E+m.served)..(m.terms>1 and d('qBEÚP ')..m.terms or''))
b.bar(70,d('ˇ'),e.health,100)b.bar(102,d('˘'),e.stress or 0,100)b.bar(134,d('–£'),m.resp,100)b.bar(166,d('˙'),m.guard,100)b.bold(16,202,d('–ßpKU'),448,19)
for T,h in ipairs(cz)do
local g=230+(T-1)*60
local cm=m.act==h[1]b.card(8,g,464,55,function()L.tx(function()m.act=h[1]end)end)if cm then b.box(11,g+3,458,49);b.box(12,g+4,456,47)end
b.bold(20,g+5,(cm and'‚óè 'or'')..J(h[2])..(h[1]=='dig'and m.dig>0 and' ¬∑ '..m.dig..'%'or''),440,19)
b.text(20,g+30,J(h[3]),440,16)end
b.btn(8,598,228,56,d('¿EŒKe'),function()b.Week.advanceTurn(1)end)b.btn(244,598,228,56,E>7 and d('˘')or d('˛Ï¯BEM'),function()b.Week.advanceTurn(B(7,E))end)
if m.dig>=100 then b.btn(8,660,228,56,d('–ë!'),function()b.confirm(d('–ëFBSÚı?'),d('–ïJQ€ı,BE INO^ 25K⁄G–ïJj¡o,AydLMFAﬂHBI⁄.'),m.escape,d('–ë'))end)
else b.btn(8,660,228,56,d('¿EŒwET'),function()local C,ad=m.parole();if not C then b.err=ad end end)end
b.btn(244,660,228,56,d('–úı'),b.go('menu'))b.text(16,728,d('‰AzK~LdÊAyG˜ÍiFpEO»—ç+ı'),448,17)
b.text(16,750,d('B^ +Ã[.'),448,17)end
local function bg()m.from=nil;m.act,m.resp,m.guard,m.dig,m.total,m.served,m.terms,m.asked,m.next,m.last='quiet',15,50,0,0,0,0,-99,0,nil end
L.reg('prison',{
reset=bg,day_step=bE,extra=function()return{a=m.act,r=m.resp,g=m.guard,d=m.dig,t=m.total,s=m.served,n=m.terms,k=m.asked,x=m.next,l=m.last,f=m.from}end,setExtra=function(a)bg();m.from=a.f;m.act,m.resp,m.guard,m.dig,m.total,m.served,m.terms,m.asked,m.next,m.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=cU},})
end
