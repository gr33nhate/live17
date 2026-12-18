return{[1]=function(aj,E,g,b,r,s,D,F,bI,A,bT)
return function()local m,w=E.current,g.mode()if not w then return{}end
local a5=m.cid..':'..F()..':'..w..g.n
if g.day and g.day.k==a5 then return g.day.l end
local J,ai=bT(m.cid,w),{}local bC=w=='call'and 9 or({14,22,34,99})[g.grade()]*(w=='plane'and 2 or 1)while#J>2 and J[#J][2]>bC do J[#J]=nil end
for e=1,D(3,#J)do
local i,x=r((e-1)*#J/D(3,#J))+1,r(e*#J/D(3,#J))
local h=J[i+b.roll(m.cid*7+e,F()+g.n,x-i+1)-1]local t=s(1,A(h[2]*bI(w)))ai[e]={to=h[1],d=h[2],path=h[3],h=t,pay=s(3,A(m.weeklyPay*((w=='call'and 0.06 or 0.1)+t*0.016))),g=b.roll(m.cid+e,F()+5,#aj)}end
g.day={k=a5,l=ai}return ai
end
end,
[2]=function(b,q,r)
return function(a)local i,x=a.path,a.n
local a4,bf=r((a.i-1)*(#i-1)/x)+1,r(a.i*(#i-1)/x)+1
local f={a=a4,b=bf,hill=0,wood=0,water=0}for e=a4+1,bf do
local t=i[e]if t<=b.totalHex and t>=1 then
if q.W(t)then f.water=f.water+1 elseif q.T(t)==3 then f.hill=f.hill+1 elseif q.B(t)==1 then f.wood=f.wood+1 end
if e>1 and q.stream(i[e-1],t)then f.river=true end
local u=q.S(t);if u and e<#i and u~=a.h and u~=a.to and not q.Cities()[u].ghost then f.town=u end
end
end
f.night=(a.clock%24)>=21 or a.clock%24<5
return f
end
end,
[3]=function(Q,E,c,g,b,q,K,j,D,F,A,aY,as)
return function(l)local m,n=E.current,b.person
if g.cur then return false end
if g.mode()=='call'and F()<(g.rest or 0)then b.err=c(-4713)..g.rest-F()..'.';return false end
if q.S(b.hero)~=m.cid then b.err=c(-4714);return false end
if n.energy<45 then b.err=c(-4715);return false end
if(n.illness or 0)>0 or n.inj then b.err=c(-4716);return false end
if m.lastShiftDay==F()or(b.hour or 8)>12 then b.err=c(-4717);return false end
return Q.tx(function()local a={m=g.mode(),h=m.cid,to=l.to,path=l.path,d=l.d,hrs=l.h,pay=l.pay,g=l.g,n=#l.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local a7=a.m=='call'and K(A(l.d/2),2,4)or K(A(l.d/3),3,6)if a.m=='plane'then a.n=a7 else a.q=D(1,a7/a.n)end
if a.m=='call'then g.rest=F()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+j(14)elseif a.m=='plane'then a.pax=4+j(b.year<1950 and 8 or 40)end
g.cur=a;m.lastShiftDay=F();aY(a);as(a);b.screen='run'return true
end)end
end,
[4]=function(R,E,g,b,K,j,s)
return function(a,M)local n=b.person
a.late=a.late+(M.t or 0);a.load=K(a.load+(M.l or 0),0,100);a.z=a.z+(M.z or 0);a.fuel=K(a.fuel+(M.fu or 0),0,100)a.used=a.used+s(0,M.t or 0);a.clock=a.clock+(M.t or 0)/60
n.cash=n.cash+(M.c or 0);n.mood=K((n.mood or 60)+(M.m or 0),0,100)
if M.f and b.Politics then b.Politics.addFame(a.h,M.f)end
if M.k then R.gainCraft(n,E.current and E.current.craftId or 19,M.k)end
if M.r and j(100)<=M.r then g.crash(a)end
end
end,
[5]=function(R,E,ah,b,K,s,A,aq)
return function(a,e)local f,m=aq(a),E.current
local ae
if a.m=='plane'then ae=e==1 and 3+f.hill*5+(a.wx==3 and 10 or 0)or e==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
local be=a.m=='train'and 0.5 or 1
ae=5+f.hill*4+(f.river and 2 or 0)+(f.night and 5 or 0)+(ah.ADD[a.wx]+(a.wx==5 and(f.hill>0 or f.river)and 8 or 0))*be
ae=ae*({0.35,1,1.4+(ah.FAST[a.wx]-1.4)*be})[e]end
ae=ae*(1+s(0,a.z-40)/50)*(1.15-R.craftLevel(b.person,m and m.craftId or 19)/160)
return K(A(ae*(a.q or 1)),1,85)end
end,
[6]=function(Q,aE,c,g,v,bv,b,q,K,j,aS,s,D,A,aq,as)
return function(e)local a=g.cur
if not a or a.ev or a.fin then return false end
if a.broken then b.err=c(-4836);return false end
return Q.tx(function()local f,n=aq(a),b.person
local p=a.q or 1;a.sp=e
local w,bL=g.minutes(a,e),g.risk(a,e)a.msg=nil
a.late=a.late+w-(a.q and a.hrs*60/a.n*1.04 or A(a.hrs*60/a.n*1.04));a.used=a.used+w;a.clock=a.clock+w/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[e]*p)+(f.night and 5*p or 0)if a.m=='plane'then a.fuel=a.fuel-A(86/a.n*(1-a.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[e]*p-D(12,f.hill*5*p)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c(-4837)end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,0.95,1.15})[e]or A(80/a.n*({0.85,1,1.4})[e]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=s(0,a.load-40);a.used=a.used+90;a.msg=c(-4838)
else a.late=a.late+40;a.used=a.used+40;a.msg=c(-4839)end
end
if j(100)<=bL then
local bJ=j(3)if a.q and a.m~='train'and b.Fix and a.i<a.n and j(100)<=55 then b.Fix.breakdown(a)else
a.msg=(a.msg and a.msg..' 'or'')..v(bv[a.m][bJ])aS(a,12+j(18));a.load=s(0,a.load-5-j(14))if j(100)<=7 then g.crash(a)end
end
end
if not n.alive then return true end
if a.m=='bus'and f.town and not a.q then local H=j(9)-4;a.pax=K(a.pax+H,2,40)end
if a.q and a.m=='bus'and g.here(a)and a.stop~=a.i and not(a.i>1 and q.S(a.path[a.i+1])==q.S(a.path[a.i]))then
a.load=s(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c(-4840)
end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=j(3),s=j(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=j(4),g=1}else g.arrive()end
return true
end
as(a)local u=a.q and g.here(a)if u and u~=a.seen then a.seen=u;a.msg=(a.msg and a.msg..' 'or'')..c(-4841)..q.title(q.Cities()[u])..(a.m=='train'and'.'or c(-4842))end
if not a.broken and j(100)<=55*p then
local J=#aE[a.m];local z=j(J);if z==a.last then z=z%J+1 end
a.ev=z;a.last=z
end
return true
end)end
end,
[7]=function(Q,c,g,b,K,j,bE,s,D)
return function()local a=g.cur
if not a or a.ev or a.fin then return false end
local u=a.q and g.here(a)if a.z<10 and not(u and a.m=='bus'and a.stop~=a.i)then b.err=c(-4843);return false end
return Q.tx(function()a.z=s(0,a.z-22);bE(a,{t=u and a.m=='bus'and 8 or 15})a.msg=c(-4844)if u and a.m=='bus'and a.stop~=a.i then local ai,ba=j(5),j(6);a.stop=a.i;a.pax=K(a.pax-ai+ba,2,40);a.load=D(100,a.load+6);a.msg=c(-4845)..ai..c(-4846)..ba..'.'end
return true
end)end
end,
[8]=function(Q,c,g,b,j,s,D)
return function(e)local a=g.cur;local Y=a.fin
return Q.tx(function()if e==5 then
if a.fuel<12 then b.err=c(-4854);return false end
a.fuel=a.fuel-10;a.late=a.late+8;Y.w=j(4);return true
end
a.fin=nil
local bb=(e-Y.w)%4
if bb==0 then a.load=D(100,a.load+8);a.msg=c(-4855)elseif bb==2 then a.load=s(0,a.load-25);a.msg=c(-4856);if j(100)<=5 then g.crash(a)end
else a.load=s(0,a.load-10);a.msg=c(-4857)end
if b.person.alive then g.arrive()end
return true
end)end
end,
[9]=function(R,E,c,bo,g,v,bw,b,q,K,r,s,D,F,A)
return function()local a,m,n=g.cur,E.current,b.person
local aO=a.back and a.h or a.to
local aR=s(1,A(a.used/60))if a.q and a.plan then a.late=A(a.used-a.plan)end
if m then m.leaveUntil=F()+r(aR/12)+6 end
n.energy=s(8,n.energy-A(a.z*0.7))
a.at=1;a.over=nil;a.used=0;a.late=A(a.late);a.load=A(a.load)if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c(-4858)end end
g.quiet=true
local ad=bw.ride(aR,'ride',q.Cities()[aO].cells[1])g.quiet=nil
if not ad or not n.alive then g.cur=nil;return end
g.km=g.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local ao,y=a.late+(a.out or 0),3
if ao>10 then y=y-1 end;if ao>45 then y=y-1 end;if ao>120 then y=y-1 end;if a.load<75 then y=y-1 end;if a.load<45 then y=y-1 end
if a.m=='call'then y=a.stars and s(0,a.stars-(y<2 and 1 or 0))or 0 end
y=s(0,y)local U=A(a.pay*({0.2,0.6,1,1.35})[y+1])g.n=g.n+1;g.best=s(g.best,a.d*10)n.cash=n.cash+U
local f=({c(-4859),c(-4860),c(-4861),c(-4862)})[y+1]
f=f..' '..(ao>5 and c(-4863)..ao or c(-4864))..'. '..v(bo[a.m])..': '..a.load..'%. '..c(-4865)..b.dollars(U)..'.'if m then
m.leaveUntil=0;m.shiftsDone=D(6,(m.shiftsDone or 0)+K(A(aR*2/8),1,4));m.lastShiftDay=F()
local ar=1+y;R.gainCraft(n,m.craftId or 19,ar);f=f..' '..R.craftName(m.craftId or 19)..' +'..ar..'.'end
if g.n%6==0 and g.n<=18 then f=f..c(-4866)end
b.log(c(-4867),q.title(q.Cities()[a.to])..'. '..f)
g.cur=nil;g.last=(a.msg and a.msg..' 'or'')..f
b.Items.syncHousing();b.screen='run'end
end,
[10]=function(Q,c,g,b,j,s,aY,as)
return function()local a,n=g.cur,b.person
if not a or not a.at then return false end
if n.energy<30 then b.err=c(-4868);return false end
if(b.hour or 8)>16 then b.err=c(-4869);return false end
return Q.tx(function()local p={};for e=#a.path,1,-1 do p[#p+1]=a.path[e]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=p,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
a.out=a.q and s(0,a.late)or nil;aY(a)if a.pax then a.pax=5+j(16)end
as(a);b.screen='run'return true
end)end
end,
[11]=function(ah,b,q,r,s,D)
return function(a)local bF=b.oy;b.oy=0
local O=a.at and#a.path or D(#a.path,r((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local bd=q.travel(a.path,O,a.m=='plane')local k,d=bd(a.path[O])if a.m=='plane'then
local aZ,P=bd(a.path[#a.path]);local B=s(1,((aZ-k)^2+(P-d)^2)^0.5)for e=34,D(B,420),22 do local i,x=k+(aZ-k)*e/B,d+(P-d)*e/B;local z,Y=i+(aZ-k)*12/B,x+(P-d)*12/B
if i>2 and i<478 and z>2 and z<478 and x>90 and x<425 then for p=-1,1 do b.line(i,x+p,z,Y+p)end end end
end
if a.wx and not a.at then ah.paint(a.q and a.wx or a.wx,86,428)end
b.cut(k-30,d-21,60,36);b.box(k-30,d-21,60,36);b.box(k-29,d-20,58,34);b.pic(a.m,k,d-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=bF
end
end,
[12]=function(Q,bj,aj,aE,bk,E,c,g,bq,br,ah,v,b,q,bx,ac,a0,r,aP,aS,s,A,bO,aq)
return function()local a,m=g.cur,E.current
if not a then
local w=g.mode()if not w then b.screen='jobs';return end
b.header(w=='call'and c(-4880)or c(-777),c(-4881)..g.n..c(-4882)..g.km)local d=80
if g.last then d=b.wrap(g.last,d,444,24,7)+12 end
local a8=g.offers()if#a8==0 then b.wrap(w=='plane'and c(-4883)or c(-4884),d,444,26)end
for e,l in ipairs(a8)do
b.card(8,d,464,96,function()g.last=nil;g.start(l)end)b.bold(18,d+8,q.title(q.Cities()[l.to]),290,22);b.bold(330,d+8,b.dollars(l.pay),110,22)b.text(18,d+40,l.d*10 ..c(-4885)..l.h,430,18)
b.text(18,d+66,w=='call'and v(bj[m.craftId])or w=='lorry'and c(-4886)..v(aj[l.g])or w=='train'and c(-4887)or w=='bus'and c(-4888)or c(-4889),430,17)
b.text(446,d+34,'›',20,24)d=d+104
end
if d<560 then b.wrap(w=='call'and c(-4890)or c(-4891),d+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local aO=a.back and a.h or a.to
bO(a)b.header(q.title(q.Cities()[a.back and a.to or a.h])..' - '..q.title(q.Cities()[aO]),a.at and c(-4892)or a0(a)..' · '..v(bx[a.wx])..c(-4893)..a.d*10-r(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c(-4894)..q.title(q.Cities()[a.to])..(a.late>5 and c(-4895)..a.late or c(-4896))..'. '..c(-4897),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c(-4898),function()if b.person.energy<15 then b.err=c(-4899)else Q.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c(-4900),a.todo and function()b.confirm(c(-4901),c(-4902),g.home,c(-4903))end or g.home)
b.btn(244,616,228,62,c(-4904),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
if a.q then
local H,a2=g.spare(a),a.t0+a.plan/60
b.text(16,418,c(-4905)..a0({clock=a2})..(a2>=24 and c(-4906)or'')..(H>=0 and c(-4907)or c(-4908))..ac(H),300,17)
else b.text(16,418,a.late>5 and c(-4909)..A(a.late)or a.late<-5 and c(-4910)..-A(a.late)or c(-4911),220,17)end
if a.pax then b.text(a.q and 324 or 246,418,c(-4912)..a.pax,a.q and 142 or 220,17)elseif a.m=='lorry'then b.text(324,418,v(aj[a.back and a.g%#aj+1 or a.g]),142,17)end
local aX=a.m=='train'and b.year<1956
aP(16,440,a.m=='lorry'and c(-4913)or a.m=='train'and c(-4914)or c(-4915),a.load)aP(246,440,aX and c(-4916)or c(-4917),aX and a.st or a.fuel)
aP(16,460,c(-4918),a.z)b.line(14,482,466,482)local d=488
if a.msg and not a.fin then d=b.wrap(a.msg,d,444,19,3)+4 end
if a.broken and b.Fix then return b.Fix.panel(a,d,'run')end
if a.ev then
local z=aE[a.m][a.ev]d=b.wrap(v(z[1]),d,444,22,4)+8
for e=1,2 do b.btn(8,652+(e-1)*62,464,58,v(z[e+1][1]),function()g.answer(e)end)end
return
end
if a.fin then
local Y=a.fin
if a.m=='train'then
d=b.wrap(c(-4919)..v(({{'1Cu','1Cu'},{'1Cv','1Cv'},{'1Cw','1Cw'}})[Y.w])..c(-4923)..v(({{'1Cy','1Cy'},{'1Cz','1Cz'},{'1C+','1C+'}})[Y.s])..c(-4927)..(Y.wx>1 and c(-4928)or c(-4929))..c(-4930),d,444,24,5)+10
for e,H in ipairs({{'1D3','1D3'},{'1D4','1D4'},{'1D5','1D5'}})do b.btn(8,594+(e-1)*60,464,56,v(H),function()g.brake(e)end)end
else
d=b.wrap(c(-4934)..v(bq[Y.w])..c(-4935),d,444,24,4)+10
d=586
for e,H in ipairs({{'1D8','1D8'},{'1D9','1D9'},{'1DA','1DA'},{'1DB','1DB'}})do b.btn(8+(e-1)%2*236,d+r((e-1)/2)*62,228,56,v(H),function()g.land(e)end)end
b.btn(8,d+124,464,54,c(-4940),function()g.land(5)end)
end
return
end
local f=aq(a)local i={}if f.hill>0 then i[#i+1]=c(-4941)end
if f.wood>0 then i[#i+1]=c(-4942)end
if f.water>0 then i[#i+1]=c(-4943)end
if f.river and a.m~='plane'then i[#i+1]=c(-4944)end
if f.night then i[#i+1]=c(-4945)end
if f.town and f.town~=g.here(a)then i[#i+1]=c(-4946)..q.title(q.Cities()[f.town])end
if a.q then d=b.wrap(c(-4947)..ah.ahead(a.sky,a.i)..'.',d,410,21,2)end
if d<570 then d=b.wrap(c(-4948)..(i[1]and table.concat(i,', ')or c(-4949))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local k=8+(e-1)*156
b.card(k,d,152,96,function()g.go(e)end)b.bold(k+4,d+8,v((a.m=='plane'and bk or br)[e]),144,20,true)b.text(k+4,d+38,a.m=='plane'and(a.wind[e]>0 and c(-4950)..a.wind[e]or a.wind[e]<0 and c(-4951)..-a.wind[e]or c(-4952))or s(1,A(g.minutes(a,e)))..c(-4953),144,16,true)
b.text(k+4,d+66,c(-4954)..g.risk(a,e)..'%',144,17,true)end
d=d+104
local h=a.q and 152 or 228
b.btn(8,d,h,56,c(-4955),g.halt)if aX then b.btn(a.q and 164 or 244,d,h,56,c(-4956),function()Q.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;aS(a,10);a.load=s(0,a.load-6);a.msg=c(-4957)end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,d,h,56,g.here(a)and c(-4958)or c(-4959),g.fill)end
if a.q then b.btn(320,d,152,56,c(-4960),g.onward)end
b.Rules.mark('run',440,566)end
end,
[13]=function(aw,V,R,E,c,v,b,j,s,D,F,A)
return function(N,bR)local a,n,m=V.cur,b.person,E.current
a.stars,a.text=N,bR
b.Odds.xp(2+N*3)if a.gig then a.gain=b.Gigs.done(a,N);return end
local ap=b.Runs and b.Runs.cur
if ap and ap.at and ap.todo then ap.todo,ap.stars=nil,N end
if#V.log<4 and(N==3 and j(2)==1 or N==0 and j(3)==1)then V.log[#V.log+1]={k=a.k,s=N,d=F()+15+j(40)}end
local f=''V.n=V.n+1;if N==3 then V.three=V.three+1 end
if m then
local U=N>0 and s(1,A(m.weeklyPay*({0.04,0.09,0.16})[N]))or 0
if U>0 then n.cash=n.cash+U;f=c(-4968)..b.dollars(U)..'. 'end
local ar=({1,1,2,4})[N+1];R.gainCraft(n,m.craftId or 3,ar);f=f..R.craftName(m.craftId or 3)..' +'..ar..'. 'if N==0 then n.stress=D(100,(n.stress or 0)+8);f=f..c(-4969)end
if N==3 then
n.mood=D(100,(n.mood or 60)+8)if b.Politics then b.Politics.addFame(m.cid,2)end
f=f..c(-4970)if V.three%5==0 then n.hasRec=true;f=f..c(-4971)end
end
end
a.gain=f
b.log(c(-149),v(aw[a.k].name)..': '..({c(-4972),c(-4973),c(-4974),c(-3607)})[N+1]..'.')end
end,
[14]=function(au,av,ac,j,r,aC)
return function(a,Z)a.w,a.h=Z==1 and 4 or 5,Z==3 and 5 or 4
local h,t=a.w,a.h
local C
for W=1,60 do
local O,ag,S=1,{[1]=true},{1}
while O~=h*t do
local l={}for B=1,4 do local k,d=(O-1)%h+au[B],r((O-1)/h)+av[B];if k>=0 and k<h and d>=0 and d<t and not ag[1+k+d*h]then l[#l+1]=1+k+d*h end end
if#l==0 then break end
O=l[j(#l)];ag[O]=true;S[#S+1]=O
end
if O==h*t and(not C or ac(#S-(h+t+1))<ac(#C-(h+t+1)))then C=S end
end
C=C or(function()local p={};for k=1,h do p[k]=k end;for d=2,t do p[#p+1]=d*h end;return p end)()local w={}for o=1,h*t do w[o]=({5,3,3,7,5})[j(5)]end
local function az(i,x)local z=x-i;return z==1 and 2 or z==-1 and 4 or z==h and 3 or 1 end
for e,o in ipairs(C)do
local i=e==1 and 4 or az(o,C[e-1]);local x=e==#C and 2 or az(o,C[e+1])
w[o]=(1<<(i-1))|(1<<(x-1))end
local aU=0
for o=1,h*t do local H=j(4)-1;local bS=w[o];w[o]=aC(bS,H)end
for W,o in ipairs(C)do for H=0,3 do local i=w[o];local e=W;local bG=e==1 and 4 or az(o,C[e-1]);local bH=e==#C and 2 or az(o,C[e+1]);if aC(i,H)==(1<<(bG-1))|(1<<(bH-1))then aU=aU+H;break end end end
a.m,a.need,a.n=w,aU,0
end
end,
[15]=function(aw,c,b,X,L,r,D,aC)
return function(a,d)local a9=aw.pipes.lit(a)local f=r(D(420/a.w,440/a.h));local a_=r(240-f*a.w/2)b.text(16,d,c(-5009)..a.n..c(-5010)..a.need,448,18);d=d+32
b.ink(a_-16,d+f/2-5,16,11);b.ink(a_+f*a.w,d+f*(a.h-0.5)-5,16,11)for o=1,a.w*a.h do
local k,aD=a_+(o-1)%a.w*f,d+r((o-1)/a.w)*f
b.box(k,aD,f,f)local am,an,u=k+f/2,aD+f/2,7
for B=1,4 do if a.m[o]&(1<<(B-1))~=0 then
local aM,aN=B==4 and k or B==2 and am or am-u,B==1 and aD or B==3 and an or an-u
local aL,aK=B%2==0 and f/2 or u*2,B%2==1 and f/2 or u*2
b.ink(aM,aN,aL,aK);if not a9[o]then if B%2==0 then b.cut(aM,aN+3,aL,aK-6)else b.cut(aM+3,aN,aL-6,aK)end end
end end
if a9[o]then b.ink(am-10,an-10,20,20)else b.ink(am-10,an-10,20,20);b.cut(am-7,an-7,14,14)end
b.hit(k,aD,f,f,X(function()a.m[o]=aC(a.m[o],1);a.n=a.n+1
local W,ad=aw.pipes.lit(a)if ad then L(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c(-5011))end
end),'piece')end
end
end,
[16]=function(E,c,bp,v,bu,b,X,j,L,r,s)
return function(a,d)local m=E.current;local u=bu[bp[m and m.craftId or 3]or 3]b.bold(16,d,c(-5024)..a.size..c(-5025)..a.size+a.over,448,22)
b.text(16,d+30,c(-5026)..a.max-a.n,448,18);d=d+66
local l,h=b.oy,40+a.over*1.7
b.ink(20,d+20,34,170);b.cut(26,d+30,8,150);b.ink(54,d+78,14,54)b.box(68,d+105-h,300,h*2);b.box(69,d+106-h,298,h*2-2)for e=0,7 do b.line(80+e*36,d+105-h,72+e*36,d+105+h)end
for e=0,18 do b.ink(68+e*16,d+64,9,2);b.ink(68+e*16,d+145,9,2)end
b.g:polyline({368,d+105-r(h)+l,386,d+85-r(h)+l,440,d+85-r(h)+l,440,d+105-r(h)+l,368,d+105-r(h)+l})b.text(372,d+52,c(-5027),60,16)d=d+226
if a.msg then b.text(16,d,a.msg,448,19,true)end
d=d+34
local aW=({3,2,1})[a.a]local ab={{9,3+aW},{4,aW-1>0 and aW-1 or 1},{1,0}}for e=1,3 do
local k=8+(e-1)*156
b.btn(k,d,152,92,'',X(function()local i,x=ab[e][1],ab[e][2];local a1=s(1,i-x+j(x*2+1)-1)a.over=a.over-a1;a.n=a.n+1;a.msg=c(-5028)..a1..c(-5029)
if a.over<0 then
if a.over==-1 then L(1,c(-5030))else L(0,c(-5031))end
elseif a.over==0 then L(3,c(-5032))elseif a.n>=a.max then L(a.over<=2 and 2 or a.over<=6 and 1 or 0,c(-5033)..a.over..'.')end
end))b.text(k+4,d+12,v(u[e]),144,16,true);b.bold(k+4,d+50,ab[e][2]==0 and'1'or s(1,ab[e][1]-ab[e][2])..'-'..ab[e][1]+ab[e][2],144,22,true)end
b.btn(8,d+106,464,58,c(-5034),X(function()L(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c(-5035)..a.over..'.')end))
end
end,
[17]=function(E,c,bn,aG,v,b,X,L,r)
return function(a,d)local m=E.current;local ak=not a.gig and m and m.craftId==23 and aG or bn
if not a.go then
d=b.wrap(ak==aG and c(-5064)or c(-5065),d,444,26)+12
for e,o in ipairs(a.s)do b.bold(60,d+(e-1)*46,e..'. '..v(ak[o]),380,26)end
b.btn(8,600,464,70,c(-5066):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',X(function()a.go=1 end));return
end
b.text(16,d,c(-5067)..#a.put+1 ..'?',448,21);d=d+36
for e=1,#a.s do b.box(8+(e-1)*77,d,72,40);if a.put[e]then b.text(10+(e-1)*77,d+12,v(ak[a.put[e]]),68,14,true)end end
d=d+60
for o=1,9 do b.btn(8+(o-1)%3*156,d+r((o-1)/3)*92,152,84,v(ak[o]),X(function()a.put[#a.put+1]=o
if#a.put==#a.s then
local ad=0;for e=1,#a.s do if a.s[e]==a.put[e]then ad=ad+1 end end
local aB=#a.s-ad
L(aB==0 and 3 or aB==1 and 2 or aB==2 and 1 or 0,aB==0 and c(-5068)or ak==aG and c(-5069)or c(-5070))
end
end))end
end
end,
[18]=function(j,bg)
return function(a,Z)for W=1,400 do
a.s={}for e=1,4 do local u=j(Z==1 and 2 or 3);local i=j(4);local x=i%4+1;if u==2 and j(2)==1 then i=e end;a.s[e]={u,i,x}end
a.n=j(2)==1 and 1 or Z==1 and 3 or j(3)local aQ,bi=0,0
for y=1,4 do if bg(a,y)==a.n then aQ=aQ+1;bi=y end end
if aQ==1 then a.who=bi;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for y=1,4 do if bg(a,y)==2 then a.who=y end end end
a.lives=2;a.loot=j(4)end
end,
[19]=function(c,bm,v,b,aH,X,L)
return function(a,d)d=b.wrap(c(-5080)..v(bm[a.loot])..c(-5081)..a.n..c(-5082),d,444,26,3)+14
for e=1,4 do
local f=a.s[e]b.card(8,d,464,92,X(function()if e==a.who then L(a.lives==2 and 3 or 1,c(-5083))
else a.lives=a.lives-1;if a.lives==0 then L(0,c(-5084))else b.err=c(-5085)end end
end))b.bold(20,d+12,v(aH[e]),430,20)local i,x=v(aH[f[2]]),v(aH[f[3]])b.text(20,d+48,f[1]==1 and c(-5086)..b.lower(i)..c(-5087)or f[1]==2 and(f[2]==e and c(-5088)or c(-5089)..b.lower(i)..c(-5087))or c(-5090)..b.lower(i)..c(-5091)..b.lower(x)..c(-5087),440,19)
d=d+100
end
b.text(16,d+4,c(-5092),448,18,true)end
end,
[20]=function(au,av,b,j,r)
return function(a,Z)local h,t=5,Z==1 and 4 or 5
local C
for e=1,60 do
b.pause(2)local al,H={},(Z==1 and 2 or 3)+j(2)-1
for p=1,H do local k,d
if p<=(Z==1 and 1 or 2)then k,d=j(h-2),j(t-2)else k,d=j(h)-1,j(t)-1 end
al[1+k+d*h]=true end
local aA,aV=0,0;for m=1,h*t do if not al[m]then aA=aA+1;if((m-1)%h+r((m-1)/h))%2==1 then aV=aV+1 end end end
local ay=aA-aV*2
if ay>1 or ay<-1 then goto again end
local af;repeat af=j(h*t)until not al[af]and(ay==0 or((af-1)%h+r((af-1)/h))%2==(ay>0 and 0 or 1))local S,ag,ax={af},{[af]=true},2500
local function by(m)local w=0;local k,d=(m-1)%h,r((m-1)/h)
for B=1,4 do local i,x=k+au[B],d+av[B];local z=1+i+x*h;if i>=0 and i<h and x>=0 and x<t and not al[z]and not ag[z]then w=w+1 end end;return w end
local function bh(O)if#S==aA then return true end
ax=ax-1;if ax<=0 then return false end
if ax%150==0 then b.pause(1)end
local k,d,l=(O-1)%h,r((O-1)/h),{}for B=1,4 do local i,x=k+au[B],d+av[B];local z=1+i+x*h
if i>=0 and i<h and x>=0 and x<t and not al[z]and not ag[z]then l[#l+1]={z,by(z)*10+j(9)}end end
table.sort(l,function(n,p)return n[2]<p[2]end)for W,z in ipairs(l)do ag[z[1]]=true;S[#S+1]=z[1]
if bh(z[1])then return true end
ag[z[1]]=nil;S[#S]=nil end
return false
end
if bh(af)then C=S;break end::again::end
C=C or{1,2,3,4,5,10,9,8,7,6}a.w,a.h,a.p,a.all,a.back=h,t,{C[1]},#C,0
a.free={};for o=1,h*t do a.free[o]=0 end;for W,o in ipairs(C)do a.free[o]=1 end
a.best=C
end
end,
[21]=function(c,b,ac,L,r)
return function(a,o,bP,bD)local a6=a.p[#a.p]if#a.p>1 and o==a.p[#a.p-1]then a.p[#a.p]=nil;a.back=a.back+1;return end
if bP[o]then return end
if o==a.best[#a.best]and#a.p<a.all-1 then b.err=c(-5094);return end
local bz,bA=ac((o-1)%a.w-(a6-1)%a.w),ac(r((o-1)/a.w)-r((a6-1)/a.w))if bz+bA~=1 then b.err=c(-5095);return end
a.p[#a.p+1]=o
if#a.p==a.all then L(a.back<=2 and 3 or a.back<=10 and 2 or 1,bD and c(-5096)or c(-5097))end
end
end,
[22]=function(at,R,c,bs,bt,v,I,b,q,j,a3,aT)
return function(P,G)local f,u=v(P),q.Cities()[G.cid]if f:find('{o}',1,true)then
local l
for W,p in ipairs(bt.townPeople(G.cid))do if p.name~=G.name and(not l or j(2)==1)then l=p end end
I.other=l and l.name
f=f:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,x)return'{o} '..(l and l.fem and x or i)end):gsub('{o}',(l and a3(l.name)or c(-5463)))
end
if f:find('{w}',1,true)then local l=aT(u);f=f:gsub('{w}',l and q.title(l)or c(-5464))end
f=f:gsub('{h}',a3(b.person.name)):gsub('{m}',(at.mayor(u):gsub('%%',''))):gsub('{r}',R.craftName(G.craftId)):gsub('{p}',u.items and u.items[1]and q.product(u,1)or'')
return bs.say({f,f},{f=G.fem,c=G.cid})end
end,
[23]=function(aF,I,aJ,j)
return function(bK,G,bQ)local k,_,aI=aJ(G),{},{}for W,p in ipairs(bK)do
local P=type(p[1])=='table'and p[1]or p
local a=P~=p and p[2]if not(a and not aF[a](k))and not(P~=p and p[3]and p[3]~=bQ)then
local h=P[1]or P[2]local t=#h*131+(h:byte(8)or 0)*7+(h:byte(-9)or 0)+(h:byte(14)or 0)local bc=false
for W,f in ipairs(I.seen)do if f==t then bc=true;break end end
aI[#aI+1]={P,t}if not bc then _[#_+1]={P,t};if a or(P~=p and p[3])then _[#_+1]=_[#_]end end
end
end
local aa=#_>0 and _ or aI
if#aa==0 then return''end
local y=aa[j(#aa)]I.seen[#I.seen+1]=y[2]if#I.seen>60 then table.remove(I.seen,1)end
return I.fill(y[1],G)end
end,
[24]=function(at,aF,bl,c,I,b,q,aJ,aT,F,bM,A)
return function(G)local n,k,u=b.person,aJ(G),q.Cities()[G.cid]
local aa={}local function T(bN,bB)aa[#aa+1]={bN,bB}end
if(n.illness or 0)>0 then T('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(n.stress or 0)>60 then T('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if n.energy<30 then T('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not k.job then T('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if k.m>=9 and b.Items and not b.Items.hasItem(17)and k.heat<12 then T('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if n.housing=='none'then T('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if n.cash>600 and not aF.boss(k)then T('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if k.job and(n.tenure or 0)>=0 and not n.hasRec then T('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local y=b.Goods.tip(G.cid);if y then T(y,y)end end
local h=aT(u)if h then
local U=A((at.meanWeeklyWage(h)or 20)*(at.econState(h).mult or 1))T('«В городе '..h.ru..' платят около $'..U..' в неделю. '..(h.now>0 and'Делают там: '..b.lower(q.product(h,1))..'».'or'Заводов нет, зато тихо».'),'"In '..h.en..' they pay about $'..U..' a week."')
if bM(G.slot,F(),2)==1 then bl.record(h.id,'jobs',c(-5465)..U..c(-151),G.name,false)end
end
local p=aa[(F()+G.slot+#I.seen)%#aa+1]I.seen[#I.seen+1]=-F()if#I.seen>60 then table.remove(I.seen,1)end
return c(p[1],p[2])end
end}