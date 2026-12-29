local zOo={}
do
local Ao,Cv,De,Di,E,FO,G,HG,H_,M,N,S,V,X,Z,a,aA,aB,aC,aJ,aM,aS,aa,ac,ag,ah,aj,ak,at,b3,b6,bE,bh,bi,bl,cI,cU,ck,cl,ctx,d,dM,dT,eX,eg,ek,g2,gU,gb,hL,is,jZ,jj,kF,l9,mm,n1,pE,q,q0,qC,qD,s,sK,se,tt,u0,y=Sim.coldEnv[6949]()
zOo[1]=function(K)local c,j=is(K)local x=q().f[K]return G(y.at(c,j).name)..(x and x.b and' · '..G(ak:get(49)[x.b][1])or'')end
zOo[2]=function(L,z)for k,h in ipairs(L)do if h.id==z then return h,k end end end
zOo[3]=function(c)if S().town~=c.id then a.note(d(-944))else return true end end
zOo[4]=function(dt,av,nl,a0,i,e)return function()s.ask(dt,av,nl,cU(a0,i,e))end end
zOo[5]=function()return a.year()*12+a.month()end
zOo[6]=function(c,g,D)return(bi(c.id*13+g*7,gU(),861)%4+D*(c.id%2==0 and 1 or 3))%4 end
zOo[7]=function(x)return(x.m==3 and 5 or x.m+1)+select(2,x.rm:gsub('o',''))end
zOo[8]=function(x)return x.bl==1 and 50 or x.bl==2 and 26 or 12 end
zOo[9]=function(c,j,x,g)local b,w,n=S(),100,x.rv
local function h(k)w=w*k//100 end
if x.m==0 and(b.town~=c.id or b.jail or b.army)then w=40 end
h(100-M(12,N(0,y.count(c,g.id)-1)*2)+(x.family and 5 or 0))h(x.m==2 and 108 or x.m==3 and 122 or 100)if(x.inspected or 0)>a.st.day then h(108)end
h(100+(x.lv-1)*35)if g.cat=='prod'and x.lv>gb(x)then h(62)end
local ad=(x.g-1)*15
for o in x.rm:gmatch('.')do ad=ad+(jj[o]or o:find('%u')and 6 or 0)end
h(100+ad)h(x.pm==1 and 92 or x.pm==3 and 110 or 100)h(60+y.condOf(c.plots[j])*4)if n then if n.m=='gone'then h(106)else h(60+n.sh*4//5);h(n.m=='war'and 88 or n.m=='pact'and 110 or 100)end end
if jZ[g.id]then
local c3=sK(c,x.k,x.o)h((c3==0 and 60 or c3==1 and 90 or c3==2 and 115 or 140)-M(5,x.sm or 0)*7)end
if jZ[g.id]or x.tn then h(70+x.r*3//5)end
if x.bl then h(x.bl==1 and 80 or x.bl==3 and 125 or 100);h(70+x.tr*3//5)end
if x.tn then h(x.tn==2 and 110 or x.tn==1 and 97 or 100)end
if x.b then
h(y.count(c,tt[x.b])>0 and 106 or 94)end
if x.bo then h(120)end
if x.dl then h(130)end
if x.id then w=0 end
local z2=bi(a.st.seed,g2()//7,c.id*1000+j,77)%100
h(z2<15 and 75 or z2>=85 and 120 or 100)return X(w,0,300)end
zOo[10]=function(c,j)
local m=kF(c,j)local l=a.st.biz
local x=m>0 and l and l.f[c.id*1000+j]local g=x and cl(c,j)return g and m*aC.pct(c,j,x,g)//100 or m
end
zOo[11]=function(c,j)return N(100,kF(c,j)*4)end
zOo[12]=function(c,j,bU)return N(5,kF(c,j)*bU//20)end
zOo[13]=function(i)return i.fr or i.p and bE(i.b or 0,i.p)end
zOo[14]=function(l,i,O)local p=aA(i)l=a.Story.sums(l:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(l:gsub('{(%a)}',function(o)if o=='n'then return p and aa.name(p)or''end
if o=='m'then return at(i.v or 0)end
if o=='b'then return i.b and b3(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return at(o=='s'and O or o=='c'and i.c or 0)end))end
zOo[15]=function(i)local o={}if i.b then
local c,j,g,x=Z(i.b)o.t,o.i,o.f=c,j,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=ek(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
zOo[16]=function(Y,i,o)return Y=='a'and(i.v or 0)or Y=='c'and o.i and y.price(o.t,o.i)or o.i and aM(o.t,o.i)or 100
end
zOo[17]=function(h,o)local p,n=E.q(h[1]),o.r
local k=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and n then k=k-5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0)end
return X(k,8,92)end
zOo[18]=function(bn,o)local n,x,k=o.r,o.f,a.rnd(100)if type(bn)=='number'then return o.i and y.condOf(o.t.plots[o.i])>=bn end
if bn=='sh'then return k<=X((n and n.sh or 50)+E.q(4)*3+5,10,90)end
if bn=='t1'then return n and n.t==1 or k<=eX({5,10},o)end
if bn=='back'then return not n or n.t~=2 or a.rnd(3)==1 end
if bn=='paper'then return n1('tn')~=nil end
return k<=X(33+(x and x.r or 50)//2+E.q(4)*3,10,90)
end
zOo[19]=function(o,k,F)local x,c=o.f,o.t
local zN=k-x.dp*Cv(x)//100
if zN>0 and not eg(zN,{c.id,'folk'},true)then
eg(S().cash,{c.id,'folk'})bh(c.id,-35)c.plots[o.i]=c.plots[o.i]&~(3<<16)
y.touch(c)q().f[c.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
x.dp,x.tr=N(0,x.dp-k),M(95,x.tr+14)F[#F+1]=ck(G(ak:get(63)[1]),{},k)end
zOo[20]=function(rD)for B,f in ipairs(S().pp)do if rD and f.n==rD.n and f.s==rD.s and f.f==rD.f then return f end end
end
zOo[21]=function(h,i,o,F,pk)local b,x,n,p,_=S(),o.f,o.r,o.q,g2()local bA,l={o.t.id,'biz'},q()local k=h.pay or h.get
if k then
k=k*q0(h.of,i,o)//100
if h.pay then k=eg(k,bA,not pk);if not k then return end else k=b6(bA,k)end
o.sum=k
end
k=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*y.price(o.t,o.i)//100
if k then
local t={o.t.id,h.capa and'gov'or'folk'}if k<0 then k=eg(-k,t,not pk);if not k then return end else k=b6(h.capa and t or bA,k)end
o.sum=k
end
if h.cash then if h.cash>0 then b6(bA,h.cash*40)elseif not eg(-h.cash*40,bA,not pk)then return end end
if h.buy or h.addm then
k=(i.v or 0)*(h.buy or 100)//100
if h.buy and#l.sk>=4 then a.note(d(-6718));return end
if not eg(k,bA,true)then return end
if h.buy then
l.sk[#l.sk+1]={id=l.id,fr=i.fr,x=i.x,p=k,v=k,pc=h.buy==100 and 50 or 25,q=X((i.q or 50)+(h.qa or 0),5,95),t=_+168,dv=0,d=_,town=o.t.id}l.id=l.id+1
elseif p then p.p,p.v,p.q=p.p+k,p.v+k*19//20,M(80,p.q+5)end
end
if h.sellq and p then o.sum=b6(bA,(i.v or 0)*h.sellq//100);table.remove(l.sk,select(2,ek(l.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=X(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then l.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=eX({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=_+1}end
local f=FO(i.fr)if f and(h.rel or h.buy)then f.rel=X(f.rel+(h.rel or 10),0,100)end
if n then
n.sh=X(n.sh+(h.sh or 0),5,95)n.s=X(h.stto or n.s+(h.st or 0),5,95)n.k=(n.k or 0)+(h.k or 0)if h.mode then n.m,n.u,n.mine=h.mode,_+h.w*7,h.mine end
if h.bonus then n.b,n.bw=h.bonus[1],h.bonus[2]end
if h.owe then n.owe,n.due=(o.sum or 0)*6//5,_+180 end
if h.back then o.sum=b6(bA,n.owe or 0)end
if h.back~=nil then n.owe,n.due=nil,nil end
if h.gone then n.m,n.u,n.sh,n.owe='gone',_+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=N(x.m,h.mgr),n and n.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=X(x.r+(h.nm or 0),3,100)if x.tr then x.tr=X(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then f=o.t.plots[o.i];o.t.plots[o.i]=y.setCond(f,X(y.condOf(f)+h.cond,1,10));y.touch(o.t)end
if h.btr then local e=n1('bl');if e then e.tr=X(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,De[i.k]or'illegal',N(400,q0(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=b6(bA,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);y.touch(o.t)l.f[i.b]=nil
end
if h.yes then F[#F+1]=ck(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=ck(G(h.s),i,o.sum)end
if h.run and x then se(o,(i.v or 0)*h.run//100,F)end
if h.suit then aS(33,{b=i.b,p=a.rnd(900),v=q0(nil,i,o)*3},true)end
local W
if h.try then W=a.rnd(100)<=eX(h.try,o)elseif h.pc then W=a.rnd(100)<=h.pc elseif h.on then W=bl(h.on,o)end
local m=W~=nil and(W and h.ok or h.bad)return not m or dM(m,i,o,F,true)
end
zOo[22]=function(i,k)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-6719)end
local F={}return dM(ak:get(i.k).o[k][2],i,o,F)and table.concat(F,' ')
end
zOo[23]=function(h)return type(h)~='table'or not h.law and u0(h.ok)and u0(h.bad)end
zOo[24]=function(i,k)local D=ak:get(i.k).o[k]if D[2].pay then i.c=D[2].pay*q0(D[2].of,i,ctx(i))//100 end
local l=ck(G(D[1]),i)if not u0(D[2])and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end
zOo[25]=function(B,k)
local u=a.st.scenes and a.st.scenes[1]return u and u.id=='bz'and ak:get(u.a.k).o[k]and mm[k]or nil
end
zOo[26]=function(g,i,I9)local l=q()local aw=g>11 and g<22
if not I9 and(g2()<l.nx or aj.waiting()>0 or aw and not a.fresh('bz'..g,4))then return end
i.k=g
if aj.push('bz',i)then
if aw then a.fresh('bz'..g,0,true)end
l.nx=g2()+21;return true
end
end
zOo[27]=function(n)return n.s>=75 and d(-6722)or n.s>=50 and d(-6723)or n.s>=28 and d(-6724)or d(-6725)end
zOo[28]=function(x,n,c,j)local i=44+(54-n.s)*3//5+(y.condOf(c.plots[j])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(n.bw and n.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if n.m=='war'then i=i+(n.mine and 20 or-14)end
return X(i,5,95)end
zOo[29]=function(n)local L={}if n.owe and g2()>=n.due then return 10 end
if n.s<=12 then return 9 end
if n.m~='war'then L[1]=2;if n.t==4 then L[2]=2 end end
L[#L+1]=3;L[#L+1]=5
if(n.k or 0)<2 and n.t~=1 then L[#L+1]=6 end
if not n.m and n.t~=4 then L[#L+1]=4 end
if n.s>=60 and n.sh<45 then L[#L+1]=7 end
if a.rnd(4)==1 then L[#L+1]=8 end
for k=#L,1,-1 do if L[k]==n.last then table.remove(L,k)end end
return L[a.rnd(#L)]end
zOo[30]=function(k,K,n)local l,p=ak:get(62)[k],bE(K,n.p)local function e1(w)return(w:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({e1(l[1]),e1(l[2])},0,y.pair((is(K))),aa.pairs(p))end
zOo[31]=function(K,x,c,j)local n,_=x.rv,g2()if not n or n.m=='gone'and _>=n.u then
if x.ag<8 then return end
local dY=n and(n.old or 0)+1 or 0
n={p=500+dY*7+a.rnd(400),t=a.rnd(4),s=X(26+a.rnd(30)+dY*8,20,85),sh=50,l=_,d=-99,old=dY}
x.rv=n
return aS(1,{b=K,p=n.p},true)end
if n.m=='gone'then return end
if n.bw then n.bw=n.bw>1 and n.bw-1 or nil end
n.sh=X(n.sh+X((HG(x,n,c,j)-n.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then n.s=X(n.s+(50-n.sh)//40+(n.m=='war'and-2 or 0)+(n.s<45 and 1 or n.s>78 and-1 or 0),5,95)end
local k
if n.m=='war'and _>=n.u then k=1 end
if n.m=='pact'then
if a.rnd(1000)<=11 then
k,n.sh=2,X(n.sh-4,5,95)if a.Law then a.Law.open(c.id,'illegal',aM(c,j)*9//10,nil,3)end
elseif n.t==2 and a.rnd(100)<=2 then k,n.sh=3,X(n.sh-12,5,95)elseif _>=n.u then k=4 end
end
if k then n.m,n.mine=nil,nil;aJ(k,K,n)end
if _-(n.l or 0)>(n.s<=12 and 14 or 84)and a.rnd(5)==1 then
local g=l9(n)if g and aS(g,{b=K,p=n.p,v=g==7 and y.price(c,j)*(80+n.s//2)//100 or n.owe})then n.l,n.last=_,g end
end
end
zOo[32]=function(K,x,c,j,g)
local b,_,l=S(),g2(),q()x.ag=x.ag+1
x.w=y.yield(c,j)for B,k in ipairs{'bo','dl','id'}do if x[k]then x[k]=x[k]>1 and x[k]-1 or nil end end
if y.stageOf(c.plots[j])~=0 then return end
if x.m>0 then
local k=Ao(c,j,x.m)if b.cash>=k then aB('hero',{c.id,'folk'},k,'wages')
else x.m,x.mp=0,nil;a.news({'1f6','1f6'},0,y.pair(c))end
end
if jZ[g.id]then
local c3=sK(c,x.k,x.o)x.sm=x.was==x.o and M(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=X(x.r+(c3==0 and-2 or c3-1),5,(b.town==c.id or x.m>0)and 100 or N(45,x.r-2))if b.town==c.id and a.rnd(4)==1 then aS(15+a.rnd(7),{b=K})end
end
local b0,sf=y.price(c,j)if x.bl then
local as=M(b0*(60+x.tr*85//100)//100,N(0,c.folk)*2)x.dp=N(0,x.dp+(as-x.dp)*(as>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=X(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>b0//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aS(23,{b=K,v=x.dp*(30+a.rnd(30))//100},true)end
sf=23
end
if x.tn then
local as=(y.pop(c)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=N(50,x.cc+(as-x.cc)//12)local ic=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(ic>x.r and 1 or ic<x.r and-1 or 0)end
if x.ag%8==0 then bh(c.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aS(33,{b=K,p=a.rnd(900),v=aM(c,j)*3})end
sf=33
end
if g.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aS(12+a.rnd(3),{b=K})end
if g.id~='bank'and g.id~='paper'then H_(K,x,c,j)end
if sf and _-(l.mg or-99)>=70 and a.rnd(5)==1 and aS(sf+a.rnd(3),{b=K,p=a.rnd(900),v=b0*12//100})then l.mg=_ end
end
zOo[33]=function(c,Q)local g=ag.list[Q]local dC,ap=y.land(c),y.cost(c,g)if dT(ap+dC)then return end
local j=y.build(c,Q,false,2)if not j then return a.note(d(-838))end
aB('hero',{c.id,'gov'},dC,'land');aB('hero',{c.id,'biz'},ap,'build')ac(c.id*1000+j)a.Legacy.site(c,j,g)a.note(ah(d(-6729),
G(ak:get(50)[ap<30000 and 1 or ap<150000 and 2 or 3][bi(c.id,j,86)%5+1]),ag.weeks(g)))end
zOo[34]=function(K,bV)
local c,j,g,x=Z(K)if not x or not pE(c)then return end
local d6=type(bV)=='number'and ak:get(48)[bV]if not eg(d6 and a.px(ag.cost(g))*d6[4]//100 or a.px(ag.cost(g))*(bV=='lv'and 30 or 15)//100*x[bV],{c.id,'biz'},true)then return end
if d6 then x.rm=x.rm..d6[1]else x[bV]=x[bV]+1 end
local f=c.plots[j];c.plots[j]=y.setCond(f,M(10,y.condOf(f)+1));y.touch(c)a.note(d(-6733))return true
end
zOo[35]=function(o)local k=qC[o];local d6=k and ak:get(48)[k];return d6 and(Di[d6[1]]or's')end
zOo[36]=function(o)local k=qC[o];local d6=k and ak:get(48)[k];return d6 and{G(d6[2]),d6[3]and a.cap(G(d6[3]))..'.'or d(-6734)}end
zOo[37]=function(o,g)local k=qC[o];local d6=k and ak:get(48)[k];return d6 and a.px(ag.cost(g))*d6[4]//100 or 0 end
zOo[38]=function(c,j)local K=aC.of(c,j)if not K then return''end
local x,F=q().f[K],{}for o in x.rm:gmatch('.')do for k,d6 in ipairs(ak:get(48))do if d6[1]==o then F[#F+1]=qD:sub(k,k);break end end end
return string.rep(cl(c,j).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
zOo[39]=function(c,j)local K=aC.of(c,j)if not K then return end
local B,B,g,x=Z(K)local gL,ap,F=g.cat=='prod',a.px(ag.cost(g)),{}if x.lv<(gL and 3 or 4)then F[1]={gL and'Y'or'A',gL and d(-6735)or d(-6736),at(ap*3//10*x.lv),function()return hL(K,'lv')end}end
for k,d6 in ipairs(ak:get(48))do
local cL=select(2,x.rm:gsub(d6[1],''))if(d6[5]==3 or d6[5]==(gL and 1 or 2))and y.pop(c)>=(d6[7]or 0)and a.year()>=(d6[8]or 0)and cL<d6[6]and#x.rm<2+g.jobs//10 then
F[#F+1]={qD:sub(k,k),G(d6[2]),at(ap*d6[4]//100),function()return hL(K,k)end}
end
end
return F
end
zOo[40]=function(K,bn)local c,j,g=Z(K)if not g or not pE(c)then return end
local f=c.plots[j]if not bn and(y.condOf(f)<2 and not a.note(d(-6737))or not eg(a.px(ag.cost(g))//20,{c.id,'biz'},true))then return end
c.plots[j]=f&~(255<<8|3<<6)|(bn and 2<<6 or 0)y.touch(c)a.note(bn and d(-6738)or d(-6739))end
zOo[41]=function(K)local c,B,g,x=Z(K)local b=S()if not x or not pE(c)or cI(120)then return end
if x.sd==g2()or b.energy<20 then return a.note(d(-6740))end
a.st.min=a.st.min+120
x.sd=g2();b.energy=b.energy-12;x.r=M(100,x.r+3)local e=1
for D=2,4 do if sK(c,x.k,D)>sK(c,x.k,e)then e=D end end
x.hm,x.ho=gU(),e
a.note(d(-6741)..a.lower(G(ak:get(jZ[g.id])[e]))..'.')end
zOo[42]=function(K,k,nQ)local c,j,B,x=Z(K)local sq=K
if nQ then sq=select(2,n1('rv'))end
local n=sq and q().f[sq].rv
if not x or cI(nQ and 120 or 90)or not nQ and(not n or not pE(c))then return end
local h,F=ak:get(nQ and 37 or 11)[k],{}if not dM(h[2],{b=K,rb=sq,p=n and n.p},{t=c,i=j,f=x,r=n},F)then return end
a.st.min=a.st.min+(nQ and 120 or 90)if nQ then x.cd=g2()else n.d=g2()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
zOo[43]=function(K,k)local c,j,B,x=Z(K)local n=x and x.rv
if not n or not pE(c)or dT(k)or cI(60)then return end
a.st.min=a.st.min+60
n.d=g2()local p,i,cd=k*100//N(1,aM(c,j)*(25+n.s)//10*(n.t==2 and 125 or n.t==3 and 95 or n.t==4 and 120 or 100)//100*N(70,100-6*(n.k or 0))//100),{b=K,p=n.p},ak:get(12)if p>=100 then
aB('hero',{c.id,'biz'},k,'biz')n.m,n.u,n.sh,n.owe='gone',g2()+(130+a.rnd(80))*7,80,nil
bh(c.id,4)return a.note(ck(G(cd[2]),i))end
if p<40 then n.k=(n.k or 0)-1 end
a.note(ck(G(n.t==4 and cd[1]or p>=75 and cd[3]or p>=40 and cd[4]or cd[5]),i))end
zOo[44]=function(P,z)local h,k=ek(P,z)if not h then return end
a.note(d(-6742)..at(b6({h.town,'biz'},h.v*85//100))..'.')
table.remove(P,k)end
zOo[45]=function(K)local c,j=is(K)local W,an=V.run(V.by.sell,nil,j)if not W then return a.note(an)end
q().f[K]=nil
s.back()end
zOo[46]=function(e,P,x,K,ad)local t={'g'}for k,f in ipairs(P)do local w=k+(ad or 0);t[k+1]={G(f),function()x[K]=w end,x[K]==w}end
e[#e+1]=t
end
zOo[47]=function()return{{'h',d(-6743)},{'t',d(-6744)}}end
end
do
local BZ,DL,E,J,M,N,R,S,U,X,a,aL,ac,ag,aj,bh,bv,bw,cB,d,dB,e6,fR,fm,gI,hQ,iJ,jE,jL,jr,kB,li,nB,ny,oN,s,sv,u3,uA,uu,vB,x7,y=Sim.coldEnv[6950]()
zOo[48]=function(c,k,aR)a.pay(c.biz>=k and{c.id,'biz'}or'world','hero',k,aR or'gift')end
zOo[49]=function(c,k,aR,aA)k=M(k,N(0,S().cash));a.pay('hero',{c.id,aA or'folk'},k,aR or'gift');return k end
zOo[50]=function(f)return f>=80 and d(-5848)or f>=60 and d(-5849)or f>=40 and d(-306)or f>=20 and d(-7182)or d(-7183)end
zOo[51]=function(z,eK,bR)
if a.Games and a.Games[z]then return a.Games[z](eK,bR)end
bR(X(35+E.q(eK and eK.q or 5)*10+a.rnd(30),0,100))end
zOo[52]=function(Q,z,O,bO)if a.Law and a.Law.crime then return a.Law.crime(Q,z,O)end
local k=hQ(a.st.towns[z],O,'fine','gov')
E.fx({mood=-20})a.news({'1V7','1V7'},0,bO,a.money(k))end
zOo[53]=function(aF,fA)a.st.min=a.st.min+aF;if fA then S().energy=S().energy-fA end end
zOo[54]=function(c)local n=ac(c.id);n.e=(n.e or 0)+1;n.kv,n.no=nil,nil end
zOo[55]=function(c)return a.hash(a.st.seed,J.natOf(c),971)%10+1 end
zOo[56]=function(z)return a.T(nB[z][1])end
zOo[57]=function(c,z,ap)
local lp=nB[z]if not lp or c.projects and c.projects[z]then return d(-7188)end
local iG=U.scales(c)if lp.build and not(z=='gift'and y.has(c,'heal1'))then
local Z
for j,f in ipairs(c.plots)do
if f==0 or y.ownerOf(f)~=2 and y.stageOf(f)==2 and y.condOf(f)==0 then Z=j;break end
end
if not Z or not y.build(c,ag.by[lp.build],true,z=='coop'and 0 or 1,Z)then
return d(-7189)end
c.plots[Z]=y.setCond(c.plots[Z],10)if a.TownArt then a.TownArt.forget()end
end
c.projects=c.projects or{}c.projects[z]=true
y.touch(c)a.Legacy.project(c,z,iG,ap)a.news({'1mM','1mM'},0,y.pair(c),lp[1])end
zOo[58]=function(c,K)local k=0
for z in pairs(c.projects)do
local lp=nB[z]if lp then k=k+(lp[K]or 0)end
end
local cj=(c.projects.untilDay or 0)-a.st.day
if cj>0 then k=k-(K=='econ'and 40 or 3)*cj//(5*336)end
return k
end
zOo[59]=function(c)local cn,i8=cB(c),jL(c).safe
if cn>=8 or i8>=9 or S().mayor==c.id then return false end
local n=a.st.civ and a.st.civ.t[c.id]return a.hash(a.st.seed,c.id*61+(n and n.e or 0),972)%60+(8-cn)*5+(8-i8)*3>=44
end
zOo[60]=function(w)local Y,o=jE(),fm();if Y then Y.susp=X(Y.susp+w,0,100)else o.dirt=X(o.dirt+w,0,100)end end
zOo[61]=function(z)for B,t in ipairs(fm().gw)do if t.c==z and not t.e then return t end end end
zOo[62]=function()local o=fm()local hk=o.hunt
if not hk then return 0 end
o.hunt=nil
return hQ(a.st.towns[hk[4]],hk[2],'seized','gov')end
zOo[63]=function(i)local p=fm().hits[i.c];if p then p.left=N(1,p.left-6)end end
zOo[64]=function(i,c)local k=M((6+a.rnd(24))*R,N(0,c.folk))a.pay({c.id,'folk'},'hero',k,'loot')if a.rnd(4)==1 then iJ('loot',c.id,60*R,{'1mY','1mY'});return a.F(d(-7203),a.money(k))end
return a.F(d(-7204),a.money(k))end
zOo[65]=function(i,c)if BZ(c)and a.rnd(2)==1 then
oN(c);bh(c.id,4)return d(-7205)
end
end
zOo[66]=function(i)local o=fm()local hk=o.hunt
if not hk then return end
local k=M(N(0,S().cash),hk[2]//5)
a.pay('hero','world',k,'bribe')if k>=hk[2]//10 then o.hunt=nil;return a.money(k)..d(-7207)end
hk[3]=a.st.day+30
return a.money(k)..d(-7208)
end
zOo[67]=function()local k=kB();return a.F(d(-7209),a.money(k))end
zOo[68]=function(b3,av,aY,a0)s.ask(b3,av,aY,a0)end
zOo[69]=function(bO)local o,b=fm(),S()o.camp=nil
local Y=o.of
if not Y then return end
o.of,b.mayor,o.run=nil,nil,a.st.day
oN(a.st.towns[Y.c])bw(bO,0)a.note(a.T(bO))
end
zOo[70]=function(o,ey)local b,c=S(),a.st.towns[ey.c]o.camp,o.run=nil,a.st.day
if b.town~=ey.c then bw({'1mq','1mq'},0);return end
o.camp=ey
local lm=X(vB(c)+a.rnd(11)-6,8,94)o.camp=nil
if lm<51 then
bh(c.id,5)bw({'1mr','1mr'},0,lm)return
end
if b.job then E.lose({'1ms','1ms'})end
oN(c)b.mayor=c.id
o.of={c=c.id,left=48,appr=X(lm+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}bw({'1mt','1mt'},0,lm,y.pair(c))a.Bio.mile('mayor',y.pair(c))
end
zOo[71]=function(c,d3)if not d3[5]then return true end
for z in d3[5]:gmatch('%S+')do if y.count(c,z)>0 then return true end end
return false
end
zOo[72]=function(c,Y,d3)return uu(c,d3)and li(c)*92//100*d3[3]//100*(Y.b[d3[1]]or 100)//100 or 0 end
zOo[73]=function(c,Y)local k=0
for B,d3 in ipairs(ny)do
if uu(c,d3)then k=k+d3[4]*((Y.b[d3[1]]or 100)-100)//10 elseif d3[1]=='care'or d3[1]=='edu'then k=k-5 end
end
return k
end
zOo[74]=function(c,Y,k)local a3=k*100//N(1,c.gov)a.pay({c.id,'gov'},'hero',k,'theft')Y.took=Y.took+k
Y.susp=M(100,Y.susp+X(6+a3*3//2,7,100))E.fx({mood=-2-a3//14})if a3>=30 then Y.appr=N(0,Y.appr-a3//5)end
bw({'1oN','1oN'},0,a.money(k))return a.T(e6:get('steal')[a3>=80 and 4 or a3>=30 and 3 or a3>=5 and 2 or 1])end
zOo[75]=function(c)local am={}for z,p in ipairs(a.st.towns)do
if p.nat~=c.nat then
local v=J.dist(c.cells[1],p.cells[1])local D=am[p.nat or 1]if not D or v<D[2]then am[p.nat or 1]={z,v}end
end
end
local F={}for B,D in pairs(am)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for g=4,#F do F[g]=nil end
return F
end
zOo[76]=function(Y,g)return X(({66,84,78})[g]+(E.q(3)+E.q(6))*3-Y.susp*({35,20,75})[g]//100,5,95)end
zOo[77]=function(c,g)return g==1 and sv(c)*3 or g==2 and N(50*R,S().cash//6)or 0 end
zOo[78]=function(c,Y,as,g)local b,o=S(),fm()local ir=Y.took
local p=a.st.towns[as]gI(M(240,a.DAY-a.st.min))a.pay('hero','world',M(b.cash,dB(c,g)),'fare')
E.fx({mood=-8})local W=a.rnd(100)<=uA(Y,g)if W then
jr({'1oh','1oh'})bh(c.id,-60)if b.home and not b.home.own then b.home=nil end
b.town,b.seen[as]=as,true
if ir>0 then o.hunt={J.natOf(c),ir,a.st.day+25+a.rnd(40),c.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(c),ir,0,c.id}kB()jr({'1oi','1oi'})
bh(c.id,-40)end
iJ(ir>0 and'embezzle'or'flight',c.id,W and ir or 0,ir>0 and{'1oj','1oj'}or{'1ok','1ok'})s.home('place')if not W then return a.T(e6:get('way')[g][3])end
return a.F(d(-7343),y.name(p),J.natName(J.natOf(p)))end
zOo[79]=function(o,Y,b)local q=a.st
local c=q.towns[Y.c]local fB,hg={c.id,'gov'},{c.id,'folk'}for g,i in pairs(Y.acts or{})do i[2]=i[2]-1;if i[2]<=0 then Y.acts[g]=nil;y.touch(c)end end
local v=0
for B,d3 in ipairs(ny)do v=v-(u3(c,Y,d3)-u3(c,{b={}},d3))end
if v>0 then a.pay(hg,fB,M(v,N(0,c.folk)),'tax')elseif v<0 then a.pay(fB,hg,M(-v,N(0,c.gov)),'services')end
if Y.debt>0 then
local k=M(Y.dw,Y.debt,N(0,c.gov))a.pay(fB,'world',k,'loan');Y.debt=Y.debt-(k>0 and k or Y.dw)if Y.debt<0 then Y.debt=0 end
end
local i=Y.tax>=16 and-5 or Y.tax>=13 and-2 or Y.tax<=6 and 2 or 0
Y.acc=Y.acc+x7(c,Y)i=i+Y.acc//10;Y.acc=Y.acc%10
if Y.appr>65 then i=i-1 end
if b.town~=Y.c then Y.away=Y.away+1;if Y.away>=2 then i=i-4 end else Y.away=0 end
Y.susp=N(0,Y.susp-1)
if Y.susp>8 and a.rnd(100)<=Y.susp//3+M(10,Y.took*20//li(c))then
local ir=Y.took
if b.town==Y.c or J.natOf(E.town())==J.natOf(c)then
o.hunt={J.natOf(c),ir,0,c.id}if not a.Law then kB()end
elseif ir>0 then o.hunt={J.natOf(c),ir,q.day+25+a.rnd(40),c.id}end
jr({'1p3','1p3'})iJ(ir>0 and'embezzle'or'corrupt',c.id,ir,ir>0 and{'1oj','1oj'}or{'1p2','1p2'})return
end
if q.day>=Y.next and b.town==Y.c then
local dg=o.ms or 0
if dg==32767 then dg=0 end
local j=a.rnd(15)while dg>>(j-1)&1==1 do j=j%15+1 end
if aj.push('m'..j,{c=Y.c})then o.ms,Y.next=dg|1<<(j-1),q.day+(q.detail==3 and 14 or 28)+a.rnd(21)end
end
if c.gov<li(c)//4 then
i=i-6
bw({'1p4','1p4'},0,a.money(c.gov))
else
local bc=a.rnd(100)if bc<=8 then i=i-4;bw({'1p5','1p5'},0)elseif bc>=92 then
local k=bv(c,130)a.pay('world',fB,k,'fair');i=i+3
bw({'1p6','1p6'},0,a.money(k))
end
end
Y.appr=X(Y.appr+i,0,100)if Y.appr<22 then jr({'1p7','1p7'});return end
a.pay(fB,'hero',M(sv(c),N(0,c.gov)),'wages')Y.left=Y.left-1
if Y.left>0 then return end
local lm=X(Y.appr*82//100+8-Y.susp//4+a.rnd(9)-5,5,92)Y.terms=Y.terms+1
if Y.terms>=3 then jr({'1p8','1p8'})
elseif lm>=51 then Y.left=48;bw({'1p9','1p9'},0,lm)else jr({'1pA','1pA'})end
end
zOo[80]=function(o,b,u)local q=a.st
local c=q.towns[u.c]local v=aL:get(u.k)local bj=b.town==c.id and not b.jail
local bL=y.pop(c)
o.hits[c.id]={k=u.k,y=a.year(),n=bL,left=v[3]}y.leave(c,bL*(100-v[4])//100)local jv=false
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and y.stageOf(f)==0 then
local n=a.hash(q.seed,q.day,c.id*1000+j,772)%100
local cl=y.ownerOf(f)==2 or b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j
if cl then jv=y.ownerOf(f)==2 or jv;c.plots[j]=y.setCond(f,N(1,y.condOf(f)-3-n%4))elseif n<25 and g.id~='townhall'and(y.scan(c).n[f&63]or 0)>1 then
y.close(c,j,'doom')if n<9 then c.plots[j]=y.setCond(c.plots[j],0)end
else c.plots[j]=y.setCond(f,N(1,y.condOf(f)-1-n%3))end
end
end
y.touch(c)bw({'1pC','1pC'},0,v[1],y.pair(c))
if jv then bw({'1pD','1pD'},0,y.pair(c))end
if not bj then return end
if o.warn then o.warn=nil;bh(c.id,15)end
if not(o.keep and q.day-o.keep<15)then
local k=M(b.cash//5,150*R)
if k>0 then a.pay('hero',{c.id,'folk'},k,'lost');bw({'1pE','1pE'},0,a.money(k))end
end
if a.rnd(100)<=v[5]then E.fx({health=-M(b.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then b.health=0;b.hurt={doom=100};return end
aj.push('doom',{c=c.id,k=u.k})end
zOo[81]=function(t)local q,b=a.st,S()local c=q.towns[t.c]local r=fR:get(t.k)t.e=a.year()if t.k=='rail'then
for B,n in ipairs(J.roadsOf(c.id))do
if n[4]~=1 and y.rail(q.towns[n[1]==c.id and n[2]or n[1]])then n[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
y.touch(c)if t.me>=25 then
t.nm=true
bh(c.id,25);E.fx({mood=20})bw({'1pH','1pH'},0,r[1],y.pair(c))end
bw({'1pI','1pI'},0,r[1],y.pair(c),r[3])
if b.town==c.id then aj.push('gwo',{c=c.id,w=t.k})end
end
zOo[82]=function(t)return fR:get(t.k)[2]*bv(a.st.towns[t.c],100)//1500 end
zOo[83]=function(g)local r=fR:get(g)local l=a.T(r[3])..'. '..a.F(d(-7383),'+'..r[6])if r[7]then l=l..' '..a.F(d(-7384),a.T(DL[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if g=='rail'then l=l..' '..d(-7385)end
return l
end
zOo[84]=function()local o=fm()o.pop={}for z,c in ipairs(a.st.towns)do o.pop[z]=y.pop(c)end
end
zOo[85]=function(c)local n=ac(c.id);local t=a.hash(a.st.seed,c.id*59+(n.e or 0),974)%100;return t<45 and 1 or t<80 and 2 or 3 end
end
do
local AJ,Ae,BH,E,G,J,M,N,R,S,X,a,aJ,aL,ag,ah,aj,d,dI,ds,eG,eZ,ei,fU,fk,jy,my,p,r2,ru,s,sQ,sW,tb,v7,vV,x9,xL,xU,x_,y=Sim.coldEnv[6951]()
zOo[86]=function(bO,i,e)if a.Press then a.Press.note('law',bO,0,i,e)else a.news(bO,0,i,e)end
a.note(ah(G(bO),G(i),G(e)))end
zOo[87]=function(z,i,bR)local h6=a.Games and a.Games[z]
if h6 then return h6(i,bR)end
bR(X(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
zOo[88]=function(k)return k<8 and d(-7886)or k<20 and d(-7887)or k<40 and d(-7888)
or k<60 and d(-7889)or d(-7890)end
zOo[89]=function(eM)local l=''for j,z in ipairs(eM)do local k=G(aL:get(z)[1]);l=j==1 and k or l..', '..a.lower(k)end
return l
end
zOo[90]=function(bq,bj,Q)local am,b0,c8
for B,c in ipairs(a.st.towns)do
if J.natOf(c)==bq then
if c.cap then b0=c end
if ag.by[Q]and y.count(c,Q)>0 then
local v=J.dist(c.cells[1],bj.cells[1])if not c8 or v<c8 then am,c8=c,v end
end
end
end
return am or b0 or bj
end
zOo[91]=function(aH,Q,ec,cj,cO,O)a.Story.court()local xB=a.st.hero;xB.cases=(xB.cases or 0)+1
a.Self.mark('crook',cj and cj>=30 and 2 or 1)local q,cn=a.st,dI()local g=aL:get(Q)if not g then Q='theft';g=aL:get(Q)end
local c=q.towns[aH]or E.town()cj=N(cj or 0,g[2])*(4+M(4,cn.terms))//4
if(cn.prob or 0)>q.day then cj=cj+N(10,cj//4);cn.prob=nil end
local bq,aD=J.natOf(c),nil
for B,o in ipairs(cn.cs)do if o.nat==bq then aD=o end end
if aD then
local bx
for B,z in ipairs(aD.ch)do bx=bx or z==Q end
if not bx then aD.ch[#aD.ch+1]=Q end
aD.fine=M(1000000000,aD.fine+ec)aD.days=M(60000,N(aD.days,cj)+M(aD.days,cj)//2)else
aD={nat=bq,town=c.id,court=vV(bq,c,'court').id,ch={Q},due=q.day+(cO or 3),fine=ec,days=cj,sum=0}cn.cs[#cn.cs+1]=aD
end
aD.sum=M(500000000,aD.sum+(O or 0))if g[3]==1 then aD.kills=(aD.kills or 0)+1 end
if g[3]==2 and a.Army and a.Army.war and a.Army.war()then aD.war=1 end
return aD
end
zOo[92]=function(Q,aH,O,h1)local q=a.st
local b=q and q.hero
if not b or b.dead then return false end
local c=q.towns[aH]or E.town()O=M(O or 0,500000000)if not h1 and a.rnd(100)>sW(c)then return false end
local aD=fk.open(c.id,Q,O>0 and O*2 or 60*R,Q=='treasury'and v7(c,O)or 0,3,Q=='treasury'and O or 0)
if Q=='treasury'and O//2>=c.gov//3+O//3 then aD.grand=1 end
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=N(0,f.rel-18)end end
aJ({'1xV','1xV'},(aL:get(Q)or aL:get('theft'))[1])
return true
end
zOo[93]=function(aD)local g,f1=100,aD.speech
if aD.lawyer then g=aD.lawyer==2 and 60 or 78 end
if f1 then g=g*(f1>=26 and 60 or f1>=16 and 75 or f1>0 and 88 or 110)//100 end
if aD.plea then g=g*(aD.plea=='back'and 55 or 70)//100 end
g=g*(100-a.Self.regard(a.st.towns[aD.town])*7)//100
g=g*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return g
end
zOo[94]=function(aD,cB)local k=aD.kills or 0
return cB.death and(k>=2 or cB.harsh>=2 and(k>=1 or aD.war==1)or cB.harsh==3 and aD.grand==1)or false
end
zOo[95]=function(aD)local cB=fk.code(aD.nat)local v,k=aD.days*cB.k//10*BH(aD)//100,aD.kills or 0
local e=v*5//4
return M(v*3//4,cB.top),M(e,cB.top),x9(aD,cB)and'death'or(e>cB.top or k>=1)and cB.life and(e>cB.top or k>=2 or cB.harsh>=2)and'life'or nil
end
zOo[96]=function(cj,aM,oo,gq)return(aM+M(cj,25*ei)*oo//100+2)//5*5*R*(gq and 4 or 1)end
zOo[97]=function(aD)local cn=dI()local k=X(6+p(4)*6+p(5)*6+ru(aD.town)//5+(aD.lawyer and 22 or 0)+(aD.speech or 0)+(cn.lore>=50 and 15 or 0)-7*M(4,cn.terms),2,75)if aD.plea then return 0 end
return(k+(aD.lawyer==2 and 10 or 0))*(aD.days>10*ei and 45 or aD.days>2*ei and 65 or aD.days>200 and 85 or 100)//100
end
zOo[98]=function(C)if C.kill then return d(-7904)..N(0,C.kill-a.st.day)end
if C.kind=='life'then return d(-7905)..eG(C.served)end
return d(-7906)..eG(C.left)..d(-1576)..eG(N(C.total,C.left+C.served))
end
zOo[99]=function(aD,cj,Q)local q,b,cn=a.st,S(),dI()local bj,_=E.town(),a.st.day
b.traits=b.traits or{}b.traits.record,b.traits.recDay,b.shame=true,_,bj.id
if b.job then E.lose({'1xZ','1xZ'})end
local C={left=cj,total=cj,served=0,kind=Q,kills=aD.kills,ch=aD.ch,nat=aD.nat,day=_,act=1,resp=15,guard=50,dig=0,asked=-99,next=_+8+a.rnd(4),kill=Q=='death'and _+90+a.rnd(60)or nil}if cj>7 then
local as=vV(aD.nat,bj,'prison')if as~=bj then
C.from,b.town,b.seen[as.id]=bj.id,as.id,true
aJ({'1xa','1xa'},y.pair(as))end
if b.fame then for z,x in pairs(b.fame)do if x>0 then b.fame[z]=x*45//100 end end end
for B,f in ipairs(b.pp)do if f.rel then f.rel=N(5,f.rel*3//4)end end
if b.mayor then
a.Civic.fall({'1xb','1xb'})b.mayor=nil
end
if b.home and b.home.rent then b.home=nil end
end
cn.terms=cn.terms+1
q.scenes={}b.jail=C
aj.push('lawsaid',{s=Q or cj})if cn.terms<=2 then aj.push('jail',{k=cn.terms==2 and'back'or'first'})else C.next=_+3 end
end
zOo[100]=function(Q,cj)jy({nat=r2(),ch={aL:get(Q)and Q or'debt'}},cj)end
zOo[101]=function(C,k,bO,i)C.kind,C.kill=nil,nil
C.total,C.left=C.served+k,N(1,k)aJ(bO,i)end
zOo[102]=function(C)if C.kind=='death'then return tb end
if C.kind=='life'then return fk.code(C.nat).board end
return C.total*(C.total>8*ei and 66 or 50)//100
end
zOo[103]=function(C)return X(C.guard-10+p(5)*4+dI().lore//6-dI().terms*8-(C.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
zOo[104]=function(C,gq)return X(14+fk.code(C.nat).indep*3+(gq and 22 or 0)+p(4)*4,5,80)end
zOo[105]=function(C)local b=S()return X(6+C.served*3//ei+ru(b.town)//8+(C.guard-50)//5+(b.vet and 8 or 0)-(C.kills or 0)*8+(b.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
zOo[106]=function()local C,_=S().jail,a.st.day
local en=x_(C)-C.served
if en>0 then return a.note(C.kind=='death'and d(-7910)or d(-7911)..eG(en)..'.')end
if _-C.asked<14 then return a.note(d(-7912))end
C.asked=_
if a.rnd(100)<=AJ(C)then
C.left,C.kind,C.kill=1,nil,nil
a.note(d(-7913))else a.note(d(-7914))end
end
zOo[107]=function(C,gq)local cB=fk.code(C.nat)a.pay('hero',{vV(C.nat,E.town(),'court').id,'biz'},eZ(C.total,60,15,gq),'lawyer')C.app=1
if a.rnd(100)>xL(C,gq)then return aJ({'1xh','1xh'})end
if C.kind=='death'and cB.life then
C.kind,C.kill='life',nil
aJ({'1xi','1xi'})elseif C.kind then ds(C,cB.top*4//5,{'1xj','1xj'},eG(cB.top*4//5))
else
local v=N(1,C.left*(45+a.rnd(30))//100)ds(C,v,{'1xk','1xk'},eG(v))end
end
zOo[108]=function(C)C.beg=a.st.day
if a.rnd(100)>xU(C)then return a.note(d(-7919))end
if C.kind=='death'then
C.kind,C.kill='life',nil
aJ({'1xm','1xm'})elseif C.kind=='life'then ds(C,15*ei,{'1xn','1xn'})
else ds(C,N(1,C.left//2),{'1xo','1xo'})end
end
zOo[109]=function()local b=S()local C=b.jail
fU('escape',{q=3,q2=6,plus=C.resp//10},function(bI)if bI>=50 then
local fM=C.kind and 25*ei or C.left
b.jail=nil
fk.open(b.town,'escape',200*R,M(25*ei,fM)+40+M(ei,fM//4),10).kills=C.kills
aJ({'1xp','1xp'})s.home('place')else
local ad=N(25,M(C.total,9000)//10)
C.dig,C.guard=20,N(0,C.guard-30)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
b.health=N(8,b.health-10)aJ({'1xq','1xq'},eG(ad))s.back()end
end)end
zOo[110]=function(aD)local q,b,cn=a.st,S(),dI()
local cB,l=fk.code(aD.nat),BH(aD)if a.rnd(100)<=Ae(aD)then
return aJ({'1xr','1xr'},my(aD.ch))
end
local v,k=aD.days*cB.k//10*l//100*(75+a.rnd(50))//100,aD.kills or 0
if x9(aD,cB)and a.rnd(100)<=(cB.harsh==3 and 60 or 35)*l//100+(k>=2 and 20 or 0)then
jy(aD,tb,'death')return aJ({'1xs','1xs'})
end
if cB.life and(v>cB.top or a.rnd(100)<=(k>=2 and 50 or k==1 and(cB.harsh==3 and 35 or cB.harsh==2 and 14 or 0)or 0)*l//100)then
jy(aD,tb,'life')return aJ({'1xt','1xt'})end
v=M(v,cB.top)if not cn.prob and cn.terms==0 and not(b.traits and b.traits.record)and v<=90 and b.cash<aD.fine then
cn.prob=q.day+ei//2
return aJ({'1xu','1xu'})elseif b.cash>=aD.fine and v<=21 or aD.lawyer and v<=120 and a.hash(q.seed,aD.town,q.day)%10<cB.indep then
local O=M(b.cash,v<=21 and aD.fine or aD.fine+v*4*R)a.pay('hero',{aD.town,'gov'},O,'fine')return aJ({'1xv','1xv'},a.money(O))end
jy(aD,N(1,v))aJ({'1xw','1xw'},eG(v))
end
zOo[111]=function(cn,j)local aD,_=cn.cs[j],a.st.day
if r2()~=aD.nat then
if not aD.absent and _>=aD.due+30 then
aD.absent,aD.days,aD.fine=_,M(60000,aD.days*115//100+7),aD.fine//2*3
aJ({'1xx','1xx'})
elseif aD.absent and not aD.kills and _>aD.absent+X(aD.days,3*ei,15*ei)then
table.remove(cn.cs,j)aJ({'1xy','1xy'})
end
return
end
if _<aD.due then return end
if aD.days>60 and not aD.asked then
aD.asked=1
if aj.push('lawday',{n=aD.nat})then return end
end
table.remove(cn.cs,j)sQ(aD)end
end
Sim.ov=zOo error('',0)
