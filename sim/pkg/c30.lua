local zOo={}
do
local R,a,d,dC,nA,s,uz=Sim.coldEnv[7726]()
zOo[1]=function(u)return uz(u.ca,u.c,u.l,u.a)end
zOo[2]=function(u)
local U=a.Create
nA.world,U.year,U.nations,U.code=u,u.y0,u.nn,''s.home('start');s.go('creator')end
zOo[3]=function(g,b)local j=0
for B,f in ipairs(b.pp)do if f.mate then j=9 elseif not f.kin then j=j+1 end end
return({b.home,b.job or b.mayor,b.shifts>=6,b.cash+b.bank>=50*R,b.edu>=2 or b.learnt>0,j>=2,j>=9 or#dC().al>=3 or b.home and b.home.own})[g]
end
zOo[4]=function()local e={{'h',d(-16564)}}for J in('en es pl vi ru zh'):gmatch('%a+')do
e[#e+1]={'b',a.TONGUES[J][2],function()if J~=a.lang then a.setLang(J)end;s.back()end,a.lang==J and d(-16565)or nil}
end
return e
end
end
do
local E,G,K,M,N,S,Z,_,a,a4,aJ,aS,aa,aj,ak,al,as,bE,bc,bw,cM,d,dC,h4,s,y,yF=Sim.coldEnv[7727]()
zOo[5]=function(k,aN)return aj(100)<=(k>0 and Z(aN+(E.q(k)+5)*6,8,92)or aN)end
zOo[6]=function(d5,e5,ai)return N(e5*40,M(S().cash//100*d5,ai*40))end
zOo[7]=function(i,Ct,g2,z7)local c=a.st.towns[Ct]local f={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=Ct,rel=g2,met=aa(),last=aa(),lent=0,home=0,work=0,dr={z7[1],z7[2]}}
local j,A=0,0
for k=1,#c.plots do
if y.isOpen(c,k)then
local g=y.at(c,k)if g.cap>0 then j=j+1;if aj(j)==1 then f.home=k end end
if g.jobs>0 then A=A+1;if aj(A)==1 then f.work=k end end
end
end
if _.add(f,true)then return _.name(f)end
end
zOo[8]=function(v)return Z(28+(E.q(al:get(v.k).b[2])+5)*6,10,90)end
zOo[9]=function(v)local F,ec,b,gP={},true,S(),al:get(42)for B,o in ipairs(al:get(v.k).ch[v.ch][3])do
local g,j,w,aI=o[1],o[2],0,nil
if g=='fund'then w,j=v.fund,j*40
elseif g=='fame'then aI=v.home;w=N(0,b.fame and b.fame[aI]or 0)
elseif g=='pals'then for B,f in ipairs(b.pp)do if not f.kin and(f.rel or 0)>=35 then w=w+1 end end
elseif g=='craft'then for B,p in pairs(b.crafts or{})do w=N(w,p//100)end
elseif g=='fight'then w=a.Body.craft(24)elseif g=='wins'then w=a.st.mil and a.st.mil.rw or 0
elseif g=='seen'then
for B in pairs(b.seen)do w=w+1 end
j=M(j,N(2,#a.st.towns*j//18))elseif g=='fit'then w=b.health
elseif g=='days'then w=M(j,aa()-v.since)else aI=g=='here'and v.c or v.home;w=b.town==aI and not a.st.way and 1 or 0 end
F[#F+1]={G(gP[g])..(aI and y.name(a.st.towns[aI])or''),w,j,g=='fund'}
if w<j then ec=false end
end
return F,ec
end
zOo[10]=function(cE,h,m)local H,b,bD,q=dC(),S(),aa(),a.st
local v,D,l=H.d,H.o,H.z
local aG=not m and(cE==4 and h*60+60 or cE==11 and 240-h*60)if aG and(b.jail or b.army or q.way)then return d(-9642)end
if aG and q.min+aG>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and al:get(v.k)if cE==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bE(h~=2 and aj(2)==1),home=b.town,c=b.town,since=bD,rest=0,did=-99}
if h==2 then aJ(15)end
bw(4,al:get(h).t)elseif cE==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})bw(5,r.t)H.d,H.free=nil,bD+336
elseif cE==3 and v then
h=M(h,b.cash)if h<=0 then return d(-10634)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cE==4 and v and bD>=v.rest and bD-v.did>=10 and v.pr<100 then
local u=h*8+2
if b.energy<u+6 then return d(-1703)end
q.min,v.did=q.min+(aG or 0),bD
E.fx({energy=-u})
if h==1 then v.pr=M(100,v.pr+12);return d(-10635)end
if aj(100)<=bc(v)then v.pr=M(100,v.pr+30);v.q=M(100,v.q+1);return d(-10636)end
v.pr=N(0,v.pr-4)E.fx({mood=-6})return d(-10637)
elseif cE==5 and v and v.pr>=100 and bD>=v.rest and ak.waiting()==0 and select(2,yF(v))then
local f=v.p
v.need=0
for B,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aS(2+v.k*4+v.ch,{f=f.f,n=f.n,s=f.s,age=f.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cE==14 then s.go(h,m)elseif cE==15 then
local P,bq={},K.natOf(q.towns[v.c])for B,c in ipairs(q.towns)do if c.id~=v.c and K.natOf(c)==bq and not(q.tl and q.tl[c.id]or{}).gone then P[#P+1]=c.id end end
if P[1]then v.c=P[aj(#P)]end
elseif cE==16 then
r=al:get(42+D.k)local ai=42+h4(r)*45//100
D.did,D.pr=bD,D.pr+h
if m<0 or D.q<ai then D.q=Z(D.q+(m<0 and m or M(m,ai-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,bD+1 end
elseif cE==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cE==7 then H.o={inc=D.inc,left=D.left}elseif cE==8 then h.auto=not h.auto or nil
elseif cE==9 then
r=al:get(42+h)if D.k and not D.fin or h4(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+h4(r)//8,inc=D.inc,left=D.left}bw(6,r.t)elseif cE==11 and D.k and not D.fin and not D.turn and bD-(D.did or-99)>=7 then
r=al:get(42+D.k)local j,p=a4(2,6,400),D.q
if h==3 and b.cash<j then return a.F(d(-256),a.money(j))end
if h<3 and b.energy<20 then return d(-10638)end
q.min=q.min+aG
if h==3 then
a.pay('hero',{b.town,'folk'},j,'dream')D.did,D.q=bD,M(100,p+4)return(p>=70 and d(-10639)or p>=48 and d(-10640)
or d(-10641))..d(-10642)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})j=h4(r)if h==1 then
p=aj(100)<=35+j//2+(E.q(6)+5)*2
aJ(16,5+j//34,p and 2 or 0)return p and d(-10643)or d(-10644)
end
p=aj(100)<=62-j//3
aJ(16,10+j//25,p and-2 or 0)return p and d(-10645)or d(-10646)elseif cE==12 and v then
local ei=M(v.need or 0,v.fund)
if ei>0 then a.pay('world',{v.home,'biz'},ei,'dream')end
v.fund,v.need=v.fund-ei,nil
if v.ch>=4 then aJ(13);return d(-10647)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,bD+(r.last and 200+aj(250)or 450+aj(600)),bD
if v.k==2 then aJ(15)end
return d(-10648)..G(r.ch[v.ch][1])..d(-10649)elseif cE==13 and v then
local t,g,x,f=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,b.fame or{},v.p
local c=a.st.towns[v.home]v.st,v.e,b.fame=t,bD,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
bw(10-t,r.t)if t>1 then
if g~=2 and g~=4 then x[c.id]=(x[c.id]or 0)+(g==3 and 15 or 20)*(t-1)end
if g==3 and t==3 then as({gain=1},{v=24000})end
if g==2 then cM(f,v.c,45*(t-1),al:get(76)[10])end
if g==4 and not(b.home and b.home.own and b.home.town==c.id)then
for k=1,#c.plots do
local eD,p=y.at(c,k)if eD and eD.cap>0 and eD.cap<=8 and y.isOpen(c,k)and y.ownerOf(p)==0 then
a.st.outside=a.st.outside+y.numOf(p)c.plots[k]=y.setCond((p&~(255<<8))|2<<16,8)y.touch(c)b.home={town=c.id,plot=k,own=true}
break
end
end
end
end
aS(t==1 and 38 or 39,{f=f.f,n=f.n,s=f.s,age=f.age,g=t,id=g})end
end
zOo[11]=function()
local H=a.st.dr
if not H then return end
local ay,v,D,h={},H.d,H.o,H.z
if v and not v.st then ay[1]=a.F(d(-10650),G(al:get(v.k).t))end
if D.k and not D.fin then ay[#ay+1]=a.F(d(-10651),G(al:get(42+D.k).t))end
if h.k and not h.fin then ay[#ay+1]=a.F(d(-10652),G(al:get(53+h.k).t))end
return ay[1]and table.concat(ay,', ')or nil
end
zOo[12]=function(t,h,m,bn,l,kb)s.round(h,m+4,16,16,3)if bn then for g=0,1 do t:polyline({h+3,m+12+g,h+7,m+16+g,h+13,m+7+g})end end;(kb and s.bold or s.text)(h+26,m,l,19)end
zOo[13]=function(c,h,nw,cE,i)return s.screens.ask({c,h,nw,function()aJ(cE,i)end})end
zOo[14]=function(e,f)if f.dr then e[#e+1]={'s',a.cap(G(f.dr))}end end
end
do
local HX,R,S,Z,a,aS,aj,d,hO,kL,y=Sim.coldEnv[7728]()
zOo[15]=function(f)return Z(S().cash//100*f[1],f[2]*R,(f[3]or 60000)*R)end
zOo[16]=function(g)if not g:find('^bg_[123]$')then return g end
local an,V
for h in(g=='bg_1'and' b c d e f g 'or' b c d e f '):gmatch('(%l?) ')do
local w=((a.st.pgs or{})[g..h]or 0)+aj(1000)/1000
if not V or w<V then an,V=g..h,w end
end
a.fresh(an,0,true)return an
end
zOo[17]=function()local H=a.st.ech
return H and(H.lend and d(-12040)..a.money(H.lend.v)or H.w and d(-12041))or nil
end
zOo[18]=function(c,k)local m=kL(c,k)local e=a.st and hO()[6]or 100
if m>0 and e~=100 and y.at(c,k).cap==0 then m=m*e//100 end
return m
end
zOo[19]=function(bX)
local A=a.st and bX and hO()[10]:match(bX..' (%-?%d+)')return HX(bX)+(A and tonumber(A)or 0)end
zOo[20]=function()local J={}for g in('soup glove twin tip menu bow fish forks cake cooks purr best ice poet bill waltz'):gmatch('%a+')do if a.fresh('lx'..g,6)then J[#J+1]=g end end
local g=J[1]and J[aj(#J)]
if g and aS('lx_'..g,{})then a.fresh('lx'..g,0,true)end
end
end
do
local Ab,Ae,DX,Db,E,GV,JX,M,S,V,Z,a,aB,aw,bK,bM,bO,bW,ba,bi,cM,cx,d,dR,da,eL,ea,fh,gI,hs,iV,k5,ly,q2,un,y9,yP,zS=Sim.coldEnv[7729]()
zOo[21]=function(j)return function(B,l)return a.st.day-l.day>=j end end
zOo[22]=function(p)return(a.People.pairs(p))end
zOo[23]=function()return a.st.fam and a.st.fam.kids or{}end
zOo[24]=function()return a.st.fam and a.st.fam.gk or{}end
zOo[25]=function()for k,g in ipairs(dR())do local i=a.Family.age(g);if i>=10 and i<=17 and not g.away then return k end end end
zOo[26]=function()for k,t in ipairs(iV())do local i=a.Family.age(t);if i>=5 and i<=13 then return k end end end
zOo[27]=function(p,j)if p then p.bond=Z((p.bond or 40)+j,0,100)end end
zOo[28]=function(j)for B,p in ipairs(S().pp)do if p.rel>=50 then p.rel=M(100,p.rel+j)end end end
zOo[29]=function()return{{'42O','42O'},{'2yN','2yN'},E.age(),'workshop shop'}end
zOo[30]=function()return{{'42P','42P'},{'2ys','2ys'},24,'workshop offices factory'}end
zOo[31]=function()return{{'42Q','42Q'},{'2zC','2zC'},E.age()+3,'shop market post',1}end
zOo[32]=function()return{{'0Aq','0Aq'},{'2+F','2+F'},16,'workshop market',1}end
zOo[33]=function()return{{'42R','42R'},{'2+f','2+f'},30,'shop market',1}end
zOo[34]=function()return{{'42S','42S'},{'2+w','2+w'},E.age()+2,nil}end
zOo[35]=function()return{{'42T','42T'},{'2-8','2-8'},46,'park workshop'}end
zOo[36]=function(j)return function(B,l)local v=a.st.day-l.day;return v>=j and(not V(l.cid)or v>=j*3)end end
zOo[37]=function()return{t={'2yF','2yF'},{x={'2yG',
'2yG'},o={{{'2yH','2yH'},function(f,l)l.n=1;aw(f,6)end},
{{'2yI','2yI'},function(f,l)l.n=2;aw(f,8)end}},start=function(l,aQ)l.cid=bW(aQ,2)end,aim={'2yJ','2yJ'},done=function(f,l)return V(l.cid)end},
{x={'2yK','2yK'},
xs={[2]={'2yL','2yL'}},
o={{{'2yM','2yM'},function(f,l)l.n=3;cM(zS(),l.cid,64);aw(f,16)end},{{'2yO','2yO'},function(f,l)l.n=4;cM(zS(),l.cid,56);ea(8)end},{{'2yP','2yP'},function(f,l)l.n=5 end}},
aim={'2yQ','2yQ'},days=84,done=Ae(84)},{x={'2yR',
'2yR'},xs={[4]={'2yS',
'2yS'},[5]={'2yT',
'2yT'}},o={{{'2yU','2yU'},function(f)aw(f,26)end},
{{'2yV','2yV'},function(f,l)k5(6);aw(f,20);bi(l.cid,5)end}}}}end
zOo[38]=function()return{t={'2yW','2yW'},{x={'2yX',
'2yX'},start=function(l)l.k=fh();local g=dR()[l.k];if g then l.nm,l.f=bM({f=g.f,n=g.n,s=1}),g.f and true or nil end end,
o={{{'0ta','0ta'},function(f,l)l.n=1;da(dR()[l.k],5)end},{{'2yY','2yY'},function(f,l)l.n=2;da(dR()[l.k],7);aw(f,4)end}},aim={'2yZ','2yZ'},days=56,done=hs(56)},
{x={'2ya','2ya'},
xs={[2]={'2yb','2yb'}},
o={{{'2yc','2yc'},function(f,l)if not aB(f,10)then return false end;l.n=1;da(dR()[l.k],14);aw(f,8)end},{{'2yd','2yd'},function(f,l)l.n=2;da(dR()[l.k],10);aw(f,10)end},
{{'2ye','2ye'},function(f,l)l.n=3;da(dR()[l.k],-18);cx({mood=-6})end}},aim={'2yf','2yf'},days=168,done=hs(168)},{x={'2yg',
'2yg'},xs={[3]={'43J',
'43J'}},o={{{'2yi','2yi'},function(f,l)da(dR()[l.k],16);aw(f,24)end},
{{'2yj','2yj'},function(f,l)da(dR()[l.k],12);aw(f,20)end}}}}end
zOo[39]=function()return{t={'1GT','1GT'},{x={'2yk',
'2yk'},o={{{'2yl','2yl'},function(f,l)l.n=1;aw(f,4)end},
{{'2ym','2ym'},function(f,l)l.n=2;ea(12)end},{{'2yn','2yn'},function(f,l)l.n=3;aw(f,6);a.note(d(-12082))end}},
start=ba,aim={'2yp','2yp'},weeks=10,done=function(f,l)return eL(f,l,10)end},{x={'2yq','2yq'},
o={{mark='loyal',{'2yr','2yr'},function(f,l)l.n=1;cM(Ab(),l.cid,70);cx({mood=6})end},{mark='honest',{'2yt','2yt'},function(f,l)l.n=2;cM(Ab(),l.cid,48);f.hasRec=true end},
{{'2yu','2yu'},function(f,l)l.n=3;cx({mood=-8})end}},aim={'2yv','2yv'},weeks=8,done=function(f,l)return eL(f,l,8)end},{x={'2yw',
'2yw'},xs={[3]={'2yx',
'2yx'}},o={{{'2yy','2yy'},function(f)aw(f,26)end},
{{'2yz','2yz'},function(f)k5(6);aw(f,20)end}}}}end
zOo[40]=function()return{t={'2U2','2U2'},{x={'2y+',
'2y+'},o={{{'2y-','2y-'},function(f)aw(f,4)end},
{{'2z0','2z0'},function(f)ea(4)end}},start=ba,aim={'2z1','2z1'},done=function()local p=S().home;return p and p.own end},{x={'2z2',
'2z2'},o={{{'2z3','2z3'},function(f)aw(f,30)end},
{{'2z4','2z4'},function(f)k5(10);aw(f,22)end}}}}end
zOo[41]=function()return{t={'2z5','2z5'},{x={'2z6',
'2z6'},o={{{'2z7','2z7'}},{{'2z8','2z8'},function(f)aw(f,6);a.note(d(-12105))end}},
start=function(l,aQ)l.cid=bW(aQ,3)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},{x={'2zA',
'2zA'},
o={{mark='honest',{'2zB','2zB'},function(f,l)if not aB(f,12)then return false end;l.n=1;cM(y9(),l.cid,66);aw(f,12)end},{{'2zD','2zD'},function(f,l)l.n=2;cM(y9(),l.cid,54);aw(f,14)end}},
aim={'2zE','2zE'},days=56,done=Ae(56)},{x={'2zF','2zF'},
xs={[2]={'42U','42U'}},
o={{{'2zH','2zH'},function(f)aw(f,26)end},{{'2zI','2zI'},function(f)k5(8);aw(f,20)end}}}}end
zOo[42]=function()return{t={'2zJ','2zJ'},
{x={'2zK','2zK'},xo={{'2zL',
'2zL'},
{'2zM','2zM'},
{'2zN','2zN'},
{'2zO','2zO'},
{'2zP','2zP'},
{'2zQ','2zQ'},
{'2zR','2zR'},
{'2zS','2zS'},
{'2zT','2zT'},
{'2zU','2zU'},
{'2zV','2zV'},
{'2zW','2zW'},
{'2zX','2zX'},
{'2zY','2zY'},
{'2zZ','2zZ'},
{'2za','2za'},
{'2zb','2zb'},
{'2zc','2zc'},
},o={{{'2zd','2zd'},function(f)aw(f,6)end},{{'2ze','2ze'},function()a.note(d(-12137))end}},
start=function(l,aQ)local b=S();l.o=b.origin
local gc=({[1]='yevsey',[7]='akim',[8]='lazar',[10]='mrn',[17]='hans'})[l.o or 0]if gc then un(gc)end
l.cid=b.cid0 and b.cid0~=aQ and b.cid0 or bW(aQ,2)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},
{x={'2zg','2zg'},xo={{'2zh',
'2zh'},{'2zi',
'2zi'},{'2zj',
'2zj'},{'2zk',
'2zk'},{'2zl',
'2zl'},{'2zm',
'2zm'},{'2zn',
'2zn'},{'2zo',
'2zo'},{'2zp',
'2zp'},{'2zq',
'2zq'},{'2zr',
'2zr'},{'2zs',
'2zs'},{'2zt',
'2zt'},{'2zu',
'2zu'},{'2zv',
'2zv'},{'42V',
'42V'},{'2zx',
'2zx'},{'2zy',
'2zy'},},o={{mark='honest',{'2zz','2zz'},function(f,l)bi(l.cid,10);aw(f,26)end},
{{'2z+','2z+'},function(f)k5(5);aw(f,26)end},{{'2z-','2z-'},function(f)ea(6);f.hasRec=true;aw(f,18)end}}}}end
zOo[43]=function()return{t={'2+0','2+0'},
{x={'2+1','2+1'},
o={{mark='kind',{'2+2','2+2'},function(f,l)l.n=1;aw(f,6)end},{{'2+3','2+3'},function(f,l)l.n=2 end},{ends=true,{'0Mh','0Mh'},function(f)cx({mood=-6});a.note(d(-12164))end}},
start=ba,aim={'2+5','2+5'},days=84,done=hs(84)},{x={'2+6','2+6'},
xs={[2]={'2+7','2+7'}},
o={{mark='modest',{'2+8','2+8'},function(f,l)l.n=1;aw(f,14)end},{{'2+9','2+9'},function(f,l)l.n=2;ea(6)end},{{'2+A','2+A'},function(f,l)l.n=3;cx({energy=-15});aw(f,10)end}},
aim={'2+B','2+B'},days=168,done=hs(168)},{x={'2+C','2+C'},
xs={[2]={'2+D','2+D'}},
o={{mark='modest',{'2+E','2+E'},function(f,l)cM(Db(),l.cid,82);bi(l.cid,12);aw(f,26)end},{{'2+G','2+G'},function(f,l)cM(Db(),l.cid,70);f.cash=f.cash+25;aw(f,18)end}}}}end
zOo[44]=function()return{t={'2+H','2+H'},
{x={'2+I','2+I'},
o={{{'2+J','2+J'}},{{'2+K','2+K'},function(f)aw(f,6);a.note(d(-12181))end}},
start=function(l,aQ)l.cid=bW(aQ,3)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},{x={'2+M',
'2+M'},o={{{'2+N','2+N'},function(f,l)l.n=1;aw(f,12)end},
{{'2+O','2+O'},function(f,l)l.n=2;a.Body.gain(7,700);a.note(d(-16474));ea(14)end},{{'1Uq','1Uq'},function(f,l)l.n=3;aw(f,6)end}},
aim={'2+P','2+P'},days=84,done=hs(84)},{x={'2+Q','2+Q'},
xs={{'2+R','2+R'},
{'2+S','2+S'}},
o={{{'2+T','2+T'},function(f)aw(f,30)end},{{'2+U','2+U'},function(f)bi(S().town,6);aw(f,22)end}}}}end
zOo[45]=function()return{t={'2+V','2+V'},
{x={'2+W','2+W'},
o={{{'2+X','2+X'},function(f,l)if not aB(f,5)then return false end;l.n=1 end},{mark='greedy',{'2+Y','2+Y'},function(f,l)l.n=2;f.cash=f.cash+20;bi(l.cid,-5)end},{{'2+Z','2+Z'},function(f,l)l.n=3;aw(f,4)end}},
start=ba,aim={'2+a','2+a'},days=84,done=hs(84)},{x={'2+b',
'2+b'},xs={{'2+c',
'2+c'},{'2+d',
'2+d'}},o={{mark='generous',{'2+e','2+e'},function(f,l)l.n=1;cM(yP(),l.cid,64);bi(l.cid,12)end},
{mark='honest',{'2+g','2+g'},function(f,l)l.n=2;cM(yP(),l.cid,56);aw(f,14)end},{{'2+h','2+h'},function(f,l)l.n=3;cx({mood=-5})end}},aim={'2+i','2+i'},days=168,done=hs(168)},
{x={'2+j','2+j'},
xs={[2]={'2+k','2+k'},
[3]={'2+l','2+l'}},
o={{{'2+m','2+m'},function(f,l)k5(6);aw(f,26)end},{{'2+n','2+n'},function(f,l)bi(l.cid,14);aw(f,20)end}}}}end
zOo[46]=function()return{t={'2+o','2+o'},
{x={'2+p','2+p'},
o={{{'2+q','2+q'},function(f)aw(f,6)end},{{'2+r','2+r'},function(f)a.note(d(-12214))end}},
start=ba,aim={'2+t','2+t'},days=28,done=hs(28)},{x={'2+u',
'2+u'},o={{{'2+v','2+v'},function(f,l)l.n=1;cM(GV(),l.cid,58);aw(f,14)end},
{{'2+x','2+x'},function(f,l)l.n=2;aw(f,12)end},{mark='diligent',{'2+y','2+y'},function(f,l)l.n=3;ea(8);bi(l.cid,5)end}},aim={'2+z','2+z'},days=56,done=hs(56)},
{x={'2++','2++'},xs={[3]={'2+-',
'2+-'}},o={{{'2-0','2-0'},function(f)cx({health=16});aw(f,20)end},
{{'2-1','2-1'},function(f)cx({health=10});aw(f,26)end}}}}end
zOo[47]=function()return{t={'2-2','2-2'},{x={'2-3',
'2-3'},o={{{'2-4','2-4'},function(f)aw(f,8)end},
{{'2-5','2-5'},function(f,l)l.n=1;aw(f,8)end}},start=function(l,aQ)l.home=aQ;l.cid=bW(aQ,5)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},
{x={'2-6','2-6'},
o={{{'2-7','2-7'},function(f,l)cM(JX(),l.cid,60);aw(f,24)end},{{'2-9','2-9'},function(f,l)bi(l.cid,10);aw(f,20)end}},
aim={'2-A','2-A'},done=function(f,l)return V(l.home)or a.st.day-l.day>=168 end},{x={'2-B','2-B'},
o={{{'2-C','2-C'},function(f)aw(f,30)end},{{'2-D','2-D'},function(f)for B,p in ipairs(iV())do da(p,10)end;k5(4);aw(f,26)end}}}}end
zOo[48]=function()return{t={'2-E','2-E'},
{x={'2-F','2-F'},
o={{{'2-G','2-G'},function(f,l)l.n=1 end},{{'2-H','2-H'},function(f,l)l.n=2;aw(f,6)end},{{'2-I','2-I'},function(f,l)l.n=3 end}},
start=ba,aim={'2-J','2-J'},days=56,done=hs(56)},{x={'2-K','2-K'},
xs={[2]={'2-L','2-L'},[3]={'2-M','2-M'}},
o={{mark='honest',{'2-N','2-N'},function(f,l)l.n=1;aw(f,8)end},{{'2-O','2-O'},function(f,l)l.n=2;aw(f,10)end},{{'2-P','2-P'},function(f,l)l.n=3;cx({mood=-4})end}},
aim={'2-Q','2-Q'},days=84,done=hs(84)},{x={'2-R','2-R'},
xs={[2]={'2-S','2-S'},
[3]={'2-T','2-T'}},
o={{{'2-U','2-U'},function(f)for B,g in ipairs(dR())do da(g,5)end;aw(f,28)end},{{'2-V','2-V'},function(f)bi(S().town,16);aw(f,22)end}}}}end
zOo[49]=function()return{t={'2-W','2-W'},{x={'2-X','2-X'},
o={{{'2-Y','2-Y'},function(f,l)l.n=1;cx({energy=-8});aw(f,10)end},{{'2-Z','2-Z'},function(f,l)l.n=2;cx({energy=-8});bi(l.cid,8)end}},start=ba,aim={'42W','42W'},
done=function(B,l)local A=a.month();return a.st.day-l.day>=84 and A>=3 and A<=6 end},{x={'2-b','2-b'},
xs={[2]={'2-c','2-c'}},
o={{{'2-d','2-d'},function(f)cx({energy=-8});aw(f,10)end},{{'2-e','2-e'},function(f)aw(f,14)end}},aim={'42X','42X'},done=function(B,l)local A=a.month();return a.st.day-l.day>=336 and A>=8 and A<=10 end},
{x={'2-g','2-g'},
o={{{'2-h','2-h'},function(f)for B,p in ipairs(iV())do da(p,8)end;bi(S().town,6);aw(f,28)end},{{'2-i','2-i'},function(f)cx({health=5});aw(f,28)end}}}}end
zOo[50]=function()return{t={'2-j','2-j'},{x={'2-k','2-k'},
o={{{'2-l','2-l'},function(f,l)l.n=1 end},{{'2-m','2-m'},function(f,l)l.n=2 end}},start=ba,aim={'2-n','2-n'},days=28,done=hs(28)},{x={'2-o',
'2-o'},xs={[2]={'2-p',
'2-p'}},o={{{'2-q','2-q'},function(f)k5(8);for B,g in ipairs(dR())do da(g,8)end;aw(f,14)end},
{mark='generous',{'2-r','2-r'},function(f,l)bi(l.cid,8);for B,g in ipairs(dR())do da(g,6)end;aw(f,16)end},{{'2-s','2-s'},function(f)f.cash=f.cash+30 end}},
aim={'2zE','2zE'},days=56,done=hs(56)},{x={'2-t','2-t'},
o={{{'2-u','2-u'},function(f)k5(6);aw(f,28)end},{{'2-v','2-v'},function(f)aw(f,22);f.hasRec=true end}}}}end
zOo[51]=function()return{t={'2-w','2-w'},{x={'2-x',
'2-x'},start=function(l,aQ)l.cid=aQ;l.k=gI();local t=iV()[l.k];if t then l.nm,l.f=bM({f=t.f,n=t.n,s=1}),t.f and true or nil end end,
o={{{'2-y','2-y'},function(f,l)l.n=1;da(iV()[l.k],8);aw(f,10)end},{{'2-z','2-z'},function(f,l)l.n=2;cx({energy=-8});da(iV()[l.k],12);aw(f,12)end},
{{'2-+','2-+'},function(f,l)l.n=3;da(iV()[l.k],2)end}},aim={'2--','2--'},days=28,done=hs(28)},{x={'300',
'300'},o={{{'301','301'},function(f,l)l.n=1;cx({energy=-12,health=-1});da(iV()[l.k],14);aw(f,16)end},
{{'302','302'},function(f,l)l.n=2;da(iV()[l.k],12);aw(f,12)end},{mark='honest',{'303','303'},function(f,l)l.n=3;da(iV()[l.k],8);aw(f,8)end}},
aim={'304','304'},days=28,done=hs(28)},{x={'305','305'},
xs={[3]={'306','306'}},
o={{{'307','307'},function(f,l)da(iV()[l.k],6);aw(f,30)end},{{'308','308'},function(f,l)da(iV()[l.k],12);aw(f,24)end}}}}end
zOo[52]=function(Q)for B,i in ipairs(a.Self.assets())do if i[1]==Q then return true end end end
zOo[53]=function(b)if b.noKin or b.origin==12 then return false end
for B,p in ipairs(b.pp)do if p.kin==2 then return false end end
return true
end
zOo[54]=function(b)return#dR()>0 or b.cash+b.bank>400000 end
zOo[55]=function(a6)local j=0;for k,i in ipairs(q2)do if a6>=i then j=k end end return j end
zOo[56]=function(b,z)for B,w in ipairs(b.tales or{})do if w==z then return true end end end
zOo[57]=function(b,j)if j==3 and b.origin and b.far0 and not ly(b,'past')then return'past'end
if b.sum and gI()and not ly(b,'summer')then return'summer'end
local J={}for B,u in ipairs(DX[(j+1)//2])do
if not ly(b,u[1])and u[2](b)then for B=1,u[3]or 1 do J[#J+1]=u[1]end end
end
return J[1]and J[a.rnd(#J)]end
zOo[58]=function()local q,b=a.st,S()local a6=E.age()
local j=a6>=q2[1]and bO.turn(a6)or 0
if j<=(b.turn or 0)or q.day-b.day0<336 then return false end
local l=q.story
local D=bO.ORIGINS[b.origin or 0]if l and D and D.story==l.id then b.cid0=l.cid1 or l.cid;if l.ended or l.ch>1 then b.far0=true end end
if l and not l.ended then
if not l.off and a6<q2[j]+2 then return false end
if not q.tale then q.tale=l end
end
local z=bK(b,j)if z=='summer'and(a.month()<6 or a.month()>7)then b.sum=true;return false end
b.turn,b.sum=j,nil
if not z then return false end
b.tales=b.tales or{};b.tales[#b.tales+1]=z
bO.start(z,b.town)a.news({'309','309'},0,a6,bO.def().t)return true
end
end
do
local E,Em,G,M,N,R,Z,a,aB,ah,aj,ak,au,ax,b6,bj,cW,cm,d,dA,ed,ex,fr,hF,hj,iF,jx,l4,n2,p,p9,pv,q,ru,s,uS,xj=Sim.coldEnv[7730]()
zOo[59]=function()local j=0;for B,A in ipairs(q().g)do j=j+A.s end;return j end
zOo[60]=function()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
zOo[61]=function(c)local f=a.Town.pop(c);return f>=3000 and 3 or f>=800 and 2 or 1 end
zOo[62]=function(j,Q,z)local bz='world'if Q then z=z or E.town().id;bz={z,Q};j=M(j,N(0,a.st.towns[z][Q]))end
if j<=0 then return 0 end
aB(bz,'hero',j,'crime')
return j
end
zOo[63]=function(bQ,...)a.Press.note('case',bQ,0,...)end
zOo[64]=function(Q,ad,O)return aj(100)<=60+(ad or 0)and a.Law.crime(Q,E.town().id,O or 0)end
zOo[65]=function(j)local b=a.st.hero;E.fx({health=-M(j,N(0,b.health-6))},'violence')end
zOo[66]=function(bQ,...)local b=a.st.hero
if type(bQ)=='table'then pv(bQ,...)end
b.hurt,b.health={violence=999},0
E.die()end
zOo[67]=function(u,aG,qd)
local b,l,lr=a.st.hero,q(),a.st
local am=(b.jail or b.army)and d(-12449)or u>0 and b.energy<u+8 and d(-12450)or qd and l.l==lr.day and d(-12451)
or lr.min+aG>a.DAY and d(-466)if am then a.note(am);return end
lr.min,b.energy=lr.min+aG,b.energy-(u>0 and E.tire(u)or 0)if qd then l.l=lr.day end
return true
end
zOo[68]=function(D,i,h)
local l,z=q(),E.town().id
if D.lose then h=b6(D.lose=='m'and i.m or D.lose*R)end
if D.buy then b6(D.buy*R,'biz')end
if D.get then h=ex(D.get=='m'and h or aj(D.get)*R,'folk')end
if D.gm then h=ex(i.m,'folk')end
if D.lp then h=b6(a.st.hero.cash*D.lp//100+aj(6)*R)end
if D.gt then h=ex((D.gt[1]+aj(D.gt[2])+i.c*D.gt[3])*R,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=ex(i.ms.r*D.rw//100,'biz',i.ms.t);l.en=l.en+1 end
if D.ms then l.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then jx(D.hurt+aj(D.hr or 1)-1)end
if D.nm then l.r=Z(l.r+D.nm,0,100)end
if D.ht then l4(D.ht)end
if D.set then l[D.set]=a.st.day+D.days+aj(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for B,A in ipairs(l.g)do A.l=A.l+D.gl end end
if D.kl then l.k=l.k+1;if i.bs then l.dd[z]=(l.dd[z]or 0)+1 end end
if D.tf then
local w=Z((l.tf[z]or 0)+D.tf+aj(D.tr or 1)-1,0,D.cap or 100)l.tf[z]=w>0 and w or nil
if w>=100 and not l.crown then l.crown=true;pv({'32a','32a'},a.Town.pair(E.town()))end
end
if D.mug then
local j,r=p9(),Em[i.w]i.u,i.b,i.pre=j//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-j,D.mug==2 and G(xj:get(3)[r>=45 and 2 or 1])or''return dA(xj:get(D.mug),i)end
if D.die then return hj(D.die,au(h or 0),i.bs)end
local m=D.try
if m then
local g=m[2]m=g=='r'and(l.r>=m[1]and 100 or 0)or g=='p'and m[1]or Z(m[1]+(g=='n'and p9()or g=='l'and p(6)*6 or g=='c'and p(5)*8 or g=='g'and ru()
or g=='t'and l.r//3+p(5)*5+p(4)*2 or i[g]or 0),5,95)return dA(aj(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ah(G(i.w==4 and D.sf or D.s),au(h or 0),i.bs)if D.cr and n2(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
zOo[69]=function(i,g)local ov=iF:get(i.k).o
if type(ov)=='number'then ov=iF:get(ov).o end
return ov[g]end
zOo[70]=function(i)return G(a.vary('sw_'..i.k,iF:get(i.k).x,i))end
zOo[71]=function(c)local j,lr=q().dd[c.id]or 0,a.st.seed
return G(hF:get(1)[bj(lr,c.id*7,731+j)%6+1])..' '..G(hF:get(2)[bj(lr,c.id*11,733+j)%7+1]),12+fr(c)*14+(10-a.Civic.scales(c).safe)*3+bj(lr,c.id,735+j)%15
end
zOo[72]=function(z,w)return w*(6+fr(a.st.towns[z])*11)*(w>=100 and 14 or 10)//1000*R end
zOo[73]=function(g,i)
local l,b,c,v=q(),a.st.hero,E.town(),a.st.day
if g==1 then cm[i//10]=i%10
elseif g==2 then l.pk=i
elseif g==3 then
if not ax(8+i*2,60,1)then return end
return dA(hF:get(8+i),{k=p(3)*9+p(6)*5+l.r//5,c=fr(c)})elseif g==4 then
if not ax(16,90,1)then return end
local r=aj(5)
ak.push('sw3',{k=r,w=r,m=(6+aj(8)+fr(c)*5+(r==2 and 14 or 0))*R})s.go('scene')elseif g==5 then
local e,f=hF:get(4)[l.pk],hF:get(5)[i]if#l.g<l.pk then return d(-12453)..l.pk..'.'end
if l.bd and v-l.bd<30 then return d(-12454).. 30-v+l.bd..'.'end
if not ax(35,240,1)then return end
local w,h=45+p(3)*9+p(6)*5+aj(41)-21-l.pk*5,G(e[1])..'. 'local x7=Z((w-20)//15,0,5)l.bd=v
if w>=30 and x7==0 then
l4(6)h=n2('raid_try',10)and d(-12455)or d(-12456)
else
local W=aj(100)<=Z(58+ru()-e[3]+p9()//2-f[5]-l4()//4-(w<30 and 34 or 0)+p(6)*3,6,94)l4(25+l.pk*10)if W then
local j=ex(e[2]*f[6]//10*(35+x7*25)//100*(80+aj(40))//100*R//10,l.pk~=2 and'biz'or nil)local df=j*2//(2+#l.g)if j>df then aB('hero',{c.id,'folk'},j-df,'crime')end
l.r=M(100,l.r+6+l.pk*4)for B,A in ipairs(l.g)do A.l,A.s=M(100,A.l+10),M(60,A.s+2)end
h=h..ah(d(-12457),au(j),au(df))else
jx(10+aj(15))h=h..d(-12458)
if aj(2)==1 then h=h..uS(table.remove(l.g,aj(#l.g)))..d(-12459)end
end
if n2('armed',W and 0 or 30)then h=h..d(-12460)end
end
l.pk=nil
pv({'{1}','{1}'},h)
return h
elseif g==6 then
local jo,hy=ed(c)if#l.g<1 and i~=3 then return d(-12461)end
if not ax(28,180,1)then return end
return dA(hF:get(6)[i],{bs=jo,f=ru()+p9()//2+(l.tf[c.id]or 0)//4-hy*(i==3 and 1 or 2)//2})
elseif g==8 then
local o=i.s*2*R
if#l.g>=5 then return d(-12462)end
if l.r<5 then return d(-12463)end
if b.cash<o then return d(-12464)..au(o)..'.'end
b6(o);l.g[#l.g+1]=i
return uS(i)..d(-8572)elseif g==9 then table.remove(l.g,i)elseif g==10 then
i=i*R
if b.cash<i then return d(-12465)end
if not ax(0,30)then return end
aB('hero',{c.id,'biz'},i,'bet')local n=aj(100)if n<=6 then return ah(d(-12466),au(ex(i,'biz')))end
if n>42 then l.nb=l.nb-i;return ah(d(-12467),au(i))end
n=ex(i*24//10,'biz')l.nb=l.nb+n-i
return ah(d(-12468),au(n),au(n-i))elseif g==11 then
if l.ev==v then return d(-12469)end
if not ax(9,180)then return end
l.ev=v
return ah(d(-12470),au(ex(7*R,'biz')))elseif g==12 then l.ban=v+28
elseif g==15 then
if not ax(20,240)then return end
l.lm,l.ms=v,{t=c.id,p=v*31+c.id,r=(55+l.rk*15)*R,k=1}
elseif g==16 then
local A=l.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
l.ms=nil
if i==1 then l.en=N(0,l.en-1);return d(-12471)end
return dA(hF:get(7)[i],{ms=A})elseif g==17 then
l.rk,l.oc,l.en=1,c.id,0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=N(0,f.rel-8)end end
elseif g==18 then l.rk=l.rk+1
elseif g==20 then if ax(20,180,true)then a.Echo.push('bg_1',{})end
elseif g==19 then i=hF:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cW(i[4],i[5]))end
end
zOo[74]=function(e,A,aF,aW,g,i)local aZ=cW(g,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,uS(A),20);s.text(h+64,m+34,aF,16)
s.btn(h+r-132,m+9,132,44,aW,aZ)end}end
end
do
local Cy,Cz,G,K,M,Z,a,ac,ag,bj,bk,c6,hO,ky,mx,nJ,qC,tG,tu,vr,y=Sim.coldEnv[7731]()
zOo[75]=function(c,oF)local o,u=y.scan(c),c.emp or 0
if o.jobs==0 then return 0 end
return(u*620+o.prod*u//o.jobs*400+o.trade*u//o.jobs*200)*oF//100
end
zOo[76]=function(j,n)local o=n.c
n.c=nil
local u=nJ[tu[o[1]]]
local b1=bk.capital({nat=j})local pR=a.st.hero and ky(a.Hero.town())if o[1]=='rail'then
local c=a.st.towns[o[4]]local af=c and b1 and K.route(c.id,b1.id,'foot')if af then for B,hT in ipairs(af.legs)do hT[4]=1 end end
K.graph,K.nets=nil,nil
if a.st.tl then for B,h in pairs(a.st.tl)do h.mm=nil end end
if c and pR==j then a.news(c6:get('n_rail')[3],a.st.hero.town,y.pair(c))end
return
end
n.d[o[1]]=a.year()if o[1]=='univ'and b1 then y.build(b1,ag.by.university,true,1)end
if pR==j then a.news(c6:get('n_'..o[1])[3],a.st.hero.town)end
y.touch(b1 or a.st.towns[1])
end
zOo[77]=function(c,u)local ap,ej=qC(c,u)c.bw={u[1],ej,ap//ej+1}y.touch(c)end
zOo[78]=function(c)local z=c.bw[1]c.bw=nil
c.big=c.big or{}c.big[z]=a.year()local u=mx[tG[z]]if u[9]then y.build(c,ag.by[u[9]],true,1)end
local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id then Y.appr=Z(Y.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',c6:get('t_'..z)[3],c.id,y.pair(c))else a.news(c6:get('t_'..z)[3],c.id,y.pair(c))end
y.touch(c)end
zOo[79]=function(bz,lm,e2,c,p,bU)p=p or 10
if lm>=e2 then
a.pay(bz,{c.id,'folk'},e2,'upkeep')if p<10 and bU%4==0 then p=p+1 end
elseif bU%6==0 and p>0 then p=p-1 end
return p
end
zOo[80]=function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
local pR=b and ky(a.Hero.town())local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.cap then
local j=ky(c)local n=ac(j)bk.stateAcc(c)n.li,n.lo,n.i,n.o=n.i,n.o,0,0
local cf,wl=n.r,hO()-(n.e or 0)local u,ap,ej,V=vr(j,n)if wl>0 then n.r,n.e=M(30,n.r+wl),hO()elseif c.state<0 or n.lo>n.li and c.state<n.li*100 then n.r=M(30,n.r+1)elseif n.r>2 and c.state>n.li*200 and not(u and c.state>=ap)then n.r=n.r-1 end
if n.r~=cf and pR==j then
a.news(c6:get(n.r>cf and(wl>0 and'times'or'up')or'down'),b.town,K.NATIONS[(j+q.seed)%#K.NATIONS+1],n.r)end
if not n.c and u and c.state>=ap then
n.c={u[1],ej,ap//ej+1,V and V.id or c.id}if pR==j then
local ab=a.lower(G(c6:get('n_'..u[1])[1]))..(V and' — '..y.name(V)or'')
a.news(c6:get('start'),b.town,K.NATIONS[(j+q.seed)%#K.NATIONS+1],ab)end
end
end
if not c.bw and not(Y and Y.c==c.id)and bj(q.seed,c.id,a.year(),9702)%3==0 then
for B,u in ipairs(mx)do
if not Cz(c,u)then
local ap=qC(c,u)if c.gov>=ap*3//2 then Cy(c,u)end
break
end
end
end
end
end
end
do
local G,N,Z,a,aM,ag,b9,bz,d,hJ,ll,lm,op,ql,s,vT,y=Sim.coldEnv[7732]()
zOo[81]=function(c)local q=a.st
q.crews=q.crews or{}local P=q.crews[c.id]if not P then
P={}for p=1,4 do
local n=a.hash(q.seed,c.id,p,401)local g=p<=2 and 1 or p-1
local v=2+n%9
local oh=n//7%10
P[p]={n=n//11%12+1,s=n//13%12+1,k=g,h=oh,d=v,l=v*(aM:get(g)[6]+(9-oh)*3)//100,x=v*aM:get(g)[7]*(10-oh)//1000}
end
q.crews[c.id]=P
end
return P
end
zOo[82]=function(o)return a.People.name(o)..' · '..G(aM:get(o.k)[1])end
zOo[83]=function(o)local ga=(o.l+2*o.x)*10//N(1,o.d)return a.F(d(-12620),o.d,o.l,o.x)
..(o.d<3 and d(-12621)or ga<=2 and d(-12622)or ga<=6 and d(-12623)or d(-12624))end
zOo[84]=function(o,aN,S)return aN*aM:get(o.k)[3]//100*(100-(S and o.cut or 0))//100 end
zOo[85]=function(o,cI,sJ)o.d=o.d+1
if cI then o.l=o.l+1 end
if sJ then o.x=o.x+1 end
o.cut=nil
end
zOo[86]=function(o)return a.rnd(100)<=aM:get(o.k)[6]+(9-o.h)*3 end
zOo[87]=function(o)return a.rnd(1000)<=aM:get(o.k)[7]*(10-o.h)end
zOo[88]=function(c,az)return az=='hero'and a.st.hero.cash or c.gov end
zOo[89]=function(c,az)return az=='hero'and'hero'or{c.id,'gov'}end
zOo[90]=function(c,g,f,k)if y.ownerOf(f)==2 then return not(a.Biz and a.Biz.of(c,k))end
return op(c)and y.ownerOf(f)==1
end
zOo[91]=function(g,o)return N(1,ag.weeks(g)//3)*aM:get(o.k)[5]//100+1 end
zOo[92]=function(c,k,g,j)local f=c.plots[k]local az=y.condOf(f)==0 and y.ownerOf(f)~=2 and op(c)and'gov'or ll(c,g,f)if not az then return end
local o=hJ(c)[j]or hJ(c)[3]local ap=b9.price(o,ql(c,g),az=='hero')if lm(c,az)<ap then a.note(az=='hero'and d(-12627)or d(-12628));return end
if y.condOf(f)>0 and y.stageOf(f)~=2 then y.close(c,k,'razed')end
a.pay(bz(c,az),{c.id,'folk'},ap,'build')if c.rp then c.rp[k]=nil end
local b=a.st.hero
if b.home and b.home.town==c.id and b.home.plot==k then b.home=nil end
local cI=b9.late(o)c.rz=c.rz or{}
c.rz[k]={vT(g,o)+(cI and 1+a.rnd(2)or 0),j,cI,y.ownerOf(f)==2 or nil}local Y=op(c)local ug=g.cat=='care'or g.id=='church'or g.id=='park'if Y and y.ownerOf(f)~=2 then
Y.appr=Z(Y.appr-(ug and 6 or 1),0,100)a.news({'35L','35L'},c.id,y.pair(c),g.name)
end
a.note(a.F(d(-12630),a.People.name(o),vT(g,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
zOo[93]=function(e,c,aN,dV,HC,az)
for j,o in ipairs(hJ(c))do
e[#e+1]={'b',(dV==j and'[x]  'or'[  ]  ')..b9.crewName(o),function()HC(j)end,a.money(b9.price(o,aN,az=='hero'))}e[#e+1]={'s',G(aM:get(o.k)[2])..' '..b9.fame(o)..(az=='hero'and o.cut and a.F(d(-12643),o.cut)or'')}
end
local o=hJ(c)[dV]if o then e[#e+1]={'b',a.F(d(-12644),a.People.name(o)),function()s.go('crew',{t=c.id,n=dV})end}end
end
end
do
local a,ji=Sim.coldEnv[7733]()
zOo[94]=function()local q=a.st
if not q or not q.hero then return end
local Aj,cn=q.lpx or 10000,q.lwx or 10000
local f,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=f,r
local ur,uu=(f-Aj)*1000//Aj,(r-cn)*1000//cn
if ur>=30 or ur<=-10 then
a.news({'36C','36C'},0,ji.pct(ur),ji.pct(uu))
end
end
end
do
local a,b3,bE,c5,d,pj=Sim.coldEnv[7734]()
zOo[95]=function(z,f)local b=a.st.hero
b.keeps=b.keeps or{}if b.keeps[z]then return end
b.keeps[z]={day=a.st.day,town=b.town,status=1,gen=0,who=f and{n=f.n,s=f.s,f=f.f,name=f.name}or nil}
a.news({'36a','36a'},0,b3[z])end
zOo[96]=function(aH,b)b.books=aH.books
for k,n in pairs(aH.keeps or{})do
if n.status==1 then
b.keeps=b.keeps or{}b.keeps[k]={day=n.day,town=n.town,status=1,gen=n.gen+1,who=n.who}
end
end
end
zOo[97]=function(b,z)local n=b.keeps and b.keeps[z]return n and n.status==1 and n
end
zOo[98]=function(b,f)for B,p in ipairs(b.pp)do if f==p and f.town==b.town then return true end end
end
zOo[99]=function(b,c,k,h)if not h or not pj(b,h.id)then return d(-12710)end
if h.to then
if not bE(b,h.to)then return d(-12711)end
elseif c.biz<c5(h.id)then return d(-12712)end
end
end
Sim.ov=zOo error('',0)
