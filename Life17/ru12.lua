local B=L17
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,cH,X,Q,aq,cG,b9=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local ao=25
local l
local function ak()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
l=ak()local n={}a.Band=n
function n.get()return l end
local aS={{{'ùGÈCwO'},0,2100},{{'öMiAGô'},0,1950},{{'şV+ht'},1850,2100},{{'ş'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞhTdw'},1955,2100},{{'Ğ­G]dT'},1980,2100},
}local bx={{''},{''},{''},{''},{''},{''},{''}}local ag={{''},{''},{''}}local by={{'Ğ¢ArY]'},{'ÀO+Jq'},{'÷ïÈRUN'},{'Ğœ=È+O'},{'÷Î=AO'},{'Ğ›ÈCDXá'},{'ö*CO'},{'ÙfeRY'},{'Ğ  '},{'ÀXÈRy'}}
local b7={{'À'},{'Ğœ'},{'÷'},{'ù'},{'Ğ‘'},{'÷'},{'öõÁ'},{'Ğ§'},{'÷'},{'À'}}
local b8={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local am={{{'ùBÌøF Ñ„yì]'},40,0,30,1,0},{{'ıÑ„'},70,3,90,1,0},{{'ı'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}n.HALL=am
function n.fame()local q,t=0,0
for c,y in ipairs(v.Cities())do if not y.ghost then q=q+(l.pop[c]or 0)*y.class;t=t+100*y.class end end
return t>0 and C(q/t*100)or 0
end
function n.rank(r)r=r or n.fame()return r>=60 and b('')or r>=35 and b('Á')or r>=15 and b('f ]õK J')or r>=4 and b('tÈCõø')or b('fÚíÉ]õ')
end
local function aM(d,m)return N(C(d),0,m or 100)end
local function aJ(i,m)if not i or not v.Cities()[i]then return end
l.pop[i]=aM((l.pop[i]or 0)+m)if l.pop[i]==0 then l.pop[i]=nil end
end
n.addPop=aJ
local function dd(i,m)local j,e=v.xy(v.cityHex(i))
for c,y in ipairs(v.Cities())do if c~=i and not y.ghost then
local q,t=v.xy(v.cityHex(c))local cd=(q-j)^2+(t-e)^2>(a.year>=1925 and 144 or 64)if not cd or a.Great and a.Great.mast()then aJ(c,m*(cd and 0.15 or 0.3))end
end end
end
local function aZ(m)for O,h in ipairs(l.m)do h.h=aM(h.h+m)end end
local function aE()return X.craftLevel(a.person,ao)end
local function aY()local o=aE()*0.5;local m=0
for O,h in ipairs(l.m)do m=m+h.s end
if#l.m>0 then o=o+m/#l.m*0.3+l.tie*0.2 else o=o+aE()*0.15 end
if a.Goods and a.Goods.has('music')then o=o+4 end
return N(o/10,0,10)end
n.level=aY
local function bl()local t;for O,o in ipairs(l.songs)do if not t or o.q*10+o.h>t.q*10+t.h then t=o end end;return t end
n.hit=bl
local function a4(m)local d=a.person;if d.energy<m+5 then a.err=b('ùz^H÷]MB~Oë');return true end end
function n.start(V,aQ)return B.tx(function()l.on=true;l.name=V;l.st=aQ;l.day=D()if aE()<8 then X.gainCraft(a.person,ao,8)end
a.log(b('Ğœ'),b('ö   ø   û'..V..'Â».'))
if a.Past then a.Past.add(b('À : û'..V..'Â».'))end
return true
end)end
function n.rehearse()if l.reh==D()then a.err=b('ùBÍYdPS:&Î=AéCDP.');return false end
if a4(14)then return false end
if not aq.spend(120)then return false end
return B.tx(function()local d=a.person
l.reh=D();d.energy=d.energy-14
X.gainCraft(d,ao,aE()<50 and 2 or 1)l.tie=aM(l.tie+5+w(4));aZ(1)for O,h in ipairs(l.m)do if w(3)==1 then h.s=aM(h.s+1)end end
a.err=#l.m==0 and b('öiJòBfHıíÜMfIEyø.')or b('÷JeDI')..l.tie..'.'return true
end)end
function n.compose(c)if a4(18)then return false end
if l.wr and D()-l.wr<6 then a.err=b('÷VBÉHùVdwdoÁKNÖs[').. 6-(D()-l.wr)..'.';return false end
if not aq.spend(180)then return false end
return B.tx(function()local d=a.person
d.energy=d.energy-18;l.wr=D()local y=E(b7[w(#b7)])..' '..E(b8[w(#b8)])local dc=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local u=N(C(1+aE()/16+(d.stats[4]+d.stats[6])/6+dc+w(4)-3),1,10)
if#l.songs>=8 then local J=1;for A,o in ipairs(l.songs)do if o.q<l.songs[J].q then J=A end end;table.remove(l.songs,J)end
l.songs[#l.songs+1]={t=y,k=c,q=u,h=0}X.gainCraft(d,ao,1)a.err='Â«'..y..'Â»: '..(u>=9 and b('CjXMFBLZÚŞ^AÿÁ J.')or u>=6 and b('*dw.')or u>=4 and b('UIêe.')or b('ÁÚÁKßEË.'))
a.log(b('Ğœ'),b('ùVdwd')..'Â«'..y..'Â».')return true
end)end
function n.people(i)local W,ae={},a.year*12+a.current()for c=1,3 do
local o=i*71+c*13
local r=_(o,ae,2)==1
local m=E((r and{{'ú'},{'ù'},{'Ğ '},{'ö'}}or{{'Ğ“'},{'Ğ'},{'Ğœ'},{'Ğ‘'}})[_(o,ae+3,4)])..' '..E(({{'Ğ¨'},{'Ğ“'},{'Ğ›'},{'ö'},{'Ğ‘'},{'÷'}})[_(o,ae+4,6)])
local aN;for O,h in ipairs(l.m)do if h.n==m then aN=true end end
if not aN then W[#W+1]={n=m,f=r,i=_(o,ae+1,#bx),s=15+_(o,ae+2,60),h=70,c=i}end
end
return W
end
function n.hire(h)if#l.m>=4 then a.err=b('öf éCİGHĞ¨tWCÖzpÑ„.');return false end
if h.s>35+n.fame()and h.s>aE()+25 then a.err=b('û÷RË? ıàØ-OHıàBEf Pü.');return false end
return B.tx(function()l.m[#l.m+1]=h;l.tie=I(5,l.tie-12);a.err=h.n..b(' NIRË.');a.log(b('Ğœ'),a.err);return true end)
end
local function bP(c,aH)local h=table.remove(l.m,c);l.tie=I(5,l.tie-10);a.log(b('Ğœ'),h.n..': '..aH);return h end
function n.fire(c)return B.tx(function()bP(c,b('JDMÄ.'));aZ(-6);return true end)end
local ax={
{{'öÅGYCéCHı-Æ&L.'},1},{{'Ğ¢õK ìFõDBSztC O.'},1},{{'ÀioÏÄIÌH÷ìoR Ur & .'},2},
{{'Ğ—MÅSFÓêIEáë'},2},{{'ı-Æ~oKpfHĞ•EÎ=&~oKpÍEf.'},3},{{'ÀÌíJqzLXãHÀ~XãÅJB*FÓÁ ë'},3},
{{'÷æMÁAoP[ûĞæCiìW^Ä?ü ÷.'},4},{{'Ààf&UHĞ—MæKAÁFÆÔ&TUë'},4},
{{'Ğ¢èõK&ËõHùqOCÉLİFÓLõ.'},5},{{'ÀNÔ+ÅoÁ&ÅÛPZHùBÁ DGíR+wO.'},5},
}local b_={{'Ğ‘DÃõFAG'},{'Ğœ=@ÏõFLXÎ'},{'÷'},{'ÀàVhå MZ'},{'Ğ“ÛÏõÅwõ'}}local cF={{'ÀX YKYZHĞ‘Ñ„UøBìøz àUSQr.'},{'ùBL=W~COÆÉU[İÒ&Ï.'},{'Ğ§fijHÀ~Xã êë'},{'Ğ¥~FLZ ]FLZ yAq.'},{'ÀõKHöiŞDENSCGÑ„y.'}}
local cC={{'Ğ‘DJRBDèCM.'},{'Ğœ=@eH÷ÌZHı-ÆÏR yMeD.'},{'÷XELJ^ÎIZFÆÍEJ.'},{'Ğ¨íBEİàEBAË ÜMf.'},{'Ğ“ÛÏõÅwõ DJ^AÉVr.'}}
function n.halls(i)local y=v.Cities()[i];local W={}for c,f in ipairs(am)do if y.class>=f[5]then W[#W+1]=c end end
return W
end
function n.crowd(i,c)local f,d=am[c],l.pop[i]or 0
local bW=c==1 and 0.5 or N(0.3+d/100*0.8-(c-2)*0.07,0.06,1)if l.last[i]and D()-l.last[i]<28 then bW=bW*0.45 end
local y=v.Cities()[i]return I(3,P(f[2],C(f[2]*bW),C((y.live or y.pop)*0.25)))end
function n.play(c)local d,i=a.person,v.S(a.hero)if not i or v.Cities()[i].ghost then return false end
local f=am[c]if#l.songs<2 then a.err=b('ùéi~diC×AwO.');return false end
if l.last[i]and D()-l.last[i]<3 then a.err=b('ĞÑ„AÿÁWCÔÌHşCîÅÃs+^AÖCsÃ.');return false end
if(l.pop[i]or 0)<f[6]then a.err=b('÷õBVKFàEæîC]õ:WéÓ')..f[6]..b(',   ')..(l.pop[i]or 0)..'.';return false end
if d.cash<f[3]then a.err=b('Ğ@BDK')..a.dollars(f[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('Àe[ÌíéCS.');return false end
if a4(26)then return false end
return B.tx(function()
d.cash=d.cash-f[3]local u={};for A=1,5 do u[A]=w(#ax);for K=1,A-1 do if u[K]==u[A]then u[A]=u[A]%#ax+1 end end end
l.gig={c=i,k=c,i=1,q=u,p=0,n=n.crowd(i,c),hall=12+C(aY()),air=70}a.screen='gig';return true
end)end
function n.effect(q)local p,d=l.gig,a.person
if not p.hall then p.hall,p.air=N(20+p.p*5,5,70),60 end
local aF=ax[p.q[p.i]][2]==q
local f=({22,14,10+C(aY()),9+C(d.stats[5]*0.7),p.hall>=60 and 34 or 20})[q]local at=({-28,16,-14,8,-26})[q]if not aF then f=C(f/3)-2 end
if q==1 and p.prev==2 then f=f+9 end
if q==p.prev then f=C(f/2)-2 end
if p.air+at<0 then f=-8 end
return f,at,aF
end
function n.number(q)local p,d=l.gig,a.person
if not p or p.done then return end
B.tx(function()if q==5 then if p.big then a.err=b('Ğ“ÛÏõÅwõ&ÍYdéCJÌ.');return false end;p.big=true end
local f,at,aF=n.effect(q)if p.air+at<0 then p.say=b('÷^WCP^:&^ÄIpN=ÉAJòD.')elseif aF then p.say=E(cF[q])elseif f>4 then p.say=b('Ğ¥õ .')else p.say=E(cC[q])end
f=f+w(5)-3
p.hall=N(p.hall+f,0,100);p.air=N(p.air+at,0,100);p.prev=q;p.p=p.p+(aF and 3 or 0)p.i=p.i+1
if p.i>5 then
local f=am[p.k]local av=N(p.hall/100,0,1)local c9=l.last[p.c]and D()-l.last[p.c]<28
local c_=C(p.n*f[4]/100*(p.k==1 and av*1.6 or 1))
local ai=C(c_/(1+#l.m*0.2))local ab=C(av*(6+p.k*4)*(c9 and 0.3 or 1)*(1-(l.pop[p.c]or 0)/160)-(av<0.3 and 4 or 0))d.cash=d.cash+ai;d.energy=I(3,d.energy-26);d.mood=N((d.mood or 60)+C(av*16-4),0,100);d.stress=N((d.stress or 0)+C(6-av*14),0,100)
aJ(p.c,ab);if ab>0 then dd(p.c,ab)end
l.last[p.c]=D();l.n=l.n+1;l.best=I(l.best,p.n);aZ(av>0.5 and 6 or-4)X.gainCraft(d,ao,2);for O,o in ipairs(l.songs)do o.h=aM(o.h+C(o.q*av*f[2]^0.3/2))end
if a.Politics and ab>2 then a.Politics.addFame(p.c,R(ab/3))end
p.done,p.got,p.up,p.gr=true,ai,ab,av
l.tour[p.c]=D()local m=0;for s,M in pairs(l.tour)do if D()-M>70 then l.tour[s]=nil else m=m+1 end end
if m>=5 then
l.tour={};l.tours=(l.tours or 0)+1
local cr=20+n.fame()*4;d.cash=d.cash+cr;p.tour=cr
for s in pairs(l.pop)do aJ(s,5)end
if a.Past then a.Past.add(b('Ğ“DGÌ[İIîV BYÏÚÖÕ.'))end
end
a.log(b('ıø'),v.title(v.Cities()[p.c])..', '..a.lower(E(f[1]))..b(':  ')..p.n..', +'..a.dollars(ai)..'.')
aq.spend(180)end
return true
end)end
function n.record()local o,d=bl(),a.person
if a.year<1900 then a.err=b('ÀÛDe ÿÁWCoMHĞ—PEwALõKpÌø.');return false end
if#l.songs<4 then a.err=b('şdÛDóAÏiUCwO.');return false end
if l.rd and D()-l.rd<120 then a.err=b('ÀGÛdÛDóíÿÁWCÜÛHş+EV[').. 120-(D()-l.rd)..'.';return false end
if d.cash<60 then a.err=b('÷  $60.');return false end
if v.city(a.hero).class<2 then a.err=b('÷AtIßEæ*Ø.');return false end
return B.tx(function()d.cash=d.cash-60;l.rd=D()local u=0;for O,j in ipairs(l.songs)do u=u+j.q end;u=u/#l.songs*0.5+aY()*0.5
l.recs[#l.recs+1]={t=o.t,q=C(u*10),w=40}
if#l.recs>4 then table.remove(l.recs,1)end
a.err=b('ÀÛDóíû')..o.t..b('üRÛHşY ÁKTõW=QõFLíÁÚİ.')a.log(b('Ğœ'),a.err);return true
end)
end
local function aw()return l.m[1]and l.m[w(#l.m)]end
Q.ext.pop=function(O,F)local s=v.S(a.hero);for c in pairs(l.pop)do aJ(c,F)end;if s then aJ(s,F)end;return b('Ğ˜teDIÃi')..(F>0 and'+'or'')..F..'.'end
Q.ext.band=function(O,F)aZ(F);l.tie=aM(l.tie+R(F/2));return b('ùDG+Ãi')..(F>0 and'+'or'')..F..'.'end
Q.add({bd_fight={group=true,t={'÷L E]qO'},x={'{n}&SUFÆpÑ„CÑ„Ë^A]EÄÊEMÑ„SHĞ¤Ë^d {g}FJUÒFpÏÏõğ.'},o={
{{'ÀÄÊEMÑ„S'},{band=10,mood=-3},{'ĞÑ„BDMBÌFBÃBÃë'}},{{'ÀÄÊßE]qO'},{band=-8,pop=2},{'úQÄICLGÏHĞ­ÆêC=óD×.'}}}},
bd_fan={t={'À'},x={'ú YKBqAU+îÚF]zCVBALJUFwòiUw.'},o={{{'öİIeåóDÃ@'},{pop=3,energy=8},{'úWÎKNÓAJTqzEfRrRãMË.'}},
{{'ÀYÄÊTñÕ'},{pop=1,mood=8},{'úÚŞ^WÄP[û÷VBp*+DGCïÈü.'}}}},bd_crit={t={'ı'},x={'öæUC[ûĞœT&QEuÄIÖ MôìüHÀYÄIJhq.'},o={
{{'ùPÊÑÆpÑ„'},{pop=4,mood=10},{'ùGÚÁÅGïåÌe.'}},{{'Ğ UGÊ]'},{energy=-18,stress=5,muz=4},{'ıSÅoÁ&VBAj TJØ.'}}}},
bd_lost={t={'Ğ§rYôğÖ Ãç'},x={'Ğ˜DÃ@KMRğZRyCÉØHö ~zoBQÍJ[ûĞ˜Jz*FïÁ jJü.'},o={
{{'Ğ˜JIpÁ t'},{pop=3,energy=-12},{'ıDõdMBteHÀG^ALhå TDõ.'}},{{'öİI]ŞTKÇ$9'},{cash=-9,stress=-3},{'ùBŞPZ -ÆÔøJM[ûùCÈqü.'}}}},
bd_radio={year=1924,t={'Ğ  Á'},x={'şõKtIÏKÅZ ÑÑ„èFÅGeZÚYiAø@ËApNe.'},o={{{'÷ '},function(d)local aj=w(10)<=aY()+2;return Q.fx(d,aj and{pop=9,mood=10}or{pop=1,stress=6})..' '..(aj and b('öf&MA T+Õë')or b('Ğ—NÓLJ^ÎIßë'))end},
{{'÷JIŞï@e'},{pop=5},{'şh j uÑŠåø@iAOÆÉjU^.'}}}},bd_twin={big=true,t={'ş'},x={'ö&Î=ræîCÔDzÃBRWqOrHĞ¤MİFVhİFÓs.'},o={
{{'ÀoÊAÔAtC O'},{pop=7,energy=-15,mood=12},{'ÀÌíÔJB]DÿäfHĞ—PEwQ.'}},{{'ÀYÊ& Ç$20'},{cash=-12,pop=2},{'÷dLŞ^&UHöRJòE.'}}}},
bd_offer={group=true,big=true,t={'ÀNrOqõ'},x={'{n} {L^|L^}Å=êOCK]OàEhtJ[MVôFÑ„JäuD@È+õãsd.'},o={
{{'şPå$30äLwåõã'},{cash=-30,band=14},{'ıõã è^RÁ.'}},{{'úDå htG'},function(O,q)for c,h in ipairs(l.m)do if h.n==q.n then bP(c,b('ÁRğß+ht.'));break end end;return b('ùBŞÿOCJò×ÁHÀ~Z tE&ø@iDQ.')end}}},
bd_yard={t={'ÀwREh'},x={'şUALõKqÅwõH÷VB OsÃFEFA]EoP:&Ûë'},o={
{{'öİIÕzE'},{pop=4,mood=10},{'ĞJRMA*@HùB=õÿ+@IğEqøP.'}},{{'÷UI TW'},{mood=6,pop=1},{'ö. û÷  ü.'}}}},
})Q.ext.muz=function(d,F)X.gainCraft(d,ao,F);return X.craftName(ao)..' +'..F..'.'end
local function aG(d)if not l.on or not d.alive then return end
for s,F in pairs(l.pop)do local m=F>5 and F*0.985 or F-0.2;l.pop[s]=m>0.5 and m or nil end
local r,af=n.fame(),0
for c=#l.recs,1,-1 do local x=l.recs[c];af=af+x.q/100*(2+r*0.9)*x.w/40;x.w=x.w-1;if x.w<=0 then table.remove(l.recs,c)end end
af=C(af);l.roy=af;if af>0 then d.cash=d.cash+af end
for O,o in ipairs(l.songs)do o.h=I(0,o.h-1)end
if#l.m>0 and D()-(l.gigDay or 0)>0 then
local bL=999;for O,M in pairs(l.last)do bL=P(bL,D()-M)end
if bL>35 then aZ(-4)end
for c=#l.m,1,-1 do if l.m[c].h<=10 then local h=bP(c,b('Ö yøNV&ÕeHĞ£Á æÃ.'));a.err=h.n..b('ğßCÉRË[ØÓÉEyøNV.')end end
end
if l.n>0 and D()>=l.next and not a.noEvents and not Q.q[1]and not(a.jailed and a.jailed())and v.S(a.hero)then
local Y={}for c,M in pairs(Q.defs)do if c:sub(1,3)=='bd_'and(not M.group or#l.m>0)and(not M.big or r>=8)and(not M.year or a.year>=M.year)and c~=l.sc then Y[#Y+1]=c end end
table.sort(Y)local c=Y[w(#Y)];local h=aw()if c and Q.push(c,Q.defs[c].group and{n=h.n,f=h.f,c=h.c}or{})then l.sc=c end
l.next=D()+21+w(21)end
end
a.Rules.add('gig',{'ıø'},{'Ğ—BİIZG JàUIM[LÎíûĞ—MüsXpLA Jõ.'},
{'Ğ—MÚTqUFÍEñUFAÑKZNÚ@ ÁÈ qJZHĞ£YSFAy zGC^HĞ‘DáCwA~OõK^F=@ÈCAJVhRJÿõHĞ‘DJ&JÚC=@e+ÁK^FLh&Õ@HĞ“ÛÏõÅwõğNÍS[àBM éCB60FprS.'},
{'Ğ§r CMR yøFrğßC@ÍäÛÔHıy^ÄI^:WZN&hÁÒ.'})local function c1(A)local k=a.Pen
return function(G,H,c)
if A==1 then k.limb(G(4),H(70),0.8*c,G(30),H(78),0.8*c,1);k.ball(G(6),H(70),6*c,4,4*c);k.path({G(0),H(84),G(28),H(62)})elseif A==2 then k.ball(G(-20),H(52),10*c,2,2.5*c);k.ball(G(20),H(56),12*c,2,2*c);k.ball(G(0),H(26),17*c,3);k.box(G(-30),H(52),20*c,22*c);k.path({G(20),H(56),G(20),H(4)})
elseif A==3 then k.limb(G(14),H(96),1.4*c,G(14),H(54),1.6*c,1);k.shape({G(4),H(58),G(24),H(58),G(22),H(42),G(30),H(22),G(22),H(4),G(6),H(4),G(-2),H(22),G(6),H(42)},3,2)elseif A==4 then k.shape({G(8),H(84),G(30),H(84),G(38),H(90),G(38),H(76),G(30),H(81),G(8),H(81)},1);k.box(G(14),H(82),10*c,6*c)
elseif A==5 then for u=-3,3 do k.path({G(u*3),H(72),G(u*3),H(50)})end;k.box(G(-12),H(73),24*c,24*c);k.box(G(-18),H(75),6*c,28*c);k.box(G(12),H(75),6*c,28*c)elseif A==6 then k.box(G(-26),H(44),52*c,5*c);for u=0,8 do k.path({G(-24+u*6),H(44),G(-24+u*6),H(39)})end;k.shape({G(-28),H(39),G(28),H(39),G(28),H(4),G(-28),H(4)},4)
elseif A==7 then k.ball(G(12),H(80),2.6*c,1);k.path({G(12),H(79),G(12),H(2)});k.path({G(13),H(79),G(13),H(2)});k.path({G(4),H(1),G(20),H(1)})else k.limb(G(6),H(54),1.2*c,G(34),H(72),1.2*c,1);k.ball(G(4),H(53),4*c,1);k.ball(G(-3),H(50),9*c,3);k.ball(G(8),H(56),7*c,3)end
end
end
local function cy(e,p)local k=a.Pen
local m=1+#l.m;local cn=p and R((p.hall or 0)/25)or 1
e=e+a.oy
local be=N(C((p and p.n or 8)^0.5*1.3),4,17)k.show('stage'..m..cn..be..(p and p.i or 0),8,e,471,e+200,function()for a0=0,1 do for c=1,be-a0 do
local j=240+(c-(be-a0+1)/2)*448/be;local S=e+186-a0*13
if c*7%5<cn then local z=c%2==0 and 1 or-1;k.limb(j+z*8,S+12,3,j+z*13,S-17,2.5,1);k.ball(j+z*13,S-20,3,2)end
local bI=(c*5+a0)%4
if bI==0 then k.shape({j-14,S-3,j+14,S-3,j+14,S-5,j+8,S-5,j+7,S-12,j-7,S-12,j-8,S-5,j-14,S-5},1)elseif bI==1 then k.ball(j,S-9,4,1)end
k.ball(j,S,8,bI==3 and 2 or 1);k.shape({j-14,S+26,j-13,S+13,j-5,S+8,j+5,S+8,j+13,S+13,j+14,S+26},a0==0 and 1 or 4)end end
k.lines(34,e+148,412,12,3);k.box(34,e+146,412,16);k.solid(30,e+143,420,4)for c=0,8 do local j=60+c*45;k.ball(j,e+141,6,2,4)end
for c=1,m do
local j=240+(c-(m+1)/2)*P(86,330/m);local h=l.m[c-(c>(m+1)/2 and 1 or 0)];local aW=c==R((m+1)/2)local y=aW and a.person or h or l.m[1];if aW then h=nil else h=l.m[c<R((m+1)/2)and c or c-1]end
k.man(j,e+141,92,{coat=aW and 1 or c%2==0 and 3 or 2,legs=1,fem=aW and a.person.female or h and h.f,hat=aW and'bowler'or nil,arms=h and h.i==6 and{12,46,-14,46}or h and h.i==4 and{16,80,10,80}or{17,62,-4,54},hold=c1(h and h.i or 8),step=c%2==1})
end
for c=0,10 do k.path({90+c*30,e+122,46+c*39,e+143})end;k.path({80,e+122,400,e+122});k.mark({80,e+122,400,e+122,450,e+143,30,e+143})for z=-1,1 do for u=0,1 do k.ball(240+z*30,e+32+u+(z==0 and 5 or 0),4,2,6)end end
k.shape({196,e+40,284,e+40,264,e+50,216,e+50},3);for c=0,6 do k.path({208+c*11,e+50,208+c*11,e+56})end;k.path({240,e+20,240,e+40});k.path({200,e+40,240,e+20,280,e+40})
for z=-1,1,2 do local j=240+z*232
local d={j,e+6,j-z*96,e+6,j-z*88,e+50,j-z*62,e+92,j-z*34,e+108,j-z*52,e+143,j,e+143}for c=1,8 do k.path({j-z*c*11,e+20,j-z*c*9,e+56,j-z*c*4.4,e+106});k.path({j-z*c*4.4,e+110,j-z*c*6,e+143})end
k.shape({j,e+103,j-z*37,e+104,j-z*35,e+111,j,e+110},1);k.shape(d,2)
end
for c=0,7 do local j=8+c*58;k.shape({j,e+5,j+58,e+5,j+50,e+18,j+29,e+25,j+8,e+18},3,1)end
k.solid(8,e,464,5)k.path({120,e+122,120,e+90,170,e+78,210,e+92,262,e+72,310,e+90,360,e+80,360,e+122})k.ball(318,e+66,12,4);k.box(8,e,463,200)end)
end
local function cP()local p=l.gig
if not p then a.screen='band';return end
if not p.done and a.Rules.gate('gig')then return end
if not p.done then n.effect(1)end
a.header(v.title(v.Cities()[p.c])..', '..a.lower(E(am[p.k][1])),b(' ')..p.n..(p.done and''or b(' Â·  ')..p.i..b('  5')))
cy(70,p)if a.dry then return end
if p.done then
a.bold(16,290,p.gr>0.75 and b('ùC~MAf')or p.gr>0.5 and b('Ğ¥*RN')or p.gr>0.3 and b('ú')or b('À'),448,28,true)local e=a.wrap((p.say or'')..' '..b('ö  ')..a.dollars(p.got)..b('HĞ˜teDIæîC')..(p.up>=0 and'+'or'')..p.up..b(',  ')..C(l.pop[p.c]or 0)..'.',340,444,28)
if p.tour then a.wrap(b('ÀİIîV BYÏÚÖÕ[DGòMÄHÀrd')..a.dollars(p.tour)..b('FEfæVhKÖë'),e+8,444,28)end
a.btn(8,600,464,70,b('Ğ— '),function()B.tx(function()l.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b('Ğ—'),p.hall,100);a.bar(304,b('÷ '),p.air,100)a.Rules.mark('gig',440,332)a.wrap(p.say or b('Ù]wÚÁHÀİIZGFACq.'),332,414,20,2)
a.wrap(E(ax[p.q[p.i]][1]),378,444,23,2)local cx=p.i<5 and ax[p.q[p.i+1]][2]if cx then a.text(16,428,b('ĞÚZFLêFj~İ[')..a.lower(E(b_[cx]))..'.',448,16)end
for c,M in ipairs(b_)do
local c3=c==5 and bl()and'Â«'..bl().t..'Â»'or E(M);local e=452+(c-1)*46
local f,at,aF=n.effect(c)a.card(8,e,464,43,function()n.number(c)end)if aF then a.ink(16,e+15,12,12)end
a.bold(36,e+10,c3,236,18)a.text(272,e+11,c==5 and p.big and b(' ')or b(' ')..(f>=0 and'+'or'')..f..b(',  ')..(at>0 and'+'or'')..at,190,16)
end
end
local function de()a.header(b('Ğœ'),b('Á   Ñ„'))l.pick=l.pick or{n=1,s=1}cy(72)local e=a.wrap(b('ÀwOFèUøFyøNHö YZæîCDE]=FLÑZ TiKs*[rğßCîVFræGCHĞ ~ğGÊÉuPQe.'),278,444,24)+8
local aQ=aS[l.pick.s]a.btn(8,e,464,60,b('ù: ')..E(by[l.pick.n])..' â€º',function()l.pick.n=l.pick.n%#by+1 end)a.btn(8,e+68,464,60,b('Ğ˜: ')..a.lower(E(aQ[1]))..' â€º',function()repeat l.pick.s=l.pick.s%#aS+1 until a.year>=aS[l.pick.s][2]and a.year<=aS[l.pick.s][3]end)
a.btn(8,e+136,464,70,b('ö  '),function()n.start(E(by[l.pick.n]),l.pick.s);l.pick=nil end)a.bottom(a.back)end
local function cw(i)local Y={}for c,y in ipairs(v.Cities())do if c~=i and not y.ghost then
local t;for O,bX in ipairs(b9.listTickets(i,c))do if bX.seats>0 and(not t or bX.fare<t.fare)then t=bX end end
if t then
local cZ=not l.last[c]or D()-l.last[c]>=28
local bm=1;for O,f in ipairs(n.halls(c))do if(l.pop[c]or 0)>=am[f][6]then bm=f end end
Y[#Y+1]={c=c,tk=t,cost=C(t.fare*(1+#l.m*0.2)),fresh=cZ,gain=C(n.crowd(c,bm)*am[bm][4]/100/(1+#l.m*0.2))-am[bm][3]}
end
end end
table.sort(Y,function(q,t)if q.fresh~=t.fresh then return q.fresh end;local j,e=q.gain-q.cost,t.gain-t.cost;if j~=e then return j>e end;return q.c<t.c end)return Y
end
n.routes=cw
function n.go(x)local d=a.person
if d.cash<x.cost then a.err=b('ùB^UWéÓ')..a.dollars(x.cost)..'.';return false end
cG.guardLeaveTown(v.cityHex(x.c),function()local aj,h=B.tx(function()d.cash=d.cash-(x.cost-x.tk.fare);return true end)aj,h=b9.buyTicket(x.tk)if aj then if a.person.alive and v.S(a.hero)==x.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=h or a.err end
end)end
local function az()if not l.on then return de()end
if l.gig then a.screen='gig';return end
local i,d=v.S(a.hero),a.person
if i and v.Cities()[i].ghost then i=nil end
a.header('Â«'..l.name..'Â»',n.rank()..b(' ÇyøNV ')..l.n)
a.text(16,78,E(aS[l.st][1])..b(' ÇDNDE')..aE()..(#l.m>0 and b(' Â·&JeDI')..l.tie or''),448,18)a.bar(106,b('Ğ˜teD'),n.fame(),100)a.text(16,132,(l.roy or 0)>0 and b('ÀÛDóAoeÒK')..a.dollars(l.roy)..b('RW=Qõ')or b('Ğ“DGÌ[İIJÈæîV B70s'),448,17)
a.tabs({b('ıø'),b('ş'),b('À'),b('Ğ“')})if a.filter==1 then
if not i then a.wrap(b('Ğ—wILõKßEøHşuNSwIE*Ø.'),220,444,26)else
local e=a.wrap(b('ö ÑZæîCf ]õKp')..C(l.pop[i]or 0)..b('  100. ')..(l.last[i]and D()-l.last[i]<28 and b('öiwI=ÓJÌ[oKreë')or b('öf wIØÓÉM.')),214,444,24,3)+8
for O,c in ipairs(n.halls(i))do local f=am[c]a.btn(8,e,464,62,E(f[1])..((l.pop[i]or 0)<f[6]and b(' Â·WépteDI')..f[6]or b(' Â·  ')..n.crowd(i,c)..(f[3]>0 and b(' Â·  ')..a.dollars(f[3])or'')),function()n.play(c)end);e=e+69 end
a.btn(8,620,464,60,b('Ğ ø Â· 2 '),n.rehearse)end
elseif a.filter==2 then
local Y=i and cw(i)or{}if#Y==0 then a.wrap(b('úõB^UVWUHÀETCêÓAZ ^AÊpLë'),220,444,26)end
local q,t=a.pager(618,#Y,5)for c=q,t do local x=Y[c];local e=208+(c-q)*80
a.card(8,e,464,74,function()n.go(x)end)a.bold(20,e+11,v.title(v.Cities()[x.c]),250,20)a.text(20,e+42,b(']õKp')..C(l.pop[x.c]or 0)..(x.fresh and b(' Â·&h ãXE')..a.dollars(I(1,x.gain))or b(' Â·W=ÓJÌ')),300,17)
a.bold(330,e+25,b('Ğ•ÊÇ')..a.dollars(x.cost),130,18)end
elseif a.filter==3 then
for c,o in ipairs(l.songs)do local e=206+(c-1)*37
a.text(16,e+6,'Â«'..o.t..'Â», '..E(ag[o.k]),290,18)for u=1,10 do if u<=o.q then a.ink(316+u*14,e+9,10,12)else a.box(316+u*14,e+9,10,12)end end end
if#l.songs==0 then a.wrap(b('Àw@ÚíUHĞ›CÍEUÒR&^e+JÜAA&^e+M.'),220,444,26)end
for c=1,3 do a.btn(8+(c-1)*157,512,150,60,b('ù ')..a.lower(E(ag[c])),function()n.compose(c)end)end
a.btn(8,582,464,60,b('ÙÄÊÛDóÕ Ç$60'),n.record)a.text(16,650,b('ÀwdjOz3 fHĞ‘ßCÎAÉNKæXVë'),448,17)else
local e=206
for c,h in ipairs(l.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=h.n,cid=h.c or 1,fem=h.f,craftId=ao},h.h>70 and 1 or h.h<30 and 2 or nil)a.bold(80,e+8,h.n,240,19);a.text(80,e+36,E(bx[h.i])..' '..h.s..b(' Â·WDG+')..h.h,260,17)a.btn(352,e+10,112,46,b('ÀGDSÒ'),function()a.confirm(b('Ğ fDPÒ?'),h.n..b(' ÁFÜMÈ ÑÆÉLJSÒ.'),function()n.fire(c)end)end)
e=e+71
end
if i and#l.m<4 then
local Y=n.people(i)a.bold(16,e+2,#Y>0 and b('Ğ“~ViJI ÑZæî:')or b('Ğ‘ßCTV wIzE=õÿÍEwø.'),448,18);e=e+28
for O,h in ipairs(Y)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=h.n,cid=h.c,fem=h.f,craftId=ao})a.bold(80,e+7,h.n,240,19);a.text(80,e+33,E(bx[h.i])..b('FJzp')..h.s..b('  100'),260,17)a.btn(352,e+8,112,44,b('À'),function()n.hire(h)end);e=e+65 end end
elseif not i then a.text(16,e+8,b('ĞœTV ÿKæ*Ø.'),448,18)end
end
a.bottom(a.back)end
B.reg('band',{reset=function()l=ak()end,week_end=aG,extra=function()return l end,setExtra=function(j)l=ak();for c,F in pairs(j)do l[c]=F end end,
deal_cards=function(al)al[#al+1]={l.on and'Â«'..l.name..'Â»: '..n.rank()or b('ĞœT:&uJIÃäÖå yøNË'),function()a.open('band',1)end}end,screens={band=az,gig=cP},})
end
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,cH,X,Q,aq,aI,bv=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local g
local function ak()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
g=ak()local n={}a.Street=n
function n.get()return g end
local function bO(i)local y=v.Cities()[i or 0];return y and y.country or v.C(a.hero)end
local function aO(i)return g.heat[bO(i)]or 0 end
n.heat=aO
local function ac(i,m)local s=bO(i);g.heat[s]=N(aO(i)+(g.cop[i]and m>0 and C(m/2)or m),0,100)end
local function V(m)g.rep=N(g.rep+m,0,100);if m>0 then a.Odds.xp(P(12,m*2))end end
n.name=V
local function aC(d)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(d.inj and-12 or 0)+R(X.craftLevel(d,24)/4)+R(g.rep/8)end
local function aK()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function bd()local m=0;for O,h in ipairs(g.gang)do m=m+h.s end;return m end
local function c2()local m=0;for O,F in pairs(g.turf)do if F>=100 then m=m+1 end end;return m end
function n.title()local c=c2()return c>=3 and b('*IÌø')or c>0 and b('óæ*Ø')or g.rep>=50 and b('f uYKD*e')or g.rep>=20 and b('  ')or g.rep>0 and b('QTdá')or b('DCÃç')
end
function n.boss(i)local y=v.Cities()[i]local m=(g.dead[i]or 0)local cX=E(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ı'}})[_(i*7,731+m,6)])local c7=E(({{'À'},{'ı'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[_(i*11,733+m,7)])
return cX..' '..c7,12+y.class*14+(10-(y.d and y.d.safe or 5))*3+_(i,735+m,15)end
local function ad(i,cM,cW,cO,cK)local s=a.Odds.caught(i,14+(cK or 0))if w(100)>s then return false end
aI.openCase(i,cM,cW,cO,3);a.Politics.addFame(i,-5);return true
end
local function aL(z,c5)local d=a.person
if a.jailed and a.jailed()then return false end
if d.energy<z+8 then a.err=b('ùz^WBìCQ.');return false end
if g.last==D()then a.err=b('ùBÍYdPSHĞ–È VKNÔ.');return false end
return aq.spend(c5)end
local function aR(d,m)d.cash=d.cash+m;g.got=(g.got or 0)+m end
local function cm(T,m)return I(1,C(m*({0,0.7,1,1.5})[T+1]))end
function n.pocket()local i,d=v.S(a.hero),a.person
if not aL(8,60)then return false end
return B.tx(function()
g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-8;ac(i,3)return a.Hands.gig('purse',{id='purse',c=i,lv=P(3,v.Cities()[i].class),dark=1,back='street'})end)end
function n.shoplift()local i,d=v.S(a.hero),a.person
if not aL(10,60)then return false end
return B.tx(function()g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-10;ac(i,4)return a.Hands.gig('shelf',{id='shelf',c=i,lv=1,dark=1,back='street'})end)end
local function cS()local a5,a9=a.Gigs.ENDS,a.Gigs.NAMES
a9.purse,a9.shelf,a9.burgle,a9.big={'À '},{'ı  '},{'Ğ§Á '},{'Ğ¥ÿ'}
a5.purse=function(s,T,p)if T>0 then local m=cm(T,3+w(5)+v.Cities()[p.c].class*4);aR(a.person,m);V(1);return b('ö  ')..a.dollars(m)..b('äédJÁT.')end
if s.quit then return b('Ğ—PEVtIÔSÒ.')end
return ad(p.c,b('ıô]dJ'),12,7,22)and b('öf ~QA DãFz.')or b('öRMÄIABqMBÉuJMÄ.')
end
a5.shelf=function(s,T,p)if T>0 then
local m=cm(T,5+w(5)+v.Cities()[p.c].class*5);aR(a.person,m);V(1);a.person.rations=(a.person.rations or 0)+1
return b('öÿAòB')..a.dollars(m)..b('FAXfBÜMfIë')..(T==1 and ad(p.c,b('ı  '),16,8,-6)and b(' Ğ¥óRLORCÌøHĞ‘z.')or'')
end
if s.quit then return b('÷ØBÚÕATMfIïe.')end
return ad(p.c,b('ı  '),16,8,24)and b('Ğ£Dã NÖs*HĞ‘z.')or b('öfRMAUHĞœUBVF +CÛç.')
end
a5.burgle=function(s,T,p)if T>0 then n.enter(p.k,p.c,T);p.back='burgle';return b('şïI~áfHşZ&S.')end
if s.quit then return''end
return ad(p.c,b('À '),25,9,4)and b('ùBoRQ&Î=& Ñ„]ÁHĞ‘z.')or b('÷uíBj* YuSQÓŞXM.')
end
a5.big=function(s,T,p)return n.raid(p.k,p.p,T,s)end
end
function n.mug()local i,d=v.S(a.hero),a.person
if not aL(16,90)then return false end
g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-16
local o=w(5)g.mark={k=o,n=6+w(8)+v.Cities()[i].class*5+(o==2 and 14 or 0)}
Q.push('st_mug'..o,{m=g.mark.n});a.screen='scene'return true
end
local a8={{{'ıN&ÚÑ„QrHÀozÍEæÃFT èÁT.'},20,'bowler'},{{'Ğ“ÎLóR *rÅMF]wQHÀÁKA*qUÒ& Ñ„].'},10,'top'},
{{'Ğ“ÃÚC@HÀAÉLÿõÒRÅNã.'},45,'cap'},{{'÷ìÃB ZH÷~oKEpf[ûĞ¢i+?ü'},15,'scarf'},
{{'úDeR@ÈFÁKWà&Ë&&u.'},60,'helm'},}for c,h in ipairs(a8)do
Q.add({['st_mug'..c]={must=true,t={'À'},x=h[1],o={{{'ÀÍJå*'},function()n.meet(c);return b('öRò O.')end,{'',''}},
c==4 and{{'şytA+QsEZ'},{mood=14,honor=2,satiety=25},{'şZBp]h^BfäİMBQÁÅAfFÉDw.'}}or{{'À'},{stress=-2},{'ÀGê+ìäÉMFT&ÍYdRN.'}}}}})
end
a.Rules.add('mug',{'ú'},{'şVtADJÅGêÍEEJdJFr ÍEÜ.'},{'÷~SFÆysQUFA~CpÑHĞ AGP[èHúJUÒ[fOC*H÷M ÕÛç:&CyHĞ›ÖzB[NSCÃÕHöNÈ+~zØÁÒWCÍØFô jÄKKq&^iAO.'},
{'Ğ—ÜINÖ J[yğÁFAQíêUCÌSÒRHöòY[ÁKPÃ.'})local ax={{{'Ğ£WÍEGKÃç.'},{'ú&~ÏäLİ^Ò.'}},
{{'ú JUÒ[ÿUFàELP.'},{'ú ÎSÒWBÎÿÁÏõ Ìø.'}},{{'ú&M ÕÛç.'},{'ú ÏRËWDè.'}},
{{'ú =@ÓÖzB.'},{'Ğ•EÃíŞMB Tôë'}},}local cA={{'Ğ¢èVÊQÁ'},{'Ğ—fOI*'},{'÷åy'},{'şNÊÍEÃÕ'}}
function n.meet(c)g.mark=g.mark or{k=c,n=15};g.mark.k=c
g.m={k=c,n=g.mark.n,fear=0,rage=a8[c][2]//4,left=7,cue=w(4),v=w(2)}a.screen='mug'end
local ay={{'ĞµĞ¼Ñƒ','ĞµĞ¹'},{'Ğ£ Ğ½ĞµĞ³Ğ¾','Ğ£ Ğ½ĞµÑ‘'},{'Ğ•Ğ³Ğ¾ Ñ€ÑƒĞºĞ°','Ğ•Ñ‘ Ñ€ÑƒĞºĞ°'},{'Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµĞ³Ğ¾','Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµÑ‘'},{'ĞµĞ³Ğ¾ Ñ‡Ğ°ÑÑ‹','ĞµÑ‘ Ñ‡Ğ°ÑÑ‹'},{'Ñ Ğ½Ğ¸Ğ¼%.','Ñ Ğ½ĞµĞ¹.'},{'Ğ£Ğ¿Ğ°Ğ» Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»','Ğ£Ğ¿Ğ°Ğ»Ğ° Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»Ğ°'},{'Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ±Ñ€Ğ¾ÑĞ¸Ğ»ÑÑ','Ğ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»ÑÑ','Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¾ĞºĞ°Ğ·Ğ°Ğ»ÑÑ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ','Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ°ÑÑŒ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ'},{' ÑĞ°Ğ¼%.',' ÑĞ°Ğ¼Ğ°.'},{'Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ» Ğ½Ğ°','Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ»Ğ° Ğ½Ğ°'}}
for J in('ÑĞ³Ğ»Ğ¾Ñ‚Ğ½ÑƒĞ» ÑĞ¶Ğ°Ğ» ÑˆĞ°Ğ³Ğ½ÑƒĞ» Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ¿Ğ¾Ğ½ÑĞ» Ğ¾Ñ‚Ñ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ» Ğ¾Ñ‚Ğ´Ğ°Ğ» Ğ¿Ñ€Ğ¸Ğ½ÑĞ» Ñ€Ğ°Ğ·Ğ¶Ğ°Ğ» Ğ½Ğ°ÑˆÑ‘Ğ»'):gmatch('%S+')do ay[#ay+1]={J..'([ %.])',(J=='Ğ½Ğ°ÑˆÑ‘Ğ»'and'Ğ½Ğ°ÑˆĞ»Ğ°'or J..'Ğ°')..'%1'}end
ay[#ay+1]={'ĞĞ½ ','ĞĞ½Ğ° '};ay[#ay+1]={' Ğ¾Ğ½ ',' Ğ¾Ğ½Ğ° '}local function bk(o)if a.ru and g.m and g.m.k==4 then for O,d in ipairs(ay)do o=o:gsub(d[1],d[2])end elseif g.m and g.m.k==4 then o=o:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return o end
function n.mugOdds()local h=g.m;return N(62+C(aC(a.person)/2)+aK()-a8[h.k][2],15,92)end
local function a_(h,as,bq)bq=bk(bq);h.over,h.win,h.say=true,as,bq;a.log(b('ù'),bq);return true end
function n.answer(q)
local h,d,i=g.m,a.person,v.S(a.hero)or 1
if not h or h.over then return false end
return B.tx(function()local bt=a8[h.k][2]h.left=h.left-1
if q==5 then h.knife=true;h.fear=h.fear+45;h.rage=h.rage+8+bt//6;h.say=b('Ğ›ÖCLMEzÑ„].')
elseif q==h.cue then
if w(100)<=n.mugOdds()then h.fear=h.fear+30;h.say=({b('ú jVh^ ë'),b('ş*AUFAy ÑÆL.'),b('ú JM ÕÛç.'),b('ö TÉ&DãHĞ¢NIy Rf.')})[q]
else h.fear=h.fear+10;h.rage=h.rage+10;h.say=b('öNÓLÌFÓÔEï@e.')end
else h.rage=h.rage+22+bt//5;h.say=({b('úKoíy ßEJ^Ò.'),b('öRDMAÉËFAyRf ~XÏ.'),b('úÅoRÌ×DIBÛÜ.'),b('ö&P^A×.')})[q]end
h.fear,h.rage=P(100,h.fear),P(100,h.rage)local aV=h.knife and 2 or 1
if h.rage>=100 then
ac(i,8+aV*6)if h.knife and w(100)<=22 then
g.kills=g.kills+1;V(8);aR(d,h.n);ac(i,30);d.stress=N(d.stress+35,0,100);d.mood=N((d.mood or 60)-30,0,100);g.ghost=D()+10+w(20)
local s=ad(i,b('Ğ£'),200,90,25)if a.Past then a.Past.add(b('ùñFLC~*RiNtMAÊLe.'),true)end
return a_(h,true,b('úğG^ÒWBeHĞ£MäßCÉDMHĞ£Rf ')..a.dollars(h.n)..b('äÍEfHĞ§fi.')..(s and b(' ö .')or''))
end
V(-1)if w(100)<=N(40+bt-aC(d)-aK(),10,90)then
local bS=P(d.cash,C(d.cash*0.15)+w(6));d.cash=d.cash-bS;d.health=I(6,d.health-12-R(bt/4));d.stress=N(d.stress+12,0,100)local s=ad(i,b('À '),30,7,10)
return a_(h,false,b('ú TMÒ&^HöiSC é')..(bS>0 and b('FBqA')..a.dollars(bS)..b(' YKtC O.')or'.')..(s and b(' À~Zğ Dã.')or''))
end
d.health=I(6,d.health-5)return a_(h,false,b('ú ~XÏRf  D@CALMWBUHıQÁ M& O.')..(ad(i,b('À '),30,7,0)and b(' Ğ§NÖ qM yWÁÚDVà.')or''))
elseif h.fear>=100 then
ac(i,8+aV*8);aR(d,h.n);V(2+aV);d.stress=N(d.stress+6+aV*5,0,100)local s=ad(i,b('Ğ“Á'),40+h.n,10+aV*9)return a_(h,true,b('ú ~M QÁ&ËHşuB')..a.dollars(h.n)..'. '..(s and b('ùB DÚDV.')or b('Ğ¨ .')))
elseif h.left<=0 then
ac(i,8);local a2=w(100)<=a.Odds.run(60)local s=not a2 and ad(i,b('À '),30,7,40)return a_(h,false,b('Ğ˜-BBÔQÅPÃI Ñ„]H')..(s and b('Ğ£ÊÉÔHĞ‘z.')or b('öiò×JFÅDAÃT.')))
end
h.cue,h.v=w(4),w(2)return true
end)end
local function cq(k,j,e,z)k.lines(j-15,e+34,30,22,3);k.box(j-15,e+34,30,22)k.path({j-z*9,e+4,j-z*2,e+14,j-z*3,e+26});k.path({j+z*12,e+6,j+z*2,e+10})k.limb(j+z*12,e+16,6,j+z*26,e-6,5,2)
k.shape(k.soft({j-18,e-4,j+18,e-4,j+15,e+36,j-15,e+36},2),2)for c=0,3 do local q=j-13+c*9;k.limb(q,e+2,4.6,q+(c-1.5)*2.4,e-28-({2,7,8,1})[z>0 and c+1 or 4-c],4,2)end
end
local function bH(k,j,e,o)k.path({j+4*o,e+5*o,j+9*o,e+9*o});k.limb(j-18*o,e+13*o,7*o,j+8*o,e+8*o,6*o,2)
for c=0,3 do k.path({j+(-19+c*12)*o,e-2*o,j+(-14+c*12)*o,e-2*o});k.shape(k.soft({j+(-25+c*12)*o,e-(20+(c%3>0 and 4 or 0))*o,j+(-13+c*12)*o,e-(20+(c%3>0 and 4 or 0))*o,j+(-13+c*12)*o,e+8*o,j+(-25+c*12)*o,e+8*o}),2)end
k.lines(j-16*o,e+24*o,34*o,26*o,3);k.box(j-17*o,e+24*o,35*o,26*o)
k.shape(k.soft({j-27*o,e-20*o,j+25*o,e-20*o,j+25*o,e+18*o,j+14*o,e+27*o,j-14*o,e+27*o,j-27*o,e+18*o},2),2)end
function n.hands(k,s,cp)if cp and s==1 then
k.ball(393,262,4);k.ball(401,262,4);k.solid(378,268,38,4);k.shape(k.soft({380,272,414,272,426,306,368,306},2),4)
for c=0,3 do k.limb(352+c*4,318-c*4,6,420+c*6,316-c*5,5,2)end
k.shape(k.soft({340,312,430,310,440,322,412,342,366,344},2),3);k.lines(356,344,44,22,3);k.box(354,344,48,22)elseif cp then bH(k,392,300,1.25);for c=0,9 do local q=c*0.6283;k.path({396+math.cos(q)*50,292+math.sin(q)*46,396+math.cos(q)*(60+c%2*8),292+math.sin(q)*(56+c%2*8)})end
elseif s==1 then cq(k,366,296,1);cq(k,428,302,-1)for z=0,1 do for c=0,2 do local q,t=340+z*114,276+c*16;k.path({q,t,q+(z==0 and-5 or 5),t+4,q,t+8})end end
elseif s==2 then
k.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});k.lamp(396,350,104)
for c=0,8 do local q=c*0.7;k.path({396+math.cos(q)*18,254+math.sin(q)*16,396+math.cos(q)*27,254+math.sin(q)*24})end
for x=0,8 do k.path({330,236+x*15,366,246+x*12})end;for x=0,8 do k.path({336+x%2*14,238+x*15,336+x%2*14,252+x*14})end;k.path({366,232,366,352})
for x=0,2 do for c=0,4 do k.path({336+c*27+x%2*12,354+x*6,350+c*27+x%2*12,354+x*6})end end
elseif s==3 then bH(k,364,292,0.98);bH(k,430,298,0.98)else
k.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for c=0,2 do k.path({386+c*5,296+c*6,396+c*3,290+c*7})end
k.limb(352,352,17,398,304,13,3);k.ball(404,344,4);k.ball(404,360,4)k.path({396,232,392,366});k.lines(332,234,62,132,4);k.slope(396,236,66,128,7)end
end
local function cR()local h,k=g.m,a.Pen
if not h then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b('À'),h.over and(h.win and b('')or b(' '))or b('YVsEPÃ[')..h.left)local s=h.over and(h.win and 1 or 3)or h.cue
k.show('lane',8,92,471,372,function()
k.mark(k.oval(198,264,82,108,24));k.mark({92,376,112,342,160,328,236,328,286,342,304,376})k.lamp(62,346,214)k.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for z=-1,1,2 do local j=240+z*232
for x=0,12 do local q,t=92+x*20,150+x*12;k.path({j,q,j-z*150,t});for u=0,3 do local y=(u+(x%2)*0.5)/4;if y<1 then k.path({j-z*150*y,q+(t-q)*y,j-z*150*y,q+20+(t+12-q-20)*y})end end end
k.mark({j,92,j-z*150,150,j-z*150,300,j,352})end
for c=0,2 do k.house(206+c*36,300,26+c%2*6,true)end
for x=0,5 do local e=306+x*x*2.6;for c=0,11 do local o=20+x*9;local j=240+(c-5.5+x%2*0.5)*o;k.path({j-o*0.4,e+2,j-o*0.2,e,j+o*0.2,e,j+o*0.4,e+2})end end
end)a.rest()local c8=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..h.k..h.n,fem=h.k==4,age=({34,52,41,74,61})[h.k],craftId=({11,16,21,12,14})[h.k]},(s==3 or h.rage>h.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
k.show('hands'..s..(h.over and'x'or''),330,232,464,366,function()a.pause(3);n.hands(k,s,h.over)end)a.oy=c8
if a.dry then return end
if h.over then
a.wrap(h.say,372,444,28,8)a.btn(8,610,464,68,b('Ğ£'),function()B.tx(function()g.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b('÷'),h.fear,100);a.bar(388,b('Ğ—'),h.rage,100)local e=a.wrap(h.say and bk(h.say)or'',420,404,21,2)a.bold(16,464,bk(E(ax[h.cue][h.v])),448,21)for c,M in ipairs(cA)do a.btn(8+(c-1)%2*236,498+R((c-1)/2)*60,228,55,bk(E(M)),function()n.answer(c)end)end
a.btn(8,620,228,54,h.knife and b('ùê éC Ã')or b('şÜÊe'),function()if h.knife then a.err=b('ö*EeBRfWU.')else n.answer(5)end end)a.btn(244,620,228,54,b('ú'),function()B.tx(function()g.m=nil;return true end);a.err=b('öiOÄIAŞ^F~h+f.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
local bA={{'À'},{'ı'},{'Ğ“'},{'÷'},{'ı'},{'Ğ§'}}local b3={{{'yKAQñI TÉM'},3},{{'NÈCêçFYpÏì'},8},{{'TóÈCf'},12},
{{'Pí ßøË'},24},{{'yïKL D&UV'},30},{{'*íDáÅÄrFpÉyU'},9},}local b0={{'ZWBãJó'},{'qB] Û'},{'ZsãJ'},{'Îu Ñ„oTì'}}
function n.burgle(c)local i,d=v.S(a.hero),a.person
if c>v.Cities()[i].class+1 then a.err=b('Ğ¢çsZV wIU.');return false end
if not aL(20,150)then return false end
return B.tx(function()g.last=D();g.jobs=g.jobs+1;d.energy=d.energy-20
return a.Hands.gig('lock',{id='burgle',c=i,k=c,lv=c>=3 and 2 or 1,dark=1,back='street'})end)end
a.Rules.add('burgle',{'Ğ§ '},{'úAZPFİIø@eCAÔANÖÅoêõsEJU.'},
{'ùSCpÎ=õõ ZPFuiN:&ÈCïAAtOøB=óõKZPHĞ¢+u jOzBYFDá+YóFÓKGHĞ—ËSFA UÒHĞ›CK&MÉATóUFÓó&K&Më'},
{'úKBóÅGUdAÁKp& ËLHöDUSwI Ye+ZP[PFİPd^AJÒHùBJUCŞUÒRwIZ.'})
local b5={{2,4},{1,3},{2},{1,5},{4,6},{5}}local function cj(q,t)for O,c in ipairs(b5[q])do if c==t then return true end end end
local function bV(q,t)if q==t then return q end
local bj,u={[q]=q},{q}for O,x in ipairs(u)do for O,c in ipairs(b5[x])do if not bj[c]then bj[c]=x;u[#u+1]=c end end end
while bj[t]~=q do t=bj[t]end
return t
end
n.onward=bV
function n.enter(c,i,T)return B.tx(function()g.h={k=c,c=i,at=1,own=4,up=0,noise=0,wake=52-c*5+(T or 1)*7,left=18,got=0,n=0,seen={},dog=c>=3 and w(2)==1 and 2+w(2)-1 or nil,note=b('Ğ—ËãÚMÒHöRÅoêH÷ÓfiAÁ-ÆOC]ï.')}
a.screen='burgle';return true
end)end
local function aA(f,aH)local d=a.person
f.over=true;ac(f.c,aH and 14 or 7);aR(d,f.got)if f.got>0 then V(aH and 1 or 3)end
f.case=ad(f.c,b('ıJBEZZ'),40+f.got,12+f.k*4,aH and 35 or-12)
a.log(b('ù'),b('Ğ§é+ZHĞ£w@Ep')..a.dollars(f.got)..'.')end
local function br(f,ar)local d=a.person
f.left,f.n=f.left-1,f.n+1
if ar>0 then f.noise=P(100,f.noise+ar)else f.noise=I(0,f.noise-14)end
if f.up<2 then
if f.noise>=f.wake then f.up=2;f.calm=0;f.goal=f.at;f.say=b('ùï jÁÒ&UHĞ¥ó ÁKp.')else f.up=f.noise>=f.wake*0.6 and 1 or 0 end
else
if ar>=6 then f.goal=f.at;f.calm=0 end
if f.own~=f.goal then f.own=bV(f.own,f.goal)else f.calm=f.calm+1;if f.calm>=2 then f.goal=4;if f.own==4 then f.up=0;f.noise=P(f.noise,12);f.say=b('Ğ¥ó ÁHÀÃÈRÏÌFAÁ D.')end end end
end
if f.up==2 and f.own==f.at then f.met=true;f.say=b('şïI~áfFAËBÎU^Bf u.')elseif f.left<=0 then f.met=true;f.own=f.at;f.up=2;f.say=b('Ğ fQHĞ¥óRQRåÑ„FBKÔ.')end
end
local function ct()return C(a.Odds.s(3)*0.8+X.craftLevel(a.person,24)/16+(a.Odds.has('soft')and 4 or 0))end
function n.step(A)local f=g.h
if not f or f.over or f.met or not cj(f.at,A)then return false end
return B.tx(function()local ar=I(2,9+w(5)-ct()+((f.at==1 and A==4 or f.at==4 and A==1 or A==6 or f.at==6)and 4 or 0))
f.note,f.say=b('öiNÌ[')..a.lower(E(bA[A]))..'.',nil;f.at=A
if f.dog==A then
f.dog=nil;local d=a.person
if(d.rations or 0)>0 then d.rations=d.rations-1;f.note=b('ö r~C~áÄIBÛjH÷uíBq =ä~ïÏf.')
else ar=ar+22;f.note=b('ö r~C~áÄIBÛjH÷uíÏÛHĞ•iWÁ RfWC.')end
end
br(f,ar);return true
end)end
function n.search(bh)local f=g.h
if not f or f.over or f.met then return false end
if f.seen[f.at]then a.err=b('Ğ—wIiéCÁ uM.');return false end
return B.tx(function()local A=f.at;f.seen[A]=true;f.say=nil
local F=C(b3[A][2]*(0.5+f.k*0.55)*(40+w(80))/100*(bh and 0.8 or 1))
if w(7)==1 then f.note=b('Ğ—wIDFßELVøBÏÛ.')else f.got=f.got+F;f.note=b('ù: ')..E(b3[A][1])..', '..a.dollars(F)..'.'end
local ar=I(bh and 14 or 4,(bh and 30 or 11)+(A==f.own and 6 or 0)+w(5)-ct())
br(f,ar);if not bh and not f.met then br(f,1)end
return true
end)end
function n.still()local f=g.h;if not f or f.over or f.met then return false end;return B.tx(function()f.note,f.say=b('öijNòASUCéC.'),nil;br(f,0);return true end)end
function n.out()local f=g.h;if not f or f.over or f.met then return false end
if f.at~=1 then a.err=b('öY NÖÅoêõH÷]MBïOwIØ.');return false end
return B.tx(function()aA(f);f.note,f.say=b('şïIjáBBuHöÎSOë'),nil;return true end)
end
function n.awake(q)local f,d=g.h,a.person
B.tx(function()local x=w(100);f.say=nil
if q==1 then
if x<=a.Odds.run(f.at<=3 and 72 or 52)then f.note=b('ÙhFàîFéCQÁWBHĞ£Ì.');aA(f,w(2)==1)
else f.got=R(f.got/2);d.health=I(5,d.health-12);f.note=b('ÀáÏò ãpØeFLVpuAÜMfI ë');aA(f,true)end
elseif q==2 then
if x<=a.Odds.sneak(52)and f.left>0 then f.met,f.calm,f.goal,f.noise=nil,2,4,I(0,f.noise-30);f.own=bV(f.at,f.at==4 and 5 or 4);f.note=b('Ğ¥óÚD& ËLRs  KfFÏäLÁ &ë')
else f.note=b('Ğ˜-BhihMAqALHĞ¥óRÌELŞ^ R.');f.got=0;aA(f,true)end
else
ac(f.c,15)if x<=8+f.k*2 then
g.kills=g.kills+1;g.ghost=D()+10+w(20);V(6);d.stress=N(d.stress+35,0,100);d.mood=N((d.mood or 60)-30,0,100);ac(f.c,25)
f.note=b('Ğ›ËBMBALfÛHĞ¥ó M HösU+jÛM.');aA(f,true)aI.openCase(f.c,b('Ğ£'),150,60,5);f.case=true
elseif x<=50+aC(d)+aK()then f.note=b('ı*TRR r~Hö&^FïIÌë');aA(f,true)
else d.health=I(5,d.health-20);f.got=0;f.note=b('Ğ£ pTMÎIÃÁäLÈCÃçH÷ßõFÓU.');aA(f,true)end
end
return true
end)end
local b6={{34,402,118,92,'empty'},{152,402,132,92,'kitchen'},{284,402,162,92,'living'},{34,310,210,92,'bed'},{244,310,202,92,'books'},{146,218,190,60,'empty'}}
local function cQ()local f,k=g.h,a.Pen
if not f then a.screen='street';return end
if not f.left then local c,s=f.k,f.c;n.enter(c,s,1);f=g.h end
if a.Rules.gate('burgle')then return end
a.header(b('Ğ§ '),E(b0[f.k])..(f.over and''or b(' Â·sEJUBYV ')..f.left))
local c4=f.up==2 and not f.over and f.own
k.show('house'..f.k..':'..f.at..f.own..f.up..(f.over and 1 or 0),4,88,475,424,function()local cD=a.House.DRAW
local aU=f.over and 0 or 1
for A,x in ipairs(b6)do
local j,p,J,u=x[1],x[2],x[3],x[4];local y=p-u
if A==f.at and not f.over then k.man(j+J/2-(A==f.own and 22 or 0),p-3,50,{coat=1,hat='cap',arms={16,48,-15,40},hold=f.got>0 and function(G,H)k.ball(G(-18),H(44),7,3)end or nil})end
if A==f.own and f.up==2 then k.man(j+J/2+20,p-3,52,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(G,H)for c=0,7 do local q=c*0.785;k.path({G(26)+math.cos(q)*8,H(60)+math.sin(q)*8,G(26)+math.cos(q)*17,H(60)+math.sin(q)*17})end;k.ball(G(26),H(60),5,2)end})end
if A==4 and f.up<2 and not f.over then k.ball(j+18,p-24,4,2);if f.up==1 then for c=0,2 do k.path({j+30+c*8,p-34-c*3,j+34+c*8,p-38-c*3,j+38+c*8,p-34-c*3})end else for c=0,2 do local q,t=j+34+c*11,p-36-c*9;k.path({q,t,q+6,t,q,t+7,q+6,t+7})end end end
if f.dog==A then k.shape({j+J-34,p-3,j+J-34,p-12,j+J-16,p-13,j+J-14,p-20,j+J-6,p-18,j+J-6,p-12,j+J-11,p-10,j+J-11,p-3},1)end
if A==1 then k.box(j+4,p-58,24,55);k.ball(j+23,p-30,1.5);for c=0,4 do k.path({j+62+c*10,p-3-c*17,j+72+c*10,p-3-c*17,j+72+c*10,p-20-c*17})end
elseif A==6 then for c=0,2 do k.box(j+22+c*48,p-22-c%2*8,30,19+c%2*8);k.path({j+22+c*48,p-12,j+52+c*48,p-12})end
else cD[x[5]](j+5,J-9,y+4,p-4,f.k*3+A,a.year>=1950)end
if A==2 or A==3 or A==5 then k.shape({j-3,p-48,j+3,p-48,j+3,p-3,j-3,p-3},2)end
if aU==1 and A~=c4 and A~=f.at then k.slope(j+2,y+2,J-4,u-4,9)end
if A<6 then k.solid(j-2,y,4,u);k.solid(j+J-2,y,4,u)end
k.solid(j-2,p-3,J+4,4);if A==4 or A==5 then k.solid(j-2,y-2,J+4,4)end
k.mark({j,y,j+J,y,j+J,p,j,p})end
for c=0,5 do local e=206-c*17;local z=(218-e)*1.95;for u=0,10 do local q=18+z+u*((444-2*z)/11);k.path({q,e+10,q,e,q+(444-2*z)/11,e})end end
k.path({18,218,240,104,462,218});k.path({18,220,240,106,462,220});k.mark({18,218,240,104,462,218})
k.box(364,112,22,60);k.solid(360,108,30,5)k.tree(462,403,120,true);k.tree(14,403,90)k.shape({72,106,86,110,92,124,84,138,70,142,80,126,80,114},2,1);for c=0,6 do local q,t=120+c*53%230,98+c*31%50;k.path({q-3,t,q+3,t});k.path({q,t-3,q,t+3})end
k.solid(4,403,471,3);a.Iso.hatch(4,408,475,408,466,420,-5,420,9)end)if a.dry then return end
if not f.over and not f.met then for A,x in ipairs(b6)do
if cj(f.at,A)then
local j,e=x[1],x[2]-x[4]-18;a.cut(j+x[3]/2-50,e+8,100,24);a.box(j+x[3]/2-50,e+8,100,24);a.text(j+x[3]/2-48,e+10,E(bA[A]),96,17,true)
a.hit(j,e,x[3],x[4],function()n.step(A)end,E(bA[A]))end
end end
a.bar(408,f.up==2 and b('Ğ¥ Á')or f.up==1 and b('ö*UÒ')or b('Ğ¨'),P(100,C(f.noise/f.wake*100)),100)a.bold(16,438,b('ö : ')..a.dollars(f.got),400,20)
if not f.over then a.Rules.mark('burgle',440,438)end
local e=a.wrap((f.say and f.say..' 'or'')..f.note,468,444,22,3)+4
if f.over then
a.wrap(f.case and b('öf MHĞ§NÖ A&.')or b('Ğ£GRæUC]KûtÈüHĞ­ÆÔ.'),e,444,22)
a.btn(8,610,464,68,b('Ğ£  '),function()B.tx(function()g.h=nil end);a.screen='street'end)elseif f.met then
for c,M in ipairs({{'Ğ‘'},{'÷'},{'ş'}})do a.btn(8+(c-1)*156,556,152,72,E(M),function()n.awake(c)end)end
else
a.btn(8,546,228,60,b('ú '),function()n.search()end)a.btn(244,546,228,60,b('úÊDG'),function()n.search(true)end)a.btn(8,614,228,60,b('Ğ—'),n.still)a.btn(244,614,228,60,f.at==1 and b('Ğ£  ')or b('öY[oê'),n.out)
end
end
local b1={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ı'},{'ù'},{'Ğ“Ñ„'},{'À'}}function n.recruits(i)local W,ae={},a.year*12+a.current()
for c=1,3 do local A=_(i*19+c,ae,#b1);local m=E(b1[A]);local aN
for O,h in ipairs(g.gang)do if h.n==m then aN=true end end;for O,h in ipairs(W)do if h.n==m then aN=true end end
if not aN then W[#W+1]={n=m,f=A==4 or A==6 or A==9,s=8+_(i+c*5,ae+1,22),l=60,c=i}end end
return W
end
function n.hire(h)local d=a.person;local bE=h.s*2
if#g.gang>=5 then a.err=b('ÀİNEéCe[BYO DXZWCLÿUw.');return false end
if g.rep<5 then a.err=b('ûĞ i?ü ÷]MBÏÓHĞ•EQõKQË.');return false end
if d.cash<bE then a.err=b('ÙPã[')..a.dollars(bE)..'.';return false end
return B.tx(function()d.cash=d.cash-bE;g.gang[#g.gang+1]=h;a.err=h.n..b(' NIRË.');return true end)end
local bu={{{'Ğ›íõQJ'},1,90,25},{{'ÀñVRy'},2,220,45},{{'Ğ‘'},3,520,70}}
local bz={{{'ùñõFNÖ á'},-10,0.8},{{'şÁF fTäDG'},12,1.15},{{'ö Ñ„hCóTP*'},0,1}}function n.big(c,bo)local i,d=v.S(a.hero),a.person
local t,u=bu[c],bz[bo]
if#g.gang<c then a.err=b('ù õ: ')..c..'.';return false end
if g.bigDay and D()-g.bigDay<30 then a.err=b('ÀÎCŞàEQB]EÔÊ[').. 30-(D()-g.bigDay)..'.';return false end
if not aL(35,240)then return false end
return B.tx(function()g.last,g.bigDay=D(),D();g.jobs=g.jobs+1;d.energy=d.energy-35;g.pick=nil
return a.Hands.gig('safe',{id='big',c=i,k=c,p=bo,lv=c,dark=1,back='street'})end)end
function n.raid(c,bo,T,s)local i,d=v.S(a.hero)or 1,a.person
local t,u=bu[c],bz[bo]local ca=s and s.bags or 3
return B.tx(function()if s and not s.alarm and ca==0 then ac(i,6);return s.quit and b('Ğ ÄIEYZFTÅoÌ.')or ad(i,b('ÀíMÁì'),60,20,10)and b('÷* jLO ÌøHĞ‘z.')or b('Ğ£òNÖ áFA r.')end
local aj=w(100)<=N(58+bd()-t[4]+aC(d)/2-u[2]-R(aO(i)/4)-(s and s.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)ac(i,25+c*10)local o=E(t[1])..'. 'if aj then
local m=C(t[3]*u[3]*(0.35+ca*0.25)*(80+w(40))/100);local ai=C(m/(1+#g.gang*0.5));aR(d,ai);V(6+c*4)
for O,h in ipairs(g.gang)do h.l=P(100,h.l+10);h.s=P(60,h.s+2)end
o=o..b('Ğ§DHöÍE')..a.dollars(m)..b('FqBXd')..a.dollars(ai)..'.'else
d.health=I(5,d.health-10-w(15));local h=g.gang[w(#g.gang)]
o=o..b('÷J~M XãXHúDQMÄIEÛH')if h and w(2)==1 then for A,j in ipairs(g.gang)do if j==h then table.remove(g.gang,A);break end end;o=o..h.n..b('WCïÏÒ.')end
end
if ad(i,b('öhéÁÈWMÁ'),150,45,aj and 0 or 30)then o=o..b(' öf LMFz.')end
a.log(b('ùÁ'),o)return o
end)end
function n.fight(bY)local i,d=v.S(a.hero),a.person
local au,bp=n.boss(i)if#g.gang<1 and bY~=3 then a.err=b('úZ ÌøWCİH÷uNSCõ.');return false end
if not aL(28,180)then return false end
return B.tx(function()g.last=D();d.energy=d.energy-28
local co=bd()+aC(d)/2+aK()+(g.turf[i]or 0)/4
local o
if bY==2 then
if w(100)<=a.Odds.calc(34+R(g.rep/3),{{k=5,w=5},{k=4,w=2}})then local m=12+w(10);g.turf[i]=P(90,(g.turf[i]or 0)+m);o=au..b(' D^RË áeHĞ§+ èçFÃAp.')
else V(-2);o=au..b('RMFLdAÔ^R R Ñ„Õ.')end
elseif bY==1 then
ac(i,12)if w(100)<=N(50+co-bp,8,92)then local m=18+w(14);g.turf[i]=P(100,(g.turf[i]or 0)+m);V(4);o=b('şCÌøiBqHĞ¤]AË NIjõKEqr&V.')
else d.health=I(5,d.health-10-w(12));g.turf[i]=I(0,(g.turf[i]or 0)-10);for O,h in ipairs(g.gang)do h.l=h.l-8 end;o=b('úDMA×JH')..au..b('sCÉÔQ sZ.')end
else
ac(i,35)if w(100)<=N(22+co-bp/2,5,80)then
g.kills=g.kills+1;g.dead[i]=(g.dead[i]or 0)+1;g.turf[i]=P(100,(g.turf[i]or 0)+45);V(14);d.stress=N(d.stress+30,0,100);g.ghost=D()+8+w(20)o=au..b('ğßCÉó Ñ ÌøHùBL*]ğEeEøUVFAC~QApf.')
if a.Past then a.Past.add(v.title(v.Cities()[i])..b('[DGEpÌøWCDM.'),true)end
if ad(i,b('Ğ£'),200,100,15)then o=o..b(' ÀXødêC~Q.')end
elseif w(100)<=22 then d.health,d.alive,d.deathCause=0,false,'violence';d.deathNote=au..b(' MRfH÷WŞğ éC~YÏ.');aI.checkDeathBio();return true
else d.health=I(4,d.health-35);V(-3);g.vend=D()+5+w(12);o=au..b('R^äjLOHöf êCoÎIjP.')end
end
if(g.turf[i]or 0)>=100 and not g.crown then g.crown=true;if a.Past then a.Past.add(b('Ğ£ÌøiîB')..v.title(v.Cities()[i])..b('  .'))end end
a.log(b('Ğ£ø'),o);a.err=o
return true
end)end
function n.bribe()a.Power.go({k='chief',back='street'})end
function n.income(i)local y=v.Cities()[i];local F=g.turf[i]or 0;return C(F/100*(6+y.class*11)*(F>=100 and 1.4 or 1))end
local function cY(d,q)if a.Odds.hit((a.Odds.run(62)))then return b('öiMFLíÉy^dîHÀ~ZRNÏÄ.')end;d.cash=I(0,d.cash-q.m);d.health=I(6,d.health-12);return b('şàMAp* HúMA')..a.dollars(q.m)..'.'end
local function cL(d,q)if w(100)<=22+aC(d)+aK()then V(2);local m=w(9);d.cash=d.cash+m;return b('ş×CPFU+óUÒHĞ£ OWÎI')..a.dollars(m)..'.'end
if w(100)<=4 then a.Body.die('crime',b('ùEE~ÊQÁHöWÁğE')..a.dollars(q.m)..'.');return''end
d.cash=I(0,d.cash-q.m);return a.Body.hurt(d,w(2)==1 and'ribs'or'head',b('Ğ˜ğEGHÙJò')..a.dollars(q.m)..'.')or b('Ğ˜ğEGë')end
Q.add({st_hit={t={'ÀNãğÖ Ñ„]è'},x={'Ğ¢GC~Q^ÄIKD@HûöNsuáHĞ§Æ T]?ü öŞ jØ ìFÆ~z t@.'},o={
{{'úÊQÁ'},function(d,q)d.cash=I(0,d.cash-q.m);d.stress=N(d.stress+10,0,100);return b('ÙJò')..a.dollars(q.m)..b('HúóÚQM *ÍENBFTUÒFÄ@ë')end},
{{'Ğ‘'},cY},{{'ş'},cL},{{'ÙVhå '},function(d,q)if a.Odds.hit((a.Odds.talk(v.S(a.hero)or 1,30)))then a.Odds.xp(5);return b('Ğ§NÖswİIÏKyAMVMÄIqWB]MD×HúóÅG^&VUBEOë')end;d.cash=I(0,d.cash-q.m);d.stress=N(d.stress+6,0,100);return b('ûıJEVhSHĞ–MFÆàPüHÙJò')..a.dollars(q.m)..'.'end},
{{'ùÊ×Á '},function(d,q)if g.rep>=20 then V(1);return b('ĞœXOHÀ~ZRfÅGY^AEZBAwòq&Õ.')end;d.cash=I(0,d.cash-q.m);return b('Ğ˜d OÍEÉTMHıQÁ&TMğß[')..a.dollars(q.m)..'.'end}}},
st_home={t={'Ğ§ '},x={'şïI~áìFÿApLHöhsQR&äÔ ìQÕ.'},o={{{'ÙåÚÌøõ'},function(d,q)d.cash=I(0,d.cash-q.m);if w(4)==1 then d.cash=d.cash+q.m;return b('ùòB@:RhRNÏdBèøZ&.')end;return b('Ğ£ ')..a.dollars(q.m)..b('Hö DCjÄMAAÏÌ.')end},
{{'ÀÜå*+jã Ç$6'},function(d,q)d.cash=I(0,d.cash-q.m-6);g.lock=D()+360;return b('Ğ£ ')..a.dollars(q.m)..b('HùV+jãæYğzJOIFÆÜMÎ.')end},
{{'÷ŞåpÌø'},function(d,q)if g.rep>=15 then return b('ıRNRÁ MEsïF jÄ+ûuMÄü.')end;d.cash=I(0,d.cash-q.m);return b('Ğ£ÌøBLMBË.')end}}},
st_ghost={t={'ù '},x={'Ğ¢UõWñIÔ&SFT KéCfHöiŞMAW=QõWj.'},o={{{'útA@Ar'},function(d)local m=P(d.cash,40);d.cash=d.cash-m;d.mood=N((d.mood or 60)+12,0,100);d.stress=N(d.stress-15,0,100);return b('öiÜ^A')..a.dollars(m)..b('ÚsïõHĞ§fiDMAë')end},
{{'öåAj'},{health=-6,mood=4,cash=-4},{'ÙòÁFGCÑà.'}},{{'ÀoAÚóe'},function(d)aI.openCase(v.S(a.hero)or 1,b('Ğ¯íÚóe'),20,40,2);d.stress=N(d.stress-40,0,100);return b('÷=VPQIM^ õHöRNÔCÔMÄFpDë')end}}},
st_vend={t={'úUÈRS'},x={'ùñõR ãÓUQ T@FuÁÏR Tæ*ØHösZ u=Á.'},o={{{'Ğ£ØåNÔ'},function(d)if w(100)<=35+bd()then V(6);return b('ı Ã TÅNNÄVM.')end;d.health=I(5,d.health-22);return b('Ğ¢ËRfäM.')end},
{{'ÙPåB Ç$40'},{cash=-40,stress=-6},{'öËÅoMAVCDH÷Rèje+×.'}},{{'Ğ£Êpr'},{stress=6},{'Ğ§rYôÚ GPõRÍB *+õ.'}}}},
st_kid={t={'Ğ£'},x={'ĞœMíz@øPAŞSÒRğôHĞ“VhSFÆéCJ JqHĞ¢JqRNÏÌ.'},o={{{'útA X B'},{mood=10,honor=3},{'Ğ£SQOøBŞ^FÉ^ÄIòiHĞ£^Ä.'}},
{{'ÀDIeKjÄç'},function()V(2);return b('ÙÄAy SMäÄJ ç.')end}}},})local function bG(d)if not d.alive or a.noEvents or Q.q[1]or a.jailed and a.jailed()then return end
local i,y=v.S(a.hero),v.city(a.hero)if g.ghost and D()>=g.ghost then g.ghost=nil;Q.push('st_ghost',{});return end
if g.vend and D()>=g.vend then g.vend=nil;if i then Q.push('st_vend',{})end;return end
if not i or y.ghost or not y.d or D()<(g.hit or 12)then return end
local bC=7-y.d.safe
if bC<=0 then return end
if d.cash>=4 and w(1000)<=C(bC*1.5*((g.turf[i]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
g.hit=D()+25;Q.push('st_hit',{m=P(120,I(3,C(d.cash*(15+w(20))/100)))})
elseif(d.housing=='own'or d.housing=='rent')and d.cash>=10 and D()>(g.lock or 0)and w(1000)<=bC then
g.hit=D()+25;Q.push('st_home',{m=P(90,I(3,C(d.cash*0.2)))})end
end
local function aG(d,bQ)for s,F in pairs(g.heat)do local m=F-(bO(v.S(a.hero))==s and 3 or 8);g.heat[s]=m>0 and m or nil end
if not d.alive then return end
local af=0
local bM=a.jailed and a.jailed()for i,F in pairs(g.turf)do
af=af+n.income(i)if bM or#g.gang==0 or v.S(a.hero)~=i then F=F-(#g.gang>0 and D()%14<7 and 0 or 1)elseif F>=100 then F=101 end
g.turf[i]=F>0 and P(100,F)or nil
end
for i in pairs(g.cop)do local s=a.Power.chiefFee(i);if d.cash>=s then d.cash=d.cash-s else g.cop[i]=nil end end
local aP=0;for O,h in ipairs(g.gang)do aP=aP+3+R(h.s/8)end
if bM then aP=0;for O,h in ipairs(g.gang)do h.l=h.l-1 end end
g.inc=af-aP
if d.cash+af>=aP then d.cash=d.cash+af-aP else d.cash=0;for O,h in ipairs(g.gang)do h.l=h.l-20 end end
for c=#g.gang,1,-1 do local h=g.gang[c];h.l=P(100,h.l+(g.inc>0 and 1 or-2))if h.l<=15 then table.remove(g.gang,c);local cu=w(3)==1;if cu then aI.openCase(v.S(a.hero)or h.c,b('şeğÍELQOT'),60,30,5)end
a.log(b('Ğ‘'),h.n..(cu and b(' Á &=VPQõäJTMRÁ.')or b(' ÁğÖÅGÿO.')))end end
local i=v.S(a.hero)if i and not bM and not a.noEvents and aO(i)>=55 and w(100)<=aO(i)-45 then
aI.openCase(i,b('Ğ +AÔàPQD×'),80,25,3);ac(i,-30)local o=b('úÛqHÀYòÚDQFMAAdEØ.');a.log(b('Àø'),o);if bQ then bQ.stopReason=o end
elseif g.rep>=10 and i and w(18)==1 and not Q.q[1]then Q.push('st_kid',{})end
end
local function az()local d,i=a.person,v.S(a.hero)local y=i and v.Cities()[i];if y and y.ghost then i=nil end
a.header(b('Ğ£ø'),n.title()..(g.kills>0 and b(' Â·WBVtA')..g.kills or''))
a.bar(80,b('Ğ˜  ø'),g.rep,100);a.bar(108,b('öOOCLÌø'),aO(i),100)a.text(16,134,b('Ğ   T+DJÈ&×FBJOø+ë'),448,16)
a.tabs({b('ş'),b('Ğ‘'),b('Ğ ')})if not i then a.wrap(b('ö wæJåàHĞ‘QA=È.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b('ı'),n.pocket)
a.btn(164,206,152,50,b('Ğ›'),n.shoplift)a.btn(320,206,152,50,b('À'),n.mug)local db,aH=a.Odds.caught(i,14)a.text(16,259,b('Àõ: ')..db..b('  100 Â· ')..a.Odds.why(aH,2),448,15)a.bold(16,277,b('Ğ—MÖI é+Z Ç2,5 '),448,17)
for c,M in ipairs(b0)do local o=E(M);a.btn(8+(c-1)%2*236,298+R((c-1)/2)*60,228,54,(a.ru and(o:gsub('^Ğ´','Ğ”'):gsub('^Ğº','Ğš'):gsub('^Ğ¾','Ğ'))or o),function()n.burgle(c)end)end
a.bold(16,424,b('Ğ‘ßCQEğô'),448,18)
if g.pick then
for c,u in ipairs(bz)do a.btn(8,450+(c-1)*58,464,52,E(u[1]),function()n.big(g.pick,c)end)end
a.btn(8,626,464,52,b('À'),function()g.pick=nil end)else
for c,t in ipairs(bu)do a.btn(8,450+(c-1)*58,464,52,E(t[1])..b(' Â· õ ')..c..b(' Â·  ')..a.dollars(C(t[3]*1.4)),function()g.pick=c end)end
a.text(16,634,b('Ğ—BDEKEDBFBOdyEßë'),448,16)end
elseif a.filter==2 then
local e=206
for c,h in ipairs(g.gang)do
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=h.n,cid=h.c or 1,fem=h.f,craftId=1},h.l<35 and 2 or nil)
a.bold(72,e+6,h.n,200,19);a.text(72,e+32,b(' ')..h.s..b(' Â·RNeDI')..h.l,270,17)a.btn(352,e+7,112,44,b('ö'),function()B.tx(function()table.remove(g.gang,c)end)end);e=e+63
end
a.text(16,e+2,b('Ğ˜àW=Q[')..a.dollars(g.inc or 0)..b('ÚCX'),448,17);e=e+28
if#g.gang<5 then
for O,h in ipairs(n.recruits(i))do if e<620 then
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=h.n,cid=h.c,fem=h.f,craftId=1})a.bold(72,e+6,h.n,200,19);a.text(72,e+32,b(' ')..h.s..b(' ÇÁKÅe'),270,17)
a.btn(332,e+7,132,44,b('ö Â· ')..a.dollars(h.s*2),function()n.hire(h)end);e=e+63 end end
end
else
local au,bp=n.boss(i);local F=g.turf[i]or 0
a.bar(214,v.title(y),F,100)local e=a.wrap(F>=100 and b('Ğ“îRHÀãBiwIAõAAQFOÆÉLS.')or b('Ğ¥ ø: ')..au..b('HĞ•E^B')..bp..b(',  ')..C(bd()+aC(d)/2+aK())..'.',246,444,25,3)+8
if F<100 then
a.btn(8,e,464,56,b('öwOIÍEõ'),function()n.fight(1)end)a.btn(8,e+62,464,56,b('şàVhSdEJQ'),function()n.fight(2)end)a.btn(8,e+124,464,56,b('Ğ£ ...'),function()a.confirm(b('ÀApD×?'),b('ĞœêÓLÏIËZHÀXødzÄPFBeõÅoKÈ.'),function()n.fight(3)end,b('Ğ˜'))end)
end
e=e+(F<100 and 190 or 6)a.btn(8,e,464,56,b('ùMOÚÌø[')..(g.cop[i]and b('pq+D*')or a.Power.knownChief(i)==false and b('')or b('LVhS')),n.bribe)e=e+70
for s,u in pairs(g.turf)do if e<650 then a.text(16,e,v.title(v.Cities()[s])..': '..u..b('  100 Â·  ')..a.dollars(n.income(s)),448,18);e=e+25 end end
if e<640 then a.wrap(b('Ğ¢AîBLRËFAfWVK*Á Ìø.'),e+4,444,22)end
end
a.bottom(a.back)end
B.reg('street',{wire=cS,reset=function()g=ak()end,day_step=bG,week_end=aG,
extra=function()return g end,setExtra=function(j)g=ak();for c,F in pairs(j)do g[c]=F end end,deal_cards=function(al)al[#al+1]={b('Ğ£ø: ')..n.title(),function()if g.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=az,burgle=cQ,mug=cR},
})
end
do
local a=B.V
local R,P,I,C,N,dg=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp,B.math.abs
local b,_=a.L,a.roll
local v,bv,X,Q,aq,L,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local a6,bB,bi,w=ap.G,ap.act,ap.finish,Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local n={}a.Gigs=n
local g={day=-1,n=0}function n.get()return g end
local function cT(m)return L.has('eye')or L.s(6)>=m end
local b2={{'SzU'},{'~oKpJq'},{'LJz'},{'~oKpf'}}
a6.purse={name={'Ğ§é+Tô'}}function a6.purse.new(s,aB)local m=3+(aB>=2 and 1 or 0)+(aB>=3 and w(2)-1 or 0)s.p={};for c=1,m do s.p[c]=w(3)end;s.p[w(m)]=4;if m>=5 then local c=w(m);s.p[c]=4 end
s.need,s.got,s.al,s.i,s.left,s.h,s.who=3+(aB>=2 and 1 or 0),0,0,w(m),12+(L.has('pick')and 2 or 0),{},w(9999)
s.h[1]=s.p[s.i]end
local function cf(s)s.i=s.i%#s.p+1;s.left=s.left-1;s.h[#s.h+1]=s.p[s.i];if#s.h>8 then table.remove(s.h,1)end
if s.left<=0 and s.got<s.need then s.quit=1;bi(0,b('ÀoÁ Jq+AÁ QÁRtC óZ.'))end end
function a6.purse.draw(s,e)local cg=s.p[s.i]a.card(8,e,180,196);a.Face.who(16,e+10,1.55,{name='m'..s.who,cid=1,fem=false,age=25+s.who%45},s.al>=50 and 2 or nil)local Z,an,ab=250,e+92,C(54*s.got/s.need)for c=0,2 do a.box(Z+40+c,an-ab-16+c,100-c*2,80-c*2)end
a.ink(Z+82,an-ab-4,16,10);a.cut(Z+86,an-ab-1,8,4)a.cut(Z,an,190,100);for c=0,1 do a.box(Z+c,an+c,188-c*2,100-c*2)end
for c=0,15 do a.ink(Z+8+c*11,an+8,6,2)end;for c=0,7 do a.ink(Z+8,an+14+c*11,2,6);a.ink(Z+178,an+14+c*11,2,6)end
for c=0,8 do a.line(Z+24+c*16,an+92,Z+34+c*16,an+78)end
e=e+208
a.bold(16,e,b('÷ ')..E(b2[cg]),448,23)local y={};for c=1,#s.h do y[c]=E(({{''},{''},{''},{'öĞ«'}})[s.h[c]])end
a.wrap(b('Ğ‘: ')..table.concat(y,', ')..'.',e+32,444,22,2)
if cT(7)then a.text(16,e+80,b('Ğ“ÛÚTqU[MC')..E(b2[s.p[s.i%#s.p+1]])..'.',448,17)end
a.bar(e+106,b('À'),s.al,100)a.text(16,e+134,b('şEJqdYV[')..s.left..b(' Â·RÏÆ')..s.got..'/'..s.need,448,18)
e=e+168
a.btn(8,e,228,70,b('Ğ¢'),bB(function()if cg==4 then s.al=s.al+I(18,62-L.s(3)*4-(L.has('soft')and 10 or 0))else s.al=s.al+3 end
s.got=s.got+1
if s.al>=100 then bi(0,b('Ğ•EÃí]áBqHûöËÚñ?ü öãÃ DMEñ@I.'));return end
if s.got>=s.need then bi(s.al<15 and 3 or s.al<55 and 2 or 1,b('ıQÁ&O ]HÀGê+LÛY^Rf BFÆiLÏÄ.'));return end
cf(s)end))a.btn(244,e,228,70,b('ùõ'),bB(function()s.al=I(0,s.al-8);cf(s)end))
a.btn(8,e+76,464,56,b('úAÅDAÃT'),bB(function()s.quit=1;bi(0,b('öiN=MHĞ­ÆêCrw.'))end))end
a6.load={name={'À'}}local a7={
{'fair_till',{'ùBCB^Z'},{'Ğ¢hVí~BpfäÜ^Bq THĞ§fsÌÈ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'÷ìåPáWB'},{'÷XFTPiAyF~h+LàzÉØ.'},'load',180,22,1,21,{5,10}},
{'till',{'ÀYOITJ'},{'ıf GUFïFÍE@FÓy êCÉêU.'},'till',180,12,0.9,9},{'cart',{'ÀàÃåQÍ'},{'ıø&SFIU.'},'load',150,22,0.9,21},
{'feast',{'Ğ eåpq'},{'÷*æÜFAÑ„øôBAYó ËØF~h&SzfÅrOZ.'},'order',210,16,1,20},{'books',{'ÀGïåUBÛ×OT'},{'Ğ›×OÚèqUFÆÍEuÈqz~HıKL@.'},'ledger',120,8,1,11},
{'key',{'úáIjãRV'},{'÷ éFõ ÁRtC O.'},'lock',90,8,0.9,3},{'lost',{'ù '},{'úÃMeCßøE-Æ àîHĞ–O êFÓÍEéC]Ì.'},'seek',120,14,0.8,8},
{'mow',{'÷Îå'},{'Ğ›ğßFGB*T.'},'field',180,22,0.9,8,{6,9}},{'fence',{'ÀZåÎ='},{'Ğ§UïEVhKJeCEHĞ“IXS.'},'truth',120,8,0.8,14},
{'pipe',{'ÀñOIÃRÚM'},{'öÚMCEÿX~ÕHĞ¥ó éCVKË á.'},'pipes',150,16,1.1,18},{'snow',{'Ğ ÖAGq'},{'ÀAXYÈFôAçë'},'load',180,22,1,10,{11,3}},
{'cheat',{'ıfB&UZ'},{'û÷S+DGFØsq+=@eFJOøÚLËüHĞ¥óÚqzuAÛj.'},'till',150,12,2.2,9,nil,{{'úôÚÕPQ'},16,14,7}},
{'cook',{'ÀJåéCO'},{'ö OCXÓDÊ@FrğHùMàV+óhÅo=zjJ.'},'ledger',120,8,2.6,11,nil,{{'ÀYQí'},18,30,10}},
{'safe',{'öáIyhç&Ñ„'},{'û÷Ñ„ HÀñHıyhBêCÉVrü.'},'lock',120,12,3,3,nil,{{'ö'},22,40,14}},{'night',{'ùñ]dLÃíÖWÛe'},{'Ğ¯ÿAÁCATõHûĞ§füFVhKQVR ë'},'load',180,24,2.4,19,nil,{{'ıyJôØ'},18,30,12}},
}local function bD(bn)for O,K in ipairs(a7)do if K[1]==bn then return K end end end
function n.pay(i,K)return I(2,C((bv.meanWeeklyWage(v.Cities()[i])or 20)/5*K[7]))end
function n.offers(i)local W,cz,ae={},{},a.current()for c=1,12 do
local A=_(i*37+c,981+D(),#a7);local K=a7[A];local h=K[9]
local aU=#W==3
if not cz[A]and(not h or h[1]<=h[2]and ae>=h[1]and ae<=h[2]or h[1]>h[2]and(ae>=h[1]or ae<=h[2]))and(K[10]~=nil)==aU then cz[A]=true;W[#W+1]=K;if#W==4 then break end end
end
if#W<4 then for O,K in ipairs(a7)do if K[10]and _(i+D(),985,4)==1 then W[#W+1]=K;break end end end
return W
end
function n.take(bn)local d,i,K=a.person,v.S(a.hero),bD(bn)if not i or not K then return false end
if g.day==D()then a.err=b('úpLJ~ís@HÙBÎízV.');return false end
if d.energy<K[6]+6 then a.err=b('ùCPzYGDHöSw.');return false end
if ap.cur and not ap.cur.stars then a.screen='hands';return false end
if not aq.spend(K[5])then return false end
return B.tx(function()g.day=D();d.energy=d.energy-K[6];d.satiety=I(0,d.satiety-5)
local aB=X.craftLevel(d,K[8])>=45 and 3 or X.craftLevel(d,K[8])>=15 and 2 or 1
return ap.gig(K[4],{id=bn,c=i,lv=aB,dark=K[10]and 1 or nil,back='gigs'})end)end
n.ENDS,n.NAMES={},{}B.mods.street.wire()function n.title(s)local K=bD(s.gig.id);return K and E(K[2])or n.NAMES[s.gig.id]and E(n.NAMES[s.gig.id])or nil end
function n.done(s,T)local p,d=s.gig,a.person
if n.ENDS[p.id]then return n.ENDS[p.id](s,T,p)or''end
local K=bD(p.id);if not K then return''end
g.n=g.n+1
local m=C(n.pay(p.c,K)*({0.25,0.75,1,1.35})[T+1]*(L.has('deft')and 1.25 or 1))if s.quit then m=0 end
d.cash=d.cash+m
local o=m>0 and b('ÙP^A')..a.dollars(m)..'. 'or b('ùCjP^H')local ab=({0,1,2,3})[T+1];if ab>0 then X.gainCraft(d,K[8],ab);o=o..X.craftName(K[8])..' +'..ab..'. 'end
if T==3 then d.mood=P(100,(d.mood or 60)+6);if not K[10]then a.Politics.addFame(p.c,2);o=o..b('úRfæVhİH')end end
if K[10]then
local M=K[10];a.Street.name(1)local c6=L.caught(p.c,M[2]+(T==0 and 14 or T==3 and-8 or 0))if L.hit(c6)then a.EduLaw.openCase(p.c,E(M[1]),M[3],M[4],4);a.Politics.addFame(p.c,-6);o=o..b('öGÅoÁ DVHĞ‘z.')else o=o..b('ùÆOÍEÉQ.')end
end
a.log(b('ÀYJ~T'),E(K[2])..(m>0 and': '..a.dollars(m)or'')..'.')return o
end
function n.leave(p)a.screen=p.back or(v.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cE={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'IÖÚ*'},truth={' Á'},pipes={''}}
local function az()local i=v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then a.screen='map';return end
a.header(b('ÀYJ~ç'),v.title(y)..b(' Â·sÎí@UdT+@'))local e=a.wrap(g.day==D()and b('ùBÍYRi~J~MHÙBLwKVCç.')or b('Ğ§r CJUFrğßCjPİHúpJ~Bs@.'),72,444,22,2)+8
for O,K in ipairs(n.offers(i))do
a.card(8,e,464,114,function()n.take(K[1])end)a.bold(20,e+8,E(K[2]),330,20);a.bold(352,e+8,b(' ')..a.dollars(C(n.pay(i,K)*1.35)),112,19)a.wrapAt(E(K[3]),20,e+36,436,21,2)local f=K[5]/60;a.text(20,e+88,(f%1==0 and R(f)or R(f)..(a.ru and',5'or'.5'))..b('  ÇYGDI-')..K[6]..' Â· '..E(cE[K[4]])..(K[10]and b(' Â· õ: ')..L.caught(i,K[10][2])..'%'or''),440,16)
e=e+119
end
a.btn(8,622,464,56,b('÷Öy]dJ~'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function bG()local s=ap.cur;if s and s.gig and not s.stars and D()>=(s.day or 0)+1 then s.quit=1;ap.finish(0,b('örRFAQEJM^ÎIË.'));ap.cur=nil end end
local function aG(d,bQ)local i=v.S(a.hero);local y=i and v.Cities()[i]if not d.alive or not y or y.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and d.cash<6 and d.health>15 then
local m=I(5,C((bv.meanWeeklyWage(y)or 20)*(0.3+L.s(1)*0.02)))
d.cash=d.cash+m;d.energy=I(10,d.energy-12)if D()>=(g.poor or 0)then g.poor=D()+28;a.log(b('ÀÁÿ'),b('ş@ÍWCÜMÎHĞ ÃMAqyiB')..a.dollars(m)..b('RW=QõHùB PUFpWU.'))end
end
if d.cash<12 and d.health<45 and D()>=(g.bed or 0)then
g.bed=D()+35;d.illness=I(0,(d.illness or 0)-2);X.heal(d,22)a.log(b('Ğ‘ßOøBd=È'),b('÷Î=A~QAfRğwPÏõÅMPHĞ›KçİZäDGÜõ.'))
end
end
B.reg('gigs',{week_end=aG,reset=function()g={day=-1,n=0}end,day_step=bG,extra=function()return g end,setExtra=function(j)g={day=-1,n=0};for c,F in pairs(j or{})do g[c]=F end end,deal_cards=function(al)local i=v.S(a.hero);if i and not v.Cities()[i].ghost then al[#al+1]={b('ÀYJ~ç[ÎípÍY'),a.go('gigs')}end end,
screens={gigs=az},})
end
do
local a=B.V
local R,P,I,C,N=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,_=a.L,a.roll
local v,X,Q,aq,L=a.World,a.Hero,a.Scene,a.Week,a.Odds
local w=Q.dice
local function E(F)return b(F[1],F[2])end
local function D()return a.elapsed or 0 end
local n={}a.Ring=n
local g
local function ak()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
g=ak()function n.get()return g end
local ag={{{'Ğ‘'},{'ÀNPçFdAyHĞ¦@KDá.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'ıVÁFjPFtÈCJ^HĞ¦@K^È.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘AÚM'},{'Ğ‘ÖÅJ^äÖRJHÀPKGFBïõÚÌø.'},{1.1,1,0.9},1,1.3,3},
}n.KIND=ag
local bw={{{'÷@K ñT'},{'ñAFŞOíÉS'}},{{'À ÷'},{'wKÁFÆLÁKL Ãç'}},{{'À Ğ '},{'BÍEXõKCuAJ]'}},
{{'Ğ“ Ğ¢'},{'XSFLZ ÆSzØá'}},{{'ĞœQO Ğ–NV'},{'WBuBFyBÉS'}},{{'Ğœ Ğ¯'},{'TUdØCp'}},
{{'ıø Ğ“'},{'*qUdìFÆMøiLZWYİ'}},{{'Ğœ Ğ“'},{'N=ğr óUÒ'}},{{'Ğ§ry Ğ–QÖÈ+Ğœ'},{'ŞJ Yó JFfË'}},
}local b4={{{'Ğ‘Dá+Ø'},{'÷^È+Ø'},{'Ğ—ÿ'},{'Ğ£'}},{{'Ğ—'},{'Ğ‘'},{'Ğ£'},{'ö'}}}local cJ={{'LMÒRNÁWBeT'},{'~YKEME]j'},{'LM ãAAÏæXV'},{'LTqUdA~oKpqAÃç'}}
local function bU(r)return r.k==2 and b4[2]or b4[1]end
function n.foe(ah)local m=P(9,g.r[ah]+1);return m,bw[m],2+m*1.05+(ah==3 and 0.5 or 0)end
function n.prize(i,ah)local m=n.foe(ah);local df=a.Civic.meanWeeklyWage(v.Cities()[i])or 20;return I(3,C(df/5*(0.8+m*0.45)*ag[ah][6]*(0.8+L.s(5)*0.04)))end
function n.can(ah)local d,i=a.person,v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then return false,b('şJdwIÉ r.')end
if y.class<ag[ah][4]then return false,b('Ğ óB ÑZæîCU.')end
if D()-g.last<5 then return false,b('÷óAÿÁWCÌHş+E[').. 5-(D()-g.last)..'.'end
if d.inj then return false,b('÷ JWCÔDİ.')end
if d.health<45 then return false,b('öJ sïATzXV[*d@C45.')end
if d.energy<35 then return false,b('ùéÓ~di35ğYGD.')end
return true
end
function n.start(ah,a3)local aj,h=n.can(ah);local d,i=a.person,v.S(a.hero)if not aj then a.err=h;return false end
a3=a3 or 0
if d.cash<a3 then a.err=b('ùCPzpDÕ.');return false end
if not aq.spend(120)then return false end
return B.tx(function()local m,aw,bT=n.foe(ah)local cN=X.craftLevel(d,24)d.cash=d.cash-a3;d.energy=d.energy-22;g.last=D()g.f={k=ah,c=i,n=m,lv=bT,st=a3,pay=n.prize(i,ah),rd=1,ex=1,hp=60+L.s(2)*5+L.s(1)*2,br=50+L.s(2)*6,ehp=C(60+bT*7),ebr=C(50+bT*6),pt=0,ept=0,cr=cN,
say=E(aw[1])..b(': ')..E(aw[2])..'.'}g.f.mh,g.f.mb,g.f.meh,g.f.meb=g.f.hp,g.f.br,g.f.ehp,g.f.ebr
n.think();a.screen='fight';return true
end)end
function n.think()local r=g.f
local a4=r.ebr<25
r.m=a4 and({3,3,1,4})[w(4)]or({1,1,2,2,2,3,4,r.ehp<r.meh*0.4 and 3 or 1})[w(8)]
r.tl=w(100)<=N(44+L.s(6)*5+(L.has('eye')and 12 or 0)-r.n*2,40,96)and r.m or w(4)end
local cI={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local bZ={7,13,-9,5}function n.act(h)local r,d=g.f,a.person
if not r or r.over then return false end
return B.tx(function()local J=ag[r.k][3]local c=cI[h][r.m]local q,t=c[1],c[2]if h==4 and L.has('duck')and r.m~=4 then t=t*0.4;q=q+0.15 end
local ai=(L.s(1)*J[1]+L.s(3)*J[3]+L.s(2)*0.3*J[2])*0.95+r.cr/14+3
local bJ=r.lv*2.15+4
if r.br<15 then ai=ai*0.6 end;if r.ebr<15 then bJ=bJ*0.6 end
if L.has('fist')then ai=ai*1.25 end
q,t=C(q*ai*(80+w(40))/100),C(t*bJ*(80+w(40))/100*(1-(L.s(3)-5)*0.03))r.ehp,r.hp=I(0,r.ehp-q),I(0,r.hp-t);r.pt,r.ept=r.pt+q,r.ept+t
r.br=N(r.br-bZ[h],0,r.mb);r.ebr=N(r.ebr-bZ[r.m],0,r.meb)local c0=a.lower(E(bU(r)[r.m]))r.say=b('ö: ')..a.lower(E(bU(r)[h]))..b('. ú: ')..c0..'. '..(q>0 and t>0 and b('şÜMÎIu[r ')..q..b(',  ')..t..'.'or q>0 and b('À! Ğ• -')..q..'.'or t>0 and b('ÀGD^[-')..t..'.'or b('ÀÌíèzïÏI@.'))
if r.ehp<=0 then return n.over(true,true)elseif r.hp<=0 then return n.over(false,true)end
r.ex=r.ex+1
if r.ex>5 then r.ex=1;r.rd=r.rd+1;r.br=P(r.mb,r.br+18+L.s(2)*2);r.ebr=P(r.meb,r.ebr+24);r.hp=P(r.mh,r.hp+L.s(2))if r.rd>3 then return n.over(r.pt>r.ept,false)end
r.say=r.say..b(' Ğ“. Ğ  ')..r.rd..'.'end
n.think();return true
end)end
function n.yield()if not g.f or g.f.over then return false end;return B.tx(function()return n.over(false,false)end)end
function n.over(as,bN)local r,d=g.f,a.person
local o
r.over,r.win=true,as
a.Politics.addFame(r.c,r.k<3 and(as and 3 or 1)or 0)X.gainCraft(d,24,as and 3 or 1);L.grow(r.k==2 and 1 or 3,8);L.grow(2,6);L.xp(as and 8+r.n*4 or 5)local bK=C((1-r.hp/r.mh)*26*ag[r.k][5]*(L.has('nine')and 0.7 or 1))d.health=I(6,d.health-bK)
if as then
g.w=g.w+1;g.r[r.k]=P(9,g.r[r.k]+1);local m=r.pay+r.st*2;d.cash=d.cash+m;g.won=g.won+m
d.mood=P(100,(d.mood or 60)+12)o=(bN and b('ú KASzËH')or b('÷dLR ÃÕH'))..b('ö ')..a.dollars(m)..'.'
if r.n==9 and not g.ch[r.k]then g.ch[r.k]=true;if a.Past then a.Past.add((r.k==3 and b('ÀNÔRÚM DJÈ[')or b('Ğ§ry DJÈ['))..a.lower(E(ag[r.k][1]))..'.',true)end;o=o..b(' ö !')end
else
g.l=g.l+1;if g.r[r.k]>0 and w(2)==1 then g.r[r.k]=g.r[r.k]-1 end
local m=r.k<3 and C(r.pay*0.3)or 0;d.cash=d.cash+m
o=(bN and b('À~Xã TMdÌFrRiMH')or b('÷dL éõ ÃÕH'))..(m>0 and b('Ğ—BQÜI')..a.dollars(m)..'.'or'')
if bN and w(100)<=20+r.n*3+(r.k==3 and 20 or 0)-(L.has('nine')and 15 or 0)and a.Body then local h=a.Body.hurt(d,({'ribs','head','arm'})[w(3)],b('Ğ‘+jy^dJFr Ø.'));if h then o=o..' '..h end end
end
if bK>0 then o=o..b(' Ğ— -')..bK..'.'end
if r.k==3 then
if a.Street then a.Street.name(as and 2 or 1)end
if L.hit(R(L.caught(r.c,8)/2))then a.EduLaw.openCase(r.c,b('ùjyÈC'),C(20+r.pay),8,5);o=o..b(' úÛq! öÅNÄMFz.')end
end
a.log(E(ag[r.k][1]),E(bw[r.n][1])..': '..(as and b('')or b(''))..'.')r.say=o
return true
end
Q.add({ring_fix={t={'À=êOCN=ğr'},x={'Ğ§QVÅzG+AéA@ËHûö&~ iIE* JHöK{n}HĞ•òÉFIRÎw@ü.'},o={
{{'ö  '},function(d,q)d.cash=d.cash+q.m;g.l=g.l+1;g.last=D();for c=1,3 do g.r[c]=I(0,g.r[c]-1)end;a.Politics.addFame(v.S(a.hero),-6);d.mood=I(0,(d.mood or 60)-12);return b('öiMAJ×HĞœMípMÁCjÛMFy D^WBfÅİ.')end},
{{'ú'},function(d)a.Politics.addFame(v.S(a.hero),4);if L.hit(L.prey()/3)then d.health=I(8,d.health-16);return b('öRÎw@CfRDU^AGÁHĞ—PE&~RiL=^.')end;return b('úÚMÅËAALD^WBf.')end},
{{'öİI@AAL=S'},function(d,q)if L.hit((L.fight(38)))then d.cash=d.cash+q.m*2;g.w=g.w+1;g.last=D();if a.Street then a.Street.get().vend=D()+4+w(8)end;return b('öiL=^AAòqHùñõÚ ã]A-ÆXEXM.')end;d.health=I(8,d.health-18);g.l=g.l+1;g.last=D();return b('öfÚ^AteFAÑÆuCÍ.')end}}}})
local function aG(d)if not d.alive or a.noEvents or Q.q[1]or g.w<3 or D()-g.last>40 or not v.S(a.hero)then return end
if w(9)==1 then local m=15+g.w*4;Q.push('ring_fix',{n=a.dollars(m),m=m})end
end
local cB={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bg={}local function cV(j,e,M,aD,bc,cs)local a={ink=function(q,t,J,f)cs(q,t,J,f,1)end,cut=function(q,t,J,f)cs(q,t,J,f,0)end}local z=aD==4 and-16 or aD==2 and 10 or aD==3 and-4 or 0
local U=cB[aD]local function aa(bR,bs,cc,da,ch)
local a2={}local function ce(u)if ch==1 then a.ink(u[1],e+u[3],u[2],u[4])else a.cut(u[1],e+u[3],u[2],u[4])end end
local cl,cv={},{}for c=1,#bR do
local u=bR[c];local q,t={},{};cl[c],cv[c]=q,t
for m=0,8 do
local y=m/8;local bF=u[2]+(u[5]-u[2])*y;local a1=u[3]+(u[6]-u[3])*y+da;local bf=u[1]+(u[4]-u[1])*y
if a1>0 then
for x=I(bs,bs+2*R((bF-a1-bs)/2)),P(cc,R(bF+a1)),2 do
local f=x-bF;local J=a1*a1-f*f
if J>0 then J=J^0.5;if not q[x]or bf-J<q[x]then q[x]=bf-J end;if not t[x]or bf+J>t[x]then t[x]=bf+J end end
end
end
end
end
B.V.pause(12)for x=bs,cc,2 do
local o={}
for c=1,#bR do local q=cl[c][x];if q then
local m=#o+1;while m>1 and o[m-1][1]>q do o[m]=o[m-1];m=m-1 end
o[m]={q,cv[c][x]}end end
local m,A=1,0
while m<=#o do
local q,t=o[m][1],o[m][2]while o[m+1]and o[m+1][1]<=t do m=m+1;t=I(t,o[m][2])end
m=m+1
local Z,J=C(M>0 and j+q or j-t),I(1,C(t-q))
A=A+1
if ch<3 then
local u=a2[A]if u and u[3]+u[4]==x and math.abs(u[1]-Z)<=1 and math.abs(u[2]-J)<=2 and u[4]<8 then u[4]=u[4]+2
else if u then ce(u)end;a2[A]={Z,J,x,2}end
elseif x%6==0 then local S=I(2,C(J*0.42));a.ink(M>0 and Z or Z+J-S,e+x,S,1)end
end
end
for O,u in pairs(a2)do ce(u)end
end
local aX={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,z*0.5,30,15},{z*0.5,30,15,z,6,18},{z-8,2,9,z+12,2,9},{z+2,-6,8,z*1.2+6,-20,7},{z*1.3+7,-32,15,z*1.3+11,-22,10},{z*1.3+21,-27,3,z*1.3+24,-24,3}}
local ba={{U[7]+z,U[8],9,U[9]+z-4,U[10],7},{U[9]+z,U[10],11,U[9]+z+4,U[10],11}}local aT={{U[1]+z,U[2],10,U[3]+z,U[4],7},{U[3]+z,U[4],7,U[5],U[6],6},{U[5],U[6],12,U[5]+5,U[6],11}}if bc then
aa(ba,-20,30,2,2);aa(ba,-20,30,0,1)aa(aX,-50,144,2,2);aa(aX,-50,144,0,1)
aa(aT,-36,32,3,2);aa(aT,-36,32,0,1)for c=0,5 do a.cut(j+(z*0.6-14+c)*M-(M<0 and 10 or 0),e+12+c*5,10,1)end
a.cut(j-16,e+48,32,3);a.cut(j+14*M-1,e+54,3,18);for c=0,3 do a.cut(j+17*M-(M<0 and 6 or 0),e+74+c*5,6,1)end
a.cut(j+C(z*1.3+15)*M-2,e-32,4,2)
for c=0,3 do a.cut(C(j+(U[5]+2)*M)-4,C(e+U[6]-7+c*2),7-c,1)end
else
aa(ba,-20,30,2,1);aa(ba,-20,30,0,2)aa(aX,-50,144,2,1);aa(aX,-50,144,0,2);aa(aX,-14,138,-1,3)a.ink(j-15,e+50,30,22)a.ink(j+C(z*1.3+15)*M-2,e-33,4,3)
local ci=j+C(z*1.3+4)*M;for c=0,11 do local J=R((225-(14-c*2)^2)^0.5);local S=c<4 and J*2-c*2 or 12-c;a.ink(M>0 and ci+2-J or ci-2+J-S,e-46+c*2,S,2)end
aa(aT,-36,32,2,1);aa(aT,-36,32,0,2);aa(aT,-36,32,-1,3)end
end
local function cb(j,e,M,aD,bc)
local ck=aD+(bc and 10 or 0)+(M>0 and 100 or 0)local d=bg[ck]if not d then
d={};local m=0
cV(j,e,M,aD,bc,function(q,t,J,f,s)d[m+1],d[m+2],d[m+3],d[m+4],d[m+5]=q,t,J,f,s;m=m+5 end)bg[ck]=d
end
if a.dry then return end
for c=1,#d,5 do if d[c+4]==1 then a.ink(d[c],d[c+1],d[c+2],d[c+3])else a.cut(d[c],d[c+1],d[c+2],d[c+3])end end
end
local function cU()local r=g.f
if not r then a.screen='ring';return end
if not r.over and a.Rules.gate('fight')then return end
local aw=bw[r.n]a.header(E(ag[r.k][1]),r.over and(r.win and b('')or b(''))or b(' ')..r.rd..b('  3 Â·&Pí')..r.ex..b('  5'))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,E(aw[1]),224,18)local function bb(j,e,F,h,aU)a.box(j,e,220,14);local m=C(216*F/I(1,h));if aU then a.ink(j+2,e+2,m,10)else for u=0,m-2,4 do a.ink(j+2+u,e+2,2,10)end end end
bb(16,90,r.hp,r.mh,true);bb(244,90,r.ehp,r.meh,true);bb(16,108,r.br,r.mb);bb(244,108,r.ebr,r.meb)
a.text(16,124,b(' ')..r.hp..b(' Â·  ')..r.br,220,15);a.text(244,124,b(' ')..r.ehp..b(' Â·  ')..r.ebr,224,15)a.Pen.hall(r.k)cb(162,248,1,r.pose or 3,true);cb(318,248,-1,r.over and 3 or r.tl,false)
if a.dry then return end
if r.over then
a.wrap(r.say,424,444,27,6)a.btn(8,610,464,70,b('Ğ£  '),function()B.tx(function()g.f=nil end);a.screen='ring'end);a.backFn=function()B.tx(function()g.f=nil end);a.screen='ring'end;return
end
local e=a.wrap(r.say,418,416,22,3);a.Rules.mark('fight',440,456)a.bold(16,486,b('÷ ')..E(cJ[r.tl])..'.',448,18)for c,m in ipairs(bU(r))do a.btn(8+(c-1)%2*236,514+R((c-1)/2)*60,228,54,E(m),function()r.pose=c;n.act(c)end)end
a.btn(8,638,464,48,b('÷'),n.yield)
a.bottom(function()a.err=b('Ğ˜ oBÔYKLCy.')end)end
local function az()if g.f then a.screen='fight';return end
if next(bg)then bg={}end
local i=v.S(a.hero);local y=i and v.Cities()[i]if not y or y.ghost then a.screen='map';return end
a.header(b('Ğ‘'),b(' ')..g.w..b(' ÇLJO+')..g.l..(g.won>0 and b(' Â·  ')..a.dollars(g.won)or''))a.text(16,68,b('÷ ')..L.s(1)..b(' Â·ReÌ×DI')..L.s(2)..b(' ÇVÜI')..L.s(3)..b(' Â·  ')..X.craftLevel(a.person,24),448,17)
local e=94
for c,u in ipairs(ag)do
local m,aw,aB=n.foe(c);local aj,h=n.can(c)a.card(8,e,464,172);a.Face.who(14,e+8,0.72,{name='foe'..m..c,cid=1,fem=false,age=22+m*2,craftId=3})a.bold(104,e+8,E(u[1])..(g.ch[c]and b(' Â·Riry')or b(' ÇD@I')..m..b('  9')),360,19)
a.wrapAt(E(u[2]),104,e+34,356,19,2)a.text(104,e+76,E(aw[1])..b(', ÿ ')..C(aB)..b(' Â·  ')..a.dollars(n.prize(i,c)),360,16)if aj then
a.btn(14,e+106,222,58,b('ö'),function()n.start(c,0)end)local aQ=I(2,R(P(a.person.cash,n.prize(i,c)*2)))
if a.person.cash>=2 then a.btn(244,e+106,222,58,b('÷  ')..a.dollars(aQ),function()n.start(c,aQ)end)end
else a.wrapAt(h,20,e+112,436,22,2)end
e=e+180
end
a.text(16,e+4,b('ÀE]j ]K^È+ØHĞ£që'),448,15)
a.bottom(a.back)end
B.reg('ring',{reset=function()g=ak()end,week_end=aG,extra=function()return g end,setExtra=function(j)g=ak();for c,F in pairs(j or{})do g[c]=F end;for c=1,3 do g.r[c]=g.r[c]or 0 end end,deal_cards=function(al)local i=v.S(a.hero);if i and not v.Cities()[i].ghost then al[#al+1]={b('Ğ‘ãFhBAAÚM'),a.go('ring')}end end,
screens={ring=az,fight=cU},})
end
