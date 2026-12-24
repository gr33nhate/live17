local zOo={}
do
local AH,AN,B1,Bp,E,L,N,Q,V,W,a,aH,aM,aO,af,bc,be,cd,d,eC,eR,fg,g8,hJ,ix,kR,pI,w=Sim.coldEnv[5156]()
zOo[1]=function()local p=a.st.scenes;local u=p and p[1];return u and ix:get(u.id),u and u.a end
zOo[2]=function(i)return a.st.towns[i and i.c or W().town]end
zOo[3]=function(y,i)local n=a.T(y)if not n:find('[{$]')then return n end
local b=hJ(i)n=n:gsub('{?%$%d+}?',function(A)local k=tonumber(A:match('%d+'));return a.money(A:sub(1,1)=='{'and cd(b,k)or k*Q)end)return(n:gsub('{(%a)}',function(f)if f=='c'then return w.name(b)end
if f=='m'then return i.s and a.money(i.s)or a.T(eC:get('new')[i.k or 1])end
return i.w and a.T(fg:get(i.w)[1])or a.T(af.list[af.by.park].name)end))end
zOo[4]=function(an,i)local c,o,b=W(),eR(),hJ(i)local X,F=o.of,{}local function az(bB,y)F[#F+1]=a.T(bB)..' '..(type(y)=='number'and(y>0 and'+'or'')..y or y)..'.'end
a.Self.apply(an,{as={cash='_',pay='_'},why='work',town=b})for f,y in pairs(an)do
if f=='cash'then if y>0 then kR(b,y*Q)else g8(b,-y*Q)end
elseif f=='treas'then
y=cd(b,y)if y>0 then a.pay('world',{b.id,'gov'},y,'grant')else y=-L(-y,N(0,b.gov));a.pay({b.id,'gov'},{b.id,'folk'},-y,'works')end
az({'0E+','0E+'},(y>0 and'+'or'-')..a.money(y>0 and y or-y))elseif f=='kick'then y=cd(b,y);kR(b,y,'bribe');if X then X.took=X.took+y end
elseif f=='appr'then if X then X.appr=V(X.appr+y,0,100);az({'1bN','1bN'},y)end
elseif f=='susp'or f=='dirt'then B1(y);if y>0 then F[#F+1]=d(-6488)end
elseif f=='votes'then if o.camp then o.camp.pts=o.camp.pts+y;az({'1bP','1bP'},y)end
elseif f=='honor'then o.honor=N(0,o.honor+y)elseif f=='pay'then local B=pI();if B then B.plus=(B.plus or 0)+E.pay(b,B.tier,B.plot)*y//100 end
elseif f=='work'then local t=AH(b.id);if t then aM(t,y*10)end
elseif f=='e'then c.energy=N(0,c.energy-y)end
end
local n=an.act and AN[an.act](i,b)if n then F[#F+1]=n end
return table.concat(F,' ')end
zOo[5]=function(i)local v=bc();return a.T(v.t or aH:get(i.k)[1])end
zOo[6]=function(i)local v=bc();return aO(v.x or aH:get(i.k)[2],i)end
zOo[7]=function(C,j)local v=bc();return v and v.o[j]and Bp[j]or nil end
zOo[8]=function(b,j,I)
local g=b.plots[j]if not g or g&63~=af.by.park then return end
local M=I==2 and af.by.workshop or af.by.rows
b.plots[j]=0
w.touch(b)w.build(b,M,false,nil,j)a.pay({b.id,'biz'},'world',L(w.cost(b,af.list[M]),N(0,b.biz)),'build')be({'1eZ','1eZ'},b.id,w.pair(b),eC:get('new')[I])
end
end
do
local E,G,L,N,Q,S,V,W,Y,_,a,aO,aY,ai,ak,bQ,bR,be,bw,cE,cP,cS,d,dH,dy,eE,eo,fh,gq,lc,nM,pU,pV,pt,q9,rb,w,xA,yA,yK=Sim.coldEnv[5162]()
zOo[9]=function(bB,g,h)local i,e=_.pairs(g);a.Press.note('life',bB,0,i,e,h)end
zOo[10]=function(b,dF)local l,k,bD=ai(100000),0,0
for j=1,#b.plots do
if w.isOpen(b,j)then
local f,g=w.at(b,j)if dF=='home'and f.cap>0 and w.numOf(g)>0 or dF=='work'and f.jobs>0 or dF:find(' '..f.id..' ',1,true)then
k=k+1
if a.hash(l,k)%k==0 then bD=j end
end
end
end
return bD
end
zOo[11]=function(g,j_)local r=q9(a.st.towns[g.town],ak:get(48)[j_]or'work');if r>0 then g.work=r end end
zOo[12]=function(i,ig,Ec,j_)local b=E.town()local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=b.id,rel=ig,met=Y(),last=Y(),lent=0,home=q9(b,'home'),work=q9(b,'work'),lt=Ec}
S(g,j_)return _.add(g,true)end
zOo[13]=function(ah,i)local c=W()return ah=='world'and'world'or ah=='boss'and dH()or{ah=='pal'and i.c or c.town,ah=='pal'and'folk'or ah=='boss'and'biz'or ah}end
zOo[14]=function(bk,k)if bk~='world'and a.st.towns[bk[1]][bk[2]]<k then if bk[2]=='folk'then bk='world'else k=N(0,a.st.towns[bk[1]][bk[2]])end end
if k>0 then a.pay(bk,'hero',k,'tie')end
return k
end
zOo[15]=function(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)
if k>0 then g.last=Y()end
return k>=8 and d(-8563)or k<=-8 and d(-8564)or nil
end
zOo[16]=function(D,i,n9)local c,b,q=W(),lc(),a.st
local u,x,A,o,r=fh(b.e),b.f,q.mon,q.civ,D.w
local n=rb(D,i)if D.pay and c.cash<n then a.note(dy(n));return false end
local h=(not D.q or ai(100)<=aY(D.q,u))and(not D.ch or ai(100)<=D.ch)and(not D.dn or u and u.d>=D.dn)and(not r or r=='dirty'and(c.traits and c.traits.record and ai(3)==1 or q.law and q.law.cs[1])
or r=='sound'and eE()and w.condOf(E.town().plots[eE()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and c.cash>=n)and D or D.no or{}if h~=D then n=rb(h,i)end
local F,f,g,B={},nil,i.lt and gq(i.lt),c.job
local function ab(y)if y then F[#F+1]=y end end
if h.act then
local l,aL=nM.act(h.act,h,i,n,u,x,g)if l==false then a.note(aL);return false end
if math.type(l)=='integer'then n=l else ab(l)end
end
if h.pay then a.pay('hero',cS(h.pay,i),n,'tie')end
if h.lose then n=L(n,c.cash);if n>0 then a.pay('hero',cS(h.lose,i),n,'tie')end end
if h.get then n=bR(cS(h.get,i),n)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and B then local C,aA=dH();B.plus=(B.plus or 0)-aA*h.cut//100 end
if h.deal and eE()then b.deal={c.town,h.deal[1],Y()+h.deal[2]*7}end
local j=h.burn and(eE()or yA())if j then local l7=E.town();l7.plots[j]=w.setCond(l7.plots[j],N(1,w.condOf(l7.plots[j])-3));w.touch(l7)end
j=h.case
if j then a.Law.open(c.town,j[1],j[2]*Q,j[3],j[4])end
j=h.hurt
if j then a.Body.hurt(j[1]=='any'and({'ribs','arm','head'})[ai(3)]or j[1],j[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=V(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=L(100,(o.susp or 0)+h.susp)end
j=h.kid and q.fam and q.fam.kids[i.k or 1]if j then j.bond=V((j.bond or 50)+h.kid,0,100)end
for C,p in ipairs(h.mate and c.pp or{})do if p.mate then p.love=V((p.love or 50)+h.mate,0,100)end end
if h.jail and c.jail then c.jail.left=N(2,c.jail.left*(100-h.jail)//100)end
if u and h.dirt then f=h.dirt+(h.dr and ai(h.dr)or 0);u.d=V(u.d+f,0,100)end
if u and h.rank then u.r=V(u.r+h.rank,1,4)end
if h.up and x and x.r<4 then x.r=x.r+1;i.m=bQ(x);be(x,i.m)end
if h.later then b.fn=Y()+h.later+ai(200)end
if h.wait then b.en=Y()+h.wait+ai(150)end
local y=h.xs and h.xs[ai(#h.xs)]or h.x
if y then table.insert(F,1,aO(y,i,n,f))end
ab(h.make and pt('e',i,h.make))
ab(h.met and pt('f',i,h.met))if h.pal then
b.en=Y()+300+ai(200)local p=eo(i,35)if p then ab(a.F(d(-8565),_.name(p)))end
end
y=h.hate and u and xA(u,h.hate)ab(n9 and y)ab(h.cl and g and i.lt=='f'and cP(g,h.cl))
return F[1]and table.concat(F,' ')or d(-3339)end
zOo[17]=function(f,i,A,gm)local b,ax,dw,v=lc(),gq(f),f=='e',Y()
if ax then ax.lt=nil end
local bg=dw and i.lt=='f'and V(E.age()-4+ai(9),17,60)or i.age
local j_=dw and A[2+ai(#A-2)]or({'doc','bar','sea','stage'})[ai(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-bg,r=gm or 1,b=v,hist={},used={}}b[f]=h
if dw then h.p,h.h,h.d,h.why,h.nx=j_,A[1],0,A[2],v+150+ai(120)
else h.k,b.fn=j_,v+170+ai(150);be(h,{'25s','25s'})end
local g=eo({f=i.f,n=i.n,s=i.s,age=bg},dw and 15 or A,f,j_)i.lt,i.c=f,g.town
cE(dw and{'25t','25t'}or{'25u','25u'},g)
return dw and d(-8569)or d(-8570)end
zOo[18]=function(aD,h,i,n,u,x,g)
local c,b=W(),lc()local v,gB=Y(),a.st.law and a.st.law.cs[1]if aD=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ai(12),i.s%16+1,V(E.age()-2+ai(6),18,50),nil
elseif aD=='peace'or aD=='kin'then return u and yK(aD=='kin',g)or nil
elseif aD=='ally'then
local bA=b.e
if bA.p=='law'and gB then gB.days,gB.fine=N(3,gB.days//2),gB.fine//2;return G(h.t1)end
if bA.p=='trade'and eE()then b.deal={c.town,130,v+84};return G(h.t2)end
if bA.p=='power'then bw(14);c.hasRec=true;return G(h.t3)end
return aO(h.t4,i,bR(cS('folk',i),(15*bA.r+ai(20))*Q))
elseif aD=='shoot'and u then
if ai(100)<=V(aY({30,3,3,6,3}),20,80)then
if g then cE({'260','260'},g)end
pU('shot')if ai(100)<=45 then a.Law.open(c.town,'murder',300*Q,90,14);return G(h.t1)end
return G(h.t2)end
if ai(100)<=35 then a.Body.kill('luck',h.t3);return d(-8577)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..xA(u,-60)elseif(aD=='jail4'or aD=='jail3')and u then
local s8=aD=='jail4'u.d,u.r,u.away=0,s8 and 1 or N(1,u.r-2),v+(s8 and 1344 or 1008)
if g then cE(s8 and{'262','262'}or{'263','263'},g);g.work=0 end
elseif aD=='quiet'and u then u.quiet=v+672
elseif aD=='heir'then b.eh={b.e.p,v+500+ai(900),b.e.s}
elseif aD=='me'then x.me,x.md=(x.me or 0)+n,v+540
elseif aD=='paid'then x.me,x.md=nil,nil
elseif aD=='year'then x.md=v+336
elseif aD=='back'or aD=='come'then
x.st,x.did,b.fn=nil,nil,v+120
if g then
g.rel=aD=='come'and 58 or 40
if aD=='come'then g.town,g.home=c.town,q9(E.town(),'home');S(g,x.k)end
end
elseif aD=='gone'then pV()elseif aD=='near'then eo(i,60)elseif aD=='loan'then
if x.me then return false,d(-8580)end
if g.rel<30 then return false,d(-8581)end
local k=bR(cS('pal',i),({40,120,350,900})[x.r]*Q)x.me,x.md=k,v+336
return k
elseif aD=='fav'then
if g.rel<40 then return false,d(-8582)end
if v-(x.fav or-999)<180 then return false,d(-8583)end
local tc,l,f=ak:get(46)[x.k],x.r,x.k
local fN=c.fame and c.fame[c.town]or 0
local aj=f=='doc'and c.health>=90 and 3 or f=='bar'and(not gB and 3 or gB.helped and 4)or f=='stage'and fN>=75 and 3
if aj then return false,G(tc[aj])end
x.fav=v
if f=='doc'then E.fx({health=8+l*5});if l>=3 then c.inj=nil end
elseif f=='bar'then gB.helped,gB.fine,gB.days=1,gB.fine*(9-l)//10,N(1,gB.days*(9-l)//10)elseif f=='sea'then return aO(tc[2],i,bR(cS('folk',i),12*l*l*(50+ai(100)*10//7)//100*Q))else bw(2+l*2)end
return G(tc[2])end
end
zOo[19]=function(i)local g=i.lt and gq(i.lt);return g and g.n==i.n and g.s==i.s and g or i end
end
do
local E,G,J,L,V,W,Y,_,a,aO,ai,ak,be,br,d,dc,eu,hj=Sim.coldEnv[5164]()
zOo[20]=function(y,i,n)
local gR=G(y)if gR:find('{',1,true)then
local j,o,A=(i.f and 12 or 0)+(i.n or 1),ak:get(75),i.m
A=type(A)=='number'and a.money(A)or G(A)or''gR=gR:gsub('{(%a)}',{n=i.n and _.name(i)or'',g=o[1][j],v=o[2][j],m=A,s=a.money(n or i.v or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return(gR:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
zOo[21]=function(u,i,M)if not u then return''end
local c,H,F=W(),dc(),{}local v,D,h=H.d,H.o,H.z
local n=u.gain==1 and(i.v or 0)or u.gain and(u.gain[1]+ai(u.gain[2])*100)*40 or 0
local o=u.cost and L(c.cash,u.cost>1 and u.cost*40 or i.v or 0)or u.part and L(c.cash,br(10,5,3000))or 0
if o>0 then a.pay('hero',u.part and'world'or{c.town,'folk'},o,'dream')end
if n>0 then a.pay(a.st.towns[c.town].folk<n and'world'or{c.town,'folk'},'hero',n,'dream')end
a.Self.apply(u,{as={satiety='food',gain='_',cost='_',part='_',q='_',cash='_',fund='_'},floor=8})F[1]=u.x and aO(u.x,i,n)o=u.fund and v and u.fund*40
if o then
if o<0 then o=-L(v.fund,-o);if o<0 then a.pay('world',{v.home,'folk'},-o,'dream')end end
v.fund=v.fund+o
if o~=0 then F[#F+1]=(o>0 and'+'or'-')..a.money(math.abs(o))..d(-9596)end
end
o=u.fame
if o then F[#F+1]=d(-9597)..(o>0 and'+'or'')..o..'.'end
o=u.q
if o and M==1 then
D.q=V(D.q+o,0,100)F[#F+1]=o>0 and d(-9598)or o<0 and d(-9599)or nil
elseif o and M==2 then
h.q=V(h.q+o,0,100)if o>0 then F[#F+1]=d(-9600)end
elseif o and v then v.q=V(v.q+o,0,100)end
if u.dust and v then v.pr,v.since=L(100,v.pr+u.dust),Y()end
D.pr,h.fin=u.pr or D.pr,u.fin or h.fin
if u.kin then
local ah=eu(i,c.town,u.rel,u.kin)if ah then F[#F+1]=a.F(d(-8565),ah)end
end
o=u.finish
if o then
local r=ak:get(42+D.k)local p=D.q+ai(17)-9
local x=p>=80 and 3 or p>=48 and 2 or 1
local cd,a9=({4,18,40})[x],J.natOf(E.town())
D.fin,D.turn=x,nil
for C,b in ipairs(a.st.towns)do
if J.natOf(b)==a9 then a.Self.fame(b.id,o==2 and cd//4 or b.id==c.town and cd or cd//2)end
end
D.inc,D.left=(({1,10,35})[x]+hj(r)//8*x)*40,({40,250,700})[x]E.fx({mood=({-8,15,35})[x]})if x>=2 then a.End.mark('opus',{r.t[1],r.t[2]})end
be(4-x,r.t)F[#F+1]=G(r.r[x])..(o==2 and d(-9601)or'')end
return table.concat(F,' ')end
zOo[22]=function(i)return G(i.g and ak:get(37).t[i.g]or ak:get(i.key).t)end
zOo[23]=function(i)return aO(i.g and ak:get(30+i.id)[i.g]or ak:get(i.key).x,i)end
end
do
local E,G,L,N,Q,W,_,a,aO,ai,al,br,d,dA,dP,dc,dm,et,iP,kG,nm,w,wz=Sim.coldEnv[5165]()
zOo[24]=function(y,i,K)local n=G(y):gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end)
if n:find('{',1,true)then
local ah=i.n and _.name(i)or''n=n:gsub('{([nvmstc])}',function(f)if f=='n'then return ah elseif f=='s'then return K or''elseif f=='c'then return w.name(E.town())elseif f=='v'then
local k=ah:match('^%S+')or''local h=k:match('^(.*)а$')
if not a.ru then return k elseif h then return h..((h:find('ж$')or h:find('ш$')or h:find('ч$')or h:find('щ$')or h:find('ц$'))and'ей'or'ой')end
h=k:match('^(.*)я$')if h then return h..'ей'end
h=k:match('^(.*)й$')or k:match('^(.*)ь$')return h and h..'ем'or k..'ом'elseif f=='t'then return G(dA('ea_'..(i.e or'net')).t)
elseif i.q then return G(dA('ask')[i.q])end
return tostring(i.m or'')end)n=n:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')end
return(n:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1'))end
zOo[25]=function()local o=a.st.civ;return o and o.of end
zOo[26]=function(D,i)local X=D.back and iP()return D.p and br(D.p)or(D.pv or D.put and not dc().lend)and i.v or D.pn and D.pn*Q or X and L(X.took,N(60*Q,W().cash//10*4))end
zOo[27]=function()return a.Law and a.Law.case(a.W.natOf(E.town()))end
zOo[28]=function(y)return(y>0 and'+'or'')..y end
zOo[29]=function(x,i,l)local q,c,H=a.st,W(),dc()local b=E.town()local o=x.g and(x.g[1]+ai(x.g[2]))*Q or(i.v or 0)*(x.gv or 0)//10+(x.gp and br(x.gp)or 0)
if o>0 then
local f=x.src or'folk'a.pay(f~='world'and b[f]>=o and{b.id,f}or'world','hero',o,'echo');l.m,l.s=l.m+o,a.money(o)end
local X=iP()o=L(c.cash,(x.burn or x.lose)and i.v or not x.put and al(x,i)or 0)if o>0 then
a.pay('hero',x.back and{X.c,'gov'}or x.burn and'world'or{b.id,x.to or'folk'},o,'echo');l.m,l.s=l.m-o,a.money(o)
if x.back then X.took,X.susp=X.took-o,N(0,X.susp-25)end
end
if x.heal then c.ill=nil end
local C,b0=a.Self.apply(x,{as={st='stats',mark='_',cash='_',case='_',raise='_',quit='_',food='_',stock='_',cond='_',trust='_'},why='ill'})for C,f in ipairs({'mood','health','energy'})do l[f]=(l[f]or 0)+(b0[f]or 0)end
if x.fame then l.fame=(l.fame or 0)+x.fame end
if x.raise and c.job then
local k=E.pay(q.towns[c.job.town],c.job.tier,c.job.plot)*x.raise//100
c.job.plus=(c.job.plus or 0)+k
l.t[#l.t+1]=(k>=0 and d(-10603)or d(-10604))..a.money(k>=0 and k or-k)..d(-1539)
end
if x.doc then H.doc,H.dd={i.n,i.s,i.f},q.day+336 end
if x.pal and#c.pp<_.MAX()then
if not i.n then local p=kG();i.n,i.s,i.f=p.n,p.s,p.f end
local ac,fV=0,0
for j=1,#b.plots do
local f,g=w.at(b,j)if f and w.isOpen(b,j)then if ac==0 and f.cap>0 and w.numOf(g)>0 then ac=j elseif fV==0 and f.jobs>0 then fV=j end end
end
c.pp[#c.pp+1]={f=i.f,n=i.n,s=i.s,age=18+ai(30),town=b.id,rel=x.pal,met=q.day,last=q.day,lent=0,home=ac,work=fV}l.t[#l.t+1]=_.name(i)..d(-10605)end
local ay=wz()if x.case then a.Law.open(b.id,x.case[1],x.case[2]*Q,x.case[3],14);l.t[#l.t+1]=d(-10606)end
if ay and x.cut then ay.days,ay.fine=N(3,ay.days*x.cut//100),ay.fine*x.cut//100 end
if x.clear then c.traits.record=nil end
if x.votes and q.civ and q.civ.camp then q.civ.camp.pts=q.civ.camp.pts+x.votes end
if x.susp and X then X.susp=L(100,X.susp+x.susp)end
if x.hard and not a.Body.has('hard')then a.Body.give('hard')end
if x.ec then H.due[#H.due+1]={k=x.ec2 and ai(2)==1 and x.ec2 or x.ec,d=q.day+x.ey*336+ai(650),n=i.n,s=i.s,f=i.f}end
if x.quit and c.job then E.lose(type(x.quit)=='table'and x.quit or{'2bl','2bl'})end
if x.pens then c.pens=N(c.pens or 0,x.pens*Q);l.t[#l.t+1]=d(-10608)..a.money(c.pens)end
if x.write or x.rew then
H.w={k=x.write or H.w0 and H.w0.k or'pure',y=a.year()+20}if x.write then l.t[#l.t+1]=G(dA('le_write').w)end
end
if x.put then
local kQ=not H.lend
if kQ then
a.pay('hero',{b.id,'biz'},i.v,'echo');l.m=l.m-i.v
H.lend={v=i.v,d=q.day+185+ai(280),e=i.k:sub(4)}end
l.t[#l.t+1]=G(dA('put')[kQ and 1 or 2])end
if x.mark then a.Press.note('life',{x.mark[1],x.mark[2]},0,l.s or'')end
if x.heist then H.he={k=x.heist,won=0,al=0,keep=100}end
local g4=H.he
if g4 then
if x.won then g4.won=g4.won+1 end
if x.al then g4.al=g4.al+1 end
if x.keep then g4.keep=x.keep end
if x.loot then
local k=({7000,11000,17000,32000})[g4.k]*Q*(40+20*g4.won)//100*g4.keep//100*x.loot//100
a.pay('world','hero',k,'loot');l.m,l.s=l.m+k,a.money(k)H.he=nil
end
if x.case then H.he=nil end
end
end
zOo[30]=function(x)local g4=dc().he;if x=='?'then return g4 and(g4.al>0 and'he_run'or'he_split')end;if x=='#'then return g4 and'he_'..({'train','casino','museum','mint'})[g4.k]..'1'end;return x end
zOo[31]=function(D,i)local c,ae,x=W(),{D},D
while x.try or x.luck or x.iff do
local f,aa=x.iff
if x.try then aa=a.Body.try(x.try[1],x.try[2])elseif x.luck then aa=ai(100)<=x.luck+E.q(6)*4
elseif f=='case'then aa=wz()elseif f=='rec'then aa=c.traits and c.traits.record
elseif f=='camp'then aa=a.st.civ and a.st.civ.camp
else aa=c.job end
x=aa and x.ok or x.no
ae[#ae+1]=x
end
local l={m=0,t={}}local ep
for C,p in ipairs(ae)do dP(p,i,l);ep=p.nx and et(p.nx)or ep end
if ep then local e=i.n and{n=i.n,s=i.s,f=i.f}or kG();e.k=ep;a.st.scenes[#a.st.scenes+1]={id='echo',a=e}end
local F,oN={},{}for C,p in ipairs(ae)do
for C,h in ipairs{p.x or'',p.y or''}do
if h~=''then F[#F+1]=aO(h,i,l.s);if G(h):find('{s}',1,true)then l.m=0 end end
end
end
for C,n in ipairs(l.t)do F[#F+1]=n end
if l.m~=0 then oN[1]=(l.m>0 and'+'or'-')..a.money(l.m>0 and l.m or-l.m)end
for f,k in('mood настроение health здоровье energy бодрость fame известность'):gmatch('(%a+) (%S+)')do
if l[f]and l[f]~=0 then oN[#oN+1]=(a.ru and k or f)..' '..nm(l[f])end
end
if oN[1]then F[#F+1]='('..table.concat(oN,', ')..')'end
local v=dA(i.k)a.news(i.n and{'{1}.','{1}.'}or{'{1}: {2}.','{1}: {2}.'},0,{v.t[1],v.t[2]},{(D[1][1]:gsub('[{<$].*','…')),(D[1][2]:gsub('[{<$].*','…'))})
return F[1]and table.concat(F,'\n')or d(-3339)end
zOo[32]=function(C,f)local p=f=='o'and a.st.scenes
local v=p and p[1]and dA(p[1].a.k or'')
if not v then return end
local F={}for j=1,#v.o do
F[j]={function(h)return aO(dA(h.k).o[j][1],h)end,function(h)return dm(dA(h.k).o[j],h)end,can=function(h)local k=al(dA(h.k).o[j],h)if k and W().cash<k then return a.F(d(-256),a.money(k))end
end}end
return F
end
end
do
local a7=Sim.coldEnv[5174]()
zOo[33]=function(c,eX)local u=a7.spec(c)return u and u[2]==eX and 8 or 0
end
end
do
local Ar,G,O,U,a,bz,d,hu,nX,sS=Sim.coldEnv[5175]()
zOo[34]=function(kq)if kq then for C,g in ipairs(a.st.hero.pp)do if g.uid==kq then return g end end end
end
zOo[35]=function(c,i,k)c.chapters=c.chapters or{}c.chapters[i.id]={day=a.st.day,result=k,town=i.town}c.arc=nil
c.nextArc=a.st.day+336+a.hash(a.st.seed,a.st.day,i.id)%337
end
zOo[36]=function(i,ii)local u=O.list:get(i.id)local q7=ii==2
return{s={q7 and 5 or u[4],q7 and 11 or 7},sk=q7 and'talk'or u[2],g=u[3],p=bz(i.uid),
dom=q7 and'social'or'work',d=5+i.stage*3-i.score*4+(i.route==ii and-3 or 0)}end
zOo[37]=function(i,u,k)local c,b=a.st.hero,a.st.towns[i.town]local f,lz=u[1],({1,0,-1})[k]a.Rep.add(u[3],lz*8,true);a.Self.fame(b.id,lz*5)a.Mind.change(c,-lz*10)
if i.plot then
local g=b.plots[i.plot]b.plots[i.plot]=G.setCond(g,a.clamp(G.condOf(g)+lz*2,1,10));G.touch(b)end
if f=='kids'or f=='family'then
for C,fa in ipairs(a.st.fam.kids)do
if not fa.away then
fa.bond=a.clamp(fa.bond+lz*10,0,100)if k==1 and f=='kids'then fa.lv=math.min(60,(fa.lv or 5)+3)end
end
end
elseif f=='enemy'then
local g=bz(i.uid)if g then
a.Memory.remember(g,k==1 and'kept'or k==2 and'refuse'or'wronged')g.rel=a.clamp(g.rel+lz*20,0,100)if k==1 then a.Memory.feel(g).rs=0 end
end
elseif f=='pupil'and k==1 then
local g=a.Memory.meet(b,18)if g then a.Memory.remember(g,'taught');g.rel=60 end
U.cnt('taught')elseif f=='fever'and k==3 then a.Hero.fx({health=-math.min(6,math.max(0,c.health-1))})elseif f=='charge'then a.Rep.add('workers',lz*6,true)elseif f=='graft'and k==1 then a.pay({b.id,'biz'},{b.id,'gov'},math.min(500,math.max(0,b.biz)),'town')
elseif k==1 and(f=='bank'or f=='estate'or f=='firm')then
local fS=f=='estate'and'folk'or'biz'local K=math.max(0,math.min(b[fS],a.px(350)))a.pay({b.id,fS},'hero',K,'bonus')return' +'..a.money(K)end
return''end
zOo[38]=function(bc,ii)local c=a.st.hero
local i=c.arc
if not i or bc.id~=i.id or bc.stage~=i.stage then return d(-11318)end
if ii==3 or not Ar(i)then hu(c,i,4);return d(-11319)end
local u=O.list:get(i.id)
local o=nX(bc,ii)local l,aY,a4=U.roll(o,'chapter'..i.id..'_'..i.stage..'_'..ii)U.learn(o.sk,2)i.score=i.score+(l>=0 and 1 or-1)i.route=ii
if l<=0 then a.Mind.change(c,l==0 and 3 or 6)end
local dL=U.say(l,aY,a4)if i.stage<3 then
i.stage,i.due=i.stage+1,a.st.day+(ii==1 and 14 or 21)
return dL..'\n'..a.F(d(-11320),i.due-a.st.day)end
local k=i.score>=3 and 1 or i.score>=1 and 2 or 3
local be=a.T(u[11+k])..sS(i,u,k)hu(c,i,k)a.Press.note('life',{'{1}. {2}','{1}. {2}'},0,u[5],u[11+k])
return be..'\n'..dL
end
zOo[39]=function(i)return a.T(O.list:get(i.id)[5])..' · '..i.stage..'/3'end
zOo[40]=function(i)local au=a.T(O.list:get(i.id)[4+i.stage*2])if i.stage>1 then au=au..' '..(i.score>0 and d(-11322)or i.score<0 and d(-11323)or d(-11324))end
return au
end
end
do
local a,mx=Sim.coldEnv[5179]()
zOo[41]=function(q,I,ts,eJ)local R=q[I]or{}q[I]=R
if#R>=eJ then table.remove(R,1)end
R[#R+1]=ts
end
zOo[42]=function(c,f,k)mx(c,'acts',{day=a.st.day,town=c.town,k=f,n=k},12)end
end
do
local O,V,a,aH=Sim.coldEnv[5181]()
zOo[43]=function(g)if not g.rs then g.rs={tr=(g.rel or 10)//2,rp=20,fe=0,gr=0,rs=0}end
return g.rs
end
zOo[44]=function(g,M,r)local u=aH[M]g.mem=g.mem or{}local A={k=M,d=a.st.day,w=r or(u and u[2])or 50}
if#g.mem>=5 then
local dT=1
for j,h in ipairs(g.mem)do if h.w<g.mem[dT].w then dT=j end end
table.remove(g.mem,dT)end
g.mem[#g.mem+1]=A
local x=O.feel(g)for f,k in pairs(u and u[3]or{})do x[f]=V((x[f]or 0)+k,0,100)end
return A
end
end
do
local DR,Dx,E,EY,a,a0,aR,bd,d,jQ,zZz=Sim.coldEnv[5184]()
zOo[45]=function(i)if not zZz.hn0 then zZz.hn0={};for j=1,jQ.LIST.n do zZz.hn0[jQ.LIST:get(j)[1]]=j end end
local j=i and zZz.hn0[i.k]return j and jQ.LIST:get(j)end
zOo[46]=function(h,aa,bz)if not h then return''end
local c,b=a.st.hero,E.town()local eo=aa and h.mark or h.bmark or h.mark
if eo then aR.mark(eo)end
local eX=aa and h.sec and not h.secw and h.sec
if not aa and h.sec and not h.bsec then eX=nil end
if eX and a.Secret then a.Secret.add(eX,b.id)end
local l=aa and h.rep or not aa and h.brep
if l then for j=1,#l,2 do a.Rep.add(l[j],l[j+1])end end
if aa and h.cnt then bd.cnt(h.cnt)end
local aw,js=aa and h.who or not aa and h.bwho,aa and h.mem or not aa and h.bmem
if aw and js and a.Memory then
local g=bz or a.Memory.meet(b,aw=='child'and 7+a.rnd(8)or 18+a.rnd(35))
if g then
a.Memory.remember(g,js)if h.move then for z,p in ipairs(a.st.towns)do if z~=b.id and a.W.natOf(p)==a.W.natOf(b)then g.town,g.work,g.home=z,0,0;break end end end
if aa and h.prom and a.Secret then a.Secret.promise(g,h.prom[1],h.prom[2],h.prom[3])end
if(aa and h.sec and h.secw or not aa and h.bsec)and a.Secret then a.Secret.add(aa and h.sec or h.bsec,b.id,g)end
if not(js=='betray'or js=='wronged'or js=='witness')then g.rel=a.clamp(g.rel+20,0,100)end
return'\n'..a.F(d(-11751),a.People.name(g),g.f and'а'or'')end
end
return''end
zOo[47]=function(i)local u=a0(i)if not u then return end
local F={}for j,D in ipairs(u[6])do
local o,h=D[2]~=0 and D[2]or nil,D[7]or{}local aj
if h.prom and#(a.st.hero.prom or{})>=6 then aj=d(-11752)end
if h.job and DR()~=h.job then aj=d(-11753)end
F[j]={function()local P=a.T(D[1])return o and P..' · '..bd.word((bd.odds(o)))or P
end,function(Hb)local cD,k,a4=1,nil,nil
if o then cD,k,a4=bd.roll(o,'rpg'..i.k..j)end
local aa=cD>=0
local an,au=aa and D[3]or D[5]or D[3],aa and D[4]or D[6]or D[4]
local x={}for f,y in pairs(an or{})do x[f]=y end
if cD==2 then x.fame=(x.fame or 0)+3;x.mood=(x.mood or 0)+5
elseif cD==0 then x.health=(x.health or 0)-4;x.energy=(x.energy or 0)-8
elseif cD==-2 then x.health=(x.health or 0)-6 end
local bz
if aa and h.prom then
if#(a.st.hero.prom or{})>=6 then return d(-11754)end
bz=a.Memory.meet(E.town(),18+a.rnd(35))if not bz then return d(-11755)end
end
local E9=aR.apply(x,{why='ill'})local n=a.T(au)..Dx(h,aa,bz)local r=aR.words(E9)
if r~=''then n=n..'\n'..r end
if o then n=n..'\n'..bd.say(cD,k,a4)end
a.news({'{1}.','{1}.'},a.st.hero.town,u[4])return n
end,can=aj and function()return aj end or nil}end
return F
end
zOo[48]=function(i)local u=a0(i);return u and a.T(u[4])or''end
zOo[49]=function(i)local u=a0(i);return u and a.T(u[5])or''end
zOo[50]=function(C,f)if f~='o'then return end
local p=a.st.scenes
return EY(p and p[1]and p[1].a)end
end
do
local a,l1=Sim.coldEnv[5186]()
zOo[51]=function(g)return g and{uid=a.Memory.id(g),f=g.f and true or false,n=g.n or 1,s=g.s or 1}end
zOo[52]=function(f,aN,G7,Fg)local c=a.st.hero
c.sec=c.sec or{}if#c.sec>=8 then table.remove(c.sec,1)end
table.insert(c.sec,{k=f,d=a.st.day,t=aN,w=l1(G7),pub=Fg or nil})
end
end
do
local Aj,Gd,O,U,a,aP,bz,d,d9,dn,fa,fb,gE,nX,sI,ui=Sim.coldEnv[5190]()
zOo[53]=function(i)if i.uid then return a.Secret.find(i)end
end
zOo[54]=function(i)local f=i.kid and a.st.fam and a.st.fam.kids[i.kid]
if f and f.b==i.born then return f end
end
zOo[55]=function(z)if O.category(z)==7 then return a.px(500+(z%4)*150)end
return 0
end
zOo[56]=function(i,u)local t=O.category(i.id)local eX,f=u[1],fa(i)return{s={Gd[eX],t==2 and 10 or 6},sk=eX,p=bz(i)or(f and{rel=f.bond}),history=u[2]=='dirty'and'crook'or sI[t],g=a.Rep.NAME[u[2]]and u[2]or nil,
dom=eX=='med'and'med'or t==2 and'work'or t==5 and'danger'or'social',d=(t==7 and 12 or t==5 and 8 or 0)-a.Pulse.edge(t),body=(eX=='build'or eX=='eng'or eX=='fight')and'arms'or nil}end
zOo[57]=function(i)local c=a.st.hero
if c.cash<fb(i.id)then return d(-12686)end
if c.town~=i.town or not gE(i.id,c,i)then return d(-11883)end
if c.energy<6 then return d(-12687)end
end
zOo[58]=function(i,k)local g,f=bz(i),fa(i)if g then g.rel=a.clamp(g.rel+k,0,100)
elseif f then f.bond=a.clamp(f.bond+k,0,100)end
end
zOo[59]=function(i,I,sK)local c=a.st.hero
local an={}local dV=sK and 2 or 1
local aU
if a.Rep.NAME[I]then
local ax=a.Rep.get(I)a.Rep.add(I,3*dV,true)aU={a.Rep.NAME[I],' +'..(a.Rep.get(I)-ax)}
elseif I=='earn'then an.cash=a.px((O.category(i.id)==7 and 650 or 60)*dV);an.from='biz'elseif I=='dirty'then
an.cash=a.px(200);an.mark='crook'a.Secret.add('deal',i.town)a.Rep.add('crime',3,true)aU=d(-12688)elseif I=='risk'then a.Rep.add('police',-8,true);an.stress=6;aU={a.Rep.NAME.police,' -8'}
elseif I=='shame'then an.fame=-6
elseif I=='debt'then an.cash=-a.px(120);an.stress=3
elseif I=='meal'then an.stock=2*dV
elseif I=='skill'then an.skill=dV
elseif I=='repair'then an.cond=1;an.clean=5
elseif I=='joy'then an.mood=6*dV
elseif I=='health'then an.health=3*dV
elseif I=='rest'then an.stress=-4*dV;an.energy=5
elseif I=='clean'then an.clean=12*dV
elseif I=='rec'then an.rec=true
elseif I=='fame'then an.fame=2*dV
elseif I=='bond'then ui(i,5*dV);an.mood=4;aU={{'36H','36H'},' +'..5*dV}
else error('incident effect '..I)end
if sK and I=='repair'and(not c.home or c.home.town~=i.town)then an.cond=nil end
local a4=a.Self.apply(an,{unit=1,town=a.st.towns[i.town]})if aU then a4[#a4+1]=aU end
if sK then return a4 end
if#a4==0 then return d(-12690)end
return a.Self.words(a4)end
zOo[60]=function(i)local aj=Aj(i)if aj then return aj end
local u,c=O.deck:get(i.id),a.st.hero
local y=dn(c)local k=fb(i.id)local fd=nX(i,u)if k>0 then a.pay('hero',{i.town,'biz'},k,'scene')end
local l,aY,a4=U.roll(fd,'incident'..i.id)
aP.fx({energy=-6})local fE
if l<0 then
fE=a.Self.words(a.Self.apply({stress=l==-2 and 5 or 2}))if u[2]=='dirty'then
a.Rep.add('police',-5,true);a.Self.mark('crook')fE=fE..d(-12691)end
else
fE=d9(i,u[2])if u[2]~='bond'then ui(i,2)end
local g=bz(i)local eI=g and a.Memory.last(g)if g and i.uid and(not eI or eI.k~='assisted')then a.Memory.remember(g,'assisted')end
if l==0 then a.Mind.change(c,3);fE=fE..d(-12692)elseif l==2 then U.learn(u[1],2,'teacher')end
if u[5]then
y.wait[#y.wait+1]={id=i.id,town=i.town,uid=i.uid,kid=i.kid,born=i.born,due=a.st.day+7*u[5]}fE=fE..'\n'..a.F(d(-12693),u[5])end
end
return a.T(u[4])..' · '..fE..'\n'..U.say(l,aY,a4)
end
zOo[61]=function(i)local t=O.category(i.id)if t==3 or t==4 then
ui(i,2)return a.Self.words(a.Self.apply({mood=2}))elseif t==5 then
a.Rep.add('crime',-3,true);a.Self.mark('honest')
return d9(i,'police')elseif t==6 then return d9(i,'press')elseif t==7 then U.learn('money',1);return d9(i,'rest')elseif t==8 then a.Self.mark('modest');return d9(i,'meal')elseif t==2 then a.Mind.change(a.st.hero,-2);return d(-12702)end
return a.Self.words(a.Self.apply({mood=2,trust=1}))end
zOo[62]=function(i)local u=O.deck:get(i.id)local f=fa(i)return(f and a.Family.kidName(f)..' · 'or'')..a.T(u[3])..'\n'..a.T(U.SK[U.SKBY[u[1]]][2])..' · '..U.word(U.odds(nX(i,u)))
end
zOo[63]=function(i)local cQ=fb(i.id)return a.T(O.deck:get(i.id)[4])..d(-12703)..(cQ>0 and' · '..a.money(cQ)or'')end
zOo[64]=function(i)if i.town~=a.st.hero.town or not gE(i.id,a.st.hero,i)then return d(-12704)end
end
end
do
local a=Sim.coldEnv[5191]()
zOo[65]=function(j)local b=a.Self.trail
local c=a.st.hero
return a.clamp(j==1 and b('honest')or j==2 and b('diligent')+math.min(3,c.skill//20)-b('modest')or j==3 and b('kind')+b('generous')
or j==4 and b('brave')-b('careful')or j==5 and b('diligent')+b('careful')or b('vain')+b('loyal'),-6,6)end
end
do
local _,a,ah,b2,d,s,yn=Sim.coldEnv[5183]()
zOo[66]=function()local g=_.get()local e={{'h',d(-11557)}}
for j=1,8,2 do
local t={'g'}for B=j,j+1 do
t[#t+1]={ah(B),function()g.mode=B;s.page=1 end,g.mode==B}end
e[#e+1]=t
end
e[#e+1]={'g',{ah(9),function()g.mode=9 end,g.mode==9},{d(-11600),s.link('leisure')}}e[#e+1]={'note',a.T(yn[g.mode][2])}
if g.mode==8 then
for j=1,7 do
e[#e+1]={'b',a.T(b2[j]),function()local y=g.days[j]or 1;g.days[j]=y==7 and 9 or y==9 and 1 or y+1 end,ah(g.days[j]or 1)}end
end
e[#e+1]={'b',d(-1022),function()a.save();s.back()end}return e
end
end
do
local E1,O,_,a,d,s,uA=Sim.coldEnv[5185]()
zOo[67]=function(c)return c.pupil and a.Secret.find({uid=c.pupil})
end
zOo[68]=function(e,c)local tM=c.mentor and a.Secret.find({uid=c.mentor})
if tM then e[#e+1]={'b',_.name(tM),function()s.go('person',tM)end,d(-335)}end
local p=uA(c)if p then
e[#e+1]={'b',_.name(p),function()s.go('person',p)end,d(-4283)..' · '..p.course.n..'/5'}e[#e+1]={'b',d(-11799),function()
s.ask(d(-11800),_.name(p),d(-11801),function()if uA(c)==p then p.course=nil;c.pupil=nil;a.Memory.remember(p,'refuse')end
end)end}end
for C,g in ipairs(c.pp)do
if g.grad then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,
g.grad.result and a.T(E1[g.grad.result])or d(-11802)}end
end
end
zOo[69]=function()local e={{'h',d(-11165)},{'t',d(-11803)}}O.rows(e,a.st.hero)return e
end
end
do
local E,G,aB,ag,c9,d,s=Sim.coldEnv[5152]()
zOo[70]=function(aU,ah,cw)return{'b',aU,function()s.go(ah,cw)end}end
zOo[71]=function()local k=0
for C in pairs(aB.temper().have)do k=k+1 end
local e={{'h',d(-4480)},{'s',E.name()},c9(ag(d(-4481),k),'temper'),c9(d(-457),'body'),c9(d(-4482),'care'),c9(d(-4398),'crafts'),c9(d(-4390),'habits')}
for C,u in ipairs(s.selfMore)do if not u[3]or u[3]()then e[#e+1]=c9(G(u[1]),u[2])end end
return e
end
end
do
local bn,gx,iC,ip,kz,w=Sim.coldEnv[5124]()
zOo[72]=function(b,M)
for j=1,#b.plots do
local g=b.plots[j]if g&63==M and ip(g)==kz and iC(g)>=2 and w.ownerOf(g)~=2 then
b.plots[j]=bn(M,gx,0,w.ownerOf(g),iC(g)+1)w.touch(b)return j
end
end
end
end
Sim.ov=zOo error('',0)
