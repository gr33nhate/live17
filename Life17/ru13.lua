local A=L17
do
local a=A.V
local P,N,C,w,L=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aa=a.L,a.roll
local t,cs,V,M,ar,cr,bY=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local v=M.dice
local function B(y)return b(y[1],y[2])end
local function z()return a.elapsed or 0 end
local ap=25
local j
local function ak()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
j=ak()local m={}a.Band=m
function m.get()return j end
local aN={{{'äEÆCåU'},0,2100},{{'ö*L EÛ'},0,1950},{{'şÔ]RN'},1850,2100},{{'ş'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞHMCåğ'},1955,2100},{{'Ğ­zE=ÈM'},1980,2100},
}local bj={{''},{''},{''},{''},{''},{''},{''}}local af={{''},{''},{''}}local bl={{'Ğ¢+Éi[='},{'tU I@'},{'÷PÆAOP'},{'ĞœfÆÉU'},{'÷ '},{'Ğ›ÆBHÏ'},{'öHEKU'},{'ÿyTÊÔ'},{'Ğ  '},{'tÆAS'}}
local bW={{'À'},{'Ğœ'},{'÷'},{'ù'},{'Ğ‘'},{'÷'},{'öõÁ'},{'Ğ§'},{'÷'},{'À'}}
local bX={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local am={{{'äjJøW Ñ„&='},40,0,30,1,0},{{'ıÑ„'},70,3,90,1,0},{{'ı'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}m.HALL=am
function m.fame()local q,u=0,0
for d,E in ipairs(t.Cities())do if not E.ghost then q=q+(j.pop[d]or 0)*E.class;u=u+100*E.class end end
return u>0 and w(q/u*100)or 0
end
function m.rank(k)k=k or m.fame()return k>=60 and b('')or k>=35 and b('Á')or k>=15 and b('@ =õAçI')or k>=4 and b(' õø')or b('@QMDV=õ')
end
local function aF(c,i)return L(w(c),0,i or 100)end
local function aD(h,i)if not h or not t.Cities()[h]then return end
j.pop[h]=aF((j.pop[h]or 0)+i)if j.pop[h]==0 then j.pop[h]=nil end
end
m.addPop=aD
local function c1(h,i)local l,e=t.xy(t.cityHex(h))
for d,E in ipairs(t.Cities())do if d~=h and not E.ghost then
local q,u=t.xy(t.cityHex(d))local b1=(q-l)^2+(u-e)^2>(a.year>=1925 and 144 or 64)if not b1 or a.Great and a.Great.mast()then aD(d,i*(b1 and 0.15 or 0.3))end
end end
end
local function aX(i)for J,n in ipairs(j.m)do n.h=aF(n.h+i)end end
local function ay()return V.craftLevel(a.person,ap)end
local function aW()local o=ay()*0.5;local i=0
for J,n in ipairs(j.m)do i=i+n.s end
if#j.m>0 then o=o+i/#j.m*0.3+j.tie*0.2 else o=o+ay()*0.15 end
if a.Goods and a.Goods.has('music')then o=o+4 end
return L(o/10,0,10)end
m.level=aW
local function aS()local u;for J,o in ipairs(j.songs)do if not u or o.q*10+o.h>u.q*10+u.h then u=o end end;return u end
m.hit=aS
local function aZ(i)local c=a.person;if c.energy<i+5 then a.err=b('ùOBG÷=ã~ÜÕUo.');return true end end
function m.start(U,aL)return A.tx(function()j.on=true;j.name=U;j.st=aL;j.day=z()if ay()<8 then V.gainCraft(a.person,ap,8)end
a.log(b('Ğœ'),b('ö   ø   û'..U..'Â».'))
if a.Past then a.Past.add(b('À : û'..U..'Â».'))end
return true
end)end
function m.rehearse()if j.reh==z()then a.err=b('äBSğ @Ë:BfjèBã.');return false end
if aZ(14)then return false end
if not ar.spend(120)then return false end
return A.tx(function()local c=a.person
j.reh=z();c.energy=c.energy-14
V.gainCraft(c,ap,ay()<50 and 2 or 1)j.tie=aF(j.tie+5+v(4));aX(1)for J,n in ipairs(j.m)do if v(3)==1 then n.s=aF(n.s+1)end end
a.err=#j.m==0 and b('îLIJK@ÉyGıMR×~uwìø.')or b('÷ ')..j.tie..'.'return true
end)end
function m.compose(d)if aZ(18)then return false end
if j.wr and z()-j.wr<6 then a.err=b('÷X@ÇLGù@CåğéÁÉPæKÚs').. 6-(z()-j.wr)..'.';return false end
if not ar.spend(180)then return false end
return A.tx(function()local c=a.person
c.energy=c.energy-18;j.wr=z()local E=B(bW[v(#bW)])..' '..B(bX[v(#bX)])local c0=math.abs((c.mood or 60)-55)/15+(c.stress or 0)/40
local r=L(w(1+ay()/16+(c.stats[4]+c.stats[6])/6+c0+v(4)-3),1,10)
if#j.songs>=8 then local x=1;for F,o in ipairs(j.songs)do if o.q<j.songs[x].q then x=F end end;table.remove(j.songs,x)end
j.songs[#j.songs+1]={t=E,k=d,q=r,h=0}V.gainCraft(c,ap,1)a.err='Â«'..E..'Â»: '..(r>=9 and b('VZiãJWQHQEJ Ñ‰ÁÓ.')or r>=6 and b('ÔECåğ.')or r>=4 and b(' .')or b('ÁQÁ H*YÈÛ.'))
a.log(b('Ğœ'),b('ù@Cåğ ')..'Â«'..E..'Â».')return true
end)end
function m.people(h)local Q,ae={},a.year*12+a.current()for d=1,3 do
local o=h*71+d*13
local k=aa(o,ae,2)==1
local i=B((k and{{'ú'},{'ù'},{'Ğ '},{'ö'}}or{{'Ğ“'},{'Ğ'},{'Ğœ'},{'Ğ‘'}})[aa(o,ae+3,4)])..' '..B(({{'Ğ¨'},{'Ğ“'},{'Ğ›'},{'ö'},{'Ğ‘'},{'÷'}})[aa(o,ae+4,6)])
local aH;for J,n in ipairs(j.m)do if n.n==i then aH=true end end
if not aH then Q[#Q+1]={n=i,f=k,i=aa(o,ae+1,#bj),s=15+aa(o,ae+2,60),h=70,c=h}end
end
return Q
end
function m.hire(n)if#j.m>=4 then a.err=b('öyjèCoEGĞ¨åHÇAzO^ Ñ„.');return false end
if n.s>35+m.fame()and n.s>ay()+25 then a.err=b('û÷Aá? ı[-UGı[RAyjí');return false end
return A.tx(function()j.m[#j.m+1]=n;j.tie=C(5,j.tie-12);a.err=n.n..b(' oPBAá.');a.log(b('Ğœ'),a.err);return true end)
end
local function bB(d,aA)local n=table.remove(j.m,d);j.tie=C(5,j.tie-10);a.log(b('Ğœ'),n.n..': '..aA);return n end
function m.fire(d)return A.tx(function()bB(d,b('I×Ju.'));aX(-6);return true end)end
local a_={
{{'öİÔVèCGıH-HBğB.'},1},{{'Ğ¢õA &WõNIBŞ&OANBDá.'},1},{{'ÀÏéÙJudJèG÷&+A rF Bğ .'},2},
{{'ÿéÖ,BTwQçÏÒ.'},2},{{'ıH-HBi+^ÉyGĞ•SBfBi+^ SÉy.'},3},{{'ÀJMÓ@OQHXGtHXCI[ ÔE,òAÁ è.'},3},
{{'÷ ïÁÅç+ãsûĞ ÍÊ &^ŞJu?ü ÷.'},4},{{'tyBOGÿ ËL ÁWHÊBMO.'},4},
{{'Ğ¢rõ BõGä@UÇQğ,òQõ.'},5},{{'ÀPó éÁBC~MHGäDÁBEMLAÒCåU.'},5},
}local co={{'Ğ‘NÄõ,L Eà'},{'ĞœfeÙõ,ASX'},{'÷'},{'tS]+FBpX'},{'Ğ“~ÙõCåõ'}}local cq={{'t ÔË ÔTGĞ‘Ñ„OŞø &øOBROoz.'},{'äQfÚòoDHDVXO:dhBÙF.'},{'Ğ§ypGtHX Hè.'},{'Ğ¥Ô,QH Ö=,QHRUA.'},{'tõAGîİHKPËVáEÑ„.'}}
local cn={{'Ğ‘NIÊ~dNrVZ~.'},{'ĞœfeTG÷JYGıH-H ÙA H=*TN.'},{'÷XQIXu HWH SLI.'},{'Ğ¨Mw~wCHS [L &R×~u.'},{'Ğ“~ÙõCåõLNIÖJÇAr.'}}
function m.halls(h)local E=t.Cities()[h];local Q={}for d,p in ipairs(am)do if E.class>=p[5]then Q[#Q+1]=d end end
return Q
end
function m.crowd(h,d)local p,c=am[d],j.pop[h]or 0
local bJ=d==1 and 0.5 or L(0.3+c/100*0.8-(d-2)*0.07,0.06,1)if j.last[h]and z()-j.last[h]<28 then bJ=bJ*0.45 end
local E=t.Cities()[h]return C(3,N(p[2],w(p[2]*bJ),w((E.live or E.pop)*0.25)))end
function m.play(d)local c,h=a.person,t.S(a.hero)if not h or t.Cities()[h].ghost then return false end
local p=am[d]if#j.songs<2 then a.err=b('ùÆ ÔdKB]CåU.');return false end
if j.last[h]and z()-j.last[h]<3 then a.err=b('ĞÑ„ Ñ‰ÁÇÊJGşVSECÄKÚLJ æoAKÄS.');return false end
if(j.pop[h]or 0)<p[6]then a.err=b('÷õ[  oWYSAÌEV=õ:DT ')..p[6]..b(',   ')..(j.pop[h]or 0)..'.';return false end
if c.cash<p[3]then a.err=b('Ğe[BHË ')..a.dollars(p[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('tT:CJMjèBË.');return false end
if aZ(26)then return false end
return A.tx(function()
c.cash=c.cash-p[3]local r={};for F=1,5 do r[F]=v(#a_);for I=1,F-1 do if r[I]==r[F]then r[F]=r[F]%#a_+1 end end end
j.gig={c=h,k=d,i=1,q=r,p=0,n=m.crowd(h,d)}a.screen='gig';return true
end)end
function m.number(q)local s,c=j.gig,a.person
if not s or s.done then return end
A.tx(function()local c7=a_[s.q[s.i]][2]if q==5 then if s.big then a.err=b('Ğ“~ÙõCåõBSğjèLIJ.');return false end;s.big=true end
local b9=v(10)<=aW()+(q==4 and c.stats[5]/2-2 or q==5 and(aS().q-5)/2 or 0)
if q==c7 then s.p=s.p+(b9 and 3 or 2);s.say=B(cq[q])elseif q==5 or b9 then s.p=s.p+1;s.say=b('Ğ¥XõAJ].')else s.p=s.p-1;s.say=B(cn[q])end
s.i=s.i+1
if s.i>5 then
local p=am[s.k]local au=L((s.p+aW())/23,0,1)local cW=j.last[s.c]and z()-j.last[s.c]<28
local cM=w(s.n*p[4]/100*(s.k==1 and au*1.6 or 1))local ah=w(cM/(1+#j.m*0.2))local W=w(au*(6+s.k*4)*(cW and 0.3 or 1)*(1-(j.pop[s.c]or 0)/160)-(au<0.3 and 4 or 0))c.cash=c.cash+ah;c.energy=C(3,c.energy-26);c.mood=L((c.mood or 60)+w(au*16-4),0,100);c.stress=L((c.stress or 0)+w(6-au*14),0,100)
aD(s.c,W);if W>0 then c1(s.c,W)end
j.last[s.c]=z();j.n=j.n+1;j.best=C(j.best,s.n);aX(au>0.5 and 6 or-4)V.gainCraft(c,ap,2);for J,o in ipairs(j.songs)do o.h=aF(o.h+w(o.q*au*p[2]^0.3/2))end
if a.Politics and W>2 then a.Politics.addFame(s.c,P(W/3))end
s.done,s.got,s.up,s.gr=true,ah,W,au
j.tour[s.c]=z()local i=0;for f,K in pairs(j.tour)do if z()-K>70 then j.tour[f]=nil else i=i+1 end end
if i>=5 then
j.tour={};j.tours=(j.tours or 0)+1
local cd=20+m.fame()*4;c.cash=c.cash+cd;s.tour=cd
for f in pairs(j.pop)do aD(f,5)end
if a.Past then a.Past.add(b('Ğ“NEJ:CFÌEÕpRÙQæØ.'))end
end
a.log(b('ıø'),t.title(t.Cities()[s.c])..', '..a.lower(B(p[1]))..b(':  ')..s.n..', +'..a.dollars(ah)..'.')
ar.spend(180)end
return true
end)end
function m.record()local o,c=aS(),a.person
if a.year<1900 then a.err=b('À~NT Ñ‰ÁÇéÛJGÿHCåUQõ^jJø.');return false end
if#j.songs<4 then a.err=b('şC~NÅDÆÉOrCåU.');return false end
if j.rd and z()-j.rd<120 then a.err=b('ÀE~C~NM Ñ‰ÁÇRN~GşÚwò]s').. 120-(z()-j.rd)..'.';return false end
if c.cash<60 then a.err=b('÷êBHË $60.');return false end
if t.city(a.hero).class<2 then a.err=b('÷ê åF H*YAÌE[.');return false end
return A.tx(function()c.cash=c.cash-60;j.rd=z()local r=0;for J,l in ipairs(j.songs)do r=r+l.q end;r=r/#j.songs*0.5+aW()*0.5
j.recs[#j.recs+1]={t=o.t,q=w(r*10),w=40}
if#j.recs>4 then table.remove(j.recs,1)end
a.err=b('À û')..o.t..b('üÊ~GşÔLÁ MõDfõ,QM ÁQğ.')a.log(b('Ğœ'),a.err);return true
end)
end
local function av()return j.m[1]and j.m[v(#j.m)]end
M.ext.pop=function(J,y)local f=t.S(a.hero);for d in pairs(j.pop)do aD(d,y)end;if f then aD(f,y)end;return b('Ğ˜NTF Ä ')..(y>0 and'+'or'')..y..'.'end
M.ext.band=function(J,y)aX(y);j.tie=aF(j.tie+P(y/2));return b('äNE Ä ')..(y>0 and'+'or'')..y..'.'end
M.add({bd_fight={group=true,t={'÷R^@U'},x={'{n}BŞ&OWH^ Ñ„VÑ„áJ^ÕCFQ Ñ„ËGĞ¤áJj {g}WIOh,^DÙõd.'},o={
{{'ÀFQ Ñ„Ë'},{band=10,mood=-3},{'ĞÑ„B&~KJÚW ÄKÄÚ.'}},{{'ÀF H*Y^@U'},{band=-8,pop=2},{'úÍJuAQEÙGĞ­H HVfN].'}}}},
bd_fan={t={'À'},x={'ú ÔËpAá OÌEQW=OABX@LQIOWåJÊROu.'},o={{{'öFòÎLNÄe'},{pop=3,energy=8},{'úòËdPTLÓM@ORAyAAZ~.'}},
{{'tF MHØ'},{pop=1,mood=8},{'úQE^Fsû÷X@^AHEBEAPÆí'}}}},bd_crit={t={'ı'},x={'ö ïOCsûĞœMBXRÃJudæ &~&üGtuÇIÃŞ@.'},o={
{{'äã&FßH^ Ñ„Ò'},{pop=4,mood=10},{'äEQÁİPÎ JT.'}},{{'Ğ OE@F^X'},{energy=-18,stress=5,muz=4},{'ı+ÖéÁBT@Lp MI[.'}}}},
bd_lost={t={'Ğ§i[dæ ÄÅ'},x={'Ğ˜NÄejAdïTASÚDV[GöÜOé~ ozIÛsûĞ˜IO ÔE,APÁpIí'},o={
{{'Ğ˜IF^ÉÁ åF'},{pop=3,energy=-12},{'ıNõ ã~ÉNTGÀEJQH+FB MNõz.'}},{{'öF^EMq $9'},{cash=-9,stress=-3},{'äİMTçH-HÊøIsûùVÆ@í'}}}},
bd_radio={year=1924,t={'Ğ  Á'},x={'şõ ÒFÈÙACißÑ„rWİTQSL ø=á^ PT.'},o={{{'÷IFò]'},function(c)local X=v(10)<=aW()+2;return M.fx(c,X and{pop=9,mood=10}or{pop=1,stress=6})..' '..(X and b('öyBJA MÕ ØÚ.')or b('ÿPTQIXud*Ò.'))end},
{{'÷IFİPeT'},{pop=5},{'şHpRÑŠÎ øeLDHDVZO.'}}}},bd_twin={big=true,t={'ş'},x={'öBfÚÌEÍÊNO ÄBA^@UGĞ¤*WS],òBK.'},o={
{{'À+FLÊÖANBDá'},{pop=7,energy=-15,mood=12},{'ÀJMÊI~^HÑ‰LR~uGÿHAåX.'}},{{'t[FABq $20'},{cash=-12,pop=2},{'÷QEBFGîÊIJQB.'}}}},
bd_offer={group=true,big=true,t={'ÀPÛU@õ'},x={'{n} {Ş|Ş~}CfXèUÜ =UHSRNIsX@WÑ„ILBNeÆçõK .'},o={
{{'ş~Î $30LQåÎçõ'},{cash=-30,band=14},{'ıõ  Á.'}},{{'úNÎBRNE'},function(J,q)for d,n in ipairs(j.m)do if n.n==q.n then bB(d,b('ÁAd*RN.'));break end end;return b('äİÑ‰UBIJA]ÁGtHÈåHjBøeRNX.')end}}},
bd_yard={t={'ÀåğAK]r'},x={'şOQõACåõG÷X@jDKÄ,İì,L^Õé=F:B~Ú.'},o={
{{'öF ØOİì'},{pop=4,mood=10},{'ĞHIÊ[J iEèTGäBfõÑ‰KeLdXK@øF.'}},{{'÷FL M^Õ'},{mood=6,pop=1},{'îJGû÷ì Òí'}}}},
})M.ext.muz=function(c,y)V.gainCraft(c,ap,y);return V.craftName(ap)..' +'..y..'.'end
local function az(c)if not j.on or not c.alive then return end
for f,y in pairs(j.pop)do local i=y>5 and y*0.985 or y-0.2;j.pop[f]=i>0.5 and i or nil end
local k,T=m.fame(),0
for d=#j.recs,1,-1 do local D=j.recs[d];T=T+D.q/100*(2+k*0.9)*D.w/40;D.w=D.w-1;if D.w<=0 then table.remove(j.recs,d)end end
T=w(T);j.roy=T;if T>0 then c.cash=c.cash+T end
for J,o in ipairs(j.songs)do o.h=C(0,o.h-1)end
if#j.m>0 and z()-(j.gigDay or 0)>0 then
local bw=999;for J,K in pairs(j.last)do bw=N(bw,z()-K)end
if bw>35 then aX(-4)end
for d=#j.m,1,-1 do if j.m[d].h<=10 then local n=bB(d,b('æìøPHBØTGĞ£ÁL Ä.'));a.err=n.n..b('d*ÒÇBAá:KTDVXìøPH.')end end
end
if j.n>0 and z()>=j.next and not a.noEvents and not M.q[1]and not(a.jailed and a.jailed())and t.S(a.hero)then
local Y={}for d,K in pairs(M.defs)do if d:sub(1,3)=='bd_'and(not K.group or#j.m>0)and(not K.big or k>=8)and(not K.year or a.year>=K.year)and d~=j.sc then Y[#Y+1]=d end end
table.sort(Y)local d=Y[v(#Y)];local n=av()if d and M.push(d,M.defs[d].group and{n=n.n,f=n.f,c=n.c}or{})then j.sc=d end
j.next=z()+21+v(21)end
end
local function ch(e,s)a.box(8,e,464,132);a.ink(8,e,464,5)for d=0,8 do a.line(8+d*7,e+5,8+d*3,e+92);a.line(472-d*7,e+5,472-d*3,e+92)end
a.ink(34,e+92,412,3)local i=1+#j.m
for d=1,i do local l=240+(d-(i+1)/2)*70
for r=-7,7 do local x=w((1-(r/7.6)^2)^0.5*6);a.ink(l-x,e+33+r,x*2,1)end
for r=0,32 do local x=r<5 and 5+r or 10-P(r/12);a.ink(l-x,e+41+r,x*2,1)end
a.ink(l-8,e+74,6,18);a.ink(l+2,e+74,6,18)
if d%2==0 then a.box(l-34,e+64,22,28);a.line(l-34,e+70,l-13,e+70);a.line(l-34,e+86,l-13,e+86);a.line(l-38,e+56,l-18,e+63);a.line(l-10,e+50,l-22,e+62)else for r=-7,7 do local x=w((1-(r/7.6)^2)^0.5*11);a.cut(l-4-x,e+64+r,x*2,1);a.ink(l-4-x,e+64+r,2,1);a.ink(l-6+x,e+64+r,2,1)end;a.line(l-2,e+62,l+30,e+46);a.line(l-2,e+63,l+30,e+47);a.line(l-2,e+64,l+30,e+48)end
end
local o=L(w((s and s.n or 8)^0.5*1.2),3,24)for d=1,o do local l=240+(d-(o+1)/2)*18;local W=s and s.i>1 and s.p>=s.i and d%3==0;for r=-5,5 do local x=w((1-(r/5.6)^2)^0.5*5);a.ink(l-x,e+115+r-(W and 6 or 0),x*2,1)end;a.ink(l-8,e+122,16,9);if W then a.ink(l-8,e+103,2,18);a.ink(l+7,e+103,2,18)end end
end
local function cE()local s=j.gig
if not s then a.screen='band';return end
a.header(t.title(t.Cities()[s.c])..', '..a.lower(B(am[s.k][1])),b(' ')..s.n..(s.done and''or b('qòP ')..s.i..b('  5')))ch(72,s)
if s.done then
a.bold(16,222,s.gr>0.75 and b('ùÜMJÉy')or s.gr>0.5 and b('Ğ¥ ')or s.gr>0.3 and b('ú')or b('À'),448,28,true)local e=a.wrap((s.say or'')..' '..b('ö  ')..a.dollars(s.got)..b('GĞ˜NTFAÌEV')..(s.up>=0 and'+'or'')..s.up..b(',  ')..w(j.pop[s.c]or 0)..'.',272,444,28)
if s.tour then a.wrap(b('ÀFÌEÕpRÙQæØsïNEJj[JuGÀrá ')..a.dollars(s.tour)..b(',RAyÌ]AæÍ.'),e+8,444,28)end
a.btn(8,600,464,70,b('ÿ '),function()A.tx(function()j.gig=nil end);a.screen='band'end)
return
end
local e=218
if s.say then e=a.wrap(s.say,e,444,24,3)+6 end
e=a.wrap(B(a_[s.q[s.i]][1]),e,444,28,3)+10
e=C(e,350)for d,K in ipairs(co)do local cR=d==5 and aS()and'Â«'..aS().t..'Â»'or B(K);a.btn(8,e+(d-1)*66,464,60,cR,function()m.number(d)end)end
end
local function c2()a.header(b('Ğœ'),b(']ÁL^ Ñ„Ò'))j.pick=j.pick or{n=1,s=1}ch(72)local e=a.wrap(b('ÀåUWrOøWYøPGöRTÌEVNE^Õ[,QÑHÈM ëAwEsàd*VSEÕWo EàLGôÃdEFÇRZo*T.'),220,444,25)+8
local aL=aN[j.pick.s]a.btn(8,e,464,60,b('ä@Us')..B(bl[j.pick.n])..' â€º',function()j.pick.n=j.pick.n%#bl+1 end)a.btn(8,e+68,464,60,b('Ğ˜: ')..a.lower(B(aL[1]))..' â€º',function()repeat j.pick.s=j.pick.s%#aN+1 until a.year>=aN[j.pick.s][2]and a.year<=aN[j.pick.s][3]end)
a.btn(8,e+136,464,70,b('îÖçCJ'),function()m.start(B(bl[j.pick.n]),j.pick.s);j.pick=nil end)a.bottom(a.back)end
local function cf(h)local Y={}for d,E in ipairs(t.Cities())do if d~=h and not E.ghost then
local u;for J,bK in ipairs(bY.listTickets(h,d))do if bK.seats>0 and(not u or bK.fare<u.fare)then u=bK end end
if u then
local cL=not j.last[d]or z()-j.last[d]>=28
local a8=1;for J,p in ipairs(m.halls(d))do if(j.pop[d]or 0)>=am[p][6]then a8=p end end
Y[#Y+1]={c=d,tk=u,cost=w(u.fare*(1+#j.m*0.2)),fresh=cL,gain=w(m.crowd(d,a8)*am[a8][4]/100/(1+#j.m*0.2))-am[a8][3]}
end
end end
table.sort(Y,function(q,u)if q.fresh~=u.fresh then return q.fresh end;local l,e=q.gain-q.cost,u.gain-u.cost;if l~=e then return l>e end;return q.c<u.c end)return Y
end
m.routes=cf
function m.go(D)local c=a.person
if c.cash<D.cost then a.err=b('ädODT ')..a.dollars(D.cost)..'.';return false end
cr.guardLeaveTown(t.cityHex(D.c),function()local X,n=A.tx(function()c.cash=c.cash-(D.cost-D.tk.fare);return true end)X,n=bY.buyTicket(D.tk)if X then if a.person.alive and t.S(a.hero)==D.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=n or a.err end
end)end
local function aw()if not j.on then return c2()end
if j.gig then a.screen='gig';return end
local h,c=t.S(a.hero),a.person
if h and t.Cities()[h].ghost then h=nil end
a.header('Â«'..j.name..'Â»',m.rank()..b('qìøPH ')..j.n)
a.text(16,78,B(aN[j.st][1])..b('qÈNPN] ')..ay()..(#j.m>0 and b('qBITF ')..j.tie or''),448,18)a.bar(106,b('Ğ˜'),m.fame(),100)a.text(16,132,(j.roy or 0)>0 and b('À~NÅéTh ')..a.dollars(j.roy)..b('  õ')or b('Ğ“NEJ:CFÓÆÌEÕp 70KÚ'),448,17)
a.tabs({b('ıø'),b('ş'),b('À'),b('Ğ“')})if a.filter==1 then
if not h then a.wrap(b('ÿÍuQõ H*YCÖøGşPouwÌE[.'),220,444,26)else
local e=a.wrap(b('ößHÌEÍAy =õ^ ')..w(j.pop[h]or 0)..b('  100. ')..(j.last[h]and z()-j.last[h]<28 and b('î ÍuÇ[TLIJ:éÇT.')or b('öy ÍuKTÇBJ.')),214,444,24,3)+8
for J,d in ipairs(m.halls(h))do local p=am[d]a.btn(8,e,464,62,B(p[1])..((j.pop[h]or 0)<p[6]and b('qD=LNTF ')..p[6]or b('qé ')..m.crowd(h,d)..(p[3]>0 and b(' Â·  ')..a.dollars(p[3])or'')),function()m.play(d)end);e=e+69 end
a.btn(8,620,464,60,b('Ğ ø Â· 2 '),m.rehearse)end
elseif a.filter==2 then
local Y=h and cf(h)or{}if#Y==0 then a.wrap(b('úõ[dzHDOGt MViTwÖCYLJwF^Q.'),220,444,26)end
local q,u=a.pager(618,#Y,5)for d=q,u do local D=Y[d];local e=208+(d-q)*80
a.card(8,e,464,74,function()m.go(D)end)a.bold(20,e+11,t.title(t.Cities()[D.c]),250,20)a.text(20,e+42,b('õ  ')..w(j.pop[D.c]or 0)..(D.fresh and b('qBÃRYX ')..a.dollars(C(1,D.gain))or b('qÇ[TLIJ')),300,17)
a.bold(330,e+25,b('Ğ• Â· ')..a.dollars(D.cost),130,18)end
elseif a.filter==3 then
for d,o in ipairs(j.songs)do local e=206+(d-1)*37
a.text(16,e+6,'Â«'..o.t..'Â», '..B(af[o.k]),290,18)for r=1,10 do if r<=o.q then a.ink(316+r*14,e+9,10,12)else a.box(316+r*14,e+9,10,12)end end end
if#j.songs==0 then a.wrap(b('ÀåeQMDOGĞ›ÒASCOhAB*TÓÕNLAB*TCãJ.'),220,444,26)end
for d=1,3 do a.btn(8+(d-1)*157,512,150,60,b('ù ')..a.lower(B(af[d])),function()m.compose(d)end)end
a.btn(8,582,464,60,b('ÿFC~NØq $60'),m.record)a.text(16,650,b('ÀåğpUÛO 3ÉyGĞ‘*ÒAuáÇKPAÌX.'),448,17)else
local e=206
for d,n in ipairs(j.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=n.n,cid=n.c or 1,fem=n.f,craftId=ap},n.h>70 and 1 or n.h<30 and 2 or nil)a.bold(80,e+8,n.n,240,19);a.text(80,e+36,B(bj[n.i])..' '..n.s..b('q^NE ')..n.h,260,17)a.btn(352,e+10,112,46,b('ÀENÎh'),function()a.confirm(b('Ğ y×Fh?'),n.n..b('jÁ,R×*ÆßHÇQIËh.'),function()m.fire(d)end)end)
e=e+71
end
if h and#j.m<4 then
local Y=m.people(h)a.bold(16,e+2,#Y>0 and b('ñHóLIFAßHÌEÍ:')or b('Ğ‘*VMH ÍuDOwBfõÑ‰SÈhø.'),448,18);e=e+28
for J,n in ipairs(Y)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=n.n,cid=n.c,fem=n.f,craftId=ap})a.bold(80,e+7,n.n,240,19);a.text(80,e+33,B(bj[n.i])..b(',LIO^ ')..n.s..b('  100'),260,17)a.btn(352,e+8,112,44,b('À'),function()m.hire(n)end);e=e+65 end end
elseif not h then a.text(16,e+8,b('ĞœMHLÑ‰AÌE[.'),448,18)end
end
a.bottom(a.back)end
A.reg('band',{reset=function()j=ak()end,week_end=az,extra=function()return j end,setExtra=function(l)j=ak();for d,y in pairs(l)do j[d]=y end end,
deal_cards=function(al)al[#al+1]={j.on and'Â«'..j.name..'Â»: '..m.rank()or b('ĞœM:BIF ÄL æÎBìøP&á'),function()a.open('band',1)end}end,screens={band=aw,gig=cE},})
end
do
local a=A.V
local P,N,C,w,L=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aa=a.L,a.roll
local t,cs,V,M,ar,aC,bh=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local v=M.dice
local function B(y)return b(y[1],y[2])end
local function z()return a.elapsed or 0 end
local g
local function ak()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
g=ak()local m={}a.Street=m
function m.get()return g end
local function bA(h)local E=t.Cities()[h or 0];return E and E.country or t.C(a.hero)end
local function aI(h)return g.heat[bA(h)]or 0 end
m.heat=aI
local function ai(h,i)local f=bA(h);g.heat[f]=L(aI(h)+(g.cop[h]and i>0 and w(i/2)or i),0,100)end
local function U(i)g.rep=L(g.rep+i,0,100);if i>0 then a.Odds.xp(N(12,i*2))end end
m.name=U
local function aJ(c)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(c.inj and-12 or 0)+P(V.craftLevel(c,24)/4)+P(g.rep/8)end
local function aP()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function a5()local i=0;for J,n in ipairs(g.gang)do i=i+n.s end;return i end
local function cO()local i=0;for J,y in pairs(g.turf)do if y>=100 then i=i+1 end end;return i end
function m.title()local d=cO()return d>=3 and b('YE*jJø')or d>0 and b('ÔÌE[')or g.rep>=50 and b('@RÔBHET')or g.rep>=20 and b('  ')or g.rep>0 and b(' ')or b('ŞNVÄÅ')
end
function m.boss(h)local E=t.Cities()[h]local i=(g.dead[h]or 0)local cJ=B(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ı'}})[aa(h*7,731+i,6)])local cU=B(({{'À'},{'ı'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[aa(h*11,733+i,7)])
return cJ..' '..cU,12+E.class*14+(10-(E.d and E.d.safe or 5))*3+aa(h,735+i,15)end
local function an(h,cA,cI,cD,cx)local f=a.Odds.caught(h,14+(cx or 0))if v(100)>f then return false end
aC.openCase(h,cA,cI,cD,3);a.Politics.addFame(h,-5);return true
end
local function aE(O,cS)local c=a.person
if a.jailed and a.jailed()then return false end
if c.energy<O+8 then a.err=b('ùOB^ &YKX.');return false end
if g.last==z()then a.err=b('äBSğ @ËGĞ–Æ XCPóá.');return false end
return ar.spend(cS)end
local function aM(c,i)c.cash=c.cash+i;g.got=(g.got or 0)+i end
local function b8(R,i)return C(1,w(i*({0,0.7,1,1.5})[R+1]))end
function m.pocket()local h,c=t.S(a.hero),a.person
if not aE(8,60)then return false end
return A.tx(function()
g.last=z();g.jobs=g.jobs+1;c.energy=c.energy-8;ai(h,3)return a.Hands.gig('purse',{id='purse',c=h,lv=N(3,t.Cities()[h].class),dark=1,back='street'})end)end
function m.shoplift()local h,c=t.S(a.hero),a.person
if not aE(10,60)then return false end
return A.tx(function()g.last=z();g.jobs=g.jobs+1;c.energy=c.energy-10;ai(h,4)return a.Hands.gig('shelf',{id='shelf',c=h,lv=1,dark=1,back='street'})end)end
local function cG()local a0,a2=a.Gigs.ENDS,a.Gigs.NAMES
a2.purse,a2.shelf,a2.burgle,a2.big={'t MÛ='},{'ı  '},{'Ğ§Á '},{'ÿi IUJÑ‰'}
a0.purse=function(f,R,s)if R>0 then local i=b8(R,3+v(5)+t.Cities()[s.c].class*4);aM(a.person,i);U(1);return b('öìÒ*V')..a.dollars(i)..b('LÉÓÁM.')end
if f.quit then return b('ÿHBåFÊËh.')end
return an(s.c,b('ıÛ=çI'),12,7,22)and b('öyÜJAjyHWOB.')or b('îÊ@JuLK@ç@&~ÇRÃIŞ@Ju.')
end
a0.shelf=function(f,R,s)if R>0 then
local i=b8(R,5+v(5)+t.Cities()[s.c].class*5);aM(a.person,i);U(1);a.person.rations=(a.person.rations or 0)+1
return b('öÑ‰jJp ')..a.dollars(i)..b(',LìyR×~uB.')..(R==1 and an(s.c,b('ı  '),16,8,-6)and b(' Ğ¥AUAVJøGĞ‘OB.')or'')
end
if f.quit then return b('÷[ãBQØÅRMZ~uAPT.')end
return an(s.c,b('ı  '),16,8,24)and b('Ğ£yHÉPæwEGĞ‘OB.')or b('öyÊ=JÈOXGĞœO~ò@,L H V~Å.')
end
a0.burgle=function(f,R,s)if R>0 then m.enter(s.k,s.c,R);s.back='burgle';return b('şPÜÏ~uGşBË.')end
if f.quit then return''end
return an(s.c,b('tMAXÛ'),25,9,4)and b('äB+ÊÒBfB Ñ„=ÁGĞ‘OB.')or b('÷MppÃERÕ+o*Tİiã~.')
end
a0.big=function(f,R,s)return m.raid(s.k,s.p,R)end
end
function m.mug()local h,c=t.S(a.hero),a.person
if not aE(16,90)then return false end
g.last=z();g.jobs=g.jobs+1;c.energy=c.energy-16
local o=v(5)g.mark={k=o,n=6+v(8)+t.Cities()[h].class*5+(o==2 and 14 or 0)}
M.push('st_mug'..o,{m=g.mark.n});a.screen='scene'return true
end
local function bH(aG)return function(c)local h=t.S(a.hero)or 1
local i=g.mark and g.mark.n or 8
local D=v(100)local bL=({20,5,45,10,60})[g.mark and g.mark.k or 1]ai(h,8+aG*8)if aG==2 and D<=12+P(bL/4)then
g.kills=g.kills+1;U(8);aM(c,i);ai(h,30);c.stress=L(c.stress+35,0,100);c.mood=L((c.mood or 60)-30,0,100);g.ghost=z()+10+v(20)local f=an(h,b('Ğ£'),200,90,25)if a.Past then a.Past.add(b('ù,QVYHEÊCP×JBFBYT.'),true)end
return b('Ğ§XjLd*ÒÇA×GĞ£Ay ')..a.dollars(i)..b('L SÉyGĞ§yL.')..(f and b(' öyAÍJ.')or'')elseif D<=48+aJ(c)+aG*14+aP()-bL then
aM(c,i);U(2+aG);c.stress=L(c.stress+6+aG*5,0,100)local f=an(h,b('Ğ“Á'),40+i,10+aG*9)return b('ş ')..a.dollars(i)..'. '..(f and b('äjBHQH].')or b('Ğ¨ .'))
end
c.health=C(6,c.health-6-P(bL/5));U(-1)local f=an(h,b('À '),30,7,12)return b('ù^ HS^JGöÓJ LBiõ.')..(f and b(' tHdjyH.')or'')
end
end
local ct={{{'ıPBQÑ„zGÀ+ëÛO Sç ÄêWM rÁM.'}},{{'ñêA ÔEÒC*H,^åzGtÁL ÕE@OhB Ñ„=á.'}},
{{'Ğ“ÄŞQzBeGÀzŞÇQÑ‰õhACPX.'}},{{'÷&ÄBjXG÷i+Ci^AysûĞ¢ÉdÍ?ü'}},
{{'ú×TAeÆ,LÁAòBBBÃ.'}},}for d,n in ipairs(ct)do
M.add({['st_mug'..d]={t={'À'},x=n[1],o={{{'tEÎQ-ÔEÒ'},bH(0)},{{'À+FçBe'},bH(1)},{{'ş×Fò'},bH(2)},
d==4 and{{'şÚN jwwÛ'},{mood=14,honor=2,satiety=25},{'şÛR=^Yá~AyLB&~ìÒÁéAy,ÇBoğu.'}}or{{'ÀENÎ'},{stress=-2},{'ÀEÔë &LDV=WMYBSğdAP.'}}}}})
end
local bV={{'À'},{'ı'},{'Ğ“'},{'÷'},{'ı'},{'Ğ§'}}local bT={{{'LÈXA MÛÚC*H'},3},{{'PÆVXÅ,R= Ù&'},8},{{'MáÆVy'},12},
{{'MMBì*øá'},24},{{'YPQBHYBàH'},30},{{'YEMB&ÏC,^KViO'},9},}local bQ={{'Õá^RIÚ'},{'@ÖI^ ~Y'},{'ÕwHI'},{'ğ Ñ„+M&'}}
function m.burgle(d)local h,c=t.S(a.hero),a.person
if d>t.Cities()[h].class+1 then a.err=b('Ğ¢Åwi ÍuDO.');return false end
if not aE(20,150)then return false end
return A.tx(function()g.last=z();g.jobs=g.jobs+1;c.energy=c.energy-20
return a.Hands.gig('lock',{id='burgle',c=h,k=d,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
function m.enter(d,h,R)return A.tx(function()g.h={k=d,c=h,noise=0,wake=40+v(45)-d*5+(R or 1)*6,got=0,seen={},dog=d>=3 and v(2)==1 and v(5)+1 or nil,note=b('úTQ[XuGşBËG÷TÉyLÉÁ-HKU.')}
a.screen='burgle';return true
end)end
local function ax(p,aA)local c=a.person
p.over=true;ai(p.c,aA and 14 or 7);aM(c,p.got)if p.got>0 then U(aA and 1 or 3)end
p.case=an(p.c,b('ıIBAXi'),40+p.got,12+p.k*4,aA and 35 or-12)
a.log(b('ù'),b('Ğ§wGĞ£ÚT^ ')..a.dollars(p.got)..'.')end
function m.search(F)local p,c=g.h,a.person
if not p or p.over or p.seen[F]or p.up then return end
A.tx(function()p.seen[F]=true
local cY=a.Odds.s(3)*1.5+V.craftLevel(c,24)/10+(a.Odds.has('soft')and 4 or 0)
p.noise=p.noise+C(3,({5,12,12,20,14,17})[F]+v(9)-w(cY))local y=w(bT[F][2]*(0.5+p.k*0.55)*(40+v(80))/100)if p.dog==F then p.noise=p.noise+18;p.note=b('ö oToÜÏJuK@ ~ZG÷MGú=QMKÛO.')
elseif v(5)==1 then p.note=b('ÿÍuCHWH*YQXøAÕÙ~.')else p.got=p.got+y;p.note=b('ù: ')..B(bT[F][1])..', '..a.dollars(y)..'.'end
if p.noise>=p.wake then p.up=true;p.note=p.note..b(' äPB+Ù~çE@FGÿÁhBO.')end
return true
end)end
function m.awake(q)local p,c=g.h,a.person
A.tx(function()local D=v(100)if q==1 then
if D<=a.Odds.run(68)then p.note=b('ÿÃ,RSEWV*Á^CzãGĞ£J.');ax(p,v(2)==1)
else p.got=P(p.got/2);c.health=C(5,c.health-12);p.note=b('ÀÏÙJBR=Ç[T,QX=wŞR×~uAç.');ax(p,true)end
elseif q==2 then
if D<=a.Odds.sneak(52)then p.up,p.noise=nil,C(10,p.noise-25);p.note=b('Ğ¥QHB ~AK ïÜAyWÙLjÁ.')
else p.note=b('Ğ˜-Z HÏ HãJABGĞ¥AJ]QELÊÖ.');p.got=0;ax(p,true)end
else
ai(p.c,15)if D<=8+p.k*2 then
g.kills=g.kills+1;g.ghost=z()+10+v(20);U(6);c.stress=L(c.stress+35,0,100);c.mood=L((c.mood or 60)-30,0,100);ai(p.c,25)
p.note=b('Ğ›j~LQy~GĞ¥ z ÖÔGöKOYp~MJ.');ax(p,true)aC.openCase(p.c,b('Ğ£'),150,60,5);p.case=true
elseif D<=50+aJ(c)+aP()then p.note=b('ıEMAğA oToGîB*Ú,KPdJè.');ax(p,true)
else c.health=C(5,c.health-20);p.got=0;p.note=b('Ğ£ Ô=RMZXu ÄÁLBYÆVÄÅG÷*õ,òÈOY.');ax(p,true)end
end
return true
end)end
local function cF()
local p=g.h
if not p then a.screen='street';return end
a.header(b('Ğ§ '),B(bQ[p.k]))a.line(20,150,240,78);a.line(240,78,460,150);a.line(20,151,240,79);a.line(240,79,460,151);a.ink(372,86,22,42)local cv={{34,262,130,100},{164,262,140,100},{304,262,142,100},{34,152,200,110},{234,152,212,110},{150,100,180,52}}
for F,D in ipairs(cv)do
local l,e,x,r=D[1],D[2],D[3],D[4]if F<6 then a.box(l,e,x,r);a.box(l+1,e+1,x-2,r-2)end
if not p.seen[F]then for d=1,P((x+r)/13)do local q=d*13;local bN,bO=N(q,x),C(0,q-x);local c8,c9=C(0,q-r),N(q,r);if F<6 then a.line(l+bN,e+bO,l+c8,e+c9)end end end
a.cut(l+x/2-56,e+r/2-15,112,30);a.text(l+x/2-56,e+r/2-11,B(bV[F]),112,18,true)if p.seen[F]and F<6 then a.ink(l+x/2-1,e+3,2,10);a.ink(l+x/2-9,e+13,18,4)end
if not p.over and not p.up then a.hit(l,e,x,r,function()m.search(F)end,B(bV[F]))end
end
a.ink(20,362,440,4)
a.bar(378,b('Ğ¨'),N(100,p.noise),100)a.bold(16,406,b('ö : ')..a.dollars(p.got),448,20)local e=a.wrap(p.note,436,444,25,4)+8
if p.over then
a.wrap(p.case and b('öyj=JGĞ§Pæ +KğB.')or b('Ğ£EA ïO^ ûÚNÆüGĞ­HÊ.'),e,444,25)
a.btn(8,610,464,68,b('Ğ£ÖAò'),function()A.tx(function()g.h=nil end);a.screen='street'end)elseif p.up then
for d,K in ipairs({{'Ğ‘'},{'÷'},{'ş'}})do a.btn(8,548+(d-1)*46,464,43,B(K),function()m.awake(d)end)end
else
a.text(16,580,b('äáo^ì=WHRMF Á.'),448,18)a.btn(8,610,464,68,b('Ğ¥@ËWÔê'),function()A.tx(function()ax(p);p.note=b('úTpÏHpBÃGö&U.')return true end)end)
end
end
local bR={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ı'},{'ù'},{'Ğ“Ñ„'},{'À'}}function m.recruits(h)local Q,ae={},a.year*12+a.current()
for d=1,3 do local F=aa(h*19+d,ae,#bR);local i=B(bR[F]);local aH
for J,n in ipairs(g.gang)do if n.n==i then aH=true end end;for J,n in ipairs(Q)do if n.n==i then aH=true end end
if not aH then Q[#Q+1]={n=i,f=F==4 or F==6 or F==9,s=8+aa(h+d*5,ae+1,22),l=60,c=h}end end
return Q
end
function m.hire(n)local c=a.person;local bq=n.s*2
if#g.gang>=5 then a.err=b('ÀoEjVTS:pRUBHXÇQÑ‰Ou.');return false end
if g.rep<5 then a.err=b('ûĞ çH?ü ÷=ã~DTLGĞ•SK~õK~á.');return false end
if c.cash<bq then a.err=b('ÿ: ')..a.dollars(bq)..'.';return false end
return A.tx(function()c.cash=c.cash-bq;g.gang[#g.gang+1]=n;a.err=n.n..b(' oPBAá.');return true end)end
local bg={{{'Ğ› õ'},1,90,25},{{'tHóAS'},2,220,45},{{'Ğ‘'},3,520,70}}
local bm={{{'ùõWPæçÏ'},-10,0.8},{{'şÁ,AÈyMLdNE'},12,1.15},{{'ö Ñ„LMHE'},0,1}}function m.big(d,ba)local h,c=t.S(a.hero),a.person
local u,r=bg[d],bm[ba]
if#g.gang<d then a.err=b('ù õ: ')..d..'.';return false end
if g.bigDay and z()-g.bigDay<30 then a.err=b('tzİXSK~^ÕÊ[FKÚs').. 30-(z()-g.bigDay)..'.';return false end
if not aE(35,240)then return false end
return A.tx(function()g.last,g.bigDay=z(),z();g.jobs=g.jobs+1;c.energy=c.energy-35;g.pick=nil
return a.Hands.gig('lock',{id='big',c=h,k=d,p=ba,lv=2,dark=1,back='street'})end)end
function m.raid(d,ba,R)local h,c=t.S(a.hero)or 1,a.person
local u,r=bg[d],bm[ba]return A.tx(function()local X=v(100)<=L(34+a5()-u[4]+aJ(c)/2-r[2]-P(aI(h)/4)+(R-1)*14+(a.Odds.s(4)-5)*3,6,90)ai(h,25+d*10)local o=B(u[1])..'. 'if X then
local i=w(u[3]*r[3]*(70+v(60))/100);local ah=w(i/(1+#g.gang*0.5));aM(c,ah);U(6+d*4)
for J,n in ipairs(g.gang)do n.l=N(100,n.l+10);n.s=N(60,n.s+2)end
o=o..b('Ğ§. ö ')..a.dollars(i)..b(',   ')..a.dollars(ah)..'.'else
c.health=C(5,c.health-10-v(15));local n=g.gang[v(#g.gang)]
o=o..b('÷IÃ&ìXYGúNrJ@Juwj~G')if n and v(2)==1 then for F,l in ipairs(g.gang)do if l==n then table.remove(g.gang,F);break end end;o=o..n.n..b('ÇAPÙh.')end
end
if an(h,b('öÄÁÆ^Á'),150,45,X and 0 or 30)then o=o..b(' öyR=JWOB.')end
a.log(b('ùÁ'),o)return o
end)end
function m.fight(bM)local h,c=t.S(a.hero),a.person
local as,be=m.boss(h)if#g.gang<1 and bM~=3 then a.err=b('úTjJøÇAFG÷PËVõÍ.');return false end
if not aE(28,180)then return false end
return A.tx(function()g.last=z();c.energy=c.energy-28
local cb=a5()+aJ(c)/2+aP()+(g.turf[h]or 0)/4
local o
if bM==2 then
if v(100)<=a.Odds.calc(34+P(g.rep/3),{{k=5,w=5},{k=4,w=2}})then local i=12+v(10);g.turf[h]=N(90,(g.turf[h]or 0)+i);o=as..b('jNA ÏTGĞ§dçrÅWÄÅ^A.')
else U(-2);o=as..b('Ê,QhLÊJAÉA Ñ„Ø.')end
elseif bM==1 then
ai(h,12)if v(100)<=L(50+cb-be,8,92)then local i=18+v(14);g.turf[h]=N(100,(g.turf[h]or 0)+i);U(4);o=b('şVJøpAáGĞ¤=+ & oPpëïõQAÒBX.')
else c.health=C(5,c.health-10-v(12));g.turf[h]=C(0,(g.turf[h]or 0)-10);for J,n in ipairs(g.gang)do n.l=n.l-8 end;o=b('úNJK]IáG')..as..b('KèÇÊÒLwÛ.')end
else
ai(h,35)if v(100)<=L(22+cb-be/2,5,80)then
g.kills=g.kills+1;g.dead[h]=(g.dead[h]or 0)+1;g.turf[h]=N(100,(g.turf[h]or 0)+45);U(14);c.stress=L(c.stress+30,0,100);g.ghost=z()+8+v(20)o=as..b('d*ÒDVÔßÖjJøGäQÔE=dXÈTS øH,LABirJ^Ay.')
if a.Past then a.Past.add(t.title(t.Cities()[h])..b(':B&ES Ô=jJøÇB&X.'),true)end
if an(h,b('Ğ£'),200,100,15)then o=o..b(' tJø HèBir~.')end
elseif v(100)<=22 then c.health,c.alive,c.deathCause=0,false,'violence';c.deathNote=as..b(' [AyG÷^EÖdjèRHÙ.');aC.checkDeathBio();return true
else c.health=C(4,c.health-35);U(-3);g.vend=z()+5+v(12);o=as..b('ÊëLpUGöy HèéXup@F.')end
end
if(g.turf[h]or 0)>=100 and not g.crown then g.crown=true;if a.Past then a.Past.add(b('Ğ£JøÌE[ ')..t.title(t.Cities()[h])..b('  .'))end end
a.log(b('Ğ£ø'),o);a.err=o
return true
end)end
function m.bribe()local h,c=t.S(a.hero),a.person;local f=30+t.Cities()[h].class*25
if g.cop[h]then A.tx(function()g.cop[h]=nil end);return true end
if c.cash<f then a.err=b('äã*UjãNM øUBA ')..a.dollars(f)..'.';return false end
return A.tx(function()c.cash=c.cash-f;g.cop[h]=true;ai(h,-20);a.err=b('ıPLàABHzGĞ£yH oPCXÔAË.');return true end)end
function m.income(h)local E=t.Cities()[h];local y=g.turf[h]or 0;return w(y/100*(6+E.class*11)*(y>=100 and 1.4 or 1))end
local function cK(c,q)if a.Odds.hit((a.Odds.run(62)))then return b('îdJ,QMDVYŞhÌEGtHAPÙJu.')end;c.cash=C(0,c.cash-q.m);c.health=C(6,c.health-12);return b('ş=J^AHEjGú[J ')..a.dollars(q.m)..'.'end
local function cz(c,q)if v(100)<=22+aJ(c)+aP()then U(2);local i=v(9);c.cash=c.cash+i;return b('ş]VzWOLğOhGĞ£D^Xu ')..a.dollars(i)..'.'end
if v(100)<=4 then a.Body.die('crime',b('äÕdXÜ[FìÒÁGöDÁdX ')..a.dollars(q.m)..'.');return''end
c.cash=C(0,c.cash-q.m);return a.Body.hurt(c,v(2)==1 and'ribs'or'head',b('Ğ˜dX EGÿIJ ')..a.dollars(q.m)..'.')or b('Ğ˜  .')end
M.add({st_hit={t={'ÀPXdæ Ñ„=r'},x={'Ğ¢EÜÍJJuÜBeGûöPwÏGĞ§HA MÛ=?ü öEp[ &WHÜOLLNe.'},o={
{{'ú[FìÒÁ'},function(c,q)c.cash=C(0,c.cash-q.m);c.stress=L(c.stress+10,0,100);return b('ÿ ')..a.dollars(q.m)..b('GúêQè~ ÔEÒSAàILWMOh,LeÚ.')end},
{{'Ğ‘'},cK},{{'ş'},cz},{{'ÿS]+FL '},function(c,q)if a.Odds.hit((a.Odds.talk(t.S(a.hero)or 1,30)))then a.Odds.xp(5);return b('Ğ§PæKhFÈÙRU X@JuA^^ã*N]GúêİBOR èUF.')end;c.cash=C(0,c.cash-q.m);c.stress=L(c.stress+6,0,100);return b('ûıI]Ì]+GĞ–YWHdïüGÿIJ ')..a.dollars(q.m)..'.'end},
{{'ä@FB]ÁL'},function(c,q)if g.rep>=20 then U(1);return b('ĞœãUGtHAyİ]êJwwÛLÇJABØ.')end;c.cash=C(0,c.cash-q.m);return b('Ğ˜LDàSÇBMZXGıÒÁBMZd*Òs')..a.dollars(q.m)..'.'end}}},
st_home={t={'Ğ§ '},x={'şPÜÏ&WÑ‰Å^QGöwABLÊ &rØ.'},o={{{'ÿÎAQJøõ'},function(c,q)c.cash=C(0,c.cash-q.m);if v(4)==1 then c.cash=c.cash+q.m;return b('äJpKe:AAPÙhp røHB.')end;return b('Ğ£ ')..a.dollars(q.m)..b('GöjãNVZJLAÕÙJ.')end},
{{'t×Î ÔEpiq $6'},function(c,q)c.cash=C(0,c.cash-q.m-6);g.lock=z()+360;return b('Ğ£ ')..a.dollars(q.m)..b('GùópiÌdO IUF HWHR×Xu.')end},
{{'÷EÎ^jJø'},function(c,q)if g.rep>=15 then return b('ıAPAÁ zXjKP,BpY ûÃ=Juí')end;c.cash=C(0,c.cash-q.m);return b('Ğ£JøQ~Czãá.')end}}},
st_ghost={t={'ù '},x={'Ğ¢rFõòÊBoWMLÉëVyGîİ[JLDfõ^Z.'},o={{{'úÚNKeB'},function(c)local i=N(c.cash,40);c.cash=c.cash-i;c.mood=L((c.mood or 60)+12,0,100);c.stress=L(c.stress-15,0,100);return b('îR×J ')..a.dollars(i)..b('QKPõGĞ§yB&J ÖÒ.')end},
{{'îÎLpF'},{health=-6,mood=4,cash=-4},{'ÿJAÁWEVÑHS.'}},{{'À+ÖBQT'},function(c)aC.openCase(t.S(a.hero)or 1,b('Ğ¯MBQT'),20,40,2);c.stress=L(c.stress-40,0,100);return b('÷f@o*^JÉõGîAPóÊJu,^Bz.')end}}},
st_vend={t={'úOÆAË'},x={'ùõARTAO Me,RÁÙA MÌE[GöwRfÁ.'},o={{{'Ğ£[+FCPó'},function(c)if v(100)<=35+a5()then U(6);return b('ıjÄ MCPP@J.')end;c.health=C(5,c.health-22);return b('Ğ¢AyL [J.')end},
{{'ÿ~ÎpÈq $40'},{cash=-40,stress=-6},{'öé~Jò]BoXG÷ÊrZTd].'}},{{'Ğ£F^Ar'},{stress=6},{'Ğ§i[QçE@FõA[d ÔEÒÈ*õ.'}}}},
st_kid={t={'Ğ£'},x={'Ğœ*ŞM OK=øÖİËhAdGñ]+WHjVI I@GĞ¢I@APÙJ.'},o={{{'úNA YpjÔ'},{mood=10,honor=3},{'Ğ£Şo*UøBE~,DVŞJu JÊ GĞ£ŞJu.'}},
{{'ÀFòËpÅ'},function()U(2);return b('ÿÅRÉ&LLIRÅ.')end}}},})local function bs(c)if not c.alive or a.noEvents or M.q[1]or a.jailed and a.jailed()then return end
local h,E=t.S(a.hero),t.city(a.hero)if g.ghost and z()>=g.ghost then g.ghost=nil;M.push('st_ghost',{});return end
if g.vend and z()>=g.vend then g.vend=nil;if h then M.push('st_vend',{})end;return end
if not h or E.ghost or not E.d or z()<(g.hit or 12)then return end
local bn=7-E.d.safe
if bn<=0 then return end
if c.cash>=4 and v(1000)<=w(bn*1.5*((g.turf[h]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
g.hit=z()+25;M.push('st_hit',{m=N(120,C(3,w(c.cash*(15+v(20))/100)))})
elseif(c.housing=='own'or c.housing=='rent')and c.cash>=10 and z()>(g.lock or 0)and v(1000)<=bn then
g.hit=z()+25;M.push('st_home',{m=N(90,C(3,w(c.cash*0.2)))})end
end
local function az(c,bC)for f,y in pairs(g.heat)do local i=y-(bA(t.S(a.hero))==f and 3 or 8);g.heat[f]=i>0 and i or nil end
if not c.alive then return end
local T=0
local by=a.jailed and a.jailed()for h,y in pairs(g.turf)do
T=T+m.income(h)if by or#g.gang==0 or t.S(a.hero)~=h then y=y-(#g.gang>0 and z()%14<7 and 0 or 1)elseif y>=100 then y=101 end
g.turf[h]=y>0 and N(100,y)or nil
end
for h in pairs(g.cop)do local f=4+t.Cities()[h].class*4;if c.cash>=f then c.cash=c.cash-f else g.cop[h]=nil end end
local aK=0;for J,n in ipairs(g.gang)do aK=aK+3+P(n.s/8)end
if by then aK=0;for J,n in ipairs(g.gang)do n.l=n.l-1 end end
g.inc=T-aK
if c.cash+T>=aK then c.cash=c.cash+T-aK else c.cash=0;for J,n in ipairs(g.gang)do n.l=n.l-20 end end
for d=#g.gang,1,-1 do local n=g.gang[d];n.l=N(100,n.l+(g.inc>0 and 1 or-2))if n.l<=15 then table.remove(g.gang,d);local ce=v(3)==1;if ce then aC.openCase(t.S(a.hero)or n.c,b('şTdÒSQÍ*UM'),60,30,5)end
a.log(b('Ğ‘'),n.n..(ce and b('jÁçBf@oõLÓMZAÁ.')or b('jÁdæİÑ‰U.')))end end
local h=t.S(a.hero)if h and not by and not a.noEvents and aI(h)>=55 and v(100)<=aI(h)-45 then
aC.openCase(h,b('ôÃLÊiïo*N]'),80,25,3);ai(h,-30)local o=b('ú~@GtğJBQNJ,KJ +KğwB[.');a.log(b('Àø'),o);if bC then bC.stopReason=o end
elseif g.rep>=10 and h and v(18)==1 and not M.q[1]then M.push('st_kid',{})end
end
local function aw()local c,h=a.person,t.S(a.hero)local E=h and t.Cities()[h];if E and E.ghost then h=nil end
a.header(b('Ğ£ø'),m.title()..(g.kills>0 and b('q^BN ')..g.kills or''))
a.bar(80,b('Ğ˜^jJø'),g.rep,100);a.bar(108,b('öUÛUQJø'),aI(h),100)a.text(16,134,b('Ğ j MÕBIÆB]WZ IUø ÖÒ.'),448,16)
a.tabs({b('ş'),b('Ğ‘'),b('Ğ ')})if not h then a.wrap(b('ö z IÎÇYSGĞ‘ÅdfÆ.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b('ı'),m.pocket)
a.btn(164,206,152,50,b('Ğ›'),m.shoplift)a.btn(320,206,152,50,b('À'),m.mug)local cZ,aA=a.Odds.caught(h,14)a.text(16,259,b('Àõ: ')..cZ..b('  100 Â· ')..a.Odds.why(aA,2),448,15)a.bold(16,277,b('ÿzFAÉwq 2,5É'),448,17)
for d,K in ipairs(bQ)do local o=B(K);a.btn(8+(d-1)%2*236,298+P((d-1)/2)*60,228,54,(a.ru and(o:gsub('^Ğ´','Ğ”'):gsub('^Ğº','Ğš'):gsub('^Ğ¾','Ğ'))or o),function()m.burgle(d)end)end
a.bold(16,424,b('Ğ‘*KXBdÕ'),448,18)
if g.pick then
for d,r in ipairs(bm)do a.btn(8,450+(d-1)*58,464,52,B(r[1]),function()m.big(g.pick,d)end)end
a.btn(8,626,464,52,b('ÀPfÛF'),function()g.pick=nil end)else
for d,u in ipairs(bg)do a.btn(8,450+(d-1)*58,464,52,B(u[1])..b(' Â· õ ')..d..b(' Â·  ')..a.dollars(w(u[3]*1.4)),function()g.pick=d end)end
a.text(16,634,b('ÿjN]BwB&KÚWBUhRTw*Ò.'),448,16)end
elseif a.filter==2 then
local e=206
for d,n in ipairs(g.gang)do
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=n.n,cid=n.c or 1,fem=n.f,craftId=1},n.l<35 and 2 or nil)
a.bold(72,e+6,n.n,200,19);a.text(72,e+32,b(' ')..n.s..b('qAPTF ')..n.l,270,17)a.btn(352,e+7,112,44,b('ö'),function()A.tx(function()table.remove(g.gang,d)end)end);e=e+63
end
a.text(16,e+2,b('Ğ˜HDfJs')..a.dollars(g.inc or 0)..b('Qzwz'),448,17);e=e+28
if#g.gang<5 then
for J,n in ipairs(m.recruits(h))do if e<620 then
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=n.n,cid=n.c,fem=n.f,craftId=1})a.bold(72,e+6,n.n,200,19);a.text(72,e+32,b(' ')..n.s..b('q ÁACT'),270,17)
a.btn(332,e+7,132,44,b('ö Â· ')..a.dollars(n.s*2),function()m.hire(n)end);e=e+63 end end
end
else
local as,be=m.boss(h);local y=g.turf[h]or 0
a.bar(214,t.title(E),y,100)local e=a.wrap(y>=100 and b('ñEAGtMÊ ÍuL õêéKz,DHÇB+.')or b('Ğ¥ ø: ')..as..b('GĞ•SB~ ')..be..b(',  ')..w(a5()+aJ(c)/2+aP())..'.',246,444,25,3)+8
if y<100 then
a.btn(8,e,464,56,b('îoUF S õÍ'),function()m.fight(1)end)a.btn(8,e+62,464,56,b('şS]+FhRÓÍz'),function()m.fight(2)end)a.btn(8,e+124,464,56,b('Ğ£IF Ô=...'),function()a.confirm(b('tÖ^jN]?'),b('ĞœTQÙFBiGtJødOLMFWòõéBÆ.'),function()m.fight(3)end,b('Ğ˜'))end)
end
e=e+(y<100 and 190 or 6)a.btn(8,e,464,56,g.cop[h]and b('ÀP×FC~ÎjãNØ')or b('ıÎ^ã*UMjãNMq ')..a.dollars(30+E.class*25),m.bribe)e=e+70
for f,r in pairs(g.turf)do if e<650 then a.text(16,e,t.title(t.Cities()[f])..': '..r..b('L 100qBÃ ')..a.dollars(m.income(f)),448,18);e=e+25 end end
if e<640 then a.wrap(b('Ğ¢+ÌE[QAá,LAy^ìEÁjJø.'),e+4,444,22)end
end
a.bottom(a.back)end
A.reg('street',{wire=cG,reset=function()g=ak()end,day_step=bs,week_end=az,
extra=function()return g end,setExtra=function(l)g=ak();for d,y in pairs(l)do g[d]=y end end,deal_cards=function(al)al[#al+1]={b('Ğ£ø: ')..m.title(),function()if g.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aw,burgle=cF},
})
end
do
local a=A.V
local P,N,C,w,L,bZ=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local b,aa=a.L,a.roll
local t,bh,V,M,ar,G,aq=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local ab,aj,ad,v=aq.G,aq.act,aq.finish,M.dice
local function B(y)return b(y[1],y[2])end
local function z()return a.elapsed or 0 end
local m={}a.Gigs=m
local g={day=-1,n=0}function m.get()return g end
local function b0(i)return G.has('eye')or G.s(6)>=i end
local bS={{'Ş&O ïO'},{'i+^ I@'},{' '},{'i+^Ay'}}
ab.purse={name={'Ğ§ '},how={'öİÔèS ÔËQçÄ,LçÄQHOhGt=õ[oWZUoQÕL UVYÒÁWY[RÜPÁhGĞ¢ÙFQAÕRyTGĞ¢I@éÁÉPæK=øF ÔÕ.'}}
function ab.purse.new(f,Z)local i=3+(Z>=2 and 1 or 0)+(Z>=3 and v(2)-1 or 0)f.p={};for d=1,i do f.p[d]=v(3)end;f.p[v(i)]=4;if i>=5 then local d=v(i);f.p[d]=4 end
f.need,f.got,f.al,f.i,f.left,f.h,f.who=3+(Z>=2 and 1 or 0),0,0,v(i),12+(G.has('pick')and 2 or 0),{},v(9999)
f.h[1]=f.p[f.i]end
local function b3(f)f.i=f.i%#f.p+1;f.left=f.left-1;f.h[#f.h+1]=f.p[f.i];if#f.h>8 then table.remove(f.h,1)end
if f.left<=0 and f.got<f.need then f.quit=1;ad(0,b('À+Á I@LjÁìÒÁANB ÔT.'))end end
function ab.purse.draw(f,e)local b4=f.p[f.i]a.card(8,e,180,196);a.Face.who(16,e+10,1.55,{name='m'..f.who,cid=1,fem=false,age=25+f.who%45},f.al>=50 and 2 or nil)local _,ao,W=250,e+92,w(54*f.got/f.need)for d=0,2 do a.box(_+40+d,ao-W-16+d,100-d*2,80-d*2)end
a.ink(_+82,ao-W-4,16,10);a.cut(_+86,ao-W-1,8,4)a.cut(_,ao,190,100);for d=0,1 do a.box(_+d,ao+d,188-d*2,100-d*2)end
for d=0,15 do a.ink(_+8+d*11,ao+8,6,2)end;for d=0,7 do a.ink(_+8,ao+14+d*11,2,6);a.ink(_+178,ao+14+d*11,2,6)end
for d=0,8 do a.line(_+24+d*16,ao+92,_+34+d*16,ao+78)end
e=e+208
a.bold(16,e,b('÷ ')..B(bS[b4]),448,23)local E={};for d=1,#f.h do E[d]=B(({{''},{''},{''},{'öĞ«'}})[f.h[d]])end
a.wrap(b('Ğ‘: ')..table.concat(E,', ')..'.',e+32,444,22,2)
if b0(7)then a.text(16,e+80,b('Ğ“~QM@O:K*V')..B(bS[f.p[f.i%#f.p+1]])..'.',448,17)end
a.bar(e+106,b('tÕrU'),f.al,100)a.text(16,e+134,b('ş I@ ÔÕs')..f.left..b('qÊÙH ')..f.got..'/'..f.need,448,18)
e=e+168
a.btn(8,e,228,70,b('Ğ¢'),aj(function()if b4==4 then f.al=f.al+C(18,62-G.s(3)*4-(G.has('soft')and 10 or 0))else f.al=f.al+3 end
f.got=f.got+1
if f.al>=100 then ad(0,b('Ğ•S ÄM^Ï~AGûöQi?ü öÄB&XRe ÖÔ.'));return end
if f.got>=f.need then ad(f.al<15 and 3 or f.al<55 and 2 or 1,b('ıÒÁBU Ô=GÀEÔëQ~S[+Ayp HWHÊQÙJu.'));return end
b3(f)end))a.btn(244,e,228,70,b('ùõ'),aj(function()f.al=C(0,f.al-8);b3(f)end))
a.btn(8,e+76,464,56,b('úHÖBCNá ÄMá'),aj(function()f.quit=1;ad(0,b('îCPfÛJGĞ­H HVråX.'))end))end
ab.lock={name={'ÿ'},how={'ı ÖÑ„BHË^B]Êo,Ü 1w 4GtUÛVÖÑ„ MULİoQPÙFGÿiBMO,BY*Y ÖÑ„HBHËAPT,òÇBMO MÅGtÅìãõh.'}}
function ab.lock.new(f,Z)f.a,f.s,f.h={},{},{};for d=1,Z>=2 and 4 or 3 do f.a[d]=v(4);f.s[d]=1 end;f.left=(Z>=2 and 7 or 6)+(G.s(3)>=7 and 1 or 0)+(G.has('pick')and 2 or 0)end
function ab.lock.draw(f,e)local i=#f.a;local x=64;local bf=20
a.box(8,e,300,250);a.box(11,e+3,294,244)
for d=0,11 do a.line(12,e+8+d*20,20,e+4+d*20)end
for d=1,i do
local l=bf+(d-1)*70+8;local W=f.s[d]*30
a.box(l,e+14,x-12,200)local H=e+18;local aQ=e+190-W
for r=0,5 do local q,u=H+(aQ-H-26)*r/6,H+(aQ-H-26)*(r+1)/6;a.line(l+6,w(q),l+x-20,w(u));a.line(l+x-20,w(u),l+6,w(u))end
a.ink(l+8,aQ-22,x-28,22);a.box(l+8,aQ,x-28,22+W);a.cut(l+14,aQ+4,x-40,12)a.bold(l,e+220,tostring(f.s[d]),x-12,20,true)a.hit(l-6,e+6,x+4,240,aj(function()f.s[d]=f.s[d]%4+1 end),'pin '..d)end
a.text(318,e,b('À: ')..f.left,150,20)
for d=1,#f.h do a.text(318,e+24+(d-1)*25,table.concat(f.h[d],' ',1,i)..'  =  '..f.h[d][i+1],150,19)end
e=e+262
a.text(16,e,b('÷I@sHİÃ@JLBY*YBHXAPT.'),448,16)if f.tip then a.text(16,e+24,f.tip,448,17)end
a.btn(8,e+52,464,72,b('tPÙF'),aj(function()local X=0;for d=1,i do if f.s[d]==f.a[d]then X=X+1 end end
local D={};for d=1,i do D[d]=f.s[d]end;D[i+1]=X;f.h[#f.h+1]=D;f.left=f.left-1
if#f.h>9 then table.remove(f.h,1)end
if X==i then ad(f.left>=3 and 3 or f.left>=1 and 2 or 1,b('Ğ©WÖLAJóGúÏH.'));return end
if f.left<=0 then ad(0,b('úMBXÛ~uAÙ+GĞ¢PpiÇÜEOL Ô.'));return end
f.tip=nil
if b0(7)and X>0 and v(2)==1 then for d=1,i do if f.s[d]==f.a[d]then f.tip=b('À*øÉNõ:APTBHË ÖÑ„ ')..d..'.';break end end end
end))a.btn(8,e+130,464,54,b('Ğ‘'),aj(function()f.quit=1;ad(0,b('ÿiR×héB]ÁÈÚU.'))end))end
local bk={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'},{'......','.##.##','......','.#.#.#','......','...D..'}}
ab.shelf={name={'Ğ›'},how={'Ğ¥ ÔËQ ~QçÄGĞ¢MáQMZTWØ[RBi+,QÅpÏ@õRGúêA ,Rê SG÷Pow ÁAÑ‰LÊêoAKPGtÁou^ ~ZAHEÓ,LAÁ.'}}
local function cl(f,l,e)local D=bk[f.m][e];return not D or l<1 or l>6 or D:sub(l,l)=='#'or e==6 and D:sub(l,l)~='D'end
local function ck(f,F)F=(F-1)%18+1
if F<=5 then return F,1,1,0 elseif F<=9 then return 6,F-5,0,1 elseif F<=14 then return 6-(F-10),5,-1,0 else return 1,5-(F-15),0,-1 end
end
local function bd(f)local l,e,a6,a7=ck(f,f.at);local Q={}for d=1,3 do local q,u=l+a6*d,e+a7*d;if cl(f,q,u)or u>5 then break end;Q[q*10+u]=true end
return Q,l,e,a6,a7
end
ab.shelf.sees,ab.shelf.wall=bd,cl
function ab.shelf.new(f,Z)f.m=v(2);f.x=bk[f.m][6]:find('D');f.y,f.at,f.g,f.got,f.seen,f.n=6,4+v(4),{},0,0,0
local cg={11,61,31,41,13,33,43,63,23,53}for J=1,3 do local d=table.remove(cg,v(#cg));f.g[d]=true end
f.lv=Z
end
function ab.shelf.draw(f,e)local o=68;local bf=36;local cV=a.oy
local c_,cP,cQ,a6,a7=bd(f)a.text(16,e,b('tQXs')..f.got..b('qpes')..f.seen..b('  2'),448,19);e=e+28
for u=1,6 do for q=1,6 do
local l,H=bf+(q-1)*o,e+(u-1)*o
local aR=bk[f.m][u]:sub(q,q)if u<6 or aR=='D'then
a.box(l,H,o+1,o+1)if aR=='#'then for r=0,3 do a.ink(l+4,H+14+r*15,o-8,3);for O=0,4 do a.ink(l+8+O*12+r%2*3,H+5+r*15,7-O%2*2,9)end end;a.box(l+3,H+3,o-5,o-5)
elseif aR=='D'then a.box(l+14,H+4,40,60);a.box(l+18,H+8,32,24);a.ink(l+46,H+38,4,4)end
local aT=q*10+u
if f.g[aT]then a.box(l+18,H+24,32,26);a.line(l+18,H+34,l+50,H+34);a.line(l+34,H+24,l+34,H+50);a.line(l+26,H+16,l+34,H+24);a.line(l+42,H+16,l+34,H+24)end
if c_[aT]then for r=0,8 do a.ink(l+12+r%3*20,H+12+P(r/3)*20,4,4)end end
if bZ(q-f.x)+bZ(u-f.y)==1 and aR~='#'then a.hit(l,H,o,o,aj(function()f.x,f.y,f.n=q,u,f.n+1
if f.g[aT]then f.g[aT]=nil;f.got=f.got+1 end
if aR=='D'and f.got>0 then ad(f.got==3 and f.seen==0 and 3 or f.got>=2 and 2 or 1,b('ıXY*Ş^KP Ù,ÊéPJKPKGîJ.'));return end
local bN,bO=ck(f,f.at);if bN==q and bO==u then f.bump=true end
f.at=f.at%18+1
local y,bF,bG=bd(f)if y[aT]or bF==q and bG==u or f.bump then
f.bump=nil
if G.hit(L(8+(G.s(3)-5)*4+(G.has('soft')and 12 or 0),0,40))then a.err=b('úBirCi^AyLKÛR^Xï.')else f.seen=f.seen+1;a.err=b('ûĞ§H-HLÑ‰O?ü îÓÛ+@OVX.')end
if f.seen>=2 then ad(0,b('ûĞ oPÊPÚ MÛÆüGĞ›MpÏ~u^CPÁ,ÊAÙ+.'))end
end
end),q..':'..u)end
end
end end
local function ca(q,u,bo,cj,c5)
local l,H=bf+(q-1)*o+34,e+(u-1)*o+34
a.cut(l-15,H-26,30,52)local c={};for d=0,10 do c[#c+1]=w(l+math.cos(d*0.6283)*8);c[#c+1]=w(H-16+math.sin(d*0.6283)*8+cV)end;a.g:polyline(c)if bo then a.ink(l-10,H-6,20,24);a.ink(l-8,H+18,6,8);a.ink(l+2,H+18,6,8);a.ink(l-12,H-24,24,4);a.ink(l-7,H-30,14,7)
else a.box(l-11,H-6,22,26);a.line(l-11,H-6,l+11,H+20);a.line(l+11,H-6,l-11,H+20);a.ink(l-8,H+20,6,6);a.ink(l+2,H+20,6,6)end
if cj then a.ink(l+cj*18-3,H+c5*22-3,7,7)end
end
ca(cP,cQ,false,a6,a7);ca(f.x,f.y,true)e=e+o*6+8
a.text(16,e,b('îAÉÁTGäáo^BfõõçOØ.'),448,17)
a.btn(8,e+26,228,54,b('Ğ–'),aj(function()f.at=f.at%18+1;local y,bF,bG=bd(f)if f.y<6 and(y[f.x*10+f.y]or bF==f.x and bG==f.y)then f.seen=f.seen+1;a.err=b('ûîKT BHoí');if f.seen>=2 then ad(0,b('ûĞ oPÊPÚ MÛÆí'))end end
end))a.btn(244,e+26,228,54,b('Ğ‘EÎpoõ'),aj(function()f.quit=1;ad(0,b('îAPÙJAÁ^QÅL ØJBÅ.'))end))end
ab.load={name={'À'},how={'Ğ¢zïÊPË ETBH*Y,BY*Y^TGîPËVÑ‰Å &WHAåd M iTdJVCfG÷*ÆjæÁÇTSd*Ò.'}}
function ab.load.new(f,Z)f.w,f.on={},{};local i=7+(Z>=2 and 2 or 0)for d=1,i do f.w[d]=6+v(34)end
local bx,T={},0;for d=1,i do bx[d]=d end
for J=1,3+(Z>=2 and 1 or 0)do local d=table.remove(bx,v(#bx));T=T+f.w[d]end
f.cap=T
end
function ab.load.draw(f,e)
local T=0;for d=1,#f.w do if f.on[d]then T=T+f.w[d]end end
local bt=C(0,G.s(1)-5)+(G.has('pack')and 4 or 0)a.bold(16,e,b('À ')..f.cap..b('çq^ ozV')..T..b(' '),448,22)a.text(16,e+28,bt>0 and b('îB*ÆsJUVÇBIÆ,w ')..bt or b('ÀPÄBXÛORu.'),448,17);e=e+58
a.box(30,e+100,400,14);a.box(30,e+8,6,92);a.box(424,e+8,6,92);a.line(430,e+106,470,e+120);a.line(430,e+110,470,e+124)for J,at in ipairs({110,350})do for D=24,30,3 do local c={};for d=0,24 do c[#c+1]=w(at+math.cos(d*0.2618)*D);c[#c+1]=w(e+134+math.sin(d*0.2618)*D+a.oy)end;a.g:polyline(c)end;for d=0,3 do local q,u=math.cos(d*0.7854)*24,math.sin(d*0.7854)*24;a.line(w(at-q),w(e+134-u),w(at+q),w(e+134+u))end end
local l=42;for d=1,#f.w do if f.on[d]then local x=14+f.w[d];if l+x<422 then a.box(l,e+96-x,x,x);a.line(l,e+96-x,l+x,e+96);a.line(l+x,e+96-x,l,e+96)end;l=l+x+3 end end
e=e+176
for d=1,#f.w do local q,u=8+(d-1)%3*156,e+P((d-1)/3)*66;a.btn(q,u,152,60,(f.on[d]and'â— 'or'')..f.w[d]..b(' '),aj(function()f.on[d]=not f.on[d]or nil end));if f.on[d]then a.box(q+4,u+4,144,52)end end
e=e+P((#f.w+2)/3)*66+8
a.btn(8,e,464,66,b('À!'),aj(function()local cc=T-f.cap
if cc>bt then ad(0,b('úuBMZ~ ûIüQf i×GĞ¯Ñ‰ÅQJ,RêB .'));return end
local aU=-cc
ad(aU<=0 and 3 or aU<=f.cap*0.06 and 2 or aU<=f.cap*0.2 and 1 or 0,aU<=0 and b('Ğ“IA IGĞ¥ ozCPåŞ&K@L iãQ ÄØ.')or aU<=f.cap*0.2 and b('şJGùTSÈ×R×XuWÔAÁ & .')or b('tozAGö ÇQØõ.'))
end))end
local a1={{'fair_till',{'ä ÛVZé~Y'},{'Ğ¢SMRH~^ÉyLR×~A MGĞ§yKJÆ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'÷&Î Ï^ Û'},{'÷HWM=LBXWYHÏQiïODV[.'},'load',180,22,1,21,{5,10}},
{'till',{'tUF MI'},{'ıy EO,APÚWS è=,òR HèDViO.'},'till',180,12,0.9,9},{'cart',{'tÄÎ oz'},{'ıøBËWXDO.'},'load',150,22,0.9,21},
{'feast',{'ôTÎ^B@'},{'÷EÌNW+RÑ„ø&LRê &Û[WYHÏBŞ&OAyCzUY.'},'order',210,16,1,20},{'books',{'ÀEPÎBO ~]UM'},{'Ğ›]UQÕr@OWH SRÛÆ@OìGıBYe.'},'ledger',120,8,1,11},
{'key',{'úÏFpiAÕ'},{'÷ÈWõjÁANBD.'},'lock',90,8,0.9,3},{'lost',{'äÖİ'},{'úÄã*TVY*ø Í-HARSEÍGĞ–U Hè,ò Sjè^J.'},'seek',120,14,0.8,8},
{'mow',{'÷ '},{'Ğ›d*WEìEM.'},'field',180,22,0.9,8,{6,9}},{'fence',{'tá+FBf'},{'Ğ§OEÌ]ÓTR GĞ“u iË.'},'truth',120,8,0.8,14},
{'pipe',{'tŞUF ÄAQ@z'},{'öQ@zQ Ñ‰YXØGĞ¥jVXË & Ï.'},'pipes',150,16,1.1,18},{'snow',{'ôæÖKE@'},{'ÀŞÌXÆ,BUjÅ.'},'load',180,22,1,10,{11,3}},
{'cheat',{'ıyBBrH'},{'û÷Ş&dNE,B[K@ÈfeTWIUøQ~üGĞ¥Qá@ORÃá ~Zá.'},'till',150,12,2.2,9,nil,{{'úÛQØoz'},16,14,7}},
{'cook',{'tIÎÉëVU'},{'öçUwTB&FÈeÒWàdXGäXSóLHéfOpI.'},'ledger',120,8,2.6,11,nil,{{'tÍMdÛ'},18,30,10}},
{'safe',{'öÏFìHÅBÑ„'},{'û÷Ñ„ iGtÖGıHI HèÇBí'},'lock',120,12,3,3,nil,{{'ö'},22,40,14}},{'night',{'ù=QÄMdæ^~T'},{'Ğ¯Ñ‰Å ÁL ÖMõGûĞ§yüWS]+ÉXAç.'},'load',180,24,2.4,19,nil,{{'ı'},18,30,12}},
}local function bp(a9)for J,I in ipairs(a1)do if I[1]==a9 then return I end end end
function m.pay(h,I)return C(2,w((bh.meanWeeklyWage(t.Cities()[h])or 20)/5*I[7]))end
function m.offers(h)local Q,ci,ae={},{},a.current()for d=1,12 do
local F=aa(h*37+d,981+z(),#a1);local I=a1[F];local n=I[9]
local br=#Q==3
if not ci[F]and(not n or n[1]<=n[2]and ae>=n[1]and ae<=n[2]or n[1]>n[2]and(ae>=n[1]or ae<=n[2]))and(I[10]~=nil)==br then ci[F]=true;Q[#Q+1]=I;if#Q==4 then break end end
end
if#Q<4 then for J,I in ipairs(a1)do if I[10]and aa(h+z(),985,4)==1 then Q[#Q+1]=I;break end end end
return Q
end
function m.take(a9)local c,h,I=a.person,t.S(a.hero),bp(a9)if not h or not I then return false end
if g.day==z()then a.err=b('ú=QIÃMAKeGÿIwMdOò@.');return false end
if c.energy<I[6]+6 then a.err=b('ùV@&OdENGîou.');return false end
if aq.cur and not aq.cur.stars then a.screen='hands';return false end
if not ar.spend(I[5])then return false end
return A.tx(function()g.day=z();c.energy=c.energy-I[6];c.satiety=C(0,c.satiety-5)
local Z=V.craftLevel(c,I[8])>=45 and 3 or V.craftLevel(c,I[8])>=15 and 2 or 1
return aq.gig(I[4],{id=a9,c=h,lv=Z,dark=I[10]and 1 or nil,back='gigs'})end)end
m.ENDS,m.NAMES={},{}A.mods.street.wire()function m.title(f)local I=bp(f.gig.id);return I and B(I[2])or m.NAMES[f.gig.id]and B(m.NAMES[f.gig.id])or nil end
function m.done(f,R)local s,c=f.gig,a.person
if m.ENDS[s.id]then return m.ENDS[s.id](f,R,s)or''end
local I=bp(s.id);if not I then return''end
g.n=g.n+1
local i=w(m.pay(s.c,I)*({0.25,0.75,1,1.35})[R+1]*(G.has('deft')and 1.25 or 1))if f.quit then i=0 end
c.cash=c.cash+i
local o=i>0 and b('ÿ ')..a.dollars(i)..'. 'or b('ùVZ~ÖJG')local W=({0,1,2,3})[R+1];if W>0 then V.gainCraft(c,I[8],W);o=o..V.craftName(I[8])..' +'..W..'. 'end
if R==3 then c.mood=N(100,(c.mood or 60)+6);if not I[10]then a.Politics.addFame(s.c,2);o=o..b('úAyÌ]G')end end
if I[10]then
local K=I[10];a.Street.name(1)local cT=G.caught(s.c,K[2]+(R==0 and 14 or R==3 and-8 or 0))if G.hit(cT)then a.EduLaw.openCase(s.c,B(K[1]),K[3],K[4],4);a.Politics.addFame(s.c,-6);o=o..b('öàEéÁjãNYóGĞ‘OB.')else o=o..b('ùHDàSÇAÍ.')end
end
a.log(b('tIÃM'),B(I[2])..(i>0 and': '..a.dollars(i)or'')..'.')return o
end
function m.leave(s)a.screen=s.back or(t.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cp={till={''},load={''},order={''},ledger={'ÅABO'},lock={''},seek={''},field={'FdæQHE'},truth={' Á'},pipes={''}}
local function aw()local h=t.S(a.hero);local E=h and t.Cities()[h]if not E or E.ghost then a.screen='map';return end
a.header(b('tIÃÅ'),t.title(E)..b('qwMÈeOh MKe'))local e=a.wrap(g.day==z()and b('äBSğÊÜIÃ&JGÿIQhòóVÛÅ.')or b('Ğ§ ÒBIOWod*VZ~Gú=ÓÃ&AKe.'),72,444,22,2)+8
for J,I in ipairs(m.offers(h))do
a.card(8,e,464,114,function()m.take(I[1])end)a.bold(20,e+8,B(I[2]),330,20);a.bold(352,e+8,b(' ')..a.dollars(w(m.pay(h,I)*1.35)),112,19)a.wrapAt(B(I[3]),20,e+36,436,21,2)local p=I[5]/60;a.text(20,e+88,(p%1==0 and P(p)or P(p)..(a.ru and',5'or'.5'))..b('ÉqdEF -')..I[6]..' Â· '..B(cp[I[4]])..(I[10]and b('qQÛõs')..G.caught(h,I[10][2])..'%'or''),440,16)
e=e+119
end
a.btn(8,622,464,56,b('÷æ=ÓÃ&'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function bs()local f=aq.cur;if f and f.gig and not f.stars and z()>=(f.day or 0)+1 then f.quit=1;aq.finish(0,b('örÊX,LKXÓ@JXuBi.'));aq.cur=nil end end
local function az(c,bC)local h=t.S(a.hero);local E=h and t.Cities()[h]if not c.alive or not E or E.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and c.cash<6 and c.health>15 then
local i=C(5,w((bh.meanWeeklyWage(E)or 20)*(0.3+G.s(1)*0.02)))
c.cash=c.cash+i;c.energy=C(10,c.energy-12)if z()>=(g.poor or 0)then g.poor=z()+28;a.log(b('ÀÁÑ‰'),b('şeÇR×XuGôÄJASÆp ')..a.dollars(i)..b('ADfõGä z @&O,^ÈDO.'))end
end
if c.cash<12 and c.health<45 and z()>=(g.bed or 0)then
g.bed=z()+35;c.illness=C(0,(c.illness or 0)-2);V.heal(c,22)a.log(b('Ğ‘*UøKdfÆ'),b('÷fÜJAyAdå~ÙõC~GĞ›ã ÅYLBESFõ.'))
end
end
A.reg('gigs',{week_end=az,reset=function()g={day=-1,n=0}end,day_step=bs,extra=function()return g end,setExtra=function(l)g={day=-1,n=0};for d,y in pairs(l or{})do g[d]=y end end,deal_cards=function(al)local h=t.S(a.hero);if h and not t.Cities()[h].ghost then al[#al+1]={b('tIÃÅ:wM^BSğ'),a.go('gigs')}end end,
screens={gigs=aw},})
end
do
local a=A.V
local P,N,C,w,L=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aa=a.L,a.roll
local t,V,M,ar,G=a.World,a.Hero,a.Scene,a.Week,a.Odds
local v=M.dice
local function B(y)return b(y[1],y[2])end
local function z()return a.elapsed or 0 end
local m={}a.Ring=m
local g
local function ak()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
g=ak()function m.get()return g end
local af={{{'Ğ‘'},{'ÀPãÅ,BLÌGĞ¦edNÏ.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'ıÁWZ@WàNÆCI~GĞ¦eB*Æ.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘AQ@z'},{'Ğ‘æCILdæAIãGÀ~AEWZKPõQJø.'},{1.1,1,0.9},1,1.3,3},
}m.KIND=af
local bi={{{'÷eARM'},{'ÅBğ,İÖUMÇAË'}},{{'À ÷'},{'åËAÁWHQÁQ ÄÅ'}},{{'t&* Ğ u'},{'ZÇSdzõABÅÓ='}},
{{'Ğ“ Ğ¢'},{'iË,QHÉHBŞ&Oj[Ï'}},{{'Ğœ*U Ğ–PT'},{'^RjWSïÇBË'}},{{'Ğœ Ğ¯'},{'MãOhKè^BÒ'}},
{{'ıø Ğ“'},{'ÕE@Oh &WHC*øQH^Ô'}},{{'Ğœ Ğ“'},{'PfdLğOh'}},{{'Ğ§ Ğ– Ğœ'},{'EIRêÓWy'}},
}local bU={{{'Ğ‘NÏj['},{'÷*Æj['},{'ÿÑ‰'},{'Ğ£'}},{{'ÿ'},{'Ğ‘'},{'Ğ£'},{'ö'}}}local cw={{'[hAPÁ^òM'},{']ËCzKzY^Z'},{' XÖLAÙÌX'},{'MŞ@OhLBi+^A ÄÅ'}}
local function bE(k)return k.k==2 and bU[2]or bU[1]end
function m.foe(ag)local i=N(9,g.r[ag]+1);return i,bi[i],2+i*1.05+(ag==3 and 0.5 or 0)end
function m.prize(h,ag)local i=m.foe(ag);local c6=a.Civic.meanWeeklyWage(t.Cities()[h])or 20;return C(3,w(c6/5*(0.8+i*0.45)*af[ag][6]*(0.8+G.s(5)*0.04)))end
function m.can(ag)local c,h=a.person,t.S(a.hero);local E=h and t.Cities()[h]if not E or E.ghost then return false,b('şIFh ÍuÇBç.')end
if E.class<af[ag][4]then return false,b('Ğ ïAßHÌEÍDO.')end
if z()-g.last<5 then return false,b('÷ğÅ Ñ‰ÁÇBJGşÚwds').. 5-(z()-g.last)..'.'end
if c.inj then return false,b('÷ IiÇÊN.')end
if c.health<45 then return false,b('öIjKP MãOÌX]sÕEÈeV45.')end
if c.energy<35 then return false,b('ùT Ôd 35dEN.')end
return true
end
function m.start(ag,aY)local X,n=m.can(ag);local c,h=a.person,t.S(a.hero)if not X then a.err=n;return false end
aY=aY or 0
if c.cash<aY then a.err=b('ùV@&O^B&Ø.');return false end
if not ar.spend(120)then return false end
return A.tx(function()local i,av,bD=m.foe(ag)local cB=V.craftLevel(c,24)c.cash=c.cash-aY;c.energy=c.energy-22;g.last=z()g.f={k=ag,c=h,n=i,lv=bD,st=aY,pay=m.prize(h,ag),rd=1,ex=1,hp=60+G.s(2)*5+G.s(1)*2,br=50+G.s(2)*6,ehp=w(60+bD*7),ebr=w(50+bD*6),pt=0,ept=0,cr=cB,
say=B(av[1])..b(': ')..B(av[2])..'.'}g.f.mh,g.f.mb,g.f.meh,g.f.meb=g.f.hp,g.f.br,g.f.ehp,g.f.ebr
m.think();a.screen='fight';return true
end)end
function m.think()local k=g.f
local aZ=k.ebr<25
k.m=aZ and({3,3,1,4})[v(4)]or({1,1,2,2,2,3,4,k.ehp<k.meh*0.4 and 3 or 1})[v(8)]
k.tl=v(100)<=L(44+G.s(6)*5+(G.has('eye')and 12 or 0)-k.n*2,40,96)and k.m or v(4)end
local cu={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local bP={7,13,-9,5}function m.act(n)local k,c=g.f,a.person
if not k or k.over then return false end
return A.tx(function()local x=af[k.k][3]local d=cu[n][k.m]local q,u=d[1],d[2]if n==4 and G.has('duck')and k.m~=4 then u=u*0.4;q=q+0.15 end
local ah=(G.s(1)*x[1]+G.s(3)*x[3]+G.s(2)*0.3*x[2])*0.95+k.cr/14+3
local bu=k.lv*2.15+4
if k.br<15 then ah=ah*0.6 end;if k.ebr<15 then bu=bu*0.6 end
if G.has('fist')then ah=ah*1.25 end
q,u=w(q*ah*(80+v(40))/100),w(u*bu*(80+v(40))/100*(1-(G.s(3)-5)*0.03))k.ehp,k.hp=C(0,k.ehp-q),C(0,k.hp-u);k.pt,k.ept=k.pt+q,k.ept+u
k.br=L(k.br-bP[n],0,k.mb);k.ebr=L(k.ebr-bP[k.m],0,k.meb)local cN=a.lower(B(bE(k)[k.m]))k.say=b('ö: ')..a.lower(B(bE(k)[n]))..b('. ú: ')..cN..'. '..(q>0 and u>0 and b('ş×XuRÃs ')..q..b(',  ')..u..'.'or q>0 and b('À! Ğ• -')..q..'.'or u>0 and b('ÀENJs-')..u..'.'or b('ÀJM rOAPÙFKe.'))
if k.ehp<=0 then return m.over(true,true)elseif k.hp<=0 then return m.over(false,true)end
k.ex=k.ex+1
if k.ex>5 then k.ex=1;k.rd=k.rd+1;k.br=N(k.mb,k.br+18+G.s(2)*2);k.ebr=N(k.meb,k.ebr+24);k.hp=N(k.mh,k.hp+G.s(2))if k.rd>3 then return m.over(k.pt>k.ept,false)end
k.say=k.say..b(' Ğ“. Ğ  ')..k.rd..'.'end
m.think();return true
end)end
function m.yield()if not g.f or g.f.over then return false end;return A.tx(function()return m.over(false,false)end)end
function m.over(aB,bz)local k,c=g.f,a.person
local o
k.over,k.win=true,aB
a.Politics.addFame(k.c,k.k<3 and(aB and 3 or 1)or 0)V.gainCraft(c,24,aB and 3 or 1);G.grow(k.k==2 and 1 or 3,8);G.grow(2,6);G.xp(aB and 8+k.n*4 or 5)local bv=w((1-k.hp/k.mh)*26*af[k.k][5]*(G.has('nine')and 0.7 or 1))c.health=C(6,c.health-bv)
if aB then
g.w=g.w+1;g.r[k.k]=N(9,g.r[k.k]+1);local i=k.pay+k.st*2;c.cash=c.cash+i;g.won=g.won+i
c.mood=N(100,(c.mood or 60)+12)o=(bz and b('ú zËLBŞ&O ~G')or b('÷QğA ÄØG'))..b('ö ')..a.dollars(i)..'.'
if k.n==9 and not g.ch[k.k]then g.ch[k.k]=true;if a.Past then a.Past.add((k.k==3 and b('ÀPóAQ@~BIÆs')or b('Ğ§BIÆs'))..a.lower(B(af[k.k][1]))..'.',true)end;o=o..b(' ö !')end
else
g.l=g.l+1;if g.r[k.k]>0 and v(2)==1 then g.r[k.k]=g.r[k.k]-1 end
local i=k.k<3 and w(k.pay*0.3)or 0;c.cash=c.cash+i
o=(bz and b('tHXRMZhdJèWàÊKÛJG')or b('÷QğÉõ ÄØG'))..(i>0 and b('ÿ  ')..a.dollars(i)..'.'or'')
if bz and v(100)<=20+k.n*3+(k.k==3 and 20 or 0)-(G.has('nine')and 15 or 0)and a.Body then local n=a.Body.hurt(c,({'ribs','head','arm'})[v(3)],b('Ğ‘pYŞhÓÒWàj[.'));if n then o=o..' '..n end end
end
if bv>0 then o=o..b(' ÿ -')..bv..'.'end
if k.k==3 then
if a.Street then a.Street.name(aB and 2 or 1)end
if G.hit(P(G.caught(k.c,8)/2))then a.EduLaw.openCase(k.c,b('ùZYÆVÃ'),w(20+k.pay),8,5);o=o..b(' ú~@! öCPJWOB.')end
end
a.log(B(af[k.k][1]),B(bi[k.n][1])..': '..(aB and b('')or b(''))..'.')k.say=o
return true
end
M.add({ring_fix={t={'ÀfXèUCPfd'},x={'Ğ§XCOBïELÉëáKeïáGûöBÃ  èAAHEÓÍGö {n}GĞ•JDVèWèAAreí'},o={
{{'ö  '},function(c,q)c.cash=c.cash+q.m;g.l=g.l+1;g.last=z();for d=1,3 do g.r[d]=C(0,g.r[d]-1)end;a.Politics.addFame(t.S(a.hero),-6);c.mood=C(0,(c.mood or 60)-12);return b('îjJçI]GĞœ*ŞM^ ïÁVZ~M,RB&^AyC&.')end},
{{'úMZFh'},function(c)a.Politics.addFame(t.S(a.hero),4);if G.hit(G.prey()/3)then c.health=C(8,c.health-16);return b('öAreAyANOJAEÁGÿHABÃÊQfJ.')end;return b('úQCzãáLQ×^Ay.')end},
{{'öFKeLQfÎ'},function(c,q)if G.hit((G.fight(38)))then c.cash=c.cash+q.m*2;g.w=g.w+1;g.last=z();if a.Street then a.Street.get().vend=z()+4+v(8)end;return b('îQfJLAJK@GùõQR=áçH-HwS iã.')end;c.health=C(8,c.health-18);g.l=g.l+1;g.last=z();return b('öyQJÉNT,LßHRÚAS.')end}}}})
local function az(c)if not c.alive or a.noEvents or M.q[1]or g.w<3 or z()-g.last>40 or not t.S(a.hero)then return end
if v(9)==1 then local i=15+g.w*4;M.push('ring_fix',{n=a.dollars(i),m=i})end
end
local cm={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local function b_(l,e,K,bb,bo)local O=bb==4 and-16 or bb==2 and 10 or bb==3 and-4 or 0
local S=cm[bb]local function ac(b7,c3,cy,cX,b5)local bI={}local function b2(r)if b5==1 then a.ink(r[1],e+r[3],r[2],r[4])else a.cut(r[1],e+r[3],r[2],r[4])end end
for D=c3,cy,2 do
local o={}for d=1,#b7 do
local r=b7[d];local q,u
for i=0,8 do
local E=i/8;local cC=r[2]+(r[5]-r[2])*E;local p=D-cC;local bc=r[3]+(r[6]-r[3])*E+cX
if p*p<bc*bc then local x=(bc*bc-p*p)^0.5;local at=r[1]+(r[4]-r[1])*E;if not q or at-x<q then q=at-x end;if not u or at+x>u then u=at+x end end
end
if q then o[#o+1]={q,u}end
end
table.sort(o,function(c4,y)return c4[1]<y[1]end)local i,F=1,0
while i<=#o do
local q,u=o[i][1],o[i][2]while o[i+1]and o[i+1][1]<=u do i=i+1;u=C(u,o[i][2])end
i=i+1
local _,x=w(K>0 and l+q or l-u),C(1,w(u-q))F=F+1
if b5<3 then
local r=bI[F]if r and r[3]+r[4]==D and math.abs(r[1]-_)<=1 and math.abs(r[2]-x)<=2 and r[4]<8 then r[4]=r[4]+2
else if r then b2(r)end;bI[F]={_,x,D,2}end
elseif D%6==0 then local H=C(2,w(x*0.42));a.ink(K>0 and _ or _+x-H,e+D,H,1)end
end
end
for J,r in pairs(bI)do b2(r)end
end
local aV={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,O*0.5,30,15},{O*0.5,30,15,O,6,18},{O-8,2,9,O+12,2,9},{O+2,-6,8,O*1.2+6,-20,7},{O*1.3+7,-32,15,O*1.3+11,-22,10},{O*1.3+21,-27,3,O*1.3+24,-24,3}}
local a3={{S[7]+O,S[8],9,S[9]+O-4,S[10],7},{S[9]+O,S[10],11,S[9]+O+4,S[10],11}}local aO={{S[1]+O,S[2],10,S[3]+O,S[4],7},{S[3]+O,S[4],7,S[5],S[6],6},{S[5],S[6],12,S[5]+5,S[6],11}}if bo then
ac(a3,-20,30,2,2);ac(a3,-20,30,0,1)ac(aV,-50,144,2,2);ac(aV,-50,144,0,1)
ac(aO,-36,32,3,2);ac(aO,-36,32,0,1)for d=0,5 do a.cut(l+(O*0.6-14+d)*K-(K<0 and 10 or 0),e+12+d*5,10,1)end
a.cut(l-16,e+48,32,3);a.cut(l+14*K-1,e+54,3,18);for d=0,3 do a.cut(l+17*K-(K<0 and 6 or 0),e+74+d*5,6,1)end
a.cut(l+w(O*1.3+15)*K-2,e-32,4,2)
for d=0,3 do a.cut(w(l+(S[5]+2)*K)-4,w(e+S[6]-7+d*2),7-d,1)end
else
ac(a3,-20,30,2,1);ac(a3,-20,30,0,2)ac(aV,-50,144,2,1);ac(aV,-50,144,0,2);ac(aV,-14,138,-1,3)a.ink(l-15,e+50,30,22)a.ink(l+w(O*1.3+15)*K-2,e-33,4,3)
local b6=l+w(O*1.3+4)*K;for d=0,11 do local x=P((225-(14-d*2)^2)^0.5);local H=d<4 and x*2-d*2 or 12-d;a.ink(K>0 and b6+2-x or b6-2+x-H,e-46+d*2,H,2)end
ac(aO,-36,32,2,1);ac(aO,-36,32,0,2);ac(aO,-36,32,-1,3)end
end
local function cH()local k=g.f
if not k then a.screen='ring';return end
local av=bi[k.n]a.header(B(af[k.k][1]),k.over and(k.win and b('')or b(''))or b(' ')..k.rd..b('L 3qB@M ')..k.ex..b('  5'))a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,B(av[1]),224,18)
local function a4(l,e,y,n,br)a.box(l,e,220,14);local i=w(216*y/C(1,n));if br then a.ink(l+2,e+2,i,10)else for r=0,i-2,4 do a.ink(l+2+r,e+2,2,10)end end end
a4(16,90,k.hp,k.mh,true);a4(244,90,k.ehp,k.meh,true);a4(16,108,k.br,k.mb);a4(244,108,k.ebr,k.meb)
a.text(16,124,b(' ')..k.hp..b('qKUV')..k.br,220,15);a.text(244,124,b(' ')..k.ehp..b('qKUV')..k.ebr,224,15)for D=0,11 do for d=0,7 do local p=D<7 and(49-(D*2-6)^2)or 0;local x=D<7 and(p>0 and p^0.5 or 2)or 8+(D-7)*4;local r=D+d%3*2;if r<13 then a.ink(40+d*57-x,158+r*2,x*2,2)end end end
if k.k~=2 then for d=0,2 do a.ink(12,196+d*34,456,3)end;a.ink(12,186,8,206);a.ink(460,186,8,206)end
a.ink(8,392,464,4);for d=0,22 do a.line(10+d*20,410,26+d*20,398)end
b_(162,248,1,k.pose or 3,true);b_(318,248,-1,k.over and 3 or k.tl,false)if k.over then
a.wrap(k.say,424,444,27,6)
a.btn(8,610,464,70,b('Ğ£ÖLp~'),function()A.tx(function()g.f=nil end);a.screen='ring'end);a.backFn=function()A.tx(function()g.f=nil end);a.screen='ring'end;return
end
local e=a.wrap(k.say,416,444,22,3)a.bold(16,486,b('÷ ')..B(cw[k.tl])..'.',448,18)
for d,i in ipairs(bE(k))do a.btn(8+(d-1)%2*236,514+P((d-1)/2)*60,228,54,B(i),function()k.pose=d;m.act(d)end)end
a.btn(8,638,464,48,b('÷'),m.yield)a.bottom(function()a.err=b('Ğ˜ +ïÊÔQVSï.')end)
end
local function aw()if g.f then a.screen='fight';return end
local h=t.S(a.hero);local E=h and t.Cities()[h]if not E or E.ghost then a.screen='map';return end
a.header(b('Ğ‘'),b(' ')..g.w..b('qQIèU ')..g.l..(g.won>0 and b(' Â·  ')..a.dollars(g.won)or''))
a.text(16,68,b('÷ ')..G.s(1)..b('qÊTJ]F ')..G.s(2)..b('q XYF ')..G.s(3)..b(' Â·  ')..V.craftLevel(a.person,24),448,17)local e=94
for d,r in ipairs(af)do
local i,av,Z=m.foe(d);local X,n=m.can(d)
a.card(8,e,464,172);a.Face.who(14,e+8,0.72,{name='foe'..i..d,cid=1,fem=false,age=22+i*2,craftId=3})a.bold(104,e+8,B(r[1])..(g.ch[d]and b('qÊÉ')or b(' Â·  ')..i..b('  9')),360,19)a.wrapAt(B(r[2]),104,e+34,356,19,2)
a.text(104,e+76,B(av[1])..b(', Ñ‰ ')..w(Z)..b('qé ')..a.dollars(m.prize(h,d)),360,16)if X then
a.btn(14,e+106,222,58,b('ö'),function()m.start(d,0)end)local aL=C(2,P(N(a.person.cash,m.prize(h,d)*2)))
if a.person.cash>=2 then a.btn(244,e+106,222,58,b('÷  ')..a.dollars(aL),function()m.start(d,aL)end)end
else a.wrapAt(n,20,e+112,436,22,2)end
e=e+180
end
a.text(16,e+4,b('Àz^Z =ËB*Æj[GĞ£ï@o.'),448,15)
a.bottom(a.back)end
A.reg('ring',{reset=function()g=ak()end,week_end=az,extra=function()return g end,setExtra=function(l)g=ak();for d,y in pairs(l or{})do g[d]=y end;for d=1,3 do g.r[d]=g.r[d]or 0 end end,deal_cards=function(al)local h=t.S(a.hero);if h and not t.Cities()[h].ghost then al[#al+1]={b('Ğ‘WÃLdAQ@z'),a.go('ring')}end end,
screens={ring=aw,fight=cH},})
end
