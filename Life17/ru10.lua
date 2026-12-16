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
if i then i.basePay=(i.basePay or i.weeklyPay)+E(1,I(i.weeklyPay*C/100));i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,i.craftId or 3);return c('Ğ–MeCòI')..b.dollars(i.weeklyPay)..c('é=Îõ.')end
end
L.ext.fine=function(h,C)local i=b.Jobs and b.Jobs.current;local o=O(h.cash,E(2,I((i and i.weeklyPay or 20)*C/100)));h.cash=h.cash-o;return c('ö ')..b.dollars(o)..'.'end
L.ext.bonus=function(h,C)local i=b.Jobs and b.Jobs.current;local o=E(2,I((i and i.weeklyPay or 20)*C/100));h.cash=h.cash+o;return c('À ')..b.dollars(o)..'.'end
L.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return c('öfÜ JiHĞ—AiJiVCpQ@.')end end
L.add({d_cow={t={'ı '},x={'ıMSqjpİÓFBĞ—ìAtîGqLHĞ­Ãjòe~Á LT.'},
o={{{'şËBÅ'},W(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'Ğ—ìLAAWW^FTwAY=.'},{'Ğ¢BzA[z LHöJAĞ—T.'})},
{{'ÀoQëÌ'},{stress=5,fame=1},{'Ğ¥R+Ì BLTM õ KLHĞ•qçÕ×ÒM.'}}}},d_hail={t={'Ğ¢  õ'},x={'ø LRäÁK~DYH÷hEWhEBSHşE+~Lá.'},
o={{{'÷ËhEELu=d'},W(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'ÚuORRÑŠM L İRÅCrò[^T.'},{'ÀGÏBôFõá~ôV.'})},
{{'øİFÃÓFBQ'},{energy=-8,skl=1},{'ÀyqÓHşz~òI=KÇW.'}}}},d_change={t={'Ğ› '},x={'öóGéTC&$9 yFó]+×HıZ-ÃôX~íÁ +Ï^BSU.'},
o={{{'ÚÍæÖÑŠO'},{fame=5,skl=2,stress=-4},{'ÀoBUGHøîÿ^TMIäzT*&YMAVNAåõ.'}},{{'úäæô'},{cash=9,mood=-5},{'øAÑBhBfå@BHö ZKChIçpBtZô.'}},
{{'úËÌ'},{rec=1,skl=1},{'Ğ¥ÛòÍSM efBLiP &eROQP=.'}}}},d_queue={t={'Úu~J'},x={'øA@CX&ALFB[CNQëT^A[.'},
o={{{'ÚæBÆËZGqM'},W(5,{bonus=20,skl=3},{stress=8},{'úAB+[ÉHúéLFzdéOFÃMB.'},{'Ğ¢òIqT+çELqBEÈqEe.'})},
{{'Ğ‘GæÏU'},{skl=1,mood=4},{'ĞœUADMA&ÇGHĞ•Á LZ]LTMBLåQP.'}}}},d_press={t={'Ğ—wjZ'},x={'÷ÙVwKYóFóRóJHĞœDN d[S*ûãiUFBÊVüHÀÊÛdS.'},
o={{{'úäVæBÆïS'},W(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢Çÿ&RMHĞ•ÿÁ áFBMRP fLßIEù.'},{'øóçjYÓHö àCÊMAdùAàDJ.'})},
{{'ãiËM'},W(6,{bonus=20},{hurt='arm',stress=8},{'úÈHĞ—wRNqDM ÇO]@BfíÒÓ.'},{'öMRÁ-ÙBÒP Lß.'})}}},
d_plan={t={'øIòu ÊV'},x={'şEWùAÍùAêFEÊ&oDAHĞ§OwğCîK&äO=.'},
o={{{'úDQëEJ'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢oDAòe~UMIÒAtßIJHĞ•Á LÄMBô.'}},{{'Ğ£ '},{mood=5,stress=3},{'ÀÊÛÎMBÜRrBòI+GeõëI.'}}}},
d_night={t={'ø '},x={'ö BáAVBDQ*èf&ZÇF=FÈIXYF+GAZ.'},o={{{'Ğ•'},W(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'ş[TFBÅHøMBe]=Fi~×Bjñô]LXS.'},{'Ğ‘EzVFJ@ÄIueHĞ¥ìTMAFf^jLï@.'})},
{{'ÚËåNå'},{stress=4,fame=-2},{'ĞåNìïÌÊIrÁ+]ByCjioKeéÊp.'}}}},d_hen={t={'Ğ“VJ rò'},x={'ÀùhK+GtBuhHöÅE= ÛäK&Dy õ åoùHıoùAioK&errY+.'},
o={{{'ößIåoù'},{mood=10,satiety=15},{'ú&ÁKRr&åjBT+CEQKÿÁ J.'}},{{'úDærG]Ö'},{fame=6,stress=-5},{'øAÓùCòIÊõŞHıoùAZ.'}}}},
d_dunce={t={'Ğ— '},x={'Ğ¥^óOwÇ@ pÕFWZzõRfBÇMBNHĞ @ =J@VF×J.'},
o={{{'ØOQërO]LCGW'},{skl=4,energy=-14,fame=3},{'öÍV^ÛíÁR]J@VCÇOCBLÆ@ UJILZÿ.'}},{{'ÚäæGqBpQŞ'},{stress=3},{'úÛíÒwwGTHöfwÑZ^ÙwBjíÒÓ.'}}}},
d_mother={t={'Ğ XSPOù'},x={'ĞœËiÓOùfÇÔÄJæUÁåHú&íArWFtCZ-ÃO.'},o={{{'Ğ£DGæÅÌõ òÍÕ'},W(5,{skl=3,rec=1},{stress=10},{'ş[ìMA&ßHúTMF&ÆDENUIjÏAZKUï.'},{'Ğ¢òIeReõKwÇZzRÅCrZ^W.'})},
{{'Ğ˜JæBßIå'},{cash=12,mood=-6},{'Ğ¢]BBrùHş[ìòÅMA+GQŞ.'}}}},d_case={t={'ø+É^UP'},x={'şPELBÒJVF×fYBÄÏFWZGCÁ hUHĞ•çÎBZEfBe á.'},
o={{{'úËÄE'},{fame=8,skl=3,stress=8},{'şPEÆJÓHøAuõÿ^=ÎCR]íBGCBÆ@BûZdFÅVdü.'}},
{{'ÀGæ&=çá'},{bonus=60,stress=14,mood=-8},{'öJÓHĞ§^r L TUŞR]dê.'}}}},d_rumor={t={'Ğ“^QNM'},x={'Ğ˜îOwUFÃtCÍHøN XKtËNÜ áFPOwÖuÔruZG.'},
o={{{'Ğ£UIÆïæBYQQ'},W(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀÍwHĞ¢òI&POùCVÒ^POwBäİ^ÍéCL DÈ.'},{'Ğ­Ã HĞœPOwíÁR]rB[Q.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§NÜ =Îõ ÑÃYQMBWåhH÷ WéÈCûÍü.'}}}},d_penny={t={'øCXSŞ'},x={'Ğ‘MrjXSë&XYùËùhZHØAiÁHöCTM*ûşA+ÈB[ü.'},
o={{{'Ğ˜Ëõ V'},W(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'Ğ—AXYùQõ ùhÙBîBUÅA+ÊGtBpÅSPIÇZJ.'},{'ı qX@IÁFGCe.'})},
{{'şyæ['},{cash=-1,stress=2},{'÷ÈHĞ§NÜ Íù jñÈIVeF&CCXYùQ.'}}}},d_rider={t={'À  '},x={'÷ÙowuÔU^z BioKtVHĞ‘@Ôq=ç&X.'},
o={{{'ÀDIuU'},{mood=8,stress=-6},{'øAUÁZ]zCÛLTM +FCè@ŞHĞ¢òIÙRAäVT.'}},{{'öæEJ@'},{skl=1,mood=-5},{'úÛLÊX@ BLÁ WR+IeçàzÙ.'}}}},
d_road={t={'úÑŠ'},x={'ĞœD pİFz KwÅHĞœÅÉ^MwLTeÔè BÆKAÑÃWÑ„U.'},o={{{'Ğ•Ëè'},W(3,{bonus=35,skl=3},{fine=30,energy=-15},{'öXfEDùFz FMw.'},{'øANujMwoÌFÃè ~È.'})},
{{'÷GRÁDéÖÑŠÜ'},{energy=-12,skl=1},{'ÀoMBtßHĞ“z OåAjZG@ŞFtiÓCKY.'}}}},d_salt={t={'÷'},x={'Ğ‘Ô&ñGwPFBfZEÃLy@BRZG^JHÀNÒ^J y@ óO.'},
o={{{'÷ '},W(0,{skl=5,bonus=25},{fine=20,stress=6},{'ıZTFUYFïhÉRHÚÆ@BÇù.'},{'Ğ“DBÒ@BõRXqBAJÑ„&WLÙH÷ DMŞ.'})},
{{'øËçÏê'},W(5,{fame=5,mood=10},{fame=-3,mood=-4},{'ĞœwAU]Dy]ÆÜ@ëBLÆ@ +ê.'},{'ĞœwAU]DyRJ@.'})}}},
d_wall={t={'÷ '},x={'úrLTeUFÃD&ZGçÑÙAioK&ÇåHÀoÁìpJ.'},o={{{'ãÖJIBÈæpV['},{energy=-30,skl=5,rec=1},{'ı qD&îAÏFAfU.'}},
{{'ÀXòUITÑ„'},W(5,{bonus=20},{fine=35,fame=-4},{'ıÄ~LM@ATÑ„.'},{'ıÄ~iİATÑ„.'})}}},d_wire={t={'ØX×LiS'},x={'öfíB&ßIÌHĞ¥ìiİeÔZzõ ï*Ù]ZCjJiUFBÙFB[ÛÙ.'},
o={{{'À Á'},{energy=-18,skl=4,cash=10,satiety=15},{'ıRNq+]pJiMFÎ BW@RrG.'}},{{'Ğ¢yEEY'},{skl=1,stress=-2},{'Ğ§NÜ =ÎõRMBVeHø  &ßIZFR^Ñ„@.'}}}},
d_bug={t={'ÀßOùFN'},x={'ÀGJADMASËpQéJHøÃOóçjhFd[KôFÃZ-Ãh.'},
o={{{'úDQëBY'},W(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'ú&pÙHöRä@BÁéJå.'},{'ı L=ÎOqpQASMIïVFAiéz A@J.'})},
{{'öNÌIóJõõ'},{skl=2,stress=2},{'ÚÏÈHĞ§ÃÑÃÈFjYÔOZ.'}}}},d_sweep={t={'ıyùEtÓD'},x={'ÀX UÈ^ÌÈHĞ—yZFreBûøHBÀ.FYôÕü.'},
o={{{'Ğ˜ËøHBÀ.'},W(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'øHYÊHÀHZF×tzd]+HıyùEAø.'},{'öÍIJÛÄM BòÜYW@ŞHıyùELìR.'})},
{{'÷ËtÈ'},{cash=30,mood=-7},{'ÀoÁÿwÆSM ÒRHĞœ×EBEô.'}}}},d_cut={t={'÷ÿ'},x={'øA+CÄ*XVçPìRçiÎA[ßHĞ˜RKtßOùqTJÕ.'},
o={{{'ãiËÙFZfjÄM'},W(0,{energy=-15,skl=3},{sack=1,stress=15},{'öÄMB+VDF&WZG^OWçjÈHĞ‘MN~+[Y.'},{'öÄMBeHÚNwJÒFY]Ê.'})},
{{'ÚBwYMOqLd[S'},W(5,{raise=3,stress=4},{sack=1,stress=12},{'úÛ]ëÑZ^ßOùH÷ÄwLMBÅ.'},{'ûıwGFÃfBpÓüFTM .'})},
{{'Ğ£BÏqriDÉ'},{bonus=250,sack=1},{'örÆX@BZZHúäÍ~iPB&ZKrpDõ.'}}}},d_strike={t={'÷'},x={'Ğ›õBÒBE[ Bj[JÿõŞHÀGŞKÍßIÆùhZtBêZH÷iK&e.'},
o={{{'öBBd[æKô'},W(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şMB[ôIÆùhZFêZwBáO.'},{'şMBêZHĞ§õ w=qjM.'})},
{{'÷ZßIEôByá'},{fine=20,mood=4},{'øuP~îOHÀXz@ÄIÕCFÃjJdeoM X.'}},{{'öNÌëwJi'},{bonus=30,fame=-8,mood=-8},{'Ğ¦  î^BêHö Dy[R]LZ]+çMMBÜ ÿ.'}}}},
d_invent={t={'øAÖGCSù'},x={'øõRfíMFTwÎËeqJiR[CDÇHøGñwÅ@ë&SùBAU.'},
o={{{'ØQhZËs$25'},function(h,p)if h.cash<25 then b.err=c('ø $25.');return false end;h.cash=h.cash-25;if q(12)<=h.stats[4]then h.cash=h.cash+160;return c('ÀQhKå@ pX  ñu=^DJÉH$160FBeAÑ„@~rW.')..' '..L.fx(h,{fame=5},p)end;return c('úTMFÑÃíMBt1871 XHĞ¢C&Sù.')end},
{{'úËYMD'},{raise=5,rec=1},{'ö=@BL YeO]ûUX ÇZJüHşÇZ íM Èê.'}},{{'ÀGDEJiË[CDÇ'},{energy=15,stress=-10},{'ÀyRfòI[XfBhIpßfÓù.'}}}},
d_cat={t={'ıK&ÅOù'},x={'Ğ£ ïBKWKBioKÙFÃÑÃfLM.'},o={{{'ö'},{mood=12,stress=-8,cash=-2},{'úÛÖÁ WQFÒJRqLqBDMëEÍÉ.'}},
{{'øWæAïõ'},{mood=4,cash=-1},{'øpA EGHúÛíÁ UP.'}},{{'Ğ˜OëBÆ'},{stress=1},{'úÛí =OHøCJ.'}}}},
d_wallet={t={'ıPÁw&T'},x={'ö Á]$24FÑ„ZJÑ„~ÖBBÇHöz OWdFGCd.'},o={{{'ú=DBEÇ'},{fame=4,mood=10,cash=5},{'úİAÖTHĞ—A=RP ÛB+çMR]zå.'}},
{{'ö '},{cash=24,mood=-8,stress=5},{'Ğ“yIÁRÎ.'}}}},d_lot={t={'Ğ›iNÉ^@U'},x={'øAÕquÊõK@UHûÚuOFáDÓÒüFd[oKTAET.'},
o={{{'ö Â· $2'},function(h)h.cash=E(0,h.cash-2);local J=q(1000);local o=J<=2 and 1000 or J<=30 and 60 or J<=180 and 5 or 0;h.cash=h.cash+o;return o==0 and c('øCÒJHıATMFÃÙwBM.')or o>=1000 and c('Ğ¢ŞA+ÊG! ıAP.')or c('ö ')..b.dollars(o)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀGRJ J.'}}}},d_photo={t={'Ğ¤ZJÑ„ &Èÿ'},x={'úÛYİeUëTõ BÆKjQHıZìîK$3F&=RCÒXK=.'},
o={{{'÷'},function(h,p)if b.Past then b.Past.add(c('Ğ¤ZJÑ„~&Èÿ.'))end;return L.fx(h,{cash=-3,mood=12},p)end,{'öRBÁÉHøAÖGCQFZfLZ]SëÿÁ J.'}},
{{'ÚiUFTwOàõëz'},{mood=5,stress=-3},{'öôIPwjMBeùËôåHĞœÊ^Lu@.'}}}},d_noise={t={'÷  '},x={'÷u JeÔàHĞ¢Uõ =ÎõFòÒCÅIVHØAe]J×äQ.'},
o={{{'ÚDËBLd[S'},W(5,{mood=6,stress=-8},{stress=8},{'şd[@Ä*ÛJUFWAf&JiHĞ¢òIfåáUCEuÏ^V.'},{'úÛÇ@FÃe]JSŞFBLM åArJV.'})},
{{'÷ËtS'},{mood=10,energy=-8},{'ı LVBJRÍI+HĞœ L@Ş.'}}}},d_old={t={'Ğ¢Á '},x={'÷Ùzì=ÁKqyCôHøA[Ærûe]MW?ü iáU*ûĞœjğCUü.'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨Å^ÑÙHö CBOF+AÿÁ UCŞBBeh.'}},{{'À '},{mood=-5},{'÷q+ÁrMHö]ÛjêÌ.'}}}},
d_class={t={'öDÇAÒT'},x={'úVÊOBÖJõëNÜ VçUHøAíÊOBíÄT*ûÀoXFY]Eü.'},
o={{{'À Â· $6'},function(h,p)local J=q(3);return L.fx(h,{cash=-6,stress=-12,mood=J==1 and-2 or 14,rec=J==2 and 1 or nil},p)..' '..(J==1 and c('öCDMBYMOTHöfTMFÃZ.')or J==2 and c('ş[OwÀUGtòIÇZ BLOFÃÕM qÄQ.')or c('şEALMBSP~Ñ„êHúÛZCíÁ.'))end},
{{'øÄQFÃpß'},{mood=-3,energy=5},{'ÀoMBÑ„ZJÑ„õHøAî]DCîKÙÓìR]=.'}}}},})local bc={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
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
local l=c('örñJ@*')..(i.employer or'')..c('HöMB=ÎÉ^JÁF')..b.dollars(o)..'.'
b.Jobs.quit();h.cash=h.cash+o;h.stress=O(100,(h.stress or 0)+10);N.off={i.cid,w()+(({decline=42,stagnant=28})[b_.id]or 14)}l=l..c(' Ğ¥GCÅAtdèCpßFLìÅIZEÆä~Ji.')
b.log(c('Ğ '),l)if aT and not aT.stopReason then aT.stopReason=l end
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
local cl={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aK={[12]={'yVéPF+GBJÈ'},[15]={'ÙRÎBÙWFÃPÑ„ÛjïS'},[17]={'PEKÜ U'},[18]={'PEKÜRX'},[24]={'ÆFBCLTeõKz &z'},[6]={'JZRDM LuBL'},[14]={'AJAÎKXqWG'}}
local cn={call={'Ğ˜DzhKùP'},lorry={'Ğ“'},bus={'Àf+[É'},train={'÷ätùP'},plane={'Àf+[É'}}local aZ={{''},{''},{''},{''},{''},{''},{''},{''}}
local a1={{''},{''},{''},{''},{'Á'}}local ag={NAME=a1,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=ag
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
local b6=bw[r+o]return D(a1[n])..c(', : ')..E(1,o)..(b6 and c('FLZ]')..D(a1[b6])or c('FBEÏçWù'))end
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
if g.mode()=='call'and w()<(g.rest or 0)then b.err=c('øÒRtÔNÜ =*')..g.rest-w()..'.';return false end
if v.S(b.hero)~=i.cid then b.err=c('Ğ rYYUŞédèCJi.');return false end
if h.energy<45 then b.err=c('Ğ—AzIä]jTõ*Ì×45 XGD.');return false end
if(h.illness or 0)>0 or h.inj then b.err=c('öJ jÒD@RéÇ.');return false end
if i.lastShiftDay==w()or(b.hour or 8)>12 then b.err=c('÷X~LVHĞ fXKG.');return false end
return y.tx(function()local a={m=g.mode(),h=i.cid,to=u.to,path=u.path,d=u.d,hrs=u.h,pay=u.pay,g=u.g,n=#u.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local b1=a.m=='call'and S(I(u.d/2),2,4)or S(I(u.d/3),3,6)if a.m=='plane'then a.n=b1 else a.q=O(1,b1/a.n)end
if a.m=='call'then g.rest=w()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+q(14)elseif a.m=='plane'then a.pax=4+q(b.year<1950 and 8 or 40)end
g.cur=a;i.lastShiftDay=w();bA(a);bE(a);b.screen='run'return true
end)end
local aM={call={{{'ĞœDw=ÈHøAZ]NqîKu BLTeUFCjZÌ.'},{{'Ğ•ËèFCÛLTM'},{t=10,l=-8,m=5},{'øCZÌÓHşu  å*Û jïh.'}},{{'ö ÑŠ'},{t=45,z=5},{'úÑŠÜ YoñM ZFÃE=qjÜ@.'}}},
{{'Ğ£ WÓùRrÁKÁ PEBÏHıUŞFerr-ÃÙõ.'},{{'÷TËÇ'},{t=15,f=4,m=12},{'Ğ¥ÈMHøîÿ^Z íM NÜ áFBqğCjJÓ.'}},{{'À'},{m=3},{'úd@ÄF×G M.'}}},
{{'øAJ@CATQPFBÖAtXqîGÌF×rJÉBYeO.'},{{'Ğ¢ÕFCDy'},{t=5},{'÷ZfjzF]=pó.'}},{{'÷ÆæqD'},{t=15,m=6},{'ÀD JTM +GFLXqBòõ õ.'}}},
{{'ÚùArWV^ÆKLÜHö WjZ-ÃS.'},{{'À'},{c=1,m=8},{'Ğ­Ã HúÛM &eqBÿÁ jMFtTW]TÅ.'}},{{'ĞœÅAU'},{m=-3},{'ı&LiPAu.'}}},
},lorry={{{'Ğ£ ÖfdÈÔPwrWHıAioK&e z rNÍ.'},{{'ö '},{c=2,l=-6,m=8},{'ØQ@ yW]B~+ÊJHıALÆMAYÊÌõ.'}},{{'À'},{},{'ıAÿÁ +çîAtNM.'}}},
{{'Ğ¢hKÈU:RNÁìÈÌÊHşE+~ËÌKÍß.'},{{'ÀNËz'},{t=25,z=4},{'Ğ£PRP ÙWFÃ&ÊCçÇMB@.'}},{{'Ğ£õ'},{l=-18},{'øCPHöNO^ òI.'}}},
{{'öòuBL[GKûĞ¢ÁÿÛüH÷Ùİ^Ñ„Á &îCñUÔBLOFNÜ .'},{{'À '},{t=-20,l=-8},{'÷ÇMHĞ› ÈM ïù.'}},{{'Ğ§NÜ L[GFîGV'},{t=15,z=5},{'ÀGBEUzFL XÄhfD.'}}},
{{'ØÈ ÙW^CzHĞ¥ÛKL O]BLÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'ö[Á]pPHÀÍõRfòIYUCZ.'}},{{'ÚMæBÏ'},{m=-4},{'úÛLàM õHşÖGPQP×@BUF=V.'}}},
},bus={{{'ı äVCKPwrZZH÷MÛioK&á.'},{{'À'},{t=8,l=8,m=5},{'şÖMHĞ¢KJÎ@B&ÍIZ.'}},{{'ØİIï'},{l=-6},{'úÛ+M &uõÿHĞ¢KğCU.'}}},
{{'ş[CLK-AY*XVqUFzdqVHĞ£CÎKMÛ&.'},{{'ÀNÍæXVçòÁ'},{l=8,z=2},{'Ğ¢òIÛÖÑŠÔäVêHĞ“GCe.'}},{{'÷TËûuFjü'},{l=-12},{'ú×iİMBBpİMBEW=V.'}}},
{{'Ğ–hÿj&p=]hCÈ*GËtiFAYMIôá.'},{{'ı Ó^yOùFjEàz'},{t=35,f=10,l=12,m=14},{'Ğ£PHĞœMìYMBEVNqàzÙF×LZ]òuM.'}},{{'Ğ˜ËJAuBG'},{t=12,l=4,z=6},{'øÁŞRUNYH÷TMFÃíù ZK.'}}},
{{'ĞœMwuÔÜ @UABÜRGHûĞ¯ wF&YUü.'},{{'şÜBBÆuS'},{t=10,f=3,m=8},{'Ğ‘ìjMHĞ—QEYW@.'}},{{'÷ËV'},{m=-3},{'şÉ^Y@ çJIt+V.'}}},
},train={{{'øAP WGeHĞ“+wÁ ju@.'},{{'Ğ¢'},{t=12,z=3},{'öDMBt UJHıGA+SMAÙÓqBÊ.'}},{{'Ğ•ÿÁ +wBéîGÉ'},{l=-7,m=3},{'ıGAÊFÖÄHöRd=-ÅJjM .'}}},
{{'÷àÑ„ pİFAEá]I[XhHĞ¢PÑ„éCyS.'},{{'Ğ–'},{t=25},{'Ğ§NÜ eùËÌKEÆÁRDÇÉFWZGçjEtJÄO.'}},{{'ÀyB&ÇO'},{t=8,r=12,z=8},{'ÀGMH÷POwMFLÈtL ÿÁqÑ„Ê.'}}},
{{'Ğ‘AÇUŞ*-L Uçed&ÏwBp Où.'},{{'úäVSëBMæàÈ'},{t=22,z=4,k=1},{'Ğ¯OùABJAÊ*qÆXOTHøEBAZ.'}},{{'şiÌIEäù'},{l=-20,r=5},{'şiÌB&Á WÁ BÅV]È.'}}},
{{'øAòÜCàÔQW]T:éÑZ]LÜCOFÛp Wù.'},{{'À'},{t=6,m=12,f=3},{'ıyùEòuMB&XF&WN.'}},{{'øCLÈV'},{m=-6},{'Ğ–O ñÁ &uõÿ^BLÁ Yp W.'}}},
},plane={{{'Ğ›Ò^ÏZ Ì BpMŞH÷PìàALÁKO.'},{{'Ğ£æ BN'},{t=15,z=6},{'ĞœZ +Á &ÅV]ÈCBÓ[]ÖJÿO.'}},{{'Ğ¢ÌITwÅ'},{r=10,fu=-8},{'÷PìDMAJCÏZJ.'}}},
{{'À ÆKLTËïqç+HûöÛZFrJV^İüHıİ ñG.'},{{'÷ÎËz'},{t=8,l=10,fu=-6,m=8},{'Ğ–&àMAQNõHøCdF×íßV.'}},{{'şNËå'},{l=-3},{'úÛàMRô]İ]L.'}}},
{{'÷Ù~ô^&Z^CÒiCFTUŞFr]CJÄO.'},{{'Ğ£ '},{fu=-7,z=3},{'öwêÌHĞ˜BLTM.'}},{{'ÀGWæL O'},{r=8,t=-4},{'ÀGÓHøADCDMIX&Çùh.'}}},
{{'ãD òuÁ*LKYYóO~pİeÔàFNÜ árŞKZEù.'},{{'ÀoæBU'},{t=-15,fu=-12,z=5},{'Ğ£PBAÍßIÌKEù.'}},{{'Ğ˜BEíJ'},{z=12,k=2},{'ÀofL@FfÇMByD[.'}}},
},}g.EV=aM
g.EV=aM
local cv={call={{'÷PBtIEHöÙÿ@AÈIEhBĞœOD.'},{'Ğ“SPIiM@ŞHĞ¢òIEerYõKpJ=.'},{'ıyÍED@EqÊÿHøñrXy@ îG.'}},
lorry={{'ÀGWHØìZCzDYF×NS.'},{'Ğ¯AAFó]ğAÖÿM.'},{'Ø=ÈFJïÌEBLä@EGVHĞ“z rÑ]jñÊh.'}},
bus={{'ıyÍED@HÀİRBÕËñU.'},{'Ğ Üê^ZÏHĞ[ìrùBÆMAÍIM.'},{'ãQ pêPHĞ–Põÿ]JMBêZ.'}},
train={{'ıyÁApñMHÚMBÍWFLÓ.'},{'Ğ eÌEùåHöZGRdÛòIYUFÃRZG.'},{'öUì&HÀ@@Bô^o+.'}},
plane={{'öY~àHĞ§^LŞFfZ.'},{'Ğ›Á &GHĞœ&DMAPCByM.'},{'Ğ‘yÙTHÀfz@Ä.'}},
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
b.Body.die('crash',a.m=='plane'and c('Úu=FÃpÄM JD*ûöqõHıJeü.')or c('şEdèAäMI=VdHĞ“z +ÜBz.'))
g.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(h,({'ribs','arm','head','cut'})[q(4)],c('ĞeoéÇô.'))or'')end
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
if a.broken then b.err=c('÷YMALOCàÌ.');return false end
return y.tx(function()local l,h=a6(a),b.person
local s=a.q or 1;a.sp=d
local A,cY=g.minutes(a,d),g.risk(a,d)a.msg=nil
a.late=a.late+A-(a.q and a.hrs*60/a.n*1.04 or I(a.hrs*60/a.n*1.04));a.used=a.used+A;a.clock=a.clock+A/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[d]*s)+(l.night and 5*s or 0)if a.m=='plane'then a.fuel=a.fuel-I(86/a.n*(1-a.wind[d]*0.1)*(d==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[d]*s-O(12,l.hill*5*s)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c('À MFñäRDMHÀyáALOMBÕO.')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,0.95,1.15})[d]or I(80/a.n*({0.85,1,1.4})[d]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=E(0,a.load-40);a.used=a.used+90;a.msg=c('Ğ‘BDH÷PB&ÒdFq~îHĞ‘hÛíÜB&P.')
else a.late=a.late+40;a.used=a.used+40;a.msg=c('Ğ‘hÛW@ŞH÷GwÌKBrTODG^ENBBÖJV.')end
end
if q(100)<=cY then
local at=q(3)if a.q and a.m~='train'and b.Fix and a.i<a.n and q(100)<=55 then b.Fix.breakdown(a)else
a.msg=(a.msg and a.msg..' 'or'')..D(cv[a.m][at])aI(a,12+q(18));a.load=E(0,a.load-5-q(14))if q(100)<=7 then g.crash(a)end
end
end
if not h.alive then return true end
if a.m=='bus'and l.town and not a.q then local o=q(9)-4;a.pax=S(a.pax+o,2,40)end
if a.q and a.m=='bus'and g.here(a)and a.stop~=a.i and not(a.i>1 and v.S(a.path[a.i+1])==v.S(a.path[a.i]))then
a.load=E(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c('úäVqÆMHĞ¢GCiPBÒBBòIJTeõKÖ ÑZR.')
end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=q(3),s=q(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=q(4),g=1}else g.arrive()end
return true
end
bE(a)local t=a.q and g.here(a)if t and t~=a.seen then a.seen=t;a.msg=(a.msg and a.msg..' 'or'')..c('öRÑŠMBtdè ')..v.title(v.Cities()[t])..(a.m=='train'and'.'or c('HĞ—ÍIÅIpJT.'))end
if not a.broken and q(100)<=55*s then
local ae=#aM[a.m];local K=q(ae);if K==a.last then K=K%ae+1 end
a.ev=K;a.last=K
end
return true
end)end
function g.halt()local a=g.cur
if not a or a.ev or a.fin then return false end
local t=a.q and g.here(a)if a.z<10 and not(t and a.m=='bus'and a.stop~=a.i)then b.err=c('öfÿÁ jDMFBÒXæÍI=W.');return false end
return y.tx(function()a.z=E(0,a.z-22);bn(a,{t=t and a.m=='bus'and 8 or 15})a.msg=c('ÚîÓHøBLOÓFpó]O.')if t and a.m=='bus'and a.stop~=a.i then local as,b4=q(5),q(6);a.stop=a.i;a.pax=S(a.pax-as+b4,2,40);a.load=O(100,a.load+6);a.msg=c('úäVTHöÓ*')..as..c('F[Ó*')..b4..'.'end
return true
end)end
function g.fill()local a=g.cur
if not g.here(a)then b.err=c('Ğ‘hÛÅIZEtdGÕHşÜCEÓd.');return false end
if a.fuel>92 then b.err=c('Ğ‘wBÙwLÈ.');return false end
if b.person.cash<2 then b.err=c('ø $2.');return false end
return y.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;bn(a,{t=8});a.msg=c('ÀyÉ^HØJÿwÆÁ DEBÆ@FTwÙFiåAÒ.');return true end)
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
if d==ao then a.load=O(100,a.load+6);a.msg=c('öDMBïItïHşÉ^iM Å.')elseif d<ao then aI(a,8);a.msg=c('Ğ—QÏ@BJ×BLBwòGq&Êp qÅJ.')
else a.load=E(0,a.load-22);a.msg=c('ÀGMBòGÛ&AedYHĞ§XfLBW.');if d-ao>1 and q(12)==1 then g.crash(a)end end
if b.person.alive then g.arrive()end
return true
end)end
function g.land(d)local a=g.cur;local aa=a.fin
return y.tx(function()if d==5 then
if a.fuel<12 then b.err=c('øAZG^z jQKhY.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;aa.w=q(4);return true
end
a.fin=nil
local b7=(d-aa.w)%4
if b7==0 then a.load=O(100,a.load+8);a.msg=c('÷PBÆRUJFWFTéÇÈHÀfÈM.')elseif b7==2 then a.load=E(0,a.load-25);a.msg=c('öUN ZMéÌHÀyfQ@FpAjQ@.');if q(100)<=5 then g.crash(a)end
else a.load=E(0,a.load-10);a.msg=c('Ğ‘W[RUNH÷PB&X×WÍFLZ]&zdFLZ]LñÿMÄIBP.')end
if b.person.alive then g.arrive()end
return true
end)end
function g.arrive()local a,i,h=g.cur,P.current,b.person
local bk=a.back and a.h or a.to
local bq=E(1,I(a.used/60))if a.q and a.plan then a.late=I(a.used-a.plan)end
if i then i.leaveUntil=w()+G(bq/12)+6 end
h.energy=E(8,h.energy-I(a.z*0.7))
a.at=1;a.over=nil;a.used=0;a.late=I(a.late);a.load=I(a.load)if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c('øAW=V^M@BLÉ^.')end end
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
local l=({c('Ğ   .'),c('şMFBÊV.'),c('Ğ¥ .'),c('Ğ rTwEVÙ.')})[B+1]
l=l..' '..(ax>5 and c('úLÕOFÌ*')..ax or c('ö'))..'. '..D(cn[a.m])..': '..a.load..'%. '..c('Ğ  ')..b.dollars(ar)..'.'if i then
i.leaveUntil=0;i.shiftsDone=O(6,(i.shiftsDone or 0)+S(I(bq*2/8),1,4));i.lastShiftDay=w()
local aX=1+B;Y.gainCraft(h,i.craftId or 19,aX);l=l..' '..Y.craftName(i.craftId or 19)..' +'..aX..'.'end
if g.n%6==0 and g.n<=18 then l=l..c(' ö]+ï@BÇfLM.')end
b.log(c('Ğ '),v.title(v.Cities()[a.to])..'. '..l)
g.cur=nil;g.last=(a.msg and a.msg..' 'or'')..l
b.Items.syncHousing();b.screen='run'end
function g.home()local a,h=g.cur,b.person
if not a or not a.at then return false end
if h.energy<30 then b.err=c('÷YMAÒSÍ*Ì×30 XGD.');return false end
if(b.hour or 8)>16 then b.err=c('øAVI~jÒDßHĞ£G.');return false end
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
local cr={{'Ğ¢'},{'ú'},{'Ğ‘'}}
local ci={{'ø'},{'ö '},{'ø '}}local cp={{' '},{'RîT'},{' õ'},{' '}}local function aF()local a,i=g.cur,P.current
if not a then
local A=g.mode()if not A then b.screen='jobs';return end
b.header(A=='call'and c('ö  õ')or c('Ğ '),c('ÒXKG]sÇñt')..g.n..c(',  ')..g.km)local e=80
if g.last then e=b.wrap(g.last,e,444,24,7)+12 end
local ac=g.offers()if#ac==0 then b.wrap(A=='plane'and c('şz ÑèGÏtLìU.')or c('úõA=åAQ*BXÛdè jpÛrÑ.'),e,444,26)end
for d,u in ipairs(ac)do
b.card(8,e,464,96,function()g.last=nil;g.start(u)end)b.bold(18,e+8,v.title(v.Cities()[u.to]),290,22);b.bold(330,e+8,b.dollars(u.pay),110,22)b.text(18,e+40,u.d*10 ..c(' ]Â·éXqîGqáñt')..u.h,430,18)
b.text(18,e+66,A=='call'and D(aK[i.craftId])or A=='lorry'and c(': ')..D(aZ[u.g])or A=='train'and c('ê^ñä')or A=='bus'and c('räVTBE+G')or c('fBLÙ'),430,17)
b.text(446,e+34,'â€º',20,24)e=e+104
end
if e<560 then b.wrap(A=='call'and c('şGRRuÁCF&ÅCÎUC[Á ÎEzTHöteÔJéÍßI=FK=çpÄKBQFBÊe.')or c('ö ÇCÒRuÁC*WGDFLXFõB&+GHö ğ]dèCÏ×pNQëBLßHĞ—AÇrQKï Me.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local bk=a.back and a.h or a.to
c_(a)b.header(v.title(v.Cities()[a.back and a.to or a.h])..' - '..v.title(v.Cities()[bk]),a.at and c('')or bW(a)..' Â· '..D(a1[a.wx])..c(' sDMI]')..a.d*10-G(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c('öédèC')..v.title(v.Cities()[a.to])..(a.late>5 and c('FLÕOCÌ*')..a.late or c(', '))..'. '..c('ø ÊhHĞœ×LßFYÅæYW BïÌŞéóOCßB=.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c('ößëAÎ'),function()if b.person.energy<15 then b.err=c('÷YMAò+O*Ì×15 XGD.')else y.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c('úJÉ^Ç'),a.todo and function()b.confirm(c('Ğ£QFjÄIAÎ?'),c('örMHĞ—AÙWRÜ LBjpQß.'),g.home,c('Ğ£'))end or g.home)
b.btn(244,616,228,62,c('úiUIdè'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
if a.q then
local o,bZ=g.spare(a),a.t0+a.plan/60
b.text(16,418,c('÷ ')..bW({clock=bZ})..(bZ>=24 and c(' ')or'')..(o>=0 and c(' spr*')or c(' sjeU*'))..ap(o),300,17)
else b.text(16,418,a.late>5 and c('úeUF*')..I(a.late)or a.late<-5 and c('ãC&*')..-I(a.late)or c('ÀEJÄOõ'),220,17)end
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
e=b.wrap(c('öòuBòGH÷ät')..D(({{'Á'},{''},{'Á'}})[aa.w])..c(',  ')..D(({{''},{''},{''}})[aa.s])..c(',  ')..(aa.wx>1 and c('')or c(''))..c('HĞ§]yCrBX Bó]ÏÇF]JCZÏß.'),e,444,24,5)+10
for d,o in ipairs({{'Ğ£ ôàÑ„JFMT'},{'Ğ£RXTê'},{'Ğ£ ÏçòGY'}})do b.btn(8,594+(d-1)*60,464,56,D(o),function()g.brake(d)end)end
else
e=b.wrap(c('öOqLÈHöUN Ô')..D(cp[aa.w])..c('H÷ßëÆRUJH÷ TW^îGfÛUFABV.'),e,444,24,4)+10
e=586
for d,o in ipairs({{'øñ]&ôï'},{'øA[î'},{'ø õ'},{'ø '}})do b.btn(8+(d-1)%2*236,e+G((d-1)/2)*62,228,56,D(o),function()g.land(d)end)end
b.btn(8,e+124,464,54,c('öZG^z sZÓE-10'),function()g.land(5)end)
end
return
end
local l=a6(a)local p={}if l.hill>0 then p[#p+1]=c('')end
if l.wood>0 then p[#p+1]=c('')end
if l.water>0 then p[#p+1]=c('')end
if l.river and a.m~='plane'then p[#p+1]=c('')end
if l.night then p[#p+1]=c('')end
if l.town and l.town~=g.here(a)then p[#p+1]=c(' ')..v.title(v.Cities()[l.town])end
if a.q then e=b.wrap(c('À: ')..ag.ahead(a.sky,a.i)..'.',e,410,21,2)end
if e<570 then e=b.wrap(c('öòu*')..(p[1]and table.concat(p,', ')or c('GY~+G'))..'.',e,410,21,1)+4 end
e=606
for d=1,3 do
local f=8+(d-1)*156
b.card(f,e,152,96,function()g.go(d)end)b.bold(f+4,e+8,D((a.m=='plane'and ci or cr)[d]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[d]>0 and c('UNéq')..a.wind[d]or a.wind[d]<0 and c('UNéÈ ')..-a.wind[d]or c(''))or E(1,I(g.minutes(a,d)))..c(' '),144,16,true)
b.text(f+4,e+66,c(' ')..g.risk(a,d)..'%',144,17,true)end
e=e+104
local n=a.q and 152 or 228
b.btn(8,e,n,56,c('úäVT'),g.halt)if bz then b.btn(a.q and 164 or 244,e,n,56,c('Ğ£'),function()y.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;aI(a,10);a.load=E(0,a.load-6);a.msg=c('÷MEÊ* Áé=FfÇ@FÃíM.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,e,n,56,g.here(a)and c('ØJìs$2')or c('Ğ—'),g.fill)end
if a.q then b.btn(320,e,152,56,c('ş '),g.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{'Ğ '},
{'şÅBàqEdèAùP^BwGåHöRuÁCTõ UqT.'},{'øAT+^UCÒNSCXHÚXA&òÁ:éÌõ LÈqYdFtdyÁ BàÛFÙ]ìWáUëTY[HûØü LTeUFUCBwGqÖÉ]XHûúäVTü OàÔDMDFtdèCÅIpJTFZrhÔGH÷ÈMÄ*OCB@BQSCàDN.'},
{'ÀQApÄKKGìBKZdFtTWRC+ÜÓHúLÕOC&AáAÑŠuÔLBÁ.'})y.reg('runs',{reset=function()g.cur,g.km,g.n,g.best,g.last,g.day,g.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=g.cur,km=g.km,n=g.n,b=g.best,r=g.rest}end,setExtra=function(f)g.cur,g.km,g.n,g.best,g.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0;local a=g.cur;if a and a.q and not a.plan then a.late=0;a.sky=nil;bA(a);a.i=1 end end,day_step=function()local a=g.cur;if a and a.at and(not P.current or P.current.cid~=a.h or P.current.leaveUntil and w()>P.current.leaveUntil)then g.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(an)if g.cur then an[#an+1]={c('Ğ :RNÌŞédè ')..v.title(v.Cities()[g.cur.h]),b.go('run')}elseif g.mode()and v.S(b.hero)==P.current.cid then if g.mode()~='call'then an[#an+1]={c('ö  '),b.go('run')}elseif w()>=(g.rest or 0)and#g.offers()>0 then an[#an+1]={c('örKtP'),b.go('run')}end end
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
l=l..c('úRrd[ßH')if m.three%5==0 then h.hasRec=true;l=l..c('øMOwYÄMR]ÇWhÕùõH')end
end
end
a.gain=l
b.log(c('Ğ '),D(F[a.k].name)..': '..({c('jÒÈ'),c('Á'),c(''),c('ÿ')})[af+1]..'.')end
local function c8(f,e,J,aa)for d=-J,J,2 do local n=G(aa(d));if n>0 then b.ink(f-n,e+d,n*2+1,2)end end end
local function al(cH)return function()y.tx(function()cH(m.cur);return true end)end end
m.finish,m.act=ab,al
local cq={{{''},{''},{'  ù'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'y×Je'},{'y×L ÈW'}},
{{' '},{''},{'MEPp'}},{{''},{''},{' Á'}},{{'Å TRô'},{'oRóJ'},{' '}},
}local aN={{{'À'},1,2,1,1,2,1},{{'öMOCÁê'},2,3,1,2,1,1},{{'Ğ'},1,3,1,2,3,1},{{'Ğù'},1,2,2,2,1,1},{{'ú'},1,2,3,1,1,2},{{'Ğœ'},3,1,1,3,1,3},{{'Ğ¯ '},1,1,3,3,1,3},{{'Ğ‘yVCNù'},3,1,1,1,1,1},{{'À'},1,1,1,1,1,1},{{'Ğ‘'},2,2,1,2,2,1},
}m.ILL=aN
F.dx={name={'ÀoÁ]yVd'}}function F.dx.new(a,U)a.ill,a.seen,a.max,a.who=q(#aN),{},U==1 and 4 or 3,q(900)local u,ak={a.ill},{[a.ill]=true}while#u<5 do local d=q(#aN);if not ak[d]then ak[d]=true;u[#u+1]=d end end
table.sort(u);a.o=u
end
local function cz(a)local e=72
for X,r in ipairs(a.o)do
local l=''for d=1,6 do local o=aN[r][d+1];if o>1 then l=l..(l~=''and', 'or'')..D(cq[d][o])end end
b.bold(16,e,D(aN[r][1]),448,20)e=b.wrap(l==''and c('Á DMVCtV')or l,e+26,444,21,3)+12
end
b.btn(8,622,464,60,c('ı '),al(function()a.book=nil end))end
local bK={{''},{''},{''},{''},{''},{'ù'}}F.scale={name={'Ğ›TDEEÇù'}}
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
function F.pipes.draw(a,e)local ay=F.pipes.lit(a)local l=G(O(420/a.w,440/a.h));local bG=G(240-l*a.w/2)b.text(16,e,c('Ú[GZ*')..a.n..c(' sàDN ÈSŞé')..a.need,448,18);e=e+32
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
local X,ad=F.pipes.lit(a)if ad then ab(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c('ÚÈ! Ğ“-Ãt+CÌBBTMBED=.'))end
end),'piece')end
end
F.lathe={name={'Ğ¢Y~UM'}}local ct={{{'Ğ¨'},{'Ğ '},{'Ğ¨'}},{{'Ğ‘yCVOù'},{'øù'},{'Ğ›'}},{{'úGÉ^Çù'},{'Ğ§î[^Çù'},{'Ğ¨Ñ„'}},{{'Ğ¢'},{'Ğ '},{'Ğ¨'}}}
local co={1,2,3,4,3,3,3,[19]=3,[21]=4}function F.lathe.new(a,U)a.over,a.size,a.n,a.max,a.a=26+q(22),40+q(50),0,9-U,b2()end
function F.lathe.draw(a,e)local i=P.current;local t=ct[co[i and i.craftId or 3]or 3]b.bold(16,e,c('ø ')..a.size..c(' Fôár')..a.size+a.over,448,22)
b.text(16,e+30,c('ÀGXtDM*')..a.max-a.n,448,18);e=e+66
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
if a.over==-1 then ab(1,c('øA@ÓU ZHşUMIÓF×rÓù.'))else ab(0,c('ØLGÓHşUMILÍ@B&DhqTwíN.'))end
elseif a.over==0 then ab(3,c('ãNéJNHĞœDN @@ NåF BBLM zqäå.'))elseif a.n>=a.max then ab(a.over<=2 and 2 or a.over<=6 and 1 or 0,c('Ğ˜DzhKPHúDMIÓO @ÓUG*')..a.over..'.')end
end))b.text(f+4,e+12,D(t[d]),144,16,true);b.bold(f+4,e+50,aA[d][2]==0 and'1'or E(1,aA[d][1]-aA[d][2])..'-'..aA[d][1]+aA[d][2],144,22,true)end
b.btn(8,e+106,464,58,c('÷ËTwÅ'),al(function()ab(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c('÷MHĞ›O @ÓUG*')..a.over..'.')end))
end
local a9={1,5,10,25,50,100,200}local bI={{'şArÖW'},{'ĞœMwrpÄW'},{'Ğœ'},{'÷ÙoFSÔ'},{'Ğ£ù'}}
F.till={name={'úNuIqT'}}local function cG(o)local d=0;for r=#a9,1,-1 do d=d+o//a9[r];o=o%a9[r]end;return d end
local function cR(o)return'$'..o//100 ..'.'..(o%100<10 and'0'or'')..o%100 end
function F.till.new(a,U)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aU=U==1 and q(38)*5 or q(380);a.q[d]={aU,aU<=100 and(q(2)==1 and 100 or 200)or aU<=200 and 200 or 500,q(#bI)}end end
m.BUYER=bI
function m.change(a,au,o)local s=a.q[a.i];local ao=s[2]-s[1]if au~=ao then a.bad=a.bad+1;a.note=c('ÀG^LåQP*TFYEE')..cR(ao)..'.'else a.more=a.more+o-cG(ao);a.note=c('ÀG^LåQPI+[h.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;ab(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c('úNuIJäÊH÷ÖìÕCLÈOÊ.')or c('÷SMBÅFGWFô]àV.'))end
end
local ck={{'Ğ‘ÿ'},{'ı'},{'Ğ‘'},{'Ğ£'},{'Ğ“'},{'ı'},{'À'},{'Ğ§'},{'ı'}}local bb={{'Ğ¢'},{'À'},{'Àù'},{'şÑ'},{'÷'},{'À'},{'Ğ‘'},{'÷Á'},{'ıù'}}
F.order={name={'öÁ  '}}function F.order.new(a,U)a.s,a.put={},{};local ak={};while#a.s<3+U do local d=q(9);if not ak[d]then ak[d]=true;a.s[#a.s+1]=d end end end
function F.order.draw(a,e)local i=P.current;local aO=not a.gig and i and i.craftId==23 and bb or ck
if not a.go then
e=b.wrap(aO==bb and c('ÀÁìLMH÷CåBÙ:')or c('úÑ„ùKÒM@ &XV]O:'),e,444,26)+12
for d,r in ipairs(a.s)do b.bold(60,e+(d-1)*46,d..'. '..D(aO[r]),380,26)end
b.btn(8,600,464,70,c('Ğ—<|>'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',al(function()a.go=1 end));return
end
b.text(16,e,c('Ğ§ÃEL VG]')..#a.put+1 ..'?',448,21);e=e+36
for d=1,#a.s do b.box(8+(d-1)*77,e,72,40);if a.put[d]then b.text(10+(d-1)*77,e+12,D(aO[a.put[d]]),68,14,true)end end
e=e+60
for r=1,9 do b.btn(8+(r-1)%3*156,e+G((r-1)/3)*92,152,84,D(aO[r]),al(function()a.put[#a.put+1]=r
if#a.put==#a.s then
local ad=0;for d=1,#a.s do if a.s[d]==a.put[d]then ad=ad+1 end end
local bs=#a.s-ad
ab(bs==0 and 3 or bs<=2 and 1 or 0,bs==0 and c('÷ÈEtÈ[HıZ-ÃAU]Dy]pÊM K+[D.')or aO==bb and c('÷eATMIJCYWDeHĞ—M Ç@FÃÑÃÄåD[.')or c('Ğœqí=BÄPHúÛÑŠP BLÆ@ ÖÑŠ=O.'))
end
end))end
end
local bd={{'À'},{'÷'},{'Ğ¨Ñ„Á'},{'Ğ¨'}}F.truth={name={'ÚTpO'}}local function bB(a,aB)local o=0;for d=1,4 do local l=a.s[d];local C;if l[1]==1 then C=aB==l[2]elseif l[1]==2 then C=aB~=l[2]else C=aB==l[2]or aB==l[3]end;if C then o=o+1 end end;return o end
m.truths=bB
function F.truth.new(a,U)for X=1,400 do
a.s={}for d=1,4 do local t=q(U==1 and 2 or 3);local p=q(4);local H=p%4+1;if t==2 and q(2)==1 then p=d end;a.s[d]={t,p,H}end
a.n=q(2)==1 and 1 or U==1 and 3 or q(3)local bp,aB=0,0
for B=1,4 do if bB(a,B)==a.n then bp=bp+1;aB=B end end
if bp==1 then a.who=aB;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for B=1,4 do if bB(a,B)==2 then a.who=B end end end
a.lives=2;a.loot=q(4)end
local cj={{''},{' '},{'LèD^U'},{'ËJÒ'}}
function F.truth.draw(a,e)e=b.wrap(c('ÀGM uU*')..D(cj[a.loot])..c('HÀJqTM*')..a.n..c('  4.'),e,444,26,3)+14
for d=1,4 do
local l=a.s[d]b.card(8,e,464,92,al(function()if d==a.who then ab(a.lives==2 and 3 or 2,c('öÁ ñÈHöVQR+Ì BÆ@FCfBJ.'))
else a.lives=a.lives-1;if a.lives==0 then ab(0,c('øVÉ^ÖÎëYôÕFAVQ^íÁR]ùU.'))else b.err=c('øCXSŞHúDMëXÛiU.')end end
end))b.bold(20,e+12,D(bd[d]),430,20)local p,H=D(bd[l[2]]),D(bd[l[3]])b.text(20,e+48,l[1]==1 and c('ûö: ')..b.lower(p)..c('Â»')or l[1]==2 and(l[2]==d and c('ûĞ­Ãjü')or c('ûĞ¢×jVQ*')..b.lower(p)..c('Â»'))or c('ûĞ˜ ')..b.lower(p)..c(',  ')..b.lower(H)..c('Â»'),440,19)
e=e+100
end
b.text(16,e+4,c('øSC&ZdFÃVQ.'),448,18,true)end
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
if cB+cC~=1 then b.err=c('Ğ¢yE&ñuõõ Uå.');return end
a.p[#a.p+1]=r
if#a.p==a.all then ab(a.back<=1 and 3 or a.back<=8 and 2 or 1,cF and c('ÀyCKGVFTwíÁVHĞ“JBíBÆïæBXÖ@.')or c('ıeM ÖÁFBBXV^ÖBe.'))end
end
F.seek={name={'À'}}function F.seek.new(a,U)a.w=5+(U>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=q(a.w),q(a.w),{},6-G(U/3),0 end
function m.dig(a,p,H)local z=ap(p-a.x)+ap(H-a.y);a.t[p*10+H]=z;a.n=a.n+1;a.left=a.left-1
if z==0 then ab(a.n<=3 and 3 or a.left>=1 and 2 or 1,c('öKVHĞ›MEByMFTRôÕ.'))elseif a.left<=0 then ab(0,c('öNHĞ˜ËYEEÙFCfÖuM.'))end
end
function m.gig(d,B)if m.cur and not m.cur.stars then b.err=c('÷YMApWSCYQ.');b.screen='hands';return false end
local a={k=d,gig=B,day=w(),z=3}m.cur=a;F[d].new(a,B.lv or 1);b.screen='hands'return true
end
function m.start(d)
local i=P.current
d=d or m.pick(i)if not d or m.cur and not m.cur.stars then return false end
local a={k=d,z=3}m.cur=a;F[d].new(a,b2());m.last=w();m.next=w()+14+q(14)b.screen='hands'return true
end
function m.ready()local i=P.current;return i and m.kind(i)and v.S(b.hero)==i.cid and w()-m.last>=7 end
function m.take()if m.cur and not m.cur.stars then b.screen='hands';return true end
if not m.ready()then b.err=c('Ğ¢zVCÎEÕõKJé=ÎõH÷uõÿCNÜ =*')..E(1,7-(w()-m.last))..'.';return false end
if b.person.energy<20 then b.err=c('Ğ BjõŞ*Ì×20 XGD.');return false end
return y.tx(function()b.person.energy=b.person.energy-8;return m.start()end)end
local function aF()local a=m.cur
if not a then b.screen=v.S(b.hero)and'place'or'map';return end
local B=F[a.k]b.header(D(B.name),a.gig and b.Gigs.title(a)or P.current and P.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c('öfiD@')or nil)local e=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,c('ş'),function()local b0=a.gig;m.cur=nil;if b0 then b.Gigs.leave(b0)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif m.back=='week'then m.back=nil;L.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c('À')or c('ø'),al(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.gig.hard and not a.was then b.btn(8,624,464,54,c('÷ÎËTRôFÜ İ'),al(function()ab(1,c('÷ÎMBÜ ÍTF×ÎMH÷&LïÕU.'))end))end
return
end
if a.book then return cz(a)end
B.draw(a,72)if m.cur==a and not a.stars then b.Rules.mark(a.k,(B.at or{438,64})[1],(B.at or{438,64})[2],al(function()a.seenHow=nil end))end
end
m.drawing=aF
L.add({hand_call={t={'Ğ¢zVCÎ'},x={'{n}','{n}'},
o={{{'ößëÏ'},function(X,p)m.start(p.k);m.back='week';return c('öfp@BzTe.')end,{'',''}},{{'Ğ£Dæzd'},{stress=-3},{'şzd^J@ŞHĞ¢òIJTeÔÖ ÑZ]AÖ+FT^J rVÒBLGVD.'}}}}})
local aK={tune={'Ğ§NÜ árJFAVf+ä@BZEZHĞœİ.'},quiz={'Ğ¨ÅNEdD^îKtïFBqT+ç[Á ÈFCU.'},seek={'Ğ£áîwyFhIWGêHĞ˜ËYErÏ.'},
cut={'ÀoÜByVdHĞ¥z XFBÑÃÒ.'},dx={'Ğ‘yV^KtWo+CZG^áFBOÃjLOàUFÃrO.'},scale={'Ğ ùKÈÉFTItiFyV^Á.'},
pipes={'Ğ“-ÃJİFL+AÜ UABXH÷AÅF×&=^î áO.'},lathe={'øğ&X&UMF×ZYHØdZìZCXY.'},till={'ı pyPFANuIU.'},
ledger={'øADyCBÓäFBtT+]Z-ÃjÙHúËYEEóJ.'},order={'Ğ§rFCd[KJFpÄË=WÕ.'},truth={'Ğ§UïEd[KJVFBCiKÅÉBÊp.'},field={'øEÖBÁ EVfBjÎËÓO d.'}}
local bV={tune={'ÀXR]V]YDeõKqPXõHÚBïV.'},quiz={'ş[C Z^JBLOÄHörK&eFJQ.'},seek={'öqYXqLä@BL DÈHöAÑ„@~Ù]PóFó]hÙÉ^VN.'},
cut={'Ğ§PwrGDõ îKL VHöfçpMHúÛíÁrİqBJFLTQ.'},dx={'Ğ‘^yV^MRr&ÓùCBBô pM EBî.'},scale={'÷ÙzTFWZG^LÏR LGFòIK]ñuåFWABÇQ.'},
pipes={'Ğ–@ùf+àFCfLOBUFYMBe]=]JHúÛjTU.'},lathe={'öRÿIíÜBÖJVHøCÈM*ÆŞKZzõ Ùåõ F~Y.'},till={'şArÖW^YAeFZfTQ*ñÈIEùhÙFB&òÍSMAe.'},
ledger={'Ğ ~ÄMAqB~BjYÊHĞ  ÖÎëBLMR]zå.'},order={'Ğ“DBE L òÍTeõKZKNH÷ T]JRéÁRCGî.'},truth={'Ğ¢iFWçfJMFíM iİåHûĞ“õH÷ü.'},field={'øAeqJiqíMBiUI ñu=çJYH÷ZByáFLZ]LÆ@BerLTËÿÁ J.'}}
L.add({hand_thanks={t={'öRLOÓ'},x={'{n}','{n}'},o={{{'ÚUIÅ'},{mood=12,stress=-10,fame=2},{'Ğ§  .'}},{{'ÚÆæpyæÈEYMD'},{trust=4,rec=1},{'÷ÈEpy@HşÓVF& Óä.'}}}},
hand_claim={t={'Ğ–'},x={'øMOwÊÁK&Dy ÄÏHö Á]EeqJiFrLGVDBBñ.'},o={{{'ÀNuPËA[^Á'},{cash=-8,energy=-15,trust=3,skl=2},{'ÀNuPMHöZzõ MÖqZKCPwYÄM &LX.'}},
{{'úÑŠOFÃÙweU'},{stress=8,fine=10},{'øMOwñÊ@ŞFÃeUFBNM AÑZ.'}}}}})m.CALL,m.THANKS=aK,bV
local function bF(h)
for d=#m.log,1,-1 do local K=m.log[d]if w()>=K.d and h.alive and not b.noEvents and not L.q[1]and(K.s==3 or P.current)then table.remove(m.log,d);L.push(K.s==3 and'hand_thanks'or'hand_claim',{n=D(bV[K.k])});break end
end
local i=P.current
if not(m.cur and m.cur.gig)and(not i or m.cur and w()-m.last>13)then m.cur=nil end
if not h.alive or b.noEvents or not i or w()<m.next or L.q[1]or not m.ready()or(i.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or m.cur then return end
local d=m.pick(i)if d and L.push('hand_call',{k=d,n=D(aK[d])})then m.next=w()+28+q(21)end
end
y.reg('hands',{reset=function()m.cur,m.next,m.last,m.n,m.three,m.back,m.log,m.kept=nil,10,-9,0,0,nil,{},nil end,week_end=bF,extra=function()return{c=m.cur,n=m.next,l=m.last,k=m.n,t=m.three,g=m.log,kp=m.kept}end,setExtra=function(f)m.kept=f.kp;m.cur,m.next,m.last,m.n,m.three,m.log=f.c,f.n or w()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{};local a=m.cur;if a and not a.stars and a.z~=3 and F[a.k]then local B=a.gig;m.cur={k=a.k,gig=B,day=a.day or w(),z=3};F[a.k].new(m.cur,B and B.lv or 1)end end,
deal_cards=function(an)if m.cur and not m.cur.stars then an[#an+1]={c('ØWS*')..D(F[m.cur.k].name),b.go('hands')}elseif m.ready()then an[#an+1]={c('ößIzVCÎE&Ji'),m.take}end end,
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
jail=function(f)return Y.trait(f.p,'record')end,elder=function(f)return Y.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local bL={{{'û{h}? ø. ö  {c}  ù õ ,  õ ü.'},'new'},
{{'ûöfEÎq@BÙ? Ğ•BÙFÃSÍFî~qYrZEzõŞü.'},'new'},{{'ıeUF×zqLÕÁKjJ*YMAÒJU.'},'new'},
{{'ûøCÅÉFEiTRVHøBÕ×fÆÏÓü.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜MBàÔzW^BIjeÔÆq.'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúßI! Ğ¢EÅI~{J|JÕ}HÀGDEÙRMü.'},'warm'},
{{'ûşÖİ^hHĞ•ÓFW=VFOÃj+TÔÖJVü.'}},{{'ûöÇRHĞœÌZ^JC~{|Ê} {pß|pÙ}FÌZ^LCü.'}},
{{'ûÀoeÍHĞ­ZKD LBjTáUŞü.'}},{{'ûĞ—JDFJDHıw? Ğ¢yEWGWFqh~Öuü.'}},{{'ûØİeCïFES! şGAÉC=CY*YõKôCùhü.'},'cold'},
{{'ûĞ–WHĞ¢hI&ÈÿBpßArÅBJü.'},'hot'},{{'ûã×ÒHĞ“è ÿÁ S[UŞFÃSü.'},'morning'},{{'ûöN +İHşhI ÓÉFÕeCçjÆËÎü.'},'evening'},
{{'ûöfuÉHĞ›SÍFSÍFBD LZ]ÆzFjÖÍü.'},'ill'},{{'ûøAerÓùAUHıAfM? öNAjSUŞü.'},'tired'},
{{'ûĞ“LÛÑ LMMHĞœjDË@BÙwñÁ?ü'},'mayor'},{{'ûúFYMD[! öBõBd[ßFÃfXSCBÁ SUHørLSM?ü'},'boss'},
{{'ûøCÒErJZ? öUHĞ“è jÜ êFåAPìäSü.'},'idle'},{{'û÷&W@FARÁ ÿÁ HöÏFÑÃBÅIzü.'},'colleague'},
{{'ûıwM? ĞœBtÑZRJDCÑŠPBÈHøódFÒGBDü.'},'kids'},{{'û÷= ÁKU^hH÷WELÁKÖJVü.'},'winter'},
{{'ûöÍYHĞ˜-L =AÒBCÈQfB-ÃMü.'},'spring'},}local bS={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥G^DzhKîKLÈfàDJHöZzõ LÈqÿKõ ü.'},nil,2},{{'ûøMOwTM*"÷Î^Tw~ô"HĞ¯ {ÎM|ÎM}HĞ¢òIÛÔTw~õü.'}},
{{'ûö ÎCÊVCjSH÷KqYrZEÖuü.'},nil,2},{{'ûãiAj[FÑÃïVHöywiIVAiUü.'}},
{{'û÷,   ("{p}")  õ. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ WhÕùRÍKyC ÈÏHÀGïV*~{M|M}  &Íü.'},'idle'},
{{'ûĞ‘Ü JifPCôçG:RCFAfÆDEXUü.'},'idle'},{{'ûĞ¢foqjdOHĞ£ä^PwÎÔJiqAJp*ÈEBpV[ü.'},'boss'},
{{'ûĞœDN Y ßIXKEÁÙHĞ—YSFwßOùCZ-ÃÇü.'},'colleague'},{{'ûö ñu=^hCLL@FÃhCDMHÀÖuSPIÌ îü.'},'colleague'},
{{'ûö orNQëAÅFTwALzhHĞ¢ÁKôFÕõKîÿC&XV^Vü.'},'crisis'},{{'û÷árpTtDyWFÃiTËíßVHĞ–MFÑÃ=Y+dü.'},'boom'},
{{'ûĞ£SÍFLìQßHÚZ]Së+GFAQKÁ J×ZFÃUü.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   õ ü.'},'young'},
{{'ûĞ¢oùËÔtÎHĞ BLKÁFdÈAğCZEÊV*Cêü.'},'old'},{{'ÚTeÔÏyIBJTeÔÁ JÑ„õ.'},nil,3},
{{'ûşPõHÀyáUŞHĞ§ÃKJTQü.'},nil,4},},town={{{'ûĞœÑ {m} ÖÿÔÏDæÓùHĞ£ÓùfKğCÓ[FÜ Yü.'}},
{{'û{c} dè =y*ÁI&İF&[MCPõK+Gü.'},'small'},{{'ûö y]dèCCQHĞ¯ XYf{LÁ|LÊ} uhVFh~íBAßOü.'},'large'},
{{'ûØX KtÅHÀUBÖÎÄIBòB&ôü.'},'plant'},{{'ûĞ£ YRÁ Å*WÊF~BLFÃe=ü.'}},
{{'ûĞ›ìqÈÿBÖeÔÅV:Rô XYW[ü.'}},{{'ûãCKEyZHĞ¢òIÓùAĞ‘yiYHãSCMùü.'},'old'},
{{'ûö JCVe~ïH÷ÙJ~oPFBEVFÃÒXK=+[Éü.'},nil,6},{{'ûĞ•BiSCLßI{c}FLîCGéNuBAHĞ¢yEjLü.'}},
{{'ûĞ“ {w}? Ğ‘ . ı ,  , õ ü.'}},{{'ûö ÊT T^Íù zd^í[HĞ¥GCJJõKwÍZqÄFDMVCKr+îD[ü.'}},
{{'û÷áRÁ +GUHşCÍQÉCñUfDMBÓ=ü.'},'crisis'},{{'ûĞ“è JDÁHöNA{p@Ş|p@} E+GC+Ï^B{d@Ş|d@}ü.'},'boom'},
{{'ûøCtÖqdLqÑzF×Ñ„YIqÏç+AUKZE[ü.'},'mayor'},{{'ûĞ›U]KGHĞ—Ï^ZCGF×ÑÃYEUü.'},'summer'},
{{'ûÀEhBqYrC+G*JÙ~BÙFEWZGRCÜKtÖXü.'},'autumn'},{{'ûøóçdèHĞ¢üHĞ­ÃAÓY~Ç.'},nil,4},
{{'Ğ ÄÔ&MÑ„UCÊÛdGÕFBLÈ&+Ït&Á]"[KK@AÏ~ÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£ ÑA{m} Ve~HøATêChFJËPWFLÑZqJeõKôü.'}},
{{'ûĞTIBÈOwjJdeoeõH÷  L qXVçGfdêFAqzdçBü.'}},{{'û{o}     {w}. Ğ¢. Ğ›õ  ,  ü.'}},
{{'û÷ZGRÎ íOHú×LÆ@EpåSHĞ¢òILßFÁ ÑÃíOü.'}},{{'ûĞ£SPOùABÆMAGH÷uBêÌÄIfBJFÍBfMü.'}},
{{'ûĞ¯ Uh jõõHÚÑZqCXÛJ BOQPVü.'},nil,6},{{'ûÚMÛYÔÁF×ySHĞ¯ {Yõ|Yõ} hFQEÎõü.'},nil,3},
{{'ûĞ“[ßFfBhHĞ¯ {TM|TM}FÃJHøCÊXSü.'},'rich'},{{'ûÀEerXKFÃÎHĞ¯ iU{@|@}*ÃÎFZKYÎëBXSü.'},'jail'},
{{'û÷WEßIÒİHıQR×ED]iT]B=pV^õBwUü.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   õü.'},'small'},
{{'ûøApXC=+äá*AuAJêHĞ—QEqÇZAòIPÁÉ^pü.'},'plant'},},complain={{{'ûÚOàõHĞœjRBpiHøUFL+SF[B~i~fYõü.'}},
{{'÷UFjòeHÀX W=ù yALXÔe].'},nil,4},{{'ûĞ­ÃOódHöKtLpÆÈ]XqEğFAfBZAÖuMü.'},'old'},
{{'ûşNSÍHĞ¥ğCL=ÎOìÿÁ OóçjíMFA ğCWEòSü.'}},{{'ûĞ—YUFÃLÏU? öQëBOWqOóçj+TËBü.'},'tired'},
{{'ûşhBíHúBõKFÃÜ O jÊÔBLîGOü.'},'poor'},{{'ûöKòIfÅÉHÀoÜCqYrMßF[BMõŞü.'}},
{{'öfMMÄIeùËÌHÚZ]eùËÌKMMÄIeHø.'},nil,3},{{'û÷Ù=KóHøCJFAqÎFWApIÆïSü.'}},
{{'ûĞ›SëY+FAjJTQHãTËUFWALJSÍü.'},'ill'},},praise={{{'ûşAÌRüFA{|} LJÔ[GO.'}},
{{'ûÀJÕ? ÚZSCBÏÁ]YMOü.'}},{{'û÷HĞœjÙWçjd[@Br LFTw~{ÒM|ÒM}  Ü oTü.'}},
{{'ıJ=UFGÔÈåFLOàUFGÔVe.'}},{{'ûöfÑÃô]d[SC@B~ôX~òÒ{|}?ü øEVFÃíßV.'}},
{{'ûĞ BTwzêüHøELTeÔ ğCrÖ îG.'},nil,2},{{'ûøW=ù-ÃPwrÊp!ü'},nil,5},{{'ûĞ¯ {pLõ|pLõ}HĞ£ h~Ùê ÈtwÅF&qQUü.'}},
},}local a8={work={{'ûşeCjEJiHĞ¯ K=Á ZEÃ{iŞ|iÊ}ü.'},{'Ğ—eÔÙwpJSPVFÃeUCÖ.'}},town={{'ûĞ“è TwdèHöffÿÁ ELXqÆ@ü.'},{'ûĞ§ÃKÖğQ? ú×ÅFiSü.'}},
gossip={{'ûĞ¯ Eõ AV^jd[õHĞ˜R]jñUõ*&GTü.'},{'÷ioKÙFÃÒRLYUCGVCÎ.'}},
complain={{'ûúFjY+HĞ¯ õA{íÁ|íÊ}RÍPSŞFAj&LBEeqYDGOõü.'},{'ûöCÙwüHãd[ pİŞFTwÊì&Öu.'}},
praise={{'ûĞ§Ãe]ÌV?ü ÚMAÎMAZEğ.'},{'ÀoÿoeUŞ*ûöRNAÃCÏCd[@BÈü.'}},life={{'ûã×e]ÙWCQHĞ˜ LV*jLJü.'},{'ûĞ X@{Ş|}FJiõHÀXGVDB~[ü.'}},
}local bM={{'öfJTMBEğTFWZİ^O áfBDMërÓORÇ=.'},{'öfJTMFTwÈILMAt &åNABÒJAÁ.'},
{'öfÖJ@BÑJFWZİ^iİeÔÏD VOùB~V.'},{'öfJTMBEİTFqWZGçİAGADÇFóRJBñu.'},
{'öfJTMFTRJ ÆÄM yVqLWFALW^TMëpß.'},{'öfJTMBEÈOTFWZİ^ÑWV@ &TéÓT.'},
{'öfJTMFTwA +d[@ÄIEùhCBÖADMÄI+[É.'},{'öfJTMBEîGFWZİ^J Ê ÙwFÃçÒ=BÅCEDÈ.'},
{'öfJTMFTwV[J=ù iM ÅIÏezH÷Ïe  äCEeOõ.'},{'öfJTMBEMJFWZİ^SM ù BwqYÁ =+ä.'},
{'öfJTMBELVdFWZİ^@ WDõ]&ÒGDFBÓhKÒGrjÕ.'},{'öfJTMFTwLÜ LM &BBíÁ Z×EJÄOõ.'},
}local bN={{'÷ÁëEÁ BÆKLZæ~ñu.'},{'Ğ¥ÔÙFÃ&åjÕÔİT.'},{'ûØ! Ğ“CTJÕ? øRiFp{|}Hşe^ÿÁ Jü.'},{'Ğ¥TUHúKÙWçPìÑÃeù.'},{'÷ÁëNÜ ÌFQEô]P.'},
}local bT={{'Ğ¢YH÷VFTwqñu^êK.'},{'ûĞ LZ?ü ÚZ]jÈHĞ­ÃB W=ù.'},{'ûĞ—YõHĞœjÑÃu JTMHúÛZCjPü.'},{'öÓEUëLÈV^Óù.'},{'ûĞ£ h~Ùw~NüHøPEÒÈ.'},
}local bO={{{'û{Ğ X@Ş|Ğ X@} ~FA=HşMC =^Bj{M|M}FBOódFzd Å*q&dü.'},
{'ûĞ¯   {w}. {À|À}  õ,   ü.'},{'ûørqQNBEôGHĞœh~MBU]=FLìjÕõü.'},
{'ûúù iPFZf~{DM|DM} TZHĞ£ ñu^BzCÊÉü.'}},{{'ûö yXDB{NM|NM} dHĞ£UPBôFGCXVdHĞ¢iFÏFZC+Ïuü.'},{'û{÷ÖJõ|÷ÖJõ} dùHøCÍ*qh~ÅIJTü.'},
{'ûÀE[Çh]q&ÇåHĞ Ah~YÔBjÇ[SŞü.'},{'û{Úõ|Úõ}éÇHö Lu=]FEÆCò[dü.'}},
{{'ûúYf{Ï|ÏÊ} ËAÏÇHĞ‘@ÔtTà=FóXézHĞ˜ LÁ +HşE L jYõF{z|z} ~@B{É|Y}ü.'},
{'ûĞ‘ qh~zFXy@ = BÆMHş= jMWHĞ–MWFÃÛàUFÃMWü.'},{'ûúÛX fPBXqÇH÷  L ~{eõ|eõ} ÇF×Mü.'},
{'ûĞ¯ {dP|dP}F{ZÌ|ZÌÊ} BXÛJ {ÒDM|ÒDM} &ÖJOH÷ÖJOCDJ=ü.'}},{{'ûĞ•DI{P|P}FWZGq~E L qÄàHøCiJõHÚNwDM Gü.'},{'ûĞ‘JKjJdeoeÔEV^ßIUHĞ˜-AÅOùHĞ›ÅOùAÕ×OÊü.'},
{'û{Ğ‘õ|Ğ‘õ} ~XVd*ÃÁ ğCÈFA~{ÆM|ÆM}ü.'},{'ûöJ TM NŞHĞ¯ {N|N}*w=qyCjü.'}},
{{'ûĞ¥qHøyFZfÈBMBBOÃjSMü.'},{'û{úÊeõ|úÊeõ} &+]RXHøWhE&İùHÚqLì&İùü.'},
{'ûĞ•BÃEV^SŞFWA[Á? úFJÕFğCJM Eü.'},{'û÷TqTwz*~{áDÓ|áDÓe}HĞ¢yEFAÃÊßü.'}},
}local cs={0,18,32,46,60}local aC={{{'û÷TSCÅV*hB@BLW?ü'},{{{'şhHÚW^~ZAåõ'},3,{'ûÚW^jÆÕõHĞ—QEÕõKLZVü.'},nil,'56','1'},{{'À'},4,{'ûĞ˜ ~Ùw{M|M}HÚZ]ÆAİü.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? Ğœh~Ö×jJeõüHĞ˜ JTeÔEóJ.'},nil,'3'}}},
{{'û{o} Á   õ:  . ÷?ü'},{{{'÷ÊÍFBjLu'},4,{'Ğ§NÜ =Îõ CBKtíHö]òuõKù.'},{satiety=4,mood=3},'15'},{{'÷YMALSCW'},5,{'÷SUHĞ‘u=UHĞ‘ÊXS.'},{craft={11,1}},'24'},{{'÷ ÁJBjeÍ'},1,{'ûĞ“zD×fÁHøFÏUFBVü.'},nil,'4','15'}}},
{{'ûú+SC? öNÌFWAWSë+HĞ˜BWAWSëü.'},{{{'Ğ‘'},7,{'Ğ—KïÌëNÜ BFFó].'},nil,'12'},{{'şeCÆ['},6,{'ÀGÏBÖFQE+d[@.'},{energy=-4,mood=5},'35'},{{'ĞœjÏqÌh'},-2,{'û÷JuÓ[üHĞ£XKL +IJEBrWG.'},nil,'4'}}},
{{'ûıwL-eF{m} ÅÉ^Ñ?ü'},{{{'Ğ§ÅÉFYWEõÔL[U'},5,{'÷ÁëBeUŞ.'},nil,'56'},{{'özUFTRô'},2,{'ûĞ¢! ÷hfqYrZêFABZDü.'},{stress=2},'3','4'},{{'Ğ¯ ELSCjd[õ'},2,{'ûĞ£VH÷åVF×Vü.'},nil,'24'}}},
{{'ûĞ£ h~ÓO^@ÔtQHÀÍAzDYF×Ñ„ÔGü.'},{{{'Ğ˜!'},7,{'ÀÊMBÖ:RfY ÍF{|Y} Y ùY.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ éÑ„ÔBJq+Ï'},5,{'Ğ¢wBÎMHĞ¤M YÔÑ„Uù.'},{satiety=12,mood=5},'35'},{{'ø õõ '},0,{'ûĞ˜ RFÏFZü.'}}}},
{{'û÷ÛÔGæWqBLBtùHĞ§ÃqTQ?ü'},{{{'ÀDI+SŞFù OåAjhUŞ'},6,{'Ğ§NÜ Íù ÛÇÔpÕBFBÍI+]YÔG.'},nil,'14'},{{'ÀDILÆUFzB='},4,{'{ú|úY} peUŞ*ûöKBiù Ï^Ùwd[@HÀJÕFÛMŞü.'},nil,'2'},{{'øCÏÁ Î'},-3,{'ûöNVHĞ¯ BJM{|} jEÎü.'}}}},
{{'ûĞ¯ KDB{YÄM|YÄM}HĞ§UCDGêHÀGÅ?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„AAXYF×Äh.'},{mood=4},'1345'},{{'Ğ›CÕCLSQF~Êp'},4,{'ÚNwrD*OóçjJÖJF×J[.'},nil,'4'},{{'Ğ¢yEjD'},-4,{'Ğ›îwÊeUŞRUïEBÄópÔYôÕ.'},nil,'2','15'}}},
{{'ûÀiN{|} WPÁHöfjYX@? ıo=ÒFrWü.'},{{{'ÚÏILÄQ'},8,{'ıPÁwMéOùHÚóFjÖğÕUŞ.'},{energy=-6},'126'},{{'şË$2 &'},8,{'Ğ‘NÁFJ=ÔBpÄeÔ+ &D=.'},{cash=-2},'1'},{{'øCYX@'},1,{'û÷ WFd[õHĞœUFÛ]Áü.'}}}},
{{'ûöKTSFpóRRÁ ÑÃÎU? öäÁFSFSUü.'},{{{'Ğ¥FZfZ-ÃDM'},6,{'şyçySHûĞ¥G^iUHĞ¯ {J|J}ü.'},{mood=3},'124'},{{'À'},4,{'ûöi! Ğ˜ NùCÙwü.'},nil,'26'},{{'÷]VAàõ'},5,{'şMCàUCÅHĞ›CjDMF×DMEÍP.'},{stress=-6},'35'}}},
{{'ûÚÏUC+=DBTÑ„? úÛMhêHøAZG]ÑÙCä=Kyü.'},{{{'øÁ'},9,{'Ğ¨TÑ„ +=ÓHĞ›ÅOùALDJMAÏJV.'},{energy=-14,mood=3},'25'},{{'øÁ]zìA$3'},6,{'Ğ“zwL TÑ„ XV^zW^BLiP &erÖ.'},{cash=-3},'6'},{{'÷&yS'},-2,{'ûĞ£ TÑ„AZüHøÍÁKX{|}.'}}}},
{{'ûÀJÕFÃfÿUCQõ =Å? Ğ˜BOHĞ“è LSü.'},{{{'Ğ˜ÿ õ '},5,{'ØAÖ ÑZ]YÔëÓùHĞ¢BBğCÖÎÄ.'},{mood=2},'16'},{{'ĞœjBÙwG'},4,{'ûöCÙwd[ßHĞ LZ]LåõKZzõ áåü.'},nil,'4'},{{'Ğ­ÃfuÊU?'},3,{'ıUFÁŞFVATU.'},{mood=5},'35','4'}},'alone'},
{{'ûöRuIYMOHÚÁ]ÉCñÅ?ü'},{{{'øCÆÕõ'},6,{'ûØLOüHĞ˜ JApLYU.'},nil,'124'},{{'÷ÆrMhêFNq~ô'},5,{'÷ÁŞFBL-ÓùfòILZU.'},{mood=3},'356'},{{'öfEpQ? Úd[o'},7,{'ãd[RP ÎÉHöfMFCqõ^Á.'},{stress=3},'26'}},'boss'},
{{'ûĞ•BRfDMBÑGFróçfYM?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢×qYFÑÃÒRNVHĞ“yrÏ^Åü.'},{fame=1},'126'},{{'÷ ô*L fpQ'},4,{'ûĞ¥iIZ-ÃÅV!ü'},{mood=3},'35'},{{'ø  '},3,{'ûöKÙêCBÌÉHĞ–MFOWAjñÊõŞü.'},nil,'4'}}},
{{'ûöJBPKGæåSF&PKGæJóHıçQ?ü'},{{{'ö'},4,{'ûĞ¯ {Ş|Ê}FÃfÙwTUüHĞ“KG.'},{craft={12,1}},'2'},{{'Ğ–h*&Ó'},5,{'ûĞ˜ GóüFñÊUë{|Y}.'},nil,'135'},{{'úFENu'},4,{'ÀEÁÉ]+GFE=ÁÉ]ôH÷Dà.'},nil,'6'}}},
{{'û÷Jéê? øANÍHĞ˜NÍ*L+ÊJü.'},{{{'Ğ˜ Á'},3,{'À~AáHúCîGfÖÑŠ@Bô~LuSP.'},{mood=5,energy=-3},'246'},{{'À'},6,{'ÀÖuAÙwGFÃe]MeõKáõ.'},{satiety=5},'135'},{{'Ğ¯épÉCjJõ'},1,{'ûĞ¨ê? ĞpÉ?ü úõëÕCê.'}}}},
{{'ûĞ“[ßFÔyXY~àHöfGApÓ?ü'},{{{'ØFÏqLÎSŞ'},8,{'öóG]RrhCGtByCz.'},{cash=-2},'12'},{{'Ğ[IjpÁÌ'},2,{'ûĞ[IÇÔğCNÁüHşÁKALY.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀoSCiAÓÏü.'}}},'autumn'},
{{'ûĞ¯ {Ç@|Ç@} [SŞHØJHĞ˜BYËQHĞ§ÃDJ=?ü'},{{{'øC[ÍIÜ p'},5,{'÷SÔpHØrioKtiUHĞ hEQ.'},nil,'24'},{{'Ğ£[ÍFIXY'},4,{'Ğ§NÜ =Îõ {|Y} &Z]CÅF×rdR+.'},nil,'15'},{{'Ğ‘ËÅ?'},7,{'şÖMBETOHúJ×Ó.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£ÕFWEjUü.'},{{{'Ğ£æÍß'},6,{'ûöfğÉ^ùHØXSCáÿü.'},nil,'1356'},{{'÷TËTwÅ'},2,{'ûĞ£MüHĞ¢JAtWQCÕÔ&J.'},nil,'24'},{{'Ğ¯éÑZ]jJJõ'},3,{'ûĞ£É^iUHöFYSFhQü.'}}}},
{{'ûĞ§ÃRfB dÿç+à?ü'},{{{'Ğ›õFLZ]+åh'},5,{'ûÀJ@VHĞ¯ f{|Ê}RhCBõ I{MP|MP}ü.'},nil,'126'},{{'ú'},5,{'şàÔÍINHÀGÿUëp[.'},{mood=2},'45'},{{'ş'},2,{'ûĞRKBÅÉ^Pü.'},nil,'6','1'}}},
{{'ûöfjNAíOÄHöfÆÕMBjÏçCWÙü.'},{{{'Ğ˜ Á?'},5,{'ûşGdHĞ¯ {ZdMŞ|ZdM} EABj{ÒMŞ|ÒM}ü.'},{mood=4},'356'},{{'À'},4,{'ûøódHıKDMë+[hü.'},nil,'14'},{{'÷  '},3,{'ûı ?ü'},nil,'2'}}},
{{'ûĞ¯ M{|}Fe]PWHöSCq+ÊGFiÕSCWÕ-Oü.'},{{{'ößIBLÊXS'},2,{'ûĞ¢yEàCÏ^jd[Sü.'},{cash=3,mood=2}},{{'ú'},6,{'ûĞ“HĞ¢AiILüHĞ˜ äKÙPå.'},{satiety=25},'24'},{{'úõ'},7,{'öfòWyBGeHşyÊfÅÉ.'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûşUBJeõFiåANëhHĞ§Ãf[]d[S?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ ZHúBjïß*AJiUFA= Uü.'},nil,'2'},{{'Ğ˜ '},5,{'û{Ø|Ø}HĞ¢NOCqh~ÅFÆùhZtUü.'},nil,'14'},{{'úKuBĞœGp'},5,{'ûĞ MBKWd?ü'},{mood=4},'35'}},'kids'},
}local bP={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}k.LIKE=bP
local cu={{'work',{'ú '}},{'town',{'ú '}},{'life',{'ãÆæEO'}},{'joke',{'À'}},
{'gossip',{'Ğ§Ãd[Kõ?'}},{'complain',{'ÚMQŞ'}},{'advice',{'÷ÆæñU'}},{'praise',{'÷TËíßV'}}}local cm={{'  '},{'TwÖV'},{'Á'},{'  '}}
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
if a5(j.slot,w(),2)==1 then aE.record(n.id,'jobs',c(' $')..ar..c('é=Îõ'),j.name,false)end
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
if h.energy<4 then b.err=c('öfÓW]DMB~Jd[G.');return false end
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
elseif o>=5 then k.line=c('öfğCYUCÑqILBYDH÷ËÁ J×íßV.');_=4
else k.line=at(a8.life,j);_=o==0 and 1 or 2 end
aG(h,3,-3)elseif aj=='advice'then k.line=k.advice(j);aG(h,2,-2)elseif T==0 then k.line=at(a8[aj],j);aG(h,-1,1)else
local b5=aj=='gossip'and b.Events and b.Events.news
if b5 and q(4)==1 then k.line=c('û÷? ')..b5..c('Â».')else k.line=at(bS[aj],j,aW)end
if aj=='complain'then aG(h,2,-9)else aG(h,4,-3)end
end
if _<0 then aI(j,-_)else
local X,bm=ai.bond(j,I(_*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not bm then b.err=c('÷XRfğCÓ@Ä*MCÆDEíßÉ^Jd[.')end
end
if aj=='gossip'and T>0 and k.other and q(8)==1 then
for X,a in ipairs(aE.contacts)do if a.name==k.other and a.cid==j.cid then a.trust=E(0,(a.trust or 14)-3);k.said=c('ãd[ +Á EZdFEW]d[@*')..a3(a.name)..c(' -3 w+ïõ.')end end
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
local h,V=b.person,p[4]if V and(V.cash or 0)<0 and h.cash<-V.cash then b.err=c('øCQÔ=.');return false end
return y.tx(function()local o,aW=p[2],tostring(j.tr)if p[5]and p[5]:find(aW,1,true)then o=o+3 end
if p[6]and p[6]:find(aW,1,true)then o=o-4 end
local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)local c3=V and L.fx(h,V,{n=j.name,f=j.fem,c=j.cid})or''k.said=nil
k.line=k.fill(p[3],j)..' '..c('ş ')..(o>0 and'+'or'')..o..'. '..c3
k.ask=nil
return true
end)end
local function cO(j)local h=b.person
if h.energy<10 then b.err=c('øğ×i~f10 XGD.');return end
if h.learnDay==b.elapsed then b.err=c('øAôX~GWtQS.');return end
if not b.Week.spend(60)then return end
h.learnDay=b.elapsed;h.energy=E(0,h.energy-7)local cQ=Y.gainCraft(h,j.craftId,j.trust>=55 and 3 or 2)local i=b.Jobs and b.Jobs.current
if i and i.craftId==j.craftId then i.weeklyPay=b.Jobs.effectivePay(h,i.basePay,j.craftId)end
ai.bond(j,5)k.said=nil
k.line=Y.craftName(j.craftId)..': '..(cQ or Y.craftLevel(h,j.craftId))..'/100. '..({c('ûĞ TBpLYFjdÈ[ü.'),c('ûĞ•ÿÁ JHĞ˜ ÿÁHöKòILBjDVü.'),c('ûıÃ~Ùw@? ĞFÑÃRóJü.'),c('ûĞ˜L@? Ğ¥GHĞ­ÃóY~LáF&LÜYü.')})[w()%4+1]
end
local function cP(j)local h=b.person
if h.cash<4 then b.err=c('ø $4.');return end
if not b.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=S((h.satiety or 50)+32,0,100);h.mood=S((h.mood or 60)+7,0,100)local X,bm=ai.bond(j,13)
local ca=b.Items and b.Items.weeklyRoomRent(v.Cities()[j.cid])if ca then aE.record(j.cid,'rent','$'..ca..c('/'),j.name,false)end
k.said=nil
k.line=not bm and c('Ğ•ÿÁ XÛÖuHÀoßVF×zAAhIjÒJäÔe.')
or({c('÷ PByáFEWLCL@.'),c('ÚÎBAÖ+]BÖ@FTwÁKdè.'),c('ıiUfTMÄIJVçJJHĞ‘yõ D@Be.'),c('ûöfQS? Ğ¢ABGü.')})[w()%3+1]
end
local function cL(j)local h=b.person
if w()-(ai.helpedDay[j.name]or-99)<14 then b.err=c('Ğ­ZKz =Õ×e]LÏHÀXSCq=Î.');return end
y.tx(function()ai.helpedDay[j.name]=w();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(c('ş'),j.name..c('*Õ&ÇWhÕù.'))k.said=nil;k.line=c('ûş~zAjMWHØyõ ÈWüHĞ WhÕù~R.')
end)end
function k.give(j,aS)local F,h=b.Goods,b.person
local d=aH(j)if w()-(k.gift[d]or-99)<7 then b.err=c('úÛLÕGé=ÎõFYCÑÃğCLå.');return false end
local T,aU=F.liking(aS,j.tr)
return y.tx(function()if not F.take(aS)then return false end
k.gift[d]=w()local o=T==0 and-2 or O(18,I((5+aU^0.5*2)*(T==2 and 1.4 or 0.8)))local a=aE.addContact(j.name,j.role,j.cid,0)a.trust=S((a.trust or 14)+o,0,100)k.list,k.said=nil,nil
k.line=k.fill(T==2 and{'ûĞ­Ã=? úåAf{M|M}!ü ÀXGwäK&VCÅEBL[JeõKwdD.'}or T==1 and{'û÷Fjî@üHÀEÊpRV*î@F×Ï×EBzd.'}
or{'ûĞ..HüHÀXGwJõKtTÑ„FCğCKÙêC.'},j)..' '..c('ş ')..(o>0 and'+'or'')..o..'.'if b.Family and b.Family.p and b.Family.p.n==j.name and o>0 then b.Family.p.love=S(b.Family.p.love+G(o/2),0,100)end
return true
end)end
local function aF()local j,h=ai.selectedNpc,b.person
if not j or not h then b.screen='place';return end
j.trust=ai.findTrust(j.cid,j.name);j.tr=j.tr or 1
local az=k.moodOf(j)b.header(j.name,j.age..c(' . Â· ')..j.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,j,az==1 and 1 or az==4 and 2 or nil)b.bold(134,72,ai.friendTier(j.trust),220,20);b.text(360,75,j.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,G(328*S(j.trust,0,100)/100),8)b.text(134,120,j.trait,332,18);b.text(134,145,c('÷ ')..D(cm[az]),332,17)
b.text(134,170,j.place..c(' sMBEO*')..(k.known[aH(j)]or 0)..'/5',332,16)local e=210
if k.said then e=b.wrap(k.said,e,448,22,3)+4 end
if k.line then e=b.wrap(k.line,e,448,25,k.said and 4 or 6)+4 end
if k.ask then
e=b.wrap(k.askText,E(e+4,300),448,26,5)+10
for d,p in ipairs(aC[k.ask][2])do b.btn(8,e,464,58,D(p[1]),function()k.answer(j,d)end);e=e+64 end
b.bottom(function()k.ask=nil end);return
end
if k.list then
local Q=b.Goods.gifts()
b.bold(16,366,c('Ğ§ÃLÕS?'),448,20)if#Q==0 then b.wrap(c('şæ=ódHıÑ„UFùUFOBBÜÎBÆÕõKtàYFtT+]dèC[.'),396,448,25)end
for d=1,O(8,#Q)do local z=b.Items.def(Q[d]);b.btn(8+(d-1)%2*236,396+G((d-1)/2)*58,228,52,c(z[2],z[3]),function()k.give(j,Q[d])end)end
b.bottom(function()k.list=nil end);return
end
e=366
b.text(16,e-2,c('ãd[FLá:'),448,16)
for d,s in ipairs(cu)do b.btn(8+(d-1)%2*236,e+19+G((d-1)/2)*49,228,44,D(s[2]),function()k.say(j,s[1])end)end
e=e+219
local am={{c('Ğ£SëÇÍ'),cO},{c('ú Â· $4, 1 '),cP}}if b.Goods then am[#am+1]={c('À...'),function()k.list=true end}end
if j.trust>=55 then am[#am+1]={c('ÀGæLÏÿ'),cL}end
local aD=b.Family
if aD and aD.p and aD.p.n==j.name then am[#am+1]={c('÷'),b.go('family')}elseif aD and aD.canCourt(j)then am[#am+1]={c('÷ÕOCs2 F$4'),function()aD.court(j)end}end
local n=#am>4 and 152 or 228
local bt=#am>4 and 3 or 2
for d,p in ipairs(am)do b.btn(8+(d-1)%bt*(n+4+(bt==2 and 4 or 0)),e+G((d-1)/bt)*49,n,44,p[1],function()p[2](j)end)end
b.bottom(function()b.open('place',3)end)end
local bQ={{{'û{h},   õ , Ñ  :  ${a}. ş  õ õ,     . ö   ü.'},
{'ÀoÁ VõFÁKåHûĞ—HöCJH${a}FB~VAPHúÕ]NÜ C=ÎFjü.'},{'ûıGApyPFA&qYrW@ùABJNHøAUNYAÌ×${a}FNÜ C=ÎBJSõü.'}},
{{'ûĞ¥Rä@ óXÛ&ÅOùHĞ§XÛjMUŞFA~jHøğh M ${a} &C=Îü.'},
{'ûĞ› NKÏBDzhFÜ O ~ÆDEPéÑ„H${a}FBÒåõHÚzŞ?ü'}},{{'ûøõ ÑŠMAİHö Ï]*KtdèHúRXVFUCzBB${a} &[ü.'},
{'ûÀIJM@FUBKtHı ÅFÓ&ÅFÌfzBB${a} &zü.'}},{{'ûĞ¢ÁÿAòÜUHöÿ^B[pFBT^dw"îGVFÑÃß"HøğfzBB${a} &Pü.'},
{'ûı@ OVHşÁ[FLZqÃUÁ^ÑÙH${a} &ÇBBXqzTFBLÏI=D?ü'}},{{'ûØAq&ÑphFAqh~YHÚîIAh? Ğ¢NßIC${a}FjYü.'},
{'ûĞœh~LMBUP]&eFAàDN d[S*"Ğ–OÍIRÇh"HÀXOF? Ğ­Ã${a} [ü.'}},{},}function k.request(bu,bY)
local Q=bQ[bu.tpl or 0]if not Q or#Q==0 then return bY end
local d=(#bu.name+(ai.lastReqDay or 0))%(#Q+1)if d==0 then return bY end
local l=D(Q[d]):gsub('{h}',a3(b.person.name)):gsub('{a}',tostring(bu.amt))return L.say({l,l},{})end
k.pools={HELLO=bL,SAY=bS,BAD=a8,JOKE=bM,LAUGH=bN,SILENCE=bT,LIFE=bO,ASK=aC,REQ=bQ}
local function cb()k.askDay={};k.seen,k.known,k.gift,k.last,k.ask,k.line,k.said,k.list={},{},{},{},nil,nil,nil,nil end
y.reg('talk',{reset=cb,week_end=function()for d,z in pairs(k.gift)do if w()-z>30 then k.gift[d]=nil end end;k.askDay={}end,
extra=function()return{s=k.seen,k=k.known,g=k.gift}end,setExtra=function(f)cb();k.seen,k.known,k.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aF},})
end
