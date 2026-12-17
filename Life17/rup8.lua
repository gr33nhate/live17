return{[1]=function(u,aW,b,a,L)
return function()a.header(b('¿'))
local c=a.wrap(b('–≠wN[WjF~]hDHP M⁄C+SG¯MCDHÀFyPdWVBOJ.'),74,444,22,3)+8
local a5=L()if not a5[1]then a.wrap(b('¿ÈBDG˙NC∆=^ˆ DO&˘ ~=VEAOsFAuBL√◊N s&»—çO.'),c,444,24)end
local s,r=a.pager(528,#a5,6)for j=s,r do
local d,O=a5[j][1],a5[j][2]a.btn(8,c,464,56,'',function()u.tx(function()aW.on[d]=nil;aW.no[d]=1;return true end)end)a.bold(18,c+6,O[2],440,18);a.text(18,c+29,O[3],440,17);c=c+61
end
a.btn(8,600,464,54,aW.off and b('¿zƒAƒˆU:WO»yE¡')or b('¿zƒAˆU'),function()u.tx(function()aW.off=not aW.off or nil;return true end)end)
a.bottom(a.go('deals'))end
end,
[2]=function(M,ad,b,ae,al,Q,a,aA,p)
return function()local e,g=al(),a.person
local ah=e.q>=75 and 3 or e.q>=42 and 2 or 1
e.st=ah;e.end_=p();local Y=aA(e).id
g.cash=g.cash+e.fund;e.fund=0
a.Past.add((ah==3 and b('–ú : ')or ah==2 and b('–úBKAdf')or b('–úB…df'))..M.title()..'.',true)if ah>1 then
local R=ah-1
if Y=='th'or Y=='ex'or Y=='fo'then ae.addFame(e.home,20*R)end
if Y=='ch'then ae.addFame(e.home,15*R);if ah==3 then g.cash=g.cash+600;a.Ring.get().ch[1]=true end end
if Y=='br'then ad.addContact(e.n,b(' '),e.c,45*R)end
if Y=='ho'then local by=a.Items;if not by.ownedHome[e.home]then by.ownedHome[e.home]={cond=6+R*2,upkeep=5,tenant=false,rentRate=25}end;if by.syncHousing then by.syncHousing()end end
end
Q.push('dr_'..Y..'_'..ah,{n=e.n,f=e.f,c=e.home})end
end,
[3]=function(u,M,b,a,aA,w,v,C,p)
return function(j,cS)local e,g=M.on(),a.person
if not e or p()<e.rest or p()-e.did<10 or e.pr>=100 then return false end
local n=j==1 and 10 or 18
if g.energy<n+6 then if not cS then a.err=b('¯CQNÕ~HD.')end;return false end
if not cS and not a.Week.spend(j==1 and 120 or 180)then return false end
return u.tx(function()e.did=p();g.energy=g.energy-n
local m=aA(e)
if j==1 then e.pr=C(100,e.pr+12);M.say=b('˝ : +12.')elseif w(100)<=M.odds()then e.pr=C(100,e.pr+30);e.q=C(100,e.q+1);M.say=b('¿! +30.')else e.pr=v(0,e.pr-4);g.stress=C(100,(g.stress or 0)+6);M.say=b('¯ : -4,  +6.')end
return true
end)end
end,
[4]=function(u,M,c8,A,b,o,a,p)
return function()a.header(b('–ë '),b('~∆BO'))local c=a.wrap(b('–ßNC‡ƒq=Dˇhu˘fÍFKVoBÍAZAihHG€LMCDHÀ.'),74,444,22,3)+6
if M.free and p()<M.free then a.wrap(b('˜OËBˇ¡ÕYMG¯VˆËÊﬂƒOIL’@f')..M.free-p()..'.',c,444,24);a.bottom(a.go('deals'));return end
for d,m in ipairs(c8)do
local ci;for V,f in ipairs(M.past)do if f[1]==d then ci=true end end
local cH=ci or m.last and A.age(a.person)>m.last-8
if cH then a.card(8,c,464,88)else a.btn(8,c,464,88,'',function()a.confirm(o(m.t)..'?',o(m.x)..' '..b('ıœEK=yM[ ÈYE')..a.dollars(m.cost)..'.',function()u.tx(function()M.start(d);return true end);a.screen='dream'end,b('˝F—çwË'))end)end
a.bold(18,c+6,o(m.t)..(ci and b(' ¬∑ ')or cH and b('„ﬁC…N')or''),330,19);a.text(350,c+7,b(' ')..a.dollars(m.cost),114,16)a.wrapAt(o(m.x),18,c+28,446,18,3);c=c+93
end
a.bottom(a.go('deals'))end
end,
[5]=function(u,M,da,dd,b,Q,o,a,l,aA,q,v,p,az)
return function()local e=M.s
if not e then return az()end
local m=aA(e)a.header(o(m.t),e.st and o(da[e.st])or b(' ')..e.ch..b('  4'))if e.st then a.wrap(Q.say(dd[m.id][e.st],{n=e.n,f=e.f}),84,444,28)local S=365-(p()-(e.end_ or 0))
if S>0 then a.wrap(b('¯VˆËËÊﬂƒOIL’@f')..S..'.',560,444,22)else a.btn(8,596,464,54,b('–ú»J'),function()u.tx(M.another)end)end
a.bottom(a.go('deals'));return end
local K,s=m.ch[e.ch],{n=e.n,f=e.f,c=e.home}a.bold(16,74,o(K[1]),448,22)local c=a.wrap(Q.say(K[2],s),104,444,23,4)+6
if p()<e.rest then
a.line(14,c,466,c);a.wrap(b('¿ÈB:@SE NG–ì‡BXHN[ÙL’@f')..e.rest-p()..b('G˙‡»UAÊﬂCd.'),c+10,444,23);c=c+84
else
a.text(16,c,b('˜ ')..e.pr..b('  100'),200,18);a.box(220,c+3,244,15);a.ink(222,c+5,q(240*e.pr/100),11);c=c+28
end
for V,f in ipairs((M.conds()))do
local aR=f[2]>=f[3]a.box(16,c+4,14,14);if aR then a.ink(19,c+7,8,8)end
a.text(40,c,f[1],290,18);a.text(336,c,f[3]==1 and(aR and b('')or b(''))or(f[4]and a.dollars(f[2])..' / '..a.dollars(f[3])or a.num(q(f[2]))..' / '..f[3]),130,18);c=c+26
end
if M.say then c=a.wrap(M.say,c+2,444,22,2)end
c=v(c+4,330)local cd=p()>=e.rest and e.pr<100
if cd then
local S=10-(p()-e.did)if S>0 then a.text(16,c+8,b('˜+ˆˇhÙL’@f')..S,440,18);c=c+38
else
a.btn(8,c,464,48,'',function()M.work(1)end);a.bold(18,c+4,o(m.w),440,18);a.text(18,c+25,b('2 ,  -10 ¬∑  +12'),440,16);c=c+53
a.btn(8,c,464,48,'',function()M.work(2)end);a.bold(18,c+4,o(m.b[1]),440,18);a.text(18,c+25,b('3ÙdF~HDI-18„ﬁÍB')..M.odds()..b('%: +30,  -4'),440,16);c=c+53
end
elseif e.pr>=100 and p()>=e.rest then
local V,a5=M.conds()if a5 then a.btn(8,c,464,56,b('¿'),function()if M.ripe()then a.screen='scene'end end);c=c+62 else c=a.wrap(b('˝SES]G˙DJ”IFw…XUEƒÛ'),c,444,22)+6 end
end
a.text(16,c+4,b('˙Ê÷›ST:'),440,17);c=c+27
for j,k in ipairs({10,100,1000})do a.btn(8+(j-1)*156,c,150,44,a.dollars(k),function()if not M.save(k)then a.err=b('˛¡ .')end end)end
c=c+50
a.btn(8,c,464,44,e.auto and b('Ï&Q[ TˆR+Sˆ:@')or b('Ï&Q[ TˆR+Sˆ:RN'),function()u.tx(function()e.auto=not e.auto or nil;return true end)end);c=c+50
if c<=610 then
local bX=m.id=='br'and l.S(a.hero)~=e.c
if bX then a.btn(8,c,228,44,b('¿Ó»∆T'),function()a.sel=l.cityHex(e.c);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(bX and 244 or 8,c,bX and 228 or 464,44,b('˙D÷'),function()a.confirm(b('˙D÷?'),b('˙ÊUŒCUAÒ‘[G–ì~RVhRCN.'),M.drop,b('˙'))end)
end
a.bottom(function()M.say=nil;a.screen='deals'end)end
end,
[6]=function(w,p)
return function(E,i)local B={}if i.m=='gone'then return end
if i.owe and p()>=i.due then return'rv_back'end
if i.s<=12 then return'rv_fall'end
if i.m~='war'then B[1]='rv_price';if i.t==4 then B[2]='rv_price'end end
B[#B+1]='rv_poach';B[#B+1]='rv_order'if(i.k or 0)<2 and i.t~=1 then B[#B+1]='rv_dirt'end
if not i.m and(i.t~=4)then B[#B+1]='rv_pact'end
if i.s>=60 and i.sh<45 and E.acqK==0 then B[#B+1]='rv_buy'end
if w(4)==1 then B[#B+1]='rv_fire'end
for j=#B,1,-1 do if B[j]==i.last then table.remove(B,j)end end
return B[w(#B)]end
end,
[7]=function(u,aV,b,h,Q,o,a,w,bu,p,cb)
return function(E,j)
local i,m=h.of(E),h.DO[j]if not i or not m or i.m=='gone'or p()-(i.d or-99)<14 then return false end
local aR=m[6]or m[5];if j==2 then aR=m[5]end
if(j==2 or j==5)and aR and not aR(i)then a.err=b('˜d —çwÿÊ].');return false end
local k=m[2](E)
if bu(E,k)or not a.Week.spend(90)then return false end
return u.tx(function()i.d=p();aV.payFrom(E,k)local x,cf;if w(100)<=m[3](E,i)then x,cf=m[4](E,i)else x,cf=m[5](E,i)end
h.say=Q.say(x,cb(E))..(cf or'');a.log(b('˜'),o(m[1])..'. '..h.say)
return true
end)end
end,
[8]=function(u,aV,b,h,ae,al,Q,a,w,dE,bu,p,cb)
return function(E,k)local i,g=h.of(E),a.person
if not i or i.m=='gone'or p()-(i.d or-99)<14 then return false end
if k<=0 or bu(E,k)or not a.Week.spend(60)then return false end
return u.tx(function()i.d=p();local f=k/h.ask(E);local s=cb(E)if i.foe then h.say=Q.say(al('¬´–í–∞–º? –õ—É—á—à–µ —Å–æ–∂–≥—É¬ª, {—Å–∫–∞–∑–∞–ª|—Å–∫–∞–∑–∞–ª–∞} {n} –∏ {–¥–æ—Å—Ç–∞–ª|–¥–æ—Å—Ç–∞–ª–∞} —Å–ø–∏—á–∫–∏. –°–ø–∏—á–∫–∏ –æ—Ç—Å—ã—Ä–µ–ª–∏.','"To you? I would rather burn it," said {n} and took out the matches. The matches were damp.'),s);return true end
if f>=1 then
aV.payFrom(E,k);dE(E,i,130+w(80));ae.addFame(E.cid,4)h.say=Q.say(al('{n} {–ø–æ—Å—Ç–∞–≤–∏–ª|–ø–æ—Å—Ç–∞–≤–∏–ª–∞} –ø–æ–¥–ø–∏—Å—å –∏ {—É–Ω—ë—Å|—É–Ω–µ—Å–ª–∞} –∫–æ—Ç–∞. –£–ª–∏—Ü–∞ –≤–∞—à–∞: –≥–æ–¥–∞ –Ω–∞ —Ç—Ä–∏, –ø–æ–∫–∞ –Ω–µ –ø—Ä–∏–¥—ë—Ç –∫—Ç–æ-—Ç–æ –Ω–æ–≤—ã–π.','{n} signed and took the cat. The street is yours, for three years or so, until somebody new arrives.'),s)
a.Past.add(b('€ÀUWL&f')..i.n..', '..a.dollars(k)..'.')elseif f>=0.75 then h.say=Q.say(al('{n} –¥–æ–ª–≥–æ —Å–º–æ—Ç—Ä–∏—Ç –Ω–∞ —Ü–∏—Ñ—Ä—É. ¬´–ï—â—ë –Ω–µ–º–Ω–æ–≥–æ, –∏ —è –Ω–∞—á–Ω—É —Å–æ–±–∏—Ä–∞—Ç—å –≤–µ—â–∏¬ª.','{n} looks at the figure for a long time. "A little more and I shall start packing."'),s)
elseif f>=0.4 then h.say=Q.say(al('¬´–≠—Ç–æ –∑–∞ –≤–∏—Ç—Ä–∏–Ω—É? –í–∏—Ç—Ä–∏–Ω–∞ –ø—Ä–æ–¥–∞—ë—Ç—Å—è –æ—Ç–¥–µ–ª—å–Ω–æ¬ª.','"Is that for the window? The window is sold separately."'),s)else i.k=(i.k or 0)-1;h.say=Q.say(al('{n} —Å–º–µ—ë—Ç—Å—è —Ç–∞–∫, —á—Ç–æ –ø—Ä–∏—Ö–æ–¥–∏—Ç –∫–æ—Ç –ø–æ—Å–º–æ—Ç—Ä–µ—Ç—å.','{n} laughs so hard that the cat comes to see.'),s)end
a.log(b('˜'),a.dollars(k)..'. '..h.say)return true
end)end
end,
[9]=function(aV,b,h,o,dk,a,F,q,v,p,J,aT,ea)
return function()local E=aV.firms[F(aV.selIdx,1,v(1,#aV.firms))];local i=h.of(E)if not E then a.screen='business';return end
a.header(b('˜'),E.name)
if not i or i.m=='gone'then a.wrap(i and b('–£Ÿ˘B G–¶UËÊﬂL»ƒFﬂDC√EYE…DN.')or b('¿ÈBƒ ÃI~&G¯YEŸ?'),84,444,27);if h.say then a.wrap(h.say,200,444,24,6)end;a.bottom(function()h.say=nil;a.screen='business'end);return end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=i.n,cid=E.cid,fem=i.f})a.bold(136,74,i.n,330,22);a.text(136,102,(i.foe and b(' ')or o(dk[i.t]))..', '..ea(i),332,17)a.text(136,128,i.m=='war'and b('–ò¡P∆˘U')or i.m=='pact'and b('–¢ŒhVi E˘U')or b('–¢iN T y]'),332,17)
a.text(136,152,b('ıBY ÂÌ')..J(i.sh)..'%',332,18)a.box(136,176,330,14);a.ink(138,178,q(326*i.sh/100),10)local dx,dP=h.mult(E)local c=a.wrap(h.say or b('¿ÀQSh')..J(dx*100)..b('% Xr]EJF˘UB')..J(dP*100)..b('%G˝Yˆ“‘W·&CSF˘UFOˆˇhAZBL&T.'),202,444,22,4)+6
c=v(c,296)local S=14-(p()-(i.d or-99))if S>0 then a.wrap(b('˜+ˆˇh~ÙL’@f')..S,c,444,23);a.bottom(function()h.say=nil;a.screen='business'end);return end
for j,m in ipairs(h.DO)do
local k,G=m[2](E),m[3](E,i)
a.btn(8,c,464,48,'',function()h.act(E,j)end)a.bold(18,c+4,o(m[1]),440,18);a.text(18,c+25,(k>0 and a.dollars(k)or b('’@Uœ'))..' ¬∑ '..(G>=100 and b('=ÒT')or b(' ')..G..'%')..b(' ¬∑ 1,5 '),440,16);c=c+53
end
h.sum=h.sum or aT(h.turn(E)*2)a.text(16,c+2,b('€À÷SEL&TGıB˘Uf')..a.dollars(h.sum),448,17);c=c+26
local I=aT(h.turn(E)*0.5)a.btn(8,c,110,44,'-'..a.money(I),function()h.sum=v(5,h.sum-I)end);a.btn(124,c,110,44,'+'..a.money(I),function()h.sum=h.sum+I end)
a.btn(240,c,232,44,b('¿'),function()h.bid(E,h.sum)end)a.bottom(function()h.say=nil;a.screen='business'end)end
end,
[10]=function(u,b,h,ae,a,l,F,q,an,ao,a3,af)
return function()local g,z=a.person,l.S(a.hero);local x=z and l.Cities()[z]if not x or x.ghost or(x.class or 1)<3 then a.err=b('–ë◊ XÂ ˆPÕÁ^‹e:P@L…UALQPPJUÛ');return false end
if g.traits and g.traits.record then a.err=b('˜W·ˆÕ◊ XÂI…Í‘G˙OMFVi«F‰ˇÛ');return false end
if a3(h.BANK)then return false end
return u.tx(function()
ao(h.BANK);h.s.b={c=z,cap=h.BANK-h.CHARTER,dep=0,lv=2,tr=F(42+q(ae.getFame(z)/4),20,65),own=0,w=0,y=a.year}an(b('–ë'),af(z)..b(':@ÒAXÂG¿LƒP‡*o¡ËuNq‰ZrÓQFCuBN Q.'))
if a.Past then a.Past.add(b('˙ÂWÿh◊Fe ')..af(z)..'.')end
return true
end)end
end,
[11]=function(b,aF,h,ae,a,an,v,C,ao,J,aT,af)
return function(aU)local r,g=h.s.b,a.person;if not r then return 0 end
local cc=J((r.own or 0)+r.dep*0.04);local as=C(g.cash,cc);ao(as)ae.addFame(r.c,-35);if h.s.p then h.s.p.cr=v(5,h.s.p.cr-15)end
if(r.own or 0)>0 or r.lv==3 or as<cc then aF.openCase(r.c,b('˛OÕ◊T'),aT(v(500,(cc-as)*0.2)),30+((r.own or 0)>r.cap*0.3 and 60 or 0),7)end
if a.Past then a.Past.add(b('–õÔÕ◊Fe ')..af(r.c)..'.')end
an(b('–ë'),af(r.c)..': '..aU);h.s.b=nil
return as
end
end,
[12]=function(b,bR,h,Q,a,F,w,b2,an,v,J,bv)
return function(r,aa)local n,m=b2(r.c),bR[r.lv]local cK=h.loans(r)local aD=h.depTarget(r);r.dep=v(0,J(r.dep+(aD-r.dep)*(aD>r.dep and 0.06 or 0.14)))
local as=cK*m[3]/52-r.dep*0.045/52-35-(r.cap+r.dep)*0.011/52
local a6=w(8)==1 and cK*w(9)/1000*m[4]*(n=='decline'and 3 or n=='boom'and 0.5 or 1)or 0
if a6>r.cap*0.02 then an(b('–ë'),b('˝Y&ﬁJ BO&˘P ~&“—ÑG˜p◊E')..a.dollars(J(a6))..'.')end
r.w=bv(J(as-a6));r.cap=J(r.cap+r.w)local cP=(r.own or 0)/v(1,r.cap)r.tr=F(r.tr+(r.w>=0 and 0.25 or-0.5)+({0.15,0,-0.14})[r.lv]-(cP>0.25 and 0.5 or 0)-(n=='decline'and 0.3 or 0)+(60-r.tr)*0.004,2,95)if aa then aa.bizProfit=(aa.bizProfit or 0)+r.w end
if r.cap<v(2000,r.dep*0.03)then h.ruin(b('ÿ@UœRC·J”FCuZpIÊÛ'));if aa then aa.stopReason=b('ı  ')end;return end
local d=m[5]*(n=='decline'and 3 or 1)*(r.tr<35 and 3 or r.tr>70 and 0.6 or 1)*(cP>0.4 and 2.5 or 1)
if r.dep>r.cap and w(10000)<=d and not Q.q[1]then
h.run(r);if aa then aa.stopReason=b('–£PœE◊ÌL+IE‡')end
end
end
end,
[13]=function(h,a,l,p,dR,J)
return function()local z=l.S(a.hero);if not z or l.Cities()[z].ghost then return{}end
local K=h.cache;if K and K.c==z and K.d==p()and K.n==#h.s.r then return K.l end
local B,bK={},{[z]=true}for V,i in ipairs(h.s.r)do if i.a==z then bK[i.b]=true elseif i.b==z then bK[i.a]=true end end
for V=1,5 do
local be=l.roadPath(l.cityHex(z),function(j)local f=l.S(j);return f and not bK[f]and not l.Cities()[f].ghost end)if not be then break end
local aD=l.S(be[1]);bK[aD]=true
local t,c=l.Cities()[z],l.Cities()[aD]local T=t.railNet and t.railNet==c.railNet and t.station and c.station or false
if#be<=16 then B[#B+1]={b=aD,path=be,old=T,cost=J(dR(z,aD,be)*(T and 1.15 or 1)),full=h.railFull(z,aD,#be-1)}end
if a.pause then a.pause()end
end
h.cache={c=z,d=p(),n=#h.s.r,l=B}return B
end
end,
[14]=function(u,b,h,a,l,an,ao,J,a3,aT)
return function(f)local e,z=h.s,l.S(a.hero)if#e.r>=4 then a.err=b('–ßNCeFBƒ ~oG¿«ˆË&DﬁC…KN.');return false end
local aB=f.old and f.cost or aT(f.cost*0.2);if a3(aB)then return false end
return u.tx(function()ao(aB);local i={id=e.n,a=z,b=f.b,path=f.path,cost=f.cost,full=J(f.full),p=f.old and 100 or 0,paid=aB,q=f.old and 7 or 10,fare=0,w=0,y=a.year,weeks=10+4*(#f.path-1)}
e.n=e.n+1;e.r[#e.r+1]=i;h.cache=nil
an(b('–ñS’=@e'),h.line(i)..(f.old and b(':@eB F√CÕ—ÑN^qD^.')or b(':*LƒhS ¡ H]GıeRt]EKZ.')))
if a.Past then a.Past.add((f.old and b('˛UBS’=@ef')or b('¯QBS’=@ef'))..h.line(i)..'.')end
return true
end)end
end,
[15]=function(ak,b,h,ae,Q,l,w,an,v,C,p,ao,J,bv)
return function(i,g,aa)
if i.p<100 then
if i.stop and i.stop>p()then return end
local k=J(i.cost*0.8/i.weeks)if g.cash<k then if not i.dry then an(b('–ñS’=@e'),h.line(i)..b('fORt*QMFDHÌDJ.'))end;i.dry=true;return end
i.dry=nil;ao(k);i.paid=i.paid+k;i.p=C(100,i.p+100/i.weeks)if aa then aa.bizProfit=(aa.bizProfit or 0)-k end
if i.p>=99.5 then i.p=100;l.layRail(i.path);ae.addFame(i.a,20);ae.addFame(i.b,20);ak.refresh()if not Q.push('mg_open',{c=i.b,id=i.id,m=h.line(i)})then an(b('–ñS’=@e'),h.line(i)..b(':@UCXÂ.'))end
if aa then aa.stopReason=b('ıBeBXÂ')end end
return
end
local as,au=h.take(i)if i.stop and i.stop>p()then as=0 else i.stop=nil end
as=as*(88+w(24))/100*(i.ex and 1.3 or 1);if i.ex then i.ex=i.ex-1;if i.ex<=0 then i.ex=nil end end
i.w=bv(J(as-au));if i.w>=0 then g.cash=g.cash+i.w else ao(-i.w)end
if aa then aa.bizProfit=(aa.bizProfit or 0)+i.w end
if w(16)==1 then i.q=v(1,i.q-1)end
if i.q<=6 and w(1000)<=(7-i.q)*7 and not Q.q[1]then Q.push('mg_crash',{c=i.a,id=i.id,m=h.line(i)});i.stop=p()+21;if aa then aa.stopReason=b('˛≈UC∆ @e')end end
end
end,
[16]=function(h,ae,Q,F,w,b2,q,v,p,ao,J,bv)
return function(f,g,aa)
f.reach=J(h.readers(f.c))local aD=h.paperTarget(f);f.circ=v(200,J(f.circ+(aD-f.circ)*(aD>f.circ and 0.045 or 0.09)+f.circ*(w(7)-4)/200))f.cr=F(f.cr+(f.tone==1 and(82-f.cr)*0.012 or f.tone==2 and(22-f.cr)*0.016 or(34-f.cr)*0.014),3,97)
local n=b2(f.c);local dq=n=='decline'and 0.72 or n=='boom'and 1.2 or 1
local as=f.circ*0.042*dq*(({0.97,1.1,1})[f.tone])+(f.tone==3 and 70 or 0)f.w=bv(J(as-185-f.circ*0.0135));if f.w>=0 then g.cash=g.cash+f.w else ao(-f.w)end
if aa then aa.bizProfit=(aa.bizProfit or 0)+f.w end
if q(p()/7)%8==0 then local k=f.cr>=60 and 2 or f.cr<25 and-1 or 1;for K in pairs(ae.fame)do if k<0 or ae.getFame(K)<60 then ae.addFame(K,k)end end end
if w(1000)<=(f.tone==2 and 14 or f.tone==1 and 4 or 2)and not Q.q[1]then h.suit(f)end
end
end,
[17]=function(u,b,h,a,l,an,ao,J,a3,af)
return function()local z=l.S(a.hero);local x=z and l.Cities()[z]if not x or x.ghost or(x.class or 1)<2 then a.err=b('–óÃICV·AA =ˆFz¡ OÛ');return false end
if a3(h.PAPER)then return false end
return u.tx(function()ao(h.PAPER);local cT=J(h.readers(z));h.s.p={c=z,reach=cT,circ=J(cT*0.16),cr=50,tone=1,w=0,d=-99,y=a.year}an(b('–ì'),b('¿LƒR^LPSW QPR &G–ïEOÀZAY˘uL.'))
if a.Past then a.Past.add(b('˙V∆ÿÕÁ‹NFe ')..af(z)..'.')end;return true
end)end
end,
[18]=function(u,b,h,a,an)
return function(aL,Y)
local e,g,k=h.s,a.person,0
if aL=='b'and e.b then k=h.bankValue(e.b)elseif aL=='p'and e.p then k=h.paperValue(e.p)elseif aL=='r'then local i=h.find(Y);if not i then return false end;k=h.railValue(i)else return false end
return u.tx(function()g.cash=g.cash+k;if aL=='b'then e.b=nil elseif aL=='p'then e.p=nil else local i,d=h.find(Y);if i.p>=100 then e.old=e.old or{};e.old[#e.old+1]=i.path end;table.remove(e.r,d)end
h.cache=nil;an(b('–ëÁCD'),b('¿H◊EB')..a.dollars(k)..'.');return true
end)end
end,
[19]=function(b,h,a,q,p,af)
return function()local e,g=h.s,a.person
a.header(b('–ëÁCD'),b('  ')..a.money(g.cash))local c=a.wrap(b('–óÃIÊﬂD»LƒÙSV^ DOŒ ZA·Q[P ~^ÕXoÛ'),76,444,23)+8
local function bZ(x,t,a_)a.card(8,c,464,74,a_);a.bold(20,c+8,x,430,20);a.text(20,c+40,t,430,17);c=c+80 end
local r,f=e.b,e.p
bZ(b('–ë')..(r and' ¬∑ '..af(r.c)or''),r and b(' ')..a.money(r.cap)..b(' ¬∑  ')..a.money(r.dep)..b('„R+S ')..a.money(r.w)or b(' ')..a.dollars(h.BANK)..b('„ÙCUAACLƒ'),function()a.screen='mg_bank'end)
bZ(b('–ì')..(f and' ¬∑ '..af(f.c)or''),f and b(' ')..a.num(f.circ)..b('„R+S ')..a.money(f.w)or a.dollars(h.PAPER)..b('„@UœËJF‡DA]'),function()h.say=nil;a.screen='mg_paper'end)
for V,i in ipairs(e.r)do bZ(h.line(i),i.p<100 and b('DHM[FXVE')..q(i.p)..'%'..(i.dry and b('„RN@Uœ')or'')or i.stop and i.stop>p()and b('K’BD«')or b(' ')..i.q..b('/10„R+S ')..a.money(i.w),function()h.id=i.id;a.screen='mg_line'end)end
if#e.r<4 then a.btn(8,c+2,464,54,b('¿HÊ÷ZAÀ÷S’Ôˆ@e'),function()a.screen='mg_rails'end)end
a.bottom(a.go('deals'))end
end,
[20]=function(u,b,bR,h,o,a,aG,bq,af)
return function()local r,g=h.s.b,a.person
a.header(b('–ë'),r and af(r.c)or b('ÔŒ@UAA'))
if not r then
local c=a.wrap(b('–õˆAÃ‘@UFƒ@¡CP@Y@eG¿ÈBjPL«F—çwCSE∆NG˛⁄BL√ˆF ~o@UIz~«PÛ'),84,444,26)+12
c=a.wrap(b('–ßt COÍ¡C@YFtÕÁCzIAtËUC·¡[PW—ÑÛ'),c,444,26)+16
a.btn(8,c,464,60,b('˙ÂI◊„ ')..a.dollars(h.BANK),aG(b('˙ ?'),b('–ò  ')..a.dollars(h.CHARTER)..b('ﬁ¡ÎÍ&FQAAˆD≈G˙DJ]CD◊N TMJ^.'),h.openBank,b('˙')))
a.bottom(a.go('mogul'));return
end
local c=78
local function X(s,ab)a.text(16,c,s,270,18);a.bold(290,c,ab,176,18);c=c+27 end
X(b('ı '),a.dollars(r.cap));X(b('ı ˆ'),a.dollars(r.dep));X(b('–†◊E@Y'),a.dollars(h.loans(r)));X(b('–õ  —Ñ'),a.dollars(h.vault(r)));X(b('¿zIB+Sˆ'),a.dollars(r.w))
bq(c,b('˝'),r.tr,100);c=c+32
a.text(16,c,b('˛@»@Y:'),440,18);c=c+26
for d=1,3 do local t=8+(d-1)*157;a.btn(t,c,150,48,o(bR[d][1]),function()u.tx(function()r.lv=d;return true end)end);if r.lv==d then a.box(t+3,c+3,144,42);a.box(t+4,c+4,142,40)end end
c=c+56
local I=r.cap>=400000 and 100000 or r.cap>=150000 and 25000 or 10000
a.btn(8,c,228,48,b('ı ')..a.money(I),function()h.move(I)end);a.btn(244,c,228,48,b('–ó ')..a.money(I),function()h.move(-I)end);c=c+56
c=a.wrap((r.own or 0)>0 and b('€PAÙ@Uœ ')..a.dollars(r.own)..b('G˙ —ç^ =ˆPqT.')or b('–òW—ÑBÊﬂ«IA’ÕG–ïA◊ NF‰[ B¡.'),c,444,21,2)+6
a.btn(8,c,228,48,b('ı«IW—ÑB')..a.money(I),function()h.borrow(I)end);a.btn(244,c,228,48,b('ı'),function()h.borrow(-I)end);c=c+56
if c<=644 then a.btn(8,c,464,48,b('¿H»◊„ ')..a.dollars(h.bankValue(r)),aG(b('¿H»◊?'),b('ı‡A‘W yœUtG–úÊNÕFAƒ“ÊÛ'),function()h.sell('b');a.screen='mogul'end,b('¿')))end
a.bottom(a.go('mogul'))end
end,
[21]=function(b,h,a,l,aG,v,aT,af)
return function()local z=l.S(a.hero)a.header(b('–ñS’=@e'),z and not l.Cities()[z].ghost and b('‹eB')..af(z)or'')local B=h.routes()if not B[1]then a.wrap(b('˙ˆBSj AÀÍ:RU ÿheW@ehW”+.'),90,444,26);a.bottom(a.go('mogul'));return end
local c=a.wrap(b('–†S ‘PYIeG˜HÌ¡R+SAATˆR+Sˆ √@UG–òULWMN@~Î‡Fu D.'),78,444,22)+8
for V,f in ipairs(B)do
a.card(8,c,464,84,aG((f.old and b('˛÷ef')or b('˜H÷ef'))..af(f.b)..'?',f.old and b('˝Dˆˇ@eF‘I7  10Gı[WBOf')..a.dollars(f.cost)..'.'or b('˜O*«ÙDF·J]CE+SG–ïAUAuQ[FDHÌD◊NGıœE')..a.dollars(f.cost)..'.',function()if h.lay(f)then a.screen='mogul'end end,f.old and b('˛')or b('˜')))
a.bold(20,c+8,af(f.b)..' ¬∑ '..a.money(f.cost),430,20)local i={a=z,b=f.b,full=f.full,cost=f.cost,q=10,fare=0};local s,G=h.take(i)a.text(20,c+34,(f.old and b('À÷XVˆ')or b('VF+SI').. 10+4*(#f.path-1))..b('„ﬁDV ')..#f.path-1,430,17)
a.text(20,c+57,b('oUL yˇNPR+Sˆ ')..a.money(aT(v(0,s-G)*1.12))..b('@EJ⁄'),430,17);c=c+90
end
a.bottom(a.go('mogul'))end
end,
[22]=function(u,dc,b,h,o,a,aG,bq,q,p,ao,J,a3)
return function()local i=h.find(h.id);if not i then a.screen='mogul';return end
a.header(b('–ñS’=@e'),h.line(i))local c=82
local function X(s,ab)a.text(16,c,s,270,18);a.bold(290,c,ab,176,18);c=c+29 end
X(b('ı'),a.dollars(i.paid or i.cost))if i.p<100 then
X(b('ıR+SˆÎDHÀ'),a.dollars(J(i.cost*0.8/i.weeks)));bq(c,b('–ì'),i.p,100,q(i.p)..'%');c=c+36
c=a.wrap(i.dry and b('˝UœRNG–†C«ÎJqOˆP@^].')or i.stop and i.stop>p()and b('–†X D« ˇ¡@f')..i.stop-p()or b('–†S ‘G˝UA~« ›SÌj.'),c,444,25)+12
else
X(b('¿zIB+Sˆ'),a.dollars(i.w));X(b('˜·&C‘'),i.q..'/10')if i.stop and i.stop>p()then X(b('¿’BD« ˇ¡@'),tostring(i.stop-p()))end
c=a.wrap(i.q<=6 and b('–†S DÂG¯BÕ ˆ›≈U.')or b('¿‘ILMG˜Â*‘IdUfoMCVt.'),c,444,23)+8
a.text(16,c,b('–ë:'),440,18);c=c+26
for d=-1,1 do local t=8+(d+1)*157;a.btn(t,c,150,48,o(dc[d][1]),function()u.tx(function()i.fare=d;return true end)end);if(i.fare or 0)==d then a.box(t+3,c+3,144,42);a.box(t+4,c+4,142,40)end end
c=c+60
if i.q<10 then a.btn(8,c,464,52,b('¿LSÊ÷‘I¬∑ ')..a.dollars(h.railFix(i)),function()local k=h.railFix(i);if not a3(k)then u.tx(function()ao(k);i.q=10;return true end)end end);c=c+60 end
end
a.btn(8,c,464,52,(i.p<100 and b('–ëH÷A‰»¬∑ ')or b('¿H»e„ '))..a.dollars(h.railValue(i)),aG(b('¿?'),h.line(i)..b('Gıj@‘ ')..a.dollars(h.railValue(i))..'.',function()h.sell('r',i.id);a.screen='mogul'end,b('¿')))
a.bottom(a.go('mogul'))end
end,
[23]=function(u,b,h,o,dl,a,aG,bq,v,p,af)
return function()local f=h.s.p
a.header(b('–ì'),f and af(f.c)or b('N¡P‡DIB AU'))if not f then
local c=a.wrap(b('–ëÁ‹NB∆ˆ DOÔG˝Uœ*z]MRt]FQESNË—çHFMWL&VqsˇˇNPÕ◊G–ò BTCVEÊﬂKDIW.'),84,444,26)+16
a.btn(8,c,464,60,b('˙V»N„ ')..a.dollars(h.PAPER),aG(b('˙V»N?'),b('˜◊FBA+iFXiRCMG¿LƒC[˘Õ‘PﬁÈ.'),h.openPaper,b('˙')))
a.bottom(a.go('mogul'));return
end
a.text(16,76,b('–¢ ')..a.num(f.circ)..b('„ B+Sˆ ')..a.dollars(f.w),448,19)bq(104,b('˝'),f.cr,100)for d=1,3 do local t=8+(d-1)*157;a.btn(t,136,150,46,o(dl[d][1]),function()u.tx(function()f.tone=d;return true end)end);if f.tone==d then a.box(t+3,139,144,40);a.box(t+4,140,142,38)end end
local c=a.wrap(h.say or f.tone==1 and b('–ß√]hNCÒ«P¡ÕÁFAMˆ“ÊG¯E…O.')or f.tone==2 and b('˛z*HÍ¡[WOFBVLCNG–òÙˇCV‘PW.')or b('ı‡DAVÁŒqz‡ ˆG–ßMQSI N.'),192,444,22,4)+6
c=v(c,262)local S=14-(p()-(f.d or-99))if S>0 then a.text(16,c,b('˜+ˆˇ T&ÙL’@f')..S,448,19);c=c+36
else for j,m in ipairs(h.DO)do
local ec=not m[5]or m[5]()a.btn(8,c,464,50,'',function()h.act(j)end);a.bold(18,c+5,o(m[1]),440,18);a.text(18,c+27,ec and b('2ÙdB¬∑ﬁÍB')..m[2](f)..'%'or o(m[6]),440,16);c=c+56
end end
a.btn(8,c+4,464,48,b('¿H»N„ ')..a.dollars(h.paperValue(f)),aG(b('¿H»N?'),b('¯VhoﬁCzJFw=p»Et.'),function()h.sell('p');a.screen='mogul'end,b('¿')))
a.bottom(function()h.say=nil;a.screen='mogul'end)end
end,
[24]=function(u,b,aF,Z,a,l,U,bu,p)
return function(j)local m,n,g=Z.DO[j],Z.e,a.person
if not m or not Z.ready()or j==6 and not n.me then return false end
if(aF.prisonDays or 0)>0 then a.err=b('˙ˆBÊﬂÁE»Í&.');return false end
if m[2]and not U()then a.err=b('˝ —ç⁄E=EzQf')..l.title(l.Cities()[n.c])..'.';return false end
local k=m[3]and m[3]()or 0
if bu(g,k)then return false end
return u.tx(function()local e,aU=m[4](g,n,k)if not e then a.err=aU;return false end
if not a.Week.spend(120)then return false end
g.cash=g.cash-k;n.did=p();Z.say=e
a.log(b('˝'),Z.name(j)..'. '..e);return true
end)end
end,
[25]=function(b,Z,a,l,q,U,dK,v,ca,p)
return function()local n=Z.e;if not n then a.screen='deals';return end
a.header(b('˝'),ca(n))a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=n.n,cid=n.c,fem=n.f,age=(n.end_ or a.year)-n.by},n.cl>=70 and 1 or n.cl<25 and 2 or nil)a.bold(136,74,n.n,330,22)
local bd=Z.title(n):gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper)a.wrapAt(bd..', '..(n.end_ or a.year)-n.by..b(' .'),136,102,330,21,1)a.text(136,126,b('–ñ¡: ')..l.title(l.Cities()[n.c])..(n.wed and b('„WtW ')..n.wed or''),332,17)
a.text(136,150,b('˝ ')..n.cl..'/100',190,18);a.box(136,174,314,12);a.ink(136,174,q(n.cl*3.14),12)local c=204
if Z.say then c=a.wrap(Z.say,c,444,23,4)+6
else for d=#n.hist,v(1,#n.hist-3),-1 do a.bold(16,c,tostring(n.hist[d][1]),56,17);a.text(78,c,n.hist[d][2],384,17);c=c+23 end end
c=v(c+6,306)local function bY()Z.say=nil;a.screen='deals'end
if n.st then a.wrap(n.st=='dead'and b('˝≈BNG–òDiA·JpFOÓ»“LIj.')or b('€@ﬂ…SpG–úÊNÕFˇ¡*z¡ XÂT.'),c,444,25);a.bottom(bY);return end
if n.me or n.owe then a.text(16,c,n.me and b('€@YŒ ')..a.dollars(n.me)or b('ıj@YŒ ')..a.dollars(n.owe),448,18);c=c+26 end
if not Z.ready()then a.text(16,c,b('–£MÃIVBL’@f').. 14-p()+n.did,448,18);a.bottom(bY);return end
for j,m in ipairs(Z.DO)do if j<6 or n.me then
local e=m[2]and not U()and b('ÁEAD')or j==4 and b(' ')..a.dollars(dK())..b('Î~')or m[3]and a.dollars(m[3]())or b('2 ')if m[2]and not U()then a.card(8,c,464,50)else a.btn(8,c,464,50,'',function()Z.doit(j)end)end
a.bold(18,c+5,Z.name(j),444,18);a.text(18,c+27,e,444,16);c=c+55
end end
a.bottom(bY)end
end,
[26]=function(aW,ck,b,dg,o,a,dn,dp,q,v,C)
return function()local e,g=aW.s,a.person
local bN=a.Family.surname(g.name,false)a.header(b('–†: ')..bN,b('KYUC')..#e.heads+1)a.text(16,78,b('–ß√IHB')..e.hon,230,18);a.box(250,82,214,12);local R=q(dp(e.hon)*1.07);a.ink(e.hon>=0 and 357 or 357-R,82,v(1,R),12)
local c=106
if e.relic then a.text(16,c,b('–ò ˇÌ^~f')..o(dg[e.relic][1]),448,18);c=c+26 end
if e.will then c=a.wrap(o(dn[e.will.k])..(e.will.k=='rich'and a.dollars(e.will.n)or'')..b(',  ')..e.will.by..b(' '),c,444,23,2)+4 end
local B=e.heads
local s,r=a.pager(644,#B,4)for j=s,r do
local f=B[#B+1-j]a.card(8,c,464,112);a.box(16,c+6,92,100);a.Face.who(18,c+8,0.8,{name=f.n,cid=1,fem=f.f,age=C(70,f.d-f.b)})a.bold(122,c+10,f.n,340,20);a.text(122,c+38,f.b..'‚Äì'..f.d..' ¬∑ '..o(ck[f.k]or ck.plain),340,18)
if f.w then a.wrapAt('¬´'..f.w..'¬ª',122,c+64,336,20,2)end
c=c+120
end
a.bottom(a.go('self'))end
end,
[27]=function(u,aq,b,aF,h,o,a,l,w,C,p)
return function()local e,g=h.s,a.person
if not e.k or e.fin or e.n>=3 or p()-(e.did or-99)<28 then return false end
if(aF.prisonDays or 0)>0 or not l.S(a.hero)then a.err=b('˝ —ç⁄E=EI‹eÛ');return false end
if not a.Week.spend(120)then return false end
return u.tx(function()e.did=p()if aq.try(e.k=='med'and 5 or e.k=='doc'and 4 or 6,10)then e.q=C(100,e.q+8);e.next=C(e.next,p()+10+w(20));h.say=b('¯MÌ=dG¯BÙ-wƒM[.')else e.next=e.next-40;h.say=o(({{'ıjﬁJpIA&œE…ÓJG–¢ﬁˆ[F⁄B=ˆ.'},{'¿Y OVeFRr’U ~oFAX EK~Û'},{'¿DG¯E∆d“LIÊCX«W oLÃ^.'}})[w(3)])end
return true
end)end
end,
[28]=function(c9,b,ag,h,Q,o,a,q,C,p)
return function()local e=h.s;if not e.k then a.screen='deals';return end
local f=ag[e.k]a.header(b('–¢'),o(f[1]))local c=a.wrap(o(f[2]),84,444,27)+14
a.text(16,c,b('˜+VRUf')..C(3,e.n)..b('  3'),448,19);c=c+30
a.text(16,c,b('¿'),180,19);a.box(200,c+5,264,13);a.ink(202,c+7,q(260*(e.q or 0)/100),9);c=c+40
for j=1,C(3,e.n)do a.ink(18,c+8,7,7);c=a.wrapAt(o(Q.defs['sq_'..e.k..j].t),38,c,420,24,1)+6 end
if e.fin then a.wrap(o(c9[e.fin]),c+8,444,26)
else
if h.say then c=a.wrap(h.say,c+8,444,24,4)+8 end
local S=28-(p()-(e.did or-99))if e.n<3 then if S>0 then a.text(16,c+8,b('–ò»VBÊﬂL’@f')..S,448,18)else a.btn(8,c+8,464,58,o(f[3])..b(' ¬∑ 2 '),function()h.search()end)end
else a.wrap(b('˙DJ[r+&hG˙*z¡Wj.'),c+8,444,25)end
end
a.bottom(function()h.say=nil;a.screen='self'end)end
end,
[29]=function(a)
return function(R)local g=a.person
if R.k=='rich'then return g.cash>=3000 or#a.Items.allProps()>0 and g.cash>=800 or(a.Mogul and a.Mogul.worth()or 0)>3000
elseif R.k=='love'then return a.Family.p and a.Family.p.st>=2 or#a.Family.kids>0 or a.Pal and a.Pal.alive()and a.Pal.e.cl>=40
elseif R.k=='road'then return#a.Know.visitedCityIds()>=8 end
return not(g.traits and g.traits.record)and not a.Temper.has('hard')and(a.Street and a.Street.get().jobs or 0)<5
end
end,
[30]=function(b,h,ae,bU,o,a,l,F,aA,w,q,aK)
return function(cX)local e,m,g=h.s,aA(),a.person;if not m then return''end
local f=e.q+w(17)-9
e.fin=f>=80 and 3 or f>=48 and 2 or 1
local ai=({4,18,40})[e.fin]for K,x in ipairs(l.Cities())do if not x.ghost and x.country==l.C(a.hero)then ae.addFame(K,cX==1 and q(ai/4)or K==l.S(a.hero)and ai or q(ai/2))end end
e.inc=({1,10,35})[e.fin]+q(aK(m)/8)*e.fin;e.left=({40,250,700})[e.fin]
g.mood=F((g.mood or 60)+({-8,15,35})[e.fin],0,100);if a.Odds then a.Odds.xp(({20,50,90})[e.fin])end
if a.Clan and e.fin>=2 then a.Clan.s.m.opus=o(m.t)end
a.Past.add((e.fin==3 and b('˝SEAJ”f')or e.fin==2 and b('˝SEAsuUf')or b('˝SEAƒEHŒf'))..o(m.t)..'.',true)
return o(bU[m.id][e.fin])..(cX==1 and b(' –êiBˇ‘@ErG€ ˇNC√CEt.')or'')end
end,
[31]=function(u,aq,b,aF,h,a,aA,w,q,C,p,dQ,cd,aK,bh)
return function(at)local e,m,g=h.s,aA(),a.person
if not cd()or(aF.prisonDays or 0)>0 then return false end
if at==3 then
local k=h.fee();if aq.need(g,k)or not a.Week.spend(60)then return false end
return u.tx(function()g.cash=g.cash-k;e.did=p();local f=e.q;h.say=(f>=70 and b('–óQÈËYJ*«Io‘qK‰ZP~G')or f>=48 and b('–óQÈWÓJf˚–ñÿ¸G–òrÓJFCYMG')or b('–óQÈrJZr~G¿X^Ù√ﬂÓJ ·J]G'))..b('€ pOZFwSG˛√Ed ')..C(100,f+4)..'/100.';dQ(4);return true end)
end
if g.energy<20 then a.err=b('¯ﬂXÕ 20Õ~HD.');return false end
if not a.Week.spend(at==1 and 180 or 120)then return false end
return u.tx(function()g.energy=g.energy-(at==1 and 12 or 14);local bL=aK(m)if at==1 then local cD=w(100)<=35+q(bL/2)+a.Odds.s(6)*2;bh(5+q(bL/34),cD and 2 or 0);h.say=cD and b('˜œ~P¡ ÊZ”IjG–¢CAsp ˆ.')or b('–ú+U]G–óQEL+S»…z¡[.')
else local a6=w(100)<=62-q(bL/3);bh(10+q(bL/25),a6 and-2 or 0);h.say=a6 and b('–ëDHGı ~^Ë√Cƒ sZp.')or b('–ëDEAKA…].')end
return true
end)
end
end,
[32]=function(A,b,ag,h,bz,o,a,aK)
return function()a.header(b('˝ '),b('~]Fﬂÿ¡'))local c=a.wrap(b('¿«IVFÃÁENFÿA≈G¯ﬂtÃE…&C35  100GıˇI·◊N[F⁄BdRCN.'),76,444,22)+8
for j,m in ipairs(ag)do
local k=aK(m)if k>=bz then a.btn(8,c,464,84,'',function()a.confirm(o(m.t)..'?',o(m.x),function()h.start(j)end,b('¯'))end)else a.card(8,c,464,84)end
a.bold(18,c+4,o(m.t),444,19);a.wrapAt(o(m.x),18,c+27,444,17,2);a.text(18,c+63,a.lower(A.craftName(m.c[1]))..b('  ')..a.lower(A.craftName(m.c[2]))..': '..k..' / '..bz,444,15);c=c+90
end
a.bottom(a.go('self'))end
end,
[33]=function(u,b,h,bU,o,a,F,aA,q,v,p,az)
return function()local e,m=h.s,aA();if not m then return az()end
a.header(b('˝ '),o(m.t))local c=a.wrap(o(m.x),80,444,25)+8
for j=1,5 do a.box(16,c+4,14,14);if e.fin or j<e.st then a.ink(19,c+7,8,8)end;if j==e.st and not e.fin then a.bold(40,c,o(m.s[j]),420,19)else a.text(40,c,o(m.s[j]),420,19)end;c=c+28 end
c=c+6
if e.fin then
c=a.wrap(o(bU[m.id][e.fin]),c,444,26)+10
if(e.left or 0)>0 then c=a.wrap(b('¿z]MPR+Sˆ ')..a.dollars(e.inc)..'.',c,444,24)+8 end
a.btn(8,590,464,54,b('¯»VCS'),function()h.s={inc=e.inc,left=e.left}end)
a.bottom(a.go('self'));return
end
a.text(16,c,b('˜'),180,18);a.box(216,c+4,180,14);a.ink(218,c+6,q(176*F(e.pr,0,100)/100),10);a.text(404,c,v(0,e.pr)..'%',66,18);c=c+30
if h.say then c=a.wrap(h.say,c,444,23,4)+8 end
local S=7-(p()-(e.did or-99))
if e.turn then c=a.wrap(b('–® suUG¯BÙ-wM[.'),c,444,24)+8
elseif S>0 then a.text(16,c,b('˜+ˆˇhOÙL’@f')..S,448,18);c=c+32
else
for j,f in ipairs({{{'–†X»ˇQS]'},{'3ÙdF~HDI-12„Ë+U]Fﬂe'}},{{'–†X»DH'},{'2ÙdF~HDI-14„PÿCiF N JO'}},{{'¿Ó»QÀ'}}})do
a.btn(8,c,464,50,'',function()h.work(j)end);a.bold(18,c+5,o(f[1]),444,18);a.text(18,c+27,f[2]and o(f[2])or a.dollars(h.fee())..b('„WTN*OqKÊN'),444,16);c=c+56
end
end
a.btn(8,c,464,46,e.auto and b('Ï&Q[ TˆR+Sˆ:@')or b('Ï&Q[ TˆR+Sˆ:RN'),function()u.tx(function()e.auto=not e.auto or nil;return true end)end)
a.bottom(function()h.say=nil;a.screen='self'end)end
end,
[34]=function(b,ag,h,o,a,ce)
return function()local e,I=h.s,h.stars();local k=0;for V,m in ipairs(ag)do if I[m.id]then k=k+1 end end
a.header(b('–ò'),b('¡ ')..k..b('  ')..#ag)
local c=74
if e.k then local m=ag[e.k]c=a.wrap((e.st==2 and b('¿: ')or e.st==1 and b('˜i ]f')or b('€Ppf'))..o(m.t)..'. '..o(m.x),c,444,23)+6
else c=a.wrap(h.open()and b('˙ﬂ∆F«IÊﬂ*LƒCA[˘G–ó¡ ·ˆ[RœÍ.')or b('–ò&CL‘P*LƒCA[˘BVh&.'),c,444,23)+6 end
for j,m in ipairs(ag)do
local bD=h.open()if bD then a.btn(8,c,464,52,'',function()a.confirm(o(m.t)..'?',o(m.x),function()h.take(j)end,b('–ë'))end)else a.card(8,c,464,52)end
ce(30,c+26,13,I[m.id]);a.bold(54,c+5,o(m.t),400,18);a.text(54,c+28,o(m.x),408,15);c=c+56
end
a.bottom(a.go(h.open()and'deals'or'self'))end
end,
[35]=function(A,h,a,F,q,v,C)
return function()local g,k=a.person,0
local W=a.Clan and a.Clan.s.m or{}
local function ar(t)k=k+t end
ar(C(20,q(A.age(g)/4)));ar(C(15,q(math.log(v(1,W.top or g.cash))*1.3)));ar(C(12,q((W.fame or 0)/8)));ar(W.opus and 10 or 0);ar(W.mayor and 8 or 0)ar(C(9,#a.Family.kids*3));ar(a.Family.p and a.Family.p.st>=2 and 5 or 0);ar(a.Pal and a.Pal.e and a.Pal.e.cl>=50 and 6 or 0)
local M=a.Dream;for V,f in ipairs(M and M.past or{})do ar((f[2]or 0)*2)end;if M and M.s and M.s.st then ar(M.s.st*2)end
if h.s.st==2 then ar(6)end;if a.Secret and(a.Secret.s.fin or 0)>=2 then ar(4)end
ar(-C(15,q((W.cell or 0)/26)))return F(k,1,100)end
end,
[36]=function(b,o,a)
return function()local au={}if a.Dream and a.Dream.s and not a.Dream.s.st then au[#au+1]=b(' ˚')..a.Dream.title()..b('¬ª')end
if a.Opus and a.Opus.s.k and not a.Opus.s.fin then au[#au+1]=b('¬´')..o(a.Opus.LIST[a.Opus.s.k].t)..b('¸,  ')..a.Opus.s.st..b('  5')end
if a.Secret and a.Secret.s.k and not a.Secret.s.fin then au[#au+1]=b('~∆=')end
if a.Pal and a.Pal.e and a.Pal.e.me then au[#au+1]=b('  ')..a.dollars(a.Pal.e.me)end
if a.Fork and a.Fork.s.w then au[#au+1]=b('‰M◊]CpEj^W')end
return au
end
end,
[37]=function(de,A,b,ag,aF,h,av,dh,o,a,l,q,v,ce,d3)
return function()local g=a.person;if not g then a.screen='start';return end
local cE=a.Clan and a.Clan.hall()or{};local bt=cE[#cE];local d=bt and bt.n==g.name and bt.k or'plain'local dU=(g.birthY or 1900)*7+a.year
a.bold(16,8,b('ı–ï–ß–ï–†¯–ò–ô –õ–ò˜–¢˙˛'),448,30,true)
a.line(10,44,470,44);a.line(10,47,470,47)a.text(16,51,l.shortPlace(a.hero)..' ¬∑ '..a.year..b('„ ˘Uf~∆s'),448,16,true)a.line(10,73,470,73)a.bold(16,84,o(de[d][dU%2+1]),448,28,true)local c=128
a.box(14,c,152,166);a.box(17,c+3,146,160);A.portrait(20,c+5,g,1.38)
a.bold(180,c,g.name,286,22);a.text(180,c+30,A.birthYear(g)..'‚Äì'..a.year,286,19)a.wrapAt((aF.epitaph():gsub('%.$',''))..'.',180,c+58,284,22,3)a.wrapAt(b('¿H~÷zŸf')..av.came()..b(' .'),180,c+130,284,22,1)
c=304
c=a.wrap(o(dh[d]),c,448,22,3)+4
local n=a.Pal and a.Pal.alive()and a.Pal.e
if n and n.cl>=40 then c=a.wrap(b('˚–úr=^ZpIEA‰ZAe¸FViM@≈F')..n.n..'.',c,448,22,3)+4 end
local E=a.Foe and a.Foe.e
if E and not E.st and E.h>=30 then c=a.wrap(b('˚˜›tË…LIiM[?¸‹ViMPOF')..E.n..'.',c,448,22,2)+4 end
local ai={}for j=2,#a.Past.life do local f=a.Past.life[j];if f[4]then ai[#ai+1]=f end end
for j=v(1,#ai-q((506-c)/46)),#ai do if c<520 then a.bold(16,c,tostring(ai[j][2]),54,17);c=a.wrapAt(ai[j][3],74,c,390,20,2)+3 end end
local aE=d3()if aE[1]and c<530 then c=a.wrap(b('˙DJ”f')..table.concat(aE,', ')..'.',c+2,448,21,2)+4 end
local k=av.score()a.line(10,584,470,584);a.bold(16,594,av.verdict(k),350,22);a.bold(376,590,k..'/100',90,28)for j=0,4 do ce(34+j*40,644,15,k>=10+j*18)end
if h.s.k then a.text(230,634,o(ag[h.s.k].t)..(h.s.st==2 and b(': ')or b(': ')),238,17)end
a.bottom(a.go('bio_end'))end
end,
[38]=function(b,ag,h,av,o,a,l,w,q,C,p,bi)
return function(g,aP,dJ)local e=h.s;local k=0;for V in pairs(e.crew)do k=k+1 end
local d={4,3,1,2};local n;for V,i in ipairs(d)do n=n or e.crew[i]end
a.Past.add(b('–ëÁC⁄OUf')..o((bi()or ag[1]).t)..'. '..a.dollars(aP)..'.',true)local I=a.Street and a.Street.get();if I then I.jobs=(I.jobs or 0)+3;I.rep=C(100,(I.rep or 0)+20);local aZ=l.C(a.hero);if aZ then I.heat[aZ]=C(100,(I.heat[aZ]or 0)+35)end end
g.cash=g.cash+aP;av.xp(60);h.s.n=(e.n or 0)+1;local dr=e.al or 0;h.close(true)h.s.due=n and{k=dJ or(dr>=1 and w(2)==1 and'he_cop'or w(2)==1 and'he_back'or'he_loud'),d=p()+60+w(200),n=n.n,f=n.f,v=q(aP*0.12)}or nil
end
end,
[39]=function(u,b,h,av,bB,o,a,F,w,q,U,p)
return function(i)local e=h.s;if not U()or e.crew[i]or(e.ask and e.ask[i]and p()-e.ask[i]<3)or not a.Week.spend(60)then if e.ask and e.ask[i]and not a.err then a.err=b('¯V ˆhKÌNG˜‰MCL’*≈@.')end;return false end
return u.tx(function()e.ask=e.ask or{};e.ask[i]=p()local k,E=a.Foe.somebody(nil,w(2)==1);local d6=6+w(16);local I=a.Street and a.Street.get().rep or 0
local aK=F(w(7)+q((e.cut or 40)/18)+(I>=40 and 1 or 0),1,10)if(e.cut or 40)/4+av.s(5)<d6 then h.say=k..b('f˚–óBÀˆ@Yˆ  CÙ√ﬂOXQ¸G–ò@ÒIsÂd.')
else e.crew[i]={n=k,f=E and true or false,s=aK,q=w(#bB)};h.say=k..b('P@SG')..(aK>=8 and b('˙“ OÓ ˆ ¡K^G')or aK>=5 and b('˝SE=NG')or b('–óQEUING'))..b('¿: ')..o(bB[e.crew[i].q][1])..'.'end
return true
end)end
end,
[40]=function(u,b,h,av,o,a,l,w,q,U,v,C,p)
return function()local e=h.s;if not U()then return false end
if p()-(e.sd or-9)<4 then a.err=b('¯CSTCj T@UG¿~ÊMC“z.');return false end
if not a.Week.spend(120)then return false end
return u.tx(function()e.sd=p()if w(100)<=78+av.s(6)*2-q((e.sc or 0)/5)then e.sc=C(100,(e.sc or 0)+9+av.s(6)+w(6));h.say=o(({{'€ =NCLF⁄BDe  NGı 2:10q 3:40.'},{'€ ÀZAXÂÀWP^qXNZA∆hÈ=.'},{'˜eBV‘ ˛ŸFRœEYMWoBAyO U.'}})[w(3)])
else e.sc=v(0,(e.sc or 0)-6);local I=a.Street and a.Street.get();local aZ=l.C(a.hero);if I and aZ then I.heat[aZ]=C(100,(I.heat[aZ]or 0)+5)end;h.say=b('¯Bd yOZA&&G¿z”IÀ÷ZNq”ˇQ[rY^.')end
return true
end)end
end,
[41]=function(b,ag,h,o,a)
return function()a.header(b('–ëÁ OX'),b('OP*«INF…ˇ'))local c=a.wrap(h.able()and b('€LMC√ÎTG˝JCˆFO+ÌA◊G¿¡Ãf')..b('X“¡@E”AN“ˆ.')or b('–ìe ˇ¡RC·G˜+ˆˇCSEÿÊﬂL’RÃÁEN.'),80,444,24)+10
for j,m in ipairs(ag)do
if h.able()then a.btn(8,c,464,118,'',function()if h.start(j)then h.say=nil end end)else a.card(8,c,464,118)end
a.bold(20,c+8,o(m.t),440,22);a.wrapAt(o(m.x),20,c+38,440,22,2);a.text(20,c+90,b('˛  ')..a.dollars(m.loot)..b('„W=UC')..a.dollars(m.gear),440,17);c=c+126
end
a.bottom(a.go('deals'))end
end,
[42]=function(b,h,bB,a4,o,a,l,dm,du,q,bi)
return function()local e,m=h.s,bi();if not m then return du()end
a.header(o(m.t),l.title(l.Cities()[e.cid]))local c=72
for i=1,4 do
local n=e.crew[i];a.card(8,c,464,62)if n then a.Face.who(12,c+3,0.49,{name=n.n,cid=e.cid,fem=n.f});a.bold(78,c+4,n.n,290,18);a.text(78,c+41,o(bB[n.q][1]),290,14);a.text(78,c+24,a.lower(o(a4[i]))..' ¬∑ '..(n.s>=8 and b('')or n.s>=5 and b('')or b('')),290,15);a.btn(374,c+8,90,46,b('–£'),function()h.fire(i)end)
else a.bold(20,c+7,o(a4[i]),270,19);a.text(20,c+32,b('KÌ&⁄'),270,16);a.btn(300,c+8,164,46,b('–ò»¬∑ 1Ù'),function()h.hire(i)end)end
c=c+66
end
a.btn(8,c,60,44,'-5',function()h.cut(-5)end);a.text(76,c+12,b('˛^◊Cyˇt ')..(e.cut or 40)..'%',328,19,true);a.btn(412,c,60,44,'+5',function()h.cut(5)end);c=c+50
for j=1,3 do
local R=e.plan[j];a.btn(8,c,464,44,'',function()h.way(j)end);a.text(18,c+12,j..'. '..o(m.a[j])..': '..(R and o(dm[R][1])or b('?')),290,19)if R and(e.sc or 0)>=j*25 then local k=h.chance(j,R);a.text(310,c+13,k>=70 and b('¡')or k>=50 and b('')or k>=34 and b('pV◊]')or b(''),152,18,true)elseif R then a.text(310,c+13,b('=EO+Q'),152,16,true)end
c=c+46
end
a.text(16,c+2,b('–†'),150,18);a.box(170,c+5,294,13);a.ink(172,c+7,q(290*(e.sc or 0)/100),9);c=c+25
if h.say then a.wrapAt(h.say,16,c,448,20,2)end
c=594
a.btn(8,c,228,46,b('–†+Ì¬∑ 2Ù'),function()h.scout()end)
a.btn(244,c,228,46,b('–ò¡ ¬∑ ')..a.dollars(m.gear),function()a.confirm(b('–≠ ˆ?'),b('˙O]@eA…NG˜=UC')..a.dollars(m.gear)..'.',function()h.say=nil;h.go()end,b('–ò¡'))end)
a.btn(8,642,464,40,'',function()a.confirm(b('–†dD÷^◊?'),b('–õˆAO‘[F◊WiMP*S&˘Û'),function()h.close()end)end);a.text(8,652,b('˙ÓQ[ X@S'),464,17,true)
a.bottom(function()h.say=nil;a.screen='deals'end)end
end,
[43]=function(bo,c6,b,h,a4,o,a,l,w,p)
return function(d,K)local e=h.s;local B={1,2,3,4,5,6}for j=6,2,-1 do local H=w(j);B[j],B[H]=B[H],B[j]end
e.at={B[1],B[2],B[3],B[4]};e.k,e.c,e.by,e.say=d,K or l.S(a.hero)or 1,p()+21,nil
local ay={}for d2=1,200 do
e.who,e.cl,e.g={},{},w(5)
for j=1,5 do e.who[j]={a={w(2)-1,w(2)-1,w(2)-1,w(2)-1}}end
local ah=e.who[e.g].a
local G={1,2,3,4};for j=4,2,-1 do local H=w(j);G[j],G[H]=G[H],G[j]end
for j=1,3 do e.cl[j]={G[j],ah[G[j]]}end
local bG=w(2);e.cl[3+bG]={G[w(3)],0};e.cl[3+bG][2]=1-ah[e.cl[3+bG][1]];e.cl[6-bG]={G[4],ah[G[4]]}
local k,a0=0,0
for j=1,5 do if h.fits(j)then k=k+1 end;local cW=true;for H=1,3 do if e.who[j].a[G[H]]~=ah[G[H]]then cW=false end end;if cW then a0=a0+1 end end
if k==1 and(a0==2 or d2>120 and a0<=2)then break end
end
for j=1,5 do
local k,E;for V=1,20 do k,E=a.Foe.somebody(nil,w(2)==1);if not ay[k:match('%S+$')]then break end end
ay[k:match('%S+$')]=1;local f=e.who[j];f.n,f.f,f.r,f.h=k,E and true or false,(d*3+j*2+w(2))%#a4+1,w(#c6)end
h.sel=nil;a.filter=1;a.log(b('–ó'),o(bo[d].t)..'.')end
end,
[44]=function(u,bo,b,h,av,ae,Q,o,a,l,w,U,C,p)
return function(j)local e,g=h.s,a.person;local f=e.k and e.who[j];if not f or not U()then return false end
return u.tx(function()local aM=bo[e.k];local c3=j==e.g;e.done[aM.id]=c3 and 2 or 1;e.last=p()
if c3 then
local k=20+l.Cities()[e.c].class*15+w(40);g.cash=g.cash+k;ae.addFame(e.c,12);av.xp(30);g.mood=C(100,(g.mood or 60)+15);e.won=(e.won or 0)+1
e.fin=Q.say(aM.e,f)..b(' ıj sQZA')..a.dollars(k)..'.';a.Past.add(b('ÏÌOÂf')..o(aM.t)..'.')
else
local ah=e.who[e.g];ae.addFame(e.c,-8);g.stress=C(100,(g.stress or 0)+10)e.fin=Q.say({'{n}*‡NqKÓ N J:PˆRIJ{|}ÎFÃI^WJG'},f)..b('–ßL’R+SˆWJ[RDˇPoV&f')..ah.n..'. '..b('ıd“LIO ˆFXihdFA‰Òˆ.')
end
e.ft,e.k=aM.t,nil;return true
end)end
end,
[45]=function(bo,b,h,a4,o,a,l,v,p)
return function()local e=h.s
if not e.k then
if not e.fin then a.screen='deals';return end
a.header(b('–ó'),o(e.ft));a.wrap(e.fin,96,444,30);a.bottom(function()e.fin=nil;a.screen='deals'end);return
end
local aM=bo[e.k]a.header(o(aM.t),l.title(l.Cities()[e.c])..b('„@h·J”I')..v(0,e.by-p()))
a.wrap(o(aM.x),72,448,22,4);a.tabs({b('–õˆ'),b('˜')})local c=210
if a.filter==1 then
for j,f in ipairs(e.who)do
local cN=f.met or 0;a.card(8,c,464,83);a.Face.who(12,c+8,0.62,{name=f.n,cid=e.c,fem=f.f})a.bold(88,c+4,f.n,270,18);a.text(88,c+26,o(a4[f.r]),270,15)
local x={};for H=1,cN*2 do x[#x+1]=h.trait(f,H)end
a.wrapAt(x[1]and table.concat(x,', ')or b('KÌ&œE…√]'),88,c+44,274,18,2)if cN<2 then a.btn(370,c+3,98,38,b('˜'),function()h.talk(j)end)end
a.btn(370,c+42,98,38,f.no and b('ı')or b('˙'),function()f.no=not f.no or nil end)
if f.no then a.line(88,c+14,360,c+14);a.line(88,c+15,360,c+15)else a.hit(8,c,356,83,function()a.confirm(f.n..'?',b('¯»PËÊﬂ~o OG˙¡ÃFAj —çwsK«.'),function()h.accuse(j)end,b('¯'))end,f.n)end
c=c+86
end
if e.say then a.wrapAt(e.say,14,c+2,452,20,2)else a.wrapAt(b('–†Vi 30Ëo‘FOT‘ E*zNG¯MC∆SVTFy yoM.'),14,c+2,452,20,2)end
else
for j=1,5 do
local K=e.cl[j];if K[3]then a.card(8,c,464,74)else a.btn(8,c,464,74,'',function()h.look(j)end)end
a.bold(20,c+7,o(aM.p[j]),330,19);a.wrapAt(K[3]and h.clue(j)or b('”XNI¬∑ 45Ëo‘'),20,c+32,440,20,2);if j>3 then a.text(330,c+8,b(''),130,16)end;c=c+80
end
a.wrap(b('˜+RC≈G–ò@WNSh~o N[FX“ÁEXi?'),c+6,444,24)end
a.bottom(a.go('deals'))end
end,
[46]=function(b,ag,h,df,o,a)
return function()local d=h.no();local n=ag[d];local f=ag[d+1]
a.header(o(n.t),a.year..b(' '))local c=a.wrap(o(df[n.id][1]),84,444,26)+16
a.bold(16,c,b('¿OZB—ç⁄EtU'),448,20);c=c+34
for V,i in ipairs(n.r)do a.ink(18,c+8,7,7);c=a.wrapAt(o(i),38,c,424,25,2)+8 end
local B=h.s.lend;if B then c=a.wrap(b('ıÊUEÙf')..a.dollars(B.v)..b('Gı√hKÌN.'),c+10,444,25)+6 end
c=c+12;for j=1,#ag do local t=20+(j-1)*49;a.box(t,c,40,22);if j==d then a.ink(t+3,c+3,34,16)end;a.text(t-4,c+26,tostring(ag[j].y),50,14)end
if f then a.wrap(b('–ìVi«FiE¡*LtUM[G–¢‹Vi«PœÍ.'),c+56,444,25)end
a.bottom(a.go('self'))end
end,
[47]=function(u,N,aq,b,D,a,am,v,a2)
return function(d,e)local s=N.kidAge(d)if s<7 or s>17 then a2(d,s<7 and b(' YÕL‘WWtAN.')or b('ÁŒC~*HŸ.'));return false end
if d.away then a2(d,b('¡ﬁCXS].'));return false end
local cR=e==2 and am(D.PRICE.priv)or e==3 and am(D.PRICE.board)or 0
if cR>0 and aq.need(a.person,cR*4)then return false end
u.tx(function()d.sch=e>1 and e or nil;d.edu=v(d.edu or 1,2)end)a2(d,e==3 and b('JÙt~◊FR¡ ¡]q UG˝^*EO&T.')or e==2 and b('—ÑiB‹L^FLW‹tG–óB[@Q.')or b('y= YFQEE¡Õœ^*«Io‘.'))
return true
end
end,
[48]=function(u,aq,b,D,a,am,C,a2)
return function(d,at)D.fit(d)if not D.canUni(d)then a2(d,b('drD»OﬂZAK].'));return false end
local k=am(at==1 and D.PRICE.uni or at==2 and D.PRICE.dear or D.PRICE.gift)if at<3 and d.st[4]<(at==1 and 5 or 6)then a2(d,at==1 and b('…‰¡›uÀ:RUﬁ X 5G¿^⁄‘ NMiqeh&ÒMN.')or b('oAWﬁ^ X 6G–òARV›i^@ﬁ&ÒMN.'));return false end
if aq.need(a.person,k)then return false end
u.tx(function()a.person.cash=a.person.cash-k;d.uni={k=at==1 and 1 or 2,y=a.year+5};d.away,d.sch,d.tut=true,nil,nil;d.bond=C(100,d.bond+6);a.log(b('˜'),d.n..(at==1 and b('fKDUCﬁ&ÒMN.')or b('f¡B+ANh&DH.')))end)
a2(d,at==3 and b('oA’ —çjUG¯VhiRV‘Ph—ÑjZF .')or b('«INﬁ¡FApB*HhE UÛ'))
return true
end
end,
[49]=function(N,b,D,di,a,w,v,C,p,J)
return function(d,j)D.fit(d);local s=N.kidAge(d)
if d.uni and a.year>=d.uni.y then d.edu,d.dear=4,d.uni.k==2 or nil;d.uni=nil;d.r=v(d.r or 1,d.dear and 2 or 1);a.log(b('˜'),d.n..b(':@^rU.'))end
if s>=6 and s<=18 and not(d.away and not d.sch)then
local m=function(k,H)if w(100)<=k then D.lift(d,H)end end
if d.sch==2 then m(48,4);m(40,5)elseif d.sch==3 then m(45,4);m(45,2);d.bond=v(0,d.bond-4)elseif(d.edu or 1)>=2 then m(22,4)end
if d.tut then if d.craft and w(2)==1 then d.lv=C(60,(d.lv or 5)+6)else m(60,4)end end
if d.bond>=70 then m(18,w(6))end
end
if s>=18 and d.away and not d.uni then
d.r=d.r or 1
local bj=C(4,(d.edu or 1)+1)if d.r<bj and w(100)<=5+d.st[4]+d.st[2]+(d.dear and 8 or 0)+(d.ch=='work'and 5 or 0)then d.r=d.r+1;a.log(b('˜'),d.n..': '..D.job(d)..'.')elseif d.r>1 and w(100)<=5 then d.r=d.r-1 end
d.cash=C(2000000,J((d.cash or 0)*1.03+di[d.r]*(d.dear and 1.5 or 1)))
if not d.sp and s>=20 and s<=50 and w(100)<=16 then local k,E=a.Foe.somebody(nil,not d.f);d.sp={n=k,f=E,by=a.year-s+w(7)-4};D.s.due={'kn_wed',j,k}end
if d.sp and#(d.gk or{})<4 and s>=21 and(d.f and s or a.year-d.sp.by)<=43 and w(100)<=22 then
local E=w(2)==1;local k=N.freeName(E,w(8));d.gk=d.gk or{};d.gk[#d.gk+1]={n=k,f=E,b=p(),by=a.year,m=a.current(),d=C(28,a.day)};D.s.due={'kn_grand',j,k}
end
end
end
end,
[50]=function(u,N,aX,ad,b,D,Q,a,l,F,w,b1,q,v,C,p)
return function(j)local T=a.person
local d,f=N.kids[j],N.p
if not T or T.alive or not(d or j=='sp'and f or j=='far')then return false end
return u.tx(function()local cj,g=0,nil
local aH=T.homeCid and T.homeCid>0 and T.homeCid or T.home
if d then
D.fit(d)local bM=v(0,16*365+4-(p()-d.b));cj=q(bM/365)
if bM>0 then
local eb=a.year
local m,W,c=a.future(bM)a.day=m;a.date(W);a.year=c;a.elapsed=p()+bM
for bm=eb+1,c do u.emit('year_end',bm)end
end
end
local _=j=='far'and b1(T)local aw=d and N.kidAge(d)or _ and _.age or a.year-f.by
local bN=N.surname
local I,cB={},d and d.f or _ and _.f or not d and not _ and f.f
local dC=d and d.st or _ and _.st or D.mate(f)for H=1,6 do I[H]=F(dC[H],2,9)end
local ct,bl={},d and(d.away and v(0,aw-18)or 0)or v(0,aw-20)local K=d and(d.craft or bl>0 and({4,2,5,11,9,14})[D.best(d)])or _ and _.craft or j=='sp'and(f.craft or 8)
if K then ct[K]=F((d and d.lv or 14)+bl*3,5,80)end
local dV=d and 0.8 or _ and 0.5 or 0.9
local cr=v(6,q(T.cash*dV))+(d and d.cash or 0)g={name=(d and d.n or _ and _.n or f.n:match('^%S+'))..' '..bN(T.name,cB),sex=cB and 2 or 1,age=aw,m=d and d.m or 7,day=d and d.d or 1,birthY=d and d.by or a.year-aw,
stats=I,home=aH,startCid=l.S(a.hero)or T.home,familyTier=T.cash>=400 and 3 or T.cash>=80 and 2 or 1,edu=d and((d.uni and 3)or d.edu or 1)or I[4]>=7 and 3 or 2,cash=cr,chronic=0,housing='none',homeCid=0,health=F(96-v(0,aw-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=v(1,T.bagType or 1),tent=T.tent,skills={work=10+C(40,bl*3),nav=10,drive=0,count=I[4]*4},crafts=ct,travel=0,alive=true,weeksExp=bl*40,hasRec=not d or d.bond>=60 or bl>3,rentDebt=0,traits={},noKin=true,look=d and a.Face.kid(d)or nil,
}local dG,dA,ds,cw=aX.ownedHome,aX.flats,aX.bag,a.Under and a.Under.deadNpcs
for V,k in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local W=u.mods[k]if W then
if W.reset then W.reset()elseif W.unpack then W.unpack(nil)end
if W.setExtra then W.setExtra({})end
a.Scene.shut();u.coldDrop()end
end
aX.ownedHome,aX.flats,aX.bag=dG,dA,ds
if cw then a.Under.deadNpcs=cw end
local dI=j=='sp'and 0.8 or 0.5
for V,G in ipairs(ad.contacts)do G.trust=v(12,q((G.trust or 14)*dI))end
local e={next=p()+60}local cG,bs,cL,b5={},{},nil,N.kids
if j=='sp'then
bs=b5;for V,G in ipairs(bs)do D.fit(G);a.Face.kid(G)end
e.nan=D.s.nan;e.hello={'kn_widow'}elseif d then
if f and a.year-f.by<80 then cG[1]={n=f.n,f=f.f,by=f.by};g.noKin=false;aH=f.cid;g.home=aH end
local aB
for H,G in ipairs(b5)do
if H~=j then
local aQ=G.n..' '..bN(T.name,G.f)local dt=ad.addContact(aQ,G.f and b('')or b(''),aH,0);dt.trust=F(40+q(G.bond/3),40,80)if N.kidAge(G)>=16 and not aB then aB={n=aQ,f=G.f}end
end
end
if aB and cr>=100 then aB.d=#b5;e.share=aB end
if d.sp and a.year-d.sp.by<85 then cL={n=d.sp.n,f=d.sp.f,by=d.sp.by,cid=aH,love=70,st=3,seen=p(),craft=w(20)}end
for V,G in ipairs(d.gk or{})do bs[#bs+1]={n=G.n,f=G.f,b=G.b,by=G.by,m=G.m,d=G.d,bond=60,edu=q((p()-G.b)/365)>=7 and 2 or 1,done=q((p()-G.b)/365)}end
else e.hello={'kn_far',T.name}end
local dD=N.gen+(j=='sp'and 0 or 1)N.p,N.kids,N.kin,N.due,N.want,N.gap,N.gen=cL,bs,cG,nil,false,p()+30,dD
D.s=e
Q.q={}a.person=g
if l.Cities()[aH]and not l.Cities()[aH].ghost then a.hero=l.cityHex(aH)end
g.start=a.hero;g.startCid=l.S(a.hero)or aH
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
l.updateRoutes()aX.syncHousing()local d8=j=='sp'and b('˜: ')or _ and b('˝ : ')or b('–†~MSf')
if a.Past then
a.Past.before={{g.birthY,d8..T.name..(d and b('G˝NDE‰E —ç^ C^Û')or'.')},{a.year,b('¯d+Dÿf')..a.dollars(g.cash)..b('FZ¡qSBt.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('˝JC’ÙSVÌEUA')..T.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(g.startCid,6+(d and d.dear and 6 or 0))end
a.log(b('¯V‹‡ '),g.name..b(', ')..aw..b(' G–ñI‰YN[.')..(cj>0 and b(' ¿HENf')..cj..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(T.name)end
if a.Clan then a.Clan.heir(T)end
for V,k in ipairs({'Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[k]and a[k].heir then a[k].heir(T)end end
if d then a.Temper.give(d.ch)end
if bl>0 and g.startCid then a.Jobs.begin(g,g.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',g.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[51]=function(u,N,A,aq,b,D,a,F,w,q,br,v,C,p,dY)
return function()local g,d=a.person,N.kids[N.sel]if not d then a.screen='family';return end
D.fit(d)local s=N.kidAge(d)a.header(d.n..', '..s,(d.f and b('HZdI')or b(' '))..string.format('%02d.%02d.%d',d.d or 1,d.m or 1,d.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(d),s,d.bond>=60 and 1 or d.bond<25 and 2 or nil)a.text(136,72,b('–ëŸ·I')..d.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,q(326*F(d.bond,0,100)/100),8)local e=d.away and s>=18 and not d.uni and D.job(d)..'. 'or''
e=e..(s<7 and b('¿ÈB¡ﬁUfÊTF√&˘FV.')or b('–£¡: ')..D.learning(d)..'.')..(d.craft and e==''and' '..b('–¢N›@Sf')..A.craftName(d.craft)..'.'or'')
..(d.sp and' '..b('˜: ')..d.sp.n..(d.gk and b(',  ')..#d.gk or'')..'.'or'')a.wrapAt(e,136,116,330,21,4)a.text(16,204,b('–•: ')..D.trait(d),448,17)local c=dY(d,230)if d.away then
a.btn(8,c,464,56,b('¯p»pE¬∑ 30Ëo'),function()
if(d.day or-9)>p()-7 then a.err=b('¿pEC*‘.');return end
if not a.Week.spend(30)then return end
u.tx(function()d.day=p();d.bond=F(d.bond+4,0,100)end)a.err=b('–ë +4.')end);c=c+64
if s>=18 then
a.btn(8,c,464,56,b('¿”»Uœ„ ')..a.dollars(aq.part(0.1,10,50000)),function()D.give(d)end);c=c+64
a.text(16,c,b('˜ÿWLUh')..a.money(d.cash or 0),448,18);c=c+30
end
elseif d.sch~=3 then
local function c2(b9,a9,a_)return function()if not br()then a.err=b('˝NA^FBƒP@eÛ');return end
if d.day==p()then a.err=b('¯Bœ~ QM:W»KO.');return end
if g.energy<a9+5 then a.err=b('¯CQNÕ~HD.');return end
if not a.Week.spend(b9)then return end
u.tx(function()d.day=p();g.energy=g.energy-a9;a_()end)end
end
a.btn(8,c,464,56,s<10 and b('–ò ¬∑ 1 ')or b('¿⁄«IAKVi÷¬∑ 1Ù'),c2(60,4,function()
d.bond=F(d.bond+4,0,100);g.stress=v(0,(g.stress or 0)-8);g.mood=F((g.mood or 60)+6,0,100)local H=w(6);local bk=w(14)==1 and D.lift(d,H)a.err=b('–ë +4,  -8.')..(bk and' '..A.statNames()[H]..' +1.'or'')end));c=c+64
if s>=8 then
a.btn(8,c,464,56,b('–£÷ÿt tÃ„ 2Ù'),c2(120,10,function()local bj,b7=8,0
for K,ab in pairs(g.crafts or{})do if ab>b7 then bj,b7=K,ab end end
if d.craft~=bj then d.craft,d.lv=bj,0 end
d.lv=C(v(5,q(b7*0.7)),(d.lv or 0)+1);d.bond=F(d.bond+2,0,100)
a.err=A.craftName(bj)..': '..d.lv..'/100'end));c=c+64
end
end
if not d.away or D.canUni(d)then a.btn(8,c,464,56,b('ı”M&CA¡B ‚Ä∫'),a.go('upbring'));c=c+64 end
a.wrap(b('–ïA BIsuM[FÊﬂ‰Y÷B—ç⁄ESVT.'),c+4,444,22,2)
a.bottom(a.go('family'))end
end,
[52]=function(N,b,D,a,am,az)
return function()local d=N.kids[N.sel];if not d then a.screen='family';return end
D.fit(d);local Z,s,bx=D.PRICE,N.kidAge(d),b('  .')a.header(b('ı”M&f')..d.n,b('∆Nh~M ')..a.dollars(N.weekCost())..bx)local c=76
a.bold(16,c,b('¯@PËJ'),448,18)
az(8,c+26,464,D.s.nan,D.s.nan and D.s.nan.n..b('„ XDM')or b('¯ ˆ'),a.dollars(am(Z.nan))..bx..b('„ÕŸ·I…ÍNF≈ OXN'),D.hire)c=c+106
a.bold(16,c,b('–®YB 7@E17 N'),448,18)
az(8,c+26,150,not d.sch and(d.edu or 1)>=2,b('˙'),b(''),function()D.school(d,1)end)az(165,c+26,150,d.sch==2,b('–ß'),a.dollars(am(Z.priv))..bx,function()D.school(d,2)end)az(322,c+26,150,d.sch==3,b('¿'),a.dollars(am(Z.board))..bx,function()D.school(d,3)end)
c=a.wrap(b('–ßD=fqy&G¿◊ufqD·Fﬂ’PdÕŸ·IN.'),c+98,444,21,2)+12
a.bold(16,c,b('–†NMiW 6@E18 N'),448,18)
az(8,c+26,464,d.tut,d.tut and b('˙Ó»NMi')or b('¯◊«INMO'),a.dollars(am(Z.tut))..bx..b('„ﬁ ZAtÃ'),function()D.tutor(d)end)c=c+106
a.bold(16,c,b('–£&ÒMNW 17 NF«IN'),448,18)
if D.canUni(d)then
az(8,c+26,150,false,b('˙'),a.dollars(am(Z.uni)),function()D.study(d,1)end)az(165,c+26,150,false,b('˝'),a.dollars(am(Z.dear)),function()D.study(d,2)end)az(322,c+26,150,false,b('–ë —ç'),a.dollars(am(Z.gift)),function()D.study(d,3)end)
a.wrap(b('˙Œf X 5G˝ef X 6FQETLBDG–ë’ —çjUfiPrÍH.'),c+98,444,21,2)else a.wrap(d.uni and b('–£CM[FE')..d.uni.y..'.'or(d.edu or 1)>=4 and b('˝^ÎDUFt]Ezÿ.')or s<17 and b('–ïˇ¡ O]G˜dPCYBA.')or b('¯∆XÕ YBAÿOD@E27 N.'),c+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[53]=function(N,A,b,D,a,b1)
return function()local g=a.person
if not g or g.alive then a.screen='place';return end
a.header(b('˛w‰YM'))local c=a.wrap(b('˝^FSFˇAAÁÙDIUœ ·◊‘[WtG˝YAAY]DI‘G–óB¡ÌE16 N*H‘‹~.'),88,444,23)+10
local B,ay=N.next(),A.statNames()local s,r=a.pager(640,#B,4)for k=s,r do
local j=B[k];local d,f=N.kids[j],N.p
local _=j=='far'and b1(g)local I=d and D.fit(d).st or _ and _.st or D.mate(f)local aw=d and N.kidAge(d)or _ and _.age or a.year-f.by
a.card(8,c,464,108,function()N.continueAs(j)end)a.bold(20,c+7,(d and d.n or _ and _.n or f.n)..', '..aw,290,21)
a.text(314,c+10,d and(d.f and b('')or b(''))or _ and b(' ')or f.f and b('')or b(''),130,17)a.text(20,c+35,d and((aw>=18 and d.away and not d.uni)and D.job(d)or D.learning(d)..(d.craft and' ¬∑ '..A.craftName(d.craft)or''))or _ and b('z+NÎÿJW ~&Ùt~◊^')or b('^FNAAj«'),410,17)
local G={1,2,3,4,5,6};table.sort(G,function(t,bn)if I[t]==I[bn]then return t<bn end return I[t]>I[bn]end)a.text(20,c+58,ay[G[1]]..' '..I[G[1]]..' ¬∑ '..ay[G[2]]..' '..I[G[2]]..' ¬∑ '..b('‡CœE')..a.lower(ay[G[6]])..' '..I[G[6]],420,16)
a.text(20,c+81,d and D.trait(d)..((d.cash or 0)>0 and b('„Wÿ@Uœ ')..a.money(d.cash)or'')or _ and b('KMrVo@Uœ')or b('NA·◊‘[WPj'),420,16)a.bold(446,c+36,'‚Ä∫',22,28)
c=c+116
end
a.btn(8,706,464,58,b('¯'),a.go('bio_end'))end
end,
[54]=function(u,ak,bp,aq,bS,Q,a,l,w,v,p)
return function(j)local f,g=bS[j],a.person;local k=ak.at(f[6])if aq.need(g,k)then return false end
if a.Week.minutesLeft()<f[7]then return a.Week.spend(f[7])end
if f[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<p()and j==10 then a.Jobs.current.leaveUntil=p()+15 end
local aR=u.tx(function()local e,aU=f[8](g,k);if not e then a.err=aU;return false end
g.cash=v(0,g.cash-k);bp.msg=e;return true
end)if aR==false then return false end
if f[7]>0 then a.Week.spend(f[7])end
if j~=1 and not Q.q[1]and w(100)<=22 then local B={'lx_soup','lx_glove','lx_twin','lx_tip'};Q.push(B[w(#B)],{c=l.S(a.hero),v=k,m=a.dollars(k)})end
return true
end
end,
[55]=function(ak,c7,b,cl,o,a,l,J)
return function()local g,x=a.person,l.city(a.hero);local R=a.Week
a.header(b('˜'),x and l.title(x)..b(' ¬∑  ')..(ak.here()<0.95 and b(' ')or ak.here()>1.15 and b('eCy]')or b('Ey]h˘U'))or'')
local cs=x and x.class or 1;local d=cs==1 and 1 or cs<=3 and 2 or 3
for j,k in ipairs(R.PLANS)do
local c=72+(j-1)*92
a.card(8,c,464,86,function()R.foodPlan=k;a.dirty=true end)if R.foodPlan==k then a.ink(8,c,8,86)end
a.bold(24,c+6,o(cl[k][1]),240,20);a.text(270,c+9,a.dollars(J(R.foodCost(k)*7))..b('PR+Sˆ'),190,17,true)
a.wrapAt(R.foodPlan==k and o(c7[k][d])or o(cl[k][2]),24,c+33,436,21,2)end
a.wrap(b('–ïAEKA…QNFDYWj D◊NWHÛ'),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[56]=function(ak,bp,b,bS,o,a,l,q,v)
return function()local g,x=a.person,l.city(a.hero)if not x or x.ghost then a.screen='place';return end
a.header(b('–£VÁD'),l.title(x)..' ¬∑ '..a.dollars(g.cash))local c=a.wrap(bp.msg or b('˝UAˆRCÁEQG–ßtÕÁCeFtÕÁCy‡V.'),74,444,22,4)+8
c=v(c,130)local B=bp.open();local s,r=a.pager(644,#B,q((632-c)/68))for d=s,r do
local j=B[d];local f=bS[j]a.card(8,c,464,62,function()bp.go(j)end)a.bold(18,c+6,o(f[1]),320,20);a.bold(350,c+6,a.dollars(ak.at(f[6])),110,20)a.text(18,c+34,o(f[2]),440,16);c=c+68
end
a.bottom(a.go('go_walk'))end
end,
[57]=function(c5,A,bz,bA,a,F,q,bd,v,C,p)
return function(H)H=H or bd();if not H then return 99 end
local g,cg=a.person,F(H.tier or 1,1,4)local dH=v(0,q((p()-(c5.s.stu or p()))/365)-2)local T=cg==1 and 0 or C(30,dH*(cg+2))local k=A.craftLevel(g,H.craftId or 3)+(A.brainy(H.craftId)and bA.s(4)or bA.s(2))-T
k=k-((g.stress or 0)>=75 and 10 or 0)-(g.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(bA.has and bA.has('work')and 5 or 0)return k-bz[cg],T
end
end,
[58]=function(F,w,q,v,J)
return function(f)f.t=f.t+182
if w(1000)<=F(J(28-(f.q-50)*0.7),8,60)then return'bust'end
local i=w(100)+(f.q-50)*0.12
local ai=f.v>1000000 and 0.25 or f.v>100000 and 0.5 or 1
if i<=38 then f.v=v(1,q(f.v*0.93));return'low',0 end
local m=J(f.v*(i<=85 and 0.04 or 0.06)*ai)f.dv=f.dv+m
if i<=85 then f.v=J(f.v*(1+0.03*ai));return'ok',m end
if i<=97 then f.v=J(f.v*(1+0.2*ai));return'good',m end
f.v=J(f.v*(1+0.8*ai));return'big',m
end
end,
[59]=function(u,aq,b,al,a,C,p)
return function(j)local f,g=al.s.l[j],a.person;if not f then return{'–≠@YAPdﬁCN.'}end
if(f.hd or-99)>p()-28 then a.err=b('€R+ﬂK⁄JG˝C M[Wj.');return false end
if g.energy<25 then a.err=b('¯CQNÕ~HD.');return false end
if not a.Week.spend(180)then return false end
u.tx(function()g.energy=g.energy-16;f.hd=p();local bk=aq.try(4,25)and 3 or 1;f.q=C(80,f.q+bk);a.err=bk==4 and b('€RAÀPW¡CAÿIWG˝SEKEÛ')or b('€r⁄ÚAdG˙oÙdr⁄Új.')end)
return true
end
end,
[60]=function(b,al,a,q,v,p)
return function()a.header(b('˝YAÙ@S'),b('œED« ')..a.money(al.worth()))local c=78
if#al.s.l==0 then a.wrap(b('¿ÈBA~]G˝≈q=^C@VLt X 36WjAz‘W FÃAPd √IXIt]EUœG–ßt Cƒ  =NFtÙ√CG–ë⁄Q =^*HˇCDN÷@e^ √OÛ'),c+8,444,26)end
for j,f in ipairs(al.s.l)do
a.card(8,c,464,134)a.bold(18,c+6,al.title(f)..' ¬∑ '..f.pct..'%',440,20)a.text(18,c+33,(f.n==al.title(f)and''or f.n..' ¬∑ ')..b(' ')..a.money(f.p)..b(' ¬∑  ')..a.money(f.v),440,17)a.text(18,c+56,b('zAKUE')..a.money(f.dv)..b('„ X¡ÙL’ ')..v(0,f.t-p())..b(' .'),440,17)
a.btn(16,c+82,220,44,b('¿ ¬∑ 3 '),function()al.help(j)end)a.btn(244,c+82,220,44,b('¿H»¬∑ ')..a.money(q(f.v*0.85)),function()a.confirm(b('¿H»Yˆ?'),b('˜HﬂKÀˆWEG€~]C+ÊUC]Bz~MWj.'),function()al.sell(j)end,b('¿'))end)
c=c+142
end
a.bottom(a.go('deals'))end
end,
[61]=function(b,P,a)
return function()local ax=P.loadIndex()a.header(b('˜'))local bW=a.playing()for ap=0,5 do
local c=70+ap*100
local e=ax.slots[ap]a.card(8,c,464,94)a.bold(18,c+8,ap==0 and b('–ê')or(b('–Ø ')..ap),130,18)if e then
a.bold(150,c+8,e.heroName..' ¬∑ '..a.dollars(e.money),310,18)a.text(18,c+32,e.dateStr..' ¬∑ '..e.placeName,440,17)
else
a.text(150,c+8,b(''),310,18)end
if e then
a.btn(14,c+54,148,36,b('˙'),function()if ap~=0 and ax.slots[0]then
a.confirm(b('˙  ')..ap..'?',b('–¢Àˇ I ”OUAN jUUB—çG–ïAuBÔ=F=JBsMC¡PWy~Ôˆ À.'),function()P.loadSlot(ap)end,b('˙'))
else P.loadSlot(ap)end
end)end
if bW and ap>0 then
a.btn(e and 166 or 14,c+54,148,36,b('–ó'),function()local function bJ()if P.saveSlot(ap,true)then a.err=b('Ïp◊E À ')..ap..'.'end end
if e then a.confirm(b('¿Lsp»À ')..ap..'?',e.heroName..', '..e.dateStr..b('G–≠BspIp’N.'),bJ,b('¿LspQ'))else bJ()end
end)end
if e and(ap>0 or not bW)then
a.btn(318,c+54,148,36,b('–£'),function()a.confirm(b('–£J÷OU?'),e.heroName..', '..e.dateStr..b('GıL‘IœENRS.'),function()P.deleteSlot(ap)end,b('–£'))
end)end
end
a.bottom(a.go(bW and'menu'or'start'))end
end,
[62]=function(b,P,y,a)
return function()local ax=P.loadIndex()a.header(b('˛'))a.tabs({b('–ì'),b('–ú'),b('–ë—Ñ')})local L={}if a.filter==1 then for bb=1,ax.nextHid do L[#L+1]=ax.heroes[bb]end
elseif a.filter==2 then for d9=1,ax.nextWid do L[#L+1]=ax.worlds[d9]end
else for j=#ax.bios,1,-1 do L[#L+1]=ax.bios[j]end end
local s,r=a.pager(640,#L,5)if#L==0 then
a.wrap(a.filter==1 and b('–óÃIK«[‹HFXiPWOMC +iÛ')
or a.filter==2 and b('–óÃIK«[ËÂF›XiPﬁCZ.')or b('–óÃI·◊‘[*HMC&.'),240,444,28)end
for d=s,r do
local n=L[d]local c=212+(d-s)*84
a.card(8,c,464,76)
if a.filter==1 then
a.bold(18,c+10,n.name..', '..n.age,250,20)a.text(18,c+42,table.concat(n.stats,' ¬∑ '),250,18)a.btn(276,c+12,92,52,b('–ò'),function()a.candidate=P.loadHeroTemplate(n.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,c+12,92,52,b('–£'),function()a.confirm(b('–£ ?'),n.name..b(' p’N  TXG¯QCA·◊‘[.'),function()P.deleteHeroTemplate(n.hid)end,b('–£'))
end)elseif a.filter==2 then
a.bold(18,c+10,n.label..'  ¬∑  '..n.baseYear,300,20)a.text(18,c+42,b('˜: ')..n.nations..' ¬∑ '..b(' ')..n.sizeId,300,18)a.btn(326,c+12,138,52,b('ı'),function()a.draft=tostring(n.seed);a.pending=n.sizeId;a.mode=n.profile
a.nn=n.nations;a.nd=n.density;a.pendingChance=n.chance;a.start=n.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,c+10,n.name..' ('..n.years..')',440,20)a.text(18,c+42,n.epitaph,440,18)a.hit(8,c,464,76,function()y.bio=n.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[63]=function(a,q,J)
return function(t,c,R,O,aS,aC,d1)a.box(t,c,R,O);a.box(t+3,c+3,R-6,O-6)local dv,dw=t+R/2,c+O/2
local cV,dS=(R/2-14)*(0.46+aS*0.135),(O/2-12)*(0.46+aS*0.135)local bP={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bI(s,d)local k=q(s)%20
local i=(bP[k+1]+(bP[(k+1)%20+1]-bP[k+1])*(s-q(s)))/100*d
local x=s*math.pi/10
return dv+cV*i*math.cos(x),dw+dS*i*math.sin(x)end
for n=1,3 do
local aJ={}for s=0,20 do local aE,ab=bI(s,1+(n-1)*4/cV);aJ[#aJ+1],aJ[#aJ+2]=J(aE),J(ab+a.oy)end
if n==1 then a.g:polyline(aJ)else for s=n,19,2 do a.line(aJ[s*2-1],aJ[s*2]-a.oy,aJ[s*2+1],aJ[s*2+2]-a.oy)end end
end
if aC>1 then
for k=0,aC-1 do
local s=20*k/aC+1
for d=1,9,2 do
local aE,ab=bI(s+(d%4-1)*0.22,d/10);local f,i=bI(s+(d%4-1)*0.1,(d+1.1)/10)
a.line(aE,ab,f,i)end
end
end
for k=0,aC-1 do
local s,dO=20*k/aC+1,20/aC
for x=1,d1 do
local aE,ab=bI(s+dO*(0.14+0.72*((x*0.618+k*0.21)%1)),0.3+0.56*((x*0.414+0.1+k*0.17)%1))if x==1 then a.ink(aE-3,ab-3,7,7);a.cut(aE-1,ab-1,3,3)else a.ink(aE-1,ab-1,3,3)end
end
end
end
end,
[64]=function(u,db,A,b,cm,y,a,l,F,q,v,C,dW,d0)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local aO,bE=u.cfg.minStartYear,u.cfg.maxStartYear
a.start=F(a.start or 1932,aO,bE)a.header(b('–ú')..(a.candidate and' ¬∑ '..a.candidate.name or''))
local aS,aC,b_=a.pending or 1,a.nn or 2,a.nd or 5
local cz=b_+q(b_*0.7)+1
local ed=({{30,20},{40,30},{50,40},{60,50}})[aS]dW(8,68,184,124,aS,aC,cz)local cA;for V,n in ipairs(db)do if a.start<n[1]then cA=b(n[2][1],n[2][2]);break end end
a.wrapAt(cA,204,74,264,24,3)a.text(204,150,b('˝ ')..aC*cz..b('‹eVq¡'),264,17)a.text(204,172,aS>=3 and b('˜Í¡[@ÁCy]')or b('˜Í¡[ÕDH'),264,17)
local function X(c,aQ,d4)a.text(14,c,aQ,150,19);a.bold(168,c-1,d4,200,20)end
X(206,b('–ì '),tostring(a.start))a.scale(92,236,296,a.start-aO+1,bE-aO+1,aO,bE,function(d)a.start=aO+d-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=v(aO,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=C(bE,a.start+1)end)X(300,b('–† '),({b(''),b(''),b(''),b('')})[aS])a.scale(26,330,428,aS,4,b(', 30 √ó 20'),b(', 60 √ó 50'),function(d)a.pending=d end)
X(390,b('˜'),tostring(aC))a.scale(26,420,182,aC,6,'1','6',function(d)a.nn=d end)local b0=3;for d,ab in ipairs(cm)do if ab==b_ then b0=d end end
a.text(258,390,b('–ì'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[b0],124,20)
a.scale(272,420,182,b0,5,b(''),b(''),function(d)a.nd=cm[d]end)a.text(14,482,b('˛'),150,19)for d,W in ipairs({2,3,4,1})do
local t=8+(d-1)*117
a.card(t,508,113,90,function()a.mode=W end)if W==2 then a.pic('pine',t+56,538)elseif W==3 then a.pic('hut',t+56,538)elseif W==4 then d0(t+56,538)else a.pic('peak',t+56,538)end
a.text(t+4,570,l.profiles()[W],105,17,true)if a.mode==W then a.box(t+3,511,107,84);a.box(t+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('˛ '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('~o›~PœBÍ¡ ~oqX C'),420,16)a.bold(448,628,'‚Ä∫',20,26)a.btn(8,722,148,66,b('¯'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('˝: ')or b('¯ '),function()
if not a.candidate then A.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else y.startLife()end
end)end
end,
[65]=function(b,a,q)
return function()a.header(b('˛ '))a.wrap(b('˛~ËÊﬂsp»A»≈:*A CJﬁRœEN“T CTG¿D DHÌ=MWŒh.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for d=1,12 do
local e=({[10]=b('˜'),[11]='0',[12]='‚Äπ'})[d]or tostring(d)a.btn(8+(d-1)%3*157,292+q((d-1)/3)*88,150,80,e,function()
if d==10 then a.draft=''elseif d==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..e end
end)end
a.btn(8,722,464,66,b('–ì'),a.go('new'))end
end,
[66]=function(A,b,P,y,a,F,v)
return function()local g=a.candidate or A.reroll()local S=A.freePoints(g)
a.header(b('–ì'))a.card(8,66,464,114)A.portrait(18,70,g,0.95)a.bold(130,74,g.name,336,22)a.text(130,104,(g.sex==1 and b('–ú.')or b('–ñ.'))..' ¬∑ '..a.years(g.age),210,18)a.btn(130,132,165,44,b('–ò'),function()y.edit=g.name;y.lat=not a.ru;y.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('ı'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('˜'),A.reroll)a.btn(160,186,148,48,b('¿'),function()g.sex=3-g.sex;g.look=a.Face.random(g.sex);if not g.custom then A.rollName(g)end end)
a.btn(312,186,78,48,b('-1 '),function()g.age=F(g.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()g.age=F(g.age+1,18,65)end)local dX=A.statNames()local aL=a.ru and{'—Å–∫–æ–ª—å–∫–æ –º–æ–∂–Ω–æ —É–Ω–µ—Å—Ç–∏','–±–æ–¥—Ä–æ—Å—Ç—å –≤ –ø—É—Ç–∏ –∏ –Ω–∞ —Å–º–µ–Ω–µ','—Ä–µ–º–µ—Å–ª–æ –∏ –≤–æ–∂–¥–µ–Ω–∏–µ','—É—á—ë–±–∞ –∏ –∫–æ–Ω—Ç–æ—Ä—ã','–ª—é–¥–∏, —Ç–æ—Ä–≥–æ–≤–ª—è, –≤—ã–±–æ—Ä—ã','–ø–æ–∏—Å–∫ –∏ —É–¥–∞—á–∞'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for j=1,6 do
local c=246+(j-1)*66
a.bold(14,c+6,dX[j],172,20)a.bold(186,c+5,tostring(g.stats[j]),34,22)
a.text(14,c+32,aL[j],208,16)a.btn(224,c,60,56,'-',function()g.stats[j]=v(1,g.stats[j]-1)end)for d=1,9 do local t=278+d*13;if d<=g.stats[j]then a.ink(t,c+18,9,20)else a.box(t,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if S<=0 then a.err=b('˜y~Œ VRNfC-&.')
elseif g.stats[j]<9 then g.stats[j]=g.stats[j]+1 end
end)end
a.bold(12,650,b('˜y~Œ Vf')..S,456,21,true)a.text(12,680,b('X 1@E9FœE33 Ì∆√IÿD'),456,16,true)
a.btn(8,722,148,66,b('¯'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('˜O÷H'),function()if S>0 and not g.warned then g.warned=true;a.err=b('˙DJpIy~ŒCG¯MCˇ¡ OFÃAq=.');return end
local bb=P.saveHeroTemplate(g,a.Face.of(g))if bb then a.Guide.hid=bb;a.candidate=nil;a.screen='pick'end
end)end
end,
[67]=function(b,y,a,q)
return function()a.header(b('–ò '))a.card(10,74,460,66)a.bold(18,94,y.edit..'_',444,24,true)local aO=y.lat and'abcdefghijklmnopqrstuvwxyz'or'–∞–±–≤–≥–¥–µ—ë–∂–∑–∏–π–∫–ª–º–Ω–æ–ø—Ä—Å—Ç—É—Ñ—Ö—Ü—á—à—â—ä—ã—å—ç—é—è'local bk=y.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'–ê–ë–í–ì–î–ï–Å–ñ–ó–ò–ô–ö–õ–ú–ù–û–ü–†–°–¢–£–§–•–¶–ß–®–©–™–´–¨–≠–Æ–Ø'
local co=y.cap and bk or aO
local bh=y.lat and 1 or 2
local function bV(a8)local V,b6=y.edit:gsub('[^\128-\191]','')if b6<24 then y.edit=y.edit..a8;y.cap=(a8==' 'or a8=='-')end
end
for H=1,#co/bh do
local a8=co:sub(1+(H-1)*bh,H*bh)a.btn(6+((H-1)%7)*67,156+q((H-1)/7)*68,66,66,a8,function()bV(a8)end)
end
a.btn(8,510,102,60,y.lat and'–ê–ë–í'or'ABC',function()y.lat=not y.lat end)a.btn(114,510,96,60,y.cap and'abc'or'ABC',function()y.cap=not y.cap end)a.btn(214,510,168,60,b('¿'),function()bV(' ')end)a.btn(386,510,86,60,'-',function()bV('-')end)
a.btn(8,576,224,60,b('˙'),function()y.edit='';y.cap=true end)a.btn(238,576,234,60,b('–£'),function()y.edit=y.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('˙'),a.go('creator'))a.btn(182,646,290,68,b('–ì'),function()
local e=y.edit:match('^%s*(.-)%s*$')if e~=''and a.candidate then a.candidate.name=e;a.candidate.custom=true end
a.screen='creator'end)end
end,
[68]=function(ad,y,a,l)
return function(z,c,O)local aj=ad.cityScale(l.Cities()[z])for j,i in ipairs(aj)do
a.bold(14,c+5,i[2],170,19)for d=1,10 do
local t=188+(d-1)*20
if d<=i[3]then a.ink(t,c+8,16,14)else a.box(t,c+8,16,14)end
end
a.bold(394,c+4,tostring(i[3]),40,21,true)a.bold(446,c+12,'‚Ä∫',22,26)a.text(14,c+31,i[4],424,17)a.line(14,c+O-1,466,c+O-1)a.hit(0,c,480,O,function()y.scaleCid,y.scaleIdx=z,j;a.screen='city_item'end,i[2])
c=c+O
end
return c
end
end,
[69]=function(u,ad,b,y,a,l,F,U,br,v)
return function()local z=y.scaleCid or U()or 1
local x=l.Cities()[z]local aj=ad.cityScale(x)local i=aj[F(y.scaleIdx or 1,1,v(1,#aj))]if not i then br();return end
a.header(i[2],l.title(x))for d=1,10 do
local t=16+(d-1)*37
if d<=i[3]then a.ink(t,84,31,30)else a.box(t,84,31,30)end
end
a.bold(390,84,i[3]..'/10',80,26,true)local c=a.wrap(i[4],134,444,30)+10
a.bold(16,c,b('¿ '),448,19)c=a.wrap(i[5],c+28,444,27)+14
a.bold(16,c,b('–ßw—çw=M@Pd'),448,19)
c=a.wrap(i[6],c+28,444,27)+14
local aP=U()and x.cells[1]and l.city(a.hero)if aP and U()~=z and aP.d then
local W=ad.cityScale(aP)[y.scaleIdx]if W then
a.text(16,c,b('˝WOUF')..l.title(aP)..': '..W[3]..'/10',448,19)
c=c+36
end
end
if U()==z then
for V,s in ipairs(i[7]or{})do
if u.screens[s[2]]then
a.btn(8,c,464,62,s[1],function()a.open(s[2],s[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‚Äπ '..(aj[(y.scaleIdx-2)%#aj+1][2]),function()y.scaleIdx=(y.scaleIdx-2)%#aj+1 end)
a.btn(244,620,228,58,aj[y.scaleIdx%#aj+1][2]..' ‚Ä∫',function()y.scaleIdx=y.scaleIdx%#aj+1 end)a.bottom(function()if U()==z then a.open('place',2)else a.screen='inspect'end end)end
end,
[70]=function(ad,b,a,l,dT)
return function()local j=a.sel;local x=l.city(j);local z=l.S(j)
a.header(x and l.title(x)or l.name(j),l.title(l.country(j))..' ¬∑ '..l.temp(j))if x and z then
local bf=ad.publicSummary(z)if x.ghost then
a.wrap(table.concat(bf.lines,' '),84,444,27)elseif bf.lvl>=1 then
dT(z,68,59)a.text(16,546,(bf.lvl>=2 and''or b('¿ENjqjG'))..bf.popStr..' ¬∑ '..((x.now or 0)>0 and l.product(x,1)or b('‡AA—ÑL')),448,17)
else
a.wrap(b('˙‹eCKA&œE…√]:@JFAN E¡RC‘.'),84,444,28)a.wrap(bf.lines[2]..' '..bf.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('¿'),a.go('trip'))a.btn(244,590,228,62,b('–ë'),function()a.open('transit',1)end)end
else
local bw=l.W(j)local c=a.wrap((bw==0 and b('˙ ')or bw and b('˙')or(l.terrain(j)..', '..l.cover(j)))..'. '..l.climate(j)..'.',84,444,28)+14
local ai=a.Great and a.Great.note(j);if ai then c=a.wrap(ai,c,444,27)+10 end
if bw and l.routeSteps(j)then a.wrap(b('¿‘IˆB√:*EFE· ZA∆ÿh~G–õ¡@LM“ÁEËeFB]»∆¡RSfMCELœBdN.'),c,444,27)
elseif bw==0 then a.wrap(b('˜Y¡=P~BEiuG¿^RC‰AA‡LI…OMG¿LO[ËÊﬂ∆~FH~^ rBZAjY¡^FÃAe@·QﬂS.'),c,444,27)
elseif bw then a.wrap(b('¿Ã=P~G¿^RC‰fy~MCLœ^FˇMC· ZA~ÀGıWZŒhe LEjLsNFA⁄BeBeÛ'),c,444,27)
else a.wrap(b('–óÃI&w…¡G–úÊﬂ‰A=ÿIZAO÷‡L.'),c,444,27)end
if a.sel~=a.hero and l.routeSteps(a.sel)then a.btn(8,590,464,62,l.W(j)and b('˙OM[WˆÍ')or b('¿ ˆ'),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[71]=function(u,ak,A,ad,b,y,a,l,F,q,U,br,v,J)
return function()local g=a.person;local z=U();local x=l.city(a.hero)if not z or not x or x.ghost then br();return end
local S=a.Week.minutesLeft()a.header(b('¿'),l.title(x)..b('„Wy~ﬂ')..q(S/60)..b('  ')..S%60 ..b(' '))
a.wrap(y.walkMsg or b('˛Bs‘? ı¡ ÃIDMPtUf⁄BuEuM[F·◊N[“ÁEQ.'),76,444,26,4)local function aY(b9,am,b3,a_)return function()
if b3>0 and g.energy<b3+5 then a.err=b('¯CQNÕ~HDG€MÃ.');return end
if g.cash<am then a.err=b('¯ ')..a.dollars(am)..'.';return end
if not a.Week.spend(b9)then return end
u.tx(function()g.cash=g.cash-am;g.energy=v(0,g.energy-b3);a_()end)
end
end
local function ba(dB,ca,dZ)g.satiety=F(g.satiety+dB,0,100);g.mood=F((g.mood or 60)+ca,0,100);g.stress=F((g.stress or 0)+dZ,0,100)end
local aj={}local function X(af,d_,a_)aj[#aj+1]={af,d_,a_}end
X(b('˙XN[q‰√IƒÃ'),b('1Ù„ﬁ=NC˘UÎZ¡qOX'),aY(60,0,4,function()
ba(0,3,0)local cU=a.Items and a.Items.weeklyRoomRent(x)or 8
ad.record(z,'rent','$'..cU..b('/'),b(''),true)local d5=J((ak.meanWeeklyWage(x)or 20)*(ak.econState(x).mult or 1))local bd=(x.now>0 and(l.product(x,1)..', ')or'')..b(' $')..d5..b('PR+Sˆ')
ad.record(z,'jobs',bd,b('—ä'),true)y.walkMsg=b('˛^QWÍˆ*E$')..cU..b('PR+SˆG¯B”Cy—äUf')..bd..b('GÏp◊E@&.')
end))X(b('–†d‰÷‰Ê'),b('30Ëo„ =^DEAV·'),aY(30,0,2,function()local cQ=a.Social and a.Social.townPeople(z)or{}local aI=cQ[(q((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%v(1,#cQ)+1]
local aQ=aI and aI.name or ak.mayor({originId=z*7+a.day%5})if aI then a.Social.bond(aI,5)else ad.addContact(aQ,b(''),z,0)end
local b4=a.Events and a.Events.here(z)[1]local cx=x.services and x.services[3]and x.services[3].open>0 and b('Á&˘BOXNFz¡ X $6')or b('Á&˘RNFM[ ’«›W”+')
ad.record(z,'clinic',cx,aQ,false)local cO=a.Events and a.Events.news
y.walkMsg=aQ..': ¬´'..(b4 and(a.Events.title(b4)..b('G–ïˇ¡R+SI')..b4.left..b('. '))or cO and(b('˜? ')..cO..'. ')or'')..b('–ú—ç   ')..ak.mayor(x)..b(',  ')..cx..'¬ª.'
end))X(b('˜'),b('45 , ')..a.dollars(ak.at(2))..b(' ¬∑  +42'),aY(45,ak.at(2),0,function()ba(42,5,0);y.walkMsg=b('–ìiWqG˜JEÛ')end))
X(b('¿ ZA=L='),b('1Ù„RLƒ -10'),aY(60,0,0,function()ba(-2,6,-10);y.walkMsg=b('–ßdÕ’WG–ìYVB=.')end))X(b('–ë'),b('1Ù 30ËoF')..a.dollars(ak.at(4))..b('„RLƒ -18Fˆ'),aY(90,ak.at(4),0,function()
ba(12,10,-18)local aI=a.Social and a.Social.townPeople(z)[4]if aI then a.Social.bond(aI,4)end
y.walkMsg=aI and(b('–óBDhOViZpf')..aI.name..'.')or b('–®]FF&w&ÀB…M.')
end))X(b('–†√OŒqVÁD'),x.class>=3 and b('XﬁoBEJ:WÁE…J')or b('w‘ √I@AAST'),a.go('luxe'))
if not(a.Jobs and a.Jobs.current)then
X(b('¿~¡ˇ=f≈MF]MFQ'),b('4ÙF~HDI-24„ $3FOP@U'),function()if g.oddDay==a.elapsed then a.err=b('˜œ~PﬁCKOXJ.');return end
aY(240,0,24,function()g.oddDay=a.elapsed;g.cash=g.cash+3;ba(-12,-2,3);A.gainCraft(g,4,1)y.walkMsg=b('–ßNCdB∆]GÏQZAOf$3.')end)()end)elseif x.services and x.services[1]and x.services[1].open>0 then
X(b('–ß'),b('2  ¬∑  -6, ¡ +1'),aY(120,0,4,function()ba(-4,3,-6)if g.readDay~=a.elapsed then g.readDay=a.elapsed;A.gainCraft(g,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
y.walkMsg=b('–¢=FjFYD›&.')
end))end
if a.Scene then X(b('¿~OX'),b('”Ì∆œ~FF’u= OX'),a.go('gigs'))end
for d,i in ipairs(aj)do
local c=184+(d-1)*63
a.card(8,c,464,58,i[3])a.bold(18,c+6,i[1],440,20)
a.text(18,c+32,i[2],440,17)end
a.bottom(a.go('place'))end
end,
[72]=function(u,A,b,y,a,l,F,q)
return function(g)a.bold(16,88,l.name(a.hero),448,24)local cn=a.Week
a.text(16,122,b('ı…eB¬∑ ')..l.temp(a.hero),448,18)local x=l.city(a.hero)if x and x.ghost then a.text(16,148,b('–ìe sHUG¯A‡ÿFAˆ.'),448,17)end
a.btn(8,184,464,68,b('¿: 2 ,  +')..(u.cfg.napEnergy or 12),function()if g.napDay==a.elapsed then a.err=b('ıe*zJ BUIZRCzMG¿iB]Q.');return end
if not cn.spend(120)then return end
g.napDay=a.elapsed;g.energy=F(g.energy+(u.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,g.tent and b('¯»*JQ')or b('¯»K XÂR^'),function()cn.advanceTurn(1)end)
a.btn(8,336,464,68,b('–õV÷K‘À'),function()a.open('transit',3)end)if(g.rations or 0)>0 then
a.btn(8,412,464,68,b('˜—ä√I¡F·J”I')..g.rations,function()y.eatRation()end)end
local i,aU=A.illnessRisk(g,g.tent and'tent'or'open')
a.wrap(b('–†p sYNIB]f')..q(i/10)..','..i%10 ..'%'..(#aU>0 and(' ('..table.concat(aU,', ')..')')or'')..'.',500,444,25)end
end,
[73]=function(A,b,y,a,l,F,q,U,v)
return function()y.topBar(false)
local g=a.person
A.portrait(404,80,g,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,g.name..', '..A.age(g),380,24)a.text(16,118,(g.illness or 0)>0 and A.illName(g.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('˜'),b('–£'),b('˜'),b('˜')})
if a.filter==1 then
local H=a.Jobs and a.Jobs.current
local b8=a.Politics and a.Politics.mayorCid>0
local dN=b8 and l.Cities()[a.Politics.mayorCid]local dF=g.housing=='hotel'and b('·&˘F‡U')or g.housing=='relatives'and b(' HŒFÃQ]')
or g.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ˇ, $')or b(', $'))..a.Items.lease.weekly..b('PR+Sˆ'))or g.housing=='own'and b(' ')or g.tent and b('')or b(' ')
a.card(8,208,464,60,b8 and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('–†'),100,17)a.bold(18,238,b8 and(b('–ú—ç, ')..l.title(dN)..', $'..a.Politics.mayorSalary())or H and((H.posTitle or g.jobTitle or'')..', $'..H.weeklyPay..b('PR+Sˆ'))or b(' '),420,19)
a.bold(446,222,'‚Ä∫',22,28)a.card(8,276,464,60,function()if U()then a.screen='housing'else a.err=b('–ñZ¡ ˇ‘P‹eÛ')end end)a.text(18,284,b('–ñ¡'),100,17)a.bold(18,306,dF,420,19)a.bold(446,290,'‚Ä∫',22,28)
a.bar(352,b('–ó  ‚Ä∫'),g.health,100)for d=1,4 do a.hit(8,346+(d-1)*34,464,34,function()a.open('care',d)end,'care '..d)end
a.bar(386,b('–ë~HDI ‚Ä∫'),g.energy,100)a.bar(420,b('˜  ‚Ä∫'),g.satiety,100)a.bar(454,b('¯  ‚Ä∫'),g.stress or 0,100)
a.bar(488,b('¯'),g.mood or 60,100)local m=a.Week and a.Week.diagnose(g)if m and m.btn then
a.wrap(m.body,524,444,22,4)a.btn(8,622,464,62,m.btn,m.act)else
a.wrap(b('ı¡Pr:Rœq+BKÂ ˆR≈À.'),530,444,25)
a.btn(8,622,464,62,b('¿◊R+Sftq+'),a.go('week_plan'))end
elseif a.filter==2 then
local a1={}for K=1,A.craftCount()do local ab=A.craftLevel(g,K);if ab>0 then a1[#a1+1]={K,ab}end end
table.sort(a1,function(t,c)if t[2]==c[2]then return t[1]<c[1]end;return t[2]>c[2]end)
local dy=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,b('˙OV&f')..dy[g.edu or 1]..b(' ¬∑  ')..(g.weeksExp or 0)..b(' .'),448,18)
local c=240
if#a1==0 then c=a.wrap(b('–†t¡SrÌNG˙AOD‘ÎOXFËDH (–ú√E‚Üí –õˆ)q∆À.'),244,444,26)+6 end
local s,r=a.pager(398,#a1,3)for d=s,r do
local K,ab=a1[d][1],a1[d][2]a.bold(16,c,A.craftName(K),250,19)a.text(270,c,A.craftRankTitle(ab),110,17)a.bold(384,c,'+'..A.craftWageBonusPct(g,K)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,q(444*F(ab,0,100)/100),8)c=c+50
end
local ay=A.statNames()
a.line(14,456,466,456)for j=1,6 do
local bm=462+(j-1)*32
a.text(16,bm,ay[j],176,19)for d=1,10 do local t=198+(d-1)*20;if d<=g.stats[j]then a.ink(t,bm+4,16,14)else a.box(t,bm+4,16,14)end end
a.bold(404,bm,tostring(g.stats[j]),60,20,true)end
a.btn(8,656,464,44,b('–†MfHUI')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local ay=a.ru and{[0]='–ö–∞—Ä–º–∞–Ω—ã','–°—É–º–∫–∞ —á–µ—Ä–µ–∑ –ø–ª–µ—á–æ','–ì–æ—Ä–æ–¥—Å–∫–æ–π —Ä–∞–Ω–µ—Ü','–ü–æ—Ö–æ–¥–Ω—ã–π —Ä—é–∫–∑–∞–∫','–≠–∫—Å–ø–µ–¥–∏—Ü–∏–æ–Ω–Ω—ã–π —Ä—é–∫–∑–∞–∫'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,ay[g.bagType or 0],448,21)
a.bar(240,b('ı  ')..A.maxWeight(g)..b(' '),A.curWeight(g),v(1,A.maxWeight(g)))a.bar(270,b('˙—ä¡  ')..A.maxVolume(g)..b(' '),A.curVolume(g),v(1,A.maxVolume(g)))local L={}if(g.rations or 0)>0 then L[#L+1]={b('¿¡ √ó ')..g.rations,b(' +40'),b('˜—ä'),y.eatRation}end
if(g.meds or 0)>0 then L[#L+1]={b('–õ √ó ')..g.meds,b('&N ~Ô DUIY’&'),b('¿'),y.takeMeds}end
if g.tent then L[#L+1]={b('¿'),b('   +48  +24')}end
local bF={}for Y,f in pairs(a.Items and a.Items.bag or{})do if f>0 and a.Items.def(Y)then bF[#bF+1]=Y end end
a.Items.tidy()table.sort(bF,function(s,r)local t,c=a.Items.worn(s),a.Items.worn(r);if t~=c then return t end;return s<r end)for V,Y in ipairs(bF)do
local c4=a.Items.worn(Y)
local m,f=a.Items.def(Y),a.Items.bag[Y]local ah,S=a.Goods and a.Goods.G[Y],a.Goods and a.Goods.w[Y]L[#L+1]={(c4 and b('¯ : ')or'')..b(m[2],m[3])..(f>1 and(' √ó '..f)or'')..(ah and ah.k~='now'and S and b('„R+Sf')..S or''),a.Items.note(Y),ah and ah.k=='now'and b('¿')or a.Items.SLOT[Y]and(c4 and b('˜')or b('¯'))or nil,function()if a.Items.SLOT[Y]then a.Items.dress(Y)else a.Goods.use(Y)end end}
end
local s,r=a.pager(644,#L,5)if#L==0 then a.text(16,316,b('¿DG¯]C‰Í¡[PË=.'),448,19)end
for d=s,r do
local n=L[d];local c=306+(d-s)*66
a.card(8,c,464,60)a.bold(18,c+7,n[1],n[3]and 310 or 440,19)
a.text(18,c+33,n[2],n[3]and 310 or 440,16)if n[3]then a.btn(338,c+6,128,48,n[3],n[4])end
end
else
local bT=a.Past
local c=a.wrap(A.bioLines(g)[1]..'. '..A.bioLines(g)[3]..'.',208,444,22,2)+4
local c1=bT.vetText(g)if c1 then a.bold(16,c,c1,448,18);c=c+26 end
for V,c0 in ipairs(a.Story.traitLines(g))do
if c<400 then a.bold(16,c,c0[1],448,18);c=a.wrap(c0[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for j=#bT.life,1,-1 do
local n=bT.life[j]if c>500 then break end
a.bold(16,c,tostring(n[2]),56,18)c=a.wrapAt(n[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b('ı[WBA~@E=J'),function()a.open('life',1)end)a.btn(8,612,228,54,b('–òDiq˘S'),a.go('fate'))a.btn(244,612,228,54,b('–•'),function()a.open('journal',1)end)
end
y.dock()end
end,
[74]=function(u,b,y,a)
return function()y.topBar(false)local g=a.person
a.bold(16,84,b('˝'),220,24)a.bold(240,84,a.dollars(g.cash),224,24)local a7={}u.emit('deal_cards',a7)local s,r=a.pager(644,#a7,7)for d=s,r do
local c=124+(d-s)*73
a.card(8,c,464,67,a7[d][2])local V,b6=a7[d][1]:gsub('[^\128-\191]','')if b6>40 then a.wrap(a7[d][1],c+10,416,22,2)else a.text(20,c+21,a7[d][1],416,20)end
a.bold(446,c+18,'‚Ä∫',22,28)end
y.dock()end
end,
[75]=function(ad,b,P,y,a,l,F,dz,q,U,dL)
return function()
y.topBar(false)a.bold(16,84,b('˝'),448,24)a.tabs({b('–•'),b('˙ '),b('–ó'),b('–ì')})if a.filter==1 then
local c_=(a.logPages or 0)*P.pageSize+#(a.logbook or{})
local s,r=a.pager(646,c_,4)if c_==0 then a.text(16,230,b('¿ÈB&œE…Z”.'),448,20)end
for d=s,r do
local c=210+(d-s)*108
local n=dL(d)local d7,aL=n:match('^(.-) ¬∑ (.*)$')a.text(16,c,d7 or'',440,16)
a.wrap(aL or n,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local z=l.S(a.sel)or U()local cq=z and ad.ensureCity(z)or{}a.bold(16,210,z and l.title(l.Cities()[z])or l.shortPlace(a.sel),448,21)local aN={}for d in pairs(cq)do aN[#aN+1]=tostring(d)end
table.sort(aN)local s,r=a.pager(646,#aN,5)for d=s,r do
local E=cq[aN[d]]local c=242+(d-s)*80
local aw=(a.elapsed or 0)-(E.obsDay or 0)a.card(8,c,464,74)a.bold(18,c+8,dz(aN[d])..': '..E.val,440,19)a.text(18,c+42,E.src..' ¬∑ '..(aw<=0 and b('')or aw..b('@G=s'))..(ad.isStale(E,aN[d]=='jobs'and'vacancy'or'price')and b('F⁄EUM[')or''),440,17)
end
if#aN==0 then a.wrap(b('–¢ŒW+URNG¿HÃIA‰MCƒÃFO‰MCˆhZAÀMCN.'),250,444,26)end
elseif a.filter==4 then
local bc=a.Press.issues
if#bc==0 then a.wrap(b('€ ˇ¡RCKÀÚNG˜R^LP~M OPË[˘f˚–ú√E‚Üí –ìN¸.'),230,444,26)end
for j=#bc,1,-1 do
local c=210+(#bc-j)*72
a.card(8,c,464,66,function()a.Press.view=bc[j].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(bc[j].n),440,19)a.text(18,c+37,a.Press.headline(bc[j]),440,17)end
else
local L={}for V,K in ipairs(ad.contacts)do L[#L+1]=K end
table.sort(L,function(t,c)if t.trust==c.trust then return t.id<c.id end;return t.trust>c.trust end)
local s,r=a.pager(646,#L,5)if#L==0 then a.wrap(b('–ó=^rÌNGÏMC ˚–ú√E‚Üí –õˆ¸.'),230,444,26)end
for d=s,r do
local K=L[d];local c=210+(d-s)*86
local x=l.Cities()[K.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,K)a.bold(84,c+8,K.name,240,20)a.text(84,c+34,K.role..' ¬∑ '..(x and l.title(x)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(K.trust)or'')..' ¬∑ '..K.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,q(126*F(K.trust,0,100)/100),8)
end
end
y.dock()end
end,
[76]=function(u,A,b,y,a,l,q,U,v)
return function()local g=a.person
a.header(l.shortPlace(a.hero)..' ‚Üí '..l.shortPlace(a.sel))local cY,cu=l.routeSteps(a.sel),l.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('€ﬁCÃ.'),90,444,28);a.bottom(a.go('map'));return end
local c=80
if cY then
local cF=math.ceil(cu/5)local a9=A.stepEnergy(g,cu)local bD=v(0,g.energy-u.cfg.energyStop)local bH=v(q(v(0,(a.hour or 8)+cF-22)/14+0.99),a9>bD and 1+q((a9-bD)/60)or 0)
a.bold(16,c,b('¿ ')..cF..b(' ')..(bH>0 and(b('„R¡ÿf')..bH)or''),448,24)a.text(16,c+36,b('–£¡Õ~HDf')..a9..b('  ')..g.energy..b('„*Vf')..(g.rations or 0),448,18)
c=c+70
if bH>0 then
c=a.wrap(g.tent and b('¯»z¡[P*JQÛ')or b('¯»z¡[r XÂR^fY~]FAœEsYNG¿JQÌZAK‘Ì=¡Û'),c,444,25)+6
if(g.rations or 0)<bH then c=a.wrap(b('¿VËUFtR.'),c,444,25)+6 end
end
else
c=a.wrap(b('¿^WˆB…fNP~G¯∆~TF·FK’ ZAjY¡.'),c,444,27)+10
end
local bQ=a.Items
if bQ and bQ.lease and l.S(a.sel)~=bQ.lease.cid then
c=a.wrap(b('˜ ZPW—ä+NfB‰MCAz¡[ OMQ[.'),c,444,25)+6
end
c=v(c+8,330)if cY then
a.btn(8,c,464,72,b('–ò '),function()local bi=a.sel
local cC=function()y.walkTo(bi)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(bi,cC)else cC()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if u.screens.transit then
if U()and l.S(a.sel)then a.btn(8,c,228,62,b('–ë'),function()a.open('transit',1)end)end
a.btn(U()and l.S(a.sel)and 244 or 8,c,U()and l.S(a.sel)and 228 or 464,62,b('¿'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[77]=function(b,P,a)
return function()a.header(b('–ßwKÓ»∆T'))local ay=a.ru and{'–ì–æ—Ä–æ–¥–∞ –∏ –¥–µ—Ä–µ–≤–Ω–∏','–î–æ—Ä–æ–≥–∏ –∏ –º–æ—Å—Ç—ã','–ñ–µ–ª–µ–∑–Ω—ã–µ –¥–æ—Ä–æ–≥–∏','–†–µ—Å—É—Ä—Å—ã','–†–µ–ª—å–µ—Ñ –∏ –ª–µ—Å','–¢–µ–º–ø–µ—Ä–∞—Ç—É—Ä–∞','–ù–æ–º–µ—Ä–∞ –¥–æ—Ä–æ–≥'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for d=1,7 do
a.btn(8,74+(d-1)*68,464,62,(a.on[d]and'‚óè  'or'‚óã  ')..ay[d],function()a.on[d]=not a.on[d];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'‚óè  'or'‚óã  ')..b('¿HD TB(DCpN[)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;P.saveIndex()end)
a.bottom(a.go('map'))end
end,
[78]=function(b,y,a,l,q)
return function()a.header(a.debug and b('˛JUÍI(X‡T)')or b('¿⁄~BE[˘j'),l.shortPlace(a.sel)..' ¬∑ '..a.stamp(0))local cv=a.current()local bn=(l.Z(a.sel)==3 and l.O(a.sel)>=55)and 4 or l.Z(a.sel)
for H,dM in ipairs(a.calendar())do
local t=8+(H-1)%3*155;local c=80+q((H-1)/3)*118
local O=a.heat(a.sel)-a.temps[bn][cv]+a.temps[bn][H]a.btn(t,c,152,110,nil,a.debug and function()a.date(H);l.updateRoutes();a.screen='map'end or nil)a.text(t+4,c+18,dM,144,19,true)
a.bold(t+4,c+52,(O>0 and'+'or'')..O..'¬∞',144,25,true)if H==cv then a.ink(t+16,c+94,120,7)end
end
a.wrap(b('ıËeq≈@eBX&NÕÁCZFB]¡Ì∆Ÿ˘CdÛ'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('¿H÷[˘'),function()y.live(30)end);a.btn(244,630,228,54,b('¿◊R+S'),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[79]=function(u,b,P,a)
return function()a.header(b('–úˆ'))
local aj={{b('˜'),a.go('slots')},{b('–úÂq‰MC&'),function()a.open('roster',2)end},{b('–ëÈVC]'),a.go('keys')},{b('˛ '),function()a.Guide.topic=nil;a.screen='help'end},
{b('¯'),a.go('settings')},{b('¯ '),function()a.Guide.newGame()end},{b('€ARJ'),function()if a.playing()then P.saveSlot(0,true)end;a.home()end},{b('ı  '),a.quit},
}for j,i in ipairs(aj)do a.btn(8,72+(j-1)*66,464,59,i[1],i[2])end
a.text(16,606,'Life17 '..u.ver..b(' ¬∑  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[80]=function(b,P,a)
return function()a.header(b('¯'))local function bJ()P.saveIndex()end
a.btn(8,80,464,70,b('–Ø: '),a.otherLang)a.btn(8,160,464,70,b('–ëÈVC]fwSˆ'),a.go('keys'))a.btn(8,240,464,70,b('˛: ')..(a.mapLite and b('‰DFDO')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bJ()end)
a.btn(8,320,464,70,b('˜yËOf')..(a.noEvents and b('ˆ')or b('ˆ')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('˜·&C‰O'),a.go('diagnostics'))a.btn(8,490,464,60,b('˙: ')..(a.debug and b('ˆ')or b('ˆ')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[81]=function(u,b,P,a,q)
return function()a.header(b('˜·&C‰O'))local cM=a.mem()local aj={{'Lua',tostring(_VERSION)},{b('ı'),u.ver},{b('¿'),cM and(q(cM)..' KB')or'‚Äî'},
{b('¿, '),a.highGC and(q(a.highGC)..' KB')or'‚Äî'},{b('˛ '),u.lean==nil and'‚Äî'or u.lean and b('')or b('')},{b('–ßUhAsp'),P.ioReads..' / '..P.ioWrites},
{b('–†LWOU'),P.lastSaveBytes..' B'},{b('–ú'),'#'..a.seed..', '..(a.totalHex or 0)},}for j,i in ipairs(aj)do
local c=78+(j-1)*47
a.text(16,c,i[1],260,20);a.bold(280,c,i[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b('˙y~÷j«'),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[82]=function(u,ac,b,dj,o,bC,a,q,C)
return function()local x=ac.topic and bC[ac.topic]if not x then
a.header(b('˛ '))local k=#bC
local O=C(68,q(618/q((k+1)/2)))for d,m in ipairs(bC)do
local t,c=8+(d-1)%2*234,72+q((d-1)/2)*O
a.card(t,c,d==k and k%2==1 and 464 or 230,O-4,function()ac.topic=d end)
a.bold(t+12,c+7,o(m[1]),d==k and 440 or 210,19);a.text(t+12,c+O-33,o(m[2]),d==k and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(o(x[1]))local c=80
if x[3]then for V,e in ipairs(x[3])do local cZ=#x[3]>=5;c=a.wrap(o(e),c,444,cZ and 22 or 26)+(cZ and 12 or 16)end
else
local cI=a.playing()and a.person.alive
local p=cI and ac.nextStep()local ch=0
for d,e in ipairs(dj)do
local cy=cI and e[3](a.person)a.box(14,c+2,20,20);if cy then a.ink(18,c+6,12,12)end
a.bold(46,c,o(e[1]),420,20)if not cy and ch<4 then ch=ch+1;c=a.wrapAt(o(e[2]),46,c+27,418,22,3)+8 else c=c+36 end
if d==p and e[4]and u.screens[e[4]]then a.btn(46,c,240,42,b('¿'),function()ac.topic=nil;if e[4]=='place'then a.open('place',3)else a.open(e[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('ı '),function()ac.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('˝'),function()ac.topic=ac.topic%#bC+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[83]=function(ac,A,b,P,a,q)
return function()
local ax=P.loadIndex()a.header(b('˛tÕt M?'))local L={}for bb=1,ax.nextHid do L[#L+1]=ax.heroes[bb]end
if#L==0 then a.wrap(b('–óÃI‘PAHG˜ÍCLÿfFŸ˘FKy]DG˙WOM[FA=o»ËÊﬂÁE~ﬂ.'),90,444,28)end
local bg
a.Face.coarse=#L>5
for d,O in ipairs(L)do
if d>8 then break end
local t,c=8+(d-1)%2*234,68+q((d-1)/2)*116
if ac.hid==O.hid then bg=O end
a.card(t,c,230,110,function()ac.hid=O.hid end)if ac.hid==O.hid then a.box(t+3,c+3,224,104);a.box(t+4,c+4,222,102)end
a.Face.draw(t+8,c+18,0.76,O.note and O.note:find('%.')and O.note or a.Face.of(O),O.age)local aB,bt=O.name:match('^(%S+)%s*(.*)$')a.bold(t+92,c+14,aB or O.name,132,19);a.text(t+92,c+38,bt or'',132,18)a.text(t+92,c+64,a.years(O.age),132,17)local cp,k=1,0;for f=1,6 do if O.stats[f]>k then cp,k=f,O.stats[f]end end
a.text(t+92,c+85,A.statNames()[cp]..' '..k,134,15)end
a.Face.coarse=nil
local function cJ()a.candidate=P.loadHeroTemplate(bg.hid);return a.candidate end
if bg then
a.btn(8,540,464,66,b('–ò: ')..bg.name,function()cJ();a.screen='new'end)
a.btn(8,612,228,52,b('–ò'),function()cJ();a.screen='creator'end)a.btn(244,612,228,52,b('–£'),function()a.confirm(b('–£ ?'),bg.name..b(' p’N WpTG¯QCA·◊‘[.'),function()P.deleteHeroTemplate(bg.hid);ac.hid=nil end,b('–£'))
end)elseif#L>0 then a.text(16,560,b('¯MC∆H.'),448,20,true)end
a.btn(8,670,228,50,b('˜»H'),function()if#L>=P.maxHeroes then a.err=b('–ú√ÕÁCNfLMC⁄-&.');return end
A.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('¿LƒPDŒ'),function()A.reroll();a.screen='new'end)a.btn(8,728,464,62,b('¯'),a.go(a.playing()and'menu'or'start'))end
end,
[84]=function(bO,ac,b,P,o,a)
return function()a.header(b('–ëÈVC]'),b('ƒLMC]ÀFK^@D'))
ac.key=ac.key or'up'for j,d in ipairs({'up','down'})do
local t=8+(j-1)*236
a.btn(t,74,228,70,'',function()ac.key=d end)a.bold(t+8,82,d=='up'and b('ı')or b('¯'),212,19,true)a.text(t+8,110,o(bO[a.keys[d]][2]),212,16,true)if ac.key==d then a.ink(t+8,134,212,5)end
end
local a0=math.ceil(#bO/2)for j,s in ipairs(bO)do
local t,c=8+(j>a0 and 236 or 0),154+(j-1)%a0*52
a.btn(t,c,228,46,'',function()a.keys[ac.key]=j;a.sideOff=false;P.saveIndex()end)a.text(t+8,c+14,(a.keys[ac.key]==j and'‚óè 'or'')..o(s[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'‚óè 'or'‚óã ')..b('˜=JBŸDQFÃA√IDO&˘'),function()a.keys.page=not a.keys.page;P.saveIndex()end)a.wrap(b('ıP‰R =M ˚Í¸FÒ ˚N¸.'),642,444,21,1)
a.bottom(a.go('menu'))end
end}