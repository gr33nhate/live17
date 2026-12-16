local q=L17
do
local a=q.V
local F,R,B,O,M=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b=a.L
local o,aC,v,cZ,x,W=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local G=v.dice
local function K()return a.elapsed or 0 end
local t={due={},next=150,sown={},n=0};a.Echo=t
local function ap(h,c7)return G(100)<=M(c7+((a.person.stats or{})[h]or 5)*6,8,92)end
local function ai(c,i)if c.cash<i then a.err=b('øZ@*QKf:DT ')..a.dollars(i);return true end end
local function ao(c,bQ,dS)return B(dS,R(O(c.cash*bQ),60000))end
local function ac(c,i)c.cash=c.cash+i;return a.dollars(i)end
local function T(i)local A=o.S(a.hero);if A then cZ.addFame(A,i)end end
local function aS(e)local j=a.Jobs.current;if not j then return''end
j.basePay=B(4,O((j.basePay or j.weeklyPay)*e));j.weeklyPay=B(4,a.Jobs.effectivePay(a.person,j.basePay,j.craftId or 3))return b('Ğ–W@ZÊN ')..a.dollars(j.weeklyPay)..b('  ö.')end
local function bi(k,bU,aG,eh)W.addContact(k.n,b(bU,aG),o.S(a.hero)or 1,eh or 40);return k.n..b(' ÊNAA +~.')end
local function aN(bU,aG,dJ,dd,dG)aC.openCase(o.S(a.hero)or 1,b(bU,aG),dJ,dd,dG or 14);return b('Ğ‘ .')end
local b1={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}t.BACK=b1
function t.remember(am,ah,I)local w=b1[am]if not w or#t.due>=24 then return false end
for aa,f in ipairs(t.due)do if f.k==w[1]then return false end end
if t.sown[w[1]]then return false end
if w[4]~=nil then I=w[4]end
if not ah or I==nil or w[4]~=nil then ah,I=a.Foe.somebody(nil,I)end
local d=w[2]+G(w[3]-w[2]+1)-1
t.due[#t.due+1]={k=w[1],d=K()+d*365+G(300),y=a.year,n=ah,f=I and true or false,j=w.job and 1 or nil}return true
end
local da=v.choose
function v.choose(h)local f=v.q[1]local _=da(h)if _ and f then
f.i=h;t.remember(f.k..h,type(f.a.n)=='string'and f.a.n~=''and f.a.f~=nil and f.a.n or nil,f.a.f)
if a.Habit then a.Habit.scene(f,h)end
end
return _
end
v.add({sd_share={t={'Ğ“Çô^K]'},x={'ìC {v}CWJrLBëE[JC*Ö ÇôFìWA]ZÌ=ÍVãKÛJ,î +QPáGOM G=~ÉF{n} ÁiAEL qQ ÇÈ.'},
o={{{'sÒJHğÁOEÎ'},function(c)return b('õOWô+w')..ac(c,14+G(8))..'.'end,{'{n} {ëà*|ëà*Y}K@L {q|qY}VGÉPJrFsG {|Y}VGDQ.'}},
{{'÷MXHVG h@ÉJAî='},function(c)return b('ìPØôJCZ')..ac(c,34+G(12))..'.'end,{'{n} {ó|óY}ByåéwûĞ‘@QüFĞ§ëDhö {|+} {RQ|RQY}OÕÊ.'}}}},
sd_key={t={'ßPÎî'},x={'{n}CGoAKNCÄÅ[TLP@QeFûsNotpIFøŞÖ@ÊFĞ•JÆè,Ş[ZGVGCEoİÔü.'},
o={{{'õHLÆŞÖ@H'},{stress=6},{'ÀEÔCEJÄëKHKÜFĞ§Å[iÜJ,KäÆAç.'}},{{'úÖHîö'},function(c)return b('õÎ&BrÛLKfFìAJ ')..ac(c,30+G(20))..b('VBrÛñJ.')end},
{{'ÃÖHKN'},{mood=-4},{'Ğ¨CRJrAUFsG ÿÁÄ-G.'}}}},sd_exam={t={'Ğ‘QAPêÜù'},x={'{n},LñhÜSK]IV{R|RY}ACGJËiUNoQLDZÅQOH:DQ $14^dQLB=GF{ú|ú+}Æİo,İG×M@QV^AdÏÈ.'},
o={{{'ş '},function(c)local i=14;if ai(c,i)then return false end;c.cash=c.cash-i;c.mood=R(100,(c.mood or 60)+8);return'-'..a.dollars(i)..'.'end,{'÷AXYèYŞÖMwûşhFõNÎü.'}},
{{'ûĞ£ÙejTL Òrü'},{stress=2},{'{ú|ú+} {ÈÎ|ÈÎY}L {Á|Y}LMHjG^CYÒ.'}}}},})v.add({ec_doctor={t={'Ğœ=àC qÈ'},x={'õIÄ*QAò,CUÛQPÈLtSCÅ&Fû{m}ÔFĞ›ÚËjRFìjf G[É*ÿJüF{n} ÊN Ç,L ÇÈiÆSÆKEó.'},
o={{{'Ğ›æÆ^PÅ'},function(c,k)c.illness=0;c.inj=nil;x.heal(c,35);t.doc=k.n;return b('ìyàJğÁVG^JFĞ›åAu ÊNdYTLdPNhwIAÔPÉ@QCF')..bi(k,'Ğ²Ñ€Ğ°Ñ‡, ĞºĞ¾Ñ‚Ğ¾Ñ€Ğ¾Ğ³Ğ¾ Ğ²Ñ‹ ÑĞ¿Ğ°ÑĞ»Ğ¸','the doctor you saved',80)end},
{{'÷MXHVGáGdJÆÉ'},{mood=10,stress=-15},{'ûĞ£Au I^ YÚU,ŞANÁÈü,CMXPLğÁ×TÉ yMR@.'}}}},
ec_bank={t={'Ğ“WCdëí'},x={'ĞœWÚÄWçpñhUCGJ~i+AÔWFû{m}ÔFĞ¯ GÎVÉ @JAEFĞ¯ G[ğÁCüF{n}DZJeVİGLëT.'},
o={{{'ûĞ¯Líe<|r>FÀERü'},{mood=6,stress=-14},{'ûĞ¯ Gäü,CMXPLOôÎA y.'}},{{'şHdRqLiÏ'},{stress=10,mood=-8},{'÷dÔàFìOUZStCO.'}}}},
ec_pupil={t={'Ğ¢CîfÈ'},x={'øiIöÿPÓo ùLPØ+J@QeiAÍSjØF{n}Fõ {m}ÔPp@pAéòÚCW],Aöå ûüFĞ¢QItCOèDÁ.'},
o={{{'sEÙèÈ'},function()return aS(1.3)end,{'úO,DZ^ ùÑ„ÇFûĞ­GÉjf^àJ:C+åYCà*,OGCü.'}},
{{'sEÙîC*ÈKğ'},function(c)T(10);c.hasRec=true;return aS(1.08)end,{'÷*ÈèJAjFßPT *JMCAÍ Ñ„éJ.'}}}},
ec_drill={t={'ı@ITCNW'},x={'øiIöÿÉ@AuPTSF{n}Fõ {m}ÔÉOYJ Spæ@IËCNWFûÀ&@ÊrFĞ£jfKAuOÇãU^CYü.'},
o={{{'sÏLèÜRCNW'},function(c)if ap(4,15)then return b('ìÉGàJ SCéVXîFĞ£IöÿOçCNWA×ÕF')..aS(1.2)end;c.energy=B(0,c.energy-20);return b('ìLMJtAãI,ArCYCÅqFıîàCïJrP.')end},
{{'Ğ˜ôUHe'},{stress=-6,mood=4},{'ûş YTFĞ¯OGKeNpDOYü.'}},{{'ú'},function()return aS(0.88)end,{'Ğ—F÷NWPdİR.'}}}},
ec_bridge={t={'Ğœ '},x={'ĞœRVXêGÖAA {m}ÔpJ^CGZ~NVÁA qÕFsDD~SDZWVEZÈF{n}L íQiätØ{|}C*ÇöCQ.'},
o={{{'sREÙî^C]'},function(c)local i=ao(c,0.3,120);if ai(c,i)then return false end;c.cash=c.cash-i;T(15);return'-'..a.dollars(i)..'. '..b('ßŞÖÏDGÆCE,OãÉ.')end},
{{'÷@JHğÁ^OàM'},function()if ap(5,10)then return b('sàMiçJFúæ&åA Ñ„éJö,îOd Eã.')end;return b('sàñIUêöêN*F')..aN('Ğ’Ğ·ÑÑ‚ĞºĞ° Ğ·Ğ° Ğ¼Ğ¾ÑÑ‚','A bribe for the bridge',300,700)end},
{{'À&+He'},function(c)T(6);c.stress=B(0,(c.stress or 0)-20);local l=aN('Ğ’Ğ·ÑÑ‚ĞºĞ° Ğ·Ğ° Ğ¼Ğ¾ÑÑ‚','A bribe for the bridge',150,200);local at=aC.legalCase;if at then at.prisonDays=B(3,O(at.prisonDays*0.5))end;return b('ÃÆP[FÀ&+UñIoCEF')..l end}}},
ec_geranium={t={'Ğ“I^PÜ'},x={'õòQİÕEI^OÚ~UZIFûĞ‘È+VS]& {n}F{m}Ô,tOCTFú+İYOZÑGSPÎ ü.'},
o={{{'ß@HiJù ÁLf'},function(c)local i=ao(c,0.05,25);if ai(c,i)then return false end;c.cash=c.cash-i;T(6);return b('Ğ¢JÈLCMïMw')..a.dollars(i)..'.'end,{'siJùZÊN ÓjhfÜ.'}},
{{'ûĞ‘BYVOÚü'},function(c)c.stress=R(100,(c.stress or 0)+8);if aC.legalCase then aC.legalCase.prisonDays=O(aC.legalCase.prisonDays*1.5);return b('õÍKWAJŞö[,LáGSòQF÷EOÆÉIRQAOGI×X.')end;return aN('ĞĞ°Ñ€ÑƒÑˆĞµĞ½Ğ¸Ñ Ğ¿Ñ€Ğ¸ ÑĞ½Ğ¾ÑĞµ','Offences during a demolition',120,20)end}}},
ec_pot={t={'Ğ“  ö'},x={'÷*ÇC IöiNYLPØôYpçÿU^ QIT JRwûĞ¢VGA {m}ÔÆC*CTÙjfAïRCtÅüFÀ&Á{|Y} S {n},Lî*&=TêGÖ.'},
o={{{'õHÔLêN'},function(c)return b('õêNZ')..ac(c,120+G(160))..b(':P+êY^OÓEËVOÓEU ÁÔE.')end},{{'õH G=~Ô'},{mood=14,fame=8,stress=-10},{'şfOJ^ Y]ÈFĞ“I ùQÁV~[ ÓQ.'}}}},
ec_driver={t={'Ğœ'},x={'sCGo JööjÎFĞ˜òËjQjURwûÀE! {m}Ô! ĞœjÛAASÜ-qGIÜ!ü {n}AoC~ÖL ÁAu^òÚC*ùKeH Q.'},
o={{{'ÀEHCDAòÜ'},function(c,k)c.mood=R(100,(c.mood or 60)+18);c.stress=B(0,(c.stress or 0)-20);return b('ìKJ ÚFş@×XF')..bi(k,'Ğ¼Ğ°ÑˆĞ¸Ğ½Ğ¸ÑÑ‚','engine driver',60)end},{{'sEÙBë]ÙAOÈ'},function(c)return b('Ğ“Ç ÓOS[FìW ')..ac(c,60+G(80))..'.'end}}},
ec_will={t={'÷ML^hR]'},x={'{n}Lî*&=TêGÖÄ*QğwûĞ§WçÕV~GÖA {m}ÔANÎêÍÁLOYñÕüFĞ¥ddíãVãÉÒ.'},
o={{{'À&H^hR]'},function(c)return b('õtØWr ')..ac(c,200+G(300))..b('LOQñÈFsQAo ET.')end},{{'ú[HKfèöKñ'},{fame=16,mood=12},{'À&ö^@JALfFìèJVG^ÆSŞJMöe.'}}}},
ec_pigeon={t={'Ğ“ğÁAÒ'},x={'õuO+~éJCDËÄWç~w{n},É[ÁCLOFßCGZÑ„GIÑ„ñÈFì ÁiäAÒJ,A {m}Ô,AÄêÍ=.'},
o={{{'õNÎH $24Lİùf'},function(c)local i=B(48,ao(c,0.02,48));if ai(c,i)then return false end;c.cash=c.cash-i;c.hasRec=true;return'-'..a.dollars(i)..'. '..b('÷ïJrtSFõKJ q~f[ùö ûãWçÕCtSñçHöü.')end},{{'s@JHñÕ'},{stress=12,mood=-4},{'ûĞ•Á @J Ğ§RTHü,CMXJALOÅqJAPTFĞ¢CÒÔ.'}}}},
ec_film={t={'õGE×'},x={'{n}KNoêEÕCBÁ~F{m}Ô,AGE×,É Wor×Z[IFûĞ¥ECÑŠÁMFıo^BHLJO[&H íQ?ü'},
o={{{'ıÙBÁÕ'},function(c)local i=ao(c,0.1,40);if ai(c,i)then return false end;c.cash=c.cash-i;return'-'..a.dollars(i)..'. '..b('ÀÁMÔqYæI]FßÒe,P+dYP+.')end},{{'sMXH ÁCÅA ÈTÊq'},function(c)if ap(5,20)then T(10);return b('ìêfÏE@JñCùfFÃ ÓÓ*LİR.')end;T(-15);return b('ÃjåFsGæG-GCE,ANÎ JKfp C*Õ.')end}}},
ec_school={t={'Ğ£IfË I@'},x={'ø^å=U I@TSBMŞÖ@Q JUöL ÁAu^OTÕF{n}Fõ {m}ÔPİeæAAdLOà ~VXiÓ.'},
o={{{'ÀEMÏHetêÜT'},{mood=16,stress=-14,fame=6},{'úOMXiÓwûĞ›]tCOKJÜü.'}},{{'sEÙ×ÌLJpM'},function(c)c.hasRec=true;return ac(c,50+G(70))..b('p[ML q~f[ùFĞ£IP G[VØÏVÍGîN.')end}}},
ec_boss={t={'Ğœ=àCpMé'},x={'ıAOÑŠóQÄÁ+j+F{n}îApÈA {m}ÔVÊNpÈîe FûìjfAKWAJFĞ§S Óo?ü'},
o={{{'ş'},function(c)local l=ac(c,150+G(200));if G(100)<=30 then return l..b('FøïI ÕödJBëËF')..aN('Ğ”ĞµĞ½ÑŒĞ³Ğ¸ Ğ±Ğ°Ğ½Ğ´Ñ‹','A gang\'s money',120,120)end;return l..b('F÷à*JjåLP.')end},
{{'Ğ§GÉÍLáGS'},function(c)if ap(5,12)then c.mood=R(100,(c.mood or 60)+15);T(6);return b('Ğ§ëÔPŞÖBMöFĞ¥y ÓEVIÈğÁ ÿÁ Ñ„E.')end;return b('úpïeLpÖPTFõT S^Ji GSCÅS I@.')end}}},
ec_violin={t={'ıùNKÄë'},x={'ĞÑ„^ArpÌw{n},C&MFõUj~wûsÿQeÄWçÕCAXYV{m}ÔüFõBN] KAujGVÚ^OZë.'},
o={{{'sÏ^êùN'},{mood=22,stress=-25,fame=6},{'ßjhfTÄRÄëİÎYrFĞ“],AN.'}},{{'ÀëE[HjG'},function(c)return ac(c,25+G(15))..'.'end,{'Ğ§ëCÅqY^ÄSÄWçMArAN.'}}}},
ec_books={t={'Ğ§QZeàæU'},x={'ıtOÑŠJ & ÊyF÷*ÇMCC~V{m}ÔwUP+pçÿYAVÕAf GäF{n}VÁ {Î|ÎM},OÅíQpTÙ.'},
o={{{'Ğ§'},function(c)local j=a.Jobs.current;local A=j and j.craftId or 11;x.gainCraft(c,A,8);c.stats[4]=R(10,(c.stats[4]or 5)+1);c.stress=B(0,(c.stress or 0)-10);return b('ı      ûıü. Ğ£ +1, ')..x.craftName(A)..' +8.'end},{{'úÖHAK]ZJÊÕ'},{fame=18,mood=12,trust=8},{'şQÄ*ö^æÖ=ùFõfÉ[öpİà*T.'}}}},
ec_union={t={'ıGÔ]&Şğ'},x={'sC*Õ {m}Ô[L GSVGÉÍAK]BNF{n} {&Á|&Y}Şp]ÚwûøfC]ÄWçAiIçFso,PØ=TZCéü.'},
o={{{'ìRÙBNhDé'},function(c)T(22);if a.Mayor and a.Mayor.camp then v.ext.votes(c,12);return b('Ğ˜ +22,  +12.')end;return b('Ğ˜ +22. ø     .')end},{{'sEÙpC:jGOÍ'},function(c)c.hasRec=true;return aS(1.15)end,{'şJFĞ ÕOóJêEãVãñIJr.'}}}},
ec_method={t={'ĞœGKqGI'},x={'ûĞœGKqGIüKJBqéöFõ íQCÛ,AiATVG &@J^æô*ùpCQFıô*ù {m}Ô[,AF{n}LêoQLÿQ GI.'},
o={{{'À&ÏñAGEOWôTæô*ù'},function(c)if ap(4,20)then T(14);return b('sWôÈñJrFõt ')..ac(c,250+G(350))..'.'end;return b('sWôMONYrFşqGCT@èY WÈ.')end},{{'sEÙKqGIOÒJHe ÏÓ'},function(c)return ac(c,80+G(60))..b('LK@ ÿM W.')end}}},
ec_bench={t={'÷*&C íG'},x={'÷NV~GÖÉA {m}Ô^@JBRÁ,CT@O+Úew{n}ñIQOVG SANÎJFÀNCGoC*&C íGFúğÁ ÿÁCGo.'},
o={{{'sHLOÙBN]Kë]'},function(c)local i=ao(c,0.04,20);if ai(c,i)then return false end;c.cash=c.cash-i;T(8);return'-'..a.dollars(i)..'. '..b('sKë]OØôJCMïÕF÷*&CL^~Üùtà*.')end},{{'ÀEÏ,OAEU'},function()T(-8);return''end,{'ûĞ­GP<|> GÕOØô<|>ü,CMXC*&FÀHiÆS ZM.'}}}},
ec_grid={t={'÷hC qÁ~'},x={'Ğ£OÑŠ[ÄWçCiWF{n},AñhOòQF÷,İÕEV{m}ÔFûĞ¯DZÇíHeFÀEG ÓÊOÅqHVM ÁÄRËÄWçü.'},
o={{{'s@HpCG'},function(c,k)c.stress=B(0,(c.stress or 0)-8);return bi(k,'Ğ±Ñ‹Ğ²ÑˆĞ¸Ğ¹ ÑĞ¾ÑĞ»ÑƒĞ¶Ğ¸Ğ²ĞµÑ†','a former colleague',45)end,{'Ğ•PjhfTFĞ¥yttæEÈ,Oè.'}},{{'øŞÖ@H'},function(c,k)if not a.Foe.alive()then return a.Foe.make(k,'power',55,'truth')end;c.stress=R(100,(c.stress or 0)+8);return b('Ğ£CGiKNtiI.')end}}},
ec_dunce={t={'øIô=T,îæI]'},x={'Ğ˜CGJùèY GØæUíFßBN]CIUùwûĞ£oöV~GÖA {m}ÔDZXNÎüFĞGw{n}FĞ¤ S ÊNiåğ,LğPöe * ä.'},
o={{{'sH^ S yùö'},{mood=18,fame=12,stress=-10},{'úÉ@AuætFì qJFøIô=T,îæI].'}},{{'sEÙKf^ ~'},function()T(20);return aS(1.15)end,{'Ğ¨~YOàYæÖ,ÉOàJèÕ.'}}}},
ec_born={t={'Ğ˜O^hR'},x={'ßOEZ{n}wûĞ¥G,CÜ,P+ WF{m}ÔFĞœf^@JAÄHAuVG=~BNhYJFĞœT iAuOr?ü'},
o={{{'õHAiãUÈ'},function(c,k)T(8);c.mood=R(100,(c.mood or 60)+12);return bi(k,'Ğ²Ğ°Ñˆ ÑƒÑ‡ĞµĞ½Ğ¸Ğº','your pupil',75)end,{'Ğ§ëÔ {|+} {|Y}^ G ZGFĞ›dYiäKÇí.'}},{{'úIÙACGJùiÙe'},function(c)local i=ao(c,0.04,20);if ai(c,i)then return false end;c.cash=c.cash-i;T(14);return'-'..a.dollars(i)..'.'end,{'ÀrÛèÓòjeù,ONiäAIãË.'}}}},
ec_honest={t={'Ğ¢SVãRTS'},x={'õ {m}ÔÉİIJKW,OGÄGŞ[JBrÅCF{n} {|Y} G[^ GCGEÜFĞ¢N {|+}jUR,L {|}DfÄWçV~GÖİÖ@QÄRT.'},
o={{{'÷YÙe^ñQ×AÔ'},function(c)T(16);c.hasRec=true;return b('ÀNÔTI ')..ac(c,150+G(150))..'.'end},{{'úMXHe,îÉÙÄö'},{mood=12,stress=-10},{'Ğ§ddBf.'}}}},
ec_fair={t={'sWô+ ÇôM'},x={'øCÔE[ {c}æYQeAÄëiJùF{n}V{m}ÔVÇô^K]FûĞ¯ G[ANON{|}VGKOEÎFĞ•JÄG,É +QKNü.'},
o={{{'sEÙCëHC*ÇöCÅH'},function(c)local at=aC.legalCase;if at then at.prisonDays=B(3,O(at.prisonDays*0.4));at.fine=O(at.fine*0.4);return b('÷*EÆ^JVXG^Jî]KWF÷EL IÑ„jfZÌ=ZãA].')end
if c.traits and c.traits.record then c.traits.record=nil;return b('ÀÕCJOAQÓRF÷ÅRd=ÍDQ.')end;c.hasRec=true;return b('÷ÏIHPMXWrÆãSFõKJ q~f[ùöC NÌ.')end},
{{'ÀE[H ÿÁP ÇôAïR'},function(c)return b('õOWô+ ')..ac(c,120+G(120))..'.'end,{'÷à*JOPNhLğ.'}}}},ec_judge={t={'õAØH'},x={'õuÉ@JACOBRÕFõÓoCF{n}F{m}ÔVÇôVûh@ÉJAî=üF÷ JØQKWLDZGEoeFûĞAh ARQ{|} GSOÕÊü.'},
o={{{'õNÎHtCİùf*é'},function(c)local i=ao(c,0.12,60);if ai(c,i)then return false end;c.cash=c.cash-i;return'-'..a.dollars(i)..'.'end,{'÷Bëà*{|}LOó{|}ByåéwûĞ‘@Qü.'}},
{{'÷MXHèğwûĞ¯AuPÛÎ<|>ü'},function(c)T(-4);c.stress=B(0,(c.stress or 0)-15);if ap(5,25)then return b('Ğ¢+FsGBMpÖYrwû÷G=~ QjZÓÊWriHáGğF÷]ÌËü.')end;return b('ûÃÜoAİG~üF')..aN('ĞœĞ¾ÑˆĞµĞ½Ğ½Ğ¸Ñ‡ĞµÑÑ‚Ğ²Ğ¾','Fraud',120,60)end},
{{'ø '},function()return b('şWPBRAÇC*W GRF')..aN('ĞœĞ¾ÑˆĞµĞ½Ğ½Ğ¸Ñ‡ĞµÑÑ‚Ğ²Ğ¾','Fraud',180,180)end}}},ec_key={t={'À '},x={'ûìOUZS?ü {n}LCGJù,CPÒTFĞ§Å[V{m}ÔFõDÁdJBrÛ,L-XêGÖOGCïUWrBIo=R]FìÆŞÖJFúáG +ö.'},
o={{{'À&HdYS[TH'},function(c)T(12);c.hasRec=true;return b('ı: ')..ac(c,200+G(200))..b('LdQABN ^ öÌBI.')end},{{'÷EÙVGdWABrÛ'},{stress=4,mood=12},{'õ×MXJFĞ¢NÉ GZIUZãÅ[.'}}}},
ec_keybad={t={'À'},x={'{n}Coe^EÏLæYÁ^CGPSqiSWdÛFûĞ§Å[V{m}ÔFĞ‘áÏBÄWçİÒKH QFĞ¯DZXKfíéFĞ¯ ÓVGÉ +J SLü.'},
o={{{'ìHLCEÙVãOÅ'},function(c)local i=ao(c,0.12,40);if ai(c,i)then return false end;c.cash=c.cash-i;c.stress=B(0,(c.stress or 0)-10);return'-'..a.dollars(i)..'. '..b('ú Õ WÕFĞ oLDCæDZS]&VEZÖ.')end},{{'ûøZ+öDM~SÄÅ[+ü'},function(c,k)c.stress=R(100,(c.stress or 0)+15);c.mood=B(0,(c.mood or 60)-12);if not a.Foe.alive()then return a.Foe.make(k,'law',70,'lie')end;return b('Ğ£SWdÛPØe^CGy.')end}}},
ec_prof={t={'şpB=G'},x={'úÖML {m}Ô[ÆñIYF{n} {NÎe|NÎYr}:İÑ„VVãÅ[æUFÀNKW {|+} {&Á|&Y}æAFûĞ¯ {ÿ|ÿY}ANÎHü.'},
o={{{'õ '},function(c)return ac(c,180+G(220))..b('Fsà*TCİùf*é,têÈ.')end},{{'ûõNUê-U ÿÁü'},{fame=14,mood=16},{'úföACGJùiJBÊEFõB=G.'}}}},
ec_noexam={t={'÷YMAhÅH'},x={'ßCYÒAÉ@Q^YÎö {n}Fõ {m}ÔDZ@ÏW^dQFßOAhÅR Ñ„Vï~LæI]FûĞ£ÙejTL ÒrüVS]& {|+}diÈ.'},
o={{{'úYÏHiÁCu'},function(c)local i=ao(c,0.08,40);if ai(c,i)then return false end;c.cash=c.cash-i;c.mood=R(100,(c.mood or 60)+12);T(8);return'-'..a.dollars(i)..'.'end,{'÷AECf ÕFÀ=G Õ{|}C{|}.'}},{{'õH^YÎöLiÏ'},{mood=-10,stress=6},{'şÛÉpQJVGA^YTLIy+PMFõAO=.'}}}},
ec_theft={t={'÷*EKW'},x={'øhtÉÌEV {n}L íQæYÁBNhAéOäÊİG~F÷*ÖîËKY,AÍLVêÍÁFûÃIAîNFĞ§GCMQLIÊ?ü'},
o={{{'ûşVI<|>FĞ uM,OãBëØ<|>ü'},function(c)if ap(5,25)then v.ext.votes(c,8);return b('Àÿ   . Ğ“ +8.')end;v.ext.votes(c,-7);return b('ÃUJ G=~BN]CW]FĞ“W -7.')end},
{{'ìÕÙİG~'},function(c)local i=ao(c,0.12,50);if ai(c,i)then return false end;c.cash=c.cash-i;return'-'..a.dollars(i)..'. '..b('õîNOYC*HPòR.')end},{{'ûĞ­GPTÑ„éyùü'},function(c)if ap(6,10)then return b('sNJFúTÑ„éyùVS],PÒe.')end;v.ext.votes(c,-14);return b('sİG~WAOrL &T I@FĞ“W -14.')end}}},
ec_ledger={t={'õGIæUí'},x={'õ×íÉÌE {n}LdíNèÓoCj~FõjAGIæUíV*CÛVZXT,C~=~ÉAJLòËFûĞ¯ IU{|}FßAeÈCåF÷åVMQe,èÁü.'},
o={{{'õNÎHAGAòÎ'},function(c)local av=a.Mayor;local i=R(av.took,B(60,O(c.cash*0.4)));if ai(c,i)then return false end;c.cash=c.cash-i;av.took=B(0,av.took-i);av.susp=B(0,av.susp-25);v.ext.votes(c,4);return'-'..a.dollars(i)..'. '..b('À   . õ ,  . Ğ“ +4.')end},
{{'ıÙjåU'},function(c)local i=ao(c,0.15,60);if ai(c,i)then return false end;c.cash=c.cash-i;return'-'..a.dollars(i)..'. '..b('ĞœñJFĞ‘íNiYæjö.')end},
{{'ß@HáGOÒ~'},function(c)local av=a.Mayor;if G(100)<=45 then return b('sNè+JÆIÌàFsNPÒe.')end;av.susp=R(100,av.susp+25);v.ext.votes(c,-15);return b('ıUíBYAPÒ~WTFĞ“W -15,OÚqUd=Í.')end}}},
})local c_={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function en(c)local u=o.S(a.hero)if not c.alive or a.noEvents or not u or v.q[1]or(aC.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local A=a.Mayor and a.Mayor.camp
if A and t.voted~=A.day then
t.voted=A.day
local aL=a.Street and a.Street.get and a.Street.get()local ag={}if(a.Mayor.took or 0)>0 then ag[#ag+1]='ec_ledger'end
if aL and(aL.rep or 0)>=6 or c.traits and c.traits.record then ag[#ag+1]='ec_theft'end
if ag[1]then local i,I=a.Foe.somebody();if v.push(ag[G(#ag)],{n=i,f=I,c=u})then return end end
end
for h,f in ipairs(t.due)do
if K()>=f.d then
if f.j and not a.Jobs.current then f.d=K()+180;f.w=(f.w or 0)+1;if f.w>12 then table.remove(t.due,h)end;return end
t.f=f.f
if v.push(f.k,{n=f.n,f=f.f,c=u,m=tostring(f.y)})then
table.remove(t.due,h);t.sown[f.k]=1;t.n=t.n+1
a.Past.add(v.say(v.defs[f.k].t,{})..b(':ANÎe ')..f.y..b(' .'),true)end
return
end
end
if t.doc and K()>=(t.docDay or 0)then
t.docDay=K()+365
if c.health<85 or(c.illness or 0)>0 then c.illness=0;x.heal(c,20);a.log(b('Ğ—'),t.doc..b('É@AuC,PÅqLÉyàFĞ‘YT.'))end
end
if K()>=t.next then
t.next=K()+260+G(300)local aY,ag=x.age(c),{}for aa,l in ipairs(c_)do if not t.sown[l[1]]and aY>=l[2]and aY<=l[3]then ag[#ag+1]=l[1]end end
local e=ag[1]and ag[G(#ag)]if e then local i,I=a.Foe.somebody();if v.push(e,{n=i,f=I,c=u})then t.sown[e]=1 end end
end
end
q.reg('echo',{reset=function()t.due,t.next,t.sown,t.n,t.doc,t.docDay,t.voted={},80+G(200),{},0,nil,nil,nil end,week_end=en,extra=function()return{d=t.due,n=t.next,s=t.sown,k=t.n,o=t.doc,p=t.docDay,v=t.voted}end,setExtra=function(g)t.due,t.next,t.sown,t.n,t.doc,t.docDay,t.voted=g.d or{},g.n or K()+100,g.s or{},g.k or 0,g.o,g.p,g.v end,
})
end
do
local a=q.V
local R,B,O,M=q.math.min,q.math.max,q.math.round,q.math.clamp
local b=a.L
local o,v,x,aB=a.World,a.Scene,a.Hero,a.Jobs
local G=v.dice
local function S(D)return b(D[1],D[2])end
local function K()return a.elapsed or 0 end
local r={on={},seen={},no={},lines={}};a.Habit=r
local c3=3
local aD={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for e=2,13 do aD['fc_'..e]=2 end
for e in pairs(v.defs)do if e:match('^q_')or e:match('^d_')then aD[e]=aD[e]or 2 end end
r.ROUTINE=aD
local c4={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function am(f)return f.k=='trip_offer'and'trip_offer:'..f.a.k or f.k=='trip_end'and'trip_end:'..(f.a.g or 1)or f.k end
local function ay(l)r.lines[#r.lines+1]={K(),l};if#r.lines>8 then table.remove(r.lines,1)end end
local function ch(l)return(l:gsub(' Â· .*$',''))end
function r.did(e,h,bY,bL,ee)if r.off or r.no[e]or r.on[e]then return false end
local l=r.seen[e]if l and l[1]==h then l[2]=l[2]+1 else l={h,1};r.seen[e]=l end
if l[2]<(ee or c3)then return false end
r.on[e]={h,bY,ch(bL)};r.seen[e]=nil;a.dirty=true
return true
end
local b3={'ş=ZÑG qQeCÅ,PTCE~ALGDhJFúïUHwûşYüVûÀ&Èü.'}local function cM(f,h)return aD[f.k]and not(f.k=='hand_call'and h==1)and not(f.k:match('^care_')and h==#v.options(f))end
function r.scene(f,h)if r.busy or not cM(f,h)then return end
local H=v.options(f)[h]if r.did(am(f),h,v.say(v.defs[f.k].t,f.a),H and v.say(H[1],f.a)or'',aD[f.k])then f.r=f.r..'\n'..S(b3)end
end
function r.button(f,d)if r.off or not f.i or not cM(f,f.i)or r.on[am(f)]then return end
local e,l=am(f),v.options(f)[f.i]if not l then return end
a.btn(8,R(d,640),464,54,b('õh qH * äVAE'),function()q.tx(function()r.no[e]=nil;r.on[e]={f.i,v.say(v.defs[f.k].t,f.a),ch(v.say(l[1],f.a))};r.seen[e]=nil;f.r=f.r..'\n'..S(b3);return true end)
end)end
function r.trip(k,c6)local j,c=aB.current,a.person
if not j then return nil end
local J=k.m
if c6 and G(12)<=(c.stats[5]or 5)+1 then J=J+B(1,O(J*0.6))end
local N=G(12)<=((c.stats[4]or 5)+(c.stats[3]or 5))/2+1 and 3 or G(6)==1 and 1 or 2
local i=J*k.n+O(j.weeklyPay*({0,0.1,0.25})[N])
local aU=({0,1,3})[N]+(k.k=='study'and N>1 and 3 or 0)c.cash=c.cash+i;c.energy=B(0,c.energy-12);c.mood=M((c.mood or 60)+N,0,100)if aU>0 then x.gainCraft(c,j.craftId or 3,aU)end
a.Trip.no=0;a.Trip.count=a.Trip.count+1
return b('~ÛEMA F')..o.title(o.Cities()[k.c])..', '..k.n..b(' .: ')..'+'..a.dollars(i)..(aU>0 and b(',  +')..aU or'')..(N==1 and b('VdyM')or'')
end
local cD=v.push
local function d2(f,p)local de=v.defs[f.k]local H=v.options(f)[p[1]]if not H then return false end
local bI,c=H[2],a.person
if type(bI)=='table'and(bI.cash or 0)<0 and-bI.cash>c.cash*0.25 then return false end
local Q,d1,a0,c5=v.q,a.screen,a.err,v.after
local c9=c.cash
v.q,r.busy={f},true
local _,s=pcall(v.choose,p[1])local dW=v.q;v.q,r.busy=Q,nil
for aa,g in ipairs(dW)do if g~=f then Q[#Q+1]=g end end
a.screen,a.err,v.after=d1,a0,c5
if not _ or not s or not f.r then return false end
local y=c.cash-c9
ay(v.say(de.t,f.a)..': '..a.lower(p[3])..(y~=0 and not p[3]:find('$',1,true)and' ('..(y>0 and'+'or'-')..a.dollars(math.abs(y))..')'or''))return true
end
function v.push(e,k)local p=not r.off and aD[e]and r.on[am({k=e,a=k or{}})]if not p or r.busy then return cD(e,k)end
local i=#v.q
if not cD(e,k)then return false end
local f=v.q[i+1]if not f then return true end
if e=='trip_offer'and p[1]<=2 then local l=r.trip(f.a,p[1]==2);if l then table.remove(v.q,i+1);ay(l);a.log(b('ı'),l)end
else table.remove(v.q,i+1);if not d2(f,p)then table.insert(v.q,i+1,f)end end
return true
end
local d3=aB.workShift
function aB.workShift(ec)local k,w=d3(ec)local E=aB.pendingEvent
if E then
E.key='shift:'..(aB.lastEventIdx or 0)local p=not r.off and r.on[E.key];local H=p and E.opts[p[1]]if H then
local a0=a.err
if H[2]then H[2]()end
aB.pendingEvent=nil;a.err=a0;ay(E.title..': '..a.lower(p[3]))end
end
return k,w
end
local dZ=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(ab)local E=aB.pendingEvent
if E and E.key then for h,H in ipairs(E.opts)do if H[2]==ab and ab then
if r.did(E.key,h,E.title,H[1]:gsub(' %(.*$',''))then ay(E.title..b(':K=ZqQeCÅ'))end
end end end
return dZ(ab)end
local d7=a.Events.spawn
function a.Events.spawn(aI,u)local E=d7(aI,u)local p=not r.off and r.on['world:'..aI]
if p and a.Events.pending==E and E then
local e=a.Events.KINDS[aI];local H=e.o[p[1]];local a0=a.err
if H and H[2]and H[2](a.person,{cid=E.cid or E.seen or o.S(a.hero)or 1,left=E.left})==false then H=e.o[#e.o];if H[2]then H=nil end;p={0,'',H and S(H[1])or''}elseif H then H={H[1]}end
if H and(not H[2]or H[2](a.person,{cid=E.cid or E.seen or o.S(a.hero)or 1,left=E.left})~=false)then a.Events.pending=nil;ay(S(e.t)..': '..a.lower(p[3]))end
a.err=a0
end
return E
end
function r.world(aI,h)if not c4[aI]then return end
local e=a.Events.KINDS[aI]
if r.did('world:'..aI,h,S(e.t),(S(e.o[h][1]):gsub(' %(.*$','')))then ay(S(e.t)..b(':K=ZqQeCÅ'))end
end
function r.friend(cK,h,bL)local l=b('ÀErKÇí')..': '..S(a.Social.ASKS[cK])
if r.did('friend:'..cK,h,l,(bL:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then ay(l..b(':K=ZqQeCÅ'))end
end
function r.settleFriend()local s=a.Social.pendingReq;local p=not r.off and s and r.on['friend:'..s.tpl]
if not p then return false end
local ah=s.name
if not a.Social.settle(p[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
ay(ah..', '..S(a.Social.ASKS[s.tpl])..': '..a.lower(p[3]));return true
end
function r.line()local l={}for aa,g in ipairs(r.lines)do if K()-g[1]<=8 then l[#l+1]=g[2]end end
r.lines={}return l[1]and b('ı . ')..table.concat(l,'; ')..'.'or nil
end
local function z()local bh={};for e,p in pairs(r.on)do bh[#bh+1]={e,p}end;table.sort(bh,function(k,w)return k[1]<w[1]end);return bh end
local function df()a.header(b('À'))
local d=a.wrap(b('Ğ­G qQeCÅ,PTCE~ALGDhJFßoCEÕVGAuCT@CI@J.'),74,444,22,3)+8
local a7=z()if not a7[1]then a.wrap(b('sMBGFúçHÊ^ +~öCIUùP+~] &×X,LP+BëØQpUÛHáI.'),d,444,24)end
local k,w=a.pager(528,#a7,6)for h=k,w do
local e,p=a7[h][1],a7[h][2]a.btn(8,d,464,56,'',function()q.tx(function()r.on[e]=nil;r.no[e]=1;return true end)end)a.bold(18,d+6,p[2],440,18);a.text(18,d+29,p[3],440,17);d=d+61
end
a.btn(8,600,464,54,r.off and b('À&ÈÉöf:CI@HPÌğÁ')or b('À&ÈAöf'),function()q.tx(function()r.off=not r.off or nil;return true end)end)
a.bottom(a.go('deals'))end
q.reg('habit',{reset=function()r.on,r.seen,r.no,r.lines,r.busy,r.off={},{},{},{},nil,nil end,extra=function()return{o=r.on,s=r.seen,n=r.no,x=r.off and 1 or nil}end,setExtra=function(g)r.on,r.seen,r.no,r.lines=g.o or{},g.s or{},g.n or{},{};r.off=g.x==1 or nil end,
deal_cards=function(as)local i=#z();if i>0 or r.off then as[#as+1]={r.off and b('À&ÈÉöf')or b('À&ÈwqQeCÅz ')..i,a.go('habits')}end end,screens={habits=df},})
end
do
local a=q.V
local F,ak,R,B,O,M=q.math.fl,q.math.abs,q.math.min,q.math.max,q.math.round,q.math.clamp
local b=a.L
local o,aK,W,x,C=a.World,a.Civic,a.Know,a.Hero,a.Store
local m={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=m
local function ad()return o.S(a.hero)end
local function cu()a.screen=ad()and'place'or'map'end
function m.topBar(dY)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for h=0,2 do a.ink(15,46+h*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),b('Ğœö'))
local cP=a.weekday()a.bold(68,39,a.weekdays()[cP],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),b('ı'))if dY and a.sel~=a.hero and o.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,b('õ '),138,19,true)
elseif a.Week then
local b2=a.Jobs and a.Jobs.current
local k,w=b('÷'),b('')if a.Trip and a.Trip.away()then k,w=b('õêÛE'),b('YDhJ')elseif a.Runs and a.Runs.away()then k,w=b('õ '),b('ÚEítÅ')
elseif not b2 then k,w=b('Ğ‘ '),b('YDhJ')elseif cP>5 then k,w=b('õ'),b('YDhJ')elseif b2.lastShiftDay==a.elapsed then w=b('')end
a.line(200,36,200,77)a.bold(208,39,k,122,18);a.text(208,58,w,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),b('ÀYDhJ'))end
m.skips(77)end
function m.live(i)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then m.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(i)
end
function m.resume()local I=m.from
m.from=nil
if I and q.screens[I[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=I[1],I[2],I[3],true
else a.screen=ad()and'place'or'map'end
end
local cY={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
place={26,24,'A(A+B+B,@,@-B-B.C.?.?/@/@0?0C0A0A1>1>2A2A3=3=4A4A5=5=6<6A6A7<7<8F8F9G9;9<9<:F:F;<;<<><=<==<=<>=>=?<?<@=@=A<A<B>B>C<CFCFD FD<D<EFE+E+F*FFF>F>G+G+H,H,I+I+J,J,K+K+L,L,M+M+N,N,O+O+P,P,Q+Q+R,R,S+S+T(T[T[U(U(T5T5S8S8R5R5Q8Q8P5P5O8O8N5N5M8M8L5L5K8K 8K8T:T:SFSFR:R:QFQFP:P:OFOFN:N:MFM>M>L:L:K>K>J:J:I>I>H:H:M@M@LBLBK@K@JBJBI@I@HBHBG@G@MEMELFLFKEKEJFJFIEIEHFHFGEGETITISJS JSJRIRIQJQJPIPIOJOJNINIMJMJLILIKJKJJIJIIJIJHIHIGJGJFIFIEJEJDIDICJCJBIBIAJAJ@I@I?J?J>I>I=J=J<I<I;J;J:I:W:W;V;V<W<W=T=T>W> W>W?T?V?V@W@WAVAVBWBTBTCWCWDTDTEWEWFVFVGWGWHTHTIWIWJTJVJVKWKWLVLVMWMTMTNWNWOTOTPWPWQVQVRWRWSVSV9W9I9O9O8Q8Q7O7O6Q6Q5O5O4 O4Q4Q3O3O2Q2Q1O1O:J:JT,T,D-D-C9C9D:D9D9C/C/B.B/B/A7A7B8B7B7A6A6@0@1@1?5?4?4>2>3>3=3A/A/C-C-E<E<CDCDBFBFAEAE@F@F?E?E>F>F= F=E=E<F<D<E<EC>C>B=B=8C8C7F7F6C6C5E5E4C4C3E3D3D2C2C1D1D8A8A0B0B/C/ A=A?B? L=M=M>L>L?M? P=Q=Q>P>P?Q? LBMBMCLCLDMDMELE PBQBQCPCPDQDQEPE LHMHMILILJMJ PHQHQIPIPJQJ .J2J2K.K.L2L2M.M LMMMMNLNLOMOMPLP PMQMQNPNPOQOQPPP .P2P +W/W 2W6W =WAW DWHW OWSW VWZW'},
hero={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,<,<-;-;,B,B-D-D.E.E/D/G/G0H0H1I1E1I1I3J3E3J3J4K4K5F5K5K6L6L7F7L7L9M9M;K;M;M=H=M=M?J? 9.9/6/B/B05051C1C25253C38384445453@3@4C4@4@5959646D6464838D8D9J9191:J:D:D;7;7<4<D<C<C=4=4>B>:>:?4?5?5@:@:A5A5B9B9C;C6C6D 6DFDFE7E8E8FEFEGFG8G8HEHDHDI8I8J7J@J@K7K7L6LAL=L=M5M5N4N8N8O4O4P9P9Q4Q4R:R:S5S8S8TBTBSDS<S<RFR@R@Q;Q;P?P>P>O:O:N>N>RDRDQ DQGQGPEPEOFOEOEN@NANAOCOBOBPAPAMBM?M@M@NENERDRDSBSBT:T:R9R9P8P8D=D=CFCFBHB<B<AHAGAG@<@<?G?F?F>D>E>E=ED;D;C9C98B8B7C7C848 48469695@5@.>. 2131212313140405250506/6/727/7/9.9.;0;.;.=2= .?2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
lady={22,24,'=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV'},
deals={26,24,';,H,H-I-:-:.9.J.;.;/9/90:0:19192:2:39394,4W4W5X5+5,5,626,6,8W8W9,9-9-:V:V;-;-<V<U<U=.=.>U>T>T?/?/@T@=@=A0A2A2B2A5A5B7B7A 7A:A:B=B=C:C:@F@FASAIAIBFBFCICIALALBNBNAQAQBQ818170708484787864648:8:7<7<6:6O6A6A7?7?6D6D7F7F6J6J7O7O6<6<8T8T7U7U6W6Q6T6 T6T8,8,4I4I3J3J2I2I1J1J0I0I/J/H/ *6*:+:+;*;*<+<+=,=*=*>,>,?-?*?*@-@-A.A*A*B/B/C1C*C*D2D2E*E*F2F2G*G*H2H2I*IYIYJ*J*K3K3L*LYLSLSM*M*NYNSNSO*O*P,P,Q*QYQXQXR XR+R,R,SWSWQ:Q:P3P3QIQIPYPYOXOXQ,Q,NXNXMYMYNSNSLJLJK9K9LPLPKSKSLXLXKYKYL3L3I5I5H7H7I:I:H=H=G:G:F=F<F<E:E:IFIFHIHIGFGFFIF IFIEFEFILILHNHNIQIQHYHYGQGQFYFYEQEQDYDYCRCTCTBYBYAUAVAV@Y@Y?V?W?W>Y>Y=W=X=X<Y<Y;X;X:Y:Y6 ?BDB@B@C?C?D@D@E?E?FDFDG?G?FCFCEDEDDCDCCDC 4D8D5D5E4E4F8F8E7E KDODLDLEKEKFOFOENE'},
journal={27,24,'X*X+W+W,X,V,V-U-X-W-W.T.T/S/S0R0R1S1R1R2Q2Q3P3P4Q4O4O5P5P6N6N7O7M7M8N8N9L9L:M:M;K;K<L<L=J=J>K>J>J?I?I@J@I@IBHBHCHBIBI?J? J?J=K=K;L;L9M9M7N7N6O6O4P4P3Q3Q2R2R0S0S/T/T.V.V/ W0W1U1U2T2W2T2T3S3T3T2V2V4U4U5V5R5R6U6U7Q7S7S8T8S8S9P9P:O:S:R:R;O;Q;Q< /3:30304+4+5*5*6+6+7)7)8+8+9)9):+:+;);)<+<+=)=)>+>+?)?)@+@+A)A)B+B+C)C)D+D+E)E)F+F+G)G)H+H+I)I)J+J+K)K)L+L+M)M)N0N.N.O)O )O)P6P6Q>Q)Q)R]R]S)SBSBTCTCUCQDQAQAP?P?O=O=N9N9M:M/M9M9N=N=O?O?PAPAQDQDPFPDPDKEKEJFJDJDIFIDID:DIFIFHHHGHGFHFGFGEGHFHFJEJ EJEKDKDPFPFOHOHNLNLMKMVMVNUN]N]OWOWP]POPOQGQ]Q]MZMZL]L]KZKZJ]J]IZIZH]H]GZGZF]F]EZEZD]D]CZCZB]B]AZAZ@]@]?Z?Z>]>]=Z=Z<]<]; ];Z;Z:]:]9Z9Z8]8]7Z7Z6[6[5Z5Z4X4Z4ZNVNVMLMLNHNHOFOFPDPDR>R>Q6Q6P.P.N+N+4/4/39394=4=5?5?6A6A7D7C7C8B8B7D7D6F6F5H5H4L4L3K3 K3N3 2878 99<9 0<:< N=P=O=O>M>M?L?O?N?N@L@LAMAKAKBLBKBKCJCJD 2?7? 9@<@ 0C:C MCUC 2F7F NFSF 9G<G IGLG 0J:J KJUJ'},
flag={13,13,',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*'},layers={14,13,'4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9'},
aim={13,13,'5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868'},
peak={24,22,'8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@'},
pine={22,23,'=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ'},
sea={24,22,'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR'},
hut={24,22,'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR'},
lorry={20,12,')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:'},
bus={20,12,'+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:'},
train={23,13,'1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5='},
plane={23,12,'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>'},
call={20,12,'3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:'},
}function a.pic(ah,g,d,bd)local y=cY[ah]if not y then return end
g,d=O(g)-y[1],O(d+a.oy)-y[2]if bd and y.x==g and y.y==d then for e=1,#y.p do a.g:polyline(y.p[e])end;return end
if bd then y.x,y.y,y.p=g,d,{}end
for aA in y[3]:gmatch('%S+')do
local n={aA:byte(1,-1)}
for e=1,#n do n[e]=n[e]-(n[e]>92 and 41 or 40)+(e%2==1 and g or d)end
if bd then y.p[#y.p+1]=n end
if#n==4 and not bd then a.g:line(n[1],n[2],n[3],n[4])else a.g:polyline(n)end
end
end
function m.dock()local bW=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local bX={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for h=1,5 do
local g=(h-1)*96
local b7=(a.screen==bX[h])or(h==1 and a.screen=='world')a.hit(g,706,96,94,function()a.open(bX[h],1);a.layerKey=nil end,bW[h])
if b7 then a.ink(g+8,706,80,6)end
a.pic(h==3 and a.person and a.person.sex==2 and'lady'or bX[h],g+48,743,a.g.polyline~=nil)if b7 then a.bold(g,774,bW[h],96,16,true)else a.text(g,774,bW[h],96,16,true)end
end
end
function m.skips(p)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,p-35)for h,i in ipairs({1,7})do
local g=352+(h-1)*64
a.ink(g,35,2,p-35)a.hit(g,35,64,p-35,function()m.live(i)end,h==1 and b('ş')or b('ø'))local J=F((35+p)/2)-9
for e=1,h do
local Q,n=g+33-h*7+(e-1)*13,{}for s=0,10 do local aA=1+R(s,10-s)*2;local bK,f=Q,Q+aA;if s%2==1 then bK,f=f,bK end;n[#n+1]=bK;n[#n+1]=J-6+s;n[#n+1]=f;n[#n+1]=J-6+s end
a.g:polyline(n)end
a.bold(g+2,J+8,h==1 and b('ş')or b('ø'),61,15,true)end
return true
end
local function cl()local P=C and C.loadIndex()a.header('LIFE 17   /   '..q.ver)a.icon(240,160,2)a.bold(8,258,b('÷ '),464,29,true)
local be=P and P.slots[P.lastSlot or 0]local d=308
if be then
a.btn(8,d,464,76,b('ÀEÚÙw')..be.heroName..' Â· '..be.dateStr,function()C.loadSlot(be.sid)end)d=d+86
end
a.btn(8,d,464,70,b('ø '),function()a.Guide.newGame()end)
a.btn(8,d+78,464,62,b('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,q.cfg.defaultStartYear or 1932,''a.candidate=nil;x.reroll()local aL=a.Story
a.originPick=aL and(1+F(a.now()/7)%#aL.ORIGINS)or 1
a.screen=aL and'origin'or'creator'
end)a.btn(8,d+148,228,62,b('÷'),a.go('slots'))a.btn(244,d+148,228,62,b('Ğœ  '),function()a.open('roster',2)end)if P and P.hasLegacy11 then
a.btn(8,d+218,464,56,b('ÀNfRj 1.1 (#')..tostring(P.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,b('õ'),a.quit)a.btn(165,722,150,64,b('ı '),function()a.Guide.topic=nil;a.screen='help'end)end
local function dp()a.header(b('Ğœ   1.1'))
a.wrap(b('ßÒTñIÜUZ1.1FĞ˜ÓË Ñ„ÆLïUeFıİÚÙ?'),84)a.btn(8,240,464,72,b('Ğ–ÙAáGjq'),function()C.importLegacy11(true,1)end)
a.btn(8,328,464,72,b('úÖHò Y'),function()C.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function dD()local P=C.loadIndex()a.header(b('÷'))local bx=a.playing()for af=0,5 do
local d=70+af*100
local l=P.slots[af]a.card(8,d,464,94)a.bold(18,d+8,af==0 and b('Ğ')or(b('Ğ¯ ')..af),130,18)if l then
a.bold(150,d+8,l.heroName..' Â· '..a.dollars(l.money),310,18)a.text(18,d+32,l.dateStr..' Â· '..l.placeName,440,17)
else
a.text(150,d+8,b(''),310,18)end
if l then
a.btn(14,d+54,148,36,b('ú'),function()if af~=0 and P.slots[0]then
a.confirm(b('úÖH ãÕ ')..af..'?',b('Ğ¢Õÿ A GIÜUdQpf+áGFĞ•JP+D+,C+åYpoZÁAC]ÌÎö ãÕ.'),function()C.loadSlot(af)end,b('ú'))
else C.loadSlot(af)end
end)end
if bx and af>0 then
a.btn(l and 166 or 14,d+54,148,36,b('Ğ—'),function()local function bo()if C.saveSlot(af,true)then a.err=b('ÃTA ãÕ ')..af..'.'end end
if l then a.confirm(b('ÀëXH ãÕ ')..af..'?',l.heroName..', '..l.dateStr..b('FĞ­*prLãQ.'),bo,b('ÀëXH'))else bo()end
end)end
if l and(af>0 or not bx)then
a.btn(318,d+54,148,36,b('Ğ£'),function()a.confirm(b('Ğ£[JHñIÜU?'),l.heroName..', '..l.dateStr..b('FõNÎH SdQÆ=.'),function()C.deleteSlot(af)end,b('Ğ£'))
end)end
end
a.bottom(a.go(bx and'menu'or'start'))end
local function dA()local P=C.loadIndex()a.header(b('ı'))a.tabs({b('Ğ“'),b('Ğœ'),b('Ğ‘Ñ„')})local z={}if a.filter==1 then for aQ=1,P.nextHid do z[#z+1]=P.heroes[aQ]end
elseif a.filter==2 then for ep=1,P.nextWid do z[#z+1]=P.worlds[ep]end
else for h=#P.bios,1,-1 do z[#z+1]=P.bios[h]end end
local k,w=a.pager(640,#z,5)if#z==0 then
a.wrap(a.filter==1 and b('Ğ—ÒrOe EV~GÖÉñIUÊA q[Gq.')
or a.filter==2 and b('Ğ—ÒrOejÖ,AêGÖÉiZJ.')or b('Ğ—ÒrPØÎeİoZU.'),240,444,28)end
for e=k,w do
local f=z[e]local d=212+(e-k)*84
a.card(8,d,464,76)
if a.filter==1 then
a.bold(18,d+10,f.name..', '..f.age,250,20)a.text(18,d+42,table.concat(f.stats,' Â· '),250,18)a.btn(276,d+12,92,52,b('Ğ˜'),function()a.candidate=C.loadHeroTemplate(f.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,d+12,92,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),f.name..b('LãQLòGÊÈFßåZUPØÎe.'),function()C.deleteHeroTemplate(f.hid)end,b('Ğ£'))
end)elseif a.filter==2 then
a.bold(18,d+10,f.label..'  Â·  '..f.baseYear,300,20)a.text(18,d+42,b('÷: ')..f.nations..' Â· '..b(' ')..f.sizeId,300,18)a.btn(326,d+12,138,52,b('õ'),function()a.draft=tostring(f.seed);a.pending=f.sizeId;a.mode=f.profile
a.nn=f.nations;a.nd=f.density;a.pendingChance=f.chance;a.start=f.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,d+10,f.name..' ('..f.years..')',440,20)a.text(18,d+42,f.epitaph,440,18)a.hit(8,d,464,76,function()m.bio=f.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
local function dg()local ei=m.bio and C.readCompletedBio(m.bio)a.header(b('À '))a.wrap(ei or b('sETRÆñIUJr.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local b5={2,3,5,7,9}local cT={{1925,{'Ğ›,BE]VEFÀrÅLÁDhö.'}},{1945,{'ĞGÅJVI,BNCÅÁ.'}},
{1970,{'Ğ¨VÓW=UÈVÊyôiñh.'}},{1995,{'Ğ¢yôiğV~öNALRoÊ.'}},{9999,{'Ğ˜NQ,OGL ÊyÑ„AòÛÜ.'}},
}local function d5(g,d,aA,p,az,an,eg)a.box(g,d,aA,p);a.box(g+3,d+3,aA-6,p-6)local db,dc=g+aA/2,d+p/2
local cF,d0=(aA/2-14)*(0.46+az*0.135),(p/2-12)*(0.46+az*0.135)local bs={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function bn(k,e)local i=F(k)%20
local s=(bs[i+1]+(bs[(i+1)%20+1]-bs[i+1])*(k-F(k)))/100*e
local n=k*math.pi/10
return db+cF*s*math.cos(n),dc+d0*s*math.sin(n)end
for f=1,3 do
local ae={}for k=0,20 do local Y,D=bn(k,1+(f-1)*4/cF);ae[#ae+1],ae[#ae+2]=O(Y),O(D+a.oy)end
if f==1 then a.g:polyline(ae)else for k=f,19,2 do a.line(ae[k*2-1],ae[k*2]-a.oy,ae[k*2+1],ae[k*2+2]-a.oy)end end
end
if an>1 then
for i=0,an-1 do
local k=20*i/an+1
for e=1,9,2 do
local Y,D=bn(k+(e%4-1)*0.22,e/10);local Q,s=bn(k+(e%4-1)*0.1,(e+1.1)/10)
a.line(Y,D,Q,s)end
end
end
for i=0,an-1 do
local k,bQ=20*i/an+1,20/an
for n=1,eg do
local Y,D=bn(k+bQ*(0.14+0.72*((n*0.618+i*0.21)%1)),0.3+0.56*((n*0.414+0.1+i*0.17)%1))if n==1 then a.ink(Y-3,D-3,7,7);a.cut(Y-1,D-1,3,3)else a.ink(Y-1,D-1,3,3)end
end
end
end
local function ea(g,d)for e=0,15 do
local k,s=e*math.pi/8,e%2==0 and 21 or 17
a.line(g+12*math.cos(k),d+12*math.sin(k),g+s*math.cos(k),d+s*math.sin(k))end
local ae={}for e=0,16 do local k=e*math.pi/8;ae[#ae+1],ae[#ae+2]=O(g+9*math.cos(k)),O(d+a.oy+9*math.sin(k))end
a.g:polyline(ae)for e=-2,6,2 do local Q=math.sqrt(81-e*e);a.line(g+e*0.4,d+e,g+Q,d+e)end
end
local function dw()a.draft=a.draft or''a.mode=a.mode or 1
local ax,bb=q.cfg.minStartYear,q.cfg.maxStartYear
a.start=M(a.start or 1932,ax,bb)a.header(b('Ğœ')..(a.candidate and' Â· '..a.candidate.name or''))
local az,an,bB=a.pending or 1,a.nn or 2,a.nd or 5
local cm=bB+F(bB*0.7)+1
local eq=({{30,20},{40,30},{50,40},{60,50}})[az]d5(8,68,184,124,az,an,cm)local cn;for aa,f in ipairs(cT)do if a.start<f[1]then cn=b(f[2][1],f[2][2]);break end end
a.wrapAt(cn,204,74,264,24,3)a.text(204,150,b('ş ')..an*cm..b('ÔEÚLCÁ'),264,17)a.text(204,172,az>=3 and b('÷[Áet=ÍPTS')or b('÷[ÁedRE'),264,17)
local function aj(d,ah,ek)a.text(14,d,ah,150,19);a.bold(168,d-1,ek,200,20)end
aj(206,b('Ğ“^åY'),tostring(a.start))a.scale(92,236,296,a.start-ax+1,bb-ax+1,ax,bb,function(e)a.start=ax+e-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=B(ax,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=R(bb,a.start+1)end)aj(300,b('Ğ  '),({b(''),b(''),b(''),b('')})[az])a.scale(26,330,428,az,4,b(', 30 Ã— 20'),b(', 60 Ã— 50'),function(e)a.pending=e end)
aj(390,b('÷'),tostring(an))a.scale(26,420,182,an,6,'1','6',function(e)a.nn=e end)local bC=3;for e,D in ipairs(b5)do if D==bB then bC=e end end
a.text(258,390,b('Ğ“'),84,19);a.bold(346,389,({b(''),b(''),b(''),b(''),b('')})[bC],124,20)
a.scale(272,420,182,bC,5,b(''),b(''),function(e)a.nd=b5[e]end)a.text(14,482,b('ı'),150,19)for e,J in ipairs({2,3,4,1})do
local g=8+(e-1)*117
a.card(g,508,113,90,function()a.mode=J end)if J==2 then a.pic('pine',g+56,538)elseif J==3 then a.pic('hut',g+56,538)elseif J==4 then ea(g+56,538)else a.pic('peak',g+56,538)end
a.text(g+4,570,o.profiles()[J],105,17,true)if a.mode==J then a.box(g+3,511,107,84);a.box(g+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,b('ı '),130,19);a.bold(168,620,a.draft==''and b('')or a.draft,270,20)
a.text(22,646,b('êğ[KÁPL G Zé'),420,16)a.bold(448,628,'â€º',20,26)a.btn(8,722,148,66,b('ø'),a.go('pick'))a.btn(164,722,308,66,a.Story and b('ş: ')or b('ø '),function()
if not a.candidate then x.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else m.startLife()end
end)end
local function di()a.header(b('ı '))a.wrap(b('ıjTpHLKHKÇ:è Ê ZMYiÆSdQ *M ZM*FÀØCEM +oCåËj.'),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and b('')or a.draft..(#a.draft<7 and'_'or''),444,30,true)for e=1,12 do
local l=({[10]=b('÷'),[11]='0',[12]='â€¹'})[e]or tostring(e)a.btn(8+(e-1)%3*157,292+F((e-1)/3)*88,150,80,l,function()
if e==10 then a.draft=''elseif e==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..l end
end)end
a.btn(8,722,464,66,b('Ğ“'),a.go('new'))end
local function dj()local c=a.candidate or x.reroll()local au=x.freePoints(c)
a.header(b('Ğ“'))a.card(8,66,464,114)x.portrait(18,70,c,0.95)a.bold(130,74,c.name,336,22)a.text(130,104,(c.sex==1 and b('Ğœ.')or b('Ğ–.'))..' Â· '..a.years(c.age),210,18)a.btn(130,132,165,44,b('Ğ˜'),function()m.edit=c.name;m.lat=not a.ru;m.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b('õ'),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b('÷'),x.reroll)a.btn(160,186,148,48,b('À'),function()c.sex=3-c.sex;c.look=a.Face.random(c.sex);if not c.custom then x.rollName(c)end end)
a.btn(312,186,78,48,b('-1 '),function()c.age=M(c.age-1,18,65)end)a.btn(394,186,78,48,b('+1 '),function()c.age=M(c.age+1,18,65)end)local d6=x.statNames()local b0=a.ru and{'ÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ğ¼Ğ¾Ğ¶Ğ½Ğ¾ ÑƒĞ½ĞµÑÑ‚Ğ¸','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ Ğ² Ğ¿ÑƒÑ‚Ğ¸ Ğ¸ Ğ½Ğ° ÑĞ¼ĞµĞ½Ğµ','Ñ€ĞµĞ¼ĞµÑĞ»Ğ¾ Ğ¸ Ğ²Ğ¾Ğ¶Ğ´ĞµĞ½Ğ¸Ğµ','ÑƒÑ‡Ñ‘Ğ±Ğ° Ğ¸ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Ğ»ÑĞ´Ğ¸, Ñ‚Ğ¾Ñ€Ğ³Ğ¾Ğ²Ğ»Ñ, Ğ²Ñ‹Ğ±Ğ¾Ñ€Ñ‹','Ğ¿Ğ¾Ğ¸ÑĞº Ğ¸ ÑƒĞ´Ğ°Ñ‡Ğ°'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for h=1,6 do
local d=246+(h-1)*66
a.bold(14,d+6,d6[h],172,20)a.bold(186,d+5,tostring(c.stats[h]),34,22)
a.text(14,d+32,b0[h],208,16)a.btn(224,d,60,56,'-',function()c.stats[h]=B(1,c.stats[h]-1)end)for e=1,9 do local g=278+e*13;if e<=c.stats[h]then a.ink(g,d+18,9,20)else a.box(g,d+18,9,20)end end
a.btn(410,d,60,56,'+',function()if au<=0 then a.err=b('÷]ÌËP~DQ:iZG-U.')
elseif c.stats[h]<9 then c.stats[h]=c.stats[h]+1 end
end)end
a.bold(12,650,b('÷]ÌËP~w')..au,456,21,true)a.text(12,680,b(' 1t 9,ğS 33PM^ ÍHC]R'),456,16,true)
a.btn(8,722,148,66,b('ø'),function()a.candidate=nil;a.screen='pick'end)a.btn(164,722,308,66,b('÷IUH E'),function()if au>0 and not c.warned then c.warned=true;a.err=b('úØJrC]ÌËPÈFßoZÿÁ×VJ *L^Ú.');return end
local aQ=C.saveHeroTemplate(c,a.Face.of(c))if aQ then a.Guide.hid=aQ;a.candidate=nil;a.screen='pick'end
end)end
function m.createLife()local c=a.candidate or x.reroll()local K=F(a.now())q.resetState()a.seed=tonumber(a.draft)or(1+(K*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+K)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
m.arch,m.walkMsg={},nil
C.newGame()a.inGame=true
o.resize(a.pending or 1)o.gen()x.spawn(c)a.candidate=nil
o.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)C.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function ca()m.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function m.startLife()local P=C.loadIndex()local l=P.slots[0]if l then
a.confirm(b('ßåHîö ?'),l.heroName..', '..l.dateStr..b('wÑ*  yoA GIÜULdQpf+FĞ§GPØÙ ÁVXoA ãÕA û÷IÜUü.'),ca,b('ßåHîö'))
else ca()end
end
local function ds()a.header(b('Ğ˜BN+ó'))a.card(10,74,460,66)a.bold(18,94,m.edit..'_',444,24,true)local ax=m.lat and'abcdefghijklmnopqrstuvwxyz'or'Ğ°Ğ±Ğ²Ğ³Ğ´ĞµÑ‘Ğ¶Ğ·Ğ¸Ğ¹ĞºĞ»Ğ¼Ğ½Ğ¾Ğ¿Ñ€ÑÑ‚ÑƒÑ„Ñ…Ñ†Ñ‡ÑˆÑ‰ÑŠÑ‹ÑŒÑÑÑ'local aU=m.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'ĞĞ‘Ğ’Ğ“Ğ”Ğ•ĞĞ–Ğ—Ğ˜Ğ™ĞšĞ›ĞœĞĞĞŸĞ Ğ¡Ğ¢Ğ£Ğ¤Ğ¥Ğ¦Ğ§Ğ¨Ğ©ĞªĞ«Ğ¬Ğ­Ğ®Ğ¯'
local b8=m.cap and aU or ax
local bV=m.lat and 1 or 2
local function bw(aO)local aa,bN=m.edit:gsub('[^\128-\191]','')if bN<24 then m.edit=m.edit..aO;m.cap=(aO==' 'or aO=='-')end
end
for j=1,#b8/bV do
local aO=b8:sub(1+(j-1)*bV,j*bV)a.btn(6+((j-1)%7)*67,156+F((j-1)/7)*68,66,66,aO,function()bw(aO)end)
end
a.btn(8,510,102,60,m.lat and'ĞĞ‘Ğ’'or'ABC',function()m.lat=not m.lat end)a.btn(114,510,96,60,m.cap and'abc'or'ABC',function()m.cap=not m.cap end)a.btn(214,510,168,60,b('À'),function()bw(' ')end)a.btn(386,510,86,60,'-',function()bw('-')end)
a.btn(8,576,224,60,b('úàRÙ'),function()m.edit='';m.cap=true end)a.btn(238,576,234,60,b('Ğ£'),function()m.edit=m.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b('ú'),a.go('creator'))a.btn(182,646,290,68,b('Ğ“'),function()
local l=m.edit:match('^%s*(.-)%s*$')if l~=''and a.candidate then a.candidate.name=l;a.candidate.custom=true end
a.screen='creator'end)end
local function ck()local aZ=(a.screen=='world')o.prepare()o.showmap(aZ)m.topBar(true)local bu=a.ink
local d4={
{function(g,d)a.pic('flag',g,d)end,a.go('spots'),b('Ğœ ')},{function(g,d)a.pic('layers',g,d)end,a.go('layers'),b('÷ ')},{function(g,d)bu(g-10,d-1,21,3);bu(g-1,d-10,3,21)end,function()if aZ then a.screen='map';return end
local u=o.S(a.sel)if u and not o.Cities()[u].ghost and a.Town then a.Town.show(u);a.Town.back='map'else a.err=b('Ğ‘JäAT G=~ÔE[LKëU:C+åY^o^PLD.')end
end,b('Ğ‘')},
{function(g,d)bu(g-10,d-1,21,3)end,a.go('world'),b('ş')},{function(g,d)a.pic('aim',g,d)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,b('ı ')}}for e,w in ipairs(d4)do
local d=327+49*(e-1)a.cut(422,d,52,45);a.card(422,d,51,44);a.hit(422,d,51,44,w[2],w[3])
w[1](448,d+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if o.drawMiniIcon then o.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local n=o.city(a.sel)local u=o.S(a.sel)a.bold(78,588,n and o.title(n)or o.name(a.sel),222,22)local U=n and u and W.publicSummary(u)or nil
a.text(78,620,U and(U.popStr..' Â· '..U.econTag)or o.temp(a.sel),222,17)local a3=o.routeSteps(a.sel)local bz=(U and U.badge and U.badge~='')and(' Â· '..(U.badge:match('^[^Â·]+ Â·[^Â·]+')or U.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(b('õ ')..bz)
or(a3 and a3>0)and(b(' ')..math.ceil((o.routeCost(a.sel)or 5)/5)..b(' ')..bz)or(b('~ÆtÏ')..bz),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,ad()and b('õ ')or b('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,n and b('úÔEÒ')or b('ú'),a.go('inspect'))a.btn(306,640,160,50,b('Ğœ'),a.go('trip'))end
m.dock()end
local function cH(u,d,p)local V=W.cityScale(o.Cities()[u])for h,s in ipairs(V)do
a.bold(14,d+5,s[2],170,19)for e=1,10 do
local g=188+(e-1)*20
if e<=s[3]then a.ink(g,d+8,16,14)else a.box(g,d+8,16,14)end
end
a.bold(394,d+4,tostring(s[3]),40,21,true)a.bold(446,d+12,'â€º',22,26)a.text(14,d+31,s[4],424,17)a.line(14,d+p-1,466,d+p-1)a.hit(0,d,480,p,function()m.scaleCid,m.scaleIdx=u,h;a.screen='city_item'end,s[2])
d=d+p
end
return d
end
local function dh()local u=m.scaleCid or ad()or 1
local n=o.Cities()[u]local V=W.cityScale(n)local s=V[M(m.scaleIdx or 1,1,B(1,#V))]if not s then cu();return end
a.header(s[2],o.title(n))for e=1,10 do
local g=16+(e-1)*37
if e<=s[3]then a.ink(g,84,31,30)else a.box(g,84,31,30)end
end
a.bold(390,84,s[3]..'/10',80,26,true)local d=a.wrap(s[4],134,444,30)+10
a.bold(16,d,b('À '),448,19)d=a.wrap(s[5],d+28,444,27)+14
a.bold(16,d,b('Ğ§GáG +oKAu'),448,19)
d=a.wrap(s[6],d+28,444,27)+14
local bf=ad()and n.cells[1]and o.city(a.hero)if bf and ad()~=u and bf.d then
local J=W.cityScale(bf)[m.scaleIdx]if J then
a.text(16,d,b('şCIÜUV')..o.title(bf)..': '..J[3]..'/10',448,19)
d=d+36
end
end
if ad()==u then
for aa,k in ipairs(s[7]or{})do
if q.screens[k[2]]then
a.btn(8,d,464,62,k[1],function()a.open(k[2],k[3]or 1)end)d=d+70
end
end
end
a.btn(8,620,228,58,'â€¹ '..(V[(m.scaleIdx-2)%#V+1][2]),function()m.scaleIdx=(m.scaleIdx-2)%#V+1 end)
a.btn(244,620,228,58,V[m.scaleIdx%#V+1][2]..' â€º',function()m.scaleIdx=m.scaleIdx%#V+1 end)a.bottom(function()if ad()==u then a.open('place',2)else a.screen='inspect'end end)end
local function dq()local h=a.sel;local n=o.city(h);local u=o.S(h)
a.header(n and o.title(n)or o.name(h),o.title(o.country(h))..' Â· '..o.temp(h))if n and u then
local U=W.publicSummary(u)if n.ghost then
a.wrap(table.concat(U.lines,' '),84,444,27)elseif U.lvl>=1 then
cH(u,68,59)a.text(16,546,(U.lvl>=2 and''or b('s íQLCF'))..U.popStr..' Â· '..((n.now or 0)>0 and o.product(n,1)or b('YÈL Ñ„N')),448,17)
else
a.wrap(b('úÔEÒOÏDãSÆLçRT:Ky~,L íQPDÁÆB.'),84,444,28)a.wrap(U.lines[2]..' '..U.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b('À'),a.go('trip'))a.btn(244,590,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
else
local a4=o.W(h)local d=a.wrap((a4==0 and b('úÖGZÅq')or a4 and b('ú')or(o.terrain(h)..', '..o.cover(h)))..'. '..o.climate(h)..'.',84,444,28)+14
local aZ=a.Great and a.Great.note(h);if aZ then d=a.wrap(aZ,d,444,27)+10 end
if a4 and o.routeSteps(h)then a.wrap(b('ÀHCö[ H:O =,OjRLJ^C] WFĞ›ÁKNo G=~AjEVîã@H^DÁÆ=:LotdëípQW.'),d,444,27)
elseif a4==0 then a.wrap(b('÷Á+A[tÔ&*FÀ~ÆİÏL YNDZIÙFÀëIHejT^ W,BEÓÚLO*LJCÅÁGVJÔEtØGTAJ.'),d,444,27)
elseif a4 then a.wrap(b('Àq+A[FÀ~ÆİÏ:PÓoZëS,LÿoZÅRLJ WÕFõC=ËjEPEpNXQ,L G[tEíêEã.'),d,444,27)
else a.wrap(b('Ğ—ÒrDGDZÁFĞœTİÏ^]LJ×Ù YN.'),d,444,27)end
if a.sel~=a.hero and o.routeSteps(a.sel)then a.btn(8,590,464,62,o.W(h)and b('úIÙeCö[')or b('sÏCö['),a.go('trip'))end
end
a.bottom(a.go('map'))end
local function dF()local c=a.person;local u=ad();local n=o.city(a.hero)if not u or not n or n.ghost then cu();return end
local au=a.Week.minutesLeft()a.header(b('À'),o.title(n)..b('zC]ÌT ')..F(au/60)..b('  ')..au%60 ..b(' '))
a.wrap(m.walkMsg or b('ı[pÎH? õÁ ÒrCGoAqïUw~[PTêoe,PØQe G=~CH.'),76,444,26,4)local function al(dT,bA,bG,ab)return function()
if bG>0 and c.energy<bG+5 then a.err=b('øZ@*QdERFìor.');return end
if c.cash<bA then a.err=b('ø ')..a.dollars(bA)..'.';return end
if not a.Week.spend(dT)then return end
q.tx(function()c.cash=c.cash-bA;c.energy=B(0,c.energy-bG);ab()end)
end
end
local function aH(dL,dV,d8)c.satiety=M(c.satiety+dL,0,100);c.mood=M((c.mood or 60)+dV,0,100);c.stress=M((c.stress or 0)+d8,0,100)end
local V={}local function aj(bY,d9,ab)V[#V+1]={bY,d9,ab}end
aj(b('úÅqHeLİãHÉçÈ'),b('1Äzi+QZùf^ =ÁL×Ì'),al(60,0,4,function()
aH(0,3,0)local bm=a.Items and a.Items.weeklyRoomRent(n)or 8
W.record(u,'rent','$'..bm..b('/'),b(''),true)local el=O((aK.meanWeeklyWage(n)or 20)*(aK.econState(n).mult or 1))local cw=(n.now>0 and(o.product(n,1)..', ')or'')..b(' $')..el..b('  ö')
W.record(u,'jobs',cw,b('ÑŠ'),true)m.walkMsg=b('ı+C[öO $')..bm..b('ADhöFßtPÑŠyUw')..cw..b('FÃTAKÜU.')
end))aj(b('Ğ uEÙİÓ'),b('30jz +~R]Lî]R'),al(30,0,2,function()local bl=a.Social and a.Social.townPeople(u)or{}local X=bl[(F((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%B(1,#bl)+1]
local ah=X and X.name or aK.mayor({originId=u*7+a.day%5})if X then a.Social.bond(X,5)else W.addContact(ah,b(''),u,0)end
local E=a.Events and a.Events.here(u)[1]local ci=n.services and n.services[3]and n.services[3].open>0 and b('Ì=Uù×Ì*Q,èÁŞ $6')or b('Ì=UùDQVyÙe æñh')
W.record(u,'clinic',ci,ah,false)local cC=a.Events and a.Events.news
m.walkMsg=ah..': Â«'..(E and(a.Events.title(E)..b('FĞ•ÿÁDh= ')..E.left..b('. '))or cC and(b('÷? ')..cC..'. ')or'')..b('ĞœÑ   ')..aK.mayor(n)..b(',  ')..ci..'Â».'
end))aj(b('÷'),b('45 , $2 Â·  +42'),al(45,2,0,function()aH(42,5,0);m.walkMsg=b('Ğ“àCL yF÷*W Êy.')end))aj(b('ÀLJ^ë+'),b('1ÄzDN -10'),al(60,0,0,function()aH(-2,6,-10);m.walkMsg=b('Ğ§udCÈFĞ“W@ +.')end))
aj(b('Ğ‘'),b('1Ä 30jV$4zDN -18Vö'),al(90,4,0,function()aH(12,10,-18)local X=a.Social and a.Social.townPeople(u)[4]if X then a.Social.bond(X,4)end
m.walkMsg=X and(b('ÃCG~×S]&Jrw')..X.name..'.')or b('Ğ¨TVÊW,DGDÕ[ÆCo.')
end))if n.class>=2 then
aj(b('Ğ '),b('1  30 , $9 Â·  +65, '),al(90,9,0,function()aH(65,16,-14)if a.Politics and c.dineDay~=a.elapsed then a.Politics.addFame(u,2);c.dineDay=a.elapsed end
m.walkMsg=b('Ğ‘YCMNHVÏjMFõupUJ.')end))end
if not(a.Jobs and a.Jobs.current)then
aj(b('sÁÿ+wÇÙ,îÙV~H'),b('4ÄVÌEH -24z $3VIAKf'),function()
if c.oddDay==a.elapsed then a.err=b('÷SÉiäOIÌ*J.');return end
al(240,0,24,function()c.oddDay=a.elapsed;c.cash=c.cash+3;aH(-12,-2,3);x.gainCraft(c,4,1)m.walkMsg=b('Ğ§QZu^îíFÃYÏJCIw$3.')
end)()end)elseif n.services and n.services[1]and n.services[1].open>0 then
aj(b('Ğ§'),b('2  Â·  -6, Á +1'),al(120,0,4,function()aH(-4,3,-6)if c.readDay~=a.elapsed then c.readDay=a.elapsed;x.gainCraft(c,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
m.walkMsg=b('Ğ¢+VYVGØæUí.')end))end
if a.Scene then aj(b('sIÌÈ'),b('ÚM^CSVÛÈ,C+×Ì*'),a.go('gigs'))end
for e,s in ipairs(V)do
local d=184+(e-1)*63
a.card(8,d,464,58,s[3])a.bold(18,d+6,s[1],440,20)a.text(18,d+32,s[2],440,17)end
a.bottom(a.go('place'))end
local function c8(c)a.bold(16,88,o.name(a.hero),448,24)local b6=a.Week
a.text(16,122,b('õZSE[z ')..o.temp(a.hero),448,18)
local n=o.city(a.hero)if n and n.ghost then a.text(16,148,b('Ğ“EpEfFø Y],D öÒ.'),448,17)end
a.btn(8,184,464,68,b('À: 2 ,  +')..(q.cfg.napEnergy or 12),function()
if c.napDay==a.elapsed then a.err=b('õGEè@pKfCÆèoFsIîã@H.');return end
if not b6.spend(120)then return end
c.napDay=a.elapsed;c.energy=M(c.energy+(q.cfg.napEnergy or 12),0,100)
end)a.btn(8,260,464,68,c.tent and b('øã@HABY')or b('øã@HOŞÖÆÌ'),function()b6.advanceTurn(1)end)a.btn(8,336,464,68,b('Ğ›ÙOÕ'),function()a.open('transit',3)end)
if(c.rations or 0)>0 then
a.btn(8,412,464,68,b('÷ÑŠHBÁ,PØWr ')..c.rations,function()m.eatRation()end)end
local s,cQ=x.illnessRisk(c,c.tent and'tent'or'open')a.wrap(b('Ğ pÌyHpîw')..F(s/10)..','..s%10 ..'%'..(#cQ>0 and(' ('..table.concat(cQ,', ')..')')or'')..'.',500,444,25)
end
function m.eatRation()local c=a.person
if(c.rations or 0)<1 then a.err=b('À .');return end
if c.satiety>=95 then a.err=b('õ .');return end
q.tx(function()c.rations=c.rations-1;c.satiety=M(c.satiety+40,0,100)end)
end
function m.takeMeds()local c=a.person
if(c.meds or 0)<1 then a.err=b('Ğ›MRDQ.');return end
if(c.illness or 0)==0 then a.err=b('ì ÚEFĞ›MR]èSoeOä.');return end
q.tx(function()c.meds=c.meds-1;c.illness=c.illness-1;x.heal(c,8)end)
a.err=c.illness==0 and b('õ .')or b('÷*W yã.')end
local function dz()m.topBar(false)local c=a.person
local u=ad()local n=o.city(a.hero)if not n or n.ghost then c8(c);m.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
W.onArrive(u)local U=W.publicSummary(u)local E=a.Events and a.Events.here(u)[1]a.bold(16,84,o.title(n),448,24)a.text(16,118,U.popStr..' Â· '..U.econTag..' Â· '..o.temp(a.hero)..(E and(' Â· '..a.Events.title(E))or''),448,18)
a.tabs({b('ı'),b('úÔEÒ'),b('Ğ›ö'),b('À')},{[4]=function()a.Town.show(u)end})if a.filter==1 then
local j,ar,aW=a.Jobs and a.Jobs.current,a.Items,a.Biz
local bm=ar and ar.weeklyRoomRent(n)or 8
local dO=c.housing=='hotel'and b('ù')or c.housing=='relatives'and b(' Á  ')or c.housing=='own'and b(' ')
or ar and ar.lease and('$'..ar.lease.weekly..b('  ö'))or(b('ÖDQ!Ş $')..B(3,O(bm*0.65)))local t=a.EduLaw
local dM={{b('ı '),{b('À'),b('[,ŞVö'),'go_walk'},
{b('Ğœ'),b('[,PÒ[,O[È'),'shop'},{b('Ğ–Á'),dO,'housing'},{b('Ğ‘ù'),(c.illness or 0)>0 and b('d=Ë:po')or b('Á  $6'),'clinic'}},
{b('şWLKf'),a.Trip and a.Trip.cur and{b('ı'),b(' ')..a.Trip.cur.p..b('  ')..a.Trip.cur.n,'mission'}or{b('Ğ '),j and('$'..j.weeklyPay..b('  ö'))or b('@MÔE['),'jobs'},
{b('sIÌÈ'),b('+Æ~=~Äu'),'gigs'},{b('÷Á '),aW and#aW.firms>0 and(b(' ')..a.dollars(aW.firms[1].cash))or b(' WMtp]['),'business',aW and#aW.firms>0 and 1 or 2},
{b('Ğ‘'),t and#t.loans>0 and b('Auæho')or b('HLJANÎHt'),'bank'}},{b('Ğ“'),{b('Ğ£Á'),t and t.course and b(' Á')or b('ÕLKW'),'edu_law'},
{b('÷Lp~'),t and t.legalCase and b('+AuKW!')or b('G ÒrjT'),'law'},{b('Ğ '),a.Politics and a.Politics.mayorCid==u and b('@òQ')or b('ÑLÉÌÖ'),'politics'},
{b('õ'),b('Q,OÈVG'),'transit',1},{b('Ğ“'),a.Press.fresh()and b('çîNV$1')or b('TN Õf'),function()a.Press.view=nil;a.open('press',1)end},
{b('ı'),b('ØÈVXV&'),'underworld',1}},}local d=204
for aa,N in ipairs(dM)do
a.bold(12,d,N[1],300,16);a.line(12+(N[1]and#N[1]>0 and 150 or 0),d+11,470,d+11);d=d+22
local e=0
for Q=2,#N do
local bq=N[Q];local aq=bq[3]
if type(aq)=='function'or q.screens[aq]then
local g=8+e%2*234;local D=d+F(e/2)*60
e=e+1
a.card(g,D,230,56,type(aq)=='function'and aq or function()a.open(aq,bq[4]or 1)end)a.bold(g+12,D+5,bq[1],208,20)a.text(g+12,D+31,bq[2],210,16)
end
end
d=d+F((e+1)/2)*60+4
end
elseif a.filter==2 then
cH(u,207,61)else
local bl=a.Social and a.Social.townPeople(u)or{}for h,X in ipairs(bl)do
local d=208+(h-1)*82
a.card(8,d,464,76,function()a.Social.openTalk(X)end)a.Face.who(13,d+4,0.62,X)
a.bold(84,d+8,X.name,238,20)a.text(84,d+34,X.role..' Â· '..a.lower(X.place),356,17)a.box(330,d+14,90,12);a.ink(332,d+16,F(86*M(X.trust,0,100)/100),8)a.text(84,d+54,a.Social.friendTier(X.trust),290,16)a.bold(446,d+22,'â€º',22,28)end
a.btn(8,624,464,62,b('ĞœÑ: ')..aK.mayor(n),function()W.record(u,'mayor',aK.mayor(n),b('Á'),true)if q.screens.politics then a.screen='politics'end
end)end
m.dock()end
local function dn()m.topBar(false)
local c=a.person
x.portrait(404,80,c,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,c.name..', '..x.age(c),380,24)a.text(16,118,(c.illness or 0)>0 and x.illName(c.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b('÷'),b('Ğ£'),b('÷'),b('÷')})
if a.filter==1 then
local j=a.Jobs and a.Jobs.current
local bO=a.Politics and a.Politics.mayorCid>0
local dX=bO and o.Cities()[a.Politics.mayorCid]local dN=c.housing=='hotel'and b('SRUù,PYã+')or c.housing=='relatives'and b(' EËVYT')
or c.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b('ÿ, $')or b('~+*V$'))..a.Items.lease.weekly..b('  ö'))or c.housing=='own'and b(' ')or c.tent and b('')or b(' ')
a.card(8,208,464,60,bO and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b('Ğ '),100,17)a.bold(18,238,bO and(b('ĞœÑ, ')..o.title(dX)..', $'..a.Politics.mayorSalary())or j and((j.posTitle or c.jobTitle or'')..', $'..j.weeklyPay..b('  ö'))or b(' '),420,19)
a.bold(446,222,'â€º',22,28)a.card(8,276,464,60,function()if ad()then a.screen='housing'else a.err=b('Ğ–=ÁLÿAÔEÒ.')end end)a.text(18,284,b('Ğ–Á'),100,17)a.bold(18,306,dN,420,19)a.bold(446,290,'â€º',22,28)
a.bar(352,b('Ğ—  â€º'),c.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b('Ğ‘  â€º'),c.energy,100)a.bar(420,b('÷  â€º'),c.satiety,100)a.bar(454,b('ø  â€º'),c.stress or 0,100)
a.bar(488,b('ßREU'),c.mood or 60,100)local y=a.Week and a.Week.diagnose(c)if y and y.btn then
a.wrap(y.body,524,444,22,4)a.btn(8,622,464,62,y.btn,y.act)else
a.wrap(b('õÁAO:îyL [OÖ@ö^ÇÕ.'),530,444,25)
a.btn(8,622,464,62,b('ÀYDhJwÊL ['),a.go('week_plan'))end
elseif a.filter==2 then
local aJ={}for A=1,x.craftCount()do local D=x.craftLevel(c,A);if D>0 then aJ[#aJ+1]={A,D}end end
table.sort(aJ,function(g,d)if g[2]==d[2]then return g[1]<d[1]end;return g[2]>d[2]end)
local dH=a.ru and{'Ğ³Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ½Ğ¾ÑÑ‚ÑŒ','ÑˆĞºĞ¾Ğ»Ğ°','ÑƒÑ‡Ğ¸Ğ»Ğ¸Ñ‰Ğµ','ÑƒĞ½Ğ¸Ğ²ĞµÑ€ÑĞ¸Ñ‚ĞµÑ‚'}or{'literacy','school','college','university'}a.text(16,210,b('úI@Uw')..dH[c.edu or 1]..b(' Â·  ')..(c.weeksExp or 0)..b(' .'),448,18)
local d=240
if#aJ==0 then d=a.wrap(b('Ğ ÁOMDQFúU×R^×ÌÊVjRE (ĞœG â†’ Ğ›ö)L^ Õ.'),244,444,26)+6 end
local k,w=a.pager(398,#aJ,3)for e=k,w do
local A,D=aJ[e][1],aJ[e][2]a.bold(16,d,x.craftName(A),250,19)a.text(270,d,x.craftRankTitle(D),110,17)a.bold(384,d,'+'..x.craftWageBonusPct(c,A)..'% $',88,18)a.box(16,d+27,448,12);a.ink(18,d+29,F(444*M(D,0,100)/100),8)d=d+50
end
local a2=x.statNames()
a.line(14,456,466,456)for h=1,6 do
local br=462+(h-1)*32
a.text(16,br,a2[h],176,19)for e=1,10 do local g=198+(e-1)*20;if e<=c.stats[h]then a.ink(g,br+4,16,14)else a.box(g,br+4,16,14)end end
a.bold(404,br,tostring(c.stats[h]),60,20,true)end
a.btn(8,656,464,44,b('Ğ o:iEf ')..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local a2=a.ru and{[0]='ĞšĞ°Ñ€Ğ¼Ğ°Ğ½Ñ‹','Ğ¡ÑƒĞ¼ĞºĞ° Ñ‡ĞµÑ€ĞµĞ· Ğ¿Ğ»ĞµÑ‡Ğ¾','Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ñ€Ğ°Ğ½ĞµÑ†','ĞŸĞ¾Ñ…Ğ¾Ğ´Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº','Ğ­ĞºÑĞ¿ĞµĞ´Ğ¸Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğ¹ Ñ€ÑĞºĞ·Ğ°Ğº'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,a2[c.bagType or 0],448,21)
a.bar(240,b('õ  ')..x.maxWeight(c)..b(' '),x.curWeight(c),B(1,x.maxWeight(c)))a.bar(270,b('úÑŠÁ  ')..x.maxVolume(c)..b(' '),x.curVolume(c),B(1,x.maxVolume(c)))local z={}if(c.rations or 0)>0 then z[#z+1]={b('ÀÁ Ã— ')..c.rations,b(' +40'),b('÷ÑŠ'),m.eatRation}end
if(c.meds or 0)>0 then z[#z+1]={b('Ğ› Ã— ')..c.meds,b('UÛQPÎCÊfdyU'),b('À'),m.takeMeds}end
if c.tent then z[#z+1]={b('À'),b('   +48  +24')}end
local bc={}for Z,Q in pairs(a.Items and a.Items.bag or{})do if Q>0 and a.Items.def(Z)then bc[#bc+1]=Z end end
a.Items.tidy()table.sort(bc,function(k,w)local g,d=a.Items.worn(k),a.Items.worn(w);if g~=d then return g end;return k<w end)for aa,Z in ipairs(bc)do
local cR=a.Items.worn(Z)
local y,Q=a.Items.def(Z),a.Items.bag[Z]local N,au=a.Goods and a.Goods.G[Z],a.Goods and a.Goods.w[Z]z[#z+1]={(cR and b('ßAuw')or'')..b(y[2],y[3])..(Q>1 and(' Ã— '..Q)or'')..(N and N.k~='now'and au and b('zDh=w')..au or''),a.Items.note(Z),N and N.k=='now'and b('À&ïUH')or a.Items.SLOT[Z]and(cR and b('÷')or b('ø'))or nil,function()if a.Items.SLOT[Z]then a.Items.dress(Z)else a.Goods.use(Z)end end}
end
local k,w=a.pager(644,#z,5)if#z==0 then a.text(16,316,b('ÀGFøTİ[ÁeAjí+.'),448,19)end
for e=k,w do
local f=z[e];local d=306+(e-k)*66
a.card(8,d,464,60)a.bold(18,d+7,f[1],f[3]and 310 or 440,19)
a.text(18,d+33,f[2],f[3]and 310 or 440,16)if f[3]then a.btn(338,d+6,128,48,f[3],f[4])end
end
else
local bv=a.Past
local d=a.wrap(x.bioLines(c)[1]..'. '..x.bioLines(c)[3]..'.',208,444,22,2)+4
local cN=bv.vetText(c)if cN then a.bold(16,d,cN,448,18);d=d+26 end
for aa,cL in ipairs(a.Story.traitLines(c))do
if d<400 then a.bold(16,d,cL[1],448,18);d=a.wrap(cL[2],d+23,444,20,2)+4 end
end
a.line(14,d,466,d);d=d+8
for h=#bv.life,1,-1 do
local f=bv.life[h]if d>500 then break end
a.bold(16,d,tostring(f[2]),56,18)d=a.wrapAt(f[3],78,d,386,21,2)+6
end
a.btn(8,552,464,54,b('õeCLÔt^åY'),function()a.open('life',1)end)a.btn(8,612,228,54,b('Ğ˜G&L ù='),a.go('fate'))a.btn(244,612,228,54,b('Ğ¥'),function()a.open('journal',1)end)
end
m.dock()end
local function dk()m.topBar(false)local c=a.person
a.bold(16,84,b('ş'),220,24)a.bold(240,84,a.dollars(c.cash),224,24)local as={}q.emit('deal_cards',as)local k,w=a.pager(644,#as,7)for e=k,w do
local d=124+(e-k)*73
a.card(8,d,464,67,as[e][2])local aa,bN=as[e][1]:gsub('[^\128-\191]','')if bN>40 then a.wrap(as[e][1],d+10,416,22,2)else a.text(20,d+21,as[e][1],416,20)end
a.bold(446,d+18,'â€º',22,28)end
m.dock()end
local bt={rent={'ı'},jobs={'Ğ '},clinic={'Ğ‘ù'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function dI(e)if bt[e]then return b(bt[e][1],bt[e][2])end
local Z=tonumber(tostring(e):match('^item_(%d+)$'))local y=Z and a.Items and a.Items.def(Z)return y and b(y[2],y[3])or tostring(e)end
local function dR(i)local cc,bR=a.logbook or{},C.pageSize
local bP=(a.logPages or 0)*bR
local N=bP+#cc-i+1
if N>bP then return cc[N-bP]end
local bj=F((N-1)/bR)+1
if m.arch.n~=bj or m.arch.g~=a.gid then m.arch={n=bj,g=a.gid,e=C.readArchivePage('lg',bj)}end
return m.arch.e[N-(bj-1)*bR]or'â€”'end
local function dr()
m.topBar(false)a.bold(16,84,b('ş'),448,24)a.tabs({b('Ğ¥'),b('úÔEÒ'),b('Ğ—'),b('Ğ“')})if a.filter==1 then
local cJ=(a.logPages or 0)*C.pageSize+#(a.logbook or{})
local k,w=a.pager(646,cJ,4)if cJ==0 then a.text(16,230,b('sMDãSÆCàWr.'),448,20)end
for e=k,w do
local d=210+(e-k)*108
local f=dR(e)local eo,b0=f:match('^(.-) Â· (.*)$')a.text(16,d,eo or'',440,16)
a.wrap(b0 or f,d+22,444,23,3)a.line(14,d+99,466,d+99)end
elseif a.filter==2 then
local u=o.S(a.sel)or ad()local cd=u and W.ensureCity(u)or{}a.bold(16,210,u and o.title(o.Cities()[u])or o.shortPlace(a.sel),448,21)local aw={}for e in pairs(cd)do aw[#aw+1]=tostring(e)end
table.sort(aw)local k,w=a.pager(646,#aw,5)for e=k,w do
local I=cd[aw[e]]local d=242+(e-k)*80
local aY=(a.elapsed or 0)-(I.obsDay or 0)a.card(8,d,464,74)a.bold(18,d+8,dI(aw[e])..': '..I.val,440,19)a.text(18,d+42,I.src..' Â· '..(aY<=0 and b('')or aY..b('K.^X'))..(W.isStale(I,aw[e]=='jobs'and'vacancy'or'price')and b('VÅWLïUHe')or''),440,17)
end
if#aw==0 then a.wrap(b('Ğ¢ËChUDQFÀEÊrLİoÉçÈVIEoZöÒLJ ÕoZíQ.'),250,444,26)end
elseif a.filter==4 then
local aR=a.Press.issues
if#aR==0 then a.wrap(b('ì ÿÁÆOÕJ íQF÷çîNÉÓo×AjeùwûĞœG â†’ Ğ“Qü.'),230,444,26)end
for h=#aR,1,-1 do
local d=210+(#aR-h)*72
a.card(8,d,464,66,function()a.Press.view=aR[h].n;a.open('press',1)end)
a.bold(18,d+8,a.Press.monthName(aR[h].n),440,19)a.text(18,d+37,a.Press.headline(aR[h]),440,17)end
else
local z={}for aa,A in ipairs(W.contacts)do z[#z+1]=A end
table.sort(z,function(g,d)if g.trust==d.trust then return g.id<d.id end;return g.trust>d.trust end)
local k,w=a.pager(646,#z,5)if#z==0 then a.wrap(b('Ğ—+~OMDQFÃUÊA ûĞœG â†’ Ğ›öü.'),230,444,26)end
for e=k,w do
local A=z[e];local d=210+(e-k)*86
local n=o.Cities()[A.cid]a.card(8,d,464,80)
a.Face.who(13,d+5,0.62,A)a.bold(84,d+8,A.name,240,20)a.text(84,d+34,A.role..' Â· '..(n and o.title(n)or'?'),376,17)a.text(84,d+56,(a.Social and a.Social.friendTier(A.trust)or'')..' Â· '..A.trust..'/100',440,16)a.box(330,d+14,130,12);a.ink(332,d+16,F(126*M(A.trust,0,100)/100),8)
end
end
m.dock()end
function m.walkTo(aq)local _,J=a.Way.start('foot',aq);if not _ and J then a.err=J end;return _ end
local function dE()local c=a.person
a.header(o.shortPlace(a.hero)..' â†’ '..o.shortPlace(a.sel))local a3,cf=o.routeSteps(a.sel),o.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b('ìiZÒr.'),90,444,28);a.bottom(a.go('map'));return end
local d=80
if a3 then
local cv=math.ceil(cf/5)local aG=x.stepEnergy(c,cf)local cp=B(0,c.energy-q.cfg.energyStop)local bg=B(F(B(0,(a.hour or 8)+cv-22)/14+0.99),aG>cp and 1+F((aG-cp)/60)or 0)
a.bold(16,d,b('À ')..cv..b(' ')..(bg>0 and(b('zîÁ]w')..bg)or''),448,24)a.text(16,d+36,b('Ğ£ÁdERw')..aG..b('  ')..c.energy..b('zB~w')..(c.rations or 0),448,18)
d=d+70
if bg>0 then
d=a.wrap(c.tent and b('øã@HèÁeABY.')or b('øã@HèÁeOŞÖÆÌwÓWT,L y~pÌyHFÀYMLJOM^ÁÜ.'),d,444,25)+6
if(c.rations or 0)<bg then d=a.wrap(b('À~jfÍVãîã.'),d,444,25)+6 end
end
else
d=a.wrap(b('À~Cö[ÆtÏ:jQA[Fø+ WMVÅR,OLJCÅÁ.'),d,444,27)+10
end
local ar=a.Items
if ar and ar.lease and o.S(a.sel)~=ar.lease.cid then
d=a.wrap(b('÷ =ÉCÑŠhQ:pİoKUèÁe×à*He.'),d,444,25)+6
end
d=B(d+8,330)if a3 then
a.btn(8,d,464,72,b('Ğ˜ '),function()local aq=a.sel
local cr=function()m.walkTo(aq)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aq,cr)else cr()end
end)d=d+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(d-8)then d=d+70 end
if q.screens.transit then
if ad()and o.S(a.sel)then a.btn(8,d,228,62,b('Ğ‘'),function()a.open('transit',1)end)end
a.btn(ad()and o.S(a.sel)and 244 or 8,d,ad()and o.S(a.sel)and 228 or 464,62,b('À'),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
local function du()a.header(b('Ğ§GOM@H^òÊ'))local a2=a.ru and{'Ğ“Ğ¾Ñ€Ğ¾Ğ´Ğ° Ğ¸ Ğ´ĞµÑ€ĞµĞ²Ğ½Ğ¸','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸ Ğ¸ Ğ¼Ğ¾ÑÑ‚Ñ‹','Ğ–ĞµĞ»ĞµĞ·Ğ½Ñ‹Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ğ¸','Ğ ĞµÑÑƒÑ€ÑÑ‹','Ğ ĞµĞ»ÑŒĞµÑ„ Ğ¸ Ğ»ĞµÑ','Ğ¢ĞµĞ¼Ğ¿ĞµÑ€Ğ°Ñ‚ÑƒÑ€Ğ°','ĞĞ¾Ğ¼ĞµÑ€Ğ° Ğ´Ğ¾Ñ€Ğ¾Ğ³'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'â—  'or'â—‹  ')..a2[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'â—  'or'â—‹  ')..b('ÀEØò* (RqZ&Qe)'),function()a.mapLite=not a.mapLite;a.layerKey=nil;C.saveIndex()end)
a.bottom(a.go('map'))end
local function dB()a.header(a.debug and b('ıf[ (YM)')or b('sS[Ojeù'),o.shortPlace(a.sel)..' Â· '..a.stamp(0))local cg=a.current()local cS=(o.Z(a.sel)==3 and o.O(a.sel)>=55)and 4 or o.Z(a.sel)
for j,dU in ipairs(a.calendar())do
local g=8+(j-1)%3*155;local d=80+F((j-1)/3)*118
local p=a.heat(a.sel)-a.temps[cS][cg]+a.temps[cS][j]a.btn(g,d,152,110,nil,a.debug and function()a.date(j);o.updateRoutes();a.screen='map'end or nil)a.text(g+4,d+18,dU,144,19,true)
a.bold(g+4,d+52,(p>0 and'+'or'')..p..'Â°',144,25,true)if j==cg then a.ink(g+16,d+94,120,7)end
end
a.wrap(b('õjEL óÇtEíŞUÛQd=ÍCVîÁM^iJùPuÜ.'),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b('ÀEÙjeù'),function()m.live(30)end);a.btn(244,630,228,54,b('ÀYDhJ'),a.go('week_plan'))end
a.bottom(a.go('map'))end
local function dv()a.header(b('Ğœö'))
local V={{b('÷'),a.go('slots')},{b('ĞœÖLİoZU'),function()a.open('roster',2)end},{b('Ğ‘~ZTÈ'),a.go('keys')},{b('ı '),function()a.Guide.topic=nil;a.screen='help'end},
{b('ßREÈ'),a.go('settings')},{b('ø '),function()a.Guide.newGame()end},{b('ìÏA^åW'),function()if a.playing()then C.saveSlot(0,true)end;a.home()end},{b('ìÏLLÖ'),a.quit},
}for h,s in ipairs(V)do a.btn(8,72+(h-1)*66,464,59,s[1],s[2])end
a.text(16,606,'Life17 '..q.ver..b(' Â·  #')..a.seed,448,18,true)a.bottom(a.go('map'))end
local function dC()a.header(b('ßREÈ'))local function bo()C.saveIndex()end
a.btn(8,80,464,70,b('Ğ¯: '),a.otherLang)a.btn(8,160,464,70,b('Ğ‘~ZTÈwGKYö'),a.go('keys'))a.btn(8,240,464,70,b('ı: ')..(a.mapLite and b('EØVRI')or b('')),function()a.mapLite=not a.mapLite;a.layerKey=nil;bo()end)
a.btn(8,320,464,70,b('÷ÏjIw')..(a.noEvents and b('ö')or b('ö')),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b('÷GUİI'),a.go('diagnostics'))a.btn(8,490,464,60,b('ú: ')..(a.debug and b('ö')or b('ö')),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
local function dl()a.header(b('÷GUİI'))local a1=a.mem()local V={{'Lua',tostring(_VERSION)},{b('õ'),q.ver},{b('À'),a1 and(F(a1)..' KB')or'â€”'},
{b('À, '),a.highGC and(F(a.highGC)..' KB')or'â€”'},{b('Ğ§ÊULp'),C.ioReads..' / '..C.ioWrites},{b('Ğ NñIÜU'),C.lastSaveBytes..' B'},{b('Ğœ'),'#'..a.seed..', '..(a.totalHex or 0)},
}for h,s in ipairs(V)do
local d=80+(h-1)*52
a.text(16,d,s[1],260,20);a.bold(280,d,s[2],184,20)a.line(14,d+40,466,d+40)end
a.btn(8,470,464,62,b('ú]ÌÙBH'),function()if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
q.reg('ui_shell',{drawFallback=cl,dock=m.dock,startLife=m.startLife,createLife=m.createLife,screens={start=cl,import11=dp,slots=dD,roster=dA,bio=dg,
new=dw,code=di,creator=dj,letter=ds,map=ck,world=ck,place=dz,go_walk=dF,city_item=dh,hero=dn,deals=dk,journal=dr,
trip=dE,inspect=dq,layers=du,season=dB,menu=dv,settings=dC,diagnostics=dl,}})
end
do
local a=q.V
local F,R,B,M=q.math.fl,q.math.min,q.math.max,q.math.clamp
local b=a.L
local o,x,C=a.World,a.Hero,a.Store
local function S(D)return b(D[1],D[2])end
local L={topic=nil}a.Guide=L
local b4={{{'ßÏVÒCH'},{'Ğ‘æÖîKÁ 24dERVCï+ŞUÛQ 40Fı+*LJPÿowûĞœGüVûĞ–=Áü.'},function(c)return c.housing~='none'end,'housing'},
{{'ßÏ×Ì'},{'ûĞœGüVûĞ Ì*üFĞ‘NoZööOÓÿö:PL^ŞEöChöÿö.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'şÙtOÈ'},{'ßoZûøhüANFÀYOOh=UMV[L =ÁCeCé.'},function(c)return(c.weeksExp or 0)>=1 end,nil},
{{'ú $50'},{'Ğ­Gpu^dyFõICGoŞ $6,İÿf+DhtEä.'},function(c)return c.cash>=50 end,nil},{{'ìÙeLJÉIRA qïy'},{'õN ~YwûĞœGüVûĞ£ÁüFß×RÁLC,^òÚCf.'},function(c)return(c.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'s+~ÙeC öé'},{'ûĞœGüVûĞ›öüFşÇOM×Ì,OÅKfíé,İSWöpAu.'},function()return#a.Know.contacts>=2 end,'place'},
{{'ìIHVIÄS Ù'},{'÷]tVX],CVqWjÑI,tEíFĞ¦J yóA ûşYü.'},function(c)return c.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function L.nextStep()for e,l in ipairs(b4)do if not l[3](a.person)then return e,l end end end
local a6={{{'÷ÄS^åH'},{'LÄGiäCÒYT'}},{{'Ğ§G^áIÜ'},{'REMCN,BÜ='},{
{'õNCEM:Aq,KfVÚEZ(Ğ—)VÌEH (Ğ‘),CGH (÷),DN (øN)FÀNZ&Äd=ÍVÊ ÍFøN^ÌE.'},
{'õUBHAYÚFûı*üwÕ[LÏFûĞœGü:ğÁVGjTKYHAÔEÒFûĞ“EüwÚEVïU,CMFûşYü:ğÁ^åGFûşÜUüwGiZW.'},
{'Ğ ÚKZTÈAqïUwûşfüL ûøhüFúU HOÏ^òÚáIÜ.'},{'÷EMCiW]C~~CI@ŞÖ@QeF÷qMCy@ANAIÿQ^X.'}}},
{{'ı Á '},{'f,Dh,Cï+,ñ'},{{'ıÚKWpUÛQÄu:İM,AIVÁFı[ÄuêàJr,^oZûşfüwEŞIÌ*QCf,OR,OoLİÁepIAA.'},
{'ûøhüİ@QCKÜCIFĞ•JCoeÄG-GAT,AqCÅPØToeLCEoAu.'},{'Ğ¢×ÌL h^DhöÉIöA ûÀYÜDhJü:^o^CEÕCI@ŞK.'},
{'Ğœeù ùJ~jTİÙÄëòf[:^o^K.'}}},{{'÷VÌyU,CNH'},{'Gi@QLÄGCuQ'},{
{'Ğ‘EHAIÿQ G=~ñ:OæÖÍ 75,APÿo 60,^iJùZ24F÷ï+ŞUÛQŞ 32t 56.'},{'ßo^ öÌOMXÊ=AANÜCE:ŞEQeVGCDKYHFøNCUÛödV,B,ŞFĞ£CÅSæILIBhWoCÛ.'},
{'Ğ£ëHjT:ŞC*ERVÌyUVI^×ÌÊV@&VSW[L RFĞ¢Ë &^ÔOMXA ûĞ“EüVûĞ—ÚEü.'},
{'Ğ AÔİÓoPÅwÁZÌyUC+åYjåFsyCNÏjTİÚÙ pC]S qÁM.'}}},{{'Ğ Ì*LiÁ'},{'M×RÁ óW@'},{
{'Ğ•HİØ×Ì*VÒDË ÇÈ,LjØCKWÅFsòÚAM^TVãSADZ@*QFõÔEÒVÒKYBWVåÿñIÿö.'},
{'Ğ–W@ZIRÁC^~FĞ§ëBÇjeù^áIZûĞ Ì*üOoeæTM ûsÍUü.'},{'Ğ ADhö^×ÌZN ÇTKWLKYö S ÇMé:PIù,KT,OE,KQ=,İ]MVM,ŞÁFĞ¢& çKöKf,^LCYFú×ÌÊOGğé+ö,LÆğ[tE.'},
{'õoJVÛURL ÁàÈ ÓA qOòÊ:ÉIÊC~EH,ChoZXiØWHöL GJ]FõIàVÛRIVqÁÖLCh@ÊJÉóöACÁY.'},
{'Ğ¢ÁY×Ì*PuÜFĞ˜fI,C+fùL^å=UMOYöAêÛEÈw*BqéL +~R@.'},{'ßCA×ZÅTdHÄRËLJdIHFĞ­GÉIöA ûşYüVû÷ü.'}}},
{{'ş  '},{'~+VåRÈ,CT'},{{'şOÕöÔGLJCE^C]ÁiåRFõÎ&ÉCé qQVZÕV Z,LC[ÁZJUZ~+.'},
{'ÀYÔE[wûĞœGüVûÀYüFßo^ öÌZ[ULJiuG,LAUOoeğÁVGCDjTCÒYH.'},{'Ğ§jíLJp]jTÉÕÙL×Ì*HVjT ÕÙOCTLOREÙC]Á.'},
{'÷EOàÈ:KÁZÎLİ[ö,tEèÓAq.'}}},{{'÷Á '},{'YÁVÛíVX]'},{
{'ßUÊC YMp $350:PDZqQ×ÌàFĞ ADhöp@ÊwG@VMVù+.'},{'ĞœRN~L Ñ„&DT×qÍUZSE[FõdíG ùfqKDZö,AdhTÔEZI×ÌàjØFsÅíöPI+L Ñ„=Ö.'},
{'Ğ—[UKJe^ ùLJŞÒFıÚÉIö^+ãULPÌÇÚ@UVÚèRI@öî.'},{'ı[ ùÓd=ÍK,DfiIöÿFú ZIÌ*Q,OMÉAŞÑŠÒFøZ@*QKf^d=KW? şçBC],PØ=TKRd,îpİEÈPKWİ[R.'}}},
{{'ş'},{'M*VQ,BYM'},{{'ßòÊ^o^ÔEL ûĞœÇüFÀ~LOÄuLdER,îöABYFĞ‘QLOMdRq.'},
{'ÀNhK=ÜtESAoK@-&BML yMR].'},{'Ğ£J^ÚSw~+C[KÇVIÌONQFúdNAAYZûĞ Ì*ü.'}}},
{{'Ğ oLLÖ'},{'EfVïUVÌ'},{{'ûĞ“EüVûĞ oüFúKö×Ì*,LÖ,CÒÈLdFıiEfŞÖ@QPTiïULA+ùÏ.'},
{'Ğ¥INRÕOUÛö qUE~×AKf,îDZÌ=Zã^ &Ş^å=TF÷YLÉTJ]HiÓCÔ[éLdyé.'},
{'Ğ¨Cà*öeKAu:iL W~HCuöŞOJù,PUŞŞML^ÒU,CY@AÔEZ@QLKT.'},
{'ûşYü:tMOIÌGVÌVÌLdAO@yFĞ§ ÍCIQVÊd=ZXY.'}}},{{'÷ù+L íREJ'},{'UVÇ,CY@'},{
{'ûşYüVûĞœMüF÷àÊVqQÇÊLÉRÊF÷+åYLIöAK]ZXjW,OÑGBNö×ÌDZEÊ.'},{'õGEêùNA G ZSEZXjeùOÏÆKÁDKf,DCYFÀHÔEÚp 70KÜCà*öe íREé,LpDBqé.'}}},
{{'ÃhULdó'},{'MÑ„,CQVù,Aö*'},{{'ĞùOÕöAd=ÔE[,OäO ÊyÑ„ÎFÀNhOÕ~CÑŠoZp]:d@QVG H G=~ÉçMF÷]p] GZÅTÉçR^d.'},
{'ıÑ„,B&ÛNMVSRUùVÈTVíQ,L]L Ñ„NÛFĞ ADhöÉIöVGBhWÙFĞ£í[JAÕÔE[,L öL.'},
{'õÕjfQeòjeùFĞ•SOMQKf,İhÁËpCG~.'}}},{{'Ğ¥@L [U'},{'ÑŠyUVÑ*VíQ'},{
{'úÑŠyULBYÔE[OM@öPTL G äFĞ§GÆİ[Áe,İ[ÁLJÆİ[Á Ó:^o^ [UVûı ÓÎü.'},{'Ğ¥ÎÉCé^@QCFĞ£ËL^à*Ë EAoèNÎö ùf,PØ=ËZGöeğyöFĞ£S]ÖLCIKYöÄWçMCS]àç.'},
{'ÀØLÔEM è+yoÔE,PÆÔ]CjÑEFõXL×Æİ[öeFßjGiGSÄëDhöèÓoîÄWç.'},
{'ßC]ÁiåRCEZGiSTFĞ›öÌAZ[UKJe^á*Lê+wqGIAU,PÑ„ÉÍV=ÁOæÖÍ.'},
{'Ğ–+JRBQPAu ÓEÍLJBWÓFĞ§RTSDZÕÙ:PAZ+QArÔE.'}}},{{'Ğ£JùLp~'},{'IoJV[VöÛ'},{
{'õPuTÔEZÅPIÙFú[HêÍÁKÍyVã yÙ ÁIFĞ‘uTHÔE[A+AChUPDÁ.'},
{'ĞœTLCÅwMÛËVtÛ,^ÁVIËFĞ¢&ÔE[OAéKYöAuêEÁiJùFĞ AòÚCIÜC].'},
{'Ğ¢öCGÆAÒFúÁTSAAdJóö,LÉÓoP * ä.'}}},{{'Ğ‘hLCEÈ'},{'ÇË,tE,BWÏË'},{
{'úd[BQ íQFÀ&hQCIVôoZÇËw*DË ÇÈV ùfL×Ì*KÇFĞ“EŞRI@öjeùé.'},
{'õJÈCEÈjföòwq=V,BWÏ+VÛVÛ*VÑEEVÅÎfVXhU,PN@G&FĞ˜BhYíQÄWçCLfVCEKfíéLCï+é.'}}},
{{'Ğ›ö  '},{'ÇVöÌ,KQ'},{{'şNZIRÁŞARqLOÅÿL *QVJPÄWçZXH.'},{'÷ ÊVGAdJVÅTCÑŠHeL äUHeFşQDËAqLKfVXGPLDİÚoALG&ö.'}}},
{{'Ğ“  Ñ'},{'ÌÖVM+,AÈ'},{{'Ğ§GC*HjÑE,DË ÊØ,LçRTHLOS[C*óFsGiAudöQ,CEMLPÚqU:DZ22%CUÛö.'},
{'ĞœÑjQCÜR,BNfRLOREÙOÏğÁFĞ›öpé+öVãS JJr.'},{'ĞœÑL^å=UOJùdNÆğ[VC^@QÉ:PT @oPTSêN*,KÇSjWLBÈFĞ§RËOÁCôQyF÷+åY×+Ê.'}}},
{{'÷LêÒ'},{'EÈ,OéW@UVM'},{{'Ğ£òÚCIËC]êÒwûşYüVû÷Lp~üVûıÒCIËüF÷EpôoŞBqRyU,ŞCLŞ GS,AêGÖ×ÉOJr.'},
{'÷EêEãVJ^H ]M*,CÅOSGÙ q,è+HAÎLJANÎHKfFsyè+UÆPI[ö.'},
{'ÃiR]jKHOfTV ZHCN+òVGL ÁFşòUjeù &wóW,İÍULJO.'},
{'õ öZÅTİÙCIjeùLJÔFşETÉMöOyOWôËCEM,OytSSOä.'}}},{{'şfÔE['},{'öQ,OVïù+'},{
{'Ğ“E Á^töCpY,CÉÇÈBh&ÏLC JFõ ûĞ‘öQü^o^CEÕ:iôo,C~=~ * öÒLæGC~=~OåQ.'},
{'Ğ˜òËjTAH ööCFĞ§d=ÍtVÊC~qZqôF÷KfíéjTdóHp IUù:tÅ G[Æ=,LAudLMH.'},
{'sN]@HÔEjQò,A×ÍFĞ“EOUğÁVGÉKJ:C+åY *JM,OGOÁË I[U,OGiJù.'}}},
{{'Ğ ËÔE['},{'ÌíVhË,PY'},{{'Ğ£×TC]Lï+,tØGLOÚFĞ¦fÆğ[ :d@QVGèSEdíãFûÀYüVû÷~üOMğZ[UO×+.'},
{'õdíG×ZtEäVjíËLO=ËKYİ[öd=Í.'},{'s=Ë ùLèÁC*]AdhT×ZW qäFĞ AfèÉÌZïØFşWjTBëçÏ.'},
{'ßå=UOJùp fh=ËêNKYQPY qäVÑOS[èÖ@QFĞ§ëÄQZS[èÁî^å=U.'}}},
{{'ıTÈLñIÜU'},{'Ì~ZTÈVãÈ'},{{'Ğ‘~æTMjT^+ÙC]Á:Kf,DhöVïeù,Ph,AYÕFûĞœföüVûĞ‘~ZTÈü.'},
{'Ğ˜IñIQeCÛOZMÚSKFĞ¨H ãDËVGKNóHÆ~=~ Ü.'},{'Ğ“Eñ[öP×L IA ûø] UüFúU EjTİÙ×ËZU.'}}},
}local function dm()local n=L.topic and a6[L.topic]if not n then
a.header(b('ı '))local i=#a6
local p=R(68,F(618/F((i+1)/2)))for e,y in ipairs(a6)do
local g,d=8+(e-1)%2*234,72+F((e-1)/2)*p
a.card(g,d,e==i and i%2==1 and 464 or 230,p-4,function()L.topic=e end)
a.bold(g+12,d+7,S(y[1]),e==i and 440 or 210,19);a.text(g+12,d+p-33,S(y[2]),e==i and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(S(n[1]))local d=80
if n[3]then for aa,l in ipairs(n[3])do local cI=#n[3]>=5;d=a.wrap(S(l),d,444,cI and 22 or 26)+(cI and 12 or 16)end
else
local cy=a.playing()and a.person.alive
local K=cy and L.nextStep()local bZ=0
for e,l in ipairs(b4)do
local cj=cy and l[3](a.person)a.box(14,d+2,20,20);if cj then a.ink(18,d+6,12,12)end
a.bold(46,d,S(l[1]),420,20)if not cj and bZ<4 then bZ=bZ+1;d=a.wrapAt(S(l[2]),46,d+27,418,22,3)+8 else d=d+36 end
if e==K and l[4]and q.screens[l[4]]then a.btn(46,d,240,42,b('À'),function()L.topic=nil;if l[4]=='place'then a.open('place',3)else a.open(l[4],1)end end);d=d+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b('õ '),function()L.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b('ş'),function()L.topic=L.topic%#a6+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
function L.newGame()a.draft='';a.candidate=nil;a.originPick=1;L.hid=nil;a.screen='pick'end
local function dy()
local P=C.loadIndex()a.header(b('ıdÒ Ù?'))local z={}for aQ=1,P.nextHid do z[#z+1]=P.heroes[aQ]end
if#z==0 then a.wrap(b('Ğ—Òr A EF÷[ÊBN]S:LVJù,CTRFúñIUe,L^à+HLjTC~=~iST Ü.'),90,444,28)end
local aT
a.Face.coarse=#z>5
for e,p in ipairs(z)do
if e>8 then break end
local g,d=8+(e-1)%2*234,68+F((e-1)/2)*116
if L.hid==p.hid then aT=p end
a.card(g,d,230,110,function()L.hid=p.hid end)if L.hid==p.hid then a.box(g+3,d+3,224,104);a.box(g+4,d+4,222,102)end
a.Face.draw(g+8,d+18,0.76,p.note and p.note:find('%.')and p.note or a.Face.of(p),p.age)local dK,dQ=p.name:match('^(%S+)%s*(.*)$')a.bold(g+92,d+14,dK or p.name,132,19);a.text(g+92,d+38,dQ or'',132,18)a.text(g+92,d+64,a.years(p.age),132,17)local cb,i=1,0;for Q=1,6 do if p.stats[Q]>i then cb,i=Q,p.stats[Q]end end
a.text(g+92,d+85,x.statNames()[cb]..' '..i,134,15)end
a.Face.coarse=nil
local function cz()a.candidate=C.loadHeroTemplate(aT.hid);return a.candidate end
if aT then
a.btn(8,540,464,66,b('Ğ˜: ')..aT.name,function()cz();a.screen='new'end)
a.btn(8,612,228,52,b('Ğ˜'),function()cz();a.screen='creator'end)a.btn(244,612,228,52,b('Ğ£'),function()a.confirm(b('Ğ£ ?'),aT.name..b('LãQLCMFßåZUPØÎe.'),function()C.deleteHeroTemplate(aT.hid);L.hid=nil end,b('Ğ£'))
end)elseif#z>0 then a.text(16,560,b('ßo^ E.'),448,20,true)end
a.btn(8,670,228,50,b('÷ '),function()if#z>=C.maxHeroes then a.err=b('ĞœRd=ÍDQ:iNoZ~S-U.');return end
x.reroll();a.screen='creator'end)a.btn(244,670,228,50,b('ÀNARqË'),function()x.reroll();a.screen='new'end)a.btn(8,728,464,62,b('ø'),a.go(a.playing()and'menu'or'start'))end
local function bp(i)return function()a.UI.live(i)end end
local aV={{'page',{'Ğ›ØHCIUù'}},{'day',{'ÀEÙKf'},bp(1)},{'week',{'ÀEÙDhö'},bp(7)},{'month',{'ÀEÙjeù'},bp(30)},{'rest',{'şfŞdCf'},function()if a.Week.pendingAny()then return bp(1)()end;local er;q.tx(function()a.Week.restDay()end);a.err=b('ìÓT:ÉÉJr.')end},
{'eat',{'s[Hz $2'},function()local c=a.person
if o.S(a.hero)and c.cash>=2 then if c.satiety>=92 then a.err=b('õ .')elseif a.Week.spend(45)then q.tx(function()c.cash=c.cash-2;c.satiety=R(100,c.satiety+42)end);a.err=b('s[JF÷GH ')..c.satiety..'.'end
elseif(c.rations or 0)>0 then a.UI.eatRation()else a.err=b('øQDCGW],DBM.')end
end},{'back',{'ø'},function()a.back()end},{'save',{'÷IUHLÇ'},function()if C.saveSlot(0,true)then a.err=b('÷.')end end},
{'map',{'ı'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ş'},function()a.open('deals',1)end},{'body',{'Ğ—ÚEL &'},function()a.screen='body'end},
{'plan',{'ÀYÔE['},function()local A=o.S(a.hero);if A then a.Town.show(A)else a.err=b('ìÆAÔEÒ.')end end},{'none',{'ø'},function()end},}a.keys={up=1,down=1,page=true}L.ACT=aV
function L.press(e)
local k=aV[a.keys[e]or 1]if not k or k[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
k[3]()return true
end
local function dt()a.header(b('Ğ‘~ZTÈ'),b('NoZTÕ,OGKRô'))
L.key=L.key or'up'for h,e in ipairs({'up','down'})do
local g=8+(h-1)*236
a.btn(g,74,228,70,'',function()L.key=e end)a.bold(g+8,82,e=='up'and b('õ')or b('ø'),212,19,true)a.text(g+8,110,S(aV[a.keys[e]][2]),212,16,true)if L.key==e then a.ink(g+8,134,212,5)end
end
local cs=math.ceil(#aV/2)for h,k in ipairs(aV)do
local g,d=8+(h>cs and 236 or 0),154+(h-1)%cs*52
a.btn(g,d,228,46,'',function()a.keys[L.key]=h;a.sideOff=false;C.saveIndex()end)a.text(g+8,d+14,(a.keys[L.key]==h and'â— 'or'')..S(k[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'â— 'or'â—‹ ')..b('÷+åY JØHVJ HCIUù'),function()a.keys.page=not a.keys.page;C.saveIndex()end)a.wrap(b('õAED +o û[ü,AN ûQü.'),642,444,21,1)
a.bottom(a.go('menu'))end
q.reg('guide',{screens={help=dm,pick=dy,keys=dt}})
end
local a=q.V
local F,ak,B,O,M=q.math.fl,q.math.abs,q.math.max,q.math.round,q.math.clamp
local b=a.L
function a.stop()local j=a.task
a.task=nil
if j and j.building then
a.report={peak=j.peak,slow=j.slow,auto=j.auto,taps=j.taps,code=a.seed}
end
if j and j.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(a8)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(a8 and 3 or 1)if a.paints>=12 or(a8 and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(a8)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if a8 or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
pcall(a.Store.saveSlot,0,false)end
end
function a.schedule(j)if j.pending or j.ticking then return end
if ctx and ctx.after and not j.tryTick then
j.pending=true
local _,bT,f=pcall(function()return ctx:after(j.hush and 1 or 25,function()if a.task==j and j.pending then j.pending=false;j.auto=j.auto+1;a.step()end
end)end)if _ and bT~=false and not f then return end
j.pending=false
end
if ctx and ctx.set_tick then
local _,bT,f=pcall(ctx.set_tick,ctx,50)j.ticking=_ and bT~=false and not f
end
end
function a.tidy()local J=a.mem()if not J or J<(a.gcBase or 0)*1.35 then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or J else a.gcBase=1e9 end
end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=b('õÁpTFĞ•JLIDZXÖYr,^oZYôOáIT.')a.leaving=true
end
local function ce()if not a.leaving or a.task then return end
a.leaving=nil
local function ap(n)return n and(pcall(function()n:quit()end)or pcall(function()n.quit()end))end
local aa=ap(ctx)or ap(ctx and ctx.system)end
function a.step(cB)local j=a.task
if not j then return end
j.started=a.now();j.left=cB and 220 or 110
local _,cE=coroutine.resume(j.co)local K=a.now()j.slow=B(j.slow,K-j.started)local a1=a.mem()if a1 then j.peak=B(a1,j.peak or 0);a.tidy()end
if not _ or coroutine.status(j.co)=='dead'then
a.stop()if not _ then
a.failure=tostring(cE);a.resetHits()elseif not j.loading then
a.autosave(j.from~=a.screen)end
a.repaint(j.from~=a.screen)ce()return cE
end
a.schedule(j)if cB and not j.hush or(not j.pending and not j.ticking)or(K-j.paint>=(j.hush and 1500 or 350))then
j.paint=K
a.repaint()end
return true
end
function a.run(ab,cA)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cq=a.screen
local s=ab()if not cA then a.autosave(cq~=a.screen)end
a.repaint(cq~=a.screen)ce()return s
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(ab),phase=1,loading=cA,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aP)a.g=aP;aP:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local j=a.task
if a.failure then
a.header(b('úMÉÜU'))
a.wrap(tostring(a.failure),110)a.text(16,620,b('ıUÊráI+KÉÓ[Ajfö'),448,20,true)return
end
local c1={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local c0={}if not j.building and not j.hush and a.person then
local c=a.person
a.bold(16,150,a.cancel and b('úØ+J@öâ€¦')or b('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,b('ş'),150,21);a.bold(198,262,a.dollars(c.cash or 0),240,22)a.bar(304,b('Ğ—'),c.health or 0,100)a.bar(346,b('Ğ‘'),c.energy or 0,100)
a.bar(388,b('÷'),c.satiety or 0,100)a.bar(430,b('À'),100-(c.stress or 0),100)a.btn(40,560,400,76,b('úØTÙ'))a.text(16,650,b('J öd~@æTM'),448,17,true)return
end
a.header('Life17  '..q.ver)
if j.hush then a.text(10,340,b('Ğ öâ€¦'),460,30,true);return end
a.text(10,200,j.building and b('÷[UZéI')or b('Ğ Á '),460,30,true)a.text(12,285,(a.ru and c1 or c0)[j.phase]or'...',456,23,true)
for e=1,10 do
local g=35+41*(e-1)if e<=(j.phase or 1)then a.ink(g,350,36,18)else a.box(g,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,b('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits()a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local cX={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,heir=1,map=1,world=1,place=1,hero=1,deals=1,journal=1}
local a5={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local aX={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local c2={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
q.screens.confirm=function()local y=a.dlg
if not y then a.screen=a.playing()and'place'or'start';return end
a.header(y.title)local d=a.wrap(y.text,120,444,28)d=B(d+30,320)a.btn(8,d,464,76,y.yes or b('ş'),function()a.dialogAnswer(true)end)a.btn(8,d+92,464,76,b('ú'),function()a.dialogAnswer(false)end)
a.text(16,d+186,b('Ğ‘~ZTÈwâ–¼KVâ–²Şï+'),448,17,true)end
local cU={prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function co(l)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local I=a.Way.force(l);if I then return I end end
if cU[l]or not a.inGame or not a.person then return nil end
if not a.person.alive then return q.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return l~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(l=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(l)end
end
local function dx()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=co(a.screen)or a.screen
local l=a.screen
a.frameOn=(not cX[l]and a.playing())or nil
a.frameModal=a5[l]~=nil or l=='run'and a.Runs.locked()a.frameTabs=c2[l]~=nil
local ab=q.screens[l]if ab then
ab()elseif q.mods.ui_shell and q.mods.ui_shell.drawFallback then
q.mods.ui_shell.drawFallback()else
a.header('Life17  '..q.ver)a.info(2,b('Ğ­IDZXÇfw')..tostring(l))
a.bottom(a.go('start'))end
if a.screen~=l then return false end
a.oy=0
if a.frameOn and not a.frameModal and q.mods.ui_shell then q.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local d=aX[l]and l~='start'and 79 or 4
a.cut(6,d,468,46);a.toast(d,46)end
a.frameOn=nil
return true
end
local function bD()for aa=1,4 do if dx()then return end end
end
a.redraw=bD
function a.back()local f=a.nav[#a.nav]if f then a.screen=f[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function eb(aE,aM,a_)local l=a.screen
local cO=a.navFilter
a.navFilter=nil
if l==aE or l=='confirm'then return end
for e=#a.nav,1,-1 do
local f=a.nav[e]if f[1]==l then
for j=#a.nav,e,-1 do a.nav[j]=nil end
if not cO and a.filter==aM then a.filter,a.page=f[2],f[3]end
if aX[l]then a.nav={}end
return
end
end
if aX[l]then a.nav={}elseif not a5[aE]then a.nav[#a.nav+1]={aE,aM,a_}end
if not cO and a.filter==aM then a.filter=1 end
if a.page==a_ then a.page=1 end
end
local function al(ab)local aE,aM,a_=a.screen,a.filter,a.page
if aE=='confirm'and a.dlg then aE,aM,a_=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local s=ab()eb(aE,aM,a_)return s
end
a.act=al
local function ct(e)local aF=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if a5[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if aX[a.screen]then return false end
a.back()return true
end
if aF==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aF==1);return true end
if not a5[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aF==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=M((a.page or 1)+aF,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local i=(a.filter-1+aF)%a.tabCount+1
if a.tabActions and a.tabActions[i]then a.tabActions[i]()else a.filter=i;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local a9=a.World.Cities()local ba=a.World.S(a.sel)or(aF==1 and 0 or#a9+1)for aa=1,#a9 do
ba=(ba-1+aF)%#a9+1
local h=a9[ba]and a.World.cityHex and a.World.cityHex(ba)if h then a.sel,a.center,a.layerKey=h,h,nil;return true end
end
return true
end
return false
end
local bE,bF
local function bJ(f)local g,d=f.x or 0,f.y or 0
if f.phase=='down'then bE,bF=g,d;return true end
if f.phase~='up'then return true end
a.err=nil
local Y,D=g-(bE or f.down_x or g),d-(bF or f.down_y or d)bE,bF=nil,nil
if ak(Y)+ak(D)>30 and a.screen=='map'and a.World then
local k,w=a.World.xy(a.center)if ak(Y)>=ak(D)and ak(Y)<40 then Y=Y<0 and-80 or 80 end
a.center=1+M(M(k,2,a.cols-3)-O(Y/80),2,a.cols-3)+a.cols*M(M(w,3,a.rows-4)-O(D/69),3,a.rows-4)a.layerKey=nil
return true
end
if ak(Y)+ak(D)>90 and(a.pageMax or 1)>1 then
local y=(ak(Y)>ak(D)and Y or D)<0 and 1 or-1
a.page=M((a.page or 1)+y,1,a.pageMax)return true
end
for h=1,a.hitCount do
local p=a.hits[h]if g>=p[1]and d>=p[2]and g<p[1]+p[3]and d<p[2]+p[4]then
p[5](g,d)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local bS=a.tiles[e]local b_,ej,ed=bS&0x1FF,(bS>>9)&0x3FF,(bS>>19)&0xFFF
local by,b9=ak(g-b_),ak(d-ej)if(a.screen=='world'and by<=230/a.cols and b9<=226/a.rows)or(a.screen=='map'and by<=40 and b9<=46-by*23/40)then
a.sel=ed
if a.screen=='world'or b_<36 or b_>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cG,cx,bM={},nil,-1000
local function dP(f)local bk=f.phase or f.state
if bk==nil or bk=='down'or bk=='press'then cG[f.key or'']=true
elseif bk~='up'or cG[f.key or'']then return false end
local K=a.now()if K>0 and f.key==cx and K-bM<250 and K>=bM then return false end
cx,bM=f.key,K
return true
end
function on_load(A)ctx=A or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(A)ctx=A or ctx;local j=a.task;if j and j.ticking then j.auto=j.auto+1;a.step()end end
function on_resume(A)ctx=A or ctx;if a.task then a.step()end end
function on_draw(A,aP)ctx=A or ctx
if a.task or a.failure then a.busy(aP);return end
a.g=aP
local _,f=pcall(bD)a.oy,a.frameOn=0,nil
a.mem()if not _ then
a.resetHits();aP:clear(0)a.text(14,12,b('úMáI+w')..tostring(a.screen),450,22)
a.wrap(tostring(f),80,440,24)a.btn(8,500,464,70,b('ø '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)end
end
local cW=setmetatable({},{__index=function()return function()end end})local cV={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}
local function em()local j=a.task
if not j then return end
local I=co(a.screen);if I then a.screen=I end
if not cV[a.screen]then return end
local l,N=a.screen,a.g
j.hush,a.dry,a.g=true,true,cW
pcall(bD)a.g,a.dry,j.hush=N,nil,nil
a.oy,a.frameOn=0,nil
a.screen=l
end
local function bH(s)if a.swapTo then local ef=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(ef);return s end
if s and a.World and a.playing()then
local j=a.task;if j then j.hush=true end
a.World.prepare()if j then j.hush=nil end
if a.inGame then em()end
end
return s
end
a.ready=bH
function on_input(A,f)ctx=A or ctx
local am=f.type=='key'if am and not dP(f)then return true end
if a.failure then
if am or f.phase=='up'then a.home()end
return true
end
if a.task then
if am or(f.type=='pointer'and f.phase=='up')then
local j=a.task
local d=f.y or 0
if j.hush then a.step(true);return true end
if am or(j.building and d>=706)or(not j.building and d>=545 and d<700)then
if j.building then a.home()else a.cancel=true;a.step(true)end
else
j.taps=j.taps+1;a.step(true)end
end
return true
end
if am then
local d_=aX[a.screen]and a.screen~='world'
if f.key=='back'and d_ then a.err=nil;return false end
return a.run(function()return bH(al(function()return ct(f.key)end))end,false)end
if f.type~='pointer'then return false end
if f.phase~='up'then return bJ(f)end
return a.run(function()return bH(al(function()return bJ(f)end))end,false)
end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=q;q.handlePointer=bJ;q.handleKey=ct end
