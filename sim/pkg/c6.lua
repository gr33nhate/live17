return{function()
do
local a=Sim
local d,G,ag,af,J,w,E,T,s,_,am=a.L,a.T,a.F,a.K,a.W,a.Town,a.Hero,a.A,a.U,a.People,a.Scene
local as,a5,V,ap,aA=s.screens,a.hash,a.clamp,a.money,a.pay
local L,N=math.min,math.max
local Q=40
local P={}a.Money=P
local function dk()
local n=a.st
local A=n.mon
if not A then A={ln={},own={},ipo={},o={},j={},g={}};n.mon=A end
return A
end
local function W()return a.st.hero end
local function bw(z,k)if k and k~=0 then return a.Self.fame(z,k)end local b=W();return b.fame and b.fame[z]or 0 end
local function cn(n)return a.Story.sums(n)end
local function gl(aG)local q=a.st
if q.min+aG>a.DAY then a.note(d(-466));return false end
q.min=q.min+aG
return true
end
local function aX(k)return k>=70 and d(-5122)or k>=50 and d(-5123)or k>=30 and d(-306)
or k>=15 and d(-307)or d(-5124)end
a.moneyOdds=aX
local function dF(k)return a.rnd(100)<=k end
local function gu(bP,at,aT,a8)s.ask(bP,at,aT,a8)end
local function BO(z,h,aT,eW,et)local i=T.by[z]
return{'b',aT or G(i.name),function()local ac=T.run(i,nil,h)if W().dead then a.forget();s.home('dead')elseif ac and et then et()end
end,eW,T.can(i,nil,h)}end
local function bz(I,lW)local l=a5(a.st.seed,I,lW)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41,tm=l//39360%4+1}
end
local function w_(z)local k=bw(z)return k>=50 and d(-5125)or k>=15 and d(-5126)or k>-15 and d(-5127)or k>-50 and d(-5128)or d(-5129)
end
local function wX(e,p,tq,qd,xJ)e[#e+1]={'img',104,function(t,h,m)a.Face.who(t,h,m,0.85,p)s.bold(h+104,m+6,ag(d(-5130),p.age),19);s.text(h+104,m+34,tq,17)if qd then s.text(h+104,m+58,qd,16)end
if xJ then s.text(h+104,m+80,xJ,16)end
end}end
local i1=a.data(1013,0,18,"|stage:01|brand:02|coin:03|good:04|bad:05|temper:06|hi:07|coax:08|pro:09|con:0A|serv:0B|care:0C|edu:0D|safe:0E|clean:0F|gift:0G|rank:0H|way:0I")local aH={g={'1He','1He'},s={'1Hf','1Hf'},b={'1Hg','1Hg'},h={'1Hh','1Hh'},m={'1Hi','1Hi'}}local function tx(f)for C,O in ipairs(dk().ln)do if O.k==f then return O end end end
local function h_(b)return b.job and a.Work.weekPay(b,b.job)or a.st.civ and a.st.civ.of and a.wx(1240)or 0 end
function P.limit()local b,c=W(),E.town()if(b.insolvent or 0)>a.st.day then return 0 end
local dr,aQ=b.job and a.Work.weekPay(b,b.job)*8 or a.st.civ and a.st.civ.of and a.wx(1240)*8 or 0,false
for j=1,#c.plots do if c.plots[j]>>16&3==2 then aQ=true;dr=dr+w.price(c,j)//4 end end
for C,O in ipairs(dk().ln)do if O.k~='s'then dr=dr-O.p end end
if b.traits and b.traits.record then dr=dr//2 end
if aQ and dr<1000*Q then dr=1000*Q end
if dr>0 then dr=dr//100*a.Self.lean(c)end
if(b.auditUntil or 0)>a.st.day then dr=dr+dr//5 end
if a.Press.active("panic",c.id)then dr=dr//2 end
return V(dr,0,4000000)//1000*1000
end
local function B9(f,K,m4,bL,ad)local A=dk()aA('world','hero',K,'loan')A.ln[#A.ln+1]={k=f,p=K,r=m4,w=bL,s=0,t=W().town,at=ad}
end
function P.owed()local k=0;for C,O in ipairs(dk().ln)do k=k+O.p end return k end
function P.papers()local A,k=dk(),0;for j,D in pairs(A.own)do local p=A.a[j];if p then k=k+D.n*p.p end end return k end
function P.billMax()return a.px(400*Q)end
function P.bill()for C,O in ipairs(dk().ln)do if O.k=='m'then return O.p end end return 0 end
function P.medical(K)local A=dk()aA('world','hero',K,'loan')for C,O in ipairs(A.ln)do if O.k=='m'then O.p=O.p+K;O.w=N(O.w,O.p//20);return end end
A.ln[#A.ln+1]={k='m',p=K,r=0,w=N(2*Q,K//20),s=0,t=W().town}end
local function gW(A,k)
table.remove(A.ln,k)a.news({'1Hj','1Hj'},0)end
local function Fh(k,K)local A,b=dk(),W()local O=A.ln[k]K=L(K,O.p)if b.cash<K then return a.note(a.F(d(-3978),ap(K)))end
aA('hero','world',K,'loan')O.p=O.p-K
if O.p<=0 then gW(A,k)end
end
local function jC(b,A,O)for j in pairs(A.own)do P.sell(j,false,true)end
if b.cash<O.p then
local ps,sd,jW
for C,c in ipairs(a.st.towns)do
for j=1,#c.plots do
if c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)then
local x=c.id*1000+j==O.at and 2000000000 or w.price(c,j)if x>(jW or 0)then ps,sd,jW=c,j,x end
end
end
end
if ps then
local ah=w.at(ps,sd).name
T.by.sell.run(b,ps,nil,sd)a.news({'1Hk','1Hk'},0,ah)
end
end
local h=L(b.cash,O.p)if h>0 then aA('hero','world',h,'loan');O.p=O.p-h end
end
local function xA(g,l)return g//48000*l+g%48000*l//48000 end
function P.service(dK)local K,cG=0,0
local A=a.st.mon
if A then for C,O in ipairs(A.ln)do
local g=O.p
cG=N(cG,O.s)
for j=1,dK do
g=g+xA(g,O.r)local ci=L(O.w,g)K,g=K+ci,g-ci
end
end end
return K,cG
end
local function DW(b,A)for k=#A.ln,1,-1 do
local O=A.ln[k]local p8=xA(O.p,O.r)local ci=L(O.w,O.p+p8)if b.cash<ci and b.cash+b.bank>=ci then aA('bank','hero',ci-b.cash,'deposit')end
O.p=O.p+p8
if b.cash>=ci then
aA('hero',{O.t,'biz'},L(p8,ci),'interest');aA('hero','world',ci-L(p8,ci),'loan')O.p,O.s=O.p-ci,0
else
O.s=L(5,O.s+1)if O.s==1 then a.news({'1Hl','1Hl'},0,ap(ci))
elseif O.s==3 then a.news({'1Hm','1Hm'},0)elseif O.s==4 then a.news({'1Hn','1Hn'},0)end
if O.s>=4 then jC(b,A,O)elseif O.s==3 then
local h=L(b.cash,O.p)if h>0 then aA('hero','world',h,'loan');O.p=O.p-h end
end
if O.s==5 and O.p>0 then
if not b.insolvent then
b.insolvent=a.st.day+336
b.defaulted=true
for C,p in ipairs(A.ln)do
p.r,p.w,p.s=0,N(1,p.w//2),0
end
a.news({'1Ho','1Ho'},0)
end
bw(O.t,-3);E.fx({mood=-6})end
end
if O.p<=0 then gW(A,k)end
end
end
local function dz(l)return l//10 ..d(-5235)..l%10 ..'%'end
as.bank=function()local b,A,c=W(),dk(),E.town()local bo=w.has(c,'bank')local e={{'h',d(-5236)},{'r',d(-5237),ap(b.bank)..d(-5238)}}
local hg=P.service(1)if hg>0 then
e[#e+1]={'r',d(-5239),ap(hg)}e[#e+1]={'r',d(-5240),ap(h_(b)*2//5)}end
if(b.insolvent or 0)>a.st.day then e[#e+1]={'s',d(-5241)..' '..(b.insolvent-a.st.day)}end
if bo then
e[#e+1]=s.moneyRow('put')e[#e+1]=s.moneyRow('take')else e[#e+1]={'s',d(-5242)}end
if b.debt then
e[#e+1]={'r',d(-1333),ap(b.debt)}e[#e+1]={'b',d(-5243)..ap(L(b.debt,10*Q)),function()a.Story.repay()end}
end
for k,O in ipairs(A.ln)do
e[#e+1]={'r',G(aH[O.k]),ap(O.p)}e[#e+1]={'s',dz(O.r)..d(-5244)..ap(O.w)..d(-5245)..G(i1:get('stage')[L(4,O.s)+1])}e[#e+1]={'b',d(-5246),function()
s.sum(G(aH[O.k]),d(-5247)..ap(O.p)..d(-5248)..ap(b.cash),L(O.p,b.cash),d(-5249),function(x)Fh(k,x)end)end,nil,b.cash<=0 and d(-790)or nil}end
if#A.ln==0 and not b.debt then e[#e+1]={'s',d(-5250)}end
if not bo then return e end
local dr=P.limit()e[#e+1]={'t',dr>0 and ag(d(-5251),ap(dr))or d(-5252)}
if tx('g')then e[#e+1]={'s',d(-5253)}elseif dr>0 then
e[#e+1]={'b',d(-5254),function()s.sum(d(-5255),d(-5256),dr,d(-5257),function(r2)
s.go('loan',{k='g',c=r2,fn=function()return true end,d=1,y=2})end)end,d(-4959)..ap(dr)}end
local yu=b.job
for C,g in ipairs(b.pp)do if g.rel>=60 then yu=true end end
e[#e+1]={'b',cn(d(-5258)),function()gu(d(-5259),cn(d(-5260)),d(-5261),function()B9('s',120*Q,75,8*Q)end)end,nil,
(b.insolvent or 0)>a.st.day and d(-5262)or tx('s')and d(-5253)or not yu and d(-5263)or nil}
return e
end
local function tV()local A,q=dk(),a.st
local i=A.a
if not i then
i={{k=1,p=1000,v=1000,h={}}}A.a=i
for z,c in ipairs(q.towns)do
local aC=w.count(c,'plant')>0 and af.by.plant or w.count(c,'factory')>0 and af.by.factory or w.count(c,'mine')>0 and af.by.mine
if aC and#i<7 and a5(q.seed,z,901)%4>0 then
local x=320+a5(q.seed,z,902)%40*40
i[#i+1]={k=2,c=z,u=aC,b=(#i+q.seed)%12+1,p=x*(70+a5(q.seed,z,903)%70)//100,v=x,o=x,h={}}end
end
if i[3]then i[3].x=q.day+60+a.rnd(490)end
end
local m,cj=a.year(),{}
for C,p in ipairs(i)do cj[p.k]=true end
if m>=1971 and not cj[3]then
for o=1,L(4,q.nn or 1)do
local x=500+a5(q.seed,o,905)%30*120
if o~=J.natOf(q.towns[1])then i[#i+1]={k=3,c=o,p=x,v=x,h={}}end
end
end
if m>=1976 and not cj[4]then i[#i+1]={k=4,p=2000,v=2000,h={}}end
if m>=2010 and not cj[5]then i[#i+1]={k=5,p=360,v=360,h={}}end
return i
end
local function pr(p)return i1:get('brand')[p.b]end
local function iJ(p)if p.k==2 then return'«'..G(pr(p))..'»'end
if p.k==3 then return G(i1:get('coin')[(p.c-1)%8+1])..' · '..J.natName(p.c)end
return p.k==1 and d(-5264)or p.k==4 and d(-5265)or d(-5266)end
local function nF(p)if p.k==2 then return G(af.list[p.u].name)..', '..w.name(a.st.towns[p.c])end
return p.k==3 and d(-5267)or p.k==1 and d(-5268)or p.k==4 and d(-5269)
or d(-5270)end
local function fa()local c=E.town()if a.year()>=1998 then return 3 end
if w.has(c,'bank')then return w.pop(c)>=1500 and 10 or 25 end
if a.year()>=1905 and w.has(c,'mail')then return 25 end
end
local function uQ(p,k)return k*p.p//1000*1000+k*p.p%1000 end
function P.buy(j,lp)local A,b,y=dk(),W(),fa()local p=A.a[j]if not y or p.dead then return a.note(d(-5271))end
local D=A.own[j]or{n=0,b=0}
local z9=p.p*(1000+y)local k=L(L(lp,b.cash,400000)*1000//z9,320000//p.p-D.n)if k<1 then return a.note(d(-5272))end
local o=(k*z9+999)//1000
aA('hero','world',o,'stock')D.n,D.b=D.n+k,D.b+o
A.own[j]=D
a.note(ag(d(-5273),k,ap(o)))end
function P.sell(j,iD,Dd)local A,y=dk(),fa()local p,D=A.a[j],A.own[j]if Dd then y=y or 25 end
if not y or not D then return a.note(d(-5274))end
local k=iD and N(1,D.n//2)or D.n
local x=k*p.p
local bY=x//1000*(1000-y)+x%1000*(1000-y)//1000
local aI=k==D.n and D.b or D.b//2
aA('world','hero',bY,'stock')D.n,D.b=D.n-k,D.b-aI
if D.n<1 then A.own[j]=nil end
a.note(ag(bY>=aI and d(-5275)or d(-5276),ap(bY),ap(math.abs(bY-aI))))
end
local function bH(p)if not p.s or a.st.day-p.s>120 then return d(-5277)end
if p.r==0 then return d(-5278)end
return p.r>=115 and d(-5279)or p.r<=87 and d(-5280)
or d(-5281)end
local function jc(A,j,p)p.p,p.v,p.x,p.dead=4,4,nil,true
A.nw={a.st.day,j,9}end
local function bR(bk,K)if K<=0 or a.st.towns[bk[1]][bk[2]]<K then return 0 end
aA(bk,'hero',K,'dividend')return K
end
local function Ec(A)local i,q=A.a,a.st
local bL=q.day//7
local function v(j,n,k)return a5(q.seed,bL,j*8+n)%k+1 end
local wD=v(0,0,420)==1
local K,e_=0,0
for j,p in ipairs(i)do
local cf,f=p.p,p.k
if f==2 and not p.dead then
local c=q.towns[p.c]local o=w.scan(c)local l_=p.o*((o.n[p.u]or 0)==0 and 50 or 70+(o.jobs>0 and(c.emp or 0)*30//o.jobs or 0))//100
p.v=N(24,p.v+(l_-p.v)//40+p.v*(v(j,1,41)-21)//2000)if v(j,2,60)==1 then
local co=v(j,3,2)==1
p.v,p.p=p.v*(co and 115 or 85)//100,p.p*(co and 108 or 92)//100
A.nw={q.day,j,co and v(j,4,4)or 4+v(j,4,4)}if next(A.own)then a.news({'«{1}»: {2}','"{1}": {2}'},0,pr(p),i1:get(co and'good'or'bad')[A.nw[3]-(co and 0 or 4)])end
end
if p.x then
p.p=p.p*126//125+1
if q.day>p.x then
jc(A,j,p)if next(A.own)then a.news({'1IY','1IY'},0,pr(p))end
end
else p.p=p.p+(p.v-p.p)//20 end
if not p.dead then p.p=N(4,p.p*(975+v(j,5,49))//1000);K=K+p.p*1000//p.o;e_=e_+1 end
elseif f==3 then
p.v=V((p.v*(995+v(j,1,9))+500)//1000,100,40000)if v(j,2,220)==1 then p.v=p.v*3//5;A.nw={q.day,j,10}end
p.p=N(50,p.p+(p.v-p.p)*3//10+v(j,3,21)-11)
elseif f==5 then p.p=V(p.p*(856+v(j,1,287))//1000,20,900000)end
if wD and(f==2 and not p.dead or f>=4)then p.p=N(4,p.p*62//100)end
local fj=p.h
fj[#fj+1]=cf
if#fj>24 then table.remove(fj,1)end
end
for C,p in ipairs(i)do if p.k==4 and e_>0 and A.mean then p.p=N(50,p.p*V(K//e_*1000//A.mean,500,1500)//1000)end end
A.mean=e_>0 and K//e_ or nil
if wD then
A.nw={q.day,0,11}if next(A.own)then a.news({'1IZ','1IZ'},0)end
end
A.q=(A.q or 0)+1
if A.q>=12 then
A.q=0
local bY,bN=0,1
for z,c in ipairs(q.towns)do if c.cap and c.nat==J.natOf(E.town())then bN=z end end
for j,D in pairs(A.own)do
local p=i[j]if p.k==1 then bY=bY+bR({bN,'gov'},D.n*10)elseif p.k==2 and not p.dead and not p.x then bY=bY+bR({p.c,'biz'},D.n*p.v*9//1000)
elseif p.k==4 and i[2]then bY=bY+bR({i[2+bL%e_].c,'biz'},D.n*p.p*7//1000)end
end
if bY>0 then a.news({'1Ia','1Ia'},0,ap(bY))end
end
end
local function Ev(A)local u=A.nw
local p=u and A.a[u[2]]if not u or a.st.day-u[1]>=14 then return end
if u[3]==11 then return d(-5283)end
if u[3]==10 then return iJ(p)..d(-5285)end
if u[3]==9 then return iJ(p)..d(-5286)end
return iJ(p)..': '..G(i1:get(u[3]>4 and'bad'or'good')[(u[3]-1)%4+1])end
local function wr(t,p,h,m,r,b)local fj,ec,eH=p.h,p.p,p.p
for C,x in ipairs(fj)do ec,eH=L(ec,x),N(eH,x)end
if(eH-ec)*16<p.p then ec,eH=ec-p.p//20-1,eH+p.p//20+1 end
local k,ao=#fj+1,{}for f=1,k do
local x=fj[f]or p.p
ao[#ao+1]=h+(f-1)*r//N(1,k-1);ao[#ao+1]=m+b-(x-ec)*b//(eH-ec)end
if k>1 then t:polyline(ao)end
end
local function wq(p)local D=p.h[N(1,#p.h-3)]or p.p
local k=(p.p-D)*100//N(1,D)return(k>0 and'+'or'')..k..'%'end
local function b1(c,j)local b=W();return c.plots[j]>>16&3==2 and c.plots[j]&63>0 and not(b.home and b.home.town==c.id and b.home.plot==j)end
local b3=1
as.stock=function()local A,c=dk(),E.town()local i=tV()local K=0
for j,D in pairs(A.own)do K=K+uQ(i[j],D.n)end
local e={{'h',d(-5287)},{'s',d(-5288)},{'t',d(-5289)..ap(K)},s.tabs({d(-5290),d(-5291),d(-5292)},b3,function(f)b3=f end)}
if b3==3 then
local di
for j=1,#c.plots do
if b1(c,j)then
local I,r=c.id*1000+j,w.price(c,j)local p=A.ipo[I]di=true
e[#e+1]={'r',G(w.at(c,j).name),d(-5293)..ap(r)..(p and ag(d(-5294),p.s)or'')}if p then e[#e+1]={'bar',d(-5295),p.m,p.m>=50 and d(-5296)or p.m>=15 and d(-5297)or d(-5298)}end
local t={'g'}for C,n in ipairs{10,25,40}do
t[#t+1]={n..'%',function()if r<5000*Q then return a.note(ag(d(-5299),ap(5000*Q),ap(r)))end
if(p and p.s or 0)+n>80 then return a.note(d(-5300))end
local bY=r//100*n*92//100
gu(ag(d(-5301),n),ag(d(-5302),ap(bY)),d(-5303),function()
aA('world','hero',bY,'issue')local u=A.ipo[I]or{s=0,m=60}u.s=u.s+n
A.ipo[I]=u
a.news({'1Iu','1Iu'},0,w.at(c,j).name,u.s)end)end}end
if p then
local o=r//100*p.s*11//10
t[#t+1]={d(-5305),function()
gu(d(-5306),ap(o)..'.',d(-5307),function()if W().cash<o then return a.note(ag(d(-3978),ap(o)))end
aA('hero','world',o,'issue');A.ipo[I]=nil
end)end}end
e[#e+1]=t
end
end
if not di then e[#e+1]={'t',d(-5308)}end
return e
end
local di
for j,p in ipairs(i)do
local D=A.own[j]if b3==1 or D then
di=true
e[#e+1]={'img',64,function(t,h,m,r)s.round(h-8,m,r+16,58)s.bold(h+2,m+6,iJ(p),18);s.text(h+2,m+32,D and d(-5309)..D.n..' · '..ap(uQ(p,D.n))or nF(p),15)
wr(t,p,h+270,m+10,70,38)s.bold(h+352,m+6,ap(p.p),17);s.text(h+352,m+32,p.dead and d(-5310)or wq(p),16)s.hit(h-8,m,r+16,58,function()s.go('paper',j)end)end}end
end
if not di then e[#e+1]={'t',d(-5311)}end
local n=Ev(A)if n then e[#e+1]={'s',n}end
return e
end
as.paper=function(j)local A,b,y=dk(),W(),fa()local p=A.a and A.a[j or 0]if not p then return{{'h',d(-5287)}}end
local D=A.own[j]local e={{'h',iJ(p)},{'s',nF(p)},{'img',150,function(t,h,m,r)
s.bold(h,m,ap(p.p),26);s.text(h+200,m+8,d(-5312)..wq(p),18)s.round(h-2,m+40,r+4,104);wr(t,p,h+4,m+48,r-8,88)end},{'t',D and ag(d(-5313),D.n,ap(uQ(p,D.n)),ap(D.b))or d(-5314)},
{'s',y and d(-5315)..dz(y)or d(-5316)}}if p.k==2 and not p.dead then
e[#e+1]={'t',bH(p)}e[#e+1]={'b',d(-5317),function()
if not gl(120)then return end
p.s,p.r=a.st.day,p.x and 0 or p.v*100//p.p
E.fx({energy=-8})end,nil,b.town~=p.c and d(-5318)..w.name(a.st.towns[p.c])..'.'or nil}if p.x and p.r==0 and p.s and a.st.day-p.s<=120 then
e[#e+1]={'b',d(-5319),function()
jc(A,j,p)local c=E.town()aA(c.biz>=60*Q and{c.id,'biz'}or'world','hero',60*Q,'story')bw(c.id,10)a.note(cn(d(-5320)))
a.news({'1J9','1J9'},0,pr(p))end}end
end
if y and not p.dead then
e[#e+1]={'b',d(-4041),function()s.sum(d(-5322),d(-5323),b.cash,d(-5324),function(x)P.buy(j,x)end)
end,nil,b.cash<=0 and d(-790)or nil}end
if D then e[#e+1]={'g',{d(-5325),function()P.sell(j,true)end},{d(-5326),function()P.sell(j)end}}end
return e
end
local FE=T.by.sell.run
T.by.sell.run=function(b,c,j,h)local A=dk()local I=c.id*1000+h
local p=A.ipo[I]local ci=p and w.price(c,h)//100*p.s
local F=FE(b,c,j,h)if p then aA('hero','world',L(b.cash,ci),'issue');A.ipo[I]=nil end
A.o[I]=nil
return F
end
local function Dv(b,A)
for I,p in pairs(A.ipo)do
local c,j=a.st.towns[I//1000],I%1000
if not b1(c,j)then A.ipo[I]=nil
else
local m=w.yield(c,j)aA('hero','world',L(b.cash,m*p.s//100),'issue')p.m=V(p.m+(m>0 and 1 or-3),0,100)if p.s>50 and p.m<15 then
a.news({'1JF','1JF'},0,w.at(c,j).name)
T.by.sell.run(b,c,nil,j)elseif a5(a.st.seed,a.st.day,I,7)%40==0 and c.id==b.town and am.waiting()==0 then am.push('sx_meet',{key=I})end
end
end
end
local function da(i,k)local p=dk().ipo[i.key];if p then p.m=V(p.m+k,0,100)end end
am.def('sx_meet',{t={'1JG','1JG'},
x=function(i)return G(w.at(a.st.towns[i.key//1000],i.key%1000).name)..d(-5329)end,
o={{function()return cn(d(-5330))end,function(i)if W().cash<10*Q then a.note(cn(d(-5331)));return false end
aA('hero',{W().town,'biz'},10*Q,'issue');da(i,12)return d(-5332)end},
{{'1JL','1JL'},function(i)da(i,dF(50)and 10 or-4);E.fx({mood=-2});return d(-5334)end},
{{'1JN','1JN'},function(i)da(i,16);E.fx({mood=-5});return d(-5336)end}}})am.def('sx_tip',{t={'1JP','1JP'},
x=function(i)return ag(d(-5338),iJ(dk().a[i.i]))end,o={{function()return cn(d(-5339))end,function(i)
local p=dk().a[i.i]if W().cash<30*Q or not fa()or p.dead then a.note(cn(d(-5340)));return false end
p.p=p.p*(dF(45)and 125 or 80)//100
P.buy(i.i,30*Q)return d(-5341)end},
{{'1JU','1JU'},function()E.fx({mood=1});return d(-5343)end}}})local ov=w.price
local function fr(c,j,g)local f=af.list[g&63]
return g>>6&3==2 or f.cap>0 and f.cap<=8 and g>>8&255==0 or a5(a.st.seed,c.id*1000+j,954+a.st.day//56)%5==0
end
local function h9(c,j)local f,g=w.at(c,j)if not f or g>>16&3~=0 or g>>6&3==1 or g>>18&15==0 then return end
local I=c.id*1000+j
local p=bz(I,951)
p.key,p.d,p.i,p.t,p.k,p.ad=I,dk().o[I]or{},j,c,f,fr(c,j,g)return p
end
function w.price(c,j)local x=ov(c,j)local A=a.st.mon
local v=A and A.o[c.id*1000+j]if v then
local aQ=(c.plots[j]or 0)>>16&3
if v.a and aQ==0 then return v.a end
if v.paid and aQ==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<x then return v.paid*5//4 end
end
return x
end
local function tu(p)local v=p.d
local tm=(p.ad and 100 or({135,180,110,115})[p.tm])*(100-E.q(5)*3)//100*(600-V(bw(p.t.id),-60,60))//600*(100-(v.m or 0))//100
if v.f then tm=tm*3//4 end
return ov(p.t,p.i)//100*N(tm,v.f and 54 or 72)
end
local function cs(p)p.d.u=a.st.day;dk().o[p.key]=p.d;return p.d end
local function cr(p)local aj=(p.d.no or 0)-a.st.day
if aj>0 then a.note(d(-5344)..aj..'.');return true end
end
local function ww(p)return V(({35,18,55,45})[p.tm]+E.q(5)*8+bw(p.t.id)//5+a.Self.regard(p.t)*4,5,90)end
local function yK(p)return V(22+({0,-18,5,30})[p.tm]+E.q(1)*6-bw(p.t.id)//4+(a.Self.is('cruel')and 8 or 0),5,85)end
local function i5(p,k)if cr(p)then return end
if W().cash<k then return a.note(d(-5345))end
if not gl(20)then return end
local v=cs(p)local l=k*100//N(1,tu(p)//100)//100
if l>=100 then
v.a,v.no,v.t=k,nil,nil
a.note(l>=160 and d(-5346)or ag(d(-5347),ap(k)))
return true
end
v.t=(v.t or 0)+(l<40 and 2 or 1)local bi=(E.q(5)>=2 and 4 or 3)-v.t
local n=l<40 and d(-5348)or l<75 and d(-5349)
or d(-5350)if bi<=0 then v.t,v.no=nil,a.st.day+10;n=n..d(-5351)
else n=n..d(-5352)..bi..'.'end
a.note(n)return bi<=0
end
local function Cs(p)local v=p.d
if cr(p)then return end
if v.day==a.st.day then return a.note(d(-5353))end
if(v.m or 0)>=15 then return a.note(d(-5354))end
if not gl(60)then return end
cs(p).day=a.st.day
if dF(ww(p))then
v.m=(v.m or 0)+5
a.note(d(-5355))
else
a.note(G(i1:get('coax')[p.tm]))if dF(25)then v.no=a.st.day+5 end
end
end
local function ou(p)local v,b,z=p.d,W(),p.t.id
if cr(p)then return end
if v.f then return a.note(d(-5356))end
if not gl(60)then return end
cs(p)if dF(yK(p))then
v.a,v.f=nil,1
bw(z,-5)return a.note(d(-5357))
end
v.no=a.st.day+30
local n=bw(z)>=25 and d(-5358)or p.tm==2 and d(-5359)or d(-5360)
bw(z,-3)if dF(26+(b.fame[z]<0 and 10 or 0))then
local em=L(b.cash,60*Q)if em>0 then aA('hero',{z,'gov'},em,'fine')end
E.fx({mood=-20})a.news({'1Jn','1Jn'},0,{'1Jo','1Jo'},ap(em))
n=n..d(-5363)end
a.note(n)end
for C,z in ipairs{'buy','buy_home'}do
local i=T.by[z]local oM,dl=i.test,i.run
i.test=function(b,c,j,h)local p=z=='buy'and h and h9(c,h)if p and not(p.d.a or p.ad)then return d(-5364)end
return oM(b,c,j,h)end
i.run=function(b,c,j,h)local A,I=dk(),c.id*1000+h
local v=A.o[I]local x=v and v.a and ov(c,h)local F=dl(b,c,j,h)A.o[I]=x and v.a<x*4//5 and{paid=v.a,u=a.st.day,f=v.f}or nil
return F
end
end
local l8={h={20,30,50},b={40,50,60},g={0}}
local mp={h={5,10,15,20},b={3,5,10},g={1,2,3,5}}local function m4(M,v,m)if M=='g'then return 104+(m-1)*4 end
return(M=='h'and 60 or 80)+(v==1 and 10 or v==3 and-5 or 0)+(m-1)*5
end
local function Ar(k,l,dp)local er=dp*48
return k//er+(k//100)*l//480*(er+1)//(2*er)+1
end
function P.own(M,al)return al*l8[M][1]//100 end
local function wj(M,b,r,al)if(b.insolvent or 0)>a.st.day then return d(-5262)end
local jm=h_(b)+(M=='b'and al//150 or 0)
if r>0 and P.service(1)+r>jm*2//5 then
return d(-5365)end
end
local function y2(M,b,c,r,al)local y0=wj(M,b,r,al)if y0 then return y0 end
if not w.has(c,'bank')then return d(-5366)end
if tx(M)then return M=='h'and d(-5367)or d(-5368)end
if M=='g'then if al>P.limit()then return ag(d(-5369),ap(N(0,P.limit())))end return end
if b.traits and b.traits.record then return d(-5370)end
local jm=h_(b)+(M=='b'and al//150 or 0)if M=='h'and jm==0 then return d(-5371)end
end
function P.credit(M,al,a8,I,v,m)local b=W()v,m=v or 2,m or 2
local k=al-al*l8[M][v]//100
local l=m4(M,v,m)local r=Ar(k,l,mp[M][m])if wj(M,b,r,al)then return false end
local hP=b.cash
aA('world','hero',k,'loan')
local ac=a8()if ac==false or M~='g'and b.cash>hP+k-al//2 then aA('hero','world',L(k,b.cash),'loan');return false end
local A=dk()A.ln[#A.ln+1]={k=M,p=k,r=l,w=r,s=0,t=b.town,at=I}a.news({'1Jy','1Jy'},0,aH[M],ap(k),ap(r))
return true
end
function P.creditRow(M,al,a8,I,et)local b=W()local de=y2(M,b,E.town(),0,al)return{'b',M=='h'and d(-5373)or d(-5374),function()s.go('loan',{k=M,c=al,fn=a8,key=I,after=et,d=2,y=2})end,
ag(d(-5375),ap(al*l8[M][1]//100)),de}end
as.loan=function(i)local b,c=W(),E.town()local M,al=i.k,i.c
local aQ=al*l8[M][i.d]//100
local k,l,dp=al-aQ,m4(M,i.d,i.y),mp[M][i.y]local r=Ar(k,l,dp)
local gH=#l8[M]==1
local e={{'h',G(aH[M])},{'r',gH and d(-5376)or d(-939),ap(al)}}if not gH then
e[#e+1]={'t',d(-5377)}local t={'g'}for v,x in ipairs(l8[M])do t[#t+1]={x..'%',function()i.d=v end,i.d==v}end
e[#e+1]=t
end
e[#e+1]={'t',d(-5378)}local t={'g'}for m,x in ipairs(mp[M])do t[#t+1]={ag(d(-5379),x),function()i.y=m end,i.y==m}end
e[#e+1]=t
if not gH then e[#e+1]={'r',d(-5380),ap(aQ)}end
e[#e+1]={'r',d(-5381),ap(k)}
e[#e+1]={'r',d(-5382),dz(l)..d(-5383)}e[#e+1]={'r',d(-5384),ap(r)..d(-818)}e[#e+1]={'r',d(-5385),ap(aQ+r*dp*48)}local aj=y2(M,b,c,r,al)e[#e+1]={'t',aj and d(-5386)..aj or d(-5387)}
e[#e+1]={'s',d(-5388)}
e[#e+1]={'b',d(-5389),function()if P.credit(M,al,i.fn,i.key,i.d,i.y)then s.back();if i.after then i.after()end;a.note(ag(d(-5390),ap(r)))end
end,nil,aj or b.cash<aQ and ag(d(-5391),ap(aQ))or nil}return e
end
local function lB(p)local b=W()local u=44-b.edu*8-E.q(4)*4
if u>44 then return d(-5392)end
u=N(6,u)local dd=tu(p)//100*(100+a5(a.st.seed,p.key,977)%(u+1)-u//2)//100
return ag(d(-5393),ap(dd*(100-u//2)),ap(dd*(100+u//2)))end
local K=0
as.owner=function(j)local c,b=E.town(),W()local p=j and h9(c,j)if not p then return{{'h',d(-5394)},{'t',d(-5395)}}end
local v,z=p.d,c.id
local e={{'h',_.name(p)}}
wX(e,p,d(-5396)..a.lower(G(p.k.name)),G(i1:get('temper')[p.tm]),w_(z))e[#e+1]={'t',G(i1:get('hi')[p.tm])}e[#e+1]={'t',v.a and d(-5397)..ap(v.a)or p.ad and d(-5398)..ap(w.price(c,j))
or v.f and d(-5399)or(v.m or 0)>0 and d(-5400)or d(-5401)}if not v.a then
e[#e+1]={'s',d(-5402)..aX(ww(p))..d(-5403)..aX(yK(p))..'.'}
e[#e+1]={'s',lB(p)}end
if v.a or p.ad then
local aD=p.k.cap>0 and p.k.cap<=8 and w.numOf(c.plots[j])==0 and w.isOpen(c,j)and'buy_home'or'buy'local al=w.price(c,j)e[#e+1]=BO(aD,j,d(-5404),ap(al),s.back)
local aJ=P.creditRow(aD=='buy_home'and'h'or'b',al,function()return T.run(T.by[aD],nil,j)and true or false end,p.key,s.back)aJ[5]=aJ[5]or T.can(T.by[aD],nil,j)and d(-5405)or nil
e[#e+1]=aJ
end
if not v.a then
e[#e+1]={'b',d(-5406),function()K=L(b.cash,tu(p)*4//5)//100;s.go('bid',j)end}e[#e+1]={'b',d(-5407),function()Cs(p)end}end
e[#e+1]={'b',d(-5408),function()
if cr(p)or not gl(30)then return end
E.fx({mood=2})local aw=_.chance(c,j,30)a.note(d(-5409)..(aw and' '..ag(d(-469),_.name(aw))or''))
end}if not v.a then e[#e+1]={'b',d(-5410),function()ou(p)end}end
return e
end
as.bid=function(j)local c,b=E.town(),W()local p=j and h9(c,j)if not p or p.d.a then return{{'h',d(-5411)},{'b',d(-1055),function()s.back()end}}end
local e={{'h',d(-5412)..a.lower(G(p.k.name))},{'t',d(-5413)},{'s',lB(p)}}
s.pad(e,b.cash//100,function()return K end,function(x)K=x end)e[#e+1]={'b',ag(d(-5414),ap(K*100)),function()if i5(p,K*100)then s.back()end end,nil,K<1 and d(-766)or nil}
return e
end
as.ads=function()local c=E.town()local e={{'h',d(-5415)},{'s',w.name(c)..d(-5416)}}local c6=0
for j=1,#c.plots do
local g=c.plots[j]if g==0 then
c6=c6+1
if c6<=3 then e[#e+1]={'b',d(-5417),function()s.go('spot',j)end,ap(w.land(c))}end
elseif g>>16&3==0 and g>>6&3~=1 and g>>18&15>0 and fr(c,j,g)then
e[#e+1]={'b',G(w.at(c,j).name)..(g>>6&3==2 and d(-5418)or''),function()s.go('spot',j)end,ap(w.price(c,j))}end
end
if#e==2 then e[#e+1]={'t',d(-5419)}end
return e
end
local function Fi(c)if not w.has(c,'ads')then return end
local B=dk().j[c.id]or{r=0}local p=bz(c.id*1000,3000)p.j,p.honest=B,p.tm==2 or p.tm==3
return p
end
local function jU(c,B,d9)local f=a.rnd(4)local bB=i1:get(d9 and'pro'or'con')[f]
bw(c.id,d9 and 4 or-4)B.last={a.st.day,f,d9}a.news({'1Ki','1Ki'},c.id,ag(G(bB),E.name()),d9 and'+4'or'-4')return ag(G(bB),E.name())end
as.press_man=function()local c,b=E.town(),W()
local p=Fi(c)if not p then return{{'h',d(-5421)},{'t',d(-5422)}}end
local B,Y=p.j,a.st.day
local e={{'h',_.name(p)}}wX(e,p,d(-5423),p.honest and d(-5424)or d(-5425),w_(c.id))
e[#e+1]={'t',B.r>=25 and d(-5426)or B.r<=-25 and d(-5427)
or d(-5428)}e[#e+1]={'s',(B.hush or 0)>Y and d(-5429)or(B.paid or 0)>Y and d(-5430)or B.r>=25 and d(-5431)
or B.r<=-25 and d(-5432)or d(-5433)}if B.last and Y-B.last[1]<7 then e[#e+1]={'s',d(-5434)..ag(G(i1:get(B.last[3]and'pro'or'con')[B.last[2]]),E.name())}end
local al=(25+(w.pop(c)>=3000 and 60 or 40))*Q
local function aD(aT,aG,a8,eW,de)e[#e+1]={'b',aT,function()if B.day==Y then return a.note(d(-5435))end
if not gl(aG)then return end
B.day=Y
dk().j[c.id]=B
a.note(a8())end,eW,de}end
aD(d(-5436),60,function()B.r=L(100,B.r+5+a.rnd(5));return d(-5437)end)
aD(d(-5438),90,function()B.int=Y;return d(-5439)..jU(c,B,B.r>-25)end,nil,Y-(B.int or-99)<28 and d(-5440)or nil)aD(d(-5441),60,function()
if p.honest then B.r=N(-100,B.r-35);return d(-5442)..jU(c,B,false)end
aA('hero',{c.id,'folk'},al,'bribe')B.paid,B.r=Y+120,N(B.r,20)return d(-5443)
end,ap(al),b.cash<al and d(-226)or nil)aD(d(-5444),60,function()if dF(V(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then B.hush,B.r=Y+180,L(B.r,-20);return d(-5445)end
B.r=N(-100,B.r-40)return d(-5446)..jU(c,B,false)end)return e
end
a.on('week',function()local q=a.st
local b,A=q.hero,q.mon
if not A or not b or b.dead then return end
local Y,c=q.day,E.town()if A.ln[1]then DW(b,A)end
if A.a then
Ec(A)if next(A.own)and fa()and am.waiting()==0 and a5(q.seed,Y,5,71)%30==0 then
local j=2+a5(q.seed,Y,6,71)%(#A.a-1)if A.a[j].k==2 and not A.a[j].dead then am.push('sx_tip',{i=j})end
end
end
if next(A.ipo)then Dv(b,A)end
for I,v in pairs(A.o)do
local bg=Y-(v.u or 0)if v.paid then if not v.f and bg>=336 then A.o[I]=nil end
elseif bg>56 then A.o[I]=nil end
end
local B=A.j[c.id]if B and B.r~=0 and(B.hush or 0)<Y and w.has(c,'ads')and a.rnd(6)==1 then
if(B.paid or 0)>Y or B.r>=25 then jU(c,B,true)elseif B.r<=-25 then jU(c,B,false)end
end
end)local function aa(bB,ah,ij)s.dealsMore[#s.dealsMore+1]={bB,ah,ij}end
aa({'1Hq','1Hq'},'bank')aa({'1Id','1Id'},'stock')
aa({'1Kd','1Kd'},'ads')aa({'1L7','1L7'},'press_man',function()return w.has(E.town(),'ads')end)s.spotMore[#s.spotMore+1]=function(e,c,j)local p=h9(c,j)if p then e[#e+1]={'b',d(-5448).._.name(p),function()s.go('owner',j)end,(p.d.a or p.ad)and d(-5449)or nil}end
local f=w.at(c,j)local n=f and w.isOpen(c,j)and f.tags or''if n:find('bank',1,true)then
e[#e+1]={'b',d(-5450),s.link('bank')}e[#e+1]={'b',d(-5451),s.link('stock')}
elseif n:find('ads',1,true)then e[#e+1]={'b',d(-5452),s.link('press_man')}end
end
end
do
local a=Sim
local d,af,J,w,E,s,_,am,T=a.L,a.K,a.W,a.Town,a.Hero,a.U,a.People,a.Scene,a.A
local as,V,G,ag,ap,a5,aA=s.screens,a.clamp,a.T,a.F,a.money,a.hash,a.pay
local L,N=math.min,math.max
local aB={}a.Biz=aB
local ak=a.data(1031,63,63,nil)local function q()local n=a.st.biz
if not n then n={f={},sk={},nx=0,id=1};a.st.biz=n end
return n
end
local function W()return a.st.hero end
local function gn()return a.st.day end
local function hH(I)return a.st.towns[I//1000],I%1000 end
local function b1(c,j)
local g=c and c.plots[j]local f=g and g>>16&3==2 and af.list[g&63]if f and f.cap==0 then return f end
end
local function ad(I)local c,j=hH(I)local f=b1(c,j)return c,j,f,f and q().f[I]end
local function DE(f,R)return R:find(' '..f.id..' ',1,true)end
local A4,iY=' workshop factory plant ',{}
for k,z in ipairs{'cafe','bath','inn','cinema',0,'farm','restaurant','market','shop','tavern'}do iY[z]=37+k end
local rR={'mine','farm','sawmill','fishery','factory'}local function bw(z,k)a.Self.fame(z,k)end
local function wg(c)for e=1,5 do if w.count(c,rR[e])>0 then return e end end
return a5(a.st.seed,c.id,85)%5+1
end
local function Z(I)local n=q()local y=n.f[I]if y then return y end
local c,j=hH(I)local f=b1(c,j)if not f then return end
y={k=c.plots[j]&63,m=0,pm=2,lv=1,g=1,rm='',o=1,r=40,ag=0}if DE(f,A4)then y.b=aB.br or wg(c)end
if f.id=='bank'then y.bl,y.tr,y.dp=2,50,0 end
if f.id=='paper'then y.tn,y.r,y.cc=1,50,w.pop(c)//8+50 end
n.f[I]=y
return y
end
local function bz(I,lW)local l=a5(a.st.seed,I,lW,85)return{f=l%5<2,n=l//5%12+1,s=l//60%16+1,age=30+l//960%41}end
local aX=a.moneyOdds
local function cG(aG)if a.st.min+aG>a.DAY then a.note(d(-466));return true end
end
local function dv(k)if W().cash<k then a.note(d(-5992)..ap(k)..'.');return true end
end
local function bR(bk,k)local ea=a.st.towns[bk[1]][bk[2]]k=L(k,N(0,ea))if k>0 then aA(bk,'hero',k,'biz')end
return k
end
local function dI(k,bk,Em)if Em and dv(k)then return end
k=L(k,N(0,W().cash))if k>0 then aA('hero',bk,k,'biz')end
return k
end
local function e2()local F={}for I in pairs(q().f)do F[#F+1]=I end
table.sort(F)return F
end
local function bP(I)local c,j=hH(I)local y=q().f[I]return G(w.at(c,j).name)..(y and y.b and' · '..G(ak:get(49)[y.b][1])or'')end
local function d8(O,z)for k,h in ipairs(O)do if h.id==z then return h,k end end end
local function mG(eS)for C,I in ipairs(e2())do if q().f[I][eS]then return q().f[I],I end end end
local function n8(c)if W().town~=c.id then a.note(d(-930))else return true end end
local function cF(a8,i,e)return function()a8(i,e)end end
local function hi(dV,at,l7,a8,i,e)return function()s.ask(dV,at,l7,cF(a8,i,e))end end
local function gf()return a.year()*12+a.month()end
local function q8(c,f,D)return(a5(c.id*13+f*7,gf(),861)%4+D*(c.id%2==0 and 1 or 3))%4 end
local function fY(y)return(y.m==3 and 5 or y.m+1)+select(2,y.rm:gsub('o',''))end
local it={s=4,p=5,l=8,d=5,w=5}local function Ag(y)return y.bl==1 and 50 or y.bl==2 and 26 or 12 end
function aB.pct(c,j,y,f)local b,x,l=W(),100,y.rv
local function h(k)x=x*k//100 end
if y.m==0 and(b.town~=c.id or b.jail or b.army)then x=40 end
h(100-L(12,N(0,w.count(c,f.id)-1)*2)+(y.family and 5 or 0))h(y.m==2 and 108 or y.m==3 and 122 or 100)if(y.inspected or 0)>a.st.day then h(108)end
h(100+(y.lv-1)*35)if f.cat=='prod'and y.lv>fY(y)then h(62)end
local aa=(y.g-1)*15
for o in y.rm:gmatch('.')do aa=aa+(it[o]or o:find('%u')and 6 or 0)end
h(100+aa)h(y.pm==1 and 92 or y.pm==3 and 110 or 100)h(60+w.condOf(c.plots[j])*4)if l then if l.m=='gone'then h(106)else h(60+l.sh*4//5);h(l.m=='war'and 88 or l.m=='pact'and 110 or 100)end end
if iY[f.id]then
local cM=q8(c,y.k,y.o)h((cM==0 and 60 or cM==1 and 90 or cM==2 and 115 or 140)-L(5,y.sm or 0)*7)end
if iY[f.id]or y.tn then h(70+y.r*3//5)end
if y.bl then h(y.bl==1 and 80 or y.bl==3 and 125 or 100);h(70+y.tr*3//5)end
if y.tn then h(y.tn==2 and 110 or y.tn==1 and 97 or 100)end
if y.b then
h(w.count(c,rR[y.b])>0 and 106 or 94)end
if y.bo then h(120)end
if y.dl then h(130)end
if y.id then x=0 end
local xZ=a5(a.st.seed,gn()//7,c.id*1000+j,77)%100
h(xZ<15 and 75 or xZ>=85 and 120 or 100)return V(x,0,300)end
local jH=w.yield
function w.yield(c,j)
local m=jH(c,j)local n=a.st.biz
local y=m>0 and n and n.f[c.id*1000+j]local f=y and b1(c,j)return f and m*aB.pct(c,j,y,f)//100 or m
end
local function aI(c,j)return N(100,jH(c,j)*4)end
local function ye(c,j,bI)return N(5,jH(c,j)*bI//20)end
local function aw(i)return i.fr or i.p and bz(i.b or 0,i.p)end
local function cX(n,i,K)local p=aw(i)n=a.Story.sums(n:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(n:gsub('{(%a)}',function(o)if o=='n'then return p and _.name(p)or''end
if o=='m'then return ap(i.v or 0)end
if o=='b'then return i.b and bP(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return ap(o=='s'and K or o=='c'and i.c or 0)end))end
local function ctx(i)local o={}if i.b then
local c,j,f,y=ad(i.b)o.t,o.i,o.f=c,j,y
o.r=y and y.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=d8(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
local function pl(X,i,o)return X=='a'and(i.v or 0)or X=='c'and o.i and w.price(o.t,o.i)or o.i and aI(o.t,o.i)or 100
end
local function ev(h,o)local p,l=E.q(h[1]),o.r
local k=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and l then k=k-5+(l.k or 0)*8+(l.t==3 and 18 or l.t==4 and-20 or 0)end
return V(k,8,92)end
local function a2(bv,o)local l,y,k=o.r,o.f,a.rnd(100)if type(bv)=='number'then return o.i and w.condOf(o.t.plots[o.i])>=bv end
if bv=='sh'then return k<=V((l and l.sh or 50)+E.q(4)*3+5,10,90)end
if bv=='t1'then return l and l.t==1 or k<=ev({5,10},o)end
if bv=='back'then return not l or l.t~=2 or a.rnd(3)==1 end
if bv=='paper'then return mG('tn')~=nil end
return k<=V(33+(y and y.r or 50)//2+E.q(4)*3,10,90)
end
local AY={[5]='bribe',[34]='extortion',[32]='bribe'}local aM
local function qC(o,k,F)local y,c=o.f,o.t
local xL=k-y.dp*Ag(y)//100
if xL>0 and not dI(xL,{c.id,'folk'},true)then
dI(W().cash,{c.id,'folk'})bw(c.id,-35)c.plots[o.i]=c.plots[o.i]&~(3<<16)
w.touch(c)q().f[c.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
y.dp,y.tr=N(0,y.dp-k),L(95,y.tr+14)F[#F+1]=cX(G(ak:get(63)[1]),{},k)end
local function Dg(pY)for C,g in ipairs(W().pp)do if pY and g.n==pY.n and g.s==pY.s and g.f==pY.f then return g end end
end
local function dM(h,i,o,F,nS)local b,y,l,p,Y=W(),o.f,o.r,o.q,gn()local bk,n={o.t.id,'biz'},q()local k=h.pay or h.get
if k then
k=k*pl(h.of,i,o)//100
if h.pay then k=dI(k,bk,not nS);if not k then return end else k=bR(bk,k)end
o.sum=k
end
k=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*w.price(o.t,o.i)//100
if k then
local t={o.t.id,h.capa and'gov'or'folk'}if k<0 then k=dI(-k,t,not nS);if not k then return end else k=bR(h.capa and t or bk,k)end
o.sum=k
end
if h.cash then if h.cash>0 then bR(bk,h.cash*40)elseif not dI(-h.cash*40,bk,not nS)then return end end
if h.buy or h.addm then
k=(i.v or 0)*(h.buy or 100)//100
if h.buy and#n.sk>=4 then a.note(d(-5993));return end
if not dI(k,bk,true)then return end
if h.buy then
n.sk[#n.sk+1]={id=n.id,fr=i.fr,x=i.x,p=k,v=k,pc=h.buy==100 and 50 or 25,q=V((i.q or 50)+(h.qa or 0),5,95),t=Y+168,dv=0,d=Y,town=o.t.id}n.id=n.id+1
elseif p then p.p,p.v,p.q=p.p+k,p.v+k*19//20,L(80,p.q+5)end
end
if h.sellq and p then o.sum=bR(bk,(i.v or 0)*h.sellq//100);table.remove(n.sk,select(2,d8(n.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=V(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then n.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=ev({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=Y+1}end
local g=Dg(i.fr)if g and(h.rel or h.buy)then g.rel=V(g.rel+(h.rel or 10),0,100)end
if l then
l.sh=V(l.sh+(h.sh or 0),5,95)l.s=V(h.stto or l.s+(h.st or 0),5,95)l.k=(l.k or 0)+(h.k or 0)if h.mode then l.m,l.u,l.mine=h.mode,Y+h.w*7,h.mine end
if h.bonus then l.b,l.bw=h.bonus[1],h.bonus[2]end
if h.owe then l.owe,l.due=(o.sum or 0)*6//5,Y+180 end
if h.back then o.sum=bR(bk,l.owe or 0)end
if h.back~=nil then l.owe,l.due=nil,nil end
if h.gone then l.m,l.u,l.sh,l.owe='gone',Y+h.gone*7,80,nil end
end
if y then
if h.mgr then y.m,y.mp=N(y.m,h.mgr),l and l.p end
y.dl,y.bo,y.id=h.deal or y.dl,h.boost or y.bo,h.idle or y.id
y.r=V(y.r+(h.nm or 0),3,100)if y.tr then y.tr=V(y.tr+(h.tr or 0),2,95)end
if y.dp then y.dp=y.dp*(100+(h.depd or 0))//100 end
y.tn=h.tone or y.tn
end
if h.cond and o.i then g=o.t.plots[o.i];o.t.plots[o.i]=w.setCond(g,V(w.condOf(g)+h.cond,1,10));w.touch(o.t)end
if h.btr then local e=mG('bl');if e then e.tr=V(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,AY[i.k]or'illegal',N(400,pl(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=bR(bk,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);w.touch(o.t)n.f[i.b]=nil
end
if h.yes then F[#F+1]=cX(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=cX(G(h.s),i,o.sum)end
if h.run and y then qC(o,(i.v or 0)*h.run//100,F)end
if h.suit then aM(33,{b=i.b,p=a.rnd(900),v=pl(nil,i,o)*3},true)end
local ac
if h.try then ac=a.rnd(100)<=ev(h.try,o)elseif h.pc then ac=a.rnd(100)<=h.pc elseif h.on then ac=a2(h.on,o)end
local m=ac~=nil and(ac and h.ok or h.bad)return not m or dM(m,i,o,F,true)
end
aB.apply=dM
local function so(i,k)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-5994)end
local F={}return dM(ak:get(i.k).o[k][2],i,o,F)and table.concat(F,' ')
end
local function ts(h)return type(h)~='table'or not h.law and ts(h.ok)and ts(h.bad)end
local function aT(i,k)local D=ak:get(i.k).o[k]if D[2].pay then i.c=D[2].pay*pl(D[2].of,i,ctx(i))//100 end
local n=cX(G(D[1]),i)if not ts(D[2])and not n:find(d(-5995),1,true)then n=n..d(-5996)end
return n
end
local lh={}for k=1,4 do lh[k]={function(i)return aT(i,k)end,function(i)return so(i,k)end}end
am.def('bz',{t=function(i)return G(ak:get(i.k).t)end,x=function(i)return cX(G(ak:get(i.k).x),i)end,who=aw,o=setmetatable({},{__index=function(C,k)
local u=a.st.scenes and a.st.scenes[1]return u and u.id=='bz'and ak:get(u.a.k).o[k]and lh[k]or nil
end})})aM=function(f,i,GA)local n=q()if not GA and(gn()<n.nx or am.waiting()>0)then return end
i.k=f
if am.push('bz',i)then n.nx=gn()+21;return true end
end
local function fB(l)return l.s>=75 and d(-5997)or l.s>=50 and d(-5998)or l.s>=28 and d(-5999)or d(-6000)end
local function E5(y,l,c,j)
local i=44+(54-l.s)*3//5+(w.condOf(c.plots[j])-8)*3+(y.m==0 and 4 or y.m==1 and 0 or y.m==2 and 5 or 10)+(y.pm==1 and 14 or y.pm==3 and-14 or 0)+(l.bw and l.b or 0)+select(2,y.rm:gsub('[dw]',''))*5
if l.m=='war'then i=i+(l.mine and 20 or-14)end
return V(i,5,95)end
local function k1(l)
local O={}if l.owe and gn()>=l.due then return 10 end
if l.s<=12 then return 9 end
if l.m~='war'then O[1]=2;if l.t==4 then O[2]=2 end end
O[#O+1]=3;O[#O+1]=5
if(l.k or 0)<2 and l.t~=1 then O[#O+1]=6 end
if not l.m and l.t~=4 then O[#O+1]=4 end
if l.s>=60 and l.sh<45 then O[#O+1]=7 end
if a.rnd(4)==1 then O[#O+1]=8 end
for k=#O,1,-1 do if O[k]==l.last then table.remove(O,k)end end
return O[a.rnd(#O)]end
local function aO(k,I,l)local n,p=ak:get(62)[k],bz(I,l.p)local function ez(x)return(x:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({ez(n[1]),ez(n[2])},0,w.pair((hH(I))),_.pairs(p))end
local function Fp(I,y,c,j)local l,Y=y.rv,gn()if not l or l.m=='gone'and Y>=l.u then
if y.ag<8 then return end
local dE=l and(l.old or 0)+1 or 0
l={p=500+dE*7+a.rnd(400),t=a.rnd(4),s=V(26+a.rnd(30)+dE*8,20,85),sh=50,l=Y,d=-99,old=dE}
y.rv=l
return aM(1,{b=I,p=l.p},true)end
if l.m=='gone'then return end
if l.bw then l.bw=l.bw>1 and l.bw-1 or nil end
l.sh=V(l.sh+V((E5(y,l,c,j)-l.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if y.ag%2==0 then l.s=V(l.s+(50-l.sh)//40+(l.m=='war'and-2 or 0)+(l.s<45 and 1 or l.s>78 and-1 or 0),5,95)end
local k
if l.m=='war'and Y>=l.u then k=1 end
if l.m=='pact'then
if a.rnd(1000)<=11 then
k,l.sh=2,V(l.sh-4,5,95)if a.Law then a.Law.open(c.id,'illegal',aI(c,j)*9//10,nil,3)end
elseif l.t==2 and a.rnd(100)<=2 then k,l.sh=3,V(l.sh-12,5,95)elseif Y>=l.u then k=4 end
end
if k then l.m,l.mine=nil,nil;aO(k,I,l)end
if Y-(l.l or 0)>(l.s<=12 and 14 or 84)and a.rnd(5)==1 then
local f=k1(l)if f and aM(f,{b=I,p=l.p,v=f==7 and w.price(c,j)*(80+l.s//2)//100 or l.owe})then l.l,l.last=Y,f end
end
end
local function B8(I,y,c,j,f)
local b,Y,n=W(),gn(),q()y.ag=y.ag+1
y.w=w.yield(c,j)for C,k in ipairs{'bo','dl','id'}do if y[k]then y[k]=y[k]>1 and y[k]-1 or nil end end
if w.stageOf(c.plots[j])~=0 then return end
if y.m>0 then
local k=ye(c,j,y.m)if b.cash>=k then aA('hero',{c.id,'folk'},k,'wages')
else y.m,y.mp=0,nil;a.news({'1Tn','1Tn'},0,w.pair(c))end
end
if iY[f.id]then
local cM=q8(c,y.k,y.o)y.sm=y.was==y.o and L(5,(y.sm or 0)+1)or 0;y.was=y.o
y.r=V(y.r+(cM==0 and-2 or cM-1),5,(b.town==c.id or y.m>0)and 100 or N(45,y.r-2))if b.town==c.id and a.rnd(4)==1 then aM(15+a.rnd(7),{b=I})end
end
local bN,qD=w.price(c,j)if y.bl then
local au=L(bN*(60+y.tr*85//100)//100,N(0,c.folk)*2)y.dp=N(0,y.dp+(au-y.dp)*(au>y.dp and 6 or 14)//100)
if y.ag%4==0 then y.tr=V(y.tr+1+(2-y.bl)+(60-y.tr)//16,2,95)end
if y.dp>bN//2 and a.rnd(10000)<=(y.bl==1 and 2 or y.bl==2 and 6 or 7)*(y.tr<35 and 60 or 20)then aM(23,{b=I,v=y.dp*(30+a.rnd(30))//100},true)end
qD=23
end
if y.tn then
local au=(w.pop(c)*2//5+100)*(y.tn==1 and 25+y.r*9//10 or y.tn==2 and 45+y.r*3//4 or 40+y.r//2)//100
y.cc=N(50,y.cc+(au-y.cc)//12)local ht=y.tn==1 and 82 or y.tn==2 and 22 or 34
if y.ag%2==0 then y.r=y.r+(ht>y.r and 1 or ht<y.r and-1 or 0)end
if y.ag%8==0 then bw(c.id,y.r>=60 and 2 or y.r<25 and-1 or 1)end
if a.rnd(1000)<=(y.tn==2 and 14 or y.tn==1 and 4 or 2)then aM(33,{b=I,p=a.rnd(900),v=aI(c,j)*3})end
qD=33
end
if f.cat=='prod'and a.rnd(10000)<=(y.m==0 and 300 or y.m==1 and 255 or y.m==2 and 150 or 75)*(y.rm:find('n',1,true)and 7 or 10)//10 then aM(12+a.rnd(3),{b=I})end
if f.id~='bank'and f.id~='paper'then Fp(I,y,c,j)end
if qD and Y-(n.mg or-99)>=70 and a.rnd(5)==1 and aM(qD+a.rnd(3),{b=I,p=a.rnd(900),v=bN*12//100})then n.mg=Y end
end
local function FN(n,b,Y)for k,p in ipairs(n.sk)do
if Y>=p.t then
p.t=p.t+168
local r,l=ak:get(59)[p.x][1],a.rnd(100)+(p.q-50)*12//100
if a.rnd(1000)<=V(28-(p.q-50)*7//10,8,60)then
table.remove(n.sk,k)a.news({'1To','1To'},0,r,ap(p.p))
return aM(54,{fr=p.fr,x=p.x,v=p.p},true)end
if l<=38 then p.v=N(1,p.v*93//100);return end
local v=bR({p.town,'biz'},p.v*(l<=85 and 4 or 6)//100)p.dv=p.dv+v
if v>0 then a.news({'1Tp','1Tp'},0,r,ap(v))end
p.v=L(50000000,p.v*(l<=85 and 103 or l<=97 and 120 or 180)//100)return l>97 and aM(55,{fr=p.fr,x=p.x,i=p.id,v=p.v},true)end
end
local i=n.ask
if i and Y>=i.d then n.ask=nil;i.k=nil;return aM(53,i,true)end
if Y<(n.snx or 90)or a.rnd(3)>1 then return end
local p,f,x=n.sk[a.rnd(N(1,#n.sk))]
if p and a.rnd(2)==1 then
if Y-p.d<100 then return end
f=55+a.rnd(3)p=aM(f,{fr=p.fr,x=p.x,i=p.id,v=f==56 and N(200,p.v*3//10)or p.v*(105+a.rnd(35))//100})elseif#n.sk<4 and b.cash>=2400 then
local O={}for C,g in ipairs(b.pp)do if(g.rel or 0)>=36 and not g.dead and g.n~=n.lastn then O[#O+1]=g end end
local g,r=O[1]and O[a.rnd(#O)],11
if not g then return end
for C=1,40 do
local h=a.rnd(16)local ex=ak:get(59)[h]if h>1 and a.year()>=ex[2]and a.year()<=ex[3]then r=h;break end
end
p=aM(52,{fr={f=g.f,n=g.n,s=g.s,name=g.name},x=r,v=V(b.cash//5,1200,1600000),q=22+a.rnd(52)+g.rel//10})
if p then n.lastn=g.n end
end
if p then n.snx=Y+100+a.rnd(90)end
end
local function k5(j8)local n=q()for C,c in ipairs(j8 and{j8}or a.st.towns)do
for j,g in ipairs(c.plots)do
local I=c.id*1000+j
if n.f[I]and(n.f[I].k~=g&63 or not b1(c,j))then n.f[I]=nil end
if b1(c,j)then Z(I)end
end
end
end
a.on('week',function()local b,n=a.st.hero,q()if not b or b.dead then return end
k5()for C,I in ipairs(e2())do
local c,j,f,y=ad(I)if y and w.stageOf(c.plots[j])~=1 then B8(I,y,c,j,f)end
end
FN(n,b,gn())
end)local function ln(c,M)local f=af.list[M]local dW,al=w.land(c),w.cost(c,f)if dv(al+dW)then return end
local j=w.build(c,M,false,2)if not j then return a.note(d(-831))end
aA('hero',{c.id,'gov'},dW,'land');aA('hero',{c.id,'biz'},al,'build')Z(c.id*1000+j)a.Legacy.site(c,j,f)a.note(ag(d(-6004),
G(ak:get(50)[al<30000 and 1 or al<150000 and 2 or 3][a5(c.id,j,86)%5+1]),af.weeks(f)))end
aB.build=ln
function aB.start(c,j)Z(c.id*1000+j)end
local function jx(c,M,ad)return function()s.go('project',{t=c.id,at=ad,kinds={af.list[M].id},who='hero',biz=true})end end
local function aL(c,f)local k=f.need
return w.pop(c)<f.pop and d(-6005)or(k=='rail'and not w.rail(c)or k=='water'and J.around(c,'w')==0 or k=='forest'and J.around(c,'f')==0 or k=='hills'and J.around(c,'h')==0)
and d(-6006)or a.Towns and a.Towns.dry(c,f.id)and d(-6007)or nil
end
local function g1(I,bJ)
local c,j,f,y=ad(I)if not y or not n8(c)then return end
local dA=type(bJ)=='number'and ak:get(48)[bJ]if not dI(dA and a.px(af.cost(f))*dA[4]//100 or a.px(af.cost(f))*(bJ=='lv'and 30 or 15)//100*y[bJ],{c.id,'biz'},true)then return end
if dA then y.rm=y.rm..dA[1]else y[bJ]=y[bJ]+1 end
local g=c.plots[j];c.plots[j]=w.setCond(g,L(10,w.condOf(g)+1));w.touch(c)a.note(d(-6008))return true
end
local o2='0123456789!#&/:;<=>@_{|}~,'local A1={s='F',o='f',n='k',x='w',p='B',l='f',d='F',w='s',M='A'}
local o1={}for k=1,#o2 do o1[o2:sub(k,k)]=k end
function aB.of(c,j)local I=c.id*1000+j;return b1(c,j)and q().f[I]and I end
function aB.alias(o)local k=o1[o];local dA=k and ak:get(48)[k];return dA and(A1[dA[1]]or's')end
function aB.room(o)local k=o1[o];local dA=k and ak:get(48)[k];return dA and{G(dA[2]),dA[3]and a.cap(G(dA[3]))..'.'or d(-6009)}end
function aB.fitting(o,f)local k=o1[o];local dA=k and ak:get(48)[k];return dA and a.px(af.cost(f))*dA[4]//100 or 0 end
function aB.cells(c,j)local I=aB.of(c,j)if not I then return''end
local y,F=q().f[I],{}for o in y.rm:gmatch('.')do for k,dA in ipairs(ak:get(48))do if dA[1]==o then F[#F+1]=o2:sub(k,k);break end end end
return string.rep(b1(c,j).cat=='prod'and'Y'or'A',(y.lv or 1)-1)..table.concat(F)end
function aB.rooms(c,j)local I=aB.of(c,j)if not I then return end
local C,C,f,y=ad(I)local f4,al,F=f.cat=='prod',a.px(af.cost(f)),{}if y.lv<(f4 and 3 or 4)then F[1]={f4 and'Y'or'A',f4 and d(-6010)or d(-6011),ap(al*3//10*y.lv),function()return g1(I,'lv')end}end
for k,dA in ipairs(ak:get(48))do
local ea=select(2,y.rm:gsub(dA[1],''))if(dA[5]==3 or dA[5]==(f4 and 1 or 2))and w.pop(c)>=(dA[7]or 0)and a.year()>=(dA[8]or 0)and ea<dA[6]and#y.rm<2+f.jobs//10 then
F[#F+1]={o2:sub(k,k),G(dA[2]),ap(al*dA[4]//100),function()return g1(I,k)end}
end
end
return F
end
local function cr(I,bv)local c,j,f=ad(I)if not f or not n8(c)then return end
local g=c.plots[j]if not bv and(w.condOf(g)<2 and not a.note(d(-6012))or not dI(a.px(af.cost(f))//20,{c.id,'biz'},true))then return end
c.plots[j]=g&~(255<<8|3<<6)|(bv and 2<<6 or 0)w.touch(c)a.note(bv and d(-6013)or d(-6014))end
local function F0(I)local c,C,f,y=ad(I)local b=W()if not y or not n8(c)or cG(120)then return end
if y.sd==gn()or b.energy<20 then return a.note(d(-6015))end
a.st.min=a.st.min+120
y.sd=gn();b.energy=b.energy-12;y.r=L(100,y.r+3)local e=1
for D=2,4 do if q8(c,y.k,D)>q8(c,y.k,e)then e=D end end
y.hm,y.ho=gf(),e
a.note(d(-6016)..a.lower(G(ak:get(iY[f.id])[e]))..'.')end
local function j_(I,k,mv)local c,j,C,y=ad(I)local qN=I
if mv then qN=select(2,mG('rv'))end
local l=qN and q().f[qN].rv
if not y or cG(mv and 120 or 90)or not mv and(not l or not n8(c))then return end
local h,F=ak:get(mv and 37 or 11)[k],{}if not dM(h[2],{b=I,rb=qN,p=l and l.p},{t=c,i=j,f=y,r=l},F)then return end
a.st.min=a.st.min+(mv and 120 or 90)if mv then y.cd=gn()else l.d=gn()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
local function i5(I,k)local c,j,C,y=ad(I)local l=y and y.rv
if not l or not n8(c)or dv(k)or cG(60)then return end
a.st.min=a.st.min+60
l.d=gn()local p,i,cl=k*100//N(1,aI(c,j)*(25+l.s)//10*(l.t==2 and 125 or l.t==3 and 95 or l.t==4 and 120 or 100)//100*N(70,100-6*(l.k or 0))//100),{b=I,p=l.p},ak:get(12)if p>=100 then
aA('hero',{c.id,'biz'},k,'biz')l.m,l.u,l.sh,l.owe='gone',gn()+(130+a.rnd(80))*7,80,nil
bw(c.id,4)return a.note(cX(G(cl[2]),i))end
if p<40 then l.k=(l.k or 0)-1 end
a.note(cX(G(l.t==4 and cl[1]or p>=75 and cl[3]or p>=40 and cl[4]or cl[5]),i))end
local function FH(R,z)local h,k=d8(R,z)if not h then return end
a.note(d(-6017)..ap(bR({h.town,'biz'},h.v*85//100))..'.')
table.remove(R,k)end
local function FF(I)local c,j=hH(I)local ac,aj=T.run(T.by.sell,nil,j)if not ac then return a.note(aj)end
q().f[I]=nil
s.back()end
local function kM(e,R,y,I,aa)local t={'g'}for k,g in ipairs(R)do local x=k+(aa or 0);t[k+1]={G(g),function()y[I]=x end,y[I]==x}end
e[#e+1]=t
end
local function gb()return{{'h',d(-6018)},{'t',d(-6019)}}end
local function v7(e,eS,ah,at,z)local y,I=mG(eS)if I then return e,I,y end
local c=E.town()
local f=af.list[af.by[z]]local al=w.cost(c,f)+w.land(c)e[#e+1]={'s',at}e[#e+1]={'b',ah,jx(c,af.by[z]),ap(al),aL(c,f)}end
as.biz=function()local n=q()k5(E.town())local e,r={{'h',d(-6018)}},0
local qc=e2()
if not qc[1]then e[2]={'t',d(-6020)}end
if qc[1]then
local K=0
for C,I in ipairs(qc)do local c,j=hH(I);K=K+w.yield(c,j)end
e[#e+1]={'b',d(-6021)..#qc,cF(s.go,'estates'),ap(K)..d(-1511)}end
for C,p in ipairs(n.sk)do r=r+p.v end
e[#e+1]={'b',d(-6022),cF(s.go,'biz_open')}
e[#e+1]={'b',d(-6023),cF(s.go,'biz_stake'),r>0 and ap(r)or nil}e[#e+1]={'b',d(-6024),cF(s.go,'biz_big')}return e
end
as.biz_one=function(I)
local c,j,f,y=ad(I)if not y then return gb()end
local g,cY=c.plots[j],ak:get(51)local dJ,X=w.stageOf(g),iY[f.id]and ak:get(iY[f.id])local hx,al=X and G(X[y.o])or'',a.px(af.cost(f))if y.b then hx=G(ak:get(49)[y.b][3][L(3,y.lv)])end
local e={{'h',bP(I)},{'s',w.name(c)..(hx~=''and' · '..hx or'')}}
if dJ==1 then e[3]={'t',d(-6025)};return e end
e[#e+1]={'r',d(-937),ap(w.yield(c,j))..d(-1511)}
e[#e+1]={'r',d(-6026),ap(y.w or 0)}e[#e+1]={'s',d(-6027)..L(12,N(0,w.count(c,f.id)-1)*2)..'%'..(y.family and d(-6028)or'')}e[#e+1]={'r',d(-6029),w.condOf(g)..'/10'}
if dJ==2 then
e[#e+1]={'b',d(-6030),cF(cr,I,false),ap(al//20)}else
e[#e+1]={'s',y.m>0 and _.name(y.mp and bz(I,y.mp)or bz(I,300+y.m))..', '..ap(ye(c,j,y.m))..d(-6031)..G(cY[7][y.m])..'.'
or d(-6032)}kM(e,{{'1UH','1UH'},cY[1][1],cY[1][2],cY[1][3]},y,'m',-1)
if not(y.bl or y.tn)then e[#e+1]={'s',d(-6034)};kM(e,cY[2],y,'pm')end
if X then
e[#e+1]={'bar',d(-6035),y.r}e[#e+1]={'s',d(-6036)}
for D=1,4 do e[#e+1]={'b',(y.o==D and'[x]  'or'[  ]  ')..G(X[D])..(y.hm==gf()and y.ho==D and d(-6037)or''),function()y.o=D end}end
e[#e+1]={'b',d(-6038),cF(F0,I)}end
if y.lv<(f.cat=='prod'and 3 or 4)then
local h=y.b and d(-6039)..G(ak:get(49)[y.b][3][y.lv+1])or d(-6040)e[#e+1]={'b',h,function()local hF,DB=hH(I);s.go('house',{t=hF.id,i=DB})end,ap(al*3//10*y.lv)}e[#e+1]={'s',d(-6041)}
end
e[#e+1]={'b',d(-6042),cF(s.go,'biz_gear',I)}local l=y.rv
if f.id~='bank'and f.id~='paper'then e[#e+1]={'b',l and l.m~='gone'and d(-6043)..l.sh..'%'or d(-6044),cF(s.go,'biz_rival',I)}end
if y.bl then
e[#e+1]={'bar',d(-6045),y.tr}e[#e+1]={'r',d(-6046),ap(y.dp)}e[#e+1]={'r',d(-6047),ap(y.dp*Ag(y)//100)}e[#e+1]={'s',d(-6048)}
kM(e,cY[3],y,'bl')end
if y.tn then
e[#e+1]={'r',d(-6049),tostring(y.cc)}e[#e+1]={'bar',d(-6050),y.r}kM(e,cY[4],y,'tn')local bi=14-(gn()-(y.cd or-99))if bi>0 then e[#e+1]={'s',d(-6051)..bi}
else
for k,h in ipairs(ak:get(37))do
local bK=h[2].need
e[#e+1]={'b',G(h[1])..'\n'..d(-6052)..aX(ev(h[2].try,{f=y})),function()j_(I,k,true)end,nil,bK=='rival'and not mG('rv')and d(-6053)or bK=='bank'and not mG('bl')and d(-6054)or nil}
end
end
end
e[#e+1]={'b',d(-6055),cF(cr,I,true)}end
local nc=w.price(c,j)*4//5
e[#e+1]={'b',d(-6056),hi(d(-6057),bP(I)..'. '..d(-6058)..ap(nc)..d(-6059),d(-823),FF,I),
ap(nc),W().town~=c.id and d(-6060)or nil}return e
end
as.biz_rival=function(I)local c,j,C,y=ad(I)local l=y and y.rv
local e={{'h',d(-6061)}}if not l or l.m=='gone'then
e[2]={'t',l and d(-6062)or d(-6063)}
return e
end
local p,o,ix=bz(I,l.p),{t=c,i=j,f=y,r=l},aI(c,j)local tq,qd=G(ak:get(51)[6][l.t])..', '..fB(l),l.m=='war'and d(-6064)or l.m=='pact'and d(-6065)or d(-6066)
e[2]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.85,p);s.bold(h+104,m+4,_.name(p),20);s.text(h+104,m+34,tq,17);s.text(h+104,m+60,qd,17)end}e[3]={'bar',d(-6067),l.sh,l.sh..'%'}e[4]={'s',d(-6068)}
local bi=14-(gn()-l.d)if bi>0 then e[5]={'s',d(-6069)..bi};return e end
for k,h in ipairs(ak:get(11))do
local n=h[2]e[#e+1]={'b',G(h[1])..'\n'..(n.pay and ap(n.pay*ix//100)or d(-6070))..' · '..(n.try and aX(ev(n.try,o))or d(-6071))..d(-6072),cF(j_,I,k),nil,
(k==2 and l.m=='war'or k==5 and l.m)and d(-6073)or nil}end
e[#e+1]={'s',d(-6074)}local t={'g'}for k=1,4 do t[k+1]={ap(ix*(k*15+5)//10),cF(i5,I,ix*(k*15+5)//10)}end
e[#e+1]=t
return e
end
as.biz_gear=function(I)local c,C,f,y=ad(I)if not y then return gb()end
local f4,al=f.cat=='prod',a.px(af.cost(f))local cS,bN=ak:get(49)[f4 and(y.b or 1)or 6][5],2+f.jobs//10
local e={{'h',d(-6042)},{'r',d(-6075),G(cS[y.g])}}
if cS[y.g+1]then e[3]={'b',d(-4042)..G(cS[y.g+1]),cF(g1,I,'g'),ap(al*15//100*y.g)}end
e[#e+1]={'s',d(-6076)..#y.rm..d(-1321)..bN..(f4 and y.lv>fY(y)and d(-6077)or'')}
for k,dA in ipairs(ak:get(48))do
local ea=select(2,y.rm:gsub(dA[1],''))if ea>0 then e[#e+1]={'s',G(dA[2])..(dA[3]and': '..G(dA[3])or'')..(ea>1 and' x'..ea or'')}end
end
local C,j=hH(I)e[#e+1]={'b',d(-6078),function()s.go('house',{t=c.id,i=j})end}
return e
end
local function Cy()aB.br=aB.br%5+1 end
as.biz_open=function(i)local c=E.town()aB.br=aB.br or wg(c)local wf=ak:get(49)[aB.br]local e={{'h',d(-6079)},{'t',d(-6080)},
{'b',d(-6081)..G(wf[1]),Cy},{'s',d(-6082)..G(wf[2])..'. '..(w.count(c,rR[aB.br])>0 and d(-6083)or d(-6084))..d(-6085)}}
for M,f in ipairs(af.list)do
if f.cap==0 and not f.pub and(f.cat~='civic'or f.id=='paper')and f.id~='church'and f.id~='offices'and(f.from or 0)<=a.year()then
local al=w.cost(c,f)+w.land(c)e[#e+1]={'b',G(f.name),jx(c,M,i and i.at),ap(i and i.at and w.cost(c,f)or al),aL(c,f)}
end
end
return e
end
as.biz_big=function()local n=q()k5(E.town())local e={{'h',d(-6086)},{'t',d(-6087)}}
local C,I,y=v7(e,'bl',d(-6088),d(-6089),'bank')
if I then e[#e+1]={'b',d(-5236)..' · '..w.name((hH(I))),cF(s.go,'biz_one',I),ap(y.dp)}end
C,I,y=v7(e,'tn',d(-6090),d(-6091),'paper')
if I then e[#e+1]={'b',d(-6092)..' · '..w.name((hH(I))),cF(s.go,'biz_one',I),d(-6093)..y.cc}end
return e
end
as.biz_stake=function()local n=q()local e={{'h',d(-6023)}}
if not n.sk[1]then e[2]={'t',d(-6094)}end
for C,p in ipairs(n.sk)do
e[#e+1]={'t',G(ak:get(59)[p.x][1])..' · '..p.pc..'%'}e[#e+1]={'s',(p.fr and _.name(p.fr)..' · 'or'')..d(-6095)..ap(p.p)..d(-6096)..ap(p.v)..d(-6097)..ap(p.dv)}e[#e+1]={'b',d(-6098),hi(d(-6099),d(-6100),d(-823),FH,n.sk,p.id),ap(p.v*85//100)}
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'1U2','1U2'},'biz'}s.spotMore[#s.spotMore+1]=function(e,c,j)if b1(c,j)and w.stageOf(c.plots[j])~=1 and Z(c.id*1000+j)then
e[#e+1]={'b',d(-6101),cF(s.go,'biz_one',c.id*1000+j)}
end
end
end
do
local a=Sim
local d,s,w,E,J,af,am,_=a.L,a.U,a.Town,a.Hero,a.W,a.K,a.Scene,a.People
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local Q=a.Story and a.Story.RATE or 40
local U={}a.Civic=U
local Bg={townhall=true,court=true,police=true}
E.CAUSE.doom={'1VM','1VM'}local iu=a.data(1094,0,31,"|debate:01|m1:02|m2:03|m3:04|m4:05|m5:06|m6:07|m7:08|m8:09|m9:0A|m10:0B|m11:0C|m12:0D|m13:0E|m14:0F|m15:0G|g1:0H|g2:0I|g3:0J|g4:0K|g5:0L|g6:0M|omen:0N|come:0O|doom:0P|gwo:0Q|gw1:0R|gw2:0S|gw3:0T|green:0U|hunt:0V")local aH=a.data(1125,7,7,nil)local ff=a.data(1132,0,17,"|rail:01|road:02|dam:03|light:04|mast:05|air:06|stat:07|park:08|star:09|bridge:0A|canal:0B|cathedral:0C|opera:0D|zoo:0E|metro:0F|tv:0G|crane:0H")local eC=a.data(1149,0,13,"|rich:01|poor:02|fair:03|mon:04|econ:05|shift:06|steal:07|way:08|bribe:09|stance:0A|alive:0B|new:0C|why:0D")local function W()return a.st.hero end
local function eP()local q=a.st
local o=q.civ
if not o then o={t={},hits={},gw={},trail={},next=q.day+90,st=2,dirt=0,honor=0};q.civ=o end
return o
end
U.civ=eP
local function Z(z)local o=eP();local l=o.t[z];if not l then l={};o.t[z]=l end;return l end
local function be(bB,aN,...)if a.Press then a.Press.note('town',bB,aN,...)else a.news(bB,aN,...)end end
local function bw(z,k)if k and k~=0 then return a.Self.fame(z,k)end
local b=W()return b.fame and b.fame[z]or 0
end
local function eQ(c)local g=w.pop(c);return g<150 and 1 or g<600 and 2 or g<2000 and 3 or g<6000 and 4 or 5 end
local function kf(c)return V((c.emp or 0)*35,2000,2000000)end
local function cc(c,k)local x,n=(k<0 and-k or k)*kf(c)//100,1
while x//n>=100 do n=n*10 end
return(x+n//2)//n*n*(k<0 and-1 or 1)end
local function kL(c,k,aL)a.pay(c.biz>=k and{c.id,'biz'}or'world','hero',k,aL or'gift')end
local function g5(c,k,aL,aw)k=L(k,N(0,W().cash));a.pay('hero',{c.id,aw or'folk'},k,aL or'gift');return k end
local function aX(g)return g>=80 and d(-5122)or g>=60 and d(-5123)or g>=40 and d(-306)or g>=20 and d(-6458)or d(-6459)end
local function fh(z,eD,bM)
if a.Games and a.Games[z]then return a.Games[z](eD,bM)end
bM(V(35+E.q(eD and eD.q or 5)*10+a.rnd(30),0,100))end
local function hT(M,z,K,bB)if a.Law and a.Law.crime then return a.Law.crime(M,z,K)end
local k=g5(a.st.towns[z],K,'fine','gov')
E.fx({mood=-20})a.news({'1Jn','1Jn'},0,bB,a.money(k))end
local function nf(aG,dw,lp)local b=W()if a.st.min+aG>a.DAY then return d(-466)end
if dw and b.energy<dw then return d(-467)end
if lp and b.cash<lp then return a.F(d(-256),a.money(lp))end
end
local function gl(aG,dw)a.st.min=a.st.min+aG;if dw then W().energy=W().energy-dw end end
function U.mayor(c)local q=a.st
local b=q.hero
if b and b.mayor==c.id then return E.name(b)end
local l=q.civ and q.civ.t[c.id]l=a.hash(q.seed,c.id+(l and l.e or 0)*977,77)local g={f=false,n=l%12+1,s=l//12%16+1,age=52}return _.name(g),g
end
local function no(c)local l=Z(c.id);l.e=(l.e or 0)+1;l.kv,l.no=nil,nil end
local function ck(c)return a.hash(a.st.seed,J.natOf(c),971)%10+1 end
local mk={well={{'0Hb','0Hb'},clean=3,care=1},water={{'1ay','1ay'},clean=4,econ=6},clinic={{'00p','00p'},care=4,econ=6,build='clinic'},
patrol={{'1az','1az'},safe=4,econ=6},gift={{'1a+','1a+'},care=3,build='clinic'},coop={{'1a-','1a-'},econ=8,care=1,build='workshop'},}function U.projectName(z)return a.T(mk[z][1])end
function U.project(c,z,al)
local kl=mk[z]if not kl or c.projects and c.projects[z]then return d(-6464)end
local hP=U.scales(c)if kl.build and not(z=='gift'and w.has(c,'heal1'))then
local ad
for j,g in ipairs(c.plots)do
if g==0 or w.ownerOf(g)~=2 and w.stageOf(g)==2 and w.condOf(g)==0 then ad=j;break end
end
if not ad or not w.build(c,af.by[kl.build],true,z=='coop'and 0 or 1,ad)then
return d(-6465)end
c.plots[ad]=w.setCond(c.plots[ad],10)if a.TownArt then a.TownArt.forget()end
end
c.projects=c.projects or{}c.projects[z]=true
w.touch(c)a.Legacy.project(c,z,hP,al)a.news({'1b2','1b2'},0,w.pair(c),kl[1])end
function U.localBonus(c,I)local k=0
for z in pairs(c.projects)do
local kl=mk[z]if kl then k=k+(kl[I]or 0)end
end
local b_=(c.projects.untilDay or 0)-a.st.day
if b_>0 then k=k-(I=='econ'and 40 or 3)*b_//(5*336)end
return k
end
local function iQ(c,m1)local o=w.scan(c)local gp=a.st.day//7
if not m1 and o.cvw==gp then return o.cv end
local k,bF=o.n,N(o.res,1)local function cj(z)return(k[af.by[z]]or 0)+(m1 and mk[m1].build==z and 1 or 0)end
local function l(f)return a.hash(a.st.seed,c.id,f,3020)%3 end
local r,u=w.labour(c)
local z6=r>0 and(r-u)*10//r or 0
local v={care=1+L(6,(cj('clinic')*3+cj('hospital')*40)*400//bF)+L(1,cj('pharmacy'))+L(1,cj('hospital'))+l(1)//2,clean=6+L(1,cj('bath'))+L(1,cj('park'))-L(3,o.prod*5//N(o.jobs,1))-(bF>3000 and 1 or 0)+l(2)-1,
safe=3+L(4,cj('police')*8*500//bF)+L(1,cj('fire'))+(bF<300 and 2 or 0)-z6//2+l(3),road=3+(w.rail(c)and 2 or 0)+L(1,cj('depot'))+#c.cells//2+l(4)}local fv=a.Towns and a.Towns.lean(c)or 0
v.safe,v.care=v.safe-fv,v.care-fv//2
if a.Rules then a.Rules.scales(c,v)end
local gY=a.st.civ
if gY then
local X=gY.of
if X and X.c==c.id then
for f,lI in pairs(X.b)do if v[f]then v[f]=v[f]+(lI-100)//34 end end
for f,i in pairs(X.acts or{})do if v[f]then v[f]=v[f]+i[1]end end
end
if gY.hits[c.id]then v.care,v.clean,v.safe=v.care-4,v.clean-4,v.safe-3 end
for C,t in ipairs(gY.gw)do if t.c==c.id and t.e and(t.q or 10)>=4 then local bL=ff:get(t.k);if bL[7]then v[bL[7]]=v[bL[7]]+bL[8]end end end
end
if c.projects then
for C,f in ipairs({'care','clean','safe'})do v[f]=v[f]+U.localBonus(c,f)end
end
for f,x in pairs(v)do
local hg=c.service and(c.service[f]or 0)>gp and 1 or 0
v[f]=V(x+hg+(m1 and mk[m1][f]or 0),1,10)end
v.un=z6
if not m1 then o.cv,o.cvw=v,gp end
return v
end
U.scales=iQ
local function pL(c)local o=w.scan(c)local gp=a.st.day//7
if o.ecw==gp then return o.ec end
if a.Towns and a.Towns.gone(c)then o.ec,o.ecw=4,gp;return 4 end
local r,u=w.labour(c)local n=44+(r>0 and u*16//r or 16)+(w.rail(c)and 4 or 0)+(o.res>=1500 and 4 or 0)+(a.st.seed+c.id*37+a.year()//2*13)%41-20
local gY=a.st.civ
if gY then
if gY.hits and gY.hits[c.id]then n=n-26 end
for C,t in ipairs(gY.gw or{})do if t.c==c.id and(t.q or 10)>=4 then n=n+(t.e and ff:get(t.k)[6]or 7)end end
end
if c.projects then n=n+U.localBonus(c,'econ')end
o.ec,o.ecw=n>=66 and 1 or n>=51 and 2 or n>=39 and 3 or 4,gp
return o.ec
end
U.econ=pL
local nq=w.wage
function w.wage(c,aI)local u=pL(c);return nq(c,aI)*(u==1 and 118 or u==3 and 88 or u==4 and 75 or 100)//100 end
local function zK(c)local b6,ii=ck(c),iQ(c).safe
if b6>=8 or ii>=9 or W().mayor==c.id then return false end
local l=a.st.civ and a.st.civ.t[c.id]return a.hash(a.st.seed,c.id*61+(l and l.e or 0),972)%60+(8-b6)*5+(8-ii)*3>=44
end
local function Ak(c,v)
local k,n=c.wardBase or#c.cells,a.st.seed
if k<2 then return 0 end
local l=a.hash(n,c.id,981)%100<45 and 1 or 2+a.hash(n,c.id,982)%(k-1)local g=(l+a.hash(n,c.id,983)%(k-1))%k+1
return v==l and 1 or v==g and-1 or 0
end
function U.ward(c,v)if v==1 then return d(-6467)end
local l=Ak(c,v)return a.T(eC:get(l>0 and'rich'or l<0 and'poor'or'fair')[(a.hash(a.st.seed,c.id,984)%6+v)%6+1])end
local function Aj(c,v)local K,k,oB,q0,s9,yF,qT=0,0,0,0,0,0,0
for j=(v-1)*36+1,L(#c.plots,v*36)do
local g=c.plots[j]
local f=af.list[g&63]if f then
local a2=w.condOf(g)if a2==0 then oB=oB+1 else K,k=K+a2,k+1 end
if a2>0 and w.stageOf(g)==0 then
if af.retail(f)or f.id=='school'or f.id=='hospital'or f.id=='clinic'or f.id=='bank'or f.id=='post'then qT=qT+1 end
if f.cat=='prod'and f.jobs>=8 then q0=q0+1 elseif f.id=='park'then s9=1 elseif f.id=='police'then yF=1 end
end
end
end
local cm=iQ(c)local iU=V(3+eQ(c)+L(3,c.folk//N(w.pop(c),1)//400)-cm.un//3+Ak(c,v)*3+s9-(q0>=3 and 1 or 0)-(oB>=8 and 2 or oB>=4 and 1 or 0),1,10)
local pA=V(cm.clean+s9*2-q0-oB//3,1,10)local ii=V(cm.safe+(iU-5)//2+yF,1,10)return{clean=pA,services=qT,prestige=V((iU+pA+ii+L(10,qT*2))//4,1,10),wealth=iU,cond=k>0 and K//k or 1,safe=ii}
end
U.wardInfo=Aj
as.wards=function()local c=E.town()local e={{'h',a.F(d(-6468),w.name(c))}}for v=1,#c.cells do
local A=Aj(c,v)e[#e+1]={'b',U.ward(c,v),function()s.openWard(v)end,d(-6469),keep=6}
e[#e+1]={'bar',d(-6470),A.wealth*10,A.wealth}e[#e+1]={'bar',d(-6471),A.cond*10,A.cond}e[#e+1]={'bar',d(-6472),A.safe*10,A.safe}e[#e+1]={'bar',d(-6473),A.clean*10,A.clean}e[#e+1]={'bar',d(-6474),A.prestige*10,A.prestige}
e[#e+1]={'r',d(-6475),tostring(A.services)}e[#e+1]={'gap',8}end
e[#e+1]={'s',d(-6476)}
e[#e+1]={'b',d(-6477),function()s.home('place')end}return e
end
local function iK()local o=a.st.civ;return o and o.of end
local function pB()local B=W().job
local f=B and w.at(a.st.towns[B.town],B.plot)return f and f.id=='townhall'and B or nil
end
local function BP(x)local X,o=iK(),eP();if X then X.susp=V(X.susp+x,0,100)else o.dirt=V(o.dirt+x,0,100)end end
local function Av(z)for C,t in ipairs(eP().gw)do if t.c==z and not t.e then return t end end end
local hs
local function aM(t,k)
t.p=N(0,t.p+k)if t.p>=ff:get(t.k)[2]*10 and not t.e then hs(t)end
end
local function jC()local o=eP()local gC=o.hunt
if not gC then return 0 end
o.hunt=nil
return g5(a.st.towns[gC[4]],gC[2],'seized','gov')end
local qJ
local AB={keep=function()eP().keep=a.st.day end,
warn=function()eP().warn=true end,clear=function(i)local p=eP().hits[i.c];if p then p.left=N(1,p.left-6)end end,loot=function(i,c)local k=L((6+a.rnd(24))*Q,N(0,c.folk))a.pay({c.id,'folk'},'hero',k,'loot')if a.rnd(4)==1 then hT('loot',c.id,60*Q,{'1bE','1bE'});return a.F(d(-6479),a.money(k))end
return a.F(d(-6480),a.money(k))end,folder=function(i,c)if zK(c)and a.rnd(2)==1 then
no(c);bw(c.id,4)return d(-6481)
end
end,save=function(i,c)be({'1bI','1bI'},c.id)end,raze=function(i,c)qJ(c,i.i,i.k)end,hpay=function(i)local o=eP()local gC=o.hunt
if not gC then return end
local k=L(N(0,W().cash),gC[2]//5)
a.pay('hero','world',k,'bribe')if k>=gC[2]//10 then o.hunt=nil;return a.money(k)..d(-6483)end
gC[3]=a.st.day+30
return a.money(k)..d(-6484)
end,hgive=function()local k=jC();return a.F(d(-6485),a.money(k))end,}local function bc()local p=a.st.scenes;local u=p and p[1];return u and iu:get(u.id),u and u.a end
local function hH(i)return a.st.towns[i and i.c or W().town]end
local function aO(x,i)local n=a.T(x)if not n:find('[{$]')then return n end
local c=hH(i)n=n:gsub('{?%$%d+}?',function(A)local k=tonumber(A:match('%d+'));return a.money(A:sub(1,1)=='{'and cc(c,k)or k*Q)end)return(n:gsub('{(%a)}',function(f)if f=='c'then return w.name(c)end
if f=='m'then return i.s and a.money(i.s)or a.T(eC:get('new')[i.k or 1])end
return i.w and a.T(ff:get(i.w)[1])or a.T(af.list[af.by.park].name)end))end
local function dM(an,i)local b,o,c=W(),eP(),hH(i)local X,F=o.of,{}local function ay(bB,x)F[#F+1]=a.T(bB)..' '..(type(x)=='number'and(x>0 and'+'or'')..x or x)..'.'end
a.Self.apply(an,{as={cash='_',pay='_'},why='work',town=c})for f,x in pairs(an)do
if f=='cash'then if x>0 then kL(c,x*Q)else g5(c,-x*Q)end
elseif f=='treas'then
x=cc(c,x)if x>0 then a.pay('world',{c.id,'gov'},x,'grant')else x=-L(-x,N(0,c.gov));a.pay({c.id,'gov'},{c.id,'folk'},-x,'works')end
ay({'0Ez','0Ez'},(x>0 and'+'or'-')..a.money(x>0 and x or-x))elseif f=='kick'then x=cc(c,x);kL(c,x,'bribe');if X then X.took=X.took+x end
elseif f=='appr'then if X then X.appr=V(X.appr+x,0,100);ay({'1bM','1bM'},x)end
elseif f=='susp'or f=='dirt'then BP(x);if x>0 then F[#F+1]=d(-6487)end
elseif f=='votes'then if o.camp then o.camp.pts=o.camp.pts+x;ay({'1bO','1bO'},x)end
elseif f=='honor'then o.honor=N(0,o.honor+x)elseif f=='pay'then local B=pB();if B then B.plus=(B.plus or 0)+E.pay(c,B.tier,B.plot)*x//100 end
elseif f=='work'then local t=Av(c.id);if t then aM(t,x*10)end
elseif f=='e'then b.energy=N(0,b.energy-x)end
end
local n=an.act and AB[an.act](i,c)if n then F[#F+1]=n end
return table.concat(F,' ')end
local function fx(j)return{function(i)local v=bc();return aO(v.o[j][1],i)end,function(i)local v=bc()local D=v.o[j]
local an,at=D[2],D[3]local fs=an.q and a.rnd(100)>V(an.q[2]+E.q(an.q[1])*8,5,95)or an.w=='susp'and(iK()and iK().susp or 0)>20
or an.w=='novet'and not(W().vet or W().army)if fs then local b=W();if an.e then b.energy=N(0,b.energy-an.e)end;an,at=D[4],D[5]end
local n=dM(an,i)return(n..' '..(at and aO(at,i)or'')):gsub('^ ','')end,can=function(i)local v=bc()local an,b=v and v.o[j]and v.o[j][2],W()if not an then return end
if an.e and b.energy<an.e+4 then return d(-467)end
if an.c and b.cash<an.c*Q then return a.F(d(-256),a.money(an.c*Q))end
end}end
local Bc={fx(1),fx(2),fx(3),fx(4)}local o3={t=function(i)local v=bc();return a.T(v.t or aH:get(i.k)[1])end,x=function(i)local v=bc();return aO(v.x or aH:get(i.k)[2],i)end,o=setmetatable({},{__index=function(C,j)local v=bc();return v and v.o[j]and Bc[j]or nil end})}
for z in('debate m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12 m13 m14 m15 g1 g2 g3 g4 g5 g6 omen come doom gwo gw1 gw2 gw3 green hunt'):gmatch('%S+')do am.def(z,o3)end
local gh=0
local function yr(e,gE)s.pad(e,gE//100,function()return gh//100 end,function(x)gh=x*100 end)end
local function hi(bP,at,aT,a8)s.ask(bP,at,aT,a8)end
local function pH(c)return(50+eQ(c)*35)*Q end
local function GI(c)return a.Law and a.Law.wanted and a.Law.wanted(J.natOf(c))or false end
local function Cn(c)local b=W()local bK=(b.vet or b.army)and 35 or 45
return{{d(-6489),b.edu>=1},{a.F(d(-6490),bw(c.id),bK),bw(c.id)>=bK},{d(-6491),b.shifts>=156},{d(-6492),b.home~=nil and b.home.town==c.id},
{d(-6493),not(b.traits and b.traits.record)},{d(-6494),not GI(c)},{a.F(d(-6495),a.money(pH(c))),b.cash>=pH(c)}}end
local function t0(c)local b,o=W(),eP()local p_=0
for C,g in ipairs(b.pp)do if g.town==c.id and g.rel>=50 and p_<5 then p_=p_+1 end end
local bt=V(bw(c.id)*2//5+b.edu*5+(E.q(5)+5)*2+b.skill//12+p_*3-((b.traits and b.traits.record)and 14 or 0)+(o.camp and o.camp.pts or 0),5,96)local l=o.t[c.id]
return bt*100//(bt+42+a.hash(a.st.seed,c.id+(l and l.e or 0),78)%33)end
local function jc(bB)local o,b=eP(),W()o.camp=nil
local X=o.of
if not X then return end
o.of,b.mayor,o.run=nil,nil,a.st.day
no(a.st.towns[X.c])be(bB,0)a.note(a.T(bB))
end
local function GG(o,d5)local b,c=W(),a.st.towns[d5.c]o.camp,o.run=nil,a.st.day
if b.town~=d5.c then be({'1bW','1bW'},0);return end
o.camp=d5
local ki=V(t0(c)+a.rnd(11)-6,8,94)
o.camp=nil
if ki<51 then
bw(c.id,5)be({'1bX','1bX'},0,ki)return
end
if b.job then E.lose({'1bY','1bY'})end
no(c)b.mayor=c.id
o.of={c=c.id,left=48,appr=V(ki+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}be({'1bZ','1bZ'},0,ki,w.pair(c))end
as.hall=function()
local q,b,o=a.st,W(),eP()local c=E.town()if b.mayor==c.id then return as.office()end
local e={{'h',d(-5038)..' · '..w.name(c)}}if not w.has(c,'office')then
local z=J.nearest(c.id,'office')e[2]={'t',d(-6500)
..(z and' '..w.name(q.towns[z])..'.'or'')}return e
end
local ah,aw=U.mayor(c)local y=bw(c.id)e[#e+1]={'img',100,function(t,h,m)a.Face.who(t,h,m,0.8,aw)s.bold(h+100,m+12,d(-1899)..ah,20)s.text(h+100,m+44,d(-6501),16);s.text(h+100,m+64,d(-6502),16)
end}e[#e+1]={'bar',y<0 and d(-404)or d(-6503),y<0 and-y or y}e[#e+1]={'bar',d(-6504),t0(c)}e[#e+1]={'b',d(-6505),function()gl(120,10);o.sp=q.day
fh('speech',{town=c.id,q=5},function(bt)if b.skill<60 then b.skill=b.skill+1 end
a.note(a.F(d(-6506),bw(c.id,2+bt//12)))end)end,d(-6507),o.sp==q.day and d(-6508)or nf(120,10)}
local rZ=(18+eQ(c)*8)*Q
e[#e+1]={'b',d(-6509),function()o.ad=q.day;g5(c,rZ,'ads','biz')a.note(a.F(d(-6510),bw(c.id,12)))
end,a.money(rZ),o.ad and q.day-o.ad<3 and d(-6511)or nf(0,nil,rZ)}local d5=o.camp
if d5 and d5.c==c.id then
e[#e+1]={'t',a.F(d(-6512),N(0,d5.day-q.day))}
else
local R=Cn(c)local aj=d5 and d(-6513)or b.mayor and d(-6514)or o.run and q.day-o.run<168 and a.F(d(-6515),168-q.day+o.run)
for C,f in ipairs(R)do if not aj and not f[2]then aj=d(-6516)..f[1]..'.'end end
e[#e+1]={'b',d(-6517),function()hi(d(-6518),a.F(d(-6519),t0(c)),d(-6520),function()g5(c,pH(c),'deposit','gov')o.run,o.camp=q.day,{c=c.id,day=q.day+28,pts=0,deb=q.day+12}
be({'1bv','1bv'},0,_.pairs(aw))end)end,d(-6522)..a.money(pH(c)),aj or nil}e[#e+1]={'s',d(-6523)}
for C,f in ipairs(R)do e[#e+1]={'s',(f[2]and'+ 'or'- ')..f[1]}end
end
local t={'g',{d(-6524),s.link('work')},{d(-6525),function()gh=0;s.go('cvsum','gift')end},{d(-6526),s.link('great')}}
if pB()then t[#t+1]={d(-6527),s.link('stance')}end
e[#e+1]=t
return e
end
local mh={{'care',{'1H0','1H0'},24,3,'clinic hospital'},{'edu',{'1H1','1H1'},20,2,'school college university'},{'safe',{'1H2','1H2'},18,2,'police fire'},{'clean',{'1H3','1H3'},16,2},
{'road',{'0D9','0D9'},10,1},{'social',{'1c0','1c0'},12,3},{'keep',{'1c1','1c1'},8,1,'townhall post court club library stadium park station depot'}}local function sS(c,dy)if not dy[5]then return true end
for z in dy[5]:gmatch('%S+')do if w.count(c,z)>0 then return true end end
return false
end
function U.keep(c,f)local X=a.st.civ and a.st.civ.of
if not(X and X.c==c.id)then return end
for C,dy in ipairs(mh)do
if dy[5]and(' '..dy[5]..' '):find(' '..f.id..' ',1,true)then return X.b[dy[1]]or 100,a.T(dy[2])end
end
end
local function tw(c,X,dy)return sS(c,dy)and kf(c)*92//100*dy[3]//100*(X.b[dy[1]]or 100)//100 or 0 end
local function wi(c,X)local k=0
for C,dy in ipairs(mh)do
if sS(c,dy)then k=k+dy[4]*((X.b[dy[1]]or 100)-100)//10 elseif dy[1]=='care'or dy[1]=='edu'then k=k-5 end
end
return k
end
local function qS(c)return a.wx(nq(c,1240))end
U.salary=qS
local b3,zI,mm=1,'office',{office=1,great=1}local function Ad(I)zI,b3=I,mm[I]or 1 end
function U.tab(k,I)mm[I or'great']=k end
local function il(cY)return s.tabs(cY,b3,function(f)b3=f;mm[zI]=f end)end
local function ze(e,c)local v=iQ(c)e[#e+1]={'bar',d(-6530),v.care*10,v.care}e[#e+1]={'bar',d(-6473),v.clean*10,v.clean}e[#e+1]={'bar',d(-6531),v.safe*10,v.safe}e[#e+1]={'bar',d(-841),v.road*10,v.road}
end
local function wp(e,c)local o,cm=w.scan(c),iQ(c)local bF=o.res
local function l(f,k)return a.hash(a.st.seed,c.id,f,3021)%k end
local qk=V(c.folk//N(bF,1)//15-cm.un*3,0,100)local t1=bF*V(52-qk*9//20+cm.un*4,4,82)//100
local y6=L(bF-t1,bF*(15+qk*3//2)//1000)
local fu,az=bF*(140+l(1,82)+qk*2//5)//1000,bF*(105+l(2,85))//1000
e[#e+1]={'r',d(-6532),fu..' / '..az}e[#e+1]={'r',d(-6533),a.F(d(-6534),t1,bF-t1-y6,y6)}
e[#e+1]={'r',d(-6535),a.F(d(-6536),(bF-fu-az)*(8+qk//10+cm.care*2//5)//1000,bF*(4+(10-cm.care)*4//5+(10-cm.clean)*2//5)//1000)}local cf=a.st.civ and a.st.civ.pop and a.st.civ.pop[c.id]
if cf and cf~=bF then e[#e+1]={'r',d(-6537),(bF>cf and d(-6538)or d(-6539))..(bF>cf and bF-cf or cf-bF)}end
end
local AG={{'care',{'1cC','1cC'},220},{'clean',{'1cD','1cD'},190},{'safe',{'1cE','1cE'},190}}
as.office=function()Ad('office')local q,b,o=a.st,W(),eP()local X=o.of
local c=X and q.towns[X.c]if not X or b.town~=X.c then return{{'h',d(-6543)},{'t',d(-6544)}}end
local e={{'h',d(-6545)..w.name(c)},{'s',a.F(d(-6546),a.money(c.gov),X.appr)},il({d(-6547),d(-6548),d(-770),d(-949)})}
if b3==1 then
local K=0
for C,dy in ipairs(mh)do
local lI,al=X.b[dy[1]]or 100,tw(c,X,dy)K=K+al
if sS(c,dy)then
e[#e+1]={'slide',a.T(dy[2])..' · '..a.money(al),lI//5+1,31,function(x)x=(x-1)*5
if x==lI then return end
X.b[dy[1]]=x
if x<lI then X.appr=N(0,X.appr-((lI-x)*2+24)//25)end
w.touch(c)end,lI..'%','0%','150%'}else e[#e+1]={'r',a.T(dy[2]),d(-6549)}end
end
e[#e+1]={'slide',d(-6550),X.tax-3,17,function(x)x=x+3
if x==X.tax then return end
if X.tday==q.day then a.note(d(-6551));return end
local v=x-X.tax
X.tax,X.tday=x,q.day
X.appr=V(X.appr-(v>0 and v*2 or v),0,100)a.note(a.F(d(-6552),x,X.appr))end,X.tax..'%','4%','20%'}if a.Towns and a.Towns.ntax then e[#e+1]={'s',a.F(d(-6553),a.Towns.ntax(c))}end
local zM=a.Towns and a.Towns.taxes and a.Towns.taxes(c,X.tax)or kf(c)*X.tax//10
e[#e+1]={'s',a.F(d(-6554),a.money(zM),a.money(K),a.money(zM-K))}
if a.Towns then a.Towns.ledger(e,c)end
local jp=wi(c,X)e[#e+1]={'s',a.F(d(-6555),jp)}
elseif b3==2 then
for M,f in ipairs(af.list)do
if f.pub and f.from<=a.year()and f.pop<=w.pop(c)*2 and f.need==nil then
local ea,al=w.count(c,f.id),w.cost(c,f)e[#e+1]={'b',a.T(f.name),function()s.go('project',{t=c.id,kinds={f.id},who='gov'})end,(ea>0 and d(-6556)..ea..' · 'or'')..a.money(al),c.gov<al and d(-6557)or nil}
end
end
local c6,nc=0,{}for j,g in ipairs(c.plots)do
if g&63==0 then c6=c6+1
elseif w.ownerOf(g)==0 and w.stageOf(g)~=1 and(w.condOf(g)==0 or w.stageOf(g)==2)and not(a.Hall and a.Hall.razing(c,j))then nc[#nc+1]=j end
end
e[#e+1]={'h',d(-6558)}
e[#e+1]={'s',a.F(d(-6559),c6)}
for C,j in ipairs(nc)do
local f,g=w.at(c,j)local K=w.price(c,j)e[#e+1]={'b',a.T(f.name)..(w.condOf(g)==0 and d(-6560)or d(-6561)),function()s.ask(d(-6562),a.T(f.name)..' · '..a.money(K)..d(-6563),d(-5307),function()
if c.gov<K then return d(-6564)end
a.pay({c.id,'gov'},{c.id,'folk'},K,'land')c.plots[j]=c.plots[j]&~(3<<16)|1<<16
w.touch(c)return d(-6565)
end)end,a.money(K),c.gov<K and d(-6564)or nil}end
e[#e+1]={'s',d(-6566)}
for C,v in ipairs(AG)do
local al=cc(c,v[3])local i=X.acts and X.acts[v[1]]e[#e+1]={'b',a.T(v[2]),function()X.acts=X.acts or{}X.acts[v[1]]={L(4,(i and i[1]or 0)+2),24}a.pay({c.id,'gov'},{c.id,'folk'},al,'works')X.appr=V(X.appr+(v[1]=='safe'and-2 or 4),0,100)
w.touch(c)a.note(a.T(v[2])..' '..iQ(c)[v[1]]..'/10 · -'..a.money(al)..d(-6567))end,a.money(al),c.gov<al and d(-6557)or i and i[2]>22 and d(-6568)or nil}
end
e[#e+1]={'g',{d(-6477),function()s.home('place')end},{d(-6569),s.link('city')}}elseif b3==3 then
e[#e+1]={'bar',d(-6486),X.appr}e[#e+1]={'s',a.F(d(-6570),X.left,a.money(qS(c)),X.terms+1)}
e[#e+1]={'b',d(-6571),function()gl(180);X.meet=q.day;X.appr=L(100,X.appr+4);E.fx({mood=-2})a.note(d(-6572))
end,d(-6573),X.meet and q.day-X.meet<7 and d(-6574)or nf(180)}e[#e+1]={'b',d(-6575),function()gl(120);X.grant=q.day
if a.rnd(100)>45+E.q(5)*6 then a.note(d(-6576));return end
local k=cc(c,120+eQ(c)*110)a.pay('world',{c.id,'gov'},k,'grant')a.note(a.F(d(-6577),a.money(k)))
end,d(-6578),X.grant and q.day-X.grant<84 and a.F(d(-6579),84-q.day+X.grant)or nf(120)}e[#e+1]={'b',X.debt>0 and d(-6580)..a.money(X.debt)or d(-6581)..a.money(cc(c,600)),function()
X.debt,X.dw=cc(c,690),cc(c,24)a.pay('world',{c.id,'gov'},cc(c,600),'loan')a.note(a.F(d(-6582),a.money(X.dw)))end,nil,X.debt>0 and a.F(d(-6583),a.money(X.dw or 0))or nil}
e[#e+1]={'g',{d(-6584),function()gh=0;s.go('cvsum','steal')end},{d(-6585),s.link('flee')},{d(-6525),function()gh=0;s.go('cvsum','gift')end},{d(-6527),s.link('stance')},
{d(-6586),function()hi(d(-6587),d(-6588),d(-6589),function()jc({'1c+','1c+'});s.home('hero')end)end},
{d(-6526),s.link('great')}}e[#e+1]={'s',d(-6591)}else
ze(e,c)
local r,u=w.labour(c)e[#e+1]={'r',d(-952),tostring(w.pop(c))}e[#e+1]={'r',d(-6592),tostring(r-u)}e[#e+1]={'r',d(-6593),tostring(w.scan(c).shops)}wp(e,c)e[#e+1]={'g',{d(-6477),function()s.home('place')end},{d(-6594),s.link('city')}}
end
return e
end
local function F4(c,X,k)local br=k*100//N(1,c.gov)a.pay({c.id,'gov'},'hero',k,'theft')X.took=X.took+k
X.susp=L(100,X.susp+V(6+br*3//2,7,100))E.fx({mood=-2-br//14})if br>=30 then X.appr=N(0,X.appr-br//5)end
be({'1d3','1d3'},0,a.money(k))return a.T(eC:get('steal')[br>=80 and 4 or br>=30 and 3 or br>=5 and 2 or 1])end
local xg
as.cvsum=function(A)local q,b,o=a.st,W(),eP()local c=E.town()local X=o.of
local e
if A=='steal'then
if not X or X.c~=c.id then return{{'h',d(-6596)},{'t',d(-6597)}}end
local uA=N(0,c.gov)e={{'h',d(-6596)},{'s',d(-6598)..a.money(uA)},
{'t',X.took>0 and a.F(d(-6599),a.money(X.took))or d(-6600)}}
yr(e,uA)local br=gh*100//N(1,uA)e[#e+1]={'s',gh<1 and' 'or br>=50 and d(-6601)or br>=15 and d(-6602)or br>=3 and d(-6603)or d(-6604)}
e[#e+1]={'b',d(-6605)..a.money(gh),function()local k=gh
hi(d(-6605)..a.money(k)..'?',d(-6606),
d(-5261),function()gh=0;return F4(c,X,L(k,N(0,c.gov)))end)end,nil,gh<1 and d(-766)or nil}else
local t=A=='great'and xg
e={{'h',t and a.T(ff:get(t.k)[1])or d(-6607)},{'s',d(-6608)..a.money(b.cash)},
{'t',t and d(-6609)or d(-6610)}}
yr(e,N(0,b.cash))e[#e+1]={'b',d(-6611)..a.money(gh),function()local k=gh
gh=0
if t then
a.pay('hero',{t.c,'biz'},k,'works')t.me=t.me+k//(40*Q)aM(t,k*10//cc(q.towns[t.c],100))a.note(d(-6612))
else
a.pay('hero',{c.id,'gov'},k,'gift')local l=Z(c.id)l.g=L(1000000000,(l.g or 0)+k)bw(c.id,V(k*12//kf(c),1,20))if X and X.c==c.id then X.appr=L(100,X.appr+V(k*4//kf(c),0,6))end
a.note(k*2>=kf(c)and d(-6613)or d(-6614))
end
s.back()end,nil,gh<1 and d(-766)or nil}end
return e
end
local function xr(c)local ar={}for z,p in ipairs(a.st.towns)do
if p.nat~=c.nat then
local v=J.dist(c.cells[1],p.cells[1])local D=ar[p.nat or 1]if not D or v<D[2]then ar[p.nat or 1]={z,v}end
end
end
local F={}for C,D in pairs(ar)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for f=4,#F do F[f]=nil end
return F
end
local n_,sX=1,1
local function sW(X,f)return V(({66,84,78})[f]+(E.q(3)+E.q(6))*3-X.susp*({35,20,75})[f]//100,5,95)end
local function dc(c,f)return f==1 and qS(c)*3 or f==2 and N(50*Q,W().cash//6)or 0 end
local function Db(c,X,au,f)local b,o=W(),eP()local hG=X.took
local p=a.st.towns[au]gl(L(240,a.DAY-a.st.min))a.pay('hero','world',L(b.cash,dc(c,f)),'fare')
E.fx({mood=-8})local ac=a.rnd(100)<=sW(X,f)if ac then
jc({'1dN','1dN'})bw(c.id,-60)if b.home and not b.home.own then b.home=nil end
b.town,b.seen[au]=au,true
if hG>0 then o.hunt={J.natOf(c),hG,a.st.day+25+a.rnd(40),c.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(c),hG,0,c.id}jC()jc({'1dO','1dO'})
bw(c.id,-40)end
hT(hG>0 and'embezzle'or'flight',c.id,ac and hG or 0,hG>0 and{'1dP','1dP'}or{'1dQ','1dQ'})s.home('place')if not ac then return a.T(eC:get('way')[f][3])end
return a.F(d(-6619),w.name(p),J.natName(J.natOf(p)))end
as.flee=function()local b,X=W(),iK()
local c=E.town()local e={{'h',d(-6585)}}if not X or X.c~=c.id then e[2]={'t',d(-6620)};return e end
e[2]={'s',a.F(d(-6621),a.money(b.cash),a.money(X.took))}
local R=xr(c)if#R==0 then e[3]={'t',d(-6622)};return e end
if n_>#R then n_=1 end
e[#e+1]={'t',d(-6623)}
local t={'g'}for f,D in ipairs(R)do local p=a.st.towns[D[1]];t[#t+1]={w.name(p)..', '..J.natName(J.natOf(p)),function()n_=f end,n_==f}end
e[#e+1]=t
e[#e+1]={'t',d(-6624)}local Ap=eC:get('way')for f=1,3 do
local y=dc(c,f)e[#e+1]={'b',(sX==f and'[x] 'or'[  ] ')..a.T(Ap[f][1]),function()sX=f end,y>0 and a.money(y)or d(-3681)}
e[#e+1]={'s',a.T(Ap[f][2])..' '..d(-6625)..aX(sW(X,f))..'.'}end
local au,f=R[n_][1],sX
e[#e+1]={'b',d(-6626),function()hi(d(-6627),w.name(a.st.towns[au])..'. '..a.F(d(-6628),aX(sW(X,f))),
d(-6626),function()return Db(c,X,au,f)end)end,nil,b.cash<dc(c,f)and a.F(d(-256),a.money(dc(c,f)))or nil}return e
end
as.stance=function()local o,c=eP(),E.town()local X,B=o.of,pB()
local e={{'h',d(-6527)}}if not X and not B then e[2]={'t',d(-6629)};return e end
local R=eC:get('stance')local jm=X and(20+eQ(c)*15)*Q or(4+eQ(c)*3+(B and B.tier or 1)*4)*Q
for f=1,3 do
e[#e+1]={'b',(o.st==f and'[x] 'or'[  ] ')..a.T(R[f][1]),function()o.st=f end,f==3 and'+'..a.money(jm)..d(-818)or nil}e[#e+1]={'s',a.T(R[f][2])}end
e[#e+1]={'bar',d(-6630),X and X.susp or o.dirt}local b6=ck(c)
e[#e+1]={'s',(o.st==1 and B and a.F(d(-6631),N(1,12-o.honor))or'')..d(-6632)..(b6<=3 and d(-6633)or b6<=7 and d(-4993)or d(-6634))..d(-6635)}
return e
end
local function hg(o,b)local X,B=o.of,pB()if not X and not B then o.dirt,o.honor=N(0,o.dirt-1),0;return end
local c=a.st.towns[X and X.c or B.town]if o.st==3 then
local k=X and(20+eQ(c)*15)*Q or(4+eQ(c)*3+B.tier*4)*Q
k=L(k,N(0,c.biz))
a.pay({c.id,'biz'},'hero',k,'bribe')o.honor=0
if X then X.susp,X.took=L(100,X.susp+3),X.took+k else o.dirt=L(100,o.dirt+3)end
elseif o.st==1 then
o.honor=o.honor+1
if X then X.susp=N(0,X.susp-1);if o.honor%2==0 then X.appr=L(100,X.appr+1)end
else
o.dirt=N(0,o.dirt-2)if o.honor>=12 then
o.honor=0
B.plus=(B.plus or 0)+E.pay(c,B.tier,B.plot)*6//100
bw(c.id,4)be({'1di','1di'},0)end
end
else o.dirt=N(0,o.dirt-1)end
if B and o.dirt>8 and a.rnd(1000)<=o.dirt*(11+ck(c)*2)//10 then
local K=(60+o.dirt*2)*Q
o.dirt=0
E.lose({'1dj','1dj'})hT('corrupt',c.id,K,{'1dk','1dk'})
return
end
if a.st.day>=(o.gnext or 0)and b.town==c.id then
local v=X and X.susp or o.dirt
local f=v>=22 and a.rnd(2)==1 and'g5'or o.st==1 and a.rnd(4)==1 and'g6'or'g'..a.rnd(4)if f~=o.glast and am.push(f,{c=c.id})then o.glast,o.gnext=f,a.st.day+18+a.rnd(16)end
end
end
local function Ef(o,X,b)local q=a.st
local c=q.towns[X.c]local e0,gA={c.id,'gov'},{c.id,'folk'}for f,i in pairs(X.acts or{})do i[2]=i[2]-1;if i[2]<=0 then X.acts[f]=nil;w.touch(c)end end
local v=0
for C,dy in ipairs(mh)do v=v-(tw(c,X,dy)-tw(c,{b={}},dy))end
if v>0 then a.pay(gA,e0,L(v,N(0,c.folk)),'tax')elseif v<0 then a.pay(e0,gA,L(-v,N(0,c.gov)),'services')end
if X.debt>0 then
local k=L(X.dw,X.debt,N(0,c.gov))a.pay(e0,'world',k,'loan');X.debt=X.debt-(k>0 and k or X.dw)if X.debt<0 then X.debt=0 end
end
local i=X.tax>=16 and-5 or X.tax>=13 and-2 or X.tax<=6 and 2 or 0
X.acc=X.acc+wi(c,X)i=i+X.acc//10;X.acc=X.acc%10
if X.appr>65 then i=i-1 end
if b.town~=X.c then X.away=X.away+1;if X.away>=2 then i=i-4 end else X.away=0 end
X.susp=N(0,X.susp-1)
if X.susp>8 and a.rnd(100)<=X.susp//3+L(10,X.took*20//kf(c))then
local hG=X.took
if b.town==X.c or J.natOf(E.town())==J.natOf(c)then
o.hunt={J.natOf(c),hG,0,c.id}if not a.Law then jC()end
elseif hG>0 then o.hunt={J.natOf(c),hG,q.day+25+a.rnd(40),c.id}end
jc({'1dl','1dl'})hT(hG>0 and'embezzle'or'corrupt',c.id,hG,hG>0 and{'1dP','1dP'}or{'1dk','1dk'})return
end
if q.day>=X.next and b.town==X.c then
local f='m'..a.rnd(15)if f~=X.last and am.push(f,{c=X.c})then X.last,X.next=f,q.day+12+a.rnd(12)end
end
if c.gov<kf(c)//4 then
i=i-6
be({'1dm','1dm'},0,a.money(c.gov))
else
local a_=a.rnd(100)if a_<=8 then i=i-4;be({'1dn','1dn'},0)elseif a_>=92 then
local k=cc(c,130)a.pay('world',e0,k,'fair');i=i+3
be({'1do','1do'},0,a.money(k))
end
end
X.appr=V(X.appr+i,0,100)if X.appr<22 then jc({'1dp','1dp'});return end
a.pay(e0,'hero',L(qS(c),N(0,c.gov)),'wages')X.left=X.left-1
if X.left>0 then return end
local ki=V(X.appr*82//100+8-X.susp//4+a.rnd(9)-5,5,92)X.terms=X.terms+1
if X.terms>=3 then jc({'1dq','1dq'})
elseif ki>=51 then X.left=48;be({'1dr','1dr'},0,ki)else jc({'1ds','1ds'})end
end
local function Eu(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]if b.mayor==c.id or not w.has(c,'office')or c.gov<kf(c)*2 or not zK(c)then return end
local au=xr(c)[1]if not au then return end
local p=q.towns[au[1]]local C,aw=U.mayor(c)local i,e=_.pairs(aw)
local k=c.gov//3+a.rnd(N(1,c.gov//3))a.pay({c.id,'gov'},{p.id,'folk'},k,'theft')no(c)local C,mW=U.mayor(c)local h,m=_.pairs(mW)o.fled={n=aw.n,s=aw.s,c=c.id,to=p.id,sum=k,day=q.day}be({'1dt',
'1dt'},0,w.pair(c),i,e,a.money(k),w.pair(p),h,m)end
local function w4(c,r)if r=='big'then return w.pop(c)>=600 end
if r=='rare'then return a.hash(a.st.seed,c.id,771)%4==0 end
if r=='rail'then return not w.rail(c)end
return r==''or J.around(c,r)>0
end
local function F8(o,b,u)local q=a.st
local c=q.towns[u.c]local v=aH:get(u.k)local bo=b.town==c.id and not b.jail
local bF=w.pop(c)
o.hits[c.id]={k=u.k,y=a.year(),n=bF,left=v[3]}w.leave(c,bF*(100-v[4])//100)local iF=false
for j=1,#c.plots do
local g=c.plots[j]local f=af.list[g&63]if f and w.stageOf(g)==0 then
local l=a.hash(q.seed,q.day,c.id*1000+j,772)%100
local b1=w.ownerOf(g)==2 or b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j
if b1 then iF=w.ownerOf(g)==2 or iF;c.plots[j]=w.setCond(g,N(1,w.condOf(g)-3-l%4))elseif l<25 and f.id~='townhall'and(w.scan(c).n[g&63]or 0)>1 then
w.close(c,j,'doom')if l<9 then c.plots[j]=w.setCond(c.plots[j],0)end
else c.plots[j]=w.setCond(g,N(1,w.condOf(g)-1-l%3))end
end
end
w.touch(c)be({'1du','1du'},0,v[1],w.pair(c))
if iF then be({'1dv','1dv'},0,w.pair(c))end
if not bo then return end
if o.warn then o.warn=nil;bw(c.id,15)end
if not(o.keep and q.day-o.keep<15)then
local k=L(b.cash//5,150*Q)
if k>0 then a.pay('hero',{c.id,'folk'},k,'lost');be({'1dw','1dw'},0,a.money(k))end
end
if a.rnd(100)<=v[5]then E.fx({health=-L(b.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then b.health=0;b.hurt={doom=100};return end
am.push('doom',{c=c.id,k=u.k})end
local function CI(o,b)local q=a.st
for z,p in pairs(o.hits)do p.left=p.left-1;if p.left<=0 then o.hits[z]=nil;w.touch(q.towns[z])end end
local p=o.hits[b.town]if p and not p.met and p.left>20 and p.day~=q.day then p.met=true;am.push('come',{c=b.town})end
if o.plan or q.day<140 or a.rnd(64)>1 then return end
local z=a.rnd(7)==1 and b.town or a.rnd(#q.towns)local c=q.towns[z]if o.hits[z]or w.pop(c)<40 then return end
local f=a.rnd(aH.n)if not w4(c,aH:get(f)[6])then return end
o.plan={k=f,c=z,d=q.day+7+a.rnd(7)}
if z==b.town and a.rnd(3)>1 then am.push('omen',{c=z})end
end
function U.ruin(c)local p=a.st.civ and a.st.civ.hits[c.id]if not p then return end
local v=aH:get(p.k)return a.T(v[1])..', '..p.y,aO(v[2],{c=c.id})..a.F(d(-6651),p.n)
end
local vp='rail road dam light mast air stat park star bridge canal cathedral opera zoo metro tv'local function gz(c,f)local r=ff:get(f)if a.year()<r[4]or not w4(c,r[5])then return false end
for C,t in ipairs(eP().gw)do if t.c==c.id and(t.k==f or not t.e)then return false end end
if f=='rail'then for C,l in ipairs(J.roadsOf(c.id))do if w.rail(a.st.towns[l[1]==c.id and l[2]or l[1]])then return true end end return false end
return true
end
local function eJ(c,f)local o=eP()local t={k=f,c=c.id,p=0,y=a.year(),me=0}o.gw[#o.gw+1]=t
be({'1dy','1dy'},0,ff:get(f)[1],w.pair(c))
return t
end
hs=function(t)local q,b=a.st,W()local c=q.towns[t.c]local r=ff:get(t.k)t.e=a.year()if t.k=='rail'then
for C,l in ipairs(J.roadsOf(c.id))do
if l[4]~=1 and w.rail(q.towns[l[1]==c.id and l[2]or l[1]])then l[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
w.touch(c)if t.me>=25 then
t.nm=true
bw(c.id,25);E.fx({mood=20})be({'1dz','1dz'},0,r[1],w.pair(c))end
be({'1d+','1d+'},0,r[1],w.pair(c),r[3])
if b.town==c.id then am.push('gwo',{c=c.id,w=t.k})end
end
local function of(t)return ff:get(t.k)[2]*cc(a.st.towns[t.c],100)//1500 end
U.keepWork=of
local function DH(o)local q=a.st
local bL=q.day//7
for C,t in ipairs(o.gw)do
if t.e then
local c=q.towns[t.c]
local fa,bk=of(t),a.Towns.stateAcc and a.Towns.stateAcc(c)local dI=bk and q.towns[bk[1]].state>=fa and bk or c.gov>=fa and{c.id,'gov'}t.q=t.q or 10
if dI then
a.pay(dI,{c.id,'folk'},fa,'upkeep')if t.q<10 and bL%4==0 then t.q=t.q+1 end
elseif bL%6==0 and t.q>0 then
t.q=t.q-1
if t.q==3 then be({'1d-','1d-'},0,ff:get(t.k)[1],w.pair(c))end
end
end
end
end
local function f4(o,b)local q=a.st
DH(o)for C,t in ipairs(o.gw)do
if not t.e then
local c=q.towns[t.c]local bk=a.Towns.stateAcc and a.Towns.stateAcc(c)local br=cc(c,100)//20
if bk and a.st.towns[bk[1]].state>=br then a.pay(bk,'world',br,'works')
elseif c.gov>0 then a.pay({c.id,'gov'},'world',c.gov//20,'works')end
aM(t,(5+eQ(c)*2)*(o.hits[t.c]and 3 or 10)//10)end
end
if q.day<o.next then return end
o.next=q.day+420+a.rnd(420)local cq=0
for C,t in ipairs(o.gw)do if not t.e then cq=cq+1 end end
if cq>=3 or#o.gw>=24 then return end
for C=1,6 do
local c=q.towns[a.rnd(5)<=2 and b.town or a.rnd(#q.towns)]local k,f=a.rnd(16),nil
for z in vp:gmatch('%S+')do k=k-1;if k==0 then f=z end end
if gz(c,f)then eJ(c,f);return end
end
end
local function oF(t,f,h,m)local r=ff:get(f)for C,p in ipairs(r.sign)do
local g={}for j=1,#p,2 do g[j],g[j+1]=h+p[j],m+p[j+1]end
t:polyline(g)end
for C,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
local Bo={care={'1e0','1e0'},clean={'03+','03+'},safe={'1e1','1e1'},road={'1e2','1e2'}}
local function xj(f)local r=ff:get(f)local n=a.T(r[3])..'. '..a.F(d(-6659),'+'..r[6])if r[7]then n=n..' '..a.F(d(-6660),a.T(Bo[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if f=='rail'then n=n..' '..d(-6661)end
return n
end
local n7
as.great=function()
Ad('great')local q,b,o=a.st,W(),eP()local c=E.town()local e={{'h',d(-6526)},{'s',d(-6662)},{'img',66,function(t,h,m,r)local f=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do oF(t,z,h+34+f*64,m+36);f=f+1 end
s.fill(h,m+60,r,2)end}}local t=n7 and o.gw[n7]if t then
local r=ff:get(t.k)local mJ=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..w.name(mJ)..(t.e and d(-6663)..t.e or d(-6664)..t.y)}
e[#e+1]={'bar',d(-6665),t.e and 100 or L(99,t.p*10//r[2])}e[#e+1]={'t',d(-6666)..xj(t.k)}e[#e+1]={'r',d(-6667),a.money(r[2]*cc(mJ,100))}if t.e then
e[#e+1]={'r',d(-6668),a.money(of(t))..d(-818)}
e[#e+1]={'bar',d(-6029),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-6669)}end
end
e[#e+1]={'r',d(-6670),t.me..d(-1495)}
e[#e+1]={'s',t.me>=25 and d(-6671)or a.F(d(-6672),a.money(40*Q))}
if not t.e then
local aA=(6+eQ(mJ))*Q
e[#e+1]={'b',d(-537),function()gl(300,26);t.day=q.day;t.me=t.me+1
a.pay({mJ.id,'gov'},'hero',L(aA,N(0,mJ.gov)),'wages')if b.skill<40 then b.skill=b.skill+1 end
a.note(a.F(d(-6673),a.money(aA))..a.T(eC:get('shift')[a.rnd(3)]))
aM(t,15)if not t.e and a.rnd(5)==1 then am.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-6674),b.town~=t.c and d(-6675)..w.name(mJ)..'.'or t.day==q.day and d(-6676)or nf(300,30)}
e[#e+1]={'b',d(-6677),function()gh,xg=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-6678),function()n7=nil end}return e
end
e[#e+1]=il({d(-6679),d(-6680),d(-6681)})
if b3>3 then b3=1 end
if b3==3 then
local r=as.works and as.works()or{}for f=2,#r do e[#e+1]=r[f]end
return e
end
if b3==1 then
e[#e+1]={'s',d(-6682)}
if#o.gw==0 then e[#e+1]={'t',d(-6683)}end
for f=#o.gw,1,-1 do
local p=o.gw[f]local r=ff:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..w.name(q.towns[p.c]),function()n7=f end,p.e and d(-6684)..p.e or L(99,p.p*10//r[2])..'%'}end
else
local al=600*Q
e[#e+1]={'t',w.name(c)..a.F(d(-6685),a.money(al))}
local aj=Av(c.id)and d(-6686)or b.mayor~=c.id and bw(c.id)<25 and d(-6687)or nf(0,nil,al)
for f in vp:gmatch('%S+')do
if gz(c,f)then
local r=ff:get(f)e[#e+1]={'b',a.T(r[1]),function()hi(a.T(r[1])..'?',a.F(d(-6688),xj(f),a.money(r[2]*cc(c,100)),a.money(al)),d(-6680),function()
g5(c,al,'plans','biz')local p=eJ(c,f)p.me=15;aM(p,120);bw(c.id,8)n7=#o.gw
return d(-6689)end)end,nil,aj or nil}end
end
end
return e
end
qJ=function(c,j,I)
local g=c.plots[j]if not g or g&63~=af.by.park then return end
local M=I==2 and af.by.workshop or af.by.rows
c.plots[j]=0
w.touch(c)w.build(c,M,false,nil,j)a.pay({c.id,'biz'},'world',L(w.cost(c,af.list[M]),N(0,c.biz)),'build')be({'1eY','1eY'},c.id,w.pair(c),eC:get('new')[I])
end
local function f8(o,b)local q=a.st
local c=q.towns[a.rnd(3)==1 and b.town or a.rnd(#q.towns)]local d9=pL(c)<=2 and a.rnd(3)>1
local l,eU=Z(c.id),a.rnd(#c.plots)local g=c.plots[eU]local f=af.list[g&63]local bJ=a.rnd(4)if bJ==1 then
if d9 and not l.mon and w.pop(c)>=300 and c.gov>cc(c,60)then
l.mon=a.rnd(8)a.pay({c.id,'gov'},'world',cc(c,60),'build')be({'1eZ','1eZ'},c.id,w.pair(c),eC:get('mon')[l.mon])elseif not d9 and l.mon and a.rnd(4)==1 then
be({'1ea','1ea'},c.id,w.pair(c),eC:get('mon')[l.mon])
l.mon=nil
end
elseif bJ==2 and f and f.cap>0 and w.stageOf(g)==0 and w.ownerOf(g)==0 then
local a2,b2=w.condOf(g),w.fix(c,eU)if d9 and a2<=6 and c.folk>=b2*6 then
a.pay({c.id,'folk'},'world',b2*3,'repair')c.plots[eU]=w.setCond(g,a2+3);w.touch(c)
be({'{1}: {2}','{1}: {2}'},c.id,w.pair(c),eC:get('alive')[1])elseif not d9 and a2>=4 then
c.plots[eU]=w.setCond(g,a2-2);w.touch(c)if w.numOf(g)==0 and not(b.home and b.home.town==c.id and b.home.plot==eU)then
w.close(c,eU,'empty')
be({'{1}: {2}','{1}: {2}'},c.id,w.pair(c),eC:get('alive')[2])end
end
elseif bJ==3 and d9 and c.id==b.town and w.pop(c)>=600 and am.waiting()==0 then
local tW=w.find(c,'walk')if#tW>1 then am.push('green',{c=c.id,i=tW[#tW],k=a.rnd(eQ(c)>=3 and 2 or 1)})end
end
end
a.on('night',function()local o=a.st.civ
local b=W()if not o or b.dead then return end
local Y,d5=a.st.day,o.camp
if d5 then
if Y>=d5.deb and not d5.done and b.town==d5.c then d5.done=true;am.push('debate',{c=d5.c})end
if Y>=d5.day then GG(o,d5)end
end
local u=o.plan
if u and Y>=u.d then o.plan=nil;F8(o,b,u)end
end)a.on('week',function()local b=W()if b.dead then return end
local o=eP()local q=a.st
if o.of then Ef(o,o.of,b)end
hg(o,b)for f=#o.trail,1,-1 do
local e=o.trail[f]e.w=e.w-1
if a.rnd(1200)<=e.r*10 then
table.remove(o.trail,f)local c=q.towns[e.c]no(c)be({'1eb','1eb'},0,w.pair(c))hT('bribe',e.c,e.s,{'1ec','1ec'})
elseif e.w<=0 then table.remove(o.trail,f)end
end
CI(o,b)f4(o,b)f8(o,b)if a.rnd(50)==1 then Eu(o,b)end
local gC=o.hunt
if gC and gC[2]>0 and not b.jail then
local a9=J.natOf(E.town())if a9~=gC[1]then
if q.day>=gC[3]and am.push('hunt',{c=b.town,s=gC[2]})then gC[3]=q.day+45 end
elseif not a.Law then
local k=jC()be({'1ed','1ed'},0,a.money(k))end
end
end)a.on('year',function()local o=eP()o.pop={}for z,c in ipairs(a.st.towns)do o.pop[z]=w.pop(c)end
end)a.on('begin',function()local o=a.st and a.st.civ
if not o then return end
if o.of then no(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end)local ls=as.city
as.city=function()local e=ls()local c=E.town()local o=a.st.civ
local aa={{'r',d(-6696),(U.mayor(c))}}local u=eC:get('econ')[pL(c)]aa[#aa+1]={'r',d(-6697),a.T(u[1])}aa[#aa+1]={'s',a.T(u[2])}
ze(aa,c)if c.projects then
if(c.projects.untilDay or 0)>a.st.day then aa[#aa+1]={'s',d(-6698)}end
for z,kl in pairs(mk)do
if c.projects[z]then aa[#aa+1]={'r',d(-6699),a.T(kl[1])}end
end
end
wp(aa,c)local l=o and o.t[c.id]if l and l.mon then aa[#aa+1]={'r',d(-6700),a.T(eC:get('mon')[l.mon])}end
local i,h=U.ruin(c)if i then aa[#aa+1]={'note',i..'. '..h}end
aa[#aa+1]={'g',{d(-5038),s.link('hall')},{d(-6701),s.link('wards')},{d(-6526),s.link('great')}}
for f,x in ipairs(aa)do table.insert(e,6+f,x)end
return e
end
s.dealsMore[#s.dealsMore+1]={{'1Ek','1Ek'},'hall',function()local b=a.st.hero;return b.mayor==b.town or w.has(E.town(),'office')end}s.dealsMore[#s.dealsMore+1]={{'1b+','1b+'},'great'}
s.spotMore[#s.spotMore+1]=function(e,c,j)local f,g=w.at(c,j)if not f then return end
if f.id=='townhall'and w.isOpen(c,j)then e[#e+1]={'b',d(-5038),s.link('hall')}end
if w.ownerOf(g)==1 and w.isOpen(c,j)and W().mayor~=c.id and w.has(c,'office')and not Bg[f.id]then
e[#e+1]={'b',d(-6702),function()s.go('tbuy',j)end}end
end
local function Dm(c)local l=Z(c.id);local t=a.hash(a.st.seed,c.id*59+(l.e or 0),974)%100;return t<45 and 1 or t<80 and 2 or 3 end
as.tbuy=function(j)local c,o,b=E.town(),eP(),W()
local f,g=w.at(c,j or 0)if not f or w.ownerOf(g)~=1 then return{{'h',d(-6703)},{'t',d(-6704)}}end
local l6=w.price(c,j)local cq,tn=l6*70//100,l6*30//100
local t=Dm(c)local e={{'h',a.F(d(-6705),a.T(f.name))},
{'t',d(-6706)},
{'r',d(-6707),a.money(cq)},{'r',d(-6708),a.money(tn)},{'s',({d(-6709),d(-6710),
d(-6711)})[t]}}local bL=a.st.day//7
o.tb=o.tb or{}local de=o.tb[c.id]==bL and d(-6712)or b.cash<l6 and a.F(d(-3978),a.money(l6))or nil
e[#e+1]={'b',d(-6713),function()o.tb[c.id]=bL
if t==3 or t==2 and bw(c.id)<20 then
if t==3 then
bw(c.id,-6)if ck(c)>=6 then hT('bribe',c.id,tn,{'1ec','1ec'});a.note(d(-6714));return end
a.note(d(-6715));return
end
a.note(d(-6716));return
end
a.pay('hero',{c.id,'gov'},cq,'sale');a.pay('hero','world',tn,'bribe')c.plots[j]=g&~(3<<16)|2<<16
w.touch(c)be({'1ez','1ez'},c.id,f.name)a.note(a.F(d(-6718),a.T(f.name)))
s.back()end,nil,de}return e
end
end
do
local a=Sim
local d,s,E,w,J,af,am,T=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.Scene,a.A
local as,V,L,N,ag=s.screens,a.clamp,math.min,math.max,a.F
local eL={}a.Law=eL
local dL,rA,Q=336,99999,40
local cn=a.Story and a.Story.sums or function(n)return n end
local function G(g)if type(g)~='table'then return g end return d(g[1],g[2])end
local aH=a.data(1162,0,26,"|resist:01|arson:02|murder:03|felony:04|armed:05|raid:06|raid_try:07|robbery:08|robbery_try:09|banditry:0A|extortion:0B|threats:0C|burglary:0D|illegal:0E|bribe_try:0F|bribe:0G|graft:0H|desertion:0I|carry:0J|keep:0K|confess:0L|tip:0M|theft:0N|escape:0O|treasury:0P|debt:0Q")local mf=a.data(1188,20,24,"|first:0L|back:0M|eve:0N|acts:0O")local rv=a.data(1212,6,14,"|fine:07|soft:08|hard:09|calm:0A|sweat:0B|obj:0C|plead:0D|judge:0E")eL.CASES=rv
local function W()return a.st.hero end
local p=E.q
local function dm()local q=a.st
if not q.law then q.law={cs={},terms=0,lore=0}end
return q.law
end
local function qo()return J.natOf(E.town())end
local function pQ(z)local y=W().fame;return y and y[z]or 0 end
E.CAUSE.verdict={'1kT','1kT'}local function aO(bB,i,e)if a.Press then a.Press.note('law',bB,0,i,e)else a.news(bB,0,i,e)end
a.note(ag(G(bB),G(i),G(e)))end
local function fh(z,i,bM)local hm=a.Games and a.Games[z]
if hm then return hm(i,bM)end
bM(V(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
local function aX(k)return k<8 and d(-7070)or k<20 and d(-7071)or k<40 and d(-7072)
or k<60 and d(-7073)or d(-7074)end
function eL.code(a9)local q=a.st
local function l(f,k)return a.hash(q.seed,a9*131+17,870+f)%k+1 end
local n,u,m,h=l(1,10),l(2,10),a.year(),a.hash(q.seed,a9,97)
local jf=n<=3 and 1 or n<=7 and 2 or 3
local gb=(u<=2 and 1868+l(3,50)or u<=8 and 1920+l(3,75)or 9999)+(jf==3 and 25 or jf==1 and-15 or 0)return{harsh=jf,death=m<gb,life=not(jf==1 and m>=1975),top=(jf==1 and 21 or jf==2 and 25 or 30)*dL,k=jf==1 and 7 or jf==2 and 10 or 14,
board=(jf==1 and 12 or jf==2 and 18 or 25)*dL,bet=h%3,debt=h%4==0,indep=V(4+h//8%6+(m>=1970 and 1 or 0),2,10)}end
local function eg(v)if v>=90000 then return d(-7075)end
if v<60 then return v..d(-7076)end
local m,n=v//dL,''local A,i,e=(v-m*dL)//28,m%10,m%100
if m>0 then
n=m..(m==1 and d(-7077)or i==1 and e~=11 and d(-7078)or i>=2 and i<=4 and(e<12 or e>14)and d(-7079)or d(-7080))end
if A>0 and m<10 then n=n..(n~=''and' 'or'')..A..(A==1 and d(-7081)or d(-7082))end
return n
end
eL.span=eg
local function ut(c,k)local h=L(k,20000000)*100//N(20000,w.wage(c,420)*48)local l=L(h,40000)while l*l>h do l=(l+h//l)//2 end
return V(403*l//10,45,30*dL)end
local function lr(eZ)local n=''for j,z in ipairs(eZ)do local k=G(aH:get(z)[1]);n=j==1 and k or n..', '..a.lower(k)end
return n
end
local function ui(a9,bo,M)local ar,bN,cR
for C,c in ipairs(a.st.towns)do
if J.natOf(c)==a9 then
if c.cap then bN=c end
if af.by[M]and w.count(c,M)>0 then
local v=J.dist(c.cells[1],bo.cells[1])if not cR or v<cR then ar,cR=c,v end
end
end
end
return ar or bN or bo
end
function eL.open(aN,M,em,b_,ci,K)a.Story.court()local vO=a.st.hero;vO.cases=(vO.cases or 0)+1
a.Self.mark('crook',b_ and b_>=30 and 2 or 1)local q,b6=a.st,dm()local f=aH:get(M)if not f then M='theft';f=aH:get(M)end
local c=q.towns[aN]or E.town()b_=N(b_ or 0,f[2])*(4+L(4,b6.terms))//4
if(b6.prob or 0)>q.day then b_=b_+N(10,b_//4);b6.prob=nil end
local a9,ax=J.natOf(c),nil
for C,o in ipairs(b6.cs)do if o.nat==a9 then ax=o end end
if ax then
local bH
for C,z in ipairs(ax.ch)do bH=bH or z==M end
if not bH then ax.ch[#ax.ch+1]=M end
ax.fine=L(1000000000,ax.fine+em)ax.days=L(60000,N(ax.days,b_)+L(ax.days,b_)//2)else
ax={nat=a9,town=c.id,court=ui(a9,c,'court').id,ch={M},due=q.day+(ci or 3),fine=em,days=b_,sum=0}b6.cs[#b6.cs+1]=ax
end
ax.sum=L(500000000,ax.sum+(K or 0))if f[3]==1 then ax.kills=(ax.kills or 0)+1 end
if f[3]==2 and a.Army and a.Army.war and a.Army.war()then ax.war=1 end
return ax
end
local function Am(c)local y=pQ(c.id)return V(18+L(w.count(c,'police'),3)*14+(c.cap and 10 or 0)+(y<0 and 10 or-L(10,y//5))-p(4)*5-p(6)*4-p(3)*4,5,95)
end
function eL.risk(c)local k=Am(c or E.town())return k<25 and d(-7083)or k<45 and d(-7084)or k<65 and d(-7085)or d(-7086)
end
function eL.crime(M,aN,K,hi)local q=a.st
local b=q and q.hero
if not b or b.dead then return false end
local c=q.towns[aN]or E.town()K=L(K or 0,500000000)if not hi and a.rnd(100)>Am(c)then return false end
local ax=eL.open(c.id,M,K>0 and K*2 or 60*Q,M=='treasury'and ut(c,K)or 0,3,M=='treasury'and K or 0)
if M=='treasury'and K//2>=c.gov//3+K//3 then ax.grand=1 end
for C,g in ipairs(b.pp)do if g.town==c.id and g.rel then g.rel=N(0,g.rel-18)end end
aO({'1kl','1kl'},(aH:get(M)or aH:get('theft'))[1])
return true
end
function eL.case(a9)local b6=a.st and a.st.law
if b6 then for C,o in ipairs(b6.cs)do if o.nat==a9 then return o end end end
end
function eL.wanted(a9)return eL.case(a9)~=nil end
local function zs(ax)local f,fA=100,ax.speech
if ax.lawyer then f=ax.lawyer==2 and 60 or 78 end
if fA then f=f*(fA>=26 and 60 or fA>=16 and 75 or fA>0 and 88 or 110)//100 end
if ax.plea then f=f*(ax.plea=='back'and 55 or 70)//100 end
f=f*(100-a.Self.regard(a.st.towns[ax.town])*7)//100
f=f*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return f
end
local function wk(ax,ck)local k=ax.kills or 0
return ck.death and(k>=2 or ck.harsh>=2 and(k>=1 or ax.war==1)or ck.harsh==3 and ax.grand==1)or false
end
local function Fd(ax)local ck=eL.code(ax.nat)local v,k=ax.days*ck.k//10*zs(ax)//100,ax.kills or 0
local e=v*5//4
return L(v*3//4,ck.top),L(e,ck.top),wk(ax,ck)and'death'or(e>ck.top or k>=1)and ck.life and(e>ck.top or k>=2 or ck.harsh>=2)and'life'or nil
end
local function fa(b_,aI,m0,fN)return(aI+L(b_,25*dL)*m0//100+2)//5*5*Q*(fN and 4 or 1)end
local function x8(ax)local b6=dm()local k=V(6+p(4)*6+p(5)*6+pQ(ax.town)//5+(ax.lawyer and 22 or 0)+(ax.speech or 0)+(b6.lore>=50 and 15 or 0)-7*L(4,b6.terms),2,75)if ax.plea then return 0 end
return(k+(ax.lawyer==2 and 10 or 0))*(ax.days>10*dL and 45 or ax.days>2*dL and 65 or ax.days>200 and 85 or 100)//100
end
local function bi(B)if B.kill then return d(-7088)..N(0,B.kill-a.st.day)end
if B.kind=='life'then return d(-7089)..eg(B.served)end
return d(-7090)..eg(B.left)..d(-1321)..eg(N(B.total,B.left+B.served))
end
local function iH(ax,b_,M)local q,b,b6=a.st,W(),dm()local bo,Y=E.town(),a.st.day
b.traits=b.traits or{}b.traits.record,b.traits.recDay,b.shame=true,Y,bo.id
if b.job then E.lose({'1kp','1kp'})end
local B={left=b_,total=b_,served=0,kind=M,kills=ax.kills,ch=ax.ch,nat=ax.nat,day=Y,act=1,resp=15,guard=50,dig=0,asked=-99,next=Y+8+a.rnd(4),kill=M=='death'and Y+90+a.rnd(60)or nil}if b_>7 then
local au=ui(ax.nat,bo,'prison')if au~=bo then
B.from,b.town,b.seen[au.id]=bo.id,au.id,true
aO({'1kq','1kq'},w.pair(au))end
if b.fame then for z,y in pairs(b.fame)do if y>0 then b.fame[z]=y*45//100 end end end
for C,g in ipairs(b.pp)do if g.rel then g.rel=N(5,g.rel*3//4)end end
if b.mayor then
if a.Mayor and a.Mayor.fall then a.Mayor.fall()end
b.mayor=nil
a.news({'1kr','1kr'},0)end
if b.home and b.home.rent then b.home=nil end
end
b6.terms=b6.terms+1
q.scenes={}b.jail=B
am.push('lawsaid',{s=M or b_})if b6.terms<=2 then am.push('jail',{k=b6.terms==2 and'back'or'first'})else B.next=Y+3 end
end
function eL.jail(M,b_)iH({nat=qo(),ch={aH:get(M)and M or'debt'}},b_)end
local function dO(B,k,bB,i)B.kind,B.kill=nil,nil
B.total,B.left=B.served+k,N(1,k)aO(bB,i)end
local function wa(B)if B.kind=='death'then return rA end
if B.kind=='life'then return eL.code(B.nat).board end
return B.total*(B.total>8*dL and 66 or 50)//100
end
local function yx(B)return V(B.guard-10+p(5)*4+dm().lore//6-dm().terms*8-(B.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
local function vY(B,fN)return V(14+eL.code(B.nat).indep*3+(fN and 22 or 0)+p(4)*4,5,80)end
local function v4(B)local b=W()return V(6+B.served*3//dL+pQ(b.town)//8+(B.guard-50)//5+(b.vet and 8 or 0)-(B.kills or 0)*8+(b.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
local function yw()local B,Y=W().jail,a.st.day
local dT=wa(B)-B.served
if dT>0 then return a.note(B.kind=='death'and d(-7094)or d(-7095)..eg(dT)..'.')end
if Y-B.asked<14 then return a.note(d(-7096))end
B.asked=Y
if a.rnd(100)<=yx(B)then
B.left,B.kind,B.kill=1,nil,nil
a.note(d(-7097))else a.note(d(-7098))end
end
local function BY(B,fN)local ck=eL.code(B.nat)a.pay('hero',{ui(B.nat,E.town(),'court').id,'biz'},fa(B.total,60,15,fN),'lawyer')B.app=1
if a.rnd(100)>vY(B,fN)then return aO({'1kx','1kx'})end
if B.kind=='death'and ck.life then
B.kind,B.kill='life',nil
aO({'1ky','1ky'})elseif B.kind then dO(B,ck.top*4//5,{'1kz','1kz'},eg(ck.top*4//5))
else
local v=N(1,B.left*(45+a.rnd(30))//100)dO(B,v,{'1k+','1k+'},eg(v))end
end
local function B5(B)B.beg=a.st.day
if a.rnd(100)>v4(B)then return a.note(d(-7103))end
if B.kind=='death'then
B.kind,B.kill='life',nil
aO({'1l0','1l0'})elseif B.kind=='life'then dO(B,15*dL,{'1l1','1l1'})
else dO(B,N(1,B.left//2),{'1l2','1l2'})end
end
local function sR()local b=W()local B=b.jail
fh('escape',{q=3,q2=6,plus=B.resp//10},function(bt)if bt>=50 then
local hb=B.kind and 25*dL or B.left
b.jail=nil
eL.open(b.town,'escape',200*Q,L(25*dL,hb)+40+L(dL,hb//4),10).kills=B.kills
aO({'1l3','1l3'})s.home('place')else
local aa=N(25,L(B.total,9000)//10)
B.dig,B.guard=20,N(0,B.guard-30)if not B.kind then B.left,B.total=B.left+aa,B.total+aa end
b.health=N(8,b.health-10)aO({'1l4','1l4'},eg(aa))s.back()end
end)end
local function re(ax)local q,b,b6=a.st,W(),dm()
local ck,n=eL.code(ax.nat),zs(ax)if a.rnd(100)<=x8(ax)then
return aO({'1l5','1l5'},lr(ax.ch))
end
local v,k=ax.days*ck.k//10*n//100*(75+a.rnd(50))//100,ax.kills or 0
if wk(ax,ck)and a.rnd(100)<=(ck.harsh==3 and 60 or 35)*n//100+(k>=2 and 20 or 0)then
iH(ax,rA,'death')return aO({'1l6','1l6'})
end
if ck.life and(v>ck.top or a.rnd(100)<=(k>=2 and 50 or k==1 and(ck.harsh==3 and 35 or ck.harsh==2 and 14 or 0)or 0)*n//100)then
iH(ax,rA,'life')return aO({'1l7','1l7'})end
v=L(v,ck.top)if not b6.prob and b6.terms==0 and not(b.traits and b.traits.record)and v<=90 and b.cash<ax.fine then
b6.prob=q.day+dL//2
return aO({'1l8','1l8'})elseif b.cash>=ax.fine and v<=21 or ax.lawyer and v<=120 and a.hash(q.seed,ax.town,q.day)%10<ck.indep then
local K=L(b.cash,v<=21 and ax.fine or ax.fine+v*4*Q)a.pay('hero',{ax.town,'gov'},K,'fine')return aO({'1l9','1l9'},a.money(K))end
iH(ax,N(1,v))aO({'1lA','1lA'},eg(v))
end
local function Dt(b6,j)local ax,Y=b6.cs[j],a.st.day
if qo()~=ax.nat then
if not ax.absent and Y>=ax.due+30 then
ax.absent,ax.days,ax.fine=Y,L(60000,ax.days*115//100+7),ax.fine//2*3
aO({'1lB','1lB'})
elseif ax.absent and not ax.kills and Y>ax.absent+V(ax.days,3*dL,15*dL)then
table.remove(b6.cs,j)aO({'1lC','1lC'})
end
return
end
if Y<ax.due then return end
if ax.days>60 and not ax.asked then
ax.asked=1
if am.push('lawday',{n=ax.nat})then return end
end
table.remove(b6.cs,j)re(ax)end
local vz={'resp',{'1lD','1lD'},'guard',{'1lE','1lE'},'days',{'1lF','1lF'}}
local function dM(an)local b,b6,F=W(),dm(),''local B=b.jail
for f,x in pairs(an)do
if f=='resp'or f=='guard'or f=='dig'then if B then B[f]=V(B[f]+x,0,100)end
elseif f=='days'then if B and not B.kind then B.left,B.total=N(1,B.left+x),N(1,B.total+x)end
elseif f=='cash'then a.pay('world','hero',x,'prison')elseif f=='lore'then b6.lore=L(100,b6.lore+x)end
end
a.Self.apply(an,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if b.health<8 then b.health=8 end
for j=1,5,2 do
local x=an[vz[j]]if x and B then F=F..G(vz[j+1])..(x>0 and'+'or'')..x..'.'end
end
return F
end
local function pz(a8)return setmetatable({},{__index=function(C,j)local u=a.st.scenes and a.st.scenes[1]return u and a8(u.a)[j]end})end
am.def('jail',{t=function(i)return G(mf:get(i.k).t)end,x=function(i)return G(mf:get(i.k).x)end,
o=pz(function(i)local F={}for j,D in ipairs(mf:get(i.k).o)do
F[j]={D[1],function()local l,c=D[2],D.test
if c and a.rnd(100)>c[1]+p(c[2])*c[3]+(c[4]and p(c[4])*c[5]or 0)then l=D[3]end
return G(l[2])..dM(l[1])end}end
return F
end)})am.def('lawday',{t={'1lG','1lG'},
x=function(i)local ax=eL.case(i.n)return(ag(d(-7121),
ax and lr(ax.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',W().sex==2 and'%2'or'%1'))end,o=pz(function(i)local b,ax=W(),eL.case(i.n)or{}local D={{{'1lI','1lI'},function()if ax.speech or ax.lawyer then return d(-7123)end
ax.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return ax.speech>0 and d(-7124)or d(-7125)
end},{{'1lM','1lM'},function()ax.plea='guilty'return d(-7127)
end}}local h8=ax.sum or 0
if h8>0 and b.cash*2>=h8 then
D[3]={function()return d(-7128)..a.money(L(b.cash,h8))end,function()a.pay('hero',{ax.town,'gov'},L(b.cash,h8),'fine')ax.plea,ax.grand,ax.sum='back',nil,0
return d(-7129)end}end
return D
end)})local function cl(i,fX)local n=i.s=='death'and d(-7130)
or i.s=='life'and d(-7131)or d(-7132)..eg(i.s)..d(-7133)
return fX and n..d(-7134)or n
end
am.def('lawsaid',{t={'1lV','1lV'},x=function()local B=W().jail;return ag(d(-7136),B and lr(B.ch)or'')end,
o={{{'1lX','1lX'},cl},{{'1lY','1lY'},function(i)return cl(i,true)end}}})local function xD()local b=W()if b.food<85 then b.food=85 end
if b.clean<50 then b.clean=50 end
if b.ill and b.ill.sev==2 then b.ill.sev,b.ill.len=1,b.ill.days+5 end
E.night('jail')end
local ez=a.Day.one
a.Day.one=function()if W().jail then xD()else ez()end end
local aF=T.can
T.can=function(i,j,h)if W().jail then return d(-7139),'other'end
return aF(i,j,h)end
local ab=s.home
s.home=function(ah,cv)local b=a.st and a.st.hero
if b and b.jail and not b.dead and(not ah or ah=='town'or ah=='place'or ah=='map'or ah=='deals')then ah='prison'end
ab(ah,cv)end
local function lN(k)local b=W()local function sp()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,30000)end
for C=1,L(k,14)do
if not b.jail or b.dead or am.waiting()>0 then k=0 break end
xD()k=k-1
end
s.busy,s.busyGo=nil,nil
if b.dead then a.forget();ab('dead')elseif k>0 and b.jail and am.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,sp)then s.busy,s.busyGo=d(-7140),sp
else a.save()end
s.redraw()end
sp()end
a.on('night',function()local q=a.st
local b,b6,Y=q.hero,q.law,q.day
if not b or b.dead or not b6 then return end
local B=b.jail
if not B then
for j=#b6.cs,1,-1 do if not b.jail then Dt(b6,j)end end
return
end
if B.kill then
local u=q.scenes and q.scenes[1]
if Y>=B.kill-1 and not B.eve then B.eve=1;am.push('jail',{k='eve'})end
if Y>=B.kill and not(u and u.a.k=='eve')then
B.kill=nil
if a.rnd(100)>8 then b.health,b.hurt=0,{verdict=1000}return end
B.kind='life'aO({'1lb','1lb'})
end
end
if B.served%84==0 and B.served>0 and B.kind~='death'and a.rnd(28)==1 then
if B.kind=='life'then dO(B,20*dL,{'1lc','1lc'})elseif(B.kills or 0)>0 then dO(B,N(1,B.left*4//5),{'1ld','1ld'})
else dO(B,B.left<dL and 1 or B.left*3//5,{'1le','1le'})end
end
B.served=B.served+1
if not B.kind then B.left=B.left-1 end
local i,k,c=B.act,B.served,E.town()
if i==1 then E.fx({mood=3});if k%3==0 then B.guard=L(100,B.guard+1)end
elseif i==2 then
if c.gov>=Q then a.pay({c.id,'gov'},'hero',Q,'prison')end
B.guard=L(100,B.guard+1)if k%4==0 then b.skill=L(100,b.skill+1)end
elseif i==3 then E.fx({mood=2});if k%3==0 then b6.lore=L(100,b6.lore+1)end
elseif i==4 then E.fx({mood=1,health=1})elseif i==5 then B.resp=L(100,B.resp+1);if k%2==0 then B.guard=N(0,B.guard-1)end
else
B.dig=L(100,B.dig+5+p(1))if a.rnd(100)<=(B.guard<35 and 5 or 3)then
local aa=N(20,L(B.total,9000)//10)if not B.kind then B.left,B.total=B.left+aa,B.total+aa end
B.dig,B.guard,B.act=0,N(0,B.guard-25),1
aO({'1lf','1lf'},eg(aa))end
end
if B.resp<12 and a.rnd(12)==1 then
b.health=N(8,b.health-6)E.fx({mood=-6})a.news({'1lg','1lg'},0)
end
if not B.kind and B.left<=0 then
b.jail=nil
if B.from then
a.pay(c.gov>=8*Q and{c.id,'gov'}or'world','hero',8*Q,'prison')aO({'1lh','1lh'},w.pair(c),a.money(8*Q))
else aO({'1li','1li'})end
elseif Y>=B.next and(B.kind or B.left>2)and am.waiting()==0 then
local k8,hb=B.told or 0,{}if k8==(1<<mf.n)-1 then k8=0 end
for j=1,mf.n do if k8>>(j-1)&1==0 then hb[#hb+1]=j end end
local j=hb[a.rnd(#hb)]if am.push('jail',{k=j})then B.told,B.next=k8|1<<(j-1),Y+7+a.rnd(6)+L(B.total,9000)//60 end
end
end)local function bP(e,n)e[#e+1]={'img',30,function(C,h,m)s.bold(h,m+4,n,20)end}end
local function hR(e,ax,bo)local q,b=a.st,W()
local ec,eH,av=Fd(ax)local v=ax.due-q.day
local function aa(x)e[#e+1]=x end
aa({'gap',8})aa({'note',d(-7149)..lr(ax.ch)..' · '..J.natName(ax.nat)})aa({'r',d(-7150),(ec>=eH and eg(eH)or eg(ec)..' — '..eg(eH))..(eH<=30 and d(-7151)..a.money(ax.fine)or'')})
aa({'r',d(-58),w.name(q.towns[ax.court])})aa({'t',(av=='death'and d(-7152)or av=='life'and d(-7153)or d(-7154))..' · '
..(ax.absent and d(-7155)or not bo and d(-7156)or v>0 and d(-7157)..v..d(-1304)or d(-7158))})
if not ax.lawyer then
for fN=1,2 do
local k=fa(ax.days,35,25,fN==2)aa({'b',fN==2 and d(-7159)or d(-7160),function()a.pay('hero',{ax.court,'biz'},k,'lawyer')ax.lawyer=fN
end,a.money(k),b.cash<k and d(-7161)..a.money(k)..'.'or nil})
end
else aa({'t',ax.lawyer==2 and d(-7162)or d(-7163)})end
if not ax.speech then
aa({'b',d(-7164),function()
q.min,b.energy=q.min+120,b.energy-10
fh('plead',{id='own_case',lv=ax.days>1500 and 3 or ax.days>120 and 2 or 1,q=5,q2=4,plus=dm().lore//10},function(bt)ax.speech=bt>=85 and 26 or bt>=60 and 16 or bt>=35 and 6 or-6
a.note(ax.speech<0 and d(-7165)or d(-7166))
end)end,nil,b.energy<20 and d(-7167)or q.min+120>a.DAY and d(-466)or nil})end
aa({'s',d(-7168)..aX(x8(ax))..(ax.lawyer and d(-7169)or'')..((ax.speech or 0)>0 and d(-7170)or'')
..(pQ(ax.town)>=10 and d(-7171)or'')..(dm().lore>=50 and d(-7172)or'')..(dm().terms>0 and d(-7173)or'')})end
as.law=function()local q,b,b6=a.st,W(),dm()
local a9=qo()local ck=eL.code(a9)local e={{'h',d(-7174)},{'s',J.natName(a9)..' · '..eL.risk()},{'t',(ck.bet==0 and d(-7175)or ck.bet==1 and d(-7176)or d(-7177))
..(ck.debt and d(-7178)or d(-7179))..(ck.indep>=7 and d(-7180)or d(-7181))},
{'b',d(-7182),s.link('lawcode')}}if b.jail then e[#e+1]={'b',d(-7040),function()s.home('prison')end}end
if(b6.prob or 0)>q.day then e[#e+1]={'s',d(-7183)..b6.prob-q.day}end
for C,ax in ipairs(b6.cs)do hR(e,ax,ax.nat==a9)end
if as.street and not b.jail then e[#e+1]={'gap',8};e[#e+1]={'b',d(-7184),s.link('street')}end
return e
end
as.lawcode=function()local a9,c=qo(),E.town()local ck,bL=eL.code(a9),w.wage(c,420)*48
local ca={{{'1mH','1mH'},12},{{'1fA','1fA'},270},{{'1f6','1f6'},500},{{'1f3','1f3'},6*dL},{{'1f1','1f1'},15*dL},{{'1mI','1mI'},2*dL},{{'1mJ','1mJ'},300},{{'1fD','1fD'},2*dL},
{d(-7188)..a.money(bL),ut(c,bL)},{d(-7188)..a.money(bL*100),ut(c,bL*100)}}return{{'h',d(-7189)},{'s',J.natName(a9)},{'t',(ck.harsh==1 and d(-7190)or ck.harsh==2 and d(-7191)or d(-7192))
..(ck.death and d(-7193)..(ck.harsh==1 and d(-7194)or'')..d(-7195)..(ck.harsh==3 and d(-7196)or'. ')or d(-7197))
..(ck.life and d(-7198)or d(-7199))..d(-7200)..eg(ck.top)..'.'},{'img',#ca*30+4,function(t,h,m,r)for j,l in ipairs(ca)do
local bf=m+j*30-26
s.text(h,bf,G(l[1]),18)s.bold(h+280,bf,'~ '..eg(L(ck.top,N(1,l[2]*ck.k//10))),18)t:line(h,bf+25,h+r,bf+25)end
end},{'s',d(-7201)}}
end
as.plea=function()local b,Y=W(),a.st.day
local B=b.jail
if not B then return{{'h',d(-7202)}}end
local cG=not B.kind and Y-B.day>28
local e={{'h',d(-7203)},{'s',bi(B)},{'t',d(-7204)..lr(B.ch)..'. '..(B.kind=='death'and d(-7205)or B.kind=='life'and d(-7206)or eg(B.total)..'.')}}
bP(e,d(-7207))e[#e+1]={'s',B.app and d(-7208)or cG and d(-7209)
or d(-7210)}if not B.app and not cG then
for fN=1,2 do
local k=fa(B.total,60,15,fN==2)
e[#e+1]={'b',(fN==2 and d(-7211)or d(-7212))..aX(vY(B,fN==2)),function()BY(B,fN==2)end,a.money(k),b.cash<k and d(-7161)..a.money(k)..'.'or nil}end
end
bP(e,d(-7213))local dT=B.beg and 168-(Y-B.beg)or 0
e[#e+1]={'s',d(-7214)}
e[#e+1]={'b',d(-7215)..aX(v4(B)),function()B5(B)end,nil,dT>0 and d(-7216)..dT..'.'or nil}
bP(e,d(-7217))dT=wa(B)-B.served
e[#e+1]={'s',B.kind=='death'and d(-7094)or dT>0 and d(-7218)..eg(dT)..'.'
or d(-7219)}if dT<=0 then e[#e+1]={'b',d(-7220)..aX(yx(B)),yw}end
return e
end
as.breakout=function()return{{'h',d(-7221)},
{'t',d(-7222)},{'b',d(-7223),sR,nil,not W().jail and''or nil}}
end
as.prison=function()local b=W()local B=b.jail
if not B then return{{'h',d(-7202)},{'b',d(-7224),function()s.home('place')end}}end
local kA,k6=mf:get('acts'),dm().terms
return{{'h',d(-7225)..w.name(E.town())},{'s',bi(B)..(k6>1 and d(-7226)..k6 or'')},
{'bar',d(-457),b.health},{'bar',d(-7227),100-b.mood},{'bar',d(-7228),B.resp},{'bar',d(-7229),B.guard},{'img',28+#kA*46,function(C,h,m,r)s.bold(h,m+2,d(-7230),19)
for j,i in ipairs(kA)do
local bf,bv=m+28+(j-1)*46,B.act==j
s.round(h,bf,r,42)if bv then s.round(h+3,bf+3,r-6,36,6);s.fill(h+10,bf+9,8,8)end
s.bold(h+(bv and 26 or 12),bf+2,G(i[1])..(j==6 and B.dig>0 and' · '..B.dig..'%'or''),18)s.text(h+12,bf+22,cn(G(i[2])),15)
s.hit(h,bf,r,42,function()B.act=j end)end
end},{'g',{d(-7231),function()lN(28)end},{(B.kind or B.left>=dL)and d(-7232)or d(-7233),function()lN(L(dL,B.kind and dL or B.left))end},B.dig>=100 and{d(-7234),s.link('breakout')}or{d(-7235),yw},{d(-7236),s.link('plea')}}}
end
s.dealsMore[#s.dealsMore+1]={{'1m6','1m6'},'law'}s.spotMore[#s.spotMore+1]=function(e,c,j)local f=w.at(c,j)if not f or f.id~='court'and f.id~='police'or not w.isOpen(c,j)then return end
local q,b=a.st,W()e[#e+1]={'b',d(-7174),s.link('law')}
if f.id~='court'then return end
e[#e+1]={'s',d(-7237)}e[#e+1]={'b',d(-7238),function()
local k=a.rnd(rv.n)local o=rv:get(k)q.min,b.energy,b.did.jury=q.min+180,N(0,b.energy-8),q.day//7
fh('judge',{id='jury',lv=1,n=k,q=4,q2=5},function(bt)local K=L(c.gov,8*Q*N(bt,25)//100)a.pay({c.id,'gov'},'hero',K,'jury')
a.note(G(o[1])..': '..cn(G(o[5]))..' '..(bt>=50 and d(-7239)or d(-7240))..' +'..a.money(K))
end)end,'3'..d(-7241),b.jail and d(-7139)or b.traits and b.traits.record and d(-7242)or b.did.jury==q.day//7 and d(-7243)or q.min+180>a.DAY and d(-466)or nil}
end
end

end}
