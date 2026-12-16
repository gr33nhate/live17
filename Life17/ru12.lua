local z=L17
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,al,ad,J,P,aa=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Social
local j={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
a.Talk=j
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function aU(m)return tostring(m or''):match('^%S+')or''end
local function C()return a.elapsed or 0 end
local a0={winter=function(h)return h.m==12 or h.m<=2 end,summer=function(h)return h.m>=6 and h.m<=8 end,autumn=function(h)return h.m>=9 and h.m<=11 end,spring=function(h)return h.m>=3 and h.m<=5 end,
cold=function(h)return h.heat<=-8 end,hot=function(h)return h.heat>=30 end,evening=function(h)return(a.hour or 8)>=18 end,morning=function(h)return(a.hour or 8)<11 end,job=function(h)return h.job end,idle=function(h)return not h.job end,boss=function(h)return a.Biz and a.Biz.firms and#a.Biz.firms>0 end,mayor=function(h)return a.Politics and a.Politics.mayorCid==h.npc.cid end,
ill=function(h)return(h.p.illness or 0)>0 end,tired=function(h)return h.p.energy<30 end,rich=function(h)return h.p.cash>=800 end,poor=function(h)return h.p.cash<12 end,family=function()return a.Family and a.Family.p end,kids=function()return a.Family and#a.Family.kids>0 end,alone=function()return not(a.Family and a.Family.p)end,
plant=function(h)return h.t.now>0 end,small=function(h)return h.t.class==1 end,large=function(h)return h.t.class>=3 end,crisis=function(h)return h.eco<0.95 end,boom=function(h)return h.eco>1.05 end,old=function(h)return h.npc.age>=50 end,young=function(h)return h.npc.age<32 end,friend=function(h)return h.npc.trust>=55 end,new=function(h)return h.npc.trust<15 end,warm=function(h)return h.npc.trust>=30 end,
jail=function(h)return J.trait(h.p,'record')end,elder=function(h)return J.age(h.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(h)return h.npc.slot<=2 and h.job end,}local bs={{{'û{h}? ù. ö  {c}  ø õ ,  õ ü.'},'new'},
{{'ûìRKLJ *? Ğ•J *WHBou,BHj^ H&Y Åíõhî'},'new'},{{'ı@O,ğ ÅÙR[ÁÈBI:B=á~Ë×IO.'},'new'},
{{'ûùVNÆ,Rd×MATGãKTdŞiJî'},'new'},{{'ûĞ, {h}! Ğ¢    . ù , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜[JÉO ÅYLÊFÈB@OŞÖê .'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúF ! Ğ¢ æF  {I|I[}GÀEH *Ë@Xuî'},'warm'},
{{'ûşÒKfGĞ•JWYÚT,DHÈwMOQITî'}},{{'ûörËGĞœÛHÔV {|~} {Zñ|Zñ*}WçÛHRVî'}},
{{'ûÀ+ó@ÌuGĞ­HBR×DVMáOhî'}},{{'ûĞ—INÌWINÌGı ó? Ğ¢&YëEYWÉfQeî'}},{{'ûÄÒ@ÌKPWÌXjo! şE@DVÚ^s=õBVøfî'},'cold'},
{{'ûĞ–YGĞ¢f^CXÿpñ*B ÏNjIî'},'hot'},{{'ûôTËGòE ÿÁé]OhWHBoî'},'morning'},{{'ûöPwÒGşfdKJÆ,K@VSÈŞz@FK~çî'},'evening'},
{{'ûìdeÆGĞ›ouWzou,LBRHŞÅ,ÈQÌuî'},'ill'},{{'ûãAy JøDOGı[ËBJ? ößIÈBä*Ohî'},'tired'},
{{'ûòÉÑRX@GĞœÚAØFLJ *BÁ?ü'},'mayor'},{{'ûú,^á&N]! ö õÍ]WHË ÖoLAÁBä*OGùyRä*J?ü'},'boss'},
{{'ûùËXBÔÃH? ìOGòEDVåKÇWÙ[ÊXMAØÓî'},'idle'},{{'û÷=ëä~uWÉAÁ ÿÁ GöiWÑHL æFKÅî'},'colleague'},
{{'ûıÉ? ĞœAàHAINBÑŠJÉXGùßS,ËEJÊNçî'},'kids'},{{'û÷ÚLÁ OKfG÷YERÁQITî'},'winter'},
{{'ûöæ=GĞ˜-BÚíËJKVXLÊ-H MXî'},'spring'},}local bz={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥ELNÅfBHoRXÆÉNIGöHÅõRXÛLÿAõ óî'},nil,2},{{'ûãá&UBMZs"÷Î~ MKB"GĞ¯ {Î~|Î~~}GĞ¢PQ ÖO MK õÎî'}},
{{'ûöKV~TÈBÓG÷oj^ H&YQeî'},nil,2},{{'ûôÃ*ÈAWÑHAPTGö ÖFLT[İOî'}},
{{'û÷,   ("{p}")  õ. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ Yf[øAæod&ÏKKXiGÀEPTs {~|~~}L^Aæî'},'idle'},
{{'ûĞ‘åÔÃ êzASjE:ALW ŞHQOî'},'idle'},{{'ûĞ¢d+íDVSUGĞ£ØÊXK~OÔÃK@ÔZ:CXÖLpT]î'},'boss'},
{{'ûĞœNP^QF ÖoBBÁ*çGĞ—=oWCUøVH-Hjrî'},'colleague'},{{'ûöBeÚBfR+JWHÉfVØGteo&jÛBHî'},'colleague'},
{{'ûöè+KPhpÉæHWMpRÅfGĞ¢ÁA,C[õBHÿ^QTğî'},'crisis'},{{'û÷ypMBH&YWHİM@FéTGĞ–&WÑHÈ=ÕSî'},'boom'},
{{'ûĞ£ou,RMC~GtHjÓhwEêWC~AÁÔT HWHjOî'},'old'},{{'ûĞ¯  {Á|}   {w},   . ù   õ ü.'},'young'},
{{'ûĞ¢+øF OAKzGĞ ÇRñAÁWSX@jVH&Y ~TsÎQÇî'},'old'},{{'tM@O i&LÔM@O ÁdIÑ„õ.'},nil,3},
{{'ûş~õGtáOhGĞ§H ÔM@Fî'},nil,4},},town={{{'ûĞœÑ {m}QÿO iNÓjJøGĞ£Jø jêAJ]Wå^Îî'}},
{{'û{c}ÍEÈÃ&säÁ^ Ò,^AZVê~õ ÕEî'},'small'},{{'ûöd&ÍEÎABGĞ¯Q= {Á|~}ÉefTWféñJpCUî'},'large'},
{{'ûÄ] oA ÏFGÀOQÎJuLCPJ^Bî'},'plant'},{{'ûĞ£^AÁ æFsY~WñLBWHAÚî'}},
{{'ûĞ›MjCXÿQ@OÊNT:AQ=Y]î'}},{{'ûôVdXdXHGĞ¢PjJø Ğ‘X=Gôo^Jøî'},'old'},
{{'ûöÔÏğ@KPG÷*IB+~,LdXBTWHËÖoDe]&Æî'},nil,6},{{'ûĞ•J ÖoRñF {c},RHVEAQPep zÃGĞ¢&YÈBÌî'}},
{{'ûĞ“ {w}? Ğ‘ . ı ,  , õ ü.'}},{{'ûö ~M MÉhøKÅSé]GĞ¥EÏVIIõèKhHÊ,QØ&TVzoBwHN]î'}},
{{'û÷yAÁwEOGşVæ~ÆBOB*JKJÚî'},'crisis'},{{'ûòEÔNÁGößI {Zh|Z~u}RwEwiL {Sh|S~u}î'},'boom'},
{{'ûùAQÍÛÉÑÅ,ğ Ñ„=j iSwÜBOo H&YB]î'},'mayor'},{{'ûĞ›H  ÖEGĞ—i HVÖE,ğàH^ÕjFî'},'summer'},
{{'ûtQUj^KwEsI*L *,RëHEAVåAQÖî'},'autumn'},{{'ûùßSÍEGĞ¢ÖüGĞ­Hd~KJ= r.'},nil,4},
{{'Ğ O^BÑ„OC~ÍE[,LRX=wi^DÁ "]  ó~ i ÁM".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£ÉÑI {m}ğ@ Gã MÇKf,BI@FÈXY,RÑHBI@õAî'}},
{{'ûĞÌMLdXUDVIS@+@õG÷ ÌRjQTSBEÍÇWjKÅSSdÇBî'}},{{'û{o}     {w}. Ğ¢. Ğ›õ  ,  ü.'}},
{{'û÷HEAÎéÎUGúTREXpÙ+FGĞ¢PBWÁàHéÎUî'}},{{'ûĞ£o&UøÉÇŞ[~ E&G÷eBÇÛJudLÔÏWæJd =Jî'}},
{{'ûĞ¯BOfDVõõGtÑHBÌQÔLAUÜÌ&Tî'},nil,6},{{'ût*& =OAÁ,ğ ioGĞ¯ {=õ|=õ}ÉfÏWZHKõuî'},nil,3},
{{'ûò],ËéKfíGĞ¯ {MZ|MZ~}WHAIGùV~S[+Ìî'},'rich'},{{'ûÀEAy ÖoBWHBÎJGĞ¯İO{|~}sHBÎWH^ÎhL Öoî'},'jail'},
{{'û÷YEQFËÃÒGı[HATRÊNd×MLAÚZT õèKOî'}},{{'û{o} {|} ,   . Ğ¢ Ñ   õü.'},'small'},
{{'ûãp]ÎDeØá:K@AeIèIÇGÄHjKrHI ÌP ÁÆpÃî'},'plant'},},complain={{{'ûtUÜõGĞœVApÃGùO,RÕo,B]  Öd =õî'}},
{{'÷O,ÈCP@GtëÚø iáRÕíOAB.'},nil,4},{{'ûĞ­HDßSGöARZEXÍdX êWÉL H[Q[Jî'},'old'},
{{'ûşPouGĞ¥êRe&UM ÿÁDßSÈéÜJWLjêBY&YCPóHî'}},{{'ûĞ—=OWHRiíO? ìFhLDYDßSÈwM@F +Kñî'},'tired'},
{{'ûşféGúU õ ÌWHdåDÈC~OéRHEUî'},'poor'},{{'ûö ÌPËÉNÆGÀ+åóV^ @,B] õhî'}},
{{'ì X@JuK@øFÉÛGtHK@øFÉÛ X@JuAGù.'},nil,3},{{'û÷*O zßGùBIWÉKXWY[pÎŞPÓî'}},
{{'ûĞ›Óh^ÕWDVIM@FGĞ yM@FdOWY[RIouî'},'ill'},},praise={{{'ûşDAyüWB{|}RIOAEU.'}},
{{'ûÀI[? tH+Ìé iÁ^á&Uî'}},{{'û÷yÃGĞœV*YSDVS]+JB ÌRWM  {ï@|ï@~} dåè+Mî'}},
{{'ıIÚOWEñO XÙ,RUÜOWEñOBT@.'}},{{'ûìàHAÍ]+ÌLJ BSñCPï{|}?ü ùATWHéT.'}},
{{'ûĞ Ç M ÅÇüGùRM@OLjêBQBHE.'},nil,2},{{'ûãYÚø-HÊXB ~Zç!ü'},nil,5},{{'ûĞ¯ {Zõ|Zõ}GĞ£Éf *ÇBX  ÏF,^  @*Oî'}},
},}local aH={work={{'ûş@ÌÈQÔÃÌGĞ¯İÈÁ H&YÊH {h|~u}î'},{'Ğ—@O *pIo&TWH @OQ.'}},town={{'ûòE MÍEGìd ÿÁŞRSBEJî'},{'ûĞ§H Q[F? úT æF,Bi+Ìî'}},
gossip={{'ûĞ¯Q õpBTDVS]õGĞ˜AÈBOõ:B= EMî'},{'÷i+ *WHËAç=OBETKX.'}},
complain={{'ûú,È^ÕGĞ¯Bõ[ {+Á|+~}AæJFhWÈ^RçÇRAÏ^NEUõî'},{'ûöV* óüGôS]pÒhWM ~M^Qe.'}},
praise={{'ûĞ§HADT?ü t@~BÎ~~ H&Y ê.'},{'À+ÿ+@OhsûìAßI H êBiVS]+J Xî'}},life={{'ûôTA *YV=FGĞ˜RTsÚRIî'},{'ûĞ {h|u}WIÃ*õGtETNKB]î'}},
}local bt={{'ìÔMZJŞÉóMWYHÒÊUÊyLQØhB JUArf.'},{'ìÔMZJWM XR[~AB^ ÙßILËI~QÁ.'},
{'ìLIJÉÑIWYHÒİÒ@O iNğUøçKğÌ.'},{'ìÔMZJŞ ÒMWëHES Ò E~dNrWßAIJBe.'},
{'ìÔMZJWMAIŞd&TRYWRYQMZhpñ.'},{'ìÔMZJŞdXUMWYHÒàYTç^KMAdJM.'},
{'ìÔMZJWMK@ wS]+JuQ øfLQQØJuw]&Æ.'},{'ìÔMZJŞBHEWYHÒQIñB~ * ×ÖWH SËÚJANBBX.'},
{'ìÔMZJWMğ]IÚøİ[ÊæFBi@ÅG÷i@dB*ÏR @Uõ.'},{'ìÔMZJŞdíÌIWYHÒBä*QøLèjÅ^ÁDeØ.'},
{'ìÔMZJŞRTSWYHÒBëNõ^ËEN,LèJfËEDV[.'},{'ìÔMZJWMRåQ[^BÇLéÁ HTRÔUõ.'},
}local bv={{'÷ÁhwBÁLŞoRH+FKB[.'},{'Ğ¥ÖO *WH^ ÙÚC[OèÒM.'},{'ûÄ! Ğ“VMI[? ùAWZ{|}Gş@ ÿÁÔî'},{'Ğ¥MOGú *YSÊXMàHQ@ø.'},{'÷ÁhÊPåÉÛWZHA ÌX.'},
}local bA={{'Ğ¢=G÷TWMjBe ÇoB.'},{'ûĞRH?ü tHDVXGĞ­HLdëÚø.'},{'ûĞ—=õGĞœVÑHKeÔM@Gú HêDVî'},{'öJ]jOhRXT Jø.'},{'ûĞ£Éf *KjPüGùXYËX.'},
}local bw={{{'û{Ğ h|Ğ ~u}  WZdÚGş&ÏKKÚC×DV{@|@~},LDßSWÅS æFsó^Íî'},
{'ûĞ¯   {w}. {À|À}  õ,   ü.'},{'ûùyjÉPdXBEGĞœf @J rFLf,RMDVí[õî'},
{'ûúÌø ÖÌWH  {Ø|Ø~}ÉMHGĞ£BedJKÅC~Æî'}},{{'ûö iXÕN {P|P~}ÍGĞ£OJAWEQTSGĞ¢,AiWHêwieî'},{'û{÷Iõ|÷Iõ}CSøGùBÌu:jÉf æF çI&Mî'},
{'ûtArf Ö^ rÙGĞ Éf =OLDVr]ohî'},{'û{tõ|tõ}A ÖrGöReÚ ,RŞuCP]Sî'}},
{{'ûú= {i|i~}jFp irGĞ‘OA MÜÚWßi[A ÅGĞ˜RÁwGşBRDV=õW{Å|Å} LJ {Æ|=}î'},
{'ûĞ‘jÉfKÅ,QÕóKfLŞGşfDVYGĞ–YWHQKÜOWH Yî'},{'ûúÍÉ JQÛ rG÷ ÌR  {@õ|@õ} r,ğL[Jî'},
{'ûĞ¯ {Sr|Sr~}W{HÛ|HÛ~}LQÔ {ïN|ïN~}^BIUG÷IUBIÚî'}},{{'ûĞ•F {ßX|ßX}WYHE wBRCCuÜGùİIõGtPB* ÖEî'},{'ûĞ‘IDVIS@+@OBÉTKF OGĞ˜-Z zNUøGĞ›NUøKTBU~î'},
{'û{Ğ‘õu|Ğ‘õu} QTSsHAÁjVXW  {E|E~}î'},{'ûöIBMZdPhGĞ¯ {Pu|Pu}sÈd&ÏDVÖî'}},
{{'ûĞ¥BGùÃ&WH XÇC[JLDHÈBä*î'},{'û{ú~@õ|ú~@õ}^wjAGãYzT^èÒ&øGtRM^èÒ&øî'},
{'ûĞ•JÊHBÉTBohWY*AÁ? ú,CI[WêBI@Ş Ìî'},{'û÷M MKÅs {áNJ|áNJ@}GĞ¢&Y ×ÖW HB~î'}},
}local b4={0,18,32,46,60}local az={{{'û÷MoVßNT:KfLJRY?ü'},{{{'şfGtY  H[ Ùõ'},3,{'ûtYÈŞ[õGÄHB[õRHTî'},nil,'56','1'},{{'À'},4,{'ûĞ˜  * {Ü|Ü~}GtHŞÌ~èÒî'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? ĞœfQTÈBI@õüGĞ˜ÔM@OwAßI.'},nil,'3'}}},
{{'û{o} Á   õ:  . ÷?ü'},{{{'÷~ÌuWÇÈRe'},4,{'Ğ§PåDeõKVÇ óAéÖêGöCP[õ ø.'},{satiety=4,mood=3},'15'},{{'÷=á~Rä*VY'},5,{'÷ä*OGĞ‘eÚOGĞ‘~S[+.'},{craft={11,1}},'24'},{{'÷CÁIçÈB@Ìu'},1,{'ûĞ“ÅNTË óÁÌGùWiO,LBTî'},nil,'4','15'}}},
{{'ûúÕoV? öPÛWY[ëohwGĞ˜Jë[ëoh î'},{{{'Ğ‘'},7,{'Ğ—APÛhÊPå +Kñ,BÏWßd.'},nil,'12'},{{'ş@ÌŞ]'},6,{'ÀEiJQWZHwS]+J.'},{energy=-4,mood=5},'35'},{{'ĞœÚBiDf'},-2,{'û÷IeJ]üGĞ£ÖoRwèI]LBjYE.'},nil,'4'}}},
{{'ûıR-@ÏW{m}ÊNÆÉÑ?ü'},{{{'Ğ§NÆ,^Y&YdõOR]O'},5,{'÷ÁhLQ@Oh.'},nil,'56'},{{'öÅOWMA'},2,{'ûĞ¢Ï! ÷fj^ HÇWj HNî'},{stress=2},'3','4'},{{'Ğ¯QRJ×DVS]õ'},2,{'ûĞ£TG÷ÙT,ğjTî'},nil,'24'}}},
{{'ûĞ£Éf JUdOA ÌGÀæ ÅN=,ğdÑ„O ÖEî'},{{{'Ğ˜!'},7,{'À~MJQ:Ë^CæW{|=}^ ø=ç.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯dAdÑ„OLBIwi'},5,{'Ğ¢LBÎ~JGĞ¤= =OdÑ„Oäø.'},{satiety=12,mood=5},'35'},{{'ù õõ '},0,{'ûĞ˜QAy,AiWHêî'}}}},
{{'û÷ ÖOdEÓ YLR×A øGĞ§H BMZF?ü'},{{{'ÀFwohWøDÙ[ÈKfOh'},6,{'Ğ§PåÉhøB rOp[äA,LAuw =OKE.'},nil,'14'},{{'ÀFREOWÅÇjÚ'},4,{'{ú|ú=}p@OhsûöLQÌø i *Í]+GÀI[,QQhî'},nil,'2'},{{'ùViÁKX'},-3,{'ûöPTGĞ¯LBI@{|}ÈŞKXî'}}}},
{{'ûĞ¯ B× {=|=~}GĞ§OrBEÇGÀEßF?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„Üd~Q=,ğLfñ.'},{mood=4},'1345'},{{'Ğ›ÏKÌRä*FW ~Zç'},4,{'tPByB×:DßSDVIIF,ğèI].'},nil,'4'},{{'Ğ¢&YÈB×'},-4,{'Ğ›HB~@OhAOELLßZO^[.'},nil,'2','15'}}},
{{'ûtP{|}ëÏÁGìÈ^ÖJ? ı+Úï,BKYî'},{{{'tiRMF'},8,{'ıÏÁ zA zUøGtß,ÈQ[Oh.'},{energy=-6},'126'},{{'şF $2^ z'},8,{'Ğ‘PÁWIÚOLp@Ow^Bf.'},{cash=-2},'1'},{{'ù '},1,{'û÷KYWS]õGĞœO,QBjÁî'}}}},
{{'ûöBMoWZßËAÁàHK~O? öØÁÌWo,Bä*Oî'},{{{'Ğ¥WHÊH-HQØXu'},6,{'şS ioGûĞ¥EİOGĞ¯ {I|I}î'},{mood=3},'124'},{{'À'},4,{'ûö! Ğ˜BPøV* êî'},nil,'26'},{{'÷LT[KÜõ'},5,{'ş&ÏKÜOANGĞ›ßÈB*X,ğB*XAæz.'},{stress=-6},'35'}}},
{{'ûtiOwÚN MÑ„? úÉfÇGãAHEà*êB*Od&î'},{{{'ùÁ'},9,{'Ğ¨MÑ„wÚJGĞ›NUøRNI[~ iI&T.'},{energy=-14,mood=3},'25'},{{'ãÁ ÅäMp $3'},6,{'Ğ“ÅäRñ MÑ„QT ÅYLRir^AyQÃ.'},{cash=-3},'6'},{{'÷ '},-2,{'ûĞ£ MÑ„ HêüGùæÁQ{|}.'}}}},
{{'ûÀI[WHËLÿOVÃíõÈN? Ğ˜J êUGòEB+î'},{{{'Ğ˜ÿ õ '},5,{'ÄIQàH =OAhjJøGĞ¢+KjêQÎJu.'},{mood=2},'16'},{{'ĞœÚL * ÖE'},4,{'ûöV*Í]GĞRHRÙõAHÅõÊÙî'},nil,'4'},{{'Ğ­HËCe~íO?'},3,{'ıO,BÁh,BT@ MO.'},{mood=5},'35','4'}},'alone'},
{{'ûìAe^á&UGtÁDßBæF?ü'},{{{'ùŞ[õ'},6,{'ûÄUüGĞ˜CI[pç=O.'},nil,'124'},{{'÷EÉfÇ,KPKB'},5,{'÷Áh,LR-Jø ÌPRHO.'},{mood=3},'356'},{{'ìQp~*? tS]+'},7,{'ôS]ËÏK&ÆGìj=JWV õÎ Á.'},{stress=3},'26'}},'boss'},
{{'ûĞ•JdËB*JÉÑE,BÊSd^áJ?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢Tj^WÑHËAPTGòX i æFî'},{fame=1},'126'},{{'÷B:Rñdp~'},4,{'ûĞ¥FèH-HÊNT!ü'},{mood=3},'35'},{{'ù  '},3,{'ûö *ÇLDÆGĞ–&,DY[ÈB~õhî'},nil,'4'}}},
{{'ûöIäAdEÓ Ù+FWê=AJdEÓAIßGıSBF?ü'},{{{'ö'},4,{'ûĞ¯ {Ãh|Ã~u}WHË *BMOüGĞ“yoCE.'},{craft={12,1}},'2'},{{'Ğ–f:Q=dJê'},5,{'ûĞ˜ Eßü,B~Oh {|=}.'},nil,'135'},{{'úÃ,RQPe'},4,{'tÊÁÆ ÕE,RÈÁÆBG÷NÜ.'},nil,'6'}}},
{{'û÷IA Ç? ãLPæGĞ˜Pæ:RÕ~Iî'},{{{'Ğ˜ Á'},3,{'À× ~ÊyGúBHEÆQÑŠJBReoç.'},{mood=5,energy=-3},'246'},{{'t[Fh'},6,{'t[ * ÖEWHA^J@õÊõ.'},{satiety=5},'135'},{{'Ğ¯A ZÆÈLIõ'},1,{'ûĞ¨Ç? ĞZÆ?ü úõhKVÇ.'}}}},
{{'ûò]WO ÖX= ÜGìKE@pyJ?ü'},{{{'ÄyWiRÎJFh'},8,{'ößEjAyÉfÏKELd&ÏKÅ.'},{cash=-2},'12'},{{'Ğ]uDVZÁÛ'},2,{'ûĞ]u rO VPÁüGşÁK@Rz=.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀ+JÌİ[ Jiî'}}},'autumn'},
{{'ûĞ¯ {r|r~}j]JFhGÄIGĞ˜J^áFdíFGĞ§HBIÚ?ü'},{{{'ùV]&ñÌudåpy'},5,{'÷ä*OpyGÄyBi+AİOGĞ ÏTdíF.'},nil,'24'},{{'Ğ£]&ñÌuWóQ='},4,{'Ğ§PåDeõ {|=}^ H VN,ğBÍAÕ.'},nil,'15'},{{'Ğ‘íFAN?'},7,{'şJwCMUGúIT J.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£í[Ì,BY&YÉVOî'},{{{'Ğ£ÓKhF'},6,{'ûìjyÆ êøGÄÖoVáÿî'},nil,'1356'},{{'÷MZF M æF'},2,{'ûĞ£í[JüGĞ¢IIAë=ÌC[O^ I.'},nil,'24'},{{'Ğ¯AàHDVIIõu'},3,{'ûĞ£ÆİOGìW=oWê=î'}}}},
{{'ûĞ§HdËByJLÍÿSwÜ?ü'},{{{'Ğ›õÎ,RHwÙf'},5,{'ûÀI&TGĞ¯d {y|y~}AfLAõ ó {z|z~}î'},nil,'126'},{{'ú'},5,{'şÜOAuAPGÀEÿOhpä].'},{mood=2},'45'},{{'ş'},2,{'ûĞALÊNÆÊXî'},nil,'6','1'}}},
{{'ûìÉÚAßIéUJuGìŞ[@JÉViS VY*î'},{{{'Ğ˜ Á?'},5,{'ûşESGĞ¯ {HS@h|HS@~u}wjILDV{ïh|ï~u}î'},{mood=4},'356'},{{'À'},4,{'ûùßSGıQØhw]fî'},nil,'14'},{{'÷ÆèKfí'},3,{'ûı ?ü'},nil,'2'}}},
{{'ûĞ¯B{|},AÈzYGöoCÅw~E,İ[oVY[-Uî'},{{{'öFLR~S[+F'},2,{'ûĞ¢&YÉViDVS]+Ìî'},{cash=3,mood=2}},{{'úMZFh'},6,{'ûòGĞ¢[ ÖFRÌüGĞ˜B*o *rÙ.'},{satiety=25},'24'},{{'úõ'},7,{'ìCPYXJKE@Gş~ÒÊNÆ.'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûşOBI@õ,İÙ[dPhKfGĞ§HËB]Í]+Ì?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ HêGúUÈAP:CÔÃ*OWKfDOî'},nil,'2'},{{'Ğ˜ '},5,{'û{Ä|Ä}GĞ¢PUVÉf æF,ŞøfHDOî'},nil,'14'},{{'úKeÇ ĞœEZ'},5,{'ûĞ^XİëS?ü'},{mood=4},'35'}},'kids'},
}local bx={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}j.LIKE=bx
local b5={{'work',{'úÔÃÌ'}},{'town',{'úÍEÎ'}},{'life',{'Ğ yEÓQ óU'}},{'joke',{'À'}},
{'gossip',{'Ğ§HÍ] õ?'}},{'complain',{'tX@Fh'}},{'advice',{'÷EÓBO'}},{'praise',{'÷MZFéT'}}}local b2={{' ÖEÏK'},{' '},{'Á'},{'  '}}
local function at(i)return i.cid..':'..i.name end
function j.temper(i)return i.tr or 1 end
function j.moodOf(i)local F=V(i.cid*31+#i.name*7+i.slot,C()+77,10);return F<=3 and 1 or F<=7 and 2 or F<=8 and 3 or 4 end
local function a6(i)local l=u.Cities()[i.cid]
local aF=al.econState and al.econState(l)return{npc=i,p=a.person,t=l,m=a.current(),heat=a.heat(a.hero),job=a.Jobs and a.Jobs.current,eco=aF and aF.mult or 1}end
local function bQ(l)local bG,o=nil,1e9
local h,g=u.xy(l.cells[1])for T,U in ipairs(u.Cities())do
if U~=l and not U.ghost and U.cells[1]then local v,y=u.xy(U.cells[1]);local p=math.abs(v-h)+math.abs(y-g)+V(T,C()+3,4);if p<o then bG,o=U,p end end
end
return bG
end
function j.fill(B,i)local t,l=G(B),u.Cities()[i.cid]if t:find('{o}',1,true)then
local U
for H,p in ipairs(aa.townPeople(i.cid))do if p.name~=i.name and(not U or N(2)==1)then U=p end end
j.other=U and U.name
t=t:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(v,y)return'{o} '..(U and U.fem and y or v)end):gsub('{o}',(U and aU(U.name)or b('÷')))
end
if t:find('{w}',1,true)then local U=bQ(l);t=t:gsub('{w}',U and u.title(U)or b('ş'))end
t=t:gsub('{h}',aU(a.person.name)):gsub('{m}',(al.mayor(l):gsub('%%',''))):gsub('{r}',J.craftName(i.craftId)):gsub('{p}',l.items and l.items[1]and u.product(l,1)or'')
return P.say({t,t},{f=i.fem,c=i.cid})end
local function ax(cl,i,cx)local h,an,a5=a6(i),{},{}for H,p in ipairs(cl)do
local B=type(p[1])=='table'and p[1]or p
local w=B~=p and p[2]if not(w and not a0[w](h))and not(B~=p and p[3]and p[3]~=cx)then
local E=B[1]or B[2]local M=#E*131+(E:byte(8)or 0)*7+(E:byte(-9)or 0)+(E:byte(14)or 0)local ar=false
for H,t in ipairs(j.seen)do if t==M then ar=true;break end end
a5[#a5+1]={B,M}if not ar then an[#an+1]={B,M};if w or(B~=p and p[3])then an[#an+1]=an[#an]end end
end
end
local s=#an>0 and an or a5
if#s==0 then return''end
local c=s[N(#s)]j.seen[#j.seen+1]=c[2]if#j.seen>60 then table.remove(j.seen,1)end
return j.fill(c[1],i)end
j.pick=ax
function j.advice(i)local d,h,l=a.person,a6(i),u.Cities()[i.cid]
local s={}local function ag(cn,b8)s[#s+1]={cn,b8}end
if(d.illness or 0)>0 then ag('Â«Ğ’Ñ‹ Ğ±Ğ¾Ğ»ÑŒĞ½Ñ‹. Ğ¡Ğ½Ğ°Ñ‡Ğ°Ğ»Ğ° Ğ²Ñ€Ğ°Ñ‡ Ğ¸Ğ»Ğ¸ Ğ»ĞµĞºĞ°Ñ€ÑÑ‚Ğ²Ğ¾, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ Ğ³ĞµÑ€Ğ¾Ğ¹ÑÑ‚Ğ²Ğ¾. Ğ’ Ğ¾Ğ±Ñ€Ğ°Ñ‚Ğ½Ğ¾Ğ¼ Ğ¿Ğ¾Ñ€ÑĞ´ĞºĞµ Ğ±Ñ‹Ğ²Ğ°ĞµÑ‚ Ğ¾Ğ´Ğ¸Ğ½ Ñ€Ğ°Ğ·Â».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(d.stress or 0)>60 then ag('Â«ĞĞµÑ€Ğ²Ñ‹ Ñƒ Ğ²Ğ°Ñ Ğ½Ğ°Ñ‚ÑĞ½ÑƒÑ‚Ñ‹. Ğ‘Ğ°Ğ½Ñ, Ğ¿Ñ€Ğ¾Ğ³ÑƒĞ»ĞºĞ°, Ñ‡Ğ°Ğ¹ Ñ Ñ‚Ñ€Ğ°Ğ²Ğ°Ğ¼Ğ¸. Ğ˜ Ğ½Ğ¸ Ğ¾Ğ´Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ´Ğ²Ğ¸Ğ³Ğ° Ğ´Ğ¾ ÑÑƒĞ±Ğ±Ğ¾Ñ‚Ñ‹Â».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if d.energy<30 then ag('Â«Ğ›Ğ¾Ğ¶Ğ¸Ñ‚ĞµÑÑŒ ÑĞ¿Ğ°Ñ‚ÑŒ Ğ² Ğ´ĞµÑÑÑ‚ÑŒ. ĞÑ‚ĞºÑ€Ñ‹Ñ‚Ğ¸Ğµ Ğ¿Ñ€Ğ¾ÑÑ‚Ğ¾Ğµ, Ğ° Ğ½Ğ¸ĞºÑ‚Ğ¾ Ğ½Ğµ Ğ¿Ğ¾Ğ»ÑŒĞ·ÑƒĞµÑ‚ÑÑÂ».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not h.job then ag('Â«Ğ—Ğ°Ğ³Ğ»ÑĞ½Ğ¸Ñ‚Ğµ Ğ² "Ğ”ĞµĞ»Ğ°", Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ "Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°", Ğ¸ Ğ½Ğµ Ğ³Ğ¾Ñ€Ğ´Ğ¸Ñ‚ĞµÑÑŒ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼ Ğ¼ĞµÑÑ‚Ğ¾Ğ¼: Ñ Ğ½ĞµĞ³Ğ¾ ÑƒÑ…Ğ¾Ğ´ÑÑ‚, Ğ° Ğ½Ğµ Ğ½Ğ°Ñ‡Ğ¸Ğ½Ğ°ÑÑ‚ Ñ Ğ½ĞµĞ³Ğ¾ Ğ¶Ğ¸Ğ·Ğ½ÑŒÂ».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if h.m>=9 and a.Items and not a.Items.hasItem(17)and h.heat<12 then ag('Â«ĞšÑƒĞ¿Ğ¸Ñ‚Ğµ Ñ‚Ñ‘Ğ¿Ğ»Ğ¾Ğµ Ğ¿Ğ°Ğ»ÑŒÑ‚Ğ¾ Ğ´Ğ¾ Ğ¼Ğ¾Ñ€Ğ¾Ğ·Ğ¾Ğ². Ğ’ ÑĞ½Ğ²Ğ°Ñ€Ğµ Ğ¾Ğ½Ğ¾ ÑÑ‚Ğ¾Ğ¸Ñ‚ ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ñ‹ ÑƒĞ¶Ğµ ĞºĞ°ÑˆĞ»ÑĞµÑ‚ĞµÂ».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if d.housing=='none'then ag('Â«Ğ¡Ğ½Ğ¸Ğ¼Ğ¸Ñ‚Ğµ ÑƒĞ³Ğ¾Ğ». ĞŸĞ¾Ğ´ Ğ·Ğ²Ñ‘Ğ·Ğ´Ğ°Ğ¼Ğ¸ ĞºÑ€Ğ°ÑĞ¸Ğ²Ğ¾, Ğ½Ğ¾ Ğ·Ğ²Ñ‘Ğ·Ğ´Ñ‹ Ğ½Ğµ Ğ·Ğ°Ğ¿Ğ¸Ñ€Ğ°ÑÑ‚ Ğ´Ğ²ĞµÑ€ÑŒÂ».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if d.cash>600 and not a0.boss(h)then ag('Â«Ğ”ĞµĞ½ÑŒĞ³Ğ¸ Ğ² ĞºĞ°Ñ€Ğ¼Ğ°Ğ½Ğµ Ñ…ÑƒĞ´ĞµÑÑ‚. ĞŸĞ¾Ğ»Ğ¾Ğ¶Ğ¸Ñ‚Ğµ Ğ² Ğ´ĞµĞ»Ğ¾: Ğ»Ğ°Ñ€Ñ‘Ğº Ğ½ĞµĞ±Ğ¾Ğ»ÑŒÑˆĞ¾Ğ¹, Ğ·Ğ°Ñ‚Ğ¾ ÑĞ²Ğ¾Ğ¹Â».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if h.job and(d.tenure or 0)>=0 and not d.hasRec then ag('Â«ĞŸÑ€Ğ¾ÑĞ¸Ñ‚Ğµ Ğ¿Ğ¾Ğ²Ñ‹ÑˆĞµĞ½Ğ¸Ğµ Ğ¿Ğ¾ÑĞ»Ğµ Ñ‚Ñ€Ñ‘Ñ… Ğ¼ĞµÑÑÑ†ĞµĞ² Ğ¸ Ñ Ñ€ĞµĞºĞ¾Ğ¼ĞµĞ½Ğ´Ğ°Ñ†Ğ¸ĞµĞ¹. Ğ‘ĞµĞ· Ğ½ĞµÑ‘ Ğ²Ğ°Ñ ÑĞ»ÑƒÑˆĞ°ÑÑ‚ Ğ²Ğ¿Ğ¾Ğ»ÑƒÑ…Ğ°Â».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local c=a.Goods.tip(i.cid);if c then ag(c,c)end end
local E=bQ(l)if E then
local aw=I((al.meanWeeklyWage(E)or 20)*(al.econState(E).mult or 1))ag('Â«Ğ’ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ '..E.ru..' Ğ¿Ğ»Ğ°Ñ‚ÑÑ‚ Ğ¾ĞºĞ¾Ğ»Ğ¾ $'..aw..' Ğ² Ğ½ĞµĞ´ĞµĞ»Ñ. '..(E.now>0 and'Ğ”ĞµĞ»Ğ°ÑÑ‚ Ñ‚Ğ°Ğ¼: '..a.lower(u.product(E,1))..'Â».'or'Ğ—Ğ°Ğ²Ğ¾Ğ´Ğ¾Ğ² Ğ½ĞµÑ‚, Ğ·Ğ°Ñ‚Ğ¾ Ñ‚Ğ¸Ñ…Ğ¾Â».'),'"In '..E.en..' they pay about $'..aw..' a week."')
if V(i.slot,C(),2)==1 then ad.record(E.id,'jobs',b(' $')..aw..b('  õ'),i.name,false)end
end
local p=s[(C()+i.slot+#j.seen)%#s+1]j.seen[#j.seen+1]=-C()if#j.seen>60 then table.remove(j.seen,1)end
return b(p[1],p[2])end
function j.open(i)i.tr=i.tr or 1
aa.selectedNpc=i
j.ask,j.said,j.list=nil,nil,nil
j.line=ax(bs,i,i.tr)a.err=nil;a.screen='talk_npc'end
aa.openTalk=j.open
z.mods.social.openTalk=j.open
local function aG(d,ci,cu)d.mood=K((d.mood or 60)+ci,0,100);d.stress=K((d.stress or 0)+cu,0,100)end
local function cf(i,m)local w=ad.addContact(i.name,i.role,i.cid,0);w.trust=K((w.trust or 14)-m,0,100)end
function j.say(i,ac)
local d=a.person
if d.energy<4 then a.err=b('ìBJYjØJKÔS]E.');return false end
if not a.Week.spend(30)then return false end
d.energy=O(0,d.energy-3)local as,aq=i.tr,j.moodOf(i)local R=bx[ac][as]
local f=at(i)if j.last[f]==ac and R>0 then R=R-1 end
j.last[f]=ac
if ac=='complain'and aq==4 then R=3 elseif aq==4 and R>1 then R=R-1 elseif aq==1 and R==1 then R=2 end
local am=({[0]=-2,4,7,10})[R]j.said=nil
if ac=='joke'then
local S=N(100)<=30+(d.stats[5]or 5)*4+R*9+(a.Goods and a.Goods.bonus('joke')or 0)j.said=ax(bt,i)j.line=ax(S and bv or bA,i)am=S and 6+R*2 or(aq==4 or R==1)and-2 or 1
aG(d,S and 7 or-2,S and-6 or 2)elseif ac=='life'then
local m=j.known[f]or 0
if m<5 and i.trust>=b4[m+1]and(R>0 or i.trust>=25)then
local bW=bw[m+1]j.known[f]=m+1
j.line=j.fill(bW[(V(i.cid*7+i.slot,40+m,#bW))],i)am=9
elseif m>=5 then j.line=b('ìjV=OVÑ óR×^FG÷FAÁÔTéT.');am=4
else j.line=ax(aH.life,i);am=m==0 and 1 or 2 end
aG(d,3,-3)elseif ac=='advice'then j.line=j.advice(i);aG(d,2,-2)elseif R==0 then j.line=ax(aH[ac],i);aG(d,-1,1)else
local bR=ac=='gossip'and a.Events and a.Events.news
if bR and N(4)==1 then j.line=b('û÷? ')..bR..b('Â».')else j.line=ax(bz[ac],i,as)end
if ac=='complain'then aG(d,2,-9)else aG(d,4,-3)end
end
if am<0 then cf(i,-am)else
local H,ao=aa.bond(i,I(am*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not ao then a.err=b('÷SñËjêBJJu:K&ÏŞHéÆÔS].')end
end
if ac=='gossip'and R>0 and j.other and N(8)==1 then
for H,w in ipairs(ad.contacts)do if w.name==j.other and w.cid==i.cid then w.trust=O(0,(w.trust or 14)-3);j.said=b('ôS]wÁw HS,QëÍ]+Js')..aU(w.name)..b(' -3èwPõ.')end end
end
j.other=nil
if N(5)<=2 and j.askDay[f]~=C()then j.askDay[f]=C();j.question(i)end
return am
end
function j.question(i,m)local h,s=a6(i),{}for T,p in ipairs(az)do
if not p[3]or a0[p[3]](h)then local ar;for H,t in ipairs(j.seen)do ar=ar or t==100000+T end;if not ar then s[#s+1]=T end end
end
if m==nil and#s==0 then return end
local T=m or s[N(#s)]j.seen[#j.seen+1]=100000+T
if#j.seen>60 then table.remove(j.seen,1)end
j.ask=T;j.askText=j.fill(az[T][1],i)end
j.questions=#az
function j.answer(i,f)local p=az[j.ask or 0];local v=p and p[2][f]
if not v then return false end
local d,aK=a.person,v[4]if aK and(aK.cash or 0)<0 and d.cash<-aK.cash then a.err=b('ùV@*OKf.');return false end
return z.tx(function()local m,as=v[2],tostring(i.tr)if v[5]and v[5]:find(as,1,true)then m=m+3 end
if v[6]and v[6]:find(as,1,true)then m=m-4 end
local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)local cw=aK and P.fx(d,aK,{n=i.name,f=i.fem,c=i.cid})or''j.said=nil
j.line=j.fill(v[3],i)..' '..b('ş ')..(m>0 and'+'or'')..m..'. '..cw
j.ask=nil
return true
end)end
local function cd(i)local d=a.person
if d.energy<10 then a.err=b('ùT Öd 10dEN.');return end
if d.learnDay==a.elapsed then a.err=b('ãBSñjEY @o.');return end
if not a.Week.spend(60)then return end
d.learnDay=a.elapsed;d.energy=O(0,d.energy-7)local ch=J.gainCraft(d,i.craftId,i.trust>=55 and 3 or 2)local Z=a.Jobs and a.Jobs.current
if Z and Z.craftId==i.craftId then Z.weeklyPay=a.Jobs.effectivePay(d,Z.basePay,i.craftId)end
aa.bond(i,5)j.said=nil
j.line=J.craftName(i.craftId)..': '..(ch or J.craftLevel(d,i.craftId))..'/100. '..({b('ûĞ Mçpç=,DVSX]î'),b('ûĞ•ÿÁÔGĞ˜ ÿÁGö ÌPR×ÈBTî'),b('ûıH Ì *jä? ĞWÑH AßIî'),b('ûĞ˜×? Ğ¥EGĞ­Hjß=Rá,Q=Rz=î')})[C()%4+1]
end
local function cg(i)local d=a.person
if d.cash<4 then a.err=b('ù $4.');return end
if not a.Week.spend(60)then return end
d.cash=d.cash-4;d.satiety=K((d.satiety or 50)+32,0,100);d.mood=K((d.mood or 60)+7,0,100)local H,ao=aa.bond(i,13)
local bU=a.Items and a.Items.weeklyRoomRent(u.Cities()[i.cid])if bU then ad.record(i.cid,'rent','$'..bU..b('/'),i.name,false)end
j.said=nil
j.line=not ao and b('Ğ•ÿÁQQeGÀ+T,ğKÅpKfÈËIØOK@.')
or({b('÷ J iá,QëÌB+J.'),b('tÎJpQeLQJWM óÁÍE.'),b('ıOQMZJuÔTSÔIGĞ‘&õjNJA.'),b('ûìC~o? Ğ¢[LCEî')})[C()%3+1]
end
local function cb(i)local d=a.person
if C()-(aa.helpedDay[i.name]or-99)<14 then a.err=b('Ğ­HKÅÈ[TARiGtÕoCÅDe&.');return end
z.tx(function()aa.helpedDay[i.name]=C();d.hasRec=true
if d.cash<15 then d.cash=d.cash+12 end
a.log(b('ş'),i.name..b(':K= rYf[ø.'))j.said=nil;j.line=b('ûşKÅíDVYGÄiõBXYüGĞ Yf[øjAy.')
end)end
function j.give(i,k)local L,d=a.Goods,a.person
local f=at(i)if C()-(j.gift[f]or-99)<7 then a.err=b('úR[EADeõ,L=VÑHjêRÙ.');return false end
local R,bi=L.liking(k,i.tr)
return z.tx(function()if not L.take(k)then return false end
j.gift[f]=C()local m=R==0 and-2 or ah(18,I((5+bi^0.5*2)*(R==2 and 1.4 or 0.8)))local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)j.list,j.said=nil,nil
j.line=j.fill(R==2 and{'ûĞ­HÉÚ? úÙ[Ë {=J|=J}!ü t[EB*^ATVæHLR]Iä@õèÍN.'}or R==1 and{'û÷yÃ,ÈBHXüGt ~ZAT:BHX,ğ iTdXLKÅS.'}
or{'ûĞ...ByÃüGt[EjIõA MÑ„WVVó *ÇVê.'},i)..' '..b('ş ')..(m>0 and'+'or'')..m..'.'if a.Family and a.Family.p and a.Family.p.n==i.name and m>0 then a.Family.p.love=K(a.Family.p.love+X(m/2),0,100)end
return true
end)end
local function a8()local i,d=aa.selectedNpc,a.person
if not i or not d then a.screen='place';return end
i.trust=aa.findTrust(i.cid,i.name);i.tr=i.tr or 1
local aq=j.moodOf(i)a.header(i.name,i.age..b(' . Â· ')..i.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,i,aq==1 and 1 or aq==4 and 2 or nil)a.bold(134,72,aa.friendTier(i.trust),220,20);a.text(360,75,i.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,X(328*K(i.trust,0,100)/100),8)a.text(134,120,i.trait,332,18);a.text(134,145,b('÷ ')..G(b2[aq]),332,17)
a.text(134,170,i.place..b('qj=JQ óUs')..(j.known[at(i)]or 0)..'/5',332,16)local g=210
if j.said then g=a.wrap(j.said,g,448,22,3)+4 end
if j.line then g=a.wrap(j.line,g,448,25,j.said and 4 or 6)+4 end
if j.ask then
g=a.wrap(j.askText,O(g+4,300),448,26,5)+10
for f,v in ipairs(az[j.ask][2])do a.btn(8,g,464,58,G(v[1]),function()j.answer(i,f)end);g=g+64 end
a.bottom(function()j.ask=nil end);return
end
if j.list then
local s=a.Goods.gifts()
a.bold(16,366,b('Ğ§HR[+F?'),448,20)if#s==0 then a.wrap(b('ş+FÈßSGıÑ„OWøOWULdåÎÇŞ[õAÉí=,A MÕÍEÎB].'),396,448,25)end
for f=1,ah(8,#s)do local o=a.Items.def(s[f]);a.btn(8+(f-1)%2*236,396+X((f-1)/2)*58,228,52,b(o[2],o[3]),function()j.give(i,s[f])end)end
a.bottom(function()j.list=nil end);return
end
g=366
a.text(16,g-2,b('ôS],Ry:'),448,16)
for f,p in ipairs(b5)do a.btn(8+(f-1)%2*236,g+19+X((f-1)/2)*49,228,44,G(p[2]),function()j.say(i,p[1])end)end
g=g+219
local ae={{b('Ğ£Óh ræ'),cd},{b('úeq $4W1Ê'),cg}}if a.Goods then ae[#ae+1]={b('t[+F...'),function()j.list=true end}end
if i.trust>=55 then ae[#ae+1]={b('ÀEÓRiÿ'),cb}end
local aA=a.Family
if aA and aA.p and aA.p.n==i.name then ae[#ae+1]={b('÷'),a.go('family')}elseif aA and aA.canCourt(i)then ae[#ae+1]={b('÷[UVÂ· 2ÊW$4'),function()aA.court(i)end}end
local E=#ae>4 and 152 or 228
local bg=#ae>4 and 3 or 2
for f,v in ipairs(ae)do a.btn(8+(f-1)%bg*(E+4+(bg==2 and 4 or 0)),g+X((f-1)/bg)*49,E,44,v[1],function()v[2](i)end)end
a.bottom(function()a.open('place',3)end)end
local by={{{'û{h},   õ , Ñ  :  ${a}. ş  õ õ,     . ö   ü.'},
{'À+ÁğõWÁ ÙGûĞ—GöBIG${a},L BT@ÊXGú[ÊPåKDeJ,DVçî'},{'ûıE@pÃz~WQ=j^ëçJøL IPGãAOP=IDT ${a}WPåKDeJÔä*õuî'}},
{{'ûĞ¥ËØÊi[^ zNUøGĞ§i[DVOhW DVÖGùfpX ${a}^KDeJî'},
{'ûĞ›KPo iLNÅfWåD ŞHÊXA Ñ„G${a},LËÙõGtÅäh?ü'}},{{'ûùõBÑŠ~èÒGöCiBzszoAQSEÎGúËÖTWOVÅÇL ${a}^ ]î'},
{'ûÀÔ@J~u,KOBA Gı æFWJ= æF,DÆ ÅÇL ${a}^ Åî'}},{{'ûĞ¢ÁÿCPåOGöÿ +AZ,L MÍ "HETWÑHCF"GùÆ ÅÇL ${a}^ Ìzî'},
{'ûıCUTGşÁÏ],RHÊHÊOÁà*G${a}^ rULAÙ ÅäM,LRiêÈN?ü'}},{{'ûÄIjB=àZfWjÉfB=GtHpÉf? Ğ¢PF ÌV${a}WÚB=î'},
{'ûĞœfR@JBOz^B@WÉNPÍ]+s"Ğ–UÌuAArf"GtUW? Ğ­H ${a} ]î'}},{},}function j.request(bj,bI)
local s=by[bj.tpl or 0]if not s or#s==0 then return bI end
local f=(#bj.name+(aa.lastReqDay or 0))%(#s+1)if f==0 then return bI end
local t=G(s[f]):gsub('{h}',aU(a.person.name)):gsub('{a}',tostring(bj.amt))return P.say({t,t},{})end
j.pools={HELLO=bs,SAY=bz,BAD=aH,JOKE=bt,LAUGH=bv,SILENCE=bA,LIFE=bw,ASK=az,REQ=by}
local function aR()j.askDay={};j.seen,j.known,j.gift,j.last,j.ask,j.line,j.said,j.list={},{},{},{},nil,nil,nil,nil end
z.reg('talk',{reset=aR,week_end=function()for f,o in pairs(j.gift)do if C()-o>30 then j.gift[f]=nil end end;j.askDay={}end,
extra=function()return{s=j.seen,k=j.known,g=j.gift}end,setExtra=function(h)aR();j.seen,j.known,j.gift=h.s or{},h.k or{},h.g or{}end,screens={talk_npc=a8},})
end
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,al,ad,J,P,D,aC=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local q={w={},sold={},line=nil}
a.Goods=q
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function C()return a.elapsed or 0 end
local function be()return a.year*12+a.current()end
local Q=D.catalog()local aB=#Q+1
local a2={{{'ÀEÇB ÒM'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  õ'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'ãäMd~B*ÏAyGĞ–]Ş×.'}}}},
{{'ıÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ù  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'ıÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢ '},0.1,0.2,2,0,1,1,70,{'ùPï -9WXUAB:dEF -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'ıEMëÑ„O'},0.4,0.8,4,1860,1,2,75,{'ş . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ—^UQB.'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘ '},1.2,1.0,5,0,1,2,65,{'ù -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'ırM^HM'},0.8,0.7,3,0,1,1,70,{'ùPï -20WÕEV-4GĞ£EBT'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'ãEÈ^Xu L $3.'}}}},
{{'Ğ¢  '},0.2,0.3,3,0,1,1,80,{'ùPï -10WÕEV-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ı '},1.6,3.0,14,0,2,1,70,{'ÀY zß^ 15%GÀPõDeõ '},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—i rVÃzOGĞ›H zodåK~'},{k='keep',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{'öOPéPA LjÁAÈ.'}},made={9}}},
{{'Ğ¨ÁYïC~H'},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'ùPï -1ADeõGĞ›õoQØ@FhAÍN'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—QØhAÊéÖêGĞ• * Ï.'}}}},
{{'Ğ‘~C=Ü'},0.1,0.8,3,0,2,1,55,{'ö   +4  õ'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{'şLJQÎYX'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§õ  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘+fÆ^Ã'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'trZJu,RMBJËÎF Ï.'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ù +3  õ,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷eRNáJA *GtHÈA *.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ş:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'Ğ Á'},5.0,14.0,30,1926,3,1,55,{'ş:  +3. ù:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ş:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨ '},9.0,25.0,38,1870,3,1,50,{'şÜs$2.5ADeõWÃEF -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'ùPï -2ADeõGÀEÒ@FQT'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœAB ÖÕİ rÁMB[.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  õ, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤HIjIJGöRA M,ğ MdjAI.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'şÜs[KÏz^ $1ADeõGĞ‘@O,AO'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'À+AÛGĞ‘EİINÁ.'}},made={16,15}},1975},
{{'Ğ¤ÙAÍ'},3.0,10.0,4,0,3,1,55,{'ş:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤ÙBE JFGò],L-ZB]ñMGĞ˜JL-ZAy.'}}}},
{{'ı  '},3.2,9.0,2,0,3,1,40,{'ù -3,  +3. Ğ•  $0.7  õ'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'ıA +ÊyğäAUQAT.'}},lose={1,{'ıjÁRK~Gı[APÁh,ÈBMZ.'}}}},
{{'ãÅÆVy'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›õ '},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'ö HBEJWYHÒÊyGĞ§yjêDVX.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  õ,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'tÜJBGĞ›ïGÀE HV zï.'}}}},
{{'Ğ ÜA Á HÜ'},1.5,2.0,5,0,4,1,70,{'ù +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷ÃU ÚÕH'},0.3,0.3,3,0,4,1,60,{'Ğ¨ õ ÿ: +20%. Ğ— 12  õ'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷io&BßH]['},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  õ, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'şÜU zßU'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ù   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷]pYT'},1.4,1.5,12,0,4,2,45,{'À +1  õ, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'t@f=èUí'},0.7,0.9,5,0,4,1,60,{'ı +1,  +4  õ. Ğ‘õ '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷Rğ] røéXuRÖEUF.'}}}},
{{'Ğ£ßUàz+M'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  õ, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'ìŞPJ ~Q^êU JT.'}},made={23}}},
{{'ÀÌ]o&'},0.3,0.4,3,1850,4,1,65,{'Ğ yM@OQKBeUÍE['},{k='now',fx={mood=2},guide=true}},{{'ĞœNIwHI Ğ¤XM'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ş   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœNIQMZ~uèIYGĞ¥EÏ,BHY.'}}},1962},
{{'ö'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  õ, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£Yo&ÆVMJ'},0.1,0.1,5,1860,5,1,70,{'ùPï -25WÃEF -12'},{k='now',fx={stress=-25,energy=-12}}},{{'tEdEN'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘  '},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'ôÃäCPáÇ'},0.2,0.3,2,0,6,1,80,{'Ğ¤ßÇ Å:DPï -2ADeõW12De&'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ı Ñ„'},0.4,0.4,6,1900,6,1,60,{'ùõ  '},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'ö   +5  õ. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢Pi ÛLÛ+GĞ­HdJ SReUBX@.'}},made={22,16}}},
{{'Ğ‘ ø'},0.3,2.0,2,0,7,1,70,{'t[EGĞ§PåDeõpO'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ş :  +6. ö   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„E@ÊM'},0.3,0.6,7,0,7,2,45,{'t[EKB]GĞ¥ÅM'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§MÔ~u^ByFGĞ§Á,ÈT.'}},made={17,25,16}}},
{{'÷P=dE'},0.1,0.1,30,0,7,2,40,{'ş . ú +8%. Ğ— '},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘EÔNÛ~uGĞ˜J ÁÔNÛJ.'},city=2},made={5}}},
{{'Ğ›PÆdO'},0.0,0.0,2,1860,7,1,80,{'ìÒ@O MBeiGúTBe'},{k='now',lottery=true,fx={}}},{{'ÀáÆCU'},0.5,0.6,3,0,7,1,100,{'ĞœN=ÍÕFGöKÅÍE[wEê'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“Jñ=BN&M'},0.2,0.3,2,0,7,1,100,{'ĞœN=ÍÕFG÷e ÁDVõ'},{k='gift',n=200,g=1,like='35',here=1}},{{'ı '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'ıÅêTAEU'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ å= MM'},0.6,1.0,8,0,7,1,100,{'ĞœN=ÍÕFGĞœNIDIoh'},{k='gift',n=300,g=1,like='246',here=4}},
{{'òÆd&Z'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'ö '},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷~Tğ'},0.2,0.2,7,0,7,1,100,{'ĞœN=ÍÕFG÷æeUj@O'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'öfL iEÇ'},0.8,0.8,4,0,7,1,100,{'Ğœ . ù +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÅØ&Æ '},1.1,1.0,12,0,7,1,100,{'ĞœN=ÍÕFGĞ‘ÿATCXÖ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'ö rRMZXuAVJøGĞ£ØX.'}}}},
}local L,a3={},{}for H,m in ipairs(a2)do
local k=#Q+1
Q[k]={k,m[1][1],m[1][2],m[2],m[3],m[4],m[5],m[6]==1 and 1 or m[6]==5 and 7 or 3,nil,m[11]}m[10].dep,m[10].class,m[10].seen=m[6],m[7],m[8]L[k]=m[10];a3[k]=m[9]end
q.G,q.first=L,aB
local b3={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local br=#a2
a2=nil
local bZ={{'Ğ•'},{'ú'},{'ş'},{'ı'},{'Ğ'},{'ş'},{'À'},{'÷ '}}function q.dep(k)return L[k]and L[k].dep or b3[k]end
local cj=D.note
function D.note(k)return a3[k]and G(a3[k])or cj(k)end
local function bc(l,c)if c.made and l.now>0 then for H,p in ipairs(l.items)do for H,r in ipairs(c.made)do if p==r then return true end end end end
end
local function bn(l)local bM=l.cells[1]
for o=1,6 do local Z=u.near and u.near(bM,o)or nil;if Z and u.W(Z)~=nil then return true,u.W(Z)==0 end;if Z and u.stream and u.stream(bM,Z)then return true end end
end
q.wet=bn
function q.stock(n,o,_)local l,c=u.Cities()[n],L[o[1]]if not l or l.ghost or a.year<o[7]or(o[10]and a.year>o[10])then return 0 end
if c.here then return n%10==c.here and 4 or 0 end
if bc(l,c)then return 6+n%4 end
if l.class<c.class then return 0 end
local bq=u.Z(l.cells[1])local aj=c.seen-(l.class==1 and 22 or l.class==2 and 6 or 0)if c.south then aj=aj+(bq==3 and 45 or bq==1 and-22 or 0)end
if c.zone and bq~=c.zone then aj=aj-40 end
if c.sea then local E,t=bn(l);aj=aj+(t and 45 or E and 10 or-35)end
if c.warm then local r=_%12;aj=aj+((r>=4 and r<=9)and 25 or-35)end
if(V(n*97+o[1]*13,5,100)+V(n*89+o[1]*7,_,100))/2>aj then return 0 end
return 1+V(n+o[1],_+9,4)+(l.class>=3 and 2 or 0)
end
local bN,cD=D.initTownState,D.unpackTownState
function q.restock(A)local _=be()if A.stock[0]==_ then return A end
local ao=bN(A.cid)for H,o in ipairs(Q)do
local k=o[1]if L[k]then A.stock[k]=q.stock(A.cid,o,_)else A.stock[k]=O(A.stock[k]or 0,ao.stock[k]or 0)end
end
A.cash=O(A.cash or 0,ao.cash);A.stock[0]=_;A.dirty=true
return A
end
function D.initTownState(n)local A=bN(n);A.stock[0]=nil;q.restock(A);A.dirty=false;return A end
z.mods.items_housing.initTownState=D.initTownState
local bi=D.localPrice
function D.localPrice(l,o)local c=L[o[1]]if not c or not l then return bi(l,o)end
local r=1
if c.here then r=l.id and l.id%10==c.here and 0.8 or 1.45
else
r=bc(l,c)and 0.65 or 1+(V((l.id or 1)*53+o[1],8,31)-16)/100
if l.class==1 and not bc(l,c)then r=r*1.12 end
if c.south then r=r*(u.Z(l.cells[1])==3 and 0.6 or u.Z(l.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then r=r*a.Events.priceMult(l,o[1])end
return O(1,I(o[6]*r))end
function q.payout(l,k)local o,c=Q[k],L[k]local d=D.localPrice(l,o)
if not c then return O(1,X(d*0.55))end
if c.here then return O(1,X(d*0.8))end
local aX=c.n and q.w[k]and K(q.w[k]/c.n,0.2,1)or 1
return O(1,X(d*(c.keepPrice and 0.75 or 0.5)*(c.keepPrice and 1 or aX)))end
function D.sell(n,k)local d,o,l=a.person,Q[k],u.Cities()[n]
if not d or not o or not l or l.ghost or not D.hasItem(k)then return false end
local A=aC.swapActiveTown(n)local aw=q.payout(l,k)if(A.cash or 0)<aw then return false,b('ö MV~ÇDOKf')end
return z.tx(function()if k==1 then d.rations=d.rations-1 elseif k==2 then d.meds=d.meds-1 elseif k==7 then d.tent=false
else q.take(k)end
d.cash=d.cash+aw;A.cash=A.cash-aw;A.stock[k]=(A.stock[k]or 0)+1;A.dirty=true
return true
end)end
local b6=D.buy
function D.buy(n,k,bF)local S,au=b6(n,k,bF)local c=L[k]if S and c and not bF and c.n and(D.bag[k]or 0)==1 then
q.w[k]=c.n
if c.start then P.fx(a.person,c.start,{})end
end
return S,au
end
function q.take(k)local m=D.bag[k]or 0
if m<=0 then return false end
D.bag[k]=m>1 and m-1 or nil
q.w[k]=m>1 and L[k]and L[k].n or nil
return true
end
function q.use(k)
local d,c,o=a.person,L[k],Q[k]if not c or c.k~='now'or(D.bag[k]or 0)<=0 then return false end
if c.fx.satiety and d.satiety>=96 and not c.fx.mood then a.err=b('ö .');return false end
return z.tx(function()q.take(k)local l=''if c.lottery then
local F=N(1000)local bp=F<=2 and 250 or F<=12 and 40 or F<=50 and 10 or F<=143 and 3 or 0
l=bp>0 and P.fx(d,{cash=bp,mood=bp>=10 and 12 or 5},{})..b(' ù !')or P.fx(d,{mood=-1},{})..' '..({b('ĞœiGÄHdÜí ÖE.'),b('ùV@×XQT øÑ„ÒGıLA.'),b('ìIdOBI@İAÏS.')})[N(3)]
else
l=P.fx(d,c.fx,{})if c.risk and N(100)<=c.risk[1]then l=l..' '..P.fx(d,c.risk[2],{})..' '..G(c.risk[3])end
if c.kids and a.Family then local m=0;for H,f in ipairs(a.Family.atHome())do f.bond=K(f.bond+c.kids,0,100);m=m+1 end;if m>0 then l=l..b(' şOAAH.')end end
if c.guide then
local s,h,g={},u.xy(a.hero)for T,w in ipairs(u.Cities())do if not w.ghost and w.cells[1]and w.cells[1]~=a.hero and not ad.visited[T]then local v,y=u.xy(w.cells[1]);s[#s+1]={math.abs(v-h)+math.abs(y-g),T}end end
table.sort(s,function(v,y)return v[1]==y[1]and v[2]<y[2]or v[1]<y[1]end)
for f=1,ah(2,#s)do
local w=u.Cities()[s[f][2]]ad.record(s[f][2],'jobs',b(' $')..I((al.meanWeeklyWage(w)or 20)*(al.econState(w).mult or 1))..b('  õ'),b('Ì]o&'),false)ad.record(s[f][2],'rent','$'..D.weeklyRoomRent(w)..b('/'),b('Ì]o&'),false)
l=l..(f==1 and b(' Ğ—: ')or', ')..u.title(w)end
if#s>0 then l=l..'.'end
end
end
q.line=b(o[2],o[3])..'. '..l
a.err=q.line
return true
end)end
local function cB(k,aO)if(D.bag[k]or 0)>0 then return'bag'end
if L[k].home and aO and(aO[k]or 0)>0 then return'home'end
end
local function ce()local w,d=u.S(a.hero),a.person
if not w or d.housing=='none'or d.homeCid~=w then return nil end
local A=aC.activeTownId==w and aC.activeTownData or aC.swapActiveTown(w)return A and A.locker
end
function q.bonus(aM)local m=0
for k,p in pairs(D.bag)do if p>0 and L[k]then m=m+(L[k][aM]or 0)end end
return ah(m,30)end
function q.has(aM)for k,p in pairs(D.bag)do if p>0 and L[k]and L[k][aM]then return true end end return false end
function q.liking(k,as)local c=L[k]return c.like and c.like:find(tostring(as),1,true)and 2 or(k+as)%5==0 and 0 or 1,Q[k][6]
end
function q.gifts()local s={};for k,p in pairs(D.bag)do if p>0 and L[k]and L[k].g then s[#s+1]=k end end;table.sort(s,function(v,y)return Q[v][6]==Q[y][6]and v<y or Q[v][6]>Q[y][6]end);return s end
function q.tip(n)local l=u.Cities()[n]
for H,o in ipairs(Q)do
local c=L[o[1]]if c and c.here==n%10 then return b('ûĞ‘ , : '..a.lower(o[2])..'. ö      ü.')end
end
end
local cC={}function q.week(d,bO)local aO,Y,aJ=ce(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local l=u.city(a.hero)local bL,r=a.heat(a.hero),a.current()local Z=a.Jobs and a.Jobs.current
for k=aB,#Q do
local c=L[k]
local bE=c.k~='now'and cB(k,aO)if bE then
local ck=not(c.hot and bL<24)and not(c.cold and bL>0)and not(c.hands and not(Z and(Z.load or 1)>=2))and not(c.water and not(l and bn(l)))and not(c.home and not aO)if ck then
for f,B in pairs(c.wk or{})do Y[f]=Y[f]+B end
if c.craft and(c.craft[2]<=2 or C()%(c.craft[2]*7)<7)then aJ[#aJ+1]=c.craft[1]end
if c.bad and N(100)<=c.bad[1]then P.fx(d,c.bad[2],{});a.log(b('öÿ'),G(c.bad[3]))end
end
if bE=='bag'then
local b9=c.lose and N(100)<=c.lose[1]and not(c.lose.city and(not l or l.class<c.lose.city))and not(a.jailed and a.jailed())
if b9 then q.take(k);a.log(b('öÿ'),G(c.lose[2]));if bO then bO.note=G(c.lose[2])end
else
q.w[k]=(q.w[k]or c.n or 50)-1
if q.w[k]<=0 then
q.take(k)a.log(b('öÿ'),b(Q[k][2],Q[k][3])..(c.dep==4 and b(':Şä*TLİ[TBe.')or k and c.warm and b(': .')or c.dep==5 and b(':pYäXu.')or b(':İóXB]Á.')))
end
end
end
end
end
d.mood=K((d.mood or 60)+K(Y.mood,-5,7),0,100);d.stress=K((d.stress or 0)+K(Y.stress,-7,5),0,100)if Y.health>0 then J.heal(d,ah(2,Y.health))end
d.energy=K(d.energy+K(Y.energy,-8,8),0,100);d.satiety=K((d.satiety or 50)+K(Y.satiety,0,14),0,100)
local w=Y.cash+(q.cents or 0)local bY=w>=0 and X(w)or-X(-w)q.cents=w-bY;d.cash=O(0,d.cash+bY)for f=1,ah(2,#aJ)do if J.craftLevel(d,aJ[f])<45 then J.gainCraft(d,aJ[f],1)end end
local _=be()for f in pairs(q.sold)do if tonumber(f:match('^%d+:(%d+)'))~=_ then q.sold[f]=nil end end
end
local ct,cm=J.stepEnergy,J.illnessRisk
function J.stepEnergy(d,w)local aF=ct(d,w);if(D.bag[aB+10]or 0)>0 then aF=math.ceil(aF*0.85)end;return aF end
function J.illnessRisk(d,aM)local F,bo=cm(d,aM)local r=a.current()if(r==12 or r<=2)and((D.bag[aB+11]or 0)>0 or q.has('warmth'))then F=O(1,F-2)end
return F,bo
end
function q.used(n)local s,l,_={},u.Cities()[n],be()if not l or l.ghost then return s end
for f=1,l.class+1 do
local k=aB-1+V(n*41+f*17,_+3,br)for H=1,br do local c,o=L[k],Q[k];if c.k=='keep'and c.n>=30 and not c.here and o[6]>=5 and a.year>=o[7]and not(o[10]and a.year>o[10]+25)then break end;k=k>=#Q and aB or k+1 end
local at=n..':'.._..':'..k
if not q.sold[at]then q.sold[at]=nil;local a9;for H,U in ipairs(s)do a9=a9 or U.id==k end;if not a9 then s[#s+1]={id=k,key=at,pr=O(1,I(Q[k][6]*(0.3+V(k+n,_,20)/100))),dud=V(k*3+n,_+1,100)<=22}end end
end
return s
end
function q.buyUsed(n,W)local d,o,c=a.person,Q[W.id],L[W.id]if d.cash<W.pr then return false,b('ùV@*OKf')end
if(D.bag[W.id]or 0)>0 then return false,b('Ğ¢MAÿjAyjVæF.')end
if not c.home and(J.curWeight(d)+o[4]>J.maxWeight(d)or J.curVolume(d)+o[5]>J.maxVolume(d))then return false,b('ùRÿOhAdí.')end
return z.tx(function()d.cash=d.cash-W.pr;q.sold[W.key]=1
if c.home then local A=aC.swapActiveTown(n);A.locker[W.id]=(A.locker[W.id]or 0)+(W.dud and 0 or 1);A.dirty=true
elseif not W.dud then D.bag[W.id]=1;q.w[W.id]=O(4,X(c.n/2))end
a.err=W.dud and b('şÜAÿÔ@J~u^ÊN,éÁ^ JUGÀE[øjêÈ^×.')or c.home and b('ızTLİIzT^ IÚUV(ûĞ–&Áü).')or b('tåXsÿÁRo.')
return true
end)end
local function cp()local n,l,d=u.S(a.hero),u.city(a.hero),a.person
if not n or not l then a.screen='place';return end
local A=q.restock(aC.swapActiveTown(n))a.header(b('Ğœ'),b('Ğ‘ ')..J.curWeight(d)..'/'..J.maxWeight(d)..b(' , ')..J.curVolume(d)..'/'..J.maxVolume(d)..b('  Â·  $')..(A.cash or 0))
local aT={{},{},{},{},{},{},{},{}}for H,o in ipairs(Q)do
if a.year>=o[7]and((A.stock[o[1]]or 0)>0 or D.hasItem(o[1]))then local s=aT[q.dep(o[1])];s[#s+1]=o end
end
local co=q.used(n)aT[8]=co
q.d=q.d or 1
for f=1,8 do
local h,g=8+(f-1)%4*117,68+X((f-1)/4)*45
a.btn(h,g,113,41,G(bZ[f])..' '..#aT[f],function()q.d=f;a.page=1 end)if f==q.d then a.ink(h+5,g+35,103,4)end
end
local aY=aT[q.d]if#aY==0 then
a.wrap(l.ghost and b('tÇCNsH@Bõ[Èw].')or b('öàHÉhøVÎuCHGùïé]CP]SÊ~WAKÅSÍEÎRÇKÅ.'),190,444,26)
end
local v,y=a.pager(634,#aY,5)for f=v,y do
local g=162+(f-v)*93
a.card(8,g,464,88)if q.d==8 then
local W=aY[f];local o=Q[W.id]a.bold(16,g+5,b(o[2],o[3]),300,19);a.text(318,g+7,b(' $')..D.localPrice(l,o),146,16,true)a.text(16,g+28,D.note(W.id),446,16)
a.text(16,g+58,b('P=Wå íI×'),320,16)a.btn(344,g+46,126,40,b('ı $')..W.pr,function()local S,r=q.buyUsed(n,W);if not S then a.err=r end end)else
local o=aY[f];local k=o[1]local bh,aZ,aV,c=D.localPrice(l,o),A.stock[k]or 0,D.hasItem(k),L[k]
local cv=c and(bh<=o[6]*0.8 and b('qKÁÏ]')or bh>=o[6]*1.25 and b('qwES'))or''a.bold(16,g+5,b(o[2],o[3]),270,19)a.text(288,g+7,o[4]..b('  Â· ')..o[5]..b(' ')..cv,178,16,true)a.text(16,g+28,D.note(k),446,16)
local aX=aV and c and c.n and q.w[k]a.text(16,g+58,(aZ>0 and aZ..b(' .')or'')..(aX and b(' . ')..aX or aV and b(' ')or''),120,16)local bS=c and c.k=='now'if aV and bS then a.btn(138,g+46,100,40,b('À'),function()q.use(k)end)
elseif aZ>0 and not o[9]and not bS then
a.btn(138,g+46,100,40,b('ù '),function()local S,au=D.buy(n,k,true);a.err=S and b('ızTLİIzT^ IÚUV(ûĞ–&Áü).')or au
end)end
if aV and not o[9]then a.btn(241,g+46,114,40,b('À $')..q.payout(l,k),function()local S,au=D.sell(n,k);a.err=not S and(au or b('ù .'))or nil end)end
if aZ>0 then a.btn(358,g+46,112,40,b('ı $')..bh,function()local S,au=D.buy(n,k,false);a.err=not S and au or nil end)end
end
end
a.bottom(a.go('place'))end
local function aR()q.w,q.sold,q.cents,q.d,q.line={},{},0,1,nil end
z.reg('goods',{reset=aR,week_end=q.week,extra=function()local t={};for f in pairs(q.sold)do t[#t+1]=f end;return{w=q.w,s=t,c=I((q.cents or 0)*100)}end,setExtra=function(h)aR();q.w=h.w or{};for H,f in ipairs(h.s or{})do q.sold[f]=1 end;q.cents=(h.c or 0)/100 end,
screens={shop=cp},})
end
do
local a=z.V
local X,ah,O,I,K=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,V=a.L,a.roll
local u,ad,J,P,a4,b1,bD=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local N=P.dice
local function G(B)return b(B[1],B[2])end
local function C()return a.elapsed or 0 end
local ai=25
local e
local function a7()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
e=a7()local x={}a.Band=x
function x.get()return e end
local aI={{{'ãEÆCæU'},0,2100},{{'ö&L EÜ'},0,1950},{{'şÖ]QN'},1850,2100},{{'ş'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞHMCæñ'},1955,2100},{{'Ğ­zE=ÉM'},1980,2100},
}local a_={{''},{''},{''},{''},{''},{''},{''}}local bu={{''},{''},{''}}local a1={{'Ğ¢+Êi[='},{'tU I@'},{'÷PÆAOP'},{'ĞœeÆÊU'},{'÷ '},{'Ğ›ÆBHÒ'},{'öHEKU'},{'ÄyTËÖ'},{'Ğ  '},{'tÆAS'}}
local bB={{'À'},{'Ğœ'},{'÷'},{'ù'},{'Ğ‘'},{'÷'},{'öõÁ'},{'Ğ§'},{'÷'},{'À'}}
local bC={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local af={{{'ãjJøW Ñ„*='},40,0,30,1,0},{{'ıÑ„'},70,3,90,1,0},{{'ı'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}x.HALL=af
function x.fame()local v,y=0,0
for f,l in ipairs(u.Cities())do if not l.ghost then v=v+(e.pop[f]or 0)*l.class;y=y+100*l.class end end
return y>0 and I(v/y*100)or 0
end
function x.rank(ab)ab=ab or x.fame()return ab>=60 and b('')or ab>=35 and b('Á')or ab>=15 and b('@ =õAèI')or ab>=4 and b(' õø')or b('@RMDV=õ')
end
local function aE(d,m)return K(I(d),0,m or 100)end
local function aD(n,m)if not n or not u.Cities()[n]then return end
e.pop[n]=aE((e.pop[n]or 0)+m)if e.pop[n]==0 then e.pop[n]=nil end
end
x.addPop=aD
local function cr(n,m)local h,g=u.xy(u.cityHex(n))
for f,l in ipairs(u.Cities())do if f~=n and not l.ghost then
local v,y=u.xy(u.cityHex(f))local bJ=(v-h)^2+(y-g)^2>(a.year>=1925 and 144 or 64)if not bJ or a.Great and a.Great.mast()then aD(f,m*(bJ and 0.15 or 0.3))end
end end
end
local function aQ(m)for H,r in ipairs(e.m)do r.h=aE(r.h+m)end end
local function ay()return J.craftLevel(a.person,ai)end
local function aN()local t=ay()*0.5;local m=0
for H,r in ipairs(e.m)do m=m+r.s end
if#e.m>0 then t=t+m/#e.m*0.3+e.tie*0.2 else t=t+ay()*0.15 end
if a.Goods and a.Goods.has('music')then t=t+4 end
return K(t/10,0,10)end
x.level=aN
local function aL()local y;for H,t in ipairs(e.songs)do if not y or t.q*10+t.h>y.q*10+y.h then y=t end end;return y end
x.hit=aL
local function bl(m)local d=a.person;if d.energy<m+5 then a.err=b('ùOBG÷=á~İÕUÌ.');return true end end
function x.start(bf,A)return z.tx(function()e.on=true;e.name=bf;e.st=A;e.day=C()if ay()<8 then J.gainCraft(a.person,ai,8)end
a.log(b('Ğœ'),b('ö   ø   û'..bf..'Â».'))
if a.Past then a.Past.add(b('À : û'..bf..'Â».'))end
return true
end)end
function x.rehearse()if e.reh==C()then a.err=b('ãBSñ @o:BejêBá.');return false end
if bl(14)then return false end
if not a4.spend(120)then return false end
return z.tx(function()local d=a.person
e.reh=C();d.energy=d.energy-14
J.gainCraft(d,ai,ay()<50 and 2 or 1)e.tie=aE(e.tie+5+N(4));aQ(1)for H,r in ipairs(e.m)do if N(3)==1 then r.s=aE(r.s+1)end end
a.err=#e.m==0 and b('ìLIJK@ÊyGıMQØ~uwëø.')or b('÷ ')..e.tie..'.'return true
end)end
function x.compose(f)if bl(18)then return false end
if e.wr and C()-e.wr<6 then a.err=b('÷X@ÈLGù@CæñéÁÊPåKÚs').. 6-(C()-e.wr)..'.';return false end
if not a4.spend(180)then return false end
return z.tx(function()local d=a.person
d.energy=d.energy-18;e.wr=C()local l=G(bB[N(#bB)])..' '..G(bC[N(#bC)])local cq=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local p=K(I(1+ay()/16+(d.stats[4]+d.stats[6])/6+cq+N(4)-3),1,10)
if#e.songs>=8 then local E=1;for T,t in ipairs(e.songs)do if t.q<e.songs[E].q then E=T end end;table.remove(e.songs,E)end
e.songs[#e.songs+1]={t=l,k=f,q=p,h=0}J.gainCraft(d,ai,1)a.err='Â«'..l..'Â»: '..(p>=9 and b('VZiáJWRHREJ ÿÁÔ.')or p>=6 and b('ÖECæñ.')or p>=4 and b(' .')or b('ÁRÁ H&YÉÜ.'))
a.log(b('Ğœ'),b('ù@Cæñ ')..'Â«'..l..'Â».')return true
end)end
function x.people(n)local av,aP={},a.year*12+a.current()for f=1,3 do
local t=n*71+f*13
local ab=V(t,aP,2)==1
local m=G((ab and{{'ú'},{'ù'},{'Ğ '},{'ö'}}or{{'Ğ“'},{'Ğ'},{'Ğœ'},{'Ğ‘'}})[V(t,aP+3,4)])..' '..G(({{'Ğ¨'},{'Ğ“'},{'Ğ›'},{'ö'},{'Ğ‘'},{'÷'}})[V(t,aP+4,6)])
local bK;for H,r in ipairs(e.m)do if r.n==m then bK=true end end
if not bK then av[#av+1]={n=m,f=ab,i=V(t,aP+1,#a_),s=15+V(t,aP+2,60),h=70,c=n}end
end
return av
end
function x.hire(r)if#e.m>=4 then a.err=b('öyjêCÌEGĞ¨æHÈAzO^ Ñ„.');return false end
if r.s>35+x.fame()and r.s>ay()+25 then a.err=b('û÷Aç? ı[-UGı[QAyjî');return false end
return z.tx(function()e.m[#e.m+1]=r;e.tie=O(5,e.tie-12);a.err=r.n..b(' ÌPBAç.');a.log(b('Ğœ'),a.err);return true end)
end
local function bb(f,bo)local r=table.remove(e.m,f);e.tie=O(5,e.tie-10);a.log(b('Ğœ'),r.n..': '..bo);return r end
function x.fire(f)return z.tx(function()bb(f,b('IØJu.'));aQ(-6);return true end)end
local aS={
{{'öŞÖVêCGıH-HBñB.'},1},{{'Ğ¢õA *WõNIBä*OANBDç.'},1},{{'ÀÒéÛJudJêG÷*+A rF Bñ .'},2},
{{'Äé×,BTwRèÒÏ.'},2},{{'ıH-HBi+^ÊyGĞ•SBeBi+^ SÊy.'},3},{{'ÀJMÔ@ORHXGtHXCI[ ÖE,ğAÁ ê.'},3},
{{'÷ íÁÇè+ásûĞ ÎË *^äJu?ü ÷.'},4},{{'tyBOGÄ oL ÁWHËBMO.'},4},
{{'Ğ¢rõ BõGã@UÈRñ,ğRõ.'},5},{{'ÀPï éÁBC~MHGãDÁBEMLAÏCæU.'},5},
}local b_={{'Ğ‘NÅõ,L Eß'},{'ĞœefÛõ,ASX'},{'÷'},{'tS]+FBpX'},{'Ğ“~ÛõCæõ'}}local b0={{'t Öo ÖTGĞ‘Ñ„Oäø *øOBQOoz.'},{'ãReÚğÌDHDVXO:dhBÛF.'},{'Ğ§ypGtHX Hê.'},{'Ğ¥Ö,RH ×=,RHQUA.'},{'tõAGìŞHKPoVçEÑ„.'}}
local aH={{'Ğ‘NIË~dNrVZ~.'},{'ĞœefTG÷JYGıH-H ÛA H=&TN.'},{'÷XRIXu HWH SLI.'},{'Ğ¨Mw~wCHS [L *QØ~u.'},{'Ğ“~ÛõCæõLNI×JÈAr.'}}
function x.halls(n)local l=u.Cities()[n];local av={}for f,M in ipairs(af)do if l.class>=M[5]then av[#av+1]=f end end
return av
end
function x.crowd(n,f)local M,d=af[f],e.pop[n]or 0
local bk=f==1 and 0.5 or K(0.3+d/100*0.8-(f-2)*0.07,0.06,1)if e.last[n]and C()-e.last[n]<28 then bk=bk*0.45 end
local l=u.Cities()[n]return O(3,ah(M[2],I(M[2]*bk),I((l.live or l.pop)*0.25)))end
function x.play(f)local d,n=a.person,u.S(a.hero)if not n or u.Cities()[n].ghost then return false end
local M=af[f]if#e.songs<2 then a.err=b('ùÆ ÖdKB]CæU.');return false end
if e.last[n]and C()-e.last[n]<3 then a.err=b('ĞÑ„ ÿÁÈËJGşVSECÅKÚLJ åÌAKÅS.');return false end
if(e.pop[n]or 0)<M[6]then a.err=b('÷õ[  ÌWYSAÍEV=õ:DT ')..M[6]..b(',   ')..(e.pop[n]or 0)..'.';return false end
if d.cash<M[3]then a.err=b('Ğf[BHo ')..a.dollars(M[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('tT:CJMjêBo.');return false end
if bl(26)then return false end
return z.tx(function()
d.cash=d.cash-M[3]local p={};for T=1,5 do p[T]=N(#aS);for Z=1,T-1 do if p[Z]==p[T]then p[T]=p[T]%#aS+1 end end end
e.gig={c=n,k=f,i=1,q=p,p=0,n=x.crowd(n,f)}a.screen='gig';return true
end)end
function x.number(v)local c,d=e.gig,a.person
if not c or c.done then return end
z.tx(function()local cy=aS[c.q[c.i]][2]if v==5 then if c.big then a.err=b('Ğ“~ÛõCæõBSñjêLIJ.');return false end;c.big=true end
local bP=N(10)<=aN()+(v==4 and d.stats[5]/2-2 or v==5 and(aL().q-5)/2 or 0)
if v==cy then c.p=c.p+(bP and 3 or 2);c.say=G(b0[v])elseif v==5 or bP then c.p=c.p+1;c.say=b('Ğ¥XõAJ].')else c.p=c.p-1;c.say=G(aH[v])end
c.i=c.i+1
if c.i>5 then
local M=af[c.k]local ap=K((c.p+aN())/23,0,1)local ar=e.last[c.c]and C()-e.last[c.c]<28
local ca=I(c.n*M[4]/100*(c.k==1 and ap*1.6 or 1))local bd=I(ca/(1+#e.m*0.2))local ak=I(ap*(6+c.k*4)*(ar and 0.3 or 1)*(1-(e.pop[c.c]or 0)/160)-(ap<0.3 and 4 or 0))d.cash=d.cash+bd;d.energy=O(3,d.energy-26);d.mood=K((d.mood or 60)+I(ap*16-4),0,100);d.stress=K((d.stress or 0)+I(6-ap*14),0,100)
aD(c.c,ak);if ak>0 then cr(c.c,ak)end
e.last[c.c]=C();e.n=e.n+1;e.best=O(e.best,c.n);aQ(ap>0.5 and 6 or-4)J.gainCraft(d,ai,2);for H,t in ipairs(e.songs)do t.h=aE(t.h+I(t.q*ap*M[2]^0.3/2))end
if a.Politics and ak>2 then a.Politics.addFame(c.c,X(ak/3))end
c.done,c.got,c.up,c.gr=true,bd,ak,ap
e.tour[c.c]=C()local m=0;for w,o in pairs(e.tour)do if C()-o>70 then e.tour[w]=nil else m=m+1 end end
if m>=5 then
e.tour={};e.tours=(e.tours or 0)+1
local bT=20+x.fame()*4;d.cash=d.cash+bT;c.tour=bT
for w in pairs(e.pop)do aD(w,5)end
if a.Past then a.Past.add(b('Ğ“NEJ:CFÍEÕpQÛRåÙ.'))end
end
a.log(b('ıø'),u.title(u.Cities()[c.c])..', '..a.lower(G(M[1]))..b(':  ')..c.n..', +'..a.dollars(bd)..'.')
a4.spend(180)end
return true
end)end
function x.record()local t,d=aL(),a.person
if a.year<1900 then a.err=b('À~NT ÿÁÈéÜJGÄHCæURõ^jJø.');return false end
if#e.songs<4 then a.err=b('şC~NÇDÆÊOrCæU.');return false end
if e.rd and C()-e.rd<120 then a.err=b('ÀE~C~NM ÿÁÈQN~GşÚwğ]s').. 120-(C()-e.rd)..'.';return false end
if d.cash<60 then a.err=b('÷  $60.');return false end
if u.city(a.hero).class<2 then a.err=b('÷ æF H&YAÍE[.');return false end
return z.tx(function()d.cash=d.cash-60;e.rd=C()local p=0;for H,h in ipairs(e.songs)do p=p+h.q end;p=p/#e.songs*0.5+aN()*0.5
e.recs[#e.recs+1]={t=t.t,q=I(p*10),w=40}
if#e.recs>4 then table.remove(e.recs,1)end
a.err=b('À û')..t.t..b('üË~GşÖLÁ MõDeõ,RM ÁRñ.')a.log(b('Ğœ'),a.err);return true
end)
end
local function cA()return e.m[1]and e.m[N(#e.m)]end
P.ext.pop=function(H,B)local w=u.S(a.hero);for f in pairs(e.pop)do aD(f,B)end;if w then aD(w,B)end;return b('Ğ˜NTF Å ')..(B>0 and'+'or'')..B..'.'end
P.ext.band=function(H,B)aQ(B);e.tie=aE(e.tie+X(B/2));return b('ãNE Å ')..(B>0 and'+'or'')..B..'.'end
P.add({bd_fight={group=true,t={'÷Q^@U'},x={'{n}Bä*OWH^ Ñ„VÑ„çJ^ÕCFR Ñ„oGĞ¤çJj {g}WIOh,^DÛõd.'},o={
{{'ÀFR Ñ„o'},{band=10,mood=-3},{'ĞÑ„B*~KJÚW ÅKÅÚ.'}},{{'ÀF H&Y^@U'},{band=-8,pop=2},{'úÎJuAREÛGĞ­H HVeN].'}}}},
bd_fan={t={'À'},x={'ú ÖopAç OÍERW=OABX@LRIOWæJËQOu.'},o={{{'öFğÓLNÅf'},{pop=3,energy=8},{'úğodPTLÔM@OQAyAAZ~.'}},
{{'tF MHÙ'},{pop=1,mood=8},{'úRE^Fsû÷X@^AHEBEAPÆî'}}}},bd_crit={t={'ı'},x={'ö íOCsûĞœMBXQÃJudå *~*üGtuÈIÃä@.'},o={
{{'ãá*FàH^ Ñ„Ï'},{pop=4,mood=10},{'ãERÁŞPÓ JT.'}},{{'Ğ OE@F^X'},{energy=-18,stress=5,muz=4},{'ı+×éÁBT@Lp MI[.'}}}},
bd_lost={t={'Ğ§i[då ÅÇ'},x={'Ğ˜NÅfjAdíTASÚDV[GöİOé~ ÌzIÜsûĞ˜IO ÖE,APÁpIî'},o={
{{'Ğ˜IF^ÊÁ æF'},{pop=3,energy=-12},{'ıNõ á~ÊNTGÀEJRH+FB MNõz.'}},{{'öF^EMq $9'},{cash=-9,stress=-3},{'ãŞMTèH-HËøIsûùVÆ@î'}}}},
bd_radio={year=1924,t={'Ğ  Á'},x={'şõ ÏFÉÛACiàÑ„rWŞTRSL ø=ç^ PT.'},o={{{'÷IFğ]'},function(d)local S=N(10)<=aN()+2;return P.fx(d,S and{pop=9,mood=10}or{pop=1,stress=6})..' '..(S and b('öyBJA MÕ ÙÚ.')or b('Ğ—PTRIXud&Ï.'))end},
{{'÷IFŞPfT'},{pop=5},{'şHpQÑŠÓ øfLDHDVZO.'}}}},bd_twin={big=true,t={'ş'},x={'öBeÚÍEÎËNO ÅBA^@UGĞ¤&WS],ğBK.'},o={
{{'À+FLË×ANBDç'},{pop=7,energy=-15,mood=12},{'ÀJMËI~^HÿLQ~uGÄHAæX.'}},{{'t[FABq $20'},{cash=-12,pop=2},{'÷REBFGìËIJRB.'}}}},
bd_offer={group=true,big=true,t={'ÀPÜU@õ'},x={'{n} {ä|ä~}CeXêUİ =UHSQNIsX@WÑ„ILBNfÆèõK .'},o={
{{'ş~Ó $30LRæÓèõ'},{cash=-30,band=14},{'ıõ  Á.'}},{{'úNÓBQNE'},function(H,v)for f,r in ipairs(e.m)do if r.n==v.n then bb(f,b('ÁAd&QN.'));break end end;return b('ãŞÿUBIJA]ÁGtHÉæHjBøfQNX.')end}}},
bd_yard={t={'ÀæñAK]r'},x={'şORõACæõG÷X@jDKÅ,Şë,L^Õé=F:B~Ú.'},o={
{{'öF ÙOŞë'},{pop=4,mood=10},{'ĞHIË[J iEêTGãBeõÿKfLdXK@øF.'}},{{'÷FL M^Õ'},{mood=6,pop=1},{'ìJGû÷ë Ïî'}}}},
})P.ext.muz=function(d,B)J.gainCraft(d,ai,B);return J.craftName(ai)..' +'..B..'.'end
local function cz(d)if not e.on or not d.alive then return end
for w,B in pairs(e.pop)do local m=B>5 and B*0.985 or B-0.2;e.pop[w]=m>0.5 and m or nil end
local ab,Y=x.fame(),0
for f=#e.recs,1,-1 do local F=e.recs[f];Y=Y+F.q/100*(2+ab*0.9)*F.w/40;F.w=F.w-1;if F.w<=0 then table.remove(e.recs,f)end end
Y=I(Y);e.roy=Y;if Y>0 then d.cash=d.cash+Y end
for H,t in ipairs(e.songs)do t.h=O(0,t.h-1)end
if#e.m>0 and C()-(e.gigDay or 0)>0 then
local ba=999;for H,o in pairs(e.last)do ba=ah(ba,C()-o)end
if ba>35 then aQ(-4)end
for f=#e.m,1,-1 do if e.m[f].h<=10 then local r=bb(f,b('åëøPHBÙTGĞ£ÁL Å.'));a.err=r.n..b('d&ÏÈBAç:KTDVXëøPH.')end end
end
if e.n>0 and C()>=e.next and not a.noEvents and not P.q[1]and not(a.jailed and a.jailed())and u.S(a.hero)then
local s={}for f,o in pairs(P.defs)do if f:sub(1,3)=='bd_'and(not o.group or#e.m>0)and(not o.big or ab>=8)and(not o.year or a.year>=o.year)and f~=e.sc then s[#s+1]=f end end
table.sort(s)local f=s[N(#s)];local r=cA()if f and P.push(f,P.defs[f].group and{n=r.n,f=r.f,c=r.c}or{})then e.sc=f end
e.next=C()+21+N(21)end
end
local function bX(g,c)a.box(8,g,464,132);a.ink(8,g,464,5)for f=0,8 do a.line(8+f*7,g+5,8+f*3,g+92);a.line(472-f*7,g+5,472-f*3,g+92)end
a.ink(34,g+92,412,3)local m=1+#e.m
for f=1,m do local h=240+(f-(m+1)/2)*70
for p=-7,7 do local E=I((1-(p/7.6)^2)^0.5*6);a.ink(h-E,g+33+p,E*2,1)end
for p=0,32 do local E=p<5 and 5+p or 10-X(p/12);a.ink(h-E,g+41+p,E*2,1)end
a.ink(h-8,g+74,6,18);a.ink(h+2,g+74,6,18)
if f%2==0 then a.box(h-34,g+64,22,28);a.line(h-34,g+70,h-13,g+70);a.line(h-34,g+86,h-13,g+86);a.line(h-38,g+56,h-18,g+63);a.line(h-10,g+50,h-22,g+62)else for p=-7,7 do local E=I((1-(p/7.6)^2)^0.5*11);a.cut(h-4-E,g+64+p,E*2,1);a.ink(h-4-E,g+64+p,2,1);a.ink(h-6+E,g+64+p,2,1)end;a.line(h-2,g+62,h+30,g+46);a.line(h-2,g+63,h+30,g+47);a.line(h-2,g+64,h+30,g+48)end
end
local t=K(I((c and c.n or 8)^0.5*1.2),3,24)for f=1,t do local h=240+(f-(t+1)/2)*18;local ak=c and c.i>1 and c.p>=c.i and f%3==0;for p=-5,5 do local E=I((1-(p/5.6)^2)^0.5*5);a.ink(h-E,g+115+p-(ak and 6 or 0),E*2,1)end;a.ink(h-8,g+122,16,9);if ak then a.ink(h-8,g+103,2,18);a.ink(h+7,g+103,2,18)end end
end
local function b7()local c=e.gig
if not c then a.screen='band';return end
a.header(u.title(u.Cities()[c.c])..', '..a.lower(G(af[c.k][1])),b(' ')..c.n..(c.done and''or b('qğP ')..c.i..b('  5')))bX(72,c)
if c.done then
a.bold(16,222,c.gr>0.75 and b('ùİMJÊy')or c.gr>0.5 and b('Ğ¥ ')or c.gr>0.3 and b('ú')or b('À'),448,28,true)local g=a.wrap((c.say or'')..' '..b('ö  ')..a.dollars(c.got)..b('GĞ˜NTFAÍEV')..(c.up>=0 and'+'or'')..c.up..b(',  ')..I(e.pop[c.c]or 0)..'.',272,444,28)
if c.tour then a.wrap(b('ÀFÍEÕpQÛRåÙsíNEJj[JuGÀrç ')..a.dollars(c.tour)..b(',QAyÍ]AåÎ.'),g+8,444,28)end
a.btn(8,600,464,70,b('Ğ— '),function()z.tx(function()e.gig=nil end);a.screen='band'end)
return
end
local g=218
if c.say then g=a.wrap(c.say,g,444,24,3)+6 end
g=a.wrap(G(aS[c.q[c.i]][1]),g,444,28,3)+10
g=O(g,350)for f,o in ipairs(b_)do local cc=f==5 and aL()and'Â«'..aL().t..'Â»'or G(o);a.btn(8,g+(f-1)*66,464,60,cc,function()x.number(f)end)end
end
local function cs()a.header(b('Ğœ'),b(']ÁL^ Ñ„Ï'))e.pick=e.pick or{n=1,s=1}bX(72)local g=a.wrap(b('ÀæUWrOøWYøPGöQTÍEVNE^Õ[,RÑHÉM óAwEsßd&VSEÕWÌ EßLGôÃdEFÈQZÌ&T.'),220,444,25)+8
local A=aI[e.pick.s]a.btn(8,g,464,60,b('ã@Us')..G(a1[e.pick.n])..' â€º',function()e.pick.n=e.pick.n%#a1+1 end)a.btn(8,g+68,464,60,b('Ğ˜: ')..a.lower(G(A[1]))..' â€º',function()repeat e.pick.s=e.pick.s%#aI+1 until a.year>=aI[e.pick.s][2]and a.year<=aI[e.pick.s][3]end)
a.btn(8,g+136,464,70,b('ì×èCJ'),function()x.start(G(a1[e.pick.n]),e.pick.s);e.pick=nil end)a.bottom(a.back)end
local function bV(n)local s={}for f,l in ipairs(u.Cities())do if f~=n and not l.ghost then
local y;for H,bm in ipairs(bD.listTickets(n,f))do if bm.seats>0 and(not y or bm.fare<y.fare)then y=bm end end
if y then
local ao=not e.last[f]or C()-e.last[f]>=28
local aW=1;for H,M in ipairs(x.halls(f))do if(e.pop[f]or 0)>=af[M][6]then aW=M end end
s[#s+1]={c=f,tk=y,cost=I(y.fare*(1+#e.m*0.2)),fresh=ao,gain=I(x.crowd(f,aW)*af[aW][4]/100/(1+#e.m*0.2))-af[aW][3]}
end
end end
table.sort(s,function(v,y)if v.fresh~=y.fresh then return v.fresh end;local h,g=v.gain-v.cost,y.gain-y.cost;if h~=g then return h>g end;return v.c<y.c end)return s
end
x.routes=bV
function x.go(F)local d=a.person
if d.cash<F.cost then a.err=b('ãdODT ')..a.dollars(F.cost)..'.';return false end
b1.guardLeaveTown(u.cityHex(F.c),function()local S,r=z.tx(function()d.cash=d.cash-(F.cost-F.tk.fare);return true end)S,r=bD.buyTicket(F.tk)if S then if a.person.alive and u.S(a.hero)==F.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=r or a.err end
end)end
local function a8()if not e.on then return cs()end
if e.gig then a.screen='gig';return end
local n,d=u.S(a.hero),a.person
if n and u.Cities()[n].ghost then n=nil end
a.header('Â«'..e.name..'Â»',x.rank()..b('qëøPH ')..e.n)
a.text(16,78,G(aI[e.st][1])..b('qÉNPN] ')..ay()..(#e.m>0 and b('qBITF ')..e.tie or''),448,18)a.bar(106,b('Ğ˜'),x.fame(),100)a.text(16,132,(e.roy or 0)>0 and b('À~NÇéTh ')..a.dollars(e.roy)..b('  õ')or b('Ğ“NEJ:CFÔÆÍEÕp 70KÚ'),448,17)
a.tabs({b('ıø'),b('ş'),b('À'),b('Ğ“')})if a.filter==1 then
if not n then a.wrap(b('Ğ—ÎuRõ H&YC×øGşPouwÍE[.'),220,444,26)else
local g=a.wrap(b('öàHÍEÎAy =õ^ ')..I(e.pop[n]or 0)..b('  100. ')..(e.last[n]and C()-e.last[n]<28 and b('ì ÎuÈ[TLIJ:éÈT.')or b('öy ÎuKTÈBJ.')),214,444,24,3)+8
for H,f in ipairs(x.halls(n))do local M=af[f]a.btn(8,g,464,62,G(M[1])..((e.pop[n]or 0)<M[6]and b('qD=LNTF ')..M[6]or b('qé ')..x.crowd(n,f)..(M[3]>0 and b(' Â·  ')..a.dollars(M[3])or'')),function()x.play(f)end);g=g+69 end
a.btn(8,620,464,60,b('Ğ ø Â· 2 '),x.rehearse)end
elseif a.filter==2 then
local s=n and bV(n)or{}if#s==0 then a.wrap(b('úõ[dzHDOGt MViTw×CYLJwF^R.'),220,444,26)end
local v,y=a.pager(618,#s,5)for f=v,y do local F=s[f];local g=208+(f-v)*80
a.card(8,g,464,74,function()x.go(F)end)a.bold(20,g+11,u.title(u.Cities()[F.c]),250,20)a.text(20,g+42,b('õ  ')..I(e.pop[F.c]or 0)..(F.fresh and b('qBÃQYX ')..a.dollars(O(1,F.gain))or b('qÈ[TLIJ')),300,17)
a.bold(330,g+25,b('Ğ• Â· ')..a.dollars(F.cost),130,18)end
elseif a.filter==3 then
for f,t in ipairs(e.songs)do local g=206+(f-1)*37
a.text(16,g+6,'Â«'..t.t..'Â», '..G(bu[t.k]),290,18)for p=1,10 do if p<=t.q then a.ink(316+p*14,g+9,10,12)else a.box(316+p*14,g+9,10,12)end end end
if#e.songs==0 then a.wrap(b('ÀæfRMDOGĞ›ÏASCOhAB&TÔÕNLAB&TCáJ.'),220,444,26)end
for f=1,3 do a.btn(8+(f-1)*157,512,150,60,b('ù ')..a.lower(G(bu[f])),function()x.compose(f)end)end
a.btn(8,582,464,60,b('ÄFC~NÙq $60'),x.record)a.text(16,650,b('ÀæñpUÜO 3ÊyGĞ‘&ÏAuçÈKPAÍX.'),448,17)else
local g=206
for f,r in ipairs(e.m)do
a.card(8,g,464,66);a.Face.who(13,g+3,0.54,{name=r.n,cid=r.c or 1,fem=r.f,craftId=ai},r.h>70 and 1 or r.h<30 and 2 or nil)a.bold(80,g+8,r.n,240,19);a.text(80,g+36,G(a_[r.i])..' '..r.s..b('q^NE ')..r.h,260,17)a.btn(352,g+10,112,46,b('ÀENÓh'),function()a.confirm(b('Ğ yØFh?'),r.n..b('jÁ,QØ&ÆàHÈRIoh.'),function()x.fire(f)end)end)
g=g+71
end
if n and#e.m<4 then
local s=x.people(n)a.bold(16,g+2,#s>0 and b('òHïLIFAàHÍEÎ:')or b('Ğ‘&VMH ÎuDOwBeõÿSÉhø.'),448,18);g=g+28
for H,r in ipairs(s)do if g<620 then
a.card(8,g,464,60);a.Face.who(13,g+2,0.48,{name=r.n,cid=r.c,fem=r.f,craftId=ai})a.bold(80,g+7,r.n,240,19);a.text(80,g+33,G(a_[r.i])..b(',LIO^ ')..r.s..b('  100'),260,17)a.btn(352,g+8,112,44,b('À'),function()x.hire(r)end);g=g+65 end end
elseif not n then a.text(16,g+8,b('ĞœMHLÿAÍE[.'),448,18)end
end
a.bottom(a.back)end
z.reg('band',{reset=function()e=a7()end,week_end=cz,extra=function()return e end,setExtra=function(h)e=a7();for f,B in pairs(h)do e[f]=B end end,
deal_cards=function(bH)bH[#bH+1]={e.on and'Â«'..e.name..'Â»: '..x.rank()or b('ĞœM:BIF ÅL åÓBëøP*ç'),function()a.open('band',1)end}end,screens={band=a8,gig=b7},})
end
