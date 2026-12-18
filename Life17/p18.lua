return{[1]=function(s,b,N,a,az,w)
return function()if not a.jailed()then az();return end
a.header(b(-8118),s.left())local e=a.wrap(b(-8119)..(N.crime or b(-8120))..'. '..(N.kind=='death'and b(-8121)or N.kind=='life'and b(-8122)or s.span(N.total)..'.'),76,444,25,3)+10
local function aH(aT)return function()local ad,J=aT();if not ad then a.err=J end end end
a.bold(16,e,b(-8123),448,20)local a9=not N.kind and w()-(N.day or-99)>31
e=a.wrap(N.app and b(-8124)or a9 and b(-8125)
or b(-8126),e+28,444,23)+6
if not N.app and not a9 then
a.btn(8,e,464,56,b(-8127)..a.dollars(s.appealFee())..' · '..s.appealOdds()..'%',aH(function()return s.appeal()end))
a.btn(8,e+62,464,56,b(-8128)..a.dollars(s.appealFee(true))..' · '..s.appealOdds(true)..'%',aH(function()return s.appeal(true)end));e=e+128
end
a.bold(16,e,b(-8129),448,20)e=a.wrap(b(-8130),e+28,444,23)+6
a.btn(8,e,464,56,b(-8131)..s.begOdds()..'%',aH(s.beg));e=e+70
a.bold(16,e,b(-8132),448,20)local I=s.board()-N.served
e=a.wrap(N.kind=='death'and b(-3992)or I>0 and b(-8133)..s.span(I)..'.'or b(-8134),e+28,444,23)+6
if I<=0 then a.btn(8,e,464,56,b(-8135),aH(N.parole))end
a.bottom(az)end
end,
[2]=function(s,b,C,a,p,ah,az,D,t,E)
return function()local a5=p.C(a.hero)local T=s.law(a5)a.header(b(-8136),p.title(p.Countries()[a5]or{})or'')
local e=a.wrap((T.harsh==1 and b(-8137)or T.harsh==2 and b(-8138)or b(-8139))..(T.death and b(-8140)..(T.harsh==1 and b(-8141)or'')..b(-8142)..(T.harsh==3 and b(-8143)or'. ')or b(-8144))
..(T.life and b(-8145)or b(-8146))..b(-7395)..s.span(T.top*ah)..'.',74,444,24)+10
local g=p.S(a.hero)or 1
local an=(a.Civic.meanWeeklyWage(p.Cities()[g])or 40)
local bK={{{'1-J','1-J'},12},{{'1kI','1kI'},270},{{'1UQ','1UQ'},500},{{'1V8','1V8'},6*ah},{{'1UF','1UF'},15*ah},{{'1-K','1-K'},2*ah},{{'1-L','1-L'},300},{{'1sU','1sU'},2*ah},
{{'Казна: взять '..a.money(an*52),'Treasury: taking '..a.money(an*52)},s.theft(g,an*52)},{{'Казна: взять '..a.money(an*5200),'Treasury: taking '..a.money(an*5200)},s.theft(g,an*5200)},}for ai,Q in ipairs(bK)do
a.text(16,e,C(Q[1]),270,18);a.bold(290,e,'~ '..s.span(t(T.top*ah,D(1,E(Q[2]*T.k)))),182,18);a.line(14,e+25,466,e+25);e=e+30
end
a.wrap(b(-8150),e+6,444,22)
a.bottom(az)end
end,
[3]=function(u,s,b,aL,bm,a,w)
return function(G,e)local m=a.person
local n,I,W=s.range(G)a.card(8,e,464,118)a.bold(16,e+8,b(-8151)..G.charge,444,19)a.text(16,e+36,b(-8152)..(n>=I and s.span(I)or s.span(n)..' – '..s.span(I))..(I<=30 and b(-8153)..a.dollars(G.fine)or''),444,17)
a.text(16,e+60,W=='death'and b(-8154)or W=='life'and b(-8155)or b(-8156),444,17)local z=G.dueDay-w()
a.text(16,e+86,G.absent and b(-8157)or z>0 and b(-8158)..z..b(-537)or b(-8159),444,17)e=e+126
if not G.hasLawyer then
local function a7(bf)return function()
local j=s.fee(G,bf)if m.cash<j then a.err=b(-1073)..a.dollars(j)..'.';return end
u.tx(function()m.cash=m.cash-j;G.hasLawyer=true;G.star=bf and 1 or nil end)end end
a.btn(8,e,228,58,b(-8160)..a.money(s.fee(G)),a7());a.btn(244,e,228,58,b(-8161)..a.money(s.fee(G,true)),a7(true))
local i=a.Kin and a.Kin.lawyer()if i then e=e+64;a.btn(8,e,464,58,(i.f and b(-8162)or b(-8163))..i.n..b(-8164),function()a.Kin.defend(G,i)end)end
elseif G.kin then a.text(16,e+16,G.kin..b(-8165),448,18)
else a.text(16,e+16,G.star and b(-8166)or b(-8167),448,18)end
e=e+64
if aL.defend and not G.speech then a.btn(8,e,464,58,b(-8168),aL.defend);e=e+66 end
local bG,bI=aL.mercy(G);a.text(16,e,b(-8169)..bG..b(-6178)..bm.why(bI,2),448,15)return e+24
end
end,
[4]=function(u,aK,b,bo,C,a,p,ag,S,M,w,a0,av)
return function(l)local m=a.person
if p.S(a.hero)~=l.c then a.err=b(-8247)..av(l.c)..'.';return false end
if l.day==w()then a.err=b(-8248);return false end
if m.energy<30 then a.err=b(-8249);return false end
if not S.spend(300)then return false end
return u.tx(function()l.day=w();m.energy=m.energy-26;local at=6+p.Cities()[l.c].class;m.cash=m.cash+at;l.me=l.me+1;aK.gainCraft(m,4,1)
a.err=b(-8250)..a.dollars(at)..'. '..C(({{'20x','20x'},{'20y','20y'},{'20z','20z'}})[M(3)])
a0(l,1.5);if M(5)==1 then bo.push('gw_'..({'find','risk','song'})[M(3)],{c=l.c,n=C(ag[l.k][1])})end
return true
end)end
end,
[5]=function(u,K,b,d,a,bD,a0)
return function(g,i)local m=a.person
local bF=a.Politics and a.Politics.mayorCid==g
if#K.list>0 then for ai,l in ipairs(K.list)do if l.c==g and not l.e then a.err=b(-8254);return false end end end
if not bF and a.Politics and a.Politics.getFame(g)<25 then a.err=b(-8255);return false end
if m.cash<d.COST then a.err=b(-8256)..a.dollars(d.COST)..'.';return false end
return u.tx(function()m.cash=m.cash-d.COST;local l=d.start(g,i,true);l.me=15;a0(l,12);bD(g,8);a.err=b(-8257);return true end)end
end,
[6]=function(K,b,d,bn,C,a,p,ag,v,t,aE,w,bJ,av)
return function()
local g,m=p.S(a.hero),a.person
if g and p.Cities()[g].ghost then g=nil end
a.header(b(-8288),b(-8289))for i,l in ipairs({'dam','light','crane','mast','star','stat','park'})do d.sign(l,42+(i-1)*66,122,bJ)end
a.ink(8,140,464,2)a.tabs({b(-8290),b(-8291)})if d.sel and K.list[d.sel]then
local l=K.list[d.sel]a.bold(16,212,d.name(l),448,22);a.text(16,242,av(l.c)..(l.e and b(-8292)..l.e or b(-8293)..l.y),448,18)
a.bar(272,b(-8294),l.e and 100 or t(99,v(l.p/aE(l)*100)),100)local e=a.wrap(b(-8295)..C(ag[l.k][3])..b(-8296)..a.Purse.short(d.total(l.c,l.k))..b(-8297)..l.me..(l.me>=25 and b(-8298)or b(-8299)),306,444,26)+10
if not l.e then
a.btn(8,e,464,60,b(-8300),function()d.work(l)end)a.btn(8,e+68,464,60,b(-8301),function()a.Purse.go('great',l)end)end
a.btn(8,e+136,464,60,b(-1740),function()a.sel,a.center,a.layerKey=l.h,l.h,nil;a.screen='map'end)
a.bottom(function()d.sel=nil end);return
end
if a.filter==1 then
if#K.list==0 then a.wrap(b(-8302),220,444,26)end
local n,I=a.pager(620,#K.list,6)for i=n,I do local l=K.list[#K.list+1-i];local e=208+(i-n)*67
a.card(8,e,464,61,function()d.sel=#K.list+1-i end)a.bold(20,e+7,d.name(l),440,19);a.text(20,e+34,av(l.c)..' · '..(l.e and b(-8303)..l.e or b(-8304)..t(99,v(l.p/aE(l)*100))..'%'),440,17)end
elseif not g then a.wrap(b(-8305),220,444,26)else
local e=a.wrap(av(g)..b(-8306),210,444,24)+6
d.c=d.c and d.c.d==w()and d.c.i==g and d.c.n==#K.list and d.c or(function()local _={};for ai,i in ipairs(bn)do if d.fits(g,i)then _[#_+1]=i end end;return{d=w(),i=g,n=#K.list,l=_}end)()for ai,i in ipairs(d.c.l)do if e<650 then a.btn(8,e,464,44,C(ag[i][1]),function()
a.confirm(C(ag[i][1])..'?',b(-8307)..C(ag[i][3])..b(-8308)..a.Purse.short(d.total(g,i))..b(-8309)..a.dollars(d.COST)..'.',function()if d.propose(g,i)then d.sel=#K.list end end,b(-8291))end);e=e+49 end end
end
a.bottom(a.back)end
end,
[7]=function(b,a,p,M)
return function()local _,ap,au,O={},nil,nil,0
for i,H in ipairs(p.Cities())do if not H.ghost then _[#_+1]=i;O=O+H.pop;if not ap or H.pop>p.Cities()[ap].pop then ap=i end;if not au or H.pop<p.Cities()[au].pop then au=i end end end
local function aY(i)return p.title(p.Cities()[i])end
local c=M(6)if c==1 then return b(-8355)..aY(ap)..', '..a.num(p.Cities()[ap].pop)..b(-8356)end
if c==2 then return aY(au)..b(-8357)..a.num(p.Cities()[au].pop)..b(-8358)end
if c==3 then local j=p.country(a.hero);local F=0;for ai,i in ipairs(j.ids)do if a.Prison.has(i)then F=F+1 end end;return b(-8359)..F..b(-8360)end
if c==4 then return b(-8361)..a.num(O)..b(-8362)end
local n=_[M(#_)];local H=p.Cities()[n]if c==5 and H.now>0 then return aY(n)..b(-8363)..a.lower(p.product(H,1))..'.'end
local j=0;for ai in pairs(a.Doom.hits())do j=j+1 end
return j>0 and b(-8364)..j..'.'or b(-8365)
end
end,
[8]=function(u,aK,b,d,o,a,M,v,t)
return function(h,bH)local n,m,Z=o.a[h],a.person,d.fee()if not Z then a.err=b(-8488);return false end
local bd=n.p*(1+Z/1000)local f=o.own[h]or{n=0,b=0}local j=t(v(t(bH,m.cash)*100/bd),v(800000/n.p)-f.n)
if j<1 then a.err=b(-8489);return false end
return u.tx(function()local F=t(m.cash,math.ceil(j*bd/100));m.cash=m.cash-F;f.n=f.n+j;f.b=f.b+F;o.own[h]=f
a.err=b(-8490)..j..b(-8491)..a.dollars(F)..'.';aK.gainCraft(m,11,M(4)==1 and 1 or 0);return true
end)end
end,
[9]=function(u,b,d,o,a,v,D,E)
return function(h,bc)local n,m,f,Z=o.a[h],a.person,o.own[h],d.fee()if not Z or not f or f.n<1 then a.err=b(-8492);return false end
return u.tx(function()local j=bc and D(1,v(f.n*bc))or f.n;local ab=v(j*n.p*(1-Z/1000)/100);local aQ=E(f.b*j/f.n)m.cash=m.cash+ab;f.n=f.n-j;f.b=f.b-aQ;if f.n<1 then o.own[h]=nil end
a.err=b(-2823)..a.dollars(ab)..(ab>=aQ and b(-8493)or b(-8494))..a.dollars(math.abs(ab-aQ))..'.';return true
end)end
end,
[10]=function(u,b,d,o,a,E)
return function(r,aG)local l=d.worth(r)if r.illegal then a.err=b(-8503);return false end
if l<5000 then a.err=b(-8504)..a.dollars(l)..'.';return false end
local c=o.ipo[r.id]or{s=0,m=60}if c.s+aG>80 then a.err=b(-8505);return false end
return u.tx(function()local ab=E(l*aG/100*0.92);a.person.cash=a.person.cash+ab;c.s=c.s+aG;o.ipo[r.id]=c
a.err=b(-8506)..a.dollars(ab)..'.'a.log(b(-8486),r.name..b(-8507)..c.s..'%.');if a.Past and c.s==aG then a.Past.add(r.name..b(-8508),true)end;return true
end)end
end,
[11]=function(b,d,o,a,p,aP,aR,aS,v,w,a_)
return function(h)local n,m,Z,f=o.a[h],a.person,d.fee(),o.own[h]a.header(d.name(n),aP(n))a.bold(16,82,aR(n.p),200,28);a.text(230,90,b(-8525)..a_(n),230,18)a.box(14,124,452,130);aS(n,20,132,440,114)a.text(16,264,f and(b(-8526)..f.n..b(-8527)..a.dollars(v(f.n*n.p/100))..b(-8528)..a.dollars(f.b))or b(-8529),448,18)
a.text(16,290,Z and b(-8530)..Z/10 ..'%'or b(-8531),448,17)local e=318
if n.k=='co'then e=a.wrap(d.seen(n),e,444,24,3)+6
a.btn(8,406,228,50,b(-8532),function()d.look(h)end)if n.x and n.r==0 and n.s and w()-n.s<=120 then a.btn(244,406,228,50,b(-8533),function()d.expose(h)end)else a.btn(244,406,228,50,b(-8534),function()local F=p.cityHex(n.c);a.center,a.sel,a.layerKey=F,F,nil;a.screen='map'end)end
end
for i,J in ipairs({25,100,500})do a.btn(8+(i-1)*156,470,152,54,b(-8535)..a.dollars(J),function()d.buy(h,J)end)end
a.btn(8,530,464,50,b(-8536)..a.dollars(m.cash),function()a.confirm(b(-8537),b(-8538),function()d.buy(h,m.cash)end,b(-837))end)
if f then a.btn(8,590,228,54,b(-8539),function()d.sell(h,0.5)end);a.btn(244,590,228,54,b(-8540),function()d.sell(h)end)end
a.bottom(function()o.i=nil end)end
end,
[12]=function(b,d,o,a,aP,aR,aS,bv,by,v,w,a_,E)
return function()by()if o.i and o.a[o.i]then return bv(o.i)end
a.header(b(-2893),b(-8541))local af=0;for h,f in pairs(o.own)do if o.a[h]then af=af+v(f.n*o.a[h].p/100)end end
a.bold(16,80,b(-8542)..a.dollars(af),448,20)
a.tabs({b(-8543),b(-8544),b(-8545)})if a.filter==3 then
local n,I=a.pager(628,#a.Biz.firms,3);local e=204
if#a.Biz.firms==0 then a.wrap(b(-8546),220,444,26)end
for i=n,I do local r=a.Biz.firms[i];local c=o.ipo[r.id]a.card(8,e,464,130);a.bold(20,e+8,r.name,440,19)a.text(20,e+36,b(-8547)..a.dollars(d.worth(r))..(c and b(-8548)..c.s..b(-8549)..c.m or''),440,17)
for P,am in ipairs({10,25,40})do a.btn(16+(P-1)*112,e+70,106,50,am..'%',function()a.confirm(b(-8550)..am..'%?',b(-4043)..a.dollars(E(d.worth(r)*am/100*0.92))..b(-8551),function()d.issue(r,am)end,b(-8552))end)end
if c then a.btn(352,e+70,112,50,b(-8553),function()a.confirm(b(-8554),a.dollars(E(d.worth(r)*c.s/100*1.1))..'.',function()d.buyback(r)end,b(-8555))end)end
e=e+138 end
a.bottom(a.back);return
end
local L={}for h,n in ipairs(o.a)do if a.filter==1 or o.own[h]then L[#L+1]=h end end
if#L==0 then a.wrap(b(-8556),220,444,26)end
local n,I=a.pager(628,#L,6)
for i=n,I do local h=L[i];local c=o.a[h];local e=200+(i-n)*66
a.card(8,e,464,61,function()o.i=h end)a.bold(18,e+7,d.name(c),250,18);a.text(18,e+34,o.own[h]and b(-8557)..o.own[h].n..' · '..a.dollars(v(o.own[h].n*c.p/100))or aP(c),262,15)
aS(c,286,e+10,76,40);a.bold(374,e+8,aR(c.p),94,17);a.text(374,e+34,a_(c),90,16)end
if o.news and w()-o.news.d<14 then a.text(16,602,o.news.s,448,16)end
a.bottom(a.back)end
end,
[13]=function(bh,ao,b,d,aM,B,a,p,aj,aq,t,bM)
return function(g,f,k,j)local H,ak,c=p.Cities()[g],nil,f.q or 8
j=j or aq(f.g);ak=ao.econState(H).id
local X,bg,R=78,2,nil
local function x(z,bL,bw)X=X+z;if-z>bg then bg,R=-z,b(bL,bw)end end
x(d.level(f,k)[3],'цена отпугивает','the price scares people')if c>=8 then x(t(8,(c-7)*3))else x((c-8)*6,'здание ветшает','the building is run down')end
if ak=='boom'then x(k==1 and 5 or 9)elseif ak=='decline'then x(({-6,-15,-24,-12,-19,-14,-22})[k],'в городе спад','the town is in decline')end
local bb=bM(g,k)-(H.class or 1)*bh[k]if bb>0 then x(-t(45,bb*(k==1 and 2 or 5)),'столько городу не нужно','more than the town needs')end
local h=d.where(g,f);local as=h and B.address(g,h)or 1
if k==1 then x(6)elseif k~=6 then x(as>=1.2 and 4 or as>1 and 0 or-9,'место глухое','an out-of-the-way place')end
if k==7 then x(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'не сезон','out of season')end
if(j[6]or 0)>0 and(k==1 or k==7)then x(-14,'внизу гремят станки','machines rattle below')end
if f.add then x(-8,'наверху стройка','building work above')end
if k~=1 and not f.mg and f.k~='home'and(d.needsMan(f)or p.S(a.hero)~=g)then x(-24,'некому вести дела','nobody runs the place')end
if f.mg then x(aM[f.mg.t][3])end
return aj(X,5,100),R
end
end,
[14]=function(b,bk,d,a,aj,aq,v,D,t,E)
return function(g,f,m)local j,ax,O,af=aq(f.g),f.z or{},0,0
for k=1,7 do
if j[k]then
local X,aa=d.fill(g,f,k,j),ax[k]or(f.z and 10)or f.oc or 70
local z=X-aa
ax[k]=aj(aa+(z>0 and t(z,D(2,v(z/6)))or D(z,-D(2,v(-z/5)))),0,100)O=O+j[k];af=af+ax[k]*j[k]else ax[k]=nil end
end
f.z=ax;f.oc=O>0 and E(af/O)or 0
if a.Scene.dice(40)==1 then f.q=D(1,(f.q or 8)-1);if f.q==4 then a.log(b(-3181),d.name(f)..b(-8610))end end
local J=f.mg
if not J then return end
if J.t>=2 and(f.q or 8)<=7 then local F=d.fixCost(g,f);if m.cash>=F*2 then m.cash=m.cash-F;f.q=10;a.log(b(-3181),d.name(f)..b(-8611)..a.dollars(F)..'.')end end
if J.t==1 and a.Scene.dice(45)==1 then local F=D(5,E(D(0,d.income(g,f))*2));m.cash=m.cash-t(D(0,m.cash),F);a.log(b(-3181),d.name(f)..b(-8612)..a.dollars(F)..b(-8613))end
if J.t==3 and v((a.elapsed or 0)/7)%4==0 then
f.pr=f.pr or{}for k=1,7 do if j[k]then
local a4,W=0,-1
for i=-1,1 do f.pr[k]=i;local aJ=bk[i][2]*d.fill(g,f,k,j);if aJ>W then a4,W=i,aJ end end
f.pr[k]=a4
end end
end
end
end,
[15]=function(u,b,d,aN,B,a,E)
return function(g,h,r,i,k,O)local y,f=d.grid(g,h)if not y or not y[r]then return false end
if not d.fit(g,k)then a.err=b(-8615);return false end
if k==6 and r>1 then a.err=b(-8616);return false end
local j,aW=0,0
for c,Q in ipairs(y)do for P,q in ipairs(Q)do local a8=c==r and(O or P==i);if a8 and math.abs(q)~=k then j=j+1 end;if q==aN and not a8 then aW=aW+1 end end end
if j==0 then return false end
if f.k=='home'and aW==0 then a.err=b(-8617);return false end
local aA=j*d.fitCost(g,k,f)if a.person.cash<aA then a.err=b(-1073)..a.dollars(aA)..'.';return false end
return u.tx(function()a.person.cash=a.person.cash-aA
for P=1,3 do if O or P==i then if math.abs(y[r][P])~=k then y[r][P]=-k end end end
f.c=(f.c or 0)+E(aA/2);B.touch();return true
end)end
end,
[16]=function(aN,a,a2)
return function(q,e,l,A,k,bO)a.box(q,e,l,A)local n=math.abs(k)if k<0 then for c=1,5 do a.line(q+c*22,e+A,q+c*22+18,e)end;a.cut(q+6,e+A/2-13,l-12,26)elseif n==1 or n==7 or n==aN then for c=0,2 do a.box(q+16+c*42,e+6,22,15);a.line(q+27+c*42,e+6,q+27+c*42,e+21)end
elseif n==5 then a.box(q+8,e+5,l-16,16);for c=1,7 do a.line(q+8+c*16,e+5,q+8+c*16,e+21)end
elseif n==6 then for c=0,3 do a.line(q+10+c*32,e+21,q+10+c*32,e+6);a.line(q+10+c*32,e+6,q+42+c*32,e+21)end
elseif n<8 then for c=0,7 do if c%2==0 then a.ink(q+8+c*16,e+5,16,8)else a.box(q+8+c*16,e+5,17,8)end end;a.line(q+8,e+21,q+l-8,e+21)end
a.text(q+3,e+A-25,a2(n),l-6,16,true)end
end,
[17]=function(b,d,C,bp,a,p,bt,v,t)
return function()local g,h=d.at and d.at[1],d.at and d.at[2]local y,f=nil,nil
if g then y,f=d.grid(g,h)end
if not y then a.screen='town';return end
d.f=t(d.f or 1,#y)a.header(f.k=='home'and b(-8620)or f.k=='rent'and b(-2837)or d.name(f),p.title(p.Cities()[g])..b(-8621)..a.dollars(d.income(g,f)))
local A=58;local W=96+(5-#y)*A/2
a.ink(16,W-8,448,5)for r=#y,1,-1 do local e=W+(#y-r)*A
for i=1,3 do local q=20+(i-1)*147
bt(q,e,146,A,y[r][i],r==1)if d.f==r and(d.all or d.k==i)then a.box(q+2,e+2,142,A-4);a.box(q+3,e+3,140,A-6)end
a.hit(q,e,146,A,function()if d.f==r and d.k==i then d.all=not d.all end;d.f,d.k=r,i end,b(-8622)..r)
end
end
a.ink(6,W+#y*A,468,4)a.text(16,398,(d.all and b(-8622)..d.f or b(-8622)..d.f..b(-8623)..d.k)..b(-8624),448,16)for k=1,8 do local q,e=8+(k-1)%2*236,424+v((k-1)/2)*50
a.btn(q,e,228,45,C(bp[k][1])..' · '..a.dollars(d.fitCost(g,k,f)*(d.all and 3 or 1)),function()d.set(g,h,d.f,d.k,k,d.all)end)end
local n=f.add
a.btn(8,628,228,50,n and n.ct and b(-8625)..n.w..b(-3086)or n and b(-8626)or#y>=d.maxFloors(g)and b(-8627)or b(-8628)..a.dollars(d.floorCost(g,y,f)),function()d.addFloor(g,h)end)
a.btn(244,628,228,50,b(-8629),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[18]=function(u,ao,b,d,C,B,a,p,aq,D,t,E,a2)
return function()local g,h=d.at and d.at[1],d.at and d.at[2]local y,f=nil,nil
if g then y,f=d.grid(g,h)end
if not y then a.screen='town';return end
local H,j,c=p.Cities()[g],aq(y),f.q or 8
local bz,at=d.keep(g,f,j)a.header(d.name(f),b(-8637)..a.dollars(d.income(g,f))..b(-8638))local e,aV=70,0;for k=1,7 do if j[k]then aV=aV+1 end end
local a1=aV<=5
for k=1,7 do if j[k]then
local aa,ba=d.busy(f,k),d.level(f,k)local X,R=d.fill(g,f,k,j)local A,bx=a1 and 78 or 56,d.figure(k,j[k],aa)local aX=X>aa+1 and b(-8639)or X<aa-1 and b(-8640)or nil
R=R and X<80 and R or nil
a.card(8,e,464,A)a.bold(18,e+4,a2(k)..' · '..a.dollars(E(d.take1(g,f,k,ba[2]*aa/100,j))),318,18)
a.text(18,e+29,b(-8641)..aa..'% · '..bx..(not a1 and R and' · '..R or''),318,16)if a1 then a.text(18,e+51,(aX and(aX..(R and', 'or''))or'')..(R or not aX and b(-8642)or''),318,16)end
a.btn(342,e+5,124,46,b(-8643)..C(ba[1]),function()u.tx(function()
local i=f.pr and f.pr[k]or f.rl or 0;f.pr=f.pr or{};if f.rl then for q=1,7 do f.pr[q]=f.pr[q]or f.rl end;f.rl=nil end
f.pr[k]=i==1 and-1 or i+1;return true end)end)e=e+A+4
end end
if e==70 then e=a.wrap(b(-8644),80,444,24)+8 end
local as,ak=E((B.address(g,h)-1)*100),ao.econState(H).id
e=a.wrap(b(-8645)..a.dollars(bz)..(at>0 and b(-8646)..a.dollars(at)or'')..b(-8647)..(as>0 and b(-8648)..as..'%'or b(-8649))..b(-8650)..(ak=='boom'and b(-8651)or ak=='decline'and b(-8652)or b(-8653))..'.',e+2,448,20,3)+6
e=t(D(e,500),566)local J=f.mg
a.btn(8,e,228,52,J and J.n or d.needsMan(f)and b(-8654)or b(-1242),function()a.screen='letsman'end)a.btn(244,e,228,52,b(-8655)..c..'/10'..(c<10 and b(-8656)..a.dollars(d.fixCost(g,f))or''),function()d.fix(g,h)end)
if f.k~='home'then
local aJ=d.value(g,h)a.text(16,e+58,b(-8657)..a.dollars(f.c or 0)..b(-8658),448,16)if not f.add and e+80+46<=694 then a.btn(8,e+80,464,46,b(-8659)..a.dollars(aJ),function()B.askSell(g,h)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[19]=function(b,d,aM,C,a)
return function()local g,h=d.at and d.at[1],d.at and d.at[2]local y,f=nil,nil
if g then y,f=d.grid(g,h)end
if not y then a.screen='town';return end
a.header(b(-1281),d.name(f))local e=a.wrap(b(-8660),74,444,23)+8
for H,z in ipairs(aM)do
a.card(8,e,464,122)a.bold(18,e+6,d.man(g,h,H),310,20)a.text(18,e+33,C(z[1])..' · '..a.dollars(d.manPay(g,H))..b(-151),310,17)a.wrap(C(z[4]),e+60,440,21,2)if f.mg and f.mg.t==H then a.text(340,e+16,b(-8661),124,18,true)
else a.btn(340,e+6,124,46,b(-1234),function()d.hire(g,h,H);a.screen='lets'end)end
e=e+128
end
if f.mg then a.btn(8,e+4,464,54,b(-8662),function()d.hire(g,h,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[20]=function(bj,b,bl,d,C,B,a)
return function()local g,h=d.at and d.at[1],d.at and d.at[2]local f=g and B.own[g]and B.own[g][h]if not f or f.k~='lot'then a.screen='town';return end
a.header(b(-8669),b(-8670))for c,z in ipairs(bl)do local a6=z[1]:sub(1,2)~='g:'or d.fit(g,bj[z[1]:sub(3)])a.btn(8,76+(c-1)*60,464,54,C(z[2])..(a6 and b(-8671)..a.dollars(a.Works.usual(g,a.Works.plan(g,h,'build',z[1],'me')))or b(-8672)),function()
if not a6 then a.err=b(-8615);return end
local ad,J=B.canBuild(g,h,z[1]);if ad then a.Works.tender(a.Works.plan(g,h,'build',z[1],'me'))else a.err=J end end)end
a.btn(8,562,464,54,b(-8673),function()d.want={g,h};a.open('business',2)end)
a.wrap(b(-8674),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[21]=function(ao,B,br,v,w,be)
return function(g)local aZ,aI,al={},{},B.plan(g)for i,A in ipairs(br(g))do
local am=be(g*7+A.tp,953+v(w()/28),al.n)for P=0,al.n-1 do local h=(am+P*5-1)%al.n+1;if not aI[h]and al[h].t=='house'and not(B.own[g]or{})[h]then aI[h]=A;A.at=h;break end end
end
for h=1,al.n do local f=al[h];if f.t=='obj'and ao.private(f.k)and be(g*19+h,954+v(w()/56),5)==1 then aI[h]=true;aZ[#aZ+1]=h end end
return aI,aZ
end
end,
[22]=function(d,B,a,p,D,E)
return function(c)local f,g,h=c.o,c.cid,c.i
local A=d.notice(g)[h]if type(A)=='table'then return A.price end
if f.t=='obj'then return a.Power.buyPrice(g,h)end
local j=B.landPrice(g,h)
if j then return D(10,E(j*(f.t=='house'and 1.6 or 1)))end
local bE=a.Items.homePrice(p.Cities()[g])or 400
return D(10,E(B.land(g,h)+bE*(f.t=='bank'and 3 or f.t=='club'and 1.6 or f.t=='church'and 1.4 or f.t=='own'and(f.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[23]=function(u,b,d,a,S,bq,ar,ae,U)
return function(c,j)if U(c)then return false end
if a.person.cash<j then a.err=b(-8710);return false end
if not S.spend(20)then return false end
return u.tx(function()local aE=d.least(c);local Q=j/aE
if Q>=1 then
bq(c,j);a.Odds.xp(8);d.line=Q>=1.6 and b(-8711)
or c.town and b(-8712)..a.dollars(j)..'.'or b(-8713)..a.dollars(j)..b(-8714)
return true
end
c.deal.t=(c.deal.t or 0)+1;ar(c)local aD=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if Q<0.4 then aD=aD-1;c.deal.t=c.deal.t+1 end
d.line=Q<0.4 and b(-8715)or Q<0.75 and b(-8716)or b(-8717)
if aD<=0 then c.deal.t=0;ae(c,10);d.line=d.line..b(-8718)else d.line=d.line..b(-8719)..aD..'.'end
return true
end)end
end,
[24]=function(u,b,d,a,S,M,ar,t,w,ae,U)
return function(c)if U(c)then return false end
if c.deal.day==w()then a.err=b(-8720);return false end
if(c.deal.m or 0)>=45 then a.err=b(-8721);return false end
if not S.spend(60)then return false end
return u.tx(function()c.deal.day=w();ar(c)if a.Odds.hit(d.coaxOdds(c))then c.deal.m=t(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);d.line=c.town and b(-8722)or b(-8723)
else d.line=({b(-8724),b(-8725),b(-8726),b(-8727)})[c.tm];if M(4)==1 then ae(c,5)end end
return true
end)end
end,
[25]=function(u,b,d,aO,a,S,aC,aU,ar,t,ae,U)
return function(c,ac)local V=a.Street.get()if U(c)then return false end
if ac==2 and#V.gang==0 then a.err=b(-8728);return false end
if(c.deal.f or 0)>=ac then a.err=b(-8729);return false end
if not S.spend(60)then return false end
return u.tx(function()aU(c,ac*6+(c.town and 10 or 0));aO.bond(c,-40)
if a.Odds.hit((d.pressOdds(c,ac)))then c.deal.a=nil;c.deal.f=ac;ar(c);a.Odds.xp(5);V.rep=t(100,V.rep+1);a.Politics.addFame(c.cid,-2)d.line=ac==2 and b(-8730)or b(-8731)
else ae(c,30);local aB=aC(c,b(-8063),60,12+ac*6,26+(c.town and 15 or 0))d.line=a.Odds.fame(c.cid)>=25 and b(-8732)or c.tm==2 and b(-8733)or b(-8734)
if aB then d.line=d.line..b(-8735)end end
return true
end)end
end,
[26]=function(u,ay,b,d,o,a,S,aj,aC,M,aU,D,t,w,ae,U)
return function(c,aw)local V,m=a.Street.get(),a.person
if(c.gone or 0)>0 then return U(c)and false end
if m.energy<30 then a.err=b(-5969);return false end
if not S.spend(180)then return false end
return u.tx(function()m.energy=m.energy-26;aU(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then m.health=D(4,m.health-30);d.line=b(-8736);ae(c,60);aC(c,b(-8737),120,50,45);return true end
V.kills=V.kills+1;V.rep=t(100,V.rep+8);V.ghost=w()+8+M(20)m.stress=aj(m.stress+35,0,100);m.mood=aj((m.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;d.bury(c.name)for i=#ay.contacts,1,-1 do if ay.contacts[i].name==c.name and ay.contacts[i].cid==c.cid then table.remove(ay.contacts,i)end end
local aB=aC(c,b(-6031),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,aB and-35 or-8)if aw=='j'then local P=o.j[c.cid]or{};o.j[c.cid]={g=(P.g or 0)+1,r=-30,v=w()+7}elseif c.town then a.Power.unseat(c.cid);o.v[c.cid]=w()+7;for i in pairs(o.o)do if i:find('^'..c.cid..':t')or i==c.key then o.o[i]=nil end end
else o.o[c.key]={g=(c.s.g or 0)+1,v=w()+7}end
if a.Past then a.Past.add(c.name..b(-8738),true)end
a.log(b(-8739),b(-8740)..c.name..'.')
d.line=(aw=='j'and b(-8741)or c.town and b(-8742)or b(-8743))..(aB and b(-8744)or'')
return true
end)end
end,
[27]=function(u,b,d,o,B,a)
return function(c,aF)local m,j,g=a.person,d.price(c),c.cid
if m.cash<j then a.err=b(-1273)..a.dollars(j-m.cash)..'.';return false end
return u.tx(function()local ad
if aF then ad=a.Biz.acquireExisting(g,c.o.k,c.o.u,j)else m.cash=m.cash-j;ad=a.Power.take(g,c.i,j)end
if not ad then return false end
if c.town then local ai,bN=a.Politics.ensureCityGov(g);a.Politics.treasury[g]=(bN or 0)+j;if c.o.t~='free'and c.o.t~='own'and not B.LAND[c.o.t]then a.Politics.addFame(g,-6)end end
o.o[c.dealKey]=nil;a.Town.touch();B.settle(g)
a.log(b(-3157),c.name..b(-8745)..a.dollars(j)..'.');a.screen='town';return true
end)end
end,
[28]=function(bi,b,d,aO,C,B,a,bs,bu,v,bA,bB,bC,D,t,U)
return function()local c=bu();if not c then return end
local aw=B.nameOf(c.cid,c.i)if c.gone>0 then
a.header(aw,c.role)a.wrap(d.line or(c.town and b(-8754)or b(-8755))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b(-8756),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bA(c,c.role..' · '..aw,c.town and b(-8757)or C(bi[c.tm]))
local a3,Y=d.ad(c),c.deal.a
a.bold(16,340,Y and b(-8758)..a.dollars(Y)or a3 and b(-8759)..a.dollars(d.price(c))or c.deal.f and b(-8760)or(c.deal.m or 0)>0 and b(-8761)or b(-8762),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b(-8763)..d.coaxOdds(c)..b(-8764)..d.pressOdds(c,1),448,16)local aF=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local L={}local function x(n,I,aT)L[#L+1]={b(n,I),aT}end
if Y or a3 then
if aF then x('Купить и вести дело','Buy and run it',function()d.buy(c,aF)end);x('Купить только стены','Buy the walls only',function()d.buy(c)end)else x('Купить за эту цену','Buy at this price',function()d.buy(c)end)end
end
if not Y then x('Назвать свою цену','Name your price',function()d.sum,d.line=d.sum or D(5,v(t(a.person.cash,(a.Odds.guess(d.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not Y then x('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()d.coax(c)end)end
x('Просто поговорить','Just talk',function()aO.openTalk(c)end)if c.town and not Y then x('Дать взятку мэру','Bribe the mayor',function()if not U(c)then a.Power.go({k='plot',i=c.i})end end)end
if not Y and#L<7 then x('Угрожать, чтобы продал','Threaten: sell it to me',function()d.press(c,1)end)end
if not Y and#L<7 then x('Прислать банду','Send the gang',function()d.press(c,2)end)end
a.wrap(bB(c),362,444,17,1)L[#L+1]={b(-1385),bC(c)}
bs(L)a.bottom(function()a.screen='town'end)end
end}