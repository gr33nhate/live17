return{[1]=function(I,u,L,_)
return function(f,cY,dJ,ai)
local cL,cG=1e9,-1e9
for e=2,#f,2 do cL=L(cL,f[e]);cG=u(cG,f[e])end
local bc,cC,dh={},false,0
local function au()if#bc>=4 then _(bc)end;bc={}end
for d=I(cL)+1,I(cG),cY do
local a6,q={},#f
for e=1,q,2 do
local i,z,b,p=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(z<=d)~=(p<=d)then a6[#a6+1]=i+(b-i)*(d-z)/(p-z)end
end
table.sort(a6)if#a6~=dh then au()end
dh=#a6
for e=1,#a6-1,2 do
local i,z=a6[e],a6[e+1]if dJ then i=i+(z-i)*(1-dJ)*(1+(d*7%5-2)*0.12);if ai then z=z-(z-i)*ai end end
if z-i>=1 then
if cC then i,z=z,i end;cC=not cC
if#a6>2 then _({i,d,z,d})else local E=#bc;bc[E+1],bc[E+2],bc[E+3],bc[E+4]=i,d,z,d end
end
end
end
au()end
end,
[2]=function(bi,du,u,L,_,an)
return function(k,l,N,w)w=w or{}local e=N/100
local function m(i)return k+i*e end
local function n(z)return l-z*e end
local p,bj=w.face or 1,w.coat or 1
local bW=w.arms or{15,46,-15,46}local function dO(cZ,b4,M,aR)local dz,dA=(cZ+b4)/2+(b4>=cZ and 3 or-3),(74+M)/2-5
bi(m(b4),n(M),u(1,3.4*e),2);du(m(dz),n(dA),3.8*e,m(b4),n(M),3*e,aR);du(m(cZ),n(73),4.8*e,m(dz),n(dA),4*e,aR)end
if w.hold then w.hold(m,n,e)end
dO(9*p,bW[1]*p,bW[2],bj)local M=89
if w.hat=='cap'then an({m(-8),n(M+3),m(-7),n(M+9),m(0),n(M+11),m(7),n(M+9),m(8),n(M+4),m(8+5*p),n(M+3),m(-8+5*L(0,p)),n(M+3)},1)elseif w.hat=='bowler'then an({m(-12),n(M+3),m(12),n(M+3),m(12),n(M+5),m(7),n(M+5),m(6),n(M+11),m(-6),n(M+11),m(-7),n(M+5),m(-12),n(M+5)},1)
elseif w.hat=='top'then an({m(-12),n(M+3),m(12),n(M+3),m(12),n(M+5),m(7),n(M+5),m(7),n(M+18),m(-7),n(M+18),m(-7),n(M+5),m(-12),n(M+5)},1)elseif w.hat=='helm'then an({m(-9),n(M+2),m(9),n(M+2),m(8),n(M+8),m(1),n(M+12),m(0),n(M+16),m(-1),n(M+12),m(-8),n(M+8)},3)
elseif w.hat=='scarf'then an({m(-8),n(M-8),m(-9),n(M+4),m(0),n(M+10),m(9),n(M+4),m(8),n(M-8),m(5),n(M-2),m(5),n(M+3),m(-5),n(M+3),m(-5),n(M-2)},4)elseif w.fem then an({m(-9),n(M-6),m(-9),n(M+5),m(-3),n(M+10),m(4),n(M+10),m(9),n(M+5),m(9),n(M-6),m(6),n(M-2),m(5),n(M+4),m(-5),n(M+4),m(-6),n(M-2)},1)
else an({m(-8),n(M),m(-7),n(M+7),m(0),n(M+10),m(7),n(M+7),m(8),n(M),m(5),n(M+4),m(-5),n(M+4)},1)end
if w.back then bi(m(0),n(M),7.4*e,1)else
if N>=60 then _({m(2*p-3),n(M),m(2*p-1),n(M)});_({m(2*p+2),n(M),m(2*p+4),n(M)});_({m(2*p),n(M-4),m(2*p+3),n(M-4)})end
bi(m(0),n(M),7.4*e,2,8*e)end
if bj~=2 and N>=56 and not w.back then an({m(-3),n(80),m(3),n(80),m(1),n(66),m(0),n(64)},2)end
if w.belt then an({m(-9),n(53),m(9),n(53),m(9),n(50),m(-9),n(50)},bj==1 and 2 or 1)end
if w.fem then an({m(-9),n(78),m(9),n(78),m(8),n(60),m(15),n(16),m(-15),n(16),m(-8),n(60)},bj)
else an({m(-10),n(78),m(10),n(78),m(11),n(60),m(11),n(44),m(-11),n(44),m(-11),n(60)},bj)end
local eQ=w.legs or(bj==1 and 4 or 1)local ag=w.step and 7 or 0
for j=-1,1,2 do local Y=j*(5+ag)an({m(Y-3),n(3),m(Y+3+4*u(0,p)),n(3),m(Y+3+4*u(0,p)),n(0),m(Y-3-4*u(0,-p)),n(0),m(Y-3-4*u(0,-p)),n(3)},1)
an({m(j*5-4.4),n(w.fem and 17 or 45),m(j*5+4.4),n(w.fem and 17 or 45),m(Y+3.4),n(3),m(Y-3.4),n(3)},w.fem and 2 or eQ)end
dO(-9*p,bW[3]*p,bW[4],bj)end
end,
[3]=function(d4,cs,b7,_,an)
return function(k,l,j,aA)local s,p,N,V=j,j*0.6,j*(aA and 0.9 or 0.45),j*0.42
an({k-s*0.24,l-N*0.2-1,k-s*0.24,l,k-s*0.08,l,k-s*0.08,l-N*(aA and 0.35 or 0.7),k-s*0.24,l-N*(aA and 0.35 or 0.7)},1)
for P=0,aA and 2 or 0 do for e=0,1 do local i,z=k-s*0.5+s*(0.12+e*0.5),l-N*(aA and 0.42+P*0.2 or 0.75);if not(P==0 and e==0 and not aA)then cs(i,z,s*0.16,j*0.13)end end end
cs(k+s*0.2,l-N-V-j*0.16,j*0.1,V*0.7)local i,z,b=k-s*0.56,k+s*0.5,l-N
an({i,b,i+p*0.35,b-V,z+p*0.1,b-V,z,b},4)
d4.hatch(z,b,z+p*0.5,b-3,z+p*0.5,l-3,z,l,3);_({z,l,z+p*0.5,l-4,z+p*0.5,b-4,z+p*0.1,b-V});b7({z,l,z+p*0.5,l-4,z+p*0.5,b-4,z+p*0.1,b-V,z,b})cs(k-s*0.5,b,s,N)end
end,
[4]=function(c,Q,a,dd,bi,a9,b7,_,dK,an,a4)
return function(al,ff)local k,d=240,190
Q.show('seal'..al,60,92,420,290,function()if al==0 then
for t=-1,1,2 do local i=k+t*40
for e=0,4 do _({i-24,d-46+e*20+t*3,i+24,d-46+e*20+t*3})end
local bk,dH=k+t*9,k+t*78
an({dH,d-72+t*4,bk+t*4,d-72-t*4,bk-4,d-50,bk+5,d-30,bk-5,d-8,bk+6,d+14,bk-4,d+36,bk+3,d+66,dH,d+70+t*4},t>0 and 3 or 2)
end
return
end
for h=0,5 do _({k-19,d-8+h,k-6,d+8+h,k+22,d-22+h})end
b7({k-20,d-8,k-6,d+14,k+23,d-22,k+22,d-16});b7({k-20,d-9,k-5,d+6,k-6,d+14})bi(k,d-2,33,2);bi(k,d-2,37,1)if al==3 then bi(k,d-2,43,2)end
if al>=2 then for t=-1,1,2 do for e=0,8 do
local i=dK*(0.42-e*0.12);local aI,aJ=k+t*a9(i)*60,d-2+a4(i)*60
local ae,ad=-a4(i)*t,-a9(i)*-1
local aN,aO=t*(a9(i)*0.55+a4(i)*0.85),a4(i)*0.55-a9(i)*0.85
an({aI,aJ,aI+aN*9-aO*5,aJ+aO*9+aN*5,aI+aN*21,aJ+aO*21,aI+aN*9+aO*5,aJ+aO*9-aN*5},t*(ae+ad)>0 and 1 or 3,1)
aN,aO=t*(-a9(i)*0.5+a4(i)*0.8),-a4(i)*0.5-a9(i)*0.8
an({aI,aJ,aI+aN*7-aO*4,aJ+aO*7+aN*4,aI+aN*15,aJ+aO*15,aI+aN*7+aO*4,aJ+aO*7-aN*4},1,1)end end end
for t=-1,1,2 do an({k+t*4,d+36,k+t*26,d+30,k+t*40,d+84,k+t*27,d+78,k+t*20,d+90},t>0 and 4 or 2)end
if al==3 then for e=0,35 do local i=e*dK/18;local V,j=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if a4(i)<0.75 then _({k+a9(i)*V,d+a4(i)*V*0.9,k+a9(i)*j,d+a4(i)*j*0.9})end end end
end)a.bold(10,296-a.oy,ff or c(dd[al+1][1],dd[al+1][2]),460,30,true)
end
end,
[5]=function(o,v,cx,L)
return function(ai,aR)local eJ=o.Cities()[ai]local aj={}for g,r in ipairs(o.Cities())do
if g~=ai and not r.ghost and r.country==eJ.country then
local U=aR=='work'and(r.now or 0)>0 or aR=='study'and r.services and r.services[2]and r.services[2].open>0
or aR=='fair'and r.class>=2 or aR=='audit'or aR=='aid'if U then aj[#aj+1]={g,cx(ai,g)-r.class*(aR=='fair'and 14 or 3)+v(16)}end
end
end
if#aj==0 then return nil end
table.sort(aj,function(i,z)return i[2]<z[2]end)return aj[v(L(3,#aj))][1]
end
end,
[6]=function(ab,bf,c,F,cn,ac,a,o,I,eL,x)
return function(g,aR,a_,ew,cB)local ai=o.S(a.hero)local N=eL(ai,g)ac.cur={c=g,h=ai,k=aR,s=x(),e=x()+a_+I(N/20),p=0,n=5+I(a_/2),d=-1,u={},f=cB,m=ew}local B=ab.current
if B and not cB then B.leaveUntil=ac.cur.e+4 end
ac.quiet=true
local U=cn.ride(N,'ride',o.Cities()[g].cells[1])ac.quiet=nil
if not U then ac.cur=nil;return false end
ac.cur.e=x()+a_
if B and not cB then B.leaveUntil=ac.cur.e+4 end
a.Items.syncHousing()a.log(c('şZñHS'),o.title(o.Cities()[g])..', '..F(bf[aR][1])..c(', : ')..a_..'.')
return true
end
end,
[7]=function(cg,K,aL,ab,ap,c,c9,at,F,ac,a,bh,v,u,x)
return function(D)local b,i,f=ac.cur,cg[D],a.person
if not b or not ac.away()or b.u[D]then return false end
if x()>b.e then a.err=c('÷HPRFKBZ.');return false end
if f.energy<i[3]+4 then a.err=c('øCQÊXHDGÀL@ô');return false end
if i[6]=='gift'and f.cash<4 then a.err=c('ø $4.');return false end
if not bh.spend(i[2]*60)then return false end
return K.tx(function()b.u[D]=1
f.energy=u(0,f.energy-i[3])local U=i[5]==0 or v(12)<=(f.stats[i[5]]or 5)+2
local Y,c0,bp=U and i[6]or i[8],U and i[7]or i[9],U and i[4]or 0
local j=F(c0)local ev=ab.current and ab.current.craftId or 11
if Y=='pal'then
local q=aL.mayor({originId=b.c*31+D*7+x()})ap.addContact(q,F(c9[v(#c9)]),b.c,14)j=j..c(' øU*+Z]')..q..'.'elseif Y=='bribe'then
local q=8+v(10);f.cash=f.cash+q;f.mood=u(0,(f.mood or 60)-8);j=j..' +$'..q..'.'if v(100)<=25 and a.EduLaw then a.EduLaw.openCase(b.c,c('õÚèAÓê'),90,14,3);j=j..c(' õ .')end
elseif Y=='gift'then f.cash=f.cash-4;b.g=1
elseif Y then
local t={}for e,ad in pairs(Y)do if e=='p'then bp=ad elseif e=='craft'then t.craft={ev,ad}else t[e]=ad end end
j=j..' '..at.fx(f,t,{})end
if bp~=0 then b.p=u(0,b.p+bp);if bp>0 then b.d=x()end end
ac.msg=j..(bp~=0 and c(' ı: ')..(bp>0 and'+'or'')..bp..'.'or'')
return true
end)end
end,
[8]=function(T,ab,ap,c,at,ac,a,S,L,x,J)
return function()local b,B,f=ac.cur,ab.current,a.person
local l=ac.grade()ac.cur,ac.msg=nil,nil
ac.count=ac.count+1
local j=''
if b.g then
for aa,e in ipairs(ap.contacts)do if e.cid==b.h then e.trust=S((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=L(100,(a.Family.p.love or 50)+6)end
f.mood=S((f.mood or 60)+4,0,100)j=c(' Ğ“àğùj wNUJr.')
end
if b.f then
for aa,P in ipairs(a.Biz.firms)do if P.id==b.f then
local E=({1,1.12,1.25,1.4})[l]if E>1 then P.deal={m=E,w=8};j=j..c(' Ğ—:  +')..J((E-1)*100)..c('%WBÏsI=R.')end
end end
elseif B then
local ay=J(B.weeklyPay*({0,0.1,0.25,0.45})[l])if ay>0 then f.cash=f.cash+ay;j=j..c(' À $')..ay..'.'end
local aC=({0,1,3,6})[l]+(b.k=='study'and l>1 and 3 or 0)if aC>0 then T.gainCraft(f,B.craftId or 3,aC);j=j..' '..T.craftName(B.craftId or 3)..' +'..aC..'.'end
if l==4 or l==3 and b.k=='study'then
f.hasRec=true
if(B.raises or 0)<6 then B.basePay=(B.basePay or B.weeklyPay)+(l==4 and 3 or 2);B.raises=(B.raises or 0)+1;B.weeklyPay=ab.effectivePay(f,B.basePay,B.craftId or 3);j=j..c(' Ğ–JUñCLI$')..B.weeklyPay..c('PW=Rö.')end
elseif l==1 then f.stress=L(100,(f.stress or 0)+10);ac.next=x()+90 end
B.leaveUntil=0
end
a.log(c('şZñHS'),({c('õLÄrIA s.'),c('÷ÑŠÕ~FSPô'),c('ıRERd.'),c('÷ÑŠÕ~AÆÿô')})[l])
at.push('trip_end',{c=b.c,g=l,m=j})end
end,
[9]=function(K,ab,bf,c,ac,a,o,cx,eG,u,J)
return function(P)local ai,f=o.S(a.hero),a.person
if ac.cur then a.err=c('õiìCÔÕô');return false end
if not ai or ai~=P.cid then a.err=c('úNùiMo×CR]KÕCŞ.');return false end
if P.deal then a.err=c('äë^uHPDAÿÁWCÖK@.');return false end
local g=ac.place(ai,'fair')if not g then a.err=c('õDÏÔÒàAV:Wì@ eÔãCP*DNô');return false end
local b_=14+J(cx(ai,g)*1.2)+4*bf.fair[3]
a.confirm(c('ÀUÕAUWBÖDË?'),o.title(o.Cities()[g])..c(', : ')..bf.fair[3]..c('GĞ‘~VFD@ÜàOù]')..a.dollars(b_)..c('GĞ§s ŞCÑŠÕTFs ãCqëUWBÏsI=R.'),function()
if f.cash+u(0,P.cash)<b_ then a.err=c('ø ')..a.dollars(b_)..'.';return end
ab.guardLeaveTown(o.Cities()[g].cells[1],function()K.tx(function()a.Biz.payFrom(P,b_);if eG(g,'fair',bf.fair[3],0,P.id)then a.screen='mission'end;return true end)end)
end,c('Ğ•'))end
end,
[10]=function(cg,bf,c,F,ac,a,o,I,bl,x)
return function()local b=ac.cur
if not b then a.screen=o.S(a.hero)and'place'or'map';return end
local dI=x()>=b.e
a.header(c('şZñHS'),o.title(o.Cities()[b.c])..c(' İàJÙI*')..bl())a.bold(16,76,c('÷'),100,19)for e=1,b.n do local s=I(300/b.n);local k=120+(e-1)*s;if e<=b.p then a.ink(k,80,s-5,14)else a.box(k,80,s-5,14)end end
a.bold(424,76,b.p..'/'..b.n,50,19)local d=a.wrap(ac.msg or F(bf[b.k][2])..c(' Ğ *@IÕzR ÛCŞÁMXØÃ.'),106,444,22,5)+8
if ac.away()then
for D,i in ipairs(cg)do
if(not i[10]or i[10]==b.k)and d<560 then
local dn=b.u[D]a.card(8,d,464,58,not dn and not dI and function()ac.act(D)end or nil)a.bold(18,d+6,F(i[1]),440,18)a.text(18,d+31,dn and c('ìCRd')or i[2]..c('  İXHDI-')..i[3]..(i[4]>0 and c(' Â·  +')..i[4]or i[4]<0 and c(' Â·  ')..i[4]or'')..(i[5]>0 and c(' İSÔÕÁ')or''),440,16)
d=d+64
end
end
else a.wrap(c('õWCåeCZñHçïLÄ[Z*Ø&öŞFe QÚ.'),d,444,24);d=d+80 end
local l=ac.grade()a.btn(8,622,464,58,c('õLÄ[Z*İ')..({c(''),c(' '),c(''),c('ÿ')})[l],function()
if dI or l>=3 then ac.back()else a.confirm(c('õLÄ[NCHS?'),c('ıREÿÁWCRd]sAKAÅV.'),ac.back,c('õ'))end
end)a.bottom(a.go('place'))
end
end,
[11]=function(c,bU,en,a,o)
return function(fg)local f=a.person
local c7,y,A,cl=a.EduLaw,a.Politics,a.Biz,a.Jobs
if c7 and(c7.prisonDays or 0)>0 then return c('Ğ—öÁ')end
if y and y.mayorCid>0 then return c('ĞœÑ . ')..o.title(o.Cities()[y.mayorCid])end
local aA,q,dl
for aa,P in ipairs(A and A.firms or{})do if P.illegal then dl=true else q=(q or 0)+1;if not aA or P.fmt*10+(P.level or 1)>aA.fmt*10+(aA.level or 1)then aA=P end end end
if aA then
local fe=aA.fmt==9 and c('Ğ¥ğ Oê')or aA.fmt>=5 and((aA.level or 1)>=3 and c('Ğ—')or c('õ×Rù Ñ„hç'))or aA.fmt>=3 and c('Ğ¥ğ DLÃ')or c('À=hOQR')
return fe..(q>1 and c(', : ')..q or'')end
if dl then return c('Ğ¢@Ï*Rù')end
if cl and cl.current then return cl.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and bU.freed then return c('Ğ‘ öÁ')end
return bU.vetText(f)or en.originTitle()end
end,
[12]=function(T,c,bU,a,o,S,v,u)
return function(f,a_)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=c('ĞœÑBÅhÉö.');return false end
local a3,cT,dm=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if a3 then a.Jobs.quit();a3.shiftsDone,a3.owed,cT=0,0,f.cash end
local ez=a.noEvents;a.noEvents=true
local bH=a.Week.newLedger(f)for aa=1,a_ do
f.satiety=u(f.satiety,60);f.energy=u(f.energy,60);f.illness=0;f.health=u(f.health,45)bH.stopReason=nil;f.cash,f.rentDebt=u(f.cash,cT),dm
if a.Week.passNight(bH,'dorm')=='dead'then break end
end
a.noEvents=ez
if not f.alive then return''end
T.gainCraft(f,24,18);f.cash=u(f.cash,cT)+45;f.rentDebt=dm
f.stress=S((f.stress or 0)+28,0,100)local au,h='',v(100)local dx=v(100)<=25+T.craftLevel(f,24)/4
if h<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return c('õWCêÄr.')
elseif h<=30 then f.health=u(20,f.health-30);au=c('Ğ ñO]yùP ÙTJG')end
if a3 and o.S(a.hero)==a3.cid then a.Jobs.current=a3;f.job,f.jobTitle=a3.roleId,a3.posTitle..' Â· '..(a3.employer or'');au=au..c('ĞœÆEoN&CNOÒG')end
f.vet={y=a.year,w=1,m=dx and 1 or 0,live=1}bU.add(c('Ğ¤. ')..au,true)return c('ıByùBFpAAÍFM&e*OMåG')..au..(dx and c('øBÇA=JG')or'')..c('Ğ§s ÃTÌP+FMÕPf.')
end
end,
[13]=function(ap,c,R,at,a,o,v,I,u,L,x)
return function(a_)local g=o.S(a.hero)local a5=a_>7 and R.town(g)or g
R.from=nil
if a5 and a5~=g then
R.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(a5);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()ap.onArrive(a5);if a.Store.swapActiveTown then a.Store.swapActiveTown(a5)end
a.log(c('÷'),c('õPs eCöWVGĞ­áKFPÅ ÁÃFfuhÕòåe ')..o.title(o.Cities()[a5])..'.')end
if a_>7 and a.Purse then a.Purse.seize()end
R.act,R.resp,R.guard,R.dig,R.total,R.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,a_,0
R.terms,R.asked,R.next=R.terms+1,-99,x()+8+v(4)at.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local y=a.Politics
if y then
for g,P in pairs(y.fame)do y.fame[g]=P<0 and P or I(P*0.45)end
if a.Mayor then a.Mayor.fall(c('ÀhUpPD~P^~:PiãCÅÑ.'))end
end
for aa,b in ipairs(ap.contacts)do b.trust=u(5,I((b.trust or 14)*0.75))end
if R.terms<=2 then at.push(R.terms==2 and'jail_back'or'jail_first',{})else R.next=x()+3 end
end
end,
[14]=function(K,aD,T,c,R,a,S,v,I,x)
return function()local f=a.person
local z=a.Code.board()-R.served
if z>0 then return false,R.kind=='death'and c('ÀhUpÁÍ íëAZrWCV.')or c('ÀHßØLÕ]')..a.Code.span(z)..'.'end
if x()-R.asked<14 then return false,c('şZr^wNV[NPzC=R.')end
return K.tx(function()R.asked=x()local et=S(R.guard-10+f.stats[5]*2+I(T.craftLevel(f,14)/3)-R.terms*8-(R.kills or 0)*12,3,92)
if v(100)<=et then
aD.prisonDays=1;R.kind,R.kill=nil,nil
a.err=c('şZr^f~f]qBÖ^wXÍ.')else a.err=c('şZr[&ëJGÀZöMN&BAeC&dO^ Nd.')end
return true
end)end
end,
[15]=function(K,aD,c,R,a,o,I,u,L)
return function(U)local f=a.person
return K.tx(function()R.e=nil
if U then
local bl=aD.prisonDays
aD.prisonDays=0
local g=o.S(a.hero)or 1
local cJ=aD.openCase(g,c('À'),200,L(25*365,bl)+40+L(365,I(bl/4)),10)cJ.kills=R.kills;R.kind,R.kill,R.kills=nil,nil,nil
if a.Past then a.Past.add(c('ÀwÎ  öGĞ¢LIf ÿMåÑÛ*DNô'),true)end
a.err=c('õWBYGĞ—ByÚI*CLyINOù.')a.screen=o.S(a.hero)and'place'or'map'else
R.dig=20;R.guard=u(0,R.guard-30)local aG=R.late(25);aD.prisonDays=aD.prisonDays+aG;R.total=R.total+aG;f.health=u(8,f.health-10)
a.err=c('À  . ÷ +')..a.Code.span(aG)..'.';a.screen='prison'end
return true
end)end
end,
[16]=function(dY,K,aD,c,R,F,a,o,L)
return function()local f=a.person
if not a.jailed()then a.screen=o.S(a.hero)and'place'or'map';return end
if R.e then a.screen='escape';return end
local p=aD.prisonDays
a.header(c('Ğ¢öBeB')..o.title(o.city(a.hero)),a.Code.left()..(R.terms>1 and c(' Â·^HWZL ')..R.terms or''))a.bar(70,c('Ğ—'),f.health,100)a.bar(102,c('ø'),f.stress or 0,100)
a.bar(134,c('Ğ£'),R.resp,100)a.bar(166,c('ú'),R.guard,100)a.bold(16,202,c('Ğ§s qÚiO'),448,19)for D,i in ipairs(dY)do
local d=230+(D-1)*60
local dG=R.act==i[1]a.card(8,d,464,55,function()K.tx(function()R.act=i[1]end)end)
if dG then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dG and'â— 'or'')..F(i[2])..(i[1]=='dig'and R.dig>0 and' Â· '..R.dig..'%'or''),440,19)a.text(20,d+30,F(i[3]),440,16)end
a.btn(8,598,110,56,c('ı'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,c('ø'),function()a.Week.advanceTurn(L(7,p))end)a.btn(244,598,110,56,c('Ğœù'),function()a.Week.advanceTurn(L(30,p))end)a.btn(362,598,110,56,p<365 and c('ı ù')or c('Ğ“'),function()a.Week.advanceTurn(L(365,p))end)
if R.dig>=100 then a.btn(8,660,149,56,c('Ğ‘!'),function()a.confirm(c('Ğ‘ÈÎXWö?'),c('Ğ•òKöFHPNDÊoyÚö DGĞ•òÁFf MrÈåÑÛ*DNô'),R.escape,c('Ğ‘'))end)
else a.btn(8,660,149,56,c('ı'),function()local U,E=R.parole();if not U then a.err=E end end)end
a.btn(165,660,150,56,c('À'),a.go('plea'))a.btn(323,660,149,56,c('Ğœö'),a.go('menu'))a.text(16,728,c('øBYCRBMÕPfG÷àIqHÊÑhö'),448,17)
a.text(16,750,c('AìWBAX.'),448,17)end
end,
[17]=function(c,O,X,a,x)
return function(g)local f=a.person
local a2=a.Past and a.Past.hero(f)or 0
local aE=a2>0 and 35 or 45
local eu=not(f.traits and f.traits.record)or x()-(a.Past and a.Past.freed or 0)>=1095
return{{c('QÆMY'),(f.edu or 1)>=2},{c('ÆdDI')..X.getFame(g)..c('  ')..aE,X.getFame(g)>=aE},{c('KXBD')..(a2>0 and c(' (HöPÍWCÄd)')or''),a2>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c('ÁCåÑZ e'),f.housing~='none'and f.homeCid==g},{c('ÊàABK=OC3 X'),eu},{c('ÊRB^'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(' ')..a.dollars(O.deposit(g)),f.cash>=O.deposit(g)},}end
end,
[18]=function(K,aL,c,O,X,a,o,x)
return function(g)for aa,b in ipairs(O.checks(g))do if not b[2]then return false,c('øCÖK@EU]')..b[1]..'.'end end
if X.mayorCid>0 then return false,c('õ  Ñ.')end
if x()-X.lastRunDay<182 then return false,c('÷=öÿCÖpiLÕ ')..(182-x()+X.lastRunDay)..c(' .')end
return K.tx(function()local f=a.person
f.cash=f.cash-O.deposit(g)X.lastRunDay=x()O.camp={cid=g,day=x()+28,pts=0,deb=x()+12}
a.log(c('õ'),c('õiSŞMåÑæGĞ“YÙUOCLÕ 4W=RFLOí')..aL.mayor(o.Cities()[g])..'.')return true
end)end
end,
[19]=function(c,O,da,X,at,a,o,v,I,u,L,x)
return function(f,g,bH)local q=O.mood(g)if X.approval[g]>65 then q=q-1 end
if o.S(a.hero)~=g then O.away=O.away+1;if O.away>=2 then q=q-4 end else O.away=0 end
if O.debt>0 then O.debt=u(0,O.debt-(O.debtWk or 1));if O.debt==0 then O.debtWk=nil end end
O.susp=u(0,O.susp-1)if O.susp>8 and v(100)<=O.susp/3+L(10,O.took/X.base(g)*20)then
local bN=O.took
a.Purse.owe(g,bN)local cJ=a.EduLaw.openCase(g,bN>0 and c('şdNDÏ')or c('õ'),120+I(L(bN,4000000)/4),a.Purse.term(g,bN),7);if a.Code.grand(g,bN)then cJ.grand=1 end
if bH then bH.stopReason=c('Ğ WB=PÚGø+@^.')end
O.susp=0
return 0
end
if x()>=O.next and o.S(a.hero)==g and X.mayorCid==g then
local e=da[v(#da)]if e~=O.last and at.push(e,{c=g})then O.last=e;O.next=x()+12+v(12)end
end
return q
end
end,
[20]=function(K,T,c,d9,O,X,F,a,o,v,eB,I,u,L,x)
return function()local g=X.mayorCid
local f=a.person
if g<=0 or o.S(a.hero)~=g then a.screen='politics';return end
local r=o.Cities()[g]local fa,c1,dg=X.ensureCityGov(g)local e_,e5,dB=X.cityBudgetNumbers(g)
local function az(a1)return function()local U,E=a1();if not U then a.err=E or c('÷ .')end end end
a.header(c('ĞœÑ: ')..o.title(r),c('ëo')..a.Purse.short(c1)..c(' İXwOC')..dg..'%')
a.tabs({c('Ğ‘ö'),c('÷'),c('ı'),c('Ğ“')})if a.filter==1 then
local d=206
for aa,bd in ipairs(d9)do
local b6,eA=O.level(g,bd[1]),eB(r,bd)a.bold(14,d+4,F(bd[2]),226,19)if eA then
for e=1,6 do local k=14+(e-1)*26;if b6>=e*25 then a.ink(k,d+33,22,12)else a.box(k,d+33,22,12)end end
a.text(176,d+29,b6..'%',50,18)a.bold(222,d+28,a.Purse.short(O.cost(g,bd)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',bd[1])end,F(bd[2]))a.btn(318,d+4,74,48,'-',az(function()return O.change(g,bd[1],-25)end))a.btn(398,d+4,74,48,'+',az(function()return O.change(g,bd[1],25)end))
else
a.text(14,d+30,c('åeCVFöAÕM^Ù='),296,16)a.btn(318,d+4,154,48,c('ÀàHT'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,c('ø ')..fa..'%',226,20)
a.btn(244,d+4,110,48,'-2%',az(function()return X.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',az(function()return X.adjustTax(g,2)end))d=d+60
a.text(14,d,c(' ')..a.Purse.short(e_)..c(' İNXi')..a.Purse.short(e5)..c(' Â·  ')..(dB>=0 and'+'or'')..a.Purse.short(dB)..c('/'),452,18)
local aS=O.mood(g)a.wrap(c('øDHOCMöV]')..(aS==0 and'0'or(aS>0 and'+'or'')..string.format('%.1f',aS))..c('%PW=RöGøC50%ÔUoO*qæÉVÌFA0% qæÉöÌPô'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local aj,i,z=a.Town.menu(g,0,7,606)local dT=a.Town.site(g)for h=i,z do
local E=aj[h]local j=E[1]local l=type(j)=='number'and(r.services[j]or r.business[j])local bY,ce=0,nil
for aa,w in pairs(a.Town.own[g]or{})do if w.k=='m'and w.s==tostring(j)then if w.w then ce=L(ce or 99,w.w)else bY=bY+1 end end end
local bD=j=='park'and bY+((r.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or u(l and l.open or 0,bY)a.bold(14,d+3,F(E[2]),300,19)a.text(14,d+28,(ce and(c('DHTÌF=R]')..ce)or(bD>0 and c(': ')..bD or c('')))..' Â· '..a.Town.effect(g,E),316,16)
local b5=dT and a.Works.plan(g,dT,'build',tostring(j),'city')a.btn(336,d+2,136,48,b5 and a.Purse.short(a.Works.usual(g,b5))or c('ÊsÒ'),function()if b5 then a.Works.tender(b5)else a.err=c('÷wXd*sòåeCÅàJÙ]Û-t+EÆ.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,c('À×:^dFsé'),function()a.Town.show(g)end)a.btn(244,664,228,56,c('õ '),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c('ú'),dg,100)a.text(16,246,c('ıEÖeW=R]')..X.termWeeksLeft..c(' İJUñC$')..X.mayorSalary()..c('/= Â·^Hí')..(O.terms+1)..c('  3'),448,17)
local d=276
local function z(eP,a1)a.btn(8,d,464,54,eP,a1);d=d+60 end
z(c('À  Â· 3  Â·  +4'),az(function()if x()-O.meet<7 then return false,c('ÀhÁÍ*@INPW=Rö.')end
if not a.Week.spend(180)then return false,a.err end
return K.tx(function()O.meet=x();X.changeApproval(g,4);T.gainCraft(f,16,2);f.stress=L(100,(f.stress or 0)+5);a.err=c('÷eíRUFhùÈÏsIÓÜXo×XdD.');return true end)
end))z(c('ÀHß@Î  DYùiİ2 '),az(function()if x()-O.grant<90 then return false,c('ÀHßØNP AyùGĞ•ÿÁ ')..(90-x()+O.grant)..c(' .')end
if not a.Week.spend(120)then return false,a.err end
return K.tx(function()O.grant=x()local U=v(100)<=35+I(T.craftLevel(f,16)/2)+f.stats[5]*2
local q=X.big(g,120+(r.class or 1)*110)if U then X.treasury[g]=c1+q;a.err=c('÷YùBJB')..a.dollars(q)..'.'else a.err=c('÷YùB&V~]ûıLTyü.')end
return true
end)end))z(O.debt>0 and c('Ğ“eÃ*qÁ]àJÙI')..a.dollars(O.debt)or c('õÚIeÃ*qÁ ')..a.dollars(X.big(g,600)),az(function()if O.debt>0 then return false,c('Ğ“fT[E')..a.dollars(O.debtWk or 1)..c('PW=Rö.')end
return K.tx(function()O.debt,O.debtWk=X.big(g,690),X.big(g,24);X.treasury[g]=c1+X.big(g,600);a.err=c('şoKK@ïNME')..a.dollars(O.debtWk)..c('PW=RöFuHù@j.');return true end)
end))a.btn(8,d,228,54,c('õÚI ëÍ^'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,c('Ğ‘ÈBNOù'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,c('ÀLUÈe'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,c('Ğ£Aå&DË'),function()a.confirm(c('Ğ£AÔDBÑN?'),c('÷=öÿCÖpWCNCs LÕÔX.'),function()K.tx(function()O.fall(c('õiòå&DË.'));a.screen='politics';return true end)end,c('Ğ£'))
end);d=d+60
if X.lastActionMsg then d=a.wrap(X.lastActionMsg,d+6,444,22,3)end
a.wrap(c('úwOCOC22% ~AëoOC=RdEpBåÄ:^UÊOÊfGıC=RAÅeBÛCDMYÙU.'),u(d+6,660),444,21,3)
else
local p=r.d
local d=212
local function cb(q,ad)a.bold(16,d,q,170,19);for e=1,10 do local k=190+(e-1)*22;if e<=ad then a.ink(k,d+4,18,14)else a.box(k,d+4,18,14)end end;a.bold(416,d,tostring(ad),50,20,true);d=d+36 end
cb(c('Ğœù'),p.care);cb(c('Ğ§'),p.clean);cb(c('À'),p.safe);cb(c('ı'),p.road)
d=d+6
local function aY(i,z)a.text(16,d,i,270,18);a.bold(280,d,tostring(z),186,19,true);d=d+30 end
aY(c('Ğ–'),a.num(p.pop));aY(c('Ğ˜ÿ '),a.num(p.seek));aY(c('Ğ‘'),a.num(p.poor));aY(c('À'),a.num(r.firms))
aY(c('Ğ X~ÙIALEBX'),a.num(p.births)..' / '..a.num(p.deaths))local V,ak=a.Past.ruinText(g)if V then d=a.wrap(c('Ğ“ePÙD+ÒÉVÌ]')..V..'.',d+4,444,22,2)end
a.btn(8,648,228,60,c('À× eŞ'),function()a.Town.show(g)end)
a.btn(244,648,228,60,c('ÀY+^XS'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[21]=function(aL,aq,bV)
return function(g,D,eX)local w=aq.plan(g)[D]local V={k='lot',c=eX}if w.t=='obj'then V.b,V.bk='bld',w.k
elseif w.t=='park'or w.t=='church'or w.t=='bank'or w.t=='club'then V.b,V.bk='bld',w.t
elseif w.t=='own'and w.o.k=='m'then V.b,V.bk='bld',tonumber(w.o.s)or w.o.s
elseif w.t=='own'and w.o.k=='clear'then V.b=nil
elseif w.t=='free'then V.b=nil
elseif aq.LAND[w.t]then V.b=w.t
else return false end
bV.drop(g,w)aq.own[g]=aq.own[g]or{}aq.own[g][D]=V
aq.touch();aL.refresh()return true
end
end,
[22]=function(K,aw,aq,a,o,bV,u,J)
return function(g,D)local w=aq.plan(g)[D]local h=w.t=='own'and w.o
if not h or h.k~='firm'then return false end
local P,q=bV.firm(h.f)if not P then return false end
return K.tx(function()if(P.acqK or 0)>0 then bV.drop(g,{t='obj',k=P.acqK,u=P.acqU})end
local e3=aw.retail(P)aw.closeAndSellFirm(q)aq.own[g][D]={k='lot',b='bld',bk=e3 and 19 or 13,c=u((aq.own[g][D]or{}).c or 0,J(aq.land(g,D)+(a.Items.homePrice(o.Cities()[g])or 400)*0.3))}for B,t in pairs(aq.own[g])do if t.f==P.id and t.k~='lot'then aq.own[g][B]={k='lot',b='bld',bk=13,c=u(t.c or 0,20)}end end
aq.touch()return true
end)end
end,
[23]=function(K,c,y,X,a,o,v,ey,eE,aK,bG,u,L,x,J,bq,dS,e9)
return function(g,h,q)local f=a.person
if f.cash<q then return false,c('øCQÊ')..a.dollars(q-f.cash)..'.'end
if x()-ey(g,h)<60 then return false,c('õf ìCÖD~ABêGÀXTCÇ yù.')end
if(h.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return K.tx(function()local be,aE=bq(g,h),y.need(g,h)
h.n=(h.n or 0)+1
if not e9(g,h)then
bG(g,h,0);dS(g,h)X.addFame(g,-5)if v(100)<=20+y.law(g)*5 then
a.EduLaw.openCase(g,c('À'),J(L(q,400)/2),15,7)y.msg=aK(h)and be..c('uLyTÉÊ@AFAKÚGÀéÚCDòBSÑ„ZGı@AêÄÒF LÕW=Rö.')
or be..c('WÊdËÔ DYZïXM~ùéLGı@AàJrIPfFØ LÕW=Rö.')else y.msg=be..c('^&hMoÃêFKZWBf]ûäLTGĞ˜zêIqHC Û*DeÍü.')end
a.log(aK(h)and c('Àù')or c('ĞœÑ'),c('õÚËWChÒ.'))return true
end
if q<aE then
bG(g,h,1)if h.n>=4 or q<aE*0.2 and h.n>=2 then
dS(g,h)y.msg=be..c('PDÁ]ûĞœ^PjAN ëÁdCsüGÀÇ yù^öBCÅXT.')
else
h.say=q<aE*0.35 and c('ûĞ­to? Ğ¯WCö üG÷BÎEwR.')or q<aE*0.7 and c('ûĞ¯uEGĞ“UpTCHF+dEHü.')
or c('ûÀANJGĞ•ÿÁ -IHü.')end
return true
end
f.cash=f.cash-q
bG(g,h,1)if h.k=='plot'then y.take(g,h.i,q)elseif h.k=='permit'then y.perm[y.key(g,h.f,h.b)]={t=x()+180,d=h.d};if y.app and y.app.c==g then y.app=nil end
elseif h.k=='case'then a.EduLaw.legalCase=nil
elseif h.k=='roof'then y.roof[g]={e=y.epoch(g),t=x()+180}elseif aK(h)then local ag=a.Street.get();ag.cop[g]=y.chiefEra(g);local Z=o.Cities()[g].country;ag.heat[Z]=u(0,(ag.heat[Z]or 0)-20)end
y.trail[#y.trail+1]={c=g,s=q,r=eE(g,h,q),w=12,h=aK(h)and 1 or nil}y.msg=be..(h.k=='plot'and c('^OÊÇË]ûĞ—ŞOChÈÉhÍGıFÎXüGĞ£DPFJCREBKZ.')
or h.k=='permit'and c(' DMÈÅ]ûĞ­YPWÁÍ ÇSüGĞ OCDÊKX.')or h.k=='roof'and c(' hÊoSCeBÇÜÊWÁ]ûĞ—yIÁ^KÃdüGÀYXBáÜV.')
or aK(h)and c(' ×ÁMÃêM^Ñ„FBAåSñGĞ‘Õ U éPMNEìGĞ¢LIÃêMÄ@ SöW=Rö]')..a.dollars(y.chiefFee(g))..'.'
or c(' ÒDÊËÜHÊÁP SğGûşÃCR? øC OSÃERü.'))a.log(aK(h)and c('Àù')or c('ĞœÑ'),(aK(h)and c('õiUp~rIWJOZÔÒù]')or c('õiUp~rI ÑH]'))..a.dollars(q)..'.')
return true
end)end
end,
[24]=function(K,c,y,X,aq,a,o,S,aK,eO,u,bq)
return function()local g,h,f=o.S(a.hero),y.deal,a.person
if not g or not h or X.mayorCid==g and not aK(h)or h.k=='case'and not a.EduLaw.legalCase and not y.msg then a.screen=g and'place'or'map';return end
local r=o.Cities()[g]local bX=h.back or h.k=='plot'and'town'or h.k=='permit'and'permit'or'place'a.header(c('Ğ Up Õ^VR'),o.title(r))local be,e=bq(g,h),eO(g,h)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=be,cid=g,craftId=aK(h)and 24 or 16,slot=aK(h)and 71 or 70},nil)
a.bold(136,78,(aK(h)and c('øJOÔÒùA')or c('ĞœÑ '))..be,334,20)a.text(136,108,e==nil and c('Ğ‘LÁMÒFÖWC+V')or e and c('Ğ“UpÚFLÁGĞ˜z DHT')or c('Ğ“UpÚFÆÍGıCwd'),334,17)
a.text(136,134,c('ÀpP DN]')..y.lawWord(g),334,17)a.text(136,160,c('õ  ')..r.d.safe..'/10 Â· '..c('  ')..a.dollars(f.cash),334,17)if y.msg then
local d=a.wrap(y.msg,216,444,27)
a.btn(8,u(380,d+24),464,68,c('ı'),function()y.msg,y.deal=nil,nil;a.screen=h.k=='permit'and not h.back and'business'or bX end)a.bottom(function()y.msg,y.deal=nil,nil;a.screen=bX end)return
end
if aK(h)and y.paid(g)then
a.wrap(c('ûõÁ^KÃdFe^TGĞPiTFTüGşöW=Rö XM')..a.dollars(y.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,c('ÀLÆÈQT'),function()K.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bX));return
end
local cd=h.k=='plot'and c('øì@ DíùRZFK^d]')..aq.nameOf(g,h.i)or h.k=='case'and c('øìØqæIR]')..a.lower(a.EduLaw.legalCase.charge)
or h.k=='permit'and c('øìØNO]')..y.title(h.f,h.b)or h.k=='roof'and(y.roofed(g)and c('ú ìChæÉÊfFÿÁz]')..y.roofed(g)..c('GĞœØÓT')or c('ÀDIKXBÅjÊÉWqÃÍzR'))
or c('ÀDIKÒù^&hMzÇö DeÄ]Cw×ÖF@CH')local d=a.wrap(h.say or cd..'.',208,444,24,3)local i,z=a.Odds.guess(y.need(g,h),g*83+(aK(h)and 1 or 2))
d=a.wrap(i and e~=false and c('À-ÉsFáZ RUËWìØ')..a.dollars(i)..c('â€“')..a.dollars(z)..'.'or c('÷ãEé VFÆdGúO QMwdEÃêáFÇ JEAç.'),u(d+4,262),444,21,2)
local function az(a1)return function()local U,E=a1();if not U then a.err=E or c('÷ .')end end end
d=u(d+6,312)if e==nil then a.btn(8,d,464,52,c('÷+JBNÈİ2 F$5'),az(function()return y.ask(g,h)end))end
h.sum=S(h.sum or 50,5,u(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(h.sum),448,30,true)local ae=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for B=0,2 do local q=ae*({1,5,20})[B+1]a.btn(8+B*156,428,152,50,'+'..q,function()h.sum=h.sum+q end)
a.btn(8+B*156,482,152,50,'-'..q,function()h.sum=u(5,h.sum-q)end)end
a.btn(8,540,464,64,c('ÀYßåÃêM')..a.dollars(h.sum),function()if(h.n or 0)>0 then az(function()return y.offer(g,h,h.sum)end)();return end
a.confirm(c('ıÈÚË?'),a.dollars(h.sum)..c('GĞ§ÆÍ*&SÊAÊKÈKÒùöGştLÁFRÊÁ^NFØÿÁ AyùBÑtÊ]ÛB.'),az(function()return y.offer(g,h,h.sum)end),c('ı'))
end)a.wrap(c('Ğ©=æ*ÃêMKÊAV]s ãCJFs @CYáöG÷WU RUZP SğVCÁWğÈqU.'),612,444,21,4)
a.bottom(a.go(bX))end
end,
[25]=function(X,ei,aq,a,o,S,u,L,J)
return function(g,P,z,p,cv)local r=o.Cities()[g]local b,q=r.class or 1,aq.districts(r)local bz,dq=p==1 and q>1,p==q and q>1 or q==1
local bA=r.d or{}local eZ=(bA.poor or 0)/u(1,bA.pop or 1)
local eM=(bA.seek or 0)/u(1,(bA.seek or 0)+(bA.work or 0))local ak={}local function s(ad,bJ,bC)ad=J(ad);if ad~=0 then ak[#ak+1]={ad,bJ,bC}end;return ad end
local j=62
j=j+s(-ei[z]*(P==3 and 6 or 11)*(bz and 1.7 or dq and 0.6 or 1)*(cv and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
j=j+s(-(b-1)*(bz and 13 or dq and 2 or 6),bz and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',bz and'the centre of a rich town'or'the town is not poor')j=j+s(L(26,eZ*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')j=j+s(L(24,eM*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local cU=a.Ward.info(g,p).wealth
if q>1 then j=j+s((5-cU)*2,cU>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',cU>5 and'a rich district'or'a poor district')end
if bz and b>=2 then j=j+s(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
j=j+s(L(8,X.getFame(g)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then j=j+s(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(ak,function(k,d)return math.abs(k[1])>math.abs(d[1])end)return S(j,2,97),ak
end
end,
[26]=function(K,c,y,a,v,x)
return function(g,P,z,p,cv)local f,q=a.person,y.fee(g)if y.app then return false,c('úÄ  ìCNQhÉö.')end
local e=y.key(g,P,z)if(y.deny[e..':'..p]or 0)>x()then return false,c('Ğ—yIìC&ëJG÷UBLÕ ')..(y.deny[e..':'..p]-x())..c('z.F~AÇ*Né.')end
if f.cash<q then return false,c('ø ')..a.dollars(q)..'.'end
if not a.Week.spend(60)then return false,a.err end
return K.tx(function()f.cash=f.cash-q
y.app={c=g,f=P,b=z,d=p,k=cv and 1 or nil,t=x()+6+v(9)}a.log(c('Ğ‘'),c('ÀXØÓO]')..y.title(P,z)..'.')return true
end)end
end,
[27]=function(c,y,a,v,x)
return function()local i=y.app
if not i then return end
y.app=nil
local e=y.key(i.c,i.f,i.b)local b,ak=y.chance(i.c,i.f,i.b,i.d,i.k)local j
if v(100)<=b then y.perm[e]={t=x()+180,d=i.d,k=i.k};j=c('Ğ OCK@]')..y.title(i.f,i.b)..c('GıDÊKX.')
else
y.deny[e..':'..i.d]=x()+60
local V;for aa,k in ipairs(ak)do if k[1]<0 then V=c(k[2],k[3]);break end end
j=c('ú: ')..y.title(i.f,i.b)..(V and c('GÀh+]')..V or'')..'.'end
a.log(c('Ğ‘'),j)return j
end
end,
[28]=function(aw,c,y,a)
return function(g,P,z)local k=y.granted(g,P,z)if not k then return false,c('øìØNOCeŞ.')end
local cz=k.k and y.filterCost(P)or 0
if a.person.cash<aw.FORMATS[P][4]+aw.start(P)+cz then return false,c('ø ')..a.dollars(aw.FORMATS[P][4]+aw.start(P)+cz)..'.'end
local U,t=aw.openNew(g,P,aw.start(P),nil,false,z)if not U then return false,t end
a.person.cash=a.person.cash-cz
y.perm[y.key(g,P,z)]=nil
y.settle(aw.firms[#aw.firms],k)return true
end
end,
[29]=function(K,aw,c,y,X,aq,a,o,S,I,u,L,x)
return function()local g,h=o.S(a.hero),y.pick
local r=g and o.Cities()[g]if not r or r.ghost or not h then a.screen='business';return end
local q=aq.districts(r)h.d=S(h.d or q,1,q)local a0=aw.chosenBranch or 1
a.header(c('Ğ OCoÓXDÏ'),y.title(h.f,a0))local i=y.app
if i then
a.wrap(c('şZr[NQhÉV]')..y.title(i.f,i.b)..', '..o.title(o.Cities()[i.c])..c('GúÊ*LÕ ')..u(1,i.t-x())..'.',90,444,28)
if i.c==g and X.mayorCid~=g then a.btn(8,230,464,62,c('ÀUpß ÑH'),function()y.go({k='permit',f=i.f,b=i.b,d=i.d})end)end
a.btn(8,304,464,62,c('úÛÈÓO'),function()K.tx(function()y.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local k=y.granted(g,h.f,a0)if k then
a.wrap(c('Ğ OCÆ]')..a.Ward.name(g,k.d or 1)..c(', ÿÁ  ')..k.t-x()..c('GıRE&HVÌP ÑZ NéFDÔWÎEe ìC&Á.')..(k.k and c(' ÀECÄiÑ„~æ]ÿÁ ')..a.dollars(y.filterCost(h.f))..'.'or''),90,444,27)
local dr=aw.FORMATS[h.f][4]+aw.start(h.f)+(k.k and y.filterCost(h.f)or 0)a.btn(8,260,464,70,c('ú Â· ')..a.dollars(aw.FORMATS[h.f][4]+aw.start(h.f)+(k.k and y.filterCost(h.f)or 0)),function()if a.person.cash<dr then aw.credit(dr,a.upper(y.title(h.f,a0)),function()return y.open(g,h.f,a0)end);return end
local U,E=y.open(g,h.f,a0)if U then a.screen='business';a.filter=1;a.navFilter=true else a.err=E end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c('Ğ“ '),448,20)local s=I(464/q)for e=1,q do
a.btn(8+(e-1)*s,102,s-4,54,q==1 and c('Ğ£ ')or a.Ward.name(g,e),function()h.d=e end)
if e==h.d then a.ink(14+(e-1)*s,148,s-16,5)end
end
a.btn(8,166,464,54,(h.k and'â— 'or'â—‹ ')..c('ÀàßÑ„~iİ')..a.dollars(y.filterCost(h.f)),function()h.k=not h.k end)local b,ak=y.chance(g,h.f,a0,h.d,h.k)a.bar(236,c('Ğ¨'),b,100)
local d=280
for e=1,L(5,#ak)do a.bold(16,d,(ak[e][1]>0 and'+'or'')..ak[e][1],60,19);a.text(80,d,c(ak[e][2],ak[e][3]),384,19);d=d+28 end
d=432
local function az(a1)return function()local U,E=a1();if not U then a.err=E or c('÷ .')end end end
a.btn(8,d,464,62,c('ÀXÈÓOCİ1 F')..a.dollars(y.fee(g)),az(function()return y.file(g,h.f,a0,h.d,h.k)end))if X.mayorCid==g then
a.btn(8,d+72,464,62,c('ÀXrÈjZ^'),function()
a.confirm(c('ÀXrÈjZ^?'),c('Ğ‘DHFØe TFSíÑPŞÁMAGĞ£ÁMXwOFAÑ ÊqÚ[.'),function()y.sign(g,h.f,a0,h.d)end,c('À'))
end)else a.btn(8,d+72,464,62,c('ÀUpß ÑH'),function()y.go({k='permit',f=h.f,b=a0,d=h.d})end)end
a.wrap(c('úÊhÁMLÕ XÄ-C=RGÀÙC&ëBØÖNIÇ*Né ~AÇö &NFByIKÓUÈUBLÕzByù.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[30]=function(K,c,O,y,X,el,F,a,u)
return function()local w=y.office()if not w then a.screen='deals';return end
local g=w=='mayor'and X.mayorCid or y.clerk().cid
a.header(c('şP^ìT'),w=='mayor'and c(' Ñ')or y.clerk().posTitle)local d=78
for aa,j in ipairs(el)do
a.card(8,d,464,124,function()K.tx(function()y.st=j[1];return true end)end)if y.st==j[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(y.st==j[1]and'â— 'or'â—‹ ')..F(j[2])..(j[1]=='take'and' Â· +'..a.dollars(y.income(g))..c('/')or''),430,21)a.wrap(F(j[3]),d+42,432,23,3)d=d+134
end
local p=w=='mayor'and O.susp or y.dirt
a.bar(d+6,c('÷'),p,100)a.wrap((y.st=='honest'and w=='clerk'and c('ıEhA=R]')..u(1,12-y.honor)..'. 'or'')
..c('ÀpP DN]')..y.lawWord(g)..c('GĞ§s é DHFs îDC+XM=.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[31]=function(aU,K,A,aD,c,F,a,o,v,bu,u,x)
return function(e)local f,g=a.person,o.S(a.hero)local t,D=A.find(f,e)if not t or not g then return false end
if bu(t)then return false,c('Ğ›OCÿÁzDV.')end
local ag,aX=aD.localClinicState(g)if ag~='open'then return false,aX end
local q=A.price(e,t.s)if f.cash<q then return false,c('ø ')..a.dollars(q)..'.'end
if not a.Week.spend(240)then return false,a.err end
return K.tx(function()f.cash=f.cash-q
local dj,eK,ex=A.odds(e,t.s)local V=v(100)if V<=ex then A.die(e,c('úLù[BAfGĞ¥Ç^RJPÁFt.'));return true end
if aU[e][5]then f.energy=u(5,f.energy-40)end
local h=v(100)if h<=dj then table.remove(f.ail,D);A.msg=F(aU[e][1])..c(': .')elseif h<=dj+eK then t.h=x()+182;t.s=u(1,t.s-1);A.msg=F(aU[e][1])..c(']YÕIT×GĞ§LÕÔXBOC+EKpT.')
else t.f=x();A.msg=F(aU[e][1])..c(':WCKGĞœØKÓUÈÿÁ N.')end
a.log(c('Ğ‘ù'),A.msg)return true
end)end
end,
[32]=function(K,A,aD,c,a,o,x)
return function()
local f,g=a.person,o.S(a.hero)if not g then return false,c('õNAÆIãEåeŞ.')end
local ag,aX=aD.localClinicState(g)if ag~='open'then return false,aX end
if f.cash<8 then return false,c('ú  $8.')end
if not a.Week.spend(120)then return false,a.err end
return K.tx(function()f.cash=f.cash-8;f.exam=x()local q=0
for aa,t in ipairs(f.ail or{})do if not t.v then q=q+1;t.v=1 end end
A.msg=q>0 and c('õNW~[AÛ-tqrJGøòYÕFE&ePWCJ.')or c('õNÔJFKDJÜëJ]ûĞ“X@üGøUEÅ+Ò.')
return true
end)end
end,
[33]=function(K,A,aD,c,a,o,u)
return function()
local f,g=a.person,o.S(a.hero)local h=f.inj
if not h or h.c then return false,c('Ğ¢N ìCQ.')end
if not g then return false,c('õNAÆIãEåeŞ.')end
local ag,aX=aD.localClinicState(g)
if ag~='open'then return false,aX end
if f.cash<12 then return false,c('ø $12.')end
if not a.Week.spend(120)then return false,a.err end
return K.tx(function()f.cash=f.cash-12;h.c=1;h.w=u(1,math.ceil(h.w*0.6));A.msg=c('øJ~AÜğGäÁMîDCAÕ ÙO.');return true end)
end
end,
[34]=function(aU,A,c,F,a,o,bu,L)
return function(f)local ak,j={},0
local function s(q,bJ,bC)if q>=0.1 then j=j+q;ak[#ak+1]={q,c(bJ,bC)}end end
s(A.ageRisk(f),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')
for aa,t in ipairs(f.ail or{})do
if t.v or t.s>=2 then local p=aU[t.k];if p[3]>0 and not bu(t)then s(t.s==3 and L(90,p[3]*40)or t.s==2 and p[3]*9 or p[3]*2.5,a.lower(F(p[1])),a.lower(F(p[1])))end end
end
local B,r=a.Jobs and a.Jobs.current,o.city(a.hero)if B and(B.load or 1)>=2 then s((B.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(f.health or 80)<40 then s((40-f.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(f.illness or 0)>=2 then s(f.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(f.satiety or 60)<20 then s(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if f.housing=='none'and not f.tent then s(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then s((5-r.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
s(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(ak,function(k,d)return k[1]>d[1]end)return L(99,j),ak
end
end,
[35]=function(aU,A,T,d2,c,ek,F,a,o,bu,L,x,J)
return function()local f=a.person
local V,ak=A.risk(f)a.header(c('Ğ—'),a.years(T.age(f))..c(' Â·u=R e[')..T.healthCap(f))a.bar(76,c('Ğ—'),f.health,100)a.bold(16,108,c('Ğ ríLVIBX]')..(V<1 and'<1'or tostring(J(V)))..'%',448,22)
local j=''for e=1,L(4,#ak)do j=j..(e>1 and', 'or'')..ak[e][2]..' '..(ak[e][1]<1 and'<1'or tostring(J(ak[e][1])))end
local d=a.wrap(c('Ğ˜ ÎE×ÉVÌ]')..j..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function az(a1)return function()local U,E=a1();if not U then a.err=E or c('÷ .')else a.err=A.msg end;A.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,T.illName(f.illness),420,19);a.text(18,d+32,c('ÓDB~A:PN ~ASDÏ'),420,16);a.bold(446,d+12,'â€º',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,F(d2[f.inj.k][1]),300,19);a.text(18,d+32,c('qÁMLÕW=R]')..f.inj.w..(f.inj.c and c(' Â· ')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,c('Ğ“ Â· $12'),az(A.heal))end
d=d+64
end
if a.Maim and o.S(a.hero)then local bQ=a.Maim.rows(f,d);if A.msg then a.err=A.msg;A.msg=nil end;d=bQ end
local bq=0
for aa,t in ipairs(f.ail or{})do
if(t.v or t.s>=2)and d<540 then
bq=bq+1
a.card(8,d,464,58);a.bold(18,d+6,F(aU[t.k][1])..' Â· '..F(ek[t.s]),320,18)
a.text(18,d+32,bu(t)and c('T×FÿÁz]')..t.h-x()or F(aU[t.k][2]),320,16)if not bu(t)then
a.btn(344,d+6,122,46,c('Ğ›'),function()local b,N,p=A.odds(t.k,t.s)a.confirm(F(aU[t.k][1]),a.upper(F(aU[t.k][6]))..', '..a.dollars(A.price(t.k,t.s))..c('ïMUs]')..b..c('%FÊoKX]')..L(100-b,N)..'%'..(p>0 and c('GĞ ríLVIoDY]')..p..'%'or'')..'.',az(function()return A.treat(t.k)end),c('Ğ›'))
end)end
d=d+64
end
end
if bq==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(c('õiOÎEÅDVGĞ­teFØ&pCYÕA+JBYQ]NP X DMÓAÙ&.'),d+6,444,24)+8 end
a.btn(8,610,228,62,c('ú Â· 2 , $8'),az(A.exam))a.btn(244,610,228,62,c('Ğ‘ù'),a.go('clinic'))if f.exam then a.text(16,582,c('ÀÙ=O*Ù&zWq]')..x()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[36]=function(a,o,aZ,u,J)
return function(g,E)
local r,aj=o.Cities()[g],{}if E=='plane'then
local c4,bQ=o.xy(r.cells[1])for W,b in ipairs(o.Cities())do if W~=g and not b.ghost and(b.air or b.class>=3)then
local dW,dX=o.xy(b.cells[1]);local p=u(aZ(c4-dW),aZ(bQ-dX));local _={}for e=0,p do _[e+1]=1+J(c4+(dW-c4)*e/p)+J(bQ+(dX-bQ)*e/p)*a.cols end
if p>=4 then aj[#aj+1]={W,p,_}end
end end
else
local ai,h,e,bB={},{},1,{}for aa,b in ipairs(r.cells)do ai[b]=0;bB[b]=0;h[#h+1]=b end
if r.stop and not ai[r.stop]then ai[r.stop]=0;bB[r.stop]=0;h[#h+1]=r.stop end
local dQ={[g]=true}while e<=#h do
local D=h[e];e=e+1
local j=o.S(D)if j and not dQ[j]and not o.Cities()[j].ghost and(E~='train'or o.Cities()[j].station)then
dQ[j]=true
local _,i={},D
while i and i~=0 do table.insert(_,1,i);i=ai[i]end
if#_>=3 then aj[#aj+1]={j,#_-1,_}end
end
if bB[D]<60 then for p=1,6 do
local B=o.near(D,p)if B and not ai[B]and(E=='train'and o.railed(D,B)or E~='train'and o.road(D,B))then ai[B]=D;bB[B]=bB[D]+1;h[#h+1]=B end
end end
end
end
table.sort(aj,function(i,z)if i[2]~=z[2]then return i[2]<z[2]end;return i[1]<z[1]end)
return aj
end
end,
[37]=function(bw,ab,G,a,I,u,L,x,eW,J,fd)
return function()local B,E=ab.current,G.mode()if not E then return{}end
local aQ=B.cid..':'..x()..':'..E..G.n
if G.day and G.day.k==aQ then return G.day.l end
local aH,au=fd(B.cid,E),{}local eC=E=='call'and 9 or({14,22,34,99})[G.grade()]*(E=='plane'and 2 or 1)while#aH>2 and aH[#aH][2]>eC do aH[#aH]=nil end
for e=1,L(3,#aH)do
local i,z=I((e-1)*#aH/L(3,#aH))+1,I(e*#aH/L(3,#aH))
local s=aH[i+a.roll(B.cid*7+e,x()+G.n,z-i+1)-1]local N=u(1,J(s[2]*eW(E)))au[e]={to=s[1],d=s[2],path=s[3],h=N,pay=u(3,J(B.weeklyPay*((E=='call'and 0.06 or 0.1)+N*0.016))),g=a.roll(B.cid+e,x()+5,#bw)}end
G.day={k=aQ,l=au}return au
end
end,
[38]=function(a,o,I)
return function(b)local i,z=b.path,b.n
local ai,a5=I((b.i-1)*(#i-1)/z)+1,I(b.i*(#i-1)/z)+1
local j={a=ai,b=a5,hill=0,wood=0,water=0}for e=ai+1,a5 do
local N=i[e]if N<=a.totalHex and N>=1 then
if o.W(N)then j.water=j.water+1 elseif o.T(N)==3 then j.hill=j.hill+1 elseif o.B(N)==1 then j.wood=j.wood+1 end
if e>1 and o.stream(i[e-1],N)then j.river=true end
local r=o.S(N);if r and e<#i and r~=b.h and r~=b.to and not o.Cities()[r].ghost then j.town=r end
end
end
j.night=(b.clock%24)>=21 or b.clock%24<5
return j
end
end,
[39]=function(K,ab,c,G,a,o,S,v,L,x,J,c_,bP)
return function(w)local B,f=ab.current,a.person
if G.cur then return false end
if G.mode()=='call'and x()<(G.rest or 0)then a.err=c('øUPU ÊLÕz]')..G.rest-x()..'.';return false end
if o.S(a.hero)~=B.cid then a.err=c('Ğ W+VÌP eCN&.');return false end
if f.energy<45 then a.err=c('Ğ—BÇIDWCSö:WìØ45 XHD.');return false end
if(f.illness or 0)>0 or f.inj then a.err=c('õNWCÖD~PfP .');return false end
if B.lastShiftDay==x()or(a.hour or 8)>12 then a.err=c('÷ÎX[KdGĞ iXMH.');return false end
return K.tx(function()local b={m=G.mode(),h=B.cid,to=w.to,path=w.path,d=w.d,hrs=w.h,pay=w.pay,g=w.g,n=#w.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local dt=b.m=='call'and S(J(w.d/2),2,4)or S(J(w.d/3),3,6)if b.m=='plane'then b.n=dt else b.q=L(1,dt/b.n)end
if b.m=='call'then G.rest=x()+10;b.todo=1 end
if b.m=='bus'then b.pax=8+v(14)elseif b.m=='plane'then b.pax=4+v(a.year<1950 and 8 or 40)end
G.cur=b;B.lastShiftDay=x();c_(b);bP(b);a.screen='run'return true
end)end
end,
[40]=function(T,ab,G,a,S,v,u)
return function(b,Y)local f=a.person
b.late=b.late+(Y.t or 0);b.load=S(b.load+(Y.l or 0),0,100);b.z=b.z+(Y.z or 0);b.fuel=S(b.fuel+(Y.fu or 0),0,100)b.used=b.used+u(0,Y.t or 0);b.clock=b.clock+(Y.t or 0)/60
f.cash=f.cash+(Y.c or 0);f.mood=S((f.mood or 60)+(Y.m or 0),0,100)
if Y.f and a.Politics then a.Politics.addFame(b.h,Y.f)end
if Y.k then T.gainCraft(f,ab.current and ab.current.craftId or 19,Y.k)end
if Y.r and v(100)<=Y.r then G.crash(b)end
end
end,
[41]=function(T,ab,bs,a,S,u,J,bL)
return function(b,e)local j,B=bL(b),ab.current
local V
if b.m=='plane'then V=e==1 and 3+j.hill*5+(b.wx==3 and 10 or 0)or e==2 and(b.wx==1 and 4 or b.wx==4 and 20 or 12)or 4+(b.wx==2 and 5 or 0)
else
local dN=b.m=='train'and 0.5 or 1
V=5+j.hill*4+(j.river and 2 or 0)+(j.night and 5 or 0)+(bs.ADD[b.wx]+(b.wx==5 and(j.hill>0 or j.river)and 8 or 0))*dN
V=V*({0.35,1,1.4+(bs.FAST[b.wx]-1.4)*dN})[e]end
V=V*(1+u(0,b.z-40)/50)*(1.15-T.craftLevel(a.person,B and B.craftId or 19)/160)
return S(J(V*(b.q or 1)),1,85)end
end,
[42]=function(K,ci,c,G,F,eq,a,o,S,v,bm,u,L,J,bL,bP)
return function(e)local b=G.cur
if not b or b.ev or b.fin then return false end
if b.broken then a.err=c('÷+JBKOCÄ.');return false end
return K.tx(function()local j,f=bL(b),a.person
local h=b.q or 1;b.sp=e
local E,e0=G.minutes(b,e),G.risk(b,e)b.msg=nil
b.late=b.late+E-(b.q and b.hrs*60/b.n*1.04 or J(b.hrs*60/b.n*1.04));b.used=b.used+E;b.clock=b.clock+E/60
b.z=b.z+(b.m=='plane'and 5 or({6,7,10})[e]*h)+(j.night and 5*h or 0)if b.m=='plane'then b.fuel=b.fuel-J(86/b.n*(1-b.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif b.m=='train'and a.year<1956 then
b.st=b.st-({10,18,30})[e]*h-L(12,j.hill*5*h)if b.st<=0 then b.st=35;b.late=b.late+30;b.used=b.used+30;b.msg=c('À JFàPDJGÀYfBKOóŞOô')end
else b.fuel=b.fuel-(b.q and 92/b.n*({0.8,0.95,1.15})[e]or J(80/b.n*({0.85,1,1.4})[e]))end
if b.fuel<=0 then
b.fuel=25
if b.m=='plane'then b.late=b.late+90;b.load=u(0,b.load-40);b.used=b.used+90;b.msg=c('Ğ‘ADG÷RAoÖéFz[DjGĞ‘@ğuhÕòoRÎô')
else b.late=b.late+40;b.used=b.used+40;b.msg=c('Ğ‘@ğ Ã~ÌG÷eíÄMò SODH*ELAAwNd.')end
end
if v(100)<=e0 then
local bo=v(3)if b.q and b.m~='train'and a.Fix and b.i<b.n and v(100)<=55 then a.Fix.breakdown(b)else
b.msg=(b.msg and b.msg..' 'or'')..F(eq[b.m][bo])bm(b,12+v(18));b.load=u(0,b.load-5-v(14))if v(100)<=7 then G.crash(b)end
end
end
if not f.alive then return true end
if b.m=='bus'and j.town and not b.q then local q=v(9)-4;b.pax=S(b.pax+q,2,40)end
if b.q and b.m=='bus'and G.here(b)and b.stop~=b.i and not(b.i>1 and o.S(b.path[b.i+1])==o.S(b.path[b.i]))then
b.load=u(0,b.load-12);b.msg=(b.msg and b.msg..' 'or'')..c('úDñUËuHJGĞ¢HC&RAÖAALINëÉöMw ÑZP.')
end
b.i=b.i+1
if b.i>b.n then
b.i=b.n;b.over=1
if b.m=='train'then b.fin={w=v(3),s=v(3),wx=b.wx}elseif b.m=='plane'then b.fin={w=v(4),g=1}else G.arrive()end
return true
end
bP(b)local r=b.q and G.here(b)if r and r~=b.seen then b.seen=r;b.msg=(b.msg and b.msg..' 'or'')..c('õPÑŠóåe ')..o.title(o.Cities()[r])..(b.m=='train'and'.'or c('GĞ—yIÆIqNS.'))end
if not b.broken and v(100)<=55*h then
local aH=#ci[b.m];local t=v(aH);if t==b.last then t=t%aH+1 end
b.ev=t;b.last=t
end
return true
end)end
end,
[43]=function(K,c,G,a,S,v,eF,u,L)
return function()local b=G.cur
if not b or b.ev or b.fin then return false end
local r=b.q and G.here(b)if b.z<10 and not(r and b.m=='bus'and b.stop~=b.i)then a.err=c('õiÿÁWCDJFAÖXßyIZ.');return false end
return K.tx(function()b.z=u(0,b.z-22);eF(b,{t=r and b.m=='bus'and 8 or 15})b.msg=c('ÀàÒGøAKOÒFqs O.')if r and b.m=='bus'and b.stop~=b.i then local au,dC=v(5),v(6);b.stop=b.i;b.pax=S(b.pax-au+dC,2,40);b.load=L(100,b.load+6);b.msg=c('úDñUSïÒ]')..au..c('FÏÒ]')..dC..'.'end
return true
end)end
end,
[44]=function(K,c,G,a,S,v,bm,u,L,J)
return function(e)local b=G.cur;local P=b.fin
local aE=S(4-J((P.w+P.s+(P.wx>1 and 2 or 0))/2.4),1,3)return K.tx(function()b.fin=nil
if e==aE then b.load=L(100,b.load+6);b.msg=c('õDóêIzêGıÍ*&J Æ.')elseif e<aE then bm(b,8);b.msg=c('Ğ—Qp~ANØAKòuLHÄWB×q  pÆN.')
else b.load=u(0,b.load-22);b.msg=c('ÀHóLHWBBÉ+GĞ§sXñiKòZ.');if e-aE>1 and v(12)==1 then G.crash(b)end end
if a.person.alive then G.arrive()end
return true
end)end
end,
[45]=function(K,c,G,a,v,u,L)
return function(e)local b=G.cur;local P=b.fin
return K.tx(function()if e==5 then
if b.fuel<12 then a.err=c('øBe*ÇWCQM@+.');return false end
b.fuel=b.fuel-10;b.late=b.late+8;P.w=v(4);return true
end
b.fin=nil
local dF=(e-P.w)%4
if dF==0 then b.load=L(100,b.load+8);b.msg=c('÷RAÓPVNFÃFSP yGÀfiJ.')elseif dF==2 then b.load=u(0,b.load-25);b.msg=c('õVL YJP^ÄGÀYÙiQ~FqpBÅQ~.');if v(100)<=5 then G.crash(b)end
else b.load=u(0,b.load-10);b.msg=c('Ğ‘UPVLG÷RAoXØYyFKZWBÇFKZÔUÿJrIAR.')end
if a.person.alive then G.arrive()end
return true
end)end
end,
[46]=function(T,ab,c,ed,G,F,cn,a,o,S,I,u,L,x,J)
return function()local b,B,f=G.cur,ab.current,a.person
local cw=b.back and b.h or b.to
local cH=u(1,J(b.used/60))if b.q and b.plan then b.late=J(b.used-b.plan)end
if B then B.leaveUntil=x()+I(cH/12)+6 end
f.energy=u(8,f.energy-J(b.z*0.7))
b.at=1;b.over=nil;b.used=0;b.late=J(b.late);b.load=J(b.load)if b.q and b.m~='train'then b.fuel=100;if not b.back then b.msg=(b.msg and b.msg..' 'or'')..c('øBÃd*J~AKÍ*.')end end
G.quiet=true
local U=cn.ride(cH,'ride',o.Cities()[cw].cells[1])G.quiet=nil
if not U or not f.alive then G.cur=nil;return end
G.km=G.km+b.d*10
if not b.back then
b.z=0;a.Items.syncHousing()a.screen='run'return
end
local bF,l=b.late+(b.out or 0),3
if bF>10 then l=l-1 end;if bF>45 then l=l-1 end;if bF>120 then l=l-1 end;if b.load<75 then l=l-1 end;if b.load<45 then l=l-1 end
if b.m=='call'then l=b.stars and u(0,b.stars-(l<2 and 1 or 0))or 0 end
l=u(0,l)local ay=J(b.pay*({0.2,0.6,1,1.35})[l+1])G.n=G.n+1;G.best=u(G.best,b.d*10)f.cash=f.cash+ay
local j=({c('Ğ   .'),c('ıJFA×d.'),c('Ğ¥ .'),c('Ğ  SuE&j.')})[l+1]
j=j..' '..(bF>5 and c('úKŞOFÄ]')..bF or c('õ'))..'. '..F(ed[b.m])..': '..b.load..'%. '..c('Ğ  ')..a.dollars(ay)..'.'if B then
B.leaveUntil=0;B.shiftsDone=L(6,(B.shiftsDone or 0)+S(J(cH*2/8),1,4));B.lastShiftDay=x()
local aC=1+l;T.gainCraft(f,B.craftId or 19,aC);j=j..' '..T.craftName(B.craftId or 19)..' +'..aC..'.'end
if G.n%6==0 and G.n<=18 then j=j..c(' õjzUL~AiKJô')end
a.log(c('Ğ '),o.title(o.Cities()[b.to])..'. '..j)
G.cur=nil;G.last=(b.msg and b.msg..' 'or'')..j
a.Items.syncHousing();a.screen='run'end
end,
[47]=function(K,c,G,a,v,u,c_,bP)
return function()local b,f=G.cur,a.person
if not b or not b.at then return false end
if f.energy<30 then a.err=c('÷+JBÖTy:WìØ30 XHD.');return false end
if(a.hour or 8)>16 then a.err=c('øBdIWCÖDÚGĞ£H.');return false end
return K.tx(function()local h={};for e=#b.path,1,-1 do h[#h+1]=b.path[e]end
b.path,b.back,b.at,b.i,b.clock,b.fuel,b.z,b.st,b.msg,b.ev,b.seen,b.stop=h,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
b.out=b.q and u(0,b.late)or nil;c_(b)if b.pax then b.pax=5+v(16)end
bP(b);a.screen='run'return true
end)end
end,
[48]=function(bs,a,o,I,u,L)
return function(b)local eT=a.oy;a.oy=0
local ax=b.at and#b.path or L(#b.path,I((b.i-(b.over and 0 or 1))*(#b.path-1)/b.n)+1)
local dM=o.travel(b.path,ax,b.m=='plane')local k,d=dM(b.path[ax])if b.m=='plane'then
local ae,ad=dM(b.path[#b.path]);local p=u(1,((ae-k)^2+(ad-d)^2)^0.5)for e=34,L(p,420),22 do local i,z=k+(ae-k)*e/p,d+(ad-d)*e/p;local t,P=i+(ae-k)*12/p,z+(ad-d)*12/p
if i>2 and i<478 and t>2 and t<478 and z>90 and z<425 then for h=-1,1 do a.line(i,z+h,t,P+h)end end end
end
if b.wx and not b.at then bs.paint(b.q and b.wx or b.wx,86,428)end
a.cut(k-30,d-21,60,36);a.box(k-30,d-21,60,36);a.box(k-29,d-20,58,34);a.pic(b.m,k,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eT
end
end,
[49]=function(K,dZ,bw,ci,d1,ab,c,G,eg,ej,bs,F,a,o,er,aZ,di,I,cE,bm,u,J,e1,bL)
return function()local b,B=G.cur,ab.current
if not b then
local E=G.mode()if not E then a.screen='jobs';return end
a.header(E=='call'and c('õ  ö')or c('Ğ '),c('ÖXMH İU ')..G.n..c(',  ')..G.km)local d=80
if G.last then d=a.wrap(G.last,d,444,24,7)+12 end
local aj=G.offers()if#aj==0 then a.wrap(E=='plane'and c('ıÇ ÑHHUÔèV.')or c('úöBËBQ:WAXğ eWCq^ Ñ.'),d,444,26)end
for e,w in ipairs(aj)do
a.card(8,d,464,96,function()G.last=nil;G.start(w)end)a.bold(18,d+8,o.title(o.Cities()[w.to]),290,22);a.bold(330,d+8,a.dollars(w.pay),110,22)a.text(18,d+40,w.d*10 ..c('  Â·P XÄ DeÄ fU ')..w.h,430,18)
a.text(18,d+66,E=='call'and F(dZ[B.craftId])or E=='lorry'and c(': ')..F(bw[w.g])or E=='train'and c('fç^à')or E=='bus'and c(' àñUSAEe')or c('fiAKá'),430,17)
a.text(446,d+34,'â€º',20,24)d=d+104
end
if d<560 then a.wrap(E=='call'and c('ıePP=ÁCjFoÆCRVCÏÁzREÇSïU îÉÊNPzyÚIFMÎEqrMAQFA×É.')or c('õ CÖP=ÁCj:^eDFKXFöAoeï ìZ eCØqLQ[AKÚGĞ—BuQMê JUñ.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not b.at and not b.ev and not b.fin and a.Rules.gate('run')then return end
local cw=b.back and b.h or b.to
e1(b)a.header(o.title(o.Cities()[b.back and b.to or b.h])..' - '..o.title(o.Cities()[cw]),b.at and c('')or di(b)..' Â· '..F(er[b.wx])..c(' İàJÙI ')..b.d*10-I(b.d*10*(b.i-1)/b.n))
if b.at then
a.wrap((b.msg and b.msg..' 'or'')..c('õP eC')..o.title(o.Cities()[b.to])..(b.late>5 and c('FKŞOCÄ]')..b.late or c(', '))..'. '..c('øÎ ×@GĞœØKÚF+Æß+ZÜêÄÌP OCÚA.'),422,444,20,7)
if b.todo and a.Hands then a.btn(8,548,464,60,c('õÚ[BR'),function()if a.person.energy<15 then a.err=c('÷+JBL=O:WìØ15 XHD.')else K.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,c('ú '),b.todo and function()a.confirm(c('Ğ£QFÅrIBR?'),c('õf JGĞ—BáÃPÕÔAÅqQÚ.'),G.home,c('Ğ£'))end or G.home)
a.btn(244,616,228,62,c('ú&VIe'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if b.q then
local q,dp=G.spare(b),b.t0+b.plan/60
a.text(16,418,c('÷ ')..di({clock=dp})..(dp>=24 and c(' ')or'')..(q>=0 and c(' İqf ğ]')or c(' Â·WCÉV]'))..aZ(q),300,17)
else a.text(16,418,b.late>5 and c('úÉVFğ]')..J(b.late)or b.late<-5 and c('Ğ ñCoğ]')..-J(b.late)or c('ÀENrOö'),220,17)end
if b.pax then a.text(b.q and 324 or 246,418,c('õ^Jé]')..b.pax,b.q and 142 or 220,17)elseif b.m=='lorry'then a.text(324,418,F(bw[b.back and b.g%#bw+1 or b.g]),142,17)end
local cX=b.m=='train'and a.year<1956
cE(16,440,b.m=='lorry'and c('Ğ“ ù')or b.m=='train'and c('À')or c('ıUãÍ'),b.load)cE(246,440,cX and c('À')or c('Ğ¢'),cX and b.st or b.fuel)
cE(16,460,c('Ğ£DJà'),b.z)a.line(14,482,466,482)local d=488
if b.msg and not b.fin then d=a.wrap(b.msg,d,444,19,3)+4 end
if b.broken and a.Fix then return a.Fix.panel(b,d,'run')end
if b.ev then
local t=ci[b.m][b.ev]d=a.wrap(F(t[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,F(t[e+1][1]),function()G.answer(e)end)end
return
end
if b.fin then
local P=b.fin
if b.m=='train'then
d=a.wrap(c('õL=ALHG÷àå')..F(({{'Á'},{''},{'Á'}})[P.w])..c(',  ')..F(({{''},{''},{''}})[P.s])..c(',  ')..(P.wx>1 and c('')or c(''))..c('GĞ§s ãCyÜXÜs Fs NCpÚ.'),d,444,24,5)+10
for e,q in ipairs({{'Ğ£^sÑ„NFJS'},{'Ğ£PXSç'},{'Ğ£^jELH+'}})do a.btn(8,594+(e-1)*60,464,56,F(q),function()G.brake(e)end)end
else
d=a.wrap(c('õOÔÙïVLzÊ')..F(eg[P.w])..c('G÷Ú[ÓPVNG÷ SÃ*DeiézVFBAd.'),d,444,24,4)+10
d=586
for e,q in ipairs({{'øÙZWBê'},{'ø '},{'ø ö'},{'ø '}})do a.btn(8+(e-1)%2*236,d+I((e-1)/2)*62,228,56,F(q),function()G.land(e)end)end
a.btn(8,d+124,464,54,c('õe*Ç İÛÒE-10'),function()G.land(5)end)
end
return
end
local j=bL(b)local i={}if j.hill>0 then i[#i+1]=c('')end
if j.wood>0 then i[#i+1]=c('')end
if j.water>0 then i[#i+1]=c('')end
if j.river and b.m~='plane'then i[#i+1]=c('')end
if j.night then i[#i+1]=c('')end
if j.town and j.town~=G.here(b)then i[#i+1]=c(' ')..o.title(o.Cities()[j.town])end
if b.q then d=a.wrap(c('À: ')..bs.ahead(b.sky,b.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(c('õ: ')..(i[1]and table.concat(i,', ')or c('H+[e'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local k=8+(e-1)*156
a.card(k,d,152,96,function()G.go(e)end)a.bold(k+4,d+8,F((b.m=='plane'and d1 or ej)[e]),144,20,true)a.text(k+4,d+38,b.m=='plane'and(b.wind[e]>0 and c('VLP^Ä ')..b.wind[e]or b.wind[e]<0 and c('VLP w ')..-b.wind[e]or c(''))or u(1,J(G.minutes(b,e)))..c(' '),144,16,true)
a.text(k+4,d+66,c(' ')..G.risk(b,e)..'%',144,17,true)end
d=d+104
local s=b.q and 152 or 228
a.btn(8,d,s,56,c('úDñUS'),G.halt)if cX then a.btn(b.q and 164 or 244,d,s,56,c('Ğ£'),function()K.tx(function()b.st=b.st+26;b.z=b.z+4*(b.q or 1);if b.st>100 then b.st=70;bm(b,10);b.load=u(0,b.load-6);b.msg=c('÷pJE×ñ] ÁPWFfi~FthJ.')end;return true end)end)
elseif b.m~='plane'then a.btn(b.q and 164 or 244,d,s,56,G.here(b)and c('äNèİ$2')or c('Ğ—'),G.fill)end
if b.q then a.btn(320,d,152,56,c('ı '),G.onward)end
a.Rules.mark('run',440,566)end
end,
[50]=function(ao,a,v)
return function(B)local e=ao.kind(B)if e=='cut'then return({'cut','dx','cut','scale'})[v(4)]elseif e=='dx'then return v(2)==1 and'dx'or'scale'elseif e=='scale'and B.roleId==55 then return v(2)==1 and'dx'or'scale'end
if e=='motor'or e=='wheel'then if a.year<1912 then return'load'end;return v(3)==1 and(e=='motor'and'wheel'or'motor')or e end
if e=='wire'and a.year<1890 then return'pipes'end
if ao.more and ao.more[e]then return ao.more[e](B)end
return e
end
end,
[51]=function(ar,ao,T,ab,c,F,a,v,u,L,x,J)
return function(al,c0)local b,f,B=ao.cur,a.person,ab.current
b.stars,b.text=al,c0
a.Odds.xp(2+al*3)if b.gig then b.gain=a.Gigs.done(b,al);return end
local bK=a.Runs and a.Runs.cur
if bK and bK.at and bK.todo then bK.todo,bK.stars=nil,al end
if#ao.log<4 and(al==3 and v(2)==1 or al==0 and v(3)==1)then ao.log[#ao.log+1]={k=b.k,s=al,d=x()+15+v(40)}end
local j=''ao.n=ao.n+1;if al==3 then ao.three=ao.three+1 end
if B then
local ay=al>0 and u(1,J(B.weeklyPay*({0.04,0.09,0.16})[al]))or 0
if ay>0 then f.cash=f.cash+ay;j=c('ı ')..a.dollars(ay)..'. 'end
local aC=({1,1,2,4})[al+1];T.gainCraft(f,B.craftId or 3,aC);j=j..T.craftName(B.craftId or 3)..' +'..aC..'. 'if al==0 then f.stress=L(100,(f.stress or 0)+8);j=j..c('ø +8. ')end
if al==3 then
f.mood=L(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(B.cid,2)end
j=j..c('úPf UpÚG')if ao.three%5==0 then f.hasRec=true;j=j..c('øJOWrJPj Z@ŞùöG')end
end
end
b.gain=j
a.log(c('Ğ '),F(ar[b.k].name)..': '..({c(' '),c('Á'),c(''),c('ÿ')})[al+1]..'.')end
end,
[52]=function(bS,bT,aZ,v,I,cc)
return function(b,bn)b.w,b.h=bn==1 and 4 or 5,bn==3 and 5 or 4
local s,N=b.w,b.h
local ah
for aa=1,60 do
local ax,bv,_=1,{[1]=true},{1}
while ax~=s*N do
local w={}for p=1,4 do local k,d=(ax-1)%s+bS[p],I((ax-1)/s)+bT[p];if k>=0 and k<s and d>=0 and d<N and not bv[1+k+d*s]then w[#w+1]=1+k+d*s end end
if#w==0 then break end
ax=w[v(#w)];bv[ax]=true;_[#_+1]=ax
end
if ax==s*N and(not ah or aZ(#_-(s+N+1))<aZ(#ah-(s+N+1)))then ah=_ end
end
ah=ah or(function()local h={};for k=1,s do h[k]=k end;for d=2,N do h[#h+1]=d*s end;return h end)()local E={}for D=1,s*N do E[D]=({5,3,3,7,5})[v(5)]end
local function b1(i,z)local t=z-i;return t==1 and 2 or t==-1 and 4 or t==s and 3 or 1 end
for e,D in ipairs(ah)do
local i=e==1 and 4 or b1(D,ah[e-1]);local z=e==#ah and 2 or b1(D,ah[e+1])
E[D]=(1<<(i-1))|(1<<(z-1))end
local aE=0
for D=1,s*N do local q=v(4)-1;local fc=E[D];E[D]=cc(fc,q)end
for aa,D in ipairs(ah)do for q=0,3 do local i=E[D];local e=aa;local eU=e==1 and 4 or b1(D,ah[e-1]);local eV=e==#ah and 2 or b1(D,ah[e+1]);if cc(i,q)==(1<<(eU-1))|(1<<(eV-1))then aE=aE+q;break end end end
b.m,b.need,b.n=E,aE,0
end
end,
[53]=function(ar,c,a,aM,aB,I,L,cc)
return function(b,d)local dv=ar.pipes.lit(b)local j=I(L(420/b.w,440/b.h));local c3=I(240-j*b.w/2)a.text(16,d,c('ÀUeU]')..b.n..c(' İDL TÌP ')..b.need,448,18);d=d+32
a.ink(c3-16,d+j/2-5,16,11);a.ink(c3+j*b.w,d+j*(b.h-0.5)-5,16,11)for D=1,b.w*b.h do
local k,cf=c3+(D-1)%b.w*j,d+I((D-1)/b.w)*j
a.box(k,cf,j,j)local aI,aJ,r=k+j/2,cf+j/2,7
for p=1,4 do if b.m[D]&(1<<(p-1))~=0 then
local cu,a8=p==4 and k or p==2 and aI or aI-r,p==1 and cf or p==3 and aJ or aJ-r
local ct,cr=p%2==0 and j/2 or r*2,p%2==1 and j/2 or r*2
a.ink(cu,a8,ct,cr);if not dv[D]then if p%2==0 then a.cut(cu,a8+3,ct,cr-6)else a.cut(cu+3,a8,ct-6,cr)end end
end end
if dv[D]then a.ink(aI-10,aJ-10,20,20)else a.ink(aI-10,aJ-10,20,20);a.cut(aI-7,aJ-7,14,14)end
a.hit(k,cf,j,j,aM(function()b.m[D]=cc(b.m[D],1);b.n=b.n+1
local aa,U=ar.pipes.lit(b)if U then aB(b.n<=b.need+3 and 3 or b.n<=b.need*2+4 and 2 or 1,c('À! Ğ“-tzZCÄòAëófED@ô'))end
end),'piece')end
end
end,
[54]=function(ab,c,ef,F,eo,a,aM,v,aB,I,u)
return function(b,d)local B=ab.current;local r=eo[ef[B and B.craftId or 3]or 3]a.bold(16,d,c('ø ')..b.size..c(' ,  ')..b.size+b.over,448,22)
a.text(16,d+30,c('ÀHXU àJÙ]')..b.max-b.n,448,18);d=d+66
local w,s=a.oy,40+b.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-s,300,s*2);a.box(69,d+106-s,298,s*2-2)for e=0,7 do a.line(80+e*36,d+105-s,72+e*36,d+105+s)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-I(s)+w,386,d+85-I(s)+w,440,d+85-I(s)+w,440,d+105-I(s)+w,368,d+105-I(s)+w})a.text(372,d+52,c(''),60,16)d=d+226
if b.msg then a.text(16,d,b.msg,448,19,true)end
d=d+34
local cW=({3,2,1})[b.a]local bg={{9,3+cW},{4,cW-1>0 and cW-1 or 1},{1,0}}for e=1,3 do
local k=8+(e-1)*156
a.btn(k,d,152,92,'',aM(function()local i,z=bg[e][1],bg[e][2];local dk=u(1,i-z+v(z*2+1)-1)b.over=b.over-dk;b.n=b.n+1;b.msg=c('÷ ')..dk..c(' ')
if b.over<0 then
if b.over==-1 then aB(1,c('øB~ÒV ÛGıVJIÒFØ ÒùZ.'))else aB(0,c('äKHÒGıVJIKy~AoD@ SuhL.'))end
elseif b.over==0 then aB(3,c('Ğ LP NLGĞœDLu~~ LËF AAKJ ÇË DñË.'))elseif b.n>=b.max then aB(b.over<=2 and 2 or b.over<=6 and 1 or 0,c('Ğ˜DÇ@MRGúDJÙIÒO ~ÒVH]')..b.over..'.')end
end))a.text(k+4,d+12,F(r[e]),144,16,true);a.bold(k+4,d+50,bg[e][2]==0 and'1'or u(1,bg[e][1]-bg[e][2])..'-'..bg[e][1]+bg[e][2],144,22,true)end
a.btn(8,d+106,464,58,c('÷ÈSíÆ'),aM(function()aB(b.over<=1 and 3 or b.over<=3 and 2 or b.over<=8 and 1 or 0,c('÷JGĞ›O ~ÒVH]')..b.over..'.')end))
end
end,
[55]=function(ab,c,eb,cm,F,a,aM,aB,I)
return function(b,d)local B=ab.current;local O=not b.gig and B and B.craftId==23 and cm or eb
if not b.go then
d=a.wrap(O==cm and c('ÀÁèKJfG÷CËAá:')or c('úÑ„ùñMÖJ~WBXZzO:'),d,444,26)+12
for e,D in ipairs(b.s)do a.bold(60,d+(e-1)*46,e..'. '..F(O[D]),380,26)end
a.btn(8,600,464,70,c('Ğ—<|>'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aM(function()b.go=1 end));return
end
a.text(16,d,c('Ğ§tîEKWZH ')..#b.put+1 ..'?',448,21);d=d+36
for e=1,#b.s do a.box(8+(e-1)*77,d,72,40);if b.put[e]then a.text(10+(e-1)*77,d+12,F(O[b.put[e]]),68,14,true)end end
d=d+60
for D=1,9 do a.btn(8+(D-1)%3*156,d+I((D-1)/3)*92,152,84,F(O[D]),aM(function()b.put[#b.put+1]=D
if#b.put==#b.s then
local U=0;for e=1,#b.s do if b.s[e]==b.put[e]then U=U+1 end end
local cM=#b.s-U
aB(cM==0 and 3 or cM<=2 and 1 or 0,cM==0 and c('÷UE^UGşÛ-tBV DYZ q×J MUãD.')or O==cm and c('÷ÉBëJfINC+ZDÉGĞ—J ~FtÑtrËDÏ.')or c('ĞœpËuhyòrRGú^ÑŠRÜKÓ~ wÑŠO.'))
end
end))end
end
end,
[56]=function(v,dU)
return function(b,bn)for aa=1,400 do
b.s={}for e=1,4 do local r=v(bn==1 and 2 or 3);local i=v(4);local z=i%4+1;if r==2 and v(2)==1 then i=e end;b.s[e]={r,i,z}end
b.n=v(2)==1 and 1 or bn==1 and 3 or v(3)local bE,dV=0,0
for l=1,4 do if dU(b,l)==b.n then bE=bE+1;dV=l end end
if bE==1 then b.who=dV;break end
end
if not b.who then b.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};b.n=2;b.who=1;for l=1,4 do if dU(b,l)==2 then b.who=l end end end
b.lives=2;b.loot=v(4)end
end,
[57]=function(c,ea,F,a,co,aM,aB)
return function(b,d)d=a.wrap(c('ÀHJu=V]')..F(ea[b.loot])..c('GÀN^ëJ]')..b.n..c('  4.'),d,444,26,3)+14
for e=1,4 do
local j=b.s[e]a.card(8,d,464,92,aM(function()if e==b.who then aB(b.lives==2 and 3 or 2,c('õÁ^ÙïğUQPÄÜÓ~FCiîòNô'))
else b.lives=b.lives-1;if b.lives==0 then aB(0,c('øğUÍ*wRÌWÎŞFBğUQ*hÁPj ùV.'))else a.err=c('øCXTÌGúDJ[Xğ &V.')end end
end))a.bold(20,d+12,F(co[e]),430,20)local i,z=F(co[j[2]]),F(co[j[3]])a.text(20,d+48,j[1]==1 and c('ûõğUQ]')..a.lower(i)..c('Â»')or j[1]==2 and(j[2]==e and c('ûĞ­tÅü')or c('ûĞ¢ØÅğUQ]')..a.lower(i)..c('Â»'))or c('ûĞ˜ ')..a.lower(i)..c(',  ')..a.lower(z)..c('Â»'),440,19)
d=d+100
end
a.text(16,d+4,c('øTCoÛFtğUQ.'),448,18,true)end
end,
[58]=function(bS,bT,a,v,I)
return function(b,bn)local s,N=5,bn==1 and 4 or 5
local ah
for e=1,80 do
if e%10==0 then a.pause(3)end
local ax=v(s*N);local bv,_={[ax]=true},{ax}
while true do
local w,cA={},9
for p=1,4 do
local k,d=(ax-1)%s+bS[p],I((ax-1)/s)+bT[p];local B=1+k+d*s
if k>=0 and k<s and d>=0 and d<N and not bv[B]then
local q=0;for t=1,4 do local i,z=k+bS[t],d+bT[t];if i>=0 and i<s and z>=0 and z<N and not bv[1+i+z*s]then q=q+1 end end
if q<cA then cA,w=q,{B}elseif q==cA then w[#w+1]=B end
end
end
if#w==0 then break end
ax=w[v(#w)];bv[ax]=true;_[#_+1]=ax
end
if#_>=s*N-5 and#_<=s*N-1 and(not ah or#_<#ah)then ah=_ elseif not ah and#_==s*N then b.full=_ end
end
ah=ah or b.full or{1,2,3,4,5,10,9,8,7,6};b.full=nil
b.w,b.h,b.p,b.all,b.back=s,N,{ah[1]},#ah,0
b.free={};for D=1,s*N do b.free[D]=0 end;for aa,D in ipairs(ah)do b.free[D]=1 end
b.best=ah
end
end,
[59]=function(c,a,aZ,aB,I)
return function(b,D,cY,eD)local cI=b.p[#b.p]if#b.p>1 and(D==b.p[#b.p-1]or D==cI)then b.p[#b.p]=nil;b.back=b.back+1;return end
if cY[D]then return end
local aN,aO=aZ((D-1)%b.w-(cI-1)%b.w),aZ(I((D-1)/b.w)-I((cI-1)/b.w))
if aN+aO~=1 then a.err=c('Ğ¢ãEoÙ=öö VË.');return end
b.p[#b.p+1]=D
if#b.p==b.all then aB(b.back<=1 and 3 or b.back<=8 and 2 or 1,eD and c('ÀYCMHdFSuhÁñdGĞ“NAhòÓêßAXw~.')or c('şÉJ wÁFAAXd^wAÉ.'))end
end
end,
[60]=function(ar,ao,ab,c,at,F,a,o,aM,es,aB)
return function()local b=ao.cur
if not b then a.screen=o.S(a.hero)and'place'or'map';return end
local l=ar[b.k]a.header(F(l.name),b.gig and a.Gigs.title(b)or ab.current and ab.current.posTitle or nil)if b.stars then
a.Pen.seal(b.stars,b.quit and c('õi&D~')or nil)local d=a.wrap(b.text,330,444,28,5)+12
a.wrap(b.gain,d,444,24,4)a.btn(8,560,464,70,c('ı'),function()local ds=b.gig;ao.cur=nil;if ds then a.Gigs.leave(ds)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif ao.back=='week'then ao.back=nil;at.close()else a.screen='jobs'end end)
return
end
if not b.seenHow then
a.Rules.page(b.k,78)a.btn(8,548,464,70,b.was and c('À')or c('ø'),aM(function()b.seenHow,b.was=1,1 end))if b.gig and not b.gig.dark and not b.gig.hard and not b.was then a.btn(8,624,464,54,c('÷RÈSPFÕ æ'),aM(function()aB(1,c('÷RóÕ ySFØRJG÷oKêŞV.'))end))end
return
end
if b.book then return es(b)end
l.draw(b,72)if ao.cur==b and not b.stars then a.Rules.mark(b.k,(l.at or{438,64})[1],(l.at or{438,64})[2],aM(function()b.seenHow=nil end))end
end
end,
[61]=function(aL,T,c,at,aV,F,H,a,o,v,b2,cP)
return function(ad,C)local j,r=F(ad),o.Cities()[C.cid]if j:find('{o}',1,true)then
local w
for aa,h in ipairs(aV.townPeople(C.cid))do if h.name~=C.name and(not w or v(2)==1)then w=h end end
H.other=w and w.name
j=j:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,z)return'{o} '..(w and w.fem and z or i)end):gsub('{o}',(w and b2(w.name)or c('÷')))
end
if j:find('{w}',1,true)then local w=cP(r);j=j:gsub('{w}',w and o.title(w)or c('ı'))end
j=j:gsub('{h}',b2(a.person.name)):gsub('{m}',(aL.mayor(r):gsub('%%',''))):gsub('{r}',T.craftName(C.craftId)):gsub('{p}',r.items and r.items[1]and o.product(r,1)or'')
return at.say({j,j},{f=C.fem,c=C.cid})end
end,
[62]=function(ck,H,cq,v)
return function(eY,C,fb)local k,ba,cp=cq(C),{},{}for aa,h in ipairs(eY)do
local ad=type(h[1])=='table'and h[1]or h
local b=ad~=h and h[2]if not(b and not ck[b](k))and not(ad~=h and h[3]and h[3]~=fb)then
local s=ad[1]or ad[2]local N=#s*131+(s:byte(8)or 0)*7+(s:byte(-9)or 0)+(s:byte(14)or 0)local b9=false
for aa,j in ipairs(H.seen)do if j==N then b9=true;break end end
cp[#cp+1]={ad,N}if not b9 then ba[#ba+1]={ad,N};if b or(ad~=h and h[3])then ba[#ba+1]=ba[#ba]end end
end
end
local Z=#ba>0 and ba or cp
if#Z==0 then return''end
local l=Z[v(#Z)]H.seen[#H.seen+1]=l[2]if#H.seen>60 then table.remove(H.seen,1)end
return H.fill(l[1],C)end
end,
[63]=function(aL,ck,ap,c,H,a,o,cq,cP,x,aF,J)
return function(C)local f,k,r=a.person,cq(C),o.Cities()[C.cid]
local Z={}local function aG(bJ,bC)Z[#Z+1]={bJ,bC}end
if(f.illness or 0)>0 then aG('Â«Ğ’Ñ‹ Ğ±Ğ¾Ğ»ÑŒĞ½Ñ‹. Ğ¡Ğ½Ğ°Ñ‡Ğ°Ğ»Ğ° Ğ²Ñ€Ğ°Ñ‡ Ğ¸Ğ»Ğ¸ Ğ»ĞµĞºĞ°Ñ€ÑÑ‚Ğ²Ğ¾, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ Ğ³ĞµÑ€Ğ¾Ğ¹ÑÑ‚Ğ²Ğ¾. Ğ’ Ğ¾Ğ±Ñ€Ğ°Ñ‚Ğ½Ğ¾Ğ¼ Ğ¿Ğ¾Ñ€ÑĞ´ĞºĞµ Ğ±Ñ‹Ğ²Ğ°ĞµÑ‚ Ğ¾Ğ´Ğ¸Ğ½ Ñ€Ğ°Ğ·Â».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aG('Â«ĞĞµÑ€Ğ²Ñ‹ Ñƒ Ğ²Ğ°Ñ Ğ½Ğ°Ñ‚ÑĞ½ÑƒÑ‚Ñ‹. Ğ‘Ğ°Ğ½Ñ, Ğ¿Ñ€Ğ¾Ğ³ÑƒĞ»ĞºĞ°, Ñ‡Ğ°Ğ¹ Ñ Ñ‚Ñ€Ğ°Ğ²Ğ°Ğ¼Ğ¸. Ğ˜ Ğ½Ğ¸ Ğ¾Ğ´Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ´Ğ²Ğ¸Ğ³Ğ° Ğ´Ğ¾ ÑÑƒĞ±Ğ±Ğ¾Ñ‚Ñ‹Â».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aG('Â«Ğ›Ğ¾Ğ¶Ğ¸Ñ‚ĞµÑÑŒ ÑĞ¿Ğ°Ñ‚ÑŒ Ğ² Ğ´ĞµÑÑÑ‚ÑŒ. ĞÑ‚ĞºÑ€Ñ‹Ñ‚Ğ¸Ğµ Ğ¿Ñ€Ğ¾ÑÑ‚Ğ¾Ğµ, Ğ° Ğ½Ğ¸ĞºÑ‚Ğ¾ Ğ½Ğµ Ğ¿Ğ¾Ğ»ÑŒĞ·ÑƒĞµÑ‚ÑÑÂ».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not k.job then aG('Â«Ğ—Ğ°Ğ³Ğ»ÑĞ½Ğ¸Ñ‚Ğµ Ğ² "Ğ”ĞµĞ»Ğ°", Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ "Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°", Ğ¸ Ğ½Ğµ Ğ³Ğ¾Ñ€Ğ´Ğ¸Ñ‚ĞµÑÑŒ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼ Ğ¼ĞµÑÑ‚Ğ¾Ğ¼: Ñ Ğ½ĞµĞ³Ğ¾ ÑƒÑ…Ğ¾Ğ´ÑÑ‚, Ğ° Ğ½Ğµ Ğ½Ğ°Ñ‡Ğ¸Ğ½Ğ°ÑÑ‚ Ñ Ğ½ĞµĞ³Ğ¾ Ğ¶Ğ¸Ğ·Ğ½ÑŒÂ».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if k.m>=9 and a.Items and not a.Items.hasItem(17)and k.heat<12 then aG('Â«ĞšÑƒĞ¿Ğ¸Ñ‚Ğµ Ñ‚Ñ‘Ğ¿Ğ»Ğ¾Ğµ Ğ¿Ğ°Ğ»ÑŒÑ‚Ğ¾ Ğ´Ğ¾ Ğ¼Ğ¾Ñ€Ğ¾Ğ·Ğ¾Ğ². Ğ’ ÑĞ½Ğ²Ğ°Ñ€Ğµ Ğ¾Ğ½Ğ¾ ÑÑ‚Ğ¾Ğ¸Ñ‚ ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ñ‹ ÑƒĞ¶Ğµ ĞºĞ°ÑˆĞ»ÑĞµÑ‚ĞµÂ».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aG('Â«Ğ¡Ğ½Ğ¸Ğ¼Ğ¸Ñ‚Ğµ ÑƒĞ³Ğ¾Ğ». ĞŸĞ¾Ğ´ Ğ·Ğ²Ñ‘Ğ·Ğ´Ğ°Ğ¼Ğ¸ ĞºÑ€Ğ°ÑĞ¸Ğ²Ğ¾, Ğ½Ğ¾ Ğ·Ğ²Ñ‘Ğ·Ğ´Ñ‹ Ğ½Ğµ Ğ·Ğ°Ğ¿Ğ¸Ñ€Ğ°ÑÑ‚ Ğ´Ğ²ĞµÑ€ÑŒÂ».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not ck.boss(k)then aG('Â«Ğ”ĞµĞ½ÑŒĞ³Ğ¸ Ğ² ĞºĞ°Ñ€Ğ¼Ğ°Ğ½Ğµ Ñ…ÑƒĞ´ĞµÑÑ‚. ĞŸĞ¾Ğ»Ğ¾Ğ¶Ğ¸Ñ‚Ğµ Ğ² Ğ´ĞµĞ»Ğ¾: Ğ»Ğ°Ñ€Ñ‘Ğº Ğ½ĞµĞ±Ğ¾Ğ»ÑŒÑˆĞ¾Ğ¹, Ğ·Ğ°Ñ‚Ğ¾ ÑĞ²Ğ¾Ğ¹Â».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if k.job and(f.tenure or 0)>=0 and not f.hasRec then aG('Â«ĞŸÑ€Ğ¾ÑĞ¸Ñ‚Ğµ Ğ¿Ğ¾Ğ²Ñ‹ÑˆĞµĞ½Ğ¸Ğµ Ğ¿Ğ¾ÑĞ»Ğµ Ñ‚Ñ€Ñ‘Ñ… Ğ¼ĞµÑÑÑ†ĞµĞ² Ğ¸ Ñ Ñ€ĞµĞºĞ¾Ğ¼ĞµĞ½Ğ´Ğ°Ñ†Ğ¸ĞµĞ¹. Ğ‘ĞµĞ· Ğ½ĞµÑ‘ Ğ²Ğ°Ñ ÑĞ»ÑƒÑˆĞ°ÑÑ‚ Ğ²Ğ¿Ğ¾Ğ»ÑƒÑ…Ğ°Â».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local l=a.Goods.tip(C.cid);if l then aG(l,l)end end
local s=cP(r)if s then
local ay=J((aL.meanWeeklyWage(s)or 20)*(aL.econState(s).mult or 1))aG('Â«Ğ’ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ '..s.ru..' Ğ¿Ğ»Ğ°Ñ‚ÑÑ‚ Ğ¾ĞºĞ¾Ğ»Ğ¾ $'..ay..' Ğ² Ğ½ĞµĞ´ĞµĞ»Ñ. '..(s.now>0 and'Ğ”ĞµĞ»Ğ°ÑÑ‚ Ñ‚Ğ°Ğ¼: '..a.lower(o.product(s,1))..'Â».'or'Ğ—Ğ°Ğ²Ğ¾Ğ´Ğ¾Ğ² Ğ½ĞµÑ‚, Ğ·Ğ°Ñ‚Ğ¾ Ñ‚Ğ¸Ñ…Ğ¾Â».'),'"In '..s.en..' they pay about $'..ay..' a week."')
if aF(C.slot,x(),2)==1 then ap.record(s.id,'jobs',c(' $')..ay..c('PW=Rö'),C.name,false)end
end
local h=Z[(x()+C.slot+#H.seen)%#Z+1]H.seen[#H.seen+1]=-x()if#H.seen>60 then table.remove(H.seen,1)end
return c(h[1],h[2])end
end,
[64]=function(bR,d5,ap,c,d6,d7,d8,ee,eh,em,aV,H,a,v,bt,b2,aQ,bm,u,x,bo,aF,J)
return function(C,aT)
local f=a.person
if f.energy<4 then a.err=c('õ^ÒZ Dó[NUe.');return false end
if not a.Week.spend(30)then return false end
f.energy=u(0,f.energy-3)local bO,aS=C.tr,H.moodOf(C)local am=d8[aT][bO]
local e=aQ(C)if H.last[e]==aT and am>0 then am=am-1 end
H.last[e]=aT
if aT=='complain'and aS==4 then am=3 elseif aS==4 and am>1 then am=am-1 elseif aS==1 and am==1 then am=2 end
local a7=({[0]=-2,4,7,10})[am]H.said=nil
if aT=='joke'then
local U=v(100)<=30+(f.stats[5]or 5)*4+am*9+(a.Goods and a.Goods.bonus('joke')or 0)H.said=bo(d5,C)H.line=bo(U and d6 or eh,C)a7=U and 6+am*2 or(aS==4 or am==1)and-2 or 1
bt(f,U and 7 or-2,U and-6 or 2)elseif aT=='life'then
local q=H.known[e]or 0
if q<5 and C.trust>=em[q+1]and(am>0 or C.trust>=25)then
local dR=d7[q+1]H.known[e]=q+1
H.line=H.fill(dR[(aF(C.cid*7+C.slot,40+q,#dR))],C)a7=9
elseif q>=5 then H.line=c('õiìC+VCÑ IKA+DG÷ÈÁ NØhÚd.');a7=4
else H.line=bo(bR.life,C);a7=q==0 and 1 or 2 end
bt(f,3,-3)elseif aT=='advice'then H.line=H.advice(C);bt(f,2,-2)elseif am==0 then H.line=bo(bR[aT],C);bt(f,-1,1)else
local dD=aT=='gossip'and a.Events and a.Events.news
if dD and v(4)==1 then H.line=c('û÷? ')..dD..c('Â».')else H.line=bo(ee[aT],C,bO)end
if aT=='complain'then bt(f,2,-9)else bt(f,4,-3)end
end
if a7<0 then bm(C,-a7)else
local aa,cD=aV.bond(C,J(a7*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not cD then a.err=c('÷ÎXPiìCÒ~r]JCÓDEhÚÍ*NUp.')end
end
if aT=='gossip'and am>0 and H.other and v(8)==1 then
for aa,b in ipairs(ap.contacts)do if b.name==H.other and b.cid==C.cid then b.trust=u(0,(b.trust or 14)-3);H.said=c('Ğ UpzÁzEÛFEZ Up~]')..b2(b.name)..c(' -3  ö.')end end
end
H.other=nil
if v(5)<=2 and H.askDay[e]~=x()then H.askDay[e]=x();H.question(C)end
return a7
end
end,
[65]=function(ch,K,ap,c,at,H,a,S)
return function(C,e)local h=ch[H.ask or 0];local i=h and h[2][e]
if not i then return false end
local f,Y=a.person,i[4]if Y and(Y.cash or 0)<0 and f.cash<-Y.cash then a.err=c('øCQÊ@Î.');return false end
return K.tx(function()local q,bO=i[2],tostring(C.tr)if i[5]and i[5]:find(bO,1,true)then q=q+3 end
if i[6]and i[6]:find(bO,1,true)then q=q-4 end
local b=ap.addContact(C.name,C.role,C.cid,0)b.trust=S((b.trust or 14)+q,0,100)local e8=Y and at.fx(f,Y,{n=C.name,f=C.fem,c=C.cid})or''H.said=nil
H.line=H.fill(i[3],C)..' '..c('ı ')..(q>0 and'+'or'')..q..'. '..e8
H.ask=nil
return true
end)end
end,
[66]=function(T,c,aV,H,a,u,x)
return function(C)local f=a.person
if f.energy<10 then a.err=c('øìØ&[i10 XHD.');return end
if f.learnDay==a.elapsed then a.err=c('øBÎX[HU QT.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=u(0,f.energy-7)local b6=T.gainCraft(f,C.craftId,C.trust>=55 and 3 or 2)local B=a.Jobs and a.Jobs.current
if B and B.craftId==C.craftId then B.weeklyPay=a.Jobs.effectivePay(f,B.basePay,C.craftId)end
aV.bond(C,5)H.said=nil
H.line=T.craftName(C.craftId)..': '..(b6 or T.craftLevel(f,C.craftId))..'/100. '..({c('ûĞ SAqK+FÅYUü.'),c('ûĞ•ÿÁ NGĞ˜ ÿÁïMLIKAÅDdü.'),c('ûşt[áí~? ĞFÑtPLü.'),c('ûĞ˜K~? Ğ¥eGĞ­t+[KFoKÕ+ü.')})[x()%4+1]
end
end,
[67]=function(ap,c,aV,H,a,o,S,x)
return function(C)local f=a.person
if f.cash<4 then a.err=c('ø $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=S((f.satiety or 50)+32,0,100);f.mood=S((f.mood or 60)+7,0,100)local aa,cD=aV.bond(C,13)
local dP=a.Items and a.Items.weeklyRoomRent(o.Cities()[C.cid])if dP then ap.record(C.cid,'rent','$'..dP..c('/'),C.name,false)end
H.said=nil
H.line=not cD and c('Ğ•ÿÁ Xğ w=GÀhÚdFØÇBB@IÅÖNDÊÉ.')
or({c('÷ RAYFEZKCK~.'),c('ÀÙRABw=ZÜw~FSíÁMe.'),c('ş&ViëJrINdENLGĞ‘ãö D~Aj.'),c('ûõiQT? Ğ¢BAHü.')})[x()%3+1]
end
end,
[68]=function(K,ap,c,H,a,S,I,aQ,L,x,J)
return function(C,W)local ar,f=a.Goods,a.person
local e=aQ(C)if x()-(H.gift[e]or-99)<7 then a.err=c('úğÔŞHPW=RöF+CÑtìCKË.');return false end
local am,cS=ar.liking(W,C.tr)
return K.tx(function()if not ar.take(W)then return false end
H.gift[e]=x()local q=am==0 and-2 or L(18,J((5+cS^0.5*2)*(am==2 and 1.4 or 0.8)))local b=ap.addContact(C.name,C.role,C.cid,0)b.trust=S((b.trust or 14)+q,0,100)H.list,H.said=nil,nil
H.line=H.fill(am==2 and{'ûĞ­t? úËBi{J|J}!ü ÀXHíDModCÆEAKÏNÉöMíà.'}or am==1 and{'û÷fFÅD~üGÀE×jPd]D~FØØîEAÇô'}
or{'ûĞ..GfüGÀXHíNöMåSÑ„FCìCMáçCô'},C)..' '..c('ı ')..(q>0 and'+'or'')..q..'.'if a.Family and a.Family.p and a.Family.p.n==C.name and q>0 then a.Family.p.love=S(a.Family.p.love+I(q/2),0,100)end
return true
end)end
end,
[69]=function(ch,c,ec,aV,F,ep,H,a,S,I,eI,aQ,bG,eR,u,L)
return function()local C,f=aV.selectedNpc,a.person
if not C or not f then a.screen='place';return end
C.trust=aV.findTrust(C.cid,C.name);C.tr=C.tr or 1
local aS=H.moodOf(C)a.header(C.name,C.age..c(' . Â· ')..C.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,C,aS==1 and 1 or aS==4 and 2 or nil)a.bold(134,72,aV.friendTier(C.trust),220,20);a.text(360,75,C.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,I(328*S(C.trust,0,100)/100),8)a.text(134,120,C.trait,332,18);a.text(134,145,c('÷ ')..F(ec[aS]),332,17)
a.text(134,170,C.place..c(' İóEO]')..(H.known[aQ(C)]or 0)..'/5',332,16)local d=210
if H.said then d=a.wrap(H.said,d,448,22,3)+4 end
if H.line then d=a.wrap(H.line,d,448,25,H.said and 4 or 6)+4 end
if H.ask then
d=a.wrap(H.askText,u(d+4,300),448,26,5)+10
for e,i in ipairs(ch[H.ask][2])do a.btn(8,d,464,58,F(i[1]),function()H.answer(C,e)end);d=d+64 end
a.bottom(function()H.ask=nil end);return
end
if H.list then
local Z=a.Goods.gifts()
a.bold(16,366,c('Ğ§tKŞT?'),448,20)if#Z==0 then a.wrap(c('ıßÎGşéÑ„VFùVFOAAÕRAÓŞöMå+FåSZ eCÏ.'),396,448,25)end
for e=1,L(8,#Z)do local p=a.Items.def(Z[e]);a.btn(8+(e-1)%2*236,396+I((e-1)/2)*58,228,52,c(p[2],p[3]),function()H.give(C,Z[e])end)end
a.bottom(function()H.list=nil end);return
end
d=366
a.text(16,d-2,c('Ğ UpFKf:'),448,16)
for e,h in ipairs(ep)do a.btn(8+(e-1)%2*236,d+19+I((e-1)/2)*49,228,44,F(h[2]),function()H.say(C,h[1])end)end
d=d+219
local aW={{c('Ğ£T[sy'),bG},{c('ú Â· $4, 1 '),eR}}if a.Goods then aW[#aW+1]={c('À...'),function()H.list=true end}end
if C.trust>=55 then aW[#aW+1]={c('ÀHßKÿ'),eI}end
local br=a.Family
if br and br.p and br.p.n==C.name then aW[#aW+1]={c('÷'),a.go('family')}elseif br and br.canCourt(C)then aW[#aW+1]={c('÷ŞOCİ2 F$4'),function()br.court(C)end}end
local s=#aW>4 and 152 or 228
local cQ=#aW>4 and 3 or 2
for e,i in ipairs(aW)do a.btn(8+(e-1)%cQ*(s+4+(cQ==2 and 4 or 0)),d+I((e-1)/cQ)*49,s,44,i[1],function()i[2](C)end)end
a.bottom(function()a.open('place',3)end)end
end,
[70]=function(ar,a,o,dw,u,cS,aF,J)
return function(r,p)local l=ar[p[1]]if not l or not r then return cS(r,p)end
local E=1
if l.here then E=r.id and r.id%10==l.here and 0.8 or 1.45
else
E=dw(r,l)and 0.65 or 1+(aF((r.id or 1)*53+p[1],8,31)-16)/100
if r.class==1 and not dw(r,l)then E=E*1.12 end
if l.south then E=E*(o.Z(r.cells[1])==3 and 0.6 or o.Z(r.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then E=E*a.Events.priceMult(r,p[1])end
return u(1,J(p[6]*E))end
end,
[71]=function(K,aP,af,as,c,by,a,o)
return function(g,W)local f,p,r=a.person,aP[W],o.Cities()[g]
if not f or not p or not r or r.ghost or not as.hasItem(W)then return false end
local ag=by.swapActiveTown(g)local ay=af.payout(r,W)if(ag.cash or 0)<ay then return false,c('õ SC×AÊ@Î')end
return K.tx(function()if W==1 then f.rations=f.rations-1 elseif W==2 then f.meds=f.meds-1 elseif W==7 then f.tent=false
else af.take(W)end
f.cash=f.cash+ay;ag.cash=ag.cash-ay;ag.stock[W]=(ag.stock[W]or 0)+1;ag.dirty=true
return true
end)end
end,
[72]=function(K,aP,aL,ar,af,as,ap,c,at,F,a,o,S,v,L,J)
return function(W)local f,l,p=a.person,ar[W],aP[W]if not l or l.k~='now'or(as.bag[W]or 0)<=0 then return false end
if l.fx.satiety and f.satiety>=96 and not l.fx.mood then a.err=c('õ .');return false end
return K.tx(function()
af.take(W)local r=''if l.lottery then
local V=v(1000)local c2=V<=2 and 250 or V<=12 and 40 or V<=50 and 10 or V<=143 and 3 or 0
r=c2>0 and at.fx(f,{cash=c2,mood=c2>=10 and 12 or 5},{})..c(' øZL^UJ!')or at.fx(f,{mood=-1},{})..' '..({c('ĞœGĞ—QEBe.'),c('øCQ~EXd*ùÑ„æGşÜs.'),c('õJ ~ÊNBMÉÎ.')})[v(3)]
else
r=at.fx(f,l.fx,{})if l.risk and v(100)<=l.risk[1]then r=r..' '..at.fx(f,l.risk[2],{})..' '..F(l.risk[3])end
if l.kids and a.Family then local q=0;for aa,e in ipairs(a.Family.atHome())do e.bond=S(e.bond+l.kids,0,100);q=q+1 end;if q>0 then r=r..c(' ıVAPàpô')end end
if l.guide then
local Z,k,d={},o.xy(a.hero)for D,b in ipairs(o.Cities())do if not b.ghost and b.cells[1]and b.cells[1]~=a.hero and not ap.visited[D]then local i,z=o.xy(b.cells[1]);Z[#Z+1]={math.abs(i-k)+math.abs(z-d),D}end end
table.sort(Z,function(i,z)return i[1]==z[1]and i[2]<z[2]or i[1]<z[1]end)
for e=1,L(2,#Z)do
local b=o.Cities()[Z[e][2]]ap.record(Z[e][2],'jobs',c(' $')..J((aL.meanWeeklyWage(b)or 20)*(aL.econState(b).mult or 1))..c('PW=Rö'),c(''),false)ap.record(Z[e][2],'rent','$'..as.weeklyRoomRent(b)..c('/'),c(''),false)
r=r..(e==1 and c(' ärd]')or', ')..o.title(b)end
if#Z>0 then r=r..'.'end
end
end
af.line=c(p[2],p[3])..'. '..r
a.err=af.line
return true
end)end
end,
[73]=function(aP,c5,c8,ar,af,a,o,u,eS,aF,J)
return function(g)local Z,r,b8={},o.Cities()[g],eS()if not r or r.ghost then return Z end
for e=1,r.class+1 do
local W=c8-1+aF(g*41+e*17,b8+3,c5)for aa=1,c5 do local l,p=ar[W],aP[W];if l.k=='keep'and l.n>=30 and not l.here and p[6]>=5 and a.year>=p[7]and not(p[10]and a.year>p[10]+25)then break end;W=W>=#aP and c8 or W+1 end
local aQ=g..':'..b8..':'..W
if not af.sold[aQ]then af.sold[aQ]=nil;local cy;for aa,w in ipairs(Z)do cy=cy or w.id==W end;if not cy then Z[#Z+1]={id=W,key=aQ,pr=u(1,J(aP[W][6]*(0.3+aF(W+g,b8,20)/100))),dud=aF(W*3+g,b8+1,100)<=22}end end
end
return Z
end
end,
[74]=function(K,aP,ar,af,T,as,c,by,a,I,u)
return function(g,ae)local f,p,l=a.person,aP[ae.id],ar[ae.id]if f.cash<ae.pr then return false,c('øCQÊ@Î')end
if(as.bag[ae.id]or 0)>0 then return false,c('Ğ¢SPÿIPf ìCÆ.')end
if not l.home and not as.canWear(ae.id)and(T.curWeight(f)+p[4]>T.maxWeight(f)or T.curVolume(f)+p[5]>T.maxVolume(f))then return false,c('øCKÿVÌP .')end
return K.tx(function()f.cash=f.cash-ae.pr;af.sold[ae.key]=1
if l.home then local ag=by.swapActiveTown(g);ag.locker[ae.id]=(ag.locker[ae.id]or 0)+(ae.dud and 0 or 1);ag.dirty=true
elseif not ae.dud then as.bag[ae.id]=1;af.w[ae.id]=u(4,I(l.n/2))end
a.err=ae.dud and c('ıZBÿINJ~fIoDFhÁWBÒOGÀHŞùBìCÅ+.')or l.home and c('ş@EA&N@EoNOC(ûĞ–~Áü).')or c('ÀUÕ]ÿÁÔìT.')
return true
end)end
end,
[75]=function(aP,d_,ar,af,T,as,c,by,F,a,o,I)
return function()local g,r,f=o.S(a.hero),o.city(a.hero),a.person
if not g or not r then a.screen='place';return end
local ag=af.restock(by.swapActiveTown(g))a.header(c('Ğœ'),c('Ğ‘ ')..T.curWeight(f)..'/'..T.maxWeight(f)..c(' , ')..T.curVolume(f)..'/'..T.maxVolume(f)..c('  Â·  $')..(ag.cash or 0))
local a8={{},{},{},{},{},{},{},{}}for aa,p in ipairs(aP)do
if a.year>=p[7]and((ag.stock[p[1]]or 0)>0 or as.hasItem(p[1]))then local Z=a8[af.dep(p[1])];Z[#Z+1]=p end
end
local e2=af.used(g)a8[8]=e2
af.d=af.d or 1
for e=1,8 do
local k,d=8+(e-1)%4*117,68+I((e-1)/4)*45
a.btn(k,d,113,41,F(d_[e])..' '..#a8[e],function()af.d=e;a.page=1 end)if e==af.d then a.ink(k+5,d+35,103,4)end
end
local aj=a8[af.d]if#aj==0 then
a.wrap(r.ghost and c('ÀYAD]U^öBÅUÚ.')or c('õ ÑZ yùCyIDGøU*hÏuLÏEr×FBzÇZ eCKAÇô'),190,444,26)
end
local i,z=a.pager(634,#aj,5)for e=i,z do
local d=162+(e-i)*93
a.card(8,d,464,88)if af.d==8 then
local ae=aj[e];local p=aP[ae.id]a.bold(16,d+5,c(p[2],p[3]),300,19);a.text(318,d+7,c(' $')..as.localPrice(r,p),146,16,true)a.text(16,d+28,as.note(ae.id),446,16)
a.text(16,d+58,c('KLñ+FÕ N'),320,16)a.btn(344,d+46,126,40,c('ş $')..ae.pr,function()local U,E=af.buyUsed(g,ae);if not U then a.err=E end end)else
local p=aj[e];local W=p[1]local cR,ca,b3,l=as.localPrice(r,p),ag.stock[W]or 0,as.hasItem(W),ar[W]
local e7=l and(cR<=p[6]*0.8 and c(' Â· Á')or cR>=p[6]*1.25 and c(' Â· '))or''a.bold(16,d+5,c(p[2],p[3]),270,19)a.text(288,d+7,p[4]..c('  Â· ')..p[5]..c(' ')..e7,178,16,true)a.text(16,d+28,as.note(W),446,16)
local bl=b3 and l and l.n and af.w[W]a.text(16,d+58,(ca>0 and ca..c(' .')or'')..(bl and c(' . ')..bl or b3 and(as.worn(W)and c(' ')or c(' '))or''),120,16)local dE=l and l.k=='now'if b3 and dE then a.btn(138,d+46,100,40,c('À'),function()af.use(W)end)
elseif ca>0 and not p[9]and not dE then
a.btn(138,d+46,100,40,c('ø '),function()local U,aX=as.buy(g,W,true);a.err=U and c('ş@EA&N@EoNOC(ûĞ–~Áü).')or aX
end)end
if b3 and not p[9]then a.btn(241,d+46,114,40,c('ÀHÈ$')..af.payout(r,W),function()local U,aX=as.sell(g,W);a.err=not U and(aX or c('ø .'))or nil end)end
if ca>0 then a.btn(358,d+46,112,40,c('ş $')..cR,function()local U,aX=as.buy(g,W,false);if not U then a.err=aX end end)end
end
end
a.bottom(a.go('place'))end
end,
[76]=function(K,A,bx,T,c,a,bh,bZ,v,cO,x,cV,bM)
return function()if A.reh==x()then a.err=c('øBÎX[QT:^Ù=AìCDQ.');return false end
if bM(14)then return false end
if not bh.spend(120)then return false end
return K.tx(function()local f=a.person
A.reh=x();f.energy=f.energy-14
T.gainCraft(f,bx,cV()<50 and 2 or 1)A.tie=bZ(A.tie+5+v(4));cO(1)for aa,E in ipairs(A.m)do if v(3)==1 then E.s=bZ(E.s+1)end end
a.err=#A.m==0 and c('õióBfGşèàJfIEÃù.')or c('÷NdDI')..A.tie..'.'return true
end)end
end,
[77]=function(K,A,bx,T,c,F,db,dc,a,bh,S,v,x,J,cV,bM)
return function(e)if bM(18)then return false end
if A.wr and x()-A.wr<6 then a.err=c('÷UBÅGøU[y[hÁMLÕz]').. 6-(x()-A.wr)..'.';return false end
if not bh.spend(180)then return false end
return K.tx(function()local f=a.person
f.energy=f.energy-18;A.wr=x()local r=F(db[v(#db)])..' '..F(dc[v(#dc)])local e4=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local h=S(J(1+cV()/16+(f.stats[4]+f.stats[6])/6+e4+v(4)-3),1,10)
if#A.songs>=8 then local s=1;for D,j in ipairs(A.songs)do if j.q<A.songs[s].q then s=D end end;table.remove(A.songs,s)end
A.songs[#A.songs+1]={t=r,k=e,q=h,h=0}T.gainCraft(f,bx,1)a.err='Â«'..r..'Â»: '..(h>=9 and c('CjYJFBKZÔÓ~AÿÁ N.')or h>=6 and c('e[y.')or h>=4 and c(' .')or c('ÁÔÁMãEj.'))
a.log(c('Ğœ'),c('øU[y[')..'Â«'..r..'Â».')return true
end)end
end,
[78]=function(A,d3,F,a,aF)
return function(g)local au,bI={},a.year*12+a.current()for e=1,3 do
local j=g*71+e*13
local P=aF(j,bI,2)==1
local q=F((P and{{'ú'},{'ø'},{'Ğ '},{'õ'}}or{{'Ğ“'},{'Ğ'},{'Ğœ'},{'Ğ‘'}})[aF(j,bI+3,4)])..' '..F(({{'Ğ¨'},{'Ğ“'},{'Ğ›'},{'õ'},{'Ğ‘'},{'÷'}})[aF(j,bI+4,6)])
local bD;for aa,E in ipairs(A.m)do if E.n==q then bD=true end end
if not bD then au[#au+1]={n=q,f=P,i=aF(j,bI+1,#d3),s=15+aF(j,bI+2,60),h=70,c=g}end
end
return au
end
end,
[79]=function(K,A,c6,cj,c,O,a,o,v,I,cK,x,J,bM)
return function(e)local f,g=a.person,o.S(a.hero)if not g or o.Cities()[g].ghost then return false end
local N=cj[e]if#A.songs<2 then a.err=c('øìi&[iCÏAyO.');return false end
if A.last[g]and x()-A.last[g]<3 then a.err=c('ĞÑ„AÿÁWCÖÒGıCeuÇz*~AÕCzÇ.');return false end
if(A.pop[g]or 0)<N[6]then a.err=c('÷öBUMFÃEåeC+ö:WìØ')..N[6]..c(',   ')..I(A.pop[g]or 0)..'.';return false end
if f.cash<N[3]then a.err=c('Ğ@BDM')..a.dollars(N[3])..'.';return false end
if(a.hour or 8)>19 then a.err=c('Àd]ÒèìCT.');return false end
if bM(26)then return false end
return K.tx(function()
f.cash=f.cash-N[3]local h={};for D=1,5 do h[D]=v(#c6);for B=1,D-1 do if h[B]==h[D]then h[D]=h[D]%#c6+1 end end end
A.gig={c=g,k=e,i=1,q=h,p=0,n=O.crowd(g,e),hall=12+J(cK()),air=70}a.screen='gig';return true
end)end
end,
[80]=function(K,A,bR,bx,d0,cj,T,c,O,F,a,o,bh,de,bZ,S,v,I,u,cO,x,J,e6)
return function(i)local l,f=A.gig,a.person
if not l or l.done then return end
K.tx(function()if i==5 then if l.big then a.err=c('Ğ“×Äöuyö^ÎX[ìCJ.');return false end;l.big=true end
local N,df,cd=O.effect(i)if l.air+df<0 then l.say=c('÷~WCQ~:^~rIoL=ÅAóD.')elseif cd then l.say=F(d0[i])elseif N>4 then l.say=c('Ğ¥ö .')else l.say=F(bR[i])end
N=N+v(5)-3
l.hall=S(l.hall+N,0,100);l.air=S(l.air+df,0,100);l.prev=i;l.p=l.p+(cd and 3 or 0)l.i=l.i+1
if l.i>5 then
local N=cj[l.k]local bb=S(l.hall/100,0,1)local b9=A.last[l.c]and x()-A.last[l.c]<28
local eH=J(l.n*N[4]/100*(l.k==1 and bb*1.6 or 1))
local cN=J(eH/(1+#A.m*0.2))local aC=J(bb*(6+l.k*4)*(b9 and 0.3 or 1)*(1-(A.pop[l.c]or 0)/160)-(bb<0.3 and 4 or 0))f.cash=f.cash+cN;f.energy=u(3,f.energy-26);f.mood=S((f.mood or 60)+J(bb*16-4),0,100);f.stress=S((f.stress or 0)+J(6-bb*14),0,100)
de(l.c,aC);if aC>0 then e6(l.c,aC)end
A.last[l.c]=x();A.n=A.n+1;A.best=u(A.best,l.n);cO(bb>0.5 and 6 or-4)T.gainCraft(f,bx,2);for aa,j in ipairs(A.songs)do j.h=bZ(j.h+J(j.q*bb*N[2]^0.3/2))end
if a.Politics and aC>2 then a.Politics.addFame(l.c,I(aC/3))end
l.done,l.got,l.up,l.gr=true,cN,aC,bb
A.tour[l.c]=x()local q=0;for b,p in pairs(A.tour)do if x()-p>70 then A.tour[b]=nil else q=q+1 end end
if q>=5 then
A.tour={};A.tours=(A.tours or 0)+1
local dL=20+O.fame()*4;f.cash=f.cash+dL;l.tour=dL
for b in pairs(A.pop)do de(b,5)end
if a.Past then a.Past.add(c('Ğ“DHÒ]ÚIeU BXÄÔÕË.'))end
end
a.log(c('şù'),o.title(o.Cities()[l.c])..', '..a.lower(F(N[1]))..c(':  ')..l.n..', +'..a.dollars(cN)..'.')
bh.spend(180)end
return true
end)end
end,
[81]=function(K,A,c,a,o,bE,cK,x,J)
return function()local j,f=bE(),a.person
if a.year<1900 then a.err=c('À×DdíÿÁWChJGĞ—QEyAKöMoÒù.');return false end
if#A.songs<4 then a.err=c('ı[×DğAÄiVCyO.');return false end
if A.rd and x()-A.rd<120 then a.err=c('ÀH×[×DğèÿÁWCà×Gı*EU]').. 120-(x()-A.rd)..'.';return false end
if f.cash<60 then a.err=c('÷  $60.');return false end
if o.city(a.hero).class<2 then a.err=c('÷AÆIãEåeŞ.');return false end
return K.tx(function()f.cash=f.cash-60;A.rd=x()local h=0;for aa,k in ipairs(A.songs)do h=h+k.q end;h=h/#A.songs*0.5+cK()*0.5
A.recs[#A.recs+1]={t=j.t,q=J(h*10),w=40}
if#A.recs>4 then table.remove(A.recs,1)end
a.err=c('À×Dğèû')..j.t..c('üP×GıX ÁMSöW=RöFKèÁÔÚ.')a.log(c('Ğœ'),a.err);return true
end)
end
end,
[82]=function(a)
return function(D)local Q=a.Pen
return function(m,n,e)
if D==1 then Q.limb(m(4),n(70),0.8*e,m(30),n(78),0.8*e,1);Q.ball(m(6),n(70),6*e,4,4*e);Q.path({m(0),n(84),m(28),n(62)})elseif D==2 then Q.ball(m(-20),n(52),10*e,2,2.5*e);Q.ball(m(20),n(56),12*e,2,2*e);Q.ball(m(0),n(26),17*e,3);Q.box(m(-30),n(52),20*e,22*e);Q.path({m(20),n(56),m(20),n(4)})
elseif D==3 then Q.limb(m(14),n(96),1.4*e,m(14),n(54),1.6*e,1);Q.shape({m(4),n(58),m(24),n(58),m(22),n(42),m(30),n(22),m(22),n(4),m(6),n(4),m(-2),n(22),m(6),n(42)},3,2)elseif D==4 then Q.shape({m(8),n(84),m(30),n(84),m(38),n(90),m(38),n(76),m(30),n(81),m(8),n(81)},1);Q.box(m(14),n(82),10*e,6*e)
elseif D==5 then for h=-3,3 do Q.path({m(h*3),n(72),m(h*3),n(50)})end;Q.box(m(-12),n(73),24*e,24*e);Q.box(m(-18),n(75),6*e,28*e);Q.box(m(12),n(75),6*e,28*e)elseif D==6 then Q.box(m(-26),n(44),52*e,5*e);for h=0,8 do Q.path({m(-24+h*6),n(44),m(-24+h*6),n(39)})end;Q.shape({m(-28),n(39),m(28),n(39),m(28),n(4),m(-28),n(4)},4)
elseif D==7 then Q.ball(m(12),n(80),2.6*e,1);Q.path({m(12),n(79),m(12),n(2)});Q.path({m(13),n(79),m(13),n(2)});Q.path({m(4),n(1),m(20),n(1)})else Q.limb(m(6),n(54),1.2*e,m(34),n(72),1.2*e,1);Q.ball(m(4),n(53),4*e,1);Q.ball(m(-3),n(50),9*e,3);Q.ball(m(8),n(56),7*e,3)end
end
end
end,
[83]=function(A,a,S,I,eN,L,J)
return function(d,l)local Q=a.Pen
local q=1+#A.m;local dy=l and I((l.hall or 0)/25)or 1
d=d+a.oy
local b0=S(J((l and l.n or 8)^0.5*1.3),4,17)Q.show('stage'..q..dy..b0..(l and l.i or 0),8,d,471,d+200,function()for aY=0,1 do for e=1,b0-aY do
local k=240+(e-(b0-aY+1)/2)*448/b0;local av=d+186-aY*13
if e*7%5<dy then local t=e%2==0 and 1 or-1;Q.limb(k+t*8,av+12,3,k+t*13,av-17,2.5,1);Q.ball(k+t*13,av-20,3,2)end
local cF=(e*5+aY)%4
if cF==0 then Q.shape({k-14,av-3,k+14,av-3,k+14,av-5,k+8,av-5,k+7,av-12,k-7,av-12,k-8,av-5,k-14,av-5},1)elseif cF==1 then Q.ball(k,av-9,4,1)end
Q.ball(k,av,8,cF==3 and 2 or 1);Q.shape({k-14,av+26,k-13,av+13,k-5,av+8,k+5,av+8,k+13,av+13,k+14,av+26},aY==0 and 1 or 4)end end
Q.lines(34,d+148,412,12,3);Q.box(34,d+146,412,16);Q.solid(30,d+143,420,4)for e=0,8 do local k=60+e*45;Q.ball(k,d+141,6,2,4)end
for e=1,q do
local k=240+(e-(q+1)/2)*L(86,330/q);local E=A.m[e-(e>(q+1)/2 and 1 or 0)];local a2=e==I((q+1)/2)local r=a2 and a.person or E or A.m[1];if a2 then E=nil else E=A.m[e<I((q+1)/2)and e or e-1]end
Q.man(k,d+141,92,{coat=a2 and 1 or e%2==0 and 3 or 2,legs=1,fem=a2 and a.person.female or E and E.f,hat=a2 and'bowler'or nil,arms=E and E.i==6 and{12,46,-14,46}or E and E.i==4 and{16,80,10,80}or{17,62,-4,54},hold=eN(E and E.i or 8),step=e%2==1})
end
for e=0,10 do Q.path({90+e*30,d+122,46+e*39,d+143})end;Q.path({80,d+122,400,d+122});Q.mark({80,d+122,400,d+122,450,d+143,30,d+143})for t=-1,1 do for h=0,1 do Q.ball(240+t*30,d+32+h+(t==0 and 5 or 0),4,2,6)end end
Q.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do Q.path({208+e*11,d+50,208+e*11,d+56})end;Q.path({240,d+20,240,d+40});Q.path({200,d+40,240,d+20,280,d+40})
for t=-1,1,2 do local k=240+t*232
local f={k,d+6,k-t*96,d+6,k-t*88,d+50,k-t*62,d+92,k-t*34,d+108,k-t*52,d+143,k,d+143}for e=1,8 do Q.path({k-t*e*11,d+20,k-t*e*9,d+56,k-t*e*4.4,d+106});Q.path({k-t*e*4.4,d+110,k-t*e*6,d+143})end
Q.shape({k,d+103,k-t*37,d+104,k-t*35,d+111,k,d+110},1);Q.shape(f,2)
end
for e=0,7 do local k=8+e*58;Q.shape({k,d+5,k+58,d+5,k+50,d+18,k+29,d+25,k+8,d+18},3,1)end
Q.solid(8,d,464,5)Q.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})Q.ball(318,d+66,12,4);Q.box(8,d,463,200)end)
end
end}