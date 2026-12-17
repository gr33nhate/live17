return{[1]=function(J,M,bW,dm,a4,c,D,y,a,C,dK,B,dd)
return function()local o=M.gig
if not o then a.screen='band';return end
if not o.done and a.Rules.gate('gig')then return end
if not o.done then D.effect(1)end
a.header(C.title(C.Cities()[o.c])..', '..a.lower(y(a4[o.k][1])),c(' ')..o.n..(o.done and''or c(' ¬∑  ')..o.i..c('  5')))
dd(70,o)if a.dry then return end
if o.done then
a.bold(16,290,o.gr>0.75 and c('¯C&Ûf')or o.gr>0.5 and c('–•ePL')or o.gr>0.3 and c('˙')or c('¿'),448,28,true)local f=a.wrap((o.say or'')..' '..c('ı  ')..a.dollars(o.got)..c('G–ò∆dDIÂeC')..(o.up>=0 and'+'or'')..o.up..c(',  ')..B(M.pop[o.c]or 0)..'.',340,444,28)
if o.tour then a.wrap(c('¿⁄IeU BXƒ‘’À]DHÚJrG¿s[')..a.dollars(o.tour)..c('FEf UpM’Ù'),f+8,444,28)end
a.btn(8,600,464,70,c('–ó '),function()J.tx(function()M.gig=nil end);a.screen='band'end)
return
end
a.bar(278,c('–ó'),o.hall,100);a.bar(304,c('˜ '),o.air,100)a.Rules.mark('gig',440,332)a.wrap(o.say or c('‰+y‘¡G¿⁄IZHFAC….'),332,414,20,2)
a.wrap(y(bW[o.q[o.i]][1]),378,444,23,2)local d_=o.i<5 and bW[o.q[o.i+1]][2]if d_ then a.text(16,428,c('–ê‘ZFKFq&⁄]')..a.lower(y(dm[d_]))..'.',448,16)end
for e,A in ipairs(dm)do
local eL=e==5 and dK()and'¬´'..dK().t..'¬ª'or y(A);local f=452+(e-1)*46
local m,dx,cu=D.effect(e)a.card(8,f,464,43,function()D.number(e)end)if cu then a.ink(16,f+15,12,12)end
a.bold(36,f+10,eL,236,18)a.text(272,f+11,e==5 and o.big and c(' ')or c(' ')..(m>=0 and'+'or'')..m..c(',  ')..(dx>0 and'+'or'')..dx,190,16)
end
end
end,
[2]=function(M,c,D,cE,bi,y,a,dd)
return function()a.header(c('–ú'),c('¡   —Ñ'))M.pick=M.pick or{n=1,s=1}dd(72)local f=a.wrap(c('¿yOFV˘F√˘LÔ XZ eCÓDE+=FK—çZ SiMze]s „CeUFs HCG–†& H»≈wQRd.'),278,444,24)+8
local az=bi[M.pick.s]a.btn(8,f,464,60,c('¯: ')..y(cE[M.pick.n])..' ‚Ä∫',function()M.pick.n=M.pick.n%#cE+1 end)a.btn(8,f+68,464,60,c('–ò: ')..a.lower(y(az[1]))..' ‚Ä∫',function()repeat M.pick.s=M.pick.s%#bi+1 until a.year>=bi[M.pick.s][2]and a.year<=bi[M.pick.s][3]end)
a.btn(8,f+136,464,70,c('ı  '),function()D.start(y(cE[M.pick.n]),M.pick.s);M.pick=nil end)a.bottom(a.back)end
end,
[3]=function(M,a4,D,_,C,T,B)
return function(z)local ac={}for e,u in ipairs(C.Cities())do if e~=z and not u.ghost then
local n;for U,df in ipairs(_.listTickets(z,e))do if df.seats>0 and(not n or df.fare<n.fare)then n=df end end
if n then
local eB=not M.last[e]or T()-M.last[e]>=28
local b9=1;for U,m in ipairs(D.halls(e))do if(M.pop[e]or 0)>=a4[m][6]then b9=m end end
ac[#ac+1]={c=e,tk=n,cost=B(n.fare*(1+#M.m*0.2)),fresh=eB,gain=B(D.crowd(e,b9)*a4[b9][4]/100/(1+#M.m*0.2))-a4[b9][3]}
end
end end
table.sort(ac,function(l,n)if l.fresh~=n.fresh then return l.fresh end;local d,f=l.gain-l.cost,n.gain-n.cost;if d~=f then return d>f end;return l.c<n.c end)return ac
end
end,
[4]=function(M,dl,a4,dn,ax,c,D,bi,y,a,C,I,T,B,eU,e_,e2)
return function()if not M.on then return e2()end
if M.gig then a.screen='gig';return end
local z,j=C.S(a.hero),a.person
if z and C.Cities()[z].ghost then z=nil end
a.header('¬´'..M.name..'¬ª',D.rank()..c(' ›√˘LU ')..M.n)
a.text(16,78,y(bi[M.st][1])..c(' ›DLDE')..e_()..(#M.m>0 and c(' ¬∑^NdDI')..M.tie or''),448,18)a.bar(106,c('–ò∆dD'),D.fame(),100)a.text(16,132,(M.roy or 0)>0 and c('¿◊DAhdÃM')..a.dollars(M.roy)..c('PW=Rˆ')or c('–ìDH“]⁄INÕ eU B70z'),448,17)
a.tabs({c('˛˘'),c('˝'),c('¿'),c('–ì')})if a.filter==1 then
if not z then a.wrap(c('–óyIKˆM„E˘G˝wLTyIEeﬁ.'),220,444,26)else
local f=a.wrap(c('ı —çZ eCf +ˆMo')..B(M.pop[z]or 0)..c('  100. ')..(M.last[z]and T()-M.last[z]<28 and c('ıiyI=ÿJ]hMsdÙ')or c('ıf yIﬁÿ≈J.')),214,444,24,3)+8
for U,e in ipairs(D.halls(z))do local m=a4[e]a.btn(8,f,464,62,y(m[1])..((M.pop[z]or 0)<m[6]and c(' ¬∑WÏo∆dDI')..m[6]or c(' ¬∑  ')..D.crowd(z,e)..(m[3]>0 and c(' ¬∑  ')..a.dollars(m[3])or'')),function()D.play(e)end);f=f+69 end
a.btn(8,620,464,60,c('–†˘ ¬∑ 2 '),D.rehearse)end
elseif a.filter==2 then
local ac=z and eU(z)or{}if#ac==0 then a.wrap(c('˙ˆB~VUWVG¿ESCÿAZ ~A»oKÙ'),220,444,26)end
local l,n=a.pager(618,#ac,5)for e=l,n do local t=ac[e];local f=208+(e-l)*80
a.card(8,f,464,74,function()D.go(t)end)a.bold(20,f+11,C.title(C.Cities()[t.c]),250,20)a.text(20,f+42,c('+ˆMo')..B(M.pop[t.c]or 0)..(t.fresh and c(' ¬∑^p YE')..a.dollars(I(1,t.gain))or c(' ¬∑W=ÿJ')),300,17)
a.bold(330,f+25,c('–ï»›')..a.dollars(t.cost),130,18)end
elseif a.filter==3 then
for e,i in ipairs(M.songs)do local f=206+(e-1)*37
a.text(16,f+6,'¬´'..i.t..'¬ª, '..y(ax[i.k]),290,18)for h=1,10 do if h<=i.q then a.ink(316+h*14,f+9,10,12)else a.box(316+h*14,f+9,10,12)end end end
if#M.songs==0 then a.wrap(c('¿y@‘ËVG–õCŒEVÃP^~d*N‡AA^~d*J.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,c('¯ ')..a.lower(y(ax[e])),function()D.compose(e)end)end
a.btn(8,582,464,60,c('‰r»◊DÀ ›$60'),D.record)a.text(16,650,c('¿y[qO 3 fG–ë„CœA≈LMÂYUÙ'),448,17)else
local f=206
for e,q in ipairs(M.m)do
a.card(8,f,464,66);a.Face.who(13,f+3,0.54,{name=q.n,cid=q.c or 1,fem=q.f,craftId=dl},q.h>70 and 1 or q.h<30 and 2 or nil)a.bold(80,f+8,q.n,240,19);a.text(80,f+36,y(dn[q.i])..' '..q.s..c(' ¬∑WDH*')..q.h,260,17)a.btn(352,f+10,112,46,c('¿HDTÃ'),function()a.confirm(c('–†fDQÃ?'),q.n..c(' ¡F‡JÕ —çt≈KNTÃ.'),function()D.fire(e)end)end)
f=f+71
end
if z and#M.m<4 then
local ac=D.people(z)a.bold(16,f+2,#ac>0 and c('–ì&UiNIÂ—çZ e:')or c('–ë„CSU yI E=ˆˇŒEy˘.'),448,18);f=f+28
for U,q in ipairs(ac)do if f<620 then
a.card(8,f,464,60);a.Face.who(13,f+2,0.48,{name=q.n,cid=q.c,fem=q.f,craftId=dl})a.bold(80,f+7,q.n,240,19);a.text(80,f+33,y(dn[q.i])..c('FN o')..q.s..c('  100'),260,17)a.btn(352,f+8,112,44,c('¿'),function()D.hire(q)end);f=f+65 end end
elseif not z then a.text(16,f+8,c('–úSU ˇMÂeﬁ.'),448,18)end
end
a.bottom(a.back)end
end,
[5]=function(J,c,D,eh,v,a,C,bz,aM,V,F,E,I,S,bN,aO,bc,T,B,co,aS)
return function(l)
local q,j,z=v.m,a.person,C.S(a.hero)or 1
if not q or q.over then return false end
return J.tx(function()local cq=eh[q.k][2]q.left=q.left-1
if l==5 then q.knife=true;q.fear=q.fear+45;q.rage=q.rage+8+cq//6;q.say=c('–õ’CKJE —Ñ+.')
elseif l==q.cue then
if F(100)<=D.mugOdds()then q.fear=q.fear+30;q.say=({c('˙ qUp~ Ù'),c('˝eAVFAÈ —çtK.'),c('˙ NJ À◊Á.'),c('ı S≈Ó^DG–¢LIÈ Pf.')})[l]
else q.fear=q.fear+10;q.rage=q.rage+10;q.say=c('ıLÿK“Fÿ÷EÍ@d.')end
else q.rage=q.rage+22+cq//5;q.say=({c('˙MhËÈ „EN~Ã.'),c('ıPDÛ≈jFAÈPf &Yƒ.'),c('˙uhP“œDIB◊‡.'),c('ı^Q~Aœ.')})[l]end
q.fear,q.rage=S(100,q.fear),S(100,q.rage)local bH=q.knife and 2 or 1
if q.rage>=100 then
aS(z,8+bH*6)if q.knife and F(100)<=22 then
v.kills=v.kills+1;aO(8);co(j,q.n);aS(z,30);j.stress=V(j.stress+35,0,100);j.mood=V((j.mood or 60)-30,0,100);v.ghost=T()+10+F(20)
local b=aM(z,c('–£'),200,90,25)if a.Past then a.Past.add(c('¯FKC&ePiL∆Û»K√d.'),true)end
return bN(q,true,c('˙ H~ÃWBdG–£J‹„C≈DJG–£Pf ')..a.dollars(q.n)..c('‹ŒEfG–ßfi.')..(b and c(' ı .')or''))
end
aO(-1)if F(100)<=V(40+cq-bc(j)-bz(),10,90)then
local c3=S(j.cash,B(j.cash*0.15)+F(6));j.cash=j.cash-c3;j.health=I(6,j.health-12-E(cq/4));j.stress=V(j.stress+12,0,100)local b=aM(z,c('¿ '),30,7,10)
return bN(q,false,c('˙ ÎJÃ^~ÔiTCÂÏ')..(c3>0 and c('FB…A')..a.dollars(c3)..c(' XM∆C O.')or'.')..(b and c(' ¿&Z Ó D.')or''))
end
j.health=I(6,j.health-5)return bN(q,false,c('˙ &YƒPf ÌD@CAKJWBVG˛R¡ÌJ^ O.')..(aM(z,c('¿ '),30,7,0)and c(' –ßL’ …J ÈW¡‘DU.')or''))
elseif q.fear>=100 then
aS(z,8+bH*8);co(j,q.n);aO(2+bH);j.stress=V(j.stress+6+bH*5,0,100)local b=aM(z,c('–ì¡'),40+q.n,10+bH*9)return bN(q,true,c('˙ &J √R¡^jG˝wB')..a.dollars(q.n)..'. '..(b and c('¯B D‘DU.')or c('–® .')))
elseif q.left<=0 then
aS(z,8);local bT=F(100)<=a.Odds.run(60)local b=not bT and aM(z,c('¿ '),30,7,40)return bN(q,false,c('–ò-BB÷RuQ«I —Ñ+G')..(b and c('–£»≈÷G–ë .')or c('ıiÚœNFuDA«S.')))
end
q.cue,q.v=F(4),F(2)return true
end)end
end,
[6]=function()
return function(g,d,f,i)g.path({d+4*i,f+5*i,d+9*i,f+9*i});g.limb(d-18*i,f+13*i,7*i,d+8*i,f+8*i,6*i,2)
for e=0,3 do g.path({d+(-19+e*12)*i,f-2*i,d+(-14+e*12)*i,f-2*i});g.shape(g.soft({d+(-25+e*12)*i,f-(20+(e%3>0 and 4 or 0))*i,d+(-13+e*12)*i,f-(20+(e%3>0 and 4 or 0))*i,d+(-13+e*12)*i,f+8*i,d+(-25+e*12)*i,f+8*i}),2)end
g.lines(d-16*i,f+24*i,34*i,26*i,3);g.box(d-17*i,f+24*i,35*i,26*i)
g.shape(g.soft({d-27*i,f-20*i,d+25*i,f-20*i,d+25*i,f+18*i,d+14*i,f+27*i,d-14*i,f+27*i,d-27*i,f+18*i},2),2)end
end,
[7]=function(cU,dX)
return function(g,b,dW)if dW and b==1 then
g.ball(393,262,4);g.ball(401,262,4);g.solid(378,268,38,4);g.shape(g.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do g.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
g.shape(g.soft({340,312,430,310,440,322,412,342,366,344},2),3);g.lines(356,344,44,22,3);g.box(354,344,48,22)elseif dW then cU(g,392,300,1.25);for e=0,9 do local l=e*0.6283;g.path({396+math.cos(l)*50,292+math.sin(l)*46,396+math.cos(l)*(60+e%2*8),292+math.sin(l)*(56+e%2*8)})end
elseif b==1 then dX(g,366,296,1);dX(g,428,302,-1)for k=0,1 do for e=0,2 do local l,n=340+k*114,276+e*16;g.path({l,n,l+(k==0 and-5 or 5),n+4,l,n+8})end end
elseif b==2 then
g.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});g.lamp(396,350,104)
for e=0,8 do local l=e*0.7;g.path({396+math.cos(l)*18,254+math.sin(l)*16,396+math.cos(l)*27,254+math.sin(l)*24})end
for t=0,8 do g.path({330,236+t*15,366,246+t*12})end;for t=0,8 do g.path({336+t%2*14,238+t*15,336+t%2*14,252+t*14})end;g.path({366,232,366,352})
for t=0,2 do for e=0,4 do g.path({336+e*27+t%2*12,354+t*6,350+e*27+t%2*12,354+t*6})end end
elseif b==3 then cU(g,364,292,0.98);cU(g,430,298,0.98)else
g.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do g.path({386+e*5,296+e*6,396+e*3,290+e*7})end
g.limb(352,352,17,398,304,13,3);g.ball(404,344,4);g.ball(404,360,4)g.path({396,232,392,366});g.lines(332,234,62,132,4);g.slope(396,236,66,128,7)end
end
end,
[8]=function(d9,J,bW,c,D,v,y,a,E,cY)
return function()local q,g=v.m,a.Pen
if not q then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(c('¿'),q.over and(q.win and c('')or c(' '))or c('XUzEQ«]')..q.left)local b=q.over and(q.win and 1 or 3)or q.cue
g.show('lane',8,92,471,372,function()
g.mark(g.oval(198,264,82,108,24));g.mark({92,376,112,342,160,328,236,328,286,342,304,376})g.lamp(62,346,214)g.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for k=-1,1,2 do local d=240+k*232
for t=0,12 do local l,n=92+t*20,150+t*12;g.path({d,l,d-k*150,n});for h=0,3 do local u=(h+(t%2)*0.5)/4;if u<1 then g.path({d-k*150*u,l+(n-l)*u,d-k*150*u,l+20+(n+12-l-20)*u})end end end
g.mark({d,92,d-k*150,150,d-k*150,300,d,352})end
for e=0,2 do g.house(206+e*36,300,26+e%2*6,true)end
for t=0,5 do local f=306+t*t*2.6;for e=0,11 do local i=20+t*9;local d=240+(e-5.5+t%2*0.5)*i;g.path({d-i*0.4,f+2,d-i*0.2,f,d+i*0.2,f,d+i*0.4,f+2})end end
end)a.rest()local N=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..q.k..q.n,fem=q.k==4,age=({34,52,41,74,61})[q.k],craftId=({11,16,21,12,14})[q.k]},(b==3 or q.rage>q.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
g.show('hands'..b..(q.over and'x'or''),330,232,464,366,function()a.pause(3);D.hands(g,b,q.over)end)a.oy=N
if a.dry then return end
if q.over then
a.wrap(q.say,372,444,28,8)a.btn(8,610,464,68,c('–£'),function()J.tx(function()v.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,c('˜'),q.fear,100);a.bar(388,c('–ó'),q.rage,100)local f=a.wrap(q.say and cY(q.say)or'',420,404,21,2)a.bold(16,464,cY(y(bW[q.cue][q.v])),448,21)for e,A in ipairs(d9)do a.btn(8+(e-1)%2*236,498+E((e-1)/2)*60,228,55,cY(y(A)),function()D.answer(e)end)end
a.btn(8,620,228,54,q.knife and c('¯ ÏCÂ«')or c('˝‡»d'),function()if q.knife then a.err=c('ıeEdBPfWV.')else D.answer(5)end end)a.btn(244,620,228,54,c('˙'),function()J.tx(function()v.m=nil;return true end);a.err=c('ıiOrIA”~F&p*f.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[9]=function(J,bs,c,bv,v,a,C,cL,T)
return function(e,ch)local z,j=C.S(a.hero),a.person
local n,h=bs[e],bv[ch]
if#v.gang<e then a.err=c('¯ ˆ: ')..e..'.';return false end
if v.bigDay and T()-v.bigDay<30 then a.err=c('¿ŸC”ERB+E÷»]').. 30-(T()-v.bigDay)..'.';return false end
if not cL(35,240)then return false end
return J.tx(function()v.last,v.bigDay=T(),T();v.jobs=v.jobs+1;j.energy=j.energy-35;v.pick=nil
return a.Hands.gig('safe',{id='big',c=z,k=e,p=ch,lv=e,dark=1,back='street'})end)end
end,
[10]=function(J,bs,c,bv,v,y,a,C,aM,V,bD,F,E,cX,I,S,aO,bc,B,co,aS)
return function(e,ch,aW,b)local z,j=C.S(a.hero)or 1,a.person
local n,h=bs[e],bv[ch]local dy=b and b.bags or 3
return J.tx(function()if b and not b.alarm and dy==0 then aS(z,6);return b.quit and c('–†rIEXZFSuh“.')or aM(z,c('¿ËJ¡·'),60,20,10)and c('˜e qKO “˘G–ë .')or c('–£ÚL’ ÊFA s.')end
local al=F(100)<=V(58+bD()-n[4]+bc(j)/2-h[2]-E(cX(z)/4)-(b and b.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)aS(z,25+e*10)local i=y(n[1])..'. 'if al then
local s=B(n[3]*h[3]*(0.35+dy*0.25)*(80+F(40))/100);local a1=B(s/(1+#v.gang*0.5));co(j,a1);aO(6+e*4)
for U,q in ipairs(v.gang)do q.l=S(100,q.l+10);q.s=S(60,q.s+2)end
i=i..c('–ßDÔŒE')..a.dollars(s)..c('F…BY[')..a.dollars(a1)..'.'else
j.health=I(5,j.health-10-F(15));local q=v.gang[F(#v.gang)]
i=i..c('˜N&J YYG˙DRJrIE◊G')if q and F(2)==1 then for H,d in ipairs(v.gang)do if d==q then table.remove(v.gang,H);break end end;i=i..q.n..c('WCÍƒÃ.')end
end
if aM(z,c('ıpÏ¡ÕWJ¡'),150,45,al and 0 or 30)then i=i..c(' ıf KJF .')end
a.log(c('¯¡'),i)return i
end)end
end,
[11]=function(J,cA,c,D,v,a,C,bz,cL,aM,V,bD,F,E,I,S,aO,bc,T,aS)
return function(dh)local z,j=C.S(a.hero),a.person
local aZ,cn=D.boss(z)if#v.gang<1 and dh~=3 then a.err=c('˙Z “˘WC⁄G˜wLTCˆ.');return false end
if not cL(28,180)then return false end
return J.tx(function()v.last=T();j.energy=j.energy-28
local dT=bD()+bc(j)/2+bz()+(v.turf[z]or 0)/4
local i
if dh==2 then
if F(100)<=a.Odds.calc(34+E(v.rep/3),{{k=5,w=5},{k=4,w=2}})then local s=12+F(10);v.turf[z]=S(90,(v.turf[z]or 0)+s);i=aZ..c(' D~Pj ÊdG–ß*Ó ÁF«Ao.')
else aO(-2);i=aZ..c('PJFK[A÷~P P —ÑÀ.')end
elseif dh==1 then
aS(z,12)if F(100)<=V(50+dT-cn,8,92)then local s=18+F(14);v.turf[z]=S(100,(v.turf[z]or 0)+s);aO(4);i=c('˝C“˘iBjG–§+Aj LIqˆME…s^U.')
else j.health=I(5,j.health-10-F(12));v.turf[z]=I(0,(v.turf[z]or 0)-10);for U,q in ipairs(v.gang)do q.l=q.l-8 end;i=c('˙DÛœNG')..aZ..c('zC≈÷R zZ.')end
else
aS(z,35)if F(100)<=V(22+dT-cn/2,5,80)then
v.kills=v.kills+1;v.dead[z]=(v.dead[z]or 0)+1;v.turf[z]=S(100,(v.turf[z]or 0)+45);aO(14);j.stress=V(j.stress+30,0,100);v.ghost=T()+8+F(20)i=aZ..c(' „C≈ —ç “˘G¯BKe+ ÓEdE˘VUFAC&RAof.')
if a.Past then a.Past.add(C.title(C.Cities()[z])..c(']DHEo“˘WCDJ.'),true)end
if aM(z,c('–£'),200,100,15)then i=i..c(' ¿Y˘[€C&R.')end
elseif F(100)<=22 then j.health,j.alive,j.deathCause=0,false,'violence';j.deathNote=aZ..c(' JPfG˜W”ÂÓ ÏC&Xƒ.');cA.checkDeathBio();return true
else j.health=I(4,j.health-35);aO(-3);v.vend=T()+5+F(12);i=aZ..c('P~‹qKOÔf €ChŸIqQ.')end
end
if(v.turf[z]or 0)>=100 and not v.crown then v.crown=true;if a.Past then a.Past.add(c('–£“˘ieB')..C.title(C.Cities()[z])..c('  .'))end end
a.log(c('–£˘'),i);a.err=i
return true
end)end
end,
[12]=function(J,bs,c,D,bv,v,y,a,C,bz,bD,E,cX,bc,B)
return function()local j,z=a.person,C.S(a.hero)local u=z and C.Cities()[z];if u and u.ghost then z=nil end
a.header(c('–£˘'),D.title()..(v.kills>0 and c(' ¬∑WBU∆A')..v.kills or''))
a.bar(80,c('–ò  ˘'),v.rep,100);a.bar(108,c('ıOOCK“˘'),cX(z),100)a.text(16,134,c('–†Ì S*DNÕ^œFBNO˘*Ù'),448,16)
a.tabs({c('˝'),c('–ë'),c('–†')})if not z then a.wrap(c('ı y Nﬂ√G–ëRA=Õ.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,c('˛'),D.pocket)
a.btn(164,206,152,50,c('–õ'),D.shoplift)a.btn(320,206,152,50,c('¿'),D.mug)local aH,bg=a.Odds.caught(z,14)a.text(16,259,c('¿ˆ: ')..aH..c('  100 ¬∑ ')..a.Odds.why(bg,2),448,15)a.bold(16,277,c('–óJ’IÂÏ*Z ›2,5 '),448,17)
for e,A in ipairs(D.DWELL)do a.btn(8+(e-1)%2*236,298+E((e-1)/2)*60,228,54,y(A[1]),function()D.scout(e)end)end
a.bold(16,424,c('–ë„CRE Ò'),448,18)if v.pick then
for e,h in ipairs(bv)do a.btn(8,450+(e-1)*58,464,52,y(h[1]),function()D.big(v.pick,e)end)end
a.btn(8,626,464,52,c('¿'),function()v.pick=nil end)else
for e,n in ipairs(bs)do a.btn(8,450+(e-1)*58,464,52,y(n[1])..c(' ¬∑ ˆ ')..e..c(' ¬∑  ')..a.dollars(B(n[3]*1.4)),function()v.pick=e end)end
a.text(16,634,c('–óBDEMEDBFBO[ÿ„Ù'),448,16)end
elseif a.filter==2 then
local f=206
for e,q in ipairs(v.gang)do
a.card(8,f,464,58);a.Face.who(13,f+2,0.46,{name=q.n,cid=q.c or 1,fem=q.f,craftId=1},q.l<35 and 2 or nil)
a.bold(72,f+6,q.n,200,19);a.text(72,f+32,c(' ')..q.s..c(' ¬∑PLdDI')..q.l,270,17)a.btn(352,f+7,112,44,c('ı'),function()J.tx(function()table.remove(v.gang,e)end)end);f=f+63
end
a.text(16,f+2,c('–ò€W=R]')..a.dollars(v.inc or 0)..c('‘CY'),448,17);f=f+28
if#v.gang<5 then
for U,q in ipairs(D.recruits(z))do if f<620 then
a.card(8,f,464,58);a.Face.who(13,f+2,0.46,{name=q.n,cid=q.c,fem=q.f,craftId=1})a.bold(72,f+6,q.n,200,19);a.text(72,f+32,c(' ')..q.s..c(' ›¡Mud'),270,17)
a.btn(332,f+7,132,44,c('ı ¬∑ ')..a.dollars(q.s*2),function()D.hire(q)end);f=f+63 end end
end
else
local aZ,cn=D.boss(z);local r=v.turf[z]or 0
a.bar(214,C.title(u),r,100)local f=a.wrap(r>=100 and c('–ìePG¿ËiyIAˆAARFOt≈KT.')or c('–• ˘: ')..aZ..c('G–ïE~B')..cn..c(',  ')..B(bD()+bc(j)/2+bz())..'.',246,444,25,3)+8
if r<100 then
a.btn(8,f,464,56,c('ıyOIŒEˆ'),function()D.fight(1)end)a.btn(8,f+62,464,56,c('˝UpT[ENR'),function()D.fight(2)end)a.btn(8,f+124,464,56,c('–£ ...'),function()a.confirm(c('¿AoDœ?'),c('–úÿKƒIjZG¿Y˘[ rQFBdˆuhMÕ.'),function()D.fight(3)end,c('–ò'))end)
end
f=f+(r<100 and 190 or 6)a.btn(8,f,464,56,c('¯JO‘“˘]')..(v.cop[z]and c('o…*De')or a.Power.knownChief(z)==false and c('')or c('KUpT')),D.bribe)f=f+70
for b,h in pairs(v.turf)do if f<650 then a.text(16,f,C.title(C.Cities()[b])..': '..h..c('  100 ¬∑  ')..a.dollars(D.income(b)),448,18);f=f+25 end end
if f<640 then a.wrap(c('–¢AeBKPjFAfWUMe¡ “˘.'),f+4,444,22)end
end
a.bottom(a.back)end
end,
[13]=function(c,dp,Q,y,a,L,eA,R,dI,I,B)
return function(b,f)local bI=b.p[b.i]a.card(8,f,180,196);a.Face.who(16,f+10,1.55,{name='m'..b.who,cid=1,fem=false,age=25+b.who%45},b.al>=50 and 2 or nil)local Z,aP,aI=250,f+92,B(54*b.got/b.need)for e=0,2 do a.box(Z+40+e,aP-aI-16+e,100-e*2,80-e*2)end
a.ink(Z+82,aP-aI-4,16,10);a.cut(Z+86,aP-aI-1,8,4)a.cut(Z,aP,190,100);for e=0,1 do a.box(Z+e,aP+e,188-e*2,100-e*2)end
for e=0,15 do a.ink(Z+8+e*11,aP+8,6,2)end;for e=0,7 do a.ink(Z+8,aP+14+e*11,2,6);a.ink(Z+178,aP+14+e*11,2,6)end
for e=0,8 do a.line(Z+24+e*16,aP+92,Z+34+e*16,aP+78)end
f=f+208
a.bold(16,f,c('˜ ')..y(dp[bI]),448,23)local u={};for e=1,#b.h do u[e]=y(({{''},{''},{''},{'ı–´'}})[b.h[e]])end
a.wrap(c('–ë: ')..table.concat(u,', ')..'.',f+32,444,22,2)
if eA(7)then a.text(16,f+80,c('–ì◊‘Î…V]JC')..y(dp[b.p[b.i%#b.p+1]])..'.',448,17)end
a.bar(f+106,c('¿'),b.al,100)a.text(16,f+134,c('˝EN…[XU]')..b.left..c(' ¬∑Pƒt')..b.got..'/'..b.need,448,18)
f=f+168
a.btn(8,f,228,70,c('–¢'),L(function()if bI==4 then b.al=b.al+I(18,62-Q.s(3)*4-(Q.has('soft')and 10 or 0))else b.al=b.al+3 end
b.got=b.got+1
if b.al>=100 then R(0,c('–ïE«Ë+ÊB…G˚ıj‘?¸ ı« DJE@I.'));return end
if b.got>=b.need then R(b.al<15 and 3 or b.al<55 and 2 or 1,c('˛R¡^O +G¿H*K◊X~Pf B€FtiKƒr.'));return end
dI(b)end))a.btn(244,f,228,70,c('¯ˆ'),L(function()b.al=I(0,b.al-8);dI(b)end))
a.btn(8,f+76,464,56,c('˙€AuDA«S'),L(function()b.quit=1;R(0,c('ıiL=JG–≠t€Csy.'))end))end
end,
[14]=function(cD,a,T,ck)
return function(z)local aF,aQ,ca={},{},a.current()for e=1,24 do
local H=ck(z*37+e,981+T(),#cD);local P=cD[H];local q=P[9]local cP=#aF==3
if not aQ[H]and a.year>=(P[12]or 0)and(not q or q[1]<=q[2]and ca>=q[1]and ca<=q[2]or q[1]>q[2]and(ca>=q[1]or ca<=q[2]))and(P[10]~=nil)==cP then aQ[H]=true;aF[#aF+1]=P;if#aF==4 then break end end
end
if#aF<4 then for U,P in ipairs(cD)do if P[10]and ck(z+T(),985,4)==1 then aF[#aF+1]=P;break end end end
return aF
end
end,
[15]=function(J,am,aw,c,v,a,C,a6,cK,I,T)
return function(bJ)local j,z,P=a.person,C.S(a.hero),cK(bJ)if not z or not P then return false end
if v.day==T()then a.err=c('˙oKN&Ëz@G‰BŸË U.');return false end
if j.energy<P[6]+6 then a.err=c('¯CQ XHDÔTy.');return false end
if am.cur and not am.cur.stars then a.screen='hands';return false end
if not a6.spend(P[5])then return false end
return J.tx(function()v.day=T();j.energy=j.energy-P[6];j.satiety=I(0,j.satiety-5)
local c4=aw.craftLevel(j,P[8])>=45 and 3 or aw.craftLevel(j,P[8])>=15 and 2 or 1
return am.gig(P[4],{id=bJ,c=z,lv=c4,dark=P[10]and 1 or nil,back='gigs'})end)end
end,
[16]=function(aw,c,D,Q,v,y,a,cK,S,B)
return function(b,aW)local o,j=b.gig,a.person
if D.ENDS[o.id]then return D.ENDS[o.id](b,aW,o)or''end
local P=cK(o.id);if not P then return''end
v.n=v.n+1
local s=B(D.pay(o.c,P)*({0.25,0.75,1,1.35})[aW+1]*(Q.has('deft')and 1.25 or 1))if b.quit then s=0 end
j.cash=j.cash+s
local i=s>0 and c('‰Q~A')..a.dollars(s)..'. 'or c('¯CqQ~G')local aI=({0,1,2,3})[aW+1];if aI>0 then aw.gainCraft(j,P[8],aI);i=i..aw.craftName(P[8])..' +'..aI..'. 'end
if aW==3 then j.mood=S(100,(j.mood or 60)+6);if not P[10]then a.Politics.addFame(o.c,2);i=i..c('˙Pf Up⁄G')end end
if P[10]then
local A=P[10];a.Street.name(1)local cc=Q.caught(o.c,A[2]+(aW==0 and 14 or aW==3 and-8 or 0))if Q.hit(cc)then a.EduLaw.openCase(o.c,y(A[1]),A[3],A[4],4);a.Politics.addFame(o.c,-6);i=i..c('ıHuh¡ DUG–ë .')else i=i..c('¯tOŒE≈R.')end
end
a.log(c('¿XN&S'),y(P[2])..(s>0 and': '..a.dollars(s)or'')..'.')return i
end
end,
[17]=function(ed,c,D,Q,v,y,a,C,E,T,B)
return function()local z=C.S(a.hero);local u=z and C.Cities()[z]if not u or u.ghost then a.screen='map';return end
a.header(c('¿XN&Á'),C.title(u)..c(' ¬∑zŸË@V[S*@'))local f=a.wrap(v.day==T()and c('¯BŒXPi&N&JG‰BKyMUCÁ.')or c('–ßs CNVFs „CqQ⁄G˙oN&Bz@.'),72,444,22,2)+8
for U,P in ipairs(D.offers(z))do
a.card(8,f,464,114,function()D.take(P[1])end)a.bold(20,f+8,y(P[2]),330,20);a.bold(352,f+8,c(' ')..a.dollars(B(D.pay(z,P)*1.35)),112,19)a.wrapAt(y(P[3]),20,f+36,436,21,2)local m=P[5]/60;a.text(20,f+88,(m%1==0 and E(m)or E(m)..(a.ru and',5'or'.5'))..c('  ›XHDI-')..P[6]..' ¬∑ '..y(ed[P[4]])..(P[10]and c(' ¬∑ ˆ: ')..Q.caught(z,P[10][2])..'%'or''),440,16)
f=f+119
end
a.btn(8,622,464,56,c('˜’È+[N&'),a.go('season_work'))a.bottom(a.go('go_walk'))end
end,
[18]=function(ax,c,v,a,C,T)
return function(aC)local j,z=a.person,C.S(a.hero);local u=z and C.Cities()[z]if not u or u.ghost then return false,c('˝N[yI≈ s.')end
if u.class<ax[aC][4]then return false,c('–†BÂ—çZ eCV.')end
if T()-v.last<5 then return false,c('˜Aˇ¡WC“G˝*E]').. 5-(T()-v.last)..'.'end
if a.Maim and a.Maim.any(j)then return false,c('ıN zÍAKJPju:WBhWR.')end
if j.inj then return false,c('˜ NWC÷D⁄.')end
if j.health<45 then return false,c('ıN zÍAS YU]e[@C45.')end
if j.energy<35 then return false,c('¯Ïÿ&[i35 XHD.')end
return true
end
end,
[19]=function(J,aw,c,D,Q,v,y,a,C,a6,T,B)
return function(aC,bV)local al,q=D.can(aC);local j,z=a.person,C.S(a.hero)if not al then a.err=q;return false end
bV=bV or 0
if j.cash<bV then a.err=c('¯CQ oDÀ.');return false end
if not a6.spend(120)then return false end
return J.tx(function()local s,br,c5=D.foe(aC)local ex=aw.craftLevel(j,24)j.cash=j.cash-bV;j.energy=j.energy-22;v.last=T()v.f={k=aC,c=z,n=s,lv=c5,st=bV,pay=D.prize(z,aC),rd=1,ex=1,hp=60+Q.s(2)*5+Q.s(1)*2,br=50+Q.s(2)*6,ehp=B(60+c5*7),ebr=B(50+c5*6),pt=0,ept=0,cr=ex,
say=y(br[1])..c(': ')..y(br[2])..'.'}v.f.mh,v.f.mb,v.f.meh,v.f.meb=v.f.hp,v.f.br,v.f.ehp,v.f.ebr
D.think();a.screen='fight';return true
end)end
end,
[20]=function(J,dk,ax,c,D,ei,Q,v,y,a,V,F,I,S,cd,B)
return function(q)local p,j=v.f,a.person
if not p or p.over then return false end
return J.tx(function()local x=ax[p.k][3]local e=ei[q][p.m]local l,n=e[1],e[2]if q==4 and Q.has('duck')and p.m~=4 then n=n*0.4;l=l+0.15 end
local a1=(Q.s(1)*x[1]+Q.s(3)*x[3]+Q.s(2)*0.3*x[2])*0.95+p.cr/14+3
local cZ=p.lv*2.15+4
if p.br<15 then a1=a1*0.6 end;if p.ebr<15 then cZ=cZ*0.6 end
if Q.has('fist')then a1=a1*1.25 end
l,n=B(l*a1*(80+F(40))/100),B(n*cZ*(80+F(40))/100*(1-(Q.s(3)-5)*0.03))p.ehp,p.hp=I(0,p.ehp-l),I(0,p.hp-n);p.pt,p.ept=p.pt+l,p.ept+n
p.br=V(p.br-dk[q],0,p.mb);p.ebr=V(p.ebr-dk[p.m],0,p.meb)local eI=a.lower(y(cd(p)[p.m]))p.say=c('ı: ')..a.lower(y(cd(p)[q]))..c('. ˙: ')..eI..'. '..(l>0 and n>0 and c('˝‡JŸIw]s ')..l..c(',  ')..n..'.'or l>0 and c('¿! –ï -')..l..'.'or n>0 and c('¿HD~]-')..n..'.'or c('¿“Ë ÍƒI@.'))
if p.ehp<=0 then return D.over(true,true)elseif p.hp<=0 then return D.over(false,true)end
p.ex=p.ex+1
if p.ex>5 then p.ex=1;p.rd=p.rd+1;p.br=S(p.mb,p.br+18+Q.s(2)*2);p.ebr=S(p.meb,p.ebr+24);p.hp=S(p.mh,p.hp+Q.s(2))if p.rd>3 then return D.over(p.pt>p.ept,false)end
p.say=p.say..c(' –ì. –† ')..p.rd..'.'end
D.think();return true
end)end
end,
[21]=function(cB,aw,ax,c,Q,v,y,a,F,E,I,S,B)
return function(bh,c0)local p,j=v.f,a.person
local i
p.over,p.win=true,bh
a.Politics.addFame(p.c,p.k<3 and(bh and 3 or 1)or 0)aw.gainCraft(j,24,bh and 3 or 1);Q.grow(p.k==2 and 1 or 3,8);Q.grow(2,6);Q.xp(bh and 8+p.n*4 or 5)local c_=B((1-p.hp/p.mh)*26*ax[p.k][5]*(Q.has('nine')and 0.7 or 1))j.health=I(6,j.health-c_)
if bh then
v.w=v.w+1;v.r[p.k]=S(9,v.r[p.k]+1);local s=p.pay+p.st*2;j.cash=j.cash+s;v.won=v.won+s
j.mood=S(100,(j.mood or 60)+12)i=(c0 and c('˙ MAT jG')or c('˜[KP «ÀG'))..c('ı ')..a.dollars(s)..'.'
if p.n==9 and not v.ch[p.k]then v.ch[p.k]=true;if a.Past then a.Past.add((p.k==3 and c('¿L÷P‘J DNÕ]')or c('–ßsÈ DNÕ]'))..a.lower(y(ax[p.k][1]))..'.',true)end;i=i..c(' ı !')end
else
v.l=v.l+1;if v.r[p.k]>0 and F(2)==1 then v.r[p.k]=v.r[p.k]-1 end
local s=p.k<3 and B(p.pay*0.3)or 0;j.cash=j.cash+s
i=(c0 and c('¿&YÌÎJ[“FsPiJG')or c('˜[K Ïˆ «ÀG'))..(s>0 and c('–óBR‡I')..a.dollars(s)..'.'or'')
if c0 and F(100)<=20+p.n*3+(p.k==3 and 20 or 0)-(Q.has('nine')and 15 or 0)and a.Body then local q=a.Body.hurt(j,({'ribs','head','arm'})[F(3)],c('–ë*q√~[NFs ﬁ.'));if q then i=i..' '..q end end
end
if c_>0 then i=i..c(' –ó -')..c_..'.'end
if p.k==3 then
if a.Street then a.Street.name(bh and 2 or 1)end
if Q.hit(E(Q.caught(p.c,8)/2))then a.EduLaw.openCase(p.c,c('¯q√ÕC'),B(20+p.pay),8,5);i=i..c(' ˙◊…! ıuLrJF .')end
end
a.log(y(ax[p.k][1]),y(cB[p.n][1])..': '..(bh and c('')or c(''))..'.')p.say=i
return true
end
end,
[22]=function(ea,J,a,E,I,S,B)
return function(d,f,A,ci,es,dY)local a={ink=function(l,n,x,m)dY(l,n,x,m,1)end,cut=function(l,n,x,m)dY(l,n,x,m,0)end}local k=ci==4 and-16 or ci==2 and 10 or ci==3 and-4 or 0
local ae=ea[ci]local function ap(bb,X,dA,eP,dL)
local bT={}local function dH(h)if dL==1 then a.ink(h[1],f+h[3],h[2],h[4])else a.cut(h[1],f+h[3],h[2],h[4])end end
local at,cj={},{}for e=1,#bb do
local h=bb[e];local l,n={},{};at[e],cj[e]=l,n
for s=0,8 do
local u=s/8;local cO=h[2]+(h[5]-h[2])*u;local bS=h[3]+(h[6]-h[3])*u+eP;local W=h[1]+(h[4]-h[1])*u
if bS>0 then
for t=I(X,X+2*E((cO-bS-X)/2)),S(dA,E(cO+bS)),2 do
local m=t-cO;local x=bS*bS-m*m
if x>0 then x=x^0.5;if not l[t]or W-x<l[t]then l[t]=W-x end;if not n[t]or W+x>n[t]then n[t]=W+x end end
end
end
end
end
J.V.pause(12)for t=X,dA,2 do
local i={}
for e=1,#bb do local l=at[e][t];if l then
local s=#i+1;while s>1 and i[s-1][1]>l do i[s]=i[s-1];s=s-1 end
i[s]={l,cj[e][t]}end end
local s,H=1,0
while s<=#i do
local l,n=i[s][1],i[s][2]while i[s+1]and i[s+1][1]<=n do s=s+1;n=I(n,i[s][2])end
s=s+1
local Z,x=B(A>0 and d+l or d-n),I(1,B(n-l))
H=H+1
if dL<3 then
local h=bT[H]if h and h[3]+h[4]==t and math.abs(h[1]-Z)<=1 and math.abs(h[2]-x)<=2 and h[4]<8 then h[4]=h[4]+2
else if h then dH(h)end;bT[H]={Z,x,t,2}end
elseif t%6==0 then local w=I(2,B(x*0.42));a.ink(A>0 and Z or Z+x-w,f+t,w,1)end
end
end
for U,h in pairs(bT)do dH(h)end
end
local bM={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,k*0.5,30,15},{k*0.5,30,15,k,6,18},{k-8,2,9,k+12,2,9},{k+2,-6,8,k*1.2+6,-20,7},{k*1.3+7,-32,15,k*1.3+11,-22,10},{k*1.3+21,-27,3,k*1.3+24,-24,3}}
local b2={{ae[7]+k,ae[8],9,ae[9]+k-4,ae[10],7},{ae[9]+k,ae[10],11,ae[9]+k+4,ae[10],11}}local by={{ae[1]+k,ae[2],10,ae[3]+k,ae[4],7},{ae[3]+k,ae[4],7,ae[5],ae[6],6},{ae[5],ae[6],12,ae[5]+5,ae[6],11}}if es then
ap(b2,-20,30,2,2);ap(b2,-20,30,0,1)ap(bM,-50,144,2,2);ap(bM,-50,144,0,1)
ap(by,-36,32,3,2);ap(by,-36,32,0,1)for e=0,5 do a.cut(d+(k*0.6-14+e)*A-(A<0 and 10 or 0),f+12+e*5,10,1)end
a.cut(d-16,f+48,32,3);a.cut(d+14*A-1,f+54,3,18);for e=0,3 do a.cut(d+17*A-(A<0 and 6 or 0),f+74+e*5,6,1)end
a.cut(d+B(k*1.3+15)*A-2,f-32,4,2)
for e=0,3 do a.cut(B(d+(ae[5]+2)*A)-4,B(f+ae[6]-7+e*2),7-e,1)end
else
ap(b2,-20,30,2,1);ap(b2,-20,30,0,2)ap(bM,-50,144,2,1);ap(bM,-50,144,0,2);ap(bM,-14,138,-1,3)a.ink(d-15,f+50,30,22)a.ink(d+B(k*1.3+15)*A-2,f-33,4,3)
local aB=d+B(k*1.3+4)*A;for e=0,11 do local x=E((225-(14-e*2)^2)^0.5);local w=e<4 and x*2-e*2 or 12-e;a.ink(A>0 and aB+2-x or aB-2+x-w,f-46+e*2,w,2)end
ap(by,-36,32,2,1);ap(by,-36,32,0,2);ap(by,-36,32,-1,3)end
end
end,
[23]=function(J,cB,ax,c,D,v,y,eo,a,dz,E,I,cd,B)
return function()local p=v.f
if not p then a.screen='ring';return end
if not p.over and a.Rules.gate('fight')then return end
local br=cB[p.n]a.header(y(ax[p.k][1]),p.over and(p.win and c('')or c(''))or c(' ')..p.rd..c('  3 ¬∑^QË')..p.ex..c('  5'))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,y(br[1]),224,18)local function b3(d,f,r,q,cP)a.box(d,f,220,14);local s=B(216*r/I(1,q));if cP then a.ink(d+2,f+2,s,10)else for h=0,s-2,4 do a.ink(d+2+h,f+2,2,10)end end end
b3(16,90,p.hp,p.mh,true);b3(244,90,p.ehp,p.meh,true);b3(16,108,p.br,p.mb);b3(244,108,p.ebr,p.meb)
a.text(16,124,c(' ')..p.hp..c(' ¬∑  ')..p.br,220,15);a.text(244,124,c(' ')..p.ehp..c(' ¬∑  ')..p.ebr,224,15)a.Pen.hall(p.k)dz(162,248,1,p.pose or 3,true);dz(318,248,-1,p.over and 3 or p.tl,false)
if a.dry then return end
if p.over then
a.wrap(p.say,424,444,27,6)a.btn(8,610,464,70,c('–£  '),function()J.tx(function()v.f=nil end);a.screen='ring'end);a.backFn=function()J.tx(function()v.f=nil end);a.screen='ring'end;return
end
local f=a.wrap(p.say,418,416,22,3);a.Rules.mark('fight',440,456)a.bold(16,486,c('˜ ')..y(eo[p.tl])..'.',448,18)for e,s in ipairs(cd(p))do a.btn(8+(e-1)%2*236,514+E((e-1)/2)*60,228,54,y(s),function()p.pose=e;D.act(e)end)end
a.btn(8,638,464,48,c('˜'),D.yield)
a.bottom(function()a.err=c('–ò hB÷XMKCÈ.')end)end
end,
[24]=function(c,b_,a,F,R,cb)
return function(b)if b.st>=3 then for e=1,#b_ do if b.v[e]==1 or b.v[e]==2 then a.err=c('¯R[qQ:^+JBLTCCŸ.');return end end end
b.st=b.st+1
if b.st==5 then R(b.blood>=70 and 3 or b.blood>=40 and 2 or 1,c('¿Ÿ=O*DG–ë„d*”ƒ[AK”~ ˇG–©AKËR.'));return end
b.msg=nil
local s=({1,2,1,0})[b.st]+(b.st<4 and F(4)<b.lv and 1 or 0)
for U=1,s do local bG={};for e=1,#b_ do if b.v[e]==0 then bG[#bG+1]=e end end
if#bG>0 then local e=bG[F(#bG)];b.v[e]=1;b.s[e]=F(3)end end
cb(b)end
end,
[25]=function(K,g,af,aj,ar,ai)
return function(b)local d,f=240,284;local i=b.st
local l,n=({[0]=0,122,140,140,122})[i],({[0]=0,26,62,62,24})[i]local function c2(j,h)local u={};for e=0,11 do local k=e/12*2*ar;u[#u+1]=d+j*aj(k);u[#u+1]=f+h*ai(k)*(af(aj(k))>0.8 and 0.7 or 1)end;return g.soft(u,1)end
if i==2 or i==3 then
for k=-1,1,2 do for h=-1,1,2 do local aB=d+h*62
g.shape({aB-5,f+k*44,aB+5,f+k*44,aB+5,f+k*112,aB-5,f+k*112},2);g.shape({aB-15,f+k*112,aB+15,f+k*112,aB+15,f+k*119,aB-15,f+k*119},1)end end
if i==2 then
local e=b.case
if e==1 then g.shape({d-8,f+4,d+14,f-4,d+40,f+4,d+56,f+20,d+48,f+28,d+30,f+14,d+8,f+10,d-4,f+14},3,2)
elseif e==2 then g.shape({d-20,f+18,d-2,f-24,d+8,f-8,d+26,f-18,d+12,f+22},4)elseif e==3 then for h=0,4 do g.ball(d+aj(h*1.26)*13,f+ai(h*1.26)*9,2)end;g.ball(d,f,24,2,17)elseif e==4 then g.ball(d+4,f+2,17,3);else g.shape({d-26,f+6,d-14,f-18,d+12,f-20,d+28,f-2,d+18,f+18,d-10,f+20},3,2)end
end
for h=-2,2 do local W=d+h*44;g.shape({W-30,f+26,W-26,f+2,W,f-10+h%2*8,W+26,f+4,W+30,f+28,W,f+38},3,2)end
for h=-1,1 do local W=d+h*50;g.shape({W-32,f-8,W-24,f-34,W+4,f-42,W+30,f-30,W+32,f-6,W,f+2},3,2)end
end
if i>0 then
if i==4 then for e=-4,4 do local W=d+e*24;g.path({W-5,f-13,W+5,f+13});g.path({W+5,f-13,W-5,f+13})end;g.path({d-110,f,d-40,f+2,d+40,f-2,d+110,f})end
g.shape(c2(l,n),i==1 and 4 or i==4 and 2 or 1)g.shape(c2(l+7,n+7),2);g.shape(c2(l+16,n+15),4)else for e=0,11 do local G=d-118+e*21;g.path({G,f+ai(e*0.6)*2,G+11,f+ai(e*0.6+0.3)*2})end end
for k=-1,1,2 do g.path({d+k*30,f-104,d+k*80,f-98,d+k*128,f-80,d+k*164,f-50});g.path({d+k*150,f+70,d+k*176,f+40,d+k*186,f+8})end
g.shape(g.oval(d,f,208,122,26),2)for e=0,43 do local k=e/44*2*ar;local t=1.06+e%3*0.07;g.path({d+aj(k)*212,f+ai(k)*126,d+aj(k+0.04)*212*t,f+ai(k+0.04)*126*(t+0.03)})end
g.mark(g.oval(d,f,216,129,26))K.hatch(8,152,472,152,472,418,8,418,12);g.box(8,152,463,266)
end
end,
[26]=function(eb,au,c,g,b_,en,y,a,L,ev,aj,E,eM,S,cb,eQ,ar,B,ai)
return function(b,f)a.bar(f-4,c('˜~i„d'),b.blood,100);a.bar(f+26,c('˜ '),b.sleep,20)local N=a.oy
g.show('cut'..b.st..b.case,8,152,471,418,function()eQ(b)end)a.oy=0
for e,i in ipairs(b_)do if b.v[e]>0 then
local d,w=240+i[1],284+i[2]for h=-20,20,2 do local x=B((1-(h/22)^2)^0.5*27);a.cut(d-x,w+h,x*2,2)end
for h=0,4 do a.g:polyline({d-25,w-7+h,d-8,w-3+h,d+6,w-1+h,d+25,w+5+h})end
for h=0,2 do a.g:polyline({d-4,w-2+h,d+4,w-11+h,d+12,w-15+h});a.g:polyline({d+4,w+2+h,d-3,w+10+h,d-10,w+13+h})end
if b.v[e]==1 then
for h=0,1 do local j={};for k=0,24 do j[#j+1]=B(d+aj(k*ar/12)*(29+h));j[#j+1]=B(w+ai(k*ar/12)*(22+h))end;a.g:polyline(j)end
for h=1,b.s[e]do local l=d+(h-(b.s[e]+1)/2)*15;a.cut(l-7,w+23,14,20);for t=0,7 do local x=t<5 and 2+t*2 or 14-t;a.ink(l-E(x/2),w+25+t*2,x,2)end end
elseif b.v[e]==2 then
for h=0,2 do a.line(d-12+h,w-26,d+5+h,w+10);a.line(d+12+h,w-26,d-5+h,w+10)end
for k=-1,1,2 do local j={};for t=0,8 do j[#j+1]=B(d+k*15+aj(t*0.7854)*7);j[#j+1]=B(w-32+ai(t*0.7854)*7)end;a.g:polyline(j)end
else for h=-2,2 do a.line(d+h*2-2,w-9,d+h*2+2,w+9)end end
if b.v[e]<3 then a.hit(d-34,w-30,68,62,L(function()au.cut.tap(b,e)end),'vessel '..e)end
end end
a.oy=N
f=408
local s=eM(b)a.wrap((b.msg and b.msg..' 'or'')..(s>0 and c('–óBX XM~]')..s..'. 'or'')..c('˜wXÕ qU]')..ev(b)..'.',f,412,22,2)
local i=en[b.st+1]a.btn(8,462,464,66,b.st+1 ..c('  5. ')..y(i)..(b.st==2 and y(eb[b.case])or''),L(function()au.cut.step(b)end))a.btn(8,536,228,60,c('˛RO˘B›')..b.drip,L(function()if b.drip>0 then b.drip=b.drip-1;b.blood=S(100,b.blood+20);b.msg=c('–©¡AKHUR.');cb(b)else a.err=c('˛RO˘ „CV.')end end))
a.btn(244,536,228,60,c('–≠—Ñ ¬∑ ')..b.ether,L(function()if b.ether>0 then b.ether=b.ether-1;b.sleep=S(20,b.sleep+5);b.blood=b.blood-4;b.msg=c('˝OCHdF Ù');cb(b)else a.err=c('–≠—Ñ .')end end))
a.text(16,604,c('˛˘:  +20. –≠—Ñ:  +5 ,  -4.'),448,17)end
end,
[27]=function(c,bZ,g,y,a,L,R,E,I,eR,B)
return function(b,f)a.text(16,f-4,c('¯: ')..b.n..c('  ')..b.last..c(' ¬∑  ')..b.bad..c('  3'),400,19)
g.show('piano',8,114,471,380,eR)local N=a.oy;a.oy=0
local ac=b.look and b.q or b.put;local s=b.look and b.n or#b.put
local Z,bP
for e=1,s do
local d,w=54+(ac[e]-1)*93,152+E((e-1)*190/I(1,b.n-1))if Z then local A=I(1,((d-Z)^2+(w-bP)^2)^0.5);local l,n=(d-Z)/A,(w-bP)/A;for h=18,A-22,9 do a.line(Z+l*h,bP+n*h,Z+l*(h+4),bP+n*(h+4))end end
for h=-15,15 do local x=B((1-(h/16)^2)^0.5*16);a.ink(d-x,w+h,x*2,1)end
for h=-11,11 do local x=B((1-(h/12)^2)^0.5*12);a.cut(d-x,w+h,x*2,1)end
a.bold(d-15,w-12,tostring(e),30,20,true)Z,bP=d,w
end
a.oy=N
f=362
for e=1,5 do local d=8+(e-1)*93
a.box(d,f,92,178);a.box(d+1,f+1,90,176);if e>1 and e~=4 then a.ink(d-23,f,45,96)end
a.bold(d,f+140,y(bZ[e]),92,21,true)if not b.look then a.hit(d,f,92,178,L(function()local H=#b.put+1
if b.q[H]~=e then
b.bad=b.bad+1;b.put,b.look={},1;b.note=c('¯C·]KCZLB')..H-1 ..c(' ¡ ')..y(bZ[b.q[H]])..'.'
if b.bad>3 then R(0,c('¿“ËqJBNFsPiq√~G–òP“œD.'))end
return
end
b.put[H]=e;b.note=nil
if H==b.n then
if b.n==b.last then local k=b.bad+b.peek;R(k==0 and 3 or k<=2 and 2 or 1,k<=2 and c('¿Ÿ=W&Bˇ¡PrMK‘YZFBzÍ ÏCDMQR.')or c('–úRX[JBWCNG¯EJ.'))
else b.n,b.put,b.look,b.note=b.n+1,{},1,c('ıLd! –¢LIo&z“Ù')end
end
end),c(' ')..e)end
end
a.text(16,546,b.note or b.look and c('‰KOCKuEZLj.')or c('˜Nÿ&]')..#b.put..c('  ')..b.n,448,19)
if b.look then a.btn(8,578,464,70,c('‰KOFNˆ'),L(function()b.look,b.note=nil,nil end))else a.btn(8,578,464,70,c('¿X&VIˇ¡ N'),L(function()b.look,b.put,b.peek=1,{},b.peek+1 end))end
end
end,
[28]=function(cN,cR,F,b8)
return function(b,c4)
local cj,ac=cR(),{}local br=cR()for e=1,c4+3 do local j=br[e]for U=1,30 do
local u=F(6);if u>2 and F(2)==1 then u=F(2)end
local x={j,u,u<=2 and(j+F(5)-1)%6+1 or nil}local d1;for U,h in ipairs(ac)do if h[2]<=2 and h[3]==j and h[1]==x[3]then d1=true end end
if not d1 and b8(cj,x)then ac[#ac+1]=x;break end
end
end
b.w,b.n,b.seed=ac,0,F(900)for U=1,60 do b.at=cR();if cN(b.at,ac)<=#ac-3 then break end end
end
end,
[29]=function(au,cC,c,y,a,L,cN,R,E,b8,I)
return function(b,f)a.text(16,f-4,c('˙'),90,18);a.text(110,f-4,c('¿: ')..b.n..c('  14'),220,18,true);a.text(340,f-4,c('˝'),88,18,true)f=f+28
for e=1,6 do
a.pause(3)local j=b.at[e];local d,w=8+(e-1)%3*156,f+E((e-1)/3)*162
local cu,al=false,true
for U,x in ipairs(b.w)do if x[1]==j then cu=true;if not b8(b.at,x)then al=false end end end
a.card(d,w,152,156);if b.pick==e then for h=2,5 do a.box(d+h,w+h,152-h*2,156-h*2)end end
a.Face.coarse=true;a.Face.who(d+30,w+12,0.951,{name='guest '..b.seed..' '..j,fem=j%2==0,age=20+(b.seed+j*37)%50,craftId=11},cu and(al and 1 or 2)or nil);a.Face.coarse=nil
a.cut(d+6,w+124,140,26);a.bold(d+6,w+125,y(cC[j]),140,19,true)a.hit(d,w,152,156,L(function()au.quiz.swap(b,e)end),'seat '..e)end
f=f+332
local eq={{': '},{'≈Z]'},{'  '},{'  '},{' '},{' '}}
for e,x in ipairs(b.w)do
local w=f+(e-1)*27;a.box(18,w+3,16,16);if b8(b.at,x)then a.ink(20,w+5,12,12)end
a.text(44,w,y(cC[x[1]])..': '..y(eq[x[2]])..(x[3]and y(cC[x[3]])or''),420,19)end
f=f+#b.w*27+8
a.btn(8,I(f,600),464,54,c('¿DIM·'),L(function()local at=#b.w-cN(b.at,b.w);R(at==1 and 1 or 0,at==1 and c('˙ ‡IyILPJG˙DJÕCÓÚU„Õ.')or c('–ßL’‘fBCLyRAjFH√.'))end))
end
end,
[30]=function(c,a,R)
return function(b,s)local e=b.on
if b.s[e]==b.a[e]then a.err=c('–≠€M—ÑMÏCo∆ÔLTC«.');return end
b.s[e]=b.s[e]+s;b.left=b.left-1
local a_=true
if b.s[e]>b.a[e]then b.s[e]=0;b.left=b.left-1;b.msg=c('˜“Z^~d]—ÑMJFA—çtÓEd.')elseif b.s[e]==b.a[e]then b.msg=c('–©¡! –®—ÑMo∆Ù')else b.msg=nil end
for h=1,#b.a do if b.s[h]~=b.a[h]then a_=false end end
if a_ then R(b.left>=3 and 3 or b.left>=1 and 2 or 1,c('–©RF*A“÷G˙Ê€.'));return end
if b.left<=0 then R(0,c('–óBÍˆ qÚVG˙Ë‡JfIÂjF÷PuLÙ'));return end
if b.s[e]==b.a[e]then for h=1,#b.a do if b.s[h]~=b.a[h]then b.on=h;break end end end
end
end,
[31]=function(au,c,Q,g,y,a,L,et,R,E,I,B)
return function(b,f)local s=#b.a;local x=E(400/s)a.text(16,f-4,c('–•XU ‡JŸ]')..b.left,400,20)g.show('lock'..s,8,114,471,404,function()et(s)end)
local N=a.oy;a.oy=0
for e=1,s do
local d=40+E((e-0.5)*x);local al=b.s[e]==b.a[e]local eN=346-E(b.s[e]*110/(al and b.a[e]or I(b.a[e]+1,10)))local X=eN-46
local j,cV={},false
for h=0,7 do local w=142+(X-144)*h/7;j[#j+1]=d+(cV and 13 or-13);j[#j+1]=B(w);cV=not cV end;a.g:polyline(j)
if al then a.ink(d-15,X,30,360-X);a.cut(d-15,234,30,2)else a.cut(d-15,X,30,360-X);for h=0,1 do a.box(d-15+h,X+h,30-h*2,360-X-h*2)end;for h=X+8,352,8 do a.line(d+2,h,d+12,h)end end
if b.on==e and not al then a.g:polyline({d-8,372,d,364,d+8,372,d-8,372});a.ink(d-2,370,4,12)end
a.hit(d-34,110,68,262,L(function()b.on=e end),'pin '..e)end
for h=0,1 do for d=24,452,12 do a.line(d,234+h,d+7,234+h)end end
a.oy=N
for e=1,s do local d=40+E((e-0.5)*x);if b.on==e then a.box(d-40,394,80,30)end;a.bold(d-42,398,au.lock.word(b,e),84,18,true)end
a.wrap(b.msg or(Q.has('eye')or Q.s(6)>=7)and b.a[b.on]>b.s[b.on]and c('¿J˘iKÎ…ˆ]‡JŸI')..(b.a[b.on]-b.s[b.on])..'.'or c('–ßLBoh:^ˆB+EK⁄I—Ñ.'),434,444,22,2)
for e,u in ipairs({{'–ß ¬∑ 1'},{'–†Uÿ›2'},{'˜~ÿ›3'}})do a.btn(8+(e-1)*156,486,152,76,y(u),L(function()au.lock.push(b,e)end))end
a.btn(8,572,464,56,c('–ë'),L(function()b.quit=1;R(0,c('–ójÌ‡J[Aœ¡ O.'))end))
end
end,
[32]=function(c,aY,er,F,R,I)
return function(b,e)if b.t[e]then return end
local A=er(e,b.a);b.left=b.left-1
if A==0 then
b.i=b.i+1;b.t={};b.msg=b.i<=3 and c('–©¡! ˝r‘¡Pz«ˆ DeƒG–òˇTC=ˆˇCr.')
if b.i>3 then b.open=1;b.left=I(1,b.left);b.msg=c('˝ÍI&ÊfG–£…FKËDezJ√.')else b.a=(b.a+2+F(aY-5))%aY+1 end
return
end
b.t[e]=A==1 and 3 or A<=3 and 2 or A<=5 and 1 or 4
b.msg=({c('–ìFJUQ.'),c('˙¡“œG–ì-t“√.'),c('–óO! ˜Us Z.'),c('–¢.')})[b.t[e]]
if b.left<=0 then b.msg=nil;R(0,c('˜ePRuHÍTFt·ÌLRE«Mr.'))end
end
end,
[33]=function(g,aY,aj,E,ar,ai)
return function(c7)local d,f=240,294
if c7 then
for e=6-c7,5 do local l,n=176+e%3*62,372-E(e/3)*66;g.path({l-8,n-14,l+8,n-14});g.shape({l-22,n+20,l-26,n,l-14,n-20,l-8,n-28,l+8,n-28,l+14,n-20,l+26,n,l+22,n+20},e%2==0 and 3 or 2,1)end
g.lines(128,396,220,24,3);g.box(124,150,228,272)
g.ball(420,284,10,1,26);g.shape({360,128,452,150,452,424,360,444},4);g.box(112,138,252,296)else
g.ball(d,f,12,1);for e=0,3 do local l=e*ar/2+0.4;g.limb(d,f,5,d+aj(l)*46,f+ai(l)*46,4,2);end
g.ball(d,f,56,3);g.ball(d,f,62,2)for e=1,aY do local l=(e-1)/aY*2*ar-ar/2;g.path({d+aj(l)*64,f+ai(l)*64,d+aj(l)*76,f+ai(l)*76})end
g.ball(d,f,80,2);g.ball(d,f,148,2)for e=0,3 do g.ball(e%2==0 and 60 or 420,e<2 and 142 or 446,8,3)end
end
if not c7 then g.slope(36,124,408,340,9)end
g.box(36,124,408,340);g.box(28,116,424,354)end
end,
[34]=function(dj,au,c,g,aY,a,L,aj,R,ar,B,ai,d2)
return function(b,f)local N=a.oy
if b.open then
a.bold(16,f-4,c('ıyÚU]')..b.bags..c('  ')..dj,400,20)
g.show('vault'..b.bags,8,114,471,472,function()d2(dj-b.bags)end)a.wrap(b.msg or c('˝EwXBDeBXU]')..b.left..'.',462,444,24,2)a.btn(8,516,464,70,c('ı⁄IÌ›XU ‡JŸI')..b.left,L(au.safe.take))
a.btn(8,594,464,60,c('–•QTFX'),L(function()R(b.bags>=4 and 3 or b.bags>=2 and 2 or b.bags==1 and 1 or 0,b.bags>0 and c('˝ÍIqÊÚBwG–£H SzYErJFt≈·.')or c('˙Ê“FK&RAAqÊ“G–≠À.'))end))
return
end
a.text(16,f-4,c('–ß ')..b.i..c('  3 ¬∑‘€Ì')..b.left,400,20)g.show('safe',8,114,471,472,function()d2()end)a.oy=0
for e=1,aY do
local l=(e-1)/aY*2*ar-ar/2;local d,w=B(240+aj(l)*114),B(294+ai(l)*114)
local u=b.t[e]if u then
a.cut(d-17,w-15,34,30)if u==4 then a.ink(d-3,w-3,6,6)else for h=1,u do for k=0,1 do local j={};for t=-3,3 do j[#j+1]=B(d-12+aj(t*0.3)*(h*8+k));j[#j+1]=B(w+ai(t*0.3)*(h*8+k))end;a.g:polyline(j)end end;a.ink(d-14,w-2,4,4)end
else a.text(d-18,w-10,tostring(e*5),36,18,true)end
a.hit(d-21,w-21,42,42,L(function()au.safe.listen(b,e)end),'mark '..e)end
a.oy=N
a.wrap(b.msg or c('¿~TCEA«T:WTCoˆCROÙ'),462,444,24,2)a.btn(8,594,464,60,c('–£FKË'),L(function()b.quit=1;R(0,c('˜—Ñ ‡J[A@.'))end))
end
end,
[35]=function(c,y,dv,a,af,R,db,dc,de,ct)
return function(b,l,n)if af(l-b.x)+af(n-b.y)~=1 or ct(b,l,n)then return end
local U,bn,aV=db(b)if bn==l and aV==n then a.err=c('–¢j DMG–õC≈YQÃ.');return end
b.x,b.y,b.n=l,n,b.n+1
local aa=l*10+n;local e=b.g[aa]if e then b.g[aa]=nil;b.bag=b.bag+1;b.sum=b.sum+dv[e][2];a.err=c('ı S≈L]')..y(dv[e][1])..'.'end
if n==6 and b.bag>0 then a.err=nil;R(b.sum>=9 and b.seen==0 and 3 or b.sum>=5 and 2 or 1,c('˛Y„WBÍAƒFihLÛÍIjÔ“.'));return end
de(b);dc(b)
end
end,
[36]=function(K,g)
return function(e,G,r)local d,f=K.P(G,r,13)if e==1 then g.ball(d-2,f-4,1.4);g.ball(d+5,f-3,1.2);g.shape({d-11,f,d+10,f,d+10,f-8,d-11,f-1},2)elseif e==2 then g.lines(d-6,f-11,12,5,2);g.box(d-7,f-16,14,16);g.solid(d-8,f-18,16,2)elseif e==3 then g.path({d,f-11,d,f-16,d,f-11,d+4,f-10});g.ball(d,f-11,7,2);g.shape({d-11,f,d-10,f-14,d,f-23,d+10,f-14,d+11,f},1)
else g.ball(d,f-6,2);g.shape({d-12,f-9,d-9,f-16,d+9,f-16,d+12,f-9},4);g.box(d-12,f-9,24,9)end
K.flat(G-0.27,r-0.27,G+0.27,r+0.27,13,0);K.walls(G-0.27,r-0.27,G+0.27,r+0.27,0,13,{dark=3})end
end,
[37]=function(au,K,c,dr,g,a,af,L,R,E,db,eX,dc,de,e5,ct)
return function(b,f)local eW,bn,aV,dE,dF=db(b)a.text(16,f-4,c('ı S≈ˇ]')..b.bag..c(' ›j@i')..b.seen..c('  2'),410,18)
a.bold(16,f+20,b.blind>0 and c('–• ˇ ÈVFXU]')..b.blind or c('–•  ')..({c('K¡MJÙ'),c('KDMo∆Ù'),c('¡!')})[b.nx],410,19)
local aa='shop'..b.m..b.x..b.y..':'..b.o..b.d..b.blind..b.seen;for e in pairs(b.g)do aa=aa..','..e end
g.show('shop'..b.n..':'..#aa..aa:sub(1,22),4,134,475,492,function()local ah={}for n=1,6 do for l=1,6 do local eu=dr[b.m][n]:sub(l,l)local bJ=l*10+n
if l==b.x and n==b.y then ah[#ah+1]={l+n+0.2,1,l,n}end
if l==bn and n==aV then ah[#ah+1]={l+n+0.1,2,l,n}end
if n<6 and eu=='#'then ah[#ah+1]={l+n,3,l,n}elseif b.g[bJ]then ah[#ah+1]={l+n,4,l,n,b.g[bJ]}end
end end
table.sort(ah,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)
for U,u in ipairs(ah)do
local G,r=u[3]-0.5,u[4]-0.5;local d,o=K.P(G,r,0)if u[2]==1 then g.man(d,o+5,50,{coat=1,hat='cap'})elseif u[2]==2 then g.man(d,o+5,54,{coat=2,legs=1,belt=true,face=(dE-dF)<0 and-1 or 1,back=dE+dF<0,arms={22,60,-14,46}})elseif u[2]==3 then
for h=0,2 do K.round(G-0.28+h*0.28,r-0.1+h%2*0.2,5,h%2==0 and 4 or 3,34,44+h%2*5)end
K.flat(G-0.44,r-0.4,G+0.44,r+0.4,34,0)for h=1,2 do K.line({G-0.44,r+0.4,h*11,G+0.44,r+0.4,h*11});for k=0,4 do local l,n=K.P(G-0.36+k*0.18,r+0.4,h*11);g.box(l-2,n-6-k%2*2,4,5+k%2*2)end end
K.walls(G-0.44,r-0.4,G+0.44,r+0.4,0,34,{dark=3})else e5(u[5],G,r)end
end
for e in pairs(eW)do eX(E(e/10)-1,e%10-1)end
local A=dr[b.m][6]:find('D');K.line({A-0.85,5.15,0,A-0.15,5.15,0,A-0.15,5.85,0,A-0.85,5.85,0,A-0.85,5.15,0});for h=1,4 do K.line({A-0.85+h*0.14,5.2,0,A-0.85+h*0.14,5.8,0})end
K.line({A-1,5,0,A-1,6,0,A,6,0,A,5,0})for h=0,2 do local l,n=K.P(1+h*1.8,0,26);local k,p=K.P(2.2+h*1.8,0,26);for t=0,4 do local i,w=l+(k-l)*(t+0.5)/5,n+(p-n)*(t+0.5)/5;g.box(i-3,w-9-t%2*3,6,9+t%2*3)end;g.path({l,n,k,p});g.path({l,n+2,k,p+2})end
for h=0,1 do local l,n=K.P(0,1+h*2.2,20);local k,p=K.P(0,2.3+h*2.2,20);g.path({l,n,k,p,k,p-30,l,n-30,l,n,(l+k)/2,(n+p)/2,(l+k)/2,(n+p)/2-30});g.path({l,n-15,k,p-15})end
g.board(6,5,62)end,{38,23,240,206})local N=a.oy;a.oy=0
for e=1,4 do local l,n=b.x+({1,-1,0,0})[e],b.y+({0,0,1,-1})[e]
if not ct(b,l,n)then local d,w=240+(l-n)*38,206+(l+n-1)*23;a.hit(d-37,w-22,74,44,function(j,h)if j then local i,u=(j-240)/38,(h-206)/23;local k,p=E((i+u)/2)+1,E((u-i)/2)+1;if af(k-b.x)+af(p-b.y)==1 and not ct(b,k,p)then l,n=k,p end end
L(function()au.shelf.go(b,l,n)end)()
end,l..':'..n);if not(l==bn and n==aV)then a.g:polyline({d-30,w,d,w-18,d+30,w,d,w+18,d-30,w})end end
end
a.oy=N
a.text(16,480,c('–†ZjAKSqdFÀBÿƒ.'),448,17)a.btn(8,506,228,62,c('–ñ'),L(function()b.n=b.n+1;de(b);dc(b)end))
a.btn(244,506,228,62,c('–ëHﬂÈV ›')..b.coin,L(function()if b.coin>0 then b.coin,b.blind,b.n=b.coin-1,3,b.n+1;a.err=c('–úÈVBKQ~fIKu~œG–•‘¡ ¡^Q.')else a.err=c('–úÈ „CV.')end end))
a.btn(8,576,464,56,c('ıLƒI¡‹'),L(function()b.quit=1;R(0,c('ıPLƒÚ¡WBKAAÀ~AÁ.'))end))end
end,
[38]=function(bX,a,aj,ar,B,ai)
return function(d,f,e,t)local N=a.oy
if e>=6 then local x,m=B(t*1.5),B(t*0.85);a.cut(d-x,f-m,x*2,m*2);a.box(d-x,f-m,x*2,m*2);a.box(d-x+4,f-m+4,x*2-8,m*2-8)
if t>16 then for k=-1,1,2 do for h=0,5 do a.line(d+k*(x-8)-3,f-m+10+h*4,d+k*(x-8)+3,f-m+8+h*4)end end end
a.bold(d-x,f-(t>16 and 13 or 9),bX[e][1],x*2,t>16 and 22 or 15,true);return end
for h=0,1 do local j={};for l=0,20 do j[#j+1]=B(d+aj(l*0.31416)*(t-h));j[#j+1]=B(f+ai(l*0.31416)*(t-h)+N)end;a.g:polyline(j)end
if t>16 then
local j={};for l=0,35 do local k=l*ar/18*1;local i=l%2==0 and t-4 or t-1;j[#j+1]=B(d+aj(k)*i);j[#j+1]=B(f+ai(k)*i+N)end;a.g:polyline(j)end
a.bold(d-t,f-(t>16 and 12 or 8),bX[e][1],t*2,t>16 and 21 or 15,true)end
end,
[39]=function(bX,am,c,g,y,a,L,dC,ew,E)
return function(b,f)local ec={1,5,10,25,50,100,200}local function c6(s)return'$'..s//100 ..'.'..(s%100<10 and'0'or'')..s%100 end
local h=b.q[b.i];local ag,s=0,#b.put
for U,e in ipairs(b.put)do ag=ag+ec[e]end
g.show('till',8,92,471,362,ew)local N=a.oy;a.oy=0
a.Face.who(22,112,1.1,{name='buyer'..h[3],fem=h[3]==1 or h[3]==5,age=({45,12,33,74,38})[h[3]],craftId=9},b.bad>0 and 2 or nil)a.text(146,100,y(am.BUYER[h[3]]),224,17)a.text(146,130,c('–¶ ')..c6(h[1]),220,21);a.text(146,158,c('˝ ')..c6(h[2]),220,21)
a.text(16,254,c('¯  ')..c6(ag),330,19)for e,H in ipairs(b.put)do dC(30+(e-1)%14*32,304,H,H>=6 and 11 or 10+H)end
a.oy=N
f=352
for e=1,7 do local d,w=8+(e-1)%4*117,f+E((e-1)/4)*88;dC(d+56,w+40,e,e>=6 and 34 or 25+e*3);a.hit(d,w,112,82,L(function()if#b.put<14 then b.put[#b.put+1]=e end end),bX[e][1]..(e<6 and c(' ˘')or''))end
a.btn(359,f+92,113,74,c('–£'),L(function()b.put[#b.put]=nil end))a.btn(8,f+182,464,66,c('˙»ﬁ'),L(function()am.change(b,ag,s)end))if b.note then a.text(16,f+252,b.note,448,17,true)else a.text(16,f+252,c('¿ÀQRI')..b.i..c('  3'),448,17,true)end
end
end,
[40]=function(g,E,B)
return function(d,f,i,e,t)local q=i/2;local W,o=d+q,f+i-10
if e==1 then for h=0,4 do g.tree(B(W+({-18,14,-2,-26,26})[h+1]*i/84),B(o-({0,3,14,22,26})[h+1]*i/84),B((34+(t+h)%3*4)*i/84),(t+h)%3>0)end
elseif e==2 then g.tree(B(d+i*0.82),B(f+i*0.62),B(i*0.3));g.water(W,f+q+4,i*0.38,i*0.24)
elseif e==3 then g.house(W-i*0.06,o,i*0.42);if t%2==0 then g.tree(B(d+i*0.86),B(o),B(i*0.34))end;if i>70 then g.house(W+i*0.08,o-i*0.36,i*0.3)end
elseif e==4 then g.hill(W-8,o,i*0.34,i*0.3);g.hill(W+i*0.14,o-i*0.22,i*0.28,i*0.26)
elseif e==5 then for h=0,5 do g.wheat(d+i*(0.22+h%3*0.28),f+i*(0.46+E(h/3)*0.42))end
else for h=0,2 do local l,n=d+i*(0.25+h*0.24),f+i*(0.4+(h+t)%3*0.2);g.path({l-6,n,l-3,n-7,l,n,l+3,n-8,l+6,n})end end
end
end,
[41]=function(am,bY,c,g,a,L,F,E,eE)
return function(b,f)local i=E(460/b.w);local aX,X=240-E(i*b.w/2),118
local e6=b.gig==nil and bY.current and(bY.current.roleId==61 or bY.current.roleId==62 or bY.current.roleId==63)b.seed=b.seed or b.x*7+b.y*3+F(50)a.text(16,f-4,c('¿H ‡JŸ]')..b.left,410,20)g.show('seek'..b.w..':'..b.seed,4,X-2,475,X+b.w*i+2,function()
for n=b.w,1,-1 do for l=1,b.w do local t=(l*11+n*17+l*n*5+b.seed)%12
local e=e6 and(t<7 and 3 or t<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[t+1]eE(aX+(l-1)*i,X+(n-1)*i,i,e,t)end end
for e=0,b.w do for h=0,b.w*4-1 do g.path({aX+e*i,X+h*i/4+3,aX+e*i,X+h*i/4+11});g.path({aX+h*i/4+3,X+e*i,aX+h*i/4+11,X+e*i})end end
end)local N=a.oy;a.oy=0
for n=1,b.w do for l=1,b.w do
local d,w=aX+(l-1)*i,X+(n-1)*i;local e=l*10+n;local r=b.t[e]if r then local q=d+E(i/2);local m=w+E(i/2)-24;a.cut(q-22,m-4,44,52);a.box(q-20,m,40,34);a.box(q-18,m+2,36,30);a.ink(q-2,m+34,4,14);a.bold(q-20,m+5,tostring(r),40,23,true)
else a.hit(d,w,i,i,L(function()am.dig(b,l,n)end),l..':'..n)end
end end
a.oy=N
local ao=X-18+b.w*i+12
a.wrap(b.n==0 and c('¯OC“C^L=]·Ì&SV[„Ù')or c('–ßrEo·“]D„EUzE+XÁ.'),ao,444,22,2)
end
end,
[42]=function(as,ab)
return function(k)local h,a_,e={{k.x,k.y,k.t,k.up or 0,0}},{},1
while h[e]do
local i=h[e];e=e+1
for A=1,6 do
local d,f,G=i[1]+({1,-1,0,0,0,0})[A],i[2]+({0,0,1,-1,0,0})[A],0
if A==6 then G=i[4]+1 end
if d>=1 and d<=ab and f>=1 and f<=ab and(A<6 or d==k.gx and f==1)and i[3]+1<=30 then
if G==2 then return i[5]+1 end
local aa=((i[3]+1)*100+d*10+f)*2+G
if not a_[aa]and not as.seen(k,d,f,i[3]+1)then a_[aa]=true;h[#h+1]={d,f,i[3]+1,G,i[5]+1}end
end
end
end
end
end,
[43]=function(J,as,c,ab,a,af)
return function(d,f,cM)local k=a.Prison.e
if not k or k.over then return false end
if not cM and(af(d-k.x)+af(f-k.y)>1 or d<1 or d>ab or f<1 or f>ab)then return false end
if cM and not(k.x==k.gx and k.y==1)then a.err=c('˜+JBwLTyIEÍ¡A D@.');return false end
return J.tx(function()local eG=as.guard(k,k.t)
local bn,aV=k.x,k.y
k.t=k.t+1;k.x,k.y=d,f;k.say=nil
if cM then k.up=(k.up or 0)+1 else k.up=nil end
if k.up==2 then k.over,k.win=true,true;k.say=c('˛Yˆ[”YËBoj⁄I«SG¿E DeƒuE√*AÏ ÏZ.');return true end
local i=as.seen(k,d,f,k.t)local o=as.guard(k,k.t)if aV==k.gr and f==aV and d==eG and o==bn then i=3 end
if i then
if k.left>0 then k.left=k.left-1;k.up=nil;k.say=i==3 and c('–ßfU*‡ÒU~ÃFhJ[AƒG¿HyÔe*NWC”y¡.')or c('–õuH¡uEjÔiDÛDYZFAj‘Í~Ôe*NWCKÍ⁄.')
else k.over=true;k.say=i==3 and c('˚˛BwJr?¸ –ßfU*Up~‘AD@d.')or c('–õ ‡ÒU~ÃFÍƒ[A„C≈X~G‰÷B@.')end
elseif k.t>=30 then k.over=true;k.say=c('¯EKLRFﬁ~ YYWBK—ä¡ÔfuLyTÛK=AœN.')end
return true
end)end
end,
[44]=function(as,K,ab,g,af)
return function(k)local ah={}local eF,eH,eD=as.guard(k,k.t)for f=1,ab do for d=1,ab do
if d==k.x and f==k.y and not(k.over and k.win)then ah[#ah+1]={d+f+0.2,1,d,f}end
if d==eF and f==eH then ah[#ah+1]={d+f+0.1,2,d,f}end
if k.box[d*10+f]then ah[#ah+1]={d+f+(0.3),3,d,f}end
end end
table.sort(ah,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)for U,u in ipairs(ah)do
local G,r=u[3]-0.5,u[4]-0.5;local d,o=K.P(G,r,0)if u[2]==1 then g.man(d,o-(k.up==1 and 26 or-4)-(k.box[u[3]*10+u[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=k.up and{8,100,-8,92}or nil})
elseif u[2]==2 then local A=eD;g.man(d,o+4,48,{coat=1,hat='helm',face=A,belt=true,arms={14,60,-14,46},hold=function(Y,O)g.limb(Y(16*A),O(48),1,Y(20*A),O(104),0.7,1)end})else K.line({G-0.1,r+0.42,0,G-0.1,r+0.42,15});K.flat(G-0.42,r+0.02,G+0.2,r+0.42,15,0);K.walls(G-0.42,r+0.02,G+0.2,r+0.42,0,15,{dark=3});K.flat(G+0.06,r-0.3,G+0.42,r+0.02,22,0);K.walls(G+0.06,r-0.3,G+0.42,r+0.02,0,22,{dark=3})end
end
local T={}for e=1,2 do local l,n=as.light(k,e,k.t);T[e]={l,n}end
local function bA(d,f)for e=1,2 do if af(T[e][1]-d)+af(T[e][2]-f)<=1 then return true end end end
for f=1,ab do for d=1,ab do if bA(d,f)then for h=0,1 do local A=0.03+h*0.04
if not bA(d+1,f)then K.line({d-A,f-1,0,d-A,f,0})end;if not bA(d-1,f)then K.line({d-1+A,f-1,0,d-1+A,f,0})end
if not bA(d,f+1)then K.line({d-1,f-A,0,d,f-A,0})end;if not bA(d,f-1)then K.line({d-1,f-1+A,0,d,f-1+A,0})end
end end end end
for f=1,ab do for d=1,ab do
local dP=false;for e=1,2 do if af(T[e][1]-d)+af(T[e][2]-f)<=1 then dP=true end end
if not dP then for h=0,3 do local u=h/4+0.1;K.line({d-1+u,f-1,0,d-1+u,f,0})end end
end end
local bQ,bR=K.P(k.gx-0.5,0,0);for h=-1,1 do g.path({bQ+h,bR,bQ+h+2,bR-30,bQ+h,bR-64})end;for h=1,5 do g.path({bQ-3,bR-h*10,bQ+5,bR-h*10-2})end
local be,bf=K.P(0,0,0)g.ball(be,bf-84,5,2);g.box(be-16,bf-92,32,20);g.shape({be-24,bf-92,be,bf-112,be+24,bf-92},4);g.lines(be-12,bf-72,24,80,4);g.box(be-12,bf-72,24,78)
for e=0,27 do for i=1,2 do local u=e/4;local d,f=K.P(i==1 and u or 0,i==1 and 0 or u,56);g.path({d-3,f-6,d+3,f-1});g.path({d+3,f-6,d-3,f-1})end end
for i=1,2 do for w=1,5 do K.line(i==1 and{0,0,w*9,ab,0,w*9}or{0,0,w*9,0,ab,w*9});for e=0,13 do local u=(e+w%2*0.5)/2;K.line(i==1 and{u,0,w*9-9,u,0,w*9}or{0,u,w*9-9,0,u,w*9})end end end
g.board(ab,ab,56)end
end,
[45]=function(as,av,aK,c,ab,ds,dt,g,bw,a,cy)
return function()local k=a.Prison.e
if not k then a.screen='prison';return end
if not k.over and bw.gate('escape')then return end
a.header(c('–¢ˆsÕ*p'),k.over and(k.win and c('')or c(''))or c('ENVBXU]').. 30-k.t)
g.show('yard'..k.t..':'..k.x..k.y..k.o[1]..k.o[2]..k.gx..(k.up or 0)..(k.over and 1 or 0),8,88,471,486,function()cy(k)end,{av,aK,ds,dt})if a.dry then return end
if not k.over then
local N=a.oy;a.oy=0
local function ao(d,f)return ds+(d-f)*av,dt+(d+f-1)*aK end
for n=1,ab do for l=1,ab do if as.seen(k,l,n,k.t+1)then local d,f=ao(l,n);for h=0,1 do a.line(d-9,f-5+h,d+9,f+5+h);a.line(d+9,f-5+h,d-9,f+5+h)end end end end
for e=1,4 do local G,r=k.x+({1,-1,0,0})[e],k.y+({0,0,1,-1})[e]if G>=1 and G<=ab and r>=1 and r<=ab then local d,f=ao(G,r);for h=0,1 do a.g:polyline({d-24+h,f,d,f-14+h,d+24-h,f,d,f+14-h,d-24+h,f})end;a.hit(d-31,f-18,62,36,function()as.go(G,r)end,G..':'..r)end end
a.oy=N
end
if k.over then a.wrap(k.say,470,444,28,4);a.btn(8,620,464,70,k.win and c('–ë»Ì')or c('–† '),function()a.Prison.escaped(k.win)end);return end
a.wrap(k.say or k.x==k.gx and k.y==1 and c('ıL¡ËÂ«SG˝BXBoD@FyÚWCh¡MNÙ')or c('–†ZÓ]ÀBÿƒG˛∆]jPf Mo=ˆˇs X.'),478,410,22,3)
bw.mark('escape',440,478)a.btn(8,560,464,64,c('¿L»X'),function()as.go(k.x,k.y)end)a.btn(8,632,464,64,(k.up==1 and c('–ïˇ¡ !')or c('–õ’IoD@')),function()as.go(k.x,k.y,true)end)
end
end,
[46]=function(g)
return function(aC)g.show('hall'..aC,8,172,471,432,function()if aC~=2 then
for k=-1,1,2 do local d=240+k*222;g.solid(d-9,206,18,12);for e=0,2 do g.box(d-12,224+e*40,24,16)end;g.lines(d-6,218,12,190,3);g.box(d-6,216,12,194)end
for e=0,2 do local f=230+e*40;g.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},e==1 and 2 or 1)end
end
g.solid(8,410,464,4);for e=0,15 do g.path({8+e*31,432,60+e*24,414})end
local ef={'cap','bowler',false,'scarf','cap',false,'top'}for ay=0,1 do for e=0,8-ay%2 do
local d,w=24+e*54+ay%2*27,412-ay*44;local s=e*5+ay*3
g.man(d,w,128,{coat=s%3==0 and 4 or s%3==1 and 2 or 3,legs=2,hat=ef[s%7+1]or nil,fem=s%7==3,face=d<240 and 1 or-1,arms=s%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for k=-1,1 do local d=240+k*150;g.ball(d,194,6,2);g.shape({d-24,192,d-8,180,d+8,180,d+24,192},1);for e=-2,2 do g.path({d+e*10,200,d+e*17,216})end end
g.mark({8,172,471,172,471,180,8,180})end)end
end,
[47]=function(bt,F)
return function(b)local e=b.kind[b.i]b.tip=nil
if e==1 then
local A;repeat A=F(#bt)until A~=b.last;b.last=A
local x=2+F(#bt[A]-2);b.doc,b.wr,b.bad=A,x,bt[A][x][1]
elseif e==2 then
b.num,b.put={},{}local aG={}for h=1,6 do local s=1+F(b.lv==1 and 3 or 4);b.num[h]=s;for U=1,s do aG[#aG+1]=h end end
while#aG>24 do local h=aG[#aG];if b.num[h]>1 then b.num[h]=b.num[h]-1 end;aG[#aG]=nil end
if b.lv==1 then b.put=aG else while#aG>0 do b.put[#b.put+1]=table.remove(aG,F(#aG))end end
b.bad=F(6);b.off=b.num[b.bad]<=1 and 1 or F(2)==1 and 1 or-1
else b.pic,b.dif,b.bad=F(2),F(5),F(6)end
end
end,
[48]=function(g)
return function(e,d,o)
if e==1 then g.path({d-13,o-9,d+13,o-9});g.path({d-13,o-25,d+13,o-25});g.shape({d-10,o,d-14,o-10,d-14,o-24,d-10,o-34,d+10,o-34,d+14,o-24,d+14,o-10,d+10,o},3)elseif e==2 then g.path({d-15,o-15,d+15,o-15});g.path({d-15,o-2,d+15,o-28});g.box(d-16,o-30,32,30)
elseif e==3 then g.shape({d-5,o-27,d-9,o-35,d,o-31,d+9,o-35,d+5,o-27},2);g.path({d-6,o-26,d+6,o-26});g.shape({d-15,o,d-16,o-14,d-5,o-27,d+5,o-27,d+16,o-14,d+15,o},4,1)elseif e==4 then g.solid(d-3,o-39,6,5);g.box(d-6,o-17,12,10);g.shape({d-10,o,d-11,o-20,d-4,o-27,d-4,o-35,d+4,o-35,d+4,o-27,d+11,o-20,d+10,o},3)
elseif e==5 then g.path({d,o-18,d,o-26,d,o-18,d+6,o-16});g.ball(d,o-18,12,2);g.ball(d-8,o-33,4);g.ball(d+8,o-33,4);g.ball(d,o-18,15,3);g.shape({d-12,o,d-8,o-7,d+8,o-7,d+12,o},1)else g.solid(d-10,o-12,20,4);g.shape({d-10,o-4,d-9,o-25,d+9,o-25,d+10,o-4},3);g.ball(d,o-4,18,2,4)end
end
end,
[49]=function(g)
return function(d,f,x,m,cg,aL)local o=f+m-22;local q=d+x/2
if cg==1 then
local Y=q-4
if aL~=1 then g.path({Y-50,o-26,Y-50,o-52,Y-34,o-46,Y-50,o-41})else g.path({Y-50,o-26,Y-50,o-52})end
for e=0,aL==2 and 2 or 3 do g.ball(Y-30+e*18,o-10,4,2)end
g.shape({Y-60,o-22,Y+58,o-22,Y+46,o,Y-46,o},4)
g.solid(Y-4,o-56,14,5);if aL==3 then g.solid(Y+18,o-52,12,5);g.box(Y+18,o-52,12,18)end
g.box(Y-4,o-56,14,22)g.lines(Y-30,o-34,62,12,4);g.box(Y-32,o-34,66,12)local i=aL==4 and-1 or 1
for e=0,2 do g.ball(Y+4+i*(8+e*16),o-64-e*4,6+e*2,2,5+e)end
for e=0,aL==5 and 1 or 2 do local j={};for h=0,14 do j[#j+1]=d+14+h*(x-28)/14;j[#j+1]=o+4+e*5+(h%2)*3 end;g.path(j)end
else
local Y=q+10
if aL~=1 then g.box(Y+12,o-60,8,16)end
g.shape({Y-34,o-38,Y,o-62,Y+34,o-38},4)for e=0,aL==2 and 1 or 2 do g.solid(Y-22+e*17,o-30,9,12)end
g.box(Y-28,o-38,56,34)g.path({q-60,o-4,q-60,o-18});if aL==3 then g.shape({q-74,o-16,q-60,o-48,q-46,o-16},3)else g.ball(q-60,o-30,15,3)end
g.shape(g.soft({d+8,f+m-12,d+30,o-6,q,o-10,d+x-30,o-4,d+x-8,f+m-12}),2)local l,n=d+x-36,f+30
g.ball(l,n,8,2);for e=0,aL==4 and 6 or 7 do local k=e*math.pi/4;g.path({l+math.cos(k)*12,n+math.sin(k)*12,l+math.cos(k)*19,n+math.sin(k)*19})end
for e=0,aL==5 and 0 or 1 do local G,r=d+30+e*26,f+26+e*10;g.path({G-8,r-4,G-4,r-7,G,r,G+4,r-7,G+8,r-4})end
end
g.path({d+7,f+7,d+x-7,f+7,d+x-7,f+m-7,d+7,f+m-7,d+7,f+7})local j={};local function b4(cw,cx,d7,d8,s)for e=0,s-1 do for h=0,1 do local u=(e+h/2)/s;local N=h==0 and 0 or 3;j[#j+1]=cw+(d7-cw)*u+(cx==d8 and 0 or(cw>q and-N or N));j[#j+1]=cx+(d8-cx)*u+(cw==d7 and 0 or(cx>f+m/2 and-N or N))end end end
b4(d,f,d+x,f,18);b4(d+x,f,d+x,f+m,11);g.path(j);local k={j[#j-1],j[#j]};j={}b4(d+x,f+m,d,f+m,18);b4(d,f+m,d,f,11);j[#j+1]=d;j[#j+1]=f;g.path(j)end
end,
[50]=function(bt,ee,c,g,y,a,cH,E,aN,e1)
return function(b,f)local e=b.kind[b.i]a.text(16,f-4,c('˜ ')..b.i..c('  3 ¬∑  ')..b.miss..c('  2'),410,19)
local N=a.oy
if e==1 then
local A=bt[b.doc];a.oy=0
g.show('desk',8,122,471,640,function()g.shape({36,118,36,142,44,146,50,140,50,124},2)g.shape({440,126,440,158,468,158},4);g.shape({12,126,440,126,468,158,468,636,12,636},2)end)a.bold(60,134,y(A[1]),370,23);a.line(28,172,452,172)
for h=1,6 do local aJ=176+(h-1)*75
a.text(26,aJ+12,h..'.',30,20);a.wrapAt(y(h==b.bad and A[b.wr][2]or A[2][h]),60,aJ+12,392,26,2)if h<6 then a.line(28,aJ+74,452,aJ+74)end
a.hit(12,aJ,456,74,cH(b,h),'line')end
elseif e==2 then
a.text(16,f+18,c('˜ÍCKAW◊d.'),410,18)
a.oy=0
local aa='store';for U,r in ipairs(b.put)do aa=aa..r end
g.show(aa,8,134,471,400,function()for t=0,2 do local o=208+t*84
for h=1,8 do local r=b.put[t*8+h];if r then aN(r,54+(h-1)*53,o)end end
g.lines(20,o,440,7,3);g.box(20,o,440,7)end
for k=0,1 do g.box(12+k*446,140,10,256)end
g.slope(22,142,436,250,34)end)for h=1,6 do local d,w=8+(h-1)%2*236,412+E((h-1)/2)*76
a.box(d,w,228,70);a.text(d+12,w+24,y(ee[h]),130,21);a.bold(d+150,w+18,tostring(b.num[h]+(h==b.bad and b.off or 0)),66,30,true)a.hit(d,w,228,70,cH(b,h),'line')
end
else
a.text(16,f+18,c('¿⁄I+Dˇ‹XoKRSG˛S?'),410,18)a.oy=0
g.show('stamps'..b.pic..b.dif..b.bad,4,136,475,620,function()for h=1,6 do e1(12+(h-1)%2*232,142+E((h-1)/2)*160,222,146,b.pic,h==b.bad and b.dif or nil)end end)
for h=1,6 do a.hit(12+(h-1)%2*232,142+E((h-1)/2)*160,222,146,cH(b,h),'line')end
end
a.oy=N
end
end,
[51]=function(am,c,g,y,a,ep,dw,af,L,V,R,E,S,d4)
return function(b,f)if not b.l then b.l,b.r={},{};for e=1,#b.w do b.l[e],b.r[e]=b.at and b.at[e]==-1 or false,b.at and b.at[e]==1 or false end;b.at=nil end
local ce,ag=b.need[b.i],0
for e,x in ipairs(b.w)do ag=ag+(b.r[e]and x or 0)-(b.l[e]and x or 0)end
a.bold(16,f-6,c('¿ ')..b.i..c('  3: ')..y(am.DRUG[b.drug[b.i]])..', '..ce..c(' '),410,22)local A=ag-ce;local a2=A==0 and 0 or V(A*2,-24,24);if A~=0 and af(a2)<6 then a2=A>0 and 6 or-6 end
local N=a.oy;a.oy=0
local aa,cl='scale'..a2..':'..ce,{}local function cf(i)return i<0 and 112 or 368,298+i*a2 end
for i=-1,1,2 do
local d,o=cf(i);local bU=i<0 and b.l or b.r;local ao=d-(i<0 and 26 or 74)for e=1,#b.w do if bU[e]then aa=aa..(i<0 and'l'or'r')..e;cl[#cl+1]={ao+dw[e]/2,o,e};ao=ao+dw[e]+3 end end
end
g.show(aa,8,122,471,432,function()for U,u in ipairs(cl)do d4(u[1],u[2],u[3],1)end
do local d,o=cf(-1);local m=14+S(ce,40)*0.5;for h=0,6 do g.path({d-72+h*6,o-3-h%3*3,d-71+h*6,o-3-h%3*3})end;g.shape(g.soft({d-80,o,d-62,o-m*0.7,d-54,o-m,d-46,o-m*0.8,d-30,o}),2)end
for i=-1,1,2 do local d,o=cf(i)g.shape({d-88,o,d+88,o,d+88,o+4,d-88,o+4},2)g.shape(g.soft({d-84,o+4,d+84,o+4,d+50,o+24,d-50,o+24}),3)g.ball(d,o+25,5)end
g.path({240,168,240-a2*1.1,246});g.ball(240,168,9,2);g.ball(240,168,14,3)for h=-4,4 do local k=h*0.1;g.path({240+math.sin(k)*82,168+math.cos(k)*82,240+math.sin(k)*(h==0 and 98 or 91),168+math.cos(k)*(h==0 and 98 or 91)})end
for i=-1,1,2 do local d,o=cf(i);local a7=168+i*a2
g.ball(d,a7,6,2)g.shape({240,160,240+i*60,160+i*a2*0.45,d,a7-4,d,a7+4,240+i*60,174+i*a2*0.45,240,178},3)for h=-1,1 do local dG=d+h*80;local s=10;for k=0,s-1,2 do g.path({d+(dG-d)*k/s,a7+6+(o-a7-6)*k/s,d+(dG-d)*(k+1.2)/s,a7+6+(o-a7-6)*(k+1.2)/s})end end
end
g.ball(240,148,7);g.shape({234,160,246,160,249,372,231,372},3);g.box(224,366,32,8);g.box(216,374,48,8)g.ball(240,402,4);g.box(196,390,88,24);g.lines(168,382,144,40,4);g.box(166,382,148,40)g.limb(66,352,4,88,388,6,2);g.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for h=0,2 do local d=366+h*34;g.solid(d-5,360+h%2*8,10,6);g.box(d-9,392,18,14);g.shape({d-13,422,d-13,382+h%2*6,d-5,374+h%2*6,d-5,366+h%2*8,d+5,366+h%2*8,d+5,374+h%2*6,d+13,382+h%2*6,d+13,422},h==1 and 4 or 3)end
g.lines(8,422,463,8,3);g.path({8,422,471,422})
end)for U,u in ipairs(cl)do local e=u[3];a.bold(u[1]-20,u[2]-ep[e]*0.32-8,tostring(b.w[e]),40,e==1 and 12 or 14,true)end
a.text(8,436,A==0 and c('ıyijLÚHd.')or A<0 and c('–õ…[BRÙ')or c('¿N…[BRÙ'),464,19,true)
local s=#b.w;local a8=E(224/s)g.show('weights'..s,8,486,471,560,function()for i=0,1 do for e=1,s do d4(8+i*236+(e-0.5)*a8,552,e,1.15)end end end)for i=0,1 do local bU=i==0 and b.l or b.r;local aX=8+i*236
a.text(aX,462,i==0 and c('˛‘HÀ')or c('¯'),228,17,true)
for e,x in ipairs(b.w)do local d=aX+(e-1)*a8+2
if bU[e]then a.cut(d,486,a8-4,70);a.text(d,512,c(' '),a8-4,13,true)end
a.box(d,484,a8-4,108);a.bold(d,562,x..c(' '),a8-4,19,true)a.hit(d,484,a8-4,108,L(function()bU[e]=not bU[e]end),(i==0 and'left 'or'right ')..e)
end
end
a.btn(8,604,464,62,c('ı»ÂDÀ'),L(function()b.miss=b.miss+af(A);b.i=b.i+1;for e=1,s do b.l[e],b.r[e]=false,false end
if b.i>3 then
b.i=3
if b.miss==0 then R(3,c('¿ePR RFHÕ*ApÁ*Hÿ+D„√F+„E+rd.'))
elseif b.miss<=2 then R(2,c('–ß-I≈E˘G–ë„dPeR -IKÙ'))elseif b.miss<=7 then R(1,c('¿hŸI+»—çt˚ˆˇ¸.'))
else R(0,c('¿ePƒP DG–ëHWVFQE„dWCR ŒE÷T.'))end
end
end))a.oy=N
end
end,
[52]=function(am,av,aK,K,c,g,a,af,L,R,E)
return function(b,f)
local a0=a.Jobs.current and a.Jobs.current.craftId==8 or b.gig~=nil
a.text(16,f-4,c('¿ ')..#b.p..c('  ')..b.all..c(' ›UWq ')..b.back,410,18)local b0,b1=240+(b.h-b.w)*E(av/2),176
local cm={};for e,H in ipairs(b.p)do cm[H]=e end
local bI=b.p[#b.p]local aa=(a0 and'f'or's')..b.w..b.h..b.best[1]..b.best[#b.best]..':'..table.concat(b.p,'.')local function a3(H)return(H-1)%b.w,E((H-1)/b.w)end
g.show(aa,4,116,475,520,function()local cG={};for H=1,b.w*b.h do cG[H]=H end
table.sort(cG,function(l,n)local G,r=a3(l);local i,u=a3(n);if G+r~=i+u then return G+r>i+u end;return l>n end)
for U,H in ipairs(cG)do
local G,r=a3(H);local d,o=K.P(G+0.5,r+0.5,0);local t=(G*7+r*13+b.best[1])%11
if H==bI then g.man(d,o+8,56,{coat=1,hat=a0 and'bowler'or'cap',legs=2})elseif b.free[H]==1 and not cm[H]then
if a0 then for l=2,0,-1 do for n=2,0,-1 do local i,u=K.P(G+0.2+l*0.3,r+0.2+n*0.3,0);g.wheat(i,u+4)end end
else g.path({d-4,o-23,d+4,o-23});g.shape({d-8,o-14,d-8,o-27,d-4,o-31,d+4,o-31,d+8,o-27,d+8,o-14},3);g.solid(d-1,o-14,3,14)end
elseif b.free[H]==0 then
if not a0 and t%4~=3 then
local w=24+t%3*9
if t%2==0 then K.gable(G+0.14,r+0.14,G+0.86,r+0.86,w,18,t%4==0 and'v'or'u')else K.hip(G+0.14,r+0.14,G+0.86,r+0.86,w,16)end
K.walls(G+0.14,r+0.14,G+0.86,r+0.86,0,w,{nl=3,nr=0,fl=w>30 and 2 or 1,w=3,dark=3})elseif t%3==0 then
for h=0,2 do local i,u=K.P(G+0.2+h*0.1,r+0.86-h*0.04,0);g.path({i-2,u,i-3,u-10,i,u,i+2,u-12})end
g.water(d,o,av*0.62,aK*0.6)else for U,h in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do K.tree(G+h[1],r+h[2],h[3]+t%3*3,(t+h[3])%4~=0)end end
end
end
for e,H in ipairs(b.p)do
local G,r=a3(H);G,r=G+0.5,r+0.5
local l,n=b.p[e-1],b.p[e+1];local a9,bl,ba,bm
if l then local i,u=a3(l);a9,bl=G-0.5-i,r-0.5-u end
if n then local i,u=a3(n);ba,bm=i-G+0.5,u-r+0.5 end
if not a9 then a9,bl=ba or 1,bm or 0 end;if not ba then ba,bm=a9,bl end
for h=-2,2 do if a0 or af(h)==2 then
local u=h*(a0 and 0.18 or 0.12);local dU,dQ,cc,dR=-bl*u,a9*u,-bm*u,ba*u
local cs=a9~=ba or bl~=bm
K.line({G+dU-a9*(l and 0.5 or 0.1),r+dQ-bl*(l and 0.5 or 0.1),0,G+dU+(cs and cc or 0),r+dQ+(cs and dR or 0),0,G+cc+ba*(n and 0.5 or 0.1),r+dR+bm*(n and 0.5 or 0.1),0})
end end
if not a0 then K.line({G-0.08,r,0,G+0.08,r,0})end
end
for e=0,b.w do for h=0,b.h*3-1 do K.line({e,h/3+0.08,0,e,h/3+0.25,0})end end
for e=0,b.h do for h=0,b.w*3-1 do K.line({h/3+0.08,e,0,h/3+0.25,e,0})end end
K.line({0,b.h,0,0,0,0,b.w,0,0})K.walls(0,0,b.w,b.h,-14,0,{dark=3})
end,{av,aK,b0,b1})local N=a.oy;a.oy=0
local function dJ(H)return L(function()am.pass(b,H,cm,a0)end)end
a.hit(b0-b.h*av,b1,(b.w+b.h)*av,(b.w+b.h)*aK,function(d,w)if not d then return end
local j,h=(d-b0)/av,(w-b1)/aK;local l,n=E((j+h)/2),E((h-j)/2)if l>=0 and l<b.w and n>=0 and n<b.h and b.free[1+l+n*b.w]==1 then dJ(1+l+n*b.w)()end
end,'board')for H=1,b.w*b.h do if b.free[H]==1 then
local G,r=a3(H);local d,w=b0+(G-r)*av,b1+(G+r+1)*aK
a.hit(d-E(av/2),w-aK/2,av,aK,dJ(H),'cell')local l,n=a3(bI);if not cm[H]and af(l-G)+af(n-r)==1 then for h=0,1 do a.g:polyline({d-34+h,w,d,w-24+h,d+34-h,w,d,w+24-h,d-34+h,w})end end
end end
a.oy=N
a.btn(8,560,464,60,c('˙Dﬂ·'),L(function()R(b.all-#b.p<=2 and 1 or 0,c('˙DJŸIV]')..b.all-#b.p..'. '..c('‰BSFt—çtqd.'))end))
end
end,
[53]=function(c,g,a,L,ey,R,E,I,S,d5)
return function(b,f)local cT=E(I(0,a.Odds.s(1)-5)/2)+(a.Odds.has('pack')and 2 or 0);local dB=b.cap+cT
local ag,at,bd=0,0,{}for e=1,#b.w do if b.on[e]==1 then ag=ag+b.w[e]elseif b.on[e]==0 then at=at+1 end end
a.bold(16,f-6,b.trip>b.trips and c('–õ ')or c('–† ')..b.trip..c('  ')..b.trips,190,22)a.bold(200,f-6,ag..c('  ')..dB..c(' '),220,22)a.text(16,f+20,(at>0 and c('ıEpCˇU]')..at or c('˝puDF&NÙ'))..(cT>0 and c(' ¬∑P^~ÕF=RPCo')..cT or''),410,17)
local N=a.oy;a.oy=0
local function dZ(x)return 34+E(x*0.72)end
local d,ay,cJ=74,0,{}local aa='load'for e=1,#b.w do aa=aa..b.on[e]..b.w[e];if b.on[e]==1 then local i=dZ(b.w[e])if ay==0 and d+i>410 then ay,d=1,74 end
local o=290
if ay==1 then for U,n in ipairs(cJ)do if n[1]<d+i and n[1]+n[2]>d then o=S(o,290-n[2])end end else cJ[#cJ+1]={d,i}end
bd[#bd+1]={d+i/2,o,i,e};d=d+i+3
elseif b.on[e]==0 then bd[#bd+1]={8+((e-1)%6+0.5)*77,476+E((e-1)/6)*88,dZ(b.w[e]),e}end end
g.show(aa,4,128,475,572,function()table.sort(bd,function(l,n)if l[2]~=n[2]then return l[2]<n[2]end;return l[4]<n[4]end)
for U,u in ipairs(bd)do ey(u[1],u[2],u[3])end
d5(196,341,34);d5(276,341,34)g.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for h=0,1 do g.box(62+h*354,240,8,50)end
g.solid(68,298,12,8);g.box(84,297,22,11)
g.solid(58,290,372,4);for e=1,5 do g.path({60+e*61,294,60+e*61,316})end;g.box(60,294,368,22)g.ball(466,312,6,1);g.shape({428,300,464,308,464,316,428,314},1)g.ball(446,367,8,1);g.solid(443,314,6,48);g.solid(74,316,6,59);g.solid(66,372,22,4)
g.lamp(34,374,150)g.path({180,376,180,190,300,190,300,376});for e=0,5 do g.lines(184,194+e*30,112,27,9)end;g.mark({180,376,180,190,300,190,300,376})for e=0,18 do g.path({6+e*26,166,6+e*26,376})end
g.lines(4,134,471,30,5);g.box(4,164,471,6)
g.path({4,376,475,376})for t=0,6 do for e=0,11 do local l,n=14+e*40+t%2*20,392+t*27;g.path({l-9,n+2,l-4,n,l+5,n,l+9,n+2})end end
end)for U,u in ipairs(bd)do local e,i=u[4],u[3]a.bold(u[1]-i/2,u[2]-i*0.5-(i>50 and 10 or 8),tostring(b.w[e]),i,i>50 and 18 or 14,true)
local x=b.on[e]==1 and i or 76;local m=b.on[e]==1 and i or 86
a.hit(u[1]-x/2,u[2]-m,x,m,L(function()if b.on[e]==1 then b.on[e]=0 elseif ag+b.w[e]>dB then a.err=c('˙I=ﬁˆˇChƒ◊] ')..ag+b.w[e]..c(' .')else b.on[e]=1 end
end),(b.on[e]==1 and'off 'or'crate ')..e)end
a.oy=N
a.btn(8,562,464,62,c('˙Nﬂh˘'),L(function()if ag==0 then a.err=c('ı —Ñ¡Pﬂ&ÎJÃ.');return end
for e=1,#b.w do if b.on[e]==1 then b.on[e]=2 end end
b.trip=b.trip+1
if at==0 then R(b.trip-1<=b.trips and 3 or ag<=b.cap/2 and 2 or 1,b.trip-1<=b.trips and c('˝puDF&I·˘G–•uLyTJ ˇA…iAYBKJ «À.')or c('–£’Ú¡Fÿ—Ñ¡ qKO “O*.'))
elseif b.trip>b.trips+1 then R(at<=2 and 1 or 0,c('˙DJŸIˇU]')..at..c('G¯BO ÏCMDe‹Ï+V.'))elseif b.trip>b.trips then a.err=c('–†i√~rG–£Up~A—Ñ¡Bˇ¡WBX.')end
end))end
end,
[54]=function(di,am,c,bZ,ek,g,el,em,y,a,L,F,R,E,aN,I)
return function(b,f)
local dM=am.ILL[b.ill];b.who=b.who or F(900)local a_={};for U,i in ipairs(b.seen)do a_[i]=true end
local da=b.max-#b.seen
a.text(16,f-4,da>0 and c('–úÿ”ﬂˇ¡]')..da or c('ı”i√~rFKBQ.'),410,19)
local N=a.oy;a.oy=0
g.show('office',8,116,471,322,function()g.mark(g.oval(113,226,76,94,24));g.mark({18,326,36,300,80,288,146,288,190,300,206,326})g.shape({206,168,190,184,206,186},2);g.shape(g.soft({204,124,464,124,464,232,204,232},2),2)
for e=0,2 do aN(4,336+e*27,300)end
g.path({226,296,262,288});for e=0,2 do g.path({232,292+e*3,270,284+e*3})end;g.shape({214,300,226,278,288,278,282,300},2)g.solid(298,290,14,10);g.path({306,290,318,264})g.lines(200,302,271,5,2);g.box(198,300,276,8);g.slope(206,308,264,14,8)
for t=0,4 do for e=0,t do local l=11-t*1.6;g.solid(440-(t*(l+4))/2+e*(l+4)-l/2,242+t*10,l,I(3,l*0.7))end end;g.box(410,236,58,62)g.path({8,320,200,320});g.path({18,320,18,124,190,124,190,320});g.path({104,124,104,320})for t=0,2 do local o=178+t*62;for e=0,4 do aN(e%3==1 and 5 or 4,36+e*33,o)end;g.box(18,o,172,4)end
end)a.rest()a.Face.who(22,136,1.82,{name='patient '..b.who,fem=b.who%2==0,age=22+b.who%52,craftId=11+b.who%9},2)a.cut(0,322,480,26);a.ink(8,322,464,2)local bL=b.seen[#b.seen]local dO=b.name and c('¯ tjFp? –ìUpTCF^.')or bL and y(el[bL][dM[bL+1]])or y(ek[em[b.ill]][b.who%2+1])
if bL and not b.name then a.text(220,132,y(di[bL]),232,15);a.wrapAt(dO,220,154,238,24,3)else a.wrapAt(dO,220,140,238,25,4)end
local i='';for U,e in ipairs(b.seen)do i=i..(i~=''and', 'or'')..y(bZ[e][dM[e+1]])end
a.oy=N
a.wrap(c('–ó: ')..(i==''and c('KËD')or i)..'.',312,444,22,2)
local X=362
if not b.name then
for e,k in ipairs(di)do local d,aJ=8+(e-1)%2*236,X+E((e-1)/2)*60
if a_[e]then a.box(d+6,aJ+4,216,46);a.text(d+6,aJ+18,c('ÏC”~'),216,16,true)else a.btn(d,aJ,228,54,y(k),L(function()if da>0 then b.seen[#b.seen+1]=e else a.err=c('¿ .')end end))end
end
a.btn(8,548,300,66,c('¿‡ﬂd'),L(function()b.name=1 end))else
for e,H in ipairs(b.o)do local d,aJ=8+(e-1)%2*236,X+E((e-1)/2)*60
a.btn(d,aJ,e==5 and 464 or 228,54,y(am.ILL[H][1]),L(function()if H==b.ill then R(#b.seen<=2 and 3 or#b.seen==3 and 2 or 1,c('ıLdG–ßL’W=Rˆ „d*h¡ e÷‹h¡ ÒÀP@.'))
else R(0,c('–õ~A≈€G–≠tÓ]')..a.lower(y(am.ILL[b.ill][1]))..c('G–ë„dPLƒ[L’ AFL*A“÷.'))end
end))end
a.btn(8,548,300,66,c('˜”ﬂˇ¡'),L(function()b.name=nil end))
end
a.btn(314,548,158,66,c('˜'),L(function()b.book=1 end))end
end,
[55]=function(c,_,a,V,F,E,I,S)
return function(b,d)local j=a.person
local r=b.v and _.getVehicle(b.v)if d.t then
b.road=(b.road or 0)+d.t
local q=(a.hour or 8)*60+(a.minute or 0)+d.t;q=V(q,0,23*60+59);a.hour,a.minute=E(q/60),E(q%60)end
j.energy=V(j.energy+(d.e or 0),0,100);j.health=V(j.health+(d.h or 0),3,100);j.satiety=V(j.satiety+(d.s or 0),0,100)
j.stress=V((j.stress or 0)+(d.st or 0),0,100);j.mood=V((j.mood or 60)+(d.m or 0),0,100)j.cash=I(0,j.cash+(d.c or 0));j.rations=I(0,(j.rations or 0)+(d.r or 0))local i=''if d.rob then local s=S(j.cash,E(j.cash*d.rob/100)+1);j.cash=j.cash-s;if s>0 then i=' '..c('¿&Lÿ')..a.dollars(s)..'.'end end
if r and d.k then r.cond=I(0,r.cond+d.k)end
if d.hurt and a.Body then i=i..' '..(a.Body.hurt(j,({'ribs','leg','arm','cut'})[F(4)],c('˜PzeÙ'))or'')end
return i
end
end,
[56]=function(J,c,aA,_,a,C,O,F,I,B)
return function(q,bF)local j=a.person
if not j or O.cur or bF==a.hero then return false end
local r=q=='ride'and _.getVehicle(_.activeVid)or nil
if q=='ride'and(not r or r.hex~=a.hero or r.cond<=0)then return false,c('¯ rNdENKBZ')end
if r and a.Maim and a.Maim.noWheel(j)then return false,a.Maim.noWheel(j)end
if not C.routeSteps(bF)then return false,c('–ú«M=‡@')end
return J.tx(function()local ad,bE={},bF
while bE and bE~=a.hero do table.insert(ad,1,bE);bE=C.routeParent(bE)end
table.insert(ad,1,a.hero)local b={m=q,v=r and r.id or nil,path=ad,i=1,to=bF,q=0,sp=1,road=0,sky=aA.make(ad)}O.cur=b
local l,n=C.S(a.hero),C.S(bF)if r and r.kind~='boat'and l and n and l~=n and not C.Cities()[n].ghost and#ad>=4 then
local ag=0;for e=1,#ad-1 do b.i=e;ag=ag+(a.hero and O.plan(b,1))end;b.i=1
b.ask={pay=I(2,B((a.Civic.meanWeeklyWage(C.Cities()[l])or 20)*0.012*#ad)+F(2)),t=B(ag*1.04+10),k=F(5)}end
a.screen='way';return true
end)end
end,
[57]=function(aw,aA,_,a,C,E,I,B,aR,cv)
return function(b,e)local j,aq=a.person,b.path[b.i+1]if b.m=='foot'then
local dD=a.cost(a.hero,aq,a.boat)or 8
local x=cv(b)local k,aD=aw.stepEnergy(j,dD),I(10,dD*12)*aA.SLOW[x]
if x==4 then k=I(1,B(k*1.25))end
if e==2 then return B(aD*0.7),I(1,B(k*1.5)),3+(C.T(aq)==3 and 4 or 0)+aA.ADD[x]end
return B(aD),k,x==5 and 3 or 0
end
local r=aR(b);local aN=_.roadClass(aq)local eJ=_.hexHours(r,aN>=2)
local k=I(1,E(aw.stepEnergy(j,4)*(r.kind=='car'and 0.35 or 0.6)))local aH=r.kind=='car'and(aN==0 and _.spec(r)[9]or 2)or r.kind=='cart'and 2 or 1
local x=cv(b);aH=aH+aA.ADD[x]*0.5
return B(eJ*60*({1,0.75,1.3})[e]*aA.SLOW[x]),e==2 and k+1 or k,B(aH*({1,0.8+aA.FAST[x],0.4})[e]+(r.cond<4 and 4 or 0)),r.kind=='car'and(e==2 and 2 or 1)or 0
end
end,
[58]=function(c,cF,y,_,a,C,O,E,B)
return function(b,bg)O.cur=nil
if b.job and a.hero==b.to then
local c1=B(b.road-b.job.t);local s=c1<=0 and b.job.pay or c1<=60 and E(b.job.pay/2)or 0
a.person.cash=a.person.cash+s
local i=s==0 and c('¿ŸËKJB·Ft¡ ÏC≈JG¯CqQ~.')or c1>0 and c('¿ŸËKJG‰Q~AKUƒ]')..a.dollars(s)..'.'or c('¿ŸËJB^H]')..a.dollars(s)..'.'
bg=(bg and bg..' 'or'')..i;a.log(c('¿'),y(cF[b.job.k])..'. '..i)end
a.sel,a.center=a.hero,a.hero
_.syncHere();C.updateRoutes()local i=C.S(a.hero)if i then a.Know.onArrive(i);a.Store.swapActiveTown(i);a.screen='place'else a.screen='map'end
if a.Story then a.Story.check()end
if bg then a.err=bg end
if a.Story and a.Story.pending then a.screen='story'end
end
end,
[59]=function(J,bu,c,_,a,C,O,bx,F,R,E,I,aR)
return function(e)local b,j=O.cur,a.person
if not b or b.ev then return false end
if b.broken then a.err=c('˜+JBKOCƒ.');return false end
local r=aR(b);local aq=b.path[b.i+1]if b.m=='ride'then
if not r or r.cond<=0 then return O.stop()end
if r.kind=='car'and(r.fuel or 0)<=0 then a.err=c('–ëuDG–úƒ ÿ‡ﬂyIAAZFoK¡.');return false end
if r.kind=='boat'and not _.shore(aq)then return J.tx(function()R(b,c('˝JC„EZ]XË‡¡[PX.'));return true end)end
end
local aD,k,aH,eC=O.plan(b,e)local bk=(a.hour or 8)*60+(a.minute or 0)
if bk+aD>O.limit(b)then a.err=c('–£CKdG¯Ï@WŒ.');return false end
if j.energy-k<J.cfg.energyStop then a.err=c('˜~WVG˜RChJ ~AqdÙ');return false end
return J.tx(function()b.msg,b.sp,b.ask=nil,e,nil;b.road=(b.road or 0)+aD
bk=bk+aD;a.hour,a.minute=E(bk/60),E(bk%60)j.energy=I(0,j.energy-k)a.hero=aq;b.i=b.i+1
if r then r.hex=aq;if r.kind=='car'then r.fuel=I(0,r.fuel-eC)end end
a.Items.onHexEnter(aq);if r then _.activeVid=r.id end;_.syncHere()if aH>0 and F(100)<=aH then
if r and r.kind=='car'and r.cond>2 and a.Fix and b.i<#b.path and F(100)<=60 then a.Fix.breakdown(b)elseif r then r.cond=I(0,r.cond-2);b.msg=r.kind=='car'and c('–ß€-t«DƒEAKJE&Rd.')or c('˙IhƒBA”R.')
if r.cond==0 then b.msg=c('˝JC≈=VG¿hJFÿ≈ﬁ.')elseif e==2 and F(100)<=12 then b.msg=b.msg..bx(b,{h=-6,hurt=1})end
else j.health=I(3,j.health-3);b.msg=c('˜SFS@FY@G˛j@I˘R.')end
end
if b.i>=#b.path then R(b,b.msg);return true end
local i=O.town(b)if i and i~=b.seen then b.seen=i;b.msg=(b.msg and b.msg..' 'or'')..c('ıPÚÂe ')..C.title(C.Cities()[i])..'.'end
b.q=b.q+1
local eO=bk>=20*60 and 8 or 0
if not a.noEvents and not b.broken and not i and F(100)<=b.q*9+eO then
local ac=bu[b.m=='foot'and'foot'or'wheels'];local s=F(#ac);if s==b.last then s=s%#ac+1 end
b.ev,b.last,b.q=s,s,0
end
return true
end)end
end,
[60]=function(J,bu,c,Q,y,a,O,bx,V,cQ,F,e4,aR)
return function(e)local b=O.cur;local k=b and b.ev and bu[b.m=='foot'and'foot'or'wheels'][b.ev]
if not k then return false end
local N=k[e+1]if(N[2].c or 0)<0 and a.person.cash<-N[2].c then a.err=c('˜„EPfWV.');return false end
if(N[2].r or 0)<0 and(a.person.rations or 0)<1 then a.err=c('¿U PfWV.');return false end
return J.tx(function()local aN=not N[4]or F(100)<=V(N[4][2]+(Q.s(N[4][1])-5)*6,8,95)local d=aN and N[2]or N[5]b.ev=nil;b.msg=y(aN and N[3]or N[6])..bx(b,d)..e4(d,b)if d.fix and a.Fix and b.m=='ride'and aR(b)and aR(b).kind=='car'then a.Fix.breakdown(b,d.fix)end
cQ(a.person);return true
end)end
end,
[61]=function(J,c,a,O,bx)
return function()local b,j=O.cur,a.person
if not b or b.ev then return false end
if(a.hour or 8)>=21 then a.err=c('¿ÿ[hJFKBdQ.');return false end
if j.energy>=96 and j.satiety>60 then a.err=c('ıiXiA.');return false end
return J.tx(function()local cI=j.satiety<70 and(j.rations or 0)>0
if cI then j.rations=j.rations-1 end
bx(b,{t=60,e=9,s=cI and 40 or 0,st=-3})b.msg=cI and c('˛‡¡F¡‹f Õ.')or c('–ßfWBNG˙◊EÍ ÓEKCo+JOS.');return true
end)end
end,
[62]=function(J,c,a,a6,O,V,cQ,S,eY)
return function()local b,j=O.cur,a.person
if not b or b.ev then return false end
return J.tx(function()local dN=a6.newLedger(j)if(j.rations or 0)>0 and j.satiety<60 then j.rations=j.rations-1;j.satiety=V(j.satiety+40,0,100)end
local bj=eY(b)a.pause(4)a6.passNight(dN,bj)if cQ(j)then a.screen='bio_end';return true end
a.hour,a.minute=8,0
b.q=S(b.q+2,6)b.msg=bj=='open'and c('¯IKWZG–ó¡ieFsWV.')or bj=='tent'and c('¯IuJQG˛€-tX~P«‹J.')or bj=='ride'and c('¯Ioqs^@ÔiLI€*C—Ñp.')or c('¯  .')
if(j.illness or 0)>=2 then b.msg=c('ı^ŒÚzeG–òˇTCNBÂ“s eÙ')end
if(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)or a.Scene.q[1]or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)then a6.afterTurn(dN,false)end
return true
end)end
end,
[63]=function(c,_,a,O,aR)
return function()local b=O.cur;local r=b and aR(b)if not r then return false end
if r.kind=='car'and r.fuel<_.tank(r)then
if not O.town(b)then a.err=c('–ë@ ∆I„EÂeﬁ.');return false end
elseif r.cond>=9 then a.err=c('ı¡P‘Ù');return false
elseif not O.town(b)and not a.Items.hasItem(9)then a.err=c('ızeCMœAqDFBWV.');return false end
local al,q=_.refuelOrRepair(r);if not al then a.err=q else b.msg=c('–ì&UFÿQ.')end
return al
end
end,
[64]=function(C)
return function(l,n)
local h,bp,e={},{},1
local cW={};for U,b in ipairs(C.Cities()[n].cells)do cW[b]=true end;if C.Cities()[n].stop then cW[C.Cities()[n].stop]=true end
for U,b in ipairs(C.Cities()[l].cells)do h[#h+1]=b;bp[b]=0 end
local az=C.Cities()[l].stop;if az and not bp[az]then h[#h+1]=az;bp[az]=0 end
while h[e]do
local H=h[e];e=e+1
if cW[H]then local aF={};while H~=0 do table.insert(aF,1,H);H=bp[H]end;return aF end
for A=1,6 do local P=C.near(H,A);if P and not bp[P]and C.railed(H,P)then bp[P]=H;h[#h+1]=P end end
end
end
end,
[65]=function(a,C,O,eS,e0)
return function(aE,b6,bq,e3)O.film=nil
if not a.canFilm or not a.person.alive or b6==bq then return end
local l,n=C.S(b6),C.S(bq);local ad
if aE=='rail'or aE==nil then ad=l and n and eS(l,n)end
if not ad and aE~='air'then local u=n or-1;ad=C.roadPath(b6,function(H)return H==bq or C.S(H)==u end);if ad and aE==nil then aE='bus'end end
if aE=='air'or not ad then ad=e0(b6,bq);if aE~='air'then aE=aE or'bus'end end
if#ad<3 then return end
local p={m=aE or'rail',path=ad,at=1,step=aE=='air'and 2 or 1,from=l,to=n,err=a.err,t0=e3,t1=a.elapsed*24+(a.hour or 8),n=0}if#ad>40*p.step then p.step=math.ceil(#ad/40)end
p.ev=a.screen=='scene'and a.Scene.q[1]~=nil
O.film=p;a.err=nil
end
end,
[66]=function(aA,a,C,I,S)
return function(ad,ao,bO,cg,bq,d3)local aV=a.oy;a.oy=0
local Z=C.travel(ad,ao,bO);local d,f=Z(ad[ao])
if bO then local G,r=Z(bq or ad[#ad]);local A=I(1,((G-d)^2+(r-f)^2)^0.5)for e=34,S(A,420),22 do local l,n=d+(G-d)*e/A,f+(r-f)*e/A;local k,p=l+(G-d)*12/A,n+(r-f)*12/A;if l>2 and l<478 and k>2 and k<478 and n>90 and n<425 then for h=-1,1 do a.line(l,n+h,k,p+h)end end end end
if d3 then aA.paint(d3,86,428)end
local d0=cg=='hero'local x,m=d0 and 23 or 30,d0 and 27 or 18
a.cut(d-x,f-m-2,x*2,m*2);a.box(d-x,f-m-2,x*2,m*2);a.box(d-x+1,f-m-1,x*2-2,m*2-2);a.pic(cg,d,f-2)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)
a.oy=aV
end
end,
[67]=function(c,ej,y,a,C,O,E,I,S,cs,dg)
return function(p)local bO=p.m=='air'local ao=S(p.at,#p.path)dg(p.path,ao,bO,ej[p.m]or'bus')
local c8=(ao-1)/I(1,#p.path-1)local m=E(p.t0+(p.t1-p.t0)*c8)%24
a.header((p.from and C.title(C.Cities()[p.from])or c('˝'))..' - '..(p.to and C.title(C.Cities()[p.to])or''),c('uFhLÿ')..(m<10 and'0'or'')..m..':00')
a.box(16,440,448,18);a.ink(19,443,E(442*c8),12)local du=bO and{{'ıO‘FKCoXF&eC~ANÕCˆ.'},{'˙◊EL=Aw“G˙ÿwRŸ.'},{'˜ˆyBNﬁ¡M=@˘iAK√DÙ'}}
or{{'–óBZ MDYÓFACÂwNƒˆ Deƒ.'},{'˜Ÿ= N◊… = ·Ft»=Rˆ.'},{'¯BL’C€-t s^N.'},{'˝eBKÍƒ◊FAY˘CLyREo«ˆ Deƒ.'}}
a.wrap(y(du[E(c8*#du*0.999)+1]),474,444,26,3)if p.hand then a.btn(8,600,464,70,c('˝'),O.tick)end
a.btn(8,680,464,66,c('˜NuhÓ'),O.land)if not a.dry and not a.hostFilm and not p.hand then cs(p)elseif a.hostFilm then p.wait=true end
end
end,
[68]=function(J,bu,c,cF,bw,aA,y,_,a,C,O,ez,E,b7,B,aR,dg,cv)
return function()if O.film then return ez(O.film)end
local b,j=O.cur,a.person
if not b then a.screen=C.S(a.hero)and'place'or'map';return end
if not b.ev and bw.gate('way')then return end
local r=aR(b)if b.m=='ride'and not r then b.m,b.v='foot',nil end
dg(b.path,b.i,false,b.m=='foot'and'hero'or r.kind=='car'and'call'or'lorry',nil,cv(b))a.header((b.m=='foot'and c('¿: ')or _.name(r)..': ')..C.shortPlace(b.to),c('‡JŸIVÌ')..#b.path-b.i..' ¬∑ '..(#b.path-b.i)*10 ..c(' '))
b7(16,418,c('–ë'),j.energy,100);b7(246,418,c('˜'),j.satiety,100)if r and r.kind=='car'then b7(16,440,c('–¢'),r.fuel,_.tank(r))else a.text(16,440,c('¿: ')..(j.rations or 0),220,15)end
if r then b7(246,440,c('˜'),r.cond,10)else a.text(246,440,j.tent and c('¿JQË^w')or c('¿JQAV'),220,15)end
a.line(14,462,466,462)local f=468
if b.ev then
local k=bu[b.m=='foot'and'foot'or'wheels'][b.ev]
a.wrap(y(k[1]),f,444,26,5)for e=1,2 do a.btn(8,630+(e-1)*66,464,60,y(k[e+1][1]),function()O.answer(e)end)end
return
end
bw.mark('way',440,470)if b.msg then f=a.wrap(b.msg,f,414,20,3)+2 end
if b.broken and a.Fix then return a.Fix.panel(b,f,'way')end
if b.job then local s=B(b.job.t-(b.road or 0));a.text(16,f,s>=0 and c('¿ŸS]VIB')..(s>=60 and E(s/60)..c('  ')or'')..s%60 ..c('  ')or c('¿ŸË…VFƒ]')..-s,414,18);f=f+22 end
local aq=b.path[b.i+1]local l={}if C.W(aq)then l[#l+1]=c('')elseif C.T(aq)==3 then l[#l+1]=c('')end
if C.B(aq)==1 then l[#l+1]=c('')end
if _.roadClass(aq)>0 then l[#l+1]=c('')else l[#l+1]=c('')end
local i=C.S(aq);if i and not C.Cities()[i].ghost then l[#l+1]=C.title(C.Cities()[i])end
if f<534 then a.text(16,f,c('¿: ')..aA.ahead(b.sky,b.i+1)..'.',414,18);f=f+22 end
if f<534 then a.text(16,f,c('ı: ')..table.concat(l,', ')..'.',414,18)end
local ab=b.m=='foot'and{{'–®'},{'–ë'}}or{{'˙'},{'–ë'},{'–¢'}}local dV=b.m=='foot'and{1,2}or{3,1,2}local x=#dV==2 and 230 or 152
for s,e in ipairs(dV)do
local d=8+(s-1)*(x+4);local aD,k,aH=O.plan(b,e)
a.card(d,556,x,78,function()O.go(e)end)a.bold(d+4,561,y(ab[e]),x-8,20,true)a.text(d+4,587,(aD>=60 and E(aD/60)..c('  ')or'')..(aD%60>0 and aD%60 ..c(' ')or'')..c(',  ')..k,x-8,15,true)a.text(d+4,608,aH>0 and c(' ')..aH..'%'or c(' '),x-8,15,true)
end
local d6=r and 113 or 152;local M={{c('¿'),O.rest},{c('¯'),O.night}}if r then M[3]={r.kind=='car'and r.fuel<_.tank(r)and c('–ë')or c('–†'),O.fuel}end
M[#M+1]={r and c('ı¡')or c('˝ '),O.onward}
for e,n in ipairs(M)do a.btn(8+(e-1)*(d6+4),640,d6,52,n[1],n[2])end
local u=O.town(b)if b.ask then
if f<534 then a.text(16,f,c('¿HÃM&’]')..y(cF[b.ask.k])..'.',448,17)end
a.btn(244,698,228,50,c('ı⁄IKÀ ›')..a.dollars(b.ask.pay),function()J.tx(function()b.job,b.ask=b.ask,nil;return true end)end)
end
a.btn(8,698,b.ask and 232 or 464,50,u and c('˙DQÃ]')..C.title(C.Cities()[u])or b.m=='ride'and c('–ëHﬂƒ yIA')or c('˜ÍƒIu'),O.stop)end
end,
[69]=function(cz,a,E,T,ck)
return function(e,z,s)local A,eV,h=cz[e],611+E(T()/7)*4+s,0
local function an(q)h=h+1;return ck(z*53+e*7+h,eV,q)end
local cr,ak=A[2][an(#A[2])],A[3][an(#A[3])]
if cr==5 then ak={3+an(2)}end
local t,aQ={},{}local function aC(p)local bb=p==1 and A[4]or A[5]for U=1,12 do local w=bb[an(#bb)];if(not aQ[w]or w=='empty'and an(3)==1)and not(w=='garage'and a.year<1905)and not(cr==5 and(w=='garage'or w=='bath'or w=='shop'))then aQ[w]=true;return w end end
for U,w in ipairs(bb)do if not aQ[w]and not(w=='garage'and a.year<1905)then aQ[w]=true;return w end end
return'empty'end
for p,b in ipairs(ak)do t[p]={};for H=1,b do t[p][H]='empty'end end
local eZ=ak[1]>(ak[2]or 0)and 1 or an(2)local cS=eZ==1 and 1 or ak[1];t[1][cS]='hall'
local X=#ak==1 and 1 or#ak==2 and 2 or 1+an(2)local bj=X==1 and(cS==1 and ak[1]or 1)or an(ak[X]);t[X][bj]='bed';aQ.bed=e<4
local dS=e==2 and cr~=5 and{'shop','kitchen'}or{'kitchen','living'}for p,ay in ipairs(t)do for H,w in ipairs(ay)do if w=='empty'then
local q=dS[1];if q and(p==1 or#ak==1)and not aQ[q]then t[p][H]=q;aQ[q]=true;table.remove(dS,1)else t[p][H]=aC(p)end
end end end
local az={}for p=1,#ak-1 do local b=an(ak[p+1]);az[p]={b};if ak[p+1]>=3 and e>=3 then az[p][2]=(b+1+an(ak[p+1]-2)-1)%ak[p+1]+1;if az[p][2]==b then az[p][2]=nil end end end
local aI={};if a.year>=1905 and an(3)>1 then aI.power=1 end;if an(2)==1 then aI.garden=1 end
return{tp=cr,r=t,st=az,door=cS,up=aI,cond=3+an(3)+e,rentRate=an(90),dog=e>=2 and an(5-e)==1 or nil,n=s}end
end,
[70]=function(J,a5,c,D,a,C,T)
return function(e,s)local z,j,v=C.S(a.hero),a.person,D.get()
if not z or e>C.Cities()[z].class+1 then a.err=c('–¢ÁzZU yIV.');return false end
if v.h and not v.h.over then a.screen='burgle';return false end
if not a5.can(20,150)then return false end
return J.tx(function()v=D.get();v.last=T();v.jobs=v.jobs+1;j.energy=j.energy-20
return a.Hands.gig('lock',{id='burgle',c=z,k=e,n=s or 1,lv=e>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[71]=function(cz,eg,c,D,y,a,C,bC)
return function()local z,e=C.S(a.hero),D.look or 1
local u=z and C.Cities()[z]if not u or u.ghost then a.screen='map';return end
a.header(y(cz[e][1]),c('÷LTCZ ¬∑zREo2,5 '))
local f=72
for s=1,3 do
local n=D.plan(e,z,s);local cy=a.Market.HOMES[n.tp][4]a.card(8,f,464,162,function()D.burgle(e,s)end)local ak={};for p,ay in ipairs(n.r)do ak[p]=#ay end
eg.facade(30,f+128,ak,cy)a.bold(150,f+12,y(({{'¯”ÂÁ'},{'–ó '},{'ı ˘ ˘'}})[s]),310,21)
a.text(150,f+44,c(' ')..bC(n.r)..c(' ¬∑ —ç ')..#n.r..(cy and''or c(' ¬∑^Ÿ=ABD@')),310,17)local i=n.dog and c('ıEpCrËWrˆ ˚–ìN—Ñ¸G–úrË„.')or y(({
n.up.power and{'˜ fMNdG¯B≈SVBU[¡S.'}or{'¿ELj yIXoG–≠√ZM~AÃ.'},
{'¿JÈ^ÎJFt UQG¿JÈPs ·ÌUpT.'},n.up.garden and{'˜ qˇ@FQEEj √.'}or{'¯BÍA+rÿ˚˙DedFsÈ¸G¯rÿﬁd.'}})[s])
a.wrapAt(i,150,f+72,312,22,3)f=f+169
end
a.text(16,f+4,c('˝ZB@ˆ[SˆW=Rˆ.'),448,17)a.btn(8,614,464,60,c('¿'),a.go('street'))end
end,
[72]=function(J,c,D,a,bC,F,bK,B)
return function(e,z,aW,s)return J.tx(function()
local n=D.plan(e,z,s or 1)local m={k=e,c=z,b=n,at=n.door,up=0,noise=0,wake=52-e*5+(aW or 1)*7,left=8+B(bC(n.r)*1.75),got=0,n=0,seen={}}for H=1,bC(n.r)do if bK(m,H)=='bed'and not m.bed then m.bed=H end end
m.own,m.goal=m.bed,m.bed
if n.dog then repeat m.dog=F(bC(n.r))until m.dog~=m.at and m.dog~=m.bed end
m.note=c('–ój‘JÃÔPuhG˜ÿfiA¡-tOÙ')D.get().h=m;a.screen='burgle';return true
end)end
end,
[73]=function(c,D,I,S)
return function(m,aU)m.left,m.n=m.left-1,m.n+1
if aU>0 then m.noise=S(100,m.noise+aU)else m.noise=I(0,m.noise-14)end
if m.up<2 then
if m.noise>=m.wake then m.up=2;m.calm=0;m.goal=m.at;m.say=c('‰¡Ã^VG–• ¡Mo.')
else m.up=m.noise>=m.wake*0.6 and 1 or 0 end
else
if aU>=6 then m.goal=m.at;m.calm=0 end
if m.own~=m.goal then m.own=D.onward(m.own,m.goal,m)else m.calm=(m.calm or 0)+1;if m.calm>=2 then m.goal=m.bed;if m.own==m.bed then m.up=0;m.noise=S(m.noise,12);m.say=c('–• ¡G¿«ÕPƒ“FA¡ D.')end end end
end
if m.up==2 and m.own==m.at then m.met=true;m.say=c('˝ÍI&ÊfFAjBŸV~Bf w.')elseif m.left<=0 then m.met=true;m.own=m.at;m.up=2;m.say=c('–†fRG–•PRPﬂ√—ÑFBM÷.')end
end
end,
[74]=function(J,c,D,a,bB,F,eK,bK,I,bo,c9,eT,cp)
return function(H)local m=D.get().h
if bB(m)or not eK(m,m.at,H)then return false end
return J.tx(function()
local p,o=bo(m,m.at),bo(m,H)local aU=I(2,9+F(5)-c9()+(p~=o and 4 or 0))m.note,m.say=(p~=o and c('–õ∆O˘BhƒBoV*DOÔiy]')or c('ıiL“]'))..a.lower(eT(bK(m,H)))..'.',nil;m.at=H
if m.dog==H then
m.dog=nil;local j=a.person
if(j.rations or 0)>0 then j.rations=j.rations-1;m.note=c('ı s&C&ÊrIB◊qG–ìN—ÑPP =‹&ÍƒÃ.')else aU=aU+22;m.note=c('ı s&C&ÊrIB◊qG–ìN—Ñ ƒG–ïiWŒEPfWCÓ.')end
end
cp(m,aU);return true
end)end
end,
[75]=function(J,c,dq,D,y,a,bB,F,bK,I,c9,B,cp)
return function(b5)local m=D.get().h
if bB(m)then return false end
if m.seen[m.at]then a.err=c('–óyIiÏC¡ wJ.');return false end
return J.tx(function()local H=m.at;local h=dq[bK(m,H)]or dq.empty;m.seen[H]=true;m.say=nil
local r=I(1,B(h[1]*(0.5+m.k*0.5)*(40+F(80))/100*(b5 and 0.8 or 1)))if F(8)==1 then m.note=c('–óyIDF„EKU˘Bƒ◊.')else m.got=m.got+r;m.note=c('¯: ')..y(h[1+F(2)])..', '..a.dollars(r)..'.'end
local aU=I(b5 and 14 or 4,(b5 and 30 or 11)+(H==m.own and 6 or 0)+F(5)-c9())cp(m,aU);if not b5 and not m.met then cp(m,1)end
return true
end)end
end,
[76]=function(J,c,D,Q,a,bB,aT,I,bo)
return function()local m=D.get().h;if bB(m)then return false end
local p=bo(m,m.at)if m.at~=m.b.door and p>1 then a.err=c('˙ˆB≈÷:^DTyIoL÷*—ç·.');return false end
return J.tx(function()
m.say=nil
if m.at==m.b.door then aT(m);m.note=c('˝ÍIqÊBBwÔŸTOÙ');return true end
local al=Q.hit((Q.run(58)))if al then m.note=c('–†jBƒ◊FÀDuhPf SÌHd.')
else a.person.health=I(5,a.person.health-6);m.note=c('˜FSFG–ò@ÿÂ·Z‘G˜ qÚﬁCŸ=.')end
aT(m,not al);return true
end)end
end,
[77]=function(J,cA,a5,c,D,Q,a,V,F,E,aT,I,T,bo)
return function(l)local m,j,v=D.get().h,a.person,D.get()if not m or m.over or not m.met then return false end
J.tx(function()local t=F(100);m.say=nil
if l==1 then
if t<=Q.run(bo(m,m.at)==1 and 72 or 52)then m.note=c('‰pFeFÏCR¡WBG–£“.');aT(m,F(2)==1)
else m.got=E(m.got/2);j.health=I(5,j.health-12);m.note=c('¿ÊƒÚ oﬁdFKUowA‡JfIÂÙ');aT(m,true)end
elseif l==2 then
if t<=Q.sneak(52)and m.left>0 then
m.met,m.calm,m.goal,m.noise=nil,2,m.bed,I(0,m.noise-30)local s=D.near(m,m.at);m.own=m.at==m.bed and s[F(#s)]or D.onward(m.at,m.bed,m)m.note=c('–•‘D^ jKPz  MfFƒ‹K¡ ^Ù')
else m.note=c('–ò-BpipÛ…AKG–•P“EK”~ P.');m.got=0;aT(m,true)end
else
a5.warm(m.c,15)if t<=8+m.k*2 then
v.kills=v.kills+1;v.ghost=T()+10+F(20);a5.name(6);j.stress=V(j.stress+35,0,100);j.mood=V((j.mood or 60)-30,0,100);a5.warm(m.c,25)
m.note=c('–õjBJBAKf◊G–• J ÔzV√*q◊J.');aT(m,true)cA.openCase(m.c,c('–£'),150,60,5);m.case=true
elseif t<=50+a5.nerve(j)+a5.armed()then m.note=c('˛eSPP s&Ô^~FÍI“Ù');aT(m,true)
else j.health=I(5,j.health-20);m.got=0;m.note=c('–£ oÎJŸI«¡‹K√ÕC«ÁG˜„ˆFÿV√.');aT(m,true)end
end
return true
end)end
end}