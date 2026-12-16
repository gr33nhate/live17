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
{{'ûödEÅq*Aë? Ğ•ôëGÈSÊGD^qXrÛEÉõáğ'},'new'},{{'ıhVGÒÉqMÎÁKfJ&XLBÖJV.'},'new'},
{{'ûùCzÄGE@TRUHùAÎÒdËÔğ'},'new'},{{'ûĞ, {h}! Ğ¢    . ù , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜LAÍÉy~AIfhÍËwq.'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúÚI! Ğ¢EzI^{J|JÎ}HÀFDEëRLÙğ'},'warm'},
{{'ûşuÜ~eHĞ•ÔGy=UGOÈfTÍuJUğ'}},{{'ûöZwRHĞœÕå~JC^{|Ì} {oÚ|oÚ}GÕå~MCğ'}},
{{'ûÀihÊHĞ­åKD MAfTèVáğ'}},{{'ûĞ—JDGJDHıt? Ğ¢ÛE]yGqe^usğ'}},{{'ûØÜhCóGES! şFBÄC=CX&XõKCøeğ'},'cold'},
{{'ûĞ–yHĞ¢eI[ÿAoÚBrzAJğ'},'hot'},{{'ûßÒÖHĞ“ê ÿÁ SpVáGÈSğ'},'morning'},{{'ûöN uÜHşeI ÔÄGÎhCàEfËÇÅÓğ'},'evening'},
{{'ûödsÄHĞ›SÊGSÊGAD M+ ËÉGfuÊğ'},'ill'},{{'ûùBhrÔøBVHıBdL? öNBfSVáğ'},'tired'},
{{'ûĞ“ÙMíÑ MLZLHĞœfDÇ*AëtÁ?ü'},'mayor'},{{'ûúGXLDÏ! öAõAZpÚGÈdYSCAÁãSVHùrMSL?ü'},'boss'},
{{'ûùCÖErJ@? öVHĞ“ê f× äGçBQZñDSğ'},'idle'},{{'û÷[y*GBRÁ ÿÁ HöGÑÈAzIÉğ'},'colleague'},
{{'ûıtL? ĞœAÃÑ+RJDCÑŠQAHùàGÖFôDğ'},'kids'},{{'û÷= ÁKV~eH÷pEMÁKuJUğ'},'winter'},
{{'ûöÊXHĞ˜-Mã=BÖôCPdA-ÈLğ'},'spring'},}local bz={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥]~DÉeKDKMZdDJHöpõ MZqÿKõ ğ'},nil,2},{{'ûùLOtTL&"÷Å~Tt^"HĞ¯ {ÅL|ÅL}HĞ¢òIíÍTt^õğ'}},
{{'ûö ÅCÌUCfSH÷KqXrÛEusğ'},nil,2},{{'ûß@BfWGÑÈóUHöWt@IUB@Vğ'}},
{{'û÷,   ("{p}")  õ. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ +eÎøRÊKÛC +ZHÀFóU&^{L|L}  [Êğ'},'idle'},
{{'ûĞ‘× J@dQCàEF:RCGBdËDEYVğ'},'idle'},{{'ûĞ¢diqfOHĞ£D~QZtÅÍJ@qBJo&EAoUÏğ'},'boss'},
{{'ûĞœDN X ÚIYKEÁÓHĞ—XSGtÚOøCå-Èæğ'},'colleague'},{{'ûöãÙs=~eCMM*GÈeCDLHÀusSQIÕ Dğ'},'colleague'},
{{'ûö irNPïBzGTtBMÉeHĞ¢ÁKGÎõKDÿC[YU~Uğ'},'crisis'},{{'û÷èroTZ DÛyGÈ@TÇìÚUHĞ–LGÑÈ=XWğ'},'boom'},
{{'ûĞ£SÊGMñPÚHÀ@+ Sï]GBPKÁ JÒ+GÈVğ'},'old'},{{'ûĞ¯  {Á|}   {w},   . ù   õ ü.'},'young'},
{{'ûĞ¢iøÇÍÃÅHĞ AMKÁGWZBîCÛEÌU&Cäğ'},'old'},{{'ÀThÍWIAJThÍÁ JÑ„õ.'},nil,3},
{{'ûşQõHÀWèVáHĞ§ÈKJTPğ'},nil,4},},town={{{'ûĞœÑ {m} uÿÍİŞÔøHĞ£ÔødKîCÔÏG× Xğ'}},
{{'û{c} ê =Û&ÁI[ÜG[ÏLCQõK]ğ'},'small'},{{'ûö Û+ êCCPHĞ¯ YXd{MÁ|MÌ} seUGe^ìôBÓÚOğ'},'large'},
{{'ûØY KÃzHÀVAuÅÆIAòô[wğ'},'plant'},{{'ûĞ£ XRÁ z&WG^AMGÈh=ğ'}},
{{'ûĞ›ñqÿAuhÍzU:R YXZğ'}},{{'ûßCKEW@HĞ¢òIÔøBĞ‘W@XHßSCLøğ'},'old'},
{{'ûö JCUh^óH÷ëJ^iQGAEUGÈÖYK=ZÛÄğ'},nil,6},{{'ûĞ•ô@SCMÚI{c}GMDCFéNsAB+HĞ¢ÛEfMğ'}},
{{'ûĞ“ {w}? Ğ‘ . ı ,  , õ ü.'}},{{'ûö ÌT T~Êø É~ìÏHĞ¥]CJJõKtÊÚ+qÆGİLUCKrİD+ğ'}},
{{'û÷èRÁ ]VHşCÊPÄCZVdDLAÔ=ğ'},'crisis'},{{'ûĞ“ê JDÁHöNB{o*á|o*} E]C+~A{p*á|p*}ğ'},'boom'},
{{'ûùCÃuqÙMqÑÉGÒÑ„XIqàE+BVKÛEÏğ'},'mayor'},{{'ûĞ›V+ K]HĞ—~åC]GÒÑÈXEVğ'},'summer'},
{{'ûÀEÙeAqXrC]&Jë^AëGE@]RC×KÃuYğ'},'autumn'},{{'ûùàEêHĞ¢üHĞ­ÈBÔX^æ.'},nil,4},
{{'Ğ ÆÍ[LÑ„VCÌí]ÎGAMZ[+Z [Á "ÏKK*B^ÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£ ÑB{m} Uh^HùBTäCeGJÇQZyGMÑ+qJhõKğ'}},
{{'ûĞTIAOtfJZihõH÷  M qYUEFdpäGBqÉEAğ'}},{{'û{o}     {w}. Ğ¢. Ğ›õ  ,  ü.'}},
{{'û÷]RÅ ìOHúÒMË*EoçSHĞ¢òIMÚGÁ ÑÈìOğ'}},{{'ûĞ£SQOøBAËLBFH÷ÙsAäÕÆIdAJGÊôdLğ'}},
{{'ûĞ¯ãVe fõõHÀÑ+qCYíJ AOPQUğ'},nil,6},{{'ûÀLíXÍÁGÒWSHĞ¯ {Xõ|Xõ} eGPEÅõğ'},nil,3},
{{'ûĞ“ZpÚGdAeHĞ¯ {TL|TL}GÈJHùCÌYSğ'},'rich'},{{'ûÀEhrYKGÈÅHĞ¯ @V{*|*}&ÈÅGåKXÅïAYSğ'},'jail'},
{{'û÷pEÚIÖpHıPZRÒED @T A=oU~õAtVğ'}},{{'û{o} {|} ,   . Ğ¢ Ñ   õü.'},'small'},
{{'ûùBoYC=İè&BsBJäHĞ—PEqæpBòIQÁÄ~opğ'},'plant'},},complain={{{'ûÀOõHĞœfRAo@HùVGMSGÏA^@^dXõğ'}},
{{'÷VGfòhHÀY y=ø WBMYÍhã.'},nil,4},{{'ûĞ­ÈOàHöKÃMoË+ YqEîGBdAåBusLğ'},'old'},
{{'ûşNSÊHĞ¥îCM=ÅOñÿÁ OàEfìLGB îCÛEòSğ'}},{{'ûĞ—XVGÈMV? öPïAO+qOàEfTÇAğ'},'tired'},
{{'ûşeAìHúAõKGÈ× O fÌÍAMD]Oğ'},'poor'},{{'ûöKòIdzÄHÀi×CqXrLÚGÏALõáğ'}},
{{'ödLZLÆIhøÇÕHÀ@+ høÇÕKLZLÆIhHù.'},nil,3},{{'û÷ë=KàHùCJGBqÅ+GyBoIËóSğ'}},
{{'ûĞ›SïXGBfJTPHßTÇVGyBMJSÊğ'},'ill'},},praise={{{'ûşBÕRüGBÓ{|} MJÍ]O.'}},
{{'ûÀJÎ? ÀZpSCAÁ XLOğ'}},{{'û÷HĞœfëyEfZp*Ar MGTt^{ÖL|ÖL}  × iTğ'}},
{{'ıJ=VGFÍçGMOVGFÍUh.'}},{{'ûödÑÈw ZpSC*A^àY^òÖ{|}?ü ùEUGÈìÚU.'}},
{{'ûĞ ATtÉäüHùEMThÍ îCru D].'},nil,2},{{'ûùy=ø-ÈQZtrÌo!ü'},nil,5},{{'ûĞ¯ {oMõ|oMõ}HĞ£ e^ëäãZ tzG[qPVğ'}},
},}local aH={work={{'ûşhCfEJ@HĞ¯ K=Á ÛEÈ{@á|@Ì}ğ'},{'Ğ—hÍëtoJSQUGÈhVCu.'}},town={{'ûĞ“ê TtêHöddÿÁ EMYqË*ğ'},{'ûĞ§ÈKuîP? úÒzG@Sğ'}},
gossip={{'ûĞ¯ Eõ BU~fZpõHĞ˜RÓ fZVõ&[FTğ'},{'÷@iKëGÈÖRMXVCFUCÅ.'}},
complain={{'ûúGfXHĞ¯ãõB{ìÁ|ìÌ}RÊQSáGBf[MAEhwqXDFOõğ'},{'ûöCëtüHßZp oÜáGTtÌñ[us.'}},
praise={{'ûĞ§Èh ÕU?ü ÀLBÅLBÛEî.'},{'ÀiÿihVá&ûöRNBÈCÓCZp*Ağ'}},life={{'ûßÒh ëyCPHĞ˜ MU&fMJğ'},{'ûĞ Y*{á|}GJ@õHÀYFUDA^Ïğ'}},
}local bt={{'ödJTLAEîTG@p~O èdAİLïrÔORw=.'},{'ödJTLGTtIMLBÃ [çNBAÖJBZÁ.'},
{'öduJ*AÑJG@p~@ÜhÍİ UOøÓA^U.'},{'ödJTLAEÜTGq@]EÜBFBDæGwRJôÙs.'},
{'ödJTLGTRJ ËÆL ÛUqMyGBMy~TLïoÚ.'},{'ödJTLAEOTG@p~ÑyU* [TéÔT.'},
{'ödJTLGTtB Zp*ÆIEøeCAuBİLÆIZÛÄ.'},{'ödJTLAED]G@p~JãÌ ëtGÈàEÖ=ôzCED+.'},
{'ödJTLGTtUuJ=ø @L zIÓZÉH÷ÓZ  DCEhOõ.'},{'ödJTLAELJG@p~SL Zø AtqXÁ =İ.'},
{'ödJTLAEMUG@p~* yDõ [ÖFDGAÔeKÖFrfÎ.'},{'ödJTLGTtM× ML [AAìÁ åÒEJÆOõ.'},
}local bv={{'÷ÁïEÁ AËKMpŞ^Ùs.'},{'Ğ¥ÍëGÈ[çfÎÍÜT.'},{'ûØ! Ğ“CTJÎ? ùR@Go{|}Hşh~ÿÁ Jğ'},{'Ğ¥TVHúKëyEQZñÑÈZø.'},{'÷ÁïN× ÕGPEw Q+.'},
}local bA={{'Ğ¢XH÷UGTtqÙs~äK.'},{'ûĞ M+?ü À@+ fHĞ­ÈA y=ø.'},{'ûĞ—XõHĞœfÑÈs JTLHúíåCfQğ'},{'öÔEVïMZU~Ôø.'},{'ûĞ£ e^ët^NüHùQZEÖ.'},
}local bw={{{'û{Ğ Y*á|Ğ Y*} ^GB=HşLC =~Af{L|L}GAOàGÉp z&q[pğ'},
{'ûĞ¯   {w}. {À|À}  õ,   ü.'},{'ûùrqPNAEwFHĞœe^LAV =GMñfÎõğ'},
{'ûúø @QGud^{DL|DL} T+HĞ£ãÙs~ôÉCÌÄğ'}},{{'ûö WYİA{NL|NL} WHĞ£VQAGFCYUHĞ¢@GGåC+Ùsğ'},{'û{÷uJõ|÷uJõ} ZøHùCÊ&qe^zIJTğ'},
{'ûÀEÏÊe q[æçHĞ Be^XÍAfæÏSáğ'},{'û{Àõ|Àõ}épHö Ms= GEËCòÏğ'}},
{{'ûúXd{|Ì} ÇBpHĞ‘*ÍÃT=GwYéÉHĞ˜ MÁ HşE M fXõG{É|É} ^*A{Ä|X}ğ'},
{'ûĞ‘ qe^ÉGYW* = AËLHş= fLyHĞ–LyGÈíVGÈLyğ'},{'ûúíY dQAYqæH÷  M ^{hõ|hõ} æGÒLğ'},
{'ûĞ¯ {pQ|pQ}G{åÕ|åÕÌ} AYíJ {ÖDL|ÖDL} [uJOH÷uJOCDJ=ğ'}},{{'ûĞ•DI{QZ|QZ}G@]q^E M qÆHùC@JõHÀNtDL ]ğ'},{'ûĞ‘JKfJZihÍEU~ÚIVHĞ˜-BzOøHĞ›zOøBÎÒOÌğ'},
{'û{Ğ‘õ|Ğ‘õ} ^YU&ÈÁ îCGB^{ËL|ËL}ğ'},{'ûöJãTL NáHĞ¯ {Nà|Nà}&t=qÛCfğ'}},
{{'ûĞ¥qHùÛGudALAAOÈfSLğ'},{'û{úÌhõ|úÌhõ} [+ RYHùyeE[ÜøHÀÙqMñ[Üøğ'},
{'ûĞ•ôÈEU~SáG@BÏÁ? úGJÎGîCJL Eğ'},{'û÷TqTtÉ&^{èDÔ|èDÔh}HĞ¢ÛEGBÈÌÚğ'}},
}local b4={0,18,32,46,60}local az={{{'û÷TSCzU&eA*AMy?ü'},{{{'şeHÀy~^åBçõ'},3,{'ûÀy~fËÎõHĞ—PEÎõKMåUğ'},nil,'56','1'},{{'À'},4,{'ûĞ˜ ^ët{L|L}HÀ@+ ËBÜğ'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? Ğœe^uÒfJhõüHĞ˜ JThÍEJ.'},nil,'3'}}},
{{'û{o} Á   õ:  . ÷?ü'},{{{'÷ÌÊGAfMs'},4,{'Ğ§N× =Åõ CAKÃìHöÓ òsõKø.'},{satiety=4,mood=3},'15'},{{'÷XLBMSCp'},5,{'÷SVHĞ‘s=VHĞ‘ÌYS.'},{craft={11,1}},'24'},{{'÷ ÁJAfhÊ'},1,{'ûĞ“ÉDÒdÁHùGVGAUğ'},nil,'4','15'}}},
{{'ûúWSC? öNÕGyBySïHĞ˜ôyBySïğ'},{{{'Ğ‘'},7,{'Ğ—KóÕïN× AGGw .'},nil,'12'},{{'şhCËÏ'},6,{'ÀFôuGPEZp*.'},{energy=-4,mood=5},'35'},{{'ĞœfÓ+qÕe'},-2,{'û÷JsÔÏüHĞ£YKM IJEAr].'},nil,'4'}}},
{{'ûıtM-hwG{m} zÄ~Ñ?ü'},{{{'Ğ§zÄGXÛEõÍMWV'},5,{'÷ÁïAhVá.'},nil,'56'},{{'öpVGTR'},2,{'ûĞ¢! ÷edqXråäGBAWDğ'},{stress=2},'3','4'},{{'Ğ¯ EMSCfZpõ'},2,{'ûĞ£UH÷çUGÒUğ'},nil,'24'}}},
{{'ûĞ£ e^ÔO~*ÍÃPHÀÊBÉDXGÒÑ„Í]ğ'},{{{'Ğ˜!'},7,{'ÀÌLAu:RdX ÊG{|X} X øX.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ éÑ„ÍAJq+'},5,{'Ğ¢tAÅLHĞ¤L XÍÑ„Vø.'},{satiety=12,mood=5},'35'},{{'ù õõ '},0,{'ûĞ˜ RGGåğ'}}}},
{{'û÷íÍFŞWqAMAÃøHĞ§ÈwqTP?ü'},{{{'ÀDISáGø OçBfeVá'},6,{'Ğ§N× ÊøãíæÍoÎAGAÊI+ XÍF.'},nil,'14'},{{'ÀDIMËVGÉA='},4,{'{ú|úX} ohVá&ûöKA@ø ~ëtZp*HÀJÎGíLáğ'},nil,'2'},{{'ù Á '},-3,{'ûöNUHĞ¯ AJL{|} fEÅğ'}}}},
{{'ûĞ¯ KDA{XÆL|XÆL}HĞ§VCDFäHÀFz?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„BBYXGÒÆe.'},{mood=4},'1345'},{{'Ğ›CÎCMSPG^Ìo'},4,{'ÀNtrD&OàEfJuJGÒJÏ.'},nil,'4'},{{'Ğ¢ÛEfD'},-4,{'Ğ›DtÌhVáRVóEAÆoÍXàÎ.'},nil,'2','15'}}},
{{'ûÀ@N{|} yQÁHödfXY*? ıi=ÖGryğ'},{{{'À+IMÆP'},8,{'ıQÁtLéOøHÀwGfuîÎVá.'},{energy=-6},'126'},{{'şÇ$2 ['},8,{'Ğ‘NÁGJ=ÍAoÆhÍW [D=.'},{cash=-2},'1'},{{'ùCXY*'},1,{'û÷ yGZpõHĞœVGãÓ Áğ'}}}},
{{'ûöKTSGowRRÁ ÑÈÅV? öDÁGSGSVğ'},{{{'Ğ¥Gudå-ÈİLÙ'},6,{'şWEWSHûĞ¥]~@VHĞ¯ {J|J}ğ'},{mood=3},'124'},{{'À'},4,{'ûö@! Ğ˜ãNøCëtğ'},nil,'26'},{{'÷  õ'},5,{'şLCVCzHĞ›àCfDLGÒDLEÊQ.'},{stress=-6},'35'}}},
{{'ûÀ+VC=DATÑ„? úíLeäHùB] ÑëCD=KÛğ'},{{{'ùÁ'},9,{'Ğ¨TÑ„ =ÔHĞ›zOøBMDJLBJU.'},{energy=-14,mood=3},'25'},{{'ùÁ ÉñB$3'},6,{'Ğ“ÉtM TÑ„ YU~Éy~AM@Q [hru.'},{cash=-3},'6'},{{'÷[WS'},-2,{'ûĞ£ TÑ„BåüHùÊÁKY{|}.'}}}},
{{'ûÀJÎGÈdÿVCPõ =z? Ğ˜ôOHĞ“êãMSğ'},{{{'Ğ˜ÿ õ '},5,{'ØBu Ñ+ XÍïÔøHĞ¢AAîCuÅÆ.'},{mood=2},'16'},{{'ĞœfAët]'},4,{'ûöCëtZpÚHĞ M+ MçõKpõ èçğ'},nil,'4'},{{'Ğ­ÈdsÌV?'},3,{'ıVGÁáGUBTV.'},{mood=5},'35','4'}},'alone'},
{{'ûöRsIXLOHÀÁ ÄCZz?ü'},{{{'ùCËÎõ'},6,{'ûØMOüHĞ˜ JBoMXV.'},nil,'124'},{{'÷ËrLeäGNq^'},5,{'÷ÁáGAM-ÔødòIMpV.'},{mood=3},'356'},{{'ödEoP? ÀZi'},7,{'ßZpRQ ÅÄHödLGCqõ~Á.'},{stress=3},'26'}},'boss'},
{{'ûĞ•ôRdDLAÑFGràEdXL?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢wÒqXGÑÈÖRNUHĞ“Wr~zğ'},{fame=1},'126'},{{'÷ã&M doP'},4,{'ûĞ¥@Iå-ÈzU!ü'},{mood=3},'35'},{{'ù  '},3,{'ûöKëäCAÕÄHĞ–LGOyBfÌõáğ'},nil,'4'}}},
{{'ûöJAQKFŞçSG[QKFŞJHıEP?ü'},{{{'ö'},4,{'ûĞ¯ {á|Ì}GÈdëtTVüHĞ“KF.'},{craft={12,1}},'2'},{{'Ğ–e&[Ô'},5,{'ûĞ˜ FüGÌVï{|X}.'},nil,'135'},{{'úGENs'},4,{'ÀEÁÄ ]GE=ÁÄãwH÷Dw.'},nil,'6'}}},
{{'û÷Jwéä? ùBNÊHĞ˜NÊ&MWÌJğ'},{{{'Ğ˜JwRNÁ'},3,{'À^BèHúCD]duÑŠ*A^MsSQ.'},{mood=5,energy=-3},'246'},{{'À'},6,{'ÀusBët]GÈh LhõKèõ.'},{satiety=5},'135'},{{'Ğ¯éoÄCfJõ'},1,{'ûĞ¨ä? ĞoÄ?ü úõïÎCä.'}}}},
{{'ûĞ“ZpÚGÍWYX^HödFBoÔ?ü'},{{{'ØGqMÅSá'},8,{'öF RreCFÃAÛCÉ.'},{cash=-2},'12'},{{'ĞÏIfoÁÕ'},2,{'ûĞÏIæÍîCNÁüHşÁKBMX.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀiSC@BÔğ'}}},'autumn'},
{{'ûĞ¯ {æ*|æ*} WSáHØJHĞ˜ôXÇàPHĞ§ÈDJ=?ü'},{{{'ùCÛÊI× o'},5,{'÷SÍoHØr@iKÃ@VHĞ eEàP.'},nil,'24'},{{'Ğ£ÛÊGIYX'},4,{'Ğ§N× =Åõ {|X} [+ CzGÒrpR+.'},nil,'15'},{{'Ğ‘àÇz?'},7,{'şuLAETOHúJÒÔ.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£ÎGÛEfVğ'},{{{'Ğ£ŞÊÚ'},6,{'ûödîÄ~øHØYSCèÿğ'},nil,'1356'},{{'÷TÇTtz'},2,{'ûĞ£LüHĞ¢wJBÃ+PCÎÍ[J.'},nil,'24'},{{'Ğ¯éÑ+ fJJõ'},3,{'ûĞ£Ä~@VHöGXSGePğ'}}}},
{{'ûĞ§ÈRdô pÿàE+?ü'},{{{'Ğ›õGM+ çe'},5,{'ûÀJ*UHĞ¯ d{|Ì}ReCAõ I{LQ|LQ}ğ'},nil,'126'},{{'ú'},5,{'şÍÊINHÀFÿVïoÏ.'},{mood=2},'45'},{{'ş'},2,{'ûĞRKAzÄ~QZğ'},nil,'6','1'}}},
{{'ûödfNBìOÆHödËÎLAfàEC@ğ'},{{{'Ğ˜ Á?'},5,{'ûş]HĞ¯ {pZLá|pZL} EBAf{ÖLá|ÖL}ğ'},{mood=4},'356'},{{'À'},4,{'ûùàHıKİLïZWeğ'},nil,'14'},{{'÷dteÓ'},3,{'ûı ?ü'},nil,'2'}}},
{{'ûĞ¯ãL{|}Gh QàyHöSCqWÌFG@ÎSCyÎ-Oğ'},{{{'öÚIAMÌYS'},2,{'ûĞ¢ÛEÓC~fZpSğ'},{cash=3,mood=2}},{{'ú'},6,{'ûĞ“pHĞ¢B@IMüHĞ˜ DKëQç.'},{satiety=25},'24'},{{'úõ'},7,{'ödòWWAFhHşWÌdzÄ.'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûşVAJhõG@çBNïeHĞ§ÈdÏ ZpS?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ åHúAfóÚ&BJ@VGB= Vğ'},nil,'2'},{{'Ğ˜ '},5,{'û{Ø|Ø}HĞ¢NOCqe^zGËøeZ Vğ'},nil,'14'},{{'úKsAĞœ]o'},5,{'ûĞ LAKy?ü'},{mood=4},'35'}},'kids'},
}local bx={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}j.LIKE=bx
local b5={{'work',{'ú '}},{'town',{'ú '}},{'life',{'ßËŞEO'}},{'joke',{'À'}},
{'gossip',{'Ğ§ÈZpKõ?'}},{'complain',{'ÀLZPá'}},{'advice',{'÷ËŞZV'}},{'praise',{'÷TÇìÚU'}}}local b2={{'Ã]w '},{'TtuU'},{'Á'},{'  '}}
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
if V(i.slot,C(),2)==1 then ad.record(E.id,'jobs',b(' $')..aw..b('é=Åõ'),i.name,false)end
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
if d.energy<4 then a.err=b('ödÔ+ DLA^JZ].');return false end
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
elseif m>=5 then j.line=b('ödîCXVCÑqIMAXDH÷ÇÁ JÒìÚU.');am=4
else j.line=ax(aH.life,i);am=m==0 and 1 or 2 end
aG(d,3,-3)elseif ac=='advice'then j.line=j.advice(i);aG(d,2,-2)elseif R==0 then j.line=ax(aH[ac],i);aG(d,-1,1)else
local bR=ac=='gossip'and a.Events and a.Events.news
if bR and N(4)==1 then j.line=b('û÷? ')..bR..b('Â».')else j.line=ax(bz[ac],i,as)end
if ac=='complain'then aG(d,2,-9)else aG(d,4,-3)end
end
if am<0 then cf(i,-am)else
local H,ao=aa.bond(i,I(am*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not ao then a.err=b('÷àYRdîCÔ*Æ&LCËDEìÚÄ~JZp.')end
end
if ac=='gossip'and R>0 and j.other and N(8)==1 then
for H,w in ipairs(ad.contacts)do if w.name==j.other and w.cid==i.cid then w.trust=O(0,(w.trust or 14)-3);j.said=b('ßZp Á EåGE+ Zp*&')..aU(w.name)..b(' -3  õ.')end end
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
local d,aK=a.person,v[4]if aK and(aK.cash or 0)<0 and d.cash<-aK.cash then a.err=b('ùCPÍ=.');return false end
return z.tx(function()local m,as=v[2],tostring(i.tr)if v[5]and v[5]:find(as,1,true)then m=m+3 end
if v[6]and v[6]:find(as,1,true)then m=m-4 end
local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)local cw=aK and P.fx(d,aK,{n=i.name,f=i.fem,c=i.cid})or''j.said=nil
j.line=j.fill(v[3],i)..' '..b('ş ')..(m>0 and'+'or'')..m..'. '..cw
j.ask=nil
return true
end)end
local function cd(i)local d=a.person
if d.energy<10 then a.err=b('ùîÒ@^d10 YFD.');return end
if d.learnDay==a.elapsed then a.err=b('ùBàY^FZ PS.');return end
if not a.Week.spend(60)then return end
d.learnDay=a.elapsed;d.energy=O(0,d.energy-7)local ch=J.gainCraft(d,i.craftId,i.trust>=55 and 3 or 2)local Z=a.Jobs and a.Jobs.current
if Z and Z.craftId==i.craftId then Z.weeklyPay=a.Jobs.effectivePay(d,Z.basePay,i.craftId)end
aa.bond(i,5)j.said=nil
j.line=J.craftName(i.craftId)..': '..(ch or J.craftLevel(d,i.craftId))..'/100. '..({b('ûĞ TAoMXGfWZğ'),b('ûĞ•ÿÁ JHĞ˜ ÿÁHöKòIMAfDUğ'),b('ûıÈ^ët*? ĞGÑÈRJğ'),b('ûĞ˜M*? Ğ¥]HĞ­ÈX^MèG[M×Xğ')})[C()%4+1]
end
local function cg(i)local d=a.person
if d.cash<4 then a.err=b('ù $4.');return end
if not a.Week.spend(60)then return end
d.cash=d.cash-4;d.satiety=K((d.satiety or 50)+32,0,100);d.mood=K((d.mood or 60)+7,0,100)local H,ao=aa.bond(i,13)
local bU=a.Items and a.Items.weeklyRoomRent(u.Cities()[i.cid])if bU then ad.record(i.cid,'rent','$'..bU..b('/'),i.name,false)end
j.said=nil
j.line=not ao and b('Ğ•ÿÁ YíusHÀiÚUGÒÉBBeIfÖJDÍh.')
or({b('÷ QAWèGE+MCM*.'),b('ÀÙÅABus+ Au*GTtÁKê.'),b('ı@VdTLÆIJUEJJHĞ‘Ûõ D*Ah.'),b('ûödPS? Ğ¢BAFğ')})[C()%3+1]
end
local function cb(i)local d=a.person
if C()-(aa.helpedDay[i.name]or-99)<14 then a.err=b('Ğ­åKÉ =ÎÒh MHÀYSCq=Å.');return end
z.tx(function()aa.helpedDay[i.name]=C();d.hasRec=true
if d.cash<15 then d.cash=d.cash+12 end
a.log(b('ş'),i.name..b('&Î[æ+eÎø.'))j.said=nil;j.line=b('ûş^ÉBfLyHĞ—ÓWõãZyüHĞ +eÎø^R.')
end)end
function j.give(i,k)local L,d=a.Goods,a.person
local f=at(i)if C()-(j.gift[f]or-99)<7 then a.err=b('úíMÎFé=ÅõGXCÑÈîCMç.');return false end
local R,bi=L.liking(k,i.tr)
return z.tx(function()if not L.take(k)then return false end
j.gift[f]=C()local m=R==0 and-2 or ah(18,I((5+bi^0.5*2)*(R==2 and 1.4 or 0.8)))local w=ad.addContact(i.name,i.role,i.cid,0)w.trust=K((w.trust or 14)+m,0,100)j.list,j.said=nil,nil
j.line=j.fill(R==2 and{'ûĞ­È=? úçBd{L|L}!ü ÀYFtDK[UCzEAMÏJhõKtİ.'}or R==1 and{'û÷GfD*üHÀEÌoRU&D*GÒÒEAÉ.'}
or{'ûĞ..HüHÀYFtJõKÃTÑ„GCîCKëäC.'},i)..' '..b('ş ')..(m>0 and'+'or'')..m..'.'if a.Family and a.Family.p and a.Family.p.n==i.name and m>0 then a.Family.p.love=K(a.Family.p.love+X(m/2),0,100)end
return true
end)end
local function a8()local i,d=aa.selectedNpc,a.person
if not i or not d then a.screen='place';return end
i.trust=aa.findTrust(i.cid,i.name);i.tr=i.tr or 1
local aq=j.moodOf(i)a.header(i.name,i.age..b(' . Â· ')..i.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,i,aq==1 and 1 or aq==4 and 2 or nil)a.bold(134,72,aa.friendTier(i.trust),220,20);a.text(360,75,i.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,X(328*K(i.trust,0,100)/100),8)a.text(134,120,i.trait,332,18);a.text(134,145,b('÷ ')..G(b2[aq]),332,17)
a.text(134,170,i.place..b(' jLAEO&')..(j.known[at(i)]or 0)..'/5',332,16)local g=210
if j.said then g=a.wrap(j.said,g,448,22,3)+4 end
if j.line then g=a.wrap(j.line,g,448,25,j.said and 4 or 6)+4 end
if j.ask then
g=a.wrap(j.askText,O(g+4,300),448,26,5)+10
for f,v in ipairs(az[j.ask][2])do a.btn(8,g,464,58,G(v[1]),function()j.answer(i,f)end);g=g+64 end
a.bottom(function()j.ask=nil end);return
end
if j.list then
local s=a.Goods.gifts()
a.bold(16,366,b('Ğ§ÈMÎS?'),448,20)if#s==0 then a.wrap(b('şŞ=àHıÑ„VGøVGOAA×ÅAËÎõKÃXGÃT+ êCÏ.'),396,448,25)end
for f=1,ah(8,#s)do local o=a.Items.def(s[f]);a.btn(8+(f-1)%2*236,396+X((f-1)/2)*58,228,52,b(o[2],o[3]),function()j.give(i,s[f])end)end
a.bottom(function()j.list=nil end);return
end
g=366
a.text(16,g-2,b('ßZpGMè:'),448,16)
for f,p in ipairs(b5)do a.btn(8+(f-1)%2*236,g+19+X((f-1)/2)*49,228,44,G(p[2]),function()j.say(i,p[1])end)end
g=g+219
local ae={{b('Ğ£SïwÊ'),cd},{b('ú Â· $4, 1 '),cg}}if a.Goods then ae[#ae+1]={b('À...'),function()j.list=true end}end
if i.trust>=55 then ae[#ae+1]={b('ÀFŞMÿ'),cb}end
local aA=a.Family
if aA and aA.p and aA.p.n==i.name then ae[#ae+1]={b('÷'),a.go('family')}elseif aA and aA.canCourt(i)then ae[#ae+1]={b('÷ÎOCj2 G$4'),function()aA.court(i)end}end
local E=#ae>4 and 152 or 228
local bg=#ae>4 and 3 or 2
for f,v in ipairs(ae)do a.btn(8+(f-1)%bg*(E+4+(bg==2 and 4 or 0)),g+X((f-1)/bg)*49,E,44,v[1],function()v[2](i)end)end
a.bottom(function()a.open('place',3)end)end
local by={{{'û{h},   õ , Ñ  :  ${a}. ş  õ õ,     . ö   ü.'},
{'ÀiÁ UõGÁKçHûĞ—HöCJH${a}GA^UBQZHúÎ N× C=ÅGfÓğ'},{'ûı]BoWQGB[qXrp*øBAJNHùBVNXBÕÒ${a}GN× C=ÅAJSõğ'}},
{{'ûĞ¥RD* wYí[zOøHĞ§wYífLVáGB^fHùîe L ${a} [C=Åğ'},
{'ûĞ›+ NKADÉeG× O ^ËDEQZéÑ„H${a}GAÖçõHÀpá?ü'}},{{'ûùõãÑŠLBÜHö +ã&KÃêHúRYUGVCÉAA${a} [Ïğ'},
{'ûÀIJL*GVAKÃHı zGÔ[zGÕdÉAA${a} [Éğ'}},{{'ûĞ¢ÁÿBò×VHöÿ~AÏoGAT~pt"İ]UGÑÈÓÚ"HùîdÉAA${a} [Qàğ'},
{'ûı* OUHşÁÏGM+qÈVÁ~ÑëH${a} [wAAYqÉTGAMI=D?ü'}},{{'ûØBq[ÑoeGBqe^XHÀİIBe? Ğ¢NÚIC${a}GfXğ'},
{'ûĞœe^MLAVQw [hGBDN ZpS&"Ğ–OÊIRÙÊe"HÀYOG? Ğ­È${a} Ïğ'}},{},}function j.request(bj,bI)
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
local a2={{{'ÀFArÜT'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  õ'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'ùñBDChHĞ–ÏKË.'}}}},
{{'ıÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ù  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'ıÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢JU~è'},0.1,0.2,2,0,1,1,70,{'ùNd-9GOKÃ&YFDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'ı]ñyÑ„V'},0.4,0.8,4,1860,1,2,75,{'ş . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ— XMO E.'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘ '},1.2,1.0,5,0,1,2,65,{'ù -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'ıæT^XDT'},0.8,0.7,3,0,1,1,70,{'ùNd-20G]C-4HĞ£F DU'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'ùEfXÙIdA$3.'}}}},
{{'Ğ¢tAÉT'},0.2,0.3,3,0,1,1,80,{'ùNd-10G]C-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ıæäCM'},1.6,3.0,14,0,2,1,70,{'À+ àC[15%HÀNõ =Åõ '},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—~æCWVHĞ›V+ K× Å'},{k='keep',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{'öVN ìN*RqqAÁé=.'}},made={9}}},
{{'Ğ¨Á '},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'ùNd-1é=ÅõHĞ›õKİPáéİ'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—KİLáéî~ìHĞ•qÓ .'}}}},
{{'Ğ‘ '},0.1,0.8,3,0,2,1,55,{'ö   +4  õ'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{'şA*AYW'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§õ  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘SeÄ~Xp'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'Àp×LÆGMñ*AÖVI.'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ù +3  õ,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷ÙsAMDLAÃëHÀ@+ fÃë.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ş:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'ßìÁO'},5.0,14.0,30,1926,3,1,55,{'ş:  +3. ù:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ş:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨ '},9.0,25.0,38,1870,3,1,50,{'ş+&$2.5é=ÅõGYFDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'ùNd-2é=ÅõHÀFÜÇuU'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœKÃwIYZ KæÁñÙs.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  õ, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤@JKJÔHöp MLéTGÒT  RJ.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'ş+&sBC[$1é=ÅõHĞ‘hVGV'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'ÀiRÕHĞ‘FI@JDÁ.'}},made={16,15}},1975},
{{'Ğ¤çép'},3.0,10.0,4,0,3,1,55,{'ş:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤çrF* ÔDHĞ“ZpÚG-BÏTHĞ˜ô-Bh.'}}}},
{{'ı  '},3.2,9.0,2,0,3,1,40,{'ù -3,  +3. Ğ•  $0.7  õ'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'ıKÃAèBUAMO EhU.'}},lose={1,{'ıKÁ EÅÓHıBóÁáGfTL.'}}}},
{{'ùÉÄCè'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›õ '},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'ö WCË*G@p~èHĞ§Z îCf.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  õ,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'ÀLAMHĞ›ÖHÀF~åC Ö.'}}}},
{{'Ğ +éÁ +'},1.5,2.0,5,0,4,1,70,{'ù +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷pOt=@Z'},0.3,0.3,3,0,4,1,60,{'Ğ¨ õ ÿ: +20%. Ğ— 12  õ'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷ÓSQIVZY'},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  õ, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'ş+O~O'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ù   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷Y oyU'},1.4,1.5,12,0,4,2,45,{'À +1  õ, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'ÀZeX^O'},0.7,0.9,5,0,4,1,60,{'ı +1,  +4  õ. Ğ‘õ '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷ EU+qæøqìÙIM]O.'}}}},
{{'Ğ£OtÑiT'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  õ, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'ödËó*AÌqEXOAÔU.'}},made={23}}},
{{'À'},0.3,0.4,3,1850,4,1,65,{'ßThÍEãÙsO ]Î'},{k='now',fx={mood=2},guide=true}},{{'ĞœDBpBĞ¤T'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ş   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœDBTLIJyHĞ¥]GDy.'}}},1962},
{{'ö'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  õ, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£MySQÄCTÔ'},0.1,0.1,5,1860,5,1,70,{'ùNd-25GYFDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'À]tYFD'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘  '},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'ßCòPä'},0.2,0.3,2,0,6,1,80,{'Ğ¤Êä~É&Nd-2é=ÅõG12 =Å'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ı Ñ„'},0.4,0.4,6,1900,6,1,60,{'ùõ æCJÚ'},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'ö   +5  õ. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢NrÕ ÕiHĞ­ÈôàEMsOCZ.'}},made={22,16}}},
{{'Ğ‘ÍøVZ'},0.3,2.0,2,0,7,1,70,{'ÀYFHĞ§N× =Åõ oV'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ş :  +6. ö   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„]h^èT'},0.3,0.6,7,0,7,2,45,{'ÀYFt^ÏHĞ¥ÉT'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§ñJ*I[èDHĞ§ÁG=U.'}},made={17,25,16}}},
{{'÷NX^F'},0.1,0.1,30,0,7,2,40,{'ş . ú +8%. Ğ— '},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘FIJDàÕÌHĞ˜ôÁ JDàÕÔ.'},city=2},made={5}}},
{{'Ğ›@NÄ~*V'},0.0,0.0,2,1860,7,1,80,{'öÜhÍT~sHúÒÙs'},{k='now',lottery=true,fx={}}},{{'ÀPÄ~O'},0.5,0.6,3,0,7,1,100,{'ĞœzX^pİHö É ]Î ]'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“ÔX^DT'},0.2,0.3,2,0,7,1,100,{'ĞœzX^pİH÷ÙsAÁ fõÚ'},{k='gift',n=200,g=1,like='35',here=1}},{{'ı '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'ıÉUR]O'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ ×X^PT'},0.6,1.0,8,0,7,1,100,{'ĞœzX^pİHĞœDJ JSá'},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ğ“pÄ~Lo'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'öoX^L'},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷ÌU~U'},0.2,0.2,7,0,7,1,100,{'ĞœzX^pİH÷uÊsOthV'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'öeC ]ä'},0.8,0.8,4,0,7,1,100,{'Ğœ . ù +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÉDLÄ~'},1.1,1.0,12,0,7,1,100,{'ĞœzX^pİHĞ‘ÿCÒ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'ö CMTLÙIhCÔøHĞ£DL.'}}}},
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
local A=aC.swapActiveTown(n)local aw=q.payout(l,k)if(A.cash or 0)<aw then return false,b('ö TCÌA=K=')end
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
l=bp>0 and P.fx(d,{cash=bp,mood=bp>=10 and 12 or 5},{})..b(' ù+NãZL!')or P.fx(d,{mood=-1},{})..' '..({b('ĞœHĞ—PEB].'),b('ùCP*EYU~øÑ„ÜHıtAw.'),b('öJ *ÍJBKhà.')})[N(3)]
else
l=P.fx(d,c.fx,{})if c.risk and N(100)<=c.risk[1]then l=l..' '..P.fx(d,c.risk[2],{})..' '..G(c.risk[3])end
if c.kids and a.Family then local m=0;for H,f in ipairs(a.Family.atHome())do f.bond=K(f.bond+c.kids,0,100);m=m+1 end;if m>0 then l=l..b(' şVARİp.')end end
if c.guide then
local s,h,g={},u.xy(a.hero)for T,w in ipairs(u.Cities())do if not w.ghost and w.cells[1]and w.cells[1]~=a.hero and not ad.visited[T]then local v,y=u.xy(w.cells[1]);s[#s+1]={math.abs(v-h)+math.abs(y-g),T}end end
table.sort(s,function(v,y)return v[1]==y[1]and v[2]<y[2]or v[1]<y[1]end)
for f=1,ah(2,#s)do
local w=u.Cities()[s[f][2]]ad.record(s[f][2],'jobs',b(' $')..I((al.meanWeeklyWage(w)or 20)*(al.econState(w).mult or 1))..b('é=Åõ'),b(''),false)ad.record(s[f][2],'rent','$'..D.weeklyRoomRent(w)..b('/'),b(''),false)
l=l..(f==1 and b(' ØÆU&')or', ')..u.title(w)end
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
q.take(k)a.log(b('öÿ'),b(Q[k][2],Q[k][3])..(c.dep==4 and b('&ËSÒA@ÎÒÙs.')or k and c.warm and b(': .')or c.dep==5 and b('&oy*Ù.')or b('&@î*EÏÁ.')))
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
function q.buyUsed(n,W)local d,o,c=a.person,Q[W.id],L[W.id]if d.cash<W.pr then return false,b('ùCPÍ=')end
if(D.bag[W.id]or 0)>0 then return false,b('Ğ¢TRÿIRrîCz.')end
if not c.home and(J.curWeight(d)+o[4]>J.maxWeight(d)or J.curVolume(d)+o[5]>J.maxVolume(d))then return false,b('ùCMÿVáé.')end
return z.tx(function()d.cash=d.cash-W.pr;q.sold[W.key]=1
if c.home then local A=aC.swapActiveTown(n);A.locker[W.id]=(A.locker[W.id]or 0)+(W.dud and 0 or 1);A.dirty=true
elseif not W.dud then D.bag[W.id]=1;q.w[W.id]=O(4,X(c.n/2))end
a.err=W.dud and b('ş+BÿIJL*I[èDGìÁ [ÔOHÀFÎøBîCfX.')or c.home and b('ıeEA@JeE[J=OC(ûĞ–*Áü).')or b('ÀZ×&ÿÁ MîS.')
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
a.wrap(l.ghost and b('ÀWAD&ZãõBfZÚ.')or b('ö Ñ+ ÊøCÊIDHùZ~ìÏ òÏEÆÌGBÃÉ+ êCMAÉ.'),190,444,26)
end
local v,y=a.pager(634,#aY,5)for f=v,y do
local g=162+(f-v)*93
a.card(8,g,464,88)if q.d==8 then
local W=aY[f];local o=Q[W.id]a.bold(16,g+5,b(o[2],o[3]),300,19);a.text(318,g+7,b(' $')..D.localPrice(l,o),146,16,true)a.text(16,g+28,D.note(W.id),446,16)
a.text(16,g+58,b('MNXG× J'),320,16)a.btn(344,g+46,126,40,b('ı $')..W.pr,function()local S,r=q.buyUsed(n,W);if not S then a.err=r end end)else
local o=aY[f];local k=o[1]local bh,aZ,aV,c=D.localPrice(l,o),A.stock[k]or 0,D.hasItem(k),L[k]
local cv=c and(bh<=o[6]*0.8 and b(' Â· Á')or bh>=o[6]*1.25 and b(' Â· '))or''a.bold(16,g+5,b(o[2],o[3]),270,19)a.text(288,g+7,o[4]..b('  Â· ')..o[5]..b(' ')..cv,178,16,true)a.text(16,g+28,D.note(k),446,16)
local aX=aV and c and c.n and q.w[k]a.text(16,g+58,(aZ>0 and aZ..b(' .')or'')..(aX and b(' . ')..aX or aV and b(' ')or''),120,16)local bS=c and c.k=='now'if aV and bS then a.btn(138,g+46,100,40,b('À'),function()q.use(k)end)
elseif aZ>0 and not o[9]and not bS then
a.btn(138,g+46,100,40,b('ù '),function()local S,au=D.buy(n,k,true);a.err=S and b('ıeEA@JeE[J=OC(ûĞ–*Áü).')or au
end)end
if aV and not o[9]then a.btn(241,g+46,114,40,b('ÀFÇ$')..q.payout(l,k),function()local S,au=D.sell(n,k);a.err=not S and(au or b('ù .'))or nil end)end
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
local aI={{{'ùFÄCÊO'},0,2100},{{'öLdAF'},0,1950},{{'şZ~pz'},1850,2100},{{'ş'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞpT^Ê'},1955,2100},{{'Ğ­FX^T'},1980,2100},
}local a_={{''},{''},{''},{''},{''},{''},{''}}local bu={{''},{''},{''}}local a1={{'Ğ¢AwYX'},{'ÀO~Jh'},{'÷óÄRVN'},{'ĞœsÄ~èO'},{'÷ÙsAO'},{'Ğ›ÄCDWÜ'},{'ö]CO'},{'ØURY'},{'Ğ  '},{'À '}}
local bB={{'À'},{'Ğœ'},{'÷'},{'ù'},{'Ğ‘'},{'÷'},{'öõÁ'},{'Ğ§'},{'÷'},{'À'}}
local bC={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local af={{{'ùBÔøGqÑ„ëX'},40,0,30,1,0},{{'ıÑ„'},70,3,90,1,0},{{'ı'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}x.HALL=af
function x.fame()local v,y=0,0
for f,l in ipairs(u.Cities())do if not l.ghost then v=v+(e.pop[f]or 0)*l.class;y=y+100*l.class end end
return y>0 and I(v/y*100)or 0
end
function x.rank(ab)ab=ab or x.fame()return ab>=60 and b('')or ab>=35 and b('Á')or ab>=15 and b('hrXõKÃJ')or ab>=4 and b('zÄCõø')or b('hrMñfXõ')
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
local function bl(m)local d=a.person;if d.energy<m+5 then a.err=b('ùÍ*H÷XLB@O.');return true end end
function x.start(bf,A)return z.tx(function()e.on=true;e.name=bf;e.st=A;e.day=C()if ay()<8 then J.gainCraft(a.person,ai,8)end
a.log(b('Ğœ'),b('ö   ø   û'..bf..'Â».'))
if a.Past then a.Past.add(b('À : û'..bf..'Â».'))end
return true
end)end
function x.rehearse()if e.reh==C()then a.err=b('ùBàY^PS&ÙsAîCDP.');return false end
if bl(14)then return false end
if not a4.spend(120)then return false end
return z.tx(function()local d=a.person
e.reh=C();d.energy=d.energy-14
J.gainCraft(d,ai,ay()<50 and 2 or 1)e.tie=aE(e.tie+5+N(4));aQ(1)for H,r in ipairs(e.m)do if N(3)==1 then r.s=aE(r.s+1)end end
a.err=#e.m==0 and b('ödJôBèHıñİLIEyø.')or b('÷JUDI')..e.tie..'.'return true
end)end
function x.compose(f)if bl(18)then return false end
if e.wr and C()-e.wr<6 then a.err=b('÷ZBfHùZ^Ê^ìÁKN× =&').. 6-(C()-e.wr)..'.';return false end
if not a4.spend(180)then return false end
return z.tx(function()local d=a.person
d.energy=d.energy-18;e.wr=C()local l=G(bB[N(#bB)])..' '..G(bC[N(#bC)])local cq=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local p=K(I(1+ay()/16+(d.stats[4]+d.stats[6])/6+cq+N(4)-3),1,10)
if#e.songs>=8 then local E=1;for T,t in ipairs(e.songs)do if t.q<e.songs[E].q then E=T end end;table.remove(e.songs,E)end
e.songs[#e.songs+1]={t=l,k=f,q=p,h=0}J.gainCraft(d,ai,1)a.err='Â«'..l..'Â»: '..(p>=9 and b('CoWLGBM+ MË*AÿÁ J.')or p>=6 and b(']^Ê.')or p>=4 and b(' .')or b('Á MÁKÛEÓ.'))
a.log(b('Ğœ'),b('ùZ^Ê^')..'Â«'..l..'Â».')return true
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
function x.hire(r)if#e.m>=4 then a.err=b('örîCÚFHĞ¨z~f×Í[Ñ„.');return false end
if r.s>35+x.fame()and r.s>ay()+25 then a.err=b('û÷RÓ? ıÎ-OHıBEhrPğ');return false end
return z.tx(function()e.m[#e.m+1]=r;e.tie=O(5,e.tie-12);a.err=r.n..b(' òIRÓ.');a.log(b('Ğœ'),a.err);return true end)
end
local function bb(f,bo)local r=table.remove(e.m,f);e.tie=O(5,e.tie-10);a.log(b('Ğœ'),r.n..': '..bo);return r end
function x.fire(f)return z.tx(function()bb(f,b('JDLÆ.'));aQ(-6);return true end)end
local aS={
{{'ö ËYCîCHıå-ÈãM.'},1},{{'Ğ¢õKÃëGõDBSÍzCrO.'},1},{{'ÀdìÕÆIÔH÷ëiéVw q .'},2},
{{'Ğ—L SGÒIEÜ.'},2},{{'ıå-È@iK[èHĞ•EÙsã@iK[àEè.'},3},{{'ÀÔñJhÍMWHÀ@WtJB]GÒÁ .'},3},
{{'÷ LÁAiP&ûĞ CdëtX*Æ?ü ÷.'},4},{{'ÀrVHĞ—L KAÁGÈdTV.'},4},
{{'Ğ¢æõKqÓõHùhOCfMÚGÒMõ.'},5},{{'ÀNÖ~ ìÁ rÌP+HùBÁ DFñR~ÊO.'},5},
}local b_={{'Ğ‘DÉõGAF'},{'ĞœseÕõGMWÙ'},{'÷'},{'ÀZpŞrL+'},{'Ğ“õ õ'}}local b0={{'ÀW YKYUHĞ‘Ñ„VøBëøÍrVSQw.'},{'ùBMs=~UCOÈfV&ÚïÕ.'},{'Ğ§doHÀ@Wtå.'},{'Ğ¥@GM+ XGM+ Ah.'},{'ÀõKHödËDENSCFÑ„.'}}
local aH={{'Ğ‘DJRBDæCL.'},{'ĞœseUH÷Ô+Hıå-ÈÕéåLUD.'},{'÷WEMJ*ÙI+GÈàEJ.'},{'Ğ¨ñBEÚEBAÓ İL.'},{'Ğ“ÌÕõ Êõ DJ*AfZw.'}}
function x.halls(n)local l=u.Cities()[n];local av={}for f,M in ipairs(af)do if l.class>=M[5]then av[#av+1]=f end end
return av
end
function x.crowd(n,f)local M,d=af[f],e.pop[n]or 0
local bk=f==1 and 0.5 or K(0.3+d/100*0.8-(f-2)*0.07,0.06,1)if e.last[n]and C()-e.last[n]<28 then bk=bk*0.45 end
local l=u.Cities()[n]return O(3,ah(M[2],I(M[2]*bk),I((l.live or l.pop)*0.25)))end
function x.play(f)local d,n=a.person,u.S(a.hero)if not n or u.Cities()[n].ghost then return false end
local M=af[f]if#e.songs<2 then a.err=b('ùîd@^dCÏAÊO.');return false end
if e.last[n]and C()-e.last[n]<3 then a.err=b('ĞÑ„AÿÁ fÖÔHşCêqq=~*A×CÃÉ.');return false end
if(e.pop[n]or 0)<M[6]then a.err=b('÷õBZKGyEÃêCXõ&ÕÒ')..M[6]..b(',   ')..(e.pop[n]or 0)..'.';return false end
if d.cash<M[3]then a.err=b('ĞeBDK')..a.dollars(M[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('ÀU&ÔñîCS.');return false end
if bl(26)then return false end
return z.tx(function()
d.cash=d.cash-M[3]local p={};for T=1,5 do p[T]=N(#aS);for Z=1,T-1 do if p[Z]==p[T]then p[T]=p[T]%#aS+1 end end end
e.gig={c=n,k=f,i=1,q=p,p=0,n=x.crowd(n,f)}a.screen='gig';return true
end)end
function x.number(v)local c,d=e.gig,a.person
if not c or c.done then return end
z.tx(function()local cy=aS[c.q[c.i]][2]if v==5 then if c.big then a.err=b('Ğ“ÌÕõ ÊõãàY^îCJÔ.');return false end;c.big=true end
local bP=N(10)<=aN()+(v==4 and d.stats[5]/2-2 or v==5 and(aL().q-5)/2 or 0)
if v==cy then c.p=c.p+(bP and 3 or 2);c.say=G(b0[v])elseif v==5 or bP then c.p=c.p+1;c.say=b('Ğ¥õ .')else c.p=c.p-1;c.say=G(aH[v])end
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
if a.Past then a.Past.add(b('Ğ“DFÔ&ÚIêZ BYqM×ç.'))end
end
a.log(b('ıø'),u.title(u.Cities()[c.c])..', '..a.lower(G(M[1]))..b(':  ')..c.n..', +'..a.dollars(bd)..'.')
a4.spend(180)end
return true
end)end
function x.record()local t,d=aL(),a.person
if a.year<1900 then a.err=b('ÀÌDUtÿÁ fìLHĞ—PEÊAMõK[Ôø.');return false end
if#e.songs<4 then a.err=b('ş^ÌDAÕdVCÊO.');return false end
if e.rd and C()-e.rd<120 then a.err=b('ÀFÌ^ÌDñÿÁ fİÌHş=~EUÏ&').. 120-(C()-e.rd)..'.';return false end
if d.cash<60 then a.err=b('÷  $60.');return false end
if u.city(a.hero).class<2 then a.err=b('÷AzIÛEÃ]Î.');return false end
return z.tx(function()d.cash=d.cash-60;e.rd=C()local p=0;for H,h in ipairs(e.songs)do p=p+h.q end;p=p/#e.songs*0.5+aN()*0.5
e.recs[#e.recs+1]={t=t.t,q=I(p*10),w=40}
if#e.recs>4 then table.remove(e.recs,1)end
a.err=b('ÀÌDñû')..t.t..b('üRÌHşY ÁKTõ =ÅõGMñÁ MÚ.')a.log(b('Ğœ'),a.err);return true
end)
end
local function cA()return e.m[1]and e.m[N(#e.m)]end
P.ext.pop=function(H,B)local w=u.S(a.hero);for f in pairs(e.pop)do aD(f,B)end;if w then aD(w,B)end;return b('Ğ˜zUDIÉd')..(B>0 and'+'or'')..B..'.'end
P.ext.band=function(H,B)aQ(B);e.tie=aE(e.tie+X(B/2));return b('ùDF~Éd')..(B>0 and'+'or'')..B..'.'end
P.add({bd_fight={group=true,t={'÷M EXhO'},x={'{n}ãSVGÈ[Ñ„CÑ„Ó*AXEÆÇELÑ„SHĞ¤Ó*^q{g}GJVáG[ÕÕõ .'},o={
{{'ÀÆÇELÑ„S'},{band=10,mood=-3},{'ĞÑ„BDLBÔ=GBÉBÉ=.'}},{{'ÀÆÇÛEXhO'},{band=-8,pop=2},{'úÅÆICMFÕHĞ­ÈåCsDÏ.'}}}},
bd_fan={t={'À'},x={'úíYKBhAV~ê MGXÍCZBAMJVGÊôdVÊ.'},o={{{'öÚIUŞDÉe'},{pop=3,energy=8},{'úíUKNÒAJThÍEhRwRLÓ.'}},
{{'ÀYÆÇTåç'},{pop=1,mood=8},{'úíMË* XÆP&û÷ZB[]~DFCóÄğ'}}}},bd_crit={t={'ı'},x={'ö VC&ûĞœTdQEuÆI× LëüHÀYÆI=Jph.'},o={
{{'ùPÇÑÈ[Ñ„'},{pop=4,mood=10},{'ùF MÁ ËóŞÔU.'}},{{'Ğ VFÇX'},{energy=-18,stress=5,muz=4},{'ıStìÁãUBAo TJÎ.'}}}},
bd_lost={t={'Ğ§wYí× Éä'},x={'Ğ˜DÉeKLéURffÎHö @ÍìBQàJ&ûĞ˜JÍ]GóÁ oJğ'},o={
{{'Ğ˜JI[Á z'},{pop=3,energy=-12},{'ıDõ^LBzUHÀF*AMpŞrTDõ.'}},{{'öÚIXËTKj$9'},{cash=-9,stress=-3},{'ùBËPU å-ÈÖøJL&ûùCÄhğ'}}}},
bd_radio={year=1924,t={'Ğ  Á'},x={'şõKzIÕKÃ+ ÑÑ„æGqËU+ MYdAøXA[NU.'},o={{{'÷JIUÏ'},function(d)local S=N(10)<=aN()+2;return P.fx(d,S and{pop=9,mood=10}or{pop=1,stress=6})..' '..(S and b('örLAÃT~ç=.')or b('Ğ—NÒMJ*ÙIÛ.'))end},
{{'÷JIËóeU'},{pop=5},{'şp o uÑŠŞøedAOÈfoV*.'}}}},bd_twin={big=true,t={'ş'},x={'öãÙs= êCÖDÍÉBR XhOwHĞ¤LÚGZpÚGÒr.'},o={
{{'ÀiÇAÖAzCrO'},{pop=7,energy=-15,mood=12},{'ÀÔñÖJBXDÿ AÌHĞ—PEÊQ.'}},{{'ÀYÇÃ j$20'},{cash=-12,pop=2},{'÷^MË*ãVHöRJôE.'}}}},
bd_offer={group=true,big=true,t={'ÀNwOhõ'},x={'{n} {M*|M*} sOCKXOåEpzJ&LZGÑ„JtAuDeÄ~õt^.'},o={
{{'şPŞ$30 AMÊŞõ'},{cash=-30,band=14},{'ıõtæ*RÁ.'}},{{'úDŞrpzF'},function(H,v)for f,r in ipairs(e.m)do if r.n==v.n then bb(f,b('ÁéÛ~pz.'));break end end;return b('ùBËÿOCJôÏÁHÀ@+ zEqøedDQ.')end}}},
bd_yard={t={'ÀÊREp'},x={'şVAMõKhqÊõH÷ZBqO ÉGEyGAXEìP&Ì=.'},o={
{{'öÚIçÍEy'},{pop=4,mood=10},{'ĞåJRLA]UHùBsõÿ~eI EhøP.'}},{{'÷VI TtX'},{mood=6,pop=1},{'öLHû÷ y~ğ'}}}},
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
for f=#e.m,1,-1 do if e.m[f].h<=10 then local r=bb(f,b('× yøNZãçUHĞ£Á  É.'));a.err=r.n..b(' ÛCfRÓ&ÎÒfEyøNZ.')end end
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
a.header(u.title(u.Cities()[c.c])..', '..a.lower(G(af[c.k][1])),b(' ')..c.n..(c.done and''or b(' Â·  ')..c.i..b('  5')))bX(72,c)
if c.done then
a.bold(16,222,c.gr>0.75 and b('ùC@LAè')or c.gr>0.5 and b('Ğ¥]RN')or c.gr>0.3 and b('ú')or b('À'),448,28,true)local g=a.wrap((c.say or'')..' '..b('ö  ')..a.dollars(c.got)..b('HĞ˜zUDIÃêC')..(c.up>=0 and'+'or'')..c.up..b('GòI')..I(e.pop[c.c]or 0)..'.',272,444,28)
if c.tour then a.wrap(b('ÀÚIêZ BYqM×ç&DFôLÆHÀw^')..a.dollars(c.tour)..b('GEhrZpK×.'),g+8,444,28)end
a.btn(8,600,464,70,b('Ğ— '),function()z.tx(function()e.gig=nil end);a.screen='band'end)
return
end
local g=218
if c.say then g=a.wrap(c.say,g,444,24,3)+6 end
g=a.wrap(G(aS[c.q[c.i]][1]),g,444,28,3)+10
g=O(g,350)for f,o in ipairs(b_)do local cc=f==5 and aL()and'Â«'..aL().t..'Â»'or G(o);a.btn(8,g+(f-1)*66,464,60,cc,function()x.number(f)end)end
end
local function cs()a.header(b('Ğœ'),b('ÏÁ ^[Ñ„'))e.pick=e.pick or{n=1,s=1}bX(72)local g=a.wrap(b('ÀÊOGæVøGyøNHö YU êCDEXsGMÑ+qTdKÃ]&w ÛCêZGw FCHß@qFÇfuPQU.'),220,444,25)+8
local A=aI[e.pick.s]a.btn(8,g,464,60,b('ù: ')..G(a1[e.pick.n])..' â€º',function()e.pick.n=e.pick.n%#a1+1 end)a.btn(8,g+68,464,60,b('Ğ˜: ')..a.lower(G(A[1]))..' â€º',function()repeat e.pick.s=e.pick.s%#aI+1 until a.year>=aI[e.pick.s][2]and a.year<=aI[e.pick.s][3]end)
a.btn(8,g+136,464,70,b('ö  '),function()x.start(G(a1[e.pick.n]),e.pick.s);e.pick=nil end)a.bottom(a.back)end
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
if d.cash<F.cost then a.err=b('ùB*VdÕÒ')..a.dollars(F.cost)..'.';return false end
b1.guardLeaveTown(u.cityHex(F.c),function()local S,r=z.tx(function()d.cash=d.cash-(F.cost-F.tk.fare);return true end)S,r=bD.buyTicket(F.tk)if S then if a.person.alive and u.S(a.hero)==F.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=r or a.err end
end)end
local function a8()if not e.on then return cs()end
if e.gig then a.screen='gig';return end
local n,d=u.S(a.hero),a.person
if n and u.Cities()[n].ghost then n=nil end
a.header('Â«'..e.name..'Â»',x.rank()..b(' jyøNZ ')..e.n)
a.text(16,78,G(aI[e.st][1])..b(' jDNDE')..ay()..(#e.m>0 and b(' jJUDI')..e.tie or''),448,18)a.bar(106,b('Ğ˜zUD'),x.fame(),100)a.text(16,132,(e.roy or 0)>0 and b('ÀÌDAìUáK')..a.dollars(e.roy)..b('é=Åõ')or b('Ğ“DFÔ&ÚIJÄ êZ B70 ='),448,17)
a.tabs({b('ıø'),b('ş'),b('À'),b('Ğ“')})if a.filter==1 then
if not n then a.wrap(b('Ğ—ÊIMõKÛEøHşuNSÊIE]Î.'),220,444,26)else
local g=a.wrap(b('ö Ñ+ êChrXõK[')..I(e.pop[n]or 0)..b('  100. ')..(e.last[n]and C()-e.last[n]<28 and b('ödÊI=ÎÒJÔ&ìK=U.')or b('örÊIÎÒfL.')),214,444,24,3)+8
for H,f in ipairs(x.halls(n))do local M=af[f]a.btn(8,g,464,62,G(M[1])..((e.pop[n]or 0)<M[6]and b(' jÕ[zUDI')..M[6]or b(' jìK')..x.crowd(n,f)..(M[3]>0 and b(' Â·  ')..a.dollars(M[3])or'')),function()x.play(f)end);g=g+69 end
a.btn(8,620,464,60,b('Ğ ø Â· 2 '),x.rehearse)end
elseif a.filter==2 then
local s=n and bV(n)or{}if#s==0 then a.wrap(b('úõB*VZ VHÀETCÒA+ *AÇ[M.'),220,444,26)end
local v,y=a.pager(618,#s,5)for f=v,y do local F=s[f];local g=208+(f-v)*80
a.card(8,g,464,74,function()x.go(F)end)a.bold(20,g+11,u.title(u.Cities()[F.c]),250,20)a.text(20,g+42,b('XõK[')..I(e.pop[F.c]or 0)..(F.fresh and b(' jp WE')..a.dollars(O(1,F.gain))or b(' j=ÎÒJÔ')),300,17)
a.bold(330,g+25,b('Ğ•Çj')..a.dollars(F.cost),130,18)end
elseif a.filter==3 then
for f,t in ipairs(e.songs)do local g=206+(f-1)*37
a.text(16,g+6,'Â«'..t.t..'Â», '..G(bu[t.k]),290,18)for p=1,10 do if p<=t.q then a.ink(316+p*14,g+9,10,12)else a.box(316+p*14,g+9,10,12)end end end
if#e.songs==0 then a.wrap(b('ÀÊe MñVHĞ›CàEVáRã*U~JİAAÃ*U~L.'),220,444,26)end
for f=1,3 do a.btn(8+(f-1)*157,512,150,60,b('ù ')..a.lower(G(bu[f])),function()x.compose(f)end)end
a.btn(8,582,464,60,b('ØÆÇÌDqj$60'),x.record)a.text(16,650,b('ÀÊ^oOÍ3 èHĞ‘ÛCÏAfNKÃWZ.'),448,17)else
local g=206
for f,r in ipairs(e.m)do
a.card(8,g,464,66);a.Face.who(13,g+3,0.54,{name=r.n,cid=r.c or 1,fem=r.f,craftId=ai},r.h>70 and 1 or r.h<30 and 2 or nil)a.bold(80,g+8,r.n,240,19);a.text(80,g+36,G(a_[r.i])..' '..r.s..b(' jXDF~')..r.h,260,17)a.btn(352,g+10,112,46,b('ÀFDSá'),function()a.confirm(b('ßDPá?'),r.n..b(' ÁGİLÄ ÑÈfMJSá.'),function()x.fire(f)end)end)
g=g+71
end
if n and#e.m<4 then
local s=x.people(n)a.bold(16,g+2,#s>0 and b('Ğ“@ZdJIÃÑ+ ê:')or b('Ğ‘ÛCTZ ÊI=KEsõÿàEÊø.'),448,18);g=g+28
for H,r in ipairs(s)do if g<620 then
a.card(8,g,464,60);a.Face.who(13,g+2,0.48,{name=r.n,cid=r.c,fem=r.f,craftId=ai})a.bold(80,g+7,r.n,240,19);a.text(80,g+33,G(a_[r.i])..b('GJÍ[')..r.s..b('  100'),260,17)a.btn(352,g+8,112,44,b('À'),function()x.hire(r)end);g=g+65 end end
elseif not n then a.text(16,g+8,b('ĞœTZ ÿKÃ]Î.'),448,18)end
end
a.bottom(a.back)end
z.reg('band',{reset=function()e=a7()end,week_end=cz,extra=function()return e end,setExtra=function(h)e=a7();for f,B in pairs(h)do e[f]=B end end,
deal_cards=function(bH)bH[#bH+1]={e.on and'Â«'..e.name..'Â»: '..x.rank()or b('ĞœT&uJIÉqA×ŞryøNÓ'),function()a.open('band',1)end}end,screens={band=a8,gig=b7},})
end
