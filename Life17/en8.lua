local M=L17
do
local b=M.V
local cU,ab,a1,af=b.House,b.Biz,b.Works,b.Iso
if not(cU and ab and a1)then return end
local T,D,z,ai,aw=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.clamp
local bJ=math.ceil
local g=b.L
local A,dJ=b.World,b.Town
local function S(L)return g(L[1],L[2])end
local q={f=1,c=1}b.Plant=q
local aM=cU.pen
local ad,Q,dp,al,aA,av,aC,en,d9=aM.frame,aM.solid,aM.shade,aM.rows,aM.ball,aM.ring,aM.person,aM.window,aM.plus
local s,aT=af.path,af.mark
local cX,cP=6,4
local cV={2,12,6,12,12,[9]=12}function q.limit(i)return cV[i.fmt]or 0 end
function q.has(i)return i~=nil and not i.illegal and cV[i.fmt]~=nil end
local dw={{'store',{false,'Storeroom'},{false,'supplies -5%'},{false,'supplies cost 5% less, up to two count'},0.10},
{'office',{false,'Office'},{false,'keeps order'},{false,'two more workshops or six more departments run without losses, up to two count'},0.12},{'canteen',{false,'Canteen'},{false,'work +6%, calm'},{false,'people work 6% better, a third fewer accidents and strikes'},0.10},
{'fix',{false,'Repair shop'},{false,'half the wear'},{false,'equipment wears out half as fast'},0.12},{'power',{false,'Engine house'},{false,'own power'},{false,'the plant runs on when the town has no power'},0.16},
{'lab',{false,'Drawing office'},{false,'price +$1'},{false,'goods sell for $1 more, up to two count'},0.18},{'dock',{false,'Loading bay'},{false,'delivery -50%'},{false,'delivery at half price, 5% more buyers'},0.12},
{'show',{false,'Show window'},{false,'buyers +8%'},{false,'8% more buyers, up to two count'},0.10},}local dz,dC={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local bS={{'bread',{false,'Bread and grocery'},'loaf',0.10,0,1.15,1},{'meat',{false,'Meat and fish'},'sausage',0.14,1,1.05,1},{'fruit',{false,'Fruit and greens'},'apple',0.08,0,1.05,1},{'wear',{false,'Clothes'},'coat',0.16,2,0.9,1},
{'shoes',{false,'Shoes and bags'},'boot',0.16,2,0.85,1},{'ware',{false,'Household goods'},'pot',0.12,1,0.95,1},{'toys',{false,'Toys and books'},'ball',0.12,1,0.85,2},{'beauty',{false,'Perfume and haberdashery'},'bottle',0.16,3,0.75,2},
{'furn',{false,'Furniture'},'chair',0.22,4,0.65,2},{'tech',{false,'Radio and appliances'},'radio',0.28,5,0.7,2,1925},{'jewel',{false,'Watches and gold'},'watch',0.34,7,0.5,3},{'cafe',{false,'Cafe'},'cup',0.14,1,1,1},
}local dB={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local at,bg={},{}for K,B in ipairs(bS)do at[B[1]]=B end
for K,B in ipairs(dw)do bg[B[1]]=B end
local bi={a=1,b=2,c=3}
local dy={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local dD={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local cR={{{false,'Forge and anvil'},{false,'Lathes'},{false,'Precision machines'},{false,'Stamping line'}},
{{false,'Hand looms'},{false,'Power looms'},{false,'Jacquard looms'},{false,'Automatic line'}},{{false,'Benches and saws'},{false,'Frame saw'},{false,'Joinery machines'},{false,'Cutting line'}},
{{false,'Ovens and vats'},{false,'Steam boilers'},{false,'Copper vats'},{false,'Bottling line'}},{{false,'Assembly tables'},{false,'Winding machines'},{false,'Precision benches'},{false,'Assembly line'}},
}local dE={{false,'Counter'},{false,'Glass cases and a till'},{false,'Self-service'}}function q.gears(i)return ab.retail(i)and dD or dy end
function q.gearName(i,w)return S((ab.retail(i)and dE or cR[i.prof or 1]or cR[1])[w])end
local function aU(l)local h,e=l:match('^(%a+)(%d*)$');return h,tonumber(e)or 1 end
q.split=aU
function q.works(h)return bi[h]~=nil or at[h]~=nil end
function q.name(i,h)if h=='empty'then return g(false,'Empty space')end
if bi[h]then local k=ab.branchDef(i.prof or 1);return(b.ru and k[6]or k[7])[bi[h]]end
return S((at[h]or bg[h])[2])end
local dF={'ware','wear','furn','bread','tech'}local function cA(i)return ab.FORMATS[i.fmt][4]end
function q.rooms(i)if i.r then return i.r end
local w,r=aw(i.level or 1,1,5),{{}}if i.fmt==9 then r={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif ab.retail(i)then
local bK=dF[i.prof or 1]if bK=='tech'and b.year<1925 or i.fmt==1 and bK=='furn'then bK='ware'end
r[1][1]=bK.. 1
for K,B in ipairs(bS)do if#r[1]<w and B[1]~=bK and B[7]==1 then r[1][#r[1]+1]=B[1].. 1 end end
else for h=1,w do r[1][h]=({'a','b','c','a','b'})[h].. 1 end end
i.r=r
if not ab.retail(i)then i.ext=i.ext or w-1 end
q.sync(i)return r
end
function q.total(i)local w=0;for K,r in ipairs(q.rooms(i))do w=w+#r end;return w end
function q.sync(i)local w=0
for K,r in ipairs(i.r)do for K,l in ipairs(r)do if q.works(aU(l))then w=w+1 end end end
i.level=z(1,w);i.st=nil
end
function q.stats(i)local r=q.rooms(i)local t=A.Cities()[i.cid]local cj=t and t.class or 1
if i.st and i.st.y==b.year and i.st.cl==cj then return i.st end
local B,cQ=ab.FORMATS[i.fmt],q.gears(i)local l={y=b.year,cl=cj,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local br,cg={},{}for K,ag in ipairs(r)do for K,j in ipairs(ag)do
local h,e=aU(j)l.total=l.total+1
if q.works(h)then
local p,bx=cQ[e]or cQ[1],at[h]l.n=l.n+1
br[h]=(br[h]or 0)+1
if br[h]==1 then l.kinds=l.kinds+1 end
local ci=B[5]*B[6]*p[2]l.slots=l.slots+z(1,bJ(B[5]*p[1]))
l.cap=l.cap+ci
local cJ=ci*p[4]*z(0.35,1-0.09*(l.n-1))*(br[h]>1 and(bx and 0.6 or 0.9)or 1)if bx then cJ=cJ*bx[6]*(cj<bx[7]and 0.5 or 1)end
l.dem=l.dem+cJ
l.val=l.val+ci*(p[3]+(bx and bx[5]or 0))l.wear=l.wear+p[5]else cg[h]=(cg[h]or 0)+1 end
end end
local function f(h,_)return D(cg[h]or 0,_)end
l.val=ai(l.val/z(1,l.cap))+(ab.retail(i)and 0 or(l.kinds-1))+f('lab',2)l.dem=l.dem*(1+0.08*f('show',2)+0.05*f('dock',1))l.work=1+0.06*f('canteen',1)l.calm=1-0.33*f('canteen',1)l.wear=l.wear/z(1,l.n)*(f('fix',1)>0 and 0.5 or 1)
l.raw=1-0.05*f('store',2)l.del=f('dock',1)>0 and 0.5 or 1
l.power=f('power',1)>0
l.order=2*f('office',2)l.teams=ab.retail(i)and bJ(l.n/3)or l.n
l.keep=z(0,l.total-1)*z(1,ai(B[11]*0.25))i.st=l
return l
end
function q.line(i)local I,br={},{}for K,ag in ipairs(q.rooms(i))do for K,j in ipairs(ag)do local h=aU(j);if q.works(h)and not br[h]then br[h]=true;I[#I+1]=q.name(i,h)end end end
return table.concat(I,', ')end
local function bq(i)return b.person.cash+z(0,i.cash)end
local function dr(i,w,bL)if bq(i)<w then b.err=g(false,'You need ')..b.dollars(w)..g(false,' in the cash box and wallet together.');return false end
return M.tx(function()ab.payFrom(i,w);bL();q.sync(i);return true end)end
local function ed(i,h)if bi[h]then return 0.10+0.05*bi[h]end
return at[h]and at[h][4]or bg[h][5]end
function q.roomCost(i,h)return z(6,ai(cA(i)*ed(i,h)))end
function q.gearCost(i,e)return z(5,ai(cA(i)*q.gears(i)[e][6]))end
function q.setRoom(i,f,n,h)local ag=q.rooms(i)[f]if not ag or not ag[n]or not(q.works(h)or bg[h])then return false end
local b5=aU(ag[n])if b5==h then return false end
if at[h]and at[h][8]and b.year<at[h][8]then b.err=g(false,'Nobody sells that yet. Wait until ')..at[h][8]..g(false,'.');return false end
if q.works(b5)and not q.works(h)and q.stats(i).n<=1 then b.err=g(false,'This is the last place where the business earns.');return false end
return dr(i,q.roomCost(i,h),function()ag[n]=q.works(h)and h.. 1 or h end)
end
function q.setGear(i,f,n,e)local ag=q.rooms(i)[f]local h,b5=aU(ag and ag[n]or'empty')local p=q.gears(i)[e]if not q.works(h)or not p or b5==e then return false end
if b.year<p[7]then b.err=g(false,'No such equipment yet. Wait until ')..p[7]..g(false,'.');return false end
return dr(i,q.gearCost(i,e),function()ag[n]=h..e;i.cond=D(10,i.cond+1)b.log(g(false,'Business'),i.name..': '..b.lower(q.gearName(i,e))..', '..b.lower(q.name(i,h))..'.')end)end
function q.canAdd(i,f)local r=q.rooms(i)if q.total(i)>=q.limit(i)or i.b then return false end
if f==#r+1 then return f<=cP and q.limit(i)>2 end
return r[f]~=nil and#r[f]<(f==1 and cX or#r[f-1])end
function q.job(i,f)local w=q.total(i)local n=ai(cA(i)*0.36*(1+0.12*(w-1))*(f>1 and 1.15 or 1))local k=i.b
if k then return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=k.fl,mw=z(1,bJ(k.mw)),mat=0}end
return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=f,mw=z(3,ai(n*0.5/a1.wage(i.cid))),mat=ai(n*0.3)}end
function q.begin(ax,ap)local i=a1.firm(ax.fid)if not i or not i.b and not q.canAdd(i,ax.fl)then return false end
local a9=ap.crew and ax.mat or ap.first
if bq(i)<a9 then return false,g(false,'You need ')..b.dollars(a9)..'.'end
if ap.crew and ap.crew>(i.workers or 0)-a1.away(i)then return false,g(false,'There are no free workers.')end
return M.tx(function()ab.payFrom(i,a9)
local H={k='shop',f=i.id,fl=ax.fl,mw=ax.mw}if ap.crew then H.cw={f=i.id,n=ap.crew};H.w=a1.crewWeeks(ax.mw,ap.crew)else local dk=ap.price-ap.first;H.w=ap.weeks;H.ct={n=S(ap.name),p=ap.pace or ap.n,r=dk,q=bJ(dk/ap.weeks),d=ap.late,s=ap.scam,e=ap.early,t=ap.weeks}end
i.b=H
b.log(g(false,'Building'),i.name..g(false,': the extension has begun, weeks: ')..H.w..'.')return true
end)end
local function di(i,f,cM)local r=q.rooms(i)if f>1 and(not r[f-1]or#(r[f]or{})>=#r[f-1])then f=1 end
r[f]=r[f]or{}
r[f][#r[f]+1]=cM
q.sync(i)end
function q.grow(i)local r=q.rooms(i)if q.total(i)>=q.limit(i)then return false end
local bM={}for K,ag in ipairs(r)do for K,j in ipairs(ag)do bM[aU(j)]=true end end
local h=not bM.a and'a'or not bM.b and'b'or not bM.c and'c'or'a'
if ab.retail(i)then h='bread';for K,B in ipairs(bS)do if not bM[B[1]]and B[7]==1 then h=B[1];break end end end
for f=1,cP do if f==#r+1 or r[f]and#r[f]<(f==1 and cX or#r[f-1])then di(i,f,h.. 1);return true end end
end
function q.shrink(i)local r=q.rooms(i)if q.total(i)<2 then return end
local bG=r[#r]local h=aU(bG[#bG])if q.works(h)and q.stats(i).n<=1 then return end
table.remove(bG);if#bG==0 then r[#r]=nil end
q.sync(i)end
local function cL(K,aS)for K,i in ipairs(ab.firms)do
if i.b and i.cond>0 and a1.tick(i.cid,i.b,aS)then
di(i,i.b.fl,'empty');i.b=nil
i.lastEvent=g(false,'The extension is ready. Decide what it will be.')b.log(g(false,'Building'),i.name..g(false,': the extension is ready.'))if aS and not aS.stopReason then aS.stopReason=i.name..g(false,': the extension is ready.')end
end
end
end
local X={}function X.loaf(a,c)s({a,c,a,c-4,a+2,c-7,a+8,c-7,a+10,c-4,a+10,c,a,c});s({a+3,c-6,a+4,c-3});s({a+6,c-6,a+7,c-3})end
function X.sausage(a,c)for h=0,1 do Q(a+1+h*5,c-9,3,8)end;s({a,c-11,a+10,c-11})end
function X.apple(a,c)aA(a+4,c-3,3);s({a+4,c-6,a+6,c-9})end
function X.coat(a,c)s({a+3,c-10,a+7,c-10,a+10,c-6,a+8,c-5,a+8,c,a+2,c,a+2,c-5,a,c-6,a+3,c-10});s({a+5,c-10,a+5,c})end
function X.boot(a,c)Q(a+1,c-9,4,7);Q(a+1,c-3,9,3)end
function X.pot(a,c)Q(a+1,c-6,8,6);s({a-1,c-5,a+11,c-5});s({a+1,c-8,a+8,c-8,a+5,c-8,a+5,c-10})end
function X.ball(a,c)av(a+5,c-5,4);s({a+1,c-5,a+9,c-5})end
function X.bottle(a,c)for h=0,1 do ad(a+h*6,c-6,4,6);s({a+2+h*6,c-6,a+2+h*6,c-10})end end
function X.chair(a,c)s({a+1,c,a+1,c-10,a+2,c-10,a+2,c-5,a+8,c-5,a+8,c,a+7,c,a+7,c-4,a+2,c-4,a+2,c})end
function X.radio(a,c)ad(a,c-8,11,8);av(a+4,c-4,2);s({a+8,c-6,a+8,c-2})end
function X.watch(a,c)av(a+5,c-5,5);s({a+5,c-8,a+5,c-5,a+7,c-4})end
function X.cup(a,c)ad(a+1,c-5,6,5);s({a+7,c-4,a+9,c-4,a+9,c-1,a+7,c-1});s({a+3,c-7,a+4,c-10})end
function X.radiator(a,c)for h=0,3 do s({a+h*3,c,a+h*3,c-9,a+h*3+1,c-9,a+h*3+1,c})end;s({a,c-8,a+10,c-8});s({a,c-2,a+10,c-2})end
function X.tool(a,c)Q(a,c-10,9,4);Q(a+3,c-6,2,6)end
function X.roll(a,c)av(a+3,c-4,4);s({a+3,c-8,a+10,c-8,a+10,c,a+3,c})end
function X.crate(a,c)ad(a,c-9,10,9);s({a,c-9,a+10,c});s({a,c,a+10,c-9})end
function X.can(a,c)for h=0,1 do ad(a+h*6,c-8,5,8);Q(a+h*6,c-6,5,3)end end
function X.battery(a,c)ad(a,c-7,10,7);Q(a+1,c-9,3,2);Q(a+7,c-9,3,2);s({a,c-4,a+10,c-4})end
function X.wheel(a,c)av(a+5,c-5,5);aA(a+5,c-5,1)end
local function cC(a,m,c,aR,w,ee)local a0=14
w=D(w or 9,T((m-6)/a0))local f=a+m-w*a0
for h=0,w-1 do if(h+(ee or 1))%4~=0 then X[aR](f+h*a0,c-1)end end
s({f-2,c,a+m-2,c});s({f-2,c+1,a+m-2,c+1})
end
local bj={}bj[1]={function(a,m,t,e)s({a+6,e-28,a+10,t,a+18,t,a+22,e-28,a+6,e-28});ad(a+4,e-14,20,14);al(a+5,e-13,18,12,4)s({a+8,e-14,a+11,e-21,a+13,e-16,a+16,e-23,a+20,e-14})local p=a+D(m-18,44);Q(p-2,e-14,16,3);Q(p+2,e-11,7,5);Q(p-1,e-6,13,6);aC(p-10,e)
end,function(a,m,t,e)local k=D(m-18,40)ad(a+3,e-34,k,34);for h=1,T(k/5)-1 do s({a+3+h*5,e-32,a+3+h*5,e-13})end
Q(a+1,e-35,k+4,3);Q(a+1,e-14,k+4,4);dp(a+4,e-24,k-2,10,2);aC(a+k+11,e-1,true)end,function(a,m,t,e)local k=D(m-14,44)
Q(a+2,e-16,k,3);s({a+5,e-13,a+5,e,a+8,e-13});s({a+k-2,e-13,a+k-2,e,a+k-5,e-13})ad(a-1+6,e-21,k-2,4);s({a+22,e-21,a+32,e-33,a+37,e-30,a+28,e-21,a+26,e-23});aC(a+k+7,e)end,function(a,m,t,e)s({a+2,e,a+2,e-22,a+6,e-29,a+15,e-32,a+24,e-29,a+28,e-22,a+28,e,a+2,e});s({a+9,e-6,a+9,e-15,a+15,e-19,a+21,e-15,a+21,e-6,a+9,e-6});dp(a+10,e-14,10,7,2)
s({a+13,e-32,a+13,t});s({a+17,e-32,a+17,t})if m>56 then local p=a+m-20;s({p,e,p-2,e-8,p,e-17,p+14,e-17,p+16,e-8,p+14,e,p,e});s({p-1,e-5,p+15,e-5});s({p-1,e-12,p+15,e-12})end
aC(a+35,e)end,function(a,m,t,e)local k=D(m-6,54)Q(a+3,e-15,k,3);s({a+6,e-12,a+6,e});s({a+k,e-12,a+k,e})
for h=0,2 do av(a+22+h*5,e-20,4)end
s({a+k-6,e-15,a+k-6,e-28,a+k-14,e-32,a+k-18,e-26,a+k-11,e-26,a+k-14,e-32});aC(a+12,e-1,true)end,}bj[2]=function(a,m,t,e,k)local p=a+D(m-12,46)Q(a+2,t+5,m-6,2);av(a+14,t+6,6);av(a+14,e-20,6)s({a+8,t+6,a+8,e-20});s({a+20,t+6,a+20,e-20})
Q(a+5,e-13,40,4);Q(a+7,e-9,5,9);Q(a+37,e-9,5,9)ad(a+8,e-26,13,13)if k==2 then for h=0,4 do s({a+24+h*4,e-13,a+24+h*4,e-25})end;s({a+22,e-25,a+42,e-25})elseif k==3 then av(a+32,e-15,8);for h=0,5 do local f=h*1.05;s({a+32+8*math.cos(f),e-15+8*math.sin(f),a+32+10*math.cos(f+0.3),e-15+10*math.sin(f+0.3)})end
elseif k==4 then s({a+24,e-13,a+24,e-25,a+28,e-30,a+38,e-30,a+42,e-25,a+42,e-13});av(a+33,e-21,3);s({a+33,e-30,a+33,e-36,a+37,e-36})else Q(a+21,e-21,12,2);ad(a+33,e-24,8,11)end
if m>58 then aC(a+m-9,e)end
end
bj[3]=function(a,m,t,e,k)
local n=a+10
Q(n-3,e-38,6,34);Q(n-7,e-4,26,4);ad(n+3,e-37,15,10);Q(n+9,e-27,3,7);Q(n+2,e-15,18,3);av(n+22,e-32,4)if k==2 then al(n+4,e-36,13,8,2)elseif k==4 then av(n+11,e-18,5)else Q(n+7,e-19,8,4)end
if m>50 then aC(n+32,e-1,true)end
if m>70 then ad(a+m-14,e-22,12,22);s({a+m-14,e-15,a+m-2,e-15});s({a+m-14,e-8,a+m-2,e-8})end
end
bj[4]=function(a,m,t,e,k,aR)Q(a+2,e-14,m-5,2);Q(a+2,e-7,m-5,2)for h=0,T((m-8)/9)-1 do av(a+7+h*9,e-9,2)end
s({a+6,e-5,a+6,e});s({a+m-8,e-5,a+m-8,e})
for h=0,T((m-26)/17)do X[aR](a+4+h*17,e-15)end
local p=a+m-12
ad(p-4,t+6,12,8);s({p+2,t+14,p+2,t+22,p-5,e-26,p-8,e-22,p-5,e-26,p-1,e-23})end
local bV={}bV[1]=function(a,m,t,e,aR)local k=D(m-6,46)aC(a+k-8,e-10);ad(a+7,e-23,9,3);s({a+12,e-20,a+12,e-17})
Q(a+3,e-17,k,2);al(a+4,e-14,k-2,14,5);ad(a+4,e-15,k-2,15)end
bV[2]=function(a,m,t,e,aR)local k=D(m-5,62)aC(a+k-5,e-10);ad(a+k-22,e-25,10,8);s({a+k-22,e-25,a+k-19,e-29,a+k-12,e-29,a+k-12,e-25})ad(a+3,e-17,k,17);s({a+3,e-4,a+3+k,e-4})
for h=0,T((k-6)/15)-1 do X[aR](a+7+h*15,e-5)end
end
bV[3]=function(a,m,t,e,aR)local k=m-22
for G=0,1 do for h=0,T(k/14)-1 do X[aR](a+5+h*14,e-4-G*15)end;s({a+3,e-3-G*15,a+3+k,e-3-G*15})end
s({a+2,e,a+2,e-32,a+4+k,e-32,a+4+k,e})aC(a+m-7,e);s({a+m-17,e-11,a+m-15,e-4,a+m-11,e-4,a+m-10,e-11,a+m-17,e-11})
end
local aV={}function aV.store(a,m,t,e,l)for G=0,2 do for h=0,T((m-6)/13)-1 do if(h*2+G+l)%5~=0 and not(G==2 and h%2==1)then ad(a+3+h*13,e-12-G*13,12,12);s({a+3+h*13,e-7-G*13,a+15+h*13,e-7-G*13})end end end
end
aV.office=aM.DRAW.office
function aV.canteen(a,m,t,e,l)
for h=0,m>60 and 1 or 0 do local p=a+6+h*34;aC(p,e-1,true);Q(p+9,e-13,14,2);s({p+16,e-11,p+16,e});X.cup(p+11,e-14)end
s({a+m-12,e-20,a+m-3,e-20});en(a+T(m/2)-8,t+6,16,14)end
function aV.fix(a,m,t,e,l)aM.DRAW.work(a,m,t,e,l);if m>58 then aC(a+m-7,e)end
end
function aV.power(a,m,t,e,l)local n=a+18
av(n,e-18,15);av(n,e-18,12);aA(n,e-18,2)for h=0,2 do local f=h*1.05;s({n-12*math.cos(f),e-18-12*math.sin(f),n+12*math.cos(f),e-18+12*math.sin(f)})end
s({n,e-18,a+m-22,e-16});ad(a+m-24,e-23,20,14);Q(a+m-26,e-9,24,9);s({a+m-8,e-23,a+m-8,t});s({a+m-12,e-23,a+m-12,t})
end
function aV.lab(a,m,t,e,l)for h=0,m>62 and 1 or 0 do local p=a+4+h*36;s({p+12,e,p+17,e-14,p+22,e});s({p+8,e-12,p+24,e-32,p+28,e-28,p+12,e-8,p+8,e-12});s({p+14,e-16,p+22,e-26,p+23,e-21});aC(p+3,e)end
end
function aV.dock(a,m,t,e,l)ad(a+m-34,e-40,32,40);al(a+m-33,e-39,30,13,4)
X.crate(a+m-29,e-1);X.crate(a+m-17,e-1);X.crate(a+m-23,e-11);aC(a+m-44,e)if m>62 then X.crate(a+4,e-1);X.crate(a+4,e-11)end
end
function aV.show(a,m,t,e,l)ad(a+3,t+8,m-8,e-t-16);s({a+8,t+30,a+22,t+12});s({a+13,t+32,a+27,t+14})
X.coat(a+14,e-12);aA(a+19,e-25,2);s({a+19,e-12,a+19,e-9});X.chair(a+m-26,e-9);s({a+3,e-9,a+m-5,e-9})s({a+m-12,t+8,a+m-12,t+14,a+m-16,t+18,a+m-8,t+18,a+m-12,t+14})end
aV.empty=aM.DRAW.empty
local ah,dG=404,88
local a3
local function da(i)
local r=q.rooms(i)local aN=0
for K,ag in ipairs(r)do aN=z(aN,#ag)end
local ae=D(90,T(336/aN))local am=D(76,T((ah-dG-54)/#r))return r,aN,ae,am,240-T(aN*ae/2)end
local function bG(i,a,m,c,d8)if d8 then
local w=z(1,ai(m/45))
local l=m/w
local F=a+m-20
Q(F,c-60,11,60);Q(F-2,c-62,15,3)if i.cond>0 and not i.conserved then for h=0,2 do av(F+10+h*9,c-66-h*5,4+h)end end
aT({F-2,c-62,F+13,c-62,F+13,c,F-2,c})for h=0,w-1 do
local f=a+h*l
s({f,c,f,c-22,f+l,c,f,c});for p=1,3 do s({f+3,c-3-p*4,f+l*(1-(3+p*4)/22)-3,c-3-p*4})end
s({f+1,c-22,f+1,c});aT({f,c,f,c-22,f+l,c})end
Q(a-4,c-2,m+8,4)else
local k=D(m+6,150)local f=a+T((m-k)/2)ad(f,c-30,k,20);ad(f+2,c-28,k-4,16);s({f+10,c-10,f+10,c-4});s({f+k-10,c-10,f+k-10,c-4})Q(a-5,c-4,m+10,5);s({a-2,c-7,a+m+2,c-7})
end
end
local function dM(i)local r,aN,ae,am,aE=da(i)local bs=ab.retail(i)af.begin(0,84,479,424,1,0,0,ah)af.at(0,0)for f=#r,1,-1 do
local an=ah-(f-1)*am
local as=an-am
for n,j in ipairs(r[f])do
local a,h,w=aE+(n-1)*ae,aU(j)local l=i.id*3+f*5+n*3
local u,m,t,e=a+5,ae-9,as+4,an-5
if i.cond<5 then local p=a+8+l*7%(ae-24);s({p,as+4,p+5,as+12,p+1,as+18,p+7,as+27})end
if bi[h]then
local aR=dB[i.prof or 1][bi[h]]if w==1 then bj[1][i.prof or 1](u,m,t,e)elseif w==4 then bj[4](u,m,t,e,i.prof,aR)else bj[w](u,m,t,e,i.prof)end
if am>60 then cC(u+m-(w==4 and 30 or 44),w==4 and 14 or 44,t+18,aR,w==4 and 0 or 3,0)end
elseif at[h]then
bV[w](u,m,t,e,at[h][3])if w<3 then if am>58 then cC(u,m,t+14,at[h][3],9,l);end;cC(u,m,t+(am>58 and 29 or 14),at[h][3],9,l+2)end
else aV[h](u,m,t,e,l)end
if not bs then s({a+4,an-4,a+ae-4,an-4})else local d={};for p=0,T((ae-8)/8)do local L=a+4+p*8;for K,eq in ipairs({L,an-4,L,an-1,L,an-4})do d[#d+1]=eq end end;s(d)end
Q(a-(n==1 and 2 or 1),as,n==1 and 5 or 3,am)if n==#r[f]then Q(a+ae-2,as,5,am)end
Q(a-2,an-1,ae+5,3)if f==#r or n>#r[f+1]then Q(a-2,as-1,ae+5,4)end
aT({a,as,a+ae,as,a+ae,an,a,an})end
local bO=r[f+1]and#r[f+1]or 0
if f<#r and#r[f]>bO then local d,k=aE+bO*ae+4,aE+#r[f]*ae;s({d,as-9,k,as-9,k,as-2});s({d,as-5,k,as-5})end
end
bG(i,aE,#r[#r]*ae,ah-#r*am,not bs)if i.b then
local w=i.b.fl
local a=aE+#(r[w]or{})*ae+6
local c=ah-(w-1)*am
if a+46<478 then s({a,c,a,c-56});s({a+40,c,a+40,c-56});for h=1,3 do s({a-3,c-h*17,a+43,c-h*17})end;s({a,c,a+40,c-17,a,c-34,a+40,c-51});Q(a+8,c-22,16,4)end
end
s({14,ah,14,ah-62,24,ah-66,24,ah-62})af.tree(466,0,52)if aE>70 then if bs then af.tree(44,0,46,true)else local e=ah;aA(28,e-4,4);aA(58,e-4,4);ad(38,e-26,28,18);al(39,e-25,26,16,6);s({20,e-5,20,e-14,25,e-22,37,e-22,37,e-5,20,e-5})end end
s({0,ah+1,479,ah+1});s({0,ah+2,479,ah+2})af.hatch(0,ah+4,479,ah+4,470,ah+18,-9,ah+18,9)return af.tidy(16)end
local function aj(i)local t={i.id,i.cond<5 and 1 or 0,i.conserved and 1 or 0,b.year,i.b and i.b.fl or 0}for K,ag in ipairs(q.rooms(i))do t[#t+1]=table.concat(ag,',')end
return table.concat(t,';')end
function q.open(i)q.h=nil;for w,j in ipairs(ab.firms)do if j==i then ab.selIdx=w end end;b.err=nil;b.screen='plant'end
local function dn()local i=ab.firms[ab.selIdx];return q.has(i)and i or nil end
local function cB()local i=dn()
if not i then b.screen='business';return end
local r,aN,ae,am,aE=da(i)if q.h~=i.id then q.h,q.f,q.c,q.add=i.id,1,1,nil end
q.f=aw(q.f,1,#r);q.c=aw(q.c,1,#r[q.f])local bs=ab.retail(i)b.header(i.name,A.title(A.Cities()[i.cid])..g(false,' · rooms ')..q.total(i)..g(false,' of ')..q.limit(i)..g(false,' · equipment ')..i.cond..'/10')
local h=aj(i)if not a3 or a3.k~=h then a3={k=h,out=dM(i)}end
local d7=b.oy
b.oy=0
af.show(a3.out)if bs then b.bold(aE+T(#r[#r]*ae/2)-73,ah-#r*am-29,i.fmt==9 and g(false,'STORE')or g(false,'SHOP'),146,15,true)end
for f,ag in ipairs(r)do for n in ipairs(ag)do
local a,c=aE+(n-1)*ae,ah-f*am
if not q.add and f==q.f and n==q.c then for p=3,5 do b.box(a+p,c+p,ae-2*p,am-2*p)end end
b.hit(a,c,ae,am,function()q.f,q.c,q.add=f,n,nil end,'section '..f..':'..n)end end
if i.cond>0 then for f=1,#r+1 do if q.canAdd(i,f)then
local w=r[f]and#r[f]or 0
local a,c=aE+w*ae+(f==1 and 8 or T(ae/2)-18),ah-f*am+T(am/2)-18
if f==#r+1 then a,c=aE-46>4 and aE-46 or 6,z(88,ah-#r*am-38)elseif f==1 then a=D(438,a)end
d9(a,c,function()q.add=f end)end end end
b.oy=d7
local c=412
local l=q.stats(i)local V,e=aU(r[q.f][q.c])
if q.add and q.canAdd(i,q.add)then
local ax=q.job(i,q.add)b.bold(16,c,q.add==#r+1 and g(false,'A new floor')or q.add==1 and g(false,'An extension at the side')or g(false,'An extension on floor ')..q.add,448,21)b.wrap(g(false,'Contractors or your own workers build it. You decide what goes in when it is done.'),c+28,444,21,2)
b.btn(8,c+80,464,54,g(false,'Choose builders · about ')..b.dollars(a1.usual(i.cid,ax)),function()a1.tender(ax)end)else
b.bold(16,c,q.name(i,V)..(#r>1 and g(false,' · floor ')..q.f or''),448,21)local cH
if q.works(V)then
local p,B=q.gears(i)[e],ab.FORMATS[i.fmt]cH=q.gearName(i,e)..g(false,'. Places: ')..z(1,bJ(B[5]*p[1]))..g(false,', output up to ')..ai(B[5]*B[6]*p[2])..g(false,' a week.')..(at[V]and(A.Cities()[i.cid].class or 1)<at[V][7]and g(false,' The town is small, few buy.')or'')
else cH=bg[V]and b.upper(S(bg[V][4]))..'.'or g(false,'Bare walls and an echo. Decide what it will be.')end
b.wrap(cH,c+28,444,21,2)local dt=q.works(V)b.btn(8,c+80,dt and 228 or 464,54,V=='empty'and g(false,'What will it be?')or g(false,'Purpose'),function()q.mode='room';b.screen='plant_pick'end)
if dt then b.btn(244,c+80,228,54,g(false,'Equipment'),function()q.mode='gear';b.screen='plant_pick'end)end
end
if i.b then
local ds=i.b.st or i.b.cw and i.b.cw.n<1
b.text(16,c+146,ds and g(false,'The building has stopped.')or g(false,'Being built. Weeks left: ')..i.b.w..(i.b.ct and i.b.ct.r>0 and g(false,', still to pay ')..b.dollars(i.b.ct.r)or'')..'.',448,18)
if ds then b.btn(268,c+138,204,42,g(false,'Find people'),function()a1.tender(q.job(i,i.b.fl))end)end
else b.text(16,c+146,g(false,'Places for workers ')..l.slots..g(false,', price bonus $')..l.val..'.',448,18)end
local d4=(i.hasManager and({2,3,12})[i.mgrTier]or 1)+l.order
b.wrap(l.teams>d4 and g(false,'Too much for one: a third of the income is lost. Get a manager or an office.')or bs and g(false,'Different departments sell more than equal ones.')or g(false,'Different goods raise the price; the town buys less of the same.'),c+172,444,20,2)
b.btn(8,c+218,228,52,g(false,'To a trade fair'),function()if b.Trip then b.Trip.owner(i)end end)if bs then b.btn(244,c+218,228,52,g(false,'Cash and staff'),function()b.open('business',1)end)else b.btn(244,c+218,228,52,g(false,'Land around'),function()dJ.showFirm(i)end)end
b.bottom(function()b.open('business',1)end)end
local function bC()local i=dn()if not i then b.screen='business';return end
local ag=q.rooms(i)[q.f]local j=ag and ag[q.c]if not j then b.screen='plant';return end
local V,e=aU(j)local c0=b.go('plant')if q.mode=='gear'and q.works(V)then
b.header(g(false,'Equipment'),q.name(i,V))local c=78
for w,p in ipairs(q.gears(i))do
local dZ=b.year<p[7]b.card(8,c,464,116)b.bold(18,c+8,q.gearName(i,w),440,20)local I=ai((p[2]-1)*100)local t={}if I~=0 then t[#t+1]=g(false,'output ')..(I>0 and'+'or'')..I..'%'end
if p[1]<1 then t[#t+1]=g(false,'half the people')end
if p[3]>0 then t[#t+1]=g(false,'price +$')..p[3]end
if p[4]>1 then t[#t+1]=g(false,'buyers +')..ai((p[4]-1)*100)..'%'end
if p[5]>1 and#t<3 then t[#t+1]=g(false,'faster wear')end
b.wrap(#t>0 and b.upper(table.concat(t,', '))..'.'or g(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if w==e then b.text(18,c+84,g(false,'Installed now'),440,18)elseif dZ then b.text(18,c+84,g(false,'Available from ')..p[7]..g(false,''),440,18)
else b.btn(264,c+70,200,42,g(false,'Buy · ')..b.dollars(q.gearCost(i,w)),function()if q.setGear(i,q.f,q.c,w)then b.screen='plant'end end)end
c=c+124
end
b.wrap(g(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
b.bottom(c0);return
end
b.header(g(false,'What will it be?'),g(false,'cash and wallet: ')..b.dollars(bq(i)))local ak={}if ab.retail(i)then for K,B in ipairs(bS)do ak[#ak+1]={B[1],B[8]and b.year<B[8]and g(false,'from ')..B[8]..g(false,'')or(A.Cities()[i.cid].class or 1)<B[7]and g(false,'town too small')or B[5]>0 and g(false,'dearer by $')..B[5]or g(false,'bought daily')}end
else for K,h in ipairs({'a','b','c'})do ak[#ak+1]={h,g(false,'workshop')}end end
for K,h in ipairs(ab.retail(i)and dC or dz)do ak[#ak+1]={h,S(bg[h][3])}end
for G,B in ipairs(ak)do
local a,c=8+(G-1)%2*234,76+T((G-1)/2)*67
b.card(a,c,230,61,function()if B[1]==V or q.setRoom(i,q.f,q.c,B[1])then b.screen='plant'end end)
b.bold(a+10,c+7,q.name(i,B[1]),212,18)b.text(a+10,c+34,(B[1]==V and g(false,'now')or b.dollars(q.roomCost(i,B[1])))..' · '..B[2],212,16)end
b.bottom(c0)end
M.reg('plant',{reset=function()a3=nil;q.h=nil end,week_end=cL,extra=function()
local I={}for K,i in ipairs(ab.firms)do if i.r then I[i.id]={r=i.r,b=i.b,x=i.ext,d=i.deal}end end
return{f=I}end,setExtra=function(a)for K,i in ipairs(ab.firms)do local f=a.f and a.f[i.id];if f then i.r,i.b,i.ext,i.deal=f.r,f.b,f.x,f.d;q.sync(i)end end
end,
screens={plant=cB,plant_pick=bC},})
end
do
local b=M.V
local af=b.Iso
local T,D,z,ai,er=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.abs
local g=b.L
local s,aT=af.path,af.mark
local ac={}b.Pen=ac
local aD,aO,bB=math.sin,math.cos,math.pi
local b0,bN={},{}
function ac.show(aj,aE,as,bf,an,bL,bH)local I=b0[aj]if not I then
bH=bH or{0.5,0.5,0,0}af.begin(aE,as,bf,an,bH[1],bH[2],bH[3],bH[4]);af.at(0,0)local d2=af.lod;af.lod=0
bL()af.lod=d2
I=af.tidy(14);af.out={}b0[aj]=I;bN[#bN+1]=aj
if#bN>4 then b0[table.remove(bN,1)]=nil end
end
if b.dry then return end
af.show(I)end
function ac.forget()b0,bN={},{}end
local function bY(a,c,m,F)s({a,c,a+m,c,a+m,c+F,a,c+F,a,c});aT({a,c,a+m,c,a+m,c+F,a,c+F})end
local function cD(d,ej)
for K=1,ej or 2 do
local p,w={},#d
for h=1,w,2 do
local f,k=d[h],d[h+1];local n,B=d[h+2]or d[1],d[h+3]or d[2]local _=#p;p[_+1],p[_+2],p[_+3],p[_+4]=f*0.75+n*0.25,k*0.75+B*0.25,f*0.25+n*0.75,k*0.25+B*0.75
end
d=p
end
return d
end
local function al(d,a0,dh,au)
local cx,cs=1e9,-1e9
for h=2,#d,2 do cx=D(cx,d[h]);cs=z(cs,d[h])end
local bd,cq,c1={},false,0
local function I()if#bd>=4 then s(bd)end;bd={}end
for c=T(cx)+1,T(cs),a0 do
local a6,w={},#d
for h=1,w,2 do
local f,k,n,B=d[h],d[h+1],d[h+2]or d[1],d[h+3]or d[2]
if(k<=c)~=(B<=c)then a6[#a6+1]=f+(n-f)*(c-k)/(B-k)end
end
table.sort(a6)if#a6~=c1 then I()end
c1=#a6
for h=1,#a6-1,2 do
local f,k=a6[h],a6[h+1]if dh then f=f+(k-f)*(1-dh)*(1+(c*7%5-2)*0.12);if au then k=k-(k-f)*au end end
if k-f>=1 then
if cq then f,k=k,f end;cq=not cq
if#a6>2 then s({f,c,k,c})else local _=#bd;bd[_+1],bd[_+2],bd[_+3],bd[_+4]=f,c,k,c end
end
end
end
I()end
local function aa(d,V,dq)if dq then d=cD(d,dq)end
if V==1 then al(d,1)elseif V==3 then al(d,3,0.45)elseif V==4 then al(d,3)end
local p={};for h=1,#d do p[h]=d[h]end;p[#p+1]=d[1];p[#p+1]=d[2]s(p);aT(d)end
local function dg(a,c,f,k,w)local d={};w=w or 14;for h=0,w-1 do local j=h/w*2*bB;d[#d+1]=a+f*aO(j);d[#d+1]=c+(k or f)*aD(j)end;return d end
local function aA(a,c,r,V,k)aa(dg(a,c,r,k,r>60 and 44 or r>12 and 20 or 12),V or 1)end
local function cw(bf,an,be,bu,bv,a_,V)local B=z(1,((bu-bf)^2+(bv-an)^2)^0.5);local f,k=(bu-bf)/B,(bv-an)/B
aa({bf-f*be*0.6-k*be,an-k*be*0.6+f*be,bu+f*a_*0.6-k*a_,bv+k*a_*0.6+f*a_,bu+f*a_-0,bv+k*a_,bu+f*a_*0.6+k*a_,bv+k*a_*0.6-f*a_,bf-f*be*0.6+k*be,an-k*be*0.6-f*be},V)
end
local function ef(a,c,m,F,a0)for f=a0,m+F-1,a0 do s({a+D(f,m),c+z(0,f-m),a+z(0,f-F),c+D(f,F)})end
end
local function d0(a,c,m,F,a0)af.hatch(a,c,a,c+F,a+m,c+F,a+m,c,a0 or 3)end
ac.box,ac.shape,ac.ball,ac.limb,ac.slope,ac.lines,ac.oval,ac.soft,ac.path,ac.mark=bY,aa,aA,cw,ef,d0,dg,cD,s,aT
function ac.solid(a,c,m,F)aa({a,c,a+m,c,a+m,c+F,a,c+F},1)end
function ac.tree(a,c,l,dU)af.tree(a+c,c-a,l,dU)end
function ac.man(a,e,F,H)H=H or{}local h=F/100
local function u(f)return a+f*h end
local function v(k)return e-k*h end
local B,bl=H.face or 1,H.coat or 1
local bX=H.arms or{15,46,-15,46}local function dj(cF,b_,C,V)local dc,dd=(cF+b_)/2+(b_>=cF and 3 or-3),(74+C)/2-5
aA(u(b_),v(C),z(1,3.4*h),2);cw(u(dc),v(dd),3.8*h,u(b_),v(C),3*h,V);cw(u(cF),v(73),4.8*h,u(dc),v(dd),4*h,V)end
if H.hold then H.hold(u,v,h)end
dj(9*B,bX[1]*B,bX[2],bl)local C=89
if H.hat=='cap'then aa({u(-8),v(C+3),u(-7),v(C+9),u(0),v(C+11),u(7),v(C+9),u(8),v(C+4),u(8+5*B),v(C+3),u(-8+5*D(0,B)),v(C+3)},1)elseif H.hat=='bowler'then aa({u(-12),v(C+3),u(12),v(C+3),u(12),v(C+5),u(7),v(C+5),u(6),v(C+11),u(-6),v(C+11),u(-7),v(C+5),u(-12),v(C+5)},1)
elseif H.hat=='top'then aa({u(-12),v(C+3),u(12),v(C+3),u(12),v(C+5),u(7),v(C+5),u(7),v(C+18),u(-7),v(C+18),u(-7),v(C+5),u(-12),v(C+5)},1)elseif H.hat=='helm'then aa({u(-9),v(C+2),u(9),v(C+2),u(8),v(C+8),u(1),v(C+12),u(0),v(C+16),u(-1),v(C+12),u(-8),v(C+8)},3)
elseif H.hat=='scarf'then aa({u(-8),v(C-8),u(-9),v(C+4),u(0),v(C+10),u(9),v(C+4),u(8),v(C-8),u(5),v(C-2),u(5),v(C+3),u(-5),v(C+3),u(-5),v(C-2)},4)elseif H.fem then aa({u(-9),v(C-6),u(-9),v(C+5),u(-3),v(C+10),u(4),v(C+10),u(9),v(C+5),u(9),v(C-6),u(6),v(C-2),u(5),v(C+4),u(-5),v(C+4),u(-6),v(C-2)},1)
else aa({u(-8),v(C),u(-7),v(C+7),u(0),v(C+10),u(7),v(C+7),u(8),v(C),u(5),v(C+4),u(-5),v(C+4)},1)end
if H.back then aA(u(0),v(C),7.4*h,1)else
if F>=60 then s({u(2*B-3),v(C),u(2*B-1),v(C)});s({u(2*B+2),v(C),u(2*B+4),v(C)});s({u(2*B),v(C-4),u(2*B+3),v(C-4)})end
aA(u(0),v(C),7.4*h,2,8*h)end
if bl~=2 and F>=56 and not H.back then aa({u(-3),v(80),u(3),v(80),u(1),v(66),u(0),v(64)},2)end
if H.belt then aa({u(-9),v(53),u(9),v(53),u(9),v(50),u(-9),v(50)},bl==1 and 2 or 1)end
if H.fem then aa({u(-9),v(78),u(9),v(78),u(8),v(60),u(15),v(16),u(-15),v(16),u(-8),v(60)},bl)
else aa({u(-10),v(78),u(10),v(78),u(11),v(60),u(11),v(44),u(-11),v(44),u(-11),v(60)},bl)end
local d1=H.legs or(bl==1 and 4 or 1)local ei=H.step and 7 or 0
for l=-1,1,2 do local aG=l*(5+ei)aa({u(aG-3),v(3),u(aG+3+4*z(0,B)),v(3),u(aG+3+4*z(0,B)),v(0),u(aG-3-4*z(0,-B)),v(0),u(aG-3-4*z(0,-B)),v(3)},1)
aa({u(l*5-4.4),v(H.fem and 17 or 45),u(l*5+4.4),v(H.fem and 17 or 45),u(aG+3.4),v(3),u(aG-3.4),v(3)},H.fem and 2 or d1)end
dj(-9*B,bX[3]*B,bX[4],bl)end
function ac.house(a,e,l,ao)local m,B,F,r=l,l*0.6,l*(ao and 0.9 or 0.45),l*0.42
aa({a-m*0.24,e-F*0.2-1,a-m*0.24,e,a-m*0.08,e,a-m*0.08,e-F*(ao and 0.35 or 0.7),a-m*0.24,e-F*(ao and 0.35 or 0.7)},1)
for i=0,ao and 2 or 0 do for h=0,1 do local f,k=a-m*0.5+m*(0.12+h*0.5),e-F*(ao and 0.42+i*0.2 or 0.75);if not(i==0 and h==0 and not ao)then bY(f,k,m*0.16,l*0.13)end end end
bY(a+m*0.2,e-F-r-l*0.16,l*0.1,r*0.7)local f,k,n=a-m*0.56,a+m*0.5,e-F
aa({f,n,f+B*0.35,n-r,k+B*0.1,n-r,k,n},4)
af.hatch(k,n,k+B*0.5,n-3,k+B*0.5,e-3,k,e,3);s({k,e,k+B*0.5,e-4,k+B*0.5,n-4,k+B*0.1,n-r});aT({k,e,k+B*0.5,e-4,k+B*0.5,n-4,k+B*0.1,n-r,k,n})bY(a-m*0.5,n,m,F)end
function ac.water(a,c,f,k)for h=-1,1 do s({a-f*0.5+h*5,c+h*k*0.42,a+f*0.4+h*4,c+h*k*0.42})end;aa(cD({a-f,c+2,a-f*0.5,c-k,a+f*0.4,c-k*0.8,a+f,c-2,a+f*0.6,c+k,a-f*0.5,c+k*0.8}),2)end
function ac.wheat(a,c)local d={};for h=-1,1 do local f=a+h*8;for p,L in ipairs({f,c,f,c-15,f-3,c-19,f,c-12,f+3,c-18,f,c-9,f-4,c-14,f,c-7,f,c})do d[#d+1]=L end end;s(d)end
function ac.hill(a,c,m,F)local d={};for h=0,8 do local t=h/8;d[#d+1]=a-m+2*m*t;d[#d+1]=c-F*aD(bB*t)end;for h=5,7 do local t=h/8;local f,k=a-m+2*m*t,c-F*aD(bB*t);s({f,k+2,f+4,k+F*0.55});s({f-5,k+1,f,k+F*0.6})end;s(d);aT(d)end
function ac.lamp(a,e,F)aa({a-7,e-F,a+7,e-F,a+5,e-F+14,a-5,e-F+14},2);aa({a-9,e-F,a,e-F-7,a+9,e-F},1)for h=0,6 do local f=bB*(0.1+h*0.8/6);s({a+aO(f)*14,e-F+8+aD(f)*12,a+aO(f)*30,e-F+8+aD(f)*26})end
ac.solid(a-1.5,e-F+14,3,F-14);ac.solid(a-5,e-5,10,5)
end
local cY={{false,'It failed'},{false,'Done, without shine'},{false,'Well done'},{false,'Brilliant!'}}function ac.seal(bt,eo)local a,c=240,190
ac.show('seal'..bt,60,92,420,290,function()if bt==0 then
for j=-1,1,2 do local f=a+j*40
for h=0,4 do s({f-24,c-46+h*20+j*3,f+24,c-46+h*20+j*3})end
local bn,df=a+j*9,a+j*78
aa({df,c-72+j*4,bn+j*4,c-72-j*4,bn-4,c-50,bn+5,c-30,bn-5,c-8,bn+6,c+14,bn-4,c+36,bn+3,c+66,df,c+70+j*4},j>0 and 3 or 2)
end
return
end
for p=0,5 do s({a-19,c-8+p,a-6,c+8+p,a+22,c-22+p})end
aT({a-20,c-8,a-6,c+14,a+23,c-22,a+22,c-16});aT({a-20,c-9,a-5,c+6,a-6,c+14})aA(a,c-2,33,2);aA(a,c-2,37,1)if bt==3 then aA(a,c-2,43,2)end
if bt>=2 then for j=-1,1,2 do for h=0,8 do
local f=bB*(0.42-h*0.12);local ba,bb=a+j*aO(f)*60,c-2+aD(f)*60
local el,L=-aD(f)*j,-aO(f)*-1
local aP,aQ=j*(aO(f)*0.55+aD(f)*0.85),aD(f)*0.55-aO(f)*0.85
aa({ba,bb,ba+aP*9-aQ*5,bb+aQ*9+aP*5,ba+aP*21,bb+aQ*21,ba+aP*9+aQ*5,bb+aQ*9-aP*5},j*(el+L)>0 and 1 or 3,1)
aP,aQ=j*(-aO(f)*0.5+aD(f)*0.8),-aD(f)*0.5-aO(f)*0.8
aa({ba,bb,ba+aP*7-aQ*4,bb+aQ*7+aP*4,ba+aP*15,bb+aQ*15,ba+aP*7+aQ*4,bb+aQ*7-aP*4},1,1)end end end
for j=-1,1,2 do aa({a+j*4,c+36,a+j*26,c+30,a+j*40,c+84,a+j*27,c+78,a+j*20,c+90},j>0 and 4 or 2)end
if bt==3 then for h=0,35 do local f=h*bB/18;local r,l=h%2==0 and 92 or 100,h%2==0 and 112 or 106;if aD(f)<0.75 then s({a+aO(f)*r,c+aD(f)*r*0.9,a+aO(f)*l,c+aD(f)*l*0.9})end end end
end)b.bold(10,296-b.oy,eo or g(cY[bt+1][1],cY[bt+1][2]),460,30,true)
end
local ar={over=nil,seen={}}b.Rules=ar
local bT={}ar.PAGE=bT
function ar.add(aj,d5,...)bT[aj]={d5,...}end
function ar.page(aj,c)local cT={{false,'The aim'},{false,'How to play'},{false,'How it ends'}}
local r=bT[aj]for h=2,#r do
b.bold(16,c,g(cT[h-1][1],cT[h-1][2]),448,22);b.ink(16,c+30,60,2)c=b.wrap(g(r[h][1],r[h][2]),c+36,444,24)+12
end
return c
end
function ar.gate(aj)local r=bT[aj]if ar.seen[aj]and ar.over~=aj then return false end
b.header(g(r[1][1],r[1][2]),g(false,'the rules'))ar.page(aj,84)b.btn(8,600,464,70,g(false,'I see'),function()ar.seen[aj]=1;ar.over=nil;b.dirty=true end)return true
end
function ar.mark(aj,a,c,bL)a,c=a or 440,c or 67
b.cut(a,c,30,28);b.box(a,c,30,28);b.bold(a,c+3,'?',30,20,true)
b.hit(a,c,30,28,bL or function()ar.over=aj end,'?')end
M.reg('art',{reset=function()ar.over,ar.seen=nil,{}end,extra=function()return ar.seen end,setExtra=function(a)ar.over,ar.seen=nil,a or{}end,})
end
do
local b=M.V
local P,aI,bW,dK=b.Scene,b.Jobs,b.Transit,b.Week
if not(P and aI and bW)then return end
local T,D,z,ai,aw=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.clamp
local g=b.L
local A,bR,bw,Y=b.World,b.Civic,b.Know,b.Hero
local R=P.dice
local function S(L)return g(L[1],L[2])end
local function U()return b.elapsed or 0 end
local y={cur=nil,next=21,no=0,road=0,work=14,count=0}b.Trip=y
function y.away()local n=y.cur;return n~=nil and A.S(b.hero)==n.c end
function y.hotel(E)local n=y.cur;if b.Runs and b.Runs.cur and b.Runs.cur.at and E==b.Runs.cur.to then return true end;return n~=nil and E~=nil and E==n.c and U()<=n.e+1 end
local function ay()local n=y.cur;return n and z(0,n.e-U())or 0 end
local a8={work={{false,'to another plant'},{false,'They are starting a new shop and need someone who has seen one run.'},5},
study={{false,'on a course'},{false,'They teach new methods, feed you in a canteen and give a mark at the end.'},8},fair={{false,'to a trade fair'},{false,'Pavilions, a band and people with cards. Show the goods and look at what others have.'},4},
audit={{false,'on an inspection'},{false,'The papers there do not add up. Sort it out quietly.'},5},aid={{false,'to help out'},{false,'They are short of hands: many sick and few doctors.'},6},
}y.KIND=a8
local dH={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local b9={{{false,'Take their machine apart'},4,22,3,4,{craft=2},{false,'One part was left over. The machine runs faster.'},{stress=6},{false,'Seven parts were left over. The whole shop put it back by evening.'},'work'},
{{false,'Tea with the local foremen'},2,6,2,5,'pal',{false,'By the third glass they told you what the drawings leave out.'},{mood=4},{false,'They talked about fishing. Useful too.'},'work'},
{{false,'Stay for the night shift'},6,34,3,0,{stress=8},{false,'A plant is more honest at night. You found where the steam escapes.'},nil,nil,'work'},{{false,'Argue with the chief engineer'},2,10,4,4,{fame=2,mood=6},{false,'He took off his glasses, wiped them and said: "Do it."'},{stress=10,p=-1},{false,'He was right. All three shifts heard about it.'},'work'},
{{false,'Write everything down'},5,14,2,0,{craft=2},{false,'The notebook ran out, so you went on writing on your cuff.'},nil,nil,'study'},{{false,'An evening in the reading room'},4,12,2,4,{craft=2},{false,'The right book was in the wrong place. A better one stood next to it.'},{energy=-4},{false,'You fell asleep on the contents page. The librarian covered you with a newspaper.'},'study'},
{{false,'Ask the professor a question'},1,6,3,4,{fame=1,mood=6},{false,'The professor paused and said: "Now that is the subject."'},{stress=6},{false,'The answer was on page four. Everybody else was on page ninety.'},'study'},
{{false,'Help the one at the next desk'},3,8,2,5,'pal',{false,'You explained it and finally understood it yourself.'},{mood=4},{false,'Now you both do not understand.'},'study'},
{{false,'Walk round every pavilion'},4,18,2,0,{mood=8},{false,'You saw a machine that peels potatoes, and potatoes running away from it.'},nil,nil,'fair'},
{{false,'Stand at your own stall'},5,20,3,5,{fame=2},{false,'By noon there is a crowd. Somebody even bought the sample and the chair.'},{stress=5},{false,'Two people came up. They asked where the beer was.'},'fair'},
{{false,'Hand out cards'},2,8,2,5,'pal',{false,'One card came back with an address on the other side.'},{mood=-2},{false,'Children played a game with your cards. It was a high-scoring one.'},'fair'},
{{false,'Peek at the neighbours\' novelty'},2,8,4,6,{craft=3},{false,'The wind lifted the cover for exactly a minute. It was enough.'},{p=-2,stress=8},{false,'You were asked to leave. Very politely, by two men.'},'fair'},
{{false,'Go through every invoice'},5,16,2,4,{craft=2},{false,'The same sack was bought six times.'},{stress=6},{false,'Dust, sneezing, nothing. At least the shelf is tidy now.'},'audit'},
{{false,'Count the sacks in the store'},4,22,2,0,{mood=2},{false,'Two hundred on paper, a hundred and forty in the store and one surprised cat.'},nil,nil,'audit'},
{{false,'Get the storekeeper talking'},2,6,3,5,'pal',{false,'He had waited four years for that question.'},{stress=4},{false,'He is deaf. Or very clever.'},'audit'},{{false,'Take the envelope and see nothing'},1,2,-4,0,'bribe',{false,'The envelope is light, the heart is heavy.'},nil,nil,'audit'},
{{false,'See the whole queue'},6,28,3,0,{fame=3,craft=2},{false,'The last one in was the watchman. Just to talk.'},nil,nil,'aid'},{{false,'Visit the far farms'},5,22,3,2,{trust=3,mood=6},{false,'They paid in eggs, honey and their word.'},{health=-4},{false,'The road was washed out. The patients helped you back.'},'aid'},
{{false,'Teach the local nurses'},3,12,2,5,'pal',{false,'A day later they were correcting you.'},{mood=2},{false,'They knew it all. What they lacked was bandages.'},'aid'},
{{false,'Wander about the strange town'},2,6,0,0,{stress=-12,mood=8},{false,'You got lost exactly as much as you wanted to.'},nil,nil},{{false,'Postcards and presents for home · $4'},1,2,0,0,'gift',{false,'The shopkeeper chose for you. His taste is better.'},nil,nil},
}y.ACT=b9
local cW={{false,'engineer'},{false,'foreman'},{false,'bookkeeper'},{false,'buyer'},{false,'laboratory assistant'}}local function cl(f,k)local bf,an=A.xy(A.Cities()[f].cells[1]);local bu,bv=A.xy(A.Cities()[k].cells[1])
return z(1,math.abs(bf-bu)+math.abs(an-bv))end
local function cu(f,k)local aW
for K,b4 in ipairs(bW.listTickets(f,k))do if b4.hours>0 and b4.seats>=0 and(not aW or b4.hours<aW)then aW=b4.hours end end
return aw(aW or ai(cl(f,k)*0.6),2,30)
end
y.hours=cu
function y.place(au,V)local dW=A.Cities()[au]local ak={}for E,t in ipairs(A.Cities())do
if E~=au and not t.ghost and t.country==dW.country then
local J=V=='work'and(t.now or 0)>0 or V=='study'and t.services and t.services[2]and t.services[2].open>0
or V=='fair'and t.class>=2 or V=='audit'or V=='aid'if J then ak[#ak+1]={E,cl(au,E)-t.class*(V=='fair'and 14 or 3)+R(16)}end
end
end
if#ak==0 then return nil end
table.sort(ak,function(f,k)return f[2]<k[2]end)return ak[R(D(3,#ak))][1]
end
local function d6()local G,d=aI.current,b.person
if not G or y.cur or U()<y.next or(G.weeksWorked or 0)<3 or(d.illness or 0)>0 or A.S(b.hero)~=G.cid then return false end
if(b.Politics and b.Politics.mayorCid>0)or(G.tier or 1)<2 and R(4)>1 then return false end
local cv=dH[aI.role(G.roleId)[2]]if not cv then return false end
local h=cv[R(#cv)]local E=y.place(G.cid,h)if not E then return false end
y.next=U()+75+R(60)return P.push('trip_offer',{c=E,k=h,m=z(2,ai(G.weeklyPay*0.06)),n=a8[h][3]+R(3)})
end
local function bZ(E,V,aX,dP,co)local au=A.S(b.hero)local F=cu(au,E)y.cur={c=E,h=au,k=V,s=U(),e=U()+aX+T(F/20),p=0,n=5+T(aX/2),d=-1,u={},f=co,m=dP}local G=aI.current
if G and not co then G.leaveUntil=y.cur.e+4 end
y.quiet=true
local J=bW.ride(F,'ride',A.Cities()[E].cells[1])y.quiet=nil
if not J then y.cur=nil;return false end
y.cur.e=U()+aX
if G and not co then G.leaveUntil=y.cur.e+4 end
b.Items.syncHousing()b.log(g(false,'Business trip'),A.title(A.Cities()[E])..', '..S(a8[V][1])..g(false,', days: ')..aX..'.')
return true
end
y.go=bZ
function y.shift()local n,G,d=y.cur,aI.current,b.person
if not n or U()>n.e then return 0 end
if G and not n.f then G.lastShiftDay=U();G.shiftsDone=(G.shiftsDone or 0)+1 end
if n.d~=U()then n.p=n.p+1;d.energy=z(0,d.energy-14)end
d.cash=d.cash+(n.m or 0)return 1
end
function y.act(Z)local n,f,d=y.cur,b9[Z],b.person
if not n or not y.away()or n.u[Z]then return false end
if U()>n.e then b.err=g(false,'Time is up, go home.');return false end
if d.energy<f[3]+4 then b.err=g(false,'Not enough energy. Sleep on it.');return false end
if f[6]=='gift'and d.cash<4 then b.err=g(false,'You need $4.');return false end
if not dK.spend(f[2]*60)then return false end
return M.tx(function()n.u[Z]=1
d.energy=z(0,d.energy-f[3])local J=f[5]==0 or R(12)<=(d.stats[f[5]]or 5)+2
local aG,cG,bp=J and f[6]or f[8],J and f[7]or f[9],J and f[4]or 0
local l=S(cG)local dO=aI.current and aI.current.craftId or 11
if aG=='pal'then
local w=bR.mayor({originId=n.c*31+Z*7+U()})bw.addContact(w,S(cW[R(#cW)]),n.c,14)l=l..g(false,' A new acquaintance: ')..w..'.'elseif aG=='bribe'then
local w=8+R(10);d.cash=d.cash+w;d.mood=z(0,(d.mood or 60)-8);l=l..' +$'..w..'.'if R(100)<=25 and b.EduLaw then b.EduLaw.openCase(n.c,g(false,'A bribe at an inspection'),90,14,3);l=l..g(false,' You were seen.')end
elseif aG=='gift'then d.cash=d.cash-4;n.g=1
elseif aG then
local j={}for h,L in pairs(aG)do if h=='p'then bp=L elseif h=='craft'then j.craft={dO,L}else j[h]=L end end
l=l..' '..P.fx(d,j,{})end
if bp~=0 then n.p=z(0,n.p+bp);if bp>0 then n.d=U()end end
y.msg=l..(bp~=0 and g(false,' Task: ')..(bp>0 and'+'or'')..bp..'.'or'')
return true
end)end
function y.grade()local n=y.cur;local p=n.p/n.n;return p<0.6 and 1 or p<1 and 2 or p<1.5 and 3 or 4 end
local function dT()local n,G,d=y.cur,aI.current,b.person
local e=y.grade()y.cur,y.msg=nil,nil
y.count=y.count+1
local l=''
if n.g then
for K,h in ipairs(bw.contacts)do if h.cid==n.h then h.trust=aw((h.trust or 20)+3,0,100)end end
if b.Family and b.Family.p then b.Family.p.love=D(100,(b.Family.p.love or 50)+6)end
d.mood=aw((d.mood or 60)+4,0,100)l=g(false,' The presents were welcome.')
end
if n.f then
for K,i in ipairs(b.Biz.firms)do if i.id==n.f then
local _=({1,1.12,1.25,1.4})[e]if _>1 then i.deal={m=_,w=8};l=l..g(false,' Orders: sales +')..ai((_-1)*100)..g(false,'% for eight weeks.')end
end end
elseif G then
local cz=ai(G.weeklyPay*({0,0.1,0.25,0.45})[e])if cz>0 then d.cash=d.cash+cz;l=l..g(false,' Bonus $')..cz..'.'end
local cI=({0,1,3,6})[e]+(n.k=='study'and e>1 and 3 or 0)if cI>0 then Y.gainCraft(d,G.craftId or 3,cI);l=l..' '..Y.craftName(G.craftId or 3)..' +'..cI..'.'end
if e==4 or e==3 and n.k=='study'then
d.hasRec=true
if(G.raises or 0)<6 then G.basePay=(G.basePay or G.weeklyPay)+(e==4 and 3 or 2);G.raises=(G.raises or 0)+1;G.weeklyPay=aI.effectivePay(d,G.basePay,G.craftId or 3);l=l..g(false,' Your pay is now $')..G.weeklyPay..g(false,' a week.')end
elseif e==1 then d.stress=D(100,(d.stress or 0)+10);y.next=U()+90 end
G.leaveUntil=0
end
b.log(g(false,'Business trip'),({g(false,'Back with nothing.'),g(false,'It went as usual.'),g(false,'The job is done.'),g(false,'A brilliant trip.')})[e])
P.push('trip_end',{c=n.c,g=e,m=l})end
function y.back()local n=y.cur
if not n then return false end
return M.tx(function()local E=A.S(b.hero)y.quiet=true
local J=E==n.h or bW.ride(cu(E or n.c,n.h),'ride',A.Cities()[n.h].cells[1])y.quiet=nil
if not J then return true end
dT();b.Items.syncHousing()b.screen=P.q[1]and'scene'or'place'return true
end)end
function y.owner(i)local au,d=A.S(b.hero),b.person
if y.cur then b.err=g(false,'You are on a trip already.');return false end
if not au or au~=i.cid then b.err=g(false,'The samples are in the firm\'s store: go there first.');return false end
if i.deal then b.err=g(false,'Orders from the last fair are not done yet.');return false end
local E=y.place(au,'fair')if not E then b.err=g(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local a9=14+ai(cl(au,E)*1.2)+4*a8.fair[3]
b.confirm(g(false,'Take the goods to a trade fair?'),A.title(A.Cities()[E])..g(false,', days: ')..a8.fair[3]..g(false,'. Tickets, a stall and a hotel: ')..b.dollars(a9)..g(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if d.cash+z(0,i.cash)<a9 then b.err=g(false,'You need ')..b.dollars(a9)..'.';return end
aI.guardLeaveTown(A.Cities()[E].cells[1],function()M.tx(function()b.Biz.payFrom(i,a9);if bZ(E,'fair',a8.fair[3],0,i.id)then b.screen='mission'end;return true end)end)
end,g(false,'Go'))end
P.add({trip_offer={must=true,t={false,'A business trip'},x={false,'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
o=function(K,f)local h=a8[f.k]return{{{'Ехать '..S(h[1])..' · дней '..f.n..', по $'..f.m,'Go '..(h[1][2]or'')..' · '..f.n..' days, $'..f.m..' each'},function()y.no=0;if not bZ(f.c,f.k,f.n,f.m)then return false end;if b.person.alive then b.screen='scene'end;return S(h[2])end,{false,'You have arrived. Your tasks are under "Place".'}},
{{false,'Ask for a bigger allowance'},function(d)if R(12)<=(d.stats[5]or 5)+1 then f.m=f.m+z(1,ai(f.m*0.6))else d.stress=D(100,(d.stress or 0)+4)end
if not bZ(f.c,f.k,f.n,f.m)then return false end;if d.alive then b.screen='scene'end;return g(false,'The allowance: $')..f.m..'. '..S(h[2])end,{false,'You bargained and went.'}},
{{false,'Refuse'},function(d)y.no=y.no+1;y.next=U()+45*y.no;d.stress=D(100,(d.stress or 0)+3);return y.no>1 and g(false,'They wrote it down. You will be asked less often.')or''end,{false,'The director\'s nephew went. They lost both him and the suitcase.'}},
}end},trip_end={must=true,quiet=true,t={false,'Home again'},x={false,'The town of {c} is behind the carriage window. {m}'},more=nil,o=function(K,f)return{{({{false,'Say nothing about it'},{false,'Tell it in two words'},{false,'Tell it over supper'},{false,'Tell it for a week'}})[f.g],{mood=f.g*3,stress=-4},({{false,'They only asked about the weather. It was good.'},{false,'"Fine," you said. They understood.'},{false,'Everyone listened. Even the kettle.'},{false,'By Friday the story had grown a bear.'}})[f.g]}}end},
road_chess={t={false,'A fellow traveller with chess'},x={false,'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
o={{{false,'Play'},function(d,f)local J=R(12)<=(d.stats[4]or 5)+1;return P.fx(d,{mood=J and 10 or 5,stress=-8},f)..(J and g(false,' You took the thimble. The old man raised his hat.')or g(false,' Checkmated by a salt cellar.'))end},{{false,'Ask about his life'},{trust=3,mood=6},{false,'He has travelled this road forty times and never once looked out of the window.'}},{{false,'Sleep'},{energy=10},{false,'You dreamt you were a knight.'}}}},
road_cards={t={false,'Merry company'},x={false,'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
o={{{false,'Play · $6'},function(d,f)if d.cash<6 then b.err=g(false,'You need $6.');return false end;local J=R(10)<=2;return P.fx(d,{cash=J and 14 or-6},f)..(J and g(false,' They did not expect it. You got off early.')or g(false,' Five aces. You saw all five.'))end},{{false,'Call the conductor'},{fame=2,stress=3},{false,'The conductor sat down as the fourth.'}},{{false,'Turn to the window'},{mood=2},{false,'In the window there are a field, a cow and no tricks.'}}}},
road_child={t={false,'Somebody\'s child'},x={false,'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
o={{{false,'Look for the mother'},{energy=-12,trust=5,fame=3,mood=8},{false,'You found her in the dining car. She was looking for him there.'}},{{false,'Feed him a pie and wait · $1'},{cash=-1,mood=10},{false,'The mother came. The boy introduced you as an old friend.'}},{{false,'Hand him to the guard'},{stress=3},{false,'The guard sighed and took out a second mug.'}}}},
road_stop={t={false,'Not moving'},x={false,'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
o={{{false,'Go and clear the way'},{energy=-20,fame=3,mood=6},{false,'It was the sleeping signalman. You cleared him too.'}},{{false,'Make tea for everybody'},{trust=4,mood=6,stress=-5},{false,'By the time you left, the carriage was one family. A rather loud one.'}},{{false,'Quarrel with the train master'},{stress=6},{false,'He agreed with everything. The train stayed where it was.'}}}},
road_case={t={false,'The wrong suitcase'},x={false,'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},o={{{false,'Take it back to the station'},{mood=8,fame=3,energy=-6},{false,'The violinist wept and hugged the tortoise. You got tickets and your own case.'}},{{false,'Sell the tailcoat'},{cash=11,mood=-6},{false,'You let the tortoise go. It left without looking back, by evening.'}}}},
road_song={t={false,'A song to the bend'},x={false,'Your companion sings. Loudly, and always the same song. The town is still far.'},o={{{false,'Sing along'},{mood=10,stress=-10},{false,'By the end of the road there were two voices and one sore throat.'}},{{false,'Suggest another song'},function(d,f)return P.fx(d,R(2)==1 and{mood=8,trust=3}or{stress=4},f)..g(false,' He knew that one too. The tune was the same.')end},{{false,'Bear it'},{stress=5},{false,'At night you caught yourself on the second verse.'}}}},
road_buffet={t={false,'A five-minute stop'},x={false,'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
o={{{false,'Run for the potatoes · $1'},function(d,f)if d.cash<1 then b.err=g(false,'You need $1.');return false end;local J=R(12)<=(d.stats[3]or 5)+3;return P.fx(d,J and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(J and g(false,' You made it. The whole carriage envies you.')or g(false,' You caught the train at a run, potatoes in your cap.'))end},{{false,'Buy from the window · $2'},{cash=-2,satiety=20,rations=1},{false,'You got a pickled cucumber and some advice.'}},{{false,'Just smell it'},{mood=2,satiety=-3},{false,'That is a little like eating.'}}}},
road_talk={t={false,'Talk in the dark'},x={false,'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
o={{{false,'"I would"'},{mood=-3,stress=-8},{false,'"So would I," came the answer. It helped you both.'}},{{false,'"No"'},{mood=10},{false,'You were surprised how fast you said it.'}},{{false,'Pretend to be asleep'},{stress=2},{false,'In the morning everybody pretended they had slept.'}}}},
job_boss={t={false,'In charge'},x={false,'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},o={{{false,'Put things in order'},function(d,f)local J=R(12)<=(d.stats[4]or 5)+2;return P.fx(d,J and{fame=3,cash=6,energy=-14}or{stress=10},f)..(J and g(false,' The boss came back and could find nothing for a week. Then he saw that everything was in its place.')or g(false,' You touched something.'))end},{{false,'Touch nothing'},{stress=-4,mood=3},{false,'The stamp lay there for a week. The world did not end.'}},{{false,'Send everyone home early'},{trust=8,stress=-6},{false,'They will remember you at every anniversary.'}}}},
job_new={t={false,'The new one'},x={false,'A newcomer has been put next to you. They write down every word you say, including "oops".'},o={{{false,'Teach properly'},function(d,f)local G=aI.current;return P.fx(d,{energy=-10,trust=5,craft={G and G.craftId or 3,2}},f)end,{false,'While explaining you found your own mistake, ten years old.'}},{{false,'Send for a square drill'},{mood=10},{false,'Back by evening. With a square drill.'}},{{false,'Let them just watch'},{stress=-3},{false,'A month later they worked with your gestures.'}}}},
job_idea={t={false,'A mistake in the drawing'},x={false,'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},o={{{false,'Say it aloud'},{fame=4,stress=5,mood=6},{false,'Silence. Then the accountant shook your hand.'}},{{false,'Correct it quietly'},{energy=-8,craft={6,2}},{false,'The pipe went round. Nobody ever knew the risk.'}},{{false,'Sign as the fourth'},{stress=8},{false,'The pipe was laid. The accountant was moved.'}}}},
job_feast={t={false,'The firm\'s anniversary'},x={false,'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},o={{{false,'Propose a toast'},function(d,f)local J=R(12)<=(d.stats[5]or 5)+2;return P.fx(d,J and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(J and g(false,' Even the accounts office laughed.')or g(false,' The toast was longer than the patience.'))end},{{false,'Dance'},{mood=14,energy=-10,stress=-10},{false,'You did not know you could. Now everybody knows.'}},{{false,'Eat and watch'},{satiety=35,mood=4},{false,'The salad was the best speaker of the night.'}}}},
})local bU={'chess','cards','child','stop','case','song','buffet','talk'}function y.met(F)if y.quiet or b.Runs and b.Runs.quiet or F<3 or U()<y.road or R(100)>55 or not b.person.alive then return end
local h=bU[R(#bU)]if h==y.last then h=bU[R(#bU)]end
if P.push('road_'..h,{c=A.S(b.hero)})then y.last=h;y.road=U()+6;b.screen='scene'end
end
local cZ={'job_boss','job_new','job_idea','job_feast'}local function cL()if d6()then return end
local G=aI.current
if G and not y.cur and U()>=y.work and(G.weeksWorked or 0)>=2 and R(3)==1 then
local h=cZ[R(#cZ)]if h~=y.lastw and P.push(h,{f=R(2)==1})then y.lastw=h;y.work=U()+40+R(30)end
end
end
local function ck(K,aS)local n=y.cur
if not n then return end
local aK=A.S(b.hero)if U()==n.e and aK==n.c and aS and not aS.stopReason then aS.stopReason=g(false,'The business trip is over. Time to go home.')end
if U()>n.e+4 then
y.cur=nil
b.log(g(false,'Business trip'),g(false,'You did not come back in time.'))if aK~=n.h then b.Items.onHexEnter(b.hero)end
end
end
local function cB()local n=y.cur
if not n then b.screen=A.S(b.hero)and'place'or'map';return end
local bO=U()>=n.e
b.header(g(false,'Business trip'),A.title(A.Cities()[n.c])..g(false,' · days left ')..ay())b.bold(16,76,g(false,'Done'),100,19)for h=1,n.n do local m=T(300/n.n);local a=120+(h-1)*m;if h<=n.p then b.ink(a,80,m-5,14)else b.box(a,80,m-5,14)end end
b.bold(424,76,n.p..'/'..n.n,50,19)local c=b.wrap(y.msg or S(a8[n.k][2])..g(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if y.away()then
for Z,f in ipairs(b9)do
if(not f[10]or f[10]==n.k)and c<560 then
local c7=n.u[Z]b.card(8,c,464,58,not c7 and not bO and function()y.act(Z)end or nil)b.bold(18,c+6,S(f[1]),440,18)b.text(18,c+31,c7 and g(false,'done')or f[2]..g(false,' h · energy -')..f[3]..(f[4]>0 and g(false,' · task +')..f[4]or f[4]<0 and g(false,' · task ')..f[4]or'')..(f[5]>0 and g(false,' · with luck')or''),440,16)
c=c+64
end
end
else b.wrap(g(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local e=y.grade()b.btn(8,622,464,58,g(false,'Go home · ')..({g(false,'failed'),g(false,'so-so'),g(false,'good'),g(false,'brilliant')})[e],function()
if bO or e>=3 then y.back()else b.confirm(g(false,'Go home early?'),g(false,'The job is not done: there will be hardly any bonus.'),y.back,g(false,'Go home'))end
end)b.bottom(b.go('place'))
end
M.reg('trips',{reset=function()y.cur,y.msg,y.next,y.no,y.road,y.work,y.count=nil,nil,21,0,0,14,0 end,week_end=cL,day_step=ck,extra=function()return{c=y.cur,n=y.next,o=y.no,r=y.road,w=y.work,k=y.count}end,
setExtra=function(a)y.msg=nil;y.cur,y.next,y.no,y.road,y.work,y.count=a.c,a.n or U()+21,a.o or 0,a.r or 0,a.w or U()+14,a.k or 0;if y.cur then b.Items.syncHousing()end end,deal_cards=function(c3)local n=y.cur
if n then c3[#c3+1]={g(false,'Business trip, ')..A.title(A.Cities()[n.c])..': '..n.p..'/'..n.n..g(false,', days ')..ay(),b.go('mission')}end
end,screens={mission=cB},})
end
do
local b=M.V
local T,D,z,ai,aw=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.clamp
local g,aq=b.L,b.roll
local A,bR,bw,Y,dA,P,cc=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local R=P.dice
local function S(L)return g(L[1],L[2])end
local x={own={},before={},life={},seen={},ruin=nil}b.Past=x
local a3,c4
local function U()return b.elapsed or 0 end
local function a4(w)local n=A.Countries()[w];return n and A.title(n)or'?'end
local function cr(d,_,i)return d.sex==2 and i or _ end
local ce={{false,'over a disputed border'},{false,'over the mines'},{false,'over a strait and its duties'},{false,'after a shot at a parade'},{false,'over the grain lands'}}
local aH={{false,'Grey fever'},{false,'Port influenza'},{false,'Red rash'},{false,'Winter plague'}}function x.world()local aj=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if a3 and c4==aj then return a3 end
local I,a7={},A.Countries()local w=#a7
for h=1,4 do
local c=b.base-84+(h-1)*20+aq(h,901,13)if aq(h,902,100)<=(h==4 and 85 or 72)and w>0 then
local f,k=aq(h,903,w),nil
for G=0,w-1 do local a=(f+G+aq(h,904,w))%w+1;if a~=f and(not k or a7[f].adj and a7[f].adj[a])then k=a;if a7[f].adj and a7[f].adj[a]then break end end end
local j=D(b.base-1,c+1+aq(h,905,5))if c<b.base-1 then I[#I+1]={k='war',y=c,e=j,a=f,b=k,w=k and(aq(h,906,2)==1 and f or k)or f,why=aq(h,907,#ce)}end
end
end
for h=1,3 do
if aq(h,911,100)<=80 then local c=b.base-76+(h-1)*25+aq(h,912,18);if c<b.base then I[#I+1]={k='flu',y=c,e=D(b.base-1,c+aq(h,913,2)-1),nm=aq(h,914,#aH)}end end
if aq(h,915,100)<=70 then local c=b.base-70+(h-1)*24+aq(h,916,16);if c<b.base then I[#I+1]={k='slump',y=c,e=D(b.base-1,c+1+aq(h,917,3))}end end
end
for n=1,w do
for h=1,2 do if aq(n*10+h,921,100)<=45 then local c=b.base-66+(h-1)*32+aq(n*10+h,922,26);if c<b.base then I[#I+1]={k='hunger',y=c,e=c,a=n}end end end
end
table.sort(I,function(a,c)if a.y==c.y then return a.k<c.k end;return a.y<c.y end)a3,c4=I,aj
return I
end
local function eh(j)return j.y==j.e and tostring(j.y)or j.y..'-'..j.e end
function x.eventText(j)if j.k=='war'then
if not j.b then return g(false,'Civil war, ')..a4(j.a)end
return g(false,'War: ')..a4(j.a)..g(false,' against ')..a4(j.b)..', '..S(ce[j.why or 1])..g(false,'. Winner: ')..a4(j.w)elseif j.k=='flu'then return S(aH[j.nm])..g(false,', an epidemic in every country')
elseif j.k=='slump'then return g(false,'World crisis, the factories stand idle')end
return g(false,'Crop failure and hunger, ')..a4(j.a)end
local function aK(j,n)return j.k=='war'and(j.a==n or j.b==n)or j.k=='hunger'and j.a==n or j.k=='flu'or j.k=='slump'end
function x.recentWar(n,ep)local aW
for K,ak in ipairs({x.world(),x.own})do for K,j in ipairs(ak)do if j.k=='war'and aK(j,n)and b.year-j.e<=ep then aW=j end end end
return aW
end
local cN={war={false,'The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
quake={false,'The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},fire={false,'The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
flood={false,'The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},}local dx={war={false,'war'},quake={false,'earthquake'},fire={false,'the great fire'},flood={false,'a dam burst'}}
function x.makeRuin(E)local t=A.Cities()[E]local cK=x.recentWar(t.country,9)local h=cK and'war'or({'quake','fire','flood'})[aq(E,931,3)]x.ruin={cid=E,k=h,y=cK and cK.e or b.base-1,n=t.pop}local aK=#x.before+1;while aK>1 and x.before[aK-1][1]>x.ruin.y do aK=aK-1 end
table.insert(x.before,aK,{x.ruin.y,A.title(t)..': '..S(cN[h])})t.basePop=t.basePop or t.pop
t.live=z(60,T(t.pop*0.42));t.children,t.seniors=nil,nil
end
function x.ruinText(E)local r=x.ruin
if not r or r.cid~=E or x.ruinLevel(E)<=0 then return nil end
return S(dx[r.k])..', '..r.y,S(cN[r.k])..g(false,' Before that ')..b.num(r.n)..g(false,' people lived here.')end
function x.ruinLevel(E)for K,_ in ipairs(cc.mods)do if _.cid==E and _.ruin and _.left>0 then return T(100*_.left/_.total)end end
return 0
end
local function eb(t,B)local aL=x.ruinLevel(t.id or 0)if aL<=0 or t.ghost then return end
for h,e in pairs(t.services)do
local dX=h==1 and aL<85 or h==10 or h==4 and aL<70 or h==3 and aL<55 or h==16 or aL<25
bR.setOpen(t,h,dX and z(1,e.open-T(e.open*aL/130))or 0)
end
end
local dI={{1,{false,'as a tanner'},1},{2,{false,'in a tailor\'s shop'},1},{3,{false,'as a fitter in a workshop'},1},{4,{false,'as a joiner'},1},{5,{false,'at a potter\'s'},1},{5,{false,'as a glazier'},1},{6,{false,'as a mechanic'},1,1905},{7,{false,'at a jeweller\'s'},1},{7,{false,'at a watchmaker\'s'},1},
{8,{false,'in the fields and the cattle yard'},1},{9,{false,'behind a counter'},1},{9,{false,'as a pedlar'},1},{10,{false,'as a yard keeper and lamplighter'},1},{11,{false,'as a bookkeeper'},2},{12,{false,'as a hospital orderly'},1},{12,{false,'as a paramedic'},3},{13,{false,'as a village teacher'},2},{14,{false,'as a notary\'s clerk'},2},
{15,{false,'at a town paper'},2},{16,{false,'in the town council, papers and stamps'},2},{17,{false,'as a lineman'},1,1910,1},{18,{false,'as a plumber'},1,1900,1},{19,{false,'as a driver'},1,1925,1},{20,{false,'in a canteen kitchen'},1},{20,{false,'in a bakery, from three in the morning'},1},{21,{false,'on a building site'},1},{23,{false,'at a photographer\'s'},1,1895},
{25,{false,'as a pianist at weddings'},1},{26,{false,'on a fishing boat'},1,1800,1},{22,{false,'at a computing centre'},3,1965},}local ca={village={fam=1,only=1,who={false,'farmers'},jobs={{8,{false,'in the fields and the cattle yard'}},{4,{false,'as a carpenter for the neighbours'}}}},
lame={fam=3,unfit=1,child={9,{false,'Fell off a horse. The leg healed in its own way.'}}},face={fam=3,last={2,{false,'A fire in the house. Carried out last, too late for the face.'}}},
lungs={fam=2,unfit=1,jobs={{3,{false,'at the mill, by the furnaces'}},{6,{false,'with the machines in the workshop'}}},last={1,{false,'A cough from the mill smoke. The doctor wrote "change of air" and underlined it twice.'}}},
deaf={unfit=1,jobs={{7,{false,'at a watchmaker\'s'}}},child={6,{false,'A fever took the hearing. The world grew quiet and the fingers grew clever.'}}},debt={fam=1,noDad=1,last={0,{false,'Father died. He left a name, a hat with a hole and a $180 debt.'}}},
prison={stop=3,last={2,{false,'The trial. Two years behind bars counting bricks: there are 4112.'}}},heir={last={0,{false,'A letter from a notary: a distant aunt has left a house. Never heard of the aunt before.'}}},
refugee={last={0,{false,'The border at night, one bundle shared with a neighbour. The neighbour turned back.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{false,'Discharged. They let you keep the coat and took the boots.'}}},
sailor={fam=2,jobs={{26,{false,'as a deckhand on the Seagull'}},{6,{false,'in the engine room of the Seagull'}}},last={0,{false,'The Seagull was laid up. So was the crew.'}}},
outcast={fam=3,edu=3,who={false,'a factory owner'},jobs={{16,{false,'as honorary secretary of a charity'}},{11,{false,'in father\'s office: signatures, visits, dinners'}}},last={0,{false,'A quarrel with father before guests. The will was changed by dessert.'}}},
artist={fam=1,jobs={{5,{false,'Painted signs and stage sets'},0,1},{5,{false,'Painted cups at a penny a piece'},0,1}},last={1,{false,'A creditor took the best picture for a $12 debt.'}}},
exile={fam=2,edu=3,jobs={{13,{false,'as a teacher of literature'}},{15,{false,'at a newspaper, a column on manners'}}},last={0,{false,'One article, one hearing, one suitcase. Deported.'}}},
farmer={fam=1,who={false,'farmers'},jobs={{8,{false,'on the family land with grandfather'}}},last={1,{false,'Grandfather died. He left a field, a cow and a mortgage.'}}},
}local cS={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function x.noDad(bc)return ca[bc]and ca[bc].noDad~=nil end
function x.compose(d,E,bc)local aZ,cE,W=bc=='plain',bc=='soldier',ca[bc]or{}
if W.fam then d.familyTier=W.fam end
if W.only then d.edu=W.only elseif W.edu or d.familyTier==3 then d.edu=z(W.edu or 2,d.edu or 1)end
x.before,d.vet,d.noDad={},nil,nil
local I=x.before
local ct=A.Cities()[d.home]local a7=ct.country
local O=d.birthY
local ec=O*13+(d.day or 1)*31+(d.m or 7)*7+d.stats[1]*3+d.stats[4]+(b.hr or 1)%997
local h=0
local function r(w)h=h+1;return aq(ec+h*17,940+h%37,w)end
local function N(c,ea,dS)I[#I+1]={c,g(ea,dS)}end
local m=cr(d,'','а')local function e(_,i)return cr(d,_,i)end
local c8=d.familyTier or 2
local b6=c8==1 and({{false,'a farm hand'},{false,'a docker and a laundress'},{false,'a miner'}})[r(3)]or c8==2 and({{false,'a fitter'},{false,'a schoolteacher'},{false,'a postman'},{false,'an engine driver'}})[r(4)]or({{false,'a doctor'},{false,'a shop owner'},{false,'an engineer'}})[r(3)]
b6=W.who or b6
N(O,'Родил'..e('ся','ась')..' в г. '..A.title(ct)..', в семье '..S(b6)..'.','Born in '..A.title(ct)..', the child of '..tostring(b6[2])..'.')local bo,bm,aY,by=W.orphan~=nil,false,nil,nil
local bD=0
local function b2(L)local l=S(L);if b.ru then l=l:gsub('{a}',m):gsub('{им}',e('им','ей'))end;return l end
if W.child then I[#I+1]={O+W.child[1],b2(W.child[2])}end
if bo then N(O+7,'Родителей не стало. С сестрой развели по разным приютам.','The parents were gone. The sister was sent to another orphanage.')end
local ak={}for K,j in ipairs(x.world())do if aK(j,a7)and j.e>=O and j.y<b.year then ak[#ak+1]=j end end
local function d3(j)return j.k=='war'and j.b~=nil and j.w~=a7 end
local dm=false
local function dl(c)if dm then return end
dm=true
if(d.edu or 1)>=2 then N(D(c,O+16),'Окончил'..m..' школу.','Finished school.')else N(D(c,O+12),'Школу приш'..'лось бросить: надо было работать.','Had to leave school and work.')end
end
local function ek(j,aJ)bm=true
local l,i=z(j.y,O+18),j.e
aY,by=l,i
local a2=r(5)if d.sex==2 and a2<=2 then a2=3 end
local ax=({{false,'in the infantry'},{false,'as a scout'},{false,'as a medic'},{false,'with lorries and engines'},{false,'in the signals'}})[a2]
if d.sex==2 and a2==3 then ax={false,'as a nurse'}end
if(d.edu or 1)>=3 and not W.edu and l<=O+22 and r(100)<=70 then
d.edu=2
N(l,'Учил'..e('ся','ась')..' в колледже, но война не дала закончить: фронт, '..S(ax)..'.','Was at college, but the war cut it short: the front, '..tostring(ax[2])..'.')
else N(l,'Война: '..a4(j.a)..(j.b and' и '..a4(j.b)or'')..'. Уш'..e('ёл','ла')..' на фронт, '..S(ax)..'.','War: '..a4(j.a)..(j.b and' and '..a4(j.b)or'')..'. Went to the front, '..tostring(ax[2])..'.')end
local bQ=z(1,i-l+1)Y.gainCraft(d,24,D(46,16+bQ*6+(a2==2 and 8 or 0)))
if a2==3 then Y.gainCraft(d,12,14)elseif a2==4 then Y.gainCraft(d,6,12);Y.gainCraft(d,19,12)elseif a2==5 then Y.gainCraft(d,17,14)end
d.stats[2]=D(10,d.stats[2]+1)local cm=cE and 60 or r(100)if cm<=28 then
N(D(i,l+1),'Ранение. Четыре месяца в госпитале, потом снова строй.','Wounded. Four months in hospital, then back to the ranks.');if aZ then d.health=84 end
elseif cm<=38 and aZ then
N(D(i,l+1),'Контузия под обстрелом. С тех пор плохо спит'..e('ся','ся')..'.','Shell shock under fire. Sleep has been poor since.');d.traits.shell=true;d.stress=26
elseif cm<=44 and aZ then
N(D(i,l+1),'Осколок в колене. Комиссовали, хромота осталась.','A splinter in the knee. Discharged with a limp.');d.traits.lame=true
end
local du=not d3(j)local bA=r(100)<=24+(a2==2 and 14 or 0)d.vet={y=i,w=du and 1 or 0,m=bA and 1 or 0}if du then N(i,'Победа. Вернул'..e('ся','ась')..(bA and' с медалью: в городе здороваются первыми.'or' домой: ветеранов здесь уважают.'),'Victory. Came home'..(bA and' with a medal: people greet you first.'or': veterans are respected here.'))
else N(i,'Война проиграна. Вернул'..e('ся','ась')..' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч'..e('ился','илась')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for K,j in ipairs(ak)do
local aJ=j.y-O
local c_=j.e-O
if j.k=='war'then
local b3=d.familyTier==3
if c_<16 then
local p=r(100)if b3 and(p>40 or not aZ)then N(z(O+1,j.y),'Война. Рояль заколотили досками и год жили на даче.','War. The piano was boarded up and the family spent a year in the country.')
elseif aZ and p<=12 and not bo then
bo=true;N(z(O,j.y),'В войну погибли родители. Дальше детский дом.','Both parents were killed in the war. Then came the orphanage.')elseif aZ and p<=40 then N(z(O,j.y),'Отец ушёл на войну и не вернулся. Мать работала в две смены.','Father went to war and never returned. Mother worked two shifts.');d.noDad=true;d.familyTier=z(1,d.familyTier-1)
elseif p<=70 then N(z(O+1,j.y),'Война. Эвакуация, чужой двор, хлеб по карточкам.','War. Evacuation, a strange yard, bread on coupons.');d.stats[2]=D(10,d.stats[2]+1)else N(z(O+1,j.y),'Война прошла стороной, но игрушки были из гильз.','The war passed at a distance, but the toys were shell cases.')end
elseif not bm and c_>=18 and aJ<=42 and d.age>j.e-O-1 then
dl(j.y)local p=cE and(j.e>=b.year-3 and 1 or 75)or r(100)if W.unfit then N(z(j.y,O+18),'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.','War. The medical board looked, sighed and did not send you to the front.')
elseif p<=(d.sex==2 and 38 or 62)then ek(j,aJ)elseif b3 and p<=88 then N(z(j.y,O+16),'Войну прове'..e('л','ла')..' в отделе снабжения: бумаги, печати и чужие сапоги.','Spent the war in the supply office: papers, stamps and other people\'s boots.');Y.gainCraft(d,11,14)
elseif b3 then N(z(j.y,O+18),'На фронт не попал'..m..': семейный врач нашёл плоскостопие сразу трёх степеней.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif p<=88 and W.jobs then N(z(j.y,O+16),'Война. Работы прибавилось, людей убавилось.','War. More work and fewer people to do it.')
elseif p<=88 then N(z(j.y,O+16),'Войну проработал'..m..' на заводе: двенадцать часов у станка.','Spent the war in a factory: twelve hours a day at the machine.');Y.gainCraft(d,3,16);d.stress=18
else N(z(j.y,O+18),'От призыва скрыл'..e('ся','ась')..' у лесорубов. Об этом не рассказывает.','Hid from the draft with lumberjacks. Does not talk about it.');Y.gainCraft(d,4,14)end
elseif not bm and aJ>17 then N(j.y,'Война. Дежурства на крышах, письма и очереди.','War. Night watches on the roofs, letters and queues.')elseif not bm and b3 then N(z(j.y,O+14),'Война. Уроки перенесли в подвал, диктанты писали под сирену.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bm then N(z(j.y,O+14),'Военный завод, норма взрослого и паёк подростка.','A war plant: an adult quota and a teenager\'s ration.');Y.gainCraft(d,3,8)end
elseif j.k=='flu'then
local p=r(100)if aJ<=15 and aZ and p<=26 and not bo then bo=true;N(z(O+1,j.y),S(aH[j.nm])..' унесла родителей. Детский дом, койка у окна.',S(aH[j.nm])..' took both parents. An orphanage, a bed by the window.')
elseif p<=50 and aZ and p>42 then N(z(O+1,j.y),S(aH[j.nm])..': болел'..m..' тяжело, лёгкие остались слабыми.',S(aH[j.nm])..': a hard illness that left weak lungs.');d.traits.lungs=true
elseif p<=75 and aJ>17 then N(z(O+1,j.y),S(aH[j.nm])..'. Повязки, пустые улицы, работа через день.',S(aH[j.nm])..'. Masks, empty streets, work every other day.')
elseif p<=75 then N(z(O+1,j.y),S(aH[j.nm])..'. Полгода без школы и гостей.',S(aH[j.nm])..'. Half a year without school or visitors.')elseif aJ>=16 then N(j.y,S(aH[j.nm])..': помогал'..m..' в больнице, носил'..m..' вёдра и письма.',S(aH[j.nm])..': helped in the hospital, carrying buckets and letters.');Y.gainCraft(d,12,10)end
elseif j.k=='slump'then
if aJ<=16 and aZ and r(100)<=55 then N(z(O+1,j.y),'Кризис: отец потерял место, мебель продали.','The crisis: father lost his job and the furniture was sold.');d.familyTier=z(1,d.familyTier-1)elseif aJ>16 and bD>=1 then bD=bD+1;if bD==2 then N(j.y,'Опять кризис. Сбережения сгорели за месяц, руки остались.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aJ>16 and d.familyTier==3 then bD=1;N(j.y,'Кризис. Отец продал '..(j.y<1920 and'второй экипаж'or'вторую машину')..' и неделю ни с кем не разговаривал.','The crisis. Father sold the second '..(j.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aJ>16 then bD=1;N(j.y,'Кризис. Брал'..e('ся','ась')..' за любую работу: разгрузка, газеты, двор.','The crisis. Took any work: unloading, newspapers, yards.');Y.gainCraft(d,10,8)end
elseif j.k=='hunger'and r(100)<=70 then
if d.familyTier==3 then N(z(O+1,j.y),'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif d.familyTier==2 then N(z(O+1,j.y),'Голодный год. Хлеб резали ниткой, чтобы не было крошек.','A hungry year. Bread was cut with a thread to save the crumbs.')else N(z(O+1,j.y),'Голодный год. Варили лебеду и берегли соль.','A hungry year. Goosefoot soup, and salt was precious.')end
if aJ<=14 and d.familyTier<3 then d.stats[1]=z(2,d.stats[1]-1);d.stats[2]=D(10,d.stats[2]+1)end
end
end
if O+16<b.year then dl(O+16)end
if cE and not bm then
aY,by=b.year-2,b.year-1
N(b.year-2,'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.','A border war. Three lines in the papers, enough for a lifetime.');Y.gainCraft(d,24,24)
elseif d.age>=20 and not bm and not W.unfit and not bo and d.sex~=2 and r(100)<=45 then N(O+19,'Отслужил срочную: караулы, картошка, стрельбы.','Served his term: guard duty, potatoes, target practice.');Y.gainCraft(d,24,10)end
local bz=O+((d.edu or 1)>=4 and 22 or 19)
if aY and aY<=bz and by>=O+17 then bz=D(b.year-1,z(bz,by+2))end
if(d.edu or 1)>=4 then N(bz,'Диплом университета.','A university degree.')elseif d.edu==3 then N(bz,'Окончил'..m..' колледж.','Finished college.')end
if bo then
d.noKin,d.familyTier=true,1
d.edu=D(d.edu or 1,2)d.stats[2]=D(10,d.stats[2]+1)if r(100)<=45 then N(O+15,'Уличная компания: научили открывать чужие замки и держать язык за зубами.','A street gang taught how to open locks and keep quiet.');Y.gainCraft(d,24,6);Y.gainCraft(d,3,6)end
d.cash=12+r(14)if d.housing=='relatives'then d.housing,d.homeCid='none',0 end
elseif aZ and d.familyTier==1 and d.cash>24 then d.cash=14+r(10)end
local c=d.edu>=3 and bz+1 or O+16
local az,b1={},b.year-(W.stop or 0)for K,p in ipairs(W.jobs or{})do az[#az+1]=p end
if not W.jobs then for K,p in ipairs(dI)do if not(d.familyTier==3 and cS[p[1]])and(d.edu or 1)>=p[3]and(p[4]or 0)<=b.year-4 and not(p[5]==1 and d.sex==2 and O<1935)then az[#az+1]=p end end end
if d.edu>=3 and not W.jobs then for c9=#az,1,-1 do if az[c9][3]<2 and r(3)~=1 then table.remove(az,c9)end end end
local au=c
while c<b1-1 and#az>0 and#I<15 do
if aY and c>=aY and c<=by then c=by+1;if c>=b1-1 then break end end
local bC=W.jobs and 1 or r(#az);for K=1,6 do if not W.jobs and(az[bC][4]or 0)>c then bC=bC%#az+1 end end
local p=table.remove(az,bC);if not W.jobs and(p[4]or 0)>c then break end
local w=D(b1-c,(c==au and 1 or 2)+r(d.edu>=3 and 11 or 8))if W.jobs and#az==0 then w=b1-c end
local c2=aY and c<aY and c+w>aY
if c2 then w=aY-c;if W.jobs and#az==0 then az[1]=p end end
local aL=aw(ai(w*4+r(7)-z(0,b.year-c-w)*0.5),4,62)Y.gainCraft(d,p[1],aL)
local ay=not W.jobs and not c2 and c+w<b.year-1
local b7=ay and({{false,'The place was closed.'},{false,'The owner went bankrupt.'},{'Надоело, уш'..e('ёл','ла')..'.','Grew tired of it and left.'},{false,'Was laid off.'},cS[p[1]]and{false,'The tools are still kept at home.'}or{false,'Remembers it seldom and without a grudge.'}})[r(5)]or nil
local bQ=w==1 and g(false,'a year')or b.years(w)if W.jobs and p[4]then I[#I+1]={c,b2(p[2])..', '..bQ..'.'}else N(c,'Работал'..m..' '..b2(p[2])..', '..bQ..'.'..(b7 and' '..S(b7)or''),'Worked '..tostring(p[2][2])..', '..bQ..'.'..(b7 and' '..tostring(b7[2])or''))end
d.lastCraft=not ay and p[1]or d.lastCraft
c=c+w+(r(3)==1 and 1 or 0)end
d.weeksExp=z(d.weeksExp or 0,D(10,z(0,d.age-18)))if W.last then I[#I+1]={z(O+17,b.year-W.last[1]),b2(W.last[2])}end
if d.startCid~=d.home and bc~='refugee'and bc~='exile'then N(b.year,'Переезд в г. '..A.title(A.Cities()[E])..'.','Moved to '..A.title(A.Cities()[E])..'.')end
local cf={};for Z,j in ipairs(I)do cf[j]=Z end
table.sort(I,function(f,k)if f[1]==k[1]then return cf[f]<cf[k]end;return f[1]<k[1]end)for Z=2,#I do if I[Z][1]==O and I[Z][2]:find(g(false,'Born'),1,true)then table.insert(I,1,table.remove(I,Z))end end
x.add(g(false,'Independent life begins: ')..A.title(A.Cities()[E])..'.',true)end
function x.hero(d)local L=d and d.vet;return L and L.w==1 and(L.m==1 and 14 or 8)or 0 end
function x.vetText(d)local L=d and d.vet
if not L then return nil end
return L.w==1 and(L.m==1 and g(false,'War hero, a medal')or g(false,'Veteran of the winning side'))or g(false,'Veteran of a lost war')end
function x.add(cG,ao)x.life[#x.life+1]={U(),b.year,cG,ao and 1 or nil}
if#x.life>60 then for Z=2,#x.life do if not x.life[Z][4]then table.remove(x.life,Z);return end end;table.remove(x.life,2)end
b.dirty=true
end
function x.standing(es)local d=b.person
local cO,q,W,cb=b.EduLaw,b.Politics,b.Biz,b.Jobs
if cO and(cO.prisonDays or 0)>0 then return g(false,'Prisoner')end
if q and q.mayorCid>0 then return g(false,'Mayor of ')..A.title(A.Cities()[q.mayorCid])end
local ao,w,c5
for K,i in ipairs(W and W.firms or{})do if i.illegal then c5=true else w=(w or 0)+1;if not ao or i.fmt*10+(i.level or 1)>ao.fmt*10+(ao.level or 1)then ao=i end end end
if ao then
local cM=ao.fmt==9 and g(false,'Department store owner')or ao.fmt>=5 and((ao.level or 1)>=3 and g(false,'Plant owner')or g(false,'Factory owner'))or ao.fmt>=3 and g(false,'Workshop owner')or g(false,'Business owner')
return cM..(w>1 and g(false,', firms: ')..w or'')end
if c5 then return g(false,'Shadow dealer')end
if cb and cb.current then return cb.current.posTitle or d.jobTitle or''end
if d.traits and d.traits.record and x.freed then return g(false,'Former prisoner')end
return x.vetText(d)or cc.originTitle()end
local function eg()local d=b.person
local cp,aL=0,0
for K,i in ipairs(b.Biz and b.Biz.firms or{})do if not i.illegal then cp=cp+1;aL=z(aL,not b.Biz.retail(i)and(i.level or 1)or 0)end end
local bh=b.Family
local db=0
for n,L in pairs(d.crafts or{})do if L>=75 then db=n end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=cp,l=aL,h=#dA.allProps(),e=d.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bh and bh.p and bh.p.st or 0,k=bh and#bh.kids or 0,n=bh and#bh.kin or 0,r=d.cash>=2000 and 1 or 0,w=db,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function em(d)local l,H=eg(),x.seen
local bI=b.Family
if H.m then
if l.m~=H.m then
if l.m>0 then x.add(g(false,'Elected mayor of ')..A.title(A.Cities()[l.m])..'.',true);P.push('fate_mayor',{c=l.m})else x.add(g(false,'No longer mayor of ')..A.title(A.Cities()[H.m])..'.',true)end
end
if l.f>H.f and not H.f1 then l.f1=1;x.add(g(false,'A business of my own: became')..(b.ru and cr(d,'','а')or'')..g(false,' an entrepreneur.'),true);P.push('fate_firm',{c=A.S(b.hero)})elseif l.f>H.f then x.add(g(false,'One more business, total: ')..l.f..'.')end
if l.f==0 and H.f>0 then x.add(g(false,'The last business is closed.'),true)end
if l.l>=3 and(H.l or 0)<3 and not H.l3 then l.l3=1;x.add(g(false,'The plant grew to three workshops.'),true);P.push('fate_plant',{c=A.S(b.hero)})end
if l.h>H.h then x.add(l.h==1 and g(false,'Bought a home.')or g(false,'More property: ')..l.h..'.',l.h==1)end
if l.e>H.e then x.add(l.e==4 and g(false,'A university degree.')or l.e==3 and g(false,'Finished college.')or g(false,'A school certificate.'),true)end
if l.j>H.j then x.add(g(false,'Sentenced to prison: ')..(b.Prison.kind=='death'and g(false,'death')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif l.j<H.j then x.freed=U();x.add(g(false,'Free again.'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then P.push('fate_free',{c=A.S(b.hero)})end end
if l.s>H.s and bI.p then x.add(l.s==3 and g(false,'Wedding: ')..bI.p.n..'.'or l.s==2 and g(false,'Living together: ')..bI.p.n..'.'or g(false,'In love: ')..bI.p.n..'.',l.s==3)elseif l.s<H.s then x.add(g(false,'On your own again.'),true)end
if l.k>H.k then x.add(g(false,'A child was born: ')..bI.kids[l.k].n..'.',true)end
if l.n<H.n then x.add(g(false,'Someone close has died.'),true)end
if l.r>H.r and not H.r1 then l.r1=1;x.add(g(false,'The first $2000 in hand.'),true);P.push('fate_rich',{c=A.S(b.hero)})end
if l.w>0 and H.w==0 then x.add(g(false,'Master of the trade: ')..Y.craftName(l.w)..'.',true)end
if l.v>H.v and not H.v1 then l.v1=1;x.add(g(false,'A senior post: ')..(b.Jobs.current.posTitle or'')..'.',true)end
if l.u>H.u then x.add(g(false,'Promoted in the shadows: ')..b.Under.rankTitle()..'.',true)end
end
for K,h in ipairs({'f1','l3','r1','v1'})do l[h]=l[h]or H[h]end
x.seen=l
end
P.add({fate_mayor={t={false,'The keys to the town'},x={false,'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
o={{{false,'Walk round the town'},{mood=8,energy=-12,fame=8},{false,'By evening you knew every pothole by name.'}},{{false,'Call in all the chiefs'},{craft={16,5},stress=5},{false,'Everyone assured you all was well. In the same words.'}},{{false,'Open champagne'},{mood=16,stress=-10,cash=-5},{false,'The cork hit the portrait of the former mayor.'}}}},
fate_firm={t={false,'A sign of your own'},x={false,'The painter has finished the sign. Your surname, no mistakes, and that is slightly scary: whatever happens behind this door is now yours.'},
o={{{false,'Work the first day yourself'},{craft={9,5},energy=-14,mood=8},{false,'The first customer paid with such a note that you had to run to the neighbours for change.'}},{{false,'Invite the whole block'},{cash=-6,fame=8,mood=10},{false,'They ate everything and bought little. But now they know you.'}},{{false,'Keep the first coin'},{mood=12,stress=-6},{false,'It lies under glass. Sometimes you ask its advice.'}}}},
fate_plant={t={false,'The third chimney'},x={false,'The town now wakes to your whistle. Workers tip their caps and ladies shut their windows. A delegation asks: do something for us too.'},
o={{{false,'Build a canteen · $40'},{cash=-40,fame=14,mood=8},{false,'The soup was better than in the restaurant opposite. The restaurant took offence.'}},{{false,'A one-off bonus · $25'},{cash=-25,fame=8,stress=-5},{false,'For a week nobody was late.'}},{{false,'Politely refuse'},{stress=6,fame=1},{false,'The delegation left. A caricature appeared on the fence, quite a good likeness.'}}}},
fate_free={t={false,'Outside the gate'},x={false,'The gate shut behind you. There is a certificate in your pocket and it is an ordinary day: someone argues with a sweeper, there is a smell of bread. Nobody looks. Where now?'},
o={{{false,'Go straight'},{mood=10,stress=-12},{false,'The first refusal came in an hour, the second in two. The third gave you tea.'}},{{false,'Look up cellmates'},{cash=10,stress=6,craft={24,3}},{false,'They helped with money. The bill, they said, would come later.'}},{{false,'Just walk and look'},{mood=18,stress=-18,energy=-8},{false,'It turned out that the trees had grown meanwhile.'}}}},
fate_rich={t={false,'Two thousand'},x={false,'You counted it twice. Such sums used to exist only in other people\'s talk. The money lies on the table, silent, but meaningfully so.'},
o={{{false,'Put it away and say nothing'},{stress=-6,mood=6},{false,'Keeping quiet proved harder than saving.'}},{{false,'A suit, dinner, a taxi · $45'},{cash=-45,mood=26,stress=-16},{false,'The waiter took you for someone important. You did not argue.'}},{{false,'Help the orphanage · $60'},{cash=-60,fame=18,mood=14},{false,'The children drew you. With a crown and, for some reason, a tail.'}}}},
draft={t={false,'Call-up papers'},x={false,'War. On the table lies a stamped sheet: report tomorrow at eight with a spoon and a change of linen. Somebody is already singing outside.'},
o={{{false,'Go to the front (two months)'},function(d)if b.Army then return b.Army.start(d)end;return x.serve(d,60)end},{{false,'Buy your way out · $80'},{cash=-80,stress=8,mood=-8},{false,'The doctor found you had a disease whose name he did not know himself.'}},
{{false,'A war plant instead'},{craft={3,6},energy=-20,stress=10,cash=8},{false,'Twelve hours a day you turn the same part. Better not to think where it flies.'}}}},
})function x.serve(d,aX)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=g(false,'A mayor is not called up.');return false end
local a5,bq,c6=b.Jobs and b.Jobs.current,d.cash,d.rentDebt
if a5 then b.Jobs.quit();a5.shiftsDone,a5.owed,bq=0,0,d.cash end
local aB=b.noEvents;b.noEvents=true
local aS=b.Week.newLedger(d)for K=1,aX do
d.satiety=z(d.satiety,60);d.energy=z(d.energy,60);d.illness=0;d.health=z(d.health,45)aS.stopReason=nil;d.cash,d.rentDebt=z(d.cash,bq),c6
if b.Week.passNight(aS,'dorm')=='dead'then break end
end
b.noEvents=aB
if not d.alive then return''end
Y.gainCraft(d,24,18);d.cash=z(d.cash,bq)+45;d.rentDebt=c6
d.stress=aw((d.stress or 0)+28,0,100)local I,p='',R(100)local bA=R(100)<=25+Y.craftLevel(d,24)/4
if p<=5 then d.alive=false;d.health=0;d.deathCause='violence';b.EduLaw.checkDeathBio();return g(false,'You did not come back.')
elseif p<=30 then d.health=z(20,d.health-30);I=g(false,'Wounded: a month in hospital. ')end
if a5 and A.S(b.hero)==a5.cid then b.Jobs.current=a5;d.job,d.jobTitle=a5.roleId,a5.posTitle..' · '..(a5.employer or'');I=I..g(false,'Your post was kept for you. ')end
d.vet={y=b.year,w=1,m=bA and 1 or 0,live=1}x.add(g(false,'The front. ')..I,true)return g(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..I..(bA and g(false,'A medal on your chest. ')or'')..g(false,'How the war ends will be decided without you.')
end
function x.warStart(aB)local n=aB.co
local w=#A.Countries()aB.foe=w>1 and(n+R(w-1)-1)%w+1 or nil
aB.y0=b.year
end
function x.warEnd(aB)local b8=R(100)<=55+(aB.tilt or 0)local j={k='war',y=aB.y0 or b.year,e=b.year,a=aB.co,b=aB.foe,w=(b8 or not aB.foe)and aB.co or aB.foe,why=1+(aB.y0 or 0)%#ce}
x.own[#x.own+1]=j
local d=b.person
if d and d.vet and d.vet.live then
d.vet.live=nil;d.vet.w=b8 and 1 or 0
x.add(b8 and g(false,'The war is won: the town greets you as a hero.')or g(false,'The war is lost. People avoid the subject.'),true)
if b8 and A.S(b.hero)then b.Politics.addFame(A.S(b.hero),d.vet.m==1 and 25 or 14)end
end
b.log(g(false,'Peace'),x.eventText(j)..'.')end
local function dR()local d=b.person
b.header(g(false,'Fate'),x.standing())b.tabs({g(false,'My life'),g(false,'Before'),g(false,'The world')})
local al={}if b.filter==1 then for Z=#x.life,1,-1 do local j=x.life[Z];al[#al+1]={j[2],j[3],j[4]}end
elseif b.filter==2 then for K,j in ipairs(x.before)do al[#al+1]={j[1],j[2]}end
else
for K,dY in ipairs({x.world(),x.own})do for K,j in ipairs(dY)do al[#al+1]={eh(j),x.eventText(j)..'.',aK(j,A.C(b.hero))and j.k~='slump'and j.k~='flu'and 1 or nil}end end
table.sort(al,function(f,k)return tostring(f[1])>tostring(k[1])end)end
if#al==0 then b.wrap(b.filter==2 and g(false,'No old papers have survived about this hero.')or g(false,'Empty so far.'),216,444,26)end
local cy=U()==0 and cc.pending
local f,k=b.pager(cy and 640 or 716,#al,cy and 6 or 7)if cy then b.btn(8,700,464,64,g(false,'Go on: the first day'),b.go('story'))end
for h=f,k do
local c,j=208+(h-f)*71,al[h]local aN=#tostring(j[1])>4
b.bold(16,c+2,tostring(j[1]),aN and 96 or 56,aN and 17 or 20)b.ink(aN and 116 or 78,c+2,j[3]and 6 or 2,60)local a=aN and 130 or 94
b.wrapAt(j[2],a,c,470-a,21,3)end
b.bottom(b.go('hero'))end
local function bP()x.own,x.before,x.life,x.seen,x.ruin,x.freed={},{},{},{},nil,nil end
M.reg('past',{reset=bP,city_mod=eb,day_step=function(d)if d.alive then em(d)end end,extra=function()return{w=x.own,b=x.before,l=x.life,s=x.seen,r=x.ruin,f=x.freed,v=b.person and b.person.vet}end,setExtra=function(a)bP()
x.own,x.before,x.life,x.seen,x.ruin,x.freed=a.w or{},a.b or{},a.l or{},a.s or{},a.r,a.f
if b.person then b.person.vet=a.v end
if x.ruin and#A.Cities()>0 then bR.refresh()end
end,screens={life=dR},})
end
do
local b=M.V
local T,D,z,ai,aw=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.clamp
local g=b.L
local A,bw,Y,P,aF=b.World,b.Know,b.Hero,b.Scene,b.EduLaw
local R=P.dice
local function S(L)return g(L[1],L[2])end
local o={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}b.Prison=o
local function U()return b.elapsed or 0 end
function b.jailed()return(aF.prisonDays or 0)>0 end
local dv={{'quiet',{false,'Keep quiet'},{false,'stress -4 a day, the guards are pleased'}},
{'work',{false,'Work in the shop'},{false,'$1 a day, guards +, metalwork'}},{'books',{false,'The library'},{false,'law and science grow, stress -3 a day'}},
{'gym',{false,'The yard and weights'},{false,'strength and fighting, health'}},{'gang',{false,'Stay with the gang'},{false,'respect +, guards -, useful contacts'}},
{'dig',{false,'Prepare an escape'},{false,'the tunnel grows, but if caught: term +10%'}},}P.ext.resp=function(K,L)o.resp=aw(o.resp+L,0,100);return g(false,'Respect ')..(L>0 and'+'or'')..L..'.'end
P.ext.guard=function(K,L)o.guard=aw(o.guard+L,0,100);return g(false,'Guards ')..(L>0 and'+'or'')..L..'.'end
P.ext.days=function(K,L)if not b.jailed()then return end;aF.prisonDays=z(1,aF.prisonDays+L);return(L>0 and g(false,'Term +')or g(false,'Term '))..L..g(false,' days.')end
local function cn(d,f,dV,dL)local J=R(100)<=30+d.stats[1]*4+Y.craftLevel(d,24)/2
return P.fx(d,J and dV or dL,f)..(J and g(false,' You held your ground.')or g(false,' It went badly.'))end
P.add({jail_first={jail=true,t={false,'The cell'},x={false,'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
o={{{false,'Take the place by the door'},{guard=4,health=-3,resp=2},{false,'For a week you studied the draught. It came at three sharp.'}},{{false,'Tell a story'},{resp=10,mood=6},{false,'They listened till dawn. You got the place by the window, for the sequel.'}},{{false,'"Yes: move over"'},function(d,f)return cn(d,f,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={false,'The ration'},x={false,'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
o={{{false,'Take it back'},function(d,f)return cn(d,f,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{false,'Give him the other half too'},{satiety=-14,resp=6},{false,'He was taken aback. The next day he brought sugar.'}},{{false,'Call the guards'},{guard=10,resp=-16},{false,'The bread was returned. The talk at the table stopped for a long time.'}}}},
jail_letter={jail=true,t={false,'A letter'},x={false,'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
o={{{false,'Reread it and answer'},{stress=-14,mood=12},{false,'The answer took three evenings. The part about the goose came out best.'}},{{false,'Read it aloud to the cell'},{resp=8,stress=-8},{false,'Everyone worried about the goose. His name was put to a vote.'}}}},
jail_shiv={jail=true,t={false,'The search'},x={false,'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
o={{{false,'Take the blame'},{days=7,resp=22,guard=-14},{false,'The punishment cell, cold, hot water twice a day. But your back is now covered.'}},{{false,'"It is not mine"'},{guard=-4,resp=2,stress=8},{false,'They did not believe you, but could not prove it.'}},{{false,'Point at your neighbour'},{guard=14,resp=-26,health=-8},{false,'You were moved to another cell. The rumour got there first.'}}}},
jail_chess={jail=true,t={false,'A game with the governor'},x={false,'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
o={{{false,'Play fair'},function(d,f)local J=R(12)<=d.stats[4];return P.fx(d,J and{guard=16,resp=8}or{guard=8,mood=4},f)..(J and g(false,' Mate in thirty. He was silent for a minute, then asked for a rematch.')or g(false,' You lost beautifully. He appreciated it.'))end},{{false,'Let him win'},{guard=10,mood=-4},{false,'He noticed. But he was pleased.'}},{{false,'Refuse'},{resp=5},{false,'The cell approved. The board stood empty until evening.'}}}},
jail_card={jail=true,t={false,'Cards made of bread'},x={false,'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
o={{{false,'Sit down to play'},function(d,f)local J=R(2)==1;return P.fx(d,J and{resp=8,satiety=12}or{satiety=-8,stress=4},f)..(J and g(false,' You won the queen of spades and ate her.')or g(false,' The socks are gone. They were good socks.'))end},{{false,'Be the judge'},{resp=6,stress=-4},{false,'The judge sleeps best of all.'}}}},
jail_riot={jail=true,t={false,'The riot'},x={false,'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
o={{{false,'Pull a wounded guard out'},{guard=30,days=-10,resp=-8,health=-4},{false,'He shook your hand through the bars. The papers went upstairs.'}},{{false,'Lock yourself in and wait'},{stress=8},{false,'By morning it smelled of smoke and porridge.'}},{{false,'Be in front'},{resp=28,guard=-30,days=14,health=-10},{false,'You held out one night. It will be told about for longer.'}}}},
jail_teach={jail=true,t={false,'Letters'},x={false,'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
o={{{false,'Teach him in the evenings'},{craft={13,6},resp=10,mood=10},{false,'The first thing he read was his own sentence. "Nicely put," he said.'}},{{false,'Read to him yourself'},{resp=5,stress=-6},{false,'You read honestly. Even the dull parts.'}}}},
jail_deal={jail=true,t={false,'An offer'},x={false,'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
o={{{false,'Agree'},{cash=18,resp=20,guard=-8,stress=6},{false,'You were handed cigarettes and somebody else\'s surname.'}},{{false,'Refuse'},{stress=4,mood=4},{false,'He was not offended. He made a note.'}}}},
})P.add({jail_back={jail=true,t={false,'Here again'},x={false,'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
o={{{false,'Embrace the old hands'},{resp=12,mood=4},{false,'They poured you tea as black as a sentence.'}},{{false,'Win the pillow back'},function(d,f)local J=b.Odds.hit((b.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return P.fx(d,J and{resp=14,stress=-6}or{resp=2,satiety=-6},f)..(J and g(false,' The pillow came back, and a blanket with it.')or g(false,' Now the blanket is not yours either.'))end},{{false,'Lie facing the wall'},{stress=-4,guard=4},{false,'The notches had to go on.'}}}},
jail_rat={jail=true,t={false,'Matilda the rat'},x={false,'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
o={{{false,'Share a crust'},{satiety=-5,mood=12},{false,'On the third evening she brought a button. The governor\'s.'}},{{false,'Teach her to carry notes'},function(d,f)local J=b.Odds.hit((b.Odds.calc(25,{{k=4,w=5}})));return P.fx(d,J and{resp=16,mood=6}or{mood=2},f)..(J and g(false,' The post is running. She charges cheese.')or g(false,' She ate the note. Apparently after reading it.'))end}}},
jail_tooth={jail=true,t={false,'A tooth'},x={false,'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
o={{{false,'Do it yourself'},{craft={12,4},resp=12,stress=4},{false,'The tooth flew into the corridor. The guards raised the alarm.'}},{{false,'Demand a doctor'},{guard=-6,resp=8},{false,'The whole cell banged. The doctor came in slippers.'}}}},
jail_choir={jail=true,t={false,'The choir'},x={false,'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
o={{{false,'Sing'},{craft={25,4},guard=8,mood=8},{false,'A pane cracked on the high note. The bars, sadly, did not.'}},{{false,'Turn the pages'},{guard=5,stress=-4},{false,'You turned two at once. Nobody noticed.'}}}},
jail_wall={jail=true,t={false,'Knocking in the wall'},x={false,'Someone taps letters behind the wall. The same word for three nights.'},o={{{false,'Work the word out'},function(d,f)local J=b.Odds.hit((b.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if J then o.dig=D(100,o.dig+12)end;return J and g(false,'"Third brick from the left." The brick is indeed loose.')or g(false,'It says "porridge". Perhaps he is simply hungry.')end},{{false,'Knock back'},{mood=10,stress=-4},{false,'You traded a joke. Both laughed, through a metre of brick.'}},{{false,'Tell the guards'},{guard=14,resp=-18},{false,'The knocking stopped. The silence was worse.'}}}},
jail_cook={jail=true,t={false,'The cook is ill'},x={false,'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
o={{{false,'Take the cauldron'},{craft={20,6},resp=12,satiety=18,guard=6},{false,'Even the watchtower asked for seconds.'}},{{false,'Carry off the onion'},{resp=6,satiety=6},{false,'It was divided with a thread, into eight.'}}}},
jail_tailor={jail=true,t={false,'The governor\'s uniform'},x={false,'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
o={{{false,'Let out the seams'},{craft={2,5},guard=16},{false,'At the parade he breathed. For the first time in a year.'}},{{false,'Sew a complaint into the lining'},{resp=18,guard=-6,mood=10},{false,'The inspector found it while hanging the coat up. They began to salt the porridge.'}}}},
jail_snow={jail=true,t={false,'The yard'},x={false,'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
o={{{false,'Work with a will'},{health=4,guard=6,stress=-8},{false,'Your hands remembered they were hands.'}},{{false,'Build the governor'},{resp=12,guard=-4,mood=8},{false,'A good likeness, the belly above all. He came to see it himself.'}}}},
jail_judge={jail=true,t={false,'The judge next door'},x={false,'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
o={{{false,'Give it up for law lessons'},{craft={14,8},resp=-2},{false,'He went through your case for two evenings and found three mistakes. Two of them yours.'}},{{false,'Put him on trial'},{resp=14,mood=8},{false,'He was sentenced to mop the floor. He did not appeal.'}}}},
jail_boots={jail=true,t={false,'Boots'},x={false,'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
o={{{false,'Wrestle for them'},function(d,f)return cn(d,f,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{false,'Propose drawing lots'},{resp=8},{false,'The man with the wooden leg won. He took one.'}}}},
jail_doctor={jail=true,t={false,'The sick ward'},x={false,'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
o={{{false,'Cough convincingly'},function(d,f)local J=b.Odds.hit((b.Odds.calc(30,{{k=5,w=5}})));return P.fx(d,J and{health=10,stress=-12}or{guard=-5,stress=3},f)..(J and g(false,' A week by the river. The steamers hooted for you personally.')or g(false,' "A stage cough, fifth row," the doctor wrote.'))end},{{false,'Help him with the sick'},{craft={12,6},guard=10},{false,'He taught you to bandage and to keep quiet.'}}}},
jail_paint={jail=true,t={false,'The portrait'},x={false,'A guard asks you to draw his bride from a description. The description is: "beautiful".'},o={{{false,'Draw her'},{guard=12,mood=6},{false,'The bride said it was like her. The wedding was not called off.'}},{{false,'Take payment in bread first'},{satiety=16,resp=6},{false,'Four of you drew it. The nose was a joint effort.'}}}},
jail_bird={jail=true,t={false,'A bird in the corridor'},x={false,'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
o={{{false,'Let her out by the laundry window'},{mood=14,resp=6},{false,'She flew. Nobody swore that evening.'}},{{false,'Remember where the window is'},function(d,f)o.dig=D(100,o.dig+10);return P.fx(d,{mood=4},f)..g(false,' The bird showed the way. All that remains is to be thinner.')end}}},
})local cd={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function o.has(E)local t=A.Cities()[E]return t and not t.ghost and(A.Countries()[t.country].cap==E or t.class>=3 and b.roll(E,611,3)==1)or false
end
function o.town(E)if not E or o.has(E)then return E end
local a,c=A.xy(A.cityHex(E));local aW,ch
for h,t in ipairs(A.Cities())do if t.country==A.Cities()[E].country and o.has(h)then local f,k=A.xy(A.cityHex(h));local B=(f-a)^2+(k-c)^2;if not ch or B<ch then aW,ch=h,B end end end
return aW or E
end
function o.enter(aX)local E=A.S(b.hero)local bF=aX>7 and o.town(E)or E
o.from=nil
if bF and bF~=E then
o.from=E
if b.Runs then b.Runs.cur=nil end;if b.Trip then b.Trip.cur=nil end
b.hero=A.cityHex(bF);b.sel,b.center=b.hero,b.hero
b.Items.onHexEnter(b.hero);b.Transit.syncHere();A.updateRoutes()bw.onArrive(bF);if b.Store.swapActiveTown then b.Store.swapActiveTown(bF)end
b.log(g(false,'Court'),g(false,'Your town has no prison. A barred railway car took you to ')..A.title(A.Cities()[bF])..'.')end
if aX>7 and b.Purse then b.Purse.seize()end
o.act,o.resp,o.guard,o.dig,o.total,o.served='quiet',15+D(25,(b.Under and b.Under.rank or 0)*10),50,0,aX,0
o.terms,o.asked,o.next=o.terms+1,-99,U()+8+R(4)P.q={}if b.Events then b.Events.pending=nil end
if b.Social then b.Social.pendingReq=nil end
local q=b.Politics
if q then
for E,i in pairs(q.fame)do q.fame[E]=i<0 and i or T(i*0.45)end
if b.Mayor then b.Mayor.fall(g(false,'The sentence is in force: you are no longer mayor.'))end
end
for K,n in ipairs(bw.contacts)do n.trust=z(5,T((n.trust or 14)*0.75))end
if o.terms<=2 then P.push(o.terms==2 and'jail_back'or'jail_first',{})else o.next=U()+3 end
end
function o.parole()local d=b.person
local k=b.Code.board()-o.served
if k>0 then return false,o.kind=='death'and g(false,'The board does not hear those sentenced to death.')or g(false,'You may ask in: ')..b.Code.span(k)..'.'end
if U()-o.asked<14 then return false,g(false,'The board meets every two weeks.')end
return M.tx(function()o.asked=U()local dN=aw(o.guard-10+d.stats[5]*2+T(Y.craftLevel(d,14)/3)-o.terms*8-(o.kills or 0)*12,3,92)
if R(100)<=dN then
aF.prisonDays=1;o.kind,o.kill=nil,nil
b.err=g(false,'The board agreed: you are free tomorrow.')else b.err=g(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
function o.late(w)return z(w,T(D(o.total,9000)/10))end
function o.escape()return M.tx(function()o.e=b.Escape.new();b.screen='escape';return true end)end
function o.escaped(J)local d=b.person
return M.tx(function()o.e=nil
if J then
local ay=aF.prisonDays
aF.prisonDays=0
local E=A.S(b.hero)or 1
local d_=aF.openCase(E,g(false,'Escape'),200,D(25*365,ay)+40+D(365,T(ay/4)),10)d_.kills=o.kills;o.kind,o.kill,o.kills=nil,nil,nil
if b.Past then b.Past.add(g(false,'Escaped from prison. This country is now looking for you.'),true)end
b.err=g(false,'You are out. Better cross the border within ten days.')b.screen=A.S(b.hero)and'place'or'map'else
o.dig=20;o.guard=z(0,o.guard-30)local bk=o.late(25);aF.prisonDays=aF.prisonDays+bk;o.total=o.total+bk;d.health=z(8,d.health-10)
b.err=g(false,'Caught in the yard. Term +')..b.Code.span(bk)..'.';b.screen='prison'end
return true
end)end
local function ck(d)if not b.jailed()then
if o.from and o.total>0 then local w=8;d.cash=d.cash+w;b.err=g(false,'You are free. This is ')..A.title(A.city(b.hero))..g(false,'; you were given $8 for the way home.');b.log(g(false,'Prison'),b.err);o.from=nil end
return
end
o.served=o.served+1
local f=o.act
local function bE(w)d.stress=aw((d.stress or 0)+w,0,100)end
if f=='quiet'then bE(-4);if o.served%3==0 then o.guard=D(100,o.guard+1)end
elseif f=='work'then d.cash=d.cash+1;bE(-1);o.guard=D(100,o.guard+1);if o.served%4==0 then Y.gainCraft(d,3,1)end
elseif f=='books'then bE(-3);if o.served%3==0 then Y.gainCraft(d,o.served%2==0 and 14 or 13,1)end
elseif f=='gym'then bE(-2);Y.heal(d,1);if o.served%4==0 then Y.gainCraft(d,24,1)end;b.Odds.grow(1,3)elseif f=='gang'then
o.resp=D(100,o.resp+1);if o.served%2==0 then o.guard=z(0,o.guard-1)end
if o.served%5==0 then Y.gainCraft(d,24,1)end
elseif f=='dig'then
o.dig=D(100,o.dig+4+T(d.stats[1]/4));bE(1)if R(100)<=(o.guard<35 and 5 or 3)then
local bk=o.late(20);aF.prisonDays=aF.prisonDays+bk;o.total=o.total+bk;o.dig,o.guard,o.act=0,z(0,o.guard-25),'quiet'
b.log(g(false,'Prison'),g(false,'The tunnel was found. Term +')..b.Code.span(bk)..'.')end
end
if o.resp<12 and R(12)==1 then d.health=z(8,d.health-6);bE(6);b.log(g(false,'Prison'),g(false,'At night they took your blanket and parcel.'))end
if U()>=o.next and aF.prisonDays>2 and not P.q[1]then
o.told=o.told or{}local ay={};for Z,p in ipairs(cd)do if not o.told[Z]then ay[#ay+1]=Z end end
if#ay==0 then o.told={};for Z=1,#cd do ay[Z]=Z end end
local Z=ay[R(#ay)];local h=cd[Z]
if P.push(h,{})then o.told[Z]=1;o.last=h;o.next=U()+7+R(6)+T(D(o.total,9000)/60)end
end
end
local function dQ()local d=b.person
if not b.jailed()then b.screen=A.S(b.hero)and'place'or'map';return end
if o.e then b.screen='escape';return end
local B=aF.prisonDays
b.header(g(false,'Prison of ')..A.title(A.city(b.hero)),b.Code.left()..(o.terms>1 and g(false,' · sentence number ')..o.terms or''))b.bar(70,g(false,'Health'),d.health,100)b.bar(102,g(false,'Stress'),d.stress or 0,100)
b.bar(134,g(false,'Respect'),o.resp,100)b.bar(166,g(false,'Guards'),o.guard,100)b.bold(16,202,g(false,'How the days are spent'),448,19)for Z,f in ipairs(dv)do
local c=230+(Z-1)*60
local de=o.act==f[1]b.card(8,c,464,55,function()M.tx(function()o.act=f[1]end)end)
if de then b.box(11,c+3,458,49);b.box(12,c+4,456,47)end
b.bold(20,c+5,(de and'● 'or'')..S(f[2])..(f[1]=='dig'and o.dig>0 and' · '..o.dig..'%'or''),440,19)b.text(20,c+30,S(f[3]),440,16)end
b.btn(8,598,110,56,g(false,'Day'),function()b.Week.advanceTurn(1)end)
b.btn(126,598,110,56,g(false,'Week'),function()b.Week.advanceTurn(D(7,B))end)b.btn(244,598,110,56,g(false,'Month'),function()b.Week.advanceTurn(D(30,B))end)b.btn(362,598,110,56,B<365 and g(false,'To the end')or g(false,'Year'),function()b.Week.advanceTurn(D(365,B))end)
if o.dig>=100 then b.btn(8,660,149,56,g(false,'Escape!'),function()b.confirm(g(false,'Escape tonight?'),g(false,'If caught, the term grows by a tenth. If you get away, this country will look for you.'),o.escape,g(false,'Escape'))end)
else b.btn(8,660,149,56,g(false,'Parole'),function()local J,_=o.parole();if not J then b.err=_ end end)end
b.btn(165,660,150,56,g(false,'Petitions'),b.go('plea'))b.btn(323,660,149,56,g(false,'Menu'),b.go('menu'))b.text(16,728,g(false,'Life goes on outside. A record closes the town hall'),448,17)
b.text(16,750,g(false,'and public service for three years.'),448,17)end
local function bP()o.from,o.e=nil,nil;o.act,o.resp,o.guard,o.dig,o.total,o.served,o.terms,o.asked,o.next,o.last='quiet',15,50,0,0,0,0,-99,0,nil end
M.reg('prison',{reset=bP,day_step=ck,extra=function()return{a=o.act,r=o.resp,g=o.guard,d=o.dig,t=o.total,s=o.served,n=o.terms,k=o.asked,x=o.next,l=o.last,f=o.from,e=o.e}end,setExtra=function(a)bP();o.from,o.e=a.f,a.e;o.act,o.resp,o.guard,o.dig,o.total,o.served,o.terms,o.asked,o.next,o.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=dQ},})
end
