local K=L17
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i=d.L
local G,bE,bi,ak,aa,f,C,N=d.World,d.Scene,d.Jobs,d.Odds,d.Hands,d.Pen,d.Iso,d.Rules
local w,H,J,A=aa.G,aa.act,aa.finish,bE.dice
local function L(m)return i(m[1],m[2])end
local ae,af,at=math.sin,math.cos,math.pi
w.cut={name={'úø'},at={438,412}}N.add('cut',w.cut.name,{'ÀGtAßeENÖÅİIV[JÖPFJÏFJIoÏFjSFjS.'},
{'Ğ‘ßdeíQz=õÿ+HÀÎCB~áqõÒ&Î[rğßCTQIZFrğßCGAYKBYHùSCpÎFAiLDSCjHùSCÿÁ JFAiNUCÍEOFBj ÎuYSÒHÙVRÍEq.'},
{'÷^iy^Ä[ßeWCÔNMH÷y y^Ò[yÅGUdANz^R×CDèHĞ§rğßC^ ÜMÎFr ë'})
local bY={{''},{''},{''},{''},{''}}local cN={{'Ğ ÖÊê'},{'Ğ  ø'},{'Ğ£: '},{'Ùåø'},{'Ùåê'}}
local aS={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function w.cut.new(a,Z)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=Z,A(#bY),100,0,{},2,2,17+Z,0
for c=1,#aS do a.v[c]=0 end
a.s={}end
local function bM(a)local r=2;for c=1,#aS do if a.v[c]==2 then r=r-1 end end;return r end
w.cut.clamps=bM
local function ch(a)local r=0;for c=1,#aS do if a.v[c]==1 then r=r+a.s[c]*2 end end;return r+(a.sleep<=0 and 8 or 0)end
local function bu(a)local r=ch(a);a.blood=a.blood-r;a.lost=a.lost+r
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=i('Ğ‘ße+~áæÛBAŞ^FXEòÿÁ.')end end
if a.blood>0 then return end
a.blood=0
if A(10)<=4 then if d.Politics then d.Politics.addFame(G.S(d.hero)or 1,-3)end;J(0,i('÷NøCÜôV^ÎHöiXEQA hhCZ&ÅMÆße.'))
else J(0,i('ÀoÎIjáIJÏäÊDÍHĞ‘ßeR^FiêFÓÉJ.'))end
end
function w.cut.step(a)if a.st>=3 then for c=1,#aS do if a.v[c]==1 or a.v[c]==2 then d.err=i('ùQdjP:&]MBNSCCÎ.');return end end end
a.st=a.st+1
if a.st==5 then J(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,i('ÀÎ=O+DãHĞ‘ße+ŞÏdALŞ^ ÿHĞ©ALíQ.'));return end
a.msg=nil
local r=({1,2,1,0})[a.st]+(a.st<4 and A(4)<a.lv and 1 or 0)
for Q=1,r do local a3={};for c=1,#aS do if a.v[c]==0 then a3[#a3+1]=c end end
if#a3>0 then local c=a3[A(#a3)];a.v[c]=1;a.s[c]=A(3)end end
bu(a)end
function w.cut.tap(a,c)if a.v[c]==1 then
if bM(a)==0 then d.err=i('úBjBjİHÀNSCYó&ÎFj ÎuYSÒ.');return end
a.v[c]=2;a.msg=i('ÙsNS.')else a.v[c]=3;a.msg=i('À.')end
bu(a)end
local function c6(a)local b,e=240,284;local j=a.st
local k,n=({[0]=0,122,140,140,122})[j],({[0]=0,26,62,62,24})[j]local function bS(o,g)local p={};for c=0,11 do local h=c/12*2*at;p[#p+1]=b+o*af(h);p[#p+1]=e+g*ae(h)*(R(af(h))>0.8 and 0.7 or 1)end;return f.soft(p,1)end
if j==2 or j==3 then
for h=-1,1,2 do for g=-1,1,2 do local aC=b+g*62
f.shape({aC-5,e+h*44,aC+5,e+h*44,aC+5,e+h*112,aC-5,e+h*112},2);f.shape({aC-15,e+h*112,aC+15,e+h*112,aC+15,e+h*119,aC-15,e+h*119},1)end end
if j==2 then
local c=a.case
if c==1 then f.shape({b-8,e+4,b+14,e-4,b+40,e+4,b+56,e+20,b+48,e+28,b+30,e+14,b+8,e+10,b-4,e+14},3,2)
elseif c==2 then f.shape({b-20,e+18,b-2,e-24,b+8,e-8,b+26,e-18,b+12,e+22},4)elseif c==3 then for g=0,4 do f.ball(b+af(g*1.26)*13,e+ae(g*1.26)*9,2)end;f.ball(b,e,24,2,17)elseif c==4 then f.ball(b+4,e+2,17,3);else f.shape({b-26,e+6,b-14,e-18,b+12,e-20,b+28,e-2,b+18,e+18,b-10,e+20},3,2)end
end
for g=-2,2 do local S=b+g*44;f.shape({S-30,e+26,S-26,e+2,S,e-10+g%2*8,S+26,e+4,S+30,e+28,S,e+38},3,2)end
for g=-1,1 do local S=b+g*50;f.shape({S-32,e-8,S-24,e-34,S+4,e-42,S+30,e-30,S+32,e-6,S,e+2},3,2)end
end
if j>0 then
if j==4 then for c=-4,4 do local S=b+c*24;f.path({S-5,e-13,S+5,e+13});f.path({S+5,e-13,S-5,e+13})end;f.path({b-110,e,b-40,e+2,b+40,e-2,b+110,e})end
f.shape(bS(k,n),j==1 and 4 or j==4 and 2 or 1)f.shape(bS(k+7,n+7),2);f.shape(bS(k+16,n+15),4)else for c=0,11 do local t=b-118+c*21;f.path({t,e+ae(c*0.6)*2,t+11,e+ae(c*0.6+0.3)*2})end end
for h=-1,1,2 do f.path({b+h*30,e-104,b+h*80,e-98,b+h*128,e-80,b+h*164,e-50});f.path({b+h*150,e+70,b+h*176,e+40,b+h*186,e+8})end
f.shape(f.oval(b,e,208,122,26),2)for c=0,43 do local h=c/44*2*at;local u=1.06+c%3*0.07;f.path({b+af(h)*212,e+ae(h)*126,b+af(h+0.04)*212*u,e+ae(h+0.04)*126*(u+0.03)})end
f.mark(f.oval(b,e,216,129,26))C.hatch(8,152,472,152,472,418,8,418,12);f.box(8,152,463,266)
end
function w.cut.draw(a,e)d.bar(e-4,i('÷^iße'),a.blood,100);d.bar(e+26,i('÷ '),a.sleep,20)local E=d.oy
f.show('cut'..a.st..a.case,8,152,471,418,function()c6(a)end)d.oy=0
for c,j in ipairs(aS)do if a.v[c]>0 then
local b,s=240+j[1],284+j[2]for g=-20,20,2 do local q=I((1-(g/22)^2)^0.5*27);d.cut(b-q,s+g,q*2,2)end
for g=0,4 do d.g:polyline({b-25,s-7+g,b-8,s-3+g,b+6,s-1+g,b+25,s+5+g})end
for g=0,2 do d.g:polyline({b-4,s-2+g,b+4,s-11+g,b+12,s-15+g});d.g:polyline({b+4,s+2+g,b-3,s+10+g,b-10,s+13+g})end
if a.v[c]==1 then
for g=0,1 do local o={};for h=0,24 do o[#o+1]=I(b+af(h*at/12)*(29+g));o[#o+1]=I(s+ae(h*at/12)*(22+g))end;d.g:polyline(o)end
for g=1,a.s[c]do local k=b+(g-(a.s[c]+1)/2)*15;d.cut(k-7,s+23,14,20);for u=0,7 do local q=u<5 and 2+u*2 or 14-u;d.ink(k-D(q/2),s+25+u*2,q,2)end end
elseif a.v[c]==2 then
for g=0,2 do d.line(b-12+g,s-26,b+5+g,s+10);d.line(b+12+g,s-26,b-5+g,s+10)end
for h=-1,1,2 do local o={};for u=0,8 do o[#o+1]=I(b+h*15+af(u*0.7854)*7);o[#o+1]=I(s-32+ae(u*0.7854)*7)end;d.g:polyline(o)end
else for g=-2,2 do d.line(b+g*2-2,s-9,b+g*2+2,s+9)end end
if a.v[c]<3 then d.hit(b-34,s-30,68,62,H(function()w.cut.tap(a,c)end),'vessel '..c)end
end end
d.oy=E
e=408
local r=ch(a)d.wrap((a.msg and a.msg..' 'or'')..(r>0 and i('Ğ—BY YK^[')..r..'. 'or'')..i('÷uYÈ jV[')..bM(a)..'.',e,412,22,2)
local j=cN[a.st+1]d.btn(8,462,464,66,a.st+1 ..i('  5. ')..L(j)..(a.st==2 and L(bY[a.case])or''),H(function()w.cut.step(a)end))d.btn(8,536,228,60,i('ıQOøBÇ')..a.drip,H(function()if a.drip>0 then a.drip=a.drip-1;a.blood=ai(100,a.blood+20);a.msg=i('Ğ©ÁALGVQ.');bu(a)else d.err=i('ıQOøğßCU.')end end))
d.btn(244,536,228,60,i('Ğ­Ñ„ Â· ')..a.ether,H(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=ai(20,a.sleep+5);a.blood=a.blood-4;a.msg=i('şOCGeF ë');bu(a)else d.err=i('Ğ­Ñ„ .')end end))
d.text(16,604,i('ıø:  +20. Ğ­Ñ„:  +5 ,  -4.'),448,17)end
w.tune={name={'Ğœ'},at={440,67}}N.add('tune',w.tune.name,{'ÀVhåQYõHúpJDÁ:&]MBA~FLZ CCAÿÁ Y].'},
{'Ğ¨oAWZJADKE] ÛË[1WõKN×F2R*HÙLOCAJHĞœêÓL~UIÿÁ J.'},
{'Ğ§UÁìdíjTqzyøNHĞ‘Ö ãäLTãRztÿë'})local bk={{'ş'},{'Ğ '},{'Ğœ'},{'Ğ¤'},{'÷'}}
function w.tune.new(a,Z)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[Z],0,0,{},1
local c=A(5);for z=1,a.last do a.q[z]=c;local j=A(4)==1 and 2 or 1;c=c+(A(2)==1 and j or-j);if c<1 then c=1+j elseif c>5 then c=5-j end end
end
local function c7()
for h=-1,1,2 do local b=240+h*222
f.shape({b-3,128,b,118,b+3,128,b,133},1,1);f.solid(b-3,135,6,20);f.shape({b-9,151,b+9,151,b+5,158,b-5,158},3);f.path({b,158,b,168,b-h*6,172})end
for c=0,4 do local b=54+c*93;f.path({b,136,b,356})end
f.box(22,130,436,228);f.box(17,126,446,237)
f.lines(8,120,464,6,2);f.box(8,116,464,11)f.lines(8,364,464,12,2);f.box(8,363,464,14)end
function w.tune.draw(a,e)d.text(16,e-4,i('ù: ')..a.n..i('  ')..a.last..i(' Â·  ')..a.bad..i('  3'),400,19)
f.show('piano',8,114,471,380,c7)local E=d.oy;d.oy=0
local ab=a.look and a.q or a.put;local r=a.look and a.n or#a.put
local aw,a9
for c=1,r do
local b,s=54+(ab[c]-1)*93,152+D((c-1)*190/O(1,a.n-1))if aw then local v=O(1,((b-aw)^2+(s-a9)^2)^0.5);local k,n=(b-aw)/v,(s-a9)/v;for g=18,v-22,9 do d.line(aw+k*g,a9+n*g,aw+k*(g+4),a9+n*(g+4))end end
for g=-15,15 do local q=I((1-(g/16)^2)^0.5*16);d.ink(b-q,s+g,q*2,1)end
for g=-11,11 do local q=I((1-(g/12)^2)^0.5*12);d.cut(b-q,s+g,q*2,1)end
d.bold(b-15,s-12,tostring(c),30,20,true)aw,a9=b,s
end
d.oy=E
e=362
for c=1,5 do local b=8+(c-1)*93
d.box(b,e,92,178);d.box(b+1,e+1,90,176);if c>1 and c~=4 then d.ink(b-23,e,45,96)end
d.bold(b,e+140,L(bk[c]),92,21,true)if not a.look then d.hit(b,e,92,178,H(function()local z=#a.put+1
if a.q[z]~=c then
a.bad=a.bad+1;a.put,a.look={},1;a.note=i('ùCì[LCZNB')..z-1 ..i(' Á ')..L(bk[a.q[z]])..'.'
if a.bad>3 then J(0,i('ÀÌíjMBJFrRijy^HĞ˜RÌ×D.'))end
return
end
a.put[z]=c;a.note=nil
if z==a.n then
if a.n==a.last then local h=a.bad+a.peek;J(h==0 and 3 or h<=2 and 2 or 1,h<=2 and i('ÀÎ=W~BÿÁRÄKLÚXZFBsï éCDKPQ.')or i('ĞœQYdMBWCJHùEM.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,i('öNe! Ğ¢NIp~sÌë')end
end
end),i(' ')..c)end
end
d.text(16,546,a.note or a.look and i('ÙLOCLãÅEZJ.')or i('÷JÓ~[')..#a.put..i('  ')..a.n,448,19)
if a.look then d.btn(8,578,464,70,i('ÙLOFJõ'),H(function()a.look,a.note=nil,nil end))else d.btn(8,578,464,70,i('ÀY~UIÿÁ J'),H(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
w.quiz={name={'Ğ '},at={440,67}}
N.add('quiz',w.quiz.name,{'Ğ fåtN ìFuiÄLOÄICQO.'},{'ùSCpYeFLZWBÃà[yAL@õdtËHĞ Z ]KÕFN=A^AjFÓÉ]ÄÎãHĞ§Á]dUí QO[ÄL@.'},
{'ı ßECVßÈFQEQeHĞ§r @CNwãFr FBLCU]øP+NOCySÒ.'})local bD={{'ÀÁ'},{'ö'},{'Ğ›'},{'ù'},{'Ğ¤'},{'Ğ'}}
local function b4(k,n)local b,e,t,m=(k-1)%3,D((k-1)/3),(n-1)%3,D((n-1)/3);return R(b-t)+R(e-m)==1 end
local function bV(V,o)for c=1,6 do if V[c]==o then return c end end end
local function bt(V,q)local j=bV(V,q[1])if q[2]==1 then return b4(j,bV(V,q[3]))elseif q[2]==2 then return not b4(j,bV(V,q[3]))elseif q[2]==3 then return j<=3 elseif q[2]==4 then return j>3 elseif q[2]==5 then return j%3==1 else return j%3==0 end
end
local function bp(V,ab)local r=0;for Q,q in ipairs(ab)do if bt(V,q)then r=r+1 end end;return r end
w.quiz.content=bp
local function bO()local ab,E={1,2,3,4,5,6},{};for c=1,6 do E[c]=table.remove(ab,A(#ab))end;return E end
function w.quiz.new(a,Z)
local c9,ab=bO(),{}local dm=bO()for c=1,Z+3 do local o=dm[c]for Q=1,30 do
local p=A(6);if p>2 and A(2)==1 then p=A(2)end
local q={o,p,p<=2 and(o+A(5)-1)%6+1 or nil}local cx;for Q,g in ipairs(ab)do if g[2]<=2 and g[3]==o and g[1]==q[3]then cx=true end end
if not cx and bt(c9,q)then ab[#ab+1]=q;break end
end
end
a.w,a.n,a.seed=ab,0,A(900)for Q=1,60 do a.at=bO();if bp(a.at,ab)<=#ab-3 then break end end
end
function w.quiz.swap(a,c)if not a.pick then a.pick=c;return end
if a.pick==c then a.pick=nil;return end
a.at[c],a.at[a.pick]=a.at[a.pick],a.at[c];a.pick=nil;a.n=a.n+1
if bp(a.at,a.w)==#a.w then J(a.n<=5 and 3 or a.n<=9 and 2 or 1,i('öCKAõdÃsÃHùBÑ„~àJÑ„AOÆÉ~ïÏÒ.'))elseif a.n>=14 then J(0,i('Ğ“ÜADMANwPdAòDİI hhHĞ¢Ë  *.'))end
end
function w.quiz.draw(a,e)d.text(16,e-4,i('ú'),90,18);d.text(110,e-4,i('ÀNwã[')..a.n..i('  14'),220,18,true);d.text(340,e-4,i('ş'),88,18,true)e=e+28
for c=1,6 do
d.pause(3)local o=a.at[c];local b,s=8+(c-1)%3*156,e+D((c-1)/3)*162
local cB,an=false,true
for Q,q in ipairs(a.w)do if q[1]==o then cB=true;if not bt(a.at,q)then an=false end end end
d.card(b,s,152,156);if a.pick==c then for g=2,5 do d.box(b+g,s+g,152-g*2,156-g*2)end end
d.Face.coarse=true;d.Face.who(b+30,s+12,0.951,{name='guest '..a.seed..' '..o,fem=o%2==0,age=20+(a.seed+o*37)%50,craftId=11},cB and(an and 1 or 2)or nil);d.Face.coarse=nil
d.cut(b+6,s+124,140,26);d.bold(b+6,s+125,L(bD[o]),140,19,true)d.hit(b,s,152,156,H(function()w.quiz.swap(a,c)end),'seat '..c)end
e=e+332
local cO={{': '},{'ÉZ['},{'  '},{'  '},{' '},{' '}}
for c,q in ipairs(a.w)do
local s=e+(c-1)*27;d.box(18,s+3,16,16);if bt(a.at,q)then d.ink(20,s+5,12,12)end
d.text(44,s,L(bD[q[1]])..': '..L(cO[q[2]])..(q[3]and L(bD[q[3]])or''),420,19)end
e=e+#a.w*27+8
d.btn(8,O(e,600),464,54,i('ÀDIKì'),H(function()local ac=#a.w-bp(a.at,a.w);J(ac==1 and 1 or 0,ac==1 and i('úóæÜIwINRMHúDMÈCòVßÈ.')or i('Ğ§NÖÚfBCNwQAËFG.'))end))
end
w.lock={name={'Ğ—'},at={440,67}}N.add('lock',w.lock.name,{'ÀYİIT+Ñ„KGÓENHöDôzptFAy ÿÁzALNU.'},{'öNSCÑ„KAXTCÍEp1F2 ^A3H÷VEL Ñ„ZæVhSFßEÜMÎ[ûü 1 ^A2FûÃü 3 ^A4FûÍü 5äßHÀNtJUwFAÑ„KÁKO.'},
{'Ğ¥YiyPdJFrRDÏKCÑ„:Rf PHĞ‘DèC~GUFÿCQUë'})function w.lock.new(a,Z)local r=2+Z;a.a,a.s,a.on={},{},1
for c=1,r do a.a[c]=3+A(6);a.s[c]=0 end
a.left=r*3+4-Z+(ak.s(3)>=7 and 1 or 0)+(ak.has('pick')and 2 or 0)end
function w.lock.push(a,r)local c=a.on
if a.s[c]==a.a[c]then d.err=i('Ğ­KÑ„KéCptHöNSCÃ.');return end
a.s[c]=a.s[c]+r;a.left=a.left-1
local aA=true
if a.s[c]>a.a[c]then a.s[c]=0;a.left=a.left-1;a.msg=i('÷ÌZ&^e[Ñ„KMFAÑÆEe.')elseif a.s[c]==a.a[c]then a.msg=i('Ğ©Á! Ğ¨Ñ„Kptë')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aA=false end end
if aA then J(a.left>=3 and 3 or a.left>=1 and 2 or 1,i('Ğ©QãF+AÌÔHúá.'));return end
if a.left<=0 then J(0,i('Ğ—Bïõ jòUHúíÜMfI jFÔRÅNë'));return end
if a.s[c]==a.a[c]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
function w.lock.word(a,c)local v=a.a[c]-a.s[c];return v==0 and i('')or v<=2 and i('')or v<=4 and i('')or i('')end
local function cP(r)
local q=D(400/r)for c=1,r do local b=40+(c-0.5)*q;f.box(b-21,138,42,226)end
for h=-1,1,2 do f.ball(240+h*208,134,6,2);f.ball(240+h*208,366,6,2)end
f.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);f.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
f.slope(20,122,440,252,7);f.box(20,122,440,252);f.box(14,116,452,264)end
function w.lock.draw(a,e)local r=#a.a;local q=D(400/r)d.text(16,e-4,i('Ğ¥YV ÜMÎ[')..a.left,400,20)f.show('lock'..r,8,114,471,404,function()cP(r)end)
local E=d.oy;d.oy=0
for c=1,r do
local b=40+D((c-0.5)*q);local an=a.s[c]==a.a[c]local c4=346-D(a.s[c]*110/(an and a.a[c]or O(a.a[c]+1,10)))local W=c4-46
local o,bQ={},false
for g=0,7 do local s=142+(W-144)*g/7;o[#o+1]=b+(bQ and 13 or-13);o[#o+1]=I(s);bQ=not bQ end;d.g:polyline(o)
if an then d.ink(b-15,W,30,360-W);d.cut(b-15,234,30,2)else d.cut(b-15,W,30,360-W);for g=0,1 do d.box(b-15+g,W+g,30-g*2,360-W-g*2)end;for g=W+8,352,8 do d.line(b+2,g,b+12,g)end end
if a.on==c and not an then d.g:polyline({b-8,372,b,364,b+8,372,b-8,372});d.ink(b-2,370,4,12)end
d.hit(b-34,110,68,262,H(function()a.on=c end),'pin '..c)end
for g=0,1 do for b=24,452,12 do d.line(b,234+g,b+7,234+g)end end
d.oy=E
for c=1,r do local b=40+D((c-0.5)*q);if a.on==c then d.box(b-40,394,80,30)end;d.bold(b-42,398,w.lock.word(a,c),84,18,true)end
d.wrap(a.msg or(ak.has('eye')or ak.s(6)>=7)and a.a[a.on]>a.s[a.on]and i('ÀMøiLTqõ[ÜMÎI')..(a.a[a.on]-a.s[a.on])..'.'or i('Ğ§NBpo:&õB]ELİIÑ„.'),434,444,22,2)
for c,p in ipairs({{'Ğ§ Â· 1'},{'Ğ VÓÇ2'},{'÷^ÓÇ3'}})do d.btn(8+(c-1)*156,486,152,76,L(p),H(function()w.lock.push(a,c)end))end
d.btn(8,572,464,56,i('Ğ‘'),H(function()a.quit=1;J(0,i('Ğ—Ëã ÜMdA×Á O.'))end))
end
w.safe={name={'÷Ñ„'},at={440,67}}N.add('safe',w.safe.name,{'ùAAÄBpÄFLZ tAßEoÁë'},{'ùCpQOdAHĞ Z&sQOr ÜÁdUT[AA]KïeCÄEVr ZFCÌFYpMVPFñí]K]HıàBïI~GUÒFNSCç[TWV+Qqzo è×.'},
{'ıy^ÄILç[oÁKD*H÷J~MBè×[ŞáPdUC rFÆ ÃT.'})local ay=16
function w.safe.new(a,Z)a.left,a.i,a.t,a.bags=16-Z+(ak.has('pick')and 2 or 0),1,{},0;a.a=A(ay)end
local function b3(k,n)local v=R(k-n);return ai(v,ay-v)end
w.safe.away=b3
function w.safe.listen(a,c)if a.t[c]then return end
local v=b3(c,a.a);a.left=a.left-1
if v==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and i('Ğ©Á! şÄÚÁRsÃõ D*ÏHĞ˜ÿSC=õÿCÄ.')
if a.i>3 then a.open=1;a.msg=i('şïI~áfHöÏAçF]ÃA].')else a.a=(a.a+2+A(ay-5))%ay+1 end
return
end
a.t[c]=v==1 and 3 or v<=3 and 2 or v<=5 and 1 or 4
a.msg=({i('Ğ“FMVP.'),i('úÁÌ×HĞ“-ÆÌ.'),i('Ğ—O! ÷Vr Z.'),i('Ğ¢.')})[a.t[c]]
if a.left<=0 then a.msg=nil;J(0,i('÷*RQÅGïSFÆì NQEÃKÄ.'))end
end
function w.safe.risk(a)return O(1,4+a.bags*9-ai(4,O(0,a.left)))end
local function cy(cq)
local b,e=240,294
if cq then
for c=0,5 do local k,n=176+c%3*62,372-D(c/3)*66;f.path({k-8,n-14,k+8,n-14});f.shape({k-22,n+20,k-26,n,k-14,n-20,k-8,n-28,k+8,n-28,k+14,n-20,k+26,n,k+22,n+20},c%2==0 and 3 or 2,1)end
f.lines(128,396,220,24,3);f.box(124,150,228,272)
f.ball(420,284,10,1,26);f.shape({360,128,452,150,452,424,360,444},4);f.box(112,138,252,296)else
f.ball(b,e,12,1);for c=0,3 do local k=c*at/2+0.4;f.limb(b,e,5,b+af(k)*46,e+ae(k)*46,4,2);end
f.ball(b,e,56,3);f.ball(b,e,62,2)for c=1,ay do local k=(c-1)/ay*2*at-at/2;f.path({b+af(k)*64,e+ae(k)*64,b+af(k)*76,e+ae(k)*76})end
f.ball(b,e,80,2);f.ball(b,e,148,2)for c=0,3 do f.ball(c%2==0 and 60 or 420,c<2 and 142 or 446,8,3)end
end
if not cq then f.slope(36,124,408,340,9)end
f.box(36,124,408,340);f.box(28,116,424,354)end
function w.safe.draw(a,e)local E=d.oy
if a.open then
d.text(16,e-4,i('ö ÃT V[')..a.bags,400,20)
f.show('vault',8,114,471,472,function()cy(true)end)d.wrap(a.msg or i('Ğ•ÿÁ Yó? Ğ—BïõÚí.'),462,444,24,2)if a.bags<6 then d.btn(8,516,464,70,i('öİIã Çè×B')..w.safe.risk(a)..'%',H(function()
local u=w.safe.risk(a);a.bags=a.bags+1;a.msg=nil
if A(100)<=u then a.alarm=1;J(1,i('ıXãX j×OWBõ ÌøHÀoÎIÊ rFÆ ÃT.'))end
end))end
d.btn(8,594,464,60,i('Ğ¥PSFY'),H(function()J(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and i('şïIjáòBuHĞ£G TsXEÄMFÆÉì.')or i('úáÌFL~QAAjáÌHĞ­Õ.'))end))
return
end
d.text(16,e-4,i('Ğ§ ')..a.i..i('  3 Â·  ')..a.left,400,20)f.show('safe',8,114,471,472,function()cy()end)d.oy=0
for c=1,ay do
local k=(c-1)/ay*2*at-at/2;local b,s=I(240+af(k)*114),I(294+ae(k)*114)
local p=a.t[c]if p then
d.cut(b-17,s-15,34,30)if p==4 then d.ink(b-3,s-3,6,6)else for g=1,p do for h=0,1 do local o={};for u=-3,3 do o[#o+1]=I(b-12+af(u*0.3)*(g*8+h));o[#o+1]=I(s+ae(u*0.3)*(g*8+h))end;d.g:polyline(o)end end;d.ink(b-14,s-2,4,4)end
else d.text(b-18,s-10,tostring(c*5),36,18,true)end
d.hit(b-21,s-21,42,42,H(function()w.safe.listen(a,c)end),'mark '..c)end
d.oy=E
d.wrap(a.msg or i('À^êSCEAÃS:WSCpõCQOë'),462,444,24,2)d.btn(8,594,464,60,i('Ğ£FLí'),H(function()a.quit=1;J(0,i('÷Ñ„ ÜMdA@.'))end))
end
w.shelf={name={'Ğ›'},at={440,67}}N.add('shelf',w.shelf.name,{'öİIÅ^V ÆL*CAÔAsïHöR ÁZFsï.'},
{'ùCpÎ=õõ UÕHúóR FYó  ]HÙoVôiUçF~hCyRSFDQÛAjáqõKuhHùÚrWÄeFÆy&Qz=õÿ[LÁFLDK^AuNÁÒHĞœyUB~ÁKÍEpAY.'},
{'Ğ—Ë@R*+J:RY NÖ DãHĞ§rs*CuFr ë'})local bj={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local bF={{{''},1},{{' Ñ„'},2},{{''},3},{{''},5}}local function bd(a,b,e)local u=bj[a.m][e];return not u or b<1 or b>6 or u:sub(b,b)=='#'or e==6 and u:sub(b,b)~='D'end
local function cA(z)z=(z-1)%18+1;if z<=5 then return z,1 elseif z<=9 then return 6,z-5 elseif z<=14 then return 6-(z-10),5 else return 1,5-(z-15)end end
local function by(a)local b,e=cA(a.o);local t,m=cA(a.o+a.d);local a1,a2=t-b,m-e;local a7={}if a.blind==0 then for c=1,3+a.seen do local k,n=b+a1*c,e+a2*c;if bd(a,k,n)or n>5 then break end;a7[k*10+n]=true end end
return a7,b,e,a1,a2
end
local function cv(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local u=A(100);a.nx=u<=6+a.lv*4 and 3 or u<=16+a.lv*6 and 2 or 1
end
w.shelf.sees,w.shelf.wall,w.shelf.THING=by,bd,bF
function w.shelf.new(a,Z)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=Z,A(2),5+A(3),1,1,0,{},0,0,0,2+(ak.has('soft')and 1 or 0),0
a.x,a.y=bj[a.m][6]:find('D'),6
local cp,ca={13,33,43,63,23,53},{11,61,31,41,21,51}for c=1,2 do a.g[table.remove(cp,A(#cp))]=c end
for c=3,4 do a.g[table.remove(ca,A(#ca))]=c end
end
local function cu(a)local m,b,e=by(a)if a.y==6 or not(m[a.x*10+a.y]or b==a.x and e==a.y)then return end
if ak.hit(ah(6+(ak.s(3)-5)*4+(ak.has('soft')and 12 or 0),0,40))then d.err=i('ú&~QÅEpfäM EMà.');return end
a.seen=a.seen+1;d.err=i('ûĞ§-ÆÿU?ü öiJPoqUC.')
if a.seen>=2 then d.err=nil;J(0,i('ûĞ NIÔïr TÈüHĞ›íjáfIpNÁFÔRÏo.'))end
end
function w.shelf.go(a,k,n)if R(k-a.x)+R(n-a.y)~=1 or bd(a,k,n)then return end
local Q,aW,av=by(a)if aW==k and av==n then d.err=i('Ğ¢Ë DKóHĞ›CÉXPÒ.');return end
a.x,a.y,a.n=k,n,a.n+1
local T=k*10+n;local c=a.g[T]if c then a.g[T]=nil;a.bag=a.bag+1;a.sum=a.sum+bF[c][2];d.err=i('ö TÉN[')..L(bF[c][1])..'.'end
if n==6 and a.bag>0 then d.err=nil;J(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,i('ıXãßWBïAÏFioNMAïIËHöÌ.'));return end
cv(a);cu(a)
end
local function dk(c,t,m)local b,e=C.P(t,m,13)if c==1 then f.ball(b-2,e-4,1.4);f.ball(b+5,e-3,1.2);f.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif c==2 then f.lines(b-6,e-11,12,5,2);f.box(b-7,e-16,14,16);f.solid(b-8,e-18,16,2)elseif c==3 then f.path({b,e-11,b,e-16,b,e-11,b+4,e-10});f.ball(b,e-11,7,2);f.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)
else f.ball(b,e-6,2);f.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);f.box(b-12,e-9,24,9)end
C.flat(t-0.27,m-0.27,t+0.27,m+0.27,13,0);C.walls(t-0.27,m-0.27,t+0.27,m+0.27,0,13,{dark=3})end
local function dd(t,m)for c=1,5 do local p=c/6;C.line({t+p,m+0.08,0,t+p,m+0.92,0})end
end
function f.board(q,B,az)for c=0,q do C.line({c,0,0,c,B,0})end;for c=0,B do C.line({0,c,0,q,c,0})end
local k,n={C.P(0,0,0)},{C.P(q,0,0)};local h={C.P(0,B,0)}f.path({h[1],h[2],h[1],h[2]-az,k[1],k[2]-az,n[1],n[2]-az,n[1],n[2]});f.path({k[1],k[2],k[1],k[2]-az})
C.hatch(k[1],k[2]-az,n[1],n[2]-az,n[1],n[2]-az+6,k[1],k[2]-az+6,5)end
function w.shelf.draw(a,e)local db,aW,av,a1,a2=by(a)d.text(16,e-4,i('ö TÉÿ[')..a.bag..i(' Çj@i')..a.seen..i('  2'),410,18)
d.bold(16,e+20,a.blind>0 and i('Ğ¥ó ÿzyUFYV[')..a.blind or i('Ğ¥  ')..({i('LÁKMë'),i('LDKptë'),i('Á!')})[a.nx],410,19)
local T='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for c in pairs(a.g)do T=T..','..c end
f.show('shop'..a.n..':'..#T..T:sub(1,22),4,134,475,492,function()local X={}for n=1,6 do for k=1,6 do local cQ=bj[a.m][n]:sub(k,k)local ce=k*10+n
if k==a.x and n==a.y then X[#X+1]={k+n+0.2,1,k,n}end
if k==aW and n==av then X[#X+1]={k+n+0.1,2,k,n}end
if n<6 and cQ=='#'then X[#X+1]={k+n,3,k,n}elseif a.g[ce]then X[#X+1]={k+n,4,k,n,a.g[ce]}end
end end
table.sort(X,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)
for Q,p in ipairs(X)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l+5,50,{coat=1,hat='cap'})elseif p[2]==2 then f.man(b,l+5,54,{coat=2,legs=1,belt=true,face=(a1-a2)<0 and-1 or 1,back=a1+a2<0,arms={22,60,-14,46}})elseif p[2]==3 then
for g=0,2 do C.round(t-0.28+g*0.28,m-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
C.flat(t-0.44,m-0.4,t+0.44,m+0.4,34,0)for g=1,2 do C.line({t-0.44,m+0.4,g*11,t+0.44,m+0.4,g*11});for h=0,4 do local k,n=C.P(t-0.36+h*0.18,m+0.4,g*11);f.box(k-2,n-6-h%2*2,4,5+h%2*2)end end
C.walls(t-0.44,m-0.4,t+0.44,m+0.4,0,34,{dark=3})else dk(p[5],t,m)end
end
for c in pairs(db)do dd(D(c/10)-1,c%10-1)end
local v=bj[a.m][6]:find('D');C.line({v-0.85,5.15,0,v-0.15,5.15,0,v-0.15,5.85,0,v-0.85,5.85,0,v-0.85,5.15,0});for g=1,4 do C.line({v-0.85+g*0.14,5.2,0,v-0.85+g*0.14,5.8,0})end
C.line({v-1,5,0,v-1,6,0,v,6,0,v,5,0})for g=0,2 do local k,n=C.P(1+g*1.8,0,26);local h,y=C.P(2.2+g*1.8,0,26);for u=0,4 do local j,s=k+(h-k)*(u+0.5)/5,n+(y-n)*(u+0.5)/5;f.box(j-3,s-9-u%2*3,6,9+u%2*3)end;f.path({k,n,h,y});f.path({k,n+2,h,y+2})end
for g=0,1 do local k,n=C.P(0,1+g*2.2,20);local h,y=C.P(0,2.3+g*2.2,20);f.path({k,n,h,y,h,y-30,k,n-30,k,n,(k+h)/2,(n+y)/2,(k+h)/2,(n+y)/2-30});f.path({k,n-15,h,y-15})end
f.board(6,5,62)end,{38,23,240,206})local E=d.oy;d.oy=0
for c=1,4 do local k,n=a.x+({1,-1,0,0})[c],a.y+({0,0,1,-1})[c]
if not bd(a,k,n)then local b,s=240+(k-n)*38,206+(k+n-1)*23;d.hit(b-37,s-22,74,44,function(o,g)if o then local j,p=(o-240)/38,(g-206)/23;local h,y=D((j+p)/2)+1,D((p-j)/2)+1;if R(h-a.x)+R(y-a.y)==1 and not bd(a,h,y)then k,n=h,y end end
H(function()w.shelf.go(a,k,n)end)()
end,k..':'..n);if not(k==aW and n==av)then d.g:polyline({b-30,s,b,s-18,b+30,s,b,s+18,b-30,s})end end
end
d.oy=E
d.text(16,480,i('Ğ ZËALTjeFÕBêÓÏ.'),448,17)d.btn(8,506,228,62,i('Ğ–'),H(function()a.n=a.n+1;cv(a);cu(a)end))
d.btn(244,506,228,62,i('Ğ‘GåyU Ç')..a.coin,H(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;d.err=i('ĞœyUBLP^fILÅ^×HĞ¥óÚÁ Á&P.')else d.err=i('ĞœyzßCU.')end end))
d.btn(8,576,464,56,i('öNÏIÁä'),H(function()a.quit=1;J(0,i('öRNÏòÁWBLAAÕ^Aç.'))end))end
N.add('till',w.till.name,{'şÊØ ñeFÁÚÕPQÚ.'},
{'÷ï ø@BAßEMHùCpyUiAçFyAKp^×HĞ§r @CyUFr ë'},{'úí&ØCLKQFCAİ.'})
w.till.at={440,67}local bC={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function b6(b,e,c,u)local E=d.oy
if c>=6 then local q,B=I(u*1.5),I(u*0.85);d.cut(b-q,e-B,q*2,B*2);d.box(b-q,e-B,q*2,B*2);d.box(b-q+4,e-B+4,q*2-8,B*2-8)
if u>16 then for h=-1,1,2 do for g=0,5 do d.line(b+h*(q-8)-3,e-B+10+g*4,b+h*(q-8)+3,e-B+8+g*4)end end end
d.bold(b-q,e-(u>16 and 13 or 9),bC[c][1],q*2,u>16 and 22 or 15,true);return end
for g=0,1 do local o={};for k=0,20 do o[#o+1]=I(b+af(k*0.31416)*(u-g));o[#o+1]=I(e+ae(k*0.31416)*(u-g)+E)end;d.g:polyline(o)end
if u>16 then
local o={};for k=0,35 do local h=k*at/18*1;local j=k%2==0 and u-4 or u-1;o[#o+1]=I(b+af(h)*j);o[#o+1]=I(e+ae(h)*j+E)end;d.g:polyline(o)end
d.bold(b-u,e-(u>16 and 12 or 8),bC[c][1],u*2,u>16 and 21 or 15,true)end
local function cR()for c=0,3 do for g=0,2 do f.box(384+c*17,168+g*13,11,8)end end
f.box(388,132,60,18);f.box(380,126,76,28);f.shape({374,220,380,158,456,158,464,220},2);f.lines(364,222,104,12,3);f.box(364,220,104,16)f.shape({182,236,190,222,226,218,234,236},3);f.path({196,221,200,208,216,206,220,219})f.lines(8,238,464,10,2);f.box(8,236,464,13)
for c=0,5 do f.box(16+c*76,340,68,14)end;f.box(8,334,464,26)end
function w.till.draw(a,e)local cG={1,5,10,25,50,100,200}local function bT(r)return'$'..r//100 ..'.'..(r%100<10 and'0'or'')..r%100 end
local g=a.q[a.i];local ad,r=0,#a.put
for Q,c in ipairs(a.put)do ad=ad+cG[c]end
f.show('till',8,92,471,362,cR)local E=d.oy;d.oy=0
d.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)d.text(146,100,L(aa.BUYER[g[3]]),224,17)d.text(146,130,i('Ğ¦ ')..bT(g[1]),220,21);d.text(146,158,i('ş ')..bT(g[2]),220,21)
d.text(16,254,i('ù  ')..bT(ad),330,19)for c,z in ipairs(a.put)do b6(30+(c-1)%14*32,304,z,z>=6 and 11 or 10+z)end
d.oy=E
e=352
for c=1,7 do local b,s=8+(c-1)%4*117,e+D((c-1)/4)*88;b6(b+56,s+40,c,c>=6 and 34 or 25+c*3);d.hit(b,s,112,82,H(function()if#a.put<14 then a.put[#a.put+1]=c end end),bC[c][1]..(c<6 and i(' ø')or''))end
d.btn(359,e+92,113,74,i('Ğ£'),H(function()a.put[#a.put]=nil end))d.btn(8,e+182,464,66,i('úÊØ'),H(function()aa.change(a,ad,r)end))if a.note then d.text(16,e+252,a.note,448,17,true)else d.text(16,e+252,i('ÀÕPQI')..a.i..i('  3'),448,17,true)end
end
local function cZ(b,e,j,c,u)local F=j/2;local S,l=b+F,e+j-10
if c==1 then for g=0,4 do f.tree(I(S+({-18,14,-2,-26,26})[g+1]*j/84),I(l-({0,3,14,22,26})[g+1]*j/84),I((34+(u+g)%3*4)*j/84),(u+g)%3>0)end
elseif c==2 then f.tree(I(b+j*0.82),I(e+j*0.62),I(j*0.3));f.water(S,e+F+4,j*0.38,j*0.24)
elseif c==3 then f.house(S-j*0.06,l,j*0.42);if u%2==0 then f.tree(I(b+j*0.86),I(l),I(j*0.34))end;if j>70 then f.house(S+j*0.08,l-j*0.36,j*0.3)end
elseif c==4 then f.hill(S-8,l,j*0.34,j*0.3);f.hill(S+j*0.14,l-j*0.22,j*0.28,j*0.26)
elseif c==5 then for g=0,5 do f.wheat(b+j*(0.22+g%3*0.28),e+j*(0.46+D(g/3)*0.42))end
else for g=0,2 do local k,n=b+j*(0.25+g*0.24),e+j*(0.4+(g+u)%3*0.2);f.path({k-6,n,k-3,n-7,k,n,k+3,n-8,k+6,n})end end
end
N.add('seek',w.seek.name,{'ùAFBrRfÚMHúÓK Ye+ Uã.'},
{'ùSCpUÕFALSdìÌí ÄZ:&ßEVsE]YçFSRïFOäãFÓÉ]ÄÎãHĞ¢Ìí1 ]S[ÿSC&Î=+UH÷JOCCìÌçFAUã ÜôUdM.'},
{'ÀGiyPÒ:WÁK-ÆÃHĞ§r @CŞFr ë'})w.seek.at={440,67}function w.seek.draw(a,e)local j=D(460/a.w);local ax,W=240-D(j*a.w/2),118
local dl=a.gig==nil and bi.current and(bi.current.roleId==61 or bi.current.roleId==62 or bi.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+A(50)d.text(16,e-4,i('ÀG ÜMÎ[')..a.left,410,20)f.show('seek'..a.w..':'..a.seed,4,W-2,475,W+a.w*j+2,function()
for n=a.w,1,-1 do for k=1,a.w do local u=(k*11+n*17+k*n*5+a.seed)%12
local c=dl and(u<7 and 3 or u<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[u+1]cZ(ax+(k-1)*j,W+(n-1)*j,j,c,u)end end
for c=0,a.w do for g=0,a.w*4-1 do f.path({ax+c*j,W+g*j/4+3,ax+c*j,W+g*j/4+11});f.path({ax+g*j/4+3,W+c*j,ax+g*j/4+11,W+c*j})end end
end)local E=d.oy;d.oy=0
for n=1,a.w do for k=1,a.w do
local b,s=ax+(k-1)*j,W+(n-1)*j;local c=k*10+n;local m=a.t[c]if m then local F=b+D(j/2);local B=s+D(j/2)-24;d.cut(F-22,B-4,44,52);d.box(F-20,B,40,34);d.box(F-18,B+2,36,30);d.ink(F-2,B+34,4,14);d.bold(F-20,B+5,tostring(m),40,23,true)
else d.hit(b,s,j,j,H(function()aa.dig(a,k,n)end),k..':'..n)end
end end
d.oy=E
local V=W-18+a.w*j+12
d.wrap(a.n==0 and i('ùOCÌC&N=ó[ì ~TUdßë')or i('Ğ§ÄEpìÌ[DßEVsE]Yç.'),V,444,22,2)
end
N.add('pipes',w.pipes.name,{'ÀGtAÌOõ KYBBEÔYBJBO.'},{'ùSCpÕãFAyÚïÁÒHıA=óõdJ.'},{'Ğ›O&f[~VHĞ§r @CL*VFr ë'})
N.add('lathe',w.lathe.name,{'÷İI j~VAGÓDßFßEÏe.'},{'Ğ“Ã+ŞY&OzeFD+MFAuBIõH÷]MBÃF JNBÜ*e.'},{'÷İIÌCQdÄJS.'})
N.add('order',w.order.name,{'ÀVhåjTÅEËİF Z CLë'},{'ÀGSCÄãF]SCûÙLOüFLZRJCTñAELÕ.'},{'úASõHĞ‘Ö ORztÿë'})
N.add('truth',w.truth.name,{'ùAàFÆÁ.'},{'÷VBJÔWCLKÃ&sÃZHĞ˜ÿSCàFAVBõKr&ÄFA]SCpÍ.'},{'şCDhALHúOCÉàFA]Dÿ+Á.'})
N.add('purse',w.purse.name,{'öÏIQÁFLíŞê&~oKsÃõ D*Ï.'},{'ö YKEÃFAÃÚhUÒHÀ]õØFjLOCLãäOFàByWC~oKpf.'},{'ÀYèOCEEJ:RfÚMHĞ¢Jq+oÁ J[QÁ M.'})
N.add('escape',{'À'},{'ÀNAhFuJdEïÁA D@iANQÖHùBÑÆÏÓBY.'},{'ùSCpÎ=õõ UÕ:RiÁFAJ&ÏdAAfVHĞ‘QCÎÿ@EfHıtËAL@iUçF~hCKp=õÿr Y[BÉDHĞ—BÿTARfWCSFBfVRSHú&~oKpUÕÅN=&u.'},
{'ÀMÄI  ^AfVZ[hÚKEè×HşEJUBoøÊYV.'})local U={}d.Escape=U
local P=7
U.N=P
local function aP(k,n,p)local r=n-k;p=p%(2*r);return p<=r and k+p or n-(p-r),p<r and 1 or-1 end
function U.light(h,c,p)p=p+h.o[c]if c==1 then p=p%12;if p<3 then return 2+p,2 elseif p<6 then return 5,2+p-3 elseif p<9 then return 5-(p-6),5 else return 2,5-(p-9)end end
return(aP(2,6,p)),h.row
end
function U.guard(h,p)local b,v=aP(1,P,p+h.o[3]);return b,h.gr,v end
function U.seen(h,b,e,p)if not h.box[b*10+e]then for c=1,2 do local k,n=U.light(h,c,p);if R(k-b)+R(n-e)<=1 then return c end end end
local k,n,v=U.guard(h,p)return n==e and(k==b or k+v==b)and 3 or nil
end
function U.solve(h)local g,aA,c={{h.x,h.y,h.t,h.up or 0,0}},{},1
while g[c]do
local j=g[c];c=c+1
for v=1,6 do
local b,e,t=j[1]+({1,-1,0,0,0,0})[v],j[2]+({0,0,1,-1,0,0})[v],0
if v==6 then t=j[4]+1 end
if b>=1 and b<=P and e>=1 and e<=P and(v<6 or b==h.gx and e==1)and j[3]+1<=30 then
if t==2 then return j[5]+1 end
local T=((j[3]+1)*100+b*10+e)*2+t
if not aA[T]and not U.seen(h,b,e,j[3]+1)then aA[T]=true;g[#g+1]={b,e,j[3]+1,t,j[5]+1}end
end
end
end
end
function U.new()local h
for c=1,40 do
h={x=1+A(2),y=P,t=0,gx=2+A(4),o={A(12),A(8),A(12)},row=2+A(3),gr=3+A(2),box={},left=0+(ak.s(3)>=7 and 1 or 0)+(d.Hero.craftLevel(d.person,24)>=40 and 1 or 0)}
if h.row==h.gr then h.row=h.row==3 and 5 or 3 end
for Q=1,7-c//10 do local k,n=A(P),1+A(P-2);h.box[k*10+n]=1 end
if not U.seen(h,h.x,h.y,0)then local r=U.solve(h);if r and r>=9 then break end end
d.pause(1)end
return h
end
function U.go(b,e,bN)local h=d.Prison.e
if not h or h.over then return false end
if not bN and(R(b-h.x)+R(e-h.y)>1 or b<1 or b>P or e<1 or e>P)then return false end
if bN and not(h.x==h.gx and h.y==1)then d.err=i('÷]MBuNSwIEïÁA D@.');return false end
return K.tx(function()local c0=U.guard(h,h.t)
local aW,av=h.x,h.y
h.t=h.t+1;h.x,h.y=b,e;h.say=nil
if bN then h.up=(h.up or 0)+1 else h.up=nil end
if h.up==2 then h.over,h.win=true,true;h.say=i('ıXõdŞXãBBpËİIÃTHÀE D*ÏÅEè+Aé éóZ.');return true end
local j=U.seen(h,b,e,h.t)local l=U.guard(h,h.t)if av==h.gr and e==av and b==c0 and l==aW then j=3 end
if j then
if h.left>0 then h.left=h.left-1;h.up=nil;h.say=j==3 and i('Ğ§fV+ÜôV^ÒFoMdAÏHÀGwHö*+JWCŞwÁ.')or i('Ğ›ÅGÁÅEqHöiDMADXZFAqÚï^Hö*+JWCLïİ.')
else h.over=true;h.say=j==3 and i('ûıBuJÄ?ü Ğ§fV+Vh^ÚAñD@e.')or i('Ğ› ÜôV^ÒFïÏdAßCÉY^HÙÔB@.')end
elseif h.t>=30 then h.over=true;h.say=i('ùELNQFØ^ XãXWBLÑŠÁHöfÅNwSMAL=A×J.')end
return true
end)end
local aj,aq,b_,b0=32,19,240,198
local function dn(h)local X={}local c_,c1,cY=U.guard(h,h.t)for e=1,P do for b=1,P do
if b==h.x and e==h.y and not(h.over and h.win)then X[#X+1]={b+e+0.2,1,b,e}end
if b==c_ and e==c1 then X[#X+1]={b+e+0.1,2,b,e}end
if h.box[b*10+e]then X[#X+1]={b+e+(0.3),3,b,e}end
end end
table.sort(X,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)for Q,p in ipairs(X)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l-(h.up==1 and 26 or-4)-(h.box[p[3]*10+p[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=h.up and{8,100,-8,92}or nil})
elseif p[2]==2 then local v=cY;f.man(b,l+4,48,{coat=1,hat='helm',face=v,belt=true,arms={14,60,-14,46},hold=function(M,x)f.limb(M(16*v),x(48),1,M(20*v),x(104),0.7,1)end})else C.line({t-0.1,m+0.42,0,t-0.1,m+0.42,15});C.flat(t-0.42,m+0.02,t+0.2,m+0.42,15,0);C.walls(t-0.42,m+0.02,t+0.2,m+0.42,0,15,{dark=3});C.flat(t+0.06,m-0.3,t+0.42,m+0.02,22,0);C.walls(t+0.06,m-0.3,t+0.42,m+0.02,0,22,{dark=3})end
end
local a6={}for c=1,2 do local k,n=U.light(h,c,h.t);a6[c]={k,n}end
local function a_(b,e)for c=1,2 do if R(a6[c][1]-b)+R(a6[c][2]-e)<=1 then return true end end end
for e=1,P do for b=1,P do if a_(b,e)then for g=0,1 do local v=0.03+g*0.04
if not a_(b+1,e)then C.line({b-v,e-1,0,b-v,e,0})end;if not a_(b-1,e)then C.line({b-1+v,e-1,0,b-1+v,e,0})end
if not a_(b,e+1)then C.line({b-1,e-v,0,b,e-v,0})end;if not a_(b,e-1)then C.line({b-1,e-1+v,0,b,e-1+v,0})end
end end end end
for e=1,P do for b=1,P do
local ck=false;for c=1,2 do if R(a6[c][1]-b)+R(a6[c][2]-e)<=1 then ck=true end end
if not ck then for g=0,3 do local p=g/4+0.1;C.line({b-1+p,e-1,0,b-1+p,e,0})end end
end end
local ba,bb=C.P(h.gx-0.5,0,0);for g=-1,1 do f.path({ba+g,bb,ba+g+2,bb-30,ba+g,bb-64})end;for g=1,5 do f.path({ba-3,bb-g*10,ba+5,bb-g*10-2})end
local aQ,aR=C.P(0,0,0)f.ball(aQ,aR-84,5,2);f.box(aQ-16,aR-92,32,20);f.shape({aQ-24,aR-92,aQ,aR-112,aQ+24,aR-92},4);f.lines(aQ-12,aR-72,24,80,4);f.box(aQ-12,aR-72,24,78)
for c=0,27 do for j=1,2 do local p=c/4;local b,e=C.P(j==1 and p or 0,j==1 and 0 or p,56);f.path({b-3,e-6,b+3,e-1});f.path({b+3,e-6,b-3,e-1})end end
for j=1,2 do for s=1,5 do C.line(j==1 and{0,0,s*9,P,0,s*9}or{0,0,s*9,0,P,s*9});for c=0,13 do local p=(c+s%2*0.5)/2;C.line(j==1 and{p,0,s*9-9,p,0,s*9}or{0,p,s*9-9,0,p,s*9})end end end
f.board(P,P,56)end
local function cU()local h=d.Prison.e
if not h then d.screen='prison';return end
if not h.over and N.gate('escape')then return end
d.header(i('Ğ¢õrÈ+h'),h.over and(h.win and i('')or i(''))or i('EJUBYV[').. 30-h.t)
f.show('yard'..h.t..':'..h.x..h.y..h.o[1]..h.o[2]..h.gx..(h.up or 0)..(h.over and 1 or 0),8,88,471,486,function()dn(h)end,{aj,aq,b_,b0})if d.dry then return end
if not h.over then
local E=d.oy;d.oy=0
local function V(b,e)return b_+(b-e)*aj,b0+(b+e-1)*aq end
for n=1,P do for k=1,P do if U.seen(h,k,n,h.t+1)then local b,e=V(k,n);for g=0,1 do d.line(b-9,e-5+g,b+9,e+5+g);d.line(b+9,e-5+g,b-9,e+5+g)end end end end
for c=1,4 do local t,m=h.x+({1,-1,0,0})[c],h.y+({0,0,1,-1})[c]if t>=1 and t<=P and m>=1 and m<=P then local b,e=V(t,m);for g=0,1 do d.g:polyline({b-24+g,e,b,e-14+g,b+24-g,e,b,e+14-g,b-24+g,e})end;d.hit(b-31,e-18,62,36,function()U.go(t,m)end,t..':'..m)end end
d.oy=E
end
if h.over then d.wrap(h.say,470,444,28,4);d.btn(8,620,464,70,h.win and i('Ğ‘Ê è')or i('Ğ  '),function()d.Prison.escaped(h.win)end);return end
d.wrap(h.say or h.x==h.gx and h.y==1 and i('öNÁí ÃTHşBYBpD@FwòWCoÁKJë')or i('Ğ Z[ÕBêÓÏHıt[ËRf Kp=õÿr Y.'),478,410,22,3)
N.mark('escape',440,478)d.btn(8,560,464,64,i('ÀNÊY'),function()U.go(h.x,h.y)end)d.btn(8,632,464,64,(h.up==1 and i('Ğ•ÿÁ !')or i('Ğ›ÖIpD@')),function()U.go(h.x,h.y,true)end)
end
K.reg('play',{screens={escape=cU}})N.add('fight',{'Ğ‘'},{'÷MåNOí^AIN=ALCÁ JV.'},{'ÀELCeFÆy&QU[E]j ]K^È+ØFÃAæÃAjÿSHùB^È+~CyZFpjÿS NOr ^ADá ØGHĞ¢ÁCØá&ÑŠ=õKOFÖWÍEõKÛ.'},
{'÷^iy^Ä:WTH÷PdêeFÓÖÅoj.'})function f.hall(cg)f.show('hall'..cg,8,172,471,432,function()if cg~=2 then
for h=-1,1,2 do local b=240+h*222;f.solid(b-9,206,18,12);for c=0,2 do f.box(b-12,224+c*40,24,16)end;f.lines(b-6,218,12,190,3);f.box(b-6,216,12,194)end
for c=0,2 do local e=230+c*40;f.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},c==1 and 2 or 1)end
end
f.solid(8,410,464,4);for c=0,15 do f.path({8+c*31,432,60+c*24,414})end
local cI={'cap','bowler',false,'scarf','cap',false,'top'}for aD=0,1 do for c=0,8-aD%2 do
local b,s=24+c*54+aD%2*27,412-aD*44;local r=c*5+aD*3
f.man(b,s,128,{coat=r%3==0 and 4 or r%3==1 and 2 or 3,legs=2,hat=cI[r%7+1]or nil,fem=r%7==3,face=b<240 and 1 or-1,arms=r%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for h=-1,1 do local b=240+h*150;f.ball(b,194,6,2);f.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for c=-2,2 do f.path({b+c*10,200,b+c*17,216})end end
f.mark({8,172,471,172,471,180,8,180})end)end
end
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i,aa,f,C,N=d.L,d.Hands,d.Pen,d.Iso,d.Rules
local w,J,H,A=aa.G,aa.finish,aa.act,d.Scene.dice
local function L(m)return i(m[1],m[2])end
local aZ={{{'ĞKELCğô'},{{'ÙhQÎI UïFsİIJ.'},{'Ğ‘ôdDB èçFYiPM.'},{'Ğ¢^AõWñFEJU.'},{'÷hQALçFOAAá.'},{'ÀIç]FøQQ.'},{'ùÆÉLDJM[ÄI]TÏë'}},
{3,{'À~^Ar CGF t.'}},{4,{'÷hQALçFOAAXYø&RY.'}},{5,{'ÀIN]F^fIT+@.'}}},
{{'Ğ®^FjUídU'},{{'Ğ Y^ÒR 1890æYR&rCQOT.'},{'ö&rIzLÁR X.'},{'ö 1908 M SÒFrğEÎr]øP.'},{'ö 1914 OÒWBSQOøë'},{'ö 1920  O G^fIñ.'},{'ö 1930 ~U^&*MUë'}},
{2,{'ö&rIzãy^ OïSU.'}},{5,{'ö 1920 sñIÔBjé.'}},{6,{'ö 1930 ~U^ DXUë'}}},{{'ùÛ]WBá'},{{'Ğ BFLpG.'},{'öÖòpFÁWCJD.'},{'Ğ‘ñs@øPFCøQ.'},{'÷ï ÿçFO TJ.'},{'Ào ÛVÿ Ğ¤ZóFÖÔ.'},{'ÙÅ^È.'}},
{1,{'Ğ BFLpŞ UZ.'}},{2,{'öÖòpFÁ çQ.'}},{3,{'Ğ‘ñs@øPFøQRCo]øP.'}}},
{{'ÀGãX&uJOdEjh'},{{'úáòÚ@FoòİIQV.'},{'Ğ—BV+jh:&r.'},{'ÀG[×FyAK jJ.'},{'öNÒWU.'},{'ıJåè^A QÁÈ.'},{'Ùáò fsFCÔ.'}},
{2,{'Ğ—BV+jh[İ]øP.'}},{4,{'öNMÄICİ.'}},{6,{'Ùáò KC@FswİIJ.'}}},{{'À '},{{'ıuÛFİIU.'},{'ĞœDI*]FÖÅİ@.'},{'ùà UèFCLVÈ.'},{'öÅGZæYÅowBNÁT.'},{'Ğ‘Sd+Aç.'},{'öKXãF* ]zË.'}},
{2,{'ĞœDI*]FdQ.'}},{3,{'ùà UèFLVÈRCt.'}},{4,{'şqøÊz]jR^BL.'}}},{{'Ğ fÄOCGY'},{{'úYRRÎrIJ.'},{'ÀNqdDíswİFLf.'},{'öJRÚ@Fu=.'},{'Ğ¢UR AfB.'},{'ıy]R tIJ.'},{'ùñõÅGY&KÅoM.'}},
{2,{'ÀNqdDí&rIJFLf.'}},{4,{'Ğ¢UR Yó]øÊJ.'}},{6,{'ùñõÅGY DK w.'}}},
{{'Ğ øKÿ+dDXV'},{{'ùÖÊTDä.'},{'Ğ—MåYFLDåpày.'},{'ıàBjçSFLXS.'},{'öåfWBMZ àë'},{'÷İIAÊLDİ.'},{'ÀYÊhFEUe.'}},
{2,{'Ğ—MåYFIÉS.'}},{3,{'ıàBjÁUFLXS.'}},{6,{'ÀYÊBfsEqç.'}}},{{'úÁKeeED*'},{{'ÙD^RswİIJ.'},{'öÚeIM&VFjÄM.'},{'ösBuÁ&ÛFjAøQ.'},{'ö UC^ FYó.'},{'ö tIJQ.'},{'ö&rIBM&@.'}},
{3,{'ösBuÁ&ÛFÉDq&EDÛ.'}},{4,{'ö UC^ FYóFGÁ.'}},{5,{'ö AfBeAQEXøë'}}},
{{'Ğ—ÿ'},{{'Ğ¯FĞœP+Ğ˜F JZ ë'},{'şZ Üõ D+ñN.'},{'÷ Û[pÍEM.'},{'Ğ§fRÏÕFyAÿÁ .'},{'÷uÕ OZ[pèKË.'},{'ÀYÄMÅA&UQ.'}},
{1,{'Ğ¯FLÈ+ĞœP+Ğ˜F&Ë.'}},{3,{'÷ Û[Á  @WzAÉ.'}},{6,{'ÀYÄMÅA&UQF Yetë'}}},
{{'ÙípuUO'},{{'öQÎ=sd×.'},{'ıXÁsqFÁQ êCq.'},{'ÀN=O+ÃSFjO+ÃS.'},{'Ğ¢h YóFÓ*.'},{'ÀGï@WBhC&Î=Z.'},{'÷Î= *äŞKÿÁ.'}},
{2,{'ıXÁsqFYÓ O Uë'}},{4,{'Ğ¢hBUFJ~z~Ìe.'}},{5,{'Ğ•ÿÁWCLDG@FÖK*+Y.'}}},}aa.DOC=aZ
local cH={{'Ğ‘'},{'Ğ¯ÿ'},{'Ğœ'},{'Ğ‘'},{'Ğ§'},{'Ğ¨'}}w.ledger={name={'ù '},at={440,67}}N.add('ledger',w.ledger.name,{'ùFÆÉìFpTZ  Á DXV.'},
{'şÕ@[YpDGíLoK ÜMÈA^AEJÔ&ZH÷Û:&ÎSCÿApLTFWÛe+YpDGíÁHĞœç[İIY]VäYpLQTHùSCpFÆÉì.'},
{'úóÅGÅGDİF*WU.'})local function cs(a)local c=a.kind[a.i]a.tip=nil
if c==1 then
local v;repeat v=A(#aZ)until v~=a.last;a.last=v
local q=2+A(#aZ[v]-2);a.doc,a.wr,a.bad=v,q,aZ[v][q][1]
elseif c==2 then
a.num,a.put={},{}local ao={}for g=1,6 do local r=1+A(a.lv==1 and 3 or 4);a.num[g]=r;for Q=1,r do ao[#ao+1]=g end end
while#ao>24 do local g=ao[#ao];if a.num[g]>1 then a.num[g]=a.num[g]-1 end;ao[#ao]=nil end
if a.lv==1 then a.put=ao else while#ao>0 do a.put[#a.put+1]=table.remove(ao,A(#ao))end end
a.bad=A(6);a.off=a.num[a.bad]<=1 and 1 or A(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=A(2),A(5),A(6)end
end
function w.ledger.new(a,Z)local k={1,2,3};a.kind={}for c=1,3 do a.kind[c]=table.remove(k,A(#k))end
a.lv,a.i,a.miss,a.z=Z,1,0,a.z;cs(a)
end
local function bI(a,c)return H(function()if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;J(a.miss==0 and 3 or 2,i('öCA]@HúpBìTdDJFÆÁ ~QAÜS.'))else d.err=i('ùÌH÷=õÿ+DX.');cs(a)end
else a.miss=a.miss+1;d.err=i('Ğ—wIÁRNe.');if a.miss>=2 then J(a.i>1 and 1 or 0,i('öiÄJ^AïeHĞ¢NIãsë'))end end
end)end
local function au(c,b,l)
if c==1 then f.path({b-13,l-9,b+13,l-9});f.path({b-13,l-25,b+13,l-25});f.shape({b-10,l,b-14,l-10,b-14,l-24,b-10,l-34,b+10,l-34,b+14,l-24,b+14,l-10,b+10,l},3)elseif c==2 then f.path({b-15,l-15,b+15,l-15});f.path({b-15,l-2,b+15,l-28});f.box(b-16,l-30,32,30)
elseif c==3 then f.shape({b-5,l-27,b-9,l-35,b,l-31,b+9,l-35,b+5,l-27},2);f.path({b-6,l-26,b+6,l-26});f.shape({b-15,l,b-16,l-14,b-5,l-27,b+5,l-27,b+16,l-14,b+15,l},4,1)elseif c==4 then f.solid(b-3,l-39,6,5);f.box(b-6,l-17,12,10);f.shape({b-10,l,b-11,l-20,b-4,l-27,b-4,l-35,b+4,l-35,b+4,l-27,b+11,l-20,b+10,l},3)
elseif c==5 then f.path({b,l-18,b,l-26,b,l-18,b+6,l-16});f.ball(b,l-18,12,2);f.ball(b-8,l-33,4);f.ball(b+8,l-33,4);f.ball(b,l-18,15,3);f.shape({b-12,l,b-8,l-7,b+8,l-7,b+12,l},1)else f.solid(b-10,l-12,20,4);f.shape({b-10,l-4,b-9,l-25,b+9,l-25,b+10,l-4},3);f.ball(b,l-4,18,2,4)end
end
local function dh(b,e,q,B,bx,ar)local l=e+B-22;local F=b+q/2
if bx==1 then
local M=F-4
if ar~=1 then f.path({M-50,l-26,M-50,l-52,M-34,l-46,M-50,l-41})else f.path({M-50,l-26,M-50,l-52})end
for c=0,ar==2 and 2 or 3 do f.ball(M-30+c*18,l-10,4,2)end
f.shape({M-60,l-22,M+58,l-22,M+46,l,M-46,l},4)
f.solid(M-4,l-56,14,5);if ar==3 then f.solid(M+18,l-52,12,5);f.box(M+18,l-52,12,18)end
f.box(M-4,l-56,14,22)f.lines(M-30,l-34,62,12,4);f.box(M-32,l-34,66,12)local j=ar==4 and-1 or 1
for c=0,2 do f.ball(M+4+j*(8+c*16),l-64-c*4,6+c*2,2,5+c)end
for c=0,ar==5 and 1 or 2 do local o={};for g=0,14 do o[#o+1]=b+14+g*(q-28)/14;o[#o+1]=l+4+c*5+(g%2)*3 end;f.path(o)end
else
local M=F+10
if ar~=1 then f.box(M+12,l-60,8,16)end
f.shape({M-34,l-38,M,l-62,M+34,l-38},4)for c=0,ar==2 and 1 or 2 do f.solid(M-22+c*17,l-30,9,12)end
f.box(M-28,l-38,56,34)f.path({F-60,l-4,F-60,l-18});if ar==3 then f.shape({F-74,l-16,F-60,l-48,F-46,l-16},3)else f.ball(F-60,l-30,15,3)end
f.shape(f.soft({b+8,e+B-12,b+30,l-6,F,l-10,b+q-30,l-4,b+q-8,e+B-12}),2)local k,n=b+q-36,e+30
f.ball(k,n,8,2);for c=0,ar==4 and 6 or 7 do local h=c*math.pi/4;f.path({k+math.cos(h)*12,n+math.sin(h)*12,k+math.cos(h)*19,n+math.sin(h)*19})end
for c=0,ar==5 and 0 or 1 do local t,m=b+30+c*26,e+26+c*10;f.path({t-8,m-4,t-4,m-7,t,m,t+4,m-7,t+8,m-4})end
end
f.path({b+7,e+7,b+q-7,e+7,b+q-7,e+B-7,b+7,e+B-7,b+7,e+7})local o={};local function bo(aG,aI,be,bf,r)for c=0,r-1 do for g=0,1 do local p=(c+g/2)/r;local E=g==0 and 0 or 3;o[#o+1]=aG+(be-aG)*p+(aI==bf and 0 or(aG>F and-E or E));o[#o+1]=aI+(bf-aI)*p+(aG==be and 0 or(aI>e+B/2 and-E or E))end end end
bo(b,e,b+q,e,18);bo(b+q,e,b+q,e+B,11);f.path(o);local h={o[#o-1],o[#o]};o={}bo(b+q,e+B,b,e+B,18);bo(b,e+B,b,e,11);o[#o+1]=b;o[#o+1]=e;f.path(o)end
function w.ledger.draw(a,e)local c=a.kind[a.i]d.text(16,e-4,i('÷ ')..a.i..i('  3 Â·  ')..a.miss..i('  2'),410,19)
local E=d.oy
if c==1 then
local v=aZ[a.doc];d.oy=0
f.show('desk',8,122,471,640,function()f.shape({36,118,36,142,44,146,50,140,50,124},2)f.shape({440,126,440,158,468,158},4);f.shape({12,126,440,126,468,158,468,636,12,636},2)end)d.bold(60,134,L(v[1]),370,23);d.line(28,172,452,172)
for g=1,6 do local ap=176+(g-1)*75
d.text(26,ap+12,g..'.',30,20);d.wrapAt(L(g==a.bad and v[a.wr][2]or v[2][g]),60,ap+12,392,26,2)if g<6 then d.line(28,ap+74,452,ap+74)end
d.hit(12,ap,456,74,bI(a,g),'line')end
elseif c==2 then
d.text(16,e+18,i('÷ïCLAWÛe.'),410,18)
d.oy=0
local T='store';for Q,m in ipairs(a.put)do T=T..m end
f.show(T,8,134,471,400,function()for u=0,2 do local l=208+u*84
for g=1,8 do local m=a.put[u*8+g];if m then au(m,54+(g-1)*53,l)end end
f.lines(20,l,440,7,3);f.box(20,l,440,7)end
for h=0,1 do f.box(12+h*446,140,10,256)end
f.slope(22,142,436,250,34)end)for g=1,6 do local b,s=8+(g-1)%2*236,412+D((g-1)/2)*76
d.box(b,s,228,70);d.text(b+12,s+24,L(cH[g]),130,21);d.bold(b+150,s+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)d.hit(b,s,228,70,bI(a,g),'line')
end
else
d.text(16,e+18,i('ÀİI]DÿäYpLQTHıT?'),410,18)d.oy=0
f.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do dh(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do d.hit(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,bI(a,g),'line')end
end
d.oy=E
end
w.scale.at={440,67}N.add('scale',w.scale.name,{'úNåÏÈRwÚGTFAJj.'},{'À*ã Kp×+HöOsC*A[ ×+dêSdÚGÕäLàzrFÅJ×RDÁK]ŞHùSCpõ ÿÁ JFApïÁÒR *Õ.'},
{'öwijNòGe:RHĞ§rsMCKèøìFr éCTD×.'})local bG,b2={22,27,33,40},{24,31,39,48}local function cC(b,l,c,j)local q,B=bG[c]*j/2,b2[c]*j;local r=q*0.4
f.box(b-q*0.62,l-B*0.5,q*1.24,B*0.36)f.shape({b-q,l,b-q,l-B*0.58,b-r,l-B*0.68,b-r*0.7,l-B*0.8,b+r*0.7,l-B*0.8,b+r,l-B*0.68,b+q,l-B*0.58,b+q,l},1)f.ball(b,l-B*0.9,r,1,B*0.12)end
function w.scale.draw(a,e)if not a.l then a.l,a.r={},{};for c=1,#a.w do a.l[c],a.r[c]=a.at and a.at[c]==-1 or false,a.at and a.at[c]==1 or false end;a.at=nil end
local bv,ad=a.need[a.i],0
for c,q in ipairs(a.w)do ad=ad+(a.r[c]and q or 0)-(a.l[c]and q or 0)end
d.bold(16,e-6,i('À ')..a.i..i('  3: ')..L(aa.DRUG[a.drug[a.i]])..', '..bv..i(' '),410,22)local v=ad-bv;local aE=v==0 and 0 or ah(v*2,-24,24);if v~=0 and R(aE)<6 then aE=v>0 and 6 or-6 end
local E=d.oy;d.oy=0
local T,bz='scale'..aE..':'..bv,{}local function bw(j)return j<0 and 112 or 368,298+j*aE end
for j=-1,1,2 do
local b,l=bw(j);local bc=j<0 and a.l or a.r;local V=b-(j<0 and 26 or 74)for c=1,#a.w do if bc[c]then T=T..(j<0 and'l'or'r')..c;bz[#bz+1]={V+bG[c]/2,l,c};V=V+bG[c]+3 end end
end
f.show(T,8,122,471,432,function()for Q,p in ipairs(bz)do cC(p[1],p[2],p[3],1)end
do local b,l=bw(-1);local B=14+ai(bv,40)*0.5;for g=0,6 do f.path({b-72+g*6,l-3-g%3*3,b-71+g*6,l-3-g%3*3})end;f.shape(f.soft({b-80,l,b-62,l-B*0.7,b-54,l-B,b-46,l-B*0.8,b-30,l}),2)end
for j=-1,1,2 do local b,l=bw(j)f.shape({b-88,l,b+88,l,b+88,l+4,b-88,l+4},2)f.shape(f.soft({b-84,l+4,b+84,l+4,b+50,l+24,b-50,l+24}),3)f.ball(b,l+25,5)end
f.path({240,168,240-aE*1.1,246});f.ball(240,168,9,2);f.ball(240,168,14,3)for g=-4,4 do local h=g*0.1;f.path({240+math.sin(h)*82,168+math.cos(h)*82,240+math.sin(h)*(g==0 and 98 or 91),168+math.cos(h)*(g==0 and 98 or 91)})end
for j=-1,1,2 do local b,l=bw(j);local aJ=168+j*aE
f.ball(b,aJ,6,2)f.shape({240,160,240+j*60,160+j*aE*0.45,b,aJ-4,b,aJ+4,240+j*60,174+j*aE*0.45,240,178},3)for g=-1,1 do local b9=b+g*80;local r=10;for h=0,r-1,2 do f.path({b+(b9-b)*h/r,aJ+6+(l-aJ-6)*h/r,b+(b9-b)*(h+1.2)/r,aJ+6+(l-aJ-6)*(h+1.2)/r})end end
end
f.ball(240,148,7);f.shape({234,160,246,160,249,372,231,372},3);f.box(224,366,32,8);f.box(216,374,48,8)f.ball(240,402,4);f.box(196,390,88,24);f.lines(168,382,144,40,4);f.box(166,382,148,40)f.limb(66,352,4,88,388,6,2);f.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local b=366+g*34;f.solid(b-5,360+g%2*8,10,6);f.box(b-9,392,18,14);f.shape({b-13,422,b-13,382+g%2*6,b-5,374+g%2*6,b-5,366+g%2*8,b+5,366+g%2*8,b+5,374+g%2*6,b+13,382+g%2*6,b+13,422},g==1 and 4 or 3)end
f.lines(8,422,463,8,3);f.path({8,422,471,422})
end)for Q,p in ipairs(bz)do local c=p[3];d.bold(p[1]-20,p[2]-b2[c]*0.32-8,tostring(a.w[c]),40,c==1 and 12 or 14,true)end
d.text(8,436,v==0 and i('öwijNòGe.')or v<0 and i('Ğ›qdBQë')or i('ÀJqdBQë'),464,19,true)
local r=#a.w;local aK=D(224/r)f.show('weights'..r,8,486,471,560,function()for j=0,1 do for c=1,r do cC(8+j*236+(c-0.5)*aK,552,c,1.15)end end end)for j=0,1 do local bc=j==0 and a.l or a.r;local ax=8+j*236
d.text(ax,462,j==0 and i('ıÚGÕ')or i('ù'),228,17,true)
for c,q in ipairs(a.w)do local b=ax+(c-1)*aK+2
if bc[c]then d.cut(b,486,aK-4,70);d.text(b,512,i(' '),aK-4,13,true)end
d.box(b,484,aK-4,108);d.bold(b,562,q..i(' '),aK-4,19,true)d.hit(b,484,aK-4,108,H(function()bc[c]=not bc[c]end),(j==0 and'left 'or'right ')..c)
end
end
d.btn(8,604,464,62,i('öÊ DÕ'),H(function()a.miss=a.miss+R(v);a.i=a.i+1;for c=1,r do a.l[c],a.r[c]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then J(3,i('À*ãRQğQFGÈ+Ahç+GÓ]DßF]ßE]Äe.'))
elseif a.miss<=2 then J(2,i('Ğ§-IÉEèøHĞ‘ßeR*Q -ILë'))elseif a.miss<=7 then J(1,i('ÀoÎI]ÊÑÆûèõÿü.'))
else J(0,i('À*ãRÏR DHĞ‘GWUFPEßeWCQ ÍEÔS.'))end
end
end))d.oy=E
end
N.add('field',w.field.name,{'ÀGACuYÈCUçFApYÏWCDsq.'},
{'Ğ ZËALTjeFÕBêÓÏHöÚCÔã+ ÁFBqAÜõd*HöæîCKLVCÿçHùPCp=ÿõ UÕRJÿzpHşNFÃäZBuYİ.'},
{'ÀGòÁ[~VHĞ§r @C×JÿMÄFr HÙò :RNOwI^AÜCì.'})local aj,aq=46,32
function w.field.draw(a,e)
local aB=d.Jobs.current and d.Jobs.current.craftId==8 or a.gig~=nil
d.text(16,e-4,i('À ')..#a.p..i('  ')..a.all..i(' ÇVWj ')..a.back,410,18)local bl,bm=240+(a.h-a.w)*D(aj/2),176
local bB={};for c,z in ipairs(a.p)do bB[z]=c end
local cd=a.p[#a.p]local T=(aB and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function aH(z)return(z-1)%a.w,D((z-1)/a.w)end
f.show(T,4,116,475,520,function()local al={};for z=1,a.w*a.h do al[z]=z end
table.sort(al,function(k,n)local t,m=aH(k);local j,p=aH(n);if t+m~=j+p then return t+m>j+p end;return k>n end)
for Q,z in ipairs(al)do
local t,m=aH(z);local b,l=C.P(t+0.5,m+0.5,0);local u=(t*7+m*13+a.best[1])%11
if z==cd then f.man(b,l+8,56,{coat=1,hat=aB and'bowler'or'cap',legs=2})elseif a.free[z]==1 and not bB[z]then
if aB then for k=2,0,-1 do for n=2,0,-1 do local j,p=C.P(t+0.2+k*0.3,m+0.2+n*0.3,0);f.wheat(j,p+4)end end
else f.path({b-4,l-23,b+4,l-23});f.shape({b-8,l-14,b-8,l-27,b-4,l-31,b+4,l-31,b+8,l-27,b+8,l-14},3);f.solid(b-1,l-14,3,14)end
elseif a.free[z]==0 then
if not aB and u%4~=3 then
local s=24+u%3*9
if u%2==0 then C.gable(t+0.14,m+0.14,t+0.86,m+0.86,s,18,u%4==0 and'v'or'u')else C.hip(t+0.14,m+0.14,t+0.86,m+0.86,s,16)end
C.walls(t+0.14,m+0.14,t+0.86,m+0.86,0,s,{nl=3,nr=0,fl=s>30 and 2 or 1,w=3,dark=3})elseif u%3==0 then
for g=0,2 do local j,p=C.P(t+0.2+g*0.1,m+0.86-g*0.04,0);f.path({j-2,p,j-3,p-10,j,p,j+2,p-12})end
f.water(b,l,aj*0.62,aq*0.6)else for Q,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do C.tree(t+g[1],m+g[2],g[3]+u%3*3,(u+g[3])%4~=0)end end
end
end
for c,z in ipairs(a.p)do
local t,m=aH(z);t,m=t+0.5,m+0.5
local k,n=a.p[c-1],a.p[c+1];local aL,aU,aM,aV
if k then local j,p=aH(k);aL,aU=t-0.5-j,m-0.5-p end
if n then local j,p=aH(n);aM,aV=j-t+0.5,p-m+0.5 end
if not aL then aL,aU=aM or 1,aV or 0 end;if not aM then aM,aV=aL,aU end
for g=-2,2 do if aB or R(g)==2 then
local p=g*(aB and 0.18 or 0.12);local cn,cl,co,cm=-aU*p,aL*p,-aV*p,aM*p
local aP=aL~=aM or aU~=aV
C.line({t+cn-aL*(k and 0.5 or 0.1),m+cl-aU*(k and 0.5 or 0.1),0,t+cn+(aP and co or 0),m+cl+(aP and cm or 0),0,t+co+aM*(n and 0.5 or 0.1),m+cm+aV*(n and 0.5 or 0.1),0})
end end
if not aB then C.line({t-0.08,m,0,t+0.08,m,0})end
end
for c=0,a.w do for g=0,a.h*3-1 do C.line({c,g/3+0.08,0,c,g/3+0.25,0})end end
for c=0,a.h do for g=0,a.w*3-1 do C.line({g/3+0.08,c,0,g/3+0.25,c,0})end end
C.line({0,a.h,0,0,0,0,a.w,0,0})C.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aj,aq,bl,bm})local E=d.oy;d.oy=0
local function cb(z)return H(function()aa.pass(a,z,bB,aB)end)end
d.hit(bl-a.h*aj,bm,(a.w+a.h)*aj,(a.w+a.h)*aq,function(b,s)if not b then return end
local o,g=(b-bl)/aj,(s-bm)/aq;local k,n=D((o+g)/2),D((g-o)/2)if k>=0 and k<a.w and n>=0 and n<a.h and a.free[1+k+n*a.w]==1 then cb(1+k+n*a.w)()end
end,'board')for z=1,a.w*a.h do if a.free[z]==1 then
local t,m=aH(z);local b,s=bl+(t-m)*aj,bm+(t+m+1)*aq
d.hit(b-D(aj/2),s-aq/2,aj,aq,cb(z),'cell')local k,n=aH(cd);if not bB[z]and R(k-t)+R(n-m)==1 then for g=0,1 do d.g:polyline({b-34+g,s,b,s-24+g,b+34-g,s,b,s+24-g,b-34+g,s})end end
end end
d.oy=E
d.btn(8,560,464,60,i('úDåì'),H(function()J(a.all-#a.p<=2 and 1 or 0,i('úDMÎIUã[')..a.all-#a.p..'. '..i('ÙBTFÆÑÆje.'))end))
end
w.load.at={440,67}N.add('load',w.load.name,{'Ğ£ÖACÿABTjeCÄEèV.'},{'ùSCpÿFAyRDôzpQÍHùSCpÍEpQÍFAyRNÁÒREhHĞ‘ßC=QBQÍBÉNÁFLÑZÚJCÿAìFuR TZ èCLAÉÜMÎIt.'},
{'Ğ£ê^ÄI è[tÿHÀ]u^dÌO+è:&ÁHĞ§ÆÜMÎILCÍFÖKÃë'})function w.load.new(a,Z)a.trips,a.trip,a.w,a.on=Z==1 and 2 or 3,1,{},{}
a.cap=70+A(6)*5;local dg=({4,2,1})[Z]or 2
local al={}for Q=1,a.trips do
local r=2+A(2);local ac=a.cap-A(dg)+1
for c=r,2,-1 do local k=O(8,ai(ac-8*(c-1),I(ac/c*(60+A(80))/100)));al[#al+1]=k;ac=ac-k end
al[#al+1]=ac
end
while#al>0 do a.w[#a.w+1]=table.remove(al,A(#al));a.on[#a.w]=0 end
end
local function cS(b,l,j)local F=j/2;local h=O(4,I(j*0.12))f.box(b-j*0.3,l-j*0.66,j*0.6,j*0.32)f.path({b-F+h,l-h,b+F-h,l-j+h});f.path({b-F+h+5,l-h,b+F-h,l-j+h+5})
for c=1,3 do f.path({b-F+h+(j-2*h)*c/4,l-h,b-F+h+(j-2*h)*c/4,l-j+h})end
f.path({b-F+h,l-h,b+F-h,l-h,b+F-h,l-j+h,b-F+h,l-j+h,b-F+h,l-h})f.box(b-F,l-j,j,j)end
local function cD(b,e,u)f.ball(b,e,5)for c=0,9 do local k=c*math.pi/5;for g=-1,1,2 do f.path({b+math.cos(k+g*0.25)*6,e+math.sin(k+g*0.25)*6,b+math.cos(k+g*0.05)*(u-6),e+math.sin(k+g*0.05)*(u-6)})end end
for g=5,7 do local o=f.oval(b,e,u-g,u-g,30);o[#o+1]=o[1];o[#o+1]=o[2];f.path(o)end
f.ball(b,e,u,2)end
function w.load.draw(a,e)local bP=D(O(0,d.Odds.s(1)-5)/2)+(d.Odds.has('pack')and 2 or 0);local b5=a.cap+bP
local ad,ac,aO=0,0,{}for c=1,#a.w do if a.on[c]==1 then ad=ad+a.w[c]elseif a.on[c]==0 then ac=ac+1 end end
d.bold(16,e-6,a.trip>a.trips and i('Ğ› ')or i('Ğ  ')..a.trip..i('  ')..a.trips,190,22)d.bold(200,e-6,ad..i('  ')..b5..i(' '),220,22)d.text(16,e+20,(ac>0 and i('öEhCÿV[')..ac or i('şhÅDF~Jë'))..(bP>0 and i(' Â·R&^ÈF=QRCp')..bP or''),410,17)
local E=d.oy;d.oy=0
local function ct(q)return 34+D(q*0.72)end
local b,aD,bL=74,0,{}local T='load'for c=1,#a.w do T=T..a.on[c]..a.w[c];if a.on[c]==1 then local j=ct(a.w[c])if aD==0 and b+j>410 then aD,b=1,74 end
local l=290
if aD==1 then for Q,n in ipairs(bL)do if n[1]<b+j and n[1]+n[2]>b then l=ai(l,290-n[2])end end else bL[#bL+1]={b,j}end
aO[#aO+1]={b+j/2,l,j,c};b=b+j+3
elseif a.on[c]==0 then aO[#aO+1]={8+((c-1)%6+0.5)*77,476+D((c-1)/6)*88,ct(a.w[c]),c}end end
f.show(T,4,128,475,572,function()table.sort(aO,function(k,n)if k[2]~=n[2]then return k[2]<n[2]end;return k[4]<n[4]end)
for Q,p in ipairs(aO)do cS(p[1],p[2],p[3])end
cD(134,334,42);cD(350,334,42)for g=0,1 do f.box(64+g*350,246,8,46)end
f.lines(62,292,362,12,4);f.box(60,290,366,16);f.box(96,306,292,8)f.shape({426,294,470,338,466,342,424,304},2)f.lamp(34,374,150)
f.path({180,376,180,190,300,190,300,376});for c=0,5 do f.lines(184,194+c*30,112,27,9)end;f.mark({180,376,180,190,300,190,300,376})for c=0,18 do f.path({6+c*26,166,6+c*26,376})end
f.lines(4,134,471,30,5);f.box(4,164,471,6)f.path({4,376,475,376})
for u=0,6 do for c=0,11 do local k,n=14+c*40+u%2*20,392+u*27;f.path({k-9,n+2,k-4,n,k+5,n,k+9,n+2})end end
end)for Q,p in ipairs(aO)do local c,j=p[4],p[3]d.bold(p[1]-j/2,p[2]-j*0.5-(j>50 and 10 or 8),tostring(a.w[c]),j,j>50 and 18 or 14,true)local q=a.on[c]==1 and j or 76;local B=a.on[c]==1 and j or 86
d.hit(p[1]-q/2,p[2]-B,q,B,H(function()if a.on[c]==1 then a.on[c]=0 elseif ad+a.w[c]>b5 then d.err=i('úI=èØõÿCoÏÛ[z')..ad+a.w[c]..i(' .')else a.on[c]=1 end
end),(a.on[c]==1 and'off 'or'crate ')..c)
end
d.oy=E
d.btn(8,562,464,62,i('úJåQÍ'),H(function()if ad==0 then d.err=i('öå× I~TMf.');return end
for c=1,#a.w do if a.on[c]==1 then a.on[c]=2 end end
a.trip=a.trip+1
if ac==0 then J(a.trip-1<=a.trips and 3 or ad<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and i('şhÅDF~IìøHĞ¥óÅNwSM ÿAqiAXBLM ÃÕ.')or i('Ğ£ÖòÁFÓIjLOBÌO+è.'))
elseif a.trip>a.trips+1 then J(ac<=2 and 1 or 0,i('úDMÎIÿV[')..ac..i('HùBO éCKD*äé]U.'))elseif a.trip>a.trips then d.err=i('Ğ iy^ÄHĞ£Vh^AIÿÁWBYó.')end
end))end
w.dx.at={440,67}N.add('dx',w.dx.name,{'öÊßeEA]ÊXÖ.'},{'Ğ‘ße+MUÒFÔ&JqUC^AÎPoqUHı+~zØÁKYóÅo]FAyÚØz jÄHöŞV MH÷J×OæVhSFTçCo]A T+XÖOHıàBLÁF]SCûÀÜåeü.'},
{'şe DKYó JHĞ§r @CL]u^ÎI×ŞVFrRCDND×.'})local bX={{'ş '},{'Ğ˜ '},{'Ğ“CXK~?'},{'öÁ '},{'÷ ûü'},{'Ğ§ÆiQ?'}}
local cL={{{'şHĞ ôCBÑÆ@ÍWCJÌ.'},{'÷SFDS? Ğ­ÆÉFÑÆÏo.'},{'úÓ @&sUDBÉ ìKDS.'}},
{{'Ğ¥XYÈ+THĞ¯ ÍFTUÒFàQ.'},{'Ğ©~eHĞ˜ Fe?'},{'Ğ“JO éCŞSÒWÃ.'}},{{'ùHĞ©~Óß.'},{'Ğ! öKFJqFTæ×.'},{'ÀY êFÆXÁ S.'}},
{{'Ğ uJÓNQÁ?'},{'Ğœ]dTT-HĞ­Æsêõ?'},{'Ğ‘=]FÒR @.'}},{{'Ğ--HĞœàäGë'},{'Ğ-..HHĞ“~Êße.'},{'Ğ..HĞ¢ËğÆQZÅÄM.'}},
{{'ıR[ÿFTBAÁç.'},{'öNBoHıJÔF JóÕ.'},{'úAoHĞ‘ßCOÍEÉñUÒ.'}},
}local bk={{{' '},{'oRæÃ'},{'  ø'}},{{' '},{' '},{' '}},{{' '},{'ßÓJq'},{'ßÓL ê'}},
{{'GIWh'},{''},{'MEQj'}},{{'hEue'},{'hEJe'},{' Á'}},{{'t TR'},{' '},{'t YAo'}},
}local cK={{{'şãhF@dU+@IÆÅFÆÅGÃ.'},{'Ğ§õFTõFÎ=ASõK.'}},{{'Ğ–~FãhHĞ¢ËğÆQIõ.'},{'ùñIÉMFQäM ~.'}},
{{'÷^WUHùB*+ÑìÚOõIsBoÁ.'},{'ùÍEÉXSFÓT-ÆÖë'}},}local cM={1,1,1,2,2,3,2,3,3,1}function w.dx.draw(a,e)
local cf=aa.ILL[a.ill];a.who=a.who or A(900)local aA={};for Q,j in ipairs(a.seen)do aA[j]=true end
local bW=a.max-#a.seen
d.text(16,e-4,bW>0 and i('ĞœêÓŞåÿÁ[')..bW or i('öŞiy^ÄFLBèP.'),410,19)
local E=d.oy;d.oy=0
f.show('office',8,116,471,322,function()f.mark(f.oval(113,226,76,94,24));f.mark({18,326,36,300,80,288,146,288,190,300,206,326})f.shape({206,168,190,184,206,186},2);f.shape(f.soft({204,124,464,124,464,232,204,232},2),2)
for c=0,2 do au(4,336+c*27,300)end
f.path({226,296,262,288});for c=0,2 do f.path({232,292+c*3,270,284+c*3})end;f.shape({214,300,226,278,288,278,282,300},2)f.solid(298,290,14,10);f.path({306,290,318,264})f.lines(200,302,271,5,2);f.box(198,300,276,8);f.slope(206,308,264,14,8)
for u=0,4 do for c=0,u do local k=11-u*1.6;f.solid(440-(u*(k+4))/2+c*(k+4)-k/2,242+u*10,k,O(3,k*0.7))end end;f.box(410,236,58,62)f.path({8,320,200,320});f.path({18,320,18,124,190,124,190,320});f.path({104,124,104,320})for u=0,2 do local l=178+u*62;for c=0,4 do au(c%3==1 and 5 or 4,36+c*33,l)end;f.box(18,l,172,4)end
end)d.rest()d.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)d.cut(0,322,480,26);d.ink(8,322,464,2)local a5=a.seen[#a.seen]local cj=a.name and i('ù ÆËFãh? Ğ“VhSCF&.')or a5 and L(cL[a5][cf[a5+1]])or L(cK[cM[a.ill]][a.who%2+1])
if a5 and not a.name then d.text(220,132,L(bX[a5]),232,15);d.wrapAt(cj,220,154,238,24,3)else d.wrapAt(cj,220,140,238,25,4)end
local j='';for Q,c in ipairs(a.seen)do j=j..(j~=''and', 'or'')..L(bk[c][cf[c+1]])end
d.oy=E
d.wrap(i('Ğ—: ')..(j==''and i('LíD')or j)..'.',312,444,22,2)
local W=362
if not a.name then
for c,h in ipairs(bX)do local b,ap=8+(c-1)%2*236,W+D((c-1)/2)*60
if aA[c]then d.box(b+6,ap+4,216,46);d.text(b+6,ap+18,i('éCŞ^'),216,16,true)else d.btn(b,ap,228,54,L(h),H(function()if bW>0 then a.seen[#a.seen+1]=c else d.err=i('ÀhBèP.')end end))end
end
d.btn(8,548,300,66,i('ÀÜåe'),H(function()a.name=1 end))else
for c,z in ipairs(a.o)do local b,ap=8+(c-1)%2*236,W+D((c-1)/2)*60
d.btn(b,ap,c==5 and 464 or 228,54,L(aa.ILL[z][1]),H(function()if z==a.ill then J(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,i('öNeHĞ§NÖW=Qõğße+oÁ *ÔäoÁğôÕR@.'))
else J(0,i('Ğ›^AÉHĞ­Æ[')..d.lower(L(aa.ILL[a.ill][1]))..i('HĞ‘ßeRNÏdNÖ AFN+AÌÔ.'))end
end))end
d.btn(8,548,300,66,i('÷ŞåÿÁ'),H(function()a.name=nil end))
end
d.btn(314,548,158,66,i('÷'),H(function()a.book=1 end))end
end
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i=d.L
local G,bZ,bE,_,ak,N,bH=d.World,d.Hero,d.Scene,d.Transit,d.Odds,d.Rules,d.Week
local A=bE.dice
local function L(m)return i(m[1],m[2])end
local x={cur=nil,film=nil}d.Way=x
local bh={foot={{{'Ğ¢QÍBàMBfHöOøBUÒ[û÷ÄFÁ JÓXÊÕeü.'},{{'÷'},{t=-20,e=8,m=5},{'ú XMRõs*HùEÉYó.'}},{{'ÀGÄIËZ'},{m=2},{'Ğ¢QÍBáfIBL*ZHĞ§NÖ fRiÁ uàM.'}}},
{{'ĞœÜ NÖ Ã+ŞM^ÒHúDMfIYpÎíA-Æ]ÄIûNSü.'},{{'À '},{},{'şNSHĞhWÄAMFÆÄM.'},{3,62},{h=-4,st=5,t=20},{'şNMHşEfHö&SwIAUCu hë'}},{{'Ğ˜ÊG'},{t=40,e=-5},{'Ğ‘GWB*qHöiòB.'}}},
{{'ùDès×HĞ˜KÌZsÃÓA~Kpq&Õ.'},{{'Ğ˜AEA~UIæÛj'},{m=6},{'úALOÌFÆRsÃõ D*Ï.'},{5,50},{rob=30,st=12},{'Ğ“ÛBÚJ^ÄHıQÁğßë'}},{{'Ğ‘ÊNÖÚ'},{e=-10,t=15},{'şàyİIE~CyAÉDM:&LAVë'},{2,68},{rob=30,h=-5,e=-10},{'şàMAR*+*HöNÏòÕ.'}}},
{{'Ğ£s*AyHùFwòÉSÊìÌAûü.'},{{'ùJI TÈ'},{s=12,r=1},{'ıÄHĞ—PEe.'},{3,70},{s=6,h=-3,m=-3},{'Ğ¢ÌíÉJÛHĞ£ pAuít.'}},{{'À '},{m=3},{'Ğ˜-BNBfÚM^.'}}},
{{'Ğ¢BÍBp*FANqdTdLMBñÓB*O.'},{{'ÀNÊLsNZ'},{t=45,e=4},{'ÀYsNZ éCDòjøäLMyHÀYÏÄ.'}},{{'Ğ˜FÉÈ'},{h=-4,st=3},{'ùCÈHùEJãÌ.'}}},
{{'÷ìÃíwÁKChóiAQzFÆ+Í.'},{{'À'},{t=25,e=-6,s=25,m=8},{'ö h]ğòçHùh^BGZFêCwD.'}},{{'À*PÒ'},{},{'ûĞ—*RËüFTMBp ÁZ.'}}},
{{'÷=WB*CCA àHıDRN=ASÌ.'},{{'Ğ“ '},{m=5},{'ıDiÌH÷  O TMd*.'},{5,64},{h=-10,st=12,hurt=1},{'ÀwWCLJ^fHú^ÄIM.'}},{{'ú '},{t=35,e=-6},{'öÚCELeFA=V ËğEßë'}}},
{{'ùBTÉKQVäOKHûĞ˜RãÃ&UFU+YsEq+uÛDü.'},{{'ÀYQSd='},{r=-1,m=12,st=-8},{'ú ~MRË THùB+~@RCXYøiAYpT.'}},{{'ÀêQÊØ'},{m=3},{'ú jÄMÚQOHĞ£WÍE øQdUJ.'}}},
{{'ö T]CKQÁHıJÔHÀYSQÓ.'},{{'À'},{c=4,m=4},{'öÏAUCXÛBAjÄíûÉJIpNü.'},{6,60},{c=-3,st=6},{'öNÁ×TFR ÕDHÙP^AMT B]Õ.'}},{{'ù '},{m=2},{'ıDiJñGqÓÏÌ.'}}},
{{'Ğ ^THĞ£TPQILïÏÌFAeFÆ=e.'},{{'Ğ˜  ø'},{m=4},{'÷XøCÉLQHĞ£TPQIiLD^A.'},{4,66},{t=50,e=-8},{'÷XøCjEBFBijòğX~.'}},{{'Ğ–ÊŞêÍ'},{t=35,e=3},{'ÀGê+LTMs*äŞ^FÆLïÏ TPQ.'}}},
},wheels={{{'Ğ“×HúóWBõs*FAiÍE]Ì.'},{{'Ğ§OIËZ'},{t=30,e=-8},{'Ğ“~VHĞ“×IiÜ^AFuWCÜMdÃ.'}},{{'şÊì'},{k=-2},{'şMHıXwENI JG.'}}},
{{'÷ìENYK*HÀD&KpL=+*ë'},{{'Ğ–'},{t=25,m=2},{'ÀGEtwKHúpïÏfIL~UIÿÁ J.'}},{{'ÀGÄÏÒ'},{t=5},{'ÀGÌHı*BuÌMBD.'},{3,58},{k=-1,t=15,m=-3},{'Ğ àBÜ^AàJÑ„WBáë'}}},
{{'Ğ£ uñóiXÎzQV&RXyQõHöXyQIÔCÍ.'},{{'À'},{c=2,m=8,t=8},{'ú JRõs*HùBRY^Eë'},{6,78},{rob=25,st=10},{'ö Ñ„CEÃÁHĞ˜ ñ@IÌqdŞ.'}},{{'Ğœ'},{m=-2},{'öXyQIŞY^BfRZ.'}}},
{{'ÀY TLZ DHĞ VÈFÆ-ÆŞSÒWÃ.'},{{'úDôVSdAL~U'},{t=25,e=-4},{'úÁíŞàE]HĞ˜MF]ïeë'}},{{'ÀUIGCDT'},{m=3},{'ùB* ÕUCD&MÒ.'},{6,50},{k=-2,t=20},{'ùB* ÕUC~M^Î.'}}},
{{'ş* JHĞœéA õ éCKAØCÉáqõ.'},{{'ÙPåAŞÊÇ$2'},{c=-2,t=10},{'öÏÌHĞ›IL^BXõ.'}},{{'÷ '},{m=6},{'ÀGUQHĞœéAYGMFIU.'},{3,48},{k=-2,c=-3,t=40},{'÷QALN=óHĞ¦@BÔGÛ.'}}},
{{'Ğ˜ pÔMRDèÈHú =zLN=ÉFTUÒFSU.'},{{'÷MåANPdJ'},{st=3},{'Ğ ÄHúÚM O.'},{3,74},{k=-2,h=-8,hurt=1},{'ıOBTMfIóNwHöR õUë'}},{{'öDÊANP'},{t=10},{'ú ÜôV^dZäñSMæÛ.'}}},
{{'ĞœMAŞØõKY  XYøF~h+wPÈ.'},{{'ıåÇ$1'},{c=-1,m=6,st=-4},{'ıRYC^MÒ&VU[BXZ HùCVJÌ.'}},{{'ùJIËZ'},{t=5},{'ö=EEêCHşàVh^Ä.'}}},
{{'Ğ£ ÜBDKQVR Ñ„JCANÁKhHĞ¤JíKÃ+Ñ„h.'},{{'ÙPåÇ$2'},{c=-2},{'úRÄM SôøõHùBu*CédyG].'}},{{'ÀŞåÕ@'},{m=8},{'şÕ@VWCHĞœÜ ~áÒ&Ë.'},{5,60},{c=-4,st=5},{'şÕ@iÌH÷EJÑ„ZRE*ë'}}},
},}x.EV=bh
local function bJ(a,b)local o=d.person
local m=a.v and _.getVehicle(a.v)if b.t then
local F=(d.hour or 8)*60+(d.minute or 0)+b.t;F=ah(F,0,23*60+59);d.hour,d.minute=D(F/60),D(F%60)end
o.energy=ah(o.energy+(b.e or 0),0,100);o.health=ah(o.health+(b.h or 0),3,100);o.satiety=ah(o.satiety+(b.s or 0),0,100)
o.stress=ah((o.stress or 0)+(b.st or 0),0,100);o.mood=ah((o.mood or 60)+(b.m or 0),0,100)o.cash=O(0,o.cash+(b.c or 0));o.rations=O(0,(o.rations or 0)+(b.r or 0))local j=''if b.rob then local r=ai(o.cash,D(o.cash*b.rob/100)+1);o.cash=o.cash-r;if r>0 then j=' '..i('À~NÓ')..d.dollars(r)..'.'end end
if m and b.k then m.cond=O(0,m.cond+b.k)end
if b.hurt and d.Body then j=j..' '..(d.Body.hurt(o,({'ribs','leg','arm','cut'})[A(4)],i('÷Rs*ë'))or'')end
return j
end
local function dj(b,a)local j={}local function q(m,da,cW)if m and m~=0 then j[#j+1]=i(da,cW)..' '..(m>0 and'+'or'')..m end end
q(b.t,'Ğ¼Ğ¸Ğ½ÑƒÑ‚','minutes');q(b.e,'Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy');q(b.h,'Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health');q(b.s,'ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food');q(b.c,'$','$');q(b.r,'Ğ¿Ğ°Ğ¹ĞºĞ¸','rations');q(b.k,'ÑĞ¾ÑÑ‚Ğ¾ÑĞ½Ğ¸Ğµ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñ‹','vehicle')return j[1]and' ('..table.concat(j,', ')..')'or''end
function x.locked()return x.cur~=nil end
function x.start(F,bq)local o=d.person
if not o or x.cur or bq==d.hero then return false end
local m=F=='ride'and _.getVehicle(_.activeVid)or nil
if F=='ride'and(not m or m.hex~=d.hero or m.cond<=0)then return false,i('ùzÄJeEJLBZ')end
if not G.routeSteps(bq)then return false,i('ĞœÃK=Ü@')end
return K.tx(function()local Y,a0={},bq
while a0 and a0~=d.hero do table.insert(Y,1,a0);a0=G.routeParent(a0)end
table.insert(Y,1,d.hero)x.cur={m=F,v=m and m.id or nil,path=Y,i=1,to=bq,q=0,sp=1}
d.screen='way';return true
end)end
local function aF(a)return a.v and _.getVehicle(a.v)or nil end
function x.plan(a,c)local o,ag=d.person,a.path[a.i+1]if a.m=='foot'then
local b7=d.cost(d.hero,ag,d.boat)or 8
local h,as=bZ.stepEnergy(o,b7),O(10,b7*12)
if c==2 then return I(as*0.7),O(1,I(h*1.5)),3+(G.T(ag)==3 and 4 or 0)end
return as,h,0
end
local m=aF(a);local au=_.roadClass(ag)local c2=_.hexHours(m,au>=2)local h=O(1,D(bZ.stepEnergy(o,4)*(m.kind=='car'and 0.35 or 0.6)))
local aN=m.kind=='car'and(au==0 and _.spec(m)[9]or 2)or m.kind=='cart'and 2 or 1
return I(c2*60*({1,0.75,1.3})[c]),c==2 and h+1 or h,I(aN*({1,2.2,0.4})[c]+(m.cond<4 and 4 or 0)),m.kind=='car'and(c==2 and 2 or 1)or 0
end
function x.town(a)local j=G.S(d.hero);local p=j and G.Cities()[j];return p and not p.ghost and j or nil end
local function J(a,cE)x.cur=nil
d.sel,d.center=d.hero,d.hero
_.syncHere();G.updateRoutes()local j=G.S(d.hero)if j then d.Know.onArrive(j);d.Store.swapActiveTown(j);d.screen='place'else d.screen='map'end
if d.Story then d.Story.check()end
if cE then d.err=cE end
if d.Story and d.Story.pending then d.screen='story'end
end
function x.stop()local a=x.cur;if not a then return false end;return K.tx(function()J(a,a.msg);return true end)end
local function b8(o)if not o.alive and(o.deathCause==nil or o.deathCause=='exhaustion')then o.deathCause='road'end;if not o.alive then x.cur=nil end;return not o.alive end
function x.limit(a)return(a.m=='ride'and aF(a)and aF(a).kind=='car'and 24 or 22)*60 end
function x.go(c)local a,o=x.cur,d.person
if not a or a.ev then return false end
local m=aF(a);local ag=a.path[a.i+1]if a.m=='ride'then
if not m or m.cond<=0 then return x.stop()end
if m.kind=='car'and(m.fuel or 0)<=0 then d.err=i('Ğ‘ÅDHĞœÏ êÓÜåwIAAZFpLêÁ.');return false end
if m.kind=='boat'and not _.shore(ag)then return K.tx(function()J(a,i('şMCßEZ[YíÜÁdRY.'));return true end)end
end
local as,h,aN,cX=x.plan(a,c)local aT=(d.hour or 8)*60+(d.minute or 0)if aT+as>x.limit(a)then d.err=i('Ğ£CLeHùé@WñÍ.');return false end
if o.energy-h<K.cfg.energyStop then d.err=i('÷^WUH÷QCoM ^Ajeë');return false end
return K.tx(function()a.msg,a.sp=nil,c
aT=aT+as;d.hour,d.minute=D(aT/60),D(aT%60)o.energy=O(0,o.energy-h)d.hero=ag;a.i=a.i+1
if m then m.hex=ag;if m.kind=='car'then m.fuel=O(0,m.fuel-cX)end end
d.Items.onHexEnter(ag);if m then _.activeVid=m.id end;_.syncHere()
if aN>0 and A(100)<=aN then
if m then m.cond=O(0,m.cond-2);a.msg=m.kind=='car'and i('Ğ§-ÆÃDÏEALME~Qe.')or i('úIoÏBAŞQ.')if m.cond==0 then a.msg=i('şMCÉ=UHÀoMFÓÉØ.')elseif c==2 and A(100)<=12 then a.msg=a.msg..bJ(a,{h=-6,hurt=1})end
else o.health=O(3,o.health-3);a.msg=i('÷TFT@FX@HıË@IøQ.')end
end
if a.i>=#a.path then J(a,a.msg);return true end
local j=x.town(a)if j and j~=a.seen then a.seen=j;a.msg=(a.msg and a.msg..' 'or'')..i('öRòæî ')..G.title(G.Cities()[j])..'.'end
a.q=a.q+1
local c5=aT>=20*60 and 8 or 0
if not d.noEvents and not j and A(100)<=a.q*9+c5 then
local ab=bh[a.m=='foot'and'foot'or'wheels'];local r=A(#ab);if r==a.last then r=r%#ab+1 end
a.ev,a.last,a.q=r,r,0
end
return true
end)end
function x.answer(c)local a=x.cur;local h=a and a.ev and bh[a.m=='foot'and'foot'or'wheels'][a.ev]
if not h then return false end
local E=h[c+1]if(E[2].c or 0)<0 and d.person.cash<-E[2].c then d.err=i('÷ßERfWU.');return false end
if(E[2].r or 0)<0 and(d.person.rations or 0)<1 then d.err=i('ÀV RfWU.');return false end
return K.tx(function()local au=not E[4]or A(100)<=ah(E[4][2]+(ak.s(E[4][1])-5)*6,8,95)local b=au and E[2]or E[5]a.ev=nil;a.msg=L(au and E[3]or E[6])..bJ(a,b)..dj(b,a)b8(d.person);return true
end)end
function x.rest()local a,o=x.cur,d.person
if not a or a.ev then return false end
if(d.hour or 8)>=21 then d.err=i('ÀÓdoMFLBeP.');return false end
if o.energy>=96 and o.satiety>60 then d.err=i('öiYiA.');return false end
return K.tx(function()local bK=o.satiety<70 and(o.rations or 0)>0
if bK then o.rations=o.rations-1 end
bJ(a,{t=60,e=9,s=bK and 40 or 0,st=-3})a.msg=bK and i('ıÜÁFÁäf È.')or i('Ğ§fWBJHúÛEïğELêCp]MOT.');return true
end)end
local function de(a)if x.town(a)then return nil,d.Trip and''or''end
if a.m=='ride'and aF(a)and aF(a).kind=='car'then return'ride'end
return d.person.tent and'tent'or'open'end
function x.night()local a,o=x.cur,d.person
if not a or a.ev then return false end
return K.tx(function()local ci=bH.newLedger(o)if(o.rations or 0)>0 and o.satiety<60 then o.rations=o.rations-1;o.satiety=ah(o.satiety+40,0,100)end
local bn=de(a)d.pause(4)bH.passNight(ci,bn)if b8(o)then d.screen='bio_end';return true end
d.hour,d.minute=8,0
a.q=ai(a.q+2,6)a.msg=bn=='open'and i('ùñILWZHĞ—Ái*FrWU.')or bn=='tent'and i('ùñIÅMPHı-ÆY^RãÃäM.')or bn=='ride'and i('ùñIpjr&@HöiNI+CÑ„h.')or i('ùñIL á.')
if(o.illness or 0)>=2 then a.msg=i('ö&Íòs*HĞ˜ÿSCJBğÌræîë')end
if(d.Biz and d.Biz.pendingEvent)or(d.Social and d.Social.pendingReq)or d.Scene.q[1]or(d.Events and d.Events.pending)or(d.Story and d.Story.pending)then bH.afterTurn(ci,false)end
return true
end)end
function x.fuel()local a=x.cur;local m=a and aF(a)if not m then return false end
if m.kind=='car'and m.fuel<_.tank(m)then
if not x.town(a)then d.err=i('Ğ‘@ó tIßEæ*Ø.');return false end
elseif m.cond>=9 then d.err=i('öÁRÚë');return false
elseif not x.town(a)and not d.Items.hasItem(9)then d.err=i('ös*CóK×AjDFBWU.');return false end
local an,F=_.refuelOrRepair(m);if not an then d.err=F else a.msg=i('Ğ“~VFêÓP.')end
return an
end
function x.onward()local a=x.cur
if not a then return false end
local dc=a.seen
for Q=1,90 do
if not x.go(a.sp or 1)then break end
if x.cur~=a or a.ev or a.msg or a.seen~=dc then break end
d.pause(3)end
return true
end
local function c8(k,n)local g,aX,c={},{},1
local bR={};for Q,a in ipairs(G.Cities()[n].cells)do bR[a]=true end;if G.Cities()[n].stop then bR[G.Cities()[n].stop]=true end
for Q,a in ipairs(G.Cities()[k].cells)do g[#g+1]=a;aX[a]=0 end
local bA=G.Cities()[k].stop;if bA and not aX[bA]then g[#g+1]=bA;aX[bA]=0 end
while g[c]do
local z=g[c];c=c+1
if bR[z]then local a7={};while z~=0 do table.insert(a7,1,z);z=aX[z]end;return a7 end
for v=1,6 do local a4=G.near(z,v);if a4 and not aX[a4]and G.railed(z,a4)then aX[a4]=z;g[#g+1]=a4 end end
end
end
local function df(k,n)local aG,aI=G.xy(k);local be,bf=G.xy(n);local v=O(R(aG-be),R(aI-bf));local o={}
for c=0,v do o[c+1]=1+I(aG+(be-aG)*c/v)+I(aI+(bf-aI)*c/v)*d.cols end
return o
end
local cJ={rail='train',air='plane',bus='bus',lift='lorry'}function x.roll(am,br,aY,di)x.film=nil
if not d.canFilm or not d.person.alive or br==aY then return end
local k,n=G.S(br),G.S(aY);local Y
if am=='rail'or am==nil then Y=k and n and c8(k,n)end
if not Y and am~='air'then local p=n or-1;Y=G.roadPath(br,function(z)return z==aY or G.S(z)==p end);if Y and am==nil then am='bus'end end
if am=='air'or not Y then Y=df(br,aY);if am~='air'then am=am or'bus'end end
if#Y<3 then return end
local y={m=am or'rail',path=Y,at=1,step=am=='air'and 2 or 1,from=k,to=n,err=d.err,t0=di,t1=d.elapsed*24+(d.hour or 8),n=0}if#Y>40*y.step then y.step=math.ceil(#Y/40)end
y.ev=d.screen=='scene'and d.Scene.q[1]~=nil
x.film=y;d.err=nil
end
function x.tick()local y=x.film
if not y then return false end
y.wait=nil
local cc=D(#y.path/2)if y.ev and y.at+y.step>cc then y.ev=nil;y.at=O(1,cc);d.screen='scene';return true end
y.at=y.at+y.step
if y.at>=#y.path then return x.land()end
return true
end
function x.land()
local y=x.film;if not y then return false end
x.film=nil;d.err=y.err
local j=y.back or(G.S(d.hero)and'place'or'map')d.screen=y.ev and'scene'or j~='way'and j or G.S(d.hero)and'place'or'map'return true
end
function x.force(j)local y=x.film
if y then
if j=='way'then return nil end
if j=='scene'and not y.ev and d.Scene.q[1]then return nil end
if j~='scene'then y.back=j end
return'way'end
if x.cur and j~='way'then return'way'end
end
local function aP(y)if y.wait then return end
y.wait=true
local an,u=pcall(function()return ctx:after(y.m=='air'and 500 or 420,function()
if x.film~=y or not y.wait or d.task then y.wait=nil;return end
d.run(function()return d.ready(d.act(x.tick))end,false)end)end)y.hand=not an or u==false
end
local function cz(Y,V,a8,bx,aY)local av=d.oy;d.oy=0
local aw=G.travel(Y,V,a8);local b,e=aw(Y[V])
if a8 then local t,m=aw(aY or Y[#Y]);local v=O(1,((t-b)^2+(m-e)^2)^0.5)for c=34,ai(v,420),22 do local k,n=b+(t-b)*c/v,e+(m-e)*c/v;local h,y=k+(t-b)*12/v,n+(m-e)*12/v;if k>2 and k<478 and h>2 and h<478 and n>90 and n<425 then for g=-1,1 do d.line(k,n+g,h,y+g)end end end end
local cw=bx=='hero'local q,B=cw and 23 or 30,cw and 27 or 18
d.cut(b-q,e-B-2,q*2,B*2);d.box(b-q,e-B-2,q*2,B*2);d.box(b-q+1,e-B-1,q*2-2,B*2-2);d.pic(bx,b,e-2)d.cut(0,0,480,84);d.cut(0,428,480,372);d.ink(0,428,480,3)d.oy=av
end
local function bs(b,e,c3,m,F)
d.text(b,e,c3,130,15);d.box(b+120,e+2,98,12);local r=D(94*ah(m,0,F)/F);if r>0 then d.ink(b+122,e+4,r,8)end
end
N.add('way',{'ş'},{'şA^AÊEtHı+Y ÑÆYpUíT.'},
{'öNSCY:&LÓ^ADGHĞ‘DèC]KßC^FÌBAoTHûÀoMüRJÿz^iBfFûùñÍüÅN@ÎKpGHöæîCEAêÓjJSÒFLOd^AÜPÒHûşEuü ÁKr CYZFLíÉL]uSdèOë'},
{'ös*CDèõdõFïAALYHĞ˜Y jÄKKq Tt.'})local function cV(y)local a8=y.m=='air'local V=ai(y.at,#y.path)cz(y.path,V,a8,cJ[y.m]or'bus')
local bU=(V-1)/O(1,#y.path-1)local B=D(y.t0+(y.t1-y.t0)*bU)%24
d.header((y.from and G.title(G.Cities()[y.from])or i('ş'))..' - '..(y.to and G.title(G.Cities()[y.to])or''),i('ÅFoNÓ')..(B<10 and'0'or'')..B..':00')
d.box(16,440,448,18);d.ink(19,443,D(442*bU),12)local b1=a8 and{{'öOÚFLêCpYF~*C^AJÈCõ.'},{'úÛEN=AuÌHúÓuQÎ.'},{'÷õwBJØÁK=@øiALDë'}}
or{{'Ğ—BãZ KDXFAC uJÏõ D*Ï.'},{'÷Î= JÛqz= ìFÆÊ=Qõ.'},{'ùBNÖC-Æzr&J.'},{'ş*BLïÏÛFAXøCNwQEpÃõ D*Ï.'}}
d.wrap(L(b1[D(bU*#b1*0.999)+1]),474,444,26,3)if y.hand then d.btn(8,600,464,70,i('ş'),x.tick)end
d.btn(8,680,464,66,i('÷ '),x.land)if not d.dry and not d.hostFilm and not y.hand then aP(y)elseif d.hostFilm then y.wait=true end
end
local function cT()if x.film then return cV(x.film)end
local a,o=x.cur,d.person
if not a then d.screen=G.S(d.hero)and'place'or'map';return end
if not a.ev and N.gate('way')then return end
local m=aF(a)if a.m=='ride'and not m then a.m,a.v='foot',nil end
cz(a.path,a.i,false,a.m=='foot'and'hero'or m.kind=='car'and'call'or'lorry')d.header((a.m=='foot'and i('À: ')or _.name(m)..': ')..G.shortPlace(a.to),i('ÜMÎIUã ')..#a.path-a.i..' Â· '..(#a.path-a.i)*10 ..i(' '))
bs(16,418,i('Ğ‘'),o.energy,100);bs(246,418,i('÷'),o.satiety,100)if m and m.kind=='car'then bs(16,440,i('Ğ¢'),m.fuel,_.tank(m))else d.text(16,440,i('À: ')..(o.rations or 0),220,15)end
if m then bs(246,440,i('÷'),m.cond,10)else d.text(246,440,o.tent and i('ÀMPí&u')or i('ÀMPAU'),220,15)end
d.line(14,462,466,462)local e=468
if a.ev then
local h=bh[a.m=='foot'and'foot'or'wheels'][a.ev]
d.wrap(L(h[1]),e,444,26,5)for c=1,2 do d.btn(8,630+(c-1)*66,464,60,L(h[c+1][1]),function()x.answer(c)end)end
return
end
N.mark('way',440,470)if a.msg then e=d.wrap(a.msg,e,414,20,3)+2 end
local ag=a.path[a.i+1]local k={}if G.W(ag)then k[#k+1]=i('')elseif G.T(ag)==3 then k[#k+1]=i('')end
if G.B(ag)==1 then k[#k+1]=i('')end
if _.roadClass(ag)>0 then k[#k+1]=i('')else k[#k+1]=i('')end
local j=G.S(ag);if j and not G.Cities()[j].ghost then k[#k+1]=G.title(G.Cities()[j])end
if e<532 then d.text(16,e,i('ö: ')..table.concat(k,', ')..'.',414,18)end
local P=a.m=='foot'and{{'Ğ¨'},{'Ğ‘'}}or{{'ú'},{'Ğ‘'},{'Ğ¢'}}local cr=a.m=='foot'and{1,2}or{3,1,2}local q=#cr==2 and 230 or 152
for r,c in ipairs(cr)do
local b=8+(r-1)*(q+4);local as,h,aN=x.plan(a,c)
d.card(b,556,q,78,function()x.go(c)end)d.bold(b+4,561,L(P[c]),q-8,20,true)d.text(b+4,587,(as>=60 and D(as/60)..i('  ')or'')..(as%60>0 and as%60 ..i(' ')or'')..i(',  ')..h,q-8,15,true)d.text(b+4,608,aN>0 and i(' ')..aN..'%'or i(' '),q-8,15,true)
end
local cF=m and 113 or 152;local bg={{i('À'),x.rest},{i('ù'),x.night}}if m then bg[3]={m.kind=='car'and m.fuel<_.tank(m)and i('Ğ‘')or i('Ğ '),x.fuel}end
bg[#bg+1]={m and i('öÁ')or i('ş '),x.onward}
for c,n in ipairs(bg)do d.btn(8+(c-1)*(cF+4),640,cF,52,n[1],n[2])end
local p=x.town(a)d.btn(8,698,464,50,p and i('úDPÒ[')..G.title(G.Cities()[p])or a.m=='ride'and i('Ğ‘GåÏ wIA')or i('÷ïÏIÅ'),x.stop)
end
K.reg('way',{reset=function()x.cur,x.film=nil,nil end,extra=function()return{c=x.cur}end,setExtra=function(b)x.cur,x.film=b.c,nil end,screens={way=cT},})
end
