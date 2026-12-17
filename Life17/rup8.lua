return{[1]=function(v,W,da,z,b,n,a,r)
return function()a.header(b('Ğ‘ '),b('~ÆBO'))local c=a.wrap(b('Ğ§NCØÄq[DÿhuùfåFKVoBåAZAjğhHGİLMCDHË.'),74,444,22,3)+6
if W.free and r()<W.free then a.wrap(b('÷OéBÿÁÍXMGøVöéçÙÄOILÕ@f')..W.free-r()..'.',c,444,24);a.bottom(a.go('deals'));return end
for d,m in ipairs(da)do
local a6;for T,f in ipairs(W.past)do if f[1]==d then a6=true end end
local cJ=a6 or m.last and z.age(a.person)>m.last-8
if cJ then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(n(m.t)..'?',n(m.x)..' '..b('õÎEK[yM= êXE')..a.dollars(m.cost)..'.',function()v.tx(function()W.start(d);return true end);a.screen='dream'end,b('ıFÑwé'))end)end
a.bold(18,c+6,n(m.t)..(a6 and b(' Â· ')or cJ and b('áÚCÉN')or''),330,19);a.text(350,c+7,b(' ')..a.dollars(m.cost),114,16)a.wrapAt(n(m.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[2]=function(v,W,dc,df,b,S,n,a,l,a0,p,u,r,aA)
return function()local e=W.s
if not e then return aA()end
local m=a0(e)a.header(n(m.t),e.st and n(dc[e.st])or b(' ')..e.ch..b('  4'))if e.st then a.wrap(S.say(df[m.id][e.st],{n=e.n,f=e.f}),84,444,28)local U=365-(r()-(e.end_ or 0))
if U>0 then a.wrap(b('øVöééçÙÄOILÕ@f')..U..'.',560,444,22)else a.btn(8,596,464,54,b('ĞœÇJ'),function()v.tx(W.another)end)end
a.bottom(a.go('deals'));return end
local L,t=m.ch[e.ch],{n=e.n,f=e.f,c=e.home}a.bold(16,74,n(L[1]),448,22)local c=a.wrap(S.say(L[2],t),104,444,23,4)+6
if r()<e.rest then
a.line(14,c,466,c);a.wrap(b('ÀêB:@SEÊNGĞ“ØBYHN=ôLÕ@f')..e.rest-r()..b('GúØÇUAçÙCd.'),c+10,444,23);c=c+84
else
a.text(16,c,b('÷ ')..e.pr..b('  100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,p(240*e.pr/100),11);c=c+28
end
for T,f in ipairs((W.conds()))do
local aT=f[2]>=f[3]a.box(16,c+4,14,14);if aT then a.ink(19,c+7,8,8)end
a.text(40,c,f[1],290,18);a.text(336,c,f[3]==1 and(aT and b('')or b(''))or(f[4]and a.dollars(f[2])..' / '..a.dollars(f[3])or a.num(p(f[2]))..' / '..f[3]),130,18);c=c+26
end
if W.say then c=a.wrap(W.say,c+2,444,22,2)end
c=u(c+4,330)local cg=r()>=e.rest and e.pr<100
if cg then
local U=10-(r()-e.did)if U>0 then a.text(16,c+8,b('÷+öÿhôLÕ@f')..U,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()W.work(1)end);a.bold(18,c+4,n(m.w),440,18);a.text(18,c+25,b('2 ,  -10 Â·  +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()W.work(2)end);a.bold(18,c+4,n(m.b[1]),440,18);a.text(18,c+25,b('3ôdF~HDI-18áÚåB')..W.odds()..b('%: +30,  -4'),440,16);c=c+53
end
elseif e.pr>=100 and r()>=e.rest then
local T,dv=W.conds()if dv then a.btn(8,c,464,56,b('À'),function()if W.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b('ıSES]GúDJÔIFwÉYUEÄó'),c,444,22)+6 end
end
a.text(16,c+4,b('úçÖßST:'),440,17);c=c+27
for j,k in ipairs({10,100,1000})do a.btn(8+(j-1)*156,c,150,44,a.dollars(k),function()if not W.save(k)then a.err=b('şÁ .')end end)end
c=c+50
a.btn(8,c,464,44,e.auto and b('ì&Q= TöR+Sö:@')or b('ì&Q= TöR+Sö:RN'),function()v.tx(function()e.auto=not e.auto or nil;return true end)end);c=c+50
if c<=610 then
local b_=m.id=='br'and l.S(a.hero)~=e.c
if b_ then a.btn(8,c,228,44,b('ÀîÇÆT'),function()a.sel=l.cityHex(e.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(b_ and 244 or 8,c,b_ and 228 or 464,44,b('úDÖ'),function()a.confirm(b('úDÖ?'),b('úçUÏCUAïÓ=GĞ“~RVhRCN.'),W.drop,b('ú'))end)
end
a.bottom(function()W.say=nil;a.screen='deals'end)end
end,
[3]=function(x,r)
return function(F,i)local C={}if i.m=='gone'then return end
if i.owe and r()>=i.due then return'rv_back'end
if i.s<=12 then return'rv_fall'end
if i.m~='war'then C[1]='rv_price';if i.t==4 then C[2]='rv_price'end end
C[#C+1]='rv_poach';C[#C+1]='rv_order'if(i.k or 0)<2 and i.t~=1 then C[#C+1]='rv_dirt'end
if not i.m and(i.t~=4)then C[#C+1]='rv_pact'end
if i.s>=60 and i.sh<45 and F.acqK==0 then C[#C+1]='rv_buy'end
if x(4)==1 then C[#C+1]='rv_fire'end
for j=#C,1,-1 do if C[j]==i.last then table.remove(C,j)end end
return C[x(#C)]end
end,
[4]=function(v,aX,b,g,S,n,a,x,bv,r,ce)
return function(F,j)
local i,m=g.of(F),g.DO[j]if not i or not m or i.m=='gone'or r()-(i.d or-99)<14 then return false end
local aT=m[6]or m[5];if j==2 then aT=m[5]end
if(j==2 or j==5)and aT and not aT(i)then a.err=b('÷d Ñw×ç].');return false end
local k=m[2](F)
if bv(F,k)or not a.Week.spend(90)then return false end
return v.tx(function()i.d=r();aX.payFrom(F,k)local w,ci;if x(100)<=m[3](F,i)then w,ci=m[4](F,i)else w,ci=m[5](F,i)end
g.say=S.say(w,ce(F))..(ci or'');a.log(b('÷'),n(m[1])..'. '..g.say)
return true
end)end
end,
[5]=function(v,aX,b,g,ak,am,S,a,x,dG,bv,r,ce)
return function(F,k)local i,h=g.of(F),a.person
if not i or i.m=='gone'or r()-(i.d or-99)<14 then return false end
if k<=0 or bv(F,k)or not a.Week.spend(60)then return false end
return v.tx(function()i.d=r();local f=k/g.ask(F);local t=ce(F)if i.foe then g.say=S.say(am('Â«Ğ’Ğ°Ğ¼? Ğ›ÑƒÑ‡ÑˆĞµ ÑĞ¾Ğ¶Ğ³ÑƒÂ», {ÑĞºĞ°Ğ·Ğ°Ğ»|ÑĞºĞ°Ğ·Ğ°Ğ»Ğ°} {n} Ğ¸ {Ğ´Ğ¾ÑÑ‚Ğ°Ğ»|Ğ´Ğ¾ÑÑ‚Ğ°Ğ»Ğ°} ÑĞ¿Ğ¸Ñ‡ĞºĞ¸. Ğ¡Ğ¿Ğ¸Ñ‡ĞºĞ¸ Ğ¾Ñ‚ÑÑ‹Ñ€ĞµĞ»Ğ¸.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),t);return true end
if f>=1 then
aX.payFrom(F,k);dG(F,i,130+x(80));ak.addFame(F.cid,4)g.say=S.say(am('{n} {Ğ¿Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ»|Ğ¿Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ»Ğ°} Ğ¿Ğ¾Ğ´Ğ¿Ğ¸ÑÑŒ Ğ¸ {ÑƒĞ½Ñ‘Ñ|ÑƒĞ½ĞµÑĞ»Ğ°} ĞºĞ¾Ñ‚Ğ°. Ğ£Ğ»Ğ¸Ñ†Ğ° Ğ²Ğ°ÑˆĞ°: Ğ³Ğ¾Ğ´Ğ° Ğ½Ğ° Ñ‚Ñ€Ğ¸, Ğ¿Ğ¾ĞºĞ° Ğ½Ğµ Ğ¿Ñ€Ğ¸Ğ´Ñ‘Ñ‚ ĞºÑ‚Ğ¾-Ñ‚Ğ¾ Ğ½Ğ¾Ğ²Ñ‹Ğ¹.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),t)
a.Past.add(b('İËUWL&f')..i.n..', '..a.dollars(k)..'.')elseif f>=0.75 then g.say=S.say(am('{n} Ğ´Ğ¾Ğ»Ğ³Ğ¾ ÑĞ¼Ğ¾Ñ‚Ñ€Ğ¸Ñ‚ Ğ½Ğ° Ñ†Ğ¸Ñ„Ñ€Ñƒ. Â«Ğ•Ñ‰Ñ‘ Ğ½ĞµĞ¼Ğ½Ğ¾Ğ³Ğ¾, Ğ¸ Ñ Ğ½Ğ°Ñ‡Ğ½Ñƒ ÑĞ¾Ğ±Ğ¸Ñ€Ğ°Ñ‚ÑŒ Ğ²ĞµÑ‰Ğ¸Â».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),t)
elseif f>=0.4 then g.say=S.say(am('Â«Ğ­Ñ‚Ğ¾ Ğ·Ğ° Ğ²Ğ¸Ñ‚Ñ€Ğ¸Ğ½Ñƒ? Ğ’Ğ¸Ñ‚Ñ€Ğ¸Ğ½Ğ° Ğ¿Ñ€Ğ¾Ğ´Ğ°Ñ‘Ñ‚ÑÑ Ğ¾Ñ‚Ğ´ĞµĞ»ÑŒĞ½Ğ¾Â».','"Is that for the window? The window is sold separately."'),t)else i.k=(i.k or 0)-1;g.say=S.say(am('{n} ÑĞ¼ĞµÑ‘Ñ‚ÑÑ Ñ‚Ğ°Ğº, Ñ‡Ñ‚Ğ¾ Ğ¿Ñ€Ğ¸Ñ…Ğ¾Ğ´Ğ¸Ñ‚ ĞºĞ¾Ñ‚ Ğ¿Ğ¾ÑĞ¼Ğ¾Ñ‚Ñ€ĞµÑ‚ÑŒ.','{n} laughs so hard that the cat comes to see.'),t)end
a.log(b('÷'),a.dollars(k)..'. '..g.say)return true
end)end
end,
[6]=function(aX,b,g,n,dn,a,E,p,u,r,K,aV,ed)
return function()local F=aX.firms[E(aX.selIdx,1,u(1,#aX.firms))];local i=g.of(F)if not F then a.screen='business';return end
a.header(b('÷'),F.name)
if not i or i.m=='gone'then a.wrap(i and b('Ğ£ÛùBÊGĞ¦UéçÙLÇÄFÙDCÃEXEÉDN.')or b('ÀêBÄ ÌI~&GøXEÛ?'),84,444,27);if g.say then a.wrap(g.say,200,444,24,6)end;a.bottom(function()g.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=F.cid,fem=i.f})a.bold(136,74,i.n,330,22);a.text(136,102,(i.foe and b(' ')or n(dn[i.t]))..', '..ed(i),332,17)a.text(136,128,i.m=='war'and b('Ğ˜ÁPÆùU')or i.m=='pact'and b('Ğ¢ÏhVj EùU')or b('Ğ¢jN T y]'),332,17)
a.text(136,152,b('õBX äí')..K(i.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,p(326*i.sh/100),10)local dA,dS=g.mult(F)local c=a.wrap(g.say or b('ÀËQSh')..K(dA*100)..b('% Yr]EJFùUB')..K(dS*100)..b('%GıXöÒÓWà&CSFùUFOöÿhAZBL&T.'),202,444,22,4)+6
c=u(c,296)local U=14-(r()-(i.d or-99))if U>0 then a.wrap(b('÷+öÿh~ôLÕ@f')..U,c,444,23);a.bottom(function()g.say=nil;a.screen='business'end);return end
for j,m in ipairs(g.DO)do
local k,D=m[2](F),m[3](F,i)
a.btn(8,c,464,48,'',function()g.act(F,j)end)a.bold(18,c+4,n(m[1]),440,18);a.text(18,c+25,(k>0 and a.dollars(k)or b('Õ@UÎ'))..' Â· '..(D>=100 and b('[ïT')or b(' ')..D..'%')..b(' Â· 1,5 '),440,16);c=c+53
end
g.sum=g.sum or aV(g.turn(F)*2)a.text(16,c+2,b('İËÖSEL&TGõBùUf')..a.dollars(g.sum),448,17);c=c+26
local I=aV(g.turn(F)*0.5)a.btn(8,c,110,44,'-'..a.money(I),function()g.sum=u(5,g.sum-I)end);a.btn(124,c,110,44,'+'..a.money(I),function()g.sum=g.sum+I end)
a.btn(240,c,232,44,b('À'),function()g.bid(F,g.sum)end)a.bottom(function()g.say=nil;a.screen='business'end)end
end,
[7]=function(v,b,g,ak,a,l,E,p,ap,aq,a5,ae)
return function()local h,A=a.person,l.S(a.hero);local w=A and l.Cities()[A]if not w or w.ghost or(w.class or 1)<3 then a.err=b('Ğ‘è YäÊöPÍæ^Şe:P@LÉUALQPPJUó');return false end
if h.traits and h.traits.record then a.err=b('÷WàöÍè YäIÉåòGúOMFVjÈFãÿó');return false end
if a5(g.BANK)then return false end
return v.tx(function()
aq(g.BANK);g.s.b={c=A,cap=g.BANK-g.CHARTER,dep=0,lv=2,tr=E(42+p(ak.getFame(A)/4),20,65),own=0,w=0,y=a.year}ap(b('Ğ‘'),ae(A)..b(':@ïAYäGÀLÄPØ*oÁéuNqãZrîQFCuBN Q.'))
if a.Past then a.Past.add(b('úäW×hèFe ')..ae(A)..'.')end
return true
end)end
end,
[8]=function(b,aG,g,ak,a,ap,u,G,aq,K,aV,ae)
return function(aW)local s,h=g.s.b,a.person;if not s then return 0 end
local cf=K((s.own or 0)+s.dep*0.04);local au=G(h.cash,cf);aq(au)ak.addFame(s.c,-35);if g.s.p then g.s.p.cr=u(5,g.s.p.cr-15)end
if(s.own or 0)>0 or s.lv==3 or au<cf then aG.openCase(s.c,b('şOÍèT'),aV(u(500,(cf-au)*0.2)),30+((s.own or 0)>s.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b('Ğ›ÓÍèFe ')..ae(s.c)..'.')end
ap(b('Ğ‘'),ae(s.c)..': '..aW);g.s.b=nil
return au
end
end,
[9]=function(b,bU,g,S,a,E,x,b5,ap,u,K,bw)
return function(s,ac)local o,m=b5(s.c),bU[s.lv]local cM=g.loans(s)local aE=g.depTarget(s);s.dep=u(0,K(s.dep+(aE-s.dep)*(aE>s.dep and 0.06 or 0.14)))
local au=cM*m[3]/52-s.dep*0.045/52-35-(s.cap+s.dep)*0.011/52
local a8=x(8)==1 and cM*x(9)/1000*m[4]*(o=='decline'and 3 or o=='boom'and 0.5 or 1)or 0
if a8>s.cap*0.02 then ap(b('Ğ‘'),b('ıX&ÚJ BO&ùP ~&ÒÑ„G÷pÙ')..a.dollars(K(a8))..'.')end
s.w=bw(K(au-a8));s.cap=K(s.cap+s.w)local cR=(s.own or 0)/u(1,s.cap)s.tr=E(s.tr+(s.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[s.lv]-(cR>0.25 and 0.5 or 0)-(o=='decline'and 0.3 or 0)+(60-s.tr)*0.004,2,95)if ac then ac.bizProfit=(ac.bizProfit or 0)+s.w end
if s.cap<u(2000,s.dep*0.03)then g.ruin(b('×@UÎRCàJÔFCuZpIçó'));if ac then ac.stopReason=b('õ  ')end;return end
local d=m[5]*(o=='decline'and 3 or 1)*(s.tr<35 and 3 or s.tr>70 and 0.6 or 1)*(cR>0.4 and 2.5 or 1)
if s.dep>s.cap and x(10000)<=d and not S.q[1]then
g.run(s);if ac then ac.stopReason=b('Ğ£PÎEèíL+IEØ')end
end
end
end,
[10]=function(g,a,l,r,dU,K)
return function()local A=l.S(a.hero);if not A or l.Cities()[A].ghost then return{}end
local L=g.cache;if L and L.c==A and L.d==r()and L.n==#g.s.r then return L.l end
local C,bN={},{[A]=true}for T,i in ipairs(g.s.r)do if i.a==A then bN[i.b]=true elseif i.b==A then bN[i.a]=true end end
for T=1,5 do
local bh=l.roadPath(l.cityHex(A),function(j)local f=l.S(j);return f and not bN[f]and not l.Cities()[f].ghost end)if not bh then break end
local aE=l.S(bh[1]);bN[aE]=true
local q,c=l.Cities()[A],l.Cities()[aE]local V=q.railNet and q.railNet==c.railNet and q.station and c.station or false
if#bh<=16 then C[#C+1]={b=aE,path=bh,old=V,cost=K(dU(A,aE,bh)*(V and 1.15 or 1)),full=g.railFull(A,aE,#bh-1)}end
if a.pause then a.pause()end
end
g.cache={c=A,d=r(),n=#g.s.r,l=C}return C
end
end,
[11]=function(v,b,g,a,l,ap,aq,K,a5,aV)
return function(f)local e,A=g.s,l.S(a.hero)if#e.r>=4 then a.err=b('Ğ§NCeFBÄ ~oGÀÈöé&DÚCÉKN.');return false end
local aB=f.old and f.cost or aV(f.cost*0.2);if a5(aB)then return false end
return v.tx(function()aq(aB);local i={id=e.n,a=A,b=f.b,path=f.path,cost=f.cost,full=K(f.full),p=f.old and 100 or 0,paid=aB,q=f.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#f.path-1)}
e.n=e.n+1;e.r[#e.r+1]=i;g.cache=nil
ap(b('Ğ–SÕ[@e'),g.line(i)..(f.old and b(':@eBÊFÃCÍÑ„N^qD^.')or b(':*LÄhS Á H]GõeRt]EKZ.')))
if a.Past then a.Past.add((f.old and b('şUBSÕ[@ef')or b('øQBSÕ[@ef'))..g.line(i)..'.')end
return true
end)end
end,
[12]=function(aj,b,g,ak,S,l,x,ap,u,G,r,aq,K,bw)
return function(i,h,ac)
if i.p<100 then
if i.stop and i.stop>r()then return end
local k=K(i.cost*0.8/i.weeks)if h.cash<k then if not i.dry then ap(b('Ğ–SÕ[@e'),g.line(i)..b('fORt*QMFDHíDJ.'))end;i.dry=true;return end
i.dry=nil;aq(k);i.paid=i.paid+k;i.p=G(100,i.p+100/i.weeks)if ac then ac.bizProfit=(ac.bizProfit or 0)-k end
if i.p>=99.5 then i.p=100;l.layRail(i.path);ak.addFame(i.a,20);ak.addFame(i.b,20);aj.refresh()if not S.push('mg_open',{c=i.b,id=i.id,m=g.line(i)})then ap(b('Ğ–SÕ[@e'),g.line(i)..b(':@UCYä.'))end
if ac then ac.stopReason=b('õBeBYä')end end
return
end
local au,aw=g.take(i)if i.stop and i.stop>r()then au=0 else i.stop=nil end
au=au*(88+x(24))/100*(i.ex and 1.3 or 1);if i.ex then i.ex=i.ex-1;if i.ex<=0 then i.ex=nil end end
i.w=bw(K(au-aw));if i.w>=0 then h.cash=h.cash+i.w else aq(-i.w)end
if ac then ac.bizProfit=(ac.bizProfit or 0)+i.w end
if x(16)==1 then i.q=u(1,i.q-1)end
if i.q<=6 and x(1000)<=(7-i.q)*7 and not S.q[1]then S.push('mg_crash',{c=i.a,id=i.id,m=g.line(i)});i.stop=r()+21;if ac then ac.stopReason=b('şÅUCÆÊ@e')end end
end
end,
[13]=function(g,ak,S,E,x,b5,p,u,r,aq,K,bw)
return function(f,h,ac)
f.reach=K(g.readers(f.c))local aE=g.paperTarget(f);f.circ=u(200,K(f.circ+(aE-f.circ)*(aE>f.circ and 0.045 or 0.09)+f.circ*(x(7)-4)/200))f.cr=E(f.cr+(f.tone==1 and(82-f.cr)*0.012 or f.tone==2 and(22-f.cr)*0.016 or(34-f.cr)*0.014),3,97)
local o=b5(f.c);local dt=o=='decline'and 0.72 or o=='boom'and 1.2 or 1
local au=f.circ*0.042*dt*(({0.97,1.1,1})[f.tone])+(f.tone==3 and 70 or 0)f.w=bw(K(au-185-f.circ*0.0135));if f.w>=0 then h.cash=h.cash+f.w else aq(-f.w)end
if ac then ac.bizProfit=(ac.bizProfit or 0)+f.w end
if p(r()/7)%8==0 then local k=f.cr>=60 and 2 or f.cr<25 and-1 or 1;for L in pairs(ak.fame)do if k<0 or ak.getFame(L)<60 then ak.addFame(L,k)end end end
if x(1000)<=(f.tone==2 and 14 or f.tone==1 and 4 or 2)and not S.q[1]then g.suit(f)end
end
end,
[14]=function(v,b,g,a,l,ap,aq,K,a5,ae)
return function()local A=l.S(a.hero);local w=A and l.Cities()[A]if not w or w.ghost or(w.class or 1)<2 then a.err=b('Ğ—ÌICVàAA [öFzÁ Oó');return false end
if a5(g.PAPER)then return false end
return v.tx(function()aq(g.PAPER);local cU=K(g.readers(A));g.s.p={c=A,reach=cU,circ=K(cU*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}ap(b('Ğ“'),b('ÀLÄR^LPSW QPRÊ&GĞ•EOËZAXùuL.'))
if a.Past then a.Past.add(b('úVÆ×ÍæŞNFe ')..ae(A)..'.')end;return true
end)end
end,
[15]=function(v,b,g,a,ap)
return function(aN,ad)
local e,h,k=g.s,a.person,0
if aN=='b'and e.b then k=g.bankValue(e.b)elseif aN=='p'and e.p then k=g.paperValue(e.p)elseif aN=='r'then local i=g.find(ad);if not i then return false end;k=g.railValue(i)else return false end
return v.tx(function()h.cash=h.cash+k;if aN=='b'then e.b=nil elseif aN=='p'then e.p=nil else local i,d=g.find(ad);if i.p>=100 then e.old=e.old or{};e.old[#e.old+1]=i.path end;table.remove(e.r,d)end
g.cache=nil;ap(b('Ğ‘æCDğ'),b('ÀHåÙB')..a.dollars(k)..'.');return true
end)end
end,
[16]=function(b,g,a,p,r,ae)
return function()local e,h=g.s,a.person
a.header(b('Ğ‘æCDğ'),b('  ')..a.money(h.cash))local c=a.wrap(b('Ğ—ÌIçÙDÇLÄôSV^ DOÏ ZAàQ=P ~^ÍYoó'),76,444,23)+8
local function b1(w,q,a1)a.card(8,c,464,74,a1);a.bold(20,c+8,w,430,20);a.text(20,c+40,q,430,17);c=c+80 end
local s,f=e.b,e.p
b1(b('Ğ‘')..(s and' Â· '..ae(s.c)or''),s and b(' ')..a.money(s.cap)..b(' Â·  ')..a.money(s.dep)..b('áR+S ')..a.money(s.w)or b(' ')..a.dollars(g.BANK)..b('áôCUAACLÄ'),function()a.screen='mg_bank'end)
b1(b('Ğ“')..(f and' Â· '..ae(f.c)or''),f and b(' ')..a.num(f.circ)..b('áR+S ')..a.money(f.w)or a.dollars(g.PAPER)..b('á@UÎéJFØDA]'),function()g.say=nil;a.screen='mg_paper'end)
for T,i in ipairs(e.r)do b1(g.line(i),i.p<100 and b('DHM=FYVE')..p(i.p)..'%'..(i.dry and b('áRN@UÎ')or'')or i.stop and i.stop>r()and b('KÕBDÈ')or b(' ')..i.q..b('/10áR+S ')..a.money(i.w),function()g.id=i.id;a.screen='mg_line'end)end
if#e.r<4 then a.btn(8,c+2,464,54,b('ÀHçÖZAËÖSÕÓö@e'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[17]=function(v,b,bU,g,n,a,aH,bs,ae)
return function()local s,h=g.s.b,a.person
a.header(b('Ğ‘'),s and ae(s.c)or b('ÓÏ@UAA'))
if not s then
local c=a.wrap(b('Ğ›öAÌò@UFÄ@ÁCP@X@eGÀêBiPLÈFÑwCSEÆNGşÜBLÃöF ~o@UIz~ÈPó'),84,444,26)+12
c=a.wrap(b('Ğ§t COåÁC@XFtÍæCzIAtéUCàÁ=PWÑ„ó'),c,444,26)+16
a.btn(8,c,464,60,b('úäIèá ')..a.dollars(g.BANK),aH(b('ú ?'),b('Ğ˜  ')..a.dollars(g.CHARTER)..b('ÚÁëå&FQAAöDÅGúDJ]CDèN TMJ^.'),g.openBank,b('ú')))
a.bottom(a.go('mogul'));return
end
local c=78
local function Z(t,_)a.text(16,c,t,270,18);a.bold(290,c,_,176,18);c=c+27 end
Z(b('õ '),a.dollars(s.cap));Z(b('õ ö'),a.dollars(s.dep));Z(b('Ğ åÙ@X'),a.dollars(g.loans(s)));Z(b('Ğ›  Ñ„'),a.dollars(g.vault(s)));Z(b('ÀzIB+Sö'),a.dollars(s.w))
bs(c,b('ı'),s.tr,100);c=c+32
a.text(16,c,b('ş@Ç@X:'),440,18);c=c+26
for d=1,3 do local q=8+(d-1)*157;a.btn(q,c,150,48,n(bU[d][1]),function()v.tx(function()s.lv=d;return true end)end);if s.lv==d then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+56
local I=s.cap>=400000 and 100000 or s.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b('õ ')..a.money(I),function()g.move(I)end);a.btn(244,c,228,48,b('Ğ— ')..a.money(I),function()g.move(-I)end);c=c+56
c=a.wrap((s.own or 0)>0 and b('İPAô@UÎ ')..a.dollars(s.own)..b('Gú Ñ^ [öPqT.')or b('Ğ˜WÑ„BçÙÈIAÕÍGĞ•Aè NFã= BÁ.'),c,444,21,2)+6
a.btn(8,c,228,48,b('õÈIWÑ„B')..a.money(I),function()g.borrow(I)end);a.btn(244,c,228,48,b('õ'),function()g.borrow(-I)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b('ÀHÇèá ')..a.dollars(g.bankValue(s)),aH(b('ÀHÇè?'),b('õØAÓW yÎUtGĞœçNÍFAÄÒçó'),function()g.sell('b');a.screen='mogul'end,b('À')))end
a.bottom(a.go('mogul'))end
end,
[18]=function(b,g,a,l,aH,u,aV,ae)
return function()local A=l.S(a.hero)a.header(b('Ğ–SÕ[@e'),A and not l.Cities()[A].ghost and b('ŞeB')..ae(A)or'')local C=g.routes()if not C[1]then a.wrap(b('úöBSi AËå:RU ×heW@ehWÔ+.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b('Ğ S òPXIeG÷HíÁR+SAATöR+Sö Ã@UGĞ˜ULWMN@~ëØFu D.'),78,444,22)+8
for T,f in ipairs(C)do
a.card(8,c,464,84,aH((f.old and b('şÖef')or b('÷HÖef'))..ae(f.b)..'?',f.old and b('ıDöÿ@eFòI7  10Gõ=WBOf')..a.dollars(f.cost)..'.'or b('÷O*ÈôDFàJ]CE+SGĞ•AUAuQ=FDHíDèNGõÎE')..a.dollars(f.cost)..'.',function()if g.lay(f)then a.screen='mogul'end end,f.old and b('ş')or b('÷')))
a.bold(20,c+8,ae(f.b)..' Â· '..a.money(f.cost),430,20)local i={a=A,b=f.b,full=f.full,cost=f.cost,q=10,fare=0};local t,D=g.take(i)a.text(20,c+34,(f.old and b('ËÖYVö')or b('VF+SI').. 10+4*(#f.path-1))..b('áÚDV ')..#f.path-1,430,17)
a.text(20,c+57,b('oUL yÿNPR+Sö ')..a.money(aV(u(0,t-D)*1.12))..b('@EJÜ'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[19]=function(v,de,b,g,n,a,aH,bs,p,r,aq,K,a5)
return function()local i=g.find(g.id);if not i then a.screen='mogul';return end
a.header(b('Ğ–SÕ[@e'),g.line(i))local c=82
local function Z(t,_)a.text(16,c,t,270,18);a.bold(290,c,_,176,18);c=c+29 end
Z(b('õ'),a.dollars(i.paid or i.cost))if i.p<100 then
Z(b('õR+SöëDHË'),a.dollars(K(i.cost*0.8/i.weeks)));bs(c,b('Ğ“'),i.p,100,p(i.p)..'%');c=c+36
c=a.wrap(i.dry and b('ıUÎRNGĞ CÈëJqOöP@^].')or i.stop and i.stop>r()and b('Ğ Y DÈ ÿÁ@f')..i.stop-r()or b('Ğ S òGıUA~È ßSíi.'),c,444,25)+12
else
Z(b('ÀzIB+Sö'),a.dollars(i.w));Z(b('÷à&Cò'),i.q..'/10')if i.stop and i.stop>r()then Z(b('ÀÕBDÈ ÿÁ@'),tostring(i.stop-r()))end
c=a.wrap(i.q<=6 and b('Ğ S DäGøBğÍÊößÅU.')or b('ÀòILMG÷ä*òIdUfoMCVt.'),c,444,23)+8
a.text(16,c,b('Ğ‘:'),440,18);c=c+26
for d=-1,1 do local q=8+(d+1)*157;a.btn(q,c,150,48,n(de[d][1]),function()v.tx(function()i.fare=d;return true end)end);if(i.fare or 0)==d then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+60
if i.q<10 then a.btn(8,c,464,52,b('ÀLSçÖòIÂ· ')..a.dollars(g.railFix(i)),function()local k=g.railFix(i);if not a5(k)then v.tx(function()aq(k);i.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(i.p<100 and b('Ğ‘HÖAãÇÂ· ')or b('ÀHÇeá '))..a.dollars(g.railValue(i)),aH(b('À?'),g.line(i)..b('Gõi@ò ')..a.dollars(g.railValue(i))..'.',function()g.sell('r',i.id);a.screen='mogul'end,b('À')))
a.bottom(a.go('mogul'))end
end,
[20]=function(v,b,g,n,dp,a,aH,bs,u,r,ae)
return function()local f=g.s.p
a.header(b('Ğ“'),f and ae(f.c)or b('NÁPØDIBÊAU'))if not f then
local c=a.wrap(b('Ğ‘æŞNBÆö DOÓGıUÎ*z]MRt]FQESNéÑHFMWL&VqsÿÿNPÍèGĞ˜ BTCVEçÙKDIW.'),84,444,26)+16
a.btn(8,c,464,60,b('úVÇNá ')..a.dollars(g.PAPER),aH(b('úVÇN?'),b('÷èğFBA+jFYjRCMGÀLÄC=ùÍòPÚê.'),g.openPaper,b('ú')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b('Ğ¢ ')..a.num(f.circ)..b('á B+Sö ')..a.dollars(f.w),448,19)bs(104,b('ı'),f.cr,100)for d=1,3 do local q=8+(d-1)*157;a.btn(q,136,150,46,n(dp[d][1]),function()v.tx(function()f.tone=d;return true end)end);if f.tone==d then a.box(q+3,139,144,40);a.box(q+4,140,142,38)end end
local c=a.wrap(g.say or f.tone==1 and b('Ğ§Ã]hNCïÈPÁÍæFAMöÒçGøEÉO.')or f.tone==2 and b('şz*HåÁ=WOFBVLCNGĞ˜ôÿCVòPW.')or b('õØDAVæÏqzØÊöGĞ§MQSIÊN.'),192,444,22,4)+6
c=u(c,262)local U=14-(r()-(f.d or-99))if U>0 then a.text(16,c,b('÷+öÿ T&ôLÕ@f')..U,448,19);c=c+36
else for j,m in ipairs(g.DO)do
local ef=not m[5]or m[5]()a.btn(8,c,464,50,'',function()g.act(j)end);a.bold(18,c+5,n(m[1]),440,18);a.text(18,c+27,ef and b('2ôdBÂ·ÚåB')..m[2](f)..'%'or n(m[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b('ÀHÇNá ')..a.dollars(g.paperValue(f)),aH(b('ÀHÇN?'),b('øVhoÚCzJFw[pÇEt.'),function()g.sell('p');a.screen='mogul'end,b('À')))
a.bottom(function()g.say=nil;a.screen='mogul'end)end
end,
[21]=function(v,b,aG,aa,a,l,X,bv,r)
return function(j)local m,o,h=aa.DO[j],aa.e,a.person
if not m or not aa.ready()or j==6 and not o.me then return false end
if(aG.prisonDays or 0)>0 then a.err=b('úöBçÙæEÇå&.');return false end
if m[2]and not X()then a.err=b('ı ÑÜE[EzQf')..l.title(l.Cities()[o.c])..'.';return false end
local k=m[3]and m[3]()or 0
if bv(h,k)then return false end
return v.tx(function()local e,aW=m[4](h,o,k)if not e then a.err=aW;return false end
if not a.Week.spend(120)then return false end
h.cash=h.cash-k;o.did=r();aa.say=e
a.log(b('ı'),aa.name(j)..'. '..e);return true
end)end
end,
[22]=function(b,aa,a,l,p,X,dM,u,cd,r)
return function()local o=aa.e;if not o then a.screen='deals';return end
a.header(b('ı'),cd(o))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=o.n,cid=o.c,fem=o.f,age=(o.end_ or a.year)-o.by},o.cl>=70 and 1 or o.cl<25 and 2 or nil)a.bold(136,74,o.n,330,22)
local bg=aa.title(o):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(bg..', '..(o.end_ or a.year)-o.by..b(' .'),136,102,330,21,1)a.text(136,126,b('Ğ–Á: ')..l.title(l.Cities()[o.c])..(o.wed and b('áWtW ')..o.wed or''),332,17)
a.text(136,150,b('ı ')..o.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,p(o.cl*3.14),12)local c=204
if aa.say then c=a.wrap(aa.say,c,444,23,4)+6
else for d=#o.hist,u(1,#o.hist-3),-1 do a.bold(16,c,tostring(o.hist[d][1]),56,17);a.text(78,c,o.hist[d][2],384,17);c=c+23 end end
c=u(c+6,306)local function b0()aa.say=nil;a.screen='deals'end
if o.st then a.wrap(o.st=='dead'and b('ıÅBNGĞ˜DjAàJpFOîÇÒLIi.')or b('İ@ÙÉSpGĞœçNÍFÿÁ*zÁ YäT.'),c,444,25);a.bottom(b0);return end
if o.me or o.owe then a.text(16,c,o.me and b('İ@XÏ ')..a.dollars(o.me)or b('õi@XÏ ')..a.dollars(o.owe),448,18);c=c+26 end
if not aa.ready()then a.text(16,c,b('Ğ£MÌIVBLÕ@f').. 14-r()+o.did,448,18);a.bottom(b0);return end
for j,m in ipairs(aa.DO)do if j<6 or o.me then
local e=m[2]and not X()and b('æEAD')or j==4 and b(' ')..a.dollars(dM())..b('ë~')or m[3]and a.dollars(m[3]())or b('2 ')if m[2]and not X()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()aa.doit(j)end)end
a.bold(18,c+5,aa.name(j),444,18);a.text(18,c+27,e,444,16);c=c+55
end end
a.bottom(b0)end
end,
[23]=function(dg,cm,b,dj,n,a,dr,ds,p,u,G)
return function()local e,h=dg.s,a.person
local bQ=a.Family.surname(h.name,false)a.header(b('Ğ : ')..bQ,b('KXUC')..#e.heads+1)a.text(16,78,b('Ğ§ÃIHB')..e.hon,230,18);a.box(250,82,214,12);local M=p(ds(e.hon)*1.07);a.ink(e.hon>=0 and 357 or 357-M,82,u(1,M),12)
local c=106
if e.relic then a.text(16,c,b('Ğ˜ ÿí^~f')..n(dj[e.relic][1]),448,18);c=c+26 end
if e.will then c=a.wrap(n(dr[e.will.k])..(e.will.k=='rich'and a.dollars(e.will.n)or'')..b(',  ')..e.will.by..b(' '),c,444,23,2)+4 end
local C=e.heads
local t,s=a.pager(644,#C,4)for j=t,s do
local f=C[#C+1-j]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=f.n,cid=1,fem=f.f,age=G(70,f.d-f.b)})a.bold(122,c+10,f.n,340,20);a.text(122,c+38,f.b..'â€“'..f.d..' Â· '..n(cm[f.k]or cm.plain),340,18)
if f.w then a.wrapAt('Â«'..f.w..'Â»',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[24]=function(v,as,b,aG,g,n,a,l,x,G,r)
return function()local e,h=g.s,a.person
if not e.k or e.fin or e.n>=3 or r()-(e.did or-99)<28 then return false end
if(aG.prisonDays or 0)>0 or not l.S(a.hero)then a.err=b('ı ÑÜE[EIŞeó');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()e.did=r()if as.try(e.k=='med'and 5 or e.k=='doc'and 4 or 6,10)then e.q=G(100,e.q+8);e.next=G(e.next,r()+10+x(20));g.say=b('øMí[dGøBô-wÄM=.')else e.next=e.next-40;g.say=n(({{'õiÚJpIA&ÎEÉîJGĞ¢Úö=FÜB[ö.'},{'ÀX OVeFRrÕU ~oFAY EK~ó'},{'ÀDGøEÆdÒLIçCYÈW oLÌ^.'}})[x(3)])end
return true
end)end
end,
[25]=function(db,b,af,g,S,n,a,p,G,r)
return function()local e=g.s;if not e.k then a.screen='deals';return end
local f=af[e.k]a.header(b('Ğ¢'),n(f[1]))local c=a.wrap(n(f[2]),84,444,27)+14
a.text(16,c,b('÷+VRUf')..G(3,e.n)..b('  3'),448,19);c=c+30
a.text(16,c,b('À'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,p(260*(e.q or 0)/100),9);c=c+40
for j=1,G(3,e.n)do a.ink(18,c+8,7,7);c=a.wrapAt(n(S.defs['sq_'..e.k..j].t),38,c,420,24,1)+6 end
if e.fin then a.wrap(n(db[e.fin]),c+8,444,26)
else
if g.say then c=a.wrap(g.say,c+8,444,24,4)+8 end
local U=28-(r()-(e.did or-99))if e.n<3 then if U>0 then a.text(16,c+8,b('Ğ˜ÇVBçÙLÕ@f')..U,448,18)else a.btn(8,c+8,464,58,n(f[3])..b(' Â· 2 '),function()g.search()end)end
else a.wrap(b('úDJ=r+&hGú*zÁWi.'),c+8,444,25)end
end
a.bottom(function()g.say=nil;a.screen='self'end)end
end,
[26]=function(a)
return function(M)local h=a.person
if M.k=='rich'then return h.cash>=3000 or#a.Items.allProps()>0 and h.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif M.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif M.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(h.traits and h.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[27]=function(b,g,ak,bX,n,a,l,E,a0,x,p,aM)
return function(cY)local e,m,h=g.s,a0(),a.person;if not m then return''end
local f=e.q+x(17)-9
e.fin=f>=80 and 3 or f>=48 and 2 or 1
local ah=({4,18,40})[e.fin]for L,w in ipairs(l.Cities())do if not w.ghost and w.country==l.C(a.hero)then ak.addFame(L,cY==1 and p(ah/4)or L==l.S(a.hero)and ah or p(ah/2))end end
e.inc=({1,10,35})[e.fin]+p(aM(m)/8)*e.fin;e.left=({40,250,700})[e.fin]
h.mood=E((h.mood or 60)+({-8,15,35})[e.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[e.fin])end
if a.Clan and e.fin>=2 then a.Clan.s.m.opus=n(m.t)end
a.Past.add((e.fin==3 and b('ıSEAJÔf')or e.fin==2 and b('ıSEAsuUf')or b('ıSEAÄEHÏf'))..n(m.t)..'.',true)
return n(bX[m.id][e.fin])..(cY==1 and b(' ĞjBÿò@ErGİ ÿNCÃCEt.')or'')end
end,
[28]=function(v,as,b,aG,g,a,a0,x,p,G,r,dT,cg,aM,bk)
return function(av)local e,m,h=g.s,a0(),a.person
if not cg()or(aG.prisonDays or 0)>0 then return false end
if av==3 then
local k=g.fee();if as.need(h,k)or not a.Week.spend(60)then return false end
return v.tx(function()h.cash=h.cash-k;e.did=r();local f=e.q;g.say=(f>=70 and b('Ğ—QêéXJ*ÈIoòqKãZP~G')or f>=48 and b('Ğ—QêWîJfûĞ–×üGĞ˜rîJFCXMG')or b('Ğ—QêrJZr~GÀY^ôÃÙîJ àJ]G'))..b('İ pOZFwSGşÃEd ')..G(100,f+4)..'/100.';dT(4);return true end)
end
if h.energy<20 then a.err=b('øÙYÍ 20Í~HD.');return false end
if not a.Week.spend(av==1 and 180 or 120)then return false end
return v.tx(function()h.energy=h.energy-(av==1 and 12 or 14);local bO=aM(m)if av==1 then local cF=x(100)<=35+p(bO/2)+a.Odds.s(6)*2;bk(5+p(bO/34),cF and 2 or 0);g.say=cF and b('÷Î~PÁ çZÔIiGĞ¢ğCAspÊö.')or b('Ğœ+U]GĞ—QEL+SÇÉzÁ=.')
else local a8=x(100)<=62-p(bO/3);bk(10+p(bO/25),a8 and-2 or 0);g.say=a8 and b('Ğ‘DHGõ ~^éÃCÄ sZp.')or b('Ğ‘DEAKAÉ].')end
return true
end)
end
end,
[29]=function(z,b,af,g,bz,n,a,aM)
return function()a.header(b('ı '),b('~]FÙ×Á'))local c=a.wrap(b('ÀÈIVFÌæENF×AÅğGøÙtÌEÉ&C35  100GõÿIàèN=FÜBdRCN.'),76,444,22)+8
for j,m in ipairs(af)do
local k=aM(m)if k>=bz then a.btn(8,c,464,84,'',function()a.confirm(n(m.t)..'?',n(m.x),function()g.start(j)end,b('ø'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,n(m.t),444,19);a.wrapAt(n(m.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(z.craftName(m.c[1]))..b('  ')..a.lower(z.craftName(m.c[2]))..': '..k..' / '..bz,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[30]=function(v,b,g,bX,n,a,E,a0,p,u,r,aA)
return function()local e,m=g.s,a0();if not m then return aA()end
a.header(b('ı '),n(m.t))local c=a.wrap(n(m.x),80,444,25)+8
for j=1,5 do a.box(16,c+4,14,14);if e.fin or j<e.st then a.ink(19,c+7,8,8)end;if j==e.st and not e.fin then a.bold(40,c,n(m.s[j]),420,19)else a.text(40,c,n(m.s[j]),420,19)end;c=c+28 end
c=c+6
if e.fin then
c=a.wrap(n(bX[m.id][e.fin]),c,444,26)+10
if(e.left or 0)>0 then c=a.wrap(b('Àz]MPR+Sö ')..a.dollars(e.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b('øÇVCS'),function()g.s={inc=e.inc,left=e.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b('÷'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,p(176*E(e.pr,0,100)/100),10);a.text(404,c,u(0,e.pr)..'%',66,18);c=c+30
if g.say then c=a.wrap(g.say,c,444,23,4)+8 end
local U=7-(r()-(e.did or-99))
if e.turn then c=a.wrap(b('Ğ¨ suUGøBô-wM=.'),c,444,24)+8
elseif U>0 then a.text(16,c,b('÷+öÿhOôLÕ@f')..U,448,18);c=c+32
else
for j,f in ipairs({{{'Ğ YÇÿQS]'},{'3ôdF~HDI-12áé+U]FÙe'}},{{'Ğ YÇDH'},{'2ôdF~HDI-14áP×CjFÊN JO'}},{{'ÀîÇQË'}}})do
a.btn(8,c,464,50,'',function()g.work(j)end);a.bold(18,c+5,n(f[1]),444,18);a.text(18,c+27,f[2]and n(f[2])or a.dollars(g.fee())..b('áWTN*OqKçN'),444,16);c=c+56
end
end
a.btn(8,c,464,46,e.auto and b('ì&Q= TöR+Sö:@')or b('ì&Q= TöR+Sö:RN'),function()v.tx(function()e.auto=not e.auto or nil;return true end)end)
a.bottom(function()g.say=nil;a.screen='self'end)end
end,
[31]=function(b,af,g,n,a,ch)
return function()local e,I=g.s,g.stars();local k=0;for T,m in ipairs(af)do if I[m.id]then k=k+1 end end
a.header(b('Ğ˜'),b('Á ')..k..b('  ')..#af)
local c=74
if e.k then local m=af[e.k]c=a.wrap((e.st==2 and b('À: ')or e.st==1 and b('÷jÊ]f')or b('İPpf'))..n(m.t)..'. '..n(m.x),c,444,23)+6
else c=a.wrap(g.open()and b('úÙÆFÈIçÙ*LÄCA=ùGĞ—Á àö=RÎå.')or b('Ğ˜&CLòP*LÄCA=ùBVh&.'),c,444,23)+6 end
for j,m in ipairs(af)do
local aJ=g.open()if aJ then a.btn(8,c,464,52,'',function()a.confirm(n(m.t)..'?',n(m.x),function()g.take(j)end,b('Ğ‘'))end)else a.card(8,c,464,52)end
ch(30,c+26,13,I[m.id]);a.bold(54,c+5,n(m.t),400,18);a.text(54,c+28,n(m.x),408,15);c=c+56
end
a.bottom(a.go(g.open()and'deals'or'self'))end
end,
[32]=function(z,g,a,E,p,u,G)
return function()local h,k=a.person,0
local Y=a.Clan and a.Clan.s.m or{}
local function at(q)k=k+q end
at(G(20,p(z.age(h)/4)));at(G(15,p(math.log(u(1,Y.top or h.cash))*1.3)));at(G(12,p((Y.fame or 0)/8)));at(Y.opus and 10 or 0);at(Y.mayor and 8 or 0)at(G(9,#a.Family.kids*3));at(a.Family.p and a.Family.p.st>=2 and 5 or 0);at(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local W=a.Dream;for T,f in ipairs(W and W.past or{})do at((f[2]or 0)*2)end;if W and W.s and W.s.st then at(W.s.st*2)end
if g.s.st==2 then at(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then at(4)end
at(-G(15,p((Y.cell or 0)/26)))return E(k,1,100)end
end,
[33]=function(b,n,a)
return function()local aw={}if a.Dream and a.Dream.s and not a.Dream.s.st then aw[#aw+1]=b(' û')..a.Dream.title()..b('Â»')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then aw[#aw+1]=b('Â«')..n(a.Opus.LIST[a.Opus.s.k].t)..b('ü,  ')..a.Opus.s.st..b('  5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then aw[#aw+1]=b('~Æ[')end
if a.Pal and a.Pal.e and a.Pal.e.me then aw[#aw+1]=b('  ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then aw[#aw+1]=b('ãMè]CpEi^W')end
return aw
end
end,
[34]=function(dh,z,b,af,aG,g,ax,dk,n,a,l,p,u,ch,d6)
return function()local h=a.person;if not h then a.screen='start';return end
local cG=a.Clan and a.Clan.hall()or{};local bu=cG[#cG];local d=bu and bu.n==h.name and bu.k or'plain'local dX=(h.birthY or 1900)*7+a.year
a.bold(16,8,b('õĞ•Ğ§Ğ•Ğ øĞ˜Ğ™ Ğ›Ğ˜÷Ğ¢úş'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,l.shortPlace(a.hero)..' Â· '..a.year..b('á ùUf~Æs'),448,16,true)a.line(10,73,470,73)a.bold(16,84,n(dh[d][dX%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);z.portrait(20,c+5,h,1.38)
a.bold(180,c,h.name,286,22);a.text(180,c+30,z.birthYear(h)..'â€“'..a.year,286,19)a.wrapAt((aG.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b('ÀH~ÖzÛf')..ax.came()..b(' .'),180,c+130,284,22,1)
c=304
c=a.wrap(n(dk[d]),c,448,22,3)+4
local o=a.Pal and a.Pal.alive()and a.Pal.e
if o and o.cl>=40 then c=a.wrap(b('ûĞœr[^ZpIEAãZAeüFVjM@ÅF')..o.n..'.',c,448,22,3)+4 end
local F=a.Foe and a.Foe.e
if F and not F.st and F.h>=30 then c=a.wrap(b('û÷ßtéÉLIjM=?üŞVjMPOF')..F.n..'.',c,448,22,2)+4 end
local ah={}for j=2,#a.Past.life do local f=a.Past.life[j];if f[4]then ah[#ah+1]=f end end
for j=u(1,#ah-p((506-c)/46)),#ah do if c<520 then a.bold(16,c,tostring(ah[j][2]),54,17);c=a.wrapAt(ah[j][3],74,c,390,20,2)+3 end end
local aF=d6()if aF[1]and c<530 then c=a.wrap(b('úDJÔf')..table.concat(aF,', ')..'.',c+2,448,21,2)+4 end
local k=ax.score()a.line(10,584,470,584);a.bold(16,594,ax.verdict(k),350,22);a.bold(376,590,k..'/100',90,28)for j=0,4 do ch(34+j*40,644,15,k>=10+j*18)end
if g.s.k then a.text(230,634,n(af[g.s.k].t)..(g.s.st==2 and b(': ')or b(': ')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[35]=function(b,af,g,ax,n,a,l,x,p,G,r,bl)
return function(h,aR,dL)local e=g.s;local k=0;for T in pairs(e.crew)do k=k+1 end
local d={4,3,1,2};local o;for T,i in ipairs(d)do o=o or e.crew[i]end
a.Past.add(b('Ğ‘æCÜOUf')..n((bl()or af[1]).t)..'. '..a.dollars(aR)..'.',true)local I=a.Street and a.Street.get();if I then I.jobs=(I.jobs or 0)+3;I.rep=G(100,(I.rep or 0)+20);local a_=l.C(a.hero);if a_ then I.heat[a_]=G(100,(I.heat[a_]or 0)+35)end end
h.cash=h.cash+aR;ax.xp(60);g.s.n=(e.n or 0)+1;local du=e.al or 0;g.close(true)g.s.due=o and{k=dL or(du>=1 and x(2)==1 and'he_cop'or x(2)==1 and'he_back'or'he_loud'),d=r()+60+x(200),n=o.n,f=o.f,v=p(aR*0.12)}or nil
end
end,
[36]=function(v,b,g,ax,bB,n,a,E,x,p,X,u,r)
return function(i)local e=g.s;if not X()or e.crew[i]or(e.ask and e.ask[i]and r()-e.ask[i]<3)or not a.Week.spend(60)then if e.ask and e.ask[i]and not a.err then a.err=b('øV öhKíNG÷ãMCLÕ*Å@.')end;return false end
return v.tx(function()e.ask=e.ask or{};e.ask[i]=r()local k,F=a.Foe.somebody(nil,x(2)==1);local d9=6+x(16);local I=a.Street and a.Street.get().rep or 0
local aM=E(x(7)+p((e.cut or 40)/18)+(I>=40 and 1 or 0),1,10)if(e.cut or 40)/4+ax.s(5)<d9 then g.say=k..b('fûĞ—BËö@Xö  CôÃÙOYQüGĞ˜@ïIsäd.')
else e.low=u(e.low or 10,e.cut or 40);e.crew[i]={n=k,f=F and true or false,s=aM,q=x(#bB)};g.say=k..b('P@SG')..(aM>=8 and b('úÒğ OîÊö ÁK^G')or aM>=5 and b('ıSE[NG')or b('Ğ—QEUING'))..b('À: ')..n(bB[e.crew[i].q][1])..'.'end
return true
end)end
end,
[37]=function(v,b,g,ax,n,a,l,x,p,X,u,G,r)
return function()local e=g.s;if not X()then return false end
if r()-(e.sd or-9)<4 then a.err=b('øCSTCi T@UGÀ~çMCÒz.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()e.sd=r()if x(100)<=78+ax.s(6)*2-p((e.sc or 0)/5)then e.sc=G(100,(e.sc or 0)+9+ax.s(6)+x(6));g.say=n(({{'İ [NCLFÜBDe ÊNGõ 2:10q 3:40.'},{'İ ËZAYäËWP^qYNZAÆhê[.'},{'÷eBVò şÛFRÎEXMWoBAyO U.'}})[x(3)])
else e.sc=u(0,(e.sc or 0)-6);local I=a.Street and a.Street.get();local a_=l.C(a.hero);if I and a_ then I.heat[a_]=G(100,(I.heat[a_]or 0)+5)end;g.say=b('øBd yOZA&&GÀzÔIËÖZNqÔÿQ=rX^.')end
return true
end)end
end,
[38]=function(b,af,g,n,a)
return function()a.header(b('Ğ‘æ OY'),b('OP*ÈINFÉÿ'))local c=a.wrap(g.able()and b('İLMCÃëTGıJCöFO+íAØGÀÁÌf')..b('YÒÁ@EÔANÒö.')or b('Ğ“e ÿÁRCàG÷+öÿCSE×çÙLÕRÌæEN.'),80,444,24)+10
for j,m in ipairs(af)do
if g.able()then a.btn(8,c,464,118,'',function()if g.start(j)then g.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,n(m.t),440,22);a.wrapAt(n(m.x),20,c+38,440,22,2);a.text(20,c+90,b('ş  ')..a.dollars(m.loot)..b('áW[UC')..a.dollars(m.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[39]=function(b,g,bB,a7,n,a,l,dq,dy,p,bl)
return function()local e,m=g.s,bl();if not m then return dy()end
a.header(n(m.t),l.title(l.Cities()[e.cid]))local c=72
for i=1,4 do
local o=e.crew[i];a.card(8,c,464,62)if o then a.Face.who(12,c+3,0.49,{name=o.n,cid=e.cid,fem=o.f});a.bold(78,c+4,o.n,290,18);a.text(78,c+41,n(bB[o.q][1]),290,14);a.text(78,c+24,a.lower(n(a7[i]))..' Â· '..(o.s>=8 and b('')or o.s>=5 and b('')or b('')),290,15);a.btn(374,c+8,90,46,b('Ğ£'),function()g.fire(i)end)
else a.bold(20,c+7,n(a7[i]),270,19);a.text(20,c+32,b('Kí&Ü'),270,16);a.btn(300,c+8,164,46,b('Ğ˜ÇÂ· 1ô'),function()g.hire(i)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()g.cut(-5)end);a.text(76,c+12,b('ş^èCyÿt ')..(e.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()g.cut(5)end);c=c+50
for j=1,3 do
local M=e.plan[j];a.btn(8,c,464,44,'',function()g.way(j)end);a.text(18,c+12,j..'. '..n(m.a[j])..': '..(M and n(dq[M][1])or b('?')),290,19)if M and(e.sc or 0)>=j*25 then local k=g.chance(j,M);a.text(310,c+13,k>=70 and b('Á')or k>=50 and b('')or k>=34 and b('pVè]')or b(''),152,18,true)elseif M then a.text(310,c+13,b('[EO+Q'),152,16,true)end
c=c+46
end
a.text(16,c+2,b('Ğ '),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,p(290*(e.sc or 0)/100),9);c=c+25
if g.say then a.wrapAt(g.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b('Ğ +íÂ· 2ô'),function()g.scout()end)
a.btn(244,c,228,46,b('Ğ˜Á Â· ')..a.dollars(m.gear),function()a.confirm(b('Ğ­ ö?'),b('úO]@eAÉNG÷[UC')..a.dollars(m.gear)..'.',function()g.say=nil;g.go()end,b('Ğ˜Á'))end)
a.btn(8,642,464,40,'',function()a.confirm(b('Ğ dDÖ^è?'),b('Ğ›öAOò=FØWjMP*S&ùó'),function()g.close()end)end);a.text(8,652,b('úîQ= Y@S'),464,17,true)
a.bottom(function()g.say=nil;a.screen='deals'end)end
end,
[40]=function(bq,c8,b,g,a7,n,a,l,x,r)
return function(d,L)local e=g.s;local C={1,2,3,4,5,6}for j=6,2,-1 do local H=x(j);C[j],C[H]=C[H],C[j]end
e.at={C[1],C[2],C[3],C[4]};e.k,e.c,e.by,e.say=d,L or l.S(a.hero)or 1,r()+21,nil
local az={}for d5=1,200 do
e.who,e.cl,e.g={},{},x(5)
for j=1,5 do e.who[j]={a={x(2)-1,x(2)-1,x(2)-1,x(2)-1}}end
local R=e.who[e.g].a
local D={1,2,3,4};for j=4,2,-1 do local H=x(j);D[j],D[H]=D[H],D[j]end
for j=1,3 do e.cl[j]={D[j],R[D[j]]}end
local bI=x(2);e.cl[3+bI]={D[x(3)],0};e.cl[3+bI][2]=1-R[e.cl[3+bI][1]];e.cl[6-bI]={D[4],R[D[4]]}
local k,a2=0,0
for j=1,5 do if g.fits(j)then k=k+1 end;local cX=true;for H=1,3 do if e.who[j].a[D[H]]~=R[D[H]]then cX=false end end;if cX then a2=a2+1 end end
if k==1 and(a2==2 or d5>120 and a2<=2)then break end
end
for j=1,5 do
local k,F;for T=1,20 do k,F=a.Foe.somebody(nil,x(2)==1);if not az[k:match('%S+$')]then break end end
az[k:match('%S+$')]=1;local f=e.who[j];f.n,f.f,f.r,f.h=k,F and true or false,(d*3+j*2+x(2))%#a7+1,x(#c8)end
g.sel=nil;a.filter=1;a.log(b('Ğ—'),n(bq[d].t)..'.')end
end,
[41]=function(v,bq,b,g,ax,ak,S,n,a,l,x,X,G,r)
return function(j)local e,h=g.s,a.person;local f=e.k and e.who[j];if not f or not X()then return false end
return v.tx(function()local aO=bq[e.k];local c4=j==e.g;e.done[aO.id]=c4 and 2 or 1;e.last=r()
if c4 then
local k=20+l.Cities()[e.c].class*15+x(40);h.cash=h.cash+k;ak.addFame(e.c,12);ax.xp(30);h.mood=G(100,(h.mood or 60)+15);e.won=(e.won or 0)+1
e.fin=S.say(aO.e,f)..b(' õi sQZA')..a.dollars(k)..'.';a.Past.add(b('ìíOäf')..n(aO.t)..'.')
else
local R=e.who[e.g];ak.addFame(e.c,-8);h.stress=G(100,(h.stress or 0)+10)e.fin=S.say({'{n}*ØNqKîÊN J:PöRIJ{|}ëFÌI^WJG'},f)..b('Ğ§LÕR+SöWJ=RDÿPoV&f')..R.n..'. '..b('õdÒLIOÊöFYjhdFAãïö.')
end
e.ft,e.k=aO.t,nil;return true
end)end
end,
[42]=function(bq,b,g,a7,n,a,l,u,r)
return function()local e=g.s
if not e.k then
if not e.fin then a.screen='deals';return end
a.header(b('Ğ—'),n(e.ft));a.wrap(e.fin,96,444,30);a.bottom(function()e.fin=nil;a.screen='deals'end);return
end
local aO=bq[e.k]a.header(n(aO.t),l.title(l.Cities()[e.c])..b('á@hàJÔI')..u(0,e.by-r()))
a.wrap(n(aO.x),72,448,22,4);a.tabs({b('Ğ›ö'),b('÷')})local c=210
if a.filter==1 then
for j,f in ipairs(e.who)do
local cP=f.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=f.n,cid=e.c,fem=f.f})a.bold(88,c+4,f.n,270,18);a.text(88,c+26,n(a7[f.r]),270,15)
local w={};for H=1,cP*2 do w[#w+1]=g.trait(f,H)end
a.wrapAt(w[1]and table.concat(w,', ')or b('Kí&ÎEÉÃ]'),88,c+44,274,18,2)if cP<2 then a.btn(370,c+3,98,38,b('÷'),function()g.talk(j)end)end
a.btn(370,c+42,98,38,f.no and b('õ')or b('ú'),function()f.no=not f.no or nil end)
if f.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(f.n..'?',b('øÇPéçÙ~o OGúÁÌFAi ÑwsKÈ.'),function()g.accuse(j)end,b('ø'))end,f.n)end
c=c+86
end
if e.say then a.wrapAt(e.say,14,c+2,452,20,2)else a.wrapAt(b('Ğ Vj 30éoòFOTò E*zNGøMCÆSVTFy yoM.'),14,c+2,452,20,2)end
else
for j=1,5 do
local L=e.cl[j];if L[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()g.look(j)end)end
a.bold(20,c+7,n(aO.p[j]),330,19);a.wrapAt(L[3]and g.clue(j)or b('ÔYNIÂ· 45éoò'),20,c+32,440,20,2);if j>3 then a.text(330,c+8,b(''),130,16)end;c=c+80
end
a.wrap(b('÷+RCÅGĞ˜@WNSh~o N=FYÒæEYj?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[43]=function(b,af,g,di,n,a)
return function()local d=g.no();local o=af[d];local f=af[d+1]
a.header(n(o.t),a.year..b(' '))local c=a.wrap(n(di[o.id][1]),84,444,26)+16
a.bold(16,c,b('ÀOZBÑÜEtU'),448,20);c=c+34
for T,i in ipairs(o.r)do a.ink(18,c+8,7,7);c=a.wrapAt(n(i),38,c,424,25,2)+8 end
local C=g.s.lend;if C then c=a.wrap(b('õçUEôf')..a.dollars(C.v)..b('GõÃhKíN.'),c+10,444,25)+6 end
c=c+12;for j=1,#af do local q=20+(j-1)*49;a.box(q,c,40,22);if j==d then a.ink(q+3,c+3,34,16)end;a.text(q-4,c+26,tostring(af[j].y),50,14)end
if f then a.wrap(b('Ğ“VjÈFjEÁ*LtUM=GĞ¢ŞVjÈPÎå.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[44]=function(v,J,as,b,B,a,al,u,a4)
return function(d,e)local t=J.kidAge(d)if t<7 or t>17 then a4(d,t<7 and b(' XÍLòWWtAN.')or b('æÏC~*HÛ.'));return false end
if d.away then a4(d,b('ÁÚCYS].'));return false end
local cT=e==2 and al(B.PRICE.priv)or e==3 and al(B.PRICE.board)or 0
if cT>0 and as.need(a.person,cT*4)then return false end
v.tx(function()d.sch=e>1 and e or nil;d.edu=u(d.edu or 1,2)end)a4(d,e==3 and b('Jôt~èFRÁ Á]qÊUGı^*EO&T.')or e==2 and b('Ñ„jBŞL^FLWŞtGĞ—B=@Q.')or b('y[ XFQEEÁÍÎ^*ÈIoò.'))
return true
end
end,
[45]=function(v,as,b,B,a,al,G,a4)
return function(d,av)B.fit(d)if not B.canUni(d)then a4(d,b('drDÇOÙZAK].'));return false end
local k=al(av==1 and B.PRICE.uni or av==2 and B.PRICE.dear or B.PRICE.gift)if av<3 and d.st[4]<(av==1 and 5 or 6)then a4(d,av==1 and b('ÉãÁßuË:RUÚ Y 5GÀ^Üò NMjqeh&ïMN.')or b('oAWÚ^ Y 6GĞ˜ARVßj^@Ú&ïMN.'));return false end
if as.need(a.person,k)then return false end
v.tx(function()a.person.cash=a.person.cash-k;d.uni={k=av==1 and 1 or 2,y=a.year+5};d.away,d.sch,d.tut=true,nil,nil;d.bond=G(100,d.bond+6);a.log(b('÷'),d.n..(av==1 and b('fKDUCÚ&ïMN.')or b('fÁB+ANh&DH.')))end)
a4(d,av==3 and b('oAÕ ÑiUGøVhjRVòPhÑ„iZF .')or b('ÈINÚÁFApB*HhEÊUó'))
return true
end
end,
[46]=function(J,b,B,dl,a,x,u,G,r,K)
return function(d,j)B.fit(d);local t=J.kidAge(d)
if d.uni and a.year>=d.uni.y then d.edu,d.dear=4,d.uni.k==2 or nil;d.uni=nil;d.r=u(d.r or 1,d.dear and 2 or 1);a.log(b('÷'),d.n..b(':@^rU.'))end
if t>=6 and t<=18 and not(d.away and not d.sch)then
local m=function(k,H)if x(100)<=k then B.lift(d,H)end end
if d.sch==2 then m(48,4);m(40,5)elseif d.sch==3 then m(45,4);m(45,2);d.bond=u(0,d.bond-4)elseif(d.edu or 1)>=2 then m(22,4)end
if d.tut then if d.craft and x(2)==1 then d.lv=G(60,(d.lv or 5)+6)else m(60,4)end end
if d.bond>=70 then m(18,x(6))end
end
if t>=18 and d.away and not d.uni then
d.r=d.r or 1
local bm=G(4,(d.edu or 1)+1)if d.r<bm and x(100)<=5+d.st[4]+d.st[2]+(d.dear and 8 or 0)+(d.ch=='work'and 5 or 0)then d.r=d.r+1;a.log(b('÷'),d.n..': '..B.job(d)..'.')elseif d.r>1 and x(100)<=5 then d.r=d.r-1 end
d.cash=G(2000000,K((d.cash or 0)*1.03+dl[d.r]*(d.dear and 1.5 or 1)))
if not d.sp and t>=20 and t<=50 and x(100)<=16 then local k,F=a.Foe.somebody(nil,not d.f);d.sp={n=k,f=F,by=a.year-t+x(7)-4};B.s.due={'kn_wed',j,k}end
if d.sp and#(d.gk or{})<4 and t>=21 and(d.f and t or a.year-d.sp.by)<=43 and x(100)<=22 then
local F=x(2)==1;local k=J.freeName(F,x(8));d.gk=d.gk or{};d.gk[#d.gk+1]={n=k,f=F,b=r(),by=a.year,m=a.current(),d=G(28,a.day)};B.s.due={'kn_grand',j,k}
end
end
end
end,
[47]=function(v,J,aY,ag,b,B,S,a,l,E,x,b4,p,u,G,r)
return function(j)local V=a.person
local d,f=J.kids[j],J.p
if not V or V.alive or not(d or j=='sp'and f or j=='far')then return false end
return v.tx(function()local cl,h=0,nil
local aI=V.homeCid and V.homeCid>0 and V.homeCid or V.home
if d then
B.fit(d)local bP=u(0,16*365+4-(r()-d.b));cl=p(bP/365)
if bP>0 then
local ee=a.year
local m,Y,c=a.future(bP)a.day=m;a.date(Y);a.year=c;a.elapsed=r()+bP
for bo=ee+1,c do v.emit('year_end',bo)end
end
end
local ab=j=='far'and b4(V)local an=d and J.kidAge(d)or ab and ab.age or a.year-f.by
local bQ=J.surname
local I,cD={},d and d.f or ab and ab.f or not d and not ab and f.f
local bE=d and d.st or ab and ab.st or B.mate(f)for H=1,6 do I[H]=E(bE[H],2,9)end
local cv,bn={},d and(d.away and u(0,an-18)or 0)or u(0,an-20)local L=d and(d.craft or bn>0 and({4,2,5,11,9,14})[B.best(d)])or ab and ab.craft or j=='sp'and(f.craft or 8)
if L then cv[L]=E((d and d.lv or 14)+bn*3,5,80)end
local dY=d and 0.8 or ab and 0.5 or 0.9
local ct=u(6,p(V.cash*dY))+(d and d.cash or 0)h={name=(d and d.n or ab and ab.n or f.n:match('^%S+'))..' '..bQ(V.name,cD),sex=cD and 2 or 1,age=an,m=d and d.m or 7,day=d and d.d or 1,birthY=d and d.by or a.year-an,
stats=I,home=aI,startCid=l.S(a.hero)or V.home,familyTier=V.cash>=400 and 3 or V.cash>=80 and 2 or 1,edu=d and((d.uni and 3)or d.edu or 1)or I[4]>=7 and 3 or 2,cash=ct,chronic=0,housing='none',homeCid=0,health=E(96-u(0,an-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=u(1,V.bagType or 1),tent=V.tent,skills={work=10+G(40,bn*3),nav=10,drive=0,count=I[4]*4},crafts=cv,travel=0,alive=true,weeksExp=bn*40,hasRec=not d or d.bond>=60 or bn>3,rentDebt=0,traits={},noKin=true,look=d and a.Face.kid(d)or nil,
}local dI,dD,dw,cy=aY.ownedHome,aY.flats,aY.bag,a.Under and a.Under.deadNpcs
for T,k in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local Y=v.mods[k]if Y then
if Y.reset then Y.reset()elseif Y.unpack then Y.unpack(nil)end
if Y.setExtra then Y.setExtra({})end
a.Scene.shut();v.coldDrop()end
end
aY.ownedHome,aY.flats,aY.bag=dI,dD,dw
if cy then a.Under.deadNpcs=cy end
local dK=j=='sp'and 0.8 or 0.5
for T,D in ipairs(ag.contacts)do D.trust=u(12,p((D.trust or 14)*dK))end
local e={next=r()+60}local cI,aC,cN,b8={},{},nil,J.kids
if j=='sp'then
aC=b8;for T,D in ipairs(aC)do B.fit(D);a.Face.kid(D)end
e.nan=B.s.nan;e.hello={'kn_widow'}elseif d then
if f and a.year-f.by<80 then cI[1]={n=f.n,f=f.f,by=f.by};h.noKin=false;aI=f.cid;h.home=aI end
local aB
for H,D in ipairs(b8)do
if H~=j then
local aS=D.n..' '..bQ(V.name,D.f)local dx=ag.addContact(aS,D.f and b('')or b(''),aI,0);dx.trust=E(40+p(D.bond/3),40,80)if J.kidAge(D)>=16 and not aB then aB={n=aS,f=D.f}end
end
end
if aB and ct>=100 then aB.d=#b8;e.share=aB end
if d.sp and a.year-d.sp.by<85 then cN={n=d.sp.n,f=d.sp.f,by=d.sp.by,cid=aI,love=70,st=3,seen=r(),craft=x(20)}end
for T,D in ipairs(d.gk or{})do aC[#aC+1]={n=D.n,f=D.f,b=D.b,by=D.by,m=D.m,d=D.d,bond=60,edu=p((r()-D.b)/365)>=7 and 2 or 1,done=p((r()-D.b)/365)}end
else e.hello={'kn_far',V.name}end
local dF=J.gen+(j=='sp'and 0 or 1)J.p,J.kids,J.kin,J.due,J.want,J.gap,J.gen=cN,aC,cI,nil,false,r()+30,dF
B.s=e
S.q={}a.person=h
if l.Cities()[aI]and not l.Cities()[aI].ghost then a.hero=l.cityHex(aI)end
h.start=a.hero;h.startCid=l.S(a.hero)or aI
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
l.updateRoutes()aY.syncHousing()local eb=j=='sp'and b('÷: ')or ab and b('ı : ')or b('Ğ ~MSf')
if a.Past then
a.Past.before={{h.birthY,eb..V.name..(d and b('GıNDEãE Ñ^ C^ó')or'.')},{a.year,b('ød+D×f')..a.dollars(h.cash)..b('FZÁqSBt.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('ıJCÕôSVíEUA')..V.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(h.startCid,6+(d and d.dear and 6 or 0))end
a.log(b('øVŞØÊ'),h.name..b(', ')..an..b(' GĞ–IãXN=.')..(cl>0 and b(' ÀHENf')..cl..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(V.name)end
if a.Clan then a.Clan.heir(V)end
for T,k in ipairs({'Goal','Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[k]and a[k].heir then a[k].heir(V)end end
if d then a.Temper.give(d.ch)end
if bn>0 and h.startCid then a.Jobs.begin(h,h.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',h.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[48]=function(v,J,z,as,b,B,a,E,x,p,bt,u,G,r,d0)
return function()local h,d=a.person,J.kids[J.sel]if not d then a.screen='family';return end
B.fit(d)local t=J.kidAge(d)a.header(d.n..', '..t,(d.f and b('HZdI')or b(' '))..string.format('%02d.%02d.%d',d.d or 1,d.m or 1,d.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(d),t,d.bond>=60 and 1 or d.bond<25 and 2 or nil)a.text(136,72,b('Ğ‘ÛàI')..d.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,p(326*E(d.bond,0,100)/100),8)local e=d.away and t>=18 and not d.uni and B.job(d)..'. 'or''
e=e..(t<7 and b('ÀêBÁÚUfçTFÃ&ùFV.')or b('Ğ£Á: ')..B.learning(d)..'.')..(d.craft and e==''and' '..b('Ğ¢Nß@Sf')..z.craftName(d.craft)..'.'or'')
..(d.sp and' '..b('÷: ')..d.sp.n..(d.gk and b(',  ')..#d.gk or'')..'.'or'')a.wrapAt(e,136,116,330,21,4)a.text(16,204,b('Ğ¥: ')..B.trait(d),448,17)local c=d0(d,230)if d.away then
a.btn(8,c,464,56,b('øpÇpEÂ· 30éo'),function()
if(d.day or-9)>r()-7 then a.err=b('ÀpEC*ò.');return end
if not a.Week.spend(30)then return end
v.tx(function()d.day=r();d.bond=E(d.bond+4,0,100)end)a.err=b('Ğ‘ +4.')end);c=c+64
if t>=18 then
a.btn(8,c,464,56,b('ÀÔÇUÎá ')..a.dollars(as.part(0.1,10,50000)),function()B.give(d)end);c=c+64
a.text(16,c,b('÷×WLUh')..a.money(d.cash or 0),448,18);c=c+30
end
elseif d.sch~=3 then
local function c3(cc,bc,a1)return function()if not bt()then a.err=b('ıNA^FBÄP@eó');return end
if d.day==r()then a.err=b('øBÎ~ QM:WÇKO.');return end
if h.energy<bc+5 then a.err=b('øCQNÍ~HD.');return end
if not a.Week.spend(cc)then return end
v.tx(function()d.day=r();h.energy=h.energy-bc;a1()end)end
end
a.btn(8,c,464,56,t<10 and b('Ğ˜ Â· 1 ')or b('ÀÜÈIAKVjÖÂ· 1ô'),c3(60,4,function()
d.bond=E(d.bond+4,0,100);h.stress=u(0,(h.stress or 0)-8);h.mood=E((h.mood or 60)+6,0,100)local H=x(6);local ao=x(14)==1 and B.lift(d,H)a.err=b('Ğ‘ +4,  -8.')..(ao and' '..z.statNames()[H]..' +1.'or'')end));c=c+64
if t>=8 then
a.btn(8,c,464,56,b('Ğ£Ö×t tÌá 2ô'),c3(120,10,function()local bm,ca=8,0
for L,_ in pairs(h.crafts or{})do if _>ca then bm,ca=L,_ end end
if d.craft~=bm then d.craft,d.lv=bm,0 end
d.lv=G(u(5,p(ca*0.7)),(d.lv or 0)+1);d.bond=E(d.bond+2,0,100)
a.err=z.craftName(bm)..': '..d.lv..'/100'end));c=c+64
end
end
if not d.away or B.canUni(d)then a.btn(8,c,464,56,b('õÔM&CAÁB â€º'),a.go('upbring'));c=c+64 end
a.wrap(b('Ğ•AÊBIsuM=FçÙãXÖBÑÜESVT.'),c+4,444,22,2)
a.bottom(a.go('family'))end
end,
[49]=function(J,b,B,a,al,aA)
return function()local d=J.kids[J.sel];if not d then a.screen='family';return end
B.fit(d);local aa,t,by=B.PRICE,J.kidAge(d),b('  .')a.header(b('õÔM&f')..d.n,b('ÆNh~M ')..a.dollars(J.weekCost())..by)local c=76
a.bold(16,c,b('ø@PéJ'),448,18)
aA(8,c+26,464,B.s.nan,B.s.nan and B.s.nan.n..b('á YDM')or b('ø ö'),a.dollars(al(aa.nan))..by..b('áÍÛàIÉåNFÅ OYN'),B.hire)c=c+106
a.bold(16,c,b('Ğ¨XB 7@E17 N'),448,18)
aA(8,c+26,150,not d.sch and(d.edu or 1)>=2,b('ú'),b(''),function()B.school(d,1)end)aA(165,c+26,150,d.sch==2,b('Ğ§'),a.dollars(al(aa.priv))..by,function()B.school(d,2)end)aA(322,c+26,150,d.sch==3,b('À'),a.dollars(al(aa.board))..by,function()B.school(d,3)end)
c=a.wrap(b('Ğ§D[fqy&GÀèufqDàFÙÕPdÍÛàIN.'),c+98,444,21,2)+12
a.bold(16,c,b('Ğ NMjW 6@E18 N'),448,18)
aA(8,c+26,464,d.tut,d.tut and b('úîÇNMj')or b('øèÈINMO'),a.dollars(al(aa.tut))..by..b('áÚ ZAtÌ'),function()B.tutor(d)end)c=c+106
a.bold(16,c,b('Ğ£&ïMNW 17 NFÈIN'),448,18)
if B.canUni(d)then
aA(8,c+26,150,false,b('ú'),a.dollars(al(aa.uni)),function()B.study(d,1)end)aA(165,c+26,150,false,b('ı'),a.dollars(al(aa.dear)),function()B.study(d,2)end)aA(322,c+26,150,false,b('Ğ‘ Ñ'),a.dollars(al(aa.gift)),function()B.study(d,3)end)
a.wrap(b('úÏf Y 5Gıef Y 6FQETLBDGĞ‘Õ ÑiUfjPråH.'),c+98,444,21,2)else a.wrap(d.uni and b('Ğ£CM=FE')..d.uni.y..'.'or(d.edu or 1)>=4 and b('ı^ëDUFt]Ez×.')or t<17 and b('Ğ•ÿÁ O]G÷dPCXBA.')or b('øÆYÍ XBA×OD@E27 N.'),c+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[50]=function(J,z,b,B,a,b4)
return function()local h=a.person
if not h or h.alive then a.screen='place';return end
a.header(b('şwãXM'))local c=a.wrap(b('ı^FSFÿAAæôDIUÎ àÓ=WtGıXAAX]DIòGĞ—BÁíE16 N*HòŞ~.'),88,444,23)+10
local C,az=J.next(),z.statNames()local t,s=a.pager(640,#C,4)for k=t,s do
local j=C[k];local d,f=J.kids[j],J.p
local ab=j=='far'and b4(h)local I=d and B.fit(d).st or ab and ab.st or B.mate(f)local an=d and J.kidAge(d)or ab and ab.age or a.year-f.by
a.card(8,c,464,108,function()J.continueAs(j)end)a.bold(20,c+7,(d and d.n or ab and ab.n or f.n)..', '..an,290,21)
a.text(314,c+10,d and(d.f and b('')or b(''))or ab and b(' ')or f.f and b('')or b(''),130,17)a.text(20,c+35,d and((an>=18 and d.away and not d.uni)and B.job(d)or B.learning(d)..(d.craft and' Â· '..z.craftName(d.craft)or''))or ab and b('z+Në×JW ~&ôt~è^')or b('^FNAAiÈ'),410,17)
local D={1,2,3,4,5,6};table.sort(D,function(q,bp)if I[q]==I[bp]then return q<bp end return I[q]>I[bp]end)a.text(20,c+58,az[D[1]]..' '..I[D[1]]..' Â· '..az[D[2]]..' '..I[D[2]]..' Â· '..b('ØCÎE')..a.lower(az[D[6]])..' '..I[D[6]],420,16)
a.text(20,c+81,d and B.trait(d)..((d.cash or 0)>0 and b('áW×@UÎ ')..a.money(d.cash)or'')or ab and b('KMrVo@UÎ')or b('NAàÓ=WPi'),420,16)a.bold(446,c+36,'â€º',22,28)
c=c+116
end
a.btn(8,706,464,58,b('ø'),a.go('bio_end'))end
end,
[51]=function(J,z,b,B,a,bD,p,u,G)
return function(c)local h,f=a.person,J.p
local bF=a.Clan and a.Clan.s.heads or{}local bJ=118
local ao={}for j=u(1,#bF-2),#bF do local N=bF[j];ao[#ao+1]={N.n,N.b..'-'..N.d}end
if not ao[1]then for T,D in ipairs(J.kin)do ao[#ao+1]={D.n,a.years(a.year-D.by)}end end
if ao[1]then
local k=#ao;local M=p(464/k)
a.text(14,c,bF[1]and b('Ğ ~árXUC')..J.gen or b('Ğ '),448,16);c=c+22
for j,N in ipairs(ao)do
local q=8+(j-1)*M
bD(q,c,M-18,46,N[1],N[2])if j<k then a.line(q+M-18,c+23,q+M,c+23)end
end
bJ=8+(k-1)*M+p((M-18)/2)
a.line(bJ,c+46,bJ,c+58);c=c+58
end
a.line(bJ,c,118,c);a.line(118,c,118,c+4);c=c+4
bD(8,c,220,48,h.name,a.years(z.age(h))..b(' Â· '),function()a.screen='family'end)if f then
bD(252,c,220,48,f.n,a.years(a.year-f.by)..' Â· '..(f.f and b('')or b('')),function()a.screen='family'end)
a.line(228,c+21,252,c+21);a.line(228,c+27,252,c+27)else a.text(256,c+14,b(' '),210,17)end
c=c+48
local aC=J.kids
if#aC==0 then
return a.wrap(f and b('ıNhKíNGõ û÷tü ÃI]íûĞ¥Y ÁTüGĞ˜AzöFÌAeÍæ.')
or b('ıEODÁ YWÊ:WÒtFwiÍÛêFçÙÑŠQ=qKUM=.'),c+14,444,21)end
local k=G(5,#aC);local M=p(464/k)local bE=f and 240 or 118
a.line(bE,c,bE,c+12);a.line(8+p(M/2)-4,c+12,8+(k-1)*M+p(M/2)-4,c+12)
c=c+12
for j=1,k do
local d,q=aC[j],8+(j-1)*M
local bb=q+p(M/2)-4
a.line(bb,c,bb,c+8)local an=J.kidAge(d)bD(q,c+8,M-8,66,d.n,a.years(an)..(d.sp and' Â· '..d.sp.n or''),function()J.sel=j;a.screen='kid'end)a.text(q+5,c+50,an>=18 and B.job(d)or B.learning(d),M-10,14)
local R=d.gk or{}if R[1]then
a.line(bb,c+74,bb,c+84)for H=1,G(3,#R)do
local D=R[H]a.text(q+4,c+84+(H-1)*21,D.n..', '..u(0,a.year-D.by),M-8,15)end
if#R>3 then a.text(q+4,c+147,b(' ÿÁ ')..(#R-3),M-8,15)end
end
end
if#aC>5 then a.text(14,c+170,b('Ğ•ÿÁ : ')..(#aC-5)..b(',   û÷ü.'),448,16)end
return c+190
end
end,
[52]=function(v,aj,br,as,bV,S,a,l,x,u,r)
return function(j)local f,h=bV[j],a.person;local k=aj.at(f[6])if as.need(h,k)then return false end
if a.Week.minutesLeft()<f[7]then return a.Week.spend(f[7])end
if f[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<r()and j==10 then a.Jobs.current.leaveUntil=r()+15 end
local aT=v.tx(function()local e,aW=f[8](h,k);if not e then a.err=aW;return false end
h.cash=u(0,h.cash-k);br.msg=e;return true
end)if aT==false then return false end
if f[7]>0 then a.Week.spend(f[7])end
if j~=1 and not S.q[1]and x(100)<=22 then local C={'lx_soup','lx_glove','lx_twin','lx_tip'};S.push(C[x(#C)],{c=l.S(a.hero),v=k,m=a.dollars(k)})end
return true
end
end,
[53]=function(aj,c9,b,cn,n,a,l,K)
return function()local h,w=a.person,l.city(a.hero);local M=a.Week
a.header(b('÷'),w and l.title(w)..b(' Â·  ')..(aj.here()<0.95 and b(' ')or aj.here()>1.15 and b('eCy]')or b('Ey]hùU'))or'')
local cu=w and w.class or 1;local d=cu==1 and 1 or cu<=3 and 2 or 3
for j,k in ipairs(M.PLANS)do
local c=72+(j-1)*92
a.card(8,c,464,86,function()M.foodPlan=k;a.dirty=true end)if M.foodPlan==k then a.ink(8,c,8,86)end
a.bold(24,c+6,n(cn[k][1]),240,20);a.text(270,c+9,a.dollars(K(M.foodCost(k)*7))..b('PR+Sö'),190,17,true)
a.wrapAt(M.foodPlan==k and n(c9[k][d])or n(cn[k][2]),24,c+33,436,21,2)end
a.wrap(b('Ğ•AEKAÉQNFDXWi DèNWHó'),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[54]=function(aj,br,b,bV,n,a,l,p,u)
return function()local h,w=a.person,l.city(a.hero)if not w or w.ghost then a.screen='place';return end
a.header(b('Ğ£VæD'),l.title(w)..' Â· '..a.dollars(h.cash))local c=a.wrap(br.msg or b('ıUAöRCæEQGĞ§tÍæCeFtÍæCyØV.'),74,444,22,4)+8
c=u(c,130)local C=br.open();local t,s=a.pager(644,#C,p((632-c)/68))for d=t,s do
local j=C[d];local f=bV[j]a.card(8,c,464,62,function()br.go(j)end)a.bold(18,c+6,n(f[1]),320,20);a.bold(350,c+6,a.dollars(aj.at(f[6])),110,20)a.text(18,c+34,n(f[2]),440,16);c=c+68
end
a.bottom(a.go('go_walk'))end
end,
[55]=function(c6,z,bz,bA,a,E,p,bg,u,G,r)
return function(H)H=H or bg();if not H then return 99 end
local h,cj=a.person,E(H.tier or 1,1,4)local dJ=u(0,p((r()-(c6.s.stu or r()))/365)-2)local V=cj==1 and 0 or G(30,dJ*(cj+2))local k=z.craftLevel(h,H.craftId or 3)+(z.brainy(H.craftId)and bA.s(4)or bA.s(2))-V
k=k-((h.stress or 0)>=75 and 10 or 0)-(h.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(bA.has and bA.has('work')and 5 or 0)return k-bz[cj],V
end
end,
[56]=function(E,x,p,u,K)
return function(f)f.t=f.t+182
if x(1000)<=E(K(28-(f.q-50)*0.7),8,60)then return'bust'end
local i=x(100)+(f.q-50)*0.12
local ah=f.v>1000000 and 0.25 or f.v>100000 and 0.5 or 1
if i<=38 then f.v=u(1,p(f.v*0.93));return'low',0 end
local m=K(f.v*(i<=85 and 0.04 or 0.06)*ah)f.dv=f.dv+m
if i<=85 then f.v=K(f.v*(1+0.03*ah));return'ok',m end
if i<=97 then f.v=K(f.v*(1+0.2*ah));return'good',m end
f.v=K(f.v*(1+0.8*ah));return'big',m
end
end,
[57]=function(v,as,b,am,a,G,r)
return function(j)local f,h=am.s.l[j],a.person;if not f then return{'Ğ­@XAPdÚCN.'}end
if(f.hd or-99)>r()-28 then a.err=b('İR+ÙKÜJGıC M=Wi.');return false end
if h.energy<25 then a.err=b('øCQNÍ~HD.');return false end
if not a.Week.spend(180)then return false end
v.tx(function()h.energy=h.energy-16;f.hd=r();local ao=as.try(4,25)and 3 or 1;f.q=G(80,f.q+ao);a.err=ao==4 and b('İRAËPWÁCA×IWGıSEKEó')or b('İrÜñAdGúoôdrÜñi.')end)
return true
end
end,
[58]=function(b,am,a,p,u,r)
return function()a.header(b('ıXAô@S'),b('ÎEDÈ ')..a.money(am.worth()))local c=78
if#am.s.l==0 then a.wrap(b('ÀêBA~]GıÅq[^C@VLt Y 36WiAzòW FÌAPd ÃIYIt]EUÎGĞ§t CÄ  [NFtôÃCGĞ‘ÜQ [^*HÿCDNÖ@e^ ÃOó'),c+8,444,26)end
for j,f in ipairs(am.s.l)do
a.card(8,c,464,134)a.bold(18,c+6,am.title(f)..' Â· '..f.pct..'%',440,20)a.text(18,c+33,(f.n==am.title(f)and''or f.n..' Â· ')..b(' ')..a.money(f.p)..b(' Â·  ')..a.money(f.v),440,17)a.text(18,c+56,b('zAKUE')..a.money(f.dv)..b('á YÁôLÕ ')..u(0,f.t-r())..b(' .'),440,17)
a.btn(16,c+82,220,44,b('À Â· 3 '),function()am.help(j)end)a.btn(244,c+82,220,44,b('ÀHÇÂ· ')..a.money(p(f.v*0.85)),function()a.confirm(b('ÀHÇXö?'),b('÷HÙKËöWEğGİ~]C+çUC]Bz~MWi.'),function()am.sell(j)end,b('À'))end)
c=c+142
end
a.bottom(a.go('deals'))end
end,
[59]=function(c7,P,z,b,n,a,E,p,u)
return function()local h=a.person
a.header(b('Ğ¦ '),b('ÄOÙ')..#P.s.l..b('  3'))
local c=76
for T,ad in ipairs(P.s.l)do
local R=P.LIST[c7[ad]]local _,e=R.f(h)local m=P.s.d[ad]a.card(8,c,464,84)a.bold(18,c+6,n(R.t),300,20)a.text(318,c+9,m and b('  ')..m or e or(p(E(_,0,1)*100)..'%'),146,16)a.text(18,c+33,P.text(R),440,16)
a.box(18,c+60,300,12);a.ink(20,c+62,p(296*E(m and 1 or _,0,1)),8)a.text(326,c+57,'+1 '..a.lower(z.statNames()[R.st]),140,15)c=c+92
end
if#P.s.l>=3 then
a.wrap(b('Ğ¦  ö. Ğ— ö ö ,   ,  : +1  ,     .'),c+8,444,21)else
c=a.wrap(b('İLMCÿÁ ')..(3-#P.s.l)..b('G÷UÖSG÷OBFôt HM=Rd+&.'),c+2,444,20)+4
local aJ={}for j,R in ipairs(P.LIST)do local a6;for T,ad in ipairs(P.s.l)do a6=a6 or ad==R.id end;if not a6 then aJ[#aJ+1]=j end end
local dR=u(1,p((626-c)/64))local t,s=a.pager(630,#aJ,dR)for k=t,s do
local j=aJ[k];local R=P.LIST[j]a.card(8,c,464,58,function()a.confirm(n(R.t)..'?',P.text(R)..b(' Ğ¦SISÍNWUM.'),function()P.take(j)end,b('õ'))end)
a.bold(18,c+5,n(R.t),220,19)a.text(244,c+8,'+1 '..a.lower(z.statNames()[R.st]),196,15)a.text(18,c+31,P.text(R),420,15)a.bold(446,c+14,'â€º',22,28)c=c+64
end
end
a.bottom(a.go('deals'))end
end,
[60]=function(b,Q,a)
return function()local ay=Q.loadIndex()a.header(b('÷'))local bZ=a.playing()for ar=0,5 do
local c=70+ar*100
local e=ay.slots[ar]a.card(8,c,464,94)a.bold(18,c+8,ar==0 and b('Ğ')or(b('Ğ¯ ')..ar),130,18)if e then
a.bold(150,c+8,e.heroName..' Â· '..a.dollars(e.money),310,18)a.text(18,c+32,e.dateStr..' Â· '..e.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if e then
a.btn(14,c+54,148,36,b('ú'),function()if ar~=0 and ay.slots[0]then
a.confirm(b('ú  ')..ar..'?',b('Ğ¢Ëÿ I ÔOUAN iUUBÑGĞ•AuBÓ[F[JBsMCÁPWy~Óö Ë.'),function()Q.loadSlot(ar)end,b('ú'))
else Q.loadSlot(ar)end
end)end
if bZ and ar>0 then
a.btn(e and 166 or 14,c+54,148,36,b('Ğ—'),function()local function bM()if Q.saveSlot(ar,true)then a.err=b('ìpÙ Ë ')..ar..'.'end end
if e then a.confirm(b('ÀLspÇË ')..ar..'?',e.heroName..', '..e.dateStr..b('GĞ­BspIpÕN.'),bM,b('ÀLspQ'))else bM()end
end)end
if e and(ar>0 or not bZ)then
a.btn(318,c+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£JÖOU?'),e.heroName..', '..e.dateStr..b('GõLÓIÎENRS.'),function()Q.deleteSlot(ar)end,b('Ğ£'))
end)end
end
a.bottom(a.go(bZ and'menu'or'start'))end
end,
[61]=function(b,Q,y,a)
return function()local ay=Q.loadIndex()a.header(b('ş'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local O={}if a.filter==1 then for be=1,ay.nextHid do O[#O+1]=ay.heroes[be]end
elseif a.filter==2 then for ec=1,ay.nextWid do O[#O+1]=ay.worlds[ec]end
else for j=#ay.bios,1,-1 do O[#O+1]=ay.bios[j]end end
local t,s=a.pager(640,#O,5)if#O==0 then
a.wrap(a.filter==1 and b('Ğ—ÌIKÈ=ŞHFYjPWOMC +jó')
or a.filter==2 and b('Ğ—ÌIKÈ=éäFßYjPÚCZ.')or b('Ğ—ÌIàÓ=*HMC&.'),240,444,28)end
for d=t,s do
local o=O[d]local c=212+(d-t)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,o.name..', '..o.age,250,20)a.text(18,c+42,table.concat(o.stats,' Â· '),250,18)a.btn(276,c+12,92,52,b('Ğ˜'),function()a.candidate=Q.loadHeroTemplate(o.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),o.name..b(' pÕN  TYğGøQCAàÓ=.'),function()Q.deleteHeroTemplate(o.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,c+10,o.label..'  Â·  '..o.baseYear,300,20)a.text(18,c+42,b('÷: ')..o.nations..' Â· '..b(' ')..o.sizeId,300,18)a.btn(326,c+12,138,52,b('õ'),function()a.draft=tostring(o.seed);a.pending=o.sizeId;a.mode=o.profile
a.nn=o.nations;a.nd=o.density;a.pendingChance=o.chance;a.start=o.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,o.name..' ('..o.years..')',440,20)a.text(18,c+42,o.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=o.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[62]=function(a,p,K)
return function(q,c,M,N,aU,aD,d4)a.box(q,c,M,N);a.box(q+3,c+3,M-6,N-6)local bb,dz=q+M/2,c+N/2
local cW,dV=(M/2-14)*(0.46+aU*0.135),(N/2-12)*(0.46+aU*0.135)local bS={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bL(t,d)local k=p(t)%20
local i=(bS[k+1]+(bS[(k+1)%20+1]-bS[k+1])*(t-p(t)))/100*d
local w=t*math.pi/10
return bb+cW*i*math.cos(w),dz+dV*i*math.sin(w)end
for o=1,3 do
local aL={}for t=0,20 do local aF,_=bL(t,1+(o-1)*4/cW);aL[#aL+1],aL[#aL+2]=K(aF),K(_+a.oy)end
if o==1 then a.g:polyline(aL)else for t=o,19,2 do a.line(aL[t*2-1],aL[t*2]-a.oy,aL[t*2+1],aL[t*2+2]-a.oy)end end
end
if aD>1 then
for k=0,aD-1 do
local t=20*k/aD+1
for d=1,9,2 do
local aF,_=bL(t+(d%4-1)*0.22,d/10);local f,i=bL(t+(d%4-1)*0.1,(d+1.1)/10)
a.line(aF,_,f,i)end
end
end
for k=0,aD-1 do
local t,dQ=20*k/aD+1,20/aD
for w=1,d4 do
local aF,_=bL(t+dQ*(0.14+0.72*((w*0.618+k*0.21)%1)),0.3+0.56*((w*0.414+0.1+k*0.17)%1))if w==1 then a.ink(aF-3,_-3,7,7);a.cut(aF-1,_-1,3,3)else a.ink(aF-1,_-1,3,3)end
end
end
end
end,
[63]=function(v,dd,z,b,co,y,a,l,E,p,u,G,dZ,d3)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aQ,bG=v.cfg.minStartYear,v.cfg.maxStartYear
a.start=E(a.start or 1932,aQ,bG)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
local aU,aD,b2=a.pending or 1,a.nn or 2,a.nd or 5
local cB=b2+p(b2*0.7)+1
local eg=({{30,20},{40,30},{50,40},{60,50}})[aU]dZ(8,68,184,124,aU,aD,cB)local cC;for T,o in ipairs(dd)do if a.start<o[1]then cC=b(o[2][1],o[2][2]);break end end
a.wrapAt(cC,204,74,264,24,3)a.text(204,150,b('ı ')..aD*cB..b('ŞeVqÁ'),264,17)a.text(204,172,aU>=3 and b('÷åÁ=@æCy]')or b('÷åÁ=ÍDH'),264,17)
local function Z(c,aS,d7)a.text(14,c,aS,150,19);a.bold(168,c-1,d7,200,20)end
Z(206,b('Ğ“ '),tostring(a.start))a.scale(92,236,296,a.start-aQ+1,bG-aQ+1,aQ,bG,function(d)a.start=aQ+d-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=u(aQ,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=G(bG,a.start+1)end)Z(300,b('Ğ  '),({b(''),b(''),b(''),b('')})[aU])a.scale(26,330,428,aU,4,b(', 30 Ã— 20'),b(', 60 Ã— 50'),function(d)a.pending=d end)
Z(390,b('÷'),tostring(aD))a.scale(26,420,182,aD,6,'1','6',function(d)a.nn=d end)local b3=3;for d,_ in ipairs(co)do if _==b2 then b3=d end end
a.text(258,390,b('Ğ“'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[b3],124,20)
a.scale(272,420,182,b3,5,b(''),b(''),function(d)a.nd=co[d]end)a.text(14,482,b('ş'),150,19)for d,Y in ipairs({2,3,4,1})do
local q=8+(d-1)*117
a.card(q,508,113,90,function()a.mode=Y end)if Y==2 then a.pic('pine',q+56,538)elseif Y==3 then a.pic('hut',q+56,538)elseif Y==4 then d3(q+56,538)else a.pic('peak',q+56,538)end
a.text(q+4,570,l.profiles()[Y],105,17,true)if a.mode==Y then a.box(q+3,511,107,84);a.box(q+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('ş '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('~oß~PÎBåÁ ~oqY C'),420,16)a.bold(448,628,'â€º',20,26)a.btn(8,722,148,66,b('ø'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('ı: ')or b('ø '),function()
if not a.candidate then z.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[64]=function(b,a,p)
return function()a.header(b('ş '))a.wrap(b('ş~éçÙspÇAÇÅ:*A CJÚRÎENÒT CTGÀD DHí[MWÏh.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for d=1,12 do
local e=({[10]=b('÷'),[11]='0',[12]='â€¹'})[d]or tostring(d)a.btn(8+(d-1)%3*157,292+p((d-1)/3)*88,150,80,e,function()
if d==10 then a.draft=''elseif d==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..e end
end)end
a.btn(8,722,464,66,b('Ğ“'),a.go('new'))end
end,
[65]=function(z,b,Q,y,a,E,u)
return function()local h=a.candidate or z.reroll()local U=z.freePoints(h)
a.header(b('Ğ“'))a.card(8,66,464,114)z.portrait(18,70,h,0.95)a.bold(130,74,h.name,336,22)a.text(130,104,(h.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(h.age),210,18)a.btn(130,132,165,44,b('Ğ˜'),function()y.edit=h.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('õ'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),z.reroll)a.btn(160,186,148,48,b('À'),function()h.sex=3-h.sex;h.look=a.Face.random(h.sex);if not h.custom then z.rollName(h)end end)
a.btn(312,186,78,48,b('-1 '),function()h.age=E(h.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()h.age=E(h.age+1,18,65)end)local d_=z.statNames()local aN=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,d_[j],172,20)a.bold(186,c+5,tostring(h.stats[j]),34,22)
a.text(14,c+32,aN[j],208,16)a.btn(224,c,60,56,'-',function()h.stats[j]=u(1,h.stats[j]-1)end)for d=1,z.TOP do local q=278+d*15;if d<=h.stats[j]then a.ink(q,c+18,9,20)else a.box(q,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if U<=0 then a.err=b('÷y~Ï VRNfC-&.')
elseif h.stats[j]<z.TOP then h.stats[j]=h.stats[j]+1
else a.err=b('Ğ‘æC7*AHUAÉÊNfàJ]CåD .')end
end)end
a.bold(12,650,b('÷y~Ï Vf')..U,456,21,true)
a.text(12,680,b('Y 1@E7F24 íÆÃI×D; OYBAÁByÈ@EÁ'),456,16,true)a.btn(8,722,148,66,b('ø'),function()a.candidate=nil;a.screen='pick'end)
a.btn(164,722,308,66,b('÷OÖH'),function()if U>0 and not h.warned then h.warned=true;a.err=b('úDJpIy~ÏCğGøMCÿÁ OFÌAq[.');return end
local be=Q.saveHeroTemplate(h,a.Face.of(h))
if be then a.Guide.hid=be;a.candidate=nil;a.screen='pick'end
end)end
end,
[66]=function(b,y,a,p)
return function()a.header(b('Ğ˜ '))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aQ=y.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local ao=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local cq=y.cap and ao or aQ
local bk=y.lat and 1 or 2
local function bY(ba)local T,b9=y.edit:gsub('[^\128-\191]','')if b9<24 then y.edit=y.edit..ba;y.cap=(ba==' 'or ba=='-')end
end
for H=1,#cq/bk do
local ba=cq:sub(1+(H-1)*bk,H*bk)a.btn(6+((H-1)%7)*67,156+p((H-1)/7)*68,66,66,ba,function()bY(ba)end)
end
a.btn(8,510,102,60,y.lat and'ĞĞ‘Ğ’'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b('À'),function()bY(' ')end)a.btn(386,510,86,60,'-',function()bY('-')end)
a.btn(8,576,224,60,b('ú'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local e=y.edit:match('^%s*(.-)%s*$')if e~=''and a.candidate then a.candidate.name=e;a.candidate.custom=true end
a.screen='creator'end)end
end,
[67]=function(ag,y,a,l)
return function(A,c,N)local ai=ag.cityScale(l.Cities()[A])
for j,i in ipairs(ai)do
a.bold(14,c+5,i[2],170,19)for d=1,10 do
local q=188+(d-1)*20
if d<=i[3]then a.ink(q,c+8,16,14)else a.box(q,c+8,16,14)end
end
a.bold(394,c+4,tostring(i[3]),40,21,true)a.bold(446,c+12,'â€º',22,26)a.text(14,c+31,i[4],424,17)a.line(14,c+N-1,466,c+N-1)
a.hit(0,c,480,N,function()y.scaleCid,y.scaleIdx=A,j;a.screen='city_item'end,i[2])c=c+N
end
return c
end
end,
[68]=function(v,ag,b,y,a,l,E,X,bt,u)
return function()local A=y.scaleCid or X()or 1
local w=l.Cities()[A]local ai=ag.cityScale(w)local i=ai[E(y.scaleIdx or 1,1,u(1,#ai))]
if not i then bt();return end
a.header(i[2],l.title(w))for d=1,10 do
local q=16+(d-1)*37
if d<=i[3]then a.ink(q,84,31,30)else a.box(q,84,31,30)end
end
a.bold(390,84,i[3]..'/10',80,26,true)local c=a.wrap(i[4],134,444,30)+10
a.bold(16,c,b('À '),448,19)
c=a.wrap(i[5],c+28,444,27)+14
a.bold(16,c,b('Ğ§wÑw[M@Pd'),448,19)c=a.wrap(i[6],c+28,444,27)+14
local aR=X()and w.cells[1]and l.city(a.hero)if aR and X()~=A and aR.d then
local Y=ag.cityScale(aR)[y.scaleIdx]
if Y then
a.text(16,c,b('ıWOUF')..l.title(aR)..': '..Y[3]..'/10',448,19)c=c+36
end
end
if X()==A then
for T,t in ipairs(i[7]or{})do
if v.screens[t[2]]then
a.btn(8,c,464,62,t[1],function()a.open(t[2],t[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(ai[(y.scaleIdx-2)%#ai+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#ai+1 end)a.btn(244,620,228,58,ai[y.scaleIdx%#ai+1][2]..' â€º',function()y.scaleIdx=y.scaleIdx%#ai+1 end)a.bottom(function()if X()==A then a.open('place',2)else a.screen='inspect'end end)
end
end,
[69]=function(ag,b,a,l,dW)
return function()local j=a.sel;local w=l.city(j);local A=l.S(j)a.header(w and l.title(w)or l.name(j),l.title(l.country(j))..' Â· '..l.temp(j))if w and A then
local bi=ag.publicSummary(A)if w.ghost then
a.wrap(table.concat(bi.lines,' '),84,444,27)
elseif bi.lvl>=1 then
dW(A,68,59)a.text(16,546,(bi.lvl>=2 and''or b('ÀENiqiG'))..bi.popStr..' Â· '..((w.now or 0)>0 and l.product(w,1)or b('ØAAÑ„L')),448,17)else
a.wrap(b('úŞeCKA&ÎEÉÃ]:@JFAN EÁRCò.'),84,444,28)
a.wrap(bi.lines[2]..' '..bi.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local bx=l.W(j)local c=a.wrap((bx==0 and b('ú ')or bx and b('ú')or(l.terrain(j)..', '..l.cover(j)))..'. '..l.climate(j)..'.',84,444,28)+14
local ah=a.Great and a.Great.note(j);if ah then c=a.wrap(ah,c,444,27)+10 end
if bx and l.routeSteps(j)then a.wrap(b('ÀòIöBÃ:*EFEà ZAÆ×h~GĞ›Á@LMÒæEéeFB]ÇÆÁRSfMCELÎBdN.'),c,444,27)
elseif bx==0 then a.wrap(b('÷XÁ[P~BEjuGÀ^RCãAAØLIÉOMGÀLO=éçÙÆ~FH~^ rBZAiXÁ^FÌAe@àQÙS.'),c,444,27)
elseif bx then a.wrap(b('ÀÌ[P~GÀ^RCãfy~MCLÎ^FÿMCà ZA~ËGõWZÏhe LEiLsNFAÜBeBeó'),c,444,27)
else a.wrap(b('Ğ—ÌI&wÉÁGĞœçÙãA[×IZAOÖØL.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(j)and b('úOM=Wöå')or b('À ö'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[70]=function(v,aj,z,ag,b,y,a,l,E,p,X,bt,u,K)
return function()local h=a.person;local A=X();local w=l.city(a.hero)if not A or not w or w.ghost then bt();return end
local U=a.Week.minutesLeft()a.header(b('À'),l.title(w)..b('áWy~Ù')..p(U/60)..b('  ')..U%60 ..b(' '))
a.wrap(y.walkMsg or b('şBsÓ? õÁ ÌIDMPtUfÜBuEuM=FàèN=ÒæEQ.'),76,444,26,4)local function aZ(cc,al,b6,a1)return function()
if b6>0 and h.energy<b6+5 then a.err=b('øCQNÍ~HDGİMÌ.');return end
if h.cash<al then a.err=b('ø ')..a.dollars(al)..'.';return end
if not a.Week.spend(cc)then return end
v.tx(function()h.cash=h.cash-al;h.energy=u(0,h.energy-b6);a1()end)
end
end
local function bd(dE,cd,d1)h.satiety=E(h.satiety+dE,0,100);h.mood=E((h.mood or 60)+cd,0,100);h.stress=E((h.stress or 0)+d1,0,100)end
local ai={}local function Z(ae,d2,a1)ai[#ai+1]={ae,d2,a1}end
Z(b('úYN=qãÃIÄÌğ'),b('1ôáÚ[NCùUëZÁqOY'),aZ(60,0,4,function()
bd(0,3,0)local cV=a.Items and a.Items.weeklyRoomRent(w)or 8
ag.record(A,'rent','$'..cV..b('/'),b(''),true)local d8=K((aj.meanWeeklyWage(w)or 20)*(aj.econState(w).mult or 1))local bg=(w.now>0 and(l.product(w,1)..', ')or'')..b(' $')..d8..b('PR+Sö')
ag.record(A,'jobs',bg,b('ÑŠ'),true)y.walkMsg=b('ş^QWåö*E$')..cV..b('PR+SöGøBÔCyÑŠUf')..bg..b('GìpÙ@&.')
end))Z(b('Ğ dãÖãç'),b('30éoá [^DEAVà'),aZ(30,0,2,function()local cS=a.Social and a.Social.townPeople(A)or{}local aK=cS[(p((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%u(1,#cS)+1]
local aS=aK and aK.name or aj.mayor({originId=A*7+a.day%5})if aK then a.Social.bond(aK,5)else ag.addContact(aS,b(''),A,0)end
local b7=a.Events and a.Events.here(A)[1]local cz=w.services and w.services[3]and w.services[3].open>0 and b('æ&ùBOYNFzÁ Y $6')or b('æ&ùRNFM= ÕÈßWÔ+')
ag.record(A,'clinic',cz,aS,false)local cQ=a.Events and a.Events.news
y.walkMsg=aS..': Â«'..(b7 and(a.Events.title(b7)..b('GĞ•ÿÁR+SI')..b7.left..b('. '))or cQ and(b('÷? ')..cQ..'. ')or'')..b('ĞœÑ   ')..aj.mayor(w)..b(',  ')..cz..'Â».'
end))Z(b('÷'),b('45 , ')..a.dollars(aj.at(2))..b(' Â·  +42'),aZ(45,aj.at(2),0,function()bd(42,5,0);y.walkMsg=b('Ğ“jWqG÷JEó')end))
Z(b('À ZA[L['),b('1ôáRLÄ -10'),aZ(60,0,0,function()bd(-2,6,-10);y.walkMsg=b('Ğ§dÍÕWğGĞ“XVB[.')end))Z(b('Ğ‘'),b('1ô 30éoF')..a.dollars(aj.at(4))..b('áRLÄ -18Fö'),aZ(90,aj.at(4),0,function()
bd(12,10,-18)local aK=a.Social and a.Social.townPeople(A)[4]if aK then a.Social.bond(aK,4)end
y.walkMsg=aK and(b('Ğ—BDhOVjZpf')..aK.name..'.')or b('Ğ¨]FF&w&ËBÉM.')
end))Z(b('Ğ ÃOÏqVæD'),w.class>=3 and b('YÚoBEJ:WæEÉJ')or b('wò ÃI@AAST'),a.go('luxe'))
if not(a.Jobs and a.Jobs.current)then
Z(b('À~Áÿ[fÅMF]MFQ'),b('4ôF~HDI-24á $3FOP@U'),function()if h.oddDay==a.elapsed then a.err=b('÷Î~PÚCKOYJ.');return end
aZ(240,0,24,function()h.oddDay=a.elapsed;h.cash=h.cash+3;bd(-12,-2,3);z.gainCraft(h,4,1)y.walkMsg=b('Ğ§NCdBÆ]GìQZAOf$3.')end)()end)elseif w.services and w.services[1]and w.services[1].open>0 then
Z(b('Ğ§'),b('2  Â·  -6, Á +1'),aZ(120,0,4,function()bd(-4,3,-6)if h.readDay~=a.elapsed then h.readDay=a.elapsed;z.gainCraft(h,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b('Ğ¢[FiFXDß&.')
end))end
if a.Scene then Z(b('À~OYğ'),b('ÔíÆÎ~FğFÕu[ OY'),a.go('gigs'))end
for d,i in ipairs(ai)do
local c=184+(d-1)*63
a.card(8,c,464,58,i[3])a.bold(18,c+6,i[1],440,20)
a.text(18,c+32,i[2],440,17)end
a.bottom(a.go('place'))end
end,
[71]=function(v,z,b,y,a,l,E,p)
return function(h)a.bold(16,88,l.name(a.hero),448,24)local cp=a.Week
a.text(16,122,b('õÉeBÂ· ')..l.temp(a.hero),448,18)local w=l.city(a.hero)if w and w.ghost then a.text(16,148,b('Ğ“e sHUGøAØ×FAö.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(v.cfg.napEnergy or 12),function()if h.napDay==a.elapsed then a.err=b('õe*zJ BUIZRCzMGÀjB]Q.');return end
if not cp.spend(120)then return end
h.napDay=a.elapsed;h.energy=E(h.energy+(v.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,h.tent and b('øÇ*JQ')or b('øÇK YäR^'),function()cp.advanceTurn(1)end)
a.btn(8,336,464,68,b('Ğ›VÖKòË'),function()a.open('transit',3)end)if(h.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠÃIÁFàJÔI')..h.rations,function()y.eatRation()end)end
local i,aW=z.illnessRisk(h,h.tent and'tent'or'open')
a.wrap(b('Ğ p sXNIB]f')..p(i/10)..','..i%10 ..'%'..(#aW>0 and(' ('..table.concat(aW,', ')..')')or'')..'.',500,444,25)end
end,
[72]=function(z,b,y,a,l,E,p,X,u)
return function()y.topBar(false)
local h=a.person
z.portrait(404,80,h,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,h.name..', '..z.age(h),380,24)a.text(16,118,(h.illness or 0)>0 and z.illName(h.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷'),b('÷')})
if a.filter==1 then
local H=a.Jobs and a.Jobs.current
local cb=a.Politics and a.Politics.mayorCid>0
local dP=cb and l.Cities()[a.Politics.mayorCid]local dH=h.housing=='hotel'and b('à&ùFØU')or h.housing=='relatives'and b(' HÏFÌQ]')
or h.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ÿ, $')or b(', $'))..a.Items.lease.weekly..b('PR+Sö'))or h.housing=='own'and b(' ')or h.tent and b('')or b(' ')
a.card(8,208,464,60,cb and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,cb and(b('ĞœÑ, ')..l.title(dP)..', $'..a.Politics.mayorSalary())or H and((H.posTitle or h.jobTitle or'')..', $'..H.weeklyPay..b('PR+Sö'))or b(' '),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if X()then a.screen='housing'else a.err=b('Ğ–ZÁ ÿòPŞeó')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,dH,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('Ğ—  â€º'),h.health,100)for d=1,4 do a.hit(8,346+(d-1)*34,464,34,function()a.open('care',d)end,'care '..d)end
a.bar(386,b('Ğ‘~HDI â€º'),h.energy,100)a.bar(420,b('÷  â€º'),h.satiety,100)a.bar(454,b('ø  â€º'),h.stress or 0,100)
a.bar(488,b('ø'),h.mood or 60,100)local m=a.Week and a.Week.diagnose(h)if m and m.btn then
a.wrap(m.body,524,444,22,4)a.btn(8,622,464,62,m.btn,m.act)else
a.wrap(b('õÁPr:RÎq+BKäÊöRÅË.'),530,444,25)
a.btn(8,622,464,62,b('ÀØR+Sftq+'),a.go('week_plan'))end
elseif a.filter==2 then
local a3={}for L=1,z.craftCount()do local _=z.craftLevel(h,L);if _>0 then a3[#a3+1]={L,_}end end
table.sort(a3,function(q,c)if q[2]==c[2]then return q[1]<c[1]end;return q[2]>c[2]end)
local dB=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úOV&f')..dB[h.edu or 1]..b(' Â·  ')..(h.weeksExp or 0)..b(' .'),448,18)
local c=240
if#a3==0 then c=a.wrap(b('Ğ tÁSríNGúAODòëOYFéDH (ĞœÃEâ†’ Ğ›ö)qÆË.'),244,444,26)+6 end
local t,s=a.pager(398,#a3,3)for d=t,s do
local L,_=a3[d][1],a3[d][2]a.bold(16,c,z.craftName(L),250,19)a.text(270,c,z.craftRankTitle(_),110,17)a.bold(384,c,'+'..z.craftWageBonusPct(h,L)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,p(444*E(_,0,100)/100),8)c=c+50
end
local az=z.statNames()
a.line(14,456,466,456)for j=1,6 do
local bo=462+(j-1)*32
a.text(16,bo,az[j],176,19)for d=1,10 do local q=198+(d-1)*20;if d<=h.stats[j]then a.ink(q,bo+4,16,14)else a.box(q,bo+4,16,14)end end
a.bold(404,bo,tostring(h.stats[j]),60,20,true)end
a.btn(8,656,464,44,b('Ğ MfHUI')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local az=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,az[h.bagType or 0],448,21)
a.bar(240,b('õ  ')..z.maxWeight(h)..b(' '),z.curWeight(h),u(1,z.maxWeight(h)))a.bar(270,b('úÑŠÁ  ')..z.maxVolume(h)..b(' '),z.curVolume(h),u(1,z.maxVolume(h)))local O={}if(h.rations or 0)>0 then O[#O+1]={b('ÀÁ Ã— ')..h.rations,b(' +40'),b('÷ÑŠ'),y.eatRation}end
if(h.meds or 0)>0 then O[#O+1]={b('Ğ› Ã— ')..h.meds,b('&N ~Ó DUIXÕ&'),b('À'),y.takeMeds}end
if h.tent then O[#O+1]={b('À'),b('   +48  +24')}end
local bH={}for ad,f in pairs(a.Items and a.Items.bag or{})do if f>0 and a.Items.def(ad)then bH[#bH+1]=ad end end
a.Items.tidy()table.sort(bH,function(t,s)local q,c=a.Items.worn(t),a.Items.worn(s);if q~=c then return q end;return t<s end)for T,ad in ipairs(bH)do
local c5=a.Items.worn(ad)
local m,f=a.Items.def(ad),a.Items.bag[ad]local R,U=a.Goods and a.Goods.G[ad],a.Goods and a.Goods.w[ad]O[#O+1]={(c5 and b('ø : ')or'')..b(m[2],m[3])..(f>1 and(' Ã— '..f)or'')..(R and R.k~='now'and U and b('áR+Sf')..U or''),a.Items.note(ad),R and R.k=='now'and b('À')or a.Items.SLOT[ad]and(c5 and b('÷')or b('ø'))or nil,function()if a.Items.SLOT[ad]then a.Items.dress(ad)else a.Goods.use(ad)end end}
end
local t,s=a.pager(644,#O,5)if#O==0 then a.text(16,316,b('ÀDGø]CãåÁ=Pé[.'),448,19)end
for d=t,s do
local o=O[d];local c=306+(d-t)*66
a.card(8,c,464,60)a.bold(18,c+7,o[1],o[3]and 310 or 440,19)
a.text(18,c+33,o[2],o[3]and 310 or 440,16)if o[3]then a.btn(338,c+6,128,48,o[3],o[4])end
end
elseif a.filter==4 then
a.Kin.tree(212)a.btn(8,640,464,48,b('õ=Wt:WÅFNFO~'),a.go('family'))else
local bW=a.Past
local c=a.wrap(z.bioLines(h)[1]..'. '..z.bioLines(h)[3]..'.',208,444,22,2)+4
local c2=bW.vetText(h)if c2 then a.bold(16,c,c2,448,18);c=c+26 end
for T,c1 in ipairs(a.Story.traitLines(h))do
if c<400 then a.bold(16,c,c1[1],448,18);c=a.wrap(c1[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#bW.life,1,-1 do
local o=bW.life[j]if c>500 then break end
a.bold(16,c,tostring(o[2]),56,18)c=a.wrapAt(o[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('õ=WBA~@E[J'),function()a.open('life',1)end)
a.btn(8,612,228,54,b('Ğ˜DjqùS'),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)end
y.dock()end
end,
[73]=function(v,b,y,a)
return function()y.topBar(false)local h=a.person
a.bold(16,84,b('ı'),220,24)
a.bold(240,84,a.dollars(h.cash),224,24)local a9={}v.emit('deal_cards',a9)local t,s=a.pager(644,#a9,7)for d=t,s do
local c=124+(d-t)*73
a.card(8,c,464,67,a9[d][2])local T,b9=a9[d][1]:gsub('[^\128-\191]','')if b9>40 then a.wrap(a9[d][1],c+10,416,22,2)else a.text(20,c+21,a9[d][1],416,20)end
a.bold(446,c+18,'â€º',22,28)end
y.dock()end
end,
[74]=function(ag,b,Q,y,a,l,E,dC,p,X,dN)
return function()y.topBar(false)a.bold(16,84,b('ı'),448,24)
a.tabs({b('Ğ¥'),b('ú '),b('Ğ—'),b('Ğ“')})if a.filter==1 then
local c0=(a.logPages or 0)*Q.pageSize+#(a.logbook or{})local t,s=a.pager(646,c0,4)if c0==0 then a.text(16,230,b('ÀêB&ÎEÉZÔ.'),448,20)end
for d=t,s do
local c=210+(d-t)*108
local o=dN(d)local ea,aN=o:match('^(.-) Â· (.*)$')a.text(16,c,ea or'',440,16)a.wrap(aN or o,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local A=l.S(a.sel)or X()local cs=A and ag.ensureCity(A)or{}
a.bold(16,210,A and l.title(l.Cities()[A])or l.shortPlace(a.sel),448,21)local aP={}for d in pairs(cs)do aP[#aP+1]=tostring(d)end
table.sort(aP)local t,s=a.pager(646,#aP,5)for d=t,s do
local F=cs[aP[d]]local c=242+(d-t)*80
local an=(a.elapsed or 0)-(F.obsDay or 0)
a.card(8,c,464,74)a.bold(18,c+8,dC(aP[d])..': '..F.val,440,19)a.text(18,c+42,F.src..' Â· '..(an<=0 and b('')or an..b('@G[s'))..(ag.isStale(F,aP[d]=='jobs'and'vacancy'or'price')and b('FÜEUM=')or''),440,17)
end
if#aP==0 then a.wrap(b('Ğ¢ÏW+URNGÀHÌIAãMCÄÌğFOãMCöhZAËMCN.'),250,444,26)end
elseif a.filter==4 then
local bf=a.Press.issues
if#bf==0 then a.wrap(b('İ ÿÁRCKËñNG÷R^LP~M OPé=ùfûĞœÃEâ†’ Ğ“Nü.'),230,444,26)end
for j=#bf,1,-1 do
local c=210+(#bf-j)*72
a.card(8,c,464,66,function()a.Press.view=bf[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(bf[j].n),440,19)a.text(18,c+37,a.Press.headline(bf[j]),440,17)end
else
local O={}for T,L in ipairs(ag.contacts)do O[#O+1]=L end
table.sort(O,function(q,c)if q.trust==c.trust then return q.id<c.id end;return q.trust>c.trust end)
local t,s=a.pager(646,#O,5)if#O==0 then a.wrap(b('Ğ—[^ríNGìMC ûĞœÃEâ†’ Ğ›öü.'),230,444,26)end
for d=t,s do
local L=O[d];local c=210+(d-t)*86
local w=l.Cities()[L.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,L)a.bold(84,c+8,L.name,240,20)a.text(84,c+34,L.role..' Â· '..(w and l.title(w)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(L.trust)or'')..' Â· '..L.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,p(126*E(L.trust,0,100)/100),8)
end
end
y.dock()end
end,
[75]=function(v,z,b,y,a,l,p,X,u)
return function()local h=a.person
a.header(l.shortPlace(a.hero)..' â†’ '..l.shortPlace(a.sel))local cZ,cw=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('İÚCÌ.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cZ then
local cH=math.ceil(cw/5)local bc=z.stepEnergy(h,cw)local aJ=u(0,h.energy-v.cfg.energyStop)local bK=u(p(u(0,(a.hour or 8)+cH-22)/14+0.99),bc>aJ and 1+p((bc-aJ)/60)or 0)
a.bold(16,c,b('À ')..cH..b(' ')..(bK>0 and(b('áRÁ×f')..bK)or''),448,24)a.text(16,c+36,b('Ğ£ÁÍ~HDf')..bc..b('  ')..h.energy..b('á*Vf')..(h.rations or 0),448,18)
c=c+70
if bK>0 then
c=a.wrap(h.tent and b('øÇzÁ=P*JQó')or b('øÇzÁ=r YäR^fX~]FAÎEsXNGÀJQíZAKòí[Áó'),c,444,25)+6
if(h.rations or 0)<bK then c=a.wrap(b('ÀVéUFtR.'),c,444,25)+6 end
end
else
c=a.wrap(b('À^WöBÉfNP~GøÆ~TFàFKÕ ZAiXÁ.'),c,444,27)+10
end
local bT=a.Items
if bT and bT.lease and l.S(a.sel)~=bT.lease.cid then
c=a.wrap(b('÷ ZPWÑŠ+NfBãMCAzÁ= OMQ=.'),c,444,25)+6
end
c=u(c+8,330)if cZ then
a.btn(8,c,464,72,b('Ğ˜ '),function()local bl=a.sel
local cE=function()y.walkTo(bl)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(bl,cE)else cE()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if v.screens.transit then
if X()and l.S(a.sel)then a.btn(8,c,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(X()and l.S(a.sel)and 244 or 8,c,X()and l.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[76]=function(b,Q,a)
return function()a.header(b('Ğ§wKîÇÆT'))local az=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for d=1,7 do
a.btn(8,74+(d-1)*68,464,62,(a.on[d]and'â—  'or'â—‹  ')..az[d],function()a.on[d]=not a.on[d];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀHD TB(DCpN=)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;Q.saveIndex()end)
a.bottom(a.go('map'))end
end,
[77]=function(b,y,a,l,p)
return function()a.header(a.debug and b('şJUåI(YØT)')or b('ÀÜ~BE=ùi'),l.shortPlace(a.sel)..' Â· '..a.stamp(0))local cx=a.current()local bp=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for H,dO in ipairs(a.calendar())do
local q=8+(H-1)%3*155;local c=80+p((H-1)/3)*118
local N=a.heat(a.sel)-a.temps[bp][cx]+a.temps[bp][H]a.btn(q,c,152,110,nil,a.debug and function()a.date(H);l.updateRoutes();a.screen='map'end or nil)a.text(q+4,c+18,dO,144,19,true)
a.bold(q+4,c+52,(N>0 and'+'or'')..N..'Â°',144,25,true)if H==cx then a.ink(q+16,c+94,120,7)end
end
a.wrap(b('õéeqÅ@eBY&NÍæCZFB]ÁíÆÛùCdó'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀHÖ=ù'),function()y.live(30)end);a.btn(244,630,228,54,b('ÀØR+S'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[78]=function(v,b,Q,a)
return function()a.header(b('Ğœö'))
local ai={{b('÷'),a.go('slots')},{b('ĞœäqãMC&'),function()a.open('roster',2)end},{b('Ğ‘êVC]ğ'),a.go('keys')},{b('ş '),function()a.Guide.topic=nil;a.screen='help'end},
{b('ø'),a.go('settings')},{b('ø '),function()a.Guide.newGame()end},{b('İARJ'),function()if a.playing()then Q.saveSlot(0,true)end;a.home()end},{b('õ  '),a.quit},
}for j,i in ipairs(ai)do a.btn(8,72+(j-1)*66,464,59,i[1],i[2])end
a.text(16,606,'Life17 '..v.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[79]=function(b,Q,a)
return function()a.header(b('ø'))local function bM()Q.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)a.btn(8,160,464,70,b('Ğ‘êVC]ğfwSö'),a.go('keys'))a.btn(8,240,464,70,b('ş: ')..(a.mapLite and b('ãDFDO')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bM()end)
a.btn(8,320,464,70,b('÷yéOf')..(a.noEvents and b('ö')or b('ö')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷à&CãO'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('ö')or b('ö')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[80]=function(v,b,Q,a,p)
return function()a.header(b('÷à&CãO'))local cO=a.mem()local ai={{'Lua',tostring(_VERSION)},{b('õ'),v.ver},{b('À'),cO and(p(cO)..' KB')or'â€”'},
{b('À, '),a.highGC and(p(a.highGC)..' KB')or'â€”'},{b('ş '),v.lean==nil and'â€”'or v.lean and b('')or b('')},{b('Ğ§UhAsp'),Q.ioReads..' / '..Q.ioWrites},
{b('Ğ LWOU'),Q.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},}for j,i in ipairs(ai)do
local c=78+(j-1)*47
a.text(16,c,i[1],260,20);a.bold(280,c,i[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b('úy~ÖiÈ'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[81]=function(v,P,b,dm,n,bC,a,p,G)
return function()local w=P.topic and bC[P.topic]if not w then
a.header(b('ş '))local k=#bC
local N=G(68,p(618/p((k+1)/2)))for d,m in ipairs(bC)do
local q,c=8+(d-1)%2*234,72+p((d-1)/2)*N
a.card(q,c,d==k and k%2==1 and 464 or 230,N-4,function()P.topic=d end)
a.bold(q+12,c+7,n(m[1]),d==k and 440 or 210,19);a.text(q+12,c+N-33,n(m[2]),d==k and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(n(w[1]))local c=80
if w[3]then for T,e in ipairs(w[3])do local c_=#w[3]>=5;c=a.wrap(n(e),c,444,c_ and 22 or 26)+(c_ and 12 or 16)end
else
local cK=a.playing()and a.person.alive
local r=cK and P.nextStep()local ck=0
for d,e in ipairs(dm)do
local cA=cK and e[3](a.person)a.box(14,c+2,20,20);if cA then a.ink(18,c+6,12,12)end
a.bold(46,c,n(e[1]),420,20)if not cA and ck<4 then ck=ck+1;c=a.wrapAt(n(e[2]),46,c+27,418,22,3)+8 else c=c+36 end
if d==r and e[4]and v.screens[e[4]]then a.btn(46,c,240,42,b('À'),function()P.topic=nil;if e[4]=='place'then a.open('place',3)else a.open(e[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('õ '),function()P.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ı'),function()P.topic=P.topic%#bC+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[82]=function(P,z,b,Q,a,p)
return function()
local ay=Q.loadIndex()a.header(b('ştÍt M?'))local O={}for be=1,ay.nextHid do O[#O+1]=ay.heroes[be]end
if#O==0 then a.wrap(b('Ğ—ÌIòPAHG÷åCL×fFÛùFKy]DGúWOM=FA[oÇéçÙæE~Ù.'),90,444,28)end
local bj
a.Face.coarse=#O>5
for d,N in ipairs(O)do
if d>8 then break end
local q,c=8+(d-1)%2*234,68+p((d-1)/2)*116
if P.hid==N.hid then bj=N end
a.card(q,c,230,110,function()P.hid=N.hid end)if P.hid==N.hid then a.box(q+3,c+3,224,104);a.box(q+4,c+4,222,102)end
a.Face.draw(q+8,c+18,0.76,N.note and N.note:find('%.')and N.note or a.Face.of(N),N.age)local aB,bu=N.name:match('^(%S+)%s*(.*)$')a.bold(q+92,c+14,aB or N.name,132,19);a.text(q+92,c+38,bu or'',132,18)a.text(q+92,c+64,a.years(N.age),132,17)local cr,k=1,0;for f=1,6 do if N.stats[f]>k then cr,k=f,N.stats[f]end end
a.text(q+92,c+85,z.statNames()[cr]..' '..k,134,15)end
a.Face.coarse=nil
local function cL()a.candidate=Q.loadHeroTemplate(bj.hid);return a.candidate end
if bj then
a.btn(8,540,464,66,b('Ğ˜: ')..bj.name,function()cL();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()cL();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),bj.name..b(' pÕN WpTGøQCAàÓ=.'),function()Q.deleteHeroTemplate(bj.hid);P.hid=nil end,b('Ğ£'))
end)elseif#O>0 then a.text(16,560,b('øMCÆH.'),448,20,true)end
a.btn(8,670,228,50,b('÷ÇH'),function()if#O>=Q.maxHeroes then a.err=b('ĞœÃÍæCNfLMCÜ-&.');return end
z.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀLÄPDÏ'),function()z.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ø'),a.go(a.playing()and'menu'or'start'))end
end,
[83]=function(bR,P,b,Q,n,a)
return function()a.header(b('Ğ‘êVC]ğ'),b('ÄLMC]ËFK^@D'))
P.key=P.key or'up'for j,d in ipairs({'up','down'})do
local q=8+(j-1)*236
a.btn(q,74,228,70,'',function()P.key=d end)a.bold(q+8,82,d=='up'and b('õ')or b('ø'),212,19,true)a.text(q+8,110,n(bR[a.keys[d]][2]),212,16,true)if P.key==d then a.ink(q+8,134,212,5)end
end
local a2=math.ceil(#bR/2)for j,t in ipairs(bR)do
local q,c=8+(j>a2 and 236 or 0),154+(j-1)%a2*52
a.btn(q,c,228,46,'',function()a.keys[P.key]=j;a.sideOff=false;Q.saveIndex()end)a.text(q+8,c+14,(a.keys[P.key]==j and'â— 'or'')..n(t[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷[JBÛDQFÌAÃIDO&ù'),function()a.keys.page=not a.keys.page;Q.saveIndex()end)a.wrap(b('õPãR [M ûåüFï ûNü.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}