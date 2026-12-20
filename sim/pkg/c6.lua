return{function()
do
local a=Sim
local d,af,J,w,E,s,_,am,T=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local ar,V,G,ag,ao,a6,aA=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local L,N=math.min,math.max
local aC={}a.Biz=aC
local ak=a.data(1046,63,63,nil)local function q()local m=a.st.biz
if not m then m={f={},sk={},nx=0,id=1};a.st.biz=m end
return m
end
local function W()return a.st.hero end
local function gl()return a.st.day end
local function hy(I)return a.st.towns[I//1000],I%1000 end
local function b2(b,k)
local g=b and b.plots[k]local f=g and g>>16&3==2 and af.list[g&63]if f and f.cap==0 then return f end
end
local function ac(I)local b,k=hy(I)local f=b2(b,k)return b,k,f,f and q().f[I]end
local function C1(f,Q)return Q:find(' '..f.id..' ',1,true)end
local Aw,iK=' workshop factory plant ',{}
for j,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do iK[z]=37+j end
local rs={'mine','farm','sawmill','fishery','factory'}local function bv(z,j)a.Self.fame(z,j)end
local function vP(b)for e=1,5 do if w.count(b,rs[e])>0 then return e end end
return a6(a.st.seed,b.id,85)%5+1
end
local function Z(I)local m=q()local x=m.f[I]if x then return x end
local b,k=hy(I)local f=b2(b,k)if not f then return end
x={k=b.plots[k]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if C1(f,Aw)then x.b=aC.br or vP(b)end
if f.id=='bank'then x.bl,x.tr,x.dp=2,50,0 end
if f.id=='paper'then x.tn,x.r,x.cc=1,50,w.pop(b)//8+50 end
m.f[I]=x
return x
end
local function bx(I,lG)local l=a6(a.st.seed,I,lG,85)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41}end
local function aX(j)return j>=70 and d(-5122)or j>=50 and d(-5123)or j>=30 and d(-306)or j>=15 and d(-307)or d(-5124)end
local function cH(aF)
if a.st.min+aF>a.DAY then a.note(d(-466));return true end
end
local function dn(j)if W().cash<j then a.note(d(-5992)..ao(j)..'.');return true end
end
local function bP(bg,j)
local d1=a.st.towns[bg[1]][bg[2]]j=L(j,N(0,d1))if j>0 then aA(bg,'hero',j,'biz')end
return j
end
local function dE(j,bg,DH)if DH and dn(j)then return end
j=L(j,N(0,W().cash))if j>0 then aA('hero',bg,j,'biz')end
return j
end
local function eW()
local F={}for I in pairs(q().f)do F[#F+1]=I end
table.sort(F)return F
end
local function bN(I)local b,k=hy(I)local x=q().f[I]return G(w.at(b,k).name)..(x and x.b and' · '..G(ak:get(49)[x.b][1])or'')end
local function d0(O,z)for j,h in ipairs(O)do if h.id==z then return h,j end end end
local function mq(eL)for C,I in ipairs(eW())do if q().f[I][eL]then return q().f[I],I end end end
local function nR(b)if W().town~=b.id then a.note(d(-930))else return true end end
local function cF(a5,i,e)return function()a5(i,e)end end
local function g9(f8,at,lU,a5,i,e)return function()s.ask(f8,at,lU,cF(a5,i,e))end end
local function gc()return a.year()*12+a.month()end
local function qL(b,f,D)return(a6(b.id*13+f*7,gc(),861)%4+D*(b.id%2==0 and 1 or 3))%4 end
local function fU(x)return(x.m==3 and 5 or x.m+1)+select(2,x.rm:gsub('o',''))end
local ig={s=4,p=5,l=8,d=5,w=5}local function zJ(x)return x.bl==1 and 50 or x.bl==2 and 26 or 12 end
function aC.pct(b,k,x,f)local c,y,l=W(),100,x.rv
local function h(j)y=y*j//100 end
if x.m==0 and(c.town~=b.id or c.jail or c.army)then y=40 end
h(100-L(12,N(0,w.count(b,f.id)-1)*2)+(x.family and 5 or 0))
h(x.m==2 and 108 or x.m==3 and 122 or 100)if(x.inspected or 0)>a.st.day then h(108)end
h(100+(x.lv-1)*35)if f.cat=='prod'and x.lv>fU(x)then h(62)end
local aa=(x.g-1)*15
for o in x.rm:gmatch('.')do aa=aa+(ig[o]or o:find('%u')and 6 or 0)end
h(100+aa)h(x.pm==1 and 92 or x.pm==3 and 110 or 100)
h(60+w.condOf(b.plots[k])*4)if l then if l.m=='gone'then h(106)else h(60+l.sh*4//5);h(l.m=='war'and 88 or l.m=='pact'and 110 or 100)end end
if iK[f.id]then
local cM=qL(b,x.k,x.o)h((cM==0 and 60 or cM==1 and 90 or cM==2 and 115 or 140)-L(5,x.sm or 0)*7)end
if iK[f.id]or x.tn then h(70+x.r*3//5)end
if x.bl then h(x.bl==1 and 80 or x.bl==3 and 125 or 100);h(70+x.tr*3//5)end
if x.tn then h(x.tn==2 and 110 or x.tn==1 and 97 or 100)end
if x.b then
h(w.count(b,rs[x.b])>0 and 106 or 94)end
if x.bo then h(120)end
if x.dl then h(130)end
if x.id then y=0 end
local xs=a6(a.st.seed,gl()//7,b.id*1000+k,77)%100
h(xs<15 and 75 or xs>=85 and 120 or 100)return V(y,0,300)end
local jo=w.yield
function w.yield(b,k)local n=jo(b,k)local m=a.st.biz
local x=n>0 and m and m.f[b.id*1000+k]local f=x and b2(b,k)return f and n*aC.pct(b,k,x,f)//100 or n
end
local function aH(b,k)return N(100,jo(b,k)*4)end
local function xH(b,k,bE)return N(5,jo(b,k)*bE//20)end
local function av(i)return i.fr or i.p and bx(i.b or 0,i.p)end
local function cV(m,i,K)local p=av(i)m=a.Story.sums(m:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(m:gsub('{(%a)}',function(o)
if o=='n'then return p and _.name(p)or''end
if o=='m'then return ao(i.v or 0)end
if o=='b'then return i.b and bN(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return ao(o=='s'and K or o=='c'and i.c or 0)
end))end
local function ctx(i)local o={}if i.b then
local b,k,f,x=ac(i.b)o.t,o.i,o.f=b,k,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=d0(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
local function o1(X,i,o)
return X=='a'and(i.v or 0)or X=='c'and o.i and w.price(o.t,o.i)or o.i and aH(o.t,o.i)or 100
end
local function em(h,o)local p,l=E.q(h[1]),o.r
local j=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and l then j=j-5+(l.k or 0)*8+(l.t==3 and 18 or l.t==4 and-20 or 0)end
return V(j,8,92)end
local function a0(bm,o)local l,x,j=o.r,o.f,a.rnd(100)if type(bm)=='number'then return o.i and w.condOf(o.t.plots[o.i])>=bm end
if bm=='sh'then return j<=V((l and l.sh or 50)+E.q(4)*3+5,10,90)end
if bm=='t1'then return l and l.t==1 or j<=em({5,10},o)end
if bm=='back'then return not l or l.t~=2 or a.rnd(3)==1 end
if bm=='paper'then return mq('tn')~=nil end
return j<=V(33+(x and x.r or 50)//2+E.q(4)*3,10,90)end
local Ap={[5]='bribe',[34]='extortion',[32]='bribe'}local aK
local function qi(o,j,F)
local x,b=o.f,o.t
local xf=j-x.dp*zJ(x)//100
if xf>0 and not dE(xf,{b.id,'folk'},true)then
dE(W().cash,{b.id,'folk'})bv(b.id,-35)b.plots[o.i]=b.plots[o.i]&~(3<<16)w.touch(b)q().f[b.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
x.dp,x.tr=N(0,x.dp-j),L(95,x.tr+14)F[#F+1]=cV(G(ak:get(63)[1]),{},j)end
local function CE(pD)for C,g in ipairs(W().pp)do if pD and g.n==pD.n and g.s==pD.s and g.f==pD.f then return g end end
end
local function dJ(h,i,o,F,nA)local c,x,l,p,Y=W(),o.f,o.r,o.q,gl()
local bg,m={o.t.id,'biz'},q()local j=h.pay or h.get
if j then
j=j*o1(h.of,i,o)//100
if h.pay then j=dE(j,bg,not nA);if not j then return end else j=bP(bg,j)end
o.sum=j
end
j=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*w.price(o.t,o.i)//100
if j then
local u={o.t.id,h.capa and'gov'or'folk'}if j<0 then j=dE(-j,u,not nA);if not j then return end else j=bP(h.capa and u or bg,j)end
o.sum=j
end
if h.cash then if h.cash>0 then bP(bg,h.cash*40)elseif not dE(-h.cash*40,bg,not nA)then return end end
if h.buy or h.addm then
j=(i.v or 0)*(h.buy or 100)//100
if h.buy and#m.sk>=4 then a.note(d(-5993));return end
if not dE(j,bg,true)then return end
if h.buy then
m.sk[#m.sk+1]={id=m.id,fr=i.fr,x=i.x,p=j,v=j,pc=h.buy==100 and 50 or 25,q=V((i.q or 50)+(h.qa or 0),5,95),t=Y+168,dv=0,d=Y,town=o.t.id}
m.id=m.id+1
elseif p then p.p,p.v,p.q=p.p+j,p.v+j*19//20,L(80,p.q+5)end
end
if h.sellq and p then o.sum=bP(bg,(i.v or 0)*h.sellq//100);table.remove(m.sk,select(2,d0(m.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=V(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then m.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=em({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=Y+1}end
local g=CE(i.fr)if g and(h.rel or h.buy)then g.rel=V(g.rel+(h.rel or 10),0,100)end
if l then
l.sh=V(l.sh+(h.sh or 0),5,95)
l.s=V(h.stto or l.s+(h.st or 0),5,95)l.k=(l.k or 0)+(h.k or 0)if h.mode then l.m,l.u,l.mine=h.mode,Y+h.w*7,h.mine end
if h.bonus then l.b,l.bw=h.bonus[1],h.bonus[2]end
if h.owe then l.owe,l.due=(o.sum or 0)*6//5,Y+180 end
if h.back then o.sum=bP(bg,l.owe or 0)end
if h.back~=nil then l.owe,l.due=nil,nil end
if h.gone then l.m,l.u,l.sh,l.owe='gone',Y+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=N(x.m,h.mgr),l and l.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=V(x.r+(h.nm or 0),3,100)if x.tr then x.tr=V(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then g=o.t.plots[o.i];o.t.plots[o.i]=w.setCond(g,V(w.condOf(g)+h.cond,1,10));w.touch(o.t)end
if h.btr then local e=mq('bl');if e then e.tr=V(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,Ap[i.k]or'illegal',N(400,o1(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=bP(bg,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);w.touch(o.t)
m.f[i.b]=nil
end
if h.yes then F[#F+1]=cV(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=cV(G(h.s),i,o.sum)end
if h.run and x then qi(o,(i.v or 0)*h.run//100,F)end
if h.suit then aK(33,{b=i.b,p=a.rnd(900),v=o1(nil,i,o)*3},true)end
local ae
if h.try then ae=a.rnd(100)<=em(h.try,o)elseif h.pc then ae=a.rnd(100)<=h.pc elseif h.on then ae=a0(h.on,o)end
local n=ae~=nil and(ae and h.ok or h.bad)return not n or dJ(n,i,o,F,true)end
aC.apply=dJ
local function rZ(i,j)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-5994)end
local F={}return dJ(ak:get(i.k).o[j][2],i,o,F)and table.concat(F,' ')end
local function s0(h)return type(h)~='table'or not h.law and s0(h.ok)and s0(h.bad)end
local function aR(i,j)local D=ak:get(i.k).o[j]if D[2].pay then i.c=D[2].pay*o1(D[2].of,i,ctx(i))//100 end
local m=cV(G(D[1]),i)if not s0(D[2])and not m:find(d(-5995),1,true)then m=m..d(-5996)end
return m
end
local k3={}
for j=1,4 do k3[j]={function(i)return aR(i,j)end,function(i)return rZ(i,j)end}end
am.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return cV(G(ak:get(i.k).x),i)end,who=av,o=setmetatable({},{__index=function(C,j)local t=a.st.scenes and a.st.scenes[1]
return t and t.id=='bz'and ak:get(t.a.k).o[j]and k3[j]or nil
end})})aK=function(f,i,FO)local m=q()if not FO and(gl()<m.nx or am.waiting()>0)then return end
i.k=f
if am.push('bz',i)then m.nx=gl()+21;return true end
end
local function f_(l)return l.s>=75 and d(-5997)or l.s>=50 and d(-5998)or l.s>=28 and d(-5999)or d(-6000)end
local function Eo(x,l,b,k)local i=44+(54-l.s)*3//5+(w.condOf(b.plots[k])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(l.bw and l.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if l.m=='war'then i=i+(l.mine and 20 or-14)end
return V(i,5,95)end
local function kK(l)local O={}if l.owe and gl()>=l.due then return 10 end
if l.s<=12 then return 9 end
if l.m~='war'then O[1]=2;if l.t==4 then O[2]=2 end end
O[#O+1]=3;O[#O+1]=5
if(l.k or 0)<2 and l.t~=1 then O[#O+1]=6 end
if not l.m and l.t~=4 then O[#O+1]=4 end
if l.s>=60 and l.sh<45 then O[#O+1]=7 end
if a.rnd(4)==1 then O[#O+1]=8 end
for j=#O,1,-1 do if O[j]==l.last then table.remove(O,j)end end
return O[a.rnd(#O)]end
local function aM(j,I,l)local m,p=ak:get(62)[j],bx(I,l.p)local function er(y)return(y:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({er(m[1]),er(m[2])},0,w.pair((hy(I))),_.pairs(p))end
local function EG(I,x,b,k)local l,Y=x.rv,gl()if not l or l.m=='gone'and Y>=l.u then
if x.ag<8 then return end
local dB=l and(l.old or 0)+1 or 0
l={p=500+dB*7+a.rnd(400),t=a.rnd(4),s=V(26+a.rnd(30)+dB*8,20,85),sh=50,l=Y,d=-99,old=dB}
x.rv=l
return aK(1,{b=I,p=l.p},true)end
if l.m=='gone'then return end
if l.bw then l.bw=l.bw>1 and l.bw-1 or nil end
l.sh=V(l.sh+V((Eo(x,l,b,k)-l.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then l.s=V(l.s+(50-l.sh)//40+(l.m=='war'and-2 or 0)+(l.s<45 and 1 or l.s>78 and-1 or 0),5,95)end
local j
if l.m=='war'and Y>=l.u then j=1 end
if l.m=='pact'then
if a.rnd(1000)<=11 then
j,l.sh=2,V(l.sh-4,5,95)if a.Law then a.Law.open(b.id,'illegal',aH(b,k)*9//10,nil,3)end
elseif l.t==2 and a.rnd(100)<=2 then j,l.sh=3,V(l.sh-12,5,95)elseif Y>=l.u then j=4 end
end
if j then l.m,l.mine=nil,nil;aM(j,I,l)end
if Y-(l.l or 0)>(l.s<=12 and 14 or 84)and a.rnd(5)==1 then
local f=kK(l)if f and aK(f,{b=I,p=l.p,v=f==7 and w.price(b,k)*(80+l.s//2)//100 or l.owe})then l.l,l.last=Y,f end
end
end
local function By(I,x,b,k,f)
local c,Y,m=W(),gl(),q()x.ag=x.ag+1
x.w=w.yield(b,k)for C,j in ipairs{'bo','dl','id'}do if x[j]then x[j]=x[j]>1 and x[j]-1 or nil end end
if w.stageOf(b.plots[k])~=0 then return end
if x.m>0 then
local j=xH(b,k,x.m)if c.cash>=j then aA('hero',{b.id,'folk'},j,'wages')
else x.m,x.mp=0,nil;a.news({'1Tn','1Tn'},0,w.pair(b))end
end
if iK[f.id]then
local cM=qL(b,x.k,x.o)x.sm=x.was==x.o and L(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=V(x.r+(cM==0 and-2 or cM-1),5,(c.town==b.id or x.m>0)and 100 or N(45,x.r-2))if c.town==b.id and a.rnd(4)==1 then aK(15+a.rnd(7),{b=I})end
end
local bL,qj=w.price(b,k)if x.bl then
local au=L(bL*(60+x.tr*85//100)//100,N(0,b.folk)*2)x.dp=N(0,x.dp+(au-x.dp)*(au>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=V(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>bL//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aK(23,{b=I,v=x.dp*(30+a.rnd(30))//100},true)end
qj=23
end
if x.tn then
local au=(w.pop(b)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=N(50,x.cc+(au-x.cc)//12)local hk=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(hk>x.r and 1 or hk<x.r and-1 or 0)end
if x.ag%8==0 then bv(b.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aK(33,{b=I,p=a.rnd(900),v=aH(b,k)*3})end
qj=33
end
if f.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aK(12+a.rnd(3),{b=I})end
if f.id~='bank'and f.id~='paper'then EG(I,x,b,k)end
if qj and Y-(m.mg or-99)>=70 and a.rnd(5)==1 and aK(qj+a.rnd(3),{b=I,p=a.rnd(900),v=bL*12//100})then m.mg=Y end
end
local function E2(m,c,Y)for j,p in ipairs(m.sk)do
if Y>=p.t then
p.t=p.t+168
local r,l=ak:get(59)[p.x][1],a.rnd(100)+(p.q-50)*12//100
if a.rnd(1000)<=V(28-(p.q-50)*7//10,8,60)then
table.remove(m.sk,j)a.news({'1To','1To'},0,r,ao(p.p))
return aK(54,{fr=p.fr,x=p.x,v=p.p},true)end
if l<=38 then p.v=N(1,p.v*93//100);return end
local v=bP({p.town,'biz'},p.v*(l<=85 and 4 or 6)//100)p.dv=p.dv+v
if v>0 then a.news({'1Tp','1Tp'},0,r,ao(v))end
p.v=L(50000000,p.v*(l<=85 and 103 or l<=97 and 120 or 180)//100)return l>97 and aK(55,{fr=p.fr,x=p.x,i=p.id,v=p.v},true)end
end
local i=m.ask
if i and Y>=i.d then m.ask=nil;i.k=nil;return aK(53,i,true)end
if Y<(m.snx or 90)or a.rnd(3)>1 then return end
local p,f,y=m.sk[a.rnd(N(1,#m.sk))]
if p and a.rnd(2)==1 then
if Y-p.d<100 then return end
f=55+a.rnd(3)p=aK(f,{fr=p.fr,x=p.x,i=p.id,v=f==56 and N(200,p.v*3//10)or p.v*(105+a.rnd(35))//100})elseif#m.sk<4 and c.cash>=2400 then
local O={}for C,g in ipairs(c.pp)do if(g.rel or 0)>=36 and not g.dead and g.n~=m.lastn then O[#O+1]=g end end
local g,r=O[1]and O[a.rnd(#O)],11
if not g then return end
for C=1,40 do
local h=a.rnd(16)local eo=ak:get(59)[h]if h>1 and a.year()>=eo[2]and a.year()<=eo[3]then r=h;break end
end
p=aK(52,{fr={f=g.f,n=g.n,s=g.s,name=g.name},x=r,v=V(c.cash//5,1200,1600000),q=22+a.rnd(52)+g.rel//10})
if p then m.lastn=g.n end
end
if p then m.snx=Y+100+a.rnd(90)end
end
local function kQ(jS)local m=q()for C,b in ipairs(jS and{jS}or a.st.towns)do
for k,g in ipairs(b.plots)do
local I=b.id*1000+k
if m.f[I]and(m.f[I].k~=g&63 or not b2(b,k))then m.f[I]=nil end
if b2(b,k)then Z(I)end
end
end
end
a.on('week',function()local c,m=a.st.hero,q()if not c or c.dead then return end
kQ()for C,I in ipairs(eW())do
local b,k,f,x=ac(I)if x and w.stageOf(b.plots[k])~=1 then By(I,x,b,k,f)end
end
E2(m,c,gl())
end)local function k7(b,M)local f=af.list[M]local dR,al=w.land(b),w.cost(b,f)if dn(al+dR)then return end
local k=w.build(b,M,false,2)if not k then return a.note(d(-831))end
aA('hero',{b.id,'gov'},dR,'land');aA('hero',{b.id,'biz'},al,'build')Z(b.id*1000+k)a.Legacy.site(b,k,f)a.note(ag(d(-6004),
G(ak:get(50)[al<30000 and 1 or al<150000 and 2 or 3][a6(b.id,k,86)%5+1]),af.weeks(f)))end
aC.build=k7
function aC.start(b,k)Z(b.id*1000+k)end
local function jg(b,M,ac)return function()s.go('project',{t=b.id,at=ac,kinds={af.list[M].id},who='hero',biz=true})end end
local function aN(b,f)local j=f.need
return w.pop(b)<f.pop and d(-6005)or(j=='rail'and not w.rail(b)or j=='water'and J.around(b,'w')==0 or j=='forest'and J.around(b,'f')==0 or j=='hills'and J.around(b,'h')==0)
and d(-6006)or a.Towns and a.Towns.dry(b,f.id)and d(-6007)or nil
end
local function gV(I,bF)
local b,k,f,x=ac(I)if not x or not nR(b)then return end
local dx=type(bF)=='number'and ak:get(48)[bF]if not dE(dx and a.px(af.cost(f))*dx[4]//100 or a.px(af.cost(f))*(bF=='lv'and 30 or 15)//100*x[bF],{b.id,'biz'},true)then return end
if dx then x.rm=x.rm..dx[1]else x[bF]=x[bF]+1 end
local g=b.plots[k];b.plots[k]=w.setCond(g,L(10,w.condOf(g)+1));w.touch(b)a.note(d(-6008))return true
end
local oG='0123456789!#&/:;<=>@_{|}~,'local At={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local oF={}for j=1,#oG do oF[oG:sub(j,j)]=j end
function aC.of(b,k)local I=b.id*1000+k;return b2(b,k)and q().f[I]and I end
function aC.alias(o)local j=oF[o];local dx=j and ak:get(48)[j];return dx and(At[dx[1]]or's')end
function aC.room(o)local j=oF[o];local dx=j and ak:get(48)[j];return dx and{G(dx[2]),dx[3]and a.cap(G(dx[3]))..'.'or d(-6009)}end
function aC.fitting(o,f)local j=oF[o];local dx=j and ak:get(48)[j];return dx and a.px(af.cost(f))*dx[4]//100 or 0 end
function aC.cells(b,k)local I=aC.of(b,k)if not I then return''end
local x,F=q().f[I],{}for o in x.rm:gmatch('.')do for j,dx in ipairs(ak:get(48))do if dx[1]==o then F[#F+1]=oG:sub(j,j);break end end end
return string.rep(b2(b,k).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
function aC.rooms(b,k)local I=aC.of(b,k)if not I then return end
local C,C,f,x=ac(I)local f0,al,F=f.cat=='prod',a.px(af.cost(f)),{}if x.lv<(f0 and 3 or 4)then F[1]={f0 and'Y'or'A',f0 and d(-6010)or d(-6011),ao(al*3//10*x.lv),function()return gV(I,'lv')end}end
for j,dx in ipairs(ak:get(48))do
local d1=select(2,x.rm:gsub(dx[1],''))if(dx[5]==3 or dx[5]==(f0 and 1 or 2))and w.pop(b)>=(dx[7]or 0)and a.year()>=(dx[8]or 0)and d1<dx[6]and#x.rm<2+f.jobs//10 then
F[#F+1]={oG:sub(j,j),G(dx[2]),ao(al*dx[4]//100),function()return gV(I,j)end}
end
end
return F
end
local function co(I,bm)local b,k,f=ac(I)if not f or not nR(b)then return end
local g=b.plots[k]if not bm and(w.condOf(g)<2 and not a.note(d(-6012))or not dE(a.px(af.cost(f))//20,{b.id,'biz'},true))then return end
b.plots[k]=g&~(255<<8|3<<6)|(bm and 2<<6 or 0)w.touch(b)a.note(bm and d(-6013)or d(-6014))end
local function Fg(I)local b,C,f,x=ac(I)local c=W()if not x or not nR(b)or cH(120)then return end
if x.sd==gl()or c.energy<20 then return a.note(d(-6015))end
a.st.min=a.st.min+120
x.sd=gl();c.energy=c.energy-12;x.r=L(100,x.r+3)local e=1
for D=2,4 do if qL(b,x.k,D)>qL(b,x.k,e)then e=D end end
x.hm,x.ho=gc(),e
a.note(d(-6016)..a.lower(G(ak:get(iK[f.id])[e]))..'.')end
local function jK(I,j,me)local b,k,C,x=ac(I)local qq=I
if me then qq=select(2,mq('rv'))end
local l=qq and q().f[qq].rv
if not x or cH(me and 120 or 90)or not me and(not l or not nR(b))then return end
local h,F=ak:get(me and 37 or 11)[j],{}if not dJ(h[2],{b=I,rb=qq,p=l and l.p},{t=b,i=k,f=x,r=l},F)then return end
a.st.min=a.st.min+(me and 120 or 90)if me then x.cd=gl()else l.d=gl()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
local function iR(I,j)local b,k,C,x=ac(I)local l=x and x.rv
if not l or not nR(b)or dn(j)or cH(60)then return end
a.st.min=a.st.min+60
l.d=gl()local p,i,cj=j*100//N(1,aH(b,k)*(25+l.s)//10*(l.t==2 and 125 or l.t==3 and 95 or l.t==4 and 120 or 100)//100*N(70,100-6*(l.k or 0))//100),{b=I,p=l.p},ak:get(12)if p>=100 then
aA('hero',{b.id,'biz'},j,'biz')l.m,l.u,l.sh,l.owe='gone',gl()+(130+a.rnd(80))*7,80,nil
bv(b.id,4)return a.note(cV(G(cj[2]),i))end
if p<40 then l.k=(l.k or 0)-1 end
a.note(cV(G(l.t==4 and cj[1]or p>=75 and cj[3]or p>=40 and cj[4]or cj[5]),i))end
local function EX(Q,z)local h,j=d0(Q,z)if not h then return end
a.note(d(-6017)..ao(bP({h.town,'biz'},h.v*85//100))..'.')
table.remove(Q,j)end
local function EV(I)local b,k=hy(I)local ae,aj=T.run(T.by.sell,nil,k)if not ae then return a.note(aj)end
q().f[I]=nil
s.back()end
local function hN(e,Q,x,I,aa)local u={'g'}for j,g in ipairs(Q)do local y=j+(aa or 0);u[j+1]={G(g),function()x[I]=y end,x[I]==y}end
e[#e+1]=u
end
local function f7()return{{'h',d(-6018)},{'t',d(-6019)}}end
local function vI(e,eL,ai,at,z)local x,I=mq(eL)if I then return e,I,x end
local b=E.town()
local f=af.list[af.by[z]]local al=w.cost(b,f)+w.land(b)e[#e+1]={'s',at}e[#e+1]={'b',ai,jg(b,af.by[z]),ao(al),aN(b,f)}end
ar.biz=function()local m=q()kQ(E.town())local e,r={{'h',d(-6018)}},0
local pU=eW()
if not pU[1]then e[2]={'t',d(-6020)}end
if pU[1]then
local K=0
for C,I in ipairs(pU)do local b,k=hy(I);K=K+w.yield(b,k)end
e[#e+1]={'b',d(-6021)..#pU,cF(s.go,'estates'),ao(K)..d(-1511)}end
for C,p in ipairs(m.sk)do r=r+p.v end
e[#e+1]={'b',d(-6022),cF(s.go,'biz_open')}
e[#e+1]={'b',d(-6023),cF(s.go,'biz_stake'),r>0 and ao(r)or nil}e[#e+1]={'b',d(-6024),cF(s.go,'biz_big')}return e
end
ar.biz_one=function(I)
local b,k,f,x=ac(I)if not x then return f7()end
local g,cW=b.plots[k],ak:get(51)local dG,X=w.stageOf(g),iK[f.id]and ak:get(iK[f.id])local hq,al=X and G(X[x.o])or'',a.px(af.cost(f))if x.b then hq=G(ak:get(49)[x.b][3][L(3,x.lv)])end
local e={{'h',bN(I)},{'s',w.name(b)..(hq~=''and' · '..hq or'')}}
if dG==1 then e[3]={'t',d(-6025)};return e end
e[#e+1]={'r',d(-937),ao(w.yield(b,k))..d(-1511)}
e[#e+1]={'r',d(-6026),ao(x.w or 0)}e[#e+1]={'s',d(-6027)..L(12,N(0,w.count(b,f.id)-1)*2)..'%'..(x.family and d(-6028)or'')}e[#e+1]={'r',d(-6029),w.condOf(g)..'/10'}
if dG==2 then
e[#e+1]={'b',d(-6030),cF(co,I,false),ao(al//20)}else
e[#e+1]={'s',x.m>0 and _.name(x.mp and bx(I,x.mp)or bx(I,300+x.m))..', '..ao(xH(b,k,x.m))..d(-6031)..G(cW[7][x.m])..'.'
or d(-6032)}hN(e,{{'1UH','1UH'},cW[1][1],cW[1][2],cW[1][3]},x,'m',-1)
if not(x.bl or x.tn)then e[#e+1]={'s',d(-6034)};hN(e,cW[2],x,'pm')end
if X then
e[#e+1]={'bar',d(-6035),x.r}e[#e+1]={'s',d(-6036)}
for D=1,4 do e[#e+1]={'b',(x.o==D and'[x]  'or'[  ]  ')..G(X[D])..(x.hm==gc()and x.ho==D and d(-6037)or''),function()x.o=D end}end
e[#e+1]={'b',d(-6038),cF(Fg,I)}end
if x.lv<(f.cat=='prod'and 3 or 4)then
local h=x.b and d(-6039)..G(ak:get(49)[x.b][3][x.lv+1])or d(-6040)e[#e+1]={'b',h,function()local lJ,CZ=hy(I);s.go('house',{t=lJ.id,i=CZ})end,ao(al*3//10*x.lv)}e[#e+1]={'s',d(-6041)}
end
e[#e+1]={'b',d(-6042),cF(s.go,'biz_gear',I)}local l=x.rv
if f.id~='bank'and f.id~='paper'then e[#e+1]={'b',l and l.m~='gone'and d(-6043)..l.sh..'%'or d(-6044),cF(s.go,'biz_rival',I)}end
if x.bl then
e[#e+1]={'bar',d(-6045),x.tr}e[#e+1]={'r',d(-6046),ao(x.dp)}e[#e+1]={'r',d(-6047),ao(x.dp*zJ(x)//100)}e[#e+1]={'s',d(-6048)}
hN(e,cW[3],x,'bl')end
if x.tn then
e[#e+1]={'r',d(-6049),tostring(x.cc)}e[#e+1]={'bar',d(-6050),x.r}hN(e,cW[4],x,'tn')local bo=14-(gl()-(x.cd or-99))if bo>0 then e[#e+1]={'s',d(-6051)..bo}
else
for j,h in ipairs(ak:get(37))do
local bT=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6052)..aX(em(h[2].try,{f=x})),function()jK(I,j,true)end,nil,bT=='rival'and not mq('rv')and d(-6053)or bT=='bank'and not mq('bl')and d(-6054)or nil}
end
end
end
e[#e+1]={'b',d(-6055),cF(co,I,true)}end
local mZ=w.price(b,k)*4//5
e[#e+1]={'b',d(-6056),g9(d(-6057),bN(I)..'. '..d(-6058)..ao(mZ)..d(-6059),d(-823),EV,I),
ao(mZ),W().town~=b.id and d(-6060)or nil}return e
end
ar.biz_rival=function(I)local b,k,C,x=ac(I)local l=x and x.rv
local e={{'h',d(-6061)}}if not l or l.m=='gone'then
e[2]={'t',l and d(-6062)or d(-6063)}
return e
end
local p,o,ij=bx(I,l.p),{t=b,i=k,f=x,r=l},aH(b,k)local sZ,pV=G(ak:get(51)[6][l.t])..', '..f_(l),l.m=='war'and d(-6064)or l.m=='pact'and d(-6065)or d(-6066)
e[2]={'img',100,function(u,h,n)a.Face.who(u,h,n,0.85,p);s.bold(h+104,n+4,_.name(p),20);s.text(h+104,n+34,sZ,17);s.text(h+104,n+60,pV,17)end}e[3]={'bar',d(-6067),l.sh,l.sh..'%'}e[4]={'s',d(-6068)}
local bo=14-(gl()-l.d)if bo>0 then e[5]={'s',d(-6069)..bo};return e end
for j,h in ipairs(ak:get(11))do
local m=h[2]e[#e+1]={'b',G(h[1])..'\n'..(m.pay and ao(m.pay*ij//100)or d(-6070))..' · '..(m.try and aX(em(m.try,o))or d(-6071))..d(-6072),cF(jK,I,j),nil,
(j==2 and l.m=='war'or j==5 and l.m)and d(-6073)or nil}end
e[#e+1]={'s',d(-6074)}local u={'g'}for j=1,4 do u[j+1]={ao(ij*(j*15+5)//10),cF(iR,I,ij*(j*15+5)//10)}end
e[#e+1]=u
return e
end
ar.biz_gear=function(I)local b,C,f,x=ac(I)if not x then return f7()end
local f0,al=f.cat=='prod',a.px(af.cost(f))local cR,bL=ak:get(49)[f0 and(x.b or 1)or 6][5],2+f.jobs//10
local e={{'h',d(-6042)},{'r',d(-6075),G(cR[x.g])}}
if cR[x.g+1]then e[3]={'b',d(-4042)..G(cR[x.g+1]),cF(gV,I,'g'),ao(al*15//100*x.g)}end
e[#e+1]={'s',d(-6076)..#x.rm..d(-1321)..bL..(f0 and x.lv>fU(x)and d(-6077)or'')}
for j,dx in ipairs(ak:get(48))do
local d1=select(2,x.rm:gsub(dx[1],''))if d1>0 then e[#e+1]={'s',G(dx[2])..(dx[3]and': '..G(dx[3])or'')..(d1>1 and' x'..d1 or'')}end
end
local C,k=hy(I)e[#e+1]={'b',d(-6078),function()s.go('house',{t=b.id,i=k})end}
return e
end
local function B_()aC.br=aC.br%5+1 end
ar.biz_open=function(i)local b=E.town()aC.br=aC.br or vP(b)local vO=ak:get(49)[aC.br]local e={{'h',d(-6079)},{'t',d(-6080)},
{'b',d(-6081)..G(vO[1]),B_},{'s',d(-6082)..G(vO[2])..'. '..(w.count(b,rs[aC.br])>0 and d(-6083)or d(-6084))..d(-6085)}}
for M,f in ipairs(af.list)do
if f.cap==0 and not f.pub and(f.cat~='civic'or f.id=='paper')and f.id~='church'and f.id~='offices'and(f.from or 0)<=a.year()then
local al=w.cost(b,f)+w.land(b)e[#e+1]={'b',G(f.name),jg(b,M,i and i.at),ao(i and i.at and w.cost(b,f)or al),aN(b,f)}
end
end
return e
end
ar.biz_big=function()local m=q()kQ(E.town())local e={{'h',d(-6086)},{'t',d(-6087)}}
local C,I,x=vI(e,'bl',d(-6088),d(-6089),'bank')
if I then e[#e+1]={'b',d(-5236)..' · '..w.name((hy(I))),cF(s.go,'biz_one',I),ao(x.dp)}end
C,I,x=vI(e,'tn',d(-6090),d(-6091),'paper')
if I then e[#e+1]={'b',d(-6092)..' · '..w.name((hy(I))),cF(s.go,'biz_one',I),d(-6093)..x.cc}end
return e
end
ar.biz_stake=function()local m=q()local e={{'h',d(-6023)}}
if not m.sk[1]then e[2]={'t',d(-6094)}end
for C,p in ipairs(m.sk)do
e[#e+1]={'t',G(ak:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and _.name(p.fr)..' · 'or'')..d(-6095)..ao(p.p)..d(-6096)..ao(p.v)..d(-6097)..ao(p.dv)}e[#e+1]={'b',d(-6098),g9(d(-6099),d(-6100),d(-823),EX,m.sk,p.id),ao(p.v*85//100)}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'1U2','1U2'},'biz'}s.spotMore[#s.spotMore+1]=function(e,b,k)if b2(b,k)and w.stageOf(b.plots[k])~=1 and Z(b.id*1000+k)then
e[#e+1]={'b',d(-6101),cF(s.go,'biz_one',b.id*1000+k)}
end
end
end
do
local a=Sim
local d,s,w,E,J,af,am,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local ar,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local AH={townhall=true,court=true,police=true}
E.CAUSE.doom={'1VM','1VM'}local ih=a.data(1109,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aG=a.data(1140,7,7,nil)local fc=a.data(1147,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local ev=a.data(1164,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function W()return a.st.hero end
local function eI()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=eI
local function Z(z)local o=eI();local l=o.t[z];if not l then l={};o.t[z]=l end;return l end
local function bc(bz,aL,...)if a.Press then a.Press.note('town',bz,aL,...)else a.news(bz,aL,...)end end
local function bv(z,j)if j and j~=0 then return a.Self.fame(z,j)end
local c=W()return c.fame and c.fame[z]or 0
end
local function eJ(b)local g=w.pop(b);return g<150 and 1 or g<600 and 2 or g<2000 and 3 or g<6000 and 4 or 5 end
local function jW(b)return V((b.emp or 0)*35,2000,2000000)end
local function ca(b,j)local y,m=(j<0 and-j or j)*jW(b)//100,1
while y//m>=100 do m=m*10 end
return(y+m//2)//m*m*(j<0 and-1 or 1)end
local function kv(b,j,aN)a.pay(b.biz>=j and{b.id,'biz'}or'world','hero',j,aN or'gift')end
local function gY(b,j,aN,av)j=L(j,N(0,W().cash));a.pay('hero',{b.id,av or'folk'},j,aN or'gift');return j end
local function aX(g)return g>=80 and d(-5122)or g>=60 and d(-5123)or g>=40 and d(-306)or g>=20 and d(-6458)or d(-6459)end
local function fe(z,ew,bJ)
if a.Games and a.Games[z]then return a.Games[z](ew,bJ)end
bJ(V(35+E.q(ew and ew.q or 5)*10+a.rnd(30),0,100))end
local function hH(M,z,K,bz)if a.Law and a.Law.crime then return a.Law.crime(M,z,K)end
local j=gY(a.st.towns[z],K,'fine','gov')
E.fx({mood=-20})a.news({'1Jn','1Jn'},0,bz,a.money(j))end
local function m1(aF,dq,k8)local c=W()if a.st.min+aF>a.DAY then return d(-466)end
if dq and c.energy<dq then return d(-467)end
if k8 and c.cash<k8 then return a.F(d(-256),a.money(k8))end
end
local function gj(aF,dq)a.st.min=a.st.min+aF;if dq then W().energy=W().energy-dq end end
function U.mayor(b)local q=a.st
local c=q.hero
if c and c.mayor==b.id then return E.name(c)end
local l=q.civ and q.civ.t[b.id]l=a.hash(q.seed,b.id+(l and l.e or 0)*977,77)local g={f=false,n=l%12+1,s=l//12%16+1,age=52}return _.name(g),g
end
local function m7(b)local l=Z(b.id);l.e=(l.e or 0)+1;l.kv,l.no=nil,nil end
local function ch(b)return a.hash(a.st.seed,J.natOf(b),971)%10+1 end
local l5={well={{'0Hb','0Hb'},clean=3,care=1},water={{'1ay','1ay'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1az','1az'},safe=4,econ=6},gift={{'1a+','1a+'},care=3,build='clinic'},coop={{'1a-','1a-'},econ=8,care=1,build='workshop'},}function U.projectName(z)return a.T(l5[z][1])end
function U.project(b,z,al)
local j1=l5[z]if not j1 or b.projects and b.projects[z]then return d(-6464)end
local hD=U.scales(b)if j1.build and not(z=='gift'and w.has(b,'heal1'))then
local ac
for k,g in ipairs(b.plots)do
if g==0 or w.ownerOf(g)~=2 and w.stageOf(g)==2 and w.condOf(g)==0 then ac=k;break end
end
if not ac or not w.build(b,af.by[j1.build],true,z=='coop'and 0 or 1,ac)then
return d(-6465)end
b.plots[ac]=w.setCond(b.plots[ac],10)if a.TownArt then a.TownArt.forget()end
end
b.projects=b.projects or{}b.projects[z]=true
w.touch(b)a.Legacy.project(b,z,hD,al)a.news({'1b2','1b2'},0,w.pair(b),j1[1])end
function U.localBonus(b,I)local j=0
for z in pairs(b.projects)do
local j1=l5[z]if j1 then j=j+(j1[I]or 0)end
end
local b1=(b.projects.untilDay or 0)-a.st.day
if b1>0 then j=j-(I=='econ'and 40 or 3)*b1//(5*336)end
return j
end
local function iD(b,mN)local o=w.scan(b)local gm=a.st.day//7
if not mN and o.cvw==gm then return o.cv end
local j,bA=o.n,N(o.res,1)local function b6(z)return(j[af.by[z]]or 0)+(mN and l5[mN].build==z and 1 or 0)end
local function l(f)return a.hash(a.st.seed,b.id,f,3020)%3 end
local r,t=w.labour(b)
local zz=r>0 and(r-t)*10//r or 0
local v={care=1+L(6,(b6('clinic')*3+b6('hospital')*40)*400//bA)+L(1,b6('pharmacy'))+L(1,b6('hospital'))+l(1)//2,clean=6+L(1,b6('bath'))+L(1,b6('park'))-L(3,o.prod*5//N(o.jobs,1))-(bA>3000 and 1 or 0)+l(2)-1,
safe=3+L(4,b6('police')*8*500//bA)+L(1,b6('fire'))+(bA<300 and 2 or 0)-zz//2+l(3),road=3+(w.rail(b)and 2 or 0)+L(1,b6('depot'))+#b.cells//2+l(4)}local lq=a.Towns and a.Towns.lean(b)or 0
v.safe,v.care=v.safe-lq,v.care-lq//2
if a.Rules then a.Rules.scales(b,v)end
local gS=a.st.civ
if gS then
local X=gS.of
if X and X.c==b.id then
for f,lt in pairs(X.b)do if v[f]then v[f]=v[f]+(lt-100)//34 end end
for f,i in pairs(X.acts or{})do if v[f]then v[f]=v[f]+i[1]end end
end
if gS.hits[b.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for C,u in ipairs(gS.gw)do if u.c==b.id and u.e and(u.q or 10)>=4 then local bI=fc:get(u.k);if bI[7]then v[bI[7]]=v[bI[7]]+bI[8]end end end
end
if b.projects then
for C,f in ipairs({'care','clean','safe'})do v[f]=v[f]+U.localBonus(b,f)end
end
for f,y in pairs(v)do
local g7=b.service and(b.service[f]or 0)>gm and 1 or 0
v[f]=V(y+g7+(mN and l5[mN][f]or 0),1,10)end
v.un=zz
if not mN then o.cv,o.cvw=v,gm end
return v
end
U.scales=iD
local function pq(b)local o=w.scan(b)local gm=a.st.day//7
if o.ecw==gm then return o.ec end
if a.Towns and a.Towns.gone(b)then o.ec,o.ecw=4,gm;return 4 end
local r,t=w.labour(b)local m=44+(r>0 and t*16//r or 16)+(w.rail(b)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+b.id*37+a.year()//2*13)%41-20
local gS=a.st.civ
if gS then
if gS.hits and gS.hits[b.id]then m=m-26 end
for C,u in ipairs(gS.gw or{})do if u.c==b.id and(u.q or 10)>=4 then m=m+(u.e and fc:get(u.k)[6]or 7)end end
end
if b.projects then m=m+U.localBonus(b,'econ')end
o.ec,o.ecw=m>=66 and 1 or m>=51 and 2 or m>=39 and 3 or 4,gm
return o.ec
end
U.econ=pq
local m9=w.wage
function w.wage(b,aH)local t=pq(b);return m9(b,aH)*(t==1 and 118 or t==3 and 88 or t==4 and 75 or 100)//100 end
local function ze(b)local b3,h5=ch(b),iD(b).safe
if b3>=8 or h5>=9 or W().mayor==b.id then return false end
local l=a.st.civ and a.st.civ.t[b.id]return a.hash(a.st.seed,b.id*61+(l and l.e or 0),972)%60+(8-b3)*5+(8-h5)*3>=44
end
local function zN(b,v)
local j,m=b.wardBase or#b.cells,a.st.seed
if j<2 then return 0 end
local l=a.hash(m,b.id,981)%100<45 and 1 or 2+a.hash(m,b.id,982)%(j-1)local g=(l+a.hash(m,b.id,983)%(j-1))%j+1
return v==l and 1 or v==g and-1 or 0
end
function U.ward(b,v)if v==1 then return d(-6467)end
local l=zN(b,v)return a.T(ev:get(l>0 and'rich'or l<0 and'poor'or'fair')[(a.hash(a.st.seed,b.id,984)%6+v)%6+1])end
local function zM(b,v)local K,j,og,qD,sK,x9,qv=0,0,0,0,0,0,0
for k=(v-1)*36+1,L(#b.plots,v*36)do
local g=b.plots[k]
local f=af.list[g&63]if f then
local a0=w.condOf(g)if a0==0 then og=og+1 else K,j=K+a0,j+1 end
if a0>0 and w.stageOf(g)==0 then
if af.retail(f)or f.id=='school'or f.id=='hospital'or f.id=='clinic'or f.id=='bank'or f.id=='post'then qv=qv+1 end
if f.cat=='prod'and f.jobs>=8 then qD=qD+1 elseif f.id=='park'then sK=1 elseif f.id=='police'then x9=1 end
end
end
end
local ck=iD(b)local iG=V(3+eJ(b)+L(3,b.folk//N(w.pop(b),1)//400)-ck.un//3+zN(b,v)*3+sK-(qD>=3 and 1 or 0)-(og>=8 and 2 or og>=4 and 1 or 0),1,10)
local pd=V(ck.clean+sK*2-qD-og//3,1,10)local h5=V(ck.safe+(iG-5)//2+x9,1,10)return{clean=pd,services=qv,prestige=V((iG+pd+h5+L(10,qv*2))//4,1,10),wealth=iG,cond=j>0 and K//j or 1,safe=h5}
end
U.wardInfo=zM
ar.wards=function()local b=E.town()local e={{'h',a.F(d(-6468),w.name(b))}}for v=1,#b.cells do
local A=zM(b,v)e[#e+1]={'b',U.ward(b,v),function()s.openWard(v)end,d(-6469),keep=6}
e[#e+1]={'bar',d(-6470),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-6471),A.cond*10,A.cond}e[#e+1]={'bar',d(-6472),A.safe*10,A.safe}e[#e+1]={'bar',d(-6473),A.clean*10,A.clean}e[#e+1]={'bar',d(-6474),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-6475),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-6476)}
e[#e+1]={'b',d(-6477),function()s.home('place')end}return e
end
local function iz()local o=a.st.civ;return o and o.of end
local function pe()local B=W().job
local f=B and w.at(a.st.towns[B.town],B.plot)return f and f.id=='townhall'and B or nil
end
local function Bg(y)local X,o=iz(),eI();if X then X.susp=V(X.susp+y,0,100)else o.dirt=V(o.dirt+y,0,100)end end
local function zY(z)for C,u in ipairs(eI().gw)do if u.c==z and not u.e then return u end end end
local hj
local function aK(u,j)
u.p=N(0,u.p+j)if u.p>=fc:get(u.k)[2]*10 and not u.e then hj(u)end
end
local function jk()local o=eI()local gy=o.hunt
if not gy then return 0 end
o.hunt=nil
return gY(a.st.towns[gy[4]],gy[2],'seized','gov')end
local qo
local z2={keep=function()eI().keep=a.st.day end,
warn=function()eI().warn=true end,clear=function(i)local p=eI().hits[i.c];if p then p.left=N(1,p.left-6)end end,loot=function(i,b)local j=L((6+a.rnd(24))*P,N(0,b.folk))a.pay({b.id,'folk'},'hero',j,'loot')if a.rnd(4)==1 then hH('loot',b.id,60*P,{'1bE','1bE'});return a.F(d(-6479),a.money(j))end
return a.F(d(-6480),a.money(j))end,folder=function(i,b)if ze(b)and a.rnd(2)==1 then
m7(b);bv(b.id,4)return d(-6481)
end
end,save=function(i,b)bc({'1bI','1bI'},b.id)end,raze=function(i,b)qo(b,i.i,i.k)end,hpay=function(i)local o=eI()local gy=o.hunt
if not gy then return end
local j=L(N(0,W().cash),gy[2]//5)
a.pay('hero','world',j,'bribe')if j>=gy[2]//10 then o.hunt=nil;return a.money(j)..d(-6483)end
gy[3]=a.st.day+30
return a.money(j)..d(-6484)
end,hgive=function()local j=jk();return a.F(d(-6485),a.money(j))end,}local function ba()local p=a.st.scenes;local t=p and p[1];return t and ih:get(t.id),t and t.a end
local function hy(i)return a.st.towns[i and i.c or W().town]end
local function aM(y,i)local m=a.T(y)if not m:find('[{$]')then return m end
local b=hy(i)m=m:gsub('{?%$%d+}?',function(A)local j=tonumber(A:match('%d+'));return a.money(A:sub(1,1)=='{'and ca(b,j)or j*P)end)return(m:gsub('{(%a)}',function(f)if f=='c'then return w.name(b)end
if f=='m'then return i.s and a.money(i.s)or a.T(ev:get('new')[i.k or 1])end
return i.w and a.T(fc:get(i.w)[1])or a.T(af.list[af.by.park].name)end))end
local function dJ(an,i)local c,o,b=W(),eI(),hy(i)local X,F=o.of,{}local function aB(bz,y)F[#F+1]=a.T(bz)..' '..(type(y)=='number'and(y>0 and'+'or'')..y or y)..'.'end
a.Self.apply(an,{as={cash='_',pay='_'},why='work',town=b})for f,y in pairs(an)do
if f=='cash'then if y>0 then kv(b,y*P)else gY(b,-y*P)end
elseif f=='treas'then
y=ca(b,y)if y>0 then a.pay('world',{b.id,'gov'},y,'grant')else y=-L(-y,N(0,b.gov));a.pay({b.id,'gov'},{b.id,'folk'},-y,'works')end
aB({'0Ez','0Ez'},(y>0 and'+'or'-')..a.money(y>0 and y or-y))elseif f=='kick'then y=ca(b,y);kv(b,y,'bribe');if X then X.took=X.took+y end
elseif f=='appr'then if X then X.appr=V(X.appr+y,0,100);aB({'1bM','1bM'},y)end
elseif f=='susp'or f=='dirt'then Bg(y);if y>0 then F[#F+1]=d(-6487)end
elseif f=='votes'then if o.camp then o.camp.pts=o.camp.pts+y;aB({'1bO','1bO'},y)end
elseif f=='honor'then o.honor=N(0,o.honor+y)elseif f=='pay'then local B=pe();if B then B.plus=(B.plus or 0)+E.pay(b,B.tier,B.plot)*y//100 end
elseif f=='work'then local u=zY(b.id);if u then aK(u,y*10)end
elseif f=='e'then c.energy=N(0,c.energy-y)end
end
local m=an.act and z2[an.act](i,b)if m then F[#F+1]=m end
return table.concat(F,' ')end
local function ge(k)return{function(i)local v=ba();return aM(v.o[k][1],i)end,function(i)local v=ba()local D=v.o[k]
local an,at=D[2],D[3]local fo=an.q and a.rnd(100)>V(an.q[2]+E.q(an.q[1])*8,5,95)or an.w=='susp'and(iz()and iz().susp or 0)>20
or an.w=='novet'and not(W().vet or W().army)if fo then local c=W();if an.e then c.energy=N(0,c.energy-an.e)end;an,at=D[4],D[5]end
local m=dJ(an,i)return(m..' '..(at and aM(at,i)or'')):gsub('^ ','')end,can=function(i)local v=ba()local an,c=v and v.o[k]and v.o[k][2],W()if not an then return end
if an.e and c.energy<an.e+4 then return d(-467)end
if an.c and c.cash<an.c*P then return a.F(d(-256),a.money(an.c*P))end
end}end
local AD={ge(1),ge(2),ge(3),ge(4)}local oH={t=function(i)local v=ba();return a.T(v.t or aG:get(i.k)[1])end,x=function(i)local v=ba();return aM(v.x or aG:get(i.k)[2],i)end,o=setmetatable({},{__index=function(C,k)local v=ba();return v and v.o[k]and AD[k]or nil end})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do am.def(z,oH)end
local gf=0
local function xW(e,gA)s.pad(e,gA//100,function()return gf//100 end,function(y)gf=y*100 end)end
local function g9(bN,at,aR,a5)s.ask(bN,at,aR,a5)end
local function pl(b)return(50+eJ(b)*35)*P end
local function FW(b)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(b))or false end
local function BO(b)local c=W()local bT=(c.vet or c.army)and 35 or 45
return{{d(-6489),c.edu>=1},{a.F(d(-6490),bv(b.id),bT),bv(b.id)>=bT},{d(-6491),c.shifts>=156},{d(-6492),c.home~=nil and c.home.town==b.id},
{d(-6493),not(c.traits and c.traits.record)},{d(-6494),not FW(b)},{a.F(d(-6495),a.money(pl(b))),c.cash>=pl(b)}}end
local function tz(b)local c,o=W(),eI()local pF=0
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel>=50 and pF<5 then pF=pF+1 end end
local bs=V(bv(b.id)*2//5+c.edu*5+(E.q(5)+5)*2+c.skill//12+pF*3-((c.traits and c.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local l=o.t[b.id]
return bs*100//(bs+42+a.hash(a.st.seed,b.id+(l and l.e or 0),78)%33)end
local function iY(bz)local o,c=eI(),W()o.camp=nil
local X=o.of
if not X then return end
o.of,c.mayor,o.run=nil,nil,a.st.day
m7(a.st.towns[X.c])bc(bz,0)a.note(a.T(bz))
end
local function FU(o,dZ)local c,b=W(),a.st.towns[dZ.c]o.camp,o.run=nil,a.st.day
if c.town~=dZ.c then bc({'1bW','1bW'},0);return end
o.camp=dZ
local jZ=V(tz(b)+a.rnd(11)-6,8,94)
o.camp=nil
if jZ<51 then
bv(b.id,5)bc({'1bX','1bX'},0,jZ)return
end
if c.job then E.lose({'1bY','1bY'})end
m7(b)c.mayor=b.id
o.of={c=b.id,left=48,appr=V(jZ+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}bc({'1bZ','1bZ'},0,jZ,w.pair(b))end
ar.hall=function()
local q,c,o=a.st,W(),eI()local b=E.town()if c.mayor==b.id then return ar.office()end
local e={{'h',d(-5038)..' · '..w.name(b)}}if not w.has(b,'office')then
local z=J.nearest(b.id,'office')e[2]={'t',d(-6500)
..(z and' '..w.name(q.towns[z])..'.'or'')}return e
end
local ai,av=U.mayor(b)local x=bv(b.id)e[#e+1]={'img',100,function(u,h,n)a.Face.who(u,h,n,0.8,av)s.bold(h+100,n+12,d(-1899)..ai,20)s.text(h+100,n+44,d(-6501),16);s.text(h+100,n+64,d(-6502),16)
end}e[#e+1]={'bar',x<0 and d(-404)or d(-6503),x<0 and-x or x}e[#e+1]={'bar',d(-6504),tz(b)}e[#e+1]={'b',d(-6505),function()gj(120,10);o.sp=q.day
fe('speech',{town=b.id,q=5},function(bs)if c.skill<60 then c.skill=c.skill+1 end
a.note(a.F(d(-6506),bv(b.id,2+bs//12)))end)end,d(-6507),o.sp==q.day and d(-6508)or m1(120,10)}
local rz=(18+eJ(b)*8)*P
e[#e+1]={'b',d(-6509),function()o.ad=q.day;gY(b,rz,'ads','biz')a.note(a.F(d(-6510),bv(b.id,12)))
end,a.money(rz),o.ad and q.day-o.ad<3 and d(-6511)or m1(0,nil,rz)}local dZ=o.camp
if dZ and dZ.c==b.id then
e[#e+1]={'t',a.F(d(-6512),N(0,dZ.day-q.day))}
else
local Q=BO(b)local aj=dZ and d(-6513)or c.mayor and d(-6514)or o.run and q.day-o.run<168 and a.F(d(-6515),168-q.day+o.run)
for C,f in ipairs(Q)do if not aj and not f[2]then aj=d(-6516)..f[1]..'.'end end
e[#e+1]={'b',d(-6517),function()g9(d(-6518),a.F(d(-6519),tz(b)),d(-6520),function()gY(b,pl(b),'deposit','gov')o.run,o.camp=q.day,{c=b.id,day=q.day+28,pts=0,deb=q.day+12}
bc({'1bv','1bv'},0,_.pairs(av))end)end,d(-6522)..a.money(pl(b)),aj or nil}e[#e+1]={'s',d(-6523)}
for C,f in ipairs(Q)do e[#e+1]={'s',(f[2]and'+ 'or'- ')..f[1]}end
end
local u={'g',{d(-6524),s.link('work')},{d(-6525),function()gf=0;s.go('cvsum','gift')end},{d(-6526),s.link('great')}}
if pe()then u[#u+1]={d(-6527),s.link('stance')}end
e[#e+1]=u
return e
end
local l2={{'care',{'1H0','1H0'},24,3,'clinic hospital'},{'edu',{'1H1','1H1'},20,2,'school college university'},{'safe',{'1H2','1H2'},18,2,'police fire'},{'clean',{'1H3','1H3'},16,2},
{'road',{'0D9','0D9'},10,1},{'social',{'1c0','1c0'},12,3},{'keep',{'1c1','1c1'},8,1,'townhall post court club library stadium park station depot'}}local function sr(b,du)if not du[5]then return true end
for z in du[5]:gmatch('%S+')do if w.count(b,z)>0 then return true end end
return false
end
function U.keep(b,f)local X=a.st.civ and a.st.civ.of
if not(X and X.c==b.id)then return end
for C,du in ipairs(l2)do
if du[5]and(' '..du[5]..' '):find(' '..f.id..' ',1,true)then return X.b[du[1]]or 100,a.T(du[2])end
end
end
local function s4(b,X,du)return sr(b,du)and jW(b)*92//100*du[3]//100*(X.b[du[1]]or 100)//100 or 0 end
local function vR(b,X)local j=0
for C,du in ipairs(l2)do
if sr(b,du)then j=j+du[4]*((X.b[du[1]]or 100)-100)//10 elseif du[1]=='care'or du[1]=='edu'then j=j-5 end
end
return j
end
local function qu(b)return a.wx(m9(b,1240))end
U.salary=qu
local b5,zc,nn=1,'office',{office=1,great=1}local function zG(I)zc,b5=I,nn[I]or 1 end
function U.tab(j,I)nn[I or'great']=j end
local function h9(cW)return s.tabs(cW,b5,function(f)b5=f;nn[zc]=f end)end
local function yJ(e,b)local v=iD(b)e[#e+1]={'bar',d(-6530),v.care*10,v.care}e[#e+1]={'bar',d(-6473),v.clean*10,v.clean}e[#e+1]={'bar',d(-6531),v.safe*10,v.safe}e[#e+1]={'bar',d(-841),v.road*10,v.road}
end
local function vX(e,b)local o,ck=w.scan(b),iD(b)local bA=o.res
local function l(f,j)return a.hash(a.st.seed,b.id,f,3021)%j end
local p1=V(b.folk//N(bA,1)//15-ck.un*3,0,100)local tA=bA*V(52-p1*9//20+ck.un*4,4,82)//100
local yC=L(bA-tA,bA*(15+p1*3//2)//1000)
local fq,ay=bA*(140+l(1,82)+p1*2//5)//1000,bA*(105+l(2,85))//1000
e[#e+1]={'r',d(-6532),fq..' / '..ay}e[#e+1]={'r',d(-6533),a.F(d(-6534),tA,bA-tA-yC,yC)}
e[#e+1]={'r',d(-6535),a.F(d(-6536),(bA-fq-ay)*(8+p1//10+ck.care*2//5)//1000,bA*(4+(10-ck.care)*4//5+(10-ck.clean)*2//5)//1000)}local cp=a.st.civ and a.st.civ.pop and a.st.civ.pop[b.id]
if cp and cp~=bA then e[#e+1]={'r',d(-6537),(bA>cp and d(-6538)or d(-6539))..(bA>cp and bA-cp or cp-bA)}end
end
local z8={{'care',{'1cC','1cC'},220},{'clean',{'1cD','1cD'},190},{'safe',{'1cE','1cE'},190}}
ar.office=function()zG('office')local q,c,o=a.st,W(),eI()local X=o.of
local b=X and q.towns[X.c]if not X or c.town~=X.c then return{{'h',d(-6543)},{'t',d(-6544)}}end
local e={{'h',d(-6545)..w.name(b)},{'s',a.F(d(-6546),a.money(b.gov),X.appr)},h9({d(-6547),d(-6548),d(-770),d(-949)})}
if b5==1 then
local K=0
for C,du in ipairs(l2)do
local lt,al=X.b[du[1]]or 100,s4(b,X,du)K=K+al
if sr(b,du)then
e[#e+1]={'slide',a.T(du[2])..' · '..a.money(al),lt//5+1,31,function(y)y=(y-1)*5
if y==lt then return end
X.b[du[1]]=y
if y<lt then X.appr=N(0,X.appr-((lt-y)*2+24)//25)end
w.touch(b)end,lt..'%','0%','150%'}else e[#e+1]={'r',a.T(du[2]),d(-6549)}end
end
e[#e+1]={'slide',d(-6550),X.tax-3,17,function(y)y=y+3
if y==X.tax then return end
if X.tday==q.day then a.note(d(-6551));return end
local v=y-X.tax
X.tax,X.tday=y,q.day
X.appr=V(X.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-6552),y,X.appr))end,X.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-6553),a.Towns.ntax(b))}end
local zg=a.Towns and a.Towns.taxes and a.Towns.taxes(b,X.tax)or jW(b)*X.tax//10
e[#e+1]={'s',a.F(d(-6554),a.money(zg),a.money(K),a.money(zg-K))}
if a.Towns then a.Towns.ledger(e,b)end
local i8=vR(b,X)e[#e+1]={'s',a.F(d(-6555),i8)}
elseif b5==2 then
for M,f in ipairs(af.list)do
if f.pub and f.from<=a.year()and f.pop<=w.pop(b)*2 and f.need==nil then
local d1,al=w.count(b,f.id),w.cost(b,f)e[#e+1]={'b',a.T(f.name),function()s.go('project',{t=b.id,kinds={f.id},who='gov'})end,(d1>0 and d(-6556)..d1..' · 'or'')..a.money(al),b.gov<al and d(-6557)or nil}
end
end
local c1,mZ=0,{}for k,g in ipairs(b.plots)do
if g&63==0 then c1=c1+1
elseif w.ownerOf(g)==0 and w.stageOf(g)~=1 and(w.condOf(g)==0 or w.stageOf(g)==2)and not(a.Hall and a.Hall.razing(b,k))then mZ[#mZ+1]=k end
end
e[#e+1]={'h',d(-6558)}
e[#e+1]={'s',a.F(d(-6559),c1)}
for C,k in ipairs(mZ)do
local f,g=w.at(b,k)local K=w.price(b,k)e[#e+1]={'b',a.T(f.name)..(w.condOf(g)==0 and d(-6560)or d(-6561)),function()s.ask(d(-6562),a.T(f.name)..' · '..a.money(K)..d(-6563),d(-5307),function()
if b.gov<K then return d(-6564)end
a.pay({b.id,'gov'},{b.id,'folk'},K,'land')b.plots[k]=b.plots[k]&~(3<<16)|1<<16
w.touch(b)return d(-6565)
end)end,a.money(K),b.gov<K and d(-6564)or nil}end
e[#e+1]={'s',d(-6566)}
for C,v in ipairs(z8)do
local al=ca(b,v[3])local i=X.acts and X.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()X.acts=X.acts or{}X.acts[v[1]]={L(4,(i and i[1]or 0)+2),24}a.pay({b.id,'gov'},{b.id,'folk'},al,'works')X.appr=V(X.appr+(v[1]=='safe'and-2 or 4),0,100)
w.touch(b)a.note(a.T(v[2])..' '..iD(b)[v[1]]..'/10 · -'..a.money(al)..d(-6567))end,a.money(al),b.gov<al and d(-6557)or i and i[2]>22 and d(-6568)or nil}
end
e[#e+1]={'g',{d(-6477),function()s.home('place')end},{d(-6569),s.link('city')}}elseif b5==3 then
e[#e+1]={'bar',d(-6486),X.appr}e[#e+1]={'s',a.F(d(-6570),X.left,a.money(qu(b)),X.terms+1)}
e[#e+1]={'b',d(-6571),function()gj(180);X.meet=q.day;X.appr=L(100,X.appr+4);E.fx({mood=-2})a.note(d(-6572))
end,d(-6573),X.meet and q.day-X.meet<7 and d(-6574)or m1(180)}e[#e+1]={'b',d(-6575),function()gj(120);X.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-6576));return end
local j=ca(b,120+eJ(b)*110)a.pay('world',{b.id,'gov'},j,'grant')a.note(a.F(d(-6577),a.money(j)))
end,d(-6578),X.grant and q.day-X.grant<84 and a.F(d(-6579),84-q.day+X.grant)or m1(120)}e[#e+1]={'b',X.debt>0 and d(-6580)..a.money(X.debt)or d(-6581)..a.money(ca(b,600)),function()
X.debt,X.dw=ca(b,690),ca(b,24)a.pay('world',{b.id,'gov'},ca(b,600),'loan')a.note(a.F(d(-6582),a.money(X.dw)))end,nil,X.debt>0 and a.F(d(-6583),a.money(X.dw or 0))or nil}
e[#e+1]={'g',{d(-6584),function()gf=0;s.go('cvsum','steal')end},{d(-6585),s.link('flee')},{d(-6525),function()gf=0;s.go('cvsum','gift')end},{d(-6527),s.link('stance')},
{d(-6586),function()g9(d(-6587),d(-6588),d(-6589),function()iY({'1c+','1c+'});s.home('hero')end)end},
{d(-6526),s.link('great')}}e[#e+1]={'s',d(-6591)}else
yJ(e,b)
local r,t=w.labour(b)e[#e+1]={'r',d(-952),tostring(w.pop(b))}e[#e+1]={'r',d(-6592),tostring(r-t)}e[#e+1]={'r',d(-6593),tostring(w.scan(b).shops)}vX(e,b)e[#e+1]={'g',{d(-6477),function()s.home('place')end},{d(-6594),s.link('city')}}
end
return e
end
local function Fk(b,X,j)local br=j*100//N(1,b.gov)a.pay({b.id,'gov'},'hero',j,'theft')X.took=X.took+j
X.susp=L(100,X.susp+V(6+br*3//2,7,100))E.fx({mood=-2-br//14})if br>=30 then X.appr=N(0,X.appr-br//5)end
bc({'1d3','1d3'},0,a.money(j))return a.T(ev:get('steal')[br>=80 and 4 or br>=30 and 3 or br>=5 and 2 or 1])end
local wM
ar.cvsum=function(A)local q,c,o=a.st,W(),eI()local b=E.town()local X=o.of
local e
if A=='steal'then
if not X or X.c~=b.id then return{{'h',d(-6596)},{'t',d(-6597)}}end
local t8=N(0,b.gov)e={{'h',d(-6596)},{'s',d(-6598)..a.money(t8)},
{'t',X.took>0 and a.F(d(-6599),a.money(X.took))or d(-6600)}}
xW(e,t8)local br=gf*100//N(1,t8)e[#e+1]={'s',gf<1 and' 'or br>=50 and d(-6601)or br>=15 and d(-6602)or br>=3 and d(-6603)or d(-6604)}
e[#e+1]={'b',d(-6605)..a.money(gf),function()local j=gf
g9(d(-6605)..a.money(j)..'?',d(-6606),
d(-5261),function()gf=0;return Fk(b,X,L(j,N(0,b.gov)))end)end,nil,gf<1 and d(-766)or nil}else
local u=A=='great'and wM
e={{'h',u and a.T(fc:get(u.k)[1])or d(-6607)},{'s',d(-6608)..a.money(c.cash)},
{'t',u and d(-6609)or d(-6610)}}
xW(e,N(0,c.cash))e[#e+1]={'b',d(-6611)..a.money(gf),function()local j=gf
gf=0
if u then
a.pay('hero',{u.c,'biz'},j,'works')u.me=u.me+j//(40*P)aK(u,j*10//ca(q.towns[u.c],100))a.note(d(-6612))
else
a.pay('hero',{b.id,'gov'},j,'gift')local l=Z(b.id)l.g=L(1000000000,(l.g or 0)+j)bv(b.id,V(j*12//jW(b),1,20))if X and X.c==b.id then X.appr=L(100,X.appr+V(j*4//jW(b),0,6))end
a.note(j*2>=jW(b)and d(-6613)or d(-6614))
end
s.back()end,nil,gf<1 and d(-766)or nil}end
return e
end
local function wW(b)local aq={}for z,p in ipairs(a.st.towns)do
if p.nat~=b.nat then
local v=J.dist(b.cells[1],p.cells[1])local D=aq[p.nat or 1]if not D or v<D[2]then aq[p.nat or 1]={z,v}end
end
end
local F={}for C,D in pairs(aq)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for f=4,#F do F[f]=nil end
return F
end
local nJ,sw=1,1
local function sv(X,f)return V(({66,84,78})[f]+(E.q(3)+E.q(6))*3-X.susp*({35,20,75})[f]//100,5,95)end
local function c7(b,f)return f==1 and qu(b)*3 or f==2 and N(50*P,W().cash//6)or 0 end
local function Cz(b,X,au,f)local c,o=W(),eI()local hx=X.took
local p=a.st.towns[au]gj(L(240,a.DAY-a.st.min))a.pay('hero','world',L(c.cash,c7(b,f)),'fare')
E.fx({mood=-8})local ae=a.rnd(100)<=sv(X,f)if ae then
iY({'1dN','1dN'})bv(b.id,-60)if c.home and not c.home.own then c.home=nil end
c.town,c.seen[au]=au,true
if hx>0 then o.hunt={J.natOf(b),hx,a.st.day+25+a.rnd(40),b.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(b),hx,0,b.id}jk()iY({'1dO','1dO'})
bv(b.id,-40)end
hH(hx>0 and'embezzle'or'flight',b.id,ae and hx or 0,hx>0 and{'1dP','1dP'}or{'1dQ','1dQ'})s.home('place')if not ae then return a.T(ev:get('way')[f][3])end
return a.F(d(-6619),w.name(p),J.natName(J.natOf(p)))end
ar.flee=function()local c,X=W(),iz()
local b=E.town()local e={{'h',d(-6585)}}if not X or X.c~=b.id then e[2]={'t',d(-6620)};return e end
e[2]={'s',a.F(d(-6621),a.money(c.cash),a.money(X.took))}
local Q=wW(b)if#Q==0 then e[3]={'t',d(-6622)};return e end
if nJ>#Q then nJ=1 end
e[#e+1]={'t',d(-6623)}
local u={'g'}for f,D in ipairs(Q)do local p=a.st.towns[D[1]];u[#u+1]={w.name(p)..', '..J.natName(J.natOf(p)),function()nJ=f end,nJ==f}end
e[#e+1]=u
e[#e+1]={'t',d(-6624)}local zR=ev:get('way')for f=1,3 do
local x=c7(b,f)e[#e+1]={'b',(sw==f and'[x] 'or'[  ] ')..a.T(zR[f][1]),function()sw=f end,x>0 and a.money(x)or d(-3681)}
e[#e+1]={'s',a.T(zR[f][2])..' '..d(-6625)..aX(sv(X,f))..'.'}end
local au,f=Q[nJ][1],sw
e[#e+1]={'b',d(-6626),function()g9(d(-6627),w.name(a.st.towns[au])..'. '..a.F(d(-6628),aX(sv(X,f))),
d(-6626),function()return Cz(b,X,au,f)end)end,nil,c.cash<c7(b,f)and a.F(d(-256),a.money(c7(b,f)))or nil}return e
end
ar.stance=function()local o,b=eI(),E.town()local X,B=o.of,pe()
local e={{'h',d(-6527)}}if not X and not B then e[2]={'t',d(-6629)};return e end
local Q=ev:get('stance')local i5=X and(20+eJ(b)*15)*P or(4+eJ(b)*3+(B and B.tier or 1)*4)*P
for f=1,3 do
e[#e+1]={'b',(o.st==f and'[x] 'or'[  ] ')..a.T(Q[f][1]),function()o.st=f end,f==3 and'+'..a.money(i5)..d(-818)or nil}e[#e+1]={'s',a.T(Q[f][2])}end
e[#e+1]={'bar',d(-6630),X and X.susp or o.dirt}local b3=ch(b)
e[#e+1]={'s',(o.st==1 and B and a.F(d(-6631),N(1,12-o.honor))or'')..d(-6632)..(b3<=3 and d(-6633)or b3<=7 and d(-4993)or d(-6634))..d(-6635)}
return e
end
local function g7(o,c)local X,B=o.of,pe()if not X and not B then o.dirt,o.honor=N(0,o.dirt-1),0;return end
local b=a.st.towns[X and X.c or B.town]if o.st==3 then
local j=X and(20+eJ(b)*15)*P or(4+eJ(b)*3+B.tier*4)*P
j=L(j,N(0,b.biz))
a.pay({b.id,'biz'},'hero',j,'bribe')o.honor=0
if X then X.susp,X.took=L(100,X.susp+3),X.took+j else o.dirt=L(100,o.dirt+3)end
elseif o.st==1 then
o.honor=o.honor+1
if X then X.susp=N(0,X.susp-1);if o.honor%2==0 then X.appr=L(100,X.appr+1)end
else
o.dirt=N(0,o.dirt-2)if o.honor>=12 then
o.honor=0
B.plus=(B.plus or 0)+E.pay(b,B.tier,B.plot)*6//100
bv(b.id,4)bc({'1di','1di'},0)end
end
else o.dirt=N(0,o.dirt-1)end
if B and o.dirt>8 and a.rnd(1000)<=o.dirt*(11+ch(b)*2)//10 then
local K=(60+o.dirt*2)*P
o.dirt=0
E.lose({'1dj','1dj'})hH('corrupt',b.id,K,{'1dk','1dk'})
return
end
if a.st.day>=(o.gnext or 0)and c.town==b.id then
local v=X and X.susp or o.dirt
local f=v>=22 and a.rnd(2)==1 and'g5'or o.st==1 and a.rnd(4)==1 and'g6'or'g'..a.rnd(4)if f~=o.glast and am.push(f,{c=b.id})then o.glast,o.gnext=f,a.st.day+18+a.rnd(16)end
end
end
local function DA(o,X,c)local q=a.st
local b=q.towns[X.c]local eV,gw={b.id,'gov'},{b.id,'folk'}for f,i in pairs(X.acts or{})do i[2]=i[2]-1;if i[2]<=0 then X.acts[f]=nil;w.touch(b)end end
local v=0
for C,du in ipairs(l2)do v=v-(s4(b,X,du)-s4(b,{b={}},du))end
if v>0 then a.pay(gw,eV,L(v,N(0,b.folk)),'tax')elseif v<0 then a.pay(eV,gw,L(-v,N(0,b.gov)),'services')end
if X.debt>0 then
local j=L(X.dw,X.debt,N(0,b.gov))a.pay(eV,'world',j,'loan');X.debt=X.debt-(j>0 and j or X.dw)if X.debt<0 then X.debt=0 end
end
local i=X.tax>=16 and-5 or X.tax>=13 and-2 or X.tax<=6 and 2 or 0
X.acc=X.acc+vR(b,X)i=i+X.acc//10;X.acc=X.acc%10
if X.appr>65 then i=i-1 end
if c.town~=X.c then X.away=X.away+1;if X.away>=2 then i=i-4 end else X.away=0 end
X.susp=N(0,X.susp-1)
if X.susp>8 and a.rnd(100)<=X.susp//3+L(10,X.took*20//jW(b))then
local hx=X.took
if c.town==X.c or J.natOf(E.town())==J.natOf(b)then
o.hunt={J.natOf(b),hx,0,b.id}if not a.Law then jk()end
elseif hx>0 then o.hunt={J.natOf(b),hx,q.day+25+a.rnd(40),b.id}end
iY({'1dl','1dl'})hH(hx>0 and'embezzle'or'corrupt',b.id,hx,hx>0 and{'1dP','1dP'}or{'1dk','1dk'})return
end
if q.day>=X.next and c.town==X.c then
local f='m'..a.rnd(15)if f~=X.last and am.push(f,{c=X.c})then X.last,X.next=f,q.day+12+a.rnd(12)end
end
if b.gov<jW(b)//4 then
i=i-6
bc({'1dm','1dm'},0,a.money(b.gov))
else
local aY=a.rnd(100)if aY<=8 then i=i-4;bc({'1dn','1dn'},0)elseif aY>=92 then
local j=ca(b,130)a.pay('world',eV,j,'fair');i=i+3
bc({'1do','1do'},0,a.money(j))
end
end
X.appr=V(X.appr+i,0,100)if X.appr<22 then iY({'1dp','1dp'});return end
a.pay(eV,'hero',L(qu(b),N(0,b.gov)),'wages')X.left=X.left-1
if X.left>0 then return end
local jZ=V(X.appr*82//100+8-X.susp//4+a.rnd(9)-5,5,92)X.terms=X.terms+1
if X.terms>=3 then iY({'1dq','1dq'})
elseif jZ>=51 then X.left=48;bc({'1dr','1dr'},0,jZ)else iY({'1ds','1ds'})end
end
local function DP(o,c)local q=a.st
local b=q.towns[a.rnd(3)==1 and c.town or a.rnd(#q.towns)]if c.mayor==b.id or not w.has(b,'office')or b.gov<jW(b)*2 or not ze(b)then return end
local au=wW(b)[1]if not au then return end
local p=q.towns[au[1]]local C,av=U.mayor(b)local i,e=_.pairs(av)
local j=b.gov//3+a.rnd(N(1,b.gov//3))a.pay({b.id,'gov'},{p.id,'folk'},j,'theft')m7(b)local C,mH=U.mayor(b)local h,n=_.pairs(mH)o.fled={n=av.n,s=av.s,c=b.id,to=p.id,sum=j,day=q.day}bc({'1dt',
'1dt'},0,w.pair(b),i,e,a.money(j),w.pair(p),h,n)end
local function wB(b,r)if r=='big'then return w.pop(b)>=600 end
if r=='rare'then return a.hash(a.st.seed,b.id,771)%4==0 end
if r=='rail'then return not w.rail(b)end
return r==''or J.around(b,r)>0
end
local function Fo(o,c,t)local q=a.st
local b=q.towns[t.c]local v=aG:get(t.k)local bn=c.town==b.id and not c.jail
local bA=w.pop(b)
o.hits[b.id]={k=t.k,y=a.year(),n=bA,left=v[3]}w.leave(b,bA*(100-v[4])//100)local it=false
for k=1,#b.plots do
local g=b.plots[k]local f=af.list[g&63]if f and w.stageOf(g)==0 then
local l=a.hash(q.seed,q.day,b.id*1000+k,772)%100
local b2=w.ownerOf(g)==2 or c.home and c.home.town==b.id and c.home.plot==k or c.job and c.job.town==b.id and c.job.plot==k
if b2 then it=w.ownerOf(g)==2 or it;b.plots[k]=w.setCond(g,N(1,w.condOf(g)-3-l%4))elseif l<25 and f.id~='townhall'and(w.scan(b).n[g&63]or 0)>1 then
w.close(b,k,'doom')if l<9 then b.plots[k]=w.setCond(b.plots[k],0)end
else b.plots[k]=w.setCond(g,N(1,w.condOf(g)-1-l%3))end
end
end
w.touch(b)bc({'1du','1du'},0,v[1],w.pair(b))
if it then bc({'1dv','1dv'},0,w.pair(b))end
if not bn then return end
if o.warn then o.warn=nil;bv(b.id,15)end
if not(o.keep and q.day-o.keep<15)then
local j=L(c.cash//5,150*P)
if j>0 then a.pay('hero',{b.id,'folk'},j,'lost');bc({'1dw','1dw'},0,a.money(j))end
end
if a.rnd(100)<=v[5]then E.fx({health=-L(c.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then c.health=0;c.hurt={doom=100};return end
am.push('doom',{c=b.id,k=t.k})end
local function B9(o,c)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;w.touch(q.towns[z])end end
local p=o.hits[c.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;am.push('come',{c=c.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and c.town or a.rnd(#q.towns)local b=q.towns[z]if o.hits[z]or w.pop(b)<40 then return end
local f=a.rnd(aG.n)if not wB(b,aG:get(f)[6])then return end
o.plan={k=f,c=z,d=q.day+7+a.rnd(7)}
if z==c.town and a.rnd(3)>1 then am.push('omen',{c=z})end
end
function U.ruin(b)local p=a.st.civ and a.st.civ.hits[b.id]if not p then return end
local v=aG:get(p.k)return a.T(v[1])..', '..p.y,aM(v[2],{c=b.id})..a.F(d(-6651),p.n)
end
local uY='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local function gv(b,f)local r=fc:get(f)if a.year()<r[4]or not wB(b,r[5])then return false end
for C,u in ipairs(eI().gw)do if u.c==b.id and(u.k==f or not u.e)then return false end end
if f=='rail'then for C,l in ipairs(J.roadsOf(b.id))do if w.rail(a.st.towns[l[1]==b.id and l[2]or l[1]])then return true end end return false end
return true
end
local function eE(b,f)local o=eI()local u={k=f,c=b.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=u
bc({'1dy','1dy'},0,fc:get(f)[1],w.pair(b))
return u
end
hj=function(u)local q,c=a.st,W()local b=q.towns[u.c]local r=fc:get(u.k)u.e=a.year()if u.k=='rail'then
for C,l in ipairs(J.roadsOf(b.id))do
if l[4]~=1 and w.rail(q.towns[l[1]==b.id and l[2]or l[1]])then l[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
w.touch(b)if u.me>=25 then
u.nm=true
bv(b.id,25);E.fx({mood=20})bc({'1dz','1dz'},0,r[1],w.pair(b))end
bc({'1d+','1d+'},0,r[1],w.pair(b),r[3])
if c.town==b.id then am.push('gwo',{c=b.id,w=u.k})end
end
local function nY(u)return fc:get(u.k)[2]*ca(a.st.towns[u.c],100)//1500 end
U.keepWork=nY
local function C3(o)local q=a.st
local bI=q.day//7
for C,u in ipairs(o.gw)do
if u.e then
local b=q.towns[u.c]
local e6,bg=nY(u),a.Towns.stateAcc and a.Towns.stateAcc(b)local dE=bg and q.towns[bg[1]].state>=e6 and bg or b.gov>=e6 and{b.id,'gov'}u.q=u.q or 10
if dE then
a.pay(dE,{b.id,'folk'},e6,'upkeep')if u.q<10 and bI%4==0 then u.q=u.q+1 end
elseif bI%6==0 and u.q>0 then
u.q=u.q-1
if u.q==3 then bc({'1d-','1d-'},0,fc:get(u.k)[1],w.pair(b))end
end
end
end
end
local function f0(o,c)local q=a.st
C3(o)for C,u in ipairs(o.gw)do
if not u.e then
local b=q.towns[u.c]local bg=a.Towns.stateAcc and a.Towns.stateAcc(b)local br=ca(b,100)//20
if bg and a.st.towns[bg[1]].state>=br then a.pay(bg,'world',br,'works')
elseif b.gov>0 then a.pay({b.id,'gov'},'world',b.gov//20,'works')end
aK(u,(5+eJ(b)*2)*(o.hits[u.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cn=0
for C,u in ipairs(o.gw)do if not u.e then cn=cn+1 end end
if cn>=3 or#o.gw>=24 then return end
for C=1,6 do
local b=q.towns[a.rnd(5)<=2 and c.town or a.rnd(#q.towns)]local j,f=a.rnd(16),nil
for z in uY:gmatch('%S+')do j=j-1;if j==0 then f=z end end
if gv(b,f)then eE(b,f);return end
end
end
local function ok(u,f,h,n)local r=fc:get(f)for C,p in ipairs(r.sign)do
local g={}for k=1,#p,2 do g[k],g[k+1]=h+p[k],n+p[k+1]end
u:polyline(g)end
for C,p in ipairs(r.solid)do s.fill(h+p[1],n+p[2],p[3],p[4])end
end
local AP={care={'1e0','1e0'},clean={'03+','03+'},safe={'1e1','1e1'},road={'1e2','1e2'}}
local function wP(f)local r=fc:get(f)local m=a.T(r[3])..'. '..a.F(d(-6659),'+'..r[6])if r[7]then m=m..' '..a.F(d(-6660),a.T(AP[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if f=='rail'then m=m..' '..d(-6661)end
return m
end
local nQ
ar.great=function()
zG('great')local q,c,o=a.st,W(),eI()local b=E.town()local e={{'h',d(-6526)},{'s',d(-6662)},{'img',66,function(u,h,n,r)local f=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do ok(u,z,h+34+f*64,n+36);f=f+1 end
s.fill(h,n+60,r,2)end}}local u=nQ and o.gw[nQ]if u then
local r=fc:get(u.k)local mt=q.towns[u.c]e[#e+1]={'t',a.T(r[1])..(u.nm and' «'..E.name()..'»'or'')..' · '..w.name(mt)..(u.e and d(-6663)..u.e or d(-6664)..u.y)}
e[#e+1]={'bar',d(-6665),u.e and 100 or L(99,u.p*10//r[2])}e[#e+1]={'t',d(-6666)..wP(u.k)}e[#e+1]={'r',d(-6667),a.money(r[2]*ca(mt,100))}if u.e then
e[#e+1]={'r',d(-6668),a.money(nY(u))..d(-818)}
e[#e+1]={'bar',d(-6029),(u.q or 10)*10,u.q or 10}if(u.q or 10)<4 then e[#e+1]={'s',d(-6669)}end
end
e[#e+1]={'r',d(-6670),u.me..d(-1495)}
e[#e+1]={'s',u.me>=25 and d(-6671)or a.F(d(-6672),a.money(40*P))}
if not u.e then
local aA=(6+eJ(mt))*P
e[#e+1]={'b',d(-537),function()gj(300,26);u.day=q.day;u.me=u.me+1
a.pay({mt.id,'gov'},'hero',L(aA,N(0,mt.gov)),'wages')if c.skill<40 then c.skill=c.skill+1 end
a.note(a.F(d(-6673),a.money(aA))..a.T(ev:get('shift')[a.rnd(3)]))
aK(u,15)if not u.e and a.rnd(5)==1 then am.push('gw'..a.rnd(3),{c=u.c,w=u.k})end
end,d(-6674),c.town~=u.c and d(-6675)..w.name(mt)..'.'or u.day==q.day and d(-6676)or m1(300,30)}
e[#e+1]={'b',d(-6677),function()gf,wM=0,u;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-6678),function()nQ=nil end}return e
end
e[#e+1]=h9({d(-6679),d(-6680),d(-6681)})
if b5>3 then b5=1 end
if b5==3 then
local r=ar.works and ar.works()or{}for f=2,#r do e[#e+1]=r[f]end
return e
end
if b5==1 then
e[#e+1]={'s',d(-6682)}
if#o.gw==0 then e[#e+1]={'t',d(-6683)}end
for f=#o.gw,1,-1 do
local p=o.gw[f]local r=fc:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..w.name(q.towns[p.c]),function()nQ=f end,p.e and d(-6684)..p.e or L(99,p.p*10//r[2])..'%'}end
else
local al=600*P
e[#e+1]={'t',w.name(b)..a.F(d(-6685),a.money(al))}
local aj=zY(b.id)and d(-6686)or c.mayor~=b.id and bv(b.id)<25 and d(-6687)or m1(0,nil,al)
for f in uY:gmatch('%S+')do
if gv(b,f)then
local r=fc:get(f)e[#e+1]={'b',a.T(r[1]),function()g9(a.T(r[1])..'?',a.F(d(-6688),wP(f),a.money(r[2]*ca(b,100)),a.money(al)),d(-6680),function()
gY(b,al,'plans','biz')local p=eE(b,f)p.me=15;aK(p,120);bv(b.id,8)nQ=#o.gw
return d(-6689)end)end,nil,aj or nil}end
end
end
return e
end
qo=function(b,k,I)
local g=b.plots[k]if not g or g&63~=af.by.park then return end
local M=I==2 and af.by.workshop or af.by.rows
b.plots[k]=0
w.touch(b)w.build(b,M,false,nil,k)a.pay({b.id,'biz'},'world',L(w.cost(b,af.list[M]),N(0,b.biz)),'build')bc({'1eY','1eY'},b.id,w.pair(b),ev:get('new')[I])
end
local function f4(o,c)local q=a.st
local b=q.towns[a.rnd(3)==1 and c.town or a.rnd(#q.towns)]local dM=pq(b)<=2 and a.rnd(3)>1
local l,eN=Z(b.id),a.rnd(#b.plots)local g=b.plots[eN]local f=af.list[g&63]local bF=a.rnd(4)if bF==1 then
if dM and not l.mon and w.pop(b)>=300 and b.gov>ca(b,60)then
l.mon=a.rnd(8)a.pay({b.id,'gov'},'world',ca(b,60),'build')bc({'1eZ','1eZ'},b.id,w.pair(b),ev:get('mon')[l.mon])elseif not dM and l.mon and a.rnd(4)==1 then
bc({'1ea','1ea'},b.id,w.pair(b),ev:get('mon')[l.mon])
l.mon=nil
end
elseif bF==2 and f and f.cap>0 and w.stageOf(g)==0 and w.ownerOf(g)==0 then
local a0,b7=w.condOf(g),w.fix(b,eN)if dM and a0<=6 and b.folk>=b7*6 then
a.pay({b.id,'folk'},'world',b7*3,'repair')b.plots[eN]=w.setCond(g,a0+3);w.touch(b)
bc({'{1}: {2}','{1}: {2}'},b.id,w.pair(b),ev:get('alive')[1])elseif not dM and a0>=4 then
b.plots[eN]=w.setCond(g,a0-2);w.touch(b)if w.numOf(g)==0 and not(c.home and c.home.town==b.id and c.home.plot==eN)then
w.close(b,eN,'empty')
bc({'{1}: {2}','{1}: {2}'},b.id,w.pair(b),ev:get('alive')[2])end
end
elseif bF==3 and dM and b.id==c.town and w.pop(b)>=600 and am.waiting()==0 then
local tu=w.find(b,'walk')if#tu>1 then am.push('green',{c=b.id,i=tu[#tu],k=a.rnd(eJ(b)>=3 and 2 or 1)})end
end
end
a.on('night',function()local o=a.st.civ
local c=W()if not o or c.dead then return end
local Y,dZ=a.st.day,o.camp
if dZ then
if Y>=dZ.deb and not dZ.done and c.town==dZ.c then dZ.done=true;am.push('debate',{c=dZ.c})end
if Y>=dZ.day then FU(o,dZ)end
end
local t=o.plan
if t and Y>=t.d then o.plan=nil;Fo(o,c,t)end
end)a.on('week',function()local c=W()if c.dead then return end
local o=eI()local q=a.st
if o.of then DA(o,o.of,c)end
g7(o,c)for f=#o.trail,1,-1 do
local e=o.trail[f]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,f)local b=q.towns[e.c]m7(b)bc({'1eb','1eb'},0,w.pair(b))hH('bribe',e.c,e.s,{'1ec','1ec'})
elseif e.w<=0 then table.remove(o.trail,f)end
end
B9(o,c)f0(o,c)f4(o,c)if a.rnd(50)==1 then DP(o,c)end
local gy=o.hunt
if gy and gy[2]>0 and not c.jail then
local a8=J.natOf(E.town())if a8~=gy[1]then
if q.day>=gy[3]and am.push('hunt',{c=c.town,s=gy[2]})then gy[3]=q.day+45 end
elseif not a.Law then
local j=jk()bc({'1ed','1ed'},0,a.money(j))end
end
end)a.on('year',function()local o=eI()o.pop={}for z,b in ipairs(a.st.towns)do o.pop[z]=w.pop(b)end
end)a.on('begin',function()local o=a.st and a.st.civ
if not o then return end
if o.of then m7(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end)local lb=ar.city
ar.city=function()local e=lb()local b=E.town()local o=a.st.civ
local aa={{'r',d(-6696),(U.mayor(b))}}local t=ev:get('econ')[pq(b)]aa[#aa+1]={'r',d(-6697),a.T(t[1])}aa[#aa+1]={'s',a.T(t[2])}
yJ(aa,b)if b.projects then
if(b.projects.untilDay or 0)>a.st.day then aa[#aa+1]={'s',d(-6698)}end
for z,j1 in pairs(l5)do
if b.projects[z]then aa[#aa+1]={'r',d(-6699),a.T(j1[1])}end
end
end
vX(aa,b)local l=o and o.t[b.id]if l and l.mon then aa[#aa+1]={'r',d(-6700),a.T(ev:get('mon')[l.mon])}end
local i,h=U.ruin(b)if i then aa[#aa+1]={'note',i..'. '..h}end
aa[#aa+1]={'g',{d(-5038),s.link('hall')},{d(-6701),s.link('wards')},{d(-6526),s.link('great')}}
for f,y in ipairs(aa)do table.insert(e,6+f,y)end
return e
end
s.dealsMore[#s.dealsMore+1]={{'1Ek','1Ek'},'hall',function()local c=a.st.hero;return c.mayor==c.town or w.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1b+','1b+'},'great'}
s.spotMore[#s.spotMore+1]=function(e,b,k)local f,g=w.at(b,k)if not f then return end
if f.id=='townhall'and w.isOpen(b,k)then e[#e+1]={'b',d(-5038),s.link('hall')}end
if w.ownerOf(g)==1 and w.isOpen(b,k)and W().mayor~=b.id and w.has(b,'office')and not AH[f.id]then
e[#e+1]={'b',d(-6702),function()s.go('tbuy',k)end}end
end
local function CJ(b)local l=Z(b.id);local u=a.hash(a.st.seed,b.id*59+(l.e or 0),974)%100;return u<45 and 1 or u<80 and 2 or 3 end
ar.tbuy=function(k)local b,o,c=E.town(),eI(),W()
local f,g=w.at(b,k or 0)if not f or w.ownerOf(g)~=1 then return{{'h',d(-6703)},{'t',d(-6704)}}end
local lT=w.price(b,k)local cn,sW=lT*70//100,lT*30//100
local u=CJ(b)local e={{'h',a.F(d(-6705),a.T(f.name))},
{'t',d(-6706)},
{'r',d(-6707),a.money(cn)},{'r',d(-6708),a.money(sW)},{'s',({d(-6709),d(-6710),
d(-6711)})[u]}}local bI=a.st.day//7
o.tb=o.tb or{}local dS=o.tb[b.id]==bI and d(-6712)or c.cash<lT and a.F(d(-3978),a.money(lT))or nil
e[#e+1]={'b',d(-6713),function()o.tb[b.id]=bI
if u==3 or u==2 and bv(b.id)<20 then
if u==3 then
bv(b.id,-6)if ch(b)>=6 then hH('bribe',b.id,sW,{'1ec','1ec'});a.note(d(-6714));return end
a.note(d(-6715));return
end
a.note(d(-6716));return
end
a.pay('hero',{b.id,'gov'},cn,'sale');a.pay('hero','world',sW,'bribe')b.plots[k]=g&~(3<<16)|2<<16
w.touch(b)bc({'1ez','1ez'},b.id,f.name)a.note(a.F(d(-6718),a.T(f.name)))
s.back()end,nil,dS}return e
end
end
do
local a=Sim
local d,s,E,w,J,af,am,T=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local ar,V,L,N,ag=s.screens,a.clamp,math.min,math.max,a.F
local eF={}a.Law=eF
local dI,rc,P=336,99999,40
local cl=a.Story and a.Story.sums or function(m)return m end
local function G(g)if type(g)~='table'then return g end return d(g[1],g[2])end
local aG=a.data(1177,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local l0=a.data(1203,20,24,"|first:0L|back:0M|eve:0N|acts:0O")local q7=a.data(1227,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")eF.CASES=q7
local function W()return a.st.hero end
local p=E.q
local function de()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
local function p5()return J.natOf(E.town())end
local function pv(z)local x=W().fame;return x and x[z]or 0 end
E.CAUSE.verdict={'1kT','1kT'}local function aM(bz,i,e)if a.Press then a.Press.note('law',bz,0,i,e)else a.news(bz,0,i,e)end
a.note(ag(G(bz),G(i),G(e)))end
local function fe(z,i,bJ)local he=a.Games and a.Games[z]
if he then return he(i,bJ)end
bJ(V(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
local function aX(j)return j<8 and d(-7070)or j<20 and d(-7071)or j<40 and d(-7072)
or j<60 and d(-7073)or d(-7074)end
function eF.code(a8)local q=a.st
local function l(f,j)return a.hash(q.seed,a8*131+17,870+f)%j+1 end
local m,t,n,h=l(1,10),l(2,10),a.year(),a.hash(q.seed,a8,97)
local i_=m<=3 and 1 or m<=7 and 2 or 3
local f7=(t<=2 and 1868+l(3,50)or t<=8 and 1920+l(3,75)or 9999)+(i_==3 and 25 or i_==1 and-15 or 0)return{harsh=i_,death=n<f7,life=not(i_==1 and n>=1975),top=(i_==1 and 21 or i_==2 and 25 or 30)*dI,k=i_==1 and 7 or i_==2 and 10 or 14,
board=(i_==1 and 12 or i_==2 and 18 or 25)*dI,bet=h%3,debt=h%4==0,indep=V(4+h//8%6+(n>=1970 and 1 or 0),2,10)}end
local function e0(v)if v>=90000 then return d(-7075)end
if v<60 then return v..d(-7076)end
local n,m=v//dI,''local A,i,e=(v-n*dI)//28,n%10,n%100
if n>0 then
m=n..(n==1 and d(-7077)or i==1 and e~=11 and d(-7078)or i>=2 and i<=4 and(e<12 or e>14)and d(-7079)or d(-7080))end
if A>0 and n<10 then m=m..(m~=''and' 'or'')..A..(A==1 and d(-7081)or d(-7082))end
return m
end
eF.span=e0
local function t1(b,j)local h=L(j,20000000)*100//N(20000,w.wage(b,420)*48)local l=L(h,40000)while l*l>h do l=(l+h//l)//2 end
return V(403*l//10,45,30*dI)end
local function la(fB)local m=''for k,z in ipairs(fB)do local j=G(aG:get(z)[1]);m=k==1 and j or m..', '..a.lower(j)end
return m
end
local function tR(a8,bn,M)local aq,bL,cQ
for C,b in ipairs(a.st.towns)do
if J.natOf(b)==a8 then
if b.cap then bL=b end
if af.by[M]and w.count(b,M)>0 then
local v=J.dist(b.cells[1],bn.cells[1])if not cQ or v<cQ then aq,cQ=b,v end
end
end
end
return aq or bL or bn
end
function eF.open(aL,M,ed,b1,cg,K)a.Story.court()local vn=a.st.hero;vn.cases=(vn.cases or 0)+1
a.Self.mark('crook',b1 and b1>=30 and 2 or 1)local q,b3=a.st,de()local f=aG:get(M)if not f then M='theft';f=aG:get(M)end
local b=q.towns[aL]or E.town()b1=N(b1 or 0,f[2])*(4+L(4,b3.terms))//4
if(b3.prob or 0)>q.day then b1=b1+N(10,b1//4);b3.prob=nil end
local a8,aw=J.natOf(b),nil
for C,o in ipairs(b3.cs)do if o.nat==a8 then aw=o end end
if aw then
local bH
for C,z in ipairs(aw.ch)do bH=bH or z==M end
if not bH then aw.ch[#aw.ch+1]=M end
aw.fine=L(1000000000,aw.fine+ed)aw.days=L(60000,N(aw.days,b1)+L(aw.days,b1)//2)else
aw={nat=a8,town=b.id,court=tR(a8,b,'court').id,ch={M},due=q.day+(cg or 3),fine=ed,days=b1,sum=0}b3.cs[#b3.cs+1]=aw
end
aw.sum=L(500000000,aw.sum+(K or 0))if f[3]==1 then aw.kills=(aw.kills or 0)+1 end
if f[3]==2 and a.Army and a.Army.war and a.Army.war()then aw.war=1 end
return aw
end
local function zP(b)local x=pv(b.id)return V(18+L(w.count(b,'police'),3)*14+(b.cap and 10 or 0)+(x<0 and 10 or-L(10,x//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
function eF.risk(b)local j=zP(b or E.town())return j<25 and d(-7083)or j<45 and d(-7084)or j<65 and d(-7085)or d(-7086)
end
function eF.crime(M,aL,K,g9)local q=a.st
local c=q and q.hero
if not c or c.dead then return false end
local b=q.towns[aL]or E.town()K=L(K or 0,500000000)if not g9 and a.rnd(100)>zP(b)then return false end
local aw=eF.open(b.id,M,K>0 and K*2 or 60*P,M=='treasury'and t1(b,K)or 0,3,M=='treasury'and K or 0)
if M=='treasury'and K//2>=b.gov//3+K//3 then aw.grand=1 end
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel then g.rel=N(0,g.rel-18)end end
aM({'1kl','1kl'},(aG:get(M)or aG:get('theft'))[1])
return true
end
function eF.case(a8)local b3=a.st and a.st.law
if b3 then for C,o in ipairs(b3.cs)do if o.nat==a8 then return o end end end
end
function eF.wanted(a8)return eF.case(a8)~=nil end
local function yX(aw)local f,fu=100,aw.speech
if aw.lawyer then f=aw.lawyer==2 and 60 or 78 end
if fu then f=f*(fu>=26 and 60 or fu>=16 and 75 or fu>0 and 88 or 110)//100 end
if aw.plea then f=f*(aw.plea=='back'and 55 or 70)//100 end
f=f*(100-a.Self.regard(a.st.towns[aw.town])*7)//100
f=f*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return f
end
local function vT(aw,ch)local j=aw.kills or 0
return ch.death and(j>=2 or ch.harsh>=2 and(j>=1 or aw.war==1)or ch.harsh==3 and aw.grand==1)or false
end
local function Ev(aw)local ch=eF.code(aw.nat)local v,j=aw.days*ch.k//10*yX(aw)//100,aw.kills or 0
local e=v*5//4
return L(v*3//4,ch.top),L(e,ch.top),vT(aw,ch)and'death'or(e>ch.top or j>=1)and ch.life and(e>ch.top or j>=2 or ch.harsh>=2)and'life'or nil
end
local function e6(b1,aH,mL,fH)return(aH+L(b1,25*dI)*mL//100+2)//5*5*P*(fH and 4 or 1)end
local function xB(aw)local b3=de()local j=V(6+p(4)*6+p(5)*6+pv(aw.town)//5+(aw.lawyer and 22 or 0)+(aw.speech or 0)+(b3.lore>=50 and 15 or 0)-7*L(4,b3.terms),2,75)if aw.plea then return 0 end
return(j+(aw.lawyer==2 and 10 or 0))*(aw.days>10*dI and 45 or aw.days>2*dI and 65 or aw.days>200 and 85 or 100)//100
end
local function bo(B)if B.kill then return d(-7088)..N(0,B.kill-a.st.day)end
if B.kind=='life'then return d(-7089)..e0(B.served)end
return d(-7090)..e0(B.left)..d(-1321)..e0(N(B.total,B.left+B.served))
end
local function iv(aw,b1,M)local q,c,b3=a.st,W(),de()local bn,Y=E.town(),a.st.day
c.traits=c.traits or{}c.traits.record,c.traits.recDay,c.shame=true,Y,bn.id
if c.job then E.lose({'1kp','1kp'})end
local B={left=b1,total=b1,served=0,kind=M,kills=aw.kills,ch=aw.ch,nat=aw.nat,day=Y,act=1,resp=15,guard=50,dig=0,asked=-99,next=Y+8+a.rnd(4),kill=M=='death'and Y+90+a.rnd(60)or nil}if b1>7 then
local au=tR(aw.nat,bn,'prison')if au~=bn then
B.from,c.town,c.seen[au.id]=bn.id,au.id,true
aM({'1kq','1kq'},w.pair(au))end
if c.fame then for z,x in pairs(c.fame)do if x>0 then c.fame[z]=x*45//100 end end end
for C,g in ipairs(c.pp)do if g.rel then g.rel=N(5,g.rel*3//4)end end
if c.mayor then
if a.Mayor and a.Mayor.fall then a.Mayor.fall()end
c.mayor=nil
a.news({'1kr','1kr'},0)end
if c.home and c.home.rent then c.home=nil end
end
b3.terms=b3.terms+1
q.scenes={}c.jail=B
am.push('lawsaid',{s=M or b1})if b3.terms<=2 then am.push('jail',{k=b3.terms==2 and'back'or'first'})else B.next=Y+3 end
end
function eF.jail(M,b1)iv({nat=p5(),ch={aG:get(M)and M or'debt'}},b1)end
local function dK(B,j,bz,i)B.kind,B.kill=nil,nil
B.total,B.left=B.served+j,N(1,j)aM(bz,i)end
local function vK(B)if B.kind=='death'then return rc end
if B.kind=='life'then return eF.code(B.nat).board end
return B.total*(B.total>8*dI and 66 or 50)//100
end
local function x1(B)return V(B.guard-10+p(5)*4+de().lore//6-de().terms*8-(B.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
local function vx(B,fH)return V(14+eF.code(B.nat).indep*3+(fH and 22 or 0)+p(4)*4,5,80)end
local function vF(B)local c=W()return V(6+B.served*3//dI+pv(c.town)//8+(B.guard-50)//5+(c.vet and 8 or 0)-(B.kills or 0)*8+(c.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
local function x0()local B,Y=W().jail,a.st.day
local dP=vK(B)-B.served
if dP>0 then return a.note(B.kind=='death'and d(-7094)or d(-7095)..e0(dP)..'.')end
if Y-B.asked<14 then return a.note(d(-7096))end
B.asked=Y
if a.rnd(100)<=x1(B)then
B.left,B.kind,B.kill=1,nil,nil
a.note(d(-7097))else a.note(d(-7098))end
end
local function Bo(B,fH)local ch=eF.code(B.nat)a.pay('hero',{tR(B.nat,E.town(),'court').id,'biz'},e6(B.total,60,15,fH),'lawyer')B.app=1
if a.rnd(100)>vx(B,fH)then return aM({'1kx','1kx'})end
if B.kind=='death'and ch.life then
B.kind,B.kill='life',nil
aM({'1ky','1ky'})elseif B.kind then dK(B,ch.top*4//5,{'1kz','1kz'},e0(ch.top*4//5))
else
local v=N(1,B.left*(45+a.rnd(30))//100)dK(B,v,{'1k+','1k+'},e0(v))end
end
local function Bv(B)B.beg=a.st.day
if a.rnd(100)>vF(B)then return a.note(d(-7103))end
if B.kind=='death'then
B.kind,B.kill='life',nil
aM({'1l0','1l0'})elseif B.kind=='life'then dK(B,15*dI,{'1l1','1l1'})
else dK(B,N(1,B.left//2),{'1l2','1l2'})end
end
local function sq()local c=W()local B=c.jail
fe('escape',{q=3,q2=6,plus=B.resp//10},function(bs)if bs>=50 then
local g4=B.kind and 25*dI or B.left
c.jail=nil
eF.open(c.town,'escape',200*P,L(25*dI,g4)+40+L(dI,g4//4),10).kills=B.kills
aM({'1l3','1l3'})s.home('place')else
local aa=N(25,L(B.total,9000)//10)
B.dig,B.guard=20,N(0,B.guard-30)if not B.kind then B.left,B.total=B.left+aa,B.total+aa end
c.health=N(8,c.health-10)aM({'1l4','1l4'},e0(aa))s.back()end
end)end
local function qR(aw)local q,c,b3=a.st,W(),de()
local ch,m=eF.code(aw.nat),yX(aw)if a.rnd(100)<=xB(aw)then
return aM({'1l5','1l5'},la(aw.ch))
end
local v,j=aw.days*ch.k//10*m//100*(75+a.rnd(50))//100,aw.kills or 0
if vT(aw,ch)and a.rnd(100)<=(ch.harsh==3 and 60 or 35)*m//100+(j>=2 and 20 or 0)then
iv(aw,rc,'death')return aM({'1l6','1l6'})
end
if ch.life and(v>ch.top or a.rnd(100)<=(j>=2 and 50 or j==1 and(ch.harsh==3 and 35 or ch.harsh==2 and 14 or 0)or 0)*m//100)then
iv(aw,rc,'life')return aM({'1l7','1l7'})end
v=L(v,ch.top)if not b3.prob and b3.terms==0 and not(c.traits and c.traits.record)and v<=90 and c.cash<aw.fine then
b3.prob=q.day+dI//2
return aM({'1l8','1l8'})elseif c.cash>=aw.fine and v<=21 or aw.lawyer and v<=120 and a.hash(q.seed,aw.town,q.day)%10<ch.indep then
local K=L(c.cash,v<=21 and aw.fine or aw.fine+v*4*P)a.pay('hero',{aw.town,'gov'},K,'fine')return aM({'1l9','1l9'},a.money(K))end
iv(aw,N(1,v))aM({'1lA','1lA'},e0(v))
end
local function CQ(b3,k)local aw,Y=b3.cs[k],a.st.day
if p5()~=aw.nat then
if not aw.absent and Y>=aw.due+30 then
aw.absent,aw.days,aw.fine=Y,L(60000,aw.days*115//100+7),aw.fine//2*3
aM({'1lB','1lB'})
elseif aw.absent and not aw.kills and Y>aw.absent+V(aw.days,3*dI,15*dI)then
table.remove(b3.cs,k)aM({'1lC','1lC'})
end
return
end
if Y<aw.due then return end
if aw.days>60 and not aw.asked then
aw.asked=1
if am.push('lawday',{n=aw.nat})then return end
end
table.remove(b3.cs,k)qR(aw)end
local u8={'resp',{'1lD','1lD'},'guard',{'1lE','1lE'},'days',{'1lF','1lF'}}
local function dJ(an)local c,b3,F=W(),de(),''local B=c.jail
for f,y in pairs(an)do
if f=='resp'or f=='guard'or f=='dig'then if B then B[f]=V(B[f]+y,0,100)end
elseif f=='days'then if B and not B.kind then B.left,B.total=N(1,B.left+y),N(1,B.total+y)end
elseif f=='cash'then a.pay('world','hero',y,'prison')elseif f=='lore'then b3.lore=L(100,b3.lore+y)end
end
a.Self.apply(an,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if c.health<8 then c.health=8 end
for k=1,5,2 do
local y=an[u8[k]]if y and B then F=F..G(u8[k+1])..(y>0 and'+'or'')..y..'.'end
end
return F
end
local function v0(a5)return setmetatable({},{__index=function(C,k)local t=a.st.scenes and a.st.scenes[1]return t and a5(t.a)[k]end})end
am.def('jail',{t=function(i)return G(l0:get(i.k).t)end,x=function(i)return G(l0:get(i.k).x)end,
o=v0(function(i)local F={}for k,D in ipairs(l0:get(i.k).o)do
F[k]={D[1],function()local l,b=D[2],D.test
if b and a.rnd(100)>b[1]+p(b[2])*b[3]+(b[4]and p(b[4])*b[5]or 0)then l=D[3]end
return G(l[2])..dJ(l[1])end}end
return F
end)})am.def('lawday',{t={'1lG','1lG'},
x=function(i)local aw=eF.case(i.n)return(ag(d(-7121),
aw and la(aw.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',W().sex==2 and'%2'or'%1'))end,o=v0(function(i)local c,aw=W(),eF.case(i.n)or{}local D={{{'1lI','1lI'},function()if aw.speech or aw.lawyer then return d(-7123)end
aw.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return aw.speech>0 and d(-7124)or d(-7125)
end},{{'1lM','1lM'},function()aw.plea='guilty'return d(-7127)
end}}local hW=aw.sum or 0
if hW>0 and c.cash*2>=hW then
D[3]={function()return d(-7128)..a.money(L(c.cash,hW))end,function()a.pay('hero',{aw.town,'gov'},L(c.cash,hW),'fine')aw.plea,aw.grand,aw.sum='back',nil,0
return d(-7129)end}end
return D
end)})local function cj(i,fT)local m=i.s=='death'and d(-7130)
or i.s=='life'and d(-7131)or d(-7132)..e0(i.s)..d(-7133)
return fT and m..d(-7134)or m
end
am.def('lawsaid',{t={'1lV','1lV'},x=function()local B=W().jail;return ag(d(-7136),B and la(B.ch)or'')end,
o={{{'1lX','1lX'},cj},{{'1lY','1lY'},function(i)return cj(i,true)end}}})local function w7()local c=W()if c.food<85 then c.food=85 end
if c.clean<50 then c.clean=50 end
if c.ill and c.ill.sev==2 then c.ill.sev,c.ill.len=1,c.ill.days+5 end
E.night('jail')end
local er=a.Day.one
a.Day.one=function()if W().jail then w7()else er()end end
local aE=T.can
T.can=function(i,k,h)if W().jail then return d(-7139),'other'end
return aE(i,k,h)end
local ab=s.home
s.home=function(ai,ct)local c=a.st and a.st.hero
if c and c.jail and not c.dead and(not ai or ai=='town'or ai=='place'or ai=='map'or ai=='deals')then ai='prison'end
ab(ai,ct)end
local function ly(j)local c=W()local function r_()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,30000)end
for C=1,L(j,14)do
if not c.jail or c.dead or am.waiting()>0 then j=0 break end
w7()j=j-1
end
s.busy,s.busyGo=nil,nil
if c.dead then a.forget();ab('dead')elseif j>0 and c.jail and am.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,r_)then s.busy,s.busyGo=d(-7140),r_
else a.save()end
s.redraw()end
r_()end
a.on('night',function()local q=a.st
local c,b3,Y=q.hero,q.law,q.day
if not c or c.dead or not b3 then return end
local B=c.jail
if not B then
for k=#b3.cs,1,-1 do if not c.jail then CQ(b3,k)end end
return
end
if B.kill then
local t=q.scenes and q.scenes[1]
if Y>=B.kill-1 and not B.eve then B.eve=1;am.push('jail',{k='eve'})end
if Y>=B.kill and not(t and t.a.k=='eve')then
B.kill=nil
if a.rnd(100)>8 then c.health,c.hurt=0,{verdict=1000}return end
B.kind='life'aM({'1lb','1lb'})
end
end
if B.served%84==0 and B.served>0 and B.kind~='death'and a.rnd(28)==1 then
if B.kind=='life'then dK(B,20*dI,{'1lc','1lc'})elseif(B.kills or 0)>0 then dK(B,N(1,B.left*4//5),{'1ld','1ld'})
else dK(B,B.left<dI and 1 or B.left*3//5,{'1le','1le'})end
end
B.served=B.served+1
if not B.kind then B.left=B.left-1 end
local i,j,b=B.act,B.served,E.town()
if i==1 then E.fx({mood=3});if j%3==0 then B.guard=L(100,B.guard+1)end
elseif i==2 then
if b.gov>=P then a.pay({b.id,'gov'},'hero',P,'prison')end
B.guard=L(100,B.guard+1)if j%4==0 then c.skill=L(100,c.skill+1)end
elseif i==3 then E.fx({mood=2});if j%3==0 then b3.lore=L(100,b3.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then B.resp=L(100,B.resp+1);if j%2==0 then B.guard=N(0,B.guard-1)end
else
B.dig=L(100,B.dig+5+p(1))if a.rnd(100)<=(B.guard<35 and 5 or 3)then
local aa=N(20,L(B.total,9000)//10)if not B.kind then B.left,B.total=B.left+aa,B.total+aa end
B.dig,B.guard,B.act=0,N(0,B.guard-25),1
aM({'1lf','1lf'},e0(aa))end
end
if B.resp<12 and a.rnd(12)==1 then
c.health=N(8,c.health-6)E.fx({mood=-6})a.news({'1lg','1lg'},0)
end
if not B.kind and B.left<=0 then
c.jail=nil
if B.from then
a.pay(b.gov>=8*P and{b.id,'gov'}or'world','hero',8*P,'prison')aM({'1lh','1lh'},w.pair(b),a.money(8*P))
else aM({'1li','1li'})end
elseif Y>=B.next and(B.kind or B.left>2)and am.waiting()==0 then
local kT,g4=B.told or 0,{}if kT==(1<<l0.n)-1 then kT=0 end
for k=1,l0.n do if kT>>(k-1)&1==0 then g4[#g4+1]=k end end
local k=g4[a.rnd(#g4)]if am.push('jail',{k=k})then B.told,B.next=kT|1<<(k-1),Y+7+a.rnd(6)+L(B.total,9000)//60 end
end
end)local function bN(e,m)e[#e+1]={'img',30,function(C,h,n)s.bold(h,n+4,m,20)end}end
local function hF(e,aw,bn)local q,c=a.st,W()
local d4,eB,ax=Ev(aw)local v=aw.due-q.day
local function aa(y)e[#e+1]=y end
aa({'gap',8})aa({'note',d(-7149)..la(aw.ch)..' · '..J.natName(aw.nat)})aa({'r',d(-7150),(d4>=eB and e0(eB)or e0(d4)..' — '..e0(eB))..(eB<=30 and d(-7151)..a.money(aw.fine)or'')})
aa({'r',d(-58),w.name(q.towns[aw.court])})aa({'t',(ax=='death'and d(-7152)or ax=='life'and d(-7153)or d(-7154))..' · '
..(aw.absent and d(-7155)or not bn and d(-7156)or v>0 and d(-7157)..v..d(-1304)or d(-7158))})
if not aw.lawyer then
for fH=1,2 do
local j=e6(aw.days,35,25,fH==2)aa({'b',fH==2 and d(-7159)or d(-7160),function()a.pay('hero',{aw.court,'biz'},j,'lawyer')aw.lawyer=fH
end,a.money(j),c.cash<j and d(-7161)..a.money(j)..'.'or nil})
end
else aa({'t',aw.lawyer==2 and d(-7162)or d(-7163)})end
if not aw.speech then
aa({'b',d(-7164),function()
q.min,c.energy=q.min+120,c.energy-10
fe('plead',{id='own_case',lv=aw.days>1500 and 3 or aw.days>120 and 2 or 1,q=5,q2=4,plus=de().lore//10},function(bs)aw.speech=bs>=85 and 26 or bs>=60 and 16 or bs>=35 and 6 or-6
a.note(aw.speech<0 and d(-7165)or d(-7166))
end)end,nil,c.energy<20 and d(-7167)or q.min+120>a.DAY and d(-466)or nil})end
aa({'s',d(-7168)..aX(xB(aw))..(aw.lawyer and d(-7169)or'')..((aw.speech or 0)>0 and d(-7170)or'')
..(pv(aw.town)>=10 and d(-7171)or'')..(de().lore>=50 and d(-7172)or'')..(de().terms>0 and d(-7173)or'')})end
ar.law=function()local q,c,b3=a.st,W(),de()
local a8=p5()local ch=eF.code(a8)local e={{'h',d(-7174)},{'s',J.natName(a8)..' · '..eF.risk()},{'t',(ch.bet==0 and d(-7175)or ch.bet==1 and d(-7176)or d(-7177))
..(ch.debt and d(-7178)or d(-7179))..(ch.indep>=7 and d(-7180)or d(-7181))},
{'b',d(-7182),s.link('lawcode')}}if c.jail then e[#e+1]={'b',d(-7040),function()s.home('prison')end}end
if(b3.prob or 0)>q.day then e[#e+1]={'s',d(-7183)..b3.prob-q.day}end
for C,aw in ipairs(b3.cs)do hF(e,aw,aw.nat==a8)end
if ar.street and not c.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-7184),s.link('street')}end
return e
end
ar.lawcode=function()local a8,b=p5(),E.town()local ch,bI=eF.code(a8),w.wage(b,420)*48
local bZ={{{'1mH','1mH'},12},{{'1fA','1fA'},270},{{'1f6','1f6'},500},{{'1f3','1f3'},6*dI},{{'1f1','1f1'},15*dI},{{'1mI','1mI'},2*dI},{{'1mJ','1mJ'},300},{{'1fD','1fD'},2*dI},
{d(-7188)..a.money(bI),t1(b,bI)},{d(-7188)..a.money(bI*100),t1(b,bI*100)}}return{{'h',d(-7189)},{'s',J.natName(a8)},{'t',(ch.harsh==1 and d(-7190)or ch.harsh==2 and d(-7191)or d(-7192))
..(ch.death and d(-7193)..(ch.harsh==1 and d(-7194)or'')..d(-7195)..(ch.harsh==3 and d(-7196)or'. ')or d(-7197))
..(ch.life and d(-7198)or d(-7199))..d(-7200)..e0(ch.top)..'.'},{'img',#bZ*30+4,function(u,h,n,r)for k,l in ipairs(bZ)do
local bl=n+k*30-26
s.text(h,bl,G(l[1]),18)s.bold(h+280,bl,'~ '..e0(L(ch.top,N(1,l[2]*ch.k//10))),18)u:line(h,bl+25,h+r,bl+25)end
end},{'s',d(-7201)}}
end
ar.plea=function()local c,Y=W(),a.st.day
local B=c.jail
if not B then return{{'h',d(-7202)}}end
local cH=not B.kind and Y-B.day>28
local e={{'h',d(-7203)},{'s',bo(B)},{'t',d(-7204)..la(B.ch)..'. '..(B.kind=='death'and d(-7205)or B.kind=='life'and d(-7206)or e0(B.total)..'.')}}
bN(e,d(-7207))e[#e+1]={'s',B.app and d(-7208)or cH and d(-7209)
or d(-7210)}if not B.app and not cH then
for fH=1,2 do
local j=e6(B.total,60,15,fH==2)
e[#e+1]={'b',(fH==2 and d(-7211)or d(-7212))..aX(vx(B,fH==2)),function()Bo(B,fH==2)end,a.money(j),c.cash<j and d(-7161)..a.money(j)..'.'or nil}end
end
bN(e,d(-7213))local dP=B.beg and 168-(Y-B.beg)or 0
e[#e+1]={'s',d(-7214)}
e[#e+1]={'b',d(-7215)..aX(vF(B)),function()Bv(B)end,nil,dP>0 and d(-7216)..dP..'.'or nil}
bN(e,d(-7217))dP=vK(B)-B.served
e[#e+1]={'s',B.kind=='death'and d(-7094)or dP>0 and d(-7218)..e0(dP)..'.'
or d(-7219)}if dP<=0 then e[#e+1]={'b',d(-7220)..aX(x1(B)),x0}end
return e
end
ar.breakout=function()return{{'h',d(-7221)},
{'t',d(-7222)},{'b',d(-7223),sq,nil,not W().jail and''or nil}}
end
ar.prison=function()local c=W()local B=c.jail
if not B then return{{'h',d(-7202)},{'b',d(-7224),function()s.home('place')end}}end
local kg,kR=l0:get('acts'),de().terms
return{{'h',d(-7225)..w.name(E.town())},{'s',bo(B)..(kR>1 and d(-7226)..kR or'')},
{'bar',d(-457),c.health},{'bar',d(-7227),100-c.mood},{'bar',d(-7228),B.resp},{'bar',d(-7229),B.guard},{'img',28+#kg*46,function(C,h,n,r)s.bold(h,n+2,d(-7230),19)
for k,i in ipairs(kg)do
local bl,bm=n+28+(k-1)*46,B.act==k
s.round(h,bl,r,42)if bm then s.round(h+3,bl+3,r-6,36,6);s.fill(h+10,bl+9,8,8)end
s.bold(h+(bm and 26 or 12),bl+2,G(i[1])..(k==6 and B.dig>0 and' · '..B.dig..'%'or''),18)s.text(h+12,bl+22,cl(G(i[2])),15)
s.hit(h,bl,r,42,function()B.act=k end)end
end},{'g',{d(-7231),function()ly(28)end},{(B.kind or B.left>=dI)and d(-7232)or d(-7233),function()ly(L(dI,B.kind and dI or B.left))end},B.dig>=100 and{d(-7234),s.link('breakout')}or{d(-7235),x0},{d(-7236),s.link('plea')}}}
end
s.dealsMore[#s.dealsMore+1]={{'1m6','1m6'},'law'}s.spotMore[#s.spotMore+1]=function(e,b,k)local f=w.at(b,k)if not f or f.id~='court'and f.id~='police'or not w.isOpen(b,k)then return end
local q,c=a.st,W()e[#e+1]={'b',d(-7174),s.link('law')}
if f.id~='court'then return end
e[#e+1]={'s',d(-7237)}e[#e+1]={'b',d(-7238),function()
local j=a.rnd(q7.n)local o=q7:get(j)q.min,c.energy,c.did.jury=q.min+180,N(0,c.energy-8),q.day//7
fe('judge',{id='jury',lv=1,n=j,q=4,q2=5},function(bs)local K=L(b.gov,8*P*N(bs,25)//100)a.pay({b.id,'gov'},'hero',K,'jury')
a.note(G(o[1])..': '..cl(G(o[5]))..' '..(bs>=50 and d(-7239)or d(-7240))..' +'..a.money(K))
end)end,'3'..d(-7241),c.jail and d(-7139)or c.traits and c.traits.record and d(-7242)or c.did.jury==q.day//7 and d(-7243)or q.min+180>a.DAY and d(-466)or nil}
end
end
do
local a=Sim
local d,af,J,w,E,T,s=a.L,a.K,a.W,a.Town,a.Hero,a.A,a.U
local V,L,N,a6=a.clamp,math.min,math.max,a.hash
local a_={}a.Towns=a_
E.CAUSE.ruin={'1nC','1nC'}local cO=a.data(1241,0,12,"|res:01|left:02|sick:03|folk:04|find:05|caught:06|night:07|raze:08|revive:09|gone:0A|back:0B|theft:0C")local function Z(b)local q=a.st
q.tl=q.tl or{}local l=q.tl[b.id]if not l then l={};q.tl[b.id]=l end
return l
end
local function hr(bz,b,...)if a.Press and a.Press.note then a.Press.note('town',bz,b.id,...)else a.news(bz,b.id,...)end
end
local function iD(b)return a.Civic and a.Civic.scales and a.Civic.scales(b)end
local function gI(b,I)local l=Z(b)if l[I]==nil then
local c=a6(a.st.seed,b.id,I=='m'and 1 or I=='w'and 2 or 3,8801)l[I]=I=='m'and 12+c%50 or I=='w'and 25+c%40 or 30+c%30
end
return l[I]end
local l1={mine='m',sawmill='w',fishery='f'}function a_.dry(b,z)local I=l1[z];return I and gI(b,I)<=0 end
function a_.left(b,z)local I=l1[z]if not I then return end
local j,cn=gI(b,I),N(1,w.count(b,z))local n=j//cn
return a.T(cO:get('left')[n<=0 and 1 or n<=3 and 2 or n<=7 and 3 or n<=14 and 4 or 5])end
local BF=w.build
function w.build(b,M,...)
local f=af.list[M]if f and l1[f.id]and a.st and a.st.tl and a_.dry(b,f.id)then return end
local hX=select(2,...)if hX~=2 and not a_.allow and a_.gone(b)then return end
return BF(b,M,...)end
local function b2(b)local c=a.st.hero;return a.Echo and c and not c.dead and c.town==b.id end
local function Ca(b,l)local cB=cO:get('res')for C,I in ipairs{'m','w','f'}do
local v=cB[I]local z=v[1]local cn=w.count(b,z)local j=gI(b,I)if cn==0 then
if I=='w'and j<60 and a.year()%2==0 then l[I]=j+1 elseif I=='f'and j<60 then l[I]=j+1 end
elseif j>0 then
j=N(0,j-cn+(I=='f'and 1 or 0))l[I]=j
if j<=0 then
hr(v[3],b,w.pair(b))for k=1,#b.plots do
local hQ,g=w.at(b,k)if hQ and hQ.id==z and w.stageOf(g)~=2 then w.close(b,k,'dry')end
end
elseif j//cn<=2 and l.warn~=I then
l.warn=I
hr(v[4],b,w.pair(b))
if b2(b)then a.Echo.push('tl_warn',{})end
end
end
end
end
local function E9(b,l)local n=a.year()if l.sick or n-(l.sy or-99)<4 or w.pop(b)<30 then return end
local ck=iD(b)local rX,pd=ck and ck.care or 4,ck and ck.clean or 5
local aH=n<1900 and 60 or n<1930 and 40 or n<1950 and 22 or 8
if n>=1918 and n<=1920 then aH=300 end
local aX=aH*V(22-rX-pd,2,20)//12*(a.Rules and a.Rules.pct(b,'sick')or 100)//100
if a6(a.st.seed,b.id,n,8802)%1000>=aX then return end
local Q,bD=cO:get('sick'),{}for f,t in ipairs(Q)do if n>=t[4]and n<=t[5]then bD[#bD+1]=f end end
if#bD==0 then return end
a_.outbreak(b,(n>=1918 and n<=1920)and 4 or bD[a6(a.st.seed,b.id,n,8803)%#bD+1])end
function a_.outbreak(b,f,aZ)local l,n=Z(b),a.year()local ck=iD(b)local rX=ck and ck.care or 4
local Q=cO:get('sick')local t=Q[f]
l.sick,l.sk,l.sy=4+a6(a.st.seed,b.id,n,8804)%7,f,n
local il=w.pop(b)*t[3]*(14-rX)//10000
if il>0 then w.leave(b,il);a.st.outside=N(0,a.st.outside-il)end
if aZ then hr({'1o8','1o8'},b,w.pair(b),t[1],w.pair(aZ))
else hr(t[2],b,w.pair(b))end
if b2(b)then a.Echo.push('tl_sick',{})end
end
function a_.sick(b)local l=a.st.tl and a.st.tl[b.id];return l and l.sick and l.sk or nil end
local function E8(b,l,c)if not l.sick then return end
l.sick=l.sick-1
if l.sick<=0 then l.sick=nil;return end
if c and c.town==b.id and not c.ill and not c.dead and not c.jail and a.rnd(100)<=V(16-c.health//10,3,14)then
c.ill={sev=2,days=0,len=10}a.news({'1o9','1o9'},b.id,cO:get('sick')[l.sk][1])
if a.Body then a.Body.stop=a.T(cO:get('sick')[l.sk][1])end
end
end
function a_.tax(b)local X=a.st.civ and a.st.civ.of
if X and X.c==b.id and X.tax then return X.tax end
return b.tax or 10
end
function w.pull(b)return V(100-(a_.tax(b)-10)*8,40,140)end
function a_.lean(b)
local t=a.Civic and a.Civic.econ and a.Civic.econ(b)return t==4 and 2 or t==3 and 1 or 0
end
local function Fu(b)local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then return end
local iE,lq=b.tax or 10,a_.lean(b)local v=lq==2 and 1 or lq==0 and(iE>10 and-1 or iE<10 and 1)or 0
if a6(a.st.seed,b.id,a.year(),8805)%4==0 then v=v+a6(a.st.seed,b.id,a.year(),8806)%3-1 end
b.tax=V(iE+v,6,16)if b.tax>iE and b2(b)then a.Echo.push('tl_tax',{})end
end
local function BZ(b,c)if not c or c.dead or c.jail or c.army or c.town~=b.id or c.cash<500 then return end
local ck=iD(b)local h5=ck and ck.safe or 5
local aX=h5>=8 and 2 or(9-h5)*(9-h5)*2
if c.traits and c.traits.wary then aX=aX//2 end
aX=aX*(a.Rules and a.Rules.pct(b,'crime')or 100)//100
if a.rnd(1000)>aX then return end
local Q=cO:get('theft')
local f=c.home and c.home.town==b.id and a.rnd(3)or(a.rnd(2)==1 and 1 or 3)local K=L(c.cash,N(500,c.cash*(5+a.rnd(15))//100))a.pay('hero',{b.id,'folk'},K,'theft')a.news(Q[f],b.id,a.money(K))if a.Body then a.Body.stop=a.F(a.T(Q[f]),a.money(K));if a.Body.lived then a.Body.lived('robbed')end end
end
local function nY(b,l)return N(0,a6(a.st.seed,b.id,8810)%4-(l.died or 0))end
local function i4(o)return o.prod+o.trade==0 end
local function CF(b,l)local o=w.scan(b)if not l.gone and i4(o)and o.res<=3 and#b.plots>0 and(o.shut+o.ruins)>0 then
l.gone,l.razed=a.year(),nil
local i,e=a6(a.st.seed,b.id,8811)%6+1,a6(a.st.seed,b.id,8812)%6+1
l.who=o.res>0 and(i==e and tostring(i)or i..','..e)or(a6(a.st.seed,b.id,8813)%2==0 and'5'or nil)hr(cO:get('gone'),b,w.pair(b))if b2(b)then a.Echo.push('tl_empty',{})end
elseif l.gone and not(i4(o)and o.res<=3)then
l.gone,l.who,l.razed=nil,nil,nil
hr(cO:get('back'),b,w.pair(b))end
end
function a_.gone(b)local l=a.st and a.st.tl and a.st.tl[b.id];return l and l.gone end
local Dd=w.leave
function w.leave(b,j)local l=a.st and a.st.tl and a.st.tl[b.id]
local o=w.scan(b)if l and not a_.forced and i4(o)then
local aE=o.res-nY(b,l)if aE<=0 then return end
if j>aE then j=aE end
end
return Dd(b,j)end
local function CG(b,l)local n,o=a.year(),w.scan(b)if o.res>0 and a6(a.st.seed,b.id,n,8814)%7==0 then
l.died=(l.died or 0)+1
a_.forced=true;w.leave(b,1);a_.forced=nil
a.st.outside=N(0,a.st.outside-1)end
local dg=n-l.gone
local e9=a6(a.st.seed,b.id,n,8815)%100
local M
if J.around(b,'f')>0 and gI(b,'w')>=20 then M='sawmill'elseif J.around(b,'w')>0 and gI(b,'f')>=20 then M='fishery'
elseif J.around(b,'p')>0 then M='farm'else M='workshop'end
local aX=2+(M~='farm'and M~='workshop'and 4 or 0)+(w.rail(b)and 3 or 0)if dg>=5 and e9<aX then
a_.allow=true
local k=w.build(b,af.by[M],true)for C=1,2 do w.build(b,af.by.hut,true)end
a_.allow=nil
if k then
w.settle(b,8+a6(a.st.seed,b.id,n,8816)%6)l.gone,l.who,l.razed=nil,nil,nil
hr(cO:get('revive'),b,w.pair(b),a.lower(a.T(af.list[af.by[M]].name)))end
return
end
if dg>=20 and n>=1920 and not l.razed and e9>=95 then
local c=a.st.hero
for k=1,#b.plots do
local g=b.plots[k]if g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2 then b.plots[k]=0 end
end
w.touch(b)l.razed=n
hr(cO:get('raze'),b,w.pair(b))end
end
local hE,rW={},nil
local function wl()hE,rW={},nil end
a.on('begin',wl);a.on('load',wl)
function a_.capital(b)if rW~=a.st then hE,rW={},a.st end
local a8=b.nat or 1
local o=hE[a8]if o==nil then
o=false
for C,h in ipairs(a.st.towns)do if h.cap and(h.nat or 1)==a8 then o=h end end
hE[a8]=o
end
return o or nil
end
function a_.people(b)local l=Z(b)
if not l.np or l.npy~=a.year()then
local j,a8=0,b.nat or 1
for C,h in ipairs(a.st.towns)do if(h.nat or 1)==a8 then j=j+w.pop(h)end end
l.np,l.npy=j,a.year()end
return l.np
end
function a_.market(b)local l=Z(b)local A=a.st.day//28
if l.mm==A then return l.mr,l.mk and a.st.towns[l.mk],l.mkm,l.mrl end
local bA,aq,nu,o5=w.pop(b),nil,0,false
for C,by in ipairs(J.roadsOf(b.id))do
local D=a.st.towns[by[1]==b.id and by[2]or by[1]]local cm=w.pop(D)if cm>bA and(not aq or cm*100//(by[3]+20)>w.pop(aq)*100//(nu+20))then aq,nu,o5=D,by[3],by[4]==1 end
end
local cX
if not aq then
cX=#J.roadsOf(b.id)==0 and 40 or(w.rail(b)or b.cap)and 100 or 94
elseif o5 then cX=96
else
cX=V(92-nu//4+(a.year()>=1928 and 4 or 0),50,92)local gB=a.month()if gB==3 or gB==4 then cX=cX-15 end
end
l.mm,l.mr,l.mk,l.mkm,l.mrl=A,cX,aq and aq.id or nil,nu,o5
return cX,aq,nu,o5
end
local jr,oK={},nil
a.on('begin',function()jr,oK={},nil end);a.on('load',function()jr,oK={},nil end)local function ug(z)local q=a.st
if oK~=q then jr,oK={},q end
local c=q and q.hero
local X=q and q.civ and q.civ.of
return c and(c.town==z or X and X.c==z)end
local tv=a.pay
function a.pay(aZ,au,K,aN)tv(aZ,au,K,aN)if not a.st then return end
for es=1,2 do
local i=es==1 and aZ or au
if type(i)=='table'and i[2]=='gov'and ug(i[1])then
local l=jr[i[1]]if not l then l={};jr[i[1]]=l end
do
local ls=l.lg
if not ls then ls={};l.lg=ls end
local I=(es==1 and'-'or'+')..aN
local o=(ls[I..'_c']or 0)+K
ls[I]=(ls[I]or 0)+o//100
ls[I..'_c']=o%100
end
end
end
end
local FZ=w.week
function w.week(b,dB)if not dB then
if ug(b.id)then local l=jr[b.id]or{};jr[b.id]=l;l.lw,l.lg=l.lg,{}else jr[b.id]=nil end
end
return FZ(b,dB)end
local Bd=a.data(1253,0,14,"|project:01|tax:02|wages:03|upkeep:04|state:05|subsidy:06|remit:07|services:08|land:09|fine:0A|build:0B|repair:0C|loan:0D|rules:0E")
function a_.ledger(e,b)ug(b.id)local l=jr[b.id]local b3=l and l.lw
if not b3 then e[#e+1]={'s',d(-7320)};return end
e[#e+1]={'h',d(-7321)}
local my,F=0,0
for C,ok in ipairs{'+','-'}do
for I,y in pairs(b3)do
if I:sub(1,1)==ok and not I:find('_c',1,true)and y>0 then
local r=Bd:get(I:sub(2))e[#e+1]={'r',(ok=='+'and'+ 'or'- ')..(r and a.T(r)or I:sub(2)),a.money(y*100)}if ok=='+'then my=my+y else F=F+y end
end
end
end
e[#e+1]={'r',d(-5108),(my>=F and'+'or'-')..a.money((my>=F and my-F or F-my)*100)}end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local c=q.hero
for C,b in ipairs(q.towns)do
local l=Z(b)E8(b,l,c)
CF(b,l)end
local b=q.towns[c and c.town or 0]if b then BZ(b,c)end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local l=Z(b)Ca(b,l)if l.gone then CG(b,l)end
if(b.red or 0)>=26 then
local bD
for k=#b.plots,1,-1 do
local f,g=w.at(b,k)if not bD and f and f.cat=='prod'and w.stageOf(g)==0 and w.ownerOf(g)~=2 and not((f.tags or''):find('food',1,true)and#w.find(b,'food')<2)then bD=k end
end
if bD then
local C,ef=a_.market(b)hr({'1oQ','1oQ'},b,w.pair(b),w.at(b,bD).name,
ef and a.F(d(-7323),w.name(ef))or'')w.close(b,bD,'bust')end
end
b.red=0
E9(b,l)Fu(b)end
end)local function yM(b)local A=a.month()local mJ=a.winter()and 125 or(A>=8 and A<=10)and 85 or 100
local l=a.st.tl and a.st.tl[b.id]if l and l.sick then mJ=mJ+20 end
return mJ
end
for C,z in ipairs{'buy_food','meal'}do
local i=T.by[z]if i then
local aH=i.cost
i.cost=function(b,k)local o=type(aH)=='function'and aH(b,k)or aH;return o*yM(b or E.town())//100 end
end
end
local function se(b,k)local g=b.plots[k]return g and g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2
end
local function mh(b,k,jc)if a_.gone(b)then return false end
local c=a.st.hero
local ck=iD(b)local h5=ck and ck.safe or 5
if a.rnd(100)>V(h5*5+(jc and-10 or 0),4,45)then return false end
local ed=L(c.cash,300+h5*120)local aP=w.ownerOf(b.plots[k])
if ed>0 then a.pay('hero',{b.id,aP==1 and'gov'or'biz'},ed,'fine')end
return a.F(a.T(cO:get('caught')[aP==1 and 1 or 2]),a.money(ed))end
local function aD(z,ai,ec)ec.id,ec.cat,ec.name=z,'ruin',ai
ec.mins,ec.cost,ec.tire=ec.mins or 0,0,ec.tire or 0
ec.from,ec.to=ec.from or 0,ec.to or a.DAY+1
T.by[z]=ec
return ec
end
local function cZ(b,k)return a.lower(a.T(w.at(b,k).name))end
aD('ruin_look',{'1oS','1oS'},{mins=120,tire=15,from=60,to=780,
test=function(c,b,C,k)if not se(b,k)then return d(-7325)end
if c.did['ruin'..b.id..':'..k]==a.st.day then return d(-7326)end
end,run=function(c,b,C,k)
c.did['ruin'..b.id..':'..k]=a.st.day
local aj=mh(b,k)if aj then return aj end
local l=Z(b)local bH=(l.ex or''):find(','..k..',',1,true)if not bH then l.ex=(l.ex or',')..k..',';if#l.ex>200 then l.ex=','..k..','end end
local f7,mW=a_.gone(b),w.condOf(b.plots[k])==0
local Q,K=cO:get('find'),0
local r={}for f,t in ipairs(Q)do
local j=f7 and t[2]or t[3]if bH and(t[1]=='coin'or t[1]=='tins'or t[1]=='letters')then j=0 end
if mW and t[1]=='hurt'then j=j*2 end
r[f]=j;K=K+j
end
local e9,f=a.rnd(K),1
while e9>r[f]do e9=e9-r[f];f=f+1 end
local t,ct=Q[f],''local bF=t[1]if bF=='coin'then
local j=(f7 and 400 or 150)+a.rnd(f7 and 1600 or 500)a.pay('world','hero',j,'find');ct=a.money(j)elseif bF=='tins'then c.stock=L(21,c.stock+3)elseif bF=='letters'then E.fx({mood=5});ct=(l.gone or a.year())-5-a.rnd(30)
elseif bF=='photo'then E.fx({mood=2})elseif bF=='hurt'then E.fx({health=f==8 and-8 or-14,mood=-3},'ruin')elseif bF=='tramp'then E.fx({mood=-1})end
return a.F(a.T(t[4]),w.at(b,k).name and a.T(w.at(b,k).name)or'',ct)end})aD('ruin_sleep',{'1oV','1oV'},{
test=function(c,b,C,k)if not se(b,k)then return d(-7325)end end,run=function(c,b,C,k)local aj=mh(b,k,true)if aj then E.night('street');return aj..' '..d(-7328)end
local ai=cZ(b,k)E.night('ruin')c.energy=L(c.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(cO:get('night')[a.winter()and 2 or 1]),ai)end})aD('ruin_folk',{'1oX','1oX'},{mins=90,from=180,to=780,
test=function(c,b)local l=a.st.tl and a.st.tl[b.id]if not(l and l.gone and l.who)then return d(-7330)end
if(l.vis or-99)>a.st.day-7 then return d(-7331)end
end,run=function(c,b)local l=Z(b)l.vis=a.st.day
local c2={}for j in l.who:gmatch('%d+')do c2[#c2+1]=tonumber(j)end
local f=c2[a.st.day//7%#c2+1]E.fx({mood=6})if f==4 or f==2 then c.stock=L(21,c.stock+1)end
return a.T(cO:get('folk')[f][2])end})
local function n9(i,k,ej)local aj=T.can(i,nil,k)return{'b',a.T(i.name),function()local ae=T.run(i,nil,k)if a.st.hero.dead then a.forget();s.home('dead')elseif ae and i.id=='ruin_sleep'then a.save();s.home('hero')end
end,nil,aj}end
local function cS(e,b)
local l=a.st.tl and a.st.tl[b.id]if l and l.gone then
e[#e+1]={'note',a.F(d(-7332),l.gone)..(l.razed and d(-7333)or'')}
if l.who then
local cW={}for j in l.who:gmatch('%d+')do cW[#cW+1]=a.T(cO:get('folk')[tonumber(j)][1])end
e[#e+1]={'s',d(-7334)..table.concat(cW,d(-7335))..'.'}e[#e+1]=n9(T.by.ruin_folk)end
e[#e+1]={'s',d(-7336)}
end
if l and l.sick then e[#e+1]={'note',a.F(d(-7337),a.lower(a.T(cO:get('sick')[l.sk][1])))}end
e[#e+1]={'r',d(-7338),a_.tax(b)..'%'}
local bL=a_.capital(b)if bL and a_.ntax then e[#e+1]={'r',d(-7339),a_.ntax(b)..'%'}end
if w.scan(b).prod>0 then
local cX,ef,bQ,hZ=a_.market(b)e[#e+1]={'s',not ef and(cX<50 and d(-7340)or d(-7341))
or a.F(hZ and d(-7342)or cX>=75 and d(-7343)
or d(-7344),w.name(ef),bQ)}if a.month()==3 or a.month()==4 then if ef and not hZ and not(a.State and a.State.has(b,'mud'))then e[#e+1]={'s',d(-7345)}end end
end
local g=w.pull(b)e[#e+1]={'s',g>=110 and d(-7346)or g<=80 and d(-7347)or d(-7348)}
if a_.lean(b)>=1 then e[#e+1]={'s',a_.lean(b)==2 and d(-7349)or d(-7350)}end
for C,z in ipairs{'mine','sawmill','fishery'}do
if w.count(b,z)>0 or a.st.tl and a.st.tl[b.id]and a.st.tl[b.id][l1[z]]and a_.dry(b,z)then
local v=cO:get('res')[l1[z]]e[#e+1]={'r',a.T(v[2]),a_.left(b,z)}end
end
local mJ=yM(b)if mJ~=100 then e[#e+1]={'s',mJ>100 and d(-7351)or d(-7352)}end
end
local lb=s.screens.city
s.screens.city=function()local e=lb()cS(e,E.town())a_.ledger(e,E.town())return e
end
s.spotMore[#s.spotMore+1]=function(e,b,k)local f=w.at(b,k)if se(b,k)then
e[#e+1]={'s',a_.gone(b)and d(-7353)
or w.ownerOf(b.plots[k])==1 and d(-7354)or d(-7355)}
e[#e+1]=n9(T.by.ruin_look,k)e[#e+1]=n9(T.by.ruin_sleep,k)end
local bo=f and a_.left(b,f.id)if bo then e[#e+1]={'r',a.T(cO:get('res')[l1[f.id]][2]),bo}end
end
local l4=a.data(1267,0,8,"|why:01|w:02|s:03|c:04|h:05|f:06|t:07|n:08")local function n3()local j,bH={},{}for C,b in ipairs(a.st.towns)do local f=J.natOf(b);if not bH[f]then bH[f]=true;j[#j+1]=f end end
if#j<2 then j[#j+1]=j[1]%#J.NATIONS+1 end
return j
end
local function xv()local q=a.st
if not q or q.past then return end
local cc,bG,a8,F=q.seed,q.y0,n3(),{}local n=bG-50
while n<bG-1 do
local l=a6(cc,n,7101)local M=({'w','s','c','h','f','w','s'})[l%7+1]local i,e=a8[l//7%#a8+1],a8[l//70%#a8+1]if i==e then e=a8[(l//70+1)%#a8+1]end
local E7,aN=cO:get('sick'),l//700%5+1
if M=='s'then
aN=nil
for f,t in ipairs(E7)do if t[4]<=n and n<=t[5]and(not aN or l%2==0)then aN=f end end
if not aN then M='h'end
end
if M=='f'then e=a6(cc,n,7102)%#q.towns+1 end
F[#F+1]=n..' '..M..' '..i..' '..e..' '..(aN or 1)..' '..(2+l//3500%4)
n=n+4+l//5%9
end
q.past=F
end
a.on('begin',xv)s.journalTabs=s.journalTabs or{}s.journalTabs[#s.journalTabs+1]={{'1p8','1p8'},function(e)local q=a.st
xv()e[#e+1]={'note',a.T(l4:get('n'))}for k=#(q.past or{}),1,-1 do
local n,f,i,o,aN,d3=q.past[k]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
i,o,aN=tonumber(i),tonumber(o),tonumber(aN)local m
if f=='w'then m=a.F(a.T(l4:get('w')),J.natName(i),J.natName(o),a.T(l4:get('why')[aN]),d3)elseif f=='s'then m=a.F(a.T(l4:get('s')),a.T(cO:get('sick')[aN][1]),J.natName(i))elseif f=='f'then m=a.F(a.T(l4:get('f')),w.name(q.towns[o]or q.towns[1]))
else m=a.F(a.T(l4:get(f)),J.natName(i))end
e[#e+1]={'s',n..'. '..m}end
end}end

end}
