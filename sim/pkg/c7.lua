return{function()
do
local a=Sim
local d,s,E,w,J,am=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ag,V,N,L,ah=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local P=a.Story and a.Story.RATE or 40
local ar=s.screens
local function W()return a.st.hero end
local function dv(k)return ah(100)<=k end
local p=E.q
local ak=a.data(1260,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function cH()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function nP()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bw(z,k)a.Self.fame(z,k)end
local function cB(bA,...)if a.Press then a.Press.note('life',bA,0,...)else a.news(bA,0,...)end end
local function bQ(cP,K,aN)if cP~='world'then K=L(K,N(0,a.st.towns[cP[1]][cP[2]]))end
if K>0 then a.pay(cP,'hero',K,aN)end
return K
end
local function dT(cP,K,aN)K=L(K,N(0,W().cash))if K>0 then a.pay('hero',cP,K,aN)end
return K
end
local function eV(a8)a8=a8 or J.natOf(E.town())for z,b in ipairs(a.st.towns)do if b.cap and(b.nat or 1)==a8 then return{z,'gov'}end end
return{1,'gov'}end
local function hM(M)if a.Law then a.Law.crime(M,W().town,0);return true end end
local function mh(aF,nJ)if a.st.min+aF>a.DAY then return d(-466)end
if nJ and W().energy<nJ+5 then return d(-7572)end
end
local function hD(aF,nJ)a.st.min=a.st.min+aF
if nJ then E.fx({energy=-nJ})end
end
local function ff(z,i,bJ)local he=a.Games and a.Games[z]if he then return he(i,bJ)end
bJ(V(i.base+ah(41)-21,0,100))end
local function aV(aH)return aH>=66 and d(-7573)or aH>=52 and d(-7574)or aH>=40 and d(-4267)or d(-4956)
end
local function tv(u,h,m,i,e)local o=i*2//3
u:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local function ns(e,z,k)local y=V((e.pop[z]or 0)+k,0,1000)e.pop[z]=y>0 and y or nil
end
local function n4(e,k)for C,A in ipairs(e.m)do A.h=V(A.h+k,0,100)end end
local function an(b)local c=W()local z=c.town
a.Self.apply(b,{as={cash='_',pop='_',band='_',muz='_'}})if b.cash then
if b.cash>0 then bQ({z,'folk'},b.cash*P,'scene')else dT({z,'biz'},-b.cash*P,'scene')end
end
local e=a.st.band
if e then
if b.pop then for f in pairs(e.pop)do ns(e,f,b.pop*10)end;ns(e,z,b.pop*10)end
if b.band then n4(e,b.band);e.tie=V(e.tie+b.band//2,0,100)end
if b.muz then e.sk=L(100,e.sk+b.muz)end
end
end
local jy={}a.Maim=jy
local c0=a.BodyParts
local aG={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local function zC(f)local A=aG[f]or f=='eye'and{'eyes',2}if A then return c0.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[f]return v and v[1]or a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f}end
local function cg(f)local c=W()if f=='eye'then return c0.get(c,'eyes')==2 and 1 or nil end
local A=aG[f]if not A then local b=c.traits;return b and b[f]or nil end
if c0.get(c,A[1])~=A[2]then return nil end
return c.aid and c.aid[A[1]]and 2 or 1
end
jy.has=cg
function jy.any()return c0.marked(W())end
function jy.unfit(bF)local c=W()if bF<3 then local aj=c0.able(c,'see');if aj then return aj end end
if bF==1 then local aj=c0.able(c,'heavy');if aj then return aj end end
end
local aK
function jy.give(f,js,aN)local c,A=W(),cH()local b=c.traits
if not b then b={};c.traits=b end
local bJ
if f=='eye'then
local t=c0.get(c,'eyes')if t>=3 then return end
bJ=c0.set(c,'eyes',t>=2 and 3 or 2)
if t>=2 then f='blind'end
elseif aG[f]then bJ=c0.set(c,aG[f][1],aG[f][2])elseif not b[f]then b[f]=true;bJ=true end
if not bJ then return end
E.fx({health=-L(15,N(0,c.health-8)),mood=-25},js and'war'or'ill')if js then A.pen=N(A.pen or 0,w.wage(E.town(),420)*35//100)end
local br=aG[f]and aG[f][1]or f=='eye'and'eyes'if br then cB({'1sN','1sN'},c0.name(br),c0.word(c,br),aN and(G(aN)..' ')or'')else cB({'1sO','1sO'},a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f})end
if c.job and E.unfit(c.job.tier,a.st.towns[c.job.town],c.job.plot)then E.lose({'1sP','1sP'})end
if js and not nP()then aK('maimed',{tr=f})end
return f
end
local function iw(M,k)if a.Body and a.Body.hurt then return a.Body.hurt(M)end
E.fx({health=-L(k,N(0,W().health-6))},'war')end
local tt=E.unfit
function E.unfit(bF,b,bj)return jy.unfit(bF)or tt(bF,b,bj)end
E.CAUSE.war={'1sQ','1sQ'}local function Bq(b,f)local c,A=W(),cH()local cN=w.wage(b,420)*(f=='blind'and 16 or 8)//5
local c2=f~='blind'and A.vet
local aR=(f=='arm'and d(-7579)or f=='leg'and d(-7580)or d(-7581))..(c2 and d(-7582)or a.money(cN))
local aj=mh(f=='blind'and 300 or 180)or not c2 and c.cash<cN and ag(d(-3978),a.money(cN))return{'b',aR,function()hD(f=='blind'and 300 or 180)if c2 then local i=eV();cN=L(cN,N(0,a.st.towns[i[1]].gov));if i[1]~=b.id then a.pay(i,{b.id,'gov'},cN,'care')end
else a.pay('hero',{b.id,'gov'},cN,'care')end
if f=='blind'then
if dv(a.year()>=1970 and 93 or 75)then
A.cat=nil
c0.set(c,'eyes',1,true)cB({'1sV','1sV'})a.note(d(-7584))
else a.note(d(-7585))end
return
end
c0.give(c,aG[f][1])a.note(f=='arm'and d(-7586)
or d(-7587))end,nil,aj or nil}end
local rt={420,560,900,1400,1900}local function gg(l)return ak:get('rank')[l]end
local function js()
local q,A=a.st,cH()local aY=a.Press and a.Press.active('war',q.hero.town)if not aY then return end
local r=A.w
if not r or r.at~=aY.at or r.d0~=aY.left+q.day//7 then
local fV=q.nn or 1
local i=J.natOf(q.towns[aY.at]or E.town())r={at=aY.at,d0=aY.left+q.day//7,a=i,b=fV>1 and(i+a.hash(q.seed,aY.at,q.day,89)%(fV-1))%fV+1 or 0,tilt=0}
A.w=r
end
return r
end
local function rL(a8)local r=js()return r and(r.b==0 or r.a==a8 or r.b==a8)and r or nil
end
local function ss(m7)local c,A=W(),cH()local r=m7 and js()if r then r.called=true end
if A.f then
if m7 and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ah(3),a.st.day+21,true end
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
A.f={r=A.mil or c.edu>=3 and 3 or 1,n=1,sum=0,q=ah(3),at=a.st.day+21,job=m7 and B or nil,nat=J.natOf(E.town()),town=c.town,war=m7 or nil}c.army=true
cB(m7 and{'1sh','1sh'}or{'1si','1si'})
if m7 then s.home('front')end
return d(-7588)end
local function hV()cH().f=nil;W().army=nil end
local function gu()local c=W()c.health,c.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
local function CH(bs)local c,A=W(),cH()local x=A.f
if not x then return end
local kp=x.r>=4
local fl=bs>=78 and 3 or bs>=52 and 2 or bs>=28 and 1 or 0
local dB=kp and 0 or fl==0 and 3 or fl==1 and ah(2)or fl==2 and ah(2)-1 or 0
local F={G(ak:get('ends')[(kp and 5 or 1)+fl])}x.sum,x.n,x.q,x.at=x.sum+fl,x.n+1,ah(3),a.st.day+21
A.dr=L(100,A.dr+5+fl*2)E.fx({mood=-8})if not kp then
E.fx({health=-L(dB*14,N(0,c.health-12))},'war')if dB>=3 and dv(a.year()<1943 and 14 or 9)then
cB({'1sj','1sj'})return gu()end
if dv(dB>=3 and 55 or dB==2 and 14 or dB==1 and 3 or 0)then
local f=jy.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ah(10)],true)if f then F[#F+1]=d(-7598)..' '..G(zC(f))..d(-7599);x.home=true end
elseif dB>=3 then
F[#F+1]=d(-7600)iw(ah(2)==1 and'cut'or'ribs',0)end
if fl>0 and dB<2 and dv(20)then x.med=N(x.med or 0,2)end
if dB>=3 and not x.home and ah(2)==1 then x.home=true end
elseif fl==0 and dv(5)then
cB({'1sn','1sn'})return gu()end
if fl==3 then x.med=N(x.med or 0,kp and 3 or 1)end
if fl>=2 and x.r~=3 and x.r~=5 and dv(fl==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-7602)..G(gg(x.r))..'.'
elseif fl==3 and x.r==3 and c.edu>=2 and ah(3)==1 then
x.r=4
F[#F+1]=d(-7603)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(fl*2-3)*(kp and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
local function Bz()local A=cH()local x=A.f
local kp=x.r>=4
local cc=V(x.n-(A.dr>=45 and 1 or 0),1,3)ff(kp and'command'or'soldier',{id='front',lv=cc,hard=true,base=56+(kp and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cc*6},CH)
end
local function ab()local c,A=W(),cH()local x=A.f
A.mil=N(A.mil or 0,x.r)bQ(eV(x.nat),(30+x.r*15)*P,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=L(100,A.dr+4)bw(c.town,x.med*5)cB({'1sq','1sq'},gg(x.r),ak:get('med')[x.med])
else cB({'1sr','1sr'},gg(x.r))end
local B=x.job
local b=B and a.st.towns[B.town]local bc
if x.pro and not x.home and not jy.any()then
x.war,x.over,x.med=nil,nil,nil
bc=d(-7606)
else
hV()if x.pro then bc=d(-7607)end
if B and B.town==c.town and w.isOpen(b,B.plot)and not E.unfit(B.tier,b,B.plot)then
B.miss=0;c.job=B
bc=d(-7608)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for C,f in ipairs{'blind','leg','arm','eye'}do if cg(f)then A.seen1=true;aK('maimed',{tr=f});break end end
end
a.save()s.home('hero')
if bc then a.note(bc)end
end
local function B8()local c,A=W(),cH()local js=A.f.war
hV()A.mil=nil
cB({'1sv','1sv'})s.home('hero')if not js then
bw(c.town,-4)return a.note(d(-7503))
end
if dv(48+p(3)*6+p(6)*4)then
bw(c.town,-10)a.note(d(-7610))
else
if not hM('desert')then bw(c.town,-20);c.traits=c.traits or{};c.traits.record=true end
a.note(d(-7611))end
end
local function Cm(bs)local A=cH()local x=A.f
A.dr=L(100,A.dr+1+bs//34)
local n=bs>=70 and d(-7612)or bs>=35 and d(-7613)
or d(-7614)if x and bs>=60 and x.r<3 and A.dr>=x.r*30 and dv(15)then
x.r=x.r+1
n=n..' '..d(-7602)..G(gg(x.r))..'.'
end
a.note(n..' '..d(-7615)..A.dr..'.')end
local function FO(u,h,m,r,c)local H=m+c-28
u:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for f=0,2 do for t=0,3 do tv(u,h+316+f*44+t*5,m+38-t*9-f*3,5+t*2,4+t)end end
u:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for f=0,3 do
local i=h+246+f*52
u:line(i,H-52,i+20,H-92);u:line(i+20,H-52,i,H-92);u:line(i-8,H-66,i+52,H-76);u:line(i-8,H-80,i+52,H-64)end
for l=0,2 do for f=0,6 do tv(u,h+240+f*30+l%2*14,H-9-l*17,15,8)end end
u:polyline({h+10,H-48,h+56,H-84,h+102,H-48});u:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for f=0,1 do
local i,e=h+136+f*52,H-22-f*4
u:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})u:rect(i-7,e,15,10);u:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for t=0,2 do u:line(h,H+t,h+r,H+t)end
for f=1,22 do u:line(h+f*20,H+5,h+f*20-12,H+26)end
end
ar.front=function(gq)local c,A=W(),cH()local x=A.f
if not x then return{{'h',d(-7616)},{'t',d(-7617)}}end
if gq then
return{{'h',x.war and d(-7618)or d(-7619)},
{'t',x.war and d(-7620)
or d(-7621)},{'b',x.war and d(-7622)or d(-7623),B8},{'b',d(-1285),function()s.back()end}}end
local e={{'h',x.war and d(-7624)or d(-7616)},
{'s',d(-7625)..G(gg(x.r))..(x.war and d(-7626)..x.n-1 ..d(-7627)or d(-7628)..a.money(w.wage(E.town(),rt[x.r]))..d(-818))},{'img',190,FO}}if not x.war then
e[#e+1]={'t',d(-7629)}e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}
e[#e+1]={'b',d(-7632),function()hD(180,20);c.did.drill=a.st.day
ff('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},Cm)end,nil,c.did.drill==a.st.day and d(-468)or c.town~=x.town and d(-7633)or mh(180,20)or nil}
e[#e+1]={'b',d(-7502),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-7634)
or d(-7635)}if x.med then e[#e+1]={'t',d(-7636)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-7637),ab}return e
end
local bo=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-7638)or d(-7639)}
e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}e[#e+1]={'b',d(-7640),Bz,nil,bo>0 and ag(d(-7641),bo)or nil}
e[#e+1]={'b',d(-7642),function()s.go('front',true)end}return e
end
local qc=s.go
function s.go(ai,cu)if nP()and ai~='front'and ai~='scene'and ai~='menu'and not s.bare[ai]then
local ax=s.stack[#s.stack]
if ax and ax[1]=='front'then return end
ai,cu='front',nil
end
return qc(ai,cu)end
local D_=a.Day.live
function a.Day.live(k,jp)local x=nP()if not x then
D_(k,jp)if nP()then s.home('front')end
return
end
local q,c=a.st,a.st.hero
local B4=q.day
for C=1,k do
if q.day>=x.at or x.over or c.dead then break end
c.food,c.ill=100,nil
if c.health<45 then c.health=45 end
E.night('ward')end
if c.dead then a.forget();s.home('dead');return end
a.save()a.note(ag(d(-7643),q.day-B4))
end
local oV={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local function w0(b,f)for cJ in oV[f][1]:gmatch('%S+')do if w.has(b,cJ)then return cJ end end
end
local function yq(b,f,k)return N(3*P,w.wage(b,420)//5*(80+k*45)//100*oV[f][3]//100*(100+p(5)*4)//100)
end
local function yK(f,k)local l=oV[f]return 58+p(1)*l[4]+p(2)*l[5]//2+p(3)*l[6]+cH().dr//5-k*7-(f==3 and 3 or 0)end
local function EL(b,f)local c,A=W(),cH()if not w0(b,f)then return d(-7644)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-7645)..v..'.'end
if c0.able(W(),'fight')then return d(-7646)end
if c.ill then return d(-7647)end
if c.health<45 then return d(-7648)end
if c.energy<35 then return d(-7649)end
return mh(120)end
local function wD(b,f,m4)local c,A=W(),cH()local k=L(9,A.rr[f]+1)local aA,cJ=yq(b,f,k),w0(b,f)ff('fight',{kind=f,n=k,lv=2+k,base=yK(f,k)},function(bs)local fZ,s1=bs>=50,bs>=82 or bs<18
local gw={b.id,'folk'}
local n
hD(120,22);A.rlast=a.st.day
if f<3 then bw(b.id,fZ and 3 or 1)end
A.dr=L(100,A.dr+(fZ and 3 or 1))local tb=L((100-bs)*26//100*oV[f][2]//100,N(0,c.health-6))E.fx({health=-tb},'work')if fZ then
A.rw=A.rw+1;A.rr[f]=L(9,A.rr[f]+1)local bY=bQ(f==3 and gw or{b.id,cJ=='drink'and'biz'or'gov'},aA,'prize')+bQ(gw,m4,'bet')
A.rwon=A.rwon+bY
E.fx({mood=12})n=(s1 and d(-7650)or d(-7651))..d(-7652)..a.money(bY)..'.'if k==9 and not A.rch[f]then
A.rch[f]=true
cB(f==3 and{'1tb','1tb'}or{'1tc','1tc'},ak:get('kind')[f][1])n=n..d(-7655)end
else
A.rl=A.rl+1
if A.rr[f]>0 and ah(2)==1 then A.rr[f]=A.rr[f]-1 end
dT(gw,m4,'bet')local bY=f<3 and bQ({b.id,cJ=='drink'and'biz'or'gov'},aA*3//10,'prize')or 0
n=(s1 and d(-7656)or d(-7657))..(bY>0 and d(-7658)..a.money(bY)..'.'or'')
if s1 and dv(20+k*3+(f==3 and 20 or 0))then
iw(({'ribs','head','arm'})[ah(3)],8)n=n..' '..d(-7659)end
end
if tb>0 then n=n..d(-7660)..tb..'.'end
if f==3 and dv(10-p(6)*2)then
if not hM('fights')then dT({b.id,'gov'},20*P,'fine')end
n=n..d(-7661)end
cB({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[f][1],ak:get('foe')[k][1],fZ and{'1tk','1tk'}or{'1tl','1tl'})
a.save()a.note(n)end)end
local wK={}ar.ring=function()local c,A,b=W(),cH(),E.town()local e={{'h',d(-7664)},{'s',d(-7665)..A.rw..d(-7666)..A.rl..(A.rwon>0 and d(-7667)..a.money(A.rwon)or'')..d(-7631)..A.dr}}
for f=1,3 do
local k=L(9,A.rr[f]+1)local d1,dn,aA=ak:get('kind')[f],ak:get('foe')[k],yq(b,f,k)local av=wK[k*4+f]if not av then av={n=k,s=f+3,age=22+k*2};wK[k*4+f]=av end
e[#e+1]={'img',96,function(u,h,m)a.Face.who(u,h,m,0.72,av)s.bold(h+88,m+2,G(d1[1])..(A.rch[f]and d(-7668)or d(-7669)..k..d(-7670)),20)
for j,aD in ipairs(s.wrap(G(d1[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,aD,16)end end
s.text(h+88,m+70,G(dn[1])..d(-7671).. 2+k..d(-7672)..a.money(aA),16)end}local aj=EL(b,f)if aj then e[#e+1]={'s',aj}else
e[#e+1]={'s',a.cap(G(dn[2]))..'. '..d(-7673)..aV(yK(f,k))..'.'}local aI={'g',{d(-7674),function()wD(b,f,0)end}}local m4=L(c.cash,aA*2)if m4>=2*P then aI[3]={d(-7675)..a.money(m4),function()wD(b,f,m4)end}end
e[#e+1]=aI
end
end
e[#e+1]={'s',d(-7676)}return e
end
local b3,bC,gq=1,nil,nil
local function kk()return a.st.band end
local function lr(e)local n,k=e.sk*50,0
for C,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then n=n+k*30//#e.m+e.tie*20 else n=n+e.sk*15 end
return V(n//1000,0,10)end
local function b5(e)local i,fy=0,0
for z,b in ipairs(a.st.towns)do
local g=w.pop(b)local r=g<150 and 1 or g<1500 and 2 or 3
i,fy=i+(e.pop[z]or 0)*r,fy+r
end
e.f=fy>0 and i//(fy*10)or 0
return e.f
end
local function yx(x)return x>=60 and d(-7677)or x>=35 and d(-7678)or x>=15 and d(-7679)or x>=4 and d(-7680)or d(-7681)
end
local function bO(n)return'«'..G(ak:get('ta')[n.a])..' '..G(ak:get('tb')[n.b])..'»'end
local function aq(e)local ax
for C,n in ipairs(e.songs)do if not ax or n.q*10+n.h>ax.q*10+ax.h then ax=n end end
return ax
end
local function CQ(b,ee)if ee[5]==''then return 0 end
for cJ in ee[5]:gmatch('%S+')do if w.has(b,cJ)then return w.find(b,cJ)[1]end end
end
local function wf(e,b,f,ee)local g=e.pop[b.id]or 0
local k=f==1 and ee[2]//2 or ee[2]*V(300+g*8//10-(f-2)*70,60,1000)//1000
if e.last[b.id]and a.st.day-e.last[b.id]<28 then k=k*45//100 end
return N(3,L(k,w.pop(b)//4))end
local function Ep(e,b,f,ee)local c=W()if#e.songs<2 then return d(-7682)end
if e.last[b.id]and a.st.day-e.last[b.id]<3 then return d(-7683)end
if(e.pop[b.id]or 0)<ee[6]*10 then return d(-7684)..ee[6]..d(-7685)..(e.pop[b.id]or 0)//10 ..'.'end
if c.cash<ee[3]*P then return d(-7686)..a.money(ee[3]*P)..'.'end
if a.st.min>780 then return d(-7687)end
return mh(180,26)end
local function tB(e,b,f)local c=W()local ee=ak:get('hall')[f]local k,cc=wf(e,b,f,ee),lr(e)local ax=aq(e)ff('gig',{hall=f,crowd=k,level=cc,base=34+cc*5+p(5)*3+(ax and ax.q or 0)},function(bs)
local Y,z=a.st.day,b.id
local ay=e.last[z]and Y-e.last[z]<28
dT({z,ee[8]},ee[3]*P,'rent')local bY=k*ee[4]*P//100*(f==1 and bs*16//10 or 40+bs*8//10)//100
local b2=bQ({z,'folk'},bY*10//(10+#e.m*2),'concert')local cC=bs*(6+f*4)//10*(ay and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bs<30 and 40 or 0)
hD(180,26)E.fx({mood=bs*22//100-10})ns(e,z,cC)if cC>0 then
for C,l in ipairs(J.roadsOf(z))do ns(e,l[1]==z and l[2]or l[1],cC*3//10)end
end
e.last[z],e.n,e.best=Y,e.n+1,N(e.best,k)n4(e,bs>50 and 6 or-4)e.sk=L(100,e.sk+2)for C,n in ipairs(e.songs)do n.h=L(100,n.h+n.q*bs//100*ee[7]//2)end
if cC>20 then bw(z,cC//30)end
local n=(bs>75 and d(-7688)or bs>50 and d(-7689)or bs>30 and d(-7690)or d(-7691))..'. '..G(ak:get(bs>50 and'good'or'bad')[ah(5)])..' '..d(-7692)..k..d(-7693)..a.money(b2)..d(-7694)..(cC>=0 and'+'or'')..cC//10 ..d(-7695)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Y
local fm=0
for o,v in pairs(e.tour)do if Y-v>70 then e.tour[o]=nil else fm=fm+1 end end
if fm>=5 then
e.tour={}local o6=bQ('world',(20+b5(e)*4)*P,'concert')for o in pairs(e.pop)do ns(e,o,50)end
cB({'1uG','1uG'})
n=n..' '..d(-7697)..a.money(o6)..d(-7698)end
b5(e)cB({'1uJ','1uJ'},ee[1],k,'+'..a.money(b2))
a.save()a.note(n)end)end
local function EE(e)hD(120,14);e.reh=a.st.day
e.sk=L(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ah(4),0,100);n4(e,1)for C,A in ipairs(e.m)do if ah(3)==1 then A.sk=L(100,A.sk+1)end end
a.note(#e.m==0 and d(-7700)or d(-7701)..e.tie..'.')
end
local function pk(e,f)local c=W()hD(180,18);e.wr=a.st.day
local n={a=ah(10),b=ah(12),k=f,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(c.mood-55)//15+ah(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=n
e.sk=L(100,e.sk+1)a.note(bO(n)..': '..(n.q>=9 and d(-7702)or n.q>=6 and d(-7703)or n.q>=4 and d(-7704)or d(-7705)))
end
local function ED(e,b)if a.year()<1900 then return d(-7706)end
if#e.songs<4 then return d(-7707)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-7708)..v..'.'end
if W().cash<60*P then return ag(d(-7709),a.money(60*P))end
if w.pop(b)<1500 then return d(-7710)end
end
local function mU(e,b)local n,K=aq(e),0
a.pay('hero',{b.id,'biz'},60*P,'record');e.rd=a.st.day
for C,h in ipairs(e.songs)do K=K+h.q end
e.recs[#e.recs+1]={a=n.a,b=n.b,q=K*5//#e.songs+lr(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cB({'1uV','1uV'})a.note(d(-7712)..bO(n)..d(-7713))
end
local function mM(e,b)local F,gB={},a.st.day//28
for f=1,3 do
local l=a.hash(a.st.seed,b.id*71+f*13,gB,31)local A={f=l%2==1,n=l//2%12+1,s=l//24%16+1,i=l//400%7+1,sk=15+l//2800%60,h=70,age=20+l//170000%30}local d0
for C,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then d0=true end end
if not d0 then F[#F+1]=A end
end
return F
end
local function br(e,f)table.remove(e.m,f);e.tie=N(5,e.tie-10)end
local function dF(u,h,m,r,c)local e=kk()local da=h+r//2
u:rect(h,m,r,c);s.fill(h,m,r,4)for t=-1,1,2 do
local o=da+t*(r//2)u:polyline({o,m+4,o-t*92,m+4,o-t*84,m+44,o-t*60,m+82,o-t*34,m+96,o-t*50,m+126,o,m+126})
for f=1,6 do u:polyline({o-t*f*13,m+16,o-t*f*10,m+50,o-t*f*5,m+94})end
end
for f=0,7 do
local i=h+f*r//8
u:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
u:line(h+76,m+110,h+r-76,m+110)for f=0,10 do u:line(h+86+f*28,m+110,h+44+f*36,m+126)end
u:rect(h+26,m+126,r-52,12)local k=1+(e and#e.m or 0)for f=1,k do
local cv=da+(2*f-k-1)*34-27
if f==(k+1)//2 then a.Face.hero(u,cv,m+44,0.54)else a.Face.who(u,cv,m+44,0.54,e.m[f>(k+1)//2 and f-1 or f])end
end
for f=0,12 do
local i=h+20+f*34
tv(u,i,m+c-16,9,8);u:polyline({i-14,m+c,i-12,m+c-5,i+12,m+c-5,i+14,m+c})
end
end
local function Fw(j)local n=ak:get('style')[j];return a.year()>=n[2]and a.year()<=n[3]end
ar.band=function()local c,e,b=W(),kk(),E.town()local Y=a.st.day
if not e then
bC=bC or{n=1,s=1}return{{'h',d(-7714)},{'s',d(-7715)},{'img',176,dF},
{'t',d(-7716)},
{'b',d(-7717)..G(ak:get('names')[bC.n]),function()bC.n=bC.n%10+1 end},{'b',d(-7718)..a.lower(G(ak:get('style')[bC.s][1])),function()repeat bC.s=bC.s%8+1 until Fw(bC.s)end},{'b',d(-7719),function()
a.st.band={nm=bC.n,st=bC.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Y+20,reh=-1,best=0,f=0}cB({'1ue','1ue'},ak:get('names')[bC.n])bC=nil
end}}end
local bn=e.pop[b.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',yx(e.f)..d(-7721)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-7722)..e.sk..(#e.m>0 and d(-7723)..e.tie or'')},{'bar',d(-7724),e.f},
{'s',(e.roy or 0)>0 and d(-7725)..a.money(e.roy)..d(-1477)or d(-7726)}}F[#F+1]=s.tabs({d(-7727),d(-7728),d(-7729),d(-7730)},b3,function(f)b3,gq=f,nil end)
local function aa(h)F[#F+1]=h end
if b3==1 then
aa({'img',176,dF})aa({'t',d(-7731)..bn//10 ..d(-7732)..(e.last[b.id]and Y-e.last[b.id]<28 and d(-7733)or d(-7734))})
for f=1,5 do
local ee=ak:get('hall')[f]if CQ(b,ee)then
local aj=Ep(e,b,f,ee)aa({'b',G(ee[1]),function()tB(e,b,f)end,d(-7735)..wf(e,b,f,ee)..(ee[3]>0 and d(-7736)..a.money(ee[3]*P)or''),aj or nil})end
end
aa({'b',d(-7737),function()EE(e)end,nil,e.reh==Y and d(-7738)or mh(120,14)or nil})elseif b3==2 then
local hx=J.roadsOf(b.id)
if#hx==0 then aa({'t',d(-7739)})end
for k,l in ipairs(hx)do
if k<=8 then
local z=l[1]==b.id and l[2]or l[1]local pJ=not e.last[z]or Y-e.last[z]>=28
aa({'b',w.name(a.st.towns[z]),function()s.go('trip',z)end,d(-7740)..(e.pop[z]or 0)//10 ..(pJ and''or d(-7741))})end
end
elseif b3==3 then
if#e.songs==0 then aa({'t',d(-7742)})
else
aa({'img',#e.songs*30,function(u,h,m)local jR=ak:get('songk')for f,n in ipairs(e.songs)do
local bl=m+(f-1)*30
s.text(h,bl+2,bO(n)..', '..G(jR[n.k]),16)for j=1,10 do if j<=n.q then s.fill(h+316+j*13,bl+4,9,12)else u:rect(h+316+j*13,bl+4,9,12)end end
end
end})end
local dN=e.wr and 6-(Y-e.wr)or 0
local aj=dN>0 and d(-7743)..dN..'.'or mh(180,18)if aj then aa({'s',aj})else
local aI={'g'}for f=1,3 do aI[f+1]={d(-7744)..G(ak:get('songk')[f]),function()pk(e,f)end}end
aa(aI)end
aa({'b',ag(d(-7745),a.money(60*P)),function()mU(e,b)end,nil,ED(e,b)})aa({'s',d(-7746)})
else
local sW=ak:get('inst')local function aI(A,aR,a4)aa({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(sW[A.i])..' '..A.sk..d(-7747)..(a4 and''or d(-7748)..A.h),16)
end})aa({'b',aR,a4})end
for f,A in ipairs(e.m)do
aa({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(sW[A.i])..' '..A.sk..d(-7748)..A.h,16)s.btn(h+336,m+8,112,44,d(-7749),function()
s.ask(d(-7750),a.People.name(A)..d(-7751),d(-7749),function()br(e,f);n4(e,-6)end)end)end})end
if#e.m<4 then
local O=mM(e,b)
aa({'s',#O>0 and d(-7752)or d(-7753)})for C,A in ipairs(O)do
aa({'img',64,function(u,h,m)a.Face.who(u,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(sW[A.i])..d(-7754)..A.sk..d(-7747),16)s.btn(h+336,m+8,112,44,d(-7755),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-7756))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-7757))end)end})end
else aa({'s',d(-7758)})end
end
return F
end
local uC={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local function ba(i)return ak:get(i.k or'draft')end
local function aM(y,i)local n=G(y)if n:find('[{$]')then
local av=i.m
local k=av and a.People.name(av)or i.tr and a.cap(G(zC(i.tr)))..d(-7599)or i.c and a.money(i.c)or''
n=n:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return av and av.f and m or h end)n=n:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*P)end)end
return n
end
local A0={go=function()return ss(true)end,quit=function()hV();cH().mil=nil end,
hide=function()local r=cH().w
if r then r.called=true end
if dv(45+p(6)*8+p(3)*4)then return end
hM('dodge')return G(ak:get('draft').o[2].alt)..' '..ss(true)end,run=function()local r=js();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end,
fixtake=function(i)local A=cH()bQ({W().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for f=1,3 do A.rr[f]=N(0,A.rr[f]-1)end
end,fixno=function()return not dv(33-p(6)*5)end,fixwin=function(i)local A=cH()A.rlast=a.st.day
if dv(38+p(1)*6+p(3)*4)then bQ({W().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end,radio=function()local e=kk();return e~=nil and ah(10)<=lr(e)+2 end,letgo=function(i)local e=kk()for f,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then br(e,f);break end end
end,}local function Bs(i,j)
local D=ba(i).o[j]a.Self.deed(D.mark)local l=D.sp and A0[D.sp](i)if type(l)=='string'then return l end
if l==false then
if D.fx2 then an(D.fx2)end
return aM(D.alt,i)end
if D[2]then an(D[2])end
return D[3]and aM(D[3],i)or nil
end
local function fr(j)return{function(i)return aM(ba(i).o[j][1],i)end,function(i)return Bs(i,j)end,can=function(i)
local D=ba(i).o[j]if D[2]and D[2].cash and W().cash<-D[2].cash*P then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-7759)end
end}end
local k3={fr(1),fr(2),fr(3)}local function ec(z,k)am.def(z,{t=function(i)return G(ba(i).t)end,x=function(i)return aM(ba(i).x,i)end,o={table.unpack(k3,1,k)}})end
ec('draft',3);ec('army1',1);ec('army2',2);ec('army3',3)
aK=function(f,i)i=i or{}i.k=f
return am.push('army'..#ak:get(f).o,i)end
local function F6(c,e)local Y=a.st.day
for o,y in pairs(e.pop)do
local k=y>50 and y*985//1000 or y-2
e.pop[o]=k>5 and k or nil
end
local x,K=b5(e),0
for f=#e.recs,1,-1 do
local l=e.recs[f]
K=K+l.q*(20+x*9)*l.w//400*P//100
l.w=l.w-1
if l.w<=0 then table.remove(e.recs,f)end
end
e.roy=K
if K>0 then bQ('world',K,'record')end
for C,n in ipairs(e.songs)do n.h=N(0,n.h-1)end
if#e.m>0 then
local ja=999
for C,v in pairs(e.last)do ja=L(ja,Y-v)end
if ja>35 then n4(e,-4)end
for f=#e.m,1,-1 do
if e.m[f].h<=10 then
cB({'1vG','1vG'},a.People.pairs(e.m[f]))br(e,f)end
end
end
if e.n>0 and Y>=e.next and not c.army and not c.jail and am.waiting()==0 then
e.next=Y+21+ah(21)local t=uC[ah(#uC)]local f,pG=t:match('^([%w_]+):?(%a*)$')if f~=e.sc and(#e.m>0 or not pG:find('g'))and(x>=8 or not pG:find('b'))and(a.year()>=1924 or pG~='r')then
e.sc=f
local A=e.m[1]and e.m[ah(#e.m)]aK(f,pG:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local A=cH()local Y=q.day
local a8=J.natOf(E.town())if A.pen then
bQ(eV(),A.pen,'pension')if not A.pen1 then A.pen1=true;aK('pension_first')end
end
if E.age()>=65 and not cg('blind')and ah(4000)==1 then
A.cat=true
a.news({'1vH','1vH'},0)jy.give('blind')end
local x=A.f
if x then
bQ(eV(x.nat),w.wage(q.towns[x.town]or E.town(),rt[x.r]),'army')
if not x.war and c.town~=x.town and J.natOf(E.town())~=x.nat then
hV()a.news({'1vI','1vI'},0)end
end
local r=rL(x and x.nat or a8)if r then
if x then
if not x.war and not x.call and am.waiting()==0 then x.call=true;aK('army_call')end
elseif r.run then
if Y>=r.run then
r.run=nil
if a8~=r.side then
r.gone=true
a.news({'1vJ','1vJ'},0)
else hM('dodge');aK('patrol')end
end
elseif r.gone then
if a8==r.side and ah(3)==1 then r.gone=nil;hM('dodge');aK('patrol')end
elseif not r.called and c.sex~=2 and not c.jail and not c.mayor and E.age()>=18 and E.age()<=40 and am.waiting()==0 and ah(8)==1 then
am.push('draft',{})end
elseif A.w and not js()then
r,A.w=A.w,nil
local zu=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local fZ,gY=zu>=0 and r.a or r.b,zu>=0 and r.b or r.a
if r.b>0 then
local i,e=eV(gY),eV(fZ)local K=N(0,q.towns[i[1]].gov)//20
if K>0 and i[1]~=e[1]then a.pay(i,e,K,'war')end
cB({'1vK','1vK'},J.NATIONS[(fZ+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and Y-A.rlast<=40 and not c.army and not c.jail and am.waiting()==0 and ah(9)==1 then
local K=L((15+A.rw*4)*P,N(0,E.town().folk//4))if K>0 then aK('ring_fix',{c=K})end
end
local e=q.band
if e then F6(c,e)end
end)a.on('begin',function()a.st.mil,a.st.band=nil,nil;b3,bC,gq=1,nil,nil end)s.dealsMore[#s.dealsMore+1]={{'1t0','1t0'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'1tm','1tm'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1uY','1uY'},'band'}s.spotMore[#s.spotMore+1]=function(e,b,j)if not w.isOpen(b,j)then return end
local e3=' '..(w.at(b,j).tags or'')..' 'local c=W()if e3:find(' heal1 ',1,true)or e3:find(' heal2 ',1,true)then c0.aids(e,b)end
if e3:find(' heal2 ',1,true)then
for C,f in ipairs{'arm','leg'}do if cg(f)==1 then e[#e+1]=Bq(b,f)end end
end
if e3:find(' sport ',1,true)or e3:find(' dance ',1,true)or e3:find(' drink ',1,true)then
e[#e+1]={'b',d(-7765),s.link('ring')}
end
if e3:find(' dance ',1,true)or e3:find(' show ',1,true)or e3:find(' drink ',1,true)or e3:find(' coffee ',1,true)or e3:find(' sport ',1,true)then
local cQ=kk()e[#e+1]={'b',cQ and'«'..G(ak:get('names')[cQ.nm])..'»: '..yx(cQ.f)or d(-7766),function()b3=1;s.go('band')end}
end
if b.cap and e3:find(' office ',1,true)and not c.army then
local r=rL(J.natOf(b))e[#e+1]={'b',r and d(-7767)or d(-7768),function()
a.note(ss(r and true or false))end,r and''or a.money(w.wage(b,rt[cH().mil or 1]))..d(-818)}end
end
a.Army={front=nP,war=rL}end
do
local a=Sim
local d,w,E,s,T=a.L,a.Town,a.Hero,a.U,a.A
local V,N,a5=a.clamp,math.max,a.hash
local bf={}a.Rules=bf
local ev={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local hd={}for f,t in ipairs(ev)do hd[t[1]]=f end
local cO=a.data(1290,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bm(b,z)return b.rul and b.rul[z]end
local function gv(t)local m=a.year();return m>=t[2]and(t[3]==0 or m<=t[3])end
function bf.on(b,z)return bm(b,z)~=nil end
function bf.scales(b,v)if not b.rul then return end
for z in pairs(b.rul)do
local t=ev[hd[z]]
if t then v.care,v.clean,v.safe=v.care+t[4],v.clean+t[5],v.safe+t[6]end
end
end
local Ab={trade=7,sick=11,crime=12}function bf.pct(b,bG)local k,ml=100,Ab[bG]if bG=='trade'and b.projects then k=k+a.Civic.localBonus(b,'econ')end
if not b.rul then return k end
for z in pairs(b.rul)do local t=ev[hd[z]];if t then k=k+t[ml]end end
return N(10,k)end
local zD=a.Towns.trade
a.Towns.trade=function(b)return bf.pct(b,'trade')*(zD and zD(b)or 100)//100 end
local pd=T.can
function T.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bm(E.town(),'dry')then return d(-7829),'other'end
return pd(i,j,h)end
local function rX(b,z,Ey)b.rul=b.rul or{}b.rul[z]=a.st.day
w.touch(b)if not Ey then
local r=cO:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],b.id,w.pair(b))else a.news(r[5],b.id,w.pair(b))end
end
end
local function mn(b,z)if b.rul then b.rul[z]=nil;if not next(b.rul)then b.rul=nil end end
w.touch(b)end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.rul then
local al,c6=0,0
for z,Y in pairs(b.rul)do
local t=ev[hd[z]]if t then
al=al+t[10]local dG=(q.day-Y)//7
c6=c6+(dG<12 and t[8]or dG<52 and t[8]//2 or 0)end
end
local K=w.pop(b)*(al<0 and-al or al)//100
if K>0 then
if al>0 then a.pay({b.id,'gov'},{b.id,'folk'},math.min(K,N(0,b.gov)),'rules')
else a.pay({b.id,'biz'},{b.id,'gov'},math.min(K,N(0,b.biz)),'rules')end
end
if X and X.c==b.id and c6~=0 then X.acc=(X.acc or 0)+c6 end
end
end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if not(X and X.c==b.id)and w.pop(b)>=60 then
local ws=m>=1919 and m<=1933 and a5(q.seed,b.nat or 1,9001)%3==0
if ws and not bm(b,'dry')then rX(b,'dry',not b.cap)elseif not ws and bm(b,'dry')then mn(b,'dry')end
local l=a5(q.seed,b.id,m,9002)%100
local t=ev[a5(q.seed,b.id,m,9003)%#ev+1]if l<8 and t[1]~='dry'and gv(t)and not bm(b,t[1])then rX(b,t[1],true)elseif l>=95 and b.rul then
for C,h7 in ipairs(ev)do local z=h7[1];if b.rul[z]and z~='dry'then mn(b,z);break end end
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
local dN=Y and q.day-Y<28 and d(-7838)
or X.rday==q.day and d(-7839)or nil
e[#e+1]={'b',Y and d(-7840)or d(-7841),function()X.rday=q.day
if Y then
mn(b,z)X.appr=V(X.appr+(t[9]>0 and-t[9]or-t[9]//2),0,100)
a.note(a.F(d(-7842),X.appr))else
rX(b,z)X.appr=V(X.appr+t[9],0,100)a.note(a.F(d(-7843),X.appr))
end
end,Y and d(-7844)or nil,dN}end
end
return e
end
local ts=s.screens.office
s.screens.office=function()local e=ts()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-7845),s.link('rules')})end
return e
end
local lc=s.screens.city
s.screens.city=function()local e=lc()local b=E.town()local k=cW(b)if k[1]then e[#e+1]={'s',d(-7846)..table.concat(k,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,J,w,E,T,s,R,a5,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local ar,L,N=s.screens,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local bf={}a.Road=bf
local gU,b3=nil,1
E.CAUSE.road={'1wd','1wd'}
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return d(y)end
local function ck(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function aM(n)a.note(n);return false end
local function bm()local q=a.st
if gU and gU.st~=q then gU=nil end
local c=q and q.hero
if not c or c.dead then return end
if q.way and(c.jail or c.army)then q.way=nil end
return gU or q.way
end
local function ff(z,ew,bJ)local he=a.Games
if he and he[z]then return he[z](ew,bJ)end
bJ(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
function bf.wheels()local c=a.st.hero
local y=a.Things and a.Things.vehicle and a.Things.vehicle()or c.ride
if type(y)=='table'and(y.town==nil or y.town==c.town)then return y end
end
local hw=bf.wheels
local function ui(y)return y.name and G(y.name)or y.kind=='car'and d(-7848)or y.kind=='cart'and d(-7849)or d(-7850)end
local function j6(a8)local k1=a.Law;return k1 and k1.wanted and k1.wanted(a8)end
local uQ=a.data(1302,18,18,nil)local AK={{'1yH','1yH'},{'1yI','1yI'},{'1yJ','1yJ'},{'1yK','1yK'},{'1yL','1yL'}}
local function dI(r,h)local q,c=a.st,a.st.hero
local n=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=L(c.cash,c.cash*h.rob//100+P)if k>0 then a.pay('hero',{c.town,'folk'},k,'road');n=' '..d(-7958)..a.money(k)..'.'end
end
local y=r.m=='ride'and hw()if y and h.k then y.cond=N(0,y.cond+h.k)end
if y and h.fix then q.min=L(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');n=n..' '..d(-7959)end
if c.health<3 then c.health=3 end
return n
end
local function Fz(h)local n={}local function r(y,dm,ds)if y and y~=0 then n[#n+1]=d(dm,ds)..' '..(y>0 and'+'or'')..y end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then n[#n+1]=(h.c>0 and'+'or'')..a.money(h.c*P)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return n[1]and' ('..table.concat(n,', ')..')'or''
end
local function gX(r)return a.st.roads[r.r]end
local function c3(r)return gX(r)[5][r.i]end
local function eC(r)return r.d==1 and#gX(r)[5]or 1 end
local function nZ(r)return J.owner(c3(r))==a.st.hero.town end
local function bo(r)return math.abs(eC(r)-r.i)+r.rest end
local function yV(r)local c=a.st.hero
local ae=J.route(c.town,r.to,'foot')local l=ae and ae.legs[1]if not l then return false end
for f,p in ipairs(a.st.roads)do if p==l then r.r=f end end
r.d=l[1]==c.town and 1 or-1
r.i=r.d==1 and 1 or#l[5]local bR=0
for C,p in ipairs(ae.legs)do bR=bR+p[3]end
r.rest=(bR-l[3])//J.KM
return true
end
local vq={per=0,add=0,fare=0,tire=0}local function rK(au,z)local c=a.st.hero
vq.id=z
for C,l in ipairs(J.roadsOf(c.town))do
if l[1]==au or l[2]==au then T.by.go.run(c,E.town(),nil,{to=au,mode=vq});return end
end
c.town=au;c.seen[au]=true
end
local function p2()R.center,R.sel,R.big=E.town().cells[1],nil,false
R.pin=R.center
end
local vo={{'1yO','1yO'},{'1qj','1qj'},{'1yP','1yP'},{'1qd','1qd'},{'1yQ','1yQ'}}local va,uz,An={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local function iJ(r,j)local l=a5(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if l<6 then return 1 end
if a.winter()then return l<8 and 4 or l==8 and 5 or 3 end
return l<9 and 2 or 3
end
local function Bp(r)local j,t=r.i+r.d,eC(r)local f,k=iJ(r,j),0
while(t-j)*r.d>=0 and iJ(r,j)==f do k=k+1;j=j+r.d end
return G(vo[f])..d(-7963)..N(1,k)..((t-j)*r.d>=0 and d(-7964)..G(vo[iJ(r,j)])or d(-7965))end
local function jm(r,f)local dQ=gX(r)[5][r.i+r.d]local d5=iJ(r,r.i+r.d)local o=J.raw(dQ)
local w8=o=='h'or o=='H'or o=='m'local y=r.m=='ride'and hw()if not y then
local aF=(w8 and 100 or o=='f'and 85 or 75)*va[d5]//100
local t=E.tire(d5==4 and 3 or 2,true)if f==2 then return aF*7//10,N(1,t*3//2),3+(w8 and 4 or 0)+uz[d5],0 end
return aF,t,d5==5 and 3 or 0,0
end
local jM=y.kind=='car'local aF=(y.mins or jM and 12 or 30)*(f==2 and 75 or f==3 and 130 or 100)//100*va[d5]//100
local e1=2+uz[d5]//2
e1=(f==2 and e1*(80+An[d5])//100 or f==3 and e1*4//10 or e1)+(y.cond<4 and 4 or 0)return aF,f==2 and 2 or 1,e1,jM and(f==2 and 2 or 1)or 0
end
local function hj(r,aN)local q,c=a.st,a.st.hero
q.way=nil
local B=r.job
if B and c.town==B[5]then
local cG=r.road-B[2]local k=cG<=0 and B[1]or cG<=60 and B[1]//2 or 0
k=V(k,0,N(0,q.towns[B[4]].folk))if k>0 then a.pay({B[4],'folk'},'hero',k,'parcel')end
aN=(aN and aN..' 'or'')..(k==0 and d(-7966)or cG>0 and d(-7967)..a.money(k)..'.'or d(-7968)..a.money(k)..'.')
end
p2()a.save()s.home('place')if aN then a.note(aN)end
end
local function jq(a8,aL)local q,c=a.st,a.st.hero
q.way,gU=nil,nil
if c.town~=aL then rK(aL,'law')end
p2()s.home('place')a.note(d(-7969))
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
y=hw()if not y or y.cond<=0 then return aM(d(-7971))end
if y.kind=='boat'then return aM(d(-7972))end
local aj=a.Things and a.Things.unable and a.Things.unable()if aj then return aM(aj)end
end
local r={m=A,to=au,q=0,sp=1,road=0}if not yV(r)then return aM(d(-7973))end
q.way=r
local k=bo(r)if k>=4 then r.ask={k*10+a.rnd(2)*P,k*(y and(y.mins or y.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),c.town,au}end
s.home('way')return true
end
local function zF(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-7974))end
function bf.stop()local r=a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hw()
if nZ(r)then hj(r)elseif r.m=='ride'and not(y and y.cond>0 and(y.kind~='car'or(y.fuel or 0)>0))then r.m='foot';a.note(d(-7975))else zF(r)end
end
function bf.go(f)local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local y
if r.m=='ride'then
y=hw()if not y or y.cond<=0 then return aM(d(-7976))end
if y.kind=='car'and(y.fuel or 0)<=0 then return aM(d(-7977))end
end
local dQ=gX(r)[5][r.i+r.d]local eY,bK=J.nat(c3(r)),J.nat(dQ)if eY~=bK and eY>0 and bK>0 and r.pass~=dQ then r.ev='b';return true end
local aF,t,e1,wP=jm(r,f)if q.min+aF>a.DAY then return aM(d(-7978))end
if c.energy-t<5 then return aM(d(-7979))end
r.sp,r.ask=f,nil
r.road=r.road+aF;q.min=q.min+aF
c.energy=c.energy-t
E.fx({food=-(aF//40)})r.i=r.i+r.d
if y and wP>0 then y.fuel=N(0,(y.fuel or 0)-wP)end
local dC
if e1>0 and a.rnd(100)<=e1 then
if y then
ff('drive',{v=y,pace=f},function(bs)if bs>=50 then return end
y.cond=N(0,y.cond-2)a.note(y.cond==0 and d(-7976)
or y.kind=='car'and d(-7980)or d(-7981))end)else E.fx({health=-3},'road');if c.health<3 then c.health=3 end;dC=d(-7982)end
end
if r.i==eC(r)then
local l=gX(r)local aL=r.d==1 and l[2]or l[1]if aL~=c.town then rK(aL,y and y.kind or'foot')end
if y and y.town then y.town=c.town end
if c.town==r.to or not yV(r)then hj(r,dC);return true end
dC=(dC and dC..' 'or'')..d(-7983)..w.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=y and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=y and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dC then a.note(dC)end
return true
end
local function y2(r)local o=J.raw(gX(r)[5][r.i+r.d])
local k=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-7984)or k>=42 and d(-7985)
or d(-7986)end
local function BE(r,f)local q,c=a.st,a.st.hero
local l=gX(r)local dQ=l[5][r.i+r.d]local a8,bx=J.nat(dQ),r.d==1 and l[2]or l[1]
if f==3 then return zF(r)end
r.ev=nil
if f==1 then
q.min=L(a.DAY-1,q.min+15)if j6(a8)then return jq(a8,bx)end
r.pass=dQ
return a.note(a.F(d(-7987),J.natName(a8)))
end
q.min=L(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=y2(r)then
r.pass=dQ
return a.note(d(-7988))
end
if j6(a8)then return jq(a8,bx)end
local ed=L(c.cash,5*P)if ed>0 then a.pay('hero',{bx,'gov'},ed,'fine')end
r.pass=dQ
a.note(a.F(d(-7989),a.money(ed)))
end
function bf.answer(f)local r,c=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return BE(r,f)end
local D=uQ:get(r.ev)[f+1]local h=D[2]if(h.c or 0)<0 and c.cash<-h.c*P then return aM(d(-7990))end
if(h.r or 0)<0 and c.stock<1 then return aM(d(-7991))end
local d_=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not d_ then h=D[5]end
r.ev=nil
a.note(G(d_ and D[3]or D[6])..dI(r,h)..Fz(h))
end
function bf.rest()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aM(d(-7992))end
if c.energy>=96 and c.food>60 then return aM(d(-7993))end
local rM=c.food<70 and c.stock>0
if rM then c.stock=c.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=rM and 40 or 0,mood=1})a.note(rM and d(-7994)or d(-7995))
end
function bf.night()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hw()local n
if nZ(r)and T.run(T.by.sleep_inn)then n=d(-7996)elseif y and y.kind=='car'then E.night('friend');n=d(-7997)
elseif c.things and c.things[7]then E.night('friend');n=d(-7998)else E.night('street');n=d(-7999)end
if c.dead then a.forget();s.home('dead');return end
r.q=L(r.q+2,6)if c.ill and c.ill.sev>=2 then n=d(-8000)end
a.save()a.note(n)end
function bf.service()
local c,y,b=a.st.hero,hw(),E.town()if not y then return end
local r=a.st.way
local aL=not r or nZ(r)local zm=y.tank or 20
if y.kind=='car'and(y.fuel or 0)<zm then
if not aL then return aM(d(-8001))end
if c.cash<5*P then return aM(ck(d(-8002)))end
a.pay('hero',{b.id,'biz'},5*P,'fuel');y.fuel=zm
elseif y.cond>=9 then return aM(d(-8003))elseif c.things and(c.things[9]or 0)>0 then c.things[9]=c.things[9]>1 and c.things[9]-1 or nil;y.cond=L(10,y.cond+4)
elseif not aL then return aM(d(-8004))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P
if c.cash<k then return aM(d(-8005)..a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair');y.cond=L(10,y.cond+4)end
a.note(d(-8006))end
function bf.onward()local r=a.st.way
if not r then return end
for C=1,40 do
if not bf.go(r.sp)or a.st.way~=r or r.ev or a.said or nZ(r)or iJ(r,r.i+r.d)~=iJ(r)then break end
end
end
local oU={}a.on('begin',function()oU={}end);a.on('load',function()oU={}end)local function cX(h2)local q=a.st
local aZ=q.hero.town
local o=oU[h2 and 2 or 1]if o and o.from==aZ and o.st==q then return o end
o={from=aZ,st=q,km={[aZ]=0},prev={}}
local bR,bJ=o.km,{}while true do
local ac
for z=1,#q.towns do if bR[z]and not bJ[z]and(not ac or bR[z]<bR[ac])then ac=z end end
if not ac then break end
bJ[ac]=true
for C,l in ipairs(J.roadsOf(ac))do
if not h2 or l[4]==1 then
local bK=l[1]==ac and l[2]or l[1]local v=bR[ac]+l[3]
if not bR[bK]or v<bR[bK]then bR[bK]=v;o.prev[bK]=l end
end
end
end
oU[h2 and 2 or 1]=o
return o
end
local function xt(o,au)local F,ac={},au
while ac~=o.from do local l=o.prev[ac];table.insert(F,1,l);ac=l[1]==ac and l[2]or l[1]end
return F
end
local l9={{'bus','depot',{'1z7','1z7'},'bus',{'1z8','1z8'}},
{'train','station',{'1z9','1z9'},'train',{'1zA','1zA'}},{'ship','port',{'1zB','1zB'},'sea',{'1zC','1zC'}},{'air',nil,{'1zD','1zD'},'plane',{'1zE','1zE'}}}
local function qQ(f,au)local q=a.st
local i,e=E.town(),q.towns[au]local bR,aF,c9,g5
if f==1 then
if a.year()<1928 or not(w.has(i,'bus')and w.has(e,'bus'))then return end
bR=cX().km[au]if not bR then return end
aF,c9,g5=bR*2+20,bR*3,6
elseif f==2 then
bR=cX(true).km[au]if not bR then return end
if not(w.has(i,'train')and w.has(e,'train'))then return 0,0,-1 end
aF,c9,g5=bR+30,bR*4,8
elseif f==3 then
if w.count(i,'port')==0 or w.count(e,'port')==0 then return end
bR=J.dist(i.cells[1],e.cells[1])*J.KM
aF,c9,g5=bR*3+40,bR*2,6
else
bR=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or bR<40 or w.pop(i)<1500 or w.pop(e)<1500 then return end
aF,c9,g5=bR//4+45,N(18*P,bR*8),5
end
local k=a5(q.seed,q.day,i.id*32+au,f)%g5
local c2=f==2 and a.Trade.pass(i.id,au)
return c2 and 0 or a.Living.fare(a.px(N(3*P,c9))),aF,f==2 and k+1 or k
end
bf.ticket=qQ
local function E4(b,M)local dx=M and a.K.by[M]for j=1,#b.plots do
local g=b.plots[j]if dx and w.kindOf(g)==dx and w.isOpen(b,j)then
local D=w.ownerOf(g)
return D==2 and'hero'or{b.id,D==1 and'gov'or'biz'}end
end
return{b.id,'gov'}end
local function ud(au,aF,gK,z,lA,fQ)local q,c=a.st,a.st.hero
local aZ,n2=c.town,q.min
local a8,db,k=J.natOf(E.town()),nil,1
if fQ then
for C,l in ipairs(fQ)do
local bK=l[1]==c.town and l[2]or l[1]local p8=J.natOf(q.towns[bK])rK(bK,z)k=k+#l[5]-1
if p8~=a8 and j6(p8)then db=p8;break end
a8=p8
end
else
c.town=au;c.seen[au]=true
k=J.dist(q.towns[aZ].cells[1],q.towns[au].cells[1])+1
if J.natOf(q.towns[au])~=a8 and j6(J.natOf(q.towns[au]))then db=J.natOf(q.towns[au])end
end
c.energy=N(0,c.energy-gK)E.fx({food=-(aF//40)})if n2+aF>a.DAY then
E.night('inn')if c.dead then a.forget();s.home('dead');return end
q.min=V(n2+aF-a.DAY,0,a.DAY-60)else q.min=n2+aF end
if db then return jq(db,c.town)end
p2()
if k>=3 then gU={st=q,m=lA,legs=fQ,from=aZ,to=c.town,n=k,at=1,step=(k+13)//14,t0=n2,t1=n2+aF,nat=J.natOf(q.towns[aZ])}end
a.save()s.home('place')if c.prom then a.Secret.arrival()end
a.note(a.F(d(-674),w.name(E.town()),a.span(aF)))
end
function bf.travel(au,aF,gK,lA)if bm()or not cX().km[au]or au==a.st.hero.town then return false end
ud(au,aF,gK or 0,lA or'bus',lA or'bus',xt(cX(),au))return true
end
function bf.buy(f,au)local q,c=a.st,a.st.hero
if bm()then return end
local c9,aF,g5=qQ(f,au)
if not c9 or g5<=0 then return aM(d(-8015))end
local ji=q.min+aF>a.DAY
if ji and(f==4 or aF>a.DAY)then return aM(d(-672))end
if ji then c9=c9+4*P end
if c.cash<c9 then return aM(d(-8016))end
local gK=E.tire(V(aF//60,2,16))if c.energy<gK then return aM(d(-673))end
if f==4 and a.rnd(100)<=10 then
q.min=L(a.DAY-1,q.min+60)return aM(d(-8017))end
local bg=E4(E.town(),l9[f][2])if bg~='hero'then a.pay('hero',bg,c9,'fare')end
ud(au,aF,gK,l9[f][1],l9[f][4],f<=2 and xt(cX(f==2),au)or nil)end
local function gz(au)local q,b=a.st,E.town()local hx=J.roadsOf(b.id)if#hx==0 then return false,d(-8018)end
if q.min>=900 then return false,d(-8019)end
local m=a.year()local em=V((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+L(3,#hx)*10+E.q(5)*6,5,85)local l=a5(q.seed,q.day*16+q.min//60,b.id,911)
if l%100>=em then return false,d(-8020),nil,em end
local ae=au and au~=b.id and J.route(b.id,au,'foot')local bv=ae and ae.legs[1]or hx[l//100%#hx+1]
local pr=bv[1]==b.id and bv[2]or bv[1]return true,d(-8021)..w.name(q.towns[pr]),bv,em
end
function bf.lift(au)local q,c=a.st,a.st.hero
if bm()then return end
local ad,C,bv=gz(au)if not ad then return end
local aF=bv[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aF>a.DAY then return aM(d(-672))end
ud(bv[1]==c.town and bv[2]or bv[1],aF,E.tire(N(1,bv[3]//10)),'cart','lorry',{bv})
end
local function Cz(x,f)local q=a.st
if x.legs then
local ac,k=x.from,f-1
for C,l in ipairs(x.legs)do
local g=l[5]local wQ=l[1]==ac
if k<=#g-1 then return wQ and g[1+k]or g[#g-k]end
k=k-(#g-1);ac=wQ and l[2]or l[1]end
return q.towns[x.to].cells[1]end
local bW,aT=J.xy(q.towns[x.from].cells[1])
local cr,cs=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((bW*(v-f+1)+cr*(f-1)+v//2)//v,(aT*(v-f+1)+cs*(f-1)+v//2)//v)end
local function dP()gU=nil
p2()s.home('place')end
function bf.tick()local x=gU
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dP()end
end
local function id(x)if x.wait or x.hand then return end
local ad,l,t=pcall(function()return ctx:after(450,function()x.wait=nil
local ax=s.stack[#s.stack]if gU~=x or not ax or ax[1]~='way'then return end
bf.tick();s.redraw()end)end)
if ad and l~=false and not t then x.wait=true else x.hand=true end
end
local function Ei(u,f)local aI=0
for m=100,410,f==3 and 22 or 40 do
aI=aI+1
for h=14+aI*23%46,466,(f==3 or f==4)and 116 or 58 do
if f==2 then u:line(h,m,h-6,m+13)elseif f==3 then u:line(h,m,L(474,h+70),m)
elseif f==4 then u:line(h-4,m,h+4,m);u:line(h,m-4,h,m+4)else u:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
local function cS(F,n,fU)for C,O in ipairs(s.wrap(n,16,448))do if#F<fU then F[#F+1]=O end end
end
local AW={{'1zM','1zM'},{'1zN','1zN'},{'1zO','1zO'},{'1zP','1zP'},
{'1zQ','1zQ'},{'1zR','1zR'},{'1zS','1zS'},
{'1zT','1zT'},{'1zU','1zU'},{'1zV','1zV'}}
local function jl(u)local q,c,r,x=a.st,a.st.hero,a.st.way,gU
local o=x and Cz(x,L(x.at,x.n))or c3(r)R.big,R.center,R.pin=false,o,o
R.draw(u)local y=not x and r.m=='ride'and hw()local lA=x and x.m or y and(y.kind=='car'and'call'or'lorry')if lA then
for C,p in ipairs(R.cells or{})do
if p[3]==o then
local h,m,ax=V(p[1],34,446),p[2],J.owner(o)and 46 or 22
s.paper(h-30,m-ax,60,ax+16);u:rect(h-30,m-ax,60,ax+16);u:rect(h-29,m-ax+1,58,ax+14)R.pic(u,lA,h,m-2)end
end
end
if r and not x and iJ(r)>1 then Ei(u,iJ(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)if x then
local br=(L(x.at,x.n)-1)*100//(x.n-1)local C2=(x.t0+(x.t1-x.t0)*br//100)//60%16+6
s.bold(16,436,w.name(q.towns[x.from])..' - '..w.name(q.towns[x.to]),20)s.text(16,462,d(-8032)..string.format('%02d:00',C2),16)
u:rect(16,486,448,16)if br>0 then s.fill(19,489,442*br//100,10)end
local f=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
local n=G(AW[f+br*(f==1 and 4 or 3)//101])local a8=J.nat(o)if a8>0 and a8~=x.nat then n=a.F(d(-8033),J.natName(a8))end
local F={}cS(F,n,3)for k=1,#F do s.text(16,512+(k-1)*22,F[k],16)end
if x.hand then s.btn(8,600,464,44,d(-8034),bf.tick)else id(x)end
s.btn(8,652,464,44,d(-8035),dP)return
end
local jM=y and y.kind=='car'
local k=bo(r)s.bold(16,434,(y and ui(y)..': 'or d(-8036))..w.name(q.towns[r.to]),17)local n=d(-8037)..k..' · '..k*J.KM..d(-8038)s.text(464-s.width(n,15),436,n,15)s.text(16,455,y and(jM and d(-8039)..' '..(y.fuel or 0)..'/'..(y.tank or 20)..' · 'or'')..d(-6029)..' '..y.cond..'/10'
or d(-8040)..c.stock..' · '..(c.things and c.things[7]and d(-8041)or d(-8042)),15)u:line(14,474,466,474)local F={}if r.ev then
local t=r.ev~='b'and uQ:get(r.ev)local ge={}if t then
n=G(t[1])
for f=1,2 do ge[f]={ck(G(t[f+1][1])),f}end
else
local a8=J.nat(gX(r)[5][r.i+r.d])local C,lT=y2(r)n=a.F(d(-8043),J.natName(a8))
..(j6(a8)and' '..d(-8044)or'')..(y and''or' '..lT)ge[1]={d(-8045),1}if not y then ge[2]={d(-8046),2}end
ge[#ge+1]={d(-8047),3}end
cS(F,n,#ge==2 and 6 or 4)for f=1,#F do s.text(16,479+(f-1)*20,F[f],16)end
for f,D in ipairs(ge)do s.btn(8,700-(#ge-f+1)*48,464,42,D[1],function()bf.answer(D[2])end)end
return
end
if a.said then cS(F,a.said,4)end
local dQ=gX(r)[5][r.i+r.d]if#F<3 then
cS(F,d(-8048)..Bp(r)..'.',4)local i={}local ko=J.raw(dQ)if ko=='m'then i[#i+1]=d(-8049)elseif ko=='h'or ko=='H'then i[#i+1]=d(-8050)end
if ko=='f'or ko=='H'then i[#i+1]=d(-8051)end
if J.river(o,dQ)then i[#i+1]=d(-8052)end
i[#i+1]=d(-8053)if J.nat(dQ)~=J.nat(o)and r.pass~=dQ then i[#i+1]=d(-8054)end
if q.min>=840 then i[#i+1]=d(-8055)end
if J.owner(dQ)then i[#i+1]=w.name(q.towns[J.owner(dQ)])end
cS(F,d(-8056)..table.concat(i,', ')..'.',4)end
local B=r.job
if B then
local A=B[2]-r.road
cS(F,A>=0 and d(-8057)..a.span(A)..d(-8058)or d(-8059)..-A,4)
elseif r.ask then cS(F,d(-8060)..G(AK[r.ask[3]])..'.',4)end
for f=1,#F do s.text(16,477+(f-1)*18,F[f],16)end
local fs=y and{3,1,2}or{1,2}local bh=y and 152 or 230
for p,f in ipairs(fs)do
local h=8+(p-1)*(bh+4)local aF,t,e1=jm(r,f)
s.round(h,552,bh,54);s.foot(h,552,bh,54)s.mid(h,bh,554,f==2 and d(-8061)or f==3 and d(-8062)or y and d(-8063)or d(-8064),17,true)s.mid(h,bh,573,a.span(aF)..d(-8065)..t,15)s.mid(h,bh,589,e1==0 and d(-8066)or e1<=4 and d(-8067)or e1<=10 and d(-8068)or d(-8069),15)
s.hit(h,552,bh,54,function()bf.go(f)end)end
local aB={{d(-8070),bf.rest},{d(-8071),bf.night}}if y then aB[3]={jM and(y.fuel or 0)<(y.tank or 20)and d(-8072)or d(-1523),bf.service}end
aB[#aB+1]={y and d(-8073)or d(-8074),bf.onward}
local dO=(468-#aB*4)//#aB
for f,e in ipairs(aB)do s.btn(8+(f-1)*(dO+4),614,dO,38,e[1],e[2])end
local ip=r.m=='ride'and not(y and y.cond>0 and(not jM or(y.fuel or 0)>0))local DO=r.ask and 206 or 416
s.btn(8,658,DO,40,nZ(r)and d(-8075)..w.name(E.town())or ip and d(-8076)or d(-8047),bf.stop)
if r.ask then s.btn(218,658,206,40,d(-8077)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
ar.way=function()if bm()then return{{'img',0,jl}}end
return{{'h',d(-7728)},{'b',d(-1055),function()s.home('place')end}}
end
ar.roadrules=function()return{{'h',d(-7728)},{'t',d(-8078)},{'t',d(-8079)},
{'t',d(-8080)},{'t',d(-8081)}}
end
ar.trip=function(au)local q,c,b=a.st,a.st.hero,E.town()local hk=q.towns[au]local e={{'h',a.F(d(-8082),w.name(hk))}}if bm()then e[2]={'t',d(-8083)};return e end
if au==b.id then e[2]={'t',d(-8084)};return e end
local ae=J.route(b.id,au,'foot')local qV,bR,ac={},0,b.id
for C,l in ipairs(ae and ae.legs or{})do
ac=l[1]==ac and l[2]or l[1]bR=bR+l[3]if ac~=au then qV[#qV+1]=w.name(q.towns[ac])end
end
local a8=J.natOf(hk)e[#e+1]={'t',a.F(d(-8085),a.cap(w.class(hk)),w.pop(hk),J.natName(a8),bR)
..(#qV>0 and' '..a.F(d(-8086),table.concat(qV,', '))or'')..(a8~=J.natOf(b)and' '..d(-8087)..(j6(a8)and' '..d(-8088)or'')or'')}
e[#e+1]={'b',d(-8089),function()bf.start('foot',au)end,a.span(bR*15),not ae and d(-670)or nil}local y=hw()if y then e[#e+1]={'b',d(-8090)..ui(y),function()bf.start('ride',au)end,nil,not ae and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8091),d(-8092),d(-8093)},b3,function(f)b3=f end)if b3==1 then
local de
for f=1,4 do
local c9,aF,g5=qQ(f,au)if c9 then
de=true
if g5<0 then e[#e+1]={'b',d(-8094),nil,nil,d(-8095)}
else
local ji=q.min+aF>a.DAY
e[#e+1]={'b',G(l9[f][3])..' · '..(ji and d(-8096)or G(l9[f][5])),function()bf.buy(f,au)end,a.money(c9+(ji and 4*P or 0)),g5==0 and d(-8097)or nil}e[#e+1]={'s',d(-8098)..a.span(aF)..(ji and d(-8099)or'')..(g5>0 and' · '..d(-8100)..g5 or'')}
end
end
end
if not de then e[#e+1]={'t',d(-8101)}end
e[#e+1]={'s',d(-8102)}
e[#e+1]={'b',d(-8103),s.link('tickets')}elseif b3==2 then
if y then
local jM=y.kind=='car'e[#e+1]={'t',ui(y)..': '..d(-4047)..y.cond..'/10'..(jM and d(-8104)..(y.fuel or 0)..'/'..(y.tank or 20)or'')}
if jM and(y.fuel or 0)<(y.tank or 20)then e[#e+1]={'b',ck(d(-8105)),bf.service}elseif y.cond<9 then e[#e+1]={'b',d(-4049)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P),bf.service}end
else e[#e+1]={'t',d(-4055)}end
if ar.cars then e[#e+1]={'b',d(-8106),s.link('cars')}end
else
local ad,dC,bv,em=gz(au)e[#e+1]={'t',dC}if em then e[#e+1]={'s',em>=55 and d(-8107)or em>=35 and d(-8108)or d(-8109)}end
if ad then e[#e+1]={'b',d(-8110)..w.name(q.towns[bv[1]==b.id and bv[2]or bv[1]]),function()bf.lift(au)end,a.span(bv[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8111),function()
if q.min+60>=a.DAY then return aM(d(-8019))end
q.min=q.min+60;c.energy=N(0,c.energy-3)end}end
return e
end
ar.tickets=function()local q,b=a.st,E.town()
local e={{'h',d(-8112)}}local bZ={}for z=1,#q.towns do
if z~=b.id then
local aq,nv,mf
for f=1,4 do
local c9,aF,g5=qQ(f,z)if c9 and g5>=0 and(not aq or c9<aq)then aq,nv,mf=c9,f,aF end
end
if aq then bZ[#bZ+1]={z,aq,nv,mf}end
end
end
table.sort(bZ,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#bZ==0 then e[2]={'t',d(-8113)}end
for C,l in ipairs(bZ)do
local p=q.towns[l[1]]e[#e+1]={'b',w.name(p),function()b3=1
s.back()local ax=s.stack[#s.stack]if ax[1]=='trip'then ax[2]=l[1]else s.go('trip',l[1])end
end,d(-830)..a.money(l[2])}e[#e+1]={'s',G(l9[l[3]][3])..' · ~'..a.span(l[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
local ab=s.home
function s.home(ai,cu)if bm()and not s.bare[ai or'town']then ai,cu='way',nil end
return ab(ai,cu)end
local cz=a.Day.live
function a.Day.live(k,jp)if gU then if gU.st==a.st then return dP()end gU=nil end
if bm()then return bf.night()end
return cz(k,jp)end
a.on('begin',function()gU=nil;if a.st then a.st.way=nil end end)end
do
local a=Sim
local d,s,w,E,af,_,am,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local ar,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local nq={}a.Ties=nq
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y end
local function ah(k)return a.rnd(k)end
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1320,48,48,nil)local function kT()
local q=a.st
local b=q.ties
if not b then b={d0=q.hero.day0,en=q.day+90+ah(160),fn=q.day+20+ah(70)};q.ties=b end
return b
end
local function gk(f)for C,g in ipairs(W().pp)do if g.lt==f then return g end end end
local function f4(h)return h and not h.st and h end
local function o_(h)return a.year()-h.by end
local function bO(h)return ak:get(1)[h.p or h.k][h.r]end
local function cB(bA,g,h)local i,e=_.pairs(g);a.Press.note('life',bA,0,i,e,h)end
local function bc(h,bA)local hp=h.hist;hp[#hp+1]={a.year(),bA[1],bA[2]};if#hp>6 then table.remove(hp,1)end end
local function qK(b,dx)local l,k,bC=ah(100000),0,0
for j=1,#b.plots do
if w.isOpen(b,j)then
local f,g=w.at(b,j)if dx=='home'and f.cap>0 and w.numOf(g)>0 or dx=='work'and f.jobs>0 or dx:find(' '..f.id..' ',1,true)then
k=k+1
if a.hash(l,k)%k==0 then bC=j end
end
end
end
return bC
end
local function S(g,jL)local r=qK(a.st.towns[g.town],ak:get(48)[jL]or'work');if r>0 then g.work=r end end
local function ef(i,h3,Dr,jL)local b=E.town()local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=b.id,rel=h3,met=Y(),last=Y(),lent=0,home=qK(b,'home'),work=qK(b,'work'),lt=Dr}
S(g,jL)return _.add(g,true)end
local function mn(g)local lB=W().pp;for j=#lB,1,-1 do if lB[j]==g then table.remove(lB,j)end end end
local function ex()local b=E.town()for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then return j,af.list[g&63]end
end
end
local function x2()local c=W();return c.home and c.home.own and c.home.town==c.town and c.home.plot end
local dz=E.boss
local function me(dv,dL)return N(dL,L(W().cash//P*dv//100,50000))*P end
local nz=a.People.cases
local function aM(y,i,n,f)
local gJ=G(y)if gJ:find('{',1,true)then
local ai=_.name(i)local u,bg=nz(ai:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or G(A)or''gJ=gJ:gsub('{(%a)}',{n=ai,g=u,v=bg,m=A,s=a.money(n or 0),k=tostring(f or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return a.Story.sums((gJ:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')))end
local function aV(p,t)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if t then k=k-((p[6]or 0)>0 and t.h//p[6]or 0)+((p[7]or 0)>0 and t.d//p[7]or 0)-(p[8]or 0)*t.r end
return V(k,5,92)end
local function cP(ai,i)local c=W()return ai=='world'and'world'or ai=='boss'and dz()or{ai=='pal'and i.c or c.town,ai=='pal'and'folk'or ai=='boss'and'biz'or ai}end
local function bQ(bg,k)if bg~='world'and a.st.towns[bg[1]][bg[2]]<k then if bg[2]=='folk'then bg='world'else k=N(0,a.st.towns[bg[1]][bg[2]])end end
if k>0 then a.pay(bg,'hero',k,'tie')end
return k
end
local function qM(D,i)if D.n then return D.n*P end
if D.b then return me(D.b[1],D.b[2])end
if D.wk then local C,aA=dz();return(aA or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
local function dr(k)return a.F(d(-256),a.money(k))end
local function bw(k)a.Self.fame(W().town,k)end
local function w2(t,k)t.h=V(t.h+k,0,100);return k<0 and d(-8560)or d(-8561)end
local function cM(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)
if k>0 then g.last=Y()end
return k>=8 and d(-8562)or k<=-8 and d(-8563)or nil
end
local o4,yc,px,py
local function dI(D,i,nN)local c,b,q=W(),kT(),a.st
local t,x,A,o,r=f4(b.e),b.f,q.mon,q.civ,D.w
local n=qM(D,i)if D.pay and c.cash<n then a.note(dr(n));return false end
local h=(not D.q or ah(100)<=aV(D.q,t))and(not D.ch or ah(100)<=D.ch)and(not D.dn or t and t.d>=D.dn)and(not r or r=='dirty'and(c.traits and c.traits.record and ah(3)==1 or q.law and q.law.cs[1])
or r=='sound'and ex()and w.condOf(E.town().plots[ex()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and c.cash>=n)and D or D.no or{}if h~=D then n=qM(h,i)end
local F,f,g,B={},nil,i.lt and gk(i.lt),c.job
local function aa(y)if y then F[#F+1]=y end end
if h.act then
local l,aN=nq.act(h.act,h,i,n,t,x,g)if l==false then a.note(aN);return false end
if math.type(l)=='integer'then n=l else aa(l)end
end
if h.pay then a.pay('hero',cP(h.pay,i),n,'tie')end
if h.lose then n=L(n,c.cash);if n>0 then a.pay('hero',cP(h.lose,i),n,'tie')end end
if h.get then n=bQ(cP(h.get,i),n)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and B then local C,aA=dz();B.plus=(B.plus or 0)-aA*h.cut//100 end
if h.deal and ex()then b.deal={c.town,h.deal[1],Y()+h.deal[2]*7}end
local j=h.burn and(ex()or x2())if j then local lN=E.town();lN.plots[j]=w.setCond(lN.plots[j],N(1,w.condOf(lN.plots[j])-3));w.touch(lN)end
j=h.case
if j then a.Law.open(c.town,j[1],j[2]*P,j[3],j[4])end
j=h.hurt
if j then a.Body.hurt(j[1]=='any'and({'ribs','arm','head'})[ah(3)]or j[1],j[2])end
if h.votes and o and o.camp then o.camp.pts=o.camp.pts+h.votes end
o=o and o.of
if o then o.appr=V(o.appr+(h.appr or 0),0,100)end
o=A and(A.took or 0)>0 and A or o
if h.susp and o then o.susp=L(100,(o.susp or 0)+h.susp)end
j=h.kid and q.fam and q.fam.kids[i.k or 1]if j then j.bond=V((j.bond or 50)+h.kid,0,100)end
for C,p in ipairs(h.mate and c.pp or{})do if p.mate then p.love=V((p.love or 50)+h.mate,0,100)end end
if h.jail and c.jail then c.jail.left=N(2,c.jail.left*(100-h.jail)//100)end
if t and h.dirt then f=h.dirt+(h.dr and ah(h.dr)or 0);t.d=V(t.d+f,0,100)end
if t and h.rank then t.r=V(t.r+h.rank,1,4)end
if h.up and x and x.r<4 then x.r=x.r+1;i.m=bO(x);bc(x,i.m)end
if h.later then b.fn=Y()+h.later+ah(200)end
if h.wait then b.en=Y()+h.wait+ah(150)end
local y=h.xs and h.xs[ah(#h.xs)]or h.x
if y then table.insert(F,1,aM(y,i,n,f))end
aa(h.make and o4('e',i,h.make))
aa(h.met and o4('f',i,h.met))if h.pal then
b.en=Y()+300+ah(200)local p=ef(i,35)if p then aa(a.F(d(-8564),_.name(p)))end
end
y=h.hate and t and w2(t,h.hate)aa(nN and y)aa(h.cl and g and i.lt=='f'and cM(g,h.cl))
return F[1]and table.concat(F,' ')or d(-3338)end
local function k6(h,g)return{f=h.f,n=h.n,s=h.s,age=o_(h),c=g and g.town or W().town,lt=h.p and'e'or'f'}end
function o4(f,i,A,gg)local b,ay,dn,v=kT(),gk(f),f=='e',Y()
if ay then ay.lt=nil end
local be=dn and i.lt=='f'and V(E.age()-4+ah(9),17,60)or i.age
local jL=dn and A[2+ah(#A-2)]or({'doc','bar','sea','stage'})[ah(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-be,r=gg or 1,b=v,hist={},used={}}b[f]=h
if dn then h.p,h.h,h.d,h.why,h.nx=jL,A[1],0,A[2],v+150+ah(120)
else h.k,b.fn=jL,v+170+ah(150);bc(h,{'25r','25r'})end
local g=ef({f=i.f,n=i.n,s=i.s,age=be},dn and 15 or A,f,jL)i.lt,i.c=f,g.town
cB(dn and{'25s','25s'}or{'25t','25t'},g)
return dn and d(-8568)or d(-8569)end
function yc(jQ,g)
local b=kT()local t=b.e
t.h=0;px(jQ and'kin'or'peace');b.ea=Y()+200
E.fx({mood=20})if g then
g.rel,g.last=N(g.rel,50),Y()cB(jQ and{'25w','25w'}or{'25x','25x'},g)
end
return d(-8572)end
function px(q)local b=kT()b.e.st,b.en=q,Y()+1500+ah(1200)if q=='dead'or q=='shot'then b.e.over=a.year();local g=gk('e');if g then mn(g)end end
end
function py()local b=kT()local x,g=b.f,gk('f')x.st,x.over,b.fn='dead',a.year(),Y()+1100+ah(700)bc(x,{'25z','25z'})if g then cB({'25+','25+'},g);mn(g)end
end
function nq.act(aC,h,i,n,t,x,g)
local c,b=W(),kT()local v,gs=Y(),a.st.law and a.st.law.cs[1]if aC=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ah(12),i.s%16+1,V(E.age()-2+ah(6),18,50),nil
elseif aC=='peace'or aC=='kin'then return t and yc(aC=='kin',g)or nil
elseif aC=='ally'then
local d8=b.e
if d8.p=='law'and gs then gs.days,gs.fine=N(3,gs.days//2),gs.fine//2;return G(h.t1)end
if d8.p=='trade'and ex()then b.deal={c.town,130,v+84};return G(h.t2)end
if d8.p=='power'then bw(14);c.hasRec=true;return G(h.t3)end
return aM(h.t4,i,bQ(cP('folk',i),(15*d8.r+ah(20))*P))
elseif aC=='shoot'and t then
if ah(100)<=V(aV({30,3,3,6,3}),20,80)then
if g then cB({'25-','25-'},g)end
px('shot')if ah(100)<=45 then a.Law.open(c.town,'murder',300*P,90,14);return G(h.t1)end
return G(h.t2)end
if ah(100)<=35 then a.Body.kill('luck',h.t3);return d(-8576)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..w2(t,-60)elseif(aC=='jail4'or aC=='jail3')and t then
local sE=aC=='jail4't.d,t.r,t.away=0,sE and 1 or N(1,t.r-2),v+(sE and 1344 or 1008)
if g then cB(sE and{'261','261'}or{'262','262'},g);g.work=0 end
elseif aC=='quiet'and t then t.quiet=v+672
elseif aC=='heir'then b.eh={b.e.p,v+500+ah(900),b.e.s}
elseif aC=='me'then x.me,x.md=(x.me or 0)+n,v+540
elseif aC=='paid'then x.me,x.md=nil,nil
elseif aC=='year'then x.md=v+336
elseif aC=='back'or aC=='come'then
x.st,x.did,b.fn=nil,nil,v+120
if g then
g.rel=aC=='come'and 58 or 40
if aC=='come'then g.town,g.home=c.town,qK(E.town(),'home');S(g,x.k)end
end
elseif aC=='gone'then py()elseif aC=='near'then ef(i,60)elseif aC=='loan'then
if x.me then return false,d(-8579)end
if g.rel<30 then return false,d(-8580)end
local k=bQ(cP('pal',i),({40,120,350,900})[x.r]*P)x.me,x.md=k,v+336
return k
elseif aC=='fav'then
if g.rel<40 then return false,d(-8581)end
if v-(x.fav or-999)<180 then return false,d(-8582)end
local sI,l,f=ak:get(46)[x.k],x.r,x.k
local fC=c.fame and c.fame[c.town]or 0
local aj=f=='doc'and c.health>=90 and 3 or f=='bar'and(not gs and 3 or gs.helped and 4)or f=='stage'and fC>=75 and 3
if aj then return false,G(sI[aj])end
x.fav=v
if f=='doc'then E.fx({health=8+l*5});if l>=3 then c.inj=nil end
elseif f=='bar'then gs.helped,gs.fine,gs.days=1,gs.fine*(9-l)//10,N(1,gs.days*(9-l)//10)elseif f=='sea'then return aM(sI[2],i,bQ(cP('folk',i),12*l*l*(50+ah(100)*10//7)//100*P))else bw(2+l*2)end
return G(sI[2])end
end
local function ba(i)return ak:get(i.key)end
local D,nN={},nil
for j=1,3 do
D[j]={function(i)local p=ba(i).o[j]local n=aM(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not n:find(d(-5995),1,true)then n=n..d(-5996)end
return n
end,function(i)nN=i.key<28;local l=dI(ba(i).o[j],i,nN);local h=l and kT()[nN and'e'or'f'];if h and h.hist then h.last=i.key end;return l end,
can=function(i)local p=ba(i).o[j];local n=p.pay and qM(p,i);if n and W().cash<n then return dr(n)end end}end
local ec={t=function(i)return G(ba(i).t)end,x=function(i)return aM(ba(i).x,i)end,o=D,who=function(i)local g=i.lt and gk(i.lt);return g and g.n==i.n and g.s==i.s and g or i end}
am.def('tie3',ec)am.def('tie2',setmetatable({o={D[1],D[2]}},{__index=ec}))local function aK(I,i)i.key=I;return am.push('tie'..#ak:get(I).o,i)end
nq.push=aK
local function aa(aE,h,z,k,ax)if z~=h.last and(h.used[z]or 0)<ax then for C=1,k do aE[#aE+1]=z end end end
local function Eb(t,c)local aE,j,f={},ex()aa(aE,t,10,1,3)if c.mayor then aa(aE,t,19,3,3)elseif c.job then aa(aE,t,11,1,3)end
local ab=j or x2()if t.p=='law'then aa(aE,t,13,2,3);if t.r>=2 then aa(aE,t,12,3,3)end
elseif t.p=='trade'then if j then if f.cat=='trade'then aa(aE,t,14,3,3)end;aa(aE,t,15,2,3)elseif c.job and not c.mayor and t.r>=3 then aa(aE,t,16,3,3)end
elseif t.p=='power'then if ab then aa(aE,t,17,3,3)end
else aa(aE,t,20,3,3);if ab and t.h>=55 then aa(aE,t,21,2,3)end end
return aE
end
local function F7(b,c)local t,g,v=b.e,gk('e'),Y()if b.eh and v>=b.eh[2]and not f4(t)then
local h=b.eh
local i={f=false,n=ah(12),s=h[3],age=26,c=c.town}
b.eh=nil
o4('e',i,{45,'blood',h[1]},2)i.m=bO(b.e)return aK(9,i)end
if not f4(t)then
if t and t.st~='dead'and t.st~='shot'and g and v>=(b.ea or 0)and ah(4)==1 then b.ea=v+700+ah(500);return aK(25,k6(t,g))end
local be=E.age()if v<b.en or be<18 or be>=68 then return end
local aE={4,5,6}if c.job and(c.job.wn or 0)>=6 then aE[4],aE[5]=3,3 end
if ex()then aE[#aE+1]=7;aE[#aE+1]=7 end
for C,p in ipairs(c.pp)do if p.mate then aE[#aE+1]=8 end end
if aK(a.Self.choose(aE,'clash'),{f=ah(3)==1,n=ah(12),s=ah(16),age=V(be-4+ah(9),17,60),c=c.town})then b.en=v+260+ah(200)end
return
end
if not g then g=ef(t,15,'e',t.p);g.age=o_(t)end
if(t.away or 0)>v or(t.quiet or 0)>v then return end
local i=k6(t,g)local dW=a.st.civ and a.st.civ.camp
if dW and dW.c==c.town and t.p=='power'and t.voted~=dW.day then t.voted=dW.day;return aK(18,i)end
if t.news then t.news=nil;i.m=bO(t);return aK(9,i)end
if v<t.nx or J.natOf(a.st.towns[g.town])~=J.natOf(E.town())then return end
t.nx=v+280+ah(220)-t.h
local mq=a.st.fam
for j,d1 in ipairs(mq and not t.kin and mq.kids or{})do
if a.Family.kidAge(d1)>=19 and not d1.away and ah(3)==1 then t.kin=1;i.m,i.k=(_.pairs({f=d1.f,n=d1.n,s=1})),j;return aK(24,i)end
end
if t.h<=18 then return aK(23,i)end
if t.r==4 and t.h>=60 and v-t.b>=4000 and not t.fin then t.fin=1;t.used={};return aK(26,i)end
if t.weak then t.weak=nil;i.v=me(8,12);i.m=i.v;return aK(22,i)end
local aE=Eb(t,c)if not aE[1]then t.used={};t.nx=v+700+ah(400);return aK(t.h>=50 and 26 or 23,i)end
local f=a.Self.choose(aE,'en')t.used[f]=(t.used[f]or 0)+1
bc(t,ak:get(f).t)i.v=(f==13 or f==17)and me(3,8)or f==15 and me(5,20)or nil
i.m=i.v
return aK(f,i)end
local function Ga(b,c)local x,g,v=b.f,gk('f'),Y()if b.fl then local i=b.fl;b.fl=nil;return aK(44,i)end
if x and not x.st and not g then py()end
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
for j,d1 in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(d1)<12 then aa(aE,x,34,4,1);i.k=i.k or j end end
if f4(b.e)and b.e.h>=30 then aa(aE,x,38,3,1)end
if E.age()>=58 then aa(aE,x,41,4,2)end
I=aE[1]and aE[ah(#aE)]if I and aK(I,i)then x.used[I]=(x.used[I]or 0)+1;bc(x,ak:get(I).t)end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.army or q.way or am.waiting()>0 then return end
local b=kT()b.pf,b.pn,b.pm=c.sex==2,c.n,c.name
local x,g=f4(b.f),gk('f')if not c.jail then if not F7(b,c)then Ga(b,c)end
elseif x and g and g.rel>=25 and(x.jail or-999)<q.day-300 and ah(3)==1 then x.jail=q.day;bc(x,ak:get(35).t);aK(35,k6(x,g))end
end)a.on('year',function()local q=a.st
local c,b=q.hero,q.ties
if not c or c.dead or not b then return end
for C,f in ipairs{'e','f'}do
local h,g=b[f],gk(f)if h and h.st~='dead'and h.st~='shot'then
local i,dn=o_(h),f=='e'if g then g.age=i end
local ew=k6(h,g)
if not g and(dn or not h.st)or i>57 and ah(1000)<=(i-56)*(dn and 13 or 11)then
if dn then
local Cy=not h.st
if g then cB({'267','267'},g)end
px('dead')if Cy then ew.m=bO(h);aK(27,ew)end
elseif not h.st and g and g.town==c.town and g.rel>=45 and not c.jail and aK(42,ew)then
else
local co=h.st
py()if not co then aK(43,ew)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ah(100)<=(dn and 30 or 16)then
h.r=h.r+1
if dn and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bc(h,bO(h))if g then S(g,h.p or h.k);cB({'268','268'},g,bO(h))end
elseif h.r>1 and ah(100)<=(dn and 12 or 7)then h.r=h.r-1;if dn then h.weak=1 else bc(h,{'269','269'})end end
if dn then h.h=N(0,h.h-1)elseif g then
if g.rel>12 and g.rel<28 then cB({'26A','26A'},g)end
if g.rel<=12 then
h.st,b.fn='lost',q.day+1000+ah(1200)bc(h,{'26B','26B'})cB({'26C','26C'},g)end
end
end
end
end
end)a.on('begin',function()local q=a.st
local b,c=q and q.ties,q and q.hero
if not b or not c or b.d0==c.day0 then return end
local x,i3,ku=f4(b.f),gk('f'),gk('e')if i3 then i3.lt=nil end
if ku then ku.lt=nil end
if x and(x.cl or 0)>=35 then b.fl={f=x.f,n=x.n,s=x.s,age=o_(x),c=c.town,m=b.pm and b.pm:match('^%S+')or(_.pairs({f=b.pf,n=b.pn or 1,s=1})),v=me(5,60)}end
b.d0,b.f,b.e,b.eh,b.fn,b.en=c.day0,nil,nil,nil,q.day+120+ah(200),q.day+200+ah(300)end)local ju=w.yield
function w.yield(b,j)local m=ju(b,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==b.id and q.day<v[3]and b.plots[j]>>16&3==2 and af.list[b.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
local D9=a.Law.open
function a.Law.open(...)local aw=D9(...)local b=a.st.ties
local t,x=b and f4(b.e),b and f4(b.f)local ku,i3=t and gk('e'),x and gk('f')local k=(ku and t.p=='law'and t.r>=3 and 125 or 100)*(i3 and x.k=='bar'and x.r>=2 and i3.rel>=35 and 96-x.r*3 or 100)//100
if k~=100 and not aw.tie then
aw.tie,aw.days,aw.fine=1,aw.days*k//100,aw.fine*k//100
cB(k>100 and{'26D','26D'}or{'26E','26E'},k>100 and ku or i3)
end
return aw
end
local function c6(h,g)local o,v=g and g.rel or 0,Y()local c=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or c>=75 and 7 or c>=45 and 8 or c>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
local function jO(f,j,i,al)local c,q=W(),a.st
local h=q.ties[f]local D=ak:get(f=='e'and 28 or 45)[j]if al>0 then a.pay('hero',{c.town,'folk'},al,'tie')end
local l=dI(D,i,f=='e')if not l then return end
q.min,h.did=q.min+120,q.day
a.note(l)a.Press.note('life',f=='e'and{'26F','26F'}or{'26G','26G'},0,D[1]or ak:get(46)[h.k][1])
if c.dead then a.forget();s.home('dead')end
end
local function x5(f)local dn,b,c,v=f=='e',a.st.ties,W(),Y()local h=b and b[f]local e={{'h',dn and d(-8593)or d(-2493)}}if not h then e[2]={'t',dn and d(-8594)or d(-8595)};return e end
local g=gk(f)local p,i,o=g or k6(h),k6(h,g),nil
e[2]={'img',104,function(u,a6,a3)a.Face.who(u,a6,a3,0.85,p)s.bold(a6+104,a3+6,_.name(p),20)s.text(a6+104,a3+34,a.cap(G(bO(h)))..', '..(h.over or a.year())-h.by..d(-8596),17)s.text(a6+104,a3+58,c6(h,g),16)
end}if dn then
if not h.st then e[3]={'bar',d(-8597),h.h};e[4]={'bar',d(-8598),h.d}end
e[#e+1]={'t',aM(ak:get(2)[h.why],i)}elseif g then
o=w.name(a.st.towns[g.town])e[3]={'s',d(-8599)..o..(g.wed and d(-8600)..g.wed or'')}
e[4]={'bar',d(-8601),g.rel}end
for k=#h.hist,N(1,#h.hist-2),-1 do local l=h.hist[k];e[#e+1]={'s',l[1]..'  '..d(l[2],l[3])}end
if h.st or not g then
if not dn then e[#e+1]={'t',h.st=='dead'and d(-8602)
or d(-8603)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-8604),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dn and d(-8605)or h.me and d(-8606)..a.money(h.me)or''}local dN=(dn and 28 or 14)-v+(h.did or-99)local aj=dN>0 and a.F(d(-8607),dN)
or c.jail and d(-8608)or(c.army or a.st.way)and d(-8609)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(dn and 28 or 45))do
if dn or j<6 or h.me then
local al=dn and(D.cost and me(2,12)*h.r or 0)or qM(D,i)local k=D.q and aV(D.q,h)or 100
local fP=D.here and g.town~=c.town and a.F(d(-8610),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()jO(f,j,i,dn and al or 0)end,dn and(al>0 and a.money(al)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or fP and d(-8611)or j==4 and d(-8612)..a.money(({40,120,350,900})[h.r]*P)..d(-8613)
or D.pay and a.money(al)or d(-8614),dn and h.d<(D.need or 0)and a.F(d(-8615),D.need)or fP or aj or(dn or D.pay)and al>c.cash and dr(al)or nil}end
end
return e
end
ar.foe=function()return x5('e')end
ar.friend=function()return x5('f')end
s.dealsMore[#s.dealsMore+1]={{'0cz','0cz'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'26H','26H'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=function(e,g)
local b=a.st.ties
local h=g.lt and b and b[g.lt]if not h then return end
e[#e+1]={'s',a.cap(G(bO(h)))..' · '..c6(h,g)}e[#e+1]={'b',g.lt=='e'and d(-8616)or d(-8617),function()s.go(g.lt=='e'and'foe'or'friend')end}
end
function nq.words()local q=a.st
local b=q and q.ties
if not b then return nil end
local Q,dm,x,t,i3,ku={},a.ru,f4(b.f),b.e,gk('f'),gk('e')local r={x and i3 and i3.rel>=55 and{'26g','26g'},
t and ku and(t.st and{'26h','26h'}or{'26i','26i'})}
for j=1,2 do
if r[j]then
local bA={}bA[1]=aM(r[j],j==1 and i3 or ku);bA[2]=bA[1]Q[#Q+1]=bA
end
end
return Q[1]and Q or nil
end
end

end}
