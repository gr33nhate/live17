local zOo={}
do
local Al,Cs,Db,Df,E,FK,G,HC,HW,M,P,S,V,W,Z,a,aA,aB,aC,aJ,aL,aS,aa,ac,ag,ah,aj,ak,at,b2,b5,bD,bf,bg,bk,cH,cj,ck,ctx,d,d9,dI,dP,eU,ed,g0,gS,hI,im,jV,kB,l5,mi,nZ,pA,q,qX,qy,qz,s,sI,sc,uZ,y=Sim.coldEnv[6948]()
zOo[1]=function(c,j)
local m=kB(c,j)local l=a.st.biz
local x=m>0 and l and l.f[c.id*1000+j]local g=x and ck(c,j)return g and m*aC.pct(c,j,x,g)//100 or m
end
zOo[2]=function(c,j)return P(100,kB(c,j)*4)end
zOo[3]=function(c,j,bT)return P(5,kB(c,j)*bT//20)end
zOo[4]=function(i)return i.fr or i.p and bD(i.b or 0,i.p)end
zOo[5]=function(l,i,N)local p=aA(i)l=a.Story.sums(l:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(l:gsub('{(%a)}',function(o)if o=='n'then return p and aa.name(p)or''end
if o=='m'then return at(i.v or 0)end
if o=='b'then return i.b and b2(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return at(o=='s'and N or o=='c'and i.c or 0)end))end
zOo[6]=function(i)local o={}if i.b then
local c,j,g,x=Z(i.b)o.t,o.i,o.f=c,j,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=ed(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
zOo[7]=function(X,i,o)return X=='a'and(i.v or 0)or X=='c'and o.i and y.price(o.t,o.i)or o.i and aL(o.t,o.i)or 100
end
zOo[8]=function(h,o)local p,n=E.q(h[1]),o.r
local k=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and n then k=k-5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0)end
return W(k,8,92)end
zOo[9]=function(by,o)local n,x,k=o.r,o.f,a.rnd(100)if type(by)=='number'then return o.i and y.condOf(o.t.plots[o.i])>=by end
if by=='sh'then return k<=W((n and n.sh or 50)+E.q(4)*3+5,10,90)end
if by=='t1'then return n and n.t==1 or k<=eU({5,10},o)end
if by=='back'then return not n or n.t~=2 or a.rnd(3)==1 end
if by=='paper'then return nZ('tn')~=nil end
return k<=W(33+(x and x.r or 50)//2+E.q(4)*3,10,90)
end
zOo[10]=function(o,k,F)local x,c=o.f,o.t
local zL=k-x.dp*Cs(x)//100
if zL>0 and not d9(zL,{c.id,'folk'},true)then
d9(S().cash,{c.id,'folk'})bf(c.id,-35)c.plots[o.i]=c.plots[o.i]&~(3<<16)
y.touch(c)q().f[c.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
x.dp,x.tr=P(0,x.dp-k),M(95,x.tr+14)F[#F+1]=cj(G(ak:get(63)[1]),{},k)end
zOo[11]=function(rB)for B,f in ipairs(S().pp)do if rB and f.n==rB.n and f.s==rB.s and f.f==rB.f then return f end end
end
zOo[12]=function(h,i,o,F,ph)local b,x,n,p,_=S(),o.f,o.r,o.q,g0()local bx,l={o.t.id,'biz'},q()local k=h.pay or h.get
if k then
k=k*qX(h.of,i,o)//100
if h.pay then k=d9(k,bx,not ph);if not k then return end else k=b5(bx,k)end
o.sum=k
end
k=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*y.price(o.t,o.i)//100
if k then
local t={o.t.id,h.capa and'gov'or'folk'}if k<0 then k=d9(-k,t,not ph);if not k then return end else k=b5(h.capa and t or bx,k)end
o.sum=k
end
if h.cash then if h.cash>0 then b5(bx,h.cash*40)elseif not d9(-h.cash*40,bx,not ph)then return end end
if h.buy or h.addm then
k=(i.v or 0)*(h.buy or 100)//100
if h.buy and#l.sk>=4 then a.note(d(-6718));return end
if not d9(k,bx,true)then return end
if h.buy then
l.sk[#l.sk+1]={id=l.id,fr=i.fr,x=i.x,p=k,v=k,pc=h.buy==100 and 50 or 25,q=W((i.q or 50)+(h.qa or 0),5,95),t=_+168,dv=0,d=_,town=o.t.id}l.id=l.id+1
elseif p then p.p,p.v,p.q=p.p+k,p.v+k*19//20,M(80,p.q+5)end
end
if h.sellq and p then o.sum=b5(bx,(i.v or 0)*h.sellq//100);table.remove(l.sk,select(2,ed(l.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=W(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then l.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=eU({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=_+1}end
local f=FK(i.fr)if f and(h.rel or h.buy)then f.rel=W(f.rel+(h.rel or 10),0,100)end
if n then
n.sh=W(n.sh+(h.sh or 0),5,95)n.s=W(h.stto or n.s+(h.st or 0),5,95)n.k=(n.k or 0)+(h.k or 0)if h.mode then n.m,n.u,n.mine=h.mode,_+h.w*7,h.mine end
if h.bonus then n.b,n.bw=h.bonus[1],h.bonus[2]end
if h.owe then n.owe,n.due=(o.sum or 0)*6//5,_+180 end
if h.back then o.sum=b5(bx,n.owe or 0)end
if h.back~=nil then n.owe,n.due=nil,nil end
if h.gone then n.m,n.u,n.sh,n.owe='gone',_+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=P(x.m,h.mgr),n and n.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=W(x.r+(h.nm or 0),3,100)if x.tr then x.tr=W(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then f=o.t.plots[o.i];o.t.plots[o.i]=y.setCond(f,W(y.condOf(f)+h.cond,1,10));y.touch(o.t)end
if h.btr then local e=nZ('bl');if e then e.tr=W(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,Db[i.k]or'illegal',P(400,qX(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=b5(bx,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);y.touch(o.t)l.f[i.b]=nil
end
if h.yes then F[#F+1]=cj(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=cj(G(h.s),i,o.sum)end
if h.run and x then sc(o,(i.v or 0)*h.run//100,F)end
if h.suit then aS(33,{b=i.b,p=a.rnd(900),v=qX(nil,i,o)*3},true)end
local Y
if h.try then Y=a.rnd(100)<=eU(h.try,o)elseif h.pc then Y=a.rnd(100)<=h.pc elseif h.on then Y=bk(h.on,o)end
local m=Y~=nil and(Y and h.ok or h.bad)return not m or dI(m,i,o,F,true)
end
zOo[13]=function(i,k)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-6719)end
local F={}return dI(ak:get(i.k).o[k][2],i,o,F)and table.concat(F,' ')
end
zOo[14]=function(h)return type(h)~='table'or not h.law and uZ(h.ok)and uZ(h.bad)end
zOo[15]=function(i,k)local D=ak:get(i.k).o[k]if D[2].pay then i.c=D[2].pay*qX(D[2].of,i,ctx(i))//100 end
local l=cj(G(D[1]),i)if not uZ(D[2])and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end
zOo[16]=function(B,k)
local u=a.st.scenes and a.st.scenes[1]return u and u.id=='bz'and ak:get(u.a.k).o[k]and mi[k]or nil
end
zOo[17]=function(g,i,I5)local l=q()local aw=g>11 and g<22
if not I5 and(g0()<l.nx or aj.waiting()>0 or aw and not a.fresh('bz'..g,4))then return end
i.k=g
if aj.push('bz',i)then
if aw then a.fresh('bz'..g,0,true)end
l.nx=g0()+21;return true
end
end
zOo[18]=function(n)return n.s>=75 and d(-6722)or n.s>=50 and d(-6723)or n.s>=28 and d(-6724)or d(-6725)end
zOo[19]=function(x,n,c,j)local i=44+(54-n.s)*3//5+(y.condOf(c.plots[j])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(n.bw and n.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if n.m=='war'then i=i+(n.mine and 20 or-14)end
return W(i,5,95)end
zOo[20]=function(n)local L={}if n.owe and g0()>=n.due then return 10 end
if n.s<=12 then return 9 end
if n.m~='war'then L[1]=2;if n.t==4 then L[2]=2 end end
L[#L+1]=3;L[#L+1]=5
if(n.k or 0)<2 and n.t~=1 then L[#L+1]=6 end
if not n.m and n.t~=4 then L[#L+1]=4 end
if n.s>=60 and n.sh<45 then L[#L+1]=7 end
if a.rnd(4)==1 then L[#L+1]=8 end
for k=#L,1,-1 do if L[k]==n.last then table.remove(L,k)end end
return L[a.rnd(#L)]end
zOo[21]=function(k,K,n)local l,p=ak:get(62)[k],bD(K,n.p)local function eZ(w)return(w:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({eZ(l[1]),eZ(l[2])},0,y.pair((im(K))),aa.pairs(p))end
zOo[22]=function(K,x,c,j)local n,_=x.rv,g0()if not n or n.m=='gone'and _>=n.u then
if x.ag<8 then return end
local dS=n and(n.old or 0)+1 or 0
n={p=500+dS*7+a.rnd(400),t=a.rnd(4),s=W(26+a.rnd(30)+dS*8,20,85),sh=50,l=_,d=-99,old=dS}
x.rv=n
return aS(1,{b=K,p=n.p},true)end
if n.m=='gone'then return end
if n.bw then n.bw=n.bw>1 and n.bw-1 or nil end
n.sh=W(n.sh+W((HC(x,n,c,j)-n.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then n.s=W(n.s+(50-n.sh)//40+(n.m=='war'and-2 or 0)+(n.s<45 and 1 or n.s>78 and-1 or 0),5,95)end
local k
if n.m=='war'and _>=n.u then k=1 end
if n.m=='pact'then
if a.rnd(1000)<=11 then
k,n.sh=2,W(n.sh-4,5,95)if a.Law then a.Law.open(c.id,'illegal',aL(c,j)*9//10,nil,3)end
elseif n.t==2 and a.rnd(100)<=2 then k,n.sh=3,W(n.sh-12,5,95)elseif _>=n.u then k=4 end
end
if k then n.m,n.mine=nil,nil;aJ(k,K,n)end
if _-(n.l or 0)>(n.s<=12 and 14 or 84)and a.rnd(5)==1 then
local g=l5(n)if g and aS(g,{b=K,p=n.p,v=g==7 and y.price(c,j)*(80+n.s//2)//100 or n.owe})then n.l,n.last=_,g end
end
end
zOo[23]=function(K,x,c,j,g)
local b,_,l=S(),g0(),q()x.ag=x.ag+1
x.w=y.yield(c,j)for B,k in ipairs{'bo','dl','id'}do if x[k]then x[k]=x[k]>1 and x[k]-1 or nil end end
if y.stageOf(c.plots[j])~=0 then return end
if x.m>0 then
local k=Al(c,j,x.m)if b.cash>=k then aB('hero',{c.id,'folk'},k,'wages')
else x.m,x.mp=0,nil;a.news({'1f6','1f6'},0,y.pair(c))end
end
if jV[g.id]then
local c2=sI(c,x.k,x.o)x.sm=x.was==x.o and M(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=W(x.r+(c2==0 and-2 or c2-1),5,(b.town==c.id or x.m>0)and 100 or P(45,x.r-2))if b.town==c.id and a.rnd(4)==1 then aS(15+a.rnd(7),{b=K})end
end
local b_,sd=y.price(c,j)if x.bl then
local as=M(b_*(60+x.tr*85//100)//100,P(0,c.folk)*2)x.dp=P(0,x.dp+(as-x.dp)*(as>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=W(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>b_//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aS(23,{b=K,v=x.dp*(30+a.rnd(30))//100},true)end
sd=23
end
if x.tn then
local as=(y.pop(c)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=P(50,x.cc+(as-x.cc)//12)local h8=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(h8>x.r and 1 or h8<x.r and-1 or 0)end
if x.ag%8==0 then bf(c.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aS(33,{b=K,p=a.rnd(900),v=aL(c,j)*3})end
sd=33
end
if g.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aS(12+a.rnd(3),{b=K})end
if g.id~='bank'and g.id~='paper'then HW(K,x,c,j)end
if sd and _-(l.mg or-99)>=70 and a.rnd(5)==1 and aS(sd+a.rnd(3),{b=K,p=a.rnd(900),v=b_*12//100})then l.mg=_ end
end
zOo[24]=function(c,Q)local g=ag.list[Q]local dy,ap=y.land(c),y.cost(c,g)if dP(ap+dy)then return end
local j=y.build(c,Q,false,2)if not j then return a.note(d(-838))end
aB('hero',{c.id,'gov'},dy,'land');aB('hero',{c.id,'biz'},ap,'build')ac(c.id*1000+j)a.Legacy.site(c,j,g)a.note(ah(d(-6729),
G(ak:get(50)[ap<30000 and 1 or ap<150000 and 2 or 3][bg(c.id,j,86)%5+1]),ag.weeks(g)))end
zOo[25]=function(K,bU)
local c,j,g,x=Z(K)if not x or not pA(c)then return end
local d0=type(bU)=='number'and ak:get(48)[bU]if not d9(d0 and a.px(ag.cost(g))*d0[4]//100 or a.px(ag.cost(g))*(bU=='lv'and 30 or 15)//100*x[bU],{c.id,'biz'},true)then return end
if d0 then x.rm=x.rm..d0[1]else x[bU]=x[bU]+1 end
local f=c.plots[j];c.plots[j]=y.setCond(f,M(10,y.condOf(f)+1));y.touch(c)a.note(d(-6733))return true
end
zOo[26]=function(o)local k=qy[o];local d0=k and ak:get(48)[k];return d0 and(Df[d0[1]]or's')end
zOo[27]=function(o)local k=qy[o];local d0=k and ak:get(48)[k];return d0 and{G(d0[2]),d0[3]and a.cap(G(d0[3]))..'.'or d(-6734)}end
zOo[28]=function(o,g)local k=qy[o];local d0=k and ak:get(48)[k];return d0 and a.px(ag.cost(g))*d0[4]//100 or 0 end
zOo[29]=function(c,j)local K=aC.of(c,j)if not K then return''end
local x,F=q().f[K],{}for o in x.rm:gmatch('.')do for k,d0 in ipairs(ak:get(48))do if d0[1]==o then F[#F+1]=qz:sub(k,k);break end end end
return string.rep(ck(c,j).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
zOo[30]=function(c,j)local K=aC.of(c,j)if not K then return end
local B,B,g,x=Z(K)local gJ,ap,F=g.cat=='prod',a.px(ag.cost(g)),{}if x.lv<(gJ and 3 or 4)then F[1]={gJ and'Y'or'A',gJ and d(-6735)or d(-6736),at(ap*3//10*x.lv),function()return hI(K,'lv')end}end
for k,d0 in ipairs(ak:get(48))do
local cL=select(2,x.rm:gsub(d0[1],''))if(d0[5]==3 or d0[5]==(gJ and 1 or 2))and y.pop(c)>=(d0[7]or 0)and a.year()>=(d0[8]or 0)and cL<d0[6]and#x.rm<2+g.jobs//10 then
F[#F+1]={qz:sub(k,k),G(d0[2]),at(ap*d0[4]//100),function()return hI(K,k)end}
end
end
return F
end
zOo[31]=function(K,by)local c,j,g=Z(K)if not g or not pA(c)then return end
local f=c.plots[j]if not by and(y.condOf(f)<2 and not a.note(d(-6737))or not d9(a.px(ag.cost(g))//20,{c.id,'biz'},true))then return end
c.plots[j]=f&~(255<<8|3<<6)|(by and 2<<6 or 0)y.touch(c)a.note(by and d(-6738)or d(-6739))end
zOo[32]=function(K)local c,B,g,x=Z(K)local b=S()if not x or not pA(c)or cH(120)then return end
if x.sd==g0()or b.energy<20 then return a.note(d(-6740))end
a.st.min=a.st.min+120
x.sd=g0();b.energy=b.energy-12;x.r=M(100,x.r+3)local e=1
for D=2,4 do if sI(c,x.k,D)>sI(c,x.k,e)then e=D end end
x.hm,x.ho=gS(),e
a.note(d(-6741)..a.lower(G(ak:get(jV[g.id])[e]))..'.')end
zOo[33]=function(K,k,nO)local c,j,B,x=Z(K)local so=K
if nO then so=select(2,nZ('rv'))end
local n=so and q().f[so].rv
if not x or cH(nO and 120 or 90)or not nO and(not n or not pA(c))then return end
local h,F=ak:get(nO and 37 or 11)[k],{}if not dI(h[2],{b=K,rb=so,p=n and n.p},{t=c,i=j,f=x,r=n},F)then return end
a.st.min=a.st.min+(nO and 120 or 90)if nO then x.cd=g0()else n.d=g0()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
zOo[34]=function(K,k)local c,j,B,x=Z(K)local n=x and x.rv
if not n or not pA(c)or dP(k)or cH(60)then return end
a.st.min=a.st.min+60
n.d=g0()local p,i,cc=k*100//P(1,aL(c,j)*(25+n.s)//10*(n.t==2 and 125 or n.t==3 and 95 or n.t==4 and 120 or 100)//100*P(70,100-6*(n.k or 0))//100),{b=K,p=n.p},ak:get(12)if p>=100 then
aB('hero',{c.id,'biz'},k,'biz')n.m,n.u,n.sh,n.owe='gone',g0()+(130+a.rnd(80))*7,80,nil
bf(c.id,4)return a.note(cj(G(cc[2]),i))end
if p<40 then n.k=(n.k or 0)-1 end
a.note(cj(G(n.t==4 and cc[1]or p>=75 and cc[3]or p>=40 and cc[4]or cc[5]),i))end
zOo[35]=function(O,z)local h,k=ed(O,z)if not h then return end
a.note(d(-6742)..at(b5({h.town,'biz'},h.v*85//100))..'.')
table.remove(O,k)end
zOo[36]=function(K)local c,j=im(K)local Y,am=V.run(V.by.sell,nil,j)if not Y then return a.note(am)end
q().f[K]=nil
s.back()end
zOo[37]=function(e,O,x,K,ad)local t={'g'}for k,f in ipairs(O)do local w=k+(ad or 0);t[k+1]={G(f),function()x[K]=w end,x[K]==w}end
e[#e+1]=t
end
zOo[38]=function()return{{'h',d(-6743)},{'t',d(-6744)}}end
end
do
local BW,DI,E,J,M,P,R,S,U,W,a,aK,ac,ag,aj,bf,bs,bt,cB,d,dx,e3,fP,fj,gG,hN,iG,jA,jH,jo,kx,ld,nw,nz,oK,s,st,u1,us,uy,vA,x6,y=Sim.coldEnv[6949]()
zOo[39]=function(c,k,aR)a.pay(c.biz>=k and{c.id,'biz'}or'world','hero',k,aR or'gift')end
zOo[40]=function(c,k,aR,aA)k=M(k,P(0,S().cash));a.pay('hero',{c.id,aA or'folk'},k,aR or'gift');return k end
zOo[41]=function(f)return f>=80 and d(-5848)or f>=60 and d(-5849)or f>=40 and d(-306)or f>=20 and d(-7182)or d(-7183)end
zOo[42]=function(z,eF,bQ)
if a.Games and a.Games[z]then return a.Games[z](eF,bQ)end
bQ(W(35+E.q(eF and eF.q or 5)*10+a.rnd(30),0,100))end
zOo[43]=function(Q,z,N,bN)if a.Law and a.Law.crime then return a.Law.crime(Q,z,N)end
local k=hN(a.st.towns[z],N,'fine','gov')
E.fx({mood=-20})a.news({'1V7','1V7'},0,bN,a.money(k))end
zOo[44]=function(aF,fy)a.st.min=a.st.min+aF;if fy then S().energy=S().energy-fy end end
zOo[45]=function(c)local n=ac(c.id);n.e=(n.e or 0)+1;n.kv,n.no=nil,nil end
zOo[46]=function(c)return a.hash(a.st.seed,J.natOf(c),971)%10+1 end
zOo[47]=function(z)return a.T(nz[z][1])end
zOo[48]=function(c,z,ap)
local lk=nz[z]if not lk or c.projects and c.projects[z]then return d(-7188)end
local iD=U.scales(c)if lk.build and not(z=='gift'and y.has(c,'heal1'))then
local Z
for j,f in ipairs(c.plots)do
if f==0 or y.ownerOf(f)~=2 and y.stageOf(f)==2 and y.condOf(f)==0 then Z=j;break end
end
if not Z or not y.build(c,ag.by[lk.build],true,z=='coop'and 0 or 1,Z)then
return d(-7189)end
c.plots[Z]=y.setCond(c.plots[Z],10)if a.TownArt then a.TownArt.forget()end
end
c.projects=c.projects or{}c.projects[z]=true
y.touch(c)a.Legacy.project(c,z,iD,ap)a.news({'1mM','1mM'},0,y.pair(c),lk[1])end
zOo[49]=function(c,K)local k=0
for z in pairs(c.projects)do
local lk=nz[z]if lk then k=k+(lk[K]or 0)end
end
local ci=(c.projects.untilDay or 0)-a.st.day
if ci>0 then k=k-(K=='econ'and 40 or 3)*ci//(5*336)end
return k
end
zOo[50]=function(c)local cm,i5=cB(c),jH(c).safe
if cm>=8 or i5>=9 or S().mayor==c.id then return false end
local n=a.st.civ and a.st.civ.t[c.id]return a.hash(a.st.seed,c.id*61+(n and n.e or 0),972)%60+(8-cm)*5+(8-i5)*3>=44
end
zOo[51]=function(w)local X,o=jA(),fj();if X then X.susp=W(X.susp+w,0,100)else o.dirt=W(o.dirt+w,0,100)end end
zOo[52]=function(z)for B,t in ipairs(fj().gw)do if t.c==z and not t.e then return t end end end
zOo[53]=function()local o=fj()local hh=o.hunt
if not hh then return 0 end
o.hunt=nil
return hN(a.st.towns[hh[4]],hh[2],'seized','gov')end
zOo[54]=function(i)local p=fj().hits[i.c];if p then p.left=P(1,p.left-6)end end
zOo[55]=function(i,c)local k=M((6+a.rnd(24))*R,P(0,c.folk))a.pay({c.id,'folk'},'hero',k,'loot')if a.rnd(4)==1 then iG('loot',c.id,60*R,{'1mY','1mY'});return a.F(d(-7203),a.money(k))end
return a.F(d(-7204),a.money(k))end
zOo[56]=function(i,c)if BW(c)and a.rnd(2)==1 then
oK(c);bf(c.id,4)return d(-7205)
end
end
zOo[57]=function(i)local o=fj()local hh=o.hunt
if not hh then return end
local k=M(P(0,S().cash),hh[2]//5)
a.pay('hero','world',k,'bribe')if k>=hh[2]//10 then o.hunt=nil;return a.money(k)..d(-7207)end
hh[3]=a.st.day+30
return a.money(k)..d(-7208)
end
zOo[58]=function()local k=kx();return a.F(d(-7209),a.money(k))end
zOo[59]=function(b2,av,aX,a0)s.ask(b2,av,aX,a0)end
zOo[60]=function(bN)local o,b=fj(),S()o.camp=nil
local X=o.of
if not X then return end
o.of,b.mayor,o.run=nil,nil,a.st.day
oK(a.st.towns[X.c])bt(bN,0)a.note(a.T(bN))
end
zOo[61]=function(o,es)local b,c=S(),a.st.towns[es.c]o.camp,o.run=nil,a.st.day
if b.town~=es.c then bt({'1mq','1mq'},0);return end
o.camp=es
local lh=W(vA(c)+a.rnd(11)-6,8,94)o.camp=nil
if lh<51 then
bf(c.id,5)bt({'1mr','1mr'},0,lh)return
end
if b.job then E.lose({'1ms','1ms'})end
oK(c)b.mayor=c.id
o.of={c=c.id,left=48,appr=W(lh+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}bt({'1mt','1mt'},0,lh,y.pair(c))a.Bio.mile('mayor',y.pair(c))
end
zOo[62]=function(c,dY)if not dY[5]then return true end
for z in dY[5]:gmatch('%S+')do if y.count(c,z)>0 then return true end end
return false
end
zOo[63]=function(c,X,dY)return us(c,dY)and ld(c)*92//100*dY[3]//100*(X.b[dY[1]]or 100)//100 or 0 end
zOo[64]=function(c,X)local k=0
for B,dY in ipairs(nw)do
if us(c,dY)then k=k+dY[4]*((X.b[dY[1]]or 100)-100)//10 elseif dY[1]=='care'or dY[1]=='edu'then k=k-5 end
end
return k
end
zOo[65]=function(c,X,k)local a3=k*100//P(1,c.gov)a.pay({c.id,'gov'},'hero',k,'theft')X.took=X.took+k
X.susp=M(100,X.susp+W(6+a3*3//2,7,100))E.fx({mood=-2-a3//14})if a3>=30 then X.appr=P(0,X.appr-a3//5)end
bt({'1oN','1oN'},0,a.money(k))return a.T(e3:get('steal')[a3>=80 and 4 or a3>=30 and 3 or a3>=5 and 2 or 1])end
zOo[66]=function(c)local al={}for z,p in ipairs(a.st.towns)do
if p.nat~=c.nat then
local v=J.dist(c.cells[1],p.cells[1])local D=al[p.nat or 1]if not D or v<D[2]then al[p.nat or 1]={z,v}end
end
end
local F={}for B,D in pairs(al)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for g=4,#F do F[g]=nil end
return F
end
zOo[67]=function(X,g)return W(({66,84,78})[g]+(E.q(3)+E.q(6))*3-X.susp*({35,20,75})[g]//100,5,95)end
zOo[68]=function(c,g)return g==1 and st(c)*3 or g==2 and P(50*R,S().cash//6)or 0 end
zOo[69]=function(c,X,as,g)local b,o=S(),fj()local il=X.took
local p=a.st.towns[as]gG(M(240,a.DAY-a.st.min))a.pay('hero','world',M(b.cash,dx(c,g)),'fare')
E.fx({mood=-8})local Y=a.rnd(100)<=uy(X,g)if Y then
jo({'1oh','1oh'})bf(c.id,-60)if b.home and not b.home.own then b.home=nil end
b.town,b.seen[as]=as,true
if il>0 then o.hunt={J.natOf(c),il,a.st.day+25+a.rnd(40),c.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(c),il,0,c.id}kx()jo({'1oi','1oi'})
bf(c.id,-40)end
iG(il>0 and'embezzle'or'flight',c.id,Y and il or 0,il>0 and{'1oj','1oj'}or{'1ok','1ok'})s.home('place')if not Y then return a.T(e3:get('way')[g][3])end
return a.F(d(-7343),y.name(p),J.natName(J.natOf(p)))end
zOo[70]=function(o,X,b)local q=a.st
local c=q.towns[X.c]local fz,hd={c.id,'gov'},{c.id,'folk'}for g,i in pairs(X.acts or{})do i[2]=i[2]-1;if i[2]<=0 then X.acts[g]=nil;y.touch(c)end end
local v=0
for B,dY in ipairs(nw)do v=v-(u1(c,X,dY)-u1(c,{b={}},dY))end
if v>0 then a.pay(hd,fz,M(v,P(0,c.folk)),'tax')elseif v<0 then a.pay(fz,hd,M(-v,P(0,c.gov)),'services')end
if X.debt>0 then
local k=M(X.dw,X.debt,P(0,c.gov))a.pay(fz,'world',k,'loan');X.debt=X.debt-(k>0 and k or X.dw)if X.debt<0 then X.debt=0 end
end
local i=X.tax>=16 and-5 or X.tax>=13 and-2 or X.tax<=6 and 2 or 0
X.acc=X.acc+x6(c,X)i=i+X.acc//10;X.acc=X.acc%10
if X.appr>65 then i=i-1 end
if b.town~=X.c then X.away=X.away+1;if X.away>=2 then i=i-4 end else X.away=0 end
X.susp=P(0,X.susp-1)
if X.susp>8 and a.rnd(100)<=X.susp//3+M(10,X.took*20//ld(c))then
local il=X.took
if b.town==X.c or J.natOf(E.town())==J.natOf(c)then
o.hunt={J.natOf(c),il,0,c.id}if not a.Law then kx()end
elseif il>0 then o.hunt={J.natOf(c),il,q.day+25+a.rnd(40),c.id}end
jo({'1p3','1p3'})iG(il>0 and'embezzle'or'corrupt',c.id,il,il>0 and{'1oj','1oj'}or{'1p2','1p2'})return
end
if q.day>=X.next and b.town==X.c then
local de=o.ms or 0
if de==32767 then de=0 end
local j=a.rnd(15)while de>>(j-1)&1==1 do j=j%15+1 end
if aj.push('m'..j,{c=X.c})then o.ms,X.next=de|1<<(j-1),q.day+(q.detail==3 and 14 or 28)+a.rnd(21)end
end
if c.gov<ld(c)//4 then
i=i-6
bt({'1p4','1p4'},0,a.money(c.gov))
else
local bb=a.rnd(100)if bb<=8 then i=i-4;bt({'1p5','1p5'},0)elseif bb>=92 then
local k=bs(c,130)a.pay('world',fz,k,'fair');i=i+3
bt({'1p6','1p6'},0,a.money(k))
end
end
X.appr=W(X.appr+i,0,100)if X.appr<22 then jo({'1p7','1p7'});return end
a.pay(fz,'hero',M(st(c),P(0,c.gov)),'wages')X.left=X.left-1
if X.left>0 then return end
local lh=W(X.appr*82//100+8-X.susp//4+a.rnd(9)-5,5,92)X.terms=X.terms+1
if X.terms>=3 then jo({'1p8','1p8'})
elseif lh>=51 then X.left=48;bt({'1p9','1p9'},0,lh)else jo({'1pA','1pA'})end
end
zOo[71]=function(o,b,u)local q=a.st
local c=q.towns[u.c]local v=aK:get(u.k)local bh=b.town==c.id and not b.jail
local bK=y.pop(c)
o.hits[c.id]={k=u.k,y=a.year(),n=bK,left=v[3]}y.leave(c,bK*(100-v[4])//100)local jr=false
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and y.stageOf(f)==0 then
local n=a.hash(q.seed,q.day,c.id*1000+j,772)%100
local ck=y.ownerOf(f)==2 or b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j
if ck then jr=y.ownerOf(f)==2 or jr;c.plots[j]=y.setCond(f,P(1,y.condOf(f)-3-n%4))elseif n<25 and g.id~='townhall'and(y.scan(c).n[f&63]or 0)>1 then
y.close(c,j,'doom')if n<9 then c.plots[j]=y.setCond(c.plots[j],0)end
else c.plots[j]=y.setCond(f,P(1,y.condOf(f)-1-n%3))end
end
end
y.touch(c)bt({'1pC','1pC'},0,v[1],y.pair(c))
if jr then bt({'1pD','1pD'},0,y.pair(c))end
if not bh then return end
if o.warn then o.warn=nil;bf(c.id,15)end
if not(o.keep and q.day-o.keep<15)then
local k=M(b.cash//5,150*R)
if k>0 then a.pay('hero',{c.id,'folk'},k,'lost');bt({'1pE','1pE'},0,a.money(k))end
end
if a.rnd(100)<=v[5]then E.fx({health=-M(b.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then b.health=0;b.hurt={doom=100};return end
aj.push('doom',{c=c.id,k=u.k})end
zOo[72]=function(t)local q,b=a.st,S()local c=q.towns[t.c]local r=fP:get(t.k)t.e=a.year()if t.k=='rail'then
for B,n in ipairs(J.roadsOf(c.id))do
if n[4]~=1 and y.rail(q.towns[n[1]==c.id and n[2]or n[1]])then n[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
y.touch(c)if t.me>=25 then
t.nm=true
bf(c.id,25);E.fx({mood=20})bt({'1pH','1pH'},0,r[1],y.pair(c))end
bt({'1pI','1pI'},0,r[1],y.pair(c),r[3])
if b.town==c.id then aj.push('gwo',{c=c.id,w=t.k})end
end
zOo[73]=function(t)return fP:get(t.k)[2]*bs(a.st.towns[t.c],100)//1500 end
zOo[74]=function(g)local r=fP:get(g)local l=a.T(r[3])..'. '..a.F(d(-7383),'+'..r[6])if r[7]then l=l..' '..a.F(d(-7384),a.T(DI[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if g=='rail'then l=l..' '..d(-7385)end
return l
end
zOo[75]=function()local o=fj()o.pop={}for z,c in ipairs(a.st.towns)do o.pop[z]=y.pop(c)end
end
zOo[76]=function(c)local n=ac(c.id);local t=a.hash(a.st.seed,c.id*59+(n.e or 0),974)%100;return t<45 and 1 or t<80 and 2 or 3 end
end
do
local AG,Ab,BE,E,G,J,M,P,R,S,W,a,aJ,aK,ag,ah,aj,d,dE,dI,dp,eA,eW,eb,fS,fh,ju,mu,nt,p,r0,rs,s,s9,sO,sU,v6,vU,x8,xK,xT,xZ,xl,y=Sim.coldEnv[6950]()
zOo[77]=function(bN,i,e)if a.Press then a.Press.note('law',bN,0,i,e)else a.news(bN,0,i,e)end
a.note(ah(G(bN),G(i),G(e)))end
zOo[78]=function(z,i,bQ)local h3=a.Games and a.Games[z]
if h3 then return h3(i,bQ)end
bQ(W(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
zOo[79]=function(k)return k<8 and d(-7886)or k<20 and d(-7887)or k<40 and d(-7888)
or k<60 and d(-7889)or d(-7890)end
zOo[80]=function(eH)local l=''for j,z in ipairs(eH)do local k=G(aK:get(z)[1]);l=j==1 and k or l..', '..a.lower(k)end
return l
end
zOo[81]=function(bn,bh,Q)local al,b_,c7
for B,c in ipairs(a.st.towns)do
if J.natOf(c)==bn then
if c.cap then b_=c end
if ag.by[Q]and y.count(c,Q)>0 then
local v=J.dist(c.cells[1],bh.cells[1])if not c7 or v<c7 then al,c7=c,v end
end
end
end
return al or b_ or bh
end
zOo[82]=function(aH,Q,d6,ci,cO,N)a.Story.court()local xA=a.st.hero;xA.cases=(xA.cases or 0)+1
a.Self.mark('crook',ci and ci>=30 and 2 or 1)local q,cm=a.st,dE()local g=aK:get(Q)if not g then Q='theft';g=aK:get(Q)end
local c=q.towns[aH]or E.town()ci=P(ci or 0,g[2])*(4+M(4,cm.terms))//4
if(cm.prob or 0)>q.day then ci=ci+P(10,ci//4);cm.prob=nil end
local bn,aD=J.natOf(c),nil
for B,o in ipairs(cm.cs)do if o.nat==bn then aD=o end end
if aD then
local bu
for B,z in ipairs(aD.ch)do bu=bu or z==Q end
if not bu then aD.ch[#aD.ch+1]=Q end
aD.fine=M(1000000000,aD.fine+d6)aD.days=M(60000,P(aD.days,ci)+M(aD.days,ci)//2)else
aD={nat=bn,town=c.id,court=vU(bn,c,'court').id,ch={Q},due=q.day+(cO or 3),fine=d6,days=ci,sum=0}cm.cs[#cm.cs+1]=aD
end
aD.sum=M(500000000,aD.sum+(N or 0))if g[3]==1 then aD.kills=(aD.kills or 0)+1 end
if g[3]==2 and a.Army and a.Army.war and a.Army.war()then aD.war=1 end
return aD
end
zOo[83]=function(Q,aH,N,hZ)local q=a.st
local b=q and q.hero
if not b or b.dead then return false end
local c=q.towns[aH]or E.town()N=M(N or 0,500000000)if not hZ and a.rnd(100)>sU(c)then return false end
local aD=fh.open(c.id,Q,N>0 and N*2 or 60*R,Q=='treasury'and v6(c,N)or 0,3,Q=='treasury'and N or 0)
if Q=='treasury'and N//2>=c.gov//3+N//3 then aD.grand=1 end
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=P(0,f.rel-18)end end
aJ({'1xV','1xV'},(aK:get(Q)or aK:get('theft'))[1])
return true
end
zOo[84]=function(aD)local g,f0=100,aD.speech
if aD.lawyer then g=aD.lawyer==2 and 60 or 78 end
if f0 then g=g*(f0>=26 and 60 or f0>=16 and 75 or f0>0 and 88 or 110)//100 end
if aD.plea then g=g*(aD.plea=='back'and 55 or 70)//100 end
g=g*(100-a.Self.regard(a.st.towns[aD.town])*7)//100
g=g*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return g
end
zOo[85]=function(aD,cB)local k=aD.kills or 0
return cB.death and(k>=2 or cB.harsh>=2 and(k>=1 or aD.war==1)or cB.harsh==3 and aD.grand==1)or false
end
zOo[86]=function(aD)local cB=fh.code(aD.nat)local v,k=aD.days*cB.k//10*BE(aD)//100,aD.kills or 0
local e=v*5//4
return M(v*3//4,cB.top),M(e,cB.top),x8(aD,cB)and'death'or(e>cB.top or k>=1)and cB.life and(e>cB.top or k>=2 or cB.harsh>=2)and'life'or nil
end
zOo[87]=function(ci,aL,ol,gp)return(aL+M(ci,25*eb)*ol//100+2)//5*5*R*(gp and 4 or 1)end
zOo[88]=function(aD)local cm=dE()local k=W(6+p(4)*6+p(5)*6+rs(aD.town)//5+(aD.lawyer and 22 or 0)+(aD.speech or 0)+(cm.lore>=50 and 15 or 0)-7*M(4,cm.terms),2,75)if aD.plea then return 0 end
return(k+(aD.lawyer==2 and 10 or 0))*(aD.days>10*eb and 45 or aD.days>2*eb and 65 or aD.days>200 and 85 or 100)//100
end
zOo[89]=function(C)if C.kill then return d(-7904)..P(0,C.kill-a.st.day)end
if C.kind=='life'then return d(-7905)..eA(C.served)end
return d(-7906)..eA(C.left)..d(-1576)..eA(P(C.total,C.left+C.served))
end
zOo[90]=function(aD,ci,Q)local q,b,cm=a.st,S(),dE()local bh,_=E.town(),a.st.day
b.traits=b.traits or{}b.traits.record,b.traits.recDay,b.shame=true,_,bh.id
if b.job then E.lose({'1xZ','1xZ'})end
local C={left=ci,total=ci,served=0,kind=Q,kills=aD.kills,ch=aD.ch,nat=aD.nat,day=_,act=1,resp=15,guard=50,dig=0,asked=-99,next=_+8+a.rnd(4),kill=Q=='death'and _+90+a.rnd(60)or nil}if ci>7 then
local as=vU(aD.nat,bh,'prison')if as~=bh then
C.from,b.town,b.seen[as.id]=bh.id,as.id,true
aJ({'1xa','1xa'},y.pair(as))end
if b.fame then for z,x in pairs(b.fame)do if x>0 then b.fame[z]=x*45//100 end end end
for B,f in ipairs(b.pp)do if f.rel then f.rel=P(5,f.rel*3//4)end end
if b.mayor then
a.Civic.fall({'1xb','1xb'})b.mayor=nil
end
if b.home and b.home.rent then b.home=nil end
end
cm.terms=cm.terms+1
q.scenes={}b.jail=C
aj.push('lawsaid',{s=Q or ci})if cm.terms<=2 then aj.push('jail',{k=cm.terms==2 and'back'or'first'})else C.next=_+3 end
end
zOo[91]=function(Q,ci)ju({nat=r0(),ch={aK:get(Q)and Q or'debt'}},ci)end
zOo[92]=function(C,k,bN,i)C.kind,C.kill=nil,nil
C.total,C.left=C.served+k,P(1,k)aJ(bN,i)end
zOo[93]=function(C)if C.kind=='death'then return s9 end
if C.kind=='life'then return fh.code(C.nat).board end
return C.total*(C.total>8*eb and 66 or 50)//100
end
zOo[94]=function(C)return W(C.guard-10+p(5)*4+dE().lore//6-dE().terms*8-(C.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
zOo[95]=function(C,gp)return W(14+fh.code(C.nat).indep*3+(gp and 22 or 0)+p(4)*4,5,80)end
zOo[96]=function(C)local b=S()return W(6+C.served*3//eb+rs(b.town)//8+(C.guard-50)//5+(b.vet and 8 or 0)-(C.kills or 0)*8+(b.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
zOo[97]=function()local C,_=S().jail,a.st.day
local eg=xZ(C)-C.served
if eg>0 then return a.note(C.kind=='death'and d(-7910)or d(-7911)..eA(eg)..'.')end
if _-C.asked<14 then return a.note(d(-7912))end
C.asked=_
if a.rnd(100)<=AG(C)then
C.left,C.kind,C.kill=1,nil,nil
a.note(d(-7913))else a.note(d(-7914))end
end
zOo[98]=function(C,gp)local cB=fh.code(C.nat)a.pay('hero',{vU(C.nat,E.town(),'court').id,'biz'},eW(C.total,60,15,gp),'lawyer')C.app=1
if a.rnd(100)>xK(C,gp)then return aJ({'1xh','1xh'})end
if C.kind=='death'and cB.life then
C.kind,C.kill='life',nil
aJ({'1xi','1xi'})elseif C.kind then dp(C,cB.top*4//5,{'1xj','1xj'},eA(cB.top*4//5))
else
local v=P(1,C.left*(45+a.rnd(30))//100)dp(C,v,{'1xk','1xk'},eA(v))end
end
zOo[99]=function(C)C.beg=a.st.day
if a.rnd(100)>xT(C)then return a.note(d(-7919))end
if C.kind=='death'then
C.kind,C.kill='life',nil
aJ({'1xm','1xm'})elseif C.kind=='life'then dp(C,15*eb,{'1xn','1xn'})
else dp(C,P(1,C.left//2),{'1xo','1xo'})end
end
zOo[100]=function()local b=S()local C=b.jail
fS('escape',{q=3,q2=6,plus=C.resp//10},function(bG)if bG>=50 then
local fK=C.kind and 25*eb or C.left
b.jail=nil
fh.open(b.town,'escape',200*R,M(25*eb,fK)+40+M(eb,fK//4),10).kills=C.kills
aJ({'1xp','1xp'})s.home('place')else
local ad=P(25,M(C.total,9000)//10)
C.dig,C.guard=20,P(0,C.guard-30)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
b.health=P(8,b.health-10)aJ({'1xq','1xq'},eA(ad))s.back()end
end)end
zOo[101]=function(aD)local q,b,cm=a.st,S(),dE()
local cB,l=fh.code(aD.nat),BE(aD)if a.rnd(100)<=Ab(aD)then
return aJ({'1xr','1xr'},mu(aD.ch))
end
local v,k=aD.days*cB.k//10*l//100*(75+a.rnd(50))//100,aD.kills or 0
if x8(aD,cB)and a.rnd(100)<=(cB.harsh==3 and 60 or 35)*l//100+(k>=2 and 20 or 0)then
ju(aD,s9,'death')return aJ({'1xs','1xs'})
end
if cB.life and(v>cB.top or a.rnd(100)<=(k>=2 and 50 or k==1 and(cB.harsh==3 and 35 or cB.harsh==2 and 14 or 0)or 0)*l//100)then
ju(aD,s9,'life')return aJ({'1xt','1xt'})end
v=M(v,cB.top)if not cm.prob and cm.terms==0 and not(b.traits and b.traits.record)and v<=90 and b.cash<aD.fine then
cm.prob=q.day+eb//2
return aJ({'1xu','1xu'})elseif b.cash>=aD.fine and v<=21 or aD.lawyer and v<=120 and a.hash(q.seed,aD.town,q.day)%10<cB.indep then
local N=M(b.cash,v<=21 and aD.fine or aD.fine+v*4*R)a.pay('hero',{aD.town,'gov'},N,'fine')return aJ({'1xv','1xv'},a.money(N))end
ju(aD,P(1,v))aJ({'1xw','1xw'},eA(v))
end
zOo[102]=function(cm,j)local aD,_=cm.cs[j],a.st.day
if r0()~=aD.nat then
if not aD.absent and _>=aD.due+30 then
aD.absent,aD.days,aD.fine=_,M(60000,aD.days*115//100+7),aD.fine//2*3
aJ({'1xx','1xx'})
elseif aD.absent and not aD.kills and _>aD.absent+W(aD.days,3*eb,15*eb)then
table.remove(cm.cs,j)aJ({'1xy','1xy'})
end
return
end
if _<aD.due then return end
if aD.days>60 and not aD.asked then
aD.asked=1
if aj.push('lawday',{n=aD.nat})then return end
end
table.remove(cm.cs,j)sO(aD)end
zOo[103]=function(ar)local b,cm,F=S(),dE(),''local C=b.jail
for g,w in pairs(ar)do
if g=='resp'or g=='guard'or g=='dig'then if C then C[g]=W(C[g]+w,0,100)end
elseif g=='days'then if C and not C.kind then C.left,C.total=P(1,C.left+w),P(1,C.total+w)end
elseif g=='cash'then a.pay('world','hero',w,'prison')elseif g=='lore'then cm.lore=M(100,cm.lore+w)end
end
a.Self.apply(ar,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if b.health<8 then b.health=8 end
for j=1,5,2 do
local w=ar[xl[j]]if w and C then F=F..G(xl[j+1])..(w>0 and'+'or'')..w..'.'end
end
return F
end
zOo[104]=function(i)local F={}for j,D in ipairs(nt:get(i.k).o)do
F[j]={D[1],function()local n,c=D[2],D.test
if c and a.rnd(100)>c[1]+p(c[2])*c[3]+(c[4]and p(c[4])*c[5]or 0)then n=D[3]end
return G(n[2])..dI(n[1])end}end
return F
end
zOo[105]=function(i)local aD=fh.case(i.n)return(ah(d(-7937),
aD and mu(aD.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',S().sex==2 and'%2'or'%1'))end
zOo[106]=function(i)local b,aD=S(),fh.case(i.n)or{}local D={{{'1y2','1y2'},function()if aD.speech or aD.lawyer then return d(-7939)end
aD.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return aD.speech>0 and d(-7940)or d(-7941)
end},{{'1y6','1y6'},function()aD.plea='guilty'return d(-7943)
end}}local iY=aD.sum or 0
if iY>0 and b.cash*2>=iY then
D[3]={function()return d(-7944)..a.money(M(b.cash,iY))end,function()a.pay('hero',{aD.town,'gov'},M(b.cash,iY),'fine')aD.plea,aD.grand,aD.sum='back',nil,0
return d(-7945)end}end
return D
end
end
Sim.ov=zOo error('',0)
