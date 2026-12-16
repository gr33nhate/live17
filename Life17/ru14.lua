local y=L17
do
local a=y.V
local K,G,z,B,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,ad=a.L,a.roll
local m,Z,aT,M,aI,aS,ah,ap,ae=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local r=M.dice
local function E(L)return c(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function ag(d)return m.title(m.Cities()[d])end
local function as(i,a_,da)i.mood=S((i.mood or 60)+a_,0,100);i.stress=S((i.stress or 0)+da,0,100)end
local function ax(d,n)if a.Politics then a.Politics.addFame(d,n)end end
local Q
local function bs()return{hits={},plan=nil,met={}}end
Q=bs()local at={}a.Doom=at
function at.hits()return Q.hits end
local function aD(cc,_,O)local aF,b={[cc]=0},{cc};local k=1
while b[k]do local h=b[k];k=k+1
if _(h)then return h end
if aF[h]<(O or 1)then for D=1,6 do local p=m.near(h,D);if p and not aF[p]then aF[p]=aF[h]+1;b[#b+1]=p end end end
end
end
local aH={tsunami={{'–¶'},{'˜=„~ iVX,LKOQJBIF œGtHRTAPŸXu VœG˘⁄SÃE[ {c}d*“DO.'},150,0.55,45,function(t)return aD(t,function(h)return m.W(h)==0 end)end},
quake={{'ˇ'},{'˜EBÿG˜=„~pe~Q[,QHpi„~GˆÃEV{c}R◊~uBHF M[ rFBo=.'},130,0.62,40,function(t)return aD(t,function(h)return m.T(h)==3 end,2)end},
volcano={{'–ò'},{'ÒI,^ÏHƒıAÍJﬂÿ,›Ÿ~uG‰ÃE’ {c} OKeÚ,LB«L¡BPB⁄.'},170,0.5,35,function(t)return aD(t,function(h)return m.T(h)==3 end)end},
storm={{'–£'},{'ˆOPBÁœBÃE[ {c}LBXÎLABf⁄Qz,Q÷QQÿ.'},60,0.85,25,function()return true end},blaze={{'ˆJ≈Q'},{'ˇSrXu^B~ÕB‡G˝jƒÃE[ {c}B&XA]Ve“W ƒC‡BH M z.'},100,0.75,30,function(A,q)return q.class>=2 end},
dam={{'¿EœCX÷∆'},{'¿X÷= VSE[ {c}« P~AÂ∆Gˆ[È~ÚıLpI~ iN,BLCPÛV—ç&Î.'},110,0.7,35,function(t)return aD(t,function(h)return m.W(h)and m.W(h)~=0 or m.T(h)==2 end)end},
stone={{'–ú'},{'ˆQe^ÃE’ {c}B&XK@B¯G˙TjX^ œTŸıCX—âG¿E—ÑÂI fBAS»I.'},80,0.8,20,function(t)return ad(t,771,4)==1 end},
}local cA={'tsunami','quake','volcano','storm','blaze','dam','stone'}at.KIND=aH
local function cn(i,n)if i.energy<n+4 then a.err=c('˘ .');return false end;i.energy=i.energy-n;return true end
local cB={{{'Ó&≈@F ıÕLp@X (30B)'},function(i,b8)
if not cn(i,30)then return false end
local n=1+r(4);ax(b8.cid,14);as(i,12,8);aT.gainCraft(i,12,3)if ae then ae.add(c('–ë[AÃEV')..ag(b8.cid)..c('G–ò-p@X  &—âJ ıÕs')..n..'.')end
a.err=c('Ó &—âJ ıÕs')..n..c('G˙ÍBE,^œ JBH.')end},{{'˜yFB]¡wE'},function(i)Q.keep=u();as(i,-6,4);a.err=c('Ó ⁄J…i[WY&L…-HBi@.')end},
{{'–£÷LÃE[Bde¯·'},function(i)i.satiety=z(10,(i.satiety or 50)-15);as(i,-8,6);a.err=c('˛EÔQ= ozGÓPo^ MoWÿ[L÷.')end},
}for k,D in pairs(aH)do aS.KINDS[k]={weeks=4,care=-1,econ=-4,t=D[1],x=D[2],e={'ÒEA ƒ=^»TS»h¯:QX=jrÕUpœ&,D∆ ƒ≈W ¯eL ıÍ .'},o=cB}end
function at.strike(bB,d)local D,q,i=aH[bB],m.Cities()[d],a.person
if not D or not q or q.ghost then return false end
local cb=m.S(a.hero)==d and not(a.jailed and a.jailed())for h=#aI.mods,1,-1 do local X=aI.mods[h];if X.cid==d and X.ruin then table.remove(aI.mods,h)end end
Q.hits[d]={k=bB,d=u(),y=a.year,n=q.live or q.pop}aI.mods[#aI.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=D[3],total=D[3],ruin=1}q.basePop=q.basePop or q.pop;q.live=z(40,K((q.live or q.pop)*D[4]));q.pop=q.live;q.children,q.seniors=nil,nil
local aO=ah.ownedHome[d];local bd
if aO then aO.cond=z(1,(aO.cond or 5)-3-r(4));aO.tenant=false;bd=c('ˆwQr¡.')end
for A,s in ipairs(a.Biz.firms)do if s.cid==d then s.cond=z(1,s.cond-4);s.stock=K(s.stock/3);s.idle=2;bd=c('ˆ“KXQNI[X.')end end
for A,w in ipairs(a.Know.contacts)do if w.cid==d then w.trust=S((w.trust or 20)+(cb and 8 or 0),0,100)end end
aS.spawn(bB,d)a.layerKey=nil
if bd then a.log(c('¿'),ag(d)..': '..bd)end
if cb then
if ah.lease and ah.lease.cid==d and r(2)==1 then ah.lease=nil;ah.syncHousing()end
local c8=a.Goods and a.Goods.has('safe')and 8 or 0
if r(100)<=D[5]-c8 then i.health=z(4,i.health-14-r(16));a.Body.hurt(i,({'ribs','arm','leg','head'})[r(4)],E(D[1])..'.')end
if i.alive and r(100)<=2 then a.Body.die('luck',E(D[1])..c('GÒEBEJKN O.'));return true end
if ae then ae.add(E(D[1])..': '..ag(d)..c('GÓdJ &.'),true)end
end
return true
end
function at.text(d)local t=Q.hits[d]if not t or ae.ruinLevel(d)<=0 then return nil end
return E(aH[t.k][1])..', '..t.y,M.say(aH[t.k][2],{c=d})..c(' ˛df Õu ÎJ ')..a.num(t.n)..c(' .')
end
local c4=ae.ruinText
function ae.ruinText(d)local f,R=at.text(d);if f then return f,R end;return c4(d)end
M.add({dm_omen={thing=true,t={'˜ '},x={'ÒE {c}WI⁄VEG˜≈ i„j‘QwEWZD·Ï≈G¿÷¯DOBA‡I⁄SKG˜&+≈BiLBIıj.'},o={
{{'˜&FKeLA—âQÛ“'},function(i)Q.keep=u();as(i,0,6);return c('˜fBJuG˙ÍBEWiT JL SBP.')end},
{{'–£F^Dfı'},{stress=-2},{'–ëO ÂF^AZzWE ÂF^ MoG–†FdNE.'}},{{'¿ffŒ”'},function(i)if r(10)<=i.stats[5]then Q.warn=true;ax(m.S(a.hero)or 1,8);return c('ˆy JL‹œJQ@G‰Ah≈B„.')end;return c('˜Ops˚˜≈G¿+HÁBfUıÌ')end}}},
dm_come={t={'ÒEWYHESDO'},x={'Ó…&JRﬂH,ÚA ÔODVXpG{c}:jJ¯^ﬁ=OhWwij«¡DOG–£ÏX¯RPfG˚ÓQiÔFLJBirF?¸'},o={
{{'ÙIFp@q 25B'},function(i)if not cn(i,25)then return false end;local w=m.S(a.hero);ax(w,10);as(i,10,0);for A,X in ipairs(aI.mods)do if X.cid==w and X.ruin then X.left=z(1,X.left-6)end end;return c('˝AP‹œ~u ¯~jJ¯Gt«^J Âÿ ˚˙œHÌ')end},
{{'˙[FKe^ zq $20'},{cash=-20,fame=12,mood=10,honor=3},{'–•z”[Jp…yGˆ HËKJ ÿ.'}},{{'–òMFWHR◊XudÊ ‘'},function(i)local n=6+r(24);i.cash=i.cash+n;as(i,-14,10);if a.Street then local C=a.Street.get();C.rep=G(100,C.rep+2)end;if r(4)==1 then a.EduLaw.openCase(m.S(a.hero),c('–ú¡'),60,30,3);return c('˘ ')..a.dollars(n)..c('GtHAy^¡Cƒ*.')end;return c('˘ ')..a.dollars(n)..c('AKOYÏ.')end},
{{'¿EH›÷QjJ¯'},{mood=-8},{'‰BeVXs˚–új ¡÷G˝ı & ËÌ'}}}},})local c3=ah.onHexEnter
function ah.onHexEnter(t)c3(t)
local w=m.S(t);local b=w and Q.hits[w]if b and ae.ruinLevel(w)>25 and Q.met[w]~=b.d and b.d<u()then Q.met[w]=b.d;if M.push('dm_come',{c=w})then Q.door=true end end
end
function at.door()if Q.door then Q.door=nil;return M.q[1]~=nil end end
local function cO(i)
local T=Q.plan
if T then
if u()<T.d then return end
Q.plan=nil
if T.c==m.S(a.hero)and Q.warn then Q.warn=nil;ax(T.c,15)end
local cJ=i.cash
at.strike(T.k,T.c)if i.alive and T.c==m.S(a.hero)and not(Q.keep and u()-Q.keep<15)then local n=G(K(cJ*0.2),150);if n>0 then i.cash=i.cash-n;a.log(c('¿'),c('tp@XR◊Xu ')..a.dollars(n))end end
return
end
if u()<60 or r(64)>1 or aS.pending then return end
local W=m.Cities()local d=r(7)==1 and m.S(a.hero)or r(#W)local q=W[d]if q.ghost or ae.ruinLevel(d)>0 then return end
local _={}for A,k in ipairs(cA)do if aH[k][6](q.cells[1],q)then _[#_+1]=k end end
if#_==0 then return end
Q.plan={k=_[r(#_)],c=d,d=u()+7+r(7)}if d==m.S(a.hero)and r(3)>1 then M.push('dm_omen',{c=d})end
end
local H={list={},next=90}local e={}a.Great=e
local ab={rail={{'–ñz=wEÔ'},90,{'Ê[wBiSÃE['},1840},
road={{'–ë*wEÔ'},70,{'sFdNrLK“z'},1900},dam={{'¿X÷=BﬂzE◊¯'},110,{'I√&LBOKASÁI'},1890},
light={{'–ú'},40,{'Êy∆dPL HS'},0},mast={{'–†'},60,{'~@”TÀhK*“'},1922},air={{'–ê—ç'},100,{'i¡Ad*»'},1925},
stat={{'–ú'},35,{'S’FLÈÊÎB —ÑHI&·'},0},park={{'ˇ'},45,{'ﬁNAL ÷='},1880},star={{'˙P@H+'},55,{'¡∆WYL ∆Úﬁ'},0},
}local bm={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=ab
local cw={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for A,j in ipairs(H.list)do if j.k=='mast'and j.e then return true end end end
local function a9(d,k)for A,j in ipairs(H.list)do if j.c==d and(not k or j.k==k)then return j end end end
e.of=a9
local function bK(d,k)local t=m.cityHex(d)if k=='rail'or k=='road'then return t end
local co={};for A,j in ipairs(H.list)do co[j.h]=true end
local function aW(h)if m.S(h)or m.W(h)~=nil or co[h]then return false end;for D=1,6 do local p=m.near(h,D);if p and m.road(h,p)then return false end end;return true end
local cp={light=function(h)return aD(h,function(p)return m.W(p)==0 end)end,star=function(h)return m.T(h)>=2 end,dam=function(h)return m.T(h)>=2 or aD(h,function(p)return m.W(p)end)end,park=function(h)return m.B(h)==1 or m.T(h)==3 end,air=function(h)return m.T(h)==1 end}
return aD(t,function(h)return aW(h)and(not cp[k]or cp[k](h))end,2)end
local function be(d,k)return m.roadPath(m.cityHex(d),k=='rail'and function(h)local w=m.S(h);return w and w~=d and m.Cities()[w].station end or function(h)local w=m.S(h);return w and w~=d and m.Cities()[w].class>=G(3,m.Cities()[d].class+1)end)end
function e.fits(d,k)local q,j=m.Cities()[d],ab[k]if q.ghost or a.year<j[4]or a9(d,k)then return false end
if k=='rail'then return not q.station and be(d,k)~=nil end
if k=='air'then return not q.air and q.class>=2 and bK(d,k)~=nil end
if k=='road'then return be(d,k)~=nil end
return bK(d,k)~=nil
end
local function aN(j)return ab[j.k][2]end
function e.start(d,k,aZ)local j={k=k,c=d,h=bK(d,k),p=0,y=a.year,me=0,st=0,my=aZ or nil}H.list[#H.list+1]=j;a.layerKey=nil
a.log(c('ˆJMBEM'),E(ab[k][1])..': '..ag(d)..c('GÙ√^„Ju.'))
aS.news=E(ab[k][1])..': '..ag(d)return j
end
local function b_(j)local q=m.Cities()[j.c]if j.k=='rail'then local b=be(j.c,'rail');if j.r then b=j.r elseif b then j.r=b end;if b then m.layRail(b)end
elseif j.k=='air'then q.air,q.futureAir=true,nil
elseif j.k=='road'and not j.r then j.r=be(j.c,'road');if j.r then m.paveRoad(j.r,4)end end
end
function e.name(j)return E(ab[j.k][1])..(j.nm and' ¬´'..j.nm..'¬ª'or'')end
local function cV(j)j.e=a.year;b_(j)if j.me>=25 then j.nm=a.person.name;ax(j.c,25);as(a.person,20,-15);if ae then ae.add(c('˛NETs')..E(ab[j.k][1])..', '..ag(j.c)..c('G‰CJoA“L.'))end end
a.log(c('ˆJMBEM'),e.name(j)..', '..ag(j.c)..c(':‹œHG–¢P Õu ')..E(ab[j.k][3])..'.')aS.news=e.name(j)..': '..ag(j.c);a.layerKey=nil;Z.refresh()if m.S(a.hero)==j.c then M.push('gw_open',{n=E(ab[j.k][1]),c=j.c})end
end
local function a0(j,n)j.p=j.p+n;if j.p>=aN(j)and not j.e then cV(j)end end
function e.give(j,n)local i=a.person
if i.cash<n then a.err=c('˘V@&OKe.');return false end
return y.tx(function()i.cash=i.cash-n;j.me=j.me+K(n/8);ax(j.c,z(1,K(n/25)));a.err=c('˛ejJAdHGˆypJAÁUK+oz.');a0(j,n/8);return true end)
end
function e.work(j)local i=a.person
if m.S(a.hero)~=j.c then a.err=c('˜EMAÃEV')..ag(j.c)..'.';return false end
if j.day==u()then a.err=c('˜=jË‹I√&=.');return false end
if i.energy<30 then a.err=c('˘T 30dEN.');return false end
if not ap.spend(300)then return false end
return y.tx(function()j.day=u();i.energy=i.energy-26;local aP=6+m.Cities()[j.c].class;i.cash=i.cash+aP;j.me=j.me+1;aT.gainCraft(i,4,1)a.err=c('˜  : +')..a.dollars(aP)..'. '..E(({{'ÓQXÎJBHK=¯F ≈‡LRÍ ŸJ:QDB ¡.'},{'¿EI^+@B¯AÂHQ.'},{'˜ zATBfUÃEG˙»Od*¡.'}})[r(3)])
a0(j,1.5);if r(5)==1 then M.push('gw_'..({'find','risk','song'})[r(3)],{c=j.c,n=E(ab[j.k][1])})end
return true
end)end
e.COST=150
function e.propose(d,k)local i=a.person
local cZ=a.Politics and a.Politics.mayorCid==d
if#H.list>0 then for A,j in ipairs(H.list)do if j.c==d and not j.e then a.err=c('ÒEjËBEÀG˛AJ≈BE≈BIR«QO.');return false end end end
if not cZ and a.Politics and a.Politics.getFame(d)<25 then a.err=c('ˆy ıWY[d =F:D=LNTF 25.');return false end
if i.cash<e.COST then a.err=c('¿ELCPÛATs')..a.dollars(e.COST)..'.';return false end
return y.tx(function()i.cash=i.cash-e.COST;local j=e.start(d,k,true);j.me=15;a0(j,12);ax(d,8);a.err=c('–ßP¡ÈJG¿PÛÏ“pJ .');return true end)end
local function cM()for A,j in ipairs(H.list)do if j.c==m.S(a.hero)and not j.e then return j end end end
local function aR(n)return function()local j=cM();if j then a0(j,n)end end end
M.add({gw_open={t={'˙'},x={'˙NWeHMWr^BE»ŸG{n}sSH]G˘U¯DVrWeCPœ~ÏZ.'},o={
{{'–ëFACP] '},{mood=12,fame=3},{'‰R—â —ÑHI—Ñ  ’BÏG˝j=ı…—â.'}},{{'¿+÷ÚıWY[DYS'},{mood=10,stress=-14},{'˜HEBMZs˚–Ø HVııWY[ ÷‘Ì'}}}},
gw_find={t={'t —Ñ[eH'},x={'˝QBGˆŸ+ J=C÷¯W h„ O,LR=BNÀ.'},o={{{'˙[FA»'},function(i)aR(-3)();ax(m.S(a.hero)or 1,8);as(i,10,0);return c('˜EMA◊~^DfıG¿÷¯BNÀQBoXWÂJQEŒ.')end},{{'¿E[F ÷@ƒ'},{cash=35,honor=-3},{'–ê÷@BNŸLj¡dNrRTS.'}},{{'ˇE@FRIT,^ByF'},function()aR(4)();return c('˜ HSKDRT @+GtAOeÚ„Bo=Q¡.')end}}},
gw_risk={t={'˜EÃ+'},x={'¿EI “OsiTjFÁCIUÿWÂJDV[F,QMdHB@Àh.'},o={{{'–ñ[F,BY*Y^’'},function()aR(1)();return c('–ëHB@÷hG¿EI HË,ÚQHRN.')end},{{'–£FÁCIUÿ'},function(i)if r(2)==1 then aR(10)();return c('˙√XuGÓ —â¡wSR‘ÍJ HjS.')end;aR(-12)();i.health=z(5,i.health-10);return c('–£SRÚıG–•EWHÚı.')end}}},
gw_song={t={'˙f^ z'},x={'˜E…XB^dL f G˝H-Hp,LÁIR◊ThQF.'},o={
{{'¿'},function(i)as(i,12,-12);aR(2)();return c('tzR[”√& ~A &.')end},{{'–†yMZF›ÃEAU'},{fame=4,mood=6},{'˜JLQM@JC*¯s˚–êA iwÌ'}}}},
})local bW={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local bX={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local bQ={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cE={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(k,v,o,aG)for A,b in ipairs(bW[k]or bQ)do aG(v,o,b)end
for A,b in ipairs(bX[k]or bX.crane)do a.ink(v+b[1],o+b[2],b[3],b[4])end
end
function e.busy(h)for A,j in ipairs(H.list)do if j.h==h then return true end end end
local function c5(v,o,b)for k=1,#b-3,2 do a.line(v+b[k],o+b[k+1],v+b[k+2],o+b[k+3])end end
function e.mark(h,v,o,aG)for A,j in ipairs(H.list)do if j.h==h then
local C=not j.e and bQ or bW[j.k]if C then
local b6,b7=0,0
if j.k=='rail'or j.k=='road'then b6,b7=-30,12 else a.cut(v-24,o-20,48,38)end
e.sign(not j.e and'crane'or j.k,v+b6,o+b7,aG)end
end end
local w=m.S(h)if w and ae.ruinLevel(w)>10 then
for A,b in ipairs(cE)do aG(v,o,b)end
a.cut(v+4,o-14,13,15);aG(v,o,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aG(v,o,{6,2,15,-9});aG(v,o,{8,-8,14,2})end
end
function e.note(h)for A,j in ipairs(H.list)do if j.h==h and not m.S(h)then return e.name(j)..', '..ag(j.c)..'. '..(j.e and c('˙  ')..j.e..c('. ˛¡: ')..E(ab[j.k][3])or c('˜EMWSH]^ ')..G(99,K(j.p/aN(j)*100))..'%')..'.'end end
end
local function a4(i)if not a.noEvents and i.alive then cO(i)end
for A,j in ipairs(H.list)do if not j.e then a0(j,(0.5+m.Cities()[j.c].class*0.22)*(ae.ruinLevel(j.c)>30 and 0.3 or 1))end end
if a.noEvents or u()<H.next then return end
H.next=u()+420+r(420)
local bF=0;for A,j in ipairs(H.list)do if not j.e then bF=bF+1 end end
if bF>=3 or#H.list>=24 then return end
for A=1,12 do
local d=r(5)<=2 and m.S(a.hero)or r(#m.Cities());local k=bm[r(#bm)]if e.fits(d,k)and not(a9(d)and not a9(d).e)then e.start(d,k);return end
end
end
local function cL(q)for A,j in ipairs(H.list)do if j.c==q.id then
local I=j.e and cw[j.k]or{econ=7}q.econMod=(q.econMod or 0)+I.econ
for A,v in ipairs({'clean','care','safe'})do if I[v]and q.d[v]then q.d[v]=S(q.d[v]+I[v],1,10)end end
end end
end
local function aB()
local d,i=m.S(a.hero),a.person
if d and m.Cities()[d].ghost then d=nil end
a.header(c('ˆJ≈BE≈'),c('HWHR◊¡h^ Mo'))for k,j in ipairs({'dam','light','crane','mast','star','stat','park'})do e.sign(j,42+(k-1)*66,122,c5)end
a.ink(8,140,464,2)a.tabs({c('–ò  '),c('¿fXŒ')})if e.sel and H.list[e.sel]then
local j=H.list[e.sel]a.bold(16,212,e.name(j),448,22);a.text(16,242,ag(j.c)..(j.e and c('q‹œHA ')..j.e or c('q^„HA ')..j.y),448,18)
a.bar(272,c('–ì'),j.e and 100 or G(99,K(j.p/aN(j)*100)),100)local o=a.wrap(c('˛¡: ')..E(ab[j.k][3])..c('. ˆ  ')..j.me..(j.me>=25 and c('G–òdO^CJo.')or c('L 25WHLQX^CJ.')),306,444,26)+10
if not j.e then
a.btn(8,o,464,60,c('˙I√&FBeq 5…'),function()e.work(j)end)a.btn(8,o+68,228,60,c('˛ $25'),function()e.give(j,25)end);a.btn(244,o+68,228,60,c('˛ $100'),function()e.give(j,100)end)
end
a.btn(8,o+136,464,60,c('tMZF^ Mo'),function()a.sel,a.center,a.layerKey=j.h,j.h,nil;a.screen='map'end)a.bottom(function()e.sel=nil end);return
end
if a.filter==1 then
if#H.list==0 then a.wrap(c('tMDHD‡SAJYS«BEÀGÙAÃ-@p &YVP¡hBI=W iTCfXŒBi.'),220,444,26)end
local f,R=a.pager(620,#H.list,6)for k=f,R do local j=H.list[#H.list+1-k];local o=208+(k-f)*67
a.card(8,o,464,61,function()e.sel=#H.list+1-k end)a.bold(20,o+7,e.name(j),440,19);a.text(20,o+34,ag(j.c)..' ¬∑ '..(j.e and c(' ')..j.e or c('SH]^ ')..G(99,K(j.p/aN(j)*100))..'%'),440,17)end
elseif not d then a.wrap(c('¿f~ÔF^’ÃEW S ÕuDO.'),220,444,26)else
local o=a.wrap(ag(d)..c('G¿ELCPÛATBH $150,K*VSEBEÀBÃ-+G–ëNrWÂJQiÔF.'),210,444,24)+6
e.c=e.c and e.c.d==u()and e.c.i==d and e.c.n==#H.list and e.c or(function()local U={};for A,k in ipairs(bm)do if e.fits(d,k)then U[#U+1]=k end end;return{d=u(),i=d,n=#H.list,l=U}end)()for A,k in ipairs(e.c.l)do if o<650 then a.btn(8,o,464,44,E(ab[k][1]),function()
a.confirm(E(ab[k][1])..'?',c('ÒEﬂHKNs')..E(ab[k][3])..c('G–¶=A“SBX@ ')..a.dollars(e.COST)..'.',function()if e.propose(d,k)then e.sel=#H.list end end,c('¿fXŒ'))end);o=o+49 end end
end
a.bottom(a.back)end
y.reg('great',{reset=function()Q=bs();H={list={},next=90};e.sel,e.c=nil,nil end,week_end=a4,city_mod=cL,extra=function()return{q=Q,g=H}end,setExtra=function(v)Q=bs();for k,L in pairs(v.q or{})do Q[k]=L end
H=v.g or{list={},next=u()+90};H.list=H.list or{};e.sel,e.c=nil,nil
if#m.Cities()>0 then for A,j in ipairs(H.list)do if j.e then b_(j)end end end
end,deal_cards=function(al)al[#al+1]={c('ˆJ≈BE≈BI∆'),function()e.sel=nil;a.open('great',1)end}end,screens={great=aB},})
end
do
local a=y.V
local K,G,z,B,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c=a.L
local m,aT,M=a.World,a.Hero,a.Scene
local r=M.dice
local function E(L)return c(L[1],L[2])end
local bj={{'–£Ru·TÔ +BP¯LÃÁE.'},
{'–ú¡«QÀh:AKrU EU¯^‘ÍJB—äf∆.'},{'–ë=B H≈ rUd&U≈ S[WÁUMDO.'},
{'˛e^ ˆePKJ⁄V¡Ã[.'},{'–úUA«Y*Y”Ã‡QPTN ˜¯.'},{'–≠—Ñz@d zH “W‡ isËz”Oh.'},
{'˜P¯VrO≈^‘ÀhAÃX.'},{'ˆR◊ıQ¡ ÿM·.'},{'–£ ÎI—ÑBH*Y V“∆Q]Y,BY*Yj…XM:B.'},
{'ˆE∆j=ı J¯ ıÕLQRÃ[·.'},{'–ú≈ œAB⁄KPhp ~WHDVFKƒ‹KƒÔ.'},
{'˛P^ ˇV√*“W‡ ¡A^“ –ì~÷.'},{'˜€ÏEMA=ALH+KJ~u»eVysˇW1896Ã.'},
{'˙—Ñ≈jUPÀOB&“LP ¯oY.'},{'˝zI Î~dJVQ¡^ –õŸW‡ÁQNECI· –•.'},
{'˜≈QJuQVZÎÔXs1826Ã›÷ 1823-S.'},{'˝PŸıdÿLrJ^QM”“W‡‹œ@ÿ.'},
{'¿PÛBH—ÑQ◊JA –õ’⁄A 1868ÃG˙d ÔÛLA@h.'},{'˙„≈C*¯ÏQ÷«‹JŒ‹…X‡≈.'},
{'–®*»OÁœ*·RYXK”ABÿ.'},{'˙TR~YBfU”EAÂÀBU H.'},{'Ò„A[QEpPZOdNrV‘XTGt‡,BwBQ.'},
{'–úff- fQK=¯F…yAKe.'},{'–ë√≈›ı f ~M·.'},{'–ßX…F VEW‡A‡E.'},
{'–®€∆C÷AiTd*“W‡ HiAAÍi ˆeT.'},{'ˆ –êNIJ ·R=A~AeŸıRI¯ı›÷BIﬂG–≠jHJ.'},
{'¿ZMd^„~ÁrUFh —â¡AArQNE≈.'},{'˝≈›]AB⁄KVO ÎU.'},{'–£jJ≈ hﬁ √,A^ .'},
{'ˇXH ÂFA iYAÕ,Úw@F SwEËW‡RTBHÀ.'},{'–ë€ iTB~@FQ~,Ú rYASK=¯F”.'},
{'˝ÀQı,LCÂUBAre»eıhWM i[.'},{'–¢‘‘MCPÎ@OL ≈H,L‹œÏi.'},{'ˆ –ê&÷VÂFA’ÁITS ¯O:AAVTS ËzZ.'},
{'–õU¯ iOpPFKUw*“K*—Ñ=.'},{'t-J≈ ˚Z~&¸L ˚*¸BX@-ENeU≈:‹ +.'},{'˜ z‡A:ARETA⁄RdC~@.'},
{'–úI ÂF^A»PMWEV–ê&÷.'},{'–£dP¡dPN iTpËKViE.'},{'–†ÛV—Ñ~·S EhBP·.'},
{'¿PÛA»VE€^~ e—â=A –ØU h O^Z.'},{'–õ=j[Oh‹ ˇJQ÷^…OrB÷OIAÃ.'},
{'ˇdÀA·=UB*⁄W‡ M÷M.'},}local cF={{1826,'–í–æ –§—Ä–∞–Ω—Ü–∏–∏ —Å–¥–µ–ª–∞–ª–∏ –ø–µ—Ä–≤—ã–π —Å–Ω–∏–º–æ–∫ —Å–≤–µ—Ç–æ–º. –í—ã–¥–µ—Ä–∂–∫–∞ –Ω–µ—Å–∫–æ–ª—å–∫–æ —á–∞—Å–æ–≤.','In France the first photograph was made. The exposure took hours.'},
{1844,'–ú–æ—Ä–∑–µ –ø–µ—Ä–µ–¥–∞–ª –ø–æ –ø—Ä–æ–≤–æ–¥—É –ø–µ—Ä–≤—É—é —Ç–µ–ª–µ–≥—Ä–∞–º–º—É –º–µ–∂–¥—É –≥–æ—Ä–æ–¥–∞–º–∏.','Morse sent the first telegram between two cities.'},{1846,'–í—Ä–∞—á–∏ –≤–ø–µ—Ä–≤—ã–µ —É—Å—ã–ø–∏–ª–∏ –±–æ–ª—å–Ω–æ–≥–æ —ç—Ñ–∏—Ä–æ–º –ø–µ—Ä–µ–¥ –æ–ø–µ—Ä–∞—Ü–∏–µ–π.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'–í –õ–æ–Ω–¥–æ–Ω–µ –æ—Ç–∫—Ä—ã–ª–∏ –∂–µ–ª–µ–∑–Ω—É—é –¥–æ—Ä–æ–≥—É –ø–æ–¥ –∑–µ–º–ª—ë–π.','London opened a railway under the ground.'},{1869,'–ú–µ–Ω–¥–µ–ª–µ–µ–≤ —Ä–∞–∑–ª–æ–∂–∏–ª —ç–ª–µ–º–µ–Ω—Ç—ã –ø–æ —Ç–∞–±–ª–∏—Ü–µ –∏ –æ—Å—Ç–∞–≤–∏–ª –ø—É—Å—Ç—ã–µ –º–µ—Å—Ç–∞. –ò—Ö –∑–∞–ø–æ–ª–Ω—è—Ç.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'–ë–µ–ª–ª –∑–∞–ø–∞—Ç–µ–Ω—Ç–æ–≤–∞–ª —Ç–µ–ª–µ—Ñ–æ–Ω.','Bell patented the telephone.'},{1879,'–≠–¥–∏—Å–æ–Ω –ø–æ–∫–∞–∑–∞–ª –ª–∞–º–ø—É, –∫–æ—Ç–æ—Ä–∞—è –≥–æ—Ä–∏—Ç –Ω–æ—á—å –Ω–∞–ø—Ä–æ–ª—ë—Ç.','Edison showed a lamp that burns all night.'},{1885,'–ü–∞—Å—Ç–µ—Ä –≤–ø–µ—Ä–≤—ã–µ –ø—Ä–∏–≤–∏–ª —á–µ–ª–æ–≤–µ–∫–∞ –æ—Ç –±–µ—à–µ–Ω—Å—Ç–≤–∞.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'–ë–µ–Ω—Ü –ø–æ–ª—É—á–∏–ª –ø–∞—Ç–µ–Ω—Ç –Ω–∞ –∫–æ–ª—è—Å–∫—É –±–µ–∑ –ª–æ—à–∞–¥–∏.','Benz patented a carriage without a horse.'},{1895,'–†–µ–Ω—Ç–≥–µ–Ω —É–≤–∏–¥–µ–ª –∫–æ—Å—Ç–∏ —Å–∫–≤–æ–∑—å –∫–æ–∂—É. –ë—Ä–∞—Ç—å—è –õ—é–º—å–µ—Ä –ø–æ–∫–∞–∑–∞–ª–∏ –∫–∏–Ω–æ.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'–í—Ä—É—á–∏–ª–∏ –ø–µ—Ä–≤—ã–µ –ù–æ–±–µ–ª–µ–≤—Å–∫–∏–µ –ø—Ä–µ–º–∏–∏.','The first Nobel Prizes were awarded.'},{1903,'–ë—Ä–∞—Ç—å—è –†–∞–π—Ç –ø—Ä–æ–ª–µ—Ç–µ–ª–∏ –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —Å–µ–∫—É–Ω–¥.','The Wright brothers flew for twelve seconds.'},{1911,'–ê–º—É–Ω–¥—Å–µ–Ω –¥–æ—à—ë–ª –¥–æ –Æ–∂–Ω–æ–≥–æ –ø–æ–ª—é—Å–∞.','Amundsen reached the South Pole.'},
{1912,'¬´–¢–∏—Ç–∞–Ω–∏–∫¬ª –Ω–µ –¥–æ—à—ë–ª –¥–æ –ù—å—é-–ô–æ—Ä–∫–∞.','The Titanic never reached New York.'},{1922,'–ò–Ω—Å—É–ª–∏–Ω —Å–ø–∞—Å –ø–µ—Ä–≤–æ–≥–æ –±–æ–ª—å–Ω–æ–≥–æ –¥–∏–∞–±–µ—Ç–æ–º.','Insulin saved the first patient with diabetes.'},{1927,'–õ–∏–Ω–¥–±–µ—Ä–≥ –ø–µ—Ä–µ–ª–µ—Ç–µ–ª –æ–∫–µ–∞–Ω –æ–¥–∏–Ω. –ö–∏–Ω–æ –∑–∞–≥–æ–≤–æ—Ä–∏–ª–æ.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'–§–ª–µ–º–∏–Ω–≥ –∑–∞–±—ã–ª –≤—ã–º—ã—Ç—å –ø–æ—Å—É–¥—É –∏ –æ—Ç–∫—Ä—ã–ª –ø–µ–Ω–∏—Ü–∏–ª–ª–∏–Ω.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'–ù–∞—à–ª–∏ –ü–ª—É—Ç–æ–Ω. –ò–º—è –ø—Ä–µ–¥–ª–æ–∂–∏–ª–∞ —à–∫–æ–ª—å–Ω–∏—Ü–∞.','Pluto was found. A schoolgirl suggested the name.'},{1937,'–û—Ç–∫—Ä—ã–ª–∏ –º–æ—Å—Ç –ó–æ–ª–æ—Ç—ã–µ –í–æ—Ä–æ—Ç–∞. –†–∞–±–æ—Ç–∞–≤—à–∏—Ö –Ω–∞ –Ω—ë–º —Å–ø–∞—Å–∞–ª–∞ —Å–µ—Ç–∫–∞.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'–í –í–µ–Ω–≥—Ä–∏–∏ –∑–∞–ø–∞—Ç–µ–Ω—Ç–æ–≤–∞–ª–∏ —à–∞—Ä–∏–∫–æ–≤—É—é —Ä—É—á–∫—É.','The ballpoint pen was patented in Hungary.'},{1947,'–ò–∑–æ–±—Ä–µ–ª–∏ —Ç—Ä–∞–Ω–∑–∏—Å—Ç–æ—Ä. –û–Ω –º–µ–Ω—å—à–µ —Å–ø–∏—á–∫–∏.','The transistor was invented. It is smaller than a match.'},{1953,'–õ—é–¥–∏ –ø–æ–¥–Ω—è–ª–∏—Å—å –Ω–∞ –≠–≤–µ—Ä–µ—Å—Ç –∏ –ø—Ä–æ—á–ª–∏, –∫–∞–∫ —Å–≤—ë—Ä–Ω—É—Ç–∞ –º–æ–ª–µ–∫—É–ª–∞ –∂–∏–∑–Ω–∏.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'–ü–µ—Ä–≤—ã–π —Å–ø—É—Ç–Ω–∏–∫ –ø–∏—â–∏—Ç –Ω–∞–¥ –≥–æ–ª–æ–≤–æ–π. –ï–≥–æ —Å–ª—ã—à–Ω–æ –ø–æ —Ä–∞–¥–∏–æ.','The first satellite beeps overhead. The radio picks it up.'},{1961,'–ì–∞–≥–∞—Ä–∏–Ω –æ–±–ª–µ—Ç–µ–ª –ó–µ–º–ª—é –∑–∞ 108 –º–∏–Ω—É—Ç.','Gagarin went round the Earth in 108 minutes.'},{1967,'–í –ö–µ–π–ø—Ç–∞—É–Ω–µ –≤–ø–µ—Ä–≤—ã–µ –ø–µ—Ä–µ—Å–∞–¥–∏–ª–∏ —Å–µ—Ä–¥—Ü–µ.','The first heart transplant was done in Cape Town.'},
{1969,'–ß–µ–ª–æ–≤–µ–∫ –Ω–∞—Å—Ç—É–ø–∏–ª –Ω–∞ –õ—É–Ω—É. –°–ª–µ–¥—ã –æ—Å—Ç–∞–Ω—É—Ç—Å—è –Ω–∞ –º–∏–ª–ª–∏–æ–Ω—ã –ª–µ—Ç.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'–ü–æ —Å–µ—Ç–∏ –æ—Ç–ø—Ä–∞–≤–∏–ª–∏ –ø–µ—Ä–≤–æ–µ —ç–ª–µ–∫—Ç—Ä–æ–Ω–Ω–æ–µ –ø–∏—Å—å–º–æ. –¢–µ–∫—Å—Ç –µ–≥–æ –∑–∞–±—ã–ª–∏.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'–°–¥–µ–ª–∞–ª–∏ –ø–µ—Ä–≤—ã–π –∑–≤–æ–Ω–æ–∫ —Å –º–æ–±–∏–ª—å–Ω–æ–≥–æ —Ç–µ–ª–µ—Ñ–æ–Ω–∞. –ü–æ–∑–≤–æ–Ω–∏–ª–∏ –∫–æ–Ω–∫—É—Ä–µ–Ω—Ç—É.','The first mobile phone call was made. It was to a rival.'},{1980,'–û—Å–ø—ã –Ω–∞ –ó–µ–º–ª–µ –±–æ–ª—å—à–µ –Ω–µ—Ç: –æ–±—ä—è–≤–∏–ª–∏ –≤—Ä–∞—á–∏ –≤—Å–µ–≥–æ –º–∏—Ä–∞.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'–ö–æ–º–µ—Ç–∞ –ì–∞–ª–ª–µ—è –≤–µ—Ä–Ω—É–ª–∞—Å—å, –∫–∞–∫ –æ–±–µ—â–∞–ª–∞.','Halley\'s comet came back as promised.'},{1989,'–°—Ç–µ–Ω–∞ –≤ –ë–µ—Ä–ª–∏–Ω–µ –ø–∞–ª–∞ –∑–∞ –æ–¥–Ω—É –Ω–æ—á—å.','The wall in Berlin fell in one night.'},{1990,'–ù–∞ –æ—Ä–±–∏—Ç—É –≤—ã–≤–µ–ª–∏ —Ç–µ–ª–µ—Å–∫–æ–ø ¬´–•–∞–±–±–ª¬ª. –û–Ω –±–ª–∏–∑–æ—Ä—É–∫, –µ–º—É —Å–¥–µ–ª–∞—é—Ç –æ—á–∫–∏.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'–û—Ç–∫—Ä—ã–ª–∏ –ø–µ—Ä–≤—ã–π —Å–∞–π—Ç. –ù–∞ –Ω—ë–º –Ω–∞–ø–∏—Å–∞–Ω–æ, —á—Ç–æ —Ç–∞–∫–æ–µ —Å–∞–π—Ç.','The first website opened. It explains what a website is.'},{1997,'–ö–æ–º–ø—å—é—Ç–µ—Ä –æ–±—ã–≥—Ä–∞–ª —á–µ–º–ø–∏–æ–Ω–∞ –º–∏—Ä–∞ –ø–æ —à–∞—Ö–º–∞—Ç–∞–º.','A computer beat the world chess champion.'},{2001,'–ù–∞—á–∞–ª–∞ —Ä–∞–±–æ—Ç—É —ç–Ω—Ü–∏–∫–ª–æ–ø–µ–¥–∏—è, –∫–æ—Ç–æ—Ä—É—é –ø–∏—à—É—Ç –≤—Å–µ.','An encyclopedia that everybody writes has started.'},
{2004,'–î–≤–∞ –º–∞—Ä—Å–æ—Ö–æ–¥–∞ —Ä–∞—Å—Å—á–∏—Ç–∞–Ω—ã –Ω–∞ –¥–µ–≤—è–Ω–æ—Å—Ç–æ –¥–Ω–µ–π. –û–¥–∏–Ω –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–µ—Ç —á–µ—Ç—ã—Ä–Ω–∞–¥—Ü–∞—Ç—å –ª–µ—Ç.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'–ù–∞—à–ª–∏ —á–∞—Å—Ç–∏—Ü—É, –∫–æ—Ç–æ—Ä—É—é –∏—Å–∫–∞–ª–∏ –ø–æ—á—Ç–∏ –ø–æ–ª–≤–µ–∫–∞.','A particle sought for almost half a century was found.'},
{2015,'–ì—Ä–∞–≤–∏—Ç–∞—Ü–∏–æ–Ω–Ω—ã–µ –≤–æ–ª–Ω—ã –≤–ø–µ—Ä–≤—ã–µ —É—Å–ª—ã—à–∞–ª–∏: –¥–≤–µ —á—ë—Ä–Ω—ã–µ –¥—ã—Ä—ã —Å—Ç–æ–ª–∫–Ω—É–ª–∏—Å—å –º–∏–ª–ª–∏–∞—Ä–¥ –ª–µ—Ç –Ω–∞–∑–∞–¥.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'–ü–æ–∫–∞–∑–∞–ª–∏ –ø–µ—Ä–≤—ã–π —Å–Ω–∏–º–æ–∫ —á—ë—Ä–Ω–æ–π –¥—ã—Ä—ã. –ü–æ—Ö–æ–∂–µ –Ω–∞ –±—É–±–ª–∏–∫.','The first picture of a black hole was shown. It looks like a bagel.'},
}local N={n=0}local e={}a.Facts=e
local function c2()local U,aV,a3,W={},nil,nil,0
for k,q in ipairs(m.Cities())do if not q.ghost then U[#U+1]=k;W=W+q.pop;if not aV or q.pop>m.Cities()[aV].pop then aV=k end;if not a3 or q.pop<m.Cities()[a3].pop then a3=k end end end
local function bE(k)return m.title(m.Cities()[k])end
local b=r(6)if b==1 then return c('˜iV√*VÂH^ Mos')..bE(aV)..', '..a.num(m.Cities()[aV].pop)..c(' .')end
if b==2 then return bE(a3)..c('sÕu ÎAS ')..a.num(m.Cities()[a3].pop)..c('…X,LAV=ıWﬂHBM.')end
if b==3 then local n=m.country(a.hero);local w=0;for A,k in ipairs(n.ids)do if a.Prison.has(k)then w=w+1 end end;return c('–¢ırAA“BI⁄s')..w..c('G˙◊*∆VSE[‹IıR¡∆ [.')end
if b==4 then return c('ˆA¡ﬂH»VÎ ')..a.num(W)..c('…XGÓRÍLD.')end
local f=U[r(#U)];local q=m.Cities()[f]if b==5 and q.now>0 then return bE(f)..c('B~ÀhA…s')..a.lower(m.product(q,1))..'.'end
local n=0;for A in pairs(a.Doom.hits())do n=n+1 end
return n>0 and c('ÒE’,CPÎd*ıdf^A“C÷s')..n..'.'or c('˜&+≈Ã]:BAP∆ÈOCA ÔO,Ú^Bfı—âKe.')
end
function e.take()N.n=N.n%#bj+1;return N.n%4==0 and c2()or E(bj[(N.n*17+(a.seed or 1))%#bj+1])end
function e.line()local j=K((a.elapsed or 0)/7);if N.w~=j or not N.s then N.w,N.s=j,e.take()end;return N.s end
local l={{{'¿'},{'˘Ê=Y¯^BMV=OBITs˚{n}¸ –òBi+,QPJ J .'},true,
{{'–†yMZFB]¡'},{mood=8,fame=1},{'˙p^»O.'}},{{'t+F^ $2'},{cash=-2,mood=4},{'tJAdJoÿG˙dCI.'}}},
{{'–ß '},{'–£E AJAÈ‘Ë Gˆ‡EQJ:«AGˆ ƒVZMs˚ˆPUo,RÈÛÌ'},nil,
{{'ˆ'},{mood=8,fame=2},{'–•MAPŸ~AAG˙ HËÈÛ.'}},{{'˙◊Œ'},{mood=2,stress=3},{'˙”œ@OhWY[ ‘O.'}}},
{{'–¶ '},{'t ~TjJ¯›JBX=G˙R◊ThjdXTLBH,QM« ⁄Jdÿ.'},nil,
{{'˝Œ AHƒıq $1'},{cash=-1,mood=12},{'˙QXÎ ‘√A^CzG¿zQU.'}},{{'–ò÷QK~'},{stress=-2},{'˜X ¡QK~A  ËBHEŸ.'}}},
{{'–ë'},{'ˆ M=VM,AdVM&:AÃEWrN,Qu ˚ÕudX ‘EÌ'},nil,{{'‰÷ﬂH»ÂH'},{mood=12,energy=-10,stress=-8},{'˜MM,A^ rÿ,DYSG–ëX ‘E.'}},{{'˝FQÁrNY'},function(i)if r(3)==1 then i.cash=i.cash+22;return c('–ñNML $22G–ò —â¡R= M&.')end;i.energy=z(0,i.energy-14);return c('–ßPBirJBj@ËU.')end}},
{{'˝^Qo'},{'˝ ¡^A“CuiLDV‘ÀGtNPÃ]+s˚˙B÷ƒOGˇ=À,«^’‹IFÌ'},nil,
{{'tPŒÏ'},{mood=7,stress=-6},{'–ßPÊDfı dJ”WH«‹IJ.'}},{{'˙IŒ ozIq $2'},{cash=-2,mood=3},{'˝ ¡^ ozI—Ñ◊.'}}},
{{'–õ'},{'‰CX—âÍÁƒdIG–ì~∆ÈsÎ] uGˆHEÈ:K@ h.'},nil,{{'–ë  $2'},function(i)if i.cash<2 then a.err=c('˘ $2.');return false end;i.cash=i.cash-2;local O=r(10);if O==1 then i.cash=i.cash+45;return c('Ó IJKeW$45G–ìQirJBRz‡U.')elseif O<5 then i.rations=(i.rations or 0)+3;return c('–ìuG˙B& rR[·LwjœU.')end;return c('¿HG–ìuQ·Ÿ.')end},{{'¿EHBirF'},{mood=5},{'ˆHEÈ I…XWYHœjË ICPÛ.'}}},
{{'˘T^NE—â'},{'ˆK@…yÚﬁÁH-H^NI@O E*ACHw^E÷G˙ÍL H V,L M”…FAP⁄.'},nil,
{{'t’÷ÁRŸ'},{mood=10,energy=-6},{'–¢DYS,ÚÁ~ —â¡RM~u.'}},{{'˜FLjŸF'},{energy=12,stress=-10},{'–£E ›ŸJuA H=*TN.'}}},
{{'–ßy^d⁄'},{'–ëe∆Vy›J +=¯FGÒE rBﬁ&FﬂH…yQ[Y.'},nil,{{'tIŒ S^B'},{energy=15},{'–õ…yp»h¯.'}},{{'tIŒ S^›ÿ'},{mood=12,stress=-6},{'ˆVJL ’E@JuGˇIBÕ~ıAWHDVX.'}}},
{{'–§—Ñ'},{'–§HI—Ñ›ÀQHF ’B…B¡:K ETSB¡&.'},nil,{{'ˆ'},{mood=9,fame=1},{'˝HÿÈ~JG‰R√Eos˚WMOhW¿¡Ì'}},{{'˙MZFh'},{stress=-1},{'ˆÂHAyQ◊JBG˙ “ “A.'}}},
{{'˛—ç*^ €&'},{'˜&+AK]V¡BPUMBAÂ∆G˛MBHÀW‘d,^ ~V⁄’.'},nil,
{{'˜ÂFLIF'},function(i)if r(12)<=i.stats[4]then i.mood=S((i.mood or 60)+12,0,100);return c('Ó IJ,DVEŸ ~ıG˜&+Q ƒÿALC÷¯.')end;i.mood=S((i.mood or 60)+5,0,100);return c('–úG˚¿+‘ÍoReı,Ce¯jOÌ')end},{{'tYŒC÷¯'},{mood=6},{'˜&+pﬁ&ﬂHp ‘.'}}},
{{'–ßi[^AZz'},{'˘*—âAƒﬁA…i[LjGˆŸ+BE zÛCP„H.'},nil,{{'˙⁄NABH^‘’'},{mood=5,fame=2},{'–¢jVOÃ zBECIÛ.'}},{{'¿E[F^ œ'},{cash=11,stress=2},{'–ò ÿRTƒ≈LDVHS@h.'}}},
{{'˜⁄∆…X'},{'˘ıAK]rBzJB⁄SMAA“ G–®M^AyG–ò oPK.'},'winter',{{'t’E@Fh'},{mood=10},{'˝AÂ⁄RQÕ,ÚKPh.'}},{{'teFh M·'},{mood=6,health=1},{'–ïS M oz.'}}},
{{'ˇ'},{'–êN,«√BOhG‰ÁœVËBBf,LDHDVS]+AWHpÔ[.'},'august',{{'ˇÔ[FKe'},function(i)local n=r(12);i.cash=i.cash+n;return c('–£EAB&EC*H^Xu ')..a.dollars(n)..'.'end},{{'ˇÔ[FQY'},{stress=-20,mood=8},{'˜XuBILwjI.'}}},
}for k,D in ipairs(l)do M.add({['fc_'..k]={thing=true,t=D[1],x=D[2],o={D[4],D[5]}}})end
local function a4(i)if not i.alive then return end
if a.noEvents or M.q[1]or not m.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(N.next or 20)or a.Trip and a.Trip.away()then return end
N.next=(a.elapsed or 0)+28+r(30)N.seen=N.seen or{}for A=1,8 do
local k=r(#l);local j=l[k][3];local X=a.current()if not N.seen[k]and(j~='winter'or(X==12 or X<=2)and a.heat(a.hero)<=2)and(j~='august'or X==8)then
local n=0;N.seen[k]=true;for A in pairs(N.seen)do n=n+1 end;if n>=#l-2 then N.seen={[k]=true}end
M.push('fc_'..k,{n=j==true and e.take()or nil});return
end
end
end
local function cN()if N.y==a.year then return end
if not N.y then N.y=a.year;return end
if a.current()<3 then return end
N.y=a.year
for A,o in ipairs(cF)do if o[1]==a.year then a.log(c('–ú'),c(o[2],o[3]));if a.Events then a.Events.news=c(o[2],o[3])end end end
end
y.reg('facts',{reset=function()N={n=0}end,week_end=a4,day_step=cN,extra=function()return N end,setExtra=function(v)N=v or{};N.n=N.n or 0 end})
end
do
local a=y.V
local K,G,z,B,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,ad=a.L,a.roll
local m,Z,aT,M,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week
local r=M.dice
local function E(L)return c(L[1],L[2])end
local function u()return a.elapsed or 0 end
local l
local function aA()return{own={},ipo={}}end
l=aA()local e={}a.Stock=e
function e.get()return l end
local cs={{'ˇ'},{'¿'},{'–¢'},{'–ë –õ'},{'˜'},{'–§'},{'˙'},{'˘'},{'–ì'},{'–ú'},{'–ê'},{'–†'}}
local bU={{''},{''},{''},{'—Ñ'},{''},{''},{''},{''}}local function b1(n)return'$'..K(n/100)..'.'..string.format('%02d',n%100)end
function e.name(f)
if f.k=='co'then return'¬´'..E(cs[f.b])..'¬ª'end
if f.k=='fx'then return E(bU[(f.c-1)%#bU+1])..' ¬∑ '..m.title(m.Countries()[f.c])end
return f.k=='bond'and c('Ò[Ne∆p¡')or f.k=='fund'and c('–§AS œM')or c('–¶—ÑE@ iO')
end
local function bY(f)if f.k=='co'then return m.product(m.Cities()[f.c],f.u)..', '..m.title(m.Cities()[f.c])end
return f.k=='fx'and c('ı')or f.k=='bond'and c('4%AÃW¯=Q÷DV‘À')or f.k=='fund'and c('⁄T‹ M’Sp][')or c('PÀh^…NTBX')
end
local function bx()if not l.a then
l.a={{k='bond',p=2500,v=2500,h={2500}}}local aF,n={},#m.Cities()for b=1,n do local w=(ad(b,901,n)+b*7)%n+1;local q=m.Cities()[w]if#l.a<11 and not aF[w]and not q.ghost and q.items and q.items[1]then
aF[w]=true;local L=800+ad(w,902,40)*100
l.a[#l.a+1]={k='co',c=w,u=1,b=#l.a,p=B(L*(70+ad(w,903,70))/100),v=L,h={}}end end
if#l.a>4 then l.a[4].x=u()+250+r(300)end
end
local function bz(k)for A,f in ipairs(l.a)do if f.k==k then return true end end end
local function af(k,w,L)l.a[#l.a+1]={k=k,c=w,p=L,v=L,h={}}end
if a.year>=1971 and not bz('fx')then for w=1,G(6,#m.Countries())do af('fx',w,40+ad(w,905,30)*12)end end
if a.year>=1976 and not bz('fund')then af('fund',nil,5000)end
if a.year>=2010 and not bz('coin')then af('coin',nil,900)end
end
function e.fee()local q=m.city(a.hero)
if a.year>=1998 then return 3 elseif q and not q.ghost and q.class>=3 then return 10 elseif a.year>=1905 and q and not q.ghost then return 25 end end
local cx={{'ﬁpM‹ —ÑX&'},{'=ÚŸıBe'},{'ÛNÚÿW¡”ÿJwR['},{'I~÷hBwÔ·'}}
local cr={{'^B~Õ'},{'ÍrHjL«R◊ r'},{'÷ıAPŸJ ¯JY'},{'I√ﬁR◊TJB&≈'}}
local function c9(i)bx()local b3=r(420)==1
local ai,aL=0,0
for A,f in ipairs(l.a)do
local bO=f.p
if f.k=='co'then
local q=m.Cities()[f.c];local aX=Z.econState(q).id
f.v=z(60,B(f.v*(10000+({boom=f.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aX]+r(131)-66)/10000))
if a.Doom and a.Doom.hits()[f.c]and u()-a.Doom.hits()[f.c].d<7 then f.v=B(f.v*0.5);f.p=B(f.p*0.6)end
if r(60)==1 then local bM=r(2)==1;f.v=B(f.v*(bM and 1.2 or 0.8));f.p=B(f.p*(bM and 1.1 or 0.88));l.news={d=u(),s=e.name(f)..': '..E((bM and cx or cr)[r(4)])}end
if f.x then f.p=B(f.p*1.008)+1
if u()>f.x then f.p,f.v,f.x,f.dead=4,60,nil,true;l.news={d=u(),s=e.name(f)..c(':p][«B—âN]@XG–ëJAE&L ÂM.')}end
else f.p=f.p+B((f.v-f.p)*0.05)end
f.p=z(4,B(f.p*(970+r(59))/1000));ai=ai+f.p;aL=aL+1
elseif f.k=='fx'then f.v=S(B(f.v*(995+r(9))/1000),10,4000);if r(220)==1 then f.v=B(f.v*0.6);l.news={d=u(),s=e.name(f)..c('sÿRƒJjM,ACU¯A‡E.')}end;f.p=z(5,f.p+B((f.v-f.p)*0.3)+r(5)-3)
elseif f.k=='coin'then f.p=S(B(f.p*(860+r(287))/1000),20,900000)end
if b3 and f.k~='bond'and f.k~='fx'then f.p=z(4,B(f.p*0.62))end
f.h[#f.h+1]=bO;if#f.h>24 then table.remove(f.h,1)end
end
for A,f in ipairs(l.a)do if f.k=='fund'and aL>0 then local X=ai/aL;if l.mean then f.p=z(50,B(f.p*S(X/l.mean,0.5,1.5)))end end end
l.mean=aL>0 and B(ai/aL)or nil
if b3 then l.news={d=u(),s=c('˙@^dËG–úPBﬁ&ı,BY*YBHÀ MI[.')}end
if l.news and l.news.d==u()and next(l.own)then a.log(c('–ë'),l.news.s)end
l.q=(l.q or 0)+1
if l.q>=13 then l.q=0;local V=0
for h,g in pairs(l.own)do local f=l.a[h];if f and g.n>0 then if f.k=='bond'then V=V+g.n*25 elseif f.k=='co'and not f.dead and not f.x then V=V+g.n*f.v*0.009 elseif f.k=='fund'then V=V+g.n*f.p*0.007 end end end
V=B(V/100);if V>0 then i.cash=i.cash+V;a.log(c('–ë'),c('˛eL›¯es')..a.dollars(V)..'.')end
end
end
function e.buy(h,c0)local f,i,av=l.a[h],a.person,e.fee()if not av then a.err=c('˙ı[w»zI«wN„Fh.');return false end
local ck=f.p*(1+av/1000)local g=l.own[h]or{n=0,b=0}local n=G(K(G(c0,i.cash)*100/ck),K(800000/f.p)-g.n)
if n<1 then a.err=c('˘V@&OKË^RŸ,LJBH*YA«›[.');return false end
return y.tx(function()local w=G(i.cash,math.ceil(n*ck/100));i.cash=i.cash-w;g.n=g.n+n;g.b=g.b+w;l.own[h]=g
a.err=c('˝: ')..n..c(' .  ')..a.dollars(w)..'.';aT.gainCraft(i,11,r(4)==1 and 1 or 0);return true
end)end
function e.sell(h,ci)local f,i,g,av=l.a[h],a.person,l.own[h],e.fee()if not av or not g or g.n<1 then a.err=c('¿E[FBy«*.');return false end
return y.tx(function()local n=ci and z(1,K(g.n*ci))or g.n;local V=K(n*f.p*(1-av/1000)/100);local bq=B(g.b*n/g.n)i.cash=i.cash+V;g.n=g.n-n;g.b=g.b-bq;if g.n<1 then l.own[h]=nil end
a.err=c('¿E[Tp ')..a.dollars(V)..(V>=bq and c(',È* ')or c(',  '))..a.dollars(math.abs(V-bq))..'.';return true
end)end
function e.look(h)local f,i=l.a[h],a.person
if m.S(a.hero)~=f.c then a.err=c('ˇ]AÃEV')..m.title(m.Cities()[f.c])..'.';return false end
if not ap.spend(120)then return false end
return y.tx(function()f.s=u();f.r=f.x and 0 or B(f.v*100/f.p);i.energy=z(0,i.energy-8);return true end)
end
function e.seen(f)if not f.s or u()-f.s>120 then return c('–ê¯A ÔORTWp]KƒSG˜—äÊÍoLQi+oB·.')end
if f.r==0 then return c('ÓAÕJ:BÎAE&, ÂMWZD·CNLBHEG˜&≈^+@∆^p√r.')end
return f.r>=115 and c('ÓAÕJs+Be,RPf ƒY,ABHX]BıhG–ê¯BHK“VZ][.')or f.r<=87 and c('ÓAÕJ:QX= ¯‘QpY,KrHBÚÛ HizG–ê¯CP¯ee.')
or c('ÓAÕJ:R∆p],R∆KG–¶=…N=.')end
function e.expose(h)local f,i=l.a[h],a.person
if not(f.x and f.s and u()-f.s<=120)then return false end
return y.tx(function()f.p,f.v,f.x,f.dead=4,60,nil,true;i.cash=i.cash+60;a.Politics.addFame(m.S(a.hero)or f.c,10);a.err=c('–ì   —Ñ—Ñ . ˆ $60   +10.');if a.Past then a.Past.add(c('Ó”~ﬁJp]WYHESDVXs')..e.name(f)..'.')end;return true end)
end
function e.worth(s)return z(0,a.Biz.liquidationValue(s))+z(0,B((l.avg and l.avg[s.id]or s.lastProfit or 0)*45))end
function e.issue(s,bi)local j=e.worth(s)if s.illegal then a.err=c('t*∆ ¯^dDVP.');return false end
if j<800 then a.err=c('–ëdP¡KX‹ $800GˆVO^ ')..a.dollars(j)..'.';return false end
local b=l.ipo[s.id]or{s=0,m=60}if b.s+bi>80 then a.err=c('–ë*V80%›[F«*.');return false end
return y.tx(function()local V=B(j*bi/100*0.92);a.person.cash=a.person.cash+V;b.s=b.s+bi;l.ipo[s.id]=b
a.err=c('Ó”¡hGˆ ')..a.dollars(V)..'.'a.log(c('–ë'),s.name..c(':›[T ¯ ')..b.s..'%.');if a.Past and b.s==bi then a.Past.add(s.name..c(' X^d.'),true)end;return true
end)end
function e.buyback(s)local b,i=l.ipo[s.id],a.person;local w=B(e.worth(s)*b.s/100*1.1)if i.cash<w then a.err=c('˘ ')..a.dollars(w)..'.';return false end
return y.tx(function()i.cash=i.cash-w;l.ipo[s.id]=nil;return true end)end
local c7=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cf)local s=a.Biz.firms[cf];local b=s and l.ipo[s.id];local j=b and a.Biz.liquidationValue(s)local _,V=c7(cf)if _ and b then a.person.cash=z(0,a.person.cash-B(j*b.s/100));l.ipo[s.id]=nil end
return _,V
end
local function cW(i,am)l.avg=l.avg or{}for k=#a.Biz.firms,1,-1 do local s=a.Biz.firms[k]l.avg[s.id]=B((l.avg[s.id]or s.lastProfit or 0)*0.85+(s.lastProfit or 0)*0.15)local b=l.ipo[s.id]if b then
local b5=B(z(0,s.lastProfit or 0)*b.s/100);local f=G(b5,z(0,s.cash));s.cash=s.cash-f;i.cash=z(0,i.cash-(b5-f))
b.m=S(b.m+((s.lastProfit or 0)>0 and 1 or-3),0,100)if b.s>50 and b.m<15 then
local C=s.name..c('s¯PBJAyBQ◊Gˆ ~÷JAwı.');a.Biz.closeAndSellFirm(k);a.log(c('–ë'),C);if am then am.stopReason=C end
elseif not a.noEvents and not M.q[1]and r(40)==1 and m.S(a.hero)then M.push('sx_meet',{f=s.id,n=s.name})end
end
end
end
local function a_(f,n)local b=l.ipo[f.f];if b then b.m=S(b.m+n,0,100)end end
M.add({sx_meet={t={'˜IUV¯⁄E'},x={'{n}G˜E…XW M’SQCF ¯LQKhFAEG¿PÛ:Q‡^BIUDOdPE’.'},o={
{{'t[FdPEq $10'},function(i,f)if i.cash<10 then a.err=c('˘ $10.');return false end;i.cash=i.cash-10;a_(f,12);return c('˙◊*∆AEBJ fT~T.')end},
{{'tMZF…N∆‹¡'},function(i,f)a_(f,r(2)==1 and 10 or-4);i.stress=G(100,i.stress+4);return c('–¶—Ñœ…&JAG˙=B&ƒM^~Rÿ^ ¯e.')end},
{{'t—âF XVSœ'},function(i,f)a_(f,16);i.stress=G(100,i.stress+10);return c('–êXÍE@JBHG–¢PA^’ Õ-HAFÃœ.')end}}},
sx_tip={t={'–®¡  '},x={'–úP^XOhs˚{n}G˘BI@o‹ÿ[G–¢*YpIAV=ıÌ'},o={{{'˝Œ^ $30'},function(i,f)bx();local b=l.a[f.i or 2];if i.cash<30 then a.err=c('˘ $30.');return false end;if r(100)<=45 then b.p=B(b.p*1.25)else b.p=B(b.p*0.8)end;i.cash=i.cash-30;local g=l.own[f.i or 2]or{n=0,b=0};local n=z(1,K(3000/b.p));g.n,g.b=g.n+n,g.b+30;l.own[f.i or 2]=g;return c('Ó ÿJG–úP HË:jAy.')end},
{{'t~S[+FLj÷'},{stress=-2},{'˝APR “&ﬂHjËAp.'}}}}})local function b2(f,v,o,j,t)local n=#f.h+1;local aC,aM=f.p,f.p
for A,b in ipairs(f.h)do aC,aM=G(aC,b),z(aM,b)end
if aM-aC<f.p*0.06 then aC,aM=aC-f.p*0.05,aM+f.p*0.05 end
local bf,bH
for k=1,n do local b=f.h[k]or f.p;local bn,bo=v+B((k-1)*j/z(1,n-1)),o+t-B((b-aC)*t/z(1,aM-aC));if bf then a.line(bf,bH,bn,bo);a.line(bf,bH+1,bn,bo+1)end;bf,bH=bn,bo end
end
local function cj(f)local g=f.h[z(1,#f.h-3)]or f.p;local n=B((f.p-g)*100/z(1,g));return(n>0 and'+'or'')..n..'%'end
local function cR(h)local f,i,av,g=l.a[h],a.person,e.fee(),l.own[h]a.header(e.name(f),bY(f))a.bold(16,82,b1(f.p),200,28);a.text(230,90,c(' ¯ ')..cj(f),230,18)a.box(14,124,452,130);b2(f,20,132,440,114)a.text(16,264,g and(c('–£  ')..g.n..c(' .  ')..a.dollars(K(g.n*f.p/100))..c('WZ~‡T ')..a.dollars(g.b))or c('–£Ay &≈DO'),448,18)
a.text(16,290,av and c('˝·»zI ')..av/10 ..'%'or c('–ëAd*ÃE[G˙ı[DVHS@F.'),448,17)local o=318
if f.k=='co'then o=a.wrap(e.seen(f),o,444,24,3)+6
a.btn(8,406,228,50,c('tirFp]q 2…'),function()e.look(h)end)if f.x and f.r==0 and f.s and u()-f.s<=120 then a.btn(244,406,228,50,c('–†yMZF ÔO'),function()e.expose(h)end)else a.btn(244,406,228,50,c('–ìV—çH^ Mo'),function()local w=m.cityHex(f.c);a.center,a.sel,a.layerKey=w,w,nil;a.screen='map'end)end
end
for k,X in ipairs({25,100,500})do a.btn(8+(k-1)*156,470,152,54,c('˘ ')..a.dollars(X),function()e.buy(h,X)end)end
a.btn(8,530,464,50,c('˝Œ^A¡s')..a.dollars(i.cash),function()a.confirm(c('ˆXŒA¡?'),c('–ïFLC~Œp Î*¡dO«‡,QM«›[Ío.'),function()e.buy(h,i.cash)end,c('˝'))end)
if g then a.btn(8,590,228,54,c('¿E[FQXŸ'),function()e.sell(h,0.5)end);a.btn(244,590,228,54,c('¿E[FA¡'),function()e.sell(h)end)end
a.bottom(function()l.i=nil end)end
local function aB()bx()if l.i and l.a[l.i]then return cR(l.i)end
a.header(c('–ë'),c('¯WZ,Aı&'))local ai=0;for h,g in pairs(l.own)do if l.a[h]then ai=ai+K(g.n*l.a[h].p/100)end end
a.bold(16,80,c('ˆd€BH ')..a.dollars(ai),448,20)
a.tabs({c('–¢'),c('–ú'),c('˜ ')})if a.filter==3 then
local f,R=a.pager(628,#a.Biz.firms,3);local o=204
if#a.Biz.firms==0 then a.wrap(c('˝[jAydOp]LJ»ÔWyF S iT›[F ıG˛eBIWZHÈ*ıÈ¡hKJFhWd*“QX∆‹[FRyT:j].'),220,444,26)end
for k=f,R do local s=a.Biz.firms[k];local b=l.ipo[s.id]a.card(8,o,464,130);a.bold(20,o+8,s.name,440,19)a.text(20,o+36,c('˛XBHÀ ')..a.dollars(e.worth(s))..(b and c(' ¬∑  ¯ ')..b.s..c('%q^NEUV')..b.m or''),440,17)
for p,C in ipairs({10,25,40})do a.btn(16+(p-1)*112,o+70,106,50,C..'%',function()a.confirm(c('¿E[F ¯s')..C..'%?',c('ˆ ')..a.dollars(B(e.worth(s)*C/100*0.92))..c('G–≠&…yFÈJdOj‘Œ ı MıDfı.'),function()e.issue(s,C)end,c('ÓNŒ'))end)end
if b then a.btn(352,o+70,112,50,c('ÓÿŒ'),function()a.confirm(c('ÓÿŒ ¯?'),a.dollars(B(e.worth(s)*b.s/100*1.1))..'.',function()e.buyback(s)end,c('ÓÿŒ'))end)end
o=o+138 end
a.bottom(a.back);return
end
local J={}for h,f in ipairs(l.a)do if a.filter==1 or l.own[h]then J[#J+1]=h end end
if#J==0 then a.wrap(c('–ë€QMDOG˜BY∆sS[Ne∆p¡.'),220,444,26)end
local f,R=a.pager(628,#J,6)
for k=f,R do local h=J[k];local b=l.a[h];local o=200+(k-f)*66
a.card(8,o,464,61,function()l.i=h end)a.bold(18,o+7,e.name(b),250,18);a.text(18,o+34,l.own[h]and c('  ')..l.own[h].n..' ¬∑ '..a.dollars(K(l.own[h].n*b.p/100))or bY(b),262,15)
b2(b,286,o+10,76,40);a.bold(374,o+8,b1(b.p),94,17);a.text(374,o+34,cj(b),90,16)end
if l.news and u()-l.news.d<14 then a.text(16,602,l.news.s,448,16)end
a.bottom(a.back)end
y.reg('stock',{reset=function()l=aA()end,week_end=function(i,am)
if not i.alive then return end
c9(i);cW(i,am)if next(l.own)and not a.noEvents and not M.q[1]and r(30)==1 and e.fee()and m.S(a.hero)then local h=1+r(G(9,#l.a-1));if l.a[h].k=='co'and not l.a[h].dead then M.push('sx_tip',{i=h,n=e.name(l.a[h])})end end
end,extra=function()return l end,setExtra=function(v)l=aA();for k,L in pairs(v)do l[k]=L end end,deal_cards=function(al)al[#al+1]={c('–ës¯WZ,Aı&'),function()l.i=nil;a.open('stock',1)end}end,
screens={stock=aB},})
end
do
local a=y.V
local G,z,S=y.math.min,y.math.max,y.math.clamp
local c,ad=a.L,a.roll
local m,Z,F,aK,M=a.World,a.Civic,a.Town,a.Works,a.Scene
local r=M.dice
local function E(L)return c(L[1],L[2])end
local function u()return a.elapsed or 0 end
local an={log={}}local e={}a.Alive=e
local bl={{'¿UÏBAZ~'},{'¿U«NTK]Uÿ'},{'–ëEÛAUdÊÏ'},{'¿UCP] I@ı'},
{'˛  '},{'¿  ˚–Å¸'},{'–ìIU∆ z'},{'¿U oWH ¡'}}function e.monument(n)return E(bl[(n-1)%#bl+1])end
local bV={flat={'TS@÷∆w'},bc={'-¯'},['13']={'TÛp]'},sq={''},['9']={''}}local a7={[13]={''},[19]={''},[20]={''}}
local function a1(d)local O=F.own[d];if not O then O={};F.own[d]=O end;return O end
local function az(d,bb)local aa=F.plan(d);local J={}for h=1,aa.n do if bb(aa[h],h)then J[#J+1]=h end end
if#J>0 then local h=J[r(#J)];return h,aa[h]end
end
local function bJ(d,C)table.insert(an.log,1,{c=d,d=u(),s=C});an.log[13]=nil
if d==m.S(a.hero)then a.log(c('–ì'),C)end
end
local function bt(d,h,P)local bD=P=='9'and r(#bl)or nil
a1(d)[h]={k='m',s=P,w=({['9']=6,sq=5,flat=14,bc=20})[P]or 16,ci=1,mn=bD}
return bD and e.monument(bD)or E(bV[P])end
local function b9(g)return g.t=='park'or g.t=='own'and g.o.k=='m'and not g.o.w and(g.o.s=='park'or g.o.s=='sq'or g.o.s=='9')or g.t=='obj'and g.k==9 and g.u>1 end
local function bp(g)return g.t=='free'or g.t=='ruin'or g.t=='field'or g.t=='wood'or g.t=='own'and g.o.k=='clear'end
local function cq(d)local w=m.Cities()[d].class
local U={'flat'}if w>=2 then U[2]='13'end
if w>=3 and a.year>=1925 then U[#U+1]='bc';U[#U+1]='bc'end
return U[r(#U)]end
function e.replace(d,h,P)local g=F.plan(d)[h]if not g or not b9(g)then return end
local bO=a.lower(F.nameOf(d,h))aK.drop(d,g);local C=bt(d,h,P)bJ(d,c('˜: ')..bO..c('G‰ﬂH»NVO ')..C..'.')F.touch();Z.refresh()end
local ak={}function ak.fix(d)
local h,g=az(d,function(g)return g.t=='house'and(g.c or 5)<=6 end);if not h then return end
a1(d)[h]={k='alt',tt='house',cc=G(10,(g.c or 5)+3)}return c('˜&œw‹ri÷E@JG–ñ*¯L—âB]R=.')
end
function ak.new(d)local h=az(d,bp);if h then return c('‰„JBEŒs')..bt(d,h,cq(d))..'.'end end
function ak.mon(d)local h=az(d,bp);if h then return c('–ëO‹œs')..bt(d,h,r(2)==1 and'9'or'sq')..'.'end end
function ak.open(d)for k,D in pairs(aK.gone[d]or{})do local n=tonumber(k:match('^(%d+):'))if D~='x'and a7[n]then aK.gone[d][k]=nil;return c('˜T@‹œs')..E(a7[n])..'.'end end
end
function ak.green(d)local h,g=az(d,b9);if not h then return end
local P=cq(d)if d==m.S(a.hero)and not a.noEvents and not M.q[1]and not(a.jailed and a.jailed())then M.push('al_green',{c=d,i=h,k=P,m=E(bV[P]),n=F.nameOf(d,h)});return end
e.replace(d,h,P)end
function ak.void(d)local h=az(d,function(g)return g.t=='house'and(g.c or 5)<=7 end);if not h then return end
a1(d)[h]={k='alt',tt='ruin'}return c('–ï—â¡RÍwRNGˆR=w≈,^Áœ*¯VYM.')end
function ak.worn(d)local h,g=az(d,function(g)return g.t=='house'and(g.c or 5)>=4 end);if not h then return end
a1(d)[h]={k='alt',tt='house',cc=z(1,(g.c or 5)-2)}end
function ak.shut(d)local h,g=az(d,function(g)return g.t=='obj'and g.open and a7[g.k]and g.u>1 end);if not h then return end
aK.gone[d]=aK.gone[d]or{};aK.gone[d][g.k..':'..g.u]=u()
return c('ˇ: ')..E(a7[g.k])..c('G˜HER◊h,QÈÛ.')end
function ak.lose(d)local h,g=az(d,function(g)return g.t=='own'and g.o.k=='m'and g.o.ci and not g.o.w and(g.o.s=='9'or g.o.s=='sq')end);if not h then return end
local C=a.lower(F.nameOf(d,h));a1(d)[h]={k='clear'}return c('ÙIJ^ Mes')..C..'.'end
local bR,bP={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,Y)
local q=m.Cities()[d]if not q or q.ghost then return end
local aX=Z.econState(q).id
local n=0;for A,g in pairs(F.own[d]or{})do if g.k=='alt'or g.ci then n=n+1 end end
local aw=aX=='boom'or aX=='stable'and r(3)>1 or aX=='stagnant'and r(4)==1
Y=Y or aw and bR[r(#bR)]or not aw and bP[r(#bP)]
if n>=16 and Y~='green'and Y~='lose'and Y~='open'then return end
if Y=='new'or Y=='mon'then
local aW,aa=0,F.plan(d);for h=1,aa.n do if bp(aa[h])then aW=aW+1 end end
if aW<5 then return end
end
local C=ak[Y](d)if C then bJ(d,C)end
F.touch();if Y=='shut'or Y=='open'then Z.refresh()end
return C
end
function e.news()local T=an.log[1];if T and u()-T.d<7 then return m.title(m.Cities()[T.c])..': '..T.s end end
function e.last(d)for A,T in ipairs(an.log)do if T.c==d then return T.s end end end
local function bI(f)e.replace(f.c,f.i,f.k)end
M.add({al_green={t={'˝≈^ I'},x={'{n}Gt IV‘ ıÍB ƒOYGˆÂHﬂHS ÕuA◊O {m}G˜&ƒM^BMBI@O,K J wÕF.'},o={
{{'˜IFQ'},function(i,f)i.energy=z(0,i.energy-16)if r(100)<=35+i.stats[5]*4+G(25,a.Politics.getFame(f.c)/3)then a.Politics.addFame(f.c,5);i.mood=G(100,(i.mood or 60)+10);bJ(f.c,c('˜Eÿ‹UJsÎoJ‹HJ e.'));return c('thKVH,B ƒOYG˝≈ PŸJ,BMÿQIJ.')end
bI(f);return c('tÈJ,QJLQNEJ.')end},{{'‰Fh^BEÿ'},function(i,f)bI(f);i.cash=i.cash+14;i.energy=z(0,i.energy-20);return c('˛@K”√W$14G˜&ƒQ◊JBjp√I.')end},
{{'¿E÷»i'},function(A,f)bI(f);return c('–ßPÊDfı «BiJAUFWH  EX.')end}}}})y.reg('alive',{reset=function()an={log={}}end,week_end=function(i)
if not i.alive then return end
local d,n=m.S(a.hero),#m.Cities()if d and r(3)==1 then e.change(d)end
for A=1,2 do local w=r(n);if w~=d then e.change(w)end end
end,extra=function()return an end,setExtra=function(v)an=v or{};an.log=an.log or{}end,})
end
do
local a=y.V
local K,G,z,B=y.math.fl,y.math.min,y.math.max,y.math.round
local c=a.L
local m,Z,F,ah=a.World,a.Civic,a.Town,a.Items
local function E(L)return c(L[1],L[2])end
local e={}a.Block=e
local aJ={{{'–ñ¡'},1,0.9,1,0,1},{{'–ú'},1.9,1.2,0.6,0.06,1},{{'–†'},1.6,1.1,0.85,0.12,2},{{'˝—Ñ, '},1.7,1.2,0.6,0.03,1},
{{'˙—Ñ'},1.5,0.9,1.1,0.07,2},{{'–ú'},1.6,1.1,0.4,0.08,1},{{'–ì¯'},1.2,0.8,1.1,0.1,2},{{'¿'},0,1,1,0,1},}e.USE=aJ
local a6=9
local function bN(x)return x==a6 and c('ˆ ')or E(aJ[x][1])end
local bk={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aE(x)return{x,x,x}end
local function cl(d)return(ah.weeklyRoomRent(m.Cities()[d])or 6)/5 end
function e.fit(d,x)return(m.Cities()[d].class or 1)>=aJ[x][6]end
function e.grid(d,h)
local g=F.own[d]and F.own[d][h]if not g or g.w then return nil end
if not g.g then
if g.k=='rent'then g.g={aE(1),aE(1),aE(1)}elseif g.k=='home'then local t=a.Works.homeAt(d,h);local n=t and a.Home.shape and#a.Home.shape(t)or 1;g.g={};for s=1,z(1,G(5,n))do g.g[s]=aE(a6)end
else return nil end
end
return g.g,g
end
function e.made(g)local x=bk[g.k:sub(3)]or 1
g.k='block';g.g={aE(x)}g.g[2]=aE(x==2 and 1 or x==4 and 1 or x==6 and 5 or x)if x==5 or x==7 then g.g[3]=aE(x)end
end
function e.name(g)if g.k~='block'then return c('ˇ: ')..a.lower(bN(bk[g.k:sub(3)]or 1))end
local n,br={},8
for A,O in ipairs(g.g)do for A,x in ipairs(O)do x=math.abs(x);n[x]=(n[x]or 0)+1;if x~=8 and n[x]>(n[br]or 0)then br=x end end end
return c('ˆV[Us')..a.lower(bN(br))end
function e.income(d,g)local n,ai,ch,q={},0,false,m.Cities()[d]
for A,O in ipairs(g.g)do for A,x in ipairs(O)do if x>0 then n[x]=(n[x]or 0)+1;if x==6 then ch=true end end end end
for s,O in ipairs(g.g)do for A,x in ipairs(O)do
local D=aJ[x]if D and e.fit(d,x)then ai=ai+D[2]*(s==1 and D[3]or D[4])*(1+G(8,n[x]-1)*D[5])*((ch and(x==1 or x==7))and 0.75 or 1)end
end end
local bC=0;for A,b in pairs(F.own[d]or{})do if b.g and not b.w then bC=bC+1 end end
return B(ai*cl(d)*(Z.econState(q).mult or 1)/(1+z(0,bC-1)*0.12))end
function e.week(i,am)local W=0
for d,aO in pairs(F.own)do for A,g in pairs(aO)do if g.g and not g.w then
W=W+e.income(d,g)for A,O in ipairs(g.g)do for k,x in ipairs(O)do if x<0 then O[k]=-x end end end
end end end
W=B(W-z(0,W-250)*0.4);i.cash=i.cash+W
if am and W>0 then am.earned=(am.earned or 0)+W end
end
function e.fitCost(d,x)return z(4,B(cl(d)*(x==8 and 3 or 15)*z(1,aJ[x][2])))end
function e.set(d,h,s,k,x,W)local I,g=e.grid(d,h)if not I or not I[s]then return false end
if not e.fit(d,x)then a.err=c('˛ﬂHSÃEBJY».');return false end
if x==6 and s>1 then a.err=c('˜&≈B& H*Y^CP]ﬂ&Ë.');return false end
local n,aZ=0,0
for b,O in ipairs(I)do for p,v in ipairs(O)do local ce=b==s and(W or p==k);if ce and math.abs(v)~=x then n=n+1 end;if v==a6 and not ce then aZ=aZ+1 end end end
if n==0 then return false end
if g.k=='home'and aZ==0 then a.err=c('˙ŸÏ=R◊oB:   Î¡o.');return false end
local ac=n*e.fitCost(d,x)if a.person.cash<ac then a.err=c('˘ ')..a.dollars(ac)..'.';return false end
return y.tx(function()a.person.cash=a.person.cash-ac
for p=1,3 do if W or p==k then if math.abs(I[s][p])~=x then I[s][p]=-x end end end
g.c=(g.c or 0)+B(ac/2);F.touch();return true
end)end
function e.floorCost(d,I)return B((ah.homePrice(m.Cities()[d])or 400)*(0.2+#I*0.03))end
function e.maxFloors(d)return G(5,2+(m.Cities()[d].class or 1))end
function e.addFloor(d,h)
local I,g=e.grid(d,h);local i=a.person
if#I>=e.maxFloors(d)then a.err=c('ÓVÕuBEŒDVIrı.');return false end
local ac=e.floorCost(d,I)if i.cash<ac then a.err=c('˘ ')..a.dollars(ac)..'.';return false end
return y.tx(function()i.cash=i.cash-ac;I[#I+1]={-8,-8,-8};g.c=(g.c or 0)+B(ac*0.6);F.touch();return true end)end
function e.takeCost(d)return B((ah.homePrice(m.Cities()[d])or 400)*0.3)end
function e.take(d,h)local g,i=F.own[d][h],a.person
if g.k~='lot'or g.b~='house'and g.b~='bld'then return false end
local ac=e.takeCost(d)if i.cash<ac then a.err=c('˘ ')..a.dollars(ac)..'.';return false end
return y.tx(function()i.cash=i.cash-ac
local I={};for s=1,G(e.maxFloors(d),g.b=='bld'and 3 or 2)do I[s]={-8,-8,-8}end
F.own[d][h]={k='block',g=I,c=(g.c or 0)+ac};F.touch();e.open(d,h);return true
end)end
function e.has(d)for A,g in pairs(F.own[d]or{})do if g.g and g.k~='home'and not g.w then return true end end return false end
function e.open(d,h)e.at={d,h};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function cK(v,o,j,t,x,dg)a.box(v,o,j,t)local f=math.abs(x)if x<0 then for b=1,5 do a.line(v+b*22,o+t,v+b*22+18,o)end;a.cut(v+6,o+t/2-13,j-12,26)elseif f==1 or f==7 or f==a6 then for b=0,2 do a.box(v+16+b*42,o+6,22,15);a.line(v+27+b*42,o+6,v+27+b*42,o+21)end
elseif f==5 then a.box(v+8,o+5,j-16,16);for b=1,7 do a.line(v+8+b*16,o+5,v+8+b*16,o+21)end
elseif f==6 then for b=0,3 do a.line(v+10+b*32,o+21,v+10+b*32,o+6);a.line(v+10+b*32,o+6,v+42+b*32,o+21)end
elseif f<8 then for b=0,7 do if b%2==0 then a.ink(v+8+b*16,o+5,16,8)else a.box(v+8+b*16,o+5,17,8)end end;a.line(v+8,o+21,v+j-8,o+21)end
a.text(v+3,o+t-25,bN(f),j-6,16,true)end
local function aB()local d,h=e.at and e.at[1],e.at and e.at[2]local I,g=nil,nil
if d then I,g=e.grid(d,h)end
if not I then a.screen='town';return end
e.f=G(e.f or 1,#I)a.header(g.k=='home'and c('˜]wQﬂ&')or g.k=='rent'and c('˛‘∆w')or e.name(g),m.title(m.Cities()[d])..c('qpDfı ')..a.dollars(e.income(d,g)))
local t=58;local bL=96+(5-#I)*t/2
a.ink(16,bL-8,448,5)for s=#I,1,-1 do local o=bL+(#I-s)*t
for k=1,3 do local v=20+(k-1)*147
cK(v,o,146,t,I[s][k],s==1)if e.f==s and(e.all or e.k==k)then a.box(v+2,o+2,142,t-4);a.box(v+3,o+3,140,t-6)end
a.hit(v,o,146,t,function()if e.f==s and e.k==k then e.all=not e.all end;e.f,e.k=s,k end,c('–≠ ')..s)
end
end
a.ink(6,bL+#I*t,468,4)a.text(16,398,(e.all and c('–≠ ')..e.f or c('–≠ ')..e.f..c('WY=& ')..e.k)..c('GtHT^÷:Auﬂ&LJÏ=&.'),448,16)for x=1,8 do local v,o=8+(x-1)%2*236,424+K((x-1)/2)*50
a.btn(v,o,228,45,E(aJ[x][1])..' ¬∑ '..a.dollars(e.fitCost(d,x)*(e.all and 3 or 1)),function()e.set(d,h,e.f,e.k,x,e.all)end)end
a.btn(8,628,464,50,#I>=e.maxFloors(d)and c('Ó“DVIrı')or c('‰NEŒﬂ&q ')..a.dollars(e.floorCost(d,I)),function()e.addFloor(d,h)end)
a.bottom(function()a.screen='town'end)end
local bT={{'home',{'˛  '}},{'rent',{'˛‘∆w'}},{'g:shop',{'–úÔ,BP Î*¡'}},{'g:rest',{'–†ÂHIAK@ﬂ&'}},{'g:cafe',{'˝—ÑLJCM'}},
{'g:office',{'˙—ÑTV[U'}},{'g:work',{'–úNPMBÏHE'}},{'g:hotel',{'–ì¯'}}}function e.label(P)for A,D in ipairs(bT)do if D[1]==P then return a.lower(E(D[2]))end end return P end
function e.price(d,P)local j=ah.homePrice(m.Cities()[d])or 400;return B(j*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[P]or 1.35))end
function e.raise(d,h)e.at={d,h};a.screen='raise'end
local function cT()local d,h=e.at and e.at[1],e.at and e.at[2]
local g=d and F.own[d]and F.own[d][h]if not g or g.k~='lot'then a.screen='town';return end
a.header(c('–ßHQNEŒ'),c('HA¡ iTCPNEŒQﬂ&'))for b,D in ipairs(bT)do local bb=D[1]:sub(1,2)~='g:'or e.fit(d,bk[D[1]:sub(3)])
a.btn(8,76+(b-1)*60,464,54,E(D[2])..(bb and c('qRYX ')..a.dollars(a.Works.usual(d,a.Works.plan(d,h,'build',D[1],'me')))or c('qÃE»')),function()if not bb then a.err=c('˛ﬂHSÃEBJY».');return end
local _,X=F.canBuild(d,h,D[1]);if _ then a.Works.tender(a.Works.plan(d,h,'build',D[1],'me'))else a.err=X end end)end
a.btn(8,562,464,54,c('ˇ]LJ ~M:B]¡KX Õu'),function()e.want={d,h};a.open('business',2)end)
a.wrap(c('ˇ]”N¡ ¯·^BfUj„NM.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
y.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(i,am)if i.alive then e.week(i,am)end end,screens={block=aB,raise=cT}})
end
do
local a=y.V
local K,G,z,B,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,ad=a.L,a.roll
local m,Z,F,M,ap,ao,cu,a5=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local r=M.dice
local function E(L)return c(L[1],L[2])end
local function u()return a.elapsed or 0 end
local e={}a.Owner=e
local function aA()return{o={},j={},v={},gone={}}end
local l=aA()function e.get()return l end
local cD={{'∆sıÀ ¯—Ñœ'},{'s—çHw SK['},{'’œ:BO ıÕ'},{'E≈:dÀh oT'}}
local cz={{'ˇ'},{'˜¡'},{'–ò'},{'–ú'},{'–ì'},{'–¢'},{'˜'},{'–ú'}}local cv={{'ˆ'},{'–õ'},{'–¢'},{'–ê'},{'¿'},{'–†'},{'ˇ'},{'–ì—Ñ'}}
local function bG(d,cm,I)local t=ad(d*97+cm,951+I,960)local bw=t%5<2
local dc=Z.mayor({originId=t}):match('%S+$')or''local aj=E((bw and cv or cz)[t%8+1])..' '..a.Family.surname(dc,bw)return{cid=d,name=aj,trust=ao.findTrust(d,aj),role='',fem=bw,age=30+t%41,slot=6+cm%50,tr=t%6+1,tm=K(t/8)%4+1,craftId=9}
end
local function cX(g,h)return g.t=='obj'and g.k..':'..g.u or'h'..h end
local function c1(g)return g.t=='hall'or g.t=='obj'and(g.k>=5 and g.k<=8 or g.k==14)end
local function df(d,h,g)if g.t=='own'then return(g.o.k=='m'or g.o.k=='clear')and not g.o.w and'm'or nil end
if g.t=='obj'then return Z.private(g.k)and'p'or'm'end
if g.t=='hall'or g.t=='park'then return'm'end
if g.t=='house'or g.t=='bank'or g.t=='club'or g.t=='church'then return'p'end
if g.t=='free'then return ad(d*31+h,955,2)==1 and'm'or'p'end
if F.LAND[g.t]then return ad(d*31+h,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return z(0,(l.v[d]or 0)-u())end
function e.gone(aj)return z(0,(l.gone[aj]or 0)-u())end
function e.bury(aj)l.gone[aj]=u()+7 end
local bS={bank={'ÍrHdM'},club={' '},church={'=Ho*'},field={'‘RSE’'},wood={' —â'},ruin={'=fU”@J'},free={'‘j„NM'},house={'‘w€'}}
function e.mayor(d)local q=m.Cities()[d]if not q or q.ghost or a.Politics.mayorCid==d then return nil end
local T=a.Power.epoch(d);local P=d..':mayor';local C=l.o[P]or{}local b=bG(d,4000,T)local aj=Z.mayor(q,true)b.name,b.fem,b.trust,b.craftId,b.slot=aj,false,ao.findTrust(d,aj),16,61
b.key,b.s,b.town,b.gone=P,C,true,e.vacant(d)b.role,b.place,b.trait=c('—çÃE['),c('–†'),a.Power.known(d)==nil and c('P¡ J,«NT')or a.Power.known(d)and c('¡')or c(' ¡')
return b
end
function e.of(d,h)local g=F.plan(d)[h];local j=g and df(d,h,g)if not j or m.Cities()[d].ghost then return nil end
local b
if j=='m'then
b=e.mayor(d);if not b then return nil end
local P=d..':t'..h;b.deal=l.o[P]or{};b.dealKey=P
else
local P=d..':'..cX(g,h);local C=l.o[P]or{}
b=bG(d,g.t=='obj'and g.k*40+g.u or 2000+h,C.g or 0)b.key,b.s,b.deal,b.dealKey,b.gone=P,C,C,P,z(0,(C.v or 0)-u())b.role=bS[g.t]and E(bS[g.t])or c('~Õz¯s')..a.lower(Z.placeName(g.k))b.place,b.trait=c('–£ '),E(cD[b.tm]);if g.t~='obj'then b.craftId=ad(d+h,952,8)end
end
b.i,b.o,b.never=h,g,c1(g)return b
end
local function aY(b)l.o[b.key]=b.s;if b.dealKey then l.o[b.dealKey]=b.deal end;return b.s end
local cH=a.Market.homes
function e.notice(d)local ay,aQ,aa={},{},F.plan(d)for k,t in ipairs(cH(d))do
local C=ad(d*7+t.tp,953+K(u()/28),aa.n)for p=0,aa.n-1 do local h=(C+p*5-1)%aa.n+1;if not aQ[h]and aa[h].t=='house'and not(F.own[d]or{})[h]then aQ[h]=t;t.at=h;break end end
end
for h=1,aa.n do local g=aa[h];if g.t=='obj'and Z.private(g.k)and ad(d*19+h,954+K(u()/56),5)==1 then aQ[h]=true;ay[#ay+1]=h end end
return aQ,ay
end
function a.Market.homes(d)local ay={}for A,t in pairs(e.notice(d))do if t~=true then ay[#ay+1]=t end end
table.sort(ay,function(f,R)return f.price<R.price or f.price==R.price and f.tp<R.tp end)return ay
end
function e.ad(b)return b.o and not b.never and(b.o.t=='free'or b.o.t=='own'and b.o.o.k=='clear'or e.notice(b.cid)[b.i]~=nil)or false end
function e.sells(b)return b.o~=nil and b.gone==0 and(b.deal.a~=nil or e.ad(b))end
function e.worth(b)local g,d,h=b.o,b.cid,b.i
local t=e.notice(d)[h]if type(t)=='table'then return t.price end
if g.t=='obj'then return a.Power.buyPrice(d,h)end
local n=F.landPrice(d,h)
if n then return z(10,B(n*(g.t=='house'and 1.6 or 1)))end
local cY=(a.Items.homePrice(m.Cities()[d])or 400)*(h<=36 and 1.25 or 1)return z(10,B(cY*(g.t=='bank'and 3 or g.t=='club'and 1.6 or g.t=='church'and 1.4 or g.t=='own'and(g.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function e.price(b)return b.deal.a or e.worth(b)end
function e.least(b)local k=e.ad(b)and 1 or b.town and 1.5 or({1.35,1.8,1.1,1.15})[b.tm]k=k*(1-(a.Odds.s(5)-5)*0.03)*(1-S(a.Odds.fame(b.cid),-60,60)/600)*(1-ao.findTrust(b.cid,b.name)/450)*(1-(b.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return z(3,B(e.worth(b)*k*(({0.55,0.3})[b.deal.f or 0]or 1)))end
local function cG(b,n)aY(b);b.deal.a=n;b.s.no=nil end
local function bg(b,bv)if b.key then aY(b).no=u()+bv end end
local function a2(b)if(b.gone or 0)>0 then a.err=c('ˇÕuQMDYSG˘Û…XÈfO…PÊK⁄s')..b.gone..'.';return true end
if(b.s.no or 0)>u()then a.err=c('˛Ppœ&GtEVPÊK⁄s')..b.s.no-u()..'.';return true end
if b.never then e.line=b.o.t=='hall'and c('˚Ù? –ê  ÕBÕFd? ‰AZz? ˆZ HË«›[¡hÌ')or c('˚–≠HDVSELDVG–≠HÃ[N]WRTD‡S«›[¡WH*Y POÌ');return true end
end
function e.bid(b,n)if a2(b)then return false end
if a.person.cash<n then a.err=c('–£AyDO &≈Ke.');return false end
if not ap.spend(20)then return false end
return y.tx(function()local aN=e.least(b);local O=n/aN
if O>=1 then
cG(b,n);a.Odds.xp(8);e.line=O>=1.6 and c('–†M›Ÿ~u”“W‡ wS]+JG˚˜~eG˜SG˜y¸G˝OhWiTdXK“z.')
or b.town and c('˚˜ODVO›÷G–ØL ÂFBO¸G¿E[¡p ')..a.dollars(n)..'.'or c('˛SVi„U,A’G˚–õTG¿E[p ')..a.dollars(n)..c('¬ª.')
return true
end
b.deal.t=(b.deal.t or 0)+1;aY(b)local bc=(a.Odds.s(5)>=7 and 4 or 3)-b.deal.t
if O<0.4 then bc=bc-1;b.deal.t=b.deal.t+1 end
e.line=O<0.4 and c('–ìE≈BG˚ˇﬂH ›[A ƒÿ‹KPG˙ŸÌ')or O<0.75 and c('˚–úXGÓ HOuLJ ’E@Ou?¸')or c('–†MQŸ~uÁCPLR◊T~uG˚t÷G–ï—â¡«TSÌ')
if bc<=0 then b.deal.t=0;bg(b,10);e.line=e.line..c(' ÙS]RYe^KhFK⁄.')else e.line=e.line..c(' –úT^@F —â¡”s')..bc..'.'end
return true
end)end
function e.coaxOdds(b)return a.Odds.talk(b.cid,({35,18,55,45})[b.tm]-(b.town and 5 or 0),ao.findTrust(b.cid,b.name))end
function e.coax(b)if a2(b)then return false end
if b.deal.day==u()then a.err=c('˜SjVS@+@JGˇI.');return false end
if(b.deal.m or 0)>=45 then a.err=c('–£NFd*“«ÿ[G‰oB.');return false end
if not ap.spend(60)then return false end
return y.tx(function()b.deal.day=u();aY(b)if a.Odds.hit(e.coaxOdds(b))then b.deal.m=G(45,(b.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);e.line=b.town and c('˚ÒELCI[De ‘WYHœ»O¡K]¸G–¢P^ ¯eQi»‡.')or c('˚ˇ=OW»⁄RT LCI[ ËX¸G–¢PB~ÀhL^»eKe.')
else e.line=({c('˚˝I]Ã]+oG–ØCiBWMwEOÌ'),c('˚ˇÕuKfjP,Ro¯ EÍhW R[ıG˘OÌ'),c('˚¿ENoG–ØÁﬂ÷Bo=ÈÛd*“W‡Á ıÌ'),c('˚–ú⁄^’QH@FhB»i¸G–ú€BMZ~DO.')})[b.tm];if r(4)==1 then bg(b,5)end end
return true
end)end
local function bu(b,aj,cU,bv,w)a.Politics.addFame(b.cid,-3)if a.Odds.hit((a.Odds.caught(b.cid,w)))then cu.openCase(b.cid,aj,cU,bv,4);return true end
end
local function ca(b,n)local C=a.Street.get();local U=m.Cities()[b.cid].country;C.heat[U]=S((C.heat[U]or 0)+n,0,100)end
function e.pressOdds(b,aq)return a.Odds.scare(b.cid,22+(aq==2 and 25 or 0)+({0,-18,5,30})[b.tm]-(b.town and 12 or 0))end
function e.press(b,aq)local ar=a.Street.get()if a2(b)then return false end
if aq==2 and#ar.gang==0 then a.err=c('t~F«YS:djAyDO.');return false end
if(b.deal.f or 0)>=aq then a.err=c('ˇÕuAyjV√hG‰oB.');return false end
if not ap.spend(60)then return false end
return y.tx(function()ca(b,aq*6+(b.town and 10 or 0));ao.bond(b,-40)
if a.Odds.hit((e.pressOdds(b,aq)))then b.deal.a=nil;b.deal.f=aq;aY(b);a.Odds.xp(5);ar.rep=G(100,ar.rep+1);a.Politics.addFame(b.cid,-2)e.line=aq==2 and c('–£E^Áœ*¯VzJ ¯OL ≈G˚–ØA¡QU€ıG‰oA ¯eÌ')or c('–ìOB~@JwSWƒ≈KEJG˚–•EG‰oA ¯eÌ')
else bg(b,30);local ba=bu(b,c('–£EL iÔo*N]'),60,12+aq*6,26+(b.town and 15 or 0))e.line=a.Odds.fame(b.cid)>=25 and c('˚Ó? ˛AyAhjJ¯ =O, Ï“BU€OBÁœG–òÍowiÌ')or b.tm==2 and c('˜BeBJ ƒ¡LQEJQH+F E‡.')or c('˚ˆ¸G˛Ppœ~uWZ« —â¡Ÿ oz—Ñ.')
if ba then e.line=e.line..c(' –ë .')end end
return true
end)end
function e.kill(b,Y)local ar,i=a.Street.get(),a.person
if(b.gone or 0)>0 then return a2(b)and false end
if i.energy<30 then a.err=c('˘OB^ &YKX.');return false end
if not ap.spend(180)then return false end
return y.tx(function()i.energy=i.energy-26;ca(b,b.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(b.town and 68 or 80)))then i.health=z(4,i.health-30);e.line=c('ˆw«BJGÓjJ…PÊRT,LDVPÊ‹œH.');bg(b,60);bu(b,c('tÿ“U'),120,50,45);return true end
ar.kills=ar.kills+1;ar.rep=G(100,ar.rep+8);ar.ghost=u()+8+r(20)i.stress=S(i.stress+35,0,100);i.mood=S((i.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[b.name]=true end;e.bury(b.name)for k=#a5.contacts,1,-1 do if a5.contacts[k].name==b.name and a5.contacts[k].cid==b.cid then table.remove(a5.contacts,k)end end
local ba=bu(b,c('–£'),200,100,b.town and 42 or 30)a.Politics.addFame(b.cid,ba and-35 or-8)if Y=='j'then local p=l.j[b.cid]or{};l.j[b.cid]={g=(p.g or 0)+1,r=-30,v=u()+7}elseif b.town then a.Power.unseat(b.cid);l.v[b.cid]=u()+7;for k in pairs(l.o)do if k:find('^'..b.cid..':t')or k==b.key then l.o[k]=nil end end
else l.o[b.key]={g=(b.s.g or 0)+1,v=u()+7}end
if a.Past then a.Past.add(b.name..c(':BPF,RÏHE  =OV√*“A.'),true)end
a.log(c('–ì'),c('˜PFAÃEÕs')..b.name..'.')
e.line=(Y=='j'and c('–ìO ~BCHÏXYG–ßPÊDfıÈfOKƒS =JN,LR…&.')or b.town and c('–§~ÈNJ,RNLI»iG–ßPÊDfıA”VOÚÛ»—ç.')or c('‰Q‘E=dAuÁ@&G–ßPÊDfıÈfO^fU,RAyDV=OGtM.'))..(ba and c(' ˆyAÕJG–ëOB.')or'')
return true
end)end
function e.buy(b,bh)local i,n,d=a.person,e.price(b),b.cid
if i.cash<n then a.err=c('˘V@&O ')..a.dollars(n-i.cash)..'.';return false end
return y.tx(function()local _
if bh then _=a.Biz.acquireExisting(d,b.o.k,b.o.u,n)else i.cash=i.cash-n;_=a.Power.take(d,b.i,n)end
if not _ then return false end
if b.town then local A,de=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(de or 0)+n;if b.o.t~='free'and b.o.t~='own'and not F.LAND[b.o.t]then a.Politics.addFame(d,-6)end end
l.o[b.dealKey]=nil;a.Town.touch();F.settle(d)
a.log(c('¿'),b.name..c(':›[TAp ')..a.dollars(n)..'.');a.screen='town';return true
end)end
function e.go(d,h)e.at,e.line,e.sum={d,h},nil,nil;a.screen='owner'end
local cy={{'˚˙FQÿo*? ˜ÍouG˜ﬁ&FdÕAÌ'},{'˚–ïJ ^¡›[ÎWHwB[UG–ïJ^¡…WH INoÌ'},{'˚ˇ‘ÍoG˙HETWYMÌ'},{'˚Ó‹ÏS? ˘‹ÏS? –≠H —â¡BI⁄Ì'}}
local function b0(J)for k,R in ipairs(J)do if R then a.btn(8+(k-1)%2*236,420+K((k-1)/2)*62,228,56,R[1],R[2])end end end
local function bA(b,db,dd)a.header(b.name,db)a.card(8,72,116,132);a.Face.who(11,79,1.1,b,b.s and b.s.f and 2 or nil)a.bold(136,80,b.age..c(' '),330,19);a.text(136,108,b.trait,330,17)
a.text(136,134,c('˛ ')..(b.r or ao.findTrust(b.cid,b.name))..c('  100'),330,17)a.wrap(e.line or dd,220,444,26,5)end
local function cg(b,Y)return function()a.confirm(c('t÷^jN]?'),b.name..c('GtJ¯dOLMFWÚıÈB∆.'),function()e.kill(b,Y)end,c('–ò'))end end
local function cd(b)local f,R=a.Odds.guess(e.worth(b),b.cid*41+b.i)return f and c('t-@“WÂHBHÀ ')..a.dollars(f)..c('‚Äì')..a.dollars(R)..'.'or c('˘yH—â ¯e DV=Os€X…&J.')
end
local function b4()local b=e.at and e.of(e.at[1],e.at[2])if not b or m.S(a.hero)~=b.cid then a.screen=m.S(a.hero)and'town'or'map';return end
return b
end
local function aB()local b=b4();if not b then return end
local Y=F.nameOf(b.cid,b.i)if b.gone>0 then
a.header(Y,b.role)a.wrap(e.line or(b.town and c('˝O»—çICN,^BHV„BC¡YG˘Û»—çANÀAwTF…PÊK⁄s')or c('˜&Upœ,^KPATG˘yfUÈfO…PÊK⁄s'))..b.gone..'.',90,444,28)
a.btn(8,560,464,68,c('ˆPŸFhÁC~Ÿ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bA(b,b.role..' ¬∑ '..Y,b.town and c('˚–£yH? –£ÃE[A¡ iTQEŒGˆJ],CueTLJBÏPHÌ')or E(cy[b.tm]))
local bZ,au=e.ad(b),b.deal.a
a.bold(16,340,au and c('˛S]+Ju:›[¡Ap ')..a.dollars(au)or bZ and c('¿E[¡hQR—äzUıs')..a.dollars(e.price(b))or b.deal.f and c('‰ÔL ¡A ¯e')or(b.deal.m or 0)>0 and c('ÒHBF› ¯e')or c('˙—äzU«K@,ÚBEŒ iT'),448,19)
a.text(16,394,a.Odds.fameWord(b.cid)..c(':jS]œ ')..e.coaxOdds(b)..c('L 100WEZ ')..e.pressOdds(b,1),448,16)local bh=b.o.t=='obj'and(b.o.k==13 or b.o.k==19)and b.o.open
local J={}local function af(f,R,by)J[#J+1]={c(f,R),by}end
if au or bZ then
if bh then af('–ö—É–ø–∏—Ç—å –∏ –≤–µ—Å—Ç–∏ –¥–µ–ª–æ','Buy and run it',function()e.buy(b,bh)end);af('–ö—É–ø–∏—Ç—å —Ç–æ–ª—å–∫–æ —Å—Ç–µ–Ω—ã','Buy the walls only',function()e.buy(b)end)else af('–ö—É–ø–∏—Ç—å –∑–∞ —ç—Ç—É —Ü–µ–Ω—É','Buy at this price',function()e.buy(b)end)end
end
if not au then af('–ù–∞–∑–≤–∞—Ç—å —Å–≤–æ—é —Ü–µ–Ω—É','Name your price',function()e.sum,e.line=e.sum or z(5,K(G(a.person.cash,(a.Odds.guess(e.worth(b),b.cid*41+b.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not au then af('–£–≥–æ–≤–æ—Ä–∏—Ç—å —É—Å—Ç—É–ø–∏—Ç—å ¬∑ 1 —á','Talk the price down ¬∑ 1 h',function()e.coax(b)end)end
af('–ü—Ä–æ—Å—Ç–æ –ø–æ–≥–æ–≤–æ—Ä–∏—Ç—å','Just talk',function()ao.openTalk(b)end)if b.town and not au then af('–î–∞—Ç—å –≤–∑—è—Ç–∫—É –º—ç—Ä—É','Bribe the mayor',function()if not a2(b)then a.Power.go({k='plot',i=b.i})end end)end
if not au and#J<7 then af('–£–≥—Ä–æ–∂–∞—Ç—å, —á—Ç–æ–±—ã –ø—Ä–æ–¥–∞–ª','Threaten: sell it to me',function()e.press(b,1)end)end
if not au and#J<7 then af('–ü—Ä–∏—Å–ª–∞—Ç—å –±–∞–Ω–¥—É','Send the gang',function()e.press(b,2)end)end
a.wrap(cd(b),362,444,17,1)J[#J+1]={c('–£...'),cg(b)}
b0(J)a.bottom(function()a.screen='town'end)end
local function cQ()local b=b4();if not b then return end
if b.gone>0 or b.deal.a then a.screen='owner';return end
local i=a.person
bA(b,c('tÿMs')..F.nameOf(b.cid,b.i),c('˜Y*Y ÃHÛp~ŒpﬂH»ÂH? ˜JY»eMB€RÀ,QV¡‹M”S]pYÀh.'))
a.wrap(cd(b),332,444,22,2)e.sum=S(e.sum or 50,1,z(1,i.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(e.sum),448,30,true)local k=i.cash>=15000 and 100 or i.cash>=1500 and 10 or 1
for p=0,2 do local n=k*10^p//1
n=K(n)a.btn(8+p*156,452,152,56,'+'..n,function()e.sum=e.sum+n end)
a.btn(8+p*156,512,152,56,'-'..n,function()e.sum=z(1,e.sum-n)end)end
a.text(16,574,c('–£  ')..a.dollars(i.cash),448,17,true)a.btn(8,600,464,68,c('¿fXŒ ')..a.dollars(e.sum)..c('pﬂH»ÂH'),function()if e.bid(b,e.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function cP()local d=m.S(a.hero);local q=d and m.Cities()[d]if not q or q.ghost then a.screen='map';return end
a.header(c('˙—ä'),m.title(q)..c('q^C~VH ËBi'))
local J,aa={},F.plan(d)local aQ,cI=e.notice(d)for h,t in pairs(aQ)do if t~=true then J[#J+1]={h,E(t.h[1]),a.dollars(t.price)}end end
for A,h in ipairs(cI)do local b=e.of(d,h);J[#J+1]={h,F.nameOf(d,h),b and a.dollars(e.price(b))or''}end
for h=1,aa.n do if aa[h].t=='free'then local b=e.of(d,h);J[#J+1]={h,c('–£yHQBEÿ'),a.dollars(b and e.price(b)or F.landPrice(d,h)or 0)}end end
table.sort(J,function(f,R)return f[1]<R[1]end)if#J==0 then a.wrap(c('˜SDHD‡S«›[¡GtS]+oB ‘@·^C~VSE[.'),90,444,26)end
local f,R=a.pager(628,#J,9)for k=f,R do local T=J[k];local o=76+(k-f)*60
a.card(8,o,464,55,function()F.show(d,T[1])end);a.bold(20,o+7,T[2],330,18);a.text(20,o+31,c(',  ')..K((T[1]-1)/36)+1,300,15);a.bold(356,o+16,T[3],106,19)end
a.bottom(a.back)end
function e.reporter(d)local q=m.Cities()[d]if not q or q.ghost or q.class<2 then return nil end
local p=l.j[d]or{g=0,r=0}if(p.v or 0)>u()then return nil end
local b=bG(d,3000,p.g or 0);b.s,b.j,b.craftId,b.slot={},p,15,60
b.r=S(50+K(p.r/2),0,100);b.honest=b.tm==2 or b.tm==3
b.role,b.place,b.trait=c(''),c('–†¯'),b.honest and c('OWHAÀ')or c('OWHpM')return b
end
local cC={{'˚{n}s‡XWYHœAPŸ ¸'},{'˚ÒEKPÀh^ &≈WM {n}¸'},{'˚{n}ÏÀÃLWMOh,^A¸'},{'˚–òPıB {n}:R z,BNLQSÕ¸'}}
local ct={{'˚˙ÿ[KeW{n}?¸'},{'˚{n}L e^p√r¸'},{'˚˜AE,^ÏHœV{n}«‹OÀ¸'},{'˚ˆ‡I {n}«Q’E@hBCUY¸'}}
local function aU(d,p,aw)local i=a.person
local C=E((aw and cC or ct)[r(4)]):gsub('{n}',i.name)a.Politics.addFame(d,aw and 4 or-4)if not aw then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local t=a.Street.get().heat;local U=m.Cities()[d].country;t[U]=G(100,(t[U]or 0)+8)end
end
for A,t in ipairs(a.Serv.list())do if t.c==d then t.r=S(t.r+(aw and 4 or-4),5,100)end end
a.log(c('–ì'),C..(aw and c('. –ò +4.')or c('G–òNTF -4.')))l.last={d=u(),s=C}return C
end
local function cS()
local d,i=m.S(a.hero),a.person;local b=d and e.reporter(d)if not b then a.screen=d and'place'or'map';return end
local p=b.j
local function c6()l.j[d]=p end
bA(b,c('=JNÃEY ÔO'),p.r>=25 and c('˚–êWE i ƒ+≈! –ßÃﬁ,Ú]N HËÌ')or p.r<=-25 and c('˚Ó? ˜·ÈJ? t’ÍoWAdXTÌ')or c('˚˜Íou^BHÿ ÔOG˘O,^A‡IııÌ'))
a.text(16,364,(p.hush or 0)>u()and c('–úÀLRAy«CO.')or(p.paid or 0)>u()and c('˝e:CO ‘E“.')or p.r>=25 and c('¿ORAyB oX.')or p.r<=-25 and c('˝OQAy.')or c('¿+€+@Oh.'),448,18)
a.text(16,390,c('˜&F»eOLNTF,w‘LLPÂQJ¯.'),448,15)local function a8(c_,by)return function()if p.day==u()then a.err=c('‰BS”S]E @À.');return end;if ap.spend(c_)then y.tx(function()p.day=u();by();c6();return true end)end end end
local aP=25+m.Cities()[d].class*20
b0({{c('ÓŒ…ıq 1…'),a8(60,function()local n=5+r(5);p.r=G(100,p.r+n);e.line=c('Ò]+JRpG–†y◊JuQ÷Kƒ·.')end)},
{c('tS]+F'),function()ao.openTalk(b)end},{c('˛ ı'),function()if u()-(p.int or-99)<30 then a.err=c('–òPıKı”A»h¯.');return end;a8(90,function()p.int=u();e.line=c('ˇI Os')..aU(d,p,p.r>-25)end)()end},
{c('tÿŒq ')..a.dollars(aP),function()if i.cash<aP then a.err=c('˘V@&OKe.');return end;a8(60,function()if b.honest then p.r=z(-100,p.r-35);e.line=c('˝PB—ÑHI—ÑE@JLAPŸJG')..aU(d,p,false)else i.cash=i.cash-aP;p.paid=u()+120;p.r=z(p.r,20);e.line=c('˝P ¡A —âB ƒYh·G–Ø—âpœhB.')end end)()end},
{c('ˇ'),a8(60,function()if a.Odds.hit((a.Odds.scare(d,20+(b.tm==4 and 30 or 0))))then p.hush=u()+180;p.r=G(p.r,-20);e.line=c('˝XMQS[dORQSÕ.')else p.r=z(-100,p.r-40);e.line=c('–£E^„&JG˜RYAA“ —Ñ·J,^ETG')..aU(d,p,false)end end)},
{c('–£...'),function()l.j[d]=p;cg(b,'j')()end}})a.bottom(a.back)end
local function a4(i)for k,C in pairs(l.o)do if not C.g and not C.a and not C.f and not C.m and(C.no or 0)<u()then l.o[k]=nil end end
for k,D in pairs(l.gone)do if D<u()-1 then l.gone[k]=nil end end
for k,D in pairs(l.v)do if D<=u()then l.v[k]=nil;if k==m.S(a.hero)then a.log(c('–ú—ç'),c('ˆ”“ÚÛ»—çs')..Z.mayor(m.Cities()[k])..'.')end end end
local d=m.S(a.hero);local b=d and i.alive and e.reporter(d)
if not b then return end
local p=b.j
if ao.findTrust(d,b.name)>=55 and p.r<25 then p.r=25;l.j[d]=p end
if a.Street.get().rep>=25 and r(3)==1 then p.r=z(-100,p.r-3);l.j[d]=p end
if p.r~=0 and(p.hush or 0)<u()and r(6)==1 then
if(p.paid or 0)>u()or p.r>=25 then aU(d,p,true)elseif p.r<=-25 then aU(d,p,false)end end
end
function e.news()if l.last and u()-l.last.d<7 then return c('–ì: ')..l.last.s end end
y.reg('owner',{reset=function()l=aA();e.at,e.sum,e.line=nil,nil,nil end,week_end=a4,extra=function()return l end,setExtra=function(v)l=aA();for k,L in pairs(v or{})do l[k]=L end end,
deal_cards=function(al)local d=m.S(a.hero);local q=d and m.Cities()[d];if not q or q.ghost then return end
al[#al+1]={c('˙—äzU:w€,K~W'),a.go('ads')}local b=e.reporter(d);if b then al[#al+1]={c('–ñ=JNs')..b.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=aB,bid=cQ,ads=cP,press_man=cS},})
end
