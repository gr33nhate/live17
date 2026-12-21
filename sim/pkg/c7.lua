return{function()
do
local a=Sim
local d,s,E,w,J,am=a.L,a.U,a.Hero,a.Town,a.W,a.Scene
local G,ag,V,N,L,ai=a.T,a.F,a.clamp,math.max,math.min,a.rnd
local P=a.Story and a.Story.RATE or 40
local as=s.screens
local function W()return a.st.hero end
local function dx(k)return ai(100)<=k end
local p=E.q
local ak=a.data(1260,0,30,"|rank:01|part:02|med:03|ends:04|maim:05|kind:06|foe:07|style:08|inst:09|songk:0A|names:0B|ta:0C|tb:0D|hall:0E|good:0F|bad:0G|maimed:0H|pension_first:0I|army_call:0J|draft:0K|patrol:0L|ring_fix:0M|bd_fight:0N|bd_fan:0O|bd_crit:0P|bd_lost:0Q|bd_radio:0R|bd_twin:0S|bd_offer:0T|bd_yard:0U")local function cF()local q=a.st
local A=q.mil
if not A then A={dr=0,rw=0,rl=0,rr={0,0,0},rlast=-9,rch={},rwon=0};q.mil=A end
return A
end
local function nT()local q=a.st
local A=q and q.mil
local x=A and A.f
return x and x.war and q.hero and not q.hero.dead and x or nil
end
local function bv(z,k)a.Self.fame(z,k)end
local function cA(bz,...)if a.Press then a.Press.note('life',bz,0,...)else a.news(bz,0,...)end end
local function bO(cN,K,aN)if cN~='world'then K=L(K,N(0,a.st.towns[cN[1]][cN[2]]))end
if K>0 then a.pay(cN,'hero',K,aN)end
return K
end
local function dX(cN,K,aN)K=L(K,N(0,W().cash))if K>0 then a.pay('hero',cN,K,aN)end
return K
end
local function eV(a7)a7=a7 or J.natOf(E.town())for z,b in ipairs(a.st.towns)do if b.cap and(b.nat or 1)==a7 then return{z,'gov'}end end
return{1,'gov'}end
local function hJ(M)if a.Law then a.Law.crime(M,W().town,0);return true end end
local function ml(aF,nN)if a.st.min+aF>a.DAY then return d(-466)end
if nN and W().energy<nN+5 then return d(-7572)end
end
local function hA(aF,nN)a.st.min=a.st.min+aF
if nN then E.fx({energy=-nN})end
end
local function fd(z,i,bJ)local hf=a.Games and a.Games[z]if hf then return hf(i,bJ)end
bJ(V(i.base+ai(41)-21,0,100))end
local function aW(aH)return aH>=66 and d(-7573)or aH>=52 and d(-7574)or aH>=40 and d(-4267)or d(-4956)
end
local function tI(t,h,m,i,e)local o=i*2//3
t:polyline({h-i,m,h-o,m-e,h+o,m-e,h+i,m,h+o,m+e,h-o,m+e,h-i,m})end
local function nw(e,z,k)local y=V((e.pop[z]or 0)+k,0,1000)e.pop[z]=y>0 and y or nil
end
local function oa(e,k)for C,A in ipairs(e.m)do A.h=V(A.h+k,0,100)end end
local function an(b)local c=W()local z=c.town
a.Self.apply(b,{as={cash='_',pop='_',band='_',muz='_'}})if b.cash then
if b.cash>0 then bO({z,'folk'},b.cash*P,'scene')else dX({z,'biz'},-b.cash*P,'scene')end
end
local e=a.st.band
if e then
if b.pop then for f in pairs(e.pop)do nw(e,f,b.pop*10)end;nw(e,z,b.pop*10)end
if b.band then oa(e,b.band);e.tie=V(e.tie+b.band//2,0,100)end
if b.muz then e.sk=L(100,e.sk+b.muz)end
end
end
local jy={}a.Maim=jy
local c0=a.BodyParts
local aG={arm={'arms',2},leg={'legs',2},lame={'legs',1},blind={'eyes',3},deaf={'ears',2}}
local function zM(f)local A=aG[f]or f=='eye'and{'eyes',2}if A then return c0.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[f]return v and v[1]or a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f}end
local function ce(f)local c=W()if f=='eye'then return c0.get(c,'eyes')==2 and 1 or nil end
local A=aG[f]if not A then local b=c.traits;return b and b[f]or nil end
if c0.get(c,A[1])~=A[2]then return nil end
return c.aid and c.aid[A[1]]and 2 or 1
end
jy.has=ce
function jy.any()return c0.marked(W())end
function jy.unfit(bF)local c=W()if bF<3 then local aj=c0.able(c,'see');if aj then return aj end end
if bF==1 then local aj=c0.able(c,'heavy');if aj then return aj end end
end
local aJ
function jy.give(f,js,aN)local c,A=W(),cF()local b=c.traits
if not b then b={};c.traits=b end
local bJ
if f=='eye'then
local u=c0.get(c,'eyes')if u>=3 then return end
bJ=c0.set(c,'eyes',u>=2 and 3 or 2)
if u>=2 then f='blind'end
elseif aG[f]then bJ=c0.set(c,aG[f][1],aG[f][2])elseif not b[f]then b[f]=true;bJ=true end
if not bJ then return end
E.fx({health=-L(15,N(0,c.health-8)),mood=-25},js and'war'or'ill')if js then A.pen=N(A.pen or 0,w.wage(E.town(),420)*35//100)end
local bq=aG[f]and aG[f][1]or f=='eye'and'eyes'if bq then cA({'1sN','1sN'},c0.name(bq),c0.word(c,bq),aN and(G(aN)..' ')or'')else cA({'1sO','1sO'},a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f})end
if c.job and E.unfit(c.job.tier,a.st.towns[c.job.town],c.job.plot)then E.lose({'1sP','1sP'})end
if js and not nT()then aJ('maimed',{tr=f})end
return f
end
local function is(M,k)if a.Body and a.Body.hurt then return a.Body.hurt(M)end
E.fx({health=-L(k,N(0,W().health-6))},'war')end
local tG=E.unfit
function E.unfit(bF,b,bl)return jy.unfit(bF)or tG(bF,b,bl)end
E.CAUSE.war={'1sQ','1sQ'}local function BC(b,f)local c,A=W(),cF()local cL=w.wage(b,420)*(f=='blind'and 16 or 8)//5
local c3=f~='blind'and A.vet
local aS=(f=='arm'and d(-7579)or f=='leg'and d(-7580)or d(-7581))..(c3 and d(-7582)or a.money(cL))
local aj=ml(f=='blind'and 300 or 180)or not c3 and c.cash<cL and ag(d(-3978),a.money(cL))return{'b',aS,function()hA(f=='blind'and 300 or 180)if c3 then local i=eV();cL=L(cL,N(0,a.st.towns[i[1]].gov));if i[1]~=b.id then a.pay(i,{b.id,'gov'},cL,'care')end
else a.pay('hero',{b.id,'gov'},cL,'care')end
if f=='blind'then
if dx(a.year()>=1970 and 93 or 75)then
A.cat=nil
c0.set(c,'eyes',1,true)cA({'1sV','1sV'})a.note(d(-7584))
else a.note(d(-7585))end
return
end
c0.give(c,aG[f][1])a.note(f=='arm'and d(-7586)
or d(-7587))end,nil,aj or nil}end
local rF={420,560,900,1400,1900}local function gc(l)return ak:get('rank')[l]end
local function js()
local q,A=a.st,cF()local aZ=a.Press and a.Press.active('war',q.hero.town)if not aZ then return end
local r=A.w
if not r or r.at~=aZ.at or r.d0~=aZ.left+q.day//7 then
local fT=q.nn or 1
local i=J.natOf(q.towns[aZ.at]or E.town())r={at=aZ.at,d0=aZ.left+q.day//7,a=i,b=fT>1 and(i+a.hash(q.seed,aZ.at,q.day,89)%(fT-1))%fT+1 or 0,tilt=0}
A.w=r
end
return r
end
local function rW(a7)local r=js()return r and(r.b==0 or r.a==a7 or r.b==a7)and r or nil
end
local function sE(nb)local c,A=W(),cF()local r=nb and js()if r then r.called=true end
if A.f then
if nb and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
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
A.f={r=A.mil or c.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=nb and B or nil,nat=J.natOf(E.town()),town=c.town,war=nb or nil}c.army=true
cA(nb and{'1sh','1sh'}or{'1si','1si'})
if nb then s.home('front')end
return d(-7588)end
local function hS()cF().f=nil;W().army=nil end
local function gr()local c=W()c.health,c.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
local function CX(bs)local c,A=W(),cF()local x=A.f
if not x then return end
local kt=x.r>=4
local fi=bs>=78 and 3 or bs>=52 and 2 or bs>=28 and 1 or 0
local dE=kt and 0 or fi==0 and 3 or fi==1 and ai(2)or fi==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(kt and 5 or 1)+fi])}x.sum,x.n,x.q,x.at=x.sum+fi,x.n+1,ai(3),a.st.day+21
A.dr=L(100,A.dr+5+fi*2)E.fx({mood=-8})if not kt then
E.fx({health=-L(dE*14,N(0,c.health-12))},'war')if dE>=3 and dx(a.year()<1943 and 14 or 9)then
cA({'1sj','1sj'})return gr()end
if dx(dE>=3 and 55 or dE==2 and 14 or dE==1 and 3 or 0)then
local f=jy.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if f then F[#F+1]=d(-7598)..' '..G(zM(f))..d(-7599);x.home=true end
elseif dE>=3 then
F[#F+1]=d(-7600)is(ai(2)==1 and'cut'or'ribs',0)end
if fi>0 and dE<2 and dx(20)then x.med=N(x.med or 0,2)end
if dE>=3 and not x.home and ai(2)==1 then x.home=true end
elseif fi==0 and dx(5)then
cA({'1sn','1sn'})return gr()end
if fi==3 then x.med=N(x.med or 0,kt and 3 or 1)end
if fi>=2 and x.r~=3 and x.r~=5 and dx(fi==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-7602)..G(gc(x.r))..'.'
elseif fi==3 and x.r==3 and c.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-7603)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(fi*2-3)*(kt and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
local function BN()local A=cF()local x=A.f
local kt=x.r>=4
local cb=V(x.n-(A.dr>=45 and 1 or 0),1,3)fd(kt and'command'or'soldier',{id='front',lv=cb,hard=true,base=56+(kt and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-cb*6},CX)
end
local function ab()local c,A=W(),cF()local x=A.f
A.mil=N(A.mil or 0,x.r)bO(eV(x.nat),(30+x.r*15)*P,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=L(100,A.dr+4)bv(c.town,x.med*5)cA({'1sq','1sq'},gc(x.r),ak:get('med')[x.med])
else cA({'1sr','1sr'},gc(x.r))end
local B=x.job
local b=B and a.st.towns[B.town]local bd
if x.pro and not x.home and not jy.any()then
x.war,x.over,x.med=nil,nil,nil
bd=d(-7606)
else
hS()if x.pro then bd=d(-7607)end
if B and B.town==c.town and w.isOpen(b,B.plot)and not E.unfit(B.tier,b,B.plot)then
B.miss=0;c.job=B
bd=d(-7608)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for C,f in ipairs{'blind','leg','arm','eye'}do if ce(f)then A.seen1=true;aJ('maimed',{tr=f});break end end
end
a.save()s.home('hero')
if bd then a.note(bd)end
end
local function Ck()local c,A=W(),cF()local js=A.f.war
hS()A.mil=nil
cA({'1sv','1sv'})s.home('hero')if not js then
bv(c.town,-4)return a.note(d(-7503))
end
if dx(48+p(3)*6+p(6)*4)then
bv(c.town,-10)a.note(d(-7610))
else
if not hJ('desert')then bv(c.town,-20);c.traits=c.traits or{};c.traits.record=true end
a.note(d(-7611))end
end
local function CB(bs)local A=cF()local x=A.f
A.dr=L(100,A.dr+1+bs//34)
local n=bs>=70 and d(-7612)or bs>=35 and d(-7613)
or d(-7614)if x and bs>=60 and x.r<3 and A.dr>=x.r*30 and dx(15)then
x.r=x.r+1
n=n..' '..d(-7602)..G(gc(x.r))..'.'
end
a.note(n..' '..d(-7615)..A.dr..'.')end
local function F8(t,h,m,r,c)local H=m+c-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for f=0,2 do for u=0,3 do tI(t,h+316+f*44+u*5,m+38-u*9-f*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for f=0,3 do
local i=h+246+f*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for l=0,2 do for f=0,6 do tI(t,h+240+f*30+l%2*14,H-9-l*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for f=0,1 do
local i,e=h+136+f*52,H-22-f*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for f=1,22 do t:line(h+f*20,H+5,h+f*20-12,H+26)end
end
as.front=function(gn)local c,A=W(),cF()local x=A.f
if not x then return{{'h',d(-7616)},{'t',d(-7617)}}end
if gn then
return{{'h',x.war and d(-7618)or d(-7619)},
{'t',x.war and d(-7620)
or d(-7621)},{'b',x.war and d(-7622)or d(-7623),Ck},{'b',d(-1285),function()s.back()end}}end
local e={{'h',x.war and d(-7624)or d(-7616)},
{'s',d(-7625)..G(gc(x.r))..(x.war and d(-7626)..x.n-1 ..d(-7627)or d(-7628)..a.money(w.wage(E.town(),rF[x.r]))..d(-818))},{'img',190,F8}}if not x.war then
e[#e+1]={'t',d(-7629)}e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}
e[#e+1]={'b',d(-7632),function()hA(180,20);c.did.drill=a.st.day
fd('drill',{base=45+p(1)*5+p(2)*5+A.dr//4},CB)end,nil,c.did.drill==a.st.day and d(-468)or c.town~=x.town and d(-7633)or ml(180,20)or nil}
e[#e+1]={'b',d(-7502),function()s.go('front',true)end}return e
end
if x.over then
e[#e+1]={'t',x.home and d(-7634)
or d(-7635)}if x.med then e[#e+1]={'t',d(-7636)..G(ak:get('med')[x.med])..'.'}end
e[#e+1]={'b',d(-7637),ab}return e
end
local bh=x.at-a.st.day
e[#e+1]={'t',G(ak:get('part')[(x.n-1)*3+x.q])}e[#e+1]={'t',x.r>=4 and d(-7638)or d(-7639)}
e[#e+1]={'s',d(-7630)..c.health..d(-7631)..A.dr}e[#e+1]={'b',d(-7640),BN,nil,bh>0 and ag(d(-7641),bh)or nil}
e[#e+1]={'b',d(-7642),function()s.go('front',true)end}return e
end
local qh=s.go
function s.go(ah,cs)if nT()and ah~='front'and ah~='scene'and ah~='menu'and not s.bare[ah]then
local av=s.stack[#s.stack]
if av and av[1]=='front'then return end
ah,cs='front',nil
end
return qh(ah,cs)end
local Ei=a.Day.live
function a.Day.live(k,jn)local x=nT()if not x then
Ei(k,jn)if nT()then s.home('front')end
return
end
local q,c=a.st,a.st.hero
local Cg=q.day
for C=1,k do
if q.day>=x.at or x.over or c.dead then break end
c.food,c.ill=100,nil
if c.health<45 then c.health=45 end
E.night('ward')end
if c.dead then a.forget();s.home('dead');return end
a.save()a.note(ag(d(-7643),q.day-Cg))
end
local o2={{'sport dance',70,100,5,5,7},{'sport dance drink',50,80,8,5,3},{'drink',130,300,6,5,5}}local function xa(b,f)for cH in o2[f][1]:gmatch('%S+')do if w.has(b,cH)then return cH end end
end
local function yz(b,f,k)return N(3*P,w.wage(b,420)//5*(80+k*45)//100*o2[f][3]//100*(100+p(5)*4)//100)
end
local function yT(f,k)local l=o2[f]return 58+p(1)*l[4]+p(2)*l[5]//2+p(3)*l[6]+cF().dr//5-k*7-(f==3 and 3 or 0)end
local function E2(b,f)local c,A=W(),cF()if not xa(b,f)then return d(-7644)end
local v=5-(a.st.day-A.rlast)if v>0 then return d(-7645)..v..'.'end
if c0.able(W(),'fight')then return d(-7646)end
if c.ill then return d(-7647)end
if c.health<45 then return d(-7648)end
if c.energy<35 then return d(-7649)end
return ml(120)end
local function wO(b,f,m6)local c,A=W(),cF()local k=L(9,A.rr[f]+1)local az,cH=yz(b,f,k),xa(b,f)fd('fight',{kind=f,n=k,lv=2+k,base=yT(f,k)},function(bs)local fX,te=bs>=50,bs>=82 or bs<18
local gt={b.id,'folk'}
local n
hA(120,22);A.rlast=a.st.day
if f<3 then bv(b.id,fX and 3 or 1)end
A.dr=L(100,A.dr+(fX and 3 or 1))local to=L((100-bs)*26//100*o2[f][2]//100,N(0,c.health-6))E.fx({health=-to},'work')if fX then
A.rw=A.rw+1;A.rr[f]=L(9,A.rr[f]+1)local bW=bO(f==3 and gt or{b.id,cH=='drink'and'biz'or'gov'},az,'prize')+bO(gt,m6,'bet')
A.rwon=A.rwon+bW
E.fx({mood=12})n=(te and d(-7650)or d(-7651))..d(-7652)..a.money(bW)..'.'if k==9 and not A.rch[f]then
A.rch[f]=true
cA(f==3 and{'1tb','1tb'}or{'1tc','1tc'},ak:get('kind')[f][1])n=n..d(-7655)end
else
A.rl=A.rl+1
if A.rr[f]>0 and ai(2)==1 then A.rr[f]=A.rr[f]-1 end
dX(gt,m6,'bet')local bW=f<3 and bO({b.id,cH=='drink'and'biz'or'gov'},az*3//10,'prize')or 0
n=(te and d(-7656)or d(-7657))..(bW>0 and d(-7658)..a.money(bW)..'.'or'')
if te and dx(20+k*3+(f==3 and 20 or 0))then
is(({'ribs','head','arm'})[ai(3)],8)n=n..' '..d(-7659)end
end
if to>0 then n=n..d(-7660)..to..'.'end
if f==3 and dx(10-p(6)*2)then
if not hJ('fights')then dX({b.id,'gov'},20*P,'fine')end
n=n..d(-7661)end
cA({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[f][1],ak:get('foe')[k][1],fX and{'1tk','1tk'}or{'1tl','1tl'})
a.save()a.note(n)end)end
local wU={}as.ring=function()local c,A,b=W(),cF(),E.town()local e={{'h',d(-7664)},{'s',d(-7665)..A.rw..d(-7666)..A.rl..(A.rwon>0 and d(-7667)..a.money(A.rwon)or'')..d(-7631)..A.dr}}
for f=1,3 do
local k=L(9,A.rr[f]+1)local d5,dr,az=ak:get('kind')[f],ak:get('foe')[k],yz(b,f,k)local aw=wU[k*4+f]if not aw then aw={n=k,s=f+3,age=22+k*2};wU[k*4+f]=aw end
e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.72,aw)s.bold(h+88,m+2,G(d5[1])..(A.rch[f]and d(-7668)or d(-7669)..k..d(-7670)),20)
for j,aD in ipairs(s.wrap(G(d5[2]),16,356))do if j<3 then s.text(h+88,m+8+j*20,aD,16)end end
s.text(h+88,m+70,G(dr[1])..d(-7671).. 2+k..d(-7672)..a.money(az),16)end}local aj=E2(b,f)if aj then e[#e+1]={'s',aj}else
e[#e+1]={'s',a.cap(G(dr[2]))..'. '..d(-7673)..aW(yT(f,k))..'.'}local aK={'g',{d(-7674),function()wO(b,f,0)end}}local m6=L(c.cash,az*2)if m6>=2*P then aK[3]={d(-7675)..a.money(m6),function()wO(b,f,m6)end}end
e[#e+1]=aK
end
end
e[#e+1]={'s',d(-7676)}return e
end
local b_,bC,gn=1,nil,nil
local function kp()return a.st.band end
local function lu(e)local n,k=e.sk*50,0
for C,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then n=n+k*30//#e.m+e.tie*20 else n=n+e.sk*15 end
return V(n//1000,0,10)end
local function b3(e)local i,fv=0,0
for z,b in ipairs(a.st.towns)do
local g=w.pop(b)local r=g<150 and 1 or g<1500 and 2 or 3
i,fv=i+(e.pop[z]or 0)*r,fv+r
end
e.f=fv>0 and i//(fv*10)or 0
return e.f
end
local function yG(x)return x>=60 and d(-7677)or x>=35 and d(-7678)or x>=15 and d(-7679)or x>=4 and d(-7680)or d(-7681)
end
local function bM(n)return'«'..G(ak:get('ta')[n.a])..' '..G(ak:get('tb')[n.b])..'»'end
local function ar(e)local av
for C,n in ipairs(e.songs)do if not av or n.q*10+n.h>av.q*10+av.h then av=n end end
return av
end
local function C5(b,eh)if eh[5]==''then return 0 end
for cH in eh[5]:gmatch('%S+')do if w.has(b,cH)then return w.find(b,cH)[1]end end
end
local function wq(e,b,f,eh)local g=e.pop[b.id]or 0
local k=f==1 and eh[2]//2 or eh[2]*V(300+g*8//10-(f-2)*70,60,1000)//1000
if e.last[b.id]and a.st.day-e.last[b.id]<28 then k=k*45//100 end
return N(3,L(k,w.pop(b)//4))end
local function EH(e,b,f,eh)local c=W()if#e.songs<2 then return d(-7682)end
if e.last[b.id]and a.st.day-e.last[b.id]<3 then return d(-7683)end
if(e.pop[b.id]or 0)<eh[6]*10 then return d(-7684)..eh[6]..d(-7685)..(e.pop[b.id]or 0)//10 ..'.'end
if c.cash<eh[3]*P then return d(-7686)..a.money(eh[3]*P)..'.'end
if a.st.min>780 then return d(-7687)end
return ml(180,26)end
local function tO(e,b,f)local c=W()local eh=ak:get('hall')[f]local k,cb=wq(e,b,f,eh),lu(e)local av=ar(e)fd('gig',{hall=f,crowd=k,level=cb,base=34+cb*5+p(5)*3+(av and av.q or 0)},function(bs)
local Y,z=a.st.day,b.id
local ay=e.last[z]and Y-e.last[z]<28
dX({z,eh[8]},eh[3]*P,'rent')local bW=k*eh[4]*P//100*(f==1 and bs*16//10 or 40+bs*8//10)//100
local bZ=bO({z,'folk'},bW*10//(10+#e.m*2),'concert')local cB=bs*(6+f*4)//10*(ay and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bs<30 and 40 or 0)
hA(180,26)E.fx({mood=bs*22//100-10})nw(e,z,cB)if cB>0 then
for C,l in ipairs(J.roadsOf(z))do nw(e,l[1]==z and l[2]or l[1],cB*3//10)end
end
e.last[z],e.n,e.best=Y,e.n+1,N(e.best,k)oa(e,bs>50 and 6 or-4)e.sk=L(100,e.sk+2)for C,n in ipairs(e.songs)do n.h=L(100,n.h+n.q*bs//100*eh[7]//2)end
if cB>20 then bv(z,cB//30)end
local n=(bs>75 and d(-7688)or bs>50 and d(-7689)or bs>30 and d(-7690)or d(-7691))..'. '..G(ak:get(bs>50 and'good'or'bad')[ai(5)])..' '..d(-7692)..k..d(-7693)..a.money(bZ)..d(-7694)..(cB>=0 and'+'or'')..cB//10 ..d(-7695)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Y
local e2=0
for o,v in pairs(e.tour)do if Y-v>70 then e.tour[o]=nil else e2=e2+1 end end
if e2>=5 then
e.tour={}local pc=bO('world',(20+b3(e)*4)*P,'concert')for o in pairs(e.pop)do nw(e,o,50)end
cA({'1uG','1uG'})
n=n..' '..d(-7697)..a.money(pc)..d(-7698)end
b3(e)cA({'1uJ','1uJ'},eh[1],k,'+'..a.money(bZ))
a.save()a.note(n)end)end
local function EW(e)hA(120,14);e.reh=a.st.day
e.sk=L(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ai(4),0,100);oa(e,1)for C,A in ipairs(e.m)do if ai(3)==1 then A.sk=L(100,A.sk+1)end end
a.note(#e.m==0 and d(-7700)or d(-7701)..e.tie..'.')
end
local function pr(e,f)local c=W()hA(180,18);e.wr=a.st.day
local n={a=ai(10),b=ai(12),k=f,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(c.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=n
e.sk=L(100,e.sk+1)a.note(bM(n)..': '..(n.q>=9 and d(-7702)or n.q>=6 and d(-7703)or n.q>=4 and d(-7704)or d(-7705)))
end
local function EV(e,b)if a.year()<1900 then return d(-7706)end
if#e.songs<4 then return d(-7707)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-7708)..v..'.'end
if W().cash<60*P then return ag(d(-7709),a.money(60*P))end
if w.pop(b)<1500 then return d(-7710)end
end
local function mW(e,b)local n,K=ar(e),0
a.pay('hero',{b.id,'biz'},60*P,'record');e.rd=a.st.day
for C,h in ipairs(e.songs)do K=K+h.q end
e.recs[#e.recs+1]={a=n.a,b=n.b,q=K*5//#e.songs+lu(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cA({'1uV','1uV'})a.note(d(-7712)..bM(n)..d(-7713))
end
local function mP(e,b)local F,gy={},a.st.day//28
for f=1,3 do
local l=a.hash(a.st.seed,b.id*71+f*13,gy,31)local A={f=l%2==1,n=l//2%12+1,s=l//24%16+1,i=l//400%7+1,sk=15+l//2800%60,h=70,age=20+l//170000%30}local d4
for C,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then d4=true end end
if not d4 then F[#F+1]=A end
end
return F
end
local function bq(e,f)table.remove(e.m,f);e.tie=N(5,e.tie-10)end
local function dI(t,h,m,r,c)local e=kp()local da=h+r//2
t:rect(h,m,r,c);s.fill(h,m,r,4)for u=-1,1,2 do
local o=da+u*(r//2)t:polyline({o,m+4,o-u*92,m+4,o-u*84,m+44,o-u*60,m+82,o-u*34,m+96,o-u*50,m+126,o,m+126})
for f=1,6 do t:polyline({o-u*f*13,m+16,o-u*f*10,m+50,o-u*f*5,m+94})end
end
for f=0,7 do
local i=h+f*r//8
t:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
t:line(h+76,m+110,h+r-76,m+110)for f=0,10 do t:line(h+86+f*28,m+110,h+44+f*36,m+126)end
t:rect(h+26,m+126,r-52,12)local k=1+(e and#e.m or 0)for f=1,k do
local ct=da+(2*f-k-1)*34-27
if f==(k+1)//2 then a.Face.hero(t,ct,m+44,0.54)else a.Face.who(t,ct,m+44,0.54,e.m[f>(k+1)//2 and f-1 or f])end
end
for f=0,12 do
local i=h+20+f*34
tI(t,i,m+c-16,9,8);t:polyline({i-14,m+c,i-12,m+c-5,i+12,m+c-5,i+14,m+c})
end
end
local function FO(j)local n=ak:get('style')[j];return a.year()>=n[2]and a.year()<=n[3]end
as.band=function()local c,e,b=W(),kp(),E.town()local Y=a.st.day
if not e then
bC=bC or{n=1,s=1}return{{'h',d(-7714)},{'s',d(-7715)},{'img',176,dI},
{'t',d(-7716)},
{'b',d(-7717)..G(ak:get('names')[bC.n]),function()bC.n=bC.n%10+1 end},{'b',d(-7718)..a.lower(G(ak:get('style')[bC.s][1])),function()repeat bC.s=bC.s%8+1 until FO(bC.s)end},{'b',d(-7719),function()
a.st.band={nm=bC.n,st=bC.s,sk=8,m={},songs={},recs={},pop={},last={},tour={},tie=20,n=0,next=Y+20,reh=-1,best=0,f=0}cA({'1ue','1ue'},ak:get('names')[bC.n])bC=nil
end}}end
local bn=e.pop[b.id]or 0
local F={{'h','«'..G(ak:get('names')[e.nm])..'»'},{'s',yG(e.f)..d(-7721)..e.n},{'s',G(ak:get('style')[e.st][1])..d(-7722)..e.sk..(#e.m>0 and d(-7723)..e.tie or'')},{'bar',d(-7724),e.f},
{'s',(e.roy or 0)>0 and d(-7725)..a.money(e.roy)..d(-1477)or d(-7726)}}F[#F+1]=s.tabs({d(-7727),d(-7728),d(-7729),d(-7730)},b_,function(f)b_,gn=f,nil end)
local function aa(h)F[#F+1]=h end
if b_==1 then
aa({'img',176,dI})aa({'t',d(-7731)..bn//10 ..d(-7732)..(e.last[b.id]and Y-e.last[b.id]<28 and d(-7733)or d(-7734))})
for f=1,5 do
local eh=ak:get('hall')[f]if C5(b,eh)then
local aj=EH(e,b,f,eh)aa({'b',G(eh[1]),function()tO(e,b,f)end,d(-7735)..wq(e,b,f,eh)..(eh[3]>0 and d(-7736)..a.money(eh[3]*P)or''),aj or nil})end
end
aa({'b',d(-7737),function()EW(e)end,nil,e.reh==Y and d(-7738)or ml(120,14)or nil})elseif b_==2 then
local hv=J.roadsOf(b.id)
if#hv==0 then aa({'t',d(-7739)})end
for k,l in ipairs(hv)do
if k<=8 then
local z=l[1]==b.id and l[2]or l[1]local pO=not e.last[z]or Y-e.last[z]>=28
aa({'b',w.name(a.st.towns[z]),function()s.go('trip',z)end,d(-7740)..(e.pop[z]or 0)//10 ..(pO and''or d(-7741))})end
end
elseif b_==3 then
if#e.songs==0 then aa({'t',d(-7742)})
else
aa({'img',#e.songs*30,function(t,h,m)local jT=ak:get('songk')for f,n in ipairs(e.songs)do
local bm=m+(f-1)*30
s.text(h,bm+2,bM(n)..', '..G(jT[n.k]),16)for j=1,10 do if j<=n.q then s.fill(h+316+j*13,bm+4,9,12)else t:rect(h+316+j*13,bm+4,9,12)end end
end
end})end
local dQ=e.wr and 6-(Y-e.wr)or 0
local aj=dQ>0 and d(-7743)..dQ..'.'or ml(180,18)if aj then aa({'s',aj})else
local aK={'g'}for f=1,3 do aK[f+1]={d(-7744)..G(ak:get('songk')[f]),function()pr(e,f)end}end
aa(aK)end
aa({'b',ag(d(-7745),a.money(60*P)),function()mW(e,b)end,nil,EV(e,b)})aa({'s',d(-7746)})
else
local s7=ak:get('inst')local function aK(A,aS,a6)aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(s7[A.i])..' '..A.sk..d(-7747)..(a6 and''or d(-7748)..A.h),16)
end})aa({'b',aS,a6})end
for f,A in ipairs(e.m)do
aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(s7[A.i])..' '..A.sk..d(-7748)..A.h,16)s.btn(h+336,m+8,112,44,d(-7749),function()
s.ask(d(-7750),a.People.name(A)..d(-7751),d(-7749),function()bq(e,f);oa(e,-6)end)end)end})end
if#e.m<4 then
local O=mP(e,b)
aa({'s',#O>0 and d(-7752)or d(-7753)})for C,A in ipairs(O)do
aa({'img',64,function(t,h,m)a.Face.who(t,h,m,0.5,A)
s.bold(h+66,m+6,a.People.name(A),20)s.text(h+66,m+32,G(s7[A.i])..d(-7754)..A.sk..d(-7747),16)s.btn(h+336,m+8,112,44,d(-7755),function()if A.sk>35+e.f and A.sk>e.sk+25 then return a.note(d(-7756))end
e.m[#e.m+1]=A;e.tie=N(5,e.tie-12)a.note(a.People.name(A)..d(-7757))end)end})end
else aa({'s',d(-7758)})end
end
return F
end
local uM={'bd_fight:g','bd_fan','bd_crit','bd_lost','bd_radio:r','bd_twin:b','bd_offer:gb','bd_yard'}local function bb(i)return ak:get(i.k or'draft')end
local function aM(y,i)local n=G(y)if n:find('[{$]')then
local aw=i.m
local k=aw and a.People.name(aw)or i.tr and a.cap(G(zM(i.tr)))..d(-7599)or i.c and a.money(i.c)or''
n=n:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aw and aw.f and m or h end)n=n:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*P)end)end
return n
end
local Bc={go=function()return sE(true)end,quit=function()hS();cF().mil=nil end,
hide=function()local r=cF().w
if r then r.called=true end
if dx(45+p(6)*8+p(3)*4)then return end
hJ('dodge')return G(ak:get('draft').o[2].alt)..' '..sE(true)end,run=function()local r=js();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end,
fixtake=function(i)local A=cF()bO({W().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for f=1,3 do A.rr[f]=N(0,A.rr[f]-1)end
end,fixno=function()return not dx(33-p(6)*5)end,fixwin=function(i)local A=cF()A.rlast=a.st.day
if dx(38+p(1)*6+p(3)*4)then bO({W().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end,radio=function()local e=kp();return e~=nil and ai(10)<=lu(e)+2 end,letgo=function(i)local e=kp()for f,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then bq(e,f);break end end
end,}local function BF(i,j)
local D=bb(i).o[j]a.Self.deed(D.mark)local l=D.sp and Bc[D.sp](i)if type(l)=='string'then return l end
if l==false then
if D.fx2 then an(D.fx2)end
return aM(D.alt,i)end
if D[2]then an(D[2])end
return D[3]and aM(D[3],i)or nil
end
local function fp(j)return{function(i)return aM(bb(i).o[j][1],i)end,function(i)return BF(i,j)end,can=function(i)
local D=bb(i).o[j]if D[2]and D[2].cash and W().cash<-D[2].cash*P then return d(-226)end
if D.sp=='run'and(a.st.nn or 1)<2 then return d(-7759)end
end}end
local k6={fp(1),fp(2),fp(3)}local function ef(z,k)am.def(z,{t=function(i)return G(bb(i).t)end,x=function(i)return aM(bb(i).x,i)end,o={table.unpack(k6,1,k)}})end
ef('draft',3);ef('army1',1);ef('army2',2);ef('army3',3)
aJ=function(f,i)i=i or{}i.k=f
return am.push('army'..#ak:get(f).o,i)end
local function Gr(c,e)local Y=a.st.day
for o,y in pairs(e.pop)do
local k=y>50 and y*985//1000 or y-2
e.pop[o]=k>5 and k or nil
end
local x,K=b3(e),0
for f=#e.recs,1,-1 do
local l=e.recs[f]
K=K+l.q*(20+x*9)*l.w//400*P//100
l.w=l.w-1
if l.w<=0 then table.remove(e.recs,f)end
end
e.roy=K
if K>0 then bO('world',K,'record')end
for C,n in ipairs(e.songs)do n.h=N(0,n.h-1)end
if#e.m>0 then
local i7=999
for C,v in pairs(e.last)do i7=L(i7,Y-v)end
if i7>35 then oa(e,-4)end
for f=#e.m,1,-1 do
if e.m[f].h<=10 then
cA({'1vG','1vG'},a.People.pairs(e.m[f]))bq(e,f)end
end
end
if e.n>0 and Y>=e.next and not c.army and not c.jail and am.waiting()==0 then
e.next=Y+21+ai(21)local u=uM[ai(#uM)]local f,pL=u:match('^([%w_]+):?(%a*)$')if f~=e.sc and(#e.m>0 or not pL:find('g'))and(x>=8 or not pL:find('b'))and(a.year()>=1924 or pL~='r')then
e.sc=f
local A=e.m[1]and e.m[ai(#e.m)]aJ(f,pL:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
a.on('week',function()local q=a.st
local c=q.hero
if not c or c.dead then return end
local A=cF()local Y=q.day
local a7=J.natOf(E.town())if A.pen then
bO(eV(),A.pen,'pension')if not A.pen1 then A.pen1=true;aJ('pension_first')end
end
if E.age()>=65 and not ce('blind')and ai(4000)==1 then
A.cat=true
a.news({'1vH','1vH'},0)jy.give('blind')end
local x=A.f
if x then
bO(eV(x.nat),w.wage(q.towns[x.town]or E.town(),rF[x.r]),'army')
if not x.war and c.town~=x.town and J.natOf(E.town())~=x.nat then
hS()a.news({'1vI','1vI'},0)end
end
local r=rW(x and x.nat or a7)if r then
if x then
if not x.war and not x.call and am.waiting()==0 then x.call=true;aJ('army_call')end
elseif r.run then
if Y>=r.run then
r.run=nil
if a7~=r.side then
r.gone=true
a.news({'1vJ','1vJ'},0)
else hJ('dodge');aJ('patrol')end
end
elseif r.gone then
if a7==r.side and ai(3)==1 then r.gone=nil;hJ('dodge');aJ('patrol')end
elseif not r.called and c.sex~=2 and not c.jail and not c.mayor and E.age()>=18 and E.age()<=40 and am.waiting()==0 and ai(8)==1 then
am.push('draft',{})end
elseif A.w and not js()then
r,A.w=A.w,nil
local zE=r.tilt+a.hash(q.seed,r.at,r.d0,7)%41-20
local fX,gY=zE>=0 and r.a or r.b,zE>=0 and r.b or r.a
if r.b>0 then
local i,e=eV(gY),eV(fX)local K=N(0,q.towns[i[1]].gov)//20
if K>0 and i[1]~=e[1]then a.pay(i,e,K,'war')end
cA({'1vK','1vK'},J.NATIONS[(fX+q.seed)%#J.NATIONS+1])end
if x and x.war then x.over=true end
end
if A.rw>=3 and Y-A.rlast<=40 and not c.army and not c.jail and am.waiting()==0 and ai(9)==1 then
local K=L((15+A.rw*4)*P,N(0,E.town().folk//4))if K>0 then aJ('ring_fix',{c=K})end
end
local e=q.band
if e then Gr(c,e)end
end)a.on('begin',function()a.st.mil,a.st.band=nil,nil;b_,bC,gn=1,nil,nil end)s.dealsMore[#s.dealsMore+1]={{'1t0','1t0'},'front',function()return a.st.mil and a.st.mil.f~=nil end}
s.dealsMore[#s.dealsMore+1]={{'1tm','1tm'},'ring'}s.dealsMore[#s.dealsMore+1]={{'1uY','1uY'},'band'}s.spotMore[#s.spotMore+1]=function(e,b,j)if not w.isOpen(b,j)then return end
local e1=' '..(w.at(b,j).tags or'')..' 'local c=W()if e1:find(' heal1 ',1,true)or e1:find(' heal2 ',1,true)then c0.aids(e,b)end
if e1:find(' heal2 ',1,true)then
for C,f in ipairs{'arm','leg'}do if ce(f)==1 then e[#e+1]=BC(b,f)end end
end
if e1:find(' sport ',1,true)or e1:find(' dance ',1,true)or e1:find(' drink ',1,true)then
e[#e+1]={'b',d(-7765),s.link('ring')}
end
if e1:find(' dance ',1,true)or e1:find(' show ',1,true)or e1:find(' drink ',1,true)or e1:find(' coffee ',1,true)or e1:find(' sport ',1,true)then
local cO=kp()e[#e+1]={'b',cO and'«'..G(ak:get('names')[cO.nm])..'»: '..yG(cO.f)or d(-7766),function()b_=1;s.go('band')end}
end
if b.cap and e1:find(' office ',1,true)and not c.army then
local r=rW(J.natOf(b))e[#e+1]={'b',r and d(-7767)or d(-7768),function()
a.note(sE(r and true or false))end,r and''or a.money(w.wage(b,rF[cF().mil or 1]))..d(-818)}end
end
a.Army={front=nT,war=rW}end
do
local a=Sim
local d,w,E,s,T=a.L,a.Town,a.Hero,a.U,a.A
local V,N,a4=a.clamp,math.max,a.hash
local bg={}a.Rules=bg
local ey={{'drink',1900,0,1,0,1,-4,-3,-4,0,0,-10},{'smoke',1920,0,1,1,0,-1,-2,-3,0,-10,0},{'dry',1910,1950,1,0,-2,-10,-6,-8,0,0,30},
{'curfew',1900,0,0,0,2,-4,-5,-5,0,0,-40},{'sunday',1900,0,0,0,0,-3,1,2,0,0,0},{'vacc',1900,0,1,0,0,0,-2,-3,200,-50,0},{'lamps',1900,0,0,0,1,1,2,2,300,0,-25},{'meals',1920,0,1,0,0,0,3,3,400,0,0},{'casino',1900,0,0,0,-1,5,-1,-2,-150,0,20},{'vendors',1900,0,0,-1,0,3,1,2,0,0,5},
{'dogs',1900,0,0,1,0,0,0,-1,50,-5,0},{'quiet',1900,0,0,0,0,-2,1,1,0,0,0},}local he={}for f,u in ipairs(ey)do he[u[1]]=f end
local cM=a.data(1290,0,12,"|drink:01|smoke:02|dry:03|curfew:04|sunday:05|vacc:06|lamps:07|meals:08|casino:09|vendors:0A|dogs:0B|quiet:0C")local function bu(b,z)return b.rul and b.rul[z]end
local function gs(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
function bg.on(b,z)return bu(b,z)~=nil end
function bg.scales(b,v)if not b.rul then return end
for z in pairs(b.rul)do
local u=ey[he[z]]
if u then v.care,v.clean,v.safe=v.care+u[4],v.clean+u[5],v.safe+u[6]end
end
end
local An={trade=7,sick=11,crime=12}function bg.pct(b,bG)local k,mo=100,An[bG]if bG=='trade'and b.projects then k=k+a.Civic.localBonus(b,'econ')end
if not b.rul then return k end
for z in pairs(b.rul)do local u=ey[he[z]];if u then k=k+u[mo]end end
return N(10,k)end
local zN=a.Towns.trade
a.Towns.trade=function(b)return bg.pct(b,'trade')*(zN and zN(b)or 100)//100 end
local pk=T.can
function T.can(i,j,h)if i.tag=='drink'and a.st and a.st.hero and bu(E.town(),'dry')then return d(-7829),'other'end
return pk(i,j,h)end
local function r8(b,z,EQ)b.rul=b.rul or{}b.rul[z]=a.st.day
w.touch(b)if not EQ then
local r=cM:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],b.id,w.pair(b))else a.news(r[5],b.id,w.pair(b))end
end
end
local function mq(b,z)if b.rul then b.rul[z]=nil;if not next(b.rul)then b.rul=nil end end
w.touch(b)end
a.on('week',function()local q=a.st
if not q or not q.towns then return end
local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if b.rul then
local al,c7=0,0
for z,Y in pairs(b.rul)do
local u=ey[he[z]]if u then
al=al+u[10]local dJ=(q.day-Y)//7
c7=c7+(dJ<12 and u[8]or dJ<52 and u[8]//2 or 0)end
end
local K=w.pop(b)*(al<0 and-al or al)//100
if K>0 then
if al>0 then a.pay({b.id,'gov'},{b.id,'folk'},math.min(K,N(0,b.gov)),'rules')
else a.pay({b.id,'biz'},{b.id,'gov'},math.min(K,N(0,b.biz)),'rules')end
end
if X and X.c==b.id and c7~=0 then X.acc=(X.acc or 0)+c7 end
end
end
end)a.on('year',function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if not(X and X.c==b.id)and w.pop(b)>=60 then
local wD=m>=1919 and m<=1933 and a4(q.seed,b.nat or 1,9001)%3==0
if wD and not bu(b,'dry')then r8(b,'dry',not b.cap)elseif not wD and bu(b,'dry')then mq(b,'dry')end
local l=a4(q.seed,b.id,m,9002)%100
local u=ey[a4(q.seed,b.id,m,9003)%#ey+1]if l<8 and u[1]~='dry'and gs(u)and not bu(b,u[1])then r8(b,u[1],true)elseif l>=95 and b.rul then
for C,h4 in ipairs(ey)do local z=h4[1];if b.rul[z]and z~='dry'then mq(b,z);break end end
end
end
end
end)local function cW(b)
local F={}for C,u in ipairs(ey)do if bu(b,u[1])then F[#F+1]=a.lower(a.T(cM:get(u[1])[1]))end end
return F
end
s.screens.rules=function()local q,c=a.st,a.st.hero
local X=q.civ and q.civ.of
local b=X and q.towns[X.c]local e={{'h',d(-7830)}}
if not b or c.town~=b.id then e[2]={'t',d(-7831)};return e end
e[#e+1]={'t',d(-7832)}e[#e+1]={'s',a.F(d(-7833),X.appr,a.money(b.gov))}
for C,u in ipairs(ey)do
if gs(u)then
local z,r=u[1],cM:get(u[1])local Y=bu(b,z)e[#e+1]={'h',a.T(r[1])}e[#e+1]={'s',a.T(r[2])}e[#e+1]={'s',d(-7834)..a.T(r[3])}e[#e+1]={'s',d(-7835)..a.T(r[4])}local al=w.pop(b)*u[10]//100
if al~=0 then e[#e+1]={'r',al>0 and d(-7836)or d(-7837),a.money(al<0 and-al or al)..d(-1477)}end
local dQ=Y and q.day-Y<28 and d(-7838)
or X.rday==q.day and d(-7839)or nil
e[#e+1]={'b',Y and d(-7840)or d(-7841),function()X.rday=q.day
if Y then
mq(b,z)X.appr=V(X.appr+(u[9]>0 and-u[9]or-u[9]//2),0,100)
a.note(a.F(d(-7842),X.appr))else
r8(b,z)X.appr=V(X.appr+u[9],0,100)a.note(a.F(d(-7843),X.appr))
end
end,Y and d(-7844)or nil,dQ}end
end
return e
end
local tF=s.screens.office
s.screens.office=function()local e=tF()local X=a.st.civ and a.st.civ.of
if X and a.st.hero.town==X.c then table.insert(e,4,{'b',d(-7845),s.link('rules')})end
return e
end
local lg=s.screens.city
s.screens.city=function()local e=lg()local b=E.town()local k=cW(b)if k[1]then e[#e+1]={'s',d(-7846)..table.concat(k,', ')..'.'}end
return e
end
end
do
local a=Sim
local d,J,w,E,T,s,Q,a4,V=a.L,a.W,a.Town,a.Hero,a.A,a.U,a.Map,a.hash,a.clamp
local as,L,N=s.screens,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local bg={}a.Road=bg
local gT,b_=nil,1
E.CAUSE.road={'1wd','1wd'}
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return d(y)end
local function ci(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function aM(n)a.note(n);return false end
local function bu()local q=a.st
if gT and gT.st~=q then gT=nil end
local c=q and q.hero
if not c or c.dead then return end
if q.way and(c.jail or c.army)then q.way=nil end
return gT or q.way
end
local function fd(z,ez,bJ)local hf=a.Games
if hf and hf[z]then return hf[z](ez,bJ)end
bJ(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
function bg.wheels()local c=a.st.hero
local y=a.Things and a.Things.vehicle and a.Things.vehicle()or c.ride
if type(y)=='table'and(y.town==nil or y.town==c.town)then return y end
end
local hu=bg.wheels
local function ut(y)return y.name and G(y.name)or y.kind=='car'and d(-7848)or y.kind=='cart'and d(-7849)or d(-7850)end
local function j9(a7)local k4=a.Law;return k4 and k4.wanted and k4.wanted(a7)end
local u_=a.data(1302,18,18,nil)local AW={{'1yH','1yH'},{'1yI','1yI'},{'1yJ','1yJ'},{'1yK','1yK'},{'1yL','1yL'}}
local function dL(r,h)local q,c=a.st,a.st.hero
local n=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=L(c.cash,c.cash*h.rob//100+P)if k>0 then a.pay('hero',{c.town,'folk'},k,'road');n=' '..d(-7958)..a.money(k)..'.'end
end
local y=r.m=='ride'and hu()if y and h.k then y.cond=N(0,y.cond+h.k)end
if y and h.fix then q.min=L(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');n=n..' '..d(-7959)end
if c.health<3 then c.health=3 end
return n
end
local function FS(h)local n={}local function r(y,dp,du)if y and y~=0 then n[#n+1]=d(dp,du)..' '..(y>0 and'+'or'')..y end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then n[#n+1]=(h.c>0 and'+'or'')..a.money(h.c*P)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return n[1]and' ('..table.concat(n,', ')..')'or''
end
local function gX(r)return a.st.roads[r.r]end
local function dq(r)return gX(r)[5][r.i]end
local function fB(r)return r.d==1 and#gX(r)[5]or 1 end
local function n3(r)return J.owner(dq(r))==a.st.hero.town end
local function bh(r)return math.abs(fB(r)-r.i)+r.rest end
local function y4(r)local c=a.st.hero
local ae=J.route(c.town,r.to,'foot')local l=ae and ae.legs[1]if not l then return false end
for f,p in ipairs(a.st.roads)do if p==l then r.r=f end end
r.d=l[1]==c.town and 1 or-1
r.i=r.d==1 and 1 or#l[5]local bP=0
for C,p in ipairs(ae.legs)do bP=bP+p[3]end
r.rest=(bP-l[3])//J.KM
return true
end
local vA={per=0,add=0,fare=0,tire=0}local function rV(au,z)local c=a.st.hero
vA.id=z
for C,l in ipairs(J.roadsOf(c.town))do
if l[1]==au or l[2]==au then T.by.go.run(c,E.town(),nil,{to=au,mode=vA});return end
end
c.town=au;c.seen[au]=true
end
local function p7()Q.center,Q.sel,Q.big=E.town().cells[1],nil,false
Q.pin=Q.center
end
local vy={{'1yO','1yO'},{'1qj','1qj'},{'1yP','1yP'},{'1qd','1qd'},{'1yQ','1yQ'}}local vk,uJ,Az={100,110,115,130,120},{0,4,6,8,11},{140,230,270,290,380}
local function iG(r,j)local l=a4(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if l<6 then return 1 end
if a.winter()then return l<8 and 4 or l==8 and 5 or 3 end
return l<9 and 2 or 3
end
local function BB(r)local j,u=r.i+r.d,fB(r)local f,k=iG(r,j),0
while(u-j)*r.d>=0 and iG(r,j)==f do k=k+1;j=j+r.d end
return G(vy[f])..d(-7963)..N(1,k)..((u-j)*r.d>=0 and d(-7964)..G(vy[iG(r,j)])or d(-7965))end
local function jk(r,f)local dV=gX(r)[5][r.i+r.d]local d9=iG(r,r.i+r.d)local o=J.raw(dV)
local xi=o=='h'or o=='H'or o=='m'local y=r.m=='ride'and hu()if not y then
local aF=(xi and 100 or o=='f'and 85 or 75)*vk[d9]//100
local u=E.tire(d9==4 and 3 or 2,true)if f==2 then return aF*7//10,N(1,u*3//2),3+(xi and 4 or 0)+uJ[d9],0 end
return aF,u,d9==5 and 3 or 0,0
end
local jN=y.kind=='car'local aF=(y.mins or jN and 12 or 30)*(f==2 and 75 or f==3 and 130 or 100)//100*vk[d9]//100
local eZ=2+uJ[d9]//2
eZ=(f==2 and eZ*(80+Az[d9])//100 or f==3 and eZ*4//10 or eZ)+(y.cond<4 and 4 or 0)return aF,f==2 and 2 or 1,eZ,jN and(f==2 and 2 or 1)or 0
end
local function hk(r,aN)local q,c=a.st,a.st.hero
q.way=nil
local B=r.job
if B and c.town==B[5]then
local cE=r.road-B[2]local k=cE<=0 and B[1]or cE<=60 and B[1]//2 or 0
k=V(k,0,N(0,q.towns[B[4]].folk))if k>0 then a.pay({B[4],'folk'},'hero',k,'parcel')end
aN=(aN and aN..' 'or'')..(k==0 and d(-7966)or cE>0 and d(-7967)..a.money(k)..'.'or d(-7968)..a.money(k)..'.')
end
p7()a.save()s.home('place')if aN then a.note(aN)end
end
local function jp(a7,aL)local q,c=a.st,a.st.hero
q.way,gT=nil,nil
if c.town~=aL then rV(aL,'law')end
p7()s.home('place')a.note(d(-7969))
local k4=a.Law
local x=k4 and(k4.border or k4.arrest)if x then x(a7,aL)else
local eg=L(c.cash,50*P)if eg>0 then a.pay('hero',{aL,'gov'},eg,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'1yY','1yY'},0,J.natName(a7),a.money(eg))
end
a.save()end
function bg.start(A,au)local q,c=a.st,a.st.hero
if bu()or au==c.town then return false end
local y
if A=='ride'then
y=hu()if not y or y.cond<=0 then return aM(d(-7971))end
if y.kind=='boat'then return aM(d(-7972))end
local aj=a.Things and a.Things.unable and a.Things.unable()if aj then return aM(aj)end
end
local r={m=A,to=au,q=0,sp=1,road=0}if not y4(r)then return aM(d(-7973))end
q.way=r
local k=bh(r)if k>=4 then r.ask={k*10+a.rnd(2)*P,k*(y and(y.mins or y.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),c.town,au}end
s.home('way')return true
end
local function zP(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-7974))end
function bg.stop()local r=a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hu()
if n3(r)then hk(r)elseif r.m=='ride'and not(y and y.cond>0 and(y.kind~='car'or(y.fuel or 0)>0))then r.m='foot';a.note(d(-7975))else zP(r)end
end
function bg.go(f)local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local y
if r.m=='ride'then
y=hu()if not y or y.cond<=0 then return aM(d(-7976))end
if y.kind=='car'and(y.fuel or 0)<=0 then return aM(d(-7977))end
end
local dV=gX(r)[5][r.i+r.d]local fS,bS=J.nat(dq(r)),J.nat(dV)if fS~=bS and fS>0 and bS>0 and r.pass~=dV then r.ev='b';return true end
local aF,u,eZ,wZ=jk(r,f)if q.min+aF>a.DAY then return aM(d(-7978))end
if c.energy-u<5 then return aM(d(-7979))end
r.sp,r.ask=f,nil
r.road=r.road+aF;q.min=q.min+aF
c.energy=c.energy-u
E.fx({food=-(aF//40)})r.i=r.i+r.d
if y and wZ>0 then y.fuel=N(0,(y.fuel or 0)-wZ)end
local dG
if eZ>0 and a.rnd(100)<=eZ then
if y then
fd('drive',{v=y,pace=f},function(bs)if bs>=50 then return end
y.cond=N(0,y.cond-2)a.note(y.cond==0 and d(-7976)
or y.kind=='car'and d(-7980)or d(-7981))end)else E.fx({health=-3},'road');if c.health<3 then c.health=3 end;dG=d(-7982)end
end
if r.i==fB(r)then
local l=gX(r)local aL=r.d==1 and l[2]or l[1]if aL~=c.town then rV(aL,y and y.kind or'foot')end
if y and y.town then y.town=c.town end
if c.town==r.to or not y4(r)then hk(r,dG);return true end
dG=(dG and dG..' 'or'')..d(-7983)..w.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=y and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=y and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dG then a.note(dG)end
return true
end
local function zc(r)local o=J.raw(gX(r)[5][r.i+r.d])
local k=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-7984)or k>=42 and d(-7985)
or d(-7986)end
local function pd(r,f)local q,c=a.st,a.st.hero
local l=gX(r)local dV=l[5][r.i+r.d]local a7,bw=J.nat(dV),r.d==1 and l[2]or l[1]
if f==3 then return zP(r)end
r.ev=nil
if f==1 then
q.min=L(a.DAY-1,q.min+15)if j9(a7)then return jp(a7,bw)end
r.pass=dV
return a.note(a.F(d(-7987),J.natName(a7)))
end
q.min=L(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=zc(r)then
r.pass=dV
return a.note(d(-7988))
end
if j9(a7)then return jp(a7,bw)end
local eg=L(c.cash,5*P)if eg>0 then a.pay('hero',{bw,'gov'},eg,'fine')end
r.pass=dV
a.note(a.F(d(-7989),a.money(eg)))
end
function bg.answer(f)local r,c=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return pd(r,f)end
local D=u_:get(r.ev)[f+1]local h=D[2]if(h.c or 0)<0 and c.cash<-h.c*P then return aM(d(-7990))end
if(h.r or 0)<0 and c.stock<1 then return aM(d(-7991))end
local d3=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not d3 then h=D[5]end
r.ev=nil
a.note(G(d3 and D[3]or D[6])..dL(r,h)..FS(h))
end
function bg.rest()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aM(d(-7992))end
if c.energy>=96 and c.food>60 then return aM(d(-7993))end
local rX=c.food<70 and c.stock>0
if rX then c.stock=c.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=rX and 40 or 0,mood=1})a.note(rX and d(-7994)or d(-7995))
end
function bg.night()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hu()local n
if n3(r)and T.run(T.by.sleep_inn)then n=d(-7996)elseif y and y.kind=='car'then E.night('friend');n=d(-7997)
elseif c.things and c.things[7]then E.night('friend');n=d(-7998)else E.night('street');n=d(-7999)end
if c.dead then a.forget();s.home('dead');return end
r.q=L(r.q+2,6)if c.ill and c.ill.sev>=2 then n=d(-8000)end
a.save()a.note(n)end
function bg.service()
local c,y,b=a.st.hero,hu(),E.town()if not y then return end
local r=a.st.way
local aL=not r or n3(r)local zw=y.tank or 20
if y.kind=='car'and(y.fuel or 0)<zw then
if not aL then return aM(d(-8001))end
if c.cash<5*P then return aM(ci(d(-8002)))end
a.pay('hero',{b.id,'biz'},5*P,'fuel');y.fuel=zw
elseif y.cond>=9 then return aM(d(-8003))elseif c.things and(c.things[9]or 0)>0 then c.things[9]=c.things[9]>1 and c.things[9]-1 or nil;y.cond=L(10,y.cond+4)
elseif not aL then return aM(d(-8004))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P
if c.cash<k then return aM(d(-8005)..a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair');y.cond=L(10,y.cond+4)end
a.note(d(-8006))end
function bg.onward()local r=a.st.way
if not r then return end
for C=1,40 do
if not bg.go(r.sp)or a.st.way~=r or r.ev or a.said or n3(r)or iG(r,r.i+r.d)~=iG(r)then break end
end
end
local o1={}a.on('begin',function()o1={}end);a.on('load',function()o1={}end)local function cX(h_)local q=a.st
local a_=q.hero.town
local o=o1[h_ and 2 or 1]if o and o.from==a_ and o.st==q then return o end
o={from=a_,st=q,km={[a_]=0},prev={}}
local bP,bJ=o.km,{}while true do
local ad
for z=1,#q.towns do if bP[z]and not bJ[z]and(not ad or bP[z]<bP[ad])then ad=z end end
if not ad then break end
bJ[ad]=true
for C,l in ipairs(J.roadsOf(ad))do
if not h_ or l[4]==1 then
local bS=l[1]==ad and l[2]or l[1]local v=bP[ad]+l[3]
if not bP[bS]or v<bP[bS]then bP[bS]=v;o.prev[bS]=l end
end
end
end
o1[h_ and 2 or 1]=o
return o
end
local function xC(o,au)local F,ad={},au
while ad~=o.from do local l=o.prev[ad];table.insert(F,1,l);ad=l[1]==ad and l[2]or l[1]end
return F
end
local mc={{'bus','depot',{'1z7','1z7'},'bus',{'1z8','1z8'}},
{'train','station',{'1z9','1z9'},'train',{'1zA','1zA'}},{'ship','port',{'1zB','1zB'},'sea',{'1zC','1zC'}},{'air',nil,{'1zD','1zD'},'plane',{'1zE','1zE'}}}
local function q_(f,au)local q=a.st
local i,e=E.town(),q.towns[au]local bP,aF,c9,g5
if f==1 then
if a.year()<1928 or not(w.has(i,'bus')and w.has(e,'bus'))then return end
bP=cX().km[au]if not bP then return end
aF,c9,g5=bP*2+20,bP*3,6
elseif f==2 then
bP=cX(true).km[au]if not bP then return end
if not(w.has(i,'train')and w.has(e,'train'))then return 0,0,-1 end
aF,c9,g5=bP+30,bP*4,8
elseif f==3 then
if w.count(i,'port')==0 or w.count(e,'port')==0 then return end
bP=J.dist(i.cells[1],e.cells[1])*J.KM
aF,c9,g5=bP*3+40,bP*2,6
else
bP=J.dist(i.cells[1],e.cells[1])*J.KM
if a.year()<1938 or bP<40 or w.pop(i)<1500 or w.pop(e)<1500 then return end
aF,c9,g5=bP//4+45,N(18*P,bP*8),5
end
local k=a4(q.seed,q.day,i.id*32+au,f)%g5
local c3=f==2 and a.Trade.pass(i.id,au)
return c3 and 0 or a.Living.fare(a.px(N(3*P,c9))),aF,f==2 and k+1 or k
end
bg.ticket=q_
local function Fm(b,M)local dA=M and a.K.by[M]for j=1,#b.plots do
local g=b.plots[j]if dA and w.kindOf(g)==dA and w.isOpen(b,j)then
local D=w.ownerOf(g)
return D==2 and'hero'or{b.id,D==1 and'gov'or'biz'}end
end
return{b.id,'gov'}end
local function uo(au,aF,gI,z,lD,fN)local q,c=a.st,a.st.hero
local a_,n7=c.town,q.min
local a7,db,k=J.natOf(E.town()),nil,1
if fN then
for C,l in ipairs(fN)do
local bS=l[1]==c.town and l[2]or l[1]local qd=J.natOf(q.towns[bS])rV(bS,z)k=k+#l[5]-1
if qd~=a7 and j9(qd)then db=qd;break end
a7=qd
end
else
c.town=au;c.seen[au]=true
k=J.dist(q.towns[a_].cells[1],q.towns[au].cells[1])+1
if J.natOf(q.towns[au])~=a7 and j9(J.natOf(q.towns[au]))then db=J.natOf(q.towns[au])end
end
c.energy=N(0,c.energy-gI)E.fx({food=-(aF//40)})if n7+aF>a.DAY then
E.night('inn')if c.dead then a.forget();s.home('dead');return end
q.min=V(n7+aF-a.DAY,0,a.DAY-60)else q.min=n7+aF end
if db then return jp(db,c.town)end
p7()
if k>=3 then gT={st=q,m=lD,legs=fN,from=a_,to=c.town,n=k,at=1,step=(k+13)//14,t0=n7,t1=n7+aF,nat=J.natOf(q.towns[a_])}end
a.save()s.home('place')if c.prom then a.Secret.arrival()end
a.note(a.F(d(-674),w.name(E.town()),a.span(aF)))
end
function bg.travel(au,aF,gI,lD)if bu()or not cX().km[au]or au==a.st.hero.town then return false end
uo(au,aF,gI or 0,lD or'bus',lD or'bus',xC(cX(),au))return true
end
function bg.buy(f,au)local q,c=a.st,a.st.hero
if bu()then return end
local c9,aF,g5=q_(f,au)
if not c9 or g5<=0 then return aM(d(-8015))end
local jg=q.min+aF>a.DAY
if jg and(f==4 or aF>a.DAY)then return aM(d(-672))end
if jg then c9=c9+4*P end
if c.cash<c9 then return aM(d(-8016))end
local gI=E.tire(V(aF//60,2,16))if c.energy<gI then return aM(d(-673))end
if f==4 and a.rnd(100)<=10 then
q.min=L(a.DAY-1,q.min+60)return aM(d(-8017))end
local bi=Fm(E.town(),mc[f][2])if bi~='hero'then a.pay('hero',bi,c9,'fare')end
uo(au,aF,gI,mc[f][1],mc[f][4],f<=2 and xC(cX(f==2),au)or nil)end
local function gw(au)local q,b=a.st,E.town()local hv=J.roadsOf(b.id)if#hv==0 then return false,d(-8018)end
if q.min>=900 then return false,d(-8019)end
local m=a.year()local eq=V((m<1925 and 18 or m<1950 and 34 or m<1990 and 52 or 36)+L(3,#hv)*10+E.q(5)*6,5,85)local l=a4(q.seed,q.day*16+q.min//60,b.id,911)
if l%100>=eq then return false,d(-8020),nil,eq end
local ae=au and au~=b.id and J.route(b.id,au,'foot')local br=ae and ae.legs[1]or hv[l//100%#hv+1]
local jQ=br[1]==b.id and br[2]or br[1]return true,d(-8021)..w.name(q.towns[jQ]),br,eq
end
function bg.lift(au)local q,c=a.st,a.st.hero
if bu()then return end
local ac,C,br=gw(au)if not ac then return end
local aF=br[3]*(a.year()<1925 and 6 or 2)+10
if q.min+aF>a.DAY then return aM(d(-672))end
uo(br[1]==c.town and br[2]or br[1],aF,E.tire(N(1,br[3]//10)),'cart','lorry',{br})
end
local function CO(x,f)local q=a.st
if x.legs then
local ad,k=x.from,f-1
for C,l in ipairs(x.legs)do
local g=l[5]local w_=l[1]==ad
if k<=#g-1 then return w_ and g[1+k]or g[#g-k]end
k=k-(#g-1);ad=w_ and l[2]or l[1]end
return q.towns[x.to].cells[1]end
local b2,aV=J.xy(q.towns[x.from].cells[1])
local cS,cT=J.xy(q.towns[x.to].cells[1])local v=x.n-1
return J.idx((b2*(v-f+1)+cS*(f-1)+v//2)//v,(aV*(v-f+1)+cT*(f-1)+v//2)//v)end
local function dS()gT=nil
p7()s.home('place')end
function bg.tick()local x=gT
if not x then return end
x.at=x.at+x.step
if x.at>=x.n then dS()end
end
local function ib(x)if x.wait or x.hand then return end
local ac,l,u=pcall(function()return ctx:after(450,function()x.wait=nil
local av=s.stack[#s.stack]if gT~=x or not av or av[1]~='way'then return end
bg.tick();s.redraw()end)end)
if ac and l~=false and not u then x.wait=true else x.hand=true end
end
local function qo(t,f)local aK=0
for m=100,410,f==3 and 22 or 40 do
aK=aK+1
for h=14+aK*23%46,466,(f==3 or f==4)and 116 or 58 do
if f==2 then t:line(h,m,h-6,m+13)elseif f==3 then t:line(h,m,L(474,h+70),m)
elseif f==4 then t:line(h-4,m,h+4,m);t:line(h,m-4,h,m+4)else t:polyline({h-5,m+3,h,m-4,h+5,m+3,h-5,m+3})end
end
end
end
local function cQ(F,n,fR)for C,O in ipairs(s.wrap(n,16,448))do if#F<fR then F[#F+1]=O end end
end
local A7={{'1zM','1zM'},{'1zN','1zN'},{'1zO','1zO'},{'1zP','1zP'},
{'1zQ','1zQ'},{'1zR','1zR'},{'1zS','1zS'},
{'1zT','1zT'},{'1zU','1zU'},{'1zV','1zV'}}
local function jj(t)local q,c,r,x=a.st,a.st.hero,a.st.way,gT
local o=x and CO(x,L(x.at,x.n))or dq(r)Q.big,Q.center,Q.pin=false,o,o
Q.draw(t)local y=not x and r.m=='ride'and hu()local lD=x and x.m or y and(y.kind=='car'and'call'or'lorry')if lD then
for C,p in ipairs(Q.cells or{})do
if p[3]==o then
local h,m,av=V(p[1],34,446),p[2],J.owner(o)and 46 or 22
s.paper(h-30,m-av,60,av+16);t:rect(h-30,m-av,60,av+16);t:rect(h-29,m-av+1,58,av+14)Q.pic(t,lD,h,m-2)end
end
end
if r and not x and iG(r)>1 then qo(t,iG(r))end
s.paper(0,428,480,277);s.fill(0,428,480,3)if x then
local bq=(L(x.at,x.n)-1)*100//(x.n-1)local Dh=(x.t0+(x.t1-x.t0)*bq//100)//60%16+6
s.bold(16,436,w.name(q.towns[x.from])..' - '..w.name(q.towns[x.to]),20)s.text(16,462,d(-8032)..string.format('%02d:00',Dh),16)
t:rect(16,486,448,16)if bq>0 then s.fill(19,489,442*bq//100,10)end
local f=x.m=='plane'and 5 or x.m=='sea'and 8 or 1
local n=G(A7[f+bq*(f==1 and 4 or 3)//101])local a7=J.nat(o)if a7>0 and a7~=x.nat then n=a.F(d(-8033),J.natName(a7))end
local F={}cQ(F,n,3)for k=1,#F do s.text(16,512+(k-1)*22,F[k],16)end
if x.hand then s.btn(8,600,464,44,d(-8034),bg.tick)else ib(x)end
s.btn(8,652,464,44,d(-8035),dS)return
end
local jN=y and y.kind=='car'
local k=bh(r)s.bold(16,434,(y and ut(y)..': 'or d(-8036))..w.name(q.towns[r.to]),17)local n=d(-8037)..k..' · '..k*J.KM..d(-8038)s.text(464-s.width(n,15),436,n,15)s.text(16,455,y and(jN and d(-8039)..' '..(y.fuel or 0)..'/'..(y.tank or 20)..' · 'or'')..d(-6029)..' '..y.cond..'/10'
or d(-8040)..c.stock..' · '..(c.things and c.things[7]and d(-8041)or d(-8042)),15)t:line(14,474,466,474)local F={}if r.ev then
local u=r.ev~='b'and u_:get(r.ev)local ga={}if u then
n=G(u[1])
for f=1,2 do ga[f]={ci(G(u[f+1][1])),f}end
else
local a7=J.nat(gX(r)[5][r.i+r.d])local C,lW=zc(r)n=a.F(d(-8043),J.natName(a7))
..(j9(a7)and' '..d(-8044)or'')..(y and''or' '..lW)ga[1]={d(-8045),1}if not y then ga[2]={d(-8046),2}end
ga[#ga+1]={d(-8047),3}end
cQ(F,n,#ga==2 and 6 or 4)for f=1,#F do s.text(16,479+(f-1)*20,F[f],16)end
for f,D in ipairs(ga)do s.btn(8,700-(#ga-f+1)*48,464,42,D[1],function()bg.answer(D[2])end)end
return
end
if a.said then cQ(F,a.said,4)end
local dV=gX(r)[5][r.i+r.d]if#F<3 then
cQ(F,d(-8048)..BB(r)..'.',4)local i={}local ks=J.raw(dV)if ks=='m'then i[#i+1]=d(-8049)elseif ks=='h'or ks=='H'then i[#i+1]=d(-8050)end
if ks=='f'or ks=='H'then i[#i+1]=d(-8051)end
if J.river(o,dV)then i[#i+1]=d(-8052)end
i[#i+1]=d(-8053)if J.nat(dV)~=J.nat(o)and r.pass~=dV then i[#i+1]=d(-8054)end
if q.min>=840 then i[#i+1]=d(-8055)end
if J.owner(dV)then i[#i+1]=w.name(q.towns[J.owner(dV)])end
cQ(F,d(-8056)..table.concat(i,', ')..'.',4)end
local B=r.job
if B then
local A=B[2]-r.road
cQ(F,A>=0 and d(-8057)..a.span(A)..d(-8058)or d(-8059)..-A,4)
elseif r.ask then cQ(F,d(-8060)..G(AW[r.ask[3]])..'.',4)end
for f=1,#F do s.text(16,477+(f-1)*18,F[f],16)end
local fq=y and{3,1,2}or{1,2}local bj=y and 152 or 230
for p,f in ipairs(fq)do
local h=8+(p-1)*(bj+4)local aF,u,eZ=jk(r,f)
s.round(h,552,bj,54);s.foot(h,552,bj,54)s.mid(h,bj,554,f==2 and d(-8061)or f==3 and d(-8062)or y and d(-8063)or d(-8064),17,true)s.mid(h,bj,573,a.span(aF)..d(-8065)..u,15)s.mid(h,bj,589,eZ==0 and d(-8066)or eZ<=4 and d(-8067)or eZ<=10 and d(-8068)or d(-8069),15)
s.hit(h,552,bj,54,function()bg.go(f)end)end
local aA={{d(-8070),bg.rest},{d(-8071),bg.night}}if y then aA[3]={jN and(y.fuel or 0)<(y.tank or 20)and d(-8072)or d(-1523),bg.service}end
aA[#aA+1]={y and d(-8073)or d(-8074),bg.onward}
local dR=(468-#aA*4)//#aA
for f,e in ipairs(aA)do s.btn(8+(f-1)*(dR+4),614,dR,38,e[1],e[2])end
local il=r.m=='ride'and not(y and y.cond>0 and(not jN or(y.fuel or 0)>0))local D4=r.ask and 206 or 416
s.btn(8,658,D4,40,n3(r)and d(-8075)..w.name(E.town())or il and d(-8076)or d(-8047),bg.stop)
if r.ask then s.btn(218,658,206,40,d(-8077)..a.money(r.ask[1]),function()r.job,r.ask=r.ask,nil end)end
s.btn(428,658,44,40,'?',s.link('roadrules'))end
as.way=function()if bu()then return{{'img',0,jj}}end
return{{'h',d(-7728)},{'b',d(-1055),function()s.home('place')end}}
end
as.roadrules=function()return{{'h',d(-7728)},{'t',d(-8078)},{'t',d(-8079)},
{'t',d(-8080)},{'t',d(-8081)}}
end
as.trip=function(au)local q,c,b=a.st,a.st.hero,E.town()local hl=q.towns[au]local e={{'h',a.F(d(-8082),w.name(hl))}}if bu()then e[2]={'t',d(-8083)};return e end
if au==b.id then e[2]={'t',d(-8084)};return e end
local ae=J.route(b.id,au,'foot')local q5,bP,ad={},0,b.id
for C,l in ipairs(ae and ae.legs or{})do
ad=l[1]==ad and l[2]or l[1]bP=bP+l[3]if ad~=au then q5[#q5+1]=w.name(q.towns[ad])end
end
local a7=J.natOf(hl)e[#e+1]={'t',a.F(d(-8085),a.cap(w.class(hl)),w.pop(hl),J.natName(a7),bP)
..(#q5>0 and' '..a.F(d(-8086),table.concat(q5,', '))or'')..(a7~=J.natOf(b)and' '..d(-8087)..(j9(a7)and' '..d(-8088)or'')or'')}
e[#e+1]={'b',d(-8089),function()bg.start('foot',au)end,a.span(bP*15),not ae and d(-670)or nil}local y=hu()if y then e[#e+1]={'b',d(-8090)..ut(y),function()bg.start('ride',au)end,nil,not ae and d(-670)or nil}end
e[#e+1]=s.tabs({d(-8091),d(-8092),d(-8093)},b_,function(f)b_=f end)if b_==1 then
local de
for f=1,4 do
local c9,aF,g5=q_(f,au)if c9 then
de=true
if g5<0 then e[#e+1]={'b',d(-8094),nil,nil,d(-8095)}
else
local jg=q.min+aF>a.DAY
e[#e+1]={'b',G(mc[f][3])..' · '..(jg and d(-8096)or G(mc[f][5])),function()bg.buy(f,au)end,a.money(c9+(jg and 4*P or 0)),g5==0 and d(-8097)or nil}e[#e+1]={'s',d(-8098)..a.span(aF)..(jg and d(-8099)or'')..(g5>0 and' · '..d(-8100)..g5 or'')}
end
end
end
if not de then e[#e+1]={'t',d(-8101)}end
e[#e+1]={'s',d(-8102)}
e[#e+1]={'b',d(-8103),s.link('tickets')}elseif b_==2 then
if y then
local jN=y.kind=='car'e[#e+1]={'t',ut(y)..': '..d(-4047)..y.cond..'/10'..(jN and d(-8104)..(y.fuel or 0)..'/'..(y.tank or 20)or'')}
if jN and(y.fuel or 0)<(y.tank or 20)then e[#e+1]={'b',ci(d(-8105)),bg.service}elseif y.cond<9 then e[#e+1]={'b',d(-4049)..a.money(a.Things and a.Things.fixCost and a.Things.fixCost()or 14*P),bg.service}end
else e[#e+1]={'t',d(-4055)}end
if as.cars then e[#e+1]={'b',d(-8106),s.link('cars')}end
else
local ac,dG,br,eq=gw(au)e[#e+1]={'t',dG}if eq then e[#e+1]={'s',eq>=55 and d(-8107)or eq>=35 and d(-8108)or d(-8109)}end
if ac then e[#e+1]={'b',d(-8110)..w.name(q.towns[br[1]==b.id and br[2]or br[1]]),function()bg.lift(au)end,a.span(br[3]*(a.year()<1925 and 6 or 2)+10)}end
e[#e+1]={'b',d(-8111),function()
if q.min+60>=a.DAY then return aM(d(-8019))end
q.min=q.min+60;c.energy=N(0,c.energy-3)end}end
return e
end
as.tickets=function()local q,b=a.st,E.town()
local e={{'h',d(-8112)}}local cp={}for z=1,#q.towns do
if z~=b.id then
local ar,nz,mj
for f=1,4 do
local c9,aF,g5=q_(f,z)if c9 and g5>=0 and(not ar or c9<ar)then ar,nz,mj=c9,f,aF end
end
if ar then cp[#cp+1]={z,ar,nz,mj}end
end
end
table.sort(cp,function(h,m)if h[2]~=m[2]then return h[2]<m[2]end return h[1]<m[1]end)if#cp==0 then e[2]={'t',d(-8113)}end
for C,l in ipairs(cp)do
local p=q.towns[l[1]]e[#e+1]={'b',w.name(p),function()b_=1
s.back()local av=s.stack[#s.stack]if av[1]=='trip'then av[2]=l[1]else s.go('trip',l[1])end
end,d(-830)..a.money(l[2])}e[#e+1]={'s',G(mc[l[3]][3])..' · ~'..a.span(l[4])..' · '..J.natName(J.natOf(p))}
end
return e
end
local ab=s.home
function s.home(ah,cs)if bu()and not s.bare[ah or'town']then ah,cs='way',nil end
return ab(ah,cs)end
local cx=a.Day.live
function a.Day.live(k,jn)if gT then if gT.st==a.st then return dS()end gT=nil end
if bu()then return bg.night()end
return cx(k,jn)end
a.on('begin',function()gT=nil;if a.st then a.st.way=nil end end)end
do
local a=Sim
local d,s,w,E,af,_,am,J=a.L,a.U,a.Town,a.Hero,a.K,a.People,a.Scene,a.W
local as,V,L,N=s.screens,a.clamp,math.min,math.max
local P=a.Story and a.Story.RATE or 40
local nu={}a.Ties=nu
local function G(y)if type(y)=='table'then return d(y[1],y[2])end return y end
local function ai(k)return a.rnd(k)end
local function W()return a.st.hero end
local function Y()return a.st.day end
local ak=a.data(1320,48,48,nil)local function kX()
local q=a.st
local b=q.ties
if not b then b={d0=q.hero.day0,en=q.day+90+ai(160),fn=q.day+20+ai(70)};q.ties=b end
return b
end
local function gh(f)for C,g in ipairs(W().pp)do if g.lt==f then return g end end end
local function f2(h)return h and not h.st and h end
local function o5(h)return a.year()-h.by end
local function bM(h)return ak:get(1)[h.p or h.k][h.r]end
local function cA(bz,g,h)local i,e=_.pairs(g);a.Press.note('life',bz,0,i,e,h)end
local function bd(h,bz)local ho=h.hist;ho[#ho+1]={a.year(),bz[1],bz[2]};if#ho>6 then table.remove(ho,1)end end
local function qV(b,dA)local l,k,bC=ai(100000),0,0
for j=1,#b.plots do
if w.isOpen(b,j)then
local f,g=w.at(b,j)if dA=='home'and f.cap>0 and w.numOf(g)>0 or dA=='work'and f.jobs>0 or dA:find(' '..f.id..' ',1,true)then
k=k+1
if a.hash(l,k)%k==0 then bC=j end
end
end
end
return bC
end
local function S(g,jM)local r=qV(a.st.towns[g.town],ak:get(48)[jM]or'work');if r>0 then g.work=r end end
local function ei(i,h0,DI,jM)local b=E.town()local g={f=i.f,n=i.n,s=i.s,age=i.age or 30,town=b.id,rel=h0,met=Y(),last=Y(),lent=0,home=qV(b,'home'),work=qV(b,'work'),lt=DI}
S(g,jM)return _.add(g,true)end
local function mq(g)local lE=W().pp;for j=#lE,1,-1 do if lE[j]==g then table.remove(lE,j)end end end
local function eA()local b=E.town()for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then return j,af.list[g&63]end
end
end
local function yb()local c=W();return c.home and c.home.own and c.home.town==c.town and c.home.plot end
local dC=E.boss
local function mi(dx,dO)return N(dO,L(W().cash//P*dx//100,50000))*P end
local nD=a.People.cases
local function aM(y,i,n,f)
local gH=G(y)if gH:find('{',1,true)then
local ah=_.name(i)local t,bi=nD(ah:match('^%S+'),i.f)local A=i.m
A=type(A)=='number'and a.money(A)or G(A)or''gH=gH:gsub('{(%a)}',{n=ah,g=t,v=bi,m=A,s=a.money(n or 0),k=tostring(f or 0)}):gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')
end
return a.Story.sums((gH:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')))end
local function aW(p,u)local k=p[1]+((p[2]or 0)>0 and(E.q(p[2])+5)*p[3]or 0)+((p[4]or 0)>0 and(E.q(p[4])+5)*p[5]or 0)if u then k=k-((p[6]or 0)>0 and u.h//p[6]or 0)+((p[7]or 0)>0 and u.d//p[7]or 0)-(p[8]or 0)*u.r end
return V(k,5,92)end
local function cN(ah,i)local c=W()return ah=='world'and'world'or ah=='boss'and dC()or{ah=='pal'and i.c or c.town,ah=='pal'and'folk'or ah=='boss'and'biz'or ah}end
local function bO(bi,k)if bi~='world'and a.st.towns[bi[1]][bi[2]]<k then if bi[2]=='folk'then bi='world'else k=N(0,a.st.towns[bi[1]][bi[2]])end end
if k>0 then a.pay(bi,'hero',k,'tie')end
return k
end
local function qX(D,i)if D.n then return D.n*P end
if D.b then return mi(D.b[1],D.b[2])end
if D.wk then local C,az=dC();return(az or 400)*D.wk//100 end
return(i.v or 0)*(D.k or 100)//100
end
local function dt(k)return a.F(d(-256),a.money(k))end
local function bv(k)a.Self.fame(W().town,k)end
local function xc(u,k)u.h=V(u.h+k,0,100);return k<0 and d(-8560)or d(-8561)end
local function cK(g,k)g.rel=V(g.rel+(k>0 and g.rel>60 and N(1,k*(105-g.rel)//45)or k),0,100)
if k>0 then g.last=Y()end
return k>=8 and d(-8562)or k<=-8 and d(-8563)or nil
end
local pa,yl,pC,pD
local function dL(D,i,nR)local c,b,q=W(),kX(),a.st
local u,x,A,o,r=f2(b.e),b.f,q.mon,q.civ,D.w
local n=qX(D,i)if D.pay and c.cash<n then a.note(dt(n));return false end
local h=(not D.q or ai(100)<=aW(D.q,u))and(not D.ch or ai(100)<=D.ch)and(not D.dn or u and u.d>=D.dn)and(not r or r=='dirty'and(c.traits and c.traits.record and ai(3)==1 or q.law and q.law.cs[1])
or r=='sound'and eA()and w.condOf(E.town().plots[eA()])>=7
or r=='took'and(A and(A.took or 0)>0 or o and o.of and(o.of.took or 0)>0)or r=='afford'and c.cash>=n)and D or D.no or{}if h~=D then n=qX(h,i)end
local F,f,g,B={},nil,i.lt and gh(i.lt),c.job
local function aa(y)if y then F[#F+1]=y end end
if h.act then
local l,aN=nu.act(h.act,h,i,n,u,x,g)if l==false then a.note(aN);return false end
if math.type(l)=='integer'then n=l else aa(l)end
end
if h.pay then a.pay('hero',cN(h.pay,i),n,'tie')end
if h.lose then n=L(n,c.cash);if n>0 then a.pay('hero',cN(h.lose,i),n,'tie')end end
if h.get then n=bO(cN(h.get,i),n)end
a.Self.apply(h,{as={hp='health',st='stress',en='energy',cash='_',case='_',raise='_',cond='_',trust='_',stats='_'},floor=8})if h.cut and B then local C,az=dC();B.plus=(B.plus or 0)-az*h.cut//100 end
if h.deal and eA()then b.deal={c.town,h.deal[1],Y()+h.deal[2]*7}end
local j=h.burn and(eA()or yb())if j then local lR=E.town();lR.plots[j]=w.setCond(lR.plots[j],N(1,w.condOf(lR.plots[j])-3));w.touch(lR)end
j=h.case
if j then a.Law.open(c.town,j[1],j[2]*P,j[3],j[4])end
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
if h.up and x and x.r<4 then x.r=x.r+1;i.m=bM(x);bd(x,i.m)end
if h.later then b.fn=Y()+h.later+ai(200)end
if h.wait then b.en=Y()+h.wait+ai(150)end
local y=h.xs and h.xs[ai(#h.xs)]or h.x
if y then table.insert(F,1,aM(y,i,n,f))end
aa(h.make and pa('e',i,h.make))
aa(h.met and pa('f',i,h.met))if h.pal then
b.en=Y()+300+ai(200)local p=ei(i,35)if p then aa(a.F(d(-8564),_.name(p)))end
end
y=h.hate and u and xc(u,h.hate)aa(nR and y)aa(h.cl and g and i.lt=='f'and cK(g,h.cl))
return F[1]and table.concat(F,' ')or d(-3338)end
local function k9(h,g)return{f=h.f,n=h.n,s=h.s,age=o5(h),c=g and g.town or W().town,lt=h.p and'e'or'f'}end
function pa(f,i,A,gc)local b,ay,dr,v=kX(),gh(f),f=='e',Y()
if ay then ay.lt=nil end
local be=dr and i.lt=='f'and V(E.age()-4+ai(9),17,60)or i.age
local jM=dr and A[2+ai(#A-2)]or({'doc','bar','sea','stage'})[ai(4)]local h={f=i.f,n=i.n,s=i.s,by=a.year()-be,r=gc or 1,b=v,hist={},used={}}b[f]=h
if dr then h.p,h.h,h.d,h.why,h.nx=jM,A[1],0,A[2],v+150+ai(120)
else h.k,b.fn=jM,v+170+ai(150);bd(h,{'25r','25r'})end
local g=ei({f=i.f,n=i.n,s=i.s,age=be},dr and 15 or A,f,jM)i.lt,i.c=f,g.town
cA(dr and{'25s','25s'}or{'25t','25t'},g)
return dr and d(-8568)or d(-8569)end
function yl(jS,g)
local b=kX()local u=b.e
u.h=0;pC(jS and'kin'or'peace');b.ea=Y()+200
E.fx({mood=20})if g then
g.rel,g.last=N(g.rel,50),Y()cA(jS and{'25w','25w'}or{'25x','25x'},g)
end
return d(-8572)end
function pC(q)local b=kX()b.e.st,b.en=q,Y()+1500+ai(1200)if q=='dead'or q=='shot'then b.e.over=a.year();local g=gh('e');if g then mq(g)end end
end
function pD()local b=kX()local x,g=b.f,gh('f')x.st,x.over,b.fn='dead',a.year(),Y()+1100+ai(700)bd(x,{'25z','25z'})if g then cA({'25+','25+'},g);mq(g)end
end
function nu.act(aC,h,i,n,u,x,g)
local c,b=W(),kX()local v,gp=Y(),a.st.law and a.st.law.cs[1]if aC=='nephew'then i.f,i.n,i.s,i.age,i.lt=false,ai(12),i.s%16+1,V(E.age()-2+ai(6),18,50),nil
elseif aC=='peace'or aC=='kin'then return u and yl(aC=='kin',g)or nil
elseif aC=='ally'then
local ec=b.e
if ec.p=='law'and gp then gp.days,gp.fine=N(3,gp.days//2),gp.fine//2;return G(h.t1)end
if ec.p=='trade'and eA()then b.deal={c.town,130,v+84};return G(h.t2)end
if ec.p=='power'then bv(14);c.hasRec=true;return G(h.t3)end
return aM(h.t4,i,bO(cN('folk',i),(15*ec.r+ai(20))*P))
elseif aC=='shoot'and u then
if ai(100)<=V(aW({30,3,3,6,3}),20,80)then
if g then cA({'25-','25-'},g)end
pC('shot')if ai(100)<=45 then a.Law.open(c.town,'murder',300*P,90,14);return G(h.t1)end
return G(h.t2)end
if ai(100)<=35 then a.Body.kill('luck',h.t3);return d(-8576)end
a.Body.hurt('ribs',h.t5)return G(h.t4)..' '..xc(u,-60)elseif(aC=='jail4'or aC=='jail3')and u then
local sQ=aC=='jail4'u.d,u.r,u.away=0,sQ and 1 or N(1,u.r-2),v+(sQ and 1344 or 1008)
if g then cA(sQ and{'261','261'}or{'262','262'},g);g.work=0 end
elseif aC=='quiet'and u then u.quiet=v+672
elseif aC=='heir'then b.eh={b.e.p,v+500+ai(900),b.e.s}
elseif aC=='me'then x.me,x.md=(x.me or 0)+n,v+540
elseif aC=='paid'then x.me,x.md=nil,nil
elseif aC=='year'then x.md=v+336
elseif aC=='back'or aC=='come'then
x.st,x.did,b.fn=nil,nil,v+120
if g then
g.rel=aC=='come'and 58 or 40
if aC=='come'then g.town,g.home=c.town,qV(E.town(),'home');S(g,x.k)end
end
elseif aC=='gone'then pD()elseif aC=='near'then ei(i,60)elseif aC=='loan'then
if x.me then return false,d(-8579)end
if g.rel<30 then return false,d(-8580)end
local k=bO(cN('pal',i),({40,120,350,900})[x.r]*P)x.me,x.md=k,v+336
return k
elseif aC=='fav'then
if g.rel<40 then return false,d(-8581)end
if v-(x.fav or-999)<180 then return false,d(-8582)end
local sU,l,f=ak:get(46)[x.k],x.r,x.k
local fz=c.fame and c.fame[c.town]or 0
local aj=f=='doc'and c.health>=90 and 3 or f=='bar'and(not gp and 3 or gp.helped and 4)or f=='stage'and fz>=75 and 3
if aj then return false,G(sU[aj])end
x.fav=v
if f=='doc'then E.fx({health=8+l*5});if l>=3 then c.inj=nil end
elseif f=='bar'then gp.helped,gp.fine,gp.days=1,gp.fine*(9-l)//10,N(1,gp.days*(9-l)//10)elseif f=='sea'then return aM(sU[2],i,bO(cN('folk',i),12*l*l*(50+ai(100)*10//7)//100*P))else bv(2+l*2)end
return G(sU[2])end
end
local function bb(i)return ak:get(i.key)end
local D,nR={},nil
for j=1,3 do
D[j]={function(i)local p=bb(i).o[j]local n=aM(p[1],i)if(p.act=='shoot'or p.case or type(p.no)=='table'and p.no.case)and not n:find(d(-5995),1,true)then n=n..d(-5996)end
return n
end,function(i)nR=i.key<28;local l=dL(bb(i).o[j],i,nR);local h=l and kX()[nR and'e'or'f'];if h and h.hist then h.last=i.key end;return l end,
can=function(i)local p=bb(i).o[j];local n=p.pay and qX(p,i);if n and W().cash<n then return dt(n)end end}end
local ef={t=function(i)return G(bb(i).t)end,x=function(i)return aM(bb(i).x,i)end,o=D,who=function(i)local g=i.lt and gh(i.lt);return g and g.n==i.n and g.s==i.s and g or i end}
am.def('tie3',ef)am.def('tie2',setmetatable({o={D[1],D[2]}},{__index=ef}))local function aJ(I,i)i.key=I;return am.push('tie'..#ak:get(I).o,i)end
nu.push=aJ
local function aa(aE,h,z,k,av)if z~=h.last and(h.used[z]or 0)<av then for C=1,k do aE[#aE+1]=z end end end
local function Eu(u,c)local aE,j,f={},eA()aa(aE,u,10,1,3)if c.mayor then aa(aE,u,19,3,3)elseif c.job then aa(aE,u,11,1,3)end
local ab=j or yb()if u.p=='law'then aa(aE,u,13,2,3);if u.r>=2 then aa(aE,u,12,3,3)end
elseif u.p=='trade'then if j then if f.cat=='trade'then aa(aE,u,14,3,3)end;aa(aE,u,15,2,3)elseif c.job and not c.mayor and u.r>=3 then aa(aE,u,16,3,3)end
elseif u.p=='power'then if ab then aa(aE,u,17,3,3)end
else aa(aE,u,20,3,3);if ab and u.h>=55 then aa(aE,u,21,2,3)end end
return aE
end
local function Gs(b,c)local u,g,v=b.e,gh('e'),Y()if b.eh and v>=b.eh[2]and not f2(u)then
local h=b.eh
local i={f=false,n=ai(12),s=h[3],age=26,c=c.town}
b.eh=nil
pa('e',i,{45,'blood',h[1]},2)i.m=bM(b.e)return aJ(9,i)end
if not f2(u)then
if u and u.st~='dead'and u.st~='shot'and g and v>=(b.ea or 0)and ai(4)==1 then b.ea=v+700+ai(500);return aJ(25,k9(u,g))end
local be=E.age()if v<b.en or be<18 or be>=68 then return end
local aE={4,5,6}if c.job and(c.job.wn or 0)>=6 then aE[4],aE[5]=3,3 end
if eA()then aE[#aE+1]=7;aE[#aE+1]=7 end
for C,p in ipairs(c.pp)do if p.mate then aE[#aE+1]=8 end end
if aJ(a.Self.choose(aE,'clash'),{f=ai(3)==1,n=ai(12),s=ai(16),age=V(be-4+ai(9),17,60),c=c.town})then b.en=v+260+ai(200)end
return
end
if not g then g=ei(u,15,'e',u.p);g.age=o5(u)end
if(u.away or 0)>v or(u.quiet or 0)>v then return end
local i=k9(u,g)local d_=a.st.civ and a.st.civ.camp
if d_ and d_.c==c.town and u.p=='power'and u.voted~=d_.day then u.voted=d_.day;return aJ(18,i)end
if u.news then u.news=nil;i.m=bM(u);return aJ(9,i)end
if v<u.nx or J.natOf(a.st.towns[g.town])~=J.natOf(E.town())then return end
u.nx=v+280+ai(220)-u.h
local mt=a.st.fam
for j,d5 in ipairs(mt and not u.kin and mt.kids or{})do
if a.Family.kidAge(d5)>=19 and not d5.away and ai(3)==1 then u.kin=1;i.m,i.k=(_.pairs({f=d5.f,n=d5.n,s=1})),j;return aJ(24,i)end
end
if u.h<=18 then return aJ(23,i)end
if u.r==4 and u.h>=60 and v-u.b>=4000 and not u.fin then u.fin=1;u.used={};return aJ(26,i)end
if u.weak then u.weak=nil;i.v=mi(8,12);i.m=i.v;return aJ(22,i)end
local aE=Eu(u,c)if not aE[1]then u.used={};u.nx=v+700+ai(400);return aJ(u.h>=50 and 26 or 23,i)end
local f=a.Self.choose(aE,'en')u.used[f]=(u.used[f]or 0)+1
bd(u,ak:get(f).t)i.v=(f==13 or f==17)and mi(3,8)or f==15 and mi(5,20)or nil
i.m=i.v
return aJ(f,i)end
local function Gv(b,c)local x,g,v=b.f,gh('f'),Y()if b.fl then local i=b.fl;b.fl=nil;return aJ(44,i)end
if x and not x.st and not g then pD()end
if not x or x.st=='dead'then
local be=E.age()if v>=b.fn and be>=17 and be<(x and 45 or 62)and aJ(({29,30,31})[ai(3)],{f=ai(2)==1,n=ai(12),s=ai(16),age=V(be-3+ai(5),16,70),c=c.town})then b.fn=v+200 end
return
end
if not g then return end
x.cl=g.rel
local i,I=k9(x,g),nil
if x.st then
if v>=b.fn and(x.far or 0)<3 then x.far,b.fn,i.v,i.m=(x.far or 0)+1,v+1500,20*P,20*P;return aJ(40,i)end
return
end
if g.rel>=35 and v-(x.aid or-999)>420 then
if c.cash<8*P and not x.me then I=36;i.v=(10+10*x.r)*P;i.m=i.v
elseif c.health<35 and g.town==c.town then I=37 end
if I then x.aid=v;bd(x,ak:get(I).t);return aJ(I,i)end
end
if x.me and v>=(x.md or 0)then x.md,i.v,i.m=v+200,x.me,x.me;return aJ(39,i)end
if v<b.fn or g.town~=c.town then return end
x.told=(x.told or 0)+1
b.fn=v+200+ai(240)+L(x.told,18)*24
local aE={}if x.r<4 then aa(aE,x,32,3,2)end
for C,p in ipairs(c.pp)do if(p.mate or 0)>=2 and v-x.b>1400 then aa(aE,x,33,1,1)end end
for j,d5 in ipairs(a.st.fam and a.st.fam.kids or{})do if a.Family.kidAge(d5)<12 then aa(aE,x,34,4,1);i.k=i.k or j end end
if f2(b.e)and b.e.h>=30 then aa(aE,x,38,3,1)end
if E.age()>=58 then aa(aE,x,41,4,2)end
I=aE[1]and aE[ai(#aE)]if I and aJ(I,i)then x.used[I]=(x.used[I]or 0)+1;bd(x,ak:get(I).t)end
end
a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.army or q.way or am.waiting()>0 then return end
local b=kX()b.pf,b.pn,b.pm=c.sex==2,c.n,c.name
local x,g=f2(b.f),gh('f')if not c.jail then if not Gs(b,c)then Gv(b,c)end
elseif x and g and g.rel>=25 and(x.jail or-999)<q.day-300 and ai(3)==1 then x.jail=q.day;bd(x,ak:get(35).t);aJ(35,k9(x,g))end
end)a.on('year',function()local q=a.st
local c,b=q.hero,q.ties
if not c or c.dead or not b then return end
for C,f in ipairs{'e','f'}do
local h,g=b[f],gh(f)if h and h.st~='dead'and h.st~='shot'then
local i,dr=o5(h),f=='e'if g then g.age=i end
local ez=k9(h,g)
if not g and(dr or not h.st)or i>57 and ai(1000)<=(i-56)*(dr and 13 or 11)then
if dr then
local CN=not h.st
if g then cA({'267','267'},g)end
pC('dead')if CN then ez.m=bM(h);aJ(27,ez)end
elseif not h.st and g and g.town==c.town and g.rel>=45 and not c.jail and aJ(42,ez)then
else
local cn=h.st
pD()if not cn then aJ(43,ez)end
end
elseif not h.st and(h.away or 0)<=q.day then
if h.r<4 and ai(100)<=(dr and 30 or 16)then
h.r=h.r+1
if dr and h.r>(h.top or 1)then h.top,h.news=h.r,1 end
bd(h,bM(h))if g then S(g,h.p or h.k);cA({'268','268'},g,bM(h))end
elseif h.r>1 and ai(100)<=(dr and 12 or 7)then h.r=h.r-1;if dr then h.weak=1 else bd(h,{'269','269'})end end
if dr then h.h=N(0,h.h-1)elseif g then
if g.rel>12 and g.rel<28 then cA({'26A','26A'},g)end
if g.rel<=12 then
h.st,b.fn='lost',q.day+1000+ai(1200)bd(h,{'26B','26B'})cA({'26C','26C'},g)end
end
end
end
end
end)a.on('begin',function()local q=a.st
local b,c=q and q.ties,q and q.hero
if not b or not c or b.d0==c.day0 then return end
local x,i0,kz=f2(b.f),gh('f'),gh('e')if i0 then i0.lt=nil end
if kz then kz.lt=nil end
if x and(x.cl or 0)>=35 then b.fl={f=x.f,n=x.n,s=x.s,age=o5(x),c=c.town,m=b.pm and b.pm:match('^%S+')or(_.pairs({f=b.pf,n=b.pn or 1,s=1})),v=mi(5,60)}end
b.d0,b.f,b.e,b.eh,b.fn,b.en=c.day0,nil,nil,nil,q.day+120+ai(200),q.day+200+ai(300)end)local ju=w.yield
function w.yield(b,j)local m=ju(b,j)local q=a.st
local v=q and q.ties and q.ties.deal
if v and m>0 and v[1]==b.id and q.day<v[3]and b.plots[j]>>16&3==2 and af.list[b.plots[j]&63].cap==0 then m=m*v[2]//100 end
return m
end
local Es=a.Law.open
function a.Law.open(...)local ax=Es(...)local b=a.st.ties
local u,x=b and f2(b.e),b and f2(b.f)local kz,i0=u and gh('e'),x and gh('f')local k=(kz and u.p=='law'and u.r>=3 and 125 or 100)*(i0 and x.k=='bar'and x.r>=2 and i0.rel>=35 and 96-x.r*3 or 100)//100
if k~=100 and not ax.tie then
ax.tie,ax.days,ax.fine=1,ax.days*k//100,ax.fine*k//100
cA(k>100 and{'26D','26D'}or{'26E','26E'},k>100 and kz or i0)
end
return ax
end
local function c7(h,g)local o,v=g and g.rel or 0,Y()local c=h.h or 0
return G(ak:get(47).mood[h.p and(h.st=='dead'and 1 or h.st=='shot'and 2 or h.st=='kin'and 3 or h.st and 4 or(h.away or 0)>v and 5 or(h.quiet or 0)>v and 6
or c>=75 and 7 or c>=45 and 8 or c>=20 and 9 or 10)or h.st=='dead'and 11 or h.st and 12 or o>=80 and 13 or o>=55 and 14 or o>=30 and 15 or 16])
end
local function jP(f,j,i,al)local c,q=W(),a.st
local h=q.ties[f]local D=ak:get(f=='e'and 28 or 45)[j]if al>0 then a.pay('hero',{c.town,'folk'},al,'tie')end
local l=dL(D,i,f=='e')if not l then return end
q.min,h.did=q.min+120,q.day
a.note(l)a.Press.note('life',f=='e'and{'26F','26F'}or{'26G','26G'},0,D[1]or ak:get(46)[h.k][1])
if c.dead then a.forget();s.home('dead')end
end
local function ye(f)local dr,b,c,v=f=='e',a.st.ties,W(),Y()local h=b and b[f]local e={{'h',dr and d(-8593)or d(-2493)}}if not h then e[2]={'t',dr and d(-8594)or d(-8595)};return e end
local g=gh(f)local p,i,o=g or k9(h),k9(h,g),nil
e[2]={'img',104,function(t,a8,a5)a.Face.who(t,a8,a5,0.85,p)s.bold(a8+104,a5+6,_.name(p),20)s.text(a8+104,a5+34,a.cap(G(bM(h)))..', '..(h.over or a.year())-h.by..d(-8596),17)s.text(a8+104,a5+58,c7(h,g),16)
end}if dr then
if not h.st then e[3]={'bar',d(-8597),h.h};e[4]={'bar',d(-8598),h.d}end
e[#e+1]={'t',aM(ak:get(2)[h.why],i)}elseif g then
o=w.name(a.st.towns[g.town])e[3]={'s',d(-8599)..o..(g.wed and d(-8600)..g.wed or'')}
e[4]={'bar',d(-8601),g.rel}end
for k=#h.hist,N(1,#h.hist-2),-1 do local l=h.hist[k];e[#e+1]={'s',l[1]..'  '..d(l[2],l[3])}end
if h.st or not g then
if not dr then e[#e+1]={'t',h.st=='dead'and d(-8602)
or d(-8603)}end
return e
end
if(h.away or 0)>v then e[#e+1]={'t',a.F(d(-8604),a.year()+(h.away-v)//336)};return e end
e[#e+1]={'s',dr and d(-8605)or h.me and d(-8606)..a.money(h.me)or''}local dQ=(dr and 28 or 14)-v+(h.did or-99)local aj=dQ>0 and a.F(d(-8607),dQ)
or c.jail and d(-8608)or(c.army or a.st.way)and d(-8609)or a.st.min+120>a.DAY and d(-466)or nil
i.v=h.me
for j,D in ipairs(ak:get(dr and 28 or 45))do
if dr or j<6 or h.me then
local al=dr and(D.cost and mi(2,12)*h.r or 0)or qX(D,i)local k=D.q and aW(D.q,h)or 100
local fM=D.here and g.town~=c.town and a.F(d(-8610),o)
e[#e+1]={'b',G(D[1]or ak:get(46)[h.k][1]),function()jP(f,j,i,dr and al or 0)end,dr and(al>0 and a.money(al)..' · 'or'')..G(ak:get(47).odds[k>=100 and 1 or k>=70 and 2 or k>=50 and 3 or k>=30 and 4 or k>=15 and 5 or 6])or fM and d(-8611)or j==4 and d(-8612)..a.money(({40,120,350,900})[h.r]*P)..d(-8613)
or D.pay and a.money(al)or d(-8614),dr and h.d<(D.need or 0)and a.F(d(-8615),D.need)or fM or aj or(dr or D.pay)and al>c.cash and dt(al)or nil}end
end
return e
end
as.foe=function()return ye('e')end
as.friend=function()return ye('f')end
s.dealsMore[#s.dealsMore+1]={{'0cz','0cz'},'friend',function()return a.st.ties and a.st.ties.f end}s.dealsMore[#s.dealsMore+1]={{'26H','26H'},'foe',function()return a.st.ties and a.st.ties.e end}s.personMore[#s.personMore+1]=function(e,g)
local b=a.st.ties
local h=g.lt and b and b[g.lt]if not h then return end
e[#e+1]={'s',a.cap(G(bM(h)))..' · '..c7(h,g)}e[#e+1]={'b',g.lt=='e'and d(-8616)or d(-8617),function()s.go(g.lt=='e'and'foe'or'friend')end}
end
function nu.words()local q=a.st
local b=q and q.ties
if not b then return nil end
local R,dp,x,u,i0,kz={},a.ru,f2(b.f),b.e,gh('f'),gh('e')local r={x and i0 and i0.rel>=55 and{'26g','26g'},
u and kz and(u.st and{'26h','26h'}or{'26i','26i'})}
for j=1,2 do
if r[j]then
local bz={}bz[1]=aM(r[j],j==1 and i0 or kz);bz[2]=bz[1]R[#R+1]=bz
end
end
return R[1]and R or nil
end
end

end}
