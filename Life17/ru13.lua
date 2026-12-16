local x=L17
do
local a=x.V
local L,M,y,C,O=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local b,aj=a.L,a.roll
local m,dv,W,N,aA,aL,aW=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local q=N.dice
local function z(D)return b(D[1],D[2])end
local function A()return a.elapsed or 0 end
local f
local function aB()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
f=aB()local k={}a.Street=k
function k.get()return f end
local function bN(h)local v=m.Cities()[h or 0];return v and v.country or m.C(a.hero)end
local function aR(h)return f.heat[bN(h)]or 0 end
k.heat=aR
local function ak(h,j)local e=bN(h);f.heat[e]=O(aR(h)+(f.cop[h]and j>0 and C(j/2)or j),0,100)end
local function V(j)f.rep=O(f.rep+j,0,100);if j>0 then a.Odds.xp(M(12,j*2))end end
k.name=V
local function aS(c)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(c.inj and-12 or 0)+L(W.craftLevel(c,24)/4)+L(f.rep/8)end
local function aZ()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function bh()local j=0;for H,t in ipairs(f.gang)do j=j+t.s end;return j end
local function c6()local j=0;for H,D in pairs(f.turf)do if D>=100 then j=j+1 end end;return j end
function k.title()local d=c6()return d>=3 and b(']IÔø')or d>0 and b('í]Î')or f.rep>=50 and b('hruYKD]U')or f.rep>=20 and b('  ')or f.rep>0 and b('QT^Ü')or b('DCÉä')
end
function k.boss(h)local v=m.Cities()[h]local j=(f.dead[h]or 0)local c2=z(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ı'}})[aj(h*7,731+j,6)])local dd=z(({{'À'},{'ı'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[aj(h*11,733+j,7)])
return c2..' '..dd,12+v.class*14+(10-(v.d and v.d.safe or 5))*3+aj(h,735+j,15)end
local function al(h,cS,c1,cW,cP)local e=a.Odds.caught(h,14+(cP or 0))if q(100)>e then return false end
aL.openCase(h,cS,c1,cW,3);a.Politics.addFame(h,-5);return true
end
local function aP(K,da)local c=a.person
if a.jailed and a.jailed()then return false end
if c.energy<K+8 then a.err=b('ùÍ* [ëyCÅ.');return false end
if f.last==A()then a.err=b('ùBàY^PSHĞ–Ä ZKòÖ.');return false end
return aA.spend(da)end
local function aT(c,j)c.cash=c.cash+j;f.got=(f.got or 0)+j end
local function co(S,j)return y(1,C(j*({0,0.7,1,1.5})[S+1]))end
function k.pocket()local h,c=m.S(a.hero),a.person
if not aP(8,60)then return false end
return x.tx(function()
f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-8;ak(h,3)return a.Hands.gig('purse',{id='purse',c=h,lv=M(3,m.Cities()[h].class),dark=1,back='street'})end)end
function k.shoplift()local h,c=m.S(a.hero),a.person
if not aP(10,60)then return false end
return x.tx(function()f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-10;ak(h,4)return a.Hands.gig('shelf',{id='shelf',c=h,lv=1,dark=1,back='street'})end)end
local function cZ()local bb,bd=a.Gigs.ENDS,a.Gigs.NAMES
bd.purse,bd.shelf,bd.burgle,bd.big={'À '},{'ıJBÃÌ'},{'Ğ§Á '},{'Ğ—ÓtJOÔÿ'}
bb.purse=function(e,S,P)if S>0 then local j=co(S,3+q(5)+m.Cities()[P.c].class*4);aT(a.person,j);V(1);return b('ö  ')..a.dollars(j)..b(' Aî^JÁT.')end
if e.quit then return b('Ğ—PEZzIÖSá.')end
return al(P.c,b('ı '),12,7,22)and b('ör@QAÃèDGÍ.')or b('öRLÆIABhLBfuJLÆ.')
end
bb.shelf=function(e,S,P)if S>0 then
local j=co(S,5+q(5)+m.Cities()[P.c].class*5);aT(a.person,j);V(1);a.person.rations=(a.person.rations or 0)+1
return b('öÿAôB')..a.dollars(j)..b('GAWBİLI.')..(S==1 and al(P.c,b('ıJBÃÌ'),16,8,-6)and b(' Ğ¥RMORCÔøHĞ‘Í.')or'')
end
if e.quit then return b('÷ÎBrMçATLIóU.')end
return al(P.c,b('ıJBÃÌ'),16,8,24)and b('Ğ£èDtN× ]HĞ‘Í.')or b('öRLAVHĞœVBUhG å~CÌä.')
end
bb.burgle=function(e,S,P)if S>0 then k.enter(P.k,P.c,S);P.back='burgle';return b('şóI@ÜÌHş+ãS.')end
if e.quit then return''end
return al(P.c,b('À '),25,9,4)and b('ùBiRQãÙs rÑ„XÁHĞ‘Í.')or b('÷uñBo] YuSQÒËWL.')
end
bb.big=function(e,S,P)return k.raid(P.k,P.p,S)end
end
function k.mug()local h,c=m.S(a.hero),a.person
if not aP(16,90)then return false end
f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-16
local u=q(5)f.mark={k=u,n=6+q(8)+m.Cities()[h].class*5+(u==2 and 14 or 0)}
N.push('st_mug'..u,{m=f.mark.n});a.screen='scene'return true
end
local function bW(aQ)return function(c)local h=m.S(a.hero)or 1
local j=f.mark and f.mark.n or 8
local E=q(100)local bZ=({20,5,45,10,60})[f.mark and f.mark.k or 1]ak(h,8+aQ*8)if aQ==2 and E<=12+L(bZ/4)then
f.kills=f.kills+1;V(8);aT(c,j);ak(h,30);c.stress=O(c.stress+35,0,100);c.mood=O((c.mood or 60)-30,0,100);f.ghost=A()+10+q(20)local e=al(h,b('Ğ£'),200,90,25)if a.Past then a.Past.add(b('ùGMC@]RdòzLAÇMyU.'),true)end
return b('Ğ§QZtL AÛCfDLHĞ£Rr')..a.dollars(j)..b(' AàEèHĞ§d.')..(e and b(' ö .')or'')elseif E<=48+aS(c)+aQ*14+aZ()-bZ then
aT(c,j);V(2+aQ);c.stress=O(c.stress+6+aQ*5,0,100)local e=al(h,b('Ğ“Á'),40+j,10+aQ*9)return b('ş ')..a.dollars(j)..'. '..(e and b('ùBqD MDZ.')or b('Ğ¨ .'))
end
c.health=y(6,c.health-6-L(bZ/5));V(-1)local e=al(h,b('À '),30,7,12)return b('ùC[åEXLHöÓ J*AqAÓWõ.')..(e and b(' À@+  èD.')or'')
end
end
local cH={{{'ıNtrMÑ„QwHÀiÍàEtÉGTtæÁT.'}},{{'Ğ“ÙMé]w LåGXÊQHÀÁKA]hVïrÑ„X.'}},
{{'Ğ“ÉtMCeHÀAfMÿõáéò.'}},{{'÷ëÉBr+H÷@iKE[h&ûĞ¢d~?ü'}},
{{'úDUReÄGÁKÃUqÓ ru.'}},}for d,t in ipairs(cH)do
N.add({['st_mug'..d]={t={'À'},x=t[1],o={{{'ÀËŞM-]w'},bW(0)},{{'ÀiÇtD='},bW(1)},{{'şİÇU'},bW(2)},
d==4 and{{'ş=DA~Q E+'},{mood=14,honor=2,satiety=25},{'ş+B[Xp*BhrAÚLByQÁtAhGfDÊ.'}}or{{'À'},{stress=-2},{'ÀF~ëtAfLGTy~àY^RN.'}}}}})
end
local b9={{'À'},{'ı'},{'Ğ“'},{'÷'},{'ı'},{'Ğ§'}}local b7={{{'KAQIÃTfLå'},3},{{'NÄCäGY[Õë'},8},{{'TÄCè'},12},
{{'PñrÛøÓ'},24},{{'yóKM Dy~VZ'},30},{{']ñDÜ ÆwG[fV'},9},}local b4={{'+t[J='},{'hBX Ìy'},{' '},{'ÙutÑ„iTë'}}
function k.burgle(d)local h,c=m.S(a.hero),a.person
if d>m.Cities()[h].class+1 then a.err=b('Ğ¢ä +Z ÊIV.');return false end
if not aP(20,150)then return false end
return x.tx(function()f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-20
return a.Hands.gig('lock',{id='burgle',c=h,k=d,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
function k.enter(d,h,S)return x.tx(function()f.h={k=d,c=h,noise=0,wake=40+q(45)-d*5+(S or 1)*6,got=0,seen={},dog=d>=3 and q(2)==1 and q(5)+1 or nil,note=b('úÒMLÙHş+ãSH÷ÒèdAÁ-ÈO.')}
a.screen='burgle';return true
end)end
local function aF(o,ba)local c=a.person
o.over=true;ak(o.c,ba and 14 or 7);aT(c,o.got)if o.got>0 then V(ba and 1 or 3)end
o.case=al(o.c,b('ıJBE++'),40+o.got,12+o.k*4,ba and 35 or-12)
a.log(b('ù'),b('Ğ§î~+HĞ£=eE[')..a.dollars(o.got)..'.')end
function k.search(s)local o,c=f.h,a.person
if not o or o.over or o.seen[s]or o.up then return end
x.tx(function()o.seen[s]=true
local dk=a.Odds.s(3)*1.5+W.craftLevel(c,24)/10+(a.Odds.has('soft')and 4 or 0)
o.noise=o.noise+y(3,({5,12,12,20,14,17})[s]+q(9)-C(dk))local D=C(b7[s][2]*(0.5+o.k*0.55)*(40+q(80))/100)if o.dog==s then o.noise=o.noise+18;o.note=b('ö wUC@ÜÆIBÌoH÷uTHú[MñV.')
elseif q(5)==1 then o.note=b('Ğ—ÊIDGÛEMZøBÕÌ.')else o.got=o.got+D;o.note=b('ù: ')..z(b7[s][1])..', '..a.dollars(D)..'.'end
if o.noise>=o.wake then o.up=true;o.note=o.note..b(' ùóqiÕBFPHØÁïV.')end
return true
end)end
function k.awake(r)local o,c=f.h,a.person
x.tx(function()local E=q(100)if r==1 then
if E<=a.Odds.run(68)then o.note=b('ØpGêGîCQÁ [èHĞ£Ô.');aF(o,q(2)==1)
else o.got=L(o.got/2);c.health=y(5,c.health-12);o.note=b('ÀÜÕôr[=ÎUGMZ[uAİLIÃ.');aF(o,true)end
elseif r==2 then
if E<=a.Odds.sneak(52)then o.up,o.noise=nil,y(10,o.noise-25);o.note=b('Ğ¥íMD rÌMé  KhGÕ AÁ.')
else o.note=b('Ğ˜-BpdpLAhAMHĞ¥RÔEMË* R.');o.got=0;aF(o,true)end
else
ak(o.c,15)if E<=8+o.k*2 then
f.kills=f.kills+1;f.ghost=A()+10+q(20);V(6);c.stress=O(c.stress+35,0,100);c.mood=O((c.mood or 60)-30,0,100);ak(o.c,25)
o.note=b('Ğ›ÓBLBAMÌHĞ¥íL Hö Vy~oÌL.');aF(o,true)aL.openCase(o.c,b('Ğ£'),150,60,5);o.case=true
elseif E<=50+aS(c)+aZ()then o.note=b('ı]TRéwUHöd*=GóIÔ.');aF(o,true)
else c.health=y(5,c.health-20);o.got=0;o.note=b('Ğ£ [TLÙIÉÁ AMyÄCÉäH÷ÛõGÒVy.');aF(o,true)end
end
return true
end)end
local function cY()
local o=f.h
if not o then a.screen='street';return end
a.header(b('Ğ§ '),z(b4[o.k]))a.line(20,150,240,78);a.line(240,78,460,150);a.line(20,151,240,79);a.line(240,79,460,151);a.ink(372,86,22,42)local cL={{34,262,130,100},{164,262,140,100},{304,262,142,100},{34,152,200,110},{234,152,212,110},{150,100,180,52}}
for s,E in ipairs(cL)do
local n,i,g,p=E[1],E[2],E[3],E[4]if s<6 then a.box(n,i,g,p);a.box(n+1,i+1,g-2,p-2)end
if not o.seen[s]then for d=1,L((g+p)/13)do local r=d*13;local b0,b1=M(r,g),y(0,r-g);local dt,du=y(0,r-p),M(r,p);if s<6 then a.line(n+b0,i+b1,n+dt,i+du)end end end
a.cut(n+g/2-56,i+p/2-15,112,30);a.text(n+g/2-56,i+p/2-11,z(b9[s]),112,18,true)if o.seen[s]and s<6 then a.ink(n+g/2-1,i+3,2,10);a.ink(n+g/2-9,i+13,18,4)end
if not o.over and not o.up then a.hit(n,i,g,p,function()k.search(s)end,z(b9[s]))end
end
a.ink(20,362,440,4)
a.bar(378,b('Ğ¨'),M(100,o.noise),100)a.bold(16,406,b('ö : ')..a.dollars(o.got),448,20)local i=a.wrap(o.note,436,444,25,4)+8
if o.over then
a.wrap(o.case and b('örLHĞ§N× A^.')or b('Ğ£FéVCXKû=zÄüHĞ­ÈÖ.'),i,444,25)
a.btn(8,610,464,68,b('Ğ£  '),function()x.tx(function()f.h=nil end);a.screen='street'end)elseif o.up then
for d,I in ipairs({{'Ğ‘'},{'÷'},{'ş'}})do a.btn(8,548+(d-1)*46,464,43,z(I),function()k.awake(d)end)end
else
a.text(16,580,b('ùSC[+PGuduÇÁ.'),448,18)a.btn(8,610,464,68,b('Ğ¥PSGY'),function()x.tx(function()aF(o);o.note=b('úÒoÜÈBuHöÙSO.')return true end)end)
end
end
local b5={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ı'},{'ù'},{'Ğ“Ñ„'},{'À'}}function k.recruits(h)local Z,aG={},a.year*12+a.current()
for d=1,3 do local s=aj(h*19+d,aG,#b5);local j=z(b5[s]);local bH
for H,t in ipairs(f.gang)do if t.n==j then bH=true end end;for H,t in ipairs(Z)do if t.n==j then bH=true end end
if not bH then Z[#Z+1]={n=j,f=s==4 or s==6 or s==9,s=8+aj(h+d*5,aG+1,22),l=60,c=h}end end
return Z
end
function k.hire(t)local c=a.person;local bD=t.s*2
if#f.gang>=5 then a.err=b('ÀÚNEîCU&BYO DW+ fMÿVÊ.');return false end
if f.rep<5 then a.err=b('ûĞ då?ü ÷XLBÕÒHĞ•EÅõKÅÓ.');return false end
if c.cash<bD then a.err=b('Ğ—: ')..a.dollars(bD)..'.';return false end
return x.tx(function()c.cash=c.cash-bD;f.gang[#f.gang+1]=t;a.err=t.n..b(' òIRÓ.');return true end)end
local bu={{{'Ğ›ñõQJ'},1,90,25},{{'À '},2,220,45},{{'Ğ‘'},3,520,70}}
local bz={{{'ùõGN× Ü'},-10,0.8},{{'şÁGÃT ADF'},12,1.15},{{'ö Ñ„pCTP]'},0,1}}function k.big(d,bo)local h,c=m.S(a.hero),a.person
local w,p=bu[d],bz[bo]
if#f.gang<d then a.err=b('ù õ: ')..d..'.';return false end
if f.bigDay and A()-f.bigDay<30 then a.err=b('ÀÙCËEÅBXEÖÇ=&').. 30-(A()-f.bigDay)..'.';return false end
if not aP(35,240)then return false end
return x.tx(function()f.last,f.bigDay=A(),A();f.jobs=f.jobs+1;c.energy=c.energy-35;f.pick=nil
return a.Hands.gig('lock',{id='big',c=h,k=d,p=bo,lv=2,dark=1,back='street'})end)end
function k.raid(d,bo,S)local h,c=m.S(a.hero)or 1,a.person
local w,p=bu[d],bz[bo]return x.tx(function()local U=q(100)<=O(34+bh()-w[4]+aS(c)/2-p[2]-L(aR(h)/4)+(S-1)*14+(a.Odds.s(4)-5)*3,6,90)ak(h,25+d*10)local u=z(w[1])..'. 'if U then
local j=C(w[3]*p[3]*(70+q(60))/100);local am=C(j/(1+#f.gang*0.5));aT(c,am);V(6+d*4)
for H,t in ipairs(f.gang)do t.l=M(100,t.l+10);t.s=M(60,t.s+2)end
u=u..b('Ğ§DHöàE')..a.dollars(j)..b('GhBW^')..a.dollars(am)..'.'else
c.health=y(5,c.health-10-q(15));local t=f.gang[q(#f.gang)]
u=u..b('÷J@L WWHúDQLÆIEÌH')if t and q(2)==1 then for s,n in ipairs(f.gang)do if n==t then table.remove(f.gang,s);break end end;u=u..t.n..b(' fóÕá.')end
end
if al(h,b('öpîÁÄ~LÁ'),150,45,U and 0 or 30)then u=u..b(' örMLGÍ.')end
a.log(b('ùÁ'),u)return u
end)end
function k.fight(b_)local h,c=m.S(a.hero),a.person
local au,br=k.boss(h)if#f.gang<1 and b_~=3 then a.err=b('úUqÔødfÚH÷uNSCõ.');return false end
if not aP(28,180)then return false end
return x.tx(function()f.last=A();c.energy=c.energy-28
local cq=bh()+aS(c)/2+aZ()+(f.turf[h]or 0)/4
local u
if b_==2 then
if q(100)<=a.Odds.calc(34+L(f.rep/3),{{k=5,w=5},{k=4,w=2}})then local j=12+q(10);f.turf[h]=M(90,(f.turf[h]or 0)+j);u=au..b(' D*RÓ ÜUHĞ§~ æäGÉA[.')
else V(-2);u=au..b('RLGMïAÖ*R èéÑ„ç.')end
elseif b_==1 then
ak(h,12)if q(100)<=O(50+cq-br,8,92)then local j=18+q(14);f.turf[h]=M(100,(f.turf[h]or 0)+j);V(4);u=b('şCÔødBhHĞ¤XAÓ òIoõKEhwqZ.')
else c.health=y(5,c.health-10-q(12));f.turf[h]=y(0,(f.turf[h]or 0)-10);for H,t in ipairs(f.gang)do t.l=t.l-8 end;u=b('úDLAÏJH')..au..b(' ÎCfÖQ  +.')end
else
ak(h,35)if q(100)<=O(22+cq-br/2,5,80)then
f.kills=f.kills+1;f.dead[h]=(f.dead[h]or 0)+1;f.turf[h]=M(100,(f.turf[h]or 0)+45);V(14);c.stress=O(c.stress+30,0,100);f.ghost=A()+8+q(20)u=au..b(' ÛCfíÑ ÔøHùBM]X EUEøVZGAC@QA[h.')
if a.Past then a.Past.add(m.title(m.Cities()[h])..b('&DFE[Ôø fDL.'),true)end
if al(h,b('Ğ£'),200,100,15)then u=u..b(' ÀWø^åC@Q.')end
elseif q(100)<=22 then c.health,c.alive,c.deathCause=0,false,'violence';c.deathNote=au..b(' LRH÷ XËÃ îC@YÕ.');aL.checkDeathBio();return true
else c.health=y(4,c.health-35);V(-3);f.vend=A()+5+q(12);u=au..b('R* AoMOHöråCìÙIoP.')end
end
if(f.turf[h]or 0)>=100 and not f.crown then f.crown=true;if a.Past then a.Past.add(b('Ğ£ÔødêB')..m.title(m.Cities()[h])..b(' òIh.'))end end
a.log(b('Ğ£ø'),u);a.err=u
return true
end)end
function k.bribe()a.Power.go({k='chief',back='street'})end
function k.income(h)local v=m.Cities()[h];local D=f.turf[h]or 0;return C(D/100*(6+v.class*11)*(D>=100 and 1.4 or 1))end
local function c3(c,r)if a.Odds.hit((a.Odds.run(62)))then return b('ödLGMñfy*ïêHÀ@+RNÕÆ.')end;c.cash=y(0,c.cash-r.m);c.health=y(6,c.health-12);return b('şLA[] HúLA')..a.dollars(r.m)..'.'end
local function cQ(c,r)if q(100)<=22+aS(c)+aZ()then V(2);local j=q(9);c.cash=c.cash+j;return b('şÏCPGV~VáHĞ£ O XÙI')..a.dollars(j)..'.'end
if q(100)<=4 then a.Body.die('crime',b('ùEE@ÇyQÁHö Á E')..a.dollars(r.m)..'.');return''end
c.cash=y(0,c.cash-r.m);return a.Body.hurt(c,q(2)==1 and'ribs'or'head',b('Ğ˜ EFHØJô')..a.dollars(r.m)..'.')or b('Ğ˜  .')end
N.add({st_hit={t={'ÀNt× Ñ„Xæ'},x={'Ğ¢FC@Å*ÆIKDeHûöN uÜHĞ§ÈÃTX?ü öËroÎíëGÈ@Í ze.'},o={
{{'úÇyQÁ'},function(c,r)c.cash=y(0,c.cash-r.m);c.stress=O(c.stress+10,0,100);return b('ØJô')..a.dollars(r.m)..b('HúíMQL ]àENBGTVáGÆe=.')end},
{{'Ğ‘'},c3},{{'ş'},cQ},{{'ØZpŞ '},function(c,r)if a.Odds.hit((a.Odds.talk(m.S(a.hero)or 1,30)))then a.Odds.xp(5);return b('Ğ§N× ÊÚIÕKALZLÆIh [XLDÏHúíË*ãZVBEO.')end;c.cash=y(0,c.cash-r.m);c.stress=O(c.stress+6,0,100);return b('ûıJEZpSHĞ–LyGÈPüHØJô')..a.dollars(r.m)..'.'end},
{{'ùÇÏÁ '},function(c,r)if f.rep>=20 then V(1);return b('ĞœWèOHÀ@+RrËY*AE+BA=ôhqç.')end;c.cash=y(0,c.cash-r.m);return b('Ğ˜^ OàEfTLHıQÁtTL Û&')..a.dollars(r.m)..'.'end}}},
st_home={t={'Ğ§ '},x={'şóI@ÜëGÿA[MHöp QRã AÖ ëQç.'},o={{{'ØŞÃMÔøõ'},function(c,r)c.cash=y(0,c.cash-r.m);if q(4)==1 then c.cash=c.cash+r.m;return b('ùôBe:RpRNÕïBæø+ã.')end;return b('Ğ£ ')..a.dollars(r.m)..b('Hö èDCoÆLAAÕÔ.')end},
{{'ÀİŞ]~otj$6'},function(c,r)c.cash=y(0,c.cash-r.m-6);f.lock=A()+360;return b('Ğ£ ')..a.dollars(r.m)..b('HùZ~otY ÍJOIåGÈİLÙ.')end},
{{'÷ËŞ[Ôø'},function(c,r)if f.rep>=15 then return b('ıRNRÁ LEqóGroÆy~ûuLÆğ')end;c.cash=y(0,c.cash-r.m);return b('Ğ£ÔøBMLBÓ.')end}}},
st_ghost={t={'ù '},x={'Ğ¢Võ UIdSGTtKîCèHödËLA =Åõ Xo.'},o={{{'ú=DAeAw'},function(c)local j=M(c.cash,40);c.cash=c.cash-j;c.mood=O((c.mood or 60)+12,0,100);c.stress=O(c.stress-15,0,100);return b('ödİ*A')..a.dollars(j)..b(' M óõHĞ§dDLA.')end},
{{'öŞAo'},{health=-6,mood=4,cash=-4},{'ØôÁGFCÑå.'}},{{'ÀiArMU'},function(c)aL.openCase(m.S(a.hero)or 1,b('Ğ¯ñrMU'),20,40,2);c.stress=O(c.stress-40,0,100);return b('÷sZPQIL* èõHöRòÖCÖLÆG[D.')end}}},
st_vend={t={'úVÄRS'},x={'ùõéÒVQ TeGuÁÕéTq]ÎHö + usÁ.'},o={{{'Ğ£ÎŞòÖ'},function(c)if q(100)<=35+bh()then V(6);return b('ı qTqòNÆZL.')end;c.health=y(5,c.health-22);return b('Ğ¢ÓRrAL.')end},
{{'ØPŞB j$40'},{cash=-40,stress=-6},{'öÓ ìLAUÏCDH÷RæoU~Ï.'}},{{'Ğ£Ç[w'},{stress=6},{'Ğ§wYíM FPõRàB ]~õ.'}}}},
st_kid={t={'Ğ£'},x={'ĞœLñÍXøPAËSáéHĞ“ZpSGÈîCJ JhHĞ¢JhRNÕÔ.'},o={{{'úzAÃWqB'},{mood=10,honor=3},{'Ğ£SQOøBË*Gf*ÆIôdHĞ£*Æ.'}},
{{'ÀDIUKoÆä'},function()V(2);return b('ØÆAíSL AÆJ ä.')end}}},})local function a2(c)if not c.alive or a.noEvents or N.q[1]or a.jailed and a.jailed()then return end
local h,v=m.S(a.hero),m.city(a.hero)if f.ghost and A()>=f.ghost then f.ghost=nil;N.push('st_ghost',{});return end
if f.vend and A()>=f.vend then f.vend=nil;if h then N.push('st_vend',{})end;return end
if not h or v.ghost or not v.d or A()<(f.hit or 12)then return end
local bA=7-v.d.safe
if bA<=0 then return end
if c.cash>=4 and q(1000)<=C(bA*1.5*((f.turf[h]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
f.hit=A()+25;N.push('st_hit',{m=M(120,y(3,C(c.cash*(15+q(20))/100)))})
elseif(c.housing=='own'or c.housing=='rent')and c.cash>=10 and A()>(f.lock or 0)and q(1000)<=bA then
f.hit=A()+25;N.push('st_home',{m=M(90,y(3,C(c.cash*0.2)))})end
end
local function as(c,bO)for e,D in pairs(f.heat)do local j=D-(bN(m.S(a.hero))==e and 3 or 8);f.heat[e]=j>0 and j or nil end
if not c.alive then return end
local ae=0
local bL=a.jailed and a.jailed()for h,D in pairs(f.turf)do
ae=ae+k.income(h)if bL or#f.gang==0 or m.S(a.hero)~=h then D=D-(#f.gang>0 and A()%14<7 and 0 or 1)elseif D>=100 then D=101 end
f.turf[h]=D>0 and M(100,D)or nil
end
for h in pairs(f.cop)do local e=a.Power.chiefFee(h);if c.cash>=e then c.cash=c.cash-e else f.cop[h]=nil end end
local aq=0;for H,t in ipairs(f.gang)do aq=aq+3+L(t.s/8)end
if bL then aq=0;for H,t in ipairs(f.gang)do t.l=t.l-1 end end
f.inc=ae-aq
if c.cash+ae>=aq then c.cash=c.cash+ae-aq else c.cash=0;for H,t in ipairs(f.gang)do t.l=t.l-20 end end
for d=#f.gang,1,-1 do local t=f.gang[d];t.l=M(100,t.l+(f.inc>0 and 1 or-2))if t.l<=15 then table.remove(f.gang,d);local ct=q(3)==1;if ct then aL.openCase(m.S(a.hero)or t.c,b('şUràEMÅOT'),60,30,5)end
a.log(b('Ğ‘'),t.n..(ct and b(' Á tsZPQõ AJTLRÁ.')or b(' Á × ËÿO.')))end end
local h=m.S(a.hero)if h and not bL and not a.noEvents and aR(h)>=55 and q(100)<=aR(h)-45 then
aL.openCase(h,b('ß~AÖPQDÏ'),80,25,3);ak(h,-30)local u=b('úÌhHÀYôrMDQGLAA^EÎ.');a.log(b('Àø'),u);if bO then bO.stopReason=u end
elseif f.rep>=10 and h and q(18)==1 and not N.q[1]then N.push('st_kid',{})end
end
local function aC()local c,h=a.person,m.S(a.hero)local v=h and m.Cities()[h];if v and v.ghost then h=nil end
a.header(b('Ğ£ø'),k.title()..(f.kills>0 and b(' j[ZzA')..f.kills or''))
a.bar(80,b('Ğ˜^[Ôø'),f.rep,100);a.bar(108,b('öOOCMÔø'),aR(h),100)a.text(16,134,b('Ğ tqT~DJdÏGBJOø~.'),448,16)
a.tabs({b('ş'),b('Ğ‘'),b('Ğ ')})if not h then a.wrap(b('ö ÊqJŞ=yHĞ‘QAsÄ.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b('ı'),k.pocket)
a.btn(164,206,152,50,b('Ğ›'),k.shoplift)a.btn(320,206,152,50,b('À'),k.mug)local dl,ba=a.Odds.caught(h,14)a.text(16,259,b('Àõ: ')..dl..b('  100 Â· ')..a.Odds.why(ba,2),448,15)a.bold(16,277,b('Ğ—L×IÃî~+ j2,5 '),448,17)
for d,I in ipairs(b4)do local u=z(I);a.btn(8+(d-1)%2*236,298+L((d-1)/2)*60,228,54,(a.ru and(u:gsub('^Ğ´','Ğ”'):gsub('^Ğº','Ğš'):gsub('^Ğ¾','Ğ'))or u),function()k.burgle(d)end)end
a.bold(16,424,b('Ğ‘ÛCÅEr'),448,18)
if f.pick then
for d,p in ipairs(bz)do a.btn(8,450+(d-1)*58,464,52,z(p[1]),function()k.big(f.pick,d)end)end
a.btn(8,626,464,52,b('À'),function()f.pick=nil end)else
for d,w in ipairs(bu)do a.btn(8,450+(d-1)*58,464,52,z(w[1])..b(' Â· õ ')..d..b(' Â·  ')..a.dollars(C(w[3]*1.4)),function()f.pick=d end)end
a.text(16,634,b('Ğ—BDEKEDB=GBOïÒÛ.'),448,16)end
elseif a.filter==2 then
local i=206
for d,t in ipairs(f.gang)do
a.card(8,i,464,58);a.Face.who(13,i+2,0.46,{name=t.n,cid=t.c or 1,fem=t.f,craftId=1},t.l<35 and 2 or nil)
a.bold(72,i+6,t.n,200,19);a.text(72,i+32,b(' ')..t.s..b(' Â·RNUDI')..t.l,270,17)a.btn(352,i+7,112,44,b('ö'),function()x.tx(function()table.remove(f.gang,d)end)end);i=i+63
end
a.text(16,i+2,b('Ğ˜å =Å&')..a.dollars(f.inc or 0)..b('  '),448,17);i=i+28
if#f.gang<5 then
for H,t in ipairs(k.recruits(h))do if i<620 then
a.card(8,i,464,58);a.Face.who(13,i+2,0.46,{name=t.n,cid=t.c,fem=t.f,craftId=1})a.bold(72,i+6,t.n,200,19);a.text(72,i+32,b(' ')..t.s..b(' jÁKÃU'),270,17)
a.btn(332,i+7,132,44,b('ö Â· ')..a.dollars(t.s*2),function()k.hire(t)end);i=i+63 end end
end
else
local au,br=k.boss(h);local D=f.turf[h]or 0
a.bar(214,m.title(v),D,100)local i=a.wrap(D>=100 and b('Ğ“êRHÀñdÊIAõAAÅGOÈfMS.')or b('Ğ¥ ø: ')..au..b('HĞ•E*B')..br..b(',  ')..C(bh()+aS(c)/2+aZ())..'.',246,444,25,3)+8
if D<100 then
a.btn(8,i,464,56,b('öÊOIàEõ'),function()k.fight(1)end)a.btn(8,i+62,464,56,b('şZpSïEJÅ'),function()k.fight(2)end)a.btn(8,i+124,464,56,b('Ğ£ ...'),function()a.confirm(b('ÀA[DÏ?'),b('ĞœÒMÕIÓ+HÀWø^ÍÆPGBUõ ìKÄ.'),function()k.fight(3)end,b('Ğ˜'))end)
end
i=i+(D<100 and 190 or 6)a.btn(8,i,464,56,b('ùLOtMÔø&')..(f.cop[h]and b('[h~D]=')or a.Power.knownChief(h)==false and b('')or b('MZpS')),k.bribe)i=i+70
for e,p in pairs(f.turf)do if i<650 then a.text(16,i,m.title(m.Cities()[e])..': '..p..b('  100 Â·  ')..a.dollars(k.income(e)),448,18);i=i+25 end end
if i<640 then a.wrap(b('Ğ¢AêBMRÓGAhrXZK]Á Ôø.'),i+4,444,22)end
end
a.bottom(a.back)end
x.reg('street',{wire=cZ,reset=function()f=aB()end,day_step=a2,week_end=as,
extra=function()return f end,setExtra=function(n)f=aB();for d,D in pairs(n)do f[d]=D end end,deal_cards=function(ai)ai[#ai+1]={b('Ğ£ø: ')..k.title(),function()if f.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aC,burgle=cY},
})
end
do
local a=x.V
local L,M,y,C,O,cc=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp,x.math.abs
local b,aj=a.L,a.roll
local m,aW,W,N,aA,G,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local F,ah,aa,q=ap.G,ap.act,ap.finish,N.dice
local function z(D)return b(D[1],D[2])end
local function A()return a.elapsed or 0 end
local k={}a.Gigs=k
local f={day=-1,n=0}function k.get()return f end
local function ch(j)return G.has('eye')or G.s(6)>=j end
local b6={{'SÍV'},{'@iK[Jh'},{'MJÍ'},{'@iK[h'}}
F.purse={name={'Ğ§ '},how={'ö ËàEYKEÉGAÉ MpVáHÀXõÎGoMOCMtAOCyQÁGyBí@óÁáHĞ¢ÕIMR+ UHĞ¢Jh~ìÁKN× XøÇYZ.'}}
function F.purse.new(e,ab)local j=3+(ab>=2 and 1 or 0)+(ab>=3 and q(2)-1 or 0)e.p={};for d=1,j do e.p[d]=q(3)end;e.p[q(j)]=4;if j>=5 then local d=q(j);e.p[d]=4 end
e.need,e.got,e.al,e.i,e.left,e.h,e.who=3+(ab>=2 and 1 or 0),0,0,q(j),12+(G.has('pick')and 2 or 0),{},q(9999)
e.h[1]=e.p[e.i]end
local function cj(e)e.i=e.i%#e.p+1;e.left=e.left-1;e.h[#e.h+1]=e.p[e.i];if#e.h>8 then table.remove(e.h,1)end
if e.left<=0 and e.got<e.need then e.quit=1;aa(0,b('ÀiÁ Jh~AÁ yQÁRzCrU.'))end end
function F.purse.draw(e,i)local a3=e.p[e.i]a.card(8,i,180,196);a.Face.who(16,i+10,1.55,{name='m'..e.who,cid=1,fem=false,age=25+e.who%45},e.al>=50 and 2 or nil)local ac,an,ao=250,i+92,C(54*e.got/e.need)for d=0,2 do a.box(ac+40+d,an-ao-16+d,100-d*2,80-d*2)end
a.ink(ac+82,an-ao-4,16,10);a.cut(ac+86,an-ao-1,8,4)a.cut(ac,an,190,100);for d=0,1 do a.box(ac+d,an+d,188-d*2,100-d*2)end
for d=0,15 do a.ink(ac+8+d*11,an+8,6,2)end;for d=0,7 do a.ink(ac+8,an+14+d*11,2,6);a.ink(ac+178,an+14+d*11,2,6)end
for d=0,8 do a.line(ac+24+d*16,an+92,ac+34+d*16,an+78)end
i=i+208
a.bold(16,i,b('÷ ')..z(b6[a3]),448,23)local v={};for d=1,#e.h do v[d]=z(({{''},{''},{''},{'öĞ«'}})[e.h[d]])end
a.wrap(b('Ğ‘: ')..table.concat(v,', ')..'.',i+32,444,22,2)
if ch(7)then a.text(16,i+80,b('Ğ“Ì MThV&LC')..z(b6[e.p[e.i%#e.p+1]])..'.',448,17)end
a.bar(i+106,b('À'),e.al,100)a.text(16,i+134,b('şEJh^YZ&')..e.left..b(' Â·RÕÈ')..e.got..'/'..e.need,448,18)
i=i+168
a.btn(8,i,228,70,b('Ğ¢'),ah(function()if a3==4 then e.al=e.al+y(18,62-G.s(3)*4-(G.has('soft')and 10 or 0))else e.al=e.al+3 end
e.got=e.got+1
if e.al>=100 then aa(0,b('Ğ•EÉñXÜBhHûöÓ M?ü öÉ DLEeI.'));return end
if e.got>=e.need then aa(e.al<15 and 3 or e.al<55 and 2 or 1,b('ıQÁtO XHÀF~MÌY*RrBåGÈdMÕÆ.'));return end
cj(e)end))a.btn(244,i,228,70,b('ùõ'),ah(function()e.al=y(0,e.al-8);cj(e)end))
a.btn(8,i+76,464,56,b('úåArDAÉT'),ah(function()e.quit=1;aa(0,b('ödòsLHĞ­ÈåCwÊ.'))end))end
F.lock={name={'Ğ—'},how={'ı~Ñ„KDK[ÏR@GK1 E4HÀYOCÑ„dTOw AËCMóÕHĞ—ÓtTVGÛEÑ„Z DKóUGÒfTÍTäHÀAyèõá.'}}
function F.lock.new(e,ab)e.a,e.s,e.h={},{},{};for d=1,ab>=2 and 4 or 3 do e.a[d]=q(4);e.s[d]=1 end;e.left=(ab>=2 and 7 or 6)+(G.s(3)>=7 and 1 or 0)+(G.has('pick')and 2 or 0)end
function F.lock.draw(e,i)local j=#e.a;local g=64;local bt=20
a.box(8,i,300,250);a.box(11,i+3,294,244)
for d=0,11 do a.line(12,i+8+d*20,20,i+4+d*20)end
for d=1,j do
local n=bt+(d-1)*70+8;local ao=e.s[d]*30
a.box(n,i+14,g-12,200)local J=i+18;local a0=i+190-ao
for p=0,5 do local r,w=J+(a0-J-26)*p/6,J+(a0-J-26)*(p+1)/6;a.line(n+6,C(r),n+g-20,C(w));a.line(n+g-20,C(w),n+6,C(w))end
a.ink(n+8,a0-22,g-28,22);a.box(n+8,a0,g-28,22+ao);a.cut(n+14,a0+4,g-40,12)a.bold(n,i+220,tostring(e.s[d]),g-12,20,true)a.hit(n-6,i+6,g+4,240,ah(function()e.s[d]=e.s[d]%4+1 end),'pin '..d)end
a.text(318,i,b('À: ')..e.left,150,20)
for d=1,#e.h do a.text(318,i+24+(d-1)*25,table.concat(e.h[d],' ',1,j)..'  =  '..e.h[d][j+1],150,19)end
i=i+262
a.text(16,i,b('÷Jh&ÈËZLAAÛEDEóU.'),448,16)if e.tip then a.text(16,i+24,e.tip,448,17)end
a.btn(8,i+52,464,72,b('À'),ah(function()local U=0;for d=1,j do if e.s[d]==e.a[d]then U=U+1 end end
local E={};for d=1,j do E[d]=e.s[d]end;E[j+1]=U;e.h[#e.h+1]=E;e.left=e.left-1
if#e.h>9 then table.remove(e.h,1)end
if U==j then aa(e.left>=3 and 3 or e.left>=1 and 2 or 1,b('Ğ©QG~AÔÖHúÜå.'));return end
if e.left<=0 then aa(0,b('úñ+LIÕiHĞ¢òIotf@FÍA.'));return end
e.tip=nil
if ch(7)and U>0 and q(2)==1 then for d=1,j do if e.s[d]==e.a[d]then e.tip=b('ÀLødDõ:RNÒDKÑ„K')..d..'.';break end end end
end))a.btn(8,i+130,464,54,b('Ğ‘'),ah(function()e.quit=1;aa(0,b('Ğ—ÓtİLïAÏÁ =O.'))end))end
local bx={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'},{'......','.##.##','......','.#.#.#','......','...D..'}}
F.shelf={name={'Ğ›'},how={'Ğ¥íYKEÌCEÉHĞ¢TAMToUGçBã@SGMAoÜhõKupHúR GYíàH÷uNSCEÁRÿ~AÖSCÃóHÀÁÊI[ÌB]~JGAÁ.'}}
local function cC(e,n,i)local E=bx[e.m][i];return not E or n<1 or n>6 or E:sub(n,n)=='#'or i==6 and E:sub(n,n)~='D'end
local function cB(e,s)s=(s-1)%18+1
if s<=5 then return s,1,1,0 elseif s<=9 then return 6,s-5,0,1 elseif s<=14 then return 6-(s-10),5,-1,0 else return 1,5-(s-15),0,-1 end
end
local function bq(e)local n,i,aD,aE=cB(e,e.at);local Z={}for d=1,3 do local r,w=n+aD*d,i+aE*d;if cC(e,r,w)or w>5 then break end;Z[r*10+w]=true end
return Z,n,i,aD,aE
end
F.shelf.sees,F.shelf.wall=bq,cC
function F.shelf.new(e,ab)e.m=q(2);e.x=bx[e.m][6]:find('D');e.y,e.at,e.g,e.got,e.seen,e.n=6,4+q(4),{},0,0,0
local cw={11,61,31,41,13,33,43,63,23,53}for H=1,3 do local d=table.remove(cw,q(#cw));e.g[d]=true end
e.lv=ab
end
function F.shelf.draw(e,i)local u=68;local bt=36;local de=a.oy
local dm,c7,c8,aD,aE=bq(e)a.text(16,i,b('À : ')..e.got..b(' joe&')..e.seen..b('  2'),448,19);i=i+28
for w=1,6 do for r=1,6 do
local n,J=bt+(r-1)*u,i+(w-1)*u
local a1=bx[e.m][w]:sub(r,r)if w<6 or a1=='D'then
a.box(n,J,u+1,u+1)if a1=='#'then for p=0,3 do a.ink(n+4,J+14+p*15,u-8,3);for K=0,4 do a.ink(n+8+K*12+p%2*3,J+5+p*15,7-K%2*2,9)end end;a.box(n+3,J+3,u-5,u-5)
elseif a1=='D'then a.box(n+14,J+4,40,60);a.box(n+18,J+8,32,24);a.ink(n+46,J+38,4,4)end
local aw=r*10+w
if e.g[aw]then a.box(n+18,J+24,32,26);a.line(n+18,J+34,n+50,J+34);a.line(n+34,J+24,n+34,J+50);a.line(n+26,J+16,n+34,J+24);a.line(n+42,J+16,n+34,J+24)end
if dm[aw]then for p=0,8 do a.ink(n+12+p%3*20,J+12+L(p/3)*20,4,4)end end
if cc(r-e.x)+cc(w-e.y)==1 and a1~='#'then a.hit(n,J,u,u,ah(function()e.x,e.y,e.n=r,w,e.n+1
if e.g[aw]then e.g[aw]=nil;e.got=e.got+1 end
if a1=='D'and e.got>0 then aa(e.got==3 and e.seen==0 and 3 or e.got>=2 and 2 or 1,b('ıWÛt[óAÕGdìNLAóIÎHöÔ.'));return end
local b0,b1=cB(e,e.at);if b0==r and b1==w then e.bump=true end
e.at=e.at%18+1
local D,bT,bU=bq(e)if D[aw]or bT==r and bU==w or e.bump then
e.bump=nil
if G.hit(O(8+(G.s(3)-5)*4+(G.has('soft')and 12 or 0),0,40))then a.err=b('úã@Q E[hrAL EL.')else e.seen=e.seen+1;a.err=b('ûĞ§å-ÈÿV?ü ödJPihVC.')end
if e.seen>=2 then aa(0,b('ûĞ òIÖó= TÄüHĞ›ñoÜÌI[òÁGÖRÕi.'))end
end
end),r..':'..w)end
end
end end
local function cp(r,w,aO,cA,dr)
local n,J=bt+(r-1)*u+34,i+(w-1)*u+34
a.cut(n-15,J-26,30,52)local c={};for d=0,10 do c[#c+1]=C(n+math.cos(d*0.6283)*8);c[#c+1]=C(J-16+math.sin(d*0.6283)*8+de)end;a.g:polyline(c)if aO then a.ink(n-10,J-6,20,24);a.ink(n-8,J+18,6,8);a.ink(n+2,J+18,6,8);a.ink(n-12,J-24,24,4);a.ink(n-7,J-30,14,7)
else a.box(n-11,J-6,22,26);a.line(n-11,J-6,n+11,J+20);a.line(n+11,J-6,n-11,J+20);a.ink(n-8,J+20,6,6);a.ink(n+2,J+20,6,6)end
if cA then a.ink(n+cA*18-3,J+dr*22-3,7,7)end
end
cp(c7,c8,false,aD,aE);cp(e.x,e.y,true)i=i+u*6+8
a.text(16,i,b('öéÁUHùSC[Ùsõõ Vç.'),448,17)
a.btn(8,i+26,228,54,b('Ğ–'),ah(function()e.at=e.at%18+1;local D,bT,bU=bq(e)if e.y<6 and(D[e.x*10+e.y]or bT==e.x and bU==e.y)then e.seen=e.seen+1;a.err=b('ûödÎÒKDSğ');if e.seen>=2 then aa(0,b('ûĞ òIÖó= TÄğ'))end end
end))a.btn(244,i+26,228,54,b('Ğ‘FŞPõ'),ah(function()e.quit=1;aa(0,b('öRNÕôÁ [MAAç*Aä.'))end))end
F.load={name={'À'},how={'Ğ¢QàBÖNKFÒDÛyGÛEXÆUHöNSCÿAëGuRr TtÒÔCtsQH÷*Ä~×ÁK=UEÛ.'}}
function F.load.new(e,ab)e.w,e.on={},{};local j=7+(ab>=2 and 2 or 0)for d=1,j do e.w[d]=6+q(34)end
local bK,ae={},0;for d=1,j do bK[d]=d end
for H=1,3+(ab>=2 and 1 or 0)do local d=table.remove(bK,q(#bK));ae=ae+e.w[d]end
e.cap=ae
end
function F.load.draw(e,i)
local ae=0;for d=1,#e.w do if e.on[d]then ae=ae+e.w[d]end end
local bG=y(0,G.s(1)-5)+(G.has('pack')and 4 or 0)a.bold(16,i,b('À ')..e.cap..b('  j[QàC')..ae..b(' '),448,22)a.text(16,i+28,bG>0 and b('öd*Ä&ÔOC fDJÄGE')..bG or b('ÀNàÉã+ÍÙ.'),448,17);i=i+58
a.box(30,i+100,400,14);a.box(30,i+8,6,92);a.box(424,i+8,6,92);a.line(430,i+106,470,i+120);a.line(430,i+110,470,i+124)for H,av in ipairs({110,350})do for E=24,30,3 do local c={};for d=0,24 do c[#c+1]=C(av+math.cos(d*0.2618)*E);c[#c+1]=C(i+134+math.sin(d*0.2618)*E+a.oy)end;a.g:polyline(c)end;for d=0,3 do local r,w=math.cos(d*0.7854)*24,math.sin(d*0.7854)*24;a.line(C(av-r),C(i+134-w),C(av+r),C(i+134+w))end end
local n=42;for d=1,#e.w do if e.on[d]then local g=14+e.w[d];if n+g<422 then a.box(n,i+96-g,g,g);a.line(n,i+96-g,n+g,i+96);a.line(n+g,i+96-g,n,i+96)end;n=n+g+3 end end
i=i+176
for d=1,#e.w do local r,w=8+(d-1)%3*156,i+L((d-1)/3)*66;a.btn(r,w,152,60,(e.on[d]and'â— 'or'')..e.w[d]..b(' '),ah(function()e.on[d]=not e.on[d]or nil end));if e.on[d]then a.box(r+4,w+4,144,52)end end
i=i+L((#e.w+2)/3)*66+8
a.btn(8,i,464,66,b('À!'),ah(function()local cr=ae-e.cap
if cr>bG then aa(0,b('úITLBûJü MsAİHĞ¯ÿAMÔGYírw.'));return end
local a4=-cr
aa(a4<=0 and 3 or a4<=e.cap*0.06 and 2 or a4<=e.cap*0.2 and 1 or 0,a4<=0 and b('Ğ“JéJHĞ¥íQàAòÊSL hdAWBML Éç.')or a4<=e.cap*0.2 and b('şLHùwUEzBİLÙGRÁ Ó .')or b('ÀWQàAÏHö KfMçõ.'))
end))end
local bc={{'fair_till',{'ùBCB*+'},{'Ğ¢pZñ@B[èrAİ*Bh THĞ§rÔÄ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'÷ëŞPd['},{'÷WGTPdAG@p~MÍfÎ.'},'load',180,22,1,21,{5,10}},
{'till',{'ÀYOITJ'},{'ı FVGó=GàEXGÒíåCfV.'},'till',180,12,0.9,9},{'cart',{'ÀÉŞQà'},{'ıøãSGIV.'},'load',150,22,0.9,21},
{'feast',{'ßUŞ[h'},{'÷]tİGAÑ„øBAYíÓÎG@p~SÍhrwO+.'},'order',210,16,1,20},{'books',{'ÀFóŞVBÌÏOT'},{'Ğ›ÏOtMæhVGÈàEuÄhÍ@HıKMye.'},'ledger',120,8,1,11},
{'key',{'úÜIoRZ'},{'÷tîGõ ÁRzCrO.'},'lock',90,8,0.9,3},{'lost',{'ù '},{'úÉLUCÛøE-ÈÃêHĞ–O åGÒàEîCXÔ.'},'seek',120,14,0.8,8},
{'mow',{'÷yŞ'},{'Ğ› ÛGFB]T.'},'field',180,22,0.9,8,{6,9}},{'fence',{'À+ŞÙs'},{'Ğ§VóEZpKJUCEHĞ“IWS.'},'truth',120,8,0.8,14},
{'pipe',{'ÀOIÉéML'},{'ö MLCEÿW@çHĞ¥íîCZKÓ Ü.'},'pipes',150,16,1.1,18},{'snow',{'ß×AFh'},{'ÀAWYÄGAä.'},'load',180,22,1,10,{11,3}},
{'cheat',{'ıBrV+'},{'û÷S~DFGÎqÎh~seUGJOøqMMÌüHĞ¥íMhÍuAÌo.'},'till',150,12,2.2,9,nil,{{'úíMçPQ'},16,14,7}},
{'cook',{'ÀJŞîCO'},{'ö OCWÒDÇeGw HùLZ~p ìsÍoJ.'},'ledger',120,8,2.6,11,nil,{{'ÀYÅñ'},18,30,10}},
{'safe',{'öÜIypä~Ñ„'},{'û÷Ñ„ HÀHıpBåCfZwğ'},'lock',120,12,3,3,nil,{{'ö'},22,40,14}},{'night',{'ùX^MÉñ× XÌU'},{'Ğ¯ÿAÁCATõHûĞ§üGZiKQZé.'},'load',180,24,2.4,19,nil,{{'ı'},18,30,12}},
}local function bC(bj)for H,B in ipairs(bc)do if B[1]==bj then return B end end end
function k.pay(h,B)return y(2,C((aW.meanWeeklyWage(m.Cities()[h])or 20)/5*B[7]))end
function k.offers(h)local Z,cz,aG={},{},a.current()for d=1,12 do
local s=aj(h*37+d,981+A(),#bc);local B=bc[s];local t=B[9]
local bF=#Z==3
if not cz[s]and(not t or t[1]<=t[2]and aG>=t[1]and aG<=t[2]or t[1]>t[2]and(aG>=t[1]or aG<=t[2]))and(B[10]~=nil)==bF then cz[s]=true;Z[#Z+1]=B;if#Z==4 then break end end
end
if#Z<4 then for H,B in ipairs(bc)do if B[10]and aj(h+A(),985,4)==1 then Z[#Z+1]=B;break end end end
return Z
end
function k.take(bj)local c,h,B=a.person,m.S(a.hero),bC(bj)if not h or not B then return false end
if f.day==A()then a.err=b('ú[MJ@ñÃeHØBÙñÍUh.');return false end
if c.energy<B[6]+6 then a.err=b('ùCPÍYFDHöSÊ.');return false end
if ap.cur and not ap.cur.stars then a.screen='hands';return false end
if not aA.spend(B[5])then return false end
return x.tx(function()f.day=A();c.energy=c.energy-B[6];c.satiety=y(0,c.satiety-5)
local ab=W.craftLevel(c,B[8])>=45 and 3 or W.craftLevel(c,B[8])>=15 and 2 or 1
return ap.gig(B[4],{id=bj,c=h,lv=ab,dark=B[10]and 1 or nil,back='gigs'})end)end
k.ENDS,k.NAMES={},{}x.mods.street.wire()function k.title(e)local B=bC(e.gig.id);return B and z(B[2])or k.NAMES[e.gig.id]and z(k.NAMES[e.gig.id])or nil end
function k.done(e,S)local P,c=e.gig,a.person
if k.ENDS[P.id]then return k.ENDS[P.id](e,S,P)or''end
local B=bC(P.id);if not B then return''end
f.n=f.n+1
local j=C(k.pay(P.c,B)*({0.25,0.75,1,1.35})[S+1]*(G.has('deft')and 1.25 or 1))if e.quit then j=0 end
c.cash=c.cash+j
local u=j>0 and b('ØP*A')..a.dollars(j)..'. 'or b('ùCoP*H')local ao=({0,1,2,3})[S+1];if ao>0 then W.gainCraft(c,B[8],ao);u=u..W.craftName(B[8])..' +'..ao..'. 'end
if S==3 then c.mood=M(100,(c.mood or 60)+6);if not B[10]then a.Politics.addFame(P.c,2);u=u..b('úRrZpÚH')end end
if B[10]then
local I=B[10];a.Street.name(1)local dc=G.caught(P.c,I[2]+(S==0 and 14 or S==3 and-8 or 0))if G.hit(dc)then a.EduLaw.openCase(P.c,z(I[1]),I[3],I[4],4);a.Politics.addFame(P.c,-6);u=u..b('öF ìÁ èDZHĞ‘Í.')else u=u..b('ùÈOàEfÅ.')end
end
a.log(b('ÀYJ@T'),z(B[2])..(j>0 and': '..a.dollars(j)or'')..'.')return u
end
function k.leave(P)a.screen=P.back or(m.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cF={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'I× M]'},truth={' Á'},pipes={''}}
local function aC()local h=m.S(a.hero);local v=h and m.Cities()[h]if not v or v.ghost then a.screen='map';return end
a.header(b('ÀYJ@ä'),m.title(v)..b(' jÙñeVïT~e'))local i=a.wrap(f.day==A()and b('ùBàYRd@J@LHØBMÊKUÖCä.')or b('Ğ§w CJVGw ÛCoPÚHú[J@BÃe.'),72,444,22,2)+8
for H,B in ipairs(k.offers(h))do
a.card(8,i,464,114,function()k.take(B[1])end)a.bold(20,i+8,z(B[2]),330,20);a.bold(352,i+8,b(' ')..a.dollars(C(k.pay(h,B)*1.35)),112,19)a.wrapAt(z(B[3]),20,i+36,436,21,2)local o=B[5]/60;a.text(20,i+88,(o%1==0 and L(o)or L(o)..(a.ru and',5'or'.5'))..b('  jYFDI-')..B[6]..' Â· '..z(cF[B[4]])..(B[10]and b(' Â· õ: ')..G.caught(h,B[10][2])..'%'or''),440,16)
i=i+119
end
a.btn(8,622,464,56,b('÷×X^J@'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function a2()local e=ap.cur;if e and e.gig and not e.stars and A()>=(e.day or 0)+1 then e.quit=1;ap.finish(0,b('öwRGAÅEJL*ÙIÓ.'));ap.cur=nil end end
local function as(c,bO)local h=m.S(a.hero);local v=h and m.Cities()[h]if not c.alive or not v or v.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and c.cash<6 and c.health>15 then
local j=y(5,C((aW.meanWeeklyWage(v)or 20)*(0.3+G.s(1)*0.02)))
c.cash=c.cash+j;c.energy=y(10,c.energy-12)if A()>=(f.poor or 0)then f.poor=A()+28;a.log(b('ÀÁÿ'),b('ş= fİLÙHßÉLAhdB')..a.dollars(j)..b('é=ÅõHùB PVG[dV.'))end
end
if c.cash<12 and c.health<45 and A()>=(f.bed or 0)then
f.bed=A()+35;c.illness=y(0,(c.illness or 0)-2);W.heal(c,22)a.log(b('Ğ‘ÛOøB^sÄ'),b('÷ÙsA@QAhéÊPÕõ LPHĞ›èKäÚ+ ADFİõ.'))
end
end
x.reg('gigs',{week_end=as,reset=function()f={day=-1,n=0}end,day_step=a2,extra=function()return f end,setExtra=function(n)f={day=-1,n=0};for d,D in pairs(n or{})do f[d]=D end end,deal_cards=function(ai)local h=m.S(a.hero);if h and not m.Cities()[h].ghost then ai[#ai+1]={b('ÀYJ@ä&Ùñ[àY'),a.go('gigs')}end end,
screens={gigs=aC},})
end
do
local a=x.V
local L,M,y,C,O=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local b,aj=a.L,a.roll
local m,W,N,aA,G=a.World,a.Hero,a.Scene,a.Week,a.Odds
local q=N.dice
local function z(D)return b(D[1],D[2])end
local function A()return a.elapsed or 0 end
local k={}a.Ring=k
local f
local function aB()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
f=aB()function k.get()return f end
local X={{{'Ğ‘'},{'ÀNPäG^AHĞ¦eKDÜ.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'ıZÁGoPGzÄCJ*HĞ¦eK*Ä.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘AÃML'},{'Ğ‘× J* A×RJèHÀPKFGBóõ MÔø.'},{1.1,1,0.9},1,1.3,3},
}k.KIND=X
local bw={{{'÷eKÃT'},{'AGËOñfS'}},{{'À ÷'},{'ÊKÁGÈMÁKM Éä'}},{{'À Ğ '},{'B=EWõKCuAJX'}},
{{'Ğ“ Ğ¢'},{'WSGM+qÈSÍÎÜ'}},{{'ĞœQOtĞ–NU'},{' [uBGBfS'}},{{'ĞœPFrĞ¯p'},{'TèVïÎC['}},
{{'ıø Ğ“'},{']hVïëGÈLødM+ XYÚ'}},{{'Ğœ Ğ“'},{'òs w Vá'}},{{'Ğ§wíĞ–Q×Ä~Ğœ'},{'ËJ YíJGèÓ'}},
}local b8={{{'Ğ‘DÜ~Î'},{'÷*Ä~Î'},{'Ğ—ÿ'},{'Ğ£'}},{{'Ğ—'},{'Ğ‘'},{'Ğ£'},{'ö'}}}local cM={{'MLáRòÁ [UT'},{'@YKELEXo'},{'ML AAÕ WZ'},{'MThVïA@iK[hAÉä'}}
local function bR(l)return l.k==2 and b8[2]or b8[1]end
function k.foe(Y)local j=M(9,f.r[Y]+1);return j,bw[j],2+j*1.05+(Y==3 and 0.5 or 0)end
function k.prize(h,Y)local j=k.foe(Y);local ds=a.Civic.meanWeeklyWage(m.Cities()[h])or 20;return y(3,C(ds/5*(0.8+j*0.45)*X[Y][6]*(0.8+G.s(5)*0.04)))end
function k.can(Y)local c,h=a.person,m.S(a.hero);local v=h and m.Cities()[h]if not v or v.ghost then return false,b('şJïÊIfrw.')end
if v.class<X[Y][4]then return false,b('Ğ BÃÑ+ êCV.')end
if A()-f.last<5 then return false,b('÷AÿÁ fÔHş=~E&').. 5-(A()-f.last)..'.'end
if c.inj then return false,b('÷ J~fÖDÚ.')end
if c.health<45 then return false,b('öJ qóATèÍWZ&]^eC45.')end
if c.energy<35 then return false,b('ùîÒ@^d35 YFD.')end
return true
end
function k.start(Y,a9)local U,t=k.can(Y);local c,h=a.person,m.S(a.hero)if not U then a.err=t;return false end
a9=a9 or 0
if c.cash<a9 then a.err=b('ùCPÍ[Dç.');return false end
if not aA.spend(120)then return false end
return x.tx(function()local j,aU,bQ=k.foe(Y)local cU=W.craftLevel(c,24)c.cash=c.cash-a9;c.energy=c.energy-22;f.last=A()f.f={k=Y,c=h,n=j,lv=bQ,st=a9,pay=k.prize(h,Y),rd=1,ex=1,hp=60+G.s(2)*5+G.s(1)*2,br=50+G.s(2)*6,ehp=C(60+bQ*7),ebr=C(50+bQ*6),pt=0,ept=0,cr=cU,
say=z(aU[1])..b(': ')..z(aU[2])..'.'}f.f.mh,f.f.mb,f.f.meh,f.f.meb=f.f.hp,f.f.br,f.f.ehp,f.f.ebr
k.think();a.screen='fight';return true
end)end
function k.think()local l=f.f
local dq=l.ebr<25
l.m=dq and({3,3,1,4})[q(4)]or({1,1,2,2,2,3,4,l.ehp<l.meh*0.4 and 3 or 1})[q(8)]
l.tl=q(100)<=O(44+G.s(6)*5+(G.has('eye')and 12 or 0)-l.n*2,40,96)and l.m or q(4)end
local cI={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local b2={7,13,-9,5}function k.act(t)local l,c=f.f,a.person
if not l or l.over then return false end
return x.tx(function()local g=X[l.k][3]local d=cI[t][l.m]local r,w=d[1],d[2]if t==4 and G.has('duck')and l.m~=4 then w=w*0.4;r=r+0.15 end
local am=(G.s(1)*g[1]+G.s(3)*g[3]+G.s(2)*0.3*g[2])*0.95+l.cr/14+3
local bI=l.lv*2.15+4
if l.br<15 then am=am*0.6 end;if l.ebr<15 then bI=bI*0.6 end
if G.has('fist')then am=am*1.25 end
r,w=C(r*am*(80+q(40))/100),C(w*bI*(80+q(40))/100*(1-(G.s(3)-5)*0.03))l.ehp,l.hp=y(0,l.ehp-r),y(0,l.hp-w);l.pt,l.ept=l.pt+r,l.ept+w
l.br=O(l.br-b2[t],0,l.mb);l.ebr=O(l.ebr-b2[l.m],0,l.meb)local c5=a.lower(z(bR(l)[l.m]))l.say=b('ö: ')..a.lower(z(bR(l)[t]))..b('. ú: ')..c5..'. '..(r>0 and w>0 and b('şİLÙIu&wq')..r..b(',  ')..w..'.'or r>0 and b('À! Ğ• -')..r..'.'or w>0 and b('ÀFD*&-')..w..'.'or b('ÀÔñæÍóÕIe.'))
if l.ehp<=0 then return k.over(true,true)elseif l.hp<=0 then return k.over(false,true)end
l.ex=l.ex+1
if l.ex>5 then l.ex=1;l.rd=l.rd+1;l.br=M(l.mb,l.br+18+G.s(2)*2);l.ebr=M(l.meb,l.ebr+24);l.hp=M(l.mh,l.hp+G.s(2))if l.rd>3 then return k.over(l.pt>l.ept,false)end
l.say=l.say..b(' Ğ“. Ğ  ')..l.rd..'.'end
k.think();return true
end)end
function k.yield()if not f.f or f.f.over then return false end;return x.tx(function()return k.over(false,false)end)end
function k.over(aK,bM)local l,c=f.f,a.person
local u
l.over,l.win=true,aK
a.Politics.addFame(l.c,l.k<3 and(aK and 3 or 1)or 0)W.gainCraft(c,24,aK and 3 or 1);G.grow(l.k==2 and 1 or 3,8);G.grow(2,6);G.xp(aK and 8+l.n*4 or 5)local bJ=C((1-l.hp/l.mh)*26*X[l.k][5]*(G.has('nine')and 0.7 or 1))c.health=y(6,c.health-bJ)
if aK then
f.w=f.w+1;f.r[l.k]=M(9,f.r[l.k]+1);local j=l.pay+l.st*2;c.cash=c.cash+j;f.won=f.won+j
c.mood=M(100,(c.mood or 60)+12)u=(bM and b('úíKASÍÌH')or b('÷^MRqÉçH'))..b('ö ')..a.dollars(j)..'.'
if l.n==9 and not f.ch[l.k]then f.ch[l.k]=true;if a.Past then a.Past.add((l.k==3 and b('ÀNÖéML DJÄ&')or b('Ğ§wíDJÄ&'))..a.lower(z(X[l.k][1]))..'.',true)end;u=u..b(' ö !')end
else
f.l=f.l+1;if f.r[l.k]>0 and q(2)==1 then f.r[l.k]=f.r[l.k]-1 end
local j=l.k<3 and C(l.pay*0.3)or 0;c.cash=c.cash+j
u=(bM and b('À@WtTLïÔGwRdLH')or b('÷^M îõ ÉçH'))..(j>0 and b('Ğ—BQİI')..a.dollars(j)..'.'or'')
if bM and q(100)<=20+l.n*3+(l.k==3 and 20 or 0)-(G.has('nine')and 15 or 0)and a.Body then local t=a.Body.hurt(c,({'ribs','head','arm'})[q(3)],b('Ğ‘~oy*ïJGw Î.'));if t then u=u..' '..t end end
end
if bJ>0 then u=u..b(' Ğ— -')..bJ..'.'end
if l.k==3 then
if a.Street then a.Street.name(aK and 2 or 1)end
if G.hit(L(G.caught(l.c,8)/2))then a.EduLaw.openCase(l.c,b('ùoyÄC'),C(20+l.pay),8,5);u=u..b(' úÌh! ö òÆLGÍ.')end
end
a.log(z(X[l.k][1]),z(bw[l.n][1])..': '..(aK and b('')or b(''))..'.')l.say=u
return true
end
N.add({ring_fix={t={'ÀsOCòs w'},x={'Ğ§QZt=KF~AîAeÓHûöã@qdIE] JHöK{n}HĞ•ôfGIRÙÊeğ'},o={
{{'ö  '},function(c,r)c.cash=c.cash+r.m;f.l=f.l+1;f.last=A();for d=1,3 do f.r[d]=y(0,f.r[d]-1)end;a.Politics.addFame(m.S(a.hero),-6);c.mood=y(0,(c.mood or 60)-12);return b('ödLAJÏHĞœLñ[LÁCoÌLGíD* [hrÚ.')end},
{{'ú'},function(c)a.Politics.addFame(m.S(a.hero),4);if G.hit(G.prey()/3)then c.health=y(8,c.health-16);return b('öRÙÊeChRDV*AFÁHĞ—PEÃ@RdMs*.')end;return b('úíML ÓAAMD* [h.')end},
{{'öÚIeAAMsS'},function(c,r)if G.hit((G.fight(38)))then c.cash=c.cash+r.m*2;f.w=f.w+1;f.last=A();if a.Street then a.Street.get().vend=A()+4+q(8)end;return b('ödMs*AAôhHùõ M XAå-ÈWEWL.')end;c.health=y(8,c.health-18);f.l=f.l+1;f.last=A();return b('örM*AzUGAÑÈu=Cà.')end}}}})
local function as(c)if not c.alive or a.noEvents or N.q[1]or f.w<3 or A()-f.last>40 or not m.S(a.hero)then return end
if q(9)==1 then local j=15+f.w*4;N.push('ring_fix',{n=a.dollars(j),m=j})end
end
local cE={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bi={}local function c0(n,i,I,aH,aO,cs)local a={ink=function(r,w,g,o)cs(r,w,g,o,1)end,cut=function(r,w,g,o)cs(r,w,g,o,0)end}local K=aH==4 and-16 or aH==2 and 10 or aH==3 and-4 or 0
local T=cE[aH]local function ad(bP,bs,cf,di,cl)
local bX={}local function ci(p)if cl==1 then a.ink(p[1],i+p[3],p[2],p[4])else a.cut(p[1],i+p[3],p[2],p[4])end end
local cn,cu={},{}for d=1,#bP do
local p=bP[d];local r,w={},{};cn[d],cu[d]=r,w
for j=0,8 do
local v=j/8;local bE=p[2]+(p[5]-p[2])*v;local a7=p[3]+(p[6]-p[3])*v+di;local av=p[1]+(p[4]-p[1])*v
if a7>0 then
for E=y(bs,bs+2*L((bE-a7-bs)/2)),M(cf,L(bE+a7)),2 do
local o=E-bE;local g=a7*a7-o*o
if g>0 then g=g^0.5;if not r[E]or av-g<r[E]then r[E]=av-g end;if not w[E]or av+g>w[E]then w[E]=av+g end end
end
end
end
end
x.V.pause(12)for E=bs,cf,2 do
local u={}
for d=1,#bP do local r=cn[d][E];if r then
local j=#u+1;while j>1 and u[j-1][1]>r do u[j]=u[j-1];j=j-1 end
u[j]={r,cu[d][E]}end end
local j,s=1,0
while j<=#u do
local r,w=u[j][1],u[j][2]while u[j+1]and u[j+1][1]<=w do j=j+1;w=y(w,u[j][2])end
j=j+1
local ac,g=C(I>0 and n+r or n-w),y(1,C(w-r))
s=s+1
if cl<3 then
local p=bX[s]if p and p[3]+p[4]==E and math.abs(p[1]-ac)<=1 and math.abs(p[2]-g)<=2 and p[4]<8 then p[4]=p[4]+2
else if p then ci(p)end;bX[s]={ac,g,E,2}end
elseif E%6==0 then local J=y(2,C(g*0.42));a.ink(I>0 and ac or ac+g-J,i+E,J,1)end
end
end
for H,p in pairs(bX)do ci(p)end
end
local a5={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,K*0.5,30,15},{K*0.5,30,15,K,6,18},{K-8,2,9,K+12,2,9},{K+2,-6,8,K*1.2+6,-20,7},{K*1.3+7,-32,15,K*1.3+11,-22,10},{K*1.3+21,-27,3,K*1.3+24,-24,3}}
local bf={{T[7]+K,T[8],9,T[9]+K-4,T[10],7},{T[9]+K,T[10],11,T[9]+K+4,T[10],11}}local aY={{T[1]+K,T[2],10,T[3]+K,T[4],7},{T[3]+K,T[4],7,T[5],T[6],6},{T[5],T[6],12,T[5]+5,T[6],11}}if aO then
ad(bf,-20,30,2,2);ad(bf,-20,30,0,1)ad(a5,-50,144,2,2);ad(a5,-50,144,0,1)
ad(aY,-36,32,3,2);ad(aY,-36,32,0,1)for d=0,5 do a.cut(n+(K*0.6-14+d)*I-(I<0 and 10 or 0),i+12+d*5,10,1)end
a.cut(n-16,i+48,32,3);a.cut(n+14*I-1,i+54,3,18);for d=0,3 do a.cut(n+17*I-(I<0 and 6 or 0),i+74+d*5,6,1)end
a.cut(n+C(K*1.3+15)*I-2,i-32,4,2)
for d=0,3 do a.cut(C(n+(T[5]+2)*I)-4,C(i+T[6]-7+d*2),7-d,1)end
else
ad(bf,-20,30,2,1);ad(bf,-20,30,0,2)ad(a5,-50,144,2,1);ad(a5,-50,144,0,2);ad(a5,-14,138,-1,3)a.ink(n-15,i+50,30,22)a.ink(n+C(K*1.3+15)*I-2,i-33,4,3)
local cm=n+C(K*1.3+4)*I;for d=0,11 do local g=L((225-(14-d*2)^2)^0.5);local J=d<4 and g*2-d*2 or 12-d;a.ink(I>0 and cm+2-g or cm-2+g-J,i-46+d*2,J,2)end
ad(aY,-36,32,2,1);ad(aY,-36,32,0,2);ad(aY,-36,32,-1,3)end
end
local function ce(n,i,I,aH,aO)
local aw=aH+(aO and 10 or 0)+(I>0 and 100 or 0)local c=bi[aw]if not c then
c={};local j=0
c0(n,i,I,aH,aO,function(r,w,g,o,e)c[j+1],c[j+2],c[j+3],c[j+4],c[j+5]=r,w,g,o,e;j=j+5 end)bi[aw]=c
end
if a.dry then return end
for d=1,#c,5 do if c[d+4]==1 then a.ink(c[d],c[d+1],c[d+2],c[d+3])else a.cut(c[d],c[d+1],c[d+2],c[d+3])end end
end
local function c_()local l=f.f
if not l then a.screen='ring';return end
local aU=bw[l.n]a.header(z(X[l.k][1]),l.over and(l.win and b('')or b(''))or b(' ')..l.rd..b('  3 jPñ')..l.ex..b('  5'))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,z(aU[1]),224,18)local function bg(n,i,D,t,bF)a.box(n,i,220,14);local j=C(216*D/y(1,t));if bF then a.ink(n+2,i+2,j,10)else for p=0,j-2,4 do a.ink(n+2+p,i+2,2,10)end end end
bg(16,90,l.hp,l.mh,true);bg(244,90,l.ehp,l.meh,true);bg(16,108,l.br,l.mb);bg(244,108,l.ebr,l.meb)
a.text(16,124,b(' ')..l.hp..b(' Â·  ')..l.br,220,15);a.text(244,124,b(' ')..l.ehp..b(' Â·  ')..l.ebr,224,15)for E=0,11 do for d=0,7 do local o=E<7 and(49-(E*2-6)^2)or 0;local g=E<7 and(o>0 and o^0.5 or 2)or 8+(E-7)*4;local p=E+d%3*2;if p<13 then a.ink(40+d*57-g,158+p*2,g*2,2)end end end
if l.k~=2 then for d=0,2 do a.ink(12,196+d*34,456,3)end;a.ink(12,186,8,206);a.ink(460,186,8,206)end
a.ink(8,392,464,4);for d=0,22 do a.line(10+d*20,410,26+d*20,398)end
ce(162,248,1,l.pose or 3,true);ce(318,248,-1,l.over and 3 or l.tl,false)if a.dry then return end
if l.over then
a.wrap(l.say,424,444,27,6)a.btn(8,610,464,70,b('Ğ£  '),function()x.tx(function()f.f=nil end);a.screen='ring'end);a.backFn=function()x.tx(function()f.f=nil end);a.screen='ring'end;return
end
local i=a.wrap(l.say,416,444,22,3)
a.bold(16,486,b('÷òOt')..z(cM[l.tl])..'.',448,18)for d,j in ipairs(bR(l))do a.btn(8+(d-1)%2*236,514+L((d-1)/2)*60,228,54,z(j),function()l.pose=d;k.act(d)end)end
a.btn(8,638,464,48,b('÷'),k.yield)a.bottom(function()a.err=b('Ğ˜ iBÖYKMC.')end)
end
local function aC()if f.f then a.screen='fight';return end
if next(bi)then bi={}end
local h=m.S(a.hero);local v=h and m.Cities()[h]if not v or v.ghost then a.screen='map';return end
a.header(b('Ğ‘'),b(' ')..f.w..b(' jMJO~')..f.l..(f.won>0 and b(' Â·  ')..a.dollars(f.won)or''))
a.text(16,68,b('÷ ')..G.s(1)..b(' Â·RUÔÏDI')..G.s(2)..b(' jZyDI')..G.s(3)..b(' Â·  ')..W.craftLevel(a.person,24),448,17)local i=94
for d,p in ipairs(X)do
local j,aU,ab=k.foe(d);local U,t=k.can(d)
a.card(8,i,464,172);a.Face.who(14,i+8,0.72,{name='foe'..j..d,cid=1,fem=false,age=22+j*2,craftId=3})a.bold(104,i+8,z(p[1])..(f.ch[d]and b(' Â·  ')or b(' jDeI')..j..b('  9')),360,19)a.wrapAt(z(p[2]),104,i+34,356,19,2)
a.text(104,i+76,z(aU[1])..b(', ÿ ')..C(ab)..b(' Â·  ')..a.dollars(k.prize(h,d)),360,16)if U then
a.btn(14,i+106,222,58,b('ö'),function()k.start(d,0)end)local cx=y(2,L(M(a.person.cash,k.prize(h,d)*2)))
if a.person.cash>=2 then a.btn(244,i+106,222,58,b('÷EDy~')..a.dollars(cx),function()k.start(d,cx)end)end
else a.wrapAt(t,20,i+112,436,22,2)end
i=i+180
end
a.text(16,i+4,b('ÀEXo XK*Ä~ÎHĞ£h.'),448,15)
a.bottom(a.back)end
x.reg('ring',{reset=function()f=aB()end,week_end=as,extra=function()return f end,setExtra=function(n)f=aB();for d,D in pairs(n or{})do f[d]=D end;for d=1,3 do f.r[d]=f.r[d]or 0 end end,deal_cards=function(ai)local h=m.S(a.hero);if h and not m.Cities()[h].ghost then ai[#ai+1]={b('Ğ‘GpBAAÃML'),a.go('ring')}end end,
screens={ring=aC,fight=c_},})
end
do
local a=x.V
local L,M,y,C,O=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local b,aj=a.L,a.roll
local m,aW,W,N,aM,aX,az,aA,af=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local q=N.dice
local function z(D)return b(D[1],D[2])end
local function A()return a.elapsed or 0 end
local function ag(h)return m.title(m.Cities()[h])end
local function ar(c,db,dp)c.mood=O((c.mood or 60)+db,0,100);c.stress=O((c.stress or 0)+dp,0,100)end
local function ax(h,j)if a.Politics then a.Politics.addFame(h,j)end end
local R
local function bB()return{hits={},plan=nil,met={}}end
R=bB()local at={}a.Doom=at
function at.hits()return R.hits end
local function aI(ck,U,E)local bp,p={[ck]=0},{ck};local d=1
while p[d]do local s=p[d];d=d+1
if U(s)then return s end
if bp[s]<(E or 1)then for I=1,6 do local B=m.near(s,I);if B and not bp[B]then bp[B]=bp[s]+1;p[#p+1]=B end end end
end
end
local X={tsunami={{'Ğ¦'},{'÷XLBpCGAVAMLAuJIÜHÀ@+ ÒóÕÙIÖCÜHù=EêB{c} ÛCV.'},150,0.55,45,function(o)return aI(o,function(s)return m.W(s)==0 end)end},
quake={{'Ğ—'},{'÷]tçH÷XLBoeQBMÎGM+ oWLHö êC{c} İLIDÚITÎ^V^DX.'},130,0.62,40,function(o)return aI(o,function(s)return m.T(s)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“JG[@põRY*AÑçGËÕÌHù ê+ {c} V~eIUGAr=BÁKN~=.'},170,0.5,35,function(o)return aI(o,function(s)return m.T(s)==3 end)end},
storm={{'Ğ£'},{'öVNã ÜArêB{c} A* RãÙs= MGMAEMç.'},60,0.85,25,function()return true end},blaze={{'öQä~M'},{'ØpQÙI[ÌCHı qêB{c} DLEÏCeGBÉd~DKTtÊ.'},100,0.75,30,function(H,v)return v.class>=2 end},
dam={{'ÀFÜÃ@Ä'},{'À@[ÖCêB{c} fÖNLBÊÄHöYBìBUõ AoJBİGdAòÖCÑë.'},110,0.7,35,function(o)return aI(o,function(s)return m.W(s)and m.W(s)~=0 or m.T(s)==2 end)end},
stone={{'Ğœ'},{'ö MeIX ê+ {c} DLEBWøHúÒLE[ÜUÕõ ÿHÀFÑ„ÊpBsKEàEJ.'},80,0.8,20,function(o)return aj(o,771,4)==1 end},
}local cJ={'tsunami','quake','volcano','storm','blaze','dam','stone'}at.KIND=X
local function cv(c,j)if c.energy<j+4 then a.err=b('ù .');return false end;c.energy=c.energy-j;return true end
local cK={{{'öëäÇõ~ oLZ (30ã*)'},function(c,cg)
if not cv(c,30)then return false end
local j=1+q(4);ax(cg.cid,14);ar(c,12,8);W.gainCraft(c,12,3)if af then af.add(b('Ğ‘sBÃêC')..ag(cg.cid)..b('HĞ˜-M oLZRRëÿ*Aõ&')..j..'.')end
a.err=b('öRëÿ*Aõ&')..j..b('HúãË*GXÜKôDW.')end},{{'÷ÇÏÁ uF'},function(c)R.keep=A();ar(c,-6,4);a.err=b('öR=ôwYG@BA-ÈÓZ.')end},
{{'Ğ£A êBreøÓ'},function(c)c.satiety=y(10,(c.satiety or 50)-15);ar(c,-8,6);a.err=b('ş]BM[QàHöNSC[TGçB.')end},
}for d,I in pairs(X)do aX.KINDS[d]={weeks=4,care=-1,econ=-4,t=I[1],x=I[2],e={'Ğ“êéÉX [UEÊø&MZ[æO~oÜëGÕdÉäGBøedAõA.'},o=cK}end
function at.strike(Y,h)local I,v,c=X[Y],m.Cities()[h],a.person
if not I or not v or v.ghost then return false end
local a3=m.S(a.hero)==h and not(a.jailed and a.jailed())for s=#aM.mods,1,-1 do local t=aM.mods[s];if t.cid==h and t.ruin then table.remove(aM.mods,s)end end
R.hits[h]={k=Y,d=A(),y=a.year,n=v.live or v.pop}aM.mods[#aM.mods+1]={cid=h,clean=-5,care=-5,safe=-3,econ=-26,left=I[3],total=I[3],ruin=1}v.basePop=v.basePop or v.pop;v.live=y(40,L((v.live or v.pop)*I[4]));v.pop=v.live;v.children,v.seniors=nil,nil
local bm=az.ownedHome[h];local bk
if bm then bm.cond=y(1,(bm.cond or 5)-3-q(4));bm.tenant=false;bk=b('ö  Á.')end
for H,l in ipairs(a.Biz.firms)do if l.cid==h then l.cond=y(1,l.cond-4);l.stock=L(l.stock/3);l.idle=2;bk=b('öCÅEMDJL.')end end
for H,e in ipairs(a.Know.contacts)do if e.cid==h then e.trust=O((e.trust or 20)+(a3 and 8 or 0),0,100)end end
aX.spawn(Y,h)a.layerKey=nil
if bk then a.log(b('À'),ag(h)..': '..bk)end
if a3 then
if az.lease and az.lease.cid==h and q(2)==1 then az.lease=nil;az.syncHousing()end
local dn=a.Goods and a.Goods.has('safe')and 8 or 0
if q(100)<=I[5]-dn then c.health=y(4,c.health-14-q(16));a.Body.hurt(c,({'ribs','arm','leg','head'})[q(4)],z(I[1])..'.')end
if c.alive and q(100)<=2 then a.Body.die('luck',z(I[1])..b('HĞ“ê DF*AzAV.'));return true end
if af then af.add(z(I[1])..': '..ag(h)..b('HödôÓ.'),true)end
end
return true
end
function at.text(h)local o=R.hits[h]if not o or af.ruinLevel(h)<=0 then return nil end
return z(X[o.k][1])..', '..o.y,N.say(X[o.k][2],{c=h})..b(' şEsdÊI*A')..a.num(o.n)..b(' .')
end
local dh=af.ruinText
function af.ruinText(h)local r,w=at.text(h);if r then return r,w end;return dh(h)end
N.add({dm_omen={thing=true,t={'÷uAYÚ'},x={'Ğ“ê {c}GJ=CFH÷uAWBYKE]GBOAyäHÀø =KEJ=EH÷ëiA@KAuJõK.'},o={
{{'÷ÚÇeAAÿAMÖ'},function(c)R.keep=A();ar(c,0,6);return b('÷ÙsAÆHúãË*GÒôAàEN.')end},
{{'Ğ£Ç[=Åõ'},{stress=-2},{'Ğ‘*VdzI[ÏLGFBzI[THĞ ÇDF.'}},{{'ÀssŞJ'},function(c)if q(10)<=c.stats[5]then R.warn=true;ax(m.S(a.hero)or 1,8);return b('öRLAA@ÜôMLHùBáä~è.')end;return b('÷VIoÆL&û÷uäHÀiÈtsOõğ')end}}},
dm_come={t={'Ğ“êG@]EV'},x={'ödSLAu Ñ+GÒÃVCfEoH{c}&ÔøBXXVáGB+Z q=Á VHĞ£ WYøBNsHûödMÇ*A@V?ü'},o={
{{'ßJIoLdj25ã*'},function(c)if not cv(c,25)then return false end;local e=m.S(a.hero);ax(e,10);ar(c,10,0);for H,t in ipairs(aM.mods)do if t.cid==e and t.ruin then t.left=y(1,t.left-6)end end;return b('ıRNq@ÜÌIøQ^ÔøHÀY =~XôÖÊqûúÜåğ')end},
{{'úÇeA[ j$20'},{cash=-20,fame=12,mood=10,honor=3},{'Ğ¥ JLABèHöÓ åCLAç.'}},{{'Ğ˜PGÈİLÙI× '},function(c)local j=6+q(24);c.cash=c.cash+j;ar(c,-14,10);if a.Street then local u=a.Street.get();u.rep=M(100,u.rep+2)end;if q(4)==1 then a.EduLaw.openCase(m.S(a.hero),b('ĞœÁ'),60,30,3);return b('ù ')..a.dollars(j)..b('HÀ@+RrXÁ PÉ.')end;return b('ù ')..a.dollars(j)..b('éVy~y*.')end},
{{'ÀFDEËAEÔøÓ'},{mood=-8},{'ùBDeCQ+&ûĞœdqÁHıõ Ó ğ'}}}},})local dg=az.onHexEnter
function az.onHexEnter(o)dg(o)
local e=m.S(o);local p=e and R.hits[e]if p and af.ruinLevel(e)>25 and R.met[e]~=p.d and p.d<A()then R.met[e]=p.d;if N.push('dm_come',{c=e})then R.door=true end end
end
function at.door()if R.door then R.door=nil;return N.q[1]~=nil end end
local function cX(c)
local K=R.plan
if K then
if A()<K.d then return end
R.plan=nil
if K.c==m.S(a.hero)and R.warn then R.warn=nil;ax(K.c,15)end
local cR=c.cash
at.strike(K.k,K.c)if c.alive and K.c==m.S(a.hero)and not(R.keep and A()-R.keep<15)then local j=M(L(cR*0.2),150);if j>0 then c.cash=c.cash-j;a.log(b('À'),b('ÀY oL+ İLÙI')..a.dollars(j))end end
return
end
if A()<60 or q(64)>1 or aX.pending then return end
local aN=m.Cities()local h=q(7)==1 and m.S(a.hero)or q(#aN)local v=aN[h]if v.ghost or af.ruinLevel(h)>0 then return end
local U={}for H,d in ipairs(cJ)do if X[d][6](v.cells[1],v)then U[#U+1]=d end end
if#U==0 then return end
R.plan={k=U[q(#U)],c=h,d=A()+7+q(7)}if h==m.S(a.hero)and q(3)>1 then N.push('dm_omen',{c=h})end
end
local F={list={},next=90}local k={}a.Great=k
local _={rail={{'Ğ–Q×X^]'},90,{'M×BEÓE]Î'},1840},
road={{'Ğ‘Û^]'},70,{'Ù&ÇDæCA'},1900},dam={{'À@[rÑFDø'},110,{'J@BAÍRàEJ'},1890},
light={{'Ğœ'},40,{'×Ä~Nà ApZ'},0},mast={{'Ğ '},60,{'ÌBJUSïL'},1922},air={{'ĞÑ'},100,{'ÓWÁéÛ~'},1925},
stat={{'Ğœ'},35,{'pİIAì×CrÑ„@JÓ'},0},park={{'ØMsO'},45,{'DR AX'},1880},star={{'ú'},55,{'ÁÄGWdAÄCU'},0},
}local by={'rail','road','dam','light','mast','air','stat','park','star'}k.WORK=_
local cG={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function k.mast()for H,g in ipairs(F.list)do if g.k=='mast'and g.e then return true end end end
local function be(h,d)for H,g in ipairs(F.list)do if g.c==h and(not d or g.k==d)then return g end end end
k.of=be
local function bY(h,d)local o=m.cityHex(h)if d=='rail'or d=='road'then return o end
local cy={};for H,g in ipairs(F.list)do cy[g.h]=true end
local function c4(s)if m.S(s)or m.W(s)~=nil or cy[s]then return false end;for I=1,6 do local B=m.near(s,I);if B and m.road(s,B)then return false end end;return true end
local cD={light=function(s)return aI(s,function(B)return m.W(B)==0 end)end,star=function(s)return m.T(s)>=2 end,dam=function(s)return m.T(s)>=2 or aI(s,function(B)return m.W(B)end)end,park=function(s)return m.B(s)==1 or m.T(s)==3 end,air=function(s)return m.T(s)==1 end}
return aI(o,function(s)return c4(s)and(not cD[d]or cD[d](s))end,2)end
local function bn(h,d)return m.roadPath(m.cityHex(h),d=='rail'and function(s)local e=m.S(s);return e and e~=h and m.Cities()[e].station end or function(s)local e=m.S(s);return e and e~=h and m.Cities()[e].class>=M(3,m.Cities()[h].class+1)end)end
function k.fits(h,d)local v,g=m.Cities()[h],_[d]if v.ghost or a.year<g[4]or be(h,d)then return false end
if d=='rail'then return not v.station and bn(h,d)~=nil end
if d=='air'then return not v.air and v.class>=2 and bY(h,d)~=nil end
if d=='road'then return bn(h,d)~=nil end
return bY(h,d)~=nil
end
local function bl(g)return _[g.k][2]end
function k.start(h,d,am)local g={k=d,c=h,h=bY(h,d),p=0,y=a.year,me=0,st=0,my=am or nil}F.list[#F.list+1]=g;a.layerKey=nil
a.log(b('öQT^DFT'),z(_[d][1])..': '..ag(h)..b('Hß@dXLÆ.'))
aX.news=z(_[d][1])..': '..ag(h)return g
end
local function cd(g)local v=m.Cities()[g.c]if g.k=='rail'then local p=bn(g.c,'rail');if g.r then p=g.r elseif p then g.r=p end;if p then m.layRail(p)end
elseif g.k=='air'then v.air,v.futureAir=true,nil
elseif g.k=='road'and not g.r then g.r=bn(g.c,'road');if g.r then m.paveRoad(g.r,4)end end
end
function k.name(g)return z(_[g.k][1])..(g.nm and' Â«'..g.nm..'Â»'or'')end
local function aa(g)g.e=a.year;cd(g)if g.me>=25 then g.nm=a.person.name;ax(g.c,25);ar(a.person,20,-15);if af then af.add(b('şİFU&')..z(_[g.k][1])..', '..ag(g.c)..b('HùBSChC.'))end end
a.log(b('öQT^DFT'),k.name(g)..', '..ag(g.c)..b('&@ÜåHĞ¢òIÊI')..z(_[g.k][3])..'.')aX.news=k.name(g)..': '..ag(g.c);a.layerKey=nil;aW.refresh()if m.S(a.hero)==g.c then N.push('gw_open',{n=z(_[g.k][1]),c=g.c})end
end
local function a6(g,j)g.p=g.p+j;if g.p>=bl(g)and not g.e then aa(g)end end
function k.give(g,j)local c=a.person
if c.cash<j then a.err=b('ùCPÍ=.');return false end
return x.tx(function()c.cash=c.cash-j;g.me=g.me+L(j/8);ax(g.c,y(1,L(j/25)));a.err=b('şeAôÃVHöroÆLAÃOqÎSQ.');a6(g,j/8);return true end)
end
function k.work(g)local c=a.person
if m.S(a.hero)~=g.c then a.err=b('÷FñÃêC')..ag(g.c)..'.';return false end
if g.day==A()then a.err=b('÷[îC@J@X.');return false end
if c.energy<30 then a.err=b('ùîÒ30 YFD.');return false end
if not aA.spend(300)then return false end
return x.tx(function()g.day=A();c.energy=c.energy-26;local aq=6+m.Cities()[g.c].class;c.cash=c.cash+aq;g.me=g.me+1;W.gainCraft(c,4,1)a.err=b('÷  : +')..a.dollars(aq)..'. '..z(({{'ödM*ADEXøÇä~AYRÕÔ&M OãL Á.'},{'ÀFJ XiZLãWøCzEMÆ.'},{'÷ ÊZRÒÙsO~êHúíÍQÁ.'}})[q(3)])
a6(g,1.5);if q(5)==1 then N.push('gw_'..({'find','risk','song'})[q(3)],{c=g.c,n=z(_[g.k][1])})end
return true
end)end
k.COST=150
function k.propose(h,d)local c=a.person
local c9=a.Politics and a.Politics.mayorCid==h
if#F.list>0 then for H,g in ipairs(F.list)do if g.c==h and not g.e then a.err=b('Ğ“ê îCDFSHşCQäCDFAJqífMV.');return false end end end
if not c9 and a.Politics and a.Politics.getFame(h)<25 then a.err=b('öRõGyBKP&Õ[zUDI25.');return false end
if c.cash<k.COST then a.err=b('ÀFKAòÖRU&')..a.dollars(k.COST)..'.';return false end
return x.tx(function()c.cash=c.cash-k.COST;local g=k.start(h,d,true);g.me=15;a6(g,12);ax(h,8);a.err=b('Ğ§NÁ ìÔHÀNÖ~Wto*AÖ.');return true end)end
local function cV()for H,g in ipairs(F.list)do if g.c==m.S(a.hero)and not g.e then return g end end end
local function aV(j)return function()local g=cV();if g then a6(g,j)end end end
N.add({gw_open={t={'ú'},x={'úzGeåTGæI[]tÕH{n}&@ZHùOødfæGeqòàÜByo.'},o={
{{'Ğ‘IÃò+ '},{mood=12,fame=3},{'ùBuÿ~Ñ„@JÑ„Ad+ ryHıqXõKèÿ.'}},{{'ÀiAUõGyBOy'},{mood=10,stress=-14},{'÷]ãTL&ûĞ¯ åCõõGyBğ'}}}},
gw_find={t={'ÀY Ñ„Îe+'},x={'ıZ MãHöÕAÔX^øG~áBVGA[DS.'},o={{{'úÇÃ'},function(c)aV(-3)();ax(m.S(a.hero)or 1,8);ar(c,10,0);return b('÷FñDLB[=ÅõHÀøBDKM D+GÊôMËS.')end},{{'ÀFÇhÉ'},{cash=35,honor=-3},{'ĞhãDÕ AÁ DæCuU.'}},{{'Ğ—ÓFÇuJUG[èD'},function()aV(4)();return b('÷ åE^AYU~hiHÀEVe UÓ D[MÁ.')end}}},
gw_risk={t={'÷FtpS'},x={'ÀFJ V&ÒVItJOçGÊôfPGMñVãPSá.'},o={{{'Ğ–PGÛEX'},function()aV(1)();return b('Ğ‘VãP*áHÀFJ åGÒM+ İ.')end},{{'Ğ£VItJOç'},function(c)if q(2)==1 then aV(10)();return b('úÙHödÿÁ WEuY*AåKW.')end;aV(-12)();c.health=y(5,c.health-10);return b('Ğ£W ÙQ UõHĞ¥]GÈUõ.')end}}},
gw_song={t={'ús [Ê'},x={'÷]tQZtK[LCAsKHıå-ÈoQGAJíİU*ïMP.'},o={
{{'À'},function(c)ar(c,12,-12);aV(2)();return b('ÀÙCusBJ@BBÃë.')end},{{'ßTÇEêRO'},{fame=4,mood=6},{'÷LAAMTLALøw&ûĞRí~+ğ'}}}},
})local ca={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local cb={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local b3={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cN={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function k.sign(d,n,i,aJ)for H,p in ipairs(ca[d]or b3)do aJ(n,i,p)end
for H,p in ipairs(cb[d]or cb.crane)do a.ink(n+p[1],i+p[2],p[3],p[4])end
end
function k.busy(s)for H,g in ipairs(F.list)do if g.h==s then return true end end end
local function dj(n,i,p)for d=1,#p-3,2 do a.line(n+p[d],i+p[d+1],n+p[d+2],i+p[d+3])end end
function k.mark(s,n,i,aJ)for H,g in ipairs(F.list)do if g.h==s then
local u=not g.e and b3 or ca[g.k]if u then
local aD,aE=0,0
if g.k=='rail'or g.k=='road'then aD,aE=-30,12 else a.cut(n-24,i-20,48,38)end
k.sign(not g.e and'crane'or g.k,n+aD,i+aE,aJ)end
end end
local e=m.S(s)if e and af.ruinLevel(e)>10 then
for H,p in ipairs(cN)do aJ(n,i,p)end
a.cut(n+4,i-14,13,15);aJ(n,i,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aJ(n,i,{6,2,15,-9});aJ(n,i,{8,-8,14,2})end
end
function k.note(s)for H,g in ipairs(F.list)do if g.h==s and not m.S(s)then return k.name(g)..', '..ag(g.c)..'. '..(g.e and b('úÜÈÃ')..g.e..b('. şÁ: ')..z(_[g.k][3])or b('÷FTG@ZE[')..M(99,L(g.p/bl(g)*100))..'%')..'.'end end
end
local function as(c)if not a.noEvents and c.alive then cX(c)end
for H,g in ipairs(F.list)do if not g.e then a6(g,(0.5+m.Cities()[g.c].class*0.22)*(af.ruinLevel(g.c)>30 and 0.3 or 1))end end
if a.noEvents or A()<F.next then return end
F.next=A()+420+q(420)
local bV=0;for H,g in ipairs(F.list)do if not g.e then bV=bV+1 end end
if bV>=3 or#F.list>=24 then return end
for H=1,12 do
local h=q(5)<=2 and m.S(a.hero)or q(#m.Cities());local d=by[q(#by)]if k.fits(h,d)and not(be(h)and not be(h).e)then k.start(h,d);return end
end
end
local function cT(v)for H,g in ipairs(F.list)do if g.c==v.id then
local P=g.e and cG[g.k]or{econ=7}v.econMod=(v.econMod or 0)+P.econ
for H,n in ipairs({'clean','care','safe'})do if P[n]and v.d[n]then v.d[n]=O(v.d[n]+P[n],1,10)end end
end end
end
local function aC()
local h,c=m.S(a.hero),a.person
if h and m.Cities()[h].ghost then h=nil end
a.header(b('öQäCDFä'),b('åGÈİÁï[T'))for d,g in ipairs({'dam','light','crane','mast','star','stat','park'})do k.sign(g,42+(d-1)*66,122,dj)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜KADÚ'),b('À')})if k.sel and F.list[k.sel]then
local g=F.list[k.sel]a.bold(16,212,k.name(g),448,22);a.text(16,242,ag(g.c)..(g.e and b(' j@ÜÈÃ')..g.e or b(' jXPEÃ')..g.y),448,18)
a.bar(272,b('Ğ“'),g.e and 100 or M(99,L(g.p/bl(g)*100)),100)local i=a.wrap(b('şÁ: ')..z(_[g.k][3])..b('. ö  ')..g.me..(g.me>=25 and b('HĞ˜^Í[S.')or b('  25Gud^MLE[S.')),306,444,26)+10
if not g.e then
a.btn(8,i,464,60,b('úJ@Çeqj5 '),function()k.work(g)end)a.btn(8,i+68,228,60,b('ş $25'),function()k.give(g,25)end);a.btn(244,i+68,228,60,b('ş $100'),function()k.give(g,100)end)
end
a.btn(8,i+136,464,60,b('ÀTÇ[T'),function()a.sel,a.center,a.layerKey=g.h,g.h,nil;a.screen='map'end)a.bottom(function()k.sel=nil end);return
end
if a.filter==1 then
if#F.list==0 then a.wrap(b('ÀñOÈOàEQyEfDFSHßéY-BBëyCNÁïDJXGBÒsŞÓ+.'),220,444,26)end
local r,w=a.pager(620,#F.list,6)for d=r,w do local g=F.list[#F.list+1-d];local i=208+(d-r)*67
a.card(8,i,464,61,function()k.sel=#F.list+1-d end)a.bold(20,i+7,k.name(g),440,19);a.text(20,i+34,ag(g.c)..' Â· '..(g.e and b(' ')..g.e or b('@ZE[')..M(99,L(g.p/bl(g)*100))..'%'),440,17)end
elseif not h then a.wrap(b('ÀsÌÇXEêGBàEÊIV.'),220,444,26)else
local i=a.wrap(ag(h)..b('HÀFKAòÖRUrDK$150GLCê DFKÓ Y-iHĞ‘DæGÊôMP.'),210,444,24)+6
k.c=k.c and k.c.d==A()and k.c.i==h and k.c.n==#F.list and k.c or(function()local ay={};for H,d in ipairs(by)do if k.fits(h,d)then ay[#ay+1]=d end end;return{d=A(),i=h,n=#F.list,l=ay}end)()for H,d in ipairs(k.c.l)do if i<650 then a.btn(8,i,464,44,z(_[d][1]),function()
a.confirm(z(_[d][1])..'?',b('Ğ“êqÑÈÎD&')..z(_[d][3])..b('HĞ¦[hàEZB')..a.dollars(k.COST)..'.',function()if k.propose(h,d)then k.sel=#F.list end end,b('À'))end);i=i+49 end end
end
a.bottom(a.back)end
x.reg('great',{reset=function()R=bB();F={list={},next=90};k.sel,k.c=nil,nil end,week_end=as,city_mod=cT,extra=function()return{q=R,g=F}end,setExtra=function(n)R=bB();for d,D in pairs(n.q or{})do R[d]=D end
F=n.g or{list={},next=A()+90};F.list=F.list or{};k.sel,k.c=nil,nil
if#m.Cities()>0 then for H,g in ipairs(F.list)do if g.e then cd(g)end end end
end,deal_cards=function(ai)ai[#ai+1]={b('öQäCDFADJÄ'),function()k.sel=nil;a.open('great',1)end}end,screens={great=aC},})
end
do
local a=x.V
local L,M,y,C,O=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local b=a.L
local m,W,N=a.World,a.Hero,a.Scene
local q=N.dice
local function z(D)return b(D[1],D[2])end
local bv={{'Ğ£ ÙUBANøBAW^F.'},
{'ĞœÁ fMSá:éæO FOø XY*AÑŠsuÄ.'},{'Ğ‘XíråAæO^@OAYGBOñV.'},
{'şeI[öeNCÔ=CÁ Y.'},{'ĞœWOé=ÛEJ pCMóUDA÷Wø.'},{'Ğ­Ñ„QB^V+RGw &Q×EJVá.'},
{'÷NøCæVAXYSáéWZ.'},{'ö+PdİõKMÁKçT.'},{'Ğ£ JÑ„BDÛECÄ MÏZGÛEqQZT&w.'},
{'ö]dXõKÔøBõ~AMKudYÓ.'},{'ĞœpäCÖÜREfNPïBÌGudfIÉ KÉ.'},
{'şNÃ[Ğ—wCÛGw ÁéX~Ğ“L.'},{'÷Ó^]TR[ÃDiA*IeCè&ØG1896 Y.'},
{'úÑ„pä~OóSÍDCòAøZ.'},{'ıPB*BÔCtMÁq[Ğ›ÕGw tMDFCJdĞ¥.'},
{'÷AM*ÆIMCoL&1826 Y ËÃ1823-.'},{'ıNÕõ quQA[MñJGw @ÜLç.'},
{'ÀNÖ~VÑ„p MD*AÃĞ›fÃ1868 YHúí Z ApLá.'},{'úPALøÃyLdMAf@ÔŞKQZÊä.'},
{'Ğ¨QIÍÜAWEKJRãç.'},{'úÒuÌEsO JFRÊK@Aå.'},{'Ğ“pèRYBMF~oNoÍDæCWYUHÀwGMKE M.'},
{'Ğœss-dsKEXøÇèZée.'},{'Ğ‘AËõKsqÌT.'},{'Ğ§QZtIÖCFGwRF.'},
{'Ğ¨PÄ RÒÛGw P+ZRR~öQeU.'},{'ö ĞDJÔA^YXRQBÏeÕõ Jøõ ËÃDJZ ÑHĞ­qDÔ.'},
{'ÀoT^^XLBæOïÿÁREw^MDFä.'},{'ıAËYKEfCVAO.'},{'Ğ£ SAáAZGC[.'},
{'Ğ—W@EzIÃpyRYGÒuÇàE]Gw ÒDS.'},{'Ğ‘qÒÌÇMMÌGÒæpRàEXøÇJ.'},
{'ıSdMõGAÊAEw= eõáGTtY.'},{'Ğ¢YñòhÍAäÚGA@Ü~yÙ.'},{'ö ĞëCzIY JUEøV:RRYCUEQo.'},
{'Ğ›Oø ÍoNÇOCÛCÅÑ„X.'},{'À-ÔAûoPü AûÛüãZ-FDeOä&Ki.'},{'÷PíàCY:éFURfídÌL.'},
{'ĞœJAzI[ PNTGFCĞë.'},{'Ğ£ NÁdNzqÒoIÎCF.'},{'Ğ ZCÑ„ÌEFÚïN.'},
{'ÀNÖéCFíXÆLBeÿ[ÃĞ¯MOAáqÍXo.'},{'Ğ›[LVïKĞ—wôMA[VCVBÃY.'},
{'Ø KÏMXO^*=Gw TT.'},}local cO={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
{1844,'ĞœĞ¾Ñ€Ğ·Ğµ Ğ¿ĞµÑ€ĞµĞ´Ğ°Ğ» Ğ¿Ğ¾ Ğ¿Ñ€Ğ¾Ğ²Ğ¾Ğ´Ñƒ Ğ¿ĞµÑ€Ğ²ÑƒÑ Ñ‚ĞµĞ»ĞµĞ³Ñ€Ğ°Ğ¼Ğ¼Ñƒ Ğ¼ĞµĞ¶Ğ´Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°Ğ¼Ğ¸.','Morse sent the first telegram between two cities.'},{1846,'Ğ’Ñ€Ğ°Ñ‡Ğ¸ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑÑ‹Ğ¿Ğ¸Ğ»Ğ¸ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ ÑÑ„Ğ¸Ñ€Ğ¾Ğ¼ Ğ¿ĞµÑ€ĞµĞ´ Ğ¾Ğ¿ĞµÑ€Ğ°Ñ†Ğ¸ĞµĞ¹.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'Ğ’ Ğ›Ğ¾Ğ½Ğ´Ğ¾Ğ½Ğµ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¶ĞµĞ»ĞµĞ·Ğ½ÑƒÑ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ñƒ Ğ¿Ğ¾Ğ´ Ğ·ĞµĞ¼Ğ»Ñ‘Ğ¹.','London opened a railway under the ground.'},{1869,'ĞœĞµĞ½Ğ´ĞµĞ»ĞµĞµĞ² Ñ€Ğ°Ğ·Ğ»Ğ¾Ğ¶Ğ¸Ğ» ÑĞ»ĞµĞ¼ĞµĞ½Ñ‚Ñ‹ Ğ¿Ğ¾ Ñ‚Ğ°Ğ±Ğ»Ğ¸Ñ†Ğµ Ğ¸ Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ» Ğ¿ÑƒÑÑ‚Ñ‹Ğµ Ğ¼ĞµÑÑ‚Ğ°. Ğ˜Ñ… Ğ·Ğ°Ğ¿Ğ¾Ğ»Ğ½ÑÑ‚.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Ğ‘ĞµĞ»Ğ» Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ» Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½.','Bell patented the telephone.'},{1879,'Ğ­Ğ´Ğ¸ÑĞ¾Ğ½ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ» Ğ»Ğ°Ğ¼Ğ¿Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€Ğ°Ñ Ğ³Ğ¾Ñ€Ğ¸Ñ‚ Ğ½Ğ¾Ñ‡ÑŒ Ğ½Ğ°Ğ¿Ñ€Ğ¾Ğ»Ñ‘Ñ‚.','Edison showed a lamp that burns all night.'},{1885,'ĞŸĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿Ñ€Ğ¸Ğ²Ğ¸Ğ» Ñ‡ĞµĞ»Ğ¾Ğ²ĞµĞºĞ° Ğ¾Ñ‚ Ğ±ĞµÑˆĞµĞ½ÑÑ‚Ğ²Ğ°.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Ğ‘ĞµĞ½Ñ† Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ» Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚ Ğ½Ğ° ĞºĞ¾Ğ»ÑÑĞºÑƒ Ğ±ĞµĞ· Ğ»Ğ¾ÑˆĞ°Ğ´Ğ¸.','Benz patented a carriage without a horse.'},{1895,'Ğ ĞµĞ½Ñ‚Ğ³ĞµĞ½ ÑƒĞ²Ğ¸Ğ´ĞµĞ» ĞºĞ¾ÑÑ‚Ğ¸ ÑĞºĞ²Ğ¾Ğ·ÑŒ ĞºĞ¾Ğ¶Ñƒ. Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ›ÑĞ¼ÑŒĞµÑ€ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ ĞºĞ¸Ğ½Ğ¾.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Ğ’Ñ€ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ĞĞ¾Ğ±ĞµĞ»ĞµĞ²ÑĞºĞ¸Ğµ Ğ¿Ñ€ĞµĞ¼Ğ¸Ğ¸.','The first Nobel Prizes were awarded.'},{1903,'Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ Ğ°Ğ¹Ñ‚ Ğ¿Ñ€Ğ¾Ğ»ĞµÑ‚ĞµĞ»Ğ¸ Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ ÑĞµĞºÑƒĞ½Ğ´.','The Wright brothers flew for twelve seconds.'},{1911,'ĞĞ¼ÑƒĞ½Ğ´ÑĞµĞ½ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ Ğ®Ğ¶Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ»ÑÑĞ°.','Amundsen reached the South Pole.'},
{1912,'Â«Ğ¢Ğ¸Ñ‚Ğ°Ğ½Ğ¸ĞºÂ» Ğ½Ğµ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ ĞÑŒÑ-Ğ™Ğ¾Ñ€ĞºĞ°.','The Titanic never reached New York.'},{1922,'Ğ˜Ğ½ÑÑƒĞ»Ğ¸Ğ½ ÑĞ¿Ğ°Ñ Ğ¿ĞµÑ€Ğ²Ğ¾Ğ³Ğ¾ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ğ´Ğ¸Ğ°Ğ±ĞµÑ‚Ğ¾Ğ¼.','Insulin saved the first patient with diabetes.'},{1927,'Ğ›Ğ¸Ğ½Ğ´Ğ±ĞµÑ€Ğ³ Ğ¿ĞµÑ€ĞµĞ»ĞµÑ‚ĞµĞ» Ğ¾ĞºĞµĞ°Ğ½ Ğ¾Ğ´Ğ¸Ğ½. ĞšĞ¸Ğ½Ğ¾ Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ»Ğ¾.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Ğ¤Ğ»ĞµĞ¼Ğ¸Ğ½Ğ³ Ğ·Ğ°Ğ±Ñ‹Ğ» Ğ²Ñ‹Ğ¼Ñ‹Ñ‚ÑŒ Ğ¿Ğ¾ÑÑƒĞ´Ñƒ Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ» Ğ¿ĞµĞ½Ğ¸Ñ†Ğ¸Ğ»Ğ»Ğ¸Ğ½.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'ĞĞ°ÑˆĞ»Ğ¸ ĞŸĞ»ÑƒÑ‚Ğ¾Ğ½. Ğ˜Ğ¼Ñ Ğ¿Ñ€ĞµĞ´Ğ»Ğ¾Ğ¶Ğ¸Ğ»Ğ° ÑˆĞºĞ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğ°.','Pluto was found. A schoolgirl suggested the name.'},{1937,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¼Ğ¾ÑÑ‚ Ğ—Ğ¾Ğ»Ğ¾Ñ‚Ñ‹Ğµ Ğ’Ğ¾Ñ€Ğ¾Ñ‚Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ²ÑˆĞ¸Ñ… Ğ½Ğ° Ğ½Ñ‘Ğ¼ ÑĞ¿Ğ°ÑĞ°Ğ»Ğ° ÑĞµÑ‚ĞºĞ°.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'Ğ’ Ğ’ĞµĞ½Ğ³Ñ€Ğ¸Ğ¸ Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ»Ğ¸ ÑˆĞ°Ñ€Ğ¸ĞºĞ¾Ğ²ÑƒÑ Ñ€ÑƒÑ‡ĞºÑƒ.','The ballpoint pen was patented in Hungary.'},{1947,'Ğ˜Ğ·Ğ¾Ğ±Ñ€ĞµĞ»Ğ¸ Ñ‚Ñ€Ğ°Ğ½Ğ·Ğ¸ÑÑ‚Ğ¾Ñ€. ĞĞ½ Ğ¼ĞµĞ½ÑŒÑˆĞµ ÑĞ¿Ğ¸Ñ‡ĞºĞ¸.','The transistor was invented. It is smaller than a match.'},{1953,'Ğ›ÑĞ´Ğ¸ Ğ¿Ğ¾Ğ´Ğ½ÑĞ»Ğ¸ÑÑŒ Ğ½Ğ° Ğ­Ğ²ĞµÑ€ĞµÑÑ‚ Ğ¸ Ğ¿Ñ€Ğ¾Ñ‡Ğ»Ğ¸, ĞºĞ°Ğº ÑĞ²Ñ‘Ñ€Ğ½ÑƒÑ‚Ğ° Ğ¼Ğ¾Ğ»ĞµĞºÑƒĞ»Ğ° Ğ¶Ğ¸Ğ·Ğ½Ğ¸.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'ĞŸĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ¿ÑƒÑ‚Ğ½Ğ¸Ğº Ğ¿Ğ¸Ñ‰Ğ¸Ñ‚ Ğ½Ğ°Ğ´ Ğ³Ğ¾Ğ»Ğ¾Ğ²Ğ¾Ğ¹. Ğ•Ğ³Ğ¾ ÑĞ»Ñ‹ÑˆĞ½Ğ¾ Ğ¿Ğ¾ Ñ€Ğ°Ğ´Ğ¸Ğ¾.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Ğ“Ğ°Ğ³Ğ°Ñ€Ğ¸Ğ½ Ğ¾Ğ±Ğ»ĞµÑ‚ĞµĞ» Ğ—ĞµĞ¼Ğ»Ñ Ğ·Ğ° 108 Ğ¼Ğ¸Ğ½ÑƒÑ‚.','Gagarin went round the Earth in 108 minutes.'},{1967,'Ğ’ ĞšĞµĞ¹Ğ¿Ñ‚Ğ°ÑƒĞ½Ğµ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿ĞµÑ€ĞµÑĞ°Ğ´Ğ¸Ğ»Ğ¸ ÑĞµÑ€Ğ´Ñ†Ğµ.','The first heart transplant was done in Cape Town.'},
{1969,'Ğ§ĞµĞ»Ğ¾Ğ²ĞµĞº Ğ½Ğ°ÑÑ‚ÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ›ÑƒĞ½Ñƒ. Ğ¡Ğ»ĞµĞ´Ñ‹ Ğ¾ÑÑ‚Ğ°Ğ½ÑƒÑ‚ÑÑ Ğ½Ğ° Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ¾Ğ½Ñ‹ Ğ»ĞµÑ‚.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'ĞŸĞ¾ ÑĞµÑ‚Ğ¸ Ğ¾Ñ‚Ğ¿Ñ€Ğ°Ğ²Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ğ¾Ğµ ÑĞ»ĞµĞºÑ‚Ñ€Ğ¾Ğ½Ğ½Ğ¾Ğµ Ğ¿Ğ¸ÑÑŒĞ¼Ğ¾. Ğ¢ĞµĞºÑÑ‚ ĞµĞ³Ğ¾ Ğ·Ğ°Ğ±Ñ‹Ğ»Ğ¸.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Ğ¡Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ Ğ·Ğ²Ğ¾Ğ½Ğ¾Ğº Ñ Ğ¼Ğ¾Ğ±Ğ¸Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğ°. ĞŸĞ¾Ğ·Ğ²Ğ¾Ğ½Ğ¸Ğ»Ğ¸ ĞºĞ¾Ğ½ĞºÑƒÑ€ĞµĞ½Ñ‚Ñƒ.','The first mobile phone call was made. It was to a rival.'},{1980,'ĞÑĞ¿Ñ‹ Ğ½Ğ° Ğ—ĞµĞ¼Ğ»Ğµ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½ĞµÑ‚: Ğ¾Ğ±ÑŠÑĞ²Ğ¸Ğ»Ğ¸ Ğ²Ñ€Ğ°Ñ‡Ğ¸ Ğ²ÑĞµĞ³Ğ¾ Ğ¼Ğ¸Ñ€Ğ°.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'ĞšĞ¾Ğ¼ĞµÑ‚Ğ° Ğ“Ğ°Ğ»Ğ»ĞµÑ Ğ²ĞµÑ€Ğ½ÑƒĞ»Ğ°ÑÑŒ, ĞºĞ°Ğº Ğ¾Ğ±ĞµÑ‰Ğ°Ğ»Ğ°.','Halley\'s comet came back as promised.'},{1989,'Ğ¡Ñ‚ĞµĞ½Ğ° Ğ² Ğ‘ĞµÑ€Ğ»Ğ¸Ğ½Ğµ Ğ¿Ğ°Ğ»Ğ° Ğ·Ğ° Ğ¾Ğ´Ğ½Ñƒ Ğ½Ğ¾Ñ‡ÑŒ.','The wall in Berlin fell in one night.'},{1990,'ĞĞ° Ğ¾Ñ€Ğ±Ğ¸Ñ‚Ñƒ Ğ²Ñ‹Ğ²ĞµĞ»Ğ¸ Ñ‚ĞµĞ»ĞµÑĞºĞ¾Ğ¿ Â«Ğ¥Ğ°Ğ±Ğ±Ğ»Â». ĞĞ½ Ğ±Ğ»Ğ¸Ğ·Ğ¾Ñ€ÑƒĞº, ĞµĞ¼Ñƒ ÑĞ´ĞµĞ»Ğ°ÑÑ‚ Ğ¾Ñ‡ĞºĞ¸.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ°Ğ¹Ñ‚. ĞĞ° Ğ½Ñ‘Ğ¼ Ğ½Ğ°Ğ¿Ğ¸ÑĞ°Ğ½Ğ¾, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°ĞºĞ¾Ğµ ÑĞ°Ğ¹Ñ‚.','The first website opened. It explains what a website is.'},{1997,'ĞšĞ¾Ğ¼Ğ¿ÑŒÑÑ‚ĞµÑ€ Ğ¾Ğ±Ñ‹Ğ³Ñ€Ğ°Ğ» Ñ‡ĞµĞ¼Ğ¿Ğ¸Ğ¾Ğ½Ğ° Ğ¼Ğ¸Ñ€Ğ° Ğ¿Ğ¾ ÑˆĞ°Ñ…Ğ¼Ğ°Ñ‚Ğ°Ğ¼.','A computer beat the world chess champion.'},{2001,'ĞĞ°Ñ‡Ğ°Ğ»Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ ÑĞ½Ñ†Ğ¸ĞºĞ»Ğ¾Ğ¿ĞµĞ´Ğ¸Ñ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ²ÑĞµ.','An encyclopedia that everybody writes has started.'},
{2004,'Ğ”Ğ²Ğ° Ğ¼Ğ°Ñ€ÑĞ¾Ñ…Ğ¾Ğ´Ğ° Ñ€Ğ°ÑÑÑ‡Ğ¸Ñ‚Ğ°Ğ½Ñ‹ Ğ½Ğ° Ğ´ĞµĞ²ÑĞ½Ğ¾ÑÑ‚Ğ¾ Ğ´Ğ½ĞµĞ¹. ĞĞ´Ğ¸Ğ½ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°ĞµÑ‚ Ñ‡ĞµÑ‚Ñ‹Ñ€Ğ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ğ»ĞµÑ‚.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'ĞĞ°ÑˆĞ»Ğ¸ Ñ‡Ğ°ÑÑ‚Ğ¸Ñ†Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¸ÑĞºĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ¿Ğ¾Ğ»Ğ²ĞµĞºĞ°.','A particle sought for almost half a century was found.'},
{2015,'Ğ“Ñ€Ğ°Ğ²Ğ¸Ñ‚Ğ°Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğµ Ğ²Ğ¾Ğ»Ğ½Ñ‹ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑĞ»Ñ‹ÑˆĞ°Ğ»Ğ¸: Ğ´Ğ²Ğµ Ñ‡Ñ‘Ñ€Ğ½Ñ‹Ğµ Ğ´Ñ‹Ñ€Ñ‹ ÑÑ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ»Ğ¸ÑÑŒ Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ°Ñ€Ğ´ Ğ»ĞµÑ‚ Ğ½Ğ°Ğ·Ğ°Ğ´.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'ĞŸĞ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº Ñ‡Ñ‘Ñ€Ğ½Ğ¾Ğ¹ Ğ´Ñ‹Ñ€Ñ‹. ĞŸĞ¾Ñ…Ğ¾Ğ¶Ğµ Ğ½Ğ° Ğ±ÑƒĞ±Ğ»Ğ¸Ğº.','The first picture of a black hole was shown. It looks like a bagel.'},
}local Q={n=0}local k={}a.Facts=k
local function df()local ay,a_,a8,aN={},nil,nil,0
for d,v in ipairs(m.Cities())do if not v.ghost then ay[#ay+1]=d;aN=aN+v.pop;if not a_ or v.pop>m.Cities()[a_].pop then a_=d end;if not a8 or v.pop<m.Cities()[a8].pop then a8=d end end end
local function bS(d)return m.title(m.Cities()[d])end
local p=q(6)if p==1 then return b('÷ÓCÛCzE[T&')..bS(a_)..', '..a.num(m.Cities()[a_].pop)..b(' .')end
if p==2 then return bS(a8)..b('&ÊIKàE')..a.num(m.Cities()[a8].pop)..b(' QZGACXõG^ÑÈuT.')end
if p==3 then local j=m.country(a.hero);local e=0;for H,d in ipairs(j.ids)do if a.Prison.has(d)then e=e+1 end end;return b('Ğ¢õwRR~DJ=&')..e..b('HúDLÄCêB@JõKÙîÁÄ Î.')end
if p==4 then return b('öEÁ Ñ+ CK')..a.num(aN)..b(' QZHödYí O.')end
local r=ay[q(#ay)];local v=m.Cities()[r]if p==5 and v.now>0 then return bS(r)..b('ãÌSáRKw&')..a.lower(m.product(v,1))..'.'end
local j=0;for H in pairs(a.Doom.hits())do j=j+1 end
return j>0 and b('Ğ“êZGò Ûõ sq[h~ÓÚ&')..j..'.'or b('÷ëiAZpÚ&ÓCóÄCìVdKÃVGÒ[sõÿ~e.')
end
function k.take()Q.n=Q.n%#bv+1;return Q.n%4==0 and df()or z(bv[(Q.n*17+(a.seed or 1))%#bv+1])end
function k.line()local g=L((a.elapsed or 0)/7);if Q.w~=g or not Q.s then Q.w,Q.s=g,k.take()end;return Q.s end
local f={{{'À'},{'ù×X+ø [TCXÍDJU&û{n}ü Ğ˜ã@SGMó*AôÖ.'},true,
{{'ßTÇÏÁ'},{mood=8,fame=1},{'úíoÆL [V.'}},{{'ÀÙMŞ[$2'},{cash=-2,mood=4},{'ÀôÃÔ@çHúí J.'}}},
{{'Ğ§ '},{'Ğ£FRRôÃì~HöF MÔ&fhHö ÉCoÆT&ûöNOGíìÖğ'},nil,
{{'ö'},{mood=8,fame=2},{'Ğ¥ñóÕBhRHúíåCìÖ.'}},{{'ú'},{mood=2,stress=3},{'úíJÜhVáGyBV.'}}},
{{'Ğ¦tËL'},{'ÀEÌU~ÔøCËQAXHúíİU*ïqU~ADGMñfÖ=ôç.'},nil,
{{'ıŞwRpõ j$1'},{cash=-1,mood=12},{'úíM* uKh [HÀEMO.'}},{{'Ğ˜AEÅÓ'},{stress=-2},{'÷íÁ EÅÓéqCD]Õ.'}}},
{{'Ğ‘'},{'ö TXCTGÃCTë:R êGzGMÆIûÊIE]ğ'},nil,{{'ùAÑÈz'},{mood=12,energy=-10,stress=-8},{'÷TTG [æçGOyHĞ‘E].'}},{{'ıÇM z+'},function(c)if q(3)==1 then c.cash=c.cash+22;return b('Ğ–zñA$22HĞ˜ ÿÁ Y[Të.')end;c.energy=y(0,c.energy-14);return b('Ğ§NA@QArhOw.')end}},
{{'ıK[M'},{'ıKÁ [hCÆEAfYSHÀDN ZpS&ûúãpÉVHĞ—XSGfXE@JÚğ'},nil,
{{'ÀZNŞ@'},{mood=7,stress=-6},{'Ğ§N× =ÅõRdôJGÈf@J*.'}},{{'úJŞQàJqj$2'},{cash=-2,mood=3},{'ıKÁ [QàJÑ„D.'}}},
{{'Ğ›'},{'ùBÿAÉKJHĞ“ÌÄ~ì&Ï~Hö]~ì&Bá.'},nil,{{'Ğ‘*ÍB$2'},function(c)if c.cash<2 then a.err=b('ù $2.');return false end;c.cash=c.cash-2;local E=q(10);if E==1 then c.cash=c.cash+45;return b('öRJôeG$45HĞ“AM@QAruàOw.')elseif E<5 then c.rations=(c.rations or 0)+3;return b('Ğ“HúíDL w^usÓAAW ÜOw.')end;return b('ÀDHĞ“IMÕ.')end},{{'ÀFDE@V'},{mood=5},{'ö]~ìRJ QZG@p~îCÖJ òÖ.'}}},
{{'ùU~XDFÿ'},{'ö BèBUAå-ÈXDJhÍFIÃD+ +CXËHúíAåKCGAT~J Ió=.'},nil,
{{'ÀYAtÕ'},{mood=10,energy=-6},{'Ğ¢Ó OyGÒÌBÿÁ L.'}},{{'÷ÇAÕ'},{energy=12,stress=-10},{'Ğ£FRdËÕÆIÃåLUD.'}}},
{{'Ğ§d[='},{'Ğ‘eÄCèdË*AiXøPHĞ“ê æ*ãSÇÑåKèrMÎ+.'},nil,{{'À@JŞàE['},{energy=15},{'Ğ›~èrBÊø.'}},{{'À@JŞàE[Ëç'},{mood=12,stress=-6},{'öCôA]LÆHØBÅõKGÈf.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤@JÑ„ ËKMDÚI+ rî~wÁ&^FUEÁë.'},nil,{{'ö'},{mood=9,fame=1},{'ıåqìLHùBu]&ûGTVáGÀÁğ'}},{{'ú'},{stress=-1},{'özEhrMD*ADHúRQ C.'}}},
{{'şÑI[P'},{'÷ëiREpCÁKòOñRÊÄHşÙñDSGY QG[ÌC=.'},nil,
{{'÷zIJ'},function(c)if q(12)<=c.stats[4]then c.mood=O((c.mood or 60)+12,0,100);return b('öRJÔGfFÕÃÌõH÷ëitML ÉçRÓ Aø.')end;c.mood=O((c.mood or 60)+5,0,100);return b('ĞœPHûÀiYSCÙeõGeødVÚğ')end},{{'ÀpŞø'},{mood=6},{'÷ëitoSL ÑÈBY.'}}},
{{'Ğ§wYí[ÏL'},{'ùÙ*ÿRÉ*RÓ wYíALHöÕA]tÖ òP.'},nil,{{'ú=DAÃDW XY'},{mood=5,fame=2},{'Ğ¢Ó îCV~Y K]tJÖ.'}},{{'ÀFÇ[Ü'},{cash=11,stress=2},{'Ğ˜ ç* YUÉä~AfpZLá.'}}},
{{'÷=Ä~QZ'},{'ùõREpC*A=ZñR~HĞ¨ñ[hHĞ˜ òI.'},'winter',{{'À]Pá'},{mood=10},{'ıRÊfíMÅGÒNLá.'}},{{'À+eÚïT'},{mood=6,health=1},{'Ğ•  .'}}},
{{'Ğ—'},{'ĞDG=EVáHùBÜCîCKÙsGAOÈfZiKGÈoL.'},'august',{{'ØÇ='},function(c)local j=q(12);c.cash=c.cash+j;return b('Ğ£FéDF LÈXÙI')..a.dollars(j)..'.'end},{{'ØÇMy'},{stress=-20,mood=8},{'÷ÙIJqAEJ.'}}},
}for d,I in ipairs(f)do N.add({['fc_'..d]={thing=true,t=I[1],x=I[2],o={I[4],I[5]}}})end
local function as(c)if not c.alive then return end
if a.noEvents or N.q[1]or not m.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Q.next or 20)or a.Trip and a.Trip.away()then return end
Q.next=(a.elapsed or 0)+28+q(30)Q.seen=Q.seen or{}for H=1,8 do
local d=q(#f);local g=f[d][3];local t=a.current()if not Q.seen[d]and(g~='winter'or(t==12 or t<=2)and a.heat(a.hero)<=2)and(g~='august'or t==8)then
local j=0;Q.seen[d]=true;for H in pairs(Q.seen)do j=j+1 end;if j>=#f-2 then Q.seen={[d]=true}end
N.push('fc_'..d,{n=g==true and k.take()or nil});return
end
end
end
local function a2()if Q.y==a.year then return end
if not Q.y then Q.y=a.year;return end
if a.current()<3 then return end
Q.y=a.year
for H,i in ipairs(cO)do if i[1]==a.year then a.log(b('Ğœ'),b(i[2],i[3]));if a.Events then a.Events.news=b(i[2],i[3])end end end
end
x.reg('facts',{reset=function()Q={n=0}end,week_end=as,day_step=a2,extra=function()return Q end,setExtra=function(n)Q=n or{};Q.n=Q.n or 0 end})
end
