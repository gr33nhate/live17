return function()
local c=L17
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,aF,aS,T,J,aT=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local O={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=O
local l=J.dice
local function z(n)return d(n[1],n[2])end
local function bK(h)return tostring(h or''):match('^%S+')or''end
local function I()return b.elapsed or 0 end
local cq={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return T.trait(f.p,'record')end,elder=function(f)return T.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local c7={{{'û{h}? ø. õ  {c}  ù ö ,  ö ü.'},'new'},
{{'ûÛ*ES ZA? Ğ•AFwMÌFDŞRdÒæEÅö[ü.'},'new'},{{'şÊNFÜÅËrèÁRCO:W=JBÄON.'},'new'},
{{'ûøCÃÏFEYoTP]GøAèÜ*HêÙü.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜òN ÅhAÔIÉÊN*Hçt .'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúÇI! Ğ¢EÃI {O|Oè}GÀHDEPJÓü.'},'warm'},
{{'ûıyå@UGĞ•ÙFu]F&wÉTN yO]ü.'}},{{'ûõVtPGĞœoÔhOC {|à} {sÇ|sÇ}FoÔhKCü.'}},
{{'ûÀpÊÌGĞ­Y DrAÉTN[ü.'}},{{'ûĞ—ODFODGş ? Ğ¢æEeFéU y+ü.'}},{{'ûìåÊCñFEM! ıHBÏCC=f=öWCùUü.'},'cold'},
{{'ûĞ–GĞ¢UIÆÿAsÇB ÃAÔOü.'},'hot'},{{'ûĞ ×EÄGĞ“e ÿÁ*MjN[FwMü.'},'morning'},{{'ûõL@yåGıUI@oÏFèÊCÎEÉäÈSiü.'},'evening'},
{{'ûÛÍ+ÏGĞ›çMÌFMÌFADr^*HÅFÉyÌü.'},'ill'},{{'ûøBd ÙùBNGşÚBÄWJ? õLBÉMN[ü.'},'tired'},
{{'ûĞ“ÓKoéÑrJVJGĞœÉDÈZAWÁ?ü'},'mayor'},{{'ûúF=JDØ! õAöAVjÇFwÄ ~MCAÁWMNGødrMJ?ü'},'boss'},
{{'ûøCÄE OY? ÛNGĞ“eRCÕ@ğFËBSVíDMü.'},'idle'},{{'û÷UBuZdFBPÁ ÿÁÒÔGõFÑwAÃIÅü.'},'colleague'},
{{'ûşéJ? ĞœA Ñ^PODCÑŠSAGøÎFÄHADü.'},'kids'},{{'û÷Î ÁÒN@UG÷jEKÁ yO]ü.'},'winter'},
{{'ûõÌ=GĞ˜-KWÎBÄACQq-wJü.'},'spring'},}local bl={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥ehoDÅU DMrVoéDLGõjörVo ÿÔPö ü.'},nil,2},{{'ûøJ&WîJf"÷ShT@W"GĞ¯ {SJ|SJ}GĞ¢LIu N T@ öü.'}},
{{'ûõ@SCà]CÉMG÷MŞRdÒæEy+ü.'},nil,2},{{'ûĞ YBÉXFÑwñ]GõX YI]BYNü.'}},
{{'û÷,   ("{p}")  ö. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ ^UèùPÌMÍæC@^VGÀHñUf {J|J} ëÌü.'},'idle'},
{{'ûĞ‘Õ OYÒSCÎEÔH:PCÔFB*HDE~Nü.'},'idle'},{{'ûĞ¢ÍzRC&GĞ£DhSV@SN OY@BOs:*EAsVü.'},'boss'},
{{'ûĞœDLR ÇI~MWEÁiGĞ—=MF*Ç&ùC-wÔü.'},'colleague'},{{'ûõWÓ+WUCKKZFwUCDJGÀy+MSIï Dü.'},'colleague'},
{{'ûõßzp@LQ[ BÃFT BKÅUGĞ¢ÁPFèö DÿCÆ~]RÚü.'},'crisis'},{{'û÷d sîV DæFwYîÈzÇ]GĞ–JFÑwUXü.'},'boom'},
{{'ûĞ£MÌFKíQÇGÀY^ŞM[@eFBQÇPÁ OÜ^FwNü.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   ö ü.'},'young'},
{{'ûĞ¢zùÈNP@SGĞ AKÇPÁFXVBCæEà]fCğü.'},'old'},{{'ÀîÊNéXIAOîÊN ÁÍÚOÑ„ö.'},nil,3},
{{'ûıSöGÀXN[GĞ§wÔ OîQü.'},nil,4},},town={{{'ûĞœÑ {m} yÿNéáÖÙùGĞ£Ùù ÔŞCÙØFÕRü.'}},
{{'û{c}İeRæfÁIÆåFÆØJCSö eü.'},'small'},{{'ûõÍæ^İeCCQGĞ¯ ~= {KÁ|Kà}é+U]FU*oABiÇ&ü.'},'large'},
{{'ûì~İMP ÃGÀNAySpIALAÆtü.'},'plant'},{{'ûĞ£RdPÁ ÃfXF×qKFwÊü.'}},
{{'ûĞ›í*ÿAyÊNôÃ]:P ~=Vü.'}},{{'ûĞ ×CÔÍEXYGĞ¢LIÙùBĞ‘XY=GĞ MCJùü.'},'old'},
{{'ûõ OCV@ñG÷OWzSFAE]FwÄ~MR+VæÏü.'},nil,6},{{'ûĞ•AYMCKÇI{c}FKDCÔHP L+AB^GĞ¢æEÉKü.'}},
{{'ûĞ“ {w}? Ğ‘ . ş ,  , ö ü.'}},{{'ûõ àT Th[ù@Å*zØGĞ¥eCOOöß@[^ôpFáJ]CMW@áoD^ü.'}},
{{'û÷dPÁ@eNGıCÌQÏCVN Dòoü.'},'crisis'},{{'ûĞ“e ODÁGõLB{sZ[|sZd}*EeC^hA{jZ[|jZd}ü.'},'boom'},
{{'ûøC yİÓKoéÑÅFÜÑ„=IéÎE^BNMÒæEØü.'},'mayor'},{{'ûĞ›N^ÒÔ eGĞ—hçCeFÜÑw=ENü.'},'summer'},
{{'ûÀEÓUARd@CefOqFEYePCÕÇP y~ü.'},'autumn'},{{'ûøÎEeGĞ¢üGĞ­wBo= .'},nil,4},
{{'Ğ pNëJÑ„NC×İeèFAKVoB^VëÁ "YÒÔ ZBÒÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£éÑB{m}RV GøBTğCUFOÈSVFKÑ^WOÊöPü.'}},
{{'ûĞTIA&RCOVzÊöG÷ÒrŞ ~]EHİjğFB@ÅÚEAü.'}},{{'û{o}     {w}. Ğ¢. Ğ›ö  ,  ü.'}},
{{'û÷ePS*zUGúÜKäZEsËMGĞ¢LIKÇFÁ ÑwzUü.'}},{{'ûĞ£MS&ùBAäJBHG÷Ó+AopIqOFÌA Jü.'}},
{{'ûĞ¯WNURCööGÀÑ^WC~o Oq&QS]ü.'},nil,6},{{'ûÀJu =NPÁFÜXMGĞ¯ {=ö|=ö}éUFQESöü.'},nil,3},
{{'ûĞ“VjÇFÄ*AUGĞ¯ {îJ|îJ}FwOGøCà~Mü.'},'rich'},{{'ûÀEd ~MWFwSGĞ¯ YN{Z|Z}fwSFYRdS[q~Mü.'},'jail'},
{{'û÷jEÇIÄjGş×QVPÜEDÍYoTqs]höA@Nü.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   öü.'},'small'},
{{'ûøBs~C+á:@B+BOğGĞ—QE@jBLISÁÏhsjü.'},'plant'},},complain={{{'ûÀ&öGĞœÉPAsYGøNFKçMFØA YÍ =öü.'}},
{{'÷NFÉLÊGÀ~ßuùéXBK~NPiW.'},nil,4},{{'ûĞ­w&ÎGõYPrsä^İ~ÍEFBqÚBy+Jü.'},'old'},
{{'ûıLMÌGĞ¥CK+S&íÿÁRÎEÉzJFBŞCæELMü.'}},{{'ûĞ—=NFwKÚN? ÛQ[q&^RÎEÉîÈAü.'},'tired'},
{{'ûıUAzÔGúAöÇÒFwÕRRCàN*AKDe&ü.'},'poor'},{{'ûõYÒLIÄéÃÏGÀzÕCRd JÇFØAJö[ü.'}},
{{'Û JVJpIÊùÈoÔGÀY^@ÊùÈoÔ JVJpIiGø.'},nil,3},{{'û÷×N ÎGøCOFB@S^FÚBsIäñMü.'}},
{{'ûĞ›M[RFBÉOîQGĞ dîÈNFÚBKOMÌü.'},'ill'},},praise={{{'ûıBïPdüFBi{|}rONPe&.'}},
{{'ûÀOè? ÀVjMCAÁRJ&ü.'}},{{'û÷dGĞœÉÚEÉVjZAÒrFT  {ÄJ|ÄJ} ÍÕßzTü.'}},
{{'şONFHN çËFK&NFHNWV.'}},{{'ûÛ ÑwtİVjMCZAWÎ~*LÄ{|}?ü øE]FwzÇ].'}},
{{'ûĞ AT ÅğüGøEKîÊN ŞC y De.'},nil,2},{{'ûøuù-wSVWİài!ü'},nil,5},{{'ûĞ¯ {sKö|sKö}GĞ£éUÒğWV  ÃFÆ QNü.'}},
},}local bZ={work={{'ûıÊCÉEOYGĞ¯ YRÁÒæEw{Y[|Yd}ü.'},{'Ğ—ÊNÒ sOMS]FwÊNCy.'}},town={{'ûĞ“e TİeGÛÍ ÿÁ*EK~WäZü.'},{'ûĞ§wÔ yQ? úÜÃFYMü.'}},
gossip={{'ûĞ¯ Eö B]RCVjöGĞ˜PiRCVNö:WoBHTü.'},{'÷YMÒFwÄPK=NCH]CS.'}},
complain={{'ûúFÉ=GĞ¯WöB{zÁ|zà}PÌSM[FBÉÆKoAEÊtRDHUöü.'},{'ûõC ÔüGĞ Vj så[FT àíÆy+.'}},
praise={{'ûĞ§wiR]?ü ÀJBSJBæEó'},{'ÀzÿzÊN[fûÛPLBwCiCVjZAü.'}},life={{'ûĞ ×EiÒCQGĞ˜r]fÉKOü.'},{'ûĞ ~Z{[|d}FOYöGÀ~H]DAWØü.'}},
}local c9={{'Û OîòETFYjhoZôdqáJ[W Ù&PtUt.'},{'Û OîJFT IKJBWëËLBAÄJBVÁ.'},
{'Û yOZAÑOFYjhYåÊNéáRç&ùiARÚ.'},{'Û OîòEåTFßYeEåBHBDFtPòÓ+.'},
{'Û OîJFTPO*HpJÍæ^rFBKhîJ[ sÇ.'},{'Û OîòE&TFYjhÑu^ZëTPÍÙT.'},
{'Û OîJFT@B@ÚVjZpIEùUCAyBáJpIVæÏ.'},{'Û OîòEDeFYjhOWàÒÒFwÎEÄÌAÃCED^.'},
{'Û OîJFTRVyOù YJôÃIiVÅG÷iVÍ DCEÊ&ö.'},{'Û OîòEJLFYjWMJ Vùq ÔÅRÁR+á.'},
{'Û OîòEK]FYjWZßáöëÄHDFAÙUPHRCè.'},{'Û OîJFTrÕ KJëÔAAzÁÒÜEOp&ö.'},
}local da={{'÷Á[@EÁqäMrjÖWÓ+.'},{'Ğ¥NÒFwÆËÉèNßåT.'},{'ûì! Ğ“CTOè? øPYFs{|}GıÊhÿÁ Oü.'},{'Ğ¥TNGúÒÚESVíÑwVù.'},{'÷Á[ôLÕéoÔFQEtÒS^.'},
}local dl={{'Ğ¢=G÷]FTŞWÓ+hğMW.'},{'ûĞr^?ü ÀY^RCGĞ­wAßuù.'},{'ûĞ—=öGĞœÉÑw+ OîJGúÒçCÉSü.'},{'õÙEN[rV]hÙù.'},{'ûĞ£éUÒ@ŞLüGøSVEÄ.'},
}local db={{{'û{Ğ ~Z[|Ğ ~Zd} ÒÔFB×GıJC@*ÔAÉ{J|J}FA&ÎFÅj Ãfëjü.'},
{'ûĞ¯   {w}. {À|À}  ö,   ü.'},{'ûødŞéQLAEtHGĞœU òN UtFKíÉèöü.'},
{'ûúù YSFy  {DJ|DJ}éT^GĞ£WÓ+hAÅCàÏü.'}},{{'ûõéX~áA{LJ|LJ}İXGĞ£NSAFHC~]GĞ¢YFFçC^Ó+ü.'},{'û{÷yOö|÷yOö}*VùGøCÌféU ÃIJTü.'},
{'ûÀEÓÌU çëËGĞ BU =NqÉØM[ü.'},{'û{Àö|Àö}P jGõr+t FEäCLØü.'}},
{{'ûú= {Ú|Úà}ŞÈBjGĞ‘ZNP T×Ft~×P ÅGĞ˜rÁ@çGıErRC=öF{Å|Å}  ZA{Ï|=}ü.'},
{'ûĞ‘ŞéU@ÅF~XZ@UÎqäJGıUÎRCJGĞ–JFwu@NFwJü.'},{'ûúoİ~é SA~ï G÷Òr  {Êö|Êö} FÜJü.'},
{'ûĞ¯ {jS|jS}F{u|uà}q~o O {ÄDJ|ÄDJ}ëyO&G÷yO&CDOü.'}},{{'ûĞ•DI{SV|SV}FYe @Er**pGøCYOöGÀL DJ eü.'},{'ûĞ‘ORCOVzÊNWE]@ÇINGĞ˜-BÃ&ùGĞ›Ã&ùBèÜZü.'},
{'û{Ğ‘ö|Ğ‘ö}  ~]fwÁŞCFB {äJ|äJ}ü.'},{'ûõOWîJÍL[GĞ¯ {LÎ|LÎ}fRtÍæCÉçü.'}},
{{'ûĞ¥WGøæFy êAòA&wÉMJü.'},{'û{úàÊö|úàÊö}ë^ŞP~GøUEÆåùGÀÓríÆåùü.'},
{'ûĞ•AwE]WM[FYBØÁ? úFOèFCOJ*Eü.'},{'û÷T T@Åf {DÙ|DÙÊ}GĞ¢æEFBwàÇü.'}},
}local aZ={0,18,32,46,60}local a7={{{'û÷TMCÃ]:@UAZAK?ü'},{{{'ıUGÀêhÒÚBËö'},3,{'ûÀêRCäèöGĞ—QEèörÔ]ü.'},nil,'56','1'},{{'À'},4,{'ûĞ˜ Ò {J|J}GÀY^*HBåü.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? ĞœU yÜÉOÊöüGĞ˜ OîÊN@EL.'},nil,'3'}}},
{{'û{o} Á   ö:  . ÷?ü'},{{{'÷ÚàÌFÔAÉK+Ô'},4,{'Ğ§LÕR+Sö@CÔAÔP*zçGõi*L+ö ù.'},{satiety=4,mood=3},'15'},{{'÷=JBKMCj'},5,{'÷MNGĞ‘+NGĞ‘à~M.'},{craft={11,1}},'24'},{{'÷*ÁOAÉÊÌ'},1,{'ûĞ“ÅDÜÄ ÁGøFçNFA]ü.'},nil,'4','15'}}},
{{'ûúXMCu? õLïFÚBuM[@çGĞ˜AÚBuM[ uü.'},{{{'Ğ‘'},7,{'Ğ—uPLï[ôLÕÒAFFtÍ.'},nil,'12'},{{'ıÊCäØ'},6,{'ÀHêAyFQEÚVjZ.'},{energy=-4,mood=5},'35'},{{'ĞœÉi^RU'},-2,{'û÷O+ÙØüGĞ£~Mr@çIOEAŞe.'},nil,'4'}}},
{{'ûşr-ÊtF{m}ôÃÏhÑ?ü'},{{{'Ğ§ÃÏF=æEöNrXN'},5,{'÷Á[qÚÊN[.'},nil,'56'},{{'õjNFTP'},2,{'ûĞ¢! ÷UŞRdÒuğFBAXDü.'},{stress=2},'3','4'},{{'Ğ¯ EKMCÉVjö'},2,{'ûĞ£]G÷Ë]FÜ]ü.'},nil,'24'}}},
{{'ûĞ£éU Ù&hZNPÒQGÀÌBÅD=FÜÑ„N eü.'},{{{'Ğ˜!'},7,{'Ààòy:PR*ÌF{u|=}R ùUi.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ÍPÍÑ„NqO@^'},5,{'Ğ¢qSJGĞ¤oJ =NÍÑ„Nù.'},{satiety=12,mood=5},'35'},{{'ø öö '},0,{'ûĞ˜ uPdFFçü.'}}}},
{{'û÷ NÍHÖXqKA ùGĞ§wtWîQ?ü'},{{{'ÀDIM[FùRËBÉUN['},6,{'Ğ§LÕé[ùW N sèAFAÌI^ =N@H.'},nil,'14'},{{'ÀDIKäNFÅA'},4,{'{ú|ú=} sÊN[fûõYqYùéhİVjZGÀOèFu J[ü.'},nil,'2'},{{'ø Á '},-3,{'ûõL]GĞ¯qOJ{|}RCESü.'}}}},
{{'ûĞ¯ÒÔ DA{=pJ|=pJ}GĞ§NCDHğGÀHÃ?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„BB~=FÜpU.'},{mood=4},'1345'},{{'Ğ›CèCKMQFİài'},4,{'ÀLWd D:RÎEÉOyOFÜOØ.'},nil,'4'},{{'Ğ¢æEÉD'},-4,{'Ğ›DêWàÊN[PNñEApsNRÎè.'},nil,'2','15'}}},
{{'ûÀYL{|}ßSÁGÛRC=~Z? şjÄF@ü.'},{{{'À^IKpQ'},8,{'şSÁ JP &ùGÀtFÉyèN[.'},{energy=-6},'126'},{{'ıÈ$2ë'},8,{'Ğ‘LÁFONqspÊN@XëDUó'},{cash=-2},'1'},{{'øC=~Z'},1,{'û÷@FVjöGĞœçNFuWiŞÁü.'}}}},
{{'ûõYWTMFstPPÁ ÑwSN? õDÁFMFMNü.'},{{{'Ğ¥Fyô-wáJÓ'},6,{'ıXEXMGûĞ¥ehYNGĞ¯ {O|O}ü.'},{mood=3},'124'},{{'À'},4,{'ûõY! Ğ˜WLùC ü.'},nil,'26'},{{'÷  ö'},5,{'ıJCNCÃGĞ›ÎCÉDJFÜDJEÌSó'},{stress=-6},'35'}}},
{{'ûÀ^çNCuÃATÑ„? úéJUğGøBe ÑCD×NÍæü.'},{{{'øÁ'},9,{'Ğ¨TÑ„@uÌÙGĞ›Ã&ùBKDOJBjJ].'},{energy=-14,mood=3},'25'},{{'øÁİÅíB$3'},6,{'Ğ“År TÑ„ ~]hÅhAKYSëd y.'},{cash=-3},'6'},{{'÷oBXM'},-2,{'ûĞ£ TÑ„BçüGøÌÁ ~o{|}.'}}}},
{{'ûÀOèFwÄ ÿNCÚQöRÃ? Ğ˜AUGĞ“eWKMü.'},{{{'Ğ˜ÿ ö '},5,{'ìBy Ñ^ =NP[ŞÙùGĞ¢AACySp.'},{mood=2},'16'},{{'ĞœÉA e'},4,{'ûõCİVjÇGĞr^rËöPjöôËü.'},nil,'4'},{{'Ğ­wÄ*+àN?'},3,{'şNFÁ[FVBTN.'},{mood=5},'35','4'}},'alone'},
{{'ûÛP+I=J&GÀÁRCVÃ?ü'},{{{'øCäèö'},6,{'ûìK&üGĞ˜*OBsK=N.'},nil,'124'},{{'÷äéJUğFL@W'},5,{'÷Á[FAK-ÙùÒLIKjN.'},{mood=3},'356'},{{'Û EsQ? ÀÚVj'},7,{'Ğ VjPS@SÏGÛŞJFC öhÁ.'},{stress=3},'26'}},'boss'},
{{'ûĞ•AP DòÑHFôÎERJ?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢tÜRdFÑwÄPL]GĞ“XÓéhÃü.'},{fame=1},'126'},{{'÷WfKÍ sQ'},4,{'ûĞ¥YI-wÃ]!ü'},{mood=3},'35'},{{'øCèhÚ'},3,{'ûõYÒğCAïÏGĞ–JF&ÚBÉÚàö[ü.'},nil,'4'}}},
{{'ûõOASÇÍHÖËMFUBSMÍHÖOGşÚEQ?ü'},{{{'õ'},4,{'ûĞ¯ {[|d}FwÄÒWTNüGĞ“dM*H.'},{craft={12,1}},'2'},{{'Ğ–UfuBÙ'},5,{'ûĞ˜İHüFÚàN[ {u|=}.'},nil,'135'},{{'úFEL+'},4,{'ÀEÁÏ eFEÁÏWtG÷Dt.'},nil,'6'}}},
{{'û÷OtP ğ? øBoLÌGĞ˜LÌfKXàOü.'},{{{'Ğ˜OtPLÁ'},3,{'À BdGúCDeÏ yÑŠZAr+MS.'},{mood=5,energy=-3},'246'},{{'À'},6,{'Ày+B eFwiRJÊöôö.'},{satiety=5},'135'},{{'Ğ¯P sÏCÉOö'},1,{'ûĞ¨ğ? ĞsÏ?ü úö[@Cğ.'}}}},
{{'ûĞ“VjÇFN X~= GÛ@HBsdÙ?ü'},{{{'ìdFÚrSM['},8,{'õHŞPdéUCHqæCÅ.'},{cash=-2},'12'},{{'ĞÓIÉiÁï'},2,{'ûĞÓIN CLÁüGıÁ@BKU.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀzMCYBÙuü.'}}},'autumn'},
{{'ûĞ¯ {Z|Z}ŞXM[GìOGĞ˜A=ÈÎQGĞ§wDO?ü'},{{{'øCæÌIÕ sd'},5,{'÷MN sdGìdWYMP YNGĞ UEÎQ.'},nil,'24'},{{'Ğ£æÌFI~='},4,{'Ğ§LÕR+Sö {u|=}ë^ CÃFÜİjP^.'},nil,'15'},{{'Ğ‘ÎÈÃ?'},7,{'ıyòET&GúOÜÙ.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£èFæEÉNü.'},{{{'Ğ£Ö['},6,{'ûÛŞdÏhùGì~MCÿü.'},nil,'1356'},{{'÷îÈT Ã'},2,{'ûĞ£JüGĞ¢tLQBß^QCèNëO.'},nil,'24'},{{'Ğ¯P Ñ^RCOOö'},3,{'ûĞ£ÏhYNGÛF=MFUQü.'}}}},
{{'ûĞ§wPWdAİjÿÎE^?ü'},{{{'Ğ›öFK^@ËU'},5,{'ûÀOZ]GĞ¯Í {d|dà}PUCAö I{JS|JS}ü.'},nil,'126'},{{'ú'},5,{'ıNPÌILGÀHÿN[ sØ.'},{mood=2},'45'},{{'ı'},2,{'ûĞPYqÃÏhSVü.'},nil,'6','1'}}},
{{'ûÛéÉLBpZpGÛ*HèòÉÎECYü.'},{{{'Ğ˜ Á?'},5,{'ûıeGĞ¯ {jVJ[|jVJd}@EÔBAÉ{ÄJ[|ÄJd}ü.'},{mood=4},'356'},{{'À'},4,{'ûøÎGşY áJ[@VXUü.'},nil,'14'},{{'÷Ïß@Ui'},3,{'ûş ?ü'},nil,'2'}}},
{{'ûĞ¯WJ{|}FiRSÎGõMCÅ@XàHFYèMCÚè-&ü.'},{{{'õÇIAKà~M'},2,{'ûĞ¢æEiCRCVjMü.'},{cash=3,mood=2}},{{'úîQ['},6,{'ûĞ“jGĞ¢ÚBYIKüGĞ˜ DMÒSË.'},{satiety=25},'24'},{{'úö'},7,{'Û*LXXAHÊGıXàåôÃÏó'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûıNAOÊöFYËBLÔ[@UGĞ§wÄWØİVjM?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ÒçGúAÉñÇ:*BOYNFBUÎRNü.'},nil,'2'},{{'Ğ˜ '},5,{'û{ì|ì}GĞ¢LUCéU ÃFäùUVRNü.'},nil,'14'},{{'ú@+AĞœes'},5,{'ûĞRJÚAYßÚ?ü'},{mood=4},'35'}},'kids'},
}local dc={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}O.LIKE=dc
local eT={{'work',{'ú '}},{'town',{'ú '}},{'life',{'Ğ däÖE&'}},{'joke',{'À'}},
{'gossip',{'Ğ§wVjÇ ö?'}},{'complain',{'ÀçJVQ['}},{'advice',{'÷äÖVN'}},{'praise',{'÷îÈzÇ]'}}}local eD={{' et@'},{' '},{'Á'},{'  '}}
local function ax(af)return af.cid..':'..af.name end
function O.temper(af)return af.tr or 1 end
function O.moodOf(af)local A=am(af.cid*31+#af.name*7+af.slot,I()+77,10);return A<=3 and 1 or A<=7 and 2 or A<=8 and 3 or 4 end
local function cz(af)local t=q.Cities()[af.cid]
local C=aF.econState and aF.econState(t)return{npc=af,p=b.person,t=t,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=C and C.mult or 1}end
local function bT(t)local bs,L=nil,1e9
local f,m=q.xy(t.cells[1])for Q,aJ in ipairs(q.Cities())do
if aJ~=t and not aJ.ghost and aJ.cells[1]then local r,y=q.xy(aJ.cells[1]);local R=math.abs(r-f)+math.abs(y-m)+am(Q,I()+3,4);if R<L then bs,L=aJ,R end end
end
return bs
end
function O.fill(...)return(c.F[5050]or c.cold(5050,function()return aF,T,d,J,aT,z,O,b,q,l,bK,bT end))(...)end
local function cT(...)return(c.F[5051]or c.cold(5051,function()return cq,O,cz,l end))(...)end
O.pick=cT
function O.advice(...)return(c.F[5052]or c.cold(5052,function()return aF,cq,aS,d,O,b,q,cz,bT,I,am,B end))(...)end
function O.open(af)af.tr=af.tr or 1
aT.selectedNpc=af
O.ask,O.said,O.list=nil,nil,nil
O.line=cT(c7,af,af.tr)b.err=nil;b.screen='talk_npc'end
aT.openTalk=O.open
c.mods.social.openTalk=O.open
local function fm(g,cQ,gf)g.mood=K((g.mood or 60)+cQ,0,100);g.stress=K((g.stress or 0)+gf,0,100)end
local function fH(af,h)local a=aS.addContact(af.name,af.role,af.cid,0);a.trust=K((a.trust or 14)-h,0,100)end
function O.say(...)return(c.F[5053]or c.cold(5053,function()return bZ,c9,aS,d,da,db,dc,bl,dl,aZ,aT,O,b,l,fm,bK,ax,fH,w,I,cT,am,B end))(...)end
function O.question(af,h)local f,Z=cz(af),{}for Q,R in ipairs(a7)do
if not R[3]or cq[R[3]](f)then local bU;for U,k in ipairs(O.seen)do bU=bU or k==100000+Q end;if not bU then Z[#Z+1]=Q end end
end
if h==nil and#Z==0 then return end
local Q=h or Z[l(#Z)]O.seen[#O.seen+1]=100000+Q
if#O.seen>60 then table.remove(O.seen,1)end
O.ask=Q;O.askText=O.fill(a7[Q][1],af)end
O.questions=#a7
function O.answer(...)return(c.F[5054]or c.cold(5054,function()return a7,c,aS,d,J,O,b,K end))(...)end
local function bP(...)return(c.F[5055]or c.cold(5055,function()return T,d,aT,O,b,w,I end))(...)end
local function fJ(...)return(c.F[5056]or c.cold(5056,function()return aS,d,aT,O,b,q,K,I end))(...)end
local function fA(af)local g=b.person
if I()-(aT.helpedDay[af.name]or-99)<14 then b.err=d('Ğ­Y@ÅR+ÜirÚGÀ~çMCÅR+S.');return end
c.tx(function()aT.helpedDay[af.name]=I();g.hasRec=true
if g.cash<15 then g.cash=g.cash+12 end
b.log(d('ı'),af.name..d(':@Æ^Uèù.'))O.said=nil;O.line=d('ûı@ÅBÉJGĞ—iXöWVüGĞ ^UèùŞPd.')
end)end
function O.give(...)return(c.F[5057]or c.cold(5057,function()return c,aS,d,O,b,K,F,ax,M,I,B end))(...)end
local function aw(...)return(c.F[5058]or c.cold(5058,function()return a7,d,eD,aT,z,eT,O,b,K,F,fA,ax,bP,fJ,w,M end))(...)end
local dj={{{'û{h},   ö , Ñ  :  ${a}. ı  ö ö,     . õ   ü.'},
{'ÀzÁRöFÁ ËGûĞ—GõCOG${a}FAWVBSVGúiôLÕ@C+SFÉiü.'},{'ûşeBsXSFBuBRdßjZùBAOLGøBNL=BïÜ${a}FLÕ@C+SAOMöü.'}},
{{'ûĞ¥oPDZôt~×ëÃ&ùGĞ§t~×RCJN[FBRCGøU JÚ ${a}ëC+Sü.'},
{'ûĞ›^@LMéAoDÅUFÕR *HDESVP Ñ„G${a}FAÄËöGÀj[?ü'}},{{'ûøöWÑŠJBåGõ*^WfMP ÚeGúoP~]FNCÅAA${a}ëØü.'},
{'ûÀIOJZdFNAÇP Gş ÃFoBÃFïÏ ÅAA${a}ëÅü.'}},{{'ûĞ¢ÁÿBLÕNGõÿhAØsFAThjê "áe]FÑwiÇ"GøÏ ÅAA${a}ëSÎü.'},
{'ûşZ*&]GıÁØFK^ôwNÁhÑG${a}ëtAA~ËİÅTFAKçIÃ?ü'}},{{'ûìBWÆÑiUFBéUWUGÀáIBU? Ğ¢LÇIC${a}FÉ=ü.'},
{'ûĞœUròNStëÊFBDLİVjMf"Ğ–UMÌIPÓÌU"GÀ~UF? Ğ­w${a}ÒØü.'}},{},}function O.request(cU,dA)
local Z=dj[cU.tpl or 0]if not Z or#Z==0 then return dA end
local e=(#cU.name+(aT.lastReqDay or 0))%(#Z+1)if e==0 then return dA end
local k=z(Z[e]):gsub('{h}',bK(b.person.name)):gsub('{a}',tostring(cU.amt))return J.say({k,k},{})end
O.pools={HELLO=c7,SAY=bl,BAD=bZ,JOKE=c9,LAUGH=da,SILENCE=dl,LIFE=db,ASK=a7,REQ=dj}
local function bV()O.askDay={};O.seen,O.known,O.gift,O.last,O.ask,O.line,O.said,O.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bV,week_end=function()for e,L in pairs(O.gift)do if I()-L>30 then O.gift[e]=nil end end;O.askDay={}end,
extra=function()return{s=O.seen,k=O.known,g=O.gift}end,setExtra=function(f)bV();O.seen,O.known,O.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aw},})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,aF,aS,T,J,ac,bn=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local S={w={},sold={},line=nil}
b.Goods=S
local l=J.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local function cP()return b.year*12+b.current()end
local ap=ac.catalog()local bA=#ap+1
local cu={{{'ÀHA åT'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  ö'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'øoíBDCdGĞ–Y*H.'}}}},
{{'şÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ø  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'şÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢ '},0.1,0.2,2,0,1,1,70,{'øLÄ -9FuMPWuf~HDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'şeíuÑ„N'},0.4,0.8,4,1860,1,2,75,{'ı . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ—RKZ Eó'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘Ôí='},1.2,1.0,5,0,1,2,65,{'ø -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'şTRDT'},0.8,0.7,3,0,1,1,70,{'øLÄ -20FeC-4GĞ£H D]'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'øÔEÉ=ÓIq$3.'}}}},
{{'Ğ¢qÅT'},0.2,0.3,3,0,1,1,80,{'øLÄ -10FeC-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ş '},1.6,3.0,14,0,2,1,70,{'À^ ÎCÆ15%GÀLöR+Sö Ô'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—hCXNGĞ›N^ MÍÕ@S'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'õNL*zLZP qÁPR.'}},made={9}}},
{{'Ğ¨ÁV*Qê'},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'øLÄ -1PR+SöGĞ›öM áQ[Pİá'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—u áJ[Pô*zçGĞ•Òi ó'}}}},
{{'Ğ‘ '},0.1,0.8,3,0,2,1,55,{'õ   +4  ö'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'ıAZA~Xu'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§ö  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘MUÏRj'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'ÀjÕJpFKíZAÄNIó'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ø +3  ö,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷Ó+AKDòÒGÀY^RCÒ.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ı:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'Ğ Á'},5.0,14.0,30,1926,3,1,55,{'ı:  +3. ø:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ı:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨=éoT'},9.0,25.0,38,1870,3,1,50,{'ı^f$2.5PR+SöF~HDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'øLÄ -2PR+SöGÀHåÈy]'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœQPWtI~V Y ÁíÓ+.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  ö, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤YOŞJGõjrJP TFÜTÍŞPO.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'ı^f+BCÆ$1PR+SöGĞ‘ÊNFN'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'ÀzPïGĞ‘HIYODÁ.'}},made={16,15}},1975},
{{'Ğ¤ËPİj'},3.0,10.0,4,0,3,1,55,{'ı:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤ËWHZ ÙDGĞ“VjÇF-BØTGĞ˜A-Bd.'}}}},
{{'şYPßjo'},3.2,9.0,2,0,3,1,40,{'ø -3,  +3. Ğ•  $0.7  ö'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'şYPÒAdB]AKZ EÊ^.'}},lose={1,{'şYŞÁ*ESiGşÚBñÁ[FÉîJ.'}}}},
{{'øÅÏCd'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›ö '},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'õÒXCäZFYjhdGĞ§dVŞCÉ.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  ö,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'ÀòKGĞ›ÄGÀHhçC Ä.'}}}},
{{'Ğ ^×PÒÁÒ^'},1.5,2.0,5,0,4,1,70,{'ø +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷j& ×YV'},0.3,0.3,3,0,4,1,60,{'Ğ¨ ö ÿ: +20%. Ğ— 12  ö'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷iMSINV~'},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  ö, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'ı^&h&'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ø   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷~ suV'},1.4,1.5,12,0,4,2,45,{'À +1  ö, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'ÀVU=ß&'},0.7,0.9,5,0,4,1,60,{'ş +1,  +4  ö. Ğ‘ö '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷*EV^ ù*zÓIKeM.'}}}},
{{'Ğ£ Ñ'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  ö, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'Û*HñZAà E=UAÙ].'}},made={23}}},
{{'ÀÔ~MS'},0.3,0.4,3,1850,4,1,65,{'Ğ dîÊN EWÓ+&İeè'},{k='now',fx={mood=2},guide=true}},{{'ĞœDBêjBĞ¤T'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ı   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœDBîJdIOGĞ¥eFD.'}}},1962},
{{'õ'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  ö, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£KMSÏCTÙ'},0.1,0.1,5,1860,5,1,70,{'øLÄ -25F~HDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'ÀeêÍ~HD'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘oq~'},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'Ğ CLQğ'},0.2,0.3,2,0,6,1,80,{'Ğ¤ÌğhÅ:RLÄ -2PR+SöF12R+S'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ş×ÏhÑ„='},0.4,0.4,6,1900,6,1,60,{'øö  '},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'õ   +5  ö. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢LÓ ï ÔzGĞ­wAÎEK+&CV.'}},made={22,16}}},
{{'Ğ‘ ù'},0.3,2.0,2,0,7,1,70,{'À~HGĞ§LÕR+Sö sN'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ı :  +6. õ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„eÊôT'},0.3,0.6,7,0,7,2,45,{'À~H@WØGĞ¥ÅT'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§íOZdIÆDGĞ§ÁF].'}},made={17,25,16}}},
{{'÷L=ÍH'},0.1,0.1,30,0,7,2,40,{'ı . ú +8%. Ğ— '},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘HIODÎïdGĞ˜AÁ ODÎïÙ.'},city=2},made={5}}},
{{'Ğ›YLÏhZN'},0.0,0.0,2,1860,7,1,80,{'ÛåÊN TW+GúÜÓ+'},{k='now',lottery=true,fx={}}},{{'ÀQÏ*&'},0.5,0.6,3,0,7,1,100,{'ĞœÃ=İjáGõ@Åİeè@e'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“o=WDT'},0.2,0.3,2,0,7,1,100,{'ĞœÃ=İjáG÷Ó+AÁRCöÇ'},{k='gift',n=200,g=1,like='35',here=1}},{{'ş '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'şÅ]Pe&'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ Õ= QT'},0.6,1.0,8,0,7,1,100,{'ĞœÃ=İjáGĞœDLiROM['},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ğ“jÏhJi'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'õ '},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷à]Rç'},0.2,0.2,7,0,7,1,100,{'ĞœÃ=İjáG÷yÌ+&ŞÊN'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'õUCéeğ'},0.8,0.8,4,0,7,1,100,{'Ğœ . ø +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÅDJÏh'},1.1,1.0,12,0,7,1,100,{'ĞœÃ=İjáGĞ‘ÿCÜ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'õ CKîJÓIÊCÙùGĞ£DJó'}}}},
}local i,bc={},{}for U,h in ipairs(cu)do
local G=#ap+1
ap[G]={G,h[1][1],h[1][2],h[2],h[3],h[4],h[5],h[6]==1 and 1 or h[6]==5 and 7 or 3,nil,h[11]}h[10].dep,h[10].class,h[10].seen=h[6],h[7],h[8]i[G]=h[10];bc[G]=h[9];ac.SLOT[G]=h[10].on
end
S.G,S.first=i,bA
local eG={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local en=#cu
cu=nil
local ep={{'Ğ•'},{'ú'},{'ı'},{'ş'},{'Ğ'},{'ı'},{'À'},{'÷ '}}function S.dep(G)return i[G]and i[G].dep or eG[G]end
local fQ=ac.note
function ac.note(G)return bc[G]and z(bc[G])or fQ(G)end
local function dP(t,o)if o.made and t.now>0 then for U,R in ipairs(t.items)do for U,x in ipairs(o.made)do if R==x then return true end end end end
end
local function cX(t)local dH=t.cells[1]
for L=1,6 do local W=q.near and q.near(dH,L)or nil;if W and q.W(W)~=nil then return true,q.W(W)==0 end;if W and q.stream and q.stream(dH,W)then return true end end
end
S.wet=cX
function S.stock(u,L,a2)local t,o=q.Cities()[u],i[L[1]]if not t or t.ghost or b.year<L[7]or(L[10]and b.year>L[10])then return 0 end
if o.here then return u%10==o.here and 4 or 0 end
if dP(t,o)then return 6+u%4 end
if t.class<o.class then return 0 end
if t.class==1 then
if o.dep==4 or o.dep==5 and not aF.has(t,3)then return 0 end
if not aF.has(t,19)and o.dep~=1 then return 0 end
end
local c0=q.Z(t.cells[1])
local a_=o.seen-(t.class==1 and 22 or t.class==2 and 6 or 0)if o.south then a_=a_+(c0==3 and 45 or c0==1 and-22 or 0)end
if o.zone and c0~=o.zone then a_=a_-40 end
if o.sea then local N,k=cX(t);a_=a_+(k and 45 or N and 10 or-35)end
if o.warm then local x=a2%12;a_=a_+((x>=4 and x<=9)and 25 or-35)end
if(am(u*97+L[1]*13,5,100)+am(u*89+L[1]*7,a2,100))/2>a_ then return 0 end
return 1+am(u+L[1],a2+9,4)+(t.class>=3 and 2 or 0)end
local dI,gw=ac.initTownState,ac.unpackTownState
function S.restock(ah)local a2=cP()if ah.stock[0]==a2 then return ah end
local dE=dI(ah.cid)for U,L in ipairs(ap)do
local G=L[1]if i[G]then ah.stock[G]=S.stock(ah.cid,L,a2)else ah.stock[G]=w(ah.stock[G]or 0,dE.stock[G]or 0)end
end
ah.cash=w(ah.cash or 0,dE.cash);ah.stock[0]=a2;ah.dirty=true
return ah
end
function ac.initTownState(u)local ah=dI(u);ah.stock[0]=nil;S.restock(ah);ah.dirty=false;return ah end
c.mods.items_housing.initTownState=ac.initTownState
local fZ=ac.localPrice
function ac.localPrice(...)return(c.F[5059]or c.cold(5059,function()return i,b,q,dP,w,fZ,am,B end))(...)end
function S.payout(t,G)local L,o=ap[G],i[G]local g=ac.localPrice(t,L)if not o then return w(1,F(g*0.55))end
if o.here then return w(1,F(g*0.8))end
local bg=o.n and S.w[G]and K(S.w[G]/o.n,0.2,1)or 1
return w(1,F(g*(o.keepPrice and 0.75 or 0.5)*(o.keepPrice and 1 or bg)))end
function ac.sell(...)return(c.F[5060]or c.cold(5060,function()return c,ap,S,ac,d,bn,b,q end))(...)end
local e3=ac.buy
function ac.buy(u,G,br)local f_=not br and ac.canWear(G)local at,fM=e3(u,G,br)if at and f_ then ac.tidy();b.err=d(ap[G][2],ap[G][3])..d('fËUEAORNFíy~=.')end
local o=i[G]if at and o and not br and o.n and(ac.bag[G]or 0)==1 then
S.w[G]=o.n
if o.start then J.fx(b.person,o.start,{})end
end
return at,fM
end
function S.take(G)local h=ac.bag[G]or 0
if h<=0 then return false end
ac.bag[G]=h>1 and h-1 or nil
S.w[G]=h>1 and i[G]and i[G].n or nil
return true
end
function S.use(...)return(c.F[5061]or c.cold(5061,function()return c,ap,aF,i,S,ac,aS,d,J,z,b,q,K,l,M,B end))(...)end
local function gs(G,bR)if(ac.bag[G]or 0)>0 then return'bag'end
if i[G].home and bR and(bR[G]or 0)>0 then return'home'end
end
local function fG()local a,g=q.S(b.hero),b.person
if not a or g.housing=='none'or g.homeCid~=a then return nil end
local ah=bn.activeTownId==a and bn.activeTownData or bn.swapActiveTown(a)return ah and ah.locker
end
function S.bonus(az)local h=0
for G,R in pairs(ac.bag)do if R>0 and i[G]then h=h+(i[G][az]or 0)end end
return M(h,30)end
function S.has(az)for G,R in pairs(ac.bag)do if R>0 and i[G]and i[G][az]then return true end end return false end
function S.liking(G,d9)local o=i[G]return o.like and o.like:find(tostring(d9),1,true)and 2 or(G+d9)%5==0 and 0 or 1,ap[G][6]
end
function S.gifts()local Z={};for G,R in pairs(ac.bag)do if R>0 and i[G]and i[G].g then Z[#Z+1]=G end end;table.sort(Z,function(r,y)return ap[r][6]==ap[y][6]and r<y or ap[r][6]>ap[y][6]end);return Z end
function S.tip(u)local t=q.Cities()[u]
for U,L in ipairs(ap)do
local o=i[L[1]]if o and o.here==u%10 then return d('ûĞ‘ , : '..b.lower(L[2])..'. õ      ü.')end
end
end
local gv={}function S.week(g,aU)local bR,an,aK=fG(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local t=q.city(b.hero)local a1,x=b.heat(b.hero),b.current()local W=b.Jobs and b.Jobs.current
for G=bA,#ap do
local o=i[G]
local aE=o.k~='now'and gs(G,bR)if aE then
local fR=not(o.hot and a1<24)and not(o.cold and a1>0)and not(o.hands and not(W and(W.load or 1)>=2))and not(o.water and not(t and cX(t)))and not(o.home and not bR)if fR then
for e,n in pairs(o.wk or{})do an[e]=an[e]+n end
if o.craft and(o.craft[2]<=2 or I()%(o.craft[2]*7)<7)then aK[#aK+1]=o.craft[1]end
if o.bad and l(100)<=o.bad[1]then J.fx(g,o.bad[2],{});b.log(d('õÿ'),z(o.bad[3]))end
end
if aE=='bag'then
local fv=o.lose and l(100)<=o.lose[1]and not(o.lose.city and(not t or t.class<o.lose.city))and not(b.jailed and b.jailed())
if fv then S.take(G);b.log(d('õÿ'),z(o.lose[2]));if aU then aU.note=z(o.lose[2])end
else
S.w[G]=(S.w[G]or o.n or 50)-1
if S.w[G]<=0 then
S.take(G)b.log(d('õÿ'),d(ap[G][2],ap[G][3])..(o.dep==4 and d(':*HM×EAY×EÓ+.')or G and o.warm and d(': .')or o.dep==5 and d('fsuZÓ.')or d('fYZEØÁ.')))
end
end
end
end
end
g.mood=K((g.mood or 60)+K(an.mood,-5,7),0,100);g.stress=K((g.stress or 0)+K(an.stress,-7,5),0,100)if an.health>0 then T.heal(g,M(2,an.health))end
g.energy=K(g.energy+K(an.energy,-8,8),0,100);g.satiety=K((g.satiety or 50)+K(an.satiety,0,14),0,100)
local a=an.cash+(S.cents or 0)local ed=a>=0 and F(a)or-F(-a)S.cents=a-ed;g.cash=w(0,g.cash+ed)for e=1,M(2,#aK)do if T.craftLevel(g,aK[e])<45 then T.gainCraft(g,aK[e],1)end end
local a2=cP()for e in pairs(S.sold)do if tonumber(e:match('^%d+:(%d+)'))~=a2 then S.sold[e]=nil end end
end
local ge,f3=T.stepEnergy,T.illnessRisk
function T.stepEnergy(g,a)local C=ge(g,a);if(ac.bag[bA+10]or 0)>0 then C=math.ceil(C*0.85)end;return C end
function T.illnessRisk(g,az)local A,aB=f3(g,az)local x=b.current()if(x==12 or x<=2)and((ac.bag[bA+11]or 0)>0 or S.has('warmth'))then A=w(1,A-2)end
return A,aB
end
function S.used(...)return(c.F[5062]or c.cold(5062,function()return ap,en,bA,i,S,b,q,w,cP,am,B end))(...)end
function S.buyUsed(...)return(c.F[5063]or c.cold(5063,function()return c,ap,i,S,T,ac,d,bn,b,F,w end))(...)end
local function f8(...)return(c.F[5064]or c.cold(5064,function()return ap,aF,ep,i,S,T,ac,d,bn,z,b,q,F end))(...)end
local function bV()S.w,S.sold,S.cents,S.d,S.line={},{},0,1,nil end
c.reg('goods',{reset=bV,week_end=S.week,extra=function()local k={};for e in pairs(S.sold)do k[#k+1]=e end;return{w=S.w,s=k,c=B((S.cents or 0)*100)}end,setExtra=function(f)bV();S.w=f.w or{};for U,e in ipairs(f.s or{})do S.sold[e]=1 end;S.cents=(f.c or 0)/100 end,
screens={shop=f8},})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,aS,T,J,aL,cs,as=b.World,b.Know,b.Hero,b.Scene,b.Week,b.Jobs,b.Transit
local l=J.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local a8=25
local H
local function aM()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
H=aM()local j={}b.Band=j
function j.get()return H end
local dm={{{'øHÏCÌ&'},0,2100},{{'õJqH×'},0,1950},{{'ıVhjÃ'},1850,2100},{{'ı'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞjT*Ì'},1955,2100},{{'Ğ­H=éT'},1980,2100},
}local c8={{''},{''},{''},{''},{''},{''},{''}}local au={{''},{''},{''}}local eF={{'Ğ¢At~='},{'À&hOÊ'},{'÷ñÏPNL'},{'Ğœ+Ïh&'},{'÷Ó+A&'},{'Ğ›ÏCDXå'},{'õeC&'},{'ìd]P~'},{'Ğ  '},{'ÀXÏPu'}}
local eQ={{'À'},{'Ğœ'},{'÷'},{'ø'},{'Ğ‘'},{'÷'},{'õöÁ'},{'Ğ§'},{'÷'},{'À'}}
local eR={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local a9={{{'øBÙùF Ñ„u='},40,0,30,1,0},{{'şÑ„'},70,3,90,1,0},{{'ş'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}j.HALL=a9
function j.fame()local r,y=0,0
for e,t in ipairs(q.Cities())do if not t.ghost then r=r+(H.pop[e]or 0)*t.class;y=y+100*t.class end end
return y>0 and B(r/y*100)or 0
end
function j.rank(E)E=E or j.fame()return E>=60 and d('')or E>=35 and d('Á')or E>=15 and d('d =öPßO')or E>=4 and d('ÃÏCöù')or d('dríÉ=ö')
end
local function bH(g,h)return K(B(g),0,h or 100)end
local function bF(u,h)if not u or not q.Cities()[u]then return end
H.pop[u]=bH((H.pop[u]or 0)+h)if H.pop[u]==0 then H.pop[u]=nil end
end
j.addPop=bF
local function gb(u,h)local f,m=q.xy(q.cityHex(u))
for e,t in ipairs(q.Cities())do if e~=u and not t.ghost then
local r,y=q.xy(q.cityHex(e))local bJ=(r-f)^2+(y-m)^2>(b.year>=1925 and 144 or 64)if not bJ or b.Great and b.Great.mast()then bF(e,h*(bJ and 0.15 or 0.3))end
end end
end
local function bS(h)for U,x in ipairs(H.m)do x.h=bH(x.h+h)end end
local function aY()return T.craftLevel(b.person,a8)end
local function bQ()local k=aY()*0.5;local h=0
for U,x in ipairs(H.m)do h=h+x.s end
if#H.m>0 then k=k+h/#H.m*0.3+H.tie*0.2 else k=k+aY()*0.15 end
if b.Goods and b.Goods.has('music')then k=k+4 end
return K(k/10,0,10)end
j.level=bQ
local function cI()local y;for U,k in ipairs(H.songs)do if not y or k.q*10+k.h>y.q*10+y.h then y=k end end;return y end
j.hit=cI
local function a4(h)local g=b.person;if g.energy<h+5 then b.err=d('øNWZG÷=JBYMó');return true end end
function j.start(aI,ah)return c.tx(function()H.on=true;H.name=aI;H.st=ah;H.day=I()if aY()<8 then T.gainCraft(b.person,a8,8)end
b.log(d('Ğœ'),d('õ   ù   û'..aI..'Â».'))
if b.Past then b.Past.add(d('À : û'..aI..'Â».'))end
return true
end)end
function j.rehearse(...)return(c.F[5065]or c.cold(5065,function()return c,H,a8,T,d,b,aL,bH,l,bS,I,aY,a4 end))(...)end
function j.compose(...)return(c.F[5066]or c.cold(5066,function()return c,H,a8,T,d,z,eQ,eR,b,aL,K,l,I,B,aY,a4 end))(...)end
function j.people(...)return(c.F[5067]or c.cold(5067,function()return H,c8,z,b,am end))(...)end
function j.hire(x)if#H.m>=4 then b.err=d('õdŞCÇHGĞ¨ÃRCÕNëÑ„.');return false end
if x.s>35+j.fame()and x.s>aY()+25 then b.err=d('û÷Pi? şÚè-&GşÚBEdŞQü.');return false end
return c.tx(function()H.m[#H.m+1]=x;H.tie=w(5,H.tie-12);b.err=x.n..d('ÒLIPi.');b.log(d('Ğœ'),b.err);return true end)
end
local function cM(e,aB)local x=table.remove(H.m,e);H.tie=w(5,H.tie-10);b.log(d('Ğœ'),x.n..': '..aB);return x end
function j.fire(e)return c.tx(function()cM(e,d('ODJp.'));bS(-6);return true end)end
local bx={
{{'õ*H~CCÔGş-wWK.'},1},{{'Ğ¢öPÒFöDBMNPÃCR.'},1},{{'Àå*zopIÙG÷zPÒNt W .'},2},
{{'Ğ—J*MFÜçIEåó'},2},{{'ş-wYMëdGĞ•EÓ+WYMëÎEd.'},3},{{'ÀÙíOÊNrXêGÀYXê*OBeFÜÁ ó'},3},
{{'÷İJÁAzQfûĞİCÄÒRZp?ü ÷.'},4},{{'ÀÚdWNGĞ—JİMqÁFwÄWTNó'},4},
{{'Ğ¢öÒWiöGøÊ&CÉKÇFÜKö.'},5},{{'ÀLÄh*zÁW*àQ^GøBÁ DHíP*Ì&.'},5},
}local eq={{'Ğ‘DÅöFAH'},{'Ğœ+UïöFKXÓ'},{'÷'},{'ÀÚVjÖ J^'},{'Ğ“àïö*Ìö'}}local et={{'ÀX ~M ~^GĞ‘Ñ„NùB×ùNW ÚNMSt.'},{'øBK+RYC&wÉNfÇ[WÔ.'},{'Ğ§d sGÀYXêÒçó'},{'Ğ¥YFK^Ò=FK^ uAÊ.'},{'ÀöPGÛ*HDELMCHÑ„u.'}}
local bZ={{'Ğ‘DOPBDCJ.'},{'Ğœ+U]G÷Ù^Gş-wïPÒuJ]D.'},{'÷XEKOZÓI^FwÎEJ.'},{'Ğ¨ÔíBEÇÚEBAi áJd.'},{'Ğ“àïö*Ìö DOZAÉVt.'}}
function j.halls(u)local t=q.Cities()[u];local ak={}for e,v in ipairs(a9)do if t.class>=v[5]then ak[#ak+1]=e end end
return ak
end
function j.crowd(u,e)local v,g=a9[e],H.pop[u]or 0
local bW=e==1 and 0.5 or K(0.3+g/100*0.8-(e-2)*0.07,0.06,1)if H.last[u]and I()-H.last[u]<28 then bW=bW*0.45 end
local t=q.Cities()[u]return w(3,M(v[2],B(v[2]*bW),B((t.live or t.pop)*0.25)))end
function j.play(...)return(c.F[5068]or c.cold(5068,function()return c,H,bx,a9,d,j,b,q,l,F,bQ,I,B,a4 end))(...)end
function j.effect(r)local o,g=H.gig,b.person
if not o.hall then o.hall,o.air=K(20+o.p*5,5,70),60 end
local ec=bx[o.q[o.i]][2]==r
local v=({22,14,10+B(bQ()),9+B(g.stats[5]*0.7),o.hall>=60 and 34 or 20})[r]local dr=({-28,16,-14,8,-26})[r]if not ec then v=B(v/3)-2 end
if r==1 and o.prev==2 then v=v+9 end
if r==o.prev then v=B(v/2)-2 end
if o.air+dr<0 then v=-8 end
return v,dr,ec
end
function j.number(...)return(c.F[5069]or c.cold(5069,function()return c,H,bZ,a8,et,a9,T,d,j,z,b,q,aL,bF,bH,K,l,F,w,bS,I,B,gb end))(...)end
function j.record(...)return(c.F[5070]or c.cold(5070,function()return c,H,d,b,q,cI,bQ,I,B end))(...)end
local function cY()return H.m[1]and H.m[l(#H.m)]end
J.ext.pop=function(U,n)local a=q.S(b.hero);for e in pairs(H.pop)do bF(e,n)end;if a then bF(a,n)end;return d('Ğ˜Ã]DIÅ ')..(n>0 and'+'or'')..n..'.'end
J.ext.band=function(U,n)bS(n);H.tie=bH(H.tie+F(n/2));return d('øDHhÅ ')..(n>0 and'+'or'')..n..'.'end
J.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return H,d,J,l,cM,bQ end)J.ext.muz=function(g,n)T.gainCraft(g,a8,n);return T.craftName(a8)..' +'..n..'.'end
local function a6(g)if not H.on or not g.alive then return end
for a,n in pairs(H.pop)do local h=n>5 and n*0.985 or n-0.2;H.pop[a]=h>0.5 and h or nil end
local E,an=j.fame(),0
for e=#H.recs,1,-1 do local A=H.recs[e];an=an+A.q/100*(2+E*0.9)*A.w/40;A.w=A.w-1;if A.w<=0 then table.remove(H.recs,e)end end
an=B(an);H.roy=an;if an>0 then g.cash=g.cash+an end
for U,k in ipairs(H.songs)do k.h=w(0,k.h-1)end
if#H.m>0 and I()-(H.gigDay or 0)>0 then
local cJ=999;for U,L in pairs(H.last)do cJ=M(cJ,I()-L)end
if cJ>35 then bS(-4)end
for e=#H.m,1,-1 do if H.m[e].h<=10 then local x=cM(e,d('ÕßuùLVWË]GĞ£Á İÅ.'));b.err=x.n..d('ÍæCÉPi:@ÜÉEuùLV.')end end
end
if H.n>0 and I()>=H.next and not b.noEvents and not J.q[1]and not(b.jailed and b.jailed())and q.S(b.hero)then
local Z={}for U,e in ipairs(J.names())do local L=e:sub(1,3)=='bd_'and J.mark(e);if L and(not L.group or#H.m>0)and(not L.big or E>=8)and(not L.year or b.year>=L.year)and e~=H.sc then Z[#Z+1]=e end end
table.sort(Z)local e=Z[l(#Z)];local x=cY()if e and J.push(e,J.mark(e).group and{n=x.n,f=x.f,c=x.c}or{})then H.sc=e end
H.next=I()+21+l(21)end
end
b.Rules.add('gig',{'şù'},{'Ğ—BÇI^H OÚNIJfKÓíûĞ—Jü@XÆKAßOö.'},
{'Ğ—JrîÊNFÎENFAÑYR^LrUôÁÏßÊO^GĞ£~MFAuÒNPHCZGĞ‘DåCÌAY&öWZF+UÏCAOVjPOÿöGĞ‘DOWOrC+U]hÁWZFKjWËUGĞ“àïö*ÌöÍLÎMfÚBJŞCB60FuBtM.'},
{'Ğ§tÒCJPßuùFtÍæCUÎqàÄGşuZpIZ:R^LWjÁ[.'})local function fB(...)return(c.F[5071]or c.cold(5071,function()return b end))(...)end
local function d6(...)return(c.F[5072]or c.cold(5072,function()return H,b,K,F,fB,M,B end))(...)end
local function fg(...)return(c.F[5073]or c.cold(5073,function()return c,H,bx,eq,a9,d,j,z,b,q,cI,B,d6 end))(...)end
local function gd(...)return(c.F[5074]or c.cold(5074,function()return H,d,j,eF,dm,z,b,d6 end))(...)end
local function d2(...)return(c.F[5075]or c.cold(5075,function()return H,a9,j,as,q,I,B end))(...)end
j.routes=d2
function j.go(A)local g=b.person
if g.cash<A.cost then b.err=d('øBZNRÜ')..b.dollars(A.cost)..'.';return false end
cs.guardLeaveTown(q.cityHex(A.c),function()local at,x=c.tx(function()g.cash=g.cash-(A.cost-A.tk.fare);return true end)at,x=as.buyTicket(A.tk)if at then if b.person.alive and q.S(b.hero)==A.c and b.screen=='place'then b.screen='band';b.filter=1 end else b.err=x or b.err end
end)end
local function aw(...)return(c.F[5076]or c.cold(5076,function()return H,a8,a9,c8,au,d,j,dm,z,b,q,w,I,B,d2,aY,gd end))(...)end
c.reg('band',{reset=function()H=aM()end,week_end=a6,extra=function()return H end,setExtra=function(f)H=aM();for e,n in pairs(f)do H[e]=n end end,
deal_cards=function(aN)aN[#aN+1]={H.on and'Â«'..H.name..'Â»: '..j.rank()or d('ĞœT:WyOIÅqÕÖßuùLi'),function()b.open('band',1)end}end,screens={band=aw,gig=fg},})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,aS,T,J,aL,aC,aF=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local l=J.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local p
local function aM()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
p=aM()local j={}b.Street=j
function j.get()return p end
local function bu(u)local t=q.Cities()[u or 0];return t and t.country or q.C(b.hero)end
local function a1(u)return p.heat[bu(u)]or 0 end
j.heat=a1
local function bi(u,h)local a=bu(u);p.heat[a]=K(a1(u)+(p.cop[u]and h>0 and B(h/2)or h),0,100)end
local function aI(h)p.rep=K(p.rep+h,0,100);if h>0 then b.Odds.xp(M(12,h*2))end end
j.name=aI
local function bh(g)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(g.inj and-12 or 0)+F(T.craftLevel(g,24)/4)+F(p.rep/8)end
local function bq()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function b8()local h=0;for U,x in ipairs(p.gang)do h=h+x.s end;return h end
local function fC()local h=0;for U,n in pairs(p.turf)do if n>=100 then h=h+1 end end;return h end
function j.title()local e=fC()return e>=3 and d('eIÙù')or e>0 and d('oİeè')or p.rep>=50 and d('d y~Ç De]')or p.rep>=20 and d('  ')or p.rep>0 and d(' ')or d('DCÅğ')
end
function j.boss(u)local t=q.Cities()[u]local h=(p.dead[u]or 0)local bK=z(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ş'}})[am(u*7,731+h,6)])local fO=z(({{'À'},{'ş'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[am(u*11,733+h,7)])
return bK..' '..fO,12+t.class*14+(10-(t.d and t.d.safe or 5))*3+am(u,735+h,15)end
local function ba(u,e4,fp,e9,bp)local a=b.Odds.caught(u,14+(bp or 0))if l(100)>a then return false end
aC.openCase(u,e4,fp,e9,3);b.Politics.addFame(u,-5);return true
end
local function bt(C,fK)local g=b.person
if b.jailed and b.jailed()then return false end
if g.energy<C+8 then b.err=d('øNWZëCS.');return false end
if p.last==I()then b.err=d('øBÎ~ QMGĞ–Ï VÇ*LÄ.');return false end
return aL.spend(fK)end
local function bX(g,h)g.cash=g.cash+h;p.got=(p.got or 0)+h end
local function dO(aa,h)return w(1,B(h*({0,0.7,1,1.5})[aa+1]))end
function j.pocket()local u,g=q.S(b.hero),b.person
if not bt(8,60)then return false end
return c.tx(function()
p.last=I();p.jobs=p.jobs+1;g.energy=g.energy-8;bi(u,3)return b.Hands.gig('purse',{id='purse',c=u,lv=M(3,q.Cities()[u].class),dark=1,back='street'})end)end
function j.shoplift()local u,g=q.S(b.hero),b.person
if not bt(10,60)then return false end
return c.tx(function()p.last=I();p.jobs=p.jobs+1;g.energy=g.energy-10;bi(u,4)return b.Hands.gig('shelf',{id='shelf',c=u,lv=1,dark=1,back='street'})end)end
local function fl()local ai,aD=b.Gigs.ENDS,b.Gigs.NAMES
aD.purse,aD.shelf,aD.burgle,aD.big={'À '},{'ş  '},{'Ğ§Á '},{'Ğ¥ÿ'}
ai.purse=function(a,aa,o)if aa>0 then local h=dO(aa,3+l(5)+q.Cities()[o.c].class*4);bX(b.person,h);aI(1);return d('õ  ')..b.dollars(h)..d('q OÁT.')end
if a.quit then return d('Ğ—QEVÃIÄM[.')end
return ba(o.c,d('ş×=ßO'),12,7,22)and d('õd YSAŞDêFNW.')or d('ÛPJpIABÊJBÉyOJp.')
end
ai.shelf=function(a,aa,o)if aa>0 then
local h=dO(aa,5+l(5)+q.Cities()[o.c].class*5);bX(b.person,h);aI(1);b.person.rations=(b.person.rations or 0)+1
return d('õÿ   ')..b.dollars(h)..d('FAXdBáJdIó')..(aa==1 and ba(o.c,d('ş  '),16,8,-6)and d(' Ğ¥oPKZPCÙùGĞ‘NW.')or'')
end
if a.quit then return d('÷èBrËAîJdIñ].')end
return ba(o.c,d('ş  '),16,8,24)and d('Ğ£DêôLÕ@eGĞ‘NW.')or d('õdPòNGĞœNBVFÒhCàğ.')
end
ai.burgle=function(a,aa,o)if aa>0 then j.enter(o.k,o.c,aa,o.n);o.back='burgle';return d('ıñIYådGı^WM.')end
if a.quit then return''end
return ba(o.c,d('À '),25,9,4)and d('øBzPSWÓ+W Ñ„=ÁGĞ‘NW.')or d('÷yíBse ~yMSÜäXJ.')
end
ai.big=function(a,aa,o)return j.raid(o.k,o.p,aa,a)end
end
function j.mug()local u,g=q.S(b.hero),b.person
if not bt(16,90)then return false end
p.last=I();p.jobs=p.jobs+1;g.energy=g.energy-16
local k=l(5)p.mark={k=k,n=6+l(8)+q.Cities()[u].class*5+(k==2 and 14 or 0)}
J.push('st_mug'..k,{m=p.mark.n});b.screen='scene'return true
end
local b2={{{'şLWrÑ„StGÀzN ÎEİÅFT ÁT.'},20,'bowler'},{{'Ğ“ÓKoP et*JF=ÌSGÀÁqeÊN[W Ñ„=.'},10,'top'},
{{'Ğ“ÅrCUGÀAÉKÿö[P*Lê.'},45,'cap'},{{'÷ÅBŞ^G÷YM*EÆdfûĞ¢ôh?ü'},15,'scarf'},
{{'úD]PUÏFÁPRÚWiWWy.'},60,'helm'},}for e,x in ipairs(b2)do
J.add({['st_mug'..e]={must=true,t={'À'},x=x[1],o={{{'ÀÎOÖe'},function()j.meet(e);return d('ÛPAÒU.')end,{'',''}},
e==4 and{{'ıuÃAhS@E^'},{mood=14,honor=2,satiety=25},{'ı^BuB=jZBdqÇJBSÁ*AdFÉDÌ.'}}or{{'À'},{stress=-2},{'ÀHçhqÉJFTWÎ~ÍPL.'}}}}})
end
b.Rules.add('mug',{'ú'},{'ıVÃADO*HçÎEEO OFt ÎEá.'},{'÷YMFwu@SNFAYCÆÑGĞ AHQfGúON[fduMCeG÷J Ëàğ:WCuGĞ›ÕN B:@LMCÅËGõLÏhYNŞèÁ[RCÎèF× spM YPWZqU.'},
{'Ğ—áILÕßOfuÍÁFASíçNCÙM[PGÛA~fÁ*QÅ.'})local bx={{{'Ğ£RÎEHQ Åğ.'},{'úWYïqKÇZ[.'}},
{{'ú ON[fÿNFÚEKQ.'},{'úßÓM[ëÓÿÁïöŞÙù.'}},{{'úWJ Ëàğ.'},{'ú ïPiRD.'}},
{{'úé+UÜÕN B.'},{'Ğ•EÅíäJB T×ó'}},}local eh={{'Ğ¢VÈSÁ'},{'Ğ—duÖe'},{'÷Öu'},{'ıLÈÎEÅË'}}
function j.meet(e)p.mark=p.mark or{k=e,n=15};p.mark.k=e
p.m={k=e,n=p.mark.n,fear=0,rage=b2[e][2]//4,left=7,cue=l(4),v=l(2)}b.screen='mug'end
local be={{'ĞµĞ¼Ñƒ','ĞµĞ¹'},{'Ğ£ Ğ½ĞµĞ³Ğ¾','Ğ£ Ğ½ĞµÑ‘'},{'Ğ•Ğ³Ğ¾ Ñ€ÑƒĞºĞ°','Ğ•Ñ‘ Ñ€ÑƒĞºĞ°'},{'Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµĞ³Ğ¾','Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµÑ‘'},{'ĞµĞ³Ğ¾ Ñ‡Ğ°ÑÑ‹','ĞµÑ‘ Ñ‡Ğ°ÑÑ‹'},{'Ñ Ğ½Ğ¸Ğ¼%.','Ñ Ğ½ĞµĞ¹.'},{'Ğ£Ğ¿Ğ°Ğ» Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»','Ğ£Ğ¿Ğ°Ğ»Ğ° Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»Ğ°'},{'Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ±Ñ€Ğ¾ÑĞ¸Ğ»ÑÑ','Ğ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»ÑÑ','Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¾ĞºĞ°Ğ·Ğ°Ğ»ÑÑ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ','Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ°ÑÑŒ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ'},{' ÑĞ°Ğ¼%.',' ÑĞ°Ğ¼Ğ°.'},{'Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ» Ğ½Ğ°','Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ»Ğ° Ğ½Ğ°'}}
for N in('ÑĞ³Ğ»Ğ¾Ñ‚Ğ½ÑƒĞ» ÑĞ¶Ğ°Ğ» ÑˆĞ°Ğ³Ğ½ÑƒĞ» Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ¿Ğ¾Ğ½ÑĞ» Ğ¾Ñ‚Ñ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ» Ğ¾Ñ‚Ğ´Ğ°Ğ» Ğ¿Ñ€Ğ¸Ğ½ÑĞ» Ñ€Ğ°Ğ·Ğ¶Ğ°Ğ» Ğ½Ğ°ÑˆÑ‘Ğ»'):gmatch('%S+')do be[#be+1]={N..'([ %.])',(N=='Ğ½Ğ°ÑˆÑ‘Ğ»'and'Ğ½Ğ°ÑˆĞ»Ğ°'or N..'Ğ°')..'%1'}end
be[#be+1]={'ĞĞ½ ','ĞĞ½Ğ° '};be[#be+1]={' Ğ¾Ğ½ ',' Ğ¾Ğ½Ğ° '}local function dG(k)if b.ru and p.m and p.m.k==4 then for U,g in ipairs(be)do k=k:gsub(g[1],g[2])end elseif p.m and p.m.k==4 then k=k:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return k end
function j.mugOdds()local x=p.m;return K(62+B(bh(b.person)/2)+bq()-b2[x.k][2],15,92)end
local function fN(x,gq,ch)ch=dG(ch);x.over,x.win,x.say=true,gq,ch;b.log(d('ø'),ch);return true end
function j.answer(...)return(c.F[5077]or c.cold(5077,function()return c,d,j,b2,p,b,q,bq,ba,K,l,F,w,M,fN,aI,bh,I,B,bX,bi end))(...)end
local function fS(s,f,m,C)s.lines(f-15,m+34,30,22,3);s.box(f-15,m+34,30,22)s.path({f-C*9,m+4,f-C*2,m+14,f-C*3,m+26});s.path({f+C*12,m+6,f+C*2,m+10})s.limb(f+C*12,m+16,6,f+C*26,m-6,5,2)
s.shape(s.soft({f-18,m-4,f+18,m-4,f+15,m+36,f-15,m+36},2),2)for e=0,3 do local r=f-13+e*9;s.limb(r,m+2,4.6,r+(e-1.5)*2.4,m-28-({2,7,8,1})[C>0 and e+1 or 4-e],4,2)end
end
local function fq(...)return(c.F[5078]or c.cold(5078,function()return  end))(...)end
function j.hands(...)return(c.F[5079]or c.cold(5079,function()return fq,fS end))(...)end
local function fi(...)return(c.F[5080]or c.cold(5080,function()return eh,c,bx,d,j,p,z,b,F,dG end))(...)end
j.kit={can=bt,take=bX,warm=bi,caught=ba,name=aI,nerve=bh,armed=bq}local c6={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ş'},{'ø'},{'Ğ“Ñ„'},{'À'}}
function j.recruits(u)local ak,dR={},b.year*12+b.current()for e=1,3 do local Q=am(u*19+e,dR,#c6);local h=z(c6[Q]);local cG
for U,x in ipairs(p.gang)do if x.n==h then cG=true end end;for U,x in ipairs(ak)do if x.n==h then cG=true end end
if not cG then ak[#ak+1]={n=h,f=Q==4 or Q==6 or Q==9,s=8+am(u+e*5,dR+1,22),l=60,c=u}end end
return ak
end
function j.hire(x)local g=b.person;local cC=x.s*2
if#p.gang>=5 then b.err=d('ÀÇLEC]fB~& DX^RCKÿNÌ.');return false end
if p.rep<5 then b.err=d('ûĞÒß?ü ÷=JBïÜGĞ•ESö@Si.');return false end
if g.cash<cC then b.err=d('ìQêf')..b.dollars(cC)..'.';return false end
return c.tx(function()g.cash=g.cash-cC;p.gang[#p.gang+1]=x;b.err=x.n..d('ÒLIPi.');return true end)end
local cl={{{'Ğ›íöSO'},1,90,25},{{'À '},2,220,45},{{'Ğ‘'},3,520,70}}
local cw={{{'øöFLÕßå'},-10,0.8},{{'ıÁFédTqDH'},12,1.15},{{'õ Ñ„jCoTQe'},0,1}}function j.big(...)return(c.F[5081]or c.cold(5081,function()return c,cl,d,cw,p,b,q,bt,I end))(...)end
function j.raid(...)return(c.F[5082]or c.cold(5082,function()return c,cl,d,cw,p,z,b,q,ba,K,b8,l,F,a1,w,M,aI,bh,B,bX,bi end))(...)end
function j.fight(...)return(c.F[6001]or c.cold(6001,function()return c,aC,d,j,p,b,q,bq,bt,ba,K,b8,l,F,w,M,aI,bh,I,bi end))(...)end
function j.bribe()b.Power.go({k='chief',back='street'})end
function j.income(u)local t=q.Cities()[u];local n=p.turf[u]or 0;return B(n/100*(6+t.class*11)*(n>=100 and 1.4 or 1))end
local function ft(g,r)if b.Odds.hit((b.Odds.run(62)))then return d('ÛÍJFKíÉuZ[İeGÀY^PLïp.')end;g.cash=w(0,g.cash-r.m);g.health=w(6,g.health-12);return d('ıÚòÆeŞGúò')..b.dollars(r.m)..'.'end
local function e0(g,r)if l(100)<=22+bh(g)+bq()then aI(2);local h=l(9);g.cash=g.cash+h;return d('ıØCQFNhoN[GĞ£RRÓI')..b.dollars(h)..'.'end
if l(100)<=4 then b.Body.die('crime',d('øEEYÈSÁGõRÁÍE')..b.dollars(r.m)..'.');return''end
g.cash=w(0,g.cash-r.m);return b.Body.hurt(g,l(2)==1 and'ribs'or'head',d('Ğ˜ÍEHGìò')..b.dollars(r.m)..'.')or d('Ğ˜ÍEHó')end
J.later('st_hit st_home st_ghost st_vend st_kid',115,function()return aC,d,p,J,b,q,e0,K,b8,l,ft,w,M,aI,I end)local function bI(g)if not g.alive or b.noEvents or J.q[1]or b.jailed and b.jailed()then return end
local u,t=q.S(b.hero),q.city(b.hero)if p.ghost and I()>=p.ghost then p.ghost=nil;J.push('st_ghost',{});return end
if p.vend and I()>=p.vend then p.vend=nil;if u then J.push('st_vend',{})end;return end
if not u or t.ghost or not t.d or I()<(p.hit or 12)then return end
local aH=7-t.d.safe
if aH<=0 then return end
if g.cash>=4 and l(1000)<=B(aH*1.5*((p.turf[u]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
p.hit=I()+25;J.push('st_hit',{m=M(120,w(3,B(g.cash*(15+l(20))/100)))})
elseif(g.housing=='own'or g.housing=='rent')and g.cash>=10 and I()>(p.lock or 0)and l(1000)<=aH then
p.hit=I()+25;J.push('st_home',{m=M(90,w(3,B(g.cash*0.2)))})end
end
local function a6(g,aU)for a,n in pairs(p.heat)do local h=n-(bu(q.S(b.hero))==a and 3 or 8);p.heat[a]=h>0 and h or nil end
if not g.alive then return end
local an=0
local cK=b.jailed and b.jailed()for u,n in pairs(p.turf)do
an=an+j.income(u)if cK or#p.gang==0 or q.S(b.hero)~=u then n=n-(#p.gang>0 and I()%14<7 and 0 or 1)elseif n>=100 then n=101 end
p.turf[u]=n>0 and M(100,n)or nil
end
for u in pairs(p.cop)do local a=b.Power.chiefFee(u);if g.cash>=a then g.cash=g.cash-a else p.cop[u]=nil end end
local bv=0;for U,x in ipairs(p.gang)do bv=bv+3+F(x.s/8)end
if cK then bv=0;for U,x in ipairs(p.gang)do x.l=x.l-1 end end
p.inc=an-bv
if g.cash+an>=bv then g.cash=g.cash+an-bv else g.cash=0;for U,x in ipairs(p.gang)do x.l=x.l-20 end end
for e=#p.gang,1,-1 do local x=p.gang[e];x.l=M(100,x.l+(p.inc>0 and 1 or-2))if x.l<=15 then table.remove(p.gang,e);local dZ=l(3)==1;if dZ then aC.openCase(q.S(b.hero)or x.c,d('ı]ÍÎEKS&T'),60,30,5)end
b.log(d('Ğ‘'),x.n..(dZ and d('ŞÁßW+VQSöqOîJPÁ.')or d('ŞÁÍÕ*Hÿ&.')))end end
local u=q.S(b.hero)if u and not cK and not b.noEvents and a1(u)>=55 and l(100)<=a1(u)-45 then
aC.openCase(u,d('Ğ hAÄÚQSDØ'),80,25,3);bi(u,-30)local k=d('úàÊGÀ~ArDSFòA@Eè.');b.log(d('Àù'),k);if aU then aU.stopReason=k end
elseif p.rep>=10 and u and l(18)==1 and not J.q[1]then J.push('st_kid',{})end
end
local function aw(...)return(c.F[6002]or c.cold(6002,function()return c,cl,d,j,cw,p,z,b,q,bq,b8,F,a1,bh,B end))(...)end
c.reg('street',{wire=fl,reset=function()p=aM()end,day_step=bI,week_end=a6,
extra=function()return p end,setExtra=function(f)p=aM();for e,n in pairs(f)do p[e]=n end end,deal_cards=function(aN)aN[#aN+1]={d('Ğ£ù: ')..j.title(),function()if p.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=aw,mug=fi},
})
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,am=b.L,b.roll
local q,aF,T,J,aL,Y,D=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local i,ad,X,l=D.G,D.act,D.finish,J.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local j={}b.Gigs=j
local p={day=-1,n=0}function j.get()return p end
local function cb(h)return Y.has('eye')or Y.s(6)>=h end
local eU={{''},{''},{''},{''}}
local c2={0,14,40,22}local aZ={{'Ğ dDÎÔIJ'},{'ıBJùB T×'},{'ÛÔISÁ'},{'÷ÇÈ ÅT'}}local eA={36,24,58,26}i.purse={name={'Ğ§ '}}
function i.purse.new(a,V)a.lv,a.st,a.al,a.pos,a.ds,a.dz,a.who,a.tr=V,0,0,1,2,0,l(9999),{}a.stop=13-V
for e=1,a.stop+1 do local A=l(100);a.tr[e]=A<=44 and 1 or A<=74+V*2 and 2 or A<=92-V*3 and 3 or 4 end
a.tr[a.stop]=4
local dy=false;for e=2,a.stop-1 do if a.tr[e]==3 then dy=true end end
if not dy then a.tr[4+l(a.stop-6)]=3 end
end
local function cV(a)return 9-a.lv*2+(cb(7)and 2 or 0)end
function i.purse.noise(a)local h=B(eA[a.st+1]*(0.9+a.lv*0.15))-c2[a.tr[a.pos]]-Y.s(3)-(Y.has('soft')and 4 or 0)if a.dz>0 then h=B(h/2)end
return w(2,h)
end
local function d0(...)return(c.F[6003]or c.cold(6003,function()return d,K,l,X,w end))(...)end
function i.purse.work(a)a.msg=nil;local h=i.purse.noise(a);a.st=a.st+1
if a.st>=4 then a.al=a.al+h;X(a.al<30 and 3 or a.al<65 and 2 or 1,d('şSÁP ÅTGÛWAÆ+öÿhAèCîòûdüPuVçQ^.'));return end
d0(a,h)end
function i.purse.wait(a)a.msg=nil;d0(a,-3)end
function i.purse.talk(a)if a.ds<=0 then return end
a.ds,a.dz,a.al=a.ds-1,2,a.al+4;a.msg=d('ûøCKTNFYjhd?ü úrÕ Bdi.')
end
local function f0(f,m,t)b.ink(f,m+22,56,2);b.ink(f,m+40,56,2)if t==2 then b.cut(f+26,m+18,4,28);b.ink(f+24,m+18,2,28);b.ink(f+30,m+18,2,28)elseif t==3 then b.cut(f,m+20,56,24);for L=0,1 do for A=0,1 do local y=m+22+A*18+L;b.line(f,y,f+20,y-2);b.line(f+20,y-2,f+38,y-8);b.line(f+38,y-8,f+56,y-18)end end
elseif t==4 then b.ink(f+27,m-4,3,24);b.box(f+18,m-12,21,14);b.bold(f+18,m-13,d('ú'),21,13,true)end
end
function i.purse.draw(...)return(c.F[6004]or c.cold(6004,function()return c2,i,d,aZ,z,eU,b,ad,M,f0,cV end))(...)end
i.load={name={'À'}}local cr={{'fair_till',{'øBCBZ^'},{'Ğ¢jVíYBÆdqáZBi TGĞ§d@oÏ.'},'till',150,12,0.8,9,{5,10}},
{'fair_load',{'÷ÖQåë'},{'÷XFTQquFYjhKÚNRCè.'},'load',180,22,1,21,{5,10}},{'till',{'À~UÖTO'},{'şd HNFñFÎEUFÜuÒçCÉçN.'},'till',180,12,0.9,9},
{'cart',{'ÀÚÅÖzù'},{'Ğ¥oWMFÑ„Á y+N.'},'load',150,22,0.9,21},{'feast',{'Ğ ]ÖÆÊ'},{'÷eİáFAÑ„ù×BA~oÒièFYjWMNPd*t&^.'},'order',210,16,1,20},
{'books',{'ÀHñÖNBàØ&T'},{'Ğ›Ø&rÊNFwÎEyÏÊNßYGşYWKU.'},'ledger',120,8,1,11},{'key',{'úåIiêPV'},{'÷éFöŞÁPÃCR.'},'lock',90,8,0.9,3},
{'lost',{'ø '},{'úÅJ]CæùE-w ÚeGĞ–UÒçFÜÎEC=Ù.'},'seek',120,14,0.8,8},{'mow',{'÷ÓÖ'},{'Ğ›ÍæFHBeT.'},'field',180,22,0.9,8,{6,9}},
{'fence',{'À^ÖÓ+'},{'Ğ§NñEVjÇ O]CEGĞ“IXM.'},'truth',120,8,0.8,14},{'pipe',{'ÀoÖÅPrJ'},{'õrJCEÿXYËGĞ¥oŞCVMÒi å.'},'pipes',150,16,1.1,18},
{'snow',{'Ğ ÕAHÊ'},{'ÀAX~ÏFzùŞğ.'},'load',180,22,1,10,{11,3}},{'cheat',{'şdBWN^'},{'û÷MhDHFè@Êh+U]FO&ùrKiüGĞ¥orÊN yAài.'},'till',150,12,2.2,9,nil,{{'ú×rËQS'},16,14,7}},
{'cook',{'ÀOÖC&'},{'õß&CXÜDÈUFtÍGøJÚVhoj*z+N sO.'},'ledger',120,8,2.6,11,nil,{{'À~Sí'},18,30,10}},
{'safe',{'õåIujğWÑ„'},{'û÷Ñ„éGÀGşujBçCÉVtü.'},'lock',120,12,3,3,nil,{{'õ'},22,40,14}},{'night',{'ø=rÅíÕRà]'},{'Ğ¯ÿAÁCATöGûĞ§düFVjMôSVPßó'},'load',180,24,2.4,19,nil,{{'şuO×è'},18,30,12}},
}j.JOB=cr
local function cA(G)for U,W in ipairs(cr)do if W[1]==G then return W end end end
function j.pay(u,W)return w(2,B((aF.meanWeeklyWage(q.Cities()[u])or 20)/5*W[7]))end
function j.offers(...)return(c.F[6005]or c.cold(6005,function()return cr,b,I,am end))(...)end
function j.take(...)return(c.F[6006]or c.cold(6006,function()return c,D,T,d,p,b,q,aL,cA,w,I end))(...)end
j.ENDS,j.NAMES={},{}c.mods.street.wire()function j.title(a)local W=cA(a.gig.id);return W and z(W[2])or j.NAMES[a.gig.id]and z(j.NAMES[a.gig.id])or nil end
function j.done(...)return(c.F[6007]or c.cold(6007,function()return T,d,j,Y,p,z,b,cA,M,B end))(...)end
function j.leave(o)if D.kept then D.cur=D.kept;D.kept=nil end;b.screen=o.back or(q.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local c5={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'ÔIÕre'},truth={' Á'},pipes={''}}
j.GAME=c5
local function aw(...)return(c.F[6008]or c.cold(6008,function()return c5,d,j,Y,p,z,b,q,F,I,B end))(...)end
local function bI()local a=D.cur;if a and a.gig and not a.stars and I()>=(a.day or 0)+1 then a.quit=1;D.finish(0,d('õtPFASEOJZÓIi.'));D.cur=nil end end
local function a6(g,aU)local u=q.S(b.hero);local t=u and q.Cities()[u]if not g.alive or not t or t.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and g.cash<6 and g.health>15 then
local h=w(5,B((aF.meanWeeklyWage(t)or 20)*(0.3+Y.s(1)*0.02)))
g.cash=g.cash+h;g.energy=w(10,g.energy-12)if I()>=(p.poor or 0)then p.poor=I()+28;b.log(d('ÀÁÿ'),d('ıUÎRCáJÓGĞ ÅòÊu B')..b.dollars(h)..d('PR+SöGøB QNFÆRN.'))end
end
if g.cash<12 and g.health<45 and I()>=(p.bed or 0)then
p.bed=I()+35;g.illness=w(0,(g.illness or 0)-2);T.heal(g,22)b.log(d('Ğ‘æ&ùBÍ+Ï'),d('÷Ó+AYSAdPÍÌQïö*JQGĞ›QßÇ^qDHáö.'))
end
end
c.reg('gigs',{week_end=a6,reset=function()p={day=-1,n=0}end,day_step=bI,extra=function()return p end,setExtra=function(f)p={day=-1,n=0};for e,n in pairs(f or{})do p[e]=n end end,deal_cards=function(aN)local u=q.S(b.hero);if u and not q.Cities()[u].ghost then aN[#aN+1]={d('À~OYğ:@ÓíÆÎ~'),b.go('gigs')}end end,
screens={gigs=aw},})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,T,J,aL,Y=b.World,b.Hero,b.Scene,b.Week,b.Odds
local l=J.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local j={}b.Ring=j
local p
local function aM()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
p=aM()function j.get()return p end
local au={{{'Ğ‘'},{'ÀLQğFquGĞ¦UÇÍDå.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'şVÁFsQFÃÏCOZGĞ¦UÇWZÏ.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘ArJ'},{'Ğ‘Õ*OZqÕPOGÀQÇPHFBñörÙù.'},{1.1,1,0.9},1,1.3,3},
}j.KIND=au
local cn={{{'÷  '},{'AFä&íÉM'}},{{'À ÷'},{'ÌMPÁFwKÁr Åğ'}},{{'À Ğ '},{'BÎEXöPCyAO='}},
{{'Ğ“ Ğ¢'},{'XMFK^ôwMNŞèå'}},{{'ĞœS& Ğ–LV'},{'ëyBFuBÉM'}},{{'Ğœ Ğ¯'},{'TN[@CÆ'}},
{{'şù Ğ“'},{'eÊN[ÒFwJùr^R~Ç'}},{{'Ğœ Ğ“'},{'L+Ít oN['}},{{'Ğ§tu Ğ–SÕÏhĞœ'},{'äJ ~o OFdi'}},
}local de={{{'Ğ‘Dåhè'},{'÷ZÏhè'},{'Ğ—ÿ'},{'Ğ£'}},{{'Ğ—'},{'Ğ‘'},{'Ğ£'},{'õ'}}}local eS={{'KJ[PLÁë]T'},{'Y~M*EJE=s'},{'KJ êAAïİXV'},{'KTÊN[qYMëÊAÅğ'}}
local function dS(E)return E.k==2 and de[2]or de[1]end
function j.foe(az)local h=M(9,p.r[az]+1);return h,cn[h],2+h*1.05+(az==3 and 0.5 or 0)end
function j.prize(u,az)local h=j.foe(az);local gm=b.Civic.meanWeeklyWage(q.Cities()[u])or 20;return w(3,B(gm/5*(0.8+h*0.45)*au[az][6]*(0.8+Y.s(5)*0.04)))end
function j.can(...)return(c.F[6009]or c.cold(6009,function()return au,d,p,b,q,I end))(...)end
function j.start(...)return(c.F[6010]or c.cold(6010,function()return c,T,d,j,Y,p,z,b,q,aL,I,B end))(...)end
function j.think()local E=p.f
local a4=E.ebr<25
E.m=a4 and({3,3,1,4})[l(4)]or({1,1,2,2,2,3,4,E.ehp<E.meh*0.4 and 3 or 1})[l(8)]
E.tl=l(100)<=K(44+Y.s(6)*5+(Y.has('eye')and 12 or 0)-E.n*2,60,96)and E.m or l(4)end
local eB={{{0.7,0.7},{0.5,0.9},{0.1,0},{0.8,0.1}},{{0.9,0.5},{1.1,1.1},{0.7,0},{0.1,0.8}},{{0,0.1},{0,0.7},{0,0},{0,0}},{{0.1,0.8},{1,0.1},{0.1,0},{0,0}},
}local em={7,13,-9,5}function j.act(...)return(c.F[6011]or c.cold(6011,function()return c,em,au,d,j,eB,Y,p,z,b,K,l,w,M,dS,B end))(...)end
function j.yield()if not p.f or p.f.over then return false end;return c.tx(function()p.f.quit=p.f.rd==1;return j.over(false,false)end)end
function j.over(...)return(c.F[6012]or c.cold(6012,function()return cn,T,au,d,Y,p,z,b,l,F,w,M,B end))(...)end
J.later('ring_fix',116,function()return d,Y,p,J,b,q,l,w,I end)
local function a6(g)if not g.alive or b.noEvents or J.q[1]or p.w<3 or I()-p.last>40 or not q.S(b.hero)then return end
if l(9)==1 then local h=15+p.w*4;J.push('ring_fix',{n=b.dollars(h),m=h})end
end
local ei={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local ca={}local function fo(...)return(c.F[6013]or c.cold(6013,function()return ei,c,b,F,w,M,B end))(...)end
local function eZ(f,m,L,dX,dt)
local ax=dX+(dt and 10 or 0)+(L>0 and 100 or 0)local g=ca[ax]if not g then
g={};local h=0
fo(f,m,L,dX,dt,function(r,y,N,v,a)g[h+1],g[h+2],g[h+3],g[h+4],g[h+5]=r,y,N,v,a;h=h+5 end)ca[ax]=g
end
if b.dry then return end
for e=1,#g,5 do if g[e+4]==1 then b.ink(g[e],g[e+1],g[e+2],g[e+3])else b.cut(g[e],g[e+1],g[e+2],g[e+3])end end
end
local function fn(...)return(c.F[6014]or c.cold(6014,function()return c,cn,au,d,j,p,z,eS,b,eZ,F,w,dS,B end))(...)end
local function aw()if p.f then b.screen='fight';return end
if next(ca)then ca={}end
local u=q.S(b.hero);local t=u and q.Cities()[u]if not t or t.ghost then b.screen='map';return end
b.header(d('Ğ‘'),d(' ')..p.w..d('ãrOUh')..p.l..(p.won>0 and d('ãPw')..b.dollars(p.won)or''))b.text(16,68,d('÷ ')..Y.s(1)..d('ãP]ÙØDI')..Y.s(2)..d('ã VáI')..Y.s(3)..d(' Â·  ')..T.craftLevel(b.person,24),448,17)
local m=94
for e,R in ipairs(au)do
local h,cY,V=j.foe(e);local at,x=j.can(e)b.card(8,m,464,172);b.Face.who(14,m+8,0.72,{name='foe'..h..e,cid=1,fem=false,age=22+h*2,craftId=3})b.bold(104,m+8,z(R[1])..(p.ch[e]and d('ãPôtu')or d('ã DUI')..h..d('  9')),360,19)
b.wrapAt(z(R[2]),104,m+34,356,19,2)b.text(104,m+76,z(cY[1])..d(', ÿ ')..B(V)..d(' Â·  ')..b.dollars(j.prize(u,e)),360,16)if at then
b.btn(14,m+106,222,58,d('õ'),function()j.start(e,0)end)local ah=w(2,F(M(b.person.cash,j.prize(u,e)*2)))
if b.person.cash>=2 then b.btn(244,m+106,222,58,d('÷  ')..b.dollars(ah),function()j.start(e,ah)end)end
else b.wrapAt(x,20,m+112,436,22,2)end
m=m+180
end
b.text(16,m+4,d('ÀE=s =MWZÏhèGĞ£Êó'),448,15)
b.bottom(b.back)end
c.reg('ring',{reset=function()p=aM()end,week_end=a6,extra=function()return p end,setExtra=function(f)p=aM();for e,n in pairs(f or{})do p[e]=n end;for e=1,3 do p.r[e]=p.r[e]or 0 end end,deal_cards=function(aN)local u=q.S(b.hero);if u and not q.Cities()[u].ghost then aN[#aN+1]={d('Ğ‘êFjBAArJ'),b.go('ring')}end end,
screens={ring=aw,fight=fn},})
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d=b.L
local q,J,cs,Y,D,s,ay,_=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local i,ad,X,l=D.G,D.act,D.finish,J.dice
local function z(n)return d(n[1],n[2])end
local aR,aO,aV=math.sin,math.cos,math.pi
i.cut={name={'úù'},at={438,412}}_.add('cut',i.cut.name,{'ÀHÃAæ]ELÕ*ÇIVfOÕQFOoÔFOIzoFsMFsM.'},
{'şh YåÊNWÓ; TAKWÓ^rîÊöFæEZŞ~M B~Gì DM[WOFÜÒæEÊGøMíÆsQWÓ DM ~FáJÏC ÑwtÒËGĞ§LÕÒA~BsWÓJÊN.'},
{'÷ZßuZpfæ]RCÄLJGÀHï[fÿÁ 8WZ B~GĞ§tÍæCZPßuùFt ó'})
local al={{''},{''},{''},{''},{''}}local aZ={{'Ğ ÕÈç'},{'Ğ  ù'},{'Ğ£: '},{'ìÖù'},{'ìÖç'}}
local bm={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function i.cut.new(a,V)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost,a.ct=V,l(#al),100,0,{},2,2,15-V,0,{}for e=1,#bm do a.v[e]=0;a.ct[e]=0 end
a.s={}
end
local function cB(a)local h=2;for e=1,#bm do if a.v[e]==2 then h=h-1 end end;return h end
i.cut.clamps=cB
local function dL(a)local h=0;for e=1,#bm do if a.v[e]==1 then h=h+a.s[e]*2 end end;return h+(a.sleep<=0 and 8 or 0)end
local function cR(...)return(c.F[6015]or c.cold(6015,function()return d,bm,b,q,l,X,dL end))(...)end
function i.cut.step(...)return(c.F[6016]or c.cold(6016,function()return d,bm,b,l,X,cR end))(...)end
function i.cut.tap(a,e)a.ct=a.ct or{}
if a.v[e]==1 then
if cB(a)==0 then b.err=d('úBsBsÇGÀLMC~oWÓFs Óy~M[.');return end
a.v[e],a.ct[e]=2,0;a.msg=d('ì@LM.');return
else a.v[e]=3;a.msg=d('À.')end
cR(a)end
local function fU(...)return(c.F[6017]or c.cold(6017,function()return ay,s,aj,aO,aV,aR end))(...)end
function i.cut.draw(...)return(c.F[6018]or c.cold(6018,function()return al,i,d,s,bm,aZ,z,b,ad,cB,aO,F,dL,M,cR,fU,aV,B,aR end))(...)end
i.tune={name={'Ğœ'},at={440,67}}_.add('tune',i.tune.name,{'ÀVjÖS~öGúÆODÁ:W=JBAYFK^ÒCCAÿÁ ~=.'},
{'Ğ¨zAR^LiADÇ*E=ßàif1Rö*LØF2PeGìKMCAOGĞœçÜKYNIÿÁ O.'},
{'Ğ§NÁ ísTÊNßuùLGĞ‘Õ êqKîêPNÍÃÿó'})local bc={{'ı'},{'Ğ '},{'Ğœ'},{'Ğ¤'},{'÷'}}
function i.tune.new(a,V)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[V],0,0,{},1
local e=l(5);for Q=1,a.last do a.q[Q]=e;local k=l(4)==1 and 2 or 1;e=e+(l(2)==1 and k or-k);if e<1 then e=1+k elseif e>5 then e=5-k end end
end
local function fV()
for C=-1,1,2 do local f=240+C*222
s.shape({f-3,128,f,118,f+3,128,f,133},1,1);s.solid(f-3,135,6,20);s.shape({f-9,151,f+9,151,f+5,158,f-5,158},3);s.path({f,158,f,168,f-C*6,172})end
for e=0,4 do local f=54+e*93;s.path({f,136,f,356})end
s.box(22,130,436,228);s.box(17,126,446,237)
s.lines(8,120,464,6,2);s.box(8,116,464,11)s.lines(8,364,464,12,2);s.box(8,363,464,14)end
function i.tune.draw(...)return(c.F[6019]or c.cold(6019,function()return d,bc,s,z,b,ad,X,F,w,fV,B end))(...)end
i.quiz={name={'Ğ '},at={440,67}}
_.add('quiz',i.quiz.name,{'Ğ dÖÃLÒFy pKZpICS&.'},{'øMCÆ~]FK^ëÅÚfuAKUö[éÃiGĞ ^ =MWËFL+AZAsFÜÉ=pÓêGĞ§Á=éNí S&fpKU.'},
{'şÒæECVæÏFSES]GĞ§téUCLÌêFt FBKC~o=ùQhLUCuM[.'})local ev={{'ÀÁ'},{'õ'},{'Ğ›'},{'ø'},{'Ğ¤'},{'Ğ'}}
local function ds(r,y)local f,m,aA,n=(r-1)%3,F((r-1)/3),(y-1)%3,F((y-1)/3);return aj(f-aA)+aj(m-n)==1 end
local function aP(aE,g)for e=1,6 do if aE[e]==g then return e end end end
local function cF(aE,N)local k=aP(aE,N[1])if N[2]==1 then return ds(k,aP(aE,N[3]))elseif N[2]==2 then return not ds(k,aP(aE,N[3]))elseif N[2]==3 then return k<=3 elseif N[2]==4 then return k>3 elseif N[2]==5 then return k%3==1 else return k%3==0 end
end
local function b7(aE,Z)local h=0;for U,N in ipairs(Z)do if cF(aE,N)then h=h+1 end end;return h end
i.quiz.content=b7
local function b9()local Z,aJ={1,2,3,4,5,6},{};for e=1,6 do aJ[e]=table.remove(Z,l(#Z))end;return aJ end
function i.quiz.new(...)return(c.F[6020]or c.cold(6020,function()return b7,b9,l,cF end))(...)end
function i.quiz.swap(a,e)if not a.pick then a.pick=e;return end
if a.pick==e then a.pick=nil;return end
a.at[e],a.at[a.pick]=a.at[a.pick],a.at[e];a.pick=nil;a.n=a.n+1
if b7(a.at,a.w)==#a.w then X(a.n<=5 and 3 or a.n<=9 and 2 or 1,d('õCÇqö[@Å@ÅGøBÑ„YÚOÑ„A&wÉYñï[.'))elseif a.n>=11 then X(0,d('Ğ“áADòLÌQ[qADÇIßjjGĞ¢i  e.'))end
end
function i.quiz.draw(...)return(c.F[6021]or c.cold(6021,function()return i,ev,d,z,b,ad,b7,X,F,cF,w end))(...)end
i.lock={name={'Ğ—'},at={440,67}}_.add('lock',i.lock.name,{'À~ÇIThÑ„ HÜELGõD×NëÃFAu ÿÁNqKLN.'},{'ÛLMCÑ„qXTCÎEÆ1F2 ZA3G÷VEK Ñ„^İVjMFæEáJÓfûü 1 ZA2FûÅü 3 ZA4FûÎü 5qæGÀLÃONÌFAÑ„ŞÁP&.'},
{'Ğ¥~ßuQ[ OFtPD×ÔPCÑ„:PdŞQGĞ‘DCYHNFÿCSNó'})function i.lock.new(a,V)local h=2+V;a.a,a.s,a.on={},{},1
for e=1,h do a.a[e]=3+l(6);a.s[e]=0 end
a.left=h*3+4-V+(Y.s(3)>=7 and 1 or 0)+(Y.has('pick')and 2 or 0)end
function i.lock.push(...)return(c.F[6022]or c.cold(6022,function()return d,b,X end))(...)end
function i.lock.word(a,e)local L=a.a[e]-a.s[e];return L==0 and d('')or L<=2 and d('')or L<=4 and d('')or d('')end
local function e_(h)
local N=F(400/h)for e=1,h do local f=40+(e-0.5)*N;s.box(f-21,138,42,226)end
for C=-1,1,2 do s.ball(240+C*208,134,6,2);s.ball(240+C*208,366,6,2)end
s.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);s.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
s.slope(20,122,440,252,7);s.box(20,122,440,252);s.box(14,116,452,264)end
function i.lock.draw(...)return(c.F[6023]or c.cold(6023,function()return i,d,Y,s,z,b,ad,e_,X,F,w,B end))(...)end
i.safe={name={'÷Ñ„'},at={440,67}}_.add('safe',i.safe.name,{'Ğ‘DE=AApBÆpCANIÄÃAKæCV.'},{'øCÆSUqGĞ ^W@SUt áÁ[éNTfAA=MPL]CpEVt ^FCÙF~ÆJVQFí=MÒ=G÷æEKê áJÓFDæEVŞNCÇfêÒçCDM ~.'},
{'Ğ¥~ yÿCÆpqÆğGşuZpIEÚFT YåÙfDe sD×NPdŞWÑ„.'})local bD,ck=16,6
function i.safe.new(a,V)a.left,a.i,a.t,a.bags=16-V+(Y.has('pick')and 2 or 0),1,{},0;a.a=l(bD)end
local function br(r,y)local L=aj(r-y);return M(L,bD-L)end
i.safe.away=br
function i.safe.listen(...)return(c.F[6024]or c.cold(6024,function()return d,bD,br,l,X,w end))(...)end
function i.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=ck or a.left<=0 then X(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=ck and d('ÛÌAÁFèCÙË ûşdBsåü.')or d('÷eŞCUSßöiFÚBK+&hêŞÁP ê].'))end
end
local function gl(...)return(c.F[6025]or c.cold(6025,function()return s,bD,aO,F,aV,aR end))(...)end
function i.safe.draw(...)return(c.F[6026]or c.cold(6026,function()return ck,i,d,s,bD,b,ad,aO,X,aV,B,aR,gl end))(...)end
i.shelf={name={'Ğ›'},at={440,67}}_.add('shelf',i.shelf.name,{'õÇI*ZVôwKeCAÄA@ñGÛPôÁ^F@ñ.'},
{'øCÆÓ+öößNËGúoP F~o  =GìzVÏßNğFYjCuPMFDSàAsåÊö yjGørtRp]FwuWSNW+öÿfKÁFKDM ZAyLÁ[GĞœuNBYÁ ÎEÆA~.'},
{'Ğ—iUPehO:P~ôLÕŞDêGĞ§LÕ 32 ~BàísåÊN[FAÁ*zÁ[PLÔGĞ§t@eCyFt ó'})
local ct={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}local dn={{{''},1},{{' Ñ„'},2},{{''},3},{{''},5}}
local function cj(a,f,m)local A=ct[a.m][m];return not A or f<1 or f>6 or A:sub(f,f)=='#'or m==6 and A:sub(f,f)~='D'end
local function eb(Q)Q=(Q-1)%18+1;if Q<=5 then return Q,1 elseif Q<=9 then return 6,Q-5 elseif Q<=14 then return 6-(Q-10),5 else return 1,5-(Q-15)end end
local function cg(a)local f,m=eb(a.o);local aA,n=eb(a.o+a.d);local dB,dC=aA-f,n-m;local ak={}if a.blind==0 then for e=1,3+a.seen do local r,y=f+dB*e,m+dC*e;if cj(a,r,y)or y>5 then break end;ak[r*10+y]=true end end
return ak,f,m,dB,dC
end
local function d7(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local A=l(100);a.nx=A<=6+a.lv*4 and 3 or A<=16+a.lv*6 and 2 or 1
end
i.shelf.sees,i.shelf.wall,i.shelf.THING=cg,cj,dn
function i.shelf.new(a,V)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=V,l(2),5+l(3),1,1,0,{},0,0,0,2+(Y.has('soft')and 1 or 0),0
a.x,a.y=ct[a.m][6]:find('D'),6
local bT,bJ={13,33,43,63,23,53},{11,61,31,41,21,51}for e=1,2 do a.g[table.remove(bT,l(#bT))]=e end
for e=3,4 do a.g[table.remove(bJ,l(#bJ))]=e end
end
local dk=32
local function d5(...)return(c.F[6027]or c.cold(6027,function()return d,Y,dk,b,K,X,cg end))(...)end
function i.shelf.go(...)return(c.F[6028]or c.cold(6028,function()return d,z,dn,b,aj,X,cg,d5,d7,cj end))(...)end
local function gi(...)return(c.F[6029]or c.cold(6029,function()return ay,s end))(...)end
local function f6(aA,n)for e=1,5 do local t=e/6;ay.line({aA+t,n+0.08,0,aA+t,n+0.92,0})end
end
function s.board(N,v,ae)for e=0,N do ay.line({e,0,0,e,v,0})end;for e=0,v do ay.line({0,e,0,N,e,0})end
local r,y={ay.P(0,0,0)},{ay.P(N,0,0)};local C={ay.P(0,v,0)}
s.path({C[1],C[2],C[1],C[2]-ae,r[1],r[2]-ae,y[1],y[2]-ae,y[1],y[2]});s.path({r[1],r[2],r[1],r[2]-ae})ay.hatch(r[1],r[2]-ae,y[1],y[2]-ae,y[1],y[2]-ae+6,r[1],r[2]-ae+6,5)end
function i.shelf.draw(...)return(c.F[6030]or c.cold(6030,function()return i,ay,d,ct,s,dk,b,aj,ad,X,F,w,cg,f6,d5,d7,gi,cj end))(...)end
_.add('till',i.till.name,{'ıÈèÒ]FÁrËQSr.'},
{'÷ñ ùUBAæEJGøCÆuNqğFuAÔëZØGĞ§téUCuNFt ó'},{'úíWèCKM@SFCAÇ.'})
i.till.at={440,67}local c3={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function e6(...)return(c.F[6031]or c.cold(6031,function()return c3,b,aO,aV,B,aR end))(...)end
local function e7()for e=0,3 do for R=0,2 do s.box(384+e*17,168+R*13,11,8)end end
s.box(388,132,60,18);s.box(380,126,76,28);s.shape({374,220,380,158,456,158,464,220},2);s.lines(364,222,104,12,3);s.box(364,220,104,16)s.shape({182,236,190,222,226,218,234,236},3);s.path({196,221,200,208,216,206,220,219})s.lines(8,238,464,10,2);s.box(8,236,464,13)
for e=0,5 do s.box(16+e*76,340,68,14)end;s.box(8,334,464,26)end
function i.till.draw(...)return(c.F[6032]or c.cold(6032,function()return c3,D,d,s,z,b,ad,e6,e7,F end))(...)end
local function fx(...)return(c.F[6033]or c.cold(6033,function()return s,F,B end))(...)end
_.add('seek',i.seek.name,{'øAFBtPdrJGúÜMP ~]hßNê.'},
{'ø  ,     :    ,  ,   ,   . Ğ¢ 1 : ÿ   . ı Á     û4+ü, Ñ    .'},
{'ÀHßuQ[:RÁß-wÅGĞ§téUCäFt ó'})i.seek.at={440,67}function i.seek.draw(...)return(c.F[6034]or c.cold(6034,function()return D,cs,d,s,b,ad,l,F,fx end))(...)end
_.add('pipes',i.pipes.name,{'ÀHÃAÙ&ö YP~BBEÄ~BOB&.'},{'øMCÆËêFAurñÁ[GşA+oö[ßO.'},{'Ğ›&WdfYVGĞ§téUCKeVFt ó'})
_.add('lathe',i.lathe.name,{'÷ÇI sYVAHÜDæFæEï].'},{'Ğ“Å*H~W&Né]FDhJFAyBÔIöG÷=JBÅF OLBáe].'},{'÷ÇIÙCS pOM.'})
_.add('order',i.order.name,{'ÀVjÖsî*EiÇFÒ^ CKó'},{'ÀHMCpêF=MCûìKZüFK^POCTAEKË.'},{'úAMöGĞ‘ÕRPNÍÃÿó'})
_.add('truth',i.truth.name,{'øAoVQÚ.'},{'÷ñWTs]FæEôNÁWîòOGÀzLCoëTÚ:PoVQÒYFA^*OhîÊN[ HÜDæEVGøMCÆÎ.'},{'ıCKğG÷EePNÒæE~ÆÕèFKC êPoVQhÁ.'})
_.add('purse',i.purse.name,{'ÛÿÖSÁPÒOÊCBNCUFKíoRCÄS.'},{'õÜÔIL+GşCUCÅAMFBíÊuBN fDRt]Fá×VíæFKe CÎG÷iCHCUCNFÎELÎMCreGûĞ–QüŞKTÊNGûúüëB~BØCM ÅË.'},{'À~UCEOfKJGõDØUÏhN*ET×fsDÎÁ[FBßS^P ÅCÄrJpGĞ•Eá×VTfuŞÁ.'})
_.add('escape',{'À'},{'ÀLAjFyO[@EñÁA DUqLSÕGøBÑwïÜB~.'},{'øMCÆÓ+öößNË:P ÁFAOWoÔ[ AAdVGĞ‘SCÓÿUEdGşÃiAKUßNğFYjCÇë+öÿt ~fBÉDGĞ—BÿTAPdRCMFBdVPMGúWYMëNË*L+Wy.'},
{'ÀJpI  ZAdV^:@jrÇ*EØGıEONBzùÈ~V.'})local ai={}b.Escape=ai
local aD=7
ai.N=aD
local function ci(r,y,t)local h=y-r;t=t%(2*h);return t<=h and r+t or y-(t-h),t<h and 1 or-1 end
function ai.light(C,e,t)t=t+C.o[e]if e==1 then t=t%12;if t<3 then return 2+t,2 elseif t<6 then return 5,2+t-3 elseif t<9 then return 5-(t-6),5 else return 2,5-(t-9)end end
return(ci(2,6,t)),C.row
end
function ai.guard(C,t)local f,L=ci(1,aD,t+C.o[3]);return f,C.gr,L end
function ai.seen(C,f,m,t)if not C.box[f*10+m]then for e=1,2 do local r,y=ai.light(C,e,t);if aj(r-f)+aj(y-m)<=1 then return e end end end
local r,y,L=ai.guard(C,t)return y==m and(r==f or r+L==f)and 3 or nil
end
function ai.solve(...)return(c.F[6035]or c.cold(6035,function()return ai,aD end))(...)end
function ai.new()local C
for e=1,40 do
C={x=1+l(2),y=aD,t=0,gx=2+l(4),o={l(12),l(8),l(12)},row=2+l(3),gr=3+l(2),box={},left=0+(Y.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if C.row==C.gr then C.row=C.row==3 and 5 or 3 end
for U=1,7-e//10 do local r,y=l(aD),1+l(aD-2);C.box[r*10+y]=1 end
if not ai.seen(C,C.x,C.y,0)then local h=ai.solve(C);if h and h>=9 then break end end
b.pause(1)end
return C
end
function ai.go(...)return(c.F[6036]or c.cold(6036,function()return c,ai,d,aD,b,aj end))(...)end
local co,cp,eI,eJ=32,19,240,198
local function gu(...)return(c.F[6037]or c.cold(6037,function()return ai,ay,aD,s,aj end))(...)end
local function fd(...)return(c.F[6038]or c.cold(6038,function()return ai,co,cp,d,aD,eI,eJ,s,_,b,gu end))(...)end
c.reg('play',{screens={escape=fd}})_.add('fight',{'Ğ‘'},{'÷JÖL&íZAIL+AKCÁ OV.'},{'ÀEKC]FwuWSN:*E=s =MWZÏhèFÅAİÅAsÿMGĞ£uRîÊNWZÏhèFDåhVMÒÚFwuN[FsÿMBdMÍDåFBZÏ*HÊN sÿMGú&ŞèHPÌIRCÄOGĞ¢ÁCèåWÑŠ+ö@&FsÿMBÎEØOÿN.'},
{'÷ZßuZp:RTÔG÷Q[éç]FÜÕ*zs.'})function s.hall(...)return(c.F[6039]or c.cold(6039,function()return s end))(...)end
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,s,ay,_=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local i,X,ad,l=D.G,D.finish,D.act,b.Scene.dice
local function z(n)return d(n[1],n[2])end
local cm={{{'Ğ EKCÍ×'},{{'ìjSÓIôNñF@ÇIL.'},{'Ğ‘× DB ğF~ QJ.'},{'Ğ¢ZAöRFEON.'},{'÷jSAKğFUAAå.'},{'ÀIğ=FùSS.'},{'øwÉKDOJfpI=Tïó'}},
{3,{'ÀYZAt CHF Ã.'}},{4,{'÷jSAKğFUAAX~ùWP~.'}},{5,{'ÀIL=FZdIT@U.'}}},
{{'Ğ®ZFiNíİN'},{{'Ğ ~Z[P 1890İ~PWtCS&T.'},{'õWtINrÁP X.'},{'õ 1908ŞJŞM[FtÍEÓt=ùQ.'},{'õ 1914 UZ[ëMS&ùó'},{'õ 1920ŞR HZdI.'},{'õ 1930 YNZWeJNó'}},
{2,{'õWtIN êuZŞ&ñMN.'}},{5,{'õ 1920 @IÄBi.'}},{6,{'õ 1930 YNZ DXNó'}}},{{'øà=ëå'},{{'Ğ BFKÆÔH.'},{'õÕAÆFÁRCOD.'},{'Ğ‘@UùQFCùS.'},{'÷ñ ÿğF& TO.'},{'ÀoßàVÿ Ğ¤^oFÕÄ.'},{'ì*ZÏ.'}},
{1,{'Ğ BFKÆä N^.'}},{2,{'õÕAÆFÁßS.'}},{3,{'Ğ‘@UùQFùSPCz=ùQ.'}}},
{{'ÀHêXWyO& Esj'},{{'úåArUFzAÇISV.'},{'Ğ—BVhsj:Wt.'},{'ÀH:@ØFuAÔŞ sO.'},{'õL[RN.'},{'şOÖZA SÁÏ.'},{'ìåAôd@FCÄ.'}},
{2,{'Ğ—BVhsj:*Ç=ùQ.'}},{4,{'õLJpICÇ.'}},{6,{'ìåAÒY CUF@[IÔO.'}}},{{'À '},{{'şyàFÇIN.'},{'ĞœDIe=FÕ*ÇU.'},{'øÚôNFCKVÏ.'},{'õ*H^İ~*oÌBLÁT.'},{'Ğ‘M[İhAğ.'},{'õMéXêFe =NWi.'}},
{2,{'ĞœDIe=F[ÍS.'}},{3,{'øÚôNFKVÏPCÃ.'}},{4,{'ıÊùÈNRsPZBK.'}}},{{'Ğ dp&CH~'},{{'ú~PPÓtIÔO.'},{'ÀLÊ Dí@[FKd.'},{'õOPrUFy+.'},{'Ğ¢NPÒAdB.'},{'şu=P ÃIL.'},{'øö*H~WMŞ*zJ.'}},
{2,{'ÀLÊ DíWtIÔOFKd.'}},{4,{'Ğ¢NP ~o=ùÈÔO.'}},{6,{'øö*H~ DMP Ì.'}}},
{{'Ğ ù ÿ@ DXV'},{{'øÕÈTDq.'},{'Ğ—JÖ~FKDÖÆÚu.'},{'şÚBsğMFKXM.'},{'õÖdëJ^ Úó'},{'÷ÇIAÈKDÇ.'},{'À~ÈjFEN].'}},
{2,{'Ğ—JÖ~FIÉM.'}},{3,{'şÚBiÁNFKXM.'}},{6,{'À~ÈBd@EÊğ.'}}},{{'úÁR]EDe'},{{'ìDZP@[IL.'},{'õr]IJWVFspJ.'},{'õ@ByÁWàFiAùS.'},{'õôNCZôF~o.'},{'õ ÃIOS.'},{'õWtIÔBJWU.'}},
{3,{'õ@ByÁWàFÉDÊWEDà.'}},{4,{'õôNCZôF~oFHÁ.'}},{5,{'õÒAdB]ASEXùó'}}},
{{'Ğ—ÿ'},{{'Ğ¯FĞœQhĞ˜F O^Şó'},{'ı^ áö D@L.'},{'÷éàfuBÎEJ.'},{'Ğ§dPïËFuAÿÁ Ô.'},{'÷yËR^fuBMWi.'},{'À~pJ*AWNS.'}},
{1,{'Ğ¯FKÏhĞœQhĞ˜FWi.'}},{3,{'÷éàfÁŞéURNqÉ.'}},{6,{'À~pJ*AWNSF ~]Ãó'}}},
{{'ìíÆyNU'},{{'õSÓ+@@Ø.'},{'şXÁ@ÊFÁSÒçCÊ.'},{'ÀL+&hÅMFs&hÅM.'},{'Ğ¢j ~oFÜe.'},{'ÀHñUëjCWÓ+^.'},{'÷Ó+ eqäM ÿÁ.'}},
{2,{'şXÁ@ÊF~ÜRÒNó'}},{4,{'Ğ¢jBNFOYN YÙ].'}},{5,{'Ğ•ÿÁRCKDHUFÕMPeh~.'}}},}D.DOC=cm
local eu={{'Ğ‘'},{'Ğ¯ÿ'},{'Ğœ'},{'Ğ‘'},{'Ğ§'},{'Ğ¨'}}i.ledger={name={'ø '},at={440,67}}_.add('ledger',i.ledger.name,{'øFwÉFÆT^ ÒÁ DXV.'},
{'ıËUf~ÆDHíKMW áJÏAZAEOÄW^G÷à:WÓMCÿAÆKTFRà]h~ÆDHíÁGĞœğ:*ÇI~=Vq~ÆKSTGøMCÆFwÉ.'},
{'úo*H*HDÇFeRN.'})local function d4(...)return(c.F[6040]or c.cold(6040,function()return cm,l end))(...)end
function i.ledger.new(a,V)local r={1,2,3};a.kind={}
for e=1,3 do a.kind[e]=table.remove(r,l(#r))end
a.lv,a.i,a.miss,a.z=V,1,0,a.z;d4(a)end
local function eX(a,e)return ad(function()if e==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;X(a.miss==0 and 3 or 2,d('õCA=UGúÆBT DOFwÁ YSAáM.'))else b.err=d('øÙG÷+öÿhDX.');d4(a)end
else a.miss=a.miss+1;b.err=d('Ğ—ÌIÁPL].');if a.miss>=2 then X(a.i>1 and 1 or 0,d('Û pOZAñ]GĞ¢LIê@ó'))end end
end)end
local function cd(...)return(c.F[6041]or c.cold(6041,function()return s end))(...)end
local function gc(...)return(c.F[6042]or c.cold(6042,function()return s end))(...)end
function i.ledger.draw(...)return(c.F[6043]or c.cold(6043,function()return cm,eu,d,s,z,b,eX,F,cd,gc end))(...)end
i.scale.at={440,67}_.add('scale',i.scale.name,{'úLÖïÏPÌrHTFAOs.'},{'Àeê MëØhGõ&@CeAf Øh çM[ßrHËqKÚN tF*OØPDÁRäGøMCÆö ÿÁ OFAuBñÁ[PßeË.'},
{'õÌ iLAH]:PGĞ§t@JCY ùFt CTDØ.'})local dq,dp={22,27,33,40},{24,31,39,48}local function go(f,o,e,k)local N,v=dq[e]*k/2,dp[e]*k;local h=N*0.4
s.box(f-N*0.62,o-v*0.5,N*1.24,v*0.36)s.shape({f-N,o,f-N,o-v*0.58,f-h,o-v*0.68,f-h*0.7,o-v*0.8,f+h*0.7,o-v*0.8,f+h,o-v*0.68,f+N,o-v*0.58,f+N,o},1)s.ball(f,o-v*0.9,h,1,v*0.12)end
function i.scale.draw(...)return(c.F[6044]or c.cold(6044,function()return D,d,s,z,b,dp,dq,aj,ad,K,X,F,M,go end))(...)end
_.add('field',i.field.name,{'ÀHACy~ÏCNğFAÆ~ïRCD@Ê.'},
{'Ğ ^iAKTs]FËBçÜÔGşuÖ=EÆNC Ñ„à^:ëÁ Dör+& ^GıLFÅq^By~ÇFuAÊöqK+AKGøQCÆ+ÿößNËPOÿNë.'},
{'ÀHAÁqDòÆÑ„àêfYVGıE VRsÍÃÿGìAÒ:PLMÌIZAáC.'})
local co,cp=46,32
function i.field.draw(...)return(c.F[6045]or c.cold(6045,function()return D,co,cp,ay,d,s,b,aj,ad,X,F end))(...)end
i.load.at={440,67}_.add('load',i.load.name,{'Ğ£ÕACÿABTs]CpEV.'},{'øMCÆÿFAuPD×NëzùGøMCÆÎEÆzùFAuPLÁ[PEjGĞ‘æC+SBzùRCLÁFKÑ^rOCÿAFyP T^ CKAÉáJÓIÃ.'},
{'Ğ£çZpI fÃÿGÀ=yZ[ Ù&h:@CÕFB*HDhKÅC~=GĞ§wáJÓIKCÎFÕÔ@Åó'})
function i.load.new(a,V)a.trips,a.trip,a.w,a.on,a.lv=V==1 and 2 or 3,1,{},{},V
a.cap=70+l(6)*5;local ga=({4,2,1})[V]or 2
local aG={}for U=1,a.trips do
local h=2+l(2);local bg=a.cap-l(ga)+1
for e=h,2,-1 do local r=w(8,M(bg-8*(e-1),B(bg/e*(60+l(80))/100)));aG[#aG+1]=r;bg=bg-r end
aG[#aG+1]=bg
end
while#aG>0 do a.w[#a.w+1]=table.remove(aG,l(#aG));a.on[#a.w]=0 end
end
local function e8(f,o,k)local x=k/2;local C=w(4,B(k*0.12))s.box(f-k*0.3,o-k*0.66,k*0.6,k*0.32)s.path({f-x+C,o-C,f+x-C,o-k+C});s.path({f-x+C+5,o-C,f+x-C,o-k+C+5})
for e=1,3 do s.path({f-x+C+(k-2*C)*e/4,o-C,f-x+C+(k-2*C)*e/4,o-k+C})end
s.path({f-x+C,o-C,f+x-C,o-C,f+x-C,o-k+C,f-x+C,o-k+C,f-x+C,o-C})s.box(f-x,o-k,k,k)end
local function gp(f,m,A)s.ball(f,m,5);for e=0,5 do local r=e*math.pi/3;s.ball(f+math.cos(r)*11,m+math.sin(r)*11,2)end
s.ball(f,m,A*0.5,2);s.ball(f,m,A*0.6,2);s.ball(f,m,A,1)end
function i.load.draw(...)return(c.F[6046]or c.cold(6046,function()return d,s,b,ad,e8,X,F,w,M,gp end))(...)end
i.dx.at={440,67}_.add('dx',i.dx.name,{'ÛÈæ]EA=ÈXÕ.'},{'Ğ‘æ]hJN[FÄWOÊNCZAÓQzÊNGşhYN@Á ~o*z=FAurèNP spGõäVéJG÷OØ&İVjMFTğCz=A ThXÕ&GşÚBKÁF=MCûÀáÖ]ü.'},
{'ı] DÇ ~o OGĞ§téUCK=yZÓIØäVFtPCDLDØ.'})local a7={{'ı '},{'Ğ˜ '},{'Ğ“CXM Y?'},{'õÁ '},{'÷ ûü'},{'Ğ§wÄ S?'}}
local bl={{{'ıGĞ ×CBÑwUÎRCJ.'},{'÷MFDM? Ğ­wÉFÑwÔz.'},{'úÜéUW@NDBÉÒ DM.'}},
{{'Ğ¥X~ÏhTGĞ¯ ÎFTN[FÚS.'},{'Ğ©Y]GĞ˜ôF]?'},{'Ğ“O&ŞCäM[RÅ.'}},{{'øGĞ©YÜæ.'},{'Ğ! õYÒÔFOÊFTİØ.'},{'À~ çFwXÁ M.'}},
{{'Ğ yOÜLSÁ?'},{'ĞœÔ= TT-GĞ­w@çö?'},{'Ğ‘+=F[PéU.'}},{{'Ğ--GĞœÚqHó'},{'Ğ-..GGĞ“YÈæ].'},{'Ğ..GĞ¢iÍwS^*pJ.'}},
{{'şPfÿFTBAÁğ.'},{'õLBzGşOÄFßOoË.'},{'úAzGĞ‘æC&ÎEÉN[.'}},
}local bc={{{' '},{'zPİÅ'},{'  ù'}},{{' '},{' '},{' '}},{{' '},{'æÜOÊ'},{'æÜK ç'}},
{{'HIRj'},{''},{'JESs'}},{{'jEy]'},{'jEO]'},{' Á'}},{{'Ã TP'},{' '},{'Ã ~Az'}},
}local eL={{{'ıêjFUÒN@UIw*Fw*HÅ.'},{'Ğ§öFTöFÓ+AMöP.'}},{{'Ğ–YFêjGĞ¢iÍwSIö.'},{'øIÉJFSqJ Y.'}},
{{'÷ZRNGøBehÑr&öI@BzÁ.'},{'øÎEÉXMFÜT-wÕó'}},}local eM={1,1,1,2,2,3,2,3,3,1}function i.dx.draw(...)return(c.F[6047]or c.cold(6047,function()return a7,D,d,bc,eL,s,bl,eM,z,b,ad,l,X,F,cd,w end))(...)end
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d=b.L
local q,T,J,as,Y,_,aL=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local l,bE=J.dice,b.Sky
local function z(n)return d(n[1],n[2])end
local P={cur=nil,film=nil}b.Way=P
local bz={foot={{{'Ğ¢SÎBÚJBdGõ&ùBN[fû÷pFÁ OÜXÈË]ü.'},{{'÷'},{t=-20,e=8,m=5},{'úéXJPö@eGøEÉ~o.'}},{{'ÀHpIi^'},{m=2},{'Ğ¢SÎBådIBKe^GĞ§LÕôdP Á yÚJ.'}}},
{{'ĞœáôLÕ Å*HJZ[GúDJdI~ÆÓíA-w=pIûLMü.'},{{'À '},{},{'ıLMGĞjRpAJFwpJ.'},{3,62},{h=-4,st=5,t=20},{'ıLJGıEdGÛWMÌIANCy jó'}},{{'Ğ˜ÈH'},{t=40,e=-5},{'Ğ‘HRBeÊGÛ AB.'}}},
{{'øD@ØGĞ˜ÔWÙ^@ÅÜAYÇëÊWË.'},{{'Ğ˜AEAYNIİàs'},{m=6},{'úAKZFwP@Åö Deï.'},{5,50},{rob=30,st=12},{'Ğ“àBrOZpGşSÁÍæó'}},{{'Ğ‘ÈLÕr'},{e=-10,t=15},{'ıÚuÇIEYCuAÉDJ:WKAVó'},{2,68},{rob=30,h=-5,e=-10},{'ıÚòPeheGõLïAË.'}}},
{{'Ğ£@eAuGøFÌAÉMÈÙAûü.'},{{'øOI TÏ'},{s=12,r=1},{'şpGĞ—QE].'},{3,70},{s=6,h=-3,m=-3},{'Ğ¢ÙíÉJGĞ£ oBAyíÃ.'}},{{'À '},{m=3},{'Ğ˜-BLBdrJZ.'}}},
{{'Ğ¢BÎBÆeFALÊ TrJBÜBe&.'},{{'ÀLÈK@L^'},{t=45,e=4},{'À~@L^ŞCDAsùqKJuGÀ~op.'}},{{'Ğ˜FÉÏ'},{h=-4,st=3},{'øCÏGøEOêÙ.'}}},
{{'÷ÅíÌÁ@CjoqSNPFwhÎ.'},{{'À'},{t=25,e=-6,s=25,m=8},{'õßj=ÍAğGøjZBH^FçCÌD.'}},{{'ÀeQ['},{},{'ûĞ—ePiüFîJBuBŞÁ^.'}}},
{{'÷+ëeCCAßÚGşDPL+AMÙ.'},{{'Ğ“ '},{m=5},{'şDŞÙG÷ŞR îJ[ e.'},{5,64},{h=-10,st=12,hurt=1},{'ÀÌRCKOZdGúZpIJ.'}},{{'ú '},{t=35,e=-6},{'õrCEK]FA+VÒiÍEæó'}}},
{{'øBTÉMôSVqoMÍGûĞ˜PêÅWNFNh~@EÊhyàDü.'},{{'À~SM[ +'},{r=-1,m=12,st=-8},{'ú YJPi TGøBhYUPCX~ùq~ÆT.'}},{{'ÀçSÈè'},{m=3},{'ú spJrS&GĞ£RÎE ùSÒNO.'}}},
{{'õ T=CMßSÁGşOÄGÀ~MSÜ.'},{{'À'},{c=4,m=4},{'õÔANCXàBAspíûÉOIÆLü.'},{6,60},{c=-3,st=6},{'õLÁØTFP ËDGìQZAJT B=Ë.'}},{{'ø '},{m=2},{'şD OHÊÜïÙ.'}}},
{{'Ğ ZTGĞ£îQSIKñïÙFA]Fw+].'},{{'Ğ˜  ù'},{m=4},{'÷XùCÉKSGĞ£îQSIÄrDZA.'},{4,66},{t=50,e=-8},{'÷XùCsEBFBÄ sAÍXY.'}},{{'Ğ–ÈäçÎ'},{t=35,e=3},{'ÀHçhKîJ@eqäZFwKñïŞîQS.'}}},
},wheels={{{'Ğ“ØGúoëö@eFAÄ ÎE=Ù.'},{{'úD×VM[qUÇIXÌ'},{t=5,fix='wheel'},{'Ğ“ØIÄ áZAFyRCáJ[@Å.'}},{{'ı '},{k=-2},{'ıJGşXÌELI OH.'}}},
{{'÷EL~M@eGÀDWMëK+heó'},{{'Ğ–'},{t=25,m=2},{'ÀHEÃ[@GúÆñïdIKYNIÿÁ O.'}},{{'ÀHpÔ['},{t=5},{'ÀHÙGşeByÙJBD.'},{3,58},{k=-1,t=15,m=-3},{'Ğ ÚBáZAÚOÑ„ëåó'}}},
{{'Ğ£ yoİXÓNôSVWPXuSöGõXuSIÄCÎ.'},{{'À'},{c=2,m=8,t=8},{'ú JPö@eGøBP~ZEó'},{6,78},{rob=25,st=10},{'õ Ñ„ÔCEÅÁGĞ˜ UIÙÊ*H.'}},{{'Ğœ'},{m=-2},{'õXuSIä~ZBdP^.'}}},
{{'À~ TK^ DGĞ VÏFw-wäM[RÅ.'},{{'úD×VM[qKYN'},{t=25,e=-4},{'úÁíäÚE=GĞ˜JF=ñ]ó'}},{{'ÀNIHCDT'},{m=3},{'øBe ËNCDWJ[.'},{6,50},{k=-2,t=20},{'øBe ËNCYJZÓ.'}}},
{{'ıe OGĞœA öŞCÔqèCÉåÊö.'},{{'ìQÖAäÈÂ· $2'},{c=-2,t=10},{'ÛïÙGĞ›IKZBXö.'}},{{'÷ '},{m=6},{'ÀHNSGĞœA~HJFIN.'},{3,48},{k=-2,c=-3,t=40},{'÷SAKL+oGĞ¦UBÄHà.'}}},
{{'Ğ˜ÒÆÄJPDÏGú +NrL+oCFTN[FMN.'},{{'÷JÖALQ[ßO'},{st=3},{'Ğ pGúrJß&.'},{3,74},{k=-2,h=-8,hurt=1},{'ş&BîJdIoLÌGÛPßöNó'}},{{'õDÈALQ'},{t=10},{'ú á×VZ[ ^qMJİà.'}}},
{{'ĞœJAäèöP~ŞßX~ùFYjhÌQÏ.'},{{'ş Â· $1'},{c=-1,m=6,st=-4},{'şP~CZJ[WVNfBX^ GøCVJ.'}},{{'øOIi^'},{t=5},{'õ+EEçCGıÚVjZp.'}}},
{{'Ğ£éáBDMôSVP Ñ„OCALÁWjGĞ¤OíY@ÅhÑ„j.'},{{'ìQÖÂ· $2'},{c=-2},{'úPpJßM×ùöGøByeCßuH=.'}},{{'ÀäÖËU'},{m=8},{'ıËUVRCGĞœá Yå[Wi.'},{5,60},{c=-4,st=5},{'ıËUÍÙG÷EOÑ„^PEeó'}}},
},}P.EV=bz
P.EV=bz
local function b5(...)return(c.F[6048]or c.cold(6048,function()return d,as,b,K,l,F,w,M end))(...)end
local function gh(f,a)local k={}local function N(n,f4,fk)if n and n~=0 then k[#k+1]=d(f4,fk)..' '..(n>0 and'+'or'')..n end end
N(f.t,'Ğ¼Ğ¸Ğ½ÑƒÑ‚','minutes');N(f.e,'Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy');N(f.h,'Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health');N(f.s,'ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food');N(f.c,'$','$');N(f.r,'Ğ¿Ğ°Ğ¹ĞºĞ¸','rations');N(f.k,'ÑĞ¾ÑÑ‚Ğ¾ÑĞ½Ğ¸Ğµ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñ‹','vehicle')return k[1]and' ('..table.concat(k,', ')..')'or''end
function P.locked()return P.cur~=nil end
function P.start(...)return(c.F[6049]or c.cold(6049,function()return c,d,bE,as,b,q,P,l,w,B end))(...)end
local function bY(a,Q)if not a.sky then a.sky=bE.make(a.path)end;return a.sky[Q or a.i+1]or 1 end
local function a5(a)return a.v and as.getVehicle(a.v)or nil end
function P.plan(...)return(c.F[6050]or c.cold(6050,function()return T,bE,as,b,q,F,w,B,a5,bY end))(...)end
function P.town(a)local k=q.S(b.hero);local t=k and q.Cities()[k];return t and not t.ghost and k or nil end
local dh={{'×íôt-wÄ'},{'pEÒt*Q'},{'jFYjRSRuÇ'},{'Aô-wğ'},{'zíÕ Ñ„ÔO'}}
local function X(...)return(c.F[6051]or c.cold(6051,function()return d,dh,z,as,b,q,P,F,B end))(...)end
function P.stop()local a=P.cur;if not a then return false end;return c.tx(function()X(a,a.msg);return true end)end
local function dz(g)if not g.alive and(g.deathCause==nil or g.deathCause=='exhaustion')then g.deathCause='road'end;if not g.alive then P.cur=nil end;return not g.alive end
function P.limit(a)return(a.m=='ride'and a5(a)and a5(a).kind=='car'and 24 or 22)*60 end
function P.go(...)return(c.F[6052]or c.cold(6052,function()return c,bz,d,as,b,q,P,b5,l,X,F,w,a5 end))(...)end
function P.answer(...)return(c.F[6053]or c.cold(6053,function()return c,bz,d,Y,z,b,P,b5,K,dz,l,gh,a5 end))(...)end
function P.rest(...)return(c.F[6054]or c.cold(6054,function()return c,d,b,P,b5 end))(...)end
local function f7(a)if P.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and a5(a)and a5(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function P.night(...)return(c.F[6055]or c.cold(6055,function()return c,d,b,aL,P,K,dz,M,f7 end))(...)end
function P.fuel(...)return(c.F[6056]or c.cold(6056,function()return d,as,b,P,a5 end))(...)end
function P.onward()local a=P.cur
if not a then return false end
local cV=a.seen
for U=1,90 do
if not P.go(a.sp or 1)then break end
if P.cur~=a or a.broken or a.ev or a.msg or a.seen~=cV or bY(a)~=bY(a,a.i)then break end
b.pause(3)end
return true
end
local function f1(...)return(c.F[6057]or c.cold(6057,function()return q end))(...)end
local function f9(r,y)local cZ,c_=q.xy(r);local ef,eg=q.xy(y);local L=w(aj(cZ-ef),aj(c_-eg));local g={}
for e=0,L do g[e+1]=1+B(cZ+(ef-cZ)*e/L)+B(c_+(eg-c_)*e/L)*b.cols end
return g
end
local eK={rail='train',air='plane',bus='bus',lift='lorry'}function P.roll(...)return(c.F[6058]or c.cold(6058,function()return b,q,P,f1,f9 end))(...)end
function P.tick()local E=P.film
if not E then return false end
E.wait=nil
local dF=F(#E.path/2)if E.ev and E.at+E.step>dF then E.ev=nil;E.at=w(1,dF);b.screen='scene';return true end
E.at=E.at+E.step
if E.at>=#E.path then return P.land()end
return true
end
function P.land()
local E=P.film;if not E then return false end
P.film=nil;b.err=E.err
local k=E.back or(q.S(b.hero)and'place'or'map')b.screen=E.ev and'scene'or k~='way'and k or q.S(b.hero)and'place'or'map'return true
end
function P.force(k)local E=P.film
if E then
if k=='way'then return nil end
if k=='scene'and not E.ev and b.Scene.q[1]then return nil end
if k~='scene'then E.back=k end
return'way'end
if P.cur and k~='way'and not(k=='hands'and P.cur.broken)then return'way'end
end
local function ci(E)if E.wait then return end
E.wait=true
local at,A=pcall(function()return ctx:after(E.m=='air'and 500 or 420,function()
if P.film~=E or not E.wait or b.task then E.wait=nil;return end
b.run(function()return b.ready(b.act(P.tick))end,false)end)end)E.hand=not at or A==false
end
local function ea(...)return(c.F[6059]or c.cold(6059,function()return bE,b,q,w,M end))(...)end
local function fu(f,m,bO,n,x)b.text(f,m,bO,130,15);b.box(f+120,m+2,98,12);local h=F(94*K(n,0,x)/x);if h>0 then b.ink(f+122,m+4,h,8)end
end
_.add('way',{'ı'},{'ıAZAÈEÃGşh~ Ñw~ÆNíT.'},
{'ÛLMC~:*^WKÜZADHFBÅÁÒFyÜZADHGĞ‘DC=MÍæCZFÙBApTGûÀzJüPOÿNWZ BdFûøÎü*LUÓMëÔHGÀÚ~BÆLÁ:PWÎqXXÁé+UCAdGõİeCEÔAçÜsOM[FKoM[ ZAáQ[GûıEyü (BÅÁ ûõLÁü) ÁÒt C~^FKíÉK=yM[ Uó'},
{'õ@eCDö[ öFñAAK~GĞ˜~ spM YP TÃ.'})local function fe(...)return(c.F[6060]or c.cold(6060,function()return d,eK,z,b,q,P,F,w,M,ci,ea end))(...)end
local function aw(...)return(c.F[6061]or c.cold(6061,function()return c,bz,d,dh,_,bE,z,as,b,q,P,fe,F,fu,B,a5,ea,bY end))(...)end
P.wx,P.apply=bY,b5
c.reg('way',{
reset=function()P.cur,P.film=nil,nil end,extra=function()return{c=P.cur}end,setExtra=function(f)P.cur,P.film=f.c,nil end,screens={way=aw},})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local q,T,b0,ey,s,ay,Y=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local j,aC=b.Street,b.EduLaw
local bk,l=j.kit,b.Scene.dice
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local b_={{{'ı^ëêOo'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'şÊB= à'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'ı^@êO'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'ú Ñ„'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}j.DWELL=b_
local ez={hall={3,{'uqSI TÉJ'},{'LQğFAyCÆ~ï ÅË'}},
kitchen={8,{'LÏCçğF~ÆÔ'},{'×íßÅKFßÅCËöå'}},living={12,{'ToÏCd'},{'KNP OfOíe'}},
bed={24,{'Qíßæùi'},{'dëF^WôŞ^'}},books={14,{'DoÏhQdW XY yÕ^'},{'UA DO&ùiFÆVCûÃ]Dü'}},
office={30,{'uñr DWNV'},{'QíAíyÙù'}},nursery={3,{'ZT-KHÁ]Gõi DJESV'},{'öÄhsùFRÁ sMBuN'}},
work={10,{'=j ÕùVPÍQ'},{'HNFehAÏ'}},shop={18,{'ÄÅí ÃC-Kô'},{'eí*LQê'}},
gym={6,{'Ëê BeCÃ'},{'êÁğCLQA ÚOÑ„^'}},bath={4,{'Ñ„àu@VFKAKÏ'},{'L=é&ù'}},
garage={11,{'oDÅUqT&DO'},{'Ñ„BßeFV'}},empty={9,{'eíDå*ptFÆÉuN'},{'ToBÙù^ß DU'}},
}local function d1(e)return e=='hall'and d('À')or ey.roomName(e)end
function j.plan(...)return(c.F[6062]or c.cold(6062,function()return b_,b,F,I,am end))(...)end
local function dx(A)local h=0;for U,a3 in ipairs(A)do h=h+#a3 end;return h end
local function aP(v,Q)for E,a3 in ipairs(v.b.r)do if Q<=#a3 then return E,Q end;Q=Q-#a3 end end
local function cS(v,E,a)local h=a;for e=1,E-1 do h=h+#v.b.r[e]end;return h end
function j.near(v,Q)local E,a=aP(v,Q);local ak,a3={},v.b.r[E]if a>1 then ak[#ak+1]=Q-1 end;if a<#a3 then ak[#ak+1]=Q+1 end
for U,f in ipairs(v.b.st[E]or{})do if f==a then ak[#ak+1]=cS(v,E+1,a)end end
for U,f in ipairs(v.b.st[E-1]or{})do if f==a then ak[#ak+1]=cS(v,E-1,a)end end
return ak
end
local function ce(v,r,y)for U,e in ipairs(j.near(v,r))do if e==y then return true end end end
function j.onward(r,y,v)v=v or j.get().h
if r==y then return r end
local bL,R={[r]=r},{r}for U,A in ipairs(R)do for U,e in ipairs(j.near(v,A))do if not bL[e]then bL[e]=A;R[#R+1]=e end end end
if not bL[y]then return r end
while bL[y]~=r do y=bL[y]end
return y
end
local function cL(v,Q)local E,a=aP(v,Q);return v.b.r[E][a]end
b.Rules.add('burgle',{'Ğ§ '},{'úA^QFÇIùU]CAÄALÕ*zçö@EON.'},{'øMCÆÓ+ööß^QFy*L:@ñA+oöß^QFÃ&ù ÑGĞ¢hy s&N@B~FDåh~oFÜMPHGĞ—iMFAŞN[GĞ›CWJÉAToNFÜoWMPWJó'},
{'ú Bo*HN[qÁëW iKGõDNMÌfQFÇQ[ ZAO[G÷*LØEÑBçÜAA ê]FÜÑw]GøBONCäN[PÌI^.'})
function j.scout(e)local u=q.S(b.hero)if not u or e>q.Cities()[u].class+1 then b.err=d('Ğ¢ğ@^V ÌIN.');return false end
j.look=e;b.screen='houses';return true
end
function j.burgle(...)return(c.F[6063]or c.cold(6063,function()return c,bk,d,j,b,q,I end))(...)end
local function fh(...)return(c.F[6064]or c.cold(6064,function()return b_,b0,d,j,z,b,q,dx end))(...)end
function j.enter(...)return(c.F[6065]or c.cold(6065,function()return c,d,j,b,dx,l,cL,B end))(...)end
local function dM(v,aB)local g=b.person
v.over=true;bk.warm(v.c,aB and 14 or 7);bk.take(g,v.got)if v.got>0 then bk.name(aB and 1 or 3)end
v.case=bk.caught(v.c,d('şOBE^^'),40+v.got,12+v.k*4,aB and 35 or-12)b.log(d('ø'),d('Ğ§@^GĞ£ÌUEÆ')..b.dollars(v.got)..'.')
end
local function bw(...)return(c.F[6066]or c.cold(6066,function()return d,j,w,M end))(...)end
local function dY()return B(Y.s(3)*0.8+T.craftLevel(b.person,24)/16+(Y.has('soft')and 4 or 0))end
local function bG(v)return not v or v.over or v.met end
function j.step(...)return(c.F[6067]or c.cold(6067,function()return c,d,j,b,bG,l,ce,cL,w,aP,dY,d1,bw end))(...)end
function j.search(...)return(c.F[6068]or c.cold(6068,function()return c,d,ez,j,z,b,bG,l,cL,w,dY,B,bw end))(...)end
function j.still()local v=j.get().h;if bG(v)then return false end;return c.tx(function()v.note,v.say=d('Û iLAAMNCC.'),nil;bw(v,0);return true end)end
function j.out(...)return(c.F[6069]or c.cold(6069,function()return c,d,j,Y,b,bG,dM,w,aP end))(...)end
function j.awake(...)return(c.F[6070]or c.cold(6070,function()return c,aC,bk,d,j,Y,b,K,l,F,dM,w,I,aP end))(...)end
local bN
local function fW(v)
local dN=v.up==2 and not v.over and v.own
local ax=v.k..':'..v.b.n..':'..v.c..':'..v.at..':'..v.own..':'..v.up..(v.over and 1 or 0)..(v.got>0 and 1 or 0)..(v.dog or 0)if bN and bN.k==ax then return bN.out end
local c1=b0.BASE
local ak=b0.build(v.b,v.c,function(A,ao,aW,ee)
local function aE(Q)local E,a=aP(v,Q);return ee+(a-1)*ao,c1-(E-1)*aW end
local d8=M(56,aW-10)if not v.over then
local f,o=aE(v.at)s.man(f+ao/2-(v.at==v.own and ao*0.24 or 0),o-4,d8,{coat=1,hat='cap',arms={16,48,-15,40},hold=v.got>0 and function(av,P)s.ball(av(-18),P(44),7,3)end or nil})
end
local f,o=aE(v.own)if dN then s.man(f+ao/2+(v.at==v.own and ao*0.2 or 4),o-4,d8,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(av,P)for e=0,7 do local r=e*0.785;s.path({av(26)+math.cos(r)*8,P(60)+math.sin(r)*8,av(26)+math.cos(r)*16,P(60)+math.sin(r)*16})end;s.ball(av(26),P(60),5,2)end})
elseif not v.over then
s.ball(f+17,o-22,4,2)if v.up==1 then for e=0,2 do s.path({f+24+e*8,o-32-e*4,f+28+e*8,o-37-e*4,f+32+e*8,o-32-e*4})end
else for e=0,2 do local r,y=f+26+e*9,o-36-e*8;s.path({r,y,r+6,y,r,y+6,r+6,y+6})end end
end
if v.dog then local aA,n=aE(v.dog);s.shape({aA+ao-34,n-4,aA+ao-34,n-13,aA+ao-16,n-14,aA+ao-14,n-21,aA+ao-6,n-19,aA+ao-6,n-13,aA+ao-11,n-11,aA+ao-11,n-4},1)end
b.pause(3)for E,a3 in ipairs(A)do for a=1,#a3 do
local r,y=ee+(a-1)*ao,c1-(E-1)*aW
if a<#a3 then s.shape({r+ao-4,y-42,r+ao+4,y-42,r+ao+4,y-3,r+ao-4,y-3},2)end
for U,R in ipairs(v.b.st[E]or{})do if R==a then
local h=7;local N,t=M(34,ao*0.42),aW/h;local k=r+ao*0.5
s.shape({k+N-12,y-aW-2,k+N+8,y-aW-2,k+N+8,y-aW+3,k+N-12,y-aW+3},2)local g={k,y-3};for e=1,h do g[#g+1]=k+(e-1)*N/h;g[#g+1]=y-e*t;g[#g+1]=k+e*N/h;g[#g+1]=y-e*t end
for e=h,1,-1 do g[#g+1]=k+e*N/h;g[#g+1]=y-e*t+t*1.7>y-3 and y-3 or y-e*t+t*1.7 end
s.shape(g,4)
end end
end end
end,function(f,m,ao,aW,E,a)local Q=cS(v,E,a)if not v.over and Q~=dN and Q~=v.at then s.slope(f+3,m+3,ao-6,aW-6,8)end
end)bN={k=ax,out=ak}return ak
end
local function aw(...)return(c.F[6071]or c.cold(6071,function()return c,b_,b0,ay,d,j,z,b,bG,M,fW,aP,d1,B end))(...)end
c.reg('night',{reset=function()bN,j.look=nil,nil end,screens={burgle=aw,houses=fh}})
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,s,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,X,ad,l=D.G,D.finish,D.act,b.Scene.dice
local q,T,as,ag=b.World,b.Hero,b.Transit,b.Gigs
local aR,aO,aV=math.sin,math.cos,math.pi
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
i.wire={name={'÷ ù'},at={438,64}}_.add('wire',i.wire.name,{'÷+oÖT*zjW*+OMStÒÚEC^L.'},
{'øMCÆzjFK^P+MCä~:RCÆÓ+&hØ ZAOëJ&*EGÀH~BÉLÌTö[qÉä~ÇWØIJğGøòÆØ*H~fuŞOÊN[@EÑÚEÃFÜN*HèN.'},
{'ÀH~PßQCM×GĞ§téUCLàJFtPCùUT.'})local er,es={0,1,0,-1},{-1,0,1,0}function i.wire.new(...)return(c.F[6072]or c.cold(6072,function()return er,es,b,aj,l,F end))(...)end
local function dW(a,Q)for e,g in ipairs(a.p)do if g[1]==Q or g[2]==Q then return e,true end;for U,W in ipairs(a.l[e])do if W==Q then return e,false end end end
for U,W in ipairs(a.b)do if W==Q then return 0,true end end
end
function i.wire.left(a)local h=a.m-a.cut;for U,Z in ipairs(a.l)do h=h-w(0,#Z-1)end;return h end
local function ce(a,e)local Z,g=a.l[e],a.p[e];return#Z>1 and(Z[#Z]==g[1]or Z[#Z]==g[2])end
i.wire.joined=ce
function i.wire.tap(...)return(c.F[6073]or c.cold(6073,function()return i,d,b,aj,X,F,ce,w,dW end))(...)end
local function fa(...)return(c.F[6074]or c.cold(6074,function()return s,aO,aR end))(...)end
local function fw(a)local k=F(M(438/a.w,400/a.h));return k,F(240-k*a.w/2),130 end
local function gr(...)return(c.F[6075]or c.cold(6075,function()return b,aj,w,M end))(...)end
function i.wire.draw(...)return(c.F[6076]or c.cold(6076,function()return i,d,s,b,ad,fa,X,F,fw,dW,gr end))(...)end
i.wheel={name={'÷UÖXÌ'},at={438,64}}
_.add('wheel',i.wheel.name,{'÷ÇIÿU]CXÌEAKDÖsd]Gúê@XÜIUCNÁ.'},{'÷=JBMFïÆAoCKOGÀY^ YÅÊCğfpEÆCÑwæEO Á ÿÁrñÔGÀÓCTÚEKeBLMCËôLÕ ~ïFÉÓ+ööqÉ f~ÏCy+UGıC=LÁFyRCsDÇ.'},
{'şédB~=fKCÁéçÜÇIööİËGĞ‘Õ êÒAÕF ThhUó'})local aZ={{'ú'},{'ú'},{'À'},{'Ğ—'}}
local di={{{'Ğ‘ÔíÍ&íiBKQZdIEeCAådIBKe^.'},{'ĞœoBKJB+ BÔGÀò T=Ä.'}},
{{'øö Á@çGşŞÁP yo*EihïH.'},{'ı^OŞÁP töFoBáJdIÆÃGúJ.'}},
{{'÷ H=@eFYI×ùGşAC=J.'},{'À~çZFKDÙFJGĞ—ÌIAPÁ D.'}}}
function i.wheel.new(a,V)a.st,a.where,a.n,a.err,a.oil,a.last=1,l(3),{0,0,0,0,0},0,1,nil
local e=l(5)local function cc(L)e=(e-1+L)%5+1;a.n[e]=a.n[e]+1 end
for U=1,5 do cc(2)end
for U=1,1+V*2 do cc(l(2)==1 and 2 or 3)end
end
local function aH(a,aB)a.err=a.err+1;a.msg=aB
if a.err>=4 then X(0,d('şXÌELÓZE=LØGĞ“AQPÒOFACR Ëğ.'));return true end
end
function i.wheel.prop(a,e)a.put=e~=3 and a.where==e and e or nil
if a.where==e then a.msg=e==3 and d('õL]fÌIA H].')or e==1 and d('şiAKßXÁGĞœoBL+JBQ.')or d('ıÓíK@^OGĞ¢LIuRCÔuN.')
else if aH(a,z(di[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function i.wheel.across(a,e)return not a.last or(e-a.last)%5==2 or(e-a.last)%5==3 end
function i.wheel.nut(...)return(c.F[6077]or c.cold(6077,function()return i,d,b,aH,X end))(...)end
function i.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for R=1,5 do a.n[R]=1 end end
local function gk(f,m,A,fs)if fs then s.ball(f,m,5,1);s.ball(f,m,A*0.5,2);s.ball(f,m+3,A+5,1,A-5);return end
s.ball(f,m,5,1);for e=0,4 do local r=e*2*aV/5;s.ball(f+aO(r)*A*0.36,m+aR(r)*A*0.36,2.5,1)end
s.ball(f,m,A*0.58,2);s.ball(f,m,A,1)end
local function f5(...)return(c.F[6078]or c.cold(6078,function()return s,b,aO,aV,aR,gk end))(...)end
local av,cy,bC=240,280,140
local function e5(...)return(c.F[6079]or c.cold(6079,function()return i,s,bC,b,av,cy,ad,aO,aV,B,aR end))(...)end
function i.wheel.draw(...)return(c.F[6080]or c.cold(6080,function()return i,d,di,s,aZ,z,b,ad,e5,f5 end))(...)end
i.motor={name={'ĞœYjéXM'},at={438,64}}_.add('motor',i.motor.name,{'øFw^JÓFiUÖAsÃ.'},{'÷ñ*ÔIU=F&*ÔIpåGøMCÆÅê BNJöfMFEAEÑÚEÃGĞ“Jí=M@FÃRNG÷^ÆBNJFEYe@FBKCÁŞCNGøMCÆNJIAiUMCÁ.'},
{'ÀHñíAoÔFiUBÓtGø=CWL+ofÍDó'})local cv={{{'Ğ‘'},{'ş'},{'ø'},{'Ğ¤'},{'şö'}},{{'Ğ‘'},{'À'},{'ş'},{'Ğ¢Á'},{'÷'}}}
function i.motor.new(a,V)local h=V==1 and 1 or V==2 and l(2)or 2
a.f,a.s={},{};while#a.f<h do local r,y=l(2),l(5);if not a.f[1]or a.f[1][1]~=r or a.f[1][2]~=y then a.f[#a.f+1]={r,y}end end
a.all,a.t,a.wrong,a.looks=h,14+h*16,0,0
end
local function dw(a,A,e)for Q,E in ipairs(a.f)do if E[1]==A and E[2]==e then return Q end end end
function i.motor.flows(a,A,e)for R=1,e do if dw(a,A,R)then return false end end;return true end
local function ax(A,e)return A*10+e end
local function a4(a,h)a.t=a.t-h;if a.t<=0 and not a.stars then X(0,d('Ğ§d*HÁFYjRNGşK såAÙEAKòDL.'));return true end end
function i.motor.look(a,A,e)if a.s[ax(A,e)]then return end;a.looks=a.looks+1;a.s[ax(A,e)]=i.motor.flows(a,A,e)and 1 or 2;a.msg=a.s[ax(A,e)]==1 and d('ıGĞ—=MFEÑÚEÃBÁ ùS.')or d('÷EAt]GÀX^í-wOó');a4(a,3)end
function i.motor.swap(a)local A,e=a.pr,a.pk;if not A then return end
local Q=dw(a,A,e);a.pr,a.pk=nil,nil
if Q then
table.remove(a.f,Q);for R=1,5 do if a.s[ax(A,R)]==2 then a.s[ax(A,R)]=nil end end
a.msg=d('÷O@NJIOJdI ÅTGúÆABoVQ.')
else a.wrong=a.wrong+1;a.msg=d('÷ÙFKYSAÆNfùSGÀáZAVöFJ.')end
a4(a,8)end
function i.motor.start(a)if#a.f==0 then X(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,d('Ğ§ïFKJqsVjZ H]GÀùPNSFÄÒçCK.'));return end
a.msg=i.motor.sign(a);a4(a,2)end
function i.motor.sign(a)local r,y=not i.motor.flows(a,1,5),not i.motor.flows(a,2,5)return r and y and d('øCQÊNFACAÁÏ:RNRAU=FApå.')or r and d('Ğ˜BÃFBAfUoRC~M.')or d('Ğ‘Uo^*NFBpåRN.')
end
local function fT(...)return(c.F[7001]or c.cold(7001,function()return s,aj end))(...)end
function i.motor.draw(...)return(c.F[7002]or c.cold(7002,function()return i,d,cv,s,z,b,ad,aO,ax,fT,aV,aR end))(...)end
local aq={}b.Fix=aq
local bl={wheel={{'Ğ¥KFAoBsHJGşXÌEDZ.'},{'şXÌEEÄE åGøBÁRp×Eû]ü.'}},motor={{'ĞœYj TïqiXJFwKZ y.'},{'À~ TK^PïFADJEÜËV.'}}}
function aq.breakdown(a,az)a.broken=az or(l(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..z(bl[a.broken][l(2)])end
local function aY()local g=b.person;local h=w(T.craftLevel(g,6),T.craftLevel(g,19));return h>=35 and 1 or h>=12 and 2 or 3 end
aq.level=aY
function aq.begin(az,G,ae,fL)if D.cur and not D.cur.stars then D.kept=D.cur end
D.cur=nil
local o={id=G,lv=aY(),back=ae,hard=1};for e,n in pairs(fL or{})do o[e]=n end
return D.gig(az,o)end
function aq.price(a,ae)local W=b.Jobs.current;local n=ae=='way'and as.getVehicle(a.v);return n and as.fixCost(n)or w(2,B((W and W.weeklyPay or 30)*0.12))end
local function dJ(a,ae,t)if ae=='run'then b.Runs.lose(a,t)else b.Way.apply(a,{t=t})end end
function aq.self(a,ae)if a.tried then return false end;return c.tx(function()a.msg=nil;return aq.begin(a.broken,'fix_'..ae,ae)end)end
function aq.hire(a,ae)
local h=aq.price(a,ae)if b.person.cash<h then b.err=d('ĞœDL*HM ')..b.dollars(h)..d('G÷æEPdRN.');return false end
return c.tx(function()b.person.cash=b.person.cash-h;dJ(a,ae,50);a.broken,a.tried=nil,nil;a.msg=d('ĞœDL*zJFïFDï ~o OGıUA BFwJ Ëè.');return true end)
end
function aq.wait(a,ae)return c.tx(function()if ae=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else dJ(a,ae,150)end
a.broken,a.tried=nil,nil;a.msg=d('Ğ§LÕ@B Ù&ôdBEJôSVWßöiGıUÎRCFWVFwKçNC+öÿt.');return true
end)end
function aq.panel(a,m,ae)if a.tried then m=b.wrap(d('÷iAÉOZpGúDÁ[éDL.'),m,444,22,2)+4 end
local bb=560
if not a.tried then b.btn(8,bb,464,56,a.broken=='wheel'and d('÷UÖXÌEi^')or d('Ğ˜ÈK^ËWi^'),function()aq.self(a,ae)end)end
b.btn(8,bb+62,464,56,d('ÛÈDLBÂ· 50éoF')..b.dollars(aq.price(a,ae)),function()aq.hire(a,ae)end)b.btn(8,bb+124,464,56,d('Ğ–ÈKÔ]hKÿAÂ· 2,5ô'),function()aq.wait(a,ae)end)
end
function aq.service(n)local g,h=b.person,as.fixCost(n)if n.cond>=9 then b.err=d('Ğ§oÖÎ.');return false end
if g.cash<h then b.err=d('ø ')..b.dollars(h)..'.';return false end
return c.tx(function()g.cash=g.cash-h;n.cond=M(10,n.cond+4);as.syncHere();b.err=d('ÀoZG÷Á@oCpíK^ê.');return true end)
end
function aq.garage(n)local g=b.person
if n.cond>=9 then b.err=d('Ğ§oÖÎ.');return false end
if aq.day==I()then b.err=d('÷Î~PŞCòKé].');return false end
if g.energy<22 then b.err=d('øÜ22Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()aq.day=I();g.energy=g.energy-12;return aq.begin(n.kind=='car'and l(3)>1 and'motor'or'wheel','fix_home','transit',{v=n.id})end)end
ag.NAMES.fix_run,ag.NAMES.fix_way,ag.NAMES.fix_home={'ø '},{'ø '},{'÷ØAÅT'}
local function bP(aa)if aa>0 then T.gainCraft(b.person,6,aa);return T.craftName(6)..' +'..aa..'. 'end;return''end
local b3={40,35,25,15}function ag.ENDS.fix_run(a,aa)local A=b.Runs.cur;if not A then return''end
b.Runs.lose(A,b3[aa+1]);A.msg=nil
if aa>0 then A.broken,A.tried=nil,nil;return bP(aa)..d('Ğ£EoÔf')..b3[aa+1]..'.'end
A.tried=1;return d('øUéDLFBuÍLÁ@Ui.')end
function ag.ENDS.fix_way(a,aa)
local A=b.Way.cur;if not A then return''end
b.Way.apply(A,{t=b3[aa+1],e=-5});A.msg=nil
if aa>0 then A.broken,A.tried=nil,nil;return bP(aa)..d('Ğ£EoÔf')..b3[aa+1]..'.'end
A.tried=1;return d('øUéDLFBuÍLÁ@Ui.')
end
function ag.ENDS.fix_home(a,aa,o)local n=as.getVehicle(o.v);if not n then return''end
local h=({-1,2,4,6})[aa+1];n.cond=K(n.cond+h,1,10);as.syncHere()return aa==0 and d('÷JEGĞ¢LIæEÓLp.')or bP(aa)..d('÷á&f')..n.cond..'/10.'
end
D.ROLE[34],D.ROLE[31],D.ROLE[110],D.ROLE[32],D.ROLE[33],D.ROLE[85]='motor','load','load','wheel','wheel','wheel'D.BY[17]='wire'D.CALL.wire={'õRV^@^Ct]FBZùŞCÑŠòALQ iKA ÅT.'}
D.CALL.wheel={'şXÌEÆy~FôLÕôdFAKÇ*HP.'}D.CALL.motor={'ĞœoBjBXMGıjríN.'}
D.THANKS.wire={'õ@^FCÄÒïAä~FErRAORCLÎjSG÷Ó+A~ÇWYN.'}D.THANKS.wheel={'Ğ¨Ñ„ÁFYeP DZAXÌFzJWîQFwuEÿÁßÅó'}
D.THANKS.motor={'ĞœYjFYjPrÙFLIs~M[ YPèGõi*L+òzNq×Ëédà.'}ag.GAME.wire,ag.GAME.wheel,ag.GAME.motor={'Ñ ù'},{''},{''}
ag.JOB[#ag.JOB+1]={'shed',{'ÀHÃANPWO'},{'Ğ¥oÍM[ÒtYFeBÑzÃÊ.'},'wire',150,12,1.1,17,nil,nil,nil,1895}ag.JOB[#ag.JOB+1]={'flat',{'şXÌE yo'},{'÷Ê=éoBDMFÃBLM Ñ„=.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
ag.JOB[#ag.JOB+1]={'tractor',{'úÖOj'},{'÷MWPÌÏGõ ToCCZAÕFäZAÉN.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()aq.day=nil end})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,D,s,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,X,ad,l=D.G,D.finish,D.act,b.Scene.dice
local ag,aC=b.Gigs,b.EduLaw
local function z(n)return d(n[1],n[2])end
local al={{{'Ğ¤Á ş'},false,52,1,{'Ğ£ÁW*ÿAHVÚEÓàGúÁPÌM TRDÿ.'},{{{'Ğ¢ ş'},{'şXÌEòLFÆy~CHV*.'}},{{'Ğ›ÏhJUè'},{'õÒRIVX&:RAAÉ].'}},
{{'Ğ¨'},{'Ğ¢ğCAäèöëåCY.'}},{{'ş'},{'õ+Á Y*ÿA CAyåÊN[.'}}},{{'ı'},{{'Ğ¯rNJ*ÿIêXEK].'},{'úÁŞJëFuBzS.'},{'ÀAK]hÉ ÜS ÙùEş.'},{'Ğ£H ÓBCÉ.'}},3,2,{'Ğ›ùBRCSFæEËFTŞ ş.'}},
{{'Ğ– ş'},{{'ĞœPÌILôoZßå.'},{'Ğ¢Ë uRCHJfuB^ÆPÌÏ.'},{'õ@[I*ZAWWÓ+.'},{'øö u OSFTPÎè.'}},2,1,{'Ğ¢ËÍJWÓ+Fñï ÔH.'}}},
{{'ş Ğœö'},true,44,2,{'ÀHèJBZNëuùWNGşuùRC=DZFUAÉñïà.'},{{{'şM×ùÒKOÑ„'},{'ĞÑ„AsTsÏ 3éFKpIşàåFİeó'}},{{'Ğ¢ÙíğÓT'},{'ûÀE+i såü.'}},
{{'Ğ‘'},{'øByeCÈûúÿÃEDH^Vü.'}},{{'ĞÑ„'},{'ûşuùWNB12éGõ~ $1ü.'}}},{{'À'},{{'ĞÑ„ ŞSŞPêJ.'},{'şZÍZNŞRÁ Ù]FW+FßÓó'},{'ıUùQÚEJ@E]GøÎ.'},{'ıUAÉÉñïÙ.'}},2,2,{'şZÍZNPßÓFäèùBÉOS.'}},
{{'÷ÃBşàå'},{{'şàByOFjMİX.'},{'õöPÌï uBZBéUŞéjqÉÕJ.'},{'ú DH^ uBÉ=NRÎ.'},{'ıUÎŞRÁqdRN.'}},2,1,{'õİe uBÕZB~o OF ^PO.'}}},
{{'Ğ  ÷'},false,33,4,{'úOZÍ×qsDSZ DeGõ HÜÆVö .'},{{{'Ğ æñ Ğ ^='},{'Ğ ÄRdØFÉDS N@ÊùQ.'}},{{'Ğ§dÍ×T'},{'úD×VU*P 22:40.'}},
{{'Ğ '},{'ÀÓ+&hKÕ  ì*z~MP 23:30.'}},{{'Ğ¨'},{'Ğ L 62F=UBÍ×T.'}}},{{'ş'},{{'Ğ“OMSIØÁ*L+ såt.'},{'ú sDSZ DeBY  ÑÚEØEæñ.'},{'Ğ£ÎFurL .'},{'Ğ“XÓŞRÎERğ.'}},2,1,{'ú DS ôÎ-wVUÚFÃÿÎ.'}},
{{'÷ÃBĞ ^='},{{'Ğ ^× ÕZP ìCÒÁó'},{'õLï[r+&rÕ^P@ÇIL.'},{'÷O ÁqÉÄ~Z.'},{'Ğ¨ uRC]MFtRCÁ.'}},2,3,{'õLï[r+&rÕ^FêXEK]FÌIWó'}}},
{{'ĞQBõLÌ'},true,61,2,{'À~JBXIPUCL&ùëGĞ¢HCPÍæ&ùó'},{{{'À'},{'Ğ‘×AQò 11GõCQAùS.'}},{{'÷&êW ğ'},{'ĞQB*QC DXVG÷&êRCùN].'}},
{{'Ğ›'},{'õ*Ç&ùWXIËZBUÿoBWot*Qó'}},{{'Ğ ùr+MS&ù'},{'ĞœJ=FqÿKíX.'}}},
{{'÷ '},{{'Ğœ*HVòEçC Th×ğ.'},{'õÒAdB= DJE.'},{'õôd@ PSFT ĞQBåBöÍ×Ë.'},{'Ğ•ÁÍ×íB+oDU]Wà.'}},3,1,{'Ğ£H ĞQBÅZdIôÍ]FEQ.'}},
{{'À~ÅBĞQ'},{{'ĞQBÊMPUCe N.'},{'ÀQV uBÉ]MFRÁ Y LDA.'},{'÷L&ù uBJN.'},{'Àz RCïUFïÆàÊ.'}},2,2,{'ÀQVŞRÁ*ÇFC&FTŞP.'}}},
{{'Ğ¢ Ğ“'},false,27,1,{'Ğ£J öÚE[éÑOGĞ“IäJPEj&.'},{{{'À'},{'÷HF]F TÆĞ“O.'}},{{'õ'},{'Ğ“IÑBSFÕ +]EÇ=.'}},
{{'Ğœ'},{'ìåëtuWr+S&T.'}},{{'Ğ§  '},{'Ğ“OFj&fÿAAHF14:10.'}}},{{'÷eéÑO'},{{'Ğ“IŞ*ÅBEy+.'},{'õEj& Ğ“ORÁÍSÚE[ôLÕéá.'},{'Ğ“IzJ ûüFŞJİXÓ.'},{'ÀY^ rÁßéÑÅ.'}},2,3,{'õEj& Ğ“OßÅZ[Ş*ÅBé^.'}},
{{'Ğ¢ÿ'},{{'Ğ“OŞéUrDÏ.'},{'õEj&WSW ÔBE]AA&ÎEÉsîJ.'},{'Ğ“[ *AÁRCS.'},{'Ğœê? úPÎBé^.'}},2,4,{'õEj&*zÁß y+FÑŠS ÿAAÁPÒz.'}}},
{{'øoBĞ›Dğ='},true,38,3,{'À~çBïö àËWL&TG÷jSAe .'},{{{'À'},{'úuI=J[PrJGúuPrJCN.'}},{{'şö YrJ'},{'úoFpMŞ oBÆó'}},
{{'÷~íK~'},{'õöRIZ@ç.'}},{{'Ğ‘ZNPWotQÚOÑ„'},{'øB21:00FÆ øoF=jÊ.'}}},{{'Ğ¥ '},{{'ĞœW ø]@ÜWjó'},{'úÆHZBÑ„SP êÜKJFPS.'},{'Ğ¨ÍACİeó'},{'şöPÎBAó'}},2,1,{'õH PS ÁŞ àğFuBJd.'}},
{{'Ğ‘ ø'},{{'øoBAÉyM.'},{'õÌILéİAK Ái.'},{'Ğ¨  Á  .'},{'Ğ¥oBuBèÜäDZ.'}},2,3,{'õÌIL uBBWotQÚOÑ„FñïdIêO.'}}},
}for U,R in ipairs(al)do R[8]=table.remove(R,6)end
D.CASES=al
local c4={{'úDÖ*+Ut'},{'Ğ¨Ñ„'},{'Ğ˜OMSÏCOY'},{'Ğ¢ö'},{'õ '}}
local eN={{'ı^BHCNhAí OHGĞ ×C&w HRCZ[.'},{'Ğ£ÿLŞCØÃZFèC*H^.'},{'õÌIe*HM E&çUGúÆKpIàK.'}}
local ew={{'Ğ­wCNhOGÀHCBSB*CKXÿó'},{'ÀáOè áJdIÕ@HqÕPLP ö.'},{'øBäCpGĞ“HFEäêX.'}}
local ek={{'úNWKÜAYM*.'},{'ÀVjNWVEWV.'},{'ÀçN*ifq.'}}local eP={{'ÛON yqäMP~.'},{'ø=N OîÈEK~.'},{'÷YMëyotÚFK^Pr.'}}
local dg={{'ÀHÃ*oÇfÑw@SRCY]M[G÷ M[.'},{'÷NSIæEKJ*iGÀz[ÏCÊö.'},{'Ğ£ÙíeFÜÉEÑGĞ—J TN.'}}
local function eW(R,m,cQ)b.box(8,m,104,118);b.Face.who(10,m+2,1,{name=z(R[1]),fem=R[2],age=R[3]},cQ)b.bold(122,m+2,z(R[1]),300,21)end
local function b9(a,V)a.ev={{a.n,1},{a.n,2},{a.n,3},{a.n,4}}if V>=2 then local aJ=a.n%#al+1;a.ev[5],a.ev[6]={aJ,l(4)},{aJ%#al+1,l(4)}end
for Q=#a.ev,2,-1 do local W=l(Q);a.ev[Q],a.ev[W]=a.ev[W],a.ev[Q]end
end
local function dU(a)a.n=l(#al);if D.lastCase==a.n then a.n=a.n%#al+1 end;D.lastCase=a.n end
local function d3(a,aQ,e)local N=al[a.n][aQ];if e==N[3]and a.lies==aQ then return N[2][e]end;return e==N[3]and N[5]or N[2][e]end
local function e1(a,aQ,e,C)local N,R=al[a.n][aQ],a.ev[C];return a.lies==aQ and e==N[3]and R and R[1]==a.n and R[2]==N[4]end
local av={};D.X=av
function av.pick(a,e)a.at=a.at~=e and e or nil end
function av.ev(a,C)a.e=a.e~=C and C or nil end
function av.press(a)local aQ,e=a.side,a.at;if not e then return end
a.pr=a.pr or{};local G=aQ*10+e
if a.pr[G]then return end
if(a.left or 0)<=0 then b.err=d('Ğ‘æCèÖS:WŞCÓM[.');return end
a.left=a.left-1
local fF=a.lies==aQ and e==al[a.n][aQ][3]
a.pr[G]=l(100)<=(fF and 75 or 25)and 2 or 1
end
local function fY(a,aQ,e)local n=a.pr and a.pr[aQ*10+e];return n and z((n==2 and eP or ek)[(e+a.n)%3+1])end
function av.show(a)if not a.at or not a.e then b.err=d('ÛLMCVBNSqÙË.');return end
if e1(a,a.side,a.at,a.e)then a.won=a.side;a.msg=d('À! ')..z(al[a.n][a.side][1])..d('ßONF+Nq=Á[.');return true end
a.miss=(a.miss or 0)+1;a.msg=z(dg[l(#dg)]);a.at,a.e=nil,nil
end
local function dv(...)return(c.F[7003]or c.cold(7003,function()return al,d,z,b,av,ad,F,fY,d3 end))(...)end
i.plead={name={'Ğ  ÿ'},at={438,64}}_.add('plead',i.plead.name,{'õrsÿMÏRoVUFBNSIyoUİ-wÁGÀCÎ.'},
{'ÛLMCÑ„OWNSFQtŞÙËFYO *HjMFA=MCûÀ+ÑŠMüGÀzL:WNSIS ÙùEAFBÙíVjMFwÏRC.'},
{'úíDM@VLWèfKCÁ (ÆÅ^@SC)P*HJGûıMürîÊNfÿhÿCL&NFÜAÃÏh]BçGĞ§téUCêFtÍæCÁ.'})
function i.plead.new(a,V)dU(a);a.lies,a.side,a.lv,a.left,a.max=6,6,V,2,V==3 and 2 or 3;b9(a,V)end
local function fX(a)local x=a.miss or 0
if a.won then X(x==0 and 3 or x==1 and 2 or 1,a.msg..' '..d('øCoVU! Ğ—J ~ÅNFKsÿMÏhÿN Ë.'))
else X(0,d('÷ÍæCiRCñMGõoVUGÀOBBÌf')..'Â«'..z(d3(a,6,al[a.n][6][3]))..'Â» '..d('äŞÙA')..'Â«'..z(al[a.n][8][al[a.n][6][4]][1])..'Â».')end
end
function i.plead.show(a)av.show(a);if a.won or(a.miss or 0)>=a.max then fX(a)end end
function i.plead.draw(a)if not a.ev then i.plead.new(a,a.lv or 1)end
local R,N=al[a.n],al[a.n][6]b.bold(16,72,z(R[1])..': '..z(N[1]),330,19);b.text(340,74,d(' ')..(a.miss or 0)..'/'..a.max,126,16,true)
b.wrapAt(a.msg or z(R[5]),16,98,448,19,2)dv(a,6,142,630,i.plead.show)end
i.judge={name={'÷]Cd+&'},at={438,64}}_.add('judge',i.judge.name,{'úo @WNShÁGøMCçFAD×N ]FoVU ASVGÀY^PLMC=Ts&ó'},
{'õñ*LöQS:WNSIyoUqNSIsÿMGÛLMCÑ„OFK^ŞÙËFYO *HjMFA=MCûÀ+ÑŠMüG÷XJ yoMSfSVRoVUG÷XJBsÿM:PoVUGĞ¢AğFAÈzÁ[Pö.'},
{'ìuWVNN y]C=Ts&G÷öÿCyDÇSDBSö ÎEÆDUIÎFYöÿCÆDUIDHFÜÉÄCöFÌAsuWiRCVNNPöéLGşèRñÜ+ÑŠU=ŞÙíDM Õ.'})
function i.judge.new(a,V)dU(a);a.g=l(100)<=55 and 1 or 0;a.lies=a.g==1 and 7 or 6;a.side,a.lv,a.left,a.max=6,V,2,3;b9(a,V)a.cir=l(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=l(3)end
function i.judge.right(a)return K(1+al[a.n][4]+a.cir,1,al[a.n][4]==4 and 5 or 4)end
function i.judge.top()local Z=b.Code.law(b.World.C(b.hero));return Z.death and d('÷L= î')or Z.life and d('ÀçU]CsöU')or d('÷i@XWHf')..b.Code.span(Z.top*365)end
function i.judge.show(a)if av.show(a)or(a.miss or 0)>=a.max then a.vote=1 end end
function i.judge.rule(...)return(c.F[7004]or c.cold(7004,function()return al,c4,i,d,z,b,X,w end))(...)end
function i.judge.draw(...)return(c.F[7005]or c.cold(7005,function()return al,c4,i,ew,d,eN,z,b,eW,ad,dv end))(...)end
D.ROLE[18],D.ROLE[114],D.ROLE[115],D.ROLE[19]='plead','plead','judge','judge'D.CALL.judge={'ıSEÆÎ~:@BNSFA~o R*zÁGĞ—JŞCKuFÑ„NÒçó'}
D.CALL.plead={'À~sÿMÏRoVUFÜNSIyoUßÁ[P yO^GĞ“-wuPÁ.'}D.THANKS.judge={'øBÙùCiruZpIyfAYFÚEÄ ÓZFAYFÚENGĞ“VjÇFÄEO+ÙØ.'}
D.THANKS.plead={'õÍhKsÿMÏhYå àËq=J*HP UtGÀHW TD.'}ag.GAME.judge,ag.GAME.plead={''},{'ÿ'}
ag.JOB[#ag.JOB+1]={'jury',{'Àz[Ïë~o@U'},{'úo=ùÈSVŞCÚdÏGÛ@UùQFAd Ôß y+.'},'judge',180,8,0.7,14}
ag.NAMES.own_case={'õCyDU]CS'}function ag.ENDS.own_case(a,aa)local bf=aC.legalCase;if not bf then return''end
bf.speech=({-6,6,16,26})[aa+1]return aa==0 and d('÷ spJ û=DÊNëØÁüqKLï.')or d('Ğ IzyÿZA@SGúÆKçNP@UIè.')
end
function aC.defend()local bf=aC.legalCase
if not bf or bf.speech then return false end
if b.person.energy<20 then b.err=d('øÜ20Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()b.person.energy=b.person.energy-10;return D.gig('plead',{id='own_case',lv=bf.prisonDays>1500 and 3 or bf.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()D.lastCase=nil end})
end
do
local b=c.V
local F,M,w,B,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,s,_,Y,J=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local i,X,ad,l=D.G,D.finish,D.act,J.dice
local q,T,ag,b4,aC=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function z(n)return d(n[1],n[2])end
local function I()return b.elapsed or 0 end
local ab,j={},{}b.Army,b.Maim=ab,j
local au={arm={{'ø '},{'÷ZBAVáIUCÆ2GĞ¢Áà OYBAÅIsåFKíN*Hs.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›VáIAÄ]ÙØDIUGĞ¨PØCSF*HÕ^ Îó'},{{3,2},{2,1}}},eye={{'øNİàs'},{'õÓzÇCUCÆ2Gõ~MStq DHRCØÔ.'},{{6,2}}},
blind={{'÷'},{'õÓzÇCUCÆ4GĞ YBæEFCöqVjÇfXFOFSÑ„uFTFOÊG÷i^ BÅIS.'},{{6,4}}},
}j.KIND=au
for e,L in pairs(au)do b.Story.TRAITS[e]={L[1],L[2]}end
function j.has(g,e)local t=g and g.traits;return t and t[e]or nil end
function j.any(g)for e in pairs(au)do if j.has(g,e)then return true end end return false end
function j.give(...)return(c.F[7006]or c.cold(7006,function()return ab,au,d,j,b4,J,z,b,q,K,w,B end))(...)end
local ej={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function j.unfit(g,aX,aK,cO)local b6,cN,cb,du=j.has(g,'arm'),j.has(g,'leg'),j.has(g,'eye'),j.has(g,'blind')if du and not(ej[aX]or aK==25 or aK==13 or aK==16 or aK==15)then return d('ïÏİàs')end
if cb and(aK==19 or aX==60)then return d(' ~&İà^ BÅIÉö')end
if b6 and(aX==14 or aX==15 or aX==72 or aX==50)then return d('ïÏ yCÅğ')end
if b6==1 and((cO or 1)>=2 or aK==19 or aX==60)then return d('Õ*HÕB ÑRCOM[')end
if cN==1 and(cO or 1)>=2 then return d('Õ*HÕBÌIUIÆ]RCäDÇ')end
if(b6 or cN)and(cO or 1)>=3 then return d('Ù^ÒS')end
if(b6 or cN or cb or du)and aX and aX>=116 and aX<=118 then return d(' DHRCLÔ')end
end
function j.noWheel(g)return j.has(g,'blind')and d('ÛRCMCeGĞ•DIZNFKÔAAÅ.')or j.has(g,'arm')==1 and d('ú]hÅhÅIÉLQGøU*HÕ.')or nil end
function j.step(g)return(j.has(g,'leg')==2 and 1.3 or j.has(g,'leg')and 2 or 1)*(j.has(g,'blind')and 1.4 or 1)end
function j.price()return w(12,B((b.Civic.meanWeeklyWage(q.Cities()[q.S(b.hero)or 1])or 20)*1.6))end
function j.aid(...)return(c.F[7007]or c.cold(7007,function()return c,au,d,j,b,M end))(...)end
function j.sight(...)return(c.F[7008]or c.cold(7008,function()return c,d,j,b4,b,l,M end))(...)end
function j.rows(g,m)for U,e in ipairs({'arm','leg'})do if j.has(g,e)==1 then
b.btn(8,m,464,52,(e=='arm'and d('ÀHÕ ÅAÂ· ')or d('ÀHÕRÚAÂ· '))..(g.vet and d('NL×ÍÌQ]')or b.dollars(j.price())),function()j.aid(e)end);m=m+58
end end
if j.has(g,'blind')and g.cat and b.year>=1950 then b.btn(8,m,464,52,d('úLùëàsã ')..b.dollars(j.price()*2),j.sight);m=m+58 end
return m
end
J.later('maimed:big:must pension_first',117,function()return J end)
local function a6(g)if not g.alive then return end
if g.pension then g.cash=g.cash+g.pension;if not g.pen1 then g.pen1=1;J.push('pension_first')end end
if b.noEvents then return end
if T.age(g)>=60 and not g.traits.blind and b.Body.lot(0.045)then
g.cat=1;j.give(g,'blind',d('ĞœéÔSİ~ B~^FT DHCLJFA~= ÔHrd.'))
end
ab.week(g)end
local eo,el,eV,cy,bB,bd=64,44,16,96,7,8
i.soldier={name={'À '},at={440,480}}_.add('soldier',i.soldier.name,{'ıAEOÌhOA=ñGĞ›CÄqÉ ~]Ë.'},
{'Ğ¥~fëÓ+öößNËFYI=pÓêGĞ¨zVTfËBtÁÍÁP Ñ^ ~GşÅfËBÁW=GõPeCAÉáöFÁB(=ÈÆØößNË)rDIÅGÀtÁÍÁ@B~BA~éUN UfÚBKRRp×EûUüFÑwt@ÍHTGøMCÆtÁ:PÙAOQBsDM ÎEiXÈVtGøMCÆOUÚE^Fy*LQ.'},
{'Ğ¢AOÏ:PdP][WrG÷@ O=AOPÇFÜÕB~=G÷ÒtYhQíuN[;ßwÉÄS WØÎEêFÕRCKM.'})
local function bM(f,m)return f+(m-1)*bB end
local function dT(a,f,m)for e,o in ipairs(a.ne)do if o[1]==f and m==1 and o[2]==1 then return e end end end
local function dQ(a,f,m)for e,E in ipairs(a.fr)do if E[1]==f and E[2]==m then return e end end end
function i.soldier.aim(...)return(c.F[7009]or c.cold(7009,function()return bB,bd,K,l,bM,w,M end))(...)end
function i.soldier.new(a,V)a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=V,{},{},{},2,21-V,0,0,nil
for m=1,bd do for f=1,bB do a.m[bM(f,m)]=m>1 and m<bd and(l(100)<=24 and 1 or l(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,bd
local dD={1,2,3,4,5,6,7}for U=1,M(V+1,3)do local e=l(#dD);a.ne[#a.ne+1]={table.remove(dD,e),1,0}end
for e=1,3 do a.fr[e]={({2,3,6})[e],bd,1}end
i.soldier.aim(a)end
local function gt(a,aB)a.hit=a.hit+1
a.msg=aB
if a.hit>=3 then X(0,d('ıJCÄrMCæEEA-wÅAKéT.'));return true end
end
local ex={{'úçEGĞ¢LNIç]FØÈçó'},{'Ğ£èZEÍêGĞ¤BoBKVoë.'}}local function bw(...)return(c.F[7010]or c.cold(7010,function()return i,ex,d,bB,bd,Y,z,K,l,X,bM,dQ,M,dT,gt end))(...)end
function i.soldier.tap(...)return(c.F[7011]or c.cold(7011,function()return d,Y,b,aj,l,bM,dQ,w,dT,bw end))(...)end
local function fz(f,m,cD,fc)if fc then b.ink(f-13,m+8,26,4);b.box(f-18,m+4,9,8);b.line(f-4,m-8,f+4,m-8);b.line(f,m-12,f,m-4);return end
local g={f-12,m-2,f-10,m-10,f-4,m-15,f+4,m-15,f+10,m-10,f+12,m-2,f-12,m-2}b.cut(f-12,m-15,24,32)if cD then b.ink(f-10,m-10,21,8);b.ink(f-5,m-14,11,4);b.ink(f-9,m+7,19,9)else b.box(f-9,m+7,19,9)end
b.g:polyline(g);b.box(f-6,m-2,13,9)end
function i.soldier.draw(...)return(c.F[7012]or c.cold(7012,function()return el,eo,i,d,bB,bd,b,eV,cy,ad,X,F,fz,bM,B,bw end))(...)end
local b1={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}i.command={name={'ş '},at={440,64}}_.add('command',i.command.name,{'ÀHÈÑ„H YÍP ~^éÃCZAY~oÔIÎEßuù ÃÚE.'},
{'õ ,  . õ :        . ÷     ,  2-4;     Á     ,   . À   . Ğ    Á  +1. Ğ¥   ö  ,    ,  ÿÁ . Ğ‘ ,   ,  ,  .'},
{'øö*zî pKö[G÷O&Êö[WZqt]EèGĞ¢ABLÁë~^ŞDCÑwäåqK+FAB=s OHGĞ—BTÍQJu^Ò[BSV.'})
function i.command.plan(a)local bs,bb
for e,k in ipairs(a.s)do k.hit=nil;local h=k.e-k.u-(k.p>0 and-1 or 0)-b1[k.t][2]*0.5+l(3);if k.e>=2 and(not bb or h>bb)then bs,bb=e,h end end
if bs and(bb>=1 or l(3)>1)then a.s[bs].hit=1 end
if a.lv==3 and l(2)==1 then local e=l(5);if a.s[e].e>=3 then a.s[e].hit=1 end end
for U,R in ipairs(a.s)do R.lo=w(0,R.e-l(3)+1)end
end
local function dV(a,k,eY)local dK=w(0,B((Y.s(4)-5)/3));local bu=b1[k.t][2]local cf,cH=k.e,k.e;if not k.see then cf=k.lo or k.e;cH=cf+2 end
local at,aG=0,0
for C=cf,cH do for r=0,2 do for L=0,2 do aG=aG+1
if eY then if C==0 or k.u+r+(k.fire and 1 or 0)+dK>C+(k.hit and 0 or bu)+L then at=at+1 end
elseif k.u>0 and C+r<=k.u+bu+(k.dig and 1 or 0)+L+dK then at=at+1 end
end end end
return B(at*100/aG),cf,cH
end
i.command.odds=dV
function i.command.new(a,V)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=V,{},4,3,1,3,0,3,{}
for e=1,5 do a.s[e]={u=2,e=2+(l(3)==1 and 1 or 0)-(l(4)==1 and 1 or 0),p=0,t=l(5)}end
for U=1,V do local k=a.s[l(5)];k.e=k.e+1 end
a.er=1+V
i.command.plan(a)end
local eH={add=function(a,k)if a.r<1 then return d('Ğ ÕL*D.')end;if k.u>=6 then return d('Ğ‘æCÌIÉKÃM[.')end;a.r=a.r-1;k.u=k.u+1 end,
back=function(a,k)if k.u<1 then return d('Ğ—ÌI&ÚEN.')end;a.r=a.r+1;k.u=k.u-1;k.atk=nil end,see=function(a,k)if k.see then return d('Ğ—ÌICYS.')end;k.see=1 end,gun=function(a,k)if a.gun<1 then return d('÷=ßuZp.')end;a.gun=a.gun-1;k.e=w(0,k.e-1);k.fire=1;k.see=1 end,
dig=function(a,k)if k.dig then return d('Ğ—ÌICêJp.')end;if k.u<1 then return d('Ğ—ÌI&ÚEN.')end;k.dig=1;k.atk=nil end,atk=function(a,k)if k.atk then return d('ÀzîŞCY×.')end;if k.u<1 then return d('Ğ—ÌI&ÚEN.')end;k.atk=1 end,
}function i.command.order(a,aJ)if a.o<1 then b.err=d('øBÎ~*zîVÍæCN:@CØTR.');return end
local aH=eH[aJ](a,a.s[a.sel]);if aH then b.err=aH;return end
a.o=a.o-1
end
function i.command.night(...)return(c.F[7013]or c.cold(7013,function()return i,d,b1,Y,l,X,w,M,B end))(...)end
local eO,eE,eC,aZ=91,12,250,26
local function fD(...)return(c.F[7014]or c.cold(7014,function()return s end))(...)end
local function fE(t,f,m)local at=pcall(fD,t,f,m);if not at and t==5 then for e=0,1 do local r=f-24+e*28;s.shape({r,m+10,r,m-4,r+10,m-12,r+20,m-4,r+20,m+10},3);s.solid(r+7,m+2,6,8)end end end
local function fr(f,m,k,cD)b.cut(f-20,m-13,40,26);b.box(f-20,m-13,40,26);b.box(f-19,m-12,38,24)if cD then b.ink(f-17,m-10,10,20)else b.line(f-18,m-11,f-8,m+11);b.line(f-8,m-11,f-18,m+11);b.line(f-7,m-11,f-7,m+11)end
if#k>2 then b.bold(f-7,m-9,k,28,15,true)else b.bold(f-6,m-11,k,24,18,true)end
end
function i.command.draw(...)return(c.F[7015]or c.cold(7015,function()return i,d,b1,eC,eE,s,aZ,eO,z,b,ad,K,F,fr,fE,dV end))(...)end
local cx={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function ab.war()local u=q.S(b.hero);for U,a0 in ipairs(b.Events.list)do if a0.k=='war'and(a0.co==nil or a0.co==q.C(b.hero)or a0.cid==u)then return a0 end end end
function ab.inArmy()local W=b.Jobs.current;return W and W.roleId>=116 and W.roleId<=120 and W.roleId or nil end
function ab.locked()return ab.f~=nil end
local cv={{{'ÀLÊR+SfQßQGşÈîJÓIàÏPUÏ tÌ^.'},{'ş YDJFQEjÃ@ÚJGĞœÅNCKéqX~.'},{'õ CV TG÷Åö YòKÊÅFÆháJpIÇÆ=U.'}},
{{'ıçINöR+SöG÷KAÔWØhöq~Ç YS].'},{'øöWÒhDeÏ*SGĞœS~ =^FVBó'},{'ÀzBKGş^-wpò]ğFA[ HB yèN.'}},
{{'Ğ“VjÇFÑwK+C=DUGõ*HhOÒçCVjZ.'},{'õÌ=FA=RhtÁhKÁ e]GúCDeÏWö.'},{'ş-wKZëÅDñCGúPÁ OCzTs.'}},
}function ab.start(...)return(c.F[7016]or c.cold(7016,function()return ab,d,j,b,q,l end))(...)end
local function fP(...)return(c.F[7017]or c.cold(7017,function()return ab,b,w end))(...)end
function ab.fighting()local a=D.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function ab.battle(...)return(c.F[7018]or c.cold(7018,function()return ab,c,D,T,b,K,fP end))(...)end
local function fb(g,aB)g.alive=false;g.health=0;g.deathCause='violence';g.deathNote=aB;ab.f=nil;aC.checkDeathBio()end
local dd={{'+JIûĞ—BOHDü'},{'+JIBdUCVzÿ'},{'jUFÁhAÆà'}}ag.NAMES.front={'ø Ñ„'}function ag.ENDS.front(...)return(c.F[7019]or c.cold(7019,function()return ab,T,d,j,cx,z,b,K,l,fb,w end))(...)end
function ab.home(...)return(c.F[7020]or c.cold(7020,function()return ab,c,T,au,d,j,dd,b4,cx,J,z,b,q,w end))(...)end
function ab.promote(A)local W=b.Jobs.current;local R=b.Jobs.role(A);if not W or not R then return end
local gn=b.Jobs.role(W.roleId);local e=R[6]/gn[6]W.roleId,W.posTitle,W.tier,W.load=A,d(R[4],R[5]),R[3],R[8];W.basePay=B((W.basePay or W.weeklyPay)*e);W.weeklyPay=B(W.weeklyPay*e)
b.person.job,b.person.jobTitle=A,W.posTitle..' Â· '..(W.employer or'')end
function ab.desert(...)return(c.F[7021]or c.cold(7021,function()return ab,c,aC,d,Y,b4,b,q end))(...)end
local function ff(...)return(c.F[7022]or c.cold(7022,function()return ab,T,d,dd,cv,s,cx,z,b,q,M end))(...)end
J.later('army_call:big',118,function()return ab,d,J,b,q end)
function ab.week(g)local a0=ab.war()if a0 and ab.inArmy()and not ab.f and not a0.served and not J.q[1]and q.S(b.hero)then a0.served=1;J.push('army_call',{})end
end
D.ROLE[116],D.ROLE[117],D.ROLE[118],D.ROLE[119],D.ROLE[120]='seek','seek','truth','truth','truth'
D.CALL.soldier,D.CALL.command={'Ğ NBNSfKO.'},{'şBOçUFTOèAáå.'}D.THANKS.soldier,D.THANKS.command={'ú]K&RÁPdôLÕÒAeèGÀoÁÒWiö Ñ„Ë.'},{'÷XQ YJPiôÃIÆåF TDhKé.'}
ag.GAME.soldier,ag.GAME.command={''},{'^×V&'}c.reg('army',{reset=function()ab.f=nil end,week_end=a6,extra=function()return{f=ab.f}end,setExtra=function(f)ab.f=f.f end,screens={front=ff},})
end
do
local b=c.V
local d,J,by=b.L,b.Scene,b.Days
local l,gj,cE=J.dice,by.try,J.fx
local function z(n)return d(n[1],n[2])end
local function fI(bW,cd,fy,aH,e2)return function(g,r)if l(100)<=bW then return z(fy)..' '..cE(g,cd,r)end;return z(e2)..' '..cE(g,aH,r)end end
J.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return d,J,b,l,cE,fI,gj end)for U,e in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do by.STREET[#by.STREET+1]=e end
local bo=by.TRADE
bo[16],bo[23],bo[24],bo[25],bo[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bo[14]={'d_case','q_defend'}function by.fits(e)local L,v=J.mark(e),b.heat(b.hero)return not(L.cold and v>-1 or L.hot and v<22 or L.when and b.year<L.when or e=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local bC=b.Runs.EV
local function bp(x,C)if bC[x]then bC[x][#bC[x]+1]=C end end
for U,x in ipairs({'lorry','bus','call'})do
bp(x,{{'õL+AeÏCOGúAöFyRFCòL.'},{{'Ğ–ÈR'},{t=20,m=3,z=-6},{'Ğ£áZAt ô&TF=U]Ei ó'}},{{'úÑŠÈEKö'},{t=4,l=-6,z=4},{'ÀXCîJÓIÚe^GĞ§FißzïÙ.'}}})
bp(x,{{'øBLÁDCÎÙHÿÒ×ùNGıUCDMqYM.'},{{'À'},{t=12,m=10},{'úruZ[qäDZPd*LÄ.'}},{{'ÀHÈKéË'},{t=1,z=2},{'ÛròÒ.'}}})
bp(x,{{'øByoC=F-KRÁÒjQRÚGøÚAÔ.'},{{'úD×VM[qK'},{t=18,m=10},{'úXZAöë[GøÚAîòd.'}},{{'ÀÓJÖAQ'},{m=-4},{'øÚAYNZAÃ^GÛRCJFw]AŞö.'}}})
bp(x,{{'Ğ“AÔôLÕ@e DHtGÀÓ+&há×VZ[qYMëÊR^L.'},{{'ÀHDÖ'},{t=8,m=4},{'ÀHÙGÀÓ+&hğï.'}},{{'ÀzQ[ßßOö'},{t=2,l=-4},{'Ğ pIjiGĞ“IÉDZRAL.'}}})
end
local ai=b.Way.EV
local function bj(x,C)ai[x][#ai[x]+1]=C end
bj('foot',{{'ÀÓ+AK DM@ñGÀHDEñI OFÕ@^.'},{{'õ'},{m=10,st=-8},{'÷ÒhDeÏÒCCKFÜ=DHUCÅó'}},{{'À'},{m=6,t=5},{'øwÉYåGõÙØDI&ÎEÉDM.'}}})
bj('foot',{{'şÓAy+örÍLÁhAÔPi ç.'},{{'÷ÃIR'},{t=40,s=35,m=8},{'şdFJFÚùqVáABA~.'}},{{'À^IÓM'},{t=90,e=-14,c=4,m=5},{'ÀHABèGìQZAA=ZAÖÓ.'}}})
bj('foot',{{'ĞœJADHÇ sÅqö*Q Bä~f~ïÒï.'},{{'Ğ dîÈï'},{m=10,st=-10},{'Ğ›ÎCDJEiGĞ¢ÆÁRCJCÅ.'}},{{'À '},{t=10,h=-1},{'ĞœêåC]FQEÆAd.'}}})
bj('foot',{{'øBDXCyÑŠUfûúDe]FJCoLÌ]ü.'},{{'ÀAáe]'},{t=20,m=5},{'Ğ‘EoLÌ]fÕFOBA-w×ùöÿCVù.'}},{{'ıpÈûUü'},{m=8},{'÷+öÿ*Ô& á×VZ[qKOZ .'}}})
bj('wheels',{{'øBáPDNZpICSÎGøA~ÆÉDNW ÔOGĞ£RŞCyÿháÁ.'},{{'À'},{t=15,m=8},{'Ğ‘HZAuNGúÆJB ËFAyBKÕAáQ.'}},{{'Ğ˜ÈH'},{t=35,k=-1},{'Ğ‘HÍGĞ ^WÒÙhûHBNü.'}}})
bj('wheels',{{'ıLUT íEÆeGõd êÅZAOğ.'},{{'şÖÎEKt]'},{c=-3,s=30,m=10,t=25},{'÷ËÍO]rÌZAÆLJGĞ¢LIÑwOUó'}},{{'Ğœ+UÜÈ=Ø'},{t=15},{'øBÄÕC ËVC=pIØCNhANGõLïÙ.'}}})
bj('wheels',{{'Ğ£@eADM*GÀHDEFÁàFARÁ*N.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀHqspíû~o ËêWôSVTüGÛrDZAÃ].'}},{{'À~HÖH'},{m=10,t=5},{'ş-w+öÿhKÃİjÎ.'}}})
c.reg('chance',{})
end
do
local b=c.V
local F,M,w,B,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,J=b.L,b.Scene
local q,T,l=b.World,b.Hero,J.dice
local function I()return b.elapsed or 0 end
local ar={last={}}b.Care=ar
local df={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function z(n)return d(n[1],n[2])end
local function cW(g,e)return B(e==1 and g.health or e==2 and g.energy or e==3 and g.satiety or g.stress or 0)end
local function aH(g,e)local n=cW(g,e);if e==4 then return n>=70 end;return n<=({35,18,25})[e]end
local function ad(...)return(c.F[7023]or c.cold(7023,function()return c,T,d,b,K end))(...)end
local function cc(bO,k,gg)return{bO,function()b.open(k,gg or 1)end}end
local function f2(bO)return{bO,function()c.tx(function()b.Week.restDay()end)end}end
local function d_(...)return(c.F[7024]or c.cold(7024,function()return c,ar,d,b,q,ad,K,cc,w,I,f2 end))(...)end
local function aB(...)return(c.F[7025]or c.cold(7025,function()return d,b end))(...)end
local function aw(...)return(c.F[7026]or c.cold(7026,function()return d,df,z,b,K,F,d_,cW,aB end))(...)end
local function bU()b.screen='care';b.filter=4;aw()end
local function aG(e)return{{'ÀîÈCKy'},function()b.Scene.after=function()b.open('care',e)end;return d('Û@áòÙDêqÄpJFwKÚN.')end}end
local function fj(e)return function(g)if l(3)>1 then return d('÷iEÉäFÜACÉDJ.')end
if e==4 then g.mood=K((g.mood or 60)-8,0,100);g.stress=M(100,g.stress+6);return d('õHPRzòÆJËGõJíäXJFÓ+AN.')end
if e==1 then g.health=w(8,g.health-4);return d('şPL DJEGú&P+Á sp.')end
g.health=w(8,g.health-3);return d('õİàsrtSEEÆÃ&ùGÀÓSFYDZ.')end end
J.later('care_4 care_3 care_2 care_1',120,function()return J,aG,fj end)local function bI(g,aU)if not g.alive or b.noEvents or b.Army and b.Army.f or not q.S(b.hero)or b.EduLaw.prisonDays>0 or J.q[1]or b.Way and b.Way.cur then return end
local t=q.city(b.hero);if not t or t.ghost then return end
for U,e in ipairs({1,4,3,2})do
if aH(g,e)and I()-(ar.last[e]or-99)>=12 and I()-(ar.any or-99)>=4 then
ar.last[e],ar.any=I(),I();J.push('care_'..e,{})if aU and not aU.stopReason then aU.stopReason=z(df[e])..': '..cW(g,e)..'.'end
return
end
end
end
ar.remedies=d_
c.reg('care',{reset=function()ar.last,ar.any,ar.guest,ar.cup,ar.walk={},nil,nil,nil,nil end,day_step=bI,extra=function()return{l=ar.last,a=ar.any,g=ar.guest}end,setExtra=function(f)ar.last,ar.any,ar.guest=f.l or{},f.a,f.g end,screens={care=aw,nerves=bU}})
end

end