local zOo={}
do
local E,G,J,M,P,S,W,Z,a,a3,a8,aI,aQ,ab,ai,aj,ak,aq,bD,bs,cU,d,dv,hY,s,y,yj=Sim.coldEnv[7726]()
zOo[1]=function(i,BS,i2,zF)local c=a.st.towns[BS]local f={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=BS,rel=i2,met=Z(),last=Z(),lent=0,home=0,work=0,dr={zF[1],zF[2]}}
local k,A=0,0
for j=1,#c.plots do
if y.isOpen(c,j)then
local g=y.at(c,j)if g.cap>0 then k=k+1;if ai(k)==1 then f.home=j end end
if g.jobs>0 then A=A+1;if ai(A)==1 then f.work=j end end
end
end
if ab.add(f,true)then return ab.name(f)end
end
zOo[2]=function(v)return W(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
zOo[3]=function(v)local F,fv,b,gJ={},true,S(),ak:get(42)for B,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local g,k,w,aH=o[1],o[2],0,nil
if g=='fund'then w,k=v.fund,k*40
elseif g=='fame'then aH=v.home;w=P(0,b.fame and b.fame[aH]or 0)elseif g=='pals'then for B,f in ipairs(b.pp)do if not f.kin and(f.rel or 0)>=35 then w=w+1 end end
elseif g=='craft'then for B,p in pairs(b.crafts or{})do w=P(w,p//100)end
elseif g=='fight'then w=a.Body.craft(24)elseif g=='wins'then w=a.st.mil and a.st.mil.rw or 0
elseif g=='seen'then
for B in pairs(b.seen)do w=w+1 end
k=M(k,P(2,#a.st.towns*k//18))elseif g=='fit'then w=b.health
elseif g=='days'then w=M(k,Z()-v.since)else aH=g=='here'and v.c or v.home;w=b.town==aH and not a.st.way and 1 or 0 end
F[#F+1]={G(gJ[g])..(aH and y.name(a.st.towns[aH])or''),w,k,g=='fund'}if w<k then fv=false end
end
return F,fv
end
zOo[4]=function(cD,h,m)
local H,b,bC,q=dv(),S(),Z(),a.st
local v,D,l=H.d,H.o,H.z
local aG=not m and(cD==4 and h*60+60 or cD==11 and 240-h*60)if aG and(b.jail or b.army or q.way)then return d(-9642)end
if aG and q.min+aG>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cD==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bD(h~=2 and ai(2)==1),home=b.town,c=b.town,since=bC,rest=0,did=-99}if h==2 then aI(15)end
bs(4,ak:get(h).t)elseif cD==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})bs(5,r.t)H.d,H.free=nil,bC+336
elseif cD==3 and v then
h=M(h,b.cash)if h<=0 then return d(-10634)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cD==4 and v and bC>=v.rest and bC-v.did>=10 and v.pr<100 then
local t=h*8+2
if b.energy<t+6 then return d(-1703)end
q.min,v.did=q.min+(aG or 0),bC
E.fx({energy=-t})if h==1 then v.pr=M(100,v.pr+12);return d(-10635)end
if ai(100)<=a8(v)then v.pr=M(100,v.pr+30);v.q=M(100,v.q+1);return d(-10636)end
v.pr=P(0,v.pr-4)E.fx({mood=-6})return d(-10637)elseif cD==5 and v and v.pr>=100 and bC>=v.rest and aj.waiting()==0 and select(2,yj(v))then
local f=v.p
v.need=0
for B,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aQ(2+v.k*4+v.ch,{f=f.f,n=f.n,s=f.s,age=f.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cD==14 then s.go(h,m)elseif cD==15 then
local O,bn={},J.natOf(q.towns[v.c])for B,c in ipairs(q.towns)do if c.id~=v.c and J.natOf(c)==bn and not(q.tl and q.tl[c.id]or{}).gone then O[#O+1]=c.id end end
if O[1]then v.c=O[ai(#O)]end
elseif cD==16 then
r=ak:get(42+D.k)local as=42+hY(r)*45//100
D.did,D.pr=bC,D.pr+h
if m<0 or D.q<as then D.q=W(D.q+(m<0 and m or M(m,as-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,bC+1 end
elseif cD==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cD==7 then H.o={inc=D.inc,left=D.left}elseif cD==8 then h.auto=not h.auto or nil
elseif cD==9 then
r=ak:get(42+h)if D.k and not D.fin or hY(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hY(r)//8,inc=D.inc,left=D.left}
bs(6,r.t)elseif cD==11 and D.k and not D.fin and not D.turn and bC-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=a3(2,6,400),D.q
if h==3 and b.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and b.energy<20 then return d(-10638)end
q.min=q.min+aG
if h==3 then
a.pay('hero',{b.town,'folk'},k,'dream')D.did,D.q=bC,M(100,p+4)return(p>=70 and d(-10639)or p>=48 and d(-10640)
or d(-10641))..d(-10642)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hY(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aI(16,5+k//34,p and 2 or 0)return p and d(-10643)or d(-10644)
end
p=ai(100)<=62-k//3
aI(16,10+k//25,p and-2 or 0)return p and d(-10645)or d(-10646)elseif cD==12 and v then
local ea=M(v.need or 0,v.fund)
if ea>0 then a.pay('world',{v.home,'biz'},ea,'dream')end
v.fund,v.need=v.fund-ea,nil
if v.ch>=4 then aI(13);return d(-10647)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,bC+(r.last and 200+ai(250)or 450+ai(600)),bC
if v.k==2 then aI(15)end
return d(-10648)..G(r.ch[v.ch][1])..d(-10649)elseif cD==13 and v then
local u,g,x,f=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,b.fame or{},v.p
local c=a.st.towns[v.home]v.st,v.e,b.fame=u,bC,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
bs(10-u,r.t)if u>1 then
if g~=2 and g~=4 then x[c.id]=(x[c.id]or 0)+(g==3 and 15 or 20)*(u-1)end
if g==3 and u==3 then aq({gain=1},{v=24000})end
if g==2 then cU(f,v.c,45*(u-1),ak:get(76)[10])end
if g==4 and not(b.home and b.home.own and b.home.town==c.id)then
for j=1,#c.plots do
local ew,p=y.at(c,j)if ew and ew.cap>0 and ew.cap<=8 and y.isOpen(c,j)and y.ownerOf(p)==0 then
a.st.outside=a.st.outside+y.numOf(p)c.plots[j]=y.setCond((p&~(255<<8))|2<<16,8)y.touch(c)b.home={town=c.id,plot=j,own=true}
break
end
end
end
end
aQ(u==1 and 38 or 39,{f=f.f,n=f.n,s=f.s,age=f.age,g=u,id=g})end
end
zOo[5]=function()
local H=a.st.dr
if not H then return end
local az,v,D,h={},H.d,H.o,H.z
if v and not v.st then az[1]=a.F(d(-10650),G(ak:get(v.k).t))end
if D.k and not D.fin then az[#az+1]=a.F(d(-10651),G(ak:get(42+D.k).t))end
if h.k and not h.fin then az[#az+1]=a.F(d(-10652),G(ak:get(53+h.k).t))end
return az[1]and table.concat(az,', ')or nil
end
zOo[6]=function(u,h,m,bz,l,j1)s.round(h,m+4,16,16,3)if bz then for g=0,1 do u:polyline({h+3,m+12+g,h+7,m+16+g,h+13,m+7+g})end end;(j1 and s.bold or s.text)(h+26,m,l,19)end
zOo[7]=function(c,h,nf,cD,i)return s.screens.ask({c,h,nf,function()aI(cD,i)end})end
zOo[8]=function(e,f)if f.dr then e[#e+1]={'s',a.cap(G(f.dr))}end end
end
do
local Hg,R,S,W,a,aQ,ai,d,hH,kA,y=Sim.coldEnv[7727]()
zOo[9]=function(f)return W(S().cash//100*f[1],f[2]*R,(f[3]or 60000)*R)end
zOo[10]=function(g)if not g:find('^bg_[123]$')then return g end
local al,_
for h in(g=='bg_1'and' b c d e f g 'or' b c d e f '):gmatch('(%l?) ')do
local w=((a.st.pgs or{})[g..h]or 0)+ai(1000)/1000
if not _ or w<_ then al,_=g..h,w end
end
a.fresh(al,0,true)return al
end
zOo[11]=function(q)local H=q.ech
if H and H.sown then H.sown['ec_-']=nil end
local cx=H and H.due or{}for j=#cx,1,-1 do if cx[j].k=='ec_-'then table.remove(cx,j)end end
local p=q.scenes or{}for j=#p,1,-1 do
if p[j].id=='echo'and p[j].a.k=='ec_-'then table.remove(p,j)end
end
end
zOo[12]=function()local H=a.st.ech
return H and(H.lend and d(-12040)..a.money(H.lend.v)or H.w and d(-12041))or nil
end
zOo[13]=function(c,j)local m=kA(c,j)local e=a.st and hH()[6]or 100
if m>0 and e~=100 and y.at(c,j).cap==0 then m=m*e//100 end
return m
end
zOo[14]=function(bT)
local A=a.st and bT and hH()[10]:match(bT..' (%-?%d+)')return Hg(bT)+(A and tonumber(A)or 0)end
zOo[15]=function()local L={}for g in('soup glove twin tip menu bow fish forks cake cooks purr best ice poet bill waltz'):gmatch('%a+')do if a.fresh('lx'..g,6)then L[#L+1]=g end end
local g=L[1]and L[ai(#L)]
if g and aQ('lx_'..g,{})then a.fresh('lx'..g,0,true)end
end
end
do
local Di,E,M,S,W,_,a,aC,aw,b8,bI,bL,bc,bg,c6,cH,cU,cc,d,d2,dK,e6,eE,f9,iP,jG,kT,l7,qI=Sim.coldEnv[7728]()
zOo[16]=function(k)return function(B,l)return a.st.day-l.day>=k end end
zOo[17]=function(p)local i=a.People.full(p);return{i[1]:match('^%S+'),i[2]:match('^%S+')}end
zOo[18]=function()return a.st.fam and a.st.fam.kids or{}end
zOo[19]=function()return a.st.fam and a.st.fam.gk or{}end
zOo[20]=function()for j,g in ipairs(dK())do local i=a.Family.age(g);if i>=10 and i<=17 and not g.away then return j end end end
zOo[21]=function()for j,u in ipairs(iP())do local i=a.Family.age(u);if i>=5 and i<=13 then return j end end end
zOo[22]=function(p,k)if p then p.bond=W((p.bond or 40)+k,0,100)end end
zOo[23]=function(k)for B,p in ipairs(S().pp)do if p.rel>=50 then p.rel=M(100,p.rel+k)end end end
zOo[24]=function()return{t={'2yF','2yF'},{x={'2yG',
'2yG'},o={{{'2yH','2yH'},function(f,l)l.n=1;aw(f,6)end},
{{'2yI','2yI'},function(f,l)l.n=2;aw(f,8)end}},start=function(l,aR)l.cid=cc(aR,2)end,aim={'2yJ','2yJ'},done=function(f,l)return _(l.cid)end},
{x={'2yK','2yK'},
xs={[2]={'2yL','2yL'}},
o={{{'2yM','2yM'},function(f,l)l.n=3;cU('Игнат','Ignatius',d(-12055),l.cid,64);aw(f,16)end},{{'2yO','2yO'},function(f,l)l.n=4;cU('Игнат','Ignatius',d(-12055),l.cid,56);d2(8)end},
{{'2yP','2yP'},function(f,l)l.n=5 end}},aim={'2yQ','2yQ'},days=84,done=f9(84)},{x={'2yR',
'2yR'},xs={[4]={'2yS',
'2yS'},[5]={'2yT',
'2yT'}},o={{{'2yU','2yU'},function(f)aw(f,26)end},
{{'2yV','2yV'},function(f,l)kT(6);aw(f,20);bg(l.cid,5)end}}}}end
zOo[25]=function()return{t={'2yW','2yW'},{x={'2yX',
'2yX'},start=function(l)l.k=e6();local g=dK()[l.k];if g then l.nm,l.f=b8({f=g.f,n=g.n,s=1}),g.f and true or nil end end,
o={{{'0ta','0ta'},function(f,l)l.n=1;c6(dK()[l.k],5)end},{{'2yY','2yY'},function(f,l)l.n=2;c6(dK()[l.k],7);aw(f,4)end}},aim={'2yZ','2yZ'},days=56,done=f9(56)},
{x={'2ya','2ya'},
xs={[2]={'2yb','2yb'}},
o={{{'2yc','2yc'},function(f,l)if not aC(f,10)then return false end;l.n=1;c6(dK()[l.k],14);aw(f,8)end},{{'2yd','2yd'},function(f,l)l.n=2;c6(dK()[l.k],10);aw(f,10)end},
{{'2ye','2ye'},function(f,l)l.n=3;c6(dK()[l.k],-18);cH({mood=-6})end}},aim={'2yf','2yf'},days=168,done=f9(168)},{x={'2yg',
'2yg'},xs={[3]={'2yh',
'2yh'}},o={{{'2yi','2yi'},function(f,l)c6(dK()[l.k],16);aw(f,24)end},
{{'2yj','2yj'},function(f,l)c6(dK()[l.k],12);aw(f,20)end}}}}end
zOo[26]=function()return{t={'1GT','1GT'},{x={'2yk',
'2yk'},o={{{'2yl','2yl'},function(f,l)l.n=1;aw(f,4)end},
{{'2ym','2ym'},function(f,l)l.n=2;d2(12)end},{{'2yn','2yn'},function(f,l)l.n=3;aw(f,6);a.note(d(-12082))end}},
start=bc,aim={'2yp','2yp'},weeks=10,done=function(f,l)return eE(f,l,10)end},{x={'2yq','2yq'},
o={{mark='loyal',{'2yr','2yr'},function(f,l)l.n=1;cU('Лёва','Leo',d(-12086),l.cid,70);cH({mood=6})end},{mark='honest',{'2yt','2yt'},function(f,l)l.n=2;cU('Лёва','Leo',d(-12086),l.cid,48);f.hasRec=true end},
{{'2yu','2yu'},function(f,l)l.n=3;cH({mood=-8})end}},aim={'2yv','2yv'},weeks=8,done=function(f,l)return eE(f,l,8)end},{x={'2yw',
'2yw'},xs={[3]={'2yx',
'2yx'}},o={{{'2yy','2yy'},function(f)aw(f,26)end},
{{'2yz','2yz'},function(f)kT(6);aw(f,20)end}}}}end
zOo[27]=function()return{t={'2U2','2U2'},{x={'2y+',
'2y+'},o={{{'2y-','2y-'},function(f)aw(f,4)end},
{{'2z0','2z0'},function(f)d2(4)end}},start=bc,aim={'2z1','2z1'},done=function()local p=S().home;return p and p.own end},{x={'2z2',
'2z2'},o={{{'2z3','2z3'},function(f)aw(f,30)end},
{{'2z4','2z4'},function(f)kT(10);aw(f,22)end}}}}end
zOo[28]=function()return{t={'2z5','2z5'},{x={'2z6',
'2z6'},o={{{'2z7','2z7'}},{{'2z8','2z8'},function(f)aw(f,6);a.note(d(-12105))end}},
start=function(l,aR)l.cid=cc(aR,3)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},{x={'2zA',
'2zA'},
o={{mark='honest',{'2zB','2zB'},function(f,l)if not aC(f,12)then return false end;l.n=1;cU('Фаина','Faina',d(-12108),l.cid,66,true);aw(f,12)end},{{'2zD','2zD'},function(f,l)l.n=2;cU('Фаина','Faina',d(-12108),l.cid,54,true);aw(f,14)end}},
aim={'2zE','2zE'},days=56,done=f9(56)},{x={'2zF','2zF'},
xs={[2]={'2zG','2zG'}},
o={{{'2zH','2zH'},function(f)aw(f,26)end},{{'2zI','2zI'},function(f)kT(8);aw(f,20)end}}}}end
zOo[29]=function()return{t={'2zJ','2zJ'},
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
start=function(l,aR)local b=S();l.o=b.origin;l.cid=b.cid0 and b.cid0~=aR and b.cid0 or cc(aR,2)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},{x={'2zg','2zg'},
xo={{'2zh','2zh'},
{'2zi','2zi'},
{'2zj','2zj'},
{'2zk','2zk'},
{'2zl','2zl'},
{'2zm','2zm'},
{'2zn','2zn'},
{'2zo','2zo'},
{'2zp','2zp'},
{'2zq','2zq'},
{'2zr','2zr'},
{'2zs','2zs'},
{'2zt','2zt'},
{'2zu','2zu'},
{'2zv','2zv'},
{'2zw','2zw'},
{'2zx','2zx'},
{'2zy','2zy'},
},o={{mark='honest',{'2zz','2zz'},function(f,l)bg(l.cid,10);aw(f,26)end},{{'2z+','2z+'},function(f)kT(5);aw(f,26)end},{{'2z-','2z-'},function(f)d2(6);f.hasRec=true;aw(f,18)end}}}}end
zOo[30]=function()return{t={'2+0','2+0'},{x={'2+1',
'2+1'},o={{mark='kind',{'2+2','2+2'},function(f,l)l.n=1;aw(f,6)end},
{{'2+3','2+3'},function(f,l)l.n=2 end},{ends=true,{'0Mh','0Mh'},function(f)cH({mood=-6});a.note(d(-12164))end}},
start=bc,aim={'2+5','2+5'},days=84,done=f9(84)},{x={'2+6','2+6'},
xs={[2]={'2+7','2+7'}},
o={{mark='modest',{'2+8','2+8'},function(f,l)l.n=1;aw(f,14)end},{{'2+9','2+9'},function(f,l)l.n=2;d2(6)end},{{'2+A','2+A'},function(f,l)l.n=3;cH({energy=-15});aw(f,10)end}},
aim={'2+B','2+B'},days=168,done=f9(168)},{x={'2+C','2+C'},
xs={[2]={'2+D','2+D'}},
o={{mark='modest',{'2+E','2+E'},function(f,l)cU('Зоя','Zoya',d(-12175),l.cid,82,true);bg(l.cid,12);aw(f,26)end},{{'2+G','2+G'},function(f,l)cU('Зоя','Zoya',d(-12175),l.cid,70,true);f.cash=f.cash+25;aw(f,18)end}}}}end
zOo[31]=function()return{t={'2+H','2+H'},{x={'2+I',
'2+I'},o={{{'2+J','2+J'}},
{{'2+K','2+K'},function(f)aw(f,6);a.note(d(-12181))end}},start=function(l,aR)l.cid=cc(aR,3)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},
{x={'2+M','2+M'},
o={{{'2+N','2+N'},function(f,l)l.n=1;aw(f,12)end},{{'2+O','2+O'},function(f,l)l.n=2;d2(14)end},{{'1Uq','1Uq'},function(f,l)l.n=3;aw(f,6)end}},
aim={'2+P','2+P'},days=84,done=f9(84)},{x={'2+Q','2+Q'},
xs={{'2+R','2+R'},
{'2+S','2+S'}},
o={{{'2+T','2+T'},function(f)aw(f,30)end},{{'2+U','2+U'},function(f)bg(S().town,6);aw(f,22)end}}}}end
zOo[32]=function()return{t={'2+V','2+V'},
{x={'2+W','2+W'},
o={{{'2+X','2+X'},function(f,l)if not aC(f,5)then return false end;l.n=1 end},{mark='greedy',{'2+Y','2+Y'},function(f,l)l.n=2;f.cash=f.cash+20;bg(l.cid,-5)end},{{'2+Z','2+Z'},function(f,l)l.n=3;aw(f,4)end}},
start=bc,aim={'2+a','2+a'},days=84,done=f9(84)},{x={'2+b',
'2+b'},xs={{'2+c',
'2+c'},{'2+d',
'2+d'}},o={{mark='generous',{'2+e','2+e'},function(f,l)l.n=1;cU('Дарья','Daria',d(-12201),l.cid,64,true);bg(l.cid,12)end},
{mark='honest',{'2+g','2+g'},function(f,l)l.n=2;cU('Дарья','Daria',d(-12201),l.cid,56,true);aw(f,14)end},{{'2+h','2+h'},function(f,l)l.n=3;cH({mood=-5})end}},
aim={'2+i','2+i'},days=168,done=f9(168)},{x={'2+j','2+j'},
xs={[2]={'2+k','2+k'},
[3]={'2+l','2+l'}},
o={{{'2+m','2+m'},function(f,l)kT(6);aw(f,26)end},{{'2+n','2+n'},function(f,l)bg(l.cid,14);aw(f,20)end}}}}end
zOo[33]=function()return{t={'2+o','2+o'},
{x={'2+p','2+p'},
o={{{'2+q','2+q'},function(f)aw(f,6)end},{{'2+r','2+r'},function(f)a.note(d(-12214))end}},
start=bc,aim={'2+t','2+t'},days=28,done=f9(28)},{x={'2+u',
'2+u'},o={{{'2+v','2+v'},function(f,l)l.n=1;cU('Лука','Luke',d(-12218),l.cid,58);aw(f,14)end},
{{'2+x','2+x'},function(f,l)l.n=2;aw(f,12)end},{mark='diligent',{'2+y','2+y'},function(f,l)l.n=3;d2(8);bg(l.cid,5)end}},aim={'2+z','2+z'},days=56,done=f9(56)},
{x={'2++','2++'},xs={[3]={'2+-',
'2+-'}},o={{{'2-0','2-0'},function(f)cH({health=16});aw(f,20)end},
{{'2-1','2-1'},function(f)cH({health=10});aw(f,26)end}}}}end
zOo[34]=function()return{t={'2-2','2-2'},{x={'2-3',
'2-3'},o={{{'2-4','2-4'},function(f)aw(f,8)end},
{{'2-5','2-5'},function(f,l)l.n=1;aw(f,8)end}},start=function(l,aR)l.home=aR;l.cid=cc(aR,5)end,aim={'0Jx','0Jx'},done=function(f,l)return _(l.cid)end},
{x={'2-6','2-6'},
o={{{'2-7','2-7'},function(f,l)cU('Ефим','Yefim',d(-12232),l.cid,60);aw(f,24)end},{{'2-9','2-9'},function(f,l)bg(l.cid,10);aw(f,20)end}},
aim={'2-A','2-A'},done=function(f,l)return _(l.home)or a.st.day-l.day>=168 end},{x={'2-B','2-B'},
o={{{'2-C','2-C'},function(f)aw(f,30)end},{{'2-D','2-D'},function(f)for B,p in ipairs(iP())do c6(p,10)end;kT(4);aw(f,26)end}}}}end
zOo[35]=function()return{t={'2-E','2-E'},
{x={'2-F','2-F'},
o={{{'2-G','2-G'},function(f,l)l.n=1 end},{{'2-H','2-H'},function(f,l)l.n=2;aw(f,6)end},{{'2-I','2-I'},function(f,l)l.n=3 end}},
start=bc,aim={'2-J','2-J'},days=56,done=f9(56)},{x={'2-K','2-K'},
xs={[2]={'2-L','2-L'},[3]={'2-M','2-M'}},
o={{mark='honest',{'2-N','2-N'},function(f,l)l.n=1;aw(f,8)end},{{'2-O','2-O'},function(f,l)l.n=2;aw(f,10)end},{{'2-P','2-P'},function(f,l)l.n=3;cH({mood=-4})end}},
aim={'2-Q','2-Q'},days=84,done=f9(84)},{x={'2-R','2-R'},
xs={[2]={'2-S','2-S'},
[3]={'2-T','2-T'}},
o={{{'2-U','2-U'},function(f)for B,g in ipairs(dK())do c6(g,5)end;aw(f,28)end},{{'2-V','2-V'},function(f)bg(S().town,16);aw(f,22)end}}}}end
zOo[36]=function()return{t={'2-W','2-W'},{x={'2-X','2-X'},
o={{{'2-Y','2-Y'},function(f,l)l.n=1;cH({energy=-8});aw(f,10)end},{{'2-Z','2-Z'},function(f,l)l.n=2;cH({energy=-8});bg(l.cid,8)end}},start=bc,aim={'2-a','2-a'},days=168,done=f9(168)},
{x={'2-b','2-b'},
xs={[2]={'2-c','2-c'}},
o={{{'2-d','2-d'},function(f)cH({energy=-8});aw(f,10)end},{{'2-e','2-e'},function(f)aw(f,14)end}},aim={'2-f','2-f'},days=336,done=f9(336)},
{x={'2-g','2-g'},
o={{{'2-h','2-h'},function(f)for B,p in ipairs(iP())do c6(p,8)end;bg(S().town,6);aw(f,28)end},{{'2-i','2-i'},function(f)cH({health=5});aw(f,28)end}}}}end
zOo[37]=function()return{t={'2-j','2-j'},{x={'2-k','2-k'},
o={{{'2-l','2-l'},function(f,l)l.n=1 end},{{'2-m','2-m'},function(f,l)l.n=2 end}},start=bc,aim={'2-n','2-n'},days=28,done=f9(28)},{x={'2-o',
'2-o'},xs={[2]={'2-p',
'2-p'}},o={{{'2-q','2-q'},function(f)kT(8);for B,g in ipairs(dK())do c6(g,8)end;aw(f,14)end},
{mark='generous',{'2-r','2-r'},function(f,l)bg(l.cid,8);for B,g in ipairs(dK())do c6(g,6)end;aw(f,16)end},{{'2-s','2-s'},function(f)f.cash=f.cash+30 end}},
aim={'2zE','2zE'},days=56,done=f9(56)},{x={'2-t','2-t'},
o={{{'2-u','2-u'},function(f)kT(6);aw(f,28)end},{{'2-v','2-v'},function(f)aw(f,22);f.hasRec=true end}}}}end
zOo[38]=function()return{t={'2-w','2-w'},{x={'2-x',
'2-x'},start=function(l,aR)l.cid=aR;l.k=jG();local u=iP()[l.k];if u then l.nm,l.f=b8({f=u.f,n=u.n,s=1}),u.f and true or nil end end,
o={{{'2-y','2-y'},function(f,l)l.n=1;c6(iP()[l.k],8);aw(f,10)end},{{'2-z','2-z'},function(f,l)l.n=2;cH({energy=-8});c6(iP()[l.k],12);aw(f,12)end},
{{'2-+','2-+'},function(f,l)l.n=3;c6(iP()[l.k],2)end}},aim={'2--','2--'},days=28,done=f9(28)},{x={'300',
'300'},o={{{'301','301'},function(f,l)l.n=1;cH({energy=-12,health=-1});c6(iP()[l.k],14);aw(f,16)end},
{{'302','302'},function(f,l)l.n=2;c6(iP()[l.k],12);aw(f,12)end},{mark='honest',{'303','303'},function(f,l)l.n=3;c6(iP()[l.k],8);aw(f,8)end}},
aim={'304','304'},days=28,done=f9(28)},{x={'305','305'},
xs={[3]={'306','306'}},
o={{{'307','307'},function(f,l)c6(iP()[l.k],6);aw(f,30)end},{{'308','308'},function(f,l)c6(iP()[l.k],12);aw(f,24)end}}}}end
zOo[39]=function(Q)for B,i in ipairs(a.Self.assets())do if i[1]==Q then return true end end end
zOo[40]=function(b)for B,p in ipairs(b.pp)do if p.kin==2 then return false end end return true end
zOo[41]=function(b)return#dK()>0 or b.cash+b.bank>400000 end
zOo[42]=function(a5)local k=0;for j,i in ipairs(qI)do if a5>=i then k=j end end return k end
zOo[43]=function(b,z)for B,w in ipairs(b.tales or{})do if w==z then return true end end end
zOo[44]=function(b,k)if k==3 and b.origin and not l7(b,'past')then return'past'end
local L={}for B,t in ipairs(Di[(k+1)//2])do
if not l7(b,t[1])and t[2](b)then for B=1,t[3]or 1 do L[#L+1]=t[1]end end
end
return L[1]and L[a.rnd(#L)]end
zOo[45]=function()local q,b=a.st,S()local a5=E.age()local k=a5>=qI[1]and bL.turn(a5)or 0
if k<=(b.turn or 0)or q.day-b.day0<336 then return false end
local l=q.story
local D=bL.ORIGINS[b.origin or 0]if l and D and D.story==l.id then b.cid0=l.cid2 or l.cid end
if l and not l.ended then
if not l.off and a5<qI[k]+2 then return false end
if not q.tale then q.tale=l end
end
b.turn=k
local z=bI(b,k)if not z then return false end
b.tales=b.tales or{};b.tales[#b.tales+1]=z
bL.start(z,b.town)a.news({'309','309'},0,a5,bL.def().t)
return true
end
end
do
local DH,E,G,M,P,R,W,a,aC,ah,ai,aj,au,ax,b2,bh,cV,cj,d,d4,dt,eq,fi,hc,hz,iw,jq,lR,nM,p,pO,pc,q,ra,s,uG,w2=Sim.coldEnv[7729]()
zOo[46]=function()local k=0;for B,A in ipairs(q().g)do k=k+A.s end;return k end
zOo[47]=function()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
zOo[48]=function(c)local f=a.Town.pop(c);return f>=3000 and 3 or f>=800 and 2 or 1 end
zOo[49]=function(k,Q,z)local bx='world'if Q then z=z or E.town().id;bx={z,Q};k=M(k,P(0,a.st.towns[z][Q]))end
if k<=0 then return 0 end
aC(bx,'hero',k,'crime')
return k
end
zOo[50]=function(bN,...)a.Press.note('case',bN,0,...)end
zOo[51]=function(Q,ad,N)return ai(100)<=60+(ad or 0)and a.Law.crime(Q,E.town().id,N or 0)end
zOo[52]=function(k)local b=a.st.hero;E.fx({health=-M(k,P(0,b.health-6))},'violence')end
zOo[53]=function(bN,...)local b=a.st.hero
if type(bN)=='table'then pc(bN,...)end
b.hurt,b.health={violence=999},0
E.die()end
zOo[54]=function(t,aG,pR)
local b,l,lf=a.st.hero,q(),a.st
local am=(b.jail or b.army)and d(-12449)or t>0 and b.energy<t+8 and d(-12450)or pR and l.l==lf.day and d(-12451)
or lf.min+aG>a.DAY and d(-466)if am then a.note(am);return end
lf.min,b.energy=lf.min+aG,b.energy-(t>0 and E.tire(t)or 0)if pR then l.l=lf.day end
return true
end
zOo[55]=function(D,i,h)
local l,z=q(),E.town().id
if D.lose then h=b2(D.lose=='m'and i.m or D.lose*R)end
if D.buy then b2(D.buy*R,'biz')end
if D.get then h=eq(D.get=='m'and h or ai(D.get)*R,'folk')end
if D.gm then h=eq(i.m,'folk')end
if D.lp then h=b2(a.st.hero.cash*D.lp//100+ai(6)*R)end
if D.gt then h=eq((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*R,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=eq(i.ms.r*D.rw//100,'biz',i.ms.t);l.en=l.en+1 end
if D.ms then l.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then jq(D.hurt+ai(D.hr or 1)-1)end
if D.nm then l.r=W(l.r+D.nm,0,100)end
if D.ht then lR(D.ht)end
if D.set then l[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for B,A in ipairs(l.g)do A.l=A.l+D.gl end end
if D.kl then l.k=l.k+1;if i.bs then l.dd[z]=(l.dd[z]or 0)+1 end end
if D.tf then
local w=W((l.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)l.tf[z]=w>0 and w or nil
if w>=100 and not l.crown then l.crown=true;pc({'32a','32a'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=pO(),DH[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(w2:get(3)[r>=45 and 2 or 1])or''return dt(w2:get(D.mug),i)end
if D.die then return hc(D.die,au(h or 0),i.bs)end
local m=D.try
if m then
local g=m[2]m=g=='r'and(l.r>=m[1]and 100 or 0)or g=='p'and m[1]or W(m[1]+(g=='n'and pO()or g=='l'and p(6)*6 or g=='c'and p(5)*8 or g=='g'and ra()
or g=='t'and l.r//3+p(5)*5+p(4)*2 or i[g]or 0),5,95)return dt(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ah(G(i.w==4 and D.sf or D.s),au(h or 0),i.bs)if D.cr and nM(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
zOo[56]=function(i,g)local od=iw:get(i.k).o
if type(od)=='number'then od=iw:get(od).o end
return od[g]end
zOo[57]=function(i)return G(a.vary('sw_'..i.k,iw:get(i.k).x,i))end
zOo[58]=function(c)local k,lf=q().dd[c.id]or 0,a.st.seed
return G(hz:get(1)[bh(lf,c.id*7,731+k)%6+1])..' '..G(hz:get(2)[bh(lf,c.id*11,733+k)%7+1]),12+fi(c)*14+(10-a.Civic.scales(c).safe)*3+bh(lf,c.id,735+k)%15
end
zOo[59]=function(z,w)return w*(6+fi(a.st.towns[z])*11)*(w>=100 and 14 or 10)//1000*R end
zOo[60]=function(g,i)
local l,b,c,v=q(),a.st.hero,E.town(),a.st.day
if g==1 then cj[i//10]=i%10
elseif g==2 then l.pk=i
elseif g==3 then
if not ax(8+i*2,60,1)then return end
return dt(hz:get(8+i),{k=p(3)*9+p(6)*5+l.r//5,c=fi(c)})elseif g==4 then
if not ax(16,90,1)then return end
local r=ai(5)
aj.push('sw3',{k=r,w=r,m=(6+ai(8)+fi(c)*5+(r==2 and 14 or 0))*R})s.go('scene')elseif g==5 then
local e,f=hz:get(4)[l.pk],hz:get(5)[i]if#l.g<l.pk then return d(-12453)..l.pk..'.'end
if l.bd and v-l.bd<30 then return d(-12454).. 30-v+l.bd..'.'end
if not ax(35,240,1)then return end
local w,h=45+p(3)*9+p(6)*5+ai(41)-21-l.pk*5,G(e[1])..'. 'local xP=W((w-20)//15,0,5)l.bd=v
if w>=30 and xP==0 then
lR(6)h=nM('raid_try',10)and d(-12455)or d(-12456)
else
local U=ai(100)<=W(58+ra()-e[3]+pO()//2-f[5]-lR()//4-(w<30 and 34 or 0)+p(6)*3,6,94)lR(25+l.pk*10)if U then
local k=eq(e[2]*f[6]//10*(35+xP*25)//100*(80+ai(40))//100*R//10,l.pk~=2 and'biz'or nil)local da=k*2//(2+#l.g)if k>da then aC('hero',{c.id,'folk'},k-da,'crime')end
l.r=M(100,l.r+6+l.pk*4)for B,A in ipairs(l.g)do A.l,A.s=M(100,A.l+10),M(60,A.s+2)end
h=h..ah(d(-12457),au(k),au(da))else
jq(10+ai(15))h=h..d(-12458)
if ai(2)==1 then h=h..uG(table.remove(l.g,ai(#l.g)))..d(-12459)end
end
if nM('armed',U and 0 or 30)then h=h..d(-12460)end
end
l.pk=nil
pc({'{1}','{1}'},h)
return h
elseif g==6 then
local ji,hs=d4(c)if#l.g<1 and i~=3 then return d(-12461)end
if not ax(28,180,1)then return end
return dt(hz:get(6)[i],{bs=ji,f=ra()+pO()//2+(l.tf[c.id]or 0)//4-hs*(i==3 and 1 or 2)//2})
elseif g==8 then
local o=i.s*2*R
if#l.g>=5 then return d(-12462)end
if l.r<5 then return d(-12463)end
if b.cash<o then return d(-12464)..au(o)..'.'end
b2(o);l.g[#l.g+1]=i
return uG(i)..d(-8572)elseif g==9 then table.remove(l.g,i)elseif g==10 then
i=i*R
if b.cash<i then return d(-12465)end
if not ax(0,30)then return end
aC('hero',{c.id,'biz'},i,'bet')local n=ai(100)if n<=6 then return ah(d(-12466),au(eq(i,'biz')))end
if n>42 then l.nb=l.nb-i;return ah(d(-12467),au(i))end
n=eq(i*24//10,'biz')l.nb=l.nb+n-i
return ah(d(-12468),au(n),au(n-i))elseif g==11 then
if l.ev==v then return d(-12469)end
if not ax(9,180)then return end
l.ev=v
return ah(d(-12470),au(eq(7*R,'biz')))elseif g==12 then l.ban=v+28
elseif g==15 then
if not ax(20,240)then return end
l.lm,l.ms=v,{t=c.id,p=v*31+c.id,r=(55+l.rk*15)*R,k=1}
elseif g==16 then
local A=l.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
l.ms=nil
if i==1 then l.en=P(0,l.en-1);return d(-12471)end
return dt(hz:get(7)[i],{ms=A})elseif g==17 then
l.rk,l.oc,l.en=1,c.id,0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=P(0,f.rel-8)end end
elseif g==18 then l.rk=l.rk+1
elseif g==20 then if ax(20,180,true)then a.Echo.push('bg_1',{})end
elseif g==19 then i=hz:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cV(i[4],i[5]))end
end
zOo[61]=function(e,A,aF,aX,g,i)local a_=cV(g,i)e[#e+1]={'img',62,function(u,h,m,r)a.Face.who(u,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,uG(A),20);s.text(h+64,m+34,aF,16)
s.btn(h+r-132,m+9,132,44,aX,a_)end}end
end
do
local BX,BY,G,J,M,W,a,ac,ag,bh,bj,c3,hH,kn,mj,nt,qf,th,tr,vc,y=Sim.coldEnv[7730]()
zOo[62]=function(c,ol)local o,t=y.scan(c),c.emp or 0
if o.jobs==0 then return 0 end
return(t*620+o.prod*t//o.jobs*400+o.trade*t//o.jobs*200)*ol//100
end
zOo[63]=function(k,n)local o=n.c
n.c=nil
local t=nt[th[o[1]]]
local bY=bj.capital({nat=k})local pv=a.st.hero and kn(a.Hero.town())if o[1]=='rail'then
local c=a.st.towns[o[4]]local af=c and bY and J.route(c.id,bY.id,'foot')if af then for B,hM in ipairs(af.legs)do hM[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for B,h in pairs(a.st.tl)do h.mm=nil end end
if c and pv==k then a.news(c3:get('n_rail')[3],a.st.hero.town,y.pair(c))end
return
end
n.d[o[1]]=a.year()if o[1]=='univ'and bY then y.build(bY,ag.by.university,true,1)end
if pv==k then a.news(c3:get('n_'..o[1])[3],a.st.hero.town)end
y.touch(bY or a.st.towns[1])
end
zOo[64]=function(c,t)local an,eb=qf(c,t)c.bw={t[1],eb,an//eb+1}y.touch(c)end
zOo[65]=function(c)local z=c.bw[1]c.bw=nil
c.big=c.big or{}c.big[z]=a.year()local t=mj[tr[z]]if t[9]then y.build(c,ag.by[t[9]],true,1)end
local Y=a.st.civ and a.st.civ.of
if Y and Y.c==c.id then Y.appr=W(Y.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',c3:get('t_'..z)[3],c.id,y.pair(c))else a.news(c3:get('t_'..z)[3],c.id,y.pair(c))end
y.touch(c)end
zOo[66]=function(bx,k9,fF,c,p,bP)p=p or 10
if k9>=fF then
a.pay(bx,{c.id,'folk'},fF,'upkeep')if p<10 and bP%4==0 then p=p+1 end
elseif bP%6==0 and p>0 then p=p-1 end
return p
end
zOo[67]=function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
local pv=b and kn(a.Hero.town())local Y=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.cap then
local k=kn(c)local n=ac(k)bj.stateAcc(c)n.li,n.lo,n.i,n.o=n.i,n.o,0,0
local bV,v4=n.r,hH()-(n.e or 0)local t,an,eb,_=vc(k,n)if v4>0 then n.r,n.e=M(30,n.r+v4),hH()elseif c.state<0 or n.lo>n.li and c.state<n.li*100 then n.r=M(30,n.r+1)elseif n.r>2 and c.state>n.li*200 and not(t and c.state>=an)then n.r=n.r-1 end
if n.r~=bV and pv==k then
a.news(c3:get(n.r>bV and(v4>0 and'times'or'up')or'down'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],n.r)end
if not n.c and t and c.state>=an then
n.c={t[1],eb,an//eb+1,_ and _.id or c.id}if pv==k then
local aa=a.lower(G(c3:get('n_'..t[1])[1]))..(_ and' — '..y.name(_)or'')
a.news(c3:get('start'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],aa)end
end
end
if not c.bw and not(Y and Y.c==c.id)and bh(q.seed,c.id,a.year(),9702)%3==0 then
for B,t in ipairs(mj)do
if not BY(c,t)then
local an=qf(c,t)if c.gov>=an*3//2 then BX(c,t)end
break
end
end
end
end
end
end
do
local G,P,W,a,aK,ag,b5,bx,d,hD,k7,k9,n8,pZ,s,vD,y=Sim.coldEnv[7731]()
zOo[68]=function(c)local q=a.st
q.crews=q.crews or{}local O=q.crews[c.id]if not O then
O={}for p=1,4 do
local n=a.hash(q.seed,c.id,p,401)local g=p<=2 and 1 or p-1
local v=2+n%9
local nY=n//7%10
O[p]={n=n//11%12+1,s=n//13%12+1,k=g,h=nY,d=v,l=v*(aK:get(g)[6]+(9-nY)*3)//100,x=v*aK:get(g)[7]*(10-nY)//1000}
end
q.crews[c.id]=O
end
return O
end
zOo[69]=function(o)return a.People.name(o)..' · '..G(aK:get(o.k)[1])end
zOo[70]=function(o)local f3=(o.l+2*o.x)*10//P(1,o.d)return a.F(d(-12620),o.d,o.l,o.x)
..(o.d<3 and d(-12621)or f3<=2 and d(-12622)or f3<=6 and d(-12623)or d(-12624))end
zOo[71]=function(o,aL,S)return aL*aK:get(o.k)[3]//100*(100-(S and o.cut or 0))//100 end
zOo[72]=function(o,cI,st)o.d=o.d+1
if cI then o.l=o.l+1 end
if st then o.x=o.x+1 end
o.cut=nil
end
zOo[73]=function(o)return a.rnd(100)<=aK:get(o.k)[6]+(9-o.h)*3 end
zOo[74]=function(o)return a.rnd(1000)<=aK:get(o.k)[7]*(10-o.h)end
zOo[75]=function(c,aB)return aB=='hero'and a.st.hero.cash or c.gov end
zOo[76]=function(c,aB)return aB=='hero'and'hero'or{c.id,'gov'}end
zOo[77]=function(c,g,f,j)if y.ownerOf(f)==2 then return not(a.Biz and a.Biz.of(c,j))end
return n8(c)and y.ownerOf(f)==1
end
zOo[78]=function(g,o)return P(1,ag.weeks(g)//3)*aK:get(o.k)[5]//100+1 end
zOo[79]=function(c,j,g,k)local f=c.plots[j]local aB=y.condOf(f)==0 and y.ownerOf(f)~=2 and n8(c)and'gov'or k7(c,g,f)if not aB then return end
local o=hD(c)[k]or hD(c)[3]local an=b5.price(o,pZ(c,g),aB=='hero')if k9(c,aB)<an then a.note(aB=='hero'and d(-12627)or d(-12628));return end
if y.condOf(f)>0 and y.stageOf(f)~=2 then y.close(c,j,'razed')end
a.pay(bx(c,aB),{c.id,'folk'},an,'build')if c.rp then c.rp[j]=nil end
local b=a.st.hero
if b.home and b.home.town==c.id and b.home.plot==j then b.home=nil end
local cI=b5.late(o)c.rz=c.rz or{}
c.rz[j]={vD(g,o)+(cI and 1+a.rnd(2)or 0),k,cI,y.ownerOf(f)==2 or nil}local Y=n8(c)local t3=g.cat=='care'or g.id=='church'or g.id=='park'if Y and y.ownerOf(f)~=2 then
Y.appr=W(Y.appr-(t3 and 6 or 1),0,100)a.news({'35L','35L'},c.id,y.pair(c),g.name)
end
a.note(a.F(d(-12630),a.People.name(o),vD(g,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
zOo[80]=function(e,c,aL,dN,GV,aB)
for k,o in ipairs(hD(c))do
e[#e+1]={'b',(dN==k and'[x]  'or'[  ]  ')..b5.crewName(o),function()GV(k)end,a.money(b5.price(o,aL,aB=='hero'))}e[#e+1]={'s',G(aK:get(o.k)[2])..' '..b5.fame(o)..(aB=='hero'and o.cut and a.F(d(-12643),o.cut)or'')}
end
local o=hD(c)[dN]if o then e[#e+1]={'b',a.F(d(-12644),a.People.name(o)),function()s.go('crew',{t=c.id,n=dN})end}end
end
end
do
local a,jd=Sim.coldEnv[7732]()
zOo[81]=function()local q=a.st
if not q or not q.hero then return end
local zO,cl=q.lpx or 10000,q.lwx or 10000
local f,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=f,r
local ud,ug=(f-zO)*1000//zO,(r-cl)*1000//cl
if ud>=30 or ud<=-10 then
a.news({'36C','36C'},0,jd.pct(ud),jd.pct(ug))
end
end
end
do
local X,a,ab,bD,b_,c2,d,o_,s=Sim.coldEnv[7733]()
zOo[82]=function(z,f)local b=a.st.hero
b.keeps=b.keeps or{}if b.keeps[z]then return end
b.keeps[z]={day=a.st.day,town=b.town,status=1,gen=0,who=f and{n=f.n,s=f.s,f=f.f,name=f.name}or nil}
a.news({'36a','36a'},0,b_[z])end
zOo[83]=function(ay,b)b.books=ay.books
for j,n in pairs(ay.keeps or{})do
if n.status==1 then
b.keeps=b.keeps or{}b.keeps[j]={day=n.day,town=n.town,status=1,gen=n.gen+1,who=n.who}
end
end
end
zOo[84]=function(b,z)local n=b.keeps and b.keeps[z]return n and n.status==1 and n
end
zOo[85]=function(b,f)for B,p in ipairs(b.pp)do if f==p and f.town==b.town then return true end end
end
zOo[86]=function(b,c,j,h)if not h or not o_(b,h.id)then return d(-12710)end
if h.to then
if not bD(b,h.to)then return d(-12711)end
elseif c.biz<c2(h.id)then return d(-12712)end
end
zOo[87]=function(b,c,j,h)local n=o_(b,h.id)if h.to then
n.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-12713)end
n.status=2
a.pay({c.id,'biz'},'hero',c2(h.id),'sale')
a.Mind.change(b,5)return a.T(b_[h.id])..' +'..a.money(c2(h.id))end
zOo[88]=function(j,f)local h={id=j,to=f}local aX=f and d(-12714)or d(-830)return{'b',f and ab.name(f)or aX,function()s.ask(aX..'?',a.T(b_[j])..' · '..(f and ab.name(f)or a.money(c2(j))),aX,function()
local B,dM=X.run(X.by.souvenir,nil,h)return dM
end)end,not f and a.money(c2(j))or nil,X.can(X.by.souvenir,nil,h)}end
end
Sim.ov=zOo error('',0)
