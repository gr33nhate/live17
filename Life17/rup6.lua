return{[1]=function(ee,N,ei,e,G,v,C,b,A,c5)
return function()local x,h=v.m,b.Pen
if not x then b.screen='street';return end
if b.Rules.gate('mug')then return end
b.header(e('¿'),x.over and(x.win and e('')or e(' '))or e('~V@EQ≈f')..x.left)local a=x.over and(x.win and 1 or 3)or x.cue
h.show('lane',8,92,471,372,function()
h.mark(h.oval(198,264,82,108,24));h.mark({92,376,112,342,160,328,236,328,286,342,304,376})h.lamp(62,346,214)h.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for j=-1,1,2 do local c=240+j*232
for r=0,12 do local l,n=92+r*20,150+r*12;h.path({c,l,c-j*150,n});for g=0,3 do local w=(g+(r%2)*0.5)/4;if w<1 then h.path({c-j*150*w,l+(n-l)*w,c-j*150*w,l+20+(n+12-l-20)*w})end end end
h.mark({c,92,c-j*150,150,c-j*150,300,c,352})end
for d=0,2 do h.house(206+d*36,300,26+d%2*6,true)end
for r=0,5 do local f=306+r*r*2.6;for d=0,11 do local i=20+r*9;local c=240+(d-5.5+r%2*0.5)*i;h.path({c-i*0.4,f+2,c-i*0.2,f,c+i*0.2,f,c+i*0.4,f+2})end end
end)b.rest()local J=b.oy;b.oy=0
b.Face.who(96,160,2.04,{name='stranger '..x.k..x.n,fem=x.k==4,age=({34,52,41,74,61})[x.k],craftId=({11,16,21,12,14})[x.k]},(a==3 or x.rage>x.fear+25)and 2 or nil)b.rest()b.cut(0,373,480,18);b.ink(8,373,464,2)b.cut(324,226,146,146);b.box(324,226,146,146);b.box(327,229,140,140)
h.show('hands'..a..(x.over and'x'or''),330,232,464,366,function()b.pause(3);G.hands(h,a,x.over)end)b.oy=J
if b.dry then return end
if x.over then
b.wrap(x.say,372,444,28,8)b.btn(8,610,464,68,e('–£'),function()N.tx(function()v.m=nil;return true end);b.screen='street'end);return
end
b.bar(358,e('˜'),x.fear,100);b.bar(388,e('–ó'),x.rage,100)local f=b.wrap(x.say and c5(x.say)or'',420,404,21,2)b.bold(16,464,c5(C(ei[x.cue][x.v])),448,21)for d,z in ipairs(ee)do b.btn(8+(d-1)%2*236,498+A((d-1)/2)*60,228,55,c5(C(z)),function()G.answer(d)end)end
b.btn(8,620,228,54,x.knife and e('¯ÊﬁC ≈')or e('˝·»]'),function()if x.knife then b.err=e('ıeE]BPdRN.')else G.answer(5)end end)b.btn(244,620,228,54,e('˙'),function()N.tx(function()v.m=nil;return true end);b.err=e('€ oZpIA‰ZFXihd.');b.screen='street'end)
b.Rules.mark('mug',440,420)end
end,
[2]=function(N,bB,e,bG,v,b,F,cU,U)
return function(d,cx)local I,m=F.S(b.hero),b.person
local n,g=bB[d],bG[cx]
if#v.gang<d then b.err=e('¯ ˆ: ')..d..'.';return false end
if v.bigDay and U()-v.bigDay<30 then b.err=e('¿”C‰⁄ESB=Eƒ»f').. 30-(U()-v.bigDay)..'.';return false end
if not cU(35,240)then return false end
return N.tx(function()v.last,v.bigDay=U(),U();v.jobs=v.jobs+1;m.energy=m.energy-35;v.pick=nil
return b.Hands.gig('safe',{id='big',c=I,k=d,p=cx,lv=d,dark=1,back='street'})end)end
end,
[3]=function(N,bB,e,bG,v,C,b,F,cl,ac,bN,E,A,c4,H,T,bu,bX,D,e8,b5)
return function(d,cx,a2,a)local I,m=F.S(b.hero)or 1,b.person
local n,g=bB[d],bG[cx]local dI=a and a.bags or 3
return N.tx(function()if a and not a.alarm and dI==0 then b5(I,6);return a.quit and e('–†pIE~^FT*zŸ.')or cl(I,e('¿ ¡'),60,20,10)and e('˜e sKZ Ÿ˘G–ëNW.')or e('–£AL’›ÂFAÙt.')end
local ao=E(100)<=ac(58+bN()-n[4]+bX(m)/2-g[2]-A(c4(I)/4)-(a and a.alarm and 34 or 0)+(b.Odds.s(4)-5)*3,6,94)b5(I,25+d*10)local i=C(n[1])..'. 'if ao then
local s=D(n[3]*g[3]*(0.35+dI*0.25)*(80+E(40))/100);local aG=D(s/(1+#v.gang*0.5));e8(m,aG);bu(6+d*4)
for S,x in ipairs(v.gang)do x.l=T(100,x.l+10);x.s=T(60,x.s+2)end
i=i..e('–ßDGıœE')..b.dollars(s)..e('F BY ')..b.dollars(aG)..'.'else
m.health=H(5,m.health-10-E(15));local x=v.gang[E(#v.gang)]
i=i..e('˜OXJ›YÈYG˙DSJpIE‡G')if x and E(2)==1 then for y,c in ipairs(v.gang)do if c==x then table.remove(v.gang,y);break end end;i=i..x.n..e('RCÒÔ[.')end
end
if cl(I,e('ıi¡ŒRJ¡'),150,45,ao and 0 or 30)then i=i..e(' ıd KJFNW.')end
b.log(e('¯¡'),i)return i
end)end
end,
[4]=function(N,cL,e,G,v,b,F,cR,cU,cl,ac,bN,E,A,H,T,bu,bX,U,b5)
return function(dr)local I,m=F.S(b.hero),b.person
local a5,cD=G.boss(I)if#v.gang<1 and dr~=3 then b.err=e('˙^ﬁŸ˘RC«G˜yLMCˆ.');return false end
if not cU(28,180)then return false end
return N.tx(function()v.last=U();m.energy=m.energy-28
local d_=bN()+bX(m)/2+cR()+(v.turf[I]or 0)/4
local i
if dr==2 then
if E(100)<=b.Odds.calc(34+A(v.rep/3),{{k=5,w=5},{k=4,w=2}})then local s=12+E(10);v.turf[I]=T(90,(v.turf[I]or 0)+s);i=a5..e('ﬁDZPj Â]G–ßh›F≈A∆.')
else bu(-2);i=a5..e('PJFK[qƒZPÙP —ÑÀ.')end
elseif dr==1 then
b5(I,12)if E(100)<=ac(50+d_-cD,8,92)then local s=18+E(14);v.turf[I]=T(100,(v.turf[I]or 0)+s);bu(4);i=e('˝CŸ˘ BjG–§=Aj“LIsˆ*E tWV.')
else m.health=H(5,m.health-10-E(12));v.turf[I]=H(0,(v.turf[I]or 0)-10);for S,x in ipairs(v.gang)do x.l=x.l-8 end;i=e('˙DÚÿOG')..a5..e('@C…ƒS @^.')end
else
b5(I,35)if E(100)<=ac(22+d_-cD/2,5,80)then
v.kills=v.kills+1;v.dead[I]=(v.dead[I]or 0)+1;v.turf[I]=T(100,(v.turf[I]or 0)+45);bu(14);m.stress=ac(m.stress+30,0,100);v.ghost=U()+8+E(20)i=a5..e('ÕÁC…o —çﬁŸ˘G¯BKe=ÕE]E˘NVFACXSA∆d.')
if b.Past then b.Past.add(F.title(F.Cities()[I])..e('fDHEoBŸ˘RCDJ.'),true)end
if cl(I,e('–£'),200,100,15)then i=i..e(' ¿Y˘“ÊCXS.')end
elseif E(100)<=22 then m.health,m.alive,m.deathCause=0,false,'violence';m.deathNote=a5..e(' JPdG˜R‰ÕﬁCX~o‘.');cL.checkDeathBio();return true
else m.health=H(4,m.health-35);bu(-3);v.vend=U()+5+E(12);i=a5..e('PZqsKZGıd“ÊCz”IsQ.')end
end
if(v.turf[I]or 0)>=100 and not v.crown then v.crown=true;if b.Past then b.Past.add(e('–£Ÿ˘‹eB')..F.title(F.Cities()[I])..e('“LI .'))end end
b.log(e('–£˘'),i);b.err=i
return true
end)end
end,
[5]=function(N,bB,e,G,bG,v,C,b,F,cR,bN,A,c4,bX,D)
return function()local m,I=b.person,F.S(b.hero)local w=I and F.Cities()[I];if w and w.ghost then I=nil end
b.header(e('–£˘'),G.title()..(v.kills>0 and e('„ÎV√A')..v.kills or''))
b.bar(80,e('–òÎŸ˘'),v.rep,100);b.bar(108,e('ı&&CKŸ˘'),c4(I),100)b.text(16,134,e('–†ﬁ ThDOŒWÿFBO&˘hÛ'),448,16)
b.tabs({e('˝'),e('–ë'),e('–†')})if not I then b.wrap(e('ı Ã‹O÷⁄G–ëSA+Œ.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,e('˛'),G.pocket)
b.btn(164,206,152,50,e('–õ'),G.shoplift)b.btn(320,206,152,50,e('¿'),G.mug)local aP,bn=b.Odds.caught(I,14)b.text(16,259,e('¿ˆ: ')..aP..e('  100 ¬∑ ')..b.Odds.why(bn,2),448,15)b.bold(16,277,e('–óJ’IÙ@^„ 2,5Ù'),448,17)
for d,z in ipairs(G.DWELL)do b.btn(8+(d-1)%2*236,298+A((d-1)/2)*60,228,54,C(z[1]),function()G.scout(d)end)end
b.bold(16,424,e('–ëÁCSEÕ◊'),448,18)if v.pick then
for d,g in ipairs(bG)do b.btn(8,450+(d-1)*58,464,52,C(g[1]),function()G.big(v.pick,d)end)end
b.btn(8,626,464,52,e('¿'),function()v.pick=nil end)else
for d,n in ipairs(bB)do b.btn(8,450+(d-1)*58,464,52,C(n[1])..e(' ¬∑ ˆ ')..d..e(' ¬∑  ')..b.dollars(D(n[3]*1.4)),function()v.pick=d end)end
b.text(16,634,e('–óBDE«@EDBFBM[ uEÁÛ'),448,16)end
elseif b.filter==2 then
local f=206
for d,x in ipairs(v.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=x.n,cid=x.c or 1,fem=x.f,craftId=1},x.l<35 and 2 or nil)
b.bold(72,f+6,x.n,200,19);b.text(72,f+32,e(' ')..x.s..e('„PL]DI')..x.l,270,17)b.btn(352,f+7,112,44,e('ı'),function()N.tx(function()table.remove(v.gang,d)end)end);f=f+63
end
b.text(16,f+2,e('–ò⁄R+Sf')..b.dollars(v.inc or 0)..e('rCY'),448,17);f=f+28
if#v.gang<5 then
for S,x in ipairs(G.recruits(I))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=x.n,cid=x.c,fem=x.f,craftId=1})b.bold(72,f+6,x.n,200,19);b.text(72,f+32,e(' ')..x.s..e('„ ¡P*]'),270,17)
b.btn(332,f+7,132,44,e('ı ¬∑ ')..b.dollars(x.s*2),function()G.hire(x)end);f=f+63 end end
end
else
local a5,cD=G.boss(I);local q=v.turf[I]or 0
b.bar(214,F.title(w),q,100)local f=b.wrap(q>=100 and e('–ìePG¿ÈBƒ ÃIAˆAASF&w…KM.')or e('–•oﬁŸ˘f')..a5..e('G–ïEZB')..cD..e(',  ')..D(bN()+bX(m)/2+cR())..'.',246,444,25,3)+8
if q<100 then
b.btn(8,f,464,56,e('€Ã÷œEˆ'),function()G.fight(1)end)b.btn(8,f+62,464,56,e('˝⁄ViM[ EOS'),function()G.fight(2)end)b.btn(8,f+124,464,56,e('–£ ...'),function()b.confirm(e('¿A∆Dÿ?'),e('–úÊﬂK‘Ij^G¿Y˘ÕN pQFB]ˆ*z‘WŒ.'),function()G.fight(3)end,e('–ò'))end)
end
f=f+(q<100 and 190 or 6)b.btn(8,f,464,56,e('¯J&rŸ˘f')..(v.cop[I]and e('∆ hDe')or b.Power.knownChief(I)==false and e('')or e('KViM')),G.bribe)f=f+70
for a,g in pairs(v.turf)do if f<650 then b.text(16,f,F.title(F.Cities()[a])..': '..g..e('  100 ¬∑  ')..b.dollars(G.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(e('–¢AeBKPjFAdRV‘›e¡ﬁŸ˘.'),f+4,444,22)end
end
b.bottom(b.back)end
end,
[6]=function(e,dx,R,C,b,K,eI,P,dQ,H,D)
return function(a,f)local bS=a.p[a.i]b.card(8,f,180,196);b.Face.who(16,f+10,1.55,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local aa,aV,au=250,f+92,D(54*a.got/a.need)for d=0,2 do b.box(aa+40+d,aV-au-16+d,100-d*2,80-d*2)end
b.ink(aa+82,aV-au-4,16,10);b.cut(aa+86,aV-au-1,8,4)b.cut(aa,aV,190,100);for d=0,1 do b.box(aa+d,aV+d,188-d*2,100-d*2)end
for d=0,15 do b.ink(aa+8+d*11,aV+8,6,2)end;for d=0,7 do b.ink(aa+8,aV+14+d*11,2,6);b.ink(aa+178,aV+14+d*11,2,6)end
for d=0,8 do b.line(aa+24+d*16,aV+92,aa+34+d*16,aV+78)end
f=f+208
b.bold(16,f,e('˜ ')..C(dx[bS]),448,23)local w={};for d=1,#a.h do w[d]=C(({{''},{''},{''},{'ı–´'}})[a.h[d]])end
b.wrap(e('–ë: ')..table.concat(w,', ')..'.',f+32,444,22,2)
if eI(7)then b.text(16,f+80,e('–ì‡rÓ N:@JC')..C(dx[a.p[a.i%#a.p+1]])..'.',448,17)end
b.bar(f+106,e('¿'),a.al,100)b.text(16,f+134,e('˝EO  ~Vf')..a.left..e('„PÔw')..a.got..'/'..a.need,448,18)
f=f+168
b.btn(8,f,228,70,e('–¢'),K(function()if bS==4 then a.al=a.al+H(18,62-R.s(3)*4-(R.has('soft')and 10 or 0))else a.al=a.al+3 end
a.got=a.got+1
if a.al>=100 then P(0,e('–ïE≈Ì=ÂB G˚ıjr?¸ ıÈ≈ DJEUI.'));return end
if a.got>=a.need then P(a.al<15 and 3 or a.al<55 and 2 or 1,e('˛S¡WUZ =G¿HÊhK‡~ZPd BFwƒrop.'));return end
dQ(a)end))b.btn(244,f,228,70,e('¯ˆ'),K(function()a.al=H(0,a.al-8);dQ(a)end))
b.btn(8,f+76,464,56,e('˙A*DA≈T'),K(function()a.quit=1;P(0,e('€*L+JG–≠wÊCtÃ.'))end))end
end,
[7]=function(cO,b,U,cA)
return function(I)local aA,av,cq={},{},b.current()for d=1,24 do
local y=cA(I*37+d,981+U(),#cO);local L=cO[y];local x=L[9]local cY=#aA==3
if not av[y]and b.year>=(L[12]or 0)and(not x or x[1]<=x[2]and cq>=x[1]and cq<=x[2]or x[1]>x[2]and(cq>=x[1]or cq<=x[2]))and(L[10]~=nil)==cY then av[y]=true;aA[#aA+1]=L;if#aA==4 then break end end
end
if#aA<4 then for S,L in ipairs(cO)do if L[10]and cA(I+U(),985,4)==1 then aA[#aA+1]=L;break end end end
return aA
end
end,
[8]=function(N,ar,aD,e,v,b,F,bf,cT,H,U)
return function(bT)local m,I,L=b.person,F.S(b.hero),cT(bT)if not I or not L then return false end
if v.day==U()then b.err=e('˙∆KOXÌ@UGÏB”ÌNRV.');return false end
if m.energy<L[6]+6 then b.err=e('¯CQNÕ~HDG€MÃ.');return false end
if ar.cur and not ar.cur.stars then b.screen='hands';return false end
if not bf.spend(L[5])then return false end
return N.tx(function()v.day=U();m.energy=m.energy-L[6];m.satiety=H(0,m.satiety-5)
local ba=aD.craftLevel(m,L[8])>=45 and 3 or aD.craftLevel(m,L[8])>=15 and 2 or 1
return ar.gig(L[4],{id=bT,c=I,lv=ba,dark=L[10]and 1 or nil,back='gigs'})end)end
end,
[9]=function(aD,e,G,R,v,C,b,cT,T,D)
return function(a,a2)local p,m=a.gig,b.person
if G.ENDS[p.id]then return G.ENDS[p.id](a,a2,p)or''end
local L=cT(p.id);if not L then return''end
v.n=v.n+1
local s=D(G.pay(p.c,L)*({0.25,0.75,1,1.35})[a2+1]*(R.has('deft')and 1.25 or 1))if a.quit then s=0 end
m.cash=m.cash+s
local i=s>0 and e('ÏQZA')..b.dollars(s)..'. 'or e('¯CsQZG')local au=({0,1,2,3})[a2+1];if au>0 then aD.gainCraft(m,L[8],au);i=i..aD.craftName(L[8])..' +'..au..'. 'end
if a2==3 then m.mood=T(100,(m.mood or 60)+6);if not L[10]then b.Politics.addFame(p.c,2);i=i..e('˙Pd‹Vi«G')end end
if L[10]then
local z=L[10];b.Street.name(1)local cs=R.caught(p.c,z[2]+(a2==0 and 14 or a2==3 and-8 or 0))if R.hit(cs)then b.EduLaw.openCase(p.c,C(z[1]),z[3],z[4],4);b.Politics.addFame(p.c,-6);i=i..e('ıH*z¡ﬁDVG–ëNW.')else i=i..e('¯w&œE…S.')end
end
b.log(e('¿~OXT'),C(L[2])..(s>0 and': '..b.dollars(s)or'')..'.')return i
end
end,
[10]=function(ej,e,G,R,v,C,b,F,A,U,D)
return function()local I=F.S(b.hero);local w=I and F.Cities()[I]if not w or w.ghost then b.screen='map';return end
b.header(e('¿~OX'),F.title(w)..e('„@”ÌUN[ T@U'))local f=b.wrap(v.day==U()and e('¯Bœ~P XOXJGÏBK[RVC.')or e('–ßt CONFtÕÁCsQ«G˙∆OXB@U.'),72,444,22,2)+8
for S,L in ipairs(G.offers(I))do
b.card(8,f,464,114,function()G.take(L[1])end)b.bold(20,f+8,C(L[2]),330,20);b.bold(352,f+8,e(' ')..b.dollars(D(G.pay(I,L)*1.35)),112,19)b.wrapAt(C(L[3]),20,f+36,436,21,2)local k=L[5]/60;b.text(20,f+88,(k%1==0 and A(k)or A(k)..(b.ru and',5'or'.5'))..e('Ù„Õ~HDI-')..L[6]..' ¬∑ '..C(ej[L[4]])..(L[10]and e('„rˆf')..R.caught(I,L[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,e('˜’u= OX'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[11]=function(aY,e,v,b,F,U)
return function(as)local m,I=b.person,F.S(b.hero);local w=I and F.Cities()[I]if not w or w.ghost then return false,e('˝O[ ÃI…›t.')end
if w.class<aY[as][4]then return false,e('–†oB —ç^‹eCN.')end
if U()-v.last<5 then return false,e('˜oAˇ¡RCŸG˝@Ef').. 5-(U()-v.last)..'.'end
if b.Maim and b.Maim.any(m)then return false,e('ıOﬁ@ÒAKJPj*:ÎoRS.')end
if m.inj then return false,e('˜“ORCƒD«.')end
if m.health<45 then return false,e('ıOﬁ@ÒATN‹YVfeËUC45.')end
if m.energy<35 then return false,e('¯ﬂXÕ 35Õ~HD.')end
return true
end
end,
[12]=function(N,aD,e,G,R,v,C,b,F,bf,U,D)
return function(as,b4)local ao,x=G.can(as);local m,I=b.person,F.S(b.hero)if not ao then b.err=x;return false end
b4=b4 or 0
if m.cash<b4 then b.err=e('¯CQNÎDÀ.');return false end
if not bf.spend(120)then return false end
return N.tx(function()local s,bz,db=G.foe(as)local eC=aD.craftLevel(m,24)m.cash=m.cash-b4;m.energy=m.energy-22;v.last=U()v.f={k=as,c=I,n=s,lv=db,st=b4,pay=G.prize(I,as),rd=1,ex=1,hp=60+R.s(2)*5+R.s(1)*2,br=50+R.s(2)*6,ehp=D(60+db*7),ebr=D(50+db*6),pt=0,ept=0,cr=eC,
say=C(bz[1])..e(': ')..C(bz[2])..'.'}v.f.mh,v.f.mb,v.f.meh,v.f.meb=v.f.hp,v.f.br,v.f.ehp,v.f.ebr
G.think();b.screen='fight';return true
end)end
end,
[13]=function(N,du,aY,e,G,em,R,v,C,b,ac,E,H,T,ct,D)
return function(x)local o,m=v.f,b.person
if not o or o.over then return false end
return N.tx(function()local u=aY[o.k][3]local d=em[x][o.m]local l,n=d[1],d[2]if x==4 and R.has('duck')and o.m~=4 then n=n*0.4;l=l+0.15 end
local aG=(R.s(1)*u[1]+R.s(3)*u[3]+R.s(2)*0.3*u[2])*0.95+o.cr/14+3
local c6=o.lv*2.15+4
if o.br<15 then aG=aG*0.6 end;if o.ebr<15 then c6=c6*0.6 end
if R.has('fist')then aG=aG*1.25 end
l,n=D(l*aG*(80+E(40))/100),D(n*c6*(80+E(40))/100*(1-(R.s(3)-5)*0.03))o.ehp,o.hp=H(0,o.ehp-l),H(0,o.hp-n);o.pt,o.ept=o.pt+l,o.ept+n
o.br=ac(o.br-du[x],0,o.mb);o.ebr=ac(o.ebr-du[o.m],0,o.meb)local eR=b.lower(C(ct(o)[o.m]))o.say=e('ı: ')..b.lower(C(ct(o)[x]))..e('. ˙: ')..eR..'. '..(l>0 and n>0 and e('˝·J”Iyft ')..l..e(',  ')..n..'.'or l>0 and e('¿! –ï -')..l..'.'or n>0 and e('¿HDZf-')..n..'.'or e('¿ŸÌNPL‘IU.'))
if o.ehp<=0 then return G.over(true,true)elseif o.hp<=0 then return G.over(false,true)end
o.ex=o.ex+1
if o.ex>5 then o.ex=1;o.rd=o.rd+1;o.br=T(o.mb,o.br+18+R.s(2)*2);o.ebr=T(o.meb,o.ebr+24);o.hp=T(o.mh,o.hp+R.s(2))if o.rd>3 then return G.over(o.pt>o.ept,false)end
o.say=o.say..e(' –ì. –† ')..o.rd..'.'end
G.think();return true
end)end
end,
[14]=function(cM,aD,aY,e,R,v,C,b,E,A,H,T,D)
return function(bo,c8)local o,m=v.f,b.person
local i
o.over,o.win=true,bo
b.Politics.addFame(o.c,o.k<3 and(bo and 3 or 1)or 0)aD.gainCraft(m,24,bo and 3 or 1);R.grow(o.k==2 and 1 or 3,8);R.grow(2,6);R.xp(bo and 8+o.n*4 or 5)local c7=D((1-o.hp/o.mh)*26*aY[o.k][5]*(R.has('nine')and 0.7 or 1))m.health=H(6,m.health-c7)
if bo then
v.w=v.w+1;v.r[o.k]=T(9,v.r[o.k]+1);local s=o.pay+o.st*2;m.cash=m.cash+s;v.won=v.won+s
m.mood=T(100,(m.mood or 60)+12)i=(c8 and e('˙ MqMN jG')or e('˜rP ≈ÀG'))..e('ı ')..b.dollars(s)..'.'
if o.n==9 and not v.ch[o.k]then v.ch[o.k]=true;if b.Past then b.Past.add((o.k==3 and e('¿LƒPrJ DOŒf')or e('–ßtu DOŒf'))..b.lower(C(aY[o.k][1]))..'.',true)end;i=i..e(' €Ùtu!')end
else
v.l=v.l+1;if v.r[o.k]>0 and E(2)==1 then v.r[o.k]=v.r[o.k]-1 end
local s=o.k<3 and D(o.pay*0.3)or 0;m.cash=m.cash+s
i=(c8 and e('¿XYÈ ÓJ[ÕŸFtP@JG')or e('˜rÙˆ ≈ÀG'))..(s>0 and e('–óBS·I')..b.dollars(s)..'.'or'')
if c8 and E(100)<=20+o.n*3+(o.k==3 and 20 or 0)-(R.has('nine')and 15 or 0)and b.Body then local x=b.Body.hurt(m,({'ribs','head','arm'})[E(3)],e('–ëhsuZ[ OFtﬁÍ.'));if x then i=i..' '..x end end
end
if c7>0 then i=i..e(' –ó -')..c7..'.'end
if o.k==3 then
if b.Street then b.Street.name(bo and 2 or 1)end
if R.hit(A(R.caught(o.c,8)/2))then b.EduLaw.openCase(o.c,e('¯suŒC'),D(20+o.pay),8,5);i=i..e(' ˙‡ ! ı*LpJFNW.')end
end
b.log(C(aY[o.k][1]),C(cM[o.n][1])..': '..(bo and e('')or e(''))..'.')o.say=i
return true
end
end,
[15]=function(ef,N,b,A,H,T,D)
return function(c,f,z,cy,ew,d2)local b={ink=function(l,n,u,k)d2(l,n,u,k,1)end,cut=function(l,n,u,k)d2(l,n,u,k,0)end}local j=cy==4 and-16 or cy==2 and 10 or cy==3 and-4 or 0
local ag=ef[cy]local function aw(aF,X,dK,eW,dS)
local dk={}local function dP(g)if dS==1 then b.ink(g[1],f+g[3],g[2],g[4])else b.cut(g[1],f+g[3],g[2],g[4])end end
local al,cz={},{}for d=1,#aF do
local g=aF[d];local l,n={},{};al[d],cz[d]=l,n
for s=0,8 do
local w=s/8;local cX=g[2]+(g[5]-g[2])*w;local b1=g[3]+(g[6]-g[3])*w+eW;local W=g[1]+(g[4]-g[1])*w
if b1>0 then
for r=H(X,X+2*A((cX-b1-X)/2)),T(dK,A(cX+b1)),2 do
local k=r-cX;local u=b1*b1-k*k
if u>0 then u=u^0.5;if not l[r]or W-u<l[r]then l[r]=W-u end;if not n[r]or W+u>n[r]then n[r]=W+u end end
end
end
end
end
N.V.pause(12)for r=X,dK,2 do
local i={}
for d=1,#aF do local l=al[d][r];if l then
local s=#i+1;while s>1 and i[s-1][1]>l do i[s]=i[s-1];s=s-1 end
i[s]={l,cz[d][r]}end end
local s,y=1,0
while s<=#i do
local l,n=i[s][1],i[s][2]while i[s+1]and i[s+1][1]<=n do s=s+1;n=H(n,i[s][2])end
s=s+1
local aa,u=D(z>0 and c+l or c-n),H(1,D(n-l))
y=y+1
if dS<3 then
local g=dk[y]if g and g[3]+g[4]==r and math.abs(g[1]-aa)<=1 and math.abs(g[2]-u)<=2 and g[4]<8 then g[4]=g[4]+2
else if g then dP(g)end;dk[y]={aa,u,r,2}end
elseif r%6==0 then local t=H(2,D(u*0.42));b.ink(z>0 and aa or aa+u-t,f+r,t,1)end
end
end
for S,g in pairs(dk)do dP(g)end
end
local bW={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,j*0.5,30,15},{j*0.5,30,15,j,6,18},{j-8,2,9,j+12,2,9},{j+2,-6,8,j*1.2+6,-20,7},{j*1.3+7,-32,15,j*1.3+11,-22,10},{j*1.3+21,-27,3,j*1.3+24,-24,3}}
local ci={{ag[7]+j,ag[8],9,ag[9]+j-4,ag[10],7},{ag[9]+j,ag[10],11,ag[9]+j+4,ag[10],11}}local bJ={{ag[1]+j,ag[2],10,ag[3]+j,ag[4],7},{ag[3]+j,ag[4],7,ag[5],ag[6],6},{ag[5],ag[6],12,ag[5]+5,ag[6],11}}if ew then
aw(ci,-20,30,2,2);aw(ci,-20,30,0,1)aw(bW,-50,144,2,2);aw(bW,-50,144,0,1)
aw(bJ,-36,32,3,2);aw(bJ,-36,32,0,1)for d=0,5 do b.cut(c+(j*0.6-14+d)*z-(z<0 and 10 or 0),f+12+d*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*z-1,f+54,3,18);for d=0,3 do b.cut(c+17*z-(z<0 and 6 or 0),f+74+d*5,6,1)end
b.cut(c+D(j*1.3+15)*z-2,f-32,4,2)
for d=0,3 do b.cut(D(c+(ag[5]+2)*z)-4,D(f+ag[6]-7+d*2),7-d,1)end
else
aw(ci,-20,30,2,1);aw(ci,-20,30,0,2)aw(bW,-50,144,2,1);aw(bW,-50,144,0,2);aw(bW,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+D(j*1.3+15)*z-2,f-33,4,3)
local aK=c+D(j*1.3+4)*z;for d=0,11 do local u=A((225-(14-d*2)^2)^0.5);local t=d<4 and u*2-d*2 or 12-d;b.ink(z>0 and aK+2-u or aK-2+u-t,f-46+d*2,t,2)end
aw(bJ,-36,32,2,1);aw(bJ,-36,32,0,2);aw(bJ,-36,32,-1,3)end
end
end,
[16]=function(N,cM,aY,e,G,v,C,es,b,dJ,A,H,ct,D)
return function()local o=v.f
if not o then b.screen='ring';return end
if not o.over and b.Rules.gate('fight')then return end
local bz=cM[o.n]b.header(C(aY[o.k][1]),o.over and(o.win and e('')or e(''))or e(' ')..o.rd..e('  3„WQÌ')..o.ex..e('  5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,C(bz[1]),224,18)local function cj(c,f,q,x,cY)b.box(c,f,220,14);local s=D(216*q/H(1,x));if cY then b.ink(c+2,f+2,s,10)else for g=0,s-2,4 do b.ink(c+2+g,f+2,2,10)end end end
cj(16,90,o.hp,o.mh,true);cj(244,90,o.ehp,o.meh,true);cj(16,108,o.br,o.mb);cj(244,108,o.ebr,o.meb)
b.text(16,124,e(' ')..o.hp..e('„@&C')..o.br,220,15);b.text(244,124,e(' ')..o.ehp..e('„@&C')..o.ebr,224,15)b.Pen.hall(o.k)dJ(162,248,1,o.pose or 3,true);dJ(318,248,-1,o.over and 3 or o.tl,false)
if b.dry then return end
if o.over then
b.wrap(o.say,424,444,27,6)b.btn(8,610,464,70,e('–£  '),function()N.tx(function()v.f=nil end);b.screen='ring'end);b.backFn=function()N.tx(function()v.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(o.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,e('˜ ')..C(es[o.tl])..'.',448,18)for d,s in ipairs(ct(o))do b.btn(8+(d-1)%2*236,514+A((d-1)/2)*60,228,54,C(s),function()o.pose=d;G.act(d)end)end
b.btn(8,638,464,48,e('˜'),G.yield)
b.bottom(function()b.err=e('–ò oBƒ~«rCu.')end)end
end,
[17]=function(e,ce,b,E,P,cr)
return function(a)if a.st>=3 then for d=1,#ce do if a.v[d]==1 or a.v[d]==2 then b.err=e('¯S sQ:W=JBLMCC”.');return end end end
a.st=a.st+1
if a.st==5 then P(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,e('¿”+&hDÈG–ëÁ]*HÔ[qK‰Z ˇG–©AKÌS.'));return end
a.msg=nil
local s=({1,2,1,0})[a.st]+(a.st<4 and E(4)<a.lv and 1 or 0)
for S=1,s do local bR={};for d=1,#ce do if a.v[d]==0 then bR[#bR+1]=d end end
if#bR>0 then local d=bR[E(#bR)];a.v[d]=1;a.s[d]=E(3)end end
cr(a)end
end,
[18]=function(M,h,V,ad,ap,ab)
return function(a)local c,f=240,284;local i=a.st
local l,n=({[0]=0,122,140,140,122})[i],({[0]=0,26,62,62,24})[i]local function da(m,g)local w={};for d=0,11 do local j=d/12*2*ap;w[#w+1]=c+m*ad(j);w[#w+1]=f+g*ab(j)*(V(ad(j))>0.8 and 0.7 or 1)end;return h.soft(w,1)end
if i==2 or i==3 then
for j=-1,1,2 do for g=-1,1,2 do local aK=c+g*62
h.shape({aK-5,f+j*44,aK+5,f+j*44,aK+5,f+j*112,aK-5,f+j*112},2);h.shape({aK-15,f+j*112,aK+15,f+j*112,aK+15,f+j*119,aK-15,f+j*119},1)end end
if i==2 then
local d=a.case
if d==1 then h.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif d==2 then h.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif d==3 then for g=0,4 do h.ball(c+ad(g*1.26)*13,f+ab(g*1.26)*9,2)end;h.ball(c,f,24,2,17)elseif d==4 then h.ball(c+4,f+2,17,3);else h.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for g=-2,2 do local W=c+g*44;h.shape({W-30,f+26,W-26,f+2,W,f-10+g%2*8,W+26,f+4,W+30,f+28,W,f+38},3,2)end
for g=-1,1 do local W=c+g*50;h.shape({W-32,f-8,W-24,f-34,W+4,f-42,W+30,f-30,W+32,f-6,W,f+2},3,2)end
end
if i>0 then
if i==4 then for d=-4,4 do local W=c+d*24;h.path({W-5,f-13,W+5,f+13});h.path({W+5,f-13,W-5,f+13})end;h.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
h.shape(da(l,n),i==1 and 4 or i==4 and 2 or 1)h.shape(da(l+7,n+7),2);h.shape(da(l+16,n+15),4)else for d=0,11 do local B=c-118+d*21;h.path({B,f+ab(d*0.6)*2,B+11,f+ab(d*0.6+0.3)*2})end end
for j=-1,1,2 do h.path({c+j*30,f-104,c+j*80,f-98,c+j*128,f-80,c+j*164,f-50});h.path({c+j*150,f+70,c+j*176,f+40,c+j*186,f+8})end
h.shape(h.oval(c,f,208,122,26),2)for d=0,43 do local j=d/44*2*ap;local r=1.06+d%3*0.07;h.path({c+ad(j)*212,f+ab(j)*126,c+ad(j+0.04)*212*r,f+ab(j+0.04)*126*(r+0.03)})end
h.mark(h.oval(c,f,216,129,26))M.hatch(8,152,472,152,472,418,8,418,12);h.box(8,152,463,266)
end
end,
[19]=function(eg,aj,e,h,ce,er,C,b,K,eA,ad,A,eT,T,cr,eX,ap,D,ab)
return function(a,f)b.bar(f-4,e('˜ZÕÁ]'),a.blood,100);b.bar(f+26,e('˜ '),a.sleep,20)local J=b.oy
h.show('cut'..a.st..a.case,8,152,471,418,function()eX(a)end)b.oy=0
for d,i in ipairs(ce)do if a.v[d]>0 then
local c,t=240+i[1],284+i[2]for g=-20,20,2 do local u=D((1-(g/22)^2)^0.5*27);b.cut(c-u,t+g,u*2,2)end
for g=0,4 do b.g:polyline({c-25,t-7+g,c-8,t-3+g,c+6,t-1+g,c+25,t+5+g})end
for g=0,2 do b.g:polyline({c-4,t-2+g,c+4,t-11+g,c+12,t-15+g});b.g:polyline({c+4,t+2+g,c-3,t+10+g,c-10,t+13+g})end
if a.v[d]==1 then
for g=0,1 do local m={};for j=0,24 do m[#m+1]=D(c+ad(j*ap/12)*(29+g));m[#m+1]=D(t+ab(j*ap/12)*(22+g))end;b.g:polyline(m)end
for g=1,a.s[d]do local l=c+(g-(a.s[d]+1)/2)*15;b.cut(l-7,t+23,14,20);for r=0,7 do local u=r<5 and 2+r*2 or 14-r;b.ink(l-A(u/2),t+25+r*2,u,2)end end
elseif a.v[d]==2 then
for g=0,2 do b.line(c-12+g,t-26,c+5+g,t+10);b.line(c+12+g,t-26,c-5+g,t+10)end
for j=-1,1,2 do local m={};for r=0,8 do m[#m+1]=D(c+j*15+ad(r*0.7854)*7);m[#m+1]=D(t-32+ab(r*0.7854)*7)end;b.g:polyline(m)end
else for g=-2,2 do b.line(c+g*2-2,t-9,c+g*2+2,t+9)end end
if a.v[d]<3 then b.hit(c-34,t-30,68,62,K(function()aj.cut.tap(a,d)end),'vessel '..d)end
end end
b.oy=J
f=408
local s=eT(a)b.wrap((a.msg and a.msg..' 'or'')..(s>0 and e('–óB~ﬁ~MWZf')..s..'. 'or'')..e('˜y~Œ sVf')..eA(a)..'.',f,412,22,2)
local i=er[a.st+1]b.btn(8,462,464,66,a.st+1 ..e('  5. ')..C(i)..(a.st==2 and C(eg[a.case])or''),K(function()aj.cut.step(a)end))b.btn(8,536,228,60,e('˛˘ ¬∑ ')..a.drip,K(function()if a.drip>0 then a.drip=a.drip-1;a.blood=T(100,a.blood+20);a.msg=e('–©¡AKHVS.');cr(a)else b.err=e('˛S&˘ÕÁCN.')end end))
b.btn(244,536,228,60,e('–≠—Ñ ¬∑ ')..a.ether,K(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=T(20,a.sleep+5);a.blood=a.blood-4;a.msg=e('˝&CH]F“Û');cr(a)else b.err=e('–≠—Ñ›uZ[.')end end))
b.text(16,604,e('˛˘:  +20. –≠—Ñ:  +5 ,  -4.'),448,17)end
end,
[20]=function(e,cd,h,C,b,K,P,A,H,eY,D)
return function(a,f)b.text(16,f-4,e('¯: ')..a.n..e('  ')..a.last..e(' ¬∑  ')..a.bad..e('  3'),400,19)
h.show('piano',8,114,471,380,eY)local J=b.oy;b.oy=0
local Y=a.look and a.q or a.put;local s=a.look and a.n or#a.put
local aa,bZ
for d=1,s do
local c,t=54+(Y[d]-1)*93,152+A((d-1)*190/H(1,a.n-1))if aa then local z=H(1,((c-aa)^2+(t-bZ)^2)^0.5);local l,n=(c-aa)/z,(t-bZ)/z;for g=18,z-22,9 do b.line(aa+l*g,bZ+n*g,aa+l*(g+4),bZ+n*(g+4))end end
for g=-15,15 do local u=D((1-(g/16)^2)^0.5*16);b.ink(c-u,t+g,u*2,1)end
for g=-11,11 do local u=D((1-(g/12)^2)^0.5*12);b.cut(c-u,t+g,u*2,1)end
b.bold(c-15,t-12,tostring(d),30,20,true)aa,bZ=c,t
end
b.oy=J
f=362
for d=1,5 do local c=8+(d-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if d>1 and d~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,C(cd[d]),92,21,true)if not a.look then b.hit(c,f,92,178,K(function()local y=#a.put+1
if a.q[y]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=e('¯CfKC^LB')..y-1 ..e(' ¡ ')..C(cd[a.q[y]])..'.'
if a.bad>3 then P(0,e('¿ŸÌsJBOFtP suZG–òPŸÿD.'))end
return
end
a.put[y]=d;a.note=nil
if y==a.n then
if a.n==a.last then local j=a.bad+a.peek;P(j==0 and 3 or j<=2 and 2 or 1,j<=2 and e('¿”+RXBˇ¡PpMrrY^FB@ÒﬁCD«WQS.')or e('–úS~ﬁJBRCOG¯EJ.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,e('ıL]! –¢LI∆X@oÛ')end
end
end),e(' ')..d)end
end
b.text(16,546,a.note or a.look and e('ÏKMCKÈ*E^Lj.')or e('˜OﬂXf')..#a.put..e('  ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,e('ÏKZFOˆ'),K(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,e('¿~XNIˇ¡ O'),K(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[21]=function(cW,c_,E,cp)
return function(a,ba)
local cz,Y=c_(),{}local bz=c_()for d=1,ba+3 do local m=bz[d]for S=1,30 do
local w=E(6);if w>2 and E(2)==1 then w=E(2)end
local u={m,w,w<=2 and(m+E(5)-1)%6+1 or nil}local d8;for S,g in ipairs(Y)do if g[2]<=2 and g[3]==m and g[1]==u[3]then d8=true end end
if not d8 and cp(cz,u)then Y[#Y+1]=u;break end
end
end
a.w,a.n,a.seed=Y,0,E(900)for S=1,60 do a.at=c_();if cW(a.at,Y)<=#Y-3 then break end end
end
end,
[22]=function(aj,cN,e,C,b,K,cW,P,A,cp,H)
return function(a,f)b.text(16,f-4,e('˙'),90,18);b.text(110,f-4,e('¿LÃÈf')..a.n..e('  14'),220,18,true);b.text(340,f-4,e('˝'),88,18,true)f=f+28
for d=1,6 do
b.pause(3)local m=a.at[d];local c,t=8+(d-1)%3*156,f+A((d-1)/3)*162
local cI,ao=false,true
for S,u in ipairs(a.w)do if u[1]==m then cI=true;if not cp(a.at,u)then ao=false end end end
b.card(c,t,152,156);if a.pick==d then for g=2,5 do b.box(c+g,t+g,152-g*2,156-g*2)end end
b.Face.coarse=true;b.Face.who(c+30,t+12,0.951,{name='guest '..a.seed..' '..m,fem=m%2==0,age=20+(a.seed+m*37)%50,craftId=11},cI and(ao and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,t+124,140,26);b.bold(c+6,t+125,C(cN[m]),140,19,true)b.hit(c,t,152,156,K(function()aj.quiz.swap(a,d)end),'seat '..d)end
f=f+332
local eu={{': '},{'…^f'},{'  '},{'  '},{' '},{' '}}
for d,u in ipairs(a.w)do
local t=f+(d-1)*27;b.box(18,t+3,16,16);if cp(a.at,u)then b.ink(20,t+5,12,12)end
b.text(44,t,C(cN[u[1]])..': '..C(eu[u[2]])..(u[3]and C(cN[u[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,H(f,600),464,54,e('¿DI«“'),K(function()local al=#a.w-cW(a.at,a.w);P(al==1 and 1 or 0,al==1 and e('˙o‹·IÃILPJG˙DJŒCAVÁŒ.')or e('–ßL’rdBCLÃSAjFH.'))end))
end
end,
[23]=function(e,b,P)
return function(a,s)local d=a.on
if a.s[d]==a.a[d]then b.err=e('–≠X —ÑﬁC∆√G€LMC≈.');return end
a.s[d]=a.s[d]+s;a.left=a.left-1
local aJ=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=e('˜Ÿ^WZ]f—ÑﬁJFA—çwE].')elseif a.s[d]==a.a[d]then a.msg=e('–©¡! –®—ÑÎ√Û')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aJ=false end end
if aJ then P(a.left>=3 and 3 or a.left>=1 and 2 or 1,e('–©SÈFhAŸƒG˙Â.'));return end
if a.left<=0 then P(0,e('–óBÒˆ sANG˙Ì·JdI jFƒP*LÛ'));return end
if a.s[d]==a.a[d]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
end,
[24]=function(aj,e,R,h,C,b,K,ex,P,A,H,D)
return function(a,f)local s=#a.a;local u=A(400/s)b.text(16,f-4,e('–•~V ·J”f')..a.left,400,20)h.show('lock'..s,8,114,471,404,function()ex(s)end)
local J=b.oy;b.oy=0
for d=1,s do
local c=40+A((d-0.5)*u);local ao=a.s[d]==a.a[d]local eU=346-A(a.s[d]*110/(ao and a.a[d]or H(a.a[d]+1,10)))local X=eU-46
local m,c2={},false
for g=0,7 do local t=142+(X-144)*g/7;m[#m+1]=c+(c2 and 13 or-13);m[#m+1]=D(t);c2=not c2 end;b.g:polyline(m)
if ao then b.ink(c-15,X,30,360-X);b.cut(c-15,234,30,2)else b.cut(c-15,X,30,360-X);for g=0,1 do b.box(c-15+g,X+g,30-g*2,360-X-g*2)end;for g=X+8,352,8 do b.line(c+2,g,c+12,g)end end
if a.on==d and not ao then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,K(function()a.on=d end),'pin '..d)end
for g=0,1 do for c=24,452,12 do b.line(c,234+g,c+7,234+g)end end
b.oy=J
for d=1,s do local c=40+A((d-0.5)*u);if a.on==d then b.box(c-40,394,80,30)end;b.bold(c-42,398,aj.lock.word(a,d),84,18,true)end
b.wrap(a.msg or(R.has('eye')or R.s(6)>=7)and a.a[a.on]>a.s[a.on]and e('¿J˘rÓ ˆf·J”I')..(a.a[a.on]-a.s[a.on])..'.'or e('–ßLB∆p:WˆB=EK«I—Ñ.'),434,444,22,2)
for d,w in ipairs({{'–ß ¬∑ 1'},{'–† ¬∑ 2'},{'˜ ¬∑ 3'}})do b.btn(8+(d-1)*156,486,152,76,C(w),K(function()aj.lock.push(a,d)end))end
b.btn(8,572,464,56,e('–ë'),K(function()a.quit=1;P(0,e('–ójÈ ·J[*Aÿ¡ËU.'))end))
end
end,
[25]=function(e,a4,ev,E,P,H)
return function(a,d)if a.t[d]then return end
local z=ev(d,a.a);a.left=a.left-1
if z==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and e('–©¡! ˝pr¡P@≈ˆ DeÔG–òˇMC+ˆˇCp.')
if a.i>3 then a.open=1;a.left=H(1,a.left);a.msg=e('˝ÒIXÂdG–£ FKÌDe@J.')else a.a=(a.a+2+E(a4-5))%a4+1 end
return
end
a.t[d]=z==1 and 3 or z<=3 and 2 or z<=5 and 1 or 4
a.msg=({e('–ìFJVQ.'),e('˙¡ŸÿG–ì-wŸ.'),e('–óUM! ˜Vt ^.'),e('–¢.')})[a.t[d]]
if a.left<=0 then a.msg=nil;P(0,e('˜ePS*HÒMFw“LSE≈M@p.'))end
end
end,
[26]=function(h,a4,ad,A,ap,ab)
return function(df)local c,f=240,294
if df then
for d=6-df,5 do local l,n=176+d%3*62,372-A(d/3)*66;h.path({l-8,n-14,l+8,n-14});h.shape({l-22,n+20,l-26,n,l-14,n-20,l-8,n-28,l+8,n-28,l+14,n-20,l+26,n,l+22,n+20},d%2==0 and 3 or 2,1)end
h.lines(128,396,220,24,3);h.box(124,150,228,272)
h.ball(420,284,10,1,26);h.shape({360,128,452,150,452,424,360,444},4);h.box(112,138,252,296)else
h.ball(c,f,12,1);for d=0,3 do local l=d*ap/2+0.4;h.limb(c,f,5,c+ad(l)*46,f+ab(l)*46,4,2);end
h.ball(c,f,56,3);h.ball(c,f,62,2)for d=1,a4 do local l=(d-1)/a4*2*ap-ap/2;h.path({c+ad(l)*64,f+ab(l)*64,c+ad(l)*76,f+ab(l)*76})end
h.ball(c,f,80,2);h.ball(c,f,148,2)for d=0,3 do h.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not df then h.slope(36,124,408,340,9)end
h.box(36,124,408,340);h.box(28,116,424,354)end
end,
[27]=function(dt,aj,e,h,a4,b,K,ad,P,ap,D,ab,d9)
return function(a,f)local J=b.oy
if a.open then
b.bold(16,f-4,e('€ÃAVf')..a.bags..e('  ')..dt,400,20)
h.show('vault'..a.bags,8,114,471,472,function()d9(dt-a.bags)end)b.wrap(a.msg or e('˝Ey~BDeB~Vf')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,e('ı«IÈ„ ~V ·J”I')..a.left,K(aj.safe.take))
b.btn(8,594,464,60,e('–•QMF~'),K(function()P(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and e('˝ÒIsÂAByG–£H T@YEpJFw….')or e('˙ÂŸFKXSAAsÂŸG–≠À.'))end))
return
end
b.text(16,f-4,e('–ß ')..a.i..e('  3„rÈ ')..a.left,400,20)h.show('safe',8,114,471,472,function()d9()end)b.oy=0
for d=1,a4 do
local l=(d-1)/a4*2*ap-ap/2;local c,t=D(240+ad(l)*114),D(294+ab(l)*114)
local w=a.t[d]if w then
b.cut(c-17,t-15,34,30)if w==4 then b.ink(c-3,t-3,6,6)else for g=1,w do for j=0,1 do local m={};for r=-3,3 do m[#m+1]=D(c-12+ad(r*0.3)*(g*8+j));m[#m+1]=D(t+ab(r*0.3)*(g*8+j))end;b.g:polyline(m)end end;b.ink(c-14,t-2,4,4)end
else b.text(c-18,t-10,tostring(d*5),36,18,true)end
b.hit(c-21,t-21,42,42,K(function()aj.safe.listen(a,d)end),'mark '..d)end
b.oy=J
b.wrap(a.msg or e('¿ZÊMCEA≈M:RMC∆ˆCSUÛ'),462,444,24,2)b.btn(8,594,464,60,e('–£FKÌ'),K(function()a.quit=1;P(0,e('˜—Ñ ·J[*AU.'))end))
end
end,
[28]=function(e,C,dE,b,V,P,dl,dm,dn,cH)
return function(a,l,n)if V(l-a.x)+V(n-a.y)~=1 or cH(a,l,n)then return end
local S,bw,aN=dl(a)if bw==l and aN==n then b.err=e('–¢j DM oG–õC…YQ[.');return end
a.x,a.y,a.n=l,n,a.n+1
local ae=l*10+n;local d=a.g[ae]if d then a.g[ae]=nil;a.bag=a.bag+1;a.sum=a.sum+dE[d][2];b.err=e('ı T…Lf')..C(dE[d][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;P(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,e('˛YÈÁÎÒAÔFƒ*zLÚÒIjG€Ÿ.'));return end
dn(a);dm(a)
end
end,
[29]=function(M,h)
return function(d,B,q)local c,f=M.P(B,q,13)if d==1 then h.ball(c-2,f-4,1.4);h.ball(c+5,f-3,1.2);h.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif d==2 then h.lines(c-6,f-11,12,5,2);h.box(c-7,f-16,14,16);h.solid(c-8,f-18,16,2)elseif d==3 then h.path({c,f-11,c,f-16,c,f-11,c+4,f-10});h.ball(c,f-11,7,2);h.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)
else h.ball(c,f-6,2);h.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);h.box(c-12,f-9,24,9)end
M.flat(B-0.27,q-0.27,B+0.27,q+0.27,13,0);M.walls(B-0.27,q-0.27,B+0.27,q+0.27,0,13,{dark=3})end
end,
[30]=function(aj,M,e,dz,h,b,V,K,P,A,dl,e2,dm,dn,fa,cH)
return function(a,f)local e1,bw,aN,a6,a7=dl(a)b.text(16,f-4,e('ı T…ˇf')..a.bag..e(' ¬∑  ')..a.seen..e('  2'),410,18)
b.bold(16,f+20,a.blind>0 and e('–•o ˇNËuNF~Vf')..a.blind or e('–•  ')..({e('K¡@JÛ'),e('KDMÎ√Û'),e('¡!')})[a.nx],410,19)
local ae='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do ae=ae..','..d end
h.show('shop'..a.n..':'..#ae..ae:sub(1,22),4,134,475,492,function()local ak={}for n=1,6 do for l=1,6 do local ez=dz[a.m][n]:sub(l,l)local bT=l*10+n
if l==a.x and n==a.y then ak[#ak+1]={l+n+0.2,1,l,n}end
if l==bw and n==aN then ak[#ak+1]={l+n+0.1,2,l,n}end
if n<6 and ez=='#'then ak[#ak+1]={l+n,3,l,n}elseif a.g[bT]then ak[#ak+1]={l+n,4,l,n,a.g[bT]}end
end end
table.sort(ak,function(m,g)if m[1]~=g[1]then return m[1]>g[1]end;return m[3]>g[3]end)
for S,w in ipairs(ak)do
local B,q=w[3]-0.5,w[4]-0.5;local c,p=M.P(B,q,0)if w[2]==1 then h.man(c,p+5,50,{coat=1,hat='cap'})elseif w[2]==2 then h.man(c,p+5,54,{coat=2,legs=1,belt=true,face=(a6-a7)<0 and-1 or 1,back=a6+a7<0,arms={22,60,-14,46}})elseif w[2]==3 then
for g=0,2 do M.round(B-0.28+g*0.28,q-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
M.flat(B-0.44,q-0.4,B+0.44,q+0.4,34,0)for g=1,2 do M.line({B-0.44,q+0.4,g*11,B+0.44,q+0.4,g*11});for j=0,4 do local l,n=M.P(B-0.36+j*0.18,q+0.4,g*11);h.box(l-2,n-6-j%2*2,4,5+j%2*2)end end
M.walls(B-0.44,q-0.4,B+0.44,q+0.4,0,34,{dark=3})else fa(w[5],B,q)end
end
for d in pairs(e1)do e2(A(d/10)-1,d%10-1)end
local z=dz[a.m][6]:find('D');M.line({z-0.85,5.15,0,z-0.15,5.15,0,z-0.15,5.85,0,z-0.85,5.85,0,z-0.85,5.15,0});for g=1,4 do M.line({z-0.85+g*0.14,5.2,0,z-0.85+g*0.14,5.8,0})end
M.line({z-1,5,0,z-1,6,0,z,6,0,z,5,0})for g=0,2 do local l,n=M.P(1+g*1.8,0,26);local j,o=M.P(2.2+g*1.8,0,26);for r=0,4 do local i,t=l+(j-l)*(r+0.5)/5,n+(o-n)*(r+0.5)/5;h.box(i-3,t-9-r%2*3,6,9+r%2*3)end;h.path({l,n,j,o});h.path({l,n+2,j,o+2})end
for g=0,1 do local l,n=M.P(0,1+g*2.2,20);local j,o=M.P(0,2.3+g*2.2,20);h.path({l,n,j,o,j,o-30,l,n-30,l,n,(l+j)/2,(n+o)/2,(l+j)/2,(n+o)/2-30});h.path({l,n-15,j,o-15})end
h.board(6,5,62)end,{38,23,240,206})local J=b.oy;b.oy=0
for d=1,4 do local l,n=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not cH(a,l,n)then local c,t=240+(l-n)*38,206+(l+n-1)*23;b.hit(c-37,t-22,74,44,function(m,g)if m then local i,w=(m-240)/38,(g-206)/23;local j,o=A((i+w)/2)+1,A((w-i)/2)+1;if V(j-a.x)+V(o-a.y)==1 and not cH(a,j,o)then l,n=j,o end end
K(function()aj.shelf.go(a,l,n)end)()
end,l..':'..n);if not(l==bw and n==aN)then b.g:polyline({c-30,t,c,t-18,c+30,t,c,t+18,c-30,t})end end
end
b.oy=J
b.text(16,480,e('–†^jAKTs]FÀBÊﬂ‘.'),448,17)b.btn(8,506,228,62,e('–ñ'),K(function()a.n=a.n+1;dn(a);dm(a)end))
b.btn(244,506,228,62,e('–ëH÷uN„ ')..a.coin,K(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=e('–úuNBKQZdIK*ZÿG–•or¡ ¡WQ.')else b.err=e('–úuNÕÁCN.')end end))
b.btn(8,576,464,56,e('ıL‘I¡q'),K(function()a.quit=1;P(0,e('€PLÔA¡ÎKAAÀZA.'))end))end
end,
[31]=function(ca,b,ad,ap,D,ab)
return function(c,f,d,r)local J=b.oy
if d>=6 then local u,k=D(r*1.5),D(r*0.85);b.cut(c-u,f-k,u*2,k*2);b.box(c-u,f-k,u*2,k*2);b.box(c-u+4,f-k+4,u*2-8,k*2-8)
if r>16 then for j=-1,1,2 do for g=0,5 do b.line(c+j*(u-8)-3,f-k+10+g*4,c+j*(u-8)+3,f-k+8+g*4)end end end
b.bold(c-u,f-(r>16 and 13 or 9),ca[d][1],u*2,r>16 and 22 or 15,true);return end
for g=0,1 do local m={};for l=0,20 do m[#m+1]=D(c+ad(l*0.31416)*(r-g));m[#m+1]=D(f+ab(l*0.31416)*(r-g)+J)end;b.g:polyline(m)end
if r>16 then
local m={};for l=0,35 do local j=l*ap/18*1;local i=l%2==0 and r-4 or r-1;m[#m+1]=D(c+ad(j)*i);m[#m+1]=D(f+ab(j)*i+J)end;b.g:polyline(m)end
b.bold(c-r,f-(r>16 and 12 or 8),ca[d][1],r*2,r>16 and 21 or 15,true)end
end,
[32]=function(ca,ar,e,h,C,b,K,dM,eB,A)
return function(a,f)local eh={1,5,10,25,50,100,200}local function dc(s)return'$'..s//100 ..'.'..(s%100<10 and'0'or'')..s%100 end
local g=a.q[a.i];local ai,s=0,#a.put
for S,d in ipairs(a.put)do ai=ai+eh[d]end
h.show('till',8,92,471,362,eB)local J=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,C(ar.BUYER[g[3]]),224,17)b.text(146,130,e('–¶ ')..dc(g[1]),220,21);b.text(146,158,e('˝ ')..dc(g[2]),220,21)
b.text(16,254,e('¯  ')..dc(ai),330,19)for d,y in ipairs(a.put)do dM(30+(d-1)%14*32,304,y,y>=6 and 11 or 10+y)end
b.oy=J
f=352
for d=1,7 do local c,t=8+(d-1)%4*117,f+A((d-1)/4)*88;dM(c+56,t+40,d,d>=6 and 34 or 25+d*3);b.hit(c,t,112,82,K(function()if#a.put<14 then a.put[#a.put+1]=d end end),ca[d][1]..(d<6 and e(' ˘')or''))end
b.btn(359,f+92,113,74,e('–£'),K(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,e('˙»Í'),K(function()ar.change(a,ai,s)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,e('¿ÀQSI')..a.i..e('  3'),448,17,true)end
end
end,
[33]=function(h,A,D)
return function(c,f,i,d,r)local x=i/2;local W,p=c+x,f+i-10
if d==1 then for g=0,4 do h.tree(D(W+({-18,14,-2,-26,26})[g+1]*i/84),D(p-({0,3,14,22,26})[g+1]*i/84),D((34+(r+g)%3*4)*i/84),(r+g)%3>0)end
elseif d==2 then h.tree(D(c+i*0.82),D(f+i*0.62),D(i*0.3));h.water(W,f+x+4,i*0.38,i*0.24)
elseif d==3 then h.house(W-i*0.06,p,i*0.42);if r%2==0 then h.tree(D(c+i*0.86),D(p),D(i*0.34))end;if i>70 then h.house(W+i*0.08,p-i*0.36,i*0.3)end
elseif d==4 then h.hill(W-8,p,i*0.34,i*0.3);h.hill(W+i*0.14,p-i*0.22,i*0.28,i*0.26)
elseif d==5 then for g=0,5 do h.wheat(c+i*(0.22+g%3*0.28),f+i*(0.46+A(g/3)*0.42))end
else for g=0,2 do local l,n=c+i*(0.25+g*0.24),f+i*(0.4+(g+r)%3*0.2);h.path({l-6,n,l-3,n-7,l,n,l+3,n-8,l+6,n})end end
end
end,
[34]=function(ar,cc,e,h,b,K,E,A,eN)
return function(a,f)local i=A(460/a.w);local aq,X=240-A(i*a.w/2),118
local fb=a.gig==nil and cc.current and(cc.current.roleId==61 or cc.current.roleId==62 or cc.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+E(50)b.text(16,f-4,e('¿H ·J”f')..a.left,410,20)h.show('seek'..a.w..':'..a.seed,4,X-2,475,X+a.w*i+2,function()
for n=a.w,1,-1 do for l=1,a.w do local r=(l*11+n*17+l*n*5+a.seed)%12
local d=fb and(r<7 and 3 or r<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[r+1]eN(aq+(l-1)*i,X+(n-1)*i,i,d,r)end end
for d=0,a.w do for g=0,a.w*4-1 do h.path({aq+d*i,X+g*i/4+3,aq+d*i,X+g*i/4+11});h.path({aq+g*i/4+3,X+d*i,aq+g*i/4+11,X+d*i})end end
end)local J=b.oy;b.oy=0
for n=1,a.w do for l=1,a.w do
local c,t=aq+(l-1)*i,X+(n-1)*i;local d=l*10+n;local q=a.t[d]if q then local x=c+A(i/2);local k=t+A(i/2)-24;b.cut(x-22,k-4,44,52);b.box(x-20,k,40,34);b.box(x-18,k+2,36,30);b.ink(x-2,k+34,4,14);b.bold(x-20,k+5,tostring(q),40,23,true)
else b.hit(c,t,i,i,K(function()ar.dig(a,l,n)end),l..':'..n)end
end end
b.oy=J
local O=X-18+a.w*i+12
b.wrap(a.n==0 and e('¯MCŸCWL+of XTN[ÕÁÛ')or e('–ßpE∆ŸfDÁEV@E=~.'),O,444,22,2)
end
end,
[35]=function(an,af)
return function(j)local g,aJ,d={{j.x,j.y,j.t,j.up or 0,0}},{},1
while g[d]do
local i=g[d];d=d+1
for z=1,6 do
local c,f,B=i[1]+({1,-1,0,0,0,0})[z],i[2]+({0,0,1,-1,0,0})[z],0
if z==6 then B=i[4]+1 end
if c>=1 and c<=af and f>=1 and f<=af and(z<6 or c==j.gx and f==1)and i[3]+1<=30 then
if B==2 then return i[5]+1 end
local ae=((i[3]+1)*100+c*10+f)*2+B
if not aJ[ae]and not an.seen(j,c,f,i[3]+1)then aJ[ae]=true;g[#g+1]={c,f,i[3]+1,B,i[5]+1}end
end
end
end
end
end,
[36]=function(N,an,e,af,b,V)
return function(c,f,cV)local j=b.Prison.e
if not j or j.over then return false end
if not cV and(V(c-j.x)+V(f-j.y)>1 or c<1 or c>af or f<1 or f>af)then return false end
if cV and not(j.x==j.gx and j.y==1)then b.err=e('˜=JByLMÃIEÒ¡A DU.');return false end
return N.tx(function()local eP=an.guard(j,j.t)
local bw,aN=j.x,j.y
j.t=j.t+1;j.x,j.y=c,f;j.say=nil
if cV then j.up=(j.up or 0)+1 else j.up=nil end
if j.up==2 then j.over,j.win=true,true;j.say=e('˛Yˆ*HYÈBB∆j«I≈TG¿E DeÔ*EhAﬁo^.');return true end
local i=an.seen(j,c,f,j.t)local p=an.guard(j,j.t)if aN==j.gr and f==aN and c==eP and p==bw then i=3 end
if i then
if j.left>0 then j.left=j.left-1;j.up=nil;j.say=i==3 and e('–ßdVh·◊VZ[FpJ[qÔG¿HÃGıehORC‰Ã¡.')or e('–õ*H¡*EjG€ DÚDY^FAjrÒZGıehORCKÒ«.')
else j.over=true;j.say=i==3 and e('˚˛ByJp?¸ –ßdVhViZrADU].')or e('–õ ·◊VZ[FÒÔ[qÁC…~ZGÏƒBU.')end
elseif j.t>=30 then j.over=true;j.say=e('¯EKLSFÍZ›YÈYÎK—ä¡Gıd*LÃMÚK+AÿO.')end
return true
end)end
end,
[37]=function(an,M,af,h,V)
return function(j)local ak={}local eO,eQ,eL=an.guard(j,j.t)for f=1,af do for c=1,af do
if c==j.x and f==j.y and not(j.over and j.win)then ak[#ak+1]={c+f+0.2,1,c,f}end
if c==eO and f==eQ then ak[#ak+1]={c+f+0.1,2,c,f}end
if j.box[c*10+f]then ak[#ak+1]={c+f+(0.3),3,c,f}end
end end
table.sort(ak,function(m,g)if m[1]~=g[1]then return m[1]>g[1]end;return m[3]>g[3]end)for S,w in ipairs(ak)do
local B,q=w[3]-0.5,w[4]-0.5;local c,p=M.P(B,q,0)if w[2]==1 then h.man(c,p-(j.up==1 and 26 or-4)-(j.box[w[3]*10+w[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=j.up and{8,100,-8,92}or nil})
elseif w[2]==2 then local z=eL;h.man(c,p+4,48,{coat=1,hat='helm',face=z,belt=true,arms={14,60,-14,46},hold=function(_,Q)h.limb(_(16*z),Q(48),1,_(20*z),Q(104),0.7,1)end})else M.line({B-0.1,q+0.42,0,B-0.1,q+0.42,15});M.flat(B-0.42,q+0.02,B+0.2,q+0.42,15,0);M.walls(B-0.42,q+0.02,B+0.2,q+0.42,0,15,{dark=3});M.flat(B+0.06,q-0.3,B+0.42,q+0.02,22,0);M.walls(B+0.06,q-0.3,B+0.42,q+0.02,0,22,{dark=3})end
end
local U={}for d=1,2 do local l,n=an.light(j,d,j.t);U[d]={l,n}end
local function bL(c,f)for d=1,2 do if V(U[d][1]-c)+V(U[d][2]-f)<=1 then return true end end end
for f=1,af do for c=1,af do if bL(c,f)then for g=0,1 do local z=0.03+g*0.04
if not bL(c+1,f)then M.line({c-z,f-1,0,c-z,f,0})end;if not bL(c-1,f)then M.line({c-1+z,f-1,0,c-1+z,f,0})end
if not bL(c,f+1)then M.line({c-1,f-z,0,c,f-z,0})end;if not bL(c,f-1)then M.line({c-1,f-1+z,0,c,f-1+z,0})end
end end end end
for f=1,af do for c=1,af do
local dW=false;for d=1,2 do if V(U[d][1]-c)+V(U[d][2]-f)<=1 then dW=true end end
if not dW then for g=0,3 do local w=g/4+0.1;M.line({c-1+w,f-1,0,c-1+w,f,0})end end
end end
local b_,b0=M.P(j.gx-0.5,0,0);for g=-1,1 do h.path({b_+g,b0,b_+g+2,b0-30,b_+g,b0-64})end;for g=1,5 do h.path({b_-3,b0-g*10,b_+5,b0-g*10-2})end
local bl,bm=M.P(0,0,0)h.ball(bl,bm-84,5,2);h.box(bl-16,bm-92,32,20);h.shape({bl-24,bm-92,bl,bm-112,bl+24,bm-92},4);h.lines(bl-12,bm-72,24,80,4);h.box(bl-12,bm-72,24,78)
for d=0,27 do for i=1,2 do local w=d/4;local c,f=M.P(i==1 and w or 0,i==1 and 0 or w,56);h.path({c-3,f-6,c+3,f-1});h.path({c+3,f-6,c-3,f-1})end end
for i=1,2 do for t=1,5 do M.line(i==1 and{0,0,t*9,af,0,t*9}or{0,0,t*9,0,af,t*9});for d=0,13 do local w=(d+t%2*0.5)/2;M.line(i==1 and{w,0,t*9-9,w,0,t*9}or{0,w,t*9-9,0,w,t*9})end end end
h.board(af,af,56)end
end,
[38]=function(an,aC,aS,e,af,dA,dB,h,bH,b,cK)
return function()local j=b.Prison.e
if not j then b.screen='prison';return end
if not j.over and bH.gate('escape')then return end
b.header(e('–¢ˆtŒ@i'),j.over and(j.win and e('')or e(''))or e('EONB~Vf').. 30-j.t)
h.show('yard'..j.t..':'..j.x..j.y..j.o[1]..j.o[2]..j.gx..(j.up or 0)..(j.over and 1 or 0),8,88,471,486,function()cK(j)end,{aC,aS,dA,dB})if b.dry then return end
if not j.over then
local J=b.oy;b.oy=0
local function O(c,f)return dA+(c-f)*aC,dB+(c+f-1)*aS end
for n=1,af do for l=1,af do if an.seen(j,l,n,j.t+1)then local c,f=O(l,n);for g=0,1 do b.line(c-9,f-5+g,c+9,f+5+g);b.line(c+9,f-5+g,c-9,f+5+g)end end end end
for d=1,4 do local B,q=j.x+({1,-1,0,0})[d],j.y+({0,0,1,-1})[d]if B>=1 and B<=af and q>=1 and q<=af then local c,f=O(B,q);for g=0,1 do b.g:polyline({c-24+g,f,c,f-14+g,c+24-g,f,c,f+14-g,c-24+g,f})end;b.hit(c-31,f-18,62,36,function()an.go(B,q)end,B..':'..q)end end
b.oy=J
end
if j.over then b.wrap(j.say,470,444,28,4);b.btn(8,620,464,70,j.win and e('–ë  ')or e('–† '),function()b.Prison.escaped(j.win)end);return end
b.wrap(j.say or j.x==j.gx and j.y==1 and e('ıL¡Ì ≈TG˝B~B∆DUFÃARCz¡ OÛ')or e('–†^fÀBÊﬂ‘G˛√fjPdﬁ«Î+ˆˇt ~.'),478,410,22,3)
bH.mark('escape',440,478)b.btn(8,560,464,64,e('¿L»~'),function()an.go(j.x,j.y)end)b.btn(8,632,464,64,(j.up==1 and e('–ïˇ¡ !')or e('–õ’I∆DU')),function()an.go(j.x,j.y,true)end)
end
end,
[39]=function(h)
return function(as)h.show('hall'..as,8,172,471,432,function()if as~=2 then
for j=-1,1,2 do local c=240+j*222;h.solid(c-9,206,18,12);for d=0,2 do h.box(c-12,224+d*40,24,16)end;h.lines(c-6,218,12,190,3);h.box(c-6,216,12,194)end
for d=0,2 do local f=230+d*40;h.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},d==1 and 2 or 1)end
end
h.solid(8,410,464,4);for d=0,15 do h.path({8+d*31,432,60+d*24,414})end
local el={'cap','bowler',false,'scarf','cap',false,'top'}for aH=0,1 do for d=0,8-aH%2 do
local c,t=24+d*54+aH%2*27,412-aH*44;local s=d*5+aH*3
h.man(c,t,128,{coat=s%3==0 and 4 or s%3==1 and 2 or 3,legs=2,hat=el[s%7+1]or nil,fem=s%7==3,face=c<240 and 1 or-1,arms=s%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for j=-1,1 do local c=240+j*150;h.ball(c,194,6,2);h.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for d=-2,2 do h.path({c+d*10,200,c+d*17,216})end end
h.mark({8,172,471,172,471,180,8,180})end)end
end,
[40]=function(bC,E)
return function(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local z;repeat z=E(#bC)until z~=a.last;a.last=z
local u=2+E(#bC[z]-2);a.doc,a.wr,a.bad=z,u,bC[z][u][1]
elseif d==2 then
a.num,a.put={},{}local aO={}for g=1,6 do local s=1+E(a.lv==1 and 3 or 4);a.num[g]=s;for S=1,s do aO[#aO+1]=g end end
while#aO>24 do local g=aO[#aO];if a.num[g]>1 then a.num[g]=a.num[g]-1 end;aO[#aO]=nil end
if a.lv==1 then a.put=aO else while#aO>0 do a.put[#a.put+1]=table.remove(aO,E(#aO))end end
a.bad=E(6);a.off=a.num[a.bad]<=1 and 1 or E(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=E(2),E(5),E(6)end
end
end,
[41]=function(h)
return function(d,c,p)
if d==1 then h.path({c-13,p-9,c+13,p-9});h.path({c-13,p-25,c+13,p-25});h.shape({c-10,p,c-14,p-10,c-14,p-24,c-10,p-34,c+10,p-34,c+14,p-24,c+14,p-10,c+10,p},3)elseif d==2 then h.path({c-15,p-15,c+15,p-15});h.path({c-15,p-2,c+15,p-28});h.box(c-16,p-30,32,30)
elseif d==3 then h.shape({c-5,p-27,c-9,p-35,c,p-31,c+9,p-35,c+5,p-27},2);h.path({c-6,p-26,c+6,p-26});h.shape({c-15,p,c-16,p-14,c-5,p-27,c+5,p-27,c+16,p-14,c+15,p},4,1)elseif d==4 then h.solid(c-3,p-39,6,5);h.box(c-6,p-17,12,10);h.shape({c-10,p,c-11,p-20,c-4,p-27,c-4,p-35,c+4,p-35,c+4,p-27,c+11,p-20,c+10,p},3)
elseif d==5 then h.path({c,p-18,c,p-26,c,p-18,c+6,p-16});h.ball(c,p-18,12,2);h.ball(c-8,p-33,4);h.ball(c+8,p-33,4);h.ball(c,p-18,15,3);h.shape({c-12,p,c-8,p-7,c+8,p-7,c+12,p},1)else h.solid(c-10,p-12,20,4);h.shape({c-10,p-4,c-9,p-25,c+9,p-25,c+10,p-4},3);h.ball(c,p-4,18,2,4)end
end
end,
[42]=function(h)
return function(c,f,u,k,cw,aE)local p=f+k-22;local x=c+u/2
if cw==1 then
local _=x-4
if aE~=1 then h.path({_-50,p-26,_-50,p-52,_-34,p-46,_-50,p-41})else h.path({_-50,p-26,_-50,p-52})end
for d=0,aE==2 and 2 or 3 do h.ball(_-30+d*18,p-10,4,2)end
h.shape({_-60,p-22,_+58,p-22,_+46,p,_-46,p},4)
h.solid(_-4,p-56,14,5);if aE==3 then h.solid(_+18,p-52,12,5);h.box(_+18,p-52,12,18)end
h.box(_-4,p-56,14,22)h.lines(_-30,p-34,62,12,4);h.box(_-32,p-34,66,12)local i=aE==4 and-1 or 1
for d=0,2 do h.ball(_+4+i*(8+d*16),p-64-d*4,6+d*2,2,5+d)end
for d=0,aE==5 and 1 or 2 do local m={};for g=0,14 do m[#m+1]=c+14+g*(u-28)/14;m[#m+1]=p+4+d*5+(g%2)*3 end;h.path(m)end
else
local _=x+10
if aE~=1 then h.box(_+12,p-60,8,16)end
h.shape({_-34,p-38,_,p-62,_+34,p-38},4)for d=0,aE==2 and 1 or 2 do h.solid(_-22+d*17,p-30,9,12)end
h.box(_-28,p-38,56,34)h.path({x-60,p-4,x-60,p-18});if aE==3 then h.shape({x-74,p-16,x-60,p-48,x-46,p-16},3)else h.ball(x-60,p-30,15,3)end
h.shape(h.soft({c+8,f+k-12,c+30,p-6,x,p-10,c+u-30,p-4,c+u-8,f+k-12}),2)local l,n=c+u-36,f+30
h.ball(l,n,8,2);for d=0,aE==4 and 6 or 7 do local j=d*math.pi/4;h.path({l+math.cos(j)*12,n+math.sin(j)*12,l+math.cos(j)*19,n+math.sin(j)*19})end
for d=0,aE==5 and 0 or 1 do local B,q=c+30+d*26,f+26+d*10;h.path({B-8,q-4,B-4,q-7,B,q,B+4,q-7,B+8,q-4})end
end
h.path({c+7,f+7,c+u-7,f+7,c+u-7,f+k-7,c+7,f+k-7,c+7,f+7})local m={};local function ck(aB,bd,aQ,bA,s)for d=0,s-1 do for g=0,1 do local w=(d+g/2)/s;local J=g==0 and 0 or 3;m[#m+1]=aB+(aQ-aB)*w+(bd==bA and 0 or(aB>x and-J or J));m[#m+1]=bd+(bA-bd)*w+(aB==aQ and 0 or(bd>f+k/2 and-J or J))end end end
ck(c,f,c+u,f,18);ck(c+u,f,c+u,f+k,11);h.path(m);local j={m[#m-1],m[#m]};m={}ck(c+u,f+k,c,f+k,18);ck(c,f+k,c,f,11);m[#m+1]=c;m[#m+1]=f;h.path(m)end
end,
[43]=function(bC,ek,e,h,C,b,cQ,A,aU,e6)
return function(a,f)local d=a.kind[a.i]b.text(16,f-4,e('˜ ')..a.i..e('  3„*HV ')..a.miss..e('  2'),410,19)
local J=b.oy
if d==1 then
local z=bC[a.doc];b.oy=0
h.show('desk',8,122,471,640,function()h.shape({36,118,36,142,44,146,50,140,50,124},2)h.shape({440,126,440,158,468,158},4);h.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,C(z[1]),370,23);b.line(28,172,452,172)
for g=1,6 do local aR=176+(g-1)*75
b.text(26,aR+12,g..'.',30,20);b.wrapAt(C(g==a.bad and z[a.wr][2]or z[2][g]),60,aR+12,392,26,2)if g<6 then b.line(28,aR+74,452,aR+74)end
b.hit(12,aR,456,74,cQ(a,g),'line')end
elseif d==2 then
b.text(16,f+18,e('˜ÒCKAR‡].'),410,18)
b.oy=0
local ae='store';for S,q in ipairs(a.put)do ae=ae..q end
h.show(ae,8,134,471,400,function()for r=0,2 do local p=208+r*84
for g=1,8 do local q=a.put[r*8+g];if q then aU(q,54+(g-1)*53,p)end end
h.lines(20,p,440,7,3);h.box(20,p,440,7)end
for j=0,1 do h.box(12+j*446,140,10,256)end
h.slope(22,142,436,250,34)end)for g=1,6 do local c,t=8+(g-1)%2*236,412+A((g-1)/2)*76
b.box(c,t,228,70);b.text(c+12,t+24,C(ek[g]),130,21);b.bold(c+150,t+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)b.hit(c,t,228,70,cQ(a,g),'line')
end
else
b.text(16,f+18,e('¿«I=Dˇq~∆KSTG˛T?'),410,18)b.oy=0
h.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do e6(12+(g-1)%2*232,142+A((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do b.hit(12+(g-1)%2*232,142+A((g-1)/2)*160,222,146,cQ(a,g),'line')end
end
b.oy=J
end
end,
[44]=function(ar,e,h,C,b,et,dF,V,K,ac,P,A,T,eb)
return function(a,f)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local cu,ai=a.need[a.i],0
for d,u in ipairs(a.w)do ai=ai+(a.r[d]and u or 0)-(a.l[d]and u or 0)end
b.bold(16,f-6,e('¿ ')..a.i..e('  3: ')..C(ar.DRUG[a.drug[a.i]])..', '..cu..e(' '),410,22)local z=ai-cu;local bb=z==0 and 0 or ac(z*2,-24,24);if z~=0 and V(bb)<6 then bb=z>0 and 6 or-6 end
local J=b.oy;b.oy=0
local ae,cB='scale'..bb..':'..cu,{}local function cv(i)return i<0 and 112 or 368,298+i*bb end
for i=-1,1,2 do
local c,p=cv(i);local b2=i<0 and a.l or a.r;local O=c-(i<0 and 26 or 74)for d=1,#a.w do if b2[d]then ae=ae..(i<0 and'l'or'r')..d;cB[#cB+1]={O+dF[d]/2,p,d};O=O+dF[d]+3 end end
end
h.show(ae,8,122,471,432,function()for S,w in ipairs(cB)do eb(w[1],w[2],w[3],1)end
do local c,p=cv(-1);local k=14+T(cu,40)*0.5;for g=0,6 do h.path({c-72+g*6,p-3-g%3*3,c-71+g*6,p-3-g%3*3})end;h.shape(h.soft({c-80,p,c-62,p-k*0.7,c-54,p-k,c-46,p-k*0.8,c-30,p}),2)end
for i=-1,1,2 do local c,p=cv(i)h.shape({c-88,p,c+88,p,c+88,p+4,c-88,p+4},2)h.shape(h.soft({c-84,p+4,c+84,p+4,c+50,p+24,c-50,p+24}),3)h.ball(c,p+25,5)end
h.path({240,168,240-bb*1.1,246});h.ball(240,168,9,2);h.ball(240,168,14,3)for g=-4,4 do local j=g*0.1;h.path({240+math.sin(j)*82,168+math.cos(j)*82,240+math.sin(j)*(g==0 and 98 or 91),168+math.cos(j)*(g==0 and 98 or 91)})end
for i=-1,1,2 do local c,p=cv(i);local aZ=168+i*bb
h.ball(c,aZ,6,2)h.shape({240,160,240+i*60,160+i*bb*0.45,c,aZ-4,c,aZ+4,240+i*60,174+i*bb*0.45,240,178},3)for g=-1,1 do local dO=c+g*80;local s=10;for j=0,s-1,2 do h.path({c+(dO-c)*j/s,aZ+6+(p-aZ-6)*j/s,c+(dO-c)*(j+1.2)/s,aZ+6+(p-aZ-6)*(j+1.2)/s})end end
end
h.ball(240,148,7);h.shape({234,160,246,160,249,372,231,372},3);h.box(224,366,32,8);h.box(216,374,48,8)h.ball(240,402,4);h.box(196,390,88,24);h.lines(168,382,144,40,4);h.box(166,382,148,40)h.limb(66,352,4,88,388,6,2);h.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local c=366+g*34;h.solid(c-5,360+g%2*8,10,6);h.box(c-9,392,18,14);h.shape({c-13,422,c-13,382+g%2*6,c-5,374+g%2*6,c-5,366+g%2*8,c+5,366+g%2*8,c+5,374+g%2*6,c+13,382+g%2*6,c+13,422},g==1 and 4 or 3)end
h.lines(8,422,463,8,3);h.path({8,422,471,422})
end)for S,w in ipairs(cB)do local d=w[3];b.bold(w[1]-20,w[2]-et[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
b.text(8,436,z==0 and e('ıÃ jLAH].')or z<0 and e('–õ ÙBSÛ')or e('¿O ÙBSÛ'),464,19,true)
local s=#a.w;local az=A(224/s)h.show('weights'..s,8,486,471,560,function()for i=0,1 do for d=1,s do eb(8+i*236+(d-0.5)*az,552,d,1.15)end end end)for i=0,1 do local b2=i==0 and a.l or a.r;local aq=8+i*236
b.text(aq,462,i==0 and e('˛rHÀ')or e('¯'),228,17,true)
for d,u in ipairs(a.w)do local c=aq+(d-1)*az+2
if b2[d]then b.cut(c,486,az-4,70);b.text(c,512,e(' '),az-4,13,true)end
b.box(c,484,az-4,108);b.bold(c,562,u..e(' '),az-4,19,true)b.hit(c,484,az-4,108,K(function()b2[d]=not b2[d]end),(i==0 and'left 'or'right ')..d)
end
end
b.btn(8,604,464,62,e('ı» DÀ'),K(function()a.miss=a.miss+V(z);a.i=a.i+1;for d=1,s do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then P(3,e('¿eÈPSÕSFHŒhAihHﬂ=DÁF=ÁE=p].'))
elseif a.miss<=2 then P(2,e('–ß‘-‘I…E˘G–ëÁ]PeSÙ‘-‘IKÛ'))elseif a.miss<=7 then P(1,e('¿z”I=»—çw˚ˆˇ¸.'))
else P(0,e('¿eÈPÔP DG–ëHRNFQEÁ]RCS œEƒM.'))end
end
end))b.oy=J
end
end,
[45]=function(ar,aC,aS,M,e,h,b,V,K,P,A)
return function(a,f)
local a8=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,e('¿ ')..#a.p..e('  ')..a.all..e('„ VRs ')..a.back,410,18)local cf,cg=240+(a.h-a.w)*A(aC/2),176
local cC={};for d,y in ipairs(a.p)do cC[y]=d end
local bS=a.p[#a.p]local ae=(a8 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function bc(y)return(y-1)%a.w,A((y-1)/a.w)end
h.show(ae,4,116,475,520,function()local ay={};for y=1,a.w*a.h do ay[y]=y end
table.sort(ay,function(l,n)local B,q=bc(l);local i,w=bc(n);if B+q~=i+w then return B+q>i+w end;return l>n end)
for S,y in ipairs(ay)do
local B,q=bc(y);local c,p=M.P(B+0.5,q+0.5,0);local r=(B*7+q*13+a.best[1])%11
if y==bS then h.man(c,p+8,56,{coat=1,hat=a8 and'bowler'or'cap',legs=2})elseif a.free[y]==1 and not cC[y]then
if a8 then for l=2,0,-1 do for n=2,0,-1 do local i,w=M.P(B+0.2+l*0.3,q+0.2+n*0.3,0);h.wheat(i,w+4)end end
else h.path({c-4,p-23,c+4,p-23});h.shape({c-8,p-14,c-8,p-27,c-4,p-31,c+4,p-31,c+8,p-27,c+8,p-14},3);h.solid(c-1,p-14,3,14)end
elseif a.free[y]==0 then
if not a8 and r%4~=3 then
local t=24+r%3*9
if r%2==0 then M.gable(B+0.14,q+0.14,B+0.86,q+0.86,t,18,r%4==0 and'v'or'u')else M.hip(B+0.14,q+0.14,B+0.86,q+0.86,t,16)end
M.walls(B+0.14,q+0.14,B+0.86,q+0.86,0,t,{nl=3,nr=0,fl=t>30 and 2 or 1,w=3,dark=3})elseif r%3==0 then
for g=0,2 do local i,w=M.P(B+0.2+g*0.1,q+0.86-g*0.04,0);h.path({i-2,w,i-3,w-10,i,w,i+2,w-12})end
h.water(c,p,aC*0.62,aS*0.6)else for S,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do M.tree(B+g[1],q+g[2],g[3]+r%3*3,(r+g[3])%4~=0)end end
end
end
for d,y in ipairs(a.p)do
local B,q=bc(y);B,q=B+0.5,q+0.5
local l,n=a.p[d-1],a.p[d+1];local bh,bs,bi,bt
if l then local i,w=bc(l);bh,bs=B-0.5-i,q-0.5-w end
if n then local i,w=bc(n);bi,bt=i-B+0.5,w-q+0.5 end
if not bh then bh,bs=bi or 1,bt or 0 end;if not bi then bi,bt=bh,bs end
for g=-2,2 do if a8 or V(g)==2 then
local w=g*(a8 and 0.18 or 0.12);local d0,dX,cs,dY=-bs*w,bh*w,-bt*w,bi*w
local cG=bh~=bi or bs~=bt
M.line({B+d0-bh*(l and 0.5 or 0.1),q+dX-bs*(l and 0.5 or 0.1),0,B+d0+(cG and cs or 0),q+dX+(cG and dY or 0),0,B+cs+bi*(n and 0.5 or 0.1),q+dY+bt*(n and 0.5 or 0.1),0})
end end
if not a8 then M.line({B-0.08,q,0,B+0.08,q,0})end
end
for d=0,a.w do for g=0,a.h*3-1 do M.line({d,g/3+0.08,0,d,g/3+0.25,0})end end
for d=0,a.h do for g=0,a.w*3-1 do M.line({g/3+0.08,d,0,g/3+0.25,d,0})end end
M.line({0,a.h,0,0,0,0,a.w,0,0})M.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aC,aS,cf,cg})local J=b.oy;b.oy=0
local function dR(y)return K(function()ar.pass(a,y,cC,a8)end)end
b.hit(cf-a.h*aC,cg,(a.w+a.h)*aC,(a.w+a.h)*aS,function(c,t)if not c then return end
local m,g=(c-cf)/aC,(t-cg)/aS;local l,n=A((m+g)/2),A((g-m)/2)if l>=0 and l<a.w and n>=0 and n<a.h and a.free[1+l+n*a.w]==1 then dR(1+l+n*a.w)()end
end,'board')for y=1,a.w*a.h do if a.free[y]==1 then
local B,q=bc(y);local c,t=cf+(B-q)*aC,cg+(B+q+1)*aS
b.hit(c-A(aC/2),t-aS/2,aC,aS,dR(y),'cell')local l,n=bc(bS);if not cC[y]and V(l-B)+V(n-q)==1 then for g=0,1 do b.g:polyline({c-34+g,t,c,t-24+g,c+34-g,t,c,t+24-g,c-34+g,t})end end
end end
b.oy=J
b.btn(8,560,464,60,e('˙D÷'),K(function()P(a.all-#a.p<=2 and 1 or 0,e('˙DJ”INÈf')..a.all-#a.p..'. '..e('ÏBT‘Fw—çws].'))end))
end
end,
[46]=function(e,h,b,K,eD,P,A,H,T,ec)
return function(a,f)local c1=A(H(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dL=a.cap+c1
local ai,al,bk=0,0,{}for d=1,#a.w do if a.on[d]==1 then ai=ai+a.w[d]elseif a.on[d]==0 then al=al+1 end end
b.bold(16,f-6,a.trip>a.trips and e('–õ ')or e('–† ')..a.trip..e('  ')..a.trips,190,22)b.bold(200,f-6,ai..e('  ')..dL..e(' '),220,22)b.text(16,f+20,(al>0 and e('ıEiCˇVf')..al or e('˝i*DFXOÛ'))..(c1>0 and e('„PWZŒF+SPC∆')..c1 or''),410,17)
local J=b.oy;b.oy=0
local function d4(u)return 34+A(u*0.72)end
local c,aH,bK=74,0,{}local ae='load'for d=1,#a.w do ae=ae..a.on[d]..a.w[d];if a.on[d]==1 then local i=d4(a.w[d])if aH==0 and c+i>410 then aH,c=1,74 end
local p=290
if aH==1 then for S,n in ipairs(bK)do if n[1]<c+i and n[1]+n[2]>c then p=T(p,290-n[2])end end else bK[#bK+1]={c,i}end
bk[#bk+1]={c+i/2,p,i,d};c=c+i+3
elseif a.on[d]==0 then bk[#bk+1]={8+((d-1)%6+0.5)*77,476+A((d-1)/6)*88,d4(a.w[d]),d}end end
h.show(ae,4,128,475,572,function()table.sort(bk,function(l,n)if l[2]~=n[2]then return l[2]<n[2]end;return l[4]<n[4]end)
for S,w in ipairs(bk)do eD(w[1],w[2],w[3])end
ec(196,341,34);ec(276,341,34)h.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for g=0,1 do h.box(62+g*354,240,8,50)end
h.solid(68,298,12,8);h.box(84,297,22,11)
h.solid(58,290,372,4);for d=1,5 do h.path({60+d*61,294,60+d*61,316})end;h.box(60,294,368,22)h.ball(466,312,6,1);h.shape({428,300,464,308,464,316,428,314},1)h.ball(446,367,8,1);h.solid(443,314,6,48);h.solid(74,316,6,59);h.solid(66,372,22,4)
h.lamp(34,374,150)h.path({180,376,180,190,300,190,300,376});for d=0,5 do h.lines(184,194+d*30,112,27,9)end;h.mark({180,376,180,190,300,190,300,376})for d=0,18 do h.path({6+d*26,166,6+d*26,376})end
h.lines(4,134,471,30,5);h.box(4,164,471,6)
h.path({4,376,475,376})for r=0,6 do for d=0,11 do local l,n=14+d*40+r%2*20,392+r*27;h.path({l-9,n+2,l-4,n,l+5,n,l+9,n+2})end end
end)for S,w in ipairs(bk)do local d,i=w[4],w[3]b.bold(w[1]-i/2,w[2]-i*0.5-(i>50 and 10 or 8),tostring(a.w[d]),i,i>50 and 18 or 14,true)
local u=a.on[d]==1 and i or 76;local k=a.on[d]==1 and i or 86
b.hit(w[1]-u/2,w[2]-k,u,k,K(function()if a.on[d]==1 then a.on[d]=0 elseif ai+a.w[d]>dL then b.err=e('˙I+ÍˆˇCzÔ‡fN ')..ai+a.w[d]..e(' .')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
b.oy=J
b.btn(8,562,464,62,e('˙O÷z˘'),K(function()if ai==0 then b.err=e('ı —Ñ¡P÷XÓJ[.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if al==0 then P(a.trip-1<=a.trips and 3 or ai<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and e('˝i*DFXI◊˘G–•o*LÃMJ ˇA qYBKJ ≈À.')or e('–£’A¡Fﬂ—Ñ¡ sKZ Ÿ&h.'))
elseif a.trip>a.trips+1 then P(al<=2 and 1 or 0,e('˙DJ”IˇVf')..al..e('G¯B&ﬁCM Deq=N.'))elseif a.trip>a.trips then b.err=e('–†›uZpG–£ViZA—Ñ¡Bˇ¡Î~o.')end
end))end
end,
[47]=function(ds,ar,e,cd,eo,h,ep,eq,C,b,K,E,P,A,aU,H)
return function(a,f)
local dT=ar.ILL[a.ill];a.who=a.who or E(900)local aJ={};for S,i in ipairs(a.seen)do aJ[i]=true end
local di=a.max-#a.seen
b.text(16,f-4,di>0 and e('–úÊﬂ‰÷ˇ¡f')..di or e('ı‰›uZpFKBQ.'),410,19)
local J=b.oy;b.oy=0
h.show('office',8,116,471,322,function()h.mark(h.oval(113,226,76,94,24));h.mark({18,326,36,300,80,288,146,288,190,300,206,326})h.shape({206,168,190,184,206,186},2);h.shape(h.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aU(4,336+d*27,300)end
h.path({226,296,262,288});for d=0,2 do h.path({232,292+d*3,270,284+d*3})end;h.shape({214,300,226,278,288,278,282,300},2)h.solid(298,290,14,10);h.path({306,290,318,264})h.lines(200,302,271,5,2);h.box(198,300,276,8);h.slope(206,308,264,14,8)
for r=0,4 do for d=0,r do local l=11-r*1.6;h.solid(440-(r*(l+4))/2+d*(l+4)-l/2,242+r*10,l,H(3,l*0.7))end end;h.box(410,236,58,62)h.path({8,320,200,320});h.path({18,320,18,124,190,124,190,320});h.path({104,124,104,320})for r=0,2 do local p=178+r*62;for d=0,4 do aU(d%3==1 and 5 or 4,36+d*33,p)end;h.box(18,p,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local a9=a.seen[#a.seen]local dV=a.name and e('¯ÙwjFÈi? –ìViMCFW.')or a9 and C(ep[a9][dT[a9+1]])or C(eo[eq[a.ill]][a.who%2+1])
if a9 and not a.name then b.text(220,132,C(ds[a9]),232,15);b.wrapAt(dV,220,154,238,24,3)else b.wrapAt(dV,220,140,238,25,4)end
local i='';for S,d in ipairs(a.seen)do i=i..(i~=''and', 'or'')..C(cd[d][dT[d+1]])end
b.oy=J
b.wrap(e('–ó: ')..(i==''and e('KÌD')or i)..'.',312,444,22,2)
local X=362
if not a.name then
for d,j in ipairs(ds)do local c,aR=8+(d-1)%2*236,X+A((d-1)/2)*60
if aJ[d]then b.box(c+6,aR+4,216,46);b.text(c+6,aR+18,e('C‰Z'),216,16,true)else b.btn(c,aR,228,54,C(j),K(function()if di>0 then a.seen[#a.seen+1]=d else b.err=e('¿ .')end end))end
end
b.btn(8,548,300,66,e('¿·÷]'),K(function()a.name=1 end))else
for d,y in ipairs(a.o)do local c,aR=8+(d-1)%2*236,X+A((d-1)/2)*60
b.btn(c,aR,d==5 and 464 or 228,54,C(ar.ILL[y][1]),K(function()if y==a.ill then P(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,e('ıL]G–ßL’R+SˆÕÁ]*z¡ eƒqo¡Õ◊ÀPU.'))
else P(0,e('–õZA…G–≠wf')..b.lower(C(ar.ILL[a.ill][1]))..e('G–ëÁ]PLÔ[ÙL’“AFLhAŸƒ.'))end
end))end
b.btn(8,548,300,66,e('˜‰÷ˇ¡'),K(function()a.name=nil end))
end
b.btn(314,548,158,66,e('˜'),K(function()a.book=1 end))end
end,
[48]=function(e,ah,b,ac,E,A,H,T)
return function(a,c)local m=b.person
local q=a.v and ah.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local x=(b.hour or 8)*60+(b.minute or 0)+c.t;x=ac(x,0,23*60+59);b.hour,b.minute=A(x/60),A(x%60)end
m.energy=ac(m.energy+(c.e or 0),0,100);m.health=ac(m.health+(c.h or 0),3,100);m.satiety=ac(m.satiety+(c.s or 0),0,100)
m.stress=ac((m.stress or 0)+(c.st or 0),0,100);m.mood=ac((m.mood or 60)+(c.m or 0),0,100)m.cash=H(0,m.cash+(c.c or 0));m.rations=H(0,(m.rations or 0)+(c.r or 0))local i=''if c.rob then local s=T(m.cash,A(m.cash*c.rob/100)+1);m.cash=m.cash-s;if s>0 then i=' '..e('¿XLﬂ')..b.dollars(s)..'.'end end
if q and c.k then q.cond=H(0,q.cond+c.k)end
if c.hurt and b.Body then i=i..' '..(b.Body.hurt(m,({'ribs','leg','arm','cut'})[E(4)],e('˜P@eÛ'))or'')end
return i
end
end,
[49]=function(N,e,aI,ah,b,F,Q,E,H,D)
return function(x,bP)local m=b.person
if not m or Q.cur or bP==b.hero then return false end
local q=x=='ride'and ah.getVehicle(ah.activeVid)or nil
if x=='ride'and(not q or q.hex~=b.hero or q.cond<=0)then return false,e('¯N pO]EOKB^')end
if q and b.Maim and b.Maim.noWheel(m)then return false,b.Maim.noWheel(m)end
if not F.routeSteps(bP)then return false,e('–ú≈R+·U')end
return N.tx(function()local Z,bO={},bP
while bO and bO~=b.hero do table.insert(Z,1,bO);bO=F.routeParent(bO)end
table.insert(Z,1,b.hero)local a={m=x,v=q and q.id or nil,path=Z,i=1,to=bP,q=0,sp=1,road=0,sky=aI.make(Z)}Q.cur=a
local l,n=F.S(b.hero),F.S(bP)if q and q.kind~='boat'and l and n and l~=n and not F.Cities()[n].ghost and#Z>=4 then
local ai=0;for d=1,#Z-1 do a.i=d;ai=ai+(b.hero and Q.plan(a,1))end;a.i=1
a.ask={pay=H(2,D((b.Civic.meanWeeklyWage(F.Cities()[l])or 20)*0.012*#Z)+E(2)),t=D(ai*1.04+10),k=E(5)}end
b.screen='way';return true
end)end
end,
[50]=function(aD,aI,ah,b,F,A,H,D,aX,cJ)
return function(a,d)local m,ax=b.person,a.path[a.i+1]if a.m=='foot'then
local dN=b.cost(b.hero,ax,b.boat)or 8
local u=cJ(a)local j,aL=aD.stepEnergy(m,dN),H(10,dN*12)*aI.SLOW[u]
if u==4 then j=H(1,D(j*1.25))end
if d==2 then return D(aL*0.7),H(1,D(j*1.5)),3+(F.T(ax)==3 and 4 or 0)+aI.ADD[u]end
return D(aL),j,u==5 and 3 or 0
end
local q=aX(a);local aU=ah.roadClass(ax)local eS=ah.hexHours(q,aU>=2)
local j=H(1,A(aD.stepEnergy(m,4)*(q.kind=='car'and 0.35 or 0.6)))local aP=q.kind=='car'and(aU==0 and ah.spec(q)[9]or 2)or q.kind=='cart'and 2 or 1
local u=cJ(a);aP=aP+aI.ADD[u]*0.5
return D(eS*60*({1,0.75,1.3})[d]*aI.SLOW[u]),d==2 and j+1 or j,D(aP*({1,0.8+aI.FAST[u],0.4})[d]+(q.cond<4 and 4 or 0)),q.kind=='car'and(d==2 and 2 or 1)or 0
end
end,
[51]=function(e,cP,C,ah,b,F,Q,A,D)
return function(a,bn)Q.cur=nil
if a.job and b.hero==a.to then
local c9=D(a.road-a.job.t);local s=c9<=0 and a.job.pay or c9<=60 and A(a.job.pay/2)or 0
b.person.cash=b.person.cash+s
local i=s==0 and e('¿”ÌKJBFw¡ﬁC…JG¯CsQZ.')or c9>0 and e('¿”ÌKJGÏQZAKVof')..b.dollars(s)..'.'or e('¿”ÌJBWHf')..b.dollars(s)..'.'
bn=(bn and bn..' 'or'')..i;b.log(e('¿'),C(cP[a.job.k])..'. '..i)end
b.sel,b.center=b.hero,b.hero
ah.syncHere();F.updateRoutes()local i=F.S(b.hero)if i then b.Know.onArrive(i);b.Store.swapActiveTown(i);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bn then b.err=bn end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[52]=function(N,bE,e,ah,b,F,Q,bI,E,P,A,H,aX)
return function(d)local a,m=Q.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=e('˜=JBKoMCo.');return false end
local q=aX(a);local ax=a.path[a.i+1]if a.m=='ride'then
if not q or q.cond<=0 then return Q.stop()end
if q.kind=='car'and(q.fuel or 0)<=0 then b.err=e('–ë*DG–úoËÊﬂ·÷ÃIAA^FuBKÊ¡.');return false end
if q.kind=='boat'and not ah.shore(ax)then return N.tx(function()P(a,e('˝JCÁE^f~Ì·¡[ﬁP~.'));return true end)end
end
local aL,j,aP,eK=Q.plan(a,d)local br=(b.hour or 8)*60+(b.minute or 0)
if br+aL>Q.limit(a)then b.err=e('–£CK]G¯URœ.');return false end
if m.energy-j<N.cfg.energyStop then b.err=e('˜ZRNG˜SCzJ ZAs]Û');return false end
return N.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+aL
br=br+aL;b.hour,b.minute=A(br/60),A(br%60)m.energy=H(0,m.energy-j)b.hero=ax;a.i=a.i+1
if q then q.hex=ax;if q.kind=='car'then q.fuel=H(0,q.fuel-eK)end end
b.Items.onHexEnter(ax);if q then ah.activeVid=q.id end;ah.syncHere()if aP>0 and E(100)<=aP then
if q and q.kind=='car'and q.cond>2 and b.Fix and a.i<#a.path and E(100)<=60 then b.Fix.breakdown(a)elseif q then q.cond=H(0,q.cond-2);a.msg=q.kind=='car'and e('–ß-w≈DÔEAKJEXS].')or e('˙IzÔBA‰S.')
if q.cond==0 then a.msg=e('˝JC…+NG¿zJFﬂ…Í.')elseif d==2 and E(100)<=12 then a.msg=a.msg..bI(a,{h=-6,hurt=1})end
else m.health=H(3,m.health-3);a.msg=e('˜TFTUFYUG˛jUI˘S.')end
end
if a.i>=#a.path then P(a,a.msg);return true end
local i=Q.town(a)if i and i~=a.seen then a.seen=i;a.msg=(a.msg and a.msg..' 'or'')..e('€PA‹e ')..F.title(F.Cities()[i])..'.'end
a.q=a.q+1
local eV=br>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not i and E(100)<=a.q*9+eV then
local Y=bE[a.m=='foot'and'foot'or'wheels'];local s=E(#Y);if s==a.last then s=s%#Y+1 end
a.ev,a.last,a.q=s,s,0
end
return true
end)end
end,
[53]=function(N,bE,e,R,C,b,Q,bI,ac,cZ,E,e9,aX)
return function(d)local a=Q.cur;local j=a and a.ev and bE[a.m=='foot'and'foot'or'wheels'][a.ev]
if not j then return false end
local J=j[d+1]if(J[2].c or 0)<0 and b.person.cash<-J[2].c then b.err=e('˜ÁEPdRN.');return false end
if(J[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=e('¿VﬁPdRN.');return false end
return N.tx(function()local aU=not J[4]or E(100)<=ac(J[4][2]+(R.s(J[4][1])-5)*6,8,95)local c=aU and J[2]or J[5]a.ev=nil;a.msg=C(aU and J[3]or J[6])..bI(a,c)..e9(c,a)if c.fix and b.Fix and a.m=='ride'and aX(a)and aX(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cZ(b.person);return true
end)end
end,
[54]=function(N,e,b,Q,bI)
return function()local a,m=Q.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e('¿ﬂ*zJFKB]Q.');return false end
if m.energy>=96 and m.satiety>60 then b.err=e('€Õ~Âq.');return false end
return N.tx(function()local cS=m.satiety<70 and(m.rations or 0)>0
if cS then m.rations=m.rations-1 end
bI(a,{t=60,e=9,s=cS and 40 or 0,st=-3})a.msg=cS and e('˛·¡F¡qd“o.')or e('–ßdÎOG˙‡EÒÕEKÊC∆=J&T.');return true
end)end
end,
[55]=function(N,e,b,bf,Q,ac,cZ,T,e3)
return function()local a,m=Q.cur,b.person
if not a or a.ev then return false end
return N.tx(function()local dU=bf.newLedger(m)if(m.rations or 0)>0 and m.satiety<60 then m.rations=m.rations-1;m.satiety=ac(m.satiety+40,0,100)end
local bq=e3(a)b.pause(4)bf.passNight(dU,bq)if cZ(m)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=T(a.q+2,6)a.msg=bq=='open'and e('¯IKR^G–ó¡ eFtRN.')or bq=='tent'and e('¯I*JQG˛-w~ZPÈ≈qJ.')or bq=='ride'and e('¯I∆stWUG€“LIhC—Ñi.')or e('¯IK›Â.')
if(m.illness or 0)>=2 then a.msg=e('€WœA@eG–òˇMCOBÕŸt‹eÛ')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bf.afterTurn(dU,false)end
return true
end)end
end,
[56]=function(e,ah,b,Q,aX)
return function()local a=Q.cur;local q=a and aX(a)if not q then return false end
if q.kind=='car'and q.fuel<ah.tank(q)then
if not Q.town(a)then b.err=e('–ëUo √IÁE‹eÍ.');return false end
elseif q.cond>=9 then b.err=e('ı¡PrÛ');return false
elseif not Q.town(a)and not b.Items.hasItem(9)then b.err=e('ı@eCo«WÿAsDFBRN.');return false end
local ao,x=ah.refuelOrRepair(q);if not ao then b.err=x else a.msg=e('–ìXVFÊﬂQ.')end
return ao
end
end,
[57]=function(F)
return function(l,n)
local g,bx,d={},{},1
local c3={};for S,a in ipairs(F.Cities()[n].cells)do c3[a]=true end;if F.Cities()[n].stop then c3[F.Cities()[n].stop]=true end
for S,a in ipairs(F.Cities()[l].cells)do g[#g+1]=a;bx[a]=0 end
local aW=F.Cities()[l].stop;if aW and not bx[aW]then g[#g+1]=aW;bx[aW]=0 end
while g[d]do
local y=g[d];d=d+1
if c3[y]then local aA={};while y~=0 do table.insert(aA,1,y);y=bx[y]end;return aA end
for z=1,6 do local L=F.near(y,z);if L and not bx[L]and F.railed(y,L)then bx[L]=y;g[#g+1]=L end end
end
end
end,
[58]=function(b,F,Q,e_,e5)
return function(aM,cn,by,e7)Q.film=nil
if not b.canFilm or not b.person.alive or cn==by then return end
local l,n=F.S(cn),F.S(by);local Z
if aM=='rail'or aM==nil then Z=l and n and e_(l,n)end
if not Z and aM~='air'then local w=n or-1;Z=F.roadPath(cn,function(y)return y==by or F.S(y)==w end);if Z and aM==nil then aM='bus'end end
if aM=='air'or not Z then Z=e5(cn,by);if aM~='air'then aM=aM or'bus'end end
if#Z<3 then return end
local o={m=aM or'rail',path=Z,at=1,step=aM=='air'and 2 or 1,from=l,to=n,err=b.err,t0=e7,t1=b.elapsed*24+(b.hour or 8),n=0}if#Z>40*o.step then o.step=math.ceil(#Z/40)end
o.ev=b.screen=='scene'and b.Scene.q[1]~=nil
Q.film=o;b.err=nil
end
end,
[59]=function(aI,b,F,H,T)
return function(Z,O,bY,cw,by,ea)local aN=b.oy;b.oy=0
local aa=F.travel(Z,O,bY);local c,f=aa(Z[O])
if bY then local B,q=aa(by or Z[#Z]);local z=H(1,((B-c)^2+(q-f)^2)^0.5)for d=34,T(z,420),22 do local l,n=c+(B-c)*d/z,f+(q-f)*d/z;local j,o=l+(B-c)*12/z,n+(q-f)*12/z;if l>2 and l<478 and j>2 and j<478 and n>90 and n<425 then for g=-1,1 do b.line(l,n+g,j,o+g)end end end end
if ea then aI.paint(ea,86,428)end
local d6=cw=='hero'local u,k=d6 and 23 or 30,d6 and 27 or 18
b.cut(c-u,f-k-2,u*2,k*2);b.box(c-u,f-k-2,u*2,k*2);b.box(c-u+1,f-k-1,u*2-2,k*2-2);b.pic(cw,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aN
end
end,
[60]=function(e,en,C,b,F,Q,A,H,T,cG,dq)
return function(o)local bY=o.m=='air'local O=T(o.at,#o.path)dq(o.path,O,bY,en[o.m]or'bus')
local dg=(O-1)/H(1,#o.path-1)local k=A(o.t0+(o.t1-o.t0)*dg)%24
b.header((o.from and F.title(F.Cities()[o.from])or e('˝'))..' - '..(o.to and F.title(F.Cities()[o.to])or''),e('*‘FzLﬂ')..(k<10 and'0'or'')..k..':00')
b.box(16,440,448,18);b.ink(19,443,A(442*dg),12)local dD=bY and{{'ı&rFKÊC∆~FXeCZAOŒCˆ.'},{'˙‡EL+AyŸG˙ﬂyS”.'},{'˜ˆÃBOÍ¡ +U˘qKDÛ'}}
or{{'–óBÈ^ ‘ DYFAC yOÔˆ DeÔ.'},{'˜”+ O‡ N +“Fw»+Sˆ.'},{'¯BL’C-wNPtWO.'},{'˝eBKÒÔ‡FAY˘CLÃSE∆≈ˆ DeÔ.'}}
b.wrap(C(dD[A(dg*#dD*0.999)+1]),474,444,26,3)if o.hand then b.btn(8,600,464,70,e('˝'),Q.tick)end
b.btn(8,680,464,66,e('˜ '),Q.land)if not b.dry and not b.hostFilm and not o.hand then cG(o)elseif b.hostFilm then o.wait=true end
end
end,
[61]=function(N,bE,e,cP,bH,aI,C,ah,b,F,Q,eF,A,co,D,aX,dq,cJ)
return function()if Q.film then return eF(Q.film)end
local a,m=Q.cur,b.person
if not a then b.screen=F.S(b.hero)and'place'or'map';return end
if not a.ev and bH.gate('way')then return end
local q=aX(a)if a.m=='ride'and not q then a.m,a.v='foot',nil end
dq(a.path,a.i,false,a.m=='foot'and'hero'or q.kind=='car'and'call'or'lorry',nil,cJ(a))b.header((a.m=='foot'and e('¿: ')or ah.name(q)..': ')..F.shortPlace(a.to),e('·J”INÈ ')..#a.path-a.i..' ¬∑ '..(#a.path-a.i)*10 ..e(' '))
co(16,418,e('–ë'),m.energy,100);co(246,418,e('˜'),m.satiety,100)if q and q.kind=='car'then co(16,440,e('–¢'),q.fuel,ah.tank(q))else b.text(16,440,e('¿: ')..(m.rations or 0),220,15)end
if q then co(246,440,e('˜'),q.cond,10)else b.text(246,440,m.tent and e('¿JQÌWy')or e('¿JQAN'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local j=bE[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(C(j[1]),f,444,26,5)for d=1,2 do b.btn(8,630+(d-1)*66,464,60,C(j[d+1][1]),function()Q.answer(d)end)end
return
end
bH.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local s=D(a.job.t-(a.road or 0));b.text(16,f,s>=0 and e('¿”TfNIB')..(s>=60 and A(s/60)..e('  ')or'')..s%60 ..e('Ëo*‘')or e('¿”Ì NFo‘f')..-s,414,18);f=f+22 end
local ax=a.path[a.i+1]local l={}if F.W(ax)then l[#l+1]=e('')elseif F.T(ax)==3 then l[#l+1]=e('')end
if F.B(ax)==1 then l[#l+1]=e('')end
if ah.roadClass(ax)>0 then l[#l+1]=e('')else l[#l+1]=e('')end
local i=F.S(ax);if i and not F.Cities()[i].ghost then l[#l+1]=F.title(F.Cities()[i])end
if f<534 then b.text(16,f,e('¿: ')..aI.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,e('ı: ')..table.concat(l,', ')..'.',414,18)end
local af=a.m=='foot'and{{'–®'},{'–ë'}}or{{'˙'},{'–ë'},{'–¢'}}local d1=a.m=='foot'and{1,2}or{3,1,2}local u=#d1==2 and 230 or 152
for s,d in ipairs(d1)do
local c=8+(s-1)*(u+4);local aL,j,aP=Q.plan(a,d)
b.card(c,556,u,78,function()Q.go(d)end)b.bold(c+4,561,C(af[d]),u-8,20,true)b.text(c+4,587,(aL>=60 and A(aL/60)..e('  ')or'')..(aL%60>0 and aL%60 ..e(' ')or'')..e(',  ')..j,u-8,15,true)b.text(c+4,608,aP>0 and e(' ')..aP..'%'or e(' '),u-8,15,true)
end
local ed=q and 113 or 152;local b9={{e('¿'),Q.rest},{e('¯'),Q.night}}if q then b9[3]={q.kind=='car'and q.fuel<ah.tank(q)and e('–ë')or e('–†'),Q.fuel}end
b9[#b9+1]={q and e('ı¡')or e('˝ '),Q.onward}
for d,n in ipairs(b9)do b.btn(8+(d-1)*(ed+4),640,ed,52,n[1],n[2])end
local w=Q.town(a)if a.ask then
if f<534 then b.text(16,f,e('¿H[ X’f')..C(cP[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,e('ı«IKÀ„ ')..b.dollars(a.ask.pay),function()N.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,w and e('˙DQ[f')..F.title(F.Cities()[w])or a.m=='ride'and e('–ëH÷o ÃIA')or e('˜Ò‘I*‘'),Q.stop)end
end,
[62]=function(bD,b,A,U,cA)
return function(d,I,s)local z,e0,g=bD[d],611+A(U()/7)*4+s,0
local function at(x)g=g+1;return cA(I*53+d*7+g,e0,x)end
local cF,am=z[2][at(#z[2])],z[3][at(#z[3])]
if cF==5 then am={3+at(2)}end
local r,av={},{}local function as(o)local aF=o==1 and z[4]or z[5]for S=1,12 do local t=aF[at(#aF)];if(not av[t]or t=='empty'and at(3)==1)and not(t=='garage'and b.year<1905)and not(cF==5 and(t=='garage'or t=='bath'or t=='shop'))then av[t]=true;return t end end
for S,t in ipairs(aF)do if not av[t]and not(t=='garage'and b.year<1905)then av[t]=true;return t end end
return'empty'end
for o,a in ipairs(am)do r[o]={};for y=1,a do r[o][y]='empty'end end
local e4=am[1]>(am[2]or 0)and 1 or at(2)local c0=e4==1 and 1 or am[1];r[1][c0]='hall'
local X=#am==1 and 1 or#am==2 and 2 or 1+at(2)local bq=X==1 and(c0==1 and am[1]or 1)or at(am[X]);r[X][bq]='bed';av.bed=d<4
local dZ=d==2 and cF~=5 and{'shop','kitchen'}or{'kitchen','living'}for o,aH in ipairs(r)do for y,t in ipairs(aH)do if t=='empty'then
local x=dZ[1];if x and(o==1 or#am==1)and not av[x]then r[o][y]=x;av[x]=true;table.remove(dZ,1)else r[o][y]=as(o)end
end end end
local aW={}for o=1,#am-1 do local a=at(am[o+1]);aW[o]={a};if am[o+1]>=3 and d>=3 then aW[o][2]=(a+1+at(am[o+1]-2)-1)%am[o+1]+1;if aW[o][2]==a then aW[o][2]=nil end end end
local au={};if b.year>=1905 and at(3)>1 then au.power=1 end;if at(2)==1 then au.garden=1 end
return{tp=cF,r=r,st=aW,door=c0,up=au,cond=3+at(3)+d,rentRate=at(90),dog=d>=2 and at(5-d)==1 or nil,n=s}end
end,
[63]=function(N,be,e,G,b,F,U)
return function(d,s)local I,m,v=F.S(b.hero),b.person,G.get()
if not I or d>F.Cities()[I].class+1 then b.err=e('–¢@^V ÃIN.');return false end
if v.h and not v.h.over then b.screen='burgle';return false end
if not be.can(20,150)then return false end
return N.tx(function()v=G.get();v.last=U();v.jobs=v.jobs+1;m.energy=m.energy-20
return b.Hands.gig('lock',{id='burgle',c=I,k=d,n=s or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[64]=function(bD,cb,e,G,C,b,F,bM)
return function()local I,d=F.S(b.hero),G.look or 1
local w=I and F.Cities()[I]if not w or w.ghost then b.screen='map';return end
b.header(C(bD[d][1]),e('ƒLMC^„@SE∆2,5Ù'))
local f=72
for s=1,3 do
local n=G.plan(d,I,s);local cK=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()G.burgle(d,s)end)local am={};for o,aH in ipairs(n.r)do am[o]=#aH end
cb.facade(30,f+128,am,cK)b.bold(150,f+12,C(({{'¯ '},{'–ó '},{'ı›u˘CŸ˘'}})[s]),310,21)
b.text(150,f+44,e(' ')..bM(n.r)..e(' ¬∑ —ç ')..#n.r..(cK and''or e('„W”+ABDU')),310,17)local i=n.dog and e('ıEiCpÌRpˆ ˚–ìO—Ñ¸G–úpÌÁ.')or C(({
n.up.power and{'˜N‹[ O]G¯BÈ…ToNBV ¡T.'}or{'¿ELj ÃI~∆G–≠u^« ZA‘[.'},
{'¿JuWÓJFwo‹VQG¿JuPt“‹ViM.'},n.up.garden and{'˜ sˇUFQEEj Èu.'}or{'¯BÒA=p◊E˚˙De]Ftu¸G¯p◊EÍ].'}})[s])
b.wrapAt(i,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,e('˝^BUˆ[ TˆR+Sˆ.'),448,17)b.btn(8,614,464,60,e('¿'),b.go('street'))end
end,
[65]=function(N,e,G,b,bM,E,bV,D)
return function(d,I,a2,s)return N.tx(function()
local n=G.plan(d,I,s or 1)local k={k=d,c=I,b=n,at=n.door,up=0,noise=0,wake=52-d*5+(a2 or 1)*7,left=8+D(bM(n.r)*1.75),got=0,n=0,seen={}}for y=1,bM(n.r)do if bV(k,y)=='bed'and not k.bed then k.bed=y end end
k.own,k.goal=k.bed,k.bed
if n.dog then repeat k.dog=E(bM(n.r))until k.dog~=k.at and k.dog~=k.bed end
k.note=e('–ójÈrJ[G€P*zÊG˜ﬂdq¡-w&Û')G.get().h=k;b.screen='burgle';return true
end)end
end,
[66]=function(e,G,H,T)
return function(k,a0)k.left,k.n=k.left-1,k.n+1
if a0>0 then k.noise=T(100,k.noise+a0)else k.noise=H(0,k.noise-14)end
if k.up<2 then
if k.noise>=k.wake then k.up=2;k.calm=0;k.goal=k.at;k.say=e('Ï¡[WNG–•o ¡Î.')
else k.up=k.noise>=k.wake*0.6 and 1 or 0 end
else
if a0>=6 then k.goal=k.at;k.calm=0 end
if k.own~=k.goal then k.own=G.onward(k.own,k.goal,k)else k.calm=(k.calm or 0)+1;if k.calm>=2 then k.goal=k.bed;if k.own==k.bed then k.up=0;k.noise=T(k.noise,12);k.say=e('–•o ¡G¿≈oPÔŸFA¡ D.')end end end
end
if k.up==2 and k.own==k.at then k.met=true;k.say=e('˝ÒIXÂdFAjB”NZBd y.')elseif k.left<=0 then k.met=true;k.own=k.at;k.up=2;k.say=e('–†dSG–•oPSP÷—ÑFB‘P.')end
end
end,
[67]=function(N,e,G,b,bg,E,bU,bV,H,a1,dh,dj,cE)
return function(y)local k=G.get().h
if bg(k)or not bU(k,k.at,y)then return false end
return N.tx(function()
local o,p=a1(k,k.at),a1(k,y)local a0=H(2,9+E(5)-dh()+(o~=p and 4 or 0))k.note,k.say=(o~=p and e('–õ√&˘BzÔB∆NhDUG€ Ãf')or e('€*LŸf'))..b.lower(dj(bV(k,y)))..'.',nil;k.at=y
if k.dog==y then
k.dog=nil;local m=b.person
if(m.rations or 0)>0 then m.rations=m.rations-1;k.note=e('ı“tXCXÂpIB‡sG–ìO—ÑPP +qXÒÔ[.')else a0=a0+22;k.note=e('ı“tXCXÂpIB‡sG–ìO—Ñ‹ÔG–ï@RœEPdRC.')end
end
cE(k,a0);return true
end)end
end,
[68]=function(N,e,dy,G,C,b,bg,E,bV,H,dh,D,cE)
return function(cm)local k=G.get().h
if bg(k)then return false end
if k.seen[k.at]then b.err=e('–óÃIƒﬁC¡ yJ.');return false end
return N.tx(function()local y=k.at;local g=dy[bV(k,y)]or dy.empty;k.seen[y]=true;k.say=nil
local q=H(1,D(g[1]*(0.5+k.k*0.5)*(40+E(80))/100*(cm and 0.8 or 1)))if E(8)==1 then k.note=e('–óÃIDFÁEKV˘BÔ‡.')else k.got=k.got+q;k.note=e('¯: ')..C(g[1+E(2)])..', '..b.dollars(q)..'.'end
local a0=H(cm and 14 or 4,(cm and 30 or 11)+(y==k.own and 6 or 0)+E(5)-dh())cE(k,a0);if not cm and not k.met then cE(k,1)end
return true
end)end
end,
[69]=function(N,e,G,R,b,bg,a_,H,a1)
return function()local k=G.get().h;if bg(k)then return false end
local o=a1(k,k.at)if k.at~=k.b.door and o>1 then b.err=e('˙ˆB…ƒ:WDMÃI∆Lƒh—ç.');return false end
return N.tx(function()
k.say=nil
if k.at==k.b.door then a_(k);k.note=e('˝ÒIsÂBByGı”M&Û');return true end
local ao=R.hit((R.run(58)))if ao then k.note=e('–†jBÔ‡FÀD*oPd T H].')
else b.person.health=H(5,b.person.health-6);k.note=e('˜FTFG–òUﬂ“^rG˜N sAÍC”+.')end
a_(k,not ao);return true
end)end
end,
[70]=function(N,cL,be,e,G,R,b,ac,E,A,a_,H,U,a1)
return function(l)local k,m,v=G.get().h,b.person,G.get()if not k or k.over or not k.met then return false end
N.tx(function()local r=E(100);k.say=nil
if l==1 then
if r<=R.run(a1(k,k.at)==1 and 72 or 52)then k.note=e('ÏiF⁄eFCS¡ÎG–£Ÿ.');a_(k,E(2)==1)
else k.got=A(k.got/2);m.health=H(5,m.health-12);k.note=e('¿ÂÔA È∆Í]FKVoByA·JdI›Û');a_(k,true)end
elseif l==2 then
if r<=R.sneak(52)and k.left>0 then
k.met,k.calm,k.goal,k.noise=nil,2,k.bed,H(0,k.noise-30)local s=G.near(k,k.at);k.own=k.at==k.bed and s[E(#s)]or G.onward(k.at,k.bed,k)k.note=e('–•orDW jKP@  XPdFÔqK¡›WÛ')
else k.note=e('–ò-Bi“iÚ AKG–•oPŸEK‰Z P.');k.got=0;a_(k,true)end
else
be.warm(k.c,15)if r<=8+k.k*2 then
v.kills=v.kills+1;v.ghost=U()+10+E(20);be.name(6);m.stress=ac(m.stress+35,0,100);m.mood=ac((m.mood or 60)-30,0,100);be.warm(k.c,25)
k.note=e('–õjBJBAKd‡G–•o J“Gı@Nhs‡J.');a_(k,true)cL.openCase(k.c,e('–£'),150,60,5);k.case=true
elseif r<=50+be.nerve(m)+be.armed()then k.note=e('˛eTPP“tXG€WZFÒIŸÛ');a_(k,true)
else m.health=H(5,m.health-20);k.got=0;k.note=e('–£ oBÓJ”I≈¡qKŒC≈G˜ÁˆFﬂN.');a_(k,true)end
end
return true
end)end
end,
[71]=function(N,bD,cb,M,e,G,C,b,bg,T,eZ,a1,dj,D)
return function()local v=G.get();local k=v.h
if not k then b.screen='street';return end
if not k.b then local d,a=k.k,k.c;G.enter(d,a,1);k=G.get().h end
if b.Rules.gate('burgle')then return end
b.header(e('–ß '),C(bD[k.k][1])..(k.over and''or e('„@EONB~V ')..k.left))local aA=eZ(k)
if b.dry then return end
local r,S,az,d3,aq=cb.layout(k.b)local aN=b.oy;b.oy=0
M.show(aA)if not bg(k)then for S,y in ipairs(G.near(k,k.at))do
local o,a=a1(k,y);local c,f,i=aq+(a-1)*az,cb.BASE-o*d3,dj(r[o][a])local s=k.seen[y]and 13 or 15
b.cut(c+4,f+4,az-7,20);b.box(c+4,f+4,az-7,20);b.text(c+5,f+6,i,az-9,s,true)
b.hit(c,f,az,d3,function()G.step(y)end,i)end end
b.oy=aN
b.bar(408,k.up==2 and e('–• ¡')or k.up==1 and e('ıeN[')or e('–®'),T(100,D(k.noise/k.wake*100)),100)b.bold(16,438,e('ı : ')..b.dollars(k.got),400,20)
if not k.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((k.say and k.say..' 'or'')..k.note,468,444,22,3)+4
if k.over then
b.wrap(k.case and e('ıdﬁJG–ßL’“AW.')or e('–£HP‹NC=‘ ˚√Œ¸G–≠wƒ.'),f,444,22)
b.btn(8,610,464,68,e('–£  '),function()N.tx(function()G.get().h=nil end);b.screen='street'end)elseif k.met then
for d,z in ipairs({{'–ë'},{'˜'},{'˝'}})do b.btn(8+(d-1)*156,556,152,72,C(z),function()G.awake(d)end)end
else
local aJ=k.seen[k.at]b.btn(8,546,228,60,aJ and e('˙')or e('˙ '),function()G.search()end)b.btn(244,546,228,60,aJ and e('˙')or e('˙»DH'),function()G.search(true)end)
b.btn(8,614,228,60,e('–ó'),G.still)b.btn(244,614,228,60,k.at==k.b.door and e('–£  ')or a1(k,k.at)==1 and e('€’A È]')or e('€~:*zÊ'),G.out)
end
end
end,
[72]=function(dv,dw,b,V,E,A)
return function(a,ba)local u,k,s=ba==1 and 5 or 6,ba==3 and 6 or 5,ba==1 and 3 or 4
local aT
for fc=1,60 do
if fc%4==0 then b.pause(3)end
local av,aF,ay={},{},0
for S=1,s do
local Z
for S=1,12 do
local O=E(u*k)if not av[O]then
local m,aG,cI={O},{[O]=true},4+E(5)while#m<cI do
local J={}for z=1,4 do local c,f=(O-1)%u+dv[z],A((O-1)/u)+dw[z];local L=1+c+f*u
if c>=0 and c<u and f>=0 and f<k and not av[L]and not aG[L]then
local dd=0;for j=1,4 do local l,n=c+dv[j],f+dw[j];if l>=0 and l<u and n>=0 and n<k and aG[1+l+n*u]then dd=dd+1 end end
if dd==1 then J[#J+1]=L end
end end
if#J==0 then break end
O=J[E(#J)];aG[O]=true;m[#m+1]=O
end
local l,n=m[1],m[#m]if#m>=4 and V((l-1)%u-(n-1)%u)+V(A((l-1)/u)-A((n-1)/u))>=2 then Z=m;break end
end
end
if not Z then break end
for S,y in ipairs(Z)do av[y]=true end
aF[#aF+1]=Z;ay=ay+#Z-1
end
if#aF==s and(not aT or ay>aT.all)then aT={list=aF,used=av,all=ay};if ay>=s*4.6 then break end end
end
if not aT then aT={list={{1,2,3,4},{u+1,u+2,u+3,u+4},{2*u+1,2*u+2,2*u+3,2*u+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=u,k,{},{},{},0
for d,m in ipairs(aT.list)do a.p[d]={m[1],m[#m]};a.l[d]={}end
for y=1,u*k do if not aT.used[y]and E(5)<=2 and#aT.list==s then a.b[#a.b+1]=y end end
a.m=aT.all+7-ba;a.look=E(99999);a.sol=aT.list
end
end,
[73]=function(aj,e,b,V,P,A,bU,H,bv)
return function(a,y)local d,d7=bv(a,y)
local O=a.at
local Y=O and a.l[O]if Y and#Y>0 and y~=Y[#Y]and(not d or d==O and d7 and Y[1]~=y)and not bU(a,O)then
local l=Y[#Y];local c,f,B,q=(l-1)%a.w,A((l-1)/a.w),(y-1)%a.w,A((y-1)/a.w)if c~=B and f~=q then b.err=e('¿H~ ¡“ÁE:PÒF& ZAÈ.');return end
local s=H(V(B-c),V(q-f));local a6,a7=(B>c and 1 or B<c and-1 or 0),(q>f and 1 or q<f and-1 or 0)for i=1,s do local L=1+c+a6*i+(f+a7*i)*a.w;local J,j=bv(a,L);if J and not(L==y and J==O and j)then b.err=e('–¢j s«G¿H~B…YŒ TQ[.');return end end
if s>aj.wire.left(a)then b.err=e('¿H~P›QCuZ[G˜&MCŸÛ');return end
for i=1,s do Y[#Y+1]=1+c+a6*i+(f+a7*i)*a.w end
if bU(a,O)then
a.at=nil
local ay=true;for g=1,#a.p do ay=ay and bU(a,g)end
if ay then P(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e('–©¡ ≈Z&^fiMFuMq≈M[G–òRNFA—çwÙD.'))end
end
return
end
if not d or d==0 then b.err=not O and e('˜=JB=MC∆zi ZA+OMS.')or e('˜ˆB‰~RCX‘.');return end
local bj=a.l[d]if d7 then
if#bj==1 and bj[1]==y then a.l[d]={};a.at=nil;return end
if#bj>1 then a.cut=a.cut+1 end
a.l[d]={y};a.at=d
else for g,L in ipairs(bj)do if L==y then if g<#bj then for t=#bj,g+1,-1 do bj[t]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then P(0,e('˛QÌB y’G–•o s¡WFY.'))end
end
end,
[74]=function(h,ad,ab)
return function(d,c,f)if d==1 then
h.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});h.box(c-5,f+8,10,9);h.path({c-5,f+12,c+5,f+12});h.ball(c,f-4,13,2)elseif d==2 then
h.ball(c,f+14,3,1);h.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif d==3 then
h.ball(c,f-3,3,1);for g=0,2 do local l=g*2.094+0.4;h.shape(h.oval(c+ad(l)*8,f-3+ab(l)*8,6,5,8),4)end;h.ball(c,f-3,15,2);h.solid(c-9,f+13,18,4)else
h.ball(c-5,f-1,7,4);h.solid(c+6,f-7,8,3);h.ball(c+10,f+4,3,1);h.box(c-16,f-13,32,27)
end
end
end,
[75]=function(b,V,H,T)
return function(d,aB,bd,aQ,bA)local bQ=bd==bA;local l,n=T(aB,aQ),T(bd,bA);local s=H(V(aB-aQ),V(bd-bA))if d==1 then if bQ then b.ink(l,n-3,s,7)else b.ink(l-3,n,7,s)end
elseif d==2 then if bQ then b.ink(l,n-5,s,3);b.ink(l,n+3,s,3)else b.ink(l-5,n,3,s);b.ink(l+3,n,3,s)end
elseif d==3 then for g=0,s-8,14 do if bQ then b.ink(l+g,n-4,9,9)else b.ink(l-4,n+g,9,9)end end
else if bQ then b.ink(l,n-1,s,3)else b.ink(l-1,n,3,s)end;for g=4,s-4,14 do if bQ then b.ink(l+g,n-6,3,13)else b.ink(l-6,n+g,13,3)end end end
end
end,
[76]=function(aj,e,h,b,K,eE,P,A,eM,bv,fd)
return function(a,f)local i,aq,b6=eM(a)local al=aj.wire.left(a)b.text(16,70,e('¿H~B›QFf')..al..e('„ y’V ')..a.cut,410,19)local function O(y)return aq+((y-1)%a.w+0.5)*i,b6+(A((y-1)/a.w)+0.5)*i end
h.show('wire'..a.look,8,116,471,548,function()for d,m in ipairs(a.p)do for j=1,2 do
local c,t=O(m[j]);local r=i/2-8
if j==1 then eE(d,c,t)else h.solid(c-4,t-16,8,5);h.solid(c-4,t+12,8,5);h.shape({c-9,t-11,c+9,t-11,c+9,t+12,c-9,t+12},2)end
h.box(c-r,t-r,r*2,r*2);h.box(c-r-3,t-r-3,r*2+6,r*2+6)
end end
for S,y in ipairs(a.b)do local c,t=O(y);local r=i/2-5
for g=0,2 do h.path({c-r,t-r+12+g*(r*0.6),c+r*0.2,t-r+9+g*(r*0.6),c+r,t-r+13+g*(r*0.6)})end
h.shape({c-r,t-r,c+r,t-r,c+r,t+r,c-r,t+r},4)end
for y=1,a.w*a.h do local c,t=O(y);h.ball(c,t,3,1)end
for j=0,3 do h.ball(j%2==0 and aq-4 or aq+i*a.w+4,j<2 and b6-4 or b6+i*a.h+4,4,2)end
h.box(aq-10,b6-10,i*a.w+20,i*a.h+20);h.box(aq-13,b6-13,i*a.w+26,i*a.h+26)end)b.oy=b.oy or 0;local J=b.oy;b.oy=0
for d,Y in ipairs(a.l)do
for g=2,#Y do local aB,b7=O(Y[g-1]);local aQ,b8=O(Y[g]);local r=i/2-5
local S,eG=bv(a,Y[g-1]);local S,eH=bv(a,Y[g]);local a6,a7=(aQ>aB and 1 or aQ<aB and-1 or 0),(b8>b7 and 1 or b8<b7 and-1 or 0)if eG then aB,b7=aB+a6*r,b7+a7*r end;if eH then aQ,b8=aQ-a6*r,b8-a7*r end
fd(d,aB,b7,aQ,b8)end
for g,L in ipairs(Y)do local S,j=bv(a,L);if not j then local c,t=O(L);local a9=a.at==d and g==#Y;local r=a9 and 11 or 6;b.ink(c-r,t-r,r*2+1,r*2+1);if a9 then b.cut(c-6,t-6,13,13)end end end
end
for d,m in ipairs(a.p)do for j=1,2 do local c,t=O(m[j]);local r=i/2-8
b.cut(c+r-19,t-r+1,18,20);b.bold(c+r-20,t-r+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==m[j]then for g=4,6 do b.box(c-r-g,t-r-g,(r+g)*2,(r+g)*2)end end
end end
for y=1,a.w*a.h do local c,t=O(y);b.hit(c-i/2,t-i/2,i,i,K(function()aj.wire.tap(a,y)end),'nail '..y)end
b.oy=J
b.wrap(a.at and e('ı+MC‰~ ')..a.at..e('›*C“t C^H.')or e('¯MC∆ziq+MC‰~›*+OMSˆW“t C^H.'),534,444,23,2)
b.btn(8,594,464,58,e('¿»≈⁄EDL'),K(function()a.quit=1;P(0,e('˜N*H¡@≈G€rLÚDtÀ.'))end))end
end,
[77]=function(aj,e,b,aE,P)
return function(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and e('–≠BCX≈U.')or e('–≠BCQ‘.');return end
local eJ=aj.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not eJ and aE(a,a.last==d and e('–¢BCÌBOBKG˛YÃEzÔEAKÒÔ”IÈ^.')or e('˜”+‹TG˛YÃEL”Z.'))then return end
a.free=nil;a.last=d
local al=0;for g=1,5 do al=al+a.n[g]end
if al>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
P(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e('˛YÃEDJET H]G˜HCœEÕ&@Q.')or e('–ïNG˜œÌZNFTWyTFXO OÍ.'))
end
end,
[78]=function(h,b,ad,ap,ab,dp)
return function(a)local de,au,b3=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local ey,aZ=128,372
local function O(l,c,f)return ey+c*ad(l)-f*ab(l),aZ+c*ab(l)+f*ad(l)end
local bp=b3-(au and 0.075 or 0)
local function a3(...)local g,J={...},{};for d=1,#g,2 do J[d],J[d+1]=O(bp,g[d],g[d+1])end;return J end
local function v(as,...)h.shape(a3(...),as)end
local function an(c,f,r,as,n)local l,z=O(bp,c,f);h.ball(l,z,r,as,n)end
local r=de and 37 or 34
local function bF(c,f)return O(b3,c,f)end
if a.put==1 then for S,g in ipairs({{46,0},{-46,0}})do local c,f=bF(g[1],g[2]-9);h.shape(h.soft({c-13,f+9,c-10,f-8,c+4,f-12,c+13,f-3,c+13,f+9},1),3)end end
if au then
local c,f=bF(150,0);local S,w=O(bp,150,de and-42 or-26)h.solid(c-18,w,36,5);local k=f-w-12
for d=0,1 do local l,n=w+5+k*d/2,w+5+k*(d+1)/2;h.path({c-14,l,c+14,n});h.path({c+14,l,c-14,n});h.path({c-11,l,c+17,n});h.path({c+11,l,c-17,n})end
h.solid(c-22,f-8,44,8)if a.put==2 then h.box(c-40,f,80,9)end
local l,n=O(bp,210,-r);h.ball(l,n,5,1);h.ball(l,n,15,2)
local B,q=bF(304,0);dp(B,q-r,r)elseif a.put==2 then local c,f=bF(150,0);h.box(c-40,f-2,80,9)end
local d5=a.where==2 and 6 or 0
do local c,f=O(bp,0,-r+d5);dp(c,f,r)end
if not au then local c,f=O(bp,210,-r+d5);dp(c,f,r,true)end
local function ch(c,dC,bK)local m={};for d=0,12 do local j=ap+d*ap/12;m[#m+1]=c+ad(j)*dC;m[#m+1]=bK+ab(j)*dC end;return a3(table.unpack(m))end
if de then
h.shape(ch(0,50,-38),4);h.shape(ch(210,50,-38),4);v(1,44,-34,166,-34,166,-27,44,-27)an(250,-98,12,2);an(250,-98,5,1);v(1,244,-86,250,-86,250,-60,244,-60)v(3,-24,-92,-24,-126,24,-126,24,-92);v(3,34,-92,34,-126,84,-126,90,-92)h.path(a3(29,-130,29,-40));h.path(a3(94,-86,94,-40));v(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do h.path(a3(124+d*13,-82,124+d*13,-52))end
v(1,232,-96,240,-96,240,-40,232,-40)v(1,-44,-140,104,-140,108,-132,-44,-132)v(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
h.shape(ch(0,42,-26),2);h.shape(ch(210,42,-26),2)
an(256,-56,8,2,9);v(1,-66,-62,-58,-62,-58,-50,-66,-50)v(1,236,-36,270,-36,270,-27,236,-27);v(1,-74,-36,-44,-36,-44,-27,-74,-27)v(3,12,-82,30,-112,72,-112,72,-82);v(3,79,-82,79,-112,116,-112,150,-82)h.path(a3(76,-116,76,-30));h.path(a3(154,-78,150,-30));v(1,84,-70,100,-70,100,-66,84,-66);v(1,12,-70,28,-70,28,-66,12,-66)
h.path(a3(-60,-58,250,-56))v(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local dG,dH=O(b3,-124,0)for j=0,3 do h.path({8,dH+j+(8-dG)*b3,471,dH+j+(471-dG)*b3})end
if a.where==1 then local c,f=bF(318,0);h.solid(c-3,f-62,5,62);h.shape({c-22,f-62,c,f-100,c+22,f-62},2);h.shape({c-9,f-68,c+9,f-68,c+9,f-80},1)
elseif a.where==2 then for d,g in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do h.ball(g[1],g[2],g[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local c,f=20+d*31,146+d*47%90;h.path({c,f,c-7,f+16})end
else for d=0,3 do h.solid(40+d*120,396,56,5)end end
for d=0,2 do local c=28+d*170;local f=158+d*47%30;h.path({c,f,c+10,f-8,c+20,f})end
h.hill(150,340,130,70);h.hill(370,340,150,96)end
end}