return{[1]=function(w,W,db,z,b,n,a,r)
return function()a.header(b('–ë '),b('~∆BO'))local c=a.wrap(b('–ßNC‡ƒq=Dˇhu˘fËFKVoBËAZAjhHG€LMCDHÀ.'),74,444,22,3)+6
if W.free and r()<W.free then a.wrap(b('˜OÈBˇ¡ÕXMG¯VˆÈÁ‹ƒOIL’@f')..W.free-r()..'.',c,444,24);a.bottom(a.go('deals'));return end
for d,m in ipairs(db)do
local a7;for T,f in ipairs(W.past)do if f[1]==d then a7=true end end
local cK=a7 or m.last and z.age(a.person)>m.last-8
if cK then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(n(m.t)..'?',n(m.x)..' '..b('ıŒEK=yM[ ÍXE')..a.dollars(m.cost)..'.',function()w.tx(function()W.start(d);return true end);a.screen='dream'end,b('˝F—çwÈ'))end)end
a.bold(18,c+6,n(m.t)..(a7 and b(' ¬∑ ')or cK and b('„ﬁC…N')or''),330,19);a.text(350,c+7,b(' ')..a.dollars(m.cost),114,16)a.wrapAt(n(m.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[2]=function(w,W,dd,dg,b,S,n,a,l,a1,p,u,r,aA)
return function()local e=W.s
if not e then return aA()end
local m=a1(e)a.header(n(m.t),e.st and n(dd[e.st])or b(' ')..e.ch..b('  4'))if e.st then a.wrap(S.say(dg[m.id][e.st],{n=e.n,f=e.f}),84,444,28)local U=365-(r()-(e.end_ or 0))
if U>0 then a.wrap(b('¯VˆÈÈÁ‹ƒOIL’@f')..U..'.',560,444,22)else a.btn(8,596,464,54,b('–ú»J'),function()w.tx(W.another)end)end
a.bottom(a.go('deals'));return end
local L,t=m.ch[e.ch],{n=e.n,f=e.f,c=e.home}a.bold(16,74,n(L[1]),448,22)local c=a.wrap(S.say(L[2],t),104,444,23,4)+6
if r()<e.rest then
a.line(14,c,466,c);a.wrap(b('¿ÍB:@SE NG–ì‡BYHN[ÙL’@f')..e.rest-r()..b('G˙‡»UAÁ‹Cd.'),c+10,444,23);c=c+84
else
a.text(16,c,b('˜ ')..e.pr..b('  100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,p(240*e.pr/100),11);c=c+28
end
for T,f in ipairs((W.conds()))do
local aU=f[2]>=f[3]a.box(16,c+4,14,14);if aU then a.ink(19,c+7,8,8)end
a.text(40,c,f[1],290,18);a.text(336,c,f[3]==1 and(aU and b('')or b(''))or(f[4]and a.dollars(f[2])..' / '..a.dollars(f[3])or a.num(p(f[2]))..' / '..f[3]),130,18);c=c+26
end
if W.say then c=a.wrap(W.say,c+2,444,22,2)end
c=u(c+4,330)local ch=r()>=e.rest and e.pr<100
if ch then
local U=10-(r()-e.did)if U>0 then a.text(16,c+8,b('˜+ˆˇhÙL’@f')..U,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()W.work(1)end);a.bold(18,c+4,n(m.w),440,18);a.text(18,c+25,b('2 ,  -10 ¬∑  +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()W.work(2)end);a.bold(18,c+4,n(m.b[1]),440,18);a.text(18,c+25,b('3ÙdF~HDI-18„ﬁËB')..W.odds()..b('%: +30,  -4'),440,16);c=c+53
end
elseif e.pr>=100 and r()>=e.rest then
local T,dw=W.conds()if dw then a.btn(8,c,464,56,b('¿'),function()if W.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b('˝SES]G˙DJ”IFw…YUEƒÛ'),c,444,22)+6 end
end
a.text(16,c+4,b('˙Á÷ﬂST:'),440,17);c=c+27
for j,k in ipairs({10,100,1000})do a.btn(8+(j-1)*156,c,150,44,a.dollars(k),function()if not W.save(k)then a.err=b('˛¡ .')end end)end
c=c+50
a.btn(8,c,464,44,e.auto and b('Ï&Q[ TˆR+Sˆ:@')or b('Ï&Q[ TˆR+Sˆ:RN'),function()w.tx(function()e.auto=not e.auto or nil;return true end)end);c=c+50
if c<=610 then
local b0=m.id=='br'and l.S(a.hero)~=e.c
if b0 then a.btn(8,c,228,44,b('¿Ó»∆T'),function()a.sel=l.cityHex(e.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(b0 and 244 or 8,c,b0 and 228 or 464,44,b('˙D÷'),function()a.confirm(b('˙D÷?'),b('˙ÁUœCUAÒ‘[G–ì~RVhRCN.'),W.drop,b('˙'))end)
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
[4]=function(w,aY,b,g,S,n,a,x,bv,r,cf)
return function(F,j)
local i,m=g.of(F),g.DO[j]if not i or not m or i.m=='gone'or r()-(i.d or-99)<14 then return false end
local aU=m[6]or m[5];if j==2 then aU=m[5]end
if(j==2 or j==5)and aU and not aU(i)then a.err=b('˜d —çwÿÁ].');return false end
local k=m[2](F)
if bv(F,k)or not a.Week.spend(90)then return false end
return w.tx(function()i.d=r();aY.payFrom(F,k)local v,cj;if x(100)<=m[3](F,i)then v,cj=m[4](F,i)else v,cj=m[5](F,i)end
g.say=S.say(v,cf(F))..(cj or'');a.log(b('˜'),n(m[1])..'. '..g.say)
return true
end)end
end,
[5]=function(w,aY,b,g,ak,am,S,a,x,dH,bv,r,cf)
return function(F,k)local i,h=g.of(F),a.person
if not i or i.m=='gone'or r()-(i.d or-99)<14 then return false end
if k<=0 or bv(F,k)or not a.Week.spend(60)then return false end
return w.tx(function()i.d=r();local f=k/g.ask(F);local t=cf(F)if i.foe then g.say=S.say(am('¬´–í–∞–º? –õ—É—á—à–µ —Å–æ–∂–≥—É¬ª, {—Å–∫–∞–∑–∞–ª|—Å–∫–∞–∑–∞–ª–∞} {n} –∏ {–¥–æ—Å—Ç–∞–ª|–¥–æ—Å—Ç–∞–ª–∞} —Å–ø–∏—á–∫–∏. –°–ø–∏—á–∫–∏ –æ—Ç—Å—ã—Ä–µ–ª–∏.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),t);return true end
if f>=1 then
aY.payFrom(F,k);dH(F,i,130+x(80));ak.addFame(F.cid,4)g.say=S.say(am('{n} {–ø–æ—Å—Ç–∞–≤–∏–ª|–ø–æ—Å—Ç–∞–≤–∏–ª–∞} –ø–æ–¥–ø–∏—Å—å –∏ {—É–Ω—ë—Å|—É–Ω–µ—Å–ª–∞} –∫–æ—Ç–∞. –£–ª–∏—Ü–∞ –≤–∞—à–∞: –≥–æ–¥–∞ –Ω–∞ —Ç—Ä–∏, –ø–æ–∫–∞ –Ω–µ –ø—Ä–∏–¥—ë—Ç –∫—Ç–æ-—Ç–æ –Ω–æ–≤—ã–π.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),t)
a.Past.add(b('€ÀUWL&f')..i.n..', '..a.dollars(k)..'.')elseif f>=0.75 then g.say=S.say(am('{n} –¥–æ–ª–≥–æ —Å–º–æ—Ç—Ä–∏—Ç –Ω–∞ —Ü–∏—Ñ—Ä—É. ¬´–ï—â—ë –Ω–µ–º–Ω–æ–≥–æ, –∏ —è –Ω–∞—á–Ω—É —Å–æ–±–∏—Ä–∞—Ç—å –≤–µ—â–∏¬ª.','{n} looks at the figure for a long time. "A little more and I shall start packing."'),t)
elseif f>=0.4 then g.say=S.say(am('¬´–≠—Ç–æ –∑–∞ –≤–∏—Ç—Ä–∏–Ω—É? –í–∏—Ç—Ä–∏–Ω–∞ –ø—Ä–æ–¥–∞—ë—Ç—Å—è –æ—Ç–¥–µ–ª—å–Ω–æ¬ª.','"Is that for the window? The window is sold separately."'),t)else i.k=(i.k or 0)-1;g.say=S.say(am('{n} —Å–º–µ—ë—Ç—Å—è —Ç–∞–∫, —á—Ç–æ –ø—Ä–∏—Ö–æ–¥–∏—Ç –∫–æ—Ç –ø–æ—Å–º–æ—Ç—Ä–µ—Ç—å.','{n} laughs so hard that the cat comes to see.'),t)end
a.log(b('˜'),a.dollars(k)..'. '..g.say)return true
end)end
end,
[6]=function(aY,b,g,n,dp,a,E,p,u,r,K,aW,ee)
return function()local F=aY.firms[E(aY.selIdx,1,u(1,#aY.firms))];local i=g.of(F)if not F then a.screen='business';return end
a.header(b('˜'),F.name)
if not i or i.m=='gone'then a.wrap(i and b('–£Ÿ˘B G–¶UÈÁ‹L»ƒF‹DC√EXE…DN.')or b('¿ÍBƒ ÃI~&G¯XEŸ?'),84,444,27);if g.say then a.wrap(g.say,200,444,24,6)end;a.bottom(function()g.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=F.cid,fem=i.f})a.bold(136,74,i.n,330,22);a.text(136,102,(i.foe and b(' ')or n(dp[i.t]))..', '..ee(i),332,17)a.text(136,128,i.m=='war'and b('–ò¡P∆˘U')or i.m=='pact'and b('–¢œhVj E˘U')or b('–¢jN T y]'),332,17)
a.text(136,152,b('ıBX ÂÌ')..K(i.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,p(326*i.sh/100),10)local dB,dT=g.mult(F)local c=a.wrap(g.say or b('¿ÀQSh')..K(dB*100)..b('% Yr]EJF˘UB')..K(dT*100)..b('%G˝Xˆ“‘W·&CSF˘UFOˆˇhAZBL&T.'),202,444,22,4)+6
c=u(c,296)local U=14-(r()-(i.d or-99))if U>0 then a.wrap(b('˜+ˆˇh~ÙL’@f')..U,c,444,23);a.bottom(function()g.say=nil;a.screen='business'end);return end
for j,m in ipairs(g.DO)do
local k,D=m[2](F),m[3](F,i)
a.btn(8,c,464,48,'',function()g.act(F,j)end)a.bold(18,c+4,n(m[1]),440,18);a.text(18,c+25,(k>0 and a.dollars(k)or b('’@UŒ'))..' ¬∑ '..(D>=100 and b('=ÒT')or b(' ')..D..'%')..b(' ¬∑ 1,5 '),440,16);c=c+53
end
g.sum=g.sum or aW(g.turn(F)*2)a.text(16,c+2,b('€À÷SEL&TGıB˘Uf')..a.dollars(g.sum),448,17);c=c+26
local I=aW(g.turn(F)*0.5)a.btn(8,c,110,44,'-'..a.money(I),function()g.sum=u(5,g.sum-I)end);a.btn(124,c,110,44,'+'..a.money(I),function()g.sum=g.sum+I end)
a.btn(240,c,232,44,b('¿'),function()g.bid(F,g.sum)end)a.bottom(function()g.say=nil;a.screen='business'end)end
end,
[7]=function(w,b,g,ak,a,l,E,p,ap,aq,a6,ae)
return function()local h,A=a.person,l.S(a.hero);local v=A and l.Cities()[A]if not v or v.ghost or(v.class or 1)<3 then a.err=b('–ë◊ YÂ ˆPÕÊ^›e:P@L…UALQPPJUÛ');return false end
if h.traits and h.traits.record then a.err=b('˜W·ˆÕ◊ YÂI…Ë‘G˙OMFVj«F‰ˇÛ');return false end
if a6(g.BANK)then return false end
return w.tx(function()
aq(g.BANK);g.s.b={c=A,cap=g.BANK-g.CHARTER,dep=0,lv=2,tr=E(42+p(ak.getFame(A)/4),20,65),own=0,w=0,y=a.year}ap(b('–ë'),ae(A)..b(':@ÒAYÂG¿LƒP‡*o¡ÈuNq‰ZrÓQFCuBN Q.'))
if a.Past then a.Past.add(b('˙ÂWÿh◊Fe ')..ae(A)..'.')end
return true
end)end
end,
[8]=function(b,aG,g,ak,a,ap,u,G,aq,K,aW,ae)
return function(aX)local s,h=g.s.b,a.person;if not s then return 0 end
local cg=K((s.own or 0)+s.dep*0.04);local au=G(h.cash,cg);aq(au)ak.addFame(s.c,-35);if g.s.p then g.s.p.cr=u(5,g.s.p.cr-15)end
if(s.own or 0)>0 or s.lv==3 or au<cg then aG.openCase(s.c,b('˛OÕ◊T'),aW(u(500,(cg-au)*0.2)),30+((s.own or 0)>s.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b('–õÔÕ◊Fe ')..ae(s.c)..'.')end
ap(b('–ë'),ae(s.c)..': '..aX);g.s.b=nil
return au
end
end,
[9]=function(b,bV,g,S,a,E,x,b6,ap,u,K,bw)
return function(s,ac)local o,m=b6(s.c),bV[s.lv]local cN=g.loans(s)local aE=g.depTarget(s);s.dep=u(0,K(s.dep+(aE-s.dep)*(aE>s.dep and 0.06 or 0.14)))
local au=cN*m[3]/52-s.dep*0.045/52-35-(s.cap+s.dep)*0.011/52
local a9=x(8)==1 and cN*x(9)/1000*m[4]*(o=='decline'and 3 or o=='boom'and 0.5 or 1)or 0
if a9>s.cap*0.02 then ap(b('–ë'),b('˝X&ﬁJ BO&˘P ~&“—ÑG˜p◊E')..a.dollars(K(a9))..'.')end
s.w=bw(K(au-a9));s.cap=K(s.cap+s.w)local cS=(s.own or 0)/u(1,s.cap)s.tr=E(s.tr+(s.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[s.lv]-(cS>0.25 and 0.5 or 0)-(o=='decline'and 0.3 or 0)+(60-s.tr)*0.004,2,95)if ac then ac.bizProfit=(ac.bizProfit or 0)+s.w end
if s.cap<u(2000,s.dep*0.03)then g.ruin(b('ÿ@UŒRC·J”FCuZpIÁÛ'));if ac then ac.stopReason=b('ı  ')end;return end
local d=m[5]*(o=='decline'and 3 or 1)*(s.tr<35 and 3 or s.tr>70 and 0.6 or 1)*(cS>0.4 and 2.5 or 1)
if s.dep>s.cap and x(10000)<=d and not S.q[1]then
g.run(s);if ac then ac.stopReason=b('–£PŒE◊ÌL+IE‡')end
end
end
end,
[10]=function(g,a,l,r,dV,K)
return function()local A=l.S(a.hero);if not A or l.Cities()[A].ghost then return{}end
local L=g.cache;if L and L.c==A and L.d==r()and L.n==#g.s.r then return L.l end
local C,bN={},{[A]=true}for T,i in ipairs(g.s.r)do if i.a==A then bN[i.b]=true elseif i.b==A then bN[i.a]=true end end
for T=1,5 do
local bi=l.roadPath(l.cityHex(A),function(j)local f=l.S(j);return f and not bN[f]and not l.Cities()[f].ghost end)if not bi then break end
local aE=l.S(bi[1]);bN[aE]=true
local q,c=l.Cities()[A],l.Cities()[aE]local V=q.railNet and q.railNet==c.railNet and q.station and c.station or false
if#bi<=16 then C[#C+1]={b=aE,path=bi,old=V,cost=K(dV(A,aE,bi)*(V and 1.15 or 1)),full=g.railFull(A,aE,#bi-1)}end
if a.pause then a.pause()end
end
g.cache={c=A,d=r(),n=#g.s.r,l=C}return C
end
end,
[11]=function(w,b,g,a,l,ap,aq,K,a6,aW)
return function(f)local e,A=g.s,l.S(a.hero)if#e.r>=4 then a.err=b('–ßNCeFBƒ ~oG¿«ˆÈ&DﬁC…KN.');return false end
local aB=f.old and f.cost or aW(f.cost*0.2);if a6(aB)then return false end
return w.tx(function()aq(aB);local i={id=e.n,a=A,b=f.b,path=f.path,cost=f.cost,full=K(f.full),p=f.old and 100 or 0,paid=aB,q=f.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#f.path-1)}
e.n=e.n+1;e.r[#e.r+1]=i;g.cache=nil
ap(b('–ñS’=@e'),g.line(i)..(f.old and b(':@eB F√CÕ—ÑN^qD^.')or b(':*LƒhS ¡ H]GıeRt]EKZ.')))
if a.Past then a.Past.add((f.old and b('˛UBS’=@ef')or b('¯QBS’=@ef'))..g.line(i)..'.')end
return true
end)end
end,
[12]=function(aj,b,g,ak,S,l,x,ap,u,G,r,aq,K,bw)
return function(i,h,ac)
if i.p<100 then
if i.stop and i.stop>r()then return end
local k=K(i.cost*0.8/i.weeks)if h.cash<k then if not i.dry then ap(b('–ñS’=@e'),g.line(i)..b('fORt*QMFDHÌDJ.'))end;i.dry=true;return end
i.dry=nil;aq(k);i.paid=i.paid+k;i.p=G(100,i.p+100/i.weeks)if ac then ac.bizProfit=(ac.bizProfit or 0)-k end
if i.p>=99.5 then i.p=100;l.layRail(i.path);ak.addFame(i.a,20);ak.addFame(i.b,20);aj.refresh()if not S.push('mg_open',{c=i.b,id=i.id,m=g.line(i)})then ap(b('–ñS’=@e'),g.line(i)..b(':@UCYÂ.'))end
if ac then ac.stopReason=b('ıBeBYÂ')end end
return
end
local au,aw=g.take(i)if i.stop and i.stop>r()then au=0 else i.stop=nil end
au=au*(88+x(24))/100*(i.ex and 1.3 or 1);if i.ex then i.ex=i.ex-1;if i.ex<=0 then i.ex=nil end end
i.w=bw(K(au-aw));if i.w>=0 then h.cash=h.cash+i.w else aq(-i.w)end
if ac then ac.bizProfit=(ac.bizProfit or 0)+i.w end
if x(16)==1 then i.q=u(1,i.q-1)end
if i.q<=6 and x(1000)<=(7-i.q)*7 and not S.q[1]then S.push('mg_crash',{c=i.a,id=i.id,m=g.line(i)});i.stop=r()+21;if ac then ac.stopReason=b('˛≈UC∆ @e')end end
end
end,
[13]=function(g,ak,S,E,x,b6,p,u,r,aq,K,bw)
return function(f,h,ac)
f.reach=K(g.readers(f.c))local aE=g.paperTarget(f);f.circ=u(200,K(f.circ+(aE-f.circ)*(aE>f.circ and 0.045 or 0.09)+f.circ*(x(7)-4)/200))f.cr=E(f.cr+(f.tone==1 and(82-f.cr)*0.012 or f.tone==2 and(22-f.cr)*0.016 or(34-f.cr)*0.014),3,97)
local o=b6(f.c);local du=o=='decline'and 0.72 or o=='boom'and 1.2 or 1
local au=f.circ*0.042*du*(({0.97,1.1,1})[f.tone])+(f.tone==3 and 70 or 0)f.w=bw(K(au-185-f.circ*0.0135));if f.w>=0 then h.cash=h.cash+f.w else aq(-f.w)end
if ac then ac.bizProfit=(ac.bizProfit or 0)+f.w end
if p(r()/7)%8==0 then local k=f.cr>=60 and 2 or f.cr<25 and-1 or 1;for L in pairs(ak.fame)do if k<0 or ak.getFame(L)<60 then ak.addFame(L,k)end end end
if x(1000)<=(f.tone==2 and 14 or f.tone==1 and 4 or 2)and not S.q[1]then g.suit(f)end
end
end,
[14]=function(w,b,g,a,l,ap,aq,K,a6,ae)
return function()local A=l.S(a.hero);local v=A and l.Cities()[A]if not v or v.ghost or(v.class or 1)<2 then a.err=b('–óÃICV·AA =ˆFz¡ OÛ');return false end
if a6(g.PAPER)then return false end
return w.tx(function()aq(g.PAPER);local cV=K(g.readers(A));g.s.p={c=A,reach=cV,circ=K(cV*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}ap(b('–ì'),b('¿LƒR^LPSW QPR &G–ïEOÀZAX˘uL.'))
if a.Past then a.Past.add(b('˙V∆ÿÕÊ›NFe ')..ae(A)..'.')end;return true
end)end
end,
[15]=function(w,b,g,a,ap)
return function(aO,ad)
local e,h,k=g.s,a.person,0
if aO=='b'and e.b then k=g.bankValue(e.b)elseif aO=='p'and e.p then k=g.paperValue(e.p)elseif aO=='r'then local i=g.find(ad);if not i then return false end;k=g.railValue(i)else return false end
return w.tx(function()h.cash=h.cash+k;if aO=='b'then e.b=nil elseif aO=='p'then e.p=nil else local i,d=g.find(ad);if i.p>=100 then e.old=e.old or{};e.old[#e.old+1]=i.path end;table.remove(e.r,d)end
g.cache=nil;ap(b('–ëÊCD'),b('¿H◊EB')..a.dollars(k)..'.');return true
end)end
end,
[16]=function(b,g,a,p,r,ae)
return function()local e,h=g.s,a.person
a.header(b('–ëÊCD'),b('  ')..a.money(h.cash))local c=a.wrap(b('–óÃIÁ‹D»LƒÙSV^ DOœ ZA·Q[P ~^ÕYoÛ'),76,444,23)+8
local function b2(v,q,a2)a.card(8,c,464,74,a2);a.bold(20,c+8,v,430,20);a.text(20,c+40,q,430,17);c=c+80 end
local s,f=e.b,e.p
b2(b('–ë')..(s and' ¬∑ '..ae(s.c)or''),s and b(' ')..a.money(s.cap)..b(' ¬∑  ')..a.money(s.dep)..b('„R+S ')..a.money(s.w)or b(' ')..a.dollars(g.BANK)..b('„ÙCUAACLƒ'),function()a.screen='mg_bank'end)
b2(b('–ì')..(f and' ¬∑ '..ae(f.c)or''),f and b(' ')..a.num(f.circ)..b('„R+S ')..a.money(f.w)or a.dollars(g.PAPER)..b('„@UŒÈJF‡DA]'),function()g.say=nil;a.screen='mg_paper'end)
for T,i in ipairs(e.r)do b2(g.line(i),i.p<100 and b('DHM[FYVE')..p(i.p)..'%'..(i.dry and b('„RN@UŒ')or'')or i.stop and i.stop>r()and b('K’BD«')or b(' ')..i.q..b('/10„R+S ')..a.money(i.w),function()g.id=i.id;a.screen='mg_line'end)end
if#e.r<4 then a.btn(8,c+2,464,54,b('¿HÁ÷ZAÀ÷S’Ôˆ@e'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[17]=function(w,b,bV,g,n,a,aH,aJ,ae)
return function()local s,h=g.s.b,a.person
a.header(b('–ë'),s and ae(s.c)or b('Ôœ@UAA'))
if not s then
local c=a.wrap(b('–õˆAÃ‘@UFƒ@¡CP@X@eG¿ÍBiPL«F—çwCSE∆NG˛⁄BL√ˆF ~o@UIz~«PÛ'),84,444,26)+12
c=a.wrap(b('–ßt COË¡C@XFtÕÊCzIAtÈUC·¡[PW—ÑÛ'),c,444,26)+16
a.btn(8,c,464,60,b('˙ÂI◊„ ')..a.dollars(g.BANK),aH(b('˙ ?'),b('–ò  ')..a.dollars(g.CHARTER)..b('ﬁ¡ÎË&FQAAˆD≈G˙DJ]CD◊N TMJ^.'),g.openBank,b('˙')))
a.bottom(a.go('mogul'));return
end
local c=78
local function Z(t,_)a.text(16,c,t,270,18);a.bold(290,c,_,176,18);c=c+27 end
Z(b('ı '),a.dollars(s.cap));Z(b('ı ˆ'),a.dollars(s.dep));Z(b('–†◊E@X'),a.dollars(g.loans(s)));Z(b('–õ  —Ñ'),a.dollars(g.vault(s)));Z(b('¿zIB+Sˆ'),a.dollars(s.w))
aJ(c,b('˝'),s.tr,100);c=c+32
a.text(16,c,b('˛@»@X:'),440,18);c=c+26
for d=1,3 do local q=8+(d-1)*157;a.btn(q,c,150,48,n(bV[d][1]),function()w.tx(function()s.lv=d;return true end)end);if s.lv==d then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+56
local I=s.cap>=400000 and 100000 or s.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b('ı ')..a.money(I),function()g.move(I)end);a.btn(244,c,228,48,b('–ó ')..a.money(I),function()g.move(-I)end);c=c+56
c=a.wrap((s.own or 0)>0 and b('€PAÙ@UŒ ')..a.dollars(s.own)..b('G˙ —ç^ =ˆPqT.')or b('–òW—ÑBÁ‹«IA’ÕG–ïA◊ NF‰[ B¡.'),c,444,21,2)+6
a.btn(8,c,228,48,b('ı«IW—ÑB')..a.money(I),function()g.borrow(I)end);a.btn(244,c,228,48,b('ı'),function()g.borrow(-I)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b('¿H»◊„ ')..a.dollars(g.bankValue(s)),aH(b('¿H»◊?'),b('ı‡A‘W yŒUtG–úÁNÕFAƒ“ÁÛ'),function()g.sell('b');a.screen='mogul'end,b('¿')))end
a.bottom(a.go('mogul'))end
end,
[18]=function(b,g,a,l,aH,u,aW,ae)
return function()local A=l.S(a.hero)a.header(b('–ñS’=@e'),A and not l.Cities()[A].ghost and b('›eB')..ae(A)or'')local C=g.routes()if not C[1]then a.wrap(b('˙ˆBSi AÀË:RU ÿheW@ehW”+.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b('–†S ‘PXIeG˜HÌ¡R+SAATˆR+Sˆ √@UG–òULWMN@~Î‡Fu D.'),78,444,22)+8
for T,f in ipairs(C)do
a.card(8,c,464,84,aH((f.old and b('˛÷ef')or b('˜H÷ef'))..ae(f.b)..'?',f.old and b('˝Dˆˇ@eF‘I7  10Gı[WBOf')..a.dollars(f.cost)..'.'or b('˜O*«ÙDF·J]CE+SG–ïAUAuQ[FDHÌD◊NGıŒE')..a.dollars(f.cost)..'.',function()if g.lay(f)then a.screen='mogul'end end,f.old and b('˛')or b('˜')))
a.bold(20,c+8,ae(f.b)..' ¬∑ '..a.money(f.cost),430,20)local i={a=A,b=f.b,full=f.full,cost=f.cost,q=10,fare=0};local t,D=g.take(i)a.text(20,c+34,(f.old and b('À÷YVˆ')or b('VF+SI').. 10+4*(#f.path-1))..b('„ﬁDV ')..#f.path-1,430,17)
a.text(20,c+57,b('oUL yˇNPR+Sˆ ')..a.money(aW(u(0,t-D)*1.12))..b('@EJ⁄'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[19]=function(w,df,b,g,n,a,aH,aJ,p,r,aq,K,a6)
return function()local i=g.find(g.id);if not i then a.screen='mogul';return end
a.header(b('–ñS’=@e'),g.line(i))local c=82
local function Z(t,_)a.text(16,c,t,270,18);a.bold(290,c,_,176,18);c=c+29 end
Z(b('ı'),a.dollars(i.paid or i.cost))if i.p<100 then
Z(b('ıR+SˆÎDHÀ'),a.dollars(K(i.cost*0.8/i.weeks)));aJ(c,b('–ì'),i.p,100,p(i.p)..'%');c=c+36
c=a.wrap(i.dry and b('˝UŒRNG–†C«ÎJqOˆP@^].')or i.stop and i.stop>r()and b('–†Y D« ˇ¡@f')..i.stop-r()or b('–†S ‘G˝UA~« ﬂSÌi.'),c,444,25)+12
else
Z(b('¿zIB+Sˆ'),a.dollars(i.w));Z(b('˜·&C‘'),i.q..'/10')if i.stop and i.stop>r()then Z(b('¿’BD« ˇ¡@'),tostring(i.stop-r()))end
c=a.wrap(i.q<=6 and b('–†S DÂG¯BÕ ˆﬂ≈U.')or b('¿‘ILMG˜Â*‘IdUfoMCVt.'),c,444,23)+8
a.text(16,c,b('–ë:'),440,18);c=c+26
for d=-1,1 do local q=8+(d+1)*157;a.btn(q,c,150,48,n(df[d][1]),function()w.tx(function()i.fare=d;return true end)end);if(i.fare or 0)==d then a.box(q+3,c+3,144,42);a.box(q+4,c+4,142,40)end end
c=c+60
if i.q<10 then a.btn(8,c,464,52,b('¿LSÁ÷‘I¬∑ ')..a.dollars(g.railFix(i)),function()local k=g.railFix(i);if not a6(k)then w.tx(function()aq(k);i.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(i.p<100 and b('–ëH÷A‰»¬∑ ')or b('¿H»e„ '))..a.dollars(g.railValue(i)),aH(b('¿?'),g.line(i)..b('Gıi@‘ ')..a.dollars(g.railValue(i))..'.',function()g.sell('r',i.id);a.screen='mogul'end,b('¿')))
a.bottom(a.go('mogul'))end
end,
[20]=function(w,b,g,n,dq,a,aH,aJ,u,r,ae)
return function()local f=g.s.p
a.header(b('–ì'),f and ae(f.c)or b('N¡P‡DIB AU'))if not f then
local c=a.wrap(b('–ëÊ›NB∆ˆ DOÔG˝UŒ*z]MRt]FQESNÈ—çHFMWL&VqsˇˇNPÕ◊G–ò BTCVEÁ‹KDIW.'),84,444,26)+16
a.btn(8,c,464,60,b('˙V»N„ ')..a.dollars(g.PAPER),aH(b('˙V»N?'),b('˜◊FBA+jFYjRCMG¿LƒC[˘Õ‘PﬁÍ.'),g.openPaper,b('˙')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b('–¢ ')..a.num(f.circ)..b('„ B+Sˆ ')..a.dollars(f.w),448,19)aJ(104,b('˝'),f.cr,100)for d=1,3 do local q=8+(d-1)*157;a.btn(q,136,150,46,n(dq[d][1]),function()w.tx(function()f.tone=d;return true end)end);if f.tone==d then a.box(q+3,139,144,40);a.box(q+4,140,142,38)end end
local c=a.wrap(g.say or f.tone==1 and b('–ß√]hNCÒ«P¡ÕÊFAMˆ“ÁG¯E…O.')or f.tone==2 and b('˛z*HË¡[WOFBVLCNG–òÙˇCV‘PW.')or b('ı‡DAVÊœqz‡ ˆG–ßMQSI N.'),192,444,22,4)+6
c=u(c,262)local U=14-(r()-(f.d or-99))if U>0 then a.text(16,c,b('˜+ˆˇ T&ÙL’@f')..U,448,19);c=c+36
else for j,m in ipairs(g.DO)do
local eg=not m[5]or m[5]()a.btn(8,c,464,50,'',function()g.act(j)end);a.bold(18,c+5,n(m[1]),440,18);a.text(18,c+27,eg and b('2ÙdB¬∑ﬁËB')..m[2](f)..'%'or n(m[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b('¿H»N„ ')..a.dollars(g.paperValue(f)),aH(b('¿H»N?'),b('¯VhoﬁCzJFw=p»Et.'),function()g.sell('p');a.screen='mogul'end,b('¿')))
a.bottom(function()g.say=nil;a.screen='mogul'end)end
end,
[21]=function(w,b,aG,aa,a,l,X,bv,r)
return function(j)local m,o,h=aa.DO[j],aa.e,a.person
if not m or not aa.ready()or j==6 and not o.me then return false end
if(aG.prisonDays or 0)>0 then a.err=b('˙ˆBÁ‹ÊE»Ë&.');return false end
if m[2]and not X()then a.err=b('˝ —ç⁄E=EzQf')..l.title(l.Cities()[o.c])..'.';return false end
local k=m[3]and m[3]()or 0
if bv(h,k)then return false end
return w.tx(function()local e,aX=m[4](h,o,k)if not e then a.err=aX;return false end
if not a.Week.spend(120)then return false end
h.cash=h.cash-k;o.did=r();aa.say=e
a.log(b('˝'),aa.name(j)..'. '..e);return true
end)end
end,
[22]=function(b,aa,a,l,p,X,dN,u,ce,r)
return function()local o=aa.e;if not o then a.screen='deals';return end
a.header(b('˝'),ce(o))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=o.n,cid=o.c,fem=o.f,age=(o.end_ or a.year)-o.by},o.cl>=70 and 1 or o.cl<25 and 2 or nil)a.bold(136,74,o.n,330,22)
local bh=aa.title(o):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(bh..', '..(o.end_ or a.year)-o.by..b(' .'),136,102,330,21,1)a.text(136,126,b('–ñ¡: ')..l.title(l.Cities()[o.c])..(o.wed and b('„WtW ')..o.wed or''),332,17)
a.text(136,150,b('˝ ')..o.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,p(o.cl*3.14),12)local c=204
if aa.say then c=a.wrap(aa.say,c,444,23,4)+6
else for d=#o.hist,u(1,#o.hist-3),-1 do a.bold(16,c,tostring(o.hist[d][1]),56,17);a.text(78,c,o.hist[d][2],384,17);c=c+23 end end
c=u(c+6,306)local function b1()aa.say=nil;a.screen='deals'end
if o.st then a.wrap(o.st=='dead'and b('˝≈BNG–òDjA·JpFOÓ»“LIi.')or b('€@‹…SpG–úÁNÕFˇ¡*z¡ YÂT.'),c,444,25);a.bottom(b1);return end
if o.me or o.owe then a.text(16,c,o.me and b('€@Xœ ')..a.dollars(o.me)or b('ıi@Xœ ')..a.dollars(o.owe),448,18);c=c+26 end
if not aa.ready()then a.text(16,c,b('–£MÃIVBL’@f').. 14-r()+o.did,448,18);a.bottom(b1);return end
for j,m in ipairs(aa.DO)do if j<6 or o.me then
local e=m[2]and not X()and b('ÊEAD')or j==4 and b(' ')..a.dollars(dN())..b('Î~')or m[3]and a.dollars(m[3]())or b('2 ')if m[2]and not X()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()aa.doit(j)end)end
a.bold(18,c+5,aa.name(j),444,18);a.text(18,c+27,e,444,16);c=c+55
end end
a.bottom(b1)end
end,
[23]=function(dh,cn,b,dk,n,a,ds,dt,p,u,G)
return function()local e,h=dh.s,a.person
local bQ=a.Family.surname(h.name,false)a.header(b('–†: ')..bQ,b('KXUC')..#e.heads+1)a.text(16,78,b('–ß√IHB')..e.hon,230,18);a.box(250,82,214,12);local M=p(dt(e.hon)*1.07);a.ink(e.hon>=0 and 357 or 357-M,82,u(1,M),12)
local c=106
if e.relic then a.text(16,c,b('–ò ˇÌ^~f')..n(dk[e.relic][1]),448,18);c=c+26 end
if e.will then c=a.wrap(n(ds[e.will.k])..(e.will.k=='rich'and a.dollars(e.will.n)or'')..b(',  ')..e.will.by..b(' '),c,444,23,2)+4 end
local C=e.heads
local t,s=a.pager(644,#C,4)for j=t,s do
local f=C[#C+1-j]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=f.n,cid=1,fem=f.f,age=G(70,f.d-f.b)})a.bold(122,c+10,f.n,340,20);a.text(122,c+38,f.b..'‚Äì'..f.d..' ¬∑ '..n(cn[f.k]or cn.plain),340,18)
if f.w then a.wrapAt('¬´'..f.w..'¬ª',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[24]=function(w,as,b,aG,g,n,a,l,x,G,r)
return function()local e,h=g.s,a.person
if not e.k or e.fin or e.n>=3 or r()-(e.did or-99)<28 then return false end
if(aG.prisonDays or 0)>0 or not l.S(a.hero)then a.err=b('˝ —ç⁄E=EI›eÛ');return false end
if not a.Week.spend(120)then return false end
return w.tx(function()e.did=r()if as.try(e.k=='med'and 5 or e.k=='doc'and 4 or 6,10)then e.q=G(100,e.q+8);e.next=G(e.next,r()+10+x(20));g.say=b('¯MÌ=dG¯BÙ-wƒM[.')else e.next=e.next-40;g.say=n(({{'ıiﬁJpIA&ŒE…ÓJG–¢ﬁˆ[F⁄B=ˆ.'},{'¿X OVeFRr’U ~oFAY EK~Û'},{'¿DG¯E∆d“LIÁCY«W oLÃ^.'}})[x(3)])end
return true
end)end
end,
[25]=function(dc,b,af,g,S,n,a,p,G,r)
return function()local e=g.s;if not e.k then a.screen='deals';return end
local f=af[e.k]a.header(b('–¢'),n(f[1]))local c=a.wrap(n(f[2]),84,444,27)+14
a.text(16,c,b('˜+VRUf')..G(3,e.n)..b('  3'),448,19);c=c+30
a.text(16,c,b('¿'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,p(260*(e.q or 0)/100),9);c=c+40
for j=1,G(3,e.n)do a.ink(18,c+8,7,7);c=a.wrapAt(n(S.defs['sq_'..e.k..j].t),38,c,420,24,1)+6 end
if e.fin then a.wrap(n(dc[e.fin]),c+8,444,26)
else
if g.say then c=a.wrap(g.say,c+8,444,24,4)+8 end
local U=28-(r()-(e.did or-99))if e.n<3 then if U>0 then a.text(16,c+8,b('–ò»VBÁ‹L’@f')..U,448,18)else a.btn(8,c+8,464,58,n(f[3])..b(' ¬∑ 2 '),function()g.search()end)end
else a.wrap(b('˙DJ[r+&hG˙*z¡Wi.'),c+8,444,25)end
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
[27]=function(b,g,ak,bY,n,a,l,E,a1,x,p,aN)
return function(cZ)local e,m,h=g.s,a1(),a.person;if not m then return''end
local f=e.q+x(17)-9
e.fin=f>=80 and 3 or f>=48 and 2 or 1
local ah=({4,18,40})[e.fin]for L,v in ipairs(l.Cities())do if not v.ghost and v.country==l.C(a.hero)then ak.addFame(L,cZ==1 and p(ah/4)or L==l.S(a.hero)and ah or p(ah/2))end end
e.inc=({1,10,35})[e.fin]+p(aN(m)/8)*e.fin;e.left=({40,250,700})[e.fin]
h.mood=E((h.mood or 60)+({-8,15,35})[e.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[e.fin])end
if a.Clan and e.fin>=2 then a.Clan.s.m.opus=n(m.t)end
a.Past.add((e.fin==3 and b('˝SEAJ”f')or e.fin==2 and b('˝SEAsuUf')or b('˝SEAƒEHœf'))..n(m.t)..'.',true)
return n(bY[m.id][e.fin])..(cZ==1 and b(' –êjBˇ‘@ErG€ ˇNC√CEt.')or'')end
end,
[28]=function(w,as,b,aG,g,a,a1,x,p,G,r,dU,ch,aN,bl)
return function(av)local e,m,h=g.s,a1(),a.person
if not ch()or(aG.prisonDays or 0)>0 then return false end
if av==3 then
local k=g.fee();if as.need(h,k)or not a.Week.spend(60)then return false end
return w.tx(function()h.cash=h.cash-k;e.did=r();local f=e.q;g.say=(f>=70 and b('–óQÍÈXJ*«Io‘qK‰ZP~G')or f>=48 and b('–óQÍWÓJf˚–ñÿ¸G–òrÓJFCXMG')or b('–óQÍrJZr~G¿Y^Ù√‹ÓJ ·J]G'))..b('€ pOZFwSG˛√Ed ')..G(100,f+4)..'/100.';dU(4);return true end)
end
if h.energy<20 then a.err=b('¯‹YÕ 20Õ~HD.');return false end
if not a.Week.spend(av==1 and 180 or 120)then return false end
return w.tx(function()h.energy=h.energy-(av==1 and 12 or 14);local bO=aN(m)if av==1 then local cG=x(100)<=35+p(bO/2)+a.Odds.s(6)*2;bl(5+p(bO/34),cG and 2 or 0);g.say=cG and b('˜Œ~P¡ ÁZ”IiG–¢CAsp ˆ.')or b('–ú+U]G–óQEL+S»…z¡[.')
else local a9=x(100)<=62-p(bO/3);bl(10+p(bO/25),a9 and-2 or 0);g.say=a9 and b('–ëDHGı ~^È√Cƒ sZp.')or b('–ëDEAKA…].')end
return true
end)
end
end,
[29]=function(z,b,af,g,bz,n,a,aN)
return function()a.header(b('˝ '),b('~]F‹ÿ¡'))local c=a.wrap(b('¿«IVFÃÊENFÿA≈G¯‹tÃE…&C35  100GıˇI·◊N[F⁄BdRCN.'),76,444,22)+8
for j,m in ipairs(af)do
local k=aN(m)if k>=bz then a.btn(8,c,464,84,'',function()a.confirm(n(m.t)..'?',n(m.x),function()g.start(j)end,b('¯'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,n(m.t),444,19);a.wrapAt(n(m.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(z.craftName(m.c[1]))..b('  ')..a.lower(z.craftName(m.c[2]))..': '..k..' / '..bz,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[30]=function(w,b,g,bY,n,a,E,a1,p,u,r,aA)
return function()local e,m=g.s,a1();if not m then return aA()end
a.header(b('˝ '),n(m.t))local c=a.wrap(n(m.x),80,444,25)+8
for j=1,5 do a.box(16,c+4,14,14);if e.fin or j<e.st then a.ink(19,c+7,8,8)end;if j==e.st and not e.fin then a.bold(40,c,n(m.s[j]),420,19)else a.text(40,c,n(m.s[j]),420,19)end;c=c+28 end
c=c+6
if e.fin then
c=a.wrap(n(bY[m.id][e.fin]),c,444,26)+10
if(e.left or 0)>0 then c=a.wrap(b('¿z]MPR+Sˆ ')..a.dollars(e.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b('¯»VCS'),function()g.s={inc=e.inc,left=e.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b('˜'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,p(176*E(e.pr,0,100)/100),10);a.text(404,c,u(0,e.pr)..'%',66,18);c=c+30
if g.say then c=a.wrap(g.say,c,444,23,4)+8 end
local U=7-(r()-(e.did or-99))
if e.turn then c=a.wrap(b('–® suUG¯BÙ-wM[.'),c,444,24)+8
elseif U>0 then a.text(16,c,b('˜+ˆˇhOÙL’@f')..U,448,18);c=c+32
else
for j,f in ipairs({{{'–†Y»ˇQS]'},{'3ÙdF~HDI-12„È+U]F‹e'}},{{'–†Y»DH'},{'2ÙdF~HDI-14„PÿCjF N JO'}},{{'¿Ó»QÀ'}}})do
a.btn(8,c,464,50,'',function()g.work(j)end);a.bold(18,c+5,n(f[1]),444,18);a.text(18,c+27,f[2]and n(f[2])or a.dollars(g.fee())..b('„WTN*OqKÁN'),444,16);c=c+56
end
end
a.btn(8,c,464,46,e.auto and b('Ï&Q[ TˆR+Sˆ:@')or b('Ï&Q[ TˆR+Sˆ:RN'),function()w.tx(function()e.auto=not e.auto or nil;return true end)end)
a.bottom(function()g.say=nil;a.screen='self'end)end
end,
[31]=function(b,af,g,n,a,ci)
return function()local e,I=g.s,g.stars();local k=0;for T,m in ipairs(af)do if I[m.id]then k=k+1 end end
a.header(b('–ò'),b('¡ ')..k..b('  ')..#af)
local c=74
if e.k then local m=af[e.k]c=a.wrap((e.st==2 and b('¿: ')or e.st==1 and b('˜j ]f')or b('€Ppf'))..n(m.t)..'. '..n(m.x),c,444,23)+6
else c=a.wrap(g.open()and b('˙‹∆F«IÁ‹*LƒCA[˘G–ó¡ ·ˆ[RŒË.')or b('–ò&CL‘P*LƒCA[˘BVh&.'),c,444,23)+6 end
for j,m in ipairs(af)do
local aK=g.open()if aK then a.btn(8,c,464,52,'',function()a.confirm(n(m.t)..'?',n(m.x),function()g.take(j)end,b('–ë'))end)else a.card(8,c,464,52)end
ci(30,c+26,13,I[m.id]);a.bold(54,c+5,n(m.t),400,18);a.text(54,c+28,n(m.x),408,15);c=c+56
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
return function()local aw={}if a.Dream and a.Dream.s and not a.Dream.s.st then aw[#aw+1]=b(' ˚')..a.Dream.title()..b('¬ª')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then aw[#aw+1]=b('¬´')..n(a.Opus.LIST[a.Opus.s.k].t)..b('¸,  ')..a.Opus.s.st..b('  5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then aw[#aw+1]=b('~∆=')end
if a.Pal and a.Pal.e and a.Pal.e.me then aw[#aw+1]=b('  ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then aw[#aw+1]=b('‰M◊]CpEi^W')end
return aw
end
end,
[34]=function(di,z,b,af,aG,g,ax,dl,n,a,l,p,u,ci,d7)
return function()local h=a.person;if not h then a.screen='start';return end
local cH=a.Clan and a.Clan.hall()or{};local bu=cH[#cH];local d=bu and bu.n==h.name and bu.k or'plain'local dY=(h.birthY or 1900)*7+a.year
a.bold(16,8,b('ı–ï–ß–ï–†¯–ò–ô –õ–ò˜–¢˙˛'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,l.shortPlace(a.hero)..' ¬∑ '..a.year..b('„ ˘Uf~∆s'),448,16,true)a.line(10,73,470,73)a.bold(16,84,n(di[d][dY%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);z.portrait(20,c+5,h,1.38)
a.bold(180,c,h.name,286,22);a.text(180,c+30,z.birthYear(h)..'‚Äì'..a.year,286,19)a.wrapAt((aG.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b('¿H~÷zŸf')..ax.came()..b(' .'),180,c+130,284,22,1)
c=304
c=a.wrap(n(dl[d]),c,448,22,3)+4
local o=a.Pal and a.Pal.alive()and a.Pal.e
if o and o.cl>=40 then c=a.wrap(b('˚–úr=^ZpIEA‰ZAe¸FVjM@≈F')..o.n..'.',c,448,22,3)+4 end
local F=a.Foe and a.Foe.e
if F and not F.st and F.h>=30 then c=a.wrap(b('˚˜ﬂtÈ…LIjM[?¸›VjMPOF')..F.n..'.',c,448,22,2)+4 end
local ah={}for j=2,#a.Past.life do local f=a.Past.life[j];if f[4]then ah[#ah+1]=f end end
for j=u(1,#ah-p((506-c)/46)),#ah do if c<520 then a.bold(16,c,tostring(ah[j][2]),54,17);c=a.wrapAt(ah[j][3],74,c,390,20,2)+3 end end
local aF=d7()if aF[1]and c<530 then c=a.wrap(b('˙DJ”f')..table.concat(aF,', ')..'.',c+2,448,21,2)+4 end
local k=ax.score()a.line(10,584,470,584);a.bold(16,594,ax.verdict(k),350,22);a.bold(376,590,k..'/100',90,28)for j=0,4 do ci(34+j*40,644,15,k>=10+j*18)end
if g.s.k then a.text(230,634,n(af[g.s.k].t)..(g.s.st==2 and b(': ')or b(': ')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[35]=function(b,af,g,ax,n,a,l,x,p,G,r,bm)
return function(h,aS,dM)local e=g.s;local k=0;for T in pairs(e.crew)do k=k+1 end
local d={4,3,1,2};local o;for T,i in ipairs(d)do o=o or e.crew[i]end
a.Past.add(b('–ëÊC⁄OUf')..n((bm()or af[1]).t)..'. '..a.dollars(aS)..'.',true)local I=a.Street and a.Street.get();if I then I.jobs=(I.jobs or 0)+3;I.rep=G(100,(I.rep or 0)+20);local a0=l.C(a.hero);if a0 then I.heat[a0]=G(100,(I.heat[a0]or 0)+35)end end
h.cash=h.cash+aS;ax.xp(60);g.s.n=(e.n or 0)+1;local dv=e.al or 0;g.close(true)g.s.due=o and{k=dM or(dv>=1 and x(2)==1 and'he_cop'or x(2)==1 and'he_back'or'he_loud'),d=r()+60+x(200),n=o.n,f=o.f,v=p(aS*0.12)}or nil
end
end,
[36]=function(w,b,g,ax,bB,n,a,E,x,p,X,u,r)
return function(i)local e=g.s;if not X()or e.crew[i]or(e.ask and e.ask[i]and r()-e.ask[i]<3)or not a.Week.spend(60)then if e.ask and e.ask[i]and not a.err then a.err=b('¯V ˆhKÌNG˜‰MCL’*≈@.')end;return false end
return w.tx(function()e.ask=e.ask or{};e.ask[i]=r()local k,F=a.Foe.somebody(nil,x(2)==1);local ea=6+x(16);local I=a.Street and a.Street.get().rep or 0
local aN=E(x(7)+p((e.cut or 40)/18)+(I>=40 and 1 or 0),1,10)if(e.cut or 40)/4+ax.s(5)<ea then g.say=k..b('f˚–óBÀˆ@Xˆ  CÙ√‹OYQ¸G–ò@ÒIsÂd.')
else e.low=u(e.low or 10,e.cut or 40);e.crew[i]={n=k,f=F and true or false,s=aN,q=x(#bB)};g.say=k..b('P@SG')..(aN>=8 and b('˙“ OÓ ˆ ¡K^G')or aN>=5 and b('˝SE=NG')or b('–óQEUING'))..b('¿: ')..n(bB[e.crew[i].q][1])..'.'end
return true
end)end
end,
[37]=function(w,b,g,ax,n,a,l,x,p,X,u,G,r)
return function()local e=g.s;if not X()then return false end
if r()-(e.sd or-9)<4 then a.err=b('¯CSTCi T@UG¿~ÁMC“z.');return false end
if not a.Week.spend(120)then return false end
return w.tx(function()e.sd=r()if x(100)<=78+ax.s(6)*2-p((e.sc or 0)/5)then e.sc=G(100,(e.sc or 0)+9+ax.s(6)+x(6));g.say=n(({{'€ =NCLF⁄BDe  NGı 2:10q 3:40.'},{'€ ÀZAYÂÀWP^qYNZA∆hÍ=.'},{'˜eBV‘ ˛ŸFRŒEXMWoBAyO U.'}})[x(3)])
else e.sc=u(0,(e.sc or 0)-6);local I=a.Street and a.Street.get();local a0=l.C(a.hero);if I and a0 then I.heat[a0]=G(100,(I.heat[a0]or 0)+5)end;g.say=b('¯Bd yOZA&&G¿z”IÀ÷ZNq”ˇQ[rX^.')end
return true
end)end
end,
[38]=function(b,af,g,n,a)
return function()a.header(b('–ëÊ OY'),b('OP*«INF…ˇ'))local c=a.wrap(g.able()and b('€LMC√ÎTG˝JCˆFO+ÌA◊G¿¡Ãf')..b('Y“¡@E”AN“ˆ.')or b('–ìe ˇ¡RC·G˜+ˆˇCSEÿÁ‹L’RÃÊEN.'),80,444,24)+10
for j,m in ipairs(af)do
if g.able()then a.btn(8,c,464,118,'',function()if g.start(j)then g.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,n(m.t),440,22);a.wrapAt(n(m.x),20,c+38,440,22,2);a.text(20,c+90,b('˛  ')..a.dollars(m.loot)..b('„W=UC')..a.dollars(m.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[39]=function(b,g,bB,a8,n,a,l,dr,dz,p,bm)
return function()local e,m=g.s,bm();if not m then return dz()end
a.header(n(m.t),l.title(l.Cities()[e.cid]))local c=72
for i=1,4 do
local o=e.crew[i];a.card(8,c,464,62)if o then a.Face.who(12,c+3,0.49,{name=o.n,cid=e.cid,fem=o.f});a.bold(78,c+4,o.n,290,18);a.text(78,c+41,n(bB[o.q][1]),290,14);a.text(78,c+24,a.lower(n(a8[i]))..' ¬∑ '..(o.s>=8 and b('')or o.s>=5 and b('')or b('')),290,15);a.btn(374,c+8,90,46,b('–£'),function()g.fire(i)end)
else a.bold(20,c+7,n(a8[i]),270,19);a.text(20,c+32,b('KÌ&⁄'),270,16);a.btn(300,c+8,164,46,b('–ò»¬∑ 1Ù'),function()g.hire(i)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()g.cut(-5)end);a.text(76,c+12,b('˛^◊Cyˇt ')..(e.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()g.cut(5)end);c=c+50
for j=1,3 do
local M=e.plan[j];a.btn(8,c,464,44,'',function()g.way(j)end);a.text(18,c+12,j..'. '..n(m.a[j])..': '..(M and n(dr[M][1])or b('?')),290,19)if M and(e.sc or 0)>=j*25 then local k=g.chance(j,M);a.text(310,c+13,k>=70 and b('¡')or k>=50 and b('')or k>=34 and b('pV◊]')or b(''),152,18,true)elseif M then a.text(310,c+13,b('=EO+Q'),152,16,true)end
c=c+46
end
a.text(16,c+2,b('–†'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,p(290*(e.sc or 0)/100),9);c=c+25
if g.say then a.wrapAt(g.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b('–†+Ì¬∑ 2Ù'),function()g.scout()end)
a.btn(244,c,228,46,b('–ò¡ ¬∑ ')..a.dollars(m.gear),function()a.confirm(b('–≠ ˆ?'),b('˙O]@eA…NG˜=UC')..a.dollars(m.gear)..'.',function()g.say=nil;g.go()end,b('–ò¡'))end)
a.btn(8,642,464,40,'',function()a.confirm(b('–†dD÷^◊?'),b('–õˆAO‘[F◊WjMP*S&˘Û'),function()g.close()end)end);a.text(8,652,b('˙ÓQ[ Y@S'),464,17,true)
a.bottom(function()g.say=nil;a.screen='deals'end)end
end,
[40]=function(br,c9,b,g,a8,n,a,l,x,r)
return function(d,L)local e=g.s;local C={1,2,3,4,5,6}for j=6,2,-1 do local H=x(j);C[j],C[H]=C[H],C[j]end
e.at={C[1],C[2],C[3],C[4]};e.k,e.c,e.by,e.say=d,L or l.S(a.hero)or 1,r()+21,nil
local az={}for d6=1,200 do
e.who,e.cl,e.g={},{},x(5)
for j=1,5 do e.who[j]={a={x(2)-1,x(2)-1,x(2)-1,x(2)-1}}end
local R=e.who[e.g].a
local D={1,2,3,4};for j=4,2,-1 do local H=x(j);D[j],D[H]=D[H],D[j]end
for j=1,3 do e.cl[j]={D[j],R[D[j]]}end
local bI=x(2);e.cl[3+bI]={D[x(3)],0};e.cl[3+bI][2]=1-R[e.cl[3+bI][1]];e.cl[6-bI]={D[4],R[D[4]]}
local k,a3=0,0
for j=1,5 do if g.fits(j)then k=k+1 end;local cY=true;for H=1,3 do if e.who[j].a[D[H]]~=R[D[H]]then cY=false end end;if cY then a3=a3+1 end end
if k==1 and(a3==2 or d6>120 and a3<=2)then break end
end
for j=1,5 do
local k,F;for T=1,20 do k,F=a.Foe.somebody(nil,x(2)==1);if not az[k:match('%S+$')]then break end end
az[k:match('%S+$')]=1;local f=e.who[j];f.n,f.f,f.r,f.h=k,F and true or false,(d*3+j*2+x(2))%#a8+1,x(#c9)end
g.sel=nil;a.filter=1;a.log(b('–ó'),n(br[d].t)..'.')end
end,
[41]=function(w,br,b,g,ax,ak,S,n,a,l,x,X,G,r)
return function(j)local e,h=g.s,a.person;local f=e.k and e.who[j];if not f or not X()then return false end
return w.tx(function()local aP=br[e.k];local c5=j==e.g;e.done[aP.id]=c5 and 2 or 1;e.last=r()
if c5 then
local k=20+l.Cities()[e.c].class*15+x(40);h.cash=h.cash+k;ak.addFame(e.c,12);ax.xp(30);h.mood=G(100,(h.mood or 60)+15);e.won=(e.won or 0)+1
e.fin=S.say(aP.e,f)..b(' ıi sQZA')..a.dollars(k)..'.';a.Past.add(b('ÏÌOÂf')..n(aP.t)..'.')
else
local R=e.who[e.g];ak.addFame(e.c,-8);h.stress=G(100,(h.stress or 0)+10)e.fin=S.say({'{n}*‡NqKÓ N J:PˆRIJ{|}ÎFÃI^WJG'},f)..b('–ßL’R+SˆWJ[RDˇPoV&f')..R.n..'. '..b('ıd“LIO ˆFYjhdFA‰Òˆ.')
end
e.ft,e.k=aP.t,nil;return true
end)end
end,
[42]=function(br,b,g,a8,n,a,l,u,r)
return function()local e=g.s
if not e.k then
if not e.fin then a.screen='deals';return end
a.header(b('–ó'),n(e.ft));a.wrap(e.fin,96,444,30);a.bottom(function()e.fin=nil;a.screen='deals'end);return
end
local aP=br[e.k]a.header(n(aP.t),l.title(l.Cities()[e.c])..b('„@h·J”I')..u(0,e.by-r()))
a.wrap(n(aP.x),72,448,22,4);a.tabs({b('–õˆ'),b('˜')})local c=210
if a.filter==1 then
for j,f in ipairs(e.who)do
local cQ=f.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=f.n,cid=e.c,fem=f.f})a.bold(88,c+4,f.n,270,18);a.text(88,c+26,n(a8[f.r]),270,15)
local v={};for H=1,cQ*2 do v[#v+1]=g.trait(f,H)end
a.wrapAt(v[1]and table.concat(v,', ')or b('KÌ&ŒE…√]'),88,c+44,274,18,2)if cQ<2 then a.btn(370,c+3,98,38,b('˜'),function()g.talk(j)end)end
a.btn(370,c+42,98,38,f.no and b('ı')or b('˙'),function()f.no=not f.no or nil end)
if f.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(f.n..'?',b('¯»PÈÁ‹~o OG˙¡ÃFAi —çwsK«.'),function()g.accuse(j)end,b('¯'))end,f.n)end
c=c+86
end
if e.say then a.wrapAt(e.say,14,c+2,452,20,2)else a.wrapAt(b('–†Vj 30Èo‘FOT‘ E*zNG¯MC∆SVTFy yoM.'),14,c+2,452,20,2)end
else
for j=1,5 do
local L=e.cl[j];if L[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()g.look(j)end)end
a.bold(20,c+7,n(aP.p[j]),330,19);a.wrapAt(L[3]and g.clue(j)or b('”YNI¬∑ 45Èo‘'),20,c+32,440,20,2);if j>3 then a.text(330,c+8,b(''),130,16)end;c=c+80
end
a.wrap(b('˜+RC≈G–ò@WNSh~o N[FY“ÊEYj?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[43]=function(b,af,g,dj,n,a)
return function()local d=g.no();local o=af[d];local f=af[d+1]
a.header(n(o.t),a.year..b(' '))local c=a.wrap(n(dj[o.id][1]),84,444,26)+16
a.bold(16,c,b('¿OZB—ç⁄EtU'),448,20);c=c+34
for T,i in ipairs(o.r)do a.ink(18,c+8,7,7);c=a.wrapAt(n(i),38,c,424,25,2)+8 end
local C=g.s.lend;if C then c=a.wrap(b('ıÁUEÙf')..a.dollars(C.v)..b('Gı√hKÌN.'),c+10,444,25)+6 end
c=c+12;for j=1,#af do local q=20+(j-1)*49;a.box(q,c,40,22);if j==d then a.ink(q+3,c+3,34,16)end;a.text(q-4,c+26,tostring(af[j].y),50,14)end
if f then a.wrap(b('–ìVj«FjE¡*LtUM[G–¢›Vj«PŒË.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[44]=function(w,J,as,b,B,a,al,u,a5)
return function(d,e)local t=J.kidAge(d)if t<7 or t>17 then a5(d,t<7 and b(' XÕL‘WWtAN.')or b('ÊœC~*HŸ.'));return false end
if d.away then a5(d,b('¡ﬁCYS].'));return false end
local cU=e==2 and al(B.PRICE.priv)or e==3 and al(B.PRICE.board)or 0
if cU>0 and as.need(a.person,cU*4)then return false end
w.tx(function()d.sch=e>1 and e or nil;d.edu=u(d.edu or 1,2)end)a5(d,e==3 and b('JÙt~◊FR¡ ¡]q UG˝^*EO&T.')or e==2 and b('—ÑjB›L^FLW›tG–óB[@Q.')or b('y= XFQEE¡ÕŒ^*«Io‘.'))
return true
end
end,
[45]=function(w,as,b,B,a,al,G,a5)
return function(d,av)B.fit(d)if not B.canUni(d)then a5(d,b('drD»O‹ZAK].'));return false end
local k=al(av==1 and B.PRICE.uni or av==2 and B.PRICE.dear or B.PRICE.gift)if av<3 and d.st[4]<(av==1 and 5 or 6)then a5(d,av==1 and b('…‰¡ﬂuÀ:RUﬁ Y 5G¿^⁄‘ NMjqeh&ÒMN.')or b('oAWﬁ^ Y 6G–òARVﬂj^@ﬁ&ÒMN.'));return false end
if as.need(a.person,k)then return false end
w.tx(function()a.person.cash=a.person.cash-k;d.uni={k=av==1 and 1 or 2,y=a.year+5};d.away,d.sch,d.tut=true,nil,nil;d.bond=G(100,d.bond+6);a.log(b('˜'),d.n..(av==1 and b('fKDUCﬁ&ÒMN.')or b('f¡B+ANh&DH.')))end)
a5(d,av==3 and b('oA’ —çiUG¯VhjRV‘Ph—ÑiZF .')or b('«INﬁ¡FApB*HhE UÛ'))
return true
end
end,
[46]=function(J,b,B,dm,a,x,u,G,r,K)
return function(d,j)B.fit(d);local t=J.kidAge(d)
if d.uni and a.year>=d.uni.y then d.edu,d.dear=4,d.uni.k==2 or nil;d.uni=nil;d.r=u(d.r or 1,d.dear and 2 or 1);a.log(b('˜'),d.n..b(':@^rU.'))end
if t>=6 and t<=18 and not(d.away and not d.sch)then
local m=function(k,H)if x(100)<=k then B.lift(d,H)end end
if d.sch==2 then m(48,4);m(40,5)elseif d.sch==3 then m(45,4);m(45,2);d.bond=u(0,d.bond-4)elseif(d.edu or 1)>=2 then m(22,4)end
if d.tut then if d.craft and x(2)==1 then d.lv=G(60,(d.lv or 5)+6)else m(60,4)end end
if d.bond>=70 then m(18,x(6))end
end
if t>=18 and d.away and not d.uni then
d.r=d.r or 1
local bn=G(4,(d.edu or 1)+1)if d.r<bn and x(100)<=5+d.st[4]+d.st[2]+(d.dear and 8 or 0)+(d.ch=='work'and 5 or 0)then d.r=d.r+1;a.log(b('˜'),d.n..': '..B.job(d)..'.')elseif d.r>1 and x(100)<=5 then d.r=d.r-1 end
d.cash=G(2000000,K((d.cash or 0)*1.03+dm[d.r]*(d.dear and 1.5 or 1)))
if not d.sp and t>=20 and t<=50 and x(100)<=16 then local k,F=a.Foe.somebody(nil,not d.f);d.sp={n=k,f=F,by=a.year-t+x(7)-4};B.s.due={'kn_wed',j,k}end
if d.sp and#(d.gk or{})<4 and t>=21 and(d.f and t or a.year-d.sp.by)<=43 and x(100)<=22 then
local F=x(2)==1;local k=J.freeName(F,x(8));d.gk=d.gk or{};d.gk[#d.gk+1]={n=k,f=F,b=r(),by=a.year,m=a.current(),d=G(28,a.day)};B.s.due={'kn_grand',j,k}
end
end
end
end,
[47]=function(w,J,aZ,ag,b,B,S,a,l,E,x,b5,p,u,G,r)
return function(j)local V=a.person
local d,f=J.kids[j],J.p
if not V or V.alive or not(d or j=='sp'and f or j=='far')then return false end
return w.tx(function()local cm,h=0,nil
local aI=V.homeCid and V.homeCid>0 and V.homeCid or V.home
if d then
B.fit(d)local bP=u(0,16*365+4-(r()-d.b));cm=p(bP/365)
if bP>0 then
local ef=a.year
local m,Y,c=a.future(bP)a.day=m;a.date(Y);a.year=c;a.elapsed=r()+bP
for bp=ef+1,c do w.emit('year_end',bp)end
end
end
local ab=j=='far'and b5(V)local an=d and J.kidAge(d)or ab and ab.age or a.year-f.by
local bQ=J.surname
local I,cE={},d and d.f or ab and ab.f or not d and not ab and f.f
local bE=d and d.st or ab and ab.st or B.mate(f)for H=1,6 do I[H]=E(bE[H],2,9)end
local cw,bo={},d and(d.away and u(0,an-18)or 0)or u(0,an-20)local L=d and(d.craft or bo>0 and({4,2,5,11,9,14})[B.best(d)])or ab and ab.craft or j=='sp'and(f.craft or 8)
if L then cw[L]=E((d and d.lv or 14)+bo*3,5,80)end
local dZ=d and 0.8 or ab and 0.5 or 0.9
local cu=u(6,p(V.cash*dZ))+(d and d.cash or 0)h={name=(d and d.n or ab and ab.n or f.n:match('^%S+'))..' '..bQ(V.name,cE),sex=cE and 2 or 1,age=an,m=d and d.m or 7,day=d and d.d or 1,birthY=d and d.by or a.year-an,
stats=I,home=aI,startCid=l.S(a.hero)or V.home,familyTier=V.cash>=400 and 3 or V.cash>=80 and 2 or 1,edu=d and((d.uni and 3)or d.edu or 1)or I[4]>=7 and 3 or 2,cash=cu,chronic=0,housing='none',homeCid=0,health=E(96-u(0,an-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=u(1,V.bagType or 1),tent=V.tent,skills={work=10+G(40,bo*3),nav=10,drive=0,count=I[4]*4},crafts=cw,travel=0,alive=true,weeksExp=bo*40,hasRec=not d or d.bond>=60 or bo>3,rentDebt=0,traits={},noKin=true,look=d and a.Face.kid(d)or nil,
}local dJ,dE,dx,cz=aZ.ownedHome,aZ.flats,aZ.bag,a.Under and a.Under.deadNpcs
for T,k in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local Y=w.mods[k]if Y then
if Y.reset then Y.reset()elseif Y.unpack then Y.unpack(nil)end
if Y.setExtra then Y.setExtra({})end
a.Scene.shut();w.coldDrop()end
end
aZ.ownedHome,aZ.flats,aZ.bag=dJ,dE,dx
if cz then a.Under.deadNpcs=cz end
local dL=j=='sp'and 0.8 or 0.5
for T,D in ipairs(ag.contacts)do D.trust=u(12,p((D.trust or 14)*dL))end
local e={next=r()+60}local cJ,aC,cO,b9={},{},nil,J.kids
if j=='sp'then
aC=b9;for T,D in ipairs(aC)do B.fit(D);a.Face.kid(D)end
e.nan=B.s.nan;e.hello={'kn_widow'}elseif d then
if f and a.year-f.by<80 then cJ[1]={n=f.n,f=f.f,by=f.by};h.noKin=false;aI=f.cid;h.home=aI end
local aB
for H,D in ipairs(b9)do
if H~=j then
local aT=D.n..' '..bQ(V.name,D.f)local dy=ag.addContact(aT,D.f and b('')or b(''),aI,0);dy.trust=E(40+p(D.bond/3),40,80)if J.kidAge(D)>=16 and not aB then aB={n=aT,f=D.f}end
end
end
if aB and cu>=100 then aB.d=#b9;e.share=aB end
if d.sp and a.year-d.sp.by<85 then cO={n=d.sp.n,f=d.sp.f,by=d.sp.by,cid=aI,love=70,st=3,seen=r(),craft=x(20)}end
for T,D in ipairs(d.gk or{})do aC[#aC+1]={n=D.n,f=D.f,b=D.b,by=D.by,m=D.m,d=D.d,bond=60,edu=p((r()-D.b)/365)>=7 and 2 or 1,done=p((r()-D.b)/365)}end
else e.hello={'kn_far',V.name}end
local dG=J.gen+(j=='sp'and 0 or 1)J.p,J.kids,J.kin,J.due,J.want,J.gap,J.gen=cO,aC,cJ,nil,false,r()+30,dG
B.s=e
S.q={}a.person=h
if l.Cities()[aI]and not l.Cities()[aI].ghost then a.hero=l.cityHex(aI)end
h.start=a.hero;h.startCid=l.S(a.hero)or aI
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
l.updateRoutes()aZ.syncHousing()local ec=j=='sp'and b('˜: ')or ab and b('˝ : ')or b('–†~MSf')
if a.Past then
a.Past.before={{h.birthY,ec..V.name..(d and b('G˝NDE‰E —ç^ C^Û')or'.')},{a.year,b('¯d+Dÿf')..a.dollars(h.cash)..b('FZ¡qSBt.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('˝JC’ÙSVÌEUA')..V.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(h.startCid,6+(d and d.dear and 6 or 0))end
a.log(b('¯V›‡ '),h.name..b(', ')..an..b(' G–ñI‰XN[.')..(cm>0 and b(' ¿HENf')..cm..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(V.name)end
if a.Clan then a.Clan.heir(V)end
for T,k in ipairs({'Goal','Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[k]and a[k].heir then a[k].heir(V)end end
if d then a.Temper.give(d.ch)end
if bo>0 and h.startCid then a.Jobs.begin(h,h.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',h.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[48]=function(w,J,z,as,b,B,a,E,x,p,bt,u,G,r,d1)
return function()local h,d=a.person,J.kids[J.sel]if not d then a.screen='family';return end
B.fit(d)local t=J.kidAge(d)a.header(d.n..', '..t,(d.f and b('HZdI')or b(' '))..string.format('%02d.%02d.%d',d.d or 1,d.m or 1,d.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(d),t,d.bond>=60 and 1 or d.bond<25 and 2 or nil)a.text(136,72,b('–ëŸ·I')..d.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,p(326*E(d.bond,0,100)/100),8)local e=d.away and t>=18 and not d.uni and B.job(d)..'. 'or''
e=e..(t<7 and b('¿ÍB¡ﬁUfÁTF√&˘FV.')or b('–£¡: ')..B.learning(d)..'.')..(d.craft and e==''and' '..b('–¢Nﬂ@Sf')..z.craftName(d.craft)..'.'or'')
..(d.sp and' '..b('˜: ')..d.sp.n..(d.gk and b(',  ')..#d.gk or'')..'.'or'')a.wrapAt(e,136,116,330,21,4)a.text(16,204,b('–•: ')..B.trait(d),448,17)local c=d1(d,230)if d.away then
a.btn(8,c,464,56,b('¯p»pE¬∑ 30Èo'),function()
if(d.day or-9)>r()-7 then a.err=b('¿pEC*‘.');return end
if not a.Week.spend(30)then return end
w.tx(function()d.day=r();d.bond=E(d.bond+4,0,100)end)a.err=b('–ë +4.')end);c=c+64
if t>=18 then
a.btn(8,c,464,56,b('¿”»UŒ„ ')..a.dollars(as.part(0.1,10,50000)),function()B.give(d)end);c=c+64
a.text(16,c,b('˜ÿWLUh')..a.money(d.cash or 0),448,18);c=c+30
end
elseif d.sch~=3 then
local function c4(cd,bd,a2)return function()if not bt()then a.err=b('˝NA^FBƒP@eÛ');return end
if d.day==r()then a.err=b('¯BŒ~ QM:W»KO.');return end
if h.energy<bd+5 then a.err=b('¯CQNÕ~HD.');return end
if not a.Week.spend(cd)then return end
w.tx(function()d.day=r();h.energy=h.energy-bd;a2()end)end
end
a.btn(8,c,464,56,t<10 and b('–ò ¬∑ 1 ')or b('¿⁄«IAKVj÷¬∑ 1Ù'),c4(60,4,function()
d.bond=E(d.bond+4,0,100);h.stress=u(0,(h.stress or 0)-8);h.mood=E((h.mood or 60)+6,0,100)local H=x(6);local ao=x(14)==1 and B.lift(d,H)a.err=b('–ë +4,  -8.')..(ao and' '..z.statNames()[H]..' +1.'or'')end));c=c+64
if t>=8 then
a.btn(8,c,464,56,b('–£÷ÿt tÃ„ 2Ù'),c4(120,10,function()local bn,cb=8,0
for L,_ in pairs(h.crafts or{})do if _>cb then bn,cb=L,_ end end
if d.craft~=bn then d.craft,d.lv=bn,0 end
d.lv=G(u(5,p(cb*0.7)),(d.lv or 0)+1);d.bond=E(d.bond+2,0,100)
a.err=z.craftName(bn)..': '..d.lv..'/100'end));c=c+64
end
end
if not d.away or B.canUni(d)then a.btn(8,c,464,56,b('ı”M&CA¡B ‚Ä∫'),a.go('upbring'));c=c+64 end
a.wrap(b('–ïA BIsuM[FÁ‹‰X÷B—ç⁄ESVT.'),c+4,444,22,2)
a.bottom(a.go('family'))end
end,
[49]=function(J,b,B,a,al,aA)
return function()local d=J.kids[J.sel];if not d then a.screen='family';return end
B.fit(d);local aa,t,by=B.PRICE,J.kidAge(d),b('  .')a.header(b('ı”M&f')..d.n,b('∆Nh~M ')..a.dollars(J.weekCost())..by)local c=76
a.bold(16,c,b('¯@PÈJ'),448,18)
aA(8,c+26,464,B.s.nan,B.s.nan and B.s.nan.n..b('„ YDM')or b('¯ ˆ'),a.dollars(al(aa.nan))..by..b('„ÕŸ·I…ËNF≈ OYN'),B.hire)c=c+106
a.bold(16,c,b('–®XB 7@E17 N'),448,18)
aA(8,c+26,150,not d.sch and(d.edu or 1)>=2,b('˙'),b(''),function()B.school(d,1)end)aA(165,c+26,150,d.sch==2,b('–ß'),a.dollars(al(aa.priv))..by,function()B.school(d,2)end)aA(322,c+26,150,d.sch==3,b('¿'),a.dollars(al(aa.board))..by,function()B.school(d,3)end)
c=a.wrap(b('–ßD=fqy&G¿◊ufqD·F‹’PdÕŸ·IN.'),c+98,444,21,2)+12
a.bold(16,c,b('–†NMjW 6@E18 N'),448,18)
aA(8,c+26,464,d.tut,d.tut and b('˙Ó»NMj')or b('¯◊«INMO'),a.dollars(al(aa.tut))..by..b('„ﬁ ZAtÃ'),function()B.tutor(d)end)c=c+106
a.bold(16,c,b('–£&ÒMNW 17 NF«IN'),448,18)
if B.canUni(d)then
aA(8,c+26,150,false,b('˙'),a.dollars(al(aa.uni)),function()B.study(d,1)end)aA(165,c+26,150,false,b('˝'),a.dollars(al(aa.dear)),function()B.study(d,2)end)aA(322,c+26,150,false,b('–ë —ç'),a.dollars(al(aa.gift)),function()B.study(d,3)end)
a.wrap(b('˙œf Y 5G˝ef Y 6FQETLBDG–ë’ —çiUfjPrËH.'),c+98,444,21,2)else a.wrap(d.uni and b('–£CM[FE')..d.uni.y..'.'or(d.edu or 1)>=4 and b('˝^ÎDUFt]Ezÿ.')or t<17 and b('–ïˇ¡ O]G˜dPCXBA.')or b('¯∆YÕ XBAÿOD@E27 N.'),c+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[50]=function(J,z,b,B,a,b5)
return function()local h=a.person
if not h or h.alive then a.screen='place';return end
a.header(b('˛w‰XM'))local c=a.wrap(b('˝^FSFˇAAÊÙDIUŒ ·◊‘[WtG˝XAAX]DI‘G–óB¡ÌE16 N*H‘›~.'),88,444,23)+10
local C,az=J.next(),z.statNames()local t,s=a.pager(640,#C,4)for k=t,s do
local j=C[k];local d,f=J.kids[j],J.p
local ab=j=='far'and b5(h)local I=d and B.fit(d).st or ab and ab.st or B.mate(f)local an=d and J.kidAge(d)or ab and ab.age or a.year-f.by
a.card(8,c,464,108,function()J.continueAs(j)end)a.bold(20,c+7,(d and d.n or ab and ab.n or f.n)..', '..an,290,21)
a.text(314,c+10,d and(d.f and b('')or b(''))or ab and b(' ')or f.f and b('')or b(''),130,17)a.text(20,c+35,d and((an>=18 and d.away and not d.uni)and B.job(d)or B.learning(d)..(d.craft and' ¬∑ '..z.craftName(d.craft)or''))or ab and b('z+NÎÿJW ~&Ùt~◊^')or b('^FNAAi«'),410,17)
local D={1,2,3,4,5,6};table.sort(D,function(q,bq)if I[q]==I[bq]then return q<bq end return I[q]>I[bq]end)a.text(20,c+58,az[D[1]]..' '..I[D[1]]..' ¬∑ '..az[D[2]]..' '..I[D[2]]..' ¬∑ '..b('‡CŒE')..a.lower(az[D[6]])..' '..I[D[6]],420,16)
a.text(20,c+81,d and B.trait(d)..((d.cash or 0)>0 and b('„Wÿ@UŒ ')..a.money(d.cash)or'')or ab and b('KMrVo@UŒ')or b('NA·◊‘[WPi'),420,16)a.bold(446,c+36,'‚Ä∫',22,28)
c=c+116
end
a.btn(8,706,464,58,b('¯'),a.go('bio_end'))end
end,
[51]=function(J,z,b,B,a,bD,p,u,G)
return function(c)local h,f=a.person,J.p
local bF=a.Clan and a.Clan.s.heads or{}local bJ=118
local ao={}for j=u(1,#bF-2),#bF do local N=bF[j];ao[#ao+1]={N.n,N.b..'-'..N.d}end
if not ao[1]then for T,D in ipairs(J.kin)do ao[#ao+1]={D.n,a.years(a.year-D.by)}end end
if ao[1]then
local k=#ao;local M=p(464/k)
a.text(14,c,bF[1]and b('–†~„rXUC')..J.gen or b('–†'),448,16);c=c+22
for j,N in ipairs(ao)do
local q=8+(j-1)*M
bD(q,c,M-18,46,N[1],N[2])if j<k then a.line(q+M-18,c+23,q+M,c+23)end
end
bJ=8+(k-1)*M+p((M-18)/2)
a.line(bJ,c+46,bJ,c+58);c=c+58
end
a.line(bJ,c,118,c);a.line(118,c,118,c+4);c=c+4
bD(8,c,220,48,h.name,a.years(z.age(h))..b(' ¬∑ '),function()a.screen='family'end)if f then
bD(252,c,220,48,f.n,a.years(a.year-f.by)..' ¬∑ '..(f.f and b('')or b('')),function()a.screen='family'end)
a.line(228,c+21,252,c+21);a.line(228,c+27,252,c+27)else a.text(256,c+14,b(' '),210,17)end
c=c+48
local aC=J.kids
if#aC==0 then
return a.wrap(f and b('˝NhKÌNGı ˚˜t¸ √I]Ì˚–•Y ¡T¸G–òAzˆFÃAeÕÊ.')
or b('˝EOD¡ YW :W“tFwiÕŸÍFÁ‹—äQ[qKUM[.'),c+14,444,21)end
local k=G(5,#aC);local M=p(464/k)local bE=f and 240 or 118
a.line(bE,c,bE,c+12);a.line(8+p(M/2)-4,c+12,8+(k-1)*M+p(M/2)-4,c+12)
c=c+12
for j=1,k do
local d,q=aC[j],8+(j-1)*M
local bc=q+p(M/2)-4
a.line(bc,c,bc,c+8)local an=J.kidAge(d)bD(q,c+8,M-8,66,d.n,a.years(an)..(d.sp and' ¬∑ '..d.sp.n or''),function()J.sel=j;a.screen='kid'end)a.text(q+5,c+50,an>=18 and B.job(d)or B.learning(d),M-10,14)
local R=d.gk or{}if R[1]then
a.line(bc,c+74,bc,c+84)for H=1,G(3,#R)do
local D=R[H]a.text(q+4,c+84+(H-1)*21,D.n..', '..u(0,a.year-D.by),M-8,15)end
if#R>3 then a.text(q+4,c+147,b(' ˇ¡ ')..(#R-3),M-8,15)end
end
end
if#aC>5 then a.text(14,c+170,b('–ïˇ¡ : ')..(#aC-5)..b(',   ˚˜¸.'),448,16)end
return c+190
end
end,
[52]=function(w,aj,bs,as,bW,S,a,l,x,u,r)
return function(j)local f,h=bW[j],a.person;local k=aj.at(f[6])if as.need(h,k)then return false end
if a.Week.minutesLeft()<f[7]then return a.Week.spend(f[7])end
if f[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<r()and j==10 then a.Jobs.current.leaveUntil=r()+15 end
local aU=w.tx(function()local e,aX=f[8](h,k);if not e then a.err=aX;return false end
h.cash=u(0,h.cash-k);bs.msg=e;return true
end)if aU==false then return false end
if f[7]>0 then a.Week.spend(f[7])end
if j~=1 and not S.q[1]and x(100)<=22 then local C={'lx_soup','lx_glove','lx_twin','lx_tip'};S.push(C[x(#C)],{c=l.S(a.hero),v=k,m=a.dollars(k)})end
return true
end
end,
[53]=function(aj,da,b,co,n,a,l,K)
return function()local h,v=a.person,l.city(a.hero);local M=a.Week
a.header(b('˜'),v and l.title(v)..b(' ¬∑  ')..(aj.here()<0.95 and b(' ')or aj.here()>1.15 and b('eCy]')or b('Ey]h˘U'))or'')
local cv=v and v.class or 1;local d=cv==1 and 1 or cv<=3 and 2 or 3
for j,k in ipairs(M.PLANS)do
local c=72+(j-1)*92
a.card(8,c,464,86,function()M.foodPlan=k;a.dirty=true end)if M.foodPlan==k then a.ink(8,c,8,86)end
a.bold(24,c+6,n(co[k][1]),240,20);a.text(270,c+9,a.dollars(K(M.foodCost(k)*7))..b('PR+Sˆ'),190,17,true)
a.wrapAt(M.foodPlan==k and n(da[k][d])or n(co[k][2]),24,c+33,436,21,2)end
a.wrap(b('–ïAEKA…QNFDXWi D◊NWHÛ'),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[54]=function(aj,bs,b,bW,n,a,l,p,u)
return function()local h,v=a.person,l.city(a.hero)if not v or v.ghost then a.screen='place';return end
a.header(b('–£VÊD'),l.title(v)..' ¬∑ '..a.dollars(h.cash))local c=a.wrap(bs.msg or b('˝UAˆRCÊEQG–ßtÕÊCeFtÕÊCy‡V.'),74,444,22,4)+8
c=u(c,130)local C=bs.open();local t,s=a.pager(644,#C,p((632-c)/68))for d=t,s do
local j=C[d];local f=bW[j]a.card(8,c,464,62,function()bs.go(j)end)a.bold(18,c+6,n(f[1]),320,20);a.bold(350,c+6,a.dollars(aj.at(f[6])),110,20)a.text(18,c+34,n(f[2]),440,16);c=c+68
end
a.bottom(a.go('go_walk'))end
end,
[55]=function(c7,z,bz,bA,a,E,p,bh,u,G,r)
return function(H)H=H or bh();if not H then return 99 end
local h,ck=a.person,E(H.tier or 1,1,4)local dK=u(0,p((r()-(c7.s.stu or r()))/365)-2)local V=ck==1 and 0 or G(30,dK*(ck+2))local k=z.craftLevel(h,H.craftId or 3)+(z.brainy(H.craftId)and bA.s(4)or bA.s(2))-V
k=k-((h.stress or 0)>=75 and 10 or 0)-(h.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(bA.has and bA.has('work')and 5 or 0)return k-bz[ck],V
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
[57]=function(w,as,b,am,a,G,r)
return function(j)local f,h=am.s.l[j],a.person;if not f then return{'–≠@XAPdﬁCN.'}end
if(f.hd or-99)>r()-28 then a.err=b('€R+‹K⁄JG˝C M[Wi.');return false end
if h.energy<25 then a.err=b('¯CQNÕ~HD.');return false end
if not a.Week.spend(180)then return false end
w.tx(function()h.energy=h.energy-16;f.hd=r();local ao=as.try(4,25)and 3 or 1;f.q=G(80,f.q+ao);a.err=ao==4 and b('€RAÀPW¡CAÿIWG˝SEKEÛ')or b('€r⁄ÚAdG˙oÙdr⁄Úi.')end)
return true
end
end,
[58]=function(b,am,a,p,u,r)
return function()a.header(b('˝XAÙ@S'),b('ŒED« ')..a.money(am.worth()))local c=78
if#am.s.l==0 then a.wrap(b('¿ÍBA~]G˝≈q=^C@VLt Y 36WiAz‘W FÃAPd √IYIt]EUŒG–ßt Cƒ  =NFtÙ√CG–ë⁄Q =^*HˇCDN÷@e^ √OÛ'),c+8,444,26)end
for j,f in ipairs(am.s.l)do
a.card(8,c,464,134)a.bold(18,c+6,am.title(f)..' ¬∑ '..f.pct..'%',440,20)a.text(18,c+33,(f.n==am.title(f)and''or f.n..' ¬∑ ')..b(' ')..a.money(f.p)..b(' ¬∑  ')..a.money(f.v),440,17)a.text(18,c+56,b('zAKUE')..a.money(f.dv)..b('„ Y¡ÙL’ ')..u(0,f.t-r())..b(' .'),440,17)
a.btn(16,c+82,220,44,b('¿ ¬∑ 3 '),function()am.help(j)end)a.btn(244,c+82,220,44,b('¿H»¬∑ ')..a.money(p(f.v*0.85)),function()a.confirm(b('¿H»Xˆ?'),b('˜H‹KÀˆWEG€~]C+ÁUC]Bz~MWi.'),function()am.sell(j)end,b('¿'))end)
c=c+142
end
a.bottom(a.go('deals'))end
end,
[59]=function(c8,P,z,b,n,a,E,p,u)
return function()local h=a.person
a.header(b('–¶ '),b('ƒO‹')..#P.s.l..b('  3'))
local c=76
for T,ad in ipairs(P.s.l)do
local R=P.LIST[c8[ad]]local _,e=R.f(h)local m=P.s.d[ad]a.card(8,c,464,84)a.bold(18,c+6,n(R.t),300,20)a.text(318,c+9,m and b('  ')..m or e or(p(E(_,0,1)*100)..'%'),146,16)a.text(18,c+33,P.text(R),440,16)
a.box(18,c+60,300,12);a.ink(20,c+62,p(296*E(m and 1 or _,0,1)),8)a.text(326,c+57,'+1 '..a.lower(z.statNames()[R.st]),140,15)c=c+92
end
if#P.s.l>=3 then
a.wrap(b('–¶  ˆ. –ó ˆ ˆ ,   ,  : +1  ,     .'),c+8,444,21)else
c=a.wrap(b('€LMCˇ¡ ')..(3-#P.s.l)..b('G˜U÷SG˜OBFÙt HM[Rd+&.'),c+2,444,20)+4
local aK={}for j,R in ipairs(P.LIST)do local a7;for T,ad in ipairs(P.s.l)do a7=a7 or ad==R.id end;if not a7 then aK[#aK+1]=j end end
local dS=u(1,p((626-c)/64))local t,s=a.pager(630,#aK,dS)for k=t,s do
local j=aK[k];local R=P.LIST[j]a.card(8,c,464,58,function()a.confirm(n(R.t)..'?',P.text(R)..b(' –¶SISÕNWUM.'),function()P.take(j)end,b('ı'))end)
a.bold(18,c+5,n(R.t),220,19)a.text(244,c+8,'+1 '..a.lower(z.statNames()[R.st]),196,15)a.text(18,c+31,P.text(R),420,15)a.bold(446,c+14,'‚Ä∫',22,28)c=c+64
end
end
a.bottom(a.go('deals'))end
end,
[60]=function(b,Q,a)
return function()local ay=Q.loadIndex()a.header(b('˜'))local b_=a.playing()for ar=0,5 do
local c=70+ar*100
local e=ay.slots[ar]a.card(8,c,464,94)a.bold(18,c+8,ar==0 and b('–ê')or(b('–Ø ')..ar),130,18)if e then
a.bold(150,c+8,e.heroName..' ¬∑ '..a.dollars(e.money),310,18)a.text(18,c+32,e.dateStr..' ¬∑ '..e.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if e then
a.btn(14,c+54,148,36,b('˙'),function()if ar~=0 and ay.slots[0]then
a.confirm(b('˙  ')..ar..'?',b('–¢Àˇ I ”OUAN iUUB—çG–ïAuBÔ=F=JBsMC¡PWy~Ôˆ À.'),function()Q.loadSlot(ar)end,b('˙'))
else Q.loadSlot(ar)end
end)end
if b_ and ar>0 then
a.btn(e and 166 or 14,c+54,148,36,b('–ó'),function()local function bM()if Q.saveSlot(ar,true)then a.err=b('Ïp◊E À ')..ar..'.'end end
if e then a.confirm(b('¿Lsp»À ')..ar..'?',e.heroName..', '..e.dateStr..b('G–≠BspIp’N.'),bM,b('¿LspQ'))else bM()end
end)end
if e and(ar>0 or not b_)then
a.btn(318,c+54,148,36,b('–£'),function()a.confirm(b('–£J÷OU?'),e.heroName..', '..e.dateStr..b('GıL‘IŒENRS.'),function()Q.deleteSlot(ar)end,b('–£'))
end)end
end
a.bottom(a.go(b_ and'menu'or'start'))end
end,
[61]=function(b,Q,y,a)
return function()local ay=Q.loadIndex()a.header(b('˛'))a.tabs({b('–ì'),b('–ú'),b('–ë—Ñ')})local O={}if a.filter==1 then for bf=1,ay.nextHid do O[#O+1]=ay.heroes[bf]end
elseif a.filter==2 then for ed=1,ay.nextWid do O[#O+1]=ay.worlds[ed]end
else for j=#ay.bios,1,-1 do O[#O+1]=ay.bios[j]end end
local t,s=a.pager(640,#O,5)if#O==0 then
a.wrap(a.filter==1 and b('–óÃIK«[›HFYjPWOMC +jÛ')
or a.filter==2 and b('–óÃIK«[ÈÂFﬂYjPﬁCZ.')or b('–óÃI·◊‘[*HMC&.'),240,444,28)end
for d=t,s do
local o=O[d]local c=212+(d-t)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,o.name..', '..o.age,250,20)a.text(18,c+42,table.concat(o.stats,' ¬∑ '),250,18)a.btn(276,c+12,92,52,b('–ò'),function()a.candidate=Q.loadHeroTemplate(o.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('–£'),function()a.confirm(b('–£ ?'),o.name..b(' p’N  TYG¯QCA·◊‘[.'),function()Q.deleteHeroTemplate(o.hid)end,b('–£'))
end)elseif a.filter==2 then
a.bold(18,c+10,o.label..'  ¬∑  '..o.baseYear,300,20)a.text(18,c+42,b('˜: ')..o.nations..' ¬∑ '..b(' ')..o.sizeId,300,18)a.btn(326,c+12,138,52,b('ı'),function()a.draft=tostring(o.seed);a.pending=o.sizeId;a.mode=o.profile
a.nn=o.nations;a.nd=o.density;a.pendingChance=o.chance;a.start=o.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,o.name..' ('..o.years..')',440,20)a.text(18,c+42,o.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=o.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[62]=function(a,p,K)
return function(q,c,M,N,aV,aD,d5)a.box(q,c,M,N);a.box(q+3,c+3,M-6,N-6)local bc,dA=q+M/2,c+N/2
local cX,dW=(M/2-14)*(0.46+aV*0.135),(N/2-12)*(0.46+aV*0.135)local bT={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bL(t,d)local k=p(t)%20
local i=(bT[k+1]+(bT[(k+1)%20+1]-bT[k+1])*(t-p(t)))/100*d
local v=t*math.pi/10
return bc+cX*i*math.cos(v),dA+dW*i*math.sin(v)end
for o=1,3 do
local aM={}for t=0,20 do local aF,_=bL(t,1+(o-1)*4/cX);aM[#aM+1],aM[#aM+2]=K(aF),K(_+a.oy)end
if o==1 then a.g:polyline(aM)else for t=o,19,2 do a.line(aM[t*2-1],aM[t*2]-a.oy,aM[t*2+1],aM[t*2+2]-a.oy)end end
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
local t,dR=20*k/aD+1,20/aD
for v=1,d5 do
local aF,_=bL(t+dR*(0.14+0.72*((v*0.618+k*0.21)%1)),0.3+0.56*((v*0.414+0.1+k*0.17)%1))if v==1 then a.ink(aF-3,_-3,7,7);a.cut(aF-1,_-1,3,3)else a.ink(aF-1,_-1,3,3)end
end
end
end
end,
[63]=function(w,de,z,b,cp,y,a,l,E,p,u,G,d_,d4)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aR,bG=w.cfg.minStartYear,w.cfg.maxStartYear
a.start=E(a.start or 1932,aR,bG)a.header(b('–ú')..(a.candidate and' ¬∑ '..a.candidate.name or''))
local aV,aD,b3=a.pending or 1,a.nn or 2,a.nd or 5
local cC=b3+p(b3*0.7)+1
local eh=({{30,20},{40,30},{50,40},{60,50}})[aV]d_(8,68,184,124,aV,aD,cC)local cD;for T,o in ipairs(de)do if a.start<o[1]then cD=b(o[2][1],o[2][2]);break end end
a.wrapAt(cD,204,74,264,24,3)a.text(204,150,b('˝ ')..aD*cC..b('›eVq¡'),264,17)a.text(204,172,aV>=3 and b('˜Ë¡[@ÊCy]')or b('˜Ë¡[ÕDH'),264,17)
local function Z(c,aT,d8)a.text(14,c,aT,150,19);a.bold(168,c-1,d8,200,20)end
Z(206,b('–ì '),tostring(a.start))a.scale(92,236,296,a.start-aR+1,bG-aR+1,aR,bG,function(d)a.start=aR+d-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=u(aR,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=G(bG,a.start+1)end)Z(300,b('–† '),({b(''),b(''),b(''),b('')})[aV])a.scale(26,330,428,aV,4,b(', 30 √ó 20'),b(', 60 √ó 50'),function(d)a.pending=d end)
Z(390,b('˜'),tostring(aD))a.scale(26,420,182,aD,6,'1','6',function(d)a.nn=d end)local b4=3;for d,_ in ipairs(cp)do if _==b3 then b4=d end end
a.text(258,390,b('–ì'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[b4],124,20)
a.scale(272,420,182,b4,5,b(''),b(''),function(d)a.nd=cp[d]end)a.text(14,482,b('˛'),150,19)for d,Y in ipairs({2,3,4,1})do
local q=8+(d-1)*117
a.card(q,508,113,90,function()a.mode=Y end)if Y==2 then a.pic('pine',q+56,538)elseif Y==3 then a.pic('hut',q+56,538)elseif Y==4 then d4(q+56,538)else a.pic('peak',q+56,538)end
a.text(q+4,570,l.profiles()[Y],105,17,true)if a.mode==Y then a.box(q+3,511,107,84);a.box(q+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('˛ '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('~oﬂ~PŒBË¡ ~oqY C'),420,16)a.bold(448,628,'‚Ä∫',20,26)a.btn(8,722,148,66,b('¯'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('˝: ')or b('¯ '),function()
if not a.candidate then z.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[64]=function(b,a,p)
return function()a.header(b('˛ '))a.wrap(b('˛~ÈÁ‹sp»A»≈:*A CJﬁRŒEN“T CTG¿D DHÌ=MWœh.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for d=1,12 do
local e=({[10]=b('˜'),[11]='0',[12]='‚Äπ'})[d]or tostring(d)a.btn(8+(d-1)%3*157,292+p((d-1)/3)*88,150,80,e,function()
if d==10 then a.draft=''elseif d==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..e end
end)end
a.btn(8,722,464,66,b('–ì'),a.go('new'))end
end,
[65]=function(z,b,Q,y,a,E,u)
return function()local h=a.candidate or z.reroll()local U=z.freePoints(h)
a.header(b('–ì'))a.card(8,66,464,114)z.portrait(18,70,h,0.95)a.bold(130,74,h.name,336,22)a.text(130,104,(h.sex==1 and b('–ú.')or b('–ñ.'))..' ¬∑ '..a.years(h.age),210,18)a.btn(130,132,165,44,b('–ò'),function()y.edit=h.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ı'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('˜'),z.reroll)a.btn(160,186,148,48,b('¿'),function()h.sex=3-h.sex;h.look=a.Face.random(h.sex);if not h.custom then z.rollName(h)end end)
a.btn(312,186,78,48,b('-1 '),function()h.age=E(h.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()h.age=E(h.age+1,18,65)end)local d0=z.statNames()local aO=a.ru and{'—Å–∫–æ–ª—å–∫–æ –º–æ–∂–Ω–æ —É–Ω–µ—Å—Ç–∏','–±–æ–¥—Ä–æ—Å—Ç—å –≤ –ø—É—Ç–∏ –∏ –Ω–∞ —Å–º–µ–Ω–µ','—Ä–µ–º–µ—Å–ª–æ –∏ –≤–æ–∂–¥–µ–Ω–∏–µ','—É—á—ë–±–∞ –∏ –∫–æ–Ω—Ç–æ—Ä—ã','–ª—é–¥–∏, —Ç–æ—Ä–≥–æ–≤–ª—è, –≤—ã–±–æ—Ä—ã','–ø–æ–∏—Å–∫ –∏ —É–¥–∞—á–∞'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,d0[j],172,20)a.bold(186,c+5,tostring(h.stats[j]),34,22)
a.text(14,c+32,aO[j],208,16)a.btn(224,c,60,56,'-',function()h.stats[j]=u(1,h.stats[j]-1)end)for d=1,z.TOP do local q=278+d*15;if d<=h.stats[j]then a.ink(q,c+18,9,20)else a.box(q,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if U<=0 then a.err=b('˜y~œ VRNfC-&.')
elseif h.stats[j]<z.TOP then h.stats[j]=h.stats[j]+1
else a.err=b('–ëÊC7*AHUA… Nf·J]CËD .')end
end)end
a.bold(12,650,b('˜y~œ Vf')..U,456,21,true)
a.text(12,680,b('Y 1@E7F24 Ì∆√IÿD; OYBA¡By«@E¡'),456,16,true)a.btn(8,722,148,66,b('¯'),function()a.candidate=nil;a.screen='pick'end)
a.btn(164,722,308,66,b('˜O÷H'),function()if U>0 and not h.warned then h.warned=true;a.err=b('˙DJpIy~œCG¯MCˇ¡ OFÃAq=.');return end
local bf=Q.saveHeroTemplate(h,a.Face.of(h))
if bf then a.Guide.hid=bf;a.candidate=nil;a.screen='pick'end
end)end
end,
[66]=function(b,y,a,p)
return function()a.header(b('–ò '))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aR=y.lat and'abcdefghijklmnopqrstuvwxyz'or'–∞–±–≤–≥–¥–µ—ë–∂–∑–∏–π–∫–ª–º–Ω–æ–ø—Ä—Å—Ç—É—Ñ—Ö—Ü—á—à—â—ä—ã—å—ç—é—è'local ao=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'–ê–ë–í–ì–î–ï–Å–ñ–ó–ò–ô–ö–õ–ú–ù–û–ü–†–°–¢–£–§–•–¶–ß–®–©–™–´–¨–≠–Æ–Ø'
local cr=y.cap and ao or aR
local bl=y.lat and 1 or 2
local function bZ(bb)local T,ca=y.edit:gsub('[^\128-\191]','')if ca<24 then y.edit=y.edit..bb;y.cap=(bb==' 'or bb=='-')end
end
for H=1,#cr/bl do
local bb=cr:sub(1+(H-1)*bl,H*bl)a.btn(6+((H-1)%7)*67,156+p((H-1)/7)*68,66,66,bb,function()bZ(bb)end)
end
a.btn(8,510,102,60,y.lat and'–ê–ë–í'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b('¿'),function()bZ(' ')end)a.btn(386,510,86,60,'-',function()bZ('-')end)
a.btn(8,576,224,60,b('˙'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b('–£'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('˙'),a.go('creator'))a.btn(182,646,290,68,b('–ì'),function()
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
a.bold(394,c+4,tostring(i[3]),40,21,true)a.bold(446,c+12,'‚Ä∫',22,26)a.text(14,c+31,i[4],424,17)a.line(14,c+N-1,466,c+N-1)
a.hit(0,c,480,N,function()y.scaleCid,y.scaleIdx=A,j;a.screen='city_item'end,i[2])c=c+N
end
return c
end
end,
[68]=function(w,ag,b,y,a,l,E,X,bt,u)
return function()local A=y.scaleCid or X()or 1
local v=l.Cities()[A]local ai=ag.cityScale(v)local i=ai[E(y.scaleIdx or 1,1,u(1,#ai))]
if not i then bt();return end
a.header(i[2],l.title(v))for d=1,10 do
local q=16+(d-1)*37
if d<=i[3]then a.ink(q,84,31,30)else a.box(q,84,31,30)end
end
a.bold(390,84,i[3]..'/10',80,26,true)local c=a.wrap(i[4],134,444,30)+10
a.bold(16,c,b('¿ '),448,19)
c=a.wrap(i[5],c+28,444,27)+14
a.bold(16,c,b('–ßw—çw=M@Pd'),448,19)c=a.wrap(i[6],c+28,444,27)+14
local aS=X()and v.cells[1]and l.city(a.hero)if aS and X()~=A and aS.d then
local Y=ag.cityScale(aS)[y.scaleIdx]
if Y then
a.text(16,c,b('˝WOUF')..l.title(aS)..': '..Y[3]..'/10',448,19)c=c+36
end
end
if X()==A then
for T,t in ipairs(i[7]or{})do
if w.screens[t[2]]then
a.btn(8,c,464,62,t[1],function()a.open(t[2],t[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‚Äπ '..(ai[(y.scaleIdx-2)%#ai+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#ai+1 end)a.btn(244,620,228,58,ai[y.scaleIdx%#ai+1][2]..' ‚Ä∫',function()y.scaleIdx=y.scaleIdx%#ai+1 end)a.bottom(function()if X()==A then a.open('place',2)else a.screen='inspect'end end)
end
end,
[69]=function(ag,b,a,l,dX)
return function()local j=a.sel;local v=l.city(j);local A=l.S(j)a.header(v and l.title(v)or l.name(j),l.title(l.country(j))..' ¬∑ '..l.temp(j))if v and A then
local bj=ag.publicSummary(A)if v.ghost then
a.wrap(table.concat(bj.lines,' '),84,444,27)
elseif bj.lvl>=1 then
dX(A,68,59)a.text(16,546,(bj.lvl>=2 and''or b('¿ENiqiG'))..bj.popStr..' ¬∑ '..((v.now or 0)>0 and l.product(v,1)or b('‡AA—ÑL')),448,17)else
a.wrap(b('˙›eCKA&ŒE…√]:@JFAN E¡RC‘.'),84,444,28)
a.wrap(bj.lines[2]..' '..bj.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('¿'),a.go('trip'))a.btn(244,590,228,62,b('–ë'),function()a.open('transit',1)end)end
else
local bx=l.W(j)local c=a.wrap((bx==0 and b('˙ ')or bx and b('˙')or(l.terrain(j)..', '..l.cover(j)))..'. '..l.climate(j)..'.',84,444,28)+14
local ah=a.Great and a.Great.note(j);if ah then c=a.wrap(ah,c,444,27)+10 end
if bx and l.routeSteps(j)then a.wrap(b('¿‘IˆB√:*EFE· ZA∆ÿh~G–õ¡@LM“ÊEÈeFB]»∆¡RSfMCELŒBdN.'),c,444,27)
elseif bx==0 then a.wrap(b('˜X¡=P~BEjuG¿^RC‰AA‡LI…OMG¿LO[ÈÁ‹∆~FH~^ rBZAiX¡^FÃAe@·Q‹S.'),c,444,27)
elseif bx then a.wrap(b('¿Ã=P~G¿^RC‰fy~MCLŒ^FˇMC· ZA~ÀGıWZœhe LEiLsNFA⁄BeBeÛ'),c,444,27)
else a.wrap(b('–óÃI&w…¡G–úÁ‹‰A=ÿIZAO÷‡L.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(j)and b('˙OM[WˆË')or b('¿ ˆ'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[70]=function(w,aj,z,ag,b,y,a,l,E,p,X,bt,u,K)
return function()local h=a.person;local A=X();local v=l.city(a.hero)if not A or not v or v.ghost then bt();return end
local U=a.Week.minutesLeft()a.header(b('¿'),l.title(v)..b('„Wy~‹')..p(U/60)..b('  ')..U%60 ..b(' '))
a.wrap(y.walkMsg or b('˛Bs‘? ı¡ ÃIDMPtUf⁄BuEuM[F·◊N[“ÊEQ.'),76,444,26,4)local function a_(cd,al,b7,a2)return function()
if b7>0 and h.energy<b7+5 then a.err=b('¯CQNÕ~HDG€MÃ.');return end
if h.cash<al then a.err=b('¯ ')..a.dollars(al)..'.';return end
if not a.Week.spend(cd)then return end
w.tx(function()h.cash=h.cash-al;h.energy=u(0,h.energy-b7);a2()end)
end
end
local function be(dF,ce,d2)h.satiety=E(h.satiety+dF,0,100);h.mood=E((h.mood or 60)+ce,0,100);h.stress=E((h.stress or 0)+d2,0,100)end
local ai={}local function Z(ae,d3,a2)ai[#ai+1]={ae,d3,a2}end
Z(b('˙YN[q‰√IƒÃ'),b('1Ù„ﬁ=NC˘UÎZ¡qOY'),a_(60,0,4,function()
be(0,3,0)local cW=a.Items and a.Items.weeklyRoomRent(v)or 8
ag.record(A,'rent','$'..cW..b('/'),b(''),true)local d9=K((aj.meanWeeklyWage(v)or 20)*(aj.econState(v).mult or 1))local bh=(v.now>0 and(l.product(v,1)..', ')or'')..b(' $')..d9..b('PR+Sˆ')
ag.record(A,'jobs',bh,b('—ä'),true)y.walkMsg=b('˛^QWËˆ*E$')..cW..b('PR+SˆG¯B”Cy—äUf')..bh..b('GÏp◊E@&.')
end))Z(b('–†d‰÷‰Á'),b('30Èo„ =^DEAV·'),a_(30,0,2,function()local cT=a.Social and a.Social.townPeople(A)or{}local aL=cT[(p((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%u(1,#cT)+1]
local aT=aL and aL.name or aj.mayor({originId=A*7+a.day%5})if aL then a.Social.bond(aL,5)else ag.addContact(aT,b(''),A,0)end
local b8=a.Events and a.Events.here(A)[1]local cA=v.services and v.services[3]and v.services[3].open>0 and b('Ê&˘BOYNFz¡ Y $6')or b('Ê&˘RNFM[ ’«ﬂW”+')
ag.record(A,'clinic',cA,aT,false)local cR=a.Events and a.Events.news
y.walkMsg=aT..': ¬´'..(b8 and(a.Events.title(b8)..b('G–ïˇ¡R+SI')..b8.left..b('. '))or cR and(b('˜? ')..cR..'. ')or'')..b('–ú—ç   ')..aj.mayor(v)..b(',  ')..cA..'¬ª.'
end))local bR=v.class==1
local aJ=not bR or a.Serv and a.Serv.has(A,13)Z(bR and b('˙  ')or b('˜'),b('45 , ')..a.dollars(aj.at(2))..b(' ¬∑  +42'),a_(45,aj.at(2),0,function()be(42,5,0);y.walkMsg=b('–ìjWqG˜JEÛ')end))
Z(bR and b('¿HÌBÍX˘')or b('¿ ZA=L='),b('1Ù„RLƒ -10'),a_(60,0,0,function()be(-2,6,-10);y.walkMsg=b('–ßdÕ’WG–ìXVB=.')end))
Z(not aJ and b('¿”SA∆‡')or b('–ë'),not aJ and b('1Ù 30Èo„RLƒ -12F”+')or(b('1Ù 30ÈoF')..a.dollars(aj.at(4))..b('„RLƒ -18Fˆ')),a_(90,not aJ and 0 or aj.at(4),0,function()
be(12,10,-18)local aL=a.Social and a.Social.townPeople(A)[4]if aL then a.Social.bond(aL,4)end
y.walkMsg=aL and(b('–óBDhOVjZpf')..aL.name..'.')or b('–®]FF&w&ÀB…M.')
end))if not bR then Z(b('–†√OœqVÊD'),v.class>=3 and b('YﬁoBEJ:WÊE…J')or b('w‘ √I@AAST'),a.go('luxe'))end
if not(a.Jobs and a.Jobs.current)then
Z(b('¿~¡ˇ=f≈MF]MFQ'),b('4ÙF~HDI-24„ $3FOP@U'),function()if h.oddDay==a.elapsed then a.err=b('˜Œ~PﬁCKOYJ.');return end
a_(240,0,24,function()h.oddDay=a.elapsed;h.cash=h.cash+3;be(-12,-2,3);z.gainCraft(h,4,1)y.walkMsg=b('–ßNCdB∆]GÏQZAOf$3.')end)()end)elseif v.services and v.services[1]and v.services[1].open>0 then
Z(b('–ß'),b('2  ¬∑  -6, ¡ +1'),a_(120,0,4,function()be(-4,3,-6)if h.readDay~=a.elapsed then h.readDay=a.elapsed;z.gainCraft(h,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b('–¢=FiFXDﬂ&.')
end))end
if a.Scene then Z(b('¿~OY'),b('”Ì∆Œ~FF’u= OY'),a.go('gigs'))end
for d,i in ipairs(ai)do
local c=184+(d-1)*63
a.card(8,c,464,58,i[3])a.bold(18,c+6,i[1],440,20)
a.text(18,c+32,i[2],440,17)end
a.bottom(a.go('place'))end
end,
[71]=function(w,z,b,y,a,l,E,p)
return function(h)a.bold(16,88,l.name(a.hero),448,24)local cq=a.Week
a.text(16,122,b('ı…eB¬∑ ')..l.temp(a.hero),448,18)local v=l.city(a.hero)if v and v.ghost then a.text(16,148,b('–ìe sHUG¯A‡ÿFAˆ.'),448,17)end
a.btn(8,184,464,68,b('¿: 2 ,  +')..(w.cfg.napEnergy or 12),function()if h.napDay==a.elapsed then a.err=b('ıe*zJ BUIZRCzMG¿jB]Q.');return end
if not cq.spend(120)then return end
h.napDay=a.elapsed;h.energy=E(h.energy+(w.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,h.tent and b('¯»*JQ')or b('¯»K YÂR^'),function()cq.advanceTurn(1)end)
a.btn(8,336,464,68,b('–õV÷K‘À'),function()a.open('transit',3)end)if(h.rations or 0)>0 then
a.btn(8,412,464,68,b('˜—ä√I¡F·J”I')..h.rations,function()y.eatRation()end)end
local i,aX=z.illnessRisk(h,h.tent and'tent'or'open')
a.wrap(b('–†p sXNIB]f')..p(i/10)..','..i%10 ..'%'..(#aX>0 and(' ('..table.concat(aX,', ')..')')or'')..'.',500,444,25)end
end,
[72]=function(z,b,y,a,l,E,p,X,u)
return function()y.topBar(false)
local h=a.person
z.portrait(404,80,h,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,h.name..', '..z.age(h),380,24)a.text(16,118,(h.illness or 0)>0 and z.illName(h.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('˜'),b('–£'),b('˜'),b('˜'),b('˜')})
if a.filter==1 then
local H=a.Jobs and a.Jobs.current
local cc=a.Politics and a.Politics.mayorCid>0
local dQ=cc and l.Cities()[a.Politics.mayorCid]local dI=h.housing=='hotel'and b('·&˘F‡U')or h.housing=='relatives'and b(' HœFÃQ]')
or h.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ˇ, $')or b(', $'))..a.Items.lease.weekly..b('PR+Sˆ'))or h.housing=='own'and b(' ')or h.tent and b('')or b(' ')
a.card(8,208,464,60,cc and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('–†'),100,17)a.bold(18,238,cc and(b('–ú—ç, ')..l.title(dQ)..', $'..a.Politics.mayorSalary())or H and((H.posTitle or h.jobTitle or'')..', $'..H.weeklyPay..b('PR+Sˆ'))or b(' '),420,19)
a.bold(446,222,'‚Ä∫',22,28)a.card(8,276,464,60,function()if X()then a.screen='housing'else a.err=b('–ñZ¡ ˇ‘P›eÛ')end end)a.text(18,284,b('–ñ¡'),100,17)a.bold(18,306,dI,420,19)a.bold(446,290,'‚Ä∫',22,28)
a.bar(352,b('–ó  ‚Ä∫'),h.health,100)for d=1,4 do a.hit(8,346+(d-1)*34,464,34,function()a.open('care',d)end,'care '..d)end
a.bar(386,b('–ë~HDI ‚Ä∫'),h.energy,100)a.bar(420,b('˜  ‚Ä∫'),h.satiety,100)a.bar(454,b('¯  ‚Ä∫'),h.stress or 0,100)
a.bar(488,b('¯'),h.mood or 60,100)local m=a.Week and a.Week.diagnose(h)if m and m.btn then
a.wrap(m.body,524,444,22,4)a.btn(8,622,464,62,m.btn,m.act)else
a.wrap(b('ı¡Pr:RŒq+BKÂ ˆR≈À.'),530,444,25)
a.btn(8,622,464,62,b('¿◊R+Sftq+'),a.go('week_plan'))end
elseif a.filter==2 then
local a4={}for L=1,z.craftCount()do local _=z.craftLevel(h,L);if _>0 then a4[#a4+1]={L,_}end end
table.sort(a4,function(q,c)if q[2]==c[2]then return q[1]<c[1]end;return q[2]>c[2]end)
local dC=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,b('˙OV&f')..dC[h.edu or 1]..b(' ¬∑  ')..(h.weeksExp or 0)..b(' .'),448,18)
local c=240
if#a4==0 then c=a.wrap(b('–†t¡SrÌNG˙AOD‘ÎOYFÈDH (–ú√E‚Üí –õˆ)q∆À.'),244,444,26)+6 end
local t,s=a.pager(398,#a4,3)for d=t,s do
local L,_=a4[d][1],a4[d][2]a.bold(16,c,z.craftName(L),250,19)a.text(270,c,z.craftRankTitle(_),110,17)a.bold(384,c,'+'..z.craftWageBonusPct(h,L)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,p(444*E(_,0,100)/100),8)c=c+50
end
local az=z.statNames()
a.line(14,456,466,456)for j=1,6 do
local bp=462+(j-1)*32
a.text(16,bp,az[j],176,19)for d=1,10 do local q=198+(d-1)*20;if d<=h.stats[j]then a.ink(q,bp+4,16,14)else a.box(q,bp+4,16,14)end end
a.bold(404,bp,tostring(h.stats[j]),60,20,true)end
a.btn(8,656,464,44,b('–†MfHUI')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local az=a.ru and{[0]='–ö–∞—Ä–º–∞–Ω—ã','–°—É–º–∫–∞ —á–µ—Ä–µ–∑ –ø–ª–µ—á–æ','–ì–æ—Ä–æ–¥—Å–∫–æ–π —Ä–∞–Ω–µ—Ü','–ü–æ—Ö–æ–¥–Ω—ã–π —Ä—é–∫–∑–∞–∫','–≠–∫—Å–ø–µ–¥–∏—Ü–∏–æ–Ω–Ω—ã–π —Ä—é–∫–∑–∞–∫'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,az[h.bagType or 0],448,21)
a.bar(240,b('ı  ')..z.maxWeight(h)..b(' '),z.curWeight(h),u(1,z.maxWeight(h)))a.bar(270,b('˙—ä¡  ')..z.maxVolume(h)..b(' '),z.curVolume(h),u(1,z.maxVolume(h)))local O={}if(h.rations or 0)>0 then O[#O+1]={b('¿¡ √ó ')..h.rations,b(' +40'),b('˜—ä'),y.eatRation}end
if(h.meds or 0)>0 then O[#O+1]={b('–õ √ó ')..h.meds,b('&N ~Ô DUIX’&'),b('¿'),y.takeMeds}end
if h.tent then O[#O+1]={b('¿'),b('   +48  +24')}end
local bH={}for ad,f in pairs(a.Items and a.Items.bag or{})do if f>0 and a.Items.def(ad)then bH[#bH+1]=ad end end
a.Items.tidy()table.sort(bH,function(t,s)local q,c=a.Items.worn(t),a.Items.worn(s);if q~=c then return q end;return t<s end)for T,ad in ipairs(bH)do
local c6=a.Items.worn(ad)
local m,f=a.Items.def(ad),a.Items.bag[ad]local R,U=a.Goods and a.Goods.G[ad],a.Goods and a.Goods.w[ad]O[#O+1]={(c6 and b('¯ : ')or'')..b(m[2],m[3])..(f>1 and(' √ó '..f)or'')..(R and R.k~='now'and U and b('„R+Sf')..U or''),a.Items.note(ad),R and R.k=='now'and b('¿')or a.Items.SLOT[ad]and(c6 and b('˜')or b('¯'))or nil,function()if a.Items.SLOT[ad]then a.Items.dress(ad)else a.Goods.use(ad)end end}
end
local t,s=a.pager(644,#O,5)if#O==0 then a.text(16,316,b('¿DG¯]C‰Ë¡[PÈ=.'),448,19)end
for d=t,s do
local o=O[d];local c=306+(d-t)*66
a.card(8,c,464,60)a.bold(18,c+7,o[1],o[3]and 310 or 440,19)
a.text(18,c+33,o[2],o[3]and 310 or 440,16)if o[3]then a.btn(338,c+6,128,48,o[3],o[4])end
end
elseif a.filter==4 then
a.Kin.tree(212)a.btn(8,640,464,48,b('ı[Wt:W≈FNFO~'),a.go('family'))else
local bX=a.Past
local c=a.wrap(z.bioLines(h)[1]..'. '..z.bioLines(h)[3]..'.',208,444,22,2)+4
local c3=bX.vetText(h)if c3 then a.bold(16,c,c3,448,18);c=c+26 end
for T,c2 in ipairs(a.Story.traitLines(h))do
if c<400 then a.bold(16,c,c2[1],448,18);c=a.wrap(c2[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#bX.life,1,-1 do
local o=bX.life[j]if c>500 then break end
a.bold(16,c,tostring(o[2]),56,18)c=a.wrapAt(o[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('ı[WBA~@E=J'),function()a.open('life',1)end)
a.btn(8,612,228,54,b('–òDjq˘S'),a.go('fate'))a.btn(244,612,228,54,b('–•'),function()a.open('journal',1)end)end
y.dock()end
end,
[73]=function(w,b,y,a)
return function()y.topBar(false)local h=a.person
a.bold(16,84,b('˝'),220,24)
a.bold(240,84,a.dollars(h.cash),224,24)local ba={}w.emit('deal_cards',ba)local t,s=a.pager(644,#ba,7)for d=t,s do
local c=124+(d-t)*73
a.card(8,c,464,67,ba[d][2])local T,ca=ba[d][1]:gsub('[^\128-\191]','')if ca>40 then a.wrap(ba[d][1],c+10,416,22,2)else a.text(20,c+21,ba[d][1],416,20)end
a.bold(446,c+18,'‚Ä∫',22,28)end
y.dock()end
end,
[74]=function(ag,b,Q,y,a,l,E,dD,p,X,dO)
return function()y.topBar(false)a.bold(16,84,b('˝'),448,24)
a.tabs({b('–•'),b('˙ '),b('–ó'),b('–ì')})if a.filter==1 then
local c1=(a.logPages or 0)*Q.pageSize+#(a.logbook or{})local t,s=a.pager(646,c1,4)if c1==0 then a.text(16,230,b('¿ÍB&ŒE…Z”.'),448,20)end
for d=t,s do
local c=210+(d-t)*108
local o=dO(d)local eb,aO=o:match('^(.-) ¬∑ (.*)$')a.text(16,c,eb or'',440,16)a.wrap(aO or o,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local A=l.S(a.sel)or X()local ct=A and ag.ensureCity(A)or{}
a.bold(16,210,A and l.title(l.Cities()[A])or l.shortPlace(a.sel),448,21)local aQ={}for d in pairs(ct)do aQ[#aQ+1]=tostring(d)end
table.sort(aQ)local t,s=a.pager(646,#aQ,5)for d=t,s do
local F=ct[aQ[d]]local c=242+(d-t)*80
local an=(a.elapsed or 0)-(F.obsDay or 0)
a.card(8,c,464,74)a.bold(18,c+8,dD(aQ[d])..': '..F.val,440,19)a.text(18,c+42,F.src..' ¬∑ '..(an<=0 and b('')or an..b('@G=s'))..(ag.isStale(F,aQ[d]=='jobs'and'vacancy'or'price')and b('F⁄EUM[')or''),440,17)
end
if#aQ==0 then a.wrap(b('–¢œW+URNG¿HÃIA‰MCƒÃFO‰MCˆhZAÀMCN.'),250,444,26)end
elseif a.filter==4 then
local bg=a.Press.issues
if#bg==0 then a.wrap(b('€ ˇ¡RCKÀÚNG˜R^LP~M OPÈ[˘f˚–ú√E‚Üí –ìN¸.'),230,444,26)end
for j=#bg,1,-1 do
local c=210+(#bg-j)*72
a.card(8,c,464,66,function()a.Press.view=bg[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(bg[j].n),440,19)a.text(18,c+37,a.Press.headline(bg[j]),440,17)end
else
local O={}for T,L in ipairs(ag.contacts)do O[#O+1]=L end
table.sort(O,function(q,c)if q.trust==c.trust then return q.id<c.id end;return q.trust>c.trust end)
local t,s=a.pager(646,#O,5)if#O==0 then a.wrap(b('–ó=^rÌNGÏMC ˚–ú√E‚Üí –õˆ¸.'),230,444,26)end
for d=t,s do
local L=O[d];local c=210+(d-t)*86
local v=l.Cities()[L.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,L)a.bold(84,c+8,L.name,240,20)a.text(84,c+34,L.role..' ¬∑ '..(v and l.title(v)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(L.trust)or'')..' ¬∑ '..L.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,p(126*E(L.trust,0,100)/100),8)
end
end
y.dock()end
end,
[75]=function(w,z,b,y,a,l,p,X,u)
return function()local h=a.person
a.header(l.shortPlace(a.hero)..' ‚Üí '..l.shortPlace(a.sel))local c_,cx=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('€ﬁCÃ.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if c_ then
local cI=math.ceil(cx/5)local bd=z.stepEnergy(h,cx)local aK=u(0,h.energy-w.cfg.energyStop)local bK=u(p(u(0,(a.hour or 8)+cI-22)/14+0.99),bd>aK and 1+p((bd-aK)/60)or 0)
a.bold(16,c,b('¿ ')..cI..b(' ')..(bK>0 and(b('„R¡ÿf')..bK)or''),448,24)a.text(16,c+36,b('–£¡Õ~HDf')..bd..b('  ')..h.energy..b('„*Vf')..(h.rations or 0),448,18)
c=c+70
if bK>0 then
c=a.wrap(h.tent and b('¯»z¡[P*JQÛ')or b('¯»z¡[r YÂR^fX~]FAŒEsXNG¿JQÌZAK‘Ì=¡Û'),c,444,25)+6
if(h.rations or 0)<bK then c=a.wrap(b('¿VÈUFtR.'),c,444,25)+6 end
end
else
c=a.wrap(b('¿^WˆB…fNP~G¯∆~TF·FK’ ZAiX¡.'),c,444,27)+10
end
local bU=a.Items
if bU and bU.lease and l.S(a.sel)~=bU.lease.cid then
c=a.wrap(b('˜ ZPW—ä+NfB‰MCAz¡[ OMQ[.'),c,444,25)+6
end
c=u(c+8,330)if c_ then
a.btn(8,c,464,72,b('–ò '),function()local bm=a.sel
local cF=function()y.walkTo(bm)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(bm,cF)else cF()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if w.screens.transit then
if X()and l.S(a.sel)then a.btn(8,c,228,62,b('–ë'),function()a.open('transit',1)end)end
a.btn(X()and l.S(a.sel)and 244 or 8,c,X()and l.S(a.sel)and 228 or 464,62,b('¿'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[76]=function(b,Q,a)
return function()a.header(b('–ßwKÓ»∆T'))local az=a.ru and{'–ì–æ—Ä–æ–¥–∞ –∏ –¥–µ—Ä–µ–≤–Ω–∏','–î–æ—Ä–æ–≥–∏ –∏ –º–æ—Å—Ç—ã','–ñ–µ–ª–µ–∑–Ω—ã–µ –¥–æ—Ä–æ–≥–∏','–†–µ—Å—É—Ä—Å—ã','–†–µ–ª—å–µ—Ñ –∏ –ª–µ—Å','–¢–µ–º–ø–µ—Ä–∞—Ç—É—Ä–∞','–ù–æ–º–µ—Ä–∞ –¥–æ—Ä–æ–≥'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for d=1,7 do
a.btn(8,74+(d-1)*68,464,62,(a.on[d]and'‚óè  'or'‚óã  ')..az[d],function()a.on[d]=not a.on[d];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'‚óè  'or'‚óã  ')..b('¿HD TB(DCpN[)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;Q.saveIndex()end)
a.bottom(a.go('map'))end
end,
[77]=function(b,y,a,l,p)
return function()a.header(a.debug and b('˛JUËI(Y‡T)')or b('¿⁄~BE[˘i'),l.shortPlace(a.sel)..' ¬∑ '..a.stamp(0))local cy=a.current()local bq=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for H,dP in ipairs(a.calendar())do
local q=8+(H-1)%3*155;local c=80+p((H-1)/3)*118
local N=a.heat(a.sel)-a.temps[bq][cy]+a.temps[bq][H]a.btn(q,c,152,110,nil,a.debug and function()a.date(H);l.updateRoutes();a.screen='map'end or nil)a.text(q+4,c+18,dP,144,19,true)
a.bold(q+4,c+52,(N>0 and'+'or'')..N..'¬∞',144,25,true)if H==cy then a.ink(q+16,c+94,120,7)end
end
a.wrap(b('ıÈeq≈@eBY&NÕÊCZFB]¡Ì∆Ÿ˘CdÛ'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('¿H÷[˘'),function()y.live(30)end);a.btn(244,630,228,54,b('¿◊R+S'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[78]=function(w,b,Q,a)
return function()a.header(b('–úˆ'))
local ai={{b('˜'),a.go('slots')},{b('–úÂq‰MC&'),function()a.open('roster',2)end},{b('–ëÍVC]'),a.go('keys')},{b('˛ '),function()a.Guide.topic=nil;a.screen='help'end},
{b('¯'),a.go('settings')},{b('¯ '),function()a.Guide.newGame()end},{b('€ARJ'),function()if a.playing()then Q.saveSlot(0,true)end;a.home()end},{b('ı  '),a.quit},
}for j,i in ipairs(ai)do a.btn(8,72+(j-1)*66,464,59,i[1],i[2])end
a.text(16,606,'Life17 '..w.ver..b(' ¬∑  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[79]=function(b,Q,a)
return function()a.header(b('¯'))local function bM()Q.saveIndex()end
a.btn(8,80,464,70,b('–Ø: '),a.otherLang)a.btn(8,160,464,70,b('–ëÍVC]fwSˆ'),a.go('keys'))a.btn(8,240,464,70,b('˛: ')..(a.mapLite and b('‰DFDO')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bM()end)
a.btn(8,320,464,70,b('˜yÈOf')..(a.noEvents and b('ˆ')or b('ˆ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('˜·&C‰O'),a.go('diagnostics'))a.btn(8,490,464,60,b('˙: ')..(a.debug and b('ˆ')or b('ˆ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[80]=function(w,b,Q,a,p)
return function()a.header(b('˜·&C‰O'))local cP=a.mem()local ai={{'Lua',tostring(_VERSION)},{b('ı'),w.ver},{b('¿'),cP and(p(cP)..' KB')or'‚Äî'},
{b('¿, '),a.highGC and(p(a.highGC)..' KB')or'‚Äî'},{b('˛ '),w.lean==nil and'‚Äî'or w.lean and b('')or b('')},{b('–ßUhAsp'),Q.ioReads..' / '..Q.ioWrites},
{b('–†LWOU'),Q.lastSaveBytes..' B'},{b('–ú'),'#'..a.seed..', '..(a.totalHex or 0)},}for j,i in ipairs(ai)do
local c=78+(j-1)*47
a.text(16,c,i[1],260,20);a.bold(280,c,i[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b('˙y~÷i«'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[81]=function(w,P,b,dn,n,bC,a,p,G)
return function()local v=P.topic and bC[P.topic]if not v then
a.header(b('˛ '))local k=#bC
local N=G(68,p(618/p((k+1)/2)))for d,m in ipairs(bC)do
local q,c=8+(d-1)%2*234,72+p((d-1)/2)*N
a.card(q,c,d==k and k%2==1 and 464 or 230,N-4,function()P.topic=d end)
a.bold(q+12,c+7,n(m[1]),d==k and 440 or 210,19);a.text(q+12,c+N-33,n(m[2]),d==k and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(n(v[1]))local c=80
if v[3]then for T,e in ipairs(v[3])do local c0=#v[3]>=5;c=a.wrap(n(e),c,444,c0 and 22 or 26)+(c0 and 12 or 16)end
else
local cL=a.playing()and a.person.alive
local r=cL and P.nextStep()local cl=0
for d,e in ipairs(dn)do
local cB=cL and e[3](a.person)a.box(14,c+2,20,20);if cB then a.ink(18,c+6,12,12)end
a.bold(46,c,n(e[1]),420,20)if not cB and cl<4 then cl=cl+1;c=a.wrapAt(n(e[2]),46,c+27,418,22,3)+8 else c=c+36 end
if d==r and e[4]and w.screens[e[4]]then a.btn(46,c,240,42,b('¿'),function()P.topic=nil;if e[4]=='place'then a.open('place',3)else a.open(e[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ı '),function()P.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('˝'),function()P.topic=P.topic%#bC+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[82]=function(P,z,b,Q,a,p)
return function()
local ay=Q.loadIndex()a.header(b('˛tÕt M?'))local O={}for bf=1,ay.nextHid do O[#O+1]=ay.heroes[bf]end
if#O==0 then a.wrap(b('–óÃI‘PAHG˜ËCLÿfFŸ˘FKy]DG˙WOM[FA=o»ÈÁ‹ÊE~‹.'),90,444,28)end
local bk
a.Face.coarse=#O>5
for d,N in ipairs(O)do
if d>8 then break end
local q,c=8+(d-1)%2*234,68+p((d-1)/2)*116
if P.hid==N.hid then bk=N end
a.card(q,c,230,110,function()P.hid=N.hid end)if P.hid==N.hid then a.box(q+3,c+3,224,104);a.box(q+4,c+4,222,102)end
a.Face.draw(q+8,c+18,0.76,N.note and N.note:find('%.')and N.note or a.Face.of(N),N.age)local aB,bu=N.name:match('^(%S+)%s*(.*)$')a.bold(q+92,c+14,aB or N.name,132,19);a.text(q+92,c+38,bu or'',132,18)a.text(q+92,c+64,a.years(N.age),132,17)local cs,k=1,0;for f=1,6 do if N.stats[f]>k then cs,k=f,N.stats[f]end end
a.text(q+92,c+85,z.statNames()[cs]..' '..k,134,15)end
a.Face.coarse=nil
local function cM()a.candidate=Q.loadHeroTemplate(bk.hid);return a.candidate end
if bk then
a.btn(8,540,464,66,b('–ò: ')..bk.name,function()cM();a.screen='new'end)
a.btn(8,612,228,52,b('–ò'),function()cM();a.screen='creator'end)a.btn(244,612,228,52,b('–£'),function()a.confirm(b('–£ ?'),bk.name..b(' p’N WpTG¯QCA·◊‘[.'),function()Q.deleteHeroTemplate(bk.hid);P.hid=nil end,b('–£'))
end)elseif#O>0 then a.text(16,560,b('¯MC∆H.'),448,20,true)end
a.btn(8,670,228,50,b('˜»H'),function()if#O>=Q.maxHeroes then a.err=b('–ú√ÕÊCNfLMC⁄-&.');return end
z.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('¿LƒPDœ'),function()z.reroll();a.screen='new'end)a.btn(8,728,464,62,b('¯'),a.go(a.playing()and'menu'or'start'))end
end,
[83]=function(bS,P,b,Q,n,a)
return function()a.header(b('–ëÍVC]'),b('ƒLMC]ÀFK^@D'))
P.key=P.key or'up'for j,d in ipairs({'up','down'})do
local q=8+(j-1)*236
a.btn(q,74,228,70,'',function()P.key=d end)a.bold(q+8,82,d=='up'and b('ı')or b('¯'),212,19,true)a.text(q+8,110,n(bS[a.keys[d]][2]),212,16,true)if P.key==d then a.ink(q+8,134,212,5)end
end
local a3=math.ceil(#bS/2)for j,t in ipairs(bS)do
local q,c=8+(j>a3 and 236 or 0),154+(j-1)%a3*52
a.btn(q,c,228,46,'',function()a.keys[P.key]=j;a.sideOff=false;Q.saveIndex()end)a.text(q+8,c+14,(a.keys[P.key]==j and'‚óè 'or'')..n(t[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'‚óè 'or'‚óã ')..b('˜=JBŸDQFÃA√IDO&˘'),function()a.keys.page=not a.keys.page;Q.saveIndex()end)a.wrap(b('ıP‰R =M ˚Ë¸FÒ ˚N¸.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}