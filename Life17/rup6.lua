return{[1]=function(P,cK,e,cQ,w,D,b,F,cl,af,bN,E,z,c5,H,U,bw,bY,A,e9,b6)
return function(d,eZ,a3,a)local I,k=F.S(b.hero)or 1,b.person
local n,g=cK[d],cQ[eZ]local dH=a and a.bags or 3
return P.tx(function()if a and not a.alarm and dH==0 then b6(I,6);return a.quit and e('–†pIE~^FT*zŸ.')or cl(I,e('¿ ¡'),60,20,10)and e('˜e sKZ Ÿ˘G–ëNW.')or e('–£AL’›ÂFAÙt.')end
local aq=E(100)<=af(58+bN()-n[4]+bY(k)/2-g[2]-z(c5(I)/4)-(a and a.alarm and 34 or 0)+(b.Odds.s(4)-5)*3,6,94)b6(I,25+d*10)local i=D(n[1])..'. 'if aq then
local t=A(n[3]*g[3]*(0.35+dH*0.25)*(80+E(40))/100);local aI=A(t/(1+#w.gang*0.5));e9(k,aI);bw(6+d*4)
for T,C in ipairs(w.gang)do C.l=U(100,C.l+10);C.s=U(60,C.s+2)end
i=i..e('–ßDGıœE')..b.dollars(t)..e('F BY ')..b.dollars(aI)..'.'else
k.health=H(5,k.health-10-E(15));local C=w.gang[E(#w.gang)]
i=i..e('˜OXJ›YÈYG˙DSJpIE‡G')if C and E(2)==1 then for x,c in ipairs(w.gang)do if c==C then table.remove(w.gang,x);break end end;i=i..C.n..e('RCÒÔ=.')end
end
if cl(I,e('ıi¡ŒRJ¡'),150,45,aq and 0 or 30)then i=i..e(' ıd KJFNW.')end
b.log(e('¯¡'),i)return i
end)end
end,
[2]=function(P,cL,e,G,w,b,F,cT,ew,cl,af,bN,E,z,H,U,bw,bY,ab,b6)
return function(dr)local I,k=F.S(b.hero),b.person
local a6,cC=G.boss(I)if#w.gang<1 and dr~=3 then b.err=e('˙^ﬂŸ˘RC«G˜yLMCˆ.');return false end
if not ew(28,180)then return false end
return P.tx(function()w.last=ab();k.energy=k.energy-28
local dZ=bN()+bY(k)/2+cT()+(w.turf[I]or 0)/4
local i
if dr==2 then
if E(100)<=b.Odds.calc(34+z(w.rep/3),{{k=5,w=5},{k=4,w=2}})then local t=12+E(10);w.turf[I]=U(90,(w.turf[I]or 0)+t);i=a6..e('ﬂDZPj Â]G–ßh›F≈A∆.')
else bw(-2);i=a6..e('PJFK=qƒZPÙP —ÑÀ.')end
elseif dr==1 then
b6(I,12)if E(100)<=af(50+dZ-cC,8,92)then local t=18+E(14);w.turf[I]=U(100,(w.turf[I]or 0)+t);bw(4);i=e('˝CŸ˘ BjG–§[Aj“LIsˆ*E tWV.')
else k.health=H(5,k.health-10-E(12));w.turf[I]=H(0,(w.turf[I]or 0)-10);for T,C in ipairs(w.gang)do C.l=C.l-8 end;i=e('˙DÚÿOG')..a6..e('@C…ƒS @^.')end
else
b6(I,35)if E(100)<=af(22+dZ-cC/2,5,80)then
w.kills=w.kills+1;w.dead[I]=(w.dead[I]or 0)+1;w.turf[I]=U(100,(w.turf[I]or 0)+45);bw(14);k.stress=af(k.stress+30,0,100);w.ghost=ab()+8+E(20)i=a6..e('ÕÁC…o —çﬂŸ˘G¯BKe[ÕE]E˘NVFACXSA∆d.')
if b.Past then b.Past.add(F.title(F.Cities()[I])..e('fDHEoBŸ˘RCDJ.'),true)end
if cl(I,e('–£'),200,100,15)then i=i..e(' ¿Y˘“ÊCXS.')end
elseif E(100)<=22 then k.health,k.alive,k.deathCause=0,false,'violence';k.deathNote=a6..e(' JPdG˜R‰ÕﬂCX~o”.');cL.checkDeathBio();return true
else k.health=H(4,k.health-35);bw(-3);w.vend=ab()+5+E(12);i=a6..e('PZqsKZGıd“ÊCz‘IsQ.')end
end
if(w.turf[I]or 0)>=100 and not w.crown then w.crown=true;if b.Past then b.Past.add(e('–£Ÿ˘‹eB')..F.title(F.Cities()[I])..e('“LI .'))end end
b.log(e('–£˘'),i);b.err=i
return true
end)end
end,
[3]=function(P,cK,e,G,cQ,w,D,b,F,cT,bN,z,c5,bY,A)
return function()local k,I=b.person,F.S(b.hero)local v=I and F.Cities()[I];if v and v.ghost then I=nil end
b.header(e('–£˘'),G.title()..(w.kills>0 and e('„ÎV√A')..w.kills or''))
b.bar(80,e('–òÎŸ˘'),w.rep,100);b.bar(108,e('ı&&CKŸ˘'),c5(I),100)b.text(16,134,e('–†ﬂ ThDOŒWÿFBO&˘hÛ'),448,16)
b.tabs({e('˝'),e('–ë'),e('–†')})if not I then b.wrap(e('ı Ã‹O÷⁄G–ëSA+Œ.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,e('˛'),G.pocket)
b.btn(164,206,152,50,e('–õ'),G.shoplift)b.btn(320,206,152,50,e('¿'),G.mug)local aR,bo=b.Odds.caught(I,14)b.text(16,259,e('¿ˆ: ')..aR..e('  100 ¬∑ ')..b.Odds.why(bo,2),448,15)b.bold(16,277,e('–óJ’IÙ@^„ 2,5Ù'),448,17)
for d,y in ipairs(G.DWELL)do b.btn(8+(d-1)%2*236,298+z((d-1)/2)*60,228,54,D(y[1]),function()G.scout(d)end)end
b.bold(16,424,e('–ëÁCSEÕ◊'),448,18)if w.pick then
for d,g in ipairs(cQ)do b.btn(8,450+(d-1)*58,464,52,D(g[1]),function()G.big(w.pick,d)end)end
b.btn(8,626,464,52,e('¿'),function()w.pick=nil end)else
for d,n in ipairs(cK)do b.btn(8,450+(d-1)*58,464,52,D(n[1])..e(' ¬∑ ˆ ')..d..e(' ¬∑  ')..b.dollars(A(n[3]*1.4)),function()w.pick=d end)end
b.text(16,634,e('–óBDE«@EDBFBM= uEÁÛ'),448,16)end
elseif b.filter==2 then
local f=206
for d,C in ipairs(w.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=C.n,cid=C.c or 1,fem=C.f,craftId=1},C.l<35 and 2 or nil)
b.bold(72,f+6,C.n,200,19);b.text(72,f+32,e(' ')..C.s..e('„PL]DI')..C.l,270,17)b.btn(352,f+7,112,44,e('ı'),function()P.tx(function()table.remove(w.gang,d)end)end);f=f+63
end
b.text(16,f+2,e('–ò⁄R+Sf')..b.dollars(w.inc or 0)..e('rCY'),448,17);f=f+28
if#w.gang<5 then
for T,C in ipairs(G.recruits(I))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=C.n,cid=C.c,fem=C.f,craftId=1})b.bold(72,f+6,C.n,200,19);b.text(72,f+32,e(' ')..C.s..e('„ ¡P*]'),270,17)
b.btn(332,f+7,132,44,e('ı ¬∑ ')..b.dollars(C.s*2),function()G.hire(C)end);f=f+63 end end
end
else
local a6,cC=G.boss(I);local q=w.turf[I]or 0
b.bar(214,F.title(v),q,100)local f=b.wrap(q>=100 and e('–ìePG¿ÈBƒ ÃIAˆAASF&w…KM.')or e('–•oﬂŸ˘f')..a6..e('G–ïEZB')..cC..e(',  ')..A(bN()+bY(k)/2+cT())..'.',246,444,25,3)+8
if q<100 then
b.btn(8,f,464,56,e('€Ã÷œEˆ'),function()G.fight(1)end)b.btn(8,f+62,464,56,e('˝⁄ViM= EOS'),function()G.fight(2)end)b.btn(8,f+124,464,56,e('–£ ...'),function()b.confirm(e('¿A∆Dÿ?'),e('–úÊﬁK”Ij^G¿Y˘ÕN pQFB]ˆ*z”WŒ.'),function()G.fight(3)end,e('–ò'))end)
end
f=f+(q<100 and 190 or 6)b.btn(8,f,464,56,e('¯J&rŸ˘f')..(w.cop[I]and e('∆ hDe')or b.Power.knownChief(I)==false and e('')or e('KViM')),G.bribe)f=f+70
for a,g in pairs(w.turf)do if f<650 then b.text(16,f,F.title(F.Cities()[a])..': '..g..e('  100 ¬∑  ')..b.dollars(G.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(e('–¢AeBKPjFAdRV”›e¡ﬂŸ˘.'),f+4,444,22)end
end
b.bottom(b.back)end
end,
[4]=function(e,dx,S,D,b,K,eH,O,dP,H,A)
return function(a,f)local bS=a.p[a.i]b.card(8,f,180,196);b.Face.who(16,f+10,1.55,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local ae,aW,aw=250,f+92,A(54*a.got/a.need)for d=0,2 do b.box(ae+40+d,aW-aw-16+d,100-d*2,80-d*2)end
b.ink(ae+82,aW-aw-4,16,10);b.cut(ae+86,aW-aw-1,8,4)b.cut(ae,aW,190,100);for d=0,1 do b.box(ae+d,aW+d,188-d*2,100-d*2)end
for d=0,15 do b.ink(ae+8+d*11,aW+8,6,2)end;for d=0,7 do b.ink(ae+8,aW+14+d*11,2,6);b.ink(ae+178,aW+14+d*11,2,6)end
for d=0,8 do b.line(ae+24+d*16,aW+92,ae+34+d*16,aW+78)end
f=f+208
b.bold(16,f,e('˜ ')..D(dx[bS]),448,23)local v={};for d=1,#a.h do v[d]=D(({{''},{''},{''},{'ı–´'}})[a.h[d]])end
b.wrap(e('–ë: ')..table.concat(v,', ')..'.',f+32,444,22,2)
if eH(7)then b.text(16,f+80,e('–ì‡rÓ N:@JC')..D(dx[a.p[a.i%#a.p+1]])..'.',448,17)end
b.bar(f+106,e('¿'),a.al,100)b.text(16,f+134,e('˝EO  ~Vf')..a.left..e('„PÔw')..a.got..'/'..a.need,448,18)
f=f+168
b.btn(8,f,228,70,e('–¢'),K(function()if bS==4 then a.al=a.al+H(18,62-S.s(3)*4-(S.has('soft')and 10 or 0))else a.al=a.al+3 end
a.got=a.got+1
if a.al>=100 then O(0,e('–ïE≈Ì[ÂB G˚ıjr?¸ ıÈ≈ DJEUI.'));return end
if a.got>=a.need then O(a.al<15 and 3 or a.al<55 and 2 or 1,e('˛S¡WUZ [G¿HÊhK‡~ZPd BFwƒrop.'));return end
dP(a)end))b.btn(244,f,228,70,e('¯ˆ'),K(function()a.al=H(0,a.al-8);dP(a)end))
b.btn(8,f+76,464,56,e('˙A*DA≈T'),K(function()a.quit=1;O(0,e('€*L+JG–≠wÊCtÃ.'))end))end
end,
[5]=function(cO,b,ab,cz)
return function(I)local aC,ax,cq={},{},b.current()for d=1,24 do
local x=cz(I*37+d,981+ab(),#cO);local L=cO[x];local C=L[9]local cZ=#aC==3
if not ax[x]and b.year>=(L[12]or 0)and(not C or C[1]<=C[2]and cq>=C[1]and cq<=C[2]or C[1]>C[2]and(cq>=C[1]or cq<=C[2]))and(L[10]~=nil)==cZ then ax[x]=true;aC[#aC+1]=L;if#aC==4 then break end end
end
if#aC<4 then for T,L in ipairs(cO)do if L[10]and cz(I+ab(),985,4)==1 then aC[#aC+1]=L;break end end end
return aC
end
end,
[6]=function(P,at,aF,e,w,b,F,bg,cV,H,ab)
return function(bU)local k,I,L=b.person,F.S(b.hero),cV(bU)if not I or not L then return false end
if w.day==ab()then b.err=e('˙∆KOXÌ@UGÏB‘ÌNRV.');return false end
if k.energy<L[6]+6 then b.err=e('¯CQNÕ~HDG€MÃ.');return false end
if at.cur and not at.cur.stars then b.screen='hands';return false end
if not bg.spend(L[5])then return false end
return P.tx(function()w.day=ab();k.energy=k.energy-L[6];k.satiety=H(0,k.satiety-5)
local bb=aF.craftLevel(k,L[8])>=45 and 3 or aF.craftLevel(k,L[8])>=15 and 2 or 1
return at.gig(L[4],{id=bU,c=I,lv=bb,dark=L[10]and 1 or nil,back='gigs'})end)end
end,
[7]=function(aF,e,G,S,w,D,b,cV,U,A)
return function(a,a3)local p,k=a.gig,b.person
if G.ENDS[p.id]then return G.ENDS[p.id](a,a3,p)or''end
local L=cV(p.id);if not L then return''end
w.n=w.n+1
local t=A(G.pay(p.c,L)*({0.25,0.75,1,1.35})[a3+1]*(S.has('deft')and 1.25 or 1))if a.quit then t=0 end
k.cash=k.cash+t
local i=t>0 and e('ÏQZA')..b.dollars(t)..'. 'or e('¯CsQZG')local aw=({0,1,2,3})[a3+1];if aw>0 then aF.gainCraft(k,L[8],aw);i=i..aF.craftName(L[8])..' +'..aw..'. 'end
if a3==3 then k.mood=U(100,(k.mood or 60)+6);if not L[10]then b.Politics.addFame(p.c,2);i=i..e('˙Pd‹Vi«G')end end
if L[10]then
local y=L[10];b.Street.name(1)local cs=S.caught(p.c,y[2]+(a3==0 and 14 or a3==3 and-8 or 0))if S.hit(cs)then b.EduLaw.openCase(p.c,D(y[1]),y[3],y[4],4);b.Politics.addFame(p.c,-6);i=i..e('ıH*z¡ﬂDVG–ëNW.')else i=i..e('¯w&œE…S.')end
end
b.log(e('¿~OXT'),D(L[2])..(t>0 and': '..b.dollars(t)or'')..'.')return i
end
end,
[8]=function(eg,e,G,S,w,D,b,F,z,ab,A)
return function()local I=F.S(b.hero);local v=I and F.Cities()[I]if not v or v.ghost then b.screen='map';return end
b.header(e('¿~OX'),F.title(v)..e('„@‘ÌUN= T@U'))local f=b.wrap(w.day==ab()and e('¯Bœ~P XOXJGÏBK=RVC.')or e('–ßt CONFtÕÁCsQ«G˙∆OXB@U.'),72,444,22,2)+8
for T,L in ipairs(G.offers(I))do
b.card(8,f,464,114,function()G.take(L[1])end)b.bold(20,f+8,D(L[2]),330,20);b.bold(352,f+8,e(' ')..b.dollars(A(G.pay(I,L)*1.35)),112,19)b.wrapAt(D(L[3]),20,f+36,436,21,2)local l=L[5]/60;b.text(20,f+88,(l%1==0 and z(l)or z(l)..(b.ru and',5'or'.5'))..e('Ù„Õ~HDI-')..L[6]..' ¬∑ '..D(eg[L[4]])..(L[10]and e('„rˆf')..S.caught(I,L[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,e('˜’u[ OX'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[9]=function(aZ,e,w,b,F,ab)
return function(au)local k,I=b.person,F.S(b.hero);local v=I and F.Cities()[I]if not v or v.ghost then return false,e('˝O= ÃI…›t.')end
if v.class<aZ[au][4]then return false,e('–†oB —ç^‹eCN.')end
if ab()-w.last<5 then return false,e('˜oAˇ¡RCŸG˝@Ef').. 5-(ab()-w.last)..'.'end
if b.Maim and b.Maim.any(k)then return false,e('ıOﬂ@ÒAKJPj*:ÎoRS.')end
if k.inj then return false,e('˜“ORCƒD«.')end
if k.health<45 then return false,e('ıOﬂ@ÒATN‹YVfeËUC45.')end
if k.energy<35 then return false,e('¯ﬁXÕ 35Õ~HD.')end
return true
end
end,
[10]=function(P,aF,e,G,S,w,D,b,F,bg,ab,A)
return function(au,b5)local aq,C=G.can(au);local k,I=b.person,F.S(b.hero)if not aq then b.err=C;return false end
b5=b5 or 0
if k.cash<b5 then b.err=e('¯CQNÎDÀ.');return false end
if not bg.spend(120)then return false end
return P.tx(function()local t,bB,db=G.foe(au)local eB=aF.craftLevel(k,24)k.cash=k.cash-b5;k.energy=k.energy-22;w.last=ab()w.f={k=au,c=I,n=t,lv=db,st=b5,pay=G.prize(I,au),rd=1,ex=1,hp=60+S.s(2)*5+S.s(1)*2,br=50+S.s(2)*6,ehp=A(60+db*7),ebr=A(50+db*6),pt=0,ept=0,cr=eB,
say=D(bB[1])..e(': ')..D(bB[2])..'.'}w.f.mh,w.f.mb,w.f.meh,w.f.meb=w.f.hp,w.f.br,w.f.ehp,w.f.ebr
G.think();b.screen='fight';return true
end)end
end,
[11]=function(P,du,aZ,e,G,ej,S,w,D,b,af,E,H,U,ct,A)
return function(C)local o,k=w.f,b.person
if not o or o.over then return false end
return P.tx(function()local u=aZ[o.k][3]local d=ej[C][o.m]local m,n=d[1],d[2]if C==4 and S.has('duck')and o.m~=4 then n=n*0.4;m=m+0.15 end
local aI=(S.s(1)*u[1]+S.s(3)*u[3]+S.s(2)*0.3*u[2])*0.95+o.cr/14+3
local c6=o.lv*2.15+4
if o.br<15 then aI=aI*0.6 end;if o.ebr<15 then c6=c6*0.6 end
if S.has('fist')then aI=aI*1.25 end
m,n=A(m*aI*(80+E(40))/100),A(n*c6*(80+E(40))/100*(1-(S.s(3)-5)*0.03))o.ehp,o.hp=H(0,o.ehp-m),H(0,o.hp-n);o.pt,o.ept=o.pt+m,o.ept+n
o.br=af(o.br-du[C],0,o.mb);o.ebr=af(o.ebr-du[o.m],0,o.meb)local eQ=b.lower(D(ct(o)[o.m]))o.say=e('ı: ')..b.lower(D(ct(o)[C]))..e('. ˙: ')..eQ..'. '..(m>0 and n>0 and e('˝·J‘Iyft ')..m..e(',  ')..n..'.'or m>0 and e('¿! –ï -')..m..'.'or n>0 and e('¿HDZf-')..n..'.'or e('¿ŸÌNPL”IU.'))
if o.ehp<=0 then return G.over(true,true)elseif o.hp<=0 then return G.over(false,true)end
o.ex=o.ex+1
if o.ex>5 then o.ex=1;o.rd=o.rd+1;o.br=U(o.mb,o.br+18+S.s(2)*2);o.ebr=U(o.meb,o.ebr+24);o.hp=U(o.mh,o.hp+S.s(2))if o.rd>3 then return G.over(o.pt>o.ept,false)end
o.say=o.say..e(' –ì. –† ')..o.rd..'.'end
G.think();return true
end)end
end,
[12]=function(cM,aF,aZ,e,S,w,D,b,E,z,H,U,A)
return function(bp,c8)local o,k=w.f,b.person
local i
o.over,o.win=true,bp
b.Politics.addFame(o.c,o.k<3 and(bp and 3 or 1)or 0)aF.gainCraft(k,24,bp and 3 or 1);S.grow(o.k==2 and 1 or 3,8);S.grow(2,6);S.xp(bp and 8+o.n*4 or 5)local c7=A((1-o.hp/o.mh)*26*aZ[o.k][5]*(S.has('nine')and 0.7 or 1))k.health=H(6,k.health-c7)
if bp then
w.w=w.w+1;w.r[o.k]=U(9,w.r[o.k]+1);local t=o.pay+o.st*2;k.cash=k.cash+t;w.won=w.won+t
k.mood=U(100,(k.mood or 60)+12)i=(c8 and e('˙ MqMN jG')or e('˜rP ≈ÀG'))..e('ı ')..b.dollars(t)..'.'
if o.n==9 and not w.ch[o.k]then w.ch[o.k]=true;if b.Past then b.Past.add((o.k==3 and e('¿LƒPrJ DOŒf')or e('–ßtu DOŒf'))..b.lower(D(aZ[o.k][1]))..'.',true)end;i=i..e(' €Ùtu!')end
else
w.l=w.l+1;if w.r[o.k]>0 and E(2)==1 then w.r[o.k]=w.r[o.k]-1 end
local t=o.k<3 and A(o.pay*0.3)or 0;k.cash=k.cash+t
i=(c8 and e('¿XYÈ ÓJ=ÕŸFtP@JG')or e('˜rÙˆ ≈ÀG'))..(t>0 and e('–óBS·I')..b.dollars(t)..'.'or'')
if c8 and E(100)<=20+o.n*3+(o.k==3 and 20 or 0)-(S.has('nine')and 15 or 0)and b.Body then local C=b.Body.hurt(k,({'ribs','head','arm'})[E(3)],e('–ëhsuZ= OFtﬂÍ.'));if C then i=i..' '..C end end
end
if c7>0 then i=i..e(' –ó -')..c7..'.'end
if o.k==3 then
if b.Street then b.Street.name(bp and 2 or 1)end
if S.hit(z(S.caught(o.c,8)/2))then b.EduLaw.openCase(o.c,e('¯suŒC'),A(20+o.pay),8,5);i=i..e(' ˙‡ ! ı*LpJFNW.')end
end
b.log(D(aZ[o.k][1]),D(cM[o.n][1])..': '..(bp and e('')or e(''))..'.')o.say=i
return true
end
end,
[13]=function(ed,P,b,z,H,U,A)
return function(c,f,y,cx,et,d1)local b={ink=function(m,n,u,l)d1(m,n,u,l,1)end,cut=function(m,n,u,l)d1(m,n,u,l,0)end}local j=cx==4 and-16 or cx==2 and 10 or cx==3 and-4 or 0
local ai=ed[cx]local function ay(aH,Y,dJ,eV,dR)
local dk={}local function dO(g)if dR==1 then b.ink(g[1],f+g[3],g[2],g[4])else b.cut(g[1],f+g[3],g[2],g[4])end end
local an,cy={},{}for d=1,#aH do
local g=aH[d];local m,n={},{};an[d],cy[d]=m,n
for t=0,8 do
local v=t/8;local cY=g[2]+(g[5]-g[2])*v;local b2=g[3]+(g[6]-g[3])*v+eV;local W=g[1]+(g[4]-g[1])*v
if b2>0 then
for r=H(Y,Y+2*z((cY-b2-Y)/2)),U(dJ,z(cY+b2)),2 do
local l=r-cY;local u=b2*b2-l*l
if u>0 then u=u^0.5;if not m[r]or W-u<m[r]then m[r]=W-u end;if not n[r]or W+u>n[r]then n[r]=W+u end end
end
end
end
end
P.V.pause(12)for r=Y,dJ,2 do
local i={}
for d=1,#aH do local m=an[d][r];if m then
local t=#i+1;while t>1 and i[t-1][1]>m do i[t]=i[t-1];t=t-1 end
i[t]={m,cy[d][r]}end end
local t,x=1,0
while t<=#i do
local m,n=i[t][1],i[t][2]while i[t+1]and i[t+1][1]<=n do t=t+1;n=H(n,i[t][2])end
t=t+1
local ae,u=A(y>0 and c+m or c-n),H(1,A(n-m))
x=x+1
if dR<3 then
local g=dk[x]if g and g[3]+g[4]==r and math.abs(g[1]-ae)<=1 and math.abs(g[2]-u)<=2 and g[4]<8 then g[4]=g[4]+2
else if g then dO(g)end;dk[x]={ae,u,r,2}end
elseif r%6==0 then local s=H(2,A(u*0.42));b.ink(y>0 and ae or ae+u-s,f+r,s,1)end
end
end
for T,g in pairs(dk)do dO(g)end
end
local bX={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,j*0.5,30,15},{j*0.5,30,15,j,6,18},{j-8,2,9,j+12,2,9},{j+2,-6,8,j*1.2+6,-20,7},{j*1.3+7,-32,15,j*1.3+11,-22,10},{j*1.3+21,-27,3,j*1.3+24,-24,3}}
local ci={{ai[7]+j,ai[8],9,ai[9]+j-4,ai[10],7},{ai[9]+j,ai[10],11,ai[9]+j+4,ai[10],11}}local bJ={{ai[1]+j,ai[2],10,ai[3]+j,ai[4],7},{ai[3]+j,ai[4],7,ai[5],ai[6],6},{ai[5],ai[6],12,ai[5]+5,ai[6],11}}if et then
ay(ci,-20,30,2,2);ay(ci,-20,30,0,1)ay(bX,-50,144,2,2);ay(bX,-50,144,0,1)
ay(bJ,-36,32,3,2);ay(bJ,-36,32,0,1)for d=0,5 do b.cut(c+(j*0.6-14+d)*y-(y<0 and 10 or 0),f+12+d*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*y-1,f+54,3,18);for d=0,3 do b.cut(c+17*y-(y<0 and 6 or 0),f+74+d*5,6,1)end
b.cut(c+A(j*1.3+15)*y-2,f-32,4,2)
for d=0,3 do b.cut(A(c+(ai[5]+2)*y)-4,A(f+ai[6]-7+d*2),7-d,1)end
else
ay(ci,-20,30,2,1);ay(ci,-20,30,0,2)ay(bX,-50,144,2,1);ay(bX,-50,144,0,2);ay(bX,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+A(j*1.3+15)*y-2,f-33,4,3)
local aM=c+A(j*1.3+4)*y;for d=0,11 do local u=z((225-(14-d*2)^2)^0.5);local s=d<4 and u*2-d*2 or 12-d;b.ink(y>0 and aM+2-u or aM-2+u-s,f-46+d*2,s,2)end
ay(bJ,-36,32,2,1);ay(bJ,-36,32,0,2);ay(bJ,-36,32,-1,3)end
end
end,
[14]=function(P,cM,aZ,e,G,w,D,ep,b,dI,z,H,ct,A)
return function()local o=w.f
if not o then b.screen='ring';return end
if not o.over and b.Rules.gate('fight')then return end
local bB=cM[o.n]b.header(D(aZ[o.k][1]),o.over and(o.win and e('')or e(''))or e(' ')..o.rd..e('  3„WQÌ')..o.ex..e('  5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,D(bB[1]),224,18)local function cj(c,f,q,C,cZ)b.box(c,f,220,14);local t=A(216*q/H(1,C));if cZ then b.ink(c+2,f+2,t,10)else for g=0,t-2,4 do b.ink(c+2+g,f+2,2,10)end end end
cj(16,90,o.hp,o.mh,true);cj(244,90,o.ehp,o.meh,true);cj(16,108,o.br,o.mb);cj(244,108,o.ebr,o.meb)
b.text(16,124,e(' ')..o.hp..e('„@&C')..o.br,220,15);b.text(244,124,e(' ')..o.ehp..e('„@&C')..o.ebr,224,15)b.Pen.hall(o.k)dI(162,248,1,o.pose or 3,true);dI(318,248,-1,o.over and 3 or o.tl,false)
if b.dry then return end
if o.over then
b.wrap(o.say,424,444,27,6)b.btn(8,610,464,70,e('–£  '),function()P.tx(function()w.f=nil end);b.screen='ring'end);b.backFn=function()P.tx(function()w.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(o.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,e('˜ ')..D(ep[o.tl])..'.',448,18)for d,t in ipairs(ct(o))do b.btn(8+(d-1)%2*236,514+z((d-1)/2)*60,228,54,D(t),function()o.pose=d;G.act(d)end)end
b.btn(8,638,464,48,e('˜'),G.yield)
b.bottom(function()b.err=e('–ò oBƒ~«rCu.')end)end
end,
[15]=function(e,cf,b,E,O,cr)
return function(a)if a.st>=3 then for d=1,#cf do if a.v[d]==1 or a.v[d]==2 then b.err=e('¯S sQ:W[JBLMCC‘.');return end end end
a.st=a.st+1
if a.st==5 then O(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,e('¿‘+&hDÈG–ëÁ]*HÔ=qK‰Z ˇG–©AKÌS.'));return end
a.msg=nil
local t=({1,2,1,0})[a.st]+(a.st<4 and E(4)<a.lv and 1 or 0)
for T=1,t do local bR={};for d=1,#cf do if a.v[d]==0 then bR[#bR+1]=d end end
if#bR>0 then local d=bR[E(#bR)];a.v[d]=1;a.s[d]=E(3)end end
cr(a)end
end,
[16]=function(M,h,V,Z,ad,X)
return function(a)local c,f=240,284;local i=a.st
local m,n=({[0]=0,122,140,140,122})[i],({[0]=0,26,62,62,24})[i]local function da(k,g)local v={};for d=0,11 do local j=d/12*2*ad;v[#v+1]=c+k*Z(j);v[#v+1]=f+g*X(j)*(V(Z(j))>0.8 and 0.7 or 1)end;return h.soft(v,1)end
if i==2 or i==3 then
for j=-1,1,2 do for g=-1,1,2 do local aM=c+g*62
h.shape({aM-5,f+j*44,aM+5,f+j*44,aM+5,f+j*112,aM-5,f+j*112},2);h.shape({aM-15,f+j*112,aM+15,f+j*112,aM+15,f+j*119,aM-15,f+j*119},1)end end
if i==2 then
local d=a.case
if d==1 then h.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif d==2 then h.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif d==3 then for g=0,4 do h.ball(c+Z(g*1.26)*13,f+X(g*1.26)*9,2)end;h.ball(c,f,24,2,17)elseif d==4 then h.ball(c+4,f+2,17,3);else h.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for g=-2,2 do local W=c+g*44;h.shape({W-30,f+26,W-26,f+2,W,f-10+g%2*8,W+26,f+4,W+30,f+28,W,f+38},3,2)end
for g=-1,1 do local W=c+g*50;h.shape({W-32,f-8,W-24,f-34,W+4,f-42,W+30,f-30,W+32,f-6,W,f+2},3,2)end
end
if i>0 then
if i==4 then for d=-4,4 do local W=c+d*24;h.path({W-5,f-13,W+5,f+13});h.path({W+5,f-13,W-5,f+13})end;h.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
h.shape(da(m,n),i==1 and 4 or i==4 and 2 or 1)h.shape(da(m+7,n+7),2);h.shape(da(m+16,n+15),4)else for d=0,11 do local B=c-118+d*21;h.path({B,f+X(d*0.6)*2,B+11,f+X(d*0.6+0.3)*2})end end
for j=-1,1,2 do h.path({c+j*30,f-104,c+j*80,f-98,c+j*128,f-80,c+j*164,f-50});h.path({c+j*150,f+70,c+j*176,f+40,c+j*186,f+8})end
h.shape(h.oval(c,f,208,122,26),2)for d=0,43 do local j=d/44*2*ad;local r=1.06+d%3*0.07;h.path({c+Z(j)*212,f+X(j)*126,c+Z(j+0.04)*212*r,f+X(j+0.04)*126*(r+0.03)})end
h.mark(h.oval(c,f,216,129,26))M.hatch(8,152,472,152,472,418,8,418,12);h.box(8,152,463,266)
end
end,
[17]=function(ee,ac,e,h,cf,cR,D,b,K,ey,Z,z,eS,U,cr,eW,ad,A,X)
return function(a,f)b.bar(f-4,e('˜ZÕÁ]'),a.blood,100);b.bar(f+26,e('˜ '),a.sleep,20)local J=b.oy
h.show('cut'..a.st..a.case,8,152,471,418,function()eW(a)end)b.oy=0
for d,i in ipairs(cf)do if a.v[d]>0 then
local c,s=240+i[1],284+i[2]for g=-20,20,2 do local u=A((1-(g/22)^2)^0.5*27);b.cut(c-u,s+g,u*2,2)end
for g=0,4 do b.g:polyline({c-25,s-7+g,c-8,s-3+g,c+6,s-1+g,c+25,s+5+g})end
for g=0,2 do b.g:polyline({c-4,s-2+g,c+4,s-11+g,c+12,s-15+g});b.g:polyline({c+4,s+2+g,c-3,s+10+g,c-10,s+13+g})end
if a.v[d]==1 then
for g=0,1 do local k={};for j=0,24 do k[#k+1]=A(c+Z(j*ad/12)*(29+g));k[#k+1]=A(s+X(j*ad/12)*(22+g))end;b.g:polyline(k)end
for g=1,a.s[d]do local m=c+(g-(a.s[d]+1)/2)*15;b.cut(m-7,s+23,14,20);for r=0,7 do local u=r<5 and 2+r*2 or 14-r;b.ink(m-z(u/2),s+25+r*2,u,2)end end
elseif a.v[d]==2 then
for g=0,2 do b.line(c-12+g,s-26,c+5+g,s+10);b.line(c+12+g,s-26,c-5+g,s+10)end
for j=-1,1,2 do local k={};for r=0,8 do k[#k+1]=A(c+j*15+Z(r*0.7854)*7);k[#k+1]=A(s-32+X(r*0.7854)*7)end;b.g:polyline(k)end
else for g=-2,2 do b.line(c+g*2-2,s-9,c+g*2+2,s+9)end end
if a.v[d]<3 then b.hit(c-34,s-30,68,62,K(function()ac.cut.tap(a,d)end),'vessel '..d)end
end end
b.oy=J
f=408
local t=eS(a)b.wrap((a.msg and a.msg..' 'or'')..(t>0 and e('–óB~ﬂ~MWZf')..t..'. 'or'')..e('˜y~Œ sVf')..ey(a)..'.',f,412,22,2)
local i=cR[a.st+1]b.btn(8,462,464,66,a.st+1 ..e('  5. ')..D(i)..(a.st==2 and D(ee[a.case])or''),K(function()ac.cut.step(a)end))b.btn(8,536,228,60,e('˛˘ ¬∑ ')..a.drip,K(function()if a.drip>0 then a.drip=a.drip-1;a.blood=U(100,a.blood+20);a.msg=e('–©¡AKHVS.');cr(a)else b.err=e('˛S&˘ÕÁCN.')end end))
b.btn(244,536,228,60,e('–≠—Ñ ¬∑ ')..a.ether,K(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=U(20,a.sleep+5);a.blood=a.blood-4;a.msg=e('˝&CH]F“Û');cr(a)else b.err=e('–≠—Ñ›uZ=.')end end))
b.text(16,604,e('˛˘:  +20. –≠—Ñ:  +5 ,  -4.'),448,17)end
end,
[18]=function(e,ce,h,D,b,K,O,z,H,eX,A)
return function(a,f)b.text(16,f-4,e('¯: ')..a.n..e('  ')..a.last..e(' ¬∑  ')..a.bad..e('  3'),400,19)
h.show('piano',8,114,471,380,eX)local J=b.oy;b.oy=0
local _=a.look and a.q or a.put;local t=a.look and a.n or#a.put
local ae,b_
for d=1,t do
local c,s=54+(_[d]-1)*93,152+z((d-1)*190/H(1,a.n-1))if ae then local y=H(1,((c-ae)^2+(s-b_)^2)^0.5);local m,n=(c-ae)/y,(s-b_)/y;for g=18,y-22,9 do b.line(ae+m*g,b_+n*g,ae+m*(g+4),b_+n*(g+4))end end
for g=-15,15 do local u=A((1-(g/16)^2)^0.5*16);b.ink(c-u,s+g,u*2,1)end
for g=-11,11 do local u=A((1-(g/12)^2)^0.5*12);b.cut(c-u,s+g,u*2,1)end
b.bold(c-15,s-12,tostring(d),30,20,true)ae,b_=c,s
end
b.oy=J
f=362
for d=1,5 do local c=8+(d-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if d>1 and d~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,D(ce[d]),92,21,true)if not a.look then b.hit(c,f,92,178,K(function()local x=#a.put+1
if a.q[x]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=e('¯CfKC^LB')..x-1 ..e(' ¡ ')..D(ce[a.q[x]])..'.'
if a.bad>3 then O(0,e('¿ŸÌsJBOFtP suZG–òPŸÿD.'))end
return
end
a.put[x]=d;a.note=nil
if x==a.n then
if a.n==a.last then local j=a.bad+a.peek;O(j==0 and 3 or j<=2 and 2 or 1,j<=2 and e('¿‘+RXBˇ¡PpMrrY^FB@ÒﬂCD«WQS.')or e('–úS~ﬂJBRCOG¯EJ.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,e('ıL]! –¢LI∆X@oÛ')end
end
end),e(' ')..d)end
end
b.text(16,546,a.note or a.look and e('ÏKMCKÈ*E^Lj.')or e('˜OﬁXf')..#a.put..e('  ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,e('ÏKZFOˆ'),K(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,e('¿~XNIˇ¡ O'),K(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[19]=function(cX,c0,E,cp)
return function(a,bb)
local cy,_=c0(),{}local bB=c0()for d=1,bb+3 do local k=bB[d]for T=1,30 do
local v=E(6);if v>2 and E(2)==1 then v=E(2)end
local u={k,v,v<=2 and(k+E(5)-1)%6+1 or nil}local d7;for T,g in ipairs(_)do if g[2]<=2 and g[3]==k and g[1]==u[3]then d7=true end end
if not d7 and cp(cy,u)then _[#_+1]=u;break end
end
end
a.w,a.n,a.seed=_,0,E(900)for T=1,60 do a.at=c0();if cX(a.at,_)<=#_-3 then break end end
end
end,
[20]=function(ac,cN,e,D,b,K,cX,O,z,cp,H)
return function(a,f)b.text(16,f-4,e('˙'),90,18);b.text(110,f-4,e('¿LÃÈf')..a.n..e('  14'),220,18,true);b.text(340,f-4,e('˝'),88,18,true)f=f+28
for d=1,6 do
b.pause(3)local k=a.at[d];local c,s=8+(d-1)%3*156,f+z((d-1)/3)*162
local cH,aq=false,true
for T,u in ipairs(a.w)do if u[1]==k then cH=true;if not cp(a.at,u)then aq=false end end end
b.card(c,s,152,156);if a.pick==d then for g=2,5 do b.box(c+g,s+g,152-g*2,156-g*2)end end
b.Face.coarse=true;b.Face.who(c+30,s+12,0.951,{name='guest '..a.seed..' '..k,fem=k%2==0,age=20+(a.seed+k*37)%50,craftId=11},cH and(aq and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,s+124,140,26);b.bold(c+6,s+125,D(cN[k]),140,19,true)b.hit(c,s,152,156,K(function()ac.quiz.swap(a,d)end),'seat '..d)end
f=f+332
local er={{': '},{'…^f'},{'  '},{'  '},{' '},{' '}}
for d,u in ipairs(a.w)do
local s=f+(d-1)*27;b.box(18,s+3,16,16);if cp(a.at,u)then b.ink(20,s+5,12,12)end
b.text(44,s,D(cN[u[1]])..': '..D(er[u[2]])..(u[3]and D(cN[u[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,H(f,600),464,54,e('¿DI«“'),K(function()local an=#a.w-cX(a.at,a.w);O(an==1 and 1 or 0,an==1 and e('˙o‹·IÃILPJG˙DJŒCAVÁŒ.')or e('–ßL’rdBCLÃSAjFH.'))end))
end
end,
[21]=function(e,b,O)
return function(a,t)local d=a.on
if a.s[d]==a.a[d]then b.err=e('–≠X —ÑﬂC∆√G€LMC≈.');return end
a.s[d]=a.s[d]+t;a.left=a.left-1
local aL=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=e('˜Ÿ^WZ]f—ÑﬂJFA—çwE].')elseif a.s[d]==a.a[d]then a.msg=e('–©¡! –®—ÑÎ√Û')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aL=false end end
if aL then O(a.left>=3 and 3 or a.left>=1 and 2 or 1,e('–©SÈFhAŸƒG˙Â.'));return end
if a.left<=0 then O(0,e('–óBÒˆ sANG˙Ì·JdI jFƒP*LÛ'));return end
if a.s[d]==a.a[d]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
end,
[22]=function(ac,e,S,h,D,b,K,eu,O,z,H,A)
return function(a,f)local t=#a.a;local u=z(400/t)b.text(16,f-4,e('–•~V ·J‘f')..a.left,400,20)h.show('lock'..t,8,114,471,404,function()eu(t)end)
local J=b.oy;b.oy=0
for d=1,t do
local c=40+z((d-0.5)*u);local aq=a.s[d]==a.a[d]local eT=346-z(a.s[d]*110/(aq and a.a[d]or H(a.a[d]+1,10)))local Y=eT-46
local k,c3={},false
for g=0,7 do local s=142+(Y-144)*g/7;k[#k+1]=c+(c3 and 13 or-13);k[#k+1]=A(s);c3=not c3 end;b.g:polyline(k)
if aq then b.ink(c-15,Y,30,360-Y);b.cut(c-15,234,30,2)else b.cut(c-15,Y,30,360-Y);for g=0,1 do b.box(c-15+g,Y+g,30-g*2,360-Y-g*2)end;for g=Y+8,352,8 do b.line(c+2,g,c+12,g)end end
if a.on==d and not aq then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,K(function()a.on=d end),'pin '..d)end
for g=0,1 do for c=24,452,12 do b.line(c,234+g,c+7,234+g)end end
b.oy=J
for d=1,t do local c=40+z((d-0.5)*u);if a.on==d then b.box(c-40,394,80,30)end;b.bold(c-42,398,ac.lock.word(a,d),84,18,true)end
b.wrap(a.msg or(S.has('eye')or S.s(6)>=7)and a.a[a.on]>a.s[a.on]and e('¿J˘rÓ ˆf·J‘I')..(a.a[a.on]-a.s[a.on])..'.'or e('–ßLB∆p:WˆB[EK«I—Ñ.'),434,444,22,2)
for d,v in ipairs({{'–ß ¬∑ 1'},{'–† ¬∑ 2'},{'˜ ¬∑ 3'}})do b.btn(8+(d-1)*156,486,152,76,D(v),K(function()ac.lock.push(a,d)end))end
b.btn(8,572,464,56,e('–ë'),K(function()a.quit=1;O(0,e('–ójÈ ·J=*Aÿ¡ËU.'))end))
end
end,
[23]=function(e,a5,es,E,O,H)
return function(a,d)if a.t[d]then return end
local y=es(d,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and e('–©¡! ˝pr¡P@≈ˆ DeÔG–òˇMC+ˆˇCp.')
if a.i>3 then a.open=1;a.left=H(1,a.left);a.msg=e('˝ÒIXÂdG–£ FKÌDe@J.')else a.a=(a.a+2+E(a5-5))%a5+1 end
return
end
a.t[d]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({e('–ìFJVQ.'),e('˙¡ŸÿG–ì-wŸ.'),e('–óUM! ˜Vt ^.'),e('–¢.')})[a.t[d]]
if a.left<=0 then a.msg=nil;O(0,e('˜ePS*HÒMFw“LSE≈M@p.'))end
end
end,
[24]=function(h,a5,Z,z,ad,X)
return function(df)local c,f=240,294
if df then
for d=6-df,5 do local m,n=176+d%3*62,372-z(d/3)*66;h.path({m-8,n-14,m+8,n-14});h.shape({m-22,n+20,m-26,n,m-14,n-20,m-8,n-28,m+8,n-28,m+14,n-20,m+26,n,m+22,n+20},d%2==0 and 3 or 2,1)end
h.lines(128,396,220,24,3);h.box(124,150,228,272)
h.ball(420,284,10,1,26);h.shape({360,128,452,150,452,424,360,444},4);h.box(112,138,252,296)else
h.ball(c,f,12,1);for d=0,3 do local m=d*ad/2+0.4;h.limb(c,f,5,c+Z(m)*46,f+X(m)*46,4,2);end
h.ball(c,f,56,3);h.ball(c,f,62,2)for d=1,a5 do local m=(d-1)/a5*2*ad-ad/2;h.path({c+Z(m)*64,f+X(m)*64,c+Z(m)*76,f+X(m)*76})end
h.ball(c,f,80,2);h.ball(c,f,148,2)for d=0,3 do h.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not df then h.slope(36,124,408,340,9)end
h.box(36,124,408,340);h.box(28,116,424,354)end
end,
[25]=function(dt,ac,e,h,a5,b,K,Z,O,ad,A,X,d8)
return function(a,f)local J=b.oy
if a.open then
b.bold(16,f-4,e('€ÃAVf')..a.bags..e('  ')..dt,400,20)
h.show('vault'..a.bags,8,114,471,472,function()d8(dt-a.bags)end)b.wrap(a.msg or e('˝Ey~BDeB~Vf')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,e('ı«IÈ„ ~V ·J‘I')..a.left,K(ac.safe.take))
b.btn(8,594,464,60,e('–•QMF~'),K(function()O(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and e('˝ÒIsÂAByG–£H T@YEpJFw….')or e('˙ÂŸFKXSAAsÂŸG–≠À.'))end))
return
end
b.text(16,f-4,e('–ß ')..a.i..e('  3„rÈ ')..a.left,400,20)h.show('safe',8,114,471,472,function()d8()end)b.oy=0
for d=1,a5 do
local m=(d-1)/a5*2*ad-ad/2;local c,s=A(240+Z(m)*114),A(294+X(m)*114)
local v=a.t[d]if v then
b.cut(c-17,s-15,34,30)if v==4 then b.ink(c-3,s-3,6,6)else for g=1,v do for j=0,1 do local k={};for r=-3,3 do k[#k+1]=A(c-12+Z(r*0.3)*(g*8+j));k[#k+1]=A(s+X(r*0.3)*(g*8+j))end;b.g:polyline(k)end end;b.ink(c-14,s-2,4,4)end
else b.text(c-18,s-10,tostring(d*5),36,18,true)end
b.hit(c-21,s-21,42,42,K(function()ac.safe.listen(a,d)end),'mark '..d)end
b.oy=J
b.wrap(a.msg or e('¿ZÊMCEA≈M:RMC∆ˆCSUÛ'),462,444,24,2)b.btn(8,594,464,60,e('–£FKÌ'),K(function()a.quit=1;O(0,e('˜—Ñ ·J=*AU.'))end))
end
end,
[26]=function(e,D,dD,b,V,O,dl,dm,dn,cG)
return function(a,m,n)if V(m-a.x)+V(n-a.y)~=1 or cG(a,m,n)then return end
local T,by,aP=dl(a)if by==m and aP==n then b.err=e('–¢j DM oG–õC…YQ=.');return end
a.x,a.y,a.n=m,n,a.n+1
local ag=m*10+n;local d=a.g[ag]if d then a.g[ag]=nil;a.bag=a.bag+1;a.sum=a.sum+dD[d][2];b.err=e('ı T…Lf')..D(dD[d][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;O(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,e('˛YÈÁÎÒAÔFƒ*zLÚÒIjG€Ÿ.'));return end
dn(a);dm(a)
end
end,
[27]=function(M,h)
return function(d,B,q)local c,f=M.P(B,q,13)if d==1 then h.ball(c-2,f-4,1.4);h.ball(c+5,f-3,1.2);h.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif d==2 then h.lines(c-6,f-11,12,5,2);h.box(c-7,f-16,14,16);h.solid(c-8,f-18,16,2)elseif d==3 then h.path({c,f-11,c,f-16,c,f-11,c+4,f-10});h.ball(c,f-11,7,2);h.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)
else h.ball(c,f-6,2);h.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);h.box(c-12,f-9,24,9)end
M.flat(B-0.27,q-0.27,B+0.27,q+0.27,13,0);M.walls(B-0.27,q-0.27,B+0.27,q+0.27,0,13,{dark=3})end
end,
[28]=function(ac,M,e,dz,h,b,V,K,O,z,dl,e3,dm,dn,fb,cG)
return function(a,f)local e2,by,aP,a7,a8=dl(a)b.text(16,f-4,e('ı T…ˇf')..a.bag..e(' ¬∑  ')..a.seen..e('  2'),410,18)
b.bold(16,f+20,a.blind>0 and e('–•o ˇNËuNF~Vf')..a.blind or e('–•  ')..({e('K¡@JÛ'),e('KDMÎ√Û'),e('¡!')})[a.nx],410,19)
local ag='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do ag=ag..','..d end
h.show('shop'..a.n..':'..#ag..ag:sub(1,22),4,134,475,492,function()local am={}for n=1,6 do for m=1,6 do local ex=dz[a.m][n]:sub(m,m)local bU=m*10+n
if m==a.x and n==a.y then am[#am+1]={m+n+0.2,1,m,n}end
if m==by and n==aP then am[#am+1]={m+n+0.1,2,m,n}end
if n<6 and ex=='#'then am[#am+1]={m+n,3,m,n}elseif a.g[bU]then am[#am+1]={m+n,4,m,n,a.g[bU]}end
end end
table.sort(am,function(k,g)if k[1]~=g[1]then return k[1]>g[1]end;return k[3]>g[3]end)
for T,v in ipairs(am)do
local B,q=v[3]-0.5,v[4]-0.5;local c,p=M.P(B,q,0)if v[2]==1 then h.man(c,p+5,50,{coat=1,hat='cap'})elseif v[2]==2 then h.man(c,p+5,54,{coat=2,legs=1,belt=true,face=(a7-a8)<0 and-1 or 1,back=a7+a8<0,arms={22,60,-14,46}})elseif v[2]==3 then
for g=0,2 do M.round(B-0.28+g*0.28,q-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
M.flat(B-0.44,q-0.4,B+0.44,q+0.4,34,0)for g=1,2 do M.line({B-0.44,q+0.4,g*11,B+0.44,q+0.4,g*11});for j=0,4 do local m,n=M.P(B-0.36+j*0.18,q+0.4,g*11);h.box(m-2,n-6-j%2*2,4,5+j%2*2)end end
M.walls(B-0.44,q-0.4,B+0.44,q+0.4,0,34,{dark=3})else fb(v[5],B,q)end
end
for d in pairs(e2)do e3(z(d/10)-1,d%10-1)end
local y=dz[a.m][6]:find('D');M.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for g=1,4 do M.line({y-0.85+g*0.14,5.2,0,y-0.85+g*0.14,5.8,0})end
M.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for g=0,2 do local m,n=M.P(1+g*1.8,0,26);local j,o=M.P(2.2+g*1.8,0,26);for r=0,4 do local i,s=m+(j-m)*(r+0.5)/5,n+(o-n)*(r+0.5)/5;h.box(i-3,s-9-r%2*3,6,9+r%2*3)end;h.path({m,n,j,o});h.path({m,n+2,j,o+2})end
for g=0,1 do local m,n=M.P(0,1+g*2.2,20);local j,o=M.P(0,2.3+g*2.2,20);h.path({m,n,j,o,j,o-30,m,n-30,m,n,(m+j)/2,(n+o)/2,(m+j)/2,(n+o)/2-30});h.path({m,n-15,j,o-15})end
h.board(6,5,62)end,{38,23,240,206})local J=b.oy;b.oy=0
for d=1,4 do local m,n=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not cG(a,m,n)then local c,s=240+(m-n)*38,206+(m+n-1)*23;b.hit(c-37,s-22,74,44,function(k,g)if k then local i,v=(k-240)/38,(g-206)/23;local j,o=z((i+v)/2)+1,z((v-i)/2)+1;if V(j-a.x)+V(o-a.y)==1 and not cG(a,j,o)then m,n=j,o end end
K(function()ac.shelf.go(a,m,n)end)()
end,m..':'..n);if not(m==by and n==aP)then b.g:polyline({c-30,s,c,s-18,c+30,s,c,s+18,c-30,s})end end
end
b.oy=J
b.text(16,480,e('–†^jAKTs]FÀBÊﬁ”.'),448,17)b.btn(8,506,228,62,e('–ñ'),K(function()a.n=a.n+1;dn(a);dm(a)end))
b.btn(244,506,228,62,e('–ëH÷uN„ ')..a.coin,K(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=e('–úuNBKQZdIK*ZÿG–•or¡ ¡WQ.')else b.err=e('–úuNÕÁCN.')end end))
b.btn(8,576,464,56,e('ıL”I¡q'),K(function()a.quit=1;O(0,e('€PLÔA¡ÎKAAÀZA.'))end))end
end,
[29]=function(cb,b,Z,ad,A,X)
return function(c,f,d,r)local J=b.oy
if d>=6 then local u,l=A(r*1.5),A(r*0.85);b.cut(c-u,f-l,u*2,l*2);b.box(c-u,f-l,u*2,l*2);b.box(c-u+4,f-l+4,u*2-8,l*2-8)
if r>16 then for j=-1,1,2 do for g=0,5 do b.line(c+j*(u-8)-3,f-l+10+g*4,c+j*(u-8)+3,f-l+8+g*4)end end end
b.bold(c-u,f-(r>16 and 13 or 9),cb[d][1],u*2,r>16 and 22 or 15,true);return end
for g=0,1 do local k={};for m=0,20 do k[#k+1]=A(c+Z(m*0.31416)*(r-g));k[#k+1]=A(f+X(m*0.31416)*(r-g)+J)end;b.g:polyline(k)end
if r>16 then
local k={};for m=0,35 do local j=m*ad/18*1;local i=m%2==0 and r-4 or r-1;k[#k+1]=A(c+Z(j)*i);k[#k+1]=A(f+X(j)*i+J)end;b.g:polyline(k)end
b.bold(c-r,f-(r>16 and 12 or 8),cb[d][1],r*2,r>16 and 21 or 15,true)end
end,
[30]=function(cb,at,e,h,D,b,K,dL,eA,z)
return function(a,f)local ef={1,5,10,25,50,100,200}local function dc(t)return'$'..t//100 ..'.'..(t%100<10 and'0'or'')..t%100 end
local g=a.q[a.i];local al,t=0,#a.put
for T,d in ipairs(a.put)do al=al+ef[d]end
h.show('till',8,92,471,362,eA)local J=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,D(at.BUYER[g[3]]),224,17)b.text(146,130,e('–¶ ')..dc(g[1]),220,21);b.text(146,158,e('˝ ')..dc(g[2]),220,21)
b.text(16,254,e('¯  ')..dc(al),330,19)for d,x in ipairs(a.put)do dL(30+(d-1)%14*32,304,x,x>=6 and 11 or 10+x)end
b.oy=J
f=352
for d=1,7 do local c,s=8+(d-1)%4*117,f+z((d-1)/4)*88;dL(c+56,s+40,d,d>=6 and 34 or 25+d*3);b.hit(c,s,112,82,K(function()if#a.put<14 then a.put[#a.put+1]=d end end),cb[d][1]..(d<6 and e(' ˘')or''))end
b.btn(359,f+92,113,74,e('–£'),K(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,e('˙»Í'),K(function()at.change(a,al,t)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,e('¿ÀQSI')..a.i..e('  3'),448,17,true)end
end
end,
[31]=function(h,z,A)
return function(c,f,i,d,r)local C=i/2;local W,p=c+C,f+i-10
if d==1 then for g=0,4 do h.tree(A(W+({-18,14,-2,-26,26})[g+1]*i/84),A(p-({0,3,14,22,26})[g+1]*i/84),A((34+(r+g)%3*4)*i/84),(r+g)%3>0)end
elseif d==2 then h.tree(A(c+i*0.82),A(f+i*0.62),A(i*0.3));h.water(W,f+C+4,i*0.38,i*0.24)
elseif d==3 then h.house(W-i*0.06,p,i*0.42);if r%2==0 then h.tree(A(c+i*0.86),A(p),A(i*0.34))end;if i>70 then h.house(W+i*0.08,p-i*0.36,i*0.3)end
elseif d==4 then h.hill(W-8,p,i*0.34,i*0.3);h.hill(W+i*0.14,p-i*0.22,i*0.28,i*0.26)
elseif d==5 then for g=0,5 do h.wheat(c+i*(0.22+g%3*0.28),f+i*(0.46+z(g/3)*0.42))end
else for g=0,2 do local m,n=c+i*(0.25+g*0.24),f+i*(0.4+(g+r)%3*0.2);h.path({m-6,n,m-3,n-7,m,n,m+3,n-8,m+6,n})end end
end
end,
[32]=function(at,cd,e,h,b,K,E,z,eM)
return function(a,f)local i=z(460/a.w);local ar,Y=240-z(i*a.w/2),118
local fc=a.gig==nil and cd.current and(cd.current.roleId==61 or cd.current.roleId==62 or cd.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+E(50)b.text(16,f-4,e('¿H ·J‘f')..a.left,410,20)h.show('seek'..a.w..':'..a.seed,4,Y-2,475,Y+a.w*i+2,function()
for n=a.w,1,-1 do for m=1,a.w do local r=(m*11+n*17+m*n*5+a.seed)%12
local d=fc and(r<7 and 3 or r<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[r+1]eM(ar+(m-1)*i,Y+(n-1)*i,i,d,r)end end
for d=0,a.w do for g=0,a.w*4-1 do h.path({ar+d*i,Y+g*i/4+3,ar+d*i,Y+g*i/4+11});h.path({ar+g*i/4+3,Y+d*i,ar+g*i/4+11,Y+d*i})end end
end)local J=b.oy;b.oy=0
for n=1,a.w do for m=1,a.w do
local c,s=ar+(m-1)*i,Y+(n-1)*i;local d=m*10+n;local q=a.t[d]if q then local C=c+z(i/2);local l=s+z(i/2)-24;b.cut(C-22,l-4,44,52);b.box(C-20,l,40,34);b.box(C-18,l+2,36,30);b.ink(C-2,l+34,4,14);b.bold(C-20,l+5,tostring(q),40,23,true)
else b.hit(c,s,i,i,K(function()at.dig(a,m,n)end),m..':'..n)end
end end
b.oy=J
local N=Y-18+a.w*i+12
b.wrap(a.n==0 and e('¯MCŸCWL+of XTN=ÕÁÛ')or e('–ßpE∆ŸfDÁEV@E[~.'),N,444,22,2)
end
end,
[33]=function(ap,ah)
return function(j)local g,aL,d={{j.x,j.y,j.t,j.up or 0,0}},{},1
while g[d]do
local i=g[d];d=d+1
for y=1,6 do
local c,f,B=i[1]+({1,-1,0,0,0,0})[y],i[2]+({0,0,1,-1,0,0})[y],0
if y==6 then B=i[4]+1 end
if c>=1 and c<=ah and f>=1 and f<=ah and(y<6 or c==j.gx and f==1)and i[3]+1<=30 then
if B==2 then return i[5]+1 end
local ag=((i[3]+1)*100+c*10+f)*2+B
if not aL[ag]and not ap.seen(j,c,f,i[3]+1)then aL[ag]=true;g[#g+1]={c,f,i[3]+1,B,i[5]+1}end
end
end
end
end
end,
[34]=function(P,ap,e,ah,b,V)
return function(c,f,cW)local j=b.Prison.e
if not j or j.over then return false end
if not cW and(V(c-j.x)+V(f-j.y)>1 or c<1 or c>ah or f<1 or f>ah)then return false end
if cW and not(j.x==j.gx and j.y==1)then b.err=e('˜[JByLMÃIEÒ¡A DU.');return false end
return P.tx(function()local eO=ap.guard(j,j.t)
local by,aP=j.x,j.y
j.t=j.t+1;j.x,j.y=c,f;j.say=nil
if cW then j.up=(j.up or 0)+1 else j.up=nil end
if j.up==2 then j.over,j.win=true,true;j.say=e('˛Yˆ*HYÈBB∆j«I≈TG¿E DeÔ*EhAﬂo^.');return true end
local i=ap.seen(j,c,f,j.t)local p=ap.guard(j,j.t)if aP==j.gr and f==aP and c==eO and p==by then i=3 end
if i then
if j.left>0 then j.left=j.left-1;j.up=nil;j.say=i==3 and e('–ßdVh·◊VZ=FpJ=qÔG¿HÃGıehORC‰Ã¡.')or e('–õ*H¡*EjG€ DÚDY^FAjrÒZGıehORCKÒ«.')
else j.over=true;j.say=i==3 and e('˚˛ByJp?¸ –ßdVhViZrADU].')or e('–õ ·◊VZ=FÒÔ=qÁC…~ZGÏƒBU.')end
elseif j.t>=30 then j.over=true;j.say=e('¯EKLSFÍZ›YÈYÎK—ä¡Gıd*LÃMÚK+AÿO.')end
return true
end)end
end,
[35]=function(ap,M,ah,h,V)
return function(j)local am={}local eN,eP,eK=ap.guard(j,j.t)for f=1,ah do for c=1,ah do
if c==j.x and f==j.y and not(j.over and j.win)then am[#am+1]={c+f+0.2,1,c,f}end
if c==eN and f==eP then am[#am+1]={c+f+0.1,2,c,f}end
if j.box[c*10+f]then am[#am+1]={c+f+(0.3),3,c,f}end
end end
table.sort(am,function(k,g)if k[1]~=g[1]then return k[1]>g[1]end;return k[3]>g[3]end)for T,v in ipairs(am)do
local B,q=v[3]-0.5,v[4]-0.5;local c,p=M.P(B,q,0)if v[2]==1 then h.man(c,p-(j.up==1 and 26 or-4)-(j.box[v[3]*10+v[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=j.up and{8,100,-8,92}or nil})
elseif v[2]==2 then local y=eK;h.man(c,p+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(R,Q)h.limb(R(16*y),Q(48),1,R(20*y),Q(104),0.7,1)end})else M.line({B-0.1,q+0.42,0,B-0.1,q+0.42,15});M.flat(B-0.42,q+0.02,B+0.2,q+0.42,15,0);M.walls(B-0.42,q+0.02,B+0.2,q+0.42,0,15,{dark=3});M.flat(B+0.06,q-0.3,B+0.42,q+0.02,22,0);M.walls(B+0.06,q-0.3,B+0.42,q+0.02,0,22,{dark=3})end
end
local ab={}for d=1,2 do local m,n=ap.light(j,d,j.t);ab[d]={m,n}end
local function bL(c,f)for d=1,2 do if V(ab[d][1]-c)+V(ab[d][2]-f)<=1 then return true end end end
for f=1,ah do for c=1,ah do if bL(c,f)then for g=0,1 do local y=0.03+g*0.04
if not bL(c+1,f)then M.line({c-y,f-1,0,c-y,f,0})end;if not bL(c-1,f)then M.line({c-1+y,f-1,0,c-1+y,f,0})end
if not bL(c,f+1)then M.line({c-1,f-y,0,c,f-y,0})end;if not bL(c,f-1)then M.line({c-1,f-1+y,0,c,f-1+y,0})end
end end end end
for f=1,ah do for c=1,ah do
local dV=false;for d=1,2 do if V(ab[d][1]-c)+V(ab[d][2]-f)<=1 then dV=true end end
if not dV then for g=0,3 do local v=g/4+0.1;M.line({c-1+v,f-1,0,c-1+v,f,0})end end
end end
local b0,b1=M.P(j.gx-0.5,0,0);for g=-1,1 do h.path({b0+g,b1,b0+g+2,b1-30,b0+g,b1-64})end;for g=1,5 do h.path({b0-3,b1-g*10,b0+5,b1-g*10-2})end
local bm,bn=M.P(0,0,0)h.ball(bm,bn-84,5,2);h.box(bm-16,bn-92,32,20);h.shape({bm-24,bn-92,bm,bn-112,bm+24,bn-92},4);h.lines(bm-12,bn-72,24,80,4);h.box(bm-12,bn-72,24,78)
for d=0,27 do for i=1,2 do local v=d/4;local c,f=M.P(i==1 and v or 0,i==1 and 0 or v,56);h.path({c-3,f-6,c+3,f-1});h.path({c+3,f-6,c-3,f-1})end end
for i=1,2 do for s=1,5 do M.line(i==1 and{0,0,s*9,ah,0,s*9}or{0,0,s*9,0,ah,s*9});for d=0,13 do local v=(d+s%2*0.5)/2;M.line(i==1 and{v,0,s*9-9,v,0,s*9}or{0,v,s*9-9,0,v,s*9})end end end
h.board(ah,ah,56)end
end,
[36]=function(ap,aE,aT,e,ah,dA,dB,h,bH,b,cJ)
return function()local j=b.Prison.e
if not j then b.screen='prison';return end
if not j.over and bH.gate('escape')then return end
b.header(e('–¢ˆtŒ@i'),j.over and(j.win and e('')or e(''))or e('EONB~Vf').. 30-j.t)
h.show('yard'..j.t..':'..j.x..j.y..j.o[1]..j.o[2]..j.gx..(j.up or 0)..(j.over and 1 or 0),8,88,471,486,function()cJ(j)end,{aE,aT,dA,dB})if b.dry then return end
if not j.over then
local J=b.oy;b.oy=0
local function N(c,f)return dA+(c-f)*aE,dB+(c+f-1)*aT end
for n=1,ah do for m=1,ah do if ap.seen(j,m,n,j.t+1)then local c,f=N(m,n);for g=0,1 do b.line(c-9,f-5+g,c+9,f+5+g);b.line(c+9,f-5+g,c-9,f+5+g)end end end end
for d=1,4 do local B,q=j.x+({1,-1,0,0})[d],j.y+({0,0,1,-1})[d]if B>=1 and B<=ah and q>=1 and q<=ah then local c,f=N(B,q);for g=0,1 do b.g:polyline({c-24+g,f,c,f-14+g,c+24-g,f,c,f+14-g,c-24+g,f})end;b.hit(c-31,f-18,62,36,function()ap.go(B,q)end,B..':'..q)end end
b.oy=J
end
if j.over then b.wrap(j.say,470,444,28,4);b.btn(8,620,464,70,j.win and e('–ë  ')or e('–† '),function()b.Prison.escaped(j.win)end);return end
b.wrap(j.say or j.x==j.gx and j.y==1 and e('ıL¡Ì ≈TG˝B~B∆DUFÃARCz¡ OÛ')or e('–†^fÀBÊﬁ”G˛√fjPdﬂ«Î+ˆˇt ~.'),478,410,22,3)
bH.mark('escape',440,478)b.btn(8,560,464,64,e('¿L»~'),function()ap.go(j.x,j.y)end)b.btn(8,632,464,64,(j.up==1 and e('–ïˇ¡ !')or e('–õ’I∆DU')),function()ap.go(j.x,j.y,true)end)
end
end,
[37]=function(h)
return function(au)h.show('hall'..au,8,172,471,432,function()if au~=2 then
for j=-1,1,2 do local c=240+j*222;h.solid(c-9,206,18,12);for d=0,2 do h.box(c-12,224+d*40,24,16)end;h.lines(c-6,218,12,190,3);h.box(c-6,216,12,194)end
for d=0,2 do local f=230+d*40;h.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},d==1 and 2 or 1)end
end
h.solid(8,410,464,4);for d=0,15 do h.path({8+d*31,432,60+d*24,414})end
local ei={'cap','bowler',false,'scarf','cap',false,'top'}for aJ=0,1 do for d=0,8-aJ%2 do
local c,s=24+d*54+aJ%2*27,412-aJ*44;local t=d*5+aJ*3
h.man(c,s,128,{coat=t%3==0 and 4 or t%3==1 and 2 or 3,legs=2,hat=ei[t%7+1]or nil,fem=t%7==3,face=c<240 and 1 or-1,arms=t%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for j=-1,1 do local c=240+j*150;h.ball(c,194,6,2);h.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for d=-2,2 do h.path({c+d*10,200,c+d*17,216})end end
h.mark({8,172,471,172,471,180,8,180})end)end
end,
[38]=function(bD,E)
return function(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local y;repeat y=E(#bD)until y~=a.last;a.last=y
local u=2+E(#bD[y]-2);a.doc,a.wr,a.bad=y,u,bD[y][u][1]
elseif d==2 then
a.num,a.put={},{}local aQ={}for g=1,6 do local t=1+E(a.lv==1 and 3 or 4);a.num[g]=t;for T=1,t do aQ[#aQ+1]=g end end
while#aQ>24 do local g=aQ[#aQ];if a.num[g]>1 then a.num[g]=a.num[g]-1 end;aQ[#aQ]=nil end
if a.lv==1 then a.put=aQ else while#aQ>0 do a.put[#a.put+1]=table.remove(aQ,E(#aQ))end end
a.bad=E(6);a.off=a.num[a.bad]<=1 and 1 or E(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=E(2),E(5),E(6)end
end
end,
[39]=function(h)
return function(d,c,p)
if d==1 then h.path({c-13,p-9,c+13,p-9});h.path({c-13,p-25,c+13,p-25});h.shape({c-10,p,c-14,p-10,c-14,p-24,c-10,p-34,c+10,p-34,c+14,p-24,c+14,p-10,c+10,p},3)elseif d==2 then h.path({c-15,p-15,c+15,p-15});h.path({c-15,p-2,c+15,p-28});h.box(c-16,p-30,32,30)
elseif d==3 then h.shape({c-5,p-27,c-9,p-35,c,p-31,c+9,p-35,c+5,p-27},2);h.path({c-6,p-26,c+6,p-26});h.shape({c-15,p,c-16,p-14,c-5,p-27,c+5,p-27,c+16,p-14,c+15,p},4,1)elseif d==4 then h.solid(c-3,p-39,6,5);h.box(c-6,p-17,12,10);h.shape({c-10,p,c-11,p-20,c-4,p-27,c-4,p-35,c+4,p-35,c+4,p-27,c+11,p-20,c+10,p},3)
elseif d==5 then h.path({c,p-18,c,p-26,c,p-18,c+6,p-16});h.ball(c,p-18,12,2);h.ball(c-8,p-33,4);h.ball(c+8,p-33,4);h.ball(c,p-18,15,3);h.shape({c-12,p,c-8,p-7,c+8,p-7,c+12,p},1)else h.solid(c-10,p-12,20,4);h.shape({c-10,p-4,c-9,p-25,c+9,p-25,c+10,p-4},3);h.ball(c,p-4,18,2,4)end
end
end,
[40]=function(h)
return function(c,f,u,l,cw,aG)local p=f+l-22;local C=c+u/2
if cw==1 then
local R=C-4
if aG~=1 then h.path({R-50,p-26,R-50,p-52,R-34,p-46,R-50,p-41})else h.path({R-50,p-26,R-50,p-52})end
for d=0,aG==2 and 2 or 3 do h.ball(R-30+d*18,p-10,4,2)end
h.shape({R-60,p-22,R+58,p-22,R+46,p,R-46,p},4)
h.solid(R-4,p-56,14,5);if aG==3 then h.solid(R+18,p-52,12,5);h.box(R+18,p-52,12,18)end
h.box(R-4,p-56,14,22)h.lines(R-30,p-34,62,12,4);h.box(R-32,p-34,66,12)local i=aG==4 and-1 or 1
for d=0,2 do h.ball(R+4+i*(8+d*16),p-64-d*4,6+d*2,2,5+d)end
for d=0,aG==5 and 1 or 2 do local k={};for g=0,14 do k[#k+1]=c+14+g*(u-28)/14;k[#k+1]=p+4+d*5+(g%2)*3 end;h.path(k)end
else
local R=C+10
if aG~=1 then h.box(R+12,p-60,8,16)end
h.shape({R-34,p-38,R,p-62,R+34,p-38},4)for d=0,aG==2 and 1 or 2 do h.solid(R-22+d*17,p-30,9,12)end
h.box(R-28,p-38,56,34)h.path({C-60,p-4,C-60,p-18});if aG==3 then h.shape({C-74,p-16,C-60,p-48,C-46,p-16},3)else h.ball(C-60,p-30,15,3)end
h.shape(h.soft({c+8,f+l-12,c+30,p-6,C,p-10,c+u-30,p-4,c+u-8,f+l-12}),2)local m,n=c+u-36,f+30
h.ball(m,n,8,2);for d=0,aG==4 and 6 or 7 do local j=d*math.pi/4;h.path({m+math.cos(j)*12,n+math.sin(j)*12,m+math.cos(j)*19,n+math.sin(j)*19})end
for d=0,aG==5 and 0 or 1 do local B,q=c+30+d*26,f+26+d*10;h.path({B-8,q-4,B-4,q-7,B,q,B+4,q-7,B+8,q-4})end
end
h.path({c+7,f+7,c+u-7,f+7,c+u-7,f+l-7,c+7,f+l-7,c+7,f+7})local k={};local function ck(aD,be,aS,bC,t)for d=0,t-1 do for g=0,1 do local v=(d+g/2)/t;local J=g==0 and 0 or 3;k[#k+1]=aD+(aS-aD)*v+(be==bC and 0 or(aD>C and-J or J));k[#k+1]=be+(bC-be)*v+(aD==aS and 0 or(be>f+l/2 and-J or J))end end end
ck(c,f,c+u,f,18);ck(c+u,f,c+u,f+l,11);h.path(k);local j={k[#k-1],k[#k]};k={}ck(c+u,f+l,c,f+l,18);ck(c,f+l,c,f,11);k[#k+1]=c;k[#k+1]=f;h.path(k)end
end,
[41]=function(bD,eh,e,h,D,b,cS,z,aV,e7)
return function(a,f)local d=a.kind[a.i]b.text(16,f-4,e('˜ ')..a.i..e('  3„*HV ')..a.miss..e('  2'),410,19)
local J=b.oy
if d==1 then
local y=bD[a.doc];b.oy=0
h.show('desk',8,122,471,640,function()h.shape({36,118,36,142,44,146,50,140,50,124},2)h.shape({440,126,440,158,468,158},4);h.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,D(y[1]),370,23);b.line(28,172,452,172)
for g=1,6 do local as=176+(g-1)*75
b.text(26,as+12,g..'.',30,20);b.wrapAt(D(g==a.bad and y[a.wr][2]or y[2][g]),60,as+12,392,26,2)if g<6 then b.line(28,as+74,452,as+74)end
b.hit(12,as,456,74,cS(a,g),'line')end
elseif d==2 then
b.text(16,f+18,e('˜ÒCKAR‡].'),410,18)
b.oy=0
local ag='store';for T,q in ipairs(a.put)do ag=ag..q end
h.show(ag,8,134,471,400,function()for r=0,2 do local p=208+r*84
for g=1,8 do local q=a.put[r*8+g];if q then aV(q,54+(g-1)*53,p)end end
h.lines(20,p,440,7,3);h.box(20,p,440,7)end
for j=0,1 do h.box(12+j*446,140,10,256)end
h.slope(22,142,436,250,34)end)for g=1,6 do local c,s=8+(g-1)%2*236,412+z((g-1)/2)*76
b.box(c,s,228,70);b.text(c+12,s+24,D(eh[g]),130,21);b.bold(c+150,s+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)b.hit(c,s,228,70,cS(a,g),'line')
end
else
b.text(16,f+18,e('¿«I[Dˇq~∆KSTG˛T?'),410,18)b.oy=0
h.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do e7(12+(g-1)%2*232,142+z((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do b.hit(12+(g-1)%2*232,142+z((g-1)/2)*160,222,146,cS(a,g),'line')end
end
b.oy=J
end
end,
[42]=function(at,e,h,D,b,eq,dE,V,K,af,O,z,U,ea)
return function(a,f)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local cu,al=a.need[a.i],0
for d,u in ipairs(a.w)do al=al+(a.r[d]and u or 0)-(a.l[d]and u or 0)end
b.bold(16,f-6,e('¿ ')..a.i..e('  3: ')..D(at.DRUG[a.drug[a.i]])..', '..cu..e(' '),410,22)local y=al-cu;local bc=y==0 and 0 or af(y*2,-24,24);if y~=0 and V(bc)<6 then bc=y>0 and 6 or-6 end
local J=b.oy;b.oy=0
local ag,cA='scale'..bc..':'..cu,{}local function cv(i)return i<0 and 112 or 368,298+i*bc end
for i=-1,1,2 do
local c,p=cv(i);local b3=i<0 and a.l or a.r;local N=c-(i<0 and 26 or 74)for d=1,#a.w do if b3[d]then ag=ag..(i<0 and'l'or'r')..d;cA[#cA+1]={N+dE[d]/2,p,d};N=N+dE[d]+3 end end
end
h.show(ag,8,122,471,432,function()for T,v in ipairs(cA)do ea(v[1],v[2],v[3],1)end
do local c,p=cv(-1);local l=14+U(cu,40)*0.5;for g=0,6 do h.path({c-72+g*6,p-3-g%3*3,c-71+g*6,p-3-g%3*3})end;h.shape(h.soft({c-80,p,c-62,p-l*0.7,c-54,p-l,c-46,p-l*0.8,c-30,p}),2)end
for i=-1,1,2 do local c,p=cv(i)h.shape({c-88,p,c+88,p,c+88,p+4,c-88,p+4},2)h.shape(h.soft({c-84,p+4,c+84,p+4,c+50,p+24,c-50,p+24}),3)h.ball(c,p+25,5)end
h.path({240,168,240-bc*1.1,246});h.ball(240,168,9,2);h.ball(240,168,14,3)for g=-4,4 do local j=g*0.1;h.path({240+math.sin(j)*82,168+math.cos(j)*82,240+math.sin(j)*(g==0 and 98 or 91),168+math.cos(j)*(g==0 and 98 or 91)})end
for i=-1,1,2 do local c,p=cv(i);local a_=168+i*bc
h.ball(c,a_,6,2)h.shape({240,160,240+i*60,160+i*bc*0.45,c,a_-4,c,a_+4,240+i*60,174+i*bc*0.45,240,178},3)for g=-1,1 do local dN=c+g*80;local t=10;for j=0,t-1,2 do h.path({c+(dN-c)*j/t,a_+6+(p-a_-6)*j/t,c+(dN-c)*(j+1.2)/t,a_+6+(p-a_-6)*(j+1.2)/t})end end
end
h.ball(240,148,7);h.shape({234,160,246,160,249,372,231,372},3);h.box(224,366,32,8);h.box(216,374,48,8)h.ball(240,402,4);h.box(196,390,88,24);h.lines(168,382,144,40,4);h.box(166,382,148,40)h.limb(66,352,4,88,388,6,2);h.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local c=366+g*34;h.solid(c-5,360+g%2*8,10,6);h.box(c-9,392,18,14);h.shape({c-13,422,c-13,382+g%2*6,c-5,374+g%2*6,c-5,366+g%2*8,c+5,366+g%2*8,c+5,374+g%2*6,c+13,382+g%2*6,c+13,422},g==1 and 4 or 3)end
h.lines(8,422,463,8,3);h.path({8,422,471,422})
end)for T,v in ipairs(cA)do local d=v[3];b.bold(v[1]-20,v[2]-eq[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
b.text(8,436,y==0 and e('ıÃ jLAH].')or y<0 and e('–õ ÙBSÛ')or e('¿O ÙBSÛ'),464,19,true)
local t=#a.w;local aB=z(224/t)h.show('weights'..t,8,486,471,560,function()for i=0,1 do for d=1,t do ea(8+i*236+(d-0.5)*aB,552,d,1.15)end end end)for i=0,1 do local b3=i==0 and a.l or a.r;local ar=8+i*236
b.text(ar,462,i==0 and e('˛rHÀ')or e('¯'),228,17,true)
for d,u in ipairs(a.w)do local c=ar+(d-1)*aB+2
if b3[d]then b.cut(c,486,aB-4,70);b.text(c,512,e(' '),aB-4,13,true)end
b.box(c,484,aB-4,108);b.bold(c,562,u..e(' '),aB-4,19,true)b.hit(c,484,aB-4,108,K(function()b3[d]=not b3[d]end),(i==0 and'left 'or'right ')..d)
end
end
b.btn(8,604,464,62,e('ı» DÀ'),K(function()a.miss=a.miss+V(y);a.i=a.i+1;for d=1,t do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then O(3,e('¿eÈPSÕSFHŒhAihHﬁ[DÁF[ÁE[p].'))
elseif a.miss<=2 then O(2,e('–ß”-”I…E˘G–ëÁ]PeSÙ”-”IKÛ'))elseif a.miss<=7 then O(1,e('¿z‘I[»—çw˚ˆˇ¸.'))
else O(0,e('¿eÈPÔP DG–ëHRNFQEÁ]RCS œEƒM.'))end
end
end))b.oy=J
end
end,
[43]=function(at,aE,aT,M,e,h,b,V,K,O,z)
return function(a,f)
local a9=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,e('¿ ')..#a.p..e('  ')..a.all..e('„ VRs ')..a.back,410,18)local cg,ak=240+(a.h-a.w)*z(aE/2),176
local cB={};for d,x in ipairs(a.p)do cB[x]=d end
local bS=a.p[#a.p]local ag=(a9 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function bd(x)return(x-1)%a.w,z((x-1)/a.w)end
h.show(ag,4,116,475,520,function()local aA={};for x=1,a.w*a.h do aA[x]=x end
table.sort(aA,function(m,n)local B,q=bd(m);local i,v=bd(n);if B+q~=i+v then return B+q>i+v end;return m>n end)
for T,x in ipairs(aA)do
local B,q=bd(x);local c,p=M.P(B+0.5,q+0.5,0);local r=(B*7+q*13+a.best[1])%11
if x==bS then h.man(c,p+8,56,{coat=1,hat=a9 and'bowler'or'cap',legs=2})elseif a.free[x]==1 and not cB[x]then
if a9 then for m=2,0,-1 do for n=2,0,-1 do local i,v=M.P(B+0.2+m*0.3,q+0.2+n*0.3,0);h.wheat(i,v+4)end end
else h.path({c-4,p-23,c+4,p-23});h.shape({c-8,p-14,c-8,p-27,c-4,p-31,c+4,p-31,c+8,p-27,c+8,p-14},3);h.solid(c-1,p-14,3,14)end
elseif a.free[x]==0 then
if not a9 and r%4~=3 then
local s=24+r%3*9
if r%2==0 then M.gable(B+0.14,q+0.14,B+0.86,q+0.86,s,18,r%4==0 and'v'or'u')else M.hip(B+0.14,q+0.14,B+0.86,q+0.86,s,16)end
M.walls(B+0.14,q+0.14,B+0.86,q+0.86,0,s,{nl=3,nr=0,fl=s>30 and 2 or 1,w=3,dark=3})elseif r%3==0 then
for g=0,2 do local i,v=M.P(B+0.2+g*0.1,q+0.86-g*0.04,0);h.path({i-2,v,i-3,v-10,i,v,i+2,v-12})end
h.water(c,p,aE*0.62,aT*0.6)else for T,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do M.tree(B+g[1],q+g[2],g[3]+r%3*3,(r+g[3])%4~=0)end end
end
end
for d,x in ipairs(a.p)do
local B,q=bd(x);B,q=B+0.5,q+0.5
local m,n=a.p[d-1],a.p[d+1];local bi,bu,bj,bv
if m then local i,v=bd(m);bi,bu=B-0.5-i,q-0.5-v end
if n then local i,v=bd(n);bj,bv=i-B+0.5,v-q+0.5 end
if not bi then bi,bu=bj or 1,bv or 0 end;if not bj then bj,bv=bi,bu end
for g=-2,2 do if a9 or V(g)==2 then
local v=g*(a9 and 0.18 or 0.12);local d_,dW,cs,dX=-bu*v,bi*v,-bv*v,bj*v
local cF=bi~=bj or bu~=bv
M.line({B+d_-bi*(m and 0.5 or 0.1),q+dW-bu*(m and 0.5 or 0.1),0,B+d_+(cF and cs or 0),q+dW+(cF and dX or 0),0,B+cs+bj*(n and 0.5 or 0.1),q+dX+bv*(n and 0.5 or 0.1),0})
end end
if not a9 then M.line({B-0.08,q,0,B+0.08,q,0})end
end
for d=0,a.w do for g=0,a.h*3-1 do M.line({d,g/3+0.08,0,d,g/3+0.25,0})end end
for d=0,a.h do for g=0,a.w*3-1 do M.line({g/3+0.08,d,0,g/3+0.25,d,0})end end
M.line({0,a.h,0,0,0,0,a.w,0,0})M.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aE,aT,cg,ak})local J=b.oy;b.oy=0
local function dQ(x)return K(function()at.pass(a,x,cB,a9)end)end
b.hit(cg-a.h*aE,ak,(a.w+a.h)*aE,(a.w+a.h)*aT,function(c,s)if not c then return end
local k,g=(c-cg)/aE,(s-ak)/aT;local m,n=z((k+g)/2),z((g-k)/2)if m>=0 and m<a.w and n>=0 and n<a.h and a.free[1+m+n*a.w]==1 then dQ(1+m+n*a.w)()end
end,'board')for x=1,a.w*a.h do if a.free[x]==1 then
local B,q=bd(x);local c,s=cg+(B-q)*aE,ak+(B+q+1)*aT
b.hit(c-z(aE/2),s-aT/2,aE,aT,dQ(x),'cell')local m,n=bd(bS);if not cB[x]and V(m-B)+V(n-q)==1 then for g=0,1 do b.g:polyline({c-34+g,s,c,s-24+g,c+34-g,s,c,s+24-g,c-34+g,s})end end
end end
b.oy=J
b.btn(8,560,464,60,e('˙D÷'),K(function()O(a.all-#a.p<=2 and 1 or 0,e('˙DJ‘INÈf')..a.all-#a.p..'. '..e('ÏBT”Fw—çws].'))end))
end
end,
[44]=function(e,h,b,K,eC,O,z,H,U,eb)
return function(a,f)local c2=z(H(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dK=a.cap+c2
local al,an,bl=0,0,{}for d=1,#a.w do if a.on[d]==1 then al=al+a.w[d]elseif a.on[d]==0 then an=an+1 end end
b.bold(16,f-6,a.trip>a.trips and e('–õ ')or e('–† ')..a.trip..e('  ')..a.trips,190,22)b.bold(200,f-6,al..e('  ')..dK..e(' '),220,22)b.text(16,f+20,(an>0 and e('ıEiCˇVf')..an or e('˝i*DFXOÛ'))..(c2>0 and e('„PWZŒF+SPC∆')..c2 or''),410,17)
local J=b.oy;b.oy=0
local function d3(u)return 34+z(u*0.72)end
local c,aJ,bK=74,0,{}local ag='load'for d=1,#a.w do ag=ag..a.on[d]..a.w[d];if a.on[d]==1 then local i=d3(a.w[d])if aJ==0 and c+i>410 then aJ,c=1,74 end
local p=290
if aJ==1 then for T,n in ipairs(bK)do if n[1]<c+i and n[1]+n[2]>c then p=U(p,290-n[2])end end else bK[#bK+1]={c,i}end
bl[#bl+1]={c+i/2,p,i,d};c=c+i+3
elseif a.on[d]==0 then bl[#bl+1]={8+((d-1)%6+0.5)*77,476+z((d-1)/6)*88,d3(a.w[d]),d}end end
h.show(ag,4,128,475,572,function()table.sort(bl,function(m,n)if m[2]~=n[2]then return m[2]<n[2]end;return m[4]<n[4]end)
for T,v in ipairs(bl)do eC(v[1],v[2],v[3])end
eb(196,341,34);eb(276,341,34)h.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for g=0,1 do h.box(62+g*354,240,8,50)end
h.solid(68,298,12,8);h.box(84,297,22,11)
h.solid(58,290,372,4);for d=1,5 do h.path({60+d*61,294,60+d*61,316})end;h.box(60,294,368,22)h.ball(466,312,6,1);h.shape({428,300,464,308,464,316,428,314},1)h.ball(446,367,8,1);h.solid(443,314,6,48);h.solid(74,316,6,59);h.solid(66,372,22,4)
h.lamp(34,374,150)h.path({180,376,180,190,300,190,300,376});for d=0,5 do h.lines(184,194+d*30,112,27,9)end;h.mark({180,376,180,190,300,190,300,376})for d=0,18 do h.path({6+d*26,166,6+d*26,376})end
h.lines(4,134,471,30,5);h.box(4,164,471,6)
h.path({4,376,475,376})for r=0,6 do for d=0,11 do local m,n=14+d*40+r%2*20,392+r*27;h.path({m-9,n+2,m-4,n,m+5,n,m+9,n+2})end end
end)for T,v in ipairs(bl)do local d,i=v[4],v[3]b.bold(v[1]-i/2,v[2]-i*0.5-(i>50 and 10 or 8),tostring(a.w[d]),i,i>50 and 18 or 14,true)
local u=a.on[d]==1 and i or 76;local l=a.on[d]==1 and i or 86
b.hit(v[1]-u/2,v[2]-l,u,l,K(function()if a.on[d]==1 then a.on[d]=0 elseif al+a.w[d]>dK then b.err=e('˙I+ÍˆˇCzÔ‡fN ')..al+a.w[d]..e(' .')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
b.oy=J
b.btn(8,562,464,62,e('˙O÷z˘'),K(function()if al==0 then b.err=e('ı —Ñ¡P÷XÓJ=.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if an==0 then O(a.trip-1<=a.trips and 3 or al<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and e('˝i*DFXI◊˘G–•o*LÃMJ ˇA qYBKJ ≈À.')or e('–£’A¡Fﬁ—Ñ¡ sKZ Ÿ&h.'))
elseif a.trip>a.trips+1 then O(an<=2 and 1 or 0,e('˙DJ‘IˇVf')..an..e('G¯B&ﬂCM Deq[N.'))elseif a.trip>a.trips then b.err=e('–†›uZpG–£ViZA—Ñ¡Bˇ¡Î~o.')end
end))end
end,
[45]=function(ds,at,e,ce,em,h,en,eo,D,b,K,E,O,z,aV,H)
return function(a,f)
local dS=at.ILL[a.ill];a.who=a.who or E(900)local aL={};for T,i in ipairs(a.seen)do aL[i]=true end
local di=a.max-#a.seen
b.text(16,f-4,di>0 and e('–úÊﬁ‰÷ˇ¡f')..di or e('ı‰›uZpFKBQ.'),410,19)
local J=b.oy;b.oy=0
h.show('office',8,116,471,322,function()h.mark(h.oval(113,226,76,94,24));h.mark({18,326,36,300,80,288,146,288,190,300,206,326})h.shape({206,168,190,184,206,186},2);h.shape(h.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aV(4,336+d*27,300)end
h.path({226,296,262,288});for d=0,2 do h.path({232,292+d*3,270,284+d*3})end;h.shape({214,300,226,278,288,278,282,300},2)h.solid(298,290,14,10);h.path({306,290,318,264})h.lines(200,302,271,5,2);h.box(198,300,276,8);h.slope(206,308,264,14,8)
for r=0,4 do for d=0,r do local m=11-r*1.6;h.solid(440-(r*(m+4))/2+d*(m+4)-m/2,242+r*10,m,H(3,m*0.7))end end;h.box(410,236,58,62)h.path({8,320,200,320});h.path({18,320,18,124,190,124,190,320});h.path({104,124,104,320})for r=0,2 do local p=178+r*62;for d=0,4 do aV(d%3==1 and 5 or 4,36+d*33,p)end;h.box(18,p,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local ba=a.seen[#a.seen]local dU=a.name and e('¯ÙwjFÈi? –ìViMCFW.')or ba and D(en[ba][dS[ba+1]])or D(em[eo[a.ill]][a.who%2+1])
if ba and not a.name then b.text(220,132,D(ds[ba]),232,15);b.wrapAt(dU,220,154,238,24,3)else b.wrapAt(dU,220,140,238,25,4)end
local i='';for T,d in ipairs(a.seen)do i=i..(i~=''and', 'or'')..D(ce[d][dS[d+1]])end
b.oy=J
b.wrap(e('–ó: ')..(i==''and e('KÌD')or i)..'.',312,444,22,2)
local Y=362
if not a.name then
for d,j in ipairs(ds)do local c,as=8+(d-1)%2*236,Y+z((d-1)/2)*60
if aL[d]then b.box(c+6,as+4,216,46);b.text(c+6,as+18,e('C‰Z'),216,16,true)else b.btn(c,as,228,54,D(j),K(function()if di>0 then a.seen[#a.seen+1]=d else b.err=e('¿ .')end end))end
end
b.btn(8,548,300,66,e('¿·÷]'),K(function()a.name=1 end))else
for d,x in ipairs(a.o)do local c,as=8+(d-1)%2*236,Y+z((d-1)/2)*60
b.btn(c,as,d==5 and 464 or 228,54,D(at.ILL[x][1]),K(function()if x==a.ill then O(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,e('ıL]G–ßL’R+SˆÕÁ]*z¡ eƒqo¡Õ◊ÀPU.'))
else O(0,e('–õZA…G–≠wf')..b.lower(D(at.ILL[a.ill][1]))..e('G–ëÁ]PLÔ=ÙL’“AFLhAŸƒ.'))end
end))end
b.btn(8,548,300,66,e('˜‰÷ˇ¡'),K(function()a.name=nil end))
end
b.btn(314,548,158,66,e('˜'),K(function()a.book=1 end))end
end,
[46]=function(e,aj,b,af,E,z,H,U)
return function(a,c)local k=b.person
local q=a.v and aj.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local C=(b.hour or 8)*60+(b.minute or 0)+c.t;C=af(C,0,23*60+59);b.hour,b.minute=z(C/60),z(C%60)end
k.energy=af(k.energy+(c.e or 0),0,100);k.health=af(k.health+(c.h or 0),3,100);k.satiety=af(k.satiety+(c.s or 0),0,100)
k.stress=af((k.stress or 0)+(c.st or 0),0,100);k.mood=af((k.mood or 60)+(c.m or 0),0,100)k.cash=H(0,k.cash+(c.c or 0));k.rations=H(0,(k.rations or 0)+(c.r or 0))local i=''if c.rob then local t=U(k.cash,z(k.cash*c.rob/100)+1);k.cash=k.cash-t;if t>0 then i=' '..e('¿XLﬁ')..b.dollars(t)..'.'end end
if q and c.k then q.cond=H(0,q.cond+c.k)end
if c.hurt and b.Body then i=i..' '..(b.Body.hurt(k,({'ribs','leg','arm','cut'})[E(4)],e('˜P@eÛ'))or'')end
return i
end
end,
[47]=function(P,e,aK,aj,b,F,Q,E,H,A)
return function(C,bP)local k=b.person
if not k or Q.cur or bP==b.hero then return false end
local q=C=='ride'and aj.getVehicle(aj.activeVid)or nil
if C=='ride'and(not q or q.hex~=b.hero or q.cond<=0)then return false,e('¯N pO]EOKB^')end
if q and b.Maim and b.Maim.noWheel(k)then return false,b.Maim.noWheel(k)end
if not F.routeSteps(bP)then return false,e('–ú≈R+·U')end
return P.tx(function()local aa,bO={},bP
while bO and bO~=b.hero do table.insert(aa,1,bO);bO=F.routeParent(bO)end
table.insert(aa,1,b.hero)local a={m=C,v=q and q.id or nil,path=aa,i=1,to=bP,q=0,sp=1,road=0,sky=aK.make(aa)}Q.cur=a
local m,n=F.S(b.hero),F.S(bP)if q and q.kind~='boat'and m and n and m~=n and not F.Cities()[n].ghost and#aa>=4 then
local al=0;for d=1,#aa-1 do a.i=d;al=al+(b.hero and Q.plan(a,1))end;a.i=1
a.ask={pay=H(2,A((b.Civic.meanWeeklyWage(F.Cities()[m])or 20)*0.012*#aa)+E(2)),t=A(al*1.04+10),k=E(5)}end
b.screen='way';return true
end)end
end,
[48]=function(aF,aK,aj,b,F,z,H,A,aY,cI)
return function(a,d)local k,az=b.person,a.path[a.i+1]if a.m=='foot'then
local dM=b.cost(b.hero,az,b.boat)or 8
local u=cI(a)local j,aN=aF.stepEnergy(k,dM),H(10,dM*12)*aK.SLOW[u]
if u==4 then j=H(1,A(j*1.25))end
if d==2 then return A(aN*0.7),H(1,A(j*1.5)),3+(F.T(az)==3 and 4 or 0)+aK.ADD[u]end
return A(aN),j,u==5 and 3 or 0
end
local q=aY(a);local aV=aj.roadClass(az)local eR=aj.hexHours(q,aV>=2)
local j=H(1,z(aF.stepEnergy(k,4)*(q.kind=='car'and 0.35 or 0.6)))local aR=q.kind=='car'and(aV==0 and aj.spec(q)[9]or 2)or q.kind=='cart'and 2 or 1
local u=cI(a);aR=aR+aK.ADD[u]*0.5
return A(eR*60*({1,0.75,1.3})[d]*aK.SLOW[u]),d==2 and j+1 or j,A(aR*({1,0.8+aK.FAST[u],0.4})[d]+(q.cond<4 and 4 or 0)),q.kind=='car'and(d==2 and 2 or 1)or 0
end
end,
[49]=function(e,cP,D,aj,b,F,Q,z,A)
return function(a,bo)Q.cur=nil
if a.job and b.hero==a.to then
local c9=A(a.road-a.job.t);local t=c9<=0 and a.job.pay or c9<=60 and z(a.job.pay/2)or 0
b.person.cash=b.person.cash+t
local i=t==0 and e('¿‘ÌKJBFw¡ﬂC…JG¯CsQZ.')or c9>0 and e('¿‘ÌKJGÏQZAKVof')..b.dollars(t)..'.'or e('¿‘ÌJBWHf')..b.dollars(t)..'.'
bo=(bo and bo..' 'or'')..i;b.log(e('¿'),D(cP[a.job.k])..'. '..i)end
b.sel,b.center=b.hero,b.hero
aj.syncHere();F.updateRoutes()local i=F.S(b.hero)if i then b.Know.onArrive(i);b.Store.swapActiveTown(i);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bo then b.err=bo end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[50]=function(P,bF,e,aj,b,F,Q,bI,E,O,z,H,aY)
return function(d)local a,k=Q.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=e('˜[JBKoMCo.');return false end
local q=aY(a);local az=a.path[a.i+1]if a.m=='ride'then
if not q or q.cond<=0 then return Q.stop()end
if q.kind=='car'and(q.fuel or 0)<=0 then b.err=e('–ë*DG–úoËÊﬁ·÷ÃIAA^FuBKÊ¡.');return false end
if q.kind=='boat'and not aj.shore(az)then return P.tx(function()O(a,e('˝JCÁE^f~Ì·¡=ﬂP~.'));return true end)end
end
local aN,j,aR,eJ=Q.plan(a,d)local bt=(b.hour or 8)*60+(b.minute or 0)
if bt+aN>Q.limit(a)then b.err=e('–£CK]G¯URœ.');return false end
if k.energy-j<P.cfg.energyStop then b.err=e('˜ZRNG˜SCzJ ZAs]Û');return false end
return P.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+aN
bt=bt+aN;b.hour,b.minute=z(bt/60),z(bt%60)k.energy=H(0,k.energy-j)b.hero=az;a.i=a.i+1
if q then q.hex=az;if q.kind=='car'then q.fuel=H(0,q.fuel-eJ)end end
b.Items.onHexEnter(az);if q then aj.activeVid=q.id end;aj.syncHere()if aR>0 and E(100)<=aR then
if q and q.kind=='car'and q.cond>2 and b.Fix and a.i<#a.path and E(100)<=60 then b.Fix.breakdown(a)elseif q then q.cond=H(0,q.cond-2);a.msg=q.kind=='car'and e('–ß-w≈DÔEAKJEXS].')or e('˙IzÔBA‰S.')
if q.cond==0 then a.msg=e('˝JC…+NG¿zJFﬁ…Í.')elseif d==2 and E(100)<=12 then a.msg=a.msg..bI(a,{h=-6,hurt=1})end
else k.health=H(3,k.health-3);a.msg=e('˜TFTUFYUG˛jUI˘S.')end
end
if a.i>=#a.path then O(a,a.msg);return true end
local i=Q.town(a)if i and i~=a.seen then a.seen=i;a.msg=(a.msg and a.msg..' 'or'')..e('€PA‹e ')..F.title(F.Cities()[i])..'.'end
a.q=a.q+1
local eU=bt>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not i and E(100)<=a.q*9+eU then
local _=bF[a.m=='foot'and'foot'or'wheels'];local t=E(#_);if t==a.last then t=t%#_+1 end
a.ev,a.last,a.q=t,t,0
end
return true
end)end
end,
[51]=function(P,bF,e,S,D,b,Q,bI,af,c_,E,fa,aY)
return function(d)local a=Q.cur;local j=a and a.ev and bF[a.m=='foot'and'foot'or'wheels'][a.ev]
if not j then return false end
local J=j[d+1]if(J[2].c or 0)<0 and b.person.cash<-J[2].c then b.err=e('˜ÁEPdRN.');return false end
if(J[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=e('¿VﬂPdRN.');return false end
return P.tx(function()local aV=not J[4]or E(100)<=af(J[4][2]+(S.s(J[4][1])-5)*6,8,95)local c=aV and J[2]or J[5]a.ev=nil;a.msg=D(aV and J[3]or J[6])..bI(a,c)..fa(c,a)if c.fix and b.Fix and a.m=='ride'and aY(a)and aY(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
c_(b.person);return true
end)end
end,
[52]=function(P,e,b,Q,bI)
return function()local a,k=Q.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e('¿ﬁ*zJFKB]Q.');return false end
if k.energy>=96 and k.satiety>60 then b.err=e('€Õ~Âq.');return false end
return P.tx(function()local cU=k.satiety<70 and(k.rations or 0)>0
if cU then k.rations=k.rations-1 end
bI(a,{t=60,e=9,s=cU and 40 or 0,st=-3})a.msg=cU and e('˛·¡F¡qd“o.')or e('–ßdÎOG˙‡EÒÕEKÊC∆[J&T.');return true
end)end
end,
[53]=function(P,e,b,bg,Q,af,c_,U,e4)
return function()local a,k=Q.cur,b.person
if not a or a.ev then return false end
return P.tx(function()local dT=bg.newLedger(k)if(k.rations or 0)>0 and k.satiety<60 then k.rations=k.rations-1;k.satiety=af(k.satiety+40,0,100)end
local bs=e4(a)b.pause(4)bg.passNight(dT,bs)if c_(k)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=U(a.q+2,6)a.msg=bs=='open'and e('¯IKR^G–ó¡ eFtRN.')or bs=='tent'and e('¯I*JQG˛-w~ZPÈ≈qJ.')or bs=='ride'and e('¯I∆stWUG€“LIhC—Ñi.')or e('¯IK›Â.')
if(k.illness or 0)>=2 then a.msg=e('€WœA@eG–òˇMCOBÕŸt‹eÛ')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bg.afterTurn(dT,false)end
return true
end)end
end,
[54]=function(e,aj,b,Q,aY)
return function()local a=Q.cur;local q=a and aY(a)if not q then return false end
if q.kind=='car'and q.fuel<aj.tank(q)then
if not Q.town(a)then b.err=e('–ëUo √IÁE‹eÍ.');return false end
elseif q.cond>=9 then b.err=e('ı¡PrÛ');return false
elseif not Q.town(a)and not b.Items.hasItem(9)then b.err=e('ı@eCo«WÿAsDFBRN.');return false end
local aq,C=aj.refuelOrRepair(q);if not aq then b.err=C else a.msg=e('–ìXVFÊﬁQ.')end
return aq
end
end,
[55]=function(F)
return function(m,n)
local g,bz,d={},{},1
local c4={};for T,a in ipairs(F.Cities()[n].cells)do c4[a]=true end;if F.Cities()[n].stop then c4[F.Cities()[n].stop]=true end
for T,a in ipairs(F.Cities()[m].cells)do g[#g+1]=a;bz[a]=0 end
local aX=F.Cities()[m].stop;if aX and not bz[aX]then g[#g+1]=aX;bz[aX]=0 end
while g[d]do
local x=g[d];d=d+1
if c4[x]then local aC={};while x~=0 do table.insert(aC,1,x);x=bz[x]end;return aC end
for y=1,6 do local L=F.near(x,y);if L and not bz[L]and F.railed(x,L)then bz[L]=x;g[#g+1]=L end end
end
end
end,
[56]=function(b,F,Q,e_,e6)
return function(aO,cn,bA,e8)Q.film=nil
if not b.canFilm or not b.person.alive or cn==bA then return end
local m,n=F.S(cn),F.S(bA);local aa
if aO=='rail'or aO==nil then aa=m and n and e_(m,n)end
if not aa and aO~='air'then local v=n or-1;aa=F.roadPath(cn,function(x)return x==bA or F.S(x)==v end);if aa and aO==nil then aO='bus'end end
if aO=='air'or not aa then aa=e6(cn,bA);if aO~='air'then aO=aO or'bus'end end
if#aa<3 then return end
local o={m=aO or'rail',path=aa,at=1,step=aO=='air'and 2 or 1,from=m,to=n,err=b.err,t0=e8,t1=b.elapsed*24+(b.hour or 8),n=0}if#aa>40*o.step then o.step=math.ceil(#aa/40)end
o.ev=b.screen=='scene'and b.Scene.q[1]~=nil
Q.film=o;b.err=nil
end
end,
[57]=function(aK,b,F,H,U)
return function(aa,N,bZ,cw,bA,d9)local aP=b.oy;b.oy=0
local ae=F.travel(aa,N,bZ);local c,f=ae(aa[N])
if bZ then local B,q=ae(bA or aa[#aa]);local y=H(1,((B-c)^2+(q-f)^2)^0.5)for d=34,U(y,420),22 do local m,n=c+(B-c)*d/y,f+(q-f)*d/y;local j,o=m+(B-c)*12/y,n+(q-f)*12/y;if m>2 and m<478 and j>2 and j<478 and n>90 and n<425 then for g=-1,1 do b.line(m,n+g,j,o+g)end end end end
if d9 then aK.paint(d9,86,428)end
local d5=cw=='hero'local u,l=d5 and 23 or 30,d5 and 27 or 18
b.cut(c-u,f-l-2,u*2,l*2);b.box(c-u,f-l-2,u*2,l*2);b.box(c-u+1,f-l-1,u*2-2,l*2-2);b.pic(cw,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aP
end
end,
[58]=function(e,ek,D,b,F,Q,z,H,U,cF,dq)
return function(o)local bZ=o.m=='air'local N=U(o.at,#o.path)dq(o.path,N,bZ,ek[o.m]or'bus')
local dg=(N-1)/H(1,#o.path-1)local l=z(o.t0+(o.t1-o.t0)*dg)%24
b.header((o.from and F.title(F.Cities()[o.from])or e('˝'))..' - '..(o.to and F.title(F.Cities()[o.to])or''),e('*”FzLﬁ')..(l<10 and'0'or'')..l..':00')
b.box(16,440,448,18);b.ink(19,443,z(442*dg),12)local dC=bZ and{{'ı&rFKÊC∆~FXeCZAOŒCˆ.'},{'˙‡EL+AyŸG˙ﬁyS‘.'},{'˜ˆÃBOÍ¡ +U˘qKDÛ'}}
or{{'–óBÈ^ ” DYFAC yOÔˆ DeÔ.'},{'˜‘+ O‡ N +“Fw»+Sˆ.'},{'¯BL’C-wNPtWO.'},{'˝eBKÒÔ‡FAY˘CLÃSE∆≈ˆ DeÔ.'}}
b.wrap(D(dC[z(dg*#dC*0.999)+1]),474,444,26,3)if o.hand then b.btn(8,600,464,70,e('˝'),Q.tick)end
b.btn(8,680,464,66,e('˜ '),Q.land)if not b.dry and not b.hostFilm and not o.hand then cF(o)elseif b.hostFilm then o.wait=true end
end
end,
[59]=function(P,bF,e,cP,bH,aK,D,aj,b,F,Q,eE,z,co,A,aY,dq,cI)
return function()if Q.film then return eE(Q.film)end
local a,k=Q.cur,b.person
if not a then b.screen=F.S(b.hero)and'place'or'map';return end
if not a.ev and bH.gate('way')then return end
local q=aY(a)if a.m=='ride'and not q then a.m,a.v='foot',nil end
dq(a.path,a.i,false,a.m=='foot'and'hero'or q.kind=='car'and'call'or'lorry',nil,cI(a))b.header((a.m=='foot'and e('¿: ')or aj.name(q)..': ')..F.shortPlace(a.to),e('·J‘INÈ ')..#a.path-a.i..' ¬∑ '..(#a.path-a.i)*10 ..e(' '))
co(16,418,e('–ë'),k.energy,100);co(246,418,e('˜'),k.satiety,100)if q and q.kind=='car'then co(16,440,e('–¢'),q.fuel,aj.tank(q))else b.text(16,440,e('¿: ')..(k.rations or 0),220,15)end
if q then co(246,440,e('˜'),q.cond,10)else b.text(246,440,k.tent and e('¿JQÌWy')or e('¿JQAN'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local j=bF[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(D(j[1]),f,444,26,5)for d=1,2 do b.btn(8,630+(d-1)*66,464,60,D(j[d+1][1]),function()Q.answer(d)end)end
return
end
bH.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local t=A(a.job.t-(a.road or 0));b.text(16,f,t>=0 and e('¿‘TfNIB')..(t>=60 and z(t/60)..e('  ')or'')..t%60 ..e('Ëo*”')or e('¿‘Ì NFo”f')..-t,414,18);f=f+22 end
local az=a.path[a.i+1]local m={}if F.W(az)then m[#m+1]=e('')elseif F.T(az)==3 then m[#m+1]=e('')end
if F.B(az)==1 then m[#m+1]=e('')end
if aj.roadClass(az)>0 then m[#m+1]=e('')else m[#m+1]=e('')end
local i=F.S(az);if i and not F.Cities()[i].ghost then m[#m+1]=F.title(F.Cities()[i])end
if f<534 then b.text(16,f,e('¿: ')..aK.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,e('ı: ')..table.concat(m,', ')..'.',414,18)end
local ah=a.m=='foot'and{{'–®'},{'–ë'}}or{{'˙'},{'–ë'},{'–¢'}}local d0=a.m=='foot'and{1,2}or{3,1,2}local u=#d0==2 and 230 or 152
for t,d in ipairs(d0)do
local c=8+(t-1)*(u+4);local aN,j,aR=Q.plan(a,d)
b.card(c,556,u,78,function()Q.go(d)end)b.bold(c+4,561,D(ah[d]),u-8,20,true)b.text(c+4,587,(aN>=60 and z(aN/60)..e('  ')or'')..(aN%60>0 and aN%60 ..e(' ')or'')..e(',  ')..j,u-8,15,true)b.text(c+4,608,aR>0 and e(' ')..aR..'%'or e(' '),u-8,15,true)
end
local ec=q and 113 or 152;local ca={{e('¿'),Q.rest},{e('¯'),Q.night}}if q then ca[3]={q.kind=='car'and q.fuel<aj.tank(q)and e('–ë')or e('–†'),Q.fuel}end
ca[#ca+1]={q and e('ı¡')or e('˝ '),Q.onward}
for d,n in ipairs(ca)do b.btn(8+(d-1)*(ec+4),640,ec,52,n[1],n[2])end
local v=Q.town(a)if a.ask then
if f<534 then b.text(16,f,e('¿H= X’f')..D(cP[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,e('ı«IKÀ„ ')..b.dollars(a.ask.pay),function()P.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,v and e('˙DQ=f')..F.title(F.Cities()[v])or a.m=='ride'and e('–ëH÷o ÃIA')or e('˜Ò”I*”'),Q.stop)end
end,
[60]=function(bE,b,z,ab,cz)
return function(d,I,t)local y,e0,g=bE[d],611+z(ab()/7)*4+t,0
local function av(C)g=g+1;return cz(I*53+d*7+g,e0,C)end
local cE,ao=y[2][av(#y[2])],y[3][av(#y[3])]
if cE==5 then ao={3+av(2)}end
local r,ax={},{}local function au(o)local aH=o==1 and y[4]or y[5]for T=1,12 do local s=aH[av(#aH)];if(not ax[s]or s=='empty'and av(3)==1)and not(s=='garage'and b.year<1905)and not(cE==5 and(s=='garage'or s=='bath'or s=='shop'))then ax[s]=true;return s end end
for T,s in ipairs(aH)do if not ax[s]and not(s=='garage'and b.year<1905)then ax[s]=true;return s end end
return'empty'end
for o,a in ipairs(ao)do r[o]={};for x=1,a do r[o][x]='empty'end end
local e5=ao[1]>(ao[2]or 0)and 1 or av(2)local c1=e5==1 and 1 or ao[1];r[1][c1]='hall'
local Y=#ao==1 and 1 or#ao==2 and 2 or 1+av(2)local bs=Y==1 and(c1==1 and ao[1]or 1)or av(ao[Y]);r[Y][bs]='bed';ax.bed=d<4
local dY=d==2 and cE~=5 and{'shop','kitchen'}or{'kitchen','living'}for o,aJ in ipairs(r)do for x,s in ipairs(aJ)do if s=='empty'then
local C=dY[1];if C and(o==1 or#ao==1)and not ax[C]then r[o][x]=C;ax[C]=true;table.remove(dY,1)else r[o][x]=au(o)end
end end end
local aX={}for o=1,#ao-1 do local a=av(ao[o+1]);aX[o]={a};if ao[o+1]>=3 and d>=3 then aX[o][2]=(a+1+av(ao[o+1]-2)-1)%ao[o+1]+1;if aX[o][2]==a then aX[o][2]=nil end end end
local aw={};if b.year>=1905 and av(3)>1 then aw.power=1 end;if av(2)==1 then aw.garden=1 end
return{tp=cE,r=r,st=aX,door=c1,up=aw,cond=3+av(3)+d,rentRate=av(90),dog=d>=2 and av(5-d)==1 or nil,n=t}end
end,
[61]=function(P,bf,e,G,b,F,ab)
return function(d,t)local I,k,w=F.S(b.hero),b.person,G.get()
if not I or d>F.Cities()[I].class+1 then b.err=e('–¢@^V ÃIN.');return false end
if w.h and not w.h.over then b.screen='burgle';return false end
if not bf.can(20,150)then return false end
return P.tx(function()w=G.get();w.last=ab();w.jobs=w.jobs+1;k.energy=k.energy-20
return b.Hands.gig('lock',{id='burgle',c=I,k=d,n=t or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[62]=function(bE,cc,e,G,D,b,F,bM)
return function()local I,d=F.S(b.hero),G.look or 1
local v=I and F.Cities()[I]if not v or v.ghost then b.screen='map';return end
b.header(D(bE[d][1]),e('ƒLMC^„@SE∆2,5Ù'))
local f=72
for t=1,3 do
local n=G.plan(d,I,t);local cJ=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()G.burgle(d,t)end)local ao={};for o,aJ in ipairs(n.r)do ao[o]=#aJ end
cc.facade(30,f+128,ao,cJ)b.bold(150,f+12,D(({{'¯ '},{'–ó '},{'ı›u˘CŸ˘'}})[t]),310,21)
b.text(150,f+44,e(' ')..bM(n.r)..e(' ¬∑ —ç ')..#n.r..(cJ and''or e('„W‘+ABDU')),310,17)local i=n.dog and e('ıEiCpÌRpˆ ˚–ìO—Ñ¸G–úpÌÁ.')or D(({
n.up.power and{'˜N‹= O]G¯BÈ…ToNBV ¡T.'}or{'¿ELj ÃI~∆G–≠u^« ZA”=.'},
{'¿JuWÓJFwo‹VQG¿JuPt“‹ViM.'},n.up.garden and{'˜ sˇUFQEEj Èu.'}or{'¯BÒA[p◊E˚˙De]Ftu¸G¯p◊EÍ].'}})[t])
b.wrapAt(i,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,e('˝^BUˆ= TˆR+Sˆ.'),448,17)b.btn(8,614,464,60,e('¿'),b.go('street'))end
end,
[63]=function(P,e,G,b,bM,E,bW,A)
return function(d,I,a3,t)return P.tx(function()
local n=G.plan(d,I,t or 1)local l={k=d,c=I,b=n,at=n.door,up=0,noise=0,wake=52-d*5+(a3 or 1)*7,left=8+A(bM(n.r)*1.75),got=0,n=0,seen={}}for x=1,bM(n.r)do if bW(l,x)=='bed'and not l.bed then l.bed=x end end
l.own,l.goal=l.bed,l.bed
if n.dog then repeat l.dog=E(bM(n.r))until l.dog~=l.at and l.dog~=l.bed end
l.note=e('–ójÈrJ=G€P*zÊG˜ﬁdq¡-w&Û')G.get().h=l;b.screen='burgle';return true
end)end
end,
[64]=function(e,G,H,U)
return function(l,a1)l.left,l.n=l.left-1,l.n+1
if a1>0 then l.noise=U(100,l.noise+a1)else l.noise=H(0,l.noise-14)end
if l.up<2 then
if l.noise>=l.wake then l.up=2;l.calm=0;l.goal=l.at;l.say=e('Ï¡=WNG–•o ¡Î.')
else l.up=l.noise>=l.wake*0.6 and 1 or 0 end
else
if a1>=6 then l.goal=l.at;l.calm=0 end
if l.own~=l.goal then l.own=G.onward(l.own,l.goal,l)else l.calm=(l.calm or 0)+1;if l.calm>=2 then l.goal=l.bed;if l.own==l.bed then l.up=0;l.noise=U(l.noise,12);l.say=e('–•o ¡G¿≈oPÔŸFA¡ D.')end end end
end
if l.up==2 and l.own==l.at then l.met=true;l.say=e('˝ÒIXÂdFAjB‘NZBd y.')elseif l.left<=0 then l.met=true;l.own=l.at;l.up=2;l.say=e('–†dSG–•oPSP÷—ÑFB”P.')end
end
end,
[65]=function(P,e,G,b,bh,E,bV,bW,H,a2,dh,dj,cD)
return function(x)local l=G.get().h
if bh(l)or not bV(l,l.at,x)then return false end
return P.tx(function()
local o,p=a2(l,l.at),a2(l,x)local a1=H(2,9+E(5)-dh()+(o~=p and 4 or 0))l.note,l.say=(o~=p and e('–õ√&˘BzÔB∆NhDUG€ Ãf')or e('€*LŸf'))..b.lower(dj(bW(l,x)))..'.',nil;l.at=x
if l.dog==x then
l.dog=nil;local k=b.person
if(k.rations or 0)>0 then k.rations=k.rations-1;l.note=e('ı“tXCXÂpIB‡sG–ìO—ÑPP +qXÒÔ=.')else a1=a1+22;l.note=e('ı“tXCXÂpIB‡sG–ìO—Ñ‹ÔG–ï@RœEPdRC.')end
end
cD(l,a1);return true
end)end
end,
[66]=function(P,e,dy,G,D,b,bh,E,bW,H,dh,A,cD)
return function(cm)local l=G.get().h
if bh(l)then return false end
if l.seen[l.at]then b.err=e('–óÃIƒﬂC¡ yJ.');return false end
return P.tx(function()local x=l.at;local g=dy[bW(l,x)]or dy.empty;l.seen[x]=true;l.say=nil
local q=H(1,A(g[1]*(0.5+l.k*0.5)*(40+E(80))/100*(cm and 0.8 or 1)))if E(8)==1 then l.note=e('–óÃIDFÁEKV˘BÔ‡.')else l.got=l.got+q;l.note=e('¯: ')..D(g[1+E(2)])..', '..b.dollars(q)..'.'end
local a1=H(cm and 14 or 4,(cm and 30 or 11)+(x==l.own and 6 or 0)+E(5)-dh())cD(l,a1);if not cm and not l.met then cD(l,1)end
return true
end)end
end,
[67]=function(P,e,G,S,b,bh,a0,H,a2)
return function()local l=G.get().h;if bh(l)then return false end
local o=a2(l,l.at)if l.at~=l.b.door and o>1 then b.err=e('˙ˆB…ƒ:WDMÃI∆Lƒh—ç.');return false end
return P.tx(function()
l.say=nil
if l.at==l.b.door then a0(l);l.note=e('˝ÒIsÂBByGı‘M&Û');return true end
local aq=S.hit((S.run(58)))if aq then l.note=e('–†jBÔ‡FÀD*oPd T H].')
else b.person.health=H(5,b.person.health-6);l.note=e('˜FTFG–òUﬁ“^rG˜N sAÍC‘+.')end
a0(l,not aq);return true
end)end
end,
[68]=function(P,cL,bf,e,G,S,b,af,E,z,a0,H,ab,a2)
return function(m)local l,k,w=G.get().h,b.person,G.get()if not l or l.over or not l.met then return false end
P.tx(function()local r=E(100);l.say=nil
if m==1 then
if r<=S.run(a2(l,l.at)==1 and 72 or 52)then l.note=e('ÏiF⁄eFCS¡ÎG–£Ÿ.');a0(l,E(2)==1)
else l.got=z(l.got/2);k.health=H(5,k.health-12);l.note=e('¿ÂÔA È∆Í]FKVoByA·JdI›Û');a0(l,true)end
elseif m==2 then
if r<=S.sneak(52)and l.left>0 then
l.met,l.calm,l.goal,l.noise=nil,2,l.bed,H(0,l.noise-30)local t=G.near(l,l.at);l.own=l.at==l.bed and t[E(#t)]or G.onward(l.at,l.bed,l)l.note=e('–•orDW jKP@  XPdFÔqK¡›WÛ')
else l.note=e('–ò-Bi“iÚ AKG–•oPŸEK‰Z P.');l.got=0;a0(l,true)end
else
bf.warm(l.c,15)if r<=8+l.k*2 then
w.kills=w.kills+1;w.ghost=ab()+10+E(20);bf.name(6);k.stress=af(k.stress+35,0,100);k.mood=af((k.mood or 60)-30,0,100);bf.warm(l.c,25)
l.note=e('–õjBJBAKd‡G–•o J“Gı@Nhs‡J.');a0(l,true)cL.openCase(l.c,e('–£'),150,60,5);l.case=true
elseif r<=50+bf.nerve(k)+bf.armed()then l.note=e('˛eTPP“tXG€WZFÒIŸÛ');a0(l,true)
else k.health=H(5,k.health-20);l.got=0;l.note=e('–£ oBÓJ‘I≈¡qKŒC≈G˜ÁˆFﬁN.');a0(l,true)end
end
return true
end)end
end,
[69]=function(P,bE,cc,M,e,G,D,b,bh,U,eY,a2,dj,A)
return function()local w=G.get();local l=w.h
if not l then b.screen='street';return end
if not l.b then local d,a=l.k,l.c;G.enter(d,a,1);l=G.get().h end
if b.Rules.gate('burgle')then return end
b.header(e('–ß '),D(bE[l.k][1])..(l.over and''or e('„@EONB~V ')..l.left))local aC=eY(l)
if b.dry then return end
local r,T,aB,d2,ar=cc.layout(l.b)local aP=b.oy;b.oy=0
M.show(aC)if not bh(l)then for T,x in ipairs(G.near(l,l.at))do
local o,a=a2(l,x);local c,f,i=ar+(a-1)*aB,cc.BASE-o*d2,dj(r[o][a])local t=l.seen[x]and 13 or 15
b.cut(c+4,f+4,aB-7,20);b.box(c+4,f+4,aB-7,20);b.text(c+5,f+6,i,aB-9,t,true)
b.hit(c,f,aB,d2,function()G.step(x)end,i)end end
b.oy=aP
b.bar(408,l.up==2 and e('–• ¡')or l.up==1 and e('ıeN=')or e('–®'),U(100,A(l.noise/l.wake*100)),100)b.bold(16,438,e('ı : ')..b.dollars(l.got),400,20)
if not l.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((l.say and l.say..' 'or'')..l.note,468,444,22,3)+4
if l.over then
b.wrap(l.case and e('ıdﬂJG–ßL’“AW.')or e('–£HP‹NC[” ˚√Œ¸G–≠wƒ.'),f,444,22)
b.btn(8,610,464,68,e('–£  '),function()P.tx(function()G.get().h=nil end);b.screen='street'end)elseif l.met then
for d,y in ipairs({{'–ë'},{'˜'},{'˝'}})do b.btn(8+(d-1)*156,556,152,72,D(y),function()G.awake(d)end)end
else
local aL=l.seen[l.at]b.btn(8,546,228,60,aL and e('˙')or e('˙ '),function()G.search()end)b.btn(244,546,228,60,aL and e('˙')or e('˙»DH'),function()G.search(true)end)
b.btn(8,614,228,60,e('–ó'),G.still)b.btn(244,614,228,60,l.at==l.b.door and e('–£  ')or a2(l,l.at)==1 and e('€’A È]')or e('€~:*zÊ'),G.out)
end
end
end,
[70]=function(dv,dw,b,V,E,z)
return function(a,bb)local u,l,t=bb==1 and 5 or 6,bb==3 and 6 or 5,bb==1 and 3 or 4
local aU
for fd=1,60 do
if fd%4==0 then b.pause(3)end
local ax,aH,aA={},{},0
for T=1,t do
local aa
for T=1,12 do
local N=E(u*l)if not ax[N]then
local k,aI,cH={N},{[N]=true},4+E(5)while#k<cH do
local J={}for y=1,4 do local c,f=(N-1)%u+dv[y],z((N-1)/u)+dw[y];local L=1+c+f*u
if c>=0 and c<u and f>=0 and f<l and not ax[L]and not aI[L]then
local dd=0;for j=1,4 do local m,n=c+dv[j],f+dw[j];if m>=0 and m<u and n>=0 and n<l and aI[1+m+n*u]then dd=dd+1 end end
if dd==1 then J[#J+1]=L end
end end
if#J==0 then break end
N=J[E(#J)];aI[N]=true;k[#k+1]=N
end
local m,n=k[1],k[#k]if#k>=4 and V((m-1)%u-(n-1)%u)+V(z((m-1)/u)-z((n-1)/u))>=2 then aa=k;break end
end
end
if not aa then break end
for T,x in ipairs(aa)do ax[x]=true end
aH[#aH+1]=aa;aA=aA+#aa-1
end
if#aH==t and(not aU or aA>aU.all)then aU={list=aH,used=ax,all=aA};if aA>=t*4.6 then break end end
end
if not aU then aU={list={{1,2,3,4},{u+1,u+2,u+3,u+4},{2*u+1,2*u+2,2*u+3,2*u+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=u,l,{},{},{},0
for d,k in ipairs(aU.list)do a.p[d]={k[1],k[#k]};a.l[d]={}end
for x=1,u*l do if not aU.used[x]and E(5)<=2 and#aU.list==t then a.b[#a.b+1]=x end end
a.m=aU.all+7-bb;a.look=E(99999);a.sol=aU.list
end
end,
[71]=function(ac,e,b,V,O,z,bV,H,bx)
return function(a,x)local d,d6=bx(a,x)
local N=a.at
local _=N and a.l[N]if _ and#_>0 and x~=_[#_]and(not d or d==N and d6 and _[1]~=x)and not bV(a,N)then
local m=_[#_];local c,f,B,q=(m-1)%a.w,z((m-1)/a.w),(x-1)%a.w,z((x-1)/a.w)if c~=B and f~=q then b.err=e('¿H~ ¡“ÁE:PÒF& ZAÈ.');return end
local t=H(V(B-c),V(q-f));local a7,a8=(B>c and 1 or B<c and-1 or 0),(q>f and 1 or q<f and-1 or 0)for i=1,t do local L=1+c+a7*i+(f+a8*i)*a.w;local J,j=bx(a,L);if J and not(L==x and J==N and j)then b.err=e('–¢j s«G¿H~B…YŒ TQ=.');return end end
if t>ac.wire.left(a)then b.err=e('¿H~P›QCuZ=G˜&MCŸÛ');return end
for i=1,t do _[#_+1]=1+c+a7*i+(f+a8*i)*a.w end
if bV(a,N)then
a.at=nil
local aA=true;for g=1,#a.p do aA=aA and bV(a,g)end
if aA then O(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e('–©¡ ≈Z&^fiMFuMq≈M=G–òRNFA—çwÙD.'))end
end
return
end
if not d or d==0 then b.err=not N and e('˜[JB[MC∆zi ZA+OMS.')or e('˜ˆB‰~RCX”.');return end
local bk=a.l[d]if d6 then
if#bk==1 and bk[1]==x then a.l[d]={};a.at=nil;return end
if#bk>1 then a.cut=a.cut+1 end
a.l[d]={x};a.at=d
else for g,L in ipairs(bk)do if L==x then if g<#bk then for s=#bk,g+1,-1 do bk[s]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then O(0,e('˛QÌB y’G–•o s¡WFY.'))end
end
end,
[72]=function(h,Z,X)
return function(d,c,f)if d==1 then
h.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});h.box(c-5,f+8,10,9);h.path({c-5,f+12,c+5,f+12});h.ball(c,f-4,13,2)elseif d==2 then
h.ball(c,f+14,3,1);h.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif d==3 then
h.ball(c,f-3,3,1);for g=0,2 do local m=g*2.094+0.4;h.shape(h.oval(c+Z(m)*8,f-3+X(m)*8,6,5,8),4)end;h.ball(c,f-3,15,2);h.solid(c-9,f+13,18,4)else
h.ball(c-5,f-1,7,4);h.solid(c+6,f-7,8,3);h.ball(c+10,f+4,3,1);h.box(c-16,f-13,32,27)
end
end
end,
[73]=function(b,V,H,U)
return function(d,aD,be,aS,bC)local bQ=be==bC;local m,n=U(aD,aS),U(be,bC);local t=H(V(aD-aS),V(be-bC))if d==1 then if bQ then b.ink(m,n-3,t,7)else b.ink(m-3,n,7,t)end
elseif d==2 then if bQ then b.ink(m,n-5,t,3);b.ink(m,n+3,t,3)else b.ink(m-5,n,3,t);b.ink(m+3,n,3,t)end
elseif d==3 then for g=0,t-8,14 do if bQ then b.ink(m+g,n-4,9,9)else b.ink(m-4,n+g,9,9)end end
else if bQ then b.ink(m,n-1,t,3)else b.ink(m-1,n,3,t)end;for g=4,t-4,14 do if bQ then b.ink(m+g,n-6,3,13)else b.ink(m-6,n+g,13,3)end end end
end
end,
[74]=function(ac,e,h,b,K,eD,O,z,eL,bx,fe)
return function(a,f)local i,ar,b7=eL(a)local an=ac.wire.left(a)b.text(16,70,e('¿H~B›QFf')..an..e('„ y’V ')..a.cut,410,19)local function N(x)return ar+((x-1)%a.w+0.5)*i,b7+(z((x-1)/a.w)+0.5)*i end
h.show('wire'..a.look,8,116,471,548,function()for d,k in ipairs(a.p)do for j=1,2 do
local c,s=N(k[j]);local r=i/2-8
if j==1 then eD(d,c,s)else h.solid(c-4,s-16,8,5);h.solid(c-4,s+12,8,5);h.shape({c-9,s-11,c+9,s-11,c+9,s+12,c-9,s+12},2)end
h.box(c-r,s-r,r*2,r*2);h.box(c-r-3,s-r-3,r*2+6,r*2+6)
end end
for T,x in ipairs(a.b)do local c,s=N(x);local r=i/2-5
for g=0,2 do h.path({c-r,s-r+12+g*(r*0.6),c+r*0.2,s-r+9+g*(r*0.6),c+r,s-r+13+g*(r*0.6)})end
h.shape({c-r,s-r,c+r,s-r,c+r,s+r,c-r,s+r},4)end
for x=1,a.w*a.h do local c,s=N(x);h.ball(c,s,3,1)end
for j=0,3 do h.ball(j%2==0 and ar-4 or ar+i*a.w+4,j<2 and b7-4 or b7+i*a.h+4,4,2)end
h.box(ar-10,b7-10,i*a.w+20,i*a.h+20);h.box(ar-13,b7-13,i*a.w+26,i*a.h+26)end)b.oy=b.oy or 0;local J=b.oy;b.oy=0
for d,_ in ipairs(a.l)do
for g=2,#_ do local aD,b8=N(_[g-1]);local aS,b9=N(_[g]);local r=i/2-5
local T,eF=bx(a,_[g-1]);local T,eG=bx(a,_[g]);local a7,a8=(aS>aD and 1 or aS<aD and-1 or 0),(b9>b8 and 1 or b9<b8 and-1 or 0)if eF then aD,b8=aD+a7*r,b8+a8*r end;if eG then aS,b9=aS-a7*r,b9-a8*r end
fe(d,aD,b8,aS,b9)end
for g,L in ipairs(_)do local T,j=bx(a,L);if not j then local c,s=N(L);local ba=a.at==d and g==#_;local r=ba and 11 or 6;b.ink(c-r,s-r,r*2+1,r*2+1);if ba then b.cut(c-6,s-6,13,13)end end end
end
for d,k in ipairs(a.p)do for j=1,2 do local c,s=N(k[j]);local r=i/2-8
b.cut(c+r-19,s-r+1,18,20);b.bold(c+r-20,s-r+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==k[j]then for g=4,6 do b.box(c-r-g,s-r-g,(r+g)*2,(r+g)*2)end end
end end
for x=1,a.w*a.h do local c,s=N(x);b.hit(c-i/2,s-i/2,i,i,K(function()ac.wire.tap(a,x)end),'nail '..x)end
b.oy=J
b.wrap(a.at and e('ı+MC‰~ ')..a.at..e('›*C“t C^H.')or e('¯MC∆ziq+MC‰~›*+OMSˆW“t C^H.'),534,444,23,2)
b.btn(8,594,464,58,e('¿»≈⁄EDL'),K(function()a.quit=1;O(0,e('˜N*H¡@≈G€rLÚDtÀ.'))end))end
end,
[75]=function(ac,e,b,aG,O)
return function(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and e('–≠BCX≈U.')or e('–≠BCQ”.');return end
local eI=ac.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not eI and aG(a,a.last==d and e('–¢BCÌBOBKG˛YÃEzÔEAKÒÔ‘IÈ^.')or e('˜‘+‹TG˛YÃEL‘Z.'))then return end
a.free=nil;a.last=d
local an=0;for g=1,5 do an=an+a.n[g]end
if an>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
O(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e('˛YÃEDJET H]G˜HCœEÕ&@Q.')or e('–ïNG˜œÌZNFTWyTFXO OÍ.'))
end
end,
[76]=function(h,b,Z,ad,X,dp)
return function(a)local de,aw,b4=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local ev,a_=128,372
local function N(m,c,f)return ev+c*Z(m)-f*X(m),a_+c*X(m)+f*Z(m)end
local br=b4-(aw and 0.075 or 0)
local function a4(...)local g,J={...},{};for d=1,#g,2 do J[d],J[d+1]=N(br,g[d],g[d+1])end;return J end
local function w(au,...)h.shape(a4(...),au)end
local function ap(c,f,r,au,n)local m,y=N(br,c,f);h.ball(m,y,r,au,n)end
local r=de and 37 or 34
local function bG(c,f)return N(b4,c,f)end
if a.put==1 then for T,g in ipairs({{46,0},{-46,0}})do local c,f=bG(g[1],g[2]-9);h.shape(h.soft({c-13,f+9,c-10,f-8,c+4,f-12,c+13,f-3,c+13,f+9},1),3)end end
if aw then
local c,f=bG(150,0);local T,v=N(br,150,de and-42 or-26)h.solid(c-18,v,36,5);local l=f-v-12
for d=0,1 do local m,n=v+5+l*d/2,v+5+l*(d+1)/2;h.path({c-14,m,c+14,n});h.path({c+14,m,c-14,n});h.path({c-11,m,c+17,n});h.path({c+11,m,c-17,n})end
h.solid(c-22,f-8,44,8)if a.put==2 then h.box(c-40,f,80,9)end
local m,n=N(br,210,-r);h.ball(m,n,5,1);h.ball(m,n,15,2)
local B,q=bG(304,0);dp(B,q-r,r)elseif a.put==2 then local c,f=bG(150,0);h.box(c-40,f-2,80,9)end
local d4=a.where==2 and 6 or 0
do local c,f=N(br,0,-r+d4);dp(c,f,r)end
if not aw then local c,f=N(br,210,-r+d4);dp(c,f,r,true)end
local function ch(c,bq,bK)local k={};for d=0,12 do local j=ad+d*ad/12;k[#k+1]=c+Z(j)*bq;k[#k+1]=bK+X(j)*bq end;return a4(table.unpack(k))end
if de then
h.shape(ch(0,50,-38),4);h.shape(ch(210,50,-38),4);w(1,44,-34,166,-34,166,-27,44,-27)ap(250,-98,12,2);ap(250,-98,5,1);w(1,244,-86,250,-86,250,-60,244,-60)w(3,-24,-92,-24,-126,24,-126,24,-92);w(3,34,-92,34,-126,84,-126,90,-92)h.path(a4(29,-130,29,-40));h.path(a4(94,-86,94,-40));w(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do h.path(a4(124+d*13,-82,124+d*13,-52))end
w(1,232,-96,240,-96,240,-40,232,-40)w(1,-44,-140,104,-140,108,-132,-44,-132)w(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
h.shape(ch(0,42,-26),2);h.shape(ch(210,42,-26),2)
ap(256,-56,8,2,9);w(1,-66,-62,-58,-62,-58,-50,-66,-50)w(1,236,-36,270,-36,270,-27,236,-27);w(1,-74,-36,-44,-36,-44,-27,-74,-27)w(3,12,-82,30,-112,72,-112,72,-82);w(3,79,-82,79,-112,116,-112,150,-82)h.path(a4(76,-116,76,-30));h.path(a4(154,-78,150,-30));w(1,84,-70,100,-70,100,-66,84,-66);w(1,12,-70,28,-70,28,-66,12,-66)
h.path(a4(-60,-58,250,-56))w(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local dF,dG=N(b4,-124,0)for j=0,3 do h.path({8,dG+j+(8-dF)*b4,471,dG+j+(471-dF)*b4})end
if a.where==1 then local c,f=bG(318,0);h.solid(c-3,f-62,5,62);h.shape({c-22,f-62,c,f-100,c+22,f-62},2);h.shape({c-9,f-68,c+9,f-68,c+9,f-80},1)
elseif a.where==2 then for d,g in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do h.ball(g[1],g[2],g[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local c,f=20+d*31,146+d*47%90;h.path({c,f,c-7,f+16})end
else for d=0,3 do h.solid(40+d*120,396,56,5)end end
for d=0,2 do local c=28+d*170;local f=158+d*47%30;h.path({c,f,c+10,f-8,c+20,f})end
h.hill(150,340,130,70);h.hill(370,340,150,96)end
end,
[77]=function(ac,h,bq,b,R,ak,K,Z,ad,A,X)
return function(a)h.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then h.ball(R,ak,20,2)else h.ball(R,ak,20,3)end
for d=0,4 do local m=(d+0.5)*2*ad/5-ad/2;h.ball(R+Z(m)*82,ak+X(m)*82,11,1)end
h.ball(R,ak,100,2);h.ball(R,ak,106,2);h.ball(R,ak,121,1);h.ball(R,ak,124,2)if a.st==2 then h.ball(R,ak+6,bq+8,1,bq-2)else h.ball(R,ak,bq,1)end
local k={};for d=0,24 do local m=ad+d*ad/24;k[#k+1]=R+Z(m)*168;k[#k+1]=ak+16+X(m)*160 end
h.path(k);for j=1,2 do local g={};for d=1,#k,2 do g[d],g[d+1]=k[d],k[d+1]-j end;h.path(g)end;h.mark(k)h.path({8,ak+16,R-168,ak+16});h.path({R+168,ak+16,471,ak+16});h.lines(8,150,463,9,4)for j=0,3 do h.path({8,(a.st==2 and 422 or 427)+j,471,(a.st==2 and 422 or 427)+j})end
end)local function bT(c,f,r)local k={};for j=0,6 do k[#k+1]=A(c+Z(j*ad/3)*r);k[#k+1]=A(f+X(j*ad/3)*r)end;b.g:polyline(k)end
for d=1,5 do
local m=(d-1)*2*ad/5-ad/2;local c,s=A(R+Z(m)*58),A(ak+X(m)*58)local t=a.n[d]if a.st==2 and t==0 then b.ink(c-4,s-4,9,9);bT(c,s,10)
elseif a.st==4 and t==0 then for r=1,18 do bT(c,s,r)end
else
bT(c,s,19);bT(c,s,18)if a.st==2 then b.bold(c-18,s-12,tostring(t),36,22,true)else b.ink(c-3,s-3,7,7)end
if a.last and(a.free or ac.wheel.across(a,d))then for r=23,26 do bT(c,s,r)end end
end
b.hit(c-32,s-32,64,64,K(function()ac.wheel.nut(a,d)end),'nut '..d)
end
end
end,
[78]=function(ac,e,el,h,cR,D,b,K,ez,e1)
return function(a,f)if not a.st then ac.wheel.new(a,2)end
for d,v in ipairs(cR)do local c=8+(d-1)*106
if d==a.st then b.bold(c,68,d..'. '..D(v),106,16);b.line(c,90,c+92,90);b.line(c,91,c+92,91);b.line(c,92,c+92,92)else b.text(c,68,d..'. '..D(v),106,16)end end
local J=b.oy;b.oy=0
if a.st==1 or a.st==3 then h.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()e1(a)end)else ez(a)end
b.oy=J
local j=e('˙: ')..a.err..e('  4')if a.st==1 then
local as=b.wrap(D(el[a.where][1]),402,444,24,3)
b.bold(16,as+4,e('–ßwKÊM?'),440,20)for d,v in ipairs({e('˛jAK›Y¡'),e('˝‘Àr@^O'),e('¯œFA DM')})do b.btn(8,490+(d-1)*56,464,50,v,K(function()ac.wheel.prop(a,d)end))end
elseif a.st==3 then
b.wrap(e('–ìA«FoB∆^OGÏd]CYÃE¡ ^.'),406,444,24,2)b.text(16,462,j,440,18)b.btn(8,500,464,62,e('¿·÷sd]'),K(function()ac.wheel.lift(a)end))
else
b.bold(16,424,j,440,19)local as=452;if a.msg then as=b.wrap(a.msg,as,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and e('–údETÔG˜dËÊﬁ«Iˆˆ‹À.'))or(not a.last and(a.st==2 and e('˙≈ CG–ßpE—çwÁEKeV ·J‘G¯MC ˆ.')or e('–¢LIs≈MCTˆ*EOG¯MC ˆ.')))
or e('˜+ˆˇÙL’ ~Ôf~ŒCy+U.'),as,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and e('˛ÔŸfLMCˆˆ')or a.oil>0 and e('˛”IdB¬∑ ~o O')or e('–údEuZ‘'),K(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=e('¿ÈB…Ô]:R»Êﬁ ˆ.')end end))end
end
end
end}