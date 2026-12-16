local y=L17
do
local b=y.V
local E,O,I,S=y.math.max,y.math.min,y.math.round,y.math.clamp
local c=b.L
local v,Y,L=b.World,b.Hero,b.Scene
local q=L.dice
local function w()return b.elapsed or 0 end
local N={next=12,seen={}}b.Days=N
local function W(o,cJ,cy,cK,cA)
return function(h,p)local i=b.Jobs and b.Jobs.current
local C=o==0 and 3+Y.craftLevel(h,i and i.craftId or 3)/12 or h.stats[o]local ad=q(11)<=C+1
local t=ad and cK or cA
return c(t[1],t[2])..' '..L.fx(h,ad and cJ or cy,p)end
end
L.ext.skl=function(h,C)local i=b.Jobs and b.Jobs.current;if i then Y.gainCraft(h,i.craftId or 3,C);return c('ø +')..C..'.'end end
L.ext.raise=function(h,C)local i=b.Jobs and b.Jobs.current
if i then i.basePay=(i.basePay or i.weeklyPay)+E(1,I(i.weeklyPay*C/100));i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,i.craftId or 3);return c('Ğ–M=CğI')..b.dollars(i.weeklyPay)..c('é+Íõ.')end
end
L.ext.fine=function(h,C)local i=b.Jobs and b.Jobs.current;local o=O(h.cash,E(2,I((i and i.weeklyPay or 20)*C/100)));h.cash=h.cash-o;return c('ö ')..b.dollars(o)..'.'end
L.ext.bonus=function(h,C)local i=b.Jobs and b.Jobs.current;local o=E(2,I((i and i.weeklyPay or 20)*C/100));h.cash=h.cash+o;return c('À ')..b.dollars(o)..'.'end
L.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return c('ödÛ JfHĞ—AfJfUCpQ@.')end end
L.add({d_cow={t={'üjAË'},x={'üMSrhpÜÏFBĞ—ãêAyDjrLHĞ­Ähğo~Á LT.'},
o={{{'şÊBÉ'},W(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'Ğ—ãêLAAWW^FTuAY+.'},{'Ğ¢BzAwz LHöJAĞ—ãT.'})},
{{'ÀiQíÌ'},{stress=5,fame=1},{'Ğ¥RÕÌ BLTM õ KLHĞ•ràEÓÔ×M.'}}}},d_hail={t={'Ğ¢  õ'},x={'ø LôRçÁK~DYH÷eEWeEBSHşEÕ~Lä.'},
o={{{'÷ÊeEELîs+'},W(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'ÀİsORRÑŠM L ÜRÉCqğw^T.'},{'ÀGÒBFõä~U.'})},
{{'øÜFÄÏFBQ'},{energy=-8,skl=1},{'À[=rÏHşz~ğI+KÅW.'}}}},d_change={t={'Ğ› '},x={'öGéTC*$9 [F][ÔHüZ-ÄàX~ëÁ ÕÒ^BSV.'},
o={{{'À=ÎìÈÑŠO'},{fame=5,skl=2,stress=-4},{'ÀiBVGHøDÿ^TMIçzT&*YMAUNAåõ.'}},{{'úçì'},{cash=9,mood=-5},{'øAÑBeBdå@BHö ZKCeIàEpByZñ'}},
{{'úÊÌ'},{rec=1,skl=1},{'Ğ¥ÚğÎSM odBLfP *oROQP+ñ'}}}},d_queue={t={'Àİs~J'},x={'øA@CX*ALFBwCNQíT^Aw.'},
o={{{'óìBÆÊZGrM'},W(5,{bonus=20,skl=3},{stress=8},{'úAB=[ÇHúéLFzéOFÄMBñ'},{'Ğ¢ğIrTÕEELrBEî=rEo.'})},
{{'Ğ‘GìÒV'},{skl=1,mood=4},{'ĞœVADMA*ÅGHĞ•Á LZ]LTMBLåQP.'}}}},d_press={t={'Ğ—uhZ'},x={'÷ÙUuKYFôRJHĞœDN =ãS&ûèfVFBËUıHÀËÚãS.'},
o={{{'úçUìBÆòS'},W(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢Åÿ*RMHĞ•ÿÁ äFBMRP dLŞIEù.'},{'øàEhYÏHö áîCËMA=ùAáDJ.'})},
{{'èfÊM'},W(6,{bonus=20},{hurt='arm',stress=8},{'úİHĞ—uRNrDM ÅO]@Bdë×Ï.'},{'öMRÁ-ÙB×P LŞ.'})}}},
d_plan={t={'øIğs ËU'},x={'şEWùAÎùAæFEË*iDAHĞ§OuïCDK*çO+.'},
o={{{'úDQíEJ'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢iDAğo~VMI×AyŞIJHĞ•Á LÃMBñ'}},{{'Ğ£ '},{mood=5,stress=3},{'ÀËÚÍMBÛRqBğIjoõíIñ'}}}},
d_night={t={'ø '},x={'ö BäAUBDQ&Gd*ZÅF+FIXYFjAZñ'},o={{{'Ğ•'},W(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'şwTFBÉHøMBo]+Ff~ÔBh=]LXS.'},{'Ğ‘EzUFJ@ÃIsoHĞ¥êTMAFd^hLò@.'})},
{{'ÀİÊåNå'},{stress=4,fame=-2},{'ĞåNêòÌËIqÁÕ]B[ChfiKoéËp.'}}}},d_hen={t={'Ğ“UJ qğ'},x={'ÀùeKjyBseHöÉE+ ÚçK*D[ õ åiùHüiùAfiK*oqqYÕ.'},
o={{{'öŞIåiù'},{mood=10,satiety=15},{'ú*ÁKRq*åhBTÕCEQKÿÁ J.'}},{{'úDìqG]È'},{fame=6,stress=-5},{'øAÏùCğIËõßHüiùAZñ'}}}},
d_dunce={t={'Ğ— '},x={'Ğ¥^OuÅ@ pÓFWZzõRdBÅMBNHĞ @ +J@UFÔJñ'},
o={{{'ØOQíqO]LîCGW'},{skl=4,energy=-14,fame=3},{'öÎU^ÚëÁR]J@UCÅOCBLÆ@ VJILZÿñ'}},{{'óçìGrBpQß'},{stress=3},{'úÚë×uuGTHöduÑZ^ÙuBhë×Ï.'}}}},
d_mother={t={'Ğ XSPOù'},x={'ĞœÊfÏOùdÅÖÃJìVÁåHú*ëAqWFyCZ-ÄO.'},o={{{'Ğ£DGìÉÌõ ğÎÓ'},W(5,{skl=3,rec=1},{stress=10},{'şwêMA*ŞHúTMİF*ÆDENVIhÒAZKVò.'},{'Ğ¢ğIoRoõKuÅZzRÉCqZ^W.'})},
{{'Ğ˜JìBŞIå'},{cash=12,mood=-6},{'Ğ¢]BBqùHşwêğÉMAjQß.'}}}},d_case={t={'øÈÇ^VP'},x={'şPELB×JUFÔdYBÃÒFWZGCÁ eVHĞ•EÍBZEdBo ä.'},
o={{{'úÊÃE'},{fame=8,skl=3,stress=8},{'şPEÆJÏHøAîsõÿ^+ÍCR]ëBGCBÆ@BûZFÉUı.'}},
{{'ÀGì*+Eä'},{bonus=60,stress=14,mood=-8},{'öJÏHĞ§^q L TVßR]ãæ.'}}}},d_rumor={t={'Ğ“ã^QNM'},x={'Ğ˜DOuVFÄyCÎHøN XKyÊNÛ äFPOuÈsÖqsZG.'},
o={{{'Ğ£VIÆòìBYQQ'},W(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀÎuHĞ¢ğI*POùCU×^POuBçÜ^ÎéCL D.'},{'Ğ­Ä HĞœPOuëÁR]qBwQ.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§NÛ +Íõ ÑÄYQMBWåeH÷ Wéî=CûÎı.'}}}},d_penny={t={'øCXSß'},x={'Ğ‘MqhXSí*XYùÊùeZHØAfÁHöCTM&ûşA[Bwı.'},
o={{{'Ğ˜Êõ U'},W(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'Ğ—AXYùQõ ùeÙBDBVÅDA[ËGyBpÉSPIÅZJ.'},{'ü rX@İIÁFGCo.'})},
{{'ş[ìw'},{cash=-1,stress=2},{'÷İHĞ§NÛ Îù hİIUoF*CCXYùQ.'}}}},d_rider={t={'À  '},x={'÷ÙiusÖV^z BfiKyUHĞ‘@Ör+E*X.'},
o={{{'ÀDIsV'},{mood=8,stress=-6},{'øAVÁZ]zCÚLTM ÕFCG@ßHĞ¢ğIÙRAçUT.'}},{{'öìEJ@'},{skl=1,mood=-5},{'úÚLËX@ BLÁ WR[IoàEázÙ.'}}}},
d_road={t={'úÑŠ'},x={'ĞœD pÜFz KuÉHĞœÉÇ^MuLToÖG BÆKAÑÄWÑ„V.'},o={{{'Ğ•ÊG'},W(3,{bonus=35,skl=3},{fine=30,energy=-15},{'öXdEDùFz FMu.'},{'øANshMuiÌFÄG ~.'})},
{{'÷jRÁDéÈÑŠÛ'},{energy=-12,skl=1},{'ÀiMByŞHĞ“z OåAhZG@ßFyfÏCKY.'}}}},d_salt={t={'÷'},x={'Ğ‘Ö*juP=FBdZEÄL[@BRZG^JHÀN×^J [@ O.'},
o={{{'÷ '},W(0,{skl=5,bonus=25},{fine=20,stress=6},{'üZTFVYFòeÇRHóÆ@BÅù.'},{'Ğ“DB×@BõRXrBAJÑ„*WLÙH÷ DMß.'})},
{{'øÊàEÒæ'},W(5,{fame=5,mood=10},{fame=-3,mood=-4},{'ĞœãuAV]D[]ÆîÛ@íBLÆ@ Èæ.'},{'ĞœãuAV]D[RJ@.'})}}},
d_wall={t={'÷ '},x={'úqLToVFÄD*ZGEÑÙAfiK*ÅåHÀiÁêpJ.'},o={{{'èÈJIBîìpUw'},{energy=-30,skl=5,rec=1},{'ü rD*DAÒFAdV.'}},
{{'ÀXğVITÑ„'},W(5,{bonus=20},{fine=35,fame=-4},{'üÃ~LM@ATÑ„.'},{'üÃ~fÜATÑ„.'})}}},d_wire={t={'ØXÔLfS'},x={'ödëB*ŞIÌHĞ¥êfÜoÖZzõ ò&Ù]ZChJfVFBÙFBwÚÙ.'},
o={{{'À Á'},{energy=-18,skl=4,cash=10,satiety=15},{'üRNrÕ]pJfMFÍ BW@RqG.'}},{{'Ğ¢[EEY'},{skl=1,stress=-2},{'Ğ§NÛ +ÍõRMBUoHø  *ŞIZFR^Ñ„@.'}}}},
d_bug={t={'ÀŞOùFN'},x={'ÀGJADMASÊpQéJHøÄOàEheF=ãKFÄZ-Äe.'},
o={{{'úDQíBY'},W(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'ú*pÙHöRç@BÁéJå.'},{'ü L+ÍOrpQASMIòUFAféz A@J.'})},
{{'öNÌIJõõ'},{skl=2,stress=2},{'óÒHĞ§ÄÑÄFhYÖOZ.'}}}},d_sweep={t={'ü[ùEyÏD'},x={'ÀX V^ÌHĞ—[ZFqoBûøHBÀ.FYàÓı.'},
o={{{'Ğ˜ÊøHBÀ.'},W(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'øHYËHÀHZFÔyz]ÕHü[ùEAø.'},{'öÎIJÚÃM BğÛYW@ßHü[ùELêR.'})},
{{'÷Êy'},{cash=30,mood=-7},{'ÀiÁÿuÆSM ×RîHĞœÔEBE.'}}}},d_cut={t={'÷ÿ'},x={'øAÕCÃ&XUEP=êRàEfÍA[ŞHĞ˜RKyŞOùrTJÓ.'},
o={{{'èfÊÙFZdhÃM'},W(0,{energy=-15,skl=3},{sack=1,stress=15},{'öÃMB[UDF*WZG^OWEhHĞ‘MN~=[Y.'},{'öÃMBoHóNuJ×FY]Ë.'})},
{{'óBuYMOrL=ãS'},W(5,{raise=3,stress=4},{sack=1,stress=12},{'úÚ]íÑZ^ŞOùH÷ÃuLMBÉñ'},{'ûüujFÄdBpÏıFTM .'})},
{{'Ğ£BÒrqfDÇ'},{bonus=250,sack=1},{'öqÆX@BZZHúçÎ~fPB*ZKqpDõ.'}}}},d_strike={t={'÷'},x={'Ğ›õB×BEw BhwJÿõßHÀGßKÎŞIÆùeZyBæZH÷fK*o.'},
o={{{'öBB=ãìK'},W(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şMBwôIÆùeZFæZuBäO.'},{'şMBæZHĞ§õ u+rhM.'})},
{{'÷ZŞIEôB[ä'},{fine=20,mood=4},{'øsP~DOHÀXz@ÃIÓCFÄhJ=iM X.'}},{{'öNÌíuJf'},{bonus=30,fame=-8,mood=-8},{'Ğ¦  D^BæHö D[=R]LZ][EMMBÛ ÿ.'}}}},
d_invent={t={'øAÈjCSù'},x={'øõRdëMFTuÍÊorJfRwCDÅHøGuÉ@í*SùBAV.'},
o={{{'ØQeZÊt$25'},function(h,p)if h.cash<25 then b.err=c('ø $25.');return false end;h.cash=h.cash-25;if q(12)<=h.stats[4]then h.cash=h.cash+160;return c('ÀQeKå@ pX  İs+^DJÇH$160FBoAÑ„@~qW.')..' '..L.fx(h,{fame=5},p)end;return c('úTMİFÑÄëMBy1871 XHĞ¢C*Sù.')end},
{{'úÊYMD'},{raise=5,rec=1},{'ö+@BL YoO]ûVX ÅZJıHşÅZ ëîM æ.'}},{{'ÀGDEJfÊwCDÅ'},{energy=15,stress=-10},{'À[RdğIwXdBeIpŞdÏù.'}}}},
d_cat={t={'üK*ÉOù'},x={'Ğ£ òBKWKBfiKÙFÄÑÄdLM.'},o={{{'ö'},{mood=12,stress=-8,cash=-2},{'úÚÈÁ WQF×JRrLrBDMíEÎÇ.'}},
{{'øWìAòõ'},{mood=4,cash=-1},{'øpA EGHúÚëÁ VP.'}},{{'Ğ˜OíBÆ'},{stress=1},{'úÚë +OHøCJ.'}}}},
d_wallet={t={'üPÁu*T'},x={'ö Á]$24FÑ„ZJÑ„~ÈBBÅHöz OWFGC[.'},o={{{'ú+DBEÅ'},{fame=4,mood=10,cash=5},{'úÜAÈTHĞ—A+RP ÚB[EMR]zå.'}},
{{'ö '},{cash=24,mood=-8,stress=5},{'Ğ“[IÁRÍ.'}}}},d_lot={t={'Ğ›fNÇ^@V'},x={'øAÓrsËõK@VHûÀİsOFäDÏ×ıF=iKTAET.'},
o={{{'ö Â· $2'},function(h)h.cash=E(0,h.cash-2);local J=q(1000);local o=J<=2 and 1000 or J<=30 and 60 or J<=180 and 5 or 0;h.cash=h.cash+o;return o==0 and c('øC×JHüATMFÄÙuBM.')or o>=1000 and c('Ğ¢ßA[ËG! üAP.')or c('ö ')..b.dollars(o)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀGRJ J.'}}}},d_photo={t={'Ğ¤ZJÑ„ *ÿ'},x={'úÚYÜoVíTõ BÆKhQHüZêDK$3F*+RC×XK+ñ'},
o={{{'÷'},function(h,p)if b.Past then b.Past.add(c('Ğ¤ZJÑ„~*ÿ.'))end;return L.fx(h,{cash=-3,mood=12},p)end,{'öRBÁÇHøAÈjCQFZdLZ]SíÿÁ J.'}},
{{'ÀİfVFTuOáõíz'},{mood=5,stress=-3},{'öİôIP=uhMBoùÊåHĞœË^Ls@.'}}}},d_noise={t={'÷İs qz'},x={'÷İs JoÖáHĞ¢Võ +ÍõFğ×CÉIUHØAo]JÔçQ.'},
o={{{'óDÊBL=ãS'},W(5,{mood=6,stress=-8},{stress=8},{'ş=ã@Ã&ÚJVFWAd*JfHĞ¢ğIdåäVCEsÒ^Uñ'},{'úÚÅ@FÄo]JSßFBLM åAqJU.'})},
{{'÷ÊyS'},{mood=10,energy=-8},{'ü LUBJRÎIÕHĞœ L@ß.'}}}},d_old={t={'Ğ¢Á '},x={'÷Ùzê+ÁKr[CHøAwÆqûo]MW?ı fäV&ûĞœhïCVı.'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨É^ÑÙHö CBOFÕAÿÁ VCßBBoeñ'}},{{'À '},{mood=-5},{'÷rÕÁqMHö]ÚhæÌ.'}}}},
d_class={t={'öDÅA×T'},x={'úUËOBÈJõíNÛ UEVHøAëËOBëÃT&ûÀiXFY]Eı.'},
o={{{'À Â· $6'},function(h,p)local J=q(3);return L.fx(h,{cash=-6,stress=-12,mood=J==1 and-2 or 14,rec=J==2 and 1 or nil},p)..' '..(J==1 and c('öCDMBYMOTHödTMFÄZñ')or J==2 and c('şwOuÀVGyğIÅZ BLOFÄÓM ôrÃQ.')or c('şEALMBSP~Ñ„æHúÚZCëÁ.'))end},
{{'øÃQFÄpŞ'},{mood=-3,energy=5},{'ÀiîMBÑ„ZJÑ„õHøAD]DCDKÙÏêR]+.'}}}},})local bc={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bc[a]={'d_press','d_plan'}end
local cx={'d_cut','d_strike','d_invent'}local bU={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
N.STREET,N.TRADE,N.try=bU,bc,W
local function cN(h,aT)local i=b.Jobs and b.Jobs.current
if not h.alive or b.noEvents or not i or(i.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local b_=b.Civic.econState(v.Cities()[i.cid])
local bv=({decline=25,stagnant=12,stable=5,boom=2})[b_.id]or 5
if(i.tier or 1)>=3 then bv=bv*0.6 end
if q(10000)>bv*10 then return end
local o=i.weeklyPay
local l=c('öqJ@&')..(i.employer or'')..c('HöMB+ÍÇ^JÁF')..b.dollars(o)..'.'
b.Jobs.quit();h.cash=h.cash+o;h.stress=O(100,(h.stress or 0)+10);N.off={i.cid,w()+(({decline=42,stagnant=28})[b_.id]or 14)}l=l..c(' Ğ¥jCÉAyjCpŞFLêÉIZEÆç~Jf.')
b.log(c('Ğ '),l)if aT and not aT.stopReason then aT.stopReason=l end
end
function N.shut(av)return N.off and N.off[1]==av and w()<N.off[2]and N.off[2]-w()or nil end
local function bF(h,aT)cN(h,aT)local av=v.S(b.hero)if not h.alive or w()<N.next or not av or(b.EduLaw.prisonDays or 0)>0 or L.q[1]or b.Trip and b.Trip.away()then return end
local i=b.Jobs and b.Jobs.current
local ac={}local function ah(c0,o,cI)for X,d in ipairs(c0 or{})do if(not N.seen[d]or w()-N.seen[d]>cI)and(not N.fits or N.fits(d))then for X=1,o do ac[#ac+1]=d end end end end
if i then ah(bc[i.craftId or 3],5,400);if(i.weeksWorked or 0)>=8 then ah(cx,1,900)end end
ah(bU,1,900)local d=ac[1]and ac[q(#ac)]if d and L.push(d,{c=av})then N.seen[d]=w()end
N.next=w()+9+q(14)end
y.reg('days',{reset=function()N.next,N.seen,N.off=12,{},nil end,week_end=bF,extra=function()return{n=N.next,s=N.seen,o=N.off}end,setExtra=function(f)N.next,N.seen,N.off=f.n or 0,f.s or{},f.o end})
end
do
local b=y.V
local G,O,E,I,S,ap=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c=b.L
local v,Y,L,P,cw=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function w()return b.elapsed or 0 end
local g={cur=nil,km=0,n=0,best=0}b.Runs=g
local cl={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aK={[12]={'[UéPFjBJ'},[15]={'ÙRÍBÙWFÄPÑ„ÚhòS'},[17]={'PEKÛ V'},[18]={'PEKÛRX'},[24]={'ÆFBCLToõKz *z'},[6]={'JZRDM LsBL'},[14]={'AJAÍKXrWG'}}
local cn={call={'Ğ˜DzeKùP'},lorry={'Ğ“'},bus={'Àd=[Ç'},train={'÷çyùP'},plane={'Àd=[Ç'}}local aZ={{''},{''},{''},{''},{''},{''},{''},{''}}
local a1={{''},{''},{''},{''},{'Á'}}local ag={NAME=a1,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=ag
function ag.make(R)local as,a4,n={},0,1
for r=1,#R do
if a4==0 then
local t,J,bD=b.heat(R[r]),q(10),n
if J<=4 then n=1 elseif t<=-4 then n=J<=8 and 4 or J==9 and 5 or 3 elseif t<=2 then n=J<=7 and 5 or J<=9 and 4 or 3 else n=J<=8 and 2 or 3 end
if n==bD and n>1 then n=1 end
a4=(n==1 and 2 or 1)+q(3)end
as[r]=n;a4=a4-1
end
return as
end
function ag.ahead(bw,r)local n,o=bw[r]or 1,0
while bw[r+o]==n do o=o+1 end
local b6=bw[r+o]return D(a1[n])..c(', : ')..E(1,o)..(b6 and c('FLZ]')..D(a1[b6])or c('FBEÒEWù'))end
function ag.paint(n,c7,aY)
if n==1 or b.dry then return end
local d=0
for e=c7+14,aY-16,n==3 and 22 or 40 do
d=d+1
for f=14+d*23%46,466,n==3 and 116 or 58 do
if n==2 then b.line(f,e,f-6,e+13)elseif n==3 then b.line(f,e,O(474,f+70),e)elseif n==4 then b.line(f-4,e,f+4,e);b.line(f,e-4,f,e+4)else b.line(f-5,e+3,f,e-4);b.line(f,e-4,f+5,e+3);b.line(f+5,e+3,f-5,e+3)end
end
end
end
function g.mode()local i=P.current;return i and(cl[i.roleId]or aK[i.craftId]and(i.tier or 1)>=2 and'call')end
function g.away()return g.cur~=nil and g.cur.at~=nil and v.S(b.hero)==g.cur.to end
function g.grade()return 1+O(3,G(g.n/6))end
local function cf(av,A)
local t,ac=v.Cities()[av],{}if A=='plane'then
local bH,aY=v.xy(t.cells[1])for aS,a in ipairs(v.Cities())do if aS~=av and not a.ghost and(a.air or a.class>=3)then
local cg,ch=v.xy(a.cells[1]);local z=E(ap(bH-cg),ap(aY-ch));local R={}for d=0,z do R[d+1]=1+I(bH+(cg-bH)*d/z)+I(aY+(ch-aY)*d/z)*b.cols end
if z>=4 then ac[#ac+1]={aS,z,R}end
end end
else
local ah,s,d,aR={},{},1,{}for X,a in ipairs(t.cells)do ah[a]=0;aR[a]=0;s[#s+1]=a end
if t.stop and not ah[t.stop]then ah[t.stop]=0;aR[t.stop]=0;s[#s+1]=t.stop end
local cc={[av]=true}while d<=#s do
local r=s[d];d=d+1
local l=v.S(r)if l and not cc[l]and not v.Cities()[l].ghost and(A~='train'or v.Cities()[l].station)then
cc[l]=true
local R,p={},r
while p and p~=0 do table.insert(R,1,p);p=ah[p]end
if#R>=3 then ac[#ac+1]={l,#R-1,R}end
end
if aR[r]<60 then for z=1,6 do
local i=v.near(r,z)if i and not ah[i]and(A=='train'and v.railed(r,i)or A~='train'and v.road(r,i))then ah[i]=r;aR[i]=aR[r]+1;s[#s+1]=i end
end end
end
end
table.sort(ac,function(p,H)if p[2]~=H[2]then return p[2]<H[2]end;return p[1]<H[1]end)
return ac
end
g.ways=cf
local function cW(A)local ax=b.year>=1955;return A=='plane'and 0.14 or A=='train'and(ax and 0.3 or 0.42)or ax and 0.42 or 0.65 end
function g.offers()local i,A=P.current,g.mode()if not A then return{}end
local aH=i.cid..':'..w()..':'..A..g.n
if g.day and g.day.k==aH then return g.day.l end
local ae,as=cf(i.cid,A),{}local cE=A=='call'and 9 or({14,22,34,99})[g.grade()]*(A=='plane'and 2 or 1)while#ae>2 and ae[#ae][2]>cE do ae[#ae]=nil end
for d=1,O(3,#ae)do
local p,H=G((d-1)*#ae/O(3,#ae))+1,G(d*#ae/O(3,#ae))
local n=ae[p+b.roll(i.cid*7+d,w()+g.n,H-p+1)-1]local x=E(1,I(n[2]*cW(A)))as[d]={to=n[1],d=n[2],path=n[3],h=x,pay=E(3,I(i.weeklyPay*((A=='call'and 0.06 or 0.1)+x*0.016))),g=b.roll(i.cid+d,w()+5,#aZ)}end
g.day={k=aH,l=as}return as
end
local function a6(a)local p,H=a.path,a.n
local ah,ce=G((a.i-1)*(#p-1)/H)+1,G(a.i*(#p-1)/H)+1
local l={a=ah,b=ce,hill=0,wood=0,water=0}for d=ah+1,ce do
local x=p[d]if x<=b.totalHex and x>=1 then
if v.W(x)then l.water=l.water+1 elseif v.T(x)==3 then l.hill=l.hill+1 elseif v.B(x)==1 then l.wood=l.wood+1 end
if d>1 and v.stream(p[d-1],x)then l.river=true end
local t=v.S(x);if t and d<#p and t~=a.h and t~=a.to and not v.Cities()[t].ghost then l.town=t end
end
end
l.night=(a.clock%24)>=21 or a.clock%24<5
return l
end
local function bE(a)if a.q then a.sky=a.sky or ag.make(a.path);a.wx=a.sky[a.i]or 1;return end
local x=a.path[O(#a.path,G((a.i-0.5)*#a.path/a.n)+1)]local J=q(10)a.wx=J<=5 and 1 or b.heat(x)<=0 and 4 or J<=8 and 2 or 3
if a.m=='plane'then a.wind={q(5)-3,q(5)-3,q(5)-3}end
end
local function bA(a)if not a.q then return end
a.sky=ag.make(a.path)local _,au=a.hrs*60/a.n,0
for r=1,a.n do au=au+_*ag.SLOW[a.sky[r]]end
a.plan,a.t0,a.used=I(au*0.94+4),a.clock,0
end
function g.spare(a)local _,au=a.hrs*60/a.n,0
for r=a.i,a.over and 0 or a.n do au=au+_*ag.SLOW[a.sky[r]or 1]end
return I(a.plan-a.used-au)end
local function aI(a,t)a.late=a.late+t;a.used=a.used+t;a.clock=a.clock+t/60 end
g.lose=aI
function g.start(u)local i,h=P.current,b.person
if g.cur then return false end
if g.mode()=='call'and w()<(g.rest or 0)then b.err=c('ø=R= ÖNÛ +&')..g.rest-w()..'.';return false end
if v.S(b.hero)~=i.cid then b.err=c('Ğ qYYVßéjCJf.');return false end
if h.energy<45 then b.err=c('Ğ—AzIç]hTõ&ÌÔ45 XGD.');return false end
if(h.illness or 0)>0 or h.inj then b.err=c('öJ h×D@RéÅ.');return false end
if i.lastShiftDay==w()or(b.hour or 8)>12 then b.err=c('÷àX~LUHĞ dXKG.');return false end
return y.tx(function()local a={m=g.mode(),h=i.cid,to=u.to,path=u.path,d=u.d,hrs=u.h,pay=u.pay,g=u.g,n=#u.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local b1=a.m=='call'and S(I(u.d/2),2,4)or S(I(u.d/3),3,6)if a.m=='plane'then a.n=b1 else a.q=O(1,b1/a.n)end
if a.m=='call'then g.rest=w()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+q(14)elseif a.m=='plane'then a.pax=4+q(b.year<1950 and 8 or 40)end
g.cur=a;i.lastShiftDay=w();bA(a);bE(a);b.screen='run'return true
end)end
local aM={call={{{'ĞœDu+îHøAZ]NàrDKs BLToVFChZÌ.'},{{'Ğ•ÊGFCÚLTM'},{t=10,l=-8,m=5},{'øCZÌÏHşs  å&Ú hòe.'}},{{'ö ÑŠ'},{t=45,z=5},{'úÑŠÛ Yi=M ZFÄE+rhÛ@.'}}},
{{'Ğ£ WÏùRqÁKÁ PEBÒHüVßFoqqô-ÄÙõ.'},{{'÷TÊÅ'},{t=15,f=4,m=12},{'Ğ¥MHøDÿ^Z ëM NÛ äFBôrïChJÏ.'}},{{'À'},{m=3},{'úã@ÃFÔG M.'}}},
{{'øAJ@CATQPFBÈAyXrDjÌFÔqJÇBYoO.'},{{'Ğ¢ÓFCD['},{t=5},{'÷ZdhzF]+pô.'}},{{'÷ÆìrD'},{t=15,m=6},{'ÀD JTM jFLXrBğõ õ=.'}}},
{{'óùAqWU^ÆKLÛHö WhZ-ÄS.'},{{'À'},{c=1,m=8},{'Ğ­Ä HúÚM *orBÿÁ hMFyTW]TÉñ'}},{{'ĞœÉAV'},{m=-3},{'üã*LfPAîs.'}}},
},lorry={{{'Ğ£ Èd[İÖP=uqWHüAfiK*o z qNÎ.'},{{'ö '},{c=2,l=-6,m=8},{'ØQ@ [W]B~[ËJHüALÆ=MAYËÌõ.'}},{{'À'},{},{'üAÿÁ [EDAyNMñ'}}},
{{'Ğ¢eKV:RNÁêÌËHşEÕ~ÊÌKÎŞ.'},{{'ÀNÊz'},{t=25,z=4},{'Ğ£PRP ÙWFÄ*ËCàEÅMB@.'}},{{'Ğ£õ'},{l=-18},{'øCPHöNO^ ğI.'}}},
{{'öğsBLjKûĞ¢ÁÿÚıH÷ÙÜ^Ñ„Á *DC=VÖBLOFNÛ .'},{{'À '},{t=-20,l=-8},{'÷ÅMHĞ› M òù.'}},{{'Ğ§NÛ LjFDjU'},{t=15,z=5},{'ÀGBEVzFL XÃedD.'}}},
{{'Ø ÙW^Cz=HĞ¥ÚKL O]BLÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'öwÁ]pPHÀÎõRdğIYVCZñ'}},{{'ÀİMìBÒ'},{m=-4},{'úÚLáM õHşÈGPQPÔ@BVF+U.'}}},
},bus={{{'ü çUCKP=uqZZH÷MÚfiK*ä.'},{{'À'},{t=8,l=8,m=5},{'şÈMHĞ¢ãKJÍ@B*ÎIZ.'}},{{'ØÜIò'},{l=-6},{'úÚÕM *îsõÿôHĞ¢ãKïCV.'}}},
{{'şwCLK-AY&XUrVFzrUHĞ£CÍKMÚ*.'},{{'ÀNÎìXUEğÁ'},{l=8,z=2},{'Ğ¢ğIÚÈÑŠÖçUæHĞ“GCo.'}},{{'÷TÊûsFhı'},{l=-12},{'úÔfÜMBBpÜMBEW+U.'}}},
{{'Ğ–eÿh*p+]eC&GÊyfFAYMİIä.'},{{'ü Ï^[OùFhEáz'},{t=35,f=10,l=12,m=14},{'Ğ£PHĞœMêYMBEUNrázÙFÔLZ]ğsM.'}},{{'Ğ˜ÊJAsBG'},{t=12,l=4,z=6},{'øÁßRVNYH÷TMFÄëù ZKñ'}}},
{{'ĞœMusÖÛ @VABÛRGîHûĞ¯ uF*YVı.'},{{'ş=ÛBBÆîsS'},{t=10,f=3,m=8},{'Ğ‘êhMHĞ—QEYW@.'}},{{'÷ÊU'},{m=-3},{'şÇ^Y@ àEJIyÕU.'}}},
},train={{{'øAP WGoHĞ“ÕuÁ hs@.'},{{'Ğ¢'},{t=12,z=3},{'öDMBy VJHüjAÕSMAÙÏrBË.'}},{{'Ğ•ÿÁ ÕuBéDjÇ'},{l=-7,m=3},{'üjAËFÈÃHöR+-ÅDJhM .'}}},
{{'÷áÑ„ã pÜFAEä]IwXeHĞ¢PÑ„éC[S.'},{{'Ğ–'},{t=25},{'Ğ§NÛ oùÊÌKEÆÁRDÅÇFWZGEhEyJÃO.'}},{{'À[B*ÅO'},{t=8,r=12,z=8},{'ÀGMH÷POuMFLyL ÿÁrÑ„Ë.'}}},
{{'Ğ‘AÅVß&-L VàEo*ÒuBp Où.'},{{'úçUSíBMìáî'},{t=22,z=4,k=1},{'Ğ¯OùABJAË&rÆXOTHøEBAZñ'}},{{'şfÌIEçù'},{l=-20,r=5},{'şfÌB*Á WÁ BÉU]î=ñ'}}},
{{'øAğÛCáÖQW]T:éÑZ]LÛCOFÚp Wù.'},{{'ÀSãÒS'},{t=6,m=12,f=3},{'ü[ùEğsMB*XF*WNñ'}},{{'ø '},{m=-6},{'Ğ–O Á *îsõÿ^BLÁ Yp W.'}}},
},plane={{{'Ğ›×^ÒZ Ì BpMßH÷PêáîALÁKO.'},{{'Ğ£ì BN'},{t=15,z=6},{'ĞœZ ÕÁ *ÉU]î=CBÏw]ÈJÿO.'}},{{'Ğ¢ÌITuÉ'},{r=10,fu=-8},{'÷PêDMAJCÒZJ.'}}},
{{'À ÆKLTÊòràEÕHûöÚZFqJU^ÜıHüÜ j.'},{{'÷ÍÊz'},{t=8,l=10,fu=-6,m=8},{'Ğ–*áMAQNõHøCàFÔëŞU.'}},{{'şNÊå'},{l=-3},{'úÚáMR]Ü]L.'}}},
{{'÷Ù~^*Z^C×fCFTVßFq]CJÃOô.'},{{'Ğ£ '},{fu=-7,z=3},{'öuæÌHĞ˜BLTMİ.'}},{{'ÀGWìL O'},{r=8,t=-4},{'ÀGÏHøADCDMIX*Åùe.'}}},
{{'èD ğsÁ&LKYYO~pÜoÖáFNÛ äqßKZEù.'},{{'ÀiìBV'},{t=-15,fu=-12,z=5},{'Ğ£PBAÎŞIÌKEù.'}},{{'Ğ˜BEëJ'},{z=12,k=2},{'ÀiãdL@FdÅMB[Dw.'}}},
},}g.EV=aM
g.EV=aM
local cv={call={{'÷PByIEİHöÙÿ@AIEeBĞœOD.'},{'Ğ“SPIfM@ßHĞ¢ğIEoqYõKpJ+ñ'},{'ü[ÎED@ErËÿHøqX[@ Dj.'}},
lorry={{'ÀGWHØêZCzDYFÔNS.'},{'Ğ¯AAF]ïAÈÿM.'},{'Ø+îFJòÌEBLç@EGUHĞ“z qÑ]hËe.'}},
bus={{'ü[ÎED@HÀÜRBÓÊ=V.'},{'Ğ Ûæ^ZÒHĞwêqùBÆMAÎIM.'},{'èQã pæPHĞ–Põÿ]JMBæZ.'}},
train={{'ü[ÁAp=MHÀİMBÎWFLÏ.'},{'Ğ oÌEùåHöZGRÚğIYVFÄRZG.'},{'öVê*HÀ@@B^iÕ.'}},
plane={{'öY~áHĞ§^LßFdZñ'},{'Ğ›Á *GHĞœ*DMAPCB[Mñ'},{'Ğ‘[ÙTHÀdz@Ã.'}},
}local function bn(a,V)local h=b.person
a.late=a.late+(V.t or 0);a.load=S(a.load+(V.l or 0),0,100);a.z=a.z+(V.z or 0);a.fuel=S(a.fuel+(V.fu or 0),0,100)a.used=a.used+E(0,V.t or 0);a.clock=a.clock+(V.t or 0)/60
h.cash=h.cash+(V.c or 0);h.mood=S((h.mood or 60)+(V.m or 0),0,100)
if V.f and b.Politics then b.Politics.addFame(a.h,V.f)end
if V.k then Y.gainCraft(h,P.current and P.current.craftId or 19,V.k)end
if V.r and q(100)<=V.r then g.crash(a)end
end
function g.crash(a)local h=b.person
a.load=E(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if q(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and c('Àİs+FÄpÃM JD&ûörôõHüJoı.')or c('şEjAçMİI+UHĞ“z =ÛBzñ'))
g.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(h,({'ribs','arm','head','cut'})[q(4)],c('ĞoiéÅñ'))or'')end
function g.risk(a,d)local l,i=a6(a),P.current
local J
if a.m=='plane'then J=d==1 and 3+l.hill*5+(a.wx==3 and 10 or 0)or d==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
local b9=a.m=='train'and 0.5 or 1
J=5+l.hill*4+(l.river and 2 or 0)+(l.night and 5 or 0)+(ag.ADD[a.wx]+(a.wx==5 and(l.hill>0 or l.river)and 8 or 0))*b9
J=J*({0.35,1,1.4+(ag.FAST[a.wx]-1.4)*b9})[d]end
J=J*(1+E(0,a.z-40)/50)*(1.15-Y.craftLevel(b.person,i and i.craftId or 19)/160)
return S(I(J*(a.q or 1)),1,85)end
function g.here(a)if not a.q then return a6(a).town end
local x=a.path[a.i];local t=x and x>=1 and x<=b.totalHex and v.S(x)return t and t~=a.h and t~=a.to and not v.Cities()[t].ghost and t or nil
end
function g.minutes(a,d)local _=a.hrs*60/a.n
if a.q then return _*({1.3,1,0.74})[d]*ag.SLOW[a.wx or 1]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return I(_*(1-a.wind[d]*0.1))end
return I(_*({1.25,1,0.8})[d]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function g.go(d)local a=g.cur
if not a or a.ev or a.fin then return false end
if a.broken then b.err=c('÷YMALOCáÌ.');return false end
return y.tx(function()local l,h=a6(a),b.person
local s=a.q or 1;a.sp=d
local A,cY=g.minutes(a,d),g.risk(a,d)a.msg=nil
a.late=a.late+A-(a.q and a.hrs*60/a.n*1.04 or I(a.hrs*60/a.n*1.04));a.used=a.used+A;a.clock=a.clock+A/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[d]*s)+(l.night and 5*s or 0)if a.m=='plane'then a.fuel=a.fuel-I(86/a.n*(1-a.wind[d]*0.1)*(d==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[d]*s-O(12,l.hill*5*s)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c('À MFçRDMHÀ[äALOMBÓOñ')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,0.95,1.15})[d]or I(80/a.n*({0.85,1,1.4})[d]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=E(0,a.load-40);a.used=a.used+90;a.msg=c('Ğ‘BDH÷PB*×Fr~DHĞ‘eÚëÛB*Pàñ')
else a.late=a.late+40;a.used=a.used+40;a.msg=c('Ğ‘eÚW@ßH÷juÌKBqTODG^ENBBÈJU.')end
end
if q(100)<=cY then
local at=q(3)if a.q and a.m~='train'and b.Fix and a.i<a.n and q(100)<=55 then b.Fix.breakdown(a)else
a.msg=(a.msg and a.msg..' 'or'')..D(cv[a.m][at])aI(a,12+q(18));a.load=E(0,a.load-5-q(14))if q(100)<=7 then g.crash(a)end
end
end
if not h.alive then return true end
if a.m=='bus'and l.town and not a.q then local o=q(9)-4;a.pax=S(a.pax+o,2,40)end
if a.q and a.m=='bus'and g.here(a)and a.stop~=a.i and not(a.i>1 and v.S(a.path[a.i+1])==v.S(a.path[a.i]))then
a.load=E(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c('úçUrÆMHĞ¢GCfPB×BBğIJToõKÈ ÑZRî.')
end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=q(3),s=q(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=q(4),g=1}else g.arrive()end
return true
end
bE(a)local t=a.q and g.here(a)if t and t~=a.seen then a.seen=t;a.msg=(a.msg and a.msg..' 'or'')..c('öRÑŠMByj ')..v.title(v.Cities()[t])..(a.m=='train'and'.'or c('HĞ—ÎIÉIpJT.'))end
if not a.broken and q(100)<=55*s then
local ae=#aM[a.m];local K=q(ae);if K==a.last then K=K%ae+1 end
a.ev=K;a.last=K
end
return true
end)end
function g.halt()local a=g.cur
if not a or a.ev or a.fin then return false end
local t=a.q and g.here(a)if a.z<10 and not(t and a.m=='bus'and a.stop~=a.i)then b.err=c('ödÿÁ hDMFB×XìÎI+W.');return false end
return y.tx(function()a.z=E(0,a.z-22);bn(a,{t=t and a.m=='bus'and 8 or 15})a.msg=c('óDÏHøBLOÏFp]O.')if t and a.m=='bus'and a.stop~=a.i then local as,b4=q(5),q(6);a.stop=a.i;a.pax=S(a.pax-as+b4,2,40);a.load=O(100,a.load+6);a.msg=c('úçUTHöÏ&')..as..c('FwÏ&')..b4..'.'end
return true
end)end
function g.fill()local a=g.cur
if not g.here(a)then b.err=c('Ğ‘eÚÉIZEyjÓHşÛCEÏà.');return false end
if a.fuel>92 then b.err=c('Ğ‘uBÙuL.');return false end
if b.person.cash<2 then b.err=c('ø $2.');return false end
return y.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;bn(a,{t=8});a.msg=c('À[Ç^HØJÿuÆÁ DEBÆ@FTuÙFfåA×.');return true end)
end
function g.onward()local a=g.cur
if not a or not a.q or a.ev or a.fin then return false end
local c6=a.wx
for X=1,80 do
if not g.go(a.sp or 2)then break end
if g.cur~=a or a.broken or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=c6 or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or g.here(a)then break end
b.pause(1)end
return true
end
function g.answer(d)local a=g.cur
local K=a and a.ev and aM[a.m][a.ev]if not K then return false end
return y.tx(function()a.ev=nil;a.msg=D(K[d+1][3]);bn(a,K[d+1][2]);return true end)end
function g.brake(d)local a=g.cur;local aa=a.fin
local ao=S(4-I((aa.w+aa.s+(aa.wx>1 and 2 or 0))/2.4),1,3)return y.tx(function()a.fin=nil
if d==ao then a.load=O(100,a.load+6);a.msg=c('öDMBòIyòHşÇ^fM É.')elseif d<ao then aI(a,8);a.msg=c('Ğ—QãÒ@BJÔBLBuğGr*Ëp rãÉJ.')
else a.load=E(0,a.load-22);a.msg=c('ÀGMBğGÚ*AoYHĞ§ôXdLBW.');if d-ao>1 and q(12)==1 then g.crash(a)end end
if b.person.alive then g.arrive()end
return true
end)end
function g.land(d)local a=g.cur;local aa=a.fin
return y.tx(function()if d==5 then
if a.fuel<12 then b.err=c('øAZG^z hQKeY.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;aa.w=q(4);return true
end
a.fin=nil
local b7=(d-aa.w)%4
if b7==0 then a.load=O(100,a.load+8);a.msg=c('÷PBÆRVJFWFTéÅîHÀdM.')elseif b7==2 then a.load=E(0,a.load-25);a.msg=c('öVN ZMéÌHÀ[İdQ@FpãAhQ@.');if q(100)<=5 then g.crash(a)end
else a.load=E(0,a.load-10);a.msg=c('Ğ‘WwRVNH÷PB*XÔWÎFLZ]*zFLZ]L=ÿMÃIBP.')end
if b.person.alive then g.arrive()end
return true
end)end
function g.arrive()local a,i,h=g.cur,P.current,b.person
local bk=a.back and a.h or a.to
local bq=E(1,I(a.used/60))if a.q and a.plan then a.late=I(a.used-a.plan)end
if i then i.leaveUntil=w()+G(bq/12)+6 end
h.energy=E(8,h.energy-I(a.z*0.7))
a.at=1;a.over=nil;a.used=0;a.late=I(a.late);a.load=I(a.load)if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c('øAW+U^M@BLÇ^.')end end
g.quiet=true
local ad=cw.ride(bq,'ride',v.Cities()[bk].cells[1])g.quiet=nil
if not ad or not h.alive then g.cur=nil;return end
g.km=g.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local ax,B=a.late+(a.out or 0),3
if ax>10 then B=B-1 end;if ax>45 then B=B-1 end;if ax>120 then B=B-1 end;if a.load<75 then B=B-1 end;if a.load<45 then B=B-1 end
if a.m=='call'then B=a.stars and E(0,a.stars-(B<2 and 1 or 0))or 0 end
B=E(0,B)local ar=I(a.pay*({0.2,0.6,1,1.35})[B+1])g.n=g.n+1;g.best=E(g.best,a.d*10)h.cash=h.cash+ar
local l=({c('Ğ   .'),c('şMFBËU.'),c('Ğ¥j^Å.'),c('Ğ qTuEUÙ.')})[B+1]
l=l..' '..(ax>5 and c('úLÓOFÌ&')..ax or c('ö'))..'. '..D(cn[a.m])..': '..a.load..'%. '..c('Ğ  ')..b.dollars(ar)..'.'if i then
i.leaveUntil=0;i.shiftsDone=O(6,(i.shiftsDone or 0)+S(I(bq*2/8),1,4));i.lastShiftDay=w()
local aX=1+B;Y.gainCraft(h,i.craftId or 19,aX);l=l..' '..Y.craftName(i.craftId or 19)..' +'..aX..'.'end
if g.n%6==0 and g.n<=18 then l=l..c(' ö]=N@BÅdLMñ')end
b.log(c('Ğ '),v.title(v.Cities()[a.to])..'. '..l)
g.cur=nil;g.last=(a.msg and a.msg..' 'or'')..l
b.Items.syncHousing();b.screen='run'end
function g.home()local a,h=g.cur,b.person
if not a or not a.at then return false end
if h.energy<30 then b.err=c('÷YMA×SÎ&ÌÔ30 XGD.');return false end
if(b.hour or 8)>16 then b.err=c('øAUI~h×DŞHĞ£G.');return false end
return y.tx(function()local s={};for d=#a.path,1,-1 do s[#s+1]=a.path[d]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=s,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
a.out=a.q and E(0,a.late)or nil;bA(a)if a.pax then a.pax=5+q(16)end
bE(a);b.screen='run'return true
end)end
function g.locked()return g.cur~=nil and not g.cur.at end
local function c_(a)local cT=b.oy;b.oy=0
local Z=a.at and#a.path or O(#a.path,G((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local b8=v.travel(a.path,Z,a.m=='plane')local f,e=b8(a.path[Z])if a.m=='plane'then
local bC,C=b8(a.path[#a.path]);local z=E(1,((bC-f)^2+(C-e)^2)^0.5)for d=34,O(z,420),22 do local p,H=f+(bC-f)*d/z,e+(C-e)*d/z;local K,aa=p+(bC-f)*12/z,H+(C-e)*12/z
if p>2 and p<478 and K>2 and K<478 and H>90 and H<425 then for s=-1,1 do b.line(p,H+s,K,aa+s)end end end
end
if a.wx and not a.at then ag.paint(a.q and a.wx or a.wx,86,428)end
b.cut(f-30,e-21,60,36);b.box(f-30,e-21,60,36);b.box(f-29,e-20,58,34);b.pic(a.m,f,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cT
end
local function bo(f,e,cM,C)
b.text(f,e,cM,150,15);b.box(f+136,e+2,84,12);if C>0 then b.ink(f+138,e+4,G(80*O(100,C)/100),8)end
end
local function bW(a)local x=G(a.clock)%24;local A=G(a.clock*60)%60;return(x<10 and'0'or'')..x..':'..(A<10 and'0'or'')..A end
local cr={{'Ğ¢'},{'ú'},{'Ğ‘'}}
local ci={{'ø'},{'ö '},{'ø '}}local cp={{' '},{' '},{' õ'},{' '}}local function aF()local a,i=g.cur,P.current
if not a then
local A=g.mode()if not A then b.screen='jobs';return end
b.header(A=='call'and c('ö  õ')or c('Ğ '),c('×XKG]tÅ= ')..g.n..c(',  ')..g.km)local e=80
if g.last then e=b.wrap(g.last,e,444,24,7)+12 end
local ac=g.offers()if#ac==0 then b.wrap(A=='plane'and c('şz ÑGG= LêV.')or c('úõA+åAQ&BXÚj hpÚqÑ.'),e,444,26)end
for d,u in ipairs(ac)do
b.card(8,e,464,96,function()g.last=nil;g.start(u)end)b.bold(18,e+8,v.title(v.Cities()[u.to]),290,22);b.bold(330,e+8,b.dollars(u.pay),110,22)b.text(18,e+40,u.d*10 ..c(' ]Â·éXrDjrä= ')..u.h,430,18)
b.text(18,e+66,A=='call'and D(aK[i.craftId])or A=='lorry'and c(': ')..D(aZ[u.g])or A=='train'and c('æ^ç')or A=='bus'and c('qçUTBEj')or c('dBLÙ'),430,17)
b.text(446,e+34,'â€º',20,24)e=e+104
end
if e<560 then b.wrap(A=='call'and c('şjRRsÁCF*ÉCÍVCwÁ ÍEzTHö= oÖJéÎŞI+FK+EpÃKBQFBËo.')or c('ö ÅC×RsÁC&WGDFLXFõB*jHö ï]jCÒÔpNQíBLŞHĞ—AÅqQKò M=.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local bk=a.back and a.h or a.to
c_(a)b.header(v.title(v.Cities()[a.back and a.to or a.h])..' - '..v.title(v.Cities()[bk]),a.at and c('')or bW(a)..' Â· '..D(a1[a.wx])..c(' tDMİI]')..a.d*10-G(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c('öéjC')..v.title(v.Cities()[a.to])..(a.late>5 and c('FLÓOCÌ&')..a.late or c(', '))..'. '..c('øà ËeHĞœÔLŞFYÉìYW BòÌßéOCŞB+.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c('öŞíAÍ'),function()if b.person.energy<15 then b.err=c('÷YMAğsO&ÌÔ15 XGD.')else y.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c('úJÇ^Å'),a.todo and function()b.confirm(c('Ğ£QFhÃIAÍ?'),c('öqMHĞ—AÙWRÛ LBhpQŞ.'),g.home,c('Ğ£'))end or g.home)
b.btn(244,616,228,62,c('úfVIj'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
if a.q then
local o,bZ=g.spare(a),a.t0+a.plan/60
b.text(16,418,c('÷ ')..bW({clock=bZ})..(bZ>=24 and c(' ')or'')..(o>=0 and c(' tpq&')or c(' thoV&'))..ap(o),300,17)
else b.text(16,418,a.late>5 and c('úoVF&')..I(a.late)or a.late<-5 and c('èC*&')..-I(a.late)or c('ÀEJÃOõ'),220,17)end
if a.pax then b.text(a.q and 324 or 246,418,c('ö : ')..a.pax,a.q and 142 or 220,17)elseif a.m=='lorry'then b.text(324,418,D(aZ[a.back and a.g%#aZ+1 or a.g]),142,17)end
local bz=a.m=='train'and b.year<1956
bo(16,440,a.m=='lorry'and c('Ğ“ ù')or a.m=='train'and c('À')or c('ş'),a.load)bo(246,440,bz and c('À')or c('Ğ¢'),bz and a.st or a.fuel)
bo(16,460,c('Ğ£'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.broken and b.Fix then return b.Fix.panel(a,e,'run')end
if a.ev then
local K=aM[a.m][a.ev]e=b.wrap(D(K[1]),e,444,22,4)+8
for d=1,2 do b.btn(8,652+(d-1)*62,464,58,D(K[d+1][1]),function()g.answer(d)end)end
return
end
if a.fin then
local aa=a.fin
if a.m=='train'then
e=b.wrap(c('öğsBğGH÷çy')..D(({{'Á'},{''},{'Á'}})[aa.w])..c(',  ')..D(({{''},{''},{''}})[aa.s])..c(',  ')..(aa.wx>1 and c('')or c(''))..c('HĞ§][CqBX B]ÒÅF]JCZÒŞ.'),e,444,24,5)+10
for d,o in ipairs({{'Ğ£ áÑ„JFMT'},{'Ğ£RXTæ'},{'Ğ£ ÒEğGY'}})do b.btn(8,594+(d-1)*60,464,56,D(o),function()g.brake(d)end)end
else
e=b.wrap(c('öOrLİHöVN Ö')..D(cp[aa.w])..c('H÷ŞíÆRVJH÷ TW^DjdÚVFABU.'),e,444,24,4)+10
e=586
for d,o in ipairs({{'øİ]*ò'},{'ø '},{'ø õ'},{'ø '}})do b.btn(8+(d-1)%2*236,e+G((d-1)/2)*62,228,56,D(o),function()g.land(d)end)end
b.btn(8,e+124,464,54,c('öZG^z tZÏE-10'),function()g.land(5)end)
end
return
end
local l=a6(a)local p={}if l.hill>0 then p[#p+1]=c('')end
if l.wood>0 then p[#p+1]=c('')end
if l.water>0 then p[#p+1]=c('')end
if l.river and a.m~='plane'then p[#p+1]=c('')end
if l.night then p[#p+1]=c('')end
if l.town and l.town~=g.here(a)then p[#p+1]=c(' ')..v.title(v.Cities()[l.town])end
if a.q then e=b.wrap(c('À: ')..ag.ahead(a.sky,a.i)..'.',e,410,21,2)end
if e<570 then e=b.wrap(c('öğs&')..(p[1]and table.concat(p,', ')or c('GY~j'))..'.',e,410,21,1)+4 end
e=606
for d=1,3 do
local f=8+(d-1)*156
b.card(f,e,152,96,function()g.go(d)end)b.bold(f+4,e+8,D((a.m=='plane'and ci or cr)[d]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[d]>0 and c('VNér')..a.wind[d]or a.wind[d]<0 and c('VNéÈ ')..-a.wind[d]or c(''))or E(1,I(g.minutes(a,d)))..c(' '),144,16,true)
b.text(f+4,e+66,c(' ')..g.risk(a,d)..'%',144,17,true)end
e=e+104
local n=a.q and 152 or 228
b.btn(8,e,n,56,c('úçUT'),g.halt)if bz then b.btn(a.q and 164 or 244,e,n,56,c('Ğ£'),function()y.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;aI(a,10);a.load=E(0,a.load-6);a.msg=c('÷ãMEË& Áé+FdÅ@FÄëM.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,e,n,56,g.here(a)and c('ØJêt$2')or c('Ğ—'),g.fill)end
if a.q then b.btn(320,e,152,56,c('ş '),g.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{'Ğ '},
{'ş=ÉBárEjAùP^BuGåHöRsÁCTõ VrT.'},{'øATÕ^VC×NSCXHóXA*ğÁ:éÌõ LİrYFy[[Á BáÚFÙ]êWäVíTYwHûØı LToVFVCBuGrÈÇ]XHûúçUTı OáÖDMDFyjCÉIpJTFZqeÖGH÷MÃ&OCB@BQSCáDN.'},
{'ÀQApÃKKGêBKZFyTWRC=ÛÏHúLÓOC*AäAÑŠsÖLBÁ.'})y.reg('runs',{reset=function()g.cur,g.km,g.n,g.best,g.last,g.day,g.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=g.cur,km=g.km,n=g.n,b=g.best,r=g.rest}end,setExtra=function(f)g.cur,g.km,g.n,g.best,g.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0;local a=g.cur;if a and a.q and not a.plan then a.late=0;a.sky=nil;bA(a);a.i=1 end end,day_step=function()local a=g.cur;if a and a.at and(not P.current or P.current.cid~=a.h or P.current.leaveUntil and w()>P.current.leaveUntil)then g.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(an)if g.cur then an[#an+1]={c('Ğ :RNÌßéj ')..v.title(v.Cities()[g.cur.h]),b.go('run')}elseif g.mode()and v.S(b.hero)==P.current.cid then if g.mode()~='call'then an[#an+1]={c('ö  '),b.go('run')}elseif w()>=(g.rest or 0)and#g.offers()>0 then an[#an+1]={c('öqKyP'),b.go('run')}end end
end,screens={run=aF},})
end
do
local b=y.V
local G,O,E,I,S,ap=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c=b.L
local v,Y,L,P=b.World,b.Hero,b.Scene,b.Jobs
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function w()return b.elapsed or 0 end
local m={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=m
local bJ={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local bR={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
m.BY,m.ROLE=bJ,bR
function m.kind(i)return i and(bR[i.roleId]or bJ[i.craftId or 3])end
function m.pick(i)local d=m.kind(i)if d=='cut'then return({'cut','dx','cut','scale'})[q(4)]elseif d=='dx'then return q(2)==1 and'dx'or'scale'elseif d=='scale'and i.roleId==55 then return q(2)==1 and'dx'or'scale'end
if d=='motor'or d=='wheel'then if b.year<1912 then return'load'end;return q(3)==1 and(d=='motor'and'wheel'or'motor')or d end
if d=='wire'and b.year<1890 then return'pipes'end
if m.more and m.more[d]then return m.more[d](i)end
return d
end
local function b2()local i=P.current;local o=Y.craftLevel(b.person,i and i.craftId or 3);return o<30 and 1 or o<60 and 2 or 3 end
local F={}m.G=F
local function ab(af,c5)local a,h,i=m.cur,b.person,P.current
a.stars,a.text=af,c5
b.Odds.xp(2+af*3)if a.gig then a.gain=b.Gigs.done(a,af);return end
local aV=b.Runs and b.Runs.cur
if aV and aV.at and aV.todo then aV.todo,aV.stars=nil,af end
if#m.log<4 and(af==3 and q(2)==1 or af==0 and q(3)==1)then m.log[#m.log+1]={k=a.k,s=af,d=w()+15+q(40)}end
local l=''m.n=m.n+1;if af==3 then m.three=m.three+1 end
if i then
local ar=af>0 and E(1,I(i.weeklyPay*({0.04,0.09,0.16})[af]))or 0
if ar>0 then h.cash=h.cash+ar;l=c('ş ')..b.dollars(ar)..'. 'end
local aX=({1,1,2,4})[af+1];Y.gainCraft(h,i.craftId or 3,aX);l=l..Y.craftName(i.craftId or 3)..' +'..aX..'. 'if af==0 then h.stress=O(100,(h.stress or 0)+8);l=l..c('ø +8. ')end
if af==3 then
h.mood=O(100,(h.mood or 60)+8)if b.Politics then b.Politics.addFame(i.cid,2)end
l=l..c('úRq=ãŞH')if m.three%5==0 then h.hasRec=true;l=l..c('øMOuYÃMR]ÅWeÓùõH')end
end
end
a.gain=l
b.log(c('Ğ '),D(F[a.k].name)..': '..({c(' '),c('Á'),c(''),c('ÿ')})[af+1]..'.')end
local function c8(f,e,J,aa)for d=-J,J,2 do local n=G(aa(d));if n>0 then b.ink(f-n,e+d,n*2+1,2)end end end
local function al(cH)return function()y.tx(function()cH(m.cur);return true end)end end
m.finish,m.act=ab,al
local cq={{{''},{''},{'  ù'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'[ÔJo'},{'[ÔL W'}},
{{' '},{''},{'MEPp'}},{{''},{''},{' Á'}},{{'É TR'},{' '},{' '}},
}local aN={{{'À'},1,2,1,1,2,1},{{'öİMOCÁæ'},2,3,1,2,1,1},{{'Ğ'},1,3,1,2,3,1},{{'Ğù'},1,2,2,2,1,1},{{'ú'},1,2,3,1,1,2},{{'Ğœ'},3,1,1,3,1,3},{{'Ğ¯ '},1,1,3,3,1,3},{{'Ğ‘[UCNù'},3,1,1,1,1,1},{{'À'},1,1,1,1,1,1},{{'Ğ‘'},2,2,1,2,2,1},
}m.ILL=aN
F.dx={name={'ÀiÁ][U'}}function F.dx.new(a,U)a.ill,a.seen,a.max,a.who=q(#aN),{},U==1 and 4 or 3,q(900)local u,ak={a.ill},{[a.ill]=true}while#u<5 do local d=q(#aN);if not ak[d]then ak[d]=true;u[#u+1]=d end end
table.sort(u);a.o=u
end
local function cz(a)local e=72
for X,r in ipairs(a.o)do
local l=''for d=1,6 do local o=aN[r][d+1];if o>1 then l=l..(l~=''and', 'or'')..D(cq[d][o])end end
b.bold(16,e,D(aN[r][1]),448,20)e=b.wrap(l==''and c('Á DMUCyU')or l,e+26,444,21,3)+12
end
b.btn(8,622,464,60,c('ü '),al(function()a.book=nil end))end
local bK={{''},{''},{''},{''},{''},{'ù'}}F.scale={name={'Ğ›TDEEÅù'}}
function F.scale.new(a,U)a.w=U==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+q(U==1 and 12 or 39);a.drug[d]=(q(2)+(d-1)*2-1)%#bK+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
m.DRUG=bK
F.pipes={name={'÷'}}local a_,a0={0,1,0,-1},{-1,0,1,0}local function by(A,o)for X=1,o do A=((A<<1)&15)|(A>>3)end;return A end
function F.pipes.new(a,U)a.w,a.h=U==1 and 4 or 5,U==3 and 5 or 4
local n,x=a.w,a.h
local M
for X=1,60 do
local Z,ak,R=1,{[1]=true},{1}
while Z~=n*x do
local u={}for z=1,4 do local f,e=(Z-1)%n+a_[z],G((Z-1)/n)+a0[z];if f>=0 and f<n and e>=0 and e<x and not ak[1+f+e*n]then u[#u+1]=1+f+e*n end end
if#u==0 then break end
Z=u[q(#u)];ak[Z]=true;R[#R+1]=Z
end
if Z==n*x and(not M or ap(#R-(n+x+1))<ap(#M-(n+x+1)))then M=R end
end
M=M or(function()local s={};for f=1,n do s[f]=f end;for e=2,x do s[#s+1]=e*n end;return s end)()local A={}for r=1,n*x do A[r]=({5,3,3,7,5})[q(5)]end
local function a2(p,H)local K=H-p;return K==1 and 2 or K==-1 and 4 or K==n and 3 or 1 end
for d,r in ipairs(M)do
local p=d==1 and 4 or a2(r,M[d-1]);local H=d==#M and 2 or a2(r,M[d+1])
A[r]=(1<<(p-1))|(1<<(H-1))end
local ao=0
for r=1,n*x do local o=q(4)-1;local bD=A[r];A[r]=by(bD,o)end
for X,r in ipairs(M)do for o=0,3 do local p=A[r];local d=X;local cU=d==1 and 4 or a2(r,M[d-1]);local cV=d==#M and 2 or a2(r,M[d+1]);if by(p,o)==(1<<(cU-1))|(1<<(cV-1))then ao=ao+o;break end end end
a.m,a.need,a.n=A,ao,0
end
function F.pipes.lit(a)local n,x,ay,s,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then s[1]=1;ay[1]=true end
while d<=#s do
local r=s[d];d=d+1
for z=1,4 do if a.m[r]&(1<<(z-1))~=0 then
local f,e=(r-1)%n+a_[z],G((r-1)/n)+a0[z];local i=1+f+e*n
if f>=0 and f<n and e>=0 and e<x and not ay[i]and a.m[i]&(1<<((z+1)%4))~=0 then ay[i]=true;s[#s+1]=i end
end end
end
return ay,ay[n*x]and a.m[n*x]&2~=0
end
function F.pipes.draw(a,e)local ay=F.pipes.lit(a)local l=G(O(420/a.w,440/a.h));local bG=G(240-l*a.w/2)b.text(16,e,c('À=jZ&')..a.n..c(' táDN Sßé')..a.need,448,18);e=e+32
b.ink(bG-16,e+l/2-5,16,11);b.ink(bG+l*a.w,e+l*(a.h-0.5)-5,16,11)for r=1,a.w*a.h do
local f,a7=bG+(r-1)%a.w*l,e+G((r-1)/a.w)*l
b.box(f,a7,l,l)local aP,aQ,t=f+l/2,a7+l/2,7
for z=1,4 do if a.m[r]&(1<<(z-1))~=0 then
local bi,bj=z==4 and f or z==2 and aP or aP-t,z==1 and a7 or z==3 and aQ or aQ-t
local bh,bg=z%2==0 and l/2 or t*2,z%2==1 and l/2 or t*2
b.ink(bi,bj,bh,bg);if not ay[r]then if z%2==0 then b.cut(bi,bj+3,bh,bg-6)else b.cut(bi+3,bj,bh-6,bg)end end
end end
if ay[r]then b.ink(aP-10,aQ-10,20,20)else b.ink(aP-10,aQ-10,20,20);b.cut(aP-7,aQ-7,14,14)end
b.hit(f,a7,l,l,al(function()a.m[r]=by(a.m[r],1);a.n=a.n+1
local X,ad=F.pipes.lit(a)if ad then ab(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c('ó! Ğ“-ÄyÕCÌBBTMBED+.'))end
end),'piece')end
end
F.lathe={name={'Ğ¢Y~VM'}}local ct={{{'Ğ¨'},{'Ğ '},{'Ğ¨'}},{{'Ğ‘[CUOù'},{'øù'},{'Ğ›'}},{{'úGÇ^Åù'},{'Ğ§D=^Åù'},{'Ğ¨Ñ„'}},{{'Ğ¢'},{'Ğ '},{'Ğ¨'}}}
local co={1,2,3,4,3,3,3,[19]=3,[21]=4}function F.lathe.new(a,U)a.over,a.size,a.n,a.max,a.a=26+q(22),40+q(50),0,9-U,b2()end
function F.lathe.draw(a,e)local i=P.current;local t=ct[co[i and i.craftId or 3]or 3]b.bold(16,e,c('ø ')..a.size..c(' ,  ')..a.size+a.over,448,22)
b.text(16,e+30,c('ÀGX= DMİ&')..a.max-a.n,448,18);e=e+66
local u,n=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-n,300,n*2);b.box(69,e+106-n,298,n*2-2)for d=0,7 do b.line(80+d*36,e+105-n,72+d*36,e+105+n)end
for d=0,18 do b.ink(68+d*16,e+64,9,2);b.ink(68+d*16,e+145,9,2)end
b.g:polyline({368,e+105-G(n)+u,386,e+85-G(n)+u,440,e+85-G(n)+u,440,e+105-G(n)+u,368,e+105-G(n)+u})b.text(372,e+52,c(''),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bx=({3,2,1})[a.a]local aA={{9,3+bx},{4,bx-1>0 and bx-1 or 1},{1,0}}for d=1,3 do
local f=8+(d-1)*156
b.btn(f,e,152,92,'',al(function()local p,H=aA[d][1],aA[d][2];local bX=E(1,p-H+q(H*2+1)-1)a.over=a.over-bX;a.n=a.n+1;a.msg=c('÷ ')..bX..c(' ')
if a.over<0 then
if a.over==-1 then ab(1,c('øA@ÏV ZHşVMIÏFÔqÏù.'))else ab(0,c('ØLGÏHşVMILÎ@B*DerTuëN.'))end
elseif a.over==0 then ab(3,c('èNéJNHĞœDN @@ NåF BBLM zrçå.'))elseif a.n>=a.max then ab(a.over<=2 and 2 or a.over<=6 and 1 or 0,c('Ğ˜DzeKPHúDMİIÏO @ÏVG&')..a.over..'.')end
end))b.text(f+4,e+12,D(t[d]),144,16,true);b.bold(f+4,e+50,aA[d][2]==0 and'1'or E(1,aA[d][1]-aA[d][2])..'-'..aA[d][1]+aA[d][2],144,22,true)end
b.btn(8,e+106,464,58,c('÷ÊTuÉ'),al(function()ab(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c('÷MHĞ›O @ÏVG&')..a.over..'.')end))
end
local a9={1,5,10,25,50,100,200}local bI={{'şAqÈW'},{'ĞœMuqpÃW'},{'Ğœ'},{'÷ÙiFSÖî'},{'Ğ£ù'}}
F.till={name={'úNsIrT'}}local function cG(o)local d=0;for r=#a9,1,-1 do d=d+o//a9[r];o=o%a9[r]end;return d end
local function cR(o)return'$'..o//100 ..'.'..(o%100<10 and'0'or'')..o%100 end
function F.till.new(a,U)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aU=U==1 and q(38)*5 or q(380);a.q[d]={aU,aU<=100 and(q(2)==1 and 100 or 200)or aU<=200 and 200 or 500,q(#bI)}end end
m.BUYER=bI
function m.change(a,au,o)local s=a.q[a.i];local ao=s[2]-s[1]if au~=ao then a.bad=a.bad+1;a.note=c('ÀG^LåQP&TFYEE')..cR(ao)..'.'else a.more=a.more+o-cG(ao);a.note=c('ÀG^LåQPI=[e.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;ab(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c('úNsIJçËH÷ÈêÓCLOË.')or c('÷SMBÉFGWF]áU.'))end
end
local ck={{'Ğ‘ÿ'},{'ü'},{'Ğ‘'},{'Ğ£'},{'Ğ“'},{'ü'},{'À'},{'Ğ§'},{'ü'}}local bb={{'Ğ¢'},{'À'},{'Àù'},{'şÑ'},{'÷'},{'À'},{'Ğ‘'},{'÷Á'},{'üù'}}
F.order={name={'öÁ  '}}function F.order.new(a,U)a.s,a.put={},{};local ak={};while#a.s<3+U do local d=q(9);if not ak[d]then ak[d]=true;a.s[#a.s+1]=d end end end
function F.order.draw(a,e)local i=P.current;local aO=not a.gig and i and i.craftId==23 and bb or ck
if not a.go then
e=b.wrap(aO==bb and c('ÀÁêLMH÷CåBÙ:')or c('úÑ„ùK×M@ *XU]O:'),e,444,26)+12
for d,r in ipairs(a.s)do b.bold(60,e+(d-1)*46,d..'. '..D(aO[r]),380,26)end
b.btn(8,600,464,70,c('Ğ—<|>'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',al(function()a.go=1 end));return
end
b.text(16,e,c('Ğ§ÄEL UG]')..#a.put+1 ..'?',448,21);e=e+36
for d=1,#a.s do b.box(8+(d-1)*77,e,72,40);if a.put[d]then b.text(10+(d-1)*77,e+12,D(aO[a.put[d]]),68,14,true)end end
e=e+60
for r=1,9 do b.btn(8+(r-1)%3*156,e+G((r-1)/3)*92,152,84,D(aO[r]),al(function()a.put[#a.put+1]=r
if#a.put==#a.s then
local ad=0;for d=1,#a.s do if a.s[d]==a.put[d]then ad=ad+1 end end
local bs=#a.s-ad
ab(bs==0 and 3 or bs<=2 and 1 or 0,bs==0 and c('÷=Eyî=HüZ-ÄAV]D[]pËM K=[D.')or aO==bb and c('÷oATMIJCYWDoHĞ—M Å@FÄÑÄÃåDw.')or c('Ğœãrë+îBÃPHúÚÑŠP BLÆ@ ÈÑŠ+O.'))
end
end))end
end
local bd={{'À'},{'÷'},{'Ğ¨Ñ„Á'},{'Ğ¨'}}F.truth={name={'óTpO'}}local function bB(a,aB)local o=0;for d=1,4 do local l=a.s[d];local C;if l[1]==1 then C=aB==l[2]elseif l[1]==2 then C=aB~=l[2]else C=aB==l[2]or aB==l[3]end;if C then o=o+1 end end;return o end
m.truths=bB
function F.truth.new(a,U)for X=1,400 do
a.s={}for d=1,4 do local t=q(U==1 and 2 or 3);local p=q(4);local H=p%4+1;if t==2 and q(2)==1 then p=d end;a.s[d]={t,p,H}end
a.n=q(2)==1 and 1 or U==1 and 3 or q(3)local bp,aB=0,0
for B=1,4 do if bB(a,B)==a.n then bp=bp+1;aB=B end end
if bp==1 then a.who=aB;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for B=1,4 do if bB(a,B)==2 then a.who=B end end end
a.lives=2;a.loot=q(4)end
local cj={{''},{' '},{'LGD^V'},{'ÊJ×'}}
function F.truth.draw(a,e)e=b.wrap(c('ÀGM sV&')..D(cj[a.loot])..c('HÀJrTM&')..a.n..c('  4.'),e,444,26,3)+14
for d=1,4 do
local l=a.s[d]b.card(8,e,464,92,al(function()if d==a.who then ab(a.lives==2 and 3 or 2,c('öÁ İHöUQRÕÌ BÆ@FCdBJñ'))
else a.lives=a.lives-1;if a.lives==0 then ab(0,c('øUÇ^ÈÍíYàÓFAUQ^ëÁR]ùV.'))else b.err=c('øCXSßHúDMíXÚfV.')end end
end))b.bold(20,e+12,D(bd[d]),430,20)local p,H=D(bd[l[2]]),D(bd[l[3]])b.text(20,e+48,l[1]==1 and c('ûö: ')..b.lower(p)..c('Â»')or l[1]==2 and(l[2]==d and c('ûĞ­Ähı')or c('ûĞ¢ÔhUQ&')..b.lower(p)..c('Â»'))or c('ûĞ˜ ')..b.lower(p)..c(',  ')..b.lower(H)..c('Â»'),440,19)
e=e+100
end
b.text(16,e+4,c('øSC*ZFÄUQ.'),448,18,true)end
F.field={name={'úO]ÆX'}}function F.field.new(a,U)local n,x=5,U==1 and 4 or 5
local M
for d=1,80 do
if d%10==0 then b.pause(3)end
local Z=q(n*x);local ak,R={[Z]=true},{Z}
while true do
local u,bl={},9
for z=1,4 do
local f,e=(Z-1)%n+a_[z],G((Z-1)/n)+a0[z];local i=1+f+e*n
if f>=0 and f<n and e>=0 and e<x and not ak[i]then
local o=0;for K=1,4 do local p,H=f+a_[K],e+a0[K];if p>=0 and p<n and H>=0 and H<x and not ak[1+p+H*n]then o=o+1 end end
if o<bl then bl,u=o,{i}elseif o==bl then u[#u+1]=i end
end
end
if#u==0 then break end
Z=u[q(#u)];ak[Z]=true;R[#R+1]=Z
end
if#R>=n*x-5 and#R<=n*x-1 and(not M or#R<#M)then M=R elseif not M and#R==n*x then a.full=R end
end
M=M or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=n,x,{M[1]},#M,0
a.free={};for r=1,n*x do a.free[r]=0 end;for X,r in ipairs(M)do a.free[r]=1 end
a.best=M
end
function m.pass(a,r,c1,cF)local br=a.p[#a.p]if#a.p>1 and(r==a.p[#a.p-1]or r==br)then a.p[#a.p]=nil;a.back=a.back+1;return end
if c1[r]then return end
local cB,cC=ap((r-1)%a.w-(br-1)%a.w),ap(G((r-1)/a.w)-G((br-1)/a.w))
if cB+cC~=1 then b.err=c('Ğ¢[E*İsõõ Vå.');return end
a.p[#a.p+1]=r
if#a.p==a.all then ab(a.back<=1 and 3 or a.back<=8 and 2 or 1,cF and c('À[CKGUFTuëÁUHĞ“JBëBÆòìBXÈ@.')or c('üoM ÈÁFBBXU^ÈBo.'))end
end
F.seek={name={'À'}}function F.seek.new(a,U)a.w=5+(U>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=q(a.w),q(a.w),{},6-G(U/3),0 end
function m.dig(a,p,H)local z=ap(p-a.x)+ap(H-a.y);a.t[p*10+H]=z;a.n=a.n+1;a.left=a.left-1
if z==0 then ab(a.n<=3 and 3 or a.left>=1 and 2 or 1,c('öKUHĞ›MEB[MFTRàÓ.'))elseif a.left<=0 then ab(0,c('öNHĞ˜ÊYEEÙFCdÈsM.'))end
end
function m.gig(d,B)if m.cur and not m.cur.stars then b.err=c('÷YMApWSCYQñ');b.screen='hands';return false end
local a={k=d,gig=B,day=w(),z=3}m.cur=a;F[d].new(a,B.lv or 1);b.screen='hands'return true
end
function m.start(d)
local i=P.current
d=d or m.pick(i)if not d or m.cur and not m.cur.stars then return false end
local a={k=d,z=3}m.cur=a;F[d].new(a,b2());m.last=w();m.next=w()+14+q(14)b.screen='hands'return true
end
function m.ready()local i=P.current;return i and m.kind(i)and v.S(b.hero)==i.cid and w()-m.last>=7 end
function m.take()if m.cur and not m.cur.stars then b.screen='hands';return true end
if not m.ready()then b.err=c('Ğ¢zUCÍEÓõKJé+ÍõH÷sõÿCNÛ +&')..E(1,7-(w()-m.last))..'.';return false end
if b.person.energy<20 then b.err=c('Ğ Bhîõß&ÌÔ20 XGD.');return false end
return y.tx(function()b.person.energy=b.person.energy-8;return m.start()end)end
local function aF()local a=m.cur
if not a then b.screen=v.S(b.hero)and'place'or'map';return end
local B=F[a.k]b.header(D(B.name),a.gig and b.Gigs.title(a)or P.current and P.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c('ödfD@')or nil)local e=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,c('ş'),function()local b0=a.gig;m.cur=nil;if b0 then b.Gigs.leave(b0)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif m.back=='week'then m.back=nil;L.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c('À')or c('ø'),al(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.gig.hard and not a.was then b.btn(8,624,464,54,c('÷ÍÊTRFÛ Ü'),al(function()ab(1,c('÷ÍMBÛ ÎTFÔÍMH÷*LòÓV.'))end))end
return
end
if a.book then return cz(a)end
B.draw(a,72)if m.cur==a and not a.stars then b.Rules.mark(a.k,(B.at or{438,64})[1],(B.at or{438,64})[2],al(function()a.seenHow=nil end))end
end
m.drawing=aF
L.add({hand_call={t={'Ğ¢zUCÍ'},x={'{n}','{n}'},
o={{{'öŞíÒ'},function(X,p)m.start(p.k);m.back='week';return c('ödp@BzTo.')end,{'',''}},{{'Ğ£Dìz'},{stress=-3},{'şz^J@ßHĞ¢ğIJToÖÈ ÑZ]AÈsFT^J qU×BLGUD.'}}}}})
local aK={tune={'Ğ§NÛ äqJFAUdÕç@BZEZHĞœÜñ'},quiz={'Ğ¨ÉNED^DKyòFBrTÕEwÁ î=FCV.'},seek={'Ğ£äDu[FeIWGæHĞ˜ÊYEqÒ.'},
cut={'ÀiÛB[UHĞ¥z XFBÑÄ×.'},dx={'Ğ‘[U^KyWiÕCZG^äFBOÄhLOáVFÄqO.'},scale={'Ğ ùKîÇFTIyfF[U^Á.'},
pipes={'Ğ“-ÄJÜFLÕAÛ VABXH÷ôAÉFÔ*+^D äO.'},lathe={'øï*X*VMFÔZYHØZêZCXY.'},till={'ü p[PFANsIV.'},
ledger={'øAD[CBÏçFByTÕ]Z-ÄhÙHúÊYEEJ.'},order={'Ğ§qFC=ãKJFpÃÊ+WÓ.'},truth={'Ğ§VòE=ãKJUFBCfKÉÇBËp.'},field={'øEÈBÁ EôUdBhÍÊÏO =.'}}
local bV={tune={'ÀXR]U]YDoõKrPXõHóBòU.'},quiz={'şwC Z^JBLOÃHöq=K*oFJQ.'},seek={'örYXrLç@BL DHöAÑ„@~Ù]PF]eÙÇ^UN.'},
cut={'Ğ§P=uqGDõ DKL UHödàEpMHúÚëÁqÜrBJFLTQ.'},dx={'Ğ‘^[U^MRq*ÏùCBB pM EBD.'},scale={'÷ÙzTFWZG^LÒR LGFğIK]İsåFWABÅQ.'},
pipes={'Ğ–@ùdÕáFCdLOBVFYMBo]+]JHúÚhTV.'},lathe={'öRÿIëÛBÈJUHøCîM&ÆßKZzõ Ùåõ F~Y.'},till={'şAqÈW^YAoFZdTQ&İIEùeÙFB*ğÎSMAo.'},
ledger={'Ğ ~ÃMArB~BhYËHĞ ã ÈÍíBLMR]zå.'},order={'Ğ“DBE L ğÎToõKZKNH÷ T]JRéÁRCGD.'},truth={'Ğ¢fFWEdJMFëîM fÜåHûĞ“õH÷ı.'},field={'øAorJfrëMBfVI İs+EJYH÷ZB[äFLZ]LÆ@BoqLTÊÿÁ J.'}}
L.add({hand_thanks={t={'öRLOÏ'},x={'{n}','{n}'},o={{{'ÀİVIÉ'},{mood=12,stress=-10,fame=2},{'Ğ§  .'}},{{'óÆìp[ìî=EYMD'},{trust=4,rec=1},{'÷=Ep[@HşÏUF* Ïç.'}}}},
hand_claim={t={'Ğ–'},x={'øMOuËÁK*D[ ÃÒHö Á]EorJfFqLGUDBB.'},o={{{'ÀNsPÊAw^Á'},{cash=-8,energy=-15,trust=3,skl=2},{'ÀNsPMHöZzõ MÈrZKCP=uYÃM *LX.'}},
{{'úÑŠOFÄÙuoV'},{stress=8,fine=10},{'øMOuË@ßFÄoVFBNM AÑZ.'}}}}})m.CALL,m.THANKS=aK,bV
local function bF(h)
for d=#m.log,1,-1 do local K=m.log[d]if w()>=K.d and h.alive and not b.noEvents and not L.q[1]and(K.s==3 or P.current)then table.remove(m.log,d);L.push(K.s==3 and'hand_thanks'or'hand_claim',{n=D(bV[K.k])});break end
end
local i=P.current
if not(m.cur and m.cur.gig)and(not i or m.cur and w()-m.last>13)then m.cur=nil end
if not h.alive or b.noEvents or not i or w()<m.next or L.q[1]or not m.ready()or(i.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or m.cur then return end
local d=m.pick(i)if d and L.push('hand_call',{k=d,n=D(aK[d])})then m.next=w()+28+q(21)end
end
y.reg('hands',{reset=function()m.cur,m.next,m.last,m.n,m.three,m.back,m.log,m.kept=nil,10,-9,0,0,nil,{},nil end,week_end=bF,extra=function()return{c=m.cur,n=m.next,l=m.last,k=m.n,t=m.three,g=m.log,kp=m.kept}end,setExtra=function(f)m.kept=f.kp;m.cur,m.next,m.last,m.n,m.three,m.log=f.c,f.n or w()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{};local a=m.cur;if a and not a.stars and a.z~=3 and F[a.k]then local B=a.gig;m.cur={k=a.k,gig=B,day=a.day or w(),z=3};F[a.k].new(m.cur,B and B.lv or 1)end end,
deal_cards=function(an)if m.cur and not m.cur.stars then an[#an+1]={c('ØWS&')..D(F[m.cur.k].name),b.go('hands')}elseif m.ready()then an[#an+1]={c('öŞIzUCÍE*Jf'),m.take}end end,
screens={hands=aF},})
end
do
local b=y.V
local G,O,E,I,S=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,a5=b.L,b.roll
local v,aL,aE,Y,L,ai=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local k={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=k
local q=L.dice
local function D(C)return c(C[1],C[2])end
local function a3(o)return tostring(o or''):match('^%S+')or''end
local function w()return b.elapsed or 0 end
local ba={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return Y.trait(f.p,'record')end,elder=function(f)return Y.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local bL={{{'û{h}? ø. ö  {c}  ù õ ,  õ ı.'},'new'},
{{'ûödEÍr@BÙ? Ğ•îBÙFÄSÎFD~rYqZEzõßı.'},'new'},{{'üoVFÔzrLÓÁKhJ&YMA×JV.'},'new'},
{{'ûøCÉÇFEfTRUHøBÓÔdÆÒÏı.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ı.'},'warm'},
{{'û{h}, ! Ğ§    ı.'},'friend'},{{'Ğ˜MBáÖzW^BIhoÖÆôr.'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ı.'},'friend'},{{'ûúŞI! Ğ¢EÉI~{J|JÓ}HÀGDEÙRMİı.'},'warm'},
{{'ûşÈÜ^eHĞ•ÏFW+UFOÄhÕTÖÈJUı.'}},{{'ûö=ÅRHĞœÌZ^JC~{|Ë} {pŞ|pÙ}FÌZ^LCı.'}},
{{'ûÀioÎHĞ­ZKD LBhTäVßı.'}},{{'ûĞ—JDFJDHüu? Ğ¢[EWGWFre~Èsı.'}},{{'ûØÜoCòFES! şGAÇC+CY&YõKCùeı.'},'cold'},
{{'ûĞ–WHĞ¢eI*ÿBpŞAqÉBJı.'},'hot'},{{'ûèÔ×HĞ“j ÿÁ SwVßFÄSı.'},'morning'},{{'ûöN ÈÜHşeI ÏÇFÓoCàEhÆÊÍı.'},'evening'},
{{'ûödsÇHĞ›SÎFSÎFBD LZ]ÆzFhÈÎı.'},'ill'},{{'ûøAoqÏùAVHüAdM? öNAhSVßı.'},'tired'},
{{'ûĞ“İLÚÑ LM=MHĞœhDÊ@BÙuÁ?ı'},'mayor'},{{'ûúFYMDw! öBõB=ãŞFÄdXSCBÁ SVHøqLSM?ı'},'boss'},
{{'ûøC×EqJZ? öVHĞ“j hÛ æFåAP=êçSı.'},'idle'},{{'û÷*W@FARÁ ÿÁ HöÒFÑÄBÉIzı.'},'colleague'},
{{'ûüuM? ĞœByÑZRJDCÑŠPBHøàF×GîBDı.'},'kids'},{{'û÷+ ÁKV^eH÷WELÁKÈJUı.'},'winter'},
{{'ûöÎYHĞ˜-L +A×BCQdB-ÄMı.'},'spring'},}local bS={work={{{'û{r}:  ,   . À    {|},  {|}ı.'}},
{{'ûĞ¥j^DzeKDKL=dáDJHöZzõ L=rÿKõ ı.'},nil,2},{{'ûøMOuTM&"÷Í^Tu~"HĞ¯ {ÍM|ÍM}HĞ¢ğIÚÖTu~õı.'}},
{{'ûö ÍCËUChSH÷KrYqZEÈsı.'},nil,2},{{'ûèfAh[FÑÄòUHö[ufIUAfVı.'}},
{{'û÷,   ("{p}")  õ. Ğ˜  :    ,     ı.'},'plant'},{{'ûĞ WeÓùRÎK[C =HÀGòU&~{M|M}  *Îı.'},'idle'},
{{'ûĞ‘Û JfdPCàEG:RCFAdÆDEXVı.'},'idle'},{{'ûĞ¢dirhOHĞ£ç^P=uÍÖJfrAJp&EBpUwı.'},'boss'},
{{'ûĞœDN Y ŞIXKEÁÙHĞ—YSFuŞOùCZ-ÄÅı.'},'colleague'},{{'ûö İs+^eCLL@FÄeCDMHÀÈsSPIÌ Dı.'},'colleague'},
{{'ûö iqNQíAÉFTuALzeHĞ¢ÁKFÓõKDÿC*XU^Uı.'},'crisis'},{{'û÷äqpT= D[WFÄfTÊëŞUHĞ–MFÑÄ+Y[ı.'},'boom'},
{{'ûĞ£SÎFLêQŞHóZ]SíjFAQKÁ JÔZFÄVı.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   õ ı.'},'young'},
{{'ûĞ¢iùÊÖyÍHĞ BLKÁF[=AïCZEËU&Cæı.'},'old'},{{'óToÖÒ[IBJToÖÁ JÑ„õ.'},nil,3},
{{'ûşPõHÀ[äVßHĞ§ÄKJTQı.'},nil,4},},town={{{'ûĞœÑ {m} ÈÿÖÒDìÏùHĞ£ÏùdKïCÏwFÛ Yı.'}},
{{'û{c} j +[&ÁI*ÜF*wMCPõKjı.'},'small'},{{'ûö []jCCQHĞ¯ XYd{LÁ|LË} seUFe~ëBAŞOı.'},'large'},
{{'ûØX KyÉHÀVBÈÍÃIBğB*ôı.'},'plant'},{{'ûĞ£ YRÁ É&WËF~BLFÄo+ı.'}},
{{'ûĞ›êrÿBÈoÖÉU:R XYWwı.'}},{{'ûèCKE[ZHĞ¢ğIÏùAĞ‘[fYHèSCMùı.'},'old'},
{{'ûö JCUo~òH÷ÙJ~iPFBEîUFÄ×XK+=[Çı.'},nil,6},{{'ûĞ•îBfSCLŞI{c}FLDCGéNsBAHĞ¢[EhLı.'}},
{{'ûĞ“ {w}? Ğ‘ . ü ,  , õ ı.'}},{{'ûö ËT T^Îù z^ëwHĞ¥jCJJõKuÎZrÃFDMUCKqÕDDwı.'}},
{{'û÷äRÁ jVHşCÎQÇC=VdDMBÏ+ı.'},'crisis'},{{'ûĞ“j JDÁHöNA{p@ß|p@} EjCÕÒ^B{ã@ß|ã@}ı.'},'boom'},
{{'ûøCyÈrİLrÑzFÔÑ„YIrÒàEÕAVKZEwı.'},'mayor'},{{'ûĞ›V]KjHĞ—Ò^ZCjFÔÑÄYEVı.'},'summer'},
{{'ûÀEİeBrYqCj&JÙ~BÙFEWZGRCÛKyÈXı.'},'autumn'},{{'ûøàEjHĞ¢ıHĞ­ÄAÏY~Å.'},nil,4},
{{'Ğ ÃÖ*MÑ„VCËÚjÓFBL=*Õ= *Á]"wKK@AÒ~ÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ı.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ı.'},'warm'},{{'ûĞ£ ÑA{m} Uo~HøATæCeFJÊP=WFLÑZrJoõKı.'}},
{{'ûĞTIBOuhJ=ioõH÷  L rXUEGdãæFArzEBı.'}},{{'û{o}     {w}. Ğ¢. Ğ›õ  ,  ı.'}},
{{'û÷ZGRÍ ëOHúÔLÆ@EpåSHĞ¢ğILŞFÁ ÑÄëOı.'}},{{'ûĞ£SPOùABÆMAGH÷İsBæÌÃIdBJFÎBdMı.'}},
{{'ûĞ¯ Ve hõõHóÑZrîCXÚJ BOQPUı.'},nil,6},{{'ûóMÚYÖÁFÔ[SHĞ¯ {Yõ|Yõ} eFQEÍõı.'},nil,3},
{{'ûĞ“=ãŞFdBeHĞ¯ {TM|TM}FÄJHøCËXSı.'},'rich'},{{'ûÀEoqXKîFÄÍHĞ¯ fV{@|@}&ÄÍFZKYÍíBXSı.'},'jail'},
{{'û÷WEŞI×ÜHüQ=RÔED]fT]B+pU^õBuVı.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   õı.'},'small'},
{{'ûøApXC+Õçä&AsAJæHĞ—QErÅZAğIPÁÇ^pãı.'},'plant'},},complain={{{'ûóOáõHĞœhRBpfHøVFLÕSFwB~f~dYõı.'}},
{{'÷VFhğoHÀX W+ù [ALXÖo].'},nil,4},{{'ûĞ­ÄOàHöKyLpÆ]XrEïFAdBZAÈsMı.'},'old'},
{{'ûşNSÎHĞ¥ïCL+ÍOêÿÁ OàEhëMFA ïCWEğSı.'}},{{'ûĞ—YVFÄLÒV? öQíBOWrOàEhÕTÊBı.'},'tired'},
{{'ûşeBëHúBõKFÄÛ O hËÖBLDjOı.'},'poor'},{{'ûöKğIdÉÇHÀiÛCrYqMŞFwBMõßı.'}},
{{'ödM=MÃIoùÊÌHóZ]oùÊÌKM=MÃIoHø.'},nil,3},{{'û÷Ù+KàHøCJFArÍFWApIÆòSı.'}},
{{'ûĞ›SíYÕFAhJTQHèTÊVFWALJSÎı.'},'ill'},},praise={{{'ûşAÌRıFA{|} LJÖjO.'}},
{{'ûÀJÓ? À=ZSCBÒÁ]YMOı.'}},{{'û÷HĞœhÙWEh=ã@Bq LFTu~{×M|×M}  Û iTı.'}},
{{'üJ+VFGÖåFLOáVFGÖUo.'}},{{'ûödÑÄ]=ãSC@B~àX~ğ×{|}?ı øEUFÄëŞU.'}},
{{'ûĞ BTuzæıHøELToÖ ïCqÈ Dj.'},nil,2},{{'ûøW+ù-ÄP=uqËp!ı'},nil,5},{{'ûĞ¯ {pLõ|pLõ}HĞ£ e~Ùæ î= uÉF*rQVı.'}},
},}local a8={work={{'ûşoChEJfHĞ¯ K+Á ZEÄ{fß|fË}ı.'},{'Ğ—oÖÙupJSPUFÄoVCÈ.'}},town={{'ûĞ“j TujHöddÿÁ ELXrÆ@ı.'},{'ûĞ§ÄKÈïQ? úÔÉFfSı.'}},
gossip={{'ûĞ¯ Eõ AU^h=ãõHĞ˜R]h=Võ&*GTı.'},{'÷fiKÙFÄ×RLYVCGUCÍ.'}},
complain={{'ûúFhYÕHĞ¯ õA{ëÁ|ëË}RÎPSßFAh*LBEoôrYDGOõı.'},{'ûöCÙuıHè=ã pÜßFTuËê*Ès.'}},
praise={{'ûĞ§Äo]ÌU?ı óMAÍMAZEïñ'},{'ÀiÿioVß&ûöRNAÄCÒC=ã@Bı.'}},life={{'ûèÔo]ÙWCQHĞ˜ LU&hLJı.'},{'ûĞ X@{ß|}FJfõHÀXGUDB~wı.'}},
}local bM={{'ödJTMBEïTFWZÜ^O ädBDMíqÏORÅ+.'},{'ödJTMFTuILMAy *åNAB×JA=Á.'},
{'ödÈJ@BÑJFWZÜ^fÜoÖÒD UOùB~U.'},{'ödJTMBEÜTFrWZGEÜAGîADÅFôRJBİs.'},
{'ödJTMFTRJ ÆÃM [UrLWFALW^TMípŞ.'},{'ödJTMBEOTFWZÜ^ÑWU@ *TéÏT.'},
{'ödJTMFTuA Õ=ã@ÃIEùeCBÈADMÃI=[Ç.'},{'ödJTMBEDjFWZÜ^J Ë ÙuFÄàE×+îBÉCED.'},
{'ödJTMFTuUwJ+ù fM ÉI=zH÷=  çCEoOõ.'},{'ödJTMBEMJFWZÜ^SM =ù BurYÁ +Õç.'},
{'ödJTMBELUFWZÜ^@ WDõ]*×GDFBÏeK×GqhÓ.'},{'ödJTMFTuLÛ LM *BBëÁ ZÔEJÃOõ.'},
}local bN={{'÷ÁíEîÁ BÆKLZì~İs.'},{'Ğ¥ÖÙFÄ*åhÓÖÜT.'},{'ûØ! Ğ“CTJÓ? øRfFp{|}Hşo^ÿÁ Jı.'},{'Ğ¥TVHúKÙWEP=êÑÄ=ù.'},{'÷ÁíNÛ ÌFQE]P.'},
}local bT={{'Ğ¢YH÷UFTurİs^æK.'},{'ûĞ LZ?ı óZ]hHĞ­ÄB W+ù.'},{'ûĞ—YõHĞœhÑÄs JTMHúÚZChPı.'},{'öÏEVíL=U^Ïù.'},{'ûĞ£ e~Ùu~NıHøP=E×.'},
}local bO={{{'û{Ğ X@ß|Ğ X@} ~FA+HşMC +^Bh{M|M}FBOàFzã É&r*ãı.'},
{'ûĞ¯   {w}. {À|À}  õ,   ı.'},{'ûøqrQNBEôGHĞœe~MBV]+FLêhÓõı.'},
{'ûúù fPFZd~{DM|DM} TZHĞ£ İs^BzCËÇı.'}},{{'ûö [XDB{NM|NM} [HĞ£VPBFGCXUHĞ¢fFÒFZCÕÒsı.'},{'û{÷ÈJõ|÷ÈJõ} =ùHøCÎ&re~ÉIJTı.'},
{'ûÀEwÅe]r*ÅåHĞ Ae~YÖBhÅwSßı.'},{'û{óõ|óõ}éÅHö Lîs+]FEÆCğwı.'}},
{{'ûúYd{Ò|ÒË} ÊAÒÅHĞ‘@ÖyTá+FôXézHĞ˜ LÁ ÕHşE L hYõF{z|z} ~@B{Ç|Y}ı.'},
{'ûĞ‘ re~zFX[@ + BÆMHş+ hMWHĞ–MWFÄÚáVFÄMWı.'},{'ûúÚX dPBXrÅH÷  L ~{oõ|oõ} ÅFÔMı.'},
{'ûĞ¯ {ãP|ãP}F{ZÌ|ZÌË} BXÚJ {×DM|×DM} *ÈJOH÷ÈJOCDJ+ı.'}},{{'ûĞ•DI{P=|P=}FWZGr~E L rÃáHøCfJõHóNuDM jı.'},{'ûĞ‘JKhJ=ioÖEU^ŞIVHĞ˜-AÉOùHĞ›ÉOùAÓÔOËı.'},
{'û{Ğ‘õ|Ğ‘õ} ~XU&ÄÁ ïCFA~{ÆM|ÆM}ı.'},{'ûöJ TM NßHĞ¯ {Nà|Nà}&u+r[Chı.'}},
{{'ûĞ¥rHø[FZdBMBBOÄhSMı.'},{'û{úËoõ|úËoõ} *Õ]RXHøWeE*ÜùHÀİrLê*Üùı.'},
{'ûĞ•îBÄEU^îSßFWAwÁ? úFJÓFïCJM Eı.'},{'û÷TrTuz&~{äDÏ|äDÏo}HĞ¢[EFAÄËŞı.'}},
}local cs={0,18,32,46,60}local aC={{{'û÷TSCÉU&eB@BLW?ı'},{{{'şeHóW^~ZAåõ'},3,{'ûóW^hÆÓõHĞ—QEÓõKLZUı.'},nil,'56','1'},{{'À'},4,{'ûĞ˜ ~Ùu{M|M}HóZ]ÆAÜı.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? Ğœe~ÈÔhJoõıHĞ˜ JToÖEJ.'},nil,'3'}}},
{{'û{o} Á   õ:  . ÷?ı'},{{{'÷ËÎFBhLs'},4,{'Ğ§NÛ +Íõ CBKyëHö]ğsõKù.'},{satiety=4,mood=3},'15'},{{'÷YMALSCW'},5,{'÷SVHĞ‘s+VHĞ‘ËXS.'},{craft={11,1}},'24'},{{'÷ ÁJBhoÎ'},1,{'ûĞ“zDÔdÁHøFÒVFBUı.'},nil,'4','15'}}},
{{'ûú[SC? öNÌFWAWSíÕHĞ˜BWAWSíı.'},{{{'Ğ‘'},7,{'Ğ—KòÌíNÛ BFF].'},nil,'12'},{{'şoCÆw'},6,{'ÀGÒBÈFQEÕ=ã@.'},{energy=-4,mood=5},'35'},{{'ĞœhÒrÌe'},-2,{'û÷JsÏwıHĞ£XKL ÕIJEBqWG.'},nil,'4'}}},
{{'ûüuL-oôF{m} ÉÇ^Ñ?ı'},{{{'Ğ§ÉÇFYWEõÖL[V'},5,{'÷ÁíBoVß.'},nil,'56'},{{'özVFTR'},2,{'ûĞ¢! ÷edrYqZæFABZDı.'},{stress=2},'3','4'},{{'Ğ¯ ELSCh=ãõ'},2,{'ûĞ£UH÷åUFÔUı.'},nil,'24'}}},
{{'ûĞ£ e~ÏO^@ÖyQHÀÎAzDYFÔÑ„Öjı.'},{{{'Ğ˜!'},7,{'ÀËMBÈ:RdY ÎF{|Y} Y ùY.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ éÑ„ÖBJrÕÒ'},5,{'Ğ¢uBÍMHĞ¤M YÖÑ„Vù.'},{satiety=12,mood=5},'35'},{{'ø õõ '},0,{'ûĞ˜ RFÒFZı.'}}}},
{{'û÷ÚÖGìWrBLByùHĞ§ÄôrTQ?ı'},{{{'ÀDIÕSßFù OåAheVß'},6,{'Ğ§NÛ Îù ÚÅÖpÓBîFBÎIÕ]YÖG.'},nil,'14'},{{'ÀDILÆVFzB+'},4,{'{ú|úY} poVß&ûöKBfù Ò^Ùu=ã@HÀJÓFÚMßı.'},nil,'2'},{{'øCÒÁ Í'},-3,{'ûöNUHĞ¯ BJM{|} hEÍı.'}}}},
{{'ûĞ¯ KDB{YÃM|YÃM}HĞ§VCDGæHÀGÉ?ı'},{{{'Ğ§!'},6,{'Ğ Ñ„AAXYFÔÃe.'},{mood=4},'1345'},{{'Ğ›CÓCLSQF~Ëp'},4,{'óNuqD&OàEhJÈJFÔJw.'},nil,'4'},{{'Ğ¢[EhD'},-4,{'Ğ›DuËoVßRVòEBÃpÖYàÓ.'},nil,'2','15'}}},
{{'ûÀfN{|} WPÁHödhYX@? üi+×FqWı.'},{{{'óÒILÃQ'},8,{'üPÁuMéOùHóôFhÈïÓVß.'},{energy=-6},'126'},{{'şÊ$2 *'},8,{'Ğ‘NÁFJ+ÖBpÃoÖ[ *D+.'},{cash=-2},'1'},{{'øCYX@'},1,{'û÷ WF=ãõHĞœVFÚ]Áı.'}}}},
{{'ûöKTSFpôRRÁ ÑÄÍV? öçÁFSFSVı.'},{{{'Ğ¥FZdZ-ÄDMİ'},6,{'ş[E[SHûĞ¥j^fVHĞ¯ {J|J}ı.'},{mood=3},'124'},{{'À'},4,{'ûöf! Ğ˜ NùCÙuı.'},nil,'26'},{{'÷]UAáõ'},5,{'şMCáVCÉHĞ›àChDMFÔDMEÎPñ'},{stress=-6},'35'}}},
{{'ûóÒVCÕ+DBTÑ„? úÚMeæHøAZG]ÑÙCç+K[ı.'},{{{'øÁ'},9,{'Ğ¨TÑ„ Õ+ÏHĞ›ÉOùALDJMAÒJU.'},{energy=-14,mood=3},'25'},{{'øÁ]zêA$3'},6,{'Ğ“zuL TÑ„ XU^zW^BLfP *oqÈ.'},{cash=-3},'6'},{{'÷*[S'},-2,{'ûĞ£ TÑ„AZıHøÎÁKX{|}.'}}}},
{{'ûÀJÓFÄdÿVCQõ +É? Ğ˜BOHĞ“j LSı.'},{{{'Ğ˜ÿ õ '},5,{'ØAÈ ÑZ]YÖíÏùHĞ¢BBïCÈÍÃ.'},{mood=2},'16'},{{'ĞœhBÙuj'},4,{'ûöCÙu=ãŞHĞ LZ]LåõKZzõ äåı.'},nil,'4'},{{'Ğ­ÄdsËV?'},3,{'üVFÁßFUATV.'},{mood=5},'35','4'}},'alone'},
{{'ûöRsIYMOHóÁ]ÇC=É?ı'},{{{'øCÆÓõ'},6,{'ûØLOıHĞ˜ JApLYV.'},nil,'124'},{{'÷ÆqMeæFNr~'},5,{'÷ÁßFBL-ÏùdğILZV.'},{mood=3},'356'},{{'ödEpQ? ó=i'},7,{'è=ãRP ÍÇHödMFCrõ^Á.'},{stress=3},'26'}},'boss'},
{{'ûĞ•îBRdDMBÑGFqàEdYM?ı'},{{{'÷ Ñ„'},5,{'ûĞ¢ôÔrYFÑÄ×RNUHĞ“[qÒ^Éı.'},{fame=1},'126'},{{'÷ &L dpQ'},4,{'ûĞ¥fIZ-ÄÉU!ı'},{mood=3},'35'},{{'ø  '},3,{'ûöKÙæCBÌÇHĞ–MFOWAhËõßı.'},nil,'4'}}},
{{'ûöJBPKGìåSF*PKGìJHüEîQ?ı'},{{{'ö'},4,{'ûĞ¯ {ß|Ë}FÄdÙuTVıHĞ“KG.'},{craft={12,1}},'2'},{{'Ğ–e&*Ï'},5,{'ûĞ˜ GıFËVí{|Y}.'},nil,'135'},{{'úFENs'},4,{'ÀEÁÇ]jFE+ÁÇ]ôH÷Dá.'},nil,'6'}}},
{{'û÷Jôéæ? øANÎHĞ˜NÎ&L[ËJı.'},{{{'Ğ˜JôRNÁ'},3,{'À~AäHúCDjdÈÑŠ@B~LsSP.'},{mood=5,energy=-3},'246'},{{'À'},6,{'ÀÈsAÙujFÄo]MoõKäõ.'},{satiety=5},'135'},{{'Ğ¯épÇChJõ'},1,{'ûĞ¨æ? ĞpÇ?ı úõíÓCæ.'}}}},
{{'ûĞ“=ãŞFÖ[XY~áHödGApÏ?ı'},{{{'ØFÒrLÍSß'},8,{'öG]RqeCGyB[Cz.'},{cash=-2},'12'},{{'ĞwIhpÁÌ'},2,{'ûĞwIÅÖïCNÁıHşÁKALY.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀiSCfAÏÒı.'}}},'autumn'},
{{'ûĞ¯ {Å@|Å@} [SßHØJHĞ˜BYÊàQHĞ§ÄDJ+?ı'},{{{'øC[ÎIÛ p'},5,{'÷SÖpHØqfiKyfVHĞ eEàQ.'},nil,'24'},{{'Ğ£[ÎFIXY'},4,{'Ğ§NÛ +Íõ {|Y} *Z]CÉFÔqãRÕ.'},nil,'15'},{{'Ğ‘àÊÉ?'},7,{'şÈMBETOHúJÔÏ.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£ÓFWEhVı.'},{{{'Ğ£ìÎŞ'},6,{'ûödïÇ^ùHØXSCäÿı.'},nil,'1356'},{{'÷TÊTuÉ'},2,{'ûĞ£MıHĞ¢ôJAyWQCÓÖ*J.'},nil,'24'},{{'Ğ¯éÑZ]hJJõ'},3,{'ûĞ£Ç^fVHöFYSFeQı.'}}}},
{{'ûĞ§ÄRdîB ãÿàEÕá?ı'},{{{'Ğ›õFLZ]Õåe'},5,{'ûÀJ@UHĞ¯ d{|Ë}ReCBõ I{MP|MP}ı.'},nil,'126'},{{'ú'},5,{'şáÖÎINHÀGÿVípw.'},{mood=2},'45'},{{'ş'},2,{'ûĞRKBÉÇ^P=ı.'},nil,'6','1'}}},
{{'ûödhNAëOÃHödÆÓMBhÒàECWÙı.'},{{{'Ğ˜ Á?'},5,{'ûşjHĞ¯ {Z=Mß|Z=M} EABh{×Mß|×M}ı.'},{mood=4},'356'},{{'À'},4,{'ûøàHüKDMí=[eı.'},nil,'14'},{{'÷  '},3,{'ûü ?ı'},nil,'2'}}},
{{'ûĞ¯ îM{|}Fo]PàWHöSCr[ËGFfÓSCWÓ-Oı.'},{{{'öŞIBLËXS'},2,{'ûĞ¢[EáCÒ^h=ãSı.'},{cash=3,mood=2}},{{'ú'},6,{'ûĞ“ãHĞ¢AfILıHĞ˜ çKÙPå.'},{satiety=25},'24'},{{'úõ'},7,{'ödğW[BGoHş[ËdÉÇñ'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûşVBJoõFfåANíeHĞ§Ädw]=ãS?ı'},{{{'Ğ˜ '},4,{'ûĞ¯ ZHúBhòŞ&AJfVFA+ Vı.'},nil,'2'},{{'Ğ˜ '},5,{'û{Ø|Ø}HĞ¢NOCre~ÉFÆùeZyVı.'},nil,'14'},{{'úKsBĞœjp'},5,{'ûĞ MBKW?ı'},{mood=4},'35'}},'kids'},
}local bP={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}k.LIKE=bP
local cu={{'work',{'ú '}},{'town',{'ú '}},{'life',{'èÆìEO'}},{'joke',{'À'}},
{'gossip',{'Ğ§Ä=ãKõ?'}},{'complain',{'óM=Qß'}},{'advice',{'÷Æì=V'}},{'praise',{'÷TÊëŞU'}}}local cm={{'yj]'},{'TuÈU'},{'Á'},{'  '}}
local function aH(j)return j.cid..':'..j.name end
function k.temper(j)return j.tr or 1 end
function k.moodOf(j)local J=a5(j.cid*31+#j.name*7+j.slot,w()+77,10);return J<=3 and 1 or J<=7 and 2 or J<=8 and 3 or 4 end
local function bf(j)local t=v.Cities()[j.cid]
local K=aL.econState and aL.econState(t)return{npc=j,p=b.person,t=t,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=K and K.mult or 1}end
local function b3(t)local M,z=nil,1e9
local f,e=v.xy(t.cells[1])for r,u in ipairs(v.Cities())do
if u~=t and not u.ghost and u.cells[1]then local p,H=v.xy(u.cells[1]);local s=math.abs(p-f)+math.abs(H-e)+a5(r,w()+3,4);if s<z then M,z=u,s end end
end
return M
end
function k.fill(C,j)local l,t=D(C),v.Cities()[j.cid]if l:find('{o}',1,true)then
local u
for X,s in ipairs(ai.townPeople(j.cid))do if s.name~=j.name and(not u or q(2)==1)then u=s end end
k.other=u and u.name
l=l:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(p,H)return'{o} '..(u and u.fem and H or p)end):gsub('{o}',(u and a3(u.name)or c('÷')))
end
if l:find('{w}',1,true)then local u=b3(t);l=l:gsub('{w}',u and v.title(u)or c('ş'))end
l=l:gsub('{h}',a3(b.person.name)):gsub('{m}',(aL.mayor(t):gsub('%%',''))):gsub('{r}',Y.craftName(j.craftId)):gsub('{p}',t.items and t.items[1]and v.product(t,1)or'')
return L.say({l,l},{f=j.fem,c=j.cid})end
local function at(cX,j,c4)local f,aw,be=bf(j),{},{}for X,s in ipairs(cX)do
local C=type(s[1])=='table'and s[1]or s
local a=C~=s and s[2]if not(a and not ba[a](f))and not(C~=s and s[3]and s[3]~=c4)then
local n=C[1]or C[2]local x=#n*131+(n:byte(8)or 0)*7+(n:byte(-9)or 0)+(n:byte(14)or 0)local aJ=false
for X,l in ipairs(k.seen)do if l==x then aJ=true;break end end
be[#be+1]={C,x}if not aJ then aw[#aw+1]={C,x};if a or(C~=s and s[3])then aw[#aw+1]=aw[#aw]end end
end
end
local Q=#aw>0 and aw or be
if#Q==0 then return''end
local B=Q[q(#Q)]k.seen[#k.seen+1]=B[2]if#k.seen>60 then table.remove(k.seen,1)end
return k.fill(B[1],j)end
k.pick=at
function k.advice(j)local h,f,t=b.person,bf(j),v.Cities()[j.cid]
local Q={}local function aq(cZ,cD)Q[#Q+1]={cZ,cD}end
if(h.illness or 0)>0 then aq('Â«Ğ’Ñ‹ Ğ±Ğ¾Ğ»ÑŒĞ½Ñ‹. Ğ¡Ğ½Ğ°Ñ‡Ğ°Ğ»Ğ° Ğ²Ñ€Ğ°Ñ‡ Ğ¸Ğ»Ğ¸ Ğ»ĞµĞºĞ°Ñ€ÑÑ‚Ğ²Ğ¾, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ Ğ³ĞµÑ€Ğ¾Ğ¹ÑÑ‚Ğ²Ğ¾. Ğ’ Ğ¾Ğ±Ñ€Ğ°Ñ‚Ğ½Ğ¾Ğ¼ Ğ¿Ğ¾Ñ€ÑĞ´ĞºĞµ Ğ±Ñ‹Ğ²Ğ°ĞµÑ‚ Ğ¾Ğ´Ğ¸Ğ½ Ñ€Ğ°Ğ·Â».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then aq('Â«ĞĞµÑ€Ğ²Ñ‹ Ñƒ Ğ²Ğ°Ñ Ğ½Ğ°Ñ‚ÑĞ½ÑƒÑ‚Ñ‹. Ğ‘Ğ°Ğ½Ñ, Ğ¿Ñ€Ğ¾Ğ³ÑƒĞ»ĞºĞ°, Ñ‡Ğ°Ğ¹ Ñ Ñ‚Ñ€Ğ°Ğ²Ğ°Ğ¼Ğ¸. Ğ˜ Ğ½Ğ¸ Ğ¾Ğ´Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ´Ğ²Ğ¸Ğ³Ğ° Ğ´Ğ¾ ÑÑƒĞ±Ğ±Ğ¾Ñ‚Ñ‹Â».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then aq('Â«Ğ›Ğ¾Ğ¶Ğ¸Ñ‚ĞµÑÑŒ ÑĞ¿Ğ°Ñ‚ÑŒ Ğ² Ğ´ĞµÑÑÑ‚ÑŒ. ĞÑ‚ĞºÑ€Ñ‹Ñ‚Ğ¸Ğµ Ğ¿Ñ€Ğ¾ÑÑ‚Ğ¾Ğµ, Ğ° Ğ½Ğ¸ĞºÑ‚Ğ¾ Ğ½Ğµ Ğ¿Ğ¾Ğ»ÑŒĞ·ÑƒĞµÑ‚ÑÑÂ».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not f.job then aq('Â«Ğ—Ğ°Ğ³Ğ»ÑĞ½Ğ¸Ñ‚Ğµ Ğ² "Ğ”ĞµĞ»Ğ°", Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ "Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°", Ğ¸ Ğ½Ğµ Ğ³Ğ¾Ñ€Ğ´Ğ¸Ñ‚ĞµÑÑŒ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼ Ğ¼ĞµÑÑ‚Ğ¾Ğ¼: Ñ Ğ½ĞµĞ³Ğ¾ ÑƒÑ…Ğ¾Ğ´ÑÑ‚, Ğ° Ğ½Ğµ Ğ½Ğ°Ñ‡Ğ¸Ğ½Ğ°ÑÑ‚ Ñ Ğ½ĞµĞ³Ğ¾ Ğ¶Ğ¸Ğ·Ğ½ÑŒÂ».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if f.m>=9 and b.Items and not b.Items.hasItem(17)and f.heat<12 then aq('Â«ĞšÑƒĞ¿Ğ¸Ñ‚Ğµ Ñ‚Ñ‘Ğ¿Ğ»Ğ¾Ğµ Ğ¿Ğ°Ğ»ÑŒÑ‚Ğ¾ Ğ´Ğ¾ Ğ¼Ğ¾Ñ€Ğ¾Ğ·Ğ¾Ğ². Ğ’ ÑĞ½Ğ²Ğ°Ñ€Ğµ Ğ¾Ğ½Ğ¾ ÑÑ‚Ğ¾Ğ¸Ñ‚ ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ñ‹ ÑƒĞ¶Ğµ ĞºĞ°ÑˆĞ»ÑĞµÑ‚ĞµÂ».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then aq('Â«Ğ¡Ğ½Ğ¸Ğ¼Ğ¸Ñ‚Ğµ ÑƒĞ³Ğ¾Ğ». ĞŸĞ¾Ğ´ Ğ·Ğ²Ñ‘Ğ·Ğ´Ğ°Ğ¼Ğ¸ ĞºÑ€Ğ°ÑĞ¸Ğ²Ğ¾, Ğ½Ğ¾ Ğ·Ğ²Ñ‘Ğ·Ğ´Ñ‹ Ğ½Ğµ Ğ·Ğ°Ğ¿Ğ¸Ñ€Ğ°ÑÑ‚ Ğ´Ğ²ĞµÑ€ÑŒÂ».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not ba.boss(f)then aq('Â«Ğ”ĞµĞ½ÑŒĞ³Ğ¸ Ğ² ĞºĞ°Ñ€Ğ¼Ğ°Ğ½Ğµ Ñ…ÑƒĞ´ĞµÑÑ‚. ĞŸĞ¾Ğ»Ğ¾Ğ¶Ğ¸Ñ‚Ğµ Ğ² Ğ´ĞµĞ»Ğ¾: Ğ»Ğ°Ñ€Ñ‘Ğº Ğ½ĞµĞ±Ğ¾Ğ»ÑŒÑˆĞ¾Ğ¹, Ğ·Ğ°Ñ‚Ğ¾ ÑĞ²Ğ¾Ğ¹Â».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if f.job and(h.tenure or 0)>=0 and not h.hasRec then aq('Â«ĞŸÑ€Ğ¾ÑĞ¸Ñ‚Ğµ Ğ¿Ğ¾Ğ²Ñ‹ÑˆĞµĞ½Ğ¸Ğµ Ğ¿Ğ¾ÑĞ»Ğµ Ñ‚Ñ€Ñ‘Ñ… Ğ¼ĞµÑÑÑ†ĞµĞ² Ğ¸ Ñ Ñ€ĞµĞºĞ¾Ğ¼ĞµĞ½Ğ´Ğ°Ñ†Ğ¸ĞµĞ¹. Ğ‘ĞµĞ· Ğ½ĞµÑ‘ Ğ²Ğ°Ñ ÑĞ»ÑƒÑˆĞ°ÑÑ‚ Ğ²Ğ¿Ğ¾Ğ»ÑƒÑ…Ğ°Â».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local B=b.Goods.tip(j.cid);if B then aq(B,B)end end
local n=b3(t)if n then
local ar=I((aL.meanWeeklyWage(n)or 20)*(aL.econState(n).mult or 1))aq('Â«Ğ’ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ '..n.ru..' Ğ¿Ğ»Ğ°Ñ‚ÑÑ‚ Ğ¾ĞºĞ¾Ğ»Ğ¾ $'..ar..' Ğ² Ğ½ĞµĞ´ĞµĞ»Ñ. '..(n.now>0 and'Ğ”ĞµĞ»Ğ°ÑÑ‚ Ñ‚Ğ°Ğ¼: '..b.lower(v.product(n,1))..'Â».'or'Ğ—Ğ°Ğ²Ğ¾Ğ´Ğ¾Ğ² Ğ½ĞµÑ‚, Ğ·Ğ°Ñ‚Ğ¾ Ñ‚Ğ¸Ñ…Ğ¾Â».'),'"In '..n.en..' they pay about $'..ar..' a week."')
if a5(j.slot,w(),2)==1 then aE.record(n.id,'jobs',c(' $')..ar..c('é+Íõ'),j.name,false)end
end
local s=Q[(w()+j.slot+#k.seen)%#Q+1]k.seen[#k.seen+1]=-w()if#k.seen>60 then table.remove(k.seen,1)end
return c(s[1],s[2])end
function k.open(j)j.tr=j.tr or 1
ai.selectedNpc=j
k.ask,k.said,k.list=nil,nil,nil
k.line=at(bL,j,j.tr)b.err=nil;b.screen='talk_npc'end
ai.openTalk=k.open
y.mods.social.openTalk=k.open
local function aG(h,cS,c2)h.mood=S((h.mood or 60)+cS,0,100);h.stress=S((h.stress or 0)+c2,0,100)end
local function aI(j,o)local a=aE.addContact(j.name,j.role,j.cid,0);a.trust=S((a.trust or 14)-o,0,100)end
function k.say(j,aj)
local h=b.person
if h.energy<4 then b.err=c('ödÏW]DMB~J=j.');return false end
if not b.Week.spend(30)then return false end
h.energy=E(0,h.energy-3)local aW,az=j.tr,k.moodOf(j)local T=bP[aj][aW]
local d=aH(j)if k.last[d]==aj and T>0 then T=T-1 end
k.last[d]=aj
if aj=='complain'and az==4 then T=3 elseif az==4 and T>1 then T=T-1 elseif az==1 and T==1 then T=2 end
local _=({[0]=-2,4,7,10})[T]k.said=nil
if aj=='joke'then
local ad=q(100)<=30+(h.stats[5]or 5)*4+T*9+(b.Goods and b.Goods.bonus('joke')or 0)k.said=at(bM,j)k.line=at(ad and bN or bT,j)_=ad and 6+T*2 or(az==4 or T==1)and-2 or 1
aG(h,ad and 7 or-2,ad and-6 or 2)elseif aj=='life'then
local o=k.known[d]or 0
if o<5 and j.trust>=cs[o+1]and(T>0 or j.trust>=25)then
local cd=bO[o+1]k.known[d]=o+1
k.line=k.fill(cd[(a5(j.cid*7+j.slot,40+o,#cd))],j)_=9
elseif o>=5 then k.line=c('ödïCYVCÑrILBYDH÷ÊÁ JÔëŞU.');_=4
else k.line=at(a8.life,j);_=o==0 and 1 or 2 end
aG(h,3,-3)elseif aj=='advice'then k.line=k.advice(j);aG(h,2,-2)elseif T==0 then k.line=at(a8[aj],j);aG(h,-1,1)else
local b5=aj=='gossip'and b.Events and b.Events.news
if b5 and q(4)==1 then k.line=c('û÷? ')..b5..c('Â».')else k.line=at(bS[aj],j,aW)end
if aj=='complain'then aG(h,2,-9)else aG(h,4,-3)end
end
if _<0 then aI(j,-_)else
local X,bm=ai.bond(j,I(_*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not bm then b.err=c('÷àXRdïCÏ@Ã&MCÆDEëŞÇ^J=ã.')end
end
if aj=='gossip'and T>0 and k.other and q(8)==1 then
for X,a in ipairs(aE.contacts)do if a.name==k.other and a.cid==j.cid then a.trust=E(0,(a.trust or 14)-3);k.said=c('è=ã ÕÁ EZFEW]=ã@&')..a3(a.name)..c(' -3  õ.')end end
end
k.other=nil
if q(5)<=2 and k.askDay[d]~=w()then k.askDay[d]=w();k.question(j)end
return _
end
function k.question(j,o)local f,Q=bf(j),{}for r,s in ipairs(aC)do
if not s[3]or ba[s[3]](f)then local aJ;for X,l in ipairs(k.seen)do aJ=aJ or l==100000+r end;if not aJ then Q[#Q+1]=r end end
end
if o==nil and#Q==0 then return end
local r=o or Q[q(#Q)]k.seen[#k.seen+1]=100000+r
if#k.seen>60 then table.remove(k.seen,1)end
k.ask=r;k.askText=k.fill(aC[r][1],j)end
k.questions=#aC
function k.answer(j,d)local s=aC[k.ask or 0];local p=s and s[2][d]
if not p then return false end
local h,V=b.person,p[4]if V and(V.cash or 0)<0 and h.cash<-V.cash then b.err=c('øCQÖ+.');return false end
return y.tx(function()local o,aW=p[2],tostring(j.tr)if p[5]and p[5]:find(aW,1,true)then o=o+3 end
if p[6]and p[6]:find(aW,1,true)then o=o-4 end
local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)local c3=V and L.fx(h,V,{n=j.name,f=j.fem,c=j.cid})or''k.said=nil
k.line=k.fill(p[3],j)..' '..c('ş ')..(o>0 and'+'or'')..o..'. '..c3
k.ask=nil
return true
end)end
local function cO(j)local h=b.person
if h.energy<10 then b.err=c('øïÔf~d10 XGD.');return end
if h.learnDay==b.elapsed then b.err=c('øAàX~GWyQS.');return end
if not b.Week.spend(60)then return end
h.learnDay=b.elapsed;h.energy=E(0,h.energy-7)local cQ=Y.gainCraft(h,j.craftId,j.trust>=55 and 3 or 2)local i=b.Jobs and b.Jobs.current
if i and i.craftId==j.craftId then i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,j.craftId)end
ai.bond(j,5)k.said=nil
k.line=Y.craftName(j.craftId)..': '..(cQ or Y.craftLevel(h,j.craftId))..'/100. '..({c('ûĞ TBpLYFh[=ı.'),c('ûĞ•ÿÁ JHĞ˜ ÿÁHöKğILBhDUı.'),c('ûüÄ~Ùu@? ĞFÑÄRJı.'),c('ûĞ˜L@? Ğ¥jHĞ­ÄY~LäF*LÛYı.')})[w()%4+1]
end
local function cP(j)local h=b.person
if h.cash<4 then b.err=c('ø $4.');return end
if not b.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=S((h.satiety or 50)+32,0,100);h.mood=S((h.mood or 60)+7,0,100)local X,bm=ai.bond(j,13)
local ca=b.Items and b.Items.weeklyRoomRent(v.Cities()[j.cid])if ca then aE.record(j.cid,'rent','$'..ca..c('/'),j.name,false)end
k.said=nil
k.line=not bm and c('Ğ•ÿÁ XÚÈsHÀiŞUFÔzAAeIh×JçÖo.')
or({c('÷ PB[äFEWLCL@.'),c('ÀİÍBAÈs]BÈ@FTuÁKj.'),c('üfVdTMÃIJUEJJHĞ‘[õ D@Bo.'),c('ûödQS? Ğ¢ABGı.')})[w()%3+1]
end
local function cL(j)local h=b.person
if w()-(ai.helpedDay[j.name]or-99)<14 then b.err=c('Ğ­ZKz +ÓÔo]LÒHÀXSCr+Í.');return end
y.tx(function()ai.helpedDay[j.name]=w();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(c('ş'),j.name..c('&Ó*ÅWeÓù.'))k.said=nil;k.line=c('ûş~zAhMWHØ[õ î=WıHĞ WeÓù~R.')
end)end
function k.give(j,aS)local F,h=b.Goods,b.person
local d=aH(j)if w()-(k.gift[d]or-99)<7 then b.err=c('úÚLÓGé+ÍõFYCÑÄïCLå.');return false end
local T,aU=F.liking(aS,j.tr)
return y.tx(function()if not F.take(aS)then return false end
k.gift[d]=w()local o=T==0 and-2 or O(18,I((5+aU^0.5*2)*(T==2 and 1.4 or 0.8)))local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)k.list,k.said=nil,nil
k.line=k.fill(T==2 and{'ûĞ­Ä+? úåAd{M|M}!ı ÀXGuçK*UCÉEBLwJoõKuD.'}or T==1 and{'û÷FhD@ıHÀEËpRU&D@FÔÒÔEBzñ'}
or{'ûĞ..HıHÀXGuJõKyTÑ„FCïCKÙæCñ'},j)..' '..c('ş ')..(o>0 and'+'or'')..o..'.'if b.Family and b.Family.p and b.Family.p.n==j.name and o>0 then b.Family.p.love=S(b.Family.p.love+G(o/2),0,100)end
return true
end)end
local function aF()local j,h=ai.selectedNpc,b.person
if not j or not h then b.screen='place';return end
j.trust=ai.findTrust(j.cid,j.name);j.tr=j.tr or 1
local az=k.moodOf(j)b.header(j.name,j.age..c(' . Â· ')..j.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,j,az==1 and 1 or az==4 and 2 or nil)b.bold(134,72,ai.friendTier(j.trust),220,20);b.text(360,75,j.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,G(328*S(j.trust,0,100)/100),8)b.text(134,120,j.trait,332,18);b.text(134,145,c('÷ ')..D(cm[az]),332,17)
b.text(134,170,j.place..c(' tMBEO&')..(k.known[aH(j)]or 0)..'/5',332,16)local e=210
if k.said then e=b.wrap(k.said,e,448,22,3)+4 end
if k.line then e=b.wrap(k.line,e,448,25,k.said and 4 or 6)+4 end
if k.ask then
e=b.wrap(k.askText,E(e+4,300),448,26,5)+10
for d,p in ipairs(aC[k.ask][2])do b.btn(8,e,464,58,D(p[1]),function()k.answer(j,d)end);e=e+64 end
b.bottom(function()k.ask=nil end);return
end
if k.list then
local Q=b.Goods.gifts()
b.bold(16,366,c('Ğ§ÄLÓS?'),448,20)if#Q==0 then b.wrap(c('şì+àHüÑ„VFùVFOBBÛÍBÆÓõKyáYFyTÕ]jCw.'),396,448,25)end
for d=1,O(8,#Q)do local z=b.Items.def(Q[d]);b.btn(8+(d-1)%2*236,396+G((d-1)/2)*58,228,52,c(z[2],z[3]),function()k.give(j,Q[d])end)end
b.bottom(function()k.list=nil end);return
end
e=366
b.text(16,e-2,c('è=ãFLä:'),448,16)
for d,s in ipairs(cu)do b.btn(8+(d-1)%2*236,e+19+G((d-1)/2)*49,228,44,D(s[2]),function()k.say(j,s[1])end)end
e=e+219
local am={{c('Ğ£SíÅÎ'),cO},{c('ú Â· $4, 1 '),cP}}if b.Goods then am[#am+1]={c('À...'),function()k.list=true end}end
if j.trust>=55 then am[#am+1]={c('ÀGìLÒÿ'),cL}end
local aD=b.Family
if aD and aD.p and aD.p.n==j.name then am[#am+1]={c('÷'),b.go('family')}elseif aD and aD.canCourt(j)then am[#am+1]={c('÷ÓOCt2 F$4'),function()aD.court(j)end}end
local n=#am>4 and 152 or 228
local bt=#am>4 and 3 or 2
for d,p in ipairs(am)do b.btn(8+(d-1)%bt*(n+4+(bt==2 and 4 or 0)),e+G((d-1)/bt)*49,n,44,p[1],function()p[2](j)end)end
b.bottom(function()b.open('place',3)end)end
local bQ={{{'û{h},   õ , Ñ  :  ${a}. ş  õ õ,     . ö   ı.'},
{'ÀiÁ UõFÁKåHûĞ—HöCJH${a}FB~UAP=HúÓ]NÛ C+ÍFhı.'},{'ûüjAp[PFA*rYqW@ùABJNHøAVNYAÌÔ${a}FNÛ C+ÍBJSõı.'}},
{{'ûĞ¥Rç@ ôXÚ*ÉOùHĞ§ôXÚhMVßFA~hHøïe M ${a} *C+Íı.'},
{'ûĞ› NKÒBDzeFÛ O ~ÆDEP=éÑ„H${a}FB×åõHózß?ı'}},{{'ûøõ ÑŠMAÜHö Ò]î&KyjHúRXUFVCzBB${a} *wı.'},
{'ûÀIJM@FVBKyHü ÉFÏ*ÉFÌdzBB${a} *zı.'}},{{'ûĞ¢ÁÿAğÛVHöÿ^BwpFBT^ãu"DjUFÑÄŞ"HøïdzBB${a} *Pàı.'},
{'ûü@ OUHşÁwFLZrÄVÁ^ÑÙH${a} *ÅBBXrzTFBLÒI+D?ı'}},{{'ûØAr*ÑpeFAre~YHóDIAe? Ğ¢NŞIC${a}FhYı.'},
{'ûĞœe~LMBVP]*oFAáDN =ãS&"Ğ–OÎIRİÅe"HÀXOF? Ğ­Ä${a} wı.'}},{},}function k.request(bu,bY)
local Q=bQ[bu.tpl or 0]if not Q or#Q==0 then return bY end
local d=(#bu.name+(ai.lastReqDay or 0))%(#Q+1)if d==0 then return bY end
local l=D(Q[d]):gsub('{h}',a3(b.person.name)):gsub('{a}',tostring(bu.amt))return L.say({l,l},{})end
k.pools={HELLO=bL,SAY=bS,BAD=a8,JOKE=bM,LAUGH=bN,SILENCE=bT,LIFE=bO,ASK=aC,REQ=bQ}
local function cb()k.askDay={};k.seen,k.known,k.gift,k.last,k.ask,k.line,k.said,k.list={},{},{},{},nil,nil,nil,nil end
y.reg('talk',{reset=cb,week_end=function()for d,z in pairs(k.gift)do if w()-z>30 then k.gift[d]=nil end end;k.askDay={}end,
extra=function()return{s=k.seen,k=k.known,g=k.gift}end,setExtra=function(f)cb();k.seen,k.known,k.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aF},})
end
