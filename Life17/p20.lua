return{[1]=function(b,T,e,P,a,R,t,u,S,z,ak,I)
return function(aK)local h,n=e.s.b,a.person;if not h then return 0 end
local aF=z((h.own or 0)+h.dep*0.04);local F=u(n.cash,aF);S(F)P.addFame(h.c,-35);if e.s.p then e.s.p.cr=t(5,e.s.p.cr-15)end
if(h.own or 0)>0 or h.lv==3 or F<aF then T.openCase(h.c,b(-10062),ak(t(500,(aF-F)*0.2)),30+((h.own or 0)>h.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b(-10063)..I(h.c)..'.')end
R(b(-6074),I(h.c)..': '..aK);e.s.b=nil
return F
end
end,
[2]=function(b,ax,e,U,a,L,o,aB,R,t,z,al)
return function(h,x)local j,l=aB(h.c),ax[h.lv]local aQ=e.loans(h)local N=e.depTarget(h);h.dep=t(0,z(h.dep+(N-h.dep)*(N>h.dep and 0.06 or 0.14)))
local F=aQ*l[3]/52-h.dep*0.045/52-35-(h.cap+h.dep)*0.011/52
local af=o(8)==1 and aQ*o(9)/1000*l[4]*(j=='decline'and 3 or j=='boom'and 0.5 or 1)or 0
if af>h.cap*0.02 then R(b(-6074),b(-10064)..a.dollars(z(af))..'.')end
h.w=al(z(F-af));h.cap=z(h.cap+h.w)local aT=(h.own or 0)/t(1,h.cap)h.tr=L(h.tr+(h.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[h.lv]-(aT>0.25 and 0.5 or 0)-(j=='decline'and 0.3 or 0)+(60-h.tr)*0.004,2,95)if x then x.bizProfit=(x.bizProfit or 0)+h.w end
if h.cap<t(2000,h.dep*0.03)then e.ruin(b(-10065));if x then x.stopReason=b(-10066)end;return end
local s=l[5]*(j=='decline'and 3 or 1)*(h.tr<35 and 3 or h.tr>70 and 0.6 or 1)*(aT>0.4 and 2.5 or 1)
if h.dep>h.cap and o(10000)<=s and not U.q[1]then
e.run(h);if x then x.stopReason=b(-10067)end
end
end
end,
[3]=function(e,a,q,p,bm,z)
return function()local B=q.S(a.hero);if not B or q.Cities()[B].ghost then return{}end
local E=e.cache;if E and E.c==B and E.d==p()and E.n==#e.s.r then return E.l end
local y,at={},{[B]=true}for Y,f in ipairs(e.s.r)do if f.a==B then at[f.b]=true elseif f.b==B then at[f.a]=true end end
for Y=1,5 do
local ag=q.roadPath(q.cityHex(B),function(k)local g=q.S(k);return g and not at[g]and not q.Cities()[g].ghost end)if not ag then break end
local N=q.S(ag[1]);at[N]=true
local A,c=q.Cities()[B],q.Cities()[N]local aS=A.railNet and A.railNet==c.railNet and A.station and c.station or false
if#ag<=16 then y[#y+1]={b=N,path=ag,old=aS,cost=z(bm(B,N,ag)*(aS and 1.15 or 1)),full=e.railFull(B,N,#ag-1)}end
if a.pause then a.pause()end
end
e.cache={c=B,d=p(),n=#e.s.r,l=y}return y
end
end,
[4]=function(w,b,e,a,q,R,S,z,aG,ak)
return function(g)local d,B=e.s,q.S(a.hero)if#d.r>=4 then a.err=b(-10078);return false end
local aC=g.old and g.cost or ak(g.cost*0.2);if aG(aC)then return false end
return w.tx(function()S(aC);local f={id=d.n,a=B,b=g.b,path=g.path,cost=g.cost,full=z(g.full),p=g.old and 100 or 0,paid=aC,q=g.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#g.path-1)}
d.n=d.n+1;d.r[#d.r+1]=f;e.cache=nil
R(b(-10079),e.line(f)..(g.old and b(-10080)or b(-10081)))
if a.Past then a.Past.add((g.old and b(-10082)or b(-10083))..e.line(f)..'.')end
return true
end)end
end,
[5]=function(a_,b,e,P,U,q,o,R,t,u,p,S,z,al)
return function(f,n,x)
if f.p<100 then
if f.stop and f.stop>p()then return end
local m=z(f.cost*0.8/f.weeks)if n.cash<m then if not f.dry then R(b(-10079),e.line(f)..b(-10084))end;f.dry=true;return end
f.dry=nil;S(m);f.paid=f.paid+m;f.p=u(100,f.p+100/f.weeks)if x then x.bizProfit=(x.bizProfit or 0)-m end
if f.p>=99.5 then f.p=100;q.layRail(f.path);P.addFame(f.a,20);P.addFame(f.b,20);a_.refresh()if not U.push('mg_open',{c=f.b,id=f.id,m=e.line(f)})then R(b(-10079),e.line(f)..b(-10085))end
if x then x.stopReason=b(-10086)end end
return
end
local F,H=e.take(f)if f.stop and f.stop>p()then F=0 else f.stop=nil end
F=F*(88+o(24))/100*(f.ex and 1.3 or 1);if f.ex then f.ex=f.ex-1;if f.ex<=0 then f.ex=nil end end
f.w=al(z(F-H));if f.w>=0 then n.cash=n.cash+f.w else S(-f.w)end
if x then x.bizProfit=(x.bizProfit or 0)+f.w end
if o(16)==1 then f.q=t(1,f.q-1)end
if f.q<=6 and o(1000)<=(7-f.q)*7 and not U.q[1]then U.push('mg_crash',{c=f.a,id=f.id,m=e.line(f)});f.stop=p()+21;if x then x.stopReason=b(-10087)end end
end
end,
[6]=function(e,P,U,L,o,aB,r,t,p,S,z,al)
return function(g,n,x)
g.reach=z(e.readers(g.c))local N=e.paperTarget(g);g.circ=t(200,z(g.circ+(N-g.circ)*(N>g.circ and 0.045 or 0.09)+g.circ*(o(7)-4)/200))g.cr=L(g.cr+(g.tone==1 and(82-g.cr)*0.012 or g.tone==2 and(22-g.cr)*0.016 or(34-g.cr)*0.014),3,97)
local j=aB(g.c);local ba=j=='decline'and 0.72 or j=='boom'and 1.2 or 1
local F=g.circ*0.042*ba*(({0.97,1.1,1})[g.tone])+(g.tone==3 and 70 or 0)g.w=al(z(F-185-g.circ*0.0135));if g.w>=0 then n.cash=n.cash+g.w else S(-g.w)end
if x then x.bizProfit=(x.bizProfit or 0)+g.w end
if r(p()/7)%8==0 then local m=g.cr>=60 and 2 or g.cr<25 and-1 or 1;for E in pairs(P.fame)do if m<0 or P.getFame(E)<60 then P.addFame(E,m)end end end
if o(1000)<=(g.tone==2 and 14 or g.tone==1 and 4 or 2)and not U.q[1]then e.suit(g)end
end
end,
[7]=function(w,b,e,a,R)
return function(am,aP)
local d,n,m=e.s,a.person,0
if am=='b'and d.b then m=e.bankValue(d.b)elseif am=='p'and d.p then m=e.paperValue(d.p)elseif am=='r'then local f=e.find(aP);if not f then return false end;m=e.railValue(f)else return false end
return w.tx(function()n.cash=n.cash+m;if am=='b'then d.b=nil elseif am=='p'then d.p=nil else local f,s=e.find(aP);if f.p>=100 then d.old=d.old or{};d.old[#d.old+1]=f.path end;table.remove(d.r,s)end
e.cache=nil;R(b(-10247),b(-2823)..a.dollars(m)..'.');return true
end)end
end,
[8]=function(b,e,a,r,p,I)
return function()local d,n=e.s,a.person
a.header(b(-10247),b(-10248)..a.money(n.cash))local c=a.wrap(b(-10249),76,444,23)+8
local function aA(av,A,bd)a.card(8,c,464,74,bd);a.bold(20,c+8,av,430,20);a.text(20,c+40,A,430,17);c=c+80 end
local h,g=d.b,d.p
aA(b(-6074)..(h and' · '..I(h.c)or''),h and b(-10250)..a.money(h.cap)..b(-10251)..a.money(h.dep)..b(-9031)..a.money(h.w)or b(-10252)..a.dollars(e.BANK)..b(-10253),function()a.screen='mg_bank'end)
aA(b(-10092)..(g and' · '..I(g.c)or''),g and b(-10254)..a.num(g.circ)..b(-9031)..a.money(g.w)or a.dollars(e.PAPER)..b(-10255),function()e.say=nil;a.screen='mg_paper'end)
for Y,f in ipairs(d.r)do aA(e.line(f),f.p<100 and b(-10256)..r(f.p)..'%'..(f.dry and b(-10257)or'')or f.stop and f.stop>p()and b(-10258)or b(-10259)..f.q..b(-10260)..a.money(f.w),function()e.id=f.id;a.screen='mg_line'end)end
if#d.r<4 then a.btn(8,c+2,464,54,b(-10261),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[9]=function(w,b,ax,e,i,a,V,ah,I)
return function()local h,n=e.s.b,a.person
a.header(b(-6074),h and I(h.c)or b(-10262))
if not h then
local c=a.wrap(b(-10263),84,444,26)+12
c=a.wrap(b(-10264),c,444,26)+16
a.btn(8,c,464,60,b(-10265)..a.dollars(e.BANK),V(b(-10266),b(-10267)..a.dollars(e.CHARTER)..b(-10268),e.openBank,b(-1268)))
a.bottom(a.go('mogul'));return
end
local c=78
local function M(ac,aJ)a.text(16,c,ac,270,18);a.bold(290,c,aJ,176,18);c=c+27 end
M(b(-10269),a.dollars(h.cap));M(b(-10270),a.dollars(h.dep));M(b(-10271),a.dollars(e.loans(h)));M(b(-10272),a.dollars(e.vault(h)));M(b(-10273),a.dollars(h.w))
ah(c,b(-10274),h.tr,100);c=c+32
a.text(16,c,b(-10275),440,18);c=c+26
for s=1,3 do local A=8+(s-1)*157;a.btn(A,c,150,48,i(ax[s][1]),function()w.tx(function()h.lv=s;return true end)end);if h.lv==s then a.box(A+3,c+3,144,42);a.box(A+4,c+4,142,40)end end
c=c+56
local v=h.cap>=400000 and 100000 or h.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b(-10276)..a.money(v),function()e.move(v)end);a.btn(244,c,228,48,b(-10277)..a.money(v),function()e.move(-v)end);c=c+56
c=a.wrap((h.own or 0)>0 and b(-10278)..a.dollars(h.own)..b(-10279)or b(-10280),c,444,21,2)+6
a.btn(8,c,228,48,b(-10281)..a.money(v),function()e.borrow(v)end);a.btn(244,c,228,48,b(-10282),function()e.borrow(-v)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b(-10283)..a.dollars(e.bankValue(h)),V(b(-10284),b(-10285),function()e.sell('b');a.screen='mogul'end,b(-849)))end
a.bottom(a.go('mogul'))end
end,
[10]=function(b,e,a,q,V,t,ak,I)
return function()local B=q.S(a.hero)a.header(b(-10079),B and not q.Cities()[B].ghost and b(-10286)..I(B)or'')local y=e.routes()if not y[1]then a.wrap(b(-10287),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b(-10288),78,444,22)+8
for Y,g in ipairs(y)do
a.card(8,c,464,84,V((g.old and b(-10289)or b(-10290))..I(g.b)..'?',g.old and b(-10291)..a.dollars(g.cost)..'.'or b(-10292)..a.dollars(g.cost)..'.',function()if e.lay(g)then a.screen='mogul'end end,g.old and b(-837)or b(-10293)))
a.bold(20,c+8,I(g.b)..' · '..a.money(g.cost),430,20)local f={a=B,b=g.b,full=g.full,cost=g.cost,q=10,fare=0};local ac,G=e.take(f)a.text(20,c+34,(g.old and b(-10294)or b(-10295).. 10+4*(#g.path-1))..b(-10296)..#g.path-1,430,17)
a.text(20,c+57,b(-10297)..a.money(ak(t(0,ac-G)*1.12))..b(-10298),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[11]=function(w,a1,b,e,i,a,V,ah,r,p,S,z,aG)
return function()local f=e.find(e.id);if not f then a.screen='mogul';return end
a.header(b(-10079),e.line(f))local c=82
local function M(ac,aJ)a.text(16,c,ac,270,18);a.bold(290,c,aJ,176,18);c=c+29 end
M(b(-10299),a.dollars(f.paid or f.cost))if f.p<100 then
M(b(-10300),a.dollars(z(f.cost*0.8/f.weeks)));ah(c,b(-8294),f.p,100,r(f.p)..'%');c=c+36
c=a.wrap(f.dry and b(-10301)or f.stop and f.stop>p()and b(-10302)..f.stop-p()or b(-10303),c,444,25)+12
else
M(b(-10273),a.dollars(f.w));M(b(-10304),f.q..'/10')if f.stop and f.stop>p()then M(b(-10305),tostring(f.stop-p()))end
c=a.wrap(f.q<=6 and b(-10306)or b(-10307),c,444,23)+8
a.text(16,c,b(-10308),440,18);c=c+26
for s=-1,1 do local A=8+(s+1)*157;a.btn(A,c,150,48,i(a1[s][1]),function()w.tx(function()f.fare=s;return true end)end);if(f.fare or 0)==s then a.box(A+3,c+3,144,42);a.box(A+4,c+4,142,40)end end
c=c+60
if f.q<10 then a.btn(8,c,464,52,b(-10309)..a.dollars(e.railFix(f)),function()local m=e.railFix(f);if not aG(m)then w.tx(function()S(m);f.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(f.p<100 and b(-10310)or b(-10311))..a.dollars(e.railValue(f)),V(b(-10312),e.line(f)..b(-10313)..a.dollars(e.railValue(f))..'.',function()e.sell('r',f.id);a.screen='mogul'end,b(-849)))
a.bottom(a.go('mogul'))end
end,
[12]=function(w,b,e,i,a6,a,V,ah,t,p,I)
return function()local g=e.s.p
a.header(b(-10092),g and I(g.c)or b(-10314))if not g then
local c=a.wrap(b(-10315),84,444,26)+16
a.btn(8,c,464,60,b(-10316)..a.dollars(e.PAPER),V(b(-10317),b(-10318),e.openPaper,b(-10319)))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b(-10320)..a.num(g.circ)..b(-1221)..a.dollars(g.w),448,19)ah(104,b(-10321),g.cr,100)for s=1,3 do local A=8+(s-1)*157;a.btn(A,136,150,46,i(a6[s][1]),function()w.tx(function()g.tone=s;return true end)end);if g.tone==s then a.box(A+3,139,144,40);a.box(A+4,140,142,38)end end
local c=a.wrap(e.say or g.tone==1 and b(-10322)or g.tone==2 and b(-10323)or b(-10324),192,444,22,4)+6
c=t(c,262)local aa=14-(p()-(g.d or-99))if aa>0 then a.text(16,c,b(-10325)..aa,448,19);c=c+36
else for k,l in ipairs(e.DO)do
local bt=not l[5]or l[5]()a.btn(8,c,464,50,'',function()e.act(k)end);a.bold(18,c+5,i(l[1]),440,18);a.text(18,c+27,bt and b(-10326)..l[2](g)..'%'or i(l[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b(-10327)..a.dollars(e.paperValue(g)),V(b(-10328),b(-10329),function()e.sell('p');a.screen='mogul'end,b(-849)))
a.bottom(function()e.say=nil;a.screen='mogul'end)end
end,
[13]=function(w,b,T,C,a,q,Z,bj,p)
return function(k)local l,j,n=C.DO[k],C.e,a.person
if not l or not C.ready()or k==6 and not j.me then return false end
if(T.prisonDays or 0)>0 then a.err=b(-10627);return false end
if l[2]and not Z()then a.err=b(-10628)..q.title(q.Cities()[j.c])..'.';return false end
local m=l[3]and l[3]()or 0
if bj(n,m)then return false end
return w.tx(function()local d,aK=l[4](n,j,m)if not d then a.err=aK;return false end
if not a.Week.spend(120)then return false end
n.cash=n.cash-m;j.did=p();C.say=d
a.log(b(-10591),C.name(k)..'. '..d);return true
end)end
end,
[14]=function(b,C,a,q,r,Z,bh,t,bi,p)
return function()local j=C.e;if not j then a.screen='deals';return end
a.header(b(-196),bi(j))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=j.n,cid=j.c,fem=j.f,age=(j.end_ or a.year)-j.by},j.cl>=70 and 1 or j.cl<25 and 2 or nil)a.bold(136,74,j.n,330,22)
local bf=C.title(j):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(bf..', '..(j.end_ or a.year)-j.by..b(-994),136,102,330,21,1)a.text(136,126,b(-10635)..q.title(q.Cities()[j.c])..(j.wed and b(-10636)..j.wed or''),332,17)
a.text(136,150,b(-10637)..j.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,r(j.cl*3.14),12)local c=204
if C.say then c=a.wrap(C.say,c,444,23,4)+6
else for s=#j.hist,t(1,#j.hist-3),-1 do a.bold(16,c,tostring(j.hist[s][1]),56,17);a.text(78,c,j.hist[s][2],384,17);c=c+23 end end
c=t(c+6,306)local function az()C.say=nil;a.screen='deals'end
if j.st then a.wrap(j.st=='dead'and b(-10638)or b(-10639),c,444,25);a.bottom(az);return end
if j.me or j.owe then a.text(16,c,j.me and b(-10640)..a.dollars(j.me)or b(-10641)..a.dollars(j.owe),448,18);c=c+26 end
if not C.ready()then a.text(16,c,b(-10642).. 14-p()+j.did,448,18);a.bottom(az);return end
for k,l in ipairs(C.DO)do if k<6 or j.me then
local d=l[2]and not Z()and b(-10643)or k==4 and b(-10644)..a.dollars(bh())..b(-10645)or l[3]and a.dollars(l[3]())or b(-10646)if l[2]and not Z()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()C.doit(k)end)end
a.bold(18,c+5,C.name(k),444,18);a.text(18,c+27,d,444,16);c=c+55
end end
a.bottom(az)end
end,
[15]=function(a2,aL,b,a4,i,a,a8,a9,r,t,u)
return function()local d,n=a2.s,a.person
local bp=a.Family.surname(n.name,false)a.header(b(-10890)..bp,b(-2633)..#d.heads+1)a.text(16,78,b(-10891)..d.hon,230,18);a.box(250,82,214,12);local K=r(a9(d.hon)*1.07);a.ink(d.hon>=0 and 357 or 357-K,82,t(1,K),12)
local c=106
if d.relic then a.text(16,c,b(-10892)..i(a4[d.relic][1]),448,18);c=c+26 end
if d.will then c=a.wrap(i(a8[d.will.k])..(d.will.k=='rich'and a.dollars(d.will.n)or'')..b(-10893)..d.will.by..b(-3366),c,444,23,2)+4 end
local y=d.heads
local ac,h=a.pager(644,#y,4)for k=ac,h do
local g=y[#y+1-k]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=g.n,cid=1,fem=g.f,age=u(70,g.d-g.b)})a.bold(122,c+10,g.n,340,20);a.text(122,c+38,g.b..'–'..g.d..' · '..i(aL[g.k]or aL.plain),340,18)
if g.w then a.wrapAt('«'..g.w..'»',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[16]=function(w,aw,b,T,e,i,a,q,o,u,p)
return function()local d,n=e.s,a.person
if not d.k or d.fin or d.n>=3 or p()-(d.did or-99)<28 then return false end
if(T.prisonDays or 0)>0 or not q.S(a.hero)then a.err=b(-11018);return false end
if not a.Week.spend(120)then return false end
return w.tx(function()d.did=p()if aw.try(d.k=='med'and 5 or d.k=='doc'and 4 or 6,10)then d.q=u(100,d.q+8);d.next=u(d.next,p()+10+o(20));e.say=b(-11019)else d.next=d.next-40;e.say=i(({{'2iC','2iC'},{'2iD','2iD'},{'2iE','2iE'}})[o(3)])end
return true
end)end
end,
[17]=function(a0,b,J,e,U,i,a,r,u,p)
return function()local d=e.s;if not d.k then a.screen='deals';return end
local g=J[d.k]a.header(b(-11017),i(g[1]))local c=a.wrap(i(g[2]),84,444,27)+14
a.text(16,c,b(-11026)..u(3,d.n)..b(-1745),448,19);c=c+30
a.text(16,c,b(-11027),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,r(260*(d.q or 0)/100),9);c=c+40
for k=1,u(3,d.n)do a.ink(18,c+8,7,7);c=a.wrapAt(i(U.defs['sq_'..d.k..k].t),38,c,420,24,1)+6 end
if d.fin then a.wrap(i(a0[d.fin]),c+8,444,26)
else
if e.say then c=a.wrap(e.say,c+8,444,24,4)+8 end
local aa=28-(p()-(d.did or-99))if d.n<3 then if aa>0 then a.text(16,c+8,b(-11028)..aa,448,18)else a.btn(8,c+8,464,58,i(g[3])..b(-11029),function()e.search()end)end
else a.wrap(b(-11030),c+8,444,25)end
end
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[18]=function(a)
return function(K)local n=a.person
if K.k=='rich'then return n.cash>=3000 or#a.Items.allProps()>0 and n.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif K.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif K.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(n.traits and n.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[19]=function(b,e,P,ay,i,a,q,L,ai,o,r,X)
return function(aV)local d,l,n=e.s,ai(),a.person;if not l then return''end
local g=d.q+o(17)-9
d.fin=g>=80 and 3 or g>=48 and 2 or 1
local Q=({4,18,40})[d.fin]for E,av in ipairs(q.Cities())do if not av.ghost and av.country==q.C(a.hero)then P.addFame(E,aV==1 and r(Q/4)or E==q.S(a.hero)and Q or r(Q/2))end end
d.inc=({1,10,35})[d.fin]+r(X(l)/8)*d.fin;d.left=({40,250,700})[d.fin]
n.mood=L((n.mood or 60)+({-8,15,35})[d.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[d.fin])end
if a.Clan and d.fin>=2 then a.Clan.s.m.opus=i(l.t)end
a.Past.add((d.fin==3 and b(-11253)or d.fin==2 and b(-11254)or b(-11255))..i(l.t)..'.',true)
return i(ay[l.id][d.fin])..(aV==1 and b(-11256)or'')end
end,
[20]=function(w,aw,b,T,e,a,ai,o,r,u,p,bl,bn,X,aW)
return function(ar)local d,l,n=e.s,ai(),a.person
if not bn()or(T.prisonDays or 0)>0 then return false end
if ar==3 then
local m=e.fee();if aw.need(n,m)or not a.Week.spend(60)then return false end
return w.tx(function()n.cash=n.cash-m;d.did=p();local g=d.q;e.say=(g>=70 and b(-11261)or g>=48 and b(-11262)or b(-11263))..b(-11264)..u(100,g+4)..'/100.';bl(4);return true end)
end
if n.energy<20 then a.err=b(-967);return false end
if not a.Week.spend(ar==1 and 180 or 120)then return false end
return w.tx(function()n.energy=n.energy-(ar==1 and 12 or 14);local au=X(l)if ar==1 then local aN=o(100)<=35+r(au/2)+a.Odds.s(6)*2;aW(5+r(au/34),aN and 2 or 0);e.say=aN and b(-11265)or b(-11266)
else local af=o(100)<=62-r(au/3);aW(10+r(au/25),af and-2 or 0);e.say=af and b(-11267)or b(-11268)end
return true
end)
end
end,
[21]=function(ab,b,J,e,aM,i,a,X)
return function()a.header(b(-11259),b(-11269))local c=a.wrap(b(-11270),76,444,22)+8
for k,l in ipairs(J)do
local m=X(l)if m>=aM then a.btn(8,c,464,84,'',function()a.confirm(i(l.t)..'?',i(l.x),function()e.start(k)end,b(-5106))end)else a.card(8,c,464,84)end
a.bold(18,c+4,i(l.t),444,19);a.wrapAt(i(l.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(ab.craftName(l.c[1]))..b(-11271)..a.lower(ab.craftName(l.c[2]))..': '..m..' / '..aM,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[22]=function(w,b,e,ay,i,a,L,ai,r,t,p,bk)
return function()local d,l=e.s,ai();if not l then return bk()end
a.header(b(-11259),i(l.t))local c=a.wrap(i(l.x),80,444,25)+8
for k=1,5 do a.box(16,c+4,14,14);if d.fin or k<d.st then a.ink(19,c+7,8,8)end;if k==d.st and not d.fin then a.bold(40,c,i(l.s[k]),420,19)else a.text(40,c,i(l.s[k]),420,19)end;c=c+28 end
c=c+6
if d.fin then
c=a.wrap(i(ay[l.id][d.fin]),c,444,26)+10
if(d.left or 0)>0 then c=a.wrap(b(-11272)..a.dollars(d.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b(-11273),function()e.s={inc=d.inc,left=d.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b(-3596),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,r(176*L(d.pr,0,100)/100),10);a.text(404,c,t(0,d.pr)..'%',66,18);c=c+30
if e.say then c=a.wrap(e.say,c,444,23,4)+8 end
local aa=7-(p()-(d.did or-99))
if d.turn then c=a.wrap(b(-11274),c,444,24)+8
elseif aa>0 then a.text(16,c,b(-11275)..aa,448,18);c=c+32
else
for k,g in ipairs({{{'2mC','2mC'},{'2mD','2mD'}},{{'2mE','2mE'},{'2mF','2mF'}},{{'2mG','2mG'}}})do
a.btn(8,c,464,50,'',function()e.work(k)end);a.bold(18,c+5,i(g[1]),444,18);a.text(18,c+27,g[2]and i(g[2])or a.dollars(e.fee())..b(-11281),444,16);c=c+56
end
end
a.btn(8,c,464,46,d.auto and b(-9956)or b(-9957),function()w.tx(function()d.auto=not d.auto or nil;return true end)end)
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[23]=function(b,J,e,i,a,aH)
return function()local d,v=e.s,e.stars();local m=0;for Y,l in ipairs(J)do if v[l.id]then m=m+1 end end
a.header(b(-11310),b(-11311)..m..b(-466)..#J)
local c=74
if d.k then local l=J[d.k]c=a.wrap((d.st==2 and b(-11312)or d.st==1 and b(-11313)or b(-11314))..i(l.t)..'. '..i(l.x),c,444,23)+6
else c=a.wrap(e.open()and b(-11315)or b(-11316),c,444,23)+6 end
for k,l in ipairs(J)do
local be=e.open()if be then a.btn(8,c,464,52,'',function()a.confirm(i(l.t)..'?',i(l.x),function()e.take(k)end,b(-11317))end)else a.card(8,c,464,52)end
aH(30,c+26,13,v[l.id]);a.bold(54,c+5,i(l.t),400,18);a.text(54,c+28,i(l.x),408,15);c=c+56
end
a.bottom(a.go(e.open()and'deals'or'self'))end
end,
[24]=function(ab,e,a,L,r,t,u)
return function()local n,m=a.person,0
local aj=a.Clan and a.Clan.s.m or{}
local function D(A)m=m+A end
D(u(20,r(ab.age(n)/4)));D(u(15,r(math.log(t(1,aj.top or n.cash))*1.3)));D(u(12,r((aj.fame or 0)/8)));D(aj.opus and 10 or 0);D(aj.mayor and 8 or 0)D(u(9,#a.Family.kids*3));D(a.Family.p and a.Family.p.st>=2 and 5 or 0);D(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local ae=a.Dream;for Y,g in ipairs(ae and ae.past or{})do D((g[2]or 0)*2)end;if ae and ae.s and ae.s.st then D(ae.s.st*2)end
if e.s.st==2 then D(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then D(4)end
D(-u(15,r((aj.cell or 0)/26)))return L(m,1,100)end
end,
[25]=function(b,i,a)
return function()local H={}if a.Dream and a.Dream.s and not a.Dream.s.st then H[#H+1]=b(-11344)..a.Dream.title()..b(-5087)end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then H[#H+1]=b(-11345)..i(a.Opus.LIST[a.Opus.s.k].t)..b(-11346)..a.Opus.s.st..b(-5889)end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then H[#H+1]=b(-11347)end
if a.Pal and a.Pal.e and a.Pal.e.me then H[#H+1]=b(-11348)..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then H[#H+1]=b(-11349)end
return H
end
end,
[26]=function(a3,ab,b,J,T,e,O,a5,i,a,q,r,t,aH,br)
return function()local n=a.person;if not n then a.screen='start';return end
local aO=a.Clan and a.Clan.hall()or{};local aD=aO[#aO];local s=aD and aD.n==n.name and aD.k or'plain'local bo=(n.birthY or 1900)*7+a.year
a.bold(16,8,b(-11350),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,q.shortPlace(a.hero)..' · '..a.year..b(-11351),448,16,true)a.line(10,73,470,73)a.bold(16,84,i(a3[s][bo%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);ab.portrait(20,c+5,n,1.38)
a.bold(180,c,n.name,286,22);a.text(180,c+30,ab.birthYear(n)..'–'..a.year,286,19)a.wrapAt((T.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b(-11352)..O.came()..b(-11353),180,c+130,284,22,1)
c=304
c=a.wrap(i(a5[s]),c,448,22,3)+4
local j=a.Pal and a.Pal.alive()and a.Pal.e
if j and j.cl>=40 then c=a.wrap(b(-11354)..j.n..'.',c,448,22,3)+4 end
local W=a.Foe and a.Foe.e
if W and not W.st and W.h>=30 then c=a.wrap(b(-11355)..W.n..'.',c,448,22,2)+4 end
local Q={}for k=2,#a.Past.life do local g=a.Past.life[k];if g[4]then Q[#Q+1]=g end end
for k=t(1,#Q-r((506-c)/46)),#Q do if c<520 then a.bold(16,c,tostring(Q[k][2]),54,17);c=a.wrapAt(Q[k][3],74,c,390,20,2)+3 end end
local aX=br()if aX[1]and c<530 then c=a.wrap(b(-11356)..table.concat(aX,', ')..'.',c+2,448,21,2)+4 end
local m=O.score()a.line(10,584,470,584);a.bold(16,594,O.verdict(m),350,22);a.bold(376,590,m..'/100',90,28)for k=0,4 do aH(34+k*40,644,15,m>=10+k*18)end
if e.s.k then a.text(230,634,i(J[e.s.k].t)..(e.s.st==2 and b(-11357)or b(-11358)),238,17)end
a.bottom(a.go('bio_end'))end
end,
[27]=function(b,J,e,O,i,a,q,o,r,u,p,aI)
return function(n,aE,bg)local d=e.s;local m=0;for Y in pairs(d.crew)do m=m+1 end
local s={4,3,1,2};local j;for Y,f in ipairs(s)do j=j or d.crew[f]end
a.Past.add(b(-11484)..i((aI()or J[1]).t)..'. '..a.dollars(aE)..'.',true)local v=a.Street and a.Street.get();if v then v.jobs=(v.jobs or 0)+3;v.rep=u(100,(v.rep or 0)+20);local ad=q.C(a.hero);if ad then v.heat[ad]=u(100,(v.heat[ad]or 0)+35)end end
n.cash=n.cash+aE;O.xp(60);e.s.n=(d.n or 0)+1;local bb=d.al or 0;e.close(true)e.s.due=j and{k=bg or(bb>=1 and o(2)==1 and'he_cop'or o(2)==1 and'he_back'or'he_loud'),d=p()+60+o(200),n=j.n,f=j.f,v=r(aE*0.12)}or nil
end
end,
[28]=function(w,b,e,O,an,i,a,L,o,r,Z,t,p)
return function(f)local d=e.s;if not Z()or d.crew[f]or(d.ask and d.ask[f]and p()-d.ask[f]<3)or not a.Week.spend(60)then if d.ask and d.ask[f]and not a.err then a.err=b(-11543)end;return false end
return w.tx(function()d.ask=d.ask or{};d.ask[f]=p()local m,W=a.Foe.somebody(nil,o(2)==1);local bs=6+o(16);local v=a.Street and a.Street.get().rep or 0
local X=L(o(7)+r((d.cut or 40)/18)+(v>=40 and 1 or 0),1,10)if(d.cut or 40)/4+O.s(5)<bs then e.say=m..b(-11544)
else d.low=t(d.low or 10,d.cut or 40);d.crew[f]={n=m,f=W and true or false,s=X,q=o(#an)};e.say=m..b(-11545)..(X>=8 and b(-11546)or X>=5 and b(-11547)or b(-11548))..b(-11549)..i(an[d.crew[f].q][1])..'.'end
return true
end)end
end,
[29]=function(w,b,e,O,i,a,q,o,r,Z,t,u,p)
return function()local d=e.s;if not Z()then return false end
if p()-(d.sd or-9)<4 then a.err=b(-11551);return false end
if not a.Week.spend(120)then return false end
return w.tx(function()d.sd=p()if o(100)<=78+O.s(6)*2-r((d.sc or 0)/5)then d.sc=u(100,(d.sc or 0)+9+O.s(6)+o(6));e.say=i(({{'2qW','2qW'},{'2qX','2qX'},{'2qY','2qY'}})[o(3)])
else d.sc=t(0,(d.sc or 0)-6);local v=a.Street and a.Street.get();local ad=q.C(a.hero);if v and ad then v.heat[ad]=u(100,(v.heat[ad]or 0)+5)end;e.say=b(-11555)end
return true
end)end
end,
[30]=function(b,e,an,ao,i,a,q,a7,bc,r,aI)
return function()local d,l=e.s,aI();if not l then return bc()end
a.header(i(l.t),q.title(q.Cities()[d.cid]))local c=72
for f=1,4 do
local j=d.crew[f];a.card(8,c,464,62)if j then a.Face.who(12,c+3,0.49,{name=j.n,cid=d.cid,fem=j.f});a.bold(78,c+4,j.n,290,18);a.text(78,c+41,i(an[j.q][1]),290,14);a.text(78,c+24,a.lower(i(ao[f]))..' · '..(j.s>=8 and b(-11565)or j.s>=5 and b(-11566)or b(-11567)),290,15);a.btn(374,c+8,90,46,b(-11568),function()e.fire(f)end)
else a.bold(20,c+7,i(ao[f]),270,19);a.text(20,c+32,b(-2647),270,16);a.btn(300,c+8,164,46,b(-11569),function()e.hire(f)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()e.cut(-5)end);a.text(76,c+12,b(-11570)..(d.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()e.cut(5)end);c=c+50
for k=1,3 do
local K=d.plan[k];a.btn(8,c,464,44,'',function()e.way(k)end);a.text(18,c+12,k..'. '..i(l.a[k])..': '..(K and i(a7[K][1])or b(-11571)),290,19)if K and(d.sc or 0)>=k*25 then local m=e.chance(k,K);a.text(310,c+13,m>=70 and b(-11572)or m>=50 and b(-11573)or m>=34 and b(-11574)or b(-11575),152,18,true)elseif K then a.text(310,c+13,b(-11576),152,16,true)end
c=c+46
end
a.text(16,c+2,b(-11577),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,r(290*(d.sc or 0)/100),9);c=c+25
if e.say then a.wrapAt(e.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b(-11578),function()e.scout()end)
a.btn(244,c,228,46,b(-11579)..a.dollars(l.gear),function()a.confirm(b(-11580),b(-11581)..a.dollars(l.gear)..'.',function()e.say=nil;e.go()end,b(-11582))end)
a.btn(8,642,464,40,'',function()a.confirm(b(-11583),b(-11584),function()e.close()end)end);a.text(8,652,b(-11585),464,17,true)
a.bottom(function()e.say=nil;a.screen='deals'end)end
end,
[31]=function(aY,aZ,b,e,ao,i,a,q,o,p)
return function(s,E)local d=e.s;local y={1,2,3,4,5,6}for k=6,2,-1 do local _=o(k);y[k],y[_]=y[_],y[k]end
d.at={y[1],y[2],y[3],y[4]};d.k,d.c,d.by,d.say=s,E or q.S(a.hero)or 1,p()+21,nil
local aR={}for bq=1,200 do
d.who,d.cl,d.g={},{},o(5)
for k=1,5 do d.who[k]={a={o(2)-1,o(2)-1,o(2)-1,o(2)-1}}end
local ap=d.who[d.g].a
local G={1,2,3,4};for k=4,2,-1 do local _=o(k);G[k],G[_]=G[_],G[k]end
for k=1,3 do d.cl[k]={G[k],ap[G[k]]}end
local as=o(2);d.cl[3+as]={G[o(3)],0};d.cl[3+as][2]=1-ap[d.cl[3+as][1]];d.cl[6-as]={G[4],ap[G[4]]}
local m,aq=0,0
for k=1,5 do if e.fits(k)then m=m+1 end;local aU=true;for _=1,3 do if d.who[k].a[G[_]]~=ap[G[_]]then aU=false end end;if aU then aq=aq+1 end end
if m==1 and(aq==2 or bq>120 and aq<=2)then break end
end
for k=1,5 do
local m,W;for Y=1,20 do m,W=a.Foe.somebody(nil,o(2)==1);if not aR[m:match('%S+$')]then break end end
aR[m:match('%S+$')]=1;local g=d.who[k];g.n,g.f,g.r,g.h=m,W and true or false,(s*3+k*2+o(2))%#ao+1,o(#aZ)end
e.sel=nil;a.filter=1;a.log(b(-11690),i(aY[s].t)..'.')end
end}