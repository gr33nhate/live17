return{function()
do
local a=Sim
local d,s,E,w,J,am=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ag,V,N,L,ah=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local P=a.Story and a.Story.RATE or 40
local ar=s.screens
local function W()return a.st.hero end
local function dw(j)return ah(100)<=j end
local p=E.q
local ak=a.data(1275,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function cI()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function nM()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bv(z,j)a.Self.fame(z,j)end
local function cC(bz,...)if a.Press then a.Press.note('life',bz,0,...)else a.news(bz,0,...)end end
local function bP(cP,K,aN)if cP~='world'then K=L(K,N(0,a.st.towns[cP[1]][cP[2]]))end
if K>0 then a.pay(cP,'hero',K,aN)end
return K
end
local function dW(cP,K,aN)K=L(K,N(0,W().cash))if K>0 then a.pay('hero',cP,K,aN)end
return K
end
local function eV(a8)a8=a8 or J.natOf(E.town())for z,b in ipairs(a.st.towns)do if b.cap and(b.nat or 1)==a8 then return{z,'gov'}end end
return{1,'gov'}end
local function hH(M)if a.Law then a.Law.crime(M,W().town,0);return true end end
local function mf(aF,nG)if a.st.min+aF>a.DAY then return d(-466)end
if nG and W().energy<nG+5 then return d(-7572)end
end
local function hz(aF,nG)a.st.min=a.st.min+aF
if nG then E.fx({energy=-nG})end
end
local function fe(z,i,bJ)local he=a.Games and a.Games[z]if he then return he(i,bJ)end
bJ(V(i.base+ah(41)-21,0,100))end
local function aX(aH)return aH>=66 and d(-7573)or aH>=52 and d(-7574)or aH>=40 and d(-4267)or d(-4956)
end
local function tr(u,h,n,i,e)local o=i*2//3
u:polyline({h-i,n,h-o,n-e,h+o,n-e,h+i,n,h+o,n+e,h-o,n+e,h-i,n})end
local function nq(e,z,j)local y=V((e.pop[z]or 0)+j,0,1000)e.pop[z]=y>0 and y or nil
end
local function n1(e,j)for C,A in ipairs(e.m)do A.h=V(A.h+j,0,100)end end
local function an(b)local c=W()local z=c.town
a.Self.apply(b,{as={cash='_',pop='_',band='_',muz='_'}})if b.cash then
if b.cash>0 then bP({z,'folk'},b.cash*P,'scene')else dW({z,'biz'},-b.cash*P,'scene')end
end
local e=a.st.band
if e then
if b.pop then for f in pairs(e.pop)do nq(e,f,b.pop*10)end;nq(e,z,b.pop*10)end
if b.band then n1(e,b.band);e.tie=V(e.tie+b.band//2,0,100)end
if b.muz then e.sk=L(100,e.sk+b.muz)end
end
end
local js={}a.Maim=js
local c0=a.BodyParts
local aG={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local function zv(f)local A=aG[f]or f=='eye'and{'eyes',2}if A then return c0.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[f]return v and v[1]or a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f}end
local function b6(f)local c=W()if f=='eye'then return c0.get(c,'eyes')==2 and 1 or nil end
local A=aG[f]if not A then local b=c.traits;return b and b[f]or nil end
if c0.get(c,A[1])~=A[2]then return nil end
return c.aid and c.aid[A[1]]and 2 or 1
end
js.has=b6
function js.any()return c0.marked(W())end
function js.unfit(bE)local c=W()if bE<3 then local aj=c0.able(c,'see');if aj then return aj end end
if bE==1 then local aj=c0.able(c,'heavy');if aj then return aj end end
end
local aK
function js.give(f,jm,aN)local c,A=W(),cI()local b=c.traits
if not b then b={};c.traits=b end
local bJ
if f=='eye'then
local t=c0.get(c,'eyes')if t>=3 then return end
bJ=c0.set(c,'eyes',t>=2 and 3 or 2)
if t>=2 then f='blind'end
elseif aG[f]then bJ=c0.set(c,aG[f][1],aG[f][2])elseif not b[f]then b[f]=true;bJ=true end
if not bJ then return end
E.fx({health=-L(15,N(0,c.health-8)),mood=-25},jm and'war'or'ill')if jm then A.pen=N(A.pen or 0,w.wage(E.town(),420)*35//100)end
local br=aG[f]and aG[f][1]or f=='eye'and'eyes'if br then cC({'1sN','1sN'},c0.name(br),c0.word(c,br),aN and(G(aN)..' ')or'')else cC({'1sO','1sO'},a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f})end
if c.job and E.unfit(c.job.tier,a.st.towns[c.job.town],c.job.plot)then E.lose({'1sP','1sP'})end
if jm and not nM()then aK('maimed',{tr=f})end
return f
end
local function it(M,j)if a.Body and a.Body.hurt then return a.Body.hurt(M)end
E.fx({health=-L(j,N(0,W().health-6))},'war')end
local tp=E.unfit
function E.unfit(bE,b,bj)return js.unfit(bE)or tp(bE,b,bj)end
E.CAUSE.war={'1sQ','1sQ'}local function Bl(b,f)local c,A=W(),cI()local cN=w.wage(b,420)*(f=='blind'and 16 or 8)//5
local c1=f~='blind'and A.vet
local aR=(f=='arm'and d(-7579)or f=='leg'and d(-7580)or d(-7581))..(c1 and d(-7582)or a.money(cN))
local aj=mf(f=='blind'and 300 or 180)or not c1 and c.cash<cN and ag(d(-3978),a.money(cN))return{'b',aR,function()hz(f=='blind'and 300 or 180)if c1 then local i=eV();cN=L(cN,N(0,a.st.towns[i[1]].gov));if i[1]~=b.id then a.pay(i,{b.id,'gov'},cN,'care')end
else a.pay('hero',{b.id,'gov'},cN,'care')end
if f=='blind'then
if dw(a.year()>=1970 and 93 or 75)then
A.cat=nil
c0.set(c,'eyes',1,true)cC({'1sV','1sV'})a.note(d(-7584))
else a.note(d(-7585))end
return
end
c0.give(c,aG[f][1])a.note(f=='arm'and d(-7586)
or d(-7587))end,nil,aj or nil}end
local rq={420,560,900,1400,1900}local function gg(l)return ak:get('rank')[l]end
local function jm()
local q,A=a.st,cI()local aY=a.Press and a.Press.active('war',q.hero.town)if not aY then return end
local r=A.w
if not r or r.at~=aY.at or r.d0~=aY.left+q.day//7 then
local fV=q.nn or 1
local i=J.natOf(q.towns[aY.at]or E.town())r={at=aY.at,d0=aY.left+q.day//7,a=i,b=fV>1 and(i+a.hash(q.seed,aY.at,q.day,89)%(fV-1))%fV+1 or 0,tilt=0}
A.w=r
end
return r
end
local function rH(a8)local r=jm()return r and(r.b==0 or r.a==a8 or r.b==a8)and r or nil
end
local function sn(m5)local c,A=W(),cI()local r=m5 and jm()if r then r.called=true end
if A.f then
if m5 and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ah(3),a.st.day+21,true end
return d(-7588)end
if c.mayor then return d(-7589)end
if c.jail then return d(-7590)end
local be=E.age()if be<18 then if r then r.called=nil end;return d(-7591)end
if be>50 then return d(-1671)end
if c0.able(c,'army')then
return d(-7592)..d(-7593)..d(-7594)end
local B=c.job
if B then
E.settle(B)
B.wn=0
c.job=nil
end
A.f={r=A.mil or c.edu>=3 and 3 or 1,n=1,sum=0,q=ah(3),at=a.st.day+21,job=m5 and B or nil,nat=J.natOf(E.town()),town=c.town,war=m5 or nil}c.army=true
cC(m5 and{'1sh','1sh'}or{'1si','1si'})
if m5 then s.home('front')end
return d(-7588)end
local function hR()cI().f=nil;W().army=nil end
local function gu()local c=W()c.health,c.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
local function CD(bs)local c,A=W(),cI()local x=A.f
if not x then return end
local kn=x.r>=4
local fk=bs>=78 and 3 or bs>=52 and 2 or bs>=28 and 1 or 0
local dC=kn and 0 or fk==0 and 3 or fk==1 and ah(2)or fk==2 and ah(2)-1 or 0
local F={G(ak:get('ends')[(kn and 5 or 1)+fk])}x.sum,x.n,x.q,x.at=x.sum+fk,x.n+1,ah(3),a.st.day+21
A.dr=L(100,A.dr+5+fk*2)E.fx({mood=-8})if not kn then
E.fx({health=-L(dC*14,N(0,c.health-12))},'war')if dC>=3 and dw(a.year()<1943 and 14 or 9)then
cC({'1sj','1sj'})return gu()end
if dw(dC>=3 and 55 or dC==2 and 14 or dC==1 and 3 or 0)then
local f=js.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ah(10)],true)if f then F[#F+1]=d(-7598)..' '..G(zv(f))..d(-7599);x.home=true end
elseif dC>=3 then
F[#F+1]=d(-7600)it(ah(2)==1 and'cut'or'ribs',0)end
if fk>0 and dC<2 and dw(20)then x.med=N(x.med or 0,2)end
if dC>=3 and not x.home and ah(2)==1 then x.home=true end
elseif fk==0 and dw(5)then
cC({'1sn','1sn'})return gu()end
if fk==3 then x.med=N(x.med or 0,kn and 3 or 1)end
if fk>=2 and x.r~=3 and x.r~=5 and dw(fk==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-7602)..G(gg(x.r))..'.'
elseif fk==3 and x.r==3 and c.edu>=2 and ah(3)==1 then
x.r=4
F[#F+1]=d(-7603)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(fk*2-3)*(kn and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
local function Bu()local A=cI()local x=A.f
local kn=x.r>=4
local cd=V(x.n-(A.dr>=45 and 1 or 0),1,3)fe(kn and'command'or'soldier',{id='front',lv=cd,hard=true,base=56+(kn and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cd*6},CD)
end
local function ab()local c,A=W(),cI()local x=A.f
A.mil=N(A.mil or 0,x.r)bP(eV(x.nat),(30+x.r*15)*P,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=L(100,A.dr+4)bv(c.town,x.med*5)cC({'1sq','1sq'},gg(x.r),ak:get('med')[x.med])
else cC({'1sr','1sr'},gg(x.r))end
local B=x.job
local b=B and a.st.towns[B.town]local bc
if x.pro and not x.home and not js.any()then
x.war,x.over,x.med=nil,nil,nil
bc=d(-7606)
else
hR()if x.pro then bc=d(-7607)end
if B and B.town==c.town and w.isOpen(b,B.plot)and not E.unfit(B.tier,b,B.plot)then
B.miss=0;c.job=B
bc=d(-7608)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for C,f in ipairs{'blind','leg','arm','eye'}do if b6(f)then A.seen1=true;aK('maimed',{tr=f});break end end
end
a.save()s.home('hero')
if bc then a.note(bc)end
end
local function B4()local c,A=W(),cI()local jm=A.f.war
hR()A.mil=nil
cC({'1sv','1sv'})s.home('hero')if not jm then
bv(c.town,-4)return a.note(d(-7503))
end
if dw(48+p(3)*6+p(6)*4)then
bv(c.town,-10)a.note(d(-7610))
else
if not hH('desert')then bv(c.town,-20);c.traits=c.traits or{};c.traits.record=true end
a.note(d(-7611))end
end
local function Ci(bs)local A=cI()local x=A.f
A.dr=L(100,A.dr+1+bs//34)
local m=bs>=70 and d(-7612)or bs>=35 and d(-7613)
or d(-7614)if x and bs>=60 and x.r<3 and A.dr>=x.r*30 and dw(15)then
x.r=x.r+1
m=m..' '..d(-7602)..G(gg(x.r))..'.'
end
a.note(m..' '..d(-7615)..A.dr..'.')end
local function FH(u,h,n,r,c)local H=n+c-28
u:polyline({h,n+62,h+82,n+48,h+172,n+56,h+272,n+44,h+372,n+54,h+r,n+46})for f=0,2 do for t=0,3 do tr(u,h+316+f*44+t*5,n+38-t*9-f*3,5+t*2,4+t)end end
u:polyline({h+112,n+22,h+120,n+14,h+128,n+20,h+136,n+14,h+144,n+22})
for f=0,3 do
local i=h+246+f*52
u:line(i,H-52,i+20,H-92);u:line(i+20,H-52,i,H-92);u:line(i-8,H-66,i+52,H-76);u:line(i-8,H-80,i+52,H-64)end
for l=0,2 do for f=0,6 do tr(u,h+240+f*30+l%2*14,H-9-l*17,15,8)end end
u:polyline({h+10,H-48,h+56,H-84,h+102,H-48});u:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for f=0,1 do
local i,e=h+136+f*52,H-22-f*4
u:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})u:rect(i-7,e,15,10);u:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for t=0,2 do u:line(h,H+t,h+r,H+t)end
for f=1,22 do u:line(h+f*20,H+5,h+f*20-12,H+26)end
end
ar.front=function(gq)local c,A=W(),cI()local x=A.f
if not x then return{{'h',d(-7616)},{'t',d(-7617)}}end
if gq then
return{{'h',x.war and d(-7618)or d(-7619)},
{'t',x.war and d(-7620)
or d(-7621)},{'b',x.war and d(-7622)or d(-7623),B4},{'b',d(-1285),function()s.back()end}}end
local e={{'h',x.war and d(-7624)or d(-7616)},
{'s',d(-7625)..G(gg(x.r))..(x.war and d(-7626)..x.n-1 ..d(-7627)or d(-7628)..a.money(w.wage(E.town(),rq[x.r]))..d(-818))},{'img',190,FH}}if not x.war then
e[#e+1]={'t',d(-7629)}e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}
e[#e+1]={'b',d(-7632),function()hz(180,20);c.did.drill=a.st.day
fe('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},Ci)end,nil,c.did.drill==a.st.day and d(-468)or c.town~=x.town and d(-7633)or mf(180,20)or nil}
e[#e+1]={'b',d(-7502),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-7634)
or d(-7635)}if x.med then e[#e+1]={'t',d(-7636)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-7637),ab}return e
end
local bo=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-7638)or d(-7639)}
e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}e[#e+1]={'b',d(-7640),Bu,nil,bo>0 and ag(d(-7641),bo)or nil}
e[#e+1]={'b',d(-7642),function()s.go('front',true)end}return e
end
local p8=s.go
function s.go(ai,ct)if nM()and ai~='front'and ai~='scene'and ai~='menu'and not s.bare[ai]then
local ax=s.stack[#s.stack]
if ax and ax[1]=='front'then return end
ai,ct='front',nil
end
return p8(ai,ct)end
local DU=a.Day.live
function a.Day.live(j,jj)local x=nM()if not x then
DU(j,jj)if nM()then s.home('front')end
return
end
local q,c=a.st,a.st.hero
local B0=q.day
for C=1,j do
if q.day>=x.at or x.over or c.dead then break end
c.food,c.ill=100,nil
if c.health<45 then c.health=45 end
E.night('ward')end
if c.dead then a.forget();s.home('dead');return end
a.save()a.note(ag(d(-7643),q.day-B0))
end
local oT={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local function wT(b,f)for cK in oT[f][1]:gmatch('%S+')do if w.has(b,cK)then return cK end end
end
local function yh(b,f,j)return N(3*P,w.wage(b,420)//5*(80+j*45)//100*oT[f][3]//100*(100+p(5)*4)//100)
end
local function yD(f,j)local l=oT[f]return 58+p(1)*l[4]+p(2)*l[5]//2+p(3)*l[6]+cI().dr//5-j*7-(f==3 and 3 or 0)end
local function EE(b,f)local c,A=W(),cI()if not wT(b,f)then return d(-7644)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-7645)..v..'.'end
if c0.able(W(),'fight')then return d(-7646)end
if c.ill then return d(-7647)end
if c.health<45 then return d(-7648)end
if c.energy<35 then return d(-7649)end
return mf(120)end
local function wx(b,f,m2)local c,A=W(),cI()local j=L(9,A.rr[f]+1)local aA,cK=yh(b,f,j),wT(b,f)fe('fight',{kind=f,n=j,lv=2+j,base=yD(f,j)},function(bs)local fZ,sY=bs>=50,bs>=82 or bs<18
local gw={b.id,'folk'}
local m
hz(120,22);A.rlast=a.st.day
if f<3 then bv(b.id,fZ and 3 or 1)end
A.dr=L(100,A.dr+(fZ and 3 or 1))local s7=L((100-bs)*26//100*oT[f][2]//100,N(0,c.health-6))E.fx({health=-s7},'work')if fZ then
A.rw=A.rw+1;A.rr[f]=L(9,A.rr[f]+1)local bY=bP(f==3 and gw or{b.id,cK=='drink'and'biz'or'gov'},aA,'prize')+bP(gw,m2,'bet')
A.rwon=A.rwon+bY
E.fx({mood=12})m=(sY and d(-7650)or d(-7651))..d(-7652)..a.money(bY)..'.'if j==9 and not A.rch[f]then
A.rch[f]=true
cC(f==3 and{'1tb','1tb'}or{'1tc','1tc'},ak:get('kind')[f][1])m=m..d(-7655)end
else
A.rl=A.rl+1
if A.rr[f]>0 and ah(2)==1 then A.rr[f]=A.rr[f]-1 end
dW(gw,m2,'bet')local bY=f<3 and bP({b.id,cK=='drink'and'biz'or'gov'},aA*3//10,'prize')or 0
m=(sY and d(-7656)or d(-7657))..(bY>0 and d(-7658)..a.money(bY)..'.'or'')
if sY and dw(20+j*3+(f==3 and 20 or 0))then
it(({'ribs','head','arm'})[ah(3)],8)m=m..' '..d(-7659)end
end
if s7>0 then m=m..d(-7660)..s7..'.'end
if f==3 and dw(10-p(6)*2)then
if not hH('fights')then dW({b.id,'gov'},20*P,'fine')end
m=m..d(-7661)end
cC({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[f][1],ak:get('foe')[j][1],fZ and{'1tk','1tk'}or{'1tl','1tl'})
a.save()a.note(m)end)end
local wD={}ar.ring=function()local c,A,b=W(),cI(),E.town()local e={{'h',d(-7664)},{'s',d(-7665)..A.rw..d(-7666)..A.rl..(A.rwon>0 and d(-7667)..a.money(A.rwon)or'')..d(-7631)..A.dr}}
for f=1,3 do
local j=L(9,A.rr[f]+1)local d2,dl,aA=ak:get('kind')[f],ak:get('foe')[j],yh(b,f,j)local av=wD[j*4+f]if not av then av={n=j,s=f+3,age=22+j*2};wD[j*4+f]=av end
e[#e+1]={'img',96,function(u,h,n)a.Face.who(u,h,n,0.72,av)s.bold(h+88,n+2,G(d2[1])..(A.rch[f]and d(-7668)or d(-7669)..j..d(-7670)),20)
for k,aB in ipairs(s.wrap(G(d2[2]),16,356))do if k<3 then s.text(h+88,n+8+k*20,aB,16)end end
s.text(h+88,n+70,G(dl[1])..d(-7671).. 2+j..d(-7672)..a.money(aA),16)end}local aj=EE(b,f)if aj then e[#e+1]={'s',aj}else
e[#e+1]={'s',a.cap(G(dl[2]))..'. '..d(-7673)..aX(yD(f,j))..'.'}local aI={'g',{d(-7674),function()wx(b,f,0)end}}local m2=L(c.cash,aA*2)if m2>=2*P then aI[3]={d(-7675)..a.money(m2),function()wx(b,f,m2)end}end
e[#e+1]=aI
end
end
e[#e+1]={'s',d(-7676)}return e
end
local b5,bD,gq=1,nil,nil
local function ki()return a.st.band end
local function lr(e)local m,j=e.sk*50,0
for C,A in ipairs(e.m)do j=j+A.sk end
if#e.m>0 then m=m+j*30//#e.m+e.tie*20 else m=m+e.sk*15 end
return V(m//1000,0,10)end
local function bW(e)local i,fy=0,0
for z,b in ipairs(a.st.towns)do
local g=w.pop(b)local r=g<150 and 1 or g<1500 and 2 or 3
i,fy=i+(e.pop[z]or 0)*r,fy+r
end
e.f=fy>0 and i//(fy*10)or 0
return e.f
end
local function yo(x)return x>=60 and d(-7677)or x>=35 and d(-7678)or x>=15 and d(-7679)or x>=4 and d(-7680)or d(-7681)
end
local function bN(m)return'«'..G(ak:get('ta')[m.a])..' '..G(ak:get('tb')[m.b])..'»'end
local function aq(e)local ax
for C,m in ipairs(e.songs)do if not ax or m.q*10+m.h>ax.q*10+ax.h then ax=m end end
return ax
end
local function CM(b,ee)if ee[5]==''then return 0 end
for cK in ee[5]:gmatch('%S+')do if w.has(b,cK)then return w.find(b,cK)[1]end end
end
local function wa(e,b,f,ee)local g=e.pop[b.id]or 0
local j=f==1 and ee[2]//2 or ee[2]*V(300+g*8//10-(f-2)*70,60,1000)//1000
if e.last[b.id]and a.st.day-e.last[b.id]<28 then j=j*45//100 end
return N(3,L(j,w.pop(b)//4))end
local function Ej(e,b,f,ee)local c=W()if#e.songs<2 then return d(-7682)end
if e.last[b.id]and a.st.day-e.last[b.id]<3 then return d(-7683)end
if(e.pop[b.id]or 0)<ee[6]*10 then return d(-7684)..ee[6]..d(-7685)..(e.pop[b.id]or 0)//10 ..'.'end
if c.cash<ee[3]*P then return d(-7686)..a.money(ee[3]*P)..'.'end
if a.st.min>780 then return d(-7687)end
return mf(180,26)end
local function tx(e,b,f)local c=W()local ee=ak:get('hall')[f]local j,cd=wa(e,b,f,ee),lr(e)local ax=aq(e)fe('gig',{hall=f,crowd=j,level=cd,base=34+cd*5+p(5)*3+(ax and ax.q or 0)},function(bs)
local Y,z=a.st.day,b.id
local ay=e.last[z]and Y-e.last[z]<28
dW({z,ee[8]},ee[3]*P,'rent')local bY=j*ee[4]*P//100*(f==1 and bs*16//10 or 40+bs*8//10)//100
local b2=bP({z,'folk'},bY*10//(10+#e.m*2),'concert')local cD=bs*(6+f*4)//10*(ay and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bs<30 and 40 or 0)
hz(180,26)E.fx({mood=bs*22//100-10})nq(e,z,cD)if cD>0 then
for C,l in ipairs(J.roadsOf(z))do nq(e,l[1]==z and l[2]or l[1],cD*3//10)end
end
e.last[z],e.n,e.best=Y,e.n+1,N(e.best,j)n1(e,bs>50 and 6 or-4)e.sk=L(100,e.sk+2)for C,m in ipairs(e.songs)do m.h=L(100,m.h+m.q*bs//100*ee[7]//2)end
if cD>20 then bv(z,cD//30)end
local m=(bs>75 and d(-7688)or bs>50 and d(-7689)or bs>30 and d(-7690)or d(-7691))..'. '..G(ak:get(bs>50 and'good'or'bad')[ah(5)])..' '..d(-7692)..j..d(-7693)..a.money(b2)..d(-7694)..(cD>=0 and'+'or'')..cD//10 ..d(-7695)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Y
local fl=0
for o,v in pairs(e.tour)do if Y-v>70 then e.tour[o]=nil else fl=fl+1 end end
if fl>=5 then
e.tour={}local o4=bP('world',(20+bW(e)*4)*P,'concert')for o in pairs(e.pop)do nq(e,o,50)end
cC({'1uG','1uG'})
m=m..' '..d(-7697)..a.money(o4)..d(-7698)end
bW(e)cC({'1uJ','1uJ'},ee[1],j,'+'..a.money(b2))
a.save()a.note(m)end)end
local function Ex(e)hz(120,14);e.reh=a.st.day
e.sk=L(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ah(4),0,100);n1(e,1)for C,A in ipairs(e.m)do if ah(3)==1 then A.sk=L(100,A.sk+1)end end
a.note(#e.m==0 and d(-7700)or d(-7701)..e.tie..'.')
end
local function pf(e,f)local c=W()hz(180,18);e.wr=a.st.day
local m={a=ah(10),b=ah(12),k=f,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(c.mood-55)//15+ah(4)-3,1,10)}if#e.songs>=8 then
local r=1
for k,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=k end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=m
e.sk=L(100,e.sk+1)a.note(bN(m)..': '..(m.q>=9 and d(-7702)or m.q>=6 and d(-7703)or m.q>=4 and d(-7704)or d(-7705)))
end
local function Ew(e,b)if a.year()<1900 then return d(-7706)end
if#e.songs<4 then return d(-7707)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-7708)..v..'.'end
if W().cash<60*P then return ag(d(-7709),a.money(60*P))end
if w.pop(b)<1500 then return d(-7710)end
end
local function qp(e,b)local m,K=aq(e),0
a.pay('hero',{b.id,'biz'},60*P,'record');e.rd=a.st.day
for C,h in ipairs(e.songs)do K=K+h.q end
e.recs[#e.recs+1]={a=m.a,b=m.b,q=K*5//#e.songs+lr(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cC({'1uV','1uV'})a.note(d(-7712)..bN(m)..d(-7713))
end
local function mK(e,b)local F,gB={},a.st.day//28
for f=1,3 do
local l=a.hash(a.st.seed,b.id*71+f*13,gB,31)local A={f=l%2==1,n=l//2%12+1,s=l//24%16+1,i=l//400%7+1,sk=15+l//2800%60,h=70,age=20+l//170000%30}local d1
for C,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then d1=true end end
if not d1 then F[#F+1]=A end
end
return F
end
local function br(e,f)table.remove(e.m,f);e.tie=N(5,e.tie-10)end
local function dG(u,h,n,r,c)local e=ki()local c8=h+r//2
u:rect(h,n,r,c);s.fill(h,n,r,4)for t=-1,1,2 do
local o=c8+t*(r//2)u:polyline({o,n+4,o-t*92,n+4,o-t*84,n+44,o-t*60,n+82,o-t*34,n+96,o-t*50,n+126,o,n+126})
for f=1,6 do u:polyline({o-t*f*13,n+16,o-t*f*10,n+50,o-t*f*5,n+94})end
end
for f=0,7 do
local i=h+f*r//8
u:polyline({i,n+4,i+7,n+16,i+r//16,n+23,i+r//8-7,n+16,i+r//8,n+4})end
u:line(h+76,n+110,h+r-76,n+110)for f=0,10 do u:line(h+86+f*28,n+110,h+44+f*36,n+126)end
u:rect(h+26,n+126,r-52,12)local j=1+(e and#e.m or 0)for f=1,j do
local cu=c8+(2*f-j-1)*34-27
if f==(j+1)//2 then a.Face.hero(u,cu,n+44,0.54)else a.Face.who(u,cu,n+44,0.54,e.m[f>(j+1)//2 and f-1 or f])end
end
for f=0,12 do
local i=h+20+f*34
tr(u,i,n+c-16,9,8);u:polyline({i-14,n+c,i-12,n+c-5,i+12,n+c-5,i+14,n+c})
end
end
local function Fp(k)local m=ak:get('style')[k];return a.year()>=m[2]and a.year()<=m[3]end
ar.band=function()local c,e,b=W(),ki(),E.town()local Y=a.st.day
if not e then
bD=bD or{n=1,s=1}return{{'h',d(-7714)},{'s',d(-7715)},{'img',176,dG},
{'t',d(-7716)},
{'b',d(-7717)..G(ak:get('names')[bD.n]),function()bD.n=bD.n%10+1 end},{'b',d(-7718)..a.lower(G(ak:get('style')[bD.s][1])),function()repeat bD.s=bD.s%8+1 until Fp(bD.s)end},{'b',d(-7719),function()
a.st.band={nm=bD.n,st=bD.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Y+20,reh=-1,best=0,f=0}cC({'1ue','1ue'},ak:get('names')[bD.n])bD=nil
end}}end
local bn=e.pop[b.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',yo(e.f)..d(-7721)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-7722)..e.sk..(#e.m>0 and d(-7723)..e.tie or'')},{'bar',d(-7724),e.f},
{'s',(e.roy or 0)>0 and d(-7725)..a.money(e.roy)..d(-1477)or d(-7726)}}F[#F+1]=s.tabs({d(-7727),d(-7728),d(-7729),d(-7730)},b5,function(f)b5,gq=f,nil end)
local function aa(h)F[#F+1]=h end
if b5==1 then
aa({'img',176,dG})aa({'t',d(-7731)..bn//10 ..d(-7732)..(e.last[b.id]and Y-e.last[b.id]<28 and d(-7733)or d(-7734))})
for f=1,5 do
local ee=ak:get('hall')[f]if CM(b,ee)then
local aj=Ej(e,b,f,ee)aa({'b',G(ee[1]),function()tx(e,b,f)end,d(-7735)..wa(e,b,f,ee)..(ee[3]>0 and d(-7736)..a.money(ee[3]*P)or''),aj or nil})end
end
aa({'b',d(-7737),function()Ex(e)end,nil,e.reh==Y and d(-7738)or mf(120,14)or nil})elseif b5==2 then
local hu=J.roadsOf(b.id)
if#hu==0 then aa({'t',d(-7739)})end
for j,l in ipairs(hu)do
if j<=8 then
local z=l[1]==b.id and l[2]or l[1]local pE=not e.last[z]or Y-e.last[z]>=28
aa({'b',w.name(a.st.towns[z]),function()s.go('trip',z)end,d(-7740)..(e.pop[z]or 0)//10 ..(pE and''or d(-7741))})end
end
elseif b5==3 then
if#e.songs==0 then aa({'t',d(-7742)})
else
aa({'img',#e.songs*30,function(u,h,n)local jO=ak:get('songk')for f,m in ipairs(e.songs)do
local bl=n+(f-1)*30
s.text(h,bl+2,bN(m)..', '..G(jO[m.k]),16)for k=1,10 do if k<=m.q then s.fill(h+316+k*13,bl+4,9,12)else u:rect(h+316+k*13,bl+4,9,12)end end
end
end})end
local dP=e.wr and 6-(Y-e.wr)or 0
local aj=dP>0 and d(-7743)..dP..'.'or mf(180,18)if aj then aa({'s',aj})else
local aI={'g'}for f=1,3 do aI[f+1]={d(-7744)..G(ak:get('songk')[f]),function()pf(e,f)end}end
aa(aI)end
aa({'b',ag(d(-7745),a.money(60*P)),function()qp(e,b)end,nil,Ew(e,b)})aa({'s',d(-7746)})
else
local sS=ak:get('inst')local function aI(A,aR,a5)aa({'img',64,function(u,h,n)a.Face.who(u,h,n,0.5,A)s.bold(h+66,n+6,a.People.name(A),20)s.text(h+66,n+32,G(sS[A.i])..' '..A.sk..d(-7747)..(a5 and''or d(-7748)..A.h),16)
end})aa({'b',aR,a5})end
for f,A in ipairs(e.m)do
aa({'img',64,function(u,h,n)a.Face.who(u,h,n,0.5,A)s.bold(h+66,n+6,a.People.name(A),20)s.text(h+66,n+32,G(sS[A.i])..' '..A.sk..d(-7748)..A.h,16)s.btn(h+336,n+8,112,44,d(-7749),function()
s.ask(d(-7750),a.People.name(A)..d(-7751),d(-7749),function()br(e,f);n1(e,-6)end)end)end})end
if#e.m<4 then
local O=mK(e,b)
aa({'s',#O>0 and d(-7752)or d(-7753)})for C,A in ipairs(O)do
aa({'img',64,function(u,h,n)a.Face.who(u,h,n,0.5,A)
s.bold(h+66,n+6,a.People.name(A),20)s.text(h+66,n+32,G(sS[A.i])..d(-7754)..A.sk..d(-7747),16)s.btn(h+336,n+8,112,44,d(-7755),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-7756))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-7757))end)end})end
else aa({'s',d(-7758)})end
end
return F
end
local uw={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local function ba(i)return ak:get(i.k or'draft')end
local function aM(y,i)local m=G(y)if m:find('[{$]')then
local av=i.m
local j=av and a.People.name(av)or i.tr and a.cap(G(zv(i.tr)))..d(-7599)or i.c and a.money(i.c)or''
m=m:gsub('{n}',j):gsub('{([^{}|]*)|([^{}|]*)}',function(h,n)return av and av.f and n or h end)m=m:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*P)end)end
return m
end
local AU={go=function()return sn(true)end,quit=function()hR();cI().mil=nil end,
hide=function()local r=cI().w
if r then r.called=true end
if dw(45+p(6)*8+p(3)*4)then return end
hH('dodge')return G(ak:get('draft').o[2].alt)..' '..sn(true)end,run=function()local r=jm();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end,
fixtake=function(i)local A=cI()bP({W().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for f=1,3 do A.rr[f]=N(0,A.rr[f]-1)end
end,fixno=function()return not dw(33-p(6)*5)end,fixwin=function(i)local A=cI()A.rlast=a.st.day
if dw(38+p(1)*6+p(3)*4)then bP({W().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end,radio=function()local e=ki();return e~=nil and ah(10)<=lr(e)+2 end,letgo=function(i)local e=ki()for f,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then br(e,f);break end end
end,}local function Bn(i,k)
local D=ba(i).o[k]a.Self.deed(D.mark)local l=D.sp and AU[D.sp](i)if type(l)=='string'then return l end
if l==false then
if D.fx2 then an(D.fx2)end
return aM(D.alt,i)end
if D[2]then an(D[2])end
return D[3]and aM(D[3],i)or nil
end
local function ge(k)return{function(i)return aM(ba(i).o[k][1],i)end,function(i)return Bn(i,k)end,can=function(i)
local D=ba(i).o[k]if D[2]and D[2].cash and W().cash<-D[2].cash*P then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-7759)end
end}end
local k3={ge(1),ge(2),ge(3)}local function ec(z,j)am.def(z,{t=function(i)return G(ba(i).t)end,x=function(i)return aM(ba(i).x,i)end,o={table.unpack(k3,1,j)}})end
ec('draft',3);ec('army1',1);ec('army2',2);ec('army3',3)
aK=function(f,i)i=i or{}i.k=f
return am.push('army'..#ak:get(f).o,i)end
local function F_(c,e)local Y=a.st.day
for o,y in pairs(e.pop)do
local j=y>50 and y*985//1000 or y-2
e.pop[o]=j>5 and j or nil
end
local x,K=bW(e),0
for f=#e.recs,1,-1 do
local l=e.recs[f]
K=K+l.q*(20+x*9)*l.w//400*P//100
l.w=l.w-1
if l.w<=0 then table.remove(e.recs,f)end
end
e.roy=K
if K>0 then bP('world',K,'record')end
for C,m in ipairs(e.songs)do m.h=N(0,m.h-1)end
if#e.m>0 then
local i4=999
for C,v in pairs(e.last)do i4=L(i4,Y-v)end
if i4>35 then n1(e,-4)end
for f=#e.m,1,-1 do
if e.m[f].h<=10 then
cC({'1vG','1vG'},a.People.pairs(e.m[f]))br(e,f)end
end
end
if e.n>0 and Y>=e.next and not c.army and not c.jail and am.waiting()==0 then
e.next=Y+21+ah(21)local t=uw[ah(#uw)]local f,pB=t:match('^([%w_]+):?(%a*)$')if f~=e.sc and(#e.m>0 or not pB:find('g'))and(x>=8 or not pB:find('b'))and(a.year()>=1924 or pB~='r')then
e.sc=f
local A=e.m[1]and e.m[ah(#e.m)]aK(f,pB:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local A=cI()local Y=q.day
local a8=J.natOf(E.town())if A.pen then
bP(eV(),A.pen,'pension')if not A.pen1 then A.pen1=true;aK('pension_first')end
end
if E.age()>=65 and not b6('blind')and ah(4000)==1 then
A.cat=true
a.news({'1vH','1vH'},0)js.give('blind')end
local x=A.f
if x then
bP(eV(x.nat),w.wage(q.towns[x.town]or E.town(),rq[x.r]),'army')
if not x.war and c.town~=x.town and J.natOf(E.town())~=x.nat then
hR()a.news({'1vI','1vI'},0)end
end
local r=rH(x and x.nat or a8)if r then
if x then
if not x.war and not x.call and am.waiting()==0 then x.call=true;aK('army_call')end
elseif r.run then
if Y>=r.run then
r.run=nil
if a8~=r.side then
r.gone=true
a.news({'1vJ','1vJ'},0)
else hH('dodge');aK('patrol')end
end
elseif r.gone then
if a8==r.side and ah(3)==1 then r.gone=nil;hH('dodge');aK('patrol')end
elseif not r.called and c.sex~=2 and not c.jail and not c.mayor and E.age()>=18 and E.age()<=40 and am.waiting()==0 and ah(8)==1 then
am.push('draft',{})end
elseif A.w and not jm()then
r,A.w=A.w,nil
local zn=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local fZ,gY=zn>=0 and r.a or r.b,zn>=0 and r.b or r.a
if r.b>0 then
local i,e=eV(gY),eV(fZ)local K=N(0,q.towns[i[1]].gov)//20
if K>0 and i[1]~=e[1]then a.pay(i,e,K,'war')end
cC({'1vK','1vK'},J.NATIONS[(fZ+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and Y-A.rlast<=40 and not c.army and not c.jail and am.waiting()==0 and ah(9)==1 then
local K=L((15+A.rw*4)*P,N(0,E.town().folk//4))if K>0 then aK('ring_fix',{c=K})end
end
local e=q.band
if e then F_(c,e)end
end)a.on('begin',function()a.st.mil,a.st.band=nil,nil;b5,bD,gq=1,nil,nil end)s.dealsMore[#s.dealsMore+1]={{'1t0','1t0'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'1tm','1tm'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1uY','1uY'},'band'}s.spotMore[#s.spotMore+1]=function(e,b,k)if not w.isOpen(b,k)then return end
local e1=' '..(w.at(b,k).tags or'')..' 'local c=W()if e1:find(' heal1 ',1,true)or e1:find(' heal2 ',1,true)then c0.aids(e,b)end
if e1:find(' heal2 ',1,true)then
for C,f in ipairs{'arm','leg'}do if b6(f)==1 then e[#e+1]=Bl(b,f)end end
end
if e1:find(' sport ',1,true)or e1:find(' dance ',1,true)or e1:find(' drink ',1,true)then
e[#e+1]={'b',d(-7765),s.link('ring')}
end
if e1:find(' dance ',1,true)or e1:find(' show ',1,true)or e1:find(' drink ',1,true)or e1:find(' coffee ',1,true)or e1:find(' sport ',1,true)then
local cQ=ki()e[#e+1]={'b',cQ and'«'..G(ak:get('names')[cQ.nm])..'»: '..yo(cQ.f)or d(-7766),function()b5=1;s.go('band')end}
end
if b.cap and e1:find(' office ',1,true)and not c.army then
local r=rH(J.natOf(b))e[#e+1]={'b',r and d(-7767)or d(-7768),function()
a.note(sn(r and true or false))end,r and''or a.money(w.wage(b,rq[cI().mil or 1]))..d(-818)}end
end
a.Army={front=nM,war=rH}end
do
local a=Sim
local d,w,E,s,T=a.L,a.Town,a.Hero,a.U,a.A
local V,N,a6=a.clamp,math.max,a.hash
local bf={}a.Rules=bf
local ev={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local hd={}for f,t in ipairs(ev)do hd[t[1]]=f end
local cO=a.data(1305,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bm(b,z)return b.rul and b.rul[z]end
local function gv(t)local n=a.year();return n>=t[2]and(t[3]==0 or n<=t[3])end
function bf.on(b,z)return bm(b,z)~=nil end
function bf.scales(b,v)if not b.rul then return end
for z in pairs(b.rul)do
local t=ev[hd[z]]
if t then v.care,v.clean,v.safe=v.care+t[4],v.clean+t[5],v.safe+t[6]end
end
end
local z4={trade=7,sick=11,crime=12}function bf.pct(b,bF)local j,mj=100,z4[bF]if bF=='trade'and b.projects then j=j+a.Civic.localBonus(b,'econ')end
if not b.rul then return j end
for z in pairs(b.rul)do local t=ev[hd[z]];if t then j=j+t[mj]end end
return N(10,j)end
local zw=a.Towns.trade
a.Towns.trade=function(b)return bf.pct(b,'trade')*(zw and zw(b)or 100)//100 end
local pa=T.can
function T.can(i,k,h)if i.tag=='drink'and a.st and a.st.hero and bm(E.town(),'dry')then return d(-7829),'other'end
return pa(i,k,h)end
local function rT(b,z,Es)b.rul=b.rul or{}b.rul[z]=a.st.day
w.touch(b)if not Es then
local r=cO:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],b.id,w.pair(b))else a.news(r[5],b.id,w.pair(b))end
end
end
local function ml(b,z)if b.rul then b.rul[z]=nil;if not next(b.rul)then b.rul=nil end end
w.touch(b)end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.rul then
local al,c4=0,0
for z,Y in pairs(b.rul)do
local t=ev[hd[z]]if t then
al=al+t[10]local dH=(q.day-Y)//7
c4=c4+(dH<12 and t[8]or dH<52 and t[8]//2 or 0)end
end
local K=w.pop(b)*(al<0 and-al or al)//100
if K>0 then
if al>0 then a.pay({b.id,'gov'},{b.id,'folk'},math.min(K,N(0,b.gov)),'rules')
else a.pay({b.id,'biz'},{b.id,'gov'},math.min(K,N(0,b.biz)),'rules')end
end
if X and X.c==b.id and c4~=0 then X.acc=(X.acc or 0)+c4 end
end
end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
local n=a.year()local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if not(X and X.c==b.id)and w.pop(b)>=60 then
local wm=n>=1919 and n<=1933 and a6(q.seed,b.nat or 1,9001)%3==0
if wm and not bm(b,'dry')then rT(b,'dry',not b.cap)elseif not wm and bm(b,'dry')then ml(b,'dry')end
local l=a6(q.seed,b.id,n,9002)%100
local t=ev[a6(q.seed,b.id,n,9003)%#ev+1]if l<8 and t[1]~='dry'and gv(t)and not bm(b,t[1])then rT(b,t[1],true)elseif l>=95 and b.rul then
for C,h4 in ipairs(ev)do local z=h4[1];if b.rul[z]and z~='dry'then ml(b,z);break end end
end
end
end
end)local function cW(b)
local F={}for C,t in ipairs(ev)do if bm(b,t[1])then F[#F+1]=a.lower(a.T(cO:get(t[1])[1]))end end
return F
end
s.screens.rules=function()local q,c=a.st,a.st.hero
local X=q.civ and q.civ.of
local b=X and q.towns[X.c]local e={{'h',d(-7830)}}
if not b or c.town~=b.id then e[2]={'t',d(-7831)};return e end
e[#e+1]={'t',d(-7832)}e[#e+1]={'s',a.F(d(-7833),X.appr,a.money(b.gov))}
for C,t in ipairs(ev)do
if gv(t)then
local z,r=t[1],cO:get(t[1])local Y=bm(b,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-7834)..a.T(r[3])}e[#e+1]={'s',d(-7835)..a.T(r[4])}local al=w.pop(b)*t[10]//100
if al~=0 then e[#e+1]={'r',al>0 and d(-7836)or d(-7837),a.money(al<0 and-al or al)..d(-1477)}end
local dP=Y and q.day-Y<28 and d(-7838)
or X.rday==q.day and d(-7839)or nil
e[#e+1]={'b',Y and d(-7840)or d(-7841),function()X.rday=q.day
if Y then
ml(b,z)X.appr=V(X.appr+(t[9]>0 and-t[9]or-t[9]//2),0,100)
a.note(a.F(d(-7842),X.appr))else
rT(b,z)X.appr=V(X.appr+t[9],0,100)a.note(a.F(d(-7843),X.appr))
end
end,Y and d(-7844)or nil,dP}end
end
return e
end
local to=s.screens.office
s.screens.office=function()local e=to()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-7845),s.link('rules')})end
return e
end
local lb=s.screens.city
s.screens.city=function()local e=lb()local b=E.town()local j=cW(b)if j[1]then e[#e+1]={'s',d(-7846)..table.concat(j,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,J,w,E,T,s,S,a6,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local ar,L,N=s.screens,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local bf={}a.Road=bf
local gU,b5=nil,1
E.CAUSE.road={'1wd','1wd'}
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return d(y)end
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))end
local function aM(m)a.note(m);return false end
local function bm()local q=a.st
if gU and gU.st~=q then gU=nil end
local c=q and q.hero
if not c or c.dead then return end
if q.way and(c.jail or c.army)then q.way=nil end
return gU or q.way
end
local function fe(z,ew,bJ)local he=a.Games
if he and he[z]then return he[z](ew,bJ)end
bJ(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
function bf.wheels()local c=a.st.hero
local y=a.Things and a.Things.vehicle and a.Things.vehicle()or c.ride
if type(y)=='table'and(y.town==nil or y.town==c.town)then return y end
end
local ht=bf.wheels
local function uc(y)return y.name and G(y.name)or y.kind=='car'and d(-7848)or y.kind=='cart'and d(-7849)or d(-7850)end
local function j3(a8)local k1=a.Law;return k1 and k1.wanted and k1.wanted(a8)end
local uK=a.data(1317,18,18,nil)local AE={{'1yH','1yH'},{'1yI','1yI'},{'1yJ','1yJ'},{'1yK','1yK'},{'1yL','1yL'}}
local function dJ(r,h)local q,c=a.st,a.st.hero
local m=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local j=L(c.cash,c.cash*h.rob//100+P)if j>0 then a.pay('hero',{c.town,'folk'},j,'road');m=' '..d(-7958)..a.money(j)..'.'end
end
local y=r.m=='ride'and ht()if y and h.k then y.cond=N(0,y.cond+h.k)end
if y and h.fix then q.min=L(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');m=m..' '..d(-7959)end
if c.health<3 then c.health=3 end
return m
end
local function Fs(h)local m={}local function r(y,dj,dq)if y and y~=0 then m[#m+1]=d(dj,dq)..' '..(y>0 and'+'or'')..y end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then m[#m+1]=(h.c>0 and'+'or'')..a.money(h.c*P)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return m[1]and' ('..table.concat(m,', ')..')'or''
end
local function gX(r)return a.st.roads[r.r]end
local function dk(r)return gX(r)[5][r.i]end
local function eC(r)return r.d==1 and#gX(r)[5]or 1 end
local function nW(r)return J.owner(dk(r))==a.st.hero.town end
local function bo(r)return math.abs(eC(r)-r.i)+r.rest end
local function yO(r)local c=a.st.hero
local ad=J.route(c.town,r.to,'foot')local l=ad and ad.legs[1]if not l then return false end
for f,p in ipairs(a.st.roads)do if p==l then r.r=f end end
r.d=l[1]==c.town and 1 or-1
r.i=r.d==1 and 1 or#l[5]local bQ=0
for C,p in ipairs(ad.legs)do bQ=bQ+p[3]end
r.rest=(bQ-l[3])//J.KM
return true
end
local vl={per=0,add=0,fare=0,tire=0}local function rG(au,z)local c=a.st.hero
vl.id=z
for C,l in ipairs(J.roadsOf(c.town))do
if l[1]==au or l[2]==au then T.by.go.run(c,E.town(),nil,{to=au,mode=vl});return end
end
c.town=au;c.seen[au]=true
end
local function pZ()S.center,S.sel,S.big=E.town().cells[1],nil,false
S.pin=S.center
end
local vj={{'1yO','1yO'},{'1qj','1qj'},{'1yP','1yP'},{'1qd','1qd'},{'1yQ','1yQ'}}local u5,ut,Ah={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local function iH(r,k)local l=a6(a.st.seed,a.st.day,r.r,(k or r.i)//3)%10
if l<6 then return 1 end
if a.winter()then return l<8 and 4 or l==8 and 5 or 3 end
return l<9 and 2 or 3
end
local function Bk(r)local k,t=r.i+r.d,eC(r)local f,j=iH(r,k),0
while(t-k)*r.d>=0 and iH(r,k)==f do j=j+1;k=k+r.d end
return G(vj[f])..d(-7963)..N(1,j)..((t-k)*r.d>=0 and d(-7964)..G(vj[iH(r,k)])or d(-7965))end
local function jg(r,f)local dv=gX(r)[5][r.i+r.d]local d6=iH(r,r.i+r.d)local o=J.raw(dv)
local w0=o=='h'or o=='H'or o=='m'local y=r.m=='ride'and ht()if not y then
local aF=(w0 and 100 or o=='f'and 85 or 75)*u5[d6]//100
local t=E.tire(d6==4 and 3 or 2,true)if f==2 then return aF*7//10,N(1,t*3//2),3+(w0 and 4 or 0)+ut[d6],0 end
return aF,t,d6==5 and 3 or 0,0
end
local jI=y.kind=='car'local aF=(y.mins or jI and 12 or 30)*(f==2 and 75 or f==3 and 130 or 100)//100*u5[d6]//100
local e_=2+ut[d6]//2
e_=(f==2 and e_*(80+Ah[d6])//100 or f==3 and e_*4//10 or e_)+(y.cond<4 and 4 or 0)return aF,f==2 and 2 or 1,e_,jI and(f==2 and 2 or 1)or 0
end
local function hj(r,aN)local q,c=a.st,a.st.hero
q.way=nil
local B=r.job
if B and c.town==B[5]then
local cH=r.road-B[2]local j=cH<=0 and B[1]or cH<=60 and B[1]//2 or 0
j=V(j,0,N(0,q.towns[B[4]].folk))if j>0 then a.pay({B[4],'folk'},'hero',j,'parcel')end
aN=(aN and aN..' 'or'')..(j==0 and d(-7966)or cH>0 and d(-7967)..a.money(j)..'.'or d(-7968)..a.money(j)..'.')
end
pZ()a.save()s.home('place')if aN then a.note(aN)end
end
local function jk(a8,aL)local q,c=a.st,a.st.hero
q.way,gU=nil,nil
if c.town~=aL then rG(aL,'law')end
pZ()s.home('place')a.note(d(-7969))
local k1=a.Law
local x=k1 and(k1.border or k1.arrest)if x then x(a8,aL)else
local ed=L(c.cash,50*P)if ed>0 then a.pay('hero',{aL,'gov'},ed,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'1yY','1yY'},0,J.natName(a8),a.money(ed))
end
a.save()end
function bf.start(A,au)local q,c=a.st,a.st.hero
if bm()or au==c.town then return false end
local y
if A=='ride'then
y=ht()if not y or y.cond<=0 then return aM(d(-7971))end
if y.kind=='boat'then return aM(d(-7972))end
local aj=a.Things and a.Things.unable and a.Things.unable()if aj then return aM(aj)end
end
local r={m=A,to=au,q=0,sp=1,road=0}if not yO(r)then return aM(d(-7973))end
q.way=r
local j=bo(r)if j>=4 then r.ask={j*10+a.rnd(2)*P,j*(y and(y.mins or y.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),c.town,au}end
s.home('way')return true
end
local function zy(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-7974))end
function bf.stop()local r=a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and ht()
if nW(r)then hj(r)elseif r.m=='ride'and not(y and y.cond>0 and(y.kind~='car'or(y.fuel or 0)>0))then r.m='foot';a.note(d(-7975))else zy(r)end
end
function bf.go(f)local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local y
if r.m=='ride'then
y=ht()if not y or y.cond<=0 then return aM(d(-7976))end
if y.kind=='car'and(y.fuel or 0)<=0 then return aM(d(-7977))end
end
local dv=gX(r)[5][r.i+r.d]local eX,b4=J.nat(dk(r)),J.nat(dv)if eX~=b4 and eX>0 and b4>0 and r.pass~=dv then r.ev='b';return true end
local aF,t,e_,wI=jg(r,f)if q.min+aF>a.DAY then return aM(d(-7978))end
if c.energy-t<5 then return aM(d(-7979))end
r.sp,r.ask=f,nil
r.road=r.road+aF;q.min=q.min+aF
c.energy=c.energy-t
E.fx({food=-(aF//40)})r.i=r.i+r.d
if y and wI>0 then y.fuel=N(0,(y.fuel or 0)-wI)end
local dD
if e_>0 and a.rnd(100)<=e_ then
if y then
fe('drive',{v=y,pace=f},function(bs)if bs>=50 then return end
y.cond=N(0,y.cond-2)a.note(y.cond==0 and d(-7976)
or y.kind=='car'and d(-7980)or d(-7981))end)else E.fx({health=-3},'road');if c.health<3 then c.health=3 end;dD=d(-7982)end
end
if r.i==eC(r)then
local l=gX(r)local aL=r.d==1 and l[2]or l[1]if aL~=c.town then rG(aL,y and y.kind or'foot')end
if y and y.town then y.town=c.town end
if c.town==r.to or not yO(r)then hj(r,dD);return true end
dD=(dD and dD..' 'or'')..d(-7983)..w.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local j=y and 10+a.rnd(8)or a.rnd(10)if j==r.last then j=y and 11+(j-10)%8 or j%10+1 end
r.ev,r.last,r.q=j,j,0
end
end
if dD then a.note(dD)end
return true
end
local function yW(r)local o=J.raw(gX(r)[5][r.i+r.d])
local j=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return j,j>=65 and d(-7984)or j>=42 and d(-7985)
or d(-7986)end
local function Bz(r,f)local q,c=a.st,a.st.hero
local l=gX(r)local dv=l[5][r.i+r.d]local a8,bB=J.nat(dv),r.d==1 and l[2]or l[1]
if f==3 then return zy(r)end
r.ev=nil
if f==1 then
q.min=L(a.DAY-1,q.min+15)if j3(a8)then return jk(a8,bB)end
r.pass=dv
return a.note(a.F(d(-7987),J.natName(a8)))
end
q.min=L(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=yW(r)then
r.pass=dv
return a.note(d(-7988))
end
if j3(a8)then return jk(a8,bB)end
local ed=L(c.cash,5*P)if ed>0 then a.pay('hero',{bB,'gov'},ed,'fine')end
r.pass=dv
a.note(a.F(d(-7989),a.money(ed)))
end
function bf.answer(f)local r,c=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return Bz(r,f)end
local D=uK:get(r.ev)[f+1]local h=D[2]if(h.c or 0)<0 and c.cash<-h.c*P then return aM(d(-7990))end
if(h.r or 0)<0 and c.stock<1 then return aM(d(-7991))end
local dM=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not dM then h=D[5]end
r.ev=nil
a.note(G(dM and D[3]or D[6])..dJ(r,h)..Fs(h))
end
function bf.rest()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aM(d(-7992))end
if c.energy>=96 and c.food>60 then return aM(d(-7993))end
local rI=c.food<70 and c.stock>0
if rI then c.stock=c.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=rI and 40 or 0,mood=1})a.note(rI and d(-7994)or d(-7995))
end
function bf.night()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and ht()local m
if nW(r)and T.run(T.by.sleep_inn)then m=d(-7996)elseif y and y.kind=='car'then E.night('friend');m=d(-7997)
elseif c.things and c.things[7]then E.night('friend');m=d(-7998)else E.night('street');m=d(-7999)end
if c.dead then a.forget();s.home('dead');return end
r.q=L(r.q+2,6)if c.ill and c.ill.sev>=2 then m=d(-8000)end
a.save()a.note(m)end
function bf.service()
local c,y,b=a.st.hero,ht(),E.town()if not y then return end
local r=a.st.way
local aL=not r or nW(r)local zf=y.tank or 20
if y.kind=='car'and(y.fuel or 0)<zf then
if not aL then return aM(d(-8001))end
if c.cash<5*P then return aM(cl(d(-8002)))end
a.pay('hero',{b.id,'biz'},5*P,'fuel');y.fuel=zf
elseif y.cond>=9 then return aM(d(-8003))elseif c.things and(c.things[9]or 0)>0 then c.things[9]=c.things[9]>1 and c.things[9]-1 or nil;y.cond=L(10,y.cond+4)
elseif not aL then return aM(d(-8004))else
local j=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P
if c.cash<j then return aM(d(-8005)..a.money(j))end
a.pay('hero',{b.id,'biz'},j,'repair');y.cond=L(10,y.cond+4)end
a.note(d(-8006))end
function bf.onward()local r=a.st.way
if not r then return end
for C=1,40 do
if not bf.go(r.sp)or a.st.way~=r or r.ev or a.said or nW(r)or iH(r,r.i+r.d)~=iH(r)then break end
end
end
local oS={}a.on('begin',function()oS={}end);a.on('load',function()oS={}end)local function cX(hZ)local q=a.st
local aZ=q.hero.town
local o=oS[hZ and 2 or 1]if o and o.from==aZ and o.st==q then return o end
o={from=aZ,st=q,km={[aZ]=0},prev={}}
local bQ,bJ=o.km,{}while true do
local ac
for z=1,#q.towns do if bQ[z]and not bJ[z]and(not ac or bQ[z]<bQ[ac])then ac=z end end
if not ac then break end
bJ[ac]=true
for C,l in ipairs(J.roadsOf(ac))do
if not hZ or l[4]==1 then
local b4=l[1]==ac and l[2]or l[1]local v=bQ[ac]+l[3]
if not bQ[b4]or v<bQ[b4]then bQ[b4]=v;o.prev[b4]=l end
end
end
end
oS[hZ and 2 or 1]=o
return o
end
local function xl(o,au)local F,ac={},au
while ac~=o.from do local l=o.prev[ac];table.insert(F,1,l);ac=l[1]==ac and l[2]or l[1]end
return F
end
local l7={{'bus','depot',{'1z7','1z7'},'bus',{'1z8','1z8'}},
{'train','station',{'1z9','1z9'},'train',{'1zA','1zA'}},{'ship','port',{'1zB','1zB'},'sea',{'1zC','1zC'}},{'air',nil,{'1zD','1zD'},'plane',{'1zE','1zE'}}}
local function qN(f,au)local q=a.st
local i,e=E.town(),q.towns[au]local bQ,aF,c7,g6
if f==1 then
if a.year()<1928 or not(w.has(i,'bus')and w.has(e,'bus'))then return end
bQ=cX().km[au]if not bQ then return end
aF,c7,g6=bQ*2+20,bQ*3,6
elseif f==2 then
bQ=cX(true).km[au]if not bQ then return end
if not(w.has(i,'train')and w.has(e,'train'))then return 0,0,-1 end
aF,c7,g6=bQ+30,bQ*4,8
elseif f==3 then
if w.count(i,'port')==0 or w.count(e,'port')==0 then return end
bQ=J.dist(i.cells[1],e.cells[1])*J.KM
aF,c7,g6=bQ*3+40,bQ*2,6
else
bQ=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or bQ<40 or w.pop(i)<1500 or w.pop(e)<1500 then return end
aF,c7,g6=bQ//4+45,N(18*P,bQ*8),5
end
local j=a6(q.seed,q.day,i.id*32+au,f)%g6
local c1=f==2 and a.Trade.pass(i.id,au)
return c1 and 0 or a.Living.fare(a.px(N(3*P,c7))),aF,f==2 and j+1 or j
end
bf.ticket=qN
local function EY(b,M)local dy=M and a.K.by[M]for k=1,#b.plots do
local g=b.plots[k]if dy and w.kindOf(g)==dy and w.isOpen(b,k)then
local D=w.ownerOf(g)
return D==2 and'hero'or{b.id,D==1 and'gov'or'biz'}end
end
return{b.id,'gov'}end
local function t7(au,aF,gK,z,lA,fQ)local q,c=a.st,a.st.hero
local aZ,n_=c.town,q.min
local a8,dV,j=J.natOf(E.town()),nil,1
if fQ then
for C,l in ipairs(fQ)do
local b4=l[1]==c.town and l[2]or l[1]local p4=J.natOf(q.towns[b4])rG(b4,z)j=j+#l[5]-1
if p4~=a8 and j3(p4)then dV=p4;break end
a8=p4
end
else
c.town=au;c.seen[au]=true
j=J.dist(q.towns[aZ].cells[1],q.towns[au].cells[1])+1
if J.natOf(q.towns[au])~=a8 and j3(J.natOf(q.towns[au]))then dV=J.natOf(q.towns[au])end
end
c.energy=N(0,c.energy-gK)E.fx({food=-(aF//40)})if n_+aF>a.DAY then
E.night('inn')if c.dead then a.forget();s.home('dead');return end
q.min=V(n_+aF-a.DAY,0,a.DAY-60)else q.min=n_+aF end
if dV then return jk(dV,c.town)end
pZ()
if j>=3 then gU={st=q,m=lA,legs=fQ,from=aZ,to=c.town,n=j,at=1,step=(j+13)//14,t0=n_,t1=n_+aF,nat=J.natOf(q.towns[aZ])}end
a.save()s.home('place')if c.prom then a.Secret.arrival()end
a.note(a.F(d(-674),w.name(E.town()),a.span(aF)))
end
function bf.travel(au,aF,gK,lA)if bm()or not cX().km[au]or au==a.st.hero.town then return false end
t7(au,aF,gK or 0,lA or'bus',lA or'bus',xl(cX(),au))return true
end
function bf.buy(f,au)local q,c=a.st,a.st.hero
if bm()then return end
local c7,aF,g6=qN(f,au)
if not c7 or g6<=0 then return aM(d(-8015))end
local jc=q.min+aF>a.DAY
if jc and(f==4 or aF>a.DAY)then return aM(d(-672))end
if jc then c7=c7+4*P end
if c.cash<c7 then return aM(d(-8016))end
local gK=E.tire(V(aF//60,2,16))if c.energy<gK then return aM(d(-673))end
if f==4 and a.rnd(100)<=10 then
q.min=L(a.DAY-1,q.min+60)return aM(d(-8017))end
local bg=EY(E.town(),l7[f][2])if bg~='hero'then a.pay('hero',bg,c7,'fare')end
t7(au,aF,gK,l7[f][1],l7[f][4],f<=2 and xl(cX(f==2),au)or nil)end
local function gz(au)local q,b=a.st,E.town()local hu=J.roadsOf(b.id)if#hu==0 then return false,d(-8018)end
if q.min>=900 then return false,d(-8019)end
local n=a.year()local em=V((n<1925 and 18 or n<1950 and 34 or n<1990 and 52 or 36)+L(3,#hu)*10+E.q(5)*6,5,85)local l=a6(q.seed,q.day*16+q.min//60,b.id,911)
if l%100>=em then return false,d(-8020),nil,em end
local ad=au and au~=b.id and J.route(b.id,au,'foot')local by=ad and ad.legs[1]or hu[l//100%#hu+1]
local pm=by[1]==b.id and by[2]or by[1]return true,d(-8021)..w.name(q.towns[pm]),by,em
end
function bf.lift(au)local q,c=a.st,a.st.hero
if bm()then return end
local ae,C,by=gz(au)if not ae then return end
local aF=by[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aF>a.DAY then return aM(d(-672))end
t7(by[1]==c.town and by[2]or by[1],aF,E.tire(N(1,by[3]//10)),'cart','lorry',{by})
end
local function Cv(x,f)local q=a.st
if x.legs then
local ac,j=x.from,f-1
for C,l in ipairs(x.legs)do
local g=l[5]local wJ=l[1]==ac
if j<=#g-1 then return wJ and g[1+j]or g[#g-j]end
j=j-(#g-1);ac=wJ and l[2]or l[1]end
return q.towns[x.to].cells[1]end
local bV,aT=J.xy(q.towns[x.from].cells[1])
local cv,cw=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((bV*(v-f+1)+cv*(f-1)+v//2)//v,(aT*(v-f+1)+cw*(f-1)+v//2)//v)end
local function dR()gU=nil
pZ()s.home('place')end
function bf.tick()local x=gU
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dR()end
end
local function ib(x)if x.wait or x.hand then return end
local ae,l,t=pcall(function()return ctx:after(450,function()x.wait=nil
local ax=s.stack[#s.stack]if gU~=x or not ax or ax[1]~='way'then return end
bf.tick();s.redraw()end)end)
if ae and l~=false and not t then x.wait=true else x.hand=true end
end
local function Ec(u,f)local aI=0
for n=100,410,f==3 and 22 or 40 do
aI=aI+1
for h=14+aI*23%46,466,(f==3 or f==4)and 116 or 58 do
if f==2 then u:line(h,n,h-6,n+13)elseif f==3 then u:line(h,n,L(474,h+70),n)
elseif f==4 then u:line(h-4,n,h+4,n);u:line(h,n-4,h,n+4)else u:polyline({h-5,n+3,h,n-4,h+5,n+3,h-5,n+3})end
end
end
end
local function cS(F,m,fU)for C,O in ipairs(s.wrap(m,16,448))do if#F<fU then F[#F+1]=O end end
end
local AQ={{'1zM','1zM'},{'1zN','1zN'},{'1zO','1zO'},{'1zP','1zP'},
{'1zQ','1zQ'},{'1zR','1zR'},{'1zS','1zS'},
{'1zT','1zT'},{'1zU','1zU'},{'1zV','1zV'}}
local function jf(u)local q,c,r,x=a.st,a.st.hero,a.st.way,gU
local o=x and Cv(x,L(x.at,x.n))or dk(r)S.big,S.center,S.pin=false,o,o
S.draw(u)local y=not x and r.m=='ride'and ht()local lA=x and x.m or y and(y.kind=='car'and'call'or'lorry')if lA then
for C,p in ipairs(S.cells or{})do
if p[3]==o then
local h,n,ax=V(p[1],34,446),p[2],J.owner(o)and 46 or 22
s.paper(h-30,n-ax,60,ax+16);u:rect(h-30,n-ax,60,ax+16);u:rect(h-29,n-ax+1,58,ax+14)S.pic(u,lA,h,n-2)end
end
end
if r and not x and iH(r)>1 then Ec(u,iH(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)if x then
local br=(L(x.at,x.n)-1)*100//(x.n-1)local CY=(x.t0+(x.t1-x.t0)*br//100)//60%16+6
s.bold(16,436,w.name(q.towns[x.from])..' - '..w.name(q.towns[x.to]),20)s.text(16,462,d(-8032)..string.format('%02d:00',CY),16)
u:rect(16,486,448,16)if br>0 then s.fill(19,489,442*br//100,10)end
local f=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
local m=G(AQ[f+br*(f==1 and 4 or 3)//101])local a8=J.nat(o)if a8>0 and a8~=x.nat then m=a.F(d(-8033),J.natName(a8))end
local F={}cS(F,m,3)for j=1,#F do s.text(16,512+(j-1)*22,F[j],16)end
if x.hand then s.btn(8,600,464,44,d(-8034),bf.tick)else ib(x)end
s.btn(8,652,464,44,d(-8035),dR)return
end
local jI=y and y.kind=='car'
local j=bo(r)s.bold(16,434,(y and uc(y)..': 'or d(-8036))..w.name(q.towns[r.to]),17)local m=d(-8037)..j..' · '..j*J.KM..d(-8038)s.text(464-s.width(m,15),436,m,15)s.text(16,455,y and(jI and d(-8039)..' '..(y.fuel or 0)..'/'..(y.tank or 20)..' · 'or'')..d(-6029)..' '..y.cond..'/10'
or d(-8040)..c.stock..' · '..(c.things and c.things[7]and d(-8041)or d(-8042)),15)u:line(14,474,466,474)local F={}if r.ev then
local t=r.ev~='b'and uK:get(r.ev)local gd={}if t then
m=G(t[1])
for f=1,2 do gd[f]={cl(G(t[f+1][1])),f}end
else
local a8=J.nat(gX(r)[5][r.i+r.d])local C,lS=yW(r)m=a.F(d(-8043),J.natName(a8))
..(j3(a8)and' '..d(-8044)or'')..(y and''or' '..lS)gd[1]={d(-8045),1}if not y then gd[2]={d(-8046),2}end
gd[#gd+1]={d(-8047),3}end
cS(F,m,#gd==2 and 6 or 4)for f=1,#F do s.text(16,479+(f-1)*20,F[f],16)end
for f,D in ipairs(gd)do s.btn(8,700-(#gd-f+1)*48,464,42,D[1],function()bf.answer(D[2])end)end
return
end
if a.said then cS(F,a.said,4)end
local dv=gX(r)[5][r.i+r.d]if#F<3 then
cS(F,d(-8048)..Bk(r)..'.',4)local i={}local km=J.raw(dv)if km=='m'then i[#i+1]=d(-8049)elseif km=='h'or km=='H'then i[#i+1]=d(-8050)end
if km=='f'or km=='H'then i[#i+1]=d(-8051)end
if J.river(o,dv)then i[#i+1]=d(-8052)end
i[#i+1]=d(-8053)if J.nat(dv)~=J.nat(o)and r.pass~=dv then i[#i+1]=d(-8054)end
if q.min>=840 then i[#i+1]=d(-8055)end
if J.owner(dv)then i[#i+1]=w.name(q.towns[J.owner(dv)])end
cS(F,d(-8056)..table.concat(i,', ')..'.',4)end
local B=r.job
if B then
local A=B[2]-r.road
cS(F,A>=0 and d(-8057)..a.span(A)..d(-8058)or d(-8059)..-A,4)
elseif r.ask then cS(F,d(-8060)..G(AE[r.ask[3]])..'.',4)end
for f=1,#F do s.text(16,477+(f-1)*18,F[f],16)end
local fr=y and{3,1,2}or{1,2}local bh=y and 152 or 230
for p,f in ipairs(fr)do
local h=8+(p-1)*(bh+4)local aF,t,e_=jg(r,f)
s.round(h,552,bh,54);s.foot(h,552,bh,54)s.mid(h,bh,554,f==2 and d(-8061)or f==3 and d(-8062)or y and d(-8063)or d(-8064),17,true)s.mid(h,bh,573,a.span(aF)..d(-8065)..t,15)s.mid(h,bh,589,e_==0 and d(-8066)or e_<=4 and d(-8067)or e_<=10 and d(-8068)or d(-8069),15)
s.hit(h,552,bh,54,function()bf.go(f)end)end
local aC={{d(-8070),bf.rest},{d(-8071),bf.night}}if y then aC[3]={jI and(y.fuel or 0)<(y.tank or 20)and d(-8072)or d(-1523),bf.service}end
aC[#aC+1]={y and d(-8073)or d(-8074),bf.onward}
local dQ=(468-#aC*4)//#aC
for f,e in ipairs(aC)do s.btn(8+(f-1)*(dQ+4),614,dQ,38,e[1],e[2])end
local il=r.m=='ride'and not(y and y.cond>0 and(not jI or(y.fuel or 0)>0))local DI=r.ask and 206 or 416
s.btn(8,658,DI,40,nW(r)and d(-8075)..w.name(E.town())or il and d(-8076)or d(-8047),bf.stop)
if r.ask then s.btn(218,658,206,40,d(-8077)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
ar.way=function()if bm()then return{{'img',0,jf}}end
return{{'h',d(-7728)},{'b',d(-1055),function()s.home('place')end}}
end
ar.roadrules=function()return{{'h',d(-7728)},{'t',d(-8078)},{'t',d(-8079)},
{'t',d(-8080)},{'t',d(-8081)}}
end
ar.trip=function(au)local q,c,b=a.st,a.st.hero,E.town()local hk=q.towns[au]local e={{'h',a.F(d(-8082),w.name(hk))}}if bm()then e[2]={'t',d(-8083)};return e end
if au==b.id then e[2]={'t',d(-8084)};return e end
local ad=J.route(b.id,au,'foot')local qS,bQ,ac={},0,b.id
for C,l in ipairs(ad and ad.legs or{})do
ac=l[1]==ac and l[2]or l[1]bQ=bQ+l[3]if ac~=au then qS[#qS+1]=w.name(q.towns[ac])end
end
local a8=J.natOf(hk)e[#e+1]={'t',a.F(d(-8085),a.cap(w.class(hk)),w.pop(hk),J.natName(a8),bQ)
..(#qS>0 and' '..a.F(d(-8086),table.concat(qS,', '))or'')..(a8~=J.natOf(b)and' '..d(-8087)..(j3(a8)and' '..d(-8088)or'')or'')}
e[#e+1]={'b',d(-8089),function()bf.start('foot',au)end,a.span(bQ*15),not ad and d(-670)or nil}local y=ht()if y then e[#e+1]={'b',d(-8090)..uc(y),function()bf.start('ride',au)end,nil,not ad and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8091),d(-8092),d(-8093)},b5,function(f)b5=f end)if b5==1 then
local db
for f=1,4 do
local c7,aF,g6=qN(f,au)if c7 then
db=true
if g6<0 then e[#e+1]={'b',d(-8094),nil,nil,d(-8095)}
else
local jc=q.min+aF>a.DAY
e[#e+1]={'b',G(l7[f][3])..' · '..(jc and d(-8096)or G(l7[f][5])),function()bf.buy(f,au)end,a.money(c7+(jc and 4*P or 0)),g6==0 and d(-8097)or nil}e[#e+1]={'s',d(-8098)..a.span(aF)..(jc and d(-8099)or'')..(g6>0 and' · '..d(-8100)..g6 or'')}
end
end
end
if not db then e[#e+1]={'t',d(-8101)}end
e[#e+1]={'s',d(-8102)}
e[#e+1]={'b',d(-8103),s.link('tickets')}elseif b5==2 then
if y then
local jI=y.kind=='car'e[#e+1]={'t',uc(y)..': '..d(-4047)..y.cond..'/10'..(jI and d(-8104)..(y.fuel or 0)..'/'..(y.tank or 20)or'')}
if jI and(y.fuel or 0)<(y.tank or 20)then e[#e+1]={'b',cl(d(-8105)),bf.service}elseif y.cond<9 then e[#e+1]={'b',d(-4049)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P),bf.service}end
else e[#e+1]={'t',d(-4055)}end
if ar.cars then e[#e+1]={'b',d(-8106),s.link('cars')}end
else
local ae,dD,by,em=gz(au)e[#e+1]={'t',dD}if em then e[#e+1]={'s',em>=55 and d(-8107)or em>=35 and d(-8108)or d(-8109)}end
if ae then e[#e+1]={'b',d(-8110)..w.name(q.towns[by[1]==b.id and by[2]or by[1]]),function()bf.lift(au)end,a.span(by[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8111),function()
if q.min+60>=a.DAY then return aM(d(-8019))end
q.min=q.min+60;c.energy=N(0,c.energy-3)end}end
return e
end
ar.tickets=function()local q,b=a.st,E.town()
local e={{'h',d(-8112)}}local bZ={}for z=1,#q.towns do
if z~=b.id then
local aq,nt,md
for f=1,4 do
local c7,aF,g6=qN(f,z)if c7 and g6>=0 and(not aq or c7<aq)then aq,nt,md=c7,f,aF end
end
if aq then bZ[#bZ+1]={z,aq,nt,md}end
end
end
table.sort(bZ,function(h,n)if h[2]~=n[2]then return h[2]<n[2]end return h[1]<n[1]end)if#bZ==0 then e[2]={'t',d(-8113)}end
for C,l in ipairs(bZ)do
local p=q.towns[l[1]]e[#e+1]={'b',w.name(p),function()b5=1
s.back()local ax=s.stack[#s.stack]if ax[1]=='trip'then ax[2]=l[1]else s.go('trip',l[1])end
end,d(-830)..a.money(l[2])}e[#e+1]={'s',G(l7[l[3]][3])..' · ~'..a.span(l[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
local ab=s.home
function s.home(ai,ct)if bm()and not s.bare[ai or'town']then ai,ct='way',nil end
return ab(ai,ct)end
local cA=a.Day.live
function a.Day.live(j,jj)if gU then if gU.st==a.st then return dR()end gU=nil end
if bm()then return bf.night()end
return cA(j,jj)end
a.on('begin',function()gU=nil;if a.st then a.st.way=nil end end)end
do
local a=Sim
local d,s,w,E,af,_,am,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local ar,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local no={}a.Ties=no
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y end
local function ah(j)return a.rnd(j)end
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1335,48,48,nil)local function kS()
local q=a.st
local b=q.ties
if not b then b={d0=q.hero.day0,en=q.day+90+ah(160),fn=q.day+20+ah(70)};q.ties=b end
return b
end
local function gk(f)for C,g in ipairs(W().pp)do if g.lt==f then return g end end end
local function f4(h)return h and not h.st and h end
local function oY(h)return a.year()-h.by end
local function bN(h)return ak:get(1)[h.p or h.k][h.r]end
local function cC(bz,g,h)local i,e=_.pairs(g);a.Press.note('life',bz,0,i,e,h)end
local function bc(h,bz)local ho=h.hist;ho[#ho+1]={a.year(),bz[1],bz[2]};if#ho>6 then table.remove(ho,1)end end
local function qH(b,dy)local l,j,bD=ah(100000),0,0
for k=1,#b.plots do
if w.isOpen(b,k)then
local f,g=w.at(b,k)if dy=='home'and f.cap>0 and w.numOf(g)>0 or dy=='work'and f.jobs>0 or dy:find(' '..f.id..' ',1,true)then
j=j+1
if a.hash(l,j)%j==0 then bD=k end
end
end
end
return bD
end
local function R(g,jH)local r=qH(a.st.towns[g.town],ak:get(48)[jH]or'work');if r>0 then g.work=r end end
local function ef(i,h0,Dm,jH)local b=E.town()local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=b.id,rel=h0,met=Y(),last=Y(),lent=0,home=qH(b,'home'),work=qH(b,'work'),lt=Dm}
R(g,jH)return _.add(g,true)end
local function ml(g)local lB=W().pp;for k=#lB,1,-1 do if lB[k]==g then table.remove(lB,k)end end end
local function ex()local b=E.town()for k=1,#b.plots do
local g=b.plots[k]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then return k,af.list[g&63]end
end
end
local function xU()local c=W();return c.home and c.home.own and c.home.town==c.town and c.home.plot end
local dA=E.boss
local function mc(dw,dN)return N(dN,L(W().cash//P*dw//100,50000))*P end
local function nw(j,dr)if not a.ru then return j,j end
local m=j:match('^(.*)а$')if m then return m..(('гкхжшчщ'):find(m:sub(-2),1,true)and'и'or'ы'),m..'у'end
m=j:match('^(.*)я$')if m then return m..'и',m..'ю'end
if j=='Пётр'then return'Петра','Петра'end
if dr then return j,j end
m=j:match('^(.*)й$')or j:match('^(.*)ь$')
if m then return m..'я',m..'я'end
return j..'а',j..'а'end
local function aM(y,i,m,f)local gJ=G(y)if gJ:find('{',1,true)then
local ai=_.name(i)local u,bg=nw(ai:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or G(A)or''gJ=gJ:gsub('{(%a)}',{n=ai,g=u,v=bg,m=A,s=a.money(m or 0),k=tostring(f or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return a.Story.sums((gJ:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')))end
local function aX(p,t)local j=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if t then j=j-((p[6]or 0)>0 and t.h//p[6]or 0)+((p[7]or 0)>0 and t.d//p[7]or 0)-(p[8]or 0)*t.r end
return V(j,5,92)end
local function cP(ai,i)local c=W()return ai=='world'and'world'or ai=='boss'and dA()or{ai=='pal'and i.c or c.town,ai=='pal'and'folk'or ai=='boss'and'biz'or ai}end
local function bP(bg,j)if bg~='world'and a.st.towns[bg[1]][bg[2]]<j then if bg[2]=='folk'then bg='world'else j=N(0,a.st.towns[bg[1]][bg[2]])end end
if j>0 then a.pay(bg,'hero',j,'tie')end
return j
end
local function qJ(D,i)if D.n then return D.n*P end
if D.b then return mc(D.b[1],D.b[2])end
if D.wk then local C,aA=dA();return(aA or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
local function dn(j)return a.F(d(-256),a.money(j))end
local function bv(j)a.Self.fame(W().town,j)end
local function wV(t,j)t.h=V(t.h+j,0,100);return j<0 and d(-8560)or d(-8561)end
local function ci(g,j)g.rel=V(g.rel+(j>0 and g.rel>60 and N(1,j*(105-g.rel)//45)or j),0,100)
if j>0 then g.last=Y()end
return j>=8 and d(-8562)or j<=-8 and d(-8563)or nil
end
local o2,x3,ps,pt
local function dJ(D,i,nK)local c,b,q=W(),kS(),a.st
local t,x,A,o,r=f4(b.e),b.f,q.mon,q.civ,D.w
local m=qJ(D,i)if D.pay and c.cash<m then a.note(dn(m));return false end
local h=(not D.q or ah(100)<=aX(D.q,t))and(not D.ch or ah(100)<=D.ch)and(not D.dn or t and t.d>=D.dn)and(not r or r=='dirty'and(c.traits and c.traits.record and ah(3)==1 or q.law and q.law.cs[1])
or r=='sound'and ex()and w.condOf(E.town().plots[ex()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and c.cash>=m)and D or D.no or{}if h~=D then m=qJ(h,i)end
local F,f,g,B={},nil,i.lt and gk(i.lt),c.job
local function aa(y)if y then F[#F+1]=y end end
if h.act then
local l,aN=no.act(h.act,h,i,m,t,x,g)if l==false then a.note(aN);return false end
if math.type(l)=='integer'then m=l else aa(l)end
end
if h.pay then a.pay('hero',cP(h.pay,i),m,'tie')end
if h.lose then m=L(m,c.cash);if m>0 then a.pay('hero',cP(h.lose,i),m,'tie')end end
if h.get then m=bP(cP(h.get,i),m)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and B then local C,aA=dA();B.plus=(B.plus or 0)-aA*h.cut//100 end
if h.deal and ex()then b.deal={c.town,h.deal[1],Y()+h.deal[2]*7}end
local k=h.burn and(ex()or xU())if k then local lM=E.town();lM.plots[k]=w.setCond(lM.plots[k],N(1,w.condOf(lM.plots[k])-3));w.touch(lM)end
k=h.case
if k then a.Law.open(c.town,k[1],k[2]*P,k[3],k[4])end
k=h.hurt
if k then a.Body.hurt(k[1]=='any'and({'ribs','arm','head'})[ah(3)]or k[1],k[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=V(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=L(100,(o.susp or 0)+h.susp)end
k=h.kid and q.fam and q.fam.kids[i.k or 1]if k then k.bond=V((k.bond or 50)+h.kid,0,100)end
for C,p in ipairs(h.mate and c.pp or{})do if p.mate then p.love=V((p.love or 50)+h.mate,0,100)end end
if h.jail and c.jail then c.jail.left=N(2,c.jail.left*(100-h.jail)//100)end
if t and h.dirt then f=h.dirt+(h.dr and ah(h.dr)or 0);t.d=V(t.d+f,0,100)end
if t and h.rank then t.r=V(t.r+h.rank,1,4)end
if h.up and x and x.r<4 then x.r=x.r+1;i.m=bN(x);bc(x,i.m)end
if h.later then b.fn=Y()+h.later+ah(200)end
if h.wait then b.en=Y()+h.wait+ah(150)end
local y=h.xs and h.xs[ah(#h.xs)]or h.x
if y then table.insert(F,1,aM(y,i,m,f))end
aa(h.make and o2('e',i,h.make))
aa(h.met and o2('f',i,h.met))if h.pal then
b.en=Y()+300+ah(200)local p=ef(i,35)if p then aa(a.F(d(-8564),_.name(p)))end
end
y=h.hate and t and wV(t,h.hate)aa(nK and y)aa(h.cl and g and i.lt=='f'and ci(g,h.cl))
return F[1]and table.concat(F,' ')or d(-3338)end
local function k6(h,g)return{f=h.f,n=h.n,s=h.s,age=oY(h),c=g and g.town or W().town,lt=h.p and'e'or'f'}end
function o2(f,i,A,gg)local b,ay,dl,v=kS(),gk(f),f=='e',Y()
if ay then ay.lt=nil end
local be=dl and i.lt=='f'and V(E.age()-4+ah(9),17,60)or i.age
local jH=dl and A[2+ah(#A-2)]or({'doc','bar','sea','stage'})[ah(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-be,r=gg or 1,b=v,hist={},used={}}b[f]=h
if dl then h.p,h.h,h.d,h.why,h.nx=jH,A[1],0,A[2],v+150+ah(120)
else h.k,b.fn=jH,v+170+ah(150);bc(h,{'25r','25r'})end
local g=ef({f=i.f,n=i.n,s=i.s,age=be},dl and 15 or A,f,jH)i.lt,i.c=f,g.town
cC(dl and{'25s','25s'}or{'25t','25t'},g)
return dl and d(-8568)or d(-8569)end
function x3(jN,g)
local b=kS()local t=b.e
t.h=0;ps(jN and'kin'or'peace');b.ea=Y()+200
E.fx({mood=20})if g then
g.rel,g.last=N(g.rel,50),Y()cC(jN and{'25w','25w'}or{'25x','25x'},g)
end
return d(-8572)end
function ps(q)local b=kS()b.e.st,b.en=q,Y()+1500+ah(1200)if q=='dead'or q=='shot'then b.e.over=a.year();local g=gk('e');if g then ml(g)end end
end
function pt()local b=kS()local x,g=b.f,gk('f')x.st,x.over,b.fn='dead',a.year(),Y()+1100+ah(700)bc(x,{'25z','25z'})if g then cC({'25+','25+'},g);ml(g)end
end
function no.act(aD,h,i,m,t,x,g)
local c,b=W(),kS()local v,gs=Y(),a.st.law and a.st.law.cs[1]if aD=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ah(12),i.s%16+1,V(E.age()-2+ah(6),18,50),nil
elseif aD=='peace'or aD=='kin'then return t and x3(aD=='kin',g)or nil
elseif aD=='ally'then
local d9=b.e
if d9.p=='law'and gs then gs.days,gs.fine=N(3,gs.days//2),gs.fine//2;return G(h.t1)end
if d9.p=='trade'and ex()then b.deal={c.town,130,v+84};return G(h.t2)end
if d9.p=='power'then bv(14);c.hasRec=true;return G(h.t3)end
return aM(h.t4,i,bP(cP('folk',i),(15*d9.r+ah(20))*P))
elseif aD=='shoot'and t then
if ah(100)<=V(aX({30,3,3,6,3}),20,80)then
if g then cC({'25-','25-'},g)end
ps('shot')if ah(100)<=45 then a.Law.open(c.town,'murder',300*P,90,14);return G(h.t1)end
return G(h.t2)end
if ah(100)<=35 then a.Body.kill('luck',h.t3);return d(-8576)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..wV(t,-60)elseif(aD=='jail4'or aD=='jail3')and t then
local sz=aD=='jail4't.d,t.r,t.away=0,sz and 1 or N(1,t.r-2),v+(sz and 1344 or 1008)
if g then cC(sz and{'261','261'}or{'262','262'},g);g.work=0 end
elseif aD=='quiet'and t then t.quiet=v+672
elseif aD=='heir'then b.eh={b.e.p,v+500+ah(900),b.e.s}
elseif aD=='me'then x.me,x.md=(x.me or 0)+m,v+540
elseif aD=='paid'then x.me,x.md=nil,nil
elseif aD=='year'then x.md=v+336
elseif aD=='back'or aD=='come'then
x.st,x.did,b.fn=nil,nil,v+120
if g then
g.rel=aD=='come'and 58 or 40
if aD=='come'then g.town,g.home=c.town,qH(E.town(),'home');R(g,x.k)end
end
elseif aD=='gone'then pt()elseif aD=='near'then ef(i,60)elseif aD=='loan'then
if x.me then return false,d(-8579)end
if g.rel<30 then return false,d(-8580)end
local j=bP(cP('pal',i),({40,120,350,900})[x.r]*P)x.me,x.md=j,v+336
return j
elseif aD=='fav'then
if g.rel<40 then return false,d(-8581)end
if v-(x.fav or-999)<180 then return false,d(-8582)end
local sE,l,f=ak:get(46)[x.k],x.r,x.k
local fC=c.fame and c.fame[c.town]or 0
local aj=f=='doc'and c.health>=90 and 3 or f=='bar'and(not gs and 3 or gs.helped and 4)or f=='stage'and fC>=75 and 3
if aj then return false,G(sE[aj])end
x.fav=v
if f=='doc'then E.fx({health=8+l*5});if l>=3 then c.inj=nil end
elseif f=='bar'then gs.helped,gs.fine,gs.days=1,gs.fine*(9-l)//10,N(1,gs.days*(9-l)//10)elseif f=='sea'then return aM(sE[2],i,bP(cP('folk',i),12*l*l*(50+ah(100)*10//7)//100*P))else bv(2+l*2)end
return G(sE[2])end
end
local function ba(i)return ak:get(i.key)end
local D,nK={},nil
for k=1,3 do
D[k]={function(i)local p=ba(i).o[k]local m=aM(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not m:find(d(-5995),1,true)then m=m..d(-5996)end
return m
end,function(i)nK=i.key<28;local l=dJ(ba(i).o[k],i,nK);local h=l and kS()[nK and'e'or'f'];if h and h.hist then h.last=i.key end;return l end,
can=function(i)local p=ba(i).o[k];local m=p.pay and qJ(p,i);if m and W().cash<m then return dn(m)end end}end
local ec={t=function(i)return G(ba(i).t)end,x=function(i)return aM(ba(i).x,i)end,o=D,who=function(i)local g=i.lt and gk(i.lt);return g and g.n==i.n and g.s==i.s and g or i end}
am.def('tie3',ec)am.def('tie2',setmetatable({o={D[1],D[2]}},{__index=ec}))local function aK(I,i)i.key=I;return am.push('tie'..#ak:get(I).o,i)end
no.push=aK
local function aa(aE,h,z,j,ax)if z~=h.last and(h.used[z]or 0)<ax then for C=1,j do aE[#aE+1]=z end end end
local function D5(t,c)local aE,k,f={},ex()aa(aE,t,10,1,3)if c.mayor then aa(aE,t,19,3,3)elseif c.job then aa(aE,t,11,1,3)end
local ab=k or xU()if t.p=='law'then aa(aE,t,13,2,3);if t.r>=2 then aa(aE,t,12,3,3)end
elseif t.p=='trade'then if k then if f.cat=='trade'then aa(aE,t,14,3,3)end;aa(aE,t,15,2,3)elseif c.job and not c.mayor and t.r>=3 then aa(aE,t,16,3,3)end
elseif t.p=='power'then if ab then aa(aE,t,17,3,3)end
else aa(aE,t,20,3,3);if ab and t.h>=55 then aa(aE,t,21,2,3)end end
return aE
end
local function F0(b,c)local t,g,v=b.e,gk('e'),Y()if b.eh and v>=b.eh[2]and not f4(t)then
local h=b.eh
local i={f=false,n=ah(12),s=h[3],age=26,c=c.town}
b.eh=nil
o2('e',i,{45,'blood',h[1]},2)i.m=bN(b.e)return aK(9,i)end
if not f4(t)then
if t and t.st~='dead'and t.st~='shot'and g and v>=(b.ea or 0)and ah(4)==1 then b.ea=v+700+ah(500);return aK(25,k6(t,g))end
local be=E.age()if v<b.en or be<18 or be>=68 then return end
local aE={4,5,6}if c.job and(c.job.wn or 0)>=6 then aE[4],aE[5]=3,3 end
if ex()then aE[#aE+1]=7;aE[#aE+1]=7 end
for C,p in ipairs(c.pp)do if p.mate then aE[#aE+1]=8 end end
if aK(a.Self.choose(aE,'clash'),{f=ah(3)==1,n=ah(12),s=ah(16),age=V(be-4+ah(9),17,60),c=c.town})then b.en=v+260+ah(200)end
return
end
if not g then g=ef(t,15,'e',t.p);g.age=oY(t)end
if(t.away or 0)>v or(t.quiet or 0)>v then return end
local i=k6(t,g)local dZ=a.st.civ and a.st.civ.camp
if dZ and dZ.c==c.town and t.p=='power'and t.voted~=dZ.day then t.voted=dZ.day;return aK(18,i)end
if t.news then t.news=nil;i.m=bN(t);return aK(9,i)end
if v<t.nx or J.natOf(a.st.towns[g.town])~=J.natOf(E.town())then return end
t.nx=v+280+ah(220)-t.h
local mo=a.st.fam
for k,d2 in ipairs(mo and not t.kin and mo.kids or{})do
if a.Family.kidAge(d2)>=19 and not d2.away and ah(3)==1 then t.kin=1;i.m,i.k=(_.pairs({f=d2.f,n=d2.n,s=1})),k;return aK(24,i)end
end
if t.h<=18 then return aK(23,i)end
if t.r==4 and t.h>=60 and v-t.b>=4000 and not t.fin then t.fin=1;t.used={};return aK(26,i)end
if t.weak then t.weak=nil;i.v=mc(8,12);i.m=i.v;return aK(22,i)end
local aE=D5(t,c)if not aE[1]then t.used={};t.nx=v+700+ah(400);return aK(t.h>=50 and 26 or 23,i)end
local f=a.Self.choose(aE,'en')t.used[f]=(t.used[f]or 0)+1
bc(t,ak:get(f).t)i.v=(f==13 or f==17)and mc(3,8)or f==15 and mc(5,20)or nil
i.m=i.v
return aK(f,i)end
local function F3(b,c)local x,g,v=b.f,gk('f'),Y()if b.fl then local i=b.fl;b.fl=nil;return aK(44,i)end
if x and not x.st and not g then pt()end
if not x or x.st=='dead'then
local be=E.age()if v>=b.fn and be>=17 and be<(x and 45 or 62)and aK(({29,30,31})[ah(3)],{f=ah(2)==1,n=ah(12),s=ah(16),age=V(be-3+ah(5),16,70),c=c.town})then b.fn=v+200 end
return
end
if not g then return end
x.cl=g.rel
local i,I=k6(x,g),nil
if x.st then
if v>=b.fn and(x.far or 0)<3 then x.far,b.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*P,20*P;return aK(40,i)end
return
end
if g.rel>=35 and v-(x.aid or-999)>420 then
if c.cash<8*P and not x.me then I=36;i.v=(10+10*x.r)*P;i.m=i.v
elseif c.health<35 and g.town==c.town then I=37 end
if I then x.aid=v;bc(x,ak:get(I).t);return aK(I,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aK(39,i)end
if v<b.fn or g.town~=c.town then return end
x.told=(x.told or 0)+1
b.fn=v+200+ah(240)+L(x.told,18)*24
local aE={}if x.r<4 then aa(aE,x,32,3,2)end
for C,p in ipairs(c.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then aa(aE,x,33,1,1)end end
for k,d2 in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(d2)<12 then aa(aE,x,34,4,1);i.k=i.k or k end end
if f4(b.e)and b.e.h>=30 then aa(aE,x,38,3,1)end
if E.age()>=58 then aa(aE,x,41,4,2)end
I=aE[1]and aE[ah(#aE)]if I and aK(I,i)then x.used[I]=(x.used[I]or 0)+1;bc(x,ak:get(I).t)end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.army or q.way or am.waiting()>0 then return end
local b=kS()b.pf,b.pn,b.pm=c.sex==2,c.n,c.name
local x,g=f4(b.f),gk('f')if not c.jail then if not F0(b,c)then F3(b,c)end
elseif x and g and g.rel>=25 and(x.jail or-999)<q.day-300 and ah(3)==1 then x.jail=q.day;bc(x,ak:get(35).t);aK(35,k6(x,g))end
end)a.on('year',function()local q=a.st
local c,b=q.hero,q.ties
if not c or c.dead or not b then return end
for C,f in ipairs{'e','f'}do
local h,g=b[f],gk(f)if h and h.st~='dead'and h.st~='shot'then
local i,dl=oY(h),f=='e'if g then g.age=i end
local ew=k6(h,g)
if not g and(dl or not h.st)or i>57 and ah(1000)<=(i-56)*(dl and 13 or 11)then
if dl then
local Cu=not h.st
if g then cC({'267','267'},g)end
ps('dead')if Cu then ew.m=bN(h);aK(27,ew)end
elseif not h.st and g and g.town==c.town and g.rel>=45 and not c.jail and aK(42,ew)then
else
local cp=h.st
pt()if not cp then aK(43,ew)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ah(100)<=(dl and 30 or 16)then
h.r=h.r+1
if dl and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bc(h,bN(h))if g then R(g,h.p or h.k);cC({'268','268'},g,bN(h))end
elseif h.r>1 and ah(100)<=(dl and 12 or 7)then h.r=h.r-1;if dl then h.weak=1 else bc(h,{'269','269'})end end
if dl then h.h=N(0,h.h-1)elseif g then
if g.rel>12 and g.rel<28 then cC({'26A','26A'},g)end
if g.rel<=12 then
h.st,b.fn='lost',q.day+1000+ah(1200)bc(h,{'26B','26B'})cC({'26C','26C'},g)end
end
end
end
end
end)a.on('begin',function()local q=a.st
local b,c=q and q.ties,q and q.hero
if not b or not c or b.d0==c.day0 then return end
local x,iZ,ks=f4(b.f),gk('f'),gk('e')if iZ then iZ.lt=nil end
if ks then ks.lt=nil end
if x and(x.cl or 0)>=35 then b.fl={f=x.f,n=x.n,s=x.s,age=oY(x),c=c.town,m=b.pm and b.pm:match('^%S+')or(_.pairs({f=b.pf,n=b.pn or 1,s=1})),v=mc(5,60)}end
b.d0,b.f,b.e,b.eh,b.fn,b.en=c.day0,nil,nil,nil,q.day+120+ah(200),q.day+200+ah(300)end)local jo=w.yield
function w.yield(b,k)local n=jo(b,k)local q=a.st
local v=q and q.ties and q.ties.deal
if v and n>0 and v[1]==b.id and q.day<v[3]and b.plots[k]>>16&3==2 and af.list[b.plots[k]&63].cap==0 then n=n*v[2]//100 end
return n
end
local D3=a.Law.open
function a.Law.open(...)local aw=D3(...)local b=a.st.ties
local t,x=b and f4(b.e),b and f4(b.f)local ks,iZ=t and gk('e'),x and gk('f')local j=(ks and t.p=='law'and t.r>=3 and 125 or 100)*(iZ and x.k=='bar'and x.r>=2 and iZ.rel>=35 and 96-x.r*3 or 100)//100
if j~=100 and not aw.tie then
aw.tie,aw.days,aw.fine=1,aw.days*j//100,aw.fine*j//100
cC(j>100 and{'26D','26D'}or{'26E','26E'},j>100 and ks or iZ)
end
return aw
end
local function c4(h,g)local o,v=g and g.rel or 0,Y()local c=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or c>=75 and 7 or c>=45 and 8 or c>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
local function jK(f,k,i,al)local c,q=W(),a.st
local h=q.ties[f]local D=ak:get(f=='e'and 28 or 45)[k]if al>0 then a.pay('hero',{c.town,'folk'},al,'tie')end
local l=dJ(D,i,f=='e')if not l then return end
q.min,h.did=q.min+120,q.day
a.note(l)a.Press.note('life',f=='e'and{'26F','26F'}or{'26G','26G'},0,D[1]or ak:get(46)[h.k][1])
if c.dead then a.forget();s.home('dead')end
end
local function xX(f)local dl,b,c,v=f=='e',a.st.ties,W(),Y()local h=b and b[f]local e={{'h',dl and d(-8593)or d(-2493)}}if not h then e[2]={'t',dl and d(-8594)or d(-8595)};return e end
local g=gk(f)local p,i,o=g or k6(h),k6(h,g),nil
e[2]={'img',104,function(u,a3,a4)a.Face.who(u,a3,a4,0.85,p)s.bold(a3+104,a4+6,_.name(p),20)s.text(a3+104,a4+34,a.cap(G(bN(h)))..', '..(h.over or a.year())-h.by..d(-8596),17)s.text(a3+104,a4+58,c4(h,g),16)
end}if dl then
if not h.st then e[3]={'bar',d(-8597),h.h};e[4]={'bar',d(-8598),h.d}end
e[#e+1]={'t',aM(ak:get(2)[h.why],i)}elseif g then
o=w.name(a.st.towns[g.town])e[3]={'s',d(-8599)..o..(g.wed and d(-8600)..g.wed or'')}
e[4]={'bar',d(-8601),g.rel}end
for j=#h.hist,N(1,#h.hist-2),-1 do local l=h.hist[j];e[#e+1]={'s',l[1]..'  '..d(l[2],l[3])}end
if h.st or not g then
if not dl then e[#e+1]={'t',h.st=='dead'and d(-8602)
or d(-8603)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-8604),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dl and d(-8605)or h.me and d(-8606)..a.money(h.me)or''}local dP=(dl and 28 or 14)-v+(h.did or-99)local aj=dP>0 and a.F(d(-8607),dP)
or c.jail and d(-8608)or(c.army or a.st.way)and d(-8609)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for k,D in ipairs(ak:get(dl and 28 or 45))do
if dl or k<6 or h.me then
local al=dl and(D.cost and mc(2,12)*h.r or 0)or qJ(D,i)local j=D.q and aX(D.q,h)or 100
local fO=D.here and g.town~=c.town and a.F(d(-8610),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()jK(f,k,i,dl and al or 0)end,dl and(al>0 and a.money(al)..' · 'or'')..G(ak:get(47).odds[j>=100 and 1 or j>=70 and 2 or j>=50 and 3 or j>=30 and 4 or j>=15 and 5 or 6])or fO and d(-8611)or k==4 and d(-8612)..a.money(({40,120,350,900})[h.r]*P)..d(-8613)
or D.pay and a.money(al)or d(-8614),dl and h.d<(D.need or 0)and a.F(d(-8615),D.need)or fO or aj or(dl or D.pay)and al>c.cash and dn(al)or nil}end
end
return e
end
ar.foe=function()return xX('e')end
ar.friend=function()return xX('f')end
s.dealsMore[#s.dealsMore+1]={{'0cz','0cz'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'26H','26H'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=function(e,g)
local b=a.st.ties
local h=g.lt and b and b[g.lt]if not h then return end
e[#e+1]={'s',a.cap(G(bN(h)))..' · '..c4(h,g)}e[#e+1]={'b',g.lt=='e'and d(-8616)or d(-8617),function()s.go(g.lt=='e'and'foe'or'friend')end}
end
function no.words()local q=a.st
local b=q and q.ties
if not b then return nil end
local Q,dj,x,t,iZ,ks={},a.ru,f4(b.f),b.e,gk('f'),gk('e')local r={x and iZ and iZ.rel>=55 and{'26g','26g'},
t and ks and(t.st and{'26h','26h'}or{'26i','26i'})}
for k=1,2 do
if r[k]then
local bz={}bz[1]=aM(r[k],k==1 and iZ or ks);bz[2]=bz[1]Q[#Q+1]=bz
end
end
return Q[1]and Q or nil
end
end

end}
