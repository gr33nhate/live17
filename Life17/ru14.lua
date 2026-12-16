local w=L17
do
local a=w.V
local O,J,D,F,R=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local c,_=a.L,a.roll
local m,ab,a_,Q,aM,aZ,ag,as,ah=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=Q.dice
local function H(L)return c(L[1],L[2])end
local function y()return a.elapsed or 0 end
local function aj(d)return m.title(m.Cities()[d])end
local function au(i,a7,dy)i.mood=R((i.mood or 60)+a7,0,100);i.stress=R((i.stress or 0)+dy,0,100)end
local function az(d,l)if a.Politics then a.Politics.addFame(d,l)end end
local W
local function bC()return{hits={},plan=nil,met={}}end
W=bC()local v={}a.Doom=v
function v.hits()return W.hits end
local function aG(cp,X,P)local aI,b={[cp]=0},{cp};local k=1
while b[k]do local g=b[k];k=k+1
if X(g)then return g end
if aI[g]<(P or 1)then for q=1,6 do local s=m.near(g,q);if s and not aI[s]then aI[s]=aI[g]+1;b[#b+1]=s end end end
end
end
local aL={tsunami={{'Ğ¦'},{'÷]MBhCFAUALMAuJIáHÀ~Z yEïÏÎIÔCáHùÍEîB{c}ğßCU.'},150,0.55,45,function(u)return aG(u,function(g)return m.W(g)==0 end)end},
quake={{'Ğ—'},{'÷*&ÕH÷]MBj@QBLØFLZ jXMHöæîC{c} ÜMfIDİITØdUdD@.'},130,0.62,40,function(u)return aG(u,function(g)return m.T(g)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“JFp~hõRY^AÑÕFŞÏfHùæîZ {c} U+@IeFAWBÁKN&Í.'},170,0.5,35,function(u)return aG(u,function(g)return m.T(g)==3 end)end},
storm={{'Ğ£'},{'öUN& áAæîB{c}äê^ R&Î=rÚFLAELÕ.'},60,0.85,25,function()return true end},blaze={{'öQç+L'},{'ÙhQÎIpÛCHı ÃæîB{c} DME×C@FBÃi+DKT w.'},100,0.75,30,function(G,r)return r.class>=2 end},
dam={{'ÀGáÅ~È'},{'À~pÔCîB{c}WCÔNMBwÈHöYBoBeõäjJBÜFiANÔCÑì.'},110,0.7,35,function(u)return aG(u,function(g)return m.W(g)and m.W(g)~=0 or m.T(g)==2 end)end},
stone={{'Ğœ'},{'öÚ@I]æîZ {c} DMEBXøHúÓMEpáeÏõÅÿHÀGÑ„whB=KEÍEJ.'},80,0.8,20,function(u)return _(u,771,4)==1 end},
}local cP={'tsunami','quake','volcano','storm','blaze','dam','stone'}v.KIND=aL
local function cA(i,l)if i.energy<l+4 then a.err=c('ù .');return false end;i.energy=i.energy-l;return true end
local cQ={{{'öfçÊõ+ jMV (30&^)'},function(i,cm)
if not cA(i,30)then return false end
local l=1+t(4);az(cm.cid,14);au(i,12,8);a_.gainCraft(i,12,3)if ah then ah.add(c('Ğ‘=BæîC')..aj(cm.cid)..c('HĞ˜-L jMVRRìÿ^Aõ[')..l..'.')end
a.err=c('öRìÿ^Aõ[')..l..c('Húó&Ş^F]áKòDX.')end},{{'÷fÊ×ÁsuG'},function(i)W.keep=y();au(i,-6,4);a.err=c('öRwòrYôF~BA-ÆËV.')end},
{{'Ğ£AæîBğ@øË'},function(i)i.satiety=D(10,(i.satiety or 50)-15);au(i,-8,6);a.err=c('ş*BLpQÍHöNSCpTFÕB.')end},
}for k,q in pairs(aL)do aZ.KINDS[k]={weeks=4,care=-1,econ=-4,t=q[1],x=q[2],e={'Ğ“îR Ã]WBeEwø[LVpèO+jáìFÏiÃçFBø@iAõAë'},o=cQ}end
function v.strike(bM,d)local q,r,i=aL[bM],m.Cities()[d],a.person
if not q or not r or r.ghost then return false end
local aR=m.S(a.hero)==d and not(a.jailed and a.jailed())for g=#aM.mods,1,-1 do local x=aM.mods[g];if x.cid==d and x.ruin then table.remove(aM.mods,g)end end
W.hits[d]={k=bM,d=y(),y=a.year,n=r.live or r.pop}aM.mods[#aM.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=q[3],total=q[3],ruin=1}r.basePop=r.basePop or r.pop;r.live=D(40,O((r.live or r.pop)*q[4]));r.pop=r.live;r.children,r.seniors=nil,nil
local aU=ag.ownedHome[d];local bm
if aU then aU.cond=D(1,(aU.cond or 5)-3-t(4));aU.tenant=false;bm=c('ösZÚèÁ.')end
for G,o in ipairs(a.Biz.firms)do if o.cid==d then o.cond=D(1,o.cond-4);o.stock=O(o.stock/3);o.idle=2;bm=c('öCQELDJM.')end end
for G,C in ipairs(a.Know.contacts)do if C.cid==d then C.trust=R((C.trust or 20)+(aR and 8 or 0),0,100)end end
aZ.spawn(bM,d)a.layerKey=nil
if bm then a.log(c('À'),aj(d)..': '..bm)end
if aR then
if ag.lease and ag.lease.cid==d and t(2)==1 then ag.lease=nil;ag.syncHousing()end
local dw=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=q[5]-dw then i.health=D(4,i.health-14-t(16));a.Body.hurt(i,({'ribs','arm','leg','head'})[t(4)],H(q[1])..'.')end
if i.alive and t(100)<=2 then a.Body.die('luck',H(q[1])..c('HĞ“î DG^AtAU.'));return true end
if ah then ah.add(H(q[1])..': '..aj(d)..c('HöiòË.'),true)end
end
return true
end
function v.text(d)local u=W.hits[d]if not u or ah.ruinLevel(d)<=0 then return nil end
return H(aL[u.k][1])..', '..u.y,Q.say(aL[u.k][2],{c=d})..c(' şE=iwI^A')..a.num(u.n)..c(' .')
end
local dp=ah.ruinText
function ah.ruinText(d)local h,N=v.text(d);if h then return h,N end;return dp(d)end
Q.add({dm_omen={thing=true,t={'÷uAYİ'},x={'Ğ“î {c}FJCGH÷uAXBYKE*FBOAçHÀøWzEJÍEH÷ìoA~KAuJõK.'},o={
{{'÷İÊ@AAÿALÔ'},function(i)W.keep=y();au(i,0,6);return c('÷Î=AÄHúó&Ş^FêÓòAÍEN.')end},
{{'Ğ£Êp=Qõ'},{stress=-2},{'Ğ‘^UitIp×MFGBtIpTHĞ ÊDG.'}},{{'À==åJ'},function(i)if t(10)<=i.stats[5]then W.warn=true;az(m.S(a.hero)or 1,8);return c('öfRMAA~áòLMHùBÒç&.')end;return c('÷UIjÄM[û÷uçHÀoÆ&=Oõü.')end}}},
dm_come={t={'Ğ“îF~*EU'},x={'öiSMAu ÑZFÓæUCÉEjH{c}[ÌøB]]UÒFBZV WÁWUHĞ£ XYøBñN=HûöiLàÊ^A~U?ü'},o={
{{'Ğ JIjMiÇ25&^'},function(i)if not cA(i,25)then return false end;local C=m.S(a.hero);az(C,10);au(i,10,0);for G,x in ipairs(aM.mods)do if x.cid==C and x.ruin then x.left=D(1,x.left-6)end end;return c('ıRN ~áfIøQdÌøHÀYWWòÔwÕ ûúáü.')end},
{{'úÊ@Ap Ç$20'},{cash=-20,fame=12,mood=10,honor=3},{'Ğ¥ JMABfHöË êCMAÕã.'}},{{'Ğ˜PFÆÜMÎIÖ '},function(i)local l=6+t(24);i.cash=i.cash+l;au(i,-14,10);if a.Street then local B=a.Street.get();B.rep=J(100,B.rep+2)end;if t(4)==1 then a.EduLaw.openCase(m.S(a.hero),c('ĞœÁ'),60,30,3);return c('ù ')..a.dollars(l)..c('HÀ~ZRfWÁÅPÃ.')end;return c('ù ')..a.dollars(l)..c('RsU+^ë')end},
{{'ÀGDEŞAEÌøË'},{mood=-8},{'ùBD@CQZ[ûĞœi ÁHıõ Ë ü.'}}}},})local dn=ag.onHexEnter
function ag.onHexEnter(u)dn(u)
local C=m.S(u);local b=C and W.hits[C]if b and ah.ruinLevel(C)>25 and W.met[C]~=b.d and b.d<y()then W.met[C]=b.d;if Q.push('dm_come',{c=C})then W.door=true end end
end
function v.door()if W.door then W.door=nil;return Q.q[1]~=nil end end
local function c4(i)
local U=W.plan
if U then
if y()<U.d then return end
W.plan=nil
if U.c==m.S(a.hero)and W.warn then W.warn=nil;az(U.c,15)end
local c_=i.cash
v.strike(U.k,U.c)if i.alive and U.c==m.S(a.hero)and not(W.keep and y()-W.keep<15)then local l=J(O(c_*0.2),150);if l>0 then i.cash=i.cash-l;a.log(c('À'),c('ÀY jMZ ÜMÎI')..a.dollars(l))end end
return
end
if y()<60 or t(64)>1 or aZ.pending then return end
local ac=m.Cities()local d=t(7)==1 and m.S(a.hero)or t(#ac)local r=ac[d]if r.ghost or ah.ruinLevel(d)>0 then return end
local X={}for G,k in ipairs(cP)do if aL[k][6](r.cells[1],r)then X[#X+1]=k end end
if#X==0 then return end
W.plan={k=X[t(#X)],c=d,d=y()+7+t(7)}if d==m.S(a.hero)and t(3)>1 then Q.push('dm_omen',{c=d})end
end
local M={list={},next=90}local e={}a.Great=e
local ae={rail={{'Ğ–QÖ]d*'},90,{'LÖBEËàE*Ø'},1840},
road={{'Ğ‘ßd*'},70,{'Î[ÊDèCA'},1900},dam={{'À~p ÑGDôø'},110,{'J~BAzRÍEJ'},1890},
light={{'Ğœ'},40,{'ÖfÈ+NÍähV'},0},mast={{'Ğ '},60,{'ÛBJeSdM'},1922},air={{'ĞÑ'},100,{'ËXÁRğß+'},1925},
stat={{'Ğœ'},35,{'hÜIAoÖC Ñ„~JË'},0},park={{'ÙL=O'},45,{'DRä]'},1880},star={{'ú'},55,{'ÁÈFXiAÈCe'},0},
}local bw={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=ae
local cL={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for G,j in ipairs(M.list)do if j.k=='mast'and j.e then return true end end end
local function av(d,k)for G,j in ipairs(M.list)do if j.c==d and(not k or j.k==k)then return j end end end
e.of=av
local function bY(d,k)local u=m.cityHex(d)if k=='rail'or k=='road'then return u end
local cB={};for G,j in ipairs(M.list)do cB[j.h]=true end
local function a3(g)if m.S(g)or m.W(g)~=nil or cB[g]then return false end;for q=1,6 do local s=m.near(g,q);if s and m.road(g,s)then return false end end;return true end
local cC={light=function(g)return aG(g,function(s)return m.W(s)==0 end)end,star=function(g)return m.T(g)>=2 end,dam=function(g)return m.T(g)>=2 or aG(g,function(s)return m.W(s)end)end,park=function(g)return m.B(g)==1 or m.T(g)==3 end,air=function(g)return m.T(g)==1 end}
return aG(u,function(g)return a3(g)and(not cC[k]or cC[k](g))end,2)end
local function bn(d,k)return m.roadPath(m.cityHex(d),k=='rail'and function(g)local C=m.S(g);return C and C~=d and m.Cities()[C].station end or function(g)local C=m.S(g);return C and C~=d and m.Cities()[C].class>=J(3,m.Cities()[d].class+1)end)end
function e.fits(d,k)local r,j=m.Cities()[d],ae[k]if r.ghost or a.year<j[4]or av(d,k)then return false end
if k=='rail'then return not r.station and bn(d,k)~=nil end
if k=='air'then return not r.air and r.class>=2 and bY(d,k)~=nil end
if k=='road'then return bn(d,k)~=nil end
return bY(d,k)~=nil
end
local function aT(j)return ae[j.k][2]end
function e.start(d,k,a6)local j={k=k,c=d,h=bY(d,k),p=0,y=a.year,me=0,st=0,my=a6 or nil}M.list[#M.list+1]=j;a.layerKey=nil
a.log(c('öQTdDGT'),H(ae[k][1])..': '..aj(d)..c('HĞ ~WMÄ.'))
aZ.news=H(ae[k][1])..': '..aj(d)return j
end
local function cd(j)local r=m.Cities()[j.c]if j.k=='rail'then local b=bn(j.c,'rail');if j.r then b=j.r elseif b then j.r=b end;if b then m.layRail(b)end
elseif j.k=='air'then r.air,r.futureAir=true,nil
elseif j.k=='road'and not j.r then j.r=bn(j.c,'road');if j.r then m.paveRoad(j.r,4)end end
end
function e.name(j)return H(ae[j.k][1])..(j.nm and' Â«'..j.nm..'Â»'or'')end
local function dd(j)j.e=a.year;cd(j)if j.me>=25 then j.nm=a.person.name;az(j.c,25);au(a.person,20,-15);if ah then ah.add(c('şÜG@[')..H(ae[j.k][1])..', '..aj(j.c)..c('HùBSCqC.'))end end
a.log(c('öQTdDGT'),e.name(j)..', '..aj(j.c)..c('[~áHĞ¢NIwI')..H(ae[j.k][3])..'.')aZ.news=e.name(j)..': '..aj(j.c);a.layerKey=nil;ab.refresh()if m.S(a.hero)==j.c then Q.push('gw_open',{n=H(ae[j.k][1]),c=j.c})end
end
local function a8(j,l)j.p=j.p+l;if j.p>=aT(j)and not j.e then dd(j)end end
function e.give(j,l)local i=a.person
if i.cash<l then a.err=c('ùCPz@Í.');return false end
return w.tx(function()i.cash=i.cash-l;j.me=j.me+O(l/8);az(j.c,D(1,O(l/25)));a.err=c('ş@AòğUyHöf jÄMA OsSQ.');a8(j,l/8);return true end)
end
function e.work(j)local i=a.person
if m.S(a.hero)~=j.c then a.err=c('÷GíæîC')..aj(j.c)..'.';return false end
if j.day==y()then a.err=c('÷@BéC~J~].');return false end
if i.energy<30 then a.err=c('ùéÓ30ğYGD.');return false end
if not as.spend(300)then return false end
return w.tx(function()j.day=y();i.energy=i.energy-26;local aV=6+m.Cities()[j.c].class;i.cash=i.cash+aV;j.me=j.me+1;a_.gainCraft(i,4,1)a.err=c('÷  : +')..a.dollars(aV)..'. '..H(({{'öiLê^ADE@øÊç+AYóRÏÌ[L O&M Á.'},{'ÀGJWoVM&XøCtELÄ.'},{'÷ wVRÓÎ=O+îHú zQÁ.'}})[t(3)])
a8(j,1.5);if t(5)==1 then Q.push('gw_'..({'find','risk','song'})[t(3)],{c=j.c,n=H(ae[j.k][1])})end
return true
end)end
e.COST=150
function e.propose(d,k)local i=a.person
local bO=a.Politics and a.Politics.mayorCid==d
if#M.list>0 then for G,j in ipairs(M.list)do if j.c==d and not j.e then a.err=c('Ğ“î éCDGSHşCQçCDGAJ yWCLU.');return false end end end
if not bO and a.Politics and a.Politics.getFame(d)<25 then a.err=c('öfRõFàBKP:WépteDI25.');return false end
if i.cash<e.COST then a.err=c('ÀGKANÔRe[')..a.dollars(e.COST)..'.';return false end
return w.tx(function()i.cash=i.cash-e.COST;local j=e.start(d,k,true);j.me=15;a8(j,12);az(d,8);a.err=c('Ğ§NÁÅoÌHÀNÔ+X j^AÔ.');return true end)end
local function c2()for G,j in ipairs(M.list)do if j.c==m.S(a.hero)and not j.e then return j end end end
local function aY(l)return function()local j=c2();if j then a8(j,l)end end end
Q.add({gw_open={t={'ú'},x={'útF@ñTFèIp* ÏH{n}[~VHùêOøWCèF@ÅNÍáBj.'},o={
{{'Ğ‘IÅNZ '},{mood=12,fame=3},{'ùBuÿ+Ñ„~àJÑ„AiZ& Hı ]õKÿë'}},{{'ÀoAeõFàBOà'},{mood=10,stress=-14},{'÷*&TM[ûĞ¯ êCõõFàBü.'}}}},
gw_find={t={'ÀY Ñ„Ë@Z'},x={'ıVÚ&ãHöÏAÌ]døF+ÒBUFApDS.'},o={{{'ú  '},function(i)aY(-3)();az(m.S(a.hero)or 1,8);au(i,10,0);return c('÷GíDMBp=QõHÀøBDKL DZFwòLŞS.')end},{{'ÀGÊôqÃ'},{cash=35,honor=-3},{'Ğq&DÏäÁğDèCue.'}},{{'Ğ—ËGÊuJeFpD'},function()aY(4)();return c('÷ àEWAYe+qoHÀEU@WñË D@BLÁ.')end}}},
gw_risk={t={'÷GæhS'},x={'ÀGJ U[êÓUIÅJOÕFwòÉPFLíUy&PSÒ.'},o={{{'Ğ–PFßE]'},function()aY(1)();return c('Ğ‘Uy&P^ÒHÀGJ êFÓLZ Ü.')end},{{'Ğ£UIÅJOÕ'},function(i)if t(2)==1 then aY(10)();return c('úÎHöiÿÁsXEuY^AKX.')end;aY(-12)();i.health=D(5,i.health-10);return c('Ğ£X ÎQWñõHĞ¥*FÆeõ.')end}}},
gw_song={t={'ú=WBw'},x={'÷* QV&KpMCA=KHı-ÆjQFAJ ÜôV^dLP.'},o={
{{'À'},function(i)au(i,12,-12);aY(2)();return c('ÀÎCu=BJ~BB ì.')end},{{'Ğ fTÊEîRO'},{fame=4,mood=6},{'÷MAALTMAMør[ûĞRy +Zü.'}}}},
})local b9={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local ca={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local b2={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cV={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(k,z,p,aJ)for G,b in ipairs(b9[k]or b2)do aJ(z,p,b)end
for G,b in ipairs(ca[k]or ca.crane)do a.ink(z+b[1],p+b[2],b[3],b[4])end
end
function e.busy(g)for G,j in ipairs(M.list)do if j.h==g then return true end end end
local function dr(z,p,b)for k=1,#b-3,2 do a.line(z+b[k],p+b[k+1],z+b[k+2],p+b[k+3])end end
function e.mark(g,z,p,aJ)for G,j in ipairs(M.list)do if j.h==g then
local B=not j.e and b2 or b9[j.k]if B then
local ck,cl=0,0
if j.k=='rail'or j.k=='road'then ck,cl=-30,12 else a.cut(z-24,p-20,48,38)end
e.sign(not j.e and'crane'or j.k,z+ck,p+cl,aJ)end
end end
local C=m.S(g)if C and ah.ruinLevel(C)>10 then
for G,b in ipairs(cV)do aJ(z,p,b)end
a.cut(z+4,p-14,13,15);aJ(z,p,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aJ(z,p,{6,2,15,-9});aJ(z,p,{8,-8,14,2})end
end
function e.note(g)for G,j in ipairs(M.list)do if j.h==g and not m.S(g)then return e.name(j)..', '..aj(j.c)..'. '..(j.e and c('ú  ')..j.e..c('. şÁ: ')..H(ae[j.k][3])or c('÷GTF~VEp')..J(99,O(j.p/aT(j)*100))..'%')..'.'end end
end
local function bc(i)if not a.noEvents and i.alive then c4(i)end
for G,j in ipairs(M.list)do if not j.e then a8(j,(0.5+m.Cities()[j.c].class*0.22)*(ah.ruinLevel(j.c)>30 and 0.3 or 1))end end
if a.noEvents or y()<M.next then return end
M.next=y()+420+t(420)
local bS=0;for G,j in ipairs(M.list)do if not j.e then bS=bS+1 end end
if bS>=3 or#M.list>=24 then return end
for G=1,12 do
local d=t(5)<=2 and m.S(a.hero)or t(#m.Cities());local k=bw[t(#bw)]if e.fits(d,k)and not(av(d)and not av(d).e)then e.start(d,k);return end
end
end
local function c1(r)for G,j in ipairs(M.list)do if j.c==r.id then
local K=j.e and cL[j.k]or{econ=7}r.econMod=(r.econMod or 0)+K.econ
for G,z in ipairs({'clean','care','safe'})do if K[z]and r.d[z]then r.d[z]=R(r.d[z]+K[z],1,10)end end
end end
end
local function aE()
local d,i=m.S(a.hero),a.person
if d and m.Cities()[d].ghost then d=nil end
a.header(c('öQçCDGç'),c('FÆÜÁÒWBT'))for k,j in ipairs({'dam','light','crane','mast','star','stat','park'})do e.sign(j,42+(k-1)*66,122,dr)end
a.ink(8,140,464,2)a.tabs({c('Ğ˜KADİ'),c('À')})if e.sel and M.list[e.sel]then
local j=M.list[e.sel]a.bold(16,212,e.name(j),448,22);a.text(16,242,aj(j.c)..(j.e and c(' Ç~áÆ ')..j.e or c(' Â·   ')..j.y),448,18)
a.bar(272,c('Ğ“'),j.e and 100 or J(99,O(j.p/aT(j)*100)),100)local p=a.wrap(c('şÁ: ')..H(ae[j.k][3])..c('. ö  ')..j.me..(j.me>=25 and c('HĞ˜dzpSë')or c('  25FuidLMEpS.')),306,444,26)+10
if not j.e then
a.btn(8,p,464,60,c('úJ~Ê@ Ç5 '),function()e.work(j)end)a.btn(8,p+68,228,60,c('ş $25'),function()e.give(j,25)end);a.btn(244,p+68,228,60,c('ş $100'),function()e.give(j,100)end)
end
a.btn(8,p+136,464,60,c('ÀTÊpT'),function()a.sel,a.center,a.layerKey=j.h,j.h,nil;a.screen='map'end)a.bottom(function()e.sel=nil end);return
end
if a.filter==1 then
if#M.list==0 then a.wrap(c('ÀãBOÆOÍEQàEÉDGSHĞ RæY-BBìCNÁdDJ]FBêÓ=êåËZ.'),220,444,26)end
local h,N=a.pager(620,#M.list,6)for k=h,N do local j=M.list[#M.list+1-k];local p=208+(k-h)*67
a.card(8,p,464,61,function()e.sel=#M.list+1-k end)a.bold(20,p+7,e.name(j),440,19);a.text(20,p+34,aj(j.c)..' Â· '..(j.e and c(' ')..j.e or c('~VEp')..J(99,O(j.p/aT(j)*100))..'%'),440,17)end
elseif not d then a.wrap(c('À=ÛÊ]EîFBÍEwIU.'),220,444,26)else
local p=a.wrap(aj(d)..c('HÀGKANÔRe DK$150FMCî DGKËæY-oHĞ‘DèFwòLàP.'),210,444,24)+6
e.c=e.c and e.c.d==y()and e.c.i==d and e.c.n==#M.list and e.c or(function()local Y={};for G,k in ipairs(bw)do if e.fits(d,k)then Y[#Y+1]=k end end;return{d=y(),i=d,n=#M.list,l=Y}end)()for G,k in ipairs(e.c.l)do if p<650 then a.btn(8,p,464,44,H(ae[k][1]),function()
a.confirm(H(ae[k][1])..'?',c('Ğ“î ÑÆØD[')..H(ae[k][3])..c('HĞ¦@BqÍEVB')..a.dollars(e.COST)..'.',function()if e.propose(d,k)then e.sel=#M.list end end,c('À'))end);p=p+49 end end
end
a.bottom(a.back)end
w.reg('great',{reset=function()W=bC();M={list={},next=90};e.sel,e.c=nil,nil end,week_end=bc,city_mod=c1,extra=function()return{q=W,g=M}end,setExtra=function(z)W=bC();for k,L in pairs(z.q or{})do W[k]=L end
M=z.g or{list={},next=y()+90};M.list=M.list or{};e.sel,e.c=nil,nil
if#m.Cities()>0 then for G,j in ipairs(M.list)do if j.e then cd(j)end end end
end,deal_cards=function(ao)ao[#ao+1]={c('öQçCDGADJÈ'),function()e.sel=nil;a.open('great',1)end}end,screens={great=aE},})
end
do
local a=w.V
local O,J,D,F,R=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local c=a.L
local m,a_,Q=a.World,a.Hero,a.Scene
local t=Q.dice
local function H(L)return c(L[1],L[2])end
local bt={{'Ğ£ ÎeBANøBAXdG.'},
{'ĞœÁWCLSÒ:RsèOæGOøWY^AÑŠ=uÈ.'},{'Ğ‘]& ñAèOd~OAYFBOíU.'},
{'ş@Ipö@NCÌCÁæY.'},{'ĞœXORWwßEJæhCLïeDA÷Xø.'},{'Ğ­Ñ„QBdUZRFr [QÖEJUÒ.'},
{'÷NøCèUA]YSÒRæXVë'},{'öZPiÜõKLÁKÕT.'},{'Ğ£ JÑ„BDßECÈÚyVFßE QVT:&r.'},
{'ö*i]õKÌøBõ+ALKuiYË.'},{'ĞœhçCÔáREÉNPdBÛFuWCIÃ KÃ.'},
{'şNWBĞ—rCßFr ÁRW+Ğ“Më'},{'÷Ëd*TRp DhA^fI@Cf[ÙF1896æY.'},
{'úÑ„hç+OïSzDCNAøV.'},{'ıPB^BÌCÚÁWBĞ›ÏFr ÚDGCJiĞ¥.'},
{'÷AL^ÄILCjMã[1826æYÅG 1823-.'},{'ıyNÏõğôÕ uQApLíJFr ~áMÕ.'},
{'ÀNÔ&UÑ„hÚD^A Ğ›yyC 1868æYHúğæVähMÒ.'},{'úPAMø MiLAÉ~ÌåKQVwç.'},
{'Ğ¨QIzáAãXEKJR&Õ.'},{'úÓuÛE=O JGRwK~Ay.'},{'Ğ“hRYBLG+jNjzDèCXYeHÀñrFLKEÚ.'},
{'Ğœ==-ôi=KE@øÊfVRs@.'},{'Ğ‘ñAŞõK= ÛT.'},{'Ğ§QV IÔCGFrRG.'},
{'Ğ¨PÈÅRêÓßFr PZVRR+öQ@e.'},{'ö ĞDJÌAdY]RQB×@Ïõ JøõÅG DJV ÑHĞ­ DÌ.'},
{'ÀjTdWMBèOdÿÁRErdLDGç.'},{'ıAŞYKEÉCUAO.'},{'Ğ£ SAÒAVFCpë'},
{'Ğ—X~EtI hRYFÓuÊÍE*Fr yEDS.'},{'Ğ‘ êÓÛÊLLËFÓèhRÍE@øÊJ.'},
{'ıSiLõFAwAEr@r @õÒFT Y.'},{'Ğ¢YíNqzAçİãFA~á+ÎÎ.'},{'ö ĞìCtIY JeEøU:RRYCeEQj.'},
{'Ğ›Oø êzjNÊOCßCQÑ„].'},{'À-ôÌAûjPüäûßü&V-GD@Oç[Ko.'},{'÷P ÍCY:R àGeRôÉyğiÛM.'},
{'ĞœJAtIp PNTFGCĞì.'},{'Ğ£ğNÁiNt êÓjIØCãG.'},{'Ğ VCÑ„ËóEGİÒ&N.'},
{'ÀNÔR CGôWÄMB@ÿp Ğ¯LOAÒ z]j.'},{'Ğ›pMUdKĞ—ròLApUCôUBæY.'},
{'ÙğKÎL]O&^Fr TóT.'},}local cW={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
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
}local T={n=0}local e={}a.Facts=e
local function dm()local Y,a2,bb,ac={},nil,nil,0
for k,r in ipairs(m.Cities())do if not r.ghost then Y[#Y+1]=k;ac=ac+r.pop;if not a2 or r.pop>m.Cities()[a2].pop then a2=k end;if not bb or r.pop<m.Cities()[bb].pop then bb=k end end end
local function bR(k)return m.title(m.Cities()[k])end
local b=t(6)if b==1 then return c('÷ËCßCtEpT[')..bR(a2)..', '..a.num(m.Cities()[a2].pop)..c(' .')end
if b==2 then return bR(bb)..c('[wIKÍE')..a.num(m.Cities()[bb].pop)..c(' QVFAC]õFdÑÆuT.')end
if b==3 then local l=m.country(a.hero);local C=0;for G,k in ipairs(l.ids)do if a.Prison.has(k)then C=C+1 end end;return c('Ğ¢õrRR+DJ[')..C..c('HúDMÈCîB~JõKÎéÁÈ Ø.')end
if b==4 then return c('öEÁ ÑZ CK')..a.num(ac)..c(' QVHöiYó  O.')end
local h=Y[t(#Y)];local r=m.Cities()[h]if b==5 and r.now>0 then return bR(h)..c('&ÛSÒRKr[')..a.lower(m.product(r,1))..'.'end
local l=0;for G in pairs(a.Doom.hits())do l=l+1 end
return l>0 and c('Ğ“îVFNğßõğ=WBq+Ëİ[')..l..'.'or c('÷ìoAVhİ:&ËCïÈCoUiKæUFÓp=õÿ+@.')
end
function e.take()T.n=T.n%#bt+1;return T.n%4==0 and dm()or H(bt[(T.n*17+(a.seed or 1))%#bt+1])end
function e.line()local j=O((a.elapsed or 0)/7);if T.w~=j or not T.s then T.w,T.s=j,e.take()end;return T.s end
local n={{{'À'},{'ùÖ]ZøWBTC]zDJe[û{n}ü Ğ˜&~SFLï^AòÔ.'},true,
{{'Ğ fTÊ×Á'},{mood=8,fame=1},{'ú jÄMWBôUë'}},{{'ÀÎLåp$2'},{cash=-2,mood=4},{'ÀòğÌ~ÕHúğÅJ.'}}},
{{'Ğ§ '},{'Ğ£GRRòÅoê+yHöGÚÌ:WCqHö ÃCjÄT[ûöNOFyÅoÔü.'},nil,
{{'ö'},{mood=8,fame=2},{'Ğ¥íïÏBqRHú êCoÔ.'}},{{'ú'},{mood=2,stress=3},{'ú JáqUÒFàBñU.'}}},
{{'Ğ¦ '},{'ÀEÛe+ÌøCŞQA]Hú ÜôV^dğñe+ADFLíÉÔwòÕ.'},nil,
{{'ıårRhõ Ç$1'},{cash=-1,mood=12},{'úÚê^ uKqWBHÀELO.'}},{{'Ğ˜AEQË'},{stress=-2},{'÷y ÁÅEQËR  CD*Ï.'}}},
{{'Ğ‘'},{'ö T]CTFğCTì:RæîFtFLÄIûwIE*ü.'},nil,{{'ùAÑÆt'},{mood=12,energy=-10,stress=-8},{'÷TTFWBèÕFOàHĞ‘E*.'}},{{'ıÊL tZ'},function(i)if t(3)==1 then i.cash=i.cash+22;return c('Ğ–tíA$22HĞ˜ ÿÁ YpTì.')end;i.energy=D(0,i.energy-14);return c('Ğ§NA~QA qOr.')end}},
{{'ıKpL'},{'ıKÁWBqCÄEAÉYSHÀñDNæVhS[ûú&hÃUHĞ—]SFÉ]E~Jİü.'},nil,
{{'ÀVNå~'},{mood=7,stress=-6},{'Ğ§NÖW=QõRiòJFÆÉ~J^.'}},{{'úJåQÍJ Ç$2'},{cash=-2,mood=3},{'ıKÁWBQÍJÑ„D.'}}},
{{'Ğ›'},{'ùBÿAÃKJôHĞ“ÛÈ+o[×+Hö*+o[BÒ.'},nil,{{'Ğ‘^zB$2'},function(i)if i.cash<2 then a.err=c('ù $2.');return false end;i.cash=i.cash-2;local P=t(10);if P==1 then i.cash=i.cash+45;return c('öRJò@F$45HĞ“AL~QA uÍOr.')elseif P<5 then i.rations=(i.rations or 0)+3;return c('Ğ“Hú DM rdu=ËAAX áOr.')end;return c('ÀDHĞ“ILÏ.')end},{{'ÀGDE~U'},{mood=5},{'ö*+oRJ QVF~h+éCÔJÅNÔ.'}}},
{{'ùñeWDGÿ'},{'ösBfBeA-Æ]DJqzGIÅDZsZC]ŞHúóäKCFAT+J Iïë'},nil,
{{'ÀYA ãÏ'},{mood=10,energy=-6},{'Ğ¢Ë OàFÓÛBÿÁ Mf.'}},{{'÷ÊAÏ'},{energy=12,stress=-10},{'Ğ£GRiŞÏÄI yMeD.'}}},
{{'Ğ§  '},{'Ğ‘@ÈCfiŞ^Ao]øPHĞ“î è^&SÊÑKfÚØZ.'},nil,{{'À~JåÍEpy'},{energy=15},{'Ğ›+f Bwø.'}},{{'À~JåÍEpŞÕ'},{mood=12,stress=-6},{'öCòA*MÄHÙBQõKFÆÉ.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤~àJÑ„ÅGKLDİIZ& é&rÁ[dGeEÁì.'},nil,{{'ö'},{mood=9,fame=1},{'ıñÕÅoMHùBu*[ûFTUÒFÀÁü.'}},{{'ú'},{stress=-1},{'ötEfÚD^ADHúRQ C.'}}},
{{'şÑIpP'},{'÷ìoREhCÁKNOíRwÈHşÎíDSFYğQFpÛCÖ.'},nil,
{{'÷tIJ'},function(i)if t(12)<=i.stats[4]then i.mood=R((i.mood or 60)+12,0,100);return c('öRJÌFÉGÏ ÛõH÷ìoÚM ÃÕRËäøë')end;i.mood=R((i.mood or 60)+5,0,100);return c('ĞœPHûÀoYSCÎ@õF@øiUİü.')end},{{'Àãhåø'},{mood=6},{'÷ìo fSM ÑÆBY.'}}},
{{'Ğ§rYôWB×M'},{'ùÎ^ÿRÃ^RË rYôäMHöÏA* ÔÅNPã.'},nil,{{'útA DXWYã'},{mood=5,fame=2},{'Ğ¢Ë éCU+Y K*ÅJÔ.'}},{{'ÀGÊpá'},{cash=11,stress=2},{'Ğ˜ Õ^ YeÃç+AÉhVMÒ.'}}},
{{'÷È+QV'},{'ùñõREhC^AÍVíR+HĞ¨ípfHĞ˜ NIë'},'winter',{{'À*PÒ'},{mood=10},{'ıRwÉyÚQFÓNMÒ.'}},{{'ÀZ@İdT'},{mood=6,health=1},{'Ğ•Eíë'}}},
{{'Ğ—'},{'ĞDFEUÒHùBáCéCKÎ=FAOÆÉVhKFÆjM.'},'august',{{'ÙÊ@Í'},function(i)local l=t(12);i.cash=i.cash+l;return c('Ğ£GR DGÅMÆ]ÎI')..a.dollars(l)..'.'end},{{'ÙÊL'},{stress=-20,mood=8},{'÷ÎIJäEJ.'}}},
}for k,q in ipairs(n)do Q.add({['fc_'..k]={thing=true,t=q[1],x=q[2],o={q[4],q[5]}}})end
local function bc(i)if not i.alive then return end
if a.noEvents or Q.q[1]or not m.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(T.next or 20)or a.Trip and a.Trip.away()then return end
T.next=(a.elapsed or 0)+28+t(30)T.seen=T.seen or{}for G=1,8 do
local k=t(#n);local j=n[k][3];local x=a.current()if not T.seen[k]and(j~='winter'or(x==12 or x<=2)and a.heat(a.hero)<=2)and(j~='august'or x==8)then
local l=0;T.seen[k]=true;for G in pairs(T.seen)do l=l+1 end;if l>=#n-2 then T.seen={[k]=true}end
Q.push('fc_'..k,{n=j==true and e.take()or nil});return
end
end
end
local function c3()if T.y==a.year then return end
if not T.y then T.y=a.year;return end
if a.current()<3 then return end
T.y=a.year
for G,p in ipairs(cW)do if p[1]==a.year then a.log(c('Ğœ'),c(p[2],p[3]));if a.Events then a.Events.news=c(p[2],p[3])end end end
end
w.reg('facts',{reset=function()T={n=0}end,week_end=bc,day_step=c3,extra=function()return T end,setExtra=function(z)T=z or{};T.n=T.n or 0 end})
end
do
local a=w.V
local O,J,D,F,R=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local c,_=a.L,a.roll
local m,ab,a_,Q,as=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=Q.dice
local function H(L)return c(L[1],L[2])end
local function y()return a.elapsed or 0 end
local n
local function aD()return{own={},ipo={}}end
n=aD()local e={}a.Stock=e
function e.get()return n end
local cG={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ù'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local b7={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function cf(l)return'$'..O(l/100)..'.'..string.format('%02d',l%100)end
function e.name(h)
if h.k=='co'then return'Â«'..H(cG[h.b])..'Â»'end
if h.k=='fx'then return H(b7[(h.c-1)%#b7+1])..' Â· '..m.title(m.Countries()[h.c])end
return h.k=='bond'and c('Ğ“ÎØD@È+jÁ')or h.k=='fund'and c('Ğ¤yRÍEáT')or c('Ğ¦Ñ„GqdyU')
end
local function cb(h)if h.k=='co'then return m.product(m.Cities()[h.c],h.u)..', '..m.title(m.Cities()[h.c])end
return h.k=='fx'and c('õ')or h.k=='bond'and c('4%RæYFø@BLAÉYS')or h.k=='fund'and c('Lre KTàEjY')or c('NSÒWBtZ&V')
end
local function bH()if not n.a then
n.a={{k='bond',p=2500,v=2500,h={2500}}}local aI,l={},#m.Cities()for b=1,l do local C=(_(b,901,l)+b*7)%l+1;local r=m.Cities()[C]if#n.a<11 and not aI[C]and not r.ghost and r.items and r.items[1]then
aI[C]=true;local L=800+_(C,902,40)*100
n.a[#n.a+1]={k='co',c=C,u=1,b=#n.a,p=F(L*(70+_(C,903,70))/100),v=L,h={}}end end
if#n.a>4 then n.a[4].x=y()+250+t(300)end
end
local function bK(k)for G,h in ipairs(n.a)do if h.k==k then return true end end end
local function ai(k,C,L)n.a[#n.a+1]={k=k,c=C,p=L,v=L,h={}}end
if a.year>=1971 and not bK('fx')then for C=1,J(6,#m.Countries())do ai('fx',C,40+_(C,905,30)*12)end end
if a.year>=1976 and not bK('fund')then ai('fund',nil,5000)end
if a.year>=2010 and not bK('coin')then ai('coin',nil,900)end
end
function e.fee()local r=m.city(a.hero)
if a.year>=1998 then return 3 elseif r and not r.ghost and r.class>=3 then return 10 elseif a.year>=1905 and r and not r.ghost then return 25 end end
local cM={{'L^ jT KÑ„~'},{']WñÏõ&@'},{'ÔD^WVóÕFÁ JÕ^AEu='},{'JP^Ò&sXË'}}
local cF={{'LWBÛ'},{'èh MäÉÜ^ w'},{'õRNÏòøQZ'},{'JñCÜôV^ADôç'}}
local function dx(i)bH()local ch=t(420)==1
local aa,aP=0,0
for G,h in ipairs(n.a)do
local aC=h.p
if h.k=='co'then
local r=m.Cities()[h.c];local a4=ab.econState(r).id
h.v=D(60,F(h.v*(10000+({boom=h.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[a4]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[h.c]and y()-a.Doom.hits()[h.c].d<7 then h.v=F(h.v*0.5);h.p=F(h.p*0.6)end
if t(60)==1 then local b_=t(2)==1;h.v=F(h.v*(b_ and 1.2 or 0.8));h.p=F(h.p*(b_ and 1.1 or 0.88));n.news={d=y(),s=e.name(h)..': '..H((b_ and cM or cF)[t(4)])}end
if h.x then h.p=F(h.p*1.008)+1
if y()>h.x then h.p,h.v,h.x,h.dead=4,60,nil,true;n.news={d=y(),s=e.name(h)..c('[jYBÉÿtVMHĞ‘ò*BAÔwT.')}end
else h.p=h.p+F((h.v-h.p)*0.05)end
h.p=D(4,F(h.p*(970+t(59))/1000));aa=aa+h.p;aP=aP+1
elseif h.k=='fx'then h.v=R(F(h.v*(995+t(9))/1000),10,4000);if t(220)==1 then h.v=F(h.v*0.6);n.news={d=y(),s=e.name(h)..c('[Õ uÃ^ATZFÅİOøRG.')}end;h.p=D(5,h.p+F((h.v-h.p)*0.3)+t(5)-3)
elseif h.k=='coin'then h.p=R(F(h.p*(860+t(287))/1000),20,900000)end
if ch and h.k~='bond'and h.k~='fx'then h.p=D(4,F(h.p*0.62))end
h.h[#h.h+1]=aC;if#h.h>24 then table.remove(h.h,1)end
end
for G,h in ipairs(n.a)do if h.k=='fund'and aP>0 then local x=aa/aP;if n.mean then h.p=D(50,F(h.p*R(x/n.mean,0.5,1.5)))end end end
n.mean=aP>0 and F(aa/aP)or nil
if ch then n.news={d=y(),s=c('úMWBHĞœN&SõFßEDKTJØ.')}end
if n.news and n.news.d==y()and next(n.own)then a.log(c('Ğ‘'),n.news.s)end
n.q=(n.q or 0)+1
if n.q>=13 then n.q=0;local Z=0
for g,f in pairs(n.own)do local h=n.a[g];if h and f.n>0 then if h.k=='bond'then Z=Z+f.n*25 elseif h.k=='co'and not h.dead and not h.x then Z=Z+f.n*h.v*0.009 elseif h.k=='fund'then Z=Z+f.n*h.p*0.007 end end end
Z=F(Z/100);if Z>0 then i.cash=i.cash+Z;a.log(c('Ğ‘'),c('ş@iAŞø@[')..a.dollars(Z)..'.')end
end
end
function e.buy(g,dk)local h,i,ax=n.a[g],a.person,e.fee()if not ax then a.err=c('úõBENBÉÜPÒ.');return false end
local cx=h.p*(1+ax/1000)local f=n.own[g]or{n=0,b=0}local l=J(O(J(dk,i.cash)*100/cx),O(800000/h.p)-f.n)
if l<1 then a.err=c('ùCPzØCpYÏF^ADßEqWCŞØ.');return false end
return w.tx(function()local C=J(i.cash,math.ceil(l*cx/100));i.cash=i.cash-C;f.n=f.n+l;f.b=f.b+C;n.own[g]=f
a.err=c('ı: ')..l..c(' .  ')..a.dollars(C)..'.';a_.gainCraft(i,11,t(4)==1 and 1 or 0);return true
end)end
function e.sell(g,cw)local h,i,f,ax=n.a[g],a.person,n.own[g],e.fee()if not ax or not f or f.n<1 then a.err=c('ÀGÊfWQ.');return false end
return w.tx(function()local l=cw and D(1,O(f.n*cw))or f.n;local Z=O(l*h.p*(1-ax/1000)/100);local bA=F(f.b*l/f.n)i.cash=i.cash+Z;f.n=f.n-l;f.b=f.b-bA;if f.n<1 then n.own[g]=nil end
a.err=c('ÀGØÓB')..a.dollars(Z)..(Z>=bA and c(',  ')or c(',  '))..a.dollars(math.abs(Z-bA))..'.';return true
end)end
function e.look(g)local h,i=n.a[g],a.person
if m.S(a.hero)~=h.c then a.err=c('ÙYRæîC')..m.title(m.Cities()[h.c])..'.';return false end
if not as.spend(120)then return false end
return w.tx(function()h.s=y();h.r=h.x and 0 or F(h.v*100/h.p);i.energy=D(0,i.energy-8);return true end)
end
function e.seen(h)if not h.s or y()-h.s>120 then return c('ĞøAæUCYeFBjYsÃH÷ÑŠÖSCAL~SCË.')end
if h.r==0 then return c('öRQ:&C*ìFÔwTFBOADIAD*H÷ìA]oVÈWBjhë')end
return h.r>=115 and c('öRQ[A@FñN=IÃVVF DXV&õÒHĞøADKCjY.')or h.r<=87 and c('öRQ[LVpøVÚ jZFèh&WV Zu^rHĞøANø@@.')
or c('öRQ[uÈ+jYFuÈ+HĞ¦@Bt].')end
function e.expose(g)local h,i=n.a[g],a.person
if not(h.x and h.s and y()-h.s<=120)then return false end
return w.tx(function()h.p,h.v,h.x,h.dead=4,60,nil,true;i.cash=i.cash+60;a.Politics.addFame(m.S(a.hero)or h.c,10);a.err=c('Ğ“   Ñ„Ñ„ . ö $60   +10.');if a.Past then a.Past.add(c('öiJuÛ^AjYF~*EÉ[')..e.name(h)..'.')end;return true end)
end
function e.worth(o)return D(0,a.Biz.liquidationValue(o))+D(0,F((n.avg and n.avg[o.id]or o.lastProfit or 0)*45))end
function e.issue(o,bs)local j=e.worth(o)if o.illegal then a.err=c('ÀYLÈ+øWBWCN.');return false end
if j<800 then a.err=c('Ğ‘BNÁKQEK$800HöCzp')..a.dollars(j)..'.';return false end
local b=n.ipo[o.id]or{s=0,m=60}if b.s+bs>80 then a.err=c('Ğ‘ßC80%ÅGÊQ.');return false end
return w.tx(function()local Z=F(j*bs/100*0.92);a.person.cash=a.person.cash+Z;b.s=b.s+bs;n.ipo[o.id]=b
a.err=c('ö JÁÒHöË ')..a.dollars(Z)..'.'a.log(c('Ğ‘'),o.name..c('[ŞØÓø+')..b.s..'%.');if a.Past and b.s==bs then a.Past.add(o.name..c('REp.'),true)end;return true
end)end
function e.buyback(o)local b,i=n.ipo[o.id],a.person;local C=F(e.worth(o)*b.s/100*1.1)if i.cash<C then a.err=c('ù ')..a.dollars(C)..'.';return false end
return w.tx(function()i.cash=i.cash-C;n.ipo[o.id]=nil;return true end)end
local dv=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cs)local o=a.Biz.firms[cs];local b=o and n.ipo[o.id];local j=b and a.Biz.liquidationValue(o)local X,Z=dv(cs)if X and b then a.person.cash=D(0,a.person.cash-F(j*b.s/100));n.ipo[o.id]=nil end
return X,Z
end
local function df(i,ap)n.avg=n.avg or{}for k=#a.Biz.firms,1,-1 do local o=a.Biz.firms[k]n.avg[o.id]=F((n.avg[o.id]or o.lastProfit or 0)*0.85+(o.lastProfit or 0)*0.15)local b=n.ipo[o.id]if b then
local cj=F(D(0,o.lastProfit or 0)*b.s/100);local h=J(cj,D(0,o.cash));o.cash=o.cash-h;i.cash=D(0,i.cash-(cj-h))
b.m=R(b.m+((o.lastProfit or 0)>0 and 1 or-3),0,100)if b.s>50 and b.m<15 then
local B=o.name..c('[øyN&òf&ÚDHöËRP^AqsXõ.');a.Biz.closeAndSellFirm(k);a.log(c('Ğ‘'),B);if ap then ap.stopReason=B end
elseif not a.noEvents and not Q.q[1]and t(40)==1 and m.S(a.hero)then Q.push('sx_meet',{f=o.id,n=o.name})end
end
end
end
local function a7(h,l)local b=n.ipo[h.f];if b then b.m=R(b.m+l,0,100)end end
Q.add({sx_meet={t={'÷uJOCøyG'},x={'{n}H÷* QVF TàEEİIø+AEwİI×ŞVHÀNÔ[LrWBuJOAzNGV.'},o={
{{'ÀYÊNGiÇ$10'},function(i,h)if i.cash<10 then a.err=c('ù $10.');return false end;i.cash=i.cash-10;a7(h,12);return c('úDMÈC×Ş&ò=efe.')end},
{{'ÀTÊtÈ+~Á'},function(i,h)a7(h,t(2)==1 and 10 or-4);i.stress=J(100,i.stress+4);return c('Ğ¦Ñ„iSMAHúpDÃí]BÕWBø@.')end},
{{'ÀuÿÊX~Ch'},function(i,h)a7(h,16);i.stress=J(100,i.stress+10);return c('ĞYGMADHĞ¢NIqWE-ÆİIh.')end}}},
sx_tip={t={'Ğ¨Á  '},x={'ĞœNWyUÒ[û{n}HùCJqC~ÕØHĞ¢ßEjBC]õü.'},o={{{'ıåp$30'},function(i,h)bH();local b=n.a[h.i or 2];if i.cash<30 then a.err=c('ù $30.');return false end;if t(100)<=45 then b.p=F(b.p*1.25)else b.p=F(b.p*0.8)end;i.cash=i.cash-30;local f=n.own[h.i or 2]or{n=0,b=0};local l=D(1,O(3000/b.p));f.n,f.b=f.n+l,f.b+30;n.own[h.i or 2]=f;return c('öiÕ^HĞœN ê[Rf.')end},
{{'ÀuÛYåA'},{stress=-2},{'ıRN y M ÑÆéCr M.'}}}}})local function cg(h,z,p,j,u)local l=#h.h+1;local aF,aS=h.p,h.p
for G,b in ipairs(h.h)do aF,aS=J(aF,b),D(aS,b)end
if aS-aF<h.p*0.06 then aF,aS=aF-h.p*0.05,aS+h.p*0.05 end
local bo,bU
for k=1,l do local b=h.h[k]or h.p;local bx,by=z+F((k-1)*j/D(1,l-1)),p+u-F((b-aF)*u/D(1,aS-aF));if bo then a.line(bo,bU,bx,by);a.line(bo,bU+1,bx,by+1)end;bo,bU=bx,by end
end
local function aW(h)local f=h.h[D(1,#h.h-3)]or h.p;local l=F((h.p-f)*100/D(1,f));return(l>0 and'+'or'')..l..'%'end
local function c7(g)local h,i,ax,f=n.a[g],a.person,e.fee(),n.own[g]a.header(e.name(h),cb(h))a.bold(16,82,cf(h.p),200,28);a.text(230,90,c(' ø ')..aW(h),230,18)a.box(14,124,452,130);cg(h,20,132,440,114)a.text(16,264,f and(c('Ğ£  ')..f.n..c(' .  ')..a.dollars(O(f.n*h.p/100))..c('FjÛ@E')..a.dollars(f.b))or c('Ğ£Rf ìçWU'),448,18)
a.text(16,290,ax and c('ıZÄdNB')..ax/10 ..'%'or c('Ğ‘Bğßæ*ØHúõBÉhVP.'),448,17)local p=318
if h.k=='co'then p=a.wrap(e.seen(h),p,444,24,3)+6
a.btn(8,406,228,50,c('ÀÎ~UIjY Ç2 '),function()e.look(g)end)if h.x and h.r==0 and h.s and y()-h.s<=120 then a.btn(244,406,228,50,c('Ğ fTÊU'),function()e.expose(g)end)else a.btn(244,406,228,50,c('Ğ“CÑÆpT'),function()local C=m.cityHex(h.c);a.center,a.sel,a.layerKey=C,C,nil;a.screen='map'end)end
end
for k,x in ipairs({25,100,500})do a.btn(8+(k-1)*156,470,152,54,c('ù ')..a.dollars(x),function()e.buy(g,x)end)end
a.btn(8,530,464,50,c('ıåpÁ[')..a.dollars(i.cash),function()a.confirm(c('öêåÁ?'),c('Ğ•DIAPåB^ÁğzrFLíÉŞØSë'),function()e.buy(g,i.cash)end,c('ı'))end)
if f then a.btn(8,590,228,54,c('ÀGÊLVÏ'),function()e.sell(g,0.5)end);a.btn(244,590,228,54,c('ÀGÊÁ'),function()e.sell(g)end)end
a.bottom(function()n.i=nil end)end
local function aE()bH()if n.i and n.a[n.i]then return c7(n.i)end
a.header(c('Ğ‘'),c('øFjFMõì'))local aa=0;for g,f in pairs(n.own)do if n.a[g]then aa=aa+O(f.n*n.a[g].p/100)end end
a.bold(16,80,c('öAADK')..a.dollars(aa),448,20)
a.tabs({c('Ğ¢'),c('Ğœ'),c('÷ ')})if a.filter==3 then
local h,N=a.pager(628,#a.Biz.firms,3);local p=204
if#a.Biz.firms==0 then a.wrap(c('ıàBRfğzjY ^AóFDIÍEêÓŞÊõHş@AJFPEoõÅoÁdQSÒFBßCLVói~Êfe[Xİ.'),220,444,26)end
for k=h,N do local o=a.Biz.firms[k];local b=n.ipo[o.id]a.card(8,p,464,130);a.bold(20,p+8,o.name,440,19)a.text(20,p+36,c('şQEDK')..a.dollars(e.worth(o))..(b and c(' Â·  ø ')..b.s..c('% Â·WDGOC')..b.m or''),440,17)
for s,B in ipairs({10,25,40})do a.btn(16+(s-1)*112,p+70,106,50,B..'%',function()a.confirm(c('ÀGÊø[')..B..'%?',c('ö ')..a.dollars(F(e.worth(o)*B/100*0.92))..c('HĞ­BDIoòzYåõ TõW=Qõ.'),function()e.issue(o,B)end,c('ö'))end)end
if b then a.btn(352,p+70,112,50,c('ö'),function()a.confirm(c('öÕåø?'),a.dollars(F(e.worth(o)*b.s/100*1.1))..'.',function()e.buyback(o)end,c('ö'))end)end
p=p+138 end
a.bottom(a.back);return
end
local I={}for g,h in ipairs(n.a)do if a.filter==1 or n.own[g]then I[#I+1]=g end end
if#I==0 then a.wrap(c('Ğ‘ÚíUH÷ËCLÈ[ÎØD@È+jÁ.'),220,444,26)end
local h,N=a.pager(628,#I,6)
for k=h,N do local g=I[k];local b=n.a[g];local p=200+(k-h)*66
a.card(8,p,464,61,function()n.i=g end)a.bold(18,p+7,e.name(b),250,18);a.text(18,p+34,n.own[g]and c('  ')..n.own[g].n..' Â· '..a.dollars(O(n.own[g].n*b.p/100))or cb(b),262,15)
cg(b,286,p+10,76,40);a.bold(374,p+8,cf(b.p),94,17);a.text(374,p+34,aW(b),90,16)end
if n.news and y()-n.news.d<14 then a.text(16,602,n.news.s,448,16)end
a.bottom(a.back)end
w.reg('stock',{reset=function()n=aD()end,week_end=function(i,ap)
if not i.alive then return end
dx(i);df(i,ap)if next(n.own)and not a.noEvents and not Q.q[1]and t(30)==1 and e.fee()and m.S(a.hero)then local g=1+t(J(9,#n.a-1));if n.a[g].k=='co'and not n.a[g].dead then Q.push('sx_tip',{i=g,n=e.name(n.a[g])})end end
end,extra=function()return n end,setExtra=function(z)n=aD();for k,L in pairs(z)do n[k]=L end end,deal_cards=function(ao)ao[#ao+1]={c('Ğ‘[øFjFMõì'),function()n.i=nil;a.open('stock',1)end}end,
screens={stock=aE},})
end
do
local a=w.V
local J,D,R=w.math.min,w.math.max,w.math.clamp
local c,_=a.L,a.roll
local m,ab,A,aO,Q=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=Q.dice
local function H(L)return c(L[1],L[2])end
local function y()return a.elapsed or 0 end
local aq={log={}}local e={}a.Alive=e
local bv={{'ÀËİO ~&RãM'},{'ÀËİOWtZshOÕ'},{'Ğ‘GVROğÖ y'},{'ÀËİOÅNZ Jqõ'},
{'şí yZ'},{'ÀËİOğCûĞü'},{'Ğ“JOÈ+'},{'ÀËİO rFÆÁ'}}function e.monument(l)return H(bv[(l-1)%#bv+1])end
local b8={flat={'eãqÈ+Z'},bc={'-ø'},['13']={'V+jY'},sq={''},['9']={''}}local bf={[13]={''},[19]={''},[20]={''}}
local function a9(d)local P=A.own[d];if not P then P={};A.own[d]=P end;return P end
local function aB(d,bj)local S=A.plan(d);local I={}for g=1,S.n do if bj(S[g],g)then I[#I+1]=g end end
if#I>0 then local g=I[t(#I)];return g,S[g]end
end
local function bX(d,B)table.insert(aq.log,1,{c=d,d=y(),s=B});aq.log[13]=nil
if d==m.S(a.hero)then a.log(c('Ğ“'),B)end
end
local function bD(d,g,V)local bQ=V=='9'and t(#bv)or nil
a9(d)[g]={k='m',s=V,w=({['9']=6,sq=5,flat=14,bc=20})[V]or 16,ci=1,mn=bQ}
return bQ and e.monument(bQ)or H(b8[V])end
local function cn(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function bz(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function cE(d)local C=m.Cities()[d].class
local Y={'flat'}if C>=2 then Y[2]='13'end
if C>=3 and a.year>=1925 then Y[#Y+1]='bc';Y[#Y+1]='bc'end
return Y[t(#Y)]end
function e.replace(d,g,V)local f=A.plan(d)[g]if not f or not cn(f)then return end
local aC=a.lower(A.nameOf(d,g))aO.drop(d,f);local B=bD(d,g,V)bX(d,c('÷: ')..aC..c('HùBÑZ tCz')..B..'.')A.touch();ab.refresh()end
local an={}function an.fix(d)
local g,f=aB(d,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not g then return end
a9(d)[g]={k='alt',tt='house',cc=J(10,(f.c or 5)+3)}return c('÷ìá+Z ~ryGMHĞ–^øiÿK×Aã].')
end
function an.new(d)local g=aB(d,bz);if g then return c('ùMADGS[')..bD(d,g,cE(d))..'.'end end
function an.mon(d)local g=aB(d,bz);if g then return c('Ğ‘z~á[')..bD(d,g,t(2)==1 and'9'or'sq')..'.'end end
function an.open(d)for k,q in pairs(aO.gone[d]or{})do local l=tonumber(k:match('^(%d+):'))if q~='x'and bf[l]then aO.gone[d][k]=nil;return c('÷VB~á[')..H(bf[l])..'.'end end
end
function an.green(d)local g,f=aB(d,cn);if not g then return end
local V=cE(d)if d==m.S(a.hero)and not a.noEvents and not Q.q[1]and not(a.jailed and a.jailed())then Q.push('al_green',{c=d,i=g,k=V,m=H(b8[V]),n=A.nameOf(d,g)});return end
e.replace(d,g,V)end
function an.void(d)local g=aB(d,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not g then return end
a9(d)[g]={k='alt',tt='ruin'}return c('Ğ•ÿÁ YósZ DQHö ã]sÎçFpáøCT.')end
function an.worn(d)local g,f=aB(d,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not g then return end
a9(d)[g]={k='alt',tt='house',cc=D(1,(f.c or 5)-2)}end
function an.shut(d)local g,f=aB(d,function(f)return f.t=='obj'and f.open and bf[f.k]and f.u>1 end);if not g then return end
aO.gone[d]=aO.gone[d]or{};aO.gone[d][f.k..':'..f.u]=y()
return c('ÙG@[')..H(bf[f.k])..c('H÷* ÜMÒFEoÔë')end
function an.lose(d)local g,f=aB(d,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not g then return end
local B=a.lower(A.nameOf(d,g));a9(d)[g]={k='clear'}return c('Ğ uJòpT@[')..B..'.'end
local b3,b1={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,ad)
local r=m.Cities()[d]if not r or r.ghost then return end
local a4=ab.econState(r).id
local l=0;for G,f in pairs(A.own[d]or{})do if f.k=='alt'or f.ci then l=l+1 end end
local ay=a4=='boom'or a4=='stable'and t(3)>1 or a4=='stagnant'and t(4)==1
ad=ad or ay and b3[t(#b3)]or not ay and b1[t(#b1)]
if l>=16 and ad~='green'and ad~='lose'and ad~='open'then return end
if ad=='new'or ad=='mon'then
local a3,S=0,A.plan(d);for g=1,S.n do if bz(S[g])then a3=a3+1 end end
if a3<5 then return end
end
local B=an[ad](d)if B then bX(d,B)end
A.touch();if ad=='shut'or ad=='open'then ab.refresh()end
return B
end
function e.news()local U=aq.log[1];if U and y()-U.d<7 then return m.title(m.Cities()[U.c])..': '..U.s end end
function e.last(d)for G,U in ipairs(aq.log)do if U.c==d then return U.s end end end
local function bW(h)e.replace(h.c,h.i,h.k)end
Q.add({al_green={t={'ıXApJ'},x={'{n}HÀEJCYKõA ÃUHötEÑàEwIDôz{m}H÷ìÃípTCJqUFØKò+ÎU.'},o={
{{'÷uJILÄ'},function(i,h)i.energy=D(0,i.energy-16)if t(100)<=35+i.stats[5]*4+J(25,a.Politics.getFame(h.c)/3)then a.Politics.addFame(h.c,5);i.mood=J(100,(i.mood or 60)+10);bX(h.c,c('÷GÕ ~OÌ[SQA~DòQ@.'));return c('ÀYÄMdØC~F ÃUHıXAÔNÏÌFTÕÚJ^.')end
bW(h);return c('ÀYÄAoÌFL^AALDG^.')end},{{'ùôİÒWBDGÕ'},function(i,h)bW(h);i.cash=i.cash+14;i.energy=D(0,i.energy-20);return c('şBdJ~F$14H÷ìÃCLD^AD  jJ.')end},
{{'À '},function(G,h)bW(h);return c('Ğ§NÖW=QõRWCàòLOFÆKG.')end}}}})w.reg('alive',{reset=function()aq={log={}}end,week_end=function(i)
if not i.alive then return end
local d,l=m.S(a.hero),#m.Cities()if d and t(3)==1 then e.change(d)end
for G=1,2 do local C=t(l);if C~=d then e.change(C)end end
end,extra=function()return aq end,setExtra=function(z)aq=z or{};aq.log=aq.log or{}end,})
end
do
local a=w.V
local O,J,D,F=w.math.fl,w.math.min,w.math.max,w.math.round
local c=a.L
local m,ab,A,ag=a.World,a.Civic,a.Town,a.Items
local function H(L)return c(L[1],L[2])end
local e={}a.Block=e
local aN={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'ıÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ø'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}e.USE=aN
local be=9
local function b0(E)return E==be and c('ö ')or H(aN[E][1])end
local bu={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aH(E)return{E,E,E}end
local function cy(d)return(ag.weeklyRoomRent(m.Cities()[d])or 6)/5 end
function e.fit(d,E)return(m.Cities()[d].class or 1)>=aN[E][6]end
function e.grid(d,g)
local f=A.own[d]and A.own[d][g]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={aH(1),aH(1),aH(1)}elseif f.k=='home'then local u=a.Works.homeAt(d,g);local l=u and a.Home.shape and#a.Home.shape(u)or 1;f.g={};for o=1,D(1,J(5,l))do f.g[o]=aH(be)end
else return nil end
end
return f.g,f
end
function e.made(f)local E=bu[f.k:sub(3)]or 1
f.k='block';f.g={aH(E)}f.g[2]=aH(E==2 and 1 or E==4 and 1 or E==6 and 5 or E)if E==5 or E==7 then f.g[3]=aH(E)end
end
function e.name(f)if f.k~='block'then return c('Ğ—: ')..a.lower(b0(bu[f.k:sub(3)]or 1))end
local l,bB={},8
for G,P in ipairs(f.g)do for G,E in ipairs(P)do E=math.abs(E);l[E]=(l[E]or 0)+1;if E~=8 and l[E]>(l[bB]or 0)then bB=E end end end
return c('öCØO[')..a.lower(b0(bB))end
function e.income(d,f)local l,aa,cu,r={},0,false,m.Cities()[d]
for G,P in ipairs(f.g)do for G,E in ipairs(P)do if E>0 then l[E]=(l[E]or 0)+1;if E==6 then cu=true end end end end
for o,P in ipairs(f.g)do for G,E in ipairs(P)do
local q=aN[E]if q and e.fit(d,E)then aa=aa+q[2]*(o==1 and q[3]or q[4])*(1+J(8,l[E]-1)*q[5])*((cu and(E==1 or E==7))and 0.75 or 1)end
end end
local bN=0;for G,b in pairs(A.own[d]or{})do if b.g and not b.w then bN=bN+1 end end
return F(aa*cy(d)*(ab.econState(r).mult or 1)/(1+D(0,bN-1)*0.12))end
function e.week(i,ap)local ac=0
for d,aU in pairs(A.own)do for G,f in pairs(aU)do if f.g and not f.w then
ac=ac+e.income(d,f)for G,P in ipairs(f.g)do for k,E in ipairs(P)do if E<0 then P[k]=-E end end end
end end end
ac=F(ac-D(0,ac-250)*0.4);i.cash=i.cash+ac
if ap and ac>0 then ap.earned=(ap.earned or 0)+ac end
end
function e.fitCost(d,E)return D(4,F(cy(d)*(E==8 and 3 or 15)*D(1,aN[E][2])))end
function e.set(d,g,o,k,E,ac)local K,f=e.grid(d,g)if not K or not K[o]then return false end
if not e.fit(d,E)then a.err=c('şdÑàEî&ÌZ M.');return false end
if E==6 and o>1 then a.err=c('÷ìADKßEpNZ Ñìë');return false end
local l,a6=0,0
for b,P in ipairs(K)do for s,z in ipairs(P)do local cr=b==o and(ac or s==k);if cr and math.abs(z)~=E then l=l+1 end;if z==be and not cr then a6=a6+1 end end end
if l==0 then return false end
if f.k=='home'and a6==0 then a.err=c('úÏ ZP ÜC:RiKÁë');return false end
local af=l*e.fitCost(d,E)if a.person.cash<af then a.err=c('ù ')..a.dollars(af)..'.';return false end
return w.tx(function()a.person.cash=a.person.cash-af
for s=1,3 do if ac or s==k then if math.abs(K[o][s])~=E then K[o][s]=-E end end end
f.c=(f.c or 0)+F(af/2);A.touch();return true
end)end
function e.floorCost(d,K)return F((ag.homePrice(m.Cities()[d])or 400)*(0.2+#K*0.03))end
function e.maxFloors(d)return J(5,2+(m.Cities()[d].class or 1))end
function e.addFloor(d,g)
local K,f=e.grid(d,g);local i=a.person
if#K>=e.maxFloors(d)then a.err=c('öCwIDGåÉJèõ.');return false end
local af=e.floorCost(d,K)if i.cash<af then a.err=c('ù ')..a.dollars(af)..'.';return false end
return w.tx(function()i.cash=i.cash-af;K[#K+1]={-8,-8,-8};f.c=(f.c or 0)+F(af*0.6);A.touch();return true end)end
function e.takeCost(d)return F((ag.homePrice(m.Cities()[d])or 400)*0.3)end
function e.take(d,g)local f,i=A.own[d][g],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local af=e.takeCost(d)if i.cash<af then a.err=c('ù ')..a.dollars(af)..'.';return false end
return w.tx(function()i.cash=i.cash-af
local K={};for o=1,J(e.maxFloors(d),f.b=='bld'and 3 or 2)do K[o]={-8,-8,-8}end
A.own[d][g]={k='block',g=K,c=(f.c or 0)+af};A.touch();e.open(d,g);return true
end)end
function e.has(d)for G,f in pairs(A.own[d]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function e.open(d,g)e.at={d,g};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function c0(z,p,j,u,E,dE)a.box(z,p,j,u)local h=math.abs(E)if E<0 then for b=1,5 do a.line(z+b*22,p+u,z+b*22+18,p)end;a.cut(z+6,p+u/2-13,j-12,26)elseif h==1 or h==7 or h==be then for b=0,2 do a.box(z+16+b*42,p+6,22,15);a.line(z+27+b*42,p+6,z+27+b*42,p+21)end
elseif h==5 then a.box(z+8,p+5,j-16,16);for b=1,7 do a.line(z+8+b*16,p+5,z+8+b*16,p+21)end
elseif h==6 then for b=0,3 do a.line(z+10+b*32,p+21,z+10+b*32,p+6);a.line(z+10+b*32,p+6,z+42+b*32,p+21)end
elseif h<8 then for b=0,7 do if b%2==0 then a.ink(z+8+b*16,p+5,16,8)else a.box(z+8+b*16,p+5,17,8)end end;a.line(z+8,p+21,z+j-8,p+21)end
a.text(z+3,p+u-25,b0(h),j-6,16,true)end
local function aE()local d,g=e.at and e.at[1],e.at and e.at[2]local K,f=nil,nil
if d then K,f=e.grid(d,g)end
if not K then a.screen='town';return end
e.f=J(e.f or 1,#K)a.header(f.k=='home'and c('÷×+ZÅEÑìË')or f.k=='rent'and c('şYÈ+Z')or e.name(f),m.title(m.Cities()[d])..c(' ÇB=Qõ ')..a.dollars(e.income(d,f)))
local u=58;local bZ=96+(5-#K)*u/2
a.ink(16,bZ-8,448,5)for o=#K,1,-1 do local p=bZ+(#K-o)*u
for k=1,3 do local z=20+(k-1)*147
c0(z,p,146,u,K[o][k],o==1)if e.f==o and(e.all or e.k==k)then a.box(z+2,p+2,142,u-4);a.box(z+3,p+3,140,u-6)end
a.hit(z,p,146,u,function()if e.f==o and e.k==k then e.all=not e.all end;e.f,e.k=o,k end,c('Ğ­ ')..o)
end
end
a.ink(6,bZ+#K*u,468,4)a.text(16,398,(e.all and c('Ğ­ ')..e.f or c('Ğ­ ')..e.f..c('FZPB')..e.k)..c('HÀVheC]P:RwIÑì ^AZP.'),448,16)for E=1,8 do local z,p=8+(E-1)%2*236,424+O((E-1)/2)*50
a.btn(z,p,228,45,H(aN[E][1])..' Â· '..a.dollars(e.fitCost(d,E)*(e.all and 3 or 1)),function()e.set(d,g,e.f,e.k,E,e.all)end)end
a.btn(8,628,464,50,#K>=e.maxFloors(d)and c('öCÉJèõ')or c('ùDGåÑì Ç')..a.dollars(e.floorCost(d,K)),function()e.addFloor(d,g)end)
a.bottom(function()a.screen='town'end)end
local b6={{'home',{'ş  '}},{'rent',{'şYÈ+Z'}},{'g:shop',{'ĞœóFï ^Á'}},{'g:rest',{'Ğ tJRsBÑì'}},{'g:cafe',{'ıÑ„C^AT'}},
{'g:office',{'úÑ„ÄeCØO'}},{'g:work',{'ĞœDNT& y*'}},{'g:hotel',{'Ğ“ø'}}}function e.label(V)for G,q in ipairs(b6)do if q[1]==V then return a.lower(H(q[2]))end end return V end
function e.price(d,V)local j=ag.homePrice(m.Cities()[d])or 400;return F(j*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[V]or 1.35))end
function e.raise(d,g)e.at={d,g};a.screen='raise'end
local function c9()local d,g=e.at and e.at[1],e.at and e.at[2]
local f=d and A.own[d]and A.own[d][g]if not f or f.k~='lot'then a.screen='town';return end
a.header(c('Ğ§ÆLDGS'),c('LZRÁ êÓNtGåEÑìË'))for b,q in ipairs(b6)do local bj=q[1]:sub(1,2)~='g:'or e.fit(d,bu[q[1]:sub(3)])
a.btn(8,76+(b-1)*60,464,54,H(q[2])..(bj and c(' ÇãXE')..a.dollars(a.Works.usual(d,a.Works.plan(d,g,'build',q[1],'me')))or c(' Çî M')),function()if not bj then a.err=c('şdÑàEî&ÌZ M.');return end
local X,x=A.canBuild(d,g,q[1]);if X then a.Works.tender(a.Works.plan(d,g,'build',q[1],'me'))else a.err=x end end)end
a.btn(8,562,464,54,c('ÙY ^AÛT:&×ÁsQEw'),function()e.want={d,g};a.open('business',2)end)
a.wrap(c('ÙY JDÁKøËApÎ=O DT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
w.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(i,ap)if i.alive then e.week(i,ap)end end,screens={block=aE,raise=c9}})
end
do
local a=w.V
local O,J,D,F,R=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local c,_=a.L,a.roll
local m,ab,A,Q,as,ar,cI,bd=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=Q.dice
local function H(L)return c(L[1],L[2])end
local function y()return a.elapsed or 0 end
local e={}a.Owner=e
local function aD()return{o={},j={},v={},gone={}}end
local n=aD()function e.get()return n end
local cU={{'È[õKøÑ„á'},{'[ÑÆZ ÍE='},{'uá:&zõ'},{'Gç[Sdr~'}}
local cO={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local cK={{'ö'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function bT(d,cz,K)local u=_(d*97+cz,951+K,960)local bG=u%5<2
local dA=ab.mayor({originId=u}):match('%S+$')or''local al=H((bG and cK or cO)[u%8+1])..' '..a.Family.surname(dA,bG)return{cid=d,name=al,trust=ar.findTrust(d,al),role='',fem=bG,age=30+u%41,slot=6+cz%50,tr=u%6+1,tm=O(u/8)%4+1,craftId=9}
end
local function dg(f,g)return f.t=='obj'and f.k..':'..f.u or'h'..g end
local function dl(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function dD(d,g,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return ab.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return _(d*31+g,955,2)==1 and'm'or'p'end
if A.LAND[f.t]then return _(d*31+g,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return D(0,(n.v[d]or 0)-y())end
function e.gone(al)return D(0,(n.gone[al]or 0)-y())end
function e.bury(al)n.gone[al]=y()+7 end
local b4={bank={'èhğôT'},club={' '},church={']DİQ'},field={'ó àîV'},wood={' ÿ'},ruin={']=O JMó'},free={' '},house={' '}}
function e.mayor(d)local r=m.Cities()[d]if not r or r.ghost or a.Politics.mayorCid==d then return nil end
local U=a.Power.epoch(d);local V=d..':mayor';local B=n.o[V]or{}local b=bT(d,4000,U)local al=ab.mayor(r,true)b.name,b.fem,b.trust,b.craftId,b.slot=al,false,ar.findTrust(d,al),16,61
b.key,b.s,b.town,b.gone=V,B,true,e.vacant(d)b.role,b.place,b.trait=c('Ñæ*Ø'),c('Ğ '),a.Power.known(d)==nil and c('NÁKÌFte')or a.Power.known(d)and c('Á')or c(' Á')
return b
end
function e.of(d,g)local f=A.plan(d)[g];local j=f and dD(d,g,f)if not j or m.Cities()[d].ghost then return nil end
local b
if j=='m'then
b=e.mayor(d);if not b then return nil end
local V=d..':t'..g;b.deal=n.o[V]or{};b.dealKey=V
else
local V=d..':'..dg(f,g);local B=n.o[V]or{}
b=bT(d,f.t=='obj'and f.k*40+f.u or 2000+g,B.g or 0)b.key,b.s,b.deal,b.dealKey,b.gone=V,B,B,V,D(0,(B.v or 0)-y())b.role=b4[f.t]and H(b4[f.t])or c('ø: ')..a.lower(ab.placeName(f.k))b.place,b.trait=c('Ğ£ '),H(cU[b.tm]);if f.t~='obj'then b.craftId=_(d+g,952,8)end
end
b.i,b.o,b.never=g,f,dl(f)return b
end
local function a5(b)n.o[b.key]=b.s;if b.dealKey then n.o[b.dealKey]=b.deal end;return b.s end
local cY=a.Market.homes
function e.notice(d)local aA,aX,S={},{},A.plan(d)for k,u in ipairs(cY(d))do
local B=_(d*7+u.tp,953+O(y()/28),S.n)for s=0,S.n-1 do local g=(B+s*5-1)%S.n+1;if not aX[g]and S[g].t=='house'and not(A.own[d]or{})[g]then aX[g]=u;u.at=g;break end end
end
for g=1,S.n do local f=S[g];if f.t=='obj'and ab.private(f.k)and _(d*19+g,954+O(y()/56),5)==1 then aX[g]=true;aA[#aA+1]=g end end
return aX,aA
end
function a.Market.homes(d)local aA={}for G,u in pairs(e.notice(d))do if u~=true then aA[#aA+1]=u end end
table.sort(aA,function(h,N)return h.price<N.price or h.price==N.price and h.tp<N.tp end)return aA
end
function e.ad(b)return b.o and not b.never and(b.o.t=='free'or b.o.t=='own'and b.o.o.k=='clear'or e.notice(b.cid)[b.i]~=nil)or false end
function e.sells(b)return b.o~=nil and b.gone==0 and(b.deal.a~=nil or e.ad(b))end
function e.worth(b)local f,d,g=b.o,b.cid,b.i
local u=e.notice(d)[g]if type(u)=='table'then return u.price end
if f.t=='obj'then return a.Power.buyPrice(d,g)end
local l=A.landPrice(d,g)
if l then return D(10,F(l*(f.t=='house'and 1.6 or 1)))end
local dh=(a.Items.homePrice(m.Cities()[d])or 400)*(g<=36 and 1.25 or 1)return D(10,F(dh*(f.t=='bank'and 3 or f.t=='club'and 1.6 or f.t=='church'and 1.4 or f.t=='own'and(f.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function e.price(b)return b.deal.a or e.worth(b)end
function e.least(b)local k=e.ad(b)and 1 or b.town and 1.5 or({1.35,1.8,1.1,1.15})[b.tm]k=k*(1-(a.Odds.s(5)-5)*0.03)*(1-R(a.Odds.fame(b.cid),-60,60)/600)*(1-ar.findTrust(b.cid,b.name)/450)*(1-(b.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return D(3,F(e.worth(b)*k*(({0.55,0.3})[b.deal.f or 0]or 1)))end
local function cX(b,l)a5(b);b.deal.a=l;b.s.no=nil end
local function bp(b,bF)if b.key then a5(b).no=y()+bF end end
local function ba(b)if(b.gone or 0)>0 then a.err=c('Ğ—wILíOàHùV+QVÅo=zNÖs[')..b.gone..'.';return true end
if(b.s.no or 0)>y()then a.err=c('şïIjáìHÀŞCNÖs[')..b.s.no-y()..'.';return true end
if b.never then e.line=b.o.t=='hall'and c('ûĞ P? Ğ dCUI? ùB×M? öãM êCÉŞØÁÒü.')or c('ûĞ­ÆÉîäÉHĞ­ÆÎØD×FByEOÍEÉŞØÁFßENUü.');return true end
end
function e.bid(b,l)if ba(b)then return false end
if a.person.cash<l then a.err=c('Ğ£RfWzìçs@Í.');return false end
if not as.spend(20)then return false end
return w.tx(function()local aT=e.least(b);local P=l/aT
if P>=1 then
cX(b,l);a.Odds.xp(8);e.line=P>=1.6 and c('Ğ íŞÏfIJFrRiàVh^Hû÷àf@H÷ÍYH÷füHıUÒFêÓEë')
or b.town and c('û÷VzÉzŞHĞ¯ätIVUüHÀGØÁKB')..a.dollars(l)..'.'or c('şXCXOFHûĞ›eHÀGË B')..a.dollars(l)..c('Â».')
return true
end
b.deal.t=(b.deal.t or 0)+1;a5(b)local bl=(a.Odds.s(5)>=7 and 4 or 3)-b.deal.t
if P<0.4 then bl=bl-1;b.deal.t=b.deal.t+1 end
e.line=P<0.4 and c('Ğ“Gç&HûĞ—BÑÆdŞËRË ÃÕ KïHúÏü.')or P<0.75 and c('ûĞœMHöihUwI^A*qUw?ü')or c('Ğ íLÏfIÅNäÜôV^fHûÀñHĞ•ÿÁWreü.')
if bl<=0 then b.deal.t=0;bp(b,10);e.line=e.line..c(' Ğ Vh ãy@WBwİI.')else e.line=e.line..c(' ĞœêÓ]ÊÿÁ J[')..bl..'.'end
return true
end)end
function e.coaxOdds(b)return a.Odds.talk(b.cid,({35,18,55,45})[b.tm]-(b.town and 5 or 0),ar.findTrust(b.cid,b.name))end
function e.coax(b)if ba(b)then return false end
if b.deal.day==y()then a.err=c('÷ÍYdéCVoMHÙJ.');return false end
if(b.deal.m or 0)>=45 then a.err=c('Ğ£DÊßCÕØHùVSC.');return false end
if not as.spend(60)then return false end
return w.tx(function()b.deal.day=y();a5(b)if a.Odds.hit(e.coaxOdds(b))then b.deal.m=J(45,(b.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);e.line=b.town and c('ûĞ“îäJBÏ@ óF~h+UÁKhüHĞ¢NIpø@Ú~Kë')or c('ûĞ—]UFBÉYZ KAJBQüHĞ¢NIàfSdAp@C@.')
else e.line=({c('ûıJEVhSHĞ¯ÅEFTs*Uü.'),c('ûĞ—wI= NF~ø G^ÒFBdu=õHùUü.'),c('ûÀGDSHĞ¯  Ñ D@ËÅoÔğßFr  õü.'),c('ûĞœÉ]ELVUVPÒ& ËüHĞœËBTMBU.')})[b.tm];if t(4)==1 then bp(b,5)end end
return true
end)end
local function bE(b,al,dc,bF,C)a.Politics.addFame(b.cid,-3)if a.Odds.hit((a.Odds.caught(b.cid,C)))then cI.openCase(b.cid,al,dc,bF,4);return true end
end
local function co(b,l)local B=a.Street.get();local Y=m.Cities()[b.cid].country;B.heat[Y]=R((B.heat[Y]or 0)+l,0,100)end
function e.pressOdds(b,at)return a.Odds.scare(b.cid,22+(at==2 and 25 or 0)+({0,-18,5,30})[b.tm]-(b.town and 12 or 0))end
function e.press(b,at)local am=a.Street.get()if ba(b)then return false end
if at==2 and#am.gang==0 then a.err=c('ÀÎÊà[ôiRfWU.');return false end
if(b.deal.f or 0)>=at then a.err=c('Ğ—wIf éCİÒHùVSC.');return false end
if not as.spend(60)then return false end
return w.tx(function()co(b,at*6+(b.town and 10 or 0));ar.bond(b,-40)
if a.Odds.hit((e.pressOdds(b,at)))then b.deal.a=nil;b.deal.f=at;a5(b);a.Odds.xp(5);am.rep=J(100,am.rep+1);a.Politics.addFame(b.cid,-2)e.line=at==2 and c('Ğ£GWBáøCMAøUiAçHûĞ¯RÁÚOõHùVSCq ø@ü.')or c('Ğ“U&ÛMAXFÃAGMHûĞ¥*HùVSCq ø@ü.')
else bp(b,30);local bi=bE(b,c('Ğ£GiAÔàPQD×'),60,12+at*6,26+(b.town and 15 or 0))e.line=a.Odds.fame(b.cid)>=25 and c('ûö? şBfRdÌøB]UFi&OUC áHĞ˜SCZü.')or b.tm==2 and c('÷ED@&òÃÁäLŞ^ALhåGë')or c('ûöyüHşïIjáfFB+ÿÁÏ QÑ„y.')
if bi then e.line=e.line..c(' Ğ‘ .')end end
return true
end)end
function e.kill(b,ad)local am,i=a.Street.get(),a.person
if(b.gone or 0)>0 then return ba(b)and false end
if i.energy<30 then a.err=c('ùz^WBìCQ.');return false end
if not as.spend(180)then return false end
return w.tx(function()i.energy=i.energy-26;co(b,b.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(b.town and 68 or 80)))then i.health=D(4,i.health-30);e.line=c('ösZCÉMHöiòNÖ ãeFAÉNÖ ~áë');bp(b,60);bE(b,c('À'),120,50,45);return true end
am.kills=am.kills+1;am.rep=J(100,am.rep+8);am.ghost=y()+8+t(20)i.stress=R(i.stress+35,0,100);i.mood=R((i.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[b.name]=true end;e.bury(b.name)for k=#bd.contacts,1,-1 do if bd.contacts[k].name==b.name and bd.contacts[k].cid==b.cid then table.remove(bd.contacts,k)end end
local bi=bE(b,c('Ğ£'),200,100,b.town and 42 or 30)a.Politics.addFame(b.cid,bi and-35 or-8)if ad=='j'then local s=n.j[b.cid]or{};n.j[b.cid]={g=(s.g or 0)+1,r=-30,v=y()+7}elseif b.town then a.Power.unseat(b.cid);n.v[b.cid]=y()+7;for k in pairs(n.o)do if k:find('^'..b.cid..':t')or k==b.key then n.o[k]=nil end end
else n.o[b.key]={g=(b.s.g or 0)+1,v=y()+7}end
if a.Past then a.Past.add(b.name..c(':&NFE~*Ri]UCßC.'),true)end
a.log(c('Ğ“'),c('÷NIæî[')..b.name..'.')
e.line=(ad=='j'and c('Ğ“UBÔBÅD+XyHĞ§NÖW=QõÅo=zÃ+MDFAy SM.')or b.town and c('Ğ¤ÛÅoD^Fht J HĞ§NÖW=QõR JCzV+Ñ.')or c('ùBL*]ğRwIqMHĞ§NÖW=QõÅo=z]=OFyRfWC]UHÀT.'))..(bi and c(' öfRQHĞ‘z.')or'')
return true
end)end
function e.buy(b,br)local i,l,d=a.person,e.price(b),b.cid
if i.cash<l then a.err=c('ùCPz')..a.dollars(l-i.cash)..'.';return false end
return w.tx(function()local X
if br then X=a.Biz.acquireExisting(d,b.o.k,b.o.u,l)else i.cash=i.cash-l;X=a.Power.take(d,b.i,l)end
if not X then return false end
if b.town then local G,dC=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(dC or 0)+l;if b.o.t~='free'and b.o.t~='own'and not A.LAND[b.o.t]then a.Politics.addFame(d,-6)end end
n.o[b.dealKey]=nil;a.Town.touch();A.settle(d)
a.log(c('À'),b.name..c('[ŞØÓq B')..a.dollars(l)..'.');a.screen='town';return true
end)end
function e.go(d,g)e.at,e.line,e.sum={d,g},nil,nil;a.screen='owner'end
local cN={{'ûúİILÕPQ? ÷SwH÷SÊrRü.'},{'ûĞ•òÔWfÁKŞØFÆEØOHĞ•ò]ÁKFÆJDü.'},{'ûÙYSHúD*eFTü.'},{'ûöiKà? ùAKà? Ğ­ÆÿÁ DJü.'}}
local function ce(I)for k,N in ipairs(I)do if N then a.btn(8+(k-1)%2*236,420+O((k-1)/2)*62,228,56,N[1],N[2])end end end
local function bL(b,dz,dB)a.header(b.name,dz)a.card(8,72,116,132);a.Face.who(11,79,1.1,b,b.s and b.s.f and 2 or nil)a.bold(136,80,b.age..c(' '),330,19);a.text(136,108,b.trait,330,17)
a.text(136,134,c('ş ')..(b.r or ar.findTrust(b.cid,b.name))..c('  100'),330,17)a.wrap(e.line or dB,220,444,26,5)end
local function ct(b,ad)return function()a.confirm(c('ÀApD×?'),b.name..c('HÀXødzÄPFBeõÅoKÈ.'),function()e.kill(b,ad)end,c('Ğ˜'))end end
local function cq(b)local h,N=a.Odds.guess(e.worth(b),b.cid*41+b.i)return h and c('À-qrFtEDK')..a.dollars(h)..c('â€“')..a.dollars(N)..'.'or c('ùDÿ+ø@RWC]U[MESM.')
end
local function ci()local b=e.at and e.of(e.at[1],e.at[2])if not b or m.S(a.hero)~=b.cid then a.screen=m.S(a.hero)and'town'or'map';return end
return b
end
local function aE()local b=ci();if not b then return end
local ad=A.nameOf(b.cid,b.i)if b.gone>0 then
a.header(ad,b.role)a.wrap(e.line or(b.town and c('ıózÑBDFpDXC&ÅÁHùV+ÑRDKsXeDINÖs[')or c('÷ìAjáFpïA@ãHùf=OÅo=zNÖs['))..b.gone..'.',90,444,28)
a.btn(8,560,464,68,c('öNÏdÅÛÏ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bL(b,b.role..' Â· '..ad,b.town and c('ûĞ£Dã? Ğ£æîBÁ êÓLŞSHöÌ×FÄ@Ó^A yïZü.')or H(cN[b.tm]))
local cc,aw=e.ad(b),b.deal.a
a.bold(16,340,aw and c('şàVh^Ä[ŞØÁKq B')..a.dollars(aw)or cc and c('ÀGØÁdEuÑŠOõ[')..a.dollars(e.price(b))or b.deal.f and c('ùôäÁKq ø@')or(b.deal.m or 0)>0 and c('Ğ“~V&ÊEø@')or c('úÑŠOWCØMFÓŞåêe'),448,19)
a.text(16,394,a.Odds.fameWord(b.cid)..c('[Vhi')..e.coaxOdds(b)..c('  100,  ')..e.pressOdds(b,1),448,16)local br=b.o.t=='obj'and(b.o.k==13 or b.o.k==19)and b.o.open
local I={}local function ai(h,N,bJ)I[#I+1]={c(h,N),bJ}end
if aw or cc then
if br then ai('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()e.buy(b,br)end);ai('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()e.buy(b)end)else ai('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()e.buy(b)end)end
end
if not aw then ai('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()e.sum,e.line=e.sum or D(5,O(J(a.person.cash,(a.Odds.guess(e.worth(b),b.cid*41+b.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aw then ai('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()e.coax(b)end)end
ai('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()ar.openTalk(b)end)if b.town and not aw then ai('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not ba(b)then a.Power.go({k='plot',i=b.i})end end)end
if not aw and#I<7 then ai('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()e.press(b,1)end)end
if not aw and#I<7 then ai('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()e.press(b,2)end)end
a.wrap(cq(b),362,444,17,1)I[#I+1]={c('Ğ£...'),ct(b)}
ce(I)a.bottom(function()a.screen='town'end)end
local function c6()local b=ci();if not b then return end
if b.gone>0 or b.deal.a then a.screen='owner';return end
local i=a.person
bL(b,c('À: ')..A.nameOf(b.cid,b.i),c('÷ßEi~VijPåBÑÆt? ÷ÌZ M@T&BuSFLCÁ ~TV JVh jySÒ.'))
a.wrap(cq(b),332,444,22,2)e.sum=R(e.sum or 50,1,D(1,i.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(e.sum),448,30,true)local k=i.cash>=15000 and 100 or i.cash>=1500 and 10 or 1
for s=0,2 do local l=k*10^s//1
l=O(l)a.btn(8+s*156,452,152,56,'+'..l,function()e.sum=e.sum+l end)
a.btn(8+s*156,512,152,56,'-'..l,function()e.sum=D(1,e.sum-l)end)end
a.text(16,574,c('Ğ£  ')..a.dollars(i.cash),448,17,true)a.btn(8,600,464,68,c('À=êå')..a.dollars(e.sum)..c(' BÑÆt'),function()if e.bid(b,e.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function c5()local d=m.S(a.hero);local r=d and m.Cities()[d]if not r or r.ghost then a.screen='map';return end
a.header(c('úÑŠ'),m.title(r)..c(' Â·WBÛÉÆCË'))
local I,S={},A.plan(d)local aX,cZ=e.notice(d)for g,u in pairs(aX)do if u~=true then I[#I+1]={g,H(u.h[1]),a.dollars(u.price)}end end
for G,g in ipairs(cZ)do local b=e.of(d,g);I[#I+1]={g,A.nameOf(d,g),b and a.dollars(e.price(b))or''}end
for g=1,S.n do if S[g].t=='free'then local b=e.of(d,g);I[#I+1]={g,c('Ğ£DãÚ DGÕ'),a.dollars(b and e.price(b)or A.landPrice(d,g)or 0)}end end
table.sort(I,function(h,N)return h[1]<N[1]end)if#I==0 then a.wrap(c('÷ÍYdOÆOÍEÉŞØÁHÀàVhSC qApÛÉ*Ø.'),90,444,26)end
local h,N=a.pager(628,#I,9)for k=h,N do local U=I[k];local p=76+(k-h)*60
a.card(8,p,464,55,function()A.show(d,U[1])end);a.bold(20,p+7,U[2],330,18);a.text(20,p+31,c(' ')..a.Ward.name(d,a.Ward.of(U[1])),300,15);a.bold(356,p+16,U[3],106,19)end
a.bottom(a.back)end
function e.reporter(d)local r=m.Cities()[d]if not r or r.ghost or r.class<2 then return nil end
local s=n.j[d]or{g=0,r=0}if(s.v or 0)>y()then return nil end
local b=bT(d,3000,s.g or 0);b.s,b.j,b.craftId,b.slot={},s,15,60
b.r=R(50+O(s.r/2),0,100);b.honest=b.tm==2 or b.tm==3
b.role,b.place,b.trait=c(''),c('Ğ ø'),b.honest and c('UFÆS')or c('UFÆjT')return b
end
local cS={{'û{n}[QVF~hRNÏ yü'},{'ûĞ“îsNSÒWBìçFT {n}ü'},{'û{n} hKX+FTUÒF]Rü'},{'ûĞ˜Nõ& {n}[EFVtAALYü'}}
local cH={{'ûúÕB@F{n}?ü'},{'û{n}ä@Ipjhü'},{'û÷rI×ŞVFp~hC{n}WC~USü'},{'ûöNB{n}WCL*MÒ&ÅËİOZü'}}
local function a1(d,s,ay)local i=a.person
local B=H((ay and cS or cH)[t(4)]):gsub('{n}',i.name)a.Politics.addFame(d,ay and 4 or-4)if not ay then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local u=a.Street.get().heat;local Y=m.Cities()[d].country;u[Y]=J(100,(u[Y]or 0)+8)end
end
for G,u in ipairs(a.Serv.list())do if u.c==d then u.r=R(u.r+(ay and 4 or-4),5,100)end end
a.log(c('Ğ“'),B..(ay and c('. Ğ˜ +4.')or c('HĞ˜teDI-4.')))n.last={d=y(),s=B}return B
end
local function c8()
local d,i=m.S(a.hero),a.person;local b=d and e.reporter(d)if not b then a.screen=d and'place'or'map';return end
local s=b.j
local function du()n.j[d]=s end
bL(b,c('MDæî+U'),s.r>=25 and c('ûĞFG++Ãoç! Ğ§+hFVÜAêü.')or s.r<=-25 and c('ûö? ÷ËAoÌ? ÀYêSFRğã~ü.')or c('û÷SwIpDÕæUHùUFpJõõü.'))
a.text(16,364,(s.hush or 0)>y()and c('ĞœXKAEfWCU.')or(s.paid or 0)>y()and c('ı@[z*ë')or s.r>=25 and c('ÀzEf& Z.')or s.r<=-25 and c('ızLRf.')or c('ÀoPoqUÒ.'),448,18)
a.text(16,390,c('÷Pd@zteDFYäóNwÚÌø.'),448,15)local function bg(dj,bJ)return function()if s.day==y()then a.err=c('ùBÍYdJV* PS.');return end;if as.spend(dj)then w.tx(function()s.day=y();bJ();du();return true end)end end end
local aV=25+m.Cities()[d].class*20
ce({{c('öåõ Ç1 '),bg(60,function()local l=5+t(5);s.r=J(100,s.r+l);e.line=c('Ğ“Vh^AEjİHĞ fDMÄILAÃ.')end)},
{c('ÀàVhS'),function()ar.openTalk(b)end},{c('şÊóNõ'),function()if y()-(s.int or-99)<30 then a.err=c('Ğ˜NõsõKJR wø.');return end;bg(90,function()s.int=y();e.line=c('ÙBÔU[')..a1(d,s,s.r>-25)end)()end},
{c('ÀYÕåÇ')..a.dollars(aV),function()if i.cash<aV then a.err=c('ùCPz@Í.');return end;bg(60,function()if b.honest then s.r=D(-100,s.r-35);e.line=c('ıyïKÑ„~àJÑ„GMAAïÏÌH')..a1(d,s,false)else i.cash=i.cash-aV;s.paid=y()+120;s.r=D(s.r,20);e.line=c('ıyïKÁR ÿ& ÃÄHĞ¯ÿ jáÒ&Ë.')end end)()end},
{c('Ğ—'),bg(60,function()if a.Odds.hit((a.Odds.scare(d,20+(b.tm==4 and 30 or 0))))then s.hush=y()+180;s.r=J(s.r,-20);e.line=c('ıXyíLYBzELYë')else s.r=D(-100,s.r-40);e.line=c('Ğ£GWPMH÷ RR+Ñ„Ë^F]GeH')..a1(d,s,false)end end)},
{c('Ğ£...'),function()n.j[d]=s;ct(b,'j')()end}})a.bottom(a.back)end
local function bc(i)for k,B in pairs(n.o)do if not B.g and not B.a and not B.f and not B.m and(B.no or 0)<y()then n.o[k]=nil end end
for k,q in pairs(n.gone)do if q<y()-1 then n.gone[k]=nil end end
for k,q in pairs(n.v)do if q<=y()then n.v[k]=nil;if k==m.S(a.hero)then a.log(c('ĞœÑ'),c('ö JCV+Ñ[')..ab.mayor(m.Cities()[k])..'.')end end end
local d=m.S(a.hero);local b=d and i.alive and e.reporter(d)
if not b then return end
local s=b.j
if ar.findTrust(d,b.name)>=55 and s.r<25 then s.r=25;n.j[d]=s end
if a.Street.get().rep>=25 and t(3)==1 then s.r=D(-100,s.r-3);n.j[d]=s end
if s.r~=0 and(s.hush or 0)<y()and t(6)==1 then
if(s.paid or 0)>y()or s.r>=25 then a1(d,s,true)elseif s.r<=-25 then a1(d,s,false)end end
end
function e.news()if n.last and y()-n.last.d<7 then return c('Ğ“: ')..n.last.s end end
w.reg('owner',{reset=function()n=aD();e.at,e.sum,e.line=nil,nil,nil end,week_end=bc,extra=function()return n end,setExtra=function(z)n=aD();for k,L in pairs(z or{})do n[k]=L end end,
deal_cards=function(ao)local d=m.S(a.hero);local r=d and m.Cities()[d];if not r or r.ghost then return end
ao[#ao+1]={c('úÑŠO[ZFQFr'),a.go('ads')}local b=e.reporter(d);if b then ao[#ao+1]={c('Ğ–: ')..b.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=aE,bid=c6,ads=c5,press_man=c8},})
end
do
local a=w.V
local O,J,D,F,R=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local c,_=a.L,a.roll
local m,ab,ag,A,aK=a.World,a.Civic,a.Items,a.Town,a.Biz
local function H(L)return c(L[1],L[2])end
local a0=36
local v={pick=nil}a.Ward=v
local b5={{'ø'},{'oî'},{' '},{''}}local cT={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘õ'},{'ş'}}
local cR={{'÷'},{'Ğ—'},{'ö'},{'ı'},{'À'},{'ú'}}local cJ={{'öÁ'},{'À'},{'Ğœø'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function v.count(d)return A.districts(m.Cities()[d])end
local function bV(d,q)local l=v.count(d)if l<2 then return 0 end
local P=_(d*37,981,100)<=45 and 1 or 1+_(d*41,982,l-1)local B=_(d*43,983,l-1)local i=(P+B-1)%l+1
return q==P and 1 or q==i and-1 or 0
end
function v.name(d,q)local l=v.count(d)if l<2 then return c('ş')end
if q==1 then return c('Ğ¦')end
local P=bV(d,q)local ds=P>0 and cT or P<0 and cR or cJ
return H(ds[(_(d*47,984,6)+q)%6+1])end
function v.kind(q)return H(b5[q]or b5[4])end
function v.of(g)return O((g-1)/a0)+1 end
function v.base(d,q)local r=m.Cities()[d]local dt=r.d and r.d.poor and r.d.poor/D(1,r.d.pop or 1)or 0.3
local L=4.2+(r.class or 1)*0.6-dt*3+bV(d,q)*3+_(d*53+q,985,3)-2
return R(F(L),1,10)end
function v.shift(d,q)return bV(d,q)*3 end
local bP={}function v.info(d,q)local S=A.plan(d)local x=bP[d..':'..q]if x and x.plan==S then return x end
x={plan=S,houses=0,works=0,land=0,police=false,smoke=0,green=0}bP[d..':'..q]=x
local aa,l,bq=0,0,0
for g=(q-1)*a0+1,J(S.n,q*a0)do
local f=S[g]local b=f.t=='own'and f.o
local k=f.t=='obj'and f.open and f.k or b and b.k=='m'and not b.w and(tonumber(b.s)or b.s)or f.t
if f.t=='house'then x.houses=x.houses+1;aa=aa+(f.c or 5);l=l+1
elseif f.t=='obj'then x.works=x.works+1;aa=aa+(f.open and A.grade(d,f.k,f.u)or 2);l=l+1
elseif f.t=='ruin'then bq=bq+1;x.land=x.land+1;aa=aa+1.5;l=l+0.5
elseif f.t=='free'or f.t=='wood'or f.t=='field'or b and(b.k=='lot'and(not b.b or b.b~='house'and b.b~='bld')or b.k=='clear')then x.land=x.land+1
else x.works=x.works+1 end
if k==4 then x.police=true elseif k==13 or k==15 or k==18 then x.smoke=x.smoke+1 elseif k=='park'or k=='sq'or k==12 or k==9 then x.green=x.green+1 end
if b and b.k=='shop'then x.smoke=x.smoke+1 end
end
x.cond=R(F(aa/D(1,l)),1,10)x.wealth=R(v.base(d,q)+J(1,x.green)-(x.smoke>=3 and 1 or 0)-(bq>=12 and 2 or bq>=8 and 1 or 0),1,10)local r=m.Cities()[d]x.safe=R(F((r.d and r.d.safe or 5)+(x.wealth-5)*0.5+(x.police and 1 or 0)),1,10)
return x
end
function v.word(j)return j>=9 and c('ñ@IàP')or j>=7 and c('')or j>=5 and c('=ÍEÜPT')or j>=3 and c('')or c('ÿ')end
function v.land(d,g)local q=v.of(g);return(0.7+0.06*v.base(d,q))*(q==1 and v.count(d)>1 and 1.1 or 1)end
function v.trade(o)return 0.8+0.04*v.info(o.cid,v.firm(o)).wealth end
local function bI(o)for g,f in pairs(A.own[o.cid]or{})do if f.f==o.id and f.k=='firm'then return g end end
end
function v.firm(o)if not o.id then return o.d or 1 end
local g=bI(o)if not g then A.settle(o.cid);g=bI(o)end
return R(g and v.of(g)or 1,1,v.count(o.cid))end
function v.raid(o,q)local d=o.cid
local r=m.Cities()[d]local x=v.info(d,q or v.firm(o))local am=a.Street and a.Street.get()or{cop={},turf={}}local ak=a.Power
return a.Odds.calc(8,{{(x.wealth-5)*3,x.wealth>5 and{'àP+Jy'}or{'=È+Jy'}},
{((r.d and r.d.safe or 5)-5)*2,{'LãRæî'}},{(ak.law(d)-5)*0.8,ak.law(d)>5 and{'DGdDJ]'}or{'Û+jy'}},{x.police and 6 or 0,{' '}},{a.Street and a.Street.heat(d)/6 or 0,{' ÿ'}},
{ak.paid(d)and-12 or 0,{']MOÚÌøAÕ@'}},{ak.roofed(d)and-9 or 0,{'ÑÅoáqU'}},{-(am.turf[d]or 0)/12,{'ø '}},{((o.level or 1)-1)*2,{'ß+J'}},
{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function v.open(d,bk,q)local X,o
if bk==6 and a.Under then X,o=a.Under.openBookie(d,false,60)else X,o=aK.openNew(d,bk,60)end
if not X then return false,o end
a.Power.settle(aK.firms[#aK.firms],{d=q})return true
end
function v.moveCost(o)return D(20,F(aK.FORMATS[o.fmt][4]*0.25))end
function v.move(o,q)local i,l=a.person,v.moveCost(o)if i.cash<l then return false,c('ùCPz')..a.dollars(l-i.cash)..'.'end
local aC=bI(o)return w.tx(function()
if aC then A.own[o.cid][aC]=nil;A.touch()end
if not a.Power.settle(o,{d=q})then if aC then A.own[o.cid][aC]={k='firm',f=o.id};A.touch()end;a.err=c('Ğ¢ËWzt.');return false end
i.cash=i.cash-l
a.log(c('ş'),o.name..c(':Wñe+NÖF')..v.name(o.cid,q)..'.')
return true
end)end
local function de()for l,o in ipairs(aK.firms)do if v.pick and o.id==v.pick.id then return o,l end end end
local function da()local b=v.pick
local o=b and b.id and de()local aR=m.S(a.hero)local d=o and o.cid or aR
local r=d and m.Cities()[d]
if not b or b.id and not o or not r or r.ghost then a.screen='business';return end
local aQ=aK.FORMATS[o and o.fmt or b.fmt]local av=o and v.firm(o)a.header(o and c('Ğ Ä uÛÔ')or c('ö TZ JyC~á?'),(o and o.name or c(aQ[2],aQ[3])..' Â· '..a.dollars(aQ[4]+60))..' Â· '..m.title(r))
local l,p=v.count(d),76
for q=1,l do
local x=v.info(d,q)local aW,cD=v.raid(o or{cid=d,level=1},q)a.card(8,p,464,88,function()if not o then
a.confirm(c('úáIjyeCQ?'),c(aQ[2],aQ[3])..', '..v.name(d,q)..'. '..c('Ğ Ä uÛÔRW=Qõ ')..aW..c('%. Ğ¦ ')..a.dollars(aQ[4]+60)..'.',function()
local X,U=v.open(d,b.fmt,q)if X then a.open('business',1)else a.err=U end
end,c('ú'))elseif q==av then a.err=c('şQEéCw.')elseif aR~=d then a.err=c('ÀNÖÊ]EptFBÔRsÃZæîë')
else a.confirm(c('ÀNÖAQ?'),v.name(d,q)..c('Fo uÛi')..aW..c('%RW=QõHÀYYFeIAXO[')..a.dollars(v.moveCost(o))..'.',function()local X,U=v.move(o,q);if not X then a.err=a.err or U end end,c('À'))end
end)if q==av then a.ink(8,p+6,6,76)end
a.bold(22,p+7,v.name(d,q)..(l>1 and q>1 and' Â· '..v.kind(q)or'')..(q==av and c(' Â· ')or''),330,20)a.bold(360,p+5,aW..'%',102,26,true)a.text(22,p+35,c('şÜPã ')..x.wealth..c(' Â·  ')..x.cond..c(' Â·  ')..x.safe,440,17)
a.text(22,p+60,#cD>0 and a.Odds.why(cD,3)or'',440,16)p=p+94
end
p=p+6
local ak=a.Power
local bO=a.Politics.mayorCid==d
if aR==d then
a.btn(8,p,464,54,c('ùMOÚÌø[')..(ak.paid(d)and c('pq+D*')or ak.knownChief(d)==false and c('')or c('LVhS')),function()ak.go({k='chief',back='shady'})end)
if not bO then a.btn(8,p+60,464,54,c('ĞœÑ: ')..(ak.roofed(d)and c('oáqzÿÁs+')..ak.roofed(d)or ak.known(d)==false and c('')or c('LVhS')),function()ak.go({k='roof',back='shady'})end)end
p=p+124
end
if p<620 then a.wrap(c('öğàPZ JyCPKßFÓAMõdÿHöğ=Z OÆOÍEÉQ.'),p,444,22,3)end
a.bottom(function()if o then a.open('business',1)else a.open('business',3)end end)
end
function v.choose(bk)v.pick={fmt=bk};a.screen='shady'end
function v.risk(o)v.pick={id=o.id};a.screen='shady'end
local function dq(f)if f.t=='own'then return f.o.k=='m'and 3 or(f.o.k=='lot'or f.o.k=='clear')and 99 or 1 end
if f.t=='obj'then return ab.private(f.k)and 4 or 2 end
if f.t=='house'then return 5 end
if f.t=='free'or f.t=='wood'or f.t=='field'or f.t=='ruin'then return 99 end
return 2
end
function v.list(d,q)local S,I=A.plan(d),{}for g=(q-1)*a0+1,J(S.n,q*a0)do
local B=dq(S[g])if B<99 then I[#I+1]={i=g,s=B,c=S[g].c or 0,k=S[g].k or 0}end
end
table.sort(I,function(h,N)if h.s~=N.s then return h.s<N.s end;if h.k~=N.k then return h.k<N.k end;if h.c~=N.c then return h.c>N.c end;return h.i<N.i end)return I
end
local function di(d,g,f,bh)local B
if f.t=='obj'then
if not f.open then B=c('')else local K=A.grade(d,f.k,f.u);B=c('ÜOC')..A.word(K)..', '..K..'/10'end
elseif f.t=='house'then B=c('ÜOC')..A.word(f.c or 5)..', '..(f.c or 5)..'/10'elseif f.t=='own'then B=f.o.w and c('DGTF=QI')..f.o.w or f.o.k=='m'and c('LDG^æî')or c('')
else B=f.t~='hall'and f.t~='park'and f.t~='church'and c('')or c('')end
if bh[g]then B=B..c(' Â·ÅGØÁÒ')end
local b=f.t~='own'and a.Owner.of(d,g)if b and not b.town then B=B..' Â· '..b.name end
return B
end
local function db()local d=A.cid or m.S(a.hero)local r=d and m.Cities()[d]if not r then a.screen='map';return end
A.settle(d)local l=v.count(d)a.header(m.title(r)..c(': '),c('EJ]F]SCASCpÛ'))
local cv={}for q=1,l do cv[q]=v.name(d,q)end
a.tabs(cv)local q=a.filter
A.d=q
if r.ghost then a.wrap(c('Ğ—wIOÆÉÁ.'),212,444,26);a.bottom(a.go('town'));return end
local x=v.info(d,q)a.bold(16,212,c('Ğ  ')..v.word(x.wealth)..(l>1 and', '..v.kind(q)or''),290,19)
a.btn(312,206,160,42,c('÷ â€º'),function()a.open('town_sum',1)end)a.bar(246,c('şÜPã'),x.wealth);a.bar(272,c('ş'),x.cond);a.bar(298,c('À'),x.safe)a.text(16,327,c('Ğ–^sZV ')..x.houses..c(' Â·sÃ ØO+')..x.works..c(' Â·ÅD t ')..x.land,448,16)
local I=v.list(d,q)local S,bh=A.plan(d),{}if d==m.S(a.hero)then bh=a.Owner.notice(d)end
local h,N=a.pager(718,#I,6)for k=h,N do
local g=I[k].i
local p=352+(k-h)*60
a.card(8,p,464,55,function()A.show(d,g);A.back=nil end)a.bold(18,p+6,A.nameOf(d,g),420,19)
a.text(18,p+31,di(d,g,S[g],bh),420,16)a.bold(446,p+12,'â€º',22,26)end
a.bottom(a.go('town'))end
function v.show(d,q)A.cid=d;a.open('wards',q or 1)end
w.reg('ward',{reset=function()v.pick,bP=nil,{}end,screens={wards=db,shady=da}})
end
