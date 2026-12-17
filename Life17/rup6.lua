return{[1]=function(P,cH,d,G,w,b,F,cO,ev,ew,ae,cT,D,z,H,U,cp,da,ac,d4)
return function(dm)local I,l=F.S(b.hero),b.person
local a5,cz=G.boss(I)if#w.gang<1 and dm~=3 then b.err=d('˙^⁄€˘RC»G˜yLMCˆ.');return false end
if not ev(28,180)then return false end
return P.tx(function()w.last=ac();l.energy=l.energy-28
local dT=cT()+da(l)/2+cO()+(w.turf[I]or 0)/4
local k
if dm==2 then
if D(100)<=b.Odds.calc(34+z(w.rep/3),{{k=5,w=5},{k=4,w=2}})then local s=12+D(10);w.turf[I]=U(90,(w.turf[I]or 0)+s);k=a5..d('⁄DZPi ‰]G–ßhﬂF≈A∆.')
else cp(-2);k=a5..d('PJFK=qƒZPÙP —ÑÀ.')end
elseif dm==1 then
d4(I,12)if D(100)<=ae(50+dT-cz,8,92)then local s=18+D(14);w.turf[I]=U(100,(w.turf[I]or 0)+s);cp(4);k=d('˝C€˘ BiG–§[Ai“LIsˆ*E tWV.')
else l.health=H(5,l.health-10-D(12));w.turf[I]=H(0,(w.turf[I]or 0)-10);for T,E in ipairs(w.gang)do E.l=E.l-8 end;k=d('˙DÒ◊OG')..a5..d('@C…ƒS @^.')end
else
d4(I,35)if D(100)<=ae(22+dT-cz/2,5,80)then
w.kills=w.kills+1;w.dead[I]=(w.dead[I]or 0)+1;w.turf[I]=U(100,(w.turf[I]or 0)+45);cp(14);l.stress=ae(l.stress+30,0,100);w.ghost=ac()+8+D(20)k=a5..d('ÕÊC…o —ç⁄€˘G¯BKe[ÕE]E˘NVFACYSA∆d.')
if b.Past then b.Past.add(F.title(F.Cities()[I])..d('fDHEoB€˘RCDJ.'),true)end
if ew(I,d('–£'),200,100,15)then k=k..d(' ¿X˘“ÁCYS.')end
elseif D(100)<=22 then l.health,l.alive,l.deathCause=0,false,'violence';l.deathNote=a5..d(' JPdG˜R„Õ⁄CY~oÚ.');cH.checkDeathBio();return true
else l.health=H(4,l.health-35);cp(-3);w.vend=ac()+5+D(12);k=a5..d('PZqsKZGıd“ÁCz‘IsQ.')end
end
if(w.turf[I]or 0)>=100 and not w.crown then w.crown=true;if b.Past then b.Past.add(d('–£€˘ﬁeB')..F.title(F.Cities()[I])..d('“LI .'))end end
b.log(d('–£˘'),k);b.err=k
return true
end)end
end,
[2]=function(P,d9,d,G,ek,w,C,b,F,cO,cT,z,eP,da,B)
return function()local l,I=b.person,F.S(b.hero)local v=I and F.Cities()[I];if v and v.ghost then I=nil end
b.header(d('–£˘'),G.title()..(w.kills>0 and d('·ÎV√A')..w.kills or''))
b.bar(80,d('–òÎ€˘'),w.rep,100);b.bar(108,d('ı&&CK€˘'),eP(I),100)b.text(16,134,d('–†⁄ ThDOœW◊FBO&˘hÛ'),448,16)
b.tabs({d('˝'),d('–ë'),d('–†')})if not I then b.wrap(d('ı ÃﬁO÷‹G–ëSA+œ.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,d('˛'),G.pocket)
b.btn(164,206,152,50,d('–õ'),G.shoplift)b.btn(320,206,152,50,d('¿'),G.mug)local aP,bo=b.Odds.caught(I,14)b.text(16,259,d('¿ˆ: ')..aP..d('  100 ¬∑ ')..b.Odds.why(bo,2),448,15)b.bold(16,277,d('–óJ’IÙ@^· 2,5Ù'),448,17)
for e,y in ipairs(G.DWELL)do b.btn(8+(e-1)%2*236,298+z((e-1)/2)*60,228,54,C(y[1]),function()G.scout(e)end)end
b.bold(16,424,d('–ëÊCSEÕË'),448,18)if w.pick then
for e,g in ipairs(ek)do b.btn(8,450+(e-1)*58,464,52,C(g[1]),function()G.big(w.pick,e)end)end
b.btn(8,626,464,52,d('¿'),function()w.pick=nil end)else
for e,n in ipairs(d9)do b.btn(8,450+(e-1)*58,464,52,C(n[1])..d(' ¬∑ ˆ ')..e..d(' ¬∑  ')..b.dollars(B(n[3]*1.4)),function()w.pick=e end)end
b.text(16,634,d('–óBDE»@EDBFBM= uEÊÛ'),448,16)end
elseif b.filter==2 then
local f=206
for e,E in ipairs(w.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=E.n,cid=E.c or 1,fem=E.f,craftId=1},E.l<35 and 2 or nil)
b.bold(72,f+6,E.n,200,19);b.text(72,f+32,d(' ')..E.s..d('·PL]DI')..E.l,270,17)b.btn(352,f+7,112,44,d('ı'),function()P.tx(function()table.remove(w.gang,e)end)end);f=f+63
end
b.text(16,f+2,d('–ò‹R+Sf')..b.dollars(w.inc or 0)..d('rCX'),448,17);f=f+28
if#w.gang<5 then
for T,E in ipairs(G.recruits(I))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=E.n,cid=E.c,fem=E.f,craftId=1})b.bold(72,f+6,E.n,200,19);b.text(72,f+32,d(' ')..E.s..d('· ¡P*]'),270,17)
b.btn(332,f+7,132,44,d('ı ¬∑ ')..b.dollars(E.s*2),function()G.hire(E)end);f=f+63 end end
end
else
local a5,cz=G.boss(I);local q=w.turf[I]or 0
b.bar(214,F.title(v),q,100)local f=b.wrap(q>=100 and d('–ìePG¿ÍBƒ ÃIAˆAASF&w…KM.')or d('–•o⁄€˘f')..a5..d('G–ïEZB')..cz..d(',  ')..B(cT()+da(l)/2+cO())..'.',246,444,25,3)+8
if q<100 then
b.btn(8,f,464,56,d('›Ã÷ŒEˆ'),function()G.fight(1)end)b.btn(8,f+62,464,56,d('˝‹VjM= EOS'),function()G.fight(2)end)b.btn(8,f+124,464,56,d('–£ ...'),function()b.confirm(d('¿A∆D◊?'),d('–úÁŸK”Ii^G¿X˘ÕN pQFB]ˆ*zÚWœ.'),function()G.fight(3)end,d('–ò'))end)
end
f=f+(q<100 and 190 or 6)b.btn(8,f,464,56,d('¯J&r€˘f')..(w.cop[I]and d('∆ hDe')or b.Power.knownChief(I)==false and d('')or d('KVjM')),G.bribe)f=f+70
for a,g in pairs(w.turf)do if f<650 then b.text(16,f,F.title(F.Cities()[a])..': '..g..d('  100 ¬∑  ')..b.dollars(G.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(d('–¢AeBKPiFAdRVÚﬂe¡⁄€˘.'),f+4,444,22)end
end
b.bottom(b.back)end
end,
[3]=function(d,ae,D,L,H)
return function(a,eU)a.al=ae(a.al+eU-4,0,100);a.dz=H(0,a.dz-1)if a.al>=100 then L(0,d('–ïE≈Ì[‰B G˚ıir?¸ ıu DJ UI.'));return end
if a.al>=50 and a.st>=1 and D(100)<=a.al-25 then
if a.st==3 then L(0,d('˙ ”*ET”FBS¡Õ⁄CPdP ≈G˛ujWD”.'));return end
a.st,a.al=0,a.al+8;a.msg=d('˙ ”W*ET”qsDŒ”=Gı¡W[J.')end
a.pos=a.pos+1
if a.pos>=a.stop then a.quit=1;L(0,d('–ïE‡ËVTG˙PSFS¡PSP√CR.'))end
end
end,
[4]=function(ec,V,d,bI,C,eo,b,K,U,e_,e4)
return function(a,f)if not a.tr then V.purse.new(a,a.lv or 1)end
local s=U(e4(a),8)b.bold(16,f,d('¿ÚIL+'),200,19);b.text(190,f+2,d('tP~÷L’ ')..(a.stop-a.pos),240,17)
f=f+40
for e=0,s-1 do local g=a.pos+e;local c=12+e*57
if g<=a.stop then e_(c,f,a.tr[g]);b.text(c-2,f+54,C(eo[a.tr[g]]),60,14,true)if g==a.stop then b.ink(c+4,f+70,48,3)end
else b.text(c,f+22,'?',56,20,true)end
end
b.box(10,f+6,58,48);b.box(11,f+7,56,46)
f=f+80
b.card(8,f,160,170);b.Face.who(16,f+8,1.35,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local ad,aC=196,f+6
b.box(ad,aC,268,158);b.line(ad+134,aC,ad+134,aC+158)if a.st==0 then for e=0,2 do b.ink(ad+140,aC+30+e*44,10,10)end
else b.line(ad+134,aC,ad+190,aC+60);b.line(ad+190,aC+60,ad+134,aC+158)end
b.box(ad+160,aC+92,80,46);b.ink(ad+160,aC+92,80,3)if a.st>=2 then for e=0,1 do b.ink(ad+186+e*14,aC+64,6,40)end end
if a.st>=3 then b.ink(ad+176,aC+74,48,24);b.cut(ad+196,aC+80,8,6)end
f=f+180
b.bar(f,d('¿'),a.al,100)local eV=V.purse.noise(a)b.text(16,f+28,d('–® ≈Adf')..eV..d(' (Ì‰ N ')..ec[a.tr[a.pos]]..')'..(a.dz>0 and d('FuWYMÎd')or''),448,17)
if a.msg then b.wrap(a.msg,f+52,444,22,2)end
f=f+96
b.btn(8,f,464,66,C(bI[a.st+1])..' ¬∑ '..a.st+1 ..'/4',K(function()V.purse.work(a)end))b.btn(8,f+72,228,60,d('–ñ'),K(function()V.purse.wait(a)end))b.btn(244,f+72,228,60,d('˙ ¬∑ ')..a.ds,K(function()V.purse.talk(a)end))
end
end,
[5]=function(cK,b,ac,cw)
return function(I)local aB,av,cm={},{},b.current()for e=1,24 do
local x=cw(I*37+e,981+ac(),#cK);local M=cK[x];local E=M[9]local cV=#aB==3
if not av[x]and b.year>=(M[12]or 0)and(not E or E[1]<=E[2]and cm>=E[1]and cm<=E[2]or E[1]>E[2]and(cm>=E[1]or cm<=E[2]))and(M[10]~=nil)==cV then av[x]=true;aB[#aB+1]=M;if#aB==4 then break end end
end
if#aB<4 then for T,M in ipairs(cK)do if M[10]and cw(I+ac(),985,4)==1 then aB[#aB+1]=M;break end end end
return aB
end
end,
[6]=function(P,as,aF,d,w,b,F,bg,cQ,H,ac)
return function(bT)local l,I,M=b.person,F.S(b.hero),cQ(bT)if not I or not M then return false end
if w.day==ac()then b.err=d('˙∆KOYÌ@UGÏB‘ÌNRV.');return false end
if l.energy<M[6]+6 then b.err=d('¯CQNÕ~HDG›MÃ.');return false end
if as.cur and not as.cur.stars then b.screen='hands';return false end
if not bg.spend(M[5])then return false end
return P.tx(function()w.day=ac();l.energy=l.energy-M[6];l.satiety=H(0,l.satiety-5)
local ba=aF.craftLevel(l,M[8])>=45 and 3 or aF.craftLevel(l,M[8])>=15 and 2 or 1
return as.gig(M[4],{id=bT,c=I,lv=ba,dark=M[10]and 1 or nil,back='gigs'})end)end
end,
[7]=function(aF,d,G,S,w,C,b,cQ,U,B)
return function(a,bb)local p,l=a.gig,b.person
if G.ENDS[p.id]then return G.ENDS[p.id](a,bb,p)or''end
local M=cQ(p.id);if not M then return''end
w.n=w.n+1
local s=B(G.pay(p.c,M)*({0.25,0.75,1,1.35})[bb+1]*(S.has('deft')and 1.25 or 1))if a.quit then s=0 end
l.cash=l.cash+s
local k=s>0 and d('ÏQZA')..b.dollars(s)..'. 'or d('¯CsQZG')local aQ=({0,1,2,3})[bb+1];if aQ>0 then aF.gainCraft(l,M[8],aQ);k=k..aF.craftName(M[8])..' +'..aQ..'. 'end
if bb==3 then l.mood=U(100,(l.mood or 60)+6);if not M[10]then b.Politics.addFame(p.c,2);k=k..d('˙PdﬁVj»G')end end
if M[10]then
local y=M[10];b.Street.name(1)local co=S.caught(p.c,y[2]+(bb==0 and 14 or bb==3 and-8 or 0))if S.hit(co)then b.EduLaw.openCase(p.c,C(y[1]),y[3],y[4],4);b.Politics.addFame(p.c,-6);k=k..d('ıH*z¡⁄DVG–ëNW.')else k=k..d('¯w&ŒE…S.')end
end
b.log(d('¿~OYT'),C(M[2])..(s>0 and': '..b.dollars(s)or'')..'.')return k
end
end,
[8]=function(ed,d,G,S,w,C,b,F,z,ac,B)
return function()local I=F.S(b.hero);local v=I and F.Cities()[I]if not v or v.ghost then b.screen='map';return end
b.header(d('¿~OY'),F.title(v)..d('·@‘ÌUN= T@U'))local f=b.wrap(w.day==ac()and d('¯BŒ~P YOYJGÏBK=RVC.')or d('–ßt CONFtÕÊCsQ»G˙∆OYB@U.'),72,444,22,2)+8
for T,M in ipairs(G.offers(I))do
b.card(8,f,464,114,function()G.take(M[1])end)b.bold(20,f+8,C(M[2]),330,20);b.bold(352,f+8,d(' ')..b.dollars(B(G.pay(I,M)*1.35)),112,19)b.wrapAt(C(M[3]),20,f+36,436,21,2)local j=M[5]/60;b.text(20,f+88,(j%1==0 and z(j)or z(j)..(b.ru and',5'or'.5'))..d('Ù·Õ~HDI-')..M[6]..' ¬∑ '..C(ed[M[4]])..(M[10]and d('·rˆf')..S.caught(I,M[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,d('˜’u[ OY'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[9]=function(aY,d,w,b,F,ac)
return function(at)local l,I=b.person,F.S(b.hero);local v=I and F.Cities()[I]if not v or v.ghost then return false,d('˝O= ÃI…ﬂt.')end
if v.class<aY[at][4]then return false,d('–†oB —ç^ﬁeCN.')end
if ac()-w.last<5 then return false,d('˜oAˇ¡RC€G˝@Ef').. 5-(ac()-w.last)..'.'end
if b.Maim and b.Maim.any(l)then return false,d('ıO⁄@ÔAKJPi*:ÎoRS.')end
if l.inj then return false,d('˜“ORCƒD».')end
if l.health<45 then return false,d('ıO⁄@ÔATNﬁXVfeÈUC45.')end
if l.energy<35 then return false,d('¯ŸYÕ 35Õ~HD.')end
return true
end
end,
[10]=function(P,aF,d,G,S,w,C,b,F,bg,ac,B)
return function(at,b4)local ay,E=G.can(at);local l,I=b.person,F.S(b.hero)if not ay then b.err=E;return false end
b4=b4 or 0
if l.cash<b4 then b.err=d('¯CQNÎDÀ.');return false end
if not bg.spend(120)then return false end
return P.tx(function()local s,bB,c7=G.foe(at)local eB=aF.craftLevel(l,24)l.cash=l.cash-b4;l.energy=l.energy-22;w.last=ac()w.f={k=at,c=I,n=s,lv=c7,st=b4,pay=G.prize(I,at),rd=1,ex=1,hp=60+S.s(2)*5+S.s(1)*2,br=50+S.s(2)*6,ehp=B(60+c7*7),ebr=B(50+c7*6),pt=0,ept=0,cr=eB,
say=C(bB[1])..d(': ')..C(bB[2])..'.'}w.f.mh,w.f.mb,w.f.meh,w.f.meb=w.f.hp,w.f.br,w.f.ehp,w.f.ebr
G.think();b.screen='fight';return true
end)end
end,
[11]=function(P,dq,aY,d,G,eg,S,w,C,b,ae,D,H,U,cq,B)
return function(E)local o,l=w.f,b.person
if not o or o.over then return false end
return P.tx(function()local u=aY[o.k][3]local e=eg[E][o.m]local m,n=e[1],e[2]if E==4 and S.has('duck')and o.m~=4 then n=n*0.4;m=m+0.15 end
local a1=(S.s(1)*u[1]+S.s(3)*u[3]+S.s(2)*0.3*u[2])*0.95+o.cr/14+3
local c1=o.lv*2.15+4
if o.br<15 then a1=a1*0.6 end;if o.ebr<15 then c1=c1*0.6 end
if S.has('fist')then a1=a1*1.25 end
m,n=B(m*a1*(80+D(40))/100),B(n*c1*(80+D(40))/100*(1-(S.s(3)-5)*0.03))o.ehp,o.hp=H(0,o.ehp-m),H(0,o.hp-n);o.pt,o.ept=o.pt+m,o.ept+n
o.br=ae(o.br-dq[E],0,o.mb);o.ebr=ae(o.ebr-dq[o.m],0,o.meb)local eQ=b.lower(C(cq(o)[o.m]))o.say=d('ı: ')..b.lower(C(cq(o)[E]))..d('. ˙: ')..eQ..'. '..(m>0 and n>0 and d('˝‡J‘Iyft ')..m..d(',  ')..n..'.'or m>0 and d('¿! –ï -')..m..'.'or n>0 and d('¿HDZf-')..n..'.'or d('¿€ÌNPL”IU.'))
if o.ehp<=0 then return G.over(true,true)elseif o.hp<=0 then return G.over(false,true)end
o.ex=o.ex+1
if o.ex>5 then o.ex=1;o.rd=o.rd+1;o.br=U(o.mb,o.br+18+S.s(2)*2);o.ebr=U(o.meb,o.ebr+24);o.hp=U(o.mh,o.hp+S.s(2))if o.rd>3 then return G.over(o.pt>o.ept,false)end
o.say=o.say..d(' –ì. –† ')..o.rd..'.'end
G.think();return true
end)end
end,
[12]=function(cI,aF,aY,d,S,w,C,b,D,z,H,U,B)
return function(bp,c3)
local o,l=w.f,b.person
local k
o.over,o.win=true,bp
b.Politics.addFame(o.c,o.k<3 and(bp and 3 or 1)or 0)if not o.quit then aF.gainCraft(l,24,bp and 3 or 1);S.grow(o.k==2 and 1 or 3,8);S.grow(2,6);S.xp(bp and 8+o.n*4 or 5)end
local c2=B((1-o.hp/o.mh)*26*aY[o.k][5]*(S.has('nine')and 0.7 or 1))
l.health=H(6,l.health-c2)if bp then
w.w=w.w+1;w.r[o.k]=U(9,w.r[o.k]+1);local s=o.pay+o.st*2;l.cash=l.cash+s;w.won=w.won+s
l.mood=U(100,(l.mood or 60)+12)k=(c3 and d('˙ MqMN iG')or d('˜rP ≈ÀG'))..d('ı ')..b.dollars(s)..'.'
if o.n==9 and not w.ch[o.k]then w.ch[o.k]=true;if b.Past then b.Past.add((o.k==3 and d('¿LƒPrJ DOœf')or d('–ßtu DOœf'))..b.lower(C(aY[o.k][1]))..'.',true)end;k=k..d(' ›Ùtu!')end
else
w.l=w.l+1;if w.r[o.k]>0 and D(2)==1 then w.r[o.k]=w.r[o.k]-1 end
local s=o.k<3 and not o.quit and B(o.pay*0.3)or 0;l.cash=l.cash+s
k=(c3 and d('¿YXÍ ÓJ=Õ€FtP@JG')or d('˜rÙˆ ≈ÀG'))..(s>0 and d('–óBS‡I')..b.dollars(s)..'.'or'')
if c3 and D(100)<=20+o.n*3+(o.k==3 and 20 or 0)-(S.has('nine')and 15 or 0)and b.Body then local E=b.Body.hurt(l,({'ribs','head','arm'})[D(3)],d('–ëhsuZ= OFt⁄Â.'));if E then k=k..' '..E end end
end
if c2>0 then k=k..d(' –ó -')..c2..'.'end
if o.k==3 then
if b.Street then b.Street.name(bp and 2 or 1)end
if S.hit(z(S.caught(o.c,8)/2))then b.EduLaw.openCase(o.c,d('¯suœC'),B(20+o.pay),8,5);k=k..d(' ˙ÿ ! ı*LpJFNW.')end
end
b.log(C(aY[o.k][1]),C(cI[o.n][1])..': '..(bp and d('')or d(''))..'.')o.say=k
return true
end
end,
[13]=function(d8,P,b,z,H,U,B)
return function(c,f,y,cu,es,dW)local b={ink=function(m,n,u,j)dW(m,n,u,j,1)end,cut=function(m,n,u,j)dW(m,n,u,j,0)end}local i=cu==4 and-16 or cu==2 and 10 or cu==3 and-4 or 0
local ai=d8[cu]local function aw(aH,Z,dD,eW,dL)
local dh={}local function dI(g)if dL==1 then b.ink(g[1],f+g[3],g[2],g[4])else b.cut(g[1],f+g[3],g[2],g[4])end end
local am,cv={},{}for e=1,#aH do
local g=aH[e];local m,n={},{};am[e],cv[e]=m,n
for s=0,8 do
local v=s/8;local cU=g[2]+(g[5]-g[2])*v;local b0=g[3]+(g[6]-g[3])*v+eW;local X=g[1]+(g[4]-g[1])*v
if b0>0 then
for t=H(Z,Z+2*z((cU-b0-Z)/2)),U(dD,z(cU+b0)),2 do
local j=t-cU;local u=b0*b0-j*j
if u>0 then u=u^0.5;if not m[t]or X-u<m[t]then m[t]=X-u end;if not n[t]or X+u>n[t]then n[t]=X+u end end
end
end
end
end
P.V.pause(12)for t=Z,dD,2 do
local k={}
for e=1,#aH do local m=am[e][t];if m then
local s=#k+1;while s>1 and k[s-1][1]>m do k[s]=k[s-1];s=s-1 end
k[s]={m,cv[e][t]}end end
local s,x=1,0
while s<=#k do
local m,n=k[s][1],k[s][2]while k[s+1]and k[s+1][1]<=n do s=s+1;n=H(n,k[s][2])end
s=s+1
local ad,u=B(y>0 and c+m or c-n),H(1,B(n-m))
x=x+1
if dL<3 then
local g=dh[x]if g and g[3]+g[4]==t and math.abs(g[1]-ad)<=1 and math.abs(g[2]-u)<=2 and g[4]<8 then g[4]=g[4]+2
else if g then dI(g)end;dh[x]={ad,u,t,2}end
elseif t%6==0 then local r=H(2,B(u*0.42));b.ink(y>0 and ad or ad+u-r,f+t,r,1)end
end
end
for T,g in pairs(dh)do dI(g)end
end
local bW={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,i*0.5,30,15},{i*0.5,30,15,i,6,18},{i-8,2,9,i+12,2,9},{i+2,-6,8,i*1.2+6,-20,7},{i*1.3+7,-32,15,i*1.3+11,-22,10},{i*1.3+21,-27,3,i*1.3+24,-24,3}}
local cf={{ai[7]+i,ai[8],9,ai[9]+i-4,ai[10],7},{ai[9]+i,ai[10],11,ai[9]+i+4,ai[10],11}}local bK={{ai[1]+i,ai[2],10,ai[3]+i,ai[4],7},{ai[3]+i,ai[4],7,ai[5],ai[6],6},{ai[5],ai[6],12,ai[5]+5,ai[6],11}}if es then
aw(cf,-20,30,2,2);aw(cf,-20,30,0,1)aw(bW,-50,144,2,2);aw(bW,-50,144,0,1)
aw(bK,-36,32,3,2);aw(bK,-36,32,0,1)for e=0,5 do b.cut(c+(i*0.6-14+e)*y-(y<0 and 10 or 0),f+12+e*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*y-1,f+54,3,18);for e=0,3 do b.cut(c+17*y-(y<0 and 6 or 0),f+74+e*5,6,1)end
b.cut(c+B(i*1.3+15)*y-2,f-32,4,2)
for e=0,3 do b.cut(B(c+(ai[5]+2)*y)-4,B(f+ai[6]-7+e*2),7-e,1)end
else
aw(cf,-20,30,2,1);aw(cf,-20,30,0,2)aw(bW,-50,144,2,1);aw(bW,-50,144,0,2);aw(bW,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+B(i*1.3+15)*y-2,f-33,4,3)
local aL=c+B(i*1.3+4)*y;for e=0,11 do local u=z((225-(14-e*2)^2)^0.5);local r=e<4 and u*2-e*2 or 12-e;b.ink(y>0 and aL+2-u or aL-2+u-r,f-46+e*2,r,2)end
aw(bK,-36,32,2,1);aw(bK,-36,32,0,2);aw(bK,-36,32,-1,3)end
end
end,
[14]=function(P,cI,aY,d,G,w,C,en,b,dC,z,H,cq,B)
return function()local o=w.f
if not o then b.screen='ring';return end
if not o.over and b.Rules.gate('fight')then return end
local bB=cI[o.n]b.header(C(aY[o.k][1]),o.over and(o.win and d('')or d(''))or d(' ')..o.rd..d('  3·WQÌ')..o.ex..d('  5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,C(bB[1]),224,18)local function cg(c,f,q,E,cV)b.box(c,f,220,14);local s=B(216*q/H(1,E));if cV then b.ink(c+2,f+2,s,10)else for g=0,s-2,4 do b.ink(c+2+g,f+2,2,10)end end end
cg(16,90,o.hp,o.mh,true);cg(244,90,o.ehp,o.meh,true);cg(16,108,o.br,o.mb);cg(244,108,o.ebr,o.meb)
b.text(16,124,d(' ')..o.hp..d('·@&C')..o.br,220,15);b.text(244,124,d(' ')..o.ehp..d('·@&C')..o.ebr,224,15)b.Pen.hall(o.k)dC(162,248,1,o.pose or 3,true);dC(318,248,-1,o.over and 3 or o.tl,false)
if b.dry then return end
if o.over then
b.wrap(o.say,424,444,27,6)b.btn(8,610,464,70,d('–£  '),function()P.tx(function()w.f=nil end);b.screen='ring'end);b.backFn=function()P.tx(function()w.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(o.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,d('˜ ')..C(en[o.tl])..'.',448,18)for e,s in ipairs(cq(o))do b.btn(8+(e-1)%2*236,514+z((e-1)/2)*60,228,54,C(s),function()o.pose=e;G.act(e)end)end
b.btn(8,638,464,48,d('˜'),G.yield)
b.bottom(function()b.err=d('–ò oBƒ~»rCu.')end)end
end,
[15]=function(d,br,b,F,D,L,c5)
return function(a)a.ct=a.ct or{}
local s=c5(a);a.blood=a.blood-s;a.lost=a.lost+s
for e=1,#br do if a.v[e]==2 then a.ct[e]=(a.ct[e]or 0)+1;if a.ct[e]>=3 then a.v[e]=1;a.msg=d('ÏW‘Ê”F‘WVBHM.')end end end
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=d('–ëÊ]hY‰ﬁÿBA„ZFXEAˇ¡.')end end
if a.blood>0 then return end
a.blood=0
if D(10)<=4 then if b.Politics then b.Politics.addFame(F.S(b.hero)or 1,-3)end;L(0,d('˜L˘C‡ËVZ‘G›@XESAﬂjjC^W*JwÊ].'))
else L(0,d('¿z‘Is‰IO”q«DŒG–ëÊ]PZFƒ“ÁFŸ…O.'))end
end
end,
[16]=function(d,br,b,D,L,cn)
return function(a)if a.st>=3 then for e=1,#br do if a.v[e]==1 or a.v[e]==2 then b.err=d('¯S sQ:W[JBLMCC‘.');return end end end
a.st=a.st+1
if a.st==5 then L(a.blood>=70 and 3 or a.blood>=48 and 2 or a.blood>=25 and 1 or 0,a.blood>=25 and d('¿‘+&hDÍG–ëÊ]*H”=qK„Z ˇG–©AKÌS.')or d('ÏZFŸÊ]E’AK TS&˘iFAD@XEXJ.'));return end
a.msg=nil
local s=({2,3,2,0})[a.st]+(a.st<4 and D(4)<a.lv and 1 or 0)for T=1,s do local bR={};for e=1,#br do if a.v[e]==0 then bR[#bR+1]=e end end
if#bR>0 then local e=bR[D(#bR)];a.v[e]=1;a.s[e]=D(3)end end
cn(a)end
end,
[17]=function(N,h,W,_,af,Y)
return function(a)local c,f=240,284;local k=a.st
local m,n=({[0]=0,122,140,140,122})[k],({[0]=0,26,62,62,24})[k]local function c6(l,g)local v={};for e=0,11 do local i=e/12*2*af;v[#v+1]=c+l*_(i);v[#v+1]=f+g*Y(i)*(W(_(i))>0.8 and 0.7 or 1)end;return h.soft(v,1)end
if k==2 or k==3 then
for i=-1,1,2 do for g=-1,1,2 do local aL=c+g*62
h.shape({aL-5,f+i*44,aL+5,f+i*44,aL+5,f+i*112,aL-5,f+i*112},2);h.shape({aL-15,f+i*112,aL+15,f+i*112,aL+15,f+i*119,aL-15,f+i*119},1)end end
if k==2 then
local e=a.case
if e==1 then h.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif e==2 then h.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif e==3 then for g=0,4 do h.ball(c+_(g*1.26)*13,f+Y(g*1.26)*9,2)end;h.ball(c,f,24,2,17)elseif e==4 then h.ball(c+4,f+2,17,3);else h.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for g=-2,2 do local X=c+g*44;h.shape({X-30,f+26,X-26,f+2,X,f-10+g%2*8,X+26,f+4,X+30,f+28,X,f+38},3,2)end
for g=-1,1 do local X=c+g*50;h.shape({X-32,f-8,X-24,f-34,X+4,f-42,X+30,f-30,X+32,f-6,X,f+2},3,2)end
end
if k>0 then
if k==4 then for e=-4,4 do local X=c+e*24;h.path({X-5,f-13,X+5,f+13});h.path({X+5,f-13,X-5,f+13})end;h.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
h.shape(c6(m,n),k==1 and 4 or k==4 and 2 or 1)h.shape(c6(m+7,n+7),2);h.shape(c6(m+16,n+15),4)else for e=0,11 do local A=c-118+e*21;h.path({A,f+Y(e*0.6)*2,A+11,f+Y(e*0.6+0.3)*2})end end
for i=-1,1,2 do h.path({c+i*30,f-104,c+i*80,f-98,c+i*128,f-80,c+i*164,f-50});h.path({c+i*150,f+70,c+i*176,f+40,c+i*186,f+8})end
h.shape(h.oval(c,f,208,122,26),2)for e=0,43 do local i=e/44*2*af;local t=1.06+e%3*0.07;h.path({c+_(i)*212,f+Y(i)*126,c+_(i+0.04)*212*t,f+Y(i+0.04)*126*(t+0.03)})end
h.mark(h.oval(c,f,216,129,26))N.hatch(8,152,472,152,472,418,8,418,12);h.box(8,152,463,266)
end
end,
[18]=function(ea,V,d,h,br,bI,C,b,K,ey,_,z,c5,U,cn,eX,af,B,Y)
return function(a,f)b.bar(f-4,d('˜ZÕÊ]'),a.blood,100);b.bar(f+26,d('˜ '),a.sleep,20)local J=b.oy
h.show('cut'..a.st..a.case,8,152,471,418,function()eX(a)end)b.oy=0
for e,k in ipairs(br)do if a.v[e]>0 then
local c,r=240+k[1],284+k[2]for g=-20,20,2 do local u=B((1-(g/22)^2)^0.5*27);b.cut(c-u,r+g,u*2,2)end
for g=0,4 do b.g:polyline({c-25,r-7+g,c-8,r-3+g,c+6,r-1+g,c+25,r+5+g})end
for g=0,2 do b.g:polyline({c-4,r-2+g,c+4,r-11+g,c+12,r-15+g});b.g:polyline({c+4,r+2+g,c-3,r+10+g,c-10,r+13+g})end
if a.v[e]==1 then
for g=0,1 do local l={};for i=0,24 do l[#l+1]=B(c+_(i*af/12)*(29+g));l[#l+1]=B(r+Y(i*af/12)*(22+g))end;b.g:polyline(l)end
for g=1,a.s[e]do local m=c+(g-(a.s[e]+1)/2)*15;b.cut(m-7,r+23,14,20);for t=0,7 do local u=t<5 and 2+t*2 or 14-t;b.ink(m-z(u/2),r+25+t*2,u,2)end end
elseif a.v[e]==2 then
for g=0,2 do b.line(c-12+g,r-26,c+5+g,r+10);b.line(c+12+g,r-26,c-5+g,r+10)end
for i=-1,1,2 do local l={};for t=0,8 do l[#l+1]=B(c+i*15+_(t*0.7854)*7);l[#l+1]=B(r-32+Y(t*0.7854)*7)end;b.g:polyline(l)end
else for g=-2,2 do b.line(c+g*2-2,r-9,c+g*2+2,r+9)end end
if a.v[e]<3 then b.hit(c-34,r-30,68,62,K(function()V.cut.tap(a,e)end),'vessel '..e)end
end end
b.oy=J
f=408
local s=c5(a)b.wrap((a.msg and a.msg..' 'or'')..(s>0 and d('–óB~⁄~MWZf')..s..'. 'or'')..d('˜y~œ sVf')..ey(a)..'.',f,412,22,2)
local k=bI[a.st+1]b.btn(8,462,464,66,a.st+1 ..d('  5. ')..C(k)..(a.st==2 and C(ea[a.case])or''),K(function()V.cut.step(a)end))b.btn(8,536,228,60,d('˛˘ ¬∑ ')..a.drip,K(function()if a.drip>0 then a.drip=a.drip-1;a.blood=U(100,a.blood+20);a.msg=d('–©¡AKHVS.');cn(a)else b.err=d('˛S&˘ÕÊCN.')end end))
b.btn(244,536,228,60,d('–≠—Ñ ¬∑ ')..a.ether,K(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=U(20,a.sleep+5);a.blood=a.blood-4;a.msg=d('˝&CH]F“Û');cn(a)else b.err=d('–≠—ÑﬂuZ=.')end end))
b.text(16,604,d('˛˘:  +20. –≠—Ñ:  +5 ,  -4.'),448,17)end
end,
[19]=function(d,cc,h,C,b,K,L,z,H,eY,B)
return function(a,f)b.text(16,f-4,d('¯: ')..a.n..d('  ')..a.last..d(' ¬∑  ')..a.bad..d('  4'),400,19)
h.show('piano',8,114,471,380,eY)local J=b.oy;b.oy=0
local aa=a.look and a.q or a.put;local s=a.look and a.n or#a.put
local ad,bY
for e=1,s do
local c,r=54+(aa[e]-1)*93,152+z((e-1)*190/H(1,a.n-1))if ad then local y=H(1,((c-ad)^2+(r-bY)^2)^0.5);local m,n=(c-ad)/y,(r-bY)/y;for g=18,y-22,9 do b.line(ad+m*g,bY+n*g,ad+m*(g+4),bY+n*(g+4))end end
for g=-15,15 do local u=B((1-(g/16)^2)^0.5*16);b.ink(c-u,r+g,u*2,1)end
for g=-11,11 do local u=B((1-(g/12)^2)^0.5*12);b.cut(c-u,r+g,u*2,1)end
b.bold(c-15,r-12,tostring(e),30,20,true)ad,bY=c,r
end
b.oy=J
f=362
for e=1,5 do local c=8+(e-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if e>1 and e~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,C(cc[e]),92,21,true)if not a.look then b.hit(c,f,92,178,K(function()local x=#a.put+1
if a.q[x]~=e then
a.bad=a.bad+1;a.put,a.look={},1;a.note=d('¯CfKC^LB')..x-1 ..d(' ¡ ')..C(cc[a.q[x]])..'.'
if a.bad>3 then L(0,d('¿€ÌsJBOFtP suZG–òP€◊D.'))end
return
end
a.put[x]=e;a.note=nil
if x==a.n then
if a.n==a.last then local i=a.bad+a.peek;L(i==0 and 3 or i<=2 and 2 or 1,i<=2 and d('¿‘+RYBˇ¡PpMrrX^FB@Ô⁄CD»WQS.')or d('–úS~⁄JBRCOG¯EJ.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,d('ıL]! –¢LI∆Y@oÛ')end
end
end),d(' ')..e)end
end
b.text(16,546,a.note or a.look and d('ÏKMCKÍ*E^Li.')or d('˜OŸYf')..#a.put..d('  ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,d('ÏKZFOˆ'),K(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,d('¿~YNIˇ¡ O'),K(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[20]=function(cS,cX,D,cl)
return function(a,ba)
local cv,aa=cX(),{}local bB=cX()for e=1,ba+3 do local l=bB[e]for T=1,30 do
local v=D(6);if v>2 and D(2)==1 then v=D(2)end
local u={l,v,v<=2 and(l+D(5)-1)%6+1 or nil}local d1;for T,g in ipairs(aa)do if g[2]<=2 and g[3]==l and g[1]==u[3]then d1=true end end
if not d1 and cl(cv,u)then aa[#aa+1]=u;break end
end
end
a.w,a.n,a.seed=aa,0,D(900)for T=1,60 do a.at=cX();if cS(a.at,aa)<=#aa-3 then break end end
end
end,
[21]=function(V,cJ,d,C,b,K,cS,L,z,cl,H)
return function(a,f)b.text(16,f-4,d('˙'),90,18);b.text(110,f-4,d('¿LÃÍf')..a.n..d('  11'),220,18,true);b.text(340,f-4,d('˝'),88,18,true)f=f+28
for e=1,6 do
b.pause(3)local l=a.at[e];local c,r=8+(e-1)%3*156,f+z((e-1)/3)*162
local cE,ay=false,true
for T,u in ipairs(a.w)do if u[1]==l then cE=true;if not cl(a.at,u)then ay=false end end end
b.card(c,r,152,156);if a.pick==e then for g=2,5 do b.box(c+g,r+g,152-g*2,156-g*2)end end
b.Face.coarse=true;b.Face.who(c+30,r+12,0.951,{name='guest '..a.seed..' '..l,fem=l%2==0,age=20+(a.seed+l*37)%50,craftId=11},cE and(ay and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,r+124,140,26);b.bold(c+6,r+125,C(cJ[l]),140,19,true)b.hit(c,r,152,156,K(function()V.quiz.swap(a,e)end),'seat '..e)end
f=f+332
local eq={{': '},{'…^f'},{'  '},{'  '},{' '},{' '}}
for e,u in ipairs(a.w)do
local r=f+(e-1)*27;b.box(18,r+3,16,16);if cl(a.at,u)then b.ink(20,r+5,12,12)end
b.text(44,r,C(cJ[u[1]])..': '..C(eq[u[2]])..(u[3]and C(cJ[u[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,H(f,600),464,54,d('¿DI»“'),K(function()local am=#a.w-cS(a.at,a.w);L(am==1 and 1 or 0,am==1 and d('˙oﬁ‡IÃILPJG˙DJœCAVÊœ.')or d('–ßL’rdBCLÃSAiFH.'))end))
end
end,
[22]=function(d,b,L)
return function(a,s)local e=a.on
if a.s[e]==a.a[e]then b.err=d('–≠Y —Ñ⁄C∆√G›LMC≈.');return end
a.s[e]=a.s[e]+s;a.left=a.left-1
local aK=true
if a.s[e]>a.a[e]then a.s[e]=0;a.left=a.left-1;a.msg=d('˜€^WZ]f—Ñ⁄JFA—çwE].')elseif a.s[e]==a.a[e]then a.msg=d('–©¡! –®—ÑÎ√Û')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aK=false end end
if aK then L(a.left>=3 and 3 or a.left>=1 and 2 or 1,d('–©SÍFhA€ƒG˙‰.'));return end
if a.left<=0 then L(0,d('–óBÔˆ sANG˙Ì‡JdI iFƒP*LÛ'));return end
if a.s[e]==a.a[e]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
end,
[23]=function(V,d,S,h,C,b,K,et,L,z,H,B)
return function(a,f)local s=#a.a;local u=z(400/s)b.text(16,f-4,d('–•~V ‡J‘f')..a.left,400,20)h.show('lock'..s,8,114,471,404,function()et(s)end)
local J=b.oy;b.oy=0
for e=1,s do
local c=40+z((e-0.5)*u);local ay=a.s[e]==a.a[e]local eS=346-z(a.s[e]*110/(ay and a.a[e]or H(a.a[e]+1,10)))local Z=eS-46
local l,c_={},false
for g=0,7 do local r=142+(Z-144)*g/7;l[#l+1]=c+(c_ and 13 or-13);l[#l+1]=B(r);c_=not c_ end;b.g:polyline(l)
if ay then b.ink(c-15,Z,30,360-Z);b.cut(c-15,234,30,2)else b.cut(c-15,Z,30,360-Z);for g=0,1 do b.box(c-15+g,Z+g,30-g*2,360-Z-g*2)end;for g=Z+8,352,8 do b.line(c+2,g,c+12,g)end end
if a.on==e and not ay then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,K(function()a.on=e end),'pin '..e)end
for g=0,1 do for c=24,452,12 do b.line(c,234+g,c+7,234+g)end end
b.oy=J
for e=1,s do local c=40+z((e-0.5)*u);if a.on==e then b.box(c-40,394,80,30)end;b.bold(c-42,398,V.lock.word(a,e),84,18,true)end
b.wrap(a.msg or(S.has('eye')or S.s(6)>=7)and a.a[a.on]>a.s[a.on]and d('¿J˘rÓ ˆf‡J‘I')..(a.a[a.on]-a.s[a.on])..'.'or d('–ßLB∆p:WˆB[EK»I—Ñ.'),434,444,22,2)
for e,v in ipairs({{'–ß ¬∑ 1'},{'–† ¬∑ 2'},{'˜ ¬∑ 3'}})do b.btn(8+(e-1)*156,486,152,76,C(v),K(function()V.lock.push(a,e)end))end
b.btn(8,572,464,56,d('–ë'),K(function()a.quit=1;L(0,d('–óiÍ ‡J=*A◊¡ÈU.'))end))
end
end,
[24]=function(d,a4,er,D,L,H)
return function(a,e)if a.t[e]then return end
local y=er(e,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and d('–©¡! ˝pr¡P@≈ˆ De”G–òˇMC+ˆˇCp.')
if a.i>3 then a.open=1;a.left=H(1,a.left);a.msg=d('˝ÔIY‰dG–£ FKÌDe@J.')else a.a=(a.a+2+D(a4-5))%a4+1 end
if a.i<=3 and a.left<=0 then a.msg=nil;L(0,d('–©SÍ⁄JfDePS OFtR‘IK+Cp.'))end
return
end
a.t[e]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({d('–ìFJVQ.'),d('˙¡€◊G–ì-w€.'),d('–óUM! ˜Vt ^.'),d('–¢.')})[a.t[e]]
if a.left<=0 then a.msg=nil;L(0,d('˜ePS*HÔMFw“LSE≈M@p.'))end
end
end,
[25]=function(h,a4,_,z,af,Y)
return function(dc)local c,f=240,294
if dc then
for e=6-dc,5 do local m,n=176+e%3*62,372-z(e/3)*66;h.path({m-8,n-14,m+8,n-14});h.shape({m-22,n+20,m-26,n,m-14,n-20,m-8,n-28,m+8,n-28,m+14,n-20,m+26,n,m+22,n+20},e%2==0 and 3 or 2,1)end
h.lines(128,396,220,24,3);h.box(124,150,228,272)
h.ball(420,284,10,1,26);h.shape({360,128,452,150,452,424,360,444},4);h.box(112,138,252,296)else
h.ball(c,f,12,1);for e=0,3 do local m=e*af/2+0.4;h.limb(c,f,5,c+_(m)*46,f+Y(m)*46,4,2);end
h.ball(c,f,56,3);h.ball(c,f,62,2)for e=1,a4 do local m=(e-1)/a4*2*af-af/2;h.path({c+_(m)*64,f+Y(m)*64,c+_(m)*76,f+Y(m)*76})end
h.ball(c,f,80,2);h.ball(c,f,148,2)for e=0,3 do h.ball(e%2==0 and 60 or 420,e<2 and 142 or 446,8,3)end
end
if not dc then h.slope(36,124,408,340,9)end
h.box(36,124,408,340);h.box(28,116,424,354)end
end,
[26]=function(dp,V,d,h,a4,b,K,_,L,af,B,Y,d2)
return function(a,f)local J=b.oy
if a.open then
b.bold(16,f-4,d('›ÃAVf')..a.bags..d('  ')..dp,400,20)
h.show('vault'..a.bags,8,114,471,472,function()d2(dp-a.bags)end)b.wrap(a.msg or d('˝Ey~BDeB~Vf')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,d('ı»IÍ· ~V ‡J‘I')..a.left,K(V.safe.take))
b.btn(8,594,464,60,d('–•QMF~'),K(function()L(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and d('˝ÔIs‰AByG–£H T@XEpJFw….')or d('˙‰€FKYSAAs‰€G–≠À.'))end))
return
end
b.text(16,f-4,d('–ß ')..a.i..d('  3·rÍ ')..a.left,400,20)h.show('safe',8,114,471,472,function()d2()end)b.oy=0
for e=1,a4 do
local m=(e-1)/a4*2*af-af/2;local c,r=B(240+_(m)*114),B(294+Y(m)*114)
local v=a.t[e]if v then
b.cut(c-17,r-15,34,30)if v==4 then b.ink(c-3,r-3,6,6)else for g=1,v do for i=0,1 do local l={};for t=-3,3 do l[#l+1]=B(c-12+_(t*0.3)*(g*8+i));l[#l+1]=B(r+Y(t*0.3)*(g*8+i))end;b.g:polyline(l)end end;b.ink(c-14,r-2,4,4)end
else b.text(c-18,r-10,tostring(e*5),36,18,true)end
b.hit(c-21,r-21,42,42,K(function()V.safe.listen(a,e)end),'mark '..e)end
b.oy=J
b.wrap(a.msg or d('¿ZÁMCEA≈M:RMC∆ˆCSUÛ'),462,444,24,2)b.btn(8,594,464,60,d('–£FKÌ'),K(function()a.quit=1;L(0,d('˜—Ñ ‡J=*AU.'))end))
end
end,
[27]=function(d,S,cM,b,ae,L,b1)
return function(a)if a.n>=cM and not a.stars then b.err=nil;L(0,d('˚Ï‰ t=!¸ –•oPDJ⁄@ÔFAEŒErœAT[A…„G¿z‘I¡PL”.'));return end
local q,c,f=b1(a)if a.y==6 or not(q[a.x*10+a.y]or c==a.x and f==a.y)then return end
if S.hit(ae(6+(S.s(3)-5)*4+(S.has('soft')and 12 or 0),0,40))then b.err=d('˙WYS*E∆dqJ EJ‹.');return end
a.seen=a.seen+1;b.err=d('˚–ß-wˇN?¸ › OQz NC.')if a.seen>=2 then b.err=nil;L(0,d('˚–ê“LIƒÔt Tœ¸G–õÌs‰dI∆L¡FƒP”z.'))end
end
end,
[28]=function(d,C,dy,b,W,L,b1,di,dj,cD)
return function(a,m,n)if W(m-a.x)+W(n-a.y)~=1 or cD(a,m,n)then return end
local T,by,aO=b1(a)if by==m and aO==n then b.err=d('–¢i DM oG–õC…XQ=.');return end
a.x,a.y,a.n=m,n,a.n+1
local ag=m*10+n;local e=a.g[ag]if e then a.g[ag]=nil;a.bag=a.bag+1;a.sum=a.sum+dy[e][2];b.err=d('ı T…Lf')..C(dy[e][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;L(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,d('˛XÍÊÎÔA”Fƒ*zLÒÔIiG›€.'));return end
dj(a);di(a)end
end,
[29]=function(N,h)
return function(e,A,q)local c,f=N.P(A,q,13)if e==1 then h.ball(c-2,f-4,1.4);h.ball(c+5,f-3,1.2);h.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif e==2 then h.lines(c-6,f-11,12,5,2);h.box(c-7,f-16,14,16);h.solid(c-8,f-18,16,2)
elseif e==3 then h.path({c,f-11,c,f-16,c,f-11,c+4,f-10});h.ball(c,f-11,7,2);h.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)else h.ball(c,f-6,2);h.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);h.box(c-12,f-9,24,9)end
N.flat(A-0.27,q-0.27,A+0.27,q+0.27,13,0);N.walls(A-0.27,q-0.27,A+0.27,q+0.27,0,13,{dark=3})
end
end,
[30]=function(V,N,d,du,h,cM,b,W,K,L,z,H,b1,e5,di,dj,fc,cD)
return function(a,f)local e3,by,aO,a6,a7=b1(a)
b.text(16,f-4,d('ı T…ˇf')..a.bag..d(' ¬∑  ')..a.seen..d('  2'),410,18)b.bold(16,f+20,a.blind>0 and d('–•o ˇNÈuNF~Vf')..a.blind or d('–•  ')..({d('K¡@JÛ'),d('KDMÎ√Û'),d('¡!')})[a.nx],410,19)
local ag='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for e in pairs(a.g)do ag=ag..','..e end
h.show('shop'..a.n..':'..#ag..ag:sub(1,22),4,134,475,492,function()local al={}for n=1,6 do for m=1,6 do local ex=du[a.m][n]:sub(m,m)local bT=m*10+n
if m==a.x and n==a.y then al[#al+1]={m+n+0.2,1,m,n}end
if m==by and n==aO then al[#al+1]={m+n+0.1,2,m,n}end
if n<6 and ex=='#'then al[#al+1]={m+n,3,m,n}elseif a.g[bT]then al[#al+1]={m+n,4,m,n,a.g[bT]}end
end end
table.sort(al,function(l,g)if l[1]~=g[1]then return l[1]>g[1]end;return l[3]>g[3]end)
for T,v in ipairs(al)do
local A,q=v[3]-0.5,v[4]-0.5;local c,p=N.P(A,q,0)if v[2]==1 then h.man(c,p+5,50,{coat=1,hat='cap'})elseif v[2]==2 then h.man(c,p+5,54,{coat=2,legs=1,belt=true,face=(a6-a7)<0 and-1 or 1,back=a6+a7<0,arms={22,60,-14,46}})elseif v[2]==3 then
for g=0,2 do N.round(A-0.28+g*0.28,q-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
N.flat(A-0.44,q-0.4,A+0.44,q+0.4,34,0)for g=1,2 do N.line({A-0.44,q+0.4,g*11,A+0.44,q+0.4,g*11});for i=0,4 do local m,n=N.P(A-0.36+i*0.18,q+0.4,g*11);h.box(m-2,n-6-i%2*2,4,5+i%2*2)end end
N.walls(A-0.44,q-0.4,A+0.44,q+0.4,0,34,{dark=3})else fc(v[5],A,q)end
end
for e in pairs(e3)do e5(z(e/10)-1,e%10-1)end
local y=du[a.m][6]:find('D');N.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for g=1,4 do N.line({y-0.85+g*0.14,5.2,0,y-0.85+g*0.14,5.8,0})end
N.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for g=0,2 do local m,n=N.P(1+g*1.8,0,26);local i,o=N.P(2.2+g*1.8,0,26);for t=0,4 do local k,r=m+(i-m)*(t+0.5)/5,n+(o-n)*(t+0.5)/5;h.box(k-3,r-9-t%2*3,6,9+t%2*3)end;h.path({m,n,i,o});h.path({m,n+2,i,o+2})end
for g=0,1 do local m,n=N.P(0,1+g*2.2,20);local i,o=N.P(0,2.3+g*2.2,20);h.path({m,n,i,o,i,o-30,m,n-30,m,n,(m+i)/2,(n+o)/2,(m+i)/2,(n+o)/2-30});h.path({m,n-15,i,o-15})end
h.board(6,5,62)end,{38,23,240,206})local J=b.oy;b.oy=0
for e=1,4 do local m,n=a.x+({1,-1,0,0})[e],a.y+({0,0,1,-1})[e]
if not cD(a,m,n)then local c,r=240+(m-n)*38,206+(m+n-1)*23;b.hit(c-37,r-22,74,44,function(l,g)if l then local k,v=(l-240)/38,(g-206)/23;local i,o=z((k+v)/2)+1,z((v-k)/2)+1;if W(i-a.x)+W(o-a.y)==1 and not cD(a,i,o)then m,n=i,o end end
K(function()V.shelf.go(a,m,n)end)()
end,m..':'..n);if not(m==by and n==aO)then b.g:polyline({c-30,r,c,r-18,c+30,r,c,r+18,c-30,r})end end
end
b.oy=J
b.text(16,480,d('–†^iAKTs]FÀBÁŸ”G˝Es‰ ~Vf')..H(0,cM-a.n),448,17)
b.btn(8,506,228,62,d('–ñ'),K(function()a.n=a.n+1;dj(a);di(a)end))b.btn(244,506,228,62,d('–ëH÷uN· ')..a.coin,K(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=d('–úuNBKQZdIK*Z◊G–•or¡ ¡WQ.')else b.err=d('–úuNÕÊCN.')end end))
b.btn(8,576,464,56,d('ıL”I¡q'),K(function()a.quit=1;L(0,d('›PL”A¡ÎKAAÀZA.'))end))end
end,
[31]=function(b9,b,_,af,B,Y)
return function(c,f,e,t)local J=b.oy
if e>=6 then local u,j=B(t*1.5),B(t*0.85);b.cut(c-u,f-j,u*2,j*2);b.box(c-u,f-j,u*2,j*2);b.box(c-u+4,f-j+4,u*2-8,j*2-8)
if t>16 then for i=-1,1,2 do for g=0,5 do b.line(c+i*(u-8)-3,f-j+10+g*4,c+i*(u-8)+3,f-j+8+g*4)end end end
b.bold(c-u,f-(t>16 and 13 or 9),b9[e][1],u*2,t>16 and 22 or 15,true);return end
for g=0,1 do local l={};for m=0,20 do l[#l+1]=B(c+_(m*0.31416)*(t-g));l[#l+1]=B(f+Y(m*0.31416)*(t-g)+J)end;b.g:polyline(l)end
if t>16 then
local l={};for m=0,35 do local i=m*af/18*1;local k=m%2==0 and t-4 or t-1;l[#l+1]=B(c+_(i)*k);l[#l+1]=B(f+Y(i)*k+J)end;b.g:polyline(l)end
b.bold(c-t,f-(t>16 and 12 or 8),b9[e][1],t*2,t>16 and 21 or 15,true)end
end,
[32]=function(b9,as,d,h,C,b,K,dF,eA,z)
return function(a,f)local eb={1,5,10,25,50,100,200}local function c8(s)return'$'..s//100 ..'.'..(s%100<10 and'0'or'')..s%100 end
local g=a.q[a.i];local an,s=0,#a.put
for T,e in ipairs(a.put)do an=an+eb[e]end
h.show('till',8,92,471,362,eA)local J=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,C(as.BUYER[g[3]]),224,17)b.text(146,130,d('–¶ ')..c8(g[1]),220,21);b.text(146,158,d('˝ ')..c8(g[2]),220,21)
b.text(16,254,d('¯  ')..c8(an),330,19)for e,x in ipairs(a.put)do dF(30+(e-1)%14*32,304,x,x>=6 and 11 or 10+x)end
b.oy=J
f=352
for e=1,7 do local c,r=8+(e-1)%4*117,f+z((e-1)/4)*88;dF(c+56,r+40,e,e>=6 and 34 or 25+e*3);b.hit(c,r,112,82,K(function()if#a.put<14 then a.put[#a.put+1]=e end end),b9[e][1]..(e<6 and d(' ˘')or''))end
b.btn(359,f+92,113,74,d('–£'),K(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,d('˙«Â'),K(function()as.change(a,an,s)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,d('¿ÀQSI')..a.i..d('  3'),448,17,true)end
end
end,
[33]=function(h,z,B)
return function(c,f,k,e,t)local E=k/2;local X,p=c+E,f+k-10
if e==1 then for g=0,4 do h.tree(B(X+({-18,14,-2,-26,26})[g+1]*k/84),B(p-({0,3,14,22,26})[g+1]*k/84),B((34+(t+g)%3*4)*k/84),(t+g)%3>0)end
elseif e==2 then h.tree(B(c+k*0.82),B(f+k*0.62),B(k*0.3));h.water(X,f+E+4,k*0.38,k*0.24)
elseif e==3 then h.house(X-k*0.06,p,k*0.42);if t%2==0 then h.tree(B(c+k*0.86),B(p),B(k*0.34))end;if k>70 then h.house(X+k*0.08,p-k*0.36,k*0.3)end
elseif e==4 then h.hill(X-8,p,k*0.34,k*0.3);h.hill(X+k*0.14,p-k*0.22,k*0.28,k*0.26)
elseif e==5 then for g=0,5 do h.wheat(c+k*(0.22+g%3*0.28),f+k*(0.46+z(g/3)*0.42))end
else for g=0,2 do local m,n=c+k*(0.25+g*0.24),f+k*(0.4+(g+t)%3*0.2);h.path({m-6,n,m-3,n-7,m,n,m+3,n-8,m+6,n})end end
end
end,
[34]=function(as,cb,d,h,b,K,D,z,eL)
return function(a,f)local k=z(460/a.w);local aq,Z=240-z(k*a.w/2),118
local fd=a.gig==nil and cb.current and(cb.current.roleId==61 or cb.current.roleId==62 or cb.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+D(50)b.text(16,f-4,d('¿H ‡J‘f')..a.left,410,20)h.show('seek'..a.w..':'..a.seed,4,Z-2,475,Z+a.w*k+2,function()
for n=a.w,1,-1 do for m=1,a.w do local t=(m*11+n*17+m*n*5+a.seed)%12
local e=fd and(t<7 and 3 or t<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[t+1]eL(aq+(m-1)*k,Z+(n-1)*k,k,e,t)end end
for e=0,a.w do for g=0,a.w*4-1 do h.path({aq+e*k,Z+g*k/4+3,aq+e*k,Z+g*k/4+11});h.path({aq+g*k/4+3,Z+e*k,aq+g*k/4+11,Z+e*k})end end
end)local J=b.oy;b.oy=0
for n=1,a.w do for m=1,a.w do
local c,r=aq+(m-1)*k,Z+(n-1)*k;local e=m*10+n;local q=a.t[e]if q then local E=c+z(k/2);local j=r+z(k/2)-24;b.cut(E-22,j-4,44,52);b.box(E-20,j,40,34);b.box(E-18,j+2,36,30);b.ink(E-2,j+34,4,14);b.bold(E-20,j+5,q>=4 and'4+'or tostring(q),40,23,true)
else b.hit(c,r,k,k,K(function()as.dig(a,m,n)end),m..':'..n)end
end end
b.oy=J
local O=Z-18+a.w*k+12
b.wrap(a.n==0 and d('¯MC€CWL+of YTN=ÕÊÛ')or d('–ßpE∆€fDÊEV@E[~.'),O,444,22,2)
end
end,
[35]=function(ap,ah)
return function(i)local g,aK,e={{i.x,i.y,i.t,i.up or 0,0}},{},1
while g[e]do
local k=g[e];e=e+1
for y=1,6 do
local c,f,A=k[1]+({1,-1,0,0,0,0})[y],k[2]+({0,0,1,-1,0,0})[y],0
if y==6 then A=k[4]+1 end
if c>=1 and c<=ah and f>=1 and f<=ah and(y<6 or c==i.gx and f==1)and k[3]+1<=30 then
if A==2 then return k[5]+1 end
local ag=((k[3]+1)*100+c*10+f)*2+A
if not aK[ag]and not ap.seen(i,c,f,k[3]+1)then aK[ag]=true;g[#g+1]={c,f,k[3]+1,A,k[5]+1}end
end
end
end
end
end,
[36]=function(P,ap,d,ah,b,W)
return function(c,f,cR)local i=b.Prison.e
if not i or i.over then return false end
if not cR and(W(c-i.x)+W(f-i.y)>1 or c<1 or c>ah or f<1 or f>ah)then return false end
if cR and not(i.x==i.gx and i.y==1)then b.err=d('˜[JByLMÃIEÔ¡A DU.');return false end
return P.tx(function()local eN=ap.guard(i,i.t)
local by,aO=i.x,i.y
i.t=i.t+1;i.x,i.y=c,f;i.say=nil
if cR then i.up=(i.up or 0)+1 else i.up=nil end
if i.up==2 then i.over,i.win=true,true;i.say=d('˛Xˆ*HXÍBB∆i»I≈TG¿E De”*EhA⁄o^.');return true end
local k=ap.seen(i,c,f,i.t)local p=ap.guard(i,i.t)if aO==i.gr and f==aO and c==eN and p==by then k=3 end
if k then
if i.left>0 then i.left=i.left-1;i.up=nil;i.say=k==3 and d('–ßdVh‡ËVZ=FpJ=q”G¿HÃGıehORC„Ã¡.')or d('–õ*H¡*EiG› DÒDX^FAirÔZGıehORCKÔ».')
else i.over=true;i.say=k==3 and d('˚˛ByJp?¸ –ßdVhVjZrADU].')or d('–õ ‡ËVZ=FÔ”=qÊC…~ZGÏƒBU.')end
elseif i.t>=30 then i.over=true;i.say=d('¯EKLSFÂZﬂXÍXÎK—ä¡Gıd*LÃMÒK+A◊O.')end
return true
end)end
end,
[37]=function(ap,N,ah,h,W)
return function(i)local al={}local eM,eO,eJ=ap.guard(i,i.t)for f=1,ah do for c=1,ah do
if c==i.x and f==i.y and not(i.over and i.win)then al[#al+1]={c+f+0.2,1,c,f}end
if c==eM and f==eO then al[#al+1]={c+f+0.1,2,c,f}end
if i.box[c*10+f]then al[#al+1]={c+f+(0.3),3,c,f}end
end end
table.sort(al,function(l,g)if l[1]~=g[1]then return l[1]>g[1]end;return l[3]>g[3]end)for T,v in ipairs(al)do
local A,q=v[3]-0.5,v[4]-0.5;local c,p=N.P(A,q,0)if v[2]==1 then h.man(c,p-(i.up==1 and 26 or-4)-(i.box[v[3]*10+v[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=i.up and{8,100,-8,92}or nil})
elseif v[2]==2 then local y=eJ;h.man(c,p+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(R,Q)h.limb(R(16*y),Q(48),1,R(20*y),Q(104),0.7,1)end})else N.line({A-0.1,q+0.42,0,A-0.1,q+0.42,15});N.flat(A-0.42,q+0.02,A+0.2,q+0.42,15,0);N.walls(A-0.42,q+0.02,A+0.2,q+0.42,0,15,{dark=3});N.flat(A+0.06,q-0.3,A+0.42,q+0.02,22,0);N.walls(A+0.06,q-0.3,A+0.42,q+0.02,0,22,{dark=3})end
end
local ac={}for e=1,2 do local m,n=ap.light(i,e,i.t);ac[e]={m,n}end
local function bM(c,f)for e=1,2 do if W(ac[e][1]-c)+W(ac[e][2]-f)<=1 then return true end end end
for f=1,ah do for c=1,ah do if bM(c,f)then for g=0,1 do local y=0.03+g*0.04
if not bM(c+1,f)then N.line({c-y,f-1,0,c-y,f,0})end;if not bM(c-1,f)then N.line({c-1+y,f-1,0,c-1+y,f,0})end
if not bM(c,f+1)then N.line({c-1,f-y,0,c,f-y,0})end;if not bM(c,f-1)then N.line({c-1,f-1+y,0,c,f-1+y,0})end
end end end end
for f=1,ah do for c=1,ah do
local dP=false;for e=1,2 do if W(ac[e][1]-c)+W(ac[e][2]-f)<=1 then dP=true end end
if not dP then for g=0,3 do local v=g/4+0.1;N.line({c-1+v,f-1,0,c-1+v,f,0})end end
end end
local bZ,b_=N.P(i.gx-0.5,0,0);for g=-1,1 do h.path({bZ+g,b_,bZ+g+2,b_-30,bZ+g,b_-64})end;for g=1,5 do h.path({bZ-3,b_-g*10,bZ+5,b_-g*10-2})end
local bm,bn=N.P(0,0,0)h.ball(bm,bn-84,5,2);h.box(bm-16,bn-92,32,20);h.shape({bm-24,bn-92,bm,bn-112,bm+24,bn-92},4);h.lines(bm-12,bn-72,24,80,4);h.box(bm-12,bn-72,24,78)
for e=0,27 do for k=1,2 do local v=e/4;local c,f=N.P(k==1 and v or 0,k==1 and 0 or v,56);h.path({c-3,f-6,c+3,f-1});h.path({c+3,f-6,c-3,f-1})end end
for k=1,2 do for r=1,5 do N.line(k==1 and{0,0,r*9,ah,0,r*9}or{0,0,r*9,0,ah,r*9});for e=0,13 do local v=(e+r%2*0.5)/2;N.line(k==1 and{v,0,r*9-9,v,0,r*9}or{0,v,r*9-9,0,v,r*9})end end end
h.board(ah,ah,56)end
end,
[38]=function(ap,aE,aS,d,ah,dv,dw,h,bH,b,cG)
return function()local i=b.Prison.e
if not i then b.screen='prison';return end
if not i.over and bH.gate('escape')then return end
b.header(d('–¢ˆtœ@j'),i.over and(i.win and d('')or d(''))or d('EONB~Vf').. 30-i.t)
h.show('yard'..i.t..':'..i.x..i.y..i.o[1]..i.o[2]..i.gx..(i.up or 0)..(i.over and 1 or 0),8,88,471,486,function()cG(i)end,{aE,aS,dv,dw})if b.dry then return end
if not i.over then
local J=b.oy;b.oy=0
local function O(c,f)return dv+(c-f)*aE,dw+(c+f-1)*aS end
for n=1,ah do for m=1,ah do if ap.seen(i,m,n,i.t+1)then local c,f=O(m,n);for g=0,1 do b.line(c-9,f-5+g,c+9,f+5+g);b.line(c+9,f-5+g,c-9,f+5+g)end end end end
for e=1,4 do local A,q=i.x+({1,-1,0,0})[e],i.y+({0,0,1,-1})[e]if A>=1 and A<=ah and q>=1 and q<=ah then local c,f=O(A,q);for g=0,1 do b.g:polyline({c-24+g,f,c,f-14+g,c+24-g,f,c,f+14-g,c-24+g,f})end;b.hit(c-31,f-18,62,36,function()ap.go(A,q)end,A..':'..q)end end
b.oy=J
end
if i.over then b.wrap(i.say,470,444,28,4);b.btn(8,620,464,70,i.win and d('–ë  ')or d('–† '),function()b.Prison.escaped(i.win)end);return end
b.wrap(i.say or i.x==i.gx and i.y==1 and d('ıL¡Ì ≈TG˝B~B∆DUFÃARCz¡ OÛ')or d('–†^fÀBÁŸ”G˛√fiPd⁄»Î+ˆˇt ~.'),478,410,22,3)
bH.mark('escape',440,478)b.btn(8,560,464,64,d('¿L«~'),function()ap.go(i.x,i.y)end)b.btn(8,632,464,64,(i.up==1 and d('–ïˇ¡ !')or d('–õ’I∆DU')),function()ap.go(i.x,i.y,true)end)
end
end,
[39]=function(h)
return function(at)h.show('hall'..at,8,172,471,432,function()if at~=2 then
for i=-1,1,2 do local c=240+i*222;h.solid(c-9,206,18,12);for e=0,2 do h.box(c-12,224+e*40,24,16)end;h.lines(c-6,218,12,190,3);h.box(c-6,216,12,194)end
for e=0,2 do local f=230+e*40;h.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},e==1 and 2 or 1)end
end
h.solid(8,410,464,4);for e=0,15 do h.path({8+e*31,432,60+e*24,414})end
local ef={'cap','bowler',false,'scarf','cap',false,'top'}for aI=0,1 do for e=0,8-aI%2 do
local c,r=24+e*54+aI%2*27,412-aI*44;local s=e*5+aI*3
h.man(c,r,128,{coat=s%3==0 and 4 or s%3==1 and 2 or 3,legs=2,hat=ef[s%7+1]or nil,fem=s%7==3,face=c<240 and 1 or-1,arms=s%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for i=-1,1 do local c=240+i*150;h.ball(c,194,6,2);h.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for e=-2,2 do h.path({c+e*10,200,c+e*17,216})end end
h.mark({8,172,471,172,471,180,8,180})end)end
end,
[40]=function(bD,D)
return function(a)local e=a.kind[a.i]a.tip=nil
if e==1 then
local y;repeat y=D(#bD)until y~=a.last;a.last=y
local u=2+D(#bD[y]-2);a.doc,a.wr,a.bad=y,u,bD[y][u][1]
elseif e==2 then
a.num,a.put={},{}local aV={}for g=1,6 do local s=1+D(a.lv==1 and 3 or 4);a.num[g]=s;for T=1,s do aV[#aV+1]=g end end
while#aV>24 do for x=#aV,1,-1 do local g=aV[x];if a.num[g]>1 then a.num[g]=a.num[g]-1;table.remove(aV,x);break end end end
if a.lv==1 then a.put=aV else while#aV>0 do a.put[#a.put+1]=table.remove(aV,D(#aV))end end
a.bad=D(6);a.off=a.num[a.bad]<=1 and 1 or D(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=D(2),D(5),D(6)end
end
end,
[41]=function(h)
return function(e,c,p)
if e==1 then h.path({c-13,p-9,c+13,p-9});h.path({c-13,p-25,c+13,p-25});h.shape({c-10,p,c-14,p-10,c-14,p-24,c-10,p-34,c+10,p-34,c+14,p-24,c+14,p-10,c+10,p},3)elseif e==2 then h.path({c-15,p-15,c+15,p-15});h.path({c-15,p-2,c+15,p-28});h.box(c-16,p-30,32,30)
elseif e==3 then h.shape({c-5,p-27,c-9,p-35,c,p-31,c+9,p-35,c+5,p-27},2);h.path({c-6,p-26,c+6,p-26});h.shape({c-15,p,c-16,p-14,c-5,p-27,c+5,p-27,c+16,p-14,c+15,p},4,1)elseif e==4 then h.solid(c-3,p-39,6,5);h.box(c-6,p-17,12,10);h.shape({c-10,p,c-11,p-20,c-4,p-27,c-4,p-35,c+4,p-35,c+4,p-27,c+11,p-20,c+10,p},3)
elseif e==5 then h.path({c,p-18,c,p-26,c,p-18,c+6,p-16});h.ball(c,p-18,12,2);h.ball(c-8,p-33,4);h.ball(c+8,p-33,4);h.ball(c,p-18,15,3);h.shape({c-12,p,c-8,p-7,c+8,p-7,c+12,p},1)else h.solid(c-10,p-12,20,4);h.shape({c-10,p-4,c-9,p-25,c+9,p-25,c+10,p-4},3);h.ball(c,p-4,18,2,4)end
end
end,
[42]=function(h)
return function(c,f,u,j,ct,aG)local p=f+j-22;local E=c+u/2
if ct==1 then
local R=E-4
if aG~=1 then h.path({R-50,p-26,R-50,p-52,R-34,p-46,R-50,p-41})else h.path({R-50,p-26,R-50,p-52})end
for e=0,aG==2 and 2 or 3 do h.ball(R-30+e*18,p-10,4,2)end
h.shape({R-60,p-22,R+58,p-22,R+46,p,R-46,p},4)
h.solid(R-4,p-56,14,5);if aG==3 then h.solid(R+18,p-52,12,5);h.box(R+18,p-52,12,18)end
h.box(R-4,p-56,14,22)h.lines(R-30,p-34,62,12,4);h.box(R-32,p-34,66,12)local k=aG==4 and-1 or 1
for e=0,2 do h.ball(R+4+k*(8+e*16),p-64-e*4,6+e*2,2,5+e)end
for e=0,aG==5 and 1 or 2 do local l={};for g=0,14 do l[#l+1]=c+14+g*(u-28)/14;l[#l+1]=p+4+e*5+(g%2)*3 end;h.path(l)end
else
local R=E+10
if aG~=1 then h.box(R+12,p-60,8,16)end
h.shape({R-34,p-38,R,p-62,R+34,p-38},4)for e=0,aG==2 and 1 or 2 do h.solid(R-22+e*17,p-30,9,12)end
h.box(R-28,p-38,56,34)h.path({E-60,p-4,E-60,p-18});if aG==3 then h.shape({E-74,p-16,E-60,p-48,E-46,p-16},3)else h.ball(E-60,p-30,15,3)end
h.shape(h.soft({c+8,f+j-12,c+30,p-6,E,p-10,c+u-30,p-4,c+u-8,f+j-12}),2)local m,n=c+u-36,f+30
h.ball(m,n,8,2);for e=0,aG==4 and 6 or 7 do local i=e*math.pi/4;h.path({m+math.cos(i)*12,n+math.sin(i)*12,m+math.cos(i)*19,n+math.sin(i)*19})end
for e=0,aG==5 and 0 or 1 do local A,q=c+30+e*26,f+26+e*10;h.path({A-8,q-4,A-4,q-7,A,q,A+4,q-7,A+8,q-4})end
end
h.path({c+7,f+7,c+u-7,f+7,c+u-7,f+j-7,c+7,f+j-7,c+7,f+7})local l={};local function ch(aD,be,aR,bC,s)for e=0,s-1 do for g=0,1 do local v=(e+g/2)/s;local J=g==0 and 0 or 3;l[#l+1]=aD+(aR-aD)*v+(be==bC and 0 or(aD>E and-J or J));l[#l+1]=be+(bC-be)*v+(aD==aR and 0 or(be>f+j/2 and-J or J))end end end
ch(c,f,c+u,f,18);ch(c+u,f,c+u,f+j,11);h.path(l);local i={l[#l-1],l[#l]};l={}ch(c+u,f+j,c,f+j,18);ch(c,f+j,c,f,11);l[#l+1]=c;l[#l+1]=f;h.path(l)end
end,
[43]=function(bD,ee,d,h,C,b,cN,z,aU,e9)
return function(a,f)local e=a.kind[a.i]b.text(16,f-4,d('˜ ')..a.i..d('  3·*HV ')..a.miss..d('  2'),410,19)
local J=b.oy
if e==1 then
local y=bD[a.doc];b.oy=0
h.show('desk',8,122,471,640,function()h.shape({36,118,36,142,44,146,50,140,50,124},2)h.shape({440,126,440,158,468,158},4);h.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,C(y[1]),370,23);b.line(28,172,452,172)
for g=1,6 do local ar=176+(g-1)*75
b.text(26,ar+12,g..'.',30,20);b.wrapAt(C(g==a.bad and y[a.wr][2]or y[2][g]),60,ar+12,392,26,2)if g<6 then b.line(28,ar+74,452,ar+74)end
b.hit(12,ar,456,74,cN(a,g),'line')end
elseif e==2 then
b.text(16,f+18,d('˜ÔCKARÿ].'),410,18)
b.oy=0
local ag='store';for T,q in ipairs(a.put)do ag=ag..q end
h.show(ag,8,134,471,400,function()for t=0,2 do local p=208+t*84
for g=1,8 do local q=a.put[t*8+g];if q then aU(q,54+(g-1)*53,p)end end
h.lines(20,p,440,7,3);h.box(20,p,440,7)end
for i=0,1 do h.box(12+i*446,140,10,256)end
h.slope(22,142,436,250,34)end)for g=1,6 do local c,r=8+(g-1)%2*236,412+z((g-1)/2)*76
b.box(c,r,228,70);b.text(c+12,r+24,C(ee[g]),130,21);b.bold(c+150,r+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)b.hit(c,r,228,70,cN(a,g),'line')
end
else
b.text(16,f+18,d('¿»I[Dˇq~∆KSTG˛T?'),410,18)b.oy=0
h.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do e9(12+(g-1)%2*232,142+z((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do b.hit(12+(g-1)%2*232,142+z((g-1)/2)*160,222,146,cN(a,g),'line')end
end
b.oy=J
end
end,
[44]=function(as,d,h,C,b,ep,dz,W,K,ae,L,z,U,d5)
return function(a,f)if not a.l then a.l,a.r={},{};for e=1,#a.w do a.l[e],a.r[e]=a.at and a.at[e]==-1 or false,a.at and a.at[e]==1 or false end;a.at=nil end
local cr,an=a.need[a.i],0
for e,u in ipairs(a.w)do an=an+(a.r[e]and u or 0)-(a.l[e]and u or 0)end
b.bold(16,f-6,d('¿ ')..a.i..d('  3: ')..C(as.DRUG[a.drug[a.i]])..', '..cr..d(' '),410,22)local y=an-cr;local bc=y==0 and 0 or ae(y*2,-24,24);if y~=0 and W(bc)<6 then bc=y>0 and 6 or-6 end
local J=b.oy;b.oy=0
local ag,cx='scale'..bc..':'..cr,{}local function cs(k)return k<0 and 112 or 368,298+k*bc end
for k=-1,1,2 do
local c,p=cs(k);local b2=k<0 and a.l or a.r;local O=c-(k<0 and 26 or 74)for e=1,#a.w do if b2[e]then ag=ag..(k<0 and'l'or'r')..e;cx[#cx+1]={O+dz[e]/2,p,e};O=O+dz[e]+3 end end
end
h.show(ag,8,122,471,432,function()for T,v in ipairs(cx)do d5(v[1],v[2],v[3],1)end
do local c,p=cs(-1);local j=14+U(cr,40)*0.5;for g=0,6 do h.path({c-72+g*6,p-3-g%3*3,c-71+g*6,p-3-g%3*3})end;h.shape(h.soft({c-80,p,c-62,p-j*0.7,c-54,p-j,c-46,p-j*0.8,c-30,p}),2)end
for k=-1,1,2 do local c,p=cs(k)h.shape({c-88,p,c+88,p,c+88,p+4,c-88,p+4},2)h.shape(h.soft({c-84,p+4,c+84,p+4,c+50,p+24,c-50,p+24}),3)h.ball(c,p+25,5)end
h.path({240,168,240-bc*1.1,246});h.ball(240,168,9,2);h.ball(240,168,14,3)for g=-4,4 do local i=g*0.1;h.path({240+math.sin(i)*82,168+math.cos(i)*82,240+math.sin(i)*(g==0 and 98 or 91),168+math.cos(i)*(g==0 and 98 or 91)})end
for k=-1,1,2 do local c,p=cs(k);local aZ=168+k*bc
h.ball(c,aZ,6,2)h.shape({240,160,240+k*60,160+k*bc*0.45,c,aZ-4,c,aZ+4,240+k*60,174+k*bc*0.45,240,178},3)for g=-1,1 do local dH=c+g*80;local s=10;for i=0,s-1,2 do h.path({c+(dH-c)*i/s,aZ+6+(p-aZ-6)*i/s,c+(dH-c)*(i+1.2)/s,aZ+6+(p-aZ-6)*(i+1.2)/s})end end
end
h.ball(240,148,7);h.shape({234,160,246,160,249,372,231,372},3);h.box(224,366,32,8);h.box(216,374,48,8)h.ball(240,402,4);h.box(196,390,88,24);h.lines(168,382,144,40,4);h.box(166,382,148,40)h.limb(66,352,4,88,388,6,2);h.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local c=366+g*34;h.solid(c-5,360+g%2*8,10,6);h.box(c-9,392,18,14);h.shape({c-13,422,c-13,382+g%2*6,c-5,374+g%2*6,c-5,366+g%2*8,c+5,366+g%2*8,c+5,374+g%2*6,c+13,382+g%2*6,c+13,422},g==1 and 4 or 3)end
h.lines(8,422,463,8,3);h.path({8,422,471,422})
end)for T,v in ipairs(cx)do local e=v[3];b.bold(v[1]-20,v[2]-ep[e]*0.32-8,tostring(a.w[e]),40,e==1 and 12 or 14,true)end
b.text(8,436,y==0 and d('ıÃ iLAH].')or y<0 and d('–õ ÙBSÛ')or d('¿O ÙBSÛ'),464,19,true)
local s=#a.w;local aA=z(224/s)h.show('weights'..s,8,486,471,560,function()for k=0,1 do for e=1,s do d5(8+k*236+(e-0.5)*aA,552,e,1.15)end end end)for k=0,1 do local b2=k==0 and a.l or a.r;local aq=8+k*236
b.text(aq,462,k==0 and d('˛rHÀ')or d('¯'),228,17,true)
for e,u in ipairs(a.w)do local c=aq+(e-1)*aA+2
if b2[e]then b.cut(c,486,aA-4,70);b.text(c,512,d(' '),aA-4,13,true)end
b.box(c,484,aA-4,108);b.bold(c,562,u..d(' '),aA-4,19,true)b.hit(c,484,aA-4,108,K(function()b2[e]=not b2[e]end),(k==0 and'left 'or'right ')..e)
end
end
b.btn(8,604,464,62,d('ı« DÀ'),K(function()a.miss=a.miss+W(y);a.i=a.i+1;for e=1,s do a.l[e],a.r[e]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then L(3,d('¿eÍPSÕSFHœhAjhHŸ[DÊF[ÊE[p].'))
elseif a.miss<=2 then L(2,d('–ßÚ-ÚI…E˘G–ëÊ]PeSÙÚ-ÚIKÛ'))elseif a.miss<=7 then L(1,d('¿z‘I[«—çw˚ˆˇ¸.'))
else L(0,d('¿eÍP”P DG–ëHRNFQEÊ]RCS ŒEƒM.'))end
end
end))b.oy=J
end
end,
[45]=function(as,aE,aS,N,d,h,b,W,K,L,z)
return function(a,f)local a8=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,d('¿ ')..#a.p..d('  ')..a.all..d('· VRs ')..a.back,410,18)local cd,ak=240+(a.h-a.w)*z(aE/2),176
local cy={};for e,x in ipairs(a.p)do cy[x]=e end
local dK=a.p[#a.p]local ag=(a8 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function bd(x)return(x-1)%a.w,z((x-1)/a.w)end
h.show(ag,4,116,475,520,function()
local az={};for x=1,a.w*a.h do az[x]=x end
table.sort(az,function(m,n)local A,q=bd(m);local k,v=bd(n);if A+q~=k+v then return A+q>k+v end;return m>n end)for T,x in ipairs(az)do
local A,q=bd(x);local c,p=N.P(A+0.5,q+0.5,0);local t=(A*7+q*13+a.best[1])%11
if x==dK then h.man(c,p+8,56,{coat=1,hat=a8 and'bowler'or'cap',legs=2})
elseif x==a.best[#a.best]then h.solid(c-2,p-46,4,46);h.shape({c+2,p-46,c+30,p-38,c+2,p-30,c+2,p-46},3);h.solid(c+2,p-44,20,10)elseif a.free[x]==1 and not cy[x]then
if a8 then for m=1,0,-1 do for n=1,0,-1 do local k,v=N.P(A+0.3+m*0.4,q+0.3+n*0.4,0);h.wheat(k,v+4)end end
else h.path({c-4,p-23,c+4,p-23});h.shape({c-8,p-14,c-8,p-27,c-4,p-31,c+4,p-31,c+8,p-27,c+8,p-14},3);h.solid(c-1,p-14,3,14)end
elseif a.free[x]==0 then
if not a8 and t%4~=3 then
local r=24+t%3*9
if t%2==0 then N.gable(A+0.14,q+0.14,A+0.86,q+0.86,r,18,t%4==0 and'v'or'u')else N.hip(A+0.14,q+0.14,A+0.86,q+0.86,r,16)end
N.walls(A+0.14,q+0.14,A+0.86,q+0.86,0,r,{nl=3,nr=0,fl=r>30 and 2 or 1,w=3,dark=3})elseif t%3==0 then
for g=0,2 do local k,v=N.P(A+0.2+g*0.1,q+0.86-g*0.04,0);h.path({k-2,v,k-3,v-10,k,v,k+2,v-12})end
h.water(c,p,aE*0.62,aS*0.6)else for T,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do N.tree(A+g[1],q+g[2],g[3]+t%3*3,(t+g[3])%4~=0)end end
end
end
for e,x in ipairs(a.p)do
local A,q=bd(x);A,q=A+0.5,q+0.5
local m,n=a.p[e-1],a.p[e+1];local bi,bv,bj,bw
if m then local k,v=bd(m);bi,bv=A-0.5-k,q-0.5-v end
if n then local k,v=bd(n);bj,bw=k-A+0.5,v-q+0.5 end
if not bi then bi,bv=bj or 1,bw or 0 end;if not bj then bj,bw=bi,bv end
for g=-2,2 do if a8 or W(g)==2 then
local v=g*(a8 and 0.18 or 0.12);local dU,dQ,co,dR=-bv*v,bi*v,-bw*v,bj*v
local cC=bi~=bj or bv~=bw
N.line({A+dU-bi*(m and 0.5 or 0.1),q+dQ-bv*(m and 0.5 or 0.1),0,A+dU+(cC and co or 0),q+dQ+(cC and dR or 0),0,A+co+bj*(n and 0.5 or 0.1),q+dR+bw*(n and 0.5 or 0.1),0})
end end
if not a8 then N.line({A-0.08,q,0,A+0.08,q,0})end
end
for e=0,a.w do for g=0,a.h*3-1 do N.line({e,g/3+0.08,0,e,g/3+0.25,0})end end
for e=0,a.h do for g=0,a.w*3-1 do N.line({g/3+0.08,e,0,g/3+0.25,e,0})end end
N.line({0,a.h,0,0,0,0,a.w,0,0})N.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aE,aS,cd,ak})local J=b.oy;b.oy=0
local function dJ(x)return K(function()as.pass(a,x,cy,a8)end)end
b.hit(cd-a.h*aE,ak,(a.w+a.h)*aE,(a.w+a.h)*aS,function(c,r)if not c then return end
local l,g=(c-cd)/aE,(r-ak)/aS;local m,n=z((l+g)/2),z((g-l)/2)if m>=0 and m<a.w and n>=0 and n<a.h and a.free[1+m+n*a.w]==1 then dJ(1+m+n*a.w)()end
end,'board')for x=1,a.w*a.h do if a.free[x]==1 then
local A,q=bd(x);local c,r=cd+(A-q)*aE,ak+(A+q+1)*aS
b.hit(c-z(aE/2),r-aS/2,aE,aS,dJ(x),'cell')local m,n=bd(dK);if not cy[x]and W(m-A)+W(n-q)==1 then for g=0,2 do b.g:polyline({c-34+g,r,c,r-24+g,c+34-g,r,c,r+24-g,c-34+g,r})end;b.g:polyline({c-24,r,c,r-17,c+24,r,c,r+17,c-24,r})end
end end
b.oy=J
b.btn(8,560,464,60,d('˙D÷'),K(function()L(a.all-#a.p<=2 and 1 or 0,d('˙DJ‘INÍf')..a.all-#a.p..'. '..d('ÏBTÚFw—çws].'))end))
end
end,
[46]=function(d,h,b,K,eC,L,z,H,U,d6)
return function(a,f)local cZ=z(H(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dE=a.cap+cZ
local an,am,bl=0,0,{}for e=1,#a.w do if a.on[e]==1 then an=an+a.w[e]elseif a.on[e]==0 then am=am+1 end end
b.bold(16,f-6,a.trip>a.trips and d('–õ ')or d('–† ')..a.trip..d('  ')..a.trips,190,22)b.bold(200,f-6,an..d('  ')..dE..d(' '),220,22)b.text(16,f+20,(am>0 and d('ıEjCˇVf')..am or d('˝j*DFYOÛ'))..(cZ>0 and d('·PWZœF+SPC∆')..cZ or''),410,17)
local J=b.oy;b.oy=0
local function dY(u)return 34+z(u*0.72)end
local c,aI,bL=74,0,{}local ag='load'for e=1,#a.w do ag=ag..a.on[e]..a.w[e];if a.on[e]==1 then local k=dY(a.w[e])if aI==0 and c+k>410 then aI,c=1,74 end
local p=290
if aI==1 then for T,n in ipairs(bL)do if n[1]<c+k and n[1]+n[2]>c then p=U(p,290-n[2])end end else bL[#bL+1]={c,k}end
bl[#bl+1]={c+k/2,p,k,e};c=c+k+3
elseif a.on[e]==0 then bl[#bl+1]={8+((e-1)%6+0.5)*77,476+z((e-1)/6)*88,dY(a.w[e]),e}end end
h.show(ag,4,128,475,572,function()table.sort(bl,function(m,n)if m[2]~=n[2]then return m[2]<n[2]end;return m[4]<n[4]end)
for T,v in ipairs(bl)do eC(v[1],v[2],v[3])end
d6(196,341,34);d6(276,341,34)h.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for g=0,1 do h.box(62+g*354,240,8,50)end
h.solid(68,298,12,8);h.box(84,297,22,11)
h.solid(58,290,372,4);for e=1,5 do h.path({60+e*61,294,60+e*61,316})end;h.box(60,294,368,22)h.ball(466,312,6,1);h.shape({428,300,464,308,464,316,428,314},1)h.ball(446,367,8,1);h.solid(443,314,6,48);h.solid(74,316,6,59);h.solid(66,372,22,4)
h.lamp(34,374,150)h.path({180,376,180,190,300,190,300,376});for e=0,5 do h.lines(184,194+e*30,112,27,9)end;h.mark({180,376,180,190,300,190,300,376})for e=0,18 do h.path({6+e*26,166,6+e*26,376})end
h.lines(4,134,471,30,5);h.box(4,164,471,6)
h.path({4,376,475,376})for t=0,6 do for e=0,11 do local m,n=14+e*40+t%2*20,392+t*27;h.path({m-9,n+2,m-4,n,m+5,n,m+9,n+2})end end
end)for T,v in ipairs(bl)do local e,k=v[4],v[3]b.bold(v[1]-k/2,v[2]-k*0.5-(k>50 and 10 or 8),tostring(a.w[e]),k,k>50 and 18 or 14,true)
local u=a.on[e]==1 and k or 76;local j=a.on[e]==1 and k or 86
b.hit(v[1]-u/2,v[2]-j,u,j,K(function()if a.on[e]==1 then a.on[e]=0 elseif an+a.w[e]>dE then b.err=d('˙I+ÂˆˇCz”ÿfN ')..an+a.w[e]..d(' .')else a.on[e]=1 end
end),(a.on[e]==1 and'off 'or'crate ')..e)end
b.oy=J
b.btn(8,562,464,62,d('˙O÷z˘'),K(function()if an==0 then b.err=d('ı —Ñ¡P÷YÓJ=.');return end
for e=1,#a.w do if a.on[e]==1 then a.on[e]=2 end end
a.trip=a.trip+1
if am==0 then L(a.trip-1<=a.trips and 3 or(a.lv or 1)>=2 and 2 or 1,a.trip-1<=a.trips and d('˝j*DFYIË˘G–•o*LÃMJ ˇA qXBKJ ≈À.')or d('–£’A¡FŸ—Ñ¡ sKZ €&h.'))
elseif a.trip>a.trips+1 then L(am<=2 and 1 or 0,d('˙DJ‘IˇVf')..am..d('G¯B&⁄CM Deq[N.'))elseif a.trip>a.trips then b.err=d('–†ﬂuZpG–£VjZA—Ñ¡Bˇ¡Î~o.')end
end))end
end,
[47]=function(dn,as,d,cc,ej,h,el,em,C,b,K,D,L,z,aU,H)
return function(a,f)
local dM=as.ILL[a.ill];a.who=a.who or D(900)local aK={};for T,k in ipairs(a.seen)do aK[k]=true end
local df=a.max-#a.seen
b.text(16,f-4,df>0 and d('–úÁŸ„÷ˇ¡f')..df or d('ı„ﬂuZpFKBQ.'),410,19)
local J=b.oy;b.oy=0
h.show('office',8,116,471,322,function()h.mark(h.oval(113,226,76,94,24));h.mark({18,326,36,300,80,288,146,288,190,300,206,326})h.shape({206,168,190,184,206,186},2);h.shape(h.soft({204,124,464,124,464,232,204,232},2),2)
for e=0,2 do aU(4,336+e*27,300)end
h.path({226,296,262,288});for e=0,2 do h.path({232,292+e*3,270,284+e*3})end;h.shape({214,300,226,278,288,278,282,300},2)h.solid(298,290,14,10);h.path({306,290,318,264})h.lines(200,302,271,5,2);h.box(198,300,276,8);h.slope(206,308,264,14,8)
for t=0,4 do for e=0,t do local m=11-t*1.6;h.solid(440-(t*(m+4))/2+e*(m+4)-m/2,242+t*10,m,H(3,m*0.7))end end;h.box(410,236,58,62)h.path({8,320,200,320});h.path({18,320,18,124,190,124,190,320});h.path({104,124,104,320})for t=0,2 do local p=178+t*62;for e=0,4 do aU(e%3==1 and 5 or 4,36+e*33,p)end;h.box(18,p,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local a9=a.seen[#a.seen]local dO=a.name and d('¯ÙwiFÍj? –ìVjMCFW.')or a9 and C(el[a9][dM[a9+1]])or C(ej[em[a.ill]][a.who%2+1])
if a9 and not a.name then b.text(220,132,C(dn[a9]),232,15);b.wrapAt(dO,220,154,238,24,3)else b.wrapAt(dO,220,140,238,25,4)end
local k='';for T,e in ipairs(a.seen)do k=k..(k~=''and', 'or'')..C(cc[e][dM[e+1]])end
b.oy=J
b.wrap(d('–ó: ')..(k==''and d('KÌD')or k)..'.',312,444,22,2)
local Z=362
if not a.name then
for e,i in ipairs(dn)do local c,ar=8+(e-1)%2*236,Z+z((e-1)/2)*60
if aK[e]then b.box(c+6,ar+4,216,46);b.text(c+6,ar+18,d('C„Z'),216,16,true)else b.btn(c,ar,228,54,C(i),K(function()if df>0 then a.seen[#a.seen+1]=e else b.err=d('¿ .')end end))end
end
b.btn(8,548,300,66,d('¿‡÷]'),K(function()a.name=1 end))else
for e,x in ipairs(a.o)do local c,ar=8+(e-1)%2*236,Z+z((e-1)/2)*60
b.btn(c,ar,e==5 and 464 or 228,54,C(as.ILL[x][1]),K(function()if x==a.ill then L(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d('ıL]G–ßL’R+SˆÕÊ]*z¡ eƒqo¡ÕËÀPU.'))
else L(0,d('–õZA…G–≠wf')..b.lower(C(as.ILL[a.ill][1]))..d('G–ëÊ]PL”=ÙL’“AFLhA€ƒ.'))end
end))end
b.btn(8,548,300,66,d('˜„÷ˇ¡'),K(function()a.name=nil end))
end
b.btn(314,548,158,66,d('˜'),K(function()a.book=1 end))end
end,
[48]=function(d,aj,b,ae,D,z,H,U)
return function(a,c)local l=b.person
local q=a.v and aj.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local E=(b.hour or 8)*60+(b.minute or 0)+c.t;E=ae(E,0,23*60+59);b.hour,b.minute=z(E/60),z(E%60)end
l.energy=ae(l.energy+(c.e or 0),0,100);l.health=ae(l.health+(c.h or 0),3,100);l.satiety=ae(l.satiety+(c.s or 0),0,100)
l.stress=ae((l.stress or 0)+(c.st or 0),0,100);l.mood=ae((l.mood or 60)+(c.m or 0),0,100)l.cash=H(0,l.cash+(c.c or 0));l.rations=H(0,(l.rations or 0)+(c.r or 0))local k=''if c.rob then local s=U(l.cash,z(l.cash*c.rob/100)+1);l.cash=l.cash-s;if s>0 then k=' '..d('¿YLŸ')..b.dollars(s)..'.'end end
if q and c.k then q.cond=H(0,q.cond+c.k)end
if c.hurt and b.Body then k=k..' '..(b.Body.hurt(l,({'ribs','leg','arm','cut'})[D(4)],d('˜P@eÛ'))or'')end
return k
end
end,
[49]=function(P,d,aJ,aj,b,F,Q,D,H,B)
return function(E,bP)local l=b.person
if not l or Q.cur or bP==b.hero then return false end
local q=E=='ride'and aj.getVehicle(aj.activeVid)or nil
if E=='ride'and(not q or q.hex~=b.hero or q.cond<=0)then return false,d('¯N pO]EOKB^')end
if q and b.Maim and b.Maim.noWheel(l)then return false,b.Maim.noWheel(l)end
if not F.routeSteps(bP)then return false,d('–ú≈R+‡U')end
return P.tx(function()local ab,bO={},bP
while bO and bO~=b.hero do table.insert(ab,1,bO);bO=F.routeParent(bO)end
table.insert(ab,1,b.hero)local a={m=E,v=q and q.id or nil,path=ab,i=1,to=bP,q=0,sp=1,road=0,sky=aJ.make(ab)}Q.cur=a
local m,n=F.S(b.hero),F.S(bP)if q and q.kind~='boat'and m and n and m~=n and not F.Cities()[n].ghost and#ab>=4 then
local an=0;for e=1,#ab-1 do a.i=e;an=an+(b.hero and Q.plan(a,1))end;a.i=1
a.ask={pay=H(2,B((b.Civic.meanWeeklyWage(F.Cities()[m])or 20)*0.012*#ab)+D(2)),t=B(an*1.04+10),k=D(5)}end
b.screen='way';return true
end)end
end,
[50]=function(aF,aJ,aj,b,F,z,H,B,aX,cF)
return function(a,e)local l,ax=b.person,a.path[a.i+1]if a.m=='foot'then
local dG=b.cost(b.hero,ax,b.boat)or 8
local u=cF(a)local i,aM=aF.stepEnergy(l,dG),H(10,dG*12)*aJ.SLOW[u]
if u==4 then i=H(1,B(i*1.25))end
if e==2 then return B(aM*0.7),H(1,B(i*1.5)),3+(F.T(ax)==3 and 4 or 0)+aJ.ADD[u]end
return B(aM),i,u==5 and 3 or 0
end
local q=aX(a);local aU=aj.roadClass(ax)local eR=aj.hexHours(q,aU>=2)
local i=H(1,z(aF.stepEnergy(l,4)*(q.kind=='car'and 0.35 or 0.6)))local aP=q.kind=='car'and(aU==0 and aj.spec(q)[9]or 2)or q.kind=='cart'and 2 or 1
local u=cF(a);aP=aP+aJ.ADD[u]*0.5
return B(eR*60*({1,0.75,1.3})[e]*aJ.SLOW[u]),e==2 and i+1 or i,B(aP*({1,0.8+aJ.FAST[u],0.4})[e]+(q.cond<4 and 4 or 0)),q.kind=='car'and(e==2 and 2 or 1)or 0
end
end,
[51]=function(d,cL,C,aj,b,F,Q,z,B)
return function(a,bo)Q.cur=nil
if a.job and b.hero==a.to then
local c4=B(a.road-a.job.t);local s=c4<=0 and a.job.pay or c4<=60 and z(a.job.pay/2)or 0
b.person.cash=b.person.cash+s
local k=s==0 and d('¿‘ÌKJBFw¡⁄C…JG¯CsQZ.')or c4>0 and d('¿‘ÌKJGÏQZAKVof')..b.dollars(s)..'.'or d('¿‘ÌJBWHf')..b.dollars(s)..'.'
bo=(bo and bo..' 'or'')..k;b.log(d('¿'),C(cL[a.job.k])..'. '..k)end
b.sel,b.center=b.hero,b.hero
aj.syncHere();F.updateRoutes()local k=F.S(b.hero)if k then b.Know.onArrive(k);b.Store.swapActiveTown(k);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bo then b.err=bo end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[52]=function(P,bF,d,aj,b,F,Q,bJ,D,L,z,H,aX)
return function(e)local a,l=Q.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=d('˜[JBKoMCo.');return false end
local q=aX(a);local ax=a.path[a.i+1]if a.m=='ride'then
if not q or q.cond<=0 then return Q.stop()end
if q.kind=='car'and(q.fuel or 0)<=0 then b.err=d('–ë*DG–úoÈÁŸ‡÷ÃIAA^FuBKÁ¡.');return false end
if q.kind=='boat'and not aj.shore(ax)then return P.tx(function()L(a,d('˝JCÊE^f~Ì‡¡=⁄P~.'));return true end)end
end
local aM,i,aP,eI=Q.plan(a,e)local bu=(b.hour or 8)*60+(b.minute or 0)
if bu+aM>Q.limit(a)then b.err=d('–£CK]G¯URŒ.');return false end
if l.energy-i<P.cfg.energyStop then b.err=d('˜ZRNG˜SCzJ ZAs]Û');return false end
return P.tx(function()a.msg,a.sp,a.ask=nil,e,nil;a.road=(a.road or 0)+aM
bu=bu+aM;b.hour,b.minute=z(bu/60),z(bu%60)l.energy=H(0,l.energy-i)b.hero=ax;a.i=a.i+1
if q then q.hex=ax;if q.kind=='car'then q.fuel=H(0,q.fuel-eI)end end
b.Items.onHexEnter(ax);if q then aj.activeVid=q.id end;aj.syncHere()if aP>0 and D(100)<=aP then
if q and q.kind=='car'and q.cond>2 and b.Fix and a.i<#a.path and D(100)<=60 then b.Fix.breakdown(a)elseif q then q.cond=H(0,q.cond-2);a.msg=q.kind=='car'and d('–ß-w≈D”EAKJEYS].')or d('˙Iz”BA„S.')
if q.cond==0 then a.msg=d('˝JC…+NG¿zJFŸ…Â.')elseif e==2 and D(100)<=12 then a.msg=a.msg..bJ(a,{h=-6,hurt=1})end
else l.health=H(3,l.health-3);a.msg=d('˜TFTUFXUG˛iUI˘S.')end
end
if a.i>=#a.path then L(a,a.msg);return true end
local k=Q.town(a)if k and k~=a.seen then a.seen=k;a.msg=(a.msg and a.msg..' 'or'')..d('›PAﬁe ')..F.title(F.Cities()[k])..'.'end
a.q=a.q+1
local eT=bu>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not k and D(100)<=a.q*9+eT then
local aa=bF[a.m=='foot'and'foot'or'wheels'];local s=D(#aa);if s==a.last then s=s%#aa+1 end
a.ev,a.last,a.q=s,s,0
end
return true
end)end
end,
[53]=function(P,bF,d,S,C,b,Q,bJ,ae,cW,D,fb,aX)
return function(e)local a=Q.cur;local i=a and a.ev and bF[a.m=='foot'and'foot'or'wheels'][a.ev]
if not i then return false end
local J=i[e+1]if(J[2].c or 0)<0 and b.person.cash<-J[2].c then b.err=d('˜ÊEPdRN.');return false end
if(J[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=d('¿V⁄PdRN.');return false end
return P.tx(function()local aU=not J[4]or D(100)<=ae(J[4][2]+(S.s(J[4][1])-5)*6,8,95)local c=aU and J[2]or J[5]a.ev=nil;a.msg=C(aU and J[3]or J[6])..bJ(a,c)..fb(c,a)if c.fix and b.Fix and a.m=='ride'and aX(a)and aX(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cW(b.person);return true
end)end
end,
[54]=function(P,d,b,Q,bJ)
return function()local a,l=Q.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=d('¿Ÿ*zJFKB]Q.');return false end
if l.energy>=96 and l.satiety>60 then b.err=d('›Õ~‰q.');return false end
return P.tx(function()local cP=l.satiety<70 and(l.rations or 0)>0
if cP then l.rations=l.rations-1 end
bJ(a,{t=60,e=9,s=cP and 40 or 0,st=-3})a.msg=cP and d('˛‡¡F¡qd“o.')or d('–ßdÎOG˙ÿEÔÕEKÁC∆[J&T.');return true
end)end
end,
[55]=function(P,d,b,bg,Q,ae,cW,U,e6)
return function()local a,l=Q.cur,b.person
if not a or a.ev then return false end
return P.tx(function()local dN=bg.newLedger(l)if(l.rations or 0)>0 and l.satiety<60 then l.rations=l.rations-1;l.satiety=ae(l.satiety+40,0,100)end
local bt=e6(a)b.pause(4)bg.passNight(dN,bt)if cW(l)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=U(a.q+2,6)a.msg=bt=='open'and d('¯IKR^G–ó¡ eFtRN.')or bt=='tent'and d('¯I*JQG˛-w~ZPÍ≈qJ.')or bt=='ride'and d('¯I∆stWUG›“LIhC—Ñj.')or d('¯IKﬂ‰.')
if(l.illness or 0)>=2 then a.msg=d('›WŒA@eG–òˇMCOBÕ€tﬁeÛ')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bg.afterTurn(dN,false)end
return true
end)end
end,
[56]=function(d,aj,b,Q,aX)
return function()local a=Q.cur;local q=a and aX(a)if not q then return false end
if q.kind=='car'and q.fuel<aj.tank(q)then
if not Q.town(a)then b.err=d('–ëUo √IÊEﬁeÂ.');return false end
elseif q.cond>=9 then b.err=d('ı¡PrÛ');return false
elseif not Q.town(a)and not b.Items.hasItem(9)then b.err=d('ı@eCo»W◊AsDFBRN.');return false end
local ay,E=aj.refuelOrRepair(q);if not ay then b.err=E else a.msg=d('–ìYVFÁŸQ.')end
return ay
end
end,
[57]=function(F)
return function(m,n)
local g,bz,e={},{},1
local c0={};for T,a in ipairs(F.Cities()[n].cells)do c0[a]=true end;if F.Cities()[n].stop then c0[F.Cities()[n].stop]=true end
for T,a in ipairs(F.Cities()[m].cells)do g[#g+1]=a;bz[a]=0 end
local aW=F.Cities()[m].stop;if aW and not bz[aW]then g[#g+1]=aW;bz[aW]=0 end
while g[e]do
local x=g[e];e=e+1
if c0[x]then local aB={};while x~=0 do table.insert(aB,1,x);x=bz[x]end;return aB end
for y=1,6 do local M=F.near(x,y);if M and not bz[M]and F.railed(x,M)then bz[M]=x;g[#g+1]=M end end
end
end
end,
[58]=function(b,F,Q,e0,e8)
return function(aN,cj,bA,fa)Q.film=nil
if not b.canFilm or not b.person.alive or cj==bA then return end
local m,n=F.S(cj),F.S(bA);local ab
if aN=='rail'or aN==nil then ab=m and n and e0(m,n)end
if not ab and aN~='air'then local v=n or-1;ab=F.roadPath(cj,function(x)return x==bA or F.S(x)==v end);if ab and aN==nil then aN='bus'end end
if aN=='air'or not ab then ab=e8(cj,bA);if aN~='air'then aN=aN or'bus'end end
if#ab<3 then return end
local o={m=aN or'rail',path=ab,at=1,step=aN=='air'and 2 or 1,from=m,to=n,err=b.err,t0=fa,t1=b.elapsed*24+(b.hour or 8),n=0}if#ab>40*o.step then o.step=math.ceil(#ab/40)end
o.ev=b.screen=='scene'and b.Scene.q[1]~=nil
Q.film=o;b.err=nil
end
end,
[59]=function(aJ,b,F,H,U)
return function(ab,O,bX,ct,bA,d3)local aO=b.oy;b.oy=0
local ad=F.travel(ab,O,bX);local c,f=ad(ab[O])
if bX then local A,q=ad(bA or ab[#ab]);local y=H(1,((A-c)^2+(q-f)^2)^0.5)for e=34,U(y,420),22 do local m,n=c+(A-c)*e/y,f+(q-f)*e/y;local i,o=m+(A-c)*12/y,n+(q-f)*12/y;if m>2 and m<478 and i>2 and i<478 and n>90 and n<425 then for g=-1,1 do b.line(m,n+g,i,o+g)end end end end
if d3 then aJ.paint(d3,86,428)end
local d_=ct=='hero'local u,j=d_ and 23 or 30,d_ and 27 or 18
b.cut(c-u,f-j-2,u*2,j*2);b.box(c-u,f-j-2,u*2,j*2);b.box(c-u+1,f-j-1,u*2-2,j*2-2);b.pic(ct,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aO
end
end,
[60]=function(d,eh,C,b,F,Q,z,H,U,cC,dl)
return function(o)local bX=o.m=='air'local O=U(o.at,#o.path)dl(o.path,O,bX,eh[o.m]or'bus')
local dd=(O-1)/H(1,#o.path-1)local j=z(o.t0+(o.t1-o.t0)*dd)%24
b.header((o.from and F.title(F.Cities()[o.from])or d('˝'))..' - '..(o.to and F.title(F.Cities()[o.to])or''),d('*ÚFzLŸ')..(j<10 and'0'or'')..j..':00')
b.box(16,440,448,18);b.ink(19,443,z(442*dd),12)local dx=bX and{{'ı&rFKÁC∆~FYeCZAOœCˆ.'},{'˙ÿEL+Ay€G˙ŸyS‘.'},{'˜ˆÃBOÂ¡ +U˘qKDÛ'}}
or{{'–óBÍ^ Ú DXFAC yO”ˆ De”.'},{'˜‘+ Oÿ N +“Fw«+Sˆ.'},{'¯BL’C-wNPtWO.'},{'˝eBKÔ”ÿFAX˘CLÃSE∆≈ˆ De”.'}}
b.wrap(C(dx[z(dd*#dx*0.999)+1]),474,444,26,3)if o.hand then b.btn(8,600,464,70,d('˝'),Q.tick)end
b.btn(8,680,464,66,d('˜ '),Q.land)if not b.dry and not b.hostFilm and not o.hand then cC(o)elseif b.hostFilm then o.wait=true end
end
end,
[61]=function(P,bF,d,cL,bH,aJ,C,aj,b,F,Q,eE,z,ck,B,aX,dl,cF)
return function()if Q.film then return eE(Q.film)end
local a,l=Q.cur,b.person
if not a then b.screen=F.S(b.hero)and'place'or'map';return end
if not a.ev and bH.gate('way')then return end
local q=aX(a)if a.m=='ride'and not q then a.m,a.v='foot',nil end
dl(a.path,a.i,false,a.m=='foot'and'hero'or q.kind=='car'and'call'or'lorry',nil,cF(a))b.header((a.m=='foot'and d('¿: ')or aj.name(q)..': ')..F.shortPlace(a.to),d('‡J‘INÍ ')..#a.path-a.i..' ¬∑ '..(#a.path-a.i)*10 ..d(' '))
ck(16,418,d('–ë'),l.energy,100);ck(246,418,d('˜'),l.satiety,100)if q and q.kind=='car'then ck(16,440,d('–¢'),q.fuel,aj.tank(q))else b.text(16,440,d('¿: ')..(l.rations or 0),220,15)end
if q then ck(246,440,d('˜'),q.cond,10)else b.text(246,440,l.tent and d('¿JQÌWy')or d('¿JQAN'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local i=bF[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(C(i[1]),f,444,26,5)for e=1,2 do b.btn(8,630+(e-1)*66,464,60,C(i[e+1][1]),function()Q.answer(e)end)end
return
end
bH.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local s=B(a.job.t-(a.road or 0));b.text(16,f,s>=0 and d('¿‘TfNIB')..(s>=60 and z(s/60)..d('  ')or'')..s%60 ..d('Èo*Ú')or d('¿‘Ì NFoÚf')..-s,414,18);f=f+22 end
local ax=a.path[a.i+1]local m={}if F.W(ax)then m[#m+1]=d('')elseif F.T(ax)==3 then m[#m+1]=d('')end
if F.B(ax)==1 then m[#m+1]=d('')end
if aj.roadClass(ax)>0 then m[#m+1]=d('')else m[#m+1]=d('')end
local k=F.S(ax);if k and not F.Cities()[k].ghost then m[#m+1]=F.title(F.Cities()[k])end
if f<534 then b.text(16,f,d('¿: ')..aJ.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,d('ı: ')..table.concat(m,', ')..'.',414,18)end
local ah=a.m=='foot'and{{'–®'},{'–ë'}}or{{'˙'},{'–ë'},{'–¢'}}local dV=a.m=='foot'and{1,2}or{3,1,2}local u=#dV==2 and 230 or 152
for s,e in ipairs(dV)do
local c=8+(s-1)*(u+4);local aM,i,aP=Q.plan(a,e)
b.card(c,556,u,78,function()Q.go(e)end)b.bold(c+4,561,C(ah[e]),u-8,20,true)b.text(c+4,587,(aM>=60 and z(aM/60)..d('  ')or'')..(aM%60>0 and aM%60 ..d(' ')or'')..d(',  ')..i,u-8,15,true)b.text(c+4,608,aP>0 and d(' ')..aP..'%'or d(' '),u-8,15,true)
end
local d7=q and 113 or 152;local b8={{d('¿'),Q.rest},{d('¯'),Q.night}}if q then b8[3]={q.kind=='car'and q.fuel<aj.tank(q)and d('–ë')or d('–†'),Q.fuel}end
b8[#b8+1]={q and d('ı¡')or d('˝ '),Q.onward}
for e,n in ipairs(b8)do b.btn(8+(e-1)*(d7+4),640,d7,52,n[1],n[2])end
local v=Q.town(a)if a.ask then
if f<534 then b.text(16,f,d('¿H= Y’f')..C(cL[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,d('ı»IKÀ· ')..b.dollars(a.ask.pay),function()P.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,v and d('˙DQ=f')..F.title(F.Cities()[v])or a.m=='ride'and d('–ëH÷o ÃIA')or d('˜Ô”I*Ú'),Q.stop)end
end,
[62]=function(bE,b,z,ac,cw)
return function(e,I,s)local y,e1,g=bE[e],611+z(ac()/7)*4+s,0
local function au(E)g=g+1;return cw(I*53+e*7+g,e1,E)end
local cB,ao=y[2][au(#y[2])],y[3][au(#y[3])]
if cB==5 then ao={3+au(2)}end
local t,av={},{}local function at(o)local aH=o==1 and y[4]or y[5]for T=1,12 do local r=aH[au(#aH)];if(not av[r]or r=='empty'and au(3)==1)and not(r=='garage'and b.year<1905)and not(cB==5 and(r=='garage'or r=='bath'or r=='shop'))then av[r]=true;return r end end
for T,r in ipairs(aH)do if not av[r]and not(r=='garage'and b.year<1905)then av[r]=true;return r end end
return'empty'end
for o,a in ipairs(ao)do t[o]={};for x=1,a do t[o][x]='empty'end end
local e7=ao[1]>(ao[2]or 0)and 1 or au(2)local cY=e7==1 and 1 or ao[1];t[1][cY]='hall'
local Z=#ao==1 and 1 or#ao==2 and 2 or 1+au(2)local bt=Z==1 and(cY==1 and ao[1]or 1)or au(ao[Z]);t[Z][bt]='bed';av.bed=e<4
local dS=e==2 and cB~=5 and{'shop','kitchen'}or{'kitchen','living'}for o,aI in ipairs(t)do for x,r in ipairs(aI)do if r=='empty'then
local E=dS[1];if E and(o==1 or#ao==1)and not av[E]then t[o][x]=E;av[E]=true;table.remove(dS,1)else t[o][x]=at(o)end
end end end
local aW={}for o=1,#ao-1 do local a=au(ao[o+1]);aW[o]={a};if ao[o+1]>=3 and e>=3 then aW[o][2]=(a+1+au(ao[o+1]-2)-1)%ao[o+1]+1;if aW[o][2]==a then aW[o][2]=nil end end end
local aQ={};if b.year>=1905 and au(3)>1 then aQ.power=1 end;if au(2)==1 then aQ.garden=1 end
return{tp=cB,r=t,st=aW,door=cY,up=aQ,cond=3+au(3)+e,rentRate=au(90),dog=e>=2 and au(5-e)==1 or nil,n=s}end
end,
[63]=function(P,bf,d,G,b,F,ac)
return function(e,s)local I,l,w=F.S(b.hero),b.person,G.get()
if not I or e>F.Cities()[I].class+1 then b.err=d('–¢@^V ÃIN.');return false end
if w.h and not w.h.over then b.screen='burgle';return false end
if not bf.can(20,150)then return false end
return P.tx(function()w=G.get();w.last=ac();w.jobs=w.jobs+1;l.energy=l.energy-20
return b.Hands.gig('lock',{id='burgle',c=I,k=e,n=s or 1,lv=e>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[64]=function(bE,ca,d,G,C,b,F,bN)
return function()local I,e=F.S(b.hero),G.look or 1
local v=I and F.Cities()[I]if not v or v.ghost then b.screen='map';return end
b.header(C(bE[e][1]),d('ƒLMC^·@SE∆2,5Ù'))
local f=72
for s=1,3 do
local n=G.plan(e,I,s);local cG=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()G.burgle(e,s)end)local ao={};for o,aI in ipairs(n.r)do ao[o]=#aI end
ca.facade(30,f+128,ao,cG)b.bold(150,f+12,C(({{'¯ '},{'–ó '},{'ıﬂu˘C€˘'}})[s]),310,21)
b.text(150,f+44,d(' ')..bN(n.r)..d(' ¬∑ —ç ')..#n.r..(cG and''or d('·W‘+ABDU')),310,17)local k=n.dog and d('ıEjCpÌRpˆ ˚–ìO—Ñ¸G–úpÌÊ.')or C(({
n.up.power and{'˜Nﬁ= O]G¯BÍ…ToNBV ¡T.'}or{'¿ELi ÃI~∆G–≠u^» ZAÚ=.'},
{'¿JuWÓJFwoﬁVQG¿JuPt“ﬁVjM.'},n.up.garden and{'˜ sˇUFQEEi Íu.'}or{'¯BÔA[pŸ˚˙De]Ftu¸G¯pŸÂ].'}})[s])
b.wrapAt(k,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,d('˝^BUˆ= TˆR+Sˆ.'),448,17)b.btn(8,614,464,60,d('¿'),b.go('street'))end
end,
[65]=function(P,d,G,b,bN,D,bV,B)
return function(e,I,bb,s)return P.tx(function()
local n=G.plan(e,I,s or 1)local j={k=e,c=I,b=n,at=n.door,up=0,noise=0,wake=52-e*5+(bb or 1)*7,left=8+B(bN(n.r)*1.75),got=0,n=0,seen={}}for x=1,bN(n.r)do if bV(j,x)=='bed'and not j.bed then j.bed=x end end
j.own,j.goal=j.bed,j.bed
if n.dog then repeat j.dog=D(bN(n.r))until j.dog~=j.at and j.dog~=j.bed end
j.note=d('–óiÍrJ=G›P*zÁG˜Ÿdq¡-w&Û')G.get().h=j;b.screen='burgle';return true
end)end
end,
[66]=function(d,G,H,U)
return function(j,a0)j.left,j.n=j.left-1,j.n+1
if a0>0 then j.noise=U(100,j.noise+a0)else j.noise=H(0,j.noise-14)end
if j.up<2 then
if j.noise>=j.wake then j.up=2;j.calm=0;j.goal=j.at;j.say=d('Ï¡=WNG–•o ¡Î.')
else j.up=j.noise>=j.wake*0.6 and 1 or 0 end
else
if a0>=6 then j.goal=j.at;j.calm=0 end
if j.own~=j.goal then j.own=G.onward(j.own,j.goal,j)else j.calm=(j.calm or 0)+1;if j.calm>=2 then j.goal=j.bed;if j.own==j.bed then j.up=0;j.noise=U(j.noise,12);j.say=d('–•o ¡G¿≈oP”€FA¡ D.')end end end
end
if j.up==2 and j.own==j.at then j.met=true;j.say=d('˝ÔIY‰dFAiB‘NZBd y.')elseif j.left<=0 then j.met=true;j.own=j.at;j.up=2;j.say=d('–†dSG–•oPSP÷—ÑFBÚP.')end
end
end,
[67]=function(P,d,G,b,bh,D,bU,bV,H,a2,de,dg,cA)
return function(x)local j=G.get().h
if bh(j)or not bU(j,j.at,x)then return false end
return P.tx(function()
local o,p=a2(j,j.at),a2(j,x)local a0=H(2,9+D(5)-de()+(o~=p and 4 or 0))j.note,j.say=(o~=p and d('–õ√&˘Bz”B∆NhDUG› Ãf')or d('›*L€f'))..b.lower(dg(bV(j,x)))..'.',nil;j.at=x
if j.dog==x then
j.dog=nil;local l=b.person
if(l.rations or 0)>0 then l.rations=l.rations-1;j.note=d('ı“tYCY‰pIBÿsG–ìO—ÑPP +qYÔ”=.')else a0=a0+22;j.note=d('ı“tYCY‰pIBÿsG–ìO—Ñﬁ”G–ï@RŒEPdRC.')end
end
cA(j,a0);return true
end)end
end,
[68]=function(P,d,dt,G,C,b,bh,D,bV,H,de,B,cA)
return function(ci)local j=G.get().h
if bh(j)then return false end
if j.seen[j.at]then b.err=d('–óÃIƒ⁄C¡ yJ.');return false end
return P.tx(function()local x=j.at;local g=dt[bV(j,x)]or dt.empty;j.seen[x]=true;j.say=nil
local q=H(1,B(g[1]*(0.5+j.k*0.5)*(40+D(80))/100*(ci and 0.8 or 1)))if D(8)==1 then j.note=d('–óÃIDFÊEKV˘B”ÿ.')else j.got=j.got+q;j.note=d('¯: ')..C(g[1+D(2)])..', '..b.dollars(q)..'.'end
local a0=H(ci and 14 or 4,(ci and 30 or 11)+(x==j.own and 6 or 0)+D(5)-de())cA(j,a0);if not ci and not j.met then cA(j,1)end
return true
end)end
end,
[69]=function(P,d,G,S,b,bh,a_,H,a2)
return function()local j=G.get().h;if bh(j)then return false end
local o=a2(j,j.at)if j.at~=j.b.door and o>1 then b.err=d('˙ˆB…ƒ:WDMÃI∆Lƒh—ç.');return false end
return P.tx(function()
j.say=nil
if j.at==j.b.door then a_(j);j.note=d('˝ÔIs‰BByGı‘M&Û');return true end
local ay=S.hit((S.run(58)))if ay then j.note=d('–†iB”ÿFÀD*oPd T H].')
else b.person.health=H(5,b.person.health-6);j.note=d('˜FTFG–òUŸ“^rG˜N sAÂC‘+.')end
a_(j,not ay);return true
end)end
end,
[70]=function(P,cH,bf,d,G,S,b,ae,D,z,a_,H,ac,a2)
return function(m)local j,l,w=G.get().h,b.person,G.get()if not j or j.over or not j.met then return false end
P.tx(function()local t=D(100);j.say=nil
if m==1 then
if t<=S.run(a2(j,j.at)==1 and 72 or 52)then j.note=d('ÏjF‹eFCS¡ÎG–£€.');a_(j,D(2)==1)
else j.got=z(j.got/2);l.health=H(5,l.health-12);j.note=d('¿‰”A Í∆Â]FKVoByA‡JdIﬂÛ');a_(j,true)end
elseif m==2 then
if t<=S.sneak(52)and j.left>0 then
j.met,j.calm,j.goal,j.noise=nil,2,j.bed,H(0,j.noise-30)local s=G.near(j,j.at);j.own=j.at==j.bed and s[D(#s)]or G.onward(j.at,j.bed,j)j.note=d('–•orDW iKP@  YPdF”qK¡ﬂWÛ')
else j.note=d('–ò-Bj“jÒ AKG–•oP€EK„Z P.');j.got=0;a_(j,true)end
else
bf.warm(j.c,15)if t<=8+j.k*2 then
w.kills=w.kills+1;w.ghost=ac()+10+D(20);bf.name(6);l.stress=ae(l.stress+35,0,100);l.mood=ae((l.mood or 60)-30,0,100);bf.warm(j.c,25)
j.note=d('–õiBJBAKdÿG–•o J“Gı@NhsÿJ.');a_(j,true)cH.openCase(j.c,d('–£'),150,60,5);j.case=true
elseif t<=50+bf.nerve(l)+bf.armed()then j.note=d('˛eTPP“tYG›WZFÔI€Û');a_(j,true)
else l.health=H(5,l.health-20);j.got=0;j.note=d('–£ oBÓJ‘I≈¡qKœC≈G˜ÊˆFŸN.');a_(j,true)end
end
return true
end)end
end,
[71]=function(P,bE,ca,N,d,G,C,b,bh,U,eZ,a2,dg,B)
return function()local w=G.get();local j=w.h
if not j then b.screen='street';return end
if not j.b then local e,a=j.k,j.c;G.enter(e,a,1);j=G.get().h end
if b.Rules.gate('burgle')then return end
b.header(d('–ß '),C(bE[j.k][1])..(j.over and''or d('·@EONB~V ')..j.left))local aB=eZ(j)
if b.dry then return end
local t,T,aA,dX,aq=ca.layout(j.b)local aO=b.oy;b.oy=0
N.show(aB)if not bh(j)then for T,x in ipairs(G.near(j,j.at))do
local o,a=a2(j,x);local c,f,k=aq+(a-1)*aA,ca.BASE-o*dX,dg(t[o][a])local s=j.seen[x]and 13 or 15
b.cut(c+4,f+4,aA-7,20);b.box(c+4,f+4,aA-7,20);b.text(c+5,f+6,k,aA-9,s,true)
b.hit(c,f,aA,dX,function()G.step(x)end,k)end end
b.oy=aO
b.bar(408,j.up==2 and d('–• ¡')or j.up==1 and d('ıeN=')or d('–®'),U(100,B(j.noise/j.wake*100)),100)b.bold(16,438,d('ı : ')..b.dollars(j.got),400,20)
if not j.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((j.say and j.say..' 'or'')..j.note,468,444,22,3)+4
if j.over then
b.wrap(j.case and d('ıd⁄JG–ßL’“AW.')or d('–£HPﬁNC[Ú ˚√œ¸G–≠wƒ.'),f,444,22)
b.btn(8,610,464,68,d('–£  '),function()P.tx(function()G.get().h=nil end);b.screen='street'end)elseif j.met then
for e,y in ipairs({{'–ë'},{'˜'},{'˝'}})do b.btn(8+(e-1)*156,556,152,72,C(y),function()G.awake(e)end)end
else
local aK=j.seen[j.at]b.btn(8,546,228,60,aK and d('˙')or d('˙ '),function()G.search()end)b.btn(244,546,228,60,aK and d('˙')or d('˙«DH'),function()G.search(true)end)
b.btn(8,614,228,60,d('–ó'),G.still)b.btn(244,614,228,60,j.at==j.b.door and d('–£  ')or a2(j,j.at)==1 and d('›’A Í]')or d('›~:*zÁ'),G.out)
end
end
end,
[72]=function(dr,ds,b,W,D,z)
return function(a,ba)local u,j,s=ba==1 and 5 or 6,ba==3 and 6 or 5,ba==1 and 3 or 4
local aT
for fe=1,60 do
if fe%4==0 then b.pause(3)end
local av,aH,az={},{},0
for T=1,s do
local ab
for T=1,12 do
local O=D(u*j)if not av[O]then
local l,a1,cE={O},{[O]=true},4+D(5)while#l<cE do
local J={}for y=1,4 do local c,f=(O-1)%u+dr[y],z((O-1)/u)+ds[y];local M=1+c+f*u
if c>=0 and c<u and f>=0 and f<j and not av[M]and not a1[M]then
local c9=0;for i=1,4 do local m,n=c+dr[i],f+ds[i];if m>=0 and m<u and n>=0 and n<j and a1[1+m+n*u]then c9=c9+1 end end
if c9==1 then J[#J+1]=M end
end end
if#J==0 then break end
O=J[D(#J)];a1[O]=true;l[#l+1]=O
end
local m,n=l[1],l[#l]if#l>=4 and W((m-1)%u-(n-1)%u)+W(z((m-1)/u)-z((n-1)/u))>=2 then ab=l;break end
end
end
if not ab then break end
for T,x in ipairs(ab)do av[x]=true end
aH[#aH+1]=ab;az=az+#ab-1
end
if#aH==s and(not aT or az>aT.all)then aT={list=aH,used=av,all=az};if az>=s*4.6 then break end end
end
if not aT then aT={list={{1,2,3,4},{u+1,u+2,u+3,u+4},{2*u+1,2*u+2,2*u+3,2*u+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=u,j,{},{},{},0
for e,l in ipairs(aT.list)do a.p[e]={l[1],l[#l]};a.l[e]={}end
for x=1,u*j do if not aT.used[x]and D(5)<=2 and#aT.list==s then a.b[#a.b+1]=x end end
a.m=aT.all+7-ba;a.look=D(99999);a.sol=aT.list
end
end,
[73]=function(V,d,b,W,L,z,bU,H,bx)
return function(a,x)local e,d0=bx(a,x)
local O=a.at
local aa=O and a.l[O]if aa and#aa>0 and x~=aa[#aa]and(not e or e==O and d0 and aa[1]~=x)and not bU(a,O)then
local m=aa[#aa];local c,f,A,q=(m-1)%a.w,z((m-1)/a.w),(x-1)%a.w,z((x-1)/a.w)if c~=A and f~=q then b.err=d('¿H~ ¡“ÊE:PÔF& ZAÍ.');return end
local s=H(W(A-c),W(q-f));local a6,a7=(A>c and 1 or A<c and-1 or 0),(q>f and 1 or q<f and-1 or 0)for k=1,s do local M=1+c+a6*k+(f+a7*k)*a.w;local J,i=bx(a,M);if J and not(M==x and J==O and i)then b.err=d('–¢i s»G¿H~B…Xœ TQ=.');return end end
if s>V.wire.left(a)then b.err=d('¿H~PﬂQCuZ=G˜&MC€Û');return end
for k=1,s do aa[#aa+1]=1+c+a6*k+(f+a7*k)*a.w end
if bU(a,O)then
a.at=nil
local az=true;for g=1,#a.p do az=az and bU(a,g)end
if az then L(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,d('–©¡ ≈Z&^fjMFuMq≈M=G–òRNFA—çwÙD.'))end
end
return
end
if not e or e==0 then b.err=not O and d('˜[JB[MC∆zj ZA+OMS.')or d('˜ˆB„~RCY”.');return end
local bk=a.l[e]if d0 then
if#bk==1 and bk[1]==x then a.l[e]={};a.at=nil;return end
if#bk>1 then a.cut=a.cut+1 end
a.l[e]={x};a.at=e
else for g,M in ipairs(bk)do if M==x then if g<#bk then for r=#bk,g+1,-1 do bk[r]=nil end;a.cut=a.cut+1 end;a.at=e;break end end end
if a.cut>=a.m-4 then L(0,d('˛QÌB y’G–•o s¡WFX.'))end
end
end,
[74]=function(h,_,Y)
return function(e,c,f)if e==1 then
h.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});h.box(c-5,f+8,10,9);h.path({c-5,f+12,c+5,f+12});h.ball(c,f-4,13,2)elseif e==2 then
h.ball(c,f+14,3,1);h.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif e==3 then
h.ball(c,f-3,3,1);for g=0,2 do local m=g*2.094+0.4;h.shape(h.oval(c+_(m)*8,f-3+Y(m)*8,6,5,8),4)end;h.ball(c,f-3,15,2);h.solid(c-9,f+13,18,4)else
h.ball(c-5,f-1,7,4);h.solid(c+6,f-7,8,3);h.ball(c+10,f+4,3,1);h.box(c-16,f-13,32,27)
end
end
end,
[75]=function(b,W,H,U)
return function(e,aD,be,aR,bC)local bQ=be==bC;local m,n=U(aD,aR),U(be,bC);local s=H(W(aD-aR),W(be-bC))if e==1 then if bQ then b.ink(m,n-3,s,7)else b.ink(m-3,n,7,s)end
elseif e==2 then if bQ then b.ink(m,n-5,s,3);b.ink(m,n+3,s,3)else b.ink(m-5,n,3,s);b.ink(m+3,n,3,s)end
elseif e==3 then for g=0,s-8,14 do if bQ then b.ink(m+g,n-4,9,9)else b.ink(m-4,n+g,9,9)end end
else if bQ then b.ink(m,n-1,s,3)else b.ink(m-1,n,3,s)end;for g=4,s-4,14 do if bQ then b.ink(m+g,n-6,3,13)else b.ink(m-6,n+g,13,3)end end end
end
end,
[76]=function(V,d,h,b,K,eD,L,z,eK,bx,ff)
return function(a,f)local k,aq,b5=eK(a)local am=V.wire.left(a)b.text(16,70,d('¿H~BﬂQFf')..am..d('· y’V ')..a.cut,410,19)local function O(x)return aq+((x-1)%a.w+0.5)*k,b5+(z((x-1)/a.w)+0.5)*k end
h.show('wire'..a.look,8,116,471,548,function()for e,l in ipairs(a.p)do for i=1,2 do
local c,r=O(l[i]);local t=k/2-8
if i==1 then eD(e,c,r)else h.solid(c-4,r-16,8,5);h.solid(c-4,r+12,8,5);h.shape({c-9,r-11,c+9,r-11,c+9,r+12,c-9,r+12},2)end
h.box(c-t,r-t,t*2,t*2);h.box(c-t-3,r-t-3,t*2+6,t*2+6)
end end
for T,x in ipairs(a.b)do local c,r=O(x);local t=k/2-5
for g=0,2 do h.path({c-t,r-t+12+g*(t*0.6),c+t*0.2,r-t+9+g*(t*0.6),c+t,r-t+13+g*(t*0.6)})end
h.shape({c-t,r-t,c+t,r-t,c+t,r+t,c-t,r+t},4)end
for x=1,a.w*a.h do local c,r=O(x);h.ball(c,r,3,1)end
for i=0,3 do h.ball(i%2==0 and aq-4 or aq+k*a.w+4,i<2 and b5-4 or b5+k*a.h+4,4,2)end
h.box(aq-10,b5-10,k*a.w+20,k*a.h+20);h.box(aq-13,b5-13,k*a.w+26,k*a.h+26)end)b.oy=b.oy or 0;local J=b.oy;b.oy=0
for e,aa in ipairs(a.l)do
for g=2,#aa do local aD,b6=O(aa[g-1]);local aR,b7=O(aa[g]);local t=k/2-5
local T,eF=bx(a,aa[g-1]);local T,eG=bx(a,aa[g]);local a6,a7=(aR>aD and 1 or aR<aD and-1 or 0),(b7>b6 and 1 or b7<b6 and-1 or 0)if eF then aD,b6=aD+a6*t,b6+a7*t end;if eG then aR,b7=aR-a6*t,b7-a7*t end
ff(e,aD,b6,aR,b7)end
for g,M in ipairs(aa)do local T,i=bx(a,M);if not i then local c,r=O(M);local a9=a.at==e and g==#aa;local t=a9 and 11 or 6;b.ink(c-t,r-t,t*2+1,t*2+1);if a9 then b.cut(c-6,r-6,13,13)end end end
end
for e,l in ipairs(a.p)do for i=1,2 do local c,r=O(l[i]);local t=k/2-8
b.cut(c+t-19,r-t+1,18,20);b.bold(c+t-20,r-t+1,tostring(e),18,17,true)if a.at==e and#a.l[e]>0 and a.l[e][1]==l[i]then for g=4,6 do b.box(c-t-g,r-t-g,(t+g)*2,(t+g)*2)end end
end end
for x=1,a.w*a.h do local c,r=O(x);b.hit(c-k/2,r-k/2,k,k,K(function()V.wire.tap(a,x)end),'nail '..x)end
b.oy=J
b.wrap(a.at and d('ı+MC„~ ')..a.at..d('ﬂ*C“t C^H.')or d('¯MC∆zjq+MC„~ﬂ*+OMSˆW“t C^H.'),534,444,23,2)
b.btn(8,594,464,58,d('¿«≈‹EDL'),K(function()a.quit=1;L(0,d('˜N*H¡@≈G›rLÒDtÀ.'))end))end
end,
[77]=function(V,d,b,aG,L)
return function(a,e)if a.st~=2 and a.st~=4 then return end
if a.n[e]<1 then b.err=a.st==2 and d('–≠BCY≈U.')or d('–≠BCQ”.');return end
local eH=V.wheel.across(a,e)or a.free
a.n[e]=a.n[e]-1;a.msg=nil
if not eH and aG(a,a.last==e and d('–¢BCÌBOBKG˛XÃEz”EAKÔ”‘IÍ^.')or d('˜‘+ﬁTG˛XÃEL‘Z.'))then return end
a.free=nil;a.last=e
local am=0;for g=1,5 do am=am+a.n[g]end
if am>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
L(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and d('˛XÃEDJET H]G˜HCŒEÕ&@Q.')or d('–ïNG˜ŒÌZNFTWyTFYO OÂ.'))
end
end,
[78]=function(h,b,_,af,Y,dk)
return function(a)local db,aQ,b3=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local eu,aZ=128,372
local function O(m,c,f)return eu+c*_(m)-f*Y(m),aZ+c*Y(m)+f*_(m)end
local bs=b3-(aQ and 0.075 or 0)
local function a3(...)local g,J={...},{};for e=1,#g,2 do J[e],J[e+1]=O(bs,g[e],g[e+1])end;return J end
local function w(at,...)h.shape(a3(...),at)end
local function ap(c,f,t,at,n)local m,y=O(bs,c,f);h.ball(m,y,t,at,n)end
local t=db and 37 or 34
local function bG(c,f)return O(b3,c,f)end
if a.put==1 then for T,g in ipairs({{46,0},{-46,0}})do local c,f=bG(g[1],g[2]-9);h.shape(h.soft({c-13,f+9,c-10,f-8,c+4,f-12,c+13,f-3,c+13,f+9},1),3)end end
if aQ then
local c,f=bG(150,0);local T,v=O(bs,150,db and-42 or-26)h.solid(c-18,v,36,5);local j=f-v-12
for e=0,1 do local m,n=v+5+j*e/2,v+5+j*(e+1)/2;h.path({c-14,m,c+14,n});h.path({c+14,m,c-14,n});h.path({c-11,m,c+17,n});h.path({c+11,m,c-17,n})end
h.solid(c-22,f-8,44,8)if a.put==2 then h.box(c-40,f,80,9)end
local m,n=O(bs,210,-t);h.ball(m,n,5,1);h.ball(m,n,15,2)
local A,q=bG(304,0);dk(A,q-t,t)elseif a.put==2 then local c,f=bG(150,0);h.box(c-40,f-2,80,9)end
local dZ=a.where==2 and 6 or 0
do local c,f=O(bs,0,-t+dZ);dk(c,f,t)end
if not aQ then local c,f=O(bs,210,-t+dZ);dk(c,f,t,true)end
local function ce(c,bq,bL)local l={};for e=0,12 do local i=af+e*af/12;l[#l+1]=c+_(i)*bq;l[#l+1]=bL+Y(i)*bq end;return a3(table.unpack(l))end
if db then
h.shape(ce(0,50,-38),4);h.shape(ce(210,50,-38),4);w(1,44,-34,166,-34,166,-27,44,-27)ap(250,-98,12,2);ap(250,-98,5,1);w(1,244,-86,250,-86,250,-60,244,-60)w(3,-24,-92,-24,-126,24,-126,24,-92);w(3,34,-92,34,-126,84,-126,90,-92)h.path(a3(29,-130,29,-40));h.path(a3(94,-86,94,-40));w(1,68,-78,84,-78,84,-74,68,-74)
for e=0,5 do h.path(a3(124+e*13,-82,124+e*13,-52))end
w(1,232,-96,240,-96,240,-40,232,-40)w(1,-44,-140,104,-140,108,-132,-44,-132)w(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
h.shape(ce(0,42,-26),2);h.shape(ce(210,42,-26),2)
ap(256,-56,8,2,9);w(1,-66,-62,-58,-62,-58,-50,-66,-50)w(1,236,-36,270,-36,270,-27,236,-27);w(1,-74,-36,-44,-36,-44,-27,-74,-27)w(3,12,-82,30,-112,72,-112,72,-82);w(3,79,-82,79,-112,116,-112,150,-82)h.path(a3(76,-116,76,-30));h.path(a3(154,-78,150,-30));w(1,84,-70,100,-70,100,-66,84,-66);w(1,12,-70,28,-70,28,-66,12,-66)
h.path(a3(-60,-58,250,-56))w(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local dA,dB=O(b3,-124,0)for i=0,3 do h.path({8,dB+i+(8-dA)*b3,471,dB+i+(471-dA)*b3})end
if a.where==1 then local c,f=bG(318,0);h.solid(c-3,f-62,5,62);h.shape({c-22,f-62,c,f-100,c+22,f-62},2);h.shape({c-9,f-68,c+9,f-68,c+9,f-80},1)
elseif a.where==2 then for e,g in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do h.ball(g[1],g[2],g[3],e%2==0 and 4 or 3,7)end
for e=0,14 do local c,f=20+e*31,146+e*47%90;h.path({c,f,c-7,f+16})end
else for e=0,3 do h.solid(40+e*120,396,56,5)end end
for e=0,2 do local c=28+e*170;local f=158+e*47%30;h.path({c,f,c+10,f-8,c+20,f})end
h.hill(150,340,130,70);h.hill(370,340,150,96)end
end,
[79]=function(V,h,bq,b,R,ak,K,_,af,B,Y)
return function(a)h.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then h.ball(R,ak,20,2)else h.ball(R,ak,20,3)end
for e=0,4 do local m=(e+0.5)*2*af/5-af/2;h.ball(R+_(m)*82,ak+Y(m)*82,11,1)end
h.ball(R,ak,100,2);h.ball(R,ak,106,2);h.ball(R,ak,121,1);h.ball(R,ak,124,2)if a.st==2 then h.ball(R,ak+6,bq+8,1,bq-2)else h.ball(R,ak,bq,1)end
local l={};for e=0,24 do local m=af+e*af/24;l[#l+1]=R+_(m)*168;l[#l+1]=ak+16+Y(m)*160 end
h.path(l);for i=1,2 do local g={};for e=1,#l,2 do g[e],g[e+1]=l[e],l[e+1]-i end;h.path(g)end;h.mark(l)h.path({8,ak+16,R-168,ak+16});h.path({R+168,ak+16,471,ak+16});h.lines(8,150,463,9,4)for i=0,3 do h.path({8,(a.st==2 and 422 or 427)+i,471,(a.st==2 and 422 or 427)+i})end
end)local function bS(c,f,t)local l={};for i=0,6 do l[#l+1]=B(c+_(i*af/3)*t);l[#l+1]=B(f+Y(i*af/3)*t)end;b.g:polyline(l)end
for e=1,5 do
local m=(e-1)*2*af/5-af/2;local c,r=B(R+_(m)*58),B(ak+Y(m)*58)local s=a.n[e]if a.st==2 and s==0 then b.ink(c-4,r-4,9,9);bS(c,r,10)
elseif a.st==4 and s==0 then for t=1,18 do bS(c,r,t)end
else
bS(c,r,19);bS(c,r,18)if a.st==2 then b.bold(c-18,r-12,tostring(s),36,22,true)else b.ink(c-3,r-3,7,7)end
if a.last and(a.free or V.wheel.across(a,e))then for t=23,26 do bS(c,r,t)end end
end
b.hit(c-32,r-32,64,64,K(function()V.wheel.nut(a,e)end),'nut '..e)
end
end
end,
[80]=function(V,d,ei,h,bI,C,b,K,ez,e2)
return function(a,f)if not a.st then V.wheel.new(a,2)end
for e,v in ipairs(bI)do local c=8+(e-1)*106
if e==a.st then b.bold(c,68,e..'. '..C(v),106,16);b.line(c,90,c+92,90);b.line(c,91,c+92,91);b.line(c,92,c+92,92)else b.text(c,68,e..'. '..C(v),106,16)end end
local J=b.oy;b.oy=0
if a.st==1 or a.st==3 then h.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()e2(a)end)else ez(a)end
b.oy=J
local i=d('˙: ')..a.err..d('  4')if a.st==1 then
local ar=b.wrap(C(ei[a.where][1]),402,444,24,3)
b.bold(16,ar+4,d('–ßwKÁM?'),440,20)for e,v in ipairs({d('˛iAKﬂX¡'),d('˝‘Àr@^O'),d('¯ŒFA DM')})do b.btn(8,490+(e-1)*56,464,50,v,K(function()V.wheel.prop(a,e)end))end
elseif a.st==3 then
b.wrap(d('–ìA»FoB∆^OGÏd]CXÃE¡ ^.'),406,444,24,2)b.text(16,462,i,440,18)b.btn(8,500,464,62,d('¿‡÷sd]'),K(function()V.wheel.lift(a)end))
else
b.bold(16,424,i,440,19)local ar=452;if a.msg then ar=b.wrap(a.msg,ar,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and d('–údET”G˜dÈÁŸ»IˆˆﬁÀ.'))or(not a.last and(a.st==2 and d('˙≈ CG–ßpE—çwÊEKeV ‡J‘G¯MC ˆ.')or d('–¢LIs≈MCTˆ*EOG¯MC ˆ.')))
or d('˜+ˆˇÙL’ ~”f~œCy+U.'),ar,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and d('˛”€fLMCˆˆ')or a.oil>0 and d('˛”IdB¬∑ ~o O')or d('–údEuZ‘'),K(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=d('¿ÍB…”]:R«ÁŸ ˆ.')end end))end
end
end
end}