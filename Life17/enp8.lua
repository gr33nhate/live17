return{[1]=function(v,bp,b,f,ah,an,_,a,w,dz,cg,u,dO)
return function(L,k)local i,h=f.of(L),a.person
if not i or i.m=='gone'or u()-(i.d or-99)<14 then return false end
if k<=0 or cg(L,k)or not a.Week.spend(60)then return false end
return v.tx(function()i.d=u();local g=k/f.ask(L);local s=dO(L)if i.foe then f.say=_.say(an('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),s);return true end
if g>=1 then
bp.payFrom(L,k);dz(L,i,130+w(80));ah.addFame(L.cid,4)f.say=_.say(an('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),s)
a.Past.add(b(false,'Bought out a rival: ')..i.n..', '..a.dollars(k)..'.')elseif g>=0.75 then f.say=_.say(an('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),s)
elseif g>=0.4 then f.say=_.say(an('«Это за витрину? Витрина продаётся отдельно».','"Is that for the window? The window is sold separately."'),s)else i.k=(i.k or 0)-1;f.say=_.say(an('{n} смеётся так, что приходит кот посмотреть.','{n} laughs so hard that the cat comes to see.'),s)end
a.log(b(false,'The rival'),a.dollars(k)..'. '..f.say)return true
end)end
end,
[2]=function(bp,b,f,n,di,a,D,q,t,u,K,aZ,ee)
return function()local L=bp.firms[D(bp.selIdx,1,t(1,#bp.firms))];local i=f.of(L)if not L then a.screen='business';return end
a.header(b(false,'The rival'),L.name)
if not i or i.m=='gone'then a.wrap(i and b(false,'The street is yours. Prices may stay higher, but an empty place does not stay empty for long.')or b(false,'You are alone here for now. For how long?'),84,444,27);if f.say then a.wrap(f.say,200,444,24,6)end;a.bottom(function()f.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=L.cid,fem=i.f})a.bold(136,74,i.n,330,22);a.text(136,102,(i.foe and b(false,'your enemy')or n(di[i.t]))..', '..ee(i),332,17)a.text(136,128,i.m=='war'and b(false,'A price war is on')or i.m=='pact'and b(false,'A secret price agreement')or b(false,'Trading as usual'),332,17)
a.text(136,152,b(false,'Your share of the market ')..K(i.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,q(326*i.sh/100),10)local dt,dR=f.mult(L)local c=a.wrap(f.say or b(false,'Buyers: ')..K(dt*100)..b(false,'% of a full house, the price ')..K(dR*100)..b(false,'%. The share follows the state of the place, the price, the manager and the rival\'s strength.'),202,444,22,4)+6
c=t(c,296)local ad=14-(u()-(i.d or-99))if ad>0 then a.wrap(b(false,'Your next move in days: ')..ad,c,444,23);a.bottom(function()f.say=nil;a.screen='business'end);return end
for j,m in ipairs(f.DO)do
local k,F=m[2](L),m[3](L,i)
a.btn(8,c,464,48,'',function()f.act(L,j)end)a.bold(18,c+4,n(m[1]),440,18);a.text(18,c+25,(k>0 and a.dollars(k)or b(false,'no money'))..' · '..(F>=100 and b(false,'for sure')or b(false,'odds ')..F..'%')..b(false,' · 1.5 hours'),440,16);c=c+53
end
f.sum=f.sum or aZ(f.turn(L)*2)a.text(16,c+2,b(false,'Buy the rival out. Your price: ')..a.dollars(f.sum),448,17);c=c+26
local G=aZ(f.turn(L)*0.5)a.btn(8,c,110,44,'-'..a.money(G),function()f.sum=t(5,f.sum-G)end);a.btn(124,c,110,44,'+'..a.money(G),function()f.sum=f.sum+G end)
a.btn(240,c,232,44,b(false,'Offer'),function()f.bid(L,f.sum)end)a.bottom(function()f.say=nil;a.screen='business'end)end
end,
[3]=function(v,b,f,ah,a,l,D,q,as,am,aR,ag)
return function()local h,A=a.person,l.S(a.hero);local x=A and l.Cities()[A]if not x or x.ghost or(x.class or 1)<3 then a.err=b(false,'A bank needs a big town: in a village money lives in a boot.');return false end
if h.traits and h.traits.record then a.err=b(false,'No charter with a criminal record. Robbing one, they say, is easier.');return false end
if aR(f.BANK)then return false end
return v.tx(function()
am(f.BANK);f.s.b={c=A,cap=f.BANK-f.CHARTER,dep=0,lv=2,tr=D(42+q(ah.getFame(A)/4),20,65),own=0,w=0,y=a.year}as(b(false,'The bank'),ag(A)..b(false,': the doors are open. The first customer brought a coin and asked to see where it would lie.'))
if a.Past then a.Past.add(b(false,'Opened a bank of one\'s own in ')..ag(A)..'.')end
return true
end)end
end,
[4]=function(b,aA,f,ah,a,as,t,E,am,K,aZ,ag)
return function(a_)local p,h=f.s.b,a.person;if not p then return 0 end
local ch=K((p.own or 0)+p.dep*0.04);local ap=E(h.cash,ch);am(ap)ah.addFame(p.c,-35);if f.s.p then f.s.p.cr=t(5,f.s.p.cr-15)end
if(p.own or 0)>0 or p.lv==3 or ap<ch then aA.openCase(p.c,b(false,'The fall of a bank'),aZ(t(500,(ch-ap)*0.2)),30+((p.own or 0)>p.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b(false,'The bank failed in ')..ag(p.c)..'.')end
as(b(false,'The bank'),ag(p.c)..': '..a_);f.s.b=nil
return ap
end
end,
[5]=function(b,bV,f,_,a,D,w,b6,as,t,K,bw)
return function(p,ab)local o,m=b6(p.c),bV[p.lv]local cM=f.loans(p)local aG=f.depTarget(p);p.dep=t(0,K(p.dep+(aG-p.dep)*(aG>p.dep and 0.06 or 0.14)))
local ap=cM*m[3]/52-p.dep*0.045/52-35-(p.cap+p.dep)*0.011/52
local a9=w(8)==1 and cM*w(9)/1000*m[4]*(o=='decline'and 3 or o=='boom'and 0.5 or 1)or 0
if a9>p.cap*0.02 then as(b(false,'The bank'),b(false,'A debtor has gone abroad in his slippers. Written off: ')..a.dollars(K(a9))..'.')end
p.w=bw(K(ap-a9));p.cap=K(p.cap+p.w)local cR=(p.own or 0)/t(1,p.cap)p.tr=D(p.tr+(p.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[p.lv]-(cR>0.25 and 0.5 or 0)-(o=='decline'and 0.3 or 0)+(60-p.tr)*0.004,2,95)if ab then ab.bizProfit=(ab.bizProfit or 0)+p.w end
if p.cap<t(2000,p.dep*0.03)then f.ruin(b(false,'its own money ran out, and so did the other people\'s.'));if ab then ab.stopReason=b(false,'Your bank has failed')end;return end
local d=m[5]*(o=='decline'and 3 or 1)*(p.tr<35 and 3 or p.tr>70 and 0.6 or 1)*(cR>0.4 and 2.5 or 1)
if p.dep>p.cap and w(10000)<=d and not _.q[1]then
f.run(p);if ab then ab.stopReason=b(false,'There is a queue round the corner at your bank')end
end
end
end,
[6]=function(b,f,a,D,t,am)
return function(p,k)local U=f.vault(p);local bu=t(0,k-U)if bu>a.person.cash then local ap=f.ruin(b(false,'the till was empty on Thursday, by lunch.'));return b(false,'The money lasted until the forty-third in the queue. The forty-fourth fetched the prosecutor. The bank is no more; you paid ')..a.dollars(ap)..'.'end
am(bu);p.cap=p.cap+bu;p.dep=t(0,p.dep-k);p.tr=D(p.tr+14,0,95)return b(false,'Everybody was paid to the last cent. By evening half of them were back with the same money and guilty faces.')..(bu>0 and b(false,' You added of your own ')..a.dollars(bu)..'.'or'')
end
end,
[7]=function(v,b,f,a,E,aR)
return function(k)local p,h=f.s.b,a.person;if not p then return false end
if k>0 then
if k>f.vault(p)*0.7 then a.err=b(false,'The vault does not hold so much: the rest is lent out.');return false end
if(p.own or 0)+k>p.cap then a.err=b(false,'The cashier turned pale and hid the key. He gives no more than your own capital.');return false end
else k=-E(-k,p.own or 0);if k==0 or aR(-k)then return false end end
return v.tx(function()h.cash=h.cash+k;p.own=(p.own or 0)+k;return true end)end
end,
[8]=function(f,a,l,u,dT,K)
return function()local A=l.S(a.hero);if not A or l.Cities()[A].ghost then return{}end
local I=f.cache;if I and I.c==A and I.d==u()and I.n==#f.s.r then return I.l end
local O,bN={},{[A]=true}for V,i in ipairs(f.s.r)do if i.a==A then bN[i.b]=true elseif i.b==A then bN[i.a]=true end end
for V=1,5 do
local bh=l.roadPath(l.cityHex(A),function(j)local g=l.S(j);return g and not bN[g]and not l.Cities()[g].ghost end)if not bh then break end
local aG=l.S(bh[1]);bN[aG]=true
local r,c=l.Cities()[A],l.Cities()[aG]local R=r.railNet and r.railNet==c.railNet and r.station and c.station or false
if#bh<=16 then O[#O+1]={b=aG,path=bh,old=R,cost=K(dT(A,aG,bh)*(R and 1.15 or 1)),full=f.railFull(A,aG,#bh-1)}end
if a.pause then a.pause()end
end
f.cache={c=A,d=u(),n=#f.s.r,l=O}return O
end
end,
[9]=function(v,b,f,a,l,as,am,K,aR,aZ)
return function(g)local e,A=f.s,l.S(a.hero)if#e.r>=4 then a.err=b(false,'Four railways and only one of you. The minister will not sign a fifth.');return false end
local aC=g.old and g.cost or aZ(g.cost*0.2);if aR(aC)then return false end
return v.tx(function()am(aC);local i={id=e.n,a=A,b=g.b,path=g.path,cost=g.cost,full=K(g.full),p=g.old and 100 or 0,paid=aC,q=g.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#g.path-1)}
e.n=e.n+1;e.r[#e.r+1]=i;f.cache=nil
as(b(false,'The railway'),f.line(i)..(g.old and b(false,': the line is yours, with the buffet and the whistle.')or b(false,': the first rail lay straight. The second argued a little.')))
if a.Past then a.Past.add((g.old and b(false,'Bought a railway: ')or b(false,'Began a railway: '))..f.line(i)..'.')end
return true
end)end
end,
[10]=function(al,b,f,ah,_,l,w,as,t,E,u,am,K,bw)
return function(i,h,ab)
if i.p<100 then
if i.stop and i.stop>u()then return end
local k=K(i.cost*0.8/i.weeks)if h.cash<k then if not i.dry then as(b(false,'The railway'),f.line(i)..b(false,': there is no money for the workers, the building has stopped.'))end;i.dry=true;return end
i.dry=nil;am(k);i.paid=i.paid+k;i.p=E(100,i.p+100/i.weeks)if ab then ab.bizProfit=(ab.bizProfit or 0)-k end
if i.p>=99.5 then i.p=100;l.layRail(i.path);ah.addFame(i.a,20);ah.addFame(i.b,20);al.refresh()if not _.push('mg_open',{c=i.b,id=i.id,m=f.line(i)})then as(b(false,'The railway'),f.line(i)..b(false,': the line is open.'))end
if ab then ab.stopReason=b(false,'Your railway is open')end end
return
end
local ap,aw=f.take(i)if i.stop and i.stop>u()then ap=0 else i.stop=nil end
ap=ap*(88+w(24))/100*(i.ex and 1.3 or 1);if i.ex then i.ex=i.ex-1;if i.ex<=0 then i.ex=nil end end
i.w=bw(K(ap-aw));if i.w>=0 then h.cash=h.cash+i.w else am(-i.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+i.w end
if w(16)==1 then i.q=t(1,i.q-1)end
if i.q<=6 and w(1000)<=(7-i.q)*7 and not _.q[1]then _.push('mg_crash',{c=i.a,id=i.id,m=f.line(i)});i.stop=u()+21;if ab then ab.stopReason=b(false,'A crash on your railway')end end
end
end,
[11]=function(f,ah,_,D,w,b6,q,t,u,am,K,bw)
return function(g,h,ab)
g.reach=K(f.readers(g.c))local aG=f.paperTarget(g);g.circ=t(200,K(g.circ+(aG-g.circ)*(aG>g.circ and 0.045 or 0.09)+g.circ*(w(7)-4)/200))g.cr=D(g.cr+(g.tone==1 and(82-g.cr)*0.012 or g.tone==2 and(22-g.cr)*0.016 or(34-g.cr)*0.014),3,97)
local o=b6(g.c);local dm=o=='decline'and 0.72 or o=='boom'and 1.2 or 1
local ap=g.circ*0.042*dm*(({0.97,1.1,1})[g.tone])+(g.tone==3 and 70 or 0)g.w=bw(K(ap-185-g.circ*0.0135));if g.w>=0 then h.cash=h.cash+g.w else am(-g.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+g.w end
if q(u()/7)%8==0 then local k=g.cr>=60 and 2 or g.cr<25 and-1 or 1;for I in pairs(ah.fame)do if k<0 or ah.getFame(I)<60 then ah.addFame(I,k)end end end
if w(1000)<=(g.tone==2 and 14 or g.tone==1 and 4 or 2)and not _.q[1]then f.suit(g)end
end
end,
[12]=function(v,b,f,a,l,as,am,K,aR,ag)
return function()local A=l.S(a.hero);local x=A and l.Cities()[A]if not x or x.ghost or(x.class or 1)<2 then a.err=b(false,'Everybody here knows all the news already, and sooner.');return false end
if aR(f.PAPER)then return false end
return v.tx(function()am(f.PAPER);local cU=K(f.readers(A));f.s.p={c=A,reach=cU,circ=K(cU*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}as(b(false,'The newspaper'),b(false,'The first issue came out with a misprint in its own name. Collectors bought it up.'))
if a.Past then a.Past.add(b(false,'Founded a great newspaper in ')..ag(A)..'.')end;return true
end)end
end,
[13]=function(v,b,f,a,as)
return function(aS,ac)
local e,h,k=f.s,a.person,0
if aS=='b'and e.b then k=f.bankValue(e.b)elseif aS=='p'and e.p then k=f.paperValue(e.p)elseif aS=='r'then local i=f.find(ac);if not i then return false end;k=f.railValue(i)else return false end
return v.tx(function()h.cash=h.cash+k;if aS=='b'then e.b=nil elseif aS=='p'then e.p=nil else local i,d=f.find(ac);if i.p>=100 then e.old=e.old or{};e.old[#e.old+1]=i.path end;table.remove(e.r,d)end
f.cache=nil;as(b(false,'Big stakes'),b(false,'Sold for ')..a.dollars(k)..'.');return true
end)end
end,
[14]=function(b,f,a,q,u,ag)
return function()local e,h=f.s,a.person
a.header(b(false,'Big stakes'),b(false,'in your wallet ')..a.money(h.cash))local c=a.wrap(b(false,'Here one may become the first person in the land, or be left with one shoe.'),76,444,23)+8
local function b2(x,r,a3)a.card(8,c,464,74,a3);a.bold(20,c+8,x,430,20);a.text(20,c+40,r,430,17);c=c+80 end
local p,g=e.b,e.p
b2(b(false,'The bank')..(p and' · '..ag(p.c)or''),p and b(false,'capital ')..a.money(p.cap)..b(false,' · deposits ')..a.money(p.dep)..b(false,' · week ')..a.money(p.w)or b(false,'from ')..a.dollars(f.BANK)..b(false,' · other people\'s money and nerves'),function()a.screen='mg_bank'end)
b2(b(false,'The newspaper')..(g and' · '..ag(g.c)or''),g and b(false,'circulation ')..a.num(g.circ)..b(false,' · week ')..a.money(g.w)or a.dollars(f.PAPER)..b(false,' · little money, a lot of power'),function()f.say=nil;a.screen='mg_paper'end)
for V,i in ipairs(e.r)do b2(f.line(i),i.p<100 and b(false,'being built, ready ')..q(i.p)..'%'..(i.dry and b(false,' · no money')or'')or i.stop and i.stop>u()and b(false,'the trains stand still')or b(false,'track ')..i.q..b(false,'/10 · week ')..a.money(i.w),function()f.id=i.id;a.screen='mg_line'end)end
if#e.r<4 then a.btn(8,c+2,464,54,b(false,'Lay or buy a railway'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[15]=function(v,b,bV,f,n,a,aL,aN,ag)
return function()local p,h=f.s.b,a.person
a.header(b(false,'The bank'),p and ag(p.c)or b(false,'it takes money and a name'))
if not p then
local c=a.wrap(b(false,'People bring money and you lend it out at a higher price. While they trust you there is no better business. When they stop, they all come on the same day.'),84,444,26)+12
c=a.wrap(b(false,'The more greedily you lend, the bigger the profit and the less is left in the vault.'),c,444,26)+16
a.btn(8,c,464,60,b(false,'Open a bank · ')..a.dollars(f.BANK),aL(b(false,'Open a bank?'),b(false,'Of this ')..a.dollars(f.CHARTER)..b(false,' goes on the building, the seals and the chandelier. The rest becomes the capital.'),f.openBank,b(false,'Open')))
a.bottom(a.go('mogul'));return
end
local c=78
local function Y(s,U)a.text(16,c,s,270,18);a.bold(290,c,U,176,18);c=c+27 end
Y(b(false,'Your capital'),a.dollars(p.cap));Y(b(false,'People\'s deposits'),a.dollars(p.dep));Y(b(false,'Lent out'),a.dollars(f.loans(p)));Y(b(false,'In the vault'),a.dollars(f.vault(p)));Y(b(false,'Profit last week'),a.dollars(p.w))
aN(c,b(false,'Trust'),p.tr,100);c=c+32
a.text(16,c,b(false,'How to lend:'),440,18);c=c+26
for d=1,3 do local r=8+(d-1)*157;a.btn(r,c,150,48,n(bV[d][1]),function()v.tx(function()p.lv=d;return true end)end);if p.lv==d then a.box(r+3,c+3,144,42);a.box(r+4,c+4,142,40)end end
c=c+56
local G=p.cap>=400000 and 100000 or p.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b(false,'Put in ')..a.money(G),function()f.move(G)end);a.btn(244,c,228,48,b(false,'Take out ')..a.money(G),function()f.move(-G)end);c=c+56
c=a.wrap((p.own or 0)>0 and b(false,'You have taken of other people\'s money ')..a.dollars(p.own)..b(false,'. Only you and the cashier know.')or b(false,'One can also take from the vault without papers. If the bank fails, you answer for all of it.'),c,444,21,2)+6
a.btn(8,c,228,48,b(false,'From the vault ')..a.money(G),function()f.borrow(G)end);a.btn(244,c,228,48,b(false,'Give back'),function()f.borrow(-G)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b(false,'Sell the bank · ')..a.dollars(f.bankValue(p)),aL(b(false,'Sell the bank?'),b(false,'The depositors will sigh with relief. Perhaps you will too.'),function()f.sell('b');a.screen='mogul'end,b(false,'Sell')))end
a.bottom(a.go('mogul'))end
end,
[16]=function(b,f,a,l,aL,t,aZ,ag)
return function()local A=l.S(a.hero)a.header(b(false,'The railway'),A and not l.Cities()[A].ghost and b(false,'from ')..ag(A)or'')local O=f.routes()if not O[1]then a.wrap(b(false,'From here the rails have nowhere to go: you need a living town with a road to its neighbours.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b(false,'The rails follow the road. The work takes weeks and eats money every week. The engineer guesses the income, and he is an optimist.'),78,444,22)+8
for V,g in ipairs(O)do
a.card(8,c,464,84,aL((g.old and b(false,'Buy the line: ')or b(false,'Build a line: '))..ag(g.b)..'?',g.old and b(false,'A working line, track 7 of 10. The whole sum at once: ')..a.dollars(g.cost)..'.'or b(false,'One fifth now, the rest week by week. If the money runs out, the work stops. In all ')..a.dollars(g.cost)..'.',function()if f.lay(g)then a.screen='mogul'end end,g.old and b(false,'Buy')or b(false,'Build')))
a.bold(20,c+8,ag(g.b)..' · '..a.money(g.cost),430,20)local i={a=A,b=g.b,full=g.full,cost=g.cost,q=10,fare=0};local s,F=f.take(i)a.text(20,c+34,(g.old and b(false,'buy a working line')or b(false,'new, weeks ').. 10+4*(#g.path-1))..b(false,' · sections ')..#g.path-1,430,17)
a.text(20,c+57,b(false,'the engineer promises a week ')..a.money(aZ(t(0,s-F)*1.12))..b(false,' before tax'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[17]=function(v,da,b,f,n,a,aL,aN,q,u,am,K,aR)
return function()local i=f.find(f.id);if not i then a.screen='mogul';return end
a.header(b(false,'The railway'),f.line(i))local c=82
local function Y(s,U)a.text(16,c,s,270,18);a.bold(290,c,U,176,18);c=c+29 end
Y(b(false,'Put in'),a.dollars(i.paid or i.cost))if i.p<100 then
Y(b(false,'Building, a week'),a.dollars(K(i.cost*0.8/i.weeks)));aN(c,b(false,'Ready'),i.p,100,q(i.p)..'%');c=c+36
c=a.wrap(i.dry and b(false,'There is no money. The workers sit on the sleepers and play dominoes.')or i.stop and i.stop>u()and b(false,'The work stands still for days: ')..i.stop-u()or b(false,'The rails go on. The money leaves your wallet by itself.'),c,444,25)+12
else
Y(b(false,'Profit last week'),a.dollars(i.w));Y(b(false,'State of the track'),i.q..'/10')if i.stop and i.stop>u()then Y(b(false,'Trains stand still, days'),tostring(i.stop-u()))end
c=a.wrap(i.q<=6 and b(false,'The rails are old. This is how crashes happen.')or b(false,'The track holds. An old track is dangerous: repair it in time.'),c,444,23)+8
a.text(16,c,b(false,'Tickets:'),440,18);c=c+26
for d=-1,1 do local r=8+(d+1)*157;a.btn(r,c,150,48,n(da[d][1]),function()v.tx(function()i.fare=d;return true end)end);if(i.fare or 0)==d then a.box(r+3,c+3,144,42);a.box(r+4,c+4,142,40)end end
c=c+60
if i.q<10 then a.btn(8,c,464,52,b(false,'Relay the track · ')..a.dollars(f.railFix(i)),function()local k=f.railFix(i);if not aR(k)then v.tx(function()am(k);i.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(i.p<100 and b(false,'Give up and sell · ')or b(false,'Sell the line · '))..a.dollars(f.railValue(i)),aL(b(false,'Sell?'),f.line(i)..b(false,'. You will get ')..a.dollars(f.railValue(i))..'.',function()f.sell('r',i.id);a.screen='mogul'end,b(false,'Sell')))
a.bottom(a.go('mogul'))end
end,
[18]=function(v,b,f,n,dj,a,aL,aN,t,u,ag)
return function()local g=f.s.p
a.header(b(false,'The newspaper'),g and ag(g.c)or b(false,'the fourth estate at your expense'))if not g then
local c=a.wrap(b(false,'A great newspaper for the whole country. It brings little money, but it makes mayors, sinks rivals and shields your bank. And any word may land you in court.'),84,444,26)+16
a.btn(8,c,464,60,b(false,'Found a newspaper · ')..a.dollars(f.PAPER),aL(b(false,'Found a newspaper?'),b(false,'Presses, paper and an editor who never sleeps. The first months will lose money.'),f.openPaper,b(false,'Found')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b(false,'Circulation ')..a.num(g.circ)..b(false,' · last week ')..a.dollars(g.w),448,19)aN(104,b(false,'Credit'),g.cr,100)for d=1,3 do local r=8+(d-1)*157;a.btn(r,136,150,46,n(dj[d][1]),function()v.tx(function()g.tone=d;return true end)end);if g.tone==d then a.box(r+3,139,144,40);a.box(r+4,140,142,38)end end
local c=a.wrap(f.say or g.tone==1 and b(false,'An honest paper is trusted more and more, and read too. But not at once.')or g.tone==2 and b(false,'Shouting sells at once, while trust melts. And the court calls more often.')or b(false,'The authorities are pleased and pay a little extra. The reader yawns.'),192,444,22,4)+6
c=t(c,262)local ad=14-(u()-(g.d or-99))if ad>0 then a.text(16,c,b(false,'The next campaign in days: ')..ad,448,19);c=c+36
else for j,m in ipairs(f.DO)do
local eg=not m[5]or m[5]()a.btn(8,c,464,50,'',function()f.act(j)end);a.bold(18,c+5,n(m[1]),440,18);a.text(18,c+27,eg and b(false,'2 hours · odds ')..m[2](g)..'%'or n(m[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b(false,'Sell the newspaper · ')..a.dollars(f.paperValue(g)),aL(b(false,'Sell the newspaper?'),b(false,'The new owner already knows what to write about the old one.'),function()f.sell('p');a.screen='mogul'end,b(false,'Sell')))
a.bottom(function()f.say=nil;a.screen='mogul'end)end
end,
[19]=function(v,b,aA,Z,a,l,T,cg,u)
return function(j)local m,o,h=Z.DO[j],Z.e,a.person
if not m or not Z.ready()or j==6 and not o.me then return false end
if(aA.prisonDays or 0)>0 then a.err=b(false,'From here you can only wait for a visit.');return false end
if m[2]and not T()then a.err=b(false,'You have to be there: ')..l.title(l.Cities()[o.c])..'.';return false end
local k=m[3]and m[3]()or 0
if cg(h,k)then return false end
return v.tx(function()local e,a_=m[4](h,o,k)if not e then a.err=a_;return false end
if not a.Week.spend(120)then return false end
h.cash=h.cash-k;o.did=u();Z.say=e
a.log(b(false,'A friend'),Z.name(j)..'. '..e);return true
end)end
end,
[20]=function(b,Z,a,l,q,T,dG,t,cf,u)
return function()local o=Z.e;if not o then a.screen='deals';return end
a.header(b(false,'Friend'),cf(o))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=o.n,cid=o.c,fem=o.f,age=(o.end_ or a.year)-o.by},o.cl>=70 and 1 or o.cl<25 and 2 or nil)a.bold(136,74,o.n,330,22)
local aU=Z.title(o):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(aU..', '..(o.end_ or a.year)-o.by..b(false,' y'),136,102,330,21,1)a.text(136,126,b(false,'Lives in ')..l.title(l.Cities()[o.c])..(o.wed and b(false,' · married in ')..o.wed or''),332,17)
a.text(136,150,b(false,'Friendship ')..o.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,q(o.cl*3.14),12)local c=204
if Z.say then c=a.wrap(Z.say,c,444,23,4)+6
else for d=#o.hist,t(1,#o.hist-3),-1 do a.bold(16,c,tostring(o.hist[d][1]),56,17);a.text(78,c,o.hist[d][2],384,17);c=c+23 end end
c=t(c+6,306)local function b1()Z.say=nil;a.screen='deals'end
if o.st then a.wrap(o.st=='dead'and b(false,'Your friend is gone. The stories remain, and now you are the one to tell them.')or b(false,'You have not met for a long time. Perhaps a postcard will come yet.'),c,444,25);a.bottom(b1);return end
if o.me or o.owe then a.text(16,c,o.me and b(false,'You owe ')..a.dollars(o.me)or b(false,'You are owed ')..a.dollars(o.owe),448,18);c=c+26 end
if not Z.ready()then a.text(16,c,b(false,'You will meet again in days: ').. 14-u()+o.did,448,18);a.bottom(b1);return end
for j,m in ipairs(Z.DO)do if j<6 or o.me then
local e=m[2]and not T()and b(false,'only in person')or j==4 and b(false,'can give ')..a.dollars(dG())..b(false,' for a year')or m[3]and a.dollars(m[3]())or b(false,'2 hours')if m[2]and not T()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()Z.doit(j)end)end
a.bold(18,c+5,Z.name(j),444,18);a.text(18,c+27,e,444,16);c=c+55
end end
a.bottom(b1)end
end,
[21]=function(b,f,a)
return function()a.header(b(false,'Character'),b(false,'what life has made of you'))
local O=f.lines()local c=a.wrap(O[1]and b(false,'Traits come by themselves, out of what you have lived. One person has room for five.')or b(false,'So far you are a blank sheet. Years of poverty, roads, prison, kindness and other people\'s purses will leave their mark.'),84,444,24)+12
for V,g in ipairs(O)do
a.card(8,c,464,92);a.bold(20,c+8,g[1],350,21);a.text(400,c+10,tostring(g[3]),60,17);a.wrapAt(g[2],20,c+38,436,21,2);c=c+98
end
a.bottom(a.go('self'))end
end,
[22]=function(db,cn,b,de,n,a,dk,dl,q,t,E)
return function()local e,h=db.s,a.person
local bQ=a.Family.surname(h.name,false)a.header(b(false,'The house of ')..bQ,b(false,'generation ')..#e.heads+1)a.text(16,78,b(false,'Honour of the name ')..e.hon,230,18);a.box(250,82,214,12);local H=q(dl(e.hon)*1.07);a.ink(e.hon>=0 and 357 or 357-H,82,t(1,H),12)
local c=106
if e.relic then a.text(16,c,b(false,'From the drawer: ')..n(de[e.relic][1]),448,18);c=c+26 end
if e.will then c=a.wrap(n(dk[e.will.k])..(e.will.k=='rich'and a.dollars(e.will.n)or'')..b(false,', by ')..e.will.by..b(false,''),c,444,23,2)+4 end
local O=e.heads
local s,p=a.pager(644,#O,4)for j=s,p do
local g=O[#O+1-j]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=g.n,cid=1,fem=g.f,age=E(70,g.d-g.b)})a.bold(122,c+10,g.n,340,20);a.text(122,c+38,g.b..'–'..g.d..' · '..n(cn[g.k]or cn.plain),340,18)
if g.w then a.wrapAt('«'..g.w..'»',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[23]=function(v,ae,b,aA,f,n,a,l,w,E,u)
return function()local e,h=f.s,a.person
if not e.k or e.fin or e.n>=3 or u()-(e.did or-99)<28 then return false end
if(aA.prisonDays or 0)>0 or not l.S(a.hero)then a.err=b(false,'You need to be in a town for this.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()e.did=u()if ae.try(e.k=='med'and 5 or e.k=='doc'and 4 or 6,10)then e.q=E(100,e.q+8);e.next=E(e.next,u()+10+w(20));f.say=b(false,'You found a thread. Something will come up within days.')else e.next=e.next-40;f.say=n(({{false,'They smiled and said nothing. People smile like that when they know.'},{false,'Half a day of talks; one was useful, and it was about the weather.'},{false,'Nothing. But now they look at you with interest too.'}})[w(3)])end
return true
end)end
end,
[24]=function(c8,b,W,f,_,n,a,q,E,u)
return function()local e=f.s;if not e.k then a.screen='deals';return end
local g=W[e.k]a.header(b(false,'A secret'),n(g[1]))local c=a.wrap(n(g[2]),84,444,27)+14
a.text(16,c,b(false,'Clues found: ')..E(3,e.n)..b(false,' of 3'),448,19);c=c+30
a.text(16,c,b(false,'Understood'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,q(260*(e.q or 0)/100),9);c=c+40
for j=1,E(3,e.n)do a.ink(18,c+8,7,7);c=a.wrapAt(n(_.defs['sq_'..e.k..j].t),38,c,420,24,1)+6 end
if e.fin then a.wrap(n(c8[e.fin]),c+8,444,26)
else
if f.say then c=a.wrap(f.say,c+8,444,24,4)+8 end
local ad=28-(u()-(e.did or-99))if e.n<3 then if ad>0 then a.text(16,c+8,b(false,'You can search again in days: ')..ad,448,18)else a.btn(8,c+8,464,58,n(g[3])..b(false,' · 2 hours'),function()f.search()end)end
else a.wrap(b(false,'One last step is left. It will come by itself.'),c+8,444,25)end
end
a.bottom(function()f.say=nil;a.screen='self'end)end
end,
[25]=function(a)
return function(H)local h=a.person
if H.k=='rich'then return h.cash>=3000 or#a.Items.allProps()>0 and h.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif H.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif H.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(h.traits and h.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[26]=function(b,f,ah,bY,n,a,l,D,bs,w,q,ax)
return function(cY)local e,m,h=f.s,bs(),a.person;if not m then return''end
local g=e.q+w(17)-9
e.fin=g>=80 and 3 or g>=48 and 2 or 1
local aj=({4,18,40})[e.fin]for I,x in ipairs(l.Cities())do if not x.ghost and x.country==l.C(a.hero)then ah.addFame(I,cY==1 and q(aj/4)or I==l.S(a.hero)and aj or q(aj/2))end end
e.inc=({1,10,35})[e.fin]+q(ax(m)/8)*e.fin;e.left=({40,250,700})[e.fin]
h.mood=D((h.mood or 60)+({-8,15,35})[e.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[e.fin])end
if a.Clan and e.fin>=2 then a.Clan.s.m.opus=n(m.t)end
a.Past.add((e.fin==3 and b(false,'A life\'s work, a triumph: ')or e.fin==2 and b(false,'A life\'s work completed: ')or b(false,'A life\'s work, a modest one: '))..n(m.t)..'.',true)
return n(bY[m.id][e.fin])..(cY==1 and b(false,' They are still looking for the author. You are looking along with everybody.')or'')end
end,
[27]=function(v,b,W,f,a1,n,a,q,u,ax)
return function(j)local m=W[j];if f.s.k and not f.s.fin then return false end
if ax(m)<a1 then a.err=b(false,'Learn the craft first. You need ')..a1..b(false,' of 100, you have ')..ax(m)..'.';return false end
return v.tx(function()local R=f.s;f.s={k=j,st=1,pr=0,q=38+q(ax(m)/8),since=u(),inc=R.inc,left=R.left};a.log(b(false,'A life\'s work'),n(m.t)..'. '..n(m.s[1])..'.');a.Past.add(b(false,'A life\'s work begun: ')..n(m.t)..'.');return true end)
end
end,
[28]=function(v,ae,b,aA,f,a,bs,w,q,E,u,dS,dU,ax,bk)
return function(av)local e,m,h=f.s,bs(),a.person
if not dU()or(aA.prisonDays or 0)>0 then return false end
if av==3 then
local k=f.fee();if ae.need(h,k)or not a.Week.spend(60)then return false end
return v.tx(function()h.cash=h.cash-k;e.did=u();local g=e.q;f.say=(g>=70 and b(false,'The expert was silent for five minutes and asked for water. ')or g>=48 and b(false,'The expert said: "It lives." And showed where it hurts. ')or b(false,'The expert praised the weather. Then honestly said the rest. '))..b(false,'You mended what you could. The quality now is ')..E(100,g+4)..'/100.';dS(4);return true end)
end
if h.energy<20 then a.err=b(false,'You need at least 20 energy.');return false end
if not a.Week.spend(av==1 and 180 or 120)then return false end
return v.tx(function()h.energy=h.energy-(av==1 and 12 or 14);local bO=ax(m)if av==1 then local cG=w(100)<=35+q(bO/2)+a.Odds.s(6)*2;bk(5+q(bO/34),cG and 2 or 0);f.say=cG and b(false,'Today everything fell into place by itself. One writes such days down.')or b(false,'Slow. But there will be nothing to redo.')
else local a9=w(100)<=62-q(bO/3);bk(10+q(bO/25),a9 and-2 or 0);f.say=a9 and b(false,'Fast. At one point you closed your eyes.')or b(false,'Fast, and it hardly shows.')end
return true
end)
end
end,
[29]=function(z,b,W,f,a1,n,a,ax)
return function()a.header(b(false,'A life\'s work'),b(false,'one, but your own'))local c=a.wrap(b(false,'Five steps, several years, your own hands. You need 35 of 100 in the craft. The thing will remain when you are gone.'),76,444,22)+8
for j,m in ipairs(W)do
local k=ax(m)if k>=a1 then a.btn(8,c,464,84,'',function()a.confirm(n(m.t)..'?',n(m.x),function()f.start(j)end,b(false,'Begin'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,n(m.t),444,19);a.wrapAt(n(m.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(z.craftName(m.c[1]))..b(false,' or ')..a.lower(z.craftName(m.c[2]))..': '..k..' / '..a1,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[30]=function(v,b,f,bY,n,a,D,bs,q,t,u,aI)
return function()local e,m=f.s,bs();if not m then return aI()end
a.header(b(false,'A life\'s work'),n(m.t))local c=a.wrap(n(m.x),80,444,25)+8
for j=1,5 do a.box(16,c+4,14,14);if e.fin or j<e.st then a.ink(19,c+7,8,8)end;if j==e.st and not e.fin then a.bold(40,c,n(m.s[j]),420,19)else a.text(40,c,n(m.s[j]),420,19)end;c=c+28 end
c=c+6
if e.fin then
c=a.wrap(n(bY[m.id][e.fin]),c,444,26)+10
if(e.left or 0)>0 then c=a.wrap(b(false,'It brings a week ')..a.dollars(e.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b(false,'Begin another work'),function()f.s={inc=e.inc,left=e.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b(false,'Done'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,q(176*D(e.pr,0,100)/100),10);a.text(404,c,t(0,e.pr)..'%',66,18);c=c+30
if f.say then c=a.wrap(f.say,c,444,23,4)+8 end
local ad=7-(u()-(e.did or-99))
if e.turn then c=a.wrap(b(false,'The step is done. Something will happen within days.'),c,444,24)+8
elseif ad>0 then a.text(16,c,b(false,'Next time in days: ')..ad,448,18);c=c+32
else
for j,g in ipairs({{{false,'Work with care'},{false,'3 hours, energy -12 · slow but good'}},{{false,'Work fast'},{false,'2 hours, energy -14 · twice as fast, sometimes shoddy'}},{{false,'Show it to an expert'}}})do
a.btn(8,c,464,50,'',function()f.work(j)end);a.bold(18,c+5,n(g[1]),444,18);a.text(18,c+27,g[2]and n(g[2])or a.dollars(f.fee())..b(false,' · tells the truth and helps'),444,16);c=c+56
end
end
a.btn(8,c,464,46,e.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()v.tx(function()e.auto=not e.auto or nil;return true end)end)
a.bottom(function()f.say=nil;a.screen='self'end)end
end,
[31]=function(b,W,f,ah,Q,n,a,l)
return function(bz)local e=f.s;local m=W[e.k];e.st=bz and 2 or 1
if bz then
local G=f.stars();local dM=not G[m.id];G[m.id]=(G[m.id]or 0)+1;Q.keep('dares',G);if dM and a.Odds then a.Odds.xp(60)end
a.Past.add(b(false,'A challenge met: ')..n(m.t)..'.',true);a.log(b(false,'A challenge'),n(m.t)..b(false,': the star is yours, for ever.'));ah.addFame(l.S(a.hero)or 1,8)
else a.log(b(false,'A challenge'),n(m.t)..b(false,': it did not work out. Life goes on without an audience.'))end
end
end,
[32]=function(b,W,f,n,a,ci)
return function()local e,G=f.s,f.stars();local k=0;for V,m in ipairs(W)do if G[m.id]then k=k+1 end end
a.header(b(false,'Challenges'),b(false,'stars ')..k..b(false,' of ')..#W)
local c=74
if e.k then local m=W[e.k]c=a.wrap((e.st==2 and b(false,'Met: ')or e.st==1 and b(false,'Lost: ')or b(false,'You have taken: '))..n(m.t)..'. '..n(m.x),c,444,23)+6
else c=a.wrap(f.open()and b(false,'One for a life, to be taken in the first three months. Stars stay for ever.')or b(false,'A challenge is taken in the first three months of a new life.'),c,444,23)+6 end
for j,m in ipairs(W)do
local aO=f.open()if aO then a.btn(8,c,464,52,'',function()a.confirm(n(m.t)..'?',n(m.x),function()f.take(j)end,b(false,'I take it'))end)else a.card(8,c,464,52)end
ci(30,c+26,13,G[m.id]);a.bold(54,c+5,n(m.t),400,18);a.text(54,c+28,n(m.x),408,15);c=c+56
end
a.bottom(a.go(f.open()and'deals'or'self'))end
end,
[33]=function(z,f,a,D,q,t,E)
return function()local h,k=a.person,0
local X=a.Clan and a.Clan.s.m or{}
local function au(r)k=k+r end
au(E(20,q(z.age(h)/4)));au(E(15,q(math.log(t(1,X.top or h.cash))*1.3)));au(E(12,q((X.fame or 0)/8)));au(X.opus and 10 or 0);au(X.mayor and 8 or 0)au(E(9,#a.Family.kids*3));au(a.Family.p and a.Family.p.st>=2 and 5 or 0);au(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local a7=a.Dream;for V,g in ipairs(a7 and a7.past or{})do au((g[2]or 0)*2)end;if a7 and a7.s and a7.s.st then au(a7.s.st*2)end
if f.s.st==2 then au(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then au(4)end
au(-E(15,q((X.cell or 0)/26)))return D(k,1,100)end
end,
[34]=function(b,n,a)
return function()local aw={}if a.Dream and a.Dream.s and not a.Dream.s.st then aw[#aw+1]=b(false,'the dream "')..a.Dream.title()..b(false,'"')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then aw[#aw+1]=b(false,'"')..n(a.Opus.LIST[a.Opus.s.k].t)..b(false,'", step ')..a.Opus.s.st..b(false,' of 5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then aw[#aw+1]=b(false,'one secret')end
if a.Pal and a.Pal.e and a.Pal.e.me then aw[#aw+1]=b(false,'a debt to a friend, ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then aw[#aw+1]=b(false,'an unread letter to oneself')end
return aw
end
end,
[35]=function(dc,z,b,W,aA,f,ar,df,n,a,l,q,t,ci,d7)
return function()local h=a.person;if not h then a.screen='start';return end
local cH=a.Clan and a.Clan.hall()or{};local bv=cH[#cH];local d=bv and bv.n==h.name and bv.k or'plain'local dX=(h.birthY or 1900)*7+a.year
a.bold(16,8,b(false,'THE EVENING SHEET'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,l.shortPlace(a.hero)..' · '..a.year..b(false,' · price: one tear'),448,16,true)a.line(10,73,470,73)a.bold(16,84,n(dc[d][dX%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);z.portrait(20,c+5,h,1.38)
a.bold(180,c,h.name,286,22);a.text(180,c+30,z.birthYear(h)..'–'..a.year,286,19)a.wrapAt((aA.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b(false,'Came to say goodbye: ')..ar.came()..b(false,'.'),180,c+130,284,22,1)
c=304
c=a.wrap(n(df[d]),c,448,22,3)+4
local o=a.Pal and a.Pal.alive()and a.Pal.e
if o and o.cl>=40 then c=a.wrap(b(false,'"We met in a silly way and lived in a good one," says the friend, ')..o.n..'.',c,448,22,3)+4 end
local L=a.Foe and a.Foe.e
if L and not L.st and L.h>=30 then c=a.wrap(b(false,'"Whom shall I quarrel with now?" says the enemy, ')..L.n..'.',c,448,22,2)+4 end
local aj={}for j=2,#a.Past.life do local g=a.Past.life[j];if g[4]then aj[#aj+1]=g end end
for j=t(1,#aj-q((506-c)/46)),#aj do if c<520 then a.bold(16,c,tostring(aj[j][2]),54,17);c=a.wrapAt(aj[j][3],74,c,390,20,2)+3 end end
local aK=d7()if aK[1]and c<530 then c=a.wrap(b(false,'Left undone: ')..table.concat(aK,', ')..'.',c+2,448,21,2)+4 end
local k=ar.score()a.line(10,584,470,584);a.bold(16,594,ar.verdict(k),350,22);a.bold(376,590,k..'/100',90,28)for j=0,4 do ci(34+j*40,644,15,k>=10+j*18)end
if f.s.k then a.text(230,634,n(W[f.s.k].t)..(f.s.st==2 and b(false,': met')or b(false,': no')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[36]=function(f,ar,bZ,aJ)
return function(aB,H)local e,m=f.s,aJ();if not m then return 50 end
local g=bZ[H];local cc=e.crew[g[2]];local af={{k=g[3],w=2},{cc and(cc.s-5)*3 or-18,cc and{false,'the right person'}or{false,'nobody to do it'}},{(e.sc or 0)/7,{false,'scouting'}},{e.plan[aB]==H and 6 or-6,e.plan[aB]==H and{false,'as planned'}or{false,'off the cuff'}},
{-(e.al or 0)*9,{false,'alarm'}},{(aB*7+H*5+(e.seed or 0))%3*8-8,{false,'the place itself'}}}return ar.calc(m.base,af,8,90)end
end,
[37]=function(b,W,f,ar,n,a,l,w,q,E,u,aJ)
return function(h,aX,dF)local e=f.s;local k=0;for V in pairs(e.crew)do k=k+1 end
local d={4,3,1,2};local o;for V,i in ipairs(d)do o=o or e.crew[i]end
a.Past.add(b(false,'The great heist: ')..n((aJ()or W[1]).t)..'. '..a.dollars(aX)..'.',true)local G=a.Street and a.Street.get();if G then G.jobs=(G.jobs or 0)+3;G.rep=E(100,(G.rep or 0)+20);local a2=l.C(a.hero);if a2 then G.heat[a2]=E(100,(G.heat[a2]or 0)+35)end end
h.cash=h.cash+aX;ar.xp(60);f.s.n=(e.n or 0)+1;local dn=e.al or 0;f.close(true)f.s.due=o and{k=dF or(dn>=1 and w(2)==1 and'he_cop'or w(2)==1 and'he_back'or'he_loud'),d=u()+60+w(200),n=o.n,f=o.f,v=q(aX*0.12)}or nil
end
end,
[38]=function(v,b,W,aA,f,n,a,l,w,u,aF)
return function(d)local m,I=W[d],l.S(a.hero);if not I or(aA.prisonDays or 0)>0 or not f.able()or f.s.k then return false end
if d>=3 and aF(I)<3 or d==2 and aF(I)<2 then a.err=b(false,'A town this small has none. You need a bigger one.');return false end
return v.tx(function()local e=f.s;e.k,e.cid,e.crew,e.plan,e.sc,e.cut,e.al,e.won,e.seed,e.since=d,I,{},{},0,40,0,0,w(97),u();f.cand=nil;a.log(b(false,'Big work'),n(m.t));return true end)
end
end,
[39]=function(v,b,f,ar,bB,n,a,D,w,q,T,t,u)
return function(i)local e=f.s;if not T()or e.crew[i]or(e.ask and e.ask[i]and u()-e.ask[i]<3)or not a.Week.spend(60)then if e.ask and e.ask[i]and not a.err then a.err=b(false,'Nobody new yet. Ask in a couple of days.')end;return false end
return v.tx(function()e.ask=e.ask or{};e.ask[i]=u()local k,L=a.Foe.somebody(nil,w(2)==1);local ea=6+w(16);local G=a.Street and a.Street.get().rep or 0
local ax=D(w(7)+q((e.cut or 40)/18)+(G>=40 and 1 or 0),1,10)if(e.cut or 40)/4+ar.s(5)<ea then f.say=k..b(false,': "For a share like that I would rather work honestly." And the door closed.')
else e.low=t(e.low or 10,e.cut or 40);e.crew[i]={n=k,f=L and true or false,s=ax,q=w(#bB)};f.say=k..b(false,' is in. ')..(ax>=8 and b(false,'People like that are spoken of in whispers. ')or ax>=5 and b(false,'Knows the trade. ')or b(false,'But is very keen. '))..b(false,'A habit: ')..n(bB[e.crew[i].q][1])..'.'end
return true
end)end
end,
[40]=function(v,b,f,ar,n,a,l,w,q,T,t,E,u)
return function()local e=f.s;if not T()then return false end
if u()-(e.sd or-9)<4 then a.err=b(false,'Do not show yourself there every day. Wait three days or so.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()e.sd=u()if w(100)<=78+ar.s(6)*2-q((e.sc or 0)/5)then e.sc=E(100,(e.sc or 0)+9+ar.s(6)+w(6));f.say=n(({{false,'Now you know when the watchman yawns. At 2:10 and at 3:40.'},{false,'You bought a postcard of the place and marked the windows on it.'},{false,'The watchman is called Clem; he has a bad back and a kind wife.'}})[w(3)])
else e.sc=t(0,(e.sc or 0)-6);local G=a.Street and a.Street.get();local a2=l.C(a.hero);if G and a2 then G.heat[a2]=E(100,(G.heat[a2]or 0)+5)end;f.say=b(false,'You were noticed. You had to buy a ticket and admire the ceiling.')end
return true
end)end
end,
[41]=function(v,ae,b,f,a,T,aJ)
return function()local e,m,h=f.s,aJ(),a.person;if not m or not T()then return false end
if not f.ready()then a.err=b(false,'You need at least three people and a plan for every step.');return false end
if h.energy<35 then a.err=b(false,'Sleep first: you need 35 energy.');return false end
if ae.need(h,m.gear)or not a.Week.spend(240)then return false end
return v.tx(function()h.cash=h.cash-m.gear;e.act,e.al,e.won,e.keep,e.hero=1,0,0,nil,nil;return f.next('he_'..m.id.. 1)end)end
end,
[42]=function(b,W,f,n,a)
return function()a.header(b(false,'Big work'),b(false,'once in five years, no more often'))local c=a.wrap(f.able()and b(false,'Pick a cross on the map. Then people, scouting and a plan. If you are caught: ')..b(false,'three to eight years in prison.')or b(false,'The town has not cooled down yet. The next job is possible in a few years.'),80,444,24)+10
for j,m in ipairs(W)do
if f.able()then a.btn(8,c,464,118,'',function()if f.start(j)then f.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,n(m.t),440,22);a.wrapAt(n(m.x),20,c+38,440,22,2);a.text(20,c+90,b(false,'Up to ')..a.dollars(m.loot)..b(false,' · gear ')..a.dollars(m.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[43]=function(b,f,bB,a8,n,a,l,bZ,dr,q,aJ)
return function()local e,m=f.s,aJ();if not m then return dr()end
a.header(n(m.t),l.title(l.Cities()[e.cid]))local c=72
for i=1,4 do
local o=e.crew[i];a.card(8,c,464,62)if o then a.Face.who(12,c+3,0.49,{name=o.n,cid=e.cid,fem=o.f});a.bold(78,c+4,o.n,290,18);a.text(78,c+41,n(bB[o.q][1]),290,14);a.text(78,c+24,a.lower(n(a8[i]))..' · '..(o.s>=8 and b(false,'a master')or o.s>=5 and b(false,'capable')or b(false,'a beginner')),290,15);a.btn(374,c+8,90,46,b(false,'Drop'),function()f.fire(i)end)
else a.bold(20,c+7,n(a8[i]),270,19);a.text(20,c+32,b(false,'nobody yet'),270,16);a.btn(300,c+8,164,46,b(false,'Look · 1 h'),function()f.hire(i)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()f.cut(-5)end);a.text(76,c+12,b(false,'The crew is promised ')..(e.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()f.cut(5)end);c=c+50
for j=1,3 do
local H=e.plan[j];a.btn(8,c,464,44,'',function()f.way(j)end);a.text(18,c+12,j..'. '..n(m.a[j])..': '..(H and n(bZ[H][1])or b(false,'how?')),290,19)if H and(e.sc or 0)>=j*25 then local k=f.chance(j,H);a.text(310,c+13,k>=70 and b(false,'safe')or k>=50 and b(false,'fair')or k>=34 and b(false,'risky')or b(false,'madness'),152,18,true)elseif H then a.text(310,c+13,b(false,'scout it first'),152,16,true)end
c=c+46
end
a.text(16,c+2,b(false,'Scouted'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,q(290*(e.sc or 0)/100),9);c=c+25
if f.say then a.wrapAt(f.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b(false,'Scout · 2 h'),function()f.scout()end)
a.btn(244,c,228,46,b(false,'Go · ')..a.dollars(m.gear),function()a.confirm(b(false,'Tonight?'),b(false,'There will be no way back. Gear: ')..a.dollars(m.gear)..'.',function()f.say=nil;f.go()end,b(false,'Go'))end)
a.btn(8,642,464,40,'',function()a.confirm(b(false,'Break up the crew?'),b(false,'The people will leave, and the plan will burn in an ashtray.'),function()f.close()end)end);a.text(8,652,b(false,'Give it up'),464,17,true)
a.bottom(function()f.say=nil;a.screen='deals'end)end
end,
[44]=function(bq,c6,b,f,a8,n,a,l,w,u)
return function(d,I)local e=f.s;local O={1,2,3,4,5,6}for j=6,2,-1 do local C=w(j);O[j],O[C]=O[C],O[j]end
e.at={O[1],O[2],O[3],O[4]};e.k,e.c,e.by,e.say=d,I or l.S(a.hero)or 1,u()+21,nil
local az={}for d6=1,200 do
e.who,e.cl,e.g={},{},w(5)
for j=1,5 do e.who[j]={a={w(2)-1,w(2)-1,w(2)-1,w(2)-1}}end
local S=e.who[e.g].a
local F={1,2,3,4};for j=4,2,-1 do local C=w(j);F[j],F[C]=F[C],F[j]end
for j=1,3 do e.cl[j]={F[j],S[F[j]]}end
local bI=w(2);e.cl[3+bI]={F[w(3)],0};e.cl[3+bI][2]=1-S[e.cl[3+bI][1]];e.cl[6-bI]={F[4],S[F[4]]}
local k,a4=0,0
for j=1,5 do if f.fits(j)then k=k+1 end;local cX=true;for C=1,3 do if e.who[j].a[F[C]]~=S[F[C]]then cX=false end end;if cX then a4=a4+1 end end
if k==1 and(a4==2 or d6>120 and a4<=2)then break end
end
for j=1,5 do
local k,L;for V=1,20 do k,L=a.Foe.somebody(nil,w(2)==1);if not az[k:match('%S+$')]then break end end
az[k:match('%S+$')]=1;local g=e.who[j];g.n,g.f,g.r,g.h=k,L and true or false,(d*3+j*2+w(2))%#a8+1,w(#c6)end
f.sel=nil;a.filter=1;a.log(b(false,'A mystery'),n(bq[d].t)..'.')end
end,
[45]=function(v,bq,b,f,ar,ah,_,n,a,l,w,T,E,u)
return function(j)local e,h=f.s,a.person;local g=e.k and e.who[j];if not g or not T()then return false end
return v.tx(function()local aT=bq[e.k];local bz=j==e.g;e.done[aT.id]=bz and 2 or 1;e.last=u()
if bz then
local k=20+l.Cities()[e.c].class*15+w(40);h.cash=h.cash+k;ah.addFame(e.c,12);ar.xp(30);h.mood=E(100,(h.mood or 60)+15);e.won=(e.won or 0)+1
e.fin=_.say(aT.e,g)..b(false,' They paid you ')..a.dollars(k)..'.';a.Past.add(b(false,'A mystery solved: ')..n(aT.t)..'.')
else
local S=e.who[e.g];ah.addFame(e.c,-8);h.stress=E(100,(h.stress or 0)+10)e.fin=_.say({false,'{n} weeps and shows an alibi: playing the tuba all night, the whole house heard it. '},g)..b(false,'A week later the real culprit confessed: ')..S.n..'. '..b(false,'People now ask you the time, and then check it.')
end
e.ft,e.k=aT.t,nil;return true
end)end
end,
[46]=function(bq,b,f,a8,n,a,l,t,u)
return function()local e=f.s
if not e.k then
if not e.fin then a.screen='deals';return end
a.header(b(false,'A mystery'),n(e.ft));a.wrap(e.fin,96,444,30);a.bottom(function()e.fin=nil;a.screen='deals'end);return
end
local aT=bq[e.k]a.header(n(aT.t),l.title(l.Cities()[e.c])..b(false,' · days left ')..t(0,e.by-u()))
a.wrap(n(aT.x),72,448,22,4);a.tabs({b(false,'People'),b(false,'Traces')})local c=210
if a.filter==1 then
for j,g in ipairs(e.who)do
local cP=g.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=g.n,cid=e.c,fem=g.f})a.bold(88,c+4,g.n,270,18);a.text(88,c+26,n(a8[g.r]),270,15)
local x={};for C=1,cP*2 do x[#x+1]=f.trait(g,C)end
a.wrapAt(x[1]and table.concat(x,', ')or b(false,'nothing is known yet'),88,c+44,274,18,2)if cP<2 then a.btn(370,c+3,98,38,b(false,'Ask'),function()f.talk(j)end)end
a.btn(370,c+42,98,38,g.no and b(false,'Restore')or b(false,'Rule out'),function()g.no=not g.no or nil end)
if g.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(g.n..'?',b(false,'You may say the name aloud only once. If you are wrong, it will be remembered.'),function()f.accuse(j)end,b(false,'Say it'))end,g.n)end
c=c+86
end
if e.say then a.wrapAt(e.say,14,c+2,452,20,2)else a.wrapAt(b(false,'A talk takes 30 minutes and tells you two things. Tap a person to accuse.'),14,c+2,452,20,2)end
else
for j=1,5 do
local I=e.cl[j];if I[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()f.look(j)end)end
a.bold(20,c+7,n(aT.p[j]),330,19);a.wrapAt(I[3]and f.clue(j)or b(false,'look into it · 45 minutes'),20,c+32,440,20,2);if j>3 then a.text(330,c+8,b(false,'a witness'),130,16)end;c=c+80
end
a.wrap(b(false,'Traces do not lie. One of the two witnesses is mistaken, but which?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[47]=function(b,W,f,dd,n,a)
return function()local d=f.no();local o=W[d];local g=W[d+1]
a.header(n(o.t),a.year..b(false,''))local c=a.wrap(n(dd[o.id][1]),84,444,26)+16
a.bold(16,c,b(false,'The rules of this time'),448,20);c=c+34
for V,i in ipairs(o.r)do a.ink(18,c+8,7,7);c=a.wrapAt(n(i),38,c,424,25,2)+8 end
local O=f.s.lend;if O then c=a.wrap(b(false,'Put into a wonder: ')..a.dollars(O.v)..b(false,'. No news yet.'),c+10,444,25)+6 end
c=c+12;for j=1,#W do local r=20+(j-1)*49;a.box(r,c,40,22);if j==d then a.ink(r+3,c+3,34,16)end;a.text(r-4,c+26,tostring(W[j].y),50,14)end
if g then a.wrap(b(false,'They say everything will soon change. They always say so.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[48]=function(v,ae,b,B,a,ak,dH,u)
return function()if B.s.nan then v.tx(function()B.s.nan=nil end);a.err=b(false,'The nanny left with her umbrella. The children went quiet, but not for long.');return true end
if not dH()then a.err=b(false,'A nanny is for children under twelve.');return false end
if ae.need(a.person,ak(B.PRICE.nan)*2)then return false end
local k=a.Foe.somebody(nil,true)v.tx(function()B.s.nan={n=k,d=u()}end)a.err=k..b(false,' came with an umbrella and at once lined everybody up. You too.');return true
end
end,
[49]=function(v,J,ae,b,B,a,ak,t,a6)
return function(d,e)local s=J.kidAge(d)if s<7 or s>17 then a6(d,s<7 and b(false,'school starts at seven.')or b(false,'the school years are over.'));return false end
if d.away then a6(d,b(false,'already lives apart.'));return false end
local cT=e==2 and ak(B.PRICE.priv)or e==3 and ak(B.PRICE.board)or 0
if cT>0 and ae.need(a.person,cT*4)then return false end
v.tx(function()d.sch=e>1 and e or nil;d.edu=t(d.edu or 1,2)end)a6(d,e==3 and b(false,'a suitcase has left, with a child and some jam. Home on holidays.')or e==2 and b(false,'a uniform with a crest, the crest has a goose. The goose is extra.')or b(false,'the common school, but it is a five-minute run.'))
return true
end
end,
[50]=function(v,ae,b,B,a,ak,E,a6)
return function(d,av)B.fit(d)if not B.canUni(d)then a6(d,b(false,'it is too early or too late to enter.'));return false end
local k=ak(av==1 and B.PRICE.uni or av==2 and B.PRICE.dear or B.PRICE.gift)if av<3 and d.st[4]<(av==1 and 5 or 6)then a6(d,av==1 and b(false,'did not pass: intellect 5 is needed. A tutor or a dear university may help.')or b(false,'they would take intellect 6. Or a new building for the university.'));return false end
if ae.need(a.person,k)then return false end
v.tx(function()a.person.cash=a.person.cash-k;d.uni={k=av==1 and 1 or 2,y=a.year+5};d.away,d.sch,d.tut=true,nil,nil;d.bond=E(100,d.bond+6);a.log(b(false,'Family'),d.n..(av==1 and b(false,': accepted by the university.')or b(false,': studies among the children of ministers.')))end)
a6(d,av==3 and b(false,'accepted with no exam. The new building will bear your name, misspelt.')or b(false,'five years of study, and letters asking for jam.'))
return true
end
end,
[51]=function(J,b,B,dg,a,w,t,E,u,K)
return function(d,j)B.fit(d);local s=J.kidAge(d)
if d.uni and a.year>=d.uni.y then d.edu,d.dear=4,d.uni.k==2 or nil;d.uni=nil;d.r=t(d.r or 1,d.dear and 2 or 1);a.log(b(false,'Family'),d.n..b(false,': a degree.'))end
if s>=6 and s<=18 and not(d.away and not d.sch)then
local m=function(k,C)if w(100)<=k then B.lift(d,C)end end
if d.sch==2 then m(48,4);m(40,5)elseif d.sch==3 then m(45,4);m(45,2);d.bond=t(0,d.bond-4)elseif(d.edu or 1)>=2 then m(22,4)end
if d.tut then if d.craft and w(2)==1 then d.lv=E(60,(d.lv or 5)+6)else m(60,4)end end
if d.bond>=70 then m(18,w(6))end
end
if s>=18 and d.away and not d.uni then
d.r=d.r or 1
local bl=E(4,(d.edu or 1)+1)if d.r<bl and w(100)<=5+d.st[4]+d.st[2]+(d.dear and 8 or 0)+(d.ch=='work'and 5 or 0)then d.r=d.r+1;a.log(b(false,'Family'),d.n..': '..B.job(d)..'.')elseif d.r>1 and w(100)<=5 then d.r=d.r-1 end
d.cash=E(2000000,K((d.cash or 0)*1.03+dg[d.r]*(d.dear and 1.5 or 1)))
if not d.sp and s>=20 and s<=50 and w(100)<=16 then local k,L=a.Foe.somebody(nil,not d.f);d.sp={n=k,f=L,by=a.year-s+w(7)-4};B.s.due={'kn_wed',j,k}end
if d.sp and#(d.gk or{})<4 and s>=21 and(d.f and s or a.year-d.sp.by)<=43 and w(100)<=22 then
local L=w(2)==1;local k=J.freeName(L,w(8));d.gk=d.gk or{};d.gk[#d.gk+1]={n=k,f=L,b=u(),by=a.year,m=a.current(),d=E(28,a.day)};B.s.due={'kn_grand',j,k}
end
end
end
end,
[52]=function(v,J,a0,ai,b,B,_,a,l,D,w,b5,q,t,E,u)
return function(j)local R=a.person
local d,g=J.kids[j],J.p
if not R or R.alive or not(d or j=='sp'and g or j=='far')then return false end
return v.tx(function()local cm,h=0,nil
local aM=R.homeCid and R.homeCid>0 and R.homeCid or R.home
if d then
B.fit(d)local bP=t(0,16*365+4-(u()-d.b));cm=q(bP/365)
if bP>0 then
local ef=a.year
local m,X,c=a.future(bP)a.day=m;a.date(X);a.year=c;a.elapsed=u()+bP
for bn=ef+1,c do v.emit('year_end',bn)end
end
end
local aa=j=='far'and b5(R)local ao=d and J.kidAge(d)or aa and aa.age or a.year-g.by
local bQ=J.surname
local G,cE={},d and d.f or aa and aa.f or not d and not aa and g.f
local bE=d and d.st or aa and aa.st or B.mate(g)for C=1,6 do G[C]=D(bE[C],2,9)end
local cw,bm={},d and(d.away and t(0,ao-18)or 0)or t(0,ao-20)local I=d and(d.craft or bm>0 and({4,2,5,11,9,14})[B.best(d)])or aa and aa.craft or j=='sp'and(g.craft or 8)
if I then cw[I]=D((d and d.lv or 14)+bm*3,5,80)end
local dZ=d and 0.8 or aa and 0.5 or 0.9
local cu=t(6,q(R.cash*dZ))+(d and d.cash or 0)h={name=(d and d.n or aa and aa.n or g.n:match('^%S+'))..' '..bQ(R.name,cE),sex=cE and 2 or 1,age=ao,m=d and d.m or 7,day=d and d.d or 1,birthY=d and d.by or a.year-ao,
stats=G,home=aM,startCid=l.S(a.hero)or R.home,familyTier=R.cash>=400 and 3 or R.cash>=80 and 2 or 1,edu=d and((d.uni and 3)or d.edu or 1)or G[4]>=7 and 3 or 2,cash=cu,chronic=0,housing='none',homeCid=0,health=D(96-t(0,ao-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=t(1,R.bagType or 1),tent=R.tent,skills={work=10+E(40,bm*3),nav=10,drive=0,count=G[4]*4},crafts=cw,travel=0,alive=true,weeksExp=bm*40,hasRec=not d or d.bond>=60 or bm>3,rentDebt=0,traits={},noKin=true,look=d and a.Face.kid(d)or nil,
}local dB,dw,dp,cz=a0.ownedHome,a0.flats,a0.bag,a.Under and a.Under.deadNpcs
for V,k in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local X=v.mods[k]if X then
if X.reset then X.reset()elseif X.unpack then X.unpack(nil)end
if X.setExtra then X.setExtra({})end
a.Scene.shut();v.coldDrop()end
end
a0.ownedHome,a0.flats,a0.bag=dB,dw,dp
if cz then a.Under.deadNpcs=cz end
local dD=j=='sp'and 0.8 or 0.5
for V,F in ipairs(ai.contacts)do F.trust=t(12,q((F.trust or 14)*dD))end
local e={next=u()+60}local cJ,aD,cN,b9={},{},nil,J.kids
if j=='sp'then
aD=b9;for V,F in ipairs(aD)do B.fit(F);a.Face.kid(F)end
e.nan=B.s.nan;e.hello={'kn_widow'}elseif d then
if g and a.year-g.by<80 then cJ[1]={n=g.n,f=g.f,by=g.by};h.noKin=false;aM=g.cid;h.home=aM end
local aC
for C,F in ipairs(b9)do
if C~=j then
local aY=F.n..' '..bQ(R.name,F.f)local dq=ai.addContact(aY,F.f and b(false,'sister')or b(false,'brother'),aM,0);dq.trust=D(40+q(F.bond/3),40,80)if J.kidAge(F)>=16 and not aC then aC={n=aY,f=F.f}end
end
end
if aC and cu>=100 then aC.d=#b9;e.share=aC end
if d.sp and a.year-d.sp.by<85 then cN={n=d.sp.n,f=d.sp.f,by=d.sp.by,cid=aM,love=70,st=3,seen=u(),craft=w(20)}end
for V,F in ipairs(d.gk or{})do aD[#aD+1]={n=F.n,f=F.f,b=F.b,by=F.by,m=F.m,d=F.d,bond=60,edu=q((u()-F.b)/365)>=7 and 2 or 1,done=q((u()-F.b)/365)}end
else e.hello={'kn_far',R.name}end
local dy=J.gen+(j=='sp'and 0 or 1)J.p,J.kids,J.kin,J.due,J.want,J.gap,J.gen=cN,aD,cJ,nil,false,u()+30,dy
B.s=e
_.q={}a.person=h
if l.Cities()[aM]and not l.Cities()[aM].ghost then a.hero=l.cityHex(aM)end
h.start=a.hero;h.startCid=l.S(a.hero)or aM
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
l.updateRoutes()a0.syncHousing()local ec=j=='sp'and b(false,'Spouse: ')or aa and b(false,'A distant relation: ')or b(false,'Parent: ')
if a.Past then
a.Past.before={{h.birthY,ec..R.name..(d and b(false,'. Childhood was spent in this very house.')or'.')},{a.year,b(false,'Inheritance: ')..a.dollars(h.cash)..b(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b(false,'Life goes on without ')..R.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(h.startCid,6+(d and d.dear and 6 or 0))end
a.log(b(false,'A new chapter'),h.name..b(false,', ')..ao..b(false,' y. Life goes on.')..(cm>0 and b(false,' Years passed: ')..cm..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(R.name)end
if a.Clan then a.Clan.heir(R)end
for V,k in ipairs({'Goal','Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[k]and a[k].heir then a[k].heir(R)end end
if d then a.Temper.give(d.ch)end
if bm>0 and h.startCid then a.Jobs.begin(h,h.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',h.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[53]=function(v,J,z,ae,b,B,a,D,w,q,bt,t,E,u,d1)
return function()local h,d=a.person,J.kids[J.sel]if not d then a.screen='family';return end
B.fit(d)local s=J.kidAge(d)a.header(d.n..', '..s,(d.f and b(false,'born ')or b(false,'born '))..string.format('%02d.%02d.%d',d.d or 1,d.m or 1,d.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(d),s,d.bond>=60 and 1 or d.bond<25 and 2 or nil)a.text(136,72,b(false,'Closeness ')..d.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,q(326*D(d.bond,0,100)/100),8)local e=d.away and s>=18 and not d.uni and B.job(d)..'. 'or''
e=e..(s<7 and b(false,'For now the lessons are a spoon, stairs and words.')or b(false,'Education: ')..B.learning(d)..'.')..(d.craft and e==''and' '..b(false,'Drawn to a trade: ')..z.craftName(d.craft)..'.'or'')
..(d.sp and' '..b(false,'Family: ')..d.sp.n..(d.gk and b(false,', children ')..#d.gk or'')..'.'or'')a.wrapAt(e,136,116,330,21,4)a.text(16,204,b(false,'Character: ')..B.trait(d),448,17)local c=d1(d,230)if d.away then
a.btn(8,c,464,56,b(false,'Write a letter · 30 min'),function()
if(d.day or-9)>u()-7 then a.err=b(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
v.tx(function()d.day=u();d.bond=D(d.bond+4,0,100)end)a.err=b(false,'Closeness +4.')end);c=c+64
if s>=18 then
a.btn(8,c,464,56,b(false,'Send money · ')..a.dollars(ae.part(0.1,10,50000)),function()B.give(d)end);c=c+64
a.text(16,c,b(false,'Savings of their own ')..a.money(d.cash or 0),448,18);c=c+30
end
elseif d.sch~=3 then
local function c3(ce,bd,a3)return function()if not bt()then a.err=b(false,'The children are at home and you are away.');return end
if d.day==u()then a.err=b(false,'Enough for today: bedtime.');return end
if h.energy<bd+5 then a.err=b(false,'Not enough energy.');return end
if not a.Week.spend(ce)then return end
v.tx(function()d.day=u();h.energy=h.energy-bd;a3()end)end
end
a.btn(8,c,464,56,s<10 and b(false,'Play · 1 h')or b(false,'Walk and talk · 1 h'),c3(60,4,function()
d.bond=D(d.bond+4,0,100);h.stress=t(0,(h.stress or 0)-8);h.mood=D((h.mood or 60)+6,0,100)local C=w(6);local aq=w(14)==1 and B.lift(d,C)a.err=b(false,'Closeness +4, stress -8.')..(aq and' '..z.statNames()[C]..' +1.'or'')end));c=c+64
if s>=8 then
a.btn(8,c,464,56,b(false,'Teach your craft · 2 h'),c3(120,10,function()local bl,cb=8,0
for I,U in pairs(h.crafts or{})do if U>cb then bl,cb=I,U end end
if d.craft~=bl then d.craft,d.lv=bl,0 end
d.lv=E(t(5,q(cb*0.7)),(d.lv or 0)+1);d.bond=D(d.bond+2,0,100)
a.err=z.craftName(bl)..': '..d.lv..'/100'end));c=c+64
end
end
if not d.away or B.canUni(d)then a.btn(8,c,464,56,b(false,'Upbringing and study  ›'),a.go('upbring'));c=c+64 end
a.wrap(b(false,'If your life ends, you can go on as this person.'),c+4,444,22,2)
a.bottom(a.go('family'))end
end,
[54]=function(J,b,B,a,ak,aI)
return function()local d=J.kids[J.sel];if not d then a.screen='family';return end
B.fit(d);local Z,s,by=B.PRICE,J.kidAge(d),b(false,' a week')a.header(b(false,'Upbringing: ')..d.n,b(false,'the children cost ')..a.dollars(J.weekCost())..by)local c=76
a.bold(16,c,b(false,'A nanny for all the little ones'),448,18)
aI(8,c+26,464,B.s.nan,B.s.nan and B.s.nan.n..b(false,' · let her go')or b(false,'Hire a nanny'),a.dollars(ak(Z.nan))..by..b(false,' · closeness holds, the spouse can work'),B.hire)c=c+106
a.bold(16,c,b(false,'School, ages 7 to 17'),448,18)
aI(8,c+26,150,not d.sch and(d.edu or 1)>=2,b(false,'Common'),b(false,'free'),function()B.school(d,1)end)aI(165,c+26,150,d.sch==2,b(false,'Private'),a.dollars(ak(Z.priv))..by,function()B.school(d,2)end)aI(322,c+26,150,d.sch==3,b(false,'Boarding'),a.dollars(ak(Z.board))..by,function()B.school(d,3)end)
c=a.wrap(b(false,'Private: intellect and charm. Boarding: intellect and endurance, but closeness melts without you.'),c+98,444,21,2)+12
a.bold(16,c,b(false,'A tutor, ages 6 to 18'),448,18)
aI(8,c+26,464,d.tut,d.tut and b(false,'Dismiss the tutor')or b(false,'Hire a tutor'),a.dollars(ak(Z.tut))..by..b(false,' · intellect or the trade'),function()B.tutor(d)end)c=c+106
a.bold(16,c,b(false,'University from 17, five years'),448,18)
if B.canUni(d)then
aI(8,c+26,150,false,b(false,'State'),a.dollars(ak(Z.uni)),function()B.study(d,1)end)aI(165,c+26,150,false,b(false,'Dear'),a.dollars(ak(Z.dear)),function()B.study(d,2)end)aI(322,c+26,150,false,b(false,'No exam'),a.dollars(ak(Z.gift)),function()B.study(d,3)end)
a.wrap(b(false,'State: intellect 5. Dear: intellect 6, but a faster career. No exam: a building as a gift.'),c+98,444,21,2)else a.wrap(d.uni and b(false,'Already studying, until ')..d.uni.y..'.'or(d.edu or 1)>=4 and b(false,'The degree is on the wall, a little crooked.')or s<17 and b(false,'Too early. School and intellect matter now.')or b(false,'At least a school is needed, and an age under 27.'),c+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[55]=function(J,z,b,B,a,b5)
return function()local h=a.person
if not h or h.alive then a.screen='place';return end
a.header(b(false,'Who goes on'))local c=a.wrap(b(false,
'The house, the firms, the things and most of the money stay in the family. Debts and office go. For a child under 16 years will pass.'),88,444,23)+10
local O,az=J.next(),z.statNames()local s,p=a.pager(640,#O,4)for k=s,p do
local j=O[k];local d,g=J.kids[j],J.p
local aa=j=='far'and b5(h)local G=d and B.fit(d).st or aa and aa.st or B.mate(g)local ao=d and J.kidAge(d)or aa and aa.age or a.year-g.by
a.card(8,c,464,108,function()J.continueAs(j)end)a.bold(20,c+7,(d and d.n or aa and aa.n or g.n)..', '..ao,290,21)
a.text(314,c+10,d and(d.f and b(false,'daughter')or b(false,'son'))or aa and b(false,'distant kin')or g.f and b(false,'wife')or b(false,'husband'),130,17)a.text(20,c+35,d and((ao>=18 and d.away and not d.uni)and B.job(d)or B.learning(d)..(d.craft and' · '..z.craftName(d.craft)or''))or aa and b(false,'will arrive with a single suitcase')or b(false,'the house, the children, the memory'),410,17)
local F={1,2,3,4,5,6};table.sort(F,function(r,bo)if G[r]==G[bo]then return r<bo end return G[r]>G[bo]end)a.text(20,c+58,az[F[1]]..' '..G[F[1]]..' · '..az[F[2]]..' '..G[F[2]]..' · '..b(false,'weakest ')..a.lower(az[F[6]])..' '..G[F[6]],420,16)
a.text(20,c+81,d and B.trait(d)..((d.cash or 0)>0 and b(false,' · own money ')..a.money(d.cash)or'')or aa and b(false,'gets half of the money')or b(false,'the children stay with you'),420,16)a.bold(446,c+36,'›',22,28)
c=c+116
end
a.btn(8,706,464,58,b(false,'Back'),a.go('bio_end'))end
end,
[56]=function(J,z,b,B,a,bD,q,t,E)
return function(c)local h,g=a.person,J.p
local bF=a.Clan and a.Clan.s.heads or{}local bJ=118
local aq={}for j=t(1,#bF-2),#bF do local M=bF[j];aq[#aq+1]={M.n,M.b..'-'..M.d}end
if not aq[1]then for V,F in ipairs(J.kin)do aq[#aq+1]={F.n,a.years(a.year-F.by)}end end
if aq[1]then
local k=#aq;local H=q(464/k)
a.text(14,c,bF[1]and b(false,'The house · generation ')..J.gen or b(false,'Parents'),448,16);c=c+22
for j,M in ipairs(aq)do
local r=8+(j-1)*H
bD(r,c,H-18,46,M[1],M[2])if j<k then a.line(r+H-18,c+23,r+H,c+23)end
end
bJ=8+(k-1)*H+q((H-18)/2)
a.line(bJ,c+46,bJ,c+58);c=c+58
end
a.line(bJ,c,118,c);a.line(118,c,118,c+4);c=c+4
bD(8,c,220,48,h.name,a.years(z.age(h))..b(false,' · you'),function()a.screen='family'end)if g then
bD(252,c,220,48,g.n,a.years(a.year-g.by)..' · '..(g.f and b(false,'wife')or b(false,'husband')),function()a.screen='family'end)
a.line(228,c+21,252,c+21);a.line(228,c+27,252,c+27)else a.text(256,c+14,b(false,'no partner'),210,17)end
c=c+48
local aD=J.kids
if#aD==0 then
return a.wrap(g and b(false,'No children yet. Family has a Want a child button. Or the orphanage, in a big town.')
or b(false,'The tree grows from a wedding: you may move in and marry somebody close.'),c+14,444,21)end
local k=E(5,#aD);local H=q(464/k)local bE=g and 240 or 118
a.line(bE,c,bE,c+12);a.line(8+q(H/2)-4,c+12,8+(k-1)*H+q(H/2)-4,c+12)
c=c+12
for j=1,k do
local d,r=aD[j],8+(j-1)*H
local bc=r+q(H/2)-4
a.line(bc,c,bc,c+8)local ao=J.kidAge(d)bD(r,c+8,H-8,66,d.n,a.years(ao)..(d.sp and' · '..d.sp.n or''),function()J.sel=j;a.screen='kid'end)a.text(r+5,c+50,ao>=18 and B.job(d)or B.learning(d),H-10,14)
local S=d.gk or{}if S[1]then
a.line(bc,c+74,bc,c+84)for C=1,E(3,#S)do
local F=S[C]a.text(r+4,c+84+(C-1)*21,F.n..', '..t(0,a.year-F.by),H-8,15)end
if#S>3 then a.text(r+4,c+147,b(false,'and ')..(#S-3),H-8,15)end
end
end
if#aD>5 then a.text(14,c+170,b(false,'More children: ')..(#aD-5)..b(false,', all under Family.'),448,16)end
return c+190
end
end,
[57]=function(v,al,br,ae,bW,_,a,l,w,t,u)
return function(j)local g,h=bW[j],a.person;local k=al.at(g[6])if ae.need(h,k)then return false end
if a.Week.minutesLeft()<g[7]then return a.Week.spend(g[7])end
if g[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<u()and j==10 then a.Jobs.current.leaveUntil=u()+15 end
local dN=v.tx(function()local e,a_=g[8](h,k);if not e then a.err=a_;return false end
h.cash=t(0,h.cash-k);br.msg=e;return true
end)if dN==false then return false end
if g[7]>0 then a.Week.spend(g[7])end
if j~=1 and not _.q[1]and w(100)<=22 then local O={'lx_soup','lx_glove','lx_twin','lx_tip'};_.push(O[w(#O)],{c=l.S(a.hero),v=k,m=a.dollars(k)})end
return true
end
end,
[58]=function(al,c7,b,co,n,a,l,K)
return function()local h,x=a.person,l.city(a.hero);local H=a.Week
a.header(b(false,'The table'),x and l.title(x)..b(false,' · food ')..(al.here()<0.95 and b(false,'cheaper than usual')or al.here()>1.15 and b(false,'dearer than usual')or b(false,'at the usual price'))or'')
local cv=x and x.class or 1;local d=cv==1 and 1 or cv<=3 and 2 or 3
for j,k in ipairs(H.PLANS)do
local c=72+(j-1)*92
a.card(8,c,464,86,function()H.foodPlan=k;a.dirty=true end)if H.foodPlan==k then a.ink(8,c,8,86)end
a.bold(24,c+6,n(co[k][1]),240,20);a.text(270,c+9,a.dollars(K(H.foodCost(k)*7))..b(false,' a week'),190,17,true)
a.wrapAt(H.foodPlan==k and n(c7[k][d])or n(co[k][2]),24,c+33,436,21,2)end
a.wrap(b(false,'When money is short before payday, the table grows plainer by itself.'),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[59]=function(al,br,b,bW,n,a,l,q,t)
return function()local h,x=a.person,l.city(a.hero)if not x or x.ghost then a.screen='place';return end
a.header(b(false,'Pleasures'),l.title(x)..' · '..a.dollars(h.cash))local c=a.wrap(br.msg or b(false,'Money can do more than lie still. The bigger the town, the more temptation.'),74,444,22,4)+8
c=t(c,130)local O=br.open();local s,p=a.pager(644,#O,q((632-c)/68))for d=s,p do
local j=O[d];local g=bW[j]a.card(8,c,464,62,function()br.go(j)end)a.bold(18,c+6,n(g[1]),320,20);a.bold(350,c+6,a.dollars(al.at(g[6])),110,20)a.text(18,c+34,n(g[2]),440,16);c=c+68
end
a.bottom(a.go('go_walk'))end
end,
[60]=function(aH,z,a1,bA,a,D,q,aU,t,E,u)
return function(C)C=C or aU();if not C then return 99 end
local h,cj=a.person,D(C.tier or 1,1,4)local dC=t(0,q((u()-(aH.s.stu or u()))/365)-2)local R=cj==1 and 0 or E(30,dC*(cj+2))local k=z.craftLevel(h,C.craftId or 3)+(z.brainy(C.craftId)and bA.s(4)or bA.s(2))-R
k=k-((h.stress or 0)>=75 and 10 or 0)-(h.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(bA.has and bA.has('work')and 5 or 0)return k-a1[cj],R
end
end,
[61]=function(aH,b,aU)
return function()local C=aU();if not C then return''end
local k,R=aH.fit(C)if aH.s.rum then return b(false,'In the smoking room they whisper that we will be closed.')end
if k<0 then return(R or 0)>8 and b(false,'They are displeased: your knowledge is dated, go and study.')or b(false,'They are displeased: you lack skill. Warnings: ')..(aH.s.st or 0)..'.'end
if(R or 0)>=8 then return b(false,'You cope, but the young ones already know more.')end
return k>=25 and b(false,'The whole shift rests on you.')or b(false,'The bosses are pleased, as far as they can be.')
end
end,
[62]=function(aH,ae,b,a,w,dE,dJ,u,dY)
return function(C)local i=aH.s.rum;aH.s.rum=nil
if C.employer~=i.e or C.cid~=i.cid then return end
if w(100)<=i.save then ae.push('ax_saved',{s2=C.employer});return end
local k=dY(C)*(i.sev and 2 or 1)aH.s.shut[dE(C)]=u()+365+w(200);aH.s.old=C
a.person.cash=a.person.cash+k
dJ(b(false,'The firm has closed:'))if a.Week.acc then a.Week.acc.stopReason=b(false,'Your place of work has closed.')end
ae.push('ax_shut',{s2=C.employer,v=k,m=a.dollars(k)})end
end,
[63]=function(D,w,q,t,K)
return function(g)g.t=g.t+182
if w(1000)<=D(K(28-(g.q-50)*0.7),8,60)then return'bust'end
local i=w(100)+(g.q-50)*0.12
local aj=g.v>1000000 and 0.25 or g.v>100000 and 0.5 or 1
if i<=38 then g.v=t(1,q(g.v*0.93));return'low',0 end
local m=K(g.v*(i<=85 and 0.04 or 0.06)*aj)g.dv=g.dv+m
if i<=85 then g.v=K(g.v*(1+0.03*aj));return'ok',m end
if i<=97 then g.v=K(g.v*(1+0.2*aj));return'good',m end
g.v=K(g.v*(1+0.8*aj));return'big',m
end
end,
[64]=function(v,ae,b,an,a,E,u)
return function(j)local g,h=an.s.l[j],a.person;if not g then return{false,'You no longer hold that share.'}end
if(g.hd or-99)>u()-28 then a.err=b(false,'You helped not long ago. Let them make their own mistakes.');return false end
if h.energy<25 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
v.tx(function()h.energy=h.energy-16;g.hd=u();local aq=ae.try(4,25)and 3 or 1;g.q=E(80,g.q+aq);a.err=aq==4 and b(false,'You found a mistake in the bill and a nail in the soup. Things are going better.')or b(false,'You helped for three hours. For one of them they helped you.')end)
return true
end
end,
[65]=function(b,an,a,q,t,u)
return function()a.header(b(false,'Shares in other firms'),b(false,'worth in all ')..a.money(an.worth()))local c=78
if#an.s.l==0 then a.wrap(b(false,'None yet. Friends and acquaintances with trust from 36 will come with ideas if you have at least a little money. The better you know them, the more honest the ideas. Rich acquaintances are met in an expensive restaurant.'),c+8,444,26)end
for j,g in ipairs(an.s.l)do
a.card(8,c,464,134)a.bold(18,c+6,an.title(g)..' · '..g.pct..'%',440,20)a.text(18,c+33,(g.n==an.title(g)and''or g.n..' · ')..b(false,'paid ')..a.money(g.p)..b(false,' · worth ')..a.money(g.v),440,17)a.text(18,c+56,b(false,'profit received ')..a.money(g.dv)..b(false,' · accounts in ')..t(0,g.t-u())..b(false,' d'),440,17)
a.btn(16,c+82,220,44,b(false,'Help · 3 h'),function()an.help(j)end)a.btn(244,c+82,220,44,b(false,'Sell · ')..a.money(q(g.v*0.85)),function()a.confirm(b(false,'Sell the share?'),b(false,'A quick sale comes with a discount. A good offer sometimes comes by itself.'),function()an.sell(j)end,b(false,'Sell'))end)
c=c+142
end
a.bottom(a.go('deals'))end
end,
[66]=function(c5,P,z,b,n,a,D,q,t)
return function()local h=a.person
a.header(b(false,'Life goals'),b(false,'chosen ')..#P.s.l..b(false,' of 3'))
local c=76
for V,ac in ipairs(P.s.l)do
local S=P.LIST[c5[ac]]local U,e=S.f(h)local m=P.s.d[ac]a.card(8,c,464,84)a.bold(18,c+6,n(S.t),300,20)a.text(318,c+9,m and b(false,'done in ')..m or e or(q(D(U,0,1)*100)..'%'),146,16)a.text(18,c+33,P.text(S),440,16)
a.box(18,c+60,300,12);a.ink(20,c+62,q(296*D(m and 1 or U,0,1)),8)a.text(326,c+57,'+1 '..a.lower(z.statNames()[S.st]),140,15)c=c+92
end
if#P.s.l>=3 then
a.wrap(b(false,
'Goals do not change. For each one reached, whoever goes on is born stronger: +1 to a trait, and it can grow higher too.'),c+8,444,21)else
c=a.wrap(b(false,'Choose ')..(3-#P.s.l)..b(false,' more. No changing later. On the right, what the heir is born with.'),c+2,444,20)+4
local aO={}for j,S in ipairs(P.LIST)do local cl;for V,ac in ipairs(P.s.l)do cl=cl or ac==S.id end;if not cl then aO[#aO+1]=j end end
local dQ=t(1,q((626-c)/64))local s,p=a.pager(630,#aO,dQ)for k=s,p do
local j=aO[k];local S=P.LIST[j]a.card(8,c,464,58,function()a.confirm(n(S.t)..'?',P.text(S)..b(false,' The goal cannot be changed.'),function()P.take(j)end,b(false,'Take'))end)
a.bold(18,c+5,n(S.t),220,19)a.text(244,c+8,'+1 '..a.lower(z.statNames()[S.st]),196,15)a.text(18,c+31,P.text(S),420,15)a.bold(446,c+14,'›',22,28)c=c+64
end
end
a.bottom(a.go('deals'))end
end,
[67]=function(b,Q,a)
return function()local ay=Q.loadIndex()a.header(b(false,'Saves'))local b0=a.playing()for at=0,5 do
local c=70+at*100
local e=ay.slots[at]a.card(8,c,464,94)a.bold(18,c+8,at==0 and b(false,'Auto')or(b(false,'Slot ')..at),130,18)if e then
a.bold(150,c+8,e.heroName..' · '..a.dollars(e.money),310,18)a.text(18,c+32,e.dateStr..' · '..e.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if e then
a.btn(14,c+54,148,36,b(false,'Open'),function()if at~=0 and ay.slots[0]then
a.confirm(b(false,'Open slot ')..at..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()Q.loadSlot(at)end,b(false,'Open'))
else Q.loadSlot(at)end
end)end
if b0 and at>0 then
a.btn(e and 166 or 14,c+54,148,36,b(false,'Save'),function()local function bM()if Q.saveSlot(at,true)then a.err=b(false,'Saved to slot ')..at..'.'end end
if e then a.confirm(b(false,'Overwrite slot ')..at..'?',e.heroName..', '..e.dateStr..b(false,'. This save will be lost.'),bM,b(false,'Overwrite'))else bM()end
end)end
if e and(at>0 or not b0)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),e.heroName..', '..e.dateStr..b(false,'. It cannot be restored.'),function()Q.deleteSlot(at)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(b0 and'menu'or'start'))end
end,
[68]=function(b,Q,y,a)
return function()local ay=Q.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local N={}if a.filter==1 then for bf=1,ay.nextHid do N[#N+1]=ay.heroes[bf]end
elseif a.filter==2 then for ed=1,ay.nextWid do N[#N+1]=ay.worlds[ed]end
else for j=#ay.bios,1,-1 do N[#N+1]=ay.bios[j]end end
local s,p=a.pager(640,#N,5)if#N==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for d=s,p do
local o=N[d]local c=212+(d-s)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,o.name..', '..o.age,250,20)a.text(18,c+42,table.concat(o.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=Q.loadHeroTemplate(o.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),o.name..b(false,' will leave the library. Lives already started are kept.'),function()Q.deleteHeroTemplate(o.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,o.label..'  ·  '..o.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..o.nations..' · '..b(false,'size ')..o.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(o.seed);a.pending=o.sizeId;a.mode=o.profile
a.nn=o.nations;a.nd=o.density;a.pendingChance=o.chance;a.start=o.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,o.name..' ('..o.years..')',440,20)a.text(18,c+42,o.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=o.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[69]=function(a,q,K)
return function(r,c,H,M,aF,aE,d5)a.box(r,c,H,M);a.box(r+3,c+3,H-6,M-6)local bc,ds=r+H/2,c+M/2
local cW,dV=(H/2-14)*(0.46+aF*0.135),(M/2-12)*(0.46+aF*0.135)local bT={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bL(s,d)local k=q(s)%20
local i=(bT[k+1]+(bT[(k+1)%20+1]-bT[k+1])*(s-q(s)))/100*d
local x=s*math.pi/10
return bc+cW*i*math.cos(x),ds+dV*i*math.sin(x)end
for o=1,3 do
local aQ={}for s=0,20 do local aK,U=bL(s,1+(o-1)*4/cW);aQ[#aQ+1],aQ[#aQ+2]=K(aK),K(U+a.oy)end
if o==1 then a.g:polyline(aQ)else for s=o,19,2 do a.line(aQ[s*2-1],aQ[s*2]-a.oy,aQ[s*2+1],aQ[s*2+2]-a.oy)end end
end
if aE>1 then
for k=0,aE-1 do
local s=20*k/aE+1
for d=1,9,2 do
local aK,U=bL(s+(d%4-1)*0.22,d/10);local g,i=bL(s+(d%4-1)*0.1,(d+1.1)/10)
a.line(aK,U,g,i)end
end
end
for k=0,aE-1 do
local s,dP=20*k/aE+1,20/aE
for x=1,d5 do
local aK,U=bL(s+dP*(0.14+0.72*((x*0.618+k*0.21)%1)),0.3+0.56*((x*0.414+0.1+k*0.17)%1))if x==1 then a.ink(aK-3,U-3,7,7);a.cut(aK-1,U-1,3,3)else a.ink(aK-1,U-1,3,3)end
end
end
end
end,
[70]=function(v,c9,z,b,cp,y,a,l,D,q,t,E,d_,d4)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aW,bG=v.cfg.minStartYear,v.cfg.maxStartYear
a.start=D(a.start or 1932,aW,bG)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local aF,aE,b3=a.pending or 1,a.nn or 2,a.nd or 5
local cC=b3+q(b3*0.7)+1
local eh=({{30,20},{40,30},{50,40},{60,50}})[aF]d_(8,68,184,124,aF,aE,cC)local cD;for V,o in ipairs(c9)do if a.start<o[1]then cD=b(o[2][1],o[2][2]);break end end
a.wrapAt(cD,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..aE*cC..b(false,' towns and villages'),264,17)a.text(204,172,aF>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function Y(c,aY,d8)a.text(14,c,aY,150,19);a.bold(168,c-1,d8,200,20)end
Y(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-aW+1,bG-aW+1,aW,bG,function(d)a.start=aW+d-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=t(aW,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=E(bG,a.start+1)end)Y(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[aF])a.scale(26,330,428,aF,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(d)a.pending=d end)
Y(390,b(false,'Countries'),tostring(aE))a.scale(26,420,182,aE,6,'1','6',function(d)a.nn=d end)local b4=3;for d,U in ipairs(cp)do if U==b3 then b4=d end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[b4],124,20)
a.scale(272,420,182,b4,5,b(false,'few'),b(false,'crowded'),function(d)a.nd=cp[d]end)a.text(14,482,b(false,'Climate'),150,19)for d,X in ipairs({2,3,4,1})do
local r=8+(d-1)*117
a.card(r,508,113,90,function()a.mode=X end)if X==2 then a.pic('pine',r+56,538)elseif X==3 then a.pic('hut',r+56,538)elseif X==4 then d4(r+56,538)else a.pic('peak',r+56,538)end
a.text(r+4,570,l.profiles()[X],105,17,true)if a.mode==X then a.box(r+3,511,107,84);a.box(r+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then z.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[71]=function(b,a,q)
return function()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for d=1,12 do
local e=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[d]or tostring(d)a.btn(8+(d-1)%3*157,292+q((d-1)/3)*88,150,80,e,function()
if d==10 then a.draft=''elseif d==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..e end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
end,
[72]=function(z,b,Q,y,a,D,t)
return function()local h=a.candidate or z.reroll()local ad=z.freePoints(h)
a.header(b(false,'Hero'))a.card(8,66,464,114)z.portrait(18,70,h,0.95)a.bold(130,74,h.name,336,22)a.text(130,104,(h.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(h.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()y.edit=h.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),z.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()h.sex=3-h.sex;h.look=a.Face.random(h.sex);if not h.custom then z.rollName(h)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()h.age=D(h.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()h.age=D(h.age+1,18,65)end)local d0=z.statNames()local aS=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,d0[j],172,20)a.bold(186,c+5,tostring(h.stats[j]),34,22)
a.text(14,c+32,aS[j],208,16)a.btn(224,c,60,56,'-',function()h.stats[j]=t(1,h.stats[j]-1)end)for d=1,z.TOP do local r=278+d*15;if d<=h.stats[j]then a.ink(r,c+18,9,20)else a.box(r,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if ad<=0 then a.err=b(false,'No free points: lower something first.')
elseif h.stats[j]<z.TOP then h.stats[j]=h.stats[j]+1
else a.err=b(false,'Nobody is born above 7: life gives the rest.')end
end)end
a.bold(12,650,b(false,'Free points: ')..ad,456,21,true)
a.text(12,680,b(false,'from 1 to 7, 24 points for six; work and study add up to three'),456,16,true)a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)
a.btn(164,722,308,66,b(false,'Keep the hero'),function()if ad>0 and not h.warned then h.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local bf=Q.saveHeroTemplate(h,a.Face.of(h))
if bf then a.Guide.hid=bf;a.candidate=nil;a.screen='pick'end
end)end
end,
[73]=function(b,y,a,q)
return function()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aW=y.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local aq=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local cr=y.cap and aq or aW
local bk=y.lat and 1 or 2
local function b_(bb)local V,ca=y.edit:gsub('[^\128-\191]','')if ca<24 then y.edit=y.edit..bb;y.cap=(bb==' 'or bb=='-')end
end
for C=1,#cr/bk do
local bb=cr:sub(1+(C-1)*bk,C*bk)a.btn(6+((C-1)%7)*67,156+q((C-1)/7)*68,66,66,bb,function()b_(bb)end)
end
a.btn(8,510,102,60,y.lat and'АБВ'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b(false,'Space'),function()b_(' ')end)a.btn(386,510,86,60,'-',function()b_('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local e=y.edit:match('^%s*(.-)%s*$')if e~=''and a.candidate then a.candidate.name=e;a.candidate.custom=true end
a.screen='creator'end)end
end,
[74]=function(ai,y,a,l)
return function(A,c,M)local af=ai.cityScale(l.Cities()[A])
for j,i in ipairs(af)do
a.bold(14,c+5,i[2],170,19)for d=1,10 do
local r=188+(d-1)*20
if d<=i[3]then a.ink(r,c+8,16,14)else a.box(r,c+8,16,14)end
end
a.bold(394,c+4,tostring(i[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,i[4],424,17)a.line(14,c+M-1,466,c+M-1)
a.hit(0,c,480,M,function()y.scaleCid,y.scaleIdx=A,j;a.screen='city_item'end,i[2])c=c+M
end
return c
end
end,
[75]=function(v,ai,b,y,a,l,D,T,bt,t)
return function()local A=y.scaleCid or T()or 1
local x=l.Cities()[A]local af=ai.cityScale(x)local i=af[D(y.scaleIdx or 1,1,t(1,#af))]
if not i then bt();return end
a.header(i[2],l.title(x))for d=1,10 do
local r=16+(d-1)*37
if d<=i[3]then a.ink(r,84,31,30)else a.box(r,84,31,30)end
end
a.bold(390,84,i[3]..'/10',80,26,true)local c=a.wrap(i[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)
c=a.wrap(i[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)c=a.wrap(i[6],c+28,444,27)+14
local aX=T()and x.cells[1]and l.city(a.hero)if aX and T()~=A and aX.d then
local X=ai.cityScale(aX)[y.scaleIdx]
if X then
a.text(16,c,b(false,'For comparison, ')..l.title(aX)..': '..X[3]..'/10',448,19)c=c+36
end
end
if T()==A then
for V,s in ipairs(i[7]or{})do
if v.screens[s[2]]then
a.btn(8,c,464,62,s[1],function()a.open(s[2],s[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(af[(y.scaleIdx-2)%#af+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#af+1 end)a.btn(244,620,228,58,af[y.scaleIdx%#af+1][2]..' ›',function()y.scaleIdx=y.scaleIdx%#af+1 end)a.bottom(function()if T()==A then a.open('place',2)else a.screen='inspect'end end)
end
end,
[76]=function(ai,b,a,l,dW)
return function()local j=a.sel;local x=l.city(j);local A=l.S(j)a.header(x and l.title(x)or l.name(j),l.title(l.country(j))..' · '..l.temp(j))if x and A then
local bi=ai.publicSummary(A)if x.ghost then
a.wrap(table.concat(bi.lines,' '),84,444,27)
elseif bi.lvl>=1 then
dW(A,68,59)a.text(16,546,(bi.lvl>=2 and''or b(false,'From papers and rumours. '))..bi.popStr..' · '..((x.now or 0)>0 and l.product(x,1)or b(false,'shops and farms')),448,17)else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)
a.wrap(bi.lines[2]..' '..bi.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local bx=l.W(j)local c=a.wrap((bx==0 and b(false,'Open sea')or bx and b(false,'A lake')or(l.terrain(j)..', '..l.cover(j)))..'. '..l.climate(j)..'.',84,444,28)+14
local aj=a.Great and a.Great.note(j);if aj then c=a.wrap(aj,c,444,27)+10 end
if bx and l.routeSteps(j)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif bx==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif bx then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(j)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[77]=function(v,al,z,ai,b,y,a,l,D,q,T,bt,t,K)
return function()local h=a.person;local A=T();local x=l.city(a.hero)if not A or not x or x.ghost then bt();return end
local ad=a.Week.minutesLeft()a.header(b(false,'Going out'),l.title(x)..b(false,' · free ')..q(ad/60)..b(false,' h ')..ad%60 ..b(false,' min'))
a.wrap(y.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function aB(ce,ak,b7,a3)return function()
if b7>0 and h.energy<b7+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if h.cash<ak then a.err=b(false,'You need ')..a.dollars(ak)..'.';return end
if not a.Week.spend(ce)then return end
v.tx(function()h.cash=h.cash-ak;h.energy=t(0,h.energy-b7);a3()end)
end
end
local function be(dx,cf,d2)h.satiety=D(h.satiety+dx,0,100);h.mood=D((h.mood or 60)+cf,0,100);h.stress=D((h.stress or 0)+d2,0,100)end
local af={}local function Y(ag,d3,a3)af[#af+1]={ag,d3,a3}end
Y(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),aB(60,0,4,function()
be(0,3,0)local cV=a.Items and a.Items.weeklyRoomRent(x)or 8
ai.record(A,'rent','$'..cV..b(false,'/wk'),b(false,'street sign'),true)local d9=K((al.meanWeeklyWage(x)or 20)*(al.econState(x).mult or 1))local aU=(x.now>0 and(l.product(x,1)..', ')or'')..b(false,'about $')..d9..b(false,' a week')
ai.record(A,'jobs',aU,b(false,'notice board'),true)y.walkMsg=b(false,'Rooms rent for $')..cV..b(false,' a week. The notice board: ')..aU..b(false,'. Noted in your journal.')
end))Y(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),aB(30,0,2,function()local cS=a.Social and a.Social.townPeople(A)or{}local aP=cS[(q((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%t(1,#cS)+1]
local aY=aP and aP.name or al.mayor({originId=A*7+a.day%5})if aP then a.Social.bond(aP,5)else ai.addContact(aY,b(false,'resident'),A,0)end
local b8=a.Events and a.Events.here(A)[1]local cA=x.services and x.services[3]and x.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
ai.record(A,'clinic',cA,aY,false)local cQ=a.Events and a.Events.news
y.walkMsg=aY..': «'..(b8 and(a.Events.title(b8)..b(false,' for about ')..b8.left..b(false,' weeks. '))or cQ and(b(false,'Heard? ')..cQ..'. ')or'')..b(false,'Our mayor is ')..al.mayor(x)..b(false,'; ')..cA..'».'
end))local bR=x.class==1
local aN=not bR or a.Serv and a.Serv.has(A,13)Y(bR and b(false,'Dinner at a landlady\'s')or b(false,'Canteen'),b(false,'45 min, ')..a.dollars(al.at(2))..b(false,' · food +42'),aB(45,al.at(2),0,function()be(42,5,0);y.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))
Y(bR and b(false,'A walk past the last houses')or b(false,'Park or riverside'),b(false,'1 h · stress -10'),aB(60,0,0,function()be(-2,6,-10);y.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))
Y(not aN and b(false,'Sitting on the bench')or b(false,'Bar'),not aN and b(false,'1 h 30 min · stress -12, neighbours')or(b(false,'1 h 30 min, ')..a.dollars(al.at(4))..b(false,' · stress -18, people')),aB(90,not aN and 0 or al.at(4),0,function()
be(12,10,-18)local aP=a.Social and a.Social.townPeople(A)[4]if aP then a.Social.bond(aP,4)end
y.walkMsg=aP and(b(false,'You got talking at the bar: ')..aP.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))if not bR then Y(b(false,'Restaurants and pleasures'),x.class>=3 and b(false,'from a dinner to a ball: as much as you dare')or b(false,'what there is for the soul and the purse'),a.go('luxe'))end
if not(a.Jobs and a.Jobs.current)then
Y(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()if h.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
aB(240,0,24,function()h.oddDay=a.elapsed;h.cash=h.cash+3;be(-12,-2,3);z.gainCraft(h,4,1)y.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')end)()end)elseif x.services and x.services[1]and x.services[1].open>0 then
Y(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),aB(120,0,4,function()be(-4,3,-6)if h.readDay~=a.elapsed then h.readDay=a.elapsed;z.gainCraft(h,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b(false,'Silence, a lamp, a thick book.')
end))end
if a.Scene then Y(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for d,i in ipairs(af)do
local c=184+(d-1)*63
a.card(8,c,464,58,i[3])a.bold(18,c+6,i[1],440,20)
a.text(18,c+32,i[2],440,17)end
a.bottom(a.go('place'))end
end,
[78]=function(v,z,b,y,a,l,D,q)
return function(h)a.bold(16,88,l.name(a.hero),448,24)local cq=a.Week
a.text(16,122,b(false,'Outside town · ')..l.temp(a.hero),448,18)local x=l.city(a.hero)if x and x.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(v.cfg.napEnergy or 12),function()if h.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not cq.spend(120)then return end
h.napDay=a.elapsed;h.energy=D(h.energy+(v.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,h.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()cq.advanceTurn(1)end)
a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)if(h.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..h.rations,function()y.eatRation()end)end
local i,a_=z.illnessRisk(h,h.tent and'tent'or'open')
a.wrap(b(false,'Risk of illness tonight: ')..q(i/10)..','..i%10 ..'%'..(#a_>0 and(' ('..table.concat(a_,', ')..')')or'')..'.',500,444,25)end
end,
[79]=function(z,b,y,a,l,D,q,T,t)
return function()y.topBar(false)
local h=a.person
z.portrait(404,80,h,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,h.name..', '..z.age(h),380,24)a.text(16,118,(h.illness or 0)>0 and z.illName(h.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Family'),b(false,'Fate')})
if a.filter==1 then
local C=a.Jobs and a.Jobs.current
local cd=a.Politics and a.Politics.mayorCid>0
local dL=cd and l.Cities()[a.Politics.mayorCid]local dA=h.housing=='hotel'and b(false,'a hotel, paid for')or h.housing=='relatives'and b(false,'with relatives, free')
or h.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or h.housing=='own'and b(false,'own house')or h.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,cd and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,cd and(b(false,'Mayor, ')..l.title(dL)..', $'..a.Politics.mayorSalary())or C and((C.posTitle or h.jobTitle or'')..', $'..C.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if T()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,dA,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),h.health,100)for d=1,4 do a.hit(8,346+(d-1)*34,464,34,function()a.open('care',d)end,'care '..d)end
a.bar(386,b(false,'Energy  ›'),h.energy,100)a.bar(420,b(false,'Food  ›'),h.satiety,100)a.bar(454,b(false,'Stress  ›'),h.stress or 0,100)
a.bar(488,b(false,'Mood'),h.mood or 60,100)local m=a.Week and a.Week.diagnose(h)if m and m.btn then
a.wrap(m.body,524,444,22,4)a.btn(8,622,464,62,m.btn,m.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local a5={}for I=1,z.craftCount()do local U=z.craftLevel(h,I);if U>0 then a5[#a5+1]={I,U}end end
table.sort(a5,function(r,c)if r[2]==c[2]then return r[1]<c[1]end;return r[2]>c[2]end)
local du=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..du[h.edu or 1]..b(false,' · worked ')..(h.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#a5==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local s,p=a.pager(398,#a5,3)for d=s,p do
local I,U=a5[d][1],a5[d][2]a.bold(16,c,z.craftName(I),250,19)a.text(270,c,z.craftRankTitle(U),110,17)a.bold(384,c,'+'..z.craftWageBonusPct(h,I)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,q(444*D(U,0,100)/100),8)c=c+50
end
local az=z.statNames()
a.line(14,456,466,456)for j=1,6 do
local bn=462+(j-1)*32
a.text(16,bn,az[j],176,19)for d=1,10 do local r=198+(d-1)*20;if d<=h.stats[j]then a.ink(r,bn+4,16,14)else a.box(r,bn+4,16,14)end end
a.bold(404,bn,tostring(h.stats[j]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local az=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,az[h.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..z.maxWeight(h)..b(false,' kg'),z.curWeight(h),t(1,z.maxWeight(h)))a.bar(270,b(false,'Volume of ')..z.maxVolume(h)..b(false,' l'),z.curVolume(h),t(1,z.maxVolume(h)))local N={}if(h.rations or 0)>0 then N[#N+1]={b(false,'Ration × ')..h.rations,b(false,'food +40'),b(false,'Eat'),y.eatRation}end
if(h.meds or 0)>0 then N[#N+1]={b(false,'Medicine × ')..h.meds,b(false,'removes one degree of illness'),b(false,'Take'),y.takeMeds}end
if h.tent then N[#N+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local bH={}for ac,g in pairs(a.Items and a.Items.bag or{})do if g>0 and a.Items.def(ac)then bH[#bH+1]=ac end end
a.Items.tidy()table.sort(bH,function(s,p)local r,c=a.Items.worn(s),a.Items.worn(p);if r~=c then return r end;return s<p end)for V,ac in ipairs(bH)do
local c4=a.Items.worn(ac)
local m,g=a.Items.def(ac),a.Items.bag[ac]local S,ad=a.Goods and a.Goods.G[ac],a.Goods and a.Goods.w[ac]N[#N+1]={(c4 and b(false,'Worn: ')or'')..b(m[2],m[3])..(g>1 and(' × '..g)or'')..(S and S.k~='now'and ad and b(false,' · weeks: ')..ad or''),a.Items.note(ac),S and S.k=='now'and b(false,'Use')or a.Items.SLOT[ac]and(c4 and b(false,'Take off')or b(false,'Put on'))or nil,function()if a.Items.SLOT[ac]then a.Items.dress(ac)else a.Goods.use(ac)end end}
end
local s,p=a.pager(644,#N,5)if#N==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for d=s,p do
local o=N[d];local c=306+(d-s)*66
a.card(8,c,464,60)a.bold(18,c+7,o[1],o[3]and 310 or 440,19)
a.text(18,c+33,o[2],o[3]and 310 or 440,16)if o[3]then a.btn(338,c+6,128,48,o[3],o[4])end
end
elseif a.filter==4 then
a.Kin.tree(212)a.btn(8,640,464,48,b(false,'The whole family: partner, children, costs'),a.go('family'))else
local bX=a.Past
local c=a.wrap(z.bioLines(h)[1]..'. '..z.bioLines(h)[3]..'.',208,444,22,2)+4
local c2=bX.vetText(h)if c2 then a.bold(16,c,c2,448,18);c=c+26 end
for V,c1 in ipairs(a.Story.traitLines(h))do
if c<400 then a.bold(16,c,c1[1],448,18);c=a.wrap(c1[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#bX.life,1,-1 do
local o=bX.life[j]if c>500 then break end
a.bold(16,c,tostring(o[2]),56,18)c=a.wrapAt(o[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)
a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)end
y.dock()end
end,
[80]=function(v,b,y,a)
return function()y.topBar(false)local h=a.person
a.bold(16,84,b(false,'Affairs'),220,24)
a.bold(240,84,a.dollars(h.cash),224,24)local ba={}v.emit('deal_cards',ba)local s,p=a.pager(644,#ba,7)for d=s,p do
local c=124+(d-s)*73
a.card(8,c,464,67,ba[d][2])local V,ca=ba[d][1]:gsub('[^\128-\191]','')if ca>40 then a.wrap(ba[d][1],c+10,416,22,2)else a.text(20,c+21,ba[d][1],416,20)end
a.bold(446,c+18,'›',22,28)end
y.dock()end
end,
[81]=function(ai,b,Q,y,a,l,D,dv,q,T,dI)
return function()y.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)
a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local c0=(a.logPages or 0)*Q.pageSize+#(a.logbook or{})local s,p=a.pager(646,c0,4)if c0==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for d=s,p do
local c=210+(d-s)*108
local o=dI(d)local eb,aS=o:match('^(.-) · (.*)$')a.text(16,c,eb or'',440,16)a.wrap(aS or o,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local A=l.S(a.sel)or T()local ct=A and ai.ensureCity(A)or{}
a.bold(16,210,A and l.title(l.Cities()[A])or l.shortPlace(a.sel),448,21)local aV={}for d in pairs(ct)do aV[#aV+1]=tostring(d)end
table.sort(aV)local s,p=a.pager(646,#aV,5)for d=s,p do
local L=ct[aV[d]]local c=242+(d-s)*80
local ao=(a.elapsed or 0)-(L.obsDay or 0)
a.card(8,c,464,74)a.bold(18,c+8,dv(aV[d])..': '..L.val,440,19)a.text(18,c+42,L.src..' · '..(ao<=0 and b(false,'today')or ao..b(false,' d ago'))..(ai.isStale(L,aV[d]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#aV==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local bg=a.Press.issues
if#bg==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for j=#bg,1,-1 do
local c=210+(#bg-j)*72
a.card(8,c,464,66,function()a.Press.view=bg[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(bg[j].n),440,19)a.text(18,c+37,a.Press.headline(bg[j]),440,17)end
else
local N={}for V,I in ipairs(ai.contacts)do N[#N+1]=I end
table.sort(N,function(r,c)if r.trust==c.trust then return r.id<c.id end;return r.trust>c.trust end)
local s,p=a.pager(646,#N,5)if#N==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for d=s,p do
local I=N[d];local c=210+(d-s)*86
local x=l.Cities()[I.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,I)a.bold(84,c+8,I.name,240,20)a.text(84,c+34,I.role..' · '..(x and l.title(x)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(I.trust)or'')..' · '..I.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,q(126*D(I.trust,0,100)/100),8)
end
end
y.dock()end
end,
[82]=function(v,z,b,y,a,l,q,T,t)
return function()local h=a.person
a.header(l.shortPlace(a.hero)..' → '..l.shortPlace(a.sel))local cZ,cx=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cZ then
local cI=math.ceil(cx/5)local bd=z.stepEnergy(h,cx)local aO=t(0,h.energy-v.cfg.energyStop)local bK=t(q(t(0,(a.hour or 8)+cI-22)/14+0.99),bd>aO and 1+q((bd-aO)/60)or 0)
a.bold(16,c,b(false,'On foot ')..cI..b(false,' h')..(bK>0 and(b(false,' · nights: ')..bK)or''),448,24)a.text(16,c+36,b(false,'Energy needed: ')..bd..b(false,' of ')..h.energy..b(false,' · rations: ')..(h.rations or 0),448,18)
c=c+70
if bK>0 then
c=a.wrap(h.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(h.rations or 0)<bK then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local bU=a.Items
if bU and bU.lease and l.S(a.sel)~=bU.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=t(c+8,330)if cZ then
a.btn(8,c,464,72,b(false,'Walk'),function()local aJ=a.sel
local cF=function()y.walkTo(aJ)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aJ,cF)else cF()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if v.screens.transit then
if T()and l.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(T()and l.S(a.sel)and 244 or 8,c,T()and l.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[83]=function(b,Q,a)
return function()a.header(b(false,'What the map shows'))local az=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for d=1,7 do
a.btn(8,74+(d-1)*68,464,62,(a.on[d]and'●  'or'○  ')..az[d],function()a.on[d]=not a.on[d];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;Q.saveIndex()end)
a.bottom(a.go('map'))end
end,
[84]=function(b,y,a,l,q)
return function()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),l.shortPlace(a.sel)..' · '..a.stamp(0))local cy=a.current()local bo=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for C,dK in ipairs(a.calendar())do
local r=8+(C-1)%3*155;local c=80+q((C-1)/3)*118
local M=a.heat(a.sel)-a.temps[bo][cy]+a.temps[bo][C]a.btn(r,c,152,110,nil,a.debug and function()a.date(C);l.updateRoutes();a.screen='map'end or nil)a.text(r+4,c+18,dK,144,19,true)
a.bold(r+4,c+52,(M>0 and'+'or'')..M..'°',144,25,true)if C==cy then a.ink(r+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()y.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[85]=function(v,b,Q,a)
return function()a.header(b(false,'Menu'))
local af={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then Q.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for j,i in ipairs(af)do a.btn(8,72+(j-1)*66,464,59,i[1],i[2])end
a.text(16,606,'Life17 '..v.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[86]=function(b,Q,a)
return function()a.header(b(false,'Settings'))local function bM()Q.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bM()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[87]=function(v,b,Q,a,q)
return function()a.header(b(false,'Program status'))local cO=a.mem()local af={{'Lua',tostring(_VERSION)},{b(false,'Version'),v.ver},{b(false,'Memory'),cO and(q(cO)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(q(a.highGC)..' KB')or'—'},{b(false,'Code packed'),v.lean==nil and'—'or v.lean and b(false,'yes')or b(false,'no')},{b(false,'Reads and writes'),Q.ioReads..' / '..Q.ioWrites},
{b(false,'Save size'),Q.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},}for j,i in ipairs(af)do
local c=78+(j-1)*47
a.text(16,c,i[1],260,20);a.bold(280,c,i[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b(false,'Free memory'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[88]=function(v,P,b,dh,n,bC,a,q,E)
return function()local x=P.topic and bC[P.topic]if not x then
a.header(b(false,'How to play'))local k=#bC
local M=E(68,q(618/q((k+1)/2)))for d,m in ipairs(bC)do
local r,c=8+(d-1)%2*234,72+q((d-1)/2)*M
a.card(r,c,d==k and k%2==1 and 464 or 230,M-4,function()P.topic=d end)
a.bold(r+12,c+7,n(m[1]),d==k and 440 or 210,19);a.text(r+12,c+M-33,n(m[2]),d==k and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(n(x[1]))local c=80
if x[3]then for V,e in ipairs(x[3])do local c_=#x[3]>=5;c=a.wrap(n(e),c,444,c_ and 22 or 26)+(c_ and 12 or 16)end
else
local cK=a.playing()and a.person.alive
local u=cK and P.nextStep()local ck=0
for d,e in ipairs(dh)do
local cB=cK and e[3](a.person)a.box(14,c+2,20,20);if cB then a.ink(18,c+6,12,12)end
a.bold(46,c,n(e[1]),420,20)if not cB and ck<4 then ck=ck+1;c=a.wrapAt(n(e[2]),46,c+27,418,22,3)+8 else c=c+36 end
if d==u and e[4]and v.screens[e[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()P.topic=nil;if e[4]=='place'then a.open('place',3)else a.open(e[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()P.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()P.topic=P.topic%#bC+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[89]=function(P,z,b,Q,a,q)
return function()
local ay=Q.loadIndex()a.header(b(false,'Who will you be?'))local N={}for bf=1,ay.nextHid do N[#N+1]=ay.heroes[bf]end
if#N==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local bj
a.Face.coarse=#N>5
for d,M in ipairs(N)do
if d>8 then break end
local r,c=8+(d-1)%2*234,68+q((d-1)/2)*116
if P.hid==M.hid then bj=M end
a.card(r,c,230,110,function()P.hid=M.hid end)if P.hid==M.hid then a.box(r+3,c+3,224,104);a.box(r+4,c+4,222,102)end
a.Face.draw(r+8,c+18,0.76,M.note and M.note:find('%.')and M.note or a.Face.of(M),M.age)local aC,bv=M.name:match('^(%S+)%s*(.*)$')a.bold(r+92,c+14,aC or M.name,132,19);a.text(r+92,c+38,bv or'',132,18)a.text(r+92,c+64,a.years(M.age),132,17)local cs,k=1,0;for g=1,6 do if M.stats[g]>k then cs,k=g,M.stats[g]end end
a.text(r+92,c+85,z.statNames()[cs]..' '..k,134,15)end
a.Face.coarse=nil
local function cL()a.candidate=Q.loadHeroTemplate(bj.hid);return a.candidate end
if bj then
a.btn(8,540,464,66,b(false,'Play: ')..bj.name,function()cL();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()cL();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),bj.name..b(false,' will leave the list. Lives already started are kept.'),function()Q.deleteHeroTemplate(bj.hid);P.hid=nil end,b(false,'Remove'))
end)elseif#N>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#N>=Q.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
z.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()z.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
end,
[90]=function(bS,P,b,Q,n,a)
return function()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
P.key=P.key or'up'for j,d in ipairs({'up','down'})do
local r=8+(j-1)*236
a.btn(r,74,228,70,'',function()P.key=d end)a.bold(r+8,82,d=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(r+8,110,n(bS[a.keys[d]][2]),212,16,true)if P.key==d then a.ink(r+8,134,212,5)end
end
local a4=math.ceil(#bS/2)for j,s in ipairs(bS)do
local r,c=8+(j>a4 and 236 or 0),154+(j-1)%a4*52
a.btn(r,c,228,46,'',function()a.keys[P.key]=j;a.sideOff=false;Q.saveIndex()end)a.text(r+8,c+14,(a.keys[P.key]==j and'● 'or'')..n(s[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;Q.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}