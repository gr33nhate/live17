local zOo={}
do
local Bd,FB,G,L,N,T,V,W,Z,a,a6,aA,aB,aI,aM,ad,af,ag,ak,aq,b4,bR,bw,cH,cZ,d,dM,dP,dy,eb,g3,gj,gr,hJ,i1,mL,o7,o8,oh,q,rd,s,w,yp=Sim.coldEnv[7203]()
zOo[1]=function(I,x,b,j,f)
local c,Y,n=W(),gr(),q()x.ag=x.ag+1
x.w=w.yield(b,j)for C,k in ipairs{'bo','dl','id'}do if x[k]then x[k]=x[k]>1 and x[k]-1 or nil end end
if w.stageOf(b.plots[j])~=0 then return end
if x.m>0 then
local k=yp(b,j,x.m)if c.cash>=k then aA('hero',{b.id,'folk'},k,'wages')
else x.m,x.mp=0,nil;a.news({'1To','1To'},0,w.pair(b))end
end
if i1[f.id]then
local cO=rd(b,x.k,x.o)x.sm=x.was==x.o and L(5,(x.sm or 0)+1)or 0;x.was=x.o
x.r=V(x.r+(cO==0 and-2 or cO-1),5,(c.town==b.id or x.m>0)and 100 or N(45,x.r-2))if c.town==b.id and a.rnd(4)==1 then aM(15+a.rnd(7),{b=I})end
end
local bO,qI=w.price(b,j)if x.bl then
local at=L(bO*(60+x.tr*85//100)//100,N(0,b.folk)*2)x.dp=N(0,x.dp+(at-x.dp)*(at>x.dp and 6 or 14)//100)
if x.ag%4==0 then x.tr=V(x.tr+1+(2-x.bl)+(60-x.tr)//16,2,95)end
if x.dp>bO//2 and a.rnd(10000)<=(x.bl==1 and 2 or x.bl==2 and 6 or 7)*(x.tr<35 and 60 or 20)then aM(23,{b=I,v=x.dp*(30+a.rnd(30))//100},true)end
qI=23
end
if x.tn then
local at=(w.pop(b)*2//5+100)*(x.tn==1 and 25+x.r*9//10 or x.tn==2 and 45+x.r*3//4 or 40+x.r//2)//100
x.cc=N(50,x.cc+(at-x.cc)//12)local hv=x.tn==1 and 82 or x.tn==2 and 22 or 34
if x.ag%2==0 then x.r=x.r+(hv>x.r and 1 or hv<x.r and-1 or 0)end
if x.ag%8==0 then bw(b.id,x.r>=60 and 2 or x.r<25 and-1 or 1)end
if a.rnd(1000)<=(x.tn==2 and 14 or x.tn==1 and 4 or 2)then aM(33,{b=I,p=a.rnd(900),v=aI(b,j)*3})end
qI=33
end
if f.cat=='prod'and a.rnd(10000)<=(x.m==0 and 300 or x.m==1 and 255 or x.m==2 and 150 or 75)*(x.rm:find('n',1,true)and 7 or 10)//10 then aM(12+a.rnd(3),{b=I})end
if f.id~='bank'and f.id~='paper'then FB(I,x,b,j)end
if qI and Y-(n.mg or-99)>=70 and a.rnd(5)==1 and aM(qI+a.rnd(3),{b=I,p=a.rnd(900),v=bO*12//100})then n.mg=Y end
end
zOo[2]=function(b,M)local f=af.list[M]local dZ,al=w.land(b),w.cost(b,f)if dy(al+dZ)then return end
local j=w.build(b,M,false,2)if not j then return a.note(d(-831))end
aA('hero',{b.id,'gov'},dZ,'land');aA('hero',{b.id,'biz'},al,'build')Z(b.id*1000+j)a.Legacy.site(b,j,f)a.note(ag(d(-6005),
G(ak:get(50)[al<30000 and 1 or al<150000 and 2 or 3][a6(b.id,j,86)%5+1]),af.weeks(f)))end
zOo[3]=function(I,bK)
local b,j,f,x=ad(I)if not x or not oh(b)then return end
local dD=type(bK)=='number'and ak:get(48)[bK]if not dM(dD and a.px(af.cost(f))*dD[4]//100 or a.px(af.cost(f))*(bK=='lv'and 30 or 15)//100*x[bK],{b.id,'biz'},true)then return end
if dD then x.rm=x.rm..dD[1]else x[bK]=x[bK]+1 end
local g=b.plots[j];b.plots[j]=w.setCond(g,L(10,w.condOf(g)+1));w.touch(b)a.note(d(-6009))return true
end
zOo[4]=function(o)local k=o7[o];local dD=k and ak:get(48)[k];return dD and(Bd[dD[1]]or's')end
zOo[5]=function(o)local k=o7[o];local dD=k and ak:get(48)[k];return dD and{G(dD[2]),dD[3]and a.cap(G(dD[3]))..'.'or d(-6010)}end
zOo[6]=function(o,f)local k=o7[o];local dD=k and ak:get(48)[k];return dD and a.px(af.cost(f))*dD[4]//100 or 0 end
zOo[7]=function(b,j)local I=aB.of(b,j)if not I then return''end
local x,F=q().f[I],{}for o in x.rm:gmatch('.')do for k,dD in ipairs(ak:get(48))do if dD[1]==o then F[#F+1]=o8:sub(k,k);break end end end
return string.rep(b4(b,j).cat=='prod'and'Y'or'A',(x.lv or 1)-1)..table.concat(F)end
zOo[8]=function(b,j)local I=aB.of(b,j)if not I then return end
local C,C,f,x=ad(I)local f9,al,F=f.cat=='prod',a.px(af.cost(f)),{}if x.lv<(f9 and 3 or 4)then F[1]={f9 and'Y'or'A',f9 and d(-6011)or d(-6012),aq(al*3//10*x.lv),function()return g3(I,'lv')end}end
for k,dD in ipairs(ak:get(48))do
local ds=select(2,x.rm:gsub(dD[1],''))if(dD[5]==3 or dD[5]==(f9 and 1 or 2))and w.pop(b)>=(dD[7]or 0)and a.year()>=(dD[8]or 0)and ds<dD[6]and#x.rm<2+f.jobs//10 then
F[#F+1]={o8:sub(k,k),G(dD[2]),aq(al*dD[4]//100),function()return g3(I,k)end}
end
end
return F
end
zOo[9]=function(I,bv)local b,j,f=ad(I)if not f or not oh(b)then return end
local g=b.plots[j]if not bv and(w.condOf(g)<2 and not a.note(d(-6013))or not dM(a.px(af.cost(f))//20,{b.id,'biz'},true))then return end
b.plots[j]=g&~(255<<8|3<<6)|(bv and 2<<6 or 0)w.touch(b)a.note(bv and d(-6014)or d(-6015))end
zOo[10]=function(I)local b,C,f,x=ad(I)local c=W()if not x or not oh(b)or cH(120)then return end
if x.sd==gr()or c.energy<20 then return a.note(d(-6016))end
a.st.min=a.st.min+120
x.sd=gr();c.energy=c.energy-12;x.r=L(100,x.r+3)local e=1
for D=2,4 do if rd(b,x.k,D)>rd(b,x.k,e)then e=D end end
x.hm,x.ho=gj(),e
a.note(d(-6017)..a.lower(G(ak:get(i1[f.id])[e]))..'.')end
zOo[11]=function(I,k,mB)local b,j,C,x=ad(I)local qS=I
if mB then qS=select(2,mL('rv'))end
local l=qS and q().f[qS].rv
if not x or cH(mB and 120 or 90)or not mB and(not l or not oh(b))then return end
local h,F=ak:get(mB and 37 or 11)[k],{}if not dP(h[2],{b=I,rb=qS,p=l and l.p},{t=b,i=j,f=x,r=l},F)then return end
a.st.min=a.st.min+(mB and 120 or 90)if mB then x.cd=gr()else l.d=gr()end
a.note(G(h[1])..'. '..table.concat(F,' '))end
zOo[12]=function(I,k)local b,j,C,x=ad(I)local l=x and x.rv
if not l or not oh(b)or dy(k)or cH(60)then return end
a.st.min=a.st.min+60
l.d=gr()local p,i,cn=k*100//N(1,aI(b,j)*(25+l.s)//10*(l.t==2 and 125 or l.t==3 and 95 or l.t==4 and 120 or 100)//100*N(70,100-6*(l.k or 0))//100),{b=I,p=l.p},ak:get(12)if p>=100 then
aA('hero',{b.id,'biz'},k,'biz')l.m,l.u,l.sh,l.owe='gone',gr()+(130+a.rnd(80))*7,80,nil
bw(b.id,4)return a.note(cZ(G(cn[2]),i))end
if p<40 then l.k=(l.k or 0)-1 end
a.note(cZ(G(l.t==4 and cn[1]or p>=75 and cn[3]or p>=40 and cn[4]or cn[5]),i))end
zOo[13]=function(R,z)local h,k=eb(R,z)if not h then return end
a.note(d(-6018)..aq(bR({h.town,'biz'},h.v*85//100))..'.')
table.remove(R,k)end
zOo[14]=function(I)local b,j=hJ(I)local aa,aj=T.run(T.by.sell,nil,j)if not aa then return a.note(aj)end
q().f[I]=nil
s.back()end
zOo[15]=function(e,R,x,I,ab)local t={'g'}for k,g in ipairs(R)do local y=k+(ab or 0);t[k+1]={G(g),function()x[I]=y end,x[I]==y}end
e[#e+1]=t
end
zOo[16]=function()return{{'h',d(-6019)},{'t',d(-6020)}}end
end
do
local BB,E,J,L,N,Q,U,V,W,Z,a,aH,af,am,be,bw,cd,cm,d,dd,eC,eR,fg,g8,gp,hV,iP,iU,jE,jf,kj,mo,mr,nw,qX,s,s0,s4,tF,ua,w,wu,zW=Sim.coldEnv[7204]()
zOo[17]=function(b,k,aL)a.pay(b.biz>=k and{b.id,'biz'}or'world','hero',k,aL or'gift')end
zOo[18]=function(b,k,aL,aw)k=L(k,N(0,W().cash));a.pay('hero',{b.id,aw or'folk'},k,aL or'gift');return k end
zOo[19]=function(g)return g>=80 and d(-5123)or g>=60 and d(-5124)or g>=40 and d(-306)or g>=20 and d(-6459)or d(-6460)end
zOo[20]=function(z,eD,bN)
if a.Games and a.Games[z]then return a.Games[z](eD,bN)end
bN(V(35+E.q(eD and eD.q or 5)*10+a.rnd(30),0,100))end
zOo[21]=function(M,z,K,bB)if a.Law and a.Law.crime then return a.Law.crime(M,z,K)end
local k=g8(a.st.towns[z],K,'fine','gov')
E.fx({mood=-20})a.news({'1Jo','1Jo'},0,bB,a.money(k))end
zOo[22]=function(aG,dz)a.st.min=a.st.min+aG;if dz then W().energy=W().energy-dz end end
zOo[23]=function(b)local l=Z(b.id);l.e=(l.e or 0)+1;l.kv,l.no=nil,nil end
zOo[24]=function(b)return a.hash(a.st.seed,J.natOf(b),971)%10+1 end
zOo[25]=function(z)return a.T(mr[z][1])end
zOo[26]=function(b,z,al)
local kp=mr[z]if not kp or b.projects and b.projects[z]then return d(-6465)end
local hR=U.scales(b)if kp.build and not(z=='gift'and w.has(b,'heal1'))then
local ad
for j,g in ipairs(b.plots)do
if g==0 or w.ownerOf(g)~=2 and w.stageOf(g)==2 and w.condOf(g)==0 then ad=j;break end
end
if not ad or not w.build(b,af.by[kp.build],true,z=='coop'and 0 or 1,ad)then
return d(-6466)end
b.plots[ad]=w.setCond(b.plots[ad],10)if a.TownArt then a.TownArt.forget()end
end
b.projects=b.projects or{}b.projects[z]=true
w.touch(b)a.Legacy.project(b,z,hR,al)a.news({'1b3','1b3'},0,w.pair(b),kp[1])end
zOo[27]=function(b,I)local k=0
for z in pairs(b.projects)do
local kp=mr[z]if kp then k=k+(kp[I]or 0)end
end
local b2=(b.projects.untilDay or 0)-a.st.day
if b2>0 then k=k-(I=='econ'and 40 or 3)*b2//(5*336)end
return k
end
zOo[28]=function(b)local b8,il=cm(b),iU(b).safe
if b8>=8 or il>=9 or W().mayor==b.id then return false end
local l=a.st.civ and a.st.civ.t[b.id]return a.hash(a.st.seed,b.id*61+(l and l.e or 0),972)%60+(8-b8)*5+(8-il)*3>=44
end
zOo[29]=function(y)local X,o=iP(),eR();if X then X.susp=V(X.susp+y,0,100)else o.dirt=V(o.dirt+y,0,100)end end
zOo[30]=function(z)for C,t in ipairs(eR().gw)do if t.c==z and not t.e then return t end end end
zOo[31]=function()local o=eR()local gH=o.hunt
if not gH then return 0 end
o.hunt=nil
return g8(a.st.towns[gH[4]],gH[2],'seized','gov')end
zOo[32]=function(i)local p=eR().hits[i.c];if p then p.left=N(1,p.left-6)end end
zOo[33]=function(i,b)local k=L((6+a.rnd(24))*Q,N(0,b.folk))a.pay({b.id,'folk'},'hero',k,'loot')if a.rnd(4)==1 then hV('loot',b.id,60*Q,{'1bF','1bF'});return a.F(d(-6480),a.money(k))end
return a.F(d(-6481),a.money(k))end
zOo[34]=function(i,b)if zW(b)and a.rnd(2)==1 then
nw(b);bw(b.id,4)return d(-6482)
end
end
zOo[35]=function(i)local o=eR()local gH=o.hunt
if not gH then return end
local k=L(N(0,W().cash),gH[2]//5)
a.pay('hero','world',k,'bribe')if k>=gH[2]//10 then o.hunt=nil;return a.money(k)..d(-6484)end
gH[3]=a.st.day+30
return a.money(k)..d(-6485)
end
zOo[36]=function()local k=jE();return a.F(d(-6486),a.money(k))end
zOo[37]=function(bQ,au,aU,a3)s.ask(bQ,au,aU,a3)end
zOo[38]=function(bB)local o,c=eR(),W()o.camp=nil
local X=o.of
if not X then return end
o.of,c.mayor,o.run=nil,nil,a.st.day
nw(a.st.towns[X.c])be(bB,0)a.note(a.T(bB))
end
zOo[39]=function(o,d8)local c,b=W(),a.st.towns[d8.c]o.camp,o.run=nil,a.st.day
if c.town~=d8.c then be({'1bX','1bX'},0);return end
o.camp=d8
local km=V(ua(b)+a.rnd(11)-6,8,94)
o.camp=nil
if km<51 then
bw(b.id,5)be({'1bY','1bY'},0,km)return
end
if c.job then E.lose({'1bZ','1bZ'})end
nw(b)c.mayor=b.id
o.of={c=b.id,left=48,appr=V(km+5,45,80),susp=0,took=0,terms=0,next=a.st.day+10,tax=10,b={},away=0,acc=0,debt=0}be({'1ba','1ba'},0,km,w.pair(b))end
zOo[40]=function(b,dB)if not dB[5]then return true end
for z in dB[5]:gmatch('%S+')do if w.count(b,z)>0 then return true end end
return false
end
zOo[41]=function(b,X,dB)return s0(b,dB)and kj(b)*92//100*dB[3]//100*(X.b[dB[1]]or 100)//100 or 0 end
zOo[42]=function(b,X)local k=0
for C,dB in ipairs(mo)do
if s0(b,dB)then k=k+dB[4]*((X.b[dB[1]]or 100)-100)//10 elseif dB[1]=='care'or dB[1]=='edu'then k=k-5 end
end
return k
end
zOo[43]=function(b,X,k)local br=k*100//N(1,b.gov)a.pay({b.id,'gov'},'hero',k,'theft')X.took=X.took+k
X.susp=L(100,X.susp+V(6+br*3//2,7,100))E.fx({mood=-2-br//14})if br>=30 then X.appr=N(0,X.appr-br//5)end
be({'1d4','1d4'},0,a.money(k))return a.T(eC:get('steal')[br>=80 and 4 or br>=30 and 3 or br>=5 and 2 or 1])end
zOo[44]=function(b)local ar={}for z,p in ipairs(a.st.towns)do
if p.nat~=b.nat then
local v=J.dist(b.cells[1],p.cells[1])local D=ar[p.nat or 1]if not D or v<D[2]then ar[p.nat or 1]={z,v}end
end
end
local F={}for C,D in pairs(ar)do F[#F+1]=D end
table.sort(F,function(i,e)return i[2]<e[2]or i[2]==e[2]and i[1]<e[1]end)for f=4,#F do F[f]=nil end
return F
end
zOo[45]=function(X,f)return V(({66,84,78})[f]+(E.q(3)+E.q(6))*3-X.susp*({35,20,75})[f]//100,5,95)end
zOo[46]=function(b,f)return f==1 and qX(b)*3 or f==2 and N(50*Q,W().cash//6)or 0 end
zOo[47]=function(b,X,at,f)local c,o=W(),eR()local hI=X.took
local p=a.st.towns[at]gp(L(240,a.DAY-a.st.min))a.pay('hero','world',L(c.cash,dd(b,f)),'fare')
E.fx({mood=-8})local aa=a.rnd(100)<=s4(X,f)if aa then
jf({'1dO','1dO'})bw(b.id,-60)if c.home and not c.home.own then c.home=nil end
c.town,c.seen[at]=at,true
if hI>0 then o.hunt={J.natOf(b),hI,a.st.day+25+a.rnd(40),b.id}end
if a.Map then a.Map.center,a.Map.sel=nil,nil end
else
o.hunt={J.natOf(b),hI,0,b.id}jE()jf({'1dP','1dP'})
bw(b.id,-40)end
hV(hI>0 and'embezzle'or'flight',b.id,aa and hI or 0,hI>0 and{'1dQ','1dQ'}or{'1dR','1dR'})s.home('place')if not aa then return a.T(eC:get('way')[f][3])end
return a.F(d(-6620),w.name(p),J.natName(J.natOf(p)))end
zOo[48]=function(o,X,c)local q=a.st
local b=q.towns[X.c]local e1,gF={b.id,'gov'},{b.id,'folk'}for f,i in pairs(X.acts or{})do i[2]=i[2]-1;if i[2]<=0 then X.acts[f]=nil;w.touch(b)end end
local v=0
for C,dB in ipairs(mo)do v=v-(tF(b,X,dB)-tF(b,{b={}},dB))end
if v>0 then a.pay(gF,e1,L(v,N(0,b.folk)),'tax')elseif v<0 then a.pay(e1,gF,L(-v,N(0,b.gov)),'services')end
if X.debt>0 then
local k=L(X.dw,X.debt,N(0,b.gov))a.pay(e1,'world',k,'loan');X.debt=X.debt-(k>0 and k or X.dw)if X.debt<0 then X.debt=0 end
end
local i=X.tax>=16 and-5 or X.tax>=13 and-2 or X.tax<=6 and 2 or 0
X.acc=X.acc+wu(b,X)i=i+X.acc//10;X.acc=X.acc%10
if X.appr>65 then i=i-1 end
if c.town~=X.c then X.away=X.away+1;if X.away>=2 then i=i-4 end else X.away=0 end
X.susp=N(0,X.susp-1)
if X.susp>8 and a.rnd(100)<=X.susp//3+L(10,X.took*20//kj(b))then
local hI=X.took
if c.town==X.c or J.natOf(E.town())==J.natOf(b)then
o.hunt={J.natOf(b),hI,0,b.id}if not a.Law then jE()end
elseif hI>0 then o.hunt={J.natOf(b),hI,q.day+25+a.rnd(40),b.id}end
jf({'1dm','1dm'})hV(hI>0 and'embezzle'or'corrupt',b.id,hI,hI>0 and{'1dQ','1dQ'}or{'1dl','1dl'})return
end
if q.day>=X.next and c.town==X.c then
local f='m'..a.rnd(15)if f~=X.last and am.push(f,{c=X.c})then X.last,X.next=f,q.day+12+a.rnd(12)end
end
if b.gov<kj(b)//4 then
i=i-6
be({'1dn','1dn'},0,a.money(b.gov))
else
local a0=a.rnd(100)if a0<=8 then i=i-4;be({'1do','1do'},0)elseif a0>=92 then
local k=cd(b,130)a.pay('world',e1,k,'fair');i=i+3
be({'1dp','1dp'},0,a.money(k))
end
end
X.appr=V(X.appr+i,0,100)if X.appr<22 then jf({'1dq','1dq'});return end
a.pay(e1,'hero',L(qX(b),N(0,b.gov)),'wages')X.left=X.left-1
if X.left>0 then return end
local km=V(X.appr*82//100+8-X.susp//4+a.rnd(9)-5,5,92)X.terms=X.terms+1
if X.terms>=3 then jf({'1dr','1dr'})
elseif km>=51 then X.left=48;be({'1ds','1ds'},0,km)else jf({'1dt','1dt'})end
end
zOo[49]=function(o,c,u)local q=a.st
local b=q.towns[u.c]local v=aH:get(u.k)local bo=c.town==b.id and not c.jail
local bE=w.pop(b)
o.hits[b.id]={k=u.k,y=a.year(),n=bE,left=v[3]}w.leave(b,bE*(100-v[4])//100)local iJ=false
for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]if f and w.stageOf(g)==0 then
local l=a.hash(q.seed,q.day,b.id*1000+j,772)%100
local b4=w.ownerOf(g)==2 or c.home and c.home.town==b.id and c.home.plot==j or c.job and c.job.town==b.id and c.job.plot==j
if b4 then iJ=w.ownerOf(g)==2 or iJ;b.plots[j]=w.setCond(g,N(1,w.condOf(g)-3-l%4))elseif l<25 and f.id~='townhall'and(w.scan(b).n[g&63]or 0)>1 then
w.close(b,j,'doom')if l<9 then b.plots[j]=w.setCond(b.plots[j],0)end
else b.plots[j]=w.setCond(g,N(1,w.condOf(g)-1-l%3))end
end
end
w.touch(b)be({'1dv','1dv'},0,v[1],w.pair(b))
if iJ then be({'1dw','1dw'},0,w.pair(b))end
if not bo then return end
if o.warn then o.warn=nil;bw(b.id,15)end
if not(o.keep and q.day-o.keep<15)then
local k=L(c.cash//5,150*Q)
if k>0 then a.pay('hero',{b.id,'folk'},k,'lost');be({'1dx','1dx'},0,a.money(k))end
end
if a.rnd(100)<=v[5]then E.fx({health=-L(c.health-4,14+a.rnd(16))},'doom')end
if a.rnd(100)<=2 then c.health=0;c.hurt={doom=100};return end
am.push('doom',{c=b.id,k=u.k})end
zOo[50]=function(t)local q,c=a.st,W()local b=q.towns[t.c]local r=fg:get(t.k)t.e=a.year()if t.k=='rail'then
for C,l in ipairs(J.roadsOf(b.id))do
if l[4]~=1 and w.rail(q.towns[l[1]==b.id and l[2]or l[1]])then l[4]=1;break end
end
J.nets=nil;J.reach(-1)
if a.Map and a.Map.forget then a.Map.forget()end
end
w.touch(b)if t.me>=25 then
t.nm=true
bw(b.id,25);E.fx({mood=20})be({'1d+','1d+'},0,r[1],w.pair(b))end
be({'1d-','1d-'},0,r[1],w.pair(b),r[3])
if c.town==b.id then am.push('gwo',{c=b.id,w=t.k})end
end
zOo[51]=function(t)return fg:get(t.k)[2]*cd(a.st.towns[t.c],100)//1500 end
zOo[52]=function(f)local r=fg:get(f)local n=a.T(r[3])..'. '..a.F(d(-6660),'+'..r[6])if r[7]then n=n..' '..a.F(d(-6661),a.T(BB[r[7]]),(r[8]>0 and'+'or'')..r[8])end
if f=='rail'then n=n..' '..d(-6662)end
return n
end
zOo[53]=function()local o=eR()o.pop={}for z,b in ipairs(a.st.towns)do o.pop[z]=w.pop(b)end
end
zOo[54]=function(b)local l=Z(b.id);local t=a.hash(a.st.seed,b.id*59+(l.e or 0),974)%100;return t<45 and 1 or t<80 and 2 or 3 end
end
do
local Ay,E,Fp,G,J,L,N,Q,V,W,a,aH,aO,aY,ac,af,ag,am,d,dO,dP,dR,dn,eN,ei,fb,fk,iL,lw,mm,p,pX,qt,rF,rj,s,uD,us,v9,vL,w,wg,wm,ww,xN,yI,yi,zE=Sim.coldEnv[7205]()
zOo[55]=function(bB,i,e)if a.Press then a.Press.note('law',bB,0,i,e)else a.news(bB,0,i,e)end
a.note(ag(G(bB),G(i),G(e)))end
zOo[56]=function(z,i,bN)local ho=a.Games and a.Games[z]
if ho then return ho(i,bN)end
bN(V(45+p(i.q or 4)*9+p(i.q2 or 6)*5+(i.plus or 0)+a.rnd(41)-21,0,100))end
zOo[57]=function(k)return k<8 and d(-7071)or k<20 and d(-7072)or k<40 and d(-7073)
or k<60 and d(-7074)or d(-7075)end
zOo[58]=function(e_)local n=''for j,z in ipairs(e_)do local k=G(aH:get(z)[1]);n=j==1 and k or n..', '..a.lower(k)end
return n
end
zOo[59]=function(a9,bo,M)local ar,bO,cT
for C,b in ipairs(a.st.towns)do
if J.natOf(b)==a9 then
if b.cap then bO=b end
if af.by[M]and w.count(b,M)>0 then
local v=J.dist(b.cells[1],bo.cells[1])if not cT or v<cT then ar,cT=b,v end
end
end
end
return ar or bO or bo
end
zOo[60]=function(aN,M,em,b2,cj,K)a.Story.court()local v_=a.st.hero;v_.cases=(v_.cases or 0)+1
a.Self.mark('crook',b2 and b2>=30 and 2 or 1)local q,b8=a.st,dn()local f=aH:get(M)if not f then M='theft';f=aH:get(M)end
local b=q.towns[aN]or E.town()b2=N(b2 or 0,f[2])*(4+L(4,b8.terms))//4
if(b8.prob or 0)>q.day then b2=b2+N(10,b2//4);b8.prob=nil end
local a9,ay=J.natOf(b),nil
for C,o in ipairs(b8.cs)do if o.nat==a9 then ay=o end end
if ay then
local bI
for C,z in ipairs(ay.ch)do bI=bI or z==M end
if not bI then ay.ch[#ay.ch+1]=M end
ay.fine=L(1000000000,ay.fine+em)ay.days=L(60000,N(ay.days,b2)+L(ay.days,b2)//2)else
ay={nat=a9,town=b.id,court=us(a9,b,'court').id,ch={M},due=q.day+(cj or 3),fine=em,days=b2,sum=0}b8.cs[#b8.cs+1]=ay
end
ay.sum=L(500000000,ay.sum+(K or 0))if f[3]==1 then ay.kills=(ay.kills or 0)+1 end
if f[3]==2 and a.Army and a.Army.war and a.Army.war()then ay.war=1 end
return ay
end
zOo[61]=function(M,aN,K,hk)local q=a.st
local c=q and q.hero
if not c or c.dead then return false end
local b=q.towns[aN]or E.town()K=L(K or 0,500000000)if not hk and a.rnd(100)>Ay(b)then return false end
local ay=eN.open(b.id,M,K>0 and K*2 or 60*Q,M=='treasury'and uD(b,K)or 0,3,M=='treasury'and K or 0)
if M=='treasury'and K//2>=b.gov//3+K//3 then ay.grand=1 end
for C,g in ipairs(c.pp)do if g.town==b.id and g.rel then g.rel=N(0,g.rel-18)end end
aO({'1km','1km'},(aH:get(M)or aH:get('theft'))[1])
return true
end
zOo[62]=function(ay)local f,fG=100,ay.speech
if ay.lawyer then f=ay.lawyer==2 and 60 or 78 end
if fG then f=f*(fG>=26 and 60 or fG>=16 and 75 or fG>0 and 88 or 110)//100 end
if ay.plea then f=f*(ay.plea=='back'and 55 or 70)//100 end
f=f*(100-a.Self.regard(a.st.towns[ay.town])*7)//100
f=f*(100-a.clamp((a.Rep.get('police')+a.Rep.get('gov'))//8,-15,15))//100
return f
end
zOo[63]=function(ay,cm)local k=ay.kills or 0
return cm.death and(k>=2 or cm.harsh>=2 and(k>=1 or ay.war==1)or cm.harsh==3 and ay.grand==1)or false
end
zOo[64]=function(ay)local cm=eN.code(ay.nat)local v,k=ay.days*cm.k//10*zE(ay)//100,ay.kills or 0
local e=v*5//4
return L(v*3//4,cm.top),L(e,cm.top),ww(ay,cm)and'death'or(e>cm.top or k>=1)and cm.life and(e>cm.top or k>=2 or cm.harsh>=2)and'life'or nil
end
zOo[65]=function(b2,aI,m8,fT)return(aI+L(b2,25*dO)*m8//100+2)//5*5*Q*(fT and 4 or 1)end
zOo[66]=function(ay)local b8=dn()local k=V(6+p(4)*6+p(5)*6+pX(ay.town)//5+(ay.lawyer and 22 or 0)+(ay.speech or 0)+(b8.lore>=50 and 15 or 0)-7*L(4,b8.terms),2,75)if ay.plea then return 0 end
return(k+(ay.lawyer==2 and 10 or 0))*(ay.days>10*dO and 45 or ay.days>2*dO and 65 or ay.days>200 and 85 or 100)//100
end
zOo[67]=function(B)if B.kill then return d(-7089)..N(0,B.kill-a.st.day)end
if B.kind=='life'then return d(-7090)..ei(B.served)end
return d(-7091)..ei(B.left)..d(-1322)..ei(N(B.total,B.left+B.served))
end
zOo[68]=function(ay,b2,M)local q,c,b8=a.st,W(),dn()local bo,Y=E.town(),a.st.day
c.traits=c.traits or{}c.traits.record,c.traits.recDay,c.shame=true,Y,bo.id
if c.job then E.lose({'1kq','1kq'})end
local B={left=b2,total=b2,served=0,kind=M,kills=ay.kills,ch=ay.ch,nat=ay.nat,day=Y,act=1,resp=15,guard=50,dig=0,asked=-99,next=Y+8+a.rnd(4),kill=M=='death'and Y+90+a.rnd(60)or nil}if b2>7 then
local at=us(ay.nat,bo,'prison')if at~=bo then
B.from,c.town,c.seen[at.id]=bo.id,at.id,true
aO({'1kr','1kr'},w.pair(at))end
if c.fame then for z,x in pairs(c.fame)do if x>0 then c.fame[z]=x*45//100 end end end
for C,g in ipairs(c.pp)do if g.rel then g.rel=N(5,g.rel*3//4)end end
if c.mayor then
if a.Mayor and a.Mayor.fall then a.Mayor.fall()end
c.mayor=nil
a.news({'1ks','1ks'},0)end
if c.home and c.home.rent then c.home=nil end
end
b8.terms=b8.terms+1
q.scenes={}c.jail=B
am.push('lawsaid',{s=M or b2})if b8.terms<=2 then am.push('jail',{k=b8.terms==2 and'back'or'first'})else B.next=Y+3 end
end
zOo[69]=function(M,b2)iL({nat=qt(),ch={aH:get(M)and M or'debt'}},b2)end
zOo[70]=function(B,k,bB,i)B.kind,B.kill=nil,nil
B.total,B.left=B.served+k,N(1,k)aO(bB,i)end
zOo[71]=function(B)if B.kind=='death'then return rF end
if B.kind=='life'then return eN.code(B.nat).board end
return B.total*(B.total>8*dO and 66 or 50)//100
end
zOo[72]=function(B)return V(B.guard-10+p(5)*4+dn().lore//6-dn().terms*8-(B.kills or 0)*12+a.Self.trail('honest')*2+a.Self.regard()*2,3,92)end
zOo[73]=function(B,fT)return V(14+eN.code(B.nat).indep*3+(fT and 22 or 0)+p(4)*4,5,80)end
zOo[74]=function(B)local c=W()return V(6+B.served*3//dO+pX(c.town)//8+(B.guard-50)//5+(c.vet and 8 or 0)-(B.kills or 0)*8+(c.mood>60 and 2 or 0)+a.Self.regard()*3,2,70)end
zOo[75]=function()local B,Y=W().jail,a.st.day
local dX=wm(B)-B.served
if dX>0 then return a.note(B.kind=='death'and d(-7095)or d(-7096)..ei(dX)..'.')end
if Y-B.asked<14 then return a.note(d(-7097))end
B.asked=Y
if a.rnd(100)<=yI(B)then
B.left,B.kind,B.kill=1,nil,nil
a.note(d(-7098))else a.note(d(-7099))end
end
zOo[76]=function(B,fT)local cm=eN.code(B.nat)a.pay('hero',{us(B.nat,E.town(),'court').id,'biz'},fb(B.total,60,15,fT),'lawyer')B.app=1
if a.rnd(100)>v9(B,fT)then return aO({'1ky','1ky'})end
if B.kind=='death'and cm.life then
B.kind,B.kill='life',nil
aO({'1kz','1kz'})elseif B.kind then dR(B,cm.top*4//5,{'1k+','1k+'},ei(cm.top*4//5))
else
local v=N(1,B.left*(45+a.rnd(30))//100)dR(B,v,{'1k-','1k-'},ei(v))end
end
zOo[77]=function(B)B.beg=a.st.day
if a.rnd(100)>wg(B)then return a.note(d(-7104))end
if B.kind=='death'then
B.kind,B.kill='life',nil
aO({'1l1','1l1'})elseif B.kind=='life'then dR(B,15*dO,{'1l2','1l2'})
else dR(B,N(1,B.left//2),{'1l3','1l3'})end
end
zOo[78]=function()local c=W()local B=c.jail
fk('escape',{q=3,q2=6,plus=B.resp//10},function(bt)if bt>=50 then
local fq=B.kind and 25*dO or B.left
c.jail=nil
eN.open(c.town,'escape',200*Q,L(25*dO,fq)+40+L(dO,fq//4),10).kills=B.kills
aO({'1l4','1l4'})s.home('place')else
local ab=N(25,L(B.total,9000)//10)
B.dig,B.guard=20,N(0,B.guard-30)if not B.kind then B.left,B.total=B.left+ab,B.total+ab end
c.health=N(8,c.health-10)aO({'1l5','1l5'},ei(ab))s.back()end
end)end
zOo[79]=function(ay)local q,c,b8=a.st,W(),dn()
local cm,n=eN.code(ay.nat),zE(ay)if a.rnd(100)<=yi(ay)then
return aO({'1l6','1l6'},lw(ay.ch))
end
local v,k=ay.days*cm.k//10*n//100*(75+a.rnd(50))//100,ay.kills or 0
if ww(ay,cm)and a.rnd(100)<=(cm.harsh==3 and 60 or 35)*n//100+(k>=2 and 20 or 0)then
iL(ay,rF,'death')return aO({'1l7','1l7'})
end
if cm.life and(v>cm.top or a.rnd(100)<=(k>=2 and 50 or k==1 and(cm.harsh==3 and 35 or cm.harsh==2 and 14 or 0)or 0)*n//100)then
iL(ay,rF,'life')return aO({'1l8','1l8'})end
v=L(v,cm.top)if not b8.prob and b8.terms==0 and not(c.traits and c.traits.record)and v<=90 and c.cash<ay.fine then
b8.prob=q.day+dO//2
return aO({'1l9','1l9'})elseif c.cash>=ay.fine and v<=21 or ay.lawyer and v<=120 and a.hash(q.seed,ay.town,q.day)%10<cm.indep then
local K=L(c.cash,v<=21 and ay.fine or ay.fine+v*4*Q)a.pay('hero',{ay.town,'gov'},K,'fine')return aO({'1lA','1lA'},a.money(K))end
iL(ay,N(1,v))aO({'1lB','1lB'},ei(v))
end
zOo[80]=function(b8,j)local ay,Y=b8.cs[j],a.st.day
if qt()~=ay.nat then
if not ay.absent and Y>=ay.due+30 then
ay.absent,ay.days,ay.fine=Y,L(60000,ay.days*115//100+7),ay.fine//2*3
aO({'1lC','1lC'})
elseif ay.absent and not ay.kills and Y>ay.absent+V(ay.days,3*dO,15*dO)then
table.remove(b8.cs,j)aO({'1lD','1lD'})
end
return
end
if Y<ay.due then return end
if ay.days>60 and not ay.asked then
ay.asked=1
if am.push('lawday',{n=ay.nat})then return end
end
table.remove(b8.cs,j)rj(ay)end
zOo[81]=function(an)local c,b8,F=W(),dn(),''local B=c.jail
for f,y in pairs(an)do
if f=='resp'or f=='guard'or f=='dig'then if B then B[f]=V(B[f]+y,0,100)end
elseif f=='days'then if B and not B.kind then B.left,B.total=N(1,B.left+y),N(1,B.total+y)end
elseif f=='cash'then a.pay('world','hero',y,'prison')elseif f=='lore'then b8.lore=L(100,b8.lore+y)end
end
a.Self.apply(an,{as={cash='_',resp='_',guard='_',dig='_',days='_'},floor=8})if c.health<8 then c.health=8 end
for j=1,5,2 do
local y=an[vL[j]]if y and B then F=F..G(vL[j+1])..(y>0 and'+'or'')..y..'.'end
end
return F
end
zOo[82]=function(i)local F={}for j,D in ipairs(mm:get(i.k).o)do
F[j]={D[1],function()local l,b=D[2],D.test
if b and a.rnd(100)>b[1]+p(b[2])*b[3]+(b[4]and p(b[4])*b[5]or 0)then l=D[3]end
return G(l[2])..dP(l[1])end}end
return F
end
zOo[83]=function(i)local ay=eN.case(i.n)return(ag(d(-7122),
ay and lw(ay.ch)or''):gsub('{([^{}|]*)|([^{}|]*)}',W().sex==2 and'%2'or'%1'))end
zOo[84]=function(i)local c,ay=W(),eN.case(i.n)or{}local D={{{'1lJ','1lJ'},function()if ay.speech or ay.lawyer then return d(-7124)end
ay.speech=a.rnd(100)<=25+p(5)*10+p(4)*6 and 8 or-6
return ay.speech>0 and d(-7125)or d(-7126)
end},{{'1lN','1lN'},function()ay.plea='guilty'return d(-7128)
end}}local ia=ay.sum or 0
if ia>0 and c.cash*2>=ia then
D[3]={function()return d(-7129)..a.money(L(c.cash,ia))end,function()a.pay('hero',{ay.town,'gov'},L(c.cash,ia),'fine')ay.plea,ay.grand,ay.sum='back',nil,0
return d(-7130)end}end
return D
end
zOo[85]=function(i,f1)local n=i.s=='death'and d(-7131)
or i.s=='life'and d(-7132)or d(-7133)..ei(i.s)..d(-7134)
return f1 and n..d(-7135)or n
end
zOo[86]=function()local B=W().jail;return ag(d(-7137),B and lw(B.ch)or'')end
zOo[87]=function()local c=W()if c.food<85 then c.food=85 end
if c.clean<50 then c.clean=50 end
if c.ill and c.ill.sev==2 then c.ill.sev,c.ill.len=1,c.ill.days+5 end
E.night('jail')end
zOo[88]=function(k)local c=W()local function sw()local e=ctx and ctx.budget
if e and e.extend then pcall(e.extend,e,30000)end
for C=1,L(k,14)do
if not c.jail or c.dead or am.waiting()>0 then k=0 break end
xN()k=k-1
end
s.busy,s.busyGo=nil,nil
if c.dead then a.forget();ac('dead')elseif k>0 and c.jail and am.waiting()==0 and ctx and ctx.after and pcall(ctx.after,ctx,30,sw)then s.busy,s.busyGo=d(-7141),sw
else a.save()end
s.redraw()end
sw()end
zOo[89]=function(e,n)e[#e+1]={'img',30,function(C,h,m)s.bold(h,m+4,n,20)end}end
zOo[90]=function(e,ay,bo)local q,c=a.st,W()
local ee,eH,av=Fp(ay)local v=ay.due-q.day
local function ab(y)e[#e+1]=y end
ab({'gap',8})ab({'note',d(-7150)..lw(ay.ch)..' · '..J.natName(ay.nat)})ab({'r',d(-7151),(ee>=eH and ei(eH)or ei(ee)..' — '..ei(eH))..(eH<=30 and d(-7152)..a.money(ay.fine)or'')})
ab({'r',d(-58),w.name(q.towns[ay.court])})ab({'t',(av=='death'and d(-7153)or av=='life'and d(-7154)or d(-7155))..' · '
..(ay.absent and d(-7156)or not bo and d(-7157)or v>0 and d(-7158)..v..d(-1305)or d(-7159))})
if not ay.lawyer then
for fT=1,2 do
local k=fb(ay.days,35,25,fT==2)ab({'b',fT==2 and d(-7160)or d(-7161),function()a.pay('hero',{ay.court,'biz'},k,'lawyer')ay.lawyer=fT
end,a.money(k),c.cash<k and d(-7162)..a.money(k)..'.'or nil})
end
else ab({'t',ay.lawyer==2 and d(-7163)or d(-7164)})end
if not ay.speech then
ab({'b',d(-7165),function()
q.min,c.energy=q.min+120,c.energy-10
fk('plead',{id='own_case',lv=ay.days>1500 and 3 or ay.days>120 and 2 or 1,q=5,q2=4,plus=dn().lore//10},function(bt)ay.speech=bt>=85 and 26 or bt>=60 and 16 or bt>=35 and 6 or-6
a.note(ay.speech<0 and d(-7166)or d(-7167))
end)end,nil,c.energy<20 and d(-7168)or q.min+120>a.DAY and d(-466)or nil})end
ab({'s',d(-7169)..aY(yi(ay))..(ay.lawyer and d(-7170)or'')..((ay.speech or 0)>0 and d(-7171)or'')
..(pX(ay.town)>=10 and d(-7172)or'')..(dn().lore>=50 and d(-7173)or'')..(dn().terms>0 and d(-7174)or'')})end
end
do
local N,V,Z,a,a1,a6,b4,cR,gQ,hA,iU,w=Sim.coldEnv[7206]()
zOo[91]=function(bB,b,...)if a.Press and a.Press.note then a.Press.note('town',bB,b.id,...)else a.news(bB,b.id,...)end
end
zOo[92]=function(b)local c=a.st.hero;return a.Echo and c and not c.dead and c.town==b.id end
zOo[93]=function(b,l)local cD=cR:get('res')for C,I in ipairs{'m','w','f'}do
local v=cD[I]local z=v[1]local cs=w.count(b,z)local k=gQ(b,I)if cs==0 then
if I=='w'and k<60 and a.year()%2==0 then l[I]=k+1 elseif I=='f'and k<60 then l[I]=k+1 end
elseif k>0 then
k=N(0,k-cs+(I=='f'and 1 or 0))l[I]=k
if k<=0 then
hA(v[3],b,w.pair(b))for j=1,#b.plots do
local h4,g=w.at(b,j)if h4 and h4.id==z and w.stageOf(g)~=2 then w.close(b,j,'dry')end
end
elseif k//cs<=2 and l.warn~=I then
l.warn=I
hA(v[4],b,w.pair(b))
if b4(b)then a.Echo.push('tl_warn',{})end
end
end
end
end
zOo[94]=function(b,l)local m=a.year()if l.sick or m-(l.sy or-99)<4 or w.pop(b)<30 then return end
local co=iU(b)local ss,pH=co and co.care or 4,co and co.clean or 5
local aI=m<1900 and 60 or m<1930 and 40 or m<1950 and 22 or 8
if m>=1918 and m<=1920 then aI=300 end
local aY=aI*V(22-ss-pH,2,20)//12*(a.Rules and a.Rules.pct(b,'sick')or 100)//100
if a6(a.st.seed,b.id,m,8802)%1000>=aY then return end
local R,bD=cR:get('sick'),{}for f,u in ipairs(R)do if m>=u[4]and m<=u[5]then bD[#bD+1]=f end end
if#bD==0 then return end
a1.outbreak(b,(m>=1918 and m<=1920)and 4 or bD[a6(a.st.seed,b.id,m,8803)%#bD+1])end
zOo[95]=function(b,f,aW)local l,m=Z(b),a.year()local co=iU(b)local ss=co and co.care or 4
local R=cR:get('sick')local u=R[f]
l.sick,l.sk,l.sy=4+a6(a.st.seed,b.id,m,8804)%7,f,m
local iD=w.pop(b)*u[3]*(14-ss)//10000
if iD>0 then w.leave(b,iD);a.st.outside=N(0,a.st.outside-iD)end
if aW then hA({'1o9','1o9'},b,w.pair(b),u[1],w.pair(aW))
else hA(u[2],b,w.pair(b))end
if b4(b)then a.Echo.push('tl_sick',{})end
end
zOo[96]=function(b)local X=a.st.civ and a.st.civ.of
if X and X.c==b.id then return end
local iW,fz=b.tax or 10,a1.lean(b)local v=fz==2 and 1 or fz==0 and(iW>10 and-1 or iW<10 and 1)or 0
if a6(a.st.seed,b.id,a.year(),8805)%4==0 then v=v+a6(a.st.seed,b.id,a.year(),8806)%3-1 end
b.tax=V(iW+v,6,16)if b.tax>iW and b4(b)then a.Echo.push('tl_tax',{})end
end
zOo[97]=function(b,l)return N(0,a6(a.st.seed,b.id,8810)%4-(l.died or 0))end
end
Sim.ov=zOo error('',0)
