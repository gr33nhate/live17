return function()
local c=L17
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,aQ,aR,T,J,aS=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local N={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=N
local k=J.dice
local function y(m)return d(m[1],m[2])end
local function bJ(h)return tostring(h or''):match('^%S+')or''end
local function I()return b.elapsed or 0 end
local cn={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return T.trait(f.p,'record')end,elder=function(f)return T.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local c3={{{'û{h}? ø. õ  {c}  ù ö ,  ö ü.'},'new'},
{{'ûÛ*ES ZA? Ğ•AFwMÌFDßRdÒçEÅö=ü.'},'new'},{{'şÊNFŞÅËrêÁRCO:W[JBÄON.'},'new'},
{{'ûøCÃÎFEXoTP]GøAêŞ*HéÙü.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜òN ÅhAÓIÉÊN*Hæt .'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúÇI! Ğ¢EÃI {O|Oê}GÀHDEPJÔü.'},'warm'},
{{'ûıyå@UGĞ•ÙFu]F&wÉTN yO]ü.'}},{{'ûõVtPGĞœoÓhOC {|à} {sÇ|sÇ}FoÓhKCü.'}},
{{'ûÀpÊÌGĞ­X DrAÉTN=ü.'}},{{'ûĞ—ODFODGş ? Ğ¢çEeFèU y+ü.'}},{{'ûìåÊCñFEM! ıHBÎCC[f[öWCùUü.'},'cold'},
{{'ûĞ–GĞ¢UIÆÿAsÇB ÃAÓOü.'},'hot'},{{'ûĞ ×EÄGĞ“e ÿÁ*MiN=FwMü.'},'morning'},{{'ûõL@yåGıUI@oÎFêÊCÏEÉäÈSjü.'},'evening'},
{{'ûÛÍ+ÎGĞ›æMÌFMÌFADr^*HÅFÉyÌü.'},'ill'},{{'ûøBd ÙùBNGşÚBÄWJ? õLBÉMN=ü.'},'tired'},
{{'ûĞ“ÔKoèÑrJVJGĞœÉDÈZAWÁ?ü'},'mayor'},{{'ûúF[JDØ! õAöAViÇFwÄ ~MCAÁWMNGødrMJ?ü'},'boss'},
{{'ûøCÄE OX? ÛNGĞ“eRCÕ@ğFËBSVíDMü.'},'idle'},{{'û÷UBuZdFBPÁ ÿÁÒÓGõFÑwAÃIÅü.'},'colleague'},
{{'ûşèJ? ĞœA Ñ^PODCÑŠSAGøÏFÄHADü.'},'kids'},{{'û÷Ï ÁÒN@UG÷iEKÁ yO]ü.'},'winter'},
{{'ûõÌ[GĞ˜-KWÏBÄACQq-wJü.'},'spring'},}local bl={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥ehoDÅU DMrVoèDLGõiörVo ÿÓPö ü.'},nil,2},{{'ûøJ&WîJf"÷ShT@W"GĞ¯ {SJ|SJ}GĞ¢LIu N T@ öü.'}},
{{'ûõ@SCà]CÉMG÷MßRdÒçEy+ü.'},nil,2},{{'ûĞ XBÉYFÑwñ]GõY XI]BXNü.'}},
{{'û÷,   ("{p}")  ö. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ ^UêùPÌMÍçC@^VGÀHñUf {J|J} ëÌü.'},'idle'},
{{'ûĞ‘Õ OXÒSCÏEÓH:PCÓFB*HDE~Nü.'},'idle'},{{'ûĞ¢ÍzRC&GĞ£DhSV@SN OX@BOs:*EAsVü.'},'boss'},
{{'ûĞœDLR ÇI~MWEÁjGĞ—[MF*Ç&ùC-wÓü.'},'colleague'},{{'ûõWÔ+WUCKKZFwUCDJGÀy+MSIï Dü.'},'colleague'},
{{'ûõİzp@LQ= BÃFT BKÅUGĞ¢ÁPFêö DÿCÆ~]RÚü.'},'crisis'},{{'û÷d sîV DçFwXîÈzÇ]GĞ–JFÑwUYü.'},'boom'},
{{'ûĞ£MÌFKíQÇGÀX^ßM=@eFBQÇPÁ OŞ^FwNü.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   ö ü.'},'young'},
{{'ûĞ¢zùÈNP@SGĞ AKÇPÁFYVBCçEà]fCğü.'},'old'},{{'ÀîÊNèYIAOîÊN ÁÍÚOÑ„ö.'},nil,3},
{{'ûıSöGÀYN=GĞ§wÓ OîQü.'},nil,4},},town={{{'ûĞœÑ {m} yÿNèáÖÙùGĞ£Ùù ÓßCÙØFÕRü.'}},
{{'û{c}ÜeRçfÁIÆåFÆØJCSö eü.'},'small'},{{'ûõÍç^ÜeCCQGĞ¯ ~[ {KÁ|Kà}è+U]FU*oABjÇ&ü.'},'large'},
{{'ûì~ÜMP ÃGÀNAySpIALAÆtü.'},'plant'},{{'ûĞ£RdPÁ ÃfYF×qKFwÊü.'}},
{{'ûĞ›í*ÿAyÊNôÃ]:P ~[Vü.'}},{{'ûĞ ×CÓÍEYXGĞ¢LIÙùBĞ‘YX[GĞ MCJùü.'},'old'},
{{'ûõ OCV@ñG÷OWzSFAE]FwÄ~MR+VçÎü.'},nil,6},{{'ûĞ•AXMCKÇI{c}FKDCÓHP L+AB^GĞ¢çEÉKü.'}},
{{'ûĞ“ {w}? Ğ‘ . ş ,  , ö ü.'}},{{'ûõ àT Th=ù@Å*zØGĞ¥eCOOöİ@=^ôpFáJ]CMW@áoD^ü.'}},
{{'û÷dPÁ@eNGıCÌQÎCVN Dòoü.'},'crisis'},{{'ûĞ“e ODÁGõLB{sZ=|sZd}*EeC^hA{iZ=|iZd}ü.'},'boom'},
{{'ûøC yÜÔKoèÑÅFŞÑ„[IèÏE^BNMÒçEØü.'},'mayor'},{{'ûĞ›N^ÒÓ eGĞ—hæCeFŞÑw[ENü.'},'summer'},
{{'ûÀEÔUARd@CefOqFEXePCÕÇP y~ü.'},'autumn'},{{'ûøÏEeGĞ¢üGĞ­wBo[ .'},nil,4},
{{'Ğ pNëJÑ„NC×ÜeêFAKVoB^VëÁ "XÒÓ ZBÒÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£èÑB{m}RV GøBTğCUFOÈSVFKÑ^WOÊöPü.'}},
{{'ûĞTIA&RCOVzÊöG÷Òrß ~]EHÜiğFB@ÅÚEAü.'}},{{'û{o}     {w}. Ğ¢. Ğ›ö  ,  ü.'}},
{{'û÷ePS*zUGúŞKäZEsËMGĞ¢LIKÇFÁ ÑwzUü.'}},{{'ûĞ£MS&ùBAäJBHG÷Ô+AopIqOFÌA Jü.'}},
{{'ûĞ¯WNURCööGÀÑ^WC~o Oq&QS]ü.'},nil,6},{{'ûÀJu [NPÁFŞYMGĞ¯ {[ö|[ö}èUFQESöü.'},nil,3},
{{'ûĞ“ViÇFÄ*AUGĞ¯ {îJ|îJ}FwOGøCà~Mü.'},'rich'},{{'ûÀEd ~MWFwSGĞ¯ XN{Z|Z}fwSFXRdS=q~Mü.'},'jail'},
{{'û÷iEÇIÄiGş×QVPŞEDÍXoTqs]höA@Nü.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   öü.'},'small'},
{{'ûøBs~C+á:@B+BOğGĞ—QE@iBLISÁÎhsiü.'},'plant'},},complain={{{'ûÀ&öGĞœÉPAsXGøNFKæMFØA XÍ [öü.'}},
{{'÷NFÉLÊGÀ~İuùèYBK~NPjW.'},nil,4},{{'ûĞ­w&ÏGõXPrsä^Ü~ÍEFBqÚBy+Jü.'},'old'},
{{'ûıLMÌGĞ¥CK+S&íÿÁRÏEÉzJFBßCçELMü.'}},{{'ûĞ—[NFwKÚN? ÛQ=q&^RÏEÉîÈAü.'},'tired'},
{{'ûıUAzÓGúAöÇÒFwÕRRCàN*AKDe&ü.'},'poor'},{{'ûõXÒLIÄèÃÎGÀzÕCRd JÇFØAJö=ü.'}},
{{'Û JVJpIÊùÈoÓGÀX^@ÊùÈoÓ JVJpIjGø.'},nil,3},{{'û÷×N ÏGøCOFB@S^FÚBsIäñMü.'}},
{{'ûĞ›M=RFBÉOîQGĞ dîÈNFÚBKOMÌü.'},'ill'},},praise={{{'ûıBïPdüFBj{|}rONPe&.'}},
{{'ûÀOê? ÀViMCAÁRJ&ü.'}},{{'û÷dGĞœÉÚEÉViZAÒrFT  {ÄJ|ÄJ} ÍÕİzTü.'}},
{{'şONFHN æËFK&NFHNWV.'}},{{'ûÛ ÑwtÜViMCZAWÏ~*LÄ{|}?ü øE]FwzÇ].'}},
{{'ûĞ AT ÅğüGøEKîÊN ßC y De.'},nil,2},{{'ûøuù-wSVWÜàj!ü'},nil,5},{{'ûĞ¯ {sKö|sKö}GĞ£èUÒğWV  ÃFÆ QNü.'}},
},}local bY={work={{'ûıÊCÉEOXGĞ¯ XRÁÒçEw{X=|Xd}ü.'},{'Ğ—ÊNÒ sOMS]FwÊNCy.'}},town={{'ûĞ“e TÜeGÛÍ ÿÁ*EK~WäZü.'},{'ûĞ§wÓ yQ? úŞÃFXMü.'}},
gossip={{'ûĞ¯ Eö B]RCViöGĞ˜PjRCVNö:WoBHTü.'},{'÷XMÒFwÄPK[NCH]CS.'}},
complain={{'ûúFÉ[GĞ¯WöB{zÁ|zà}PÌSM=FBÉÆKoAEÊtRDHUöü.'},{'ûõC ÓüGĞ Vi så=FT àíÆy+.'}},
praise={{'ûĞ§wjR]?ü ÀJBSJBçEó'},{'ÀzÿzÊN=fûÛPLBwCjCViZAü.'}},life={{'ûĞ ×EjÒCQGĞ˜r]fÉKOü.'},{'ûĞ ~Z{=|d}FOXöGÀ~H]DAWØü.'}},
}local c5={{'Û OîòETFXihoZôdqáJ=W Ù&PtUt.'},{'Û OîJFT IKJBWëËLBAÄJBVÁ.'},
{'Û yOZAÑOFXihXåÊNèáRæ&ùjARÚ.'},{'Û OîòEåTFİXeEåBHBDFtPòÔ+.'},
{'Û OîJFTPO*HpJÍç^rFBKhîJ= sÇ.'},{'Û OîòE&TFXihÑu^ZëTPÍÙT.'},
{'Û OîJFT@B@ÚViZpIEùUCAyBáJpIVçÎ.'},{'Û OîòEDeFXihOWàÒÒFwÏEÄÌAÃCED^.'},
{'Û OîJFTRVyOù XJôÃIjVÅG÷jVÍ DCEÊ&ö.'},{'Û OîòEJLFXiWMJ Vùq ÓÅRÁR+á.'},
{'Û OîòEK]FXiWZİáöëÄHDFAÙUPHRCê.'},{'Û OîJFTrÕ KJëÓAAzÁÒŞEOp&ö.'},
}local c6={{'÷Á=@EÁqäMriÖWÔ+.'},{'Ğ¥NÒFwÆËÉêNİåT.'},{'ûì! Ğ“CTOê? øPXFs{|}GıÊhÿÁ Oü.'},{'Ğ¥TNGúÒÚESVíÑwVù.'},{'÷Á=ôLÕèoÓFQEtÒS^.'},
}local dg={{'Ğ¢[G÷]FTßWÔ+hğMW.'},{'ûĞr^?ü ÀX^RCGĞ­wAİuù.'},{'ûĞ—[öGĞœÉÑw+ OîJGúÒæCÉSü.'},{'õÙEN=rV]hÙù.'},{'ûĞ£èUÒ@ßLüGøSVEÄ.'},
}local c7={{{'û{Ğ ~Z=|Ğ ~Zd} ÒÓFB×GıJC@*ÓAÉ{J|J}FA&ÏFÅi Ãfëiü.'},
{'ûĞ¯   {w}. {À|À}  ö,   ü.'},{'ûødßèQLAEtHGĞœU òN UtFKíÉêöü.'},
{'ûúù XSFy  {DJ|DJ}èT^GĞ£WÔ+hAÅCàÎü.'}},{{'ûõèY~áA{LJ|LJ}ÜYGĞ£NSAFHC~]GĞ¢XFFæC^Ô+ü.'},{'û{÷yOö|÷yOö}*VùGøCÌfèU ÃIJTü.'},
{'ûÀEÔÌU æëËGĞ BU [NqÉØM=ü.'},{'û{Àö|Àö}P iGõr+t FEäCLØü.'}},
{{'ûú[ {Ú|Úà}ßÈBiGĞ‘ZNP T×Ft~×P ÅGĞ˜rÁ@æGıErRC[öF{Å|Å}  ZA{Î|[}ü.'},
{'ûĞ‘ßèU@ÅF~YZ@UÏqäJGıUÏRCJGĞ–JFwu@NFwJü.'},{'ûúoÜ~è SA~ï G÷Òr  {Êö|Êö} FŞJü.'},
{'ûĞ¯ {iS|iS}F{u|uà}q~o O {ÄDJ|ÄDJ}ëyO&G÷yO&CDOü.'}},{{'ûĞ•DI{SV|SV}FXe @Er**pGøCXOöGÀL DJ eü.'},{'ûĞ‘ORCOVzÊNWE]@ÇINGĞ˜-BÃ&ùGĞ›Ã&ùBêŞZü.'},
{'û{Ğ‘ö|Ğ‘ö}  ~]fwÁßCFB {äJ|äJ}ü.'},{'ûõOWîJÍL=GĞ¯ {LÏ|LÏ}fRtÍçCÉæü.'}},
{{'ûĞ¥WGøçFy éAòA&wÉMJü.'},{'û{úàÊö|úàÊö}ë^ßP~GøUEÆåùGÀÔríÆåùü.'},
{'ûĞ•AwE]WM=FXBØÁ? úFOêFCOJ*Eü.'},{'û÷T T@Åf {DÙ|DÙÊ}GĞ¢çEFBwàÇü.'}},
}local be={0,18,32,46,60}local a6={{{'û÷TMCÃ]:@UAZAK?ü'},{{{'ıUGÀéhÒÚBËö'},3,{'ûÀéRCäêöGĞ—QEêörÓ]ü.'},nil,'56','1'},{{'À'},4,{'ûĞ˜ Ò {J|J}GÀX^*HBåü.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? ĞœU yŞÉOÊöüGĞ˜ OîÊN@EL.'},nil,'3'}}},
{{'û{o} Á   ö:  . ÷?ü'},{{{'÷ÚàÌFÓAÉK+Ó'},4,{'Ğ§LÕR+Sö@CÓAÓP*zæGõj*L+ö ù.'},{satiety=4,mood=3},'15'},{{'÷[JBKMCi'},5,{'÷MNGĞ‘+NGĞ‘à~M.'},{craft={11,1}},'24'},{{'÷*ÁOAÉÊÌ'},1,{'ûĞ“ÅDŞÄ ÁGøFæNFA]ü.'},nil,'4','15'}}},
{{'ûúYMCu? õLïFÚBuM=@æGĞ˜AÚBuM= uü.'},{{{'Ğ‘'},7,{'Ğ—uPLï=ôLÕÒAFFtÍ.'},nil,'12'},{{'ıÊCäØ'},6,{'ÀHéAyFQEÚViZ.'},{energy=-4,mood=5},'35'},{{'ĞœÉj^RU'},-2,{'û÷O+ÙØüGĞ£~Mr@æIOEAße.'},nil,'4'}}},
{{'ûşr-ÊtF{m}ôÃÎhÑ?ü'},{{{'Ğ§ÃÎF[çEöNrYN'},5,{'÷Á=qÚÊN=.'},nil,'56'},{{'õiNFTP'},2,{'ûĞ¢! ÷UßRdÒuğFBAYDü.'},{stress=2},'3','4'},{{'Ğ¯ EKMCÉViö'},2,{'ûĞ£]G÷Ë]FŞ]ü.'},nil,'24'}}},
{{'ûĞ£èU Ù&hZNPÒQGÀÌBÅD[FŞÑ„N eü.'},{{{'Ğ˜!'},7,{'Ààòy:PR*ÌF{u|[}R ùUj.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ÍPÍÑ„NqO@^'},5,{'Ğ¢qSJGĞ¤oJ [NÍÑ„Nù.'},{satiety=12,mood=5},'35'},{{'ø öö '},0,{'ûĞ˜ uPdFFæü.'}}}},
{{'û÷ NÍHÖYqKA ùGĞ§wtWîQ?ü'},{{{'ÀDIM=FùRËBÉUN='},6,{'Ğ§LÕè=ùW N sêAFAÌI^ [N@H.'},nil,'14'},{{'ÀDIKäNFÅA'},4,{'{ú|ú[} sÊN=fûõXqXùèhÜViZGÀOêFu J=ü.'},nil,'2'},{{'ø Á '},-3,{'ûõL]GĞ¯qOJ{|}RCESü.'}}}},
{{'ûĞ¯ÒÓ DA{[pJ|[pJ}GĞ§NCDHğGÀHÃ?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„BB~[FŞpU.'},{mood=4},'1345'},{{'Ğ›CêCKMQFÜàj'},4,{'ÀLWd D:RÏEÉOyOFŞOØ.'},nil,'4'},{{'Ğ¢çEÉD'},-4,{'Ğ›DéWàÊN=PNñEApsNRÏê.'},nil,'2','15'}}},
{{'ûÀXL{|}İSÁGÛRC[~Z? şiÄF@ü.'},{{{'À^IKpQ'},8,{'şSÁ JP &ùGÀtFÉyêN=.'},{energy=-6},'126'},{{'ıÈ$2ë'},8,{'Ğ‘LÁFONqspÊN@YëDUó'},{cash=-2},'1'},{{'øC[~Z'},1,{'û÷@FViöGĞœæNFuWjßÁü.'}}}},
{{'ûõXWTMFstPPÁ ÑwSN? õDÁFMFMNü.'},{{{'Ğ¥Fyô-wáJÔ'},6,{'ıYEYMGûĞ¥ehXNGĞ¯ {O|O}ü.'},{mood=3},'124'},{{'À'},4,{'ûõX! Ğ˜WLùC ü.'},nil,'26'},{{'÷  ö'},5,{'ıJCNCÃGĞ›ÏCÉDJFŞDJEÌSó'},{stress=-6},'35'}}},
{{'ûÀ^æNCuÃATÑ„? úèJUğGøBe ÑCD×NÍçü.'},{{{'øÁ'},9,{'Ğ¨TÑ„@uÌÙGĞ›Ã&ùBKDOJBiJ].'},{energy=-14,mood=3},'25'},{{'øÁÜÅíB$3'},6,{'Ğ“År TÑ„ ~]hÅhAKXSëd y.'},{cash=-3},'6'},{{'÷oBYM'},-2,{'ûĞ£ TÑ„BæüGøÌÁ ~o{|}.'}}}},
{{'ûÀOêFwÄ ÿNCÚQöRÃ? Ğ˜AUGĞ“eWKMü.'},{{{'Ğ˜ÿ ö '},5,{'ìBy Ñ^ [NP=ßÙùGĞ¢AACySp.'},{mood=2},'16'},{{'ĞœÉA e'},4,{'ûõCÜViÇGĞr^rËöPiöôËü.'},nil,'4'},{{'Ğ­wÄ*+àN?'},3,{'şNFÁ=FVBTN.'},{mood=5},'35','4'}},'alone'},
{{'ûÛP+I[J&GÀÁRCVÃ?ü'},{{{'øCäêö'},6,{'ûìK&üGĞ˜*OBsK[N.'},nil,'124'},{{'÷äèJUğFL@W'},5,{'÷Á=FAK-ÙùÒLIKiN.'},{mood=3},'356'},{{'Û EsQ? ÀÚVi'},7,{'Ğ ViPS@SÎGÛßJFC öhÁ.'},{stress=3},'26'}},'boss'},
{{'ûĞ•AP DòÑHFôÏERJ?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢tŞRdFÑwÄPL]GĞ“YÔèhÃü.'},{fame=1},'126'},{{'÷WfKÍ sQ'},4,{'ûĞ¥XI-wÃ]!ü'},{mood=3},'35'},{{'øCêhÚ'},3,{'ûõXÒğCAïÎGĞ–JF&ÚBÉÚàö=ü.'},nil,'4'}}},
{{'ûõOASÇÍHÖËMFUBSMÍHÖOGşÚEQ?ü'},{{{'õ'},4,{'ûĞ¯ {=|d}FwÄÒWTNüGĞ“dM*H.'},{craft={12,1}},'2'},{{'Ğ–UfuBÙ'},5,{'ûĞ˜ÜHüFÚàN= {u|[}.'},nil,'135'},{{'úFEL+'},4,{'ÀEÁÎ eFEÁÎWtG÷Dt.'},nil,'6'}}},
{{'û÷OtP ğ? øBoLÌGĞ˜LÌfKYàOü.'},{{{'Ğ˜OtPLÁ'},3,{'À BdGúCDeÎ yÑŠZAr+MS.'},{mood=5,energy=-3},'246'},{{'À'},6,{'Ày+B eFwjRJÊöôö.'},{satiety=5},'135'},{{'Ğ¯P sÎCÉOö'},1,{'ûĞ¨ğ? ĞsÎ?ü úö=@Cğ.'}}}},
{{'ûĞ“ViÇFN Y~[ GÛ@HBsdÙ?ü'},{{{'ìdFÚrSM='},8,{'õHßPdèUCHqçCÅ.'},{cash=-2},'12'},{{'ĞÔIÉjÁï'},2,{'ûĞÔIN CLÁüGıÁ@BKU.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀzMCXBÙuü.'}}},'autumn'},
{{'ûĞ¯ {Z|Z}ßYM=GìOGĞ˜A[ÈÏQGĞ§wDO?ü'},{{{'øCçÌIÕ sd'},5,{'÷MN sdGìdWXMP XNGĞ UEÏQ.'},nil,'24'},{{'Ğ£çÌFI~['},4,{'Ğ§LÕR+Sö {u|[}ë^ CÃFŞÜiP^.'},nil,'15'},{{'Ğ‘ÏÈÃ?'},7,{'ıyòET&GúOŞÙ.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£êFçEÉNü.'},{{{'Ğ£Ö='},6,{'ûÛßdÎhùGì~MCÿü.'},nil,'1356'},{{'÷îÈT Ã'},2,{'ûĞ£JüGĞ¢tLQBİ^QCêNëO.'},nil,'24'},{{'Ğ¯P Ñ^RCOOö'},3,{'ûĞ£ÎhXNGÛF[MFUQü.'}}}},
{{'ûĞ§wPWdAÜiÿÏE^?ü'},{{{'Ğ›öFK^@ËU'},5,{'ûÀOZ]GĞ¯Í {d|dà}PUCAö I{JS|JS}ü.'},nil,'126'},{{'ú'},5,{'ıNPÌILGÀHÿN= sØ.'},{mood=2},'45'},{{'ı'},2,{'ûĞPXqÃÎhSVü.'},nil,'6','1'}}},
{{'ûÛèÉLBpZpGÛ*HêòÉÏECXü.'},{{{'Ğ˜ Á?'},5,{'ûıeGĞ¯ {iVJ=|iVJd}@EÓBAÉ{ÄJ=|ÄJd}ü.'},{mood=4},'356'},{{'À'},4,{'ûøÏGşX áJ=@VYUü.'},nil,'14'},{{'÷Îİ@Uj'},3,{'ûş ?ü'},nil,'2'}}},
{{'ûĞ¯WJ{|}FjRSÏGõMCÅ@YàHFXêMCÚê-&ü.'},{{{'õÇIAKà~M'},2,{'ûĞ¢çEjCRCViMü.'},{cash=3,mood=2}},{{'úîQ='},6,{'ûĞ“iGĞ¢ÚBXIKüGĞ˜ DMÒSË.'},{satiety=25},'24'},{{'úö'},7,{'Û*LYYAHÊGıYàåôÃÎó'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûıNAOÊöFXËBLÓ=@UGĞ§wÄWØÜViM?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ÒæGúAÉñÇ:*BOXNFBUÏRNü.'},nil,'2'},{{'Ğ˜ '},5,{'û{ì|ì}GĞ¢LUCèU ÃFäùUVRNü.'},nil,'14'},{{'ú@+AĞœes'},5,{'ûĞRJÚAXİÚ?ü'},{mood=4},'35'}},'kids'},
}local c8={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}N.LIKE=c8
local eK={{'work',{'ú '}},{'town',{'ú '}},{'life',{'Ğ däÖE&'}},{'joke',{'À'}},
{'gossip',{'Ğ§wViÇ ö?'}},{'complain',{'ÀæJVQ='}},{'advice',{'÷äÖVN'}},{'praise',{'÷îÈzÇ]'}}}local eu={{' et@'},{' '},{'Á'},{'  '}}
local function aw(af)return af.cid..':'..af.name end
function N.temper(af)return af.tr or 1 end
function N.moodOf(af)local C=am(af.cid*31+#af.name*7+af.slot,I()+77,10);return C<=3 and 1 or C<=7 and 2 or C<=8 and 3 or 4 end
local function cx(af)local t=p.Cities()[af.cid]
local B=aQ.econState and aQ.econState(t)return{npc=af,p=b.person,t=t,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=B and B.mult or 1}end
local function bS(t)local br,P=nil,1e9
local f,n=p.xy(t.cells[1])for Q,aG in ipairs(p.Cities())do
if aG~=t and not aG.ghost and aG.cells[1]then local s,A=p.xy(aG.cells[1]);local R=math.abs(s-f)+math.abs(A-n)+am(Q,I()+3,4);if R<P then br,P=aG,R end end
end
return br
end
function N.fill(...)return(c.F[5051]or c.cold(5051,function()return aQ,T,d,J,aS,y,N,b,p,k,bJ,bS end))(...)end
local function cR(...)return(c.F[5052]or c.cold(5052,function()return cn,N,cx,k end))(...)end
N.pick=cR
function N.advice(...)return(c.F[5053]or c.cold(5053,function()return aQ,cn,aR,d,N,b,p,cx,bS,I,am,z end))(...)end
function N.open(af)af.tr=af.tr or 1
aS.selectedNpc=af
N.ask,N.said,N.list=nil,nil,nil
N.line=cR(c3,af,af.tr)b.err=nil;b.screen='talk_npc'end
aS.openTalk=N.open
c.mods.social.openTalk=N.open
local function fb(g,cO,f5)g.mood=K((g.mood or 60)+cO,0,100);g.stress=K((g.stress or 0)+f5,0,100)end
local function fx(af,h)local a=aR.addContact(af.name,af.role,af.cid,0);a.trust=K((a.trust or 14)-h,0,100)end
function N.say(...)return(c.F[5054]or c.cold(5054,function()return bY,c5,aR,d,c6,c7,c8,bl,dg,be,aS,N,b,k,fb,bJ,aw,fx,x,I,cR,am,z end))(...)end
function N.question(af,h)local f,Z=cx(af),{}for Q,R in ipairs(a6)do
if not R[3]or cn[R[3]](f)then local bT;for U,l in ipairs(N.seen)do bT=bT or l==100000+Q end;if not bT then Z[#Z+1]=Q end end
end
if h==nil and#Z==0 then return end
local Q=h or Z[k(#Z)]N.seen[#N.seen+1]=100000+Q
if#N.seen>60 then table.remove(N.seen,1)end
N.ask=Q;N.askText=N.fill(a6[Q][1],af)end
N.questions=#a6
function N.answer(...)return(c.F[5055]or c.cold(5055,function()return a6,c,aR,d,J,N,b,K end))(...)end
local function bO(...)return(c.F[5056]or c.cold(5056,function()return T,d,aS,N,b,x,I end))(...)end
local function fz(...)return(c.F[5057]or c.cold(5057,function()return aR,d,aS,N,b,p,K,I end))(...)end
local function fq(af)local g=b.person
if I()-(aS.helpedDay[af.name]or-99)<14 then b.err=d('Ğ­X@ÅR+ŞjrÚGÀ~æMCÅR+S.');return end
c.tx(function()aS.helpedDay[af.name]=I();g.hasRec=true
if g.cash<15 then g.cash=g.cash+12 end
b.log(d('ı'),af.name..d(':@Æ^Uêù.'))N.said=nil;N.line=d('ûı@ÅBÉJGĞ—jYöWVüGĞ ^UêùßPd.')
end)end
function N.give(...)return(c.F[5058]or c.cold(5058,function()return c,aR,d,N,b,K,F,aw,L,I,z end))(...)end
local function av(...)return(c.F[5059]or c.cold(5059,function()return a6,d,eu,aS,y,eK,N,b,K,F,fq,aw,bO,fz,x,L end))(...)end
local df={{{'û{h},   ö , Ñ  :  ${a}. ı  ö ö,     . õ   ü.'},
{'ÀzÁRöFÁ ËGûĞ—GõCOG${a}FAWVBSVGújôLÕ@C+SFÉjü.'},{'ûşeBsYSFBuBRdİiZùBAOLGøBNL[BïŞ${a}FLÕ@C+SAOMöü.'}},
{{'ûĞ¥oPDZôt~×ëÃ&ùGĞ§t~×RCJN=FBRCGøU JÚ ${a}ëC+Sü.'},
{'ûĞ›^@LMèAoDÅUFÕR *HDESVP Ñ„G${a}FAÄËöGÀi=?ü'}},{{'ûøöWÑŠJBåGõ*^WfMP ÚeGúoP~]FNCÅAA${a}ëØü.'},
{'ûÀIOJZdFNAÇP Gş ÃFoBÃFïÎ ÅAA${a}ëÅü.'}},{{'ûĞ¢ÁÿBLÕNGõÿhAØsFAThié "áe]FÑwjÇ"GøÎ ÅAA${a}ëSÏü.'},
{'ûşZ*&]GıÁØFK^ôwNÁhÑG${a}ëtAA~ËÜÅTFAKæIÃ?ü'}},{{'ûìBWÆÑjUFBèUWUGÀáIBU? Ğ¢LÇIC${a}FÉ[ü.'},
{'ûĞœUròNStëÊFBDLÜViMf"Ğ–UMÌIPÔÌU"GÀ~UF? Ğ­w${a}ÒØü.'}},{},}function N.request(cS,du)
local Z=df[cS.tpl or 0]if not Z or#Z==0 then return du end
local e=(#cS.name+(aS.lastReqDay or 0))%(#Z+1)if e==0 then return du end
local l=y(Z[e]):gsub('{h}',bJ(b.person.name)):gsub('{a}',tostring(cS.amt))return J.say({l,l},{})end
N.pools={HELLO=c3,SAY=bl,BAD=bY,JOKE=c5,LAUGH=c6,SILENCE=dg,LIFE=c7,ASK=a6,REQ=df}
local function bU()N.askDay={};N.seen,N.known,N.gift,N.last,N.ask,N.line,N.said,N.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bU,week_end=function()for e,P in pairs(N.gift)do if I()-P>30 then N.gift[e]=nil end end;N.askDay={}end,
extra=function()return{s=N.seen,k=N.known,g=N.gift}end,setExtra=function(f)bU();N.seen,N.known,N.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=av},})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,aQ,aR,T,J,ac,bm=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local S={w={},sold={},line=nil}
b.Goods=S
local k=J.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local function cN()return b.year*12+b.current()end
local ap=ac.catalog()local by=#ap+1
local cs={{{'ÀHA åT'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  ö'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'øoíBDCdGĞ–X*H.'}}}},
{{'şÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ø  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'şÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢ '},0.1,0.2,2,0,1,1,70,{'øLÄ -9FuMPWuf~HDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'şeíuÑ„N'},0.4,0.8,4,1860,1,2,75,{'ı . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ—RKZ Eó'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘Óí['},1.2,1.0,5,0,1,2,65,{'ø -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'şTRDT'},0.8,0.7,3,0,1,1,70,{'øLÄ -20FeC-4GĞ£H D]'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'øÓEÉ[ÔIq$3.'}}}},
{{'Ğ¢qÅT'},0.2,0.3,3,0,1,1,80,{'øLÄ -10FeC-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ş '},1.6,3.0,14,0,2,1,70,{'À^ ÏCÆ15%GÀLöR+Sö Ó'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—hCYNGĞ›N^ MÍÕ@S'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'õNL*zLZP qÁPR.'}},made={9}}},
{{'Ğ¨ÁV*Qé'},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'øLÄ -1PR+SöGĞ›öM áQ=PÜá'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—u áJ=Pô*zæGĞ•Òj ó'}}}},
{{'Ğ‘ '},0.1,0.8,3,0,2,1,55,{'õ   +4  ö'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'ıAZA~Yu'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§ö  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘MUÎRi'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'ÀiÕJpFKíZAÄNIó'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ø +3  ö,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷Ô+AKDòÒGÀX^RCÒ.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ı:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'Ğ Á'},5.0,14.0,30,1926,3,1,55,{'ı:  +3. ø:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ı:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨[èoT'},9.0,25.0,38,1870,3,1,50,{'ı^f$2.5PR+SöF~HDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'øLÄ -2PR+SöGÀHåÈy]'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœQPWtI~V X ÁíÔ+.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  ö, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤XOßJGõirJP TFŞTÍßPO.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'ı^f+BCÆ$1PR+SöGĞ‘ÊNFN'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'ÀzPïGĞ‘HIXODÁ.'}},made={16,15}},1975},
{{'Ğ¤ËPÜi'},3.0,10.0,4,0,3,1,55,{'ı:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤ËWHZ ÙDGĞ“ViÇF-BØTGĞ˜A-Bd.'}}}},
{{'şXPİio'},3.2,9.0,2,0,3,1,40,{'ø -3,  +3. Ğ•  $0.7  ö'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'şXPÒAdB]AKZ EÊ^.'}},lose={1,{'şXßÁ*ESjGşÚBñÁ=FÉîJ.'}}}},
{{'øÅÎCd'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›ö '},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'õÒYCäZFXihdGĞ§dVßCÉ.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  ö,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'ÀòKGĞ›ÄGÀHhæC Ä.'}}}},
{{'Ğ ^×PÒÁÒ^'},1.5,2.0,5,0,4,1,70,{'ø +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷i& ×XV'},0.3,0.3,3,0,4,1,60,{'Ğ¨ ö ÿ: +20%. Ğ— 12  ö'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷jMSINV~'},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  ö, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'ı^&h&'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ø   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷~ suV'},1.4,1.5,12,0,4,2,45,{'À +1  ö, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'ÀVU[İ&'},0.7,0.9,5,0,4,1,60,{'ş +1,  +4  ö. Ğ‘ö '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷*EV^ ù*zÔIKeM.'}}}},
{{'Ğ£ Ñ'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  ö, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'Û*HñZAà E[UAÙ].'}},made={23}}},
{{'ÀÓ~MS'},0.3,0.4,3,1850,4,1,65,{'Ğ dîÊN EWÔ+&Üeê'},{k='now',fx={mood=2},guide=true}},{{'ĞœDBéiBĞ¤T'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ı   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœDBîJdIOGĞ¥eFD.'}}},1962},
{{'õ'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  ö, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£KMSÎCTÙ'},0.1,0.1,5,1860,5,1,70,{'øLÄ -25F~HDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'ÀeéÍ~HD'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘oq~'},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'Ğ CLQğ'},0.2,0.3,2,0,6,1,80,{'Ğ¤ÌğhÅ:RLÄ -2PR+SöF12R+S'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ş×ÎhÑ„['},0.4,0.4,6,1900,6,1,60,{'øö  '},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'õ   +5  ö. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢LÔ ï ÓzGĞ­wAÏEK+&CV.'}},made={22,16}}},
{{'Ğ‘ ù'},0.3,2.0,2,0,7,1,70,{'À~HGĞ§LÕR+Sö sN'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ı :  +6. õ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„eÊôT'},0.3,0.6,7,0,7,2,45,{'À~H@WØGĞ¥ÅT'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§íOZdIÆDGĞ§ÁF].'}},made={17,25,16}}},
{{'÷L[ÍH'},0.1,0.1,30,0,7,2,40,{'ı . ú +8%. Ğ— '},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘HIODÏïdGĞ˜AÁ ODÏïÙ.'},city=2},made={5}}},
{{'Ğ›XLÎhZN'},0.0,0.0,2,1860,7,1,80,{'ÛåÊN TW+GúŞÔ+'},{k='now',lottery=true,fx={}}},{{'ÀQÎ*&'},0.5,0.6,3,0,7,1,100,{'ĞœÃ[ÜiáGõ@ÅÜeê@e'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“o[WDT'},0.2,0.3,2,0,7,1,100,{'ĞœÃ[ÜiáG÷Ô+AÁRCöÇ'},{k='gift',n=200,g=1,like='35',here=1}},{{'ş '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'şÅ]Pe&'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ Õ[ QT'},0.6,1.0,8,0,7,1,100,{'ĞœÃ[ÜiáGĞœDLjROM='},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ğ“iÎhJj'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'õ '},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷à]Ræ'},0.2,0.2,7,0,7,1,100,{'ĞœÃ[ÜiáG÷yÌ+&ßÊN'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'õUCèeğ'},0.8,0.8,4,0,7,1,100,{'Ğœ . ø +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÅDJÎh'},1.1,1.0,12,0,7,1,100,{'ĞœÃ[ÜiáGĞ‘ÿCŞ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'õ CKîJÔIÊCÙùGĞ£DJó'}}}},
}local i,bb={},{}for U,h in ipairs(cs)do
local G=#ap+1
ap[G]={G,h[1][1],h[1][2],h[2],h[3],h[4],h[5],h[6]==1 and 1 or h[6]==5 and 7 or 3,nil,h[11]}h[10].dep,h[10].class,h[10].seen=h[6],h[7],h[8]i[G]=h[10];bb[G]=h[9];ac.SLOT[G]=h[10].on
end
S.G,S.first=i,by
local ex={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local ee=#cs
cs=nil
local eg={{'Ğ•'},{'ú'},{'ı'},{'ş'},{'Ğ'},{'ı'},{'À'},{'÷ '}}function S.dep(G)return i[G]and i[G].dep or ex[G]end
local fG=ac.note
function ac.note(G)return bb[G]and y(bb[G])or fG(G)end
local function dI(t,o)if o.made and t.now>0 then for U,R in ipairs(t.items)do for U,w in ipairs(o.made)do if R==w then return true end end end end
end
local function cU(t)local dB=t.cells[1]
for P=1,6 do local V=p.near and p.near(dB,P)or nil;if V and p.W(V)~=nil then return true,p.W(V)==0 end;if V and p.stream and p.stream(dB,V)then return true end end
end
S.wet=cU
function S.stock(u,P,a1)local t,o=p.Cities()[u],i[P[1]]if not t or t.ghost or b.year<P[7]or(P[10]and b.year>P[10])then return 0 end
if o.here then return u%10==o.here and 4 or 0 end
if dI(t,o)then return 6+u%4 end
if t.class<o.class then return 0 end
local cY=p.Z(t.cells[1])local aZ=o.seen-(t.class==1 and 22 or t.class==2 and 6 or 0)if o.south then aZ=aZ+(cY==3 and 45 or cY==1 and-22 or 0)end
if o.zone and cY~=o.zone then aZ=aZ-40 end
if o.sea then local M,l=cU(t);aZ=aZ+(l and 45 or M and 10 or-35)end
if o.warm then local w=a1%12;aZ=aZ+((w>=4 and w<=9)and 25 or-35)end
if(am(u*97+P[1]*13,5,100)+am(u*89+P[1]*7,a1,100))/2>aZ then return 0 end
return 1+am(u+P[1],a1+9,4)+(t.class>=3 and 2 or 0)
end
local dC,gm=ac.initTownState,ac.unpackTownState
function S.restock(ah)local a1=cN()if ah.stock[0]==a1 then return ah end
local dy=dC(ah.cid)for U,P in ipairs(ap)do
local G=P[1]if i[G]then ah.stock[G]=S.stock(ah.cid,P,a1)else ah.stock[G]=x(ah.stock[G]or 0,dy.stock[G]or 0)end
end
ah.cash=x(ah.cash or 0,dy.cash);ah.stock[0]=a1;ah.dirty=true
return ah
end
function ac.initTownState(u)local ah=dC(u);ah.stock[0]=nil;S.restock(ah);ah.dirty=false;return ah end
c.mods.items_housing.initTownState=ac.initTownState
local fP=ac.localPrice
function ac.localPrice(...)return(c.F[5060]or c.cold(5060,function()return i,b,p,dI,x,fP,am,z end))(...)end
function S.payout(t,G)local P,o=ap[G],i[G]local g=ac.localPrice(t,P)
if not o then return x(1,F(g*0.55))end
if o.here then return x(1,F(g*0.8))end
local bg=o.n and S.w[G]and K(S.w[G]/o.n,0.2,1)or 1
return x(1,F(g*(o.keepPrice and 0.75 or 0.5)*(o.keepPrice and 1 or bg)))end
function ac.sell(...)return(c.F[5061]or c.cold(5061,function()return c,ap,S,ac,d,bm,b,p end))(...)end
local eT=ac.buy
function ac.buy(u,G,bq)local fQ=not bq and ac.canWear(G)local aI,fC=eT(u,G,bq)if aI and fQ then ac.tidy();b.err=d(ap[G][2],ap[G][3])..d('fËUEAORNFíy~[.')end
local o=i[G]if aI and o and not bq and o.n and(ac.bag[G]or 0)==1 then
S.w[G]=o.n
if o.start then J.fx(b.person,o.start,{})end
end
return aI,fC
end
function S.take(G)local h=ac.bag[G]or 0
if h<=0 then return false end
ac.bag[G]=h>1 and h-1 or nil
S.w[G]=h>1 and i[G]and i[G].n or nil
return true
end
function S.use(...)return(c.F[5062]or c.cold(5062,function()return c,ap,aQ,i,S,ac,aR,d,J,y,b,p,K,k,L,z end))(...)end
local function gi(G,bQ)if(ac.bag[G]or 0)>0 then return'bag'end
if i[G].home and bQ and(bQ[G]or 0)>0 then return'home'end
end
local function fw()local a,g=p.S(b.hero),b.person
if not a or g.housing=='none'or g.homeCid~=a then return nil end
local ah=bm.activeTownId==a and bm.activeTownData or bm.swapActiveTown(a)return ah and ah.locker
end
function S.bonus(ay)local h=0
for G,R in pairs(ac.bag)do if R>0 and i[G]then h=h+(i[G][ay]or 0)end end
return L(h,30)end
function S.has(ay)for G,R in pairs(ac.bag)do if R>0 and i[G]and i[G][ay]then return true end end return false end
function S.liking(G,d0)local o=i[G]return o.like and o.like:find(tostring(d0),1,true)and 2 or(G+d0)%5==0 and 0 or 1,ap[G][6]
end
function S.gifts()local Z={};for G,R in pairs(ac.bag)do if R>0 and i[G]and i[G].g then Z[#Z+1]=G end end;table.sort(Z,function(s,A)return ap[s][6]==ap[A][6]and s<A or ap[s][6]>ap[A][6]end);return Z end
function S.tip(u)local t=p.Cities()[u]
for U,P in ipairs(ap)do
local o=i[P[1]]if o and o.here==u%10 then return d('ûĞ‘ , : '..b.lower(P[2])..'. õ      ü.')end
end
end
local gl={}function S.week(g,aT)local bQ,an,aH=fw(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local t=p.city(b.hero)local a0,w=b.heat(b.hero),b.current()local V=b.Jobs and b.Jobs.current
for G=by,#ap do
local o=i[G]
local aD=o.k~='now'and gi(G,bQ)if aD then
local fH=not(o.hot and a0<24)and not(o.cold and a0>0)and not(o.hands and not(V and(V.load or 1)>=2))and not(o.water and not(t and cU(t)))and not(o.home and not bQ)if fH then
for e,m in pairs(o.wk or{})do an[e]=an[e]+m end
if o.craft and(o.craft[2]<=2 or I()%(o.craft[2]*7)<7)then aH[#aH+1]=o.craft[1]end
if o.bad and k(100)<=o.bad[1]then J.fx(g,o.bad[2],{});b.log(d('õÿ'),y(o.bad[3]))end
end
if aD=='bag'then
local fl=o.lose and k(100)<=o.lose[1]and not(o.lose.city and(not t or t.class<o.lose.city))and not(b.jailed and b.jailed())
if fl then S.take(G);b.log(d('õÿ'),y(o.lose[2]));if aT then aT.note=y(o.lose[2])end
else
S.w[G]=(S.w[G]or o.n or 50)-1
if S.w[G]<=0 then
S.take(G)b.log(d('õÿ'),d(ap[G][2],ap[G][3])..(o.dep==4 and d(':*HM×EAX×EÔ+.')or G and o.warm and d(': .')or o.dep==5 and d('fsuZÔ.')or d('fXZEØÁ.')))
end
end
end
end
end
g.mood=K((g.mood or 60)+K(an.mood,-5,7),0,100);g.stress=K((g.stress or 0)+K(an.stress,-7,5),0,100)if an.health>0 then T.heal(g,L(2,an.health))end
g.energy=K(g.energy+K(an.energy,-8,8),0,100);g.satiety=K((g.satiety or 50)+K(an.satiety,0,14),0,100)
local a=an.cash+(S.cents or 0)local d4=a>=0 and F(a)or-F(-a)S.cents=a-d4;g.cash=x(0,g.cash+d4)for e=1,L(2,#aH)do if T.craftLevel(g,aH[e])<45 then T.gainCraft(g,aH[e],1)end end
local a1=cN()for e in pairs(S.sold)do if tonumber(e:match('^%d+:(%d+)'))~=a1 then S.sold[e]=nil end end
end
local f4,fT=T.stepEnergy,T.illnessRisk
function T.stepEnergy(g,a)local B=f4(g,a);if(ac.bag[by+10]or 0)>0 then B=math.ceil(B*0.85)end;return B end
function T.illnessRisk(g,ay)local C,aA=fT(g,ay)local w=b.current()if(w==12 or w<=2)and((ac.bag[by+11]or 0)>0 or S.has('warmth'))then C=x(1,C-2)end
return C,aA
end
function S.used(...)return(c.F[5063]or c.cold(5063,function()return ap,ee,by,i,S,b,p,x,cN,am,z end))(...)end
function S.buyUsed(...)return(c.F[5064]or c.cold(5064,function()return c,ap,i,S,T,ac,d,bm,b,F,x end))(...)end
local function fZ(...)return(c.F[5065]or c.cold(5065,function()return ap,eg,i,S,T,ac,d,bm,y,b,p,F end))(...)end
local function bU()S.w,S.sold,S.cents,S.d,S.line={},{},0,1,nil end
c.reg('goods',{reset=bU,week_end=S.week,extra=function()local l={};for e in pairs(S.sold)do l[#l+1]=e end;return{w=S.w,s=l,c=z((S.cents or 0)*100)}end,setExtra=function(f)bU();S.w=f.w or{};for U,e in ipairs(f.s or{})do S.sold[e]=1 end;S.cents=(f.c or 0)/100 end,
screens={shop=fZ},})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,aR,T,J,aJ,cp,as=b.World,b.Know,b.Hero,b.Scene,b.Week,b.Jobs,b.Transit
local k=J.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local a7=25
local H
local function aK()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
H=aK()local j={}b.Band=j
function j.get()return H end
local dh={{{'øHÎCÌ&'},0,2100},{{'õJqH×'},0,1950},{{'ıVhiÃ'},1850,2100},{{'ı'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞiT*Ì'},1955,2100},{{'Ğ­H[èT'},1980,2100},
}local c4={{''},{''},{''},{''},{''},{''},{''}}local at={{''},{''},{''}}local ew={{'Ğ¢At~['},{'À&hOÊ'},{'÷ñÎPNL'},{'Ğœ+Îh&'},{'÷Ô+A&'},{'Ğ›ÎCDYå'},{'õeC&'},{'ìd]P~'},{'Ğ  '},{'ÀYÎPu'}}
local eH={{'À'},{'Ğœ'},{'÷'},{'ø'},{'Ğ‘'},{'÷'},{'õöÁ'},{'Ğ§'},{'÷'},{'À'}}
local eI={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local a8={{{'øBÙùF Ñ„u['},40,0,30,1,0},{{'şÑ„'},70,3,90,1,0},{{'ş'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}j.HALL=a8
function j.fame()local s,A=0,0
for e,t in ipairs(p.Cities())do if not t.ghost then s=s+(H.pop[e]or 0)*t.class;A=A+100*t.class end end
return A>0 and z(s/A*100)or 0
end
function j.rank(E)E=E or j.fame()return E>=60 and d('')or E>=35 and d('Á')or E>=15 and d('d [öPİO')or E>=4 and d('ÃÎCöù')or d('dríÉ[ö')
end
local function bG(g,h)return K(z(g),0,h or 100)end
local function bE(u,h)if not u or not p.Cities()[u]then return end
H.pop[u]=bG((H.pop[u]or 0)+h)if H.pop[u]==0 then H.pop[u]=nil end
end
j.addPop=bE
local function f1(u,h)local f,n=p.xy(p.cityHex(u))
for e,t in ipairs(p.Cities())do if e~=u and not t.ghost then
local s,A=p.xy(p.cityHex(e))local bI=(s-f)^2+(A-n)^2>(b.year>=1925 and 144 or 64)if not bI or b.Great and b.Great.mast()then bE(e,h*(bI and 0.15 or 0.3))end
end end
end
local function bR(h)for U,w in ipairs(H.m)do w.h=bG(w.h+h)end end
local function aX()return T.craftLevel(b.person,a7)end
local function bP()local l=aX()*0.5;local h=0
for U,w in ipairs(H.m)do h=h+w.s end
if#H.m>0 then l=l+h/#H.m*0.3+H.tie*0.2 else l=l+aX()*0.15 end
if b.Goods and b.Goods.has('music')then l=l+4 end
return K(l/10,0,10)end
j.level=bP
local function cF()local A;for U,l in ipairs(H.songs)do if not A or l.q*10+l.h>A.q*10+A.h then A=l end end;return A end
j.hit=cF
local function a3(h)local g=b.person;if g.energy<h+5 then b.err=d('øNWZG÷[JBXMó');return true end end
function j.start(aF,ah)return c.tx(function()H.on=true;H.name=aF;H.st=ah;H.day=I()if aX()<8 then T.gainCraft(b.person,a7,8)end
b.log(d('Ğœ'),d('õ   ù   û'..aF..'Â».'))
if b.Past then b.Past.add(d('À : û'..aF..'Â».'))end
return true
end)end
function j.rehearse(...)return(c.F[5066]or c.cold(5066,function()return c,H,a7,T,d,b,aJ,bG,k,bR,I,aX,a3 end))(...)end
function j.compose(...)return(c.F[5067]or c.cold(5067,function()return c,H,a7,T,d,y,eH,eI,b,aJ,K,k,I,z,aX,a3 end))(...)end
function j.people(...)return(c.F[5068]or c.cold(5068,function()return H,c4,y,b,am end))(...)end
function j.hire(w)if#H.m>=4 then b.err=d('õdßCÇHGĞ¨ÃRCÕNëÑ„.');return false end
if w.s>35+j.fame()and w.s>aX()+25 then b.err=d('û÷Pj? şÚê-&GşÚBEdßQü.');return false end
return c.tx(function()H.m[#H.m+1]=w;H.tie=x(5,H.tie-12);b.err=w.n..d('ÒLIPj.');b.log(d('Ğœ'),b.err);return true end)
end
local function cK(e,aA)local w=table.remove(H.m,e);H.tie=x(5,H.tie-10);b.log(d('Ğœ'),w.n..': '..aA);return w end
function j.fire(e)return c.tx(function()cK(e,d('ODJp.'));bR(-6);return true end)end
local bv={
{{'õ*H~CCÓGş-wWK.'},1},{{'Ğ¢öPÒFöDBMNPÃCR.'},1},{{'Àå*zopIÙG÷zPÒNt W .'},2},
{{'Ğ—J*MFŞæIEåó'},2},{{'ş-wXMëdGĞ•EÔ+WXMëÏEd.'},3},{{'ÀÙíOÊNrYéGÀXYé*OBeFŞÁ ó'},3},
{{'÷ÜJÁAzQfûĞÜCÄÒRZp?ü ÷.'},4},{{'ÀÚdWNGĞ—JÜMqÁFwÄWTNó'},4},
{{'Ğ¢öÒWjöGøÊ&CÉKÇFŞKö.'},5},{{'ÀLÄh*zÁW*àQ^GøBÁ DHíP*Ì&.'},5},
}local eh={{'Ğ‘DÅöFAH'},{'Ğœ+UïöFKYÔ'},{'÷'},{'ÀÚViÖ J^'},{'Ğ“àïö*Ìö'}}local ek={{'ÀY ~M ~^GĞ‘Ñ„NùB×ùNW ÚNMSt.'},{'øBK+RXC&wÉNfÇ=WÓ.'},{'Ğ§d sGÀXYéÒæó'},{'Ğ¥XFK^Ò[FK^ uAÊ.'},{'ÀöPGÛ*HDELMCHÑ„u.'}}
local bY={{'Ğ‘DOPBDCJ.'},{'Ğœ+U]G÷Ù^Gş-wïPÒuJ]D.'},{'÷YEKOZÔI^FwÏEJ.'},{'Ğ¨ÓíBEÇÚEBAj áJd.'},{'Ğ“àïö*Ìö DOZAÉVt.'}}
function j.halls(u)local t=p.Cities()[u];local ak={}for e,v in ipairs(a8)do if t.class>=v[5]then ak[#ak+1]=e end end
return ak
end
function j.crowd(u,e)local v,g=a8[e],H.pop[u]or 0
local bV=e==1 and 0.5 or K(0.3+g/100*0.8-(e-2)*0.07,0.06,1)if H.last[u]and I()-H.last[u]<28 then bV=bV*0.45 end
local t=p.Cities()[u]return x(3,L(v[2],z(v[2]*bV),z((t.live or t.pop)*0.25)))end
function j.play(...)return(c.F[5069]or c.cold(5069,function()return c,H,bv,a8,d,j,b,p,k,F,bP,I,z,a3 end))(...)end
function j.effect(s)local o,g=H.gig,b.person
if not o.hall then o.hall,o.air=K(20+o.p*5,5,70),60 end
local d3=bv[o.q[o.i]][2]==s
local v=({22,14,10+z(bP()),9+z(g.stats[5]*0.7),o.hall>=60 and 34 or 20})[s]local dl=({-28,16,-14,8,-26})[s]if not d3 then v=z(v/3)-2 end
if s==1 and o.prev==2 then v=v+9 end
if s==o.prev then v=z(v/2)-2 end
if o.air+dl<0 then v=-8 end
return v,dl,d3
end
function j.number(...)return(c.F[5070]or c.cold(5070,function()return c,H,bY,a7,ek,a8,T,d,j,y,b,p,aJ,bE,bG,K,k,F,x,bR,I,z,f1 end))(...)end
function j.record(...)return(c.F[5071]or c.cold(5071,function()return c,H,d,b,p,cF,bP,I,z end))(...)end
local function cV()return H.m[1]and H.m[k(#H.m)]end
J.ext.pop=function(U,m)local a=p.S(b.hero);for e in pairs(H.pop)do bE(e,m)end;if a then bE(a,m)end;return d('Ğ˜Ã]DIÅ ')..(m>0 and'+'or'')..m..'.'end
J.ext.band=function(U,m)bR(m);H.tie=bG(H.tie+F(m/2));return d('øDHhÅ ')..(m>0 and'+'or'')..m..'.'end
J.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return H,d,J,k,cK,bP end)J.ext.muz=function(g,m)T.gainCraft(g,a7,m);return T.craftName(a7)..' +'..m..'.'end
local function a5(g)if not H.on or not g.alive then return end
for a,m in pairs(H.pop)do local h=m>5 and m*0.985 or m-0.2;H.pop[a]=h>0.5 and h or nil end
local E,an=j.fame(),0
for e=#H.recs,1,-1 do local C=H.recs[e];an=an+C.q/100*(2+E*0.9)*C.w/40;C.w=C.w-1;if C.w<=0 then table.remove(H.recs,e)end end
an=z(an);H.roy=an;if an>0 then g.cash=g.cash+an end
for U,l in ipairs(H.songs)do l.h=x(0,l.h-1)end
if#H.m>0 and I()-(H.gigDay or 0)>0 then
local cG=999;for U,P in pairs(H.last)do cG=L(cG,I()-P)end
if cG>35 then bR(-4)end
for e=#H.m,1,-1 do if H.m[e].h<=10 then local w=cK(e,d('ÕİuùLVWË]GĞ£Á ÜÅ.'));b.err=w.n..d('ÍçCÉPj:@ŞÉEuùLV.')end end
end
if H.n>0 and I()>=H.next and not b.noEvents and not J.q[1]and not(b.jailed and b.jailed())and p.S(b.hero)then
local Z={}for U,e in ipairs(J.names())do local P=e:sub(1,3)=='bd_'and J.mark(e);if P and(not P.group or#H.m>0)and(not P.big or E>=8)and(not P.year or b.year>=P.year)and e~=H.sc then Z[#Z+1]=e end end
table.sort(Z)local e=Z[k(#Z)];local w=cV()if e and J.push(e,J.mark(e).group and{n=w.n,f=w.f,c=w.c}or{})then H.sc=e end
H.next=I()+21+k(21)end
end
b.Rules.add('gig',{'şù'},{'Ğ—BÇI^H OÚNIJfKÔíûĞ—Jü@YÆKAİOö.'},
{'Ğ—JrîÊNFÏENFAÑXR^LrUôÁÎİÊO^GĞ£~MFAuÒNPHCZGĞ‘DåCÌAX&öWZF+UÎCAOViPOÿöGĞ‘DOWOrC+U]hÁWZFKiWËUGĞ“àïö*ÌöÍLÏMfÚBJßCB60FuBtM.'},
{'Ğ§tÒCJPİuùFtÍçCUÏqàÄGşuZpIZ:R^LWiÁ=.'})local function fr(...)return(c.F[5072]or c.cold(5072,function()return b end))(...)end
local function dY(...)return(c.F[5073]or c.cold(5073,function()return H,b,K,F,fr,L,z end))(...)end
local function e5(...)return(c.F[5074]or c.cold(5074,function()return c,H,bv,eh,a8,d,j,y,b,p,cF,z,dY end))(...)end
local function f3(...)return(c.F[5075]or c.cold(5075,function()return H,d,j,ew,dh,y,b,dY end))(...)end
local function dU(...)return(c.F[5076]or c.cold(5076,function()return H,a8,j,as,p,I,z end))(...)end
j.routes=dU
function j.go(C)local g=b.person
if g.cash<C.cost then b.err=d('øBZNRŞ')..b.dollars(C.cost)..'.';return false end
cp.guardLeaveTown(p.cityHex(C.c),function()local aI,w=c.tx(function()g.cash=g.cash-(C.cost-C.tk.fare);return true end)aI,w=as.buyTicket(C.tk)if aI then if b.person.alive and p.S(b.hero)==C.c and b.screen=='place'then b.screen='band';b.filter=1 end else b.err=w or b.err end
end)end
local function av(...)return(c.F[5077]or c.cold(5077,function()return H,a7,a8,c4,at,d,j,dh,y,b,p,x,I,z,dU,aX,f3 end))(...)end
c.reg('band',{reset=function()H=aK()end,week_end=a5,extra=function()return H end,setExtra=function(f)H=aK();for e,m in pairs(f)do H[e]=m end end,
deal_cards=function(aL)aL[#aL+1]={H.on and'Â«'..H.name..'Â»: '..j.rank()or d('ĞœT:WyOIÅqÕÖİuùLj'),function()b.open('band',1)end}end,screens={band=av,gig=e5},})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,aR,T,J,aJ,aB,aQ=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local k=J.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local q
local function aK()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
q=aK()local j={}b.Street=j
function j.get()return q end
local function cJ(u)local t=p.Cities()[u or 0];return t and t.country or p.C(b.hero)end
local function a0(u)return q.heat[cJ(u)]or 0 end
j.heat=a0
local function bi(u,h)local a=cJ(u);q.heat[a]=K(a0(u)+(q.cop[u]and h>0 and z(h/2)or h),0,100)end
local function aF(h)q.rep=K(q.rep+h,0,100);if h>0 then b.Odds.xp(L(12,h*2))end end
j.name=aF
local function bh(g)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(g.inj and-12 or 0)+F(T.craftLevel(g,24)/4)+F(q.rep/8)end
local function bp()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function b6()local h=0;for U,w in ipairs(q.gang)do h=h+w.s end;return h end
local function fs()local h=0;for U,m in pairs(q.turf)do if m>=100 then h=h+1 end end;return h end
function j.title()local e=fs()return e>=3 and d('eIÙù')or e>0 and d('oÜeê')or q.rep>=50 and d('d y~Ç De]')or q.rep>=20 and d('  ')or q.rep>0 and d(' ')or d('DCÅğ')
end
function j.boss(u)local t=p.Cities()[u]local h=(q.dead[u]or 0)local bJ=y(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ş'}})[am(u*7,731+h,6)])local fE=y(({{'À'},{'ş'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[am(u*11,733+h,7)])
return bJ..' '..fE,12+t.class*14+(10-(t.d and t.d.safe or 5))*3+am(u,735+h,15)end
local function a9(u,eU,fe,eZ,bo)local a=b.Odds.caught(u,14+(bo or 0))if k(100)>a then return false end
aB.openCase(u,eU,fe,eZ,3);b.Politics.addFame(u,-5);return true
end
local function bs(B,fA)local g=b.person
if b.jailed and b.jailed()then return false end
if g.energy<B+8 then b.err=d('øNWZëCS.');return false end
if q.last==I()then b.err=d('øBÏ~ QMGĞ–Î VÇ*LÄ.');return false end
return aJ.spend(fA)end
local function bW(g,h)g.cash=g.cash+h;q.got=(q.got or 0)+h end
local function dH(aa,h)return x(1,z(h*({0,0.7,1,1.5})[aa+1]))end
function j.pocket()local u,g=p.S(b.hero),b.person
if not bs(8,60)then return false end
return c.tx(function()
q.last=I();q.jobs=q.jobs+1;g.energy=g.energy-8;bi(u,3)return b.Hands.gig('purse',{id='purse',c=u,lv=L(3,p.Cities()[u].class),dark=1,back='street'})end)end
function j.shoplift()local u,g=p.S(b.hero),b.person
if not bs(10,60)then return false end
return c.tx(function()q.last=I();q.jobs=q.jobs+1;g.energy=g.energy-10;bi(u,4)return b.Hands.gig('shelf',{id='shelf',c=u,lv=1,dark=1,back='street'})end)end
local function fa()local ai,aC=b.Gigs.ENDS,b.Gigs.NAMES
aC.purse,aC.shelf,aC.burgle,aC.big={'À '},{'ş  '},{'Ğ§Á '},{'Ğ¥ÿ'}
ai.purse=function(a,aa,o)if aa>0 then local h=dH(aa,3+k(5)+p.Cities()[o.c].class*4);bW(b.person,h);aF(1);return d('õ  ')..b.dollars(h)..d('q OÁT.')end
if a.quit then return d('Ğ—QEVÃIÄM=.')end
return a9(o.c,d('ş×[İO'),12,7,22)and d('õd XSAßDéFNW.')or d('ÛPJpIABÊJBÉyOJp.')
end
ai.shelf=function(a,aa,o)if aa>0 then
local h=dH(aa,5+k(5)+p.Cities()[o.c].class*5);bW(b.person,h);aF(1);b.person.rations=(b.person.rations or 0)+1
return d('õÿ   ')..b.dollars(h)..d('FAYdBáJdIó')..(aa==1 and a9(o.c,d('ş  '),16,8,-6)and d(' Ğ¥oPKZPCÙùGĞ‘NW.')or'')
end
if a.quit then return d('÷êBrËAîJdIñ].')end
return a9(o.c,d('ş  '),16,8,24)and d('Ğ£DéôLÕ@eGĞ‘NW.')or d('õdPòNGĞœNBVFÒhCàğ.')
end
ai.burgle=function(a,aa,o)if aa>0 then j.enter(o.k,o.c,aa,o.n);o.back='burgle';return d('ıñIXådGı^WM.')end
if a.quit then return''end
return a9(o.c,d('À '),25,9,4)and d('øBzPSWÔ+W Ñ„[ÁGĞ‘NW.')or d('÷yíBse ~yMSŞäYJ.')
end
ai.big=function(a,aa,o)return j.raid(o.k,o.p,aa,a)end
end
function j.mug()local u,g=p.S(b.hero),b.person
if not bs(16,90)then return false end
q.last=I();q.jobs=q.jobs+1;g.energy=g.energy-16
local l=k(5)q.mark={k=l,n=6+k(8)+p.Cities()[u].class*5+(l==2 and 14 or 0)}
J.push('st_mug'..l,{m=q.mark.n});b.screen='scene'return true
end
local b0={{{'şLWrÑ„StGÀzN ÏEÜÅFT ÁT.'},20,'bowler'},{{'Ğ“ÔKoP et*JF[ÌSGÀÁqeÊN=W Ñ„[.'},10,'top'},
{{'Ğ“ÅrCUGÀAÉKÿö=P*Lé.'},45,'cap'},{{'÷ÅBß^G÷XM*EÆdfûĞ¢ôh?ü'},15,'scarf'},
{{'úD]PUÎFÁPRÚWjWWy.'},60,'helm'},}for e,w in ipairs(b0)do
J.add({['st_mug'..e]={must=true,t={'À'},x=w[1],o={{{'ÀÏOÖe'},function()j.meet(e);return d('ÛPAÒU.')end,{'',''}},
e==4 and{{'ıuÃAhS@E^'},{mood=14,honor=2,satiety=25},{'ı^BuB[iZBdqÇJBSÁ*AdFÉDÌ.'}}or{{'À'},{stress=-2},{'ÀHæhqÉJFTWÏ~ÍPL.'}}}}})
end
b.Rules.add('mug',{'ú'},{'ıVÃADO*HæÏEEO OFt ÏEá.'},{'÷XMFwu@SNFAXCÆÑGĞ AHQfGúON=fduMCeG÷J Ëàğ:WCuGĞ›ÕN B:@LMCÅËGõLÎhXNßêÁ=RCÏêF× spM XPWZqU.'},
{'Ğ—áILÕİOfuÍÁFASíæNCÙM=PGÛA~fÁ*QÅ.'})local bv={{{'Ğ£RÏEHQ Åğ.'},{'úWXïqKÇZ=.'}},
{{'ú ON=fÿNFÚEKQ.'},{'úİÔM=ëÔÿÁïößÙù.'}},{{'úWJ Ëàğ.'},{'ú ïPjRD.'}},
{{'úè+UŞÕN B.'},{'Ğ•EÅíäJB T×ó'}},}local d8={{'Ğ¢VÈSÁ'},{'Ğ—duÖe'},{'÷Öu'},{'ıLÈÏEÅË'}}
function j.meet(e)q.mark=q.mark or{k=e,n=15};q.mark.k=e
q.m={k=e,n=q.mark.n,fear=0,rage=b0[e][2]//4,left=7,cue=k(4),v=k(2)}b.screen='mug'end
local bd={{'ĞµĞ¼Ñƒ','ĞµĞ¹'},{'Ğ£ Ğ½ĞµĞ³Ğ¾','Ğ£ Ğ½ĞµÑ‘'},{'Ğ•Ğ³Ğ¾ Ñ€ÑƒĞºĞ°','Ğ•Ñ‘ Ñ€ÑƒĞºĞ°'},{'Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµĞ³Ğ¾','Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµÑ‘'},{'ĞµĞ³Ğ¾ Ñ‡Ğ°ÑÑ‹','ĞµÑ‘ Ñ‡Ğ°ÑÑ‹'},{'Ñ Ğ½Ğ¸Ğ¼%.','Ñ Ğ½ĞµĞ¹.'},{'Ğ£Ğ¿Ğ°Ğ» Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»','Ğ£Ğ¿Ğ°Ğ»Ğ° Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»Ğ°'},{'Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ±Ñ€Ğ¾ÑĞ¸Ğ»ÑÑ','Ğ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»ÑÑ','Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¾ĞºĞ°Ğ·Ğ°Ğ»ÑÑ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ','Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ°ÑÑŒ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ'},{' ÑĞ°Ğ¼%.',' ÑĞ°Ğ¼Ğ°.'},{'Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ» Ğ½Ğ°','Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ»Ğ° Ğ½Ğ°'}}
for M in('ÑĞ³Ğ»Ğ¾Ñ‚Ğ½ÑƒĞ» ÑĞ¶Ğ°Ğ» ÑˆĞ°Ğ³Ğ½ÑƒĞ» Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ¿Ğ¾Ğ½ÑĞ» Ğ¾Ñ‚Ñ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ» Ğ¾Ñ‚Ğ´Ğ°Ğ» Ğ¿Ñ€Ğ¸Ğ½ÑĞ» Ñ€Ğ°Ğ·Ğ¶Ğ°Ğ» Ğ½Ğ°ÑˆÑ‘Ğ»'):gmatch('%S+')do bd[#bd+1]={M..'([ %.])',(M=='Ğ½Ğ°ÑˆÑ‘Ğ»'and'Ğ½Ğ°ÑˆĞ»Ğ°'or M..'Ğ°')..'%1'}end
bd[#bd+1]={'ĞĞ½ ','ĞĞ½Ğ° '};bd[#bd+1]={' Ğ¾Ğ½ ',' Ğ¾Ğ½Ğ° '}local function dA(l)if b.ru and q.m and q.m.k==4 then for U,g in ipairs(bd)do l=l:gsub(g[1],g[2])end elseif q.m and q.m.k==4 then l=l:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return l end
function j.mugOdds()local w=q.m;return K(62+z(bh(b.person)/2)+bp()-b0[w.k][2],15,92)end
local function fD(w,gg,ce)ce=dA(ce);w.over,w.win,w.say=true,gg,ce;b.log(d('ø'),ce);return true end
function j.answer(...)return(c.F[5078]or c.cold(5078,function()return c,d,j,b0,q,b,p,bp,a9,K,k,F,x,L,fD,aF,bh,I,z,bW,bi end))(...)end
local function fI(r,f,n,B)r.lines(f-15,n+34,30,22,3);r.box(f-15,n+34,30,22)r.path({f-B*9,n+4,f-B*2,n+14,f-B*3,n+26});r.path({f+B*12,n+6,f+B*2,n+10})r.limb(f+B*12,n+16,6,f+B*26,n-6,5,2)
r.shape(r.soft({f-18,n-4,f+18,n-4,f+15,n+36,f-15,n+36},2),2)for e=0,3 do local s=f-13+e*9;r.limb(s,n+2,4.6,s+(e-1.5)*2.4,n-28-({2,7,8,1})[B>0 and e+1 or 4-e],4,2)end
end
local function ff(...)return(c.F[5079]or c.cold(5079,function()return  end))(...)end
function j.hands(...)return(c.F[5080]or c.cold(5080,function()return ff,fI end))(...)end
local function e7(...)return(c.F[5081]or c.cold(5081,function()return d8,c,bv,d,j,q,y,b,F,dA end))(...)end
j.kit={can=bs,take=bW,warm=bi,caught=a9,name=aF,nerve=bh,armed=bp}local c2={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ş'},{'ø'},{'Ğ“Ñ„'},{'À'}}
function j.recruits(u)local ak,dK={},b.year*12+b.current()for e=1,3 do local Q=am(u*19+e,dK,#c2);local h=y(c2[Q]);local cE
for U,w in ipairs(q.gang)do if w.n==h then cE=true end end;for U,w in ipairs(ak)do if w.n==h then cE=true end end
if not cE then ak[#ak+1]={n=h,f=Q==4 or Q==6 or Q==9,s=8+am(u+e*5,dK+1,22),l=60,c=u}end end
return ak
end
function j.hire(w)local g=b.person;local cA=w.s*2
if#q.gang>=5 then b.err=d('ÀÇLEC]fB~& DY^RCKÿNÌ.');return false end
if q.rep<5 then b.err=d('ûĞÒİ?ü ÷[JBïŞGĞ•ESö@Sj.');return false end
if g.cash<cA then b.err=d('ìQéf')..b.dollars(cA)..'.';return false end
return c.tx(function()g.cash=g.cash-cA;q.gang[#q.gang+1]=w;b.err=w.n..d('ÒLIPj.');return true end)end
local ci={{{'Ğ›íöSO'},1,90,25},{{'À '},2,220,45},{{'Ğ‘'},3,520,70}}
local cu={{{'øöFLÕİå'},-10,0.8},{{'ıÁFèdTqDH'},12,1.15},{{'õ Ñ„iCoTQe'},0,1}}function j.big(...)return(c.F[5082]or c.cold(5082,function()return c,ci,d,cu,q,b,p,bs,I end))(...)end
function j.raid(...)return(c.F[6001]or c.cold(6001,function()return c,ci,d,cu,q,y,b,p,a9,K,b6,k,F,a0,x,L,aF,bh,z,bW,bi end))(...)end
function j.fight(...)return(c.F[6002]or c.cold(6002,function()return c,aB,d,j,q,b,p,bp,bs,a9,K,b6,k,F,x,L,aF,bh,I,bi end))(...)end
function j.bribe()b.Power.go({k='chief',back='street'})end
function j.income(u)local t=p.Cities()[u];local m=q.turf[u]or 0;return z(m/100*(6+t.class*11)*(m>=100 and 1.4 or 1))end
local function fi(g,s)if b.Odds.hit((b.Odds.run(62)))then return d('ÛÍJFKíÉuZ=ÜeGÀX^PLïp.')end;g.cash=x(0,g.cash-s.m);g.health=x(6,g.health-12);return d('ıÚòÆeßGúò')..b.dollars(s.m)..'.'end
local function eQ(g,s)if k(100)<=22+bh(g)+bp()then aF(2);local h=k(9);g.cash=g.cash+h;return d('ıØCQFNhoN=GĞ£RRÔI')..b.dollars(h)..'.'end
if k(100)<=4 then b.Body.die('crime',d('øEEXÈSÁGõRÁÍE')..b.dollars(s.m)..'.');return''end
g.cash=x(0,g.cash-s.m);return b.Body.hurt(g,k(2)==1 and'ribs'or'head',d('Ğ˜ÍEHGìò')..b.dollars(s.m)..'.')or d('Ğ˜ÍEHó')end
J.later('st_hit st_home st_ghost st_vend st_kid',115,function()return aB,d,q,J,b,p,eQ,K,b6,k,fi,x,L,aF,I end)local function bH(g)if not g.alive or b.noEvents or J.q[1]or b.jailed and b.jailed()then return end
local u,t=p.S(b.hero),p.city(b.hero)if q.ghost and I()>=q.ghost then q.ghost=nil;J.push('st_ghost',{});return end
if q.vend and I()>=q.vend then q.vend=nil;if u then J.push('st_vend',{})end;return end
if not u or t.ghost or not t.d or I()<(q.hit or 12)then return end
local aE=7-t.d.safe
if aE<=0 then return end
if g.cash>=4 and k(1000)<=z(aE*1.5*((q.turf[u]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
q.hit=I()+25;J.push('st_hit',{m=L(120,x(3,z(g.cash*(15+k(20))/100)))})
elseif(g.housing=='own'or g.housing=='rent')and g.cash>=10 and I()>(q.lock or 0)and k(1000)<=aE then
q.hit=I()+25;J.push('st_home',{m=L(90,x(3,z(g.cash*0.2)))})end
end
local function a5(g,aT)for a,m in pairs(q.heat)do local h=m-(cJ(p.S(b.hero))==a and 3 or 8);q.heat[a]=h>0 and h or nil end
if not g.alive then return end
local an=0
local cH=b.jailed and b.jailed()for u,m in pairs(q.turf)do
an=an+j.income(u)if cH or#q.gang==0 or p.S(b.hero)~=u then m=m-(#q.gang>0 and I()%14<7 and 0 or 1)elseif m>=100 then m=101 end
q.turf[u]=m>0 and L(100,m)or nil
end
for u in pairs(q.cop)do local a=b.Power.chiefFee(u);if g.cash>=a then g.cash=g.cash-a else q.cop[u]=nil end end
local bt=0;for U,w in ipairs(q.gang)do bt=bt+3+F(w.s/8)end
if cH then bt=0;for U,w in ipairs(q.gang)do w.l=w.l-1 end end
q.inc=an-bt
if g.cash+an>=bt then g.cash=g.cash+an-bt else g.cash=0;for U,w in ipairs(q.gang)do w.l=w.l-20 end end
for e=#q.gang,1,-1 do local w=q.gang[e];w.l=L(100,w.l+(q.inc>0 and 1 or-2))if w.l<=15 then table.remove(q.gang,e);local dR=k(3)==1;if dR then aB.openCase(p.S(b.hero)or w.c,d('ı]ÍÏEKS&T'),60,30,5)end
b.log(d('Ğ‘'),w.n..(dR and d('ßÁİW+VQSöqOîJPÁ.')or d('ßÁÍÕ*Hÿ&.')))end end
local u=p.S(b.hero)if u and not cH and not b.noEvents and a0(u)>=55 and k(100)<=a0(u)-45 then
aB.openCase(u,d('Ğ hAÄÚQSDØ'),80,25,3);bi(u,-30)local l=d('úàÊGÀ~ArDSFòA@Eê.');b.log(d('Àù'),l);if aT then aT.stopReason=l end
elseif q.rep>=10 and u and k(18)==1 and not J.q[1]then J.push('st_kid',{})end
end
local function av(...)return(c.F[6003]or c.cold(6003,function()return c,ci,d,j,cu,q,y,b,p,bp,b6,F,a0,bh,z end))(...)end
c.reg('street',{wire=fa,reset=function()q=aK()end,day_step=bH,week_end=a5,
extra=function()return q end,setExtra=function(f)q=aK();for e,m in pairs(f)do q[e]=m end end,deal_cards=function(aL)aL[#aL+1]={d('Ğ£ù: ')..j.title(),function()if q.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=av,mug=e7},
})
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,am=b.L,b.roll
local p,aQ,T,J,aJ,Y,D=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local i,ad,W,k=D.G,D.act,D.finish,J.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local j={}b.Gigs=j
local q={day=-1,n=0}function j.get()return q end
local function b9(h)return Y.has('eye')or Y.s(6)>=h end
local eq={{'MNÜN'},{'XMëOÊ'},{' '},{'XMëd'}}
i.purse={name={'Ğ§ '}}function i.purse.new(a,X)local h=3+(X>=2 and 1 or 0)+(X>=3 and k(2)-1 or 0)a.p={};for e=1,h do a.p[e]=k(3)end;a.p[k(h)]=4;if h>=5 then local e=k(h);a.p[e]=4 end
a.need,a.got,a.al,a.i,a.left,a.h,a.who=3+(X>=2 and 1 or 0),0,0,k(h),12+(Y.has('pick')and 2 or 0),{},k(9999)
a.h[1]=a.p[a.i]end
local function fk(a)a.i=a.i%#a.p+1;a.left=a.left-1;a.h[#a.h+1]=a.p[a.i];if#a.h>8 then table.remove(a.h,1)end
if a.left<=0 and a.got<a.need then a.quit=1;W(0,d('ÀzÁÒOÊhAÁİSÁPÃC o^.'))end end
function i.purse.draw(...)return(c.F[6004]or c.cold(6004,function()return d,eq,Y,y,b,ad,b9,W,fk,x,z end))(...)end
i.load={name={'À'}}local co={
{'fair_till',{'øBCBZ^'},{'Ğ¢iVíXBÆdqáZBj TGĞ§d@oÎ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'÷ÖQåë'},{'÷YFTQquFXihKÚNRCê.'},'load',180,22,1,21,{5,10}},
{'till',{'À~UÖTO'},{'şd HNFñFÏEUFŞuÒæCÉæN.'},'till',180,12,0.9,9},{'cart',{'ÀÚÅÖzù'},{'Ğ¥oWMFÑ„Á y+N.'},'load',150,22,0.9,21},
{'feast',{'Ğ ]ÖÆÊ'},{'÷eÜáFAÑ„ù×BA~oÒjêFXiWMNPd*t&^.'},'order',210,16,1,20},{'books',{'ÀHñÖNBàØ&T'},{'Ğ›Ø&rÊNFwÏEyÎÊNİXGşXWKU.'},'ledger',120,8,1,11},
{'key',{'úåIjéPV'},{'÷èFößÁPÃCR.'},'lock',90,8,0.9,3},{'lost',{'ø '},{'úÅJ]CçùE-w ÚeGĞ–UÒæFŞÏEC[Ù.'},'seek',120,14,0.8,8},
{'mow',{'÷ÔÖ'},{'Ğ›ÍçFHBeT.'},'field',180,22,0.9,8,{6,9}},{'fence',{'À^ÖÔ+'},{'Ğ§NñEViÇ O]CEGĞ“IYM.'},'truth',120,8,0.8,14},
{'pipe',{'ÀoÖÅPrJ'},{'õrJCEÿYXËGĞ¥oßCVMÒj å.'},'pipes',150,16,1.1,18},{'snow',{'Ğ ÕAHÊ'},{'ÀAY~ÎFzùßğ.'},'load',180,22,1,10,{11,3}},
{'cheat',{'şdBWN^'},{'û÷MhDHFê@Êh+U]FO&ùrKjüGĞ¥orÊN yAàj.'},'till',150,12,2.2,9,nil,{{'ú×rËQS'},16,14,7}},
{'cook',{'ÀOÖC&'},{'õİ&CYŞDÈUFtÍGøJÚVhoi*z+N sO.'},'ledger',120,8,2.6,11,nil,{{'À~Sí'},18,30,10}},
{'safe',{'õåIuiğWÑ„'},{'û÷Ñ„èGÀGşuiBæCÉVtü.'},'lock',120,12,3,3,nil,{{'õ'},22,40,14}},{'night',{'ø[rÅíÕRà]'},{'Ğ¯ÿAÁCATöGûĞ§düFViMôSVPİó'},'load',180,24,2.4,19,nil,{{'şuO×ê'},18,30,12}},
}j.JOB=co
local function cy(G)for U,V in ipairs(co)do if V[1]==G then return V end end end
function j.pay(u,V)return x(2,z((aQ.meanWeeklyWage(p.Cities()[u])or 20)/5*V[7]))end
function j.offers(...)return(c.F[6005]or c.cold(6005,function()return co,b,I,am end))(...)end
function j.take(...)return(c.F[6006]or c.cold(6006,function()return c,D,T,d,q,b,p,aJ,cy,x,I end))(...)end
j.ENDS,j.NAMES={},{}c.mods.street.wire()function j.title(a)local V=cy(a.gig.id);return V and y(V[2])or j.NAMES[a.gig.id]and y(j.NAMES[a.gig.id])or nil end
function j.done(...)return(c.F[6007]or c.cold(6007,function()return T,d,j,Y,q,y,b,cy,L,z end))(...)end
function j.leave(o)if D.kept then D.cur=D.kept;D.kept=nil end;b.screen=o.back or(p.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local c1={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'ÓIÕre'},truth={' Á'},pipes={''}}
j.GAME=c1
local function av(...)return(c.F[6008]or c.cold(6008,function()return c1,d,j,Y,q,y,b,p,F,I,z end))(...)end
local function bH()local a=D.cur;if a and a.gig and not a.stars and I()>=(a.day or 0)+1 then a.quit=1;D.finish(0,d('õtPFASEOJZÔIj.'));D.cur=nil end end
local function a5(g,aT)local u=p.S(b.hero);local t=u and p.Cities()[u]if not g.alive or not t or t.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and g.cash<6 and g.health>15 then
local h=x(5,z((aQ.meanWeeklyWage(t)or 20)*(0.3+Y.s(1)*0.02)))
g.cash=g.cash+h;g.energy=x(10,g.energy-12)if I()>=(q.poor or 0)then q.poor=I()+28;b.log(d('ÀÁÿ'),d('ıUÏRCáJÔGĞ ÅòÊu B')..b.dollars(h)..d('PR+SöGøB QNFÆRN.'))end
end
if g.cash<12 and g.health<45 and I()>=(q.bed or 0)then
q.bed=I()+35;g.illness=x(0,(g.illness or 0)-2);T.heal(g,22)b.log(d('Ğ‘ç&ùBÍ+Î'),d('÷Ô+AXSAdPÍÌQïö*JQGĞ›QİÇ^qDHáö.'))
end
end
c.reg('gigs',{week_end=a5,reset=function()q={day=-1,n=0}end,day_step=bH,extra=function()return q end,setExtra=function(f)q={day=-1,n=0};for e,m in pairs(f or{})do q[e]=m end end,deal_cards=function(aL)local u=p.S(b.hero);if u and not p.Cities()[u].ghost then aL[#aL+1]={d('À~OXğ:@ÔíÆÏ~'),b.go('gigs')}end end,
screens={gigs=av},})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,T,J,aJ,Y=b.World,b.Hero,b.Scene,b.Week,b.Odds
local k=J.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local j={}b.Ring=j
local q
local function aK()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
q=aK()function j.get()return q end
local at={{{'Ğ‘'},{'ÀLQğFquGĞ¦UÇÍDå.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'şVÁFsQFÃÎCOZGĞ¦UÇWZÎ.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘ArJ'},{'Ğ‘Õ*OZqÕPOGÀQÇPHFBñörÙù.'},{1.1,1,0.9},1,1.3,3},
}j.KIND=at
local ck={{{'÷  '},{'AFä&íÉM'}},{{'À ÷'},{'ÌMPÁFwKÁr Åğ'}},{{'À Ğ '},{'BÏEYöPCyAO['}},
{{'Ğ“ Ğ¢'},{'YMFK^ôwMNßêå'}},{{'ĞœS& Ğ–LV'},{'ëyBFuBÉM'}},{{'Ğœ Ğ¯'},{'TN=@CÆ'}},
{{'şù Ğ“'},{'eÊN=ÒFwJùr^R~Ç'}},{{'Ğœ Ğ“'},{'L+Ít oN='}},{{'Ğ§tu Ğ–SÕÎhĞœ'},{'äJ ~o OFdj'}},
}local da={{{'Ğ‘Dåhê'},{'÷ZÎhê'},{'Ğ—ÿ'},{'Ğ£'}},{{'Ğ—'},{'Ğ‘'},{'Ğ£'},{'õ'}}}local eJ={{'KJ=PLÁë]T'},{'X~M*EJE[s'},{'KJ éAAïÜYV'},{'KTÊN=qXMëÊAÅğ'}}
local function dL(E)return E.k==2 and da[2]or da[1]end
function j.foe(ay)local h=L(9,q.r[ay]+1);return h,ck[h],2+h*1.05+(ay==3 and 0.5 or 0)end
function j.prize(u,ay)local h=j.foe(ay);local gc=b.Civic.meanWeeklyWage(p.Cities()[u])or 20;return x(3,z(gc/5*(0.8+h*0.45)*at[ay][6]*(0.8+Y.s(5)*0.04)))end
function j.can(...)return(c.F[6009]or c.cold(6009,function()return at,d,q,b,p,I end))(...)end
function j.start(...)return(c.F[6010]or c.cold(6010,function()return c,T,d,j,Y,q,y,b,p,aJ,I,z end))(...)end
function j.think()local E=q.f
local a3=E.ebr<25
E.m=a3 and({3,3,1,4})[k(4)]or({1,1,2,2,2,3,4,E.ehp<E.meh*0.4 and 3 or 1})[k(8)]
E.tl=k(100)<=K(44+Y.s(6)*5+(Y.has('eye')and 12 or 0)-E.n*2,40,96)and E.m or k(4)end
local es={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local ed={7,13,-9,5}function j.act(...)return(c.F[6011]or c.cold(6011,function()return c,ed,at,d,j,es,Y,q,y,b,K,k,x,L,dL,z end))(...)end
function j.yield()if not q.f or q.f.over then return false end;return c.tx(function()return j.over(false,false)end)end
function j.over(...)return(c.F[6012]or c.cold(6012,function()return ck,T,at,d,Y,q,y,b,k,F,x,L,z end))(...)end
J.later('ring_fix',116,function()return d,Y,q,J,b,p,k,x,I end)
local function a5(g)if not g.alive or b.noEvents or J.q[1]or q.w<3 or I()-q.last>40 or not p.S(b.hero)then return end
if k(9)==1 then local h=15+q.w*4;J.push('ring_fix',{n=b.dollars(h),m=h})end
end
local d9={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local b8={}local function fd(...)return(c.F[6013]or c.cold(6013,function()return d9,c,b,F,x,L,z end))(...)end
local function eO(f,n,P,dP,dn)
local aw=dP+(dn and 10 or 0)+(P>0 and 100 or 0)local g=b8[aw]if not g then
g={};local h=0
fd(f,n,P,dP,dn,function(s,A,M,v,a)g[h+1],g[h+2],g[h+3],g[h+4],g[h+5]=s,A,M,v,a;h=h+5 end)b8[aw]=g
end
if b.dry then return end
for e=1,#g,5 do if g[e+4]==1 then b.ink(g[e],g[e+1],g[e+2],g[e+3])else b.cut(g[e],g[e+1],g[e+2],g[e+3])end end
end
local function fc(...)return(c.F[6014]or c.cold(6014,function()return c,ck,at,d,j,q,y,eJ,b,eO,F,x,dL,z end))(...)end
local function av()if q.f then b.screen='fight';return end
if next(b8)then b8={}end
local u=p.S(b.hero);local t=u and p.Cities()[u]if not t or t.ghost then b.screen='map';return end
b.header(d('Ğ‘'),d(' ')..q.w..d('ãrOUh')..q.l..(q.won>0 and d('ãPw')..b.dollars(q.won)or''))b.text(16,68,d('÷ ')..Y.s(1)..d('ãP]ÙØDI')..Y.s(2)..d('ã VáI')..Y.s(3)..d(' Â·  ')..T.craftLevel(b.person,24),448,17)
local n=94
for e,R in ipairs(at)do
local h,cV,X=j.foe(e);local aI,w=j.can(e)b.card(8,n,464,172);b.Face.who(14,n+8,0.72,{name='foe'..h..e,cid=1,fem=false,age=22+h*2,craftId=3})b.bold(104,n+8,y(R[1])..(q.ch[e]and d('ãPôtu')or d('ã DUI')..h..d('  9')),360,19)
b.wrapAt(y(R[2]),104,n+34,356,19,2)b.text(104,n+76,y(cV[1])..d(', ÿ ')..z(X)..d(' Â·  ')..b.dollars(j.prize(u,e)),360,16)if aI then
b.btn(14,n+106,222,58,d('õ'),function()j.start(e,0)end)local ah=x(2,F(L(b.person.cash,j.prize(u,e)*2)))
if b.person.cash>=2 then b.btn(244,n+106,222,58,d('÷  ')..b.dollars(ah),function()j.start(e,ah)end)end
else b.wrapAt(w,20,n+112,436,22,2)end
n=n+180
end
b.text(16,n+4,d('ÀE[s [MWZÎhêGĞ£Êó'),448,15)
b.bottom(b.back)end
c.reg('ring',{reset=function()q=aK()end,week_end=a5,extra=function()return q end,setExtra=function(f)q=aK();for e,m in pairs(f or{})do q[e]=m end;for e=1,3 do q.r[e]=q.r[e]or 0 end end,deal_cards=function(aL)local u=p.S(b.hero);if u and not p.Cities()[u].ghost then aL[#aL+1]={d('Ğ‘éFiBAArJ'),b.go('ring')}end end,
screens={ring=av,fight=fc},})
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d=b.L
local p,J,cp,Y,D,r,ax,_=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local i,ad,W,k=D.G,D.act,D.finish,J.dice
local function y(m)return d(m[1],m[2])end
local aP,aM,aU=math.sin,math.cos,math.pi
i.cut={name={'úù'},at={438,412}}_.add('cut',i.cut.name,{'ÀHÃAç]ELÕ*ÇIVfOÕQFOoÓFOIzoFsMFsM.'},
{'Ğ‘çİ]íSNW+öÿhGÀÔCBXåÊö=WÔftÍçCTSI^FtÍçCHA~M B~GøMCÆÔFAÄrDMCsGøMCÿÁ OFAÄ*LNCÏEMFBs Ôy~M=GìVPÏEÊ.'},
{'÷ZİuZpfç]RCÄLJG÷uİuZ=fu*HN=qLNWZPØCDGĞ§tÍçCZ áJÔFt ó'})
local al={{''},{''},{''},{''},{''}}local be={{'Ğ ÕÈæ'},{'Ğ  ù'},{'Ğ£: '},{'ìÖù'},{'ìÖæ'}}
local bC={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function i.cut.new(a,X)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=X,k(#al),100,0,{},2,2,17+X,0
for e=1,#bC do a.v[e]=0 end
a.s={}end
local function cz(a)local h=2;for e=1,#bC do if a.v[e]==2 then h=h-1 end end;return h end
i.cut.clamps=cz
local function dE(a)local h=0;for e=1,#bC do if a.v[e]==1 then h=h+a.s[e]*2 end end;return h+(a.sleep<=0 and 8 or 0)end
local function cP(a)local h=dE(a);a.blood=a.blood-h;a.lost=a.lost+h
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=d('Ğ‘ç]hXåÜàBAäZFYEAÿÁ.')end end
if a.blood>0 then return end
a.blood=0
if k(10)<=4 then if b.Politics then b.Politics.addFame(p.S(b.hero)or 1,-3)end;W(0,d('÷LùCá×VZÔGÛ@YESAİiiC^W*Jwç].'))
else W(0,d('ÀzÔIsåIOïqÈDÏGĞ‘ç]PZFÄÒæFŞÉO.'))end
end
function i.cut.step(...)return(c.F[6015]or c.cold(6015,function()return d,bC,b,k,W,cP end))(...)end
function i.cut.tap(a,e)if a.v[e]==1 then
if cz(a)==0 then b.err=d('úBsBsÇGÀLMC~oWÔFs Ôy~M=.');return end
a.v[e]=2;a.msg=d('ì@LM.')else a.v[e]=3;a.msg=d('À.')end
cP(a)end
local function fK(...)return(c.F[6016]or c.cold(6016,function()return ax,r,aj,aM,aU,aP end))(...)end
function i.cut.draw(...)return(c.F[6017]or c.cold(6017,function()return al,i,d,r,bC,be,y,b,ad,cz,aM,F,dE,L,cP,fK,aU,z,aP end))(...)end
i.tune={name={'Ğœ'},at={440,67}}_.add('tune',i.tune.name,{'ÀViÖS~öGúÆODÁ:W[JBAXFK^ÒCCAÿÁ ~[.'},
{'Ğ¨zAR^LjADÇ*E[İàjf1Rö*LØF2PeGìKMCAOGĞœæŞKXNIÿÁ O.'},
{'Ğ§NÁ ísTÊNİuùLGĞ‘Õ éqKîéPNÍÃÿó'})local bb={{'ı'},{'Ğ '},{'Ğœ'},{'Ğ¤'},{'÷'}}
function i.tune.new(a,X)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[X],0,0,{},1
local e=k(5);for Q=1,a.last do a.q[Q]=e;local l=k(4)==1 and 2 or 1;e=e+(k(2)==1 and l or-l);if e<1 then e=1+l elseif e>5 then e=5-l end end
end
local function fL()
for B=-1,1,2 do local f=240+B*222
r.shape({f-3,128,f,118,f+3,128,f,133},1,1);r.solid(f-3,135,6,20);r.shape({f-9,151,f+9,151,f+5,158,f-5,158},3);r.path({f,158,f,168,f-B*6,172})end
for e=0,4 do local f=54+e*93;r.path({f,136,f,356})end
r.box(22,130,436,228);r.box(17,126,446,237)
r.lines(8,120,464,6,2);r.box(8,116,464,11)r.lines(8,364,464,12,2);r.box(8,363,464,14)end
function i.tune.draw(...)return(c.F[6018]or c.cold(6018,function()return d,bb,r,y,b,ad,W,F,x,fL,z end))(...)end
i.quiz={name={'Ğ '},at={440,67}}
_.add('quiz',i.quiz.name,{'Ğ dÖÃLÒFy pKZpICS&.'},{'øMCÆ~]FK^ëÅÚfuAKUö=èÃjGĞ ^ [MWËFL+AZAsFŞÉ[pÔéGĞ§Á[èNí S&fpKU.'},
{'şÒçECVçÎFSES]GĞ§tèUCLÌéFt FBKCN[ùQhLUCuM=.'})local em={{'ÀÁ'},{'õ'},{'Ğ›'},{'ø'},{'Ğ¤'},{'Ğ'}}
local function dm(s,A)local f,n,az,m=(s-1)%3,F((s-1)/3),(A-1)%3,F((A-1)/3);return aj(f-az)+aj(n-m)==1 end
local function aN(aD,g)for e=1,6 do if aD[e]==g then return e end end end
local function cD(aD,M)local l=aN(aD,M[1])if M[2]==1 then return dm(l,aN(aD,M[3]))elseif M[2]==2 then return not dm(l,aN(aD,M[3]))elseif M[2]==3 then return l<=3 elseif M[2]==4 then return l>3 elseif M[2]==5 then return l%3==1 else return l%3==0 end
end
local function b5(aD,Z)local h=0;for U,M in ipairs(Z)do if cD(aD,M)then h=h+1 end end;return h end
i.quiz.content=b5
local function b7()local Z,aG={1,2,3,4,5,6},{};for e=1,6 do aG[e]=table.remove(Z,k(#Z))end;return aG end
function i.quiz.new(...)return(c.F[6019]or c.cold(6019,function()return b5,b7,k,cD end))(...)end
function i.quiz.swap(a,e)if not a.pick then a.pick=e;return end
if a.pick==e then a.pick=nil;return end
a.at[e],a.at[a.pick]=a.at[a.pick],a.at[e];a.pick=nil;a.n=a.n+1
if b5(a.at,a.w)==#a.w then W(a.n<=5 and 3 or a.n<=9 and 2 or 1,d('õCÇqö=@Å@ÅGøBÑ„XÚOÑ„A&wÉXñï=.'))elseif a.n>=14 then W(0,d('Ğ“áADòLÌQ=qADÇIİiiGĞ¢j  e.'))end
end
function i.quiz.draw(...)return(c.F[6020]or c.cold(6020,function()return i,em,d,y,b,ad,b5,W,F,cD,x end))(...)end
i.lock={name={'Ğ—'},at={440,67}}_.add('lock',i.lock.name,{'À~ÇIThÑ„ HŞELGõD×NëÃFAu ÿÁNqKLN.'},{'ÛLMCÑ„qYTCÏEÆ1F2 ZA3G÷VEK Ñ„^ÜViMFçEáJÔfûü 1 ZA2FûÅü 3 ZA4FûÏü 5qçGÀLÃONÌFAÑ„ßÁP&.'},
{'Ğ¥~İuQ= OFtPD×ÓPCÑ„:PdßQGĞ‘DCXHNFÿCSNó'})function i.lock.new(a,X)local h=2+X;a.a,a.s,a.on={},{},1
for e=1,h do a.a[e]=3+k(6);a.s[e]=0 end
a.left=h*3+4-X+(Y.s(3)>=7 and 1 or 0)+(Y.has('pick')and 2 or 0)end
function i.lock.push(...)return(c.F[6021]or c.cold(6021,function()return d,b,W end))(...)end
function i.lock.word(a,e)local P=a.a[e]-a.s[e];return P==0 and d('')or P<=2 and d('')or P<=4 and d('')or d('')end
local function eP(h)
local M=F(400/h)for e=1,h do local f=40+(e-0.5)*M;r.box(f-21,138,42,226)end
for B=-1,1,2 do r.ball(240+B*208,134,6,2);r.ball(240+B*208,366,6,2)end
r.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);r.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
r.slope(20,122,440,252,7);r.box(20,122,440,252);r.box(14,116,452,264)end
function i.lock.draw(...)return(c.F[6022]or c.cold(6022,function()return i,d,Y,r,y,b,ad,eP,W,F,x,z end))(...)end
i.safe={name={'÷Ñ„'},at={440,67}}_.add('safe',i.safe.name,{'Ğ‘DE[AApBÆpCANIÄÃAKçCV.'},{'øCÆSUqGĞ ^W@SUt áÁ=èNTfAA[MPL]CpEVt ^FCÙF~ÆJVQFí[MÒ[G÷çEKé áJÔFDçEVßNCÇféÒæCDM ~.'},
{'Ğ¥~ yÿCÆpqÆğGşuZpIEÚFT XåÙfDe sD×NPdßWÑ„.'})local bB,ch=16,6
function i.safe.new(a,X)a.left,a.i,a.t,a.bags=16-X+(Y.has('pick')and 2 or 0),1,{},0;a.a=k(bB)end
local function bq(s,A)local P=aj(s-A);return L(P,bB-P)end
i.safe.away=bq
function i.safe.listen(...)return(c.F[6023]or c.cold(6023,function()return d,bB,bq,k,W,x end))(...)end
function i.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=ch or a.left<=0 then W(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=ch and d('ÛÌAÁFêCÙË ûşdBsåü.')or d('÷eßCUSİöjFÚBK+&héßÁP é].'))end
end
local function gb(...)return(c.F[6024]or c.cold(6024,function()return r,bB,aM,F,aU,aP end))(...)end
function i.safe.draw(...)return(c.F[6025]or c.cold(6025,function()return ch,i,d,r,bB,b,ad,aM,W,aU,z,aP,gb end))(...)end
i.shelf={name={'Ğ›'},at={440,67}}_.add('shelf',i.shelf.name,{'õÇI*ZVôwKeCAÄA@ñGÛPôÁ^F@ñ.'},
{'øCÆÔ+ööİNËGúoP F~o  [GìzVÎİNğFXiCuPMFDSàAsåÊö yiGørtRp]FwuWSNW+öÿfKÁFKDM ZAyLÁ=GĞœuNBXÁ ÏEÆA~.'},
{'Ğ—jUPehO:P~ôLÕßDéGĞ§t@eCyFt ó'})local cr={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local di={{{''},1},{{' Ñ„'},2},{{''},3},{{''},5}}local function cg(a,f,n)local C=cr[a.m][n];return not C or f<1 or f>6 or C:sub(f,f)=='#'or n==6 and C:sub(f,f)~='D'end
local function d2(Q)Q=(Q-1)%18+1;if Q<=5 then return Q,1 elseif Q<=9 then return 6,Q-5 elseif Q<=14 then return 6-(Q-10),5 else return 1,5-(Q-15)end end
local function cd(a)local f,n=d2(a.o);local az,m=d2(a.o+a.d);local dv,dw=az-f,m-n;local ak={}if a.blind==0 then for e=1,3+a.seen do local s,A=f+dv*e,n+dw*e;if cg(a,s,A)or A>5 then break end;ak[s*10+A]=true end end
return ak,f,n,dv,dw
end
local function dZ(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local C=k(100);a.nx=C<=6+a.lv*4 and 3 or C<=16+a.lv*6 and 2 or 1
end
i.shelf.sees,i.shelf.wall,i.shelf.THING=cd,cg,di
function i.shelf.new(a,X)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=X,k(2),5+k(3),1,1,0,{},0,0,0,2+(Y.has('soft')and 1 or 0),0
a.x,a.y=cr[a.m][6]:find('D'),6
local bS,bI={13,33,43,63,23,53},{11,61,31,41,21,51}for e=1,2 do a.g[table.remove(bS,k(#bS))]=e end
for e=3,4 do a.g[table.remove(bI,k(#bI))]=e end
end
local function dX(a)local m,f,n=cd(a)if a.y==6 or not(m[a.x*10+a.y]or f==a.x and n==a.y)then return end
if Y.hit(K(6+(Y.s(3)-5)*4+(Y.has('soft')and 12 or 0),0,40))then b.err=d('úWXS*EÆdqJ EJÚ.');return end
a.seen=a.seen+1;b.err=d('ûĞ§-wÿN?ü Û OQzÊNC.')
if a.seen>=2 then b.err=nil;W(0,d('ûĞÒLIÄñt TÎüGĞ›ísådIÆLÁFÄPÓz.'))end
end
function i.shelf.go(...)return(c.F[6026]or c.cold(6026,function()return d,y,di,b,aj,W,cd,dX,dZ,cg end))(...)end
local function f8(...)return(c.F[6027]or c.cold(6027,function()return ax,r end))(...)end
local function fX(az,m)for e=1,5 do local t=e/6;ax.line({az+t,m+0.08,0,az+t,m+0.92,0})end
end
function r.board(M,v,ae)for e=0,M do ax.line({e,0,0,e,v,0})end;for e=0,v do ax.line({0,e,0,M,e,0})end
local s,A={ax.P(0,0,0)},{ax.P(M,0,0)};local B={ax.P(0,v,0)}r.path({B[1],B[2],B[1],B[2]-ae,s[1],s[2]-ae,A[1],A[2]-ae,A[1],A[2]});r.path({s[1],s[2],s[1],s[2]-ae})
ax.hatch(s[1],s[2]-ae,A[1],A[2]-ae,A[1],A[2]-ae+6,s[1],s[2]-ae+6,5)end
function i.shelf.draw(...)return(c.F[6028]or c.cold(6028,function()return i,ax,d,cr,r,b,aj,ad,W,F,cd,fX,dX,dZ,f8,cg end))(...)end
_.add('till',i.till.name,{'ıÈêÒ]FÁrËQSr.'},
{'÷ñ ùUBAçEJGøCÆuNqğFuAÓëZØGĞ§tèUCuNFt ó'},{'úíWêCKM@SFCAÇ.'})
i.till.at={440,67}local c_={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function eW(...)return(c.F[6029]or c.cold(6029,function()return c_,b,aM,aU,z,aP end))(...)end
local function eX()for e=0,3 do for R=0,2 do r.box(384+e*17,168+R*13,11,8)end end
r.box(388,132,60,18);r.box(380,126,76,28);r.shape({374,220,380,158,456,158,464,220},2);r.lines(364,222,104,12,3);r.box(364,220,104,16)r.shape({182,236,190,222,226,218,234,236},3);r.path({196,221,200,208,216,206,220,219})r.lines(8,238,464,10,2);r.box(8,236,464,13)
for e=0,5 do r.box(16+e*76,340,68,14)end;r.box(8,334,464,26)end
function i.till.draw(...)return(c.F[6030]or c.cold(6030,function()return c_,D,d,r,y,b,ad,eW,eX,F end))(...)end
local function fn(...)return(c.F[6031]or c.cold(6031,function()return r,F,z end))(...)end
_.add('seek',i.seek.name,{'øAFBtPdrJGúŞMP ~]hİNé.'},
{'øMCÆNËFAKM=ÒÙíôp^:WçEV@E[~ğFMPñF&qéFŞÉ[pÔéGĞ¢Ùí1 [MfÿMCWÔ+hNG÷OMCCÙğFANé á×N=èJ.'},
{'ÀHİuQ=:RÁİ-wÅGĞ§tèUCäFt ó'})i.seek.at={440,67}function i.seek.draw(...)return(c.F[6032]or c.cold(6032,function()return D,cp,d,r,b,ad,k,F,fn end))(...)end
_.add('pipes',i.pipes.name,{'ÀHÃAÙ&ö XP~BBEÄ~BOB&.'},{'øMCÆËéFAurñÁ=GşA+oö=İO.'},{'Ğ›&WdfXVGĞ§tèUCKeVFt ó'})
_.add('lathe',i.lathe.name,{'÷ÇI sXVAHŞDçFçEï].'},{'Ğ“Å*H~W&Nè]FDhJFAyBÓIöG÷[JBÅF OLBáe].'},{'÷ÇIÙCS pOM.'})
_.add('order',i.order.name,{'ÀViÖsî*EjÇFÒ^ CKó'},{'ÀHMCpéF[MCûìKZüFK^POCTAEKË.'},{'úAMöGĞ‘ÕRPNÍÃÿó'})
_.add('truth',i.truth.name,{'øAÚFwÁ.'},{'÷VBOÄRCKÇ@ÅW@Å^GĞ˜ÿMCÚFAVBöPtWpFA[MCÆÏ.'},{'ıCDiAKGúoMCÉÚFA[DÿhÁ.'})
_.add('purse',i.purse.name,{'ÛÓISÁFKíäæWXMP@Åö Deï.'},{'õ ~M*EÅFAÅriN=GÀ[öêFsKMCKéqMFÚBuRCXMëd.'},{'À~UCEEO:PdrJGĞ¢OÊ*zÁ OfSÁßJ.'})
_.add('escape',{'À'},{'ÀLAiFyO=@EñÁA DUqLSÕGøBÑwïŞB~.'},{'øMCÆÔ+ööİNË:P ÁFAOWoÓ= AAdVGĞ‘SCÔÿUEdGşÃjAKUİNğFXiCÇë+öÿt ~fBÉDGĞ—BÿTAPdRCMFBdVPMGúWXMëNË*L+Wy.'},
{'ÀJpI  ZAdV^:@irÇ*EØGıEONBzùÈ~V.'})local ai={}b.Escape=ai
local aC=7
ai.N=aC
local function cf(s,A,t)local h=A-s;t=t%(2*h);return t<=h and s+t or A-(t-h),t<h and 1 or-1 end
function ai.light(B,e,t)t=t+B.o[e]if e==1 then t=t%12;if t<3 then return 2+t,2 elseif t<6 then return 5,2+t-3 elseif t<9 then return 5-(t-6),5 else return 2,5-(t-9)end end
return(cf(2,6,t)),B.row
end
function ai.guard(B,t)local f,P=cf(1,aC,t+B.o[3]);return f,B.gr,P end
function ai.seen(B,f,n,t)if not B.box[f*10+n]then for e=1,2 do local s,A=ai.light(B,e,t);if aj(s-f)+aj(A-n)<=1 then return e end end end
local s,A,P=ai.guard(B,t)return A==n and(s==f or s+P==f)and 3 or nil
end
function ai.solve(...)return(c.F[6033]or c.cold(6033,function()return ai,aC end))(...)end
function ai.new()local B
for e=1,40 do
B={x=1+k(2),y=aC,t=0,gx=2+k(4),o={k(12),k(8),k(12)},row=2+k(3),gr=3+k(2),box={},left=0+(Y.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if B.row==B.gr then B.row=B.row==3 and 5 or 3 end
for U=1,7-e//10 do local s,A=k(aC),1+k(aC-2);B.box[s*10+A]=1 end
if not ai.seen(B,B.x,B.y,0)then local h=ai.solve(B);if h and h>=9 then break end end
b.pause(1)end
return B
end
function ai.go(...)return(c.F[6034]or c.cold(6034,function()return c,ai,d,aC,b,aj end))(...)end
local cl,cm,ez,eA=32,19,240,198
local function gk(...)return(c.F[6035]or c.cold(6035,function()return ai,ax,aC,r,aj end))(...)end
local function e2(...)return(c.F[6036]or c.cold(6036,function()return ai,cl,cm,d,aC,ez,eA,r,_,b,gk end))(...)end
c.reg('play',{screens={escape=e2}})_.add('fight',{'Ğ‘'},{'÷JÖL&íZAIL+AKCÁ OV.'},{'ÀEKC]FwuWSN:*E[s [MWZÎhêFÅAÜÅAsÿMGøBZÎhXCu^FÆsÿMÒLUt ZADåßêHGĞ¢ÁCêåWÑŠ+ö@&FÕRÏEöWà.'},
{'÷ZİuZp:RTÓG÷Q=èæ]FŞÕ*zs.'})function r.hall(...)return(c.F[6037]or c.cold(6037,function()return r end))(...)end
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,r,ax,_=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local i,W,ad,k=D.G,D.finish,D.act,b.Scene.dice
local function y(m)return d(m[1],m[2])end
local cj={{{'Ğ EKCÍ×'},{{'ìiSÔIôNñF@ÇIL.'},{'Ğ‘× DB ğF~ QJ.'},{'Ğ¢ZAöRFEON.'},{'÷iSAKğFUAAå.'},{'ÀIğ[FùSS.'},{'øwÉKDOJfpI[Tïó'}},
{3,{'ÀXZAt CHF Ã.'}},{4,{'÷iSAKğFUAAY~ùWP~.'}},{5,{'ÀIL[FZdIT@U.'}}},
{{'Ğ®ZFjNíÜN'},{{'Ğ ~Z=P 1890Ü~PWtCS&T.'},{'õWtINrÁP Y.'},{'õ 1908ßJßM=FtÍEÔt[ùQ.'},{'õ 1914 UZ=ëMS&ùó'},{'õ 1920ßR HZdI.'},{'õ 1930 XNZWeJNó'}},
{2,{'õWtIN éuZß&ñMN.'}},{5,{'õ 1920 @IÄBj.'}},{6,{'õ 1930 XNZ DYNó'}}},{{'øà[ëå'},{{'Ğ BFKÆÓH.'},{'õÕAÆFÁRCOD.'},{'Ğ‘@UùQFCùS.'},{'÷ñ ÿğF& TO.'},{'ÀoİàVÿ Ğ¤^oFÕÄ.'},{'ì*ZÎ.'}},
{1,{'Ğ BFKÆä N^.'}},{2,{'õÕAÆFÁİS.'}},{3,{'Ğ‘@UùQFùSPCz[ùQ.'}}},
{{'ÀHéYWyO& Esi'},{{'úåArUFzAÇISV.'},{'Ğ—BVhsi:Wt.'},{'ÀH:@ØFuAÓß sO.'},{'õL=RN.'},{'şOÖZA SÁÎ.'},{'ìåAôd@FCÄ.'}},
{2,{'Ğ—BVhsi:*Ç[ùQ.'}},{4,{'õLJpICÇ.'}},{6,{'ìåAÒX CUF@=IÓO.'}}},{{'À '},{{'şyàFÇIN.'},{'ĞœDIe[FÕ*ÇU.'},{'øÚôNFCKVÎ.'},{'õ*H^Ü~*oÌBLÁT.'},{'Ğ‘M=ÜhAğ.'},{'õMèYéFe [NWj.'}},
{2,{'ĞœDIe[F=ÍS.'}},{3,{'øÚôNFKVÎPCÃ.'}},{4,{'ıÊùÈNRsPZBK.'}}},{{'Ğ dp&CH~'},{{'ú~PPÔtIÓO.'},{'ÀLÊ Dí@=FKd.'},{'õOPrUFy+.'},{'Ğ¢NPÒAdB.'},{'şu[P ÃIL.'},{'øö*H~WMß*zJ.'}},
{2,{'ÀLÊ DíWtIÓOFKd.'}},{4,{'Ğ¢NP ~o[ùÈÓO.'}},{6,{'øö*H~ DMP Ì.'}}},
{{'Ğ ù ÿ@ DYV'},{{'øÕÈTDq.'},{'Ğ—JÖ~FKDÖÆÚu.'},{'şÚBsğMFKYM.'},{'õÖdëJ^ Úó'},{'÷ÇIAÈKDÇ.'},{'À~ÈiFEN].'}},
{2,{'Ğ—JÖ~FIÉM.'}},{3,{'şÚBjÁNFKYM.'}},{6,{'À~ÈBd@EÊğ.'}}},{{'úÁR]EDe'},{{'ìDZP@=IL.'},{'õr]IJWVFspJ.'},{'õ@ByÁWàFjAùS.'},{'õôNCZôF~o.'},{'õ ÃIOS.'},{'õWtIÓBJWU.'}},
{3,{'õ@ByÁWàFÉDÊWEDà.'}},{4,{'õôNCZôF~oFHÁ.'}},{5,{'õÒAdB]ASEYùó'}}},
{{'Ğ—ÿ'},{{'Ğ¯FĞœQhĞ˜F O^ßó'},{'ı^ áö D@L.'},{'÷èàfuBÏEJ.'},{'Ğ§dPïËFuAÿÁ Ó.'},{'÷yËR^fuBMWj.'},{'À~pJ*AWNS.'}},
{1,{'Ğ¯FKÎhĞœQhĞ˜FWj.'}},{3,{'÷èàfÁßèURNqÉ.'}},{6,{'À~pJ*AWNSF ~]Ãó'}}},
{{'ìíÆyNU'},{{'õSÔ+@@Ø.'},{'şYÁ@ÊFÁSÒæCÊ.'},{'ÀL+&hÅMFs&hÅM.'},{'Ğ¢i ~oFŞe.'},{'ÀHñUëiCWÔ+^.'},{'÷Ô+ eqäM ÿÁ.'}},
{2,{'şYÁ@ÊF~ŞRÒNó'}},{4,{'Ğ¢iBNFOXN XÙ].'}},{5,{'Ğ•ÿÁRCKDHUFÕMPeh~.'}}},}D.DOC=cj
local el={{'Ğ‘'},{'Ğ¯ÿ'},{'Ğœ'},{'Ğ‘'},{'Ğ§'},{'Ğ¨'}}i.ledger={name={'ø '},at={440,67}}_.add('ledger',i.ledger.name,{'øFwÉFÆT^ ÒÁ DYV.'},
{'ıËUf~ÆDHíKMW áJÎAZAEOÄW^G÷à:WÔMCÿAÆKTFRà]h~ÆDHíÁGĞœğ:*ÇI~[Vq~ÆKSTGøMCÆFwÉ.'},
{'úo*H*HDÇFeRN.'})local function dW(...)return(c.F[6038]or c.cold(6038,function()return cj,k end))(...)end
function i.ledger.new(a,X)local s={1,2,3};a.kind={}for e=1,3 do a.kind[e]=table.remove(s,k(#s))end
a.lv,a.i,a.miss,a.z=X,1,0,a.z;dW(a)
end
local function eN(a,e)return ad(function()if e==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;W(a.miss==0 and 3 or 2,d('õCA[UGúÆBT DOFwÁ XSAáM.'))else b.err=d('øÙG÷+öÿhDY.');dW(a)end
else a.miss=a.miss+1;b.err=d('Ğ—ÌIÁPL].');if a.miss>=2 then W(a.i>1 and 1 or 0,d('Û pOZAñ]GĞ¢LIé@ó'))end end
end)end
local function cb(...)return(c.F[6039]or c.cold(6039,function()return r end))(...)end
local function f2(...)return(c.F[6040]or c.cold(6040,function()return r end))(...)end
function i.ledger.draw(...)return(c.F[6041]or c.cold(6041,function()return cj,el,d,r,y,b,eN,F,cb,f2 end))(...)end
i.scale.at={440,67}_.add('scale',i.scale.name,{'úLÖïÎPÌrHTFAOs.'},{'Àeé MëØhGõ&@CeAf Øh æM=İrHËqKÚN tF*OØPDÁRäGøMCÆö ÿÁ OFAuBñÁ=PİeË.'},
{'õÌ jLAH]:PGĞ§t@JCX ùFt CTDØ.'})local dk,dj={22,27,33,40},{24,31,39,48}local function ge(f,o,e,l)local M,v=dk[e]*l/2,dj[e]*l;local h=M*0.4
r.box(f-M*0.62,o-v*0.5,M*1.24,v*0.36)r.shape({f-M,o,f-M,o-v*0.58,f-h,o-v*0.68,f-h*0.7,o-v*0.8,f+h*0.7,o-v*0.8,f+h,o-v*0.68,f+M,o-v*0.58,f+M,o},1)r.ball(f,o-v*0.9,h,1,v*0.12)end
function i.scale.draw(...)return(c.F[6042]or c.cold(6042,function()return D,d,r,y,b,dj,dk,aj,ad,K,W,F,L,ge end))(...)end
_.add('field',i.field.name,{'ÀHACy~ÎCNğFAÆ~ïRCD@Ê.'},
{'Ğ ^jAKTs]FËBæŞÓGõrCÄéh ÁFBjAáö=ÍeGõÜeCÓrVCÿğGøQCÆ+ÿöİNËPOÿNëGıLFÅq^By~Ç.'},
{'ÀHAÁfXVGĞ§tèUCØOÿJpFt GìAÒ:PLMÌIZAáC.'})local cl,cm=46,32
function i.field.draw(...)return(c.F[6043]or c.cold(6043,function()return D,cl,cm,ax,d,r,b,aj,ad,W,F end))(...)end
i.load.at={440,67}_.add('load',i.load.name,{'Ğ£ÕACÿABTs]CpEV.'},{'øMCÆÿFAuPD×NëzùGøMCÆÏEÆzùFAuPLÁ=PEiGĞ‘çC+SBzùRCLÁFKÑ^rOCÿAFyP T^ CKAÉáJÔIÃ.'},
{'Ğ£æZpI fÃÿGÀ[yZ= Ù&h:WÁGĞ§wáJÔIKCÏFÕÓ@Åó'})function i.load.new(a,X)a.trips,a.trip,a.w,a.on=X==1 and 2 or 3,1,{},{}
a.cap=70+k(6)*5;local f0=({4,2,1})[X]or 2
local aY={}for U=1,a.trips do
local h=2+k(2);local bg=a.cap-k(f0)+1
for e=h,2,-1 do local s=x(8,L(bg-8*(e-1),z(bg/e*(60+k(80))/100)));aY[#aY+1]=s;bg=bg-s end
aY[#aY+1]=bg
end
while#aY>0 do a.w[#a.w+1]=table.remove(aY,k(#aY));a.on[#a.w]=0 end
end
local function eY(f,o,l)local w=l/2;local B=x(4,z(l*0.12))r.box(f-l*0.3,o-l*0.66,l*0.6,l*0.32)r.path({f-w+B,o-B,f+w-B,o-l+B});r.path({f-w+B+5,o-B,f+w-B,o-l+B+5})
for e=1,3 do r.path({f-w+B+(l-2*B)*e/4,o-B,f-w+B+(l-2*B)*e/4,o-l+B})end
r.path({f-w+B,o-B,f+w-B,o-B,f+w-B,o-l+B,f-w+B,o-l+B,f-w+B,o-B})r.box(f-w,o-l,l,l)end
local function gf(f,n,C)r.ball(f,n,5);for e=0,5 do local s=e*math.pi/3;r.ball(f+math.cos(s)*11,n+math.sin(s)*11,2)end
r.ball(f,n,C*0.5,2);r.ball(f,n,C*0.6,2);r.ball(f,n,C,1)end
function i.load.draw(...)return(c.F[6044]or c.cold(6044,function()return d,r,b,ad,eY,W,F,x,L,gf end))(...)end
i.dx.at={440,67}_.add('dx',i.dx.name,{'ÛÈç]EA[ÈYÕ.'},{'Ğ‘ç]hJN=FÄWOÊNCZAÔQzÊNGşhXN@Á ~o*z[FAurêNP spGõäVèJG÷OØ&ÜViMFTğCz[A ThYÕ&GşÚBKÁF[MCûÀáÖ]ü.'},
{'ı] DÇ ~o OGĞ§tèUCK[yZÔIØäVFtPCDLDØ.'})local a6={{'ı '},{'Ğ˜ '},{'Ğ“CYM X?'},{'õÁ '},{'÷ ûü'},{'Ğ§wÄ S?'}}
local bl={{{'ıGĞ ×CBÑwUÏRCJ.'},{'÷MFDM? Ğ­wÉFÑwÓz.'},{'úŞèUW@NDBÉÒ DM.'}},
{{'Ğ¥Y~ÎhTGĞ¯ ÏFTN=FÚS.'},{'Ğ©X]GĞ˜ôF]?'},{'Ğ“O&ßCäM=RÅ.'}},{{'øGĞ©XŞç.'},{'Ğ! õXÒÓFOÊFTÜØ.'},{'À~ æFwYÁ M.'}},
{{'Ğ yOŞLSÁ?'},{'ĞœÓ[ TT-GĞ­w@æö?'},{'Ğ‘+[F=PèU.'}},{{'Ğ--GĞœÚqHó'},{'Ğ-..GGĞ“XÈç].'},{'Ğ..GĞ¢jÍwS^*pJ.'}},
{{'şPfÿFTBAÁğ.'},{'õLBzGşOÄFİOoË.'},{'úAzGĞ‘çC&ÏEÉN=.'}},
}local bb={{{' '},{'zPÜÅ'},{'  ù'}},{{' '},{' '},{' '}},{{' '},{'çŞOÊ'},{'çŞK æ'}},
{{'HIRi'},{''},{'JESs'}},{{'iEy]'},{'iEO]'},{' Á'}},{{'Ã TP'},{' '},{'Ã ~Az'}},
}local eC={{{'ıéiFUÒN@UIw*Fw*HÅ.'},{'Ğ§öFTöFÔ+AMöP.'}},{{'Ğ–XFéiGĞ¢jÍwSIö.'},{'øIÉJFSqJ X.'}},
{{'÷ZRNGøBehÑr&öI@BzÁ.'},{'øÏEÉYMFŞT-wÕó'}},}local eD={1,1,1,2,2,3,2,3,3,1}function i.dx.draw(...)return(c.F[6045]or c.cold(6045,function()return a6,D,d,bb,eC,r,bl,eD,y,b,ad,k,W,F,cb,x end))(...)end
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d=b.L
local p,T,J,as,Y,_,aJ=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local k,bD=J.dice,b.Sky
local function y(m)return d(m[1],m[2])end
local O={cur=nil,film=nil}b.Way=O
local bx={foot={{{'Ğ¢SÏBÚJBdGõ&ùBN=fû÷pFÁ OŞYÈË]ü.'},{{'÷'},{t=-20,e=8,m=5},{'úèYJPö@eGøEÉ~o.'}},{{'ÀHpIj^'},{m=2},{'Ğ¢SÏBådIBKe^GĞ§LÕôdP Á yÚJ.'}}},
{{'ĞœáôLÕ Å*HJZ=GúDJdI~ÆÔíA-w[pIûLMü.'},{{'À '},{},{'ıLMGĞiRpAJFwpJ.'},{3,62},{h=-4,st=5,t=20},{'ıLJGıEdGÛWMÌIANCy ió'}},{{'Ğ˜ÈH'},{t=40,e=-5},{'Ğ‘HRBeÊGÛ AB.'}}},
{{'øD@ØGĞ˜ÓWÙ^@ÅŞAXÇëÊWË.'},{{'Ğ˜AEAXNIÜàs'},{m=6},{'úAKZFwP@Åö Deï.'},{5,50},{rob=30,st=12},{'Ğ“àBrOZpGşSÁÍçó'}},{{'Ğ‘ÈLÕr'},{e=-10,t=15},{'ıÚuÇIEXCuAÉDJ:WKAVó'},{2,68},{rob=30,h=-5,e=-10},{'ıÚòPeheGõLïAË.'}}},
{{'Ğ£@eAuGøFÌAÉMÈÙAûü.'},{{'øOI TÎ'},{s=12,r=1},{'şpGĞ—QE].'},{3,70},{s=6,h=-3,m=-3},{'Ğ¢ÙíÉJGĞ£ oBAyíÃ.'}},{{'À '},{m=3},{'Ğ˜-BLBdrJZ.'}}},
{{'Ğ¢BÏBÆeFALÊ TrJBŞBe&.'},{{'ÀLÈK@L^'},{t=45,e=4},{'À~@L^ßCDAsùqKJuGÀ~op.'}},{{'Ğ˜FÉÎ'},{h=-4,st=3},{'øCÎGøEOéÙ.'}}},
{{'÷ÅíÌÁ@CioqSNPFwhÏ.'},{{'À'},{t=25,e=-6,s=25,m=8},{'õİi[ÍAğGøiZBH^FæCÌD.'}},{{'ÀeQ='},{},{'ûĞ—ePjüFîJBuBßÁ^.'}}},
{{'÷+ëeCCAİÚGşDPL+AMÙ.'},{{'Ğ“ '},{m=5},{'şDßÙG÷ßR îJ= e.'},{5,64},{h=-10,st=12,hurt=1},{'ÀÌRCKOZdGúZpIJ.'}},{{'ú '},{t=35,e=-6},{'õrCEK]FA+VÒjÍEçó'}}},
{{'øBTÉMôSVqoMÍGûĞ˜PéÅWNFNh~@EÊhyàDü.'},{{'À~SM= +'},{r=-1,m=12,st=-8},{'ú XJPj TGøBhXUPCY~ùq~ÆT.'}},{{'ÀæSÈê'},{m=3},{'ú spJrS&GĞ£RÏE ùSÒNO.'}}},
{{'õ T[CMİSÁGşOÄGÀ~MSŞ.'},{{'À'},{c=4,m=4},{'õÓANCYàBAspíûÉOIÆLü.'},{6,60},{c=-3,st=6},{'õLÁØTFP ËDGìQZAJT B[Ë.'}},{{'ø '},{m=2},{'şD OHÊŞïÙ.'}}},
{{'Ğ ZTGĞ£îQSIKñïÙFA]Fw+].'},{{'Ğ˜  ù'},{m=4},{'÷YùCÉKSGĞ£îQSIÄrDZA.'},{4,66},{t=50,e=-8},{'÷YùCsEBFBÄ sAÍYX.'}},{{'Ğ–ÈäæÏ'},{t=35,e=3},{'ÀHæhKîJ@eqäZFwKñïßîQS.'}}},
},wheels={{{'Ğ“ØGúoëö@eFAÄ ÏE[Ù.'},{{'úD×VM=qUÇIYÌ'},{t=5,fix='wheel'},{'Ğ“ØIÄ áZAFyRCáJ=@Å.'}},{{'ı '},{k=-2},{'ıJGşYÌELI OH.'}}},
{{'÷EL~M@eGÀDWMëK+heó'},{{'Ğ–'},{t=25,m=2},{'ÀHEÃ=@GúÆñïdIKXNIÿÁ O.'}},{{'ÀHpÓ='},{t=5},{'ÀHÙGşeByÙJBD.'},{3,58},{k=-1,t=15,m=-3},{'Ğ ÚBáZAÚOÑ„ëåó'}}},
{{'Ğ£ yoÜYÔNôSVWPYuSöGõYuSIÄCÏ.'},{{'À'},{c=2,m=8,t=8},{'ú JPö@eGøBP~ZEó'},{6,78},{rob=25,st=10},{'õ Ñ„ÓCEÅÁGĞ˜ UIÙÊ*H.'}},{{'Ğœ'},{m=-2},{'õYuSIä~ZBdP^.'}}},
{{'À~ TK^ DGĞ VÎFw-wäM=RÅ.'},{{'úD×VM=qKXN'},{t=25,e=-4},{'úÁíäÚE[GĞ˜JF[ñ]ó'}},{{'ÀNIHCDT'},{m=3},{'øBe ËNCDWJ=.'},{6,50},{k=-2,t=20},{'øBe ËNCXJZÔ.'}}},
{{'ıe OGĞœA ößCÓqêCÉåÊö.'},{{'ìQÖAäÈÂ· $2'},{c=-2,t=10},{'ÛïÙGĞ›IKZBYö.'}},{{'÷ '},{m=6},{'ÀHNSGĞœA~HJFIN.'},{3,48},{k=-2,c=-3,t=40},{'÷SAKL+oGĞ¦UBÄHà.'}}},
{{'Ğ˜ÒÆÄJPDÎGú +NrL+oCFTN=FMN.'},{{'÷JÖALQ=İO'},{st=3},{'Ğ pGúrJİ&.'},{3,74},{k=-2,h=-8,hurt=1},{'ş&BîJdIoLÌGÛPİöNó'}},{{'õDÈALQ'},{t=10},{'ú á×VZ= ^qMJÜà.'}}},
{{'ĞœJAäêöP~ßİY~ùFXihÌQÎ.'},{{'ş Â· $1'},{c=-1,m=6,st=-4},{'şP~CZJ=WVNfBY^ GøCVJ.'}},{{'øOIj^'},{t=5},{'õ+EEæCGıÚViZp.'}}},
{{'Ğ£èáBDMôSVP Ñ„OCALÁWiGĞ¤OíX@ÅhÑ„i.'},{{'ìQÖÂ· $2'},{c=-2},{'úPpJİM×ùöGøByeCİuH[.'}},{{'ÀäÖËU'},{m=8},{'ıËUVRCGĞœá Xå=Wj.'},{5,60},{c=-4,st=5},{'ıËUÍÙG÷EOÑ„^PEeó'}}},
},}O.EV=bx
O.EV=bx
local function b3(...)return(c.F[6046]or c.cold(6046,function()return d,as,b,K,k,F,x,L end))(...)end
local function f7(f,a)local l={}local function M(m,fU,e9)if m and m~=0 then l[#l+1]=d(fU,e9)..' '..(m>0 and'+'or'')..m end end
M(f.t,'Ğ¼Ğ¸Ğ½ÑƒÑ‚','minutes');M(f.e,'Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy');M(f.h,'Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health');M(f.s,'ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food');M(f.c,'$','$');M(f.r,'Ğ¿Ğ°Ğ¹ĞºĞ¸','rations');M(f.k,'ÑĞ¾ÑÑ‚Ğ¾ÑĞ½Ğ¸Ğµ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñ‹','vehicle')return l[1]and' ('..table.concat(l,', ')..')'or''end
function O.locked()return O.cur~=nil end
function O.start(...)return(c.F[6047]or c.cold(6047,function()return c,d,bD,as,b,p,O,k,x,z end))(...)end
local function bX(a,Q)if not a.sky then a.sky=bD.make(a.path)end;return a.sky[Q or a.i+1]or 1 end
local function a4(a)return a.v and as.getVehicle(a.v)or nil end
function O.plan(...)return(c.F[6048]or c.cold(6048,function()return T,bD,as,b,p,F,x,z,a4,bX end))(...)end
function O.town(a)local l=p.S(b.hero);local t=l and p.Cities()[l];return t and not t.ghost and l or nil end
local dd={{'×íôt-wÄ'},{'pEÒt*Q'},{'iFXiRSRuÇ'},{'Aô-wğ'},{'zíÕ Ñ„ÓO'}}
local function W(...)return(c.F[6049]or c.cold(6049,function()return d,dd,y,as,b,p,O,F,z end))(...)end
function O.stop()local a=O.cur;if not a then return false end;return c.tx(function()W(a,a.msg);return true end)end
local function dt(g)if not g.alive and(g.deathCause==nil or g.deathCause=='exhaustion')then g.deathCause='road'end;if not g.alive then O.cur=nil end;return not g.alive end
function O.limit(a)return(a.m=='ride'and a4(a)and a4(a).kind=='car'and 24 or 22)*60 end
function O.go(...)return(c.F[6050]or c.cold(6050,function()return c,bx,d,as,b,p,O,b3,k,W,F,x,a4 end))(...)end
function O.answer(...)return(c.F[6051]or c.cold(6051,function()return c,bx,d,Y,y,b,O,b3,K,dt,k,f7,a4 end))(...)end
function O.rest(...)return(c.F[6052]or c.cold(6052,function()return c,d,b,O,b3 end))(...)end
local function fY(a)if O.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and a4(a)and a4(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function O.night(...)return(c.F[6053]or c.cold(6053,function()return c,d,b,aJ,O,K,dt,L,fY end))(...)end
function O.fuel(...)return(c.F[6054]or c.cold(6054,function()return d,as,b,O,a4 end))(...)end
function O.onward()local a=O.cur
if not a then return false end
local fW=a.seen
for U=1,90 do
if not O.go(a.sp or 1)then break end
if O.cur~=a or a.broken or a.ev or a.msg or a.seen~=fW or bX(a)~=bX(a,a.i)then break end
b.pause(3)end
return true
end
local function fR(...)return(c.F[6055]or c.cold(6055,function()return p end))(...)end
local function f_(s,A)local cW,cX=p.xy(s);local d6,d7=p.xy(A);local P=x(aj(cW-d6),aj(cX-d7));local g={}
for e=0,P do g[e+1]=1+z(cW+(d6-cW)*e/P)+z(cX+(d7-cX)*e/P)*b.cols end
return g
end
local eB={rail='train',air='plane',bus='bus',lift='lorry'}function O.roll(...)return(c.F[6056]or c.cold(6056,function()return b,p,O,fR,f_ end))(...)end
function O.tick()local E=O.film
if not E then return false end
E.wait=nil
local dz=F(#E.path/2)if E.ev and E.at+E.step>dz then E.ev=nil;E.at=x(1,dz);b.screen='scene';return true end
E.at=E.at+E.step
if E.at>=#E.path then return O.land()end
return true
end
function O.land()
local E=O.film;if not E then return false end
O.film=nil;b.err=E.err
local l=E.back or(p.S(b.hero)and'place'or'map')b.screen=E.ev and'scene'or l~='way'and l or p.S(b.hero)and'place'or'map'return true
end
function O.force(l)local E=O.film
if E then
if l=='way'then return nil end
if l=='scene'and not E.ev and b.Scene.q[1]then return nil end
if l~='scene'then E.back=l end
return'way'end
if O.cur and l~='way'and not(l=='hands'and O.cur.broken)then return'way'end
end
local function cf(E)if E.wait then return end
E.wait=true
local aI,C=pcall(function()return ctx:after(E.m=='air'and 500 or 420,function()
if O.film~=E or not E.wait or b.task then E.wait=nil;return end
b.run(function()return b.ready(b.act(O.tick))end,false)end)end)E.hand=not aI or C==false
end
local function d1(...)return(c.F[6057]or c.cold(6057,function()return bD,b,p,x,L end))(...)end
local function fj(f,n,bN,m,w)b.text(f,n,bN,130,15);b.box(f+120,n+2,98,12);local h=F(94*K(m,0,w)/w);if h>0 then b.ink(f+122,n+4,h,8)end
end
_.add('way',{'ı'},{'ıAZAÈEÃGşh~ Ñw~ÆNíT.'},
{'ÛLMC~:WKŞZADHGĞ‘DC[MÍçCZFÙBApTGûÀzJüPOÿNWZ BdFûøÏü*LUÔMëÓHGÀÚ~BÆLÁ:PWÏqYYÁè+UCAdGõÜeCEÓAæŞsOM=FKoM= ZAáQ=GûıEyü ÁÒt C~^FKíÉK[yM= Uó'},
{'õ@eCDö= öFñAAK~GĞ˜~ spM XP TÃ.'})local function e3(...)return(c.F[6058]or c.cold(6058,function()return d,eB,y,b,p,O,F,x,L,cf,d1 end))(...)end
local function av(...)return(c.F[6059]or c.cold(6059,function()return c,bx,d,dd,_,bD,y,as,b,p,O,e3,F,fj,z,a4,d1,bX end))(...)end
O.wx,O.apply=bX,b3
c.reg('way',{
reset=function()O.cur,O.film=nil,nil end,extra=function()return{c=O.cur}end,setExtra=function(f)O.cur,O.film=f.c,nil end,screens={way=av},})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,am=b.L,b.roll
local p,T,b_,ep,r,ax,Y=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local j,aB=b.Street,b.EduLaw
local bk,k=j.kit,b.Scene.dice
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local bZ={{{'ı^ëéOo'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'şÊB[ à'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'ı^@éO'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'ú Ñ„'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}j.DWELL=bZ
local er={hall={3,{'uqSI TÉJ'},{'LQğFAyCÆ~ï ÅË'}},
kitchen={8,{'LÎCæğF~ÆÓ'},{'×íİÅKFİÅCËöå'}},living={12,{'ToÎCd'},{'KNP OfOíe'}},
bed={24,{'Qíİçùj'},{'dëF^Wôß^'}},books={14,{'DoÎhQdW YX yÕ^'},{'UA DO&ùjFÆVCûÃ]Dü'}},
office={30,{'uñr DWNV'},{'QíAíyÙù'}},nursery={3,{'ZT-KHÁ]Gõj DJESV'},{'öÄhsùFRÁ sMBuN'}},
work={10,{'[i ÕùVPÍQ'},{'HNFehAÎ'}},shop={18,{'ÄÅí ÃC-Kô'},{'eí*LQé'}},
gym={6,{'Ëé BeCÃ'},{'éÁğCLQA ÚOÑ„^'}},bath={4,{'Ñ„àu@VFKAKÎ'},{'L[è&ù'}},
garage={11,{'oDÅUqT&DO'},{'Ñ„BİeFV'}},empty={9,{'eíDå*ptFÆÉuN'},{'ToBÙù^İ DU'}},
}local function dT(e)return e=='hall'and d('À')or ep.roomName(e)end
function j.plan(...)return(c.F[6060]or c.cold(6060,function()return bZ,b,F,I,am end))(...)end
local function ds(C)local h=0;for U,a2 in ipairs(C)do h=h+#a2 end;return h end
local function aN(v,Q)for E,a2 in ipairs(v.b.r)do if Q<=#a2 then return E,Q end;Q=Q-#a2 end end
local function cQ(v,E,a)local h=a;for e=1,E-1 do h=h+#v.b.r[e]end;return h end
function j.near(v,Q)local E,a=aN(v,Q);local ak,a2={},v.b.r[E]if a>1 then ak[#ak+1]=Q-1 end;if a<#a2 then ak[#ak+1]=Q+1 end
for U,f in ipairs(v.b.st[E]or{})do if f==a then ak[#ak+1]=cQ(v,E+1,a)end end
for U,f in ipairs(v.b.st[E-1]or{})do if f==a then ak[#ak+1]=cQ(v,E-1,a)end end
return ak
end
local function cc(v,s,A)for U,e in ipairs(j.near(v,s))do if e==A then return true end end end
function j.onward(s,A,v)v=v or j.get().h
if s==A then return s end
local bK,R={[s]=s},{s}for U,C in ipairs(R)do for U,e in ipairs(j.near(v,C))do if not bK[e]then bK[e]=C;R[#R+1]=e end end end
if not bK[A]then return s end
while bK[A]~=s do A=bK[A]end
return A
end
local function cI(v,Q)local E,a=aN(v,Q);return v.b.r[E][a]end
b.Rules.add('burgle',{'Ğ§ '},{'úA^QFÇIùU]CAÄALÕ*zæö@EON.'},{'øMCÆÔ+ööİ^QFy*L:@ñA+oöİ^QFÃ&ù ÑGĞ¢hy s&N@B~FDåh~oFŞMPHGĞ—jMFAßN=GĞ›CWJÉAToNFŞoWMPWJó'},
{'ú Bo*HN=qÁëW jKGõDNMÌfQFÇQ= ZAO=G÷*LØEÑBæŞAA é]FŞÑw]GøBONCäN=PÌI^.'})
function j.scout(e)local u=p.S(b.hero)if not u or e>p.Cities()[u].class+1 then b.err=d('Ğ¢ğ@^V ÌIN.');return false end
j.look=e;b.screen='houses';return true
end
function j.burgle(...)return(c.F[6061]or c.cold(6061,function()return c,bk,d,j,b,p,I end))(...)end
local function e6(...)return(c.F[6062]or c.cold(6062,function()return bZ,b_,d,j,y,b,p,ds end))(...)end
function j.enter(...)return(c.F[6063]or c.cold(6063,function()return c,d,j,b,ds,k,cI,z end))(...)end
local function dF(v,aA)local g=b.person
v.over=true;bk.warm(v.c,aA and 14 or 7);bk.take(g,v.got)if v.got>0 then bk.name(aA and 1 or 3)end
v.case=bk.caught(v.c,d('şOBE^^'),40+v.got,12+v.k*4,aA and 35 or-12)b.log(d('ø'),d('Ğ§@^GĞ£ÌUEÆ')..b.dollars(v.got)..'.')
end
local function bu(...)return(c.F[6064]or c.cold(6064,function()return d,j,x,L end))(...)end
local function dQ()return z(Y.s(3)*0.8+T.craftLevel(b.person,24)/16+(Y.has('soft')and 4 or 0))end
local function bF(v)return not v or v.over or v.met end
function j.step(...)return(c.F[6065]or c.cold(6065,function()return c,d,j,b,bF,k,cc,cI,x,aN,dQ,dT,bu end))(...)end
function j.search(...)return(c.F[6066]or c.cold(6066,function()return c,d,er,j,y,b,bF,k,cI,x,dQ,z,bu end))(...)end
function j.still()local v=j.get().h;if bF(v)then return false end;return c.tx(function()v.note,v.say=d('Û jLAAMNCC.'),nil;bu(v,0);return true end)end
function j.out(...)return(c.F[6067]or c.cold(6067,function()return c,d,j,Y,b,bF,dF,x,aN end))(...)end
function j.awake(...)return(c.F[6068]or c.cold(6068,function()return c,aB,bk,d,j,Y,b,K,k,F,dF,x,I,aN end))(...)end
local bM
local function fM(v)
local dG=v.up==2 and not v.over and v.own
local aw=v.k..':'..v.b.n..':'..v.c..':'..v.at..':'..v.own..':'..v.up..(v.over and 1 or 0)..(v.got>0 and 1 or 0)..(v.dog or 0)if bM and bM.k==aw then return bM.out end
local cZ=b_.BASE
local ak=b_.build(v.b,v.c,function(C,ao,aV,d5)
local function aD(Q)local E,a=aN(v,Q);return d5+(a-1)*ao,cZ-(E-1)*aV end
local d_=L(56,aV-10)if not v.over then
local f,o=aD(v.at)r.man(f+ao/2-(v.at==v.own and ao*0.24 or 0),o-4,d_,{coat=1,hat='cap',arms={16,48,-15,40},hold=v.got>0 and function(au,O)r.ball(au(-18),O(44),7,3)end or nil})
end
local f,o=aD(v.own)if dG then r.man(f+ao/2+(v.at==v.own and ao*0.2 or 4),o-4,d_,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(au,O)for e=0,7 do local s=e*0.785;r.path({au(26)+math.cos(s)*8,O(60)+math.sin(s)*8,au(26)+math.cos(s)*16,O(60)+math.sin(s)*16})end;r.ball(au(26),O(60),5,2)end})
elseif not v.over then
r.ball(f+17,o-22,4,2)if v.up==1 then for e=0,2 do r.path({f+24+e*8,o-32-e*4,f+28+e*8,o-37-e*4,f+32+e*8,o-32-e*4})end
else for e=0,2 do local s,A=f+26+e*9,o-36-e*8;r.path({s,A,s+6,A,s,A+6,s+6,A+6})end end
end
if v.dog then local az,m=aD(v.dog);r.shape({az+ao-34,m-4,az+ao-34,m-13,az+ao-16,m-14,az+ao-14,m-21,az+ao-6,m-19,az+ao-6,m-13,az+ao-11,m-11,az+ao-11,m-4},1)end
b.pause(3)for E,a2 in ipairs(C)do for a=1,#a2 do
local s,A=d5+(a-1)*ao,cZ-(E-1)*aV
if a<#a2 then r.shape({s+ao-4,A-42,s+ao+4,A-42,s+ao+4,A-3,s+ao-4,A-3},2)end
for U,R in ipairs(v.b.st[E]or{})do if R==a then
local h=7;local M,t=L(34,ao*0.42),aV/h;local l=s+ao*0.5
r.shape({l+M-12,A-aV-2,l+M+8,A-aV-2,l+M+8,A-aV+3,l+M-12,A-aV+3},2)local g={l,A-3};for e=1,h do g[#g+1]=l+(e-1)*M/h;g[#g+1]=A-e*t;g[#g+1]=l+e*M/h;g[#g+1]=A-e*t end
for e=h,1,-1 do g[#g+1]=l+e*M/h;g[#g+1]=A-e*t+t*1.7>A-3 and A-3 or A-e*t+t*1.7 end
r.shape(g,4)
end end
end end
end,function(f,n,ao,aV,E,a)local Q=cQ(v,E,a)if not v.over and Q~=dG and Q~=v.at then r.slope(f+3,n+3,ao-6,aV-6,8)end
end)bM={k=aw,out=ak}return ak
end
local function av(...)return(c.F[6069]or c.cold(6069,function()return c,bZ,b_,ax,d,j,y,b,bF,L,fM,aN,dT,z end))(...)end
c.reg('night',{reset=function()bM,j.look=nil,nil end,screens={burgle=av,houses=e6}})
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,r,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,W,ad,k=D.G,D.finish,D.act,b.Scene.dice
local p,T,as,ag=b.World,b.Hero,b.Transit,b.Gigs
local aP,aM,aU=math.sin,math.cos,math.pi
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
i.wire={name={'÷ ù'},at={438,64}}_.add('wire',i.wire.name,{'÷+oÖT*ziW*+OMStÒÚEC^L.'},
{'øMCÆziFK^P+MCä~:RCÆÔ+&hØ ZAOëJ&*EGÀH~BÉLÌTö=qÉä~ÇWØIJğGøòÆØ*H~fußOÊN=@EÑÚEÃFŞN*HêN.'},
{'ÀH~PİQCM×GĞ§tèUCLàJFtPCùUT.'})local ei,ej={0,1,0,-1},{-1,0,1,0}function i.wire.new(...)return(c.F[6070]or c.cold(6070,function()return ei,ej,b,aj,k,F end))(...)end
local function dO(a,Q)for e,g in ipairs(a.p)do if g[1]==Q or g[2]==Q then return e,true end;for U,V in ipairs(a.l[e])do if V==Q then return e,false end end end
for U,V in ipairs(a.b)do if V==Q then return 0,true end end
end
function i.wire.left(a)local h=a.m-a.cut;for U,Z in ipairs(a.l)do h=h-x(0,#Z-1)end;return h end
local function cc(a,e)local Z,g=a.l[e],a.p[e];return#Z>1 and(Z[#Z]==g[1]or Z[#Z]==g[2])end
i.wire.joined=cc
function i.wire.tap(...)return(c.F[6071]or c.cold(6071,function()return i,d,b,aj,W,F,cc,x,dO end))(...)end
local function e_(...)return(c.F[6072]or c.cold(6072,function()return r,aM,aP end))(...)end
local function fm(a)local l=F(L(438/a.w,400/a.h));return l,F(240-l*a.w/2),130 end
local function gh(...)return(c.F[6073]or c.cold(6073,function()return b,aj,x,L end))(...)end
function i.wire.draw(...)return(c.F[6074]or c.cold(6074,function()return i,d,r,b,ad,e_,W,F,fm,dO,gh end))(...)end
i.wheel={name={'÷UÖYÌ'},at={438,64}}
_.add('wheel',i.wheel.name,{'÷ÇIÿU]CYÌEAKDÖsd]Gúé@YŞIUCNÁ.'},{'÷[JBMFïÆAoCKOGÀX^ XÅÊCğfpEÆCÑwçEO Á ÿÁrñÓGÀÔCTÚEKeBLMCËôLÕ ~ïFÉÔ+ööqÉ f~ÎCy+UGıC[LÁFyRCsDÇ.'},
{'şèdB~[fKCÁèæŞÇIööÜËGĞ‘Õ éÒAÕF ThhUó'})local be={{'ú'},{'ú'},{'À'},{'Ğ—'}}
local de={{{'Ğ‘ÓíÍ&íjBKQZdIEeCAådIBKe^.'},{'ĞœoBKJB+ BÓGÀò T[Ä.'}},
{{'øö Á@æGşßÁP yo*EjhïH.'},{'ı^OßÁP töFoBáJdIÆÃGúJ.'}},
{{'÷ H[@eFXI×ùGşAC[J.'},{'À~æZFKDÙFJGĞ—ÌIAPÁ D.'}}}
function i.wheel.new(a,X)a.st,a.where,a.n,a.err,a.oil,a.last=1,k(3),{0,0,0,0,0},0,1,nil
local e=k(5)local function ca(P)e=(e-1+P)%5+1;a.n[e]=a.n[e]+1 end
for U=1,5 do ca(2)end
for U=1,1+X*2 do ca(k(2)==1 and 2 or 3)end
end
local function aE(a,aA)a.err=a.err+1;a.msg=aA
if a.err>=4 then W(0,d('şYÌELÔZE[LØGĞ“AQPÒOFACR Ëğ.'));return true end
end
function i.wheel.prop(a,e)a.put=e~=3 and a.where==e and e or nil
if a.where==e then a.msg=e==3 and d('õL]fÌIA H].')or e==1 and d('şjAKİYÁGĞœoBL+JBQ.')or d('ıÔíK@^OGĞ¢LIuRCÓuN.')
else if aE(a,y(de[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function i.wheel.across(a,e)return not a.last or(e-a.last)%5==2 or(e-a.last)%5==3 end
function i.wheel.nut(...)return(c.F[6075]or c.cold(6075,function()return i,d,b,aE,W end))(...)end
function i.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for R=1,5 do a.n[R]=1 end end
local function ga(f,n,C,fh)if fh then r.ball(f,n,5,1);r.ball(f,n,C*0.5,2);r.ball(f,n+3,C+5,1,C-5);return end
r.ball(f,n,5,1);for e=0,4 do local s=e*2*aU/5;r.ball(f+aM(s)*C*0.36,n+aP(s)*C*0.36,2.5,1)end
r.ball(f,n,C*0.58,2);r.ball(f,n,C,1)end
local function fV(...)return(c.F[6076]or c.cold(6076,function()return r,b,aM,aU,aP,ga end))(...)end
local au,cw,bA=240,280,140
local function eV(...)return(c.F[6077]or c.cold(6077,function()return i,r,bA,b,au,cw,ad,aM,aU,z,aP end))(...)end
function i.wheel.draw(...)return(c.F[6078]or c.cold(6078,function()return i,d,de,r,be,y,b,ad,eV,fV end))(...)end
i.motor={name={'ĞœXièYM'},at={438,64}}_.add('motor',i.motor.name,{'øFw^JÔFjUÖAsÃ.'},{'÷ñ*ÓIU[F&*ÓIpåGøMCÆÅé BNJöfMFEAEÑÚEÃGĞ“Jí[M@FÃRNG÷^ÆBNJFEXe@FBKCÁßCNGøMCÆNJIAjUMCÁ.'},
{'ÀHñíAoÓFjUBÔtGø[CWL+ofÍDó'})local ct={{{'Ğ‘'},{'ş'},{'ø'},{'Ğ¤'},{'şö'}},{{'Ğ‘'},{'À'},{'ş'},{'Ğ¢Á'},{'÷'}}}
function i.motor.new(a,X)local h=X==1 and 1 or X==2 and k(2)or 2
a.f,a.s={},{};while#a.f<h do local s,A=k(2),k(5);if not a.f[1]or a.f[1][1]~=s or a.f[1][2]~=A then a.f[#a.f+1]={s,A}end end
a.all,a.t,a.wrong,a.looks=h,14+h*21,0,0
end
local function dr(a,C,e)for Q,E in ipairs(a.f)do if E[1]==C and E[2]==e then return Q end end end
function i.motor.flows(a,C,e)for R=1,e do if dr(a,C,R)then return false end end;return true end
local function aw(C,e)return C*10+e end
local function a3(a,h)a.t=a.t-h;if a.t<=0 and not a.stars then W(0,d('Ğ§d*HÁFXiRNGşK såAÙEAKòDL.'));return true end end
function i.motor.look(a,C,e)if a.s[aw(C,e)]then return end;a.looks=a.looks+1;a.s[aw(C,e)]=i.motor.flows(a,C,e)and 1 or 2;a.msg=a.s[aw(C,e)]==1 and d('ıGĞ—[MFEÑÚEÃBÁ ùS.')or d('÷EAt]GÀY^í-wOó');a3(a,3)end
function i.motor.swap(a)local C,e=a.pr,a.pk;if not C then return end
local Q=dr(a,C,e);a.pr,a.pk=nil,nil
if Q then
table.remove(a.f,Q);for R=1,5 do if a.s[aw(C,R)]==2 then a.s[aw(C,R)]=nil end end
a.msg=d('÷O@NJIOJdI ÅTGúÆABoVQ.')
else a.wrong=a.wrong+1;a.msg=d('÷ÙFKXSAÆNfùSGÀáZAVöFJ.')end
a3(a,8)end
function i.motor.start(a)if#a.f==0 then W(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,d('Ğ§ïFKJqsViZ H]GÀùPNSFÄÒæCK.'));return end
a.msg=i.motor.sign(a);a3(a,2)end
function i.motor.sign(a)local s,A=not i.motor.flows(a,1,5),not i.motor.flows(a,2,5)return s and A and d('øCQÊNFACAÁÎ:RNRAU[FApå.')or s and d('Ğ˜BÃFBAfUoRC~M.')or d('Ğ‘Uo^*NFBpåRN.')
end
local function fJ(...)return(c.F[7001]or c.cold(7001,function()return r,aj end))(...)end
function i.motor.draw(...)return(c.F[7002]or c.cold(7002,function()return i,d,ct,r,y,b,ad,aM,aw,fJ,aU,aP end))(...)end
local aq={}b.Fix=aq
local bl={wheel={{'Ğ¥KFAoBsHJGşYÌEDZ.'},{'şYÌEEÄE åGøBÁRp×Eû]ü.'}},motor={{'ĞœXi TïqjYJFwKZ y.'},{'À~ TK^PïFADJEŞËV.'}}}
function aq.breakdown(a,ay)a.broken=ay or(k(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..y(bl[a.broken][k(2)])end
local function aX()local g=b.person;local h=x(T.craftLevel(g,6),T.craftLevel(g,19));return h>=35 and 1 or h>=12 and 2 or 3 end
aq.level=aX
function aq.begin(ay,G,ae,fB)if D.cur and not D.cur.stars then D.kept=D.cur end
D.cur=nil
local o={id=G,lv=aX(),back=ae,hard=1};for e,m in pairs(fB or{})do o[e]=m end
return D.gig(ay,o)end
function aq.price(a,ae)local V=b.Jobs.current;local m=ae=='way'and as.getVehicle(a.v);return m and as.fixCost(m)or x(2,z((V and V.weeklyPay or 30)*0.12))end
local function dD(a,ae,t)if ae=='run'then b.Runs.lose(a,t)else b.Way.apply(a,{t=t})end end
function aq.self(a,ae)if a.tried then return false end;return c.tx(function()a.msg=nil;return aq.begin(a.broken,'fix_'..ae,ae)end)end
function aq.hire(a,ae)
local h=aq.price(a,ae)if b.person.cash<h then b.err=d('ĞœDL*HM ')..b.dollars(h)..d('G÷çEPdRN.');return false end
return c.tx(function()b.person.cash=b.person.cash-h;dD(a,ae,50);a.broken,a.tried=nil,nil;a.msg=d('ĞœDL*zJFïFDï ~o OGıUA BFwJ Ëê.');return true end)
end
function aq.wait(a,ae)return c.tx(function()if ae=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else dD(a,ae,150)end
a.broken,a.tried=nil,nil;a.msg=d('Ğ§LÕ@B Ù&ôdBEJôSVWİöjGıUÏRCFWVFwKæNC+öÿt.');return true
end)end
function aq.panel(a,n,ae)if a.tried then n=b.wrap(d('÷jAÉOZpGúDÁ=èDL.'),n,444,22,2)+4 end
local ba=560
if not a.tried then b.btn(8,ba,464,56,a.broken=='wheel'and d('÷UÖYÌEj^')or d('Ğ˜ÈK^ËWj^'),function()aq.self(a,ae)end)end
b.btn(8,ba+62,464,56,d('ÛÈDLBÂ· 50èoF')..b.dollars(aq.price(a,ae)),function()aq.hire(a,ae)end)b.btn(8,ba+124,464,56,d('Ğ–ÈKÓ]hKÿAÂ· 2,5ô'),function()aq.wait(a,ae)end)
end
function aq.service(m)local g,h=b.person,as.fixCost(m)if m.cond>=9 then b.err=d('Ğ§oÖÏ.');return false end
if g.cash<h then b.err=d('ø ')..b.dollars(h)..'.';return false end
return c.tx(function()g.cash=g.cash-h;m.cond=L(10,m.cond+4);as.syncHere();b.err=d('ÀoZG÷Á@oCpíK^é.');return true end)
end
function aq.garage(m)local g=b.person
if m.cond>=9 then b.err=d('Ğ§oÖÏ.');return false end
if aq.day==I()then b.err=d('÷Ï~PßCòKè].');return false end
if g.energy<22 then b.err=d('øŞ22Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()aq.day=I();g.energy=g.energy-12;return aq.begin(m.kind=='car'and k(3)>1 and'motor'or'wheel','fix_home','transit',{v=m.id})end)end
ag.NAMES.fix_run,ag.NAMES.fix_way,ag.NAMES.fix_home={'ø '},{'ø '},{'÷ØAÅT'}
local function bO(aa)if aa>0 then T.gainCraft(b.person,6,aa);return T.craftName(6)..' +'..aa..'. 'end;return''end
local b1={40,35,25,15}function ag.ENDS.fix_run(a,aa)local C=b.Runs.cur;if not C then return''end
b.Runs.lose(C,b1[aa+1]);C.msg=nil
if aa>0 then C.broken,C.tried=nil,nil;return bO(aa)..d('Ğ£EoÓf')..b1[aa+1]..'.'end
C.tried=1;return d('øUèDLFBuÍLÁ@Uj.')end
function ag.ENDS.fix_way(a,aa)
local C=b.Way.cur;if not C then return''end
b.Way.apply(C,{t=b1[aa+1],e=-5});C.msg=nil
if aa>0 then C.broken,C.tried=nil,nil;return bO(aa)..d('Ğ£EoÓf')..b1[aa+1]..'.'end
C.tried=1;return d('øUèDLFBuÍLÁ@Uj.')
end
function ag.ENDS.fix_home(a,aa,o)local m=as.getVehicle(o.v);if not m then return''end
local h=({-1,2,4,6})[aa+1];m.cond=K(m.cond+h,1,10);as.syncHere()return aa==0 and d('÷JEGĞ¢LIçEÔLp.')or bO(aa)..d('÷á&f')..m.cond..'/10.'
end
D.ROLE[34],D.ROLE[31],D.ROLE[110],D.ROLE[32],D.ROLE[33],D.ROLE[85]='motor','load','load','wheel','wheel','wheel'D.BY[17]='wire'D.CALL.wire={'õRV^@^Ct]FBZùßCÑŠòALQ jKA ÅT.'}
D.CALL.wheel={'şYÌEÆy~FôLÕôdFAKÇ*HP.'}D.CALL.motor={'ĞœoBiBYMGıiríN.'}
D.THANKS.wire={'õ@^FCÄÒïAä~FErRAORCLÏiSG÷Ô+A~ÇWXN.'}D.THANKS.wheel={'Ğ¨Ñ„ÁFXeP DZAYÌFzJWîQFwuEÿÁİÅó'}
D.THANKS.motor={'ĞœXiFXiPrÙFLIs~M= XPêGõj*L+òzNq×Ëèdà.'}ag.GAME.wire,ag.GAME.wheel,ag.GAME.motor={'Ñ ù'},{''},{''}
ag.JOB[#ag.JOB+1]={'shed',{'ÀHÃANPWO'},{'Ğ¥oÍM=ÒtXFeBÑzÃÊ.'},'wire',150,12,1.1,17,nil,nil,nil,1895}ag.JOB[#ag.JOB+1]={'flat',{'şYÌE yo'},{'÷Ê[èoBDMFÃBLM Ñ„[.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
ag.JOB[#ag.JOB+1]={'tractor',{'úÖOi'},{'÷MWPÌÎGõ ToCCZAÕFäZAÉN.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()aq.day=nil end})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,D,r,_,Y=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,W,ad,k=D.G,D.finish,D.act,b.Scene.dice
local ag,aB=b.Gigs,b.EduLaw
local function y(m)return d(m[1],m[2])end
local al={{{'Ğ¤Á ş'},false,52,1,{'Ğ£ÁW*ÿAHVÚEÔàGúÁPÌM TRDÿ.'},{{{'Ğ¢ ş'},{'şYÌEòLFÆy~CHV*.'}},{{'Ğ›ÎhJUê'},{'õÒRIVY&:RAAÉ].'}},
{{'Ğ¨'},{'Ğ¢ğCAäêöëåCX.'}},{{'ş'},{'õ+Á X*ÿA CAyåÊN=.'}}},{{'ı'},{{'Ğ¯rNJ*ÿIéYEK].'},{'úÁßJëFuBzS.'},{'ÀAK]hÉ ŞS ÙùEş.'},{'Ğ£H ÔBCÉ.'}},3,2,{'Ğ›ùBRCSFçEËFTß ş.'}},
{{'Ğ– ş'},{{'ĞœPÌILôoZİå.'},{'Ğ¢Ë uRCHJfuB^ÆPÌÎ.'},{'õ@=I*ZAWWÔ+.'},{'øö u OSFTPÏê.'}},2,1,{'Ğ¢ËÍJWÔ+Fñï ÓH.'}}},
{{'ş Ğœö'},true,44,2,{'ÀHêJBZNëuùWNGşuùRC[DZFUAÉñïà.'},{{{'şM×ùÒKOÑ„'},{'ĞÑ„AsTsÎ 3èFKpIşàåFÜeó'}},{{'Ğ¢ÙíğÔT'},{'ûÀE+j såü.'}},
{{'Ğ‘'},{'øByeCÈûúÿÃEDH^Vü.'}},{{'ĞÑ„'},{'ûşuùWNB12èGõ~ $1ü.'}}},{{'À'},{{'ĞÑ„ ßSßPéJ.'},{'şZÍZNßRÁ Ù]FW+FİÔó'},{'ıUùQÚEJ@E]GøÏ.'},{'ıUAÉÉñïÙ.'}},2,2,{'şZÍZNPİÔFäêùBÉOS.'}},
{{'÷ÃBşàå'},{{'şàByOFiMÜY.'},{'õöPÌï uBZBèUßèiqÉÕJ.'},{'ú DH^ uBÉ[NRÏ.'},{'ıUÏßRÁqdRN.'}},2,1,{'õÜe uBÕZB~o OF ^PO.'}}},
{{'Ğ  ÷'},false,33,4,{'úOZÍ×qsDSZ DeGõ HŞÆVö .'},{{{'Ğ çñ Ğ ^['},{'Ğ ÄRdØFÉDS N@ÊùQ.'}},{{'Ğ§dÍ×T'},{'úD×VU*P 22:40.'}},
{{'Ğ '},{'ÀÔ+&hKÕ  ì*z~MP 23:30.'}},{{'Ğ¨'},{'Ğ L 62F[UBÍ×T.'}}},{{'ş'},{{'Ğ“OMSIØÁ*L+ såt.'},{'ú sDSZ DeBX  ÑÚEØEçñ.'},{'Ğ£ÏFurL .'},{'Ğ“YÔßRÏERğ.'}},2,1,{'ú DS ôÏ-wVUÚFÃÿÏ.'}},
{{'÷ÃBĞ ^['},{{'Ğ ^× ÕZP ìCÒÁó'},{'õLï=r+&rÕ^P@ÇIL.'},{'÷O ÁqÉÄ~Z.'},{'Ğ¨ uRC]MFtRCÁ.'}},2,3,{'õLï=r+&rÕ^FéYEK]FÌIWó'}}},
{{'ĞQBõLÌ'},true,61,2,{'À~JBYIPUCL&ùëGĞ¢HCPÍç&ùó'},{{{'À'},{'Ğ‘×AQò 11GõCQAùS.'}},{{'÷&éW ğ'},{'ĞQB*QC DYVG÷&éRCùN].'}},
{{'Ğ›'},{'õ*Ç&ùWYIËZBUÿoBWot*Qó'}},{{'Ğ ùr+MS&ù'},{'ĞœJ[FqÿKíY.'}}},
{{'÷ '},{{'Ğœ*HVòEæC Th×ğ.'},{'õÒAdB[ DJE.'},{'õôd@ PSFT ĞQBåBöÍ×Ë.'},{'Ğ•ÁÍ×íB+oDU]Wà.'}},3,1,{'Ğ£H ĞQBÅZdIôÍ]FEQ.'}},
{{'À~ÅBĞQ'},{{'ĞQBÊMPUCe N.'},{'ÀQV uBÉ]MFRÁ X LDA.'},{'÷L&ù uBJN.'},{'Àz RCïUFïÆàÊ.'}},2,2,{'ÀQVßRÁ*ÇFC&FTßP.'}}},
{{'Ğ¢ Ğ“'},false,27,1,{'Ğ£J öÚE=èÑOGĞ“IäJPEi&.'},{{{'À'},{'÷HF]F TÆĞ“O.'}},{{'õ'},{'Ğ“IÑBSFÕ +]EÇ[.'}},
{{'Ğœ'},{'ìåëtuWr+S&T.'}},{{'Ğ§  '},{'Ğ“OFi&fÿAAHF14:10.'}}},{{'÷eèÑO'},{{'Ğ“Iß*ÅBEy+.'},{'õEi& Ğ“ORÁÍSÚE=ôLÕèá.'},{'Ğ“IzJ ûüFßJÜYÔ.'},{'ÀX^ rÁİèÑÅ.'}},2,3,{'õEi& Ğ“OİÅZ=ß*ÅBè^.'}},
{{'Ğ¢ÿ'},{{'Ğ“OßèUrDÎ.'},{'õEi&WSW ÓBE]AA&ÏEÉsîJ.'},{'Ğ“= *AÁRCS.'},{'Ğœé? úPÏBè^.'}},2,4,{'õEi&*zÁİ y+FÑŠS ÿAAÁPÒz.'}}},
{{'øoBĞ›Dğ['},true,38,3,{'À~æBïö àËWL&TG÷iSAe .'},{{{'À'},{'úuI[J=PrJGúuPrJCN.'}},{{'şö XrJ'},{'úoFpMß oBÆó'}},
{{'÷~íK~'},{'õöRIZ@æ.'}},{{'Ğ‘ZNPWotQÚOÑ„'},{'øB21:00FÆ øoF[iÊ.'}}},{{'Ğ¥ '},{{'ĞœW ø]@ŞWió'},{'úÆHZBÑ„SP éŞKJFPS.'},{'Ğ¨ÍACÜeó'},{'şöPÏBAó'}},2,1,{'õH PS Áß àğFuBJd.'}},
{{'Ğ‘ ø'},{{'øoBAÉyM.'},{'õÌILèÜAK Áj.'},{'Ğ¨  Á  .'},{'Ğ¥oBuBêŞäDZ.'}},2,3,{'õÌIL uBBWotQÚOÑ„FñïdIéO.'}}},
}for U,R in ipairs(al)do R[8]=table.remove(R,6)end
D.CASES=al
local c0={{'úDÖ*+Ut'},{'Ğ¨Ñ„'},{'Ğ˜OMSÎCOX'},{'Ğ¢ö'},{'õ '}}
local eE={{'ı^BHCNhAí OHGĞ ×C&w HRCZ=.'},{'Ğ£ÿLßCØÃZFêC*H^.'},{'õÌIe*HM E&æUGúÆKpIàK.'}}
local en={{'Ğ­wCNhOGÀHCBSB*CKYÿó'},{'ÀáOê áJdIÕ@HqÕPLP ö.'},{'øBäCpGĞ“HFEäéY.'}}
local eb={{'úNWKŞAXM*.'},{'ÀViNWVEWV.'},{'ÀæN*jfq.'}}local eG={{'ÛON yqäMP~.'},{'ø[N OîÈEK~.'},{'÷XMëyotÚFK^Pr.'}}
local dc={{'ÀHÃ*oÇfÑw@SRCX]M=G÷ M=.'},{'÷NSIçEKJ*jGÀz=ÎCÊö.'},{'Ğ£ÙíeFŞÉEÑGĞ—J TN.'}}
local function eM(R,n,cO)b.box(8,n,104,118);b.Face.who(10,n+2,1,{name=y(R[1]),fem=R[2],age=R[3]},cO)b.bold(122,n+2,y(R[1]),300,21)end
local function b7(a,X)a.ev={{a.n,1},{a.n,2},{a.n,3},{a.n,4}}if X>=2 then local aG=a.n%#al+1;a.ev[5],a.ev[6]={aG,k(4)},{aG%#al+1,k(4)}end
for Q=#a.ev,2,-1 do local V=k(Q);a.ev[Q],a.ev[V]=a.ev[V],a.ev[Q]end
end
local function dN(a)a.n=k(#al);if D.lastCase==a.n then a.n=a.n%#al+1 end;D.lastCase=a.n end
local function dV(a,aO,e)local M=al[a.n][aO];if e==M[3]and a.lies==aO then return M[2][e]end;return e==M[3]and M[5]or M[2][e]end
local function eR(a,aO,e,B)local M,R=al[a.n][aO],a.ev[B];return a.lies==aO and e==M[3]and R and R[1]==a.n and R[2]==M[4]end
local au={};D.X=au
function au.pick(a,e)a.at=a.at~=e and e or nil end
function au.ev(a,B)a.e=a.e~=B and B or nil end
function au.press(a)local aO,e=a.side,a.at;if not e then return end
a.pr=a.pr or{};local G=aO*10+e
if a.pr[G]then return end
if(a.left or 0)<=0 then b.err=d('Ğ‘çCêÖS:WßCÔM=.');return end
a.left=a.left-1
local fv=a.lies==aO and e==al[a.n][aO][3]
a.pr[G]=k(100)<=(fv and 75 or 25)and 2 or 1
end
local function fO(a,aO,e)local m=a.pr and a.pr[aO*10+e];return m and y((m==2 and eG or eb)[(e+a.n)%3+1])end
function au.show(a)if not a.at or not a.e then b.err=d('ÛLMCVBNSqÙË.');return end
if eR(a,a.side,a.at,a.e)then a.won=a.side;a.msg=d('À! ')..y(al[a.n][a.side][1])..d('İONF+Nq[Á=.');return true end
a.miss=(a.miss or 0)+1;a.msg=y(dc[k(#dc)]);a.at,a.e=nil,nil
end
local function dq(...)return(c.F[7003]or c.cold(7003,function()return al,d,y,b,au,ad,F,fO,dV end))(...)end
i.plead={name={'Ğ  ÿ'},at={438,64}}_.add('plead',i.plead.name,{'õrsÿMÎRoVUFBNSIyoUÜ-wÁGÀCÏ.'},
{'ÛLMCÑ„OWNSFQtßÙËFXO *HiMFA[MCûÀ+ÑŠMüGÀzL:WNSIS ÙùEAFBÙíViMFwÎRC.'},
{'úíDM@VLWêfKCÁ (ÆÅ^@SC)P*HJGûıMürîÊNfÿhÿCL&NFŞAÃÎh]BæGĞ§tèUCéFtÍçCÁ.'})
function i.plead.new(a,X)dN(a);a.lies,a.side,a.lv,a.left,a.max=6,6,X,2,X==3 and 2 or 3;b7(a,X)end
local function fN(a)local w=a.miss or 0
if a.won then W(w==0 and 3 or w==1 and 2 or 1,a.msg..' '..d('øCoVU! Ğ—J ~ÅNFKsÿMÎhÿN Ë.'))
else W(0,d('÷ÍçCjRCñMGõoVUGÀOBBÌf')..'Â«'..y(dV(a,6,al[a.n][6][3]))..'Â» '..d('äßÙA')..'Â«'..y(al[a.n][8][al[a.n][6][4]][1])..'Â».')end
end
function i.plead.show(a)au.show(a);if a.won or(a.miss or 0)>=a.max then fN(a)end end
function i.plead.draw(a)if not a.ev then i.plead.new(a,a.lv or 1)end
local R,M=al[a.n],al[a.n][6]b.bold(16,72,y(R[1])..': '..y(M[1]),330,19);b.text(340,74,d(' ')..(a.miss or 0)..'/'..a.max,126,16,true)
b.wrapAt(a.msg or y(R[5]),16,98,448,19,2)dq(a,6,142,630,i.plead.show)end
i.judge={name={'÷]Cd+&'},at={438,64}}_.add('judge',i.judge.name,{'úo @WNShÁGøMCæFAD×N ]FoVU ASVGÀX^PLMC[Ts&ó'},
{'õñ*LöQS:WNSIyoUqNSIsÿMGÛLMCÑ„OFK^ßÙËFXO *HiMFA[MCûÀ+ÑŠMüG÷YJ yoMSfSVRoVUG÷YJBsÿM:PoVUGĞ¢AğFAÈzÁ=Pö.'},
{'ìuWVNN y]C[Ts&G÷öÿCyDÇSDBSö ÏEÆDUIÏFXöÿCÆDUIDHGĞ¢AÕÒçEBïöèL.'})
function i.judge.new(a,X)dN(a);a.g=k(100)<=55 and 1 or 0;a.lies=a.g==1 and 7 or 6;a.side,a.lv,a.left,a.max=6,X,2,3;b7(a,X)a.cir=k(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=k(3)end
function i.judge.right(a)return K(1+al[a.n][4]+a.cir,1,al[a.n][4]==4 and 5 or 4)end
function i.judge.top()local Z=b.Code.law(b.World.C(b.hero));return Z.death and d('÷L[ î')or Z.life and d('ÀæU]CsöU')or d('÷j@YWHf')..b.Code.span(Z.top*365)end
function i.judge.show(a)if au.show(a)or(a.miss or 0)>=a.max then a.vote=1 end end
function i.judge.rule(...)return(c.F[7004]or c.cold(7004,function()return al,c0,i,d,y,b,W end))(...)end
function i.judge.draw(...)return(c.F[7005]or c.cold(7005,function()return al,c0,i,en,d,eE,y,b,eM,ad,dq end))(...)end
D.ROLE[18],D.ROLE[114],D.ROLE[115],D.ROLE[19]='plead','plead','judge','judge'D.CALL.judge={'ıSEÆÏ~:@BNSFA~o R*zÁGĞ—JßCKuFÑ„NÒæó'}
D.CALL.plead={'À~sÿMÎRoVUFŞNSIyoUİÁ=P yO^GĞ“-wuPÁ.'}D.THANKS.judge={'øBÙùCjruZpIyfAXFÚEÄ ÔZFAXFÚENGĞ“ViÇFÄEO+ÙØ.'}
D.THANKS.plead={'õÍhKsÿMÎhXå àËq[J*HP UtGÀHW TD.'}ag.GAME.judge,ag.GAME.plead={''},{'ÿ'}
ag.JOB[#ag.JOB+1]={'jury',{'Àz=Îë~o@U'},{'úo[ùÈSVßCÚdÎGÛ@UùQFAd Óİ y+.'},'judge',180,8,0.7,14}
ag.NAMES.own_case={'õCyDU]CS'}function ag.ENDS.own_case(a,aa)local bf=aB.legalCase;if not bf then return''end
bf.speech=({-6,6,16,26})[aa+1]return aa==0 and d('÷ spJ û[DÊNëØÁüqKLï.')or d('Ğ IzyÿZA@SGúÆKæNP@UIê.')
end
function aB.defend()local bf=aB.legalCase
if not bf or bf.speech then return false end
if b.person.energy<20 then b.err=d('øŞ20Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()b.person.energy=b.person.energy-10;return D.gig('plead',{id='own_case',lv=bf.prisonDays>1500 and 3 or bf.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()D.lastCase=nil end})
end
do
local b=c.V
local F,L,x,z,K,aj=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local d,D,r,_,Y,J=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local i,W,ad,k=D.G,D.finish,D.act,J.dice
local p,T,ag,b2,aB=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function y(m)return d(m[1],m[2])end
local function I()return b.elapsed or 0 end
local ab,j={},{}b.Army,b.Maim=ab,j
local at={arm={{'ø '},{'÷ZBAVáIUCÆ2GĞ¢Áà OXBAÅIsåFKíN*Hs.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›VáIAÄ]ÙØDIUGĞ¨PØCSF*HÕ^ Ïó'},{{3,2},{2,1}}},eye={{'øNÜàs'},{'õÔzÇCUCÆ2Gõ~MStq DHRCØÓ.'},{{6,2}}},
blind={{'÷'},{'õÔzÇCUCÆ4GĞ XBçEFCöqViÇfYFOFSÑ„uFTFOÊG÷j^ BÅIS.'},{{6,4}}},
}j.KIND=at
for e,P in pairs(at)do b.Story.TRAITS[e]={P[1],P[2]}end
function j.has(g,e)local t=g and g.traits;return t and t[e]or nil end
function j.any(g)for e in pairs(at)do if j.has(g,e)then return true end end return false end
function j.give(...)return(c.F[7006]or c.cold(7006,function()return ab,at,d,j,b2,J,y,b,p,K,x,z end))(...)end
local ea={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function j.unfit(g,aW,aH,cM)local b4,cL,b9,dp=j.has(g,'arm'),j.has(g,'leg'),j.has(g,'eye'),j.has(g,'blind')if dp and not(ea[aW]or aH==25 or aH==13 or aH==16 or aH==15)then return d('ïÎÜàs')end
if b9 and(aH==19 or aW==60)then return d(' ~&Üà^ BÅIÉö')end
if b4 and(aW==14 or aW==15 or aW==72 or aW==50)then return d('ïÎ yCÅğ')end
if b4==1 and((cM or 1)>=2 or aH==19 or aW==60)then return d('Õ*HÕB ÑRCOM=')end
if cL==1 and(cM or 1)>=2 then return d('Õ*HÕBÌIUIÆ]RCäDÇ')end
if(b4 or cL)and(cM or 1)>=3 then return d('Ù^ÒS')end
if(b4 or cL or b9 or dp)and aW and aW>=116 and aW<=118 then return d(' DHRCLÓ')end
end
function j.noWheel(g)return j.has(g,'blind')and d('ÛRCMCeGĞ•DIZNFKÓAAÅ.')or j.has(g,'arm')==1 and d('ú]hÅhÅIÉLQGøU*HÕ.')or nil end
function j.step(g)return(j.has(g,'leg')==2 and 1.3 or j.has(g,'leg')and 2 or 1)*(j.has(g,'blind')and 1.4 or 1)end
function j.price()return x(12,z((b.Civic.meanWeeklyWage(p.Cities()[p.S(b.hero)or 1])or 20)*1.6))end
function j.aid(...)return(c.F[7007]or c.cold(7007,function()return c,at,d,j,b,L end))(...)end
function j.sight(...)return(c.F[7008]or c.cold(7008,function()return c,d,j,b2,b,k,L end))(...)end
function j.rows(g,n)for U,e in ipairs({'arm','leg'})do if j.has(g,e)==1 then
b.btn(8,n,464,52,(e=='arm'and d('ÀHÕ ÅAÂ· ')or d('ÀHÕRÚAÂ· '))..(g.vet and d('NL×ÍÌQ]')or b.dollars(j.price())),function()j.aid(e)end);n=n+58
end end
if j.has(g,'blind')and g.cat and b.year>=1950 then b.btn(8,n,464,52,d('úLùëàsã ')..b.dollars(j.price()*2),j.sight);n=n+58 end
return n
end
J.later('maimed:big:must pension_first',117,function()return J end)
local function a5(g)if not g.alive then return end
if g.pension then g.cash=g.cash+g.pension;if not g.pen1 then g.pen1=1;J.push('pension_first')end end
if b.noEvents then return end
if T.age(g)>=60 and not g.traits.blind and b.Body.lot(0.045)then
g.cat=1;j.give(g,'blind',d('ĞœèÓSÜ~ B~^FT DHCLJFA~[ ÓHrd.'))
end
ab.week(g)end
local ef,ec,eL,cw,bz,bc=64,44,16,96,7,8
i.soldier={name={'À '},at={440,480}}_.add('soldier',i.soldier.name,{'ıAEOÌhOA[ñGĞ›CÄqÉ ~]Ë.'},
{'Ğ—B~P@SNCëÔ+ööİNËGĞ¨zVhKTs]FËBNÍÖtÁP Ñ^ ~FÅ^ XUFËBÁW[GõPeCAÉáöF[@áÁGĞ›ÁBKDIÅGøMCÆtÁ:PÙAKNMÜOQFòÄDSFAuë~ jYMGøMCÆOUÚE^Fy*LQGÀHYË Ó ~o ~.'},
{'Ğ¢AOÎ:PdP]=WrGĞ¢Áà OÆæN áQ=ëö G÷ÒtXhQíuN=.'})local function bL(f,n)return f+(n-1)*bz end
local function dM(a,f,n)for e,o in ipairs(a.ne)do if o[1]==f and n==1 and o[2]==1 then return e end end end
local function dJ(a,f,n)for e,E in ipairs(a.fr)do if E[1]==f and E[2]==n then return e end end end
function i.soldier.aim(...)return(c.F[7009]or c.cold(7009,function()return bz,bc,K,k,bL,x,L end))(...)end
function i.soldier.new(a,X)
a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=X,{},{},{},2,17-X,0,0,nil
for n=1,bc do for f=1,bz do a.m[bL(f,n)]=n>1 and n<bc and(k(100)<=24 and 1 or k(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,bc
local dx={1,2,3,4,5,6,7}for U=1,X+1 do local e=k(#dx);a.ne[#a.ne+1]={table.remove(dx,e),1,0}end
for e=1,3 do a.fr[e]={({2,3,6})[e],bc,1}end
i.soldier.aim(a)end
local function gj(a,aA)a.hit=a.hit+1
a.msg=aA
if a.hit>=3 then W(0,d('ıJCÄrMCçEEA-wÅAKèT.'));return true end
end
local eo={{'úæEGĞ¢LNIæ]FØÈæó'},{'Ğ£êZEÍéGĞ¤BoBKVoë.'}}local function bu(...)return(c.F[7010]or c.cold(7010,function()return i,eo,d,bz,bc,Y,y,K,k,W,bL,dJ,L,dM,gj end))(...)end
function i.soldier.tap(...)return(c.F[7011]or c.cold(7011,function()return d,Y,b,aj,k,bL,dJ,x,dM,bu end))(...)end
local function fp(f,n,cB,e1)if e1 then b.ink(f-13,n+8,26,4);b.box(f-18,n+4,9,8);b.line(f-4,n-8,f+4,n-8);b.line(f,n-12,f,n-4);return end
local g={f-12,n-2,f-10,n-10,f-4,n-15,f+4,n-15,f+10,n-10,f+12,n-2,f-12,n-2}b.cut(f-12,n-15,24,32)if cB then b.ink(f-10,n-10,21,8);b.ink(f-5,n-14,11,4);b.ink(f-9,n+7,19,9)else b.box(f-9,n+7,19,9)end
b.g:polyline(g);b.box(f-6,n-2,13,9)end
function i.soldier.draw(...)return(c.F[7012]or c.cold(7012,function()return ec,ef,i,d,bz,bc,b,eL,cw,ad,W,F,fp,bL,z,bu end))(...)end
local cq={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}i.command={name={'ş '},at={440,64}}_.add('command',i.command.name,{'ÀHÈÑ„H XÍP ~^èÃCZAX~oÓIÏEİuù ÃÚE.'},
{'õORñFÄP&GÛLMCDéqXêÊCzîfA@UGĞ§pEÆÑ„àCÑwQJuFPOBÃEpBØäFKíN O+ğGĞ +íKTNqZFACOÜXVMßêFDSGúeÇ= ÏfYqe@ö@ÊFÌqí~oFé ÿÁ ~o.'},
{'øö*zî pKö=G÷O&Êö=WZqt]EêGĞ¢ABLÁë~^ßDCÑwäåqK+FAB[s OHGĞ—BTÍQJu^Ò=BSV.'})
function i.command.plan(a)local br,ba
for e,l in ipairs(a.s)do l.hit=nil;local h=l.e-l.u-(l.p>0 and-1 or 0)-cq[l.t][2]*0.5+k(3);if l.e>=2 and(not ba or h>ba)then br,ba=e,h end end
if br and(ba>=1 or k(3)>1)then a.s[br].hit=1 end
if a.lv==3 and k(2)==1 then local e=k(5);if a.s[e].e>=3 then a.s[e].hit=1 end end
end
function i.command.new(a,X)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=X,{},4,3,1,3,0,3,{}for e=1,5 do a.s[e]={u=2,e=2+(k(3)==1 and 1 or 0)-(k(4)==1 and 1 or 0),p=0,t=k(5)}end
for U=1,X do local l=a.s[k(5)];l.e=l.e+1 end
a.er=1+X
i.command.plan(a)
end
local ey={add=function(a,l)if a.r<1 then return d('Ğ ÕL*D.')end;if l.u>=6 then return d('Ğ‘çCÌIÉKÃM=.')end;a.r=a.r-1;l.u=l.u+1 end,back=function(a,l)if l.u<1 then return d('Ğ—ÌI&ÚEN.')end;a.r=a.r+1;l.u=l.u-1;l.atk=nil end,
see=function(a,l)if l.see then return d('Ğ—ÌICXS.')end;l.see=1 end,gun=function(a,l)if a.gun<1 then return d('÷[İuZp.')end;a.gun=a.gun-1;l.e=x(0,l.e-1);l.fire=1;l.see=1 end,dig=function(a,l)if l.dig then return d('Ğ—ÌICéJp.')end;if l.u<1 then return d('Ğ—ÌI&ÚEN.')end;l.dig=1;l.atk=nil end,
atk=function(a,l)if l.atk then return d('ÀzîßCX×.')end;if l.u<1 then return d('Ğ—ÌI&ÚEN.')end;l.atk=1 end,}function i.command.order(a,aG)if a.o<1 then b.err=d('øBÏ~*zîVÍçCN:@CØTR.');return end
local aE=ey[aG](a,a.s[a.sel]);if aE then b.err=aE;return end
a.o=a.o-1
end
function i.command.night(...)return(c.F[7013]or c.cold(7013,function()return i,d,cq,Y,k,W,x,L,z end))(...)end
local eF,ev,et,be=91,12,250,26
local function ft(...)return(c.F[7014]or c.cold(7014,function()return r end))(...)end
local function fu(t,f,n)local aI=pcall(ft,t,f,n);if not aI and t==5 then for e=0,1 do local s=f-24+e*28;r.shape({s,n+10,s,n-4,s+10,n-12,s+20,n-4,s+20,n+10},3);r.solid(s+7,n+2,6,8)end end end
local function fg(f,n,l,cB)b.cut(f-20,n-13,40,26);b.box(f-20,n-13,40,26);b.box(f-19,n-12,38,24)if cB then b.ink(f-17,n-10,10,20)else b.line(f-18,n-11,f-8,n+11);b.line(f-8,n-11,f-18,n+11);b.line(f-7,n-11,f-7,n+11)end
b.bold(f-6,n-11,l,24,18,true)
end
function i.command.draw(...)return(c.F[7015]or c.cold(7015,function()return i,d,cq,et,ev,r,be,eF,y,b,ad,K,F,fg,fu end))(...)end
local cv={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function ab.war()local u=p.S(b.hero);for U,a_ in ipairs(b.Events.list)do if a_.k=='war'and(a_.co==nil or a_.co==p.C(b.hero)or a_.cid==u)then return a_ end end end
function ab.inArmy()local V=b.Jobs.current;return V and V.roleId>=116 and V.roleId<=120 and V.roleId or nil end
function ab.locked()return ab.f~=nil end
local ct={{{'ÀLÊR+SfQİQGşÈîJÔIàÎPUÎ tÌ^.'},{'ş XDJFQEiÃ@ÚJGĞœÅNCKèqY~.'},{'õ CV TG÷Åö XòKÊÅFÆháJpIÇÆ[U.'}},
{{'ıæINöR+SöG÷KAÓWØhöq~Ç XS].'},{'øöWÒhDeÎ*SGĞœS~ [^FVBó'},{'ÀzBKGş^-wpò]ğFA= HB yêN.'}},
{{'Ğ“ViÇFÑwK+C[DUGõ*HhOÒæCViZ.'},{'õÌ[FA[RhtÁhKÁ e]GúCDeÎWö.'},{'ş-wKZëÅDñCGúPÁ OCzTs.'}},
}function ab.start(...)return(c.F[7016]or c.cold(7016,function()return ab,d,j,b,p,k end))(...)end
local function fF(...)return(c.F[7017]or c.cold(7017,function()return ab,b,x end))(...)end
function ab.fighting()local a=D.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function ab.battle(...)return(c.F[7018]or c.cold(7018,function()return ab,c,D,T,b,K,fF end))(...)end
local function e0(g,aA)g.alive=false;g.health=0;g.deathCause='violence';g.deathNote=aA;ab.f=nil;aB.checkDeathBio()end
local c9={{'+JIûĞ—BOHDü'},{'+JIBdUCVzÿ'},{'iUFÁhAÆà'}}ag.NAMES.front={'ø Ñ„'}function ag.ENDS.front(...)return(c.F[7019]or c.cold(7019,function()return ab,T,d,j,cv,y,b,K,k,e0,x end))(...)end
function ab.home(...)return(c.F[7020]or c.cold(7020,function()return ab,c,T,at,d,j,c9,b2,cv,J,y,b,p,x end))(...)end
function ab.promote(C)local V=b.Jobs.current;local R=b.Jobs.role(C);if not V or not R then return end
local gd=b.Jobs.role(V.roleId);local e=R[6]/gd[6]V.roleId,V.posTitle,V.tier,V.load=C,d(R[4],R[5]),R[3],R[8];V.basePay=z((V.basePay or V.weeklyPay)*e);V.weeklyPay=z(V.weeklyPay*e)
b.person.job,b.person.jobTitle=C,V.posTitle..' Â· '..(V.employer or'')end
function ab.desert(...)return(c.F[7021]or c.cold(7021,function()return ab,c,aB,d,Y,b2,b,p end))(...)end
local function e4(...)return(c.F[7022]or c.cold(7022,function()return ab,T,d,c9,ct,r,cv,y,b,p,L end))(...)end
J.later('army_call:big',118,function()return ab,d,J,b,p end)
function ab.week(g)local a_=ab.war()if a_ and ab.inArmy()and not ab.f and not a_.served and not J.q[1]and p.S(b.hero)then a_.served=1;J.push('army_call',{})end
end
D.ROLE[116],D.ROLE[117],D.ROLE[118],D.ROLE[119],D.ROLE[120]='seek','seek','truth','truth','truth'
D.CALL.soldier,D.CALL.command={'Ğ NBNSfKO.'},{'şBOæUFTOêAáå.'}D.THANKS.soldier,D.THANKS.command={'ú]K&RÁPdôLÕÒAeêGÀoÁÒWjö Ñ„Ë.'},{'÷YQ XJPjôÃIÆåF TDhKè.'}
ag.GAME.soldier,ag.GAME.command={''},{'^×V&'}c.reg('army',{reset=function()ab.f=nil end,week_end=a5,extra=function()return{f=ab.f}end,setExtra=function(f)ab.f=f.f end,screens={front=e4},})
end
do
local b=c.V
local d,J,bw=b.L,b.Scene,b.Days
local k,f9,cC=J.dice,bw.try,J.fx
local function y(m)return d(m[1],m[2])end
local function fy(bV,cb,fo,aE,eS)return function(g,s)if k(100)<=bV then return y(fo)..' '..cC(g,cb,s)end;return y(eS)..' '..cC(g,aE,s)end end
J.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return d,J,b,k,cC,fy,f9 end)for U,e in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bw.STREET[#bw.STREET+1]=e end
local bn=bw.TRADE
bn[16],bn[23],bn[24],bn[25],bn[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bn[14]={'d_case','q_defend'}function bw.fits(e)local P,v=J.mark(e),b.heat(b.hero)return not(P.cold and v>-1 or P.hot and v<22 or P.when and b.year<P.when or e=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local bA=b.Runs.EV
local function bo(w,B)if bA[w]then bA[w][#bA[w]+1]=B end end
for U,w in ipairs({'lorry','bus','call'})do
bo(w,{{'õL+AeÎCOGúAöFyRFCòL.'},{{'Ğ–ÈR'},{t=20,m=3,z=-6},{'Ğ£áZAt ô&TF[U]Ej ó'}},{{'úÑŠÈEKö'},{t=4,l=-6,z=4},{'ÀYCîJÔIÚe^GĞ§FjİzïÙ.'}}})
bo(w,{{'øBLÁDCÏÙHÿÒ×ùNGıUCDMqXM.'},{{'À'},{t=12,m=10},{'úruZ=qäDZPd*LÄ.'}},{{'ÀHÈKèË'},{t=1,z=2},{'ÛròÒ.'}}})
bo(w,{{'øByoC[F-KRÁÒiQRÚGøÚAÓ.'},{{'úD×VM=qK'},{t=18,m=10},{'úYZAöë=GøÚAîòd.'}},{{'ÀÔJÖAQ'},{m=-4},{'øÚAXNZAÃ^GÛRCJFw]Aßö.'}}})
bo(w,{{'Ğ“AÓôLÕ@e DHtGÀÔ+&há×VZ=qXMëÊR^L.'},{{'ÀHDÖ'},{t=8,m=4},{'ÀHÙGÀÔ+&hğï.'}},{{'ÀzQ=İİOö'},{t=2,l=-4},{'Ğ pIijGĞ“IÉDZRAL.'}}})
end
local ai=b.Way.EV
local function bj(w,B)ai[w][#ai[w]+1]=B end
bj('foot',{{'ÀÔ+AK DM@ñGÀHDEñI OFÕ@^.'},{{'õ'},{m=10,st=-8},{'÷ÒhDeÎÒCCKFŞ[DHUCÅó'}},{{'À'},{m=6,t=5},{'øwÉXåGõÙØDI&ÏEÉDM.'}}})
bj('foot',{{'şÔAy+örÍLÁhAÓPj æ.'},{{'÷ÃIR'},{t=40,s=35,m=8},{'şdFJFÚùqVáABA~.'}},{{'À^IÔM'},{t=90,e=-14,c=4,m=5},{'ÀHABêGìQZAA[ZAÖÔ.'}}})
bj('foot',{{'ĞœJADHÇ sÅqö*Q Bä~f~ïÒï.'},{{'Ğ dîÈï'},{m=10,st=-10},{'Ğ›ÏCDJEjGĞ¢ÆÁRCJCÅ.'}},{{'À '},{t=10,h=-1},{'ĞœéåC]FQEÆAd.'}}})
bj('foot',{{'øBDYCyÑŠUfûúDe]FJCoLÌ]ü.'},{{'ÀAáe]'},{t=20,m=5},{'Ğ‘EoLÌ]fÕFOBA-w×ùöÿCVù.'}},{{'ıpÈûUü'},{m=8},{'÷+öÿ*Ó& á×VZ=qKOZ .'}}})
bj('wheels',{{'øBáPDNZpICSÏGøA~ÆÉDNW ÓOGĞ£RßCyÿháÁ.'},{{'À'},{t=15,m=8},{'Ğ‘HZAuNGúÆJB ËFAyBKÕAáQ.'}},{{'Ğ˜ÈH'},{t=35,k=-1},{'Ğ‘HÍGĞ ^WÒÙhûHBNü.'}}})
bj('wheels',{{'ıLUT íEÆeGõd éÅZAOğ.'},{{'şÖÏEKt]'},{c=-3,s=30,m=10,t=25},{'÷ËÍO]rÌZAÆLJGĞ¢LIÑwOUó'}},{{'Ğœ+UŞÈ[Ø'},{t=15},{'øBÄÕC ËVC[pIØCNhANGõLïÙ.'}}})
bj('wheels',{{'Ğ£@eADM*GÀHDEFÁàFARÁ*N.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀHqspíû~o ËéWôSVTüGÛrDZAÃ].'}},{{'À~HÖH'},{m=10,t=5},{'ş-w+öÿhKÃÜiÏ.'}}})
c.reg('chance',{})
end
do
local b=c.V
local F,L,x,z,K=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local d,J=b.L,b.Scene
local p,T,k=b.World,b.Hero,J.dice
local function I()return b.elapsed or 0 end
local ar={last={}}b.Care=ar
local db={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function y(m)return d(m[1],m[2])end
local function cT(g,e)return z(e==1 and g.health or e==2 and g.energy or e==3 and g.satiety or g.stress or 0)end
local function aE(g,e)local m=cT(g,e);if e==4 then return m>=70 end;return m<=({35,18,25})[e]end
local function ad(...)return(c.F[7023]or c.cold(7023,function()return c,T,d,b,K end))(...)end
local function ca(bN,l,f6)return{bN,function()b.open(l,f6 or 1)end}end
local function fS(bN)return{bN,function()c.tx(function()b.Week.restDay()end)end}end
local function dS(...)return(c.F[7024]or c.cold(7024,function()return c,ar,d,b,p,ad,K,ca,x,I,fS end))(...)end
local function aA(...)return(c.F[7025]or c.cold(7025,function()return d,b end))(...)end
local function av(...)return(c.F[7026]or c.cold(7026,function()return d,db,y,b,K,F,dS,cT,aA end))(...)end
local function bT()b.screen='care';b.filter=4;av()end
local function aY(e)return{{'ÀîÈCKy'},function()b.Scene.after=function()b.open('care',e)end;return d('Û@áòÙDéqÄpJFwKÚN.')end}end
local function e8(e)return function(g)if k(3)>1 then return d('÷jEÉäFŞACÉDJ.')end
if e==4 then g.mood=K((g.mood or 60)-8,0,100);g.stress=L(100,g.stress+6);return d('õHPRzòÆJËGõJíäYJFÔ+AN.')end
if e==1 then g.health=x(8,g.health-4);return d('şPL DJEGú&P+Á sp.')end
g.health=x(8,g.health-3);return d('õÜàsrtSEEÆÃ&ùGÀÔSFXDZ.')end end
J.later('care_4 care_3 care_2 care_1',120,function()return J,aY,e8 end)local function bH(g,aT)if not g.alive or b.noEvents or b.Army and b.Army.f or not p.S(b.hero)or b.EduLaw.prisonDays>0 or J.q[1]or b.Way and b.Way.cur then return end
local t=p.city(b.hero);if not t or t.ghost then return end
for U,e in ipairs({1,4,3,2})do
if aE(g,e)and I()-(ar.last[e]or-99)>=12 and I()-(ar.any or-99)>=4 then
ar.last[e],ar.any=I(),I();J.push('care_'..e,{})if aT and not aT.stopReason then aT.stopReason=y(db[e])..': '..cT(g,e)..'.'end
return
end
end
end
ar.remedies=dS
c.reg('care',{reset=function()ar.last,ar.any,ar.guest,ar.cup,ar.walk={},nil,nil,nil,nil end,day_step=bH,extra=function()return{l=ar.last,a=ar.any,g=ar.guest}end,setExtra=function(f)ar.last,ar.any,ar.guest=f.l or{},f.a,f.g end,screens={care=av,nerves=bT}})
end

end