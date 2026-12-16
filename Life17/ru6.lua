local x=L17
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d,a4=a.L,a.roll
local s,aS,aq,F=a.World,a.Civic,a.Know,a.Hero
local p={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cD=6
local function D(e)p.rng=(p.rng*16807+11)%100003
return 1+M(p.rng/7)%e
end
local function L(o)return o and d(o[1],o[2])or''end
local function co(cY)local y,K,j=a.future(cY or 0);return j*12+K end
local cG={{''},{'Ñ„'},{''},{''},{''},{'ö'},{'ö'},{''},{''},{''},{''},{''}}
local function a1(e)return L(cG[(e-1)%12+1])..' '..M((e-1)/12)end
local b4={{'Ğ£fUARU'},{'Ğ“ '},{'÷]ÌTCW]'},{'ø '},{'şEË JG'},{'ÀIñh'}}
local function cr()return L(b4[a4((s.C(a.hero)or 1)*13,5,#b4)])end
local cQ={{{'{l}L {k}CP IUù'},{'ıé {n}KÜjNQ Çã íéFĞ£òÚCGEËC] ÇãLC] .'}},
{{'stS]P GSy'},{'{l}L {k}CUJOJË^ NTL ]FĞœURÖOóJ ÇÈLBë*JOÑ„J.'}},
{{'ĞœRiÔE[ {a}ŞÖ'},{'÷EJ {n} QVf qXJK@:ABN×îUùPMXJr é.'}},{{'ß]ÜU^ ö'},{'{k}:A[iY,î {n}KëfPØJrdj=UùF÷IöPÒLO.'}},
{{'Ğ­hùANÎYr'},{'Ğ£ÁËLÔE[ {a}LMJKqU IV^J {n}êWùLPTSŞÍ=UM.'}},{{'ÀëÁÄëÔÖ'},{'Ğ›ÁàùOYrAÔEZ{a}LCYAÔEZ{b}FĞ“]&,CNğÁOïÿQeA YÚ.'},1910,1960},
{{'Ğ tWtPI'},{'{l}wÊNOSi+öCIVDZëDhöF÷*&ÈÆAND GDKÇS.'},1922,1950},
{{'Ğ¢yôAòÚæ'},{'{l}:^BNOMAÔEZ{a}èJñC]éC=é,OMéLdMé.'},1950,1970},{{'÷U^ÔW]'},{'Ğ¯Õö GÕAÒJ^ÔE[é {a}L {b}FĞRETİod=ÍDZ]UH îö.'},1957,1985},
{{'ĞœËCà*ödRqZöÒ'},{'õêGZSE[ {a}OØôJêöNFĞ‘íNPÌ+ S,î G=~tP[.'},1965,1999},
{{'ĞœAPTCQ'},{'{l}OöåQ ~æLNQFÀNBrÅiãUÈOEJŞïUHiEÈ.'},1995,2100},
{{'Ğ£Eód q~Ú'},{'{k}ñIQ yFĞ“] ûTÛ=TüVŞæqHáGÉO@Y.'}},{{'ßÒTC*ECT'},{'Ğ£dëíOJ WÕV~GE {n}A~FßKZyópÅdæöå.'}},
{{'Ğ‘fùLÄë {a}'},{'{k}:^CëÆ~TFĞ–oJŞÖJ ~OîyLACOPNh.'}},{{'Ğ›MR]İëT'},{'õIàÔE[ {a} yåòÍ=A]ZRqFĞÊM&İeÆCÕHğÁCI.'}},
{{'só^CY['},{'Ğ“E {b}:CSqW {n} EC NHöFĞ›öÒÉçJ,CGEÉÜê*Lò.'}},{{'Ğ—'},{'{l}:^ {n}jÎC*W ÊTFÀQÔE[ {a}İJK@LPÒJr.'}},
{{'ø@ äy+tEí'},{'Ğ˜fN Î JUöACGEÎÔE[ {b}Fúÿöp {n} QVIÌàCïöe.'},1900,1975},}local cN={{{'ĞœURiÁAŞØÕ'},{'{l}:èàT^@J ÚEFĞ—ÚE ÇÜùjURIAÒYAeBWÿ.'}},
{{'ÀYfC&tiI'},{'ú[J^W^P+FÀ&J {n}OI]VCp~ONJ.'}},{{'ĞœÑÔE[ {a}PÿQ Ñ„*'},{'{m}PÿQ S {n}-ÔOFĞ¢ÇiäèçJ,AOMDQ.'}},
{{'ÀENMA×Í'},{'Ğ“E {a}:AòÜDZ@*QKfL {n}C=F{m}Ô]&VGC=^e.'}},{{'Ğ¨~OåKf'},{'{l}:^iãUÈÉÒJJAEZÌ=ÍFĞ£oİe ÿÁLj.'}},
{{'÷P yË ù+'},{'úU Ó Áö ùf,KÇC]ÌÎöFÀM&ÔE[ {a} ÓÉHe.'}},{{'ìÌÖdÆ[TR'},{'Ğ“E {b}:Oh GVGÄUtEF÷NUPÿÄUH Át=Í.'}},
{{'Ğ–fÿËAñQ'},{'Ğ“E {a}:ANZ{n}ñQUùFßBN] ZX[U^JİdöQdU.'},1900,1965},
{{'ø@ Ñ„ÛOJù'},{'{l}:BSôùA]ZÌ=ÍFĞ–JÈÔE[ {b}t]=Ë:C*WCTL[yM.'}},{{'÷IÿöÄTU~'},{'şáGSñ[êoQL {n}ŞÒWFúÒiäİeOÅÿU~.'}},
{{'Ã~P ÏÜ'},{'Ğ“E {a}:OyKeÏAãIÆ=BHFĞ¥ qQÇQ ÁG.'}},{{'÷hPfJrOYé'},{'{l}L {k}CT@×S@&@öFsiäCIJ {n}BÏA È,CÁDãË.'}},
{{'Ğ‘L-XdU'},{'Ğ“E {b}wùfOJA]FßEèÁjHeA×VùfANÎJ.'}},{{'ÀUdLïU'},{'Ğ“E {a}OØôdE]SğUMFĞ§PVqoêéÄë {n}jeù.'}},
}local aU={{{'ıÁLIC*EG'},{'şëOÔEÚ {a}w~Á^Id=ZSWVãPñNUMFĞ–WOMDQ.'}},{{'Ğ§u^dÜL^X'},{'Ğ“E {a}OÅWÒ^ {n}ÄuFĞœRN qQBYpò.'}},
{{'Ğ Cê=ù'},{'Ğ ^ÁA ÿPÇå=TZ~=ùFĞ–+i+YC]ÁVÖÕBhGo×S].'}},{{'À&IPMXeCGEä'},{'Ğ“E {b}:dY Ñ„IBíYİÓ {n}Dh=F÷GEjÁL ÓAİRÜ.'}},
{{'Ğ¢@d=ZÊy'},{'õJ^ ÛÕAÔE {a},ÆtçJ:AÆOJJr .'}},{{'şBNhôÎJîö'},{'Ğ“E {b}wÓiÎ^PTiJù,İÎe^KÇSF÷hjåLiöe.'}},
{{'síKOMXU'},{'÷ÔE[ {a}ÉBÏùFú+^@YAI,CöL {n}Æ&JËCW.'}},{{'÷ÛKJ+C@'},{'Ğ“J {n}KÜFĞ–ULÔE[ {b}OU G=~BN.'}},
{{'úU^Oy'},{'ÀRAÒ {n}PÜV~GÖCGJ^jRFĞ¢I@ *è*,Pùpà.'}},{{'ÀrÅ WñE Q'},{'Ğ“E {a}:O*=AÇàè+UA öôFĞqİoBë[HŞQwûşü.'}},
{{'Ğ£IJæÖ=ù'},{'Ğ“E {b}wÓÉÍiEp íGLiFĞ˜ÿæÖ=ùP ÁCf.'}},{{'ıOåQ óW@'},{'Ğœ=UùÔE[ {a}pYê*A *FÃjeù {n}KöjÍLDPTSP[U.'}},
{{'÷PCÅC*E oy'},{'ş]C*&~ÔE[ {b}èöCOÔADhöF÷uPÌpCGK@ùH.'}},{{'ş  '},{'Ğ¨Á {n}jÎFÀEÑ„PÑŠUğÁAQEVÊMñI ÍAdÕ.'}},
{{'÷ÑŠC^C'},{'Ğ–o=ÔE[ {a}CIôep {n}ÄuFõGECŞ[ÁKE.'}},{{'Ğ“]ÿêWÒù'},{'ıWÒùŞçå^AE {n}KÜ,OMLÆSÆÉÎJj=àMCAhE.'}},
{{'õANÎêÍÁ'},{'õpCMXTwû÷TC*WV*PUtüFĞ¥ EÎ.'}},{{'Ğ¥W=U^d~Ü'},{'Ğ“E {b}wS^àJr SŞÖ@HFÀEW {n}êQ.'},1955,2100},
{{'Ğ“E~:jeùBëf'},{'Ğ—ÁñQöÆC&HC^å=R],DZIHAtLtHC.'}},{{'Ğ“E~woZSR'},{'õÅ+tEí,AÅËKfFĞ•JÆèÁD GDKÇSVWor×Í.'}},
}local bx={cQ,{},cN,aU}local aR={{{'øË ÇÈ×ÇÙ Ñ„SCj~FÀY*CI.'},{'sÅw2ÄV14CV$5'},120,14,{cash=5}},{{'ÀEY ÖóñMFú@Qe^êuFßhÍ^I[.'},{'Ğ˜MHw3ÄV10C'},180,10,{cash=4,stress=-4},{'÷MCÛAu^YFĞ¥MBYMYLñ@YKf.'},{'÷ÕÆ^JVXGPÌJArÔE.'}},
{{'Ğ£o=^BfLÿQV~×MXHİjUÕFşE,CÄ.'},{'sHw2ÄV6C'},120,6,{craft={6,4},satiety=4}},{{'ú[ Áö hpjÈ qÅF÷*ÇM,BNá*.'},{'ßÇÙw2ÄV12C'},120,12,{satiety=25,trust=2}},
{{'Ğ›öo=È ÊLÿQKë]FĞ =dCW.'},{'÷IHKë]w3ÄV8C'},180,8,{stress=-14,trust=3}},{{'Ğ [ùDfÄWçBëHC =ùFsNAf.'},{'ÀëHw3ÄV8CV$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀE[öÄÚ-]ŞğdyÜFsÏDZ+.'},{'ıÙp $2'},30,0,{cash=-2,health=4},{'õÕòiÄC ]Á,îC*W yã.'},{'ú+A[FÀE[ùiäDQ.'}},
{{'Ğ˜ÿBÁIA ÈFÀhÿC[e.'},{'÷IHw2ÄV3C'},120,3,{stress=-10,trust=2}},}local function bG(n)local bc
for y,w in ipairs(aq.contacts)do if(not n or w.cid==n)and(not bc or(w.trust or 0)>(bc.trust or 0))then bc=w end end
return bc
end
local bv={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function bA(b,G,n)local P={}local function aj(m)P[#P+1]=m end
if not G then return''end
if G.cash then
local C=A(-(b.cash or 0),G.cash);b.cash=b.cash+C
if C~=0 then aj((C>0 and'+$'or'-$')..math.abs(C))end
end
for y,e in ipairs(bv)do
local c=e[1]if G[c]then
local W=b[c]or 0
local aa=c=='health'and F.healthCap(b)or 100
b[c]=G[c]>0 and A(W,S(aa,W+G[c]))or S(W,A((c=='health'or c=='satiety')and 15 or 0,W+G[c]))
local C=V(b[c]-W)if C~=0 then aj(d(e[2],e[3])..(C>0 and' +'or' ')..C)end
end
end
if G.rations then b.rations=(b.rations or 0)+G.rations;aj(d('Á +')..G.rations)end
if G.meds then b.meds=(b.meds or 0)+G.meds;aj(d(' +')..G.meds)end
if G.craft then F.gainCraft(b,G.craft[1],G.craft[2]);aj(F.craftName(G.craft[1])..' +'..G.craft[2])end
if G.trust then
local w=bG(n)if w then w.trust=J((w.trust or 0)+G.trust,0,100);aj(w.name..d(':tNZ')..(G.trust>0 and'+'or'')..G.trust)end
end
return#P>0 and' ('..table.concat(P,', ')..')'or''end
local function be()local E=s.city(a.hero)return co(E and(E.class>=3 and 0 or E.class==2 and-1 or-4)or-4)end
local function bI(e)for y,T in ipairs(p.issues)do if T.n==e then return T end end end
local function bM(bV,e,dr)local at=s.Cities()for r=0,30 do
local B=a4(bV+r*7,e,#at)if not at[B].ghost and B~=dr then return B end
end
return s.S(a.hero)or 1
end
local function bS(aQ,e,cW,P)local dv,O=bx[aQ],{}local j=M((e-1)/12)for r,i in ipairs(dv)do if j>=(i[3]or 0)and j<=(i[4]or 9999)then O[#O+1]=r end end
for ag=1,cW do
local r=O[(a4(aQ*91,17,#O)+e*3+ag*1)%#O+1]local i=bM(e*11+aQ*5+ag,3)P[#P+1]={aQ,'T',r,i,bM(e*13+aQ*7+ag,9,i),1+a4(e*5+ag,aQ,8)}end
end
local function cc(e)local n=s.S(a.hero)or 1
local i={}local ap=a.Events
local aF=0
if ap then
for y,aG in ipairs(ap.list)do
if aF<2 then i[#i+1]={1,'E',aG.k,aG.cid or 0,aG.co or 0,aG.left};aF=aF+1 end
end
local al=p.plan
if al and al.day>(a.elapsed or 0)and aF<2 then i[#i+1]={1,'F',al.k,al.cid};aF=aF+1 end
end
bS(1,e,3-aF,i)local ax=a.Politics
local au=3
if ax then
if ax.mayorCid>0 then i[#i+1]={3,'H',1,ax.mayorCid,V(ax.approval[ax.mayorCid]or 55)};au=au-1
elseif ax.getFame(n)>=40 then i[#i+1]={3,'H',2,n,ax.getFame(n)};au=au-1
else i[#i+1]={3,'M',n,V(ax.approval[n]or(s.Cities()[n].support)or 56)};au=au-1 end
end
bS(3,e,au,i)bS(4,e,2,i)return i
end
local function cS(i,n,bf)local cw=d('')local cn=a.Jobs and a.Jobs.findRegionalLeads(n,nil)or{}for r=1,S(5,#cn)do
local aA=cn[r]i[#i+1]={2,'J',aA.cid,aA.sample.title,aA.sample.weeklyPay,aA.count,aA.distKm}
aq.record(aA.cid,'jobs',aA.sample.title..' $'..aA.sample.weeklyPay..d('/'),cw,true,bf)end
local dh,di=s.xy(a.hero)local bB,bC
for az,E in ipairs(s.Cities())do
if not E.ghost and aS.econState(E).id=='decline'then
local B,j=s.xy(E.cells[1]);local C=math.abs(B-dh)+math.abs(j-di)
if not bC or C<bC then bB,bC=az,C end
end
end
if bB then i[#i+1]={2,'D',bB}end
local b_=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if b_[1]then aq.record(b_[1].cid,'edu',d('úÖiUNoQ ($')..b_[1].crs.fee..')',cw,true,bf)end
end
function p.buy()local n,E,b=s.S(a.hero),s.city(a.hero),a.person
if not n or not E or E.ghost then return false,d('Ğ—ÒrDQ ÈM.')end
local e=be()if bI(e)then p.view=e;return true end
if b.cash<1 then return false,d('ø $1.')end
return x.tx(function()b.cash=b.cash-1
local T={n=e,a=cc(e),ad=(a4(7,3,#aR)+e)%#aR+1,c=n}cS(T.a,n,a.elapsed or 0)p.issues[#p.issues+1]=T
table.sort(p.issues,function(B,j)return B.n<j.n end)while#p.issues>cD do table.remove(p.issues,1)end
p.view=e
return true
end)end
local function bb(l)local at=s.Cities()local function aB(az)return at[az]and s.title(at[az])or'?'end
local function bK(az)return s.title(s.Countries()[az])end
local Y=l[2]if Y=='T'then
local T=bx[l[1]][l[3]]if not T then return'?',''end
local bp=at[l[4]]local bk=bp and bp.country or 1
local bQ=at[l[5]]and at[l[5]].country or bk
if bQ==bk and#s.Countries()>1 then bQ=bk%#s.Countries()+1 end
local dx={a=aB(l[4]),b=aB(l[5]),m=bp and aS.mayor(bp)or'?',n=tostring(l[6]),l=bK(bk),k=bK(bQ)}
local function ci(o)return(L(o):gsub('{(%a)}',dx))end
return ci(T[1]),ci(T[2])elseif Y=='E'or Y=='F'then
local c=a.Events.KINDS[l[3]]if not c then return'?',''end
local cy=(l[4]or 0)>0 and aB(l[4])or(l[5]or 0)>0 and bK(l[5])or'?'if Y=='E'then return L(c.t)..' Â· '..cy,L(c.e)..d(' ÀEJeDh=w')..l[6]..'.',(l[4]or 0)>0 and l[4]or nil end
return d('Ğ–: ')..L(c.t)..' Â· '..cy,d('ßÄWç^jRZNf:^ÁeAdJóDhJF')..L(c.e),l[4]elseif Y=='J'then
return aB(l[3])..' Â· $'..l[5]..d('/'),l[4]..d('FõSAMw')..l[6]..d(',   ~')..l[7]..d(' .'),l[3]
elseif Y=='D'then
return aB(l[3])..d(' NQ×Ì'),d('Ğ¦CGVóW@ZqXJ^ÄQNHFÃ×ÌG [ ÍDZH.')elseif Y=='M'then
local E=at[l[3]]local m=l[4]return d('ĞœÑ: ')..(E and aS.mayor(E)or'?'),aB(l[3])..d(':t]=ËèNT ')..J(V(m/10),1,9)..d('  10. ')..(m>=60 and d('÷ïRÙ SdQ ÇT.')or m>=45 and d('ßÉÌIAÅfC.')or d('Ğ“EóZVGdEoÉ.'))
elseif Y=='H'then
local b=a.person
if l[3]==1 then
return d('Ğ§GÔ]PjÑq'),b.name..', '..aB(l[4])..d(':ONM ')..l[5]..d('  100. ')..(l[5]>=55 and d('Ğ [ùPGET @J.')or d('Ğ [ùBå*QBrÛDh]=Ë.'))
end
return d('Ğ§Wç,PêGEÔ]'),b.name..d('ğÁÄÿ^iØF')..aB(l[4])..d('wí[ö,ÆOÁ JáGÄWçAjÑÖ.')
end
return'?',''end
local br={{'town',{'ßjG]dyÎYjQFøGÆPNÎe.'},{cash=1}},{'town',{'s@eòÛVïWPØYr Ò-G^iJù.'},{cash=-2}},
{'town',{'÷hMÉÜY *qÕBE~:LY JU.'},{satiety=14,stress=-3}},{'town',{'õöîAK]qÉJêFĞ£EiğP+~ZJù.'},{energy=-8}},
{'town',{'÷*&^ YZu×M@VMBY@ öSFøZÓÊWriÓÙ.'},{stress=-8}},{'town',{'À&JpKÇSSLæq~PJFĞ‘WÆW~LèT.'},{stress=-5}},
{'town',{'õPNhPÇíJDpÄGFõrKfè@eŞQ.'},{stress=7}},{'town',{'sNÎYr×Ì*^Äu:BNfRÄ MÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘EàBÁİ]tKëLiÁVGÉUp[U.'},{stress=-6}},{'town',{'ß ÖOEÌ@JC,OG ÿÁCFıÙpJ.'},{satiety=8}},
{'town',{'Ğ£JËjMCI CöBöFÀ&WrKHjQ.'},{cash=-1,stress=-10}},{'town',{'øçóêQFsETRKÜUÆÉNo.'},{health=-4,satiety=-12}},
{'town',{'Ğ“[MPÿYtELKfFşfAYCI.'},{cash=-1,stress=-3}},{'city',{'õ GÉ*ÿJdÛUFĞ¥EVGOG.'},{cash=-4,stress=6}},
{'city',{'ÃJrABëML^JæEÍËCC Ñ„*T.'},{stress=-9,energy=-4}},{'city',{'Ğ [@JİËîN +YLCFĞ–+ *C.'},{satiety=10}},
{'small',{'Ğ“E {c}w~E@pYtEFşôäUAØWtAãI.'},{stress=-4}},{'small',{'s@JêHòGÕFÃYÏJòG~.'},{energy=-9,rations=1}},
{'small',{'Ğ—Á^æÖéCG=~VGpJ yAq.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'øTCGEBROqHeL^JÄö.'},{health=2,energy=10}},{'street',{'ÀEÓjåPØô ÚCÁGC yÌ.'},{rations=1}},
{'street',{'siEİÁ JfF÷AÿÆPØWr.'},{health=-4,stress=5}},{'home',{'sOWôù^Yr äRMCjQéLÄ-G Ì.'},{cash=4}},
{'home',{'ÀEÊYæÖFıW GTAòRöö,LáGiM@W.'},{cash=-2,stress=-2}},{'home',{'ÀëØTMwE@H ÊNiP+F÷oe Í.'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀNOÕÊ=piE ÕDZLiÁ,^ôR@.'},{cash=3,stress=-4}},{'firm',{'ıG-G^^ÉçZÿÁPÎdF÷C=TLïUe.'},{stress=4}},
{'mayor',{'ÀEoJpJæÖ=ùC×QFúèÁİGOÚE@He.'},{energy=-5,stress=2}},{'poor',{'Ğ‘WUOÅq^BGêÍÁLpNÎAãIU y.'},{satiety=15}},
{'rich',{'úÑŠôeK=U ERfUFúfK=ULPfAtí.'},{cash=-6,stress=3}},{'rich',{'sTi+A JùLŞÖKNBNFÀ&+jW.'},{stress=-5}},
{'winter old',{'ĞœE^&@^CÊZù yFĞ–~dW GÙ.'},{stress=-5}},{'winter town',{'s~=ÎJr^iFÀEÓPùUJ^ALKeÏ.'},{health=-3}},
{'spring town',{'Ğ›ÁOÁ,ArÔECG^dëLjå.'},{stress=-8}},{'summer',{'ıJrt ÊTFúÒiÜYêX,OGANÎY.'},{stress=-10,energy=-4}},
{'autumn',{'ßIJ &ÌFõCÑŠhË,İëT.'},{satiety=12}},{'road',{'sàKJ yLjåFĞ›ñhUpÔ.'},{satiety=12,stress=-4}},
{'road',{'÷ÁJîtæEôFş=ZJO-ÏT.'},{health=-2,energy=-6}},{'road',{'Ğ£tECGKCÉqXËéLï+éFşôJC]Á.'},{stress=-6}},
{'prison',{'÷hOòëÉyL y ÛFÀEIJ Ñ„Nj.'},{stress=-6}},{'prison',{'ßİAÆİQCÅÁFĞ•SP[JtŞÌ.'},{stress=-4}},
{'prison',{'õòÍ^YrBSôùFõYÒ=ùLMJğdW~.'},{satiety=-5,stress=-2}},{'prison',{'úöàJAFĞœJrtÁ,OPNhVP+.'},{health=-2}},
{'prison',{'÷h I *VG O[&JiSO[=Í.'},{energy=-8}},{'prison',{'ßCf^JrpÇÈBqÜS =ùFúCeñCÁ*^ñE~].'},{stress=4}},
{'prison',{'s@BëJCLLôUeFĞ¢~S ÒrÆO.'},{stress=-5}},{'prison',{'õEpQA ùLŞIÌ*Of.'},{stress=-7}},
{'modern home',{'õtïŞöàJÔöAFĞ§U×Ì*CNET.'},{stress=4}},{'modern home',{'Ğ›Ñ„pRj qHLÄQÁFs+~éJrğBÊE.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥W=Uğöî ÒÄG-GOÓä^ .'},{energy=-5}},{'modern home',{'÷hCN ÕJBUTFĞ“^åJrAC.'},{stress=6}},
{'modern home winter',{'Ğ‘*q qJ *VGPTKNóJŞÖAjE.'},{stress=-4}},{'modern town',{'ĞGiÁL-îF÷höÿèÁBRL Á.'},{stress=-2}},
{'modern city',{'õ ÈTO@YrBÁMFıÜù Ñ„=ÛptàUğ.'},{stress=-9}},{'modern city',{'÷çGÑ„jí ÁArKfFõoJANZÚE@Jr.'},{stress=-3}},
{'tv home',{'õrOÑŠCÅqjiPTS ÊyôIFı&åJKÇT.'},{stress=-8,energy=-3}},{'tv home',{'ĞœRNÄU ÊyôLpNóe^K@ Ñ„=Û.'},{cash=-2,stress=-6}},
{'net town',{'ıöNAêGZXôFsuğZIS@&@J.'},{stress=-5}},{'net home',{'À&WBrÅŞèùCİrÌPBë]ÒFúçåHÆC*J.'},{stress=-3}},
{'old home',{'ÀKéY,OMÆİ+JÔL Ç.'},{stress=3}},{'old town',{'Ğ›jWUMCÛ +YğZqFĞœWUC.'},{stress=-5}},
{'prison',{'À&WBrÅdOwûşNrü.'},{stress=-9}},{'prison',{'ÃCÊTğöîBJFúI+O@Y.'},{energy=-4,stress=-4}},
}local function dk(b)local n,E=s.S(a.hero),s.city(a.hero)local m={}if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return{prison=true},n end
m[({'winter','spring','summer','autumn'})[M(a.current()%12/3)+1]]=true
if not E or E.ghost then m.road=true;return m,nil end
m.town=true
if a.modernTown(n)then m.modern=true elseif E.class<=2 and a.year<1985 then m.old=true end
if a.year>=1958 and(m.modern or a.year>=1975)then m.tv=true end
if a.year>=1996 then m.net=true end
m[E.class>=3 and'city'or'small']=true
local ag=a.Jobs and a.Jobs.current
if ag and ag.cid==n and a.weekday()<=5 then m.job=true end
local aT=a.Items
if aT and(aT.lease and(aT.lease.cid==nil or aT.lease.cid==n)or aT.ownedHome[n])then m.home=true elseif not b.tent then m.street=true end
local v=bG(n)if v and(v.trust or 0)>=35 then m.friend=true end
if(b.illness or 0)>0 then m.ill=true end
if a.Biz and a.Biz.hasFirmIn and a.Biz.hasFirmIn(n)then m.firm=true end
if a.Politics and a.Politics.mayorCid==n then m.mayor=true end
if b.cash<5 then m.poor=true elseif b.cash>=400 then m.rich=true end
return m,n
end
function p.happen(b,Z,db)
local dy,n=dk(b)local r=db
if not r then
local aH={}for c,h in ipairs(br)do
local O=not(h[3].cash and h[3].cash<0 and b.cash<-h[3].cash)if(b.illness or 0)>=2 and(h[3].energy or 0)<0 then O=false end
for I in h[1]:gmatch('%a+')do if not dy[I]then O=false end end
for y,z in ipairs(p.recent)do if z==c then O=false end end
if O then
aH[#aH+1]=c
if h[1]~='town'then aH[#aH+1]=c end
end
end
if#aH==0 then return end
r=aH[D(#aH)]end
local h=br[r]p.recent[#p.recent+1]=r
if#p.recent>16 then table.remove(p.recent,1)end
local v=bG(n)local ag=a.Jobs and a.Jobs.current
local E=s.Cities()[n or 0]local aC=L(h[2]):gsub('{(%a)}',{f=v and v.name or'?',c=E and s.title(E)or'?',w=ag and ag.employer or d('Ğ ')})aC=aC..bA(b,h[3],n)a.log(d('÷'),aC)
if Z then Z.diary=aC end
return aC
end
local function cX(b,Z)if not b.alive then return end
local e=co(0)if e~=p.mon then
if p.mon==0 then p.rng=((a.seed or 1)*31+(b.birthY or 1900)*7+(b.startCid or 1))%99991+7 end
p.mon=e
if not p.plan and not a.noEvents and D(2)==1 then
local cm={'fair','building','fair','flood','epidemic'}local w=D(3)>1 and s.S(a.hero)or bM(e,21)if s.Cities()[w]and not s.Cities()[w].ghost then p.plan={k=cm[D(#cm)],cid=w,day=(a.elapsed or 0)+12+D(14)}end
end
end
p.gap=p.gap-1
if p.gap<=0 and D(4)==1 then p.gap=3;p.happen(b,Z)end
end
local function dE(b,Z)local al,ap=p.plan,a.Events
if not al or not ap or not b.alive or(a.elapsed or 0)<al.day or ap.pending then return end
p.plan=nil
if a.noEvents or s.Cities()[al.cid].ghost then return end
for y,aG in ipairs(ap.list)do if aG.k==al.k and aG.cid==al.cid then return end end
ap.spawn(al.k,al.cid)if ap.pending and Z then Z.stopReason=ap.title(ap.pending)..'.'end
end
local function c5()local n=s.S(a.hero)local e=be()local T=bI(p.view or e)
local cb=a.go(n and'place'or'map')if not T then
p.view=nil
a.header(cr(),d('ìÓo×Ajeù'))a.tabCount=nil
a.bold(16,166,a1(e),448,26)local j=210
if n then
j=a.wrap(d('ßBN]OWw')..'Â«'..bb(cc(e)[1])..'Â».',j,444,26)+10
j=a.wrap(d('õÎ&î]RjIVIÌ*APÇ,OJÏMLAeMAeà+FúÑŠyUAUOhÜOWLT[èToKf.'),j,444,26)+16
a.btn(8,j,464,66,d('ıÙîNp $1'),function()local O,K=p.buy();a.err=not O and K or nil;a.filter=1
end)j=j+80
else j=a.wrap(d('õZSE[ íQÆİ[ö.'),j,444,26)+10 end
if#p.issues>0 then
a.btn(8,j,464,58,d('Àëà*HİîN'),function()p.view=p.issues[#p.issues].n;a.filter=1 end)end
a.bottom(cb)return
end
a.header(cr(),a1(T.n))a.tabs({d('Ğœ'),d('Ğ '),d('sJÏM'),d('õ')})
local j=214
for y,l in ipairs(T.a)do
if l[1]==a.filter then
local dA,cU,aP=bb(l)a.bold(16,j,dA,448,20)j=a.wrap(cU,j+28,aP and aP~=n and 310 or 444,23,4)if aP and aP~=n and s.Cities()[aP]then
a.btn(340,j-48,132,46,d('Ğœ'),function()a.sel=s.Cities()[aP].cells[1];a.screen='trip'end)
end
j=j+8;a.line(14,j,466,j);j=j+10
end
end
if a.filter==4 then
local ae=aR[T.ad]a.bold(16,j,d('úÑŠ'),448,18)j=a.wrap(L(ae[1]),j+26,444,23)+6
if T.done then a.text(16,j,d('ìiäŞJÎJr.'),448,18)elseif T.n~=e or not n then a.text(16,j,d('úÑŠyUZØqW.'),448,18)
else
a.btn(8,j,464,58,L(ae[2]),function()local b=a.person
if b.energy<ae[4]+5 then a.err=d('øZ@*QC.');return end
if(ae[5].cash or 0)<0 and b.cash<-ae[5].cash then a.err=d('øZ@*QKf.');return end
x.tx(function()
if not a.Week.spend(ae[3])then return false end
b.energy=b.energy-ae[4];T.done=true
local a_=not ae[7]or D(100)<=60
local G=a_ and ae[5]or{cash=(ae[5].cash or 0)<0 and ae[5].cash or nil}local m=(ae[6]and L(a_ and ae[6]or ae[7])or d('÷.'))..bA(b,G,n)
a.log(d('úÑŠ'),L(ae[1])..' '..m)a.err=m
end)end)end
elseif a.filter==2 and j<230 then a.wrap(d('÷uDGÆLÿQ öÒ.'),j,444,26)end
local Q
for r,B in ipairs(p.issues)do if B==T then Q=r end end
if Q>1 then a.btn(8,704,228,46,'â€¹ '..a1(p.issues[Q-1].n),function()p.view=p.issues[Q-1].n end)end
if Q<#p.issues then a.btn(244,704,228,46,a1(p.issues[Q+1].n)..' â€º',function()p.view=p.issues[Q+1].n end)elseif T.n<e and n then a.btn(244,704,228,46,d('÷çîN â€º'),function()p.view=e end)end
a.bottom(cb)
end
function p.fresh()return s.S(a.hero)~=nil and not bI(be())end
p.monthName,p.headline=a1,function(T)return(bb(T.a[1]))end
p.DAILY,p.POOLS,p.ADS,p.article,p.current=br,bx,aR,bb,be
a.Press=p
local function am()p.issues,p.view,p.mon,p.plan,p.gap,p.recent={},nil,0,nil,3,{}end
p.fx=bA
x.reg('press',{reset=am,day_step=cX,week_end=dE,extra=function()return{i=p.issues,m=p.mon,p=p.plan,g=p.gap,r=p.recent,s=p.rng}end,
setExtra=function(B)am()p.issues,p.mon,p.plan,p.gap,p.recent=B.i or{},B.m or 0,B.p,B.g or 3,B.r or{}p.rng=B.s or p.rng
for r=#p.issues,1,-1 do local T=p.issues[r];if type(T)~='table'or not T.a or not aR[T.ad or 0]then table.remove(p.issues,r)end end
end,screens={press=c5},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,aq,F=a.World,a.Know,a.Hero
local g={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}a.Scene=g
function g.dice(e)g.rng=(g.rng*16807+13)%100019
return 1+M(g.rng/7)%e
end
local D=g.dice
local function L(o)return o and d(o[1],o[2])or''end
local aU={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function g.cases(ar,an)
local e=ar:match('^%S+')or ar
if not a.ru or aU[e]then return aU[e]or e,aU[e]or e end
local m=e:match('^(.*)Ğ°$')if m then
local dd=not(m:match('Ğ³$')or m:match('Ğº$')or m:match('Ñ…$')or m:match('Ğ¶$')or m:match('Ñˆ$')or m:match('Ñ‡$')or m:match('Ñ‰$'))return m..(dd and'Ñ‹'or'Ğ¸'),m..'Ñƒ'
end
m=e:match('^(.*)Ñ$')if m then return m..'Ğ¸',m..'Ñ'end
if an then return e,e end
m=e:match('^(.*)Ğ¹$')or e:match('^(.*)ÑŒ$')if m then return m..'Ñ',m..'Ñ'end
return e..'Ğ°',e..'Ğ°'end
function g.say(o,i)i=i or{}local E=s.Cities()[i.c or s.S(a.hero)or 0]local bH,cR=g.cases(tostring(i.n or''),i.f)
local function a3(B)B=tostring(B or''):gsub('%%','%%%%');return B end
local m=L(o):gsub('{n}',a3(i.n)):gsub('{g}',a3(bH)):gsub('{v}',a3(cR)):gsub('{c}',E and a3(s.title(E))or'?'):gsub('{m}',a3(i.m)):gsub('{%$(%d+)}',function(e)return a.dollars(a.Politics.big(i.c or s.S(a.hero)or 1,tonumber(e)))end)
for y,c in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do m=m:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(af)return af..a.lower(c)end)end
m=m:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(m:gsub('<([^<>|]*)|([^<>|]*)>',a.person and a.person.sex==2 and'%2'or'%1'))
end
function g.add(cZ)for c,C in pairs(cZ)do g.defs[c]=C end end
function g.push(c,i)local C=g.defs[c]if not C or(a.noEvents and not C.must)then return false end
if a.jailed and a.jailed()and not C.jail and not C.must then return false end
for y,l in ipairs(g.q)do if l.k==c then return false end end
g.q[#g.q+1]={k=c,a=i or{}}a.dirty=true
return true
end
function g.fx(b,G,i)local P=a.Press and a.Press.fx(b,G,s.S(a.hero))or''for c,ay in pairs(g.ext)do
if G[c]then local m=ay(b,G[c],i);if m then P=P..' '..m end end
end
return P
end
g.ext.tr=function(y,o,i)
for y,w in ipairs(aq.contacts)do
if w.name==i.n then
w.trust=J((w.trust or 14)+o,0,100)return w.name..d(':tNZ')..(o>0 and'+'or'')..o..'.'end
end
end
g.ext.fame=function(y,o)local w=s.S(a.hero);if w and a.Politics then a.Politics.addFame(w,o);return d('Ğ˜çRTH ')..(o>0 and'+'or'')..o..'.'end end
g.ext.rec=function(b)b.hasRec=true;return d('Ğ•H q~f[ù.')end
function g.options(l)local C=g.defs[l.k]return type(C.o)=='function'and C.o(a.person,l.a)or C.o
end
function g.choose(r)local l,b=g.q[1],a.person
if not l or l.r then return false end
local ak=g.options(l)[r]if not ak then return false end
local G=ak[2]if type(G)=='table'and(G.cash or 0)<0 and b.cash<-G.cash then
a.err=d('øZ@*QKf:DT ')..a.dollars(-G.cash);return false
end
return x.tx(function()local bq=''if type(G)=='function'then
local z=G(b,l.a)if z==false then return false end
bq=type(z)=='string'and z or''elseif G then bq=g.fx(b,G,l.a)end
local C=g.defs[l.k]local bm=ak[3]and g.say(ak[3],l.a)or''if a.Odds then a.Odds.xp(1)end
l.r=bm..(bm~=''and bq~=''and'\n'or'')..bq
if l.r==''then l.r=d('Ğ¢LCÒYJ.')end
if not C.quiet then a.log(g.say(C.t,l.a),g.say(ak[1],l.a)..(bm~=''and'. '..bm or'.'))end
return true
end)end
function g.close()x.tx(function()table.remove(g.q,1)end)
if g.q[1]then a.screen='scene';return end
local z=a.Week and a.Week.lastReport
a.screen=z and not z.seen and'week_report'or(s.S(a.hero)and'place'or'map')local ay=g.after;g.after=nil;if ay then ay()end
end
local function c6()local l=g.q[1]if not l or not g.defs[l.k]then g.q={};a.screen=s.S(a.hero)and'place'or'map';return end
local C=g.defs[l.k]a.header(g.say(C.t,l.a))local a9=l.a.n and l.a.n~=''and not C.thing and type(l.a.n)=='string'and l.a.f~=nil
local bi=a9 and l.a.k and a.Family and a.Family.kids[l.a.k]local function ch(cp)a.card(8,68,116,124)if type(bi)=='table'and bi.n==l.a.n then a.Face.draw(13,74,1.06,a.Face.kid(bi),a.Family.kidAge(bi),cp)else a.Face.who(13,74,1.06,{name=l.a.n,cid=l.a.c,fem=l.a.f and true or false},cp)end
end
if l.r then
local j=a9 and A(204,a.wrapAt(l.r,136,76,332,27))+24 or a.wrap(l.r,100,444,30)+24
if a9 then ch(1)end
a.btn(8,A(j,300),464,70,d('ş'),g.close)if a.Habit then a.Habit.button(l,A(j,300)+84)end
return
end
local j=a9 and A(200,a.wrapAt(g.say(C.x,l.a),136,76,332,27))or a.wrap(g.say(C.x,l.a),92,444,29)
if a9 then ch()end
if C.more then local K=C.more[(a.year+#l.k)%#C.more+1];j=a.wrap(g.say(K,l.a),j+8,444,27)end
j=j+20
for r,ak in ipairs(g.options(l))do
a.btn(8,j,464,66,g.say(ak[1],l.a),function()g.choose(r)end)j=j+75
end
end
local bs={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ş '}},
{6,24,'fires',{'øêRE'}},{9,28,'fair',{'Ğ¯ÛMiEó'}},{11,8,'memory',{'ş '}}}g.add({newyear={t={'ø '},x={'Ğ“E {c}ÆCt×QFßBWÿ ÁMAdÛË ù,LòÚSP+BQBES.'},
more={{'Ğ§u^×ÍİJ &+ùH×FøGÆAI.'},{'÷Ü Á ETæOTàVG SpMXJ.'},{'şQpí[JòUÕtAËFõEZGä.'}},
o={{{'ßÖHCGLO@Hñhz $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷=DZ@ÏW,CÒJ^ ÿMFĞ JræPh.'}},
{{'õRQÙ ÏÓLOçRLG'},{stress=-14,mood=5},{'ìpJ &AÿV~GÖZ[JrFìWÄQq.'}},{{'ßHe×TÙO[È'},{cash=7,energy=-18,mood=4},{'ş@ùH ÍHKë,K@ùH ÍH öÅê*.'}}}},
thaw={t={'À '},x={'ßBRZñWfÎö FĞ‘JËÔà,CÜjÖ,K]ZäCVGC=Ü.'},
more={{'Ğ§ãWÉWOÓ^jÑIFĞ“],CåT.'},{'Ğ›Á^ qZqÎCBÍË ~,LğZX&åJ ûIü.'}},
o={{{'õyH^CGpCíé'},function(b,i)local O=D(10)<=(b.stats[1]+b.stats[5]+1)/2
return g.fx(b,O and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},i)..(O and d(' ÷A! úUAJÈ,LÉL  äİ[J.')or d(' şCDZ@ÏW YÚUFÃGğAÒJ.'))end},
{{'Ğ•HdJË,OMKö'},{satiety=40,mood=8},{'ßChÅÉCJrñCÁ*.'}},{{'sé&HeC Êé,CæC&Jr'},{trust=10,stress=-8},{'õáGKfİeİÿUBNéFìiJ.'}}}},
labour={t={'ş '},x={'ßiJù^ÎJOWT,PR qQÇQPL G ZÛFÃ]LjRNÈZXÖ:CSDGDZIÌ*QVEïBM.'},
more={{'÷*Ö×Ìà×M@QVMPUtJrAqfFĞ ZSDZW.'},{'Ğ—+ïTùBë*iJù,LêW+pYA FĞ¢LBJ.'}},
o={{{'Ğ˜ÏABN] '},{fame=6,mood=8,energy=-8},{'õuC Ñ„GIÑ„FìjÎJ.'}},{{'sÙCñhéKë'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şeH JFõÎMdQ f.'}},
{{'ÀEHArBIU'},{energy=25,stress=-8},{'Ğ›ÍVGjTCÒYHAÄH Ç[.'}}}},fires={t={'øêRE'},x={'÷ÛêEMîFÃÔEÚ {c}pJêRÖ,KÈLBUBQAfÈ,C*&Èè]öeVGèJp I@é.'},
more={{'Ğ“]VG^Á ùçGBEUMVIÌíÊQFßÓPTæI.'},{'ßAÚ Û,LÔWC GSdëíòeAé.'}},
o={{{'ÀÖÎHÄëêRÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'sÚ@péYr,îÉ QJæI].'}},{{'÷IH ùyËZI'},{meds=1,health=3,energy=-8},{'Ğ‘MABYOIôYwûĞ­GDZçEÌVÑG çEÌñhü.'}},
{{'Ğ˜MH ùçGBEUM'},function(b,i)local a_=D(12)==1
return g.fx(b,a_ and{cash=25,mood=10}or{mood=5,energy=-8},i)..(a_ and d(' sBEU~ yóêÍÁFĞ§P,DZ+QDG.')or d(' Ğ¦QMDQFÃGÉAÒJVMAØÁñù.'))end}}},
fair={t={'Ğ¯ÛMiEó'},x={'ÀWÿDZ+H:AVÁ,OEe*VMÇ=^PJT FĞ¢öeKZÊV~DãSÆDT.'},
more={{'Ğ¢-ho=UùAJ^K *MFõGIdYKÔÚR Ó+.'},{'÷YOUÛQ^~@=öLİoÆOM@H Sjï.'}},
o={{{'ÃRr^ z $8'},{cash=-8,rations=5,mood=4},{'ĞœM,CW,CÁËZWÈFÀE[çùtôÔHPqÓ.'}},{{'õØHpèY]ñC] qïW'},function(b,i)
local aa=0
for y,o in pairs(b.crafts or{})do aa=A(aa,o)end
local e=3+M(aa/5)+D(4)return g.fx(b,{cash=e,energy=-16,fame=3},i)..d(' ıANèY]PR.')end},{{'sØÙ $5^dOEe'},function(b,i)
if b.cash<5 then a.err=d('ø $5.');return false end
local cz=D(5)<=2
return g.fx(b,{cash=cz and 8 or-5,mood=8},i)..(cz and d(' õèóBNFúØ=ËPØTôJrOH.')or d(' õtótêÖ*LCÁKWp~fË.'))end}}},
memory={t={'ş '},x={'õÔEZ{c}ÆLIQjMFĞ£òCLï+éCG öLÄ*öğ,OPNh.'},
more={{'úTLİà*JK@:AÎèÁOäLÆC.'},{'õQNpğCçàVEïPTFúÆÁpJPØ=Ë.'}},
o={{{'ÀEãHLï+AïRñğé'},{trust=6,stress=-6,fame=3},{'shÜLñWCAFìİJ S Eã.'}},{{'õUHC]'},{stress=-10,mood=4},{'ìtSCGJjåF÷*WDZyã,î EÜ.'}},
{{'ú[H $5AÚ@'},{cash=-5,fame=8,mood=8},{'Ğ¯ÿKKfC~WÏCBWUVêGESDGÆANÎe.'}}}},})function g.nextHoliday()local K,C=a.current(),a.day
for y,h in ipairs(bs)do if h[1]>K or(h[1]==K and h[2]>C)then return L(h[4])..', '..string.format('%02d.%02d',h[2],h[1])end end
return L(bs[1][4])..', 01.01'end
local aW={{3,5,{'õ '},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ— ÓW+LBQ äyFıANC+ +QòödE.'}},
{4,4,{'÷Y yOÉ~AÒ'},6,34,{cash=9,stress=5},{'Ğ‘Á+LCÊTFìKNóJrpdSLpBöd&íI.'},12},
{3,4,{'Ğ‘NÁñLAN^İ['},3,12,{cash=2,satiety=12,mood=4},{'÷CYÈ,OÕÊJñË,ñùZZqQ.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'õØJt EFú[JOCGSVÅW~LæÖÈOæÇ.'}},{6,8,{'Ğ¯SAK=Ü y'},4,14,{rations=2,mood=5,satiety=10},{'sË LCU EFĞœhhPØôAOWôÎOË.'}},
{6,9,{'Ğ§UHæÖttÒ'},5,28,{cash=7,craft={4,2}},{'÷NÔEjfÈLPfOË.'},8},{8,10,{'Ğ£ÌMòGÈ'},5,28,{cash=3,rations=3},{'ÀYÄuHöiEóFĞ§R+Aö*wÁjTCÑŠH.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢+VÅV~+FúTS &ÉDZ+JLPØôJ S y.'}},{9,11,{'sÛRN^j=Uù'},5,24,{cash=5,satiety=8,craft={9,2}},{'Ğœ=U ÓŞ NT]LŞGSæ&otÖCW@.'}},
{12,2,{'ÃSGM =[^ q'},5,32,{cash=8,health=-1},{'Ğ“İIË,AÎ&AT IôÕFĞ›G^DddëjuW.'},8},
{11,2,{'şE@LiS=OK]I'},4,26,{cash=5,trust=2},{'õòÚK]q^J@öÄöFßKGK]qÉAÅJJr.'}},{12,3,{'ÀÁ '},4,14,'fish'},
{11,3,{'Ğ¨ÙLÄUHè Y'},3,10,{cash=3,craft={2,2}},{'ÃPTjQ=,LY ÓoCÛFĞ¥MÄ*Qğ EÛCêù.'}},
{12,2,{'Ğ§RÙCÜi×'},3,18,{cash=3,fame=1},{'ıêùBN]tEÈ Á^åWCT@pTÙ.'}},}g.WORK=aW
function g.workNow(K)local P={}
K=K or a.current()local n=a.World.S(a.hero)local dn=n and a.modernTown(n)for r,I in ipairs(aW)do
if dn and(I[3][2]=='Cutting river ice'or I[3][2]=='Wood and coal round the yards')then
elseif(I[1]<=I[2]and K>=I[1]and K<=I[2])or(I[1]>I[2]and(K>=I[1]or K<=I[2]))then P[#P+1]=r end
end
return P
end
local cK={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function g.playWork(r)local I,b,c=aW[r],a.person,cK[r]if not c or not a.Gigs then return g.doWork(r)end
if g.workDay==a.elapsed or b.energy<I[5]+5 then return g.doWork(r)end
if a.Hands.cur and not a.Hands.cur.stars then a.screen='hands';return false end
if not a.Week.spend(I[4]*60)then return false end
return x.tx(function()g.workDay=a.elapsed
a.Gigs.NAMES.season,a.Gigs.ENDS.season=I[3],function(w,aw,dc)g.doWork(dc.w,aw);return g.workMsg end
return a.Hands.gig(c,{id='season',w=r,lv=1+r%2,back='season_work'})end)end
function g.doWork(r,aw)local I,b=aW[r],a.person
if not aw and g.workDay==a.elapsed then a.err=d('ßCSCT×Ì @o.');return false end
if not aw and b.energy<I[5]+5 then a.err=d('øZ@*QdERFìor.');return false end
if not aw and not a.Week.spend(I[4]*60)then return false end
return x.tx(function()g.workDay=a.elapsed
b.energy=A(0,b.energy-I[5])
local G,aC=I[6],I[7]if G=='fish'then
local e=aw or D(4)-1
G={rations=e>0 and e or nil,stress=-10,mood=e>0 and 5 or 2}aC=({[0]={'ıy@WiğVEïAuFÃGOÛJP U.'},{'úPÕ,îC IÊE.'},
{'Ğ¥@o^iL^O@ØHe.'},{'÷HÉÎJA]ÁñC*&~,LC*&BëØAuiÙ.'}})[e]end
if aw and aw~=1 and G.cash then local k={};for i,af in pairs(G)do k[i]=af end;k.cash=A(1,V(G.cash*({0.5,1,1.3,1.7})[aw+1]));G=k end
local m=L(aC)..' '..g.fx(b,G,{})if I[8]and D(100)<=I[8]then m=m..d(' øPÌWrdiw')..g.fx(b,{health=-7},{})end
b.satiety=A(0,b.satiety-I[4]*2)g.workMsg=m
return true
end)end
local b6={{'õ'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function c8()if not s.S(a.hero)then a.screen='map';return end
local au=a.Week.minutesLeft()a.header(d('÷+×Ì*'),L(b6[a.season]or b6[1])..d('zC]ÌT ')..A(0,M(au/60))..d(' '))local j=a.wrap(g.workMsg or d('Ğ AKfjT^He^ GVGd@Q G=~Cu.'),78,444,25,6)+12
for y,r in ipairs(g.workNow())do
local I=aW[r]a.card(8,j,464,62,function()g.playWork(r)end)a.bold(18,j+7,L(I[3]),440,20)local bl=type(I[6])=='table'and((I[6].cash and' Â· $'..I[6].cash or'')..(I[6].rations and d(' Â· Á +')..I[6].rations or''))or d(' Â· ')
a.text(18,j+34,I[4]..d('ÄzdEH -')..I[5]..bl..(I[8]and d('zPuT')or''),440,17)j=j+69
end
a.text(16,j+6,d('Ğ‘JóBIUw')..g.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
end
local bz={{{'Ğ§udCqW'},{'{n}×IQ^CGZZuFû÷ñIFĞ£ÁABY@UVÄuDZX~àFĞœZPÎ ÍRNöü.'},
{{{'ìGÙ ÍRNöAïR'},{energy=-14,craft={7,4},tr=12},{'ıOTàÄuCMXJ ûÏüFş û*ü ÿÁKy~.'}},{{'ıÙÔGöz $5'},{cash=-5,tr=9},{'sÚYC qHSi[I.'}}},
{'Ğ˜BY@UèWBrÅ:C L hQtÅF{n}CGoOhê+LDZ+QVÕ[OØÙÄuVGLCIdWAT.'},
{{{'sÅARQÙ'},{tr=15,mood=15,stress=-10},{'úAÁV ÓLCIOVáG ÇÈ.'}},{{'øZïHC'},{tr=8,rations=2},{'ßEiAÍKNCGYê+.'}}}},
{{'Ğ‘Qtj'},{'ûĞ¯D×DZ{ôÒ|ôÒY}jVâ€”Ô]& {n}Fâ€” ıö^dQP+ùH QFıÔ^ÓoeæÖV~GI ÊÁü.'},
{{{'şÙ $10^dQ'},{cash=-10,tr=14,mood=6},{'{n}Bëo@QKfK@LiIQLACUù.'}},{{'Ğ uMXHVMÈÉ SBhØQ'},{tr=9,stress=-6},{'ÀES]&Jt ÊTFĞœqÉWCÄMéLOã-GC Wé.'}}},
{'{n} {NÎe|NÎYr}FÃíVIÕMAòÛÜLCI+ Ï+FûúTd=Vâ€”Ô]& {|+}Fâ€” ĞOS]&H *ÆCæü.'},
{{{'õH×ÕÕ^BH'},{tr=12,mood=12,stress=-12},{'Ğ•JèWÙæi,CTVM {n}×M@Q.'}},{{'ÃH×MK íQ'},{tr=10,fame=8,cash=6},{'ßå*J^AGECIUù,C &~.'}}}},
{{'ÀrÛdI'},{'{n}òöDhöŞIQdIBrÅLÆOåQŞQFs*=è+eAwqKTDQ,tCÜJ.'},
{{{'÷MXHBI'},{tr=8,stress=4},{'{n}tS {Åå|ÅåY}FûĞ¯ {+|+Y}FøBH-G^Úü.'}},{{'sMHdI*ÄëêGÇ'},{cash=-4,energy=-10,tr=12},{'Ğ¢&pE,KçBåÏ,P+^Ò[.'}}},
{'À&ÁŞQFøŞdI*:Ş StNFú+BQVGPÊù IUğBrÛLCeŞQÙV ÊNP+ hQO+~Ùe.'},
{{{'ÀE]Ù {v}^C*ùö'},{tr=15,mood=14},{'úUi+JKÇKÇíOP+~î.'}},{{'s[&HdÛLÄNUYz $3'},{cash=-3,tr=12,stress=-6},{'Ğ¢NBH HêFĞ­GjfQON.'}}}},
{{'Ğ“'},{'Ğ£[& E,L {n}PM@QeOCGWFûĞ˜ôUÊFĞ­GCAËFĞ¯LBEBÕ G=~A ÎöOSü.'},
{{{'÷H ÚOCG'},{tr=15,stress=-4},{'sCGWPMXWrCÓLKZöTFĞ“]&JPOSÒ,îP ÓEÍ.'}},{{'ÃçR EÕöjÕ'},{tr=9,mood=8},{'Ğ“EİIA=OPM.'}}},
{'øö EXVM~DZW QKeHF÷AKNw{n}V{ÅÖ|ÅI}tDoÈFûĞ¢jROWFĞ¯ {EÁ|EY}ArÔEFsÅoZöÒÉçRü.'},
{{{'Ğ‘óHæjR'},{tr=18,fame=14,energy=-25,health=-3},{'ìçJCNLêFĞ“qïWV {n}KäDZ{NÎe|NÎYr}.'}},{{'Ğ“qHALèUÛH öÒ'},{tr=13,fame=8,energy=-12},{'ıiÇAtïCJKHÄWç,Lğ @ÏWPÒ.'}}}},
{{'ıÏËAÄYÜ'},{'ìLMJAUV^J ÓR:ArÔE {c},tptÅ,L^òÚ ZJùFûø~DZS]&ÊVâ€”İo {n}Fâ€” Ğ—uïöü.'},
{{{'ÀEÅåHLOEÙC]OQ'},{tr=12,mood=8},{'ßOQÉjWäLdGÄG-G qJ.'}},{{'À&ÜR ÓEæIz $6'},{cash=-6,tr=14},{'{n}DöQ öVM y.'}}},
{'Ğ“E {c}BIÎQæÇöKVOMXHÆãSFì +QV ÓR yóAÄYÜ.'},{{{'Ğ£S]&H^ÉØÕ'},{tr=14,fame=12,mood=12},{'Ğ›ö^ÓJ^òÏ+CLBYMJF÷ïe G=~ {n},ŞCuH.'}},{{'Ğ£@óHPÿU'},{tr=18,stress=-6},{'ú+òÏ+ ÊNAoiAuFßPÌEÊwûĞ¢VGiïQjåHü.'}}}},
{{'Ğ“Ç^jä'},{'{n}DZIS@&@QCñhKH QFĞœK]Ié×RÁ Ç,LDGÆOUVG ÁOFĞ“Ç Uö.'},
{{{'÷IH ÇL×ÒJHOEÎ'},{tr=10,energy=-10,rations=2,trust=4},{'úAJAhEjåFøAJ.'}},{{'sMHprA ç'},{tr=8,craft={11,2}},{'Ğ“ÇOJPK[,AïR,OyOóI.'}}},
{'÷[içJAd=UùF{n}CÅ&^ ÁTPTFûşH Q  {[|[Y},OMPBNèÁFĞ JÆèÁ?ü'},
{{{'sÏAd=UùAïR'},{tr=16,mood=10,stress=-6},{'Ğ“]&JP ÇÍFşS]&Jr^Af.'}},{{'úÜRŞ {g}dÕAf'},{tr=11,energy=-6},{'Ğ‘MANÎYrBG,ÉGLCp~wûĞœWü.'}}}},
{{'Ğ‘'},{'{n}İoİãHÉçÕwûúÈ {X|XY}üFú~ÉD~[i {ÜS|ÜÁ}ÆAÒJFûĞ›TVâ€” ÏÓÔ]& {n}Fâ€” øZïö F÷Tü.'},
{{{'Ğ£ÙOAãI'},{tr=15,energy=-10,craft={11,1}},{'ÀN]CW]ÉW ûyüFõGEÉWÆ&JT.'}},{{'ÃHAANöö ~z $4'},{cash=-4,tr=10},{'ÃBG {n}CojKAÎMé.'}}},
{'sKNö yopMæÇËéBåËéd@éwû÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£ıõĞ«FÀĞ Ğ˜Ğ¥ĞşĞ˜ øĞ ÀĞ˜Ğ úıF{n}üFĞ¢&PÈLDPTæ.'},
{{{'À&Ï^BE'},{tr=14,satiety=40,mood=14},{'Ğœfö GZW^TŞ ÇÈwûÀEü.'}},{{'úQÙBrÅ'},{tr=16,mood=10},{'ÀrÅÄ*JğğiJùFĞ¢NABğ.'}}}},
{{'ıIËLÄÁË'},{'{n} {Úf|Ú+} $20pò*éL ÁÔRFûĞ¯ŞIörVãRTCW]FĞœZtCÌü.'},
{{{'ÃYÏH $20LpIHêW'},{cash=-20,tr=18},{'ıW[ÔqYCUBYf:AÅVYæIÁ+.'}},{{'÷ÒH ÚV~[è'},{tr=12,stress=8,health=-4},{'õ]ÁAuÆLíJr,îLDZEÎJğNÁFşJjeù.'}},{{'øAï@He'},{tr=-8},{'õAqfZ {g}İJÄuLiM.'}}},
{'{n}èToêNFûõjeùDZ{I|IY}FĞ—ÒrtLCNFĞ˜ ÿÁw ÊNAhCQA ÊJFĞœÜtNJò,BhØQ?ü'},
{{{'õHKfwÑGAT'},{cash=28,tr=10},{'{n} {Á|Y}CBÅCT.'}},{{'õNÎHêN'},{tr=18,mood=12,rec=1},{'ûĞ¢[ pAuOÇrFĞ£jf ÊN HLü.'}}}},
{{'ÀÁ^C*ù'},{'ıKfABH ÖBÁèÓoæOFĞ¥iLÆANÎeF{n}êo SLCNoewûşIFı ü.'},
{{{'sREÙBdÕ'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘ÕBÁOöL Á ÚFõÎ&OJYrêM.'}},{{'÷EÙV~S Á {n}'},{tr=14,stress=-4},{'Ğ˜G&^ &ÄÈÄFıùiÆÁOMDQ.'}}},
{'õBHÄuCO[ñÁÄWçCBW~FĞ BÁDZXYVp&åFÃCTi {g}ÉAoVMKEóByà.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—+oV@QüVâ€”CMX{|}FĞ˜ Õ{|}dQFõ CGEÎ,ŞÕ[ [J.'}},{{'ıÙBêuz $2'},{cash=-2,tr=12,mood=14},{'÷ÑŠ,ÆŞÓŞ Ó+FßO[d=ÍÆCÅ&.'}}}},
{{'shUA='},{'{n}ê[-G {I|IY}APRqF÷&MA WÒ,CEÉÓoABUùFûşLB=ùiäDZÊüVâ€”AÁ {|+}.'},
{{{'ìÕÙC&Õz $14'},{cash=-14,tr=18,mood=6},{'ÀNîC&JFsGArK]ŞÖP+.'}},{{'÷IHKfOñh'},{energy=-14,tr=13,trust=3,fame=4},{'şJğFĞ‘=ÍğK GVG óW@e^ .'}}},
{'{n}ñIQPR:C&MVíÅ,BYL WÈFøZ@*QPTSÄWçMF{ú|ú+}CÅ&^Au.'},{{{'õ '},{tr=15,mood=18,stress=-14,fame=6},{'õ=Oàe^ÄQqCOWôTÄQNÏFĞ¢ù@Jğ.'}},{{'ÀE[@HdQ'},{tr=10,cash=12,fame=4},{'ÃOW,C=DZ@ÏW,ÉÇÕOÒJJÄRT.'}}}},
}g.VIL=bz
local function b1(N)return(a.seed%97+N.cid*5+N.slot)%#bz+1 end
g.vilOf=b1
for r,o in ipairs(bz)do
g.defs['v'..r..'a']={t=o[1],x=o[2],o=o[3]}g.defs['v'..r..'b']={t=o[1],x=o[4],o=o[5]}end
g.add({quarrel={t={'÷'},x={'{n}İÓojÅLDZÚE@QeFúM@QeVG-GBë[ {|}ACW@F÷W@dJÆA,îP[^Gÿ.'},
more={{'şWVMQeVWA WÊV~GÇöÉ ~ÆANÎJ.'},{'Ğ“],ÉCïJr^ {S|Á} FĞ¨BI[Cï+.'},{'ıfdhwã-GKf EÒU,PêGEÉpJ.'}},
o={{{'úÑŠUHeCI'},function(b,i)local O=D(10)<=4+M((b.stats[5]or 5)/2);if not O then g.cold(i)end;return g.fx(b,O and{tr=4,stress=2}or{tr=-12,stress=5},i)..(O and d(' sïJrLOóJ ÇÈ.')or d(' ìW G=~ ä:CW]pCW].'))end},
{{'úQÙ Ê ä'},function(b,i)g.cold(i);return g.fx(b,{tr=-20,stress=-3,mood=-4},i)end,{'÷MXTdWjTSLjQ~FĞ¢N ÏÓ.'}},{{'şHPRH'},function(b,i)g.cold(i);return g.fx(b,{tr=-7},i)end,{'Ğ˜T[Aq GäKÇVÓHLjhJÊ=Ë.'}}}},
peace={t={'À&éqU'},x={'ß YZAÍKNCo {n}LêQtÕîÊFûĞ“ÉWVâ€”Ô]& {|+}Fâ€” Ğ¯ {&Á|&ÜY} Wü.'},
o={{{'÷H ÚLAH W~'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯WÈPMXJr ÈéF÷ÑŠJğ.'}},{{'À&HLôÜU,îOUH'},{tr=8,stress=-3},{'Ğœ ÚVXGdpT.'}}}},
})function g.cold(i)local m=i.key and g.vil[i.key];if m then m.q=a.elapsed or 0 end end
local function dB()local n,H=s.S(a.hero),a.elapsed or 0
if not n or not a.Social or H<g.vnext or a.noEvents then return end
local a2=a.Social.townPeople(n)
if#a2==0 then return end
local aI=D(#a2)for r=1,#a2 do
local N=a2[(aI+r)%#a2+1]local bJ=n..':'..N.slot
local m=g.vil[bJ]or{s=0}local i={n=N.name,f=N.fem,c=n,key=bJ}local aK
if m.q then aK=H-m.q>=21 and'peace'or nil;if aK then m.q=nil end
elseif m.s==0 and N.trust>=30 then aK='v'..b1(N)..'a';m.s=1
elseif m.s==1 and N.trust>=60 then aK='v'..b1(N)..'b';m.s=2
elseif m.s>=1 and N.trust>=45 and D(60)==1 then aK='quarrel'end
if aK and g.push(aK,i)then g.vil[bJ]=m;g.vnext=H+14+D(14);return end
end
end
local function am()g.q,g.done,g.vil,g.vnext,g.workDay,g.workMsg={},{},{},20,-1,nil
g.rng=1+(a.seed or 1)%99991
end
x.reg('scenes',{reset=am,day_step=function(b)g.workMsg=nil
if not s.S(a.hero)or(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then return end
local C,K=a.future(1)for y,h in ipairs(bs)do if h[1]==K and h[2]==C then g.push(h[3],{c=s.S(a.hero)})end end
end,week_end=function(b)if b.alive and(a.EduLaw and a.EduLaw.prisonDays or 0)<=0 then dB()end end,extra=function()return{q=g.q,v=g.vil,n=g.vnext,w=g.workDay,r=g.rng}end,
setExtra=function(B)am()g.q,g.vil,g.vnext,g.workDay,g.rng=B.q or{},B.v or{},B.n or(a.elapsed or 0)+7,B.w or-1,B.r or g.rng
for r=#g.q,1,-1 do local l=g.q[r];if type(l)~='table'or not g.defs[l.k or'']then table.remove(g.q,r)elseif not l.a then l.a={}end end
end,screens={scene=c6,season_work=c8},})
end
do
local a=x.V
local M,S,A,V,J,aX=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp,x.math.abs
local d=a.L
local s,F,g=a.World,a.Hero,a.Scene
local D=g.dice
local function L(o)return d(o[1],o[2])end
local function H()return a.elapsed or 0 end
local t={}a.Odds=t
local u
local function bd()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
u=bd()function t.get()return u end
local function aO()local b=a.person;if b and b.name then local I=(b.birthY or 0)*400+(b.m or 1)*31+(b.day or 1);if u.w and u.w~=I then u=bd()end;u.w=I end;if not u.b and b and b.stats then u.b={};for c=1,6 do u.b[c]=b.stats[c]or 5 end end;return u.b or{5,5,5,5,5,5}end
function t.s(c)local b=a.person
local e=b and b.stats and b.stats[c]or 5
if not b then return e end
if c~=5 and(b.energy or 50)<20 then e=e-1 end
if c<=3 and((b.illness or 0)>=2 or b.inj)then e=e-2 elseif(b.illness or 0)==1 and c<=2 then e=e-1 end
if c<=2 and(b.satiety or 50)<15 then e=e-1 end
if(c==4 or c==6)and(b.stress or 0)>=80 then e=e-1 end
return J(e,1,10)end
local bw={{'fist',1,5,{'Ğ¢Á '},{'[ÖAdC=Ü^ÄQNH'}},{'pack',1,6,{'õö'},{'ÅTiÜR ÿÁ 10æ,OÇM yã'}},
{'glare',1,7,{'Ğ¢Á '},{' ö ÿ: +12'}},{'wind',2,5,{'õGEKU'},{'TAIÿQ^ 8dERd=Í'}},{'hard',2,6,{'Ğ—'},{'ÌyQA]Zqä'}},
{'nine',2,7,{'ş '},{'ÚEZIRÁdRqVIË yã'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'JUKçOÈCp~LòÛT'}},{'duck',3,7,{'Ğ£Á'},{'WAdöi[ÁeÄÿ'}},{'trace',4,5,{'Ğ‘ '},{'OuHejfÍ^ 10'}},
{'learn',4,6,{'Ğ‘ '},{'qÁY×RAOGI×XdRq'}},{'law',4,7,{'Ğ—+Gp~+'},{'ÄÿPI@QLKÁjfÍ'}},
{'charm',5,5,{'ş '},{' ö ÿ: +10'}},{'trade',5,6,{'Ğ¢ '},{'Ó@iRö ÿÁKeöÄuH'}},{'name',5,7,{'Ğ“ '},{'çRTH×RÁAOGI×XdRq'}},
{'eye',6,5,{'Ğ“-'},{'MMAæIóLd GÜ'}},{'sense',6,6,{'Ğ¨GZR]'},{'+Au^[öOÏA]Zqä'}},{'deft',6,7,{'ßÓà]H'},{'IÌÈBY^ÄQNHd=Í'}},
}t.PERK=bw
function t.has(az)return u.k[az]==true end
function t.level()aO();return u.l,u.x,40+u.l*30,u.f end
function t.xp(e)if not a.person or not a.person.alive then return end
aO();u.x=u.x+A(0,V(e))while u.l<18 and u.x>=40+u.l*30 do
u.x=u.x-(40+u.l*30);u.l=u.l+1;u.f=u.f+1
local m=d('Ğ£ ')..u.l..d('! ĞœTÉÙî]ZïUwûşYüVûĞ oü.')a.log(d('ú'),m);t.said=m;u.up=1
end
end
function t.canLearn(k)if u.k[k[1]]then return false,d('Ğ£ .')end
if(a.person.stats[k[2]]or 0)<k[3]then return false,d('ø: ')..a.lower(F.statNames()[k[2]])..' '..k[3]..'.'end
if u.f<1 then return false,d('øQP~iïUFĞ˜KÁîiEf.')end
return true
end
function t.learn(k)local O,K=t.canLearn(k);if not O then a.err=K;return false end
return x.tx(function()u.k[k[1]]=true;u.f=u.f-1;u.up=nil;a.log(d('ú'),d('ø]ZïUw')..L(k[4])..'.');return true end)end
local cH={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'ş ÿ'},{'Ğ—'}}
function t.nick()local b,aa=a.person,1
for c=2,6 do if b.stats[c]>b.stats[aa]then aa=c end end
local ao=a.Street and a.Street.get()or{};local cL=a.Ring and a.Ring.get()or{}if(cL.w or 0)>=8 then return d('Ğ‘ù')elseif(ao.rep or 0)>=50 then return d('Ğ“EXiJù')elseif(ao.jobs or 0)>=12 then return d('Ğ¢')end
return L(cH[aa])end
local bv={{''},{'TJ]H'},{''},{''},{''},{''}}local function aE(_,a6,dl,de)local e,as=_,{}for y,z in ipairs(a6)do
local o,ar=z[1],z[2]if z.k then o,ar=(t.s(z.k)-5)*z.w,bv[z.k]end
o=V(o);e=e+o
if o~=0 then as[#as+1]={o,ar,#as}end
end
table.sort(as,function(i,af)if aX(i[1])==aX(af[1])then return i[3]<af[3]end;return aX(i[1])>aX(af[1])end)return V(J(e,dl or 3,de or 92)),as
end
t.calc=aE
function t.why(as,e)local E={}for c=1,S(e or 3,#as)do E[#E+1]=L(as[c][2])..(as[c][1]>0 and' +'or' -')..aX(as[c][1])end
return table.concat(E,', ')end
local function aZ(n)return a.Politics and a.Politics.getFame(n)or 0 end
t.fame=aZ
function t.fameWord(n)local e=aZ(n)return e>=50 and d('  ö')or e>=15 and d('AuÔ] ÓE')or e>-15 and d('@OÏDZ+ö')or e>-50 and d('AuÔ]KT')or d('@ Òrde')
end
function t.caught(n,_)local b,E=a.person,s.Cities()[n or 0]local ao=a.Street and a.Street.get()or{cop={},heat={},rep=0}local dg=a.Street and a.Street.heat(n)or 0
local v=aZ(n)return aE(_,{{((E and E.d and E.d.safe or 5)-5)*4,{'ÚAÔEÒ'}},
{dg/4,{' ÿ'}},{ao.cop[n or 0]and-18 or 0,{'uG Õf'}},{v<0 and-v/6 or-v/10,v<0 and{'+CY@'}or{'ÚICY@'}},{-F.craftLevel(b,24)/8,{''}},{-(ao.jobs or 0)/4>-8 and-(ao.jobs or 0)/4 or-8,{''}},
{t.has('trace')and-10 or 0,{' '}},{(F.trait(b,'scar')and 5 or 0)+(F.trait(b,'lame')and 4 or 0),{'&Q+AÜTH'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function t.talk(n,_,dz)local b=a.person;local v=aZ(n)
return aE(_,{{k=5,w=5},{k=4,w=1},{v/4,v<0 and{'+CY@'}or{'ÚICY@'}},{t.has('charm')and 10 or 0,{' '}},{(dz or 0)/3,{''}},{a.Items and a.Items.hasItem(4)and 4 or 0,{'ö'}},
{F.trait(b,'scar')and-4 or 0,{''}},{F.trait(b,'record')and-4 or 0,{''}},},3,95)end
function t.scare(n,_)local b=a.person;local v=aZ(n)return aE(_,{{k=1,w=4},{k=5,w=2},{-v/3,v<0 and{'+CY@'}or{'@Cà*ötÖ'}},
{(a.Street and a.Street.get().rep or 0)/3,{'^iJù'}},{F.craftLevel(b,24)/8,{''}},{F.trait(b,'scar')and 6 or 0,{''}},{t.has('glare')and 12 or 0,{'Á '}},},3,95)end
function t.fight(_,dq)
local b=a.person
return aE(_,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{F.craftLevel(b,24)/4,{''}},{b.inj and-15 or 0,{''}},dq},4,94)end
function t.run(_)return aE(_,{{k=3,w=4},{k=2,w=4},{a.Maim and(a.Maim.has(a.person,'blind')and-40 or a.Maim.has(a.person,'leg')and-25)or 0,{''}},{F.trait(a.person,'lame')and-20 or 0,{''}}},5,95)end
function t.sneak(_)return aE(_,{{k=3,w=5},{k=6,w=3},{t.has('soft')and 12 or 0,{' '}},{F.trait(a.person,'lame')and-8 or 0,{''}}},5,95)end
function t.prey()local b=a.person
return V(J(100-(t.s(5)-5)*9-(t.s(1)-5)*6-(t.s(6)-5)*4-F.craftLevel(b,24)/3-(a.Street and a.Street.get().rep or 0)/2+(F.age(b)>=60 and 20 or 0),20,190)*(t.has('sense')and 0.6 or 1))
end
function t.hit(e)return D(100)<=e end
local cC=3
function t.cap(c)local ai=F.age(a.person)local e=S(10,aO()[c]+cC)if c<=3 then e=e-A(0,M((ai-42)/8))elseif c==6 then e=e-A(0,M((ai-55)/10))end
return A(2,e)end
local function bZ(c,W,e)a.log(e>W and d('Ğ ')or d('Ğ“'),F.statNames()[c]..': '..W..' â†’ '..e..'.')end
function t.grow(c,bT)local b=a.person
if not b or not b.stats then return false end
local W=b.stats[c];u.d[c]=H()if W>=t.cap(c)then u.p[c]=S(u.p[c],60);return false end
u.p[c]=u.p[c]+A(1,V(bT))if u.p[c]>=100 then u.p[c]=0;b.stats[c]=W+1;bZ(c,W,W+1);return true end
return false
end
function t.sink(c,bT)local b=a.person
local W=b.stats[c]u.p[c]=u.p[c]-bT
if u.p[c]<0 then
if W>2 then u.p[c]=70;b.stats[c]=W-1;bZ(c,W,W-1);return true end
u.p[c]=0
end
return false
end
function t.step(c)local b=a.person
local ai=F.age(b)
local e=(12-b.stats[c])*0.9
if c<=3 then e=e*(ai<30 and 1.2 or ai<45 and 1 or ai<60 and 0.65 or 0.4)end
if(b.illness or 0)>0 or b.inj then e=e*0.4 end
return A(1,V(e))end
local ba={{{'Ğ“&LjÈ'},{'Ğ“C[YrBN]FÃIP+PGRo yRUù.'},16},
{{'Ğ‘AÇÔE['},{'÷ÈdóJ ÚtjØ,K=ÍLi@äU.'},18},{{'Ğ¢ULjàÈ'},{'Ğ¢&jàMAAVQÁiêÈ.'},14},
{{'ıULp[à'},{'Ğ˜B* ĞÉÍOFĞ¢NÉ +QVXã.'},8},{{'Ğ¢I=ËæÇ'},{'ìCIJKNF÷&ÎJ *VGpPNÎe.'},8},
{{'ßö[HpBÏùé'},{'÷EjÎÉChJpKEÚFşEğÁáGAqChpAé.'},8},}function t.train(c)local b=a.person
if u.t==H()then a.err=d('ßCS @owIRACÜ.');return false end
if b.inj and c<=3 then a.err=d('÷+åYÉyoZI.');return false end
if b.energy<ba[c][3]+10 then a.err=d('øQCFìor.');return false end
if b.stats[c]>=t.cap(c)then a.err=d('Ğ­GABhFş=ZG=~ON@H.');u.d[c]=H()end
if not a.Week.spend(60)then return false end
return x.tx(function()u.t=H();b.energy=b.energy-ba[c][3]local e=t.step(c)if c==4 then u.bk=u.bk+1 end
if c<=2 then b.satiety=A(0,b.satiety-5)end
t.xp(3);t.said=L(ba[c][2])..(t.grow(c,e)and' '..F.statNames()[c]..d(' Á!')or'')
return true
end)end
function t.read(e)u.bk=u.bk+(e or 1)end
function t.knows()local b=a.person
local e=A(t.s(4)*10+(t.has('trade')and 15 or 0),t.s(4)*6+S(40,u.bk*2),F.craftLevel(b,9)*2+30,F.craftLevel(b,11)*2+30)return e>=70 and A(5,45-V((e-70)*0.8))or nil
end
function t.guess(e,bV)local l=t.knows()if not l then return nil end
local a0=e*(100+(a.roll(bV or 1,977,2*l+1)-l-1)/2)/100
local z=a0>=400 and 50 or a0>=80 and 10 or a0>=20 and 5 or 1
return A(1,V(a0*(100-l/2)/100/z)*z),A(2,V(a0*(100+l/2)/100/z)*z)
end
function t.birthday(b)local ai=b.age or F.age(b);aO()local function U(c,aI,c9)if ai>=aI and(ai-aI)%c9==0 then
if H()-(u.d[c]or 0)<60 and D(2)==1 then a.log(d('Ğ“'),F.statNames()[c]..d('wSŞRJBNhiIÜUé.'));return end
if b.stats[c]>2 then local W=b.stats[c];b.stats[c]=W-1;bZ(c,W,W-1)end
end
end
U(1,46,4);U(2,48,4);U(3,50,5);U(6,58,6);U(4,74,6)end
local function a8(b)if not b.alive or not b.stats then return end
aO()if(b.illness or 0)>=2 then t.sink(1,12);t.sink(2,18)end
for y,l in ipairs(b.ail or{})do if(l.s or 1)>=2 then t.sink(2,6);t.sink(1,4);break end end
if b.satiety<12 then t.sink(1,8)end
for c=1,6 do if b.stats[c]>aO()[c]and H()-(u.d[c]or 0)>(c<=3 and 70 or 180)then t.sink(c,c<=3 and 5 or 2)end end
end
local cP={{'ÇV[VE,AuPuöe'},{'ÌEHVR],tZÌ'},{'XÈVMÛËVÌVË '},
{'qZWV+QZùfVÁ'},{'@ qäŞM@öL qä^[ö'},{'MÈALIVfZJ'}}local function c7(j)local b=a.person
local bN=F.statNames()for c=1,6 do
a.card(8,j,464,70)a.bold(18,j+5,bN[c]..' '..b.stats[c],190,19)a.text(206,j+7,b.stats[c]>=t.cap(c)and d('')or d(' ')..t.cap(c),90,16)a.text(300,j+7,L(ba[c][1]),166,15,true)
a.box(18,j+32,270,12);a.ink(20,j+34,M(266*J(u.p[c],0,100)/100),8)a.text(18,j+48,L(cP[c]),272,14)a.btn(300,j+28,166,39,b.stats[c]>=t.cap(c)and d('sNóH')or'+'..t.step(c)..'%',function()t.train(c)end)j=j+72
end
a.wrap(t.said or d('Ğ AKfV1ÄuFĞ¢WCYQŞ QVÌyÜLÔW[.'),j+2,444,20,2)
end
local function c4(j)local b,bN=a.person,F.statNames()local i,af=a.pager(610,#bw,6)for c=i,af do
local k=bw[c];local bP=u.k[k[1]]a.card(8,j,464,62,function()t.learn(k)end)if bP then a.box(11,j+3,458,56);a.box(12,j+4,456,54)end
a.bold(20,j+7,(bP and'â— 'or'â—‹ ')..L(k[4]),270,20)
a.text(296,j+9,bP and d('')or bN[k[2]]..' '..b.stats[k[2]]..'/'..k[3],168,16)a.text(20,j+35,L(k[5]),440,16)j=j+66
end
end
local function c_()local b=a.person;local dj,B,bO,bF=t.level()a.header(d('Ğ '),t.nick()..d('ziEf ')..dj..d(' Â·  ')..B..d('  ')..bO)
a.box(16,72,448,14);a.ink(18,74,M(444*S(B,bO)/bO),10)a.wrap(d('úKö×Ì*,CÒÈ,LÖLdFĞ£EfŞÖ@QPTiïUF÷]ÌËw')..bF..'.',94,444,21,2)
a.tabs({d('Ğ¢qUEÈ'),bF>0 and d('Ğ£: ')..'+'..bF or d('Ğ£')})if a.filter==1 then c7(208)else c4(208)end
a.bottom(a.back)end
x.reg('odds',{reset=function()u=bd();t.said=nil end,week_end=a8,
extra=function()return u end,setExtra=function(B)u=bd();for c,o in pairs(B or{})do u[c]=o end end,deal_cards=function(aY)aY[#aY+1]={d('Ğ o:iEf ')..t.level()..(u.f>0 and d('zî]ZïU!')or''),function()t.said=nil;a.open('train',u.f>0 and 2 or 1)end}end,
screens={train=c_},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,aS,aq,F,X,g=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not g then return end
local D,cs=g.dice,g.say
local f={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=f
local cE={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local cB={{'õ'},{'ø'},{'÷Ñ„'},{'ı'},{'Ğ—'},{'Ğ'},{'õ'},{'Ğ›'}}
local function L(o)return d(o[1],o[2])end
local function H()return a.elapsed or 0 end
function f.kidAge(c)return M((H()-c.b)/365)end
local function aM(B)return a.year-B.by end
local function bX(ar,an)local m=ar:match('%S+$')or''if a.ru then
local _=m:gsub('Ğ°$','')
if _:match('Ğ¾Ğ²$')or _:match('ĞµĞ²$')or _:match('Ñ‘Ğ²$')or _:match('Ğ¸Ğ½$')then m=an and _..'Ğ°'or _ end
local b8=m:match('^(.*)ÑĞºĞ¸Ğ¹$')or m:match('^(.*)ÑĞºĞ°Ñ$')if b8 then m=b8..(an and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return m
end
f.surname=bX
local function bh()local b=a.person;return b.housing~='none'and b.homeCid==s.S(a.hero)and s.S(a.hero)or nil end
function f.together()return f.p and f.p.st>=2 and f.p.cid==s.S(a.hero)end
local function a7()local P={};for y,c in ipairs(f.kids)do if not c.away then P[#P+1]=c end end;return P end
f.atHome=a7
g.ext.love=function(y,o)if f.p then f.p.love=J(f.p.love+o,0,100);return d('Ğ‘ ')..(o>0 and'+'or'')..o..'.'end end
g.ext.bond=function(y,o,i)local c=f.kids[i.k or 0];if c then c.bond=J(c.bond+o,0,100);return c.n..d(':  ')..(o>0 and'+'or'')..o..'.'end end
g.ext.kidcraft=function(y,o,i)local c=f.kids[i.k or 0];if c then c.craft=o end end
g.ext.kidedu=function(y,o,i)local c=f.kids[i.k or 0];if c then c.edu=A(c.edu or 1,o)end end
g.ext.away=function(y,y,i)local c=f.kids[i.k or 0];if c then c.away=true end end
function f.canCourt(N)local b=a.person
return not f.p and N.trust>=45 and F.age(b)>=18 and math.abs(N.age-F.age(b))<=20
end
function f.court(N)local b=a.person
if not f.canCourt(N)then return false end
if b.cash<4 then a.err=d('ßANA]ÁDT $4.');return false end
if not a.Week.spend(120)then return false end
return x.tx(function()b.cash=b.cash-4
local O=D(100)<=20+N.trust/2+(b.stats[5]or 5)*4-(F.trait(b,'scar')and 8 or 0)if not O then
g.ext.tr(b,-4,{n=N.name})a.Social.lastLine=cs({'{n}iQewûĞœÜCAé ÓEFÀH *LPØQeüFşÇ ùY,AN Gä.'},{n=N.name})
b.mood=J((b.mood or 60)-6,0,100)return true
end
f.p={n=N.name,f=N.fem,cid=N.cid,by=a.year-N.age,role=N.role,craft=N.craftId,love=35,st=1,seen=H()}a.log(d('÷'),N.name..d(':BN]Cô[U.'))g.push('love_first',{n=N.name:match('^%S+')or N.name,f=N.fem,c=N.cid})
a.screen='scene'return true
end)end
local function bL(dw)local k=f.p
if not k then return end
local e=k.n
f.p,f.due,f.want=nil,nil,false
for y,w in ipairs(aq.contacts)do if w.name==e then w.trust=S(w.trust or 14,25)end end
a.log(d('÷'),e..': '..dw)
end
local function b7(an,aL,ar)local C,K=a.day,a.current()local c={n=ar,f=an,b=H()-aL*365,by=a.year-aL,m=K,d=S(C,28),bond=aL>0 and 35 or 60,done=aL,edu=1}f.kids[#f.kids+1]=c
f.due,f.want=nil,false
a.log(d('÷'),d('õCZÊN H ')..ar..'.')
return#f.kids
end
local function cq(an,r)return L((an and cB or cE)[(r-1)%8+1])end
local function cj(an,aI)for r=0,7 do
local e,b0=cq(an,aI+r),false
for y,c in ipairs(f.kids)do b0=b0 or c.n==e end
if not b0 then return e end
end
return cq(an,aI)
end
local function dD()return{{{'Ğ“HğiJùz $40'},function(b,i)if b.cash<40 then a.err=d('ø $40.');return false end
f.p.st=3
for y,w in ipairs(aq.contacts)do if w.cid==s.S(a.hero)then w.trust=J((w.trust or 14)+6,0,100)end end
return g.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},i)end,{'Ğ“ÅURiÎA *qVÁÿL ÁMOé&JrVE^JÄ EÌ.'}},
{{'Ğ uHeA]Áz $5'},function(b,i)if b.cash<5 then a.err=d('ø $5.');return false end
f.p.st=3
return g.fx(b,{cash=-5,mood=18,stress=-12,love=14},i)end,{'Ğ§TUK@CE,ÆBNhÛJ JÉFsGOóPÌ ÇÈ.'}},
{{'Ğ•ÿÁOÚ[H'},{love=-8},{'ûĞ¥EVâ€”Ô]& {n}Fâ€” Ğ¯ {ï|ïY} [HL×Íü.'}},}end
g.add({love_first={must=true,t={'õ Á'},x={'ìÉJ^ÄuVANÎJrV~[ uJ Ñ„+&F{n}×M@QİÔE {c},İKQR]^æÖÍCILİ GVãSdoeFßiDGÆCoİÿHe.'},
o={{{'ÀE]ÙtKN'},{love=8,mood=14,stress=-10},{'ûşpIüVâ€”CMXJÉPFÃIdWiäCS.'}},{{'Ğ uMXHPCğÁVM H'},{love=12,stress=-6},{'{n}CQLÆŞ]o YF÷ÅZÇTPMXWrC ÁÈ.'}},
{{'Ğ uïÙ'},{love=10,mood=16},{'÷GEOEAB~FìOóJVMKQ.'}}}},wedding={must=true,t={'÷'},x={'{n}CGoiP+LÔ]&,ÆPÌIà@rwûĞœ ÁòCFş@ *L^Í,AdÛü.'},o=dD},
quarrel_money={t={'Ğ S]PKfí'},x={'ßCGyCQF{n} {à*|à*Y}K@×XwûĞ£^PHÆCÓoeFĞ¢ ÓH +,C~=~CGo y?ü'},
o={{{'÷HLOà*HAïR'},{love=7,stress=4,craft={11,1}},{'ßJPÕLÄQqtYIAC*EB=G.'}},{{'ú[H $10^ ÓR]'},{cash=-10,love=10},{'{n}jåtØÁjuWV~GEZ{*|*Y}t AqÁ.'}},
{{'Ğ¥WÎHKNö'},{love=-14,stress=-4,mood=-8},{'şNŞ@JYrFĞ§UHèWrA]Á,îjå.'}}}},quarrel_time={t={'Ğ¢DZ@QtÛ'},x={'Ğ£PRAGE×F{n}^Ö@Q S *q~FûĞ¯Æİ hFĞ¯İ GVG×S@&@öC ]B=Gü.'},
o={{{'úØHepItÛ'},{love=14,stress=-10,energy=10},{'Ğ¦KfDãSÆCàWrFĞ­GLdWCuH.'}},{{'úÑŠUHVIÄS×Ì*'},{love=2,stress=3},{'{n} È@QFøB=GğÁ äOçJ^æöO[=Í.'}},
{{'ûø^à+ü'},{love=-12,mood=-5},{'Ğ˜BI[,Æ^åJF÷ÒJjåtîà.'}}}},partner_ill={t={'Ğ–'},x={'{n} {XÌy|XÌyY}wWÔàVoÆFû÷ÅİÁüVâ€”Ô]& {|+}L EQÄÕ.'},
o={{{'s@HAIåz $9'},{cash=-9,love=12},{'õIİOEÈVÏÎLAu Ú.'}},{{'÷ÒHîåéCÅ'},{energy=-28,stress=8,love=15,craft={12,1}},{'ß qHöî óCFì GZÎJ,C.'}},
{{'s+ÒHeVGİÁ'},{love=-15,mood=-6},{'ÀEWFø {n} {XU|XUY}VGèTAF÷hM.'}}}},partner_offer={t={'Ğ¥EÍZïG'},x={'{n}KNoBrÅwC*AjRNÕö,Kf ÓE,îBNjeù^KÇSêùCIËFûĞ¯ÆOhVJCMäü.'},
o={{{'ûsóVCIörü'},{cash=26,love=4,stress=8},{'ĞœeùÉ J^òÍLBrÛFÀrÛdJ Í.'}},{{'ûúü'},{love=8,mood=6},{'ÀrÅO@T^jÈZåRF{n} {Åq|ÅqY}^DÄHt=ÍVã^Ú.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {q|qY}FøAEdÆİ×Ì.'}}}},partner_day={t={'Ã*K*'},x={'ßCGyCMNHLKçCçàF{n} {+e|+Yr}LCÅ&CLë:OUZJÉVM~CSKf?'},
o={{{'şØHO[Ez $7'},{cash=-7,love=14,mood=10},{'Ğ£í[JFsÏwÑGdKfV~[ÉANO&Jr.'}},{{'Ğ§RTè+HeVGpJ'},{love=5,mood=4},{'ûĞ¯ GZ{X|XY}Vâ€”CïÁe {n}Fâ€” ÀEGpÓÊWrCçãü.'}},
{{'ûşfOÈ?ü'},{love=-6,mood=3},{'÷çàpJFúÎOGğÁ-*ÈpJCT@.'}}}},leaving={must=true,t={'ÀØAM'},quiet=true,x={'Ğ§Å[CGoiKNFûĞ¯DZörVâ€”Ô]& {n}Fâ€” ÀEG ÒrKTD~SDQFşZ~[ tÛü.'},
o={{{'ÀEÙPØHe'},function(b,i)if f.p and D(100)<=40+(b.stats[5]or 5)*4 then f.p.love=32;f.p.seen=H();return d('Ğ§Å[ANÎe^ MÑ„FĞ­GOhU×,LÉPáG +Q.')end
bL(d('d=ÍÆAïR.'));b.mood=A(0,(b.mood or 50)-25);b.stress=J((b.stress or 0)+18,0,100)return d('şNpÖYr ÏÓFĞ¢pÖ@öV~[ qÍT.')end},
{{'sÅtÜRÄÅ['},function(b,i)bL(d('IØJrO-ÚE.'));b.mood=A(0,(b.mood or 50)-15)return d('ßC*ùÉÔ]&JPOSÒFsdAq.')end}}},
expecting={must=true,t={'øudQd=Í'},x={'{n}dNÁA ÇÕLÔ]&ÆCIFıPULJæAÜ,AI ÿÁCà*Q,îAtZGTC*Q T.'},
o={{{'úHL *ù@H^ ÕÜ'},{love=14,mood=22,stress=-8},{'÷hCUORåJFìORåJAŞQ.'}},{{'÷IjRNÙê='},{love=10,energy=-12,craft={4,4}},{'ı=òåQeÄHAÌFÃGæqM.'}},
{{'À&+HeVGCIT'},{love=12,stress=-6},{'ûĞœZGäüVâ€”Ô]& {n}Fõ]ÁdHe yã.'}}}},born={must=true,t={'Ğ˜'},x={'øVê&ÚVZpKNöFsGæ&V*~CNoVG {S|Á}×JÆAqFúØWrèÛHL.'},
o=function(y,i)local P={}for r=0,1 do
local e=cj(i.f,(i.i or 1)+r*3)P[#P+1]={{e,e},function(b)b7(i.f,0,e);b.mood=J((b.mood or 60)+25,0,100);if f.p then f.p.love=J(f.p.love+10,0,100)end;return d('Ğ¢NAtZH ')..e..d('F÷HAdJóÔDGDZQ.')end}
end
return P
end},adopt={must=true,t={'Àö'},quiet=true,x={'şJËê&ÚVäyËZE@Ï,K@ùHB YF{n}V{m} Q,ÆCÅ&^Au^ETw{|+}ÄULÇÍËBE]LCNGño.'},
o={{{'s[HLRÇfL [H'},function(b,i)if b.cash<25 then a.err=d('ßdÛLPÒDT $25.');return false end
b.cash=b.cash-25
local r=b7(i.f,i.m,i.n);f.kids[r].craft=6
b.mood=J((b.mood or 60)+18,0,100)return cs({'Ğ§ëÄuBE]OFĞ§ëK@ {n} {E|EY}wûĞiAutÛ H q=?ü Ğ‘ÛLPÒ[PÌJrA $25.'},i)end},
{{'Ğ£Ï:É ÿÁDZSG'},{stress=5},{'ÀE]pCTCÎOOFìÆPNÎJr.'}}}},k1={t={'À '},x={'{n}CGo,KNórpA *UÎ,CÅ&^PTLAÇŞMQ ÇÕ.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§QZíLA ÇÈFsG ÿÁ×K@ùH.'}},{{'şHtÏ {Å|Å}'},{bond=5,mood=12},{'{n} {ÚÁ|ÚY}tP+L {[&|[&Y}OÆ YÚö:jÁ.'}}}},
k3={t={'øTòÍ='},x={'{n}Ô&L ÁAuÆOLïUVİGæ&~FşiIKy~,tAIå ÿÁK=Í.'},
o={{{'Ğ‘óHpAIz $10'},{cash=-10,bond=8,energy=-14},{'õIèAB=GONBóFĞ£J.'}},{{'şH yMR]LCÈ'},function(b,i)if(b.meds or 0)<1 then a.err=d('Ğ›MR@DQ.');return false end;b.meds=b.meds-1;return g.fx(b,{bond=8,stress=6},i)end,{'ı×Q {n} {E|EY}İpIFĞ›AE^CQ.'}},{{'ú@HÄLÆCH'},{energy=-30,stress=14,bond=10},{'Ğ¢&îàFßÄQÁö {n} {Î|ÎY}iAu^Byã,LÉDZÍçJJrtO.'}}}},
k5={t={'À'},x={'ûsãñùÆB[Q? sãK EÛQ? sãi^jWKf?ü {n}p[ÁñEAEpPhL^ò ÁŞQ.'},
o={{{'úçåH^ğ'},{bond=10,energy=-8,kidedu=1},{'ß &ùHArÅÉCépÛJr.'}},{{'À&@HCïËŞQ'},{bond=9,mood=8},{'Ğ¢NAeiJù +QVGñùè~WãT.'}},{{'ûìIRV+ü'},{bond=-5},{'{n} {Á|Y}CI@HiñhFúUŞçåJPÓT.'}}}},
k7={t={'Ğ¨'},x={'{n} {E|EY}Lğ ÇÍFĞ£o=CMXw&Ñ„=+tMVÌÏÈLæUPÌeA $8FĞ˜JBHOÅíQtÛVTZ*KYö.'},
o={{{'÷IHA ~z $8'},{cash=-8,bond=6,kidedu=2},{'õBNKf {n} {&Á|&Y}ddÏTw{[|[Y} GVêSDZW.'}},{{'Ğ£ÙtÛOAãI'},{energy=-16,bond=12,kidedu=2},{'Ğ‘iàJO íQFÀN]CW]dW ûGü.'}},{{'ÀHOÅíQO ÓR'},{bond=-4,cash=4},{'{n} *MQALCÅ&ğh ÊVGLÁCæUMé.'}}}},
k9={t={'Ğ óK]í'},x={'ÃBÓi {g}ÄG-GCÕJFûúCpjTOÁFúOÏDZRFúdQCGEÙüFÀÁAáGAq RAdÏT.'},
o={{{'úØÙ'},{bond=14,mood=10,cash=-3},{'À^@J Ğ“fIWFúdoe Õ.'}},{{'ßÏB ÓEK]'},{bond=2,energy=-5},{'{n} ÓoæÆòKfFĞ“fIÉELKYQAVGOU.'}},{{'õ'},{bond=-14,stress=3},{'Ğ¢&K ÏËFõDZ@*WKZûãü.'}}}},
k11={t={'Ğ§ '},x={'÷ÚUèÁ {v}piÓFs+ ÇM WV~yT×GV {|+}CÅ&ÆAT@GVCÉ].'},
o={{{'õïRŞIÌ*HiCÚUM'},{bond=12,energy=-14,trust=4},{'ıANCÚU {|}^AAhE.'}},{{'ÃYÏH $4LOS]&H'},{cash=-4,bond=6},{'ìUWrwWÈdJKñh~K]ÈV~GIdyQ.'}},{{'ßMXH'},{bond=-10,stress=4},{'{n}d=ÍDZ{e|Yr}FĞ­GÆPTL G äVG ûZ{I|IY}ü.'}}}},
k13={t={'ûìDãSÆOUÛQü'},x={'şNpÖ*VXÆ ÏÓFßKNdÛMwûøAÓÙüF{n} {E|EY}pPT yGL ÊNCÊQeAÍ .'},
o={{{'sÎHOKNCïÎöpÕ'},{bond=10,mood=8},{'Ğ§ëÄupMANÎYrCLIfËéPMéL &~.'}},{{'úØÙAO~'},{bond=4},{'ıiÎ {n} {Í|Y} {|Û}L {MX|MXY}wûĞ¨DãSü.'}},{{'÷HKNCBQ='},{bond=-12,craft={4,1}},{'Ğ¢NDQKNLDQ×S]I.'}}}},
k15={t={'ı '},x={'{n}CGoCAéPTS EØFûĞœÜOI qHFĞ£o= @JVÛRN ÁV DZ+öFĞ¢ò {I|I}?ü'},
o={{{'Ğ£ÙeK=ZÂ· $45'},{cash=-45,bond=10,kidedu=3},{'ÀrÛLiàJÿèÓOCq[FõòÚİrPAf.'}},{{'õHAC]Á qïW'},function(b,i)
local aa,ah=8,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
local c=f.kids[i.k or 0];if c then c.craft,c.lv=aa,A(12,M(ah*0.5))end
return g.fx(b,{bond=12,energy=-8},i)end,{'ÀN@×Ì*ÉYæ&]FìOØôJ Á^ATZïG.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n}Dhö {Ó|ÓY}jåVOG {MX|MXY}wûĞ‘BHA íQü.'}}}},k18={t={'Ğ§Å[iKN'},x={'{n} {W|WY}AÿFĞœW,îæUL GCBE] {|Y}FûĞ¯dBHFÀI[ü.'},
o={{{'şH $30^tE'},{cash=-30,bond=14,away=1,mood=-4},{'siÁFì ÿÁtSjJVäİGCÛÑ„Ç.'}},{{'úHLŞRÙ'},{bond=8,away=1,mood=-6},{'şÛC*WCTÄu.'}},{{'sEÙPØHe Ú'},{bond=-2,mood=4},{'{n} {Øe|ØYr}FĞ§Å[CGoOæE@Hö,ñIË.'}}}},
k_letter={t={'ÀrÅŞ {g}'},x={'sNC*AEF{n}BQP×ÌÊ,Pê+ÊCAÚ^KLjCECI@QVÚE JÉ.'},
o={{{'úQÙKJËBrÅ'},{bond=8,stress=-8},{'ì ÓÊJ^H &CEÈFìW ÍHCIUù.'}},{{'À $10'},{cash=-10,bond=7},{'Ğ§ëjeùKfANÎJrwûıCB=Gü.'}},{{'s@HAÔR'},{bond=10,mood=14,energy=-5},{'{n} {&|&Y}^K@KL {àU|àUY}ğÁVGC&W.'}}}},
k_help={t={'sÅÿŞKQ'},x={'{n}æYÁ^CGêNFûĞ¢ {~é|~é}jfA+ùH QFøCü.'},o={{{'À'},{cash=24,bond=4,mood=8},{'À&UÛHPMXWr ÇÜVãK@H.'}},{{'õH G=~^Ä'},{cash=4,bond=9,mood=10},{'Ğ§BJtOTà.'}}}},
kin_ill={t={'Ğ¢yIÛLtÛ'},x={'û{n}dyQF÷I@QP ÊüFõIAÔEZ{c}dNÁKfANÁ.'},o={{{'sYH $20^AIå'},function(b,i)if b.cash<20 then a.err=d('ø $20.');return false end;b.cash=b.cash-20;f.cure(i.n,92);b.mood=J((b.mood or 60)+4,0,100)end,{'Ğ§ëDhöèYŞÖMw{n}iZ{ÇíQe|ÇíQe}CAIFĞ—+oVÙdQ.'}},
{{'sYH yMR]'},function(b,i)if(b.meds or 0)<1 then a.err=d('Ğ›MR@DQ.');return false end;b.meds=b.meds-1;f.cure(i.n,80)end,{'sM YÄQqKFìCà*Jò.'}},
{{'ßHVGèhQOG'},function(b,i)f.cure(i.n,55);b.stress=J((b.stress or 0)+10,0,100)end,{'ûsGü ÓEÍCW]FĞ¢=~KJT.'}}}},kin_parcel={t={'sMLtÛ'},x={'Ğ¯ÿ,Po MöF{n} {W|WY}Af,AXËîÈLpÕwûø,DZÑ~TFĞœDZhËü.'},
o={{{'ßÒHîÈCI'},{rations=2,mood=14,stress=-8},{'úKJÜKÇSSFĞ¢yDZ@Q.'}},{{'úIÙAŞQ $8LBrÅ'},{rations=2,cash=-8,mood=16,stress=-10},{'şf {n} {*|*Y}VBrÅ {à*|à*Y}ñh.'}}}},
kin_help={t={'şÛİYræÖ'},x={'{n}BQdE,LáG^GI@QFõêùèMwûĞ¢CGo ETONhÜV*ÄGğÁ ÓEü.'},
o={{{'sYH $12^æEö'},{cash=-12,mood=10},{'Ğ¢ ÊN {ÆS|ÆÁ}O ùQé.'}},{{'sEÙñhOÅ'},{energy=-5,stress=3},{'sàUJpANLiFĞ£AOGè.'}}}},
kin_dead={must=true,t={'Ğ§Á+×M'},x={'{n}FÀrÅèWCP[UVMğÁATFõêNZyoBSôùŞC*ESB=G:ÉLIJ öV~[dJjfÈé.'},
o={{{'sHİRÙez $10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£jCGWd=ZöÒVãÉKÛJFı×MXÄG-GC]Á.'}},{{'ÃäCç Òr'},{mood=-16,stress=4},{'÷çåÔqY ET,têù.'}}}},
kin_house={must=true,t={'ıöŞtÛ'},quiet=true,x={'Ğ oyd=ÍDQFø*&AÔEZ{c}Bë[æö:t ÊNAFõÎ&BQ * äVG=~DGÆÉÓo^Rq.'},
o={{{'úØÙtC'},function(b,i)X.addProp(i.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'ßêeŞQÈAÍS EØFshAKç+ùH Q.'}},{{'ÀE[HLAHKf'},function(b)b.cash=b.cash+120;b.mood=A(0,(b.mood or 60)-8);return'+$120'end,{'sÕÊ=PÿDZÇÙ Wö.'}}}},
})function f.cure(e,cV)for y,c in ipairs(f.kin)do if c.n==e then c.sick=D(100)>cV and H()+20+D(30)or nil end end
end
function f.weekCost()local w=0
for y,c in ipairs(a7())do local i=f.kidAge(c);w=w+(i<7 and 2 or i<16 and 3 or 1)end
return w
end
function f.weekIncome()
local k=f.p
if not k or k.st<2 then return 0 end
local ca=false
for y,c in ipairs(a7())do if f.kidAge(c)<3 then ca=true end end
local dC=aS.meanWeeklyWage(s.Cities()[k.cid])or 20
return ca and 0 or A(1,V(dC*0.2))end
local cI={1,3,5,7,9,11,13,15,18}
local cJ={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function a8(b,Z)if not b.alive then return end
local k=f.p
local cd,cl=f.weekCost(),f.weekIncome()b.cash=b.cash+cl
local bR=S(b.cash,cd);b.cash=b.cash-bR
if Z then Z.family=(Z.family or 0)+cl-bR end
if bR<cd then
for y,c in ipairs(a7())do c.bond=A(0,c.bond-3)end
if k then k.love=A(0,k.love-3)end
b.stress=J((b.stress or 0)+6,0,100)if Z then Z.note=d('şQDZ@ÏW^ hLP.')end
end
if k then
local ck=H()-(k.seen or 0)local b9=k.cid~=s.S(a.hero)if ck>21 or(b9 and ck>10)then k.love=A(0,k.love-(b9 and 3 or 2))elseif k.st>=2 and k.love<90 then k.love=k.love+1 end
if k.love<=12 and g.push('leaving',{n=k.n:match('^%S+')or k.n,f=k.f,c=k.cid})then return end
if k.st==2 and k.love>=75 and not k.asked and f.together()and g.push('wedding',{n=k.n:match('^%S+')or k.n,f=k.f})then k.asked=H();return end
if k.asked and H()-k.asked>120 then k.asked=nil end
end
if f.due and H()>=f.due and(not k or f.together())then
f.due=nil
if g.push('born',{f=D(2)==1,i=D(8)})then return end
f.due=H()end
for r,c in ipairs(f.kids)do
local i=f.kidAge(c)for y,Q in ipairs(cI)do
if i>=Q and c.done<Q and not c.away then
c.done=Q
if i<=Q+1 and g.push('k'..Q,{n=c.n,f=c.f,k=r})then return end
end
end
end
if H()<f.gap then return end
local R={}if f.together()then for y,m in ipairs(cJ)do R[#R+1]={m,{n=k.n:match('^%S+')or k.n,f=k.f}}end end
for r,c in ipairs(f.kids)do
if c.away and f.kidAge(c)>=18 then R[#R+1]={(c.bond>=60 and b.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=r}}end
end
for y,c in ipairs(f.kin)do
if not c.sick then
local U=aM(c)>=62
R[#R+1]={U and D(2)==1 and'kin_ill'or D(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=b.home}}end
end
if#R>0 and D(3)==1 then
local l=R[D(#R)]if l[1]~=f.last and g.push(l[1],l[2])then f.last=l[1];f.gap=H()+26+D(24)end
end
end
local function dp(b)local k=f.p
if k and f.want and not f.due and f.together()and k.love>=50 and(k.f and true or false)~=(b.sex==2)then
if A(k.f and aM(k)or 0,b.sex==2 and F.age(b)or 0)<45 and D(4)==1 then
f.due=H()+250+D(25);f.want=false
g.push('expecting',{n=k.n:match('^%S+')or k.n,f=k.f})end
end
for r=#f.kin,1,-1 do
local c=f.kin[r]local i=aM(c)if(c.sick and H()>=c.sick)or(i>=70 and D(1000)<=(i-66)*2)then
if not g.push('kin_dead',{n=c.n,f=c.f,c=b.home})then break end
table.remove(f.kin,r)
if#f.kin==0 then
b.noKin=true
g.push('kin_house',{c=b.home})X.syncHousing()end
break
end
end
end
function f.heirs()local P={}for r,c in ipairs(f.kids)do if f.kidAge(c)>=1 then P[#P+1]=r end end
table.sort(P,function(i,af)return f.kids[i].b<f.kids[af].b end)
return P
end
function f.continueAs(r)local U,c=a.person,f.kids[r]if not U or U.alive or not c then return false end
return x.tx(function()local bn=A(0,16*365+4-(H()-c.b))local aL=M(bn/365)if bn>0 then
local dF=a.year
local C,K,j=a.future(bn)
a.day=C;a.date(K);a.year=j;a.elapsed=H()+bn
for dG=dF+1,j do x.emit('year_end',dG)end
end
local ai=f.kidAge(c)local m={}for ag=1,6 do m[ag]=J(M(((U.stats or{})[ag]or 5)/2+2.5)+D(3)-2,2,9)end
local ce={}if c.craft then ce[c.craft]=c.lv or 14 end
local b={name=c.n..' '..bX(U.name,c.f),sex=c.f and 2 or 1,age=ai,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=m,home=U.homeCid and U.homeCid>0 and U.homeCid or U.home,startCid=s.S(a.hero)or U.home,familyTier=U.cash>=400 and 3 or U.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=A(6,M(U.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=A(1,U.bagType or 1),tent=U.tent,skills={work=10,nav=10,drive=0,count=m[4]*4},crafts=ce,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local df,da,cT,cf=X.ownedHome,X.flats,X.bag,a.Under and a.Under.deadNpcs
for y,e in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local K=x.mods[e]if K then
if K.reset then K.reset()elseif K.unpack then K.unpack(nil)end
if K.setExtra then K.setExtra({})end
end
end
X.ownedHome,X.flats,X.bag=df,da,cT
if cf then a.Under.deadNpcs=cf end
for y,w in ipairs(aq.contacts)do w.trust=A(12,M((w.trust or 14)*0.5))end
local aJ,k={},f.p
if k and a.year-k.by<80 then aJ[1]={n=k.n,f=k.f,by=k.by};b.noKin=false;b.home=k.cid end
for ag,ak in ipairs(f.kids)do
if ag~=r then local w=aq.addContact(ak.n..' '..bX(U.name,ak.f),ak.f and d('')or d(''),b.home,0);w.trust=J(40+M(ak.bond/3),40,80)end
end
local bH=f.gen+1
f.p,f.kids,f.kin,f.due,f.want,f.gap,f.gen=nil,{},aJ,nil,false,H()+30,bH
g.q={}a.person=b
local Q=b.home
if s.Cities()[Q]and not s.Cities()[Q].ghost then a.hero=s.cityHex(Q)end
b.start=a.hero;b.startCid=s.S(a.hero)or Q
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
s.updateRoutes()X.syncHousing()if a.Past then
a.Past.before={{c.by,d('Ğ : ')..U.name..d('FşQR]İWAáG ätï.')},{a.year,d('øuhR]w')..a.dollars(b.cash)..d('V=ÁLKYC.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d('ßåWCÅGÊ=T UOZEow')..U.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d('ø]O~yU'),b.name..d(', ')..ai..d(' FĞ–İÚóQe.')..(aL>0 and d(' ÀEW Qw')..aL..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local cM={{'RqåQr'},{'ÁÊAïR'},{' '}}local function ds(b,k)local bg=s.S(a.hero)==k.cid
local a6={}local function aj(E,ay)a6[#a6+1]={E,ay}end
aj(d('õNA]Áz 2ÄV$3'),function()if not bg then a.err=k.n..d(' ÁAÔEZ')..s.title(s.Cities()[k.cid])..'.';return end
if k.day==H()then a.err=d('÷SÉiäİçJANAïR.');return end
if b.cash<3 then a.err=d('ø $3.');return end
if not a.Week.spend(120)then return end
x.tx(function()b.cash=b.cash-3;k.day,k.seen=H(),H();k.love=J(k.love+5,0,100);b.mood=J((b.mood or 60)+8,0,100);b.stress=A(0,(b.stress or 0)-10)end)
a.err=d('Ğ¥ . Ğ‘ +5.')end)aj(bg and d('s[Ez $8VIADhö')or d('ÀrÅCO[~z $8'),function()if(k.gift or-9)>H()-7 then a.err=d('s[EiZ^áGDhy.');return end
if b.cash<8 then a.err=d('ø $8.');return end
x.tx(function()b.cash=b.cash-8;k.gift,k.seen=H(),H();k.love=J(k.love+8,0,100)end)a.err=d('Ğ‘ +8.')end)if k.st==1 then
aj(d('Ğ–ÙAïR'),function()
if not bg or not bh()then a.err=d('øT =ÁAPTÔEÒ.');return end
if b.housing=='rent'and X.lease and X.lease.kind=='dorm'then a.err=d('õPÿoA]ÁÆO.');return end
if k.love<60 then a.err=d('Ğ T:D+dJH 60.');return end
x.tx(function()k.st=2;k.love=J(k.love+6,0,100);a.log(d('÷'),k.n..d('wÊN ÁAïR.'))end)end)
else
if not bg and bh()then
aj(d('s@HBëHCö['),function()if k.love<50 then a.err=d('ø+dJH 50.');return end
if b.cash<15 then a.err=d('ÀëCGo $15.');return end
x.tx(function()b.cash=b.cash-15;k.cid=s.S(a.hero);k.love=k.love-5;k.seen=H();a.log(d('÷'),d('÷BëYAÔE ')..s.title(s.Cities()[k.cid])..'.')end)end)end
if(k.f and true or false)~=(b.sex==2)then
aj(f.due and d('Ğ–Á Á')or f.want and d('Ğ¥Ï qÁM:K')or d('Ğ¥Ï qÁM:DQ'),function()if f.due then a.err=d('úØWrDh=w')..A(1,M((f.due-H())/7));return end
x.tx(function()f.want=not f.want end)end)end
end
aj(d('Ğ uØHe'),function()a.confirm(d('Ğ uØHe?'),d('õNÎHáGdQÆ=FşQPØÎeCAé.'),function()x.tx(function()bL(d('IØJr.'))end);a.screen='family'end,d('Ğ uØHe'))
end)return a6
end
local function c0()local b=a.person
a.header(d('÷'),f.gen>1 and d('~yUZ')..f.gen or nil)local j,k=72,f.p
if k then
a.card(8,j,88,94);a.Face.who(11,j+5,0.8,{name=k.n,fem=k.f or false,age=aM(k),cid=k.cid},k.love>=70 and 1 or k.love<30 and 2 or nil)
a.bold(106,j+4,k.n..', '..aM(k),360,22)a.text(106,j+34,L(cM[k.st]),360,17)a.text(106,j+60,d('Ğ‘ ')..k.love,130,17);a.box(240,j+64,226,12);a.ink(242,j+66,M(222*J(k.love,0,100)/100),8)j=j+102
for y,z in ipairs(ds(b,k))do a.btn(8,j,464,48,z[1],z[2]);j=j+54 end
else
j=a.wrap(d('ÀÖOMDQFı[tNtRQ 45,A×S]qCÄWç~Ooe ûs@H^Cô[Uü.'),j,444,24)+8
end
a.line(14,j+2,466,j+2);j=j+10
local e=#f.kids
local dt=A(1,M((570-j)/56))local i,af=a.pager(650,e,S(dt,5))for r=i,af do
local c=f.kids[r]a.card(8,j,464,50,function()f.sel=r;a.screen='kid'end)a.Face.draw(12,j+2,0.41,a.Face.kid(c),f.kidAge(c))a.bold(62,j+13,c.n..', '..f.kidAge(c),146,20)
a.text(210,j+15,c.away and d('ÁŞÒ=T')or d(''),130,16)a.box(346,j+18,90,12);a.ink(348,j+20,M(86*c.bond/100),8)a.bold(446,j+8,'â€º',22,28)j=j+56
end
local aJ={}for y,c in ipairs(f.kin)do aJ[#aJ+1]=c.n..' ('..aM(c)..')'end
if e==0 then j=a.wrap(#aJ>0 and d('Ğ : ')..table.concat(aJ,', ')..'.'or d('Ğ oyiäDQ.'),j,444,22)+4 end
local E=s.city(a.hero)if E and(E.class or 1)>=2 and e<5 and(bh()and(b.housing=='own'or(k and k.st>=2)))then
a.btn(8,S(j,592),464,50,d('õH qÁMLèö*'),function()if f.adoptDay and H()-f.adoptDay<30 then a.err=d('õèö DZåÿZIXAjeù.');return end
local v=D(2)==1
x.tx(function()f.adoptDay=H();g.push('adopt',{n=cj(v,D(8)),f=v,m=3+D(6)})end)
if g.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local b2={{'oetÛ'},{'ÓoA ~'},{'ÿ'},{'UNoQ'}}local function c3()local b,c=a.person,f.kids[f.sel]
if not c then a.screen='family';return end
local i=f.kidAge(c)a.header(c.n..', '..i,(c.f and d(' ')or d(' '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),i,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d('Ğ‘ ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,M(326*J(c.bond,0,100)/100),8)local j=a.wrapAt((i<7 and d('sMğÁiãUwWMVyRUù,CW@.')or d('Ğ£Á: ')..L(b2[c.edu or 1])..'.')
..(c.craft and' '..d('Ğ¢QæKw')..F.craftName(c.craft)..'.'or'')..d(' Ğ•JA p~oeVÅTİÚÙLÇpáGSÄWçM.'),136,124,330,24)+16
j=A(j,212)if c.away then
a.btn(8,j,464,62,d('ßHBrÅz 30j'),function()if(c.day or-9)>H()-7 then a.err=d('ÀrÅiäABÏ.');return end
if not a.Week.spend(30)then return end
x.tx(function()c.day=H();c.bond=J(c.bond+4,0,100)end)
a.err=d('Ğ‘ +4.')end)else
local function cA(dm,cg,ay)return function()if not bh()then a.err=d('şQtÛVÉAtE.');return end
if c.day==H()then a.err=d('ßCS @o:CHOI.');return end
if b.energy<cg+5 then a.err=d('øZ@*QdER.');return end
if not a.Week.spend(dm)then return end
x.tx(function()c.day=H();b.energy=b.energy-cg;ay()end)end
end
a.btn(8,j,464,62,i<10 and d('Ğ˜IHz 1Ä')or d('sHLOS]&Hz 1Ä'),cA(60,4,function()c.bond=J(c.bond+4,0,100);b.stress=A(0,(b.stress or 0)-8);b.mood=J((b.mood or 60)+6,0,100);a.err=d('Ğ‘ +4,  -8.')end))
if i>=8 then
a.btn(8,j+70,464,62,d('Ğ£ÙC] qïz 2Ä'),cA(120,10,function()local aa,ah=8,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
if c.craft~=aa then c.craft,c.lv=aa,0 end
c.lv=S(A(5,M(ah*0.7)),(c.lv or 0)+1);c.bond=J(c.bond+2,0,100)
a.err=F.craftName(aa)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function c1()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d('ıGİÚo'))local j=a.wrap(d('ş,KWLAÿPØÎeC,KfpÉãGOÓE GäFş,tTHLjG^×ÌZAïRCİW öFĞ•J qÁTj,İÔ,OM ÆLUe 16.'),92,444,26)+14
for e,r in ipairs(f.heirs())do
if e<=5 then
local c=f.kids[r]a.card(8,j,464,70,function()f.continueAs(r)end)a.bold(20,j+9,c.n..', '..f.kidAge(c),400,22)a.text(20,j+40,L(b2[c.edu or 1])..(c.craft and' Â· '..F.craftName(c.craft)or'')..d('zdJH ')..c.bond,410,17)
a.bold(446,j+18,'â€º',22,28)j=j+78
end
end
a.btn(8,706,464,58,d('ø'),a.go('bio_end'))end
local function am()f.p,f.kids,f.kin,f.want,f.due,f.gap,f.gen,f.sel,f.last,f.adoptDay,f.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function f.begin(b)am()g.rng=1+(a.seed*7+11)%99991
if b.noKin then return end
local ai=F.age(b)for r,v in ipairs({true,false})do
local i=ai+19+D(14)if i<78 and not(b.noDad and not v)then f.kin[#f.kin+1]={n=v and d('Ğœ')or d('úù'),f=v,by=a.year-i}end
end
end
x.reg('family',{reset=am,week_end=a8,day_step=function(b)local K=a.current()if f.mon~=K then if f.mon then dp(b)end;f.mon=K end
end,extra=function()return{p=f.p,k=f.kids,o=f.kin,w=f.want,d=f.due,g=f.gap,n=f.gen,l=f.last,a=f.adoptDay,m=f.mon}end,
setExtra=function(B)am()f.p,f.kids,f.kin,f.want,f.due=B.p,B.k or{},B.o or{},B.w or false,B.d
f.gap,f.gen,f.last,f.adoptDay,f.mon=B.g or(a.elapsed or 0)+20,B.n or 1,B.l,B.a,B.m
if not B.o and a.person and(a.elapsed or 0)>0 then f.begin(a.person)end
end,deal_cards=function(aY)local k,e=f.p,#a7()aY[#aY+1]={d('÷: ')..(k and k.n..(e>0 and d(',KQtÛw')..e or'')or e>0 and d('QtÛw')..e or#f.kin>0 and d('')or d('MD~S')),a.go('family')}
end,screens={family=c0,kid=c3,heir=c1},})
end
do
local a=x.V
local M,S,A,V,J=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=a.L
local s,F,X,cO,g=a.World,a.Hero,a.Items,a.Store,a.Scene
if not g then return end
local D=g.dice
local function L(o)return d(o[1],o[2])end
local q={gap=30,mon=nil,workDay=-1,free=300}a.Home=q
local by={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úSELC'},16,{'jOP 2BMADhöAæYÚö'}},
{'furn',{'Ğœ  ù'},22,{' ù +20%'}},{'power',{'Ğ­y&ãR]'},40,{'  :  +2  '},1900},{'pipes',{'õÚE]LA+'},46,{' +2  ö,  -1  '},1885},
}q.UP=by
local bu,b3,cF=12,6,4
q.MAX_ROOMS=bu
local b5={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  ö  ö,  '}},
{'work',{'Ğœ'},48,{'çNUpIÌGOAÍ qï'}},{'nursery',{'ş'},30,{'   +1  ö'}},{'gym',{'÷'},30,{' +1  ö,  -1  '}},
{'office',{'ı'},36,{' +1  ö,  Ñ   '}},{'rent',{'ı ù'},26,{'yùBYoòöDhöVÏÓLC~T'}},
{'dorm',{'ı'},34,{'QZ~È:tÓAOGI×Xd=Í,LTdRq'}},{'shop',{'Ğœ'},70,{'f[OjíVG=~BNá*;Ad=ÔEÒBYd=Í'},true},
{'plant',{'Ğ¦'},95,{'f[Oİ]R]VG=~BNá*; :^REUZ-2'},true},{'bath',{'Ğ‘'},36,{'N -3òAN; G=~BNá*'},true,nil,true},
{'garage',{'Ğ“'},55,{'ÛËDZóçöVqÅA]KÍy; G=~BNá*'},true,1905,true},}q.ROOMS=b5
local aV={}for y,z in ipairs(b5)do aV[z[1]]=z end
function q.roomName(c)return c=='empty'and d('ÀØê+*')or L(aV[c][2])end
function q.total(h)local e=0;for y,v in ipairs(q.rooms(h))do e=e+#v end;return e end
function q.count(h,Y)local e=0;for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if c==Y then e=e+1 end end end;return e end
function q.shape(h)local E={};for c,v in ipairs(q.rooms(h))do E[c]=#v end;return E end
local function ct(h)local z,ac=h.r,h.up
for y,c in ipairs({'bath','garage'})do
if ac[c]then
ac[c]=nil
local e,Q=0,nil
for y,v in ipairs(z)do e=e+#v end
for w,o in ipairs(z[1])do if o=='empty'then Q=w end end
if not Q and e<bu and#z[1]<b3 then Q=#z[1]+1 end
if not Q then for y,du in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for w,o in ipairs(z[1])do if o==du then Q=Q or w end end end end
if Q then z[1][Q]=c end
end
end
end
function q.rooms(h,bW)if h.r then if h.up and(h.up.bath or h.up.garage)then ct(h)end;return h.r end
local bt=a.Market
bW=bW or h.tp and bt and bt.HOMES[h.tp]and bt.HOMES[h.tp][8][1]or{2,1}local aN,z={},{}for v,e in ipairs(bW)do z[v]={};for w=1,e do z[v][w]='empty';aN[#aN+1]={v,w}end end
local ac=h.up or{}local function bE(Y)for y,cv in ipairs({'empty','living','kitchen','bed'})do
if cv=='bed'and Y=='rent'then return end
for y,b in ipairs(aN)do if z[b[1]][b[2]]==cv then z[b[1]][b[2]]=Y;return end end
end
end
if#aN>1 then z[#z][#z[#z]]='bed';bE('kitchen');if#aN>2 then bE('living')end else z[1][1]='bed'end
for y,c in ipairs({'work','books','nursery','lodger'})do if ac[c]then bE(c=='lodger'and'rent'or c);ac[c]=nil end end
if ac.beds then for y,b in ipairs(aN)do z[b[1]][b[2]]='dorm'end;ac.beds=nil end
if h.mode=='beds'then h.mode='rooms'end
h.r=z
if h.up and(h.up.bath or h.up.garage)then ct(h)end
return z
end
local aD={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function q.ownRooms(h)local e=0;for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if not aD[c]then e=e+1 end end end;return e end
function q.roomIncome(h,E)if not E or E.ghost then return 0 end
local ac,bj=h.up or{},{}
for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do
if aD[c]then
local o=aD[c]if c=='shop'then o=o*(0.6+0.2*(E.class or 1))elseif c=='plant'then o=o*(ac.power and 1.2 or 0.8)else o=o*(ac.furn and 1.2 or 1)end
bj[#bj+1]=o
end
end end
table.sort(bj,function(i,af)return i>af end)
local bo=0
for c,o in ipairs(bj)do bo=bo+o*(c>6 and 0.7 or 1)end
if bo==0 then return 0 end
return A(1,V((X.weeklyRoomRent(E)or 6)*bo*(0.5+0.06*h.cond)*(1+(ac.pipes and 0.12 or 0)+(ac.power and 0.08 or 0)+(ac.stove and 0.05 or 0))))end
local function bU(h,av)
local b=a.person
if h.cond<4 then a.err=d('÷+åY qÅ:ñGUtÛDZ4.');return false end
if b.cash<av then a.err=d('øZ@*Q ')..a.dollars(av-b.cash)..'.';return false end
return true
end
function q.setRoom(h,v,w,Y)local a5,C=q.rooms(h)[v],aV[Y]if not a5 or not a5[w]or not C or a5[w]==Y then return false end
if C[7]and not a.Market.hasYard(h)then a.err=d('õæ@ÏZÑGÆOREÙ:DfC]t.');return false end
if C[6]and a.year<C[6]then a.err=d('Ğ­GS ÿÁÆèÛJFsÚot ')..C[6]..d(' .');return false end
if C[5]and v>1 then a.err=d('Ğ­GjT G=~^BN]á*ä.');return false end
if aD[Y]and not aD[a5[w]]and not h.tenant and h==q.here()and q.ownRooms(h)<=1 then a.err=d('Ğ­GOhê+*VZÁÊÉCé.');return false end
if not bU(h,C[3])then return false end
return x.tx(function()
local b=a.person
b.cash=b.cash-C[3];a5[w]=Y
b.mood=J((b.mood or 60)+3,0,100)return true
end)end
function q.allLet(h,Y)local e=0
for y,v in ipairs(q.rooms(h))do for y,c in ipairs(v)do if not aD[c]then e=e+1 end end end
local av=e*aV[Y][3]return e,av,function()
if not bU(h,av)then return false end
return x.tx(function()a.person.cash=a.person.cash-av
for y,v in ipairs(h.r)do for w,c in ipairs(v)do if not aD[c]then v[w]=Y end end end
return true
end)end
end
function q.canAdd(h,v)local z=q.rooms(h)if not a.Market.hasYard(h)or q.total(h)>=bu then return false end
if v==#z+1 then return v<=cF end
return z[v]~=nil and#z[v]<(v==1 and b3 or#z[v-1])end
function q.addCost(n,v)return A(16,V((X.homePrice(s.Cities()[n])or 300)*(v>1 and 0.19 or 0.22)))end
function q.addRoom(h,n,v)local av=q.addCost(n,v)
if not q.canAdd(h,v)or not bU(h,av)then return false end
return x.tx(function()a.person.cash=a.person.cash-av
local z=q.rooms(h)z[v]=z[v]or{}z[v][#z[v]+1]='empty'h.f=(h.f or 1)+0.18
h.upkeep=(h.upkeep or 4)+1
a.log(d('ş'),(v>1 and d('ø@ê+*^N,ğS ')or d('À&REMÔG@V~+ '))..q.total(h)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function q.upName(ad,n)if ad[1]=='stove'then return a.modernTown(n)and d('Ğ‘*qPGyU')or d('ø ')end
if ad[1]=='garden'and a.modernTown(n)then return d('÷  ù')end
if ad[1]=='power'and a.year>=1945 then return d('ø@İ]M')end
return L(ad[2])end
function q.target()local n=s.S(a.hero)if not n then return nil end
for y,h in ipairs(X.props(n))do if h==a.estate then return h,n end end
return q.here()
end
function q.here()local b,n=a.person,s.S(a.hero)local h=n and X.ownedHome[n]if h and not h.tenant and b.housing=='own'then return h,n end
end
function q.has(h,c)return h~=nil and q.count(h,c)>0 end
local function ab(h,c)return h and(h.up and h.up[c]or aV[c]and q.count(h,c)>0)end
local function cx(b)local aa,ah=4,0
for w,o in pairs(b.crafts or{})do if o>ah then aa,ah=w,o end end
return aa,ah
end
function q.buildKey(c)for r,ad in ipairs(by)do if ad[1]==c then return q.build(r)end end end
function q.build(r)local ad,b=by[r],a.person
local h,n=q.target()
if not h or ab(h,ad[1])then return false end
if ad[5]and a.year<ad[5]then a.err=d('Ğ­GS ÿÁÆèÛJFsÚot ')..ad[5]..d(' .');return false end
if h.cond<4 then a.err=d('÷+åY qÅ:ñGUtÛDZ4.');return false end
if b.cash<ad[3]then a.err=d('øZ@*Q ')..a.dollars(ad[3]-b.cash);return false end
return x.tx(function()b.cash=b.cash-ad[3]h.up=h.up or{};h.up[ad[1]]=1
b.mood=J((b.mood or 60)+8,0,100)a.log(d('ş'),q.upName(ad,n)..d('wSG].'))
return true
end)end
function q.evening()local b=a.person
local h=q.here()if not ab(h,'work')then return false end
if q.workDay==a.elapsed then a.err=d('ßCSANØC]ÌfDZQ:Ş.');return false end
if b.energy<20 then a.err=d('øZ@*QdER.');return false end
if not a.Week.spend(180)then return false end
return x.tx(function()local w,ah=cx(b)local bl=2+M(ah/12)+D(2)q.workDay=a.elapsed
b.energy=b.energy-15;b.cash=b.cash+bl
F.gainCraft(b,w,1)a.err=F.craftName(w)..': +$'..bl..d(',  +1')
return true
end)end
g.ext.cond=function(y,o)local h=q.here();if h then h.cond=J(h.cond+o,1,10);return d('ş ')..(o>0 and'+'or'')..o..'.'end end
g.add({leak={t={'ı'},x={'øöCOGMiYBN@òFıiÇLiZ@*Q^òRöö,AhELA ööæÇÕ.'},
o={{{'ßHæEç=ÿMz $14'},{cash=-14,cond=1},{'ú^ÁAæÖZÜÚL ÕITPÌÁ S.'}},{{'Ğ› '},function(b,i)local O=D(100)<=45+(b.crafts[4]or 0);return g.fx(b,O and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},i)..(O and d(' ÷! À.')or d(' ìCRJrdRqVãOJr.'))end},{{'sØÙ ÿÁPTAhE'},{cond=-1,stress=4},{'øöæ@ÏILIQ^AÁIFĞœWPTI+.'}}}},
mice={t={'Ğœ'},x={'ıG-GİÖjCæÇLPØôpÕL Á GãFsîåpCÊTCTVMPUŞïåö.'},
o={{{'ÃçRê*'},{mood=8,stress=-4,cash=-2},{'ıOÅq^jÍ,^AuL ÁCHFøjiJ.'}},{{'ÃÙ ÿJ'},{energy=-12,craft={4,1}},{'ş+ùH ÿyFş@ùöÉPØôJLi@äU.'}}}},
wall={t={'Ğ§GpPÌé'},x={'úÌPGJVODé íQOç~]KTR,KQÈ &TLp~Wf+D.'},
o={{{'õ '},function(b,i)local z=D(3);return g.fx(b,z==1 and{cash=18,mood=8}or z==2 and{mood=10}or{cond=-1},i)..(z==1 and d(' Ğ¢CGYdMCjQé.')or z==2 and d(' Ğ¢ yóPWËñ[ÏFút[e.')or d(' Ğ¢dY ÇFĞ¢NP+Aê+Ê.'))end},{{'÷IUH &TLpyÙ'},{mood=8,stress=-5},{'Ğ TOçJA×ÕFßDÁáG ätVG=~C Ñ„YS.'}}}},
lodger={t={'Ğ–ù'},x={'õ yù Ï,BYoAqLAÇİoPPT:jT JOØÙAê+ÊBUT?'},more={{'Ğ˜RÇfiäCGo^iJù,OtÁ.'},{'Ğ˜IQP,O SCW@VûÏü.'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢NİÓPØ+J@öeOAéP+éFø~GÖC *~.'}},{{'ĞœT,îp $6'},{cash=6,mood=4},{'úpYÏCILCIÄG-GLEUT.'}},{{'ø'},{mood=-4},{'ÀUTiçJFĞ–yùOAãICoB=ùéOCG.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯W qYŞIHepğZS:AQÈ yó^ y,ñhèTeAÁILCÅC^ÒÚ.'},
o={{{'Ğ [Hñh'},{trust=8,fame=4,mood=8},{'ĞœeùAuiSÿJAé ZWMéA×ËBEí.'}},{{'úçÏ^ ÖT'},{cash=11,energy=-14},{'ıJğÁFşZNôVûÄRTRü.'}},{{'õ&HAf'},{rations=4,energy=-10},{'ş@ùHdTFıÖÍdWK+ùH.'}}}},
guests={t={'À'},x={'÷ ÊOòiAupçJrKf,AKNCåÄÿF÷S E:K=U ERfU,LQÊ=LKÛLPÿR@OÅÿ.'},
o={{{'ş ÿ $25'},{cash=-25,fame=14,mood=8},{'õèöÊOôJrîPÒYFĞ˜A Ñ„éJ,CP~.'}},{{'şHLQÊö $30'},function(b,i)if b.cash<30 then a.err=d('ø $30.');return false end;local O=D(5)<=2;return g.fx(b,{cash=O and 45 or-30,mood=4},i)..(O and d(' ĞœMKÄRÈòGÈOY! õtiZÒr.')or d(' ĞIAQFĞ­Gd IKÄRÈòGÈ.'))end},{{'ø~SÆèUÛH'},{fame=-4,stress=-2},{'ÃKNötSC&JVGLDAT@.'}}}},
})local function a8(b,Z)for y,l in ipairs(X.allProps())do
local n,h=l[1],l[2]local E=s.Cities()[n]if not h.tenant and h.cond>=3 then
local e=q.roomIncome(h,E)if e>0 then
b.cash=b.cash+e;h.wear=(h.wear or 0)+1
if Z then Z.earned=Z.earned+e end
end
end
if ab(h,'garden')and a.current()>=5 and a.current()<=10 and n==s.S(a.hero)then
local ao=cO.swapActiveTown(n)if(ao.locker[1]or 0)<12 then ao.locker[1]=(ao.locker[1]or 0)+2;ao.dirty=true end
end
end
local h=q.here()if h then
local cu=q.count(h,'books')
if cu>0 then local w,ah=cx(b);if ah>0 then F.gainCraft(b,w,S(2,cu))end end
if ab(h,'gym')then F.heal(b,1)end
if ab(h,'office')then F.gainCraft(b,16,1)end
if ab(h,'stove')and(a.current()>=11 or a.current()<=3)then F.heal(b,1)end
if ab(h,'pipes')then F.heal(b,2)end
if ab(h,'nursery')and a.Family then for y,c in ipairs(a.Family.atHome())do c.bond=S(100,c.bond+1)end end
end
if(a.elapsed or 0)<q.gap then return end
local R={}if h then
R={'mice','wall'}if h.cond<=7 then R[#R+1]='leak';R[#R+1]='leak'end
if ab(h,'rent')then R[#R+1]='lodger'end
if ab(h,'garden')and(a.current()==9 or a.current()==8)then R[#R+1]='orchard';R[#R+1]='orchard'end
end
if b.cash>=600 and s.S(a.hero)then R[#R+1]='guests'end
if#R>0 and D(3)==1 then
local c=R[D(#R)]
if c~=q.last and g.push(c,{})then q.last=c;q.gap=(a.elapsed or 0)+35+D(30)end
end
end
function q.monthTax(b)local bD=-1
bD=bD+#X.allProps()return A(0,V((b.cash-q.free)*0.015))+A(0,bD)*4
end
local function bf(b,Z)
local h=q.here()if h then
if ab(h,'stove')and(a.current()>=11 or a.current()<=3)then b.energy=S(100,b.energy+5)end
if ab(h,'bed')then b.energy=S(100,b.energy+4)end
if ab(h,'kitchen')then b.satiety=S(100,b.satiety+5)end
if ab(h,'living')then b.mood=S(100,(b.mood or 60)+2)end
if ab(h,'gym')then b.stress=A(0,(b.stress or 0)-1)end
if ab(h,'plant')then b.mood=A(0,(b.mood or 60)-2)end
if ab(h,'power')then b.mood=S(100,(b.mood or 60)+2)end
if ab(h,'pipes')then b.stress=A(0,(b.stress or 0)-1)end
if ab(h,'bath')then b.stress=A(0,(b.stress or 0)-3)end
end
local K=a.current()if q.mon~=K then
if q.mon then
local bY=S(b.cash,q.monthTax(b))if bY>0 then b.cash=b.cash-bY;if Z then Z.tax=(Z.tax or 0)+bY end end
end
q.mon=K
end
end
local function c2()local h,n=q.target()if not h then a.screen=s.S(a.hero)and'housing'or'map';return end
a.House.screen(h,n)end
local function am()q.gap,q.mon,q.workDay,q.last=30,nil,-1,nil end
x.reg('home',{reset=am,day_step=bf,week_end=a8,extra=function()local ac={}for n,h in pairs(X.ownedHome)do if h.up then ac[n]=h.up end end
return{u=ac,g=q.gap,m=q.mon,w=q.workDay,l=q.last}end,setExtra=function(B)am()for n,ac in pairs(B.u or{})do if X.ownedHome[n]then X.ownedHome[n].up=ac end end
q.gap,q.mon,q.workDay,q.last=B.g or(a.elapsed or 0)+30,B.m,B.w or-1,B.l
end,screens={home_up=c2},})
end
