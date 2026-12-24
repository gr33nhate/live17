local zOo={}
do
local CX,Dv,E,F4,Gq,J,L,N,V,Z,a,a1,a6,af,cM,cR,d,gQ,hA,iU,mE,w=Sim.coldEnv[7462]()
zOo[1]=function(b,l)local m,o=a.year(),w.scan(b)if o.res>0 and a6(a.st.seed,b.id,m,8814)%7==0 then
l.died=(l.died or 0)+1
a1.forced=true;w.leave(b,1);a1.forced=nil
a.st.outside=N(0,a.st.outside-1)end
local dq=m-l.gone
local fd=a6(a.st.seed,b.id,m,8815)%100
local M
if J.around(b,'f')>0 and gQ(b,'w')>=20 then M='sawmill'elseif J.around(b,'w')>0 and gQ(b,'f')>=20 then M='fishery'
elseif J.around(b,'p')>0 then M='farm'else M='workshop'end
local aY=2+(M~='farm'and M~='workshop'and 4 or 0)+(w.rail(b)and 3 or 0)if dq>=5 and fd<aY then
a1.allow=true
local j=w.build(b,af.by[M],true)for C=1,2 do w.build(b,af.by.hut,true)end
a1.allow=nil
if j then
w.settle(b,8+a6(a.st.seed,b.id,m,8816)%6)l.gone,l.who,l.razed=nil,nil,nil
hA(cR:get('revive'),b,w.pair(b),a.lower(a.T(af.list[af.by[M]].name)))end
return
end
if dq>=20 and m>=1920 and not l.razed and fd>=95 then
local c=a.st.hero
for j=1,#b.plots do
local g=b.plots[j]if g>0 and w.stageOf(g)==2 and w.ownerOf(g)~=2 then b.plots[j]=0 end
end
w.touch(b)l.razed=m
hA(cR:get('raze'),b,w.pair(b))end
end
zOo[2]=function()local q=a.st
if not q or not q.towns then return end
for C,b in ipairs(q.towns)do
local l=Z(b)CX(b,l)if l.gone then Dv(b,l)end
if(b.red or 0)>=26 then
local bD
for j=#b.plots,1,-1 do
local f,g=w.at(b,j)if not bD and f and f.cat=='prod'and w.stageOf(g)==0 and w.ownerOf(g)~=2 and not((f.tags or''):find('food',1,true)and#w.find(b,'food')<2)then bD=j end
end
if bD then
local C,eo=a1.market(b)hA({'1oR','1oR'},b,w.pair(b),w.at(b,bD).name,
eo and a.F(d(-7324),w.name(eo))or'')w.close(b,bD,'bust')end
end
b.red=0
F4(b,l)Gq(b)end
end
zOo[3]=function(b,j,jv)if a1.gone(b)then return false end
local c=a.st.hero
local co=iU(b)local il=co and co.safe or 5
if a.rnd(100)>V(il*5+(jv and-10 or 0),4,45)then return false end
local em=L(c.cash,300+il*120)local aQ=w.ownerOf(b.plots[j])
if em>0 then a.pay('hero',{b.id,aQ==1 and'gov'or'biz'},em,'fine')end
return a.F(a.T(cR:get('caught')[aQ==1 and 1 or 2]),a.money(em))end
zOo[4]=function(b,j)return a.lower(a.T(w.at(b,j).name))end
zOo[5]=function(c,b,C,j)
c.did['ruin'..b.id..':'..j]=a.st.day
local aj=mE(b,j)if aj then return aj end
local l=Z(b)local bI=(l.ex or''):find(','..j..',',1,true)if not bI then l.ex=(l.ex or',')..j..',';if#l.ex>200 then l.ex=','..j..','end end
local gf,nh=a1.gone(b),w.condOf(b.plots[j])==0
local R,K=cR:get('find'),0
local r={}for f,u in ipairs(R)do
local k=gf and u[2]or u[3]if bI and(u[1]=='coin'or u[1]=='tins'or u[1]=='letters')then k=0 end
if nh and u[1]=='hurt'then k=k*2 end
r[f]=k;K=K+k
end
local fd,f=a.rnd(K),1
while fd>r[f]do fd=fd-r[f];f=f+1 end
local u,cw=R[f],''local bK=u[1]if bK=='coin'then
local k=(gf and 400 or 150)+a.rnd(gf and 1600 or 500)a.pay('world','hero',k,'find');cw=a.money(k)elseif bK=='tins'then c.stock=L(21,c.stock+3)elseif bK=='letters'then E.fx({mood=5});cw=(l.gone or a.year())-5-a.rnd(30)
elseif bK=='photo'then E.fx({mood=2})elseif bK=='hurt'then E.fx({health=f==8 and-8 or-14,mood=-3},'ruin')elseif bK=='tramp'then E.fx({mood=-1})end
return a.F(a.T(u[4]),w.at(b,j).name and a.T(w.at(b,j).name)or'',cw)end
zOo[6]=function(c,b,C,j)local aj=mE(b,j,true)if aj then E.night('street');return aj..' '..d(-7329)end
local ah=cM(b,j)E.night('ruin')c.energy=L(c.energy,a.winter()and 55 or 75)E.fx({mood=-3,health=a.winter()and-2 or 0},'cold')return a.F(a.T(cR:get('night')[a.winter()and 2 or 1]),ah)end
zOo[7]=function(c,b)local l=a.st.tl and a.st.tl[b.id]if not(l and l.gone and l.who)then return d(-7331)end
if(l.vis or-99)>a.st.day-7 then return d(-7332)end
end
zOo[8]=function(c,b)local l=Z(b)l.vis=a.st.day
local c8={}for k in l.who:gmatch('%d+')do c8[#c8+1]=tonumber(k)end
local f=c8[a.st.day//7%#c8+1]E.fx({mood=6})if f==4 or f==2 then c.stock=L(21,c.stock+1)end
return a.T(cR:get('folk')[f][2])end
end
do
local Ae,BH,Dr,E,G,J,L,N,Q,V,W,a,aH,aM,aO,ag,ai,ak,am,an,ar,bQ,bR,bV,bc,br,bw,c4,cE,cJ,ck,d,d3,dC,e1,fk,g6,gD,gm,hK,hV,iJ,jH,jN,kH,lM,mC,nO,ob,ov,p,pk,s,sW,t1,u8,w,wP,xy,yZ,zi=Sim.coldEnv[7463]()
zOo[9]=function(bB,...)if a.Press then a.Press.note('life',bB,0,...)else a.news(bB,0,...)end end
zOo[10]=function(cS,K,aL)if cS~='world'then K=L(K,N(0,a.st.towns[cS[1]][cS[2]]))end
if K>0 then a.pay(cS,'hero',K,aL)end
return K
end
zOo[11]=function(cS,K,aL)K=L(K,N(0,W().cash))if K>0 then a.pay('hero',cS,K,aL)end
return K
end
zOo[12]=function(a9)a9=a9 or J.natOf(E.town())for z,b in ipairs(a.st.towns)do if b.cap and(b.nat or 1)==a9 then return{z,'gov'}end end
return{1,'gov'}end
zOo[13]=function(M)if a.Law then a.Law.crime(M,W().town,0);return true end end
zOo[14]=function(aG,n5)a.st.min=a.st.min+aG
if n5 then E.fx({energy=-n5})end
end
zOo[15]=function(z,i,bN)local ho=a.Games and a.Games[z]if ho then return ho(i,bN)end
bN(V(i.base+ai(41)-21,0,100))end
zOo[16]=function(e,z,k)local y=V((e.pop[z]or 0)+k,0,1000)e.pop[z]=y>0 and y or nil
end
zOo[17]=function(e,k)for C,A in ipairs(e.m)do A.h=V(A.h+k,0,100)end end
zOo[18]=function(b)local c=W()local z=c.town
a.Self.apply(b,{as={cash='_',pop='_',band='_',muz='_'}})if b.cash then
if b.cash>0 then bR({z,'folk'},b.cash*Q,'scene')else d3({z,'biz'},-b.cash*Q,'scene')end
end
local e=a.st.band
if e then
if b.pop then for f in pairs(e.pop)do nO(e,f,b.pop*10)end;nO(e,z,b.pop*10)end
if b.band then ov(e,b.band);e.tie=V(e.tie+b.band//2,0,100)end
if b.muz then e.sk=L(100,e.sk+b.muz)end
end
end
zOo[19]=function(f)local A=aH[f]or f=='eye'and{'eyes',2}if A then return c4.PARTS_WORD(A[1],A[2])end
local v=ak:get('maim')[f]return v and v[1]or a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f}end
zOo[20]=function(f,jH,aL)local c,A=W(),cJ()local b=c.traits
if not b then b={};c.traits=b end
local bN
if f=='eye'then
local u=c4.get(c,'eyes')if u>=3 then return end
bN=c4.set(c,'eyes',u>=2 and 3 or 2)
if u>=2 then f='blind'end
elseif aH[f]then bN=c4.set(c,aH[f][1],aH[f][2])elseif not b[f]then b[f]=true;bN=true end
if not bN then return end
E.fx({health=-L(15,N(0,c.health-8)),mood=-25},jH and'war'or'ill')if jH then A.pen=N(A.pen or 0,w.wage(E.town(),420)*35//100)end
local br=aH[f]and aH[f][1]or f=='eye'and'eyes'if br then cE({'1sO','1sO'},c4.name(br),c4.word(c,br),aL and(G(aL)..' ')or'')else cE({'1sP','1sP'},a.Story and a.Story.TRAITS[f]and a.Story.TRAITS[f][1]or{f,f})end
if c.job and E.unfit(c.job.tier,a.st.towns[c.job.town],c.job.plot)then E.lose({'1sQ','1sQ'})end
if jH and not ob()then aM('maimed',{tr=f})end
return f
end
zOo[21]=function(M,k)if a.Body and a.Body.hurt then return a.Body.hurt(M)end
E.fx({health=-L(k,N(0,W().health-6))},'war')end
zOo[22]=function(b,f)local c,A=W(),cJ()local cQ=w.wage(b,420)*(f=='blind'and 16 or 8)//5
local c6=f~='blind'and A.vet
local aU=(f=='arm'and d(-7580)or f=='leg'and d(-7581)or d(-7582))..(c6 and d(-7583)or a.money(cQ))
local aj=mC(f=='blind'and 300 or 180)or not c6 and c.cash<cQ and ag(d(-3979),a.money(cQ))return{'b',aU,function()hK(f=='blind'and 300 or 180)if c6 then local i=e1();cQ=L(cQ,N(0,a.st.towns[i[1]].gov));if i[1]~=b.id then a.pay(i,{b.id,'gov'},cQ,'care')end
else a.pay('hero',{b.id,'gov'},cQ,'care')end
if f=='blind'then
if dC(a.year()>=1970 and 93 or 75)then
A.cat=nil
c4.set(c,'eyes',1,true)cE({'1sW','1sW'})a.note(d(-7585))
else a.note(d(-7586))end
return
end
c4.give(c,aH[f][1])a.note(f=='arm'and d(-7587)
or d(-7588))end,nil,aj or nil}end
zOo[23]=function(nt)local c,A=W(),cJ()local r=nt and jH()if r then r.called=true end
if A.f then
if nt and not A.f.war then A.f.war,A.f.n,A.f.sum,A.f.q,A.f.at,A.f.pro=true,1,0,ai(3),a.st.day+21,true end
return d(-7589)end
if c.mayor then return d(-7590)end
if c.jail then return d(-7591)end
local bg=E.age()if bg<18 then if r then r.called=nil end;return d(-7592)end
if bg>50 then return d(-1672)end
if c4.able(c,'army')then
return d(-7593)..d(-7594)..d(-7595)end
local B=c.job
if B then
E.settle(B)
B.wn=0
c.job=nil
end
A.f={r=A.mil or c.edu>=3 and 3 or 1,n=1,sum=0,q=ai(3),at=a.st.day+21,job=nt and B or nil,nat=J.natOf(E.town()),town=c.town,war=nt or nil}c.army=true
cE(nt and{'1si','1si'}or{'1sj','1sj'})
if nt then s.home('front')end
return d(-7589)end
zOo[24]=function()local c=W()c.health,c.hurt=0,{war=100}
E.die()a.forget();s.home('dead')end
zOo[25]=function(bt)local c,A=W(),cJ()local x=A.f
if not x then return end
local kK=x.r>=4
local ft=bt>=78 and 3 or bt>=52 and 2 or bt>=28 and 1 or 0
local dJ=kK and 0 or ft==0 and 3 or ft==1 and ai(2)or ft==2 and ai(2)-1 or 0
local F={G(ak:get('ends')[(kK and 5 or 1)+ft])}x.sum,x.n,x.q,x.at=x.sum+ft,x.n+1,ai(3),a.st.day+21
A.dr=L(100,A.dr+5+ft*2)E.fx({mood=-8})if not kK then
E.fx({health=-L(dJ*14,N(0,c.health-12))},'war')if dJ>=3 and dC(a.year()<1943 and 14 or 9)then
cE({'1sk','1sk'})return gD()end
if dC(dJ>=3 and 55 or dJ==2 and 14 or dJ==1 and 3 or 0)then
local f=jN.give(({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[ai(10)],true)if f then F[#F+1]=d(-7599)..' '..G(Ae(f))..d(-7600);x.home=true end
elseif dJ>=3 then
F[#F+1]=d(-7601)iJ(ai(2)==1 and'cut'or'ribs',0)end
if ft>0 and dJ<2 and dC(20)then x.med=N(x.med or 0,2)end
if dJ>=3 and not x.home and ai(2)==1 then x.home=true end
elseif ft==0 and dC(5)then
cE({'1so','1so'})return gD()end
if ft==3 then x.med=N(x.med or 0,kK and 3 or 1)end
if ft>=2 and x.r~=3 and x.r~=5 and dC(ft==3 and 75 or 35)then
x.r=x.r+1
F[#F+1]=d(-7603)..G(gm(x.r))..'.'
elseif ft==3 and x.r==3 and c.edu>=2 and ai(3)==1 then
x.r=4
F[#F+1]=d(-7604)end
if x.n>3 or x.home then x.over=true end
local r=A.w
if r then r.tilt=V(r.tilt+(ft*2-3)*(kK and 6 or 2)*(x.nat==r.a and 1 or-1),-60,60)end
a.save()a.note(table.concat(F,' '))end
zOo[26]=function()local A=cJ()local x=A.f
local kK=x.r>=4
local ci=V(x.n-(A.dr>=45 and 1 or 0),1,3)fk(kK and'command'or'soldier',{id='front',lv=ci,hard=true,base=56+(kK and p(4)*8 or p(3)*5+p(6)*4+p(2)*2)+A.dr//5-ci*6},Dr)
end
zOo[27]=function()local c,A=W(),cJ()local x=A.f
A.mil=N(A.mil or 0,x.r)bR(e1(x.nat),(30+x.r*15)*Q,'army')A.vet={y=a.year(),m=x.med or A.vet and A.vet.m or 0}if x.med then
A.dr=L(100,A.dr+4)bw(c.town,x.med*5)cE({'1sr','1sr'},gm(x.r),ak:get('med')[x.med])
else cE({'1ss','1ss'},gm(x.r))end
local B=x.job
local b=B and a.st.towns[B.town]local be
if x.pro and not x.home and not jN.any()then
x.war,x.over,x.med=nil,nil,nil
be=d(-7607)
else
g6()if x.pro then be=d(-7608)end
if B and B.town==c.town and w.isOpen(b,B.plot)and not E.unfit(B.tier,b,B.plot)then
B.miss=0;c.job=B
be=d(-7609)end
end
if A.w then A.w.called=true end
if A.pen and not A.seen1 then
for C,f in ipairs{'blind','leg','arm','eye'}do if ck(f)then A.seen1=true;aM('maimed',{tr=f});break end end
end
a.save()s.home('hero')
if be then a.note(be)end
end
zOo[28]=function()local c,A=W(),cJ()local jH=A.f.war
g6()A.mil=nil
cE({'1sw','1sw'})s.home('hero')if not jH then
bw(c.town,-4)return a.note(d(-7504))
end
if dC(48+p(3)*6+p(6)*4)then
bw(c.town,-10)a.note(d(-7611))
else
if not hV('desert')then bw(c.town,-20);c.traits=c.traits or{};c.traits.record=true end
a.note(d(-7612))end
end
zOo[29]=function(bt)local A=cJ()local x=A.f
A.dr=L(100,A.dr+1+bt//34)
local n=bt>=70 and d(-7613)or bt>=35 and d(-7614)
or d(-7615)if x and bt>=60 and x.r<3 and A.dr>=x.r*30 and dC(15)then
x.r=x.r+1
n=n..' '..d(-7603)..G(gm(x.r))..'.'
end
a.note(n..' '..d(-7616)..A.dr..'.')end
zOo[30]=function(t,h,m,r,c)local H=m+c-28
t:polyline({h,m+62,h+82,m+48,h+172,m+56,h+272,m+44,h+372,m+54,h+r,m+46})for f=0,2 do for u=0,3 do t1(t,h+316+f*44+u*5,m+38-u*9-f*3,5+u*2,4+u)end end
t:polyline({h+112,m+22,h+120,m+14,h+128,m+20,h+136,m+14,h+144,m+22})
for f=0,3 do
local i=h+246+f*52
t:line(i,H-52,i+20,H-92);t:line(i+20,H-52,i,H-92);t:line(i-8,H-66,i+52,H-76);t:line(i-8,H-80,i+52,H-64)end
for l=0,2 do for f=0,6 do t1(t,h+240+f*30+l%2*14,H-9-l*17,15,8)end end
t:polyline({h+10,H-48,h+56,H-84,h+102,H-48});t:rect(h+30,H-48,52,48);s.fill(h+52,H-78,8,78)
for f=0,1 do
local i,e=h+136+f*52,H-22-f*4
t:polyline({i-14,e,i-12,e-10,i-5,e-16,i+5,e-16,i+12,e-10,i+14,e,i-14,e})t:rect(i-7,e,15,10);t:polyline({i-16,H,i-14,e+14,i-7,e+10,i+8,e+10,i+15,e+14,i+17,H})end
for u=0,2 do t:line(h,H+u,h+r,H+u)end
for f=1,22 do t:line(h+f*20,H+5,h+f*20-12,H+26)end
end
zOo[31]=function(b,f,no)local c,A=W(),cJ()local k=L(9,A.rr[f]+1)local aA,cL=yZ(b,f,k),xy(b,f)fk('fight',{kind=f,n=k,lv=2+k,base=zi(f,k)},function(bt)local f8,ty=bt>=50,bt>=82 or bt<18
local gF={b.id,'folk'}
local n
hK(120,22);A.rlast=a.st.day
if f<3 then bw(b.id,f8 and 3 or 1)end
A.dr=L(100,A.dr+(f8 and 3 or 1))local tI=L((100-bt)*26//100*pk[f][2]//100,N(0,c.health-6))E.fx({health=-tI},'work')if f8 then
A.rw=A.rw+1;A.rr[f]=L(9,A.rr[f]+1)local b0=bR(f==3 and gF or{b.id,cL=='drink'and'biz'or'gov'},aA,'prize')+bR(gF,no,'bet')
A.rwon=A.rwon+b0
E.fx({mood=12})n=(ty and d(-7651)or d(-7652))..d(-7653)..a.money(b0)..'.'if k==9 and not A.rch[f]then
A.rch[f]=true
cE(f==3 and{'1tc','1tc'}or{'1td','1td'},ak:get('kind')[f][1])n=n..d(-7656)end
else
A.rl=A.rl+1
if A.rr[f]>0 and ai(2)==1 then A.rr[f]=A.rr[f]-1 end
d3(gF,no,'bet')local b0=f<3 and bR({b.id,cL=='drink'and'biz'or'gov'},aA*3//10,'prize')or 0
n=(ty and d(-7657)or d(-7658))..(b0>0 and d(-7659)..a.money(b0)..'.'or'')
if ty and dC(20+k*3+(f==3 and 20 or 0))then
iJ(({'ribs','head','arm'})[ai(3)],8)n=n..' '..d(-7660)end
end
if tI>0 then n=n..d(-7661)..tI..'.'end
if f==3 and dC(10-p(6)*2)then
if not hV('fights')then d3({b.id,'gov'},20*Q,'fine')end
n=n..d(-7662)end
cE({'{1}, {2}: {3}.','{1}, {2}: {3}.'},ak:get('kind')[f][1],ak:get('foe')[k][1],f8 and{'1tl','1tl'}or{'1tm','1tm'})
a.save()a.note(n)end)end
zOo[32]=function(e)local n,k=e.sk*50,0
for C,A in ipairs(e.m)do k=k+A.sk end
if#e.m>0 then n=n+k*30//#e.m+e.tie*20 else n=n+e.sk*15 end
return V(n//1000,0,10)end
zOo[33]=function(e)local i,fK=0,0
for z,b in ipairs(a.st.towns)do
local g=w.pop(b)local r=g<150 and 1 or g<1500 and 2 or 3
i,fK=i+(e.pop[z]or 0)*r,fK+r
end
e.f=fK>0 and i//(fK*10)or 0
return e.f
end
zOo[34]=function(x)return x>=60 and d(-7678)or x>=35 and d(-7679)or x>=15 and d(-7680)or x>=4 and d(-7681)or d(-7682)
end
zOo[35]=function(n)return'«'..G(ak:get('ta')[n.a])..' '..G(ak:get('tb')[n.b])..'»'end
zOo[36]=function(e)local av
for C,n in ipairs(e.songs)do if not av or n.q*10+n.h>av.q*10+av.h then av=n end end
return av
end
zOo[37]=function(b,en)if en[5]==''then return 0 end
for cL in en[5]:gmatch('%S+')do if w.has(b,cL)then return w.find(b,cL)[1]end end
end
zOo[38]=function(e,b,f,en)local g=e.pop[b.id]or 0
local k=f==1 and en[2]//2 or en[2]*V(300+g*8//10-(f-2)*70,60,1000)//1000
if e.last[b.id]and a.st.day-e.last[b.id]<28 then k=k*45//100 end
return N(3,L(k,w.pop(b)//4))end
zOo[39]=function(e,b,f,en)local c=W()if#e.songs<2 then return d(-7683)end
if e.last[b.id]and a.st.day-e.last[b.id]<3 then return d(-7684)end
if(e.pop[b.id]or 0)<en[6]*10 then return d(-7685)..en[6]..d(-7686)..(e.pop[b.id]or 0)//10 ..'.'end
if c.cash<en[3]*Q then return d(-7687)..a.money(en[3]*Q)..'.'end
if a.st.min>780 then return d(-7688)end
return mC(180,26)end
zOo[40]=function(e,b,f)local c=W()local en=ak:get('hall')[f]local k,ci=wP(e,b,f,en),lM(e)local av=ar(e)fk('gig',{hall=f,crowd=k,level=ci,base=34+ci*5+p(5)*3+(av and av.q or 0)},function(bt)
local Y,z=a.st.day,b.id
local ax=e.last[z]and Y-e.last[z]<28
d3({z,en[8]},en[3]*Q,'rent')local b0=k*en[4]*Q//100*(f==1 and bt*16//10 or 40+bt*8//10)//100
local b4=bR({z,'folk'},b0*10//(10+#e.m*2),'concert')local cq=bt*(6+f*4)//10*(ax and 3 or 10)//10*(1600-(e.pop[z]or 0))//1600-(bt<30 and 40 or 0)
hK(180,26)E.fx({mood=bt*22//100-10})nO(e,z,cq)if cq>0 then
for C,l in ipairs(J.roadsOf(z))do nO(e,l[1]==z and l[2]or l[1],cq*3//10)end
end
e.last[z],e.n,e.best=Y,e.n+1,N(e.best,k)ov(e,bt>50 and 6 or-4)e.sk=L(100,e.sk+2)for C,n in ipairs(e.songs)do n.h=L(100,n.h+n.q*bt//100*en[7]//2)end
if cq>20 then bw(z,cq//30)end
local n=(bt>75 and d(-7689)or bt>50 and d(-7690)or bt>30 and d(-7691)or d(-7692))..'. '..G(ak:get(bt>50 and'good'or'bad')[ai(5)])..' '..d(-7693)..k..d(-7694)..a.money(b4)..d(-7695)..(cq>=0 and'+'or'')..cq//10 ..d(-7696)..(e.pop[z]or 0)//10 ..'.'
e.tour[z]=Y
local gs=0
for o,v in pairs(e.tour)do if Y-v>70 then e.tour[o]=nil else gs=gs+1 end end
if gs>=5 then
e.tour={}local pv=bR('world',(20+bV(e)*4)*Q,'concert')for o in pairs(e.pop)do nO(e,o,50)end
cE({'1uH','1uH'})
n=n..' '..d(-7698)..a.money(pv)..d(-7699)end
bV(e)cE({'1uK','1uK'},en[1],k,'+'..a.money(b4))
a.save()a.note(n)end)end
zOo[41]=function(e)hK(120,14);e.reh=a.st.day
e.sk=L(100,e.sk+(e.sk<50 and 2 or 1))e.tie=V(e.tie+5+ai(4),0,100);ov(e,1)for C,A in ipairs(e.m)do if ai(3)==1 then A.sk=L(100,A.sk+1)end end
a.note(#e.m==0 and d(-7701)or d(-7702)..e.tie..'.')
end
zOo[42]=function(e,f)local c=W()hK(180,18);e.wr=a.st.day
local n={a=ai(10),b=ai(12),k=f,h=0,q=V(3+e.sk//16+(p(4)+p(6))//2+math.abs(c.mood-55)//15+ai(4)-3,1,10)}if#e.songs>=8 then
local r=1
for j,D in ipairs(e.songs)do if D.q<e.songs[r].q then r=j end end
table.remove(e.songs,r)end
e.songs[#e.songs+1]=n
e.sk=L(100,e.sk+1)a.note(bQ(n)..': '..(n.q>=9 and d(-7703)or n.q>=6 and d(-7704)or n.q>=4 and d(-7705)or d(-7706)))
end
zOo[43]=function(e,b)if a.year()<1900 then return d(-7707)end
if#e.songs<4 then return d(-7708)end
local v=120-(a.st.day-(e.rd or-200))if v>0 then return d(-7709)..v..'.'end
if W().cash<60*Q then return ag(d(-7710),a.money(60*Q))end
if w.pop(b)<1500 then return d(-7711)end
end
zOo[44]=function(e,b)local n,K=ar(e),0
a.pay('hero',{b.id,'biz'},60*Q,'record');e.rd=a.st.day
for C,h in ipairs(e.songs)do K=K+h.q end
e.recs[#e.recs+1]={a=n.a,b=n.b,q=K*5//#e.songs+lM(e)*5,w=40}
if#e.recs>4 then table.remove(e.recs,1)end
cE({'1uW','1uW'})a.note(d(-7713)..bQ(n)..d(-7714))
end
zOo[45]=function(e,b)local F,gJ={},a.st.day//28
for f=1,3 do
local l=a.hash(a.st.seed,b.id*71+f*13,gJ,31)local A={f=l%2==1,n=l//2%12+1,s=l//24%16+1,i=l//400%7+1,sk=15+l//2800%60,h=70,age=20+l//170000%30}local ds
for C,D in ipairs(e.m)do if D.n==A.n and D.s==A.s and D.f==A.f then ds=true end end
if not ds then F[#F+1]=A end
end
return F
end
zOo[46]=function(e,f)table.remove(e.m,f);e.tie=N(5,e.tie-10)end
zOo[47]=function(j)local n=ak:get('style')[j];return a.year()>=n[2]and a.year()<=n[3]end
zOo[48]=function(i)return ak:get(i.k or'draft')end
zOo[49]=function(y,i)local n=G(y)if n:find('[{$]')then
local aw=i.m
local k=aw and a.People.name(aw)or i.tr and a.cap(G(Ae(i.tr)))..d(-7600)or i.c and a.money(i.c)or''
n=n:gsub('{n}',k):gsub('{([^{}|]*)|([^{}|]*)}',function(h,m)return aw and aw.f and m or h end)n=n:gsub('%$(%d+)',function(v)return a.money(tonumber(v)*Q)end)end
return n
end
zOo[50]=function()local r=cJ().w
if r then r.called=true end
if dC(45+p(6)*8+p(3)*4)then return end
hV('dodge')return G(ak:get('draft').o[2].alt)..' '..sW(true)end
zOo[51]=function()local r=jH();if r then r.called,r.run,r.side=true,a.st.day+10,J.natOf(E.town())end end
zOo[52]=function(i)local A=cJ()bR({W().town,'folk'},i.c,'bet')A.rl,A.rlast=A.rl+1,a.st.day
for f=1,3 do A.rr[f]=N(0,A.rr[f]-1)end
end
zOo[53]=function(i)local A=cJ()A.rlast=a.st.day
if dC(38+p(1)*6+p(3)*4)then bR({W().town,'folk'},i.c*2,'bet');A.rw=A.rw+1;return end
A.rl=A.rl+1
return false
end
zOo[54]=function()local e=kH();return e~=nil and ai(10)<=lM(e)+2 end
zOo[55]=function(i)local e=kH()for f,A in ipairs(e and e.m or{})do if A.n==i.m.n and A.s==i.m.s and A.f==i.m.f then br(e,f);break end end
end
zOo[56]=function(i,j)
local D=bc(i).o[j]a.Self.deed(D.mark)local l=D.sp and BH[D.sp](i)if type(l)=='string'then return l end
if l==false then
if D.fx2 then an(D.fx2)end
return aO(D.alt,i)end
if D[2]then an(D[2])end
return D[3]and aO(D[3],i)or nil
end
zOo[57]=function(f,i)i=i or{}i.k=f
return am.push('army'..#ak:get(f).o,i)end
zOo[58]=function(c,e)local Y=a.st.day
for o,y in pairs(e.pop)do
local k=y>50 and y*985//1000 or y-2
e.pop[o]=k>5 and k or nil
end
local x,K=bV(e),0
for f=#e.recs,1,-1 do
local l=e.recs[f]
K=K+l.q*(20+x*9)*l.w//400*Q//100
l.w=l.w-1
if l.w<=0 then table.remove(e.recs,f)end
end
e.roy=K
if K>0 then bR('world',K,'record')end
for C,n in ipairs(e.songs)do n.h=N(0,n.h-1)end
if#e.m>0 then
local jo=999
for C,v in pairs(e.last)do jo=L(jo,Y-v)end
if jo>35 then ov(e,-4)end
for f=#e.m,1,-1 do
if e.m[f].h<=10 then
cE({'1vH','1vH'},a.People.pairs(e.m[f]))br(e,f)end
end
end
if e.n>0 and Y>=e.next and not c.army and not c.jail and am.waiting()==0 then
e.next=Y+21+ai(21)local u=u8[ai(#u8)]local f,p3=u:match('^([%w_]+):?(%a*)$')if f~=e.sc and(#e.m>0 or not p3:find('g'))and(x>=8 or not p3:find('b'))and(a.year()>=1924 or p3~='r')then
e.sc=f
local A=e.m[1]and e.m[ai(#e.m)]aM(f,p3:find('g')and{m={f=A.f,n=A.n,s=A.s}}or{})
end
end
end
end
do
local a,a6,bv,cR,eC,gE,j5,so,w=Sim.coldEnv[7464]()
zOo[59]=function(u)local m=a.year();return m>=u[2]and(u[3]==0 or m<=u[3])end
zOo[60]=function(b,z,Fm)b.rul=b.rul or{}b.rul[z]=a.st.day
w.touch(b)if not Fm then
local r=cR:get(z)if a.Press and a.Press.note then a.Press.note('town',r[5],b.id,w.pair(b))else a.news(r[5],b.id,w.pair(b))end
end
end
zOo[61]=function(b,z)if b.rul then b.rul[z]=nil;if not next(b.rul)then b.rul=nil end end
w.touch(b)end
zOo[62]=function()local q=a.st
if not q or not q.towns then return end
local m=a.year()local X=q.civ and q.civ.of
for C,b in ipairs(q.towns)do
if not(X and X.c==b.id)and w.pop(b)>=60 then
local w1=m>=1919 and m<=1933 and a6(q.seed,b.nat or 1,9001)%3==0
if w1 and not bv(b,'dry')then so(b,'dry',not b.cap)elseif not w1 and bv(b,'dry')then j5(b,'dry')end
local l=a6(q.seed,b.id,m,9002)%100
local u=eC[a6(q.seed,b.id,m,9003)%#eC+1]if l<8 and u[1]~='dry'and gE(u)and not bv(b,u[1])then so(b,u[1],true)elseif l>=95 and b.rul then
for C,ik in ipairs(eC)do local z=ik[1];if b.rul[z]and z~='dry'then j5(b,z);break end end
end
end
end
end
end
do
local A1,Ah,E,G,Go,J,L,N,O,Q,T,V,a,a6,aO,bi,bv,cp,d,dP,dv,eI,fk,g7,hD,hu,iZ,jE,jy,kr,om,pw,qm,s,sa,u5,vI,vW,vY,vm,w,zD,zv,zZz=Sim.coldEnv[7465]()
zOo[63]=function(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*Q)end))end
zOo[64]=function(z,eD,bN)local ho=a.Games
if ho and ho[z]then return ho[z](eD,bN)end
bN(V(45+E.q(3)*9+E.q(6)*5+a.rnd(40)-20,0,100))
end
zOo[65]=function(y)return y.name and G(y.name)or y.kind=='car'and d(-7849)or y.kind=='cart'and d(-7850)or d(-7851)end
zOo[66]=function(a9)local lk=a.Law;return lk and lk.wanted and lk.wanted(a9)end
zOo[67]=function(r,h)local q,c=a.st,a.st.hero
local n=''if h.t then q.min=V(q.min+h.t,0,a.DAY-1);r.road=r.road+h.t end
a.Self.apply(h,{as={e='energy',h='health',s='food',m='mood',st='stress',c='cash',r='stock',t='_',k='_'},why='road',from='world',pay='road',floor=3})
if h.rob then
local k=L(c.cash,c.cash*h.rob//100+Q)if k>0 then a.pay('hero',{c.town,'folk'},k,'road');n=' '..d(-7959)..a.money(k)..'.'end
end
local y=r.m=='ride'and hD()if y and h.k then y.cond=N(0,y.cond+h.k)end
if y and h.fix then q.min=L(a.DAY-1,q.min+25)end
if h.hurt then E.fx({health=-4},'road');n=n..' '..d(-7960)end
if c.health<3 then c.health=3 end
return n
end
zOo[68]=function(h)local n={}local function r(y,du,dz)if y and y~=0 then n[#n+1]=d(du,dz)..' '..(y>0 and'+'or'')..y end end
r(h.t,'минут','minutes');r(h.e,'бодрость','energy');r(h.h,'здоровье','health');r(h.s,'сытость','food')if h.c then n[#n+1]=(h.c>0 and'+'or'')..a.money(h.c*Q)end
r(h.r,'еда в запасе','food in store');r(h.k,'состояние машины','vehicle')return n[1]and' ('..table.concat(n,', ')..')'or''
end
zOo[69]=function(r)return r.d==1 and#g7(r)[5]or 1 end
zOo[70]=function(r)return J.owner(dv(r))==a.st.hero.town end
zOo[71]=function(r)return math.abs(eI(r)-r.i)+r.rest end
zOo[72]=function(r)local c=a.st.hero
local ae=J.route(c.town,r.to,'foot')local l=ae and ae.legs[1]if not l then return false end
for f,p in ipairs(a.st.roads)do if p==l then r.r=f end end
r.d=l[1]==c.town and 1 or-1
r.i=r.d==1 and 1 or#l[5]local bS=0
for C,p in ipairs(ae.legs)do bS=bS+p[3]end
r.rest=(bS-l[3])//J.KM
return true
end
zOo[73]=function(at,z)local c=a.st.hero
vY.id=z
for C,l in ipairs(J.roadsOf(c.town))do
if l[1]==at or l[2]==at then T.by.go.run(c,E.town(),nil,{to=at,mode=vY});return end
end
c.town=at;c.seen[at]=true
end
zOo[74]=function()O.center,O.sel,O.big=E.town().cells[1],nil,false
O.pin=O.center
end
zOo[75]=function(r,j)local l=a6(a.st.seed,a.st.day,r.r,(j or r.i)//3)%10
if l<6 then return 1 end
if a.winter()then return l<8 and 4 or l==8 and 5 or 3 end
return l<9 and 2 or 3
end
zOo[76]=function(r)local j,u=r.i+r.d,eI(r)local f,k=iZ(r,j),0
while(u-j)*r.d>=0 and iZ(r,j)==f do k=k+1;j=j+r.d end
return G(vW[f])..d(-7964)..N(1,k)..((u-j)*r.d>=0 and d(-7965)..G(vW[iZ(r,j)])or d(-7966))end
zOo[77]=function(r,f)local d1=g7(r)[5][r.i+r.d]local eh=iZ(r,r.i+r.d)local o=J.raw(d1)
local xG=o=='h'or o=='H'or o=='m'local y=r.m=='ride'and hD()if not y then
local aG=(xG and 100 or o=='f'and 85 or 75)*vI[eh]//100
local u=E.tire(eh==4 and 3 or 2,true)if f==2 then return aG*7//10,N(1,u*3//2),3+(xG and 4 or 0)+u5[eh],0 end
return aG,u,eh==5 and 3 or 0,0
end
local j0=y.kind=='car'local aG=(y.mins or j0 and 12 or 30)*(f==2 and 75 or f==3 and 130 or 100)//100*vI[eh]//100
local e5=2+u5[eh]//2
e5=(f==2 and e5*(80+A1[eh])//100 or f==3 and e5*4//10 or e5)+(y.cond<4 and 4 or 0)return aG,f==2 and 2 or 1,e5,j0 and(f==2 and 2 or 1)or 0
end
zOo[78]=function(r,aL)local q,c=a.st,a.st.hero
q.way=nil
local B=r.job
if B and c.town==B[5]then
local cH=r.road-B[2]local k=cH<=0 and B[1]or cH<=60 and B[1]//2 or 0
k=V(k,0,N(0,q.towns[B[4]].folk))if k>0 then a.pay({B[4],'folk'},'hero',k,'parcel')end
aL=(aL and aL..' 'or'')..(k==0 and d(-7967)or cH>0 and d(-7968)..a.money(k)..'.'or d(-7969)..a.money(k)..'.')
end
qm()a.save()s.home('place')if aL then a.note(aL)end
end
zOo[79]=function(a9,aN)local q,c=a.st,a.st.hero
q.way,zZz.g20=nil,nil
if c.town~=aN then sa(aN,'law')end
qm()s.home('place')a.note(d(-7970))
local lk=a.Law
local x=lk and(lk.border or lk.arrest)if x then x(a9,aN)else
local em=L(c.cash,50*Q)if em>0 then a.pay('hero',{aN,'gov'},em,'fine')end
E.fx({mood=-20})q.min=a.DAY-1
a.news({'1yZ','1yZ'},0,J.natName(a9),a.money(em))
end
a.save()end
zOo[80]=function(A,at)local q,c=a.st,a.st.hero
if bv()or at==c.town then return false end
local y
if A=='ride'then
y=hD()if not y or y.cond<=0 then return aO(d(-7972))end
if y.kind=='boat'then return aO(d(-7973))end
local aj=a.Things and a.Things.unable and a.Things.unable()if aj then return aO(aj)end
end
local r={m=A,to=at,q=0,sp=1,road=0}if not zv(r)then return aO(d(-7974))end
q.way=r
local k=bi(r)if k>=4 then r.ask={k*10+a.rnd(2)*Q,k*(y and(y.mins or y.kind=='car'and 12 or 30)or 80)*104//100+10,a.rnd(5),c.town,at}end
s.home('way')return true
end
zOo[81]=function(r)r.d,r.to,r.rest,r.ask,r.ev=-r.d,a.st.hero.town,0,nil,nil
a.note(d(-7975))end
zOo[82]=function()local r=a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hD()
if om(r)then hu(r)elseif r.m=='ride'and not(y and y.cond>0 and(y.kind~='car'or(y.fuel or 0)>0))then r.m='foot';a.note(d(-7976))else Ah(r)end
end
zOo[83]=function(f)local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return false end
local y
if r.m=='ride'then
y=hD()if not y or y.cond<=0 then return aO(d(-7977))end
if y.kind=='car'and(y.fuel or 0)<=0 then return aO(d(-7978))end
end
local d1=g7(r)[5][r.i+r.d]local f3,bX=J.nat(dv(r)),J.nat(d1)if f3~=bX and f3>0 and bX>0 and r.pass~=d1 then r.ev='b';return true end
local aG,u,e5,xm=jy(r,f)if q.min+aG>a.DAY then return aO(d(-7979))end
if c.energy-u<5 then return aO(d(-7980))end
r.sp,r.ask=f,nil
r.road=r.road+aG;q.min=q.min+aG
c.energy=c.energy-u
E.fx({food=-(aG//40)})r.i=r.i+r.d
if y and xm>0 then y.fuel=N(0,(y.fuel or 0)-xm)end
local dL
if e5>0 and a.rnd(100)<=e5 then
if y then
fk('drive',{v=y,pace=f},function(bt)if bt>=50 then return end
y.cond=N(0,y.cond-2)a.note(y.cond==0 and d(-7977)
or y.kind=='car'and d(-7981)or d(-7982))end)else E.fx({health=-3},'road');if c.health<3 then c.health=3 end;dL=d(-7983)end
end
if r.i==eI(r)then
local l=g7(r)local aN=r.d==1 and l[2]or l[1]if aN~=c.town then sa(aN,y and y.kind or'foot')end
if y and y.town then y.town=c.town end
if c.town==r.to or not zv(r)then hu(r,dL);return true end
dL=(dL and dL..' 'or'')..d(-7984)..w.name(E.town())..'.'
else
r.q=r.q+1
if a.rnd(100)<=r.q*9+(q.min>=840 and 8 or 0)then
local k=y and 10+a.rnd(8)or a.rnd(10)if k==r.last then k=y and 11+(k-10)%8 or k%10+1 end
r.ev,r.last,r.q=k,k,0
end
end
if dL then a.note(dL)end
return true
end
zOo[84]=function(r)local o=J.raw(g7(r)[5][r.i+r.d])
local k=V(50+E.q(3)*8+E.q(6)*5+((o=='f'or o=='H')and 12 or 0)-(a.winter()and 10 or 0),10,90)return k,k>=65 and d(-7985)or k>=42 and d(-7986)
or d(-7987)end
zOo[85]=function(r,f)local q,c=a.st,a.st.hero
local l=g7(r)local d1=l[5][r.i+r.d]local a9,bx=J.nat(d1),r.d==1 and l[2]or l[1]
if f==3 then return Ah(r)end
r.ev=nil
if f==1 then
q.min=L(a.DAY-1,q.min+15)if kr(a9)then return jE(a9,bx)end
r.pass=d1
return a.note(a.F(d(-7988),J.natName(a9)))
end
q.min=L(a.DAY-1,q.min+100);r.road=r.road+100
E.fx({energy=-8})if a.rnd(100)<=zD(r)then
r.pass=d1
return a.note(d(-7989))
end
if kr(a9)then return jE(a9,bx)end
local em=L(c.cash,5*Q)if em>0 then a.pay('hero',{bx,'gov'},em,'fine')end
r.pass=d1
a.note(a.F(d(-7990),a.money(em)))
end
zOo[86]=function(f)local r,c=a.st.way,a.st.hero
if not r or not r.ev then return end
if r.ev=='b'then return pw(r,f)end
local D=vm:get(r.ev)[f+1]local h=D[2]if(h.c or 0)<0 and c.cash<-h.c*Q then return aO(d(-7991))end
if(h.r or 0)<0 and c.stock<1 then return aO(d(-7992))end
local ec=not D[4]or a.rnd(100)<=V(D[4][2]+E.q(D[4][1])*8,8,95)if not ec then h=D[5]end
r.ev=nil
a.note(G(ec and D[3]or D[6])..dP(r,h)..Go(h))
end
zOo[87]=function()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
if q.min>=900 then return aO(d(-7993))end
if c.energy>=96 and c.food>60 then return aO(d(-7994))end
local sc=c.food<70 and c.stock>0
if sc then c.stock=c.stock-1 end
q.min=q.min+60
E.fx({energy=9,food=sc and 40 or 0,mood=1})a.note(sc and d(-7995)or d(-7996))
end
zOo[88]=function()local q,c,r=a.st,a.st.hero,a.st.way
if not r or r.ev then return end
local y=r.m=='ride'and hD()local n
if om(r)and T.run(T.by.sleep_inn)then n=d(-7997)elseif y and y.kind=='car'then E.night('friend');n=d(-7998)
elseif c.things and c.things[7]then E.night('friend');n=d(-7999)else E.night('street');n=d(-8000)end
if c.dead then a.forget();s.home('dead');return end
r.q=L(r.q+2,6)if c.ill and c.ill.sev>=2 then n=d(-8001)end
a.save()a.note(n)end
zOo[89]=function()
local c,y,b=a.st.hero,hD(),E.town()if not y then return end
local r=a.st.way
local aN=not r or om(r)local zX=y.tank or 20
if y.kind=='car'and(y.fuel or 0)<zX then
if not aN then return aO(d(-8002))end
if c.cash<5*Q then return aO(cp(d(-8003)))end
a.pay('hero',{b.id,'biz'},5*Q,'fuel');y.fuel=zX
elseif y.cond>=9 then return aO(d(-8004))elseif c.things and(c.things[9]or 0)>0 then c.things[9]=c.things[9]>1 and c.things[9]-1 or nil;y.cond=L(10,y.cond+4)
elseif not aN then return aO(d(-8005))else
local k=a.Things and a.Things.fixCost and a.Things.fixCost()or 14*Q
if c.cash<k then return aO(d(-8006)..a.money(k))end
a.pay('hero',{b.id,'biz'},k,'repair');y.cond=L(10,y.cond+4)end
a.note(d(-8007))end
end
Sim.ov=zOo error('',0)
