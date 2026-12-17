return{[1]=function(C,cd,ag,m,N,D,cB,I,J)
return function(p,i)local a7=ag.plan(p)local A=cB[p..':'..i]if A and A.plan==a7 then return A end
A={plan=a7,houses=0,works=0,land=0,police=false,smoke=0,green=0}cB[p..':'..i]=A
local an,n,bz=0,0,0
for l=(i-1)*cd+1,I(a7.n,i*cd)do
local E=a7[l]local h=E.t=='own'and E.o
local j=E.t=='obj'and E.open and E.k or h and h.k=='m'and not h.w and(tonumber(h.s)or h.s)or E.t
if E.t=='house'then A.houses=A.houses+1;an=an+(E.c or 5);n=n+1
elseif E.t=='obj'then A.works=A.works+1;an=an+(E.open and ag.grade(p,E.k,E.u)or 2);n=n+1
elseif E.t=='ruin'then bz=bz+1;A.land=A.land+1;an=an+1.5;n=n+0.5
elseif E.t=='free'or E.t=='wood'or E.t=='field'or h and(h.k=='lot'and(not h.b or h.b~='house'and h.b~='bld')or h.k=='clear')then A.land=A.land+1
else A.works=A.works+1 end
if j==4 then A.police=true elseif j==13 or j==15 or j==18 then A.smoke=A.smoke+1 elseif j=='park'or j=='sq'or j==12 or j==9 then A.green=A.green+1 end
if h and h.k=='shop'then A.smoke=A.smoke+1 end
end
A.cond=N(J(an/D(1,n)),1,10)A.wealth=N(C.base(p,i)+I(1,A.green)-(A.smoke>=3 and 1 or 0)-(bz>=12 and 2 or bz>=8 and 1 or 0),1,10)local q=m.Cities()[p]A.safe=N(J((q.d and q.d.safe or 5)+(A.wealth-5)*0.5+(A.police and 1 or 0)),1,10)
return A
end
end,
[2]=function(C,a,m)
return function(y,i)local p=y.cid
local q=m.Cities()[p]local A=C.info(p,i or C.firm(y))local Q=a.Street and a.Street.get()or{cop={},turf={}}
local S=a.Power
return a.Odds.calc(8,{{(A.wealth-5)*3,A.wealth>5 and{'Q*NÈ'}or{'=Õ*NÈ'}},{((q.d and q.d.safe or 5)-5)*2,{'KP e'}},{(S.law(p)-5)*0.8,S.law(p)>5 and{'DH[DN+'}or{'◊Ó*q√'}},
{A.police and 6 or 0,{' '}},{a.Street and a.Street.heat(p)/6 or 0,{' ˇ'}},{S.paid(p)and-12 or 0,{'+JO‘“˘AÀ@'}},{S.roofed(p)and-9 or 0,{'—çuhÊ…V'}},
{-(Q.turf[p]or 0)/12,{'˘ '}},{((y.level or 1)-1)*2,{'„*N'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[3]=function(x,C,b,ag,a,dp)
return function(y,i)local f,n=a.person,C.moveCost(y)if f.cash<n then return false,b('¯CQ ')..a.dollars(n-f.cash)..'.'end
local aQ=dp(y)return x.tx(function()if aQ then ag.own[y.cid][aQ]=nil;ag.touch()end
if not a.Power.settle(y,{d=i})then if aQ then ag.own[y.cid][aQ]={k='firm',f=y.id};ag.touch()end;a.err=b('–¢jW ∆.');return false end
f.cash=f.cash-n
a.log(b('˝'),y.name..b(':Wd*L’F')..C.name(y.cid,i)..'.')return true
end)end
end,
[4]=function(av,C,b,a,m,b_)
return function()
local h=C.pick
local y=h and h.id and b_()local R=m.S(a.hero)local p=y and y.cid or R
local q=p and m.Cities()[p]if not h or h.id and not y or not q or q.ghost then a.screen='business';return end
local aa=av.FORMATS[y and y.fmt or h.fmt]local bO=y and C.firm(y)a.header(y and b('–†rÌw◊÷')or b('ı SZ N≈&Ê?'),(y and y.name or b(aa[2],aa[3])..' ¬∑ '..a.dollars(aa[4]+av.start(aa[1])))..' ¬∑ '..m.title(q))
local n,c=C.count(p),76
for i=1,n do
local A=C.info(p,i)local b5,aH=C.raid(y or{cid=p,level=1},i)a.card(8,c,464,88,function()if not y then
a.confirm(b('˙ÊIq√dCR?'),b(aa[2],aa[3])..', '..C.name(p,i)..'. '..b('–†rÌw◊÷PW=Rˆ ')..b5..b('%. –¶ ')..a.dollars(aa[4]+av.start(aa[1]))..'.',function()
local au,k=C.open(p,h.fmt,i)if au then a.open('business',1)else a.err=k end
end,b('˙'))elseif i==bO then a.err=b('˝REÏCy.')elseif R~=p then a.err=b('¿L’»+Eo∆FB÷Pz«Z eÙ')
else a.confirm(b('¿L’AR?'),C.name(p,i)..b('FhÌw◊i')..b5..b('%PW=RˆG¿XXFdIAYO]')..a.dollars(C.moveCost(y))..'.',function()local au,k=C.move(y,i);if not au then a.err=a.err or k end end,b('¿'))end
end)if i==bO then a.ink(8,c+6,6,76)end
a.bold(22,c+7,C.name(p,i)..(n>1 and i>1 and' ¬∑ '..C.kind(i)or'')..(i==bO and b(' ¬∑ ')or''),330,20)a.bold(360,c+5,b5..'%',102,26,true)a.text(22,c+35,b('˝‡QÌ')..A.wealth..b(' ¬∑  ')..A.cond..b(' ¬∑  ')..A.safe,440,17)
a.text(22,c+60,#aH>0 and a.Odds.why(aH,3)or'',440,16)c=c+94
end
c=c+6
local S=a.Power
local bi=a.Politics.mayorCid==p
if R==p then
a.btn(8,c,464,54,b('¯JO‘“˘]')..(S.paid(p)and b('o…*De')or S.knownChief(p)==false and b('')or b('KUpT')),function()S.go({k='chief',back='shady'})end)
if not bi then a.btn(8,c+60,464,54,b('–ú—ç: ')..(S.roofed(p)and b('hÊ… ˇ¡z*')..S.roofed(p)or S.known(p)==false and b('')or b('KUpT')),function()S.go({k='roof',back='shady'})end)end
c=c+124
end
if c<620 then a.wrap(b('ı QZ N≈QM„FÿAJˆ[ˇÔ =Z OtOŒE≈R.'),c,444,22,3)end
a.bottom(function()if y then a.open('business',1)else a.open('business',3)end end)
end
end,
[5]=function(b,ag,a)
return function(p,l,E,aZ)local d
if E.t=='obj'then
if not E.open then d=b('')else local T=ag.grade(p,E.k,E.u);d=b('‡OC')..ag.word(T)..', '..T..'/10'end
elseif E.t=='house'then d=b('‡OC')..ag.word(E.c or 5)..', '..(E.c or 5)..'/10'elseif E.t=='own'then d=E.o.w and b('DHSF=RI')..E.o.w or E.o.k=='m'and b('KDH~ e')or b('')
else d=E.t~='hall'and E.t~='park'and E.t~='church'and b('')or b('')end
if aZ[l]then d=d..b(' ¬∑uHﬁ¡Ã')end
local h=E.t~='own'and a.Owner.of(p,l)if h and not h.town then d=d..' ¬∑ '..h.name end
return d
end
end,
[6]=function(C,b,ag,a,m,dy)
return function()local p=ag.cid or m.S(a.hero)local q=p and m.Cities()[p]if not q then a.screen='map';return end
ag.settle(p)local n=C.count(p)a.header(m.title(q)..b(': '),b('EN+F+TCATCo◊'))
local ax={}for i=1,n do ax[i]=C.name(p,i)end
a.tabs(ax)local i=a.filter
ag.d=i
if q.ghost then a.wrap(b('–óyIOt≈¡.'),212,444,26);a.bottom(a.go('town'));return end
local A=C.info(p,i)a.bold(16,212,b('–† ')..C.word(A.wealth)..(n>1 and', '..C.kind(i)or''),290,19)
a.btn(312,206,160,42,b('˜ ‚Ä∫'),function()a.open('town_sum',1)end)a.bar(246,b('˝'),A.wealth);a.bar(272,b('˝'),A.cond);a.bar(298,b('¿'),A.safe)a.text(16,327,b('–ñ~zZU ')..A.houses..b(' ¬∑z« ﬁO*')..A.works..b(' ¬∑uD ∆ ')..A.land,448,16)
local F=C.list(p,i)local a7,aZ=ag.plan(p),{}if p==m.S(a.hero)then aZ=a.Owner.notice(p)end
local u,s=a.pager(718,#F,6)for j=u,s do
local l=F[j].i
local c=352+(j-u)*60
a.card(8,c,464,55,function()ag.show(p,l);ag.back=nil end)a.bold(18,c+6,ag.nameOf(p,l),420,19)
a.text(18,c+31,dy(p,l,a7[l],aZ),420,16)a.bold(446,c+12,'‚Ä∫',22,26)end
a.bottom(a.go('town'))end
end,
[7]=function(G,_,a,m,B,I,b3,J,bD)
return function(t,dW)local i,q=_[t.k],m.Cities()[t.c]local aL=I(1.5,0.55+q.class*0.17+((q.d and q.d.care or 5)-5)*0.03)local dC=a.Civic.econState(q).id
if dC=='decline'then aL=aL*0.7 end
if a.Past and a.Past.ruinLevel(t.c)>20 then aL=aL*0.45 end
local dx=({0.6,0.9,1.15,1.4})[bD(t,t.o)+1]*(1-I(5,t.same or 0)*0.07)local dO=t.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local al=i[3]*0.85*(0.75+t.v*0.25)*aL*dx*dO*(0.4+t.r/100)*(1+I(4,b3(t))*0.12)*(1+G.craftLevel(a.person,i[7])/400)
if not dW then al=al*(80+B(40))/100 end
local am=i[3]*0.7*(0.8+t.v*0.2)+(t.m and 6+i[3]*0.1 or 0)if a.Block.has(t.c)then am=am*0.85 end
return J(al),J(am)end
end,
[8]=function(x,_,b,H,o,a,m)
return function(j,cq)local f,p=a.person,cq or m.S(a.hero);local i=_[j];local q=m.Cities()[p]
if q.class<i[4]then a.err=b('–óyI“Z JEˆG¯Ï@ e‘„Ù');return false end
for V,t in ipairs(H.l)do if t.c==p and t.k==j then a.err=b('–¢√CPf yIÏC∆.');return false end end
if#H.l>=30 then a.err=b('–¢h˘»q=O*ÏCL.');return false end
if f.cash<i[2]then a.err=b('¯CQ ')..a.dollars(i[2]-f.cash)..'.';return false end
return x.tx(function()f.cash=f.cash-i[2];H.l[#H.l+1]={k=j,c=p,v=1,r=40,o=1,same=0,y=a.year,m=cq and true or nil}
a.log(b('˜¡ '),o(i[1])..', '..m.title(q)..b(']ÍA&Ê.'));if a.Past then a.Past.add(o(i[1])..b(':^œ¡zREÂeC')..m.title(q)..'.')end
H.i=#H.l;return true
end)end
end,
[9]=function(x,_,b,o,a,m,bq,I,v,bD)
return function(t)
local f=a.person
if m.S(a.hero)~=t.c then a.err=b('‰=OCÂeC')..m.title(m.Cities()[t.c])..'.';return false end
if t.day==v()then a.err=b('˜ŒXPiyIÏCÓ“.');return false end
if f.energy<20 then a.err=b('¯ ~ QÃ.');return false end
if not bq.spend(120)then return false end
return x.tx(function()t.day=v();f.energy=f.energy-12;t.r=I(100,t.r+3)local s=1;for E=2,4 do if bD(t,E)>bD(t,s)then s=E end end
t.hint={m=a.year*12+a.current(),o=s}a.err=b('¿Up~A ˆÔ —çZ y˘CC&MXd]')..a.lower(o(_[t.k][6][s]))..'.'
return true
end)end
end,
[10]=function(_,b,e,H,o,a,m)
return function()local f,aO=a.person,H.net
a.header(o(_[aO][1])..b(': '),b('—Ñ~JiE*DN'))
a.btn(8,76,464,50,b('˝«Cq=OCV'),function()local n={};for V,r in ipairs(H.l)do n[r.k]=(n[r.k]or 0)+1 end;for O=1,#_ do local j=(aO+O-1)%#_+1;if(n[j]or 0)>=2 then H.net=j;a.page=1;return end end end)a.text(16,136,b('–¢j^N N& DG˜œ ˆ*+ È.'),448,17)
local F,du={},m.C(a.hero)for L,q in ipairs(m.Cities())do if not q.ghost and q.country==du and q.class>=_[aO][4]then local cu;for V,r in ipairs(H.l)do if r.c==L and r.k==aO then cu=true end end;if not cu then F[#F+1]=L end end end
local u,s=a.pager(628,#F,7)
if#F==0 then a.wrap(b('ı —ç€*DN≈iÏC’G˙DJfIqNO˘.'),180,444,26)end
for h=u,s do local L=F[h];local q=m.Cities()[L];local c=166+(h-u)*64
a.btn(8,c,464,58,m.title(q)..' ¬∑ '..a.Civic.econState(q).tag..' ¬∑ '..a.dollars(_[aO][2]),function()a.confirm(b('˙ÊI—Ñ~J?'),o(_[aO][1])..', '..m.title(q)..'. '..a.dollars(_[aO][2])..'.',function()e.open(aO,L);H.i=nil end,b('˙'))end)end
a.bottom(function()H.far=nil end)end
end,
[11]=function(x,_,b,e,H,o,a,m,dk,b3,J)
return function()if H.far and H.net then return dk()end
local f,p=a.person,m.S(a.hero);local q=p and m.Cities()[p]if q and q.ghost then p=nil end
a.header(b('–ó'),b('∆NÕFÕFÁdF—Ñr'))
a.bold(16,84,b('–ò€W=R]')..a.dollars(H.sum or 0),448,20)a.text(16,114,b('˛*y˘ e  œŒG˜N…Ù'),448,18)a.tabs({b('–ú'),b('˙')})
local t=H.i and H.l[H.i]if a.filter==1 and t then
local i=_[t.k];local u,s=e.week(t,true)a.bold(16,210,o(i[1])..', '..m.title(m.Cities()[t.c]),448,21)a.bar(240,b('˝ '),t.r,100)a.text(16,268,b('–ñ¡  ˆ ')..a.dollars(u)..b('FNXi')..a.dollars(s)..(t.last and b('F”◊[')..a.dollars(t.last)or''),448,17)
a.bold(16,298,b('–ßt=ﬂˆ:'),448,18)for E=1,4 do local ds=t.hint and t.hint.m==a.year*12+a.current()and t.hint.o==E
a.btn(8,324+(E-1)*52,464,47,(t.o==E and'‚óè 'or'‚óã ')..o(i[6][E])..(ds and b(' ›—ç€E&⁄')or''),function()x.tx(function()t.o=E;return true end)end)end
a.btn(8,536,464,50,b('¿wI ˆA›2 '),function()e.stand(t)end)a.btn(8,591,228,46,t.v>=4 and b('–ë„CÀﬁ')or b('–†fﬂ›')..a.dollars(e.cost(t)),function()if t.v>=4 then return end;if f.cash<e.cost(t)then a.err=b('¯CQ @Œ.');return end
x.tx(function()f.cash=f.cash-e.cost(t);t.v=t.v+1;return true end)end)a.btn(244,591,228,46,t.m and b('–£YﬂDŒ')or b('¯Ò⁄IDŒ'),function()x.tx(function()t.m=not t.m or nil;return true end)end)local b8=J(_[t.k][2]*(0.35+t.v*0.2)*(0.5+t.r/150))
a.btn(8,641,464,42,b('¿H»›')..a.dollars(b8),function()a.confirm(b('¿H»q=O?'),o(i[1])..'. '..b('˝ˆ ')..a.dollars(b8)..'.',function()x.tx(function()f.cash=f.cash+b8;table.remove(H.l,H.i);H.i=nil;return true end)end,b('¿'))end)
a.bottom(function()H.i=nil end);return
end
if a.filter==1 then
if#H.l==0 then a.wrap(b('–óyIqNQ…ˆMoesPLG˛*y˘ e  œŒ]ﬁC~A”TCˆG˙+UCq=OP NÕ eﬁ‘ˆM«z«FAKVÃ^V.'),220,444,26)end
local n={};for V,r in ipairs(H.l)do n[r.k]=(n[r.k]or 0)+1;if n[r.k]==2 then H.net=H.net and n[H.net]and n[H.net]>=2 and H.net or r.k end end
local u,s=a.pager(628,#H.l,6)if next(n)and H.net and(n[H.net]or 0)>=2 then a.btn(8,562,464,54,b('˜V]&ÊIz«Z e'),function()H.far=true;a.page=1 end)end
for j=u,s do local r=H.l[j];local c=208+(j-u)*58
a.card(8,c,464,53,function()H.i=j end)a.bold(20,c+5,o(_[r.k][1])..', '..m.title(m.Cities()[r.c]),440,18);a.text(20,c+29,b(' ')..r.r..b(' ¬∑W=R[')..a.dollars(r.last or 0)..(b3(r)>0 and b(' ¬∑ ')or''),440,16)end
elseif not p then a.wrap(b('˙Ê»+EjFC∆Iˆ.'),220,444,26)else
local c,F=208,{}for j,i in ipairs(_)do if a.year>=i[5]then F[#F+1]=j end end
local u,s=a.pager(628,#F,6)for h=u,s do local j=F[h];local i=_[j];do
a.btn(8,c,464,56,o(i[1])..' ¬∑ '..a.dollars(i[2])..(q.class<i[4]and b(' ¬∑WÏ@ e „')or b(' ¬∑  ')..a.dollars(i[3])..b('/')),function()if q.class<i[4]then e.open(j);return end
a.confirm(b('˙: ')..o(i[1])..'?',m.title(q)..'. '..b('–¶ ')..a.dollars(i[2])..b('G–ë’ oADŒEwHC[·V.'),function()if e.open(j)then a.filter=1 end end,b('˙'))
end);c=c+62 end end
end
a.bottom(a.back)end
end,
[12]=function(Z,H,a,m,b_)
return function()
local k,f,bR=H(),a.person,{'fo_rumor'}local function X(j,n)if j~=k.last then for V=1,n or 1 do bR[#bR+1]=j end end end
local O,y,a4=a.Jobs.current,b_(),a.Items.ownedHome[m.S(a.hero)or 0]if Z.mayorCid>0 then X('fo_audit',3)end
if O and Z.mayorCid==0 then X('fo_boss')end
if k.p=='law'then X('fo_fine',2);if k.r>=2 then X('fo_search',3)end
elseif k.p=='trade'then if y then if a.Biz.retail(y)then X('fo_price',3)end;X('fo_master',2)elseif O and k.r>=3 then X('fo_owner',3)end
elseif k.p=='power'then if y or a4 then X('fo_permit',3)end
else X('fo_night',3);if(y or a4)and k.h>=55 then X('fo_burn',2)end end
return bR
end
end,
[13]=function(x,aj,b,o,a,m,B,aV,dF,v)
return function(l)local i,k,f=aj.DO[l],aj.e,a.person
if not aj.alive()or not aj.ready()or(k.away or 0)>v()or k.d<(i[5]or 0)then return false end
if not m.S(a.hero)then a.err=b('–≠tRVÃP eÙ');return false end
local n=i[3]and i[3]()or 0
if aV(f,n)or not a.Week.spend(120)then return false end
return x.tx(function()f.cash=f.cash-n;k.did=v()local d=i[4](f,k,B(100)<=i[2](k));a.log(b('ı'),o(i[1])..'. '..d);dF(o(i[1]));aj.say=d
return true
end)end
end,
[14]=function(aj,b,M,o,a,cf,de,w,D,bj,v,J)
return function()local k=aj.e;if not k then a.screen='deals';return end
a.header(b('ı'),bj(k))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=k.n,cid=k.c,fem=k.f,age=aj.age(k)})a.bold(136,74,k.n,330,22);a.wrapAt(de(aj.title(k))..', '..aj.age(k)..b(' .'),136,102,330,21,2)
a.text(136,148,b('ı ')..k.h..'/100',160,18);a.text(300,148,b('˛Z”M')..k.d..'/100',168,18)a.box(136,172,150,12);a.ink(136,172,w(k.h*1.5),12);a.box(300,172,150,12);a.ink(300,172,w(k.d*1.5),12)local c=a.wrap(M.say(cf[k.why]or cf.blood,{f=k.f,n=k.n}),202,444,22,2)+4
if aj.say then c=a.wrap(aj.say,c,444,22,4)+6
else for j=#k.hist,D(1,#k.hist-2),-1 do a.bold(16,c,tostring(k.hist[j][1]),56,17);a.text(78,c,k.hist[j][2],384,17);c=c+23 end end
if k.st then a.bottom(a.go('deals'));return end
c=D(c+6,330)if(k.away or 0)>v()then a.wrap(b('ıN B¡√ÔL¡[')..(a.year+w((k.away-v())/365))..b(' XB~AIKÙ'),c,444,24);a.bottom(a.go('deals'));return end
if not aj.ready()then a.text(16,c,b('˜=ˆˇ*X L’z]').. 28-v()+k.did,448,18);a.bottom(function()aj.say=nil;a.screen='deals'end);return end
a.text(16,c,b('ı XFX NP VC=R:'),448,18);c=c+26
for l,i in ipairs(aj.DO)do
local cz=k.d<(i[5]or 0)local d=cz and b('ƒÿZ”QB')..i[5]or(i[3]and a.dollars(i[3]())..' ¬∑ 'or'')..(i[2](k)<100 and b(' ')..J(i[2](k))..'%'or b('+ÍS'))if cz then a.card(8,c,464,48)else a.btn(8,c,464,48,'',function()aj.doit(l)end)end
a.bold(18,c+4,o(i[1]),444,18);a.text(18,c+25,d,444,16);c=c+53
end
a.bottom(function()aj.say=nil;a.screen='deals'end)end
end,
[15]=function(G,c2,b,a,m,N,B,D,J)
return function(u,aw)local O,f=c2.current,a.person
if not O then return nil end
local A=u.m
if aw and B(12)<=(f.stats[5]or 5)+1 then A=A+D(1,J(A*0.6))end
local T=B(12)<=((f.stats[4]or 5)+(f.stats[3]or 5))/2+1 and 3 or B(6)==1 and 1 or 2
local n=A*u.n+J(O.weeklyPay*({0,0.1,0.25})[T])
local bc=({0,1,3})[T]+(u.k=='study'and T>1 and 3 or 0)f.cash=f.cash+n;f.energy=D(0,f.energy-12);f.mood=N((f.mood or 60)+T,0,100)if bc>0 then G.gainCraft(f,O.craftId or 3,bc)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b('ZÒHËÂG')..m.title(m.Cities()[u.c])..', '..u.n..b(' .: ')..'+'..a.dollars(n)..(bc>0 and b(',  +')..bc or'')..(T==1 and b('F’ yS')or'')
end
end,
[16]=function(aA,M,a,dL)
return function(k,t)local aa=M.defs[k.k]local E=M.options(k)[t[1]]if not E then return false end
local b0,f=E[2],a.person
if type(b0)=='table'and(b0.cash or 0)<0 and-b0.cash>f.cash*0.25 then return false end
local h,dN,dm,dc=M.q,a.screen,a.err,M.after
local df=f.cash
M.q,aA.busy={k},true
local au,g=pcall(M.choose,t[1])local dD=M.q;M.q,aA.busy=h,nil
for V,r in ipairs(dD)do if r~=k then h[#h+1]=r end end
a.screen,a.err,M.after=dN,dm,dc
if not au or not g or not k.r then return false end
local i=f.cash-df
dL(M.say(aa.t,k.a)..': '..a.lower(t[3])..(i~=0 and not t[3]:find('$',1,true)and' ('..(i>0 and'+'or'-')..a.dollars(math.abs(i))..')'or''))return true
end
end,
[17]=function(x,aA,b,a,F)
return function()a.header(b('¿'))
local c=a.wrap(b('–≠tVÃ^jFXd*DH√P TC=RG¯TCDHÀFwPf^UBNJ.'),74,444,22,3)+8
local a_=F()if not a_[1]then a.wrap(b('¿ËDG˙VCo+Zˆ DNO˘ X+UEANqFAoL∆Ò qO»—çN.'),c,444,24)end
local u,s=a.pager(528,#a_,6)for l=u,s do
local j,t=a_[l][1],a_[l][2]a.btn(8,c,464,56,'',function()x.tx(function()aA.on[j]=nil;aA.no[j]=1;return true end)end)a.bold(18,c+6,t[2],440,18);a.text(18,c+29,t[3],440,17);c=c+61
end
a.btn(8,600,464,54,aA.off and b('¿h÷A÷ˆ@:^N»wE¡')or b('¿h÷Aˆ@'),function()x.tx(function()aA.off=not aA.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[18]=function(C,ak,b,Z,H,M,a,aa,v)
return function()local d,f=H(),a.person
local T=d.q>=75 and 3 or d.q>=42 and 2 or 1
d.st=T;d.end_=v();local Y=aa(d).id
f.cash=f.cash+d.fund;d.fund=0
a.Past.add((T==3 and b('–úBÓf]')or T==2 and b('–úBKAÓf]')or b('–úB≈Óf]'))..C.title()..'.',true)if T>1 then
local ac=T-1
if Y=='th'or Y=='ex'or Y=='fo'then Z.addFame(d.home,20*ac)end
if Y=='ch'then Z.addFame(d.home,15*ac);if T==3 then f.cash=f.cash+600;a.Ring.get().ch[1]=true end end
if Y=='br'then ak.addContact(d.n,b(' '),d.c,45*ac)end
if Y=='ho'then local bn=a.Items;if not bn.ownedHome[d.home]then bn.ownedHome[d.home]={cond=6+ac*2,upkeep=5,tenant=false,rentRate=25}end;if bn.syncHousing then bn.syncHousing()end end
end
M.push('dr_'..Y..'_'..T,{n=d.n,f=d.f,c=d.home})end
end,
[19]=function(x,C,b,a,aa,B,D,I,v)
return function(l,cH)local d,f=C.on(),a.person
if not d or v()<d.rest or v()-d.did<10 or d.pr>=100 then return false end
local k=l==1 and 10 or 18
if f.energy<k+6 then if not cH then a.err=b('¯CQ XHD.')end;return false end
if not cH and not a.Week.spend(l==1 and 120 or 180)then return false end
return x.tx(function()d.did=v();f.energy=f.energy-k
local i=aa(d)
if l==1 then d.pr=I(100,d.pr+12);C.say=b('˝ : +12.')elseif B(100)<=C.odds()then d.pr=I(100,d.pr+30);d.q=I(100,d.q+1);C.say=b('¿! +30.')else d.pr=D(0,d.pr-4);f.stress=I(100,(f.stress or 0)+6);C.say=b('¯ : -4,  +6.')end
return true
end)end
end,
[20]=function(x,C,cW,G,b,o,a,v)
return function()a.header(b('–ë„[·'),b('XoBN'))local c=a.wrap(b('–ßVC◊iA+Dˇ*√˘]ﬁFKUoﬁA~ApÁ*HÔLTCDHÀ.'),74,444,22,3)+6
if C.free and v()<C.free then a.wrap(b('˜·N[Bˇ¡ YTG¯Uˆ ÿ÷NIL’z]')..C.free-v()..'.',c,444,24);a.bottom(a.go('deals'));return end
for j,i in ipairs(cW)do
local aQ;for V,h in ipairs(C.past)do if h[1]==j then aQ=true end end
local cw=aQ or i.last and G.age(a.person)>i.last-8
if cw then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(o(i.t)..'?',o(i.x)..' '..b('ıŒEK+wT[YE')..a.dollars(i.cost)..'.',function()x.tx(function()C.start(j);return true end);a.screen='dream'end,b('˝F—çt[·'))end)end
a.bold(18,c+6,o(i.t)..(aQ and b(' ¬∑ ')or cw and b(' ›ÏC≈V')or''),330,19);a.text(350,c+7,b(' ')..a.dollars(i.cost),114,16)a.wrapAt(o(i.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[21]=function(x,C,cY,c0,b,M,o,a,m,aa,w,D,v,b6)
return function()local d=C.s
if not d then return b6()end
local i=aa(d)a.header(o(i.t),d.st and o(cY[d.st])or b(' ')..d.ch..b('  4'))if d.st then a.wrap(M.say(c0[i.id][d.st],{n=d.n,f=d.f}),84,444,28)local U=365-(v()-(d.end_ or 0))
if U>0 then a.wrap(b('¯Uˆ  ÿ÷NIL’z]')..U..'.',560,444,22)else a.btn(8,596,464,54,b('–ú»J'),function()x.tx(C.another)end)end
a.bottom(a.go('deals'));return end
local L,u=i.ch[d.ch],{n=d.n,f=d.f,c=d.home}a.bold(16,74,o(L[1]),448,22)local c=a.wrap(M.say(L[2],u),104,444,23,4)+6
if v()<d.rest then
a.line(14,c,466,c);a.wrap(b('¿Ë]RE…VG–ì◊B&HV[L’z]')..d.rest-v()..b('G˙◊»@AÿÏCf.'),c+10,444,23);c=c+84
else
a.text(16,c,b('˜ ')..d.pr..b('  100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,w(240*d.pr/100),11);c=c+28
end
for V,h in ipairs((C.conds()))do
local au=h[2]>=h[3]a.box(16,c+4,14,14);if au then a.ink(19,c+7,8,8)end
a.text(40,c,h[1],290,18);a.text(336,c,h[3]==1 and(au and b('')or b(''))or(h[4]and a.dollars(h[2])..' / '..a.dollars(h[3])or a.num(w(h[2]))..' / '..h[3]),130,18);c=c+26
end
if C.say then c=a.wrap(C.say,c+2,444,22,2)end
c=D(c+4,330)local b7=v()>=d.rest and d.pr<100
if b7 then
local U=10-(v()-d.did)if U>0 then a.text(16,c+8,b('˜=ˆˇ* L’z]')..U,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()C.work(1)end);a.bold(18,c+4,o(i.w),440,18);a.text(18,c+25,b('2 ,  -10 ¬∑  +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()C.work(2)end);a.bold(18,c+4,o(i.b[1]),440,18);a.text(18,c+25,b('3 fFXHDI-18 ›ﬁB')..C.odds()..b('%: +30,  -4'),440,16);c=c+53
end
elseif d.pr>=100 and v()>=d.rest then
local V,a_=C.conds()if a_ then a.btn(8,c,464,56,b('¿'),function()if C.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b('˝RERdG˙DJŸI€Ft≈&@E÷Ù'),c,444,22)+6 end
end
a.text(16,c+4,b('˙ﬂ √RS:'),440,17);c=c+27
for l,n in ipairs({10,100,1000})do a.btn(8+(l-1)*156,c,150,44,a.dollars(n),function()if not C.save(n)then a.err=b('˛¡ .')end end)end
c=c+50
a.btn(8,c,464,44,d.auto and b('‰OQ[SˆW=Rˆ]ﬁ')or b('‰OQ[SˆW=Rˆ:WV'),function()x.tx(function()d.auto=not d.auto or nil;return true end)end);c=c+50
if c<=610 then
local bP=i.id=='br'and m.S(a.hero)~=d.c
if bP then a.btn(8,c,228,44,b('¿Î»oS'),function()a.sel=m.cityHex(d.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(bP and 244 or 8,c,bP and 228 or 464,44,b('˙Dﬂ'),function()a.confirm(b('˙Dﬂ?'),b('˙@ÕC@AÍƒÃG–ìXWU*WCV.'),C.drop,b('˙'))end)
end
a.bottom(function()C.say=nil;a.screen='deals'end)end
end,
[22]=function(B,v)
return function(y,g)local K={}if g.m=='gone'then return end
if g.owe and v()>=g.due then return'rv_back'end
if g.s<=12 then return'rv_fall'end
if g.m~='war'then K[1]='rv_price';if g.t==4 then K[2]='rv_price'end end
K[#K+1]='rv_poach';K[#K+1]='rv_order'if(g.k or 0)<2 and g.t~=1 then K[#K+1]='rv_dirt'end
if not g.m and(g.t~=4)then K[#K+1]='rv_pact'end
if g.s>=60 and g.sh<45 and y.acqK==0 then K[#K+1]='rv_buy'end
if B(4)==1 then K[#K+1]='rv_fire'end
for l=#K,1,-1 do if K[l]==g.last then table.remove(K,l)end end
return K[B(#K)]end
end,
[23]=function(x,av,b,e,M,o,a,B,aV,v,b2)
return function(y,l)
local g,i=e.of(y),e.DO[l]if not g or not i or g.m=='gone'or v()-(g.d or-99)<14 then return false end
local au=i[6]or i[5];if l==2 then au=i[5]end
if(l==2 or l==5)and au and not au(g)then a.err=b('˜f —çtœd.');return false end
local n=i[2](y)
if aV(y,n)or not a.Week.spend(90)then return false end
return x.tx(function()g.d=v();av.payFrom(y,n)local q,ca;if B(100)<=i[3](y,g)then q,ca=i[4](y,g)else q,ca=i[5](y,g)end
e.say=M.say(q,b2(y))..(ca or'');a.log(b('˜'),o(i[1])..'. '..e.say)
return true
end)end
end,
[24]=function(x,av,b,e,Z,H,M,a,B,dr,aV,v,b2)
return function(y,n)local g,f=e.of(y),a.person
if not g or g.m=='gone'or v()-(g.d or-99)<14 then return false end
if n<=0 or aV(y,n)or not a.Week.spend(60)then return false end
return x.tx(function()g.d=v();local h=n/e.ask(y);local u=b2(y)if g.foe then e.say=M.say(H('¬´–í–∞–º? –õ—É—á—à–µ —Å–æ–∂–≥—É¬ª, {—Å–∫–∞–∑–∞–ª|—Å–∫–∞–∑–∞–ª–∞} {n} –∏ {–¥–æ—Å—Ç–∞–ª|–¥–æ—Å—Ç–∞–ª–∞} —Å–ø–∏—á–∫–∏. –°–ø–∏—á–∫–∏ –æ—Ç—Å—ã—Ä–µ–ª–∏.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),u);return true end
if h>=1 then
av.payFrom(y,n);dr(y,g,130+B(80));Z.addFame(y.cid,4)e.say=M.say(H('{n} {–ø–æ—Å—Ç–∞–≤–∏–ª|–ø–æ—Å—Ç–∞–≤–∏–ª–∞} –ø–æ–¥–ø–∏—Å—å –∏ {—É–Ω—ë—Å|—É–Ω–µ—Å–ª–∞} –∫–æ—Ç–∞. –£–ª–∏—Ü–∞ –≤–∞—à–∞: –≥–æ–¥–∞ –Ω–∞ —Ç—Ä–∏, –ø–æ–∫–∞ –Ω–µ –ø—Ä–∏–¥—ë—Ç –∫—Ç–æ-—Ç–æ –Ω–æ–≤—ã–π.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),u)
a.Past.add(b('ıÀ@^LO]')..g.n..', '..a.dollars(n)..'.')elseif h>=0.75 then e.say=M.say(H('{n} –¥–æ–ª–≥–æ —Å–º–æ—Ç—Ä–∏—Ç –Ω–∞ —Ü–∏—Ñ—Ä—É. ¬´–ï—â—ë –Ω–µ–º–Ω–æ–≥–æ, –∏ —è –Ω–∞—á–Ω—É —Å–æ–±–∏—Ä–∞—Ç—å –≤–µ—â–∏¬ª.','{n} looks at the figure for a long time. "A little more and I shall start packing."'),u)
elseif h>=0.4 then e.say=M.say(H('¬´–≠—Ç–æ –∑–∞ –≤–∏—Ç—Ä–∏–Ω—É? –í–∏—Ç—Ä–∏–Ω–∞ –ø—Ä–æ–¥–∞—ë—Ç—Å—è –æ—Ç–¥–µ–ª—å–Ω–æ¬ª.','"Is that for the window? The window is sold separately."'),u)else g.k=(g.k or 0)-1;e.say=M.say(H('{n} —Å–º–µ—ë—Ç—Å—è —Ç–∞–∫, —á—Ç–æ –ø—Ä–∏—Ö–æ–¥–∏—Ç –∫–æ—Ç –ø–æ—Å–º–æ—Ç—Ä–µ—Ç—å.','{n} laughs so hard that the cat comes to see.'),u)end
a.log(b('˜'),a.dollars(n)..'. '..e.say)return true
end)end
end,
[25]=function(av,b,e,o,c7,a,N,w,D,v,J,an,d4)
return function()local y=av.firms[N(av.selIdx,1,D(1,#av.firms))];local g=e.of(y)if not y then a.screen='business';return end
a.header(b('˜'),y.name)
if not g or g.m=='gone'then a.wrap(g and b('–£“˘B…G–¶@iÿL»÷FÿDC∆EYE≈DV.')or b('¿ËiyIXOG¯YE“?'),84,444,27);if e.say then a.wrap(e.say,200,444,24,6)end;a.bottom(function()e.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=g.n,cid=y.cid,fem=g.f})a.bold(136,74,g.n,330,22);a.text(136,102,(g.foe and b(' ')or o(c7[g.t]))..', '..d4(g),332,17)a.text(136,128,g.m=='war'and b('–ò¡Mœo˘@')or g.m=='pact'and b('–¢Õ*Up E˘@')or b('–¢p SÌwd'),332,17)
a.text(136,152,b('ıBY[ÊË')..J(g.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,w(326*g.sh/100),10)local dj,dH=e.mult(y)local c=a.wrap(e.say or b('¿ÀQR*')..J(dj*100)..b('% MKdEJF˘@B')..J(dH*100)..b('%G˝Yˆ ƒM‡OCRF˘@FNˆˇ*A~BLOS.'),202,444,22,4)+6
c=D(c,296)local U=14-(v()-(g.d or-99))if U>0 then a.wrap(b('˜=ˆˇ*X L’z]')..U,c,444,23);a.bottom(function()e.say=nil;a.screen='business'end);return end
for l,i in ipairs(e.DO)do
local n,E=i[2](y),i[3](y,g)
a.btn(8,c,464,48,'',function()e.act(y,l)end)a.bold(18,c+4,o(i[1]),440,18);a.text(18,c+25,(n>0 and a.dollars(n)or b('’z@Œ'))..' ¬∑ '..(E>=100 and b('+ÍS')or b(' ')..E..'%')..b(' ¬∑ 1,5 '),440,16);c=c+53
end
e.sum=e.sum or an(e.turn(y)*2)a.text(16,c+2,b('ıÀﬂRELOSÔB˘@]')..a.dollars(e.sum),448,17);c=c+26
local Q=an(e.turn(y)*0.5)a.btn(8,c,110,44,'-'..a.money(Q),function()e.sum=D(5,e.sum-Q)end);a.btn(124,c,110,44,'+'..a.money(Q),function()e.sum=e.sum+Q end)
a.btn(240,c,232,44,b('¿'),function()e.bid(y,e.sum)end)a.bottom(function()e.say=nil;a.screen='business'end)end
end,
[26]=function(x,b,e,Z,a,m,N,w,ao,ap,aW,ae)
return function()local f,p=a.person,m.S(a.hero);local q=p and m.Cities()[p]if not q or q.ghost or(q.class or 1)<3 then a.err=b('–ëÒÌ&Ê…ˆMÂ„Z e:PzL≈@ALMPJ@Ù');return false end
if f.traits and f.traits.record then a.err=b('˜^‡ˆ ÒÌ&ÊI≈ﬁG˙NTFUp⁄F”ˇÙ');return false end
if aW(e.BANK)then return false end
return x.tx(function()
ap(e.BANK);e.s.b={c=p,cap=e.BANK-e.CHARTER,dep=0,lv=2,tr=N(42+w(Z.getFame(p)/4),20,65),own=0,w=0,y=a.year}ao(b('–ë'),ae(p)..b(']ÍA&ÊG¿L÷P◊uh¡ ÈV‹”~‘ÎQFCo Q.'))
if a.Past then a.Past.add(b('˙ÊMœ*ÒFe ')..ae(p)..'.')end
return true
end)end
end,
[27]=function(b,aC,e,Z,a,ao,D,I,ap,J,an,ae)
return function(aH)local s,f=e.s.b,a.person;if not s then return 0 end
local b4=J((s.own or 0)+s.dep*0.04);local al=I(f.cash,b4);ap(al)Z.addFame(s.c,-35);if e.s.p then e.s.p.cr=D(5,e.s.p.cr-15)end
if(s.own or 0)>0 or s.lv==3 or al<b4 then aC.openCase(s.c,b('˛ '),an(D(500,(b4-al)*0.2)),30+((s.own or 0)>s.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b('–õƒ ÒFe ')..ae(s.c)..'.')end
ao(b('–ë'),ae(s.c)..': '..aH);e.s.b=nil
return al
end
end,
[28]=function(b,bJ,e,M,a,N,B,bW,ao,D,J,bl)
return function(s,ab)local k,i=bW(s.c),bJ[s.lv]local cy=e.loans(s)local az=e.depTarget(s);s.dep=D(0,J(s.dep+(az-s.dep)*(az>s.dep and 0.06 or 0.14)))
local al=cy*i[3]/52-s.dep*0.045/52-35-(s.cap+s.dep)*0.011/52
local a0=B(8)==1 and cy*B(9)/1000*i[4]*(k=='decline'and 3 or k=='boom'and 0.5 or 1)or 0
if a0>s.cap*0.02 then ao(b('–ë'),b('˝YOÌJ BNO˘P XO —ÑG˜rÿ')..a.dollars(J(a0))..'.')end
s.w=bl(J(al-a0));s.cap=J(s.cap+s.w)local cF=(s.own or 0)/D(1,s.cap)s.tr=N(s.tr+(s.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[s.lv]-(cF>0.25 and 0.5 or 0)-(k=='decline'and 0.3 or 0)+(60-s.tr)*0.004,2,95)if ab then ab.bizProfit=(ab.bizProfit or 0)+s.w end
if s.cap<D(2000,s.dep*0.03)then e.ruin(b('œz@ŒWC‡JŸFÏC√~rI€Ù'));if ab then ab.stopReason=b('ı  ')end;return end
local j=i[5]*(k=='decline'and 3 or 1)*(s.tr<35 and 3 or s.tr>70 and 0.6 or 1)*(cF>0.4 and 2.5 or 1)
if s.dep>s.cap and B(10000)<=j and not M.q[1]then
e.run(s);if ab then ab.stopReason=b('–£PŒEÒËL=IE◊')end
end
end
end,
[29]=function(e,a,m,v,dJ,J)
return function()local p=m.S(a.hero);if not p or m.Cities()[p].ghost then return{}end
local L=e.cache;if L and L.c==p and L.d==v()and L.n==#e.s.r then return L.l end
local K,bB={},{[p]=true}for V,g in ipairs(e.s.r)do if g.a==p then bB[g.b]=true elseif g.b==p then bB[g.a]=true end end
for V=1,5 do
local a6=m.roadPath(m.cityHex(p),function(l)local h=m.S(l);return h and not bB[h]and not m.Cities()[h].ghost end)if not a6 then break end
local az=m.S(a6[1]);bB[az]=true
local r,c=m.Cities()[p],m.Cities()[az]local cE=r.railNet and r.railNet==c.railNet and r.station and c.station or false
if#a6<=16 then K[#K+1]={b=az,path=a6,old=cE,cost=J(dJ(p,az,a6)*(cE and 1.15 or 1)),full=e.railFull(p,az,#a6-1)}end
if a.pause then a.pause()end
end
e.cache={c=p,d=v(),n=#e.s.r,l=K}return K
end
end,
[30]=function(x,b,e,a,m,ao,ap,J,aW,an)
return function(h)local d,p=e.s,m.S(a.hero)if#d.r>=4 then a.err=b('–ßVCeFBiXG¿⁄ˆ OD ÏC≈KV.');return false end
local bf=h.old and h.cost or an(h.cost*0.2);if aW(bf)then return false end
return x.tx(function()ap(bf);local g={id=d.n,a=p,b=h.b,path=h.path,cost=h.cost,full=J(h.full),p=h.old and 100 or 0,paid=bf,q=h.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#h.path-1)}
d.n=d.n+1;d.r[#d.r+1]=g;e.cache=nil
ao(b('–ñR’+[e'),e.line(g)..(h.old and b(']eB…F∆C —ÑVZ‹DZ.')or b(']L÷*R ¡ HdÔeWsdEK~.')))
if a.Past then a.Past.add((h.old and b('˛@BR’+[e]')or b('¯QBR’+[e]'))..e.line(g)..'.')end
return true
end)end
end,
[31]=function(aX,b,e,Z,M,m,B,ao,D,I,v,ap,J,bl)
return function(g,f,ab)
if g.p<100 then
if g.stop and g.stop>v()then return end
local n=J(g.cost*0.8/g.weeks)if f.cash<n then if not g.dry then ao(b('–ñR’+[e'),e.line(g)..b(']NWsuQTFDHËDJ.'))end;g.dry=true;return end
g.dry=nil;ap(n);g.paid=g.paid+n;g.p=I(100,g.p+100/g.weeks)if ab then ab.bizProfit=(ab.bizProfit or 0)-n end
if g.p>=99.5 then g.p=100;m.layRail(g.path);Z.addFame(g.a,20);Z.addFame(g.b,20);aX.refresh()if not M.push('mg_open',{c=g.b,id=g.id,m=e.line(g)})then ao(b('–ñR’+[e'),e.line(g)..b(']OC&Ê€.'))end
if ab then ab.stopReason=b('ıBeB&Ê·')end end
return
end
local al,am=e.take(g)if g.stop and g.stop>v()then al=0 else g.stop=nil end
al=al*(88+B(24))/100*(g.ex and 1.3 or 1);if g.ex then g.ex=g.ex-1;if g.ex<=0 then g.ex=nil end end
g.w=bl(J(al-am));if g.w>=0 then f.cash=f.cash+g.w else ap(-g.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+g.w end
if B(16)==1 then g.q=D(1,g.q-1)end
if g.q<=6 and B(1000)<=(7-g.q)*7 and not M.q[1]then M.push('mg_crash',{c=g.a,id=g.id,m=e.line(g)});g.stop=v()+21;if ab then ab.stopReason=b('˛«OCo…*e')end end
end
end,
[32]=function(e,Z,M,N,B,bW,w,D,v,ap,J,bl)
return function(h,f,ab)
h.reach=J(e.readers(h.c))local az=e.paperTarget(h);h.circ=D(200,J(h.circ+(az-h.circ)*(az>h.circ and 0.045 or 0.09)+h.circ*(B(7)-4)/200))h.cr=N(h.cr+(h.tone==1 and(82-h.cr)*0.012 or h.tone==2 and(22-h.cr)*0.016 or(34-h.cr)*0.014),3,97)
local k=bW(h.c);local aZ=k=='decline'and 0.72 or k=='boom'and 1.2 or 1
local al=h.circ*0.042*aZ*(({0.97,1.1,1})[h.tone])+(h.tone==3 and 70 or 0)h.w=bl(J(al-185-h.circ*0.0135));if h.w>=0 then f.cash=f.cash+h.w else ap(-h.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+h.w end
if w(v()/7)%8==0 then local n=h.cr>=60 and 2 or h.cr<25 and-1 or 1;for L in pairs(Z.fame)do if n<0 or Z.getFame(L)<60 then Z.addFame(L,n)end end end
if B(1000)<=(h.tone==2 and 14 or h.tone==1 and 4 or 2)and not M.q[1]then e.suit(h)end
end
end,
[33]=function(x,b,e,a,m,ao,ap,J,aW,ae)
return function()local p=m.S(a.hero);local q=p and m.Cities()[p]if not q or q.ghost or(q.class or 1)<2 then a.err=b('–óyICU‡AA·Ì+ˆFh¡ NÙ');return false end
if aW(e.PAPER)then return false end
return x.tx(function()ap(e.PAPER);local cI=J(e.readers(p));e.s.p={c=p,reach=cI,circ=J(cI*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}ao(b('–ì'),b('¿L÷WZLPR^ Q√PW…OG–ïENÀ~AY˘ÈL.'))
if a.Past then a.Past.add(b('˙Uoœ[„[VFe ')..ae(p)..'.')end;return true
end)end
end,
[34]=function(x,b,e,a,ao)
return function(aG,Y)
local d,f,n=e.s,a.person,0
if aG=='b'and d.b then n=e.bankValue(d.b)elseif aG=='p'and d.p then n=e.paperValue(d.p)elseif aG=='r'then local g=e.find(Y);if not g then return false end;n=e.railValue(g)else return false end
return x.tx(function()f.cash=f.cash+n;if aG=='b'then d.b=nil elseif aG=='p'then d.p=nil else local g,j=e.find(Y);if g.p>=100 then d.old=d.old or{};d.old[#d.old+1]=g.path end;table.remove(d.r,j)end
e.cache=nil;ao(b('–ë„CDÁ'),b('¿HﬁÿB')..a.dollars(n)..'.');return true
end)end
end,
[35]=function(b,e,a,w,v,ae)
return function()local d,f=e.s,a.person
a.header(b('–ë„CDÁ'),b('Â√RC')..a.money(f.cash))local c=a.wrap(b('–óyIÿD»L÷ RUZ DNi~A‡QÃP XZ &Ù'),76,444,23)+8
local function bS(q,r,bg)a.card(8,c,464,74,bg);a.bold(20,c+8,q,430,20);a.text(20,c+40,r,430,17);c=c+80 end
local s,h=d.b,d.p
bS(b('–ë')..(s and' ¬∑ '..ae(s.c)or''),s and b(' ')..a.money(s.cap)..b(' ¬∑  ')..a.money(s.dep)..b(' ¬∑W=R[')..a.money(s.w)or b(' ')..a.dollars(e.BANK)..b(' ›ÏC@AAÏCL÷'),function()a.screen='mg_bank'end)
bS(b('–ì')..(h and' ¬∑ '..ae(h.c)or''),h and b(' ')..a.num(h.circ)..b(' ¬∑W=R[')..a.money(h.w)or a.dollars(e.PAPER)..b(' ¬∑z@Œ JF◊DAd'),function()e.say=nil;a.screen='mg_paper'end)
for V,g in ipairs(d.r)do bS(e.line(g),g.p<100 and b('DHTÃF&UE')..w(g.p)..'%'..(g.dry and b(' ¬∑W @Œ')or'')or g.stop and g.stop>v()and b('K’BD⁄')or b(' ')..g.q..b('/10 ¬∑W=R[')..a.money(g.w),function()e.id=g.id;a.screen='mg_line'end)end
if#d.r<4 then a.btn(8,c+2,464,54,b('¿Hﬂ~AÀﬂR’ƒˆze'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[36]=function(x,b,bJ,e,o,a,aw,be,ae)
return function()local s,f=e.s.b,a.person
a.header(b('–ë'),s and ae(s.c)or b('ƒi@AA'))
if not s then
local c=a.wrap(b('–õˆAyM@Fiﬁ¡CPzYzeG¿ËjPL⁄F—çtCREoVG˛BL∆ˆFÂXz@IhXMÙ'),84,444,26)+12
c=a.wrap(b('–ßs CNﬁ¡CzYFs „ChÓIAs @C‡¡ÃP^—ÑÙ'),c,444,26)+16
a.btn(8,c,464,60,b('˙ÊIÒÌ›')..a.dollars(e.BANK),aw(b('˙ ?'),b('–ò  ')..a.dollars(e.CHARTER)..b(' ¡MoﬁOFQAAˆD«G˙DJdCDÒ STJZ.'),e.openBank,b('˙')))
a.bottom(a.go('mogul'));return
end
local c=78
local function W(u,ah)a.text(16,c,u,270,18);a.bold(290,c,ah,176,18);c=c+27 end
W(b('ı '),a.dollars(s.cap));W(b('ı ˆ'),a.dollars(s.dep));W(b('–†ﬁÿzY'),a.dollars(e.loans(s)));W(b('–õ  —Ñ'),a.dollars(e.vault(s)));W(b('¿hÓIB=Rˆ'),a.dollars(s.w))
be(c,b('˝'),s.tr,100);c=c+32
a.text(16,c,b('˛z»zY:'),440,18);c=c+26
for j=1,3 do local r=8+(j-1)*157;a.btn(r,c,150,48,o(bJ[j][1]),function()x.tx(function()s.lv=j;return true end)end);if s.lv==j then a.box(r+3,c+3,144,42);a.box(r+4,c+4,142,40)end end
c=c+56
local Q=s.cap>=400000 and 100000 or s.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b('ı ')..a.money(Q),function()e.move(Q)end);a.btn(244,c,228,48,b('–ó ')..a.money(Q),function()e.move(-Q)end);c=c+56
c=a.wrap((s.own or 0)>0 and b('ıPÚ Ïz@Œ ')..a.dollars(s.own)..b('G˙ —çZ +ˆMiAS.')or b('–ò^—ÑBÿ⁄IA’ G–ïÚÒÌVF”ÃMB¡.'),c,444,21,2)+6
a.btn(8,c,228,48,b('ı⁄I^—ÑB')..a.money(Q),function()e.borrow(Q)end);a.btn(244,c,228,48,b('ı'),function()e.borrow(-Q)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b('¿H»ÒÌ›')..a.dollars(e.bankValue(s)),aw(b('¿H»Ò?'),b('ı◊AƒM wŒOsG–ú ÓFAi€Ù'),function()e.sell('b');a.screen='mogul'end,b('¿')))end
a.bottom(a.go('mogul'))end
end,
[37]=function(b,e,a,m,aw,D,an,ae)
return function()local p=m.S(a.hero)a.header(b('–ñR’+[e'),p and not m.Cities()[p].ghost and b('  ')..ae(p)or'')local K=e.routes()if not K[1]then a.wrap(b('˙ˆBRj AÀﬁ:WÏ@ œ*e^ze*^Ÿ=.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b('–†RiMYIeG˜HË¡M=RAASˆW=Rˆ ∆z@G–ò@L^T XWB◊FÈ D.'),78,444,22)+8
for V,h in ipairs(K)do
a.card(8,c,464,84,aw((h.old and b('˛ﬂe]')or b('˜Hﬂe]'))..ae(h.b)..'?',h.old and b('˝Dˆˇ[eFI7  10ÔÃ^BN]')..a.dollars(h.cost)..'.'or b('˜Nu⁄[DF‡JdCE=RG–ïÚ@A√QÃFDHËDÒVÔŒE')..a.dollars(h.cost)..'.',function()if e.lay(h)then a.screen='mogul'end end,h.old and b('˛')or b('˜')))
a.bold(20,c+8,ae(h.b)..' ¬∑ '..a.money(h.cost),430,20)local g={a=p,b=h.b,full=h.full,cost=h.cost,q=10,fare=0};local u,E=e.take(g)a.text(20,c+34,(h.old and b('Àﬂ&Uˆ')or b('UF=RI').. 10+4*(#h.path-1))..b(' ¬∑  ')..#h.path-1,430,17)
a.text(20,c+57,b('@L wˇ W=Rˆ ')..a.money(an(D(0,u-E)*1.12))..b('  '),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[38]=function(x,c_,b,e,o,a,aw,be,w,v,ap,J,aW)
return function()local g=e.find(e.id);if not g then a.screen='mogul';return end
a.header(b('–ñR’+[e'),e.line(g))local c=82
local function W(u,ah)a.text(16,c,u,270,18);a.bold(290,c,ah,176,18);c=c+29 end
W(b('ı'),a.dollars(g.paid or g.cost))if g.p<100 then
W(b('ıW=RˆWBDHÀ'),a.dollars(J(g.cost*0.8/g.weeks)));be(c,b('–ì'),g.p,100,w(g.p)..'%');c=c+36
c=a.wrap(g.dry and b('˝@ŒWVG–†CMoJ‹NˆMzZd.')or g.stop and g.stop>v()and b('–†&iDMˇ¡z]')..g.stop-v()or b('–†RiG˝@AXM √RËj.'),c,444,25)+12
else
W(b('¿hÓIB=Rˆ'),a.dollars(g.w));W(b('˜‡OC'),g.q..'/10')if g.stop and g.stop>v()then W(b('¿’BDMˇ¡z'),tostring(g.stop-v()))end
c=a.wrap(g.q<=6 and b('–†RiDÊG¯B·Á Ó…ˆM«O.')or b('¿ILTG˜·Ê*If@]OCUs.'),c,444,23)+8
a.text(16,c,b('–ë:'),440,18);c=c+26
for j=-1,1 do local r=8+(j+1)*157;a.btn(r,c,150,48,o(c_[j][1]),function()x.tx(function()g.fare=j;return true end)end);if(g.fare or 0)==j then a.box(r+3,c+3,144,42);a.box(r+4,c+4,142,40)end end
c=c+60
if g.q<10 then a.btn(8,c,464,52,b('¿LRﬂI›')..a.dollars(e.railFix(g)),function()local n=e.railFix(g);if not aW(n)then x.tx(function()ap(n);g.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(g.p<100 and b('–ëHﬂA”»›')or b('¿H»e ›'))..a.dollars(e.railValue(g)),aw(b('¿?'),e.line(g)..b('ÔjzM')..a.dollars(e.railValue(g))..'.',function()e.sell('r',g.id);a.screen='mogul'end,b('¿')))
a.bottom(a.go('mogul'))end
end,
[39]=function(x,b,e,o,c8,a,aw,be,D,v,ae)
return function()local h=e.s.p
a.header(b('–ì'),h and ae(h.c)or b('V¡·P◊DIB…A@'))if not h then
local c=a.wrap(b('–ë„[VBoˆ DNƒG˝@ŒuhdMsdFQER —çHF€MLOU‹qˇˇ … ÒG–ò BSCUEÿKDI^.'),84,444,26)+16
a.btn(8,c,464,60,b('˙U»V ›')..a.dollars(e.PAPER),aw(b('˙U»V?'),b('˜·ÁFBA=pF&pWCTG¿L÷Cy˘iMÂÓ€.'),e.openPaper,b('˙')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b('–¢ ')..a.num(h.circ)..b(' ›B=Rˆ ')..a.dollars(h.w),448,19)be(104,b('˝'),h.cr,100)for j=1,3 do local r=8+(j-1)*157;a.btn(r,136,150,46,o(c8[j][1]),function()x.tx(function()h.tone=j;return true end)end);if h.tone==j then a.box(r+3,139,144,40);a.box(r+4,140,142,38)end end
local c=a.wrap(e.say or h.tone==1 and b('–ß∆d*VCÍM¡ „FATˆM€G¯E≈N.')or h.tone==2 and b('˛huHﬁ¡Ã^NFBULC·VG–ò ˇCUM^.')or b('ı◊DAU„iAh◊…ˆG–ßTQRI…V.'),192,444,22,4)+6
c=D(c,262)local U=14-(v()-(h.d or-99))if U>0 then a.text(16,c,b('˜=ˆˇ[SO[L’z]')..U,448,19);c=c+36
else for l,i in ipairs(e.DO)do
local d5=not i[5]or i[5]()a.btn(8,c,464,50,'',function()e.act(l)end);a.bold(18,c+5,o(i[1]),440,18);a.text(18,c+27,d5 and b('2 fB›ﬁB')..i[2](h)..'%'or o(i[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b('¿H»V ›')..a.dollars(e.paperValue(h)),aw(b('¿H»V?'),b('¯U* ÏChJFt+r»Es.'),function()e.sell('p');a.screen='mogul'end,b('¿')))
a.bottom(function()e.say=nil;a.screen='mogul'end)end
end,
[40]=function(x,b,aC,S,a,m,R,aV,v)
return function(l)local i,k,f=S.DO[l],S.e,a.person
if not i or not S.ready()or l==6 and not k.me then return false end
if(aC.prisonDays or 0)>0 then a.err=b('˙ˆBÿ„E»ﬁO.');return false end
if i[2]and not R()then a.err=b('˝[—ç€E+EhQ]')..m.title(m.Cities()[k.c])..'.';return false end
local n=i[3]and i[3]()or 0
if aV(f,n)then return false end
return x.tx(function()local d,aH=i[4](f,k,n)if not d then a.err=aH;return false end
if not a.Week.spend(120)then return false end
f.cash=f.cash-n;k.did=v();S.say=d
a.log(b('˝'),S.name(l)..'. '..d);return true
end)end
end,
[41]=function(b,S,a,m,w,R,dw,D,bj,v)
return function()local k=S.e;if not k then a.screen='deals';return end
a.header(b('˝'),bj(k))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=k.n,cid=k.c,fem=k.f,age=(k.end_ or a.year)-k.by},k.cl>=70 and 1 or k.cl<25 and 2 or nil)a.bold(136,74,k.n,330,22)
local bv=S.title(k):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(bv..', '..(k.end_ or a.year)-k.by..b(' .'),136,102,330,21,1)a.text(136,126,b('–ñ¡: ')..m.title(m.Cities()[k.c])..(k.wed and b(' ¬∑   ')..k.wed or''),332,17)
a.text(136,150,b('˝ ')..k.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,w(k.cl*3.14),12)local c=204
if S.say then c=a.wrap(S.say,c,444,23,4)+6
else for j=#k.hist,D(1,#k.hist-3),-1 do a.bold(16,c,tostring(k.hist[j][1]),56,17);a.text(78,c,k.hist[j][2],384,17);c=c+23 end end
c=D(c+6,306)local function bQ()S.say=nil;a.screen='deals'end
if k.st then a.wrap(k.st=='dead'and b('˝«BVG–òDhA‡JrFNÎ» LIj.')or b('ıiﬁÿ≈RrG–ú ÓFˇ¡uh¡M&ÊS.'),c,444,25);a.bottom(bQ);return end
if k.me or k.owe then a.text(16,c,k.me and b('ı  ')..a.dollars(k.me)or b('ıjzYi')..a.dollars(k.owe),448,18);c=c+26 end
if not S.ready()then a.text(16,c,b('–£TyIUBL’z]').. 14-v()+k.did,448,18);a.bottom(bQ);return end
for l,i in ipairs(S.DO)do if l<6 or k.me then
local d=i[2]and not R()and b('„EAD')or l==4 and b(' ')..a.dollars(dw())..b('  ')or i[3]and a.dollars(i[3]())or b('2 ')if i[2]and not R()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()S.doit(l)end)end
a.bold(18,c+5,S.name(l),444,18);a.text(18,c+27,d,444,16);c=c+55
end end
a.bottom(bQ)end
end,
[42]=function(aA,_,b,c4,o,a,da,db,w,D,I)
return function()local d,f=aA.s,a.person
local dV=a.Family.surname(f.name,false)a.header(b('–†: ')..dV,b('KYOC')..#d.heads+1)a.text(16,78,b('–ß∆IHB')..d.hon,230,18);a.box(250,82,214,12);local ac=w(db(d.hon)*1.07);a.ink(d.hon>=0 and 357 or 357-ac,82,D(1,ac),12)
local c=106
if d.relic then a.text(16,c,b('–ò ˇËZX]')..o(c4[d.relic][1]),448,18);c=c+26 end
if d.will then c=a.wrap(o(da[d.will.k])..(d.will.k=='rich'and a.dollars(d.will.n)or'')..b(',  ')..d.will.by..b(' '),c,444,23,2)+4 end
local K=d.heads
local u,s=a.pager(644,#K,4)for l=u,s do
local h=K[#K+1-l]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=h.n,cid=1,fem=h.f,age=I(70,h.d-h.b)})a.bold(122,c+10,h.n,340,20);a.text(122,c+38,h.b..'‚Äì'..h.d..' ¬∑ '..o(_[h.k]or _.plain),340,18)
if h.w then a.wrapAt('¬´'..h.w..'¬ª',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[43]=function(x,bI,b,aC,e,o,a,m,B,I,v)
return function()local d,f=e.s,a.person
if not d.k or d.fin or d.n>=3 or v()-(d.did or-99)<28 then return false end
if(aC.prisonDays or 0)>0 or not m.S(a.hero)then a.err=b('˝[—ç€E+EÓIÂeÙ');return false end
if not a.Week.spend(120)then return false end
return x.tx(function()d.did=v()if bI.try(d.k=='med'and 5 or d.k=='doc'and 4 or 6,10)then d.q=I(100,d.q+8);d.next=I(d.next,v()+10+B(20));e.say=b('¯TË+fG¯B €-t÷OÃ.')else d.next=d.next-40;e.say=o(({{'ıj JrIAOŒE≈ÎJG–¢ÌˆÃF√B+ˆ.'},{'¿Y[NUeF O‘’@ XFA€MEKXÙ'},{'¿DG¯Eof LI€C&M LyZ.'}})[B(3)])end
return true
end)end
end,
[44]=function(cX,b,af,e,M,o,a,w,I,v)
return function()local d=e.s;if not d.k then a.screen='deals';return end
local h=af[d.k]a.header(b('–¢'),o(h[1]))local c=a.wrap(o(h[2]),84,444,27)+14
a.text(16,c,b('˜=UW@]')..I(3,d.n)..b('  3'),448,19);c=c+30
a.text(16,c,b('¿'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,w(260*(d.q or 0)/100),9);c=c+40
for l=1,I(3,d.n)do a.ink(18,c+8,7,7);c=a.wrapAt(o(M.defs['sq_'..d.k..l].t),38,c,420,24,1)+6 end
if d.fin then a.wrap(o(cX[d.fin]),c+8,444,26)
else
if e.say then c=a.wrap(e.say,c+8,444,24,4)+8 end
local U=28-(v()-(d.did or-99))if d.n<3 then if U>0 then a.text(16,c+8,b('–ò»UBÿL’z]')..U,448,18)else a.btn(8,c+8,464,58,o(h[3])..b(' ¬∑ 2 '),function()e.search()end)end
else a.wrap(b('˙DJ[K=O*G˙uh¡Mj.'),c+8,444,25)end
end
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[45]=function(a)
return function(ac)local f=a.person
if ac.k=='rich'then return f.cash>=3000 or#a.Items.allProps()>0 and f.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif ac.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif ac.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(f.traits and f.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[46]=function(b,e,Z,bL,o,a,m,N,aa,B,w,aF)
return function(cM)local d,i,f=e.s,aa(),a.person;if not i then return''end
local h=d.q+B(17)-9
d.fin=h>=80 and 3 or h>=48 and 2 or 1
local ar=({4,18,40})[d.fin]for L,q in ipairs(m.Cities())do if not q.ghost and q.country==m.C(a.hero)then Z.addFame(L,cM==1 and w(ar/4)or L==m.S(a.hero)and ar or w(ar/2))end end
d.inc=({1,10,35})[d.fin]+w(aF(i)/8)*d.fin;d.left=({40,250,700})[d.fin]
f.mood=N((f.mood or 60)+({-8,15,35})[d.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[d.fin])end
if a.Clan and d.fin>=2 then a.Clan.s.m.opus=o(i.t)end
a.Past.add((d.fin==3 and b('˝REAJŸ]')or d.fin==2 and b('˝REAq√@]')or b('˝REA÷EHÕ]'))..o(i.t)..'.',true)
return o(bL[i.id][d.fin])..(cM==1 and b(' –êpBˇME‘ÔiˇVC∆CEs.')or'')end
end,
[47]=function(x,bI,b,aC,e,a,aa,B,w,I,v,dI,b7,aF,ba)
return function(bt)local d,i,f=e.s,aa(),a.person
if not b7()or(aC.prisonDays or 0)>0 then return false end
if bt==3 then
local n=e.fee();if bI.need(f,n)or not a.Week.spend(60)then return false end
return x.tx(function()f.cash=f.cash-n;d.did=v();local h=d.q;e.say=(h>=70 and b('–óQÌYJu⁄IƒMAK”~PXG')or h>=48 and b('–óQ^ÎJ]˚–ñœ¸G–ò‘ÎJFCYTG')or b('–óQ‘J~‘XG¿&Z ∆ÿÎJ ‡JdG'))..b('ıirN~FtRG˛∆Ef ')..I(100,h+4)..'/100.';dI(4);return true end)
end
if f.energy<20 then a.err=b('¯Ïÿ&[i20 XHD.');return false end
if not a.Week.spend(bt==1 and 180 or 120)then return false end
return x.tx(function()f.energy=f.energy-(bt==1 and 12 or 14);local bC=aF(i)if bt==1 then local cs=B(100)<=35+w(bC/2)+a.Odds.s(6)*2;ba(5+w(bC/34),cs and 2 or 0);e.say=cs and b('˜ŒXP¡ ~ŸIjG–¢ÁCAqr…ˆ.')or b('–ú=@dG–óQEL=R»≈h¡Ã.')
else local a0=B(100)<=62-w(bC/3);ba(10+w(bC/25),a0 and-2 or 0);e.say=a0 and b('–ëDHÔ XZ ∆Ciq~r.')or b('–ëDEAKA≈d.')end
return true
end)
end
end,
[48]=function(G,b,af,e,cc,o,a,aF)
return function()a.header(b('˝ '),b('XdFÿœ¡'))local c=a.wrap(b('¿⁄IUFy„EVFœA«ÁG¯ÏÿsyE≈OC35  100ÔˇI‡ÒVÃF√BfWCV.'),76,444,22)+8
for l,i in ipairs(af)do
local n=aF(i)if n>=cc then a.btn(8,c,464,84,'',function()a.confirm(o(i.t)..'?',o(i.x),function()e.start(l)end,b('¯'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,o(i.t),444,19);a.wrapAt(o(i.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(G.craftName(i.c[1]))..b('  ')..a.lower(G.craftName(i.c[2]))..': '..n..' / '..cc,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[49]=function(x,b,e,bL,o,a,N,aa,w,D,v,b6)
return function()local d,i=e.s,aa();if not i then return b6()end
a.header(b('˝ '),o(i.t))local c=a.wrap(o(i.x),80,444,25)+8
for l=1,5 do a.box(16,c+4,14,14);if d.fin or l<d.st then a.ink(19,c+7,8,8)end;if l==d.st and not d.fin then a.bold(40,c,o(i.s[l]),420,19)else a.text(40,c,o(i.s[l]),420,19)end;c=c+28 end
c=c+6
if d.fin then
c=a.wrap(o(bL[i.id][d.fin]),c,444,26)+10
if(d.left or 0)>0 then c=a.wrap(b('¿hdMW=Rˆ ')..a.dollars(d.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b('¯»UCR'),function()e.s={inc=d.inc,left=d.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b('˜'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,w(176*N(d.pr,0,100)/100),10);a.text(404,c,D(0,d.pr)..'%',66,18);c=c+30
if e.say then c=a.wrap(e.say,c,444,23,4)+8 end
local U=7-(v()-(d.did or-99))
if d.turn then c=a.wrap(b('–® q√@G¯B €-tTÃ.'),c,444,24)+8
elseif U>0 then a.text(16,c,b('˜=ˆˇ*N L’z]')..U,448,18);c=c+32
else
for l,h in ipairs({{{'–†&»ˇQRd'},{'3 fFXHDI-12 ›=@dFÿe'}},{{'–†&»ÓDH'},{'2 fFXHDI-14 ¬∑PœCpFÓ… JN'}},{{'¿Î»QÀ'}}})do
a.btn(8,c,464,50,'',function()e.work(l)end);a.bold(18,c+5,o(h[1]),444,18);a.text(18,c+27,h[2]and o(h[2])or a.dollars(e.fee())..b(' ¬∑^S N‹KV'),444,16);c=c+56
end
end
a.btn(8,c,464,46,d.auto and b('‰OQ[SˆW=Rˆ]ﬁ')or b('‰OQ[SˆW=Rˆ:WV'),function()x.tx(function()d.auto=not d.auto or nil;return true end)end)
a.bottom(function()e.say=nil;a.screen='self'end)end
end,
[50]=function(b,af,e,o,a,b9)
return function()local d,Q=e.s,e.stars();local n=0;for V,i in ipairs(af)do if Q[i.id]then n=n+1 end end
a.header(b('–ò'),b('¡ ')..n..b('  ')..#af)
local c=74
if d.k then local i=af[d.k]c=a.wrap((d.st==2 and b('¿: ')or d.st==1 and b('˜p…d]')or b('ı : '))..o(i.t)..'. '..o(i.x),c,444,23)+6
else c=a.wrap(e.open()and b('˙ÿoF⁄IÿuL÷CAy˘G–ó¡i‡ˆÃWŒﬁ.')or b('–ò·OCLMuL÷CAy˘BU*O.'),c,444,23)+6 end
for l,i in ipairs(af)do
local br=e.open()if br then a.btn(8,c,464,52,'',function()a.confirm(o(i.t)..'?',o(i.x),function()e.take(l)end,b('–ë'))end)else a.card(8,c,464,52)end
b9(30,c+26,13,Q[i.id]);a.bold(54,c+5,o(i.t),400,18);a.text(54,c+28,o(i.x),408,15);c=c+56
end
a.bottom(a.go(e.open()and'deals'or'self'))end
end,
[51]=function(G,e,a,N,w,D,I)
return function()local f,n=a.person,0
local A=a.Clan and a.Clan.s.m or{}
local function X(r)n=n+r end
X(I(20,w(G.age(f)/4)));X(I(15,w(math.log(D(1,A.top or f.cash))*1.3)));X(I(12,w((A.fame or 0)/8)));X(A.opus and 10 or 0);X(A.mayor and 8 or 0)X(I(9,#a.Family.kids*3));X(a.Family.p and a.Family.p.st>=2 and 5 or 0);X(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local C=a.Dream;for V,h in ipairs(C and C.past or{})do X((h[2]or 0)*2)end;if C and C.s and C.s.st then X(C.s.st*2)end
if e.s.st==2 then X(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then X(4)end
X(-I(15,w((A.cell or 0)/26)))return N(n,1,100)end
end,
[52]=function(b,o,a)
return function()local am={}if a.Dream and a.Dream.s and not a.Dream.s.st then am[#am+1]=b(' ˚')..a.Dream.title()..b('¬ª')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then am[#am+1]=b('¬´')..o(a.Opus.LIST[a.Opus.s.k].t)..b('¸,  ')..a.Opus.s.st..b('  5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then am[#am+1]=b('Xo·+')end
if a.Pal and a.Pal.e and a.Pal.e.me then am[#am+1]=b('  ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then am[#am+1]=b('”TÒdCrEjZ^')end
return am
end
end,
[53]=function(c1,G,b,af,aC,e,as,c5,o,a,m,w,D,b9,dZ)
return function()local f=a.person;if not f then a.screen='start';return end
local ct=a.Clan and a.Clan.hall()or{};local bh=ct[#ct];local j=bh and bh.n==f.name and bh.k or'plain'local dP=(f.birthY or 1900)*7+a.year
a.bold(16,8,b('ı–ï–ß–ï–†¯–ò–ô –õ–ò˜–¢˙˛'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,m.shortPlace(a.hero)..' ¬∑ '..a.year..b(' ›˘@]Xoq'),448,16,true)a.line(10,73,470,73)a.bold(16,84,o(c1[j][dP%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);G.portrait(20,c+5,f,1.38)
a.bold(180,c,f.name,286,22);a.text(180,c+30,G.birthYear(f)..'‚Äì'..a.year,286,19)a.wrapAt((aC.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b('¿HXﬂh“]')..as.came()..b(' .'),180,c+130,284,22,1)
c=304
c=a.wrap(o(c5[j]),c,448,22,3)+4
local k=a.Pal and a.Pal.alive()and a.Pal.e
if k and k.cl>=40 then c=a.wrap(b('˚–úiK+Z~rIEA”~Ae¸FUhM«F')..k.n..'.',c,448,22,3)+4 end
local y=a.Foe and a.Foe.e
if y and not y.st and y.h>=30 then c=a.wrap(b('˚˜ s ≈LIpTÃ?¸ UhMNF')..y.n..'.',c,448,22,2)+4 end
local ar={}for l=2,#a.Past.life do local h=a.Past.life[l];if h[4]then ar[#ar+1]=h end end
for l=D(1,#ar-w((506-c)/46)),#ar do if c<520 then a.bold(16,c,tostring(ar[l][2]),54,17);c=a.wrapAt(ar[l][3],74,c,390,20,2)+3 end end
local aB=dZ()if aB[1]and c<530 then c=a.wrap(b('˙DJŸ]')..table.concat(aB,', ')..'.',c+2,448,21,2)+4 end
local n=as.score()a.line(10,584,470,584);a.bold(16,594,as.verdict(n),350,22);a.bold(376,590,n..'/100',90,28)for l=0,4 do b9(34+l*40,644,15,n>=10+l*18)end
if e.s.k then a.text(230,634,o(af[e.s.k].t)..(e.s.st==2 and b(']”@')or b(': ')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[54]=function(b,af,e,as,o,a,m,B,w,I,v,bb)
return function(f,aN,dv)local d=e.s;local n=0;for V in pairs(d.crew)do n=n+1 end
local j={4,3,1,2};local k;for V,g in ipairs(j)do k=k or d.crew[g]end
a.Past.add(b('–ë„CNO]')..o((bb()or af[1]).t)..'. '..a.dollars(aN)..'.',true)local Q=a.Street and a.Street.get();if Q then Q.jobs=(Q.jobs or 0)+3;Q.rep=I(100,(Q.rep or 0)+20);local aR=m.C(a.hero);if aR then Q.heat[aR]=I(100,(Q.heat[aR]or 0)+35)end end
f.cash=f.cash+aN;as.xp(60);e.s.n=(d.n or 0)+1;local dd=d.al or 0;e.close(true)e.s.due=k and{k=dv or(dd>=1 and B(2)==1 and'he_cop'or B(2)==1 and'he_back'or'he_loud'),d=v()+60+B(200),n=k.n,f=k.f,v=w(aN*0.12)}or nil
end
end,
[55]=function(x,b,e,as,bo,o,a,N,B,w,R,v)
return function(g)local d=e.s;if not R()or d.crew[g]or(d.ask and d.ask[g]and v()-d.ask[g]<3)or not a.Week.spend(60)then if d.ask and d.ask[g]and not a.err then a.err=b('¯U ˆ*KËVG˜”TCL’u«z.')end;return false end
return x.tx(function()d.ask=d.ask or{};d.ask[g]=v()local n,y=a.Foe.somebody(nil,B(2)==1);local d1=6+B(16);local Q=a.Street and a.Street.get().rep or 0
local aF=N(B(7)+w((d.cut or 40)/18)+(Q>=40 and 1 or 0),1,10)if(d.cut or 40)/4+as.s(5)<d1 then e.say=n..b(']˚–óB·ÀˆzYˆ [C ∆ÿN&Q¸G–òzÍIqÊf.')
else d.crew[g]={n=n,f=y and true or false,s=aF,q=B(#bo)};e.say=n..b('PzRG')..(aF>=8 and b('˙ ·Á NÎ…ˆM¡KZG')or aF>=5 and b('˝RE+VG')or b('–óQE@IVG'))..b('¿: ')..o(bo[d.crew[g].q][1])..'.'end
return true
end)end
end,
[56]=function(x,b,e,as,o,a,m,B,w,R,D,I,v)
return function()local d=e.s;if not R()then return false end
if v()-(d.sd or-9)<4 then a.err=b('¯CRSCj S*@G¿XTC[h.');return false end
if not a.Week.spend(120)then return false end
return x.tx(function()d.sd=v()if B(100)<=78+as.s(6)*2-w((d.sc or 0)/5)then d.sc=I(100,(d.sc or 0)+9+as.s(6)+B(6));e.say=o(({{'ıi+VCLF√BDe …VÔ 2:10‹Â3:40.'},{'ıiÀ~A&ÊÀ^PZ‹&V~Ao*+.'},{'˜eBUM˛“FWŒEYMoAwN[@.'}})[B(3)])
else d.sc=D(0,(d.sc or 0)-6);local Q=a.Street and a.Street.get();local aR=m.C(a.hero);if Q and aR then Q.heat[aR]=I(100,(Q.heat[aR]or 0)+5)end;e.say=b('¯Bf wN~AOOG¿hŸIÀﬂ~ AœˇQ[KYZ.')end
return true
end)end
end,
[57]=function(b,af,e,o,a)
return function()a.header(b('–ë„[N&'),b('NPu⁄IVF≈ˇ'))local c=a.wrap(e.able()and b('ıLTC∆WBSG˝JCˆFN=ËA◊G¿¡y]')..b('M¡zEœA ˆ.')or b('–ìe ˇ¡WC‡G˜=ˆˇCREœÿL’Wy„EV.'),80,444,24)+10
for l,i in ipairs(af)do
if e.able()then a.btn(8,c,464,118,'',function()if e.start(l)then e.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,o(i.t),440,22);a.wrapAt(o(i.x),20,c+38,440,22,2);a.text(20,c+90,b('˛  ')..a.dollars(i.loot)..b(' ¬∑^+OC')..a.dollars(i.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[58]=function(b,e,bo,aY,o,a,m,c9,dg,w,bb)
return function()local d,i=e.s,bb();if not i then return dg()end
a.header(o(i.t),m.title(m.Cities()[d.cid]))local c=72
for g=1,4 do
local k=d.crew[g];a.card(8,c,464,62)if k then a.Face.who(12,c+3,0.49,{name=k.n,cid=d.cid,fem=k.f});a.bold(78,c+4,k.n,290,18);a.text(78,c+41,o(bo[k.q][1]),290,14);a.text(78,c+24,a.lower(o(aY[g]))..' ¬∑ '..(k.s>=8 and b('')or k.s>=5 and b('')or b('')),290,15);a.btn(374,c+8,90,46,b('–£'),function()e.fire(g)end)
else a.bold(20,c+7,o(aY[g]),270,19);a.text(20,c+32,b('KËO√'),270,16);a.btn(300,c+8,164,46,b('–ò»›1 '),function()e.hire(g)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()e.cut(-5)end);a.text(76,c+12,b('˛ZÒCwˇs ')..(d.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()e.cut(5)end);c=c+50
for l=1,3 do
local ac=d.plan[l];a.btn(8,c,464,44,'',function()e.way(l)end);a.text(18,c+12,l..'. '..o(i.a[l])..': '..(ac and o(c9[ac][1])or b('?')),290,19)if ac and(d.sc or 0)>=l*25 then local n=e.chance(l,ac);a.text(310,c+13,n>=70 and b('¡')or n>=50 and b('')or n>=34 and b('hUÒd')or b(''),152,18,true)elseif ac then a.text(310,c+13,b('+EN=Q'),152,16,true)end
c=c+46
end
a.text(16,c+2,b('–†'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,w(290*(d.sc or 0)/100),9);c=c+25
if e.say then a.wrapAt(e.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b('–†=Ë›2 '),function()e.scout()end)
a.btn(244,c,228,46,b('–ò¡ ¬∑ ')..a.dollars(i.gear),function()a.confirm(b('–≠ ˆ?'),b('˙Nd*eA≈VG˜+OC')..a.dollars(i.gear)..'.',function()e.say=nil;e.go()end,b('–ò¡'))end)
a.btn(8,642,464,40,'',function()a.confirm(b('–†fDﬂZÒ?'),b('–õˆANÃF◊^hMuRO˘Ù'),function()e.close()end)end);a.text(8,652,b('˙ÎQ[MR'),464,17,true)
a.bottom(function()e.say=nil;a.screen='deals'end)end
end,
[59]=function(bd,cV,b,e,aY,o,a,m,B,v)
return function(j,L)local d=e.s;local K={1,2,3,4,5,6}for l=6,2,-1 do local O=B(l);K[l],K[O]=K[O],K[l]end
d.at={K[1],K[2],K[3],K[4]};d.k,d.c,d.by,d.say=j,L or m.S(a.hero)or 1,v()+21,nil
local ax={}for dY=1,200 do
d.who,d.cl,d.g={},{},B(5)
for l=1,5 do d.who[l]={a={B(2)-1,B(2)-1,B(2)-1,B(2)-1}}end
local T=d.who[d.g].a
local E={1,2,3,4};for l=4,2,-1 do local O=B(l);E[l],E[O]=E[O],E[l]end
for l=1,3 do d.cl[l]={E[l],T[E[l]]}end
local bw=B(2);d.cl[3+bw]={E[B(3)],0};d.cl[3+bw][2]=1-T[d.cl[3+bw][1]];d.cl[6-bw]={E[4],T[E[4]]}
local n,aT=0,0
for l=1,5 do if e.fits(l)then n=n+1 end;local cL=true;for O=1,3 do if d.who[l].a[E[O]]~=T[E[O]]then cL=false end end;if cL then aT=aT+1 end end
if n==1 and(aT==2 or dY>120 and aT<=2)then break end
end
for l=1,5 do
local n,y;for V=1,20 do n,y=a.Foe.somebody(nil,B(2)==1);if not ax[n:match('%S+$')]then break end end
ax[n:match('%S+$')]=1;local h=d.who[l];h.n,h.f,h.r,h.h=n,y and true or false,(j*3+l*2+B(2))%#aY+1,B(#cV)end
e.sel=nil;a.filter=1;a.log(b('–ó'),o(bd[j].t)..'.')end
end,
[60]=function(x,bd,b,e,as,Z,M,o,a,m,B,R,I,v)
return function(l)local d,f=e.s,a.person;local h=d.k and d.who[l];if not h or not R()then return false end
return x.tx(function()local aJ=bd[d.k];local cS=l==d.g;d.done[aJ.id]=cS and 2 or 1;d.last=v()
if cS then
local n=20+m.Cities()[d.c].class*15+B(40);f.cash=f.cash+n;Z.addFame(d.c,12);as.xp(30);f.mood=I(100,(f.mood or 60)+15);d.won=(d.won or 0)+1
d.fin=M.say(aJ.e,h)..b(' ıj qQ~A')..a.dollars(n)..'.';a.Past.add(b('‰ËNÊ·]')..o(aJ.t)..'.')
else
local T=d.who[d.g];Z.addFame(d.c,-8);f.stress=I(100,(f.stress or 0)+10)d.fin=M.say({'{n}u◊ AKÎ… J:PˆWIJ{|}WBFyIZ^JG'},h)..b('–ßL’W=Rˆ^JÃWDˇPUO]')..T.n..'. '..b('ıf LIN…ˆF&p*fFA”Íˆ.')
end
d.ft,d.k=aJ.t,nil;return true
end)end
end,
[61]=function(bd,b,e,aY,o,a,m,D,v)
return function()local d=e.s
if not d.k then
if not d.fin then a.screen='deals';return end
a.header(b('–ó'),o(d.ft));a.wrap(d.fin,96,444,30);a.bottom(function()d.fin=nil;a.screen='deals'end);return
end
local aJ=bd[d.k]a.header(o(aJ.t),m.title(m.Cities()[d.c])..b(' ¬∑z*‡JŸI')..D(0,d.by-v()))
a.wrap(o(aJ.x),72,448,22,4);a.tabs({b('–õˆ'),b('˜')})local c=210
if a.filter==1 then
for l,h in ipairs(d.who)do
local cC=h.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=h.n,cid=d.c,fem=h.f})a.bold(88,c+4,h.n,270,18);a.text(88,c+26,o(aY[h.r]),270,15)
local q={};for O=1,cC*2 do q[#q+1]=e.trait(h,O)end
a.wrapAt(q[1]and table.concat(q,', ')or b('KËOŒE≈∆d'),88,c+44,274,18,2)if cC<2 then a.btn(370,c+3,98,38,b('˜'),function()e.talk(l)end)end
a.btn(370,c+42,98,38,h.no and b('ı')or b('˙'),function()h.no=not h.no or nil end)
if h.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(h.n..'?',b('¯»P ÿX NG˙¡yFAj —çtqK⁄.'),function()e.accuse(l)end,b('¯'))end,h.n)end
c=c+86
end
if d.say then a.wrapAt(d.say,14,c+2,452,20,2)else a.wrapAt(b('–†Up 30 ƒFNSMEuhVG¯TCoRUSFwiwO.'),14,c+2,452,20,2)end
else
for l=1,5 do
local L=d.cl[l];if L[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()e.look(l)end)end
a.bold(20,c+7,o(aJ.p[l]),330,19);a.wrapAt(L[3]and e.clue(l)or b('Ÿ&VI›45 ƒ'),20,c+32,440,20,2);if l>3 then a.text(330,c+8,b(''),130,16)end;c=c+80
end
a.wrap(b('˜=WC«G–òz^VR*X VÃFœM„E&p?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[62]=function(b,af,e,c3,o,a)
return function()local j=e.no();local k=af[j];local h=af[j+1]
a.header(o(k.t),a.year..b(' '))local c=a.wrap(o(c3[k.id][1]),84,444,26)+16
a.bold(16,c,b('¿N~B—ç€EsO'),448,20);c=c+34
for V,g in ipairs(k.r)do a.ink(18,c+8,7,7);c=a.wrapAt(o(g),38,c,424,25,2)+8 end
local K=e.s.lend;if K then c=a.wrap(b('ı@EÂ]')..a.dollars(K.v)..b('Ô∆*KËV.'),c+10,444,25)+6 end
c=c+12;for l=1,#af do local r=20+(l-1)*49;a.box(r,c,40,22);if l==j then a.ink(r+3,c+3,34,16)end;a.text(r-4,c+26,tostring(af[l].y),50,14)end
if h then a.wrap(b('–ìUp⁄FpE¡uLsOÃG–¢ÌUpMŒﬁ.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[63]=function(b,P,a)
return function()local at=P.loadIndex()a.header(b('˜'))local bN=a.playing()for aq=0,5 do
local c=70+aq*100
local d=at.slots[aq]a.card(8,c,464,94)a.bold(18,c+8,aq==0 and b('–ê')or(b('–Ø ')..aq),130,18)if d then
a.bold(150,c+8,d.heroName..' ¬∑ '..a.dollars(d.money),310,18)a.text(18,c+32,d.dateStr..' ¬∑ '..d.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if d then
a.btn(14,c+54,148,36,b('˙'),function()if aq~=0 and at.slots[0]then
a.confirm(b('˙  ')..aq..'?',b('–¢Àˇ[IÂŸNOA j@@B—ç€G–ïÚoƒ+F+JBqTC¡P^wXƒˆ À.'),function()P.loadSlot(aq)end,b('˙'))
else P.loadSlot(aq)end
end)end
if bN and aq>0 then
a.btn(d and 166 or 14,c+54,148,36,b('–ó'),function()local function bA()if P.saveSlot(aq,true)then a.err=b('‰rÿÂÀ ')..aq..'.'end end
if d then a.confirm(b('¿Lqr»À ')..aq..'?',d.heroName..', '..d.dateStr..b('G–≠BqrIr’V.'),bA,b('¿LqrQ'))else bA()end
end)end
if d and(aq>0 or not bN)then
a.btn(318,c+54,148,36,b('–£'),function()a.confirm(b('–£JﬂNO?'),d.heroName..', '..d.dateStr..b('ÔLƒIŒE R.'),function()P.deleteSlot(aq)end,b('–£'))
end)end
end
a.bottom(a.go(bN and'menu'or'start'))end
end,
[64]=function(b,P,z,a)
return function()local at=P.loadIndex()a.header(b('˛'))a.tabs({b('–ì'),b('–ú'),b('–ë—Ñ')})local F={}if a.filter==1 then for a3=1,at.nextHid do F[#F+1]=at.heroes[a3]end
elseif a.filter==2 then for d3=1,at.nextWid do F[#F+1]=at.worlds[d3]end
else for l=#at.bios,1,-1 do F[#F+1]=at.bios[l]end end
local u,s=a.pager(640,#F,5)if#F==0 then
a.wrap(a.filter==1 and b('–óyIK⁄[HF&pP^NOCÂ=pÙ')
or a.filter==2 and b('–óyIK⁄[ÊFÂ&pPiÏC~.')or b('–óyI‡ƒ[”TCO.'),240,444,28)end
for j=u,s do
local k=F[j]local c=212+(j-u)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,k.name..', '..k.age,250,20)a.text(18,c+42,table.concat(k.stats,' ¬∑ '),250,18)a.btn(276,c+12,92,52,b('–ò'),function()a.candidate=P.loadHeroTemplate(k.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('–£'),function()a.confirm(b('–£ ?'),k.name..b(' r’  S&ÁG¯QCA‡ƒÃ.'),function()P.deleteHeroTemplate(k.hid)end,b('–£'))
end)elseif a.filter==2 then
a.bold(18,c+10,k.label..'  ¬∑  '..k.baseYear,300,20)a.text(18,c+42,b('˜: ')..k.nations..' ¬∑ '..b(' ')..k.sizeId,300,18)a.btn(326,c+12,138,52,b('ı'),function()a.draft=tostring(k.seed);a.pending=k.sizeId;a.mode=k.profile
a.nn=k.nations;a.nd=k.density;a.pendingChance=k.chance;a.start=k.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,k.name..' ('..k.years..')',440,20)a.text(18,c+42,k.epitaph,440,18)a.hit(8,c,464,76,function()z.bio=k.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[65]=function(a,w,J)
return function(r,c,ac,t,aP,ay,dX)a.box(r,c,ac,t);a.box(r+3,c+3,ac-6,t-6)local dh,di=r+ac/2,c+t/2
local cK,dK=(ac/2-14)*(0.46+aP*0.135),(t/2-12)*(0.46+aP*0.135)local bG={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function by(u,j)local n=w(u)%20
local g=(bG[n+1]+(bG[(n+1)%20+1]-bG[n+1])*(u-w(u)))/100*j
local q=u*math.pi/10
return dh+cK*g*math.cos(q),di+dK*g*math.sin(q)end
for k=1,3 do
local aE={}for u=0,20 do local aB,ah=by(u,1+(k-1)*4/cK);aE[#aE+1],aE[#aE+2]=J(aB),J(ah+a.oy)end
if k==1 then a.g:polyline(aE)else for u=k,19,2 do a.line(aE[u*2-1],aE[u*2]-a.oy,aE[u*2+1],aE[u*2+2]-a.oy)end end
end
if ay>1 then
for n=0,ay-1 do
local u=20*n/ay+1
for j=1,9,2 do
local aB,ah=by(u+(j%4-1)*0.22,j/10);local h,g=by(u+(j%4-1)*0.1,(j+1.1)/10)
a.line(aB,ah,h,g)end
end
end
for n=0,ay-1 do
local u,dG=20*n/ay+1,20/ay
for q=1,dX do
local aB,ah=by(u+dG*(0.14+0.72*((q*0.618+n*0.21)%1)),0.3+0.56*((q*0.414+0.1+n*0.17)%1))if q==1 then a.ink(aB-3,ah-3,7,7);a.cut(aB-1,ah-1,3,3)else a.ink(aB-1,ah-1,3,3)end
end
end
end
end,
[66]=function(x,cZ,G,b,ce,z,a,m,N,w,D,I,dQ,dU)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aM,bs=x.cfg.minStartYear,x.cfg.maxStartYear
a.start=N(a.start or 1932,aM,bs)a.header(b('–ú')..(a.candidate and' ¬∑ '..a.candidate.name or''))
local aP,ay,bU=a.pending or 1,a.nn or 2,a.nd or 5
local co=bU+w(bU*0.7)+1
local d6=({{30,20},{40,30},{50,40},{60,50}})[aP]dQ(8,68,184,124,aP,ay,co)local cp;for V,k in ipairs(cZ)do if a.start<k[1]then cp=b(k[2][1],k[2][2]);break end end
a.wrapAt(cp,204,74,264,24,3)a.text(204,150,b('˝ ')..ay*co..b(' eU‹¡'),264,17)a.text(204,172,aP>=3 and b('˜ﬁ¡[„Cwd')or b('˜ﬁ¡[ÓDH'),264,17)
local function W(c,bk,d_)a.text(14,c,bk,150,19);a.bold(168,c-1,d_,200,20)end
W(206,b('–ì '),tostring(a.start))a.scale(92,236,296,a.start-aM+1,bs-aM+1,aM,bs,function(j)a.start=aM+j-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=D(aM,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=I(bs,a.start+1)end)W(300,b('–† '),({b(''),b(''),b(''),b('')})[aP])a.scale(26,330,428,aP,4,b(', 30 √ó 20'),b(', 60 √ó 50'),function(j)a.pending=j end)
W(390,b('˜'),tostring(ay))a.scale(26,420,182,ay,6,'1','6',function(j)a.nn=j end)local bV=3;for j,ah in ipairs(ce)do if ah==bU then bV=j end end
a.text(258,390,b('–ì'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bV],124,20)
a.scale(272,420,182,bV,5,b(''),b(''),function(j)a.nd=ce[j]end)a.text(14,482,b('˛'),150,19)for j,A in ipairs({2,3,4,1})do
local r=8+(j-1)*117
a.card(r,508,113,90,function()a.mode=A end)if A==2 then a.pic('pine',r+56,538)elseif A==3 then a.pic('hut',r+56,538)elseif A==4 then dU(r+56,538)else a.pic('peak',r+56,538)end
a.text(r+4,570,m.profiles()[A],105,17,true)if a.mode==A then a.box(r+3,511,107,84);a.box(r+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('˛ '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('X XPŒBﬁ¡MX‹€MC'),420,16)a.bold(448,628,'‚Ä∫',20,26)a.btn(8,722,148,66,b('¯'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('˝: ')or b('¯ '),function()
if not a.candidate then G.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else z.startLife()end
end)end
end,
[67]=function(b,a,w)
return function()a.header(b('˛ '))a.wrap(b('˛X ÿqr»A»«]A CJ WŒE ·S[CS·G¿D[DHË+MÕ*.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for j=1,12 do
local d=({[10]=b('˜'),[11]='0',[12]='‚Äπ'})[j]or tostring(j)a.btn(8+(j-1)%3*157,292+w((j-1)/3)*88,150,80,d,function()
if j==10 then a.draft=''elseif j==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..d end
end)end
a.btn(8,722,464,66,b('–ì'),a.go('new'))end
end,
[68]=function(G,b,P,z,a,N,D)
return function()local f=a.candidate or G.reroll()local U=G.freePoints(f)
a.header(b('–ì'))a.card(8,66,464,114)G.portrait(18,70,f,0.95)a.bold(130,74,f.name,336,22)a.text(130,104,(f.sex==1 and b('–ú.')or b('–ñ.'))..' ¬∑ '..a.years(f.age),210,18)a.btn(130,132,165,44,b('–ò'),function()z.edit=f.name;z.lat=not a.ru;z.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ı'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('˜'),G.reroll)a.btn(160,186,148,48,b('¿'),function()f.sex=3-f.sex;f.look=a.Face.random(f.sex);if not f.custom then G.rollName(f)end end)
a.btn(312,186,78,48,b('-1 '),function()f.age=N(f.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()f.age=N(f.age+1,18,65)end)local dR=G.statNames()local aG=a.ru and{'—Å–∫–æ–ª—å–∫–æ –º–æ–∂–Ω–æ —É–Ω–µ—Å—Ç–∏','–±–æ–¥—Ä–æ—Å—Ç—å –≤ –ø—É—Ç–∏ –∏ –Ω–∞ —Å–º–µ–Ω–µ','—Ä–µ–º–µ—Å–ª–æ –∏ –≤–æ–∂–¥–µ–Ω–∏–µ','—É—á—ë–±–∞ –∏ –∫–æ–Ω—Ç–æ—Ä—ã','–ª—é–¥–∏, —Ç–æ—Ä–≥–æ–≤–ª—è, –≤—ã–±–æ—Ä—ã','–ø–æ–∏—Å–∫ –∏ —É–¥–∞—á–∞'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for l=1,6 do
local c=246+(l-1)*66
a.bold(14,c+6,dR[l],172,20)a.bold(186,c+5,tostring(f.stats[l]),34,22)
a.text(14,c+32,aG[l],208,16)a.btn(224,c,60,56,'-',function()f.stats[l]=D(1,f.stats[l]-1)end)for j=1,9 do local r=278+j*13;if j<=f.stats[l]then a.ink(r,c+18,9,20)else a.box(r,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if U<=0 then a.err=b('˜wXÕ UWV]C€-O.')
elseif f.stats[l]<9 then f.stats[l]=f.stats[l]+1 end
end)end
a.bold(12,650,b('˜wXÕ U]')..U,456,21,true)a.text(12,680,b('M1zE9FŒE33 Ëo∆IœD'),456,16,true)
a.btn(8,722,148,66,b('¯'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('˜NOIH'),function()if U>0 and not f.warned then f.warned=true;a.err=b('˙DJrIwXÕCÁG¯TCˇ¡ NFyÚ·‹+.');return end
local a3=P.saveHeroTemplate(f,a.Face.of(f))if a3 then a.Guide.hid=a3;a.candidate=nil;a.screen='pick'end
end)end
end,
[69]=function(b,z,a,w)
return function()a.header(b('–ò '))a.card(10,74,460,66)a.bold(18,94,z.edit..'_',444,24,true)local aM=z.lat and'abcdefghijklmnopqrstuvwxyz'or'–∞–±–≤–≥–¥–µ—ë–∂–∑–∏–π–∫–ª–º–Ω–æ–ø—Ä—Å—Ç—É—Ñ—Ö—Ü—á—à—â—ä—ã—å—ç—é—è'local bc=z.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'–ê–ë–í–ì–î–ï–Å–ñ–ó–ò–ô–ö–õ–ú–ù–û–ü–†–°–¢–£–§–•–¶–ß–®–©–™–´–¨–≠–Æ–Ø'
local ch=z.cap and bc or aM
local ba=z.lat and 1 or 2
local function bM(a2)local V,b1=z.edit:gsub('[^\128-\191]','')if b1<24 then z.edit=z.edit..a2;z.cap=(a2==' 'or a2=='-')end
end
for O=1,#ch/ba do
local a2=ch:sub(1+(O-1)*ba,O*ba)a.btn(6+((O-1)%7)*67,156+w((O-1)/7)*68,66,66,a2,function()bM(a2)end)
end
a.btn(8,510,102,60,z.lat and'–ê–ë–í'or'ABC',function()z.lat=not z.lat end)a.btn(114,510,96,60,z.cap and'abc'or'ABC',function()z.cap=not z.cap end)a.btn(214,510,168,60,b('¿'),function()bM(' ')end)a.btn(386,510,86,60,'-',function()bM('-')end)
a.btn(8,576,224,60,b('˙'),function()z.edit='';z.cap=true end)a.btn(238,576,234,60,b('–£'),function()z.edit=z.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('˙'),a.go('creator'))a.btn(182,646,290,68,b('–ì'),function()
local d=z.edit:match('^%s*(.-)%s*$')if d~=''and a.candidate then a.candidate.name=d;a.candidate.custom=true end
a.screen='creator'end)end
end,
[70]=function(ak,z,a,m)
return function(p,c,t)local ai=ak.cityScale(m.Cities()[p])for l,g in ipairs(ai)do
a.bold(14,c+5,g[2],170,19)for j=1,10 do
local r=188+(j-1)*20
if j<=g[3]then a.ink(r,c+8,16,14)else a.box(r,c+8,16,14)end
end
a.bold(394,c+4,tostring(g[3]),40,21,true)a.bold(446,c+12,'‚Ä∫',22,26)a.text(14,c+31,g[4],424,17)a.line(14,c+t-1,466,c+t-1)a.hit(0,c,480,t,function()z.scaleCid,z.scaleIdx=p,l;a.screen='city_item'end,g[2])
c=c+t
end
return c
end
end,
[71]=function(x,ak,b,z,a,m,N,R,a4,D)
return function()local p=z.scaleCid or R()or 1
local q=m.Cities()[p]local ai=ak.cityScale(q)local g=ai[N(z.scaleIdx or 1,1,D(1,#ai))]if not g then a4();return end
a.header(g[2],m.title(q))for j=1,10 do
local r=16+(j-1)*37
if j<=g[3]then a.ink(r,84,31,30)else a.box(r,84,31,30)end
end
a.bold(390,84,g[3]..'/10',80,26,true)local c=a.wrap(g[4],134,444,30)+10
a.bold(16,c,b('¿ '),448,19)c=a.wrap(g[5],c+28,444,27)+14
a.bold(16,c,b('–ßt—çt+MPf'),448,19)
c=a.wrap(g[6],c+28,444,27)+14
local aN=R()and q.cells[1]and m.city(a.hero)if aN and R()~=p and aN.d then
local A=ak.cityScale(aN)[z.scaleIdx]if A then
a.text(16,c,b('˝^NOF')..m.title(aN)..': '..A[3]..'/10',448,19)
c=c+36
end
end
if R()==p then
for V,u in ipairs(g[7]or{})do
if x.screens[u[2]]then
a.btn(8,c,464,62,u[1],function()a.open(u[2],u[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‚Äπ '..(ai[(z.scaleIdx-2)%#ai+1][2]),function()z.scaleIdx=(z.scaleIdx-2)%#ai+1 end)
a.btn(244,620,228,58,ai[z.scaleIdx%#ai+1][2]..' ‚Ä∫',function()z.scaleIdx=z.scaleIdx%#ai+1 end)a.bottom(function()if R()==p then a.open('place',2)else a.screen='inspect'end end)end
end,
[72]=function(ak,b,a,m,dM)
return function()local l=a.sel;local q=m.city(l);local p=m.S(l)
a.header(q and m.title(q)or m.name(l),m.title(m.country(l))..' ¬∑ '..m.temp(l))if q and p then
local a8=ak.publicSummary(p)if q.ghost then
a.wrap(table.concat(a8.lines,' '),84,444,27)elseif a8.lvl>=1 then
dM(p,68,59)a.text(16,546,(a8.lvl>=2 and''or b('¿EVj‹jG'))..a8.popStr..' ¬∑ '..((q.now or 0)>0 and m.product(q,1)or b('◊AA—ÑL')),448,17)
else
a.wrap(b('˙ eCKAOŒE≈∆d]J√FAViE¡WC.'),84,444,28)a.wrap(a8.lines[2]..' '..a8.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('¿'),a.go('trip'))a.btn(244,590,228,62,b('–ë'),function()a.open('transit',1)end)end
else
local bm=m.W(l)local c=a.wrap((bm==0 and b('˙Ê€Cp')or bm and b('˙')or(m.terrain(l)..', '..m.cover(l)))..'. '..m.climate(l)..'.',84,444,28)+14
local ar=a.Great and a.Great.note(l);if ar then c=a.wrap(ar,c,444,27)+10 end
if bm and m.routeSteps(l)then a.wrap(b('¿IˆB∆]EFE‡ ~Aoœ*XG–õ¡zLM„EÂeFBd»o¡WR]TCELŒBfV.'),c,444,27)
elseif bm==0 then a.wrap(b('˜Y¡+PXBEhÈ·G¿ZWC”AA◊LI≈NTG¿LN[ÿoXFHXZ ‘B~AjY¡ZFyÚez‡QÿR.'),c,444,27)
elseif bm then a.wrap(b('¿y+PXG¿ZWC”]wXTCLŒZFˇTC‡ ~AXÀÔ^~Õ*e LEjLqVFA€BeBeÙ'),c,444,27)
else a.wrap(b('–óyIOt≈¡G–úÿ”A+œI~ANﬂ◊L.'),c,444,27)end
if a.sel~=a.hero and m.routeSteps(a.sel)then a.btn(8,590,464,62,m.W(l)and b('˙NTÃ^ˆﬁ')or b('¿ ˆ'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[73]=function(x,aX,G,ak,b,z,a,m,N,w,R,a4,D,J)
return function()local f=a.person;local p=R();local q=m.city(a.hero)if not p or not q or q.ghost then a4();return end
local U=a.Week.minutesLeft()a.header(b('¿'),m.title(q)..b(' ¬∑^wXÿ')..w(U/60)..b('  ')..U%60 ..b(' '))
a.wrap(z.walkMsg or b('˛Bqƒ? ı¡ yIDMsO]√Bÿ√TÃF‡ÒV[„EQ.'),76,444,26,4)local function aI(dA,bT,bY,bg)return function()
if bY>0 and f.energy<bY+5 then a.err=b('¯CQ XHDÔTy.');return end
if f.cash<bT then a.err=b('¯ ')..a.dollars(bT)..'.';return end
if not a.Week.spend(dA)then return end
x.tx(function()f.cash=f.cash-bT;f.energy=D(0,f.energy-bY);bg()end)
end
end
local function aS(dq,bj,dS)f.satiety=N(f.satiety+dq,0,100);f.mood=N((f.mood or 60)+bj,0,100);f.stress=N((f.stress or 0)+dS,0,100)end
local ai={}local function W(ae,dT,bg)ai[#ai+1]={ae,dT,bg}end
W(b('˙&V[A”∆I÷yÁ'),b('1  ›+VC˘@WB~¡‹N&'),aI(60,0,4,function()
aS(0,3,0)local cJ=a.Items and a.Items.weeklyRoomRent(q)or 8
ak.record(p,'rent','$'..cJ..b('/'),b(''),true)local d0=J((aX.meanWeeklyWage(q)or 20)*(aX.econState(q).mult or 1))local bv=(q.now>0 and(m.product(q,1)..', ')or'')..b(' $')..d0..b('PW=Rˆ')
ak.record(p,'jobs',bv,b('—ä'),true)z.walkMsg=b('˛ZQ^ﬁˆME$')..cJ..b('PW=RˆG¯BŸCw—äO]')..bv..b('G‰rÿzO.')
end))W(b('–†f”ﬂ”'),b('30  ›+ZDEAU‡'),aI(30,0,2,function()local cG=a.Social and a.Social.townPeople(p)or{}local aD=cG[(w((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%D(1,#cG)+1]
local bk=aD and aD.name or aX.mayor({originId=p*7+a.day%5})if aD then a.Social.bond(aD,5)else ak.addContact(bk,b(''),p,0)end
local bZ=a.Events and a.Events.here(p)[1]local cm=q.services and q.services[3]and q.services[3].open>0 and b('„O˘BN&VFh¡ M$6')or b('„O˘WVFT[’M^Ÿ=')
ak.record(p,'clinic',cm,bk,false)local cD=a.Events and a.Events.news
z.walkMsg=bk..': ¬´'..(bZ and(a.Events.title(bZ)..b('G–ïˇ¡W=RI')..bZ.left..b('. '))or cD and(b('˜? ')..cD..'. ')or'')..b('–ú—ç   ')..aX.mayor(q)..b(',  ')..cm..'¬ª.'
end))W(b('˜'),b('45 , $2 ¬∑  +42'),aI(45,2,0,function()aS(42,5,0);z.walkMsg=b('–ìp^‹G˜JEÙ')end))W(b('¿Ì~A+L+'),b('1  ¬∑  -10'),aI(60,0,0,function()aS(-2,6,-10);z.walkMsg=b('–ßf ’^ÁG–ìYUB+.')end))
W(b('–ë'),b('1  30 F$4 ¬∑WLi-18Fˆ'),aI(90,4,0,function()aS(12,10,-18)local aD=a.Social and a.Social.townPeople(p)[4]if aD then a.Social.bond(aD,4)end
z.walkMsg=aD and(b('–óBD√*NUp~r]')..aD.name..'.')or b('–®dFFOtOÀB≈T.')
end))if q.class>=2 then
W(b('–†'),b('1  30 , $9 ¬∑  +65, '),aI(90,9,0,function()aS(65,16,-14)if a.Politics and f.dineDay~=a.elapsed then a.Politics.addFame(p,2);f.dineDay=a.elapsed end
z.walkMsg=b('–ëR^QLF[SÔf qKO“.')end))end
if not(a.Jobs and a.Jobs.current)then
W(b('¿X¡ˇ+]«TFdTF√Q'),b('4 FXHDI-24 ›$3FNPz@'),function()
if f.oddDay==a.elapsed then a.err=b('˜ŒXPiÏCKN&J.');return end
aI(240,0,24,function()f.oddDay=a.elapsed;f.cash=f.cash+3;aS(-12,-2,3);G.gainCraft(f,4,1)z.walkMsg=b('–ßVCfBodG‰Q~AN]$3.')
end)()end)elseif q.services and q.services[1]and q.services[1].open>0 then
W(b('–ß'),b('2  ¬∑  -6, ¡ +1'),aI(120,0,4,function()aS(-4,3,-6)if f.readDay~=a.elapsed then f.readDay=a.elapsed;G.gainCraft(f,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
z.walkMsg=b('–¢+FjFYD[O.')end))end
if a.Scene then W(b('¿XN&Á'),b('ŸËoŒXFÁF’È+[N&'),a.go('gigs'))end
for j,g in ipairs(ai)do
local c=184+(j-1)*63
a.card(8,c,464,58,g[3])a.bold(18,c+6,g[1],440,20)a.text(18,c+32,g[2],440,17)end
a.bottom(a.go('place'))end
end,
[74]=function(x,G,b,z,a,m,N,w)
return function(f)a.bold(16,88,m.name(a.hero),448,24)local bq=a.Week
a.text(16,122,b('ı≈eB›')..m.temp(a.hero),448,18)
local q=m.city(a.hero)if q and q.ghost then a.text(16,148,b('–ìe qH@G¯A◊œFAˆ.'),448,17)end
a.btn(8,184,464,68,b('¿: 2 ,  +')..(x.cfg.napEnergy or 12),function()
if f.napDay==a.elapsed then a.err=b('ıe*hJ B@I~WChTG¿pBdQ.');return end
if not bq.spend(120)then return end
f.napDay=a.elapsed;f.energy=N(f.energy+(x.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,f.tent and b('¯»uJQ')or b('¯»K &ÊWZ'),function()bq.advanceTurn(1)end)a.btn(8,336,464,68,b('–õUﬂKÀ'),function()a.open('transit',3)end)
if(f.rations or 0)>0 then
a.btn(8,412,464,68,b('˜—ä∆I¡F‡JŸI')..f.rations,function()z.eatRation()end)end
local g,aH=G.illnessRisk(f,f.tent and'tent'or'open')a.wrap(b('–†rÌqYVIBd]')..w(g/10)..','..g%10 ..'%'..(#aH>0 and(' ('..table.concat(aH,', ')..')')or'')..'.',500,444,25)
end
end,
[75]=function(G,b,z,a,m,N,w,R,D)
return function()z.topBar(false)
local f=a.person
G.portrait(404,80,f,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,f.name..', '..G.age(f),380,24)a.text(16,118,(f.illness or 0)>0 and G.illName(f.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('˜'),b('–£'),b('˜'),b('˜')})
if a.filter==1 then
local O=a.Jobs and a.Jobs.current
local bi=a.Politics and a.Politics.mayorCid>0
local dE=bi and m.Cities()[a.Politics.mayorCid]local dt=f.housing=='hotel'and b('‡O˘F◊@')or f.housing=='relatives'and b(' HÕFyQd')
or f.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ˇ, $')or b(', $'))..a.Items.lease.weekly..b('PW=Rˆ'))or f.housing=='own'and b(' ')or f.tent and b('')or b(' ')
a.card(8,208,464,60,bi and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('–†'),100,17)a.bold(18,238,bi and(b('–ú—ç, ')..m.title(dE)..', $'..a.Politics.mayorSalary())or O and((O.posTitle or f.jobTitle or'')..', $'..O.weeklyPay..b('PW=Rˆ'))or b(' '),420,19)
a.bold(446,222,'‚Ä∫',22,28)a.card(8,276,464,60,function()if R()then a.screen='housing'else a.err=b('–ñ~¡ ˇMÂeÙ')end end)a.text(18,284,b('–ñ¡'),100,17)a.bold(18,306,dt,420,19)a.bold(446,290,'‚Ä∫',22,28)
a.bar(352,b('–ó  ‚Ä∫'),f.health,100)for j=1,4 do a.hit(8,346+(j-1)*34,464,34,function()a.open('care',j)end,'care '..j)end
a.bar(386,b('–ëXHDI ‚Ä∫'),f.energy,100)a.bar(420,b('˜  ‚Ä∫'),f.satiety,100)a.bar(454,b('¯  ‚Ä∫'),f.stress or 0,100)
a.bar(488,b('¯'),f.mood or 60,100)local i=a.Week and a.Week.diagnose(f)if i and i.btn then
a.wrap(i.body,524,444,22,4)a.btn(8,622,464,62,i.btn,i.act)else
a.wrap(b('ı¡P‘:WŒ‹=BKÊ…ˆM+«À.'),530,444,25)
a.btn(8,622,464,62,b('¿◊W=R]s‹='),a.go('week_plan'))end
elseif a.filter==2 then
local aU={}for L=1,G.craftCount()do local ah=G.craftLevel(f,L);if ah>0 then aU[#aU+1]={L,ah}end end
table.sort(aU,function(r,c)if r[2]==c[2]then return r[1]<c[1]end;return r[2]>c[2]end)
local dl=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,b('˙NUO]')..dl[f.edu or 1]..b(' ¬∑  ')..(f.weeksExp or 0)..b(' .'),448,18)
local c=240
if#aU==0 then c=a.wrap(b('–†s¡R‘ËVG˙ANDMoN&F DHÂ(–ú∆E‚Üí –õˆ)‹oÀ.'),244,444,26)+6 end
local u,s=a.pager(398,#aU,3)for j=u,s do
local L,ah=aU[j][1],aU[j][2]a.bold(16,c,G.craftName(L),250,19)a.text(270,c,G.craftRankTitle(ah),110,17)a.bold(384,c,'+'..G.craftWageBonusPct(f,L)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,w(444*N(ah,0,100)/100),8)c=c+50
end
local ax=G.statNames()
a.line(14,456,466,456)for l=1,6 do
local bE=462+(l-1)*32
a.text(16,bE,ax[l],176,19)for j=1,10 do local r=198+(j-1)*20;if j<=f.stats[l]then a.ink(r,bE+4,16,14)else a.box(r,bE+4,16,14)end end
a.bold(404,bE,tostring(f.stats[l]),60,20,true)end
a.btn(8,656,464,44,b('–†T]H@I')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local ax=a.ru and{[0]='–ö–∞—Ä–º–∞–Ω—ã','–°—É–º–∫–∞ —á–µ—Ä–µ–∑ –ø–ª–µ—á–æ','–ì–æ—Ä–æ–¥—Å–∫–æ–π —Ä–∞–Ω–µ—Ü','–ü–æ—Ö–æ–¥–Ω—ã–π —Ä—é–∫–∑–∞–∫','–≠–∫—Å–ø–µ–¥–∏—Ü–∏–æ–Ω–Ω—ã–π —Ä—é–∫–∑–∞–∫'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,ax[f.bagType or 0],448,21)
a.bar(240,b('ı  ')..G.maxWeight(f)..b(' '),G.curWeight(f),D(1,G.maxWeight(f)))a.bar(270,b('˙—ä¡  ')..G.maxVolume(f)..b(' '),G.curVolume(f),D(1,G.maxVolume(f)))local F={}if(f.rations or 0)>0 then F[#F+1]={b('¿¡ √ó ')..f.rations,b(' +40'),b('˜—ä'),z.eatRation}end
if(f.meds or 0)>0 then F[#F+1]={b('–õ √ó ')..f.meds,b('O Xƒ D@IY’O'),b('¿'),z.takeMeds}end
if f.tent then F[#F+1]={b('¿'),b('   +48  +24')}end
local bu={}for Y,h in pairs(a.Items and a.Items.bag or{})do if h>0 and a.Items.def(Y)then bu[#bu+1]=Y end end
a.Items.tidy()table.sort(bu,function(u,s)local r,c=a.Items.worn(u),a.Items.worn(s);if r~=c then return r end;return u<s end)for V,Y in ipairs(bu)do
local cT=a.Items.worn(Y)
local i,h=a.Items.def(Y),a.Items.bag[Y]local T,U=a.Goods and a.Goods.G[Y],a.Goods and a.Goods.w[Y]F[#F+1]={(cT and b('¯ : ')or'')..b(i[2],i[3])..(h>1 and(' √ó '..h)or'')..(T and T.k~='now'and U and b(' ¬∑W=R]')..U or''),a.Items.note(Y),T and T.k=='now'and b('¿')or a.Items.SLOT[Y]and(cT and b('˜')or b('¯'))or nil,function()if a.Items.SLOT[Y]then a.Items.dress(Y)else a.Goods.use(Y)end end}
end
local u,s=a.pager(644,#F,5)if#F==0 then a.text(16,316,b('¿DG¯ÏdC”ﬁ¡ÃP +.'),448,19)end
for j=u,s do
local k=F[j];local c=306+(j-u)*66
a.card(8,c,464,60)a.bold(18,c+7,k[1],k[3]and 310 or 440,19)
a.text(18,c+33,k[2],k[3]and 310 or 440,16)if k[3]then a.btn(338,c+6,128,48,k[3],k[4])end
end
else
local bK=a.Past
local c=a.wrap(G.bioLines(f)[1]..'. '..G.bioLines(f)[3]..'.',208,444,22,2)+4
local cR=bK.vetText(f)if cR then a.bold(16,c,cR,448,18);c=c+26 end
for V,cQ in ipairs(a.Story.traitLines(f))do
if c<400 then a.bold(16,c,cQ[1],448,18);c=a.wrap(cQ[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for l=#bK.life,1,-1 do
local k=bK.life[l]if c>500 then break end
a.bold(16,c,tostring(k[2]),56,18)c=a.wrapAt(k[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('ıÃ^BAXiE+J'),function()a.open('life',1)end)a.btn(8,612,228,54,b('–òDh[A˘R'),a.go('fate'))a.btn(244,612,228,54,b('–•'),function()a.open('journal',1)end)
end
z.dock()end
end,
[76]=function(x,b,z,a)
return function()z.topBar(false)local f=a.person
a.bold(16,84,b('˝'),220,24)a.bold(240,84,a.dollars(f.cash),224,24)local a1={}x.emit('deal_cards',a1)local u,s=a.pager(644,#a1,7)for j=u,s do
local c=124+(j-u)*73
a.card(8,c,464,67,a1[j][2])local V,b1=a1[j][1]:gsub('[^\128-\191]','')if b1>40 then a.wrap(a1[j][1],c+10,416,22,2)else a.text(20,c+21,a1[j][1],416,20)end
a.bold(446,c+18,'‚Ä∫',22,28)end
z.dock()end
end,
[77]=function(ak,b,P,z,a,m,N,dn,w,R,dz)
return function()
z.topBar(false)a.bold(16,84,b('˝'),448,24)a.tabs({b('–•'),b('˙ '),b('–ó'),b('–ì')})if a.filter==1 then
local cP=(a.logPages or 0)*P.pageSize+#(a.logbook or{})
local u,s=a.pager(646,cP,4)if cP==0 then a.text(16,230,b('¿ËOŒE≈~Ÿ.'),448,20)end
for j=u,s do
local c=210+(j-u)*108
local k=dz(j)local d2,aG=k:match('^(.-) ¬∑ (.*)$')a.text(16,c,d2 or'',440,16)
a.wrap(aG or k,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local p=m.S(a.sel)or R()local cj=p and ak.ensureCity(p)or{}a.bold(16,210,p and m.title(m.Cities()[p])or m.shortPlace(a.sel),448,21)local aK={}for j in pairs(cj)do aK[#aK+1]=tostring(j)end
table.sort(aK)local u,s=a.pager(646,#aK,5)for j=u,s do
local y=cj[aK[j]]local c=242+(j-u)*80
local cg=(a.elapsed or 0)-(y.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dn(aK[j])..': '..y.val,440,19)a.text(18,c+42,y.src..' ¬∑ '..(cg<=0 and b('')or cg..b('zG+q'))..(ak.isStale(y,aK[j]=='jobs'and'vacancy'or'price')and b('FEOÃ')or''),440,17)
end
if#aK==0 then a.wrap(b('–¢Õ^=OWVG¿HyIA”TC÷yÁFN”TCˆ*~AÀTCV.'),250,444,26)end
elseif a.filter==4 then
local a5=a.Press.issues
if#a5==0 then a.wrap(b('ıiˇ¡WCKÀÛVG˜WZLPXMNP y˘]˚–ú∆E‚Üí –ìV¸.'),230,444,26)end
for l=#a5,1,-1 do
local c=210+(#a5-l)*72
a.card(8,c,464,66,function()a.Press.view=a5[l].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(a5[l].n),440,19)a.text(18,c+37,a.Press.headline(a5[l]),440,17)end
else
local F={}for V,L in ipairs(ak.contacts)do F[#F+1]=L end
table.sort(F,function(r,c)if r.trust==c.trust then return r.id<c.id end;return r.trust>c.trust end)
local u,s=a.pager(646,#F,5)if#F==0 then a.wrap(b('–ó+Z‘ËVG‰OCÂ˚–ú∆E‚Üí –õˆ¸.'),230,444,26)end
for j=u,s do
local L=F[j];local c=210+(j-u)*86
local q=m.Cities()[L.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,L)a.bold(84,c+8,L.name,240,20)a.text(84,c+34,L.role..' ¬∑ '..(q and m.title(q)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(L.trust)or'')..' ¬∑ '..L.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,w(126*N(L.trust,0,100)/100),8)
end
end
z.dock()end
end,
[78]=function(x,G,b,z,a,m,w,R,D)
return function()local f=a.person
a.header(m.shortPlace(a.hero)..' ‚Üí '..m.shortPlace(a.sel))local cN,ck=m.routeSteps(a.sel),m.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('ıiÏCy.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cN then
local cv=math.ceil(ck/5)local bX=G.stepEnergy(f,ck)local br=D(0,f.energy-x.cfg.energyStop)local bx=D(w(D(0,(a.hour or 8)+cv-22)/14+0.99),bX>br and 1+w((bX-br)/60)or 0)
a.bold(16,c,b('¿ ')..cv..b(' ')..(bx>0 and(b(' ¬∑ ¡: ')..bx)or''),448,24)a.text(16,c+36,b('–£¡MXHD]')..bX..b('  ')..f.energy..b(' ¬∑ : ')..(f.rations or 0),448,18)
c=c+70
if bx>0 then
c=a.wrap(f.tent and b('¯»h¡ÃPuJQÙ')or b('¯»h¡[K &ÊWZ]YXdFAŒEqYVG¿JQË~AKË+¡Ù'),c,444,25)+6
if(f.rations or 0)<bx then c=a.wrap(b('¿U @FsW.'),c,444,25)+6 end
end
else
c=a.wrap(b('¿Z^ˆB≈] XG¯ÏoXSF‡FK’ ~AjY¡.'),c,444,27)+10
end
local bH=a.Items
if bH and bH.lease and m.S(a.sel)~=bH.lease.cid then
c=a.wrap(b('˜ ~P^—ä=V]B”TCAh¡[NTQÃ.'),c,444,25)+6
end
c=D(c+8,330)if cN then
a.btn(8,c,464,72,b('–ò '),function()local bb=a.sel
local cr=function()z.walkTo(bb)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(bb,cr)else cr()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if x.screens.transit then
if R()and m.S(a.sel)then a.btn(8,c,228,62,b('–ë'),function()a.open('transit',1)end)end
a.btn(R()and m.S(a.sel)and 244 or 8,c,R()and m.S(a.sel)and 228 or 464,62,b('¿'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[79]=function(b,P,a)
return function()a.header(b('–ßtKÎ»oS'))local ax=a.ru and{'–ì–æ—Ä–æ–¥–∞ –∏ –¥–µ—Ä–µ–≤–Ω–∏','–î–æ—Ä–æ–≥–∏ –∏ –º–æ—Å—Ç—ã','–ñ–µ–ª–µ–∑–Ω—ã–µ –¥–æ—Ä–æ–≥–∏','–†–µ—Å—É—Ä—Å—ã','–†–µ–ª—å–µ—Ñ –∏ –ª–µ—Å','–¢–µ–º–ø–µ—Ä–∞—Ç—É—Ä–∞','–ù–æ–º–µ—Ä–∞ –¥–æ—Ä–æ–≥'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for j=1,7 do
a.btn(8,74+(j-1)*68,464,62,(a.on[j]and'‚óè  'or'‚óã  ')..ax[j],function()a.on[j]=not a.on[j];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'‚óè  'or'‚óã  ')..b('¿HD[SB(ÓDChVÃ)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;P.saveIndex()end)
a.bottom(a.go('map'))end
end,
[80]=function(b,z,a,m,w)
return function()a.header(a.debug and b('˛J@ﬁI(&◊S)')or b('¿XBEy˘j'),m.shortPlace(a.sel)..' ¬∑ '..a.stamp(0))local cl=a.current()local cU=(m.Z(a.sel)==3 and m.O(a.sel)>=55)and 4 or m.Z(a.sel)
for O,dB in ipairs(a.calendar())do
local r=8+(O-1)%3*155;local c=80+w((O-1)/3)*118
local t=a.heat(a.sel)-a.temps[cU][cl]+a.temps[cU][O]a.btn(r,c,152,110,nil,a.debug and function()a.date(O);m.updateRoutes();a.screen='map'end or nil)a.text(r+4,c+18,dB,144,19,true)
a.bold(r+4,c+52,(t>0 and'+'or'')..t..'¬∞',144,25,true)if O==cl then a.ink(r+16,c+94,120,7)end
end
a.wrap(b('ı e‹«zeB&O „C~FBd¡Ëo“˘CfÙ'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('¿Hﬂy˘'),function()z.live(30)end);a.btn(244,630,228,54,b('¿◊W=R'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[81]=function(x,b,P,a)
return function()a.header(b('–úˆ'))
local ai={{b('˜'),a.go('slots')},{b('–úiA”TCO'),function()a.open('roster',2)end},{b('–ëUCdÁ'),a.go('keys')},{b('˛ '),function()a.Guide.topic=nil;a.screen='help'end},
{b('¯'),a.go('settings')},{b('¯ '),function()a.Guide.newGame()end},{b('ı  '),function()if a.playing()then P.saveSlot(0,true)end;a.home()end},{b('ı  '),a.quit},
}for l,g in ipairs(ai)do a.btn(8,72+(l-1)*66,464,59,g[1],g[2])end
a.text(16,606,'Life17 '..x.ver..b(' ¬∑  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[82]=function(b,P,a)
return function()a.header(b('¯'))local function bA()P.saveIndex()end
a.btn(8,80,464,70,b('–Ø: '),a.otherLang)a.btn(8,160,464,70,b('–ëUCdÁ]tRˆ'),a.go('keys'))a.btn(8,240,464,70,b('˛: ')..(a.mapLite and b('”DFÓDN')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bA()end)
a.btn(8,320,464,70,b('˜w[N]')..(a.noEvents and b('ˆ')or b('ˆ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('˜‡OC”N'),a.go('diagnostics'))a.btn(8,490,464,60,b('˙: ')..(a.debug and b('ˆ')or b('ˆ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[83]=function(x,b,P,a,w)
return function()a.header(b('˜‡OC”N'))local cA=a.mem()local ai={{'Lua',tostring(_VERSION)},{b('ı'),x.ver},{b('¿'),cA and(w(cA)..' KB')or'‚Äî'},
{b('¿, '),a.highGC and(w(a.highGC)..' KB')or'‚Äî'},{b('˛ '),x.lean==nil and'‚Äî'or x.lean and b('')or b('')},{b('–ßO*Aqr'),P.ioReads..' / '..P.ioWrites},
{b('–†L^NO'),P.lastSaveBytes..' B'},{b('–ú'),'#'..a.seed..', '..(a.totalHex or 0)},}for l,g in ipairs(ai)do
local c=78+(l-1)*47
a.text(16,c,g[1],260,20);a.bold(280,c,g[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b('˙wXﬂj⁄'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[84]=function(x,ad,b,c6,o,bp,a,w,I)
return function()local q=ad.topic and bp[ad.topic]if not q then
a.header(b('˛ '))local n=#bp
local t=I(68,w(618/w((n+1)/2)))for j,i in ipairs(bp)do
local r,c=8+(j-1)%2*234,72+w((j-1)/2)*t
a.card(r,c,j==n and n%2==1 and 464 or 230,t-4,function()ad.topic=j end)
a.bold(r+12,c+7,o(i[1]),j==n and 440 or 210,19);a.text(r+12,c+t-33,o(i[2]),j==n and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(o(q[1]))local c=80
if q[3]then for V,d in ipairs(q[3])do local cO=#q[3]>=5;c=a.wrap(o(d),c,444,cO and 22 or 26)+(cO and 12 or 16)end
else
local aL=a.playing()and a.person.alive
local v=aL and ad.nextStep()local cb=0
for j,d in ipairs(c6)do
local cn=aL and d[3](a.person)a.box(14,c+2,20,20);if cn then a.ink(18,c+6,12,12)end
a.bold(46,c,o(d[1]),420,20)if not cn and cb<4 then cb=cb+1;c=a.wrapAt(o(d[2]),46,c+27,418,22,3)+8 else c=c+36 end
if j==v and d[4]and x.screens[d[4]]then a.btn(46,c,240,42,b('¿'),function()ad.topic=nil;if d[4]=='place'then a.open('place',3)else a.open(d[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ı '),function()ad.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('˝'),function()ad.topic=ad.topic%#bp+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[85]=function(ad,G,b,P,a,w)
return function()
local at=P.loadIndex()a.header(b('˛  ?'))local F={}for a3=1,at.nextHid do F[#F+1]=at.heroes[a3]end
if#F==0 then a.wrap(b('–óyIM…AHG˜ﬁCLœ]F“˘FKwdDG˙^NOÃFA+» ÿ„EXÿ.'),90,444,28)end
local a9
a.Face.coarse=#F>5
for j,t in ipairs(F)do
if j>8 then break end
local r,c=8+(j-1)%2*234,68+w((j-1)/2)*116
if ad.hid==t.hid then a9=t end
a.card(r,c,230,110,function()ad.hid=t.hid end)if ad.hid==t.hid then a.box(r+3,c+3,224,104);a.box(r+4,c+4,222,102)end
a.Face.draw(r+8,c+18,0.76,t.note and t.note:find('%.')and t.note or a.Face.of(t),t.age)local bf,bh=t.name:match('^(%S+)%s*(.*)$')a.bold(r+92,c+14,bf or t.name,132,19);a.text(r+92,c+38,bh or'',132,18)a.text(r+92,c+64,a.years(t.age),132,17)local ci,n=1,0;for h=1,6 do if t.stats[h]>n then ci,n=h,t.stats[h]end end
a.text(r+92,c+85,G.statNames()[ci]..' '..n,134,15)end
a.Face.coarse=nil
local function cx()a.candidate=P.loadHeroTemplate(a9.hid);return a.candidate end
if a9 then
a.btn(8,540,464,66,b('–ò: ')..a9.name,function()cx();a.screen='new'end)
a.btn(8,612,228,52,b('–ò'),function()cx();a.screen='creator'end)a.btn(244,612,228,52,b('–£'),function()a.confirm(b('–£ ?'),a9.name..b(' r’ ^rSG¯QCA‡ƒÃ.'),function()P.deleteHeroTemplate(a9.hid);ad.hid=nil end,b('–£'))
end)elseif#F>0 then a.text(16,560,b('¯TCoH.'),448,20,true)end
a.btn(8,670,228,50,b('˜»H'),function()if#F>=P.maxHeroes then a.err=b('–ú∆ „CV]LTC√-O.');return end
G.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('¿L÷PDÕ'),function()G.reroll();a.screen='new'end)a.btn(8,728,464,62,b('¯'),a.go(a.playing()and'menu'or'start'))end
end,
[86]=function(bF,ad,b,P,o,a)
return function()a.header(b('–ëUCdÁ'),b('÷LTCdÀFKZzD'))
ad.key=ad.key or'up'for l,j in ipairs({'up','down'})do
local r=8+(l-1)*236
a.btn(r,74,228,70,'',function()ad.key=j end)a.bold(r+8,82,j=='up'and b('ı')or b('¯'),212,19,true)a.text(r+8,110,o(bF[a.keys[j]][2]),212,16,true)if ad.key==j then a.ink(r+8,134,212,5)end
end
local aT=math.ceil(#bF/2)for l,u in ipairs(bF)do
local r,c=8+(l>aT and 236 or 0),154+(l-1)%aT*52
a.btn(r,c,228,46,'',function()a.keys[ad.key]=l;a.sideOff=false;P.saveIndex()end)a.text(r+8,c+14,(a.keys[ad.key]==l and'‚óè 'or'')..o(u[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'‚óè 'or'‚óã ')..b('˜+JB“DQFyÚ∆IDNO˘'),function()a.keys.page=not a.keys.page;P.saveIndex()end)a.wrap(b('ıP” O[+M˚ﬁ¸FÍ[˚V¸.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}