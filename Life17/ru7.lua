local D=L17
do
local a=D.V
local O,ac,G,ap,U=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local c=a.L
local B,ad,aR,av,Z,Q=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not Q then return end
local ab,c5=Q.dice,Q.say
local n={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=n
local dm={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local dk={{'ö'},{'ø'},{'÷Ñ„'},{'ı'},{'Ğ—'},{'Ğ'},{'ö'},{'Ğ›'}}
local function al(s)return c(s[1],s[2])end
local function P()return a.elapsed or 0 end
function n.kidAge(b)return O((P()-b.b)/365)end
local function bk(j)return a.year-j.by end
local function cq(aa,aT)local t=aa:match('%S+$')or''if a.ru then
local aY=t:gsub('Ğ°$','')
if aY:match('Ğ¾Ğ²$')or aY:match('ĞµĞ²$')or aY:match('Ñ‘Ğ²$')or aY:match('Ğ¸Ğ½$')then t=aT and aY..'Ğ°'or aY end
local cE=t:match('^(.*)ÑĞºĞ¸Ğ¹$')or t:match('^(.*)ÑĞºĞ°Ñ$')if cE then t=cE..(aT and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return t
end
n.surname=cq
local function bN()local f=a.person;return f.housing~='none'and f.homeCid==B.S(a.hero)and B.S(a.hero)or nil end
function n.together()return n.p and n.p.st>=2 and n.p.cid==B.S(a.hero)end
local function bG()local M={};for u,b in ipairs(n.kids)do if not b.away then M[#M+1]=b end end;return M end
n.atHome=bG
Q.ext.love=function(u,s)if n.p then n.p.love=U(n.p.love+s,0,100);return c('Ğ‘ ')..(s>0 and'+'or'')..s..'.'end end
Q.ext.bond=function(u,s,k)local b=n.kids[k.k or 0];if b then b.bond=U(b.bond+s,0,100);return b.n..c('*ÓDI')..(s>0 and'+'or'')..s..'.'end end
Q.ext.kidcraft=function(u,s,k)local b=n.kids[k.k or 0];if b then b.craft=s end end
Q.ext.kidedu=function(u,s,k)local b=n.kids[k.k or 0];if b then b.edu=G(b.edu or 1,s)end end
Q.ext.away=function(u,u,k)local b=n.kids[k.k or 0];if b then b.away=true end end
function n.canCourt(ax)local f=a.person
return not n.p and ax.trust>=45 and av.age(f)>=18 and math.abs(ax.age-av.age(f))<=20
end
function n.court(ax)local f=a.person
if not n.canCourt(ax)then return false end
if f.cash<4 then a.err=c('øANR[Á]Ì×$4.');return false end
if not a.Week.spend(120)then return false end
return D.tx(function()f.cash=f.cash-4
local ay=ab(100)<=20+ax.trust/2+(f.stats[5]or 5)*4-(av.trait(f,'scar')and 8 or 0)if not ay then
Q.ext.tr(f,-4,{n=ax.name})a.Social.lastLine=c5({'{n} UŞ*ûĞœjRBGHÀDIÙwBäUŞüHşzAùPFN Z.'},{n=ax.name})
f.mood=U((f.mood or 60)-6,0,100)return true
end
n.p={n=ax.name,f=ax.fem,cid=ax.cid,by=a.year-ax.age,role=ax.role,craft=ax.craftId,love=35,st=1,seen=P()}a.log(c('÷'),ax.name..c('*ò[CÕO.'))Q.push('love_first',{n=ax.name:match('^%S+')or ax.name,f=ax.fem,c=ax.cid})
a.screen='scene'return true
end)end
local function cd(d2)local d=n.p
if not d then return end
local q=d.n
n.p,n.due,n.want=nil,nil,false
for u,r in ipairs(aR.contacts)do if r.name==q then r.trust=ac(r.trust or 14,25)end end
a.log(c('÷'),q..': '..d2)
end
local function cD(aT,bh,aa)local z,I=a.day,a.current()local b={n=aa,f=aT,b=P()-bh*365,by=a.year-bh,m=I,d=ac(z,28),bond=bh>0 and 35 or 60,done=bh,edu=1}n.kids[#n.kids+1]=b
n.due,n.want=nil,false
a.log(c('÷'),c('ö ôCòIÅI')..aa..'.')
return#n.kids
end
local function c0(aT,i)return al((aT and dk or dm)[(i-1)%8+1])end
local function cU(aT,cV)for i=0,7 do
local q,ct=c0(aT,cV+i),false
for u,b in ipairs(n.kids)do ct=ct or b.n==q end
if not ct then return q end
end
return c0(aT,cV)
end
local function eb()return{{{'Ğ“ßIô^Óù^s$40'},function(f,k)if f.cash<40 then a.err=c('ø $40.');return false end
n.p.st=3
for u,r in ipairs(aR.contacts)do if r.cid==B.S(a.hero)then r.trust=U((r.trust or 14)+6,0,100)end end
return Q.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},k)end,{'Ğ“ÏOD ÌéÙPFÁÿABÁìL@ÄFG]YBğ^G.'}},
{{'ãÄQŞR[Á]s$5'},function(f,k)if f.cash<5 then a.err=c('ø $5.');return false end
n.p.st=3
return Q.fx(f,{cash=-5,mood=18,stress=-12,love=14},k)end,{'Ğ§VOwefÆ@FjòuMBBÒHÚZ]LM Ö]zê.'}},
{{'Ğ•ÿÁ '},{love=-8},{'ûĞ¥GFâ€” d[oK{n}Hâ€” Ğ¯ {P|P} ËBJü.'}},}end
Q.add({love_first={must=true,t={'ö Á'},x={'öRB&áFAïÌÄFWA@BÑ„YoH{n} JTeÔEdè {c}FEUDE&İCJ~BEZFóçSŞHøAqOÃjKÆÿQŞ.'},
o={{{'ÀGXæEï'},{love=8,mood=14,stress=-10},{'ûşEpJüFâ€” TMBfÖHØAEğCôX.'}},{{'ãTËEôCÁFTwÅ'},{love=12,stress=-6},{'{n} ÔBjiXKÊH÷ÏCzVCTMI]Áê.'}},
{{'Ğ '},{love=10,mood=16},{'÷ZG LG@R]MWHöfLMFTwU.'}}}},wedding={must=true,t={'÷'},x={'{n} îKq&Bd[SFjÖJe*ûĞœfÁ]TwôHşe^ÙwBYFtàü.'},o=eb},
quarrel_money={t={'ãd[ Eh'},x={'øADyCUH{n} {SM|SM} AJp*ûĞ£ YrßIjXSŞHĞ¢fiIYFWEîK?ü'},
o={{{'÷ÅIBLSËÅ'},{love=7,stress=4,craft={11,1}},{'øBqBUC+ÊAtäG]MZ.'}},{{'úË$10 &D['},{cash=-10,love=10},{'{n} yA+äÁKàÈFWZGC{ßM|ßM} ERÇÁ.'}},
{{'Ğ¥ÈÌIïõ'},{love=-14,stress=-4,mood=-8},{'şïIiM@HĞ§OIíÈI[ÁF×yá.'}}}},quarrel_time={t={'Ğ¢~jeÔ+à'},x={'Ğ£ÛDRZG^JH{n} YİeÔçÙPWHûĞ¯ jEuHĞ¯ EZFÃJdeoeõ r[]MZü.'},
o={{{'úDQëpA+à'},{love=14,stress=-10,energy=10},{'Ğ¦P^hIOóçj@HĞ­ÃBEáD.'}},{{'úÑŠOFJBóçJi'},{love=2,stress=3},{'{n} êeUHøEMÃÁ CLÍ@B&õwLM.'}},
{{'ûø ü'},{love=-12,mood=-5},{'Ğ˜ JÕFjYMH÷ÎByAEV.'}}}},partner_ill={t={'Ğ–'},x={'{n} {pyP|pyP}*È dFK=LHû÷EÆÁüFâ€” d[oK{|Y} BGÔáå.'},
o={{{'ÚËJAs$9'},{cash=-9,love=12},{'öJ ÆÄM LGêFqBer+.'}},{{'÷UIVáBÏ'},{energy=-28,stress=8,love=15,craft={12,1}},{'øAUõ VI MHöfZCÌÓF.'}},
{{'ÚYßŞFÃÆÁ'},{love=-15,mood=-6},{'ÀGÈHøE{n} {pLO|pLOÊ}FÃíV@RXH÷uT.'}}}},partner_offer={t={'Ğ¥GCÅ'},x={'{n} NKÄÏ*KäéàDNåõFhBGF×òÒ^Íù &zd]WùCDJÉHûĞ¯ jLuFÍBTü.'},
o={{{'ûÚÜF~Jõü'},{cash=26,love=4,stress=8},{'ĞœÍùRf@B&TCBÄàHÀÄAB.'}},{{'ûúü'},{love=8,mood=6},{'ÀÄELe×&PêCáDH{n} {iP|iP} &O I+Fó]Y+.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {Ç@|Ç@}HøE[Ær jEJi.'}}}},partner_day={t={'ØÙ~Q'},x={'øADyCQNIBCH{n} {Y@Ş|Y@} BioKrNÍ*LOCBÒFTW^ôX~h?'},
o={{{'şDËLÕGws$7'},{cash=-7,love=14,mood=10},{'Ğ£MHÚ*ÑÃ hFWAÒRòÒCLñ@Ä.'}},{{'Ğ§Å×íQŞFÃpÓ'},{love=5,mood=4},{'ûĞ¯ ZC{p|pÊ}Fâ€” Áë{n}Hâ€” ÀGDEpiPIóü.'}},
{{'ûşhILê?ü'},{love=-6,mood=3},{'÷BpÓHúqLZRÁ-ÙBpBVe.'}}}},leaving={must=true,t={'ÀäRMT'},quiet=true,x={'Ğ§XÛîKqïHûĞ¯ jõFâ€” d[oK{n}Hâ€” ÀGDEÍIÕ×OWçUHşCWAf+àü.'},
o={{{'ÀGæDQŞ'},function(f,k)if n.p and ab(100)<=40+(f.stats[5]or 5)*4 then n.p.love=32;n.p.seen=P();return c('Ğ§XRNÌë&TÑ„HĞ­ÃLuO^JFBfÖAÑÃYU.')end
cd(c('fyCjÅ.'));f.mood=G(0,(f.mood or 50)-25);f.stress=U((f.stress or 0)+18,0,100)return c('şïIpİÊIHĞ¢wpİeõFWAÇV.')end},
{{'ÚÏI+=DBóX'},function(f,k)cd(c('JDMÄIL-+G.'));f.mood=G(0,(f.mood or 50)-15)return c('øAäùBfd[@BELXHÚÜ RÇ.')end}}},
expecting={must=true,t={'ørÔy'},x={'{n} NÁKeqzqBd[oKjJHı hB@BRÍ=FJ ÿÁ SUF×t+CZ×ä=KV.'},
o={{{'úßIBÙùË&å='},{love=14,mood=22,stress=-8},{'÷uBOqLDMHöfLDMBtiU.'}},{{'÷JqàDNæWP'},{love=10,energy=-12,craft={4,4}},{'ıyPITáUëIHĞ—QEÇT.'}},
{{'ÀoQŞFÃDJV'},{love=12,stress=-6},{'ûĞœjZüFâ€” d[oK{n}Hö[Á]ßëó.'}}}},born={must=true,t={'Ğ˜'},x={'øFP^Wo+FğCBAïõHÚZ]oFÙW^NSFÃ{d|Á} J@Bj[ÇHúDMIíË.'},
o=function(u,k)local M={}for i=0,1 do
local q=cU(k.f,(k.i or 1)+i*3)M[#M+1]={{q,q},function(f)cD(k.f,0,q);f.mood=U((f.mood or 60)+25,0,100);if n.p then n.p.love=U(n.p.love+10,0,100)end;return c('Ğ¢òIt+CÅI')..q..c('H÷ËtÓ^X OÃjU.')end}
end
return M
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şÓÉ^Wo+FPÜÉCGQFeùË ÊH{n}F{m} UFjioK&erYGV*{|Y} OKzÉ^G[ BNSEñS.'},
o={{{'ÀXËDzhKBQ'},function(f,k)if f.cash<25 then a.err=c('øAàBBXqÌ×$25.');return false end
f.cash=f.cash-25
local i=cD(k.f,k.m,k.n);n.kids[i].craft=6
f.mood=U((f.mood or 60)+18,0,100)return c5({'Ğ§NÜ árG[ LMHĞ§NÜ A{n} {Æ@|Æ@}*ûĞ Rr+AÅIP?ü Ğ‘àBBXAÖÄIt$25.'},k)end},
{{'Ğ£:RfÿÁ jdZÒ'},{stress=5},{'ÀG[ AV^DÌ ELHöfjÖNÌÄ.'}}}},k1={t={'À '},x={'{n} îSFNIAeqÙOÌFioK&×Bz iTÔzå.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§UCABeBzêHÚZ]ÿÁ J eùQ.'}},{{'şË+B{Ï|Ï}'},{bond=5,mood=12},{'{n} {+Á|+Ê} E&B{Õ@|Õ@} E=qÊ+õ*ÏÁ.'}}}},
k3={t={'øV^TP'},x={'{n} doKBÁKerjEOFAÆDEoWHşEAMWFEJAÿÁ M.'},
o={{{'Ğ‘ËAJ]s$10'},{cash=-10,bond=8,energy=-14},{'öJ íMéMÃLï HĞ£P.'}},{{'şËTDE ê'},function(f,k)if(f.meds or 0)<1 then a.err=c('Ğ›TDAU.');return false end;f.meds=f.meds-1;return Q.fx(f,{bond=8,stress=6},k)end,{'ı JUq{n} {Æ@|Æ@} EpJHĞ›RÆr&U.'}},{{'úËá]BjQ'},{energy=-30,stress=14,bond=10},{'Ğ¢BVHøAUÁõ {n} {Ì|ÌÊ} Rr&óFBfjP@ÄIEL.'}}}},
k5={t={'À'},x={'ûÚóqyùCjÕU? Úóq~GàU? ÚóqqYrME=?ü {n} pÕÁKñGRÆñtAÖu B&T^ÁKiU.'},
o={{{'úË&ô'},{bond=10,energy=-8,kidedu=1},{'øAoùË[ÏRfBpMÄ.'}},{{'ÀoËÉCiU'},{bond=9,mood=8},{'Ğ¢òIëÓùAYUFÃyùCíWÈóV.'}},{{'ûöJDFYü'},{bond=-5},{'{n} {Á|Ê} JËqñuHúBiMBiV.'}}}},
k7={t={'Ğ¨'},x={'{n} {ÒG|ÒGÊ} Rô zHĞ£SPITM*oÑ„PY~+TFiBBOBÖŞé$8HĞ˜BDILÏÔ+àFVCÙwÎõ.'},
o={{{'÷ÖJItWqs$8'},{cash=-8,bond=6,kidedu=2},{'ö òÒ^hI{n} {íÁ|íÊ} Ü iV*{iM|iM} ZFqWçjÈ.'}},{{'Ğ£æ+AEóJ'},{energy=-16,bond=12,kidedu=2},{'Ğ‘f@BEUHÀN[CÈEEûZü.'}},{{'ÀDILÏÔED'},{bond=-4,cash=4},{'{n} ÙTÔXqBioKu FÃÁKrOT.'}}}},
k9={t={'Ğ  '},x={'Ğ—A^q{g} Z-ÃåSHûúÛ]AV^LÁHúÛLBjÅHúÛÔîGSüHÀÁéÑÃÇ~ÅR iV.'},
o={{{'ú'},{bond=14,mood=10,cash=-3},{'ÀAYMBĞ“=JÈHúÛSëå.'}},{{'øBqG^['},{bond=2,energy=-5},{'{n} XKw=qT^hHĞ“=JRGrBÎÔFÃLO.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢B~ÉHö]jQMEÕCûLóü.'}}}},
k11={t={'Ğ§ğCÈê'},x={'÷+OwíÁ {v} AHÀyY~zìÈFWhEJSFA{|Y} ioKjVQFAR[.'},
o={{{'öÅCiJiËq+OT'},{bond=12,energy=-14,trust=4},{'ıRNq+Ow{|} YMRRuG.'}},{{'ØQæ$4 BLd[S'},{cash=-4,bond=6},{'öOÈ*ÈBB~ñuW^[êFWZJ~yU.'}},{{'ø'},{bond=-10,stress=4},{'{n} yCj{LMŞ|LM}HĞ­ÃjX×BÃFÃûj{J|JÊ}ü.'}}}},
k13={t={'ûöfOóçjLOàUü'},x={'şïIpİÙFA=^HøAïBàT*ûøCXSüH{n} {ÒG|ÒGÊ} AX×UEBòIDÍUŞR^.'},
o={{{'ÀXÌIL ïIÌõ pÄå'},{bond=10,mood=8},{'Ğ§NÜ árpÄìïÌÊIrÄJhÉBTBBoW.'}},{{'úäætLW'},{bond=4},{'ı ğq{n} {ÒP|ÒÊ} {|à} B{TM|TM}*ûĞ¨AOódü.'}},{{'÷ßIïIrUP'},{bond=-12,craft={4,1}},{'Ğ¢òI=KïBB=KJd[J.'}}}},
k15={t={'ı '},x={'{n} îKRBXVçGäHûĞœjLAÇQHĞ£SPIMSFàDN ÁFA~jYõHĞ¢fTw{ÒJ|ÒJ}?ü'},
o={{{'Ğ£SëMCs$45'},{cash=-45,bond=10,kidedu=3},{'ÀÄA @ÿAíXKEuHö T+]ÆAEeh.'}},{{'ößIt[Á ÇÍÈ'},function(f,k)
local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
local b=n.kids[k.k or 0];if b then b.craft,b.lv=aQ,G(12,O(aE*0.5))end
return Q.fx(f,{bond=12,energy=-8},k)end,{'ÀNe~JiAÒAo[HöfLä@BÁ &VCÅ.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n} =Îõ {X@|X@} yáFALZ]{TM|TM}*ûĞ‘qÄËtUü.'}}}},k18={t={'Ğ§XÛqï'},x={'{n} {È@|È@}RÿHĞœMF×OqBZK^G[w{|Ê}HûĞ¯ qÄQHÀJÕü.'},
o={{{'şË$30 &+G'},{cash=-30,bond=14,away=1,mood=-4},{'ÚÜ ÁHöfÿÁ +çàMFğCÆDEôàÑ„z.'}},{{'úßIBiDS'},{bond=8,away=1,mood=-6},{'şADME×á.'}},{{'ÚÆæDQë+'},{bond=-2,mood=4},{'{n} {DMŞ|DM}HĞ§XÛîKL GQõFÖJÉ.'}}}},
k_letter={t={'À  {g}'},x={'ÚNwDMRGH{n} ÔEJiFEWQCR+]&EBqDGwJeUF+GfBÒ.'},
o={{{'úUæÓÉ]ÄÏ'},{bond=8,stress=-8},{'öfiPBYÄËBDGêHöEÅIDJOù.'}},{{'ÚË$10'},{cash=-10,bond=7},{'Ğ§NÜ Íù hBïÌÄ*ûıBôCMZü.'}},{{'ÚËtdD'},{bond=10,mood=14,energy=-5},{'{n} {íM|íM} &A~B{LO|LOÊ}RÁFÃoP.'}}}},
k_help={t={'ÚÏÿIKU'},x={'{n} ÊÁK&Dy WïHûĞ¢f{W@|W@} hRôYùËUHøCLü.'},o={{{'À'},{cash=24,bond=4,mood=8},{'ÀoOËTMIz=Fó]ÕQ.'}},{{'ößIZE&á'},{cash=4,bond=9,mood=10},{'Ğ§^@BELV.'}}}},
kin_ill={t={'Ğ¢PJA +à'},x={'û{n} yUH÷JeÔEüHöJédèC{c} NÁKhBòÁ.'},o={{{'ÚË$20 &Já'},function(f,k)if f.cash<20 then a.err=c('ø $20.');return false end;f.cash=f.cash-20;n.cure(k.n,92);f.mood=U((f.mood or 60)+4,0,100)end,{'Ğ§NÜ =Îõ íAiİT*{n} ğC{zUŞ|zUŞ} RJHĞ—YSFæU.'}},
{{'ÚËTD['},function(f,k)if(f.meds or 0)<1 then a.err=c('Ğ›TDAU.');return false end;f.meds=f.meds-1;n.cure(k.n,80)end,{'ÚìAUCHöfSMBT.'}},
{{'øÄQFÃíuUCLZ'},function(f,k)n.cure(k.n,55);f.stress=U((f.stress or 0)+10,0,100)end,{'ûÚZü GCÈ[HĞ¢yEÓV.'}}}},kin_parcel={t={'Úì +à'},x={'Ğ¯ÿFÖS^TõH{n} {LÈ@|LÈ@}RhFpÉCVBBpÄå*ûøFjÑWVHĞœfjuÉü.'},
o={{{'øUIVBJ'},{rations=2,mood=14,stress=-8},{'úÛÓ=CzddHĞ¢CjeU.'}},{{'úJætiÔ$8 BÄÏ'},{rations=2,cash=-8,mood=16,stress=-10},{'şhB{n} {ßM|ßM}FAÄE{SM|SM} ñu.'}}}},
kin_help={t={'şAÆ@Iİ'},x={'{n} ÔXGFBÑÃYîJeUHö WùCíÄT*ûĞ¢ îKG×LNu=FÙwÃÁ Gü.'},
o={{{'ÚË$12 &Gõ'},{cash=-12,mood=10},{'Ğ¢ òI{q=d|q=Á} L ùU.'}},{{'ÚÆæñu^LÏ'},{energy=-5,stress=3},{'ÚOBAN BğHĞ£R]LZ]íLß.'}}}},
kin_dead={must=true,t={'Ğ§ÁY~JT'},x={'{n}HÀÄEíErLÕOFTRÁRVHö WïCKdùAKäGçMZ:RfJBõFWABMhê.'},
o={{{'ÚËÆDSës$10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ Ï@fîEyCõFóRfMHı^JTM Z-Ã[Á.'}},{{'ØIqÍ'},{mood=-16,stress=4},{'÷AdPAGVFEWù.'}}}},
kin_house={must=true,t={'ıõ  '},quiet=true,x={'Ğ XSP^yCUHøioédèC{c} òuM õ*+]òIeHöÌB=KÙwFZEOÃjÒXKYDÇ.'},
o={{{'úäæ+]ô'},function(f,k)Z.addProp(k.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'øAWŞCiUBeçGäHÚuéYùËU.'}},{{'ÀèËBßIh'},function(f)f.cash=f.cash+120;f.mood=G(0,(f.mood or 60)-8);return'+$120'end,{'ÚåQPIÖÿM jzæÈõ.'}}}},
})function n.cure(q,dz)for u,b in ipairs(n.kin)do if b.n==q then b.sick=ab(100)>dz and P()+20+ab(30)or nil end end
end
function n.weekCost()local r=0
for u,b in ipairs(bG())do local k=n.kidAge(b);r=r+(k<7 and 2 or k<16 and 3 or 1)end
return r
end
function n.weekIncome()
local d=n.p
if not d or d.st<2 then return 0 end
local cJ=false
for u,b in ipairs(bG())do if n.kidAge(b)<3 then cJ=true end end
local d8=ad.meanWeeklyWage(B.Cities()[d.cid])or 20
return cJ and 0 or G(1,ap(d8*0.2))end
local dp={1,3,5,7,9,11,13,15,18}
local dq={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function br(f,am)if not f.alive then return end
local d=n.p
local bl,cY=n.weekCost(),n.weekIncome()f.cash=f.cash+cY
local cj=ac(f.cash,bl);f.cash=f.cash-cj
if am then am.family=(am.family or 0)+cY-cj end
if cj<bl then
for u,b in ipairs(bG())do b.bond=G(0,b.bond-3)end
if d then d.love=G(0,d.love-3)end
f.stress=U((f.stress or 0)+6,0,100)if am then am.note=c('şU]jQ@E&uqBÖ.')end
end
if d then
local cX=P()-(d.seen or 0)local cH=d.cid~=B.S(a.hero)if cX>21 or(cH and cX>10)then d.love=G(0,d.love-(cH and 3 or 2))elseif d.st>=2 and d.love<90 then d.love=d.love+1 end
if d.love<=12 and Q.push('leaving',{n=d.n:match('^%S+')or d.n,f=d.f,c=d.cid})then return end
if d.st==2 and d.love>=75 and not d.asked and n.together()and Q.push('wedding',{n=d.n:match('^%S+')or d.n,f=d.f})then d.asked=P();return end
if d.asked and P()-d.asked>120 then d.asked=nil end
end
if n.due and P()>=n.due and(not d or n.together())then
n.due=nil
if Q.push('born',{f=ab(2)==1,i=ab(8)})then return end
n.due=P()end
for i,b in ipairs(n.kids)do
local k=n.kidAge(b)for u,L in ipairs(dp)do
if k>=L and b.done<L and not b.away then
b.done=L
if k<=L+1 and Q.push('k'..L,{n=b.n,f=b.f,k=i})then return end
end
end
end
if P()<n.gap then return end
local ae={}if n.together()then for u,t in ipairs(dq)do ae[#ae+1]={t,{n=d.n:match('^%S+')or d.n,f=d.f}}end end
for i,b in ipairs(n.kids)do
if b.away and n.kidAge(b)>=18 then ae[#ae+1]={(b.bond>=60 and f.cash<40)and'k_help'or'k_letter',{n=b.n,f=b.f,k=i}}end
end
for u,b in ipairs(n.kin)do
if not b.sick then
local ai=bk(b)>=62
ae[#ae+1]={ai and ab(2)==1 and'kin_ill'or ab(2)==1 and'kin_parcel'or'kin_help',{n=b.n,f=b.f,c=f.home}}end
end
if#ae>0 and ab(3)==1 then
local R=ae[ab(#ae)]if R[1]~=n.last and Q.push(R[1],R[2])then n.last=R[1];n.gap=P()+26+ab(24)end
end
end
local function dU(f)local d=n.p
if d and n.want and not n.due and n.together()and d.love>=50 and(d.f and true or false)~=(f.sex==2)then
if G(d.f and bk(d)or 0,f.sex==2 and av.age(f)or 0)<45 and ab(4)==1 then
n.due=P()+250+ab(25);n.want=false
Q.push('expecting',{n=d.n:match('^%S+')or d.n,f=d.f})end
end
for i=#n.kin,1,-1 do
local b=n.kin[i]local k=bk(b)if(b.sick and P()>=b.sick)or(k>=70 and ab(1000)<=(k-66)*2)then
if not Q.push('kin_dead',{n=b.n,f=b.f,c=f.home})then break end
table.remove(n.kin,i)
if#n.kin==0 then
f.noKin=true
Q.push('kin_house',{c=f.home})Z.syncHousing()end
break
end
end
end
function n.heirs()local M={}for i,b in ipairs(n.kids)do if n.kidAge(b)>=1 then M[#M+1]=i end end
table.sort(M,function(k,w)return n.kids[k].b<n.kids[w].b end)
return M
end
function n.continueAs(i)local ai,b=a.person,n.kids[i]if not ai or ai.alive or not b then return false end
return D.tx(function()local bS=G(0,16*365+4-(P()-b.b))local bh=O(bS/365)if bS>0 then
local ee=a.year
local z,I,g=a.future(bS)
a.day=z;a.date(I);a.year=g;a.elapsed=P()+bS
for ef=ee+1,g do D.emit('year_end',ef)end
end
local bJ=n.kidAge(b)local t={}for V=1,6 do t[V]=U(O(((ai.stats or{})[V]or 5)/2+2.5)+ab(3)-2,2,9)end
local cN={}if b.craft then cN[b.craft]=b.lv or 14 end
local f={name=b.n..' '..cq(ai.name,b.f),sex=b.f and 2 or 1,age=bJ,m=b.m or 7,day=b.d or 1,birthY=b.by,stats=t,home=ai.homeCid and ai.homeCid>0 and ai.homeCid or ai.home,startCid=B.S(a.hero)or ai.home,familyTier=ai.cash>=400 and 3 or ai.cash>=80 and 2 or 1,
edu=b.edu or 1,cash=G(6,O(ai.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=G(1,ai.bagType or 1),tent=ai.tent,skills={work=10,nav=10,drive=0,count=t[4]*4},crafts=cN,travel=0,alive=true,
weeksExp=0,hasRec=b.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(b),}local a_,dL,dw,cP=Z.ownedHome,Z.flats,Z.bag,a.Under and a.Under.deadNpcs
for u,q in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local I=D.mods[q]if I then
if I.reset then I.reset()elseif I.unpack then I.unpack(nil)end
if I.setExtra then I.setExtra({})end
end
end
Z.ownedHome,Z.flats,Z.bag=a_,dL,dw
if cP then a.Under.deadNpcs=cP end
for u,r in ipairs(aR.contacts)do r.trust=G(12,O((r.trust or 14)*0.5))end
local a7,d={},n.p
if d and a.year-d.by<80 then a7[1]={n=d.n,f=d.f,by=d.by};f.noKin=false;f.home=d.cid end
for V,h in ipairs(n.kids)do
if V~=i then local r=aR.addContact(h.n..' '..cq(ai.name,h.f),h.f and c('')or c(''),f.home,0);r.trust=U(40+O(h.bond/3),40,80)end
end
local dO=n.gen+1
n.p,n.kids,n.kin,n.due,n.want,n.gap,n.gen=nil,{},a7,nil,false,P()+30,dO
Q.q={}a.person=f
local L=f.home
if B.Cities()[L]and not B.Cities()[L].ghost then a.hero=B.cityHex(L)end
f.start=a.hero;f.startCid=B.S(a.hero)or L
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
B.updateRoutes()Z.syncHousing()if a.Past then
a.Past.before={{b.by,c('Ğ XSP*')..ai.name..c('HşUDEÆEtÑZ]C+.')},{a.year,c('øuD[*')..a.dollars(f.cash)..c('F@Á BÎAô.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(c('øMEÏîßPV^BLCèSP*')..ai.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(f.startCid,6)end
a.log(c('ø[CLWO'),f.name..c(', ')..bJ..c(' HĞ–IÆ+UŞ.')..(bh>0 and c(' ÀGEU*')..bh..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',f.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local dr={{'DÇáUÍ'},{'Á '},{' '}}local function dZ(f,d)local af=B.S(a.hero)==d.cid
local cn={}local function F(m,aU)cn[#cn+1]={m,aU}end
F(c('öNR[Á]s2 F$3'),function()if not af then a.err=d.n..c(' ÁKtdèC')..B.title(B.Cities()[d.cid])..'.';return end
if d.day==P()then a.err=c('÷XRfğCÆPBNRÅ.');return end
if f.cash<3 then a.err=c('ø $3.');return end
if not a.Week.spend(120)then return end
D.tx(function()f.cash=f.cash-3;d.day,d.seen=P(),P();d.love=U(d.love+5,0,100);f.mood=U((f.mood or 60)+8,0,100);f.stress=G(0,(f.stress or 0)-10)end)
a.err=c('Ğ¥ . Ğ‘ +5.')end)F(af and c('ÀXGws$8FJé=Îõ')or c('ÀÄErLÕW]s$8'),function()if(d.gift or-9)>P()-7 then a.err=c('ÀXGwğC &ÑZ^=Î.');return end
if f.cash<8 then a.err=c('ø $8.');return end
D.tx(function()f.cash=f.cash-8;d.gift,d.seen=P(),P();d.love=U(d.love+8,0,100)end)a.err=c('Ğ‘ +8.')end)if d.st==1 then
F(c('Ğ–æÅ'),function()
if not af or not bN()then a.err=c('øğ×@ÁéXV]dè.');return end
if f.housing=='rent'and Z.lease and Z.lease.kind=='dorm'then a.err=c('ö ÖÿSB[Á]jLPß.');return end
if d.love<60 then a.err=c('ãV*Ì&ÓDI60.');return end
D.tx(function()d.st=2;d.love=U(d.love+6,0,100);a.log(c('÷'),d.n..c('*òIÁRÅ.'))end)end)
else
if not af and bN()then
F(c('ÚËòËõÕ'),function()if d.love<50 then a.err=c('øğ&ÓDI50.');return end
if f.cash<15 then a.err=c('ÀNÜ îK$15.');return end
D.tx(function()f.cash=f.cash-15;d.cid=B.S(a.hero);d.love=d.love-5;d.seen=P();a.log(c('÷'),c('÷~òMAtdè ')..B.title(B.Cities()[d.cid])..'.')end)end)end
if(d.f and true or false)~=(f.sex==2)then
F(n.due and c('Ğ–Á Á')or n.want and c('Ğ¥i]ÇÁT*Õ')or c('Ğ¥i]ÇÁT*U'),function()if n.due then a.err=c('úDMI=Î*')..G(1,O((n.due-P())/7));return end
D.tx(function()n.want=not n.want end)end)end
end
F(c('ãDQŞ'),function()a.confirm(c('ãDQŞ?'),c('öNÌIÑÃÔPHşUBäÌëR.'),function()D.tx(function()cd(c('JDMÄ.'))end);a.screen='family'end,c('ãDQŞ'))
end)return cn
end
local function dD()local f=a.person
a.header(c('÷'),n.gen>1 and c('LWOC')..n.gen or nil)local g,d=72,n.p
if d then
a.card(8,g,88,94);a.Face.who(11,g+5,0.8,{name=d.n,fem=d.f or false,age=bk(d),cid=d.cid},d.love>=70 and 1 or d.love<30 and 2 or nil)
a.bold(106,g+4,d.n..', '..bk(d),360,22)a.text(106,g+34,al(dr[d.st]),360,17)a.text(106,g+60,c('Ğ‘ ')..d.love,130,17);a.box(240,g+64,226,12);a.ink(242,g+66,O(222*U(d.love,0,100)/100),8)g=g+102
for u,A in ipairs(dZ(f,d))do a.btn(8,g,464,48,A[1],A[2]);g=g+54 end
else
g=a.wrap(c('ÀfLìUHıA+ïC+D=K45FtJd[CrPW]LSëûÚË&ÕOü.'),g,444,24)+8
end
a.line(14,g+2,466,g+2);g=g+10
local q=#n.kids
local ck=G(1,O((570-g)/56))local k,w=a.pager(650,q,ac(ck,5))for i=k,w do
local b=n.kids[i]a.card(8,g,464,50,function()n.sel=i;a.screen='kid'end)a.Face.draw(12,g+2,0.41,a.Face.kid(b),n.kidAge(b))a.bold(62,g+13,b.n..', '..n.kidAge(b),146,20)
a.text(210,g+15,b.away and c('ÁKiÎV')or c(''),130,16)a.box(346,g+18,90,12);a.ink(348,g+20,O(86*b.bond/100),8)a.bold(446,g+8,'â€º',22,28)g=g+56
end
local a7={}for u,b in ipairs(n.kin)do a7[#a7+1]=b.n..' ('..bk(b)..')'end
if q==0 then g=a.wrap(#a7>0 and c('Ğ XSP*')..table.concat(a7,', ')..'.'or c('Ğ XSP^ğCU.'),g,444,22)+4 end
local m=B.city(a.hero)if m and(m.class or 1)>=2 and q<5 and(bN()and(f.housing=='own'or(d and d.st>=2)))then
a.btn(8,ac(g,592),464,50,c('ößIÇÁì íõÙ'),function()if n.adoptDay and P()-n.adoptDay<30 then a.err=c('ö íõKKjáÿCJAtÍù.');return end
local o=ab(2)==1
D.tx(function()n.adoptDay=P();Q.push('adopt',{n=cU(o,ab(8)),f=o,m=3+ab(6)})end)
if Q.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cz={{'Së+à'},{'XKtW'},{'ÿ'},{'OïSU'}}local function dG()local f,b=a.person,n.kids[n.sel]
if not b then a.screen='family';return end
local k=n.kidAge(b)a.header(b.n..', '..k,(b.f and c('è@I')or c('è@ë'))..string.format('%02d.%02d.%d',b.d or 1,b.m or 1,b.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(b),k,b.bond>=60 and 1 or b.bond<25 and 2 or nil)
a.text(136,74,c('Ğ‘ ')..b.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,O(326*U(b.bond,0,100)/100),8)local g=a.wrapAt((k<7 and c('ÚìÁ óO*ÈTFÅOùFÈe.')or c('Ğ£Á: ')..al(cz[b.edu or 1])..'.')
..(b.craft and' '..c('Ğ¢=KwÎ*')..av.craftName(b.craft)..'.'or'')..c(' Ğ•BeAIpWSŞFÏ×Æ+æqAÑZçPT.'),136,124,330,24)+16
g=G(g,212)if b.away then
a.btn(8,g,464,62,c('øÄËÄEs30 '),function()if(b.day or-9)>P()-7 then a.err=c('ÀÄEğCt.');return end
if not a.Week.spend(30)then return end
D.tx(function()b.day=P();b.bond=U(b.bond+4,0,100)end)
a.err=c('Ğ‘ +4.')end)else
local function df(cf,cS,aU)return function()if not bN()then a.err=c('şUB+àFAÒé+G.');return end
if b.day==P()then a.err=c('øAôX~QS*ËLJ.');return end
if f.energy<cS+5 then a.err=c('øCQÔXGD.');return end
if not a.Week.spend(cf)then return end
D.tx(function()b.day=P();f.energy=f.energy-cS;aU()end)end
end
a.btn(8,g,464,62,k<10 and c('Ğ˜ Â· 1 ')or c('ÚßIBLd[æs1 '),df(60,4,function()b.bond=U(b.bond+4,0,100);f.stress=G(0,(f.stress or 0)-8);f.mood=U((f.mood or 60)+6,0,100);a.err=c('Ğ‘ +4,  -8.')end))
if k>=8 then
a.btn(8,g+70,464,62,c('Ğ£æ[qÇÍqs2 '),df(120,10,function()local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
if b.craft~=aQ then b.craft,b.lv=aQ,0 end
b.lv=ac(G(5,O(aE*0.7)),(b.lv or 0)+1);b.bond=U(b.bond+2,0,100)
a.err=av.craftName(aQ)..': '..b.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function dE()local f=a.person
if not f or f.alive then a.screen='place';return end
a.header(c('ıÃÆ+S'))local g=a.wrap(c('şFÎEBÿBäÌëôFhBAÒU]LGÛZHşyF+VDIBÅE&JiCKÅCrÆÈ^õHĞ•BÇÁVwMFÆKXFLìqjÄLOë16.'),92,444,26)+14
for q,i in ipairs(n.heirs())do
if q<=5 then
local b=n.kids[i]a.card(8,g,464,70,function()n.continueAs(i)end)a.bold(20,g+9,b.n..', '..n.kidAge(b),400,22)a.text(20,g+40,al(cz[b.edu or 1])..(b.craft and' Â· '..av.craftName(b.craft)or'')..c(' sÓDI')..b.bond,410,17)
a.bold(446,g+18,'â€º',22,28)g=g+78
end
end
a.btn(8,706,464,58,c('ø'),a.go('bio_end'))end
local function aW()n.p,n.kids,n.kin,n.want,n.due,n.gap,n.gen,n.sel,n.last,n.adoptDay,n.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function n.begin(f)aW()Q.rng=1+(a.seed*7+11)%99991
if f.noKin then return end
local bJ=av.age(f)for i,o in ipairs({true,false})do
local k=bJ+19+ab(14)if k<78 and not(f.noDad and not o)then n.kin[#n.kin+1]={n=o and c('Ğœ')or c('úù'),f=o,by=a.year-k}end
end
end
D.reg('family',{reset=aW,week_end=br,day_step=function(f)local I=a.current()if n.mon~=I then if n.mon then dU(f)end;n.mon=I end
end,extra=function()return{p=n.p,k=n.kids,o=n.kin,w=n.want,d=n.due,g=n.gap,n=n.gen,l=n.last,a=n.adoptDay,m=n.mon}end,
setExtra=function(j)aW()n.p,n.kids,n.kin,n.want,n.due=j.p,j.k or{},j.o or{},j.w or false,j.d
n.gap,n.gen,n.last,n.adoptDay,n.mon=j.g or(a.elapsed or 0)+20,j.n or 1,j.l,j.a,j.m
if not j.o and a.person and(a.elapsed or 0)>0 then n.begin(a.person)end
end,deal_cards=function(cK)local d,q=n.p,#bG()cK[#cK+1]={c('÷: ')..(d and d.n..(q>0 and c('FU^+à*')..q or'')or q>0 and c('U^+à*')..q or#n.kin>0 and c('èSP')or c('LìOWd')),a.go('family')}
end,screens={family=dD,kid=dG,heir=dE},})
end
do
local a=D.V
local O,ac,G,ap,U=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local c=a.L
local B,av,Z,ds,Q=a.World,a.Hero,a.Items,a.Store,a.Scene
if not Q then return end
local ab=Q.dice
local function al(s)return c(s[1],s[2])end
local x={gap=30,mon=nil,workDay=-1,free=300}a.Home=x
local b0={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'údè B'},16,{'rà~EI2 ìt=ÎõéÊ+õ'}},
{'furn',{'ĞœPI~@ù'},22,{' ù +20%'}},{'power',{'Ğ­oÅ['},40,{'  :  +2  '},1900},{'pipes',{'öXÆX BeY'},46,{' +2  õ,  -1  '},1885},
}x.UP=b0
local bY,cA,dn=12,6,4
x.MAX_ROOMS=bY
local cB={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'NO^pJZwEeqÇÍ'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ı'},36,{' +1  õ,  Ñ   '}},{'rent',{'ı ù'},26,{'@ù QKTõ =ÎõFEBLWV'}},
{'dorm',{'ı'},34,{'UCWê*+XéLZAJAyFVrDÇ'}},{'shop',{'Ğœ'},70,{'hAL àFZEòÒ^ÑÙ;éy]dèCQKy'},true},
{'plant',{'Ğ¦'},95,{'hAL ÆXD[FZEòÒ^ÑÙ; *YDGOC-2'},true},{'bath',{'Ğ‘'},36,{'Nf-3 TRN; ZEòÒ^ÑÙ'},true,nil,true},
{'garage',{'Ğ“'},55,{'àfjõFÇÏK[C; ZEòÒ^ÑÙ'},true,1905,true},}x.ROOMS=cB
local bv={}for u,A in ipairs(cB)do bv[A[1]]=A end
function x.roomName(b)return b=='empty'and c('Àä~WQ')or al(bv[b][2])end
function x.total(l)local q=0;for u,o in ipairs(x.rooms(l))do q=q+#o end;return q end
function x.count(l,aJ)local q=0;for u,o in ipairs(x.rooms(l))do for u,b in ipairs(o)do if b==aJ then q=q+1 end end end;return q end
function x.shape(l)local m={};for b,o in ipairs(x.rooms(l))do m[b]=#o end;return m end
local function c8(l)local A,an=l.r,l.up
for u,b in ipairs({'bath','garage'})do
if an[b]then
an[b]=nil
local q,L=0,nil
for u,o in ipairs(A)do q=q+#o end
for r,s in ipairs(A[1])do if s=='empty'then L=r end end
if not L and q<bY and#A[1]<cA then L=#A[1]+1 end
if not L then for u,d_ in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for r,s in ipairs(A[1])do if s==d_ then L=L or r end end end end
if L then A[1][L]=b end
end
end
end
function x.rooms(l,cp)if l.r then if l.up and(l.up.bath or l.up.garage)then c8(l)end;return l.r end
local bX=a.Market
cp=cp or l.tp and bX and bX.HOMES[l.tp]and bX.HOMES[l.tp][8][1]or{2,1}local aM,A={},{}for o,q in ipairs(cp)do A[o]={};for r=1,q do A[o][r]='empty';aM[#aM+1]={o,r}end end
local an=l.up or{}local function a5(aJ)for u,db in ipairs({'empty','living','kitchen','bed'})do
if db=='bed'and aJ=='rent'then return end
for u,f in ipairs(aM)do if A[f[1]][f[2]]==db then A[f[1]][f[2]]=aJ;return end end
end
end
if#aM>1 then A[#A][#A[#A]]='bed';a5('kitchen');if#aM>2 then a5('living')end else A[1][1]='bed'end
for u,b in ipairs({'work','books','nursery','lodger'})do if an[b]then a5(b=='lodger'and'rent'or b);an[b]=nil end end
if an.beds then for u,f in ipairs(aM)do A[f[1]][f[2]]='dorm'end;an.beds=nil end
if l.mode=='beds'then l.mode='rooms'end
l.r=A
if l.up and(l.up.bath or l.up.garage)then c8(l)end
return A
end
local a3={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function x.ownRooms(l)local q=0;for u,o in ipairs(x.rooms(l))do for u,b in ipairs(o)do if not a3[b]then q=q+1 end end end;return q end
function x.roomIncome(l,m)if not m or m.ghost then return 0 end
local an,T=l.up or{},{}
for u,o in ipairs(x.rooms(l))do for u,b in ipairs(o)do
if a3[b]then
local s=a3[b]if b=='shop'then s=s*(0.6+0.2*(m.class or 1))elseif b=='plant'then s=s*(an.power and 1.2 or 0.8)else s=s*(an.furn and 1.2 or 1)end
T[#T+1]=s
end
end end
table.sort(T,function(k,w)return k>w end)
local aC=0
for b,s in ipairs(T)do aC=aC+s*(b>6 and 0.7 or 1)end
if aC==0 then return 0 end
return G(1,ap((Z.weeklyRoomRent(m)or 6)*aC*(0.5+0.06*l.cond)*(1+(an.pipes and 0.12 or 0)+(an.power and 0.08 or 0)+(an.stove and 0.05 or 0))))end
local function cm(l,ao)
local f=a.person
if l.cond<4 then a.err=c('÷YMAÇÏ*ñîOC+AOC4.');return false end
if f.cash<ao then a.err=c('øCQÔ')..a.dollars(ao-f.cash)..'.';return false end
return true
end
function x.setRoom(l,o,r,aJ)local Y,z=x.rooms(l)[o],bv[aJ]if not Y or not Y[r]or not z or Y[r]==aJ then return false end
if z[7]and not a.Market.hasYard(l)then a.err=c('ö eCÑÃjLDGS*Ìh [^+.');return false end
if z[6]and a.year<z[6]then a.err=c('Ğ­ZçÿÁ jíMHÀXSCE')..z[6]..c(' .');return false end
if z[5]and o>1 then a.err=c('Ğ­ÃÏ×ZE&ò[]ÑÙ.');return false end
if a3[aJ]and not a3[Y[r]]and not l.tenant and l==x.here()and x.ownRooms(l)<=1 then a.err=c('Ğ­ÃLu~WQFCÁCf.');return false end
if not cm(l,z[3])then return false end
return D.tx(function()
local f=a.person
f.cash=f.cash-z[3];Y[r]=aJ
f.mood=U((f.mood or 60)+3,0,100)return true
end)end
function x.allLet(l,aJ)local q=0
for u,o in ipairs(x.rooms(l))do for u,b in ipairs(o)do if not a3[b]then q=q+1 end end end
local ao=q*bv[aJ][3]return q,ao,function()
if not cm(l,ao)then return false end
return D.tx(function()a.person.cash=a.person.cash-ao
for u,o in ipairs(l.r)do for r,b in ipairs(o)do if not a3[b]then o[r]=aJ end end end
return true
end)end
end
function x.canAdd(l,o)local A=x.rooms(l)if not a.Market.hasYard(l)or x.total(l)>=bY then return false end
if o==#A+1 then return o<=dn end
return A[o]~=nil and#A[o]<(o==1 and cA or#A[o-1])end
function x.addCost(e,o)return G(16,ap((Z.homePrice(B.Cities()[e])or 300)*(o>1 and 0.19 or 0.22)))end
function x.addRoom(l,e,o)local ao=x.addCost(e,o)
if not x.canAdd(l,o)or not cm(l,ao)then return false end
return D.tx(function()a.person.cash=a.person.cash-ao
local A=x.rooms(l)A[o]=A[o]or{}A[o][#A[o]+1]='empty'l.f=(l.f or 1)+0.18
l.upkeep=(l.upkeep or 4)+1
a.log(c('ş'),(o>1 and c('øe~WQAYïFôç')or c('ÀoDGìdZeFWYK'))..x.total(l)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function x.upName(y,e)if y[1]=='stove'then return a.modernTown(e)and c('Ğ‘QÇBZO')or c('ø ')end
if y[1]=='garden'and a.modernTown(e)then return c('÷  ù')end
if y[1]=='power'and a.year>=1945 then return c('øe~ÆXT')end
return al(y[2])end
function x.target()local e=B.S(a.hero)if not e then return nil end
for u,l in ipairs(Z.props(e))do if l==a.estate then return l,e end end
return x.here()
end
function x.here()local f,e=a.person,B.S(a.hero)local l=e and Z.ownedHome[e]if l and not l.tenant and f.housing=='own'then return l,e end
end
function x.has(l,b)return l~=nil and x.count(l,b)>0 end
local function ar(l,b)return l and(l.up and l.up[b]or bv[b]and x.count(l,b)>0)end
local function dc(f)local aQ,aE=4,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
return aQ,aE
end
function x.buildKey(b)for i,y in ipairs(b0)do if y[1]==b then return x.build(i)end end end
function x.build(i)local y,f=b0[i],a.person
local l,e=x.target()
if not l or ar(l,y[1])then return false end
if y[5]and a.year<y[5]then a.err=c('Ğ­ZçÿÁ jíMHÀXSCE')..y[5]..c(' .');return false end
if l.cond<4 then a.err=c('÷YMAÇÏ*ñîOC+AOC4.');return false end
if f.cash<y[3]then a.err=c('øCQÔ')..a.dollars(y[3]-f.cash);return false end
return D.tx(function()f.cash=f.cash-y[3]l.up=l.up or{};l.up[y[1]]=1
f.mood=U((f.mood or 60)+8,0,100)a.log(c('ş'),x.upName(y,e)..c('*dZ[.'))
return true
end)end
function x.evening()local f=a.person
local l=x.here()if not ar(l,'work')then return false end
if x.workDay==a.elapsed then a.err=c('øAôXRNäw[Xh jU*i.');return false end
if f.energy<20 then a.err=c('øCQÔXGD.');return false end
if not a.Week.spend(180)then return false end
return D.tx(function()local r,aE=dc(f)local c2=2+O(aE/12)+ab(2)x.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+c2
av.gainCraft(f,r,1)a.err=av.craftName(r)..': +$'..c2..c(',  +1')
return true
end)end
Q.ext.cond=function(u,s)local l=x.here();if l then l.cond=U(l.cond+s,1,10);return c('ş ')..(s>0 and'+'or'')..s..'.'end end
Q.add({leak={t={'ı'},x={'øõ rLZìMAòe~THı q ğCQÔ&TDõõFuEBeqõõ zå.'},
o={{{'øßIGPÿìs$14'},{cash=-14,cond=1},{'úÛYÁéİC=EBåJ×ÖÁ d.'}},{{'Ğ› '},function(f,k)local ay=ab(100)<=45+(f.crafts[4]or 0);return Q.fx(f,ay and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},k)..(ay and c(' ÷! À.')or c(' öfD@ÄIDÇFó]LÄ.'))end},{{'ÀXäæÿÁ X×uG'},{cond=-1,stress=4},{'øõ eAJÔ&ÁJHĞœPX~XVÖJY.'}}}},
mice={t={'Ğœ'},x={'ıZ-ÃÆİ wrzL^Bä@ pÄq Á ZóHÀEVá]ADV^VFTwBiáõ.'},
o={{{'ØÅBWÙ'},{mood=8,stress=-4,cash=-2},{'ıKLiP &F&erBÁ QHøEBÓ.'}},{{'ØæÿP'},{energy=-12,craft={4,1}},{'şßYùËÿPHşeùQõRfä@B eO.'}}}},
wall={t={'Ğ§ÃAÖ'},x={'úBZÓFAL OBUfLW[^ÕVDFUê^oVwBpWÈhY~O.'},
o={{{'ö '},function(f,k)local A=ab(3);return Q.fx(f,A==1 and{cash=18,mood=8}or A==2 and{mood=10}or{cond=-1},k)..(A==1 and c(' Ğ¢]îAìrÏU.')or A==2 and c(' Ğ¢]M yÉ^yQHúÛ+MŞ.')or c(' Ğ¢]AzHĞ¢òI&tWQ.'))end},{{'÷JOIoVwBpS'},{mood=8,stress=-5},{'Ğ ÄVwLÍ@BtJåHøAÁ]ÑZKC+FZErÑ„Êd.'}}}},
lodger={t={'Ğ–ù'},x={'ö @ù FQK[Ç~Bz ÆKÖ XV*Ï×BLäætWQCOV?'},more={{'Ğ˜DzhKğCîK&ÓùFL +Á.'},{'Ğ˜JÔFEçÈeFûLü.'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢òIÆCäYÓeõëLRBYHøWZİCrÙW.'}},{{'ĞœVF×A$6'},{cash=6,mood=4},{'úÛpQ@ JqBJ Z-ÃGOV.'}},{{'ø'},{mood=-4},{'ÀO×ÜÓHĞ–@ù EóJ]DKMùBEDy.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯È~Ç@AiJëACX:RUBK&FñuBíVŞKÁABiKrY+.'},
o={{{'ãËñu'},{trust=8,fame=4,mood=8},{'ĞœÍùRrdÿMBeBCÈTBtJÉ G.'}},{{'úÜB&İV'},{cash=11,energy=-14},{'ı@BÁHşCNÒFû~ÅVDü.'}},{{'öæeh'},{rations=4,energy=-10},{'şeùËVHıİwEßYùQ.'}}}},
guests={t={'À'},x={'÷  L TwRrpPÄIhFtïIDáKáÿH÷X~G*MO^èDhOFÖUQPIBÕA ÖÿÅALÏÿ.'},
o={{{'şËÖÿÅq$25'},{cash=-25,fame=14,mood=8},{'ö íõCL@ÄIVÒCXÊHĞ˜RAÑ„@FrW.'}},{{'şËÖUQPõ $30'},function(f,k)if f.cash<30 then a.err=c('ø $30.');return false end;local ay=ab(5)<=2;return Q.fx(f,{cash=ay and 45 or-30,mood=4},k)..(ay and c(' Ğœì~DBTZBLÊ! öA+~ğCÍ.')or c(' ĞJKUPHĞ­Ã JK~DBTZê.'))end},{{'øWçjíOQ'},{fame=-4,stress=-2},{'Ğ—Aïõ +çL@FÃ ORVQ.'}}}},
})local function br(f,am)for u,R in ipairs(Z.allProps())do
local e,l=R[1],R[2]local m=B.Cities()[e]if not l.tenant and l.cond>=3 then
local q=x.roomIncome(l,m)if q>0 then
f.cash=f.cash+q;l.wear=(l.wear or 0)+1
if am then am.earned=am.earned+q end
end
end
if ar(l,'garden')and a.current()>=5 and a.current()<=10 and e==B.S(a.hero)then
local ba=ds.swapActiveTown(e)if(ba.locker[1]or 0)<12 then ba.locker[1]=(ba.locker[1]or 0)+2;ba.dirty=true end
end
end
local l=x.here()if l then
local c9=x.count(l,'books')
if c9>0 then local r,aE=dc(f);if aE>0 then av.gainCraft(f,r,ac(2,c9))end end
if ar(l,'gym')then av.heal(f,1)end
if ar(l,'office')then av.gainCraft(f,16,1)end
if ar(l,'stove')and(a.current()>=11 or a.current()<=3)then av.heal(f,1)end
if ar(l,'pipes')then av.heal(f,2)end
if ar(l,'nursery')and a.Family then for u,b in ipairs(a.Family.atHome())do b.bond=ac(100,b.bond+1)end end
end
if(a.elapsed or 0)<x.gap then return end
local ae={}if l then
ae={'mice','wall'}if l.cond<=7 then ae[#ae+1]='leak';ae[#ae+1]='leak'end
if ar(l,'rent')then ae[#ae+1]='lodger'end
if ar(l,'garden')and(a.current()==9 or a.current()==8)then ae[#ae+1]='orchard';ae[#ae+1]='orchard'end
end
if f.cash>=600 and B.S(a.hero)then ae[#ae+1]='guests'end
if#ae>0 and ab(3)==1 then
local b=ae[ab(#ae)]
if b~=x.last and Q.push(b,{})then x.last=b;x.gap=(a.elapsed or 0)+35+ab(30)end
end
end
function x.monthTax(f)local b7=-1
b7=b7+#Z.allProps()return G(0,ap((f.cash-x.free)*0.015))+G(0,b7)*4
end
local function bm(f,am)
local l=x.here()if l then
if ar(l,'stove')and(a.current()>=11 or a.current()<=3)then f.energy=ac(100,f.energy+5)end
if ar(l,'bed')then f.energy=ac(100,f.energy+4)end
if ar(l,'kitchen')then f.satiety=ac(100,f.satiety+5)end
if ar(l,'living')then f.mood=ac(100,(f.mood or 60)+2)end
if ar(l,'gym')then f.stress=G(0,(f.stress or 0)-1)end
if ar(l,'plant')then f.mood=G(0,(f.mood or 60)-2)end
if ar(l,'power')then f.mood=ac(100,(f.mood or 60)+2)end
if ar(l,'pipes')then f.stress=G(0,(f.stress or 0)-1)end
if ar(l,'bath')then f.stress=G(0,(f.stress or 0)-3)end
end
local I=a.current()if x.mon~=I then
if x.mon then
local bc=ac(f.cash,x.monthTax(f))if bc>0 then f.cash=f.cash-bc;if am then am.tax=(am.tax or 0)+bc end end
end
x.mon=I
end
end
local function dF()local l,e=x.target()if not l then a.screen=B.S(a.hero)and'housing'or'map';return end
a.House.screen(l,e)end
local function aW()x.gap,x.mon,x.workDay,x.last=30,nil,-1,nil end
D.reg('home',{reset=aW,day_step=bm,week_end=br,extra=function()local an={}for e,l in pairs(Z.ownedHome)do if l.up then an[e]=l.up end end
return{u=an,g=x.gap,m=x.mon,w=x.workDay,l=x.last}end,setExtra=function(j)aW()for e,an in pairs(j.u or{})do if Z.ownedHome[e]then Z.ownedHome[e].up=an end end
x.gap,x.mon,x.workDay,x.last=j.g or(a.elapsed or 0)+30,j.m,j.w or-1,j.l
end,screens={home_up=dF},})
end
do
local a=D.V
local O,ac,G,ap,U=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local c,aL=a.L,a.roll
local B,ad,aR,av,Z=a.World,a.Civic,a.Know,a.Hero,a.Items
local function al(s)return c(s[1],s[2])end
local bt,cC=6,6
local aw=bt*cC
local p={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=p
local aZ={}local function P()return a.elapsed or 0 end
local function bd()aZ={};a.dirty=true end
p.touch=bd
local bs={[1]={'Ğ¨'},[2]={'öĞ£Ğ—'},[3]={'Ğ‘ù'},[4]={'Àù'},[5]={'Ğ'},[6]={'ö'},
[7]={'ş'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'Ğ—'},[14]={'ĞÑ'},[15]={'÷ù'},[16]={'ö'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ı'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àõ'},hall={'Ğ '},bank={'Ğ‘'},flat={'ı'},bc={'úÑ„'},sq={'÷'},club={'ı'},park={'À'},church={'÷'},
}local bZ={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'WAtdè'}},{3,{'Ğ‘ù'},-8,7,{'ù +1'}},{4,{'Ğ£áîwLÓù'},-6,4,{' +1'}},
{11,{'ÚY~áD'},-5,5,{' +1'}},{'social',{'÷ùMVC@Á'},-6,0,{'uÉCJFQCU'}},{'homes',{'Ğ–@C+à'},24,5,{' +$24  õ'}},
{21,{'Ğ '},18,4,{' +$18  õ'}},{16,{'ö'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},
{15,{'Ğ­ù'},-8,5,{'ÔBäê'},1885},{22,{'Ğ '},-5,6,{'ù +1'}},{23,{'Àõ'},-4,5,{'piAEÊ'}},{10,{'À'},-3,3,{'LAtdè'}},
{12,{'Ğœ'},-4,4,{'ÅIåAXS'}},{2,{'Ğ£OïSU'},-10,8,{'[Rédè'}},{'flat',{'ĞœVdeÉ^+'},30,6,{' +$30  õ'}},
{'bc',{'Ğ‘-ù'},40,2,{' +$40  õ,   '},1925},{13,{'Ğ—'},34,1,{' +$34  õ,  '}},{'sq',{'÷'},-2,3,{'TBB[G'}},
{9,{'À'},-1,2,{'dBğC'}},}p.MUN=bZ
local a2={}for u,I in ipairs(bZ)do a2[tostring(I[1])]=I end
p.MKEY=a2
local bu={free={'À'},wood={'Ğ ÿ'},field={'ú'},ruin={'Ğ '},bld={'Ğ—'},house={'Ğ– '}}
function p.districts(m)return m.ghost and 1 or U(m.class or 1,1,4)end
p.LAND=bu
local function a0(e)local A=p.own[e];if not A then A={};p.own[e]=A end;return A end
local function cg(i)local M,aq={},i-1
local aY,r,A=O(aq/aw)*aw,aq%aw%bt,O(aq%aw/bt)
for cR=-1,1 do for a4=-1,1 do
local k,w=r+a4,A+cR
if(a4~=0 or cR~=0)and k>=0 and k<bt and w>=0 and w<cC then M[#M+1]=aY+w*bt+k+1 end
end end
return M
end
function p.plan(e)local r=aZ[e]local bD=a.Past and O(a.Past.ruinLevel(e)/10)*10 or 0
if r and r.y==a.year and r.z==bD then return r end
local m=B.Cities()[e]local q=p.districts(m)*aw
r={y=a.year,n=q,z=bD,shown={},at={}}aZ[e]=r
local W=a0(e)local ca=a.Works and a.Works.gone[e]or{}local function bp(h,a5,aI)local a8=a5 and aw or q
local t=aL(e*131+aI,811,a8)
for V=0,a8-1 do
local i=(t+V*7-1)%a8+1
if a8%7==0 then i=(t+V-1)%a8+1 end
if not r[i]and not W[i]then r[i]=h;if h.k then r.at[h.k..':'..h.u]=i end;return i end
end
end
if not m.ghost then
bp({t='hall'},true,1);if not ca['church:1']then bp({t='church'},true,2)end
if m.class>=2 then bp({t='bank'},true,3);if not ca['park:1']then bp({t='park'},true,4)end;bp({t='club'},true,5)end
end
local bK=O(q*(m.class==1 and 0.42 or 0.5))local cl=0
local bO={}for b=1,23 do local J=m.services and m.services[b]or m.business and m.business[b];if J then bO[b]=J.open-(a.Works and not ad.private(b)and select(2,a.Works.gains(e,b))or 0)end end
for y=1,24 do
for b=1,23 do
local J=m.services and m.services[b]or m.business and m.business[b]local a8=b==19 and 24 or b==20 and 12 or 5
if J and not J.built and y<=J.count and y<=a8 and(y==1 or cl<bK)then
local aK=false
local ba=ca[b..':'..y]local c1=not ba and bO[b]>0
if c1 then bO[b]=bO[b]-1 end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==e and o.acqK==b and o.acqU==y then aK=true end end
if not aK and(y==1 and b<=12 or aL(e*17+b*100+y,816,100)>bD*0.7)then
r.shown[b]=(r.shown[b]or 0)+1
if ba~='x'then bp({t='obj',k=b,u=y,open=c1},y==1 and b~=13,b*100+y)end
cl=cl+1
end
end
end
end
local d0=m.d and m.d.poor and m.d.pop and m.d.poor/G(1,m.d.pop)or 0.3
local an={};for z=1,q/aw do an[z]=a.Ward and a.Ward.shift(e,z)or 0 end
for i=1,q do
if not r[i]then
local d=aL(e*977+i,812,100)local l=m.class==1 and 46 or 62
if m.ghost then r[i]={t=d<50 and'ruin'or'wood'}
elseif bD>0 and aL(e*29+i,817,100)<=bD*0.8 then r[i]={t='ruin'}elseif d<=l then r[i]={t='house',c=U(10-aL(e*13+i,813,6)-ap(d0*4)+aL(e+i*3,814,3)+an[O((i-1)/aw)+1],1,10)}elseif d<=l+12 then r[i]={t='wood'}elseif d<=l+24 then r[i]={t='free'}
elseif d<=l+34 then r[i]={t='field'}else r[i]={t='ruin'}end
end
end
for i,h in pairs(W)do if i<=q then r[i]=h.k=='alt'and{t=h.tt,c=h.cc}or{t='own',o=h}end end
return r
end
local function d5(e,o)if(o.acqK or 0)<=0 then return nil end
local W,b,L=a0(e),o.acqK,nil
for i,h in pairs(W)do if h.f==o.id then if h.k~='firm'then return nil end;L=i end end
local d9=L and W[L]if L then W[L]=nil end
o.acqK=0;aZ[e]=nil
local X=p.plan(e)o.acqK=b;if L then W[L]=d9 end
aZ[e]=nil
for i=1,X.n do local h=X[i];if h.t=='obj'and h.k==b and h.u==o.acqU then return i,L end end
end
function p.settle(e)local W,cG=a0(e),{}local m=B.Cities()[e]if not m or m.ghost then return end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==e and not o.at and(o.acqK or 0)>0 then
o.at=true
local i,ai=d5(e,o)if i and i~=ai then if ai then W[ai]=nil end;W[i]={k='firm',f=o.id};bd()end
end
end
local X=p.plan(e)local by=false
local function bT(T,h)for u,a1 in ipairs({'free','field','wood','ruin','house'})do
for u,i in ipairs(T)do
if X[i]and X[i].t==a1 and not W[i]then W[i]=h;by=true;X[i]={t='own',o=h};return i end
end
end
end
local aM
local function b1()if not aM then aM={};local t=aL(e,815,X.n);for V=0,X.n-1 do aM[V+1]=(t+V*5-1)%X.n+1 end end
return aM
end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==e then
cG[o.id]=true
local L,bF=nil,0
for i,h in pairs(W)do if h.f==o.id then if h.k=='firm'then L=i elseif h.k=='shop'and not h.w then bF=bF+1 end end end
local d=not L and a.Block.want;if d and d[1]==e and W[d[2]]and W[d[2]].k=='lot'and not W[d[2]].b then L=d[2];W[L]={k='firm',f=o.id};a.Block.want=nil;by=true end
if not L then L=bT(b1(),{k='firm',f=o.id})end
if L and not a.Biz.retail(o)and not o.illegal then
while bF<(o.ext or o.level or 1)-(o.ext and 0 or 1)do
local T=cg(L)for i,h in pairs(W)do if h.f==o.id and h.k=='shop'then for u,V in ipairs(cg(i))do T[#T+1]=V end end end
if not(bT(T,{k='shop',f=o.id})or bT(b1(),{k='shop',f=o.id}))then break end
bF=bF+1
end
end
end
end
local a_,a1=0,#Z.props(e)for i,h in pairs(W)do
if h.f and not cG[h.f]then W[i]=nil;by=true
elseif h.k=='home'and not h.w then
if a_<a1 then a_=a_+1 else W[i]=nil;by=true end
end
end
while a_<a1 and bT(b1(),{k='home'})do a_=a_+1 end
if by then bd()end
end
function p.rank(e,b,y)local q=y
for aI,s in pairs(a.Works and a.Works.gone[e]or{})do local k,w=aI:match('^(%d+):(%d+)$');if s and tonumber(k)==b and tonumber(w)<y then q=q-1 end end
return q
end
function p.grade(e,b,y)local m=B.Cities()[e]
local bq=a.Works and a.Works.gone[e]and a.Works.gone[e][b..':'..y]if bq then return G(1,7-aL(e*7+b*31+y,821,3)-O((P()-(tonumber(bq)or 0))/130)),a.year end
local W=y
if not ad.private(b)then y=p.rank(e,b,y)end
local u,J,aS=ad.condition(m,b,y)
J=J or 5
if not aS and not ad.private(b)and not m.ghost then
J=J-aL(e*7+b*31+y,821,4)+1
if a.Mayor then for u,cZ in ipairs(a.Mayor.LINES)do for u,d in ipairs(cZ[4]or{})do if d==b then J=J-O(G(0,100-a.Mayor.level(e,cZ[1]))/40)end end end end
local i=a.Ward and p.plan(e).at[b..':'..W]
if i then J=J+ap(a.Ward.shift(e,a.Ward.of(i))*0.7)end
J=U(J,1,10)end
local bm=p.fix[e]and p.fix[e][b..':'..y]if bm and not aS then J=ac(10,J+G(0,4-O((P()-bm)/180)))end
return J,aS
end
local function cv(J)return J>=9 and c('')or J>=7 and c('')or J>=5 and c('')or J>=3 and c('')or c('')
end
p.word=cv
local function a9(e)return a.Politics and a.Politics.mayorCid==e end
function p.fixCost(e,b,J)return 8+ap((10-J)*a.Works.wage(e)*((b==2 or b==3 or b>=14)and 0.8 or 0.5))end
function p.repair(e,b,y)local bi=a.Politics
local J,aS=p.grade(e,b,y)
if not a9(e)or aS or J>=9 then return false,c('Ğ ÏKjÌh.')end
local bl=p.fixCost(e,b,J)local u,be=bi.ensureCityGov(e)if be<bl then return false,c('ö  ')..a.dollars(be)..'.'end
return D.tx(function()bi.treasury[e]=be-bl
p.fix[e]=p.fix[e]or{};p.fix[e][b..':'..y]=P()bi.changeApproval(e,2)ad.refresh();bd()a.log(c('ĞœÑ'),ad.placeName(b)..c('*ÇÏKÎF-$')..bl..c(' .'))
return true
end)end
function p.revenue(e)local q=0
for u,h in pairs(p.own[e]or{})do if h.k=='m'and not h.w then q=q+a2[h.s][3]end end
return q
end
function p.store(o)for u,h in pairs(p.own[o.cid]or{})do if h.k=='store'and h.f==o.id and not h.w then return true end end
return false
end
local function cw(e)return Z.homePrice(B.Cities()[e])or 400 end
function p.landPrice(e,i)local h=p.plan(e)[i]local t=({free=0.045,field=0.06,wood=0.05,ruin=0.035})[h.t]or h.t=='house'and 0.16+0.04*(h.c or 5)return t and G(8,ap(cw(e)*t*a.Ward.land(e,i)))
end
local bM
function p.firmNear(e,i)local W=p.own[e]or{}for u,V in ipairs(cg(i))do
local h=W[V]if h and h.f and(h.k=='firm'or h.k=='shop'or h.k=='store')then
for q,o in ipairs(a.Biz.firms)do if o.id==h.f and not a.Biz.retail(o)and not o.illegal and o.cond>0 then return o,q end end
end
end
end
bM=p.firmNear
function p.buyLand(e,i)local f,h=a.person,p.plan(e)[i]local ao=p.landPrice(e,i)if not ao then return false,c('Ğ­ZKáîwjÆÕÁŞ.')end
if f.cash<ao then return false,c('øCQÔ')..a.dollars(ao-f.cash)..'.'end
return D.tx(function()f.cash=f.cash-ao
a0(e)[i]={k='lot',b=h.t~='free'and h.t or nil,c=ao}bd()a.log(c('Ğ—'),c('ıh áîéH')..B.title(B.Cities()[e])..', '..a.dollars(ao)..'.')return true
end)
end
local function b9(bA,aV)return a.Works.start(bA,aV or a.Works.offers(bA)[2])end
function p.clearLand(e,i,aV)local h=a0(e)[i]if not h or h.w or h.k=='lot'and not h.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[h.k]then return false end
return b9(a.Works.plan(e,i,'raze',nil,'me'),aV)
end
function p.buildCost(e,az,o)if az=='shop'then return a.Biz.upgradeCost(o)elseif az=='store'then return 220
elseif az:sub(1,2)=='g:'then return a.Block.price(e,az)elseif az=='home'then return ap(cw(e)*0.75)else return ap(cw(e)*0.95)end
end
function p.shopsPlanned(o)local q=0
for u,h in pairs(p.own[o.cid]or{})do if h.k=='shop'and h.f==o.id and h.w then q=q+1 end end
return q
end
function p.canBuild(e,i,az)local h=a0(e)[i]if not h or h.k~='lot'then return false end
if h.b then return false,c('÷YMAJDSCáî.')end
local o=(az=='shop'or az=='store')and bM(e,i)if(az=='shop'or az=='store')and not o then return false,c('Ğ +]=KeçpX.')end
if az=='shop'and a.Plant.total(o)+p.shopsPlanned(o)+(o.b and 1 or 0)>=a.Plant.limit(o)then return false,c('Ğ‘yCLÿO^pX jLU.')end
return true
end
function p.build(e,i,az,aV)local ay,I=p.canBuild(e,i,az)if not ay then return false,I end
return b9(a.Works.plan(e,i,'build',az,'me'),aV)end
function p.sellLot(e,i)local h=a0(e)[i]if not h or h.w or(h.k~='lot'and h.k~='rent'and h.k~='block')then return false end
return D.tx(function()local cW=O((h.c or 20)*0.75)a.person.cash=a.person.cash+cW
a0(e)[i]=(h.k=='rent'or h.k=='block')and nil or(not h.b and{k='clear'}or nil)bd()a.err=c('ÀGÕ×A')..a.dollars(cW)..'.'return true
end)end
function p.canCity(e,i)
local h=p.plan(e)[i]if not a9(e)or not(bu[h.t]or h.t=='own'and h.o.k=='clear')then return false end
if h.t=='house'and(h.c or 5)>2 then return false,c('Ğ—ÍIÇê^+H÷YMAçYE=D.')end
return true
end
function p.cityBuild(e,i,aI,aV)local ay,I=p.canCity(e,i)if not ay or not a2[aI]then return false,I end
return b9(a.Works.plan(e,i,'build',aI,'city'),aV)end
function p.site(e)p.settle(e)local X=p.plan(e)for u,a1 in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,X.n do
local h=X[i]if h.t==a1 and(a1~='house'or(h.c or 5)<=2)or a1=='clear'and h.t=='own'and h.o.k=='clear'then return i end
end
end
end
function p.autoBuild(e,aI,aV)local i=p.site(e)if not i then return false,c('÷[XV^BtdèCjDM.')end
return p.cityBuild(e,i,aI,aV)end
function p.menu(e,g,ck,L)local T={}for u,I in ipairs(bZ)do if not I[6]or a.year>=I[6]then T[#T+1]=I end end
local k,w=a.pager(L,#T,ck)return T,k,w
end
function p.ownName(h)if h.k=='m'then return h.mn and a.Alive.monument(h.mn)or al(a2[h.s][2])end
if h.k=='block'or h.k:sub(1,2)=='g:'then return a.Block.name(h)end
local aD={firm={'ö '},shop={'ö ù'},store={'÷ '},home={'ö '},rent={'şXÉ^+'},lot={'ö '},clear={'À'},raze={'÷'}}
return al(aD[h.k]or aD.clear)end
local function br(f,am)local bj={}for e,W in pairs(p.own)do
local m=B.Cities()[e]for i,h in pairs(W)do
if h.w then
if a.Works.tick(e,h,am)then
h.w,h.mw,h.ct,h.cw,h.st=nil,nil,nil,nil,nil;aZ={}local aa=p.ownName(h)
if h.k=='raze'then bj[#bj+1]=function()a.Works.cleared(e,i,h)end
elseif h.k=='shop'then
for u,o in ipairs(a.Biz.firms)do
if o.id==h.f then
local d1=a.Biz.nextWorkshopProduct(o)a.Plant.rooms(o);o.ext=(o.ext or 0)+1;a.Plant.grow(o);o.cond=ac(10,(o.cond or 8)+1)
aa=c('ù â„–')..o.level..(o.level<=3 and' ('..d1..')'or'')..c('HøğfJ')o.lastEvent=c('ú ')..aa..'.'end
end
elseif h.k:sub(1,2)=='g:'then a.Block.made(h)elseif h.k=='home'then
local c4=ad.monthlyRoomRent(m)or 40
Z.addProp(e,{cond=10,upkeep=G(4,ap(c4*0.18)),tenant=false,rentRate=c4,tp=4,f=1})elseif h.k=='m'then
if h.mv then bj[#bj+1]=function()a.Works.moved(e,h)end
elseif h.s=='social'then local k,w=a.Works.social(e,i);a.Politics.changeApproval(e,k-w);aa=aa..c('. Ğ‘ +')..k..c('%FñîßPÉC-')..w..'%'
elseif not h.ci then a.Politics.changeApproval(e,a2[h.s][4])end
local t=tonumber(h.s)if t==1 and m.services and not m.services[1]then aa=aa..c('HúGUërV[çX')end
ad.refresh()end
if not h.ci or e==B.S(a.hero)then a.log(c('÷'),c('Ğ“: ')..aa..'.')end
if am and not h.ci and not am.stopReason then am.stopReason=c('÷GìpWóY*')..aa..'.'end
end
elseif h.k=='rent'and not h.g and m and not m.ghost then
local q=ap((Z.weeklyRoomRent(m)or 6)*1.5)f.cash=f.cash+q
if am then am.earned=(am.earned or 0)+q end
end
end
end
for u,aU in ipairs(bj)do aU()end
if#bj>0 then bd();ad.refresh()end
end
p.week=br
local function dR(e,X,z)local aX,c6=a.TownArt,{}local cF,dx={},nil
if e==B.S(a.hero)and a.Owner then cF,dx=a.Owner.notice(e)end
for q=1,aw do
local h=X[(z-1)*aw+q]if h.t=='own'then
local d=h.o
local t=tonumber(d.s)or d.s
local bK=d.w and(d.k=='raze'and c(' ')or c('DGì'))..d.w or d.k=='m'and al(bs[t]or{'ş'})or({lot=c(''),firm=c(''),shop=c('ù'),store=c(''),rent=c(''),block=c('Á'),home=c(' ')})[d.k]
if bK then aX.label(q,bK,d.k~='m'and d.k~='clear')end
else
local b=h.t=='obj'and h.k or h.t
if cF[(z-1)*aw+q]then aX.label(q,c(''),true)elseif aX.named(h,not c6[b])then c6[b]=true;aX.label(q,al(bs[b]))end
end
end
end
local function b5(e,i,af)
local m,h=B.Cities()[e],p.plan(e)[i]local f,bB=a.person,a9(e)local ah={}local function F(cc,aU)if#ah<4 then ah[#ah+1]={cc,aU}end end
local function bf(aU)return function()local ay,I=aU();if I or not ay then a.err=a.err or not ay and(I or c('÷ .'))or nil end end end
local function bC(cf,b3,dN)return function()if f.cash<b3 then a.err=c('ø ')..a.dollars(b3)..'.';return end
if not a.Week.spend(cf)then return end
D.tx(function()f.cash=f.cash-b3;a.err=dN()end)end
end
local function bx(q,I)f.stress=G(0,(f.stress or 0)-q);f.mood=ac(100,(f.mood or 60)+I)end
local function cM()if bB then F(c('ÚDGæKdGÕ'),function()p.mode='city';a.page=1 end)end
end
local function bQ()if bB then F(c('Ğ  '),a.go('orders'))end end
local function bE(d)F(d.town and c('ı ÑqELå')or c('ı '),function()a.Owner.go(e,i)end)end
local function bH(k,aI)return function()a.Works.tender(a.Works.plan(e,i,k,aI,'me'))end end
local function bw(k,aI)return' Â· '..c(' ')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,k,aI,'me')))end
if h.t=='obj'then
local J,aS=p.grade(e,h.k,h.u)
local aa=h.k==19 and select(2,ad.shopProfile(m,h.u))or h.k>=15 and h.k<=18 and ad.utility(m,h.k)or h.k==13 and(ad.placeName(13):gsub('Ñ‹$','')..': '..(m.items[h.u]and B.product(m,h.u)or''))or ad.placeName(h.k)local at=c('ÚDGhEt')..ad.yearBuilt(m,h.k,h.u)..c('FñîOC')..cv(J)..', '..J..'/10. '
if not h.open then at=at..c('Ğ—.')else
local dQ=m.services and m.services[h.k]or m.business and m.business[h.k]local q=ad.staff(dQ,ad.private(h.k)and h.u or p.rank(e,h.k,h.u))if(q or 0)>0 then at=at..c('Ğ õ ')..q..c(' . ')end
if ad.private(h.k)then local t,bc=ad.company(m,h.k,h.u);at=at..c('ú ')..a.dollars(ap(t))..c('éXFM ')..a.dollars(ap(bc))..'.'end
end
if af and h.open then
local b=h.k
if b==1 or b==2 then F(c('Ğ£'),function()a.open('edu_law',1)end)
elseif b==3 or b==22 then F(c('ı '),a.go('clinic'))elseif b==5 or b==6 or b==14 then F(c('Ğ‘'),function()a.open('transit',1)end)elseif b==19 or b==21 then F(c('ö'),a.go('shop'))elseif b==13 then F(c('ãiAÍ'),function()a.open('jobs',1)end)
elseif b==20 then F(c('ö'),function()a.open('jobs',2)end)elseif b==9 then F(c('úiUIs30 '),bC(30,0,function()bx(5,5);return c('ÚîÓFÆBÙÓåHøNf-5.')end))
elseif b==12 then F(c('ØBs1 F$1'),bC(60,1,function()bx(8,8);if f.museumDay~=P()then f.museumDay=P();av.gainCraft(f,13,1)end;return c('Ğ¢ . ø -8,  +1.')end))end
end
local d=a.Owner.of(e,i)if d then at=at..(d.town and c(' Ğ—ÕOCdGÕFd[ærÑG.')or c(' Ğ¥: ')..d.name..(a.Owner.sells(d)and c('FÆÕÁ.')or'.'));if af then bE(d)end end
if a.Works.can(e,i)then bQ()end
return aa,at,ah
elseif h.t=='own'then
local d=h.o
local aa=p.ownName(d)if d.w then
local aK=d.py~='c'if d.st then
if aK or bB then F(c('ø '),function()a.Works.tender(a.Works.plan(e,i,'go',nil,aK and'me'or'city'))end)end
return aa,c('ÀXwÄÜ reñFJiAîS.'),ah
end
if d.cw then
F(c('úJæÿÁ XVd'),bf(function()return a.Works.crew(e,i,1)end))if d.cw.n>0 then F(c('öNÌIXVçtù'),bf(function()return a.Works.crew(e,i,-1)end))end
return aa,c('ãiõK[FP*')..d.cw.n..(d.cw.n>0 and c('HúDMI=Î*')..d.w or c('HãiAîS'))..'.',ah
end
return aa,(d.ct and d.ct.n..c(', õ ')..d.ct.p..'. 'or'')..c('úDMI=Î*')..d.w..'.'..(d.ct and d.ct.r>0 and c(' Ğ•ÿÁ pQæ')..a.dollars(d.ct.r)..'.'or'')..(d.ct and d.ct.w and c(' ãiAîS*=K=.')or'')..(d.mv and c(' ÚZ]=KäGCÕO.')or''),ah
end
if d.k=='m'then
if d.s=='bc'and af then F(c('Ğ‘'),function()a.open('stock',1)end);F(c('ö'),function()a.open('jobs',2)end)end
if(d.s=='park'or d.s=='sq')and af then F(c('ÚßIs1 '),bC(60,0,function()bx(10,6);return c('Ğ§rÜ êHøNf-10.')end))end
bQ();local E=a.Owner.of(e,i);if af and E then bE(E)end
return aa,(d.mn and c('Ğ‘GpFùUfBdI&dÈ.')or c('ÚDGhEdG+*')..al(a2[d.s][5])..'.'),ah
elseif d.k=='firm'or d.k=='shop'or d.k=='store'then
local o,q
for V,R in ipairs(a.Biz.firms)do if R.id==d.f then o,q=R,V end end
if not o then return aa,'',ah end
F(c('Ğ£JßIÎ'),function()a.Biz.selIdx=q;a.open('business',1)end)if a.Plant.has(o)and d.k=='firm'then F(c('Ğ—'),function()a.Plant.open(o)end)end
local dP=not a.Biz.retail(o)and not o.illegal
if d.k=='firm'and af then F(c('ØİIL V'),function()a.confirm(c('ØİIÎEL V?'),o.name..c(':RfLSC')..a.dollars(a.Biz.liquidationValue(o))..c(' ATFZe BäêHĞ—ÕOCäUŞR]L VFÎEjïÌ.'),bf(function()return a.Power.shut(e,i)end),c('Ğ—'))
end)end
if d.k~='firm'and af then F(c('÷')..bw('raze'),bH('raze'))end
return d.k=='firm'and o.name or aa,c('ı ')..a.dollars(o.cash)..c(', ù ')..(o.level or 1)..c('FäB')..o.cond..'/10. '
..(not dP and c('úÎf+õKtÏ]ÕO.')or a.Plant.total(o)>=a.Plant.limit(o)and c('ØX LDGh ùPW.')or c('Ğ¦ Ï×íDGæwÕOõ @BLäæ&ñu=]áD.')),ah
elseif d.k=='home'then
local aK=a.Works.homeAt(e,i)if not aK then return aa,'',ah end
if af then F(c('Ğ£'),function()a.estate=aK;a.screen='estate'end);F(c('ı'),function()a.estate=aK;a.screen='home_up'end);F(c('Ğ­'),function()a.Block.open(e,i)end);F(c('÷')..bw('raze'),bH('raze'))end
return a.Market.homeName(aK),c('÷îOC')..aK.cond..'/10. '..(aK.tenant and c('÷Õ×@ù.')or''),ah
elseif d.k=='rent'or d.k=='block'then
if af then F(c('Ğ­ÙBBLÿO'),function()a.Block.open(e,i)end);F(c('À'),function()a.confirm(c('ÀèËÕO?'),c('öfLSC')..a.dollars(O((d.c or 20)*0.75))..'.',bf(function()return p.sellLot(e,i)end),c('À'))end);F(c('÷')..bw('raze'),bH('raze'))end
return aa,c('Ğ–@ùfQK')..a.dollars(d.g and a.Block.income(e,d)or ap((Z.weeklyRoomRent(m)or 6)*1.5))..c('é=Îõ.'),ah
elseif d.k=='lot'then
if af then
if d.b then F((d.b=='house'and c('÷=DB+')or d.b=='bld'and c('÷')or d.b=='wood'and c('ö')or c('Ğ '))..bw('raze'),bH('raze'))
if d.b=='house'or d.b=='bld'then F(c('ÀNuPËL [Á s')..a.dollars(a.Block.takeCost(e)),function()a.Block.take(e,i)end)end
else
local o=bM(e,i)local function w(cc,az)F(cc..bw('build',az),function()local ay,I=p.canBuild(e,i,az);if ay then bH('build',az)()else a.err=I end end)end
if o and a.Plant.total(o)+p.shopsPlanned(o)<a.Plant.limit(o)then w(c('Ğ¦'),'shop')end
if o and not p.store(o)then w(c('÷'),'store')end
F(c('ÚDGS...'),function()a.Block.raise(e,i)end)end
if#ah<4 then F(c('À'),function()a.confirm(c('ÀèËáî?'),c('öfLSC')..a.dollars(O((d.c or 20)*0.75))..'.',bf(function()return p.sellLot(e,i)end),c('À'))end)end
end
return aa,d.b and(c('øAÁ]îS*')..a.lower(d.bk and ad.placeName(d.bk)~=''and ad.placeName(d.bk)or al(bs[d.bk]or bu[d.b]))..c('HÀNu DGW^áîwYEJDS.'))or c('Ğ£áîwDFÏ×DGSH÷ÊR[CK+äq~&pX.'),ah
end
cM();local E=a.Owner.of(e,i);if af and E then bE(E)end
return aa,c('Ğ—~dGÕ.'),ah
elseif bs[h.t]then
local b=h.t
local d7=({hall={'ĞœÑFÒİFeTBBõÔdGÕ.'},bank={'ıuSfBQ.'},club={'÷ÙêFpFo.'},park={'÷TêFÓfBÅ E[ÇhHĞ—ÍILTeõëNÒ.'},church={'Ğ¢FÆÊVF=K[W.'}})[b]
if af then
if b=='hall'then F(bB and c('ö ')or c('ö'),a.go('politics'))elseif b=='bank'then F(c('ö'),function()a.open('bank',1)end)elseif b=='club'then F(c('ö'),function()a.open('underworld',1)end)
elseif b=='park'then F(c('ÚßIs1 '),bC(60,0,function()bx(10,6);return c('Ğ§rÜ êHøNf-10.')end))else F(c('ÚUItjs30 '),bC(30,0,function()bx(6,3);return c('÷FYHøNf-6.')end))end
end
if b=='park'or b=='church'then bQ()end
local E=a.Owner.of(e,i);if af and E then bE(E)end
return al(bs[b]),al(d7),ah
end
local ao=p.landPrice(e,i)local at=h.t=='house'and(c('÷îOC')..cv(h.c or 5)..', '..(h.c or 5)..'/10. ')or''
if ao then
at=at..(a.Works.razeMan(h)>0 and(c('ãDìWE')..a.dollars(a.Works.usual(e,a.Works.plan(e,i,'raze',nil,'me')))..'. ')or'')local o=bM(e,i)if o then at=at..c('Ğ +R pX*ÍIÏ×Läæù.')end
local d=a.Owner.of(e,i)if d then
local aO=a.Owner.notice(e)[i]at=at..(aO and h.t=='house'and c('ÀGÕÁŞ*')..a.lower(al(aO.h[1]))..c('FñîOC')..aO.cond..c('/10FWYK')..aO.rooms..'. 'or a.Owner.sells(d)and c('ÀGÕÁëA')..a.dollars(a.Owner.price(d))..'. 'or c('øCÆÕÁŞF×ÆæÏVH'))..(d.town and c('Ğ—~dGÕ.')or c('Ğ¥: ')..d.name..'.')
if af then
if aO and h.t=='house'then F(c('ıæs')..a.dollars(aO.price),function()a.confirm(c('ı: ')..al(aO.h[1])..'?',c('÷îOC')..aO.cond..c('/10FWYK')..aO.rooms..'.',bf(function()return a.Market.buyHome(e,aO)end),c('ı'))end)end
bE(d)end
elseif af then
F(c('ıæs')..a.dollars(ao),function()a.confirm(c('ıæáî?'),al(bu[h.t])..'. '..c('Ğ¦ ')..a.dollars(ao)..c(',   ')..a.dollars(f.cash)..'.',bf(function()return p.buyLand(e,i)end),c('ı'))
end)end
if h.t~='house'or(h.c or 5)<=2 then cM()end
if bB and h.t~='free'then bQ()end
end
return al(bu[h.t]),at,ah
end
p.describe=b5
function p.nameOf(e,i)return(b5(e,i,false))end
local function de()local e=p.cid or B.S(a.hero)
local m=e and B.Cities()[e]if not m then return nil end
return e,m,e==B.S(a.hero)end
function p.show(e,i)p.cid=e;p.mode=nil;p.back=nil
p.settle(e)if i then p.sel=i;p.d=O((i-1)/aw)+1 end
a.screen='town'end
function p.showFirm(o)
p.settle(o.cid)for i,h in pairs(p.own[o.cid]or{})do if h.k=='firm'and h.f==o.id then return p.show(o.cid,i)end end
p.show(o.cid)end
local function dK()local e,m,af=de()if not e then a.screen='map';return end
p.settle(e)local q=p.districts(m)
p.d=U(p.d or 1,1,q)local X=p.plan(e)if not p.sel or O((p.sel-1)/aw)+1~=p.d or not X[p.sel]then p.sel=(p.d-1)*aw+1;for i=(p.d-1)*aw+1,p.d*aw do if X[i].t=='own'or X[i].t=='hall'then p.sel=i;break end end end
a.header(B.title(m)..': '..c('ÊÛdGÕ'),(a.Past and a.Past.ruinText(e)and c('ÚCu*')..a.Past.ruinText(e)or c('øSC&ÕOC@Báî'))..(af and''or c(' Â·RfMWFZEiU')))
local E=O(464/(q+1))for b=1,q do
a.btn(8+(b-1)*E,68,E-4,42,a.Ward.name(e,b),function()p.d=b;p.sel=nil;p.mode=nil end)if b==p.d then a.ink(12+(b-1)*E,103,E-12,4)end
end
a.btn(8+q*E,68,E,42,c('÷'),function()a.Ward.show(e,p.d)end)
a.tabCount,a.tabActions=q,{}for b=1,q do a.tabActions[b]=function()p.d=b;p.sel=nil;p.mode=nil;a.filter=b end end
a.filter=p.d
local aX,dY=a.TownArt,a.oy
a.oy=0
aX.draw(e,p.d,X)aX.pick((p.sel-1)%aw+1)dR(e,X,p.d)a.hit(0,130,480,396,function(j,g)
local b=j and aX.touch(j,g)if b then p.sel=(p.d-1)*aw+b;p.mode=nil end
end,'plan')a.oy=dY
if p.mode=='city'and a9(e)then
local u,be=a.Politics.ensureCityGov(e)a.bold(16,511,c('Ğ§ÃDG? ö Tj')..a.dollars(be),448,19)
local T,k,w=p.menu(e,0,6,635)for b=k,w do
local I=T[b]local bA=a.Works.plan(e,p.sel,'build',tostring(I[1]),'city')a.btn(8+(b-k)%2*234,532+O((b-k)/2)*34,230,32,al(I[2])..' '..a.dollars(a.Works.usual(e,bA)),function()local ay,R=p.canCity(e,p.sel)
if ay then a.Works.tender(bA)else a.err=R or c('Ğ— .')end
end)end
a.bottom(a.go('place'));return
end
local aa,at,ah=b5(e,p.sel,af)a.bold(16,511,aa,448,21)a.wrap(at,536,448,21,#ah>2 and 2 or 3)for b,k in ipairs(ah)do
local dd=#ah>2
local dS=#ah%2==1 and b==#ah
a.btn(8+(b-1)%2*234,(dd and 584 or 614)+O((b-1)/2)*50,dS and 464 or 230,dd and 46 or 60,k[1],k[2])end
a.bottom(a.go(p.back or'place'))end
local function dI()local e,m,af=de()if not e then a.screen='map';return end
local z,bi=m.d,a.Politics
a.header(c('÷: ')..B.title(m),a9(e)and c('e dè')or c('Ñ ')..ad.mayor(m))a.tabs({c('Ğ›õ'),c('Ğ—'),c('ş')})local g=212
local function Y(k,w)a.text(16,g,k,290,19);a.bold(300,g,tostring(w),168,19,true);g=g+31 end
local function as(q)q=ap(q or 0);local t=tostring(q);while true do local b;t,b=t:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if b==0 then break end end;return t end
if m.ghost or not z then a.wrap(c('Ğ—ÍIOÃjÁ.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
Y(c('Ğ–'),as(z.pop));Y(c('ş'),as(z.kids));Y(c('ö'),as(z.adults));Y(c('÷'),as(z.old))a.line(16,g,464,g);g=g+8
Y(c('Ğ õ'),as(z.work));Y(c('Ğ˜ÿ '),as(z.seek));Y(c('÷ğKdèqBDJ='),as(z.public));Y(c('øAáDÉ uíß'),as(z.private))
a.line(16,g,464,g);g=g+8
Y(c('Ğ‘'),as(z.poor));Y(c('÷uO^+DQ'),as(z.middle));Y(c('Ğ‘'),as(z.rich))a.line(16,g,464,g);g=g+8
Y(c('Ğ X@IBNEAX'),as(z.births)..' / '..as(z.deaths));Y(c('ö'),as(z.doctors));Y(c('ÀÅO^AX'),as(z.crimes))
a.text(16,g+2,c('Ğœù ')..z.care..c(' sDiA')..z.clean..c(' sL+w')..z.safe..c(' s+GB')..z.road,448,18)elseif a.filter==2 then
local T={}for b=1,23 do
local J=m.services and m.services[b]or m.business and m.business[b]
if J and J.count>0 then
local ce,c_,aC,I=11,1,0,0
for y=1,ac(J.open,5)do local d=p.grade(e,b,y);aC=aC+d;I=I+1;if d<ce then ce,c_=d,y end end
T[#T+1]={k=b,n=J.count,o=J.open,low=ce,u=c_,avg=I>0 and ap(aC/I)or 0}end
end
local k,w=a.pager(716,#T,8)
for d=k,w do
local R=T[d]a.card(8,g-4,464,58,function()local X=p.plan(e)for i=1,X.n do if X[i].t=='obj'and X[i].k==R.k and X[i].u==R.u then p.show(e,i);return end end
a.err=c('øAÊjÑZçÕO~U.')end)
a.bold(18,g+2,ad.placeName(R.k),290,19)a.bold(316,g+2,R.o..(R.n>R.o and c('  ')..R.n or''),120,19,true)a.text(18,g+28,R.avg>0 and(c('ñîOCtu=]')..R.avg..'/10'..(R.low<5 and c(' Â·  ')..R.low..c('FÌh ÇÏ')or''))or c(''),440,16)
a.bold(446,g+8,'â€º',22,26)g=g+62
end
else
Y(c('Àuíß'),as(m.firms));Y(c('úGKAX'),'$'..as(m.turnover));Y(c('øMBAX'),'$'..as(m.tax))for u,b in ipairs({19,20,21,13})do local J=m.business and m.business[b];if J then Y('  '..ad.placeName(b)..' Â· '..J.open,'$'..as(J.tax))end end
a.line(16,g,464,g);g=g+8
if a9(e)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16 then
local bc,be,du=bi.ensureCityGov(e)local d3,d4,dW=bi.cityBudgetNumbers(e)Y(c('ı Ñ'),a.dollars(be));Y(c('ĞœÅÉ^M'),bc..'%');Y(c('÷fA=Îõ'),a.dollars(d3));Y(c('ãXfA=Îõ'),a.dollars(d4))
Y(c('   O LDGBÑJ'),a.dollars(p.revenue(e)));Y(c('Ğ˜Z =Î'),a.dollars(dW));Y(c('ú'),du..'%')if a9(e)and af then a.btn(8,g+6,464,54,c('ö T=KÑJ'),a.go('politics'))end
else a.wrap(c('ıqB=ÎÉCJXRKZEÑ BğÿCJ.'),g+4,444,24)end
end
a.bottom(a.go('town'))end
function p.tags(e)local M,m={},B.Cities()[e]
local f=a.person
local ci=#Z.props(e)if ci>0 then M[#M+1]=ci==1 and c(' Á')or c('eC@Á*')..ci elseif Z.lease and Z.lease.cid==e then M[#M+1]=c('OàUC@Á')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==e then M[#M+1]=c('')end
if a.Politics and a.Politics.mayorCid==e then M[#M+1]=c(' Ñ')end
local bz=0
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==e then bz=bz+1;if bz==1 then M[#M+1]=o.name end end end
if bz>1 then M[#M+1]=c('BÿÁ Î*')..(bz-1)end
local cL={}for u,r in ipairs(m.cells)do cL[r]=true end
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do if cL[s.hex]then M[#M+1]=a.Transit.name(s)end end
for u,h in pairs(p.own[e]or{})do if h.k=='lot'or h.k=='rent'then M[#M+1]=c('');break end end
local d=a.Family and a.Family.p
if d and d.cid==e then M[#M+1]=d.n end
if f and f.home==e and not f.noKin then M[#M+1]=c('')end
return M
end
local function dt(bm)local q=P()-bm
return q<=0 and c('')or q<60 and q..c(' . ')or q<720 and O(q/30)..c(' ÍHYp')or O(q/365)..c(' . ')
end
local function dH()a.header(c('Ğœ '),c('øSFZfUI&T'))a.tabs({c('Ğ—ÍIqh'),c('Ğ“  ')})local T={}for e,m in ipairs(B.Cities())do
if a.filter==1 then
local cs=p.tags(e)if#cs>0 then T[#T+1]={hex=m.cells[1],cid=e,name=B.title(m),sub=table.concat(cs,', '),key=-#cs}end
elseif aR.seenDay[e]and aR.visited[e]then
T[#T+1]={hex=m.cells[1],cid=e,name=B.title(m),sub=c('LuO^J ')..dt(aR.seenDay[e]),key=-aR.seenDay[e]}
end
end
if a.filter==1 then
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do
if not B.S(s.hex)then T[#T+1]={hex=s.hex,name=a.Transit.name(s),sub=c('îKt+G*')..B.name(s.hex),key=0}end
end
end
table.sort(T,function(k,w)if k.key==w.key then return k.hex<w.hex end;return k.key<w.key end)
if#T==0 then a.wrap(c('ÚìOCOóçedHşFJiFpX Bà&LßëÍI.'),216,444,26)end
local k,w=a.pager(716,#T,6)for b=k,w do
local R=T[b]local g=208+(b-k)*83
local L=R.hex==a.hero or R.cid and R.cid==B.S(a.hero)a.card(8,g,464,77);a.hit(8,g,L and 464 or 334,77,function()a.sel,a.center,a.layerKey=R.hex,R.hex,nil;a.screen='map'end)a.bold(18,g+7,R.name,310,21)a.wrap(R.sub,g+34,310,19,2)
if L then a.text(344,g+26,c(' '),120,18,true)else a.btn(344,g+10,122,56,c('À'),function()a.sel,a.center,a.layerKey=R.hex,R.hex,nil
if R.cid and B.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function aW()p.own,p.fix,p.cid,p.sel,p.d,p.mode={},{},nil,nil,1,nil;aZ={}end
D.reg('town',{reset=aW,week_end=br,year_end=function()aZ={}end,extra=function()return{o=p.own,f=p.fix}end,
setExtra=function(j)aW()p.own,p.fix=j.o or{},j.f or{}if(next(p.own)or next(p.fix))and#B.Cities()>0 then ad.refresh()end
end,screens={town=dK,town_sum=dI,spots=dH},})
end
do
local a=D.V
local v=a.Iso
local O,ac,G,ap,U=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local aL=a.roll
local B=a.World
local ag,bn,a6,aP,aB,H,S,b4,_=v.walls,v.flat,v.gable,v.hip,v.round,v.tree,v.line,v.cover,v.P
local aD=6
local aF,aN,bV,b_,bI,bW=40,30,240,130,526,165
local au={tall={},cache=nil}a.TownArt=au
local function aH(y,s,E,z,l,A,dv,ch)a6(y,s,y+E,s+z,l,A,dv);ag(y,s,y+E,s+z,0,l,{nl=ch or 2,wh=4})end
local function aj(C,aA,K,ak,l,dM,ch,E)bn(C,aA,K,ak,l);ag(C,aA,K,ak,0,l,{nl=ch,fl=dM,w=E or 2})end
local function dA(C,ak,K,dj,cy,q)local m={}for b=0,q-1 do
local y=C+(K-C)*(b+0.5)/q
local j,g=_(y,ak,0)for d=0,2 do local k,w=g-dj,g-cy;if d%2==1 then k,w=w,k end;m[#m+1]=j-1+d;m[#m+1]=k;m[#m+1]=j-1+d;m[#m+1]=w end
if b<q-1 then local dh,di=_(C+(K-C)*(b+1.5)/q,ak,0);m[#m+1]=j+1;m[#m+1]=g-cy;m[#m+1]=dh-1;m[#m+1]=di-cy;m[#m+1]=dh-1;m[#m+1]=di-dj end
end
v.path(m)end
local function cr(C,aA,K,ak,l,A,q)a6(C,aA,K,ak,l,A,'v',3)dA(C+0.02,ak,K-0.02,1,l-1,q)ag(C,aA,K,ak,0,l,{})S({C-0.04,ak+0.05,0,K+0.04,ak+0.05,0,K+0.04,aA,0})end
local function bL(C,aA,K,ak)local m={}
local function da(k,w,r,z,q)for b=0,q do local d=b/q;local y,s=k+(r-k)*d,w+(z-w)*d;for u,aq in ipairs({3,5,0,3})do m[#m+1]=y;m[#m+1]=s;m[#m+1]=aq end end end
da(C,ak,K,ak,7);da(K,ak,K,aA,7)S(m)end
local function b2(C,aA,K,ak,q)local m={}for b=0,q do local y=C+(K-C)*b/q;local k,w=aA,ak;if b%2==1 then k,w=w,k end;for u,E in ipairs({y,k,0,y,w,0})do m[#m+1]=E end end
S(m)end
local function c3(s)local m={}for b=0,10 do local y=b/10;for u,E in ipairs({y,s-0.03,0,y,s+0.07,0,y,s+0.04,0,ac(1,y+0.1),s+0.04,0,ac(1,y+0.1),s,0,y,s,0,y,s-0.03,0})do m[#m+1]=E end end
S(m)end
local function bg(C,K,s,l,ec)bn(C,s-0.05,K,s+0.05,l,0);ag(C,s-0.05,K,s+0.05,1,l,{nl=ec,wh=3,dark=2})end
local function cI(C,K,s,aq)local m={}for b=0,6 do local y=C+(K-C)*b/6;for u,E in ipairs(b%2==0 and{y,s,aq,y,s+0.1,aq-4}or{y,s+0.1,aq-4,y,s,aq})do m[#m+1]=E end end
for u,E in ipairs({K,s+0.1,aq-4,C,s+0.1,aq-4,C,s,aq,K,s,aq})do m[#m+1]=E end
S(m);b4({C,s,aq,K,s,aq,K,s+0.1,aq-4,C,s+0.1,aq-4})
end
local function b6(y,s,l)local j,g=_(y,s,0)local m={}for d=0,3 do local k,w=g+d*0.6,g+d*0.6-l;if d%2==1 then k,w=w,k end;m[#m+1]=j+d;m[#m+1]=k;m[#m+1]=j+d;m[#m+1]=w end
v.path(m)end
local function aS()local k,w={_(0.1,0.9,4)},{_(0.9,0.9,20)}for d=0,1 do v.path({k[1],k[2]-d,w[1],w[2]-d});local r,z={_(0.1,0.9,22)},{_(0.9,0.9,2)};v.path({r[1],r[2]-d,z[1],z[2]-d})end
end
local N={}N[1]=function(t)H(0.86,0.86,13);H(0.62,0.92,12)v.flag(0.5,0.4,24,14);aP(0.14,0.2,0.86,0.58,17,8);b6(0.5,0.58,7);ag(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
N[2]=function()v.flag(0.42,0.42,40,10);aB(0.42,0.42,9,9,20,29,'dome')
cr(0.3,0.5,0.56,0.8,15,7,4)aj(0.1,0.16,0.88,0.6,18,2,8);H(0.85,0.85,13);H(0.1,0.9,12);return 46
end
N[3]=function()v.redcross(0.42,0.34,46,13)aj(0.52,0.54,0.88,0.84,13,1,3);aj(0.14,0.16,0.74,0.54,36,4,6);v.car(0.3,0.8,true);H(0.12,0.78,11);return 56
end
N[22]=function()v.redcross(0.4,0.4,30,11);aj(0.16,0.2,0.7,0.62,21,2,5);H(0.84,0.7,15);H(0.8,0.88,12);H(0.4,0.86,10);return 40 end
N[23]=function()aH(0.12,0.18,0.6,0.36,15,10,'u',5);H(0.84,0.36,15);H(0.86,0.66,14);S({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});bL(0.08,0.1,0.94,0.92);return 34 end
N[4]=function()v.car(0.5,0.88,true);v.flag(0.36,0.36,24,13)bn(0.16,0.18,0.76,0.66,22);b6(0.46,0.66,8)ag(0.16,0.18,0.76,0.66,18,22,{dark=1});ag(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
N[5]=function()bn(0.14,0.56,0.86,0.8,11,0);bg(0.2,0.5,0.7,7,5);bg(0.55,0.85,0.7,7,5)
S({0.16,0.8,0,0.16,0.8,11});S({0.5,0.8,0,0.5,0.8,11});S({0.84,0.8,0,0.84,0.8,11})aj(0.14,0.16,0.6,0.4,14,1,5,3);H(0.8,0.28,14);return 24
end
N[6]=function()bg(0.02,0.3,0.84,9,4);bg(0.34,0.62,0.84,9,4);bg(0.66,0.9,0.84,10,2);c3(0.84)
local j,g=_(0.5,0.56,33)aP(0.4,0.36,0.6,0.56,40,12);v.path({j-6,g-6,j-2,g-5,j-2,g,j-6,g-1,j-6,g-6,j-4,g-3,j-3,g-4});ag(0.4,0.36,0.6,0.56,14,40,{})aP(0.08,0.28,0.92,0.58,14,8);ag(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
N[7]=function()bg(0.3,0.62,0.8,8,0);bg(0.64,0.86,0.8,12,1);c3(0.8);aH(0.12,0.14,0.34,0.46,13,8,'v',1);aH(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
N[8]=function()for b=2,0,-1 do aj(0.12+b*0.26,0.7,0.34+b*0.26,0.84,8+(b%2)*8,1+b%2,0)end
S({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});S({0.55,0.6,34,0.55,0.6,18})
aH(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
N[9]=function(t)for b=0,5 do local k=b*1.05+0.5;if math.sin(k)+math.cos(k)>0 then H(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
if t%2==0 then
local j,g=_(0.5,0.5,34);v.path({j,g-13,j-2,g-11,j-2,g-8,j+2,g-8,j+2,g-11,j,g-13,j,g-8,j-4,g-5,j+6,g-9,j-4,g-5,j-2,g,j+2,g,j+3,g-7});aB(0.5,0.5,3,3,8,34)
else aB(0.5,0.5,4,1,8,44)end
aj(0.4,0.4,0.6,0.6,8,1,0);v.disc(0.5,0.5,17);v.disc(0.5,0.5,24)for b=0,5 do local k=b*1.05+0.5;if math.sin(k)+math.cos(k)<=0 then H(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
return 46
end
N[10]=function()
local j,g=_(0.44,0.68,13);v.path({j-7,g-4,j+5,g+3,j+5,g-5,j-7,g-12,j-7,g-4,j-7,g-12,j-1,g-3,j+5,g-5})aP(0.16,0.22,0.74,0.66,20,9);ag(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});H(0.86,0.56,14);H(0.6,0.88,11);return 36
end
N[20]=function(t,cx)local l=cx>=1950 and 52 or 34;aj(0.24,0.22,0.68,0.64,l,O(l/7),5);aj(0.16,0.2,0.86,0.8,8,1,7);return l+6 end
N[11]=function()aP(0.66,0.24,0.84,0.42,42,9);ag(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bn(0.12,0.26,0.64,0.68,17);for b=0,2 do local C,K=0.16+b*0.16,0.27+b*0.16;S({C,0.68,0,C,0.68,11,K,0.68,11,K,0.68,0,C,0.68,4,K,0.68,4,K,0.68,8,C,0.68,8})end
ag(0.12,0.26,0.64,0.68,0,17,{});v.car(0.46,0.88,true);return 54
end
N[12]=function()cr(0.2,0.14,0.8,0.7,19,12,6);H(0.12,0.88,11);H(0.9,0.82,12);return 38 end
N[13]=function(t,u,u,bq)if not bq then v.smoke(0.2,0.2,60,8);v.smoke(0.4,0.2,50,7)end
aB(0.86,0.72,6,6,0,12,'dome')for b=3,0,-1 do
local C,K=0.08+b*0.17,0.25+b*0.17
S({C,0.84,14,C,0.84,23,K,0.84,14,K,0.38,14,C,0.38,23,C,0.84,23})local k,w={_(C,0.84,23)},{_(C,0.38,23)};local r,z={_(K,0.38,14)},{_(K,0.84,14)}v.hatch(k[1],k[2],w[1],w[2],r[1],r[2],z[1],z[2],4);b4({C,0.84,14,C,0.84,23,C,0.38,23,K,0.38,14,K,0.84,14})
end
ag(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aB(0.2,0.2,4,3,0,60);aB(0.4,0.2,4,3,0,50);bL(0.04,0.04,0.96,0.95);return 62
end
N[14]=function()local j,g=_(0.56,0.7,0)v.path({j-20,g-12,j-22,g-20,j-18,g-19,j-13,g-12,j+12,g+3,j+16,g+7,j+10,g+7,j-18,g-9,j-20,g-12})
v.path({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});v.path({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3,j-6,g-2,j-15,g+8})v.mark({j-22,g-20,j-18,g-19,j-13,g-12,j+16,g+7,j+10,g+7,j-18,g-9});v.mark({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});v.mark({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3})
S({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for b=0,4 do S({0.05+b*0.2,0.73,0,0.15+b*0.2,0.73,0})end
aH(0.14,0.1,0.42,0.34,10,10,'v',0);aB(0.78,0.26,3,3,0,22);return 30
end
N[15]=function(u,u,u,bq)if not bq then v.smoke(0.74,0.6,38,9)end
aB(0.74,0.64,14,9,0,36);aB(0.3,0.72,14,9,0,34)aj(0.16,0.14,0.7,0.4,20,2,6);aB(0.84,0.2,3,2,0,54);return 56
end
N[16]=function()aB(0.48,0.48,11,13,26,40,'cone')S({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aB(0.48,0.48,3,3,0,26)
aH(0.1,0.16,0.26,0.24,8,6,'u',1);H(0.84,0.82,12);H(0.14,0.82,13);return 68
end
N[17]=function()for u,r in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local j,g=_(r[1],r[2],5);v.path({j-13,g,j+13,g,j,g-8,j,g+8});aB(r[1],r[2],15,15,0,5)end;aH(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
N[18]=function(t)for u,r in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local j,g=_(r[1],r[2],0);local A=r[3]local m={j-A,g,j-A*0.6,g-A*0.5,j-A*0.3,g-A*0.45,j,g-A*0.8,j+A*0.3,g-A*0.55,j+A*0.7,g-A*0.4,j+A,g,j-A,g}v.path(m);for b=0,4 do local k=j-A*0.6+b*A*0.3;v.path({k,g-2-b%3*2,k+4,g-4-b%2*2,k+3,g-1})end
v.mark(m)end
return 18
end
N[19]=function(t)local l=t%3==0 and 24 or 15
cI(0.18,0.68,0.64,11)if l>20 then bn(0.16,0.22,0.7,0.64,l)else aP(0.16,0.22,0.7,0.64,l,8)end
if l>20 then ag(0.16,0.22,0.7,0.64,12,l,{nl=5,wh=5})end
ag(0.16,0.22,0.7,0.64,0,ac(l,12),{nl=3,w=5,wh=4});if l<=20 then ag(0.16,0.22,0.7,0.64,12,l,{})end
H(0.86,0.5,12);H(0.5,0.9,10);return l+10
end
N[21]=function()for u,r in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do a6(r[1],r[2],r[1]+0.32,r[2]+0.24,8,6,'u',2);S({r[1],r[2]+0.24,0,r[1],r[2]+0.24,8});S({r[1]+0.32,r[2]+0.24,0,r[1]+0.32,r[2]+0.24,8});aj(r[1]+0.03,r[2]+0.05,r[1]+0.29,r[2]+0.2,4,1,0)end
return 22
end
N.hall=function(t)v.flag(0.46,0.5,70,12);aP(0.37,0.42,0.57,0.62,46,24,2)local j,g=_(0.47,0.62,38);v.path({j-3,g-3,j+3,g,j+3,g+5,j-3,g+2,j-3,g-3,j,g+1,j+1,g-2})ag(0.37,0.42,0.57,0.62,10,46,{});aP(0.1,0.2,0.88,0.6,20,9)ag(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});H(0.14,0.86,11);H(0.86,0.84,12);return 82
end
N.flat=function(t)aj(0.18,0.22,0.82,0.54,60,9,7);H(0.3,0.8,12);H(0.7,0.82,13);v.car(0.5,0.94,t%2==0);return 62 end
N.bc=function(t)aj(0.3,0.24,0.66,0.58,76,12,6,3);aj(0.16,0.18,0.86,0.76,9,1,8);S({0.48,0.4,76,0.48,0.4,92});v.car(0.5,0.94,t%2==0);return 92 end
N.sq=function()for b=0,3 do local k=0.8+b*1.57;H(0.5+0.36*math.cos(k),0.5+0.36*math.sin(k),12)end;v.disc(0.5,0.5,9);v.disc(0.5,0.5,19);return 24 end
N.bank=function()cr(0.22,0.2,0.78,0.72,22,10,5);v.car(0.5,0.92,true);return 40 end
N.club=function(t)local k,w={_(0.2,0.62,22)},{_(0.66,0.62,22)}v.path({k[1],k[2],w[1],w[2],w[1],w[2]-9,k[1],k[2]-9,k[1],k[2],k[1]+3,k[2]-3,k[1]+6,k[2]-4,w[1]-5,w[2]-7,w[1]-3,w[2]-3});v.mark({k[1],k[2],w[1],w[2],w[1],w[2]-9,k[1],k[2]-9})
aj(0.14,0.2,0.74,0.64,18,1,0);b6(0.42,0.64,9);H(0.88,0.7,13);return 34
end
N.church=function(t)H(0.86,0.86,14);H(0.9,0.5,13)if t%2==0 then v.cross(0.3,0.66,56,11);aB(0.3,0.66,8,8,34,46,'dome')else v.cross(0.3,0.66,66,10);aP(0.2,0.56,0.4,0.76,38,28,2)end
ag(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});a6(0.34,0.2,0.7,0.72,17,14,'v',3);ag(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
N.park=function(t)for u,r in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do H(r[1],r[2],r[3])end
local j,g=_(0.52,0.56,0);v.path({j-6,g-2,j-1,g-2,j+4,g,j+9,g});v.path({j-10,g+2,j-4,g+3})v.disc(0.52,0.56,15,true);v.disc(0.52,0.56,18)for u,r in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do H(r[1],r[2],r[3])end
return 26
end
local function cQ(t,r,aG,cx)if aG>=3 and cx>=1958 and t%5==0 then aj(0.2,0.24,0.8,0.56,54,8,7);H(0.84,0.8,12);H(0.5,0.86,13);return 56
elseif aG>=3 and t%5<=1 or aG==2 and t%6==0 then
aj(0.14,0.2,0.84,0.5,32,4,8);H(0.3,0.76,13);H(0.62,0.8,14);v.car(0.5,0.95,true);return 36
elseif aG>=2 and t%5==2 then
for b=2,0,-1 do aH(0.12+b*0.25,0.22,0.23,0.4,16,10,'v',2)end
H(0.36,0.84,10);H(0.74,0.86,11);return 30
elseif t%5==3 then
H(0.84,0.72,15);aH(0.16,0.2,0.5,0.42,13,11,t%2==0 and'u'or'v',3);b2(0.14,0.72,0.56,0.9,7);return 30
elseif t%5==4 then
aH(0.52,0.5,0.34,0.32,9,9,'u',2);aH(0.14,0.16,0.34,0.34,10,9,'v',1);H(0.8,0.26,14);H(0.24,0.78,12);return 28
end
H(0.18,0.8,13);aH(0.28,0.24,0.5,0.4,12,11,'u',3);bL(0.1,0.12,0.92,0.92);return 28
end
local function dg(t,d6)
local T={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for b,r in ipairs(T)do if not(d6 and(b+t)%2==0 or v.lod>0 and b%3==2)then H(r[1],r[2],15+(t*7+b*5)%7,(t+b*3)%5<3)end end
return 26
end
local function cT(t)local l=t%3
if l==0 then b2(0.1,0.1,0.9,0.9,9)elseif l==1 then local m={};for b=0,9 do local s=0.1+b*0.09;local k,w=0.1,0.9;if b%2==1 then k,w=w,k end;for u,E in ipairs({k,s,0,w,s,0})do m[#m+1]=E end end;S(m)else for b=0,2 do for d=0,2 do if(b+d)%2==0 then aB(0.22+b*0.28,0.22+d*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function co(t)local function bU(C,aA,K,ak,q,dC)local m,I={C,aA,0},{}for b=0,q do local d=b/q;local aq=b%2==0 and 15-(t+b)%3*3 or 5+(t+b)%4*2;for u,E in ipairs({C+(K-C)*d,aA+(ak-aA)*d,aq})do m[#m+1]=E end end
for u,E in ipairs({K,ak,0,C,aA,0})do m[#m+1]=E end
S(m)if dC then local k,w,r,z={_(C,aA,0)},{_(K,ak,0)},{_(K,ak,8)},{_(C,aA,8)};v.hatch(k[1],k[2],w[1],w[2],r[1],r[2],z[1],z[2],3)end
b4(m)end
for b=0,3 do local j,g=_(0.2+b*0.2,0.84+(b%2)*0.06,0);v.path({j-4,g,j-1,g-4,j+3,g-3,j+5,g,j-4,g})end
bU(0.2,0.66,0.72,0.66,4);bU(0.72,0.66,0.72,0.2,3,true)S({0.3,0.3,0,0.6,0.5,16});bU(0.2,0.2,0.2,0.62,3);bU(0.2,0.2,0.72,0.2,4)return 24
end
local function cu(t)for b=0,3 do local j,g=_(0.25+(b*37+t*13)%50/100,0.25+(b*23+t*29)%55/100,0);v.path({j-4,g-4,j-1,g,j-1,g-6,j,g,j+3,g-5})end;return 6 end
local function ea(t)for b=0,2 do local j,g=_(0.3+b*0.2,0.7-b*0.22+(t+b)%3*0.1,0);v.path({j-12,g,j-7,g-2,j-2,g,j+3,g-2,j+8,g})end;return 2 end
local function ed()S({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});S({0.3,0.3,55,0.3,0.3,34})
ag(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for b=0,4 do S({0.2+b*0.12,0.66,16,0.2+b*0.12,0.66,30})end
S({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});S({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local j,g=_(0.46,0.86,0);v.path({j-9,g,j-3,g-5,j+3,g-5,j+9,g,j-9,g});return 60
end
local function dV(l)local c7=l and a.Home and a.Home.shape and a.Home.shape(l)or{2}local o,E=#c7,0
for u,q in ipairs(c7)do E=G(E,q)end
local z=0.16+E*0.11
local cb=4+o*9
local C=0.5-z/2
if l and a.Market and not a.Market.hasYard(l)then aj(0.18,0.2,0.8,0.56,36,4,7);H(0.4,0.8,12)
return 40 end
H(0.88,0.78,14);aP(C,0.24,C+z,0.62,cb,10);ag(C,0.24,C+z,0.62,0,cb,{nl=ac(8,E+1),fl=o,wh=5});b2(0.16,0.74,0.6,0.9,7)return cb+14
end
au.KIND=N
local function dJ(e,m,i,h)local t=aL(e*43+i,841,1000)local aG=m.class or 1
if h.t=='obj'then local o=N[h.k];local l=20;if not h.open then aS()end;if o then l=o(t,a.year,aG,not h.open)end;return l end
if h.t=='own'then
local d=h.o
if d.w and d.k=='raze'then S({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});S({0.4,0.26,47,0.4,0.26,26});return G(52,co(t))end
if d.w then return ed()end
if d.k=='m'then local b=tonumber(d.s)or d.s;if b=='homes'or b=='social'then aj(0.12,0.5,0.86,0.74,26,3,8);aj(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(N[b]or N[20])(t,a.year,aG)end
if d.k=='firm'then
for u,o in ipairs(a.Biz.firms)do if o.id==d.f then local b=not a.Biz.retail(o)and 13 or o.fmt==1 and 21 or 19;return N[b](t,a.year,aG,o.cond<=0 or o.conserved)end end
return cu(t)elseif d.k=='shop'then v.smoke(0.8,0.3,40,7);aB(0.8,0.3,3,2,0,40);a6(0.1,0.16,0.4,0.84,13,9,'v');ag(0.1,0.16,0.4,0.84,0,13,{nl=2});a6(0.42,0.4,0.72,0.84,13,9,'v');ag(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif d.k=='store'then a6(0.1,0.16,0.88,0.7,15,10,'u',4);S({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});ag(0.1,0.16,0.88,0.7,0,15,{});v.car(0.5,0.88,true);return 30
elseif d.k=='block'then local q=#d.g;aj(0.14,0.2,0.84,0.6,q*10+4,q,7,3);if math.abs(d.g[1][1])>=2 and math.abs(d.g[1][1])<=4 then cI(0.2,0.78,0.6,9)end;v.car(0.5,0.92,true);return q*10+8
elseif d.k=='rent'then aj(0.14,0.2,0.84,0.6,38,4,8,3);H(0.4,0.86,12);return 42
elseif d.k=='home'then
return dV(a.Works.homeAt(e,i))end
local j,g=_(0.5,0.78,0);v.path({j,g,j,g-12,j-9,g-12,j-9,g-20,j+9,g-20,j+9,g-12,j,g-12});v.mark({j-9,g-20,j+9,g-20,j+9,g-12,j-9,g-12})bL(0.08,0.08,0.93,0.93)if d.b=='house'then return cQ(t,4,aG,a.year)elseif d.b=='wood'then return dg(t)elseif d.b=='ruin'then return co(t)elseif d.b=='field'then return cT(t)
elseif d.b=='bld'and N[d.bk]then aS();return N[d.bk](t,a.year,aG,true)or 20 end
return 20
end
if N[h.t]then return N[h.t](t,a.year,aG)end
if h.t=='wood'then return dg(t)elseif h.t=='field'then return cT(t)elseif h.t=='ruin'then return co(t)elseif h.t=='house'then return cQ(t,h.c or 5,aG,a.year)end
return cu(t)end
local function dX(e,m,z,i,V)local t=aL(e*53+z*400+(i+9)*20+V+9,843,1000)if z==3 and V-i>=6 or z~=3 and(m.class or 1)<=2 and m.river and V-i>=8 then return ea(t)end
if t%3==0 then cu(t)end
end
local dl={[3]=1,[6]=1,hall=1}local function dy(e,m,z,X)
v.begin(0,b_,479,bI,aF,aN,bV,bW)local bb={}for aC=18,-8,-1 do
for i=G(-5,aC-11),ac(11,aC+5)do
local V=aC-i
local j,g=bV+(i-V)*aF,bW+(i+V+1)*aN
if j>-aF and j<480+aF and g>b_-aN and g<bI+aN+30 then
v.at(i,V)if i>=0 and i<aD and V>=0 and V<aD then
local q=(z-1)*aD*aD+V*aD+i+1
bb[V*aD+i+1]=dJ(e,m,q,X[q])or 10
S({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(v.lod>1 and(i+V)%2==0)then dX(e,m,z,i,V)end
end
end
end
v.at(0,0)if not m.ghost then
for b=0,3 do v.car(0.6+(e*7+b*31)%50/10,({3,1,5,2})[b+1],true)end
for u,k in ipairs({2.96,3.04})do S({k,6,0,k,11,0});S({k,0,0,k,-6,0});S({6,k,0,11,k,0});S({0,k,0,-6,k,0})end
end
return v.tidy(),bb
end
function au.draw(e,z,X)local r=au.cache
if not r or r.plan~=X or r.d~=z or r.cid~=e then
local m=B.Cities()[e]
local M,bb
for dT=0,3 do v.lod=dT;M,bb=dy(e,m,z,X);if#M<=800 then break end end
v.lod=0
r={plan=X,d=z,cid=e,out=M,tall=bb}au.cache=r
end
v.show(r.out)return r
end
function au.spot(q)local i,V=(q-1)%aD,O((q-1)/aD);return bV+(i-V)*aF,bW+(i+V+1)*aN end
function au.touch(j,g)local bb=au.cache and au.cache.tall or{}for aC=2*aD-2,0,-1 do
for i=G(0,aC-aD+1),ac(aD-1,aC)do
local q=(aC-i)*aD+i+1
local dB,cO=au.spot(q)local a4=math.abs(j-dB)if a4<=aF and g<=cO+aN*(1-a4/aF)and g>=cO-G((bb[q]or 0)*(a4<aF*0.62 and 1 or 0),aN*(1-a4/aF))then return q end
end
end
end
function au.pick(q)local j,g=au.spot(q)local l=au.cache and au.cache.tall[q]or 20
a.g:polyline({j-aF+3,g,j,g-aN+3,j+aF-3,g})for d=0,3 do a.g:polyline({j-aF+1+d,g,j,g+aN-1-d,j+aF-1-d,g})end
local bR=G(b_+24,g-l-4)local f,b8={},false
for b=0,16 do
local E=b<=7 and b or O((7.5*7.5-(b-9)*(b-9))^0.5+0.5)if b>7 then E=G(0,E)end
local k,w=j-E,j+E
if b8 then k,w=w,k end;b8=not b8
f[#f+1]=k;f[#f+1]=bR-b;f[#f+1]=w;f[#f+1]=bR-b
end
a.cut(j-9,bR-18,19,13);a.g:polyline(f);a.cut(j-2,bR-12,5,5)end
function au.label(q,t,W)
local j,g=au.spot(q)local E=15+O(utf8.len(t)*9.6)local bP,bo=U(j-O(E/2),2,478-E),g+aN-15
if bo+20>bI then bo=bI-20 end
a.cut(bP,bo,E,19);a.box(bP,bo,E,19)if W then a.ink(bP,bo,4,19)end
a.text(bP+(W and 5 or 2),bo,t,E-(W and 6 or 4),16,true)end
function au.named(h,a5)return dl[h.t=='obj'and h.k or h.t]and a5 end
D.reg('townart',{reset=function()au.cache=nil end})
end
