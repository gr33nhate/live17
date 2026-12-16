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
local dw={{'store',{'˜'},{' -5%'},{'X’MKÕy^ 5%,C‡*ˆeK@'},0.10},
{'office',{'˝'},{'⁄AKY'},{'ON◊Ã*ˆ^K@ ˘LJ ÕHﬁ“Wd=Õ,C‡*ˆeKÁ'},0.12},{'canteen',{'˜'},{' +6%, '},{'ˆ◊Ã*ˆ^ 6% ÕV@&LC*„^ qHjfÕ'},0.10},
{'fix',{'–†'},{'TA]Zq‰'},{'Ã«⁄@UL+@QeA]Zhf‹'},0.12},{'power',{'˜'},{' '},{'X]∆Aÿ¡V~[A‘E“DQCQ'},0.16},
{'lab',{'˝R«G÷'},{'˘ +$1'},{'“JtE‰^ $1,C‡*ˆeK@'},0.18},{'dock',{'˙'},{'⁄ÿM -50%'},{'⁄ÿMA]KÕy,O’ y^ 5%d=Õ'},0.12},
{'show',{'ı'},{' +8%'},{'’ y^ 8%d=Õ,C‡*ˆeKÁ'},0.10},}local dz,dC={'store','office','canteen','fix','power','lab','dock'},{'store','office','canteen','show','dock'}
local bS={{'bread',{'–•yLdMy'},'loaf',0.10,0,1.15,1},{'meat',{'–ú  '},'sausage',0.14,1,1.05,1},{'fruit',{'˙ˇ  —Ñ'},'apple',0.08,0,1.05,1},{'wear',{'˙'},'coat',0.16,2,0.9,1},
{'shoes',{'˙  '},'boot',0.16,2,0.85,1},{'ware',{'s[V”G@÷'},'pot',0.12,1,0.95,1},{'toys',{'–ò«»LÊU'},'ball',0.12,1,0.85,2},{'beauty',{'˛L ÌYÎ'},'bottle',0.16,3,0.75,2},
{'furn',{'–ú'},'chair',0.22,4,0.65,2},{'tech',{'–†L  UM'},'radio',0.28,5,0.7,2,1925},{'jewel',{'–ßuL WG'},'watch',0.34,7,0.5,3},{'cafe',{'–ë—Ñ'},'cup',0.14,1,1,1},
}local dB={{'pot','radiator','tool'},{'roll','coat','boot'},{'crate','chair','roll'},{'loaf','can','bottle'},{'battery','radio','wheel'}}local at,bg={},{}for K,B in ipairs(bS)do at[B[1]]=B end
for K,B in ipairs(dw)do bg[B[1]]=B end
local bi={a=1,b=2,c=3}
local dy={{1,1,0,1,1,0.04,0},{1,1.4,0,1,1.5,0.30,1870},{1,0.9,3,1,1,0.38,1860},{0.5,1.6,0,1,2,0.85,1955},}local dD={{1,1,0,1,1,0.04,0},{1,1,1,1.05,1,0.22,1880},{0.5,1.15,0,1.2,1.3,0.45,1950}}local cR={{{'–ìL^~@='},{'–¢MÀC*»'},{'–¢ÀC*»'},{'–õ '}},
{{'–†ÀC*»'},{'–úU„»C*»'},{'–£ÀC*»'},{'–¢M˘»ÍÁN'}},{{'ıNÿ»LB'},{'¿'},{'˜GÀC*»'},{'–õU◊E'}},
{{'¿‡LƒÀ'},{'¿ '},{'–úhÀZÂÀ'},{'–õU EJ@'}},{{'˜GCÃ»'},{'ﬂ≈GÀC*»'},{'˜f GTCÃ»'},{'˜ÃEÀÍÁN'}},
}local dE={{'¿'},{'ıo&ÀLÚ'},{'˜'}}function q.gears(i)return ab.retail(i)and dD or dy end
function q.gearName(i,w)return S((ab.retail(i)and dE or cR[i.prof or 1]or cR[1])[w])end
local function aU(l)local h,e=l:match('^(%a+)(%d*)$');return h,tonumber(e)or 1 end
q.split=aU
function q.works(h)return bi[h]~=nil or at[h]~=nil end
function q.name(i,h)if h=='empty'then return g('¿GOÔˇU')end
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
function q.stats(i)local r=q.rooms(i)local t=A.Cities()[i.cid]local ck=t and t.class or 1
if i.st and i.st.y==b.year and i.st.cl==ck then return i.st end
local B,cQ=ab.FORMATS[i.fmt],q.gears(i)local l={y=b.year,cl=ck,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local br,ch={},{}for K,ag in ipairs(r)do for K,j in ipairs(ag)do
local h,e=aU(j)l.total=l.total+1
if q.works(h)then
local p,bx=cQ[e]or cQ[1],at[h]l.n=l.n+1
br[h]=(br[h]or 0)+1
if br[h]==1 then l.kinds=l.kinds+1 end
local cj=B[5]*B[6]*p[2]l.slots=l.slots+z(1,bJ(B[5]*p[1]))
l.cap=l.cap+cj
local cJ=cj*p[4]*z(0.35,1-0.09*(l.n-1))*(br[h]>1 and(bx and 0.6 or 0.9)or 1)if bx then cJ=cJ*bx[6]*(ck<bx[7]and 0.5 or 1)end
l.dem=l.dem+cJ
l.val=l.val+cj*(p[3]+(bx and bx[5]or 0))l.wear=l.wear+p[5]else ch[h]=(ch[h]or 0)+1 end
end end
local function f(h,_)return D(ch[h]or 0,_)end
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
local function dr(i,w,bL)if bq(i)<w then b.err=g('¯ ')..b.dollars(w)..g('AÚLÍÕ=AÔR.');return false end
return M.tx(function()ab.payFrom(i,w);bL();q.sync(i);return true end)end
local function ed(i,h)if bi[h]then return 0.10+0.05*bi[h]end
return at[h]and at[h][4]or bg[h][5]end
function q.roomCost(i,h)return z(6,ai(cA(i)*ed(i,h)))end
function q.gearCost(i,e)return z(5,ai(cA(i)*q.gears(i)[e][6]))end
function q.setRoom(i,f,n,h)local ag=q.rooms(i)[f]if not ag or not ag[n]or not(q.works(h)or bg[h])then return false end
local b6=aU(ag[n])if b6==h then return false end
if at[h]and at[h][8]and b.year<at[h][8]then b.err=g('–¢~S ˇ¡∆›[ˆFs⁄ot ')..at[h][8]..g(' .');return false end
if q.works(b6)and not q.works(h)and q.stats(i).n<=1 then b.err=g('–≠GOh‹ZÔGV“KWpI@Q.');return false end
return dr(i,q.roomCost(i,h),function()ag[n]=q.works(h)and h.. 1 or h end)
end
function q.setGear(i,f,n,e)local ag=q.rooms(i)[f]local h,b6=aU(ag and ag[n]or'empty')local p=q.gears(i)[e]if not q.works(h)or not p or b6==e then return false end
if b.year<p[7]then b.err=g('–¢~SPÃ«⁄@U ˇ¡DQFs⁄ot ')..p[7]..g(' .');return false end
return dr(i,q.gearCost(i,e),function()ag[n]=h..e;i.cond=D(10,i.cond+1)b.log(g('˛'),i.name..': '..b.lower(q.gearName(i,e))..', '..b.lower(q.name(i,h))..'.')end)end
function q.canAdd(i,f)local r=q.rooms(i)if q.total(i)>=q.limit(i)or i.b then return false end
if f==#r+1 then return f<=cP and q.limit(i)>2 end
return r[f]~=nil and#r[f]<(f==1 and cX or#r[f-1])end
function q.job(i,f)local w=q.total(i)local n=ai(cA(i)*0.36*(1+0.12*(w-1))*(f>1 and 1.15 or 1))local k=i.b
if k then return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=k.fl,mw=z(1,bJ(k.mw)),mat=0}end
return{cid=i.cid,i=2000+i.id,a='sec',fid=i.id,fl=f,mw=z(3,ai(n*0.5/a1.wage(i.cid))),mat=ai(n*0.3)}end
function q.begin(ax,ap)local i=a1.firm(ax.fid)if not i or not i.b and not q.canAdd(i,ax.fl)then return false end
local a9=ap.crew and ax.mat or ap.first
if bq(i)<a9 then return false,g('¯ ')..b.dollars(a9)..'.'end
if ap.crew and ap.crew>(i.workers or 0)-a1.away(i)then return false,g('˜]ÃÀ◊Ã‡DQ.')end
return M.tx(function()ab.payFrom(i,a9)
local H={k='shop',f=i.id,fl=ax.fl,mw=ax.mw}if ap.crew then H.cw={f=i.id,n=ap.crew};H.w=a1.crewWeeks(ax.mw,ap.crew)else local dk=ap.price-ap.first;H.w=ap.weeks;H.ct={n=S(ap.name),p=ap.pace or ap.n,r=dk,q=bJ(dk/ap.weeks),d=ap.late,s=ap.scam,e=ap.early,t=ap.weeks}end
i.b=H
b.log(g('˜'),i.name..g(':^Â*ËREM,Dh=w')..H.w..'.')return true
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
i.lastEvent=g('¿&REM‘G@F–†oVGA∆dQ.')b.log(g('˜'),i.name..g(':ËREM‘G@.'))if aS and not aS.stopReason then aS.stopReason=i.name..g(':ËREM‘G@.')end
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
q.f=aw(q.f,1,#r);q.c=aw(q.c,1,#r[q.f])local bs=ab.retail(i)b.header(i.name,A.title(A.Cities()[i.cid])..g('zOÔˇU ')..q.total(i)..g('  ')..q.limit(i)..g('zPÃ«⁄@UZ')..i.cond..'/10')
local h=aj(i)if not a3 or a3.k~=h then a3={k=h,out=dM(i)}end
local d7=b.oy
b.oy=0
af.show(a3.out)if bs then b.bold(aE+T(#r[#r]*ae/2)-73,ah-#r*am-29,i.fmt==9 and g('–£¯–òı–ï–†–ú–ê–ì')or g('–ú–ê–ì–ê–ó–ò¯'),146,15,true)end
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
local ax=q.job(i,q.add)b.bold(16,c,q.add==#r+1 and g('¯ —ç')or q.add==1 and g('¿&REMCÃ’')or g('¿&REM^·*Z')..q.add,448,21)b.wrap(g('sREO‡»LJA◊Ã‡F–ßG *dQVqoV~[p~Â.'),c+28,444,21,2)
b.btn(8,c+80,464,54,g('ÏIHCEoyzP~W ')..b.dollars(a1.usual(i.cid,ax)),function()a1.tender(ax)end)else
b.bold(16,c,q.name(i,V)..(#r>1 and g(' ¬∑ —ç ')..q.f or''),448,21)local cH
if q.works(V)then
local p,B=q.gears(i)[e],ab.FORMATS[i.fmt]cH=q.gearName(i,e)..g('. –ú: ')..z(1,bJ(B[5]*p[1]))..g(',…t ')..ai(B[5]*B[6]*p[2])..g('  ˆ.')..(at[V]and(A.Cities()[i.cid].class or 1)<at[V][7]and g(' –ìEjVNBW”.')or'')
else cH=bg[V]and b.upper(S(bg[V][4]))..'.'or g('–ìCfL·”F–†oVG “rdQ.')end
b.wrap(cH,c+28,444,21,2)local dt=q.works(V)b.btn(8,c+80,dt and 228 or 464,54,V=='empty'and g('–ßG “rdQ?')or g('ﬂ+„U'),function()q.mode='room';b.screen='plant_pick'end)
if dt then b.btn(244,c+80,228,54,g('˙Ã«⁄@U'),function()q.mode='gear';b.screen='plant_pick'end)end
end
if i.b then
local ds=i.b.st or i.b.cw and i.b.cw.n<1
b.text(16,c+146,ds and g('˜EMCGo.')or g('˜EoeF˙ÿWrDh=w')..i.b.w..(i.b.ct and i.b.ct.r>0 and g('Vˇ¡pYœH ')..b.dollars(i.b.ct.r)or'')..'.',448,18)
if ds then b.btn(268,c+138,204,42,g('¯ ˆ'),function()a1.tender(q.job(i,i.b.fl))end)end
else b.text(16,c+146,g('ıSjRK◊Ã‡ ')..l.slots..g(',^MÊ ˘fZ$')..l.val..'.',448,18)end
local d4=(i.hasManager and({2,3,12})[i.mgrTier]or 1)+l.order
b.wrap(l.teams>d4 and g('˙TDZhŸwNQe qH…«»F¯fiIˆˇLJÍGI.')or bs and g('–†Àﬁ“›[ˆd=ÕV„P+~.')or g('–†ÀL“JOU€ˆ ˘f,P+~‘EdN¡jfÕ.'),c+172,444,20,2)
b.btn(8,c+218,228,52,g('ﬂ…ÿ’'),function()if b.Trip then b.Trip.owner(i)end end)if bs then b.btn(244,c+218,228,52,g('˝  ˆ'),function()b.open('business',1)end)else b.btn(244,c+218,228,52,g('–ó '),function()dJ.showFirm(i)end)end
b.bottom(function()b.open('business',1)end)end
local function bC()local i=dn()if not i then b.screen='business';return end
local ag=q.rooms(i)[q.f]local j=ag and ag[q.c]if not j then b.screen='plant';return end
local V,e=aU(j)local c0=b.go('plant')if q.mode=='gear'and q.works(V)then
b.header(g('˙Ã«⁄@U'),q.name(i,V))local c=78
for w,p in ipairs(q.gears(i))do
local dZ=b.year<p[7]b.card(8,c,464,116)b.bold(18,c+8,q.gearName(i,w),440,20)local I=ai((p[2]-1)*100)local t={}if I~=0 then t[#t+1]=g(' ')..(I>0 and'+'or'')..I..'%'end
if p[1]<1 then t[#t+1]=g('ˆ“A]ZfÕ')end
if p[3]>0 then t[#t+1]=g('˘ +$')..p[3]end
if p[4]>1 then t[#t+1]=g(' +')..ai((p[4]-1)*100)..'%'end
if p[5]>1 and#t<3 then t[#t+1]=g('TdRq')end
b.wrap(#t>0 and b.upper(table.concat(t,', '))..'.'or g('˛¡Õ]L›GF–õ€He∆„.'),c+34,440,18,2)if w==e then b.text(18,c+84,g('˜GoCu'),440,18)elseif dZ then b.text(18,c+84,g('soeA ')..p[7]..g(' '),440,18)
else b.btn(264,c+70,200,42,g('˝ ¬∑ ')..b.dollars(q.gearCost(i,w)),function()if q.setGear(i,q.f,q.c,w)then b.screen='plant'end end)end
c=c+124
end
b.wrap(g('˜*EPÃ«⁄@UL¡^ WF¿YLÚKY,OGLÍÕ=M.'),c+4,444,21,2)
b.bottom(c0);return
end
b.header(g('–ßG “rdQ?'),g('MLÍÕ¡w')..b.dollars(bq(i)))local ak={}if ab.retail(i)then for K,B in ipairs(bS)do ak[#ak+1]={B[1],B[8]and b.year<B[8]and g(' ')..B[8]..g(' ')or(A.Cities()[i.cid].class or 1)<B[7]and g(' ')or B[5]>0 and g('⁄E‰^ $')..B[5]or g('NÚKf')}end
else for K,h in ipairs({'a','b','c'})do ak[#ak+1]={h,g('˘')}end end
for K,h in ipairs(ab.retail(i)and dC or dz)do ak[#ak+1]={h,S(bg[h][3])}end
for G,B in ipairs(ak)do
local a,c=8+(G-1)%2*234,76+T((G-1)/2)*67
b.card(a,c,230,61,function()if B[1]==V or q.setRoom(i,q.f,q.c,B[1])then b.screen='plant'end end)
b.bold(a+10,c+7,q.name(i,B[1]),212,18)b.text(a+10,c+34,(B[1]==V and g('')or b.dollars(q.roomCost(i,B[1])))..' ¬∑ '..B[2],212,16)end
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
local b1,bN={},{}
function ac.show(aj,aE,as,bf,an,bL,bH)local I=b1[aj]if not I then
bH=bH or{0.5,0.5,0,0}af.begin(aE,as,bf,an,bH[1],bH[2],bH[3],bH[4]);af.at(0,0)local d2=af.lod;af.lod=0
bL()af.lod=d2
I=af.tidy(14);af.out={}b1[aj]=I;bN[#bN+1]=aj
if#bN>4 then b1[table.remove(bN,1)]=nil end
end
if b.dry then return end
af.show(I)end
function ac.forget()b1,bN={},{}end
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
local bd,cr,c1={},false,0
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
if cr then f,k=k,f end;cr=not cr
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
local bX=H.arms or{15,46,-15,46}local function dj(cF,b0,C,V)local dc,dd=(cF+b0)/2+(b0>=cF and 3 or-3),(74+C)/2-5
aA(u(b0),v(C),z(1,3.4*h),2);cw(u(dc),v(dd),3.8*h,u(b0),v(C),3*h,V);cw(u(cF),v(73),4.8*h,u(dc),v(dd),4*h,V)end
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
local cY={{'¯ '},{'ÏW,ÓddyM'},{'–•EC“YT'},{'–ëˇ!'}}function ac.seal(bt,eo)local a,c=240,190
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
function ar.page(aj,c)local cT={{'–ß '},{'˝ '},{'–ßÍoe'}}
local r=bT[aj]for h=2,#r do
b.bold(16,c,g(cT[h-1][1],cT[h-1][2]),448,22);b.ink(16,c+30,60,2)c=b.wrap(g(r[h][1],r[h][2]),c+36,444,24)+12
end
return c
end
function ar.gate(aj)local r=bT[aj]if ar.seen[aj]and ar.over~=aj then return false end
b.header(g(r[1][1],r[1][2]),g(''))ar.page(aj,84)b.btn(8,600,464,70,g('¿'),function()ar.seen[aj]=1;ar.over=nil;b.dirty=true end)return true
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
local a8={work={{'+K«Sp]'},{'–¢BMˆÓ ˘,LDfƒWÁV~G÷i‰A“ *~Z.'},5},
study={{' '},{'–£ÂÓ]KV~ACGW]LAÍ˘C*ﬁQ’.'},8},fair={{'+…ÿ’'},{'¿Ù=À,PRL ˆCÚGMÈFﬂ⁄OMXH G@LË≈qHƒ.'},4},
audit={{'›N~'},{'ı *≈Ud€ÌÍ˘∆C”eCÍ˘ÈF–†Nor œ”.'},5},aid={{'+O≈ˇ'},{'–¢DZ@*Q «:d=ÀjTS,AI„jW.'},6},
}y.KIND=a8
local dH={eng={'work','study','fair'},mgr={'work','fair','audit','study'},fin={'audit','study'},med={'aid','study'},edu={'study','fair'},law={'audit'},press={'fair','audit'},gov={'audit','study'},trade={'fair'},work={'work','fair'},trd={'work','study'}}
local ca={{{'–†IHƒC*TOAœ’'},4,22,3,4,{craft=2},{'˙+KQ=PÿYr J‹F˜*TO¡dRq.'},{stress=6},{'–õUKQyPÿWrCFı„EÒIJ ˘”.'},'work'},
{{'–ßCjRÀÈjRIÈ'},2,6,2,5,'pal',{'˝ qHC*MŒA◊MXJ GV„SDQAƒN Û.'},{mood=4},{'–ì]&JP ÷F–¢‰OyT.'},'work'},
{{'˙ÿHe^ÓŒˆCf'},6,34,3,0,{stress=8},{'¯ˆp]ƒR‹FÏ^JVZNQeB.'},nil,nil,'work'},{{'˜C YÀLfE'},2,10,4,4,{fame=2,mood=6},{'˙CP»,›¡,^“LCMXw˚˛Y ¸.'},{stress=10,p=-1},{'¿IPMXePF˙·Gi+JZ&Cf.'},'work'},
{{'√H¡VG‘]'},5,14,2,0,{craft=2},{'–¢QIÍ‡Yr,K=ÕBJ^jQ.'},nil,nil,'study'},{{'ıNAƒ*=Tpy'},4,12,2,4,{craft=2},{'¯+ÊUÌCGYDZ*F√G ⁄^Yr Õ.'},{energy=-4},{'ÏiŒJ^PYyUF–ëJ Mi÷YAu ÌG.'},'study'},
{{'√[HAE›—Ñ«'},1,6,3,4,{fame=1,mood=6},{'¿E—ÑO≈ÂLCMXw˚ı·GL H  €¸.'},{stress=6},{'˙Qd^CIU˘ZQqFıZZJ^KTG.'},'study'},
{{'s≈ÒhOB '},3,8,2,5,'pal',{'ÏP—äJL^~‹˘CÈOJ.'},{mood=4},{'–¢N∆OU€QA]¡.'},'study'},
{{'˙ÃœBÙ=À'},4,18,2,0,{mood=8},{'ÏA“JjŒV~GIƒRoÚG’,LÚG’V~GIﬁ∆¡iÌY.'},nil,nil,'fair'},
{{'ıÿHiC]SCf['},5,20,3,5,{fame=2},{'˝PhiCf[ GF˝G-G ’K‰PI˘LC.'},{stress=5},{'s⁄JK]F˜EJVZ“rB].'},'fair'},
{{'–†[HÚG»'},2,8,2,5,'pal',{'˙ŒÚG’AANŒJC q^PÃE .'},{mood=-2},{'˝GMÈLIJKQF˜¡dÊ«À.'},'fair'},
{{'s≈qHÓÙ’iÒh'},2,8,4,6,{craft=3},{'–ß”CWAQE ET^jŒFı @œW.'},{p=-2,stress=8},{'ıuOEJ…œF˙fAJ],A]¡.'},'fair'},
{{'sH^YÀ'},5,16,2,4,{craft=2},{'˙L G ZÔ ’J ÕH◊.'},{stress=6},{'¿=V‡U,D„SF√G  N O⁄.'},'audit'},
{{'¿Î‡*Hj»^CY“'},4,22,2,0,{mood=2},{'sd€ÌKÁR,^CY“CGÒELP+i¡+ÍM.'},nil,nil,'audit'},
{{'–†S]&HÊY⁄ˇM'},2,6,3,5,'pal',{'˙ [·GSAEƒQZS[.'},{stress=4},{'˙ ”F–òJPfiÀ.'},'audit'},{{'¿&HÍNLDZXQŸ'},1,2,-4,0,'bribe',{'˝N ¡»,^KZ‰W.'},nil,nil,'audit'},
{{'¿&HˆPNh'},6,28,3,0,{fame=3,craft=2},{'shUp¡CGEF¿EGOS]&H.'},nil,nil,'aid'},{{'˙—äHK=UK]÷'},5,22,3,2,{trust=3,mood=6},{'√YœJ ˘ÈV¡⁄LƒRÀCW].'},{health=-4},{'˛E◊WF˙ITAuAJO «»d=À.'},'aid'},
{{'ﬂŸjRÀCR¡'},3,12,2,5,'pal',{'–ßÎKfPUOIJi‰Au.'},{mood=2},{'˙UL *¡iÔJF¯Z@*WdG.'},'aid'},
{{'sHOƒ‘E'},2,6,0,0,{stress=-12,mood=8},{'ÏpJr ET^G=~,^~=~ ” Wr.'},nil,nil},{{'˙÷»L‘R˘t≈z $4'},1,2,0,0,'gift',{'¿E[Á˘…IpAuFı’i∆S Õ.'},nil,nil},
}y.ACT=ca
local cW={{''},{' ˘'},{''},{'˘'},{'YÃIM'}}local function cm(f,k)local bf,an=A.xy(A.Cities()[f].cells[1]);local bu,bv=A.xy(A.Cities()[k].cells[1])
return z(1,math.abs(bf-bu)+math.abs(an-bv))end
local function cu(f,k)local aW
for K,b5 in ipairs(bW.listTickets(f,k))do if b5.hours>0 and b5.seats>=0 and(not aW or b5.hours<aW)then aW=b5.hours end end
return aw(aW or ai(cm(f,k)*0.6),2,30)
end
y.hours=cu
function y.place(au,V)local dW=A.Cities()[au]local ak={}for E,t in ipairs(A.Cities())do
if E~=au and not t.ghost and t.country==dW.country then
local J=V=='work'and(t.now or 0)>0 or V=='study'and t.services and t.services[2]and t.services[2].open>0
or V=='fair'and t.class>=2 or V=='audit'or V=='aid'if J then ak[#ak+1]={E,cm(au,E)-t.class*(V=='fair'and 14 or 3)+R(16)}end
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
local function bZ(E,V,aX,dP,cp)local au=A.S(b.hero)local F=cu(au,E)y.cur={c=E,h=au,k=V,s=U(),e=U()+aX+T(F/20),p=0,n=5+T(aX/2),d=-1,u={},f=cp,m=dP}local G=aI.current
if G and not cp then G.leaveUntil=y.cur.e+4 end
y.quiet=true
local J=bW.ride(F,'ride',A.Cities()[E].cells[1])y.quiet=nil
if not J then y.cur=nil;return false end
y.cur.e=U()+aX
if G and not cp then G.leaveUntil=y.cur.e+4 end
b.Items.syncHousing()b.log(g('˝'),A.title(A.Cities()[E])..', '..S(a8[V][1])..g(', : ')..aX..'.')
return true
end
y.go=bZ
function y.shift()local n,G,d=y.cur,aI.current,b.person
if not n or U()>n.e then return 0 end
if G and not n.f then G.lastShiftDay=U();G.shiftsDone=(G.shiftsDone or 0)+1 end
if n.d~=U()then n.p=n.p+1;d.energy=z(0,d.energy-14)end
d.cash=d.cash+(n.m or 0)return 1
end
function y.act(Z)local n,f,d=y.cur,ca[Z],b.person
if not n or not y.away()or n.u[Z]then return false end
if U()>n.e then b.err=g('˜E…Õ,OIt≈.');return false end
if d.energy<f[3]+4 then b.err=g('¯Z@*QdERF¿ÎT .');return false end
if f[6]=='gift'and d.cash<4 then b.err=g('¯ $4.');return false end
if not dK.spend(f[2]*60)then return false end
return M.tx(function()n.u[Z]=1
d.energy=z(0,d.energy-f[3])local J=f[5]==0 or R(12)<=(d.stats[f[5]]or 5)+2
local aG,cG,bp=J and f[6]or f[8],J and f[7]or f[9],J and f[4]or 0
local l=S(cG)local dO=aI.current and aI.current.craftId or 11
if aG=='pal'then
local w=bR.mayor({originId=n.c*31+Z*7+U()})bw.addContact(w,S(cW[R(#cW)]),n.c,14)l=l..g(' ¯ : ')..w..'.'elseif aG=='bribe'then
local w=8+R(10);d.cash=d.cash+w;d.mood=z(0,(d.mood or 60)-8);l=l..' +$'..w..'.'if R(100)<=25 and b.EduLaw then b.EduLaw.openCase(n.c,g('ıMË›N'),90,14,3);l=l..g(' ıuA“J.')end
elseif aG=='gift'then d.cash=d.cash-4;n.g=1
elseif aG then
local j={}for h,L in pairs(aG)do if h=='p'then bp=L elseif h=='craft'then j.craft={dO,L}else j[h]=L end end
l=l..' '..P.fx(d,j,{})end
if bp~=0 then n.p=z(0,n.p+bp);if bp>0 then n.d=U()end end
y.msg=l..(bp~=0 and g(' ˛: ')..(bp>0 and'+'or'')..bp..'.'or'')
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
d.mood=aw((d.mood or 60)+4,0,100)l=g(' –ìR˘PI⁄@Jr.')
end
if n.f then
for K,i in ipairs(b.Biz.firms)do if i.id==n.f then
local _=({1,1.12,1.25,1.4})[e]if _>1 then i.deal={m=_,w=8};l=l..g(' –ó:  +')..ai((_-1)*100)..g('%^ADh=.')end
end end
elseif G then
local cz=ai(G.weeklyPay*({0,0.1,0.25,0.45})[e])if cz>0 then d.cash=d.cash+cz;l=l..g(' ¿ $')..cz..'.'end
local cI=({0,1,3,6})[e]+(n.k=='study'and e>1 and 3 or 0)if cI>0 then Y.gainCraft(d,G.craftId or 3,cI);l=l..' '..Y.craftName(G.craftId or 3)..' +'..cI..'.'end
if e==4 or e==3 and n.k=='study'then
d.hasRec=true
if(G.raises or 0)<6 then G.basePay=(G.basePay or G.weeklyPay)+(e==4 and 3 or 2);G.raises=(G.raises or 0)+1;G.weeklyPay=aI.effectivePay(d,G.basePay,G.craftId or 3);l=l..g(' –ñW@Z N $')..G.weeklyPay..g('  ˆ.')end
elseif e==1 then d.stress=D(100,(d.stress or 0)+10);y.next=U()+90 end
G.leaveUntil=0
end
b.log(g('˝'),({g('ıNŒJrDCƒ.'),g('˜—äJVM.'),g('˛WC“YT.'),g('˜—äJdyRˇ.')})[e])
P.push('trip_end',{c=n.c,g=e,m=l})end
function y.back()local n=y.cur
if not n then return false end
return M.tx(function()local E=A.S(b.hero)y.quiet=true
local J=E==n.h or bW.ride(cu(E or n.c,n.h),'ride',A.Cities()[n.h].cells[1])y.quiet=nil
if not J then return true end
dT();b.Items.syncHousing()b.screen=P.q[1]and'scene'or'place'return true
end)end
function y.owner(i)local au,d=A.S(b.hero),b.person
if y.cur then b.err=g('Ïi‰AO.');return false end
if not au or au~=i.cid then b.err=g('˙I˘ yÛ^CY“KY:OÛZ[.');return false end
if i.deal then b.err=g('√MC›W…ÿ» ˇ¡∆…f.');return false end
local E=y.place(au,'fair')if not E then b.err=g('Ïÿ]OJRDQ:Df‘EOÃ=ÕAAÕCI‹.');return false end
local a9=14+ai(cm(au,E)*1.2)+4*a8.fair[3]
b.confirm(g('sÁœ G@^…ÿ’?'),A.title(A.Cities()[E])..g(', : ')..a8.fair[3]..g('F–ëQ,CfL‘RU˘w')..b.dollars(a9)..g('F–ßi[‹C—äoV d=ZXM^ADh=.'),function()
if d.cash+z(0,i.cash)<a9 then b.err=g('¯ ')..b.dollars(a9)..'.';return end
aI.guardLeaveTown(A.Cities()[E].cells[1],function()M.tx(function()b.Biz.payFrom(i,a9);if bZ(E,'fair',a8.fair[3],0,i.id)then b.screen='mission'end;return true end)end)
end,g('–ï'))end
P.add({trip_offer={must=true,t={'˝'},x={'ıu…@ˆAÍG«F˚˜I rF–ìE {c}F–ëQL‘RU˘p^C¡,CGÀZMKfV~+*t€O⁄¡¸.'},
o=function(K,f)local h=a8[f.k]return{{{'–ï—Ö–∞—Ç—å '..S(h[1])..' ¬∑ –¥–Ω–µ–π '..f.n..', –ø–æ $'..f.m,'Go '..(h[1][2]or'')..' ¬∑ '..f.n..' days, $'..f.m..' each'},function()y.no=0;if not bZ(f.c,f.k,f.n,f.m)then return false end;if b.person.alive then b.screen='scene'end;return S(h[2])end,{'Ï^jRF˛Y AAYZ˚–úG¸.'}},
{{'¿EŸCGÀOÃ=Õ'},function(d)if R(12)<=(d.stats[5]or 5)+1 then f.m=f.m+z(1,ai(f.m*0.6))else d.stress=D(100,(d.stress or 0)+4)end
if not bZ(f.c,f.k,f.n,f.m)then return false end;if d.alive then b.screen='scene'end;return g('˜: $')..f.m..'. '..S(h[2])end,{'sGS@JrLOJ.'}},
{{'˙MXHe'},function(d)y.no=y.no+1;y.next=U()+45*y.no;d.stress=D(100,(d.stress or 0)+3);return y.no>1 and g('√JA QIF–ó@Hd q‰.')or''end,{'sByUKqGIFsNJPÃwSLƒ≈[.'}},
}end},trip_end={must=true,quiet=true,t={'˛'},x={'–ìE {c}PÿepPTAS+F{m}'},more=nil,o=function(K,f)return{{({{'¿E≈ÂHPO'},{'–†uMXHAKCW@'},{'–†uMXHpiT'},{'–†uM@HDhˆ'}})[f.g],{mood=f.g*3,stress=-4},({{'˜EJ G=~›OSFsS[dY ”E.'},{'˚¯€=T¸,CMXJ…FıuOJ.'},{'˜JAU€ =TF˛ZÂU.'},{'˝BU˘LG&PEYjhh.'}})[f.g]}}end},
road_chess={t={'s‡C €*È'},x={'˜*&^Eœ◊ÿÙ —Ñ÷FıÔG Yi∆SÒWM,AÔG —ÑN^¡G.'},
o={{{'˜'},function(d,f)local J=R(12)<=(d.stats[4]or 5)+1;return P.fx(d,{mood=J and 10 or 5,stress=-8},f)..(J and g(' ÏAJ^¡GF˜*&C .')or g(' –úÒW~.'))end},{{'sEŸ◊MXHPC'},{trust=3,mood=6},{'˙›·tEÒE◊LD◊∆C≈qAPT.'}},{{'˜'},{energy=10},{'ıCUWrVG…Í.'}}}},
road_cards={t={'ı¡YÍU'},x={'–¢EAÊMBhYÌˆCIH ˚EG *,OtY«¸F˝W[iDC]V¡Y.'},
o={{{'˜ ¬∑ $6'},function(d,f)if d.cash<6 then b.err=g('¯ $6.');return false end;local J=R(10)<=2;return P.fx(d,{cash=J and 14 or-6},f)..(J and g(' ˙U∆P[JFÏ…J^C*˘ˆ◊Õ.')or g(' ¿H FÏA“JBH.'))end},{{'s@H›]UM'},{fame=2,stress=3},{'¿E]UCƒQ¡.'}},{{'˙NŒHeÊPŒ'},{mood=2},{'ıP‹OyV~E@LDM~SP€+.'}}}},
road_child={t={'–ß ¡'},x={'–ú=‡ QBœC ⁄LÒˇVG Sj€ ˚uË¡¸F–≠GdWKÁC*˘^X.'},
o={{{'–òMHjOAS+'},{energy=-12,trust=5,fame=3,mood=8},{'ﬂJAAS‹-qGI‹F˙+LMY S * ‰.'}},{{'˝ŸBE~L [Hz $1'},{cash=-1,mood=10},{'–ú€ËYF–ú=‡BhÿÙAuÚC*ESK«Ì.'}},{{'˜[HKT'},{stress=3},{'˛ÀA⁄ŒLtÿAG«ˆÊ«’.'}}}},
road_stop={t={'˜'},x={'ıNhpÔWtE,LJiWKÎ],LJiŒCqWUF–ì]◊TF˜Gi‰K@ƒu.'},
o={{{'–òœ◊‡ˇH'},{energy=-20,fame=3,mood=6},{'–≠GdiŒCqWUF–†u‡RJL S.'}},{{'–†ÁRƒ^'},{trust=4,mood=6,stress=-5},{'˝ﬁIyUˆASdPTC¡F˛]=T T.'}},{{'–†ÌHeC^Â=U~O['},{stress=6},{'˙ÒYeÒFsCGK=Õ.'}}}},
road_case={t={'–ß≈[DZG'},x={'Ïﬁ÷Jƒ≈[V *ƒ:ÓV—ÑIL @ƒÎ.'},o={{{'ıNŒH^AX'},{mood=8,fame=3,energy=-6},{'˜&BYMLPU€ƒÎFıA«‡JdQLAƒ≈[.'}},{{'¿E[H —ÑI'},{cash=11,mood=-6},{'–ßÎ…ﬁRJF˙+iY,∆P@rVAN.'}}}},
road_song={t={'¿tO]E*'},x={'s‡O¡F–ìE~LPŒL  ‰BˆF˛‘E[ ˇ¡Ky~.'},o={{{'¿'},{mood=10,stress=-10},{'˝Í˘tEiAudWK@‘WLP+ &*.'}},{{'¿hWŸK«ˆBˆ'},function(d,f)return P.fx(d,R(2)==1 and{mood=8,trust=3}or{stress=4},f)..g(' ˙ +L·F–úœPMXe G ‰.')end},{{'–¢'},{stress=5},{'¯ˆ…O€JC^AGE ’Q.'}}}},
road_buffet={t={'˜GMBHjŒ'},x={'ﬂBNEZGˆA¡TÚG~CiEF√CftOh‹SAS+F¿E]i‰CÙRŒP◊.'},
o={{{'–ëÛHpÚG~z $1'},function(d,f)if d.cash<1 then b.err=g('¯ $1.');return false end;local J=R(12)<=(d.stats[3]or 5)+3;return P.fx(d,J and{cash=-1,satiety=35,mood=8}or{cash=-1,energy=-16,satiety=20},f)..(J and g(' –£JFırASApÙQ.')or g(' s…t+J^d,CÚG~A .'))end},{{'˝ŸAPTVGKz $2'},{cash=-2,satiety=20,rations=1},{'˛JÒ¡ÀPq˘LÒQ.'}},{{'¯ˆ'},{mood=2,satiety=-3},{'–≠G G‰∆TS [.'}}}},
road_talk={t={'–†S]A  T '},x={'˜QOuF–ìWCNA«CEw˚–ê…dOfJC]ˆ VJdKJ?¸'},
o={{{'˚¿<|> ¸'},{mood=-3,stress=-8},{'˚–ò ¸,ﬁQJCNF˜*W y„PÃ.'}},{{'˚¯¸'},{mood=10},{'ÏCÈiÙJrVMdREﬁQJ.'}},{{'˜“YHAVGCo'},{stress=2},{'–£EKYJAVGCJ.'}}}},
job_boss={t={'√C*ÕS'},x={'ﬂÂ=UpÃyLPÿÙAÊˆ‡,BÂHLp’ ˚–¢=~D„SDZEÌ ¸.'},o={{{'ﬂÁRO⁄'},function(d,f)local J=R(12)<=(d.stats[4]or 5)+2;return P.fx(d,J and{fame=3,cash=6,energy=-14}or{stress=10},f)..(J and g(' ﬂÂ=UANŒeLDhˆD„SDZ≈^œFsGOVG¡^jR.')or g(' Ï EŒJ.'))end},{{'¯„SDZEÌH'},{stress=-4,mood=3},{'¿ÂH›yÛYDhˆF–úDZ«Œ.'}},{{'˙RŸOIÕ'},{trust=8,stress=-6},{'ıudÈ+H^Ú⁄ ˆy.'}}}},
job_new={t={'¯'},x={'˝AËÿÙJÓÙMF˙p@QÚ⁄AÕCW],AˆÂ ˚¸.'},o={{{'–£ŸÚChQ'},function(d,f)local G=aI.current;return P.fx(d,{energy=-10,trust=5,craft={G and G.craftId or 3,2}},f)end,{'˙—ä,…^JÒRfŒˆP’KeœQ‹KTR.'}},{{'˙IŸpÊ@IÀCNW'},{mood=10},{'ıNŒeÊANF˜Ê@IÀCNW.'}},{{'˛HC~TC≈qH'},{stress=-3},{'–ßÎje˘P◊Ã*AÈKÙ‰UÈ.'}}}},
job_idea={t={'˙MAƒN ‰'},x={'sƒN  «›”oC] YTSdÌ IFsJiZE.'},o={{{'˜MXH'},{fame=4,stress=5,mood=6},{'–¢+FsGdÌNOÛ<|>A «’.'}},{{'sIŸ œ”'},{energy=-8,craft={6,2}},{'–¢«›ÁJAP”F¯GDZ+V„ &~@J.'}},{{'sHƒQ¡'},{stress=8},{'–¢«›ÁJF–ëÌ IBÎJ.'}}}},
job_feast={t={'–ÆyÍG÷'},x={'ﬂ÷JCG,…ÁJCfÌQFı∆AOQF¯ T∆A.'},o={{{'˜MXH GR'},function(d,f)local J=R(12)<=(d.stats[5]or 5)+2;return P.fx(d,J and{trust=8,fame=3,satiety=20}or{stress=6,satiety=20},f)..(J and g(' ˜ÔJrK‰AdÌN.')or g(' –¢RdKJ‹V„ NU.'))end},{{'–¢˘'},{mood=14,energy=-10,stress=-10},{'ÏLDZ+JVGiÔQF–¢N +ˆ.'}},{{'–ïHL^ˆ[H'},{satiety=35,mood=4},{'˜Yd tY‡~A„I.'}}}},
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
local function cl(K,aS)local n=y.cur
if not n then return end
local aK=A.S(b.hero)if U()==n.e and aK==n.c and aS and not aS.stopReason then aS.stopReason=g('˝€EMp~„+FsIt≈.')end
if U()>n.e+4 then
y.cur=nil
b.log(g('˝'),g('Ï∆ANŒJrACE.'))if aK~=n.h then b.Items.onHexEnter(b.hero)end
end
end
local function cB()local n=y.cur
if not n then b.screen=A.S(b.hero)and'place'or'map';return end
local bO=U()>=n.e
b.header(g('˝'),A.title(A.Cities()[n.c])..g('zPÿWrK‹ ')..ay())b.bold(16,76,g('˜'),100,19)for h=1,n.n do local m=T(300/n.n);local a=120+(h-1)*m;if h<=n.p then b.ink(a,80,m-5,14)else b.box(a,80,m-5,14)end end
b.bold(424,76,n.p..'/'..n.n,50,19)local c=b.wrap(y.msg or S(a8[n.k][2])..g(' –†Ã‡KfdK G‰K¡PTP~.'),106,444,22,5)+8
if y.away()then
for Z,f in ipairs(ca)do
if(not f[10]or f[10]==n.k)and c<560 then
local c7=n.u[Z]b.card(8,c,464,58,not c7 and not bO and function()y.act(Z)end or nil)b.bold(18,c+6,S(f[1]),440,18)b.text(18,c+31,c7 and g('‰C“YT')or f[2]..g('ƒzdEH -')..f[3]..(f[4]>0 and g(' ¬∑  +')..f[4]or f[4]<0 and g(' ¬∑  ')..f[4]or'')..(f[5]>0 and g('zÚOÁ¡')or''),440,16)
c=c+64
end
end
else b.wrap(g('Ï∆A‘EZ~€E»FıNŒHet≈jTﬁˆ[,tEPY.'),c,444,24);c=c+80 end
local e=y.grade()b.btn(8,622,464,58,g('ıNŒHet≈z ')..({g(''),g(' '),g(''),g('ˇ')})[e],function()
if bO or e>=3 then y.back()else b.confirm(g('ıNŒHe◊ÕCEM?'),g('˛W ˇ¡∆C“YT:BqÈOœDZQ.'),y.back,g('ıNŒHe'))end
end)b.bottom(b.go('place'))
end
M.reg('trips',{reset=function()y.cur,y.msg,y.next,y.no,y.road,y.work,y.count=nil,nil,21,0,0,14,0 end,week_end=cL,day_step=cl,extra=function()return{c=y.cur,n=y.next,o=y.no,r=y.road,w=y.work,k=y.count}end,
setExtra=function(a)y.msg=nil;y.cur,y.next,y.no,y.road,y.work,y.count=a.c,a.n or U()+21,a.o or 0,a.r or 0,a.w or U()+14,a.k or 0;if y.cur then b.Items.syncHousing()end end,deal_cards=function(c3)local n=y.cur
if n then c3[#c3+1]={g('˝€EMV')..A.title(A.Cities()[n.c])..': '..n.p..'/'..n.n..g(',  ')..ay(),b.go('mission')}end
end,screens={mission=cB},})
end
do
local b=M.V
local T,D,z,ai,aw=M.math.fl,M.math.min,M.math.max,M.math.round,M.math.clamp
local g,aq=b.L,b.roll
local A,bR,bw,Y,dA,P,cd=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene,b.Story
local R=P.dice
local function S(L)return g(L[1],L[2])end
local x={own={},before={},life={},seen={},ruin=nil}b.Past=x
local a3,c4
local function U()return b.elapsed or 0 end
local function a4(w)local n=A.Countries()[w];return n and A.title(n)or'?'end
local function b_(d,_,i)return d.sex==2 and i or _ end
local cf={{'XCŒˆ IU˘'},{'X «U»'},{'X›JLOJÀ'},{'-X…RqY^BI“'},{'X yÀZJ'}}
local aH={{'˜I J”IM'},{'¿ '},{'˝ '},{'–ó '}}function x.world()local aj=b.seed..':'..b.base..':'..b.nations..':'..(b.totalHex or 0)if a3 and c4==aj then return a3 end
local I,a7={},A.Countries()local w=#a7
for h=1,4 do
local c=b.base-84+(h-1)*20+aq(h,901,13)if aq(h,902,100)<=(h==4 and 85 or 72)and w>0 then
local f,k=aq(h,903,w),nil
for G=0,w-1 do local a=(f+G+aq(h,904,w))%w+1;if a~=f and(not k or a7[f].adj and a7[f].adj[a])then k=a;if a7[f].adj and a7[f].adj[a]then break end end end
local j=D(b.base-1,c+1+aq(h,905,5))if c<b.base-1 then I[#I+1]={k='war',y=c,e=j,a=f,b=k,w=k and(aq(h,906,2)==1 and f or k)or f,why=aq(h,907,#cf)}end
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
if not j.b then return g('–ìI[MA+V')..a4(j.a)end
return g('ı: ')..a4(j.a)..g('›œ ')..a4(j.b)..', '..S(cf[j.why or 1])..g('Fs[w')..a4(j.w)elseif j.k=='flu'then return S(aH[j.nm])..g('V—ç“ÈACI+')
elseif j.k=='slump'then return g('–úE]Ê&VX]CG')end
return g('¯EÛL‘WV')..a4(j.a)end
local function aK(j,n)return j.k=='war'and(j.a==n or j.b==n)or j.k=='hunger'and j.a==n or j.k=='flu'or j.k=='slump'end
function x.recentWar(n,ep)local aW
for K,ak in ipairs({x.world(),x.own})do for K,j in ipairs(ak)do if j.k=='war'and aK(j,n)and b.year-j.e<=ep then aW=j end end end
return aW
end
local cN={war={'–§E›¡ƒÎ‘EK@F–¶Ê÷Oœ∆PÿWr,OWÙ+ oy∆ANŒYr.'},
quake={'–óQUKJWrÒEC’F–£GJ◊,∆~=~CfL  VGdAOy.'},fire={'sÛ ¡ﬁCY[ÊCY ECG,OMDZ¡eA q’F˜SqWKZQt≈.'},
flood={'¿WœŒ›@WÓˆFı[iYpDhˆLi‹YDUZJ˘AÔRCjÿÈ.'},}local dx={war={''},quake={''},fire={'Ã=OÛ'},flood={'E÷BWœÀ'}}
function x.makeRuin(E)local t=A.Cities()[E]local cK=x.recentWar(t.country,9)local h=cK and'war'or({'quake','fire','flood'})[aq(E,931,3)]x.ruin={cid=E,k=h,y=cK and cK.e or b.base-1,n=t.pop}local aK=#x.before+1;while aK>1 and x.before[aK-1][1]>x.ruin.y do aK=aK-1 end
table.insert(x.before,aK,{x.ruin.y,A.title(t)..': '..S(cN[h])})t.basePop=t.basePop or t.pop
t.live=z(60,T(t.pop*0.42));t.children,t.seniors=nil,nil
end
function x.ruinText(E)local r=x.ruin
if not r or r.cid~=E or x.ruinLevel(E)<=0 then return nil end
return S(dx[r.k])..', '..r.y,S(cN[r.k])..g(' ˛dh “r J ')..b.num(r.n)..g(' .')end
function x.ruinLevel(E)for K,_ in ipairs(cd.mods)do if _.cid==E and _.ruin and _.left>0 then return T(100*_.left/_.total)end end
return 0
end
local function eb(t,B)local aL=x.ruinLevel(t.id or 0)if aL<=0 or t.ghost then return end
for h,e in pairs(t.services)do
local dX=h==1 and aL<85 or h==10 or h==4 and aL<70 or h==3 and aL<55 or h==16 or aL<25
bR.setOpen(t,h,dX and z(1,e.open-T(e.open*aL/130))or 0)
end
end
local dI={{1,{'~‰U~'},1},{2,{' ÁTjRN~'},1},{3,{'yqAjRN~'},1},{4,{''},1},{5,{'‘ÂI'},1},{5,{'R~=ˇ~'},1},{6,{'ÔU~Ëj+'},1,1905},{7,{' ˆ'},1},{7,{' ˇ'},1},
{8,{'OyL^C~TK]q'},1},{9,{'XËY~'},1},{9,{'IT‡~C W~'},1},{10,{']U~L —Ñ+ˇ~'},1},{11,{'„G]⁄AÍGq'},2},{12,{'U*EAd=U˘'},1},{12,{'—Ñ'},3},{13,{'oyAKÎ‹'},2},{14,{'qiÓ*&'},2},
{15,{'‘E~ ÌQ'},2},{16,{'iIÁV€LBÂœ'},2},{17,{'≈¡E^ JU'},1,1910,1},{18,{']⁄E]‡~'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'+ ’‹CGW]'},1},{20,{'BM‹,CÔ+C ¡Ó‡'},1},{21,{' '},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'*¡EL^C@'},1},{26,{'+ ÷˘~ W'},1,1800,1},{22,{'+…‡J =T ˘fq'},3,1965},}local cb={village={fam=1,only=1,who={''},jobs={{8,{'OyL^C~TK]q'}},{4,{'WU~OÒh'}}}},
lame={fam=3,unfit=1,child={9,{'–£{a}C WF¯ÌCEYr,ÓO-].'}}},face={fam=3,last={2,{'sÛAtÔFÏ‹JOh{}VJ˘CRDZJ.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'+p]“VB„'}},{6,{'&j+A ˘'}}},last={1,{'˝Õ=ﬁp]~SK€FıI^ ˚ÔUHA¸LONŒK@.'}}},
deaf={unfit=1,jobs={{7,{' ˇ'}}},child={6,{'sZS»›CF–úC* œÕ,B=˘C*Ji‹.'}}},debt={fam=1,noDad=1,last={0,{'–£NP ˘F˙ÿJr —ÑÈJ,K@ L $180tÌ.'}}},
prison={stop=3,last={2,{'˜F˛@‘[p q¡~,C‡*{a} »‡:L * 4112.'}}},heir={last={0,{'¿r≈ﬁÓ*&:K]ˆE+ ¡MPÿÙYtF˙ ¡ZIÕ∆C{a}.'}}},
refugee={last={0,{'–ìIU˘Óˆ,Pi^K]CÒhF˜hONŒ^X.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'˜JLƒRF–®‹=PÿÙJ,CpIJ.'}}},
sailor={fam=2,jobs={{26,{'€E^ ˚–ß¸'}},{6,{'jTﬁ“yU ˚–ß»¸'}}},last={0,{'˚–ß’¸CJ^dÎFıÔRCÍ€⁄.'}}},
outcast={fam=3,edu=3,who={'—Ñ'},jobs={{16,{'¡ÀCQ¡dYS]& =TSPˇR@'}},{11,{'ÍGqﬁ˘:O,Ao,Ph'}}},last={0,{'˜ICﬁ˘Ë‘RF√ÁˇUBÎJtKN*.'}}},
artist={fam=1,jobs={{5,{'¿{a}…Á»LK~I˘'},0,1},{5,{'–†u@{a}ƒ»OKZ~»'},0,1}},last={1,{'˝hGpI ˆÚœŒptA $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'oyCWÁTR'}},{15,{' ÌQV~WMPDI@'}}},last={0,{'˙+C*H,PC,Pƒ≈[FÏYJp IU˘.'}}},
farmer={fam=1,who={''},jobs={{8,{'+C] yAÔRCKh'}}},last={1,{'–£NKhF˙ÿJrOyV~E@LpY+Ad.'}}},
}local cS={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function x.noDad(bc)return cb[bc]and cb[bc].noDad~=nil end
function x.compose(d,E,bc)local aZ,cE,W=bc=='plain',bc=='soldier',cb[bc]or{}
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
local m=b_(d,'','–∞')local function e(_,i)return b_(d,_,i)end
local c8=d.familyTier or 2
local b7=c8==1 and({{''},{'«‡MLBI»'},{'¡'}})[r(3)]or c8==2 and({{''},{'˘'},{''},{'€Uÿ'}})[r(4)]or({{''},{'Y“=˘jÌ+'},{''}})[r(3)]
b7=W.who or b7
N(O,'–†–æ–¥–∏–ª'..e('—Å—è','–∞—Å—å')..' –≤ –≥. '..A.title(ct)..', –≤ —Å–µ–º—å–µ '..S(b7)..'.','Born in '..A.title(ct)..', the child of '..tostring(b7[2])..'.')local bo,bm,aY,by=W.orphan~=nil,false,nil,nil
local bD=0
local function b3(L)local l=S(L);if b.ru then l=l:gsub('{a}',m):gsub('{–∏–º}',e('–∏–º','–µ–π'))end;return l end
if W.child then I[#I+1]={O+W.child[1],b3(W.child[2])}end
if bo then N(O+7,'–†–æ–¥–∏—Ç–µ–ª–µ–π –Ω–µ —Å—Ç–∞–ª–æ. –° —Å–µ—Å—Ç—Ä–æ–π —Ä–∞–∑–≤–µ–ª–∏ –ø–æ —Ä–∞–∑–Ω—ã–º –ø—Ä–∏—é—Ç–∞–º.','The parents were gone. The sister was sent to another orphanage.')end
local ak={}for K,j in ipairs(x.world())do if aK(j,a7)and j.e>=O and j.y<b.year then ak[#ak+1]=j end end
local function d3(j)return j.k=='war'and j.b~=nil and j.w~=a7 end
local dm=false
local function dl(c)if dm then return end
dm=true
if(d.edu or 1)>=2 then N(D(c,O+16),'–û–∫–æ–Ω—á–∏–ª'..m..' —à–∫–æ–ª—É.','Finished school.')else N(D(c,O+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function ek(j,aJ)bm=true
local l,i=z(j.y,O+18),j.e
aY,by=l,i
local a2=r(5)if d.sex==2 and a2<=2 then a2=3 end
local ax=({{' '},{'Ih‡~'},{''},{'&j+LjGI'},{''}})[a2]
if d.sex==2 and a2==3 then ax={''}end
if(d.edu or 1)>=3 and not W.edu and l<=O+22 and r(100)<=70 then
d.edu=2
N(l,'–£—á–∏–ª'..e('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..S(ax)..'.','Was at college, but the war cut it short: the front, '..tostring(ax[2])..'.')
else N(l,'–í–æ–π–Ω–∞: '..a4(j.a)..(j.b and' –∏ '..a4(j.b)or'')..'. –£—à'..e('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..S(ax)..'.','War: '..a4(j.a)..(j.b and' and '..a4(j.b)or'')..'. Went to the front, '..tostring(ax[2])..'.')end
local bQ=z(1,i-l+1)Y.gainCraft(d,24,D(46,16+bQ*6+(a2==2 and 8 or 0)))
if a2==3 then Y.gainCraft(d,12,14)elseif a2==4 then Y.gainCraft(d,6,12);Y.gainCraft(d,19,12)elseif a2==5 then Y.gainCraft(d,17,14)end
d.stats[2]=D(10,d.stats[2]+1)local cn=cE and 60 or r(100)if cn<=28 then
N(D(i,l+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if aZ then d.health=84 end
elseif cn<=38 and aZ then
N(D(i,l+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..e('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');d.traits.shell=true;d.stress=26
elseif cn<=44 and aZ then
N(D(i,l+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');d.traits.lame=true
end
local du=not d3(j)local bA=r(100)<=24+(a2==2 and 14 or 0)d.vet={y=i,w=du and 1 or 0,m=bA and 1 or 0}if du then N(i,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..e('—Å—è','–∞—Å—å')..(bA and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(bA and' with a medal: people greet you first.'or': veterans are respected here.'))
else N(i,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..e('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..e('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for K,j in ipairs(ak)do
local aJ=j.y-O
local c_=j.e-O
if j.k=='war'then
local b4=d.familyTier==3
if c_<16 then
local p=r(100)if b4 and(p>40 or not aZ)then N(z(O+1,j.y),'–í–æ–π–Ω–∞. –†–æ—è–ª—å –∑–∞–∫–æ–ª–æ—Ç–∏–ª–∏ –¥–æ—Å–∫–∞–º–∏ –∏ –≥–æ–¥ –∂–∏–ª–∏ –Ω–∞ –¥–∞—á–µ.','War. The piano was boarded up and the family spent a year in the country.')
elseif aZ and p<=12 and not bo then
bo=true;N(z(O,j.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')elseif aZ and p<=40 then N(z(O,j.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');d.noDad=true;d.familyTier=z(1,d.familyTier-1)
elseif p<=70 then N(z(O+1,j.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');d.stats[2]=D(10,d.stats[2]+1)else N(z(O+1,j.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not bm and c_>=18 and aJ<=42 and d.age>j.e-O-1 then
dl(j.y)local p=cE and(j.e>=b.year-3 and 1 or 75)or r(100)if W.unfit then N(z(j.y,O+18),'–í–æ–π–Ω–∞. –ö–æ–º–∏—Å—Å–∏—è –ø–æ—Å–º–æ—Ç—Ä–µ–ª–∞, –≤–∑–¥–æ—Ö–Ω—É–ª–∞ –∏ –Ω–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –≤–∑—è–ª–∞.','War. The medical board looked, sighed and did not send you to the front.')
elseif p<=(d.sex==2 and 38 or 62)then ek(j,aJ)elseif b4 and p<=88 then N(z(j.y,O+16),'–í–æ–π–Ω—É –ø—Ä–æ–≤–µ'..e('–ª','–ª–∞')..' –≤ –æ—Ç–¥–µ–ª–µ —Å–Ω–∞–±–∂–µ–Ω–∏—è: –±—É–º–∞–≥–∏, –ø–µ—á–∞—Ç–∏ –∏ —á—É–∂–∏–µ —Å–∞–ø–æ–≥–∏.','Spent the war in the supply office: papers, stamps and other people\'s boots.');Y.gainCraft(d,11,14)
elseif b4 then N(z(j.y,O+18),'–ù–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –ø–æ–ø–∞–ª'..m..': —Å–µ–º–µ–π–Ω—ã–π –≤—Ä–∞—á –Ω–∞—à—ë–ª –ø–ª–æ—Å–∫–æ—Å—Ç–æ–ø–∏–µ —Å—Ä–∞–∑—É —Ç—Ä—ë—Ö —Å—Ç–µ–ø–µ–Ω–µ–π.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif p<=88 and W.jobs then N(z(j.y,O+16),'–í–æ–π–Ω–∞. –†–∞–±–æ—Ç—ã –ø—Ä–∏–±–∞–≤–∏–ª–æ—Å—å, –ª—é–¥–µ–π —É–±–∞–≤–∏–ª–æ—Å—å.','War. More work and fewer people to do it.')
elseif p<=88 then N(z(j.y,O+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..m..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');Y.gainCraft(d,3,16);d.stress=18
else N(z(j.y,O+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..e('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');Y.gainCraft(d,4,14)end
elseif not bm and aJ>17 then N(j.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not bm and b4 then N(z(j.y,O+14),'–í–æ–π–Ω–∞. –£—Ä–æ–∫–∏ –ø–µ—Ä–µ–Ω–µ—Å–ª–∏ –≤ –ø–æ–¥–≤–∞–ª, –¥–∏–∫—Ç–∞–Ω—Ç—ã –ø–∏—Å–∞–ª–∏ –ø–æ–¥ —Å–∏—Ä–µ–Ω—É.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not bm then N(z(j.y,O+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');Y.gainCraft(d,3,8)end
elseif j.k=='flu'then
local p=r(100)if aJ<=15 and aZ and p<=26 and not bo then bo=true;N(z(O+1,j.y),S(aH[j.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',S(aH[j.nm])..' took both parents. An orphanage, a bed by the window.')
elseif p<=50 and aZ and p>42 then N(z(O+1,j.y),S(aH[j.nm])..': –±–æ–ª–µ–ª'..m..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',S(aH[j.nm])..': a hard illness that left weak lungs.');d.traits.lungs=true
elseif p<=75 and aJ>17 then N(z(O+1,j.y),S(aH[j.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',S(aH[j.nm])..'. Masks, empty streets, work every other day.')
elseif p<=75 then N(z(O+1,j.y),S(aH[j.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',S(aH[j.nm])..'. Half a year without school or visitors.')elseif aJ>=16 then N(j.y,S(aH[j.nm])..': –ø–æ–º–æ–≥–∞–ª'..m..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..m..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',S(aH[j.nm])..': helped in the hospital, carrying buckets and letters.');Y.gainCraft(d,12,10)end
elseif j.k=='slump'then
if aJ<=16 and aZ and r(100)<=55 then N(z(O+1,j.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');d.familyTier=z(1,d.familyTier-1)elseif aJ>16 and bD>=1 then bD=bD+1;if bD==2 then N(j.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif aJ>16 and d.familyTier==3 then bD=1;N(j.y,'–ö—Ä–∏–∑–∏—Å. –û—Ç–µ—Ü –ø—Ä–æ–¥–∞–ª '..(j.y<1920 and'–≤—Ç–æ—Ä–æ–π —ç–∫–∏–ø–∞–∂'or'–≤—Ç–æ—Ä—É—é –º–∞—à–∏–Ω—É')..' –∏ –Ω–µ–¥–µ–ª—é –Ω–∏ —Å –∫–µ–º –Ω–µ —Ä–∞–∑–≥–æ–≤–∞—Ä–∏–≤–∞–ª.','The crisis. Father sold the second '..(j.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif aJ>16 then bD=1;N(j.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..e('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');Y.gainCraft(d,10,8)end
elseif j.k=='hunger'and r(100)<=70 then
if d.familyTier==3 then N(z(O+1,j.y),'–ù–µ—É—Ä–æ–∂–∞–π. –ö –æ–±–µ–¥—É –ø–æ–¥–∞–≤–∞–ª–∏ —Å–µ—Ä—ã–π —Ö–ª–µ–± –∏ –¥–µ–ª–∞–ª–∏ –≤–∏–¥, —á—Ç–æ —Ç–∞–∫ –º–æ–¥–Ω–æ.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif d.familyTier==2 then N(z(O+1,j.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –•–ª–µ–± —Ä–µ–∑–∞–ª–∏ –Ω–∏—Ç–∫–æ–π, —á—Ç–æ–±—ã –Ω–µ –±—ã–ª–æ –∫—Ä–æ—à–µ–∫.','A hungry year. Bread was cut with a thread to save the crumbs.')else N(z(O+1,j.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')end
if aJ<=14 and d.familyTier<3 then d.stats[1]=z(2,d.stats[1]-1);d.stats[2]=D(10,d.stats[2]+1)end
end
end
if O+16<b.year then dl(O+16)end
if cE and not bm then
aY,by=b.year-2,b.year-1
N(b.year-2,'–ü–æ–≥—Ä–∞–Ω–∏—á–Ω–∞—è –≤–æ–π–Ω–∞. –í –≥–∞–∑–µ—Ç–∞—Ö –æ –Ω–µ–π —Ç—Ä–∏ —Å—Ç—Ä–æ–∫–∏, –≤–∞–º —Ö–≤–∞—Ç–∏–ª–æ –Ω–∞ –≤—Å—é –∂–∏–∑–Ω—å.','A border war. Three lines in the papers, enough for a lifetime.');Y.gainCraft(d,24,24)
elseif d.age>=20 and not bm and not W.unfit and not bo and d.sex~=2 and r(100)<=45 then N(O+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');Y.gainCraft(d,24,10)end
local bz=O+((d.edu or 1)>=4 and 22 or 19)
if aY and aY<=bz and by>=O+17 then bz=D(b.year-1,z(bz,by+2))end
if(d.edu or 1)>=4 then N(bz,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif d.edu==3 then N(bz,'–û–∫–æ–Ω—á–∏–ª'..m..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if bo then
d.noKin,d.familyTier=true,1
d.edu=D(d.edu or 1,2)d.stats[2]=D(10,d.stats[2]+1)if r(100)<=45 then N(O+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');Y.gainCraft(d,24,6);Y.gainCraft(d,3,6)end
d.cash=12+r(14)if d.housing=='relatives'then d.housing,d.homeCid='none',0 end
elseif aZ and d.familyTier==1 and d.cash>24 then d.cash=14+r(10)end
local c=d.edu>=3 and bz+1 or O+16
local az,b2={},b.year-(W.stop or 0)for K,p in ipairs(W.jobs or{})do az[#az+1]=p end
if not W.jobs then for K,p in ipairs(dI)do if not(d.familyTier==3 and cS[p[1]])and(d.edu or 1)>=p[3]and(p[4]or 0)<=b.year-4 and not(p[5]==1 and d.sex==2 and O<1935)then az[#az+1]=p end end end
if d.edu>=3 and not W.jobs then for c9=#az,1,-1 do if az[c9][3]<2 and r(3)~=1 then table.remove(az,c9)end end end
local au=c
while c<b2-1 and#az>0 and#I<15 do
if aY and c>=aY and c<=by then c=by+1;if c>=b2-1 then break end end
local bC=W.jobs and 1 or r(#az);for K=1,6 do if not W.jobs and(az[bC][4]or 0)>c then bC=bC%#az+1 end end
local p=table.remove(az,bC);if not W.jobs and(p[4]or 0)>c then break end
local w=D(b2-c,(c==au and 1 or 2)+r(d.edu>=3 and 11 or 8))if W.jobs and#az==0 then w=b2-c end
local c2=aY and c<aY and c+w>aY
if c2 then w=aY-c;if W.jobs and#az==0 then az[1]=p end end
local aL=aw(ai(w*4+r(7)-z(0,b.year-c-w)*0.5),4,62)Y.gainCraft(d,p[1],aL)
local ay=not W.jobs and not c2 and c+w<b.year-1
local b8=ay and({{'√hUZX÷J.'},{'–•◊&e.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..e('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},cS[p[1]]and{'–òR«f IUtCO.'}or{'ıÈ+Q h~LdP.'}})[r(5)]or nil
local bQ=w==1 and g('')or b.years(w)if W.jobs and p[4]then I[#I+1]={c,b3(p[2])..', '..bQ..'.'}else N(c,'–†–∞–±–æ—Ç–∞–ª'..m..' '..b3(p[2])..', '..bQ..'.'..(b8 and' '..S(b8)or''),'Worked '..tostring(p[2][2])..', '..bQ..'.'..(b8 and' '..tostring(b8[2])or''))end
d.lastCraft=not ay and p[1]or d.lastCraft
c=c+w+(r(3)==1 and 1 or 0)end
d.weeksExp=z(d.weeksExp or 0,D(10,z(0,d.age-18)))if W.last then I[#I+1]={z(O+17,b.year-W.last[1]),b3(W.last[2])}end
if d.startCid~=d.home and bc~='refugee'and bc~='exile'then N(b.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..A.title(A.Cities()[E])..'.','Moved to '..A.title(A.Cities()[E])..'.')end
local cg={};for Z,j in ipairs(I)do cg[j]=Z end
table.sort(I,function(f,k)if f[1]==k[1]then return cg[f]<cg[k]end;return f[1]<k[1]end)for Z=2,#I do if I[Z][1]==O and I[Z][2]:find(g('–†'),1,true)then table.insert(I,1,table.remove(I,Z))end end
x.add(g('ﬂÂWC≈G =T Uw')..A.title(A.Cities()[E])..'.',true)end
function x.hero(d)local L=d and d.vet;return L and L.w==1 and(L.m==1 and 14 or 8)or 0 end
function x.vetText(d)local L=d and d.vet
if not L then return nil end
return L.w==1 and(L.m==1 and g('–ìEAÀVÔ[=')or g('ıQI,Oho='))or g('ıQI›ITAÀ')end
function x.add(cG,ao)x.life[#x.life+1]={U(),b.year,cG,ao and 1 or nil}
if#x.life>60 then for Z=2,#x.life do if not x.life[Z][4]then table.remove(x.life,Z);return end end;table.remove(x.life,2)end
b.dirty=true
end
function x.standing(es)local d=b.person
local cO,q,W,cc=b.EduLaw,b.Politics,b.Biz,b.Jobs
if cO and(cO.prisonDays or 0)>0 then return g('–óˆ¡')end
if q and q.mayorCid>0 then return g('–ú—ç . ')..A.title(A.Cities()[q.mayorCid])end
local ao,w,c5
for K,i in ipairs(W and W.firms or{})do if i.illegal then c5=true else w=(w or 0)+1;if not ao or i.fmt*10+(i.level or 1)>ao.fmt*10+(ao.level or 1)then ao=i end end end
if ao then
local cM=ao.fmt==9 and g('–•iUN€Ì')or ao.fmt>=5 and((ao.level or 1)>=3 and g('–ó')or g('ıY“y˘ —Ñ&»'))or ao.fmt>=3 and g('–•jRN~')or g('¿h&U€ =')
return cM..(w>1 and g(', : ')..w or'')end
if c5 then return g('–¢f]Ky˘')end
if cc and cc.current then return cc.current.posTitle or d.jobTitle or''end
if d.traits and d.traits.record and x.freed then return g('–ë ˆ¡')end
return x.vetText(d)or cd.originTitle()end
local function eg()local d=b.person
local cq,aL=0,0
for K,i in ipairs(b.Biz and b.Biz.firms or{})do if not i.illegal then cq=cq+1;aL=z(aL,not b.Biz.retail(i)and(i.level or 1)or 0)end end
local bh=b.Family
local db=0
for n,L in pairs(d.crafts or{})do if L>=75 then db=n end end
return{m=b.Politics and b.Politics.mayorCid or 0,f=cq,l=aL,h=#dA.allProps(),e=d.edu or 1,j=(b.EduLaw and(b.EduLaw.prisonDays or 0)>0)and 1 or 0,s=bh and bh.p and bh.p.st or 0,k=bh and#bh.kids or 0,n=bh and#bh.kin or 0,r=d.cash>=2000 and 1 or 0,w=db,v=b.Jobs and b.Jobs.current and b.Jobs.current.tier>=3 and 1 or 0,u=b.Under and b.Under.rank or 0}
end
local function em(d)local l,H=eg(),x.seen
local bI=b.Family
if H.m then
if l.m~=H.m then
if l.m>0 then x.add(g('–ò'..b_(d,'','–∞')..' —ç . ')..A.title(A.Cities()[l.m])..'.',true);P.push('fate_mayor',{c=l.m})else x.add(g('–ë=ÕDZ—ç F')..A.title(A.Cities()[H.m])..'.',true)end
end
if l.f>H.f and not H.f1 then l.f1=1;x.add(g('˜]¡KW:C*')..(b.ru and b_(d,'','–∞')or'')..g('Bh&U€ y.'),true);P.push('fate_firm',{c=A.S(b.hero)})elseif l.f>H.f then x.add(g('–ïˇ¡PTKW,Sw')..l.f..'.')end
if l.f==0 and H.f>0 then x.add(g('sh‹KWp÷G.'),true)end
if l.l>=3 and(H.l or 0)<3 and not H.l3 then l.l3=1;x.add(g('√]…Et ¡ ˘”.'),true);P.push('fate_plant',{c=A.S(b.hero)})end
if l.h>H.h then x.add(l.h==1 and g('˝yTC]¡ =¡.')or g('¯hÙ≈RC*Wd=Õw')..l.h..'.',l.h==1)end
if l.e>H.e then x.add(l.e==4 and g('sfKWiUNoQ.')or l.e==3 and g('˙~fÍh.')or g('sf ~=À  ÿ.'),true)end
if l.j>H.j then x.add(g('¿&S]L ˆ€w')..(b.Prison.kind=='death'and g('N+Ú')or b.Code.span(b.EduLaw.prisonDays))..'.',true)elseif l.j<H.j then x.freed=U();x.add(g('˜T@^C]Ã“.'),true);if not b.Prison or b.Prison.terms<=1 or b.Prison.terms%4==0 then P.push('fate_free',{c=A.S(b.hero)})end end
if l.s>H.s and bI.p then x.add(l.s==3 and g('˜: ')..bI.p.n..'.'or l.s==2 and g('–ñ¡ AÔRw')..bI.p.n..'.'or g('–†: ')..bI.p.n..'.',l.s==3)elseif l.s<H.s then x.add(g('ÏCT@PƒWÁAtÔ.'),true)end
if l.k>H.k then x.add(g('–†e q¡Tw')..bI.kids[l.k].n..'.',true)end
if l.n<H.n then x.add(g('¯C*WdJ~SƒWÁM.'),true)end
if l.r>H.r and not H.r1 then l.r1=1;x.add(g('¿NZ$2000^ «M.'),true);P.push('fate_rich',{c=A.S(b.hero)})end
if l.w>0 and H.w==0 then x.add(g('–úRNC]SKYw')..Y.craftName(l.w)..'.',true)end
if l.v>H.v and not H.v1 then l.v1=1;x.add(g('ÏMtTHw')..(b.Jobs.current.posTitle or'')..'.',true)end
if l.u>H.u then x.add(g('sÕUA  Uw')..b.Under.rankTitle()..'.',true)end
end
for K,h in ipairs({'f1','l3','r1','v1'})do l[h]=l[h]or H[h]end
x.seen=l
end
P.add({fate_mayor={t={'˝ˆ‡ﬁ‘E['},x={'ıA«‡JÊˆ◊ÔEC W~HF˙D„S∆ﬁ÷@QF√GiÚQi‰PNhV^CGyBM ˚˜ET¸,O∆ ˇ¡P+VGZ˚˜ET¸F˜ƒS^¡ ?'},
o={{{'˙Ãœ‘EB~'},{mood=8,energy=-12,fame=8},{'˝AN… +JÚˆ OLÔU.'}},{{'Ï@H^Â=U~'},{craft={16,5},stress=5},{'ıZXNJVGiDO⁄F˙+~ÈCW@È.'}},{{'˙ '},{mood=16,stress=-10,cash=-5},{'¿EMOYAOQBhˇSj—çI.'}}}},
fate_firm={t={'˜]…ÁM'},x={'–úp~‡…Á’Fﬂ∆A —ÑÈJVPÃ,Lﬁ·GS∆TSCITw N¡VGCoep·GKNˆ,AÕ.'},
o={{{'¿NKf◊Ã*HC≈'},{craft={9,5},energy=-14,mood=8},{'¿NO’ =OEC[C *~ ’ˆ÷VGËWrdÛHÊÒh.'}},{{'s@HArÊ@*'},{cash=-6,fame=8,mood=10},{'˜—äJ¡V’JjWF¯  NAu +ˆ.'}},{{'˙ÿŸBNˆjQC'},{mood=12,stress=-6},{'˙+ yoOC WF–òT[…C∆ÒQQr.'}}}},
fate_plant={t={'–¢ '},x={'–¢N‘E›QeOAÕ ’F–†Ã‡CU€ˆ »,Kp÷@ˆ —ÑG»F˛yÌ˘›o:C“YZG-ULK^.'},
o={{{'sREŸCGWˆz $40'},{cash=-40,fame=14,mood=8},{'˜PMXe ÕV„A qGI‹^EœF–†GIP“e.'}},{{'sH ÛW@ZI]z $25'},{cash=-25,fame=8,stress=-5},{'¯hˆDG∆P@.'}},{{'ıJ]ﬁMXH'},{stress=6,fame=1},{'˛yÌ˘iYFﬂpÃqOÙYrÚ&MI,t]=TO”Û.'}}}},
fate_free={t={'√AE*È'},x={'ıE*p÷JrpCTFıÚ€‹CIM,^iJ˘PÀKfwG-G «ÌQeCK]U~,BQ yÃF¯G∆C≈&F˝[  N?'},
o={{{'ﬂÂHƒRT'},{mood=10,stress=-12},{'¿NﬁMdƒÎƒuFıGEƒÎK@F–¢QKƒˆ.'}},{{'ﬂœ +~LÚN'},{cash=10,stress=6,craft={24,3}},{'s≈JKfÌÈF˜¡,CMXJ,ËˆOG.'}},{{'¿EGLœLC≈qH'},{mood=18,stress=-18,energy=-8},{'˙MXWrVGKÎp·GAq…EJ.'}}}},
fate_rich={t={'˛ '},x={'ÏBÎ‡*JK@F–†Z*»Cd@J G=~Aƒ◊S]IF˛f yÛ^CGyLjÂ,ÓÚ-GjTS+o=T.'},
o={{{'˙WŸLjÂH'},{stress=-6,mood=6},{'–úÂHPMXWr «‹V„ÍŸ.'}},{{'˝RˆVV*z $45'},{cash=-45,mood=26,stress=-16},{'˙—Ñ˘ËAupÍS-GATSFÏ∆C&J.'}},{{'s≈Ëˆz $60'},{cash=-60,fame=18,mood=14},{'˛Q^&@JAuF˜ÍETLO„-GC ]G.'}}}},
draft={t={'sÁRM'},x={'ı+FﬂCGZJRCBÂHˆwŸepIAA,LÔHËCZW’LCfd=F√PTÊG-Gi‰O¡.'},
o={{{'–òœ^ —ÑE (@je˘)'},function(d)if b.Army then return b.Army.start(d)end;return x.serve(d,60)end},{{'˙’Ÿez $80'},{cash=-80,stress=8,mood=-8},{'ıI^¡iAudy,^@UÍGEDZ+C.'}},
{{'ﬂAfÀp]'},{craft={3,6},energy=-20,stress=10,cash=8},{'˛Á+˘HƒuAKf… GoPTL G ‰F˝[PT QoVÕ∆K€H.'}}}},
})function x.serve(d,aX)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=g('–ú—çI∆Ë@ˆ.');return false end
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
if p<=5 then d.alive=false;d.health=0;d.deathCause='violence';b.EduLaw.checkDeathBio();return g('Ï∆ANŒJr.')
elseif p<=30 then d.health=z(20,d.health-30);I=g('–†‹U:je˘A‘*yF')end
if a5 and A.S(b.hero)==a5.cid then b.Jobs.current=a5;d.job,d.jobTitle=a5.roleId,a5.posTitle..' ¬∑ '..(a5.employer or'');I=I..g('–úG^◊Ã ÒIUJF')end
d.vet={y=b.year,w=1,m=bA and 1 or 0,live=1}x.add(g('–§. ')..I,true)return g('˛@je˘ V€”»L œÀ,ﬁÍGE ÁUAiF')..I..(bA and g('ﬂ «j[=F')or'')..g('–ßÍoeA+VqdAu.')
end
function x.warStart(aB)local n=aB.co
local w=#A.Countries()aB.foe=w>1 and(n+R(w-1)-1)%w+1 or nil
aB.y0=b.year
end
function x.warEnd(aB)local b9=R(100)<=55+(aB.tilt or 0)local j={k='war',y=aB.y0 or b.year,e=b.year,a=aB.co,b=aB.foe,w=(b9 or not aB.foe)and aB.co or aB.foe,why=1+(aB.y0 or 0)%#cf}
x.own[#x.own+1]=j
local d=b.person
if d and d.vet and d.vet.live then
d.vet.live=nil;d.vet.w=b9 and 1 or 0
x.add(b9 and g('ı+…I+:A‘E“AuARqÂˆÚ E.')or g('ı+›I+F˙∆C*IˆeDZS]&H.'),true)
if b9 and A.S(b.hero)then b.Politics.addFame(A.S(b.hero),d.vet.m==1 and 25 or 14)end
end
b.log(g('–ú'),x.eventText(j)..'.')end
local function dR()local d=b.person
b.header(g('˜'),x.standing())b.tabs({g('–ú '),g('˛^ÂY'),g('–òG&jI')})
local al={}if b.filter==1 then for Z=#x.life,1,-1 do local j=x.life[Z];al[#al+1]={j[2],j[3],j[4]}end
elseif b.filter==2 then for K,j in ipairs(x.before)do al[#al+1]={j[1],j[2]}end
else
for K,dY in ipairs({x.world(),x.own})do for K,j in ipairs(dY)do al[#al+1]={eh(j),x.eventText(j)..'.',aK(j,A.C(b.hero))and j.k~='slump'and j.k~='flu'and 1 or nil}end end
table.sort(al,function(f,k)return tostring(f[1])>tostring(k[1])end)end
if#al==0 then b.wrap(b.filter==2 and g('˙·G EC*÷Z€∆ÒIUJr.')or g('sMBG.'),216,444,26)end
local cy=U()==0 and cd.pending
local f,k=b.pager(cy and 640 or 716,#al,cy and 6 or 7)if cy then b.btn(8,700,464,64,g('˛=Õ:BNKf'),b.go('story'))end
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
local dv={{'quiet',{'˜“H œ”'},{'N -4AKf,PI+t]=+'}},
{'work',{'–†Ã*HA ˘'},{'$1  ,  +,  '}},{'books',{'–ë'},{'I]L^M◊R,DN -3AKf'}},
{'gym',{'˛  '},{'YLiÔUKIHeV⁄E'}},{'gang',{'˛NÛHedYÀ'},{' +,  -,  '}},
{'dig',{'–ìGŸO'},{' ¡,   :  +10%'}},}P.ext.resp=function(K,L)o.resp=aw(o.resp+L,0,100);return g('–£@‰UZ')..(L>0 and'+'or'')..L..'.'end
P.ext.guard=function(K,L)o.guard=aw(o.guard+L,0,100);return g('˙ ')..(L>0 and'+'or'')..L..'.'end
P.ext.days=function(K,L)if not b.jailed()then return end;aF.prisonDays=z(1,aF.prisonDays+L);return(L>0 and g('˜ +')or g('˜ '))..L..g(' .')end
local function co(d,f,dV,dL)local J=R(100)<=30+d.stats[1]*4+Y.craftLevel(d,24)/2
return P.fx(d,J and dV or dL,f)..(J and g(' ÏiGJ.')or g(' ÏWd=T.'))end
P.add({jail_first={jail=true,t={'˝'},x={'˛Np÷Yr *VG^[F–®HÍ,BHB YF˜*,C^~W ~qV»@Q^jGiKNw˚¯f»Co^C]F–òJ HƒGCMXH?¸'},
o={{{'–õ  '},{guard=4,health=-3,resp=2},{'¯hˆ…LÂJC]F˙Ë” ETA &.'}},{{'–†uMXHLG&ˆ'},{resp=10,mood=6},{'˜JtiIF–úGKJiP+:p›⁄‰U.'}},{{'˚–ïH:OÙe¸'},function(d,f)return co(d,f,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'¿'},x={'–ó⁄ELÒh‹ÚNpIA yLC≈&VGdQFırCG G‰C≈&F–õ»pNJ.'},
o={{{'ıNŒHCW'},function(d,f)return co(d,f,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'˙[HLAG«ˆOWÙŒ'},{satiety=-14,resp=6},{'˙◊RNeFﬂXIË¡C.'}},{{'s@HPIŒ'},{guard=10,resp=-16},{'–•yANŒJF–†S]÷pCGWCœJ^⁄S.'}}}},
jail_letter={jail=true,t={'¿'},x={'˝N÷LpyfÊ&]FsN +~,KÁCE»…€IÀƒNUYÈVXGPÿ=TZ˘J~AÕ:t€t,Òhp¡ e,Au .'},
o={{{'¿Î‡*HLﬁQŸ'},{stress=-14,mood=12},{'˙Q…BJ &A„IF¿E e…W ÕS.'}},{{'–ß*HÚÎ'},{resp=8,stress=-8},{'√ eBÎ@JF–ò …IJ‘W@U.'}}}},
jail_shiv={jail=true,t={'˙'},x={'¯ˆBÎNŒJˆÚNFsAjIpGMFÏAoZ¡ANVƒWÁC ~qO„-GC≈&AOGW.'},
o={{{'ıH^C'},{days=7,resp=22,guard=-14},{'˝˘NV”WL »GK@AKfF√GC+  NË÷*.'}},{{'˚¯ ¡¸'},{guard=-4,resp=2,stress=8},{'¯ONJ,ÓL∆tMXJ.'}},{{'sMXH^Ò['},{guard=14,resp=-26,health=-8},{'ıuBÎÁJAK«ˆÚNF˜t¡ [◊Õ.'}}}},
jail_chess={jail=true,t={'¿œC^Â=U~'},x={'ﬂÂ=U ˆLˇQ,CÊCIHA €FıﬁMXJr:…IHPuT,›IHPTF˛MiZIÿy+.'},
o={{{'–òIHƒRT'},function(d,f)local J=R(12)<=d.stats[4];return P.fx(d,J and{guard=16,resp=8}or{guard=8,mood=4},f)..(J and g(' –ú^ &˘G ”F˙jÂjŒ,OGOE q@.')or g(' Ï›IJÊI]F˙·GP˘U.'))end},{{'s[He'},{guard=10,mood=-4},{'˙pQF¯ dWËT.'}},{{'˙MXHe'},{resp=5},{'ıÚÎP⁄&JF˛MtA„ICGYBÿ.'}}}},
jail_card={jail=true,t={'˝  '},x={'˝W[…yy+Lj»LOIÕ+C¡WFﬂÍŒC,Ó»LPNhAK.'},
o={{{'˜HLIH'},function(d,f)local J=R(2)==1;return P.fx(d,J and{resp=8,satiety=12}or{satiety=-8,stress=4},f)..(J and g(' Ï…IJB~ˆKLC—äJ ¡.')or g(' ¯»iJF–•EZJÓ».'))end},{{'˜ŸL«'},{resp=6,stress=-4},{'˜CoC~‹.'}}}},
jail_riot={jail=true,t={'–ë'},x={'–òCGW] Qj»F˝G-GO¡jIVG-Gﬁ÷ƒˆKNF˙I+ﬁRYÊAE*LCEoe.'},
o={{{'–£ÁR◊‹TSPIUM'},{guard=30,days=-10,resp=-8,health=-4},{'˙OÛA «’ƒÎ q¡’F–ë€OJ^N.'}},{{'√ÎHeL [H'},{stress=8},{'˝i«BW ÌˆLÚÕ.'}},{{'–ëHANh'},{resp=28,guard=-30,days=14,health=-10},{'Ï›NÛJrÓF˙∆d◊M@Ht=Õ.'}}}},
jail_teach={jail=true,t={'–ì'},x={'˜*&CÒh‹Í»Ò+e ¡G:PDZÔQƒ*HF˜E Q ƒ*JK«,LPO⁄q@QVGAIJ.'},
o={{{'–£Ÿ SOA„I'},{craft={13,6},resp=10,mood=10},{'¿NP›¡C]ËS]F˜MXw˚˜YT^T¸.'}},{{'–ß*H C≈'},{resp=5,stress=-6},{'Ïƒ*JƒRTF˛‰C’ÀZÔÿ.'}}}},
jail_deal={jail=true,t={'¿hW‰U'},x={'–ßWÁA ”EÕB=GË¡^CÙ[UV”… SDZ+QF˚ÏQ,ﬁÁ¡Z„≈[F˙◊F–êOMAu “rDGDZEQ¸.'},
o={{{'˜YŸe'},{cash=18,resp=20,guard=-8,stress=6},{'ıBÎ[JCÌQLƒˆ —ÑÈJˆ.'}},{{'˙MXHe'},{stress=4,mood=4},{'˙∆P“eF˙p.'}}}},
})P.add({jail_back={jail=true,t={'˜T@ “r'},x={'˜*C ~qK‰DZÙeF˚˝’KNÛJFs’,BI[,›IJ¸FﬂCf¡ ˇ¡Ap«».'},
o={{{'˙ '},{resp=12,mood=4},{'ı^JJƒˆV¡TSVMËS].'}},{{'˙IHO’'},function(d,f)local J=b.Odds.hit((b.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return P.fx(d,J and{resp=14,stress=-6}or{resp=2,satiety=-6},f)..(J and g(' sMANŒYr,LC∆P“W.')or g(' –¢NLP“W∆AÕ.'))end},{{'–õ J˘ÊCf'},{stress=-4,guard=4},{'√«»ËWr›⁄Ÿ.'}}}},
jail_rat={jail=true,t={'˝÷ –úœ=['},x={'˝÷Ë”oÚAN,CoeiKNLCQ◊S]÷F˝ÔIC&:tToLJC’ÂQ.'},
o={{{'˛JHeÍ~'},{satiety=-5,mood=12},{'ﬂ QANP+Ë‹YBSÙ˘F˙^Â=UM.'}},{{'–£Ÿ ¡ÓŸp»'},function(d,f)local J=b.Odds.hit((b.Odds.calc(25,{{k=4,w=5}})));return P.fx(d,J and{resp=16,mood=6}or{mood=2},f)..(J and g(' s*pIÃ*YF–ëN¡CE.')or g(' √’P+C—äYFı≈,›Y.'))end}}},
jail_tooth={jail=true,t={'–ó'},x={'–£Ò[◊W ˇ¡’FıIdQAƒQNVCSBU˘F–ïHDoM,KNL ÕHÒQ‡~.'},
o={{{'ıHeC≈'},{craft={12,4},resp=12,stress=4},{'–ó…QAÍ&⁄F˙I+OY q].'}},{{'–¢qÃ@HAIÂ'},{guard=-6,resp=8},{'˜ÂJÚÔEFıIË¡A *M.'}}}},
jail_choir={jail=true,t={'–•'},x={'˜ˇfUÒIQ ”ÊBIU’F–¢TEDQVHK@AWˇMLPPf E»jfU.'},
o={{{'¿'},{craft={25,4},guard=8,mood=8},{'ﬂ…~ÓZqŒWC WF–†¡MVÒÛyUˆ,DQ.'}},{{'¿Î]I‡@HÓ'},{guard=5,stress=-4},{'ÏBÎNŒJKÁCIF¯GDZXQ.'}}}},
jail_wall={jail=true,t={'˜  '},x={'√C TÊG-G…R»@Q ’F–¢&Ó‡OPTL G ‰CW].'},o={{{'–†IHCW]'},function(d,f)local J=b.Odds.hit((b.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if J then o.dig=D(100,o.dig+12)end;return J and g('˚˝ QCy@¸F˝LBI[ *Qe.')or g('Ï”o ˚M¸Fı≈T,P›G‘Wf.')end},{{'sRÂHAﬁQ'},{mood=10,stress=-4},{'ÏPfJr ‹⁄GF˜ÔJrPVÎjQ »Â.'}},{{'˜MXHPI‹'},{guard=14,resp=-18},{'˜BqIœeF–¢+PMXYr ‰.'}}}},
jail_cook={jail=true,t={'s@pÃy'},x={'s@C¡,ﬁÁ[C]SFﬂ ’Z&ÿjVÔÊ«LOWÙ+ M.'},
o={{{'ıÿHÊÍ'},{craft={20,6},resp=12,satiety=18,guard=6},{'˛»›JK‰C…».'}},{{'–£ '},{resp=6,satiety=6},{'–ïSKJJDo~,^A.'}}}},
jail_tailor={jail=true,t={'–ú^Â=UM'},x={'ﬂÂ=U◊GRVC≈pIF˙CGoAÍ&⁄qLKNodˆ» «MÈ.'},
o={{{'–†uÿŸ '},{craft={2,5},guard=16},{'ﬂC≈qPKFıNZX‘.'}},{{'√ŸAOY’ ÛW'},{resp=18,guard=-6,mood=10},{'–òG^¡ ¡V~[AjF˝C*JÒJH.'}}}},
jail_snow={jail=true,t={'˛'},x={'ﬂ›KJ WF˛]jf»,∆Ãd=,PIUj¡QC=‹Au.'},
o={{{'–†Ã*HAP”’'},{health=4,guard=6,stress=-8},{'–†»UJVGPU «».'}},{{'˜yŸ^Â=UM'},{resp=12,guard=-4,mood=8},{'ÏÕO”F˙fT ]F˙CË”C≈qH.'}}}},
jail_judge={jail=true,t={'˜-'},x={'¯ÒhCdC¡F–ì]&VGCÛpjfÕ,L›oANˆˆÍ’.'},
o={{{'–£RŸpiE»BI@'},{craft={14,8},resp=-2},{'˙◊IAÕKWK@A„IL^¡AD¡ &P»F˛ÁA.'}},{{'–£REŸ C'},{resp=14,mood=8},{'¿&S]&JÊjHˆOWF˙ÛW@HP∆C*.'}}}},
jail_boots={jail=true,t={'˜'},x={'–ßWÁi”o^AˆLPÿQCF–•E,OœdLG&F˜≈^D.'},
o={{{'–ëEHepD'},function(d,f)return co(d,f,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'¿hWŸ q'},{resp=8},{'ÏIƒWÁCKÎTÓSF˙AP.'}}}},
jail_doctor={jail=true,t={'–ë'},x={'˛GiÿLt÷F˚–ñW H?¸ –¢ƒR›RULPT^ q’.'},
o={{{'˝Hiho=T'},function(d,f)local J=b.Odds.hit((b.Odds.calc(30,{{k=5,w=5}})));return P.fx(d,J and{health=10,stress=-12}or{guard=-5,stress=3},f)..(J and g(' ¯hi q»F¿E” “JA JT.')or g(' ˚˝Õ=  I=À,B ¸VXtG.'))end},{{'s≈ Cd=ÀÈ'},{craft={12,6},guard=10},{'˙^‡AudG@HLjÂH.'}}}},
jail_paint={jail=true,t={'¿'},x={'˙IU›o^&@H∆ÁROPUˆF˙Uw˚I@¸.'},o={{{'ﬂ&@H'},{guard=12,mood=6},{'¯ÁÿCMXYVGO”ÛF˜@∆ﬁÔUYr.'}},{{'ıH yÃAN¡'},{satiety=16,resp=6},{'–†@JAQÁEF¯…ÕÍyœÀ.'}}}},
jail_bird={jail=true,t={'¿œ˘AÍ&⁄q'},x={'ıÍpQY ÌMLDZ≈Q^œ…”Fıe ˆ€dyQp∆¡jÂ.'},
o={{{'ÏRŸƒÎPTBI„T'},{mood=14,resp=6},{'–£QYFı GANDGDZ«Ìe.'}},{{'√UHV“PT'},function(d,f)o.dig=D(100,o.dig+10);return P.fx(d,{mood=4},f)..g(' ¿œ˘OMXYtEF˙ÿWrC*H GÕ.')end}}},
})local ce={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function o.has(E)local t=A.Cities()[E]return t and not t.ghost and(A.Countries()[t.country].cap==E or t.class>=3 and b.roll(E,611,3)==1)or false
end
function o.town(E)if not E or o.has(E)then return E end
local a,c=A.xy(A.cityHex(E));local aW,ci
for h,t in ipairs(A.Cities())do if t.country==A.Cities()[E].country and o.has(h)then local f,k=A.xy(A.cityHex(h));local B=(f-a)^2+(k-c)^2;if not ci or B<ci then aW,ci=h,B end end end
return aW or E
end
function o.enter(aX)local E=A.S(b.hero)local bF=aX>7 and o.town(E)or E
o.from=nil
if bF and bF~=E then
o.from=E
if b.Runs then b.Runs.cur=nil end;if b.Trip then b.Trip.cur=nil end
b.hero=A.cityHex(bF);b.sel,b.center=b.hero,b.hero
b.Items.onHexEnter(b.hero);b.Transit.syncHere();A.updateRoutes()bw.onArrive(bF);if b.Store.swapActiveTown then b.Store.swapActiveTown(bF)end
b.log(g('˜'),g('ıAÕ‘EZˆDQF–≠*,AAS‹C q¡~,AuËÁJA‘E ')..A.title(A.Cities()[bF])..'.')end
if aX>7 and b.Purse then b.Purse.seize()end
o.act,o.resp,o.guard,o.dig,o.total,o.served='quiet',15+D(25,(b.Under and b.Under.rank or 0)*10),50,0,aX,0
o.terms,o.asked,o.next=o.terms+1,-99,U()+8+R(4)P.q={}if b.Events then b.Events.pending=nil end
if b.Social then b.Social.pendingReq=nil end
local q=b.Politics
if q then
for E,i in pairs(q.fame)do q.fame[E]=i<0 and i or T(i*0.45)end
if b.Mayor then b.Mayor.fall(g('¿&S]ARAC:…d=ÕDZ—ç.'))end
end
for K,n in ipairs(bw.contacts)do n.trust=z(5,T((n.trust or 14)*0.75))end
if o.terms<=2 then P.push(o.terms==2 and'jail_back'or'jail_first',{})else o.next=U()+3 end
end
function o.parole()local d=b.person
local k=b.Code.board()-o.served
if k>0 then return false,o.kind=='death'and g('¿&S]¡ÀÊÚUÍÈ∆CQ.')or g('¿EŸjTƒÎw')..b.Code.span(k)..'.'end
if U()-o.asked<14 then return false,g('˝ÈÒIQe◊AKÁDhJ.')end
return M.tx(function()o.asked=U()local dN=aw(o.guard-10+d.stats[5]*2+T(Y.craftLevel(d,14)/3)-o.terms*8-(o.kills or 0)*12,3,92)
if R(100)<=dN then
aF.prisonDays=1;o.kind,o.kill=nil,nil
b.err=g('˝ÈÒYYr:pI…C]ÃÀ.')else b.err=g('˝ÈﬁMXYFs≈Ìˆ◊Ã*L ”EﬁTÕUCPIT.')end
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
local d_=aF.openCase(E,g('¿'),200,D(25*365,ay)+40+D(365,T(ay/4)),10)d_.kills=o.kills;o.kind,o.kill,o.kills=nil,nil,nil
if b.Past then b.Past.add(g('sL ˆF–¢NAuLˇA·GCI‹.'),true)end
b.err=g('Ï^AyF√KeHK‹ ÕBÎ IU˘.')b.screen=A.S(b.hero)and'place'or'map'else
o.dig=20;o.guard=z(0,o.guard-30)local bk=o.late(25);aF.prisonDays=aF.prisonDays+bk;o.total=o.total+bk;d.health=z(8,d.health-10)
b.err=g('¿  . ˜ +')..b.Code.span(bk)..'.';b.screen='prison'end
return true
end)end
local function cl(d)if not b.jailed()then
if o.from and o.total>0 then local w=8;d.cash=d.cash+w;b.err=g('ÏC]ÃÀFÏA‘EZ')..A.title(A.city(b.hero))..g(',^tEt≈…[J $8.');b.log(g('–¢ˆ'),b.err);o.from=nil end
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
b.log(g('–¢ˆ'),g('–õ . ˜ +')..b.Code.span(bk)..'.')end
end
if o.resp<12 and R(12)==1 then d.health=z(8,d.health-6);bE(6);b.log(g('–¢ˆ'),g('¯ˆPGIJP“WLO’.'))end
if U()>=o.next and aF.prisonDays>2 and not P.q[1]then
o.told=o.told or{}local ay={};for Z,p in ipairs(ce)do if not o.told[Z]then ay[#ay+1]=Z end end
if#ay==0 then o.told={};for Z=1,#ce do ay[Z]=Z end end
local Z=ay[R(#ay)];local h=ce[Z]
if P.push(h,{})then o.told[Z]=1;o.last=h;o.next=U()+7+R(6)+T(D(o.total,9000)/60)end
end
end
local function dQ()local d=b.person
if not b.jailed()then b.screen=A.S(b.hero)and'place'or'map';return end
if o.e then b.screen='escape';return end
local B=aF.prisonDays
b.header(g('–¢ˆ€‘E[ ')..A.title(A.city(b.hero)),b.Code.left()..(o.terms>1 and g('zCEÓN ')..o.terms or''))b.bar(70,g('–ó'),d.health,100)b.bar(102,g('¯'),d.stress or 0,100)
b.bar(134,g('–£'),o.resp,100)b.bar(166,g('˙'),o.guard,100)b.bold(16,202,g('–ßpKU'),448,19)for Z,f in ipairs(dv)do
local c=230+(Z-1)*60
local de=o.act==f[1]b.card(8,c,464,55,function()M.tx(function()o.act=f[1]end)end)
if de then b.box(11,c+3,458,49);b.box(12,c+4,456,47)end
b.bold(20,c+5,(de and'‚óè 'or'')..S(f[2])..(f[1]=='dig'and o.dig>0 and' ¬∑ '..o.dig..'%'or''),440,19)b.text(20,c+30,S(f[3]),440,16)end
b.btn(8,598,110,56,g('˛'),function()b.Week.advanceTurn(1)end)
b.btn(126,598,110,56,g('¯'),function()b.Week.advanceTurn(D(7,B))end)b.btn(244,598,110,56,g('–ú˘'),function()b.Week.advanceTurn(D(30,B))end)b.btn(362,598,110,56,B<365 and g('˛ ˘')or g('–ì'),function()b.Week.advanceTurn(D(365,B))end)
if o.dig>=100 then b.btn(8,660,149,56,g('–ë!'),function()b.confirm(g('–ëÛHCSÓˆ?'),g('–ïJO€ˆ,CE…IRQ^KeˆƒuHF–ïJi¡ ,AudLMHA·GCI‹.'),o.escape,g('–ë'))end)
else b.btn(8,660,149,56,g('˛'),function()local J,_=o.parole();if not J then b.err=_ end end)end
b.btn(165,660,150,56,g('¿'),b.go('plea'))b.btn(323,660,149,56,g('–úˆ'),b.go('menu'))b.text(16,728,g('ﬂAyKYLdAuF˜≈HpEQj—ç&ˆ'),448,17)
b.text(16,750,g('C^ &‘[.'),448,17)end
local function bP()o.from,o.e=nil,nil;o.act,o.resp,o.guard,o.dig,o.total,o.served,o.terms,o.asked,o.next,o.last='quiet',15,50,0,0,0,0,-99,0,nil end
M.reg('prison',{reset=bP,day_step=cl,extra=function()return{a=o.act,r=o.resp,g=o.guard,d=o.dig,t=o.total,s=o.served,n=o.terms,k=o.asked,x=o.next,l=o.last,f=o.from,e=o.e}end,setExtra=function(a)bP();o.from,o.e=a.f,a.e;o.act,o.resp,o.guard,o.dig,o.total,o.served,o.terms,o.asked,o.next,o.last=a.a or'quiet',a.r or 15,a.g or 50,a.d or 0,a.t or 0,a.s or 0,a.n or 0,a.k or-99,a.x or 0,a.l end,
screens={prison=dQ},})
end
