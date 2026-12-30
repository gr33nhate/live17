local zOo={}
do
local AG,CR,DA,DF,E,F9,G,H1,Il,M,N,S,V,X,Z,_,a,aB,aC,aK,aN,aS,ac,ag,ah,ak,al,au,az,b4,b6,bE,bi,bj,bl,cI,cW,ce,cl,ctx,d,dW,dn,e0,ei,em,g7,gY,gf,hP,iw,j3,jl,kL,mg,mu,ob,pP,q,qM,qN,ra,s,sR,sm,tA,u9,y=Sim.coldEnv[6949]()
zOo[1]=function(L,nf)local n=bj(a.st.seed,L,nf,85)return{f=n%5<2,n=n//5%12+1,s=n//60%16+1,age=30+n//960%41}end
zOo[2]=function(aG)if a.st.min+aG>a.DAY then a.note(d(-466));return true end
end
zOo[3]=function(j)if S().cash<j then a.note(d(-6717)..au(j)..'.');return true end
end
zOo[4]=function(bz,j)local cz=a.st.towns[bz[1]][bz[2]]j=M(j,N(0,cz))if j>0 then aB(bz,'hero',j,'biz')end
return j
end
zOo[5]=function(j,bz,Hg)if Hg and dW(j)then return end
j=M(j,N(0,S().cash))if j>0 then aB('hero',bz,j,'biz')end
return j
end
zOo[6]=function(L)local c,k=iw(L)local x=q().f[L]return G(y.at(c,k).name)..(x and x.b and' · '..G(al:get(49)[x.b][1])or'')end
zOo[7]=function(J,z)for j,h in ipairs(J)do if h.id==z then return h,j end end end
zOo[8]=function(c)if S().town~=c.id then a.note(d(-944))else return true end end
zOo[9]=function(dv,av,nw,aZ,i,e)return function()s.ask(dv,av,nw,cW(aZ,i,e))end end
zOo[10]=function()return a.year()*12+a.month()end
zOo[11]=function(c,g,D)return(bj(c.id*13+g*7,gY(),861)%4+D*(c.id%2==0 and 1 or 3))%4 end
zOo[12]=function(x)return(x.m==3 and 5 or x.m+1)+select(2,x.rm:gsub('o',''))end
zOo[13]=function(x)return x.bl==1 and 50 or x.bl==2 and 26 or 12 end
zOo[14]=function(c,k,x,g)local b,w,n=S(),100,x.rv
local function h(j)w=w*j//100 end
if x.m==0 and(b.town~=c.id or b.jail or b.army)then w=40 end
h(100-M(12,N(0,y.count(c,g.id)-1)*2)+(x.family and 5 or 0))h(x.m==2 and 108 or x.m==3 and 122 or 100)if(x.inspected or 0)>a.st.day then h(108)end
h(100+(x.lv-1)*35)if g.cat=='prod'and x.lv>gf(x)then h(62)end
local ad=(x.g-1)*15
for o in x.rm:gmatch('.')do ad=ad+(jl[o]or o:find('%u')and 6 or 0)end
h(100+ad)h(x.pm==1 and 92 or x.pm==3 and 110 or 100)h(60+y.condOf(c.plots[k])*4)if n then if n.m=='gone'then h(106)else h(60+n.sh*4//5);h(n.m=='war'and 88 or n.m=='pact'and 110 or 100)end end
if j3[g.id]then
local c4=sR(c,x.k,x.o)h((c4==0 and 60 or c4==1 and 90 or c4==2 and 115 or 140)-M(5,x.sm or 0)*7)end
if j3[g.id]or x.tn then h(70+x.r*3//5)end
if x.bl then h(x.bl==1 and 80 or x.bl==3 and 125 or 100);h(70+x.tr*3//5)end
if x.tn then h(x.tn==2 and 110 or x.tn==1 and 97 or 100)end
if x.b then
h(y.count(c,tA[x.b])>0 and 106 or 94)end
if x.bo then h(120)end
if x.dl then h(130)end
if x.id then w=0 end
local Ak=bj(a.st.seed,g7()//7,c.id*1000+k,77)%100
h(Ak<15 and 75 or Ak>=85 and 120 or 100)return Z(w,0,300)end
zOo[15]=function(c,k)
local m=kL(c,k)local l=a.st.biz
local x=m>0 and l and l.f[c.id*1000+k]local g=x and ce(c,k)return g and m*aC.pct(c,k,x,g)//100 or m
end
zOo[16]=function(c,k)return N(100,kL(c,k)*4)end
zOo[17]=function(c,k,bT)return N(5,kL(c,k)*bT//20)end
zOo[18]=function(i)return i.fr or i.p and bE(i.b or 0,i.p)end
zOo[19]=function(l,i,O)local p=az(i)l=a.Story.sums(l:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(l:gsub('{(%a)}',function(o)if o=='n'then return p and _.name(p)or''end
if o=='m'then return au(i.v or 0)end
if o=='b'then return i.b and b4(i.b)or''end
if o=='w'then return i.x and G(al:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(al:get(61)[i.h])or''end
return au(o=='s'and O or o=='c'and i.c or 0)end))end
zOo[20]=function(i)local o={}if i.b then
local c,k,g,x=V(i.b)o.t,o.i,o.f=c,k,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=em(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
zOo[21]=function(Y,i,o)return Y=='a'and(i.v or 0)or Y=='c'and o.i and y.price(o.t,o.i)or o.i and aN(o.t,o.i)or 100
end
zOo[22]=function(h,o)local p,n=E.q(h[1]),o.r
local j=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and n then j=j-5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0)end
return Z(j,8,92)end
zOo[23]=function(bn,o)local n,x,j=o.r,o.f,a.rnd(100)if type(bn)=='number'then return o.i and y.condOf(o.t.plots[o.i])>=bn end
if bn=='sh'then return j<=Z((n and n.sh or 50)+E.q(4)*3+5,10,90)end
if bn=='t1'then return n and n.t==1 or j<=e0({5,10},o)end
if bn=='back'then return not n or n.t~=2 or a.rnd(3)==1 end
if bn=='paper'then return ob('tn')~=nil end
return j<=Z(33+(x and x.r or 50)//2+E.q(4)*3,10,90)
end
zOo[24]=function(o,j,F)local x,c=o.f,o.t
local z3=j-x.dp*CR(x)//100
if z3>0 and not ei(z3,{c.id,'folk'},true)then
ei(S().cash,{c.id,'folk'})bi(c.id,-35)c.plots[o.i]=c.plots[o.i]&~(3<<16)
y.touch(c)q().f[c.id*1000+o.i]=nil
F[#F+1]=G(al:get(63)[2])return
end
x.dp,x.tr=N(0,x.dp-j),M(95,x.tr+14)F[#F+1]=cl(G(al:get(63)[1]),{},j)end
zOo[25]=function(rN)for B,f in ipairs(S().pp)do if rN and f.n==rN.n and f.s==rN.s and f.f==rN.f then return f end end
end
zOo[26]=function(h,i,o,F,pu)local b,x,n,p,aa=S(),o.f,o.r,o.q,g7()local bz,l={o.t.id,'biz'},q()local j=h.pay or h.get
if j then
j=j*ra(h.of,i,o)//100
if h.pay then j=ei(j,bz,not pu);if not j then return end else j=b6(bz,j)end
o.sum=j
end
j=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*y.price(o.t,o.i)//100
if j then
local t={o.t.id,h.capa and'gov'or'folk'}if j<0 then j=ei(-j,t,not pu);if not j then return end else j=b6(h.capa and t or bz,j)end
o.sum=j
end
if h.cash then if h.cash>0 then b6(bz,h.cash*40)elseif not ei(-h.cash*40,bz,not pu)then return end end
if h.buy or h.addm then
j=(i.v or 0)*(h.buy or 100)//100
if h.buy and#l.sk>=4 then a.note(d(-6718));return end
if not ei(j,bz,true)then return end
if h.buy then
l.sk[#l.sk+1]={id=l.id,fr=i.fr,x=i.x,p=j,v=j,pc=h.buy==100 and 50 or 25,q=Z((i.q or 50)+(h.qa or 0),5,95),t=aa+168,dv=0,d=aa,town=o.t.id}l.id=l.id+1
elseif p then p.p,p.v,p.q=p.p+j,p.v+j*19//20,M(80,p.q+5)end
end
if h.sellq and p then o.sum=b6(bz,(i.v or 0)*h.sellq//100);table.remove(l.sk,select(2,em(l.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=Z(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then l.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=e0({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=aa+1}end
local f=F9(i.fr)if f and(h.rel or h.buy)then f.rel=Z(f.rel+(h.rel or 10),0,100)end
if n then
n.sh=Z(n.sh+(h.sh or 0),5,95)n.s=Z(h.stto or n.s+(h.st or 0),5,95)n.k=(n.k or 0)+(h.k or 0)if h.mode then n.m,n.u,n.mine=h.mode,aa+h.w*7,h.mine end
if h.bonus then n.b,n.bw=h.bonus[1],h.bonus[2]end
if h.owe then n.owe,n.due=(o.sum or 0)*6//5,aa+180 end
if h.back then o.sum=b6(bz,n.owe or 0)end
if h.back~=nil then n.owe,n.due=nil,nil end
if h.gone then n.m,n.u,n.sh,n.owe='gone',aa+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=N(x.m,h.mgr),n and n.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=Z(x.r+(h.nm or 0),3,100)if x.tr then x.tr=Z(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then f=o.t.plots[o.i];o.t.plots[o.i]=y.setCond(f,Z(y.condOf(f)+h.cond,1,10));y.touch(o.t)end
if h.btr then local e=ob('bl');if e then e.tr=Z(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,DA[i.k]or'illegal',N(400,ra(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=b6(bz,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);y.touch(o.t)l.f[i.b]=nil
end
if h.yes then F[#F+1]=cl(G(al:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=cl(G(h.s),i,o.sum)end
if h.run and x then sm(o,(i.v or 0)*h.run//100,F)end
if h.suit then aS(33,{b=i.b,p=a.rnd(900),v=ra(nil,i,o)*3},true)end
local W
if h.try then W=a.rnd(100)<=e0(h.try,o)elseif h.pc then W=a.rnd(100)<=h.pc elseif h.on then W=bl(h.on,o)end
local m=W~=nil and(W and h.ok or h.bad)return not m or dn(m,i,o,F,true)
end
zOo[27]=function(i,j)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-6719)end
local F={}return dn(al:get(i.k).o[j][2],i,o,F)and table.concat(F,' ')
end
zOo[28]=function(h)return type(h)~='table'or not h.law and u9(h.ok)and u9(h.bad)end
zOo[29]=function(i,j)local D=al:get(i.k).o[j]if D[2].pay then i.c=D[2].pay*ra(D[2].of,i,ctx(i))//100 end
local l=cl(G(D[1]),i)if not u9(D[2])and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end
zOo[30]=function(B,j)
local u=a.st.scenes and a.st.scenes[1]return u and u.id=='bz'and al:get(u.a.k).o[j]and mu[j]or nil
end
zOo[31]=function(g,i,Jx)local l=q()local aw=g>11 and g<22
local b=a.st.hero
if not Jx and(b.jail or b.army or g7()<l.nx or ak.waiting()>0 or aw and not a.fresh('bz'..g,4))then return end
i.k=g
if ak.push('bz',i)then
if aw then a.fresh('bz'..g,0,true)end
l.nx=g7()+21;return true
end
end
zOo[32]=function(n)return n.s>=75 and d(-6722)or n.s>=50 and d(-6723)or n.s>=28 and d(-6724)or d(-6725)end
zOo[33]=function(x,n,c,k)local i=44+(54-n.s)*3//5+(y.condOf(c.plots[k])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(n.bw and n.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if n.m=='war'then i=i+(n.mine and 20 or-14)end
return Z(i,5,95)end
zOo[34]=function(n)local J={}if n.owe and g7()>=n.due then return 10 end
if n.s<=12 then return 9 end
if n.m~='war'then J[1]=2;if n.t==4 then J[2]=2 end end
J[#J+1]=3;J[#J+1]=5
if(n.k or 0)<2 and n.t~=1 then J[#J+1]=6 end
if not n.m and n.t~=4 then J[#J+1]=4 end
if n.s>=60 and n.sh<45 then J[#J+1]=7 end
if a.rnd(4)==1 then J[#J+1]=8 end
for j=#J,1,-1 do if J[j]==n.last then table.remove(J,j)end end
return J[a.rnd(#J)]end
zOo[35]=function(j,L,n)local l,p=al:get(62)[j],bE(L,n.p)local function e7(w)return(w:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({e7(l[1]),e7(l[2])},0,y.pair((iw(L))),_.pairs(p))end
zOo[36]=function(L,x,c,k)local n,aa=x.rv,g7()if not n or n.m=='gone'and aa>=n.u then
if x.ag<8 then return end
local dJ=n and(n.old or 0)+1 or 0
n={p=500+dJ*7+a.rnd(400),t=a.rnd(4),s=Z(26+a.rnd(30)+dJ*8,20,85),sh=50,l=aa,d=-99,old=dJ}
x.rv=n
return aS(1,{b=L,p=n.p},true)end
if n.m=='gone'then return end
if n.bw then n.bw=n.bw>1 and n.bw-1 or nil end
n.sh=Z(n.sh+Z((H1(x,n,c,k)-n.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then n.s=Z(n.s+(50-n.sh)//40+(n.m=='war'and-2 or 0)+(n.s<45 and 1 or n.s>78 and-1 or 0),5,95)end
local j
if n.m=='war'and aa>=n.u then j=1 end
if n.m=='pact'then
if a.rnd(1000)<=11 then
j,n.sh=2,Z(n.sh-4,5,95)if a.Law then a.Law.open(c.id,'illegal',aN(c,k)*9//10,nil,3)end
elseif n.t==2 and a.rnd(100)<=2 then j,n.sh=3,Z(n.sh-12,5,95)elseif aa>=n.u then j=4 end
end
if j then n.m,n.mine=nil,nil;aK(j,L,n)end
if aa-(n.l or 0)>(n.s<=12 and 14 or 84)and a.rnd(5)==1 then
local g=mg(n)if g and aS(g,{b=L,p=n.p,v=g==7 and y.price(c,k)*(80+n.s//2)//100 or n.owe})then n.l,n.last=aa,g end
end
end
zOo[37]=function(L,x,c,k,g)
local b,aa,l=S(),g7(),q()x.ag=x.ag+1
x.w=y.yield(c,k)for B,j in ipairs{'bo','dl','id'}do if x[j]then x[j]=x[j]>1 and x[j]-1 or nil end end
if y.stageOf(c.plots[k])~=0 then return end
if x.m>0 then
local j=AG(c,k,x.m)if b.cash>=j then aB('hero',{c.id,'folk'},j,'wages')
else x.m,x.mp=0,nil;a.news({'1f6','1f6'},0,y.pair(c))end
end
if j3[g.id]then
local c4=sR(c,x.k,x.o)x.sm=x.was==x.o and M(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=Z(x.r+(c4==0 and-2 or c4-1),5,(b.town==c.id or x.m>0)and 100 or N(45,x.r-2))if b.town==c.id and a.rnd(4)==1 then aS(15+a.rnd(7),{b=L})end
end
local b1,sn=y.price(c,k)if x.bl then
local aq=M(b1*(60+x.tr*85//100)//100,N(0,c.folk)*2)x.dp=N(0,x.dp+(aq-x.dp)*(aq>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=Z(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>b1//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aS(23,{b=L,v=x.dp*(30+a.rnd(30))//100},true)end
sn=23
end
if x.tn then
local aq=(y.pop(c)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=N(50,x.cc+(aq-x.cc)//12)local ih=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(ih>x.r and 1 or ih<x.r and-1 or 0)end
if x.ag%8==0 then bi(c.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aS(33,{b=L,p=a.rnd(900),v=aN(c,k)*3})end
sn=33
end
if g.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aS(12+a.rnd(3),{b=L})end
if g.id~='bank'and g.id~='paper'then Il(L,x,c,k)end
if sn and aa-(l.mg or-99)>=70 and a.rnd(5)==1 and aS(sn+a.rnd(3),{b=L,p=a.rnd(900),v=b1*12//100})then l.mg=aa end
end
zOo[38]=function(c,Q)local g=ag.list[Q]local dE,ap=y.land(c),y.cost(c,g)if dW(ap+dE)then return end
local k=y.build(c,Q,false,2)
if not k then return a.note(d(-838))end
aB('hero',{c.id,'gov'},dE,'land');aB('hero',{c.id,'biz'},ap,'build')ac(c.id*1000+k)a.Legacy.site(c,k,g)a.note(ah(d(-6729),
G(al:get(50)[ap<30000 and 1 or ap<150000 and 2 or 3][bj(c.id,k,86)%5+1]),ag.weeks(g)))end
zOo[39]=function(L,bX)
local c,k,g,x=V(L)if not x or not pP(c)then return end
local d7=type(bX)=='number'and al:get(48)[bX]if not ei(d7 and a.px(ag.cost(g))*d7[4]//100 or a.px(ag.cost(g))*(bX=='lv'and 30 or 15)//100*x[bX],{c.id,'biz'},true)then return end
if d7 then x.rm=x.rm..d7[1]else x[bX]=x[bX]+1 end
local f=c.plots[k];c.plots[k]=y.setCond(f,M(10,y.condOf(f)+1));y.touch(c)a.note(d(-6733))return true
end
zOo[40]=function(o)local j=qM[o];local d7=j and al:get(48)[j];return d7 and(DF[d7[1]]or's')end
zOo[41]=function(o)local j=qM[o];local d7=j and al:get(48)[j];return d7 and{G(d7[2]),d7[3]and a.cap(G(d7[3]))..'.'or d(-6734)}end
zOo[42]=function(o,g)local j=qM[o];local d7=j and al:get(48)[j];return d7 and a.px(ag.cost(g))*d7[4]//100 or 0 end
zOo[43]=function(c,k)local L=aC.of(c,k)if not L then return''end
local x,F=q().f[L],{}for o in x.rm:gmatch('.')do for j,d7 in ipairs(al:get(48))do if d7[1]==o then F[#F+1]=qN:sub(j,j);break end end end
return string.rep(ce(c,k).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
zOo[44]=function(c,k)local L=aC.of(c,k)if not L then return end
local B,B,g,x=V(L)local gM,ap,F=g.cat=='prod',a.px(ag.cost(g)),{}if x.lv<(gM and 3 or 4)then F[1]={gM and'Y'or'A',gM and d(-6735)or d(-6736),au(ap*3//10*x.lv),function()return hP(L,'lv')end}end
for j,d7 in ipairs(al:get(48))do
local cz=select(2,x.rm:gsub(d7[1],''))if(d7[5]==3 or d7[5]==(gM and 1 or 2))and y.pop(c)>=(d7[7]or 0)and a.year()>=(d7[8]or 0)and cz<d7[6]and#x.rm<2+g.jobs//10 then
F[#F+1]={qN:sub(j,j),G(d7[2]),au(ap*d7[4]//100),function()return hP(L,j)end}
end
end
return F
end
zOo[45]=function(L,bn)local c,k,g=V(L)if not g or not pP(c)then return end
local f=c.plots[k]if not bn and(y.condOf(f)<2 and not a.note(d(-6737))or not ei(a.px(ag.cost(g))//20,{c.id,'biz'},true))then return end
c.plots[k]=f&~(255<<8|3<<6)|(bn and 2<<6 or 0)y.touch(c)a.note(bn and d(-6738)or d(-6739))end
zOo[46]=function(L)local c,B,g,x=V(L)local b=S()if not x or not pP(c)or cI(120)then return end
if x.sd==g7()or b.energy<20 then return a.note(d(-6740))end
a.st.min=a.st.min+120
x.sd=g7();b.energy=b.energy-12;x.r=M(100,x.r+3)local e=1
for D=2,4 do if sR(c,x.k,D)>sR(c,x.k,e)then e=D end end
x.hm,x.ho=gY(),e
a.note(d(-6741)..a.lower(G(al:get(j3[g.id])[e]))..'.')end
zOo[47]=function(L,j,n_)local c,k,B,x=V(L)local sy=L
if n_ then sy=select(2,ob('rv'))end
local n=sy and q().f[sy].rv
if not x or cI(n_ and 120 or 90)or not n_ and(not n or not pP(c))then return end
local h,F=al:get(n_ and 37 or 11)[j],{}if not dn(h[2],{b=L,rb=sy,p=n and n.p},{t=c,i=k,f=x,r=n},F)then return end
a.st.min=a.st.min+(n_ and 120 or 90)if n_ then x.cd=g7()else n.d=g7()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
zOo[48]=function(L,j)local c,k,B,x=V(L)local n=x and x.rv
if not n or not pP(c)or dW(j)or cI(60)then return end
a.st.min=a.st.min+60
n.d=g7()local p,i,cd=j*100//N(1,aN(c,k)*(25+n.s)//10*(n.t==2 and 125 or n.t==3 and 95 or n.t==4 and 120 or 100)//100*N(70,100-6*(n.k or 0))//100),{b=L,p=n.p},al:get(12)if p>=100 then
aB('hero',{c.id,'biz'},j,'biz')n.m,n.u,n.sh,n.owe='gone',g7()+(130+a.rnd(80))*7,80,nil
bi(c.id,4)return a.note(cl(G(cd[2]),i))end
if p<40 then n.k=(n.k or 0)-1 end
a.note(cl(G(n.t==4 and cd[1]or p>=75 and cd[3]or p>=40 and cd[4]or cd[5]),i))end
zOo[49]=function(P,z)local h,j=em(P,z)if not h then return end
a.note(d(-6742)..au(b6({h.town,'biz'},h.v*85//100))..'.')
table.remove(P,j)end
zOo[50]=function(L)local c,k=iw(L)local W,am=X.run(X.by.sell,nil,k)if not W then return a.note(am)end
q().f[L]=nil
s.back()end
zOo[51]=function(e,P,x,L,ad)local t={'g'}for j,f in ipairs(P)do local w=j+(ad or 0);t[j+1]={G(f),function()x[L]=w end,x[L]==w}end
e[#e+1]=t
end
zOo[52]=function()return{{'h',d(-6743)},{'t',d(-6744)}}end
end
do
local Ck,D7,E,K,M,N,R,S,U,Z,a,aM,ac,ag,ak,bi,bv,bw,cB,d,dD,fU,fc,fq,gJ,hU,iO,jG,jN,jt,kG,lo,nI,nL,oZ,s,sD,uD,uJ,vN,vc,y,yn=Sim.coldEnv[6950]()
zOo[53]=function(c,j,aP)a.pay(c.biz>=j and{c.id,'biz'}or'world','hero',j,aP or'gift')end
zOo[54]=function(c,j,aP,az)j=M(j,N(0,S().cash));a.pay('hero',{c.id,az or'folk'},j,aP or'gift');return j end
zOo[55]=function(f)return f>=80 and d(-5848)or f>=60 and d(-5849)or f>=40 and d(-306)or f>=20 and d(-7182)or d(-7183)end
zOo[56]=function(z,eN,bS)
if a.Games and a.Games[z]then return a.Games[z](eN,bS)end
bS(Z(35+E.q(eN and eN.q or 5)*10+a.rnd(30),0,100))end
zOo[57]=function(Q,z,O,bQ)if a.Law and a.Law.crime then return a.Law.crime(Q,z,O)end
local j=hU(a.st.towns[z],O,'fine','gov')
E.fx({mood=-20})a.news({'1V7','1V7'},0,bQ,a.money(j))end
zOo[58]=function(aG,gQ)a.st.min=a.st.min+aG;if gQ then S().energy=S().energy-gQ end end
zOo[59]=function(c)local n=ac(c.id);n.e=(n.e or 0)+1;n.kv,n.no=nil,nil end
zOo[60]=function(c)return a.hash(a.st.seed,K.natOf(c),971)%10+1 end
zOo[61]=function(z)return a.T(nL[z][1])end
zOo[62]=function(c,z,ap)
local lv=nL[z]if not lv or c.projects and c.projects[z]then return d(-7188)end
local iL=U.scales(c)if lv.build and not(z=='gift'and y.has(c,'heal1'))then
local V
for k,f in ipairs(c.plots)do
if f==0 or y.ownerOf(f)~=2 and y.stageOf(f)==2 and y.condOf(f)==0 then V=k;break end
end
if not V or not y.build(c,ag.by[lv.build],true,z=='coop'and 0 or 1,V)then
return d(-7189)end
c.plots[V]=y.setCond(c.plots[V],10)if a.TownArt then a.TownArt.forget()end
end
c.projects=c.projects or{}c.projects[z]=true
y.touch(c)a.Legacy.project(c,z,iL,ap)a.news({'1mM','1mM'},0,y.pair(c),lv[1])end
zOo[63]=function(c,L)local j=0
for z in pairs(c.projects)do
local lv=nL[z]if lv then j=j+(lv[L]or 0)end
end
local ck=(c.projects.untilDay or 0)-a.st.day
if ck>0 then j=j-(L=='econ'and 40 or 3)*ck//(5*336)end
return j
end
zOo[64]=function(c)local cn,jc=cB(c),jN(c).safe
if cn>=8 or jc>=9 or S().mayor==c.id then return false end
local n=a.st.civ and a.st.civ.t[c.id]return a.hash(a.st.seed,c.id*61+(n and n.e or 0),972)%60+(8-cn)*5+(8-jc)*3>=44
end
zOo[65]=function(w)local Y,o=jG(),fq();if Y then Y.susp=Z(Y.susp+w,0,100)else o.dirt=Z(o.dirt+w,0,100)end end
zOo[66]=function(z)for B,t in ipairs(fq().gw)do if t.c==z and not t.e then return t end end end
zOo[67]=function()local o=fq()local ho=o.hunt
if not ho then return 0 end
o.hunt=nil
return hU(a.st.towns[ho[4]],ho[2],'seized','gov')end
zOo[68]=function(i)local p=fq().hits[i.c];if p then p.left=N(1,p.left-6)end end
zOo[69]=function(i,c)local j=M((6+a.rnd(24))*R,N(0,c.folk))a.pay({c.id,'folk'},'hero',j,'loot')if a.rnd(4)==1 then iO('loot',c.id,60*R,{'1mY','1mY'});return a.F(d(-7203),a.money(j))end
return a.F(d(-7204),a.money(j))end
zOo[70]=function(i,c)if Ck(c)and a.rnd(2)==1 then
oZ(c);bi(c.id,4)return d(-7205)
end
end
zOo[71]=function(i)local o=fq()local ho=o.hunt
if not ho then return end
local j=M(N(0,S().cash),ho[2]//5)
a.pay('hero','world',j,'bribe')if j>=ho[2]//10 then o.hunt=nil;return a.money(j)..d(-7207)end
ho[3]=a.st.day+30
return a.money(j)..d(-7208)
end
zOo[72]=function()local j=kG();return a.F(d(-7209),a.money(j))end
zOo[73]=function(b4,av,aW,aZ)s.ask(b4,av,aW,aZ)end
zOo[74]=function(bQ)local o,b=fq(),S()o.camp=nil
local Y=o.of
if not Y then return end
o.of,b.mayor,o.run=nil,nil,a.st.day
oZ(a.st.towns[Y.c])bw(bQ,0)a.note(a.T(bQ))
end
zOo[75]=function(o,eB)local b,c=S(),a.st.towns[eB.c]o.camp,o.run=nil,a.st.day
if b.town~=eB.c then bw({'1mq','1mq'},0);return end
o.camp=eB
local ls=Z(vN(c)+a.rnd(11)-6,8,94)o.camp=nil
if ls<51 then
bi(c.id,5)bw({'1mr','1mr'},0,ls)return
end
if b.job then E.lose({'1ms','1ms'})end
oZ(c)b.mayor=c.id
o.of={c=c.id,left=48,appr=Z(ls+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}bw({'1mt','1mt'},0,ls,y.pair(c))a.Bio.mile('mayor',y.pair(c))
end
zOo[76]=function(c,d4)if not d4[5]then return true end
for z in d4[5]:gmatch('%S+')do if y.count(c,z)>0 then return true end end
return false
end
zOo[77]=function(c,Y,d4)return uD(c,d4)and lo(c)*92//100*d4[3]//100*(Y.b[d4[1]]or 100)//100 or 0 end
zOo[78]=function(c,Y)local j=0
for B,d4 in ipairs(nI)do
if uD(c,d4)then j=j+d4[4]*((Y.b[d4[1]]or 100)-100)//10 elseif d4[1]=='care'or d4[1]=='edu'then j=j-5 end
end
return j
end
zOo[79]=function(c,Y,j)local a4=j*100//N(1,c.gov)a.pay({c.id,'gov'},'hero',j,'theft')Y.took=Y.took+j
Y.susp=M(100,Y.susp+Z(6+a4*3//2,7,100))E.fx({mood=-2-a4//14})if a4>=30 then Y.appr=N(0,Y.appr-a4//5)end
bw({'1oN','1oN'},0,a.money(j))return a.T(fc:get('steal')[a4>=80 and 4 or a4>=30 and 3 or a4>=5 and 2 or 1])end
zOo[80]=function(c)local an={}for z,p in ipairs(a.st.towns)do
if p.nat~=c.nat then
local v=K.dist(c.cells[1],p.cells[1])local D=an[p.nat or 1]if not D or v<D[2]then an[p.nat or 1]={z,v}end
end
end
local F={}for B,D in pairs(an)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for g=4,#F do F[g]=nil end
return F
end
zOo[81]=function(Y,g)return Z(({66,84,78})[g]+(E.q(3)+E.q(6))*3-Y.susp*({35,20,75})[g]//100,5,95)end
zOo[82]=function(c,g)return g==1 and sD(c)*3 or g==2 and N(50*R,S().cash//6)or 0 end
zOo[83]=function(c,Y,aq,g)local b,o=S(),fq()local iv=Y.took
local p=a.st.towns[aq]gJ(M(240,a.DAY-a.st.min))a.pay('hero','world',M(b.cash,dD(c,g)),'fare')
E.fx({mood=-8})local W=a.rnd(100)<=uJ(Y,g)if W then
jt({'1oh','1oh'})bi(c.id,-60)if b.home and not b.home.own then b.home=nil end
b.town,b.seen[aq]=aq,true
if iv>0 then o.hunt={K.natOf(c),iv,a.st.day+25+a.rnd(40),c.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={K.natOf(c),iv,0,c.id}kG()jt({'1oi','1oi'})
bi(c.id,-40)end
iO(iv>0 and'embezzle'or'flight',c.id,W and iv or 0,iv>0 and{'1oj','1oj'}or{'1ok','1ok'})s.home('place')if not W then return a.T(fc:get('way')[g][3])end
return a.F(d(-7343),y.name(p),K.natName(K.natOf(p)))end
zOo[84]=function(o,Y,b)local q=a.st
local c=q.towns[Y.c]local fF,hl={c.id,'gov'},{c.id,'folk'}for g,i in pairs(Y.acts or{})do i[2]=i[2]-1;if i[2]<=0 then Y.acts[g]=nil;y.touch(c)end end
local v=0
for B,d4 in ipairs(nI)do v=v-(vc(c,Y,d4)-vc(c,{b={}},d4))end
if v>0 then a.pay(hl,fF,M(v,N(0,c.folk)),'tax')elseif v<0 then a.pay(fF,hl,M(-v,N(0,c.gov)),'services')end
if Y.debt>0 then
local j=M(Y.dw,Y.debt,N(0,c.gov))a.pay(fF,'world',j,'loan');Y.debt=Y.debt-(j>0 and j or Y.dw)if Y.debt<0 then Y.debt=0 end
end
local i=Y.tax>=16 and-5 or Y.tax>=13 and-2 or Y.tax<=6 and 2 or 0
Y.acc=Y.acc+yn(c,Y)i=i+Y.acc//10;Y.acc=Y.acc%10
if Y.appr>65 then i=i-1 end
if b.town~=Y.c then Y.away=Y.away+1;if Y.away>=2 then i=i-4 end else Y.away=0 end
Y.susp=N(0,Y.susp-1)
if Y.susp>8 and a.rnd(100)<=Y.susp//3+M(10,Y.took*20//lo(c))then
local iv=Y.took
if b.town==Y.c or K.natOf(E.town())==K.natOf(c)then
o.hunt={K.natOf(c),iv,0,c.id}if not a.Law then kG()end
elseif iv>0 then o.hunt={K.natOf(c),iv,q.day+25+a.rnd(40),c.id}end
jt({'1p3','1p3'})iO(iv>0 and'embezzle'or'corrupt',c.id,iv,iv>0 and{'1oj','1oj'}or{'1p2','1p2'})return
end
if q.day>=Y.next and b.town==Y.c then
local dh=o.ms or 0
if dh==32767 then dh=0 end
local k=a.rnd(15)while dh>>(k-1)&1==1 do k=k%15+1 end
if ak.push('m'..k,{c=Y.c})then o.ms,Y.next=dh|1<<(k-1),q.day+(q.detail==3 and 14 or 28)+a.rnd(21)end
end
if c.gov<lo(c)//4 then
i=i-6
bw({'1p4','1p4'},0,a.money(c.gov))
else
local be=a.rnd(100)if be<=8 then i=i-4;bw({'1p5','1p5'},0)elseif be>=92 then
local j=bv(c,130)a.pay('world',fF,j,'fair');i=i+3
bw({'1p6','1p6'},0,a.money(j))
end
end
Y.appr=Z(Y.appr+i,0,100)if Y.appr<22 then jt({'1p7','1p7'});return end
a.pay(fF,'hero',M(sD(c),N(0,c.gov)),'wages')Y.left=Y.left-1
if Y.left>0 then return end
local ls=Z(Y.appr*82//100+8-Y.susp//4+a.rnd(9)-5,5,92)Y.terms=Y.terms+1
if Y.terms>=3 then jt({'1p8','1p8'})
elseif ls>=51 then Y.left=48;bw({'1p9','1p9'},0,ls)else jt({'1pA','1pA'})end
end
zOo[85]=function(o,b,u)local q=a.st
local c=q.towns[u.c]local v=aM:get(u.k)local ba=b.town==c.id and not b.jail
local bL=y.pop(c)
o.hits[c.id]={k=u.k,y=a.year(),n=bL,left=v[3]}y.leave(c,bL*(100-v[4])//100)local jx=false
for k=1,#c.plots do
local f=c.plots[k]local g=ag.list[f&63]if g and y.stageOf(f)==0 then
local n=a.hash(q.seed,q.day,c.id*1000+k,772)%100
local ce=y.ownerOf(f)==2 or b.home and b.home.town==c.id and b.home.plot==k or b.job and b.job.town==c.id and b.job.plot==k
if ce then jx=y.ownerOf(f)==2 or jx;c.plots[k]=y.setCond(f,N(1,y.condOf(f)-3-n%4))elseif n<25 and g.id~='townhall'and(y.scan(c).n[f&63]or 0)>1 then
y.close(c,k,'doom')if n<9 then c.plots[k]=y.setCond(c.plots[k],0)end
else c.plots[k]=y.setCond(f,N(1,y.condOf(f)-1-n%3))end
end
end
y.touch(c)bw({'1pC','1pC'},0,v[1],y.pair(c))
if jx then bw({'1pD','1pD'},0,y.pair(c))end
if not ba then return end
if o.warn then o.warn=nil;bi(c.id,15)end
if not(o.keep and q.day-o.keep<15)then
local j=M(b.cash//5,150*R)
if j>0 then a.pay('hero',{c.id,'folk'},j,'lost');bw({'1pE','1pE'},0,a.money(j))end
end
if a.rnd(100)<=v[5]then E.fx({health=-M(b.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then b.health=0;b.hurt={doom=100};return end
ak.push('doom',{c=c.id,k=u.k})end
zOo[86]=function(t)local q,b=a.st,S()local c=q.towns[t.c]local r=fU:get(t.k)t.e=a.year()if t.k=='rail'then
for B,n in ipairs(K.roadsOf(c.id))do
if n[4]~=1 and y.rail(q.towns[n[1]==c.id and n[2]or n[1]])then n[4]=1;break end
end
K.nets=nil;K.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
y.touch(c)if t.me>=25 then
t.nm=true
bi(c.id,25);E.fx({mood=20})bw({'1pH','1pH'},0,r[1],y.pair(c))end
bw({'1pI','1pI'},0,r[1],y.pair(c),r[3])
if b.town==c.id and not b.jail and not b.army then ak.push('gwo',{c=c.id,w=t.k})end
end
zOo[87]=function(t)return fU:get(t.k)[2]*bv(a.st.towns[t.c],100)//1500 end
zOo[88]=function(g)local r=fU:get(g)local l=a.T(r[3])..'. '..a.F(d(-7383),'+'..r[6])if r[7]then l=l..' '..a.F(d(-7384),a.T(D7[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if g=='rail'then l=l..' '..d(-7385)end
return l
end
zOo[89]=function()local o=fq()o.pop={}for z,c in ipairs(a.st.towns)do o.pop[z]=y.pop(c)end
end
zOo[90]=function(c)local n=ac(c.id);local t=a.hash(a.st.seed,c.id*59+(n.e or 0),974)%100;return t<45 and 1 or t<80 and 2 or 3 end
end
do
local A2,Aw,B2,E,G,K,M,N,R,S,Z,a,aK,aM,ag,ah,ak,d,dL,dt,e2,eJ,ek,fX,fp,jA,mH,p,rE,s,s2,sa,ti,v6,wj,x0,x9,y,yf,yp=Sim.coldEnv[6951]()
zOo[91]=function(bQ,i,e)if a.Press then a.Press.note('law',bQ,0,i,e)else a.news(bQ,0,i,e)end
a.note(ah(G(bQ),G(i),G(e)))end
zOo[92]=function(z,i,bS)local ia=a.Games and a.Games[z]
if ia then return ia(i,bS)end
bS(Z(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
zOo[93]=function(j)return j<8 and d(-7886)or j<20 and d(-7887)or j<40 and d(-7888)
or j<60 and d(-7889)or d(-7890)end
zOo[94]=function(eP)local l=''for k,z in ipairs(eP)do local j=G(aM:get(z)[1]);l=k==1 and j or l..', '..a.lower(j)end
return l
end
zOo[95]=function(bq,ba,Q)local an,b1,c9
for B,c in ipairs(a.st.towns)do
if K.natOf(c)==bq then
if c.cap then b1=c end
if ag.by[Q]and y.count(c,Q)>0 then
local v=K.dist(c.cells[1],ba.cells[1])if not c9 or v<c9 then an,c9=c,v end
end
end
end
return an or b1 or ba
end
zOo[96]=function(aI,Q,ee,ck,cQ,O)a.Story.court()local xT=a.st.hero;xT.cases=(xT.cases or 0)+1
a.Self.mark('crook',ck and ck>=30 and 2 or 1)local q,cn=a.st,dL()local g=aM:get(Q)if not g then Q='theft';g=aM:get(Q)end
local c=q.towns[aI]or E.town()ck=N(ck or 0,g[2])*(4+M(4,cn.terms))//4
if(cn.prob or 0)>q.day then ck=ck+N(10,ck//4);cn.prob=nil end
local bq,aE=K.natOf(c),nil
for B,o in ipairs(cn.cs)do if o.nat==bq then aE=o end end
if aE then
local bx
for B,z in ipairs(aE.ch)do bx=bx or z==Q end
if not bx then aE.ch[#aE.ch+1]=Q end
aE.fine=M(1000000000,aE.fine+ee)aE.days=M(60000,N(aE.days,ck)+M(aE.days,ck)//2)else
aE={nat=bq,town=c.id,court=v6(bq,c,'court').id,ch={Q},due=q.day+(cQ or 3),fine=ee,days=ck,sum=0}cn.cs[#cn.cs+1]=aE
end
aE.sum=M(500000000,aE.sum+(O or 0))if g[3]==1 then aE.kills=(aE.kills or 0)+1 end
if g[3]==2 and a.Army and a.Army.war and a.Army.war()then aE.war=1 end
return aE
end
zOo[97]=function(Q,aI,O,h5)local q=a.st
local b=q and q.hero
if not b or b.dead then return false end
local c=q.towns[aI]or E.town()O=M(O or 0,500000000)if not h5 and a.rnd(100)>s2(c)then return false end
local aE=fp.open(c.id,Q,O>0 and O*2 or 60*R,Q=='treasury'and wj(c,O)or 0,3,Q=='treasury'and O or 0)
if Q=='treasury'and O//2>=c.gov//3+O//3 then aE.grand=1 end
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=N(0,f.rel-18)end end
aK({'1xV','1xV'},(aM:get(Q)or aM:get('theft'))[1])
return true
end
zOo[98]=function(aE)local g,f5=100,aE.speech
if aE.lawyer then g=aE.lawyer==2 and 60 or 78 end
if f5 then g=g*(f5>=26 and 60 or f5>=16 and 75 or f5>0 and 88 or 110)//100 end
if aE.plea then g=g*(aE.plea=='back'and 55 or 70)//100 end
g=g*(100-a.Self.regard(a.st.towns[aE.town])*7)//100
g=g*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return g
end
zOo[99]=function(aE,cB)local j=aE.kills or 0
return cB.death and(j>=2 or cB.harsh>=2 and(j>=1 or aE.war==1)or cB.harsh==3 and aE.grand==1)or false
end
zOo[100]=function(aE)local cB=fp.code(aE.nat)local v,j=aE.days*cB.k//10*B2(aE)//100,aE.kills or 0
local e=v*5//4
return M(v*3//4,cB.top),M(e,cB.top),yp(aE,cB)and'death'or(e>cB.top or j>=1)and cB.life and(e>cB.top or j>=2 or cB.harsh>=2)and'life'or nil
end
zOo[101]=function(ck,aN,oA,gu)return(aN+M(ck,25*ek)*oA//100+2)//5*5*R*(gu and 4 or 1)end
zOo[102]=function(aE)local cn=dL()local j=Z(6+p(4)*6+p(5)*6+rE(aE.town)//5+(aE.lawyer and 22 or 0)+(aE.speech or 0)+(cn.lore>=50 and 15 or 0)-7*M(4,cn.terms),2,75)if aE.plea then return 0 end
return(j+(aE.lawyer==2 and 10 or 0))*(aE.days>10*ek and 45 or aE.days>2*ek and 65 or aE.days>200 and 85 or 100)//100
end
zOo[103]=function(C)if C.kill then return d(-7904)..N(0,C.kill-a.st.day)end
if C.kind=='life'then return d(-7905)..eJ(C.served)end
return d(-7906)..eJ(C.left)..d(-1576)..eJ(N(C.total,C.left+C.served))
end
zOo[104]=function(aE,ck,Q)local q,b,cn=a.st,S(),dL()local ba,aa=E.town(),a.st.day
b.traits=b.traits or{}b.traits.record,b.traits.recDay,b.shame=true,aa,ba.id
if b.job then E.lose({'1xZ','1xZ'})end
local C={left=ck,total=ck,served=0,kind=Q,kills=aE.kills,ch=aE.ch,nat=aE.nat,day=aa,act=1,resp=15,guard=50,dig=0,asked=-99,next=aa+8+a.rnd(4),kill=Q=='death'and aa+90+a.rnd(60)or nil}if ck>7 then
local aq=v6(aE.nat,ba,'prison')if aq~=ba then
C.from,b.town,b.seen[aq.id]=ba.id,aq.id,true
aK({'1xa','1xa'},y.pair(aq))end
if b.fame then for z,x in pairs(b.fame)do if x>0 then b.fame[z]=x*45//100 end end end
for B,f in ipairs(b.pp)do if f.rel then f.rel=N(5,f.rel*3//4)end end
if b.mayor then
a.Civic.fall({'1xb','1xb'})b.mayor=nil
end
if b.home and b.home.rent then b.home=nil end
end
cn.terms=cn.terms+1
q.scenes={}b.jail=C
ak.push('lawsaid',{s=Q or ck})if cn.terms<=2 then ak.push('jail',{k=cn.terms==2 and'back'or'first'})else C.next=aa+3 end
end
zOo[105]=function(Q,ck)jA({nat=sa(),ch={aM:get(Q)and Q or'debt'}},ck)end
zOo[106]=function(C,j,bQ,i)C.kind,C.kill=nil,nil
C.total,C.left=C.served+j,N(1,j)aK(bQ,i)end
zOo[107]=function(C)if C.kind=='death'then return ti end
if C.kind=='life'then return fp.code(C.nat).board end
return C.total*(C.total>8*ek and 66 or 50)//100
end
zOo[108]=function(C)return Z(C.guard-10+p(5)*4+dL().lore//6-dL().terms*8-(C.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
zOo[109]=function(C,gu)return Z(14+fp.code(C.nat).indep*3+(gu and 22 or 0)+p(4)*4,5,80)end
zOo[110]=function(C)local b=S()return Z(6+C.served*3//ek+rE(b.town)//8+(C.guard-50)//5+(b.vet and 8 or 0)-(C.kills or 0)*8+(b.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
zOo[111]=function()local C,aa=S().jail,a.st.day
local ep=yf(C)-C.served
if ep>0 then return a.note(C.kind=='death'and d(-7910)or a.dot(d(-7911)..eJ(ep)))end
if aa-C.asked<14 then return a.note(d(-7912))end
C.asked=aa
if a.rnd(100)<=A2(C)then
C.left,C.kind,C.kill=1,nil,nil
a.note(d(-7913))else a.note(d(-7914))end
end
zOo[112]=function(C,gu)local cB=fp.code(C.nat)a.pay('hero',{v6(C.nat,E.town(),'court').id,'biz'},e2(C.total,60,15,gu),'lawyer')C.app=1
if a.rnd(100)>x0(C,gu)then return aK({'1xh','1xh'})end
if C.kind=='death'and cB.life then
C.kind,C.kill='life',nil
aK({'1xi','1xi'})elseif C.kind then dt(C,cB.top*4//5,{'1xj','1xj'},eJ(cB.top*4//5))
else
local v=N(1,C.left*(45+a.rnd(30))//100)dt(C,v,{'1xk','1xk'},eJ(v))end
end
zOo[113]=function(C)C.beg=a.st.day
if a.rnd(100)>x9(C)then return a.note(d(-7919))end
if C.kind=='death'then
C.kind,C.kill='life',nil
aK({'1xm','1xm'})elseif C.kind=='life'then dt(C,15*ek,{'1xn','1xn'})
else dt(C,N(1,C.left//2),{'1xo','1xo'})end
end
zOo[114]=function()local b=S()local C=b.jail
fX('escape',{q=3,q2=6,plus=C.resp//10},function(bI)if bI>=50 then
local fP=C.kind and 25*ek or C.left
b.jail=nil
fp.open(b.town,'escape',200*R,M(25*ek,fP)+40+M(ek,fP//4),10).kills=C.kills
aK({'1xp','1xp'})s.home('place')else
local ad=N(25,M(C.total,9000)//10)
C.dig,C.guard=20,N(0,C.guard-30)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
b.health=N(8,b.health-10)aK({'1xq','1xq'},eJ(ad))s.back()end
end)end
zOo[115]=function(aE)local q,b,cn=a.st,S(),dL()
local cB,l=fp.code(aE.nat),B2(aE)if a.rnd(100)<=Aw(aE)then
return aK({'1xr','1xr'},mH(aE.ch))
end
local v,j=aE.days*cB.k//10*l//100*(75+a.rnd(50))//100,aE.kills or 0
if yp(aE,cB)and a.rnd(100)<=(cB.harsh==3 and 60 or 35)*l//100+(j>=2 and 20 or 0)then
jA(aE,ti,'death')return aK({'1xs','1xs'})
end
if cB.life and(v>cB.top or a.rnd(100)<=(j>=2 and 50 or j==1 and(cB.harsh==3 and 35 or cB.harsh==2 and 14 or 0)or 0)*l//100)then
jA(aE,ti,'life')return aK({'1xt','1xt'})end
v=M(v,cB.top)if not cn.prob and cn.terms==0 and not(b.traits and b.traits.record)and v<=90 and b.cash<aE.fine then
cn.prob=q.day+ek//2
return aK({'1xu','1xu'})elseif b.cash>=aE.fine and v<=21 or aE.lawyer and v<=120 and a.hash(q.seed,aE.town,q.day)%10<cB.indep then
local O=M(b.cash,v<=21 and aE.fine or aE.fine+v*4*R)a.pay('hero',{aE.town,'gov'},O,'fine')return aK({'1xv','1xv'},a.money(O))end
jA(aE,N(1,v))aK({'1xw','1xw'},eJ(v))
end
end
Sim.ov=zOo error('',0)
