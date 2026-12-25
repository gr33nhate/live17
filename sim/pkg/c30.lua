local zOo={}
do
local E,G,J,M,P,S,W,_,a,a3,a9,aI,aS,ai,aj,ak,ar,bD,bt,cK,d,dw,hY,s,y,yo=Sim.coldEnv[7726]()
zOo[1]=function(v)return W(28+(E.q(ak:get(v.k).b[2])+5)*6,10,90)end
zOo[2]=function(v)local F,e4,b,gL={},true,S(),ak:get(42)for B,o in ipairs(ak:get(v.k).ch[v.ch][3])do
local g,k,w,aH=o[1],o[2],0,nil
if g=='fund'then w,k=v.fund,k*40
elseif g=='fame'then aH=v.home;w=P(0,b.fame and b.fame[aH]or 0)
elseif g=='pals'then for B,f in ipairs(b.pp)do if not f.kin and(f.rel or 0)>=35 then w=w+1 end end
elseif g=='craft'then for B,p in pairs(b.crafts or{})do w=P(w,p//100)end
elseif g=='fight'then w=a.Body.craft(24)elseif g=='wins'then w=a.st.mil and a.st.mil.rw or 0
elseif g=='seen'then
for B in pairs(b.seen)do w=w+1 end
k=M(k,P(2,#a.st.towns*k//18))elseif g=='fit'then w=b.health
elseif g=='days'then w=M(k,_()-v.since)else aH=g=='here'and v.c or v.home;w=b.town==aH and not a.st.way and 1 or 0 end
F[#F+1]={G(gL[g])..(aH and y.name(a.st.towns[aH])or''),w,k,g=='fund'}
if w<k then e4=false end
end
return F,e4
end
zOo[3]=function(cD,h,m)local H,b,bC,q=dw(),S(),_(),a.st
local v,D,l=H.d,H.o,H.z
local aF=not m and(cD==4 and h*60+60 or cD==11 and 240-h*60)if aF and(b.jail or b.army or q.way)then return d(-9642)end
if aF and q.min+aF>a.DAY then return d(-466)end
if v and v.st then v=nil end
local r=v and ak:get(v.k)if cD==1 then
if H.d then return end
H.d={k=h,ch=1,pr=0,fund=0,q=50,p=bD(h~=2 and ai(2)==1),home=b.town,c=b.town,since=bC,rest=0,did=-99}
if h==2 then aI(15)end
bt(4,ak:get(h).t)elseif cD==2 and v then
if v.fund>0 then a.pay('world','hero',v.fund,'dream')end
E.fx({mood=-10})bt(5,r.t)H.d,H.free=nil,bC+336
elseif cD==3 and v then
h=M(h,b.cash)if h<=0 then return d(-10634)end
a.pay('hero','world',h,'dream')v.fund=v.fund+h
elseif cD==4 and v and bC>=v.rest and bC-v.did>=10 and v.pr<100 then
local u=h*8+2
if b.energy<u+6 then return d(-1703)end
q.min,v.did=q.min+(aF or 0),bC
E.fx({energy=-u})
if h==1 then v.pr=M(100,v.pr+12);return d(-10635)end
if ai(100)<=a9(v)then v.pr=M(100,v.pr+30);v.q=M(100,v.q+1);return d(-10636)end
v.pr=P(0,v.pr-4)E.fx({mood=-6})return d(-10637)
elseif cD==5 and v and v.pr>=100 and bC>=v.rest and aj.waiting()==0 and select(2,yo(v))then
local f=v.p
v.need=0
for B,o in ipairs(r.ch[v.ch][3])do if o[1]=='fund'then v.need=o[2]*40 end end
if aS(2+v.k*4+v.ch,{f=f.f,n=f.n,s=f.s,age=f.age,c=v.k==2 and v.c or v.home})and h then s.go('scene')end
elseif cD==14 then s.go(h,m)elseif cD==15 then
local O,bn={},J.natOf(q.towns[v.c])for B,c in ipairs(q.towns)do if c.id~=v.c and J.natOf(c)==bn and not(q.tl and q.tl[c.id]or{}).gone then O[#O+1]=c.id end end
if O[1]then v.c=O[ai(#O)]end
elseif cD==16 then
r=ak:get(42+D.k)local an=42+hY(r)*45//100
D.did,D.pr=bC,D.pr+h
if m<0 or D.q<an then D.q=W(D.q+(m<0 and m or M(m,an-D.q)),0,100)end
a.Body.gain(r.c[1],60)if D.pr>=100 then D.pr,D.turn=100,bC+1 end
elseif cD==6 then H.past[#H.past+1]={H.d.k,H.d.st};H.d=nil
elseif cD==7 then H.o={inc=D.inc,left=D.left}elseif cD==8 then h.auto=not h.auto or nil
elseif cD==9 then
r=ak:get(42+h)if D.k and not D.fin or hY(r)<35 then return end
H.o={k=h,st=1,pr=0,q=38+hY(r)//8,inc=D.inc,left=D.left}bt(6,r.t)elseif cD==11 and D.k and not D.fin and not D.turn and bC-(D.did or-99)>=7 then
r=ak:get(42+D.k)local k,p=a3(2,6,400),D.q
if h==3 and b.cash<k then return a.F(d(-256),a.money(k))end
if h<3 and b.energy<20 then return d(-10638)end
q.min=q.min+aF
if h==3 then
a.pay('hero',{b.town,'folk'},k,'dream')D.did,D.q=bC,M(100,p+4)return(p>=70 and d(-10639)or p>=48 and d(-10640)
or d(-10641))..d(-10642)..D.q..'/100.'end
E.fx({energy=h==1 and-12 or-14})k=hY(r)if h==1 then
p=ai(100)<=35+k//2+(E.q(6)+5)*2
aI(16,5+k//34,p and 2 or 0)return p and d(-10643)or d(-10644)
end
p=ai(100)<=62-k//3
aI(16,10+k//25,p and-2 or 0)return p and d(-10645)or d(-10646)elseif cD==12 and v then
local d9=M(v.need or 0,v.fund)
if d9>0 then a.pay('world',{v.home,'biz'},d9,'dream')end
v.fund,v.need=v.fund-d9,nil
if v.ch>=4 then aI(13);return d(-10647)end
v.ch,v.pr,v.rest,v.since=v.ch+1,0,bC+(r.last and 200+ai(250)or 450+ai(600)),bC
if v.k==2 then aI(15)end
return d(-10648)..G(r.ch[v.ch][1])..d(-10649)elseif cD==13 and v then
local t,g,x,f=v.q>=75 and 3 or v.q>=42 and 2 or 1,v.k,b.fame or{},v.p
local c=a.st.towns[v.home]v.st,v.e,b.fame=t,bC,x
if v.fund>0 then a.pay('world','hero',v.fund,'dream');v.fund=0 end
bt(10-t,r.t)if t>1 then
if g~=2 and g~=4 then x[c.id]=(x[c.id]or 0)+(g==3 and 15 or 20)*(t-1)end
if g==3 and t==3 then ar({gain=1},{v=24000})end
if g==2 then cK(f,v.c,45*(t-1),ak:get(76)[10])end
if g==4 and not(b.home and b.home.own and b.home.town==c.id)then
for j=1,#c.plots do
local eu,p=y.at(c,j)if eu and eu.cap>0 and eu.cap<=8 and y.isOpen(c,j)and y.ownerOf(p)==0 then
a.st.outside=a.st.outside+y.numOf(p)c.plots[j]=y.setCond((p&~(255<<8))|2<<16,8)y.touch(c)b.home={town=c.id,plot=j,own=true}
break
end
end
end
end
aS(t==1 and 38 or 39,{f=f.f,n=f.n,s=f.s,age=f.age,g=t,id=g})end
end
zOo[4]=function()
local H=a.st.dr
if not H then return end
local ay,v,D,h={},H.d,H.o,H.z
if v and not v.st then ay[1]=a.F(d(-10650),G(ak:get(v.k).t))end
if D.k and not D.fin then ay[#ay+1]=a.F(d(-10651),G(ak:get(42+D.k).t))end
if h.k and not h.fin then ay[#ay+1]=a.F(d(-10652),G(ak:get(53+h.k).t))end
return ay[1]and table.concat(ay,', ')or nil
end
zOo[5]=function(t,h,m,by,l,j4)s.round(h,m+4,16,16,3)if by then for g=0,1 do t:polyline({h+3,m+12+g,h+7,m+16+g,h+13,m+7+g})end end;(j4 and s.bold or s.text)(h+26,m,l,19)end
zOo[6]=function(c,h,nj,cD,i)return s.screens.ask({c,h,nj,function()aI(cD,i)end})end
zOo[7]=function(e,f)if f.dr then e[#e+1]={'s',a.cap(G(f.dr))}end end
end
do
local Hy,R,S,W,a,aS,ai,d,hH,kB,y=Sim.coldEnv[7727]()
zOo[8]=function(f)return W(S().cash//100*f[1],f[2]*R,(f[3]or 60000)*R)end
zOo[9]=function(g)if not g:find('^bg_[123]$')then return g end
local al,Z
for h in(g=='bg_1'and' b c d e f g 'or' b c d e f '):gmatch('(%l?) ')do
local w=((a.st.pgs or{})[g..h]or 0)+ai(1000)/1000
if not Z or w<Z then al,Z=g..h,w end
end
a.fresh(al,0,true)return al
end
zOo[10]=function()local H=a.st.ech
return H and(H.lend and d(-12040)..a.money(H.lend.v)or H.w and d(-12041))or nil
end
zOo[11]=function(c,j)local m=kB(c,j)local e=a.st and hH()[6]or 100
if m>0 and e~=100 and y.at(c,j).cap==0 then m=m*e//100 end
return m
end
zOo[12]=function(bU)
local A=a.st and bU and hH()[10]:match(bU..' (%-?%d+)')return Hy(bU)+(A and tonumber(A)or 0)end
zOo[13]=function()local L={}for g in('soup glove twin tip menu bow fish forks cake cooks purr best ice poet bill waltz'):gmatch('%a+')do if a.fresh('lx'..g,6)then L[#L+1]=g end end
local g=L[1]and L[ai(#L)]
if g and aS('lx_'..g,{})then a.fresh('lx'..g,0,true)end
end
end
do
local CM,Dy,E,Gx,Ju,M,S,W,Z,a,aB,aw,bI,bM,bS,bY,bf,bh,c8,cK,cy,d,d3,dK,e8,eD,hm,i7,iN,kV,ln,qP,uc,yT,yy,zS,zV,zz=Sim.coldEnv[7728]()
zOo[14]=function(k)return function(B,l)return a.st.day-l.day>=k end end
zOo[15]=function(p)return(a.People.pairs(p))end
zOo[16]=function()return a.st.fam and a.st.fam.kids or{}end
zOo[17]=function()return a.st.fam and a.st.fam.gk or{}end
zOo[18]=function()for j,g in ipairs(dK())do local i=a.Family.age(g);if i>=10 and i<=17 and not g.away then return j end end end
zOo[19]=function()for j,t in ipairs(iN())do local i=a.Family.age(t);if i>=5 and i<=13 then return j end end end
zOo[20]=function(p,k)if p then p.bond=W((p.bond or 40)+k,0,100)end end
zOo[21]=function(k)for B,p in ipairs(S().pp)do if p.rel>=50 then p.rel=M(100,p.rel+k)end end end
zOo[22]=function()return{{'42O','42O'},{'2yN','2yN'},E.age(),'workshop shop'}end
zOo[23]=function()return{{'42P','42P'},{'2ys','2ys'},24,'workshop offices factory'}end
zOo[24]=function()return{{'42Q','42Q'},{'2zC','2zC'},E.age()+3,'shop market post',1}end
zOo[25]=function()return{{'0Aq','0Aq'},{'2+F','2+F'},16,'workshop market',1}end
zOo[26]=function()return{{'42R','42R'},{'2+f','2+f'},30,'shop market',1}end
zOo[27]=function()return{{'42S','42S'},{'2+w','2+w'},E.age()+2,nil}end
zOo[28]=function()return{{'42T','42T'},{'2-8','2-8'},46,'park workshop'}end
zOo[29]=function(k)return function(B,l)local v=a.st.day-l.day;return v>=k and(not Z(l.cid)or v>=k*3)end end
zOo[30]=function()return{t={'2yF','2yF'},{x={'2yG',
'2yG'},o={{{'2yH','2yH'},function(f,l)l.n=1;aw(f,6)end},
{{'2yI','2yI'},function(f,l)l.n=2;aw(f,8)end}},start=function(l,aP)l.cid=bS(aP,2)end,aim={'2yJ','2yJ'},done=function(f,l)return Z(l.cid)end},
{x={'2yK','2yK'},
xs={[2]={'2yL','2yL'}},
o={{{'2yM','2yM'},function(f,l)l.n=3;cK(zz(),l.cid,64);aw(f,16)end},{{'2yO','2yO'},function(f,l)l.n=4;cK(zz(),l.cid,56);d3(8)end},{{'2yP','2yP'},function(f,l)l.n=5 end}},
aim={'2yQ','2yQ'},days=84,done=zV(84)},{x={'2yR',
'2yR'},xs={[4]={'2yS',
'2yS'},[5]={'2yT',
'2yT'}},o={{{'2yU','2yU'},function(f)aw(f,26)end},
{{'2yV','2yV'},function(f,l)kV(6);aw(f,20);bf(l.cid,5)end}}}}end
zOo[31]=function()return{t={'2yW','2yW'},{x={'2yX',
'2yX'},start=function(l)l.k=e8();local g=dK()[l.k];if g then l.nm,l.f=bY({f=g.f,n=g.n,s=1}),g.f and true or nil end end,
o={{{'0ta','0ta'},function(f,l)l.n=1;c8(dK()[l.k],5)end},{{'2yY','2yY'},function(f,l)l.n=2;c8(dK()[l.k],7);aw(f,4)end}},aim={'2yZ','2yZ'},days=56,done=hm(56)},
{x={'2ya','2ya'},
xs={[2]={'2yb','2yb'}},
o={{{'2yc','2yc'},function(f,l)if not aB(f,10)then return false end;l.n=1;c8(dK()[l.k],14);aw(f,8)end},{{'2yd','2yd'},function(f,l)l.n=2;c8(dK()[l.k],10);aw(f,10)end},
{{'2ye','2ye'},function(f,l)l.n=3;c8(dK()[l.k],-18);cy({mood=-6})end}},aim={'2yf','2yf'},days=168,done=hm(168)},{x={'2yg',
'2yg'},xs={[3]={'2yh',
'2yh'}},o={{{'2yi','2yi'},function(f,l)c8(dK()[l.k],16);aw(f,24)end},
{{'2yj','2yj'},function(f,l)c8(dK()[l.k],12);aw(f,20)end}}}}end
zOo[32]=function()return{t={'1GT','1GT'},{x={'2yk',
'2yk'},o={{{'2yl','2yl'},function(f,l)l.n=1;aw(f,4)end},
{{'2ym','2ym'},function(f,l)l.n=2;d3(12)end},{{'2yn','2yn'},function(f,l)l.n=3;aw(f,6);a.note(d(-12082))end}},
start=bh,aim={'2yp','2yp'},weeks=10,done=function(f,l)return eD(f,l,10)end},{x={'2yq','2yq'},
o={{mark='loyal',{'2yr','2yr'},function(f,l)l.n=1;cK(zS(),l.cid,70);cy({mood=6})end},{mark='honest',{'2yt','2yt'},function(f,l)l.n=2;cK(zS(),l.cid,48);f.hasRec=true end},
{{'2yu','2yu'},function(f,l)l.n=3;cy({mood=-8})end}},aim={'2yv','2yv'},weeks=8,done=function(f,l)return eD(f,l,8)end},{x={'2yw',
'2yw'},xs={[3]={'2yx',
'2yx'}},o={{{'2yy','2yy'},function(f)aw(f,26)end},
{{'2yz','2yz'},function(f)kV(6);aw(f,20)end}}}}end
zOo[33]=function()return{t={'2U2','2U2'},{x={'2y+',
'2y+'},o={{{'2y-','2y-'},function(f)aw(f,4)end},
{{'2z0','2z0'},function(f)d3(4)end}},start=bh,aim={'2z1','2z1'},done=function()local p=S().home;return p and p.own end},{x={'2z2',
'2z2'},o={{{'2z3','2z3'},function(f)aw(f,30)end},
{{'2z4','2z4'},function(f)kV(10);aw(f,22)end}}}}end
zOo[34]=function()return{t={'2z5','2z5'},{x={'2z6',
'2z6'},o={{{'2z7','2z7'}},{{'2z8','2z8'},function(f)aw(f,6);a.note(d(-12105))end}},
start=function(l,aP)l.cid=bS(aP,3)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},{x={'2zA',
'2zA'},
o={{mark='honest',{'2zB','2zB'},function(f,l)if not aB(f,12)then return false end;l.n=1;cK(yT(),l.cid,66);aw(f,12)end},{{'2zD','2zD'},function(f,l)l.n=2;cK(yT(),l.cid,54);aw(f,14)end}},
aim={'2zE','2zE'},days=56,done=zV(56)},{x={'2zF','2zF'},
xs={[2]={'42U','42U'}},
o={{{'2zH','2zH'},function(f)aw(f,26)end},{{'2zI','2zI'},function(f)kV(8);aw(f,20)end}}}}end
zOo[35]=function()return{t={'2zJ','2zJ'},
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
start=function(l,aP)local b=S();l.o=b.origin
local f7=({[1]='yevsey',[7]='akim',[8]='lazar',[10]='mrn',[17]='hans'})[l.o or 0]if f7 then uc(f7)end
l.cid=b.cid0 and b.cid0~=aP and b.cid0 or bS(aP,2)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},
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
'2zy'},},o={{mark='honest',{'2zz','2zz'},function(f,l)bf(l.cid,10);aw(f,26)end},
{{'2z+','2z+'},function(f)kV(5);aw(f,26)end},{{'2z-','2z-'},function(f)d3(6);f.hasRec=true;aw(f,18)end}}}}end
zOo[36]=function()return{t={'2+0','2+0'},
{x={'2+1','2+1'},
o={{mark='kind',{'2+2','2+2'},function(f,l)l.n=1;aw(f,6)end},{{'2+3','2+3'},function(f,l)l.n=2 end},{ends=true,{'0Mh','0Mh'},function(f)cy({mood=-6});a.note(d(-12164))end}},
start=bh,aim={'2+5','2+5'},days=84,done=hm(84)},{x={'2+6','2+6'},
xs={[2]={'2+7','2+7'}},
o={{mark='modest',{'2+8','2+8'},function(f,l)l.n=1;aw(f,14)end},{{'2+9','2+9'},function(f,l)l.n=2;d3(6)end},{{'2+A','2+A'},function(f,l)l.n=3;cy({energy=-15});aw(f,10)end}},
aim={'2+B','2+B'},days=168,done=hm(168)},{x={'2+C','2+C'},
xs={[2]={'2+D','2+D'}},
o={{mark='modest',{'2+E','2+E'},function(f,l)cK(CM(),l.cid,82);bf(l.cid,12);aw(f,26)end},{{'2+G','2+G'},function(f,l)cK(CM(),l.cid,70);f.cash=f.cash+25;aw(f,18)end}}}}end
zOo[37]=function()return{t={'2+H','2+H'},
{x={'2+I','2+I'},
o={{{'2+J','2+J'}},{{'2+K','2+K'},function(f)aw(f,6);a.note(d(-12181))end}},
start=function(l,aP)l.cid=bS(aP,3)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},{x={'2+M',
'2+M'},o={{{'2+N','2+N'},function(f,l)l.n=1;aw(f,12)end},
{{'2+O','2+O'},function(f,l)l.n=2;a.Body.gain(7,700);a.note(d(-16474));d3(14)end},{{'1Uq','1Uq'},function(f,l)l.n=3;aw(f,6)end}},
aim={'2+P','2+P'},days=84,done=hm(84)},{x={'2+Q','2+Q'},
xs={{'2+R','2+R'},
{'2+S','2+S'}},
o={{{'2+T','2+T'},function(f)aw(f,30)end},{{'2+U','2+U'},function(f)bf(S().town,6);aw(f,22)end}}}}end
zOo[38]=function()return{t={'2+V','2+V'},
{x={'2+W','2+W'},
o={{{'2+X','2+X'},function(f,l)if not aB(f,5)then return false end;l.n=1 end},{mark='greedy',{'2+Y','2+Y'},function(f,l)l.n=2;f.cash=f.cash+20;bf(l.cid,-5)end},{{'2+Z','2+Z'},function(f,l)l.n=3;aw(f,4)end}},
start=bh,aim={'2+a','2+a'},days=84,done=hm(84)},{x={'2+b',
'2+b'},xs={{'2+c',
'2+c'},{'2+d',
'2+d'}},o={{mark='generous',{'2+e','2+e'},function(f,l)l.n=1;cK(yy(),l.cid,64);bf(l.cid,12)end},
{mark='honest',{'2+g','2+g'},function(f,l)l.n=2;cK(yy(),l.cid,56);aw(f,14)end},{{'2+h','2+h'},function(f,l)l.n=3;cy({mood=-5})end}},aim={'2+i','2+i'},days=168,done=hm(168)},
{x={'2+j','2+j'},
xs={[2]={'2+k','2+k'},
[3]={'2+l','2+l'}},
o={{{'2+m','2+m'},function(f,l)kV(6);aw(f,26)end},{{'2+n','2+n'},function(f,l)bf(l.cid,14);aw(f,20)end}}}}end
zOo[39]=function()return{t={'2+o','2+o'},
{x={'2+p','2+p'},
o={{{'2+q','2+q'},function(f)aw(f,6)end},{{'2+r','2+r'},function(f)a.note(d(-12214))end}},
start=bh,aim={'2+t','2+t'},days=28,done=hm(28)},{x={'2+u',
'2+u'},o={{{'2+v','2+v'},function(f,l)l.n=1;cK(Gx(),l.cid,58);aw(f,14)end},
{{'2+x','2+x'},function(f,l)l.n=2;aw(f,12)end},{mark='diligent',{'2+y','2+y'},function(f,l)l.n=3;d3(8);bf(l.cid,5)end}},aim={'2+z','2+z'},days=56,done=hm(56)},
{x={'2++','2++'},xs={[3]={'2+-',
'2+-'}},o={{{'2-0','2-0'},function(f)cy({health=16});aw(f,20)end},
{{'2-1','2-1'},function(f)cy({health=10});aw(f,26)end}}}}end
zOo[40]=function()return{t={'2-2','2-2'},{x={'2-3',
'2-3'},o={{{'2-4','2-4'},function(f)aw(f,8)end},
{{'2-5','2-5'},function(f,l)l.n=1;aw(f,8)end}},start=function(l,aP)l.home=aP;l.cid=bS(aP,5)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},
{x={'2-6','2-6'},
o={{{'2-7','2-7'},function(f,l)cK(Ju(),l.cid,60);aw(f,24)end},{{'2-9','2-9'},function(f,l)bf(l.cid,10);aw(f,20)end}},
aim={'2-A','2-A'},done=function(f,l)return Z(l.home)or a.st.day-l.day>=168 end},{x={'2-B','2-B'},
o={{{'2-C','2-C'},function(f)aw(f,30)end},{{'2-D','2-D'},function(f)for B,p in ipairs(iN())do c8(p,10)end;kV(4);aw(f,26)end}}}}end
zOo[41]=function()return{t={'2-E','2-E'},
{x={'2-F','2-F'},
o={{{'2-G','2-G'},function(f,l)l.n=1 end},{{'2-H','2-H'},function(f,l)l.n=2;aw(f,6)end},{{'2-I','2-I'},function(f,l)l.n=3 end}},
start=bh,aim={'2-J','2-J'},days=56,done=hm(56)},{x={'2-K','2-K'},
xs={[2]={'2-L','2-L'},[3]={'2-M','2-M'}},
o={{mark='honest',{'2-N','2-N'},function(f,l)l.n=1;aw(f,8)end},{{'2-O','2-O'},function(f,l)l.n=2;aw(f,10)end},{{'2-P','2-P'},function(f,l)l.n=3;cy({mood=-4})end}},
aim={'2-Q','2-Q'},days=84,done=hm(84)},{x={'2-R','2-R'},
xs={[2]={'2-S','2-S'},
[3]={'2-T','2-T'}},
o={{{'2-U','2-U'},function(f)for B,g in ipairs(dK())do c8(g,5)end;aw(f,28)end},{{'2-V','2-V'},function(f)bf(S().town,16);aw(f,22)end}}}}end
zOo[42]=function()return{t={'2-W','2-W'},{x={'2-X','2-X'},
o={{{'2-Y','2-Y'},function(f,l)l.n=1;cy({energy=-8});aw(f,10)end},{{'2-Z','2-Z'},function(f,l)l.n=2;cy({energy=-8});bf(l.cid,8)end}},start=bh,aim={'42W','42W'},
done=function(B,l)local A=a.month();return a.st.day-l.day>=84 and A>=3 and A<=6 end},{x={'2-b','2-b'},
xs={[2]={'2-c','2-c'}},
o={{{'2-d','2-d'},function(f)cy({energy=-8});aw(f,10)end},{{'2-e','2-e'},function(f)aw(f,14)end}},aim={'42X','42X'},done=function(B,l)local A=a.month();return a.st.day-l.day>=336 and A>=8 and A<=10 end},
{x={'2-g','2-g'},
o={{{'2-h','2-h'},function(f)for B,p in ipairs(iN())do c8(p,8)end;bf(S().town,6);aw(f,28)end},{{'2-i','2-i'},function(f)cy({health=5});aw(f,28)end}}}}end
zOo[43]=function()return{t={'2-j','2-j'},{x={'2-k','2-k'},
o={{{'2-l','2-l'},function(f,l)l.n=1 end},{{'2-m','2-m'},function(f,l)l.n=2 end}},start=bh,aim={'2-n','2-n'},days=28,done=hm(28)},{x={'2-o',
'2-o'},xs={[2]={'2-p',
'2-p'}},o={{{'2-q','2-q'},function(f)kV(8);for B,g in ipairs(dK())do c8(g,8)end;aw(f,14)end},
{mark='generous',{'2-r','2-r'},function(f,l)bf(l.cid,8);for B,g in ipairs(dK())do c8(g,6)end;aw(f,16)end},{{'2-s','2-s'},function(f)f.cash=f.cash+30 end}},
aim={'2zE','2zE'},days=56,done=hm(56)},{x={'2-t','2-t'},
o={{{'2-u','2-u'},function(f)kV(6);aw(f,28)end},{{'2-v','2-v'},function(f)aw(f,22);f.hasRec=true end}}}}end
zOo[44]=function()return{t={'2-w','2-w'},{x={'2-x',
'2-x'},start=function(l,aP)l.cid=aP;l.k=i7();local t=iN()[l.k];if t then l.nm,l.f=bY({f=t.f,n=t.n,s=1}),t.f and true or nil end end,
o={{{'2-y','2-y'},function(f,l)l.n=1;c8(iN()[l.k],8);aw(f,10)end},{{'2-z','2-z'},function(f,l)l.n=2;cy({energy=-8});c8(iN()[l.k],12);aw(f,12)end},
{{'2-+','2-+'},function(f,l)l.n=3;c8(iN()[l.k],2)end}},aim={'2--','2--'},days=28,done=hm(28)},{x={'300',
'300'},o={{{'301','301'},function(f,l)l.n=1;cy({energy=-12,health=-1});c8(iN()[l.k],14);aw(f,16)end},
{{'302','302'},function(f,l)l.n=2;c8(iN()[l.k],12);aw(f,12)end},{mark='honest',{'303','303'},function(f,l)l.n=3;c8(iN()[l.k],8);aw(f,8)end}},
aim={'304','304'},days=28,done=hm(28)},{x={'305','305'},
xs={[3]={'306','306'}},
o={{{'307','307'},function(f,l)c8(iN()[l.k],6);aw(f,30)end},{{'308','308'},function(f,l)c8(iN()[l.k],12);aw(f,24)end}}}}end
zOo[45]=function(Q)for B,i in ipairs(a.Self.assets())do if i[1]==Q then return true end end end
zOo[46]=function(b)if b.noKin or b.origin==12 then return false end
for B,p in ipairs(b.pp)do if p.kin==2 then return false end end
return true
end
zOo[47]=function(b)return#dK()>0 or b.cash+b.bank>400000 end
zOo[48]=function(a5)local k=0;for j,i in ipairs(qP)do if a5>=i then k=j end end return k end
zOo[49]=function(b,z)for B,w in ipairs(b.tales or{})do if w==z then return true end end end
zOo[50]=function(b,k)if k==3 and b.origin and b.far0 and not ln(b,'past')then return'past'end
if b.sum and i7()and not ln(b,'summer')then return'summer'end
local L={}for B,u in ipairs(Dy[(k+1)//2])do
if not ln(b,u[1])and u[2](b)then for B=1,u[3]or 1 do L[#L+1]=u[1]end end
end
return L[1]and L[a.rnd(#L)]end
zOo[51]=function()local q,b=a.st,S()local a5=E.age()
local k=a5>=qP[1]and bM.turn(a5)or 0
if k<=(b.turn or 0)or q.day-b.day0<336 then return false end
local l=q.story
local D=bM.ORIGINS[b.origin or 0]if l and D and D.story==l.id then b.cid0=l.cid1 or l.cid;if l.ended or l.ch>1 then b.far0=true end end
if l and not l.ended then
if not l.off and a5<qP[k]+2 then return false end
if not q.tale then q.tale=l end
end
local z=bI(b,k)if z=='summer'and(a.month()<6 or a.month()>7)then b.sum=true;return false end
b.turn,b.sum=k,nil
if not z then return false end
b.tales=b.tales or{};b.tales[#b.tales+1]=z
bM.start(z,b.town)a.news({'309','309'},0,a5,bM.def().t)return true
end
end
do
local DY,E,G,M,P,R,W,a,aB,ah,ai,aj,at,ax,b5,bg,cU,cl,d,d5,du,eo,fk,hb,hz,iw,jr,lT,nR,p,pV,pi,q,rg,s,uI,w5=Sim.coldEnv[7729]()
zOo[52]=function()local k=0;for B,A in ipairs(q().g)do k=k+A.s end;return k end
zOo[53]=function()return p(1)*2+p(2)+p(3)+24+q().r//8-(a.st.hero.health<40 and 12 or 0)end
zOo[54]=function(c)local f=a.Town.pop(c);return f>=3000 and 3 or f>=800 and 2 or 1 end
zOo[55]=function(k,Q,z)local bx='world'if Q then z=z or E.town().id;bx={z,Q};k=M(k,P(0,a.st.towns[z][Q]))end
if k<=0 then return 0 end
aB(bx,'hero',k,'crime')
return k
end
zOo[56]=function(bN,...)a.Press.note('case',bN,0,...)end
zOo[57]=function(Q,ad,N)return ai(100)<=60+(ad or 0)and a.Law.crime(Q,E.town().id,N or 0)end
zOo[58]=function(k)local b=a.st.hero;E.fx({health=-M(k,P(0,b.health-6))},'violence')end
zOo[59]=function(bN,...)local b=a.st.hero
if type(bN)=='table'then pi(bN,...)end
b.hurt,b.health={violence=999},0
E.die()end
zOo[60]=function(u,aF,pZ)
local b,l,lg=a.st.hero,q(),a.st
local am=(b.jail or b.army)and d(-12449)or u>0 and b.energy<u+8 and d(-12450)or pZ and l.l==lg.day and d(-12451)
or lg.min+aF>a.DAY and d(-466)if am then a.note(am);return end
lg.min,b.energy=lg.min+aF,b.energy-(u>0 and E.tire(u)or 0)if pZ then l.l=lg.day end
return true
end
zOo[61]=function(D,i,h)
local l,z=q(),E.town().id
if D.lose then h=b5(D.lose=='m'and i.m or D.lose*R)end
if D.buy then b5(D.buy*R,'biz')end
if D.get then h=eo(D.get=='m'and h or ai(D.get)*R,'folk')end
if D.gm then h=eo(i.m,'folk')end
if D.lp then h=b5(a.st.hero.cash*D.lp//100+ai(6)*R)end
if D.gt then h=eo((D.gt[1]+ai(D.gt[2])+i.c*D.gt[3])*R,D.gt[4]or'folk')end
if D.stock then a.st.hero.stock=a.st.hero.stock+1 end
if D.rw then h=eo(i.ms.r*D.rw//100,'biz',i.ms.t);l.en=l.en+1 end
if D.ms then l.ms=i.ms end
if D.fx then E.fx(D.fx)end
if D.hurt then jr(D.hurt+ai(D.hr or 1)-1)end
if D.nm then l.r=W(l.r+D.nm,0,100)end
if D.ht then lT(D.ht)end
if D.set then l[D.set]=a.st.day+D.days+ai(D.rd or 1)end
if D.law then a.Law.crime(D.law,z,0,true)end
if D.gl then for B,A in ipairs(l.g)do A.l=A.l+D.gl end end
if D.kl then l.k=l.k+1;if i.bs then l.dd[z]=(l.dd[z]or 0)+1 end end
if D.tf then
local w=W((l.tf[z]or 0)+D.tf+ai(D.tr or 1)-1,0,D.cap or 100)l.tf[z]=w>0 and w or nil
if w>=100 and not l.crown then l.crown=true;pi({'32a','32a'},a.Town.pair(E.town()))end
end
if D.mug then
local k,r=pV(),DY[i.w]i.u,i.b,i.pre=k//2-r+(D.mug==2 and(r>=45 and-10 or 15)or 0),r-k,D.mug==2 and G(w5:get(3)[r>=45 and 2 or 1])or''return du(w5:get(D.mug),i)end
if D.die then return hb(D.die,at(h or 0),i.bs)end
local m=D.try
if m then
local g=m[2]m=g=='r'and(l.r>=m[1]and 100 or 0)or g=='p'and m[1]or W(m[1]+(g=='n'and pV()or g=='l'and p(6)*6 or g=='c'and p(5)*8 or g=='g'and rg()
or g=='t'and l.r//3+p(5)*5+p(4)*2 or i[g]or 0),5,95)return du(ai(100)<=m and D.ok or D.bad,i,h)end
m=(i.pre or'')..ah(G(i.w==4 and D.sf or D.s),at(h or 0),i.bs)if D.cr and nR(D.cr,D.ca)then return m..G(i.w==4 and D.lf or D.ls)end
return D.lt and m..G(D.lt)or m
end
zOo[62]=function(i,g)local og=iw:get(i.k).o
if type(og)=='number'then og=iw:get(og).o end
return og[g]end
zOo[63]=function(i)return G(a.vary('sw_'..i.k,iw:get(i.k).x,i))end
zOo[64]=function(c)local k,lg=q().dd[c.id]or 0,a.st.seed
return G(hz:get(1)[bg(lg,c.id*7,731+k)%6+1])..' '..G(hz:get(2)[bg(lg,c.id*11,733+k)%7+1]),12+fk(c)*14+(10-a.Civic.scales(c).safe)*3+bg(lg,c.id,735+k)%15
end
zOo[65]=function(z,w)return w*(6+fk(a.st.towns[z])*11)*(w>=100 and 14 or 10)//1000*R end
zOo[66]=function(g,i)
local l,b,c,v=q(),a.st.hero,E.town(),a.st.day
if g==1 then cl[i//10]=i%10
elseif g==2 then l.pk=i
elseif g==3 then
if not ax(8+i*2,60,1)then return end
return du(hz:get(8+i),{k=p(3)*9+p(6)*5+l.r//5,c=fk(c)})elseif g==4 then
if not ax(16,90,1)then return end
local r=ai(5)
aj.push('sw3',{k=r,w=r,m=(6+ai(8)+fk(c)*5+(r==2 and 14 or 0))*R})s.go('scene')elseif g==5 then
local e,f=hz:get(4)[l.pk],hz:get(5)[i]if#l.g<l.pk then return d(-12453)..l.pk..'.'end
if l.bd and v-l.bd<30 then return d(-12454).. 30-v+l.bd..'.'end
if not ax(35,240,1)then return end
local w,h=45+p(3)*9+p(6)*5+ai(41)-21-l.pk*5,G(e[1])..'. 'local xR=W((w-20)//15,0,5)l.bd=v
if w>=30 and xR==0 then
lT(6)h=nR('raid_try',10)and d(-12455)or d(-12456)
else
local Y=ai(100)<=W(58+rg()-e[3]+pV()//2-f[5]-lT()//4-(w<30 and 34 or 0)+p(6)*3,6,94)lT(25+l.pk*10)if Y then
local k=eo(e[2]*f[6]//10*(35+xR*25)//100*(80+ai(40))//100*R//10,l.pk~=2 and'biz'or nil)local dc=k*2//(2+#l.g)if k>dc then aB('hero',{c.id,'folk'},k-dc,'crime')end
l.r=M(100,l.r+6+l.pk*4)for B,A in ipairs(l.g)do A.l,A.s=M(100,A.l+10),M(60,A.s+2)end
h=h..ah(d(-12457),at(k),at(dc))else
jr(10+ai(15))h=h..d(-12458)
if ai(2)==1 then h=h..uI(table.remove(l.g,ai(#l.g)))..d(-12459)end
end
if nR('armed',Y and 0 or 30)then h=h..d(-12460)end
end
l.pk=nil
pi({'{1}','{1}'},h)
return h
elseif g==6 then
local ji,hs=d5(c)if#l.g<1 and i~=3 then return d(-12461)end
if not ax(28,180,1)then return end
return du(hz:get(6)[i],{bs=ji,f=rg()+pV()//2+(l.tf[c.id]or 0)//4-hs*(i==3 and 1 or 2)//2})
elseif g==8 then
local o=i.s*2*R
if#l.g>=5 then return d(-12462)end
if l.r<5 then return d(-12463)end
if b.cash<o then return d(-12464)..at(o)..'.'end
b5(o);l.g[#l.g+1]=i
return uI(i)..d(-8572)elseif g==9 then table.remove(l.g,i)elseif g==10 then
i=i*R
if b.cash<i then return d(-12465)end
if not ax(0,30)then return end
aB('hero',{c.id,'biz'},i,'bet')local n=ai(100)if n<=6 then return ah(d(-12466),at(eo(i,'biz')))end
if n>42 then l.nb=l.nb-i;return ah(d(-12467),at(i))end
n=eo(i*24//10,'biz')l.nb=l.nb+n-i
return ah(d(-12468),at(n),at(n-i))elseif g==11 then
if l.ev==v then return d(-12469)end
if not ax(9,180)then return end
l.ev=v
return ah(d(-12470),at(eo(7*R,'biz')))elseif g==12 then l.ban=v+28
elseif g==15 then
if not ax(20,240)then return end
l.lm,l.ms=v,{t=c.id,p=v*31+c.id,r=(55+l.rk*15)*R,k=1}
elseif g==16 then
local A=l.ms
if not A then return end
if i==4 or i==6 then A.k=i==4 and 2 or 1;return end
l.ms=nil
if i==1 then l.en=P(0,l.en-1);return d(-12471)end
return du(hz:get(7)[i],{ms=A})elseif g==17 then
l.rk,l.oc,l.en=1,c.id,0
for B,f in ipairs(b.pp)do if f.town==c.id and f.rel then f.rel=P(0,f.rel-8)end end
elseif g==18 then l.rk=l.rk+1
elseif g==20 then if ax(20,180,true)then a.Echo.push('bg_1',{})end
elseif g==19 then i=hz:get(15)[i];s.ask(G(i[1]),G(i[2]),G(i[3]),cU(i[4],i[5]))end
end
zOo[67]=function(e,A,aE,aX,g,i)local a0=cU(g,i)e[#e+1]={'img',62,function(t,h,m,r)a.Face.who(t,h+4,m+4,0.46,{f=A.f,n=A.n,s=A.n+3,age=20+A.s//2});s.bold(h+64,m+6,uI(A),20);s.text(h+64,m+34,aE,16)
s.btn(h+r-132,m+9,132,44,aX,a0)end}end
end
do
local B9,Ca,G,J,M,W,a,ac,ag,bg,bj,c4,hH,kp,ml,nx,qn,tl,tw,vd,y=Sim.coldEnv[7730]()
zOo[68]=function(c,oo)local o,u=y.scan(c),c.emp or 0
if o.jobs==0 then return 0 end
return(u*620+o.prod*u//o.jobs*400+o.trade*u//o.jobs*200)*oo//100
end
zOo[69]=function(k,n)local o=n.c
n.c=nil
local u=nx[tl[o[1]]]
local b_=bj.capital({nat=k})local pC=a.st.hero and kp(a.Hero.town())if o[1]=='rail'then
local c=a.st.towns[o[4]]local af=c and b_ and J.route(c.id,b_.id,'foot')if af then for B,hM in ipairs(af.legs)do hM[4]=1 end end
J.graph,J.nets=nil,nil
if a.st.tl then for B,h in pairs(a.st.tl)do h.mm=nil end end
if c and pC==k then a.news(c4:get('n_rail')[3],a.st.hero.town,y.pair(c))end
return
end
n.d[o[1]]=a.year()if o[1]=='univ'and b_ then y.build(b_,ag.by.university,true,1)end
if pC==k then a.news(c4:get('n_'..o[1])[3],a.st.hero.town)end
y.touch(b_ or a.st.towns[1])
end
zOo[70]=function(c,u)local ap,ea=qn(c,u)c.bw={u[1],ea,ap//ea+1}y.touch(c)end
zOo[71]=function(c)local z=c.bw[1]c.bw=nil
c.big=c.big or{}c.big[z]=a.year()local u=ml[tw[z]]if u[9]then y.build(c,ag.by[u[9]],true,1)end
local X=a.st.civ and a.st.civ.of
if X and X.c==c.id then X.appr=W(X.appr+6,0,100)end
if a.Press and a.Press.note then a.Press.note('town',c4:get('t_'..z)[3],c.id,y.pair(c))else a.news(c4:get('t_'..z)[3],c.id,y.pair(c))end
y.touch(c)end
zOo[72]=function(bx,lb,eW,c,p,bP)p=p or 10
if lb>=eW then
a.pay(bx,{c.id,'folk'},eW,'upkeep')if p<10 and bP%4==0 then p=p+1 end
elseif bP%6==0 and p>0 then p=p-1 end
return p
end
zOo[73]=function()local q=a.st
if not q or not q.towns then return end
local b=q.hero
local pC=b and kp(a.Hero.town())local X=q.civ and q.civ.of
for B,c in ipairs(q.towns)do
if c.cap then
local k=kp(c)local n=ac(k)bj.stateAcc(c)n.li,n.lo,n.i,n.o=n.i,n.o,0,0
local b3,v8=n.r,hH()-(n.e or 0)local u,ap,ea,Z=vd(k,n)if v8>0 then n.r,n.e=M(30,n.r+v8),hH()elseif c.state<0 or n.lo>n.li and c.state<n.li*100 then n.r=M(30,n.r+1)elseif n.r>2 and c.state>n.li*200 and not(u and c.state>=ap)then n.r=n.r-1 end
if n.r~=b3 and pC==k then
a.news(c4:get(n.r>b3 and(v8>0 and'times'or'up')or'down'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],n.r)end
if not n.c and u and c.state>=ap then
n.c={u[1],ea,ap//ea+1,Z and Z.id or c.id}if pC==k then
local ab=a.lower(G(c4:get('n_'..u[1])[1]))..(Z and' — '..y.name(Z)or'')
a.news(c4:get('start'),b.town,J.NATIONS[(k+q.seed)%#J.NATIONS+1],ab)end
end
end
if not c.bw and not(X and X.c==c.id)and bg(q.seed,c.id,a.year(),9702)%3==0 then
for B,u in ipairs(ml)do
if not Ca(c,u)then
local ap=qn(c,u)if c.gov>=ap*3//2 then B9(c,u)end
break
end
end
end
end
end
end
do
local G,P,W,a,aK,ag,b9,bx,d,hD,k9,lb,oc,p6,s,vG,y=Sim.coldEnv[7731]()
zOo[74]=function(c)local q=a.st
q.crews=q.crews or{}local O=q.crews[c.id]if not O then
O={}for p=1,4 do
local n=a.hash(q.seed,c.id,p,401)local g=p<=2 and 1 or p-1
local v=2+n%9
local n3=n//7%10
O[p]={n=n//11%12+1,s=n//13%12+1,k=g,h=n3,d=v,l=v*(aK:get(g)[6]+(9-n3)*3)//100,x=v*aK:get(g)[7]*(10-n3)//1000}
end
q.crews[c.id]=O
end
return O
end
zOo[75]=function(o)return a.People.name(o)..' · '..G(aK:get(o.k)[1])end
zOo[76]=function(o)local f5=(o.l+2*o.x)*10//P(1,o.d)return a.F(d(-12620),o.d,o.l,o.x)
..(o.d<3 and d(-12621)or f5<=2 and d(-12622)or f5<=6 and d(-12623)or d(-12624))end
zOo[77]=function(o,aL,S)return aL*aK:get(o.k)[3]//100*(100-(S and o.cut or 0))//100 end
zOo[78]=function(o,cH,sA)o.d=o.d+1
if cH then o.l=o.l+1 end
if sA then o.x=o.x+1 end
o.cut=nil
end
zOo[79]=function(o)return a.rnd(100)<=aK:get(o.k)[6]+(9-o.h)*3 end
zOo[80]=function(o)return a.rnd(1000)<=aK:get(o.k)[7]*(10-o.h)end
zOo[81]=function(c,aA)return aA=='hero'and a.st.hero.cash or c.gov end
zOo[82]=function(c,aA)return aA=='hero'and'hero'or{c.id,'gov'}end
zOo[83]=function(c,g,f,j)if y.ownerOf(f)==2 then return not(a.Biz and a.Biz.of(c,j))end
return oc(c)and y.ownerOf(f)==1
end
zOo[84]=function(g,o)return P(1,ag.weeks(g)//3)*aK:get(o.k)[5]//100+1 end
zOo[85]=function(c,j,g,k)local f=c.plots[j]local aA=y.condOf(f)==0 and y.ownerOf(f)~=2 and oc(c)and'gov'or k9(c,g,f)if not aA then return end
local o=hD(c)[k]or hD(c)[3]local ap=b9.price(o,p6(c,g),aA=='hero')if lb(c,aA)<ap then a.note(aA=='hero'and d(-12627)or d(-12628));return end
if y.condOf(f)>0 and y.stageOf(f)~=2 then y.close(c,j,'razed')end
a.pay(bx(c,aA),{c.id,'folk'},ap,'build')if c.rp then c.rp[j]=nil end
local b=a.st.hero
if b.home and b.home.town==c.id and b.home.plot==j then b.home=nil end
local cH=b9.late(o)c.rz=c.rz or{}
c.rz[j]={vG(g,o)+(cH and 1+a.rnd(2)or 0),k,cH,y.ownerOf(f)==2 or nil}local X=oc(c)local t5=g.cat=='care'or g.id=='church'or g.id=='park'if X and y.ownerOf(f)~=2 then
X.appr=W(X.appr-(t5 and 6 or 1),0,100)a.news({'35L','35L'},c.id,y.pair(c),g.name)
end
a.note(a.F(d(-12630),a.People.name(o),vG(g,o)))while s.stack[#s.stack]and(s.stack[#s.stack][1]=='house'or s.stack[#s.stack][1]=='repair')do s.back()end
end
zOo[86]=function(e,c,aL,dO,Hd,aA)
for k,o in ipairs(hD(c))do
e[#e+1]={'b',(dO==k and'[x]  'or'[  ]  ')..b9.crewName(o),function()Hd(k)end,a.money(b9.price(o,aL,aA=='hero'))}e[#e+1]={'s',G(aK:get(o.k)[2])..' '..b9.fame(o)..(aA=='hero'and o.cut and a.F(d(-12643),o.cut)or'')}
end
local o=hD(c)[dO]if o then e[#e+1]={'b',a.F(d(-12644),a.People.name(o)),function()s.go('crew',{t=c.id,n=dO})end}end
end
end
do
local a,jd=Sim.coldEnv[7732]()
zOo[87]=function()local q=a.st
if not q or not q.hero then return end
local zZ,cm=q.lpx or 10000,q.lwx or 10000
local f,r=q.px or 10000,q.wx or 10000
q.lpx,q.lwx=f,r
local ug,uj=(f-zZ)*1000//zZ,(r-cm)*1000//cm
if ug>=30 or ug<=-10 then
a.news({'36C','36C'},0,jd.pct(ug),jd.pct(uj))
end
end
end
do
local V,a,aa,b1,bD,c3,d,o5,s=Sim.coldEnv[7733]()
zOo[88]=function(z,f)local b=a.st.hero
b.keeps=b.keeps or{}if b.keeps[z]then return end
b.keeps[z]={day=a.st.day,town=b.town,status=1,gen=0,who=f and{n=f.n,s=f.s,f=f.f,name=f.name}or nil}
a.news({'36a','36a'},0,b1[z])end
zOo[89]=function(aG,b)b.books=aG.books
for j,n in pairs(aG.keeps or{})do
if n.status==1 then
b.keeps=b.keeps or{}b.keeps[j]={day=n.day,town=n.town,status=1,gen=n.gen+1,who=n.who}
end
end
end
zOo[90]=function(b,z)local n=b.keeps and b.keeps[z]return n and n.status==1 and n
end
zOo[91]=function(b,f)for B,p in ipairs(b.pp)do if f==p and f.town==b.town then return true end end
end
zOo[92]=function(b,c,j,h)if not h or not o5(b,h.id)then return d(-12710)end
if h.to then
if not bD(b,h.to)then return d(-12711)end
elseif c.biz<c3(h.id)then return d(-12712)end
end
zOo[93]=function(b,c,j,h)local n=o5(b,h.id)if h.to then
n.status=3
a.Memory.remember(h.to,'help')h.to.rel=math.min(100,h.to.rel+12);a.Self.mark('generous')return d(-12713)end
n.status=2
a.pay({c.id,'biz'},'hero',c3(h.id),'sale')
a.Mind.change(b,5)return a.T(b1[h.id])..' +'..a.money(c3(h.id))end
zOo[94]=function(j,f)local h={id=j,to=f}local aX=f and d(-12714)or d(-830)return{'b',f and aa.name(f)or aX,function()s.ask(aX..'?',a.T(b1[j])..' · '..(f and aa.name(f)or a.money(c3(j))),aX,function()
local B,dN=V.run(V.by.souvenir,nil,h)return dN
end)end,not f and a.money(c3(j))or nil,V.can(V.by.souvenir,nil,h)}end
end
Sim.ov=zOo error('',0)
