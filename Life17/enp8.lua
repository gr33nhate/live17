return{[1]=function(u,Y,c7,da,b,Q,n,a,m,a2,s,v,q,az)
return function()local e=Y.s
if not e then return az()end
local l=a2(e)a.header(n(l.t),e.st and n(c7[e.st])or b(false,'chapter ')..e.ch..b(false,' of 4'))if e.st then a.wrap(Q.say(da[l.id][e.st],{n=e.n,f=e.f}),84,444,28)local T=365-(q()-(e.end_ or 0))
if T>0 then a.wrap(b(false,'You can choose a new dream in days: ')..T..'.',560,444,22)else a.btn(8,596,464,54,b(false,'Dream on'),function()u.tx(Y.another)end)end
a.bottom(a.go('deals'));return end
local J,r=l.ch[e.ch],{n=e.n,f=e.f,c=e.home}a.bold(16,74,n(J[1]),448,22)local c=a.wrap(Q.say(J[2],r),104,444,23,4)+6
if q()<e.rest then
a.line(14,c,466,c);a.wrap(b(false,'All quiet: things are ripening. The chapter opens in days: ')..e.rest-q()..b(false,'. You can already put money aside.'),c+10,444,23);c=c+84
else
a.text(16,c,b(false,'Done ')..e.pr..b(false,' of 100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,s(240*e.pr/100),11);c=c+28
end
for U,g in ipairs((Y.conds()))do
local aW=g[2]>=g[3]a.box(16,c+4,14,14);if aW then a.ink(19,c+7,8,8)end
a.text(40,c,g[1],290,18);a.text(336,c,g[3]==1 and(aW and b(false,'yes')or b(false,'no'))or(g[4]and a.dollars(g[2])..' / '..a.dollars(g[3])or a.num(s(g[2]))..' / '..g[3]),130,18);c=c+26
end
if Y.say then c=a.wrap(Y.say,c+2,444,22,2)end
c=v(c+4,330)local cf=q()>=e.rest and e.pr<100
if cf then
local T=10-(q()-e.did)if T>0 then a.text(16,c+8,b(false,'The next step in days: ')..T,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()Y.work(1)end);a.bold(18,c+4,n(l.w),440,18);a.text(18,c+25,b(false,'2 hours, energy -10 · for sure +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()Y.work(2)end);a.bold(18,c+4,n(l.b[1]),440,18);a.text(18,c+25,b(false,'3 hours, energy -18 · odds ')..Y.odds()..b(false,'%: +30, otherwise -4'),440,16);c=c+53
end
elseif e.pr>=100 and q()>=e.rest then
local U,dp=Y.conds()if dp then a.btn(8,c,464,56,b(false,'It is time'),function()if Y.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b(false,'The work is done. What is left is unmarked above.'),c,444,22)+6 end
end
a.text(16,c+4,b(false,'Put aside from your wallet:'),440,17);c=c+27
for j,k in ipairs({10,100,1000})do a.btn(8+(j-1)*156,c,150,44,a.dollars(k),function()if not Y.save(k)then a.err=b(false,'Your wallet is empty.')end end)end
c=c+50
a.btn(8,c,464,44,e.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()u.tx(function()e.auto=not e.auto or nil;return true end)end);c=c+50
if c<=610 then
local bY=l.id=='br'and m.S(a.hero)~=e.c
if bY then a.btn(8,c,228,44,b(false,'Show on the map'),function()a.sel=m.cityHex(e.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(bY and 244 or 8,c,bY and 228 or 464,44,b(false,'Give up the dream'),function()a.confirm(b(false,'Give up the dream?'),b(false,'The money comes back. No new dream for a year.'),Y.drop,b(false,'Give up'))end)
end
a.bottom(function()Y.say=nil;a.screen='deals'end)end
end,
[2]=function(Y,c5,b,n,dK)
return function()local r,e=dK(),Y.s
for U,g in ipairs(Y.past)do r=(r and r..' 'or'')..b(false,'The dream "')..n(c5[g[1]].t)..(g[2]==3 and b(false,'" came true.')or g[2]==2 and b(false,'" half came true.')or b(false,'" did not come true.'))end
if not e then return r end
local p=b(false,'The dream "')..Y.title()..(e.st==3 and b(false,'" came true.')or e.st==2 and b(false,'" half came true.')or e.st and b(false,'" did not come true.')or b(false,'" stopped at chapter ')..e.ch..'.')
return r and r..' '..p or p
end
end,
[3]=function(w,q)
return function(E,i)local C={}if i.m=='gone'then return end
if i.owe and q()>=i.due then return'rv_back'end
if i.s<=12 then return'rv_fall'end
if i.m~='war'then C[1]='rv_price';if i.t==4 then C[2]='rv_price'end end
C[#C+1]='rv_poach';C[#C+1]='rv_order'if(i.k or 0)<2 and i.t~=1 then C[#C+1]='rv_dirt'end
if not i.m and(i.t~=4)then C[#C+1]='rv_pact'end
if i.s>=60 and i.sh<45 and E.acqK==0 then C[#C+1]='rv_buy'end
if w(4)==1 then C[#C+1]='rv_fire'end
for j=#C,1,-1 do if C[j]==i.last then table.remove(C,j)end end
return C[w(#C)]end
end,
[4]=function(u,aZ,b,f,Q,n,a,w,bv,q,cd)
return function(E,j)
local i,l=f.of(E),f.DO[j]if not i or not l or i.m=='gone'or q()-(i.d or-99)<14 then return false end
local aW=l[6]or l[5];if j==2 then aW=l[5]end
if(j==2 or j==5)and aW and not aW(i)then a.err=b(false,'Not possible now.');return false end
local k=l[2](E)
if bv(E,k)or not a.Week.spend(90)then return false end
return u.tx(function()i.d=q();aZ.payFrom(E,k)local x,ch;if w(100)<=l[3](E,i)then x,ch=l[4](E,i)else x,ch=l[5](E,i)end
f.say=Q.say(x,cd(E))..(ch or'');a.log(b(false,'The rival'),n(l[1])..'. '..f.say)
return true
end)end
end,
[5]=function(u,aZ,b,f,ag,an,Q,a,w,dC,bv,q,cd)
return function(E,k)local i,h=f.of(E),a.person
if not i or i.m=='gone'or q()-(i.d or-99)<14 then return false end
if k<=0 or bv(E,k)or not a.Week.spend(60)then return false end
return u.tx(function()i.d=q();local g=k/f.ask(E);local r=cd(E)if i.foe then f.say=Q.say(an('«Вам? Лучше сожгу», {сказал|сказала} {n} и {достал|достала} спички. Спички отсырели.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),r);return true end
if g>=1 then
aZ.payFrom(E,k);dC(E,i,130+w(80));ag.addFame(E.cid,4)f.say=Q.say(an('{n} {поставил|поставила} подпись и {унёс|унесла} кота. Улица ваша: года на три, пока не придёт кто-то новый.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),r)
a.Past.add(b(false,'Bought out a rival: ')..i.n..', '..a.dollars(k)..'.')elseif g>=0.75 then f.say=Q.say(an('{n} долго смотрит на цифру. «Ещё немного, и я начну собирать вещи».','{n} looks at the figure for a long time. "A little more and I shall start packing."'),r)
elseif g>=0.4 then f.say=Q.say(an('«Это за витрину? Витрина продаётся отдельно».','"Is that for the window? The window is sold separately."'),r)else i.k=(i.k or 0)-1;f.say=Q.say(an('{n} смеётся так, что приходит кот посмотреть.','{n} laughs so hard that the cat comes to see.'),r)end
a.log(b(false,'The rival'),a.dollars(k)..'. '..f.say)return true
end)end
end,
[6]=function(aZ,b,f,n,di,a,F,s,v,q,K,aX,ee)
return function()local E=aZ.firms[F(aZ.selIdx,1,v(1,#aZ.firms))];local i=f.of(E)if not E then a.screen='business';return end
a.header(b(false,'The rival'),E.name)
if not i or i.m=='gone'then a.wrap(i and b(false,'The street is yours. Prices may stay higher, but an empty place does not stay empty for long.')or b(false,'You are alone here for now. For how long?'),84,444,27);if f.say then a.wrap(f.say,200,444,24,6)end;a.bottom(function()f.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=E.cid,fem=i.f})a.bold(136,74,i.n,330,22);a.text(136,102,(i.foe and b(false,'your enemy')or n(di[i.t]))..', '..ee(i),332,17)a.text(136,128,i.m=='war'and b(false,'A price war is on')or i.m=='pact'and b(false,'A secret price agreement')or b(false,'Trading as usual'),332,17)
a.text(136,152,b(false,'Your share of the market ')..K(i.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,s(326*i.sh/100),10)local dv,dS=f.mult(E)local c=a.wrap(f.say or b(false,'Buyers: ')..K(dv*100)..b(false,'% of a full house, the price ')..K(dS*100)..b(false,'%. The share follows the state of the place, the price, the manager and the rival\'s strength.'),202,444,22,4)+6
c=v(c,296)local T=14-(q()-(i.d or-99))if T>0 then a.wrap(b(false,'Your next move in days: ')..T,c,444,23);a.bottom(function()f.say=nil;a.screen='business'end);return end
for j,l in ipairs(f.DO)do
local k,I=l[2](E),l[3](E,i)
a.btn(8,c,464,48,'',function()f.act(E,j)end)a.bold(18,c+4,n(l[1]),440,18);a.text(18,c+25,(k>0 and a.dollars(k)or b(false,'no money'))..' · '..(I>=100 and b(false,'for sure')or b(false,'odds ')..I..'%')..b(false,' · 1.5 hours'),440,16);c=c+53
end
f.sum=f.sum or aX(f.turn(E)*2)a.text(16,c+2,b(false,'Buy the rival out. Your price: ')..a.dollars(f.sum),448,17);c=c+26
local H=aX(f.turn(E)*0.5)a.btn(8,c,110,44,'-'..a.money(H),function()f.sum=v(5,f.sum-H)end);a.btn(124,c,110,44,'+'..a.money(H),function()f.sum=f.sum+H end)
a.btn(240,c,232,44,b(false,'Offer'),function()f.bid(E,f.sum)end)a.bottom(function()f.say=nil;a.screen='business'end)end
end,
[7]=function(u,b,f,ag,a,m,F,s,aq,am,aO,af)
return function()local h,z=a.person,m.S(a.hero);local x=z and m.Cities()[z]if not x or x.ghost or(x.class or 1)<3 then a.err=b(false,'A bank needs a big town: in a village money lives in a boot.');return false end
if h.traits and h.traits.record then a.err=b(false,'No charter with a criminal record. Robbing one, they say, is easier.');return false end
if aO(f.BANK)then return false end
return u.tx(function()
am(f.BANK);f.s.b={c=z,cap=f.BANK-f.CHARTER,dep=0,lv=2,tr=F(42+s(ag.getFame(z)/4),20,65),own=0,w=0,y=a.year}aq(b(false,'The bank'),af(z)..b(false,': the doors are open. The first customer brought a coin and asked to see where it would lie.'))
if a.Past then a.Past.add(b(false,'Opened a bank of one\'s own in ')..af(z)..'.')end
return true
end)end
end,
[8]=function(b,aA,f,ag,a,aq,v,G,am,K,aX,af)
return function(aY)local p,h=f.s.b,a.person;if not p then return 0 end
local ce=K((p.own or 0)+p.dep*0.04);local ao=G(h.cash,ce);am(ao)ag.addFame(p.c,-35);if f.s.p then f.s.p.cr=v(5,f.s.p.cr-15)end
if(p.own or 0)>0 or p.lv==3 or ao<ce then aA.openCase(p.c,b(false,'The fall of a bank'),aX(v(500,(ce-ao)*0.2)),30+((p.own or 0)>p.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b(false,'The bank failed in ')..af(p.c)..'.')end
aq(b(false,'The bank'),af(p.c)..': '..aY);f.s.b=nil
return ao
end
end,
[9]=function(b,bR,f,Q,a,F,w,b3,aq,v,K,bw)
return function(p,ab)local o,l=b3(p.c),bR[p.lv]local cK=f.loans(p)local aG=f.depTarget(p);p.dep=v(0,K(p.dep+(aG-p.dep)*(aG>p.dep and 0.06 or 0.14)))
local ao=cK*l[3]/52-p.dep*0.045/52-35-(p.cap+p.dep)*0.011/52
local a8=w(8)==1 and cK*w(9)/1000*l[4]*(o=='decline'and 3 or o=='boom'and 0.5 or 1)or 0
if a8>p.cap*0.02 then aq(b(false,'The bank'),b(false,'A debtor has gone abroad in his slippers. Written off: ')..a.dollars(K(a8))..'.')end
p.w=bw(K(ao-a8));p.cap=K(p.cap+p.w)local cP=(p.own or 0)/v(1,p.cap)p.tr=F(p.tr+(p.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[p.lv]-(cP>0.25 and 0.5 or 0)-(o=='decline'and 0.3 or 0)+(60-p.tr)*0.004,2,95)if ab then ab.bizProfit=(ab.bizProfit or 0)+p.w end
if p.cap<v(2000,p.dep*0.03)then f.ruin(b(false,'its own money ran out, and so did the other people\'s.'));if ab then ab.stopReason=b(false,'Your bank has failed')end;return end
local d=l[5]*(o=='decline'and 3 or 1)*(p.tr<35 and 3 or p.tr>70 and 0.6 or 1)*(cP>0.4 and 2.5 or 1)
if p.dep>p.cap and w(10000)<=d and not Q.q[1]then
f.run(p);if ab then ab.stopReason=b(false,'There is a queue round the corner at your bank')end
end
end
end,
[10]=function(b,f,a,F,v,am)
return function(p,k)local Z=f.vault(p);local bt=v(0,k-Z)if bt>a.person.cash then local ao=f.ruin(b(false,'the till was empty on Thursday, by lunch.'));return b(false,'The money lasted until the forty-third in the queue. The forty-fourth fetched the prosecutor. The bank is no more; you paid ')..a.dollars(ao)..'.'end
am(bt);p.cap=p.cap+bt;p.dep=v(0,p.dep-k);p.tr=F(p.tr+14,0,95)return b(false,'Everybody was paid to the last cent. By evening half of them were back with the same money and guilty faces.')..(bt>0 and b(false,' You added of your own ')..a.dollars(bt)..'.'or'')
end
end,
[11]=function(u,b,f,a,G,aO)
return function(k)local p,h=f.s.b,a.person;if not p then return false end
if k>0 then
if k>f.vault(p)*0.7 then a.err=b(false,'The vault does not hold so much: the rest is lent out.');return false end
if(p.own or 0)+k>p.cap then a.err=b(false,'The cashier turned pale and hid the key. He gives no more than your own capital.');return false end
else k=-G(-k,p.own or 0);if k==0 or aO(-k)then return false end end
return u.tx(function()h.cash=h.cash+k;p.own=(p.own or 0)+k;return true end)end
end,
[12]=function(f,a,m,q,dU,K)
return function()local z=m.S(a.hero);if not z or m.Cities()[z].ghost then return{}end
local J=f.cache;if J and J.c==z and J.d==q()and J.n==#f.s.r then return J.l end
local C,bK={},{[z]=true}for U,i in ipairs(f.s.r)do if i.a==z then bK[i.b]=true elseif i.b==z then bK[i.a]=true end end
for U=1,5 do
local bf=m.roadPath(m.cityHex(z),function(j)local g=m.S(j);return g and not bK[g]and not m.Cities()[g].ghost end)if not bf then break end
local aG=m.S(bf[1]);bK[aG]=true
local t,c=m.Cities()[z],m.Cities()[aG]local O=t.railNet and t.railNet==c.railNet and t.station and c.station or false
if#bf<=16 then C[#C+1]={b=aG,path=bf,old=O,cost=K(dU(z,aG,bf)*(O and 1.15 or 1)),full=f.railFull(z,aG,#bf-1)}end
if a.pause then a.pause()end
end
f.cache={c=z,d=q(),n=#f.s.r,l=C}return C
end
end,
[13]=function(u,b,f,a,m,aq,am,K,aO,aX)
return function(g)local e,z=f.s,m.S(a.hero)if#e.r>=4 then a.err=b(false,'Four railways and only one of you. The minister will not sign a fifth.');return false end
local aC=g.old and g.cost or aX(g.cost*0.2);if aO(aC)then return false end
return u.tx(function()am(aC);local i={id=e.n,a=z,b=g.b,path=g.path,cost=g.cost,full=K(g.full),p=g.old and 100 or 0,paid=aC,q=g.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#g.path-1)}
e.n=e.n+1;e.r[#e.r+1]=i;f.cache=nil
aq(b(false,'The railway'),f.line(i)..(g.old and b(false,': the line is yours, with the buffet and the whistle.')or b(false,': the first rail lay straight. The second argued a little.')))
if a.Past then a.Past.add((g.old and b(false,'Bought a railway: ')or b(false,'Began a railway: '))..f.line(i)..'.')end
return true
end)end
end,
[14]=function(ak,b,f,ag,Q,m,w,aq,v,G,q,am,K,bw)
return function(i,h,ab)
if i.p<100 then
if i.stop and i.stop>q()then return end
local k=K(i.cost*0.8/i.weeks)if h.cash<k then if not i.dry then aq(b(false,'The railway'),f.line(i)..b(false,': there is no money for the workers, the building has stopped.'))end;i.dry=true;return end
i.dry=nil;am(k);i.paid=i.paid+k;i.p=G(100,i.p+100/i.weeks)if ab then ab.bizProfit=(ab.bizProfit or 0)-k end
if i.p>=99.5 then i.p=100;m.layRail(i.path);ag.addFame(i.a,20);ag.addFame(i.b,20);ak.refresh()if not Q.push('mg_open',{c=i.b,id=i.id,m=f.line(i)})then aq(b(false,'The railway'),f.line(i)..b(false,': the line is open.'))end
if ab then ab.stopReason=b(false,'Your railway is open')end end
return
end
local ao,au=f.take(i)if i.stop and i.stop>q()then ao=0 else i.stop=nil end
ao=ao*(88+w(24))/100*(i.ex and 1.3 or 1);if i.ex then i.ex=i.ex-1;if i.ex<=0 then i.ex=nil end end
i.w=bw(K(ao-au));if i.w>=0 then h.cash=h.cash+i.w else am(-i.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+i.w end
if w(16)==1 then i.q=v(1,i.q-1)end
if i.q<=6 and w(1000)<=(7-i.q)*7 and not Q.q[1]then Q.push('mg_crash',{c=i.a,id=i.id,m=f.line(i)});i.stop=q()+21;if ab then ab.stopReason=b(false,'A crash on your railway')end end
end
end,
[15]=function(f,ag,Q,F,w,b3,s,v,q,am,K,bw)
return function(g,h,ab)
g.reach=K(f.readers(g.c))local aG=f.paperTarget(g);g.circ=v(200,K(g.circ+(aG-g.circ)*(aG>g.circ and 0.045 or 0.09)+g.circ*(w(7)-4)/200))g.cr=F(g.cr+(g.tone==1 and(82-g.cr)*0.012 or g.tone==2 and(22-g.cr)*0.016 or(34-g.cr)*0.014),3,97)
local o=b3(g.c);local dm=o=='decline'and 0.72 or o=='boom'and 1.2 or 1
local ao=g.circ*0.042*dm*(({0.97,1.1,1})[g.tone])+(g.tone==3 and 70 or 0)g.w=bw(K(ao-185-g.circ*0.0135));if g.w>=0 then h.cash=h.cash+g.w else am(-g.w)end
if ab then ab.bizProfit=(ab.bizProfit or 0)+g.w end
if s(q()/7)%8==0 then local k=g.cr>=60 and 2 or g.cr<25 and-1 or 1;for J in pairs(ag.fame)do if k<0 or ag.getFame(J)<60 then ag.addFame(J,k)end end end
if w(1000)<=(g.tone==2 and 14 or g.tone==1 and 4 or 2)and not Q.q[1]then f.suit(g)end
end
end,
[16]=function(u,b,f,a,m,aq,am,K,aO,af)
return function()local z=m.S(a.hero);local x=z and m.Cities()[z]if not x or x.ghost or(x.class or 1)<2 then a.err=b(false,'Everybody here knows all the news already, and sooner.');return false end
if aO(f.PAPER)then return false end
return u.tx(function()am(f.PAPER);local cS=K(f.readers(z));f.s.p={c=z,reach=cS,circ=K(cS*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}aq(b(false,'The newspaper'),b(false,'The first issue came out with a misprint in its own name. Collectors bought it up.'))
if a.Past then a.Past.add(b(false,'Founded a great newspaper in ')..af(z)..'.')end;return true
end)end
end,
[17]=function(u,b,f,a,aq)
return function(aP,al)
local e,h,k=f.s,a.person,0
if aP=='b'and e.b then k=f.bankValue(e.b)elseif aP=='p'and e.p then k=f.paperValue(e.p)elseif aP=='r'then local i=f.find(al);if not i then return false end;k=f.railValue(i)else return false end
return u.tx(function()h.cash=h.cash+k;if aP=='b'then e.b=nil elseif aP=='p'then e.p=nil else local i,d=f.find(al);if i.p>=100 then e.old=e.old or{};e.old[#e.old+1]=i.path end;table.remove(e.r,d)end
f.cache=nil;aq(b(false,'Big stakes'),b(false,'Sold for ')..a.dollars(k)..'.');return true
end)end
end,
[18]=function(b,f,a,s,q,af)
return function()local e,h=f.s,a.person
a.header(b(false,'Big stakes'),b(false,'in your wallet ')..a.money(h.cash))local c=a.wrap(b(false,'Here one may become the first person in the land, or be left with one shoe.'),76,444,23)+8
local function b_(x,t,a3)a.card(8,c,464,74,a3);a.bold(20,c+8,x,430,20);a.text(20,c+40,t,430,17);c=c+80 end
local p,g=e.b,e.p
b_(b(false,'The bank')..(p and' · '..af(p.c)or''),p and b(false,'capital ')..a.money(p.cap)..b(false,' · deposits ')..a.money(p.dep)..b(false,' · week ')..a.money(p.w)or b(false,'from ')..a.dollars(f.BANK)..b(false,' · other people\'s money and nerves'),function()a.screen='mg_bank'end)
b_(b(false,'The newspaper')..(g and' · '..af(g.c)or''),g and b(false,'circulation ')..a.num(g.circ)..b(false,' · week ')..a.money(g.w)or a.dollars(f.PAPER)..b(false,' · little money, a lot of power'),function()f.say=nil;a.screen='mg_paper'end)
for U,i in ipairs(e.r)do b_(f.line(i),i.p<100 and b(false,'being built, ready ')..s(i.p)..'%'..(i.dry and b(false,' · no money')or'')or i.stop and i.stop>q()and b(false,'the trains stand still')or b(false,'track ')..i.q..b(false,'/10 · week ')..a.money(i.w),function()f.id=i.id;a.screen='mg_line'end)end
if#e.r<4 then a.btn(8,c+2,464,54,b(false,'Lay or buy a railway'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[19]=function(u,b,bR,f,n,a,aK,bq,af)
return function()local p,h=f.s.b,a.person
a.header(b(false,'The bank'),p and af(p.c)or b(false,'it takes money and a name'))
if not p then
local c=a.wrap(b(false,'People bring money and you lend it out at a higher price. While they trust you there is no better business. When they stop, they all come on the same day.'),84,444,26)+12
c=a.wrap(b(false,'The more greedily you lend, the bigger the profit and the less is left in the vault.'),c,444,26)+16
a.btn(8,c,464,60,b(false,'Open a bank · ')..a.dollars(f.BANK),aK(b(false,'Open a bank?'),b(false,'Of this ')..a.dollars(f.CHARTER)..b(false,' goes on the building, the seals and the chandelier. The rest becomes the capital.'),f.openBank,b(false,'Open')))
a.bottom(a.go('mogul'));return
end
local c=78
local function X(r,Z)a.text(16,c,r,270,18);a.bold(290,c,Z,176,18);c=c+27 end
X(b(false,'Your capital'),a.dollars(p.cap));X(b(false,'People\'s deposits'),a.dollars(p.dep));X(b(false,'Lent out'),a.dollars(f.loans(p)));X(b(false,'In the vault'),a.dollars(f.vault(p)));X(b(false,'Profit last week'),a.dollars(p.w))
bq(c,b(false,'Trust'),p.tr,100);c=c+32
a.text(16,c,b(false,'How to lend:'),440,18);c=c+26
for d=1,3 do local t=8+(d-1)*157;a.btn(t,c,150,48,n(bR[d][1]),function()u.tx(function()p.lv=d;return true end)end);if p.lv==d then a.box(t+3,c+3,144,42);a.box(t+4,c+4,142,40)end end
c=c+56
local H=p.cap>=400000 and 100000 or p.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b(false,'Put in ')..a.money(H),function()f.move(H)end);a.btn(244,c,228,48,b(false,'Take out ')..a.money(H),function()f.move(-H)end);c=c+56
c=a.wrap((p.own or 0)>0 and b(false,'You have taken of other people\'s money ')..a.dollars(p.own)..b(false,'. Only you and the cashier know.')or b(false,'One can also take from the vault without papers. If the bank fails, you answer for all of it.'),c,444,21,2)+6
a.btn(8,c,228,48,b(false,'From the vault ')..a.money(H),function()f.borrow(H)end);a.btn(244,c,228,48,b(false,'Give back'),function()f.borrow(-H)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b(false,'Sell the bank · ')..a.dollars(f.bankValue(p)),aK(b(false,'Sell the bank?'),b(false,'The depositors will sigh with relief. Perhaps you will too.'),function()f.sell('b');a.screen='mogul'end,b(false,'Sell')))end
a.bottom(a.go('mogul'))end
end,
[20]=function(b,f,a,m,aK,v,aX,af)
return function()local z=m.S(a.hero)a.header(b(false,'The railway'),z and not m.Cities()[z].ghost and b(false,'from ')..af(z)or'')local C=f.routes()if not C[1]then a.wrap(b(false,'From here the rails have nowhere to go: you need a living town with a road to its neighbours.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b(false,'The rails follow the road. The work takes weeks and eats money every week. The engineer guesses the income, and he is an optimist.'),78,444,22)+8
for U,g in ipairs(C)do
a.card(8,c,464,84,aK((g.old and b(false,'Buy the line: ')or b(false,'Build a line: '))..af(g.b)..'?',g.old and b(false,'A working line, track 7 of 10. The whole sum at once: ')..a.dollars(g.cost)..'.'or b(false,'One fifth now, the rest week by week. If the money runs out, the work stops. In all ')..a.dollars(g.cost)..'.',function()if f.lay(g)then a.screen='mogul'end end,g.old and b(false,'Buy')or b(false,'Build')))
a.bold(20,c+8,af(g.b)..' · '..a.money(g.cost),430,20)local i={a=z,b=g.b,full=g.full,cost=g.cost,q=10,fare=0};local r,I=f.take(i)a.text(20,c+34,(g.old and b(false,'buy a working line')or b(false,'new, weeks ').. 10+4*(#g.path-1))..b(false,' · sections ')..#g.path-1,430,17)
a.text(20,c+57,b(false,'the engineer promises a week ')..a.money(aX(v(0,r-I)*1.12))..b(false,' before tax'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[21]=function(u,c9,b,f,n,a,aK,bq,s,q,am,K,aO)
return function()local i=f.find(f.id);if not i then a.screen='mogul';return end
a.header(b(false,'The railway'),f.line(i))local c=82
local function X(r,Z)a.text(16,c,r,270,18);a.bold(290,c,Z,176,18);c=c+29 end
X(b(false,'Put in'),a.dollars(i.paid or i.cost))if i.p<100 then
X(b(false,'Building, a week'),a.dollars(K(i.cost*0.8/i.weeks)));bq(c,b(false,'Ready'),i.p,100,s(i.p)..'%');c=c+36
c=a.wrap(i.dry and b(false,'There is no money. The workers sit on the sleepers and play dominoes.')or i.stop and i.stop>q()and b(false,'The work stands still for days: ')..i.stop-q()or b(false,'The rails go on. The money leaves your wallet by itself.'),c,444,25)+12
else
X(b(false,'Profit last week'),a.dollars(i.w));X(b(false,'State of the track'),i.q..'/10')if i.stop and i.stop>q()then X(b(false,'Trains stand still, days'),tostring(i.stop-q()))end
c=a.wrap(i.q<=6 and b(false,'The rails are old. This is how crashes happen.')or b(false,'The track holds. An old track is dangerous: repair it in time.'),c,444,23)+8
a.text(16,c,b(false,'Tickets:'),440,18);c=c+26
for d=-1,1 do local t=8+(d+1)*157;a.btn(t,c,150,48,n(c9[d][1]),function()u.tx(function()i.fare=d;return true end)end);if(i.fare or 0)==d then a.box(t+3,c+3,144,42);a.box(t+4,c+4,142,40)end end
c=c+60
if i.q<10 then a.btn(8,c,464,52,b(false,'Relay the track · ')..a.dollars(f.railFix(i)),function()local k=f.railFix(i);if not aO(k)then u.tx(function()am(k);i.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(i.p<100 and b(false,'Give up and sell · ')or b(false,'Sell the line · '))..a.dollars(f.railValue(i)),aK(b(false,'Sell?'),f.line(i)..b(false,'. You will get ')..a.dollars(f.railValue(i))..'.',function()f.sell('r',i.id);a.screen='mogul'end,b(false,'Sell')))
a.bottom(a.go('mogul'))end
end,
[22]=function(u,b,f,n,dj,a,aK,bq,v,q,af)
return function()local g=f.s.p
a.header(b(false,'The newspaper'),g and af(g.c)or b(false,'the fourth estate at your expense'))if not g then
local c=a.wrap(b(false,'A great newspaper for the whole country. It brings little money, but it makes mayors, sinks rivals and shields your bank. And any word may land you in court.'),84,444,26)+16
a.btn(8,c,464,60,b(false,'Found a newspaper · ')..a.dollars(f.PAPER),aK(b(false,'Found a newspaper?'),b(false,'Presses, paper and an editor who never sleeps. The first months will lose money.'),f.openPaper,b(false,'Found')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b(false,'Circulation ')..a.num(g.circ)..b(false,' · last week ')..a.dollars(g.w),448,19)bq(104,b(false,'Credit'),g.cr,100)for d=1,3 do local t=8+(d-1)*157;a.btn(t,136,150,46,n(dj[d][1]),function()u.tx(function()g.tone=d;return true end)end);if g.tone==d then a.box(t+3,139,144,40);a.box(t+4,140,142,38)end end
local c=a.wrap(f.say or g.tone==1 and b(false,'An honest paper is trusted more and more, and read too. But not at once.')or g.tone==2 and b(false,'Shouting sells at once, while trust melts. And the court calls more often.')or b(false,'The authorities are pleased and pay a little extra. The reader yawns.'),192,444,22,4)+6
c=v(c,262)local T=14-(q()-(g.d or-99))if T>0 then a.text(16,c,b(false,'The next campaign in days: ')..T,448,19);c=c+36
else for j,l in ipairs(f.DO)do
local eg=not l[5]or l[5]()a.btn(8,c,464,50,'',function()f.act(j)end);a.bold(18,c+5,n(l[1]),440,18);a.text(18,c+27,eg and b(false,'2 hours · odds ')..l[2](g)..'%'or n(l[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b(false,'Sell the newspaper · ')..a.dollars(f.paperValue(g)),aK(b(false,'Sell the newspaper?'),b(false,'The new owner already knows what to write about the old one.'),function()f.sell('p');a.screen='mogul'end,b(false,'Sell')))
a.bottom(function()f.say=nil;a.screen='mogul'end)end
end,
[23]=function(u,b,aA,_,a,m,R,bv,q)
return function(j)local l,o,h=_.DO[j],_.e,a.person
if not l or not _.ready()or j==6 and not o.me then return false end
if(aA.prisonDays or 0)>0 then a.err=b(false,'From here you can only wait for a visit.');return false end
if l[2]and not R()then a.err=b(false,'You have to be there: ')..m.title(m.Cities()[o.c])..'.';return false end
local k=l[3]and l[3]()or 0
if bv(h,k)then return false end
return u.tx(function()local e,aY=l[4](h,o,k)if not e then a.err=aY;return false end
if not a.Week.spend(120)then return false end
h.cash=h.cash-k;o.did=q();_.say=e
a.log(b(false,'A friend'),_.name(j)..'. '..e);return true
end)end
end,
[24]=function(b,_,a,m,s,R,dJ,v,cc,q)
return function()local o=_.e;if not o then a.screen='deals';return end
a.header(b(false,'Friend'),cc(o))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=o.n,cid=o.c,fem=o.f,age=(o.end_ or a.year)-o.by},o.cl>=70 and 1 or o.cl<25 and 2 or nil)a.bold(136,74,o.n,330,22)
local aR=_.title(o):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(aR..', '..(o.end_ or a.year)-o.by..b(false,' y'),136,102,330,21,1)a.text(136,126,b(false,'Lives in ')..m.title(m.Cities()[o.c])..(o.wed and b(false,' · married in ')..o.wed or''),332,17)
a.text(136,150,b(false,'Friendship ')..o.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,s(o.cl*3.14),12)local c=204
if _.say then c=a.wrap(_.say,c,444,23,4)+6
else for d=#o.hist,v(1,#o.hist-3),-1 do a.bold(16,c,tostring(o.hist[d][1]),56,17);a.text(78,c,o.hist[d][2],384,17);c=c+23 end end
c=v(c+6,306)local function bZ()_.say=nil;a.screen='deals'end
if o.st then a.wrap(o.st=='dead'and b(false,'Your friend is gone. The stories remain, and now you are the one to tell them.')or b(false,'You have not met for a long time. Perhaps a postcard will come yet.'),c,444,25);a.bottom(bZ);return end
if o.me or o.owe then a.text(16,c,o.me and b(false,'You owe ')..a.dollars(o.me)or b(false,'You are owed ')..a.dollars(o.owe),448,18);c=c+26 end
if not _.ready()then a.text(16,c,b(false,'You will meet again in days: ').. 14-q()+o.did,448,18);a.bottom(bZ);return end
for j,l in ipairs(_.DO)do if j<6 or o.me then
local e=l[2]and not R()and b(false,'only in person')or j==4 and b(false,'can give ')..a.dollars(dJ())..b(false,' for a year')or l[3]and a.dollars(l[3]())or b(false,'2 hours')if l[2]and not R()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()_.doit(j)end)end
a.bold(18,c+5,_.name(j),444,18);a.text(18,c+27,e,444,16);c=c+55
end end
a.bottom(bZ)end
end,
[25]=function(b,f,a)
return function()a.header(b(false,'Character'),b(false,'what life has made of you'))
local C=f.lines()local c=a.wrap(C[1]and b(false,'Traits come by themselves, out of what you have lived. One person has room for five.')or b(false,'So far you are a blank sheet. Years of poverty, roads, prison, kindness and other people\'s purses will leave their mark.'),84,444,24)+12
for U,g in ipairs(C)do
a.card(8,c,464,92);a.bold(20,c+8,g[1],350,21);a.text(400,c+10,tostring(g[3]),60,17);a.wrapAt(g[2],20,c+38,436,21,2);c=c+98
end
a.bottom(a.go('self'))end
end,
[26]=function(db,cl,b,de,n,a,dk,dl,s,v,G)
return function()local e,h=db.s,a.person
local bN=a.Family.surname(h.name,false)a.header(b(false,'The house of ')..bN,b(false,'generation ')..#e.heads+1)a.text(16,78,b(false,'Honour of the name ')..e.hon,230,18);a.box(250,82,214,12);local S=s(dl(e.hon)*1.07);a.ink(e.hon>=0 and 357 or 357-S,82,v(1,S),12)
local c=106
if e.relic then a.text(16,c,b(false,'From the drawer: ')..n(de[e.relic][1]),448,18);c=c+26 end
if e.will then c=a.wrap(n(dk[e.will.k])..(e.will.k=='rich'and a.dollars(e.will.n)or'')..b(false,', by ')..e.will.by..b(false,''),c,444,23,2)+4 end
local C=e.heads
local r,p=a.pager(644,#C,4)for j=r,p do
local g=C[#C+1-j]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=g.n,cid=1,fem=g.f,age=G(70,g.d-g.b)})a.bold(122,c+10,g.n,340,20);a.text(122,c+38,g.b..'–'..g.d..' · '..n(cl[g.k]or cl.plain),340,18)
if g.w then a.wrapAt('«'..g.w..'»',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[27]=function(u,ad,b,aA,f,n,a,m,w,G,q)
return function()local e,h=f.s,a.person
if not e.k or e.fin or e.n>=3 or q()-(e.did or-99)<28 then return false end
if(aA.prisonDays or 0)>0 or not m.S(a.hero)then a.err=b(false,'You need to be in a town for this.');return false end
if not a.Week.spend(120)then return false end
return u.tx(function()e.did=q()if ad.try(e.k=='med'and 5 or e.k=='doc'and 4 or 6,10)then e.q=G(100,e.q+8);e.next=G(e.next,q()+10+w(20));f.say=b(false,'You found a thread. Something will come up within days.')else e.next=e.next-40;f.say=n(({{false,'They smiled and said nothing. People smile like that when they know.'},{false,'Half a day of talks; one was useful, and it was about the weather.'},{false,'Nothing. But now they look at you with interest too.'}})[w(3)])end
return true
end)end
end,
[28]=function(c6,b,V,f,Q,n,a,s,G,q)
return function()local e=f.s;if not e.k then a.screen='deals';return end
local g=V[e.k]a.header(b(false,'A secret'),n(g[1]))local c=a.wrap(n(g[2]),84,444,27)+14
a.text(16,c,b(false,'Clues found: ')..G(3,e.n)..b(false,' of 3'),448,19);c=c+30
a.text(16,c,b(false,'Understood'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,s(260*(e.q or 0)/100),9);c=c+40
for j=1,G(3,e.n)do a.ink(18,c+8,7,7);c=a.wrapAt(n(Q.defs['sq_'..e.k..j].t),38,c,420,24,1)+6 end
if e.fin then a.wrap(n(c6[e.fin]),c+8,444,26)
else
if f.say then c=a.wrap(f.say,c+8,444,24,4)+8 end
local T=28-(q()-(e.did or-99))if e.n<3 then if T>0 then a.text(16,c+8,b(false,'You can search again in days: ')..T,448,18)else a.btn(8,c+8,464,58,n(g[3])..b(false,' · 2 hours'),function()f.search()end)end
else a.wrap(b(false,'One last step is left. It will come by itself.'),c+8,444,25)end
end
a.bottom(function()f.say=nil;a.screen='self'end)end
end,
[29]=function(a)
return function(S)local h=a.person
if S.k=='rich'then return h.cash>=3000 or#a.Items.allProps()>0 and h.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif S.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif S.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(h.traits and h.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[30]=function(b,f,ag,bU,n,a,m,F,a2,w,s,av)
return function(cW)local e,l,h=f.s,a2(),a.person;if not l then return''end
local g=e.q+w(17)-9
e.fin=g>=80 and 3 or g>=48 and 2 or 1
local ai=({4,18,40})[e.fin]for J,x in ipairs(m.Cities())do if not x.ghost and x.country==m.C(a.hero)then ag.addFame(J,cW==1 and s(ai/4)or J==m.S(a.hero)and ai or s(ai/2))end end
e.inc=({1,10,35})[e.fin]+s(av(l)/8)*e.fin;e.left=({40,250,700})[e.fin]
h.mood=F((h.mood or 60)+({-8,15,35})[e.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[e.fin])end
if a.Clan and e.fin>=2 then a.Clan.s.m.opus=n(l.t)end
a.Past.add((e.fin==3 and b(false,'A life\'s work, a triumph: ')or e.fin==2 and b(false,'A life\'s work completed: ')or b(false,'A life\'s work, a modest one: '))..n(l.t)..'.',true)
return n(bU[l.id][e.fin])..(cW==1 and b(false,' They are still looking for the author. You are looking along with everybody.')or'')end
end,
[31]=function(u,b,V,f,a0,n,a,s,q,av)
return function(j)local l=V[j];if f.s.k and not f.s.fin then return false end
if av(l)<a0 then a.err=b(false,'Learn the craft first. You need ')..a0..b(false,' of 100, you have ')..av(l)..'.';return false end
return u.tx(function()local O=f.s;f.s={k=j,st=1,pr=0,q=38+s(av(l)/8),since=q(),inc=O.inc,left=O.left};a.log(b(false,'A life\'s work'),n(l.t)..'. '..n(l.s[1])..'.');a.Past.add(b(false,'A life\'s work begun: ')..n(l.t)..'.');return true end)
end
end,
[32]=function(u,ad,b,aA,f,a,a2,w,s,G,q,dT,cf,av,bi)
return function(at)local e,l,h=f.s,a2(),a.person
if not cf()or(aA.prisonDays or 0)>0 then return false end
if at==3 then
local k=f.fee();if ad.need(h,k)or not a.Week.spend(60)then return false end
return u.tx(function()h.cash=h.cash-k;e.did=q();local g=e.q;f.say=(g>=70 and b(false,'The expert was silent for five minutes and asked for water. ')or g>=48 and b(false,'The expert said: "It lives." And showed where it hurts. ')or b(false,'The expert praised the weather. Then honestly said the rest. '))..b(false,'You mended what you could. The quality now is ')..G(100,g+4)..'/100.';dT(4);return true end)
end
if h.energy<20 then a.err=b(false,'You need at least 20 energy.');return false end
if not a.Week.spend(at==1 and 180 or 120)then return false end
return u.tx(function()h.energy=h.energy-(at==1 and 12 or 14);local bL=av(l)if at==1 then local cE=w(100)<=35+s(bL/2)+a.Odds.s(6)*2;bi(5+s(bL/34),cE and 2 or 0);f.say=cE and b(false,'Today everything fell into place by itself. One writes such days down.')or b(false,'Slow. But there will be nothing to redo.')
else local a8=w(100)<=62-s(bL/3);bi(10+s(bL/25),a8 and-2 or 0);f.say=a8 and b(false,'Fast. At one point you closed your eyes.')or b(false,'Fast, and it hardly shows.')end
return true
end)
end
end,
[33]=function(A,b,V,f,a0,n,a,av)
return function()a.header(b(false,'A life\'s work'),b(false,'one, but your own'))local c=a.wrap(b(false,'Five steps, several years, your own hands. You need 35 of 100 in the craft. The thing will remain when you are gone.'),76,444,22)+8
for j,l in ipairs(V)do
local k=av(l)if k>=a0 then a.btn(8,c,464,84,'',function()a.confirm(n(l.t)..'?',n(l.x),function()f.start(j)end,b(false,'Begin'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,n(l.t),444,19);a.wrapAt(n(l.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(A.craftName(l.c[1]))..b(false,' or ')..a.lower(A.craftName(l.c[2]))..': '..k..' / '..a0,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[34]=function(u,b,f,bU,n,a,F,a2,s,v,q,az)
return function()local e,l=f.s,a2();if not l then return az()end
a.header(b(false,'A life\'s work'),n(l.t))local c=a.wrap(n(l.x),80,444,25)+8
for j=1,5 do a.box(16,c+4,14,14);if e.fin or j<e.st then a.ink(19,c+7,8,8)end;if j==e.st and not e.fin then a.bold(40,c,n(l.s[j]),420,19)else a.text(40,c,n(l.s[j]),420,19)end;c=c+28 end
c=c+6
if e.fin then
c=a.wrap(n(bU[l.id][e.fin]),c,444,26)+10
if(e.left or 0)>0 then c=a.wrap(b(false,'It brings a week ')..a.dollars(e.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b(false,'Begin another work'),function()f.s={inc=e.inc,left=e.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b(false,'Done'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,s(176*F(e.pr,0,100)/100),10);a.text(404,c,v(0,e.pr)..'%',66,18);c=c+30
if f.say then c=a.wrap(f.say,c,444,23,4)+8 end
local T=7-(q()-(e.did or-99))
if e.turn then c=a.wrap(b(false,'The step is done. Something will happen within days.'),c,444,24)+8
elseif T>0 then a.text(16,c,b(false,'Next time in days: ')..T,448,18);c=c+32
else
for j,g in ipairs({{{false,'Work with care'},{false,'3 hours, energy -12 · slow but good'}},{{false,'Work fast'},{false,'2 hours, energy -14 · twice as fast, sometimes shoddy'}},{{false,'Show it to an expert'}}})do
a.btn(8,c,464,50,'',function()f.work(j)end);a.bold(18,c+5,n(g[1]),444,18);a.text(18,c+27,g[2]and n(g[2])or a.dollars(f.fee())..b(false,' · tells the truth and helps'),444,16);c=c+56
end
end
a.btn(8,c,464,46,e.auto and b(false,'Work on it every week: yes')or b(false,'Work on it every week: no'),function()u.tx(function()e.auto=not e.auto or nil;return true end)end)
a.bottom(function()f.say=nil;a.screen='self'end)end
end,
[35]=function(b,V,f,ag,N,n,a,m)
return function(bz)local e=f.s;local l=V[e.k];e.st=bz and 2 or 1
if bz then
local H=f.stars();local dQ=not H[l.id];H[l.id]=(H[l.id]or 0)+1;N.keep('dares',H);if dQ and a.Odds then a.Odds.xp(60)end
a.Past.add(b(false,'A challenge met: ')..n(l.t)..'.',true);a.log(b(false,'A challenge'),n(l.t)..b(false,': the star is yours, for ever.'));ag.addFame(m.S(a.hero)or 1,8)
else a.log(b(false,'A challenge'),n(l.t)..b(false,': it did not work out. Life goes on without an audience.'))end
end
end,
[36]=function(b,V,f,n,a,cg)
return function()local e,H=f.s,f.stars();local k=0;for U,l in ipairs(V)do if H[l.id]then k=k+1 end end
a.header(b(false,'Challenges'),b(false,'stars ')..k..b(false,' of ')..#V)
local c=74
if e.k then local l=V[e.k]c=a.wrap((e.st==2 and b(false,'Met: ')or e.st==1 and b(false,'Lost: ')or b(false,'You have taken: '))..n(l.t)..'. '..n(l.x),c,444,23)+6
else c=a.wrap(f.open()and b(false,'One for a life, to be taken in the first three months. Stars stay for ever.')or b(false,'A challenge is taken in the first three months of a new life.'),c,444,23)+6 end
for j,l in ipairs(V)do
local bD=f.open()if bD then a.btn(8,c,464,52,'',function()a.confirm(n(l.t)..'?',n(l.x),function()f.take(j)end,b(false,'I take it'))end)else a.card(8,c,464,52)end
cg(30,c+26,13,H[l.id]);a.bold(54,c+5,n(l.t),400,18);a.text(54,c+28,n(l.x),408,15);c=c+56
end
a.bottom(a.go(f.open()and'deals'or'self'))end
end,
[37]=function(A,f,a,F,s,v,G)
return function()local h,k=a.person,0
local W=a.Clan and a.Clan.s.m or{}
local function as(t)k=k+t end
as(G(20,s(A.age(h)/4)));as(G(15,s(math.log(v(1,W.top or h.cash))*1.3)));as(G(12,s((W.fame or 0)/8)));as(W.opus and 10 or 0);as(W.mayor and 8 or 0)as(G(9,#a.Family.kids*3));as(a.Family.p and a.Family.p.st>=2 and 5 or 0);as(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local Y=a.Dream;for U,g in ipairs(Y and Y.past or{})do as((g[2]or 0)*2)end;if Y and Y.s and Y.s.st then as(Y.s.st*2)end
if f.s.st==2 then as(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then as(4)end
as(-G(15,s((W.cell or 0)/26)))return F(k,1,100)end
end,
[38]=function(b,n,a)
return function()local au={}if a.Dream and a.Dream.s and not a.Dream.s.st then au[#au+1]=b(false,'the dream "')..a.Dream.title()..b(false,'"')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then au[#au+1]=b(false,'"')..n(a.Opus.LIST[a.Opus.s.k].t)..b(false,'", step ')..a.Opus.s.st..b(false,' of 5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then au[#au+1]=b(false,'one secret')end
if a.Pal and a.Pal.e and a.Pal.e.me then au[#au+1]=b(false,'a debt to a friend, ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then au[#au+1]=b(false,'an unread letter to oneself')end
return au
end
end,
[39]=function(dc,A,b,V,aA,f,ap,df,n,a,m,s,v,cg,d7)
return function()local h=a.person;if not h then a.screen='start';return end
local cF=a.Clan and a.Clan.hall()or{};local bu=cF[#cF];local d=bu and bu.n==h.name and bu.k or'plain'local dX=(h.birthY or 1900)*7+a.year
a.bold(16,8,b(false,'THE EVENING SHEET'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,m.shortPlace(a.hero)..' · '..a.year..b(false,' · price: one tear'),448,16,true)a.line(10,73,470,73)a.bold(16,84,n(dc[d][dX%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);A.portrait(20,c+5,h,1.38)
a.bold(180,c,h.name,286,22);a.text(180,c+30,A.birthYear(h)..'–'..a.year,286,19)a.wrapAt((aA.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b(false,'Came to say goodbye: ')..ap.came()..b(false,'.'),180,c+130,284,22,1)
c=304
c=a.wrap(n(df[d]),c,448,22,3)+4
local o=a.Pal and a.Pal.alive()and a.Pal.e
if o and o.cl>=40 then c=a.wrap(b(false,'"We met in a silly way and lived in a good one," says the friend, ')..o.n..'.',c,448,22,3)+4 end
local E=a.Foe and a.Foe.e
if E and not E.st and E.h>=30 then c=a.wrap(b(false,'"Whom shall I quarrel with now?" says the enemy, ')..E.n..'.',c,448,22,2)+4 end
local ai={}for j=2,#a.Past.life do local g=a.Past.life[j];if g[4]then ai[#ai+1]=g end end
for j=v(1,#ai-s((506-c)/46)),#ai do if c<520 then a.bold(16,c,tostring(ai[j][2]),54,17);c=a.wrapAt(ai[j][3],74,c,390,20,2)+3 end end
local aJ=d7()if aJ[1]and c<530 then c=a.wrap(b(false,'Left undone: ')..table.concat(aJ,', ')..'.',c+2,448,21,2)+4 end
local k=ap.score()a.line(10,584,470,584);a.bold(16,594,ap.verdict(k),350,22);a.bold(376,590,k..'/100',90,28)for j=0,4 do cg(34+j*40,644,15,k>=10+j*18)end
if f.s.k then a.text(230,634,n(V[f.s.k].t)..(f.s.st==2 and b(false,': met')or b(false,': no')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[40]=function(f,ap,bV,aI)
return function(aB,S)local e,l=f.s,aI();if not l then return 50 end
local g=bV[S];local b9=e.crew[g[2]];local ae={{k=g[3],w=2},{b9 and(b9.s-5)*3 or-18,b9 and{false,'the right person'}or{false,'nobody to do it'}},{(e.sc or 0)/7,{false,'scouting'}},{e.plan[aB]==S and 6 or-6,e.plan[aB]==S and{false,'as planned'}or{false,'off the cuff'}},
{-(e.al or 0)*9,{false,'alarm'}},{(aB*7+S*5+(e.seed or 0))%3*8-8,{false,'the place itself'}}}return ap.calc(l.base,ae,8,90)end
end,
[41]=function(b,V,f,ap,n,a,m,w,s,G,q,aI)
return function(h,aU,dI)local e=f.s;local k=0;for U in pairs(e.crew)do k=k+1 end
local d={4,3,1,2};local o;for U,i in ipairs(d)do o=o or e.crew[i]end
a.Past.add(b(false,'The great heist: ')..n((aI()or V[1]).t)..'. '..a.dollars(aU)..'.',true)local H=a.Street and a.Street.get();if H then H.jobs=(H.jobs or 0)+3;H.rep=G(100,(H.rep or 0)+20);local a1=m.C(a.hero);if a1 then H.heat[a1]=G(100,(H.heat[a1]or 0)+35)end end
h.cash=h.cash+aU;ap.xp(60);f.s.n=(e.n or 0)+1;local dn=e.al or 0;f.close(true)f.s.due=o and{k=dI or(dn>=1 and w(2)==1 and'he_cop'or w(2)==1 and'he_back'or'he_loud'),d=q()+60+w(200),n=o.n,f=o.f,v=s(aU*0.12)}or nil
end
end,
[42]=function(u,b,V,aA,f,n,a,m,w,q,aF)
return function(d)local l,J=V[d],m.S(a.hero);if not J or(aA.prisonDays or 0)>0 or not f.able()or f.s.k then return false end
if d>=3 and aF(J)<3 or d==2 and aF(J)<2 then a.err=b(false,'A town this small has none. You need a bigger one.');return false end
return u.tx(function()local e=f.s;e.k,e.cid,e.crew,e.plan,e.sc,e.cut,e.al,e.won,e.seed,e.since=d,J,{},{},0,40,0,0,w(97),q();f.cand=nil;a.log(b(false,'Big work'),n(l.t));return true end)
end
end,
[43]=function(u,b,f,ap,bB,n,a,F,w,s,R,q)
return function(i)local e=f.s;if not R()or e.crew[i]or(e.ask and e.ask[i]and q()-e.ask[i]<3)or not a.Week.spend(60)then if e.ask and e.ask[i]and not a.err then a.err=b(false,'Nobody new yet. Ask in a couple of days.')end;return false end
return u.tx(function()e.ask=e.ask or{};e.ask[i]=q()local k,E=a.Foe.somebody(nil,w(2)==1);local ea=6+w(16);local H=a.Street and a.Street.get().rep or 0
local av=F(w(7)+s((e.cut or 40)/18)+(H>=40 and 1 or 0),1,10)if(e.cut or 40)/4+ap.s(5)<ea then f.say=k..b(false,': "For a share like that I would rather work honestly." And the door closed.')
else e.crew[i]={n=k,f=E and true or false,s=av,q=w(#bB)};f.say=k..b(false,' is in. ')..(av>=8 and b(false,'People like that are spoken of in whispers. ')or av>=5 and b(false,'Knows the trade. ')or b(false,'But is very keen. '))..b(false,'A habit: ')..n(bB[e.crew[i].q][1])..'.'end
return true
end)end
end,
[44]=function(u,b,f,ap,n,a,m,w,s,R,v,G,q)
return function()local e=f.s;if not R()then return false end
if q()-(e.sd or-9)<4 then a.err=b(false,'Do not show yourself there every day. Wait three days or so.');return false end
if not a.Week.spend(120)then return false end
return u.tx(function()e.sd=q()if w(100)<=78+ap.s(6)*2-s((e.sc or 0)/5)then e.sc=G(100,(e.sc or 0)+9+ap.s(6)+w(6));f.say=n(({{false,'Now you know when the watchman yawns. At 2:10 and at 3:40.'},{false,'You bought a postcard of the place and marked the windows on it.'},{false,'The watchman is called Clem; he has a bad back and a kind wife.'}})[w(3)])
else e.sc=v(0,(e.sc or 0)-6);local H=a.Street and a.Street.get();local a1=m.C(a.hero);if H and a1 then H.heat[a1]=G(100,(H.heat[a1]or 0)+5)end;f.say=b(false,'You were noticed. You had to buy a ticket and admire the ceiling.')end
return true
end)end
end,
[45]=function(u,ad,b,f,a,R,aI)
return function()local e,l,h=f.s,aI(),a.person;if not l or not R()then return false end
if not f.ready()then a.err=b(false,'You need at least three people and a plan for every step.');return false end
if h.energy<35 then a.err=b(false,'Sleep first: you need 35 energy.');return false end
if ad.need(h,l.gear)or not a.Week.spend(240)then return false end
return u.tx(function()h.cash=h.cash-l.gear;e.act,e.al,e.won,e.keep,e.hero=1,0,0,nil,nil;return f.next('he_'..l.id.. 1)end)end
end,
[46]=function(b,V,f,n,a)
return function()a.header(b(false,'Big work'),b(false,'once in five years, no more often'))local c=a.wrap(f.able()and b(false,'Pick a cross on the map. Then people, scouting and a plan. If you are caught: ')..b(false,'three to eight years in prison.')or b(false,'The town has not cooled down yet. The next job is possible in a few years.'),80,444,24)+10
for j,l in ipairs(V)do
if f.able()then a.btn(8,c,464,118,'',function()if f.start(j)then f.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,n(l.t),440,22);a.wrapAt(n(l.x),20,c+38,440,22,2);a.text(20,c+90,b(false,'Up to ')..a.dollars(l.loot)..b(false,' · gear ')..a.dollars(l.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[47]=function(b,f,bB,a7,n,a,m,bV,ds,s,aI)
return function()local e,l=f.s,aI();if not l then return ds()end
a.header(n(l.t),m.title(m.Cities()[e.cid]))local c=72
for i=1,4 do
local o=e.crew[i];a.card(8,c,464,62)if o then a.Face.who(12,c+3,0.49,{name=o.n,cid=e.cid,fem=o.f});a.bold(78,c+4,o.n,290,18);a.text(78,c+41,n(bB[o.q][1]),290,14);a.text(78,c+24,a.lower(n(a7[i]))..' · '..(o.s>=8 and b(false,'a master')or o.s>=5 and b(false,'capable')or b(false,'a beginner')),290,15);a.btn(374,c+8,90,46,b(false,'Drop'),function()f.fire(i)end)
else a.bold(20,c+7,n(a7[i]),270,19);a.text(20,c+32,b(false,'nobody yet'),270,16);a.btn(300,c+8,164,46,b(false,'Look · 1 h'),function()f.hire(i)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()f.cut(-5)end);a.text(76,c+12,b(false,'The crew is promised ')..(e.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()f.cut(5)end);c=c+50
for j=1,3 do
local S=e.plan[j];a.btn(8,c,464,44,'',function()f.way(j)end);a.text(18,c+12,j..'. '..n(l.a[j])..': '..(S and n(bV[S][1])or b(false,'how?')),290,19)if S and(e.sc or 0)>=j*25 then local k=f.chance(j,S);a.text(310,c+13,k>=70 and b(false,'safe')or k>=50 and b(false,'fair')or k>=34 and b(false,'risky')or b(false,'madness'),152,18,true)elseif S then a.text(310,c+13,b(false,'scout it first'),152,16,true)end
c=c+46
end
a.text(16,c+2,b(false,'Scouted'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,s(290*(e.sc or 0)/100),9);c=c+25
if f.say then a.wrapAt(f.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b(false,'Scout · 2 h'),function()f.scout()end)
a.btn(244,c,228,46,b(false,'Go · ')..a.dollars(l.gear),function()a.confirm(b(false,'Tonight?'),b(false,'There will be no way back. Gear: ')..a.dollars(l.gear)..'.',function()f.say=nil;f.go()end,b(false,'Go'))end)
a.btn(8,642,464,40,'',function()a.confirm(b(false,'Break up the crew?'),b(false,'The people will leave, and the plan will burn in an ashtray.'),function()f.close()end)end);a.text(8,652,b(false,'Give it up'),464,17,true)
a.bottom(function()f.say=nil;a.screen='deals'end)end
end,
[48]=function(bo,c3,b,f,a7,n,a,m,w,q)
return function(d,J)local e=f.s;local C={1,2,3,4,5,6}for j=6,2,-1 do local D=w(j);C[j],C[D]=C[D],C[j]end
e.at={C[1],C[2],C[3],C[4]};e.k,e.c,e.by,e.say=d,J or m.S(a.hero)or 1,q()+21,nil
local ay={}for d6=1,200 do
e.who,e.cl,e.g={},{},w(5)
for j=1,5 do e.who[j]={a={w(2)-1,w(2)-1,w(2)-1,w(2)-1}}end
local aD=e.who[e.g].a
local I={1,2,3,4};for j=4,2,-1 do local D=w(j);I[j],I[D]=I[D],I[j]end
for j=1,3 do e.cl[j]={I[j],aD[I[j]]}end
local bG=w(2);e.cl[3+bG]={I[w(3)],0};e.cl[3+bG][2]=1-aD[e.cl[3+bG][1]];e.cl[6-bG]={I[4],aD[I[4]]}
local k,a4=0,0
for j=1,5 do if f.fits(j)then k=k+1 end;local cV=true;for D=1,3 do if e.who[j].a[I[D]]~=aD[I[D]]then cV=false end end;if cV then a4=a4+1 end end
if k==1 and(a4==2 or d6>120 and a4<=2)then break end
end
for j=1,5 do
local k,E;for U=1,20 do k,E=a.Foe.somebody(nil,w(2)==1);if not ay[k:match('%S+$')]then break end end
ay[k:match('%S+$')]=1;local g=e.who[j];g.n,g.f,g.r,g.h=k,E and true or false,(d*3+j*2+w(2))%#a7+1,w(#c3)end
f.sel=nil;a.filter=1;a.log(b(false,'A mystery'),n(bo[d].t)..'.')end
end,
[49]=function(u,bo,b,f,ap,ag,Q,n,a,m,w,R,G,q)
return function(j)local e,h=f.s,a.person;local g=e.k and e.who[j];if not g or not R()then return false end
return u.tx(function()local aQ=bo[e.k];local bz=j==e.g;e.done[aQ.id]=bz and 2 or 1;e.last=q()
if bz then
local k=20+m.Cities()[e.c].class*15+w(40);h.cash=h.cash+k;ag.addFame(e.c,12);ap.xp(30);h.mood=G(100,(h.mood or 60)+15);e.won=(e.won or 0)+1
e.fin=Q.say(aQ.e,g)..b(false,' They paid you ')..a.dollars(k)..'.';a.Past.add(b(false,'A mystery solved: ')..n(aQ.t)..'.')
else
local aD=e.who[e.g];ag.addFame(e.c,-8);h.stress=G(100,(h.stress or 0)+10)e.fin=Q.say({false,'{n} weeps and shows an alibi: playing the tuba all night, the whole house heard it. '},g)..b(false,'A week later the real culprit confessed: ')..aD.n..'. '..b(false,'People now ask you the time, and then check it.')
end
e.ft,e.k=aQ.t,nil;return true
end)end
end,
[50]=function(bo,b,f,a7,n,a,m,v,q)
return function()local e=f.s
if not e.k then
if not e.fin then a.screen='deals';return end
a.header(b(false,'A mystery'),n(e.ft));a.wrap(e.fin,96,444,30);a.bottom(function()e.fin=nil;a.screen='deals'end);return
end
local aQ=bo[e.k]a.header(n(aQ.t),m.title(m.Cities()[e.c])..b(false,' · days left ')..v(0,e.by-q()))
a.wrap(n(aQ.x),72,448,22,4);a.tabs({b(false,'People'),b(false,'Traces')})local c=210
if a.filter==1 then
for j,g in ipairs(e.who)do
local cN=g.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=g.n,cid=e.c,fem=g.f})a.bold(88,c+4,g.n,270,18);a.text(88,c+26,n(a7[g.r]),270,15)
local x={};for D=1,cN*2 do x[#x+1]=f.trait(g,D)end
a.wrapAt(x[1]and table.concat(x,', ')or b(false,'nothing is known yet'),88,c+44,274,18,2)if cN<2 then a.btn(370,c+3,98,38,b(false,'Ask'),function()f.talk(j)end)end
a.btn(370,c+42,98,38,g.no and b(false,'Restore')or b(false,'Rule out'),function()g.no=not g.no or nil end)
if g.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(g.n..'?',b(false,'You may say the name aloud only once. If you are wrong, it will be remembered.'),function()f.accuse(j)end,b(false,'Say it'))end,g.n)end
c=c+86
end
if e.say then a.wrapAt(e.say,14,c+2,452,20,2)else a.wrapAt(b(false,'A talk takes 30 minutes and tells you two things. Tap a person to accuse.'),14,c+2,452,20,2)end
else
for j=1,5 do
local J=e.cl[j];if J[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()f.look(j)end)end
a.bold(20,c+7,n(aQ.p[j]),330,19);a.wrapAt(J[3]and f.clue(j)or b(false,'look into it · 45 minutes'),20,c+32,440,20,2);if j>3 then a.text(330,c+8,b(false,'a witness'),130,16)end;c=c+80
end
a.wrap(b(false,'Traces do not lie. One of the two witnesses is mistaken, but which?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[51]=function(b,V,f,dd,n,a)
return function()local d=f.no();local o=V[d];local g=V[d+1]
a.header(n(o.t),a.year..b(false,''))local c=a.wrap(n(dd[o.id][1]),84,444,26)+16
a.bold(16,c,b(false,'The rules of this time'),448,20);c=c+34
for U,i in ipairs(o.r)do a.ink(18,c+8,7,7);c=a.wrapAt(n(i),38,c,424,25,2)+8 end
local C=f.s.lend;if C then c=a.wrap(b(false,'Put into a wonder: ')..a.dollars(C.v)..b(false,'. No news yet.'),c+10,444,25)+6 end
c=c+12;for j=1,#V do local t=20+(j-1)*49;a.box(t,c,40,22);if j==d then a.ink(t+3,c+3,34,16)end;a.text(t-4,c+26,tostring(V[j].y),50,14)end
if g then a.wrap(b(false,'They say everything will soon change. They always say so.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[52]=function(u,ad,b,B,a,aj,dL,q)
return function()if B.s.nan then u.tx(function()B.s.nan=nil end);a.err=b(false,'The nanny left with her umbrella. The children went quiet, but not for long.');return true end
if not dL()then a.err=b(false,'A nanny is for children under twelve.');return false end
if ad.need(a.person,aj(B.PRICE.nan)*2)then return false end
local k=a.Foe.somebody(nil,true)u.tx(function()B.s.nan={n=k,d=q()}end)a.err=k..b(false,' came with an umbrella and at once lined everybody up. You too.');return true
end
end,
[53]=function(u,M,ad,b,B,a,aj,v,a6)
return function(d,e)local r=M.kidAge(d)if r<7 or r>17 then a6(d,r<7 and b(false,'school starts at seven.')or b(false,'the school years are over.'));return false end
if d.away then a6(d,b(false,'already lives apart.'));return false end
local cR=e==2 and aj(B.PRICE.priv)or e==3 and aj(B.PRICE.board)or 0
if cR>0 and ad.need(a.person,cR*4)then return false end
u.tx(function()d.sch=e>1 and e or nil;d.edu=v(d.edu or 1,2)end)a6(d,e==3 and b(false,'a suitcase has left, with a child and some jam. Home on holidays.')or e==2 and b(false,'a uniform with a crest, the crest has a goose. The goose is extra.')or b(false,'the common school, but it is a five-minute run.'))
return true
end
end,
[54]=function(u,ad,b,B,a,aj,G,a6)
return function(d,at)B.fit(d)if not B.canUni(d)then a6(d,b(false,'it is too early or too late to enter.'));return false end
local k=aj(at==1 and B.PRICE.uni or at==2 and B.PRICE.dear or B.PRICE.gift)if at<3 and d.st[4]<(at==1 and 5 or 6)then a6(d,at==1 and b(false,'did not pass: intellect 5 is needed. A tutor or a dear university may help.')or b(false,'they would take intellect 6. Or a new building for the university.'));return false end
if ad.need(a.person,k)then return false end
u.tx(function()a.person.cash=a.person.cash-k;d.uni={k=at==1 and 1 or 2,y=a.year+5};d.away,d.sch,d.tut=true,nil,nil;d.bond=G(100,d.bond+6);a.log(b(false,'Family'),d.n..(at==1 and b(false,': accepted by the university.')or b(false,': studies among the children of ministers.')))end)
a6(d,at==3 and b(false,'accepted with no exam. The new building will bear your name, misspelt.')or b(false,'five years of study, and letters asking for jam.'))
return true
end
end,
[55]=function(M,b,B,dg,a,w,v,G,q,K)
return function(d,j)B.fit(d);local r=M.kidAge(d)
if d.uni and a.year>=d.uni.y then d.edu,d.dear=4,d.uni.k==2 or nil;d.uni=nil;d.r=v(d.r or 1,d.dear and 2 or 1);a.log(b(false,'Family'),d.n..b(false,': a degree.'))end
if r>=6 and r<=18 and not(d.away and not d.sch)then
local l=function(k,D)if w(100)<=k then B.lift(d,D)end end
if d.sch==2 then l(48,4);l(40,5)elseif d.sch==3 then l(45,4);l(45,2);d.bond=v(0,d.bond-4)elseif(d.edu or 1)>=2 then l(22,4)end
if d.tut then if d.craft and w(2)==1 then d.lv=G(60,(d.lv or 5)+6)else l(60,4)end end
if d.bond>=70 then l(18,w(6))end
end
if r>=18 and d.away and not d.uni then
d.r=d.r or 1
local bj=G(4,(d.edu or 1)+1)if d.r<bj and w(100)<=5+d.st[4]+d.st[2]+(d.dear and 8 or 0)+(d.ch=='work'and 5 or 0)then d.r=d.r+1;a.log(b(false,'Family'),d.n..': '..B.job(d)..'.')elseif d.r>1 and w(100)<=5 then d.r=d.r-1 end
d.cash=G(2000000,K((d.cash or 0)*1.03+dg[d.r]*(d.dear and 1.5 or 1)))
if not d.sp and r>=20 and r<=50 and w(100)<=16 then local k,E=a.Foe.somebody(nil,not d.f);d.sp={n=k,f=E,by=a.year-r+w(7)-4};B.s.due={'kn_wed',j,k}end
if d.sp and#(d.gk or{})<4 and r>=21 and(d.f and r or a.year-d.sp.by)<=43 and w(100)<=22 then
local E=w(2)==1;local k=M.freeName(E,w(8));d.gk=d.gk or{};d.gk[#d.gk+1]={n=k,f=E,b=q(),by=a.year,m=a.current(),d=G(28,a.day)};B.s.due={'kn_grand',j,k}
end
end
end
end,
[56]=function(u,M,a_,ah,b,B,Q,a,m,F,w,b2,s,v,G,q)
return function(j)local O=a.person
local d,g=M.kids[j],M.p
if not O or O.alive or not(d or j=='sp'and g or j=='far')then return false end
return u.tx(function()local ck,h=0,nil
local aL=O.homeCid and O.homeCid>0 and O.homeCid or O.home
if d then
B.fit(d)local bM=v(0,16*365+4-(q()-d.b));ck=s(bM/365)
if bM>0 then
local ef=a.year
local l,W,c=a.future(bM)a.day=l;a.date(W);a.year=c;a.elapsed=q()+bM
for bm=ef+1,c do u.emit('year_end',bm)end
end
end
local aa=j=='far'and b2(O)local aw=d and M.kidAge(d)or aa and aa.age or a.year-g.by
local bN=M.surname
local H,cC={},d and d.f or aa and aa.f or not d and not aa and g.f
local dA=d and d.st or aa and aa.st or B.mate(g)for D=1,6 do H[D]=F(dA[D],2,9)end
local cu,bl={},d and(d.away and v(0,aw-18)or 0)or v(0,aw-20)local J=d and(d.craft or bl>0 and({4,2,5,11,9,14})[B.best(d)])or aa and aa.craft or j=='sp'and(g.craft or 8)
if J then cu[J]=F((d and d.lv or 14)+bl*3,5,80)end
local dZ=d and 0.8 or aa and 0.5 or 0.9
local cs=v(6,s(O.cash*dZ))+(d and d.cash or 0)h={name=(d and d.n or aa and aa.n or g.n:match('^%S+'))..' '..bN(O.name,cC),sex=cC and 2 or 1,age=aw,m=d and d.m or 7,day=d and d.d or 1,birthY=d and d.by or a.year-aw,
stats=H,home=aL,startCid=m.S(a.hero)or O.home,familyTier=O.cash>=400 and 3 or O.cash>=80 and 2 or 1,edu=d and((d.uni and 3)or d.edu or 1)or H[4]>=7 and 3 or 2,cash=cs,chronic=0,housing='none',homeCid=0,health=F(96-v(0,aw-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=v(1,O.bagType or 1),tent=O.tent,skills={work=10+G(40,bl*3),nav=10,drive=0,count=H[4]*4},crafts=cu,travel=0,alive=true,weeksExp=bl*40,hasRec=not d or d.bond>=60 or bl>3,rentDebt=0,traits={},noKin=true,look=d and a.Face.kid(d)or nil,
}local dE,dy,dq,cx=a_.ownedHome,a_.flats,a_.bag,a.Under and a.Under.deadNpcs
for U,k in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local W=u.mods[k]if W then
if W.reset then W.reset()elseif W.unpack then W.unpack(nil)end
if W.setExtra then W.setExtra({})end
a.Scene.shut();u.coldDrop()end
end
a_.ownedHome,a_.flats,a_.bag=dE,dy,dq
if cx then a.Under.deadNpcs=cx end
local dG=j=='sp'and 0.8 or 0.5
for U,I in ipairs(ah.contacts)do I.trust=v(12,s((I.trust or 14)*dG))end
local e={next=q()+60}local cH,bs,cL,b6={},{},nil,M.kids
if j=='sp'then
bs=b6;for U,I in ipairs(bs)do B.fit(I);a.Face.kid(I)end
e.nan=B.s.nan;e.hello={'kn_widow'}elseif d then
if g and a.year-g.by<80 then cH[1]={n=g.n,f=g.f,by=g.by};h.noKin=false;aL=g.cid;h.home=aL end
local aC
for D,I in ipairs(b6)do
if D~=j then
local aV=I.n..' '..bN(O.name,I.f)local dr=ah.addContact(aV,I.f and b(false,'sister')or b(false,'brother'),aL,0);dr.trust=F(40+s(I.bond/3),40,80)if M.kidAge(I)>=16 and not aC then aC={n=aV,f=I.f}end
end
end
if aC and cs>=100 then aC.d=#b6;e.share=aC end
if d.sp and a.year-d.sp.by<85 then cL={n=d.sp.n,f=d.sp.f,by=d.sp.by,cid=aL,love=70,st=3,seen=q(),craft=w(20)}end
for U,I in ipairs(d.gk or{})do bs[#bs+1]={n=I.n,f=I.f,b=I.b,by=I.by,m=I.m,d=I.d,bond=60,edu=s((q()-I.b)/365)>=7 and 2 or 1,done=s((q()-I.b)/365)}end
else e.hello={'kn_far',O.name}end
local dB=M.gen+(j=='sp'and 0 or 1)M.p,M.kids,M.kin,M.due,M.want,M.gap,M.gen=cL,bs,cH,nil,false,q()+30,dB
B.s=e
Q.q={}a.person=h
if m.Cities()[aL]and not m.Cities()[aL].ghost then a.hero=m.cityHex(aL)end
h.start=a.hero;h.startCid=m.S(a.hero)or aL
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
m.updateRoutes()a_.syncHousing()local ec=j=='sp'and b(false,'Spouse: ')or aa and b(false,'A distant relation: ')or b(false,'Parent: ')
if a.Past then
a.Past.before={{h.birthY,ec..O.name..(d and b(false,'. Childhood was spent in this very house.')or'.')},{a.year,b(false,'Inheritance: ')..a.dollars(h.cash)..b(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b(false,'Life goes on without ')..O.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(h.startCid,6+(d and d.dear and 6 or 0))end
a.log(b(false,'A new chapter'),h.name..b(false,', ')..aw..b(false,' y. Life goes on.')..(ck>0 and b(false,' Years passed: ')..ck..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(O.name)end
if a.Clan then a.Clan.heir(O)end
for U,k in ipairs({'Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[k]and a[k].heir then a[k].heir(O)end end
if d then a.Temper.give(d.ch)end
if bl>0 and h.startCid then a.Jobs.begin(h,h.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',h.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[57]=function(u,M,A,ad,b,B,a,F,w,s,br,v,G,q,d1)
return function()local h,d=a.person,M.kids[M.sel]if not d then a.screen='family';return end
B.fit(d)local r=M.kidAge(d)a.header(d.n..', '..r,(d.f and b(false,'born ')or b(false,'born '))..string.format('%02d.%02d.%d',d.d or 1,d.m or 1,d.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(d),r,d.bond>=60 and 1 or d.bond<25 and 2 or nil)a.text(136,72,b(false,'Closeness ')..d.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,s(326*F(d.bond,0,100)/100),8)local e=d.away and r>=18 and not d.uni and B.job(d)..'. 'or''
e=e..(r<7 and b(false,'For now the lessons are a spoon, stairs and words.')or b(false,'Education: ')..B.learning(d)..'.')..(d.craft and e==''and' '..b(false,'Drawn to a trade: ')..A.craftName(d.craft)..'.'or'')
..(d.sp and' '..b(false,'Family: ')..d.sp.n..(d.gk and b(false,', children ')..#d.gk or'')..'.'or'')a.wrapAt(e,136,116,330,21,4)a.text(16,204,b(false,'Character: ')..B.trait(d),448,17)local c=d1(d,230)if d.away then
a.btn(8,c,464,56,b(false,'Write a letter · 30 min'),function()
if(d.day or-9)>q()-7 then a.err=b(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
u.tx(function()d.day=q();d.bond=F(d.bond+4,0,100)end)a.err=b(false,'Closeness +4.')end);c=c+64
if r>=18 then
a.btn(8,c,464,56,b(false,'Send money · ')..a.dollars(ad.part(0.1,10,50000)),function()B.give(d)end);c=c+64
a.text(16,c,b(false,'Savings of their own ')..a.money(d.cash or 0),448,18);c=c+30
end
elseif d.sch~=3 then
local function c1(cb,bb,a3)return function()if not br()then a.err=b(false,'The children are at home and you are away.');return end
if d.day==q()then a.err=b(false,'Enough for today: bedtime.');return end
if h.energy<bb+5 then a.err=b(false,'Not enough energy.');return end
if not a.Week.spend(cb)then return end
u.tx(function()d.day=q();h.energy=h.energy-bb;a3()end)end
end
a.btn(8,c,464,56,r<10 and b(false,'Play · 1 h')or b(false,'Walk and talk · 1 h'),c1(60,4,function()
d.bond=F(d.bond+4,0,100);h.stress=v(0,(h.stress or 0)-8);h.mood=F((h.mood or 60)+6,0,100)local D=w(6);local bk=w(14)==1 and B.lift(d,D)a.err=b(false,'Closeness +4, stress -8.')..(bk and' '..A.statNames()[D]..' +1.'or'')end));c=c+64
if r>=8 then
a.btn(8,c,464,56,b(false,'Teach your craft · 2 h'),c1(120,10,function()local bj,b8=8,0
for J,Z in pairs(h.crafts or{})do if Z>b8 then bj,b8=J,Z end end
if d.craft~=bj then d.craft,d.lv=bj,0 end
d.lv=G(v(5,s(b8*0.7)),(d.lv or 0)+1);d.bond=F(d.bond+2,0,100)
a.err=A.craftName(bj)..': '..d.lv..'/100'end));c=c+64
end
end
if not d.away or B.canUni(d)then a.btn(8,c,464,56,b(false,'Upbringing and study  ›'),a.go('upbring'));c=c+64 end
a.wrap(b(false,'If your life ends, you can go on as this person.'),c+4,444,22,2)
a.bottom(a.go('family'))end
end,
[58]=function(M,b,B,a,aj,az)
return function()local d=M.kids[M.sel];if not d then a.screen='family';return end
B.fit(d);local _,r,by=B.PRICE,M.kidAge(d),b(false,' a week')a.header(b(false,'Upbringing: ')..d.n,b(false,'the children cost ')..a.dollars(M.weekCost())..by)local c=76
a.bold(16,c,b(false,'A nanny for all the little ones'),448,18)
az(8,c+26,464,B.s.nan,B.s.nan and B.s.nan.n..b(false,' · let her go')or b(false,'Hire a nanny'),a.dollars(aj(_.nan))..by..b(false,' · closeness holds, the spouse can work'),B.hire)c=c+106
a.bold(16,c,b(false,'School, ages 7 to 17'),448,18)
az(8,c+26,150,not d.sch and(d.edu or 1)>=2,b(false,'Common'),b(false,'free'),function()B.school(d,1)end)az(165,c+26,150,d.sch==2,b(false,'Private'),a.dollars(aj(_.priv))..by,function()B.school(d,2)end)az(322,c+26,150,d.sch==3,b(false,'Boarding'),a.dollars(aj(_.board))..by,function()B.school(d,3)end)
c=a.wrap(b(false,'Private: intellect and charm. Boarding: intellect and endurance, but closeness melts without you.'),c+98,444,21,2)+12
a.bold(16,c,b(false,'A tutor, ages 6 to 18'),448,18)
az(8,c+26,464,d.tut,d.tut and b(false,'Dismiss the tutor')or b(false,'Hire a tutor'),a.dollars(aj(_.tut))..by..b(false,' · intellect or the trade'),function()B.tutor(d)end)c=c+106
a.bold(16,c,b(false,'University from 17, five years'),448,18)
if B.canUni(d)then
az(8,c+26,150,false,b(false,'State'),a.dollars(aj(_.uni)),function()B.study(d,1)end)az(165,c+26,150,false,b(false,'Dear'),a.dollars(aj(_.dear)),function()B.study(d,2)end)az(322,c+26,150,false,b(false,'No exam'),a.dollars(aj(_.gift)),function()B.study(d,3)end)
a.wrap(b(false,'State: intellect 5. Dear: intellect 6, but a faster career. No exam: a building as a gift.'),c+98,444,21,2)else a.wrap(d.uni and b(false,'Already studying, until ')..d.uni.y..'.'or(d.edu or 1)>=4 and b(false,'The degree is on the wall, a little crooked.')or r<17 and b(false,'Too early. School and intellect matter now.')or b(false,'At least a school is needed, and an age under 27.'),c+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[59]=function(M,A,b,B,a,b2)
return function()local h=a.person
if not h or h.alive then a.screen='place';return end
a.header(b(false,'Who goes on'))local c=a.wrap(b(false,
'The house, the firms, the things and most of the money stay in the family. Debts and office go. For a child under 16 years will pass.'),88,444,23)+10
local C,ay=M.next(),A.statNames()local r,p=a.pager(640,#C,4)for k=r,p do
local j=C[k];local d,g=M.kids[j],M.p
local aa=j=='far'and b2(h)local H=d and B.fit(d).st or aa and aa.st or B.mate(g)local aw=d and M.kidAge(d)or aa and aa.age or a.year-g.by
a.card(8,c,464,108,function()M.continueAs(j)end)a.bold(20,c+7,(d and d.n or aa and aa.n or g.n)..', '..aw,290,21)
a.text(314,c+10,d and(d.f and b(false,'daughter')or b(false,'son'))or aa and b(false,'distant kin')or g.f and b(false,'wife')or b(false,'husband'),130,17)a.text(20,c+35,d and((aw>=18 and d.away and not d.uni)and B.job(d)or B.learning(d)..(d.craft and' · '..A.craftName(d.craft)or''))or aa and b(false,'will arrive with a single suitcase')or b(false,'the house, the children, the memory'),410,17)
local I={1,2,3,4,5,6};table.sort(I,function(t,bn)if H[t]==H[bn]then return t<bn end return H[t]>H[bn]end)a.text(20,c+58,ay[I[1]]..' '..H[I[1]]..' · '..ay[I[2]]..' '..H[I[2]]..' · '..b(false,'weakest ')..a.lower(ay[I[6]])..' '..H[I[6]],420,16)
a.text(20,c+81,d and B.trait(d)..((d.cash or 0)>0 and b(false,' · own money ')..a.money(d.cash)or'')or aa and b(false,'gets half of the money')or b(false,'the children stay with you'),420,16)a.bold(446,c+36,'›',22,28)
c=c+116
end
a.btn(8,706,464,58,b(false,'Back'),a.go('bio_end'))end
end,
[60]=function(u,ak,bp,ad,bS,Q,a,m,w,v,q)
return function(j)local g,h=bS[j],a.person;local k=ak.at(g[6])if ad.need(h,k)then return false end
if a.Week.minutesLeft()<g[7]then return a.Week.spend(g[7])end
if g[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<q()and j==10 then a.Jobs.current.leaveUntil=q()+15 end
local aW=u.tx(function()local e,aY=g[8](h,k);if not e then a.err=aY;return false end
h.cash=v(0,h.cash-k);bp.msg=e;return true
end)if aW==false then return false end
if g[7]>0 then a.Week.spend(g[7])end
if j~=1 and not Q.q[1]and w(100)<=22 then local C={'lx_soup','lx_glove','lx_twin','lx_tip'};Q.push(C[w(#C)],{c=m.S(a.hero),v=k,m=a.dollars(k)})end
return true
end
end,
[61]=function(ak,c4,b,cm,n,a,m,K)
return function()local h,x=a.person,m.city(a.hero);local S=a.Week
a.header(b(false,'The table'),x and m.title(x)..b(false,' · food ')..(ak.here()<0.95 and b(false,'cheaper than usual')or ak.here()>1.15 and b(false,'dearer than usual')or b(false,'at the usual price'))or'')
local ct=x and x.class or 1;local d=ct==1 and 1 or ct<=3 and 2 or 3
for j,k in ipairs(S.PLANS)do
local c=72+(j-1)*92
a.card(8,c,464,86,function()S.foodPlan=k;a.dirty=true end)if S.foodPlan==k then a.ink(8,c,8,86)end
a.bold(24,c+6,n(cm[k][1]),240,20);a.text(270,c+9,a.dollars(K(S.foodCost(k)*7))..b(false,' a week'),190,17,true)
a.wrapAt(S.foodPlan==k and n(c4[k][d])or n(cm[k][2]),24,c+33,436,21,2)end
a.wrap(b(false,'When money is short before payday, the table grows plainer by itself.'),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[62]=function(ak,bp,b,bS,n,a,m,s,v)
return function()local h,x=a.person,m.city(a.hero)if not x or x.ghost then a.screen='place';return end
a.header(b(false,'Pleasures'),m.title(x)..' · '..a.dollars(h.cash))local c=a.wrap(bp.msg or b(false,'Money can do more than lie still. The bigger the town, the more temptation.'),74,444,22,4)+8
c=v(c,130)local C=bp.open();local r,p=a.pager(644,#C,s((632-c)/68))for d=r,p do
local j=C[d];local g=bS[j]a.card(8,c,464,62,function()bp.go(j)end)a.bold(18,c+6,n(g[1]),320,20);a.bold(350,c+6,a.dollars(ak.at(g[6])),110,20)a.text(18,c+34,n(g[2]),440,16);c=c+68
end
a.bottom(a.go('go_walk'))end
end,
[63]=function(aH,A,a0,bA,a,F,s,aR,v,G,q)
return function(D)D=D or aR();if not D then return 99 end
local h,ci=a.person,F(D.tier or 1,1,4)local dF=v(0,s((q()-(aH.s.stu or q()))/365)-2)local O=ci==1 and 0 or G(30,dF*(ci+2))local k=A.craftLevel(h,D.craftId or 3)+(A.brainy(D.craftId)and bA.s(4)or bA.s(2))-O
k=k-((h.stress or 0)>=75 and 10 or 0)-(h.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(bA.has and bA.has('work')and 5 or 0)return k-a0[ci],O
end
end,
[64]=function(aH,b,aR)
return function()local D=aR();if not D then return''end
local k,O=aH.fit(D)if aH.s.rum then return b(false,'In the smoking room they whisper that we will be closed.')end
if k<0 then return(O or 0)>8 and b(false,'They are displeased: your knowledge is dated, go and study.')or b(false,'They are displeased: you lack skill. Warnings: ')..(aH.s.st or 0)..'.'end
if(O or 0)>=8 then return b(false,'You cope, but the young ones already know more.')end
return k>=25 and b(false,'The whole shift rests on you.')or b(false,'The bosses are pleased, as far as they can be.')
end
end,
[65]=function(aH,ad,b,a,w,dH,dN,q,dY)
return function(D)local i=aH.s.rum;aH.s.rum=nil
if D.employer~=i.e or D.cid~=i.cid then return end
if w(100)<=i.save then ad.push('ax_saved',{s2=D.employer});return end
local k=dY(D)*(i.sev and 2 or 1)aH.s.shut[dH(D)]=q()+365+w(200);aH.s.old=D
a.person.cash=a.person.cash+k
dN(b(false,'The firm has closed:'))if a.Week.acc then a.Week.acc.stopReason=b(false,'Your place of work has closed.')end
ad.push('ax_shut',{s2=D.employer,v=k,m=a.dollars(k)})end
end,
[66]=function(F,w,s,v,K)
return function(g)g.t=g.t+182
if w(1000)<=F(K(28-(g.q-50)*0.7),8,60)then return'bust'end
local i=w(100)+(g.q-50)*0.12
local ai=g.v>1000000 and 0.25 or g.v>100000 and 0.5 or 1
if i<=38 then g.v=v(1,s(g.v*0.93));return'low',0 end
local l=K(g.v*(i<=85 and 0.04 or 0.06)*ai)g.dv=g.dv+l
if i<=85 then g.v=K(g.v*(1+0.03*ai));return'ok',l end
if i<=97 then g.v=K(g.v*(1+0.2*ai));return'good',l end
g.v=K(g.v*(1+0.8*ai));return'big',l
end
end,
[67]=function(u,ad,b,an,a,G,q)
return function(j)local g,h=an.s.l[j],a.person;if not g then return{false,'You no longer hold that share.'}end
if(g.hd or-99)>q()-28 then a.err=b(false,'You helped not long ago. Let them make their own mistakes.');return false end
if h.energy<25 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
u.tx(function()h.energy=h.energy-16;g.hd=q();local bk=ad.try(4,25)and 3 or 1;g.q=G(80,g.q+bk);a.err=bk==4 and b(false,'You found a mistake in the bill and a nail in the soup. Things are going better.')or b(false,'You helped for three hours. For one of them they helped you.')end)
return true
end
end,
[68]=function(b,an,a,s,v,q)
return function()a.header(b(false,'Shares in other firms'),b(false,'worth in all ')..a.money(an.worth()))local c=78
if#an.s.l==0 then a.wrap(b(false,'None yet. Friends and acquaintances with trust from 36 will come with ideas if you have at least a little money. The better you know them, the more honest the ideas. Rich acquaintances are met in an expensive restaurant.'),c+8,444,26)end
for j,g in ipairs(an.s.l)do
a.card(8,c,464,134)a.bold(18,c+6,an.title(g)..' · '..g.pct..'%',440,20)a.text(18,c+33,(g.n==an.title(g)and''or g.n..' · ')..b(false,'paid ')..a.money(g.p)..b(false,' · worth ')..a.money(g.v),440,17)a.text(18,c+56,b(false,'profit received ')..a.money(g.dv)..b(false,' · accounts in ')..v(0,g.t-q())..b(false,' d'),440,17)
a.btn(16,c+82,220,44,b(false,'Help · 3 h'),function()an.help(j)end)a.btn(244,c+82,220,44,b(false,'Sell · ')..a.money(s(g.v*0.85)),function()a.confirm(b(false,'Sell the share?'),b(false,'A quick sale comes with a discount. A good offer sometimes comes by itself.'),function()an.sell(j)end,b(false,'Sell'))end)
c=c+142
end
a.bottom(a.go('deals'))end
end,
[69]=function(b,N,a)
return function()local ax=N.loadIndex()a.header(b(false,'Saves'))local bX=a.playing()for ar=0,5 do
local c=70+ar*100
local e=ax.slots[ar]a.card(8,c,464,94)a.bold(18,c+8,ar==0 and b(false,'Auto')or(b(false,'Slot ')..ar),130,18)if e then
a.bold(150,c+8,e.heroName..' · '..a.dollars(e.money),310,18)a.text(18,c+32,e.dateStr..' · '..e.placeName,440,17)
else
a.text(150,c+8,b(false,'empty'),310,18)end
if e then
a.btn(14,c+54,148,36,b(false,'Open'),function()if ar~=0 and ax.slots[0]then
a.confirm(b(false,'Open slot ')..ar..'?',b(false,'The current autosaved life will be replaced. If you need it, save it to a free slot first.'),function()N.loadSlot(ar)end,b(false,'Open'))
else N.loadSlot(ar)end
end)end
if bX and ar>0 then
a.btn(e and 166 or 14,c+54,148,36,b(false,'Save'),function()local function bJ()if N.saveSlot(ar,true)then a.err=b(false,'Saved to slot ')..ar..'.'end end
if e then a.confirm(b(false,'Overwrite slot ')..ar..'?',e.heroName..', '..e.dateStr..b(false,'. This save will be lost.'),bJ,b(false,'Overwrite'))else bJ()end
end)end
if e and(ar>0 or not bX)then
a.btn(318,c+54,148,36,b(false,'Delete'),function()a.confirm(b(false,'Delete this save?'),e.heroName..', '..e.dateStr..b(false,'. It cannot be restored.'),function()N.deleteSlot(ar)end,b(false,'Delete'))
end)end
end
a.bottom(a.go(bX and'menu'or'start'))end
end,
[70]=function(b,N,y,a)
return function()local ax=N.loadIndex()a.header(b(false,'Library'))a.tabs({b(false,'Heroes'),b(false,'Worlds'),b(false,'Lives')})local L={}if a.filter==1 then for bd=1,ax.nextHid do L[#L+1]=ax.heroes[bd]end
elseif a.filter==2 then for ed=1,ax.nextWid do L[#L+1]=ax.worlds[ed]end
else for j=#ax.bios,1,-1 do L[#L+1]=ax.bios[j]end end
local r,p=a.pager(640,#L,5)if#L==0 then
a.wrap(a.filter==1 and b(false,'Heroes you save in the creator appear here.')
or a.filter==2 and b(false,'Worlds you have lived in appear here.')or b(false,'Finished lives stay here.'),240,444,28)end
for d=r,p do
local o=L[d]local c=212+(d-r)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,o.name..', '..o.age,250,20)a.text(18,c+42,table.concat(o.stats,' · '),250,18)a.btn(276,c+12,92,52,b(false,'Play'),function()a.candidate=N.loadHeroTemplate(o.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),o.name..b(false,' will leave the library. Lives already started are kept.'),function()N.deleteHeroTemplate(o.hid)end,b(false,'Remove'))
end)elseif a.filter==2 then
a.bold(18,c+10,o.label..'  ·  '..o.baseYear,300,20)a.text(18,c+42,b(false,'Countries: ')..o.nations..' · '..b(false,'size ')..o.sizeId,300,18)a.btn(326,c+12,138,52,b(false,'Use'),function()a.draft=tostring(o.seed);a.pending=o.sizeId;a.mode=o.profile
a.nn=o.nations;a.nd=o.density;a.pendingChance=o.chance;a.start=o.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,o.name..' ('..o.years..')',440,20)a.text(18,c+42,o.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=o.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[71]=function(a,s,K)
return function(t,c,S,P,aF,aE,d5)a.box(t,c,S,P);a.box(t+3,c+3,S-6,P-6)local dt,du=t+S/2,c+P/2
local cU,dV=(S/2-14)*(0.46+aF*0.135),(P/2-12)*(0.46+aF*0.135)local bP={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bI(r,d)local k=s(r)%20
local i=(bP[k+1]+(bP[(k+1)%20+1]-bP[k+1])*(r-s(r)))/100*d
local x=r*math.pi/10
return dt+cU*i*math.cos(x),du+dV*i*math.sin(x)end
for o=1,3 do
local aN={}for r=0,20 do local aJ,Z=bI(r,1+(o-1)*4/cU);aN[#aN+1],aN[#aN+2]=K(aJ),K(Z+a.oy)end
if o==1 then a.g:polyline(aN)else for r=o,19,2 do a.line(aN[r*2-1],aN[r*2]-a.oy,aN[r*2+1],aN[r*2+2]-a.oy)end end
end
if aE>1 then
for k=0,aE-1 do
local r=20*k/aE+1
for d=1,9,2 do
local aJ,Z=bI(r+(d%4-1)*0.22,d/10);local g,i=bI(r+(d%4-1)*0.1,(d+1.1)/10)
a.line(aJ,Z,g,i)end
end
end
for k=0,aE-1 do
local r,dR=20*k/aE+1,20/aE
for x=1,d5 do
local aJ,Z=bI(r+dR*(0.14+0.72*((x*0.618+k*0.21)%1)),0.3+0.56*((x*0.414+0.1+k*0.17)%1))if x==1 then a.ink(aJ-3,Z-3,7,7);a.cut(aJ-1,Z-1,3,3)else a.ink(aJ-1,Z-1,3,3)end
end
end
end
end,
[72]=function(u,c8,A,b,cn,y,a,m,F,s,v,G,d_,d4)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aT,bE=u.cfg.minStartYear,u.cfg.maxStartYear
a.start=F(a.start or 1932,aT,bE)a.header(b(false,'The world')..(a.candidate and' · '..a.candidate.name or''))
local aF,aE,b0=a.pending or 1,a.nn or 2,a.nd or 5
local cA=b0+s(b0*0.7)+1
local eh=({{30,20},{40,30},{50,40},{60,50}})[aF]d_(8,68,184,124,aF,aE,cA)local cB;for U,o in ipairs(c8)do if a.start<o[1]then cB=b(o[2][1],o[2][2]);break end end
a.wrapAt(cB,204,74,264,24,3)a.text(204,150,b(false,'Up to ')..aE*cA..b(false,' towns and villages'),264,17)a.text(204,172,aF>=3 and b(false,'Takes longer to create')or b(false,'Quick to create'),264,17)
local function X(c,aV,d8)a.text(14,c,aV,150,19);a.bold(168,c-1,d8,200,20)end
X(206,b(false,'First year'),tostring(a.start))a.scale(92,236,296,a.start-aT+1,bE-aT+1,aT,bE,function(d)a.start=aT+d-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=v(aT,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=G(bE,a.start+1)end)X(300,b(false,'Map size'),({b(false,'small'),b(false,'medium'),b(false,'large'),b(false,'huge')})[aF])a.scale(26,330,428,aF,4,b(false,'small, 30 × 20'),b(false,'huge, 60 × 50'),function(d)a.pending=d end)
X(390,b(false,'Countries'),tostring(aE))a.scale(26,420,182,aE,6,'1','6',function(d)a.nn=d end)local b1=3;for d,Z in ipairs(cn)do if Z==b0 then b1=d end end
a.text(258,390,b(false,'Towns'),84,19);a.bold(346,389,({b(false,'few'),b(false,'some'),b(false,'normal'),b(false,'many'),b(false,'crowded')})[b1],124,20)
a.scale(272,420,182,b1,5,b(false,'few'),b(false,'crowded'),function(d)a.nd=cn[d]end)a.text(14,482,b(false,'Climate'),150,19)for d,W in ipairs({2,3,4,1})do
local t=8+(d-1)*117
a.card(t,508,113,90,function()a.mode=W end)if W==2 then a.pic('pine',t+56,538)elseif W==3 then a.pic('hut',t+56,538)elseif W==4 then d4(t+56,538)else a.pic('peak',t+56,538)end
a.text(t+4,570,m.profiles()[W],105,17,true)if a.mode==W then a.box(t+3,511,107,84);a.box(t+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b(false,'World code'),130,19);a.bold(168,620,a.draft==''and b(false,'random')or a.draft,270,20)
a.text(22,646,b(false,'the same code always gives the same world'),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,b(false,'Back'),a.go('pick'))a.btn(164,722,308,66,a.Story and b(false,'Next: fate')or b(false,'Start Life'),function()
if not a.candidate then A.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[73]=function(b,a,s)
return function()a.header(b(false,'World code'))a.wrap(b(false,'Write the code down or give it to a friend: with the same scales the map will be the same. An empty line means a random world.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b(false,'random')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for d=1,12 do
local e=({[10]=b(false,'Clear'),[11]='0',[12]='‹'})[d]or tostring(d)a.btn(8+(d-1)%3*157,292+s((d-1)/3)*88,150,80,e,function()
if d==10 then a.draft=''elseif d==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..e end
end)end
a.btn(8,722,464,66,b(false,'Done'),a.go('new'))end
end,
[74]=function(A,b,N,y,a,F,v)
return function()local h=a.candidate or A.reroll()local T=A.freePoints(h)
a.header(b(false,'Hero'))a.card(8,66,464,114)A.portrait(18,70,h,0.95)a.bold(130,74,h.name,336,22)a.text(130,104,(h.sex==1 and b(false,'Male')or b(false,'Female'))..' · '..a.years(h.age),210,18)a.btn(130,132,165,44,b(false,'Name'),function()y.edit=h.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(false,'Looks'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(false,'Random'),A.reroll)a.btn(160,186,148,48,b(false,'Sex'),function()h.sex=3-h.sex;h.look=a.Face.random(h.sex);if not h.custom then A.rollName(h)end end)
a.btn(312,186,78,48,b(false,'-1 y'),function()h.age=F(h.age-1,18,65)end)a.btn(394,186,78,48,b(false,'+1 y'),function()h.age=F(h.age+1,18,65)end)local d0=A.statNames()local aP=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,d0[j],172,20)a.bold(186,c+5,tostring(h.stats[j]),34,22)
a.text(14,c+32,aP[j],208,16)a.btn(224,c,60,56,'-',function()h.stats[j]=v(1,h.stats[j]-1)end)for d=1,9 do local t=278+d*13;if d<=h.stats[j]then a.ink(t,c+18,9,20)else a.box(t,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if T<=0 then a.err=b(false,'No free points: lower something first.')
elseif h.stats[j]<9 then h.stats[j]=h.stats[j]+1 end
end)end
a.bold(12,650,b(false,'Free points: ')..T,456,21,true)a.text(12,680,b(false,'from 1 to 9, 33 points for six abilities'),456,16,true)
a.btn(8,722,148,66,b(false,'Back'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b(false,'Keep the hero'),function()if T>0 and not h.warned then h.warned=true;a.err=b(false,'Free points are left. Press again if you mean it.');return end
local bd=N.saveHeroTemplate(h,a.Face.of(h))if bd then a.Guide.hid=bd;a.candidate=nil;a.screen='pick'end
end)end
end,
[75]=function(b,y,a,s)
return function()a.header(b(false,'Character Name'))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aT=y.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local bk=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local cp=y.cap and bk or aT
local bi=y.lat and 1 or 2
local function bW(ba)local U,b7=y.edit:gsub('[^\128-\191]','')if b7<24 then y.edit=y.edit..ba;y.cap=(ba==' 'or ba=='-')end
end
for D=1,#cp/bi do
local ba=cp:sub(1+(D-1)*bi,D*bi)a.btn(6+((D-1)%7)*67,156+s((D-1)/7)*68,66,66,ba,function()bW(ba)end)
end
a.btn(8,510,102,60,y.lat and'АБВ'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b(false,'Space'),function()bW(' ')end)a.btn(386,510,86,60,'-',function()bW('-')end)
a.btn(8,576,224,60,b(false,'Clear'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b(false,'Del'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(false,'Cancel'),a.go('creator'))a.btn(182,646,290,68,b(false,'Done'),function()
local e=y.edit:match('^%s*(.-)%s*$')if e~=''and a.candidate then a.candidate.name=e;a.candidate.custom=true end
a.screen='creator'end)end
end,
[76]=function(ah,y,a,m)
return function(z,c,P)local ae=ah.cityScale(m.Cities()[z])for j,i in ipairs(ae)do
a.bold(14,c+5,i[2],170,19)for d=1,10 do
local t=188+(d-1)*20
if d<=i[3]then a.ink(t,c+8,16,14)else a.box(t,c+8,16,14)end
end
a.bold(394,c+4,tostring(i[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,i[4],424,17)a.line(14,c+P-1,466,c+P-1)a.hit(0,c,480,P,function()y.scaleCid,y.scaleIdx=z,j;a.screen='city_item'end,i[2])
c=c+P
end
return c
end
end,
[77]=function(u,ah,b,y,a,m,F,R,br,v)
return function()local z=y.scaleCid or R()or 1
local x=m.Cities()[z]local ae=ah.cityScale(x)local i=ae[F(y.scaleIdx or 1,1,v(1,#ae))]if not i then br();return end
a.header(i[2],m.title(x))for d=1,10 do
local t=16+(d-1)*37
if d<=i[3]then a.ink(t,84,31,30)else a.box(t,84,31,30)end
end
a.bold(390,84,i[3]..'/10',80,26,true)local c=a.wrap(i[4],134,444,30)+10
a.bold(16,c,b(false,'Why'),448,19)c=a.wrap(i[5],c+28,444,27)+14
a.bold(16,c,b(false,'What it means for you'),448,19)
c=a.wrap(i[6],c+28,444,27)+14
local aU=R()and x.cells[1]and m.city(a.hero)if aU and R()~=z and aU.d then
local W=ah.cityScale(aU)[y.scaleIdx]if W then
a.text(16,c,b(false,'For comparison, ')..m.title(aU)..': '..W[3]..'/10',448,19)
c=c+36
end
end
if R()==z then
for U,r in ipairs(i[7]or{})do
if u.screens[r[2]]then
a.btn(8,c,464,62,r[1],function()a.open(r[2],r[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(ae[(y.scaleIdx-2)%#ae+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#ae+1 end)
a.btn(244,620,228,58,ae[y.scaleIdx%#ae+1][2]..' ›',function()y.scaleIdx=y.scaleIdx%#ae+1 end)a.bottom(function()if R()==z then a.open('place',2)else a.screen='inspect'end end)end
end,
[78]=function(ah,b,a,m,dW)
return function()local j=a.sel;local x=m.city(j);local z=m.S(j)
a.header(x and m.title(x)or m.name(j),m.title(m.country(j))..' · '..m.temp(j))if x and z then
local bg=ah.publicSummary(z)if x.ghost then
a.wrap(table.concat(bg.lines,' '),84,444,27)elseif bg.lvl>=1 then
dW(z,68,59)a.text(16,546,(bg.lvl>=2 and''or b(false,'From papers and rumours. '))..bg.popStr..' · '..((x.now or 0)>0 and m.product(x,1)or b(false,'shops and farms')),448,17)
else
a.wrap(b(false,'Hardly anything is known: it is far away and the papers do not write about it.'),84,444,28)a.wrap(bg.lines[2]..' '..bg.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(false,'On foot'),a.go('trip'))a.btn(244,590,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
else
local bx=m.W(j)local c=a.wrap((bx==0 and b(false,'Open sea')or bx and b(false,'A lake')or(m.terrain(j)..', '..m.cover(j)))..'. '..m.climate(j)..'.',84,444,28)+14
local ai=a.Great and a.Great.note(j);if ai then c=a.wrap(ai,c,444,27)+10 end
if bx and m.routeSteps(j)then a.wrap(b(false,'There is a way here: over the ice, a bridge or in your own boat. Ice holds only in hard frost, and nobody sleeps on it: reach the shore by daylight.'),c,444,27)
elseif bx==0 then a.wrap(b(false,'Salt water to the horizon. You can neither walk nor camp here. Cross it by boat, by steamer from a port or by plane, if the town is big enough.'),c,444,27)
elseif bx then a.wrap(b(false,'Fresh water. You cannot walk it: go round by the shore, look for a bridge or a boat. In hard frost the lake freezes and the way gets shorter.'),c,444,27)
else a.wrap(b(false,'Nobody lives here. You can pass through or camp.'),c,444,27)end
if a.sel~=a.hero and m.routeSteps(a.sel)then a.btn(8,590,464,62,m.W(j)and b(false,'Set off here')or b(false,'Walk here'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[79]=function(u,ak,A,ah,b,y,a,m,F,s,R,br,v,K)
return function()local h=a.person;local z=R();local x=m.city(a.hero)if not z or not x or x.ghost then br();return end
local T=a.Week.minutesLeft()a.header(b(false,'Going out'),m.title(x)..b(false,' · free ')..s(T/60)..b(false,' h ')..T%60 ..b(false,' min'))
a.wrap(y.walkMsg or b(false,'Where to go? Everything takes time: when it runs out, all you can do is sleep.'),76,444,26,4)local function aB(cb,aj,b4,a3)return function()
if b4>0 and h.energy<b4+5 then a.err=b(false,'Not enough energy. Get some sleep.');return end
if h.cash<aj then a.err=b(false,'You need ')..a.dollars(aj)..'.';return end
if not a.Week.spend(cb)then return end
u.tx(function()h.cash=h.cash-aj;h.energy=v(0,h.energy-b4);a3()end)
end
end
local function bc(dz,cc,d2)h.satiety=F(h.satiety+dz,0,100);h.mood=F((h.mood or 60)+cc,0,100);h.stress=F((h.stress or 0)+d2,0,100)end
local ae={}local function X(af,d3,a3)ae[#ae+1]={af,d3,a3}end
X(b(false,'Look around and read signs'),b(false,'1 h · learn rent and job prices'),aB(60,0,4,function()
bc(0,3,0)local cT=a.Items and a.Items.weeklyRoomRent(x)or 8
ah.record(z,'rent','$'..cT..b(false,'/wk'),b(false,'street sign'),true)local d9=K((ak.meanWeeklyWage(x)or 20)*(ak.econState(x).mult or 1))local aR=(x.now>0 and(m.product(x,1)..', ')or'')..b(false,'about $')..d9..b(false,' a week')
ah.record(z,'jobs',aR,b(false,'notice board'),true)y.walkMsg=b(false,'Rooms rent for $')..cT..b(false,' a week. The notice board: ')..aR..b(false,'. Noted in your journal.')
end))X(b(false,'Ask passers-by'),b(false,'30 min · an acquaintance and news'),aB(30,0,2,function()local cQ=a.Social and a.Social.townPeople(z)or{}local aM=cQ[(s((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%v(1,#cQ)+1]
local aV=aM and aM.name or ak.mayor({originId=z*7+a.day%5})if aM then a.Social.bond(aM,5)else ah.addContact(aV,b(false,'resident'),z,0)end
local b5=a.Events and a.Events.here(z)[1]local cy=x.services and x.services[3]and x.services[3].open>0 and b(false,'the clinic is open, from $6')or b(false,'no clinic here, people go to other towns')
ah.record(z,'clinic',cy,aV,false)local cO=a.Events and a.Events.news
y.walkMsg=aV..': «'..(b5 and(a.Events.title(b5)..b(false,' for about ')..b5.left..b(false,' weeks. '))or cO and(b(false,'Heard? ')..cO..'. ')or'')..b(false,'Our mayor is ')..ak.mayor(x)..b(false,'; ')..cy..'».'
end))X(b(false,'Canteen'),b(false,'45 min, ')..a.dollars(ak.at(2))..b(false,' · food +42'),aB(45,ak.at(2),0,function()bc(42,5,0);y.walkMsg=b(false,'Hot soup and bread. Warmer now.')end))
X(b(false,'Park or riverside'),b(false,'1 h · stress -10'),aB(60,0,0,function()bc(-2,6,-10);y.walkMsg=b(false,'An hour without hurry. Your head is clear.')end))X(b(false,'Bar'),b(false,'1 h 30 min, ')..a.dollars(ak.at(4))..b(false,' · stress -18, people'),aB(90,ak.at(4),0,function()
bc(12,10,-18)local aM=a.Social and a.Social.townPeople(z)[4]if aM then a.Social.bond(aM,4)end
y.walkMsg=aM and(b(false,'You got talking at the bar: ')..aM.name..'.')or b(false,'Noisy and warm, and nobody is in a hurry.')
end))X(b(false,'Restaurants and pleasures'),x.class>=3 and b(false,'from a dinner to a ball: as much as you dare')or b(false,'what there is for the soul and the purse'),a.go('luxe'))
if not(a.Jobs and a.Jobs.current)then
X(b(false,'Day labour: load, carry, dig'),b(false,'4 h, energy -24 · $3, once a day'),function()if h.oddDay==a.elapsed then a.err=b(false,'You have already done odd jobs today.');return end
aB(240,0,24,function()h.oddDay=a.elapsed;h.cash=h.cash+3;bc(-12,-2,3);A.gainCraft(h,4,1)y.walkMsg=b(false,'Four hours on your feet. Paid at once: $3.')end)()end)elseif x.services and x.services[1]and x.services[1].open>0 then
X(b(false,'Reading room'),b(false,'2 h · stress -6, accounting +1'),aB(120,0,4,function()bc(-4,3,-6)if h.readDay~=a.elapsed then h.readDay=a.elapsed;A.gainCraft(h,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b(false,'Silence, a lamp, a thick book.')
end))end
if a.Scene then X(b(false,'Odd jobs'),b(false,'today\'s board, fairs, seasonal work'),a.go('gigs'))end
for d,i in ipairs(ae)do
local c=184+(d-1)*63
a.card(8,c,464,58,i[3])a.bold(18,c+6,i[1],440,20)
a.text(18,c+32,i[2],440,17)end
a.bottom(a.go('place'))end
end,
[80]=function(u,A,b,y,a,m,F,s)
return function(h)a.bold(16,88,m.name(a.hero),448,24)local co=a.Week
a.text(16,122,b(false,'Outside town · ')..m.temp(a.hero),448,18)local x=m.city(a.hero)if x and x.ghost then a.text(16,148,b(false,'The town is abandoned. No shops, no people.'),448,17)end
a.btn(8,184,464,68,b(false,'Rest: 2 hours, energy +')..(u.cfg.napEnergy or 12),function()if h.napDay==a.elapsed then a.err=b(false,'A second rest today will not help. Time to sleep.');return end
if not co.spend(120)then return end
h.napDay=a.elapsed;h.energy=F(h.energy+(u.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,h.tent and b(false,'Sleep in the tent')or b(false,'Sleep in the open'),function()co.advanceTurn(1)end)
a.btn(8,336,464,68,b(false,'Hitch a lift'),function()a.open('transit',3)end)if(h.rations or 0)>0 then
a.btn(8,412,464,68,b(false,'Eat a ration, left: ')..h.rations,function()y.eatRation()end)end
local i,aY=A.illnessRisk(h,h.tent and'tent'or'open')
a.wrap(b(false,'Risk of illness tonight: ')..s(i/10)..','..i%10 ..'%'..(#aY>0 and(' ('..table.concat(aY,', ')..')')or'')..'.',500,444,25)end
end,
[81]=function(A,b,y,a,m,F,s,R,v)
return function()y.topBar(false)
local h=a.person
A.portrait(404,80,h,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,h.name..', '..A.age(h),380,24)a.text(16,118,(h.illness or 0)>0 and A.illName(h.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(false,'Now'),b(false,'Skills'),b(false,'Bag'),b(false,'Fate')})
if a.filter==1 then
local D=a.Jobs and a.Jobs.current
local ca=a.Politics and a.Politics.mayorCid>0
local dP=ca and m.Cities()[a.Politics.mayorCid]local dD=h.housing=='hotel'and b(false,'a hotel, paid for')or h.housing=='relatives'and b(false,'with relatives, free')
or h.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(false,'dormitory, $')or b(false,'room, $'))..a.Items.lease.weekly..b(false,' a week'))or h.housing=='own'and b(false,'own house')or h.tent and b(false,'a tent')or b(false,'no roof')
a.card(8,208,464,60,ca and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(false,'Work'),100,17)a.bold(18,238,ca and(b(false,'Mayor, ')..m.title(dP)..', $'..a.Politics.mayorSalary())or D and((D.posTitle or h.jobTitle or'')..', $'..D.weeklyPay..b(false,' a week'))or b(false,'unemployed'),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if R()then a.screen='housing'else a.err=b(false,'Housing is found in towns.')end end)a.text(18,284,b(false,'Home'),100,17)a.bold(18,306,dD,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(false,'Health  ›'),h.health,100)for d=1,4 do a.hit(8,346+(d-1)*34,464,34,function()a.open('care',d)end,'care '..d)end
a.bar(386,b(false,'Energy  ›'),h.energy,100)a.bar(420,b(false,'Food  ›'),h.satiety,100)a.bar(454,b(false,'Stress  ›'),h.stress or 0,100)
a.bar(488,b(false,'Mood'),h.mood or 60,100)local l=a.Week and a.Week.diagnose(h)if l and l.btn then
a.wrap(l.body,524,444,22,4)a.btn(8,622,464,62,l.btn,l.act)else
a.wrap(b(false,'All is well: your bed and food cover the load.'),530,444,25)
a.btn(8,622,464,62,b(false,'Week plan: pace and food'),a.go('week_plan'))end
elseif a.filter==2 then
local a5={}for J=1,A.craftCount()do local Z=A.craftLevel(h,J);if Z>0 then a5[#a5+1]={J,Z}end end
table.sort(a5,function(t,c)if t[2]==c[2]then return t[1]<c[1]end;return t[2]>c[2]end)
local dw=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(false,'Education: ')..dw[h.edu or 1]..b(false,' · worked ')..(h.weeksExp or 0)..b(false,' wk'),448,18)
local c=240
if#a5==0 then c=a.wrap(b(false,'No crafts yet. They grow at work, with masters (Place → People) and on courses.'),244,444,26)+6 end
local r,p=a.pager(398,#a5,3)for d=r,p do
local J,Z=a5[d][1],a5[d][2]a.bold(16,c,A.craftName(J),250,19)a.text(270,c,A.craftRankTitle(Z),110,17)a.bold(384,c,'+'..A.craftWageBonusPct(h,J)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,s(444*F(Z,0,100)/100),8)c=c+50
end
local ay=A.statNames()
a.line(14,456,466,456)for j=1,6 do
local bm=462+(j-1)*32
a.text(16,bm,ay[j],176,19)for d=1,10 do local t=198+(d-1)*20;if d<=h.stats[j]then a.ink(t,bm+4,16,14)else a.box(t,bm+4,16,14)end end
a.bold(404,bm,tostring(h.stats[j]),60,20,true)end
a.btn(8,656,464,44,b(false,'Development: level ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local ay=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,ay[h.bagType or 0],448,21)
a.bar(240,b(false,'Weight of ')..A.maxWeight(h)..b(false,' kg'),A.curWeight(h),v(1,A.maxWeight(h)))a.bar(270,b(false,'Volume of ')..A.maxVolume(h)..b(false,' l'),A.curVolume(h),v(1,A.maxVolume(h)))local L={}if(h.rations or 0)>0 then L[#L+1]={b(false,'Ration × ')..h.rations,b(false,'food +40'),b(false,'Eat'),y.eatRation}end
if(h.meds or 0)>0 then L[#L+1]={b(false,'Medicine × ')..h.meds,b(false,'removes one degree of illness'),b(false,'Take'),y.takeMeds}end
if h.tent then L[#L+1]={b(false,'Tent'),b(false,'sleep on the road +48, not +24')}end
local bF={}for al,g in pairs(a.Items and a.Items.bag or{})do if g>0 and a.Items.def(al)then bF[#bF+1]=al end end
a.Items.tidy()table.sort(bF,function(r,p)local t,c=a.Items.worn(r),a.Items.worn(p);if t~=c then return t end;return r<p end)for U,al in ipairs(bF)do
local c2=a.Items.worn(al)
local l,g=a.Items.def(al),a.Items.bag[al]local aD,T=a.Goods and a.Goods.G[al],a.Goods and a.Goods.w[al]L[#L+1]={(c2 and b(false,'Worn: ')or'')..b(l[2],l[3])..(g>1 and(' × '..g)or'')..(aD and aD.k~='now'and T and b(false,' · weeks: ')..T or''),a.Items.note(al),aD and aD.k=='now'and b(false,'Use')or a.Items.SLOT[al]and(c2 and b(false,'Take off')or b(false,'Put on'))or nil,function()if a.Items.SLOT[al]then a.Items.dress(al)else a.Goods.use(al)end end}
end
local r,p=a.pager(644,#L,5)if#L==0 then a.text(16,316,b(false,'Empty. Useful things are sold in shops.'),448,19)end
for d=r,p do
local o=L[d];local c=306+(d-r)*66
a.card(8,c,464,60)a.bold(18,c+7,o[1],o[3]and 310 or 440,19)
a.text(18,c+33,o[2],o[3]and 310 or 440,16)if o[3]then a.btn(338,c+6,128,48,o[3],o[4])end
end
else
local bT=a.Past
local c=a.wrap(A.bioLines(h)[1]..'. '..A.bioLines(h)[3]..'.',208,444,22,2)+4
local c0=bT.vetText(h)if c0 then a.bold(16,c,c0,448,18);c=c+26 end
for U,c_ in ipairs(a.Story.traitLines(h))do
if c<400 then a.bold(16,c,c_[1],448,18);c=a.wrap(c_[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#bT.life,1,-1 do
local o=bT.life[j]if c>500 then break end
a.bold(16,c,tostring(o[2]),56,18)c=a.wrapAt(o[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(false,'The whole fate and the years before'),function()a.open('life',1)end)a.btn(8,612,228,54,b(false,'Story and goal'),a.go('fate'))a.btn(244,612,228,54,b(false,'Chronicle'),function()a.open('journal',1)end)
end
y.dock()end
end,
[82]=function(u,b,y,a)
return function()y.topBar(false)local h=a.person
a.bold(16,84,b(false,'Affairs'),220,24)a.bold(240,84,a.dollars(h.cash),224,24)local a9={}u.emit('deal_cards',a9)local r,p=a.pager(644,#a9,7)for d=r,p do
local c=124+(d-r)*73
a.card(8,c,464,67,a9[d][2])local U,b7=a9[d][1]:gsub('[^\128-\191]','')if b7>40 then a.wrap(a9[d][1],c+10,416,22,2)else a.text(20,c+21,a9[d][1],416,20)end
a.bold(446,c+18,'›',22,28)end
y.dock()end
end,
[83]=function(ah,b,N,y,a,m,F,dx,s,R,dM)
return function()
y.topBar(false)a.bold(16,84,b(false,'Journal'),448,24)a.tabs({b(false,'Chronicle'),b(false,'Town notes'),b(false,'Contacts'),b(false,'Papers')})if a.filter==1 then
local cZ=(a.logPages or 0)*N.pageSize+#(a.logbook or{})
local r,p=a.pager(646,cZ,4)if cZ==0 then a.text(16,230,b(false,'Nothing has happened yet.'),448,20)end
for d=r,p do
local c=210+(d-r)*108
local o=dM(d)local eb,aP=o:match('^(.-) · (.*)$')a.text(16,c,eb or'',440,16)
a.wrap(aP or o,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local z=m.S(a.sel)or R()local cr=z and ah.ensureCity(z)or{}a.bold(16,210,z and m.title(m.Cities()[z])or m.shortPlace(a.sel),448,21)local aS={}for d in pairs(cr)do aS[#aS+1]=tostring(d)end
table.sort(aS)local r,p=a.pager(646,#aS,5)for d=r,p do
local E=cr[aS[d]]local c=242+(d-r)*80
local aw=(a.elapsed or 0)-(E.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dx(aS[d])..': '..E.val,440,19)a.text(18,c+42,E.src..' · '..(aw<=0 and b(false,'today')or aw..b(false,' d ago'))..(ah.isStale(E,aS[d]=='jobs'and'vacancy'or'price')and b(false,', may have changed')or''),440,17)
end
if#aS==0 then a.wrap(b(false,'No exact facts. Take a walk and read the signs, ask people or buy a newspaper.'),250,444,26)end
elseif a.filter==4 then
local be=a.Press.issues
if#be==0 then a.wrap(b(false,'No papers yet. A new issue comes out every month: Place → Newspaper.'),230,444,26)end
for j=#be,1,-1 do
local c=210+(#be-j)*72
a.card(8,c,464,66,function()a.Press.view=be[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(be[j].n),440,19)a.text(18,c+37,a.Press.headline(be[j]),440,17)end
else
local L={}for U,J in ipairs(ah.contacts)do L[#L+1]=J end
table.sort(L,function(t,c)if t.trust==c.trust then return t.id<c.id end;return t.trust>c.trust end)
local r,p=a.pager(646,#L,5)if#L==0 then a.wrap(b(false,'No contacts yet. See Place → People.'),230,444,26)end
for d=r,p do
local J=L[d];local c=210+(d-r)*86
local x=m.Cities()[J.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,J)a.bold(84,c+8,J.name,240,20)a.text(84,c+34,J.role..' · '..(x and m.title(x)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(J.trust)or'')..' · '..J.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,s(126*F(J.trust,0,100)/100),8)
end
end
y.dock()end
end,
[84]=function(u,A,b,y,a,m,s,R,v)
return function()local h=a.person
a.header(m.shortPlace(a.hero)..' → '..m.shortPlace(a.sel))local cX,cv=m.routeSteps(a.sel),m.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(false,'You are already here.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cX then
local cG=math.ceil(cv/5)local bb=A.stepEnergy(h,cv)local bD=v(0,h.energy-u.cfg.energyStop)local bH=v(s(v(0,(a.hour or 8)+cG-22)/14+0.99),bb>bD and 1+s((bb-bD)/60)or 0)
a.bold(16,c,b(false,'On foot ')..cG..b(false,' h')..(bH>0 and(b(false,' · nights: ')..bH)or''),448,24)a.text(16,c+36,b(false,'Energy needed: ')..bb..b(false,' of ')..h.energy..b(false,' · rations: ')..(h.rations or 0),448,18)
c=c+70
if bH>0 then
c=a.wrap(h.tent and b(false,'You will sleep in your tent.')or b(false,'You will sleep in the open: cold, and easy to fall ill. A tent or a lift is safer.'),c,444,25)+6
if(h.rations or 0)<bH then c=a.wrap(b(false,'Fewer rations than nights.'),c,444,25)+6 end
end
else
c=a.wrap(b(false,'You cannot walk here: water is in the way. You need a boat, a bridge, a train or a plane.'),c,444,27)+10
end
local bQ=a.Items
if bQ and bQ.lease and m.S(a.sel)~=bQ.lease.cid then
c=a.wrap(b(false,'You will move out: rent for the days lived is settled when you leave.'),c,444,25)+6
end
c=v(c+8,330)if cX then
a.btn(8,c,464,72,b(false,'Walk'),function()local aI=a.sel
local cD=function()y.walkTo(aI)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aI,cD)else cD()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if u.screens.transit then
if R()and m.S(a.sel)then a.btn(8,c,228,62,b(false,'Tickets'),function()a.open('transit',1)end)end
a.btn(R()and m.S(a.sel)and 244 or 8,c,R()and m.S(a.sel)and 228 or 464,62,b(false,'Hitch a lift'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[85]=function(b,N,a)
return function()a.header(b(false,'What the map shows'))local ay=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for d=1,7 do
a.btn(8,74+(d-1)*68,464,62,(a.on[d]and'●  'or'○  ')..ay[d],function()a.on[d]=not a.on[d];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(false,'Plain map (draws faster)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;N.saveIndex()end)
a.bottom(a.go('map'))end
end,
[86]=function(b,y,a,m,s)
return function()a.header(a.debug and b(false,'Calendar (debug)')or b(false,'Weather by month'),m.shortPlace(a.sel)..' · '..a.stamp(0))local cw=a.current()local bn=(m.Z(a.sel)==3 and m.O(a.sel)>=55)and 4 or m.Z(a.sel)
for D,dO in ipairs(a.calendar())do
local t=8+(D-1)%3*155;local c=80+s((D-1)/3)*118
local P=a.heat(a.sel)-a.temps[bn][cw]+a.temps[bn][D]a.btn(t,c,152,110,nil,a.debug and function()a.date(D);m.updateRoutes();a.screen='map'end or nil)a.text(t+4,c+18,dO,144,19,true)
a.bold(t+4,c+52,(P>0 and'+'or'')..P..'°',144,25,true)if D==cw then a.ink(t+16,c+94,120,7)end
end
a.wrap(b(false,'Frost and heat make the road harder and a night outside more dangerous.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(false,'Live a month'),function()y.live(30)end);a.btn(244,630,228,54,b(false,'Week plan'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[87]=function(u,b,N,a)
return function()a.header(b(false,'Menu'))
local ae={{b(false,'Saves'),a.go('slots')},{b(false,'Worlds and finished lives'),function()a.open('roster',2)end},{b(false,'Side buttons'),a.go('keys')},{b(false,'How to play'),function()a.Guide.topic=nil;a.screen='help'end},
{b(false,'Settings'),a.go('settings')},{b(false,'New life'),function()a.Guide.newGame()end},{b(false,'Exit to the start screen'),function()if a.playing()then N.saveSlot(0,true)end;a.home()end},{b(false,'Leave the game'),a.quit},
}for j,i in ipairs(ae)do a.btn(8,72+(j-1)*66,464,59,i[1],i[2])end
a.text(16,606,'Life17 '..u.ver..b(false,' · world #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[88]=function(b,N,a)
return function()a.header(b(false,'Settings'))local function bJ()N.saveIndex()end
a.btn(8,80,464,70,b(false,'Language: English'),a.otherLang)a.btn(8,160,464,70,b(false,'Side buttons: what they do'),a.go('keys'))a.btn(8,240,464,70,b(false,'Map: ')..(a.mapLite and b(false,'plain, fast')or b(false,'detailed')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bJ()end)
a.btn(8,320,464,70,b(false,'World events: ')..(a.noEvents and b(false,'off')or b(false,'on')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(false,'Program status'),a.go('diagnostics'))a.btn(8,490,464,60,b(false,'Debug: ')..(a.debug and b(false,'on')or b(false,'off')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[89]=function(u,b,N,a,s)
return function()a.header(b(false,'Program status'))local cM=a.mem()local ae={{'Lua',tostring(_VERSION)},{b(false,'Version'),u.ver},{b(false,'Memory'),cM and(s(cM)..' KB')or'—'},
{b(false,'Memory peak'),a.highGC and(s(a.highGC)..' KB')or'—'},{b(false,'Code packed'),u.lean==nil and'—'or u.lean and b(false,'yes')or b(false,'no')},{b(false,'Reads and writes'),N.ioReads..' / '..N.ioWrites},
{b(false,'Save size'),N.lastSaveBytes..' B'},{b(false,'World'),'#'..a.seed..', '..(a.totalHex or 0)},}for j,i in ipairs(ae)do
local c=78+(j-1)*47
a.text(16,c,i[1],260,20);a.bold(280,c,i[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b(false,'Free memory'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[90]=function(u,ac,b,dh,n,bC,a,s,G)
return function()local x=ac.topic and bC[ac.topic]if not x then
a.header(b(false,'How to play'))local k=#bC
local P=G(68,s(618/s((k+1)/2)))for d,l in ipairs(bC)do
local t,c=8+(d-1)%2*234,72+s((d-1)/2)*P
a.card(t,c,d==k and k%2==1 and 464 or 230,P-4,function()ac.topic=d end)
a.bold(t+12,c+7,n(l[1]),d==k and 440 or 210,19);a.text(t+12,c+P-33,n(l[2]),d==k and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(n(x[1]))local c=80
if x[3]then for U,e in ipairs(x[3])do local cY=#x[3]>=5;c=a.wrap(n(e),c,444,cY and 22 or 26)+(cY and 12 or 16)end
else
local cI=a.playing()and a.person.alive
local q=cI and ac.nextStep()local cj=0
for d,e in ipairs(dh)do
local cz=cI and e[3](a.person)a.box(14,c+2,20,20);if cz then a.ink(18,c+6,12,12)end
a.bold(46,c,n(e[1]),420,20)if not cz and cj<4 then cj=cj+1;c=a.wrapAt(n(e[2]),46,c+27,418,22,3)+8 else c=c+36 end
if d==q and e[4]and u.screens[e[4]]then a.btn(46,c,240,42,b(false,'Go there'),function()ac.topic=nil;if e[4]=='place'then a.open('place',3)else a.open(e[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(false,'All topics'),function()ac.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(false,'Next'),function()ac.topic=ac.topic%#bC+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[91]=function(ac,A,b,N,a,s)
return function()
local ax=N.loadIndex()a.header(b(false,'Who will you be?'))local L={}for bd=1,ax.nextHid do L[#L+1]=ax.heroes[bd]end
if#L==0 then a.wrap(b(false,'Your heroes live here. Make the first one: name, face, abilities. The hero is kept and can begin as many lives as you like.'),90,444,28)end
local bh
a.Face.coarse=#L>5
for d,P in ipairs(L)do
if d>8 then break end
local t,c=8+(d-1)%2*234,68+s((d-1)/2)*116
if ac.hid==P.hid then bh=P end
a.card(t,c,230,110,function()ac.hid=P.hid end)if ac.hid==P.hid then a.box(t+3,c+3,224,104);a.box(t+4,c+4,222,102)end
a.Face.draw(t+8,c+18,0.76,P.note and P.note:find('%.')and P.note or a.Face.of(P),P.age)local aC,bu=P.name:match('^(%S+)%s*(.*)$')a.bold(t+92,c+14,aC or P.name,132,19);a.text(t+92,c+38,bu or'',132,18)a.text(t+92,c+64,a.years(P.age),132,17)local cq,k=1,0;for g=1,6 do if P.stats[g]>k then cq,k=g,P.stats[g]end end
a.text(t+92,c+85,A.statNames()[cq]..' '..k,134,15)end
a.Face.coarse=nil
local function cJ()a.candidate=N.loadHeroTemplate(bh.hid);return a.candidate end
if bh then
a.btn(8,540,464,66,b(false,'Play: ')..bh.name,function()cJ();a.screen='new'end)
a.btn(8,612,228,52,b(false,'Edit'),function()cJ();a.screen='creator'end)a.btn(244,612,228,52,b(false,'Remove'),function()a.confirm(b(false,'Remove the hero?'),bh.name..b(false,' will leave the list. Lives already started are kept.'),function()N.deleteHeroTemplate(bh.hid);ac.hid=nil end,b(false,'Remove'))
end)elseif#L>0 then a.text(16,560,b(false,'Tap a hero.'),448,20,true)end
a.btn(8,670,228,50,b(false,'Make a hero'),function()if#L>=N.maxHeroes then a.err=b(false,'No room left: remove somebody.');return end
A.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(false,'Somebody at random'),function()A.reroll();a.screen='new'end)a.btn(8,728,464,62,b(false,'Back'),a.go(a.playing()and'menu'or'start'))end
end,
[92]=function(bO,ac,b,N,n,a)
return function()a.header(b(false,'Side buttons'),b(false,'choose a button, then an action'))
ac.key=ac.key or'up'for j,d in ipairs({'up','down'})do
local t=8+(j-1)*236
a.btn(t,74,228,70,'',function()ac.key=d end)a.bold(t+8,82,d=='up'and b(false,'Upper')or b(false,'Lower'),212,19,true)a.text(t+8,110,n(bO[a.keys[d]][2]),212,16,true)if ac.key==d then a.ink(t+8,134,212,5)end
end
local a4=math.ceil(#bO/2)for j,r in ipairs(bO)do
local t,c=8+(j>a4 and 236 or 0),154+(j-1)%a4*52
a.btn(t,c,228,46,'',function()a.keys[ac.key]=j;a.sideOff=false;N.saveIndex()end)a.text(t+8,c+14,(a.keys[ac.key]==j and'● 'or'')..n(r[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(false,'Turn pages first, if there are any'),function()a.keys.page=not a.keys.page;N.saveIndex()end)a.wrap(b(false,'In questions the lower one is yes, the upper one no.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}