local zOo={}
do
local C0,CX,Ce,E,Fs,G,HE,Hk,M,P,S,W,X,_,a,aB,aC,aD,aJ,aL,aQ,ab,ac,ag,ah,aj,ak,au,b0,b2,bD,bg,bh,bk,cI,ci,ck,ctx,d,dI,dO,eV,ea,ee,g0,gR,hI,im,jS,l3,mg,nT,pt,q,qQ,qq,qr,r6,s,sC,uX,y,z9=Sim.coldEnv[6948]()
zOo[1]=function(i)return i.fr or i.p and bD(i.b or 0,i.p)end
zOo[2]=function(l,i,N)local p=aB(i)l=a.Story.sums(l:gsub('{([^{}|]*)|([^{}|]*)}',p and p.f and'%2'or'%1'))return(l:gsub('{(%a)}',function(o)if o=='n'then return p and ab.name(p)or''end
if o=='m'then return au(i.v or 0)end
if o=='b'then return i.b and b0(i.b)or''end
if o=='w'then return i.x and G(ak:get(59)[i.x][1])or''end
if o=='h'then return i.h and G(ak:get(61)[i.h])or''end
return au(o=='s'and N or o=='c'and i.c or 0)end))end
zOo[3]=function(i)local o={}if i.b then
local c,j,g,x=_(i.b)o.t,o.i,o.f=c,j,x
o.r=x and x.rv
if i.rb then o.r=q().f[i.rb]and q().f[i.rb].rv end
end
if i.i then o.q=ee(q().sk,i.i);o.t=o.q and a.st.towns[o.q.town]end
o.t=o.t or E.town()return o
end
zOo[4]=function(Y,i,o)return Y=='a'and(i.v or 0)or Y=='c'and o.i and y.price(o.t,o.i)or o.i and aL(o.t,o.i)or 100
end
zOo[5]=function(h,o)local p,n=E.q(h[1]),o.r
local k=(h[3]or 0)>0 and o.f and h[2]+o.f.r*h[3]//100+p*4 or h[2]+30+p*8
if h[4]and n then k=k-5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0)end
return W(k,8,92)end
zOo[6]=function(bz,o)local n,x,k=o.r,o.f,a.rnd(100)if type(bz)=='number'then return o.i and y.condOf(o.t.plots[o.i])>=bz end
if bz=='sh'then return k<=W((n and n.sh or 50)+E.q(4)*3+5,10,90)end
if bz=='t1'then return n and n.t==1 or k<=eV({5,10},o)end
if bz=='back'then return not n or n.t~=2 or a.rnd(3)==1 end
if bz=='paper'then return nT('tn')~=nil end
return k<=W(33+(x and x.r or 50)//2+E.q(4)*3,10,90)
end
zOo[7]=function(o,k,F)local x,c=o.f,o.t
local zC=k-x.dp*Ce(x)//100
if zC>0 and not ea(zC,{c.id,'folk'},true)then
ea(S().cash,{c.id,'folk'})bg(c.id,-35)c.plots[o.i]=c.plots[o.i]&~(3<<16)
y.touch(c)q().f[c.id*1000+o.i]=nil
F[#F+1]=G(ak:get(63)[2])return
end
x.dp,x.tr=P(0,x.dp-k),M(95,x.tr+14)F[#F+1]=ck(G(ak:get(63)[1]),{},k)end
zOo[8]=function(rw)for B,f in ipairs(S().pp)do if rw and f.n==rw.n and f.s==rw.s and f.f==rw.f then return f end end
end
zOo[9]=function(h,i,o,F,pb)local b,x,n,p,Z=S(),o.f,o.r,o.q,g0()local bx,l={o.t.id,'biz'},q()local k=h.pay or h.get
if k then
k=k*qQ(h.of,i,o)//100
if h.pay then k=ea(k,bx,not pb);if not k then return end else k=b2(bx,k)end
o.sum=k
end
k=h.capa and h.capa*(i.v or 0)//100 or h.capd and o.i and h.capd*y.price(o.t,o.i)//100
if k then
local u={o.t.id,h.capa and'gov'or'folk'}if k<0 then k=ea(-k,u,not pb);if not k then return end else k=b2(h.capa and u or bx,k)end
o.sum=k
end
if h.cash then if h.cash>0 then b2(bx,h.cash*40)elseif not ea(-h.cash*40,bx,not pb)then return end end
if h.buy or h.addm then
k=(i.v or 0)*(h.buy or 100)//100
if h.buy and#l.sk>=4 then a.note(d(-6718));return end
if not ea(k,bx,true)then return end
if h.buy then
l.sk[#l.sk+1]={id=l.id,fr=i.fr,x=i.x,p=k,v=k,pc=h.buy==100 and 50 or 25,q=W((i.q or 50)+(h.qa or 0),5,95),t=Z+168,dv=0,d=Z,town=o.t.id}l.id=l.id+1
elseif p then p.p,p.v,p.q=p.p+k,p.v+k*19//20,M(80,p.q+5)end
end
if h.sellq and p then o.sum=b2(bx,(i.v or 0)*h.sellq//100);table.remove(l.sk,select(2,ee(l.sk,p.id)));p=nil end
if p then
p.v=p.v*(h.qv or 100)//100
p.q=W(p.q+(h.qq or 0),5,95)p.pc=h.pct or p.pc
end
if h.read then l.ask={fr=i.fr,v=i.v,x=i.x,q=i.q,h=a.rnd(100)<=eV({4,25},o)and((i.q or 50)>=62 and 1 or(i.q or 50)>=38 and 2 or 3)or 4,d=Z+1}end
local f=Fs(i.fr)if f and(h.rel or h.buy)then f.rel=W(f.rel+(h.rel or 10),0,100)end
if n then
n.sh=W(n.sh+(h.sh or 0),5,95)n.s=W(h.stto or n.s+(h.st or 0),5,95)n.k=(n.k or 0)+(h.k or 0)if h.mode then n.m,n.u,n.mine=h.mode,Z+h.w*7,h.mine end
if h.bonus then n.b,n.bw=h.bonus[1],h.bonus[2]end
if h.owe then n.owe,n.due=(o.sum or 0)*6//5,Z+180 end
if h.back then o.sum=b2(bx,n.owe or 0)end
if h.back~=nil then n.owe,n.due=nil,nil end
if h.gone then n.m,n.u,n.sh,n.owe='gone',Z+h.gone*7,80,nil end
end
if x then
if h.mgr then x.m,x.mp=P(x.m,h.mgr),n and n.p end
x.dl,x.bo,x.id=h.deal or x.dl,h.boost or x.bo,h.idle or x.id
x.r=W(x.r+(h.nm or 0),3,100)if x.tr then x.tr=W(x.tr+(h.tr or 0),2,95)end
if x.dp then x.dp=x.dp*(100+(h.depd or 0))//100 end
x.tn=h.tone or x.tn
end
if h.cond and o.i then f=o.t.plots[o.i];o.t.plots[o.i]=y.setCond(f,W(y.condOf(f)+h.cond,1,10));y.touch(o.t)end
if h.btr then local e=nT('bl');if e then e.tr=W(e.tr+h.btr,2,95)end end
a.Self.apply({fame=h.fame,mood=h.mood,energy=h.energy,food=h.food,skill=h.skill},{town=o.t})if h.law and a.Law then a.Law.open(o.t.id,CX[i.k]or'illegal',P(400,qQ(nil,i,o)*h.law//100),nil,3)end
if h.sell and o.i then
o.sum=b2(bx,i.v or 0)o.t.plots[o.i]=o.t.plots[o.i]&~(3<<16);y.touch(o.t)l.f[i.b]=nil
end
if h.yes then F[#F+1]=ck(G(ak:get(60)[a.rnd(2)]),i)end
if h.s then F[#F+1]=ck(G(h.s),i,o.sum)end
if h.run and x then r6(o,(i.v or 0)*h.run//100,F)end
if h.suit then aQ(33,{b=i.b,p=a.rnd(900),v=qQ(nil,i,o)*3},true)end
local U
if h.try then U=a.rnd(100)<=eV(h.try,o)elseif h.pc then U=a.rnd(100)<=h.pc elseif h.on then U=bk(h.on,o)end
local m=U~=nil and(U and h.ok or h.bad)return not m or dI(m,i,o,F,true)
end
zOo[10]=function(i,k)local o=ctx(i)if i.b and not o.f or i.i and not o.q or i.k<=10 and not o.r then
return d(-6719)end
local F={}return dI(ak:get(i.k).o[k][2],i,o,F)and table.concat(F,' ')
end
zOo[11]=function(h)return type(h)~='table'or not h.law and uX(h.ok)and uX(h.bad)end
zOo[12]=function(i,k)local D=ak:get(i.k).o[k]if D[2].pay then i.c=D[2].pay*qQ(D[2].of,i,ctx(i))//100 end
local l=ck(G(D[1]),i)if not uX(D[2])and not l:find(d(-6720),1,true)then l=l..d(-6721)end
return l
end
zOo[13]=function(B,k)
local t=a.st.scenes and a.st.scenes[1]return t and t.id=='bz'and ak:get(t.a.k).o[k]and mg[k]or nil
end
zOo[14]=function(g,i,IO)local l=q()local aw=g>11 and g<22
if not IO and(g0()<l.nx or aj.waiting()>0 or aw and not a.fresh('bz'..g,4))then return end
i.k=g
if aj.push('bz',i)then
if aw then a.fresh('bz'..g,0,true)end
l.nx=g0()+21;return true
end
end
zOo[15]=function(n)return n.s>=75 and d(-6722)or n.s>=50 and d(-6723)or n.s>=28 and d(-6724)or d(-6725)end
zOo[16]=function(x,n,c,j)local i=44+(54-n.s)*3//5+(y.condOf(c.plots[j])-8)*3+(x.m==0 and 4 or x.m==1 and 0 or x.m==2 and 5 or 10)+(x.pm==1 and 14 or x.pm==3 and-14 or 0)+(n.bw and n.b or 0)+select(2,x.rm:gsub('[dw]',''))*5
if n.m=='war'then i=i+(n.mine and 20 or-14)end
return W(i,5,95)end
zOo[17]=function(n)local L={}if n.owe and g0()>=n.due then return 10 end
if n.s<=12 then return 9 end
if n.m~='war'then L[1]=2;if n.t==4 then L[2]=2 end end
L[#L+1]=3;L[#L+1]=5
if(n.k or 0)<2 and n.t~=1 then L[#L+1]=6 end
if not n.m and n.t~=4 then L[#L+1]=4 end
if n.s>=60 and n.sh<45 then L[#L+1]=7 end
if a.rnd(4)==1 then L[#L+1]=8 end
for k=#L,1,-1 do if L[k]==n.last then table.remove(L,k)end end
return L[a.rnd(#L)]end
zOo[18]=function(k,K,n)local l,p=ak:get(62)[k],bD(K,n.p)local function eZ(w)return(w:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1'):gsub('{b}','{1}'):gsub('{n}','{2} {3}'))end
a.news({eZ(l[1]),eZ(l[2])},0,y.pair((im(K))),ab.pairs(p))end
zOo[19]=function(K,x,c,j)local n,Z=x.rv,g0()if not n or n.m=='gone'and Z>=n.u then
if x.ag<8 then return end
local dQ=n and(n.old or 0)+1 or 0
n={p=500+dQ*7+a.rnd(400),t=a.rnd(4),s=W(26+a.rnd(30)+dQ*8,20,85),sh=50,l=Z,d=-99,old=dQ}
x.rv=n
return aQ(1,{b=K,p=n.p},true)end
if n.m=='gone'then return end
if n.bw then n.bw=n.bw>1 and n.bw-1 or nil end
n.sh=W(n.sh+W((Hk(x,n,c,j)-n.sh)*12//100,-4,4)+a.rnd(5)-3,5,95)if x.ag%2==0 then n.s=W(n.s+(50-n.sh)//40+(n.m=='war'and-2 or 0)+(n.s<45 and 1 or n.s>78 and-1 or 0),5,95)end
local k
if n.m=='war'and Z>=n.u then k=1 end
if n.m=='pact'then
if a.rnd(1000)<=11 then
k,n.sh=2,W(n.sh-4,5,95)if a.Law then a.Law.open(c.id,'illegal',aL(c,j)*9//10,nil,3)end
elseif n.t==2 and a.rnd(100)<=2 then k,n.sh=3,W(n.sh-12,5,95)elseif Z>=n.u then k=4 end
end
if k then n.m,n.mine=nil,nil;aJ(k,K,n)end
if Z-(n.l or 0)>(n.s<=12 and 14 or 84)and a.rnd(5)==1 then
local g=l3(n)if g and aQ(g,{b=K,p=n.p,v=g==7 and y.price(c,j)*(80+n.s//2)//100 or n.owe})then n.l,n.last=Z,g end
end
end
zOo[20]=function(K,x,c,j,g)
local b,Z,l=S(),g0(),q()x.ag=x.ag+1
x.w=y.yield(c,j)for B,k in ipairs{'bo','dl','id'}do if x[k]then x[k]=x[k]>1 and x[k]-1 or nil end end
if y.stageOf(c.plots[j])~=0 then return end
if x.m>0 then
local k=z9(c,j,x.m)if b.cash>=k then aC('hero',{c.id,'folk'},k,'wages')
else x.m,x.mp=0,nil;a.news({'1f6','1f6'},0,y.pair(c))end
end
if jS[g.id]then
local c1=sC(c,x.k,x.o)x.sm=x.was==x.o and M(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=W(x.r+(c1==0 and-2 or c1-1),5,(b.town==c.id or x.m>0)and 100 or P(45,x.r-2))if b.town==c.id and a.rnd(4)==1 then aQ(15+a.rnd(7),{b=K})end
end
local bY,r7=y.price(c,j)if x.bl then
local ar=M(bY*(60+x.tr*85//100)//100,P(0,c.folk)*2)x.dp=P(0,x.dp+(ar-x.dp)*(ar>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=W(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>bY//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aQ(23,{b=K,v=x.dp*(30+a.rnd(30))//100},true)end
r7=23
end
if x.tn then
local ar=(y.pop(c)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=P(50,x.cc+(ar-x.cc)//12)local h8=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(h8>x.r and 1 or h8<x.r and-1 or 0)end
if x.ag%8==0 then bg(c.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aQ(33,{b=K,p=a.rnd(900),v=aL(c,j)*3})end
r7=33
end
if g.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aQ(12+a.rnd(3),{b=K})end
if g.id~='bank'and g.id~='paper'then HE(K,x,c,j)end
if r7 and Z-(l.mg or-99)>=70 and a.rnd(5)==1 and aQ(r7+a.rnd(3),{b=K,p=a.rnd(900),v=bY*12//100})then l.mg=Z end
end
zOo[21]=function(c,Q)local g=ag.list[Q]local dx,an=y.land(c),y.cost(c,g)if dO(an+dx)then return end
local j=y.build(c,Q,false,2)if not j then return a.note(d(-838))end
aC('hero',{c.id,'gov'},dx,'land');aC('hero',{c.id,'biz'},an,'build')ac(c.id*1000+j)a.Legacy.site(c,j,g)a.note(ah(d(-6729),
G(ak:get(50)[an<30000 and 1 or an<150000 and 2 or 3][bh(c.id,j,86)%5+1]),ag.weeks(g)))end
zOo[22]=function(K,bT)
local c,j,g,x=_(K)if not x or not pt(c)then return end
local dZ=type(bT)=='number'and ak:get(48)[bT]if not ea(dZ and a.px(ag.cost(g))*dZ[4]//100 or a.px(ag.cost(g))*(bT=='lv'and 30 or 15)//100*x[bT],{c.id,'biz'},true)then return end
if dZ then x.rm=x.rm..dZ[1]else x[bT]=x[bT]+1 end
local f=c.plots[j];c.plots[j]=y.setCond(f,M(10,y.condOf(f)+1));y.touch(c)a.note(d(-6733))return true
end
zOo[23]=function(o)local k=qq[o];local dZ=k and ak:get(48)[k];return dZ and(C0[dZ[1]]or's')end
zOo[24]=function(o)local k=qq[o];local dZ=k and ak:get(48)[k];return dZ and{G(dZ[2]),dZ[3]and a.cap(G(dZ[3]))..'.'or d(-6734)}end
zOo[25]=function(o,g)local k=qq[o];local dZ=k and ak:get(48)[k];return dZ and a.px(ag.cost(g))*dZ[4]//100 or 0 end
zOo[26]=function(c,j)local K=aD.of(c,j)if not K then return''end
local x,F=q().f[K],{}for o in x.rm:gmatch('.')do for k,dZ in ipairs(ak:get(48))do if dZ[1]==o then F[#F+1]=qr:sub(k,k);break end end end
return string.rep(ci(c,j).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
zOo[27]=function(c,j)local K=aD.of(c,j)if not K then return end
local B,B,g,x=_(K)local gH,an,F=g.cat=='prod',a.px(ag.cost(g)),{}if x.lv<(gH and 3 or 4)then F[1]={gH and'Y'or'A',gH and d(-6735)or d(-6736),au(an*3//10*x.lv),function()return hI(K,'lv')end}end
for k,dZ in ipairs(ak:get(48))do
local cL=select(2,x.rm:gsub(dZ[1],''))if(dZ[5]==3 or dZ[5]==(gH and 1 or 2))and y.pop(c)>=(dZ[7]or 0)and a.year()>=(dZ[8]or 0)and cL<dZ[6]and#x.rm<2+g.jobs//10 then
F[#F+1]={qr:sub(k,k),G(dZ[2]),au(an*dZ[4]//100),function()return hI(K,k)end}
end
end
return F
end
zOo[28]=function(K,bz)local c,j,g=_(K)if not g or not pt(c)then return end
local f=c.plots[j]if not bz and(y.condOf(f)<2 and not a.note(d(-6737))or not ea(a.px(ag.cost(g))//20,{c.id,'biz'},true))then return end
c.plots[j]=f&~(255<<8|3<<6)|(bz and 2<<6 or 0)y.touch(c)a.note(bz and d(-6738)or d(-6739))end
zOo[29]=function(K)local c,B,g,x=_(K)local b=S()if not x or not pt(c)or cI(120)then return end
if x.sd==g0()or b.energy<20 then return a.note(d(-6740))end
a.st.min=a.st.min+120
x.sd=g0();b.energy=b.energy-12;x.r=M(100,x.r+3)local e=1
for D=2,4 do if sC(c,x.k,D)>sC(c,x.k,e)then e=D end end
x.hm,x.ho=gR(),e
a.note(d(-6741)..a.lower(G(ak:get(jS[g.id])[e]))..'.')end
zOo[30]=function(K,k,nJ)local c,j,B,x=_(K)local si=K
if nJ then si=select(2,nT('rv'))end
local n=si and q().f[si].rv
if not x or cI(nJ and 120 or 90)or not nJ and(not n or not pt(c))then return end
local h,F=ak:get(nJ and 37 or 11)[k],{}if not dI(h[2],{b=K,rb=si,p=n and n.p},{t=c,i=j,f=x,r=n},F)then return end
a.st.min=a.st.min+(nJ and 120 or 90)if nJ then x.cd=g0()else n.d=g0()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
zOo[31]=function(K,k)local c,j,B,x=_(K)local n=x and x.rv
if not n or not pt(c)or dO(k)or cI(60)then return end
a.st.min=a.st.min+60
n.d=g0()local p,i,cB=k*100//P(1,aL(c,j)*(25+n.s)//10*(n.t==2 and 125 or n.t==3 and 95 or n.t==4 and 120 or 100)//100*P(70,100-6*(n.k or 0))//100),{b=K,p=n.p},ak:get(12)if p>=100 then
aC('hero',{c.id,'biz'},k,'biz')n.m,n.u,n.sh,n.owe='gone',g0()+(130+a.rnd(80))*7,80,nil
bg(c.id,4)return a.note(ck(G(cB[2]),i))end
if p<40 then n.k=(n.k or 0)-1 end
a.note(ck(G(n.t==4 and cB[1]or p>=75 and cB[3]or p>=40 and cB[4]or cB[5]),i))end
zOo[32]=function(O,z)local h,k=ee(O,z)if not h then return end
a.note(d(-6742)..au(b2({h.town,'biz'},h.v*85//100))..'.')
table.remove(O,k)end
zOo[33]=function(K)local c,j=im(K)local U,am=X.run(X.by.sell,nil,j)if not U then return a.note(am)end
q().f[K]=nil
s.back()end
zOo[34]=function(e,O,x,K,ad)local u={'g'}for k,f in ipairs(O)do local w=k+(ad or 0);u[k+1]={G(f),function()x[K]=w end,x[K]==w}end
e[#e+1]=u
end
zOo[35]=function()return{{'h',d(-6743)},{'t',d(-6744)}}end
end
do
local BJ,Ds,E,J,M,P,R,S,V,W,a,aK,ac,ag,aj,bg,br,bs,cA,d,dw,e2,fN,fh,gE,hN,iH,j6,jE,jy,kv,lb,ns,nv,oH,s,sn,u_,uq,uw,vx,x4,y=Sim.coldEnv[6949]()
zOo[36]=function(c,k,aP)a.pay(c.biz>=k and{c.id,'biz'}or'world','hero',k,aP or'gift')end
zOo[37]=function(c,k,aP,aB)k=M(k,P(0,S().cash));a.pay('hero',{c.id,aB or'folk'},k,aP or'gift');return k end
zOo[38]=function(f)return f>=80 and d(-5848)or f>=60 and d(-5849)or f>=40 and d(-306)or f>=20 and d(-7182)or d(-7183)end
zOo[39]=function(z,eG,bQ)
if a.Games and a.Games[z]then return a.Games[z](eG,bQ)end
bQ(W(35+E.q(eG and eG.q or 5)*10+a.rnd(30),0,100))end
zOo[40]=function(Q,z,N,bN)if a.Law and a.Law.crime then return a.Law.crime(Q,z,N)end
local k=hN(a.st.towns[z],N,'fine','gov')
E.fx({mood=-20})a.news({'1V7','1V7'},0,bN,a.money(k))end
zOo[41]=function(aG,dT)a.st.min=a.st.min+aG;if dT then S().energy=S().energy-dT end end
zOo[42]=function(c)local n=ac(c.id);n.e=(n.e or 0)+1;n.kv,n.no=nil,nil end
zOo[43]=function(c)return a.hash(a.st.seed,J.natOf(c),971)%10+1 end
zOo[44]=function(z)return a.T(nv[z][1])end
zOo[45]=function(c,z,an)
local lj=nv[z]if not lj or c.projects and c.projects[z]then return d(-7188)end
local iD=V.scales(c)if lj.build and not(z=='gift'and y.has(c,'heal1'))then
local _
for j,f in ipairs(c.plots)do
if f==0 or y.ownerOf(f)~=2 and y.stageOf(f)==2 and y.condOf(f)==0 then _=j;break end
end
if not _ or not y.build(c,ag.by[lj.build],true,z=='coop'and 0 or 1,_)then
return d(-7189)end
c.plots[_]=y.setCond(c.plots[_],10)if a.TownArt then a.TownArt.forget()end
end
c.projects=c.projects or{}c.projects[z]=true
y.touch(c)a.Legacy.project(c,z,iD,an)a.news({'1mM','1mM'},0,y.pair(c),lj[1])end
zOo[46]=function(c,K)local k=0
for z in pairs(c.projects)do
local lj=nv[z]if lj then k=k+(lj[K]or 0)end
end
local ch=(c.projects.untilDay or 0)-a.st.day
if ch>0 then k=k-(K=='econ'and 40 or 3)*ch//(5*336)end
return k
end
zOo[47]=function(c)local cl,i6=cA(c),jE(c).safe
if cl>=8 or i6>=9 or S().mayor==c.id then return false end
local n=a.st.civ and a.st.civ.t[c.id]return a.hash(a.st.seed,c.id*61+(n and n.e or 0),972)%60+(8-cl)*5+(8-i6)*3>=44
end
zOo[48]=function(w)local Y,o=jy(),fh();if Y then Y.susp=W(Y.susp+w,0,100)else o.dirt=W(o.dirt+w,0,100)end end
zOo[49]=function(z)for B,u in ipairs(fh().gw)do if u.c==z and not u.e then return u end end end
zOo[50]=function()local o=fh()local hi=o.hunt
if not hi then return 0 end
o.hunt=nil
return hN(a.st.towns[hi[4]],hi[2],'seized','gov')end
zOo[51]=function(i)local p=fh().hits[i.c];if p then p.left=P(1,p.left-6)end end
zOo[52]=function(i,c)local k=M((6+a.rnd(24))*R,P(0,c.folk))a.pay({c.id,'folk'},'hero',k,'loot')if a.rnd(4)==1 then iH('loot',c.id,60*R,{'1mY','1mY'});return a.F(d(-7203),a.money(k))end
return a.F(d(-7204),a.money(k))end
zOo[53]=function(i,c)if BJ(c)and a.rnd(2)==1 then
oH(c);bg(c.id,4)return d(-7205)
end
end
zOo[54]=function(i)local o=fh()local hi=o.hunt
if not hi then return end
local k=M(P(0,S().cash),hi[2]//5)
a.pay('hero','world',k,'bribe')if k>=hi[2]//10 then o.hunt=nil;return a.money(k)..d(-7207)end
hi[3]=a.st.day+30
return a.money(k)..d(-7208)
end
zOo[55]=function()local k=kv();return a.F(d(-7209),a.money(k))end
zOo[56]=function(b0,av,aX,a_)s.ask(b0,av,aX,a_)end
zOo[57]=function(bN)local o,b=fh(),S()o.camp=nil
local Y=o.of
if not Y then return end
o.of,b.mayor,o.run=nil,nil,a.st.day
oH(a.st.towns[Y.c])bs(bN,0)a.note(a.T(bN))
end
zOo[58]=function(o,eu)local b,c=S(),a.st.towns[eu.c]o.camp,o.run=nil,a.st.day
if b.town~=eu.c then bs({'1mq','1mq'},0);return end
o.camp=eu
local lg=W(vx(c)+a.rnd(11)-6,8,94)
o.camp=nil
if lg<51 then
bg(c.id,5)bs({'1mr','1mr'},0,lg)return
end
if b.job then E.lose({'1ms','1ms'})end
oH(c)b.mayor=c.id
o.of={c=c.id,left=48,appr=W(lg+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}bs({'1mt','1mt'},0,lg,y.pair(c))a.Bio.mile('mayor',y.pair(c))
end
zOo[59]=function(c,dW)if not dW[5]then return true end
for z in dW[5]:gmatch('%S+')do if y.count(c,z)>0 then return true end end
return false
end
zOo[60]=function(c,Y,dW)return uq(c,dW)and lb(c)*92//100*dW[3]//100*(Y.b[dW[1]]or 100)//100 or 0 end
zOo[61]=function(c,Y)local k=0
for B,dW in ipairs(ns)do
if uq(c,dW)then k=k+dW[4]*((Y.b[dW[1]]or 100)-100)//10 elseif dW[1]=='care'or dW[1]=='edu'then k=k-5 end
end
return k
end
zOo[62]=function(c,Y,k)local a3=k*100//P(1,c.gov)a.pay({c.id,'gov'},'hero',k,'theft')Y.took=Y.took+k
Y.susp=M(100,Y.susp+W(6+a3*3//2,7,100))E.fx({mood=-2-a3//14})if a3>=30 then Y.appr=P(0,Y.appr-a3//5)end
bs({'1oN','1oN'},0,a.money(k))return a.T(e2:get('steal')[a3>=80 and 4 or a3>=30 and 3 or a3>=5 and 2 or 1])end
zOo[63]=function(c)local al={}for z,p in ipairs(a.st.towns)do
if p.nat~=c.nat then
local v=J.dist(c.cells[1],p.cells[1])local D=al[p.nat or 1]if not D or v<D[2]then al[p.nat or 1]={z,v}end
end
end
local F={}for B,D in pairs(al)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for g=4,#F do F[g]=nil end
return F
end
zOo[64]=function(Y,g)return W(({66,84,78})[g]+(E.q(3)+E.q(6))*3-Y.susp*({35,20,75})[g]//100,5,95)end
zOo[65]=function(c,g)return g==1 and sn(c)*3 or g==2 and P(50*R,S().cash//6)or 0 end
zOo[66]=function(c,Y,ar,g)local b,o=S(),fh()local il=Y.took
local p=a.st.towns[ar]gE(M(240,a.DAY-a.st.min))a.pay('hero','world',M(b.cash,dw(c,g)),'fare')
E.fx({mood=-8})local U=a.rnd(100)<=uw(Y,g)if U then
j6({'1oh','1oh'})bg(c.id,-60)if b.home and not b.home.own then b.home=nil end
b.town,b.seen[ar]=ar,true
if il>0 then o.hunt={J.natOf(c),il,a.st.day+25+a.rnd(40),c.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(c),il,0,c.id}kv()j6({'1oi','1oi'})
bg(c.id,-40)end
iH(il>0 and'embezzle'or'flight',c.id,U and il or 0,il>0 and{'1oj','1oj'}or{'1ok','1ok'})s.home('place')if not U then return a.T(e2:get('way')[g][3])end
return a.F(d(-7343),y.name(p),J.natName(J.natOf(p)))end
zOo[67]=function(o,Y,b)local q=a.st
local c=q.towns[Y.c]local fw,he={c.id,'gov'},{c.id,'folk'}for g,i in pairs(Y.acts or{})do i[2]=i[2]-1;if i[2]<=0 then Y.acts[g]=nil;y.touch(c)end end
local v=0
for B,dW in ipairs(ns)do v=v-(u_(c,Y,dW)-u_(c,{b={}},dW))end
if v>0 then a.pay(he,fw,M(v,P(0,c.folk)),'tax')elseif v<0 then a.pay(fw,he,M(-v,P(0,c.gov)),'services')end
if Y.debt>0 then
local k=M(Y.dw,Y.debt,P(0,c.gov))a.pay(fw,'world',k,'loan');Y.debt=Y.debt-(k>0 and k or Y.dw)if Y.debt<0 then Y.debt=0 end
end
local i=Y.tax>=16 and-5 or Y.tax>=13 and-2 or Y.tax<=6 and 2 or 0
Y.acc=Y.acc+x4(c,Y)i=i+Y.acc//10;Y.acc=Y.acc%10
if Y.appr>65 then i=i-1 end
if b.town~=Y.c then Y.away=Y.away+1;if Y.away>=2 then i=i-4 end else Y.away=0 end
Y.susp=P(0,Y.susp-1)
if Y.susp>8 and a.rnd(100)<=Y.susp//3+M(10,Y.took*20//lb(c))then
local il=Y.took
if b.town==Y.c or J.natOf(E.town())==J.natOf(c)then
o.hunt={J.natOf(c),il,0,c.id}if not a.Law then kv()end
elseif il>0 then o.hunt={J.natOf(c),il,q.day+25+a.rnd(40),c.id}end
j6({'1p3','1p3'})iH(il>0 and'embezzle'or'corrupt',c.id,il,il>0 and{'1oj','1oj'}or{'1p2','1p2'})return
end
if q.day>=Y.next and b.town==Y.c then
local dc=o.ms or 0
if dc==32767 then dc=0 end
local j=a.rnd(15)while dc>>(j-1)&1==1 do j=j%15+1 end
if aj.push('m'..j,{c=Y.c})then o.ms,Y.next=dc|1<<(j-1),q.day+(q.detail==3 and 14 or 28)+a.rnd(21)end
end
if c.gov<lb(c)//4 then
i=i-6
bs({'1p4','1p4'},0,a.money(c.gov))
else
local ba=a.rnd(100)if ba<=8 then i=i-4;bs({'1p5','1p5'},0)elseif ba>=92 then
local k=br(c,130)a.pay('world',fw,k,'fair');i=i+3
bs({'1p6','1p6'},0,a.money(k))
end
end
Y.appr=W(Y.appr+i,0,100)if Y.appr<22 then j6({'1p7','1p7'});return end
a.pay(fw,'hero',M(sn(c),P(0,c.gov)),'wages')Y.left=Y.left-1
if Y.left>0 then return end
local lg=W(Y.appr*82//100+8-Y.susp//4+a.rnd(9)-5,5,92)Y.terms=Y.terms+1
if Y.terms>=3 then j6({'1p8','1p8'})
elseif lg>=51 then Y.left=48;bs({'1p9','1p9'},0,lg)else j6({'1pA','1pA'})end
end
zOo[68]=function(o,b,t)local q=a.st
local c=q.towns[t.c]local v=aK:get(t.k)local bc=b.town==c.id and not b.jail
local bK=y.pop(c)
o.hits[c.id]={k=t.k,y=a.year(),n=bK,left=v[3]}y.leave(c,bK*(100-v[4])//100)local jq=false
for j=1,#c.plots do
local f=c.plots[j]local g=ag.list[f&63]if g and y.stageOf(f)==0 then
local n=a.hash(q.seed,q.day,c.id*1000+j,772)%100
local ci=y.ownerOf(f)==2 or b.home and b.home.town==c.id and b.home.plot==j or b.job and b.job.town==c.id and b.job.plot==j
if ci then jq=y.ownerOf(f)==2 or jq;c.plots[j]=y.setCond(f,P(1,y.condOf(f)-3-n%4))elseif n<25 and g.id~='townhall'and(y.scan(c).n[f&63]or 0)>1 then
y.close(c,j,'doom')if n<9 then c.plots[j]=y.setCond(c.plots[j],0)end
else c.plots[j]=y.setCond(f,P(1,y.condOf(f)-1-n%3))end
end
end
y.touch(c)bs({'1pC','1pC'},0,v[1],y.pair(c))
if jq then bs({'1pD','1pD'},0,y.pair(c))end
if not bc then return end
if o.warn then o.warn=nil;bg(c.id,15)end
if not(o.keep and q.day-o.keep<15)then
local k=M(b.cash//5,150*R)
if k>0 then a.pay('hero',{c.id,'folk'},k,'lost');bs({'1pE','1pE'},0,a.money(k))end
end
if a.rnd(100)<=v[5]then E.fx({health=-M(b.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then b.health=0;b.hurt={doom=100};return end
aj.push('doom',{c=c.id,k=t.k})end
zOo[69]=function(u)local q,b=a.st,S()local c=q.towns[u.c]local r=fN:get(u.k)u.e=a.year()if u.k=='rail'then
for B,n in ipairs(J.roadsOf(c.id))do
if n[4]~=1 and y.rail(q.towns[n[1]==c.id and n[2]or n[1]])then n[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
y.touch(c)if u.me>=25 then
u.nm=true
bg(c.id,25);E.fx({mood=20})bs({'1pH','1pH'},0,r[1],y.pair(c))end
bs({'1pI','1pI'},0,r[1],y.pair(c),r[3])
if b.town==c.id then aj.push('gwo',{c=c.id,w=u.k})end
end
zOo[70]=function(u)return fN:get(u.k)[2]*br(a.st.towns[u.c],100)//1500 end
zOo[71]=function(g)local r=fN:get(g)local l=a.T(r[3])..'. '..a.F(d(-7383),'+'..r[6])if r[7]then l=l..' '..a.F(d(-7384),a.T(Ds[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if g=='rail'then l=l..' '..d(-7385)end
return l
end
zOo[72]=function()local o=fh()o.pop={}for z,c in ipairs(a.st.towns)do o.pop[z]=y.pop(c)end
end
zOo[73]=function(c)local n=ac(c.id);local u=a.hash(a.st.seed,c.id*59+(n.e or 0),974)%100;return u<45 and 1 or u<80 and 2 or 3 end
end
do
local Au,Br,E,G,J,M,P,R,S,W,a,aJ,aK,ag,ah,aj,d,dE,dI,dn,eC,ec,fF,fR,ff,jt,ms,np,p,rV,rm,s,s3,sI,sO,v2,vR,x6,xI,xR,xX,xj,y,z0=Sim.coldEnv[6950]()
zOo[74]=function(bN,i,e)if a.Press then a.Press.note('law',bN,0,i,e)else a.news(bN,0,i,e)end
a.note(ah(G(bN),G(i),G(e)))end
zOo[75]=function(z,i,bQ)local h3=a.Games and a.Games[z]
if h3 then return h3(i,bQ)end
bQ(W(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
zOo[76]=function(k)return k<8 and d(-7886)or k<20 and d(-7887)or k<40 and d(-7888)
or k<60 and d(-7889)or d(-7890)end
zOo[77]=function(eI)local l=''for j,z in ipairs(eI)do local k=G(aK:get(z)[1]);l=j==1 and k or l..', '..a.lower(k)end
return l
end
zOo[78]=function(bn,bc,Q)local al,bY,c5
for B,c in ipairs(a.st.towns)do
if J.natOf(c)==bn then
if c.cap then bY=c end
if ag.by[Q]and y.count(c,Q)>0 then
local v=J.dist(c.cells[1],bc.cells[1])if not c5 or v<c5 then al,c5=c,v end
end
end
end
return al or bY or bc
end
zOo[79]=function(aH,Q,d5,ch,cx,N)a.Story.court()local xy=a.st.hero;xy.cases=(xy.cases or 0)+1
a.Self.mark('crook',ch and ch>=30 and 2 or 1)local q,cl=a.st,dE()local g=aK:get(Q)if not g then Q='theft';g=aK:get(Q)end
local c=q.towns[aH]or E.town()ch=P(ch or 0,g[2])*(4+M(4,cl.terms))//4
if(cl.prob or 0)>q.day then ch=ch+P(10,ch//4);cl.prob=nil end
local bn,aE=J.natOf(c),nil
for B,o in ipairs(cl.cs)do if o.nat==bn then aE=o end end
if aE then
local bt
for B,z in ipairs(aE.ch)do bt=bt or z==Q end
if not bt then aE.ch[#aE.ch+1]=Q end
aE.fine=M(1000000000,aE.fine+d5)aE.days=M(60000,P(aE.days,ch)+M(aE.days,ch)//2)else
aE={nat=bn,town=c.id,court=vR(bn,c,'court').id,ch={Q},due=q.day+(cx or 3),fine=d5,days=ch,sum=0}cl.cs[#cl.cs+1]=aE
end
aE.sum=M(500000000,aE.sum+(N or 0))if g[3]==1 then aE.kills=(aE.kills or 0)+1 end
if g[3]==2 and a.Army and a.Army.war and a.Army.war()then aE.war=1 end
return aE
end
zOo[80]=function(Q,aH,N,hZ)local q=a.st
local b=q and q.hero
if not b or b.dead then return false end
local c=q.towns[aH]or E.town()N=M(N or 0,500000000)if not hZ and a.rnd(100)>sO(c)then return false end
local aE=ff.open(c.id,Q,N>0 and N*2 or 60*R,Q=='treasury'and v2(c,N)or 0,3,Q=='treasury'and N or 0)
if Q=='treasury'and N//2>=c.gov//3+N//3 then aE.grand=1 end
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=P(0,f.rel-18)end end
aJ({'1xV','1xV'},(aK:get(Q)or aK:get('theft'))[1])
return true
end
zOo[81]=function(aE)local g,fY=100,aE.speech
if aE.lawyer then g=aE.lawyer==2 and 60 or 78 end
if fY then g=g*(fY>=26 and 60 or fY>=16 and 75 or fY>0 and 88 or 110)//100 end
if aE.plea then g=g*(aE.plea=='back'and 55 or 70)//100 end
g=g*(100-a.Self.regard(a.st.towns[aE.town])*7)//100
g=g*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return g
end
zOo[82]=function(aE,cA)local k=aE.kills or 0
return cA.death and(k>=2 or cA.harsh>=2 and(k>=1 or aE.war==1)or cA.harsh==3 and aE.grand==1)or false
end
zOo[83]=function(aE)local cA=ff.code(aE.nat)local v,k=aE.days*cA.k//10*Br(aE)//100,aE.kills or 0
local e=v*5//4
return M(v*3//4,cA.top),M(e,cA.top),x6(aE,cA)and'death'or(e>cA.top or k>=1)and cA.life and(e>cA.top or k>=2 or cA.harsh>=2)and'life'or nil
end
zOo[84]=function(ch,aL,oi,gl)return(aL+M(ch,25*ec)*oi//100+2)//5*5*R*(gl and 4 or 1)end
zOo[85]=function(aE)local cl=dE()local k=W(6+p(4)*6+p(5)*6+rm(aE.town)//5+(aE.lawyer and 22 or 0)+(aE.speech or 0)+(cl.lore>=50 and 15 or 0)-7*M(4,cl.terms),2,75)if aE.plea then return 0 end
return(k+(aE.lawyer==2 and 10 or 0))*(aE.days>10*ec and 45 or aE.days>2*ec and 65 or aE.days>200 and 85 or 100)//100
end
zOo[86]=function(C)if C.kill then return d(-7904)..P(0,C.kill-a.st.day)end
if C.kind=='life'then return d(-7905)..eC(C.served)end
return d(-7906)..eC(C.left)..d(-1576)..eC(P(C.total,C.left+C.served))
end
zOo[87]=function(aE,ch,Q)local q,b,cl=a.st,S(),dE()local bc,Z=E.town(),a.st.day
b.traits=b.traits or{}b.traits.record,b.traits.recDay,b.shame=true,Z,bc.id
if b.job then E.lose({'1xZ','1xZ'})end
local C={left=ch,total=ch,served=0,kind=Q,kills=aE.kills,ch=aE.ch,nat=aE.nat,day=Z,act=1,resp=15,guard=50,dig=0,asked=-99,next=Z+8+a.rnd(4),kill=Q=='death'and Z+90+a.rnd(60)or nil}if ch>7 then
local ar=vR(aE.nat,bc,'prison')if ar~=bc then
C.from,b.town,b.seen[ar.id]=bc.id,ar.id,true
aJ({'1xa','1xa'},y.pair(ar))end
if b.fame then for z,x in pairs(b.fame)do if x>0 then b.fame[z]=x*45//100 end end end
for B,f in ipairs(b.pp)do if f.rel then f.rel=P(5,f.rel*3//4)end end
if b.mayor then
if a.Mayor and a.Mayor.fall then a.Mayor.fall()end
b.mayor=nil
a.news({'1xb','1xb'},0)end
if b.home and b.home.rent then b.home=nil end
end
cl.terms=cl.terms+1
q.scenes={}b.jail=C
aj.push('lawsaid',{s=Q or ch})if cl.terms<=2 then aj.push('jail',{k=cl.terms==2 and'back'or'first'})else C.next=Z+3 end
end
zOo[88]=function(Q,ch)jt({nat=rV(),ch={aK:get(Q)and Q or'debt'}},ch)end
zOo[89]=function(C,k,bN,i)C.kind,C.kill=nil,nil
C.total,C.left=C.served+k,P(1,k)aJ(bN,i)end
zOo[90]=function(C)if C.kind=='death'then return s3 end
if C.kind=='life'then return ff.code(C.nat).board end
return C.total*(C.total>8*ec and 66 or 50)//100
end
zOo[91]=function(C)return W(C.guard-10+p(5)*4+dE().lore//6-dE().terms*8-(C.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
zOo[92]=function(C,gl)return W(14+ff.code(C.nat).indep*3+(gl and 22 or 0)+p(4)*4,5,80)end
zOo[93]=function(C)local b=S()return W(6+C.served*3//ec+rm(b.town)//8+(C.guard-50)//5+(b.vet and 8 or 0)-(C.kills or 0)*8+(b.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
zOo[94]=function()local C,Z=S().jail,a.st.day
local eh=xX(C)-C.served
if eh>0 then return a.note(C.kind=='death'and d(-7910)or d(-7911)..eC(eh)..'.')end
if Z-C.asked<14 then return a.note(d(-7912))end
C.asked=Z
if a.rnd(100)<=Au(C)then
C.left,C.kind,C.kill=1,nil,nil
a.note(d(-7913))else a.note(d(-7914))end
end
zOo[95]=function(C,gl)local cA=ff.code(C.nat)a.pay('hero',{vR(C.nat,E.town(),'court').id,'biz'},fF(C.total,60,15,gl),'lawyer')C.app=1
if a.rnd(100)>xI(C,gl)then return aJ({'1xh','1xh'})end
if C.kind=='death'and cA.life then
C.kind,C.kill='life',nil
aJ({'1xi','1xi'})elseif C.kind then dn(C,cA.top*4//5,{'1xj','1xj'},eC(cA.top*4//5))
else
local v=P(1,C.left*(45+a.rnd(30))//100)dn(C,v,{'1xk','1xk'},eC(v))end
end
zOo[96]=function(C)C.beg=a.st.day
if a.rnd(100)>xR(C)then return a.note(d(-7919))end
if C.kind=='death'then
C.kind,C.kill='life',nil
aJ({'1xm','1xm'})elseif C.kind=='life'then dn(C,15*ec,{'1xn','1xn'})
else dn(C,P(1,C.left//2),{'1xo','1xo'})end
end
zOo[97]=function()local b=S()local C=b.jail
fR('escape',{q=3,q2=6,plus=C.resp//10},function(bG)if bG>=50 then
local fI=C.kind and 25*ec or C.left
b.jail=nil
ff.open(b.town,'escape',200*R,M(25*ec,fI)+40+M(ec,fI//4),10).kills=C.kills
aJ({'1xp','1xp'})s.home('place')else
local ad=P(25,M(C.total,9000)//10)
C.dig,C.guard=20,P(0,C.guard-30)if not C.kind then C.left,C.total=C.left+ad,C.total+ad end
b.health=P(8,b.health-10)aJ({'1xq','1xq'},eC(ad))s.back()end
end)end
zOo[98]=function(aE)local q,b,cl=a.st,S(),dE()
local cA,l=ff.code(aE.nat),Br(aE)if a.rnd(100)<=z0(aE)then
return aJ({'1xr','1xr'},ms(aE.ch))
end
local v,k=aE.days*cA.k//10*l//100*(75+a.rnd(50))//100,aE.kills or 0
if x6(aE,cA)and a.rnd(100)<=(cA.harsh==3 and 60 or 35)*l//100+(k>=2 and 20 or 0)then
jt(aE,s3,'death')return aJ({'1xs','1xs'})
end
if cA.life and(v>cA.top or a.rnd(100)<=(k>=2 and 50 or k==1 and(cA.harsh==3 and 35 or cA.harsh==2 and 14 or 0)or 0)*l//100)then
jt(aE,s3,'life')return aJ({'1xt','1xt'})end
v=M(v,cA.top)if not cl.prob and cl.terms==0 and not(b.traits and b.traits.record)and v<=90 and b.cash<aE.fine then
cl.prob=q.day+ec//2
return aJ({'1xu','1xu'})elseif b.cash>=aE.fine and v<=21 or aE.lawyer and v<=120 and a.hash(q.seed,aE.town,q.day)%10<cA.indep then
local N=M(b.cash,v<=21 and aE.fine or aE.fine+v*4*R)a.pay('hero',{aE.town,'gov'},N,'fine')return aJ({'1xv','1xv'},a.money(N))end
jt(aE,P(1,v))aJ({'1xw','1xw'},eC(v))
end
zOo[99]=function(cl,j)local aE,Z=cl.cs[j],a.st.day
if rV()~=aE.nat then
if not aE.absent and Z>=aE.due+30 then
aE.absent,aE.days,aE.fine=Z,M(60000,aE.days*115//100+7),aE.fine//2*3
aJ({'1xx','1xx'})
elseif aE.absent and not aE.kills and Z>aE.absent+W(aE.days,3*ec,15*ec)then
table.remove(cl.cs,j)aJ({'1xy','1xy'})
end
return
end
if Z<aE.due then return end
if aE.days>60 and not aE.asked then
aE.asked=1
if aj.push('lawday',{n=aE.nat})then return end
end
table.remove(cl.cs,j)sI(aE)end
zOo[100]=function(aq)local b,cl,F=S(),dE(),''local C=b.jail
for g,w in pairs(aq)do
if g=='resp'or g=='guard'or g=='dig'then if C then C[g]=W(C[g]+w,0,100)end
elseif g=='days'then if C and not C.kind then C.left,C.total=P(1,C.left+w),P(1,C.total+w)end
elseif g=='cash'then a.pay('world','hero',w,'prison')elseif g=='lore'then cl.lore=M(100,cl.lore+w)end
end
a.Self.apply(aq,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if b.health<8 then b.health=8 end
for j=1,5,2 do
local w=aq[xj[j]]if w and C then F=F..G(xj[j+1])..(w>0 and'+'or'')..w..'.'end
end
return F
end
zOo[101]=function(i)local F={}for j,D in ipairs(np:get(i.k).o)do
F[j]={D[1],function()local n,c=D[2],D.test
if c and a.rnd(100)>c[1]+p(c[2])*c[3]+(c[4]and p(c[4])*c[5]or 0)then n=D[3]end
return G(n[2])..dI(n[1])end}end
return F
end
zOo[102]=function(i)local aE=ff.case(i.n)return(ah(d(-7937),
aE and ms(aE.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',S().sex==2 and'%2'or'%1'))end
zOo[103]=function(i)local b,aE=S(),ff.case(i.n)or{}local D={{{'1y2','1y2'},function()if aE.speech or aE.lawyer then return d(-7939)end
aE.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return aE.speech>0 and d(-7940)or d(-7941)
end},{{'1y6','1y6'},function()aE.plea='guilty'return d(-7943)
end}}local iY=aE.sum or 0
if iY>0 and b.cash*2>=iY then
D[3]={function()return d(-7944)..a.money(M(b.cash,iY))end,function()a.pay('hero',{aE.town,'gov'},M(b.cash,iY),'fine')aE.plea,aE.grand,aE.sum='back',nil,0
return d(-7945)end}end
return D
end
end
Sim.ov=zOo error('',0)
