local zOo={}
do
local G,L,Q,W,a,cZ,cp,cv,d,s=Sim.coldEnv[3864]()
zOo[1]=function()local c=W()local n,o=a.st.story,cv.chapter()local e={{'h',d(-1328)},{'s',cv.originTitle()or''}}if n and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(cv.def().t)}e[#e+1]={'s',cZ(o.x)}
if not n.pend then e[#e+1]={'note',d(-1329)..cv.aimText()}end
if n.off then
e[#e+1]={'b',d(-1330),function()n.off=false;if n.ch==1 and not n.pend and not n.wk then n.pend=true end;cv.tick()end}elseif not n.ended then
if n.pend then e[#e+1]={'b',d(-1331),s.link('story')}end
if n.cid and n.cid~=c.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1332),function()s.mapAt(a.st.towns[n.cid])end}
end
e[#e+1]={'b',d(-1333),function()n.off=true end}end
end
if c.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1334),a.money(c.debt)}e[#e+1]={'b',a.F(d(-1335),a.money(L(c.debt,10*Q))),cv.repay,nil,c.cash<=0 and d(-1336)or nil}
end
for C,cV in ipairs(cv.traitLines(c))do
e[#e+1]={'gap',6};e[#e+1]={'t',cV[1]};e[#e+1]={'s',cp(cV[2])}end
if c.things then
for z,k in pairs(c.things)do if k and z<=17 then e[#e+1]={'r',d(-1337),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local T,a,d,s,w=Sim.coldEnv[3861]()
zOo[2]=function(i)local q,c=a.st,a.st.hero
local b=i and q.towns[i.t]local f=b and w.at(b,i.i)if not f or not w.roomAt(b,i.i)then return{{'h',d(-993)},{'t',d(-994)}}end
local K=T.flatPrice(b,i.i,i.n)local function nU()if c.cash<K then a.note(d(-995));return false end
T.sellFlat(c)a.pay('hero',{b.id,'biz'},K,'build')c.home={town=b.id,plot=i.i,flat=i.n}a.note(d(-996))
s.back()return true
end
local e={{'h',a.F(d(-997),i.n)},{'t',a.T(f.name)..', '..w.name(b)..a.F(d(-998),w.condOf(b.plots[i.i]))},{'r',d(-940),a.money(K)},
{'r',d(-999),a.money(T.flatFee(b,i.i,i.n))..d(-818)},{'s',d(-1000)}}
local aJ={'g'}for k=2,4 do aJ[#aJ+1]={a.F(d(-1001),k),function()i.n=k end,i.n==k}end
e[#e+1]=aJ
local df=c.town~=b.id and d(-931)or c.home and c.home.own and d(-1002)or nil
e[#e+1]={'b',a.F(d(-1003),a.money(K)),nU,nil,df or c.cash<K and d(-995)or nil}if a.Money and not df then e[#e+1]=a.Money.creditRow('h',K,nU)end
return e
end
zOo[24]=function(bi)return{{'h',d(-798)},{'t',a.F(d(-799),bi or'')}}end
end
do
local AH,Ap,Dn,E,J,L,N,Q,W,a,aM,aY,am,as,bw,cd,d,dd,eC,eL,eR,eS,fg,g8,gE,gp,hk,iP,iq,mt,nn,nw,oM,oo,s,s4,vA,w,xB,xt,zZz=Sim.coldEnv[3876]()
zOo[3]=function()local o=a.st.civ;return o and o.of end
zOo[4]=function()local c,X=W(),iP()
local b=E.town()local e={{'h',d(-6586)}}if not X or X.c~=b.id then e[2]={'t',d(-6621)};return e end
e[2]={'s',a.F(d(-6622),a.money(c.cash),a.money(X.took))}
local R=xB(b)if#R==0 then e[3]={'t',d(-6623)};return e end
if zZz.n84>#R then zZz.n84=1 end
e[#e+1]={'t',d(-6624)}
local t={'g'}for f,D in ipairs(R)do local p=a.st.towns[D[1]];t[#t+1]={w.name(p)..', '..J.natName(J.natOf(p)),function()zZz.n84=f end,zZz.n84==f}end
e[#e+1]=t
e[#e+1]={'t',d(-6625)}local AB=eC:get('way')for f=1,3 do
local x=dd(b,f)e[#e+1]={'b',(zZz.s55==f and'[x] 'or'[  ] ')..a.T(AB[f][1]),function()zZz.s55=f end,x>0 and a.money(x)or d(-3682)}
e[#e+1]={'s',a.T(AB[f][2])..' '..d(-6626)..aY(s4(X,f))..'.'}end
local at,f=R[zZz.n84][1],zZz.s55
e[#e+1]={'b',d(-6627),function()hk(d(-6628),w.name(a.st.towns[at])..'. '..a.F(d(-6629),aY(s4(X,f))),
d(-6627),function()return Dn(b,X,at,f)end)end,nil,c.cash<dd(b,f)and a.F(d(-256),a.money(dd(b,f)))or nil}return e
end
zOo[44]=function()local o=a.st and a.st.civ
if not o then return end
if o.of then nw(a.st.towns[o.of.c])end
o.of,o.camp,o.app,o.hunt,o.trail,o.dirt,o.honor=nil,nil,nil,nil,{},0,0
end
zOo[68]=function(c_)return s.tabs(c_,zZz.b52,function(f)zZz.b52=f;mt[zZz.zU1]=f end)end
zOo[69]=function(t,f,h,m)local r=fg:get(f)for C,p in ipairs(r.sign)do
local g={}for j=1,#p,2 do g[j],g[j+1]=h+p[j],m+p[j+1]end
t:polyline(g)end
for C,p in ipairs(r.solid)do s.fill(h+p[1],m+p[2],p[3],p[4])end
end
zOo[70]=function()
Ap('great')local q,c,o=a.st,W(),eR()local b=E.town()local e={{'h',d(-6527)},{'s',d(-6663)},{'img',66,function(t,h,m,r)local f=0
for z in('dam light crane mast star stat park'):gmatch('%S+')do oM(t,z,h+34+f*64,m+36);f=f+1 end
s.fill(h,m+60,r,2)end}}local t=zZz.og6 and o.gw[zZz.og6]if t then
local r=fg:get(t.k)local mO=q.towns[t.c]e[#e+1]={'t',a.T(r[1])..(t.nm and' «'..E.name()..'»'or'')..' · '..w.name(mO)..(t.e and d(-6664)..t.e or d(-6665)..t.y)}
e[#e+1]={'bar',d(-6666),t.e and 100 or L(99,t.p*10//r[2])}e[#e+1]={'t',d(-6667)..xt(t.k)}e[#e+1]={'r',d(-6668),a.money(r[2]*cd(mO,100))}if t.e then
e[#e+1]={'r',d(-6669),a.money(oo(t))..d(-818)}
e[#e+1]={'bar',d(-6030),(t.q or 10)*10,t.q or 10}if(t.q or 10)<4 then e[#e+1]={'s',d(-6670)}end
end
e[#e+1]={'r',d(-6671),t.me..d(-1496)}
e[#e+1]={'s',t.me>=25 and d(-6672)or a.F(d(-6673),a.money(40*Q))}
if not t.e then
local aA=(6+eS(mO))*Q
e[#e+1]={'b',d(-537),function()gp(300,26);t.day=q.day;t.me=t.me+1
a.pay({mO.id,'gov'},'hero',L(aA,N(0,mO.gov)),'wages')if c.skill<40 then c.skill=c.skill+1 end
a.note(a.F(d(-6674),a.money(aA))..a.T(eC:get('shift')[a.rnd(3)]))
aM(t,15)if not t.e and a.rnd(5)==1 then am.push('gw'..a.rnd(3),{c=t.c,w=t.k})end
end,d(-6675),c.town~=t.c and d(-6676)..w.name(mO)..'.'or t.day==q.day and d(-6677)or nn(300,30)}
e[#e+1]={'b',d(-6678),function()zZz.gl0,zZz.xq3=0,t;s.go('cvsum','great')end}end
e[#e+1]={'b',d(-6679),function()zZz.og6=nil end}return e
end
e[#e+1]=iq({d(-6680),d(-6681),d(-6682)})
if zZz.b52>3 then zZz.b52=1 end
if zZz.b52==3 then
local r=as.works and as.works()or{}for f=2,#r do e[#e+1]=r[f]end
return e
end
if zZz.b52==1 then
e[#e+1]={'s',d(-6683)}
if#o.gw==0 then e[#e+1]={'t',d(-6684)}end
for f=#o.gw,1,-1 do
local p=o.gw[f]local r=fg:get(p.k)e[#e+1]={'b',a.T(r[1])..' · '..w.name(q.towns[p.c]),function()zZz.og6=f end,p.e and d(-6685)..p.e or L(99,p.p*10//r[2])..'%'}end
else
local al=600*Q
e[#e+1]={'t',w.name(b)..a.F(d(-6686),a.money(al))}
local aj=AH(b.id)and d(-6687)or c.mayor~=b.id and bw(b.id)<25 and d(-6688)or nn(0,nil,al)
for f in vA:gmatch('%S+')do
if gE(b,f)then
local r=fg:get(f)e[#e+1]={'b',a.T(r[1]),function()hk(a.T(r[1])..'?',a.F(d(-6689),xt(f),a.money(r[2]*cd(b,100)),a.money(al)),d(-6681),function()
g8(b,al,'plans','biz')local p=eL(b,f)p.me=15;aM(p,120);bw(b.id,8)zZz.og6=#o.gw
return d(-6690)end)end,nil,aj or nil}end
end
end
return e
end
end
do
zOo[5]=function(g)local D={};for j=1,#g,2 do D[j],D[j+1]=100-g[j],g[j+1]end;return D end
end
do
local E,G,L,N,Q,V,W,Y,_,a,aO,aY,ai,ak,bQ,d,dH,da,dy,fh,gq,j2,lq,mz,nW,po,rb,s,w=Sim.coldEnv[3882]()
zOo[6]=function(y,i,n,f)
local gR=G(y)if gR:find('{',1,true)then
local ah=_.name(i)local t,bk=nW(ah:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or G(A)or''gR=gR:gsub('{(%a)}',{n=ah,g=t,v=bk,m=A,s=a.money(n or 0),k=tostring(f or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return a.Story.sums((gR:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')))end
zOo[7]=function(p,u)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if u then k=k-((p[6]or 0)>0 and u.h//p[6]or 0)+((p[7]or 0)>0 and u.d//p[7]or 0)-(p[8]or 0)*u.r end
return V(k,5,92)end
zOo[8]=function(f)local dw,b,c,v=f=='e',a.st.ties,W(),Y()local h=b and b[f]local e={{'h',dw and d(-8594)or d(-2494)}}if not h then e[2]={'t',dw and d(-8595)or d(-8596)};return e end
local g=gq(f)local p,i,o=g or lq(h),lq(h,g),nil
e[2]={'img',104,function(t,ba,a8)a.Face.who(t,ba,a8,0.85,p)s.bold(ba+104,a8+6,_.name(p),20)s.text(ba+104,a8+34,a.cap(G(bQ(h)))..', '..(h.over or a.year())-h.by..d(-8597),17)s.text(ba+104,a8+58,da(h,g),16)
end}if dw then
if not h.st then e[3]={'bar',d(-8598),h.h};e[4]={'bar',d(-8599),h.d}end
e[#e+1]={'t',aO(ak:get(2)[h.why],i)}elseif g then
o=w.name(a.st.towns[g.town])e[3]={'s',d(-8600)..o..(g.wed and d(-8601)..g.wed or'')}
e[4]={'bar',d(-8602),g.rel}end
for k=#h.hist,N(1,#h.hist-2),-1 do local l=h.hist[k];e[#e+1]={'s',l[1]..'  '..d(l[2],l[3])}end
if h.st or not g then
if not dw then e[#e+1]={'t',h.st=='dead'and d(-8603)
or d(-8604)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-8605),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dw and d(-8606)or h.me and d(-8607)..a.money(h.me)or''}local dX=(dw and 28 or 14)-v+(h.did or-99)local aj=dX>0 and a.F(d(-8608),dX)
or c.jail and d(-8609)or(c.army or a.st.way)and d(-8610)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(dw and 28 or 45))do
if dw or j<6 or h.me then
local al=dw and(D.cost and mz(2,12)*h.r or 0)or rb(D,i)local k=D.q and aY(D.q,h)or 100
local fZ=D.here and g.town~=c.town and a.F(d(-8611),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()j2(f,j,i,dw and al or 0)end,dw and(al>0 and a.money(al)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or fZ and d(-8612)or j==4 and d(-8613)..a.money(({40,120,350,900})[h.r]*Q)..d(-8614)
or D.pay and a.money(al)or d(-8615),dw and h.d<(D.need or 0)and a.F(d(-8616),D.need)or fZ or aj or(dw or D.pay)and al>c.cash and dy(al)or nil}end
end
return e
end
zOo[9]=function(y)if type(y)=='table'then return d(y[1],y[2])end return y end
zOo[10]=function(h)return ak:get(1)[h.p or h.k][h.r]end
zOo[11]=function(dC,dT)return N(dT,L(W().cash//Q*dC//100,50000))*Q end
zOo[12]=function(D,i)if D.n then return D.n*Q end
if D.b then return mz(D.b[1],D.b[2])end
if D.wk then local C,aA=dH();return(aA or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
zOo[13]=function(h,g)return{f=h.f,n=h.n,s=h.s,age=po(h),c=g and g.town or W().town,lt=h.p and'e'or'f'}end
zOo[14]=function(h,g)local o,v=g and g.rel or 0,Y()local c=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or c>=75 and 7 or c>=45 and 8 or c>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
zOo[49]=function()local q=a.st
local b,c=q and q.ties,q and q.hero
if not b or not c or b.d0==c.day0 then return end
local x,jh,kO=fh(b.f),gq('f'),gq('e')if jh then jh.lt=nil end
if kO then kO.lt=nil end
if x and(x.cl or 0)>=35 then b.fl={f=x.f,n=x.n,s=x.s,age=po(x),c=c.town,m=b.pm and b.pm:match('^%S+')or(_.pairs({f=b.pf,n=b.pn or 1,s=1})),v=mz(5,60)}end
b.d0,b.f,b.e,b.eh,b.fn,b.en=c.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end
end
do
local C6,CQ,Ch,E,G,GF,W,a,ac,ag,ak,cJ,d,fk,gm,hK,mC,p,rU,s,w,zZz=Sim.coldEnv[3879]()
zOo[15]=function(gz)local c,A=W(),cJ()local x=A.f
if not x then return{{'h',d(-7617)},{'t',d(-7618)}}end
if gz then
return{{'h',x.war and d(-7619)or d(-7620)},
{'t',x.war and d(-7621)
or d(-7622)},{'b',x.war and d(-7623)or d(-7624),CQ},{'b',d(-1286),function()s.back()end}}end
local e={{'h',x.war and d(-7625)or d(-7617)},
{'s',d(-7626)..G(gm(x.r))..(x.war and d(-7627)..x.n-1 ..d(-7628)or d(-7629)..a.money(w.wage(E.town(),rU[x.r]))..d(-818))},{'img',190,GF}}if not x.war then
e[#e+1]={'t',d(-7630)}e[#e+1]={'s',d(-7631)..c.health..d(-7632)..A.dr}
e[#e+1]={'b',d(-7633),function()hK(180,20);c.did.drill=a.st.day
fk('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},C6)end,nil,c.did.drill==a.st.day and d(-468)or c.town~=x.town and d(-7634)or mC(180,20)or nil}
e[#e+1]={'b',d(-7503),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-7635)
or d(-7636)}if x.med then e[#e+1]={'t',d(-7637)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-7638),ac}return e
end
local bi=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-7639)or d(-7640)}
e[#e+1]={'s',d(-7631)..c.health..d(-7632)..A.dr}e[#e+1]={'b',d(-7641),Ch,nil,bi>0 and ag(d(-7642),bi)or nil}
e[#e+1]={'b',d(-7643),function()s.go('front',true)end}return e
end
zOo[47]=function()a.st.mil,a.st.band=nil,nil;zZz.b50,zZz.bD1,zZz.gz2=1,nil,nil end
end
do
local E,FN,FR,Fx,J,L,a,aQ,cU,cn,d,d3,gw,hi,j6,jz,lf,p2,s,w=Sim.coldEnv[3871]()
zOo[16]=function()local b,c=E.town(),a.st.hero
local t,ag=cU(),j6(b)local e={{'h',d(-4027)}}if t.mech>0 then e[#e+1]={'r',d(-4046),t.mech}end
local bo
for j,y in ipairs(t.cars)do
local ad=y.t==b.id
bo=bo or ad
e[#e+1]={'img',ad and 168 or 70,function(C,C,m)local o=gw:get(y.m)jz(m,ad and 162 or 64)s.bold(16,m+7,a.T(o[1])..(j==t.car and d(-4047)or''),20)s.text(16,m+33,d(-4048)..y.c..'/10'..d(-4049)..o.kg..d(-4018)..(ad and''or' · '..w.name(a.st.towns[y.t])),17)
if not ad then return end
local h,bf=14,m+56
local function ce(aU,a3)s.btn(h,bf,148,46,aU,a3);h=h+152;if h>400 then h,bf=14,bf+52 end end
if y.c<9 then
if ag.made then ce(d(-4050)..a.money(p2(y)),function()cn(hi(y))end)end
if o.k~='boat'then ce(d(-4051),function()cn(FN(y))end)
elseif aQ(9)>0 then ce(d(-4052),function()d3(9);y.c=L(10,y.c+3)end)end
end
if j~=t.car then ce(d(-4053),function()t.car=j end)end
ce(d(-4007)..a.money(lf(y)),function()s.ask(table.unpack({d(-4054)..a.T(o[1])..'?',a.F(d(-4055),a.money(lf(y))),d(-823),function()return FR(j)end}))
end)end}end
if not bo then e[#e+1]={'t',d(-4056)}end
if bo then
for C,l in ipairs(J.roadsOf(b.id))do
local at=l[1]==b.id and l[2]or l[1]
Fx(e,l,at,w.name(a.st.towns[at])..': ')end
end
e[#e+1]={'b',d(-4030),s.link('cars'),nil,not ag.mart and d(-461)or nil}return e
end
end
do
local J,a,a6,eU,rY,tk,wM,zM=Sim.coldEnv[3843]()
zOo[17]=function(j)local F={}for v=1,6 do local B=J.side(j,v);if B then F[#F+1]=B end end
return F
end
zOo[18]=function(j)local o=a.st.land:sub(j,j);return o~='s'and o~='l'and o~='m'end
zOo[19]=function(q,aW,at,iN)local dZ=q.land
local al,ef,pA,av={[aW]=0},at and{}or nil,{[0]={aW}},0
local zQ
if at then
local function ad(j)local h,m=J.xy(j);return h+m%2*0.5,m*0.866 end
local b6,ch=ad(aW);local ba,a8=ad(at)local d_=((ba-b6)^2+(a8-ch)^2)^0.5
zQ=function(j)local h,m=ad(j);local v=math.abs((ba-b6)*(ch-m)-(b6-h)*(a8-ch))/d_;return v>3 and 3 or math.floor(v)end
end
local o=0
while o<=av do
local e=pA[o]if e then
pA[o]=nil
for k=1,#e do
local j=e[k]if al[j]==o then
if j==at then av=-1;break end
for v=1,6 do
local B=J.side(j,v)local r=B and rY[dZ:sub(B,B)]if r then
if iN then
if iN[J.ekey(j,B)]then r=1 else r=r+zQ(B)+a6(q.seed,51,j+B)%2+(J.river(j,B)and 3 or 0)end
end
local y=o+r
if not al[B]or y<al[B]then
al[B]=y;if ef then ef[B]=j end
local p=pA[y];if not p then p={};pA[y]=p end
p[#p+1]=B
if y>av then av=y end
end
end
end
end
end
end
if av<0 then break end
o=o+1
end
return al,ef
end
zOo[25]=function(cf,l2,h,m,k)local kT,kU=h//k,m//k
local an,h_=h%k,m%k
local function y(i,e)return a6(cf,l2,i,e)%256 end
local av=y(kT,kU)*(k-an)+y(kT+1,kU)*an
local Cn=y(kT,kU+1)*(k-an)+y(kT+1,kU+1)*an
return(av*(k-h_)+Cn*h_)//(k*k)end
zOo[26]=function(q)local cf,k=q.seed,J.w*J.h
local jl,F={},{}local uw,g0={},{}for f=1,4 do uw[f]=a6(cf,31,f)%3==0 and 1 or 0 end
uw[a6(cf,32)%4+1]=2
for j=1,k do
local h,m=J.xy(j)local y=(eU(cf,1,h,m,4)*2+eU(cf,5,h,m,2))//3+14
g0[1],g0[2],g0[3],g0[4]=h,J.w-1-h,m,J.h-1-m
for f=1,4 do if g0[f]<3 then y=y-uw[f]*(3-g0[f])*26 end end
jl[j]=y
end
local gN,nb={},{}for j=1,k do
local h,m=J.xy(j)if jl[j]<92 and(h==0 or m==0 or h==J.w-1 or m==J.h-1)then gN[j]=true;nb[#nb+1]=j end
end
local ad=1
while nb[ad]do
for v=1,6 do local B=J.side(nb[ad],v);if B and not gN[B]and jl[B]<92 then gN[B]=true;nb[#nb+1]=B end end
ad=ad+1
end
for j=1,k do
local h,m=J.xy(j)local y,kt=jl[j],eU(cf,2,h,m,3)F[j]=gN[j]and's'or y<80 and'l'or y>196 and'm'or y>168 and(kt>130 and'H'or'h')or kt>136 and'f'or'p'
end
local br,ar,dV={},0,0
for j=1,k do
if not br[j]and F[j]~='s'and F[j]~='l'then
local p,f={j},1
br[j]=j
while p[f]do
for v=1,6 do local B=J.side(p[f],v);if B and not br[B]and F[B]~='s'and F[B]~='l'then br[B]=j;p[#p+1]=B end end
f=f+1
end
if#p>dV then ar,dV=j,#p end
end
end
q.land=table.concat(F)return jl,br,ar
end
zOo[27]=function(bb,bp)if bp%3~=0 then return end
local m=bp//3
local o6=bb-m%2
if m<0 or m>=J.h or o6%2~=0 then return end
local h=o6//2
if h<0 or h>=J.w then return end
return m*J.w+h+1
end
zOo[28]=function(es,hO,e2,bX)
local v=hO%3==1 and 1 or-1
e2[1],e2[2],e2[3]=tk(es,hO+2*v)or 0,tk(es-1,hO-v)or 0,tk(es+1,hO-v)or 0
if bX then bX[1],bX[2],bX[3],bX[4],bX[5],bX[6]=es,hO-2*v,es-1,hO+v,es+1,hO+v end
end
zOo[29]=function(q,jl)local cf,dZ=q.seed,q.land
local function nA(j)local o=dZ:sub(j,j);return o=='s'or o=='l'end
local jk={}for j=1,J.w*J.h do
local o=dZ:sub(j,j)if o=='m'or o=='h'or o=='H'then jk[#jk+1]={j,a6(cf,41,j)%1000-(o=='m'and 400 or 0)}end
end
table.sort(jk,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local uo,gO,uW={},{},{}
local e2,bX,xw={},{},{}local hz=0
for C,DD in ipairs(jk)do
if hz>=6 then break end
local h,m=J.xy(DD[1])local es,hO=2*h+m%2,3*m-2
local bI,hX,aa={},{},false
for C=1,70 do
local I=(es+8)*256+hO+8
bI[I]=true
wM(es,hO,e2,bX)if uW[I]and#hX>0 then aa=true;break end
local bN=false
for f=1,3 do if e2[f]>0 and nA(e2[f])then bN=true end end
if bN then aa=#hX>0;break end
local ba,a8,jZ,nR
for f=1,5,2 do
local ep,cK=bX[f],bX[f+1]if not bI[(ep+8)*256+cK+8]then
wM(ep,cK,xw)local K,e0,i,e=0,0,nil,nil
for p=1,3 do
local j=xw[p]
K=K+(j>0 and jl[j]or 300);e0=e0+1
if j>0 and(j==e2[1]or j==e2[2]or j==e2[3])then if i then e=j else i=j end end
end
if i and e then
local y=K*4//e0+a6(cf,43,ep,cK)%40
if not jZ or y<jZ then ba,a8,jZ,nR=ep,cK,y,J.ekey(i,e)end
end
end
end
if not ba then break end
hX[#hX+1]=nR;hX[#hX+1]=I
es,hO=ba,a8
end
if aa and#hX>=8 then
hz=hz+1
for f=1,#hX,2 do
if not gO[hX[f]]then gO[hX[f]]=true;uo[#uo+1]=hX[f]end
uW[hX[f+1]]=true
end
uW[(es+8)*256+hO+8]=true
end
end
q.riv=uo
J.riv=nil
end
zOo[30]=function(q,br,tJ)local R,dh,dp={},0,0
for j=1,J.w*J.h do
if br[j]==tJ and J.free(j)then
local h,m=J.xy(j)local g0=(h==0 or m==0 or h==J.w-1 or m==J.h-1)and 1000000000 or 0
R[#R+1]={j,a6(q.seed,7,j)%1000000+g0}dh,dp=dh+h,dp+m
end
end
table.sort(R,function(i,e)if i[2]~=e[2]then return i[2]<e[2]end return i[1]<e[1]end)local de=J.idx(dh//#R,dp//#R)local ar,cT=R[1][1],9999
for C,u in ipairs(R)do
local v=J.dist(u[1],de)*4+u[2]%4
if v<cT and u[2]<1000000000 then ar,cT=u[1],v end
end
local b0={ar}for fx=6,2,-1 do
for C,u in ipairs(R)do
if#b0>=J.TOWNS then break end
local aa=u[2]<1000000000 or fx==2
for C,t in ipairs(b0)do if J.dist(t,u[1])<fx then aa=false;break end end
if aa then b0[#b0+1]=u[1]end
end
end
return b0
end
zOo[31]=function(q,bx)local G,hE,ck=q.towns,{},{}local function c9(i,e)if i>e then i,e=e,i end
local I=i*100+e
if ck[I]then return end
ck[I]=true
hE[#hE+1]={i,e,bx[i][e],0,{}}end
for i=1,#G do
local c5,hg
for e=1,#G do
if e~=i then
if not c5 or bx[i][e]<bx[i][c5]then hg,c5=c5,e
elseif not hg or bx[i][e]<bx[i][hg]then hg=e end
end
end
c9(i,c5);c9(i,hg)end
local lE={}
local function k8(i)while lE[i]~=i do i=lE[i]end return i end
for i=1,#G do lE[i]=i end
for C,l in ipairs(hE)do lE[k8(l[1])]=k8(l[2])end
while true do
local pq,sh,cT
for i=1,#G do
for e=i+1,#G do
if k8(i)~=k8(e)then
local v=bx[i][e]if not cT or v<cT then pq,sh,cT=i,e,v end
end
end
end
if not pq then break end
c9(pq,sh);lE[k8(pq)]=k8(sh)end
table.sort(hE,function(g,p)if g[3]~=p[3]then return g[3]<p[3]end if g[1]~=p[1]then return g[1]<p[1]end return g[2]<p[2]end)q.roads=hE
end
zOo[32]=function(q,l,iN)local aW,at=q.towns[l[1]].cells[1],q.towns[l[2]].cells[1]
local C,ef=zM(q,aW,at,iN)local ae,ad={},at
while ad do table.insert(ae,1,ad);ad=ef[ad]end
if ae[1]~=aW then ae={aW,at}end
for f=1,#ae-1 do iN[J.ekey(ae[f],ae[f+1])]=true end
l[5]=ae
l[3]=(#ae-1)*J.KM
end
zOo[33]=function(q)
J.graph=nil
for z=2,#q.towns do
if q.towns[z].rank>=3 then
local ae=J.route(z,1,'foot')if ae then for f=1,#ae.legs do ae.legs[f][4]=1 end end
end
end
J.graph,J.nets=nil,nil
end
zOo[34]=function(q,bx,k)local hS={1}while#hS<k do
local ar,f2
for z,b in ipairs(q.towns)do
local cP=1000000
for C,o in ipairs(hS)do if bx[o][z]<cP then cP=bx[o][z]end end
if b.rank>=2 and cP<100000 and cP>(f2 or 0)then ar,f2=z,cP end
end
if not ar then break end
hS[#hS+1]=ar
end
for z,b in ipairs(q.towns)do
local a9,cP=1,1000000
for f,o in ipairs(hS)do if bx[o][z]<cP then a9,cP=f,bx[o][z]end end
b.nat=a9
end
for f,o in ipairs(hS)do q.towns[o].cap=true;q.towns[o].nat=f end
local F={}
for j=1,#q.land do
local o=q.land:sub(j,j)local a9=0
if o~='s'then
local cP=1000
for C,b in ipairs(q.towns)do local v=J.dist(j,b.cells[1]);if v<cP then cP,a9=v,b.nat end end
end
F[j]=tostring(a9)end
q.nat,q.nn=table.concat(F),#hS
end
end
do
local J,a,a6,af,bn,g3,gx,h9,iC,ip,kz,qZ,w=Sim.coldEnv[3844]()
zOo[20]=function(b)if#b.cells>=4 then return false end
local ar,si
for C,o in ipairs(b.cells)do
for C,j in ipairs(J.near(o))do
if J.free(j)and not J.owner(j)then
local c6=true
for C,B in ipairs(J.near(j))do local D=J.owner(B);if D and D~=b.id then c6=false end end
local c=a6(a.st.seed,b.id,j)%1000
if c6 and(not si or c<si)then ar,si=j,c end
end
end
end
if not ar then return false end
if not b.rank and#b.cells>=2 and not b.wardBase then b.wardBase=#b.cells end
b.cells[#b.cells+1]=ar
for C=1,36 do b.plots[#b.plots+1]=0 end
J.own=nil;w.touch(b)return true
end
zOo[21]=function(b,f)local dF=(f.cat=='prod')and 2 or(f.cat=='home')and 1 or 0
for C=1,2 do
local ar,iB
for j=1,#b.plots do
local g=b.plots[j]local nh=g~=0 and iC(g)==0 and w.ownerOf(g)~=2
if g==0 or nh then
local B=(j-1)%36
local v=math.abs(2*(B//6)-5)+math.abs(2*(B%6)-5)+(j-1)//36*6
local n=(dF==0 and v or dF==2 and-v or math.abs(v-7))*4+a6(b.id,j,5)%7+(nh and 60 or 0)if not iB or n<iB then ar,iB=j,n end
end
end
if ar then return ar end
if not g3(b)then return end
end
end
zOo[22]=function(b,k)local bi=k
for j=1,#b.plots do
if bi==0 then break end
local g=b.plots[j]local f=af.list[g&63]if f and f.cap>0 and ip(g)==gx and(w.ownerOf(g)~=2 or f.cap>8)then
local ab=f.cap-h9(g)if ab>bi then ab=bi end
if ab>0 then b.plots[j]=g+(ab<<8);bi=bi-ab end
end
end
a.st.outside=a.st.outside-(k-bi)w.touch(b)return k-bi
end
zOo[23]=function(b)
local cf=a.st.seed
local function c(k)return a6(cf,b.id,k,21)end
local gL,kt,jm,lg=J.around(b,'p'),J.around(b,'f'),J.around(b,'h'),J.around(b,'w')local function cB(z,k)for C=1,k do w.build(b,af.by[z],true)end end
local l=b.rank
if l==4 then for C=1,3 do g3(b)end elseif l==3 then g3(b)end
if l==1 then
cB('farm',gL>0 and 1+c(1)%5 or 1)if lg>0 and c(2)%2==0 then cB('fishery',1+c(4)%2)end
if kt>0 and c(3)%2==0 then cB('sawmill',1)end
if c(5)%4==0 then cB('workshop',1)end
elseif l==2 then
cB('farm',1+c(3)%3);cB('workshop',2+c(1)%4)if kt>0 then cB('sawmill',1)end
if lg>0 then cB('fishery',1)end
if jm>0 and c(2)%2==0 then cB('mine',1)end
if w.rail(b)then cB('factory',1+c(4)%2)end
elseif l==3 then
cB('farm',c(3)%3);cB('workshop',3+c(4)%4);cB('factory',3+c(1)%4)if jm>0 and c(2)%2==0 then cB('mine',1)end
else
cB('workshop',6);cB('factory',15+c(1)%4)end
for C=1,200 do if not w.week(b,true)then break end end
for j=1,#b.plots do
if b.plots[j]==0 then
local l=a6(cf,b.id,j,62)%100
if l<(#b.plots>72 and 30 or 9)then
local M=l%3==0 and af.by.workshop or 1+a6(cf,b.id,j,63)%2
b.plots[j]=bn(M,kz,a6(cf,b.id,j,64)%11,0,l<4 and 0 or 1+l%4)end
end
end
w.touch(b)if w.scan(b).free<#b.plots//12 then
for j=1,#b.plots do
local g=b.plots[j]local f=af.list[g&63]local l=a6(cf,b.id,j,65)%100
if f and f.cap>0 and l<14 then
a.st.outside=a.st.outside+h9(g)
b.plots[j]=l<5 and 0 or bn(g&63,kz,0,0,l<10 and 0 or 1+l%4)end
end
w.touch(b)end
local o=w.scan(b)b.folk,b.biz,b.gov=o.res*300,o.jobs*500,o.res*100
a.st.world=0;a.st.worldBig=-1
b.rank=nil
end
zOo[35]=function(b)local c=a.st.hero
local ar
for j=#b.plots,1,-1 do
local g=b.plots[j]local f=af.list[g&63]if f and f.cap>0 and ip(g)==gx and w.ownerOf(g)==0 and not(c and c.home and c.home.town==b.id and c.home.plot==j)and(not ar or g&63<b.plots[ar]&63)then ar=j end
end
if not ar then return end
a.st.outside=a.st.outside+h9(b.plots[ar])b.plots[ar]=0
w.touch(b)if a.People and c then a.People.closed(b,ar)end
return ar
end
zOo[36]=function(b,k)local bi=k
for j=#b.plots,1,-1 do
if bi==0 then break end
local g=b.plots[j]
local f=af.list[g&63]if f and f.cap>0 and ip(g)==gx then
local F=h9(g)if F>bi then F=bi end
if F>0 then b.plots[j]=g-(F<<8);bi=bi-F end
end
end
a.st.outside=a.st.outside+(k-bi)w.touch(b)end
zOo[37]=function(b,M)for dT=1,M-1 do
for j=#b.plots,1,-1 do
local g=b.plots[j]if g&63==dT and ip(g)==gx and w.ownerOf(g)==0 then
b.plots[j]=qZ(g-dT+M,a.st.hero and 10 or 4+a6(a.st.seed,b.id,j,61)%7)w.touch(b)return true
end
end
end
end
end
do
local E,a=Sim.coldEnv[3845]()
zOo[38]=function(aN,aw)local q=a.st
q.day=84
aw=aw or{}local c={town=aN,age0=aw.age or 17,day0=q.day,cash=300,bank=0,health=100,energy=100,food=80,
mood=60,clean=70,stock=6,edu=1,learnt=0,skill=5,did={},tried={},pp={},seen={[aN]=true},shifts=0,hurt={},sex=aw.sex or 1,n=aw.n,s=aw.s,name=aw.name,look=aw.look,stats=aw.stats or{4,4,4,4,4,4},traits={}}q.hero=c
if c.health>E.top()then c.health=E.top()end
if a.People then a.People.family(c,q.towns[aN])end
return c
end
end
do
local d6,hl=Sim.coldEnv[3847]()
zOo[39]=function()d6.day,d6.h,d6.t=-1,nil,nil;hl.day,hl.h=-1,nil end
end
do
local a,jF,nG,w=Sim.coldEnv[3852]()
zOo[40]=function(b,l,ac)local R={}for j=1,#b.plots do
if w.isOpen(b,j)then
local f,g=w.at(b,j)if ac and f.cap>0 and w.numOf(g)>0 or not ac and f.jobs>0 then R[#R+1]=j end
end
end
return#R>0 and R[l%#R+1]or 0
end
zOo[41]=function(c,b)local l=a.hash(a.st.seed,b.id,77)local ac=jF(b,l,true)local mJ=l//7%#nG+1
c.fam=mJ
c.pp[1]={f=true,n=l//3%12+1,s=mJ,age=38+l%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=1,home=ac,work=jF(b,l//11,false)}c.pp[2]={f=false,n=l//5%12+1,s=mJ,age=41+l//13%9,town=b.id,rel=80,met=a.st.day,lent=0,kin=2,home=ac,work=jF(b,l//17,false)}
if ac>0 then c.home={town=b.id,plot=ac,kin=true}end
end
end
do
local a,zZz=Sim.coldEnv[3866]()
zOo[42]=function()if zZz.lU1~=a.st then zZz.jx2,zZz.lU1,zZz.lP0={},nil,nil end end
end
do
local BL,E,G,L,N,O,Q,T,V,a,ag,aq,bI,bM,bR,bw,d,fk,ft,gA,iD,iS,mX,q0,rI,s,tY,vn,vo,w,xr,xs,zZz=Sim.coldEnv[3873]()
zOo[43]=function()zZz.cD0,zZz.dM1,zZz.qa2,zZz.b53=nil,0,nil,1;a.Plan.running=nil end
zOo[56]=function(b,B)return N(2*Q,E.pay(b,1)//6*B[6]//10)end
zOo[59]=function(b)local F,ff,gJ,Y={},{},a.month(),a.st.day
for f=1,24 do
local j=a.hash(a.st.seed,Y,b.id*37+f,981)%#vn+1
if not ff[j]then
ff[j]=true
local n=vn[j]local A,bL=tonumber(n:match('^%d+'))or 0,n:match(' (%a+)$')local i,e=A//100,A%100
if(A==0 or i<=e and gJ>=i and gJ<=e or i>e and(gJ>=i or gJ<=e))and(n:sub(1,1)=='d')==(#F==3)and(not bL or w.count(b,bL)>0)then
F[#F+1]=j
if#F==4 then break end
end
end
end
return F
end
zOo[60]=function(b,aI)return aI+(w.count(b,'police')>0 and 8 or 0)-E.q(6)*2-E.q(3)*2 end
zOo[61]=function()local q,c,b,r=a.st,a.st.hero,E.town(),bM()local e={{'h',d(-4951)},{'s',w.name(b)..d(-4952)},
{'t',r.gig==q.day and d(-4953)or d(-4954)}}
for C,j in ipairs(tY(b))do
local B=vo:get(j)local v=B[8]local e5=v and bI(b,v[2])e[#e+1]={'s',G(B[2])..' '..a.span(B[4])..d(-4955)..B[5]..' · '..G(rI:get(B[3])[4])..(v and d(-4956)..(e5<12 and d(-4957)or e5<22 and d(-4958)or d(-4959))or'')}
e[#e+1]={'b',G(B[1]),function()xr(j)end,d(-4960)..aq(xs(b,B)*135//100)}if not v and r.gig~=q.day then e[#e+1]={'b',d(-4961),function()xr(j,true)end}end
end
local yv=w.find(b,'odd')
if#yv>0 then
e[#e+1]={'gap',6}e[#e+1]={'t',d(-4962)}for C,j in ipairs(yv)do
local aj,r=T.can(T.by.odd,j),T.season(b,j)e[#e+1]={'b',G(r[3]),function()T.run(T.by.odd,j);iD()end,G(w.at(b,j).name)..' · '..aq(T.ODD*r[5]//100)..((r[9]or 0)>0 and d(-4963)or''),aj}
end
end
return e
end
zOo[62]=function(cS,k,aL)if k>0 then
if cS~='world'then k=L(k,N(0,a.st.towns[cS[1]][cS[2]]))end
if k>0 then a.pay(cS,'hero',k,aL)end
elseif k<0 then
k=-L(-k,N(0,a.st.hero.cash))if k<0 then a.pay('hero',cS,-k,aL)end
end
return k
end
zOo[63]=function(k)local c=a.st.hero
k=L(100,c.skill+k)-c.skill
if k<=0 then return''end
c.skill=c.skill+k
return' '..gA(c.job and iS(a.st.towns[c.job.town],c.job.plot))..' +'..k..'.'end
zOo[64]=function(bt)return bt<35 and 0 or bt<60 and 1 or bt<85 and 2 or 3 end
zOo[65]=function(z,eD,bN)
local ho=a.Games
if ho and ho[z]then return ho[z](eD,bN)end
local c=a.st.hero
bN(V(20+c.skill*2//5+E.q(tonumber(BL:match(z..'(%d)'))or 3)*7+a.rnd(46),0,100))end
zOo[66]=function(n,M,au,bQ)zZz.cD0={s=n,k=M,g=au,t=bQ}s.go('work_done')end
zOo[67]=function(j,gL)local q,c,b,r=a.st,a.st.hero,E.town(),bM()local B=vo:get(j)if r.gig==q.day then return a.note(d(-4943))end
if c.energy<B[5]+6 then return a.note(d(-4944))end
if q.min+B[4]>a.DAY then return a.note(d(-466))end
r.gig,q.min,c.energy=q.day,q.min+B[4],c.energy-B[5]
E.fx({food=-5})local function bN(bt)local n=gL and 1 or ft(bt)local v=B[8]local k=bR({b.id,'biz'},xs(b,B)*({25,75,100,135})[n+1]//100,'gig')local au=k>0 and ag(d(-4945),aq(k))or d(-4946)
au=au..(n>0 and mX(n)or'')if n==3 then
E.fx({mood=6})if not v then bw(2);au=au..d(-4941)end
end
if v then
if a.rnd(100)<=bI(b,v[2]+(n==0 and 14 or n==3 and-8 or 0))then au=au..d(-4947)..(O.caught(b,v[1],v[3],v[4])or'')
else au=au..d(-4948)end
end
a.news({'1DL','1DL'},b.id,B[1])q0(n,B[3],gL and d(-4950)..' '..au or au,G(B[1]))
end
if gL then return bN(0)end
fk(B[3],{lv=c.skill>=45 and 3 or c.skill>=15 and 2 or 1,dark=B[8]and true or nil},bN)end
end
do
local D2,J,a,a1,jo,oo,w=Sim.coldEnv[3878]()
zOo[45]=function(b,k)local l=a.st and a.st.tl and a.st.tl[b.id]
local o=w.scan(b)if l and not a1.forced and jo(o)then
local aF=o.res-oo(b,l)if aF<=0 then return end
if k>aF then k=aF end
end
return D2(b,k)end
zOo[46]=function()local k,bI={},{}for C,b in ipairs(a.st.towns)do local f=J.natOf(b);if not bI[f]then bI[f]=true;k[#k+1]=f end end
if#k<2 then k[#k+1]=k[1]%#J.NATIONS+1 end
return k
end
end
do
local a,zZz=Sim.coldEnv[3881]()
zOo[48]=function()zZz.g20=nil;if a.st then a.st.way=nil end end
end
do
local G,L,a,af,dc,mU,ow,p9,w,zZz=Sim.coldEnv[3883]()
zOo[50]=function()local q=a.st
local c=q and q.hero
if not c then return end
local H,P,f=dc(),p9(),af()H.tr={}for B=1,L(4,#P)do
local u=P[a.hash(q.seed,q.day,B)%#P+1]local jd=G(u.n)==G(ow(c))for C,p in ipairs(H.tr)do jd=jd or p.n==u.n end
if not jd then H.tr[#H.tr+1]={n=u.n,f=u.f,b=u.b,d=u.d,k=u.k,w=u.w}end
end
if zZz.tj1 then return end
for j=#f.worlds,1,-1 do if f.worlds[j].seed==q.seed or j<#f.worlds-6 then table.remove(f.worlds,j)end end
f.worlds[#f.worlds+1]={seed=q.seed,y0=q.y0,nn=q.nn or 1,sz=q.sz,n=w.pair(q.towns[1])}
mU()end
end
do
local a,ai=Sim.coldEnv[3884]()
zOo[51]=function()local q=a.st
local H,c=q and q.dr,q and q.hero
if not H or not c or H.d0==c.day0 then return end
local v=H.d
if v and(v.st or v.k==2)then H.d,H.ask=nil,nil end
if H.d then H.d.did,H.d.since=-99,q.day end
H.d0,H.past,H.free=c.day0,{},nil
H.o={inc=H.o.inc,left=H.o.left}
H.z={none=ai(2)==1 or nil,w=q.day+500}end
end
do
local a=Sim.coldEnv[3885]()
zOo[52]=function()local H=a.st and a.st.ech;if H then a.st.ech={e=H.e,ed=H.ed,done=H.done}end end
end
do
local G,a=Sim.coldEnv[3891]()
zOo[53]=function(c)local B=c.job
if not B then return end
c.posts=c.posts or{}local P=c.posts
local ef=P[#P]local f=G.at(a.st.towns[B.town],B.plot)if not f or ef and ef.k==f.id and ef.tier==B.tier and ef.town==B.town and ef.plot==B.plot then return end
if#P==10 then table.remove(P,1)end
P[#P+1]={town=B.town,k=f.id,plot=B.plot,tier=B.tier,day=a.st.day}end
zOo[54]=function(q)local c=q.hero
if not c then return end
c.sinceBio=c.sinceBio or q.day
c.startTown=c.startTown or c.town
c.settled=c.settled or(c.home and c.home.town or c.town)
end
end
do
zOo[55]=function(q)local c=q.hero
if not c.accounts then c.accounts,c.booksFrom={},q.day end
q.level=q.level or 2
end
end
do
local T,a,d,nK,vF,w=Sim.coldEnv[3851]()
zOo[57]=function(b,j)local f,A,m=w.at(b,j),a.month(),a.year()for k=1,#vF-1 do
local ym,r,eI=vF[k]:match('(%d+) (%a+) (%d+)')local i,e=tonumber(ym)//100,tonumber(ym)%100
if(r=='any'or f.id==r)and(i<=e and A>=i and A<=e or i>e and(A>=i or A<=e))and m<=tonumber(eI)then return nK:get(k),k end
end
return nK:get(nK.n),nK.n
end
zOo[58]=function(c,b,j)local f=w.at(b,j)if f.season and a.winter()and select(2,T.season(b,j))==nK.n then return d(-578)end
if a.hash(a.st.seed,a.st.day,b.id*1000+j,31)%100>=60 then return d(-579)end
end
end
do
local E,G,a,iH=Sim.coldEnv[3867]()
zOo[71]=function(y,i)return(G(y):gsub('{h}',function()return(E.name():match('^%S+'))end):gsub('{a}',function()return a.money(i.amt)end):gsub('{b}',function()return a.money(iH(i))end))end
end
Sim.ov=zOo error('',0)
