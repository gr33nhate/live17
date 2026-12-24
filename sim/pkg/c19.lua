local zOo={}
do
local E,Fu,G,L,N,Q,V,W,_,a,aA,ag,aq,d,dJ,dl,gp,i5,jW,w,w7,xa=Sim.coldEnv[4898]()
zOo[1]=function()local b,c=E.town(),W()
local p=Fu(b)if not p then return{{'h',d(-5422)},{'t',d(-5423)}}end
local B,Y=p.j,a.st.day
local e={{'h',_.name(p)}}w7(e,p,d(-5424),p.honest and d(-5425)or d(-5426),xa(b.id))
e[#e+1]={'t',B.r>=25 and d(-5427)or B.r<=-25 and d(-5428)
or d(-5429)}e[#e+1]={'s',(B.hush or 0)>Y and d(-5430)or(B.paid or 0)>Y and d(-5431)or B.r>=25 and d(-5432)
or B.r<=-25 and d(-5433)or d(-5434)}if B.last and Y-B.last[1]<7 then e[#e+1]={'s',d(-5435)..ag(G(i5:get(B.last[3]and'pro'or'con')[B.last[2]]),E.name())}end
local al=(25+(w.pop(b)>=3000 and 60 or 40))*Q
local function aD(aU,aG,a3,eY,df)e[#e+1]={'b',aU,function()if B.day==Y then return a.note(d(-5436))end
if not gp(aG)then return end
B.day=Y
dl().j[b.id]=B
a.note(a3())end,eY,df}end
aD(d(-5437),60,function()B.r=L(100,B.r+5+a.rnd(5));return d(-5438)end)
aD(d(-5439),90,function()B.int=Y;return d(-5440)..jW(b,B,B.r>-25)end,nil,Y-(B.int or-99)<28 and d(-5441)or nil)aD(d(-5442),60,function()
if p.honest then B.r=N(-100,B.r-35);return d(-5443)..jW(b,B,false)end
aA('hero',{b.id,'folk'},al,'bribe')B.paid,B.r=Y+120,N(B.r,20)return d(-5444)
end,aq(al),c.cash<al and d(-226)or nil)aD(d(-5445),60,function()if dJ(V(20+(p.tm==4 and 30 or 0)+E.q(1)*6,5,85))then B.hush,B.r=Y+180,L(B.r,-20);return d(-5446)end
B.r=N(-100,B.r-40)return d(-5447)..jW(b,B,false)end)return e
end
end
do
local E,G,L,W,bi,cp,d,dO,dn,lT,mm,s,w,yH=Sim.coldEnv[4901]()
zOo[2]=function()local c=W()local B=c.jail
if not B then return{{'h',d(-7203)},{'b',d(-7225),function()s.home('place')end}}end
local kF,lb=mm:get('acts'),dn().terms
return{{'h',d(-7226)..w.name(E.town())},{'s',bi(B)..(lb>1 and d(-7227)..lb or'')},
{'bar',d(-457),c.health},{'bar',d(-7228),100-c.mood},{'bar',d(-7229),B.resp},{'bar',d(-7230),B.guard},{'img',28+#kF*46,function(C,h,m,r)s.bold(h,m+2,d(-7231),19)
for j,i in ipairs(kF)do
local bf,bv=m+28+(j-1)*46,B.act==j
s.round(h,bf,r,42)if bv then s.round(h+3,bf+3,r-6,36,6);s.fill(h+10,bf+9,8,8)end
s.bold(h+(bv and 26 or 12),bf+2,G(i[1])..(j==6 and B.dig>0 and' · '..B.dig..'%'or''),18)s.text(h+12,bf+22,cp(G(i[2])),15)
s.hit(h,bf,r,42,function()B.act=j end)end
end},{'g',{d(-7232),function()lT(28)end},{(B.kind or B.left>=dO)and d(-7233)or d(-7234),function()lT(L(dO,B.kind and dO or B.left))end},B.dig>=100 and{d(-7235),s.link('breakout')}or{d(-7236),yH},{d(-7237),s.link('plea')}}}
end
end
do
local d7,iv,pB,pl,sy=Sim.coldEnv[4889]()
zOo[3]=function(b,f,ca,r)return pB(d7(ca,f,r and pl:get(r)[2])+(f.cap>0 and sy(((iv:get(f.id)or iv:get('hut'))[1]).up)or 0),b)end
zOo[4]=function(f)return(iv:get(f.id)or iv:get('hut'))[1]end
end
do
local BS,G,V,a,aI,aN,aP,af,bW,d,f2,rs,s,tU,up,vM,w,zZz=Sim.coldEnv[4917]()
zOo[5]=function(f)return f.cap>0 or f.id=='farm'or f.id=='fishery'or f.id=='sawmill'end
zOo[6]=function()if not zZz.S0.home then return af.list[af.by[zZz.S0.kinds[zZz.S0.n]]]end
return af.list[af.by[zZz.S0.p==4 and'offices'or zZz.S0.p==1 and(zZz.S0.w==1 and'hut'or'house')or zZz.S0.fl<=3 and'rows'or'tenement']]
end
zOo[7]=function()return math.min(vM[zZz.S0.w],zZz.S0.p==1 and 2 or 5)end
zOo[8]=function(f)if not(zZz.S0.home and zZz.S0.fl)then return aP.plan(f)end
local aI,l=aP.plan(f),{}for x=1,zZz.S0.fl do
local p=''for o=1,zZz.S0.rm do
local h=zZz.S0.p==1 and(aI[x]and aI[x]:sub(o,o)or'')or zZz.S0.p==4 and'f'or zZz.S0.p==3 and x==1 and(o%2==1 and's'or'p')or'r'
p=p..(h~=''and h or'e')end
l[x]=p
end
return l
end
zOo[9]=function(b,f)return aP.cost(b,f,up(f),zZz.S0.w)end
zOo[10]=function(b)return not(zZz.S0.at and w.ownerOf(b.plots[zZz.S0.at])==2)end
zOo[11]=function(i)
local b=aN(i)if not b then return{{'h',d(-11085)}}end
if zZz.S0.a~=i then
zZz.S0={a=i,who=i.who or'hero',at=i.at,biz=i.biz,kinds=i.kinds or{},home=i.home,n=1,c=3,p=1,fl=1,rm=2}local f=bW()zZz.S0.w=(zZz.S0.home or not rs(f))and 2 or 1
end
local e={{},{'s',w.name(b)..d(-11086)}}
if zZz.S0.home then
e[#e+1]={'t',d(-11087)}for k,aC in ipairs(BS)do e[#e+1]={'b',(zZz.S0.p==k and'[x]  'or'[  ]  ')..G(aC),function()zZz.S0.p=k;if k>1 and zZz.S0.rm<3 then zZz.S0.fl,zZz.S0.rm=2,4 end
end}end
elseif#zZz.S0.kinds>1 then
local aJ={'g'}for k,z in ipairs(zZz.S0.kinds)do aJ[#aJ+1]={G(af.list[af.by[z]].name),function()zZz.S0.n=k end,zZz.S0.n==k}end
e[#e+1]=aJ
end
local f=bW()if not f.open then
e[#e+1]={'t',d(-9050)}local aJ,cY={'g'},a.year()for r=1,aP.walls().n do
local h=aP.walls():get(r)if cY>=h[4]and(r~=1 or rs(f))then aJ[#aJ+1]={G(h[1])..(zZz.S0.home and a.F(d(-11088),vM[r])or''),function()zZz.S0.w=r end,zZz.S0.w==r}end
end
e[#e+1]=aJ
if not rs(f)then e[#e+1]={'s',d(-11089)}end
end
if zZz.S0.w==1 and not rs(f)then zZz.S0.w=2 end
f=bW()local mb=aP.walls():get(zZz.S0.w)if zZz.S0.home then
local av=f2()zZz.S0.fl,zZz.S0.rm=V(zZz.S0.fl,1,av),V(zZz.S0.rm,1,5)
f=bW()if av>1 then e[#e+1]={'slide',d(-11090),zZz.S0.fl,av,function(y)zZz.S0.fl=y end}else e[#e+1]={'r',d(-11090),'1'}end
e[#e+1]={'slide',d(-11091),zZz.S0.rm,5,function(y)zZz.S0.rm=y end}e[#e+1]={'s',d(-11092)}
else
local k=0
for C,l in ipairs(up(f))do k=k+#l end
e[#e+1]={'s',a.F(d(-11093),k)}end
e[1]={'h',a.F(d(-11094),G(f.name))..(f.open and''or', '..a.lower(G(mb[1])))}
local K=aI(b,f)e[#e+1]={'r',d(-6704),a.money(K)}if zZz.S0.who=='hero'and tU(b)then e[#e+1]={'r',d(-11095),a.money(w.land(b))}end
if not f.open then e[#e+1]={'s',a.F(d(-11096),a.lower(G(mb[1])),mb[2])}end
e[#e+1]={'b',d(-11097),function()s.go('tender',i)end}return e
end
end
do
local AT,Em,d,dG=Sim.coldEnv[4874]()
zOo[12]=function(k)return k>=60 and d(-448)or k>=25 and d(-449)or k>=8 and d(-450)
or k>-8 and d(-451)or k>-25 and d(-452)or k>-60 and d(-453)or d(-454)end
zOo[54]=function(f,k)
Em(f,k)local v=AT[f]k=k or 1
if v and k>0 then for j=1,#v,2 do dG.add(v[j],v[j+1]*k)end end
end
end
do
local Ba,E,a,aR,bd,d,s,y1=Sim.coldEnv[4928]()
zOo[13]=function()local e={{'h',d(-11070)},{'t',d(-11774)}}for C,t in ipairs(a.Rep.G)do
e[#e+1]={'r',a.T(a.Rep.NAME[t]),a.Rep.word(a.Rep.get(t))}e[#e+1]={'s',a.T(a.Rep.GIVES[t])}end
return e
end
zOo[28]=function()local c=a.st.hero
local e={{'h',d(-11756)},{'s',d(-11757)}}a.Mind.rows(e,c)e[#e+1]={'g',{d(-11758),s.link('biography')},{d(-11759),s.link('schoolmates')}}
e[#e+1]={'b',d(-11551),s.link('leisure')}for j=1,6 do e[#e+1]={'bar',a.T(E.STATS[j][1]),y1(bd.q(j)),bd.q(j)+4}end
e[#e+1]={'s',d(-11760)}for j=7,13 do e[#e+1]={'bar',a.T(bd.SEC[j-6]),y1(bd.q(j)),bd.q(j)+4}end
e[#e+1]={'s',d(-11761)}local dj
for C,P in ipairs(Ba)do
local y=aR.trail(P[1])if math.abs(y)>=2 then
dj=true
local ah=y>0 and d(P[2],P[3])or d(P[4],P[5])e[#e+1]={'r',ah,math.abs(y)>=6 and d(-11762)or d(-11763)}
end
end
if not dj then e[#e+1]={'t',d(-11764)}end
e[#e+1]={'b',d(-11765),s.link('perks')}e[#e+1]={'b',d(-11766),s.link('skills')}
e[#e+1]={'b',d(-11767),s.link('rep')}e[#e+1]={'b',d(-11067),s.link('deeds')}return e
end
end
do
local G,N,V,a,aH,bU,d,gZ,gf,kh,na,w,zZz=Sim.coldEnv[4912]()
zOo[14]=function(i)local q=a.st
if not(i and i.t and q.towns[i.t])then return gf()end
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or w.condOf(g)==0 or bU.razing(b,j)then return gf()end
local a2,aw=w.condOf(g),kh(b,f,g)local I=b.id*1000+j
if zZz.bD0.key~=I then zZz.bD0={key=I,v=10,f=3}end
zZz.bD0.v=V(zZz.bD0.v,math.min(a2+1,10),10)local e={{'h',a.F(d(-10979),G(f.name))}}e[#e+1]={'bar',d(-971),a2*10,a2}
if a2<9 then e[#e+1]={'slide',d(-10980),zZz.bD0.v-a2,10-a2,function(y)zZz.bD0.v=a2+y end,zZz.bD0.v..'/10',tostring(a2+1),'10'}end
e[#e+1]={'s',d(-10981)}
local l=b.rp and b.rp[j]if l then e[#e+1]={'note',a.F(d(-10982),l[1],bU.crewName(gZ(b)[l[3]]or gZ(b)[2]))}end
if not aw then e[#e+1]={'t',d(-10983)};return e end
local gP=zZz.bD0.v-a2
local o=gZ(b)[zZz.bD0.f]local x=aH:get(o.k)local K=bU.price(o,w.fix(b,j),aw=='hero')//x[4]*x[4]*gP
e[#e+1]={'r',d(-940),a.money(K)..(aw=='hero'and d(-10984)or d(-10985))}
e[#e+1]={'r',d(-10986),a.F(d(-10987),gP*x[4])}local df=gP<=0 and d(-10988)or na(b,aw)<K and(aw=='hero'and d(-10989)or d(-6565))or nil
e[#e+1]={'b',a.F(d(-10990),zZz.bD0.v),function()b.rp=b.rp or{}b.rp[j]={zZz.bD0.v,0,zZz.bD0.f,aw=='hero'and 1 or nil,aw=='hero'and o.cut or nil}a.note(a.F(d(-10991),a.People.name(o),zZz.bD0.v,gP*x[4]))
end,nil,df}if l then e[#e+1]={'b',d(-10992),function()b.rp[j]=nil;if not next(b.rp)then b.rp=nil end end}end
e[#e+1]={'h',d(-10993)}bU.crewRows(e,b,w.fix(b,j)*N(1,gP),zZz.bD0.f,function(k)zZz.bD0.f=k end,aw)
return e
end
end
do
local dr=Sim.coldEnv[4878]()
zOo[15]=function(t,h,m,iT,g,da)if not g.look then g.look=dr.random(g.f and 2 or 1,(g.n or 1)*977+(g.s or 1)*131+(g.f and 7 or 0))end
dr.draw(t,h,m,iT,g.look,g.age or 30,da)end
end
do
local E,Fz,G,L,N,Q,W,a,aY,ak,c4,cJ,d,mC,p,pk,s,w,xc,xh,xy,yZ,zi=Sim.coldEnv[4903]()
zOo[16]=function(aG,n5)if a.st.min+aG>a.DAY then return d(-466)end
if n5 and W().energy<n5+5 then return d(-7573)end
end
zOo[17]=function(aI)return aI>=66 and d(-7574)or aI>=52 and d(-7575)or aI>=40 and d(-4268)or d(-4957)
end
zOo[18]=function(b,f)for cL in pk[f][1]:gmatch('%S+')do if w.has(b,cL)then return cL end end
end
zOo[19]=function(b,f,k)return N(3*Q,w.wage(b,420)//5*(80+k*45)//100*pk[f][3]//100*(100+p(5)*4)//100)
end
zOo[20]=function(f,k)local l=pk[f]return 58+p(1)*l[4]+p(2)*l[5]//2+p(3)*l[6]+cJ().dr//5-k*7-(f==3 and 3 or 0)end
zOo[21]=function(b,f)local c,A=W(),cJ()if not xy(b,f)then return d(-7645)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-7646)..v..'.'end
if c4.able(W(),'fight')then return d(-7647)end
if c.ill then return d(-7648)end
if c.health<45 then return d(-7649)end
if c.energy<35 then return d(-7650)end
return mC(120)end
zOo[22]=function()local c,A,b=W(),cJ(),E.town()local e={{'h',d(-7665)},{'s',d(-7666)..A.rw..d(-7667)..A.rl..(A.rwon>0 and d(-7668)..a.money(A.rwon)or'')..d(-7632)..A.dr}}
for f=1,3 do
local k=L(9,A.rr[f]+1)local ed,dw,aA=ak:get('kind')[f],ak:get('foe')[k],yZ(b,f,k)local aw=xh[k*4+f]if not aw then aw={n=k,s=f+3,age=22+k*2};xh[k*4+f]=aw end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aw)s.bold(h+88,m+2,G(ed[1])..(A.rch[f]and d(-7669)or d(-7670)..k..d(-7671)),20)
for j,az in ipairs(s.wrap(G(ed[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,az,16)end end
s.text(h+88,m+70,G(dw[1])..d(-7672).. 2+k..d(-7673)..a.money(aA),16)end}local aj=Fz(b,f)if aj then e[#e+1]={'s',aj}else
e[#e+1]={'s',a.cap(G(dw[2]))..'. '..d(-7674)..aY(zi(f,k))..'.'}local aJ={'g',{d(-7675),function()xc(b,f,0)end}}local no=L(c.cash,aA*2)if no>=2*Q then aJ[3]={d(-7676)..a.money(no),function()xc(b,f,no)end}end
e[#e+1]=aJ
end
end
e[#e+1]={'s',d(-7677)}return e
end
end
do
local d=Sim.coldEnv[4905]()
zOo[23]=function()return{{'h',d(-7729)},{'t',d(-8079)},{'t',d(-8080)},
{'t',d(-8081)},{'t',d(-8082)}}
end
end
do
local G,GN,af,d,dk,gz,jz,p9,ql,s,x4,zZz=Sim.coldEnv[4907]()
zOo[24]=function()local R=zZz.ng0==1 and af().worlds or p9()local e={{'h',d(-9020)},s.tabs({d(-9021),d(-9022)},zZz.ng0,function(f)ql(f)()end)}
if not R[1]then
e[3]={'t',zZz.ng0==1 and d(-9023)or d(-9024)}end
for j=#R,1,-1 do
local u=R[j]local n=zZz.ng0==1 and d(-9025)..u.nn..' · #'..u.seed or x4(u)
e[#e+1]=zZz.ng0==1 and jz(G(u.n)..'  ·  '..u.y0,n,gz(G(u.n)..'?',n,d(-9026),GN,u))or jz(G(u.n)..' ('..u.b..' — '..u.d..')',n,dk('bio',j))end
return e
end
end
do
local Bw,DU,E,L,N,V,a,aR,bd,d,fY=Sim.coldEnv[4872]()
zOo[25]=function(j)if j<=6 then return E.q(j)end
local c,p,cV=a.st.hero,E.q,aR.trail
local bg=E.age()local t7=a.Perks and a.Perks.has or function()return false end
local y
if j==7 then y=(p(4)+p(2))//2+cV('brave')//3+cV('diligent')//4
elseif j==8 then y=(p(2)+p(5))//2+(bg>=35 and 1 or 0)+(aR.is('veteran')and 1 or 0)+(t7('iron')and 2 or 0)-((c.mood or 50)<25 and 1 or 0)elseif j==9 then y=(p(4)+p(6))//2+((c.edu or 0)>=2 and 1 or 0)+bd.sk('probe')//30
elseif j==10 then y=cV('diligent')//3+(aR.is('veteran')and 1 or 0)+((c.shifts or 0)>=600 and 1 or 0)-(cV('reckless')>2 and 1 or 0)elseif j==11 then
local fN=c.fame and c.fame[c.town]or 0
y=(c.job and c.job.tier>=3 and 1 or 0)+(aR.is('mayor')and 2 or 0)+fN//40+(bg>=40 and 1 or 0)+p(5)//2+bd.sk('lead')//40
elseif j==12 then y=V((bg-20)//10,0,4)+bd.n('crisis')//3
else y=p(2)//2+bd.n('crisis')//2+(t7('second')and 1 or 0)+(t7('iron')and 1 or 0)end
return V(y,-3,5)end
zOo[43]=function(f,k)local c=a.st.hero
c.cnt=c.cnt or{}c.cnt[f]=(c.cnt[f]or 0)+(k or 1)return c.cnt[f]end
zOo[44]=function(qe)local c=a.st.hero
local aI=qe=='teacher'and 80 or qe=='book'and 65 or 45
return L(100,aI+(c.edu or 0)*5+E.q(4)*2)
end
zOo[45]=function(z,k,qe)local c=a.st.hero
if not bd.SKBY[z]then return 0 end
c.sk=c.sk or{}local y,bO=c.sk[z]or 0,bd.cap(qe)if y>=bO then return 0 end
k=N(1,k*(120-y)//120)c.sk[z]=L(bO,y+k)if a.Self then a.Self.touch()end
return c.sk[z]-y
end
zOo[46]=function(j)return j<=6 and E.STATS[j][1]or bd.SEC[j-6]end
zOo[47]=function(o)local c=a.st.hero
local a4={}local function ab(aU,k)if k~=0 then a4[#a4+1]={aU,k}end end
local n=o.s or{}if n[1]then ab(bd.qName(n[1]),bd.q(n[1])*8)end
if n[2]then ab(bd.qName(n[2]),bd.q(n[2])*4)end
if o.sk=='job'then ab(fY.trade,(c.skill or 0)//5)elseif o.sk then ab(bd.SK[bd.SKBY[o.sk]][2],bd.sk(o.sk)//4)end
if o.history then ab({'04i','04i'},V(aR.trail(o.history),-6,6))end
if o.dom and a.Perks then ab(fY.feat,a.Perks.bonus(o.dom))end
if o.g and a.Rep then ab(fY.them,a.Rep.get(o.g)//10)end
if o.p then ab(fY.friend,(o.p.rel or 0)//12)end
ab(fY.years,bd.q(12)*2)local v=o.d or 0
if v>0 then ab(fY.hard,-v)elseif v<0 then ab(fY.easy,-v)end
local dz=c.energy or 100
if dz<35 then ab(fY.tired,-L(12,(35-dz)//3))end
if c.inj then ab(fY.hurt,-8)end
if c.ill then ab(fY.ill,-5)end
if(c.mood or 50)<30 then ab(fY.low,-L(8,(30-c.mood)//4))end
if o.body and a.BodyParts then ab(fY.body,-a.BodyParts.works(c,o.body)*10)end
if(c.stress or 0)>=50 then ab({'04j','04j'},-(c.stress//10))end
if o.dom=='work'and(c.burnout or 0)>=60 then ab({'04k','04k'},-10)end
if o.sk and a.Career then ab({'04l','04l'},a.Career.bonus(c,o.sk))end
local k=50
for C,g in ipairs(a4)do k=k+g[2]end
return V(k,5,95),a4
end
zOo[48]=function(k)
return k>=85 and d(-304)or k>=65 and d(-305)or k>=45 and d(-306)or k>=25 and d(-307)or d(-308)end
zOo[49]=function(I)local k=0
for j=1,#I do k=(k*31+I:byte(j))&0xffffff end
return k
end
zOo[50]=function(o,I)local q=a.st
local k,a4=bd.odds(o)local l=a.hash(q.seed or 1,q.day,DU(I or'?'))%100+1
local cD
if l<=k then cD=l<=N(1,k//10)and 2 or l>k-k//5 and 0 or 1
else cD=l>100-N(1,(100-k)//6)and-2 or-1 end
if cD>=1 then bd.cnt('ok')else bd.cnt('fail')end
if cD==2 then bd.cnt('crit')end
if o.dom=='danger'then bd.cnt('danger')end
if k<35 then aR.mark('reckless')end
if o.sk and o.sk~='job'and cD>=0 and(o.d or 0)+40>=bd.sk(o.sk)then bd.learn(o.sk,cD==2 and 3 or 1)end
return cD,k,a4
end
zOo[51]=function(cD,k,a4)local cq,j4={},{}table.sort(a4,function(i,e)return math.abs(i[2])>math.abs(e[2])end)for C,g in ipairs(a4)do
local P=a.T(g[1])if g[2]>0 and#cq<3 then cq[#cq+1]=P..(g[2]>=12 and' ++'or' +')elseif g[2]<0 and#j4<3 then j4[#j4+1]=P..(g[2]<=-12 and' --'or' -')end
end
local n=a.T(Bw[cD]):upper()..' · '..d(-314)..bd.word(k)if#cq>0 then n=n..'\n'..d(-315)..table.concat(cq,', ')end
if#j4>0 then n=n..'\n'..d(-316)..table.concat(j4,', ')end
return n
end
end
do
local FD,a,i4=Sim.coldEnv[4873]()
zOo[26]=function(z)local g=a.st and a.st.hero and a.st.hero.perks;return g and g[z]~=nil end
zOo[52]=function(CU)local c=a.st.hero
if not c.perks then return 0 end
local k=0
for j=1,i4.LIST.n do
local u=i4.LIST:get(j)if c.perks[u[1]]then
local e=u[6]for B=1,#e,2 do if e[B]==CU then k=k+e[B+1]end end
end
end
return k
end
zOo[53]=function(o,I)
local cD,k,a4=FD(o,I)local c=a.st.hero
c.cnt=c.cnt or{}if cD>=1 then c.cnt.slump=0 elseif cD<=-1 then c.cnt.slump=(c.cnt.slump or 0)+1 end
return cD,k,a4
end
end
do
local d=Sim.coldEnv[4926]()
zOo[27]=function(e,c)e[#e+1]={'bar',d(-301),c.stress or 0,c.stress or 0}e[#e+1]={'bar',d(-302),c.burnout or 0,c.burnout or 0}
end
end
do
local V,a,bv,cR,d,eC,gE,j5,so,w=Sim.coldEnv[4904]()
zOo[29]=function()local q,c=a.st,a.st.hero
local X=q.civ and q.civ.of
local b=X and q.towns[X.c]local e={{'h',d(-7831)}}
if not b or c.town~=b.id then e[2]={'t',d(-7832)};return e end
e[#e+1]={'t',d(-7833)}e[#e+1]={'s',a.F(d(-7834),X.appr,a.money(b.gov))}
for C,u in ipairs(eC)do
if gE(u)then
local z,r=u[1],cR:get(u[1])local Y=bv(b,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-7835)..a.T(r[3])}e[#e+1]={'s',d(-7836)..a.T(r[4])}local al=w.pop(b)*u[10]//100
if al~=0 then e[#e+1]={'r',al>0 and d(-7837)or d(-7838),a.money(al<0 and-al or al)..d(-1478)}end
local dX=Y and q.day-Y<28 and d(-7839)
or X.rday==q.day and d(-7840)or nil
e[#e+1]={'b',Y and d(-7841)or d(-7842),function()X.rday=q.day
if Y then
j5(b,z)X.appr=V(X.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-7843),X.appr))else
so(b,z)X.appr=V(X.appr+u[9],0,100)a.note(a.F(d(-7844),X.appr))
end
end,Y and d(-7845)or nil,dX}end
end
return e
end
end
do
local FI,G,N,O,Q,a,ag,aq,bM,d,dH,iS,j_,nJ,r0,s,uq,vc,w,zl=Sim.coldEnv[4897]()
zOo[30]=function()local c=a.st.hero
local S=c.job
if not S or S.tier<2 then return end
local l=iS(a.st.towns[S.town],S.plot)local h=l and l[5]if not h then return end
if nJ[h]then return S.tier==2 and not(l.was and a.year()<1912)and h or nil end
return'call',h
end
zOo[31]=function()local q,c,r=a.st,a.st.hero,bM()
local o=r.run
if o and c.town~=o.to then r.run=nil;o=nil end
if o then
local bS,bP=o.km,o.m
return{{'h',w.name(q.towns[o.h])..' — '..w.name(q.towns[o.to])},{'t',ag(d(-5018),w.name(q.towns[o.to]))},
{'b',d(-5019),function()zl(o.h,bS,bP,true)end,a.span(bS*nJ[bP]+20),uq(bS*nJ[bP]+20,true)},{'b',d(-5020),function()s.home('place')end}}end
local bP,bK=O.mode()local e={{'h',bP=='call'and d(-5021)or d(-5022)}}
local S=c.job
if not bP or S.town~=c.town then e[2]={'t',d(-463)};return e end
local b=q.towns[S.town]if bP=='call'then
if q.day<r.rest then e[2]={'t',ag(d(-5023),r.rest-q.day)}
else
e[2]={'t',a.cap(r0(bK))..'.'}e[3]={'b',d(-5024),j_,a.span(240)}end
e[#e+1]={'s',d(-5025)}
return e
end
e[2]={'s',d(-5026)..r.rn}local R=FI(b,bP)local C,aA=dH()for C,l in ipairs(R)do
local at=l[1]==b.id and l[2]or l[1]local aG=l[3]*nJ[bP]+20
e[#e+1]={'s',l[3]..d(-5027)..a.span(aG)..' · '..(bP=='lorry'and d(-5028)..G(vc:get(a.hash(q.day,at,5)%vc.n+1))
or bP=='train'and d(-5029)or d(-5030))}e[#e+1]={'b',w.name(q.towns[at]),function()zl(at,l[3],bP)end,aq(N(3*Q,aA*(10+aG*16//600)//100)),uq(aG)}
end
e[#e+1]=#R==0 and{'t',d(-5031)}or{'s',d(-5032)}
return e
end
end
do
local a,am,bN,d,l9,s=Sim.coldEnv[4887]()
zOo[32]=function(y,i)if type(y)=='function'then return y(i)end return a.T(y)end
zOo[33]=function()local p=a.st.scenes
local u=p and p[1]local v=u and am.defs[u.id]if not v then return{{'h',d(-1055)},{'b',d(-1056),function()s.back()end}}end
local i=u.a
local e={{'h',l9(v.t,i)}}local aw=v.who and v.who(i)if aw and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aw);s.bold(h+96,m+30,a.People.name(aw),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1056),bN}return e
end
e[#e+1]={'t',l9(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GW','0GW'}}})do
local aj=D.can and D.can(i)local aU=l9(D[1],i)e[#e+1]={'b',aU,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.ru and 1 or 0 else bN()end
end,nil,aj}end
return e
end
zOo[56]=function()table.remove(a.st.scenes,1)a.save()s.back()end
end
do
local BJ,E,E0,L,N,Q,W,a,aO,af,bz,cE,d,em,jK,nY,pv,td,zZz=Sim.coldEnv[4892]()
zOo[34]=function(i)if not(i.n or i.name)then return end
for C,g in ipairs(W().pp)do
if i.name then if g.name and g.name[2]==i.name[2]then return g end
elseif not g.name and g.n==i.n and g.s==i.s and g.f==i.f then return g end
end
end
zOo[75]=function(an,i)local c,q=W(),a.st
local F=a.Self.apply(an,{as={satiety='food',tr='trust',raise='_raise'},why=zZz.wc0 and'work'or'ill',who=an.tr and bz(i)or nil,meds=1})
local dE={}if an.mins then q.min=L(a.DAY,q.min+an.mins);F[#F+1]=a.span(an.mins)end
if an.bonus then
local k=pv(an.bonus)if k>0 then dE[#dE+1]=d(-2558)..a.money(k)..'.'end
end
if an.raise then
local k=pv(an.raise*12)if k>0 then dE[#dE+1]=d(-2559)..a.money(k)..'.'end
end
if an.fine then
local k=em(an.fine)if k>0 then dE[#dE+1]=d(-2560)..a.money(k)..'.'end
end
local zC=an.skl or an.craft and an.craft[2]if zC then
local av=c.job and an.skl and N(c.skill,af.tier[c.job.tier].top)or 100
local k=L(av,c.skill+(zC+1)//2)-c.skill
if k>0 then c.skill=c.skill+k;dE[#dE+1]=d(-2561)..k..'.'end
end
if an.hurt then
E.fx({health=-L(10,N(0,c.health-15))},'work')if not c.ill then c.ill={sev=1,days=0,len=5}end
dE[#dE+1]=d(-2562)
end
if an.cold then nY(i)end
if an.miss and c.job then c.job.miss=c.job.miss+an.miss;dE[#dE+1]=d(-2563)end
if an.sack and c.job then
E.lose({'0e4','0e4'})
dE[#dE+1]=d(-2564)end
local n=a.Self.words(F)if#dE>0 then n=n..(n~=''and' 'or'')..table.concat(dE,' ')end
return n
end
zOo[76]=function(an,i,au)local n=td(an,i)
if not au then return n end
return(au:gsub('^ ',''))..(n~=''and'\n'..n or'')end
zOo[77]=function(k)k=k*Q
if W().cash<k then return a.F(d(-256),a.money(k))end
end
zOo[78]=function(u,i)if u.special then return BJ[u.special](i)end
if u.pick then local o=u[a.rnd(u.pick)];return cE(o[1],i,aO(o[2],i))end
local o=jK.spec(u)if not o then return td(u,i)end
local cD,k,a4=a.Check.roll(o,(i.id or'?')..(u.try or u.luck or 0))local aa=cD>=0
local an=aa and u[1]or u[2]if cD~=1 then
local kJ={}for f,y in pairs(an or{})do kJ[f]=y end
an=kJ
if cD==2 then an.mood=(an.mood or 0)+6 elseif cD==0 then an.energy=(an.energy or 0)-10;an.mood=(an.mood or 0)-3
else an.health=(an.health or 0)-3 end
end
return cE(an,i,aO(aa and u[3]or u[4],i))..'\n'..a.Check.say(cD,k,a4)end
zOo[79]=function(v,D,i)local an=D[2]zZz.wc0=i.w or false
local dE=an and E0(an,i)or''local cn=D[3]and aO(D[3],i)or''local au=cn..(cn~=''and dE~=''and'\n'or'')..dE
if au==''then au=d(-3339)end
if a.Body and a.Body.busy then return au end
local b,aU=v.t,D[1]if i.n or i.name or a.T(aU):find('[{<$]')then a.news({'{1}.','{1}.'},W().town,{b[1],b[2]})else a.news({'{1}: {2}.','{1}: {2}.'},W().town,{b[1],b[2]},{aU[1],aU[2]})end
return au
end
end
do
local An,E,G,I,V,W,a,aB,ai,am,bw,d,ur,vy,xx,zk=Sim.coldEnv[4896]()
zOo[35]=function(z)if z:find('^hd_')or z:find('^wev_')or z:find('^care_')or z=='tk_req'then return 3 end
if z:find('^[dq]_')or z:find('^r%d')or z:find('^house_')or z=='v_quarrel'or z=='v_peace'then return 2 end
end
zOo[36]=function(u)return zk(u.id)and not(u.id:find('^care_')and u.i==4)end
zOo[37]=function()local e=ur()local u=a.st.scenes and a.st.scenes[1]if not u or not am.defs[u.id]then return e end
local aP,f,k=xx(),I(u.id,u.a),0
if u.out then
if u.i and An(u)and not aP.off and not aP.on[f]then
table.insert(e,#e,{'b',d(-4386),function()
aP.no[f],aP.seen[f],aP.on[f]=nil,nil,{i=u.i,id=u.id,a=u.a}u.out=u.out..'\n'..G(vy)end})end
return e
end
for B=1,#e do
local sk=e[B]local a3=sk[1]=='b'and sk[3]if a3 then
k=k+1
local j=k
sk[3]=function()local c=W()local lu,ah=c.cash,bw(c)u.i=j
a3()if c.dead or a.st.scenes[1]==u and not u.out then u.i=nil;return end
local wT,wU=c.cash-lu,bw(c)-ah
if wU>=3 and wT<=0 then aB.lived('good')elseif wU<=-3 and wT>=0 then aB.lived('bad')end
if not An(u)or aP.off or aP.no[f]or aP.on[f]then return end
local n=aP.seen[f]if n and n[1]==j then n[2]=n[2]+1 else n={j,1};aP.seen[f]=n end
if n[2]>=zk(u.id)then
aP.on[f],aP.seen[f]={i=j,id=u.id,a=u.a},nil
if u.out then u.out=u.out..'\n'..G(vy)end
end
end
end
end
return e
end
zOo[80]=function(j,aI,bK)return V(aI+(E.q(j)+5)*6+(bK and aB.points(bK)or 0),8,93)end
zOo[81]=function(j,aI,bK)return ai(100)<=aB.odds(j,aI,bK)end
end
do
local B_,W,a,ai,am,dc,kG,u7,ur=Sim.coldEnv[4909]()
zOo[38]=function()local e=ur()local p=a.st.scenes
local u=p and p[1]if not u or u.out or not am.defs[u.id]then return e end
local z,i=u.id,u.a
local I=(z=='day'or z=='echo')and(i.id or i.k)or z:find('^wk%d')and'wk:'..tostring(i.id)or z:find('^army%d')and i.k or z
local ad=u7:find(' '..tostring(I)..'=',1,true)local r=ad and u7:match('=(%S+)',ad)local k=0
for B=1,r and#e or 0 do
local a3=e[B][1]=='b'and e[B][3]
if a3 then
k=k+1
local j=k
e[B][3]=function()a3()if W().dead or not(u.out or a.st.scenes[1]~=u)then return end
local o,H=0,dc()for n in r:gmatch('[^/]+')do
o=o+1
local m=n~='-'and tonumber(B_:match(' '..n..'(%d+)'))local f='ec_'..n
if o==j and m and not H.sown[f]and#H.due<24 then
local ee,eH,ot=m//1000,m//10%100,m%10
local g=ot==0 and type(i.n)=='number'and type(i.s)=='number'and i or kG(ot>0)for h=#H.due,1,-1 do if H.due[h].k==f then table.remove(H.due,h)end end
H.due[#H.due+1]={k=f,d=a.st.day+(ee+ai(eH-ee+1)-1)*336+ai(280),y=a.year(),n=g.n,s=g.s,f=g.f and true or false,j=ot==2 or nil}
end
end
end
end
end
return e
end
end
do
local N,V,a,aR,pf=Sim.coldEnv[4871]()
zOo[39]=function(f,k)local c=a.st and a.st.hero
if not c or not pf[f]then return end
c.trail=c.trail or{}c.trail[f]=(c.trail[f]or 0)+(k or 1)
aR.touch()if a.Legacy then a.Legacy.deed(c,f,k or 1)end
if(f=='crook'or f=='cruel')and(k or 1)>0 then c.shame=c.town end
end
zOo[40]=function(aN)return 100+aR.regard(aN)*15 end
zOo[41]=function(z,k)local c=a.st.hero
c.fame=c.fame or{}local b=a.st.towns[z]if k>0 and b then k=N(1,k*aR.lean(b)//100)end
c.fame[z]=V((c.fame[z]or 0)+k,-100,100)aR.touch()return c.fame[z]
end
zOo[42]=function(d0)if d0 then aR.mark(d0)end
end
end
do
local a,nI=Sim.coldEnv[4876]()
zOo[55]=function(k,ea)if not a.ru then return k,k end
if nI[k]then return nI[k],nI[k]end
local n=k:match('^(.*)а$')if n then
local DB=not(n:match('г$')or n:match('к$')or n:match('х$')or n:match('ж$')or n:match('ш$')or n:match('ч$')or n:match('щ$'))
return n..(DB and'ы'or'и'),n..'у'end
n=k:match('^(.*)я$')if n then return n..'и',n..'ю'end
if ea then return k,k end
n=k:match('^(.*)й$')or k:match('^(.*)ь$')if n then return n..'я',n..'я'end
return k..'а',k..'а'end
end
do
local E,G,N,Q,a,am,cp,d,eG,i0,m0,r9,w,w9,xP=Sim.coldEnv[4890]()
zOo[57]=function(D,c,b,a0)local fG=D.sp
r9(D.fx,b)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,k,a4=a.Check.roll(o,'wave'..D.sk..b.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(b.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(c,5)end
else a.Mind.change(c,8)end
return a.Check.say(l,k,a4)elseif fG=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fG=='welcome'then
local g=a.Memory.meet(b,20+eG(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and a0 then a0.guard=true end
if D.ill then
if not c.ill and eG(100)<=D.ill then w9(c);return G(D.bad)end
return G(D.out)end
if fG=='site'then c.did.site=a.st.day
elseif fG=='flood'then if a0 then a0.left=N(1,a0.left-3)end
elseif fG=='strike'then
local B=xP(b.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if eG(100)<=60 and(B.plus or 0)<9*Q then
B.plus=(B.plus or 0)+3*Q
return cp(d(-1670))end
return d(-1671)
elseif fG=='wait'or fG=='vol'then
if E.age()>50 then return fG=='vol'and d(-1672)or nil end
if am.defs.draft then am.push('draft',{});return end
if fG=='vol'then return d(-1673)end
end
end
zOo[58]=function(i,k)local f=i0:get(i.k);return f and f.o[k]or{}end
zOo[59]=function(i)return a.st.towns[i.town]or E.town()end
zOo[60]=function(i)local f,b=i0:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(m0(a.W.natOf(b or E.town())))or b and w.name(b)or'?')end
zOo[61]=function(i)local f,b=i0:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',b and w.name(b)or'?'))..'\n\n'..G(f.e)end
end
do
local E,E6,G,L,N,Q,V,_,a,ak,cp,d,eb,fY,gy,iH,iO,ia,mk,t2,uf,yr,zf=Sim.coldEnv[4891]()
zOo[62]=function(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
zOo[63]=function(i)
for C,p in ipairs(a.st.hero.pp)do
if(p.f and true or false)==i.pf and(p.n or 1)==i.pn and(p.s or 1)==i.ps and(p.name and p.name[2]or nil)==i.nm then return p end
end
end
zOo[64]=function(i)local g=eb(i);if g then return _.name(g)end;local h,m=E6(i);return G(h)..' '..G(m)end
zOo[65]=function(i)return i.tpl==1 and N(4*Q,i.amt*4//10)or i.tpl==2 and 10*Q or i.tpl==3 and i.amt+8*Q or i.tpl==6 and 14*Q or 0 end
zOo[66]=function(i,j)local g,c=eb(i),a.st.hero
if not g then return end
local b,k=i.tpl,i.amt
local h,m=_.pairs(g)
if j==3 then
a.Memory.remember(g,'refuse')g.rel=N(0,g.rel-(b==6 and 20 or 18))a.news({'0do','0do'},0,h,m)return
elseif j==2 then
if b==4 then E.fx({energy=-16,mood=-3})elseif b==5 then E.fx({mood=-4})else a.pay('hero',{g.town,'folk'},iH(i),'gift')end
a.Memory.remember(g,'help')g.rel=V(g.rel+fY[b],0,100)return
end
local x=mk[b]if b<=2 then
a.pay('hero',{g.town,'folk'},k,'loan')ia(g,i,b==1 and((g.rel>=72 or a.rnd(100)<=75)and k or k//2)or a.rnd(100)<=80 and k or k*6//10,1,14)elseif b<=4 then a.pay('hero',{g.town,'biz'},k,'gift')
elseif b==5 then
if c.job and c.job.due>=k then c.job.due=c.job.due-k else a.pay('hero',{g.town,'biz'},L(c.cash,k),'gift')end
else c.hasRec=nil end
E.fx({energy=x[2],mood=x[3],health=b==3 and-4 or 0},'tired')a.Memory.remember(g,b<=2 and'loan'or'help')a.Self.deed('kind')
g.rel=V(g.rel+x[1],0,100)g.last=a.st.day
local bN=ak:get('req'..b)[4]a.news(bN,0,h,m,a.money(k))return a.F(G(bN),G(h),G(m),a.money(k))end
zOo[67]=function(i,j)local c,k,b=a.st.hero,i.amt,i.tpl
if j==1 then
if not(b<=2 and c.cash>=k or b==3 and c.cash>=k and c.energy>=30 and c.health>25 or b==4 and c.cash>=k and c.energy>=26
or b==5 and c.energy>=24 and(c.cash>=k or c.job and c.job.due>=k)or b==6)then
return d(-2547)end
elseif j==2 and not(b==4 and c.energy>=18 or b==5 or b~=4 and c.cash>=iH(i))then
return d(-2548)end
end
zOo[68]=function(y,i)local n=cp(G(y))n=n:gsub('{n}',function()return iO(i)end):gsub('{m}',function()return a.money(i.v or 0)end)
return(n:gsub('{([^{}|]*)|([^{}|]*)}',i.pf and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',a.st.hero.sex==2 and'%2'or'%1'))end
zOo[69]=function(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)if k>0 then g.last=a.st.day end
return k>=8 and d(-2549)or k<=-8 and d(-2550)or''end
zOo[70]=function(i,j)local g,c=eb(i),a.st.hero
local bc=ak:get('p_'..tostring(i.k))if not g or not bc then return end
local p,aN=bc[j+2],g.town
local y=(i.v or 0)*(p.part or 100)//100
if p.part and y<1 then y=1 end
if(p.pay or p.bet)and c.cash<y then a.note(a.F(d(-256),a.money(y)));return false end
local n,ec,k,dE=p.x,true,0,''if p.poor then n=c.cash<p.poor*Q and p.x or p.y end
if p.pay then
a.pay('hero',{aN,p.pay},y,p.why)if p.owe then ia(g,{amt=y},y,2,250+a.rnd(400))end
end
if p.try then ec=a.rnd(100)<=V(p.try[2]+30+E.q(p.try[1])*8,8,93)
elseif p.chance then ec=a.rnd(100)<=p.chance end
if p.ok then n=ec and p.ok or p.bad end
if p.bet then
a.pay('hero',{aN,'biz'},y,'gift')local l=a.rnd(100)k=l<=30 and y*3 or l<=55 and y or 0
if k>0 then a.pay(a.st.towns[aN].biz>=k and{aN,'biz'}or'world','hero',k,'gift')end
n=l<=30 and p.ok or l<=55 and p.even or p.bad
end
if p.get then k=uf(aN,i.v*p.get//100)end
if p.late then k=uf(aN,i.v*(a.rnd(100)<=55 and 7 or 2)//10)end
if p.fine and not ec then
local em=L(c.cash,V(c.cash//50,20*Q,3000*Q))if em>0 then a.pay('hero',{aN,'gov'},em,'fine');dE=' '..a.F(d(-2551),a.money(em))end
end
if p.energy or p.health then E.fx({energy=p.energy,health=p.health and-L(-p.health,N(0,c.health-10))},'tired')end
if p.stock and ec then c.stock=c.stock+p.stock end
if p.jobless=='any'or p.jobless and not ec then g.work=0 end
if p.badcl and not ec then yr(g,p.badcl)end
local au=a.F(t2(n,i),a.money(k))..dE
if p.die and ec then
a.news({'0BM','0BM'},0,_.pairs(g))local lW=c.pp
for f=#lW,1,-1 do if lW[f]==g then table.remove(lW,f)end end
end
if p.mood then E.fx({mood=(2*p.mood-(p.st or 0))//2})end
return au..(p.cl and yr(g,p.cl)or'')end
zOo[71]=function(i)local g=eb(i)if not g then return d(-2553)end
local l=ak:get('req'..i.tpl)return gy.tier(g.rel)..', '..g.rel..'/100. '..zf(l[5][i.v or 0]or l[1],i)
end
zOo[72]=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and G(bc[1])or''end
zOo[73]=function(i)local bc=ak:get('p_'..tostring(i.k));return bc and t2(bc[2],i)or''end
zOo[74]=function(i,j)local bc=ak:get('p_'..tostring(i.k));return bc and t2(bc[j+2][1],i)or d(-1056)end
end
Sim.ov=zOo error('',0)
