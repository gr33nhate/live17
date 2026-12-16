local D=L17
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b=a.L
local B,ad,aS,av,Z,R=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not R then return end
local ac,c8=R.dice,R.say
local n={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=n
local dq={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local dn={{'ö'},{'ø'},{'÷Ñ„'},{'ü'},{'Ğ—'},{'Ğ'},{'ö'},{'Ğ›'}}
local function am(s)return b(s[1],s[2])end
local function P()return a.elapsed or 0 end
function n.kidAge(c)return M((P()-c.b)/365)end
local function bl(j)return a.year-j.by end
local function cu(ab,aU)local t=ab:match('%S+$')or''if a.ru then
local a_=t:gsub('Ğ°$','')
if a_:match('Ğ¾Ğ²$')or a_:match('ĞµĞ²$')or a_:match('Ñ‘Ğ²$')or a_:match('Ğ¸Ğ½$')then t=aU and a_..'Ğ°'or a_ end
local cH=t:match('^(.*)ÑĞºĞ¸Ğ¹$')or t:match('^(.*)ÑĞºĞ°Ñ$')if cH then t=cH..(aU and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return t
end
n.surname=cu
local function bP()local f=a.person;return f.housing~='none'and f.homeCid==B.S(a.hero)and B.S(a.hero)or nil end
function n.together()return n.p and n.p.st>=2 and n.p.cid==B.S(a.hero)end
local function bH()local N={};for u,c in ipairs(n.kids)do if not c.away then N[#N+1]=c end end;return N end
n.atHome=bH
R.ext.love=function(u,s)if n.p then n.p.love=S(n.p.love+s,0,100);return b('Ğ‘ ')..(s>0 and'+'or'')..s..'.'end end
R.ext.bond=function(u,s,k)local c=n.kids[k.k or 0];if c then c.bond=S(c.bond+s,0,100);return c.n..b('&ÏDI')..(s>0 and'+'or'')..s..'.'end end
R.ext.kidcraft=function(u,s,k)local c=n.kids[k.k or 0];if c then c.craft=s end end
R.ext.kidedu=function(u,s,k)local c=n.kids[k.k or 0];if c then c.edu=H(c.edu or 1,s)end end
R.ext.away=function(u,u,k)local c=n.kids[k.k or 0];if c then c.away=true end end
function n.canCourt(aw)local f=a.person
return not n.p and aw.trust>=45 and av.age(f)>=18 and math.abs(aw.age-av.age(f))<=20
end
function n.court(aw)local f=a.person
if not n.canCourt(aw)then return false end
if f.cash<4 then a.err=b('øANRwÁ]ÌÔ$4.');return false end
if not a.Week.spend(120)then return false end
return D.tx(function()f.cash=f.cash-4
local ax=ac(100)<=20+aw.trust/2+(f.stats[5]or 5)*4-(av.trait(f,'scar')and 8 or 0)if not ax then
R.ext.tr(f,-4,{n=aw.name})a.Social.lastLine=c8({'{n} Vß&ûĞœhRBjHÀDIÙuBçVßıHşzAùPFN Zñ'},{n=aw.name})
f.mood=S((f.mood or 60)-6,0,100)return true
end
n.p={n=aw.name,f=aw.fem,cid=aw.cid,by=a.year-aw.age,role=aw.role,craft=aw.craftId,love=35,st=1,seen=P()}a.log(b('÷'),aw.name..b('&ğwCÓOñ'))R.push('love_first',{n=aw.name:match('^%S+')or aw.name,f=aw.fem,c=aw.cid})
a.screen='scene'return true
end)end
local function ch(d7)local e=n.p
if not e then return end
local q=e.n
n.p,n.due,n.want=nil,nil,false
for u,r in ipairs(aS.contacts)do if r.name==q then r.trust=aa(r.trust or 14,25)end end
a.log(b('÷'),q..': '..d7)
end
local function cG(aU,bj,ab)local z,G=a.day,a.current()local c={n=ab,f=aU,b=P()-bj*365,by=a.year-bj,m=G,d=aa(z,28),bond=bj>0 and 35 or 60,done=bj,edu=1}n.kids[#n.kids+1]=c
n.due,n.want=nil,false
a.log(b('÷'),b('ö ôCğIÉI')..ab..'.')
return#n.kids
end
local function c3(aU,i)return am((aU and dn or dq)[(i-1)%8+1])end
local function cX(aU,cY)for i=0,7 do
local q,cx=c3(aU,cY+i),false
for u,c in ipairs(n.kids)do cx=cx or c.n==q end
if not cx then return q end
end
return c3(aU,cY)
end
local function eg()return{{{'Ğ“ŞI^Ïù^t$40'},function(f,k)if f.cash<40 then a.err=b('ø $40.');return false end
n.p.st=3
for u,r in ipairs(aS.contacts)do if r.cid==B.S(a.hero)then r.trust=S((r.trust or 14)+6,0,100)end end
return R.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},k)end,{'Ğ“ÒOD ÌéÙPFÁÿABÁêL@ÃFG]YBï^G.'}},
{{'èÃQßRwÁ]t$5'},function(f,k)if f.cash<5 then a.err=b('ø $5.');return false end
n.p.st=3
return R.fx(f,{cash=-5,mood=18,stress=-12,love=14},k)end,{'Ğ§UOuodÆ@FhğsMBB×HóZ]LM È]zæ.'}},
{{'Ğ•ÿÁ '},{love=-8},{'ûĞ¥jFâ€” =iK{n}Hâ€” Ğ¯ {P|P} ÊBJı.'}},}end
R.add({love_first={must=true,t={'ö Á'},x={'öRB*äFAòÌÃFWA@BÑ„YiH{n} JToÖEj {c}FEVDE*ÜCJ~BEZFàESßHøArOÄhKÆÿQß.'},
o={{{'ÀGXìEò'},{love=8,mood=14,stress=-10},{'ûşEpJıFâ€” TMBdÈHØAEïCàX.'}},{{'èTÊECÁFTuÉ'},{love=12,stress=-6},{'{n} îÖBhfXKËH÷ÒCzUCTMİI]Áæ.'}},
{{'Ğ '},{love=10,mood=16},{'÷ZG LG@R]MWHödLMFTuV.'}}}},wedding={must=true,t={'÷'},x={'{n} DKr*B=ãSFhÈJo&ûĞœdÁ]TuôHşo^ÙuBYôFyáı.'},o=eg},
quarrel_money={t={'è=ã Ee'},x={'øAD[CVH{n} {SM|SM} AJp&ûĞ£ YqŞIhXSßHĞ¢dfIYFWEDK?ı'},
o={{{'÷ÉIBLSÊÉ'},{love=7,stress=4,craft={11,1}},{'øBrBVC[ËAyçG]MZ.'}},{{'úÊ$10 *Dw'},{cash=-10,love=10},{'{n} [AÕçÁKáîFWZGC{ŞM|ŞM} ERÅÁ.'}},
{{'Ğ¥ÌIòõ'},{love=-14,stress=-4,mood=-8},{'şòIfM@HĞ§OIëİIwÁFÔ[ä.'}}}},quarrel_time={t={'Ğ¢~hoÖÕá'},x={'Ğ£ÚDRZG^JH{n} YÜoÖàEÙPWHûĞ¯ hEsHĞ¯ EZFÄJ=ioõ qw]MZı.'},
o={{{'úDQípAÕá'},{love=14,stress=-10,energy=10},{'Ğ¦P^eIOàEhî@İHĞ­ÄBEäDô.'}},{{'úÑŠOFJBàEJf'},{love=2,stress=3},{'{n} æoVHøEMÄÁ CLÎ@B*õuLMñ'}},
{{'ûø ı'},{love=-12,mood=-5},{'Ğ˜ JÓFhYMH÷ÍB[AEU.'}}}},partner_ill={t={'Ğ–'},x={'{n} {p[P|p[P}&È ãFK+LHû÷EÆÁıFâ€” =iK{|Y} BGÖäå.'},
o={{{'óÊJAt$9'},{cash=-9,love=12},{'öJ ÆÃM LGæFrBoqÕ.'}},{{'÷VIUäBÒ'},{energy=-28,stress=8,love=15,craft={12,1}},{'øAVõ UI MHödZCÌÏF.'}},
{{'óYŞßFÄÆÁ'},{love=-15,mood=-6},{'ÀGHøE{n} {pLO|pLOË}FÄëU@RXH÷İsT.'}}}},partner_offer={t={'Ğ¥jCÉ'},x={'{n} NKÃÒ&=KçéáDNåõFeBjFÔğ×^Îù *z]WùCDJÇHûĞ¯ hLsFÎBTı.'},
o={{{'ûóÛF~Jõı'},{cash=26,love=4,stress=8},{'ĞœÎùRd@B*TCBÃáHÀÃABñ'}},{{'ûúı'},{love=8,mood=6},{'ÀÃELoÔ*PæCäDH{n} {fP|fP} *O I[F]YÕ.'}},
{{'ûĞ  {|}ı'},{love=-7,cash=14},{'{n} {Å@|Å@}HøEwÆq hEJf.'}}}},partner_day={t={'ØÙ~Q'},x={'øAD[CQNIBCH{n} {Y@ß|Y@} BfiKqNÎ&LOCB×FTW^àX~e?'},
o={{{'şDÊLÓGut$7'},{cash=-7,love=14,mood=10},{'Ğ£MHó&ÑÄ eFWA×Rğ×CLã@Ã.'}},{{'Ğ§ÉÔëQßFÄpÏ'},{love=5,mood=4},{'ûĞ¯ ZC{p|pË}Fâ€” Áí{n}Hâ€” ÀGDEpfPİIı.'}},
{{'ûşeILæ?ı'},{love=-6,mood=3},{'÷BpÏHúrLZRÁ-ÙBpBUo.'}}}},leaving={must=true,t={'ÀçRMT'},quiet=true,x={'Ğ§ôXÚDKròHûĞ¯ hõFâ€” =iK{n}Hâ€” ÀGDEÎIÓÔOWEVHşCWAdÕáı.'},
o={{{'ÀGìDQß'},function(f,k)if n.p and ac(100)<=40+(f.stats[5]or 5)*4 then n.p.love=32;n.p.seen=P();return b('Ğ§ôXRNÌí*TÑ„HĞ­ÄLîsO^JFBdÈAÑÄYVñ')end
ch(b('d[ChÉñ'));f.mood=H(0,(f.mood or 50)-25);f.stress=S((f.stress or 0)+18,0,100)return b('şòIpÜËIHĞ¢upÜoõFWAÅU.')end},
{{'óÒIÕ+DBôX'},function(f,k)ch(b('JDMÃIL-ÈG.'));f.mood=H(0,(f.mood or 50)-15)return b('øAçùBd=ã@BELXHóÛ R=Å.')end}}},
expecting={must=true,t={'øqÖ['},x={'{n} NÁKorzrB=iKhJHü İeB@BRÎ+FJ ÿÁ SVFÔyÕCZÔç+KU.'},
o={{{'úŞIBÙùÊ*å+'},{love=14,mood=22,stress=-8},{'÷İsBOrLDMHödLDMByfV.'}},{{'÷JráDNìWP'},{love=10,energy=-12,craft={4,4}},{'ü[PITäVíIHĞ—QEÅT.'}},
{{'ÀiQßFÄDJU'},{love=12,stress=-6},{'ûĞœhZıFâ€” =iK{n}HöwÁ]Şíàñ'}}}},born={must=true,t={'Ğ˜'},x={'øFP^WiÕFïCBAòõHóZ]iFÙW^NSFÄ{à|Á} J@Bh=ÅHúDMİIëÊ.'},
o=function(u,k)local N={}for i=0,1 do
local q=cX(k.f,(k.i or 1)+i*3)N[#N+1]={{q,q},function(f)cG(k.f,0,q);f.mood=S((f.mood or 60)+25,0,100);if n.p then n.p.love=S(n.p.love+10,0,100)end;return b('Ğ¢ğIyÕCÉI')..q..b('H÷ÊyÏ^X OÄhV.')end}
end
return N
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şÏÇ^WiÕFPÛÇCGQFoùÊ ËH{n}F{m} VFhfiK*oqYGU&{|Y} OKzÇ^Gw BNSES.'},
o={{{'ÀXÊDzeKBQ'},function(f,k)if f.cash<25 then a.err=b('øAáBBXrÌÔ$25.');return false end
f.cash=f.cash-25
local i=cG(k.f,k.m,k.n);n.kids[i].craft=6
f.mood=S((f.mood or 60)+18,0,100)return c8({'Ğ§NÛ äqGw LMHĞ§NÛ A{n} {Æ@|Æ@}&ûĞ RqÕAÉIP?ı Ğ‘áBBXAÈÃIy$25.'},k)end},
{{'Ğ£:RdÿÁ hZ×'},{stress=5},{'ÀGw AU^DÌ ELHödhÈNÌÃ.'}}}},k1={t={'À '},x={'{n} DSFNIAorÙOÌFfiK*ÔBz fTÖzå.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§VCABoBzæHóZ]ÿÁ J oùQ.'}},{{'şÊÕB{Ò|Ò}'},{bond=5,mood=12},{'{n} {ÕÁ|ÕË} E*B{Ó@|Ó@} E+rËÕõ&ÒÁ.'}}}},
k3={t={'øU^TP'},x={'{n} iKB=ÁKoqhEOFAÆDEiWHşEAMWFEJAÿÁ Mñ'},
o={{{'Ğ‘ÊAJ]t$10'},{cash=-10,bond=8,energy=-14},{'öJ ëMéMÄLò HĞ£P.'}},{{'şÊTDE æ'},function(f,k)if(f.meds or 0)<1 then a.err=b('Ğ›TDAV.');return false end;f.meds=f.meds-1;return R.fx(f,{bond=8,stress=6},k)end,{'ü JVr{n} {Æ@|Æ@} EpJHĞ›RÆq*Vñ'}},{{'úÊä]BhQ'},{energy=-30,stress=14,bond=10},{'Ğ¢BUHøAVÁõ {n} {Ì|ÌË} Rq*FBdhP@ÃIEL.'}}}},
k5={t={'À'},x={'ûóôr[ùChÓV? óôr~GáV? óôrrYqME+?ı {n} pÓÁKjRÆ= AÈs B*T^ÁKfV.'},
o={{{'úÊ*'},{bond=10,energy=-8,kidedu=1},{'øAiùÊwÒRdBpMÃ.'}},{{'ÀiÊÇCfV'},{bond=9,mood=8},{'Ğ¢ğIíÏùAYVFÄ[ùCëWU.'}},{{'ûöJDFYı'},{bond=-5},{'{n} {Á|Ë} JÊrİsHúBfMBfU.'}}}},
k7={t={'Ğ¨'},x={'{n} {×G|×GË} R zHĞ£SPITM&iÑ„PY~ÕTFfBBOBÈßé$8HĞ˜BDILÒÖÕáFUCÙuÍõ.'},
o={{{'÷ÈJIyWrt$8'},{cash=-8,bond=6,kidedu=2},{'ö ğ×^eI{n} {ëÁ|ëË} Û fU&{fM|fM} ZFrWEh.'}},{{'Ğ£ìÕAEJ'},{energy=-16,bond=12,kidedu=2},{'Ğ‘d@BEVHÀNwCî=EEûZı.'}},{{'ÀDILÒÖED'},{bond=-4,cash=4},{'{n} ÙTÖXrBfiKîs ôFÄÁKqOT.'}}}},
k9={t={'Ğ  '},x={'Ğ—A^r{g} Z-ÄåSHûúÚ]AU^LÁHúÚLBhÉHúÚÖDjSıHÀÁéÑÄÅ~ÉR fU.'},
o={{{'ú'},{bond=14,mood=10,cash=-3},{'ÀAYMBĞ“+JHúÚSíå.'}},{{'øBrj^w'},{bond=2,energy=-5},{'{n} XKu+rT^eHĞ“+JRGqBÍÖFÄLO.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢B~ÇHö]hQMEÓCûLôı.'}}}},
k11={t={'Ğ§ '},x={'÷=OuëÁ {v} AHÀ[Y~zêFWeEJSFA{|Y} fiKhUQFAR=.'},
o={{{'öÉCfJfÊr=OT'},{bond=12,energy=-14,trust=4},{'üRNr=Ou{|} YMRRsG.'}},{{'ØQì$4 BL=ãS'},{cash=-4,bond=6},{'öOİ&BB~İsW^wæFWZJ~[V.'}},{{'ø'},{bond=-10,stress=4},{'{n} [Ch{LMß|LM}HĞ­ÄhXÔBÄFÄûh{J|JË}ı.'}}}},
k13={t={'ûödOàEhLOáVı'},x={'şòIpÜÙFA+^HøAòBáT&ûøCXSıH{n} {×G|×GË} AXÔVEBğIDÎVßR^.'},
o={{{'ÀXÌIL òIÌõ pÃå'},{bond=10,mood=8},{'Ğ§NÛ äqpÃêòÌËIqÃJeÇBTBBiW.'}},{{'úçìyLW'},{bond=4},{'ü ïr{n} {×P|×Ë} {|á} B{TM|TM}&ûĞ¨AOàı.'}},{{'÷ŞIòIqVP'},{bond=-12,craft={4,1}},{'Ğ¢ğI+KòBB+KJ=J.'}}}},
k15={t={'ü '},x={'{n} DKRBXUEGçHûĞœhLAÅQHĞ£SPIMSFáDN =ÁFA~hYõHĞ¢dTu{×J|×J}?ı'},
o={{{'Ğ£SíMCt$45'},{cash=-45,bond=10,kidedu=3},{'ÀÃA @ÿAëXKEsHö TÕ]ÆAEoeñ'}},{{'öŞIywÁ ÅÎ'},function(f,k)
local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
local c=n.kids[k.k or 0];if c then c.craft,c.lv=aQ,H(12,M(aE*0.5))end
return R.fx(f,{bond=12,energy=-8},k)end,{'ÀNo~JfA×AiwHödLç@BÁ *UCÉ.'}},
{{'û÷ ı'},{bond=8,kidcraft=15},{'{n} +Íõ {X@|X@} [äFALZ]{TM|TM}&ûĞ‘rÃÊyVı.'}}}},k18={t={'Ğ§ôXÚrò'},x={'{n} {@|@}RÿHĞœMFÔOrBZK^Gwu{|Ë}HûĞ¯ rÃQHÀJÓı.'},
o={{{'şÊ$30 *j'},{cash=-30,bond=14,away=1,mood=-4},{'óÛ ÁHödÿÁ [EáMFïCÆDEáÑ„z.'}},{{'úŞIBfDS'},{bond=8,away=1,mood=-6},{'şADMEîÔä.'}},{{'óÆìDQíÕ'},{bond=-2,mood=4},{'{n} {DMß|DM}HĞ§ôXÚDKL GQõFÈJÇ.'}}}},
k_letter={t={'À  {g}'},x={'óNuDMRGîH{n} ÖEJfFEWQCRÕ]*EBrDGuJoVFjdB×.'},
o={{{'úVìÏÇ]ÃÒ'},{bond=8,stress=-8},{'ödfPBYÃÊBDGæHöEÉIDJOù.'}},{{'ÀİÊ$10'},{cash=-10,bond=7},{'Ğ§NÛ Îù eBòÌÃ&ûüBCMZı.'}},{{'óÊyD'},{bond=10,mood=14,energy=-5},{'{n} {ëM|ëM} *A~B{LO|LOË}RÁFÄiP.'}}}},
k_help={t={'óÒÿIKV'},x={'{n} ËÁK*D[ WòHûĞ¢d{W@|W@} eRİôYùÊVHøCLı.'},o={{{'À'},{cash=24,bond=4,mood=8},{'ÀiOÊTMİIz+F]ÓQ.'}},{{'öŞIZE*ä'},{cash=4,bond=9,mood=10},{'Ğ§^@BELU.'}}}},
kin_ill={t={'Ğ¢PàJA Õá'},x={'û{n} [VH÷JoÖEıHöJéjC{c} NÁKeBğÁ.'},o={{{'ÀİÊ$20 *Jä'},function(f,k)if f.cash<20 then a.err=b('ø $20.');return false end;f.cash=f.cash-20;n.cure(k.n,92);f.mood=S((f.mood or 60)+4,0,100)end,{'Ğ§NÛ +Íõ ëAfÜT&{n} ïC{zVß|zVß} RJHĞ—YSFìV.'}},
{{'ÀİÊTDw'},function(f,k)if(f.meds or 0)<1 then a.err=b('Ğ›TDAV.');return false end;f.meds=f.meds-1;n.cure(k.n,80)end,{'ÀİêAVCHödSMBT.'}},
{{'øÃQFÄësVCLZ'},function(f,k)n.cure(k.n,55);f.stress=S((f.stress or 0)+10,0,100)end,{'ûóZı jCî=HĞ¢[EÏUñ'}}}},kin_parcel={t={'Àİê Õá'},x={'Ğ¯ÿFÈS^TõH{n} {L@|L@}ReFpÇCUBBpÃå&ûøİFhÑWUHĞœdhsÇı.'},
o={{{'øVIUBJ'},{rations=2,mood=14,stress=-8},{'úÚÏ+CzHĞ¢ChoV.'}},{{'úJìyfÖ$8 BÃÒ'},{rations=2,cash=-8,mood=16,stress=-10},{'şeB{n} {ŞM|ŞM}FAÃE{SM|SM} İs.'}}}},
kin_help={t={'şAÆ@IÜ'},x={'{n} ÖXGFBÑÄYDJoVHö WùCëÃT&ûĞ¢ DKGÔLNs+FÙuÄÁ jı.'},
o={{{'ÀİÊ$12 *Gõ'},{cash=-12,mood=10},{'Ğ¢ ğI{r+|r+Á} L ùV.'}},{{'óÆìİs^LÒ'},{energy=-5,stress=3},{'óOBAN BïHĞ£R]LZ]ëLŞ.'}}}},
kin_dead={must=true,t={'Ğ§ÁY~JT'},x={'{n}HÀÃEëEqLÓOôFTRÁRUHö WòCK=ùAKçGEMZ:RdJBõFWABMeæ.'},
o={{{'óÊÆDSít$10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ Ò@dDE[CõFôRdMHü^JTM Z-ÄwÁ.'}},{{'ØIrÎ'},{mood=-16,stress=4},{'÷AãPAGUFEWù.'}}}},
kin_house={must=true,t={'üõ  '},quiet=true,x={'Ğ XSP^[CVHøfiéjC{c} ğsM õ&Õ]ğIoHöÌB+KÙuFZEOÄh×XKYDÅ.'},
o={{{'úçìÕ]'},function(f,k)Z.addProp(k.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'øAWßCfVBoàEGçHÀİséYùÊV.'}},{{'ÀGÊBŞIe'},function(f)f.cash=f.cash+120;f.mood=H(0,(f.mood or 60)-8);return'+$120'end,{'óåQPIÈÿM hzìõ.'}}}},
})function n.cure(q,dE)for u,c in ipairs(n.kin)do if c.n==q then c.sick=ac(100)>dE and P()+20+ac(30)or nil end end
end
function n.weekCost()local r=0
for u,c in ipairs(bH())do local k=n.kidAge(c);r=r+(k<7 and 2 or k<16 and 3 or 1)end
return r
end
function n.weekIncome()
local e=n.p
if not e or e.st<2 then return 0 end
local cM=false
for u,c in ipairs(bH())do if n.kidAge(c)<3 then cM=true end end
local ed=ad.meanWeeklyWage(B.Cities()[e.cid])or 20
return cM and 0 or H(1,as(ed*0.2))end
local dt={1,3,5,7,9,11,13,15,18}
local du={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bt(f,an)if not f.alive then return end
local e=n.p
local bm,c0=n.weekCost(),n.weekIncome()f.cash=f.cash+c0
local cn=aa(f.cash,bm);f.cash=f.cash-cn
if an then an.family=(an.family or 0)+c0-cn end
if cn<bm then
for u,c in ipairs(bH())do c.bond=H(0,c.bond-3)end
if e then e.love=H(0,e.love-3)end
f.stress=S((f.stress or 0)+6,0,100)if an then an.note=b('şV]hQ@E*srBÈ.')end
end
if e then
local c_=P()-(e.seen or 0)local cK=e.cid~=B.S(a.hero)if c_>21 or(cK and c_>10)then e.love=H(0,e.love-(cK and 3 or 2))elseif e.st>=2 and e.love<90 then e.love=e.love+1 end
if e.love<=12 and R.push('leaving',{n=e.n:match('^%S+')or e.n,f=e.f,c=e.cid})then return end
if e.st==2 and e.love>=75 and not e.asked and n.together()and R.push('wedding',{n=e.n:match('^%S+')or e.n,f=e.f})then e.asked=P();return end
if e.asked and P()-e.asked>120 then e.asked=nil end
end
if n.due and P()>=n.due and(not e or n.together())then
n.due=nil
if R.push('born',{f=ac(2)==1,i=ac(8)})then return end
n.due=P()end
for i,c in ipairs(n.kids)do
local k=n.kidAge(c)for u,L in ipairs(dt)do
if k>=L and c.done<L and not c.away then
c.done=L
if k<=L+1 and R.push('k'..L,{n=c.n,f=c.f,k=i})then return end
end
end
end
if P()<n.gap then return end
local ae={}if n.together()then for u,t in ipairs(du)do ae[#ae+1]={t,{n=e.n:match('^%S+')or e.n,f=e.f}}end end
for i,c in ipairs(n.kids)do
if c.away and n.kidAge(c)>=18 then ae[#ae+1]={(c.bond>=60 and f.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=i}}end
end
for u,c in ipairs(n.kin)do
if not c.sick then
local aj=bl(c)>=62
ae[#ae+1]={aj and ac(2)==1 and'kin_ill'or ac(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=f.home}}end
end
if#ae>0 and ac(3)==1 then
local T=ae[ac(#ae)]if T[1]~=n.last and R.push(T[1],T[2])then n.last=T[1];n.gap=P()+26+ac(24)end
end
end
local function dZ(f)local e=n.p
if e and n.want and not n.due and n.together()and e.love>=50 and(e.f and true or false)~=(f.sex==2)then
if H(e.f and bl(e)or 0,f.sex==2 and av.age(f)or 0)<45 and ac(4)==1 then
n.due=P()+250+ac(25);n.want=false
R.push('expecting',{n=e.n:match('^%S+')or e.n,f=e.f})end
end
for i=#n.kin,1,-1 do
local c=n.kin[i]local k=bl(c)if(c.sick and P()>=c.sick)or(k>=70 and ac(1000)<=(k-66)*2)then
if not R.push('kin_dead',{n=c.n,f=c.f,c=f.home})then break end
table.remove(n.kin,i)
if#n.kin==0 then
f.noKin=true
R.push('kin_house',{c=f.home})Z.syncHousing()end
break
end
end
end
function n.heirs()local N={}for i,c in ipairs(n.kids)do if n.kidAge(c)>=1 then N[#N+1]=i end end
table.sort(N,function(k,v)return n.kids[k].b<n.kids[v].b end)
return N
end
function n.continueAs(i)local aj,c=a.person,n.kids[i]if not aj or aj.alive or not c then return false end
return D.tx(function()local bU=H(0,16*365+4-(P()-c.b))local bj=M(bU/365)if bU>0 then
local ej=a.year
local z,G,g=a.future(bU)
a.day=z;a.date(G);a.year=g;a.elapsed=P()+bU
for ek=ej+1,g do D.emit('year_end',ek)end
end
local bK=n.kidAge(c)local t={}for Q=1,6 do t[Q]=S(M(((aj.stats or{})[Q]or 5)/2+2.5)+ac(3)-2,2,9)end
local cQ={}if c.craft then cQ[c.craft]=c.lv or 14 end
local f={name=c.n..' '..cu(aj.name,c.f),sex=c.f and 2 or 1,age=bK,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=t,home=aj.homeCid and aj.homeCid>0 and aj.homeCid or aj.home,startCid=B.S(a.hero)or aj.home,familyTier=aj.cash>=400 and 3 or aj.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=H(6,M(aj.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=H(1,aj.bagType or 1),tent=aj.tent,skills={work=10,nav=10,drive=0,count=t[4]*4},crafts=cQ,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local a1,dQ,dB,cS=Z.ownedHome,Z.flats,Z.bag,a.Under and a.Under.deadNpcs
for u,q in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local G=D.mods[q]if G then
if G.reset then G.reset()elseif G.unpack then G.unpack(nil)end
if G.setExtra then G.setExtra({})end
end
end
Z.ownedHome,Z.flats,Z.bag=a1,dQ,dB
if cS then a.Under.deadNpcs=cS end
for u,r in ipairs(aS.contacts)do r.trust=H(12,M((r.trust or 14)*0.5))end
local a9,e={},n.p
if e and a.year-e.by<80 then a9[1]={n=e.n,f=e.f,by=e.by};f.noKin=false;f.home=e.cid end
for Q,h in ipairs(n.kids)do
if Q~=i then local r=aS.addContact(h.n..' '..cu(aj.name,h.f),h.f and b('')or b(''),f.home,0);r.trust=S(40+M(h.bond/3),40,80)end
end
local dT=n.gen+1
n.p,n.kids,n.kin,n.due,n.want,n.gap,n.gen=nil,{},a9,nil,false,P()+30,dT
R.q={}a.person=f
local L=f.home
if B.Cities()[L]and not B.Cities()[L].ghost then a.hero=B.cityHex(L)end
f.start=a.hero;f.startCid=B.S(a.hero)or L
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
B.updateRoutes()Z.syncHousing()if a.Past then
a.Past.before={{c.by,b('Ğ XSP&')..aj.name..b('HşVDEÆEyÑZ]CÕñ')},{a.year,b('øîsDw&')..a.dollars(f.cash)..b('F@Á BÍAô.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('øMEÒDŞPU^BLîCGSP&')..aj.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(f.startCid,6)end
a.log(b('ø=CLWO'),f.name..b(', ')..bK..b(' HĞ–IÆ[Vß.')..(bj>0 and b(' ÀGEV&')..bj..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',f.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local dw={{'DÅäVÎ'},{'Á '},{' '}}local function d3(f,e)local ai=B.S(a.hero)==e.cid
local cr={}local function F(m,aV)cr[#cr+1]={m,aV}end
F(b('öNRwÁ]t2 F$3'),function()if not ai then a.err=e.n..b(' ÁKyjC')..B.title(B.Cities()[e.cid])..'.';return end
if e.day==P()then a.err=b('÷àXRdïCÆPBNRÉñ');return end
if f.cash<3 then a.err=b('ø $3.');return end
if not a.Week.spend(120)then return end
D.tx(function()f.cash=f.cash-3;e.day,e.seen=P(),P();e.love=S(e.love+5,0,100);f.mood=S((f.mood or 60)+8,0,100);f.stress=H(0,(f.stress or 0)-10)end)
a.err=b('Ğ¥ . Ğ‘ +5.')end)F(ai and b('ÀXGut$8FJé+Íõ')or b('ÀÃEqLÓW]t$8'),function()if(e.gift or-9)>P()-7 then a.err=b('ÀXGuïC *ÑZ^+Íñ');return end
if f.cash<8 then a.err=b('ø $8.');return end
D.tx(function()f.cash=f.cash-8;e.gift,e.seen=P(),P();e.love=S(e.love+8,0,100)end)a.err=b('Ğ‘ +8.')end)if e.st==1 then
F(b('Ğ–ìÉ'),function()
if not ai or not bP()then a.err=b('øïÔ@ÁéXU]jñ');return end
if f.housing=='rent'and Z.lease and Z.lease.kind=='dorm'then a.err=b('ö ÈÿSBwÁ]hLPŞ.');return end
if e.love<60 then a.err=b('èU&Ì*ÏDI60.');return end
D.tx(function()e.st=2;e.love=S(e.love+6,0,100);a.log(b('÷'),e.n..b('&ğIÁRÉñ'))end)end)
else
if not ai and bP()then
F(b('óÊğÊõÓ'),function()if e.love<50 then a.err=b('øï*ÏDI50.');return end
if f.cash<15 then a.err=b('ÀNÛ DK$15.');return end
D.tx(function()f.cash=f.cash-15;e.cid=B.S(a.hero);e.love=e.love-5;e.seen=P();a.log(b('÷'),b('÷ô~ğMAyj ')..B.title(B.Cities()[e.cid])..'.')end)end)end
if(e.f and true or false)~=(f.sex==2)then
F(n.due and b('Ğ–Á Á')or n.want and b('Ğ¥f]ÅÁT&Ó')or b('Ğ¥f]ÅÁT&V'),function()if n.due then a.err=b('úDMİI+Í&')..H(1,M((n.due-P())/7));return end
D.tx(function()n.want=not n.want end)end)end
end
F(b('èDQß'),function()a.confirm(b('èDQß?'),b('öNÌIÑÄÖPHşVBçÌíR.'),function()D.tx(function()ch(b('JDMÃ.'))end);a.screen='family'end,b('èDQß'))
end)return cr
end
local function dI()local f=a.person
a.header(b('÷'),n.gen>1 and b('LWOC')..n.gen or nil)local g,e=72,n.p
if e then
a.card(8,g,88,94);a.Face.who(11,g+5,0.8,{name=e.n,fem=e.f or false,age=bl(e),cid=e.cid},e.love>=70 and 1 or e.love<30 and 2 or nil)
a.bold(106,g+4,e.n..', '..bl(e),360,22)a.text(106,g+34,am(dw[e.st]),360,17)a.text(106,g+60,b('Ğ‘ ')..e.love,130,17);a.box(240,g+64,226,12);a.ink(242,g+66,M(222*S(e.love,0,100)/100),8)g=g+102
for u,A in ipairs(d3(f,e))do a.btn(8,g,464,48,A[1],A[2]);g=g+54 end
else
g=a.wrap(b('ÀdLêVHüA=NCÕD+K45FyJ=ãCqP=W]LSíûóÊ*ÓOı.'),g,444,24)+8
end
a.line(14,g+2,466,g+2);g=g+10
local q=#n.kids
local co=H(1,M((570-g)/56))local k,v=a.pager(650,q,aa(co,5))for i=k,v do
local c=n.kids[i]a.card(8,g,464,50,function()n.sel=i;a.screen='kid'end)a.Face.draw(12,g+2,0.41,a.Face.kid(c),n.kidAge(c))a.bold(62,g+13,c.n..', '..n.kidAge(c),146,20)
a.text(210,g+15,c.away and b('ÁKfÍU')or b(''),130,16)a.box(346,g+18,90,12);a.ink(348,g+20,M(86*c.bond/100),8)a.bold(446,g+8,'â€º',22,28)g=g+56
end
local a9={}for u,c in ipairs(n.kin)do a9[#a9+1]=c.n..' ('..bl(c)..')'end
if q==0 then g=a.wrap(#a9>0 and b('Ğ XSP&')..table.concat(a9,', ')..'.'or b('Ğ XSP^ïCV.'),g,444,22)+4 end
local m=B.city(a.hero)if m and(m.class or 1)>=2 and q<5 and(bP()and(f.housing=='own'or(e and e.st>=2)))then
a.btn(8,aa(g,592),464,50,b('öŞIÅÁê ëõÙ'),function()if n.adoptDay and P()-n.adoptDay<30 then a.err=b('ö ëõK=KhäÿCJAyÎù.');return end
local o=ac(2)==1
D.tx(function()n.adoptDay=P();R.push('adopt',{n=cX(o,ac(8)),f=o,m=3+ac(6)})end)
if R.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local cC={{'SíÕá'},{'XKyW'},{'ÿ'},{'OòSV'}}local function dL()local f,c=a.person,n.kids[n.sel]
if not c then a.screen='family';return end
local k=n.kidAge(c)a.header(c.n..', '..k,(c.f and b(' ')or b('G@í'))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),k,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,b('Ğ‘ ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,M(326*S(c.bond,0,100)/100),8)local g=a.wrapAt((k<7 and b('óêÁ O&TFÉOùFî=.')or b('Ğ£Á: ')..am(cC[c.edu or 1])..'.')
..(c.craft and' '..b('Ğ¢+KuÍ&')..av.craftName(c.craft)..'.'or'')..b(' Ğ•îBoAIpWSßFÒÔÆ[ìrAÑZEP=T.'),136,124,330,24)+16
g=H(g,212)if c.away then
a.btn(8,g,464,62,b('øÃÊÃEt30 '),function()if(c.day or-9)>P()-7 then a.err=b('ÀÃEïCy.');return end
if not a.Week.spend(30)then return end
D.tx(function()c.day=P();c.bond=S(c.bond+4,0,100)end)
a.err=b('Ğ‘ +4.')end)else
local function di(cj,cV,aV)return function()if not bP()then a.err=b('şVBÕáFA×éjñ');return end
if c.day==P()then a.err=b('øAàX~QS&ÊLJ.');return end
if f.energy<cV+5 then a.err=b('øCQÖXGD.');return end
if not a.Week.spend(cj)then return end
D.tx(function()c.day=P();f.energy=f.energy-cV;aV()end)end
end
a.btn(8,g,464,62,k<10 and b('Ğ˜ Â· 1 ')or b('óŞIBL=ãìt1 '),di(60,4,function()c.bond=S(c.bond+4,0,100);f.stress=H(0,(f.stress or 0)-8);f.mood=S((f.mood or 60)+6,0,100);a.err=b('Ğ‘ +4,  -8.')end))
if k>=8 then
a.btn(8,g+70,464,62,b('Ğ£ìwôrÅÎrt2 '),di(120,10,function()local aQ,aE=8,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
if c.craft~=aQ then c.craft,c.lv=aQ,0 end
c.lv=aa(H(5,M(aE*0.7)),(c.lv or 0)+1);c.bond=S(c.bond+2,0,100)
a.err=av.craftName(aQ)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function dJ()local f=a.person
if not f or f.alive then a.screen='place';return end
a.header(b('üÄÆ[S'))local g=a.wrap(b('şFÍEBÿBçÌíôFeBA×V]LjÚZHş[F[UDIBÉE*JfCKÉCqÆ^õHĞ•îBÅÁUuMFÆKXFLêôrhÃLOí16.'),92,444,26)+14
for q,i in ipairs(n.heirs())do
if q<=5 then
local c=n.kids[i]a.card(8,g,464,70,function()n.continueAs(i)end)a.bold(20,g+9,c.n..', '..n.kidAge(c),400,22)a.text(20,g+40,am(cC[c.edu or 1])..(c.craft and' Â· '..av.craftName(c.craft)or'')..b(' tÏDI')..c.bond,410,17)
a.bold(446,g+18,'â€º',22,28)g=g+78
end
end
a.btn(8,706,464,58,b('ø'),a.go('bio_end'))end
local function aX()n.p,n.kids,n.kin,n.want,n.due,n.gap,n.gen,n.sel,n.last,n.adoptDay,n.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function n.begin(f)aX()R.rng=1+(a.seed*7+11)%99991
if f.noKin then return end
local bK=av.age(f)for i,o in ipairs({true,false})do
local k=bK+19+ac(14)if k<78 and not(f.noDad and not o)then n.kin[#n.kin+1]={n=o and b('Ğœ')or b('úù'),f=o,by=a.year-k}end
end
end
D.reg('family',{reset=aX,week_end=bt,day_step=function(f)local G=a.current()if n.mon~=G then if n.mon then dZ(f)end;n.mon=G end
end,extra=function()return{p=n.p,k=n.kids,o=n.kin,w=n.want,d=n.due,g=n.gap,n=n.gen,l=n.last,a=n.adoptDay,m=n.mon}end,
setExtra=function(j)aX()n.p,n.kids,n.kin,n.want,n.due=j.p,j.k or{},j.o or{},j.w or false,j.d
n.gap,n.gen,n.last,n.adoptDay,n.mon=j.g or(a.elapsed or 0)+20,j.n or 1,j.l,j.a,j.m
if not j.o and a.person and(a.elapsed or 0)>0 then n.begin(a.person)end
end,deal_cards=function(cN)local e,q=n.p,#bH()cN[#cN+1]={b('÷: ')..(e and e.n..(q>0 and b('FV^Õá&')..q or'')or q>0 and b('V^Õá&')..q or#n.kin>0 and b('')or b('LêOW')),a.go('family')}
end,screens={family=dI,kid=dL,heir=dJ},})
end
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b=a.L
local B,av,Z,dx,R=a.World,a.Hero,a.Items,a.Store,a.Scene
if not R then return end
local ac=R.dice
local function am(s)return b(s[1],s[2])end
local x={gap=30,mon=nil,workDay=-1,free=300}a.Home=x
local b3={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'ú  '},16,{'qá~EI2 êy+ÍõéË=õ'}},
{'furn',{'ĞœPI~@ù='},22,{' ù +20%'}},{'power',{'Ğ­iÉw'},40,{'  :  +2  '},1900},{'pipes',{'öXÆX BoY'},46,{' +2  õ,  -1  '},1885},
}x.UP=b3
local b0,cD,dr=12,6,4
x.MAX_ROOMS=b0
local cE={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ü'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'NO^pJZuEoôrÅÎ'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ü'},36,{' +1  õ,  Ñ   '}},{'rent',{'ü ù'},26,{'@ù QKTõ +ÍõFEBLWU'}},
{'dorm',{'ü'},34,{'VCWæ&ÕXéLZAJA[FUqDÅ'}},{'shop',{'Ğœ'},70,{'eAL áFZEğ×^ÑÙ;é[]jCQK['},true},
{'plant',{'Ğ¦'},95,{'eAL ÆXDwFZEğ×^ÑÙ; &YDGOC-2'},true},{'bath',{'Ğ‘'},36,{'Nd-3 TRN; ZEğ×^ÑÙ'},true,nil,true},
{'garage',{'Ğ“'},55,{'ádhõFÅÒKwC; ZEğ×^ÑÙ'},true,1905,true},}x.ROOMS=cE
local bw={}for u,A in ipairs(cE)do bw[A[1]]=A end
function x.roomName(c)return c=='empty'and b('Àç~WQ')or am(bw[c][2])end
function x.total(l)local q=0;for u,o in ipairs(x.rooms(l))do q=q+#o end;return q end
function x.count(l,aJ)local q=0;for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if c==aJ then q=q+1 end end end;return q end
function x.shape(l)local m={};for c,o in ipairs(x.rooms(l))do m[c]=#o end;return m end
local function db(l)local A,ap=l.r,l.up
for u,c in ipairs({'bath','garage'})do
if ap[c]then
ap[c]=nil
local q,L=0,nil
for u,o in ipairs(A)do q=q+#o end
for r,s in ipairs(A[1])do if s=='empty'then L=r end end
if not L and q<b0 and#A[1]<cD then L=#A[1]+1 end
if not L then for u,d4 in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for r,s in ipairs(A[1])do if s==d4 then L=L or r end end end end
if L then A[1][L]=c end
end
end
end
function x.rooms(l,ct)if l.r then if l.up and(l.up.bath or l.up.garage)then db(l)end;return l.r end
local b_=a.Market
ct=ct or l.tp and b_ and b_.HOMES[l.tp]and b_.HOMES[l.tp][8][1]or{2,1}local aM,A={},{}for o,q in ipairs(ct)do A[o]={};for r=1,q do A[o][r]='empty';aM[#aM+1]={o,r}end end
local ap=l.up or{}local function a7(aJ)for u,de in ipairs({'empty','living','kitchen','bed'})do
if de=='bed'and aJ=='rent'then return end
for u,f in ipairs(aM)do if A[f[1]][f[2]]==de then A[f[1]][f[2]]=aJ;return end end
end
end
if#aM>1 then A[#A][#A[#A]]='bed';a7('kitchen');if#aM>2 then a7('living')end else A[1][1]='bed'end
for u,c in ipairs({'work','books','nursery','lodger'})do if ap[c]then a7(c=='lodger'and'rent'or c);ap[c]=nil end end
if ap.beds then for u,f in ipairs(aM)do A[f[1]][f[2]]='dorm'end;ap.beds=nil end
if l.mode=='beds'then l.mode='rooms'end
l.r=A
if l.up and(l.up.bath or l.up.garage)then db(l)end
return A
end
local a5={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function x.ownRooms(l)local q=0;for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if not a5[c]then q=q+1 end end end;return q end
function x.roomIncome(l,m)if not m or m.ghost then return 0 end
local ap,V=l.up or{},{}
for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do
if a5[c]then
local s=a5[c]if c=='shop'then s=s*(0.6+0.2*(m.class or 1))elseif c=='plant'then s=s*(ap.power and 1.2 or 0.8)else s=s*(ap.furn and 1.2 or 1)end
V[#V+1]=s
end
end end
table.sort(V,function(k,v)return k>v end)
local aC=0
for c,s in ipairs(V)do aC=aC+s*(c>6 and 0.7 or 1)end
if aC==0 then return 0 end
return H(1,as((Z.weeklyRoomRent(m)or 6)*aC*(0.5+0.06*l.cond)*(1+(ap.pipes and 0.12 or 0)+(ap.power and 0.08 or 0)+(ap.stove and 0.05 or 0))))end
local function cq(l,ar)
local f=a.person
if l.cond<4 then a.err=b('÷YMAÅÒ&DOCÕAOC4.');return false end
if f.cash<ar then a.err=b('øCQÖ')..a.dollars(ar-f.cash)..'.';return false end
return true
end
function x.setRoom(l,o,r,aJ)local W,z=x.rooms(l)[o],bw[aJ]if not W or not W[r]or not z or W[r]==aJ then return false end
if z[7]and not a.Market.hasYard(l)then a.err=b('ö oCÑÄhLDGS&Ìe w^Õ.');return false end
if z[6]and a.year<z[6]then a.err=b('Ğ­ZEÿÁ hëMHÀXSCE')..z[6]..b(' .');return false end
if z[5]and o>1 then a.err=b('Ğ­ÄÒÔZE*ğw]ÑÙñ');return false end
if a5[aJ]and not a5[W[r]]and not l.tenant and l==x.here()and x.ownRooms(l)<=1 then a.err=b('Ğ­ÄLîs~WQFCÁCd.');return false end
if not cq(l,z[3])then return false end
return D.tx(function()
local f=a.person
f.cash=f.cash-z[3];W[r]=aJ
f.mood=S((f.mood or 60)+3,0,100)return true
end)end
function x.allLet(l,aJ)local q=0
for u,o in ipairs(x.rooms(l))do for u,c in ipairs(o)do if not a5[c]then q=q+1 end end end
local ar=q*bw[aJ][3]return q,ar,function()
if not cq(l,ar)then return false end
return D.tx(function()a.person.cash=a.person.cash-ar
for u,o in ipairs(l.r)do for r,c in ipairs(o)do if not a5[c]then o[r]=aJ end end end
return true
end)end
end
function x.canAdd(l,o)local A=x.rooms(l)if not a.Market.hasYard(l)or x.total(l)>=b0 then return false end
if o==#A+1 then return o<=dr end
return A[o]~=nil and#A[o]<(o==1 and cD or#A[o-1])end
function x.addCost(d,o)return H(16,as((Z.homePrice(B.Cities()[d])or 300)*(o>1 and 0.19 or 0.22)))end
function x.addRoom(l,d,o)local ar=x.addCost(d,o)
if not x.canAdd(l,o)or not cq(l,ar)then return false end
return D.tx(function()a.person.cash=a.person.cash-ar
local A=x.rooms(l)A[o]=A[o]or{}A[o][#A[o]+1]='empty'l.f=(l.f or 1)+0.18
l.upkeep=(l.upkeep or 4)+1
a.log(b('ş'),(o>1 and b('ø=~WQAYòFàE')or b('ÀiDGêZoFWYK'))..x.total(l)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function x.upName(y,d)if y[1]=='stove'then return a.modernTown(d)and b('Ğ‘QÅBZO')or b('ø ')end
if y[1]=='garden'and a.modernTown(d)then return b('÷  ù')end
if y[1]=='power'and a.year>=1945 then return b('ø=~ÆXT')end
return am(y[2])end
function x.target()local d=B.S(a.hero)if not d then return nil end
for u,l in ipairs(Z.props(d))do if l==a.estate then return l,d end end
return x.here()
end
function x.here()local f,d=a.person,B.S(a.hero)local l=d and Z.ownedHome[d]if l and not l.tenant and f.housing=='own'then return l,d end
end
function x.has(l,c)return l~=nil and x.count(l,c)>0 end
local function at(l,c)return l and(l.up and l.up[c]or bw[c]and x.count(l,c)>0)end
local function df(f)local aQ,aE=4,0
for r,s in pairs(f.crafts or{})do if s>aE then aQ,aE=r,s end end
return aQ,aE
end
function x.buildKey(c)for i,y in ipairs(b3)do if y[1]==c then return x.build(i)end end end
function x.build(i)local y,f=b3[i],a.person
local l,d=x.target()
if not l or at(l,y[1])then return false end
if y[5]and a.year<y[5]then a.err=b('Ğ­ZEÿÁ hëMHÀXSCE')..y[5]..b(' .');return false end
if l.cond<4 then a.err=b('÷YMAÅÒ&DOCÕAOC4.');return false end
if f.cash<y[3]then a.err=b('øCQÖ')..a.dollars(y[3]-f.cash);return false end
return D.tx(function()f.cash=f.cash-y[3]l.up=l.up or{};l.up[y[1]]=1
f.mood=S((f.mood or 60)+8,0,100)a.log(b('ş'),x.upName(y,d)..b(': .'))
return true
end)end
function x.evening()local f=a.person
local l=x.here()if not at(l,'work')then return false end
if x.workDay==a.elapsed then a.err=b('øAàXRNçuwXe hV&f.');return false end
if f.energy<20 then a.err=b('øCQÖXGD.');return false end
if not a.Week.spend(180)then return false end
return D.tx(function()local r,aE=df(f)local c5=2+M(aE/12)+ac(2)x.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+c5
av.gainCraft(f,r,1)a.err=av.craftName(r)..': +$'..c5..b(',  +1')
return true
end)end
R.ext.cond=function(u,s)local l=x.here();if l then l.cond=S(l.cond+s,1,10);return b('ş ')..(s>0 and'+'or'')..s..'.'end end
R.add({leak={t={'ü'},x={'øõ qLZêMAğo~THü r ïCQÖ*TDõõFsEBorõõ zå.'},
o={{{'øŞIGPÿêt$14'},{cash=-14,cond=1},{'úÚYÁéÜC+EBåJÔÈÁ à.'}},{{'Ğ› '},function(f,k)local ax=ac(100)<=45+(f.crafts[4]or 0);return R.fx(f,ax and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},k)..(ax and b(' ÷! À.')or b(' ödD@ÃIDÅF]LÃ.'))end},{{'ÀXçìÿÁ XÔsG'},{cond=-1,stress=4},{'øõ oAJÖ*ÁJHĞœPX~XUÈJY.'}}}},
mice={t={'Ğœ'},x={'üZ-ÄÆÜ uqzL^Bç@ pÃr Á ZHÀEUä]ADU^îUFTuBfäõ.'},
o={{{'ØÉBWÙ'},{mood=8,stress=-4,cash=-2},{'üKLfP *F*oqBÁ QHøEBÏ.'}},{{'ØìÿP'},{energy=-12,craft={4,1}},{'şŞYùÊÿPHşoùQõRdç@B oO.'}}}},
wall={t={'Ğ§ÄAÈ'},x={'úBZÏFAL OBVdLWw^ÓUDFVæ^iUuBpWeY~O.'},
o={{{'ö '},function(f,k)local A=ac(3);return R.fx(f,A==1 and{cash=18,mood=8}or A==2 and{mood=10}or{cond=-1},k)..(A==1 and b(' Ğ¢]DAêqÒV.')or A==2 and b(' Ğ¢]M [=Ç^[QHúÚÕMß.')or b(' Ğ¢]AzHĞ¢ğI*yWQñ'))end},{{'÷JOIiUuBpS'},{mood=8,stress=-5},{'Ğ ÃUuLÎ@ByJåHøAÁ]ÑZKCÕFZEqÑ„Ë.'}}}},
lodger={t={'Ğ–ù'},x={'ö @ù FQK=Å~Bz ÆKÈ XU&ÒÔBLçìyWQCOU?'},more={{'Ğ˜DzeKïCDK*ÏùFL ÕÁ.'},{'Ğ˜JÖFEàEî=FûLı.'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢ğIÆCçYÏoõíLRBYHøWZÜCqÙW.'}},{{'ĞœUFÔA$6'},{cash=6,mood=4},{'úÚpQ@ JrBJ Z-ÄGOUñ'}},{{'ø'},{mood=-4},{'ÀOÔÛÏHĞ–@ù EJ]DKMùBED[.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯~Å@AfJíACX:RVBK*ôFİsBëUßKÁABfKqYÕ.'},
o={{{'èÊİs'},{trust=8,fame=4,mood=8},{'ĞœÎùRqÿMBoBCTByJÇ G.'}},{{'úÛB*ÜU'},{cash=11,energy=-14},{'ü@BÁHşCN×Fû~ÉUDı.'}},{{'öìoe'},{rations=4,energy=-10},{'şoùÊUHüÜuEŞYùQ.'}}}},
guests={t={'À'},x={'÷  L TuRqpPÃIeFyòIDäKäÿH÷àX~G&MO^GDeOFÈVQPIBÓA ÈÿÉALÒÿ.'},
o={{{'şÊÈÿÉr$25'},{cash=-25,fame=14,mood=8},{'ö ëõCL@ÃIU×CXËHĞ˜RAÑ„@FqW.'}},{{'şÊÈVQPõ $30'},function(f,k)if f.cash<30 then a.err=b('ø $30.');return false end;local ax=ac(5)<=2;return R.fx(f,{cash=ax and 45 or-30,mood=4},k)..(ax and b(' Ğœê~DBTZBLË! öA[~ïCÎ.')or b(' ĞJKVPHĞ­Ä JK~DBTZæ.'))end},{{'øWEhëOQ'},{fame=-4,stress=-2},{'Ğ—Aòõ [EL@FÄ ORUQ.'}}}},
})local function bt(f,an)for u,T in ipairs(Z.allProps())do
local d,l=T[1],T[2]local m=B.Cities()[d]if not l.tenant and l.cond>=3 then
local q=x.roomIncome(l,m)if q>0 then
f.cash=f.cash+q;l.wear=(l.wear or 0)+1
if an then an.earned=an.earned+q end
end
end
if at(l,'garden')and a.current()>=5 and a.current()<=10 and d==B.S(a.hero)then
local bc=dx.swapActiveTown(d)if(bc.locker[1]or 0)<12 then bc.locker[1]=(bc.locker[1]or 0)+2;bc.dirty=true end
end
end
local l=x.here()if l then
local dc=x.count(l,'books')
if dc>0 then local r,aE=df(f);if aE>0 then av.gainCraft(f,r,aa(2,dc))end end
if at(l,'gym')then av.heal(f,1)end
if at(l,'office')then av.gainCraft(f,16,1)end
if at(l,'stove')and(a.current()>=11 or a.current()<=3)then av.heal(f,1)end
if at(l,'pipes')then av.heal(f,2)end
if at(l,'nursery')and a.Family then for u,c in ipairs(a.Family.atHome())do c.bond=aa(100,c.bond+1)end end
end
if(a.elapsed or 0)<x.gap then return end
local ae={}if l then
ae={'mice','wall'}if l.cond<=7 then ae[#ae+1]='leak';ae[#ae+1]='leak'end
if at(l,'rent')then ae[#ae+1]='lodger'end
if at(l,'garden')and(a.current()==9 or a.current()==8)then ae[#ae+1]='orchard';ae[#ae+1]='orchard'end
end
if f.cash>=600 and B.S(a.hero)then ae[#ae+1]='guests'end
if#ae>0 and ac(3)==1 then
local c=ae[ac(#ae)]
if c~=x.last and R.push(c,{})then x.last=c;x.gap=(a.elapsed or 0)+35+ac(30)end
end
end
function x.monthTax(f)local ca=-1
ca=ca+#Z.allProps()return H(0,as((f.cash-x.free)*0.015))+H(0,ca)*4
end
local function bn(f,an)
local l=x.here()if l then
if at(l,'stove')and(a.current()>=11 or a.current()<=3)then f.energy=aa(100,f.energy+5)end
if at(l,'bed')then f.energy=aa(100,f.energy+4)end
if at(l,'kitchen')then f.satiety=aa(100,f.satiety+5)end
if at(l,'living')then f.mood=aa(100,(f.mood or 60)+2)end
if at(l,'gym')then f.stress=H(0,(f.stress or 0)-1)end
if at(l,'plant')then f.mood=H(0,(f.mood or 60)-2)end
if at(l,'power')then f.mood=aa(100,(f.mood or 60)+2)end
if at(l,'pipes')then f.stress=H(0,(f.stress or 0)-1)end
if at(l,'bath')then f.stress=H(0,(f.stress or 0)-3)end
end
local G=a.current()if x.mon~=G then
if x.mon then
local be=aa(f.cash,x.monthTax(f))if be>0 then f.cash=f.cash-be;if an then an.tax=(an.tax or 0)+be end end
end
x.mon=G
end
end
local function dK()local l,d=x.target()if not l then a.screen=B.S(a.hero)and'housing'or'map';return end
a.House.screen(l,d)end
local function aX()x.gap,x.mon,x.workDay,x.last=30,nil,-1,nil end
D.reg('home',{reset=aX,day_step=bn,week_end=bt,extra=function()local ap={}for d,l in pairs(Z.ownedHome)do if l.up then ap[d]=l.up end end
return{u=ap,g=x.gap,m=x.mon,w=x.workDay,l=x.last}end,setExtra=function(j)aX()for d,ap in pairs(j.u or{})do if Z.ownedHome[d]then Z.ownedHome[d].up=ap end end
x.gap,x.mon,x.workDay,x.last=j.g or(a.elapsed or 0)+30,j.m,j.w or-1,j.l
end,screens={home_up=dK},})
end
do
local a=D.V
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local b,aL=a.L,a.roll
local B,ad,aS,av,Z=a.World,a.Civic,a.Know,a.Hero,a.Items
local function am(s)return b(s[1],s[2])end
local aR,cF=6,6
local aq=aR*cF
local p={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}a.Town=p
local a0={}local function P()return a.elapsed or 0 end
local function bf()a0={};a.dirty=true end
p.touch=bf
local bu={[1]={'Ğ¨'},[2]={'öĞ£Ğ—'},[3]={'Ğ‘ù'},[4]={'Àù'},[5]={'Ğ'},[6]={'ö'},
[7]={'ş'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'Ğ—'},[14]={'ĞÑ'},[15]={'÷ù'},[16]={'ö'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ü'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àõ'},hall={'Ğ '},bank={'Ğ‘'},flat={'ü'},bc={'úÑ„'},sq={'÷'},club={'ü'},park={'À'},church={'÷'},
}local b1={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'WAyj'}},{3,{'Ğ‘ù'},-8,7,{'ù +1'}},{4,{'Ğ£äDuLÏù'},-6,4,{' +1'}},
{11,{'óY~äD'},-5,5,{' +1'}},{'social',{'÷ùMUC@Á'},-6,0,{'JdsÇ'}},{'homes',{'Ğ–@CÕá'},24,5,{'U×CoÜ'}},{21,{'Ğ '},18,4,{'Z=~L Ü'}},
{16,{'ö'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},{15,{'Ğ­ù'},-8,5,{'ÖBçæ'},1885},
{22,{'Ğ '},-5,6,{'ù +1'}},{23,{'Àõ'},-4,5,{'pfAEË'}},{10,{'À'},-3,3,{'LAyj'}},{12,{'Ğœ'},-4,4,{'ÉIåAXS'}},
{2,{'Ğ£OòSV'},-10,8,{'wRéj'}},{'flat',{'ĞœUoÇ^Õ'},30,6,{'U×CoÜ'}},{'bc',{'Ğ‘-ù'},40,2,{'WZdB'},1925},
{13,{'Ğ—'},34,1,{'JfAB'}},{'sq',{'÷'},-2,3,{'TBBj'}},{9,{'À'},-1,2,{'[BïC'}},}p.MUN=b1
local a4={}
for u,G in ipairs(b1)do a4[tostring(G[1])]=G end
p.MKEY=a4
function p.effect(d,G)local q=a.Politics.big(d,G[3])return am(G[5])..' Â· '..(q>0 and'+'or'')..a.Purse.short(q)..b('/')end
local bv={free={'À'},wood={'Ğ ÿ'},field={'ú'},ruin={'Ğ '},bld={'Ğ—'},house={'Ğ– '}}
function p.districts(m)return m.ghost and 1 or S(m.class or 1,1,4)end
p.LAND=bv
local function a2(d)local A=p.own[d];if not A then A={};p.own[d]=A end;return A end
local function ck(i)local N,ag={},i-1
local a_,r,A=M(ag/aq)*aq,ag%aq%aR,M(ag%aq/aR)
for cU=-1,1 do for a6=-1,1 do
local k,v=r+a6,A+cU
if(a6~=0 or cU~=0)and k>=0 and k<aR and v>=0 and v<cF then N[#N+1]=a_+v*aR+k+1 end
end end
return N
end
function p.plan(d)local r=a0[d]local bE=a.Past and M(a.Past.ruinLevel(d)/10)*10 or 0
if r and r.y==a.year and r.z==bE then return r end
local m=B.Cities()[d]local q=p.districts(m)*aq
r={y=a.year,n=q,z=bE,shown={},at={}}a0[d]=r
local X=a2(d)local cd=a.Works and a.Works.gone[d]or{}local function br(h,a7,aI)local ba=a7 and aq or q
local t=aL(d*131+aI,811,ba)
for Q=0,ba-1 do
local i=(t+Q*7-1)%ba+1
if ba%7==0 then i=(t+Q-1)%ba+1 end
if not r[i]and not X[i]then r[i]=h;if h.k then r.at[h.k..':'..h.u]=i end;return i end
end
end
if not m.ghost then
br({t='hall'},true,1);if not cd['church:1']then br({t='church'},true,2)end
if m.class>=2 then br({t='bank'},true,3);if not cd['park:1']then br({t='park'},true,4)end;br({t='club'},true,5)end
end
local bL=M(q*(m.class==1 and 0.42 or 0.5))local cp=0
local bQ={}for c=1,23 do local J=m.services and m.services[c]or m.business and m.business[c];if J then bQ[c]=J.open-(a.Works and not ad.private(c)and select(2,a.Works.gains(d,c))or 0)end end
for y=1,24 do
for c=1,23 do
local J=m.services and m.services[c]or m.business and m.business[c]local ba=c==19 and 24 or c==20 and 12 or 5
if J and not J.built and y<=J.count and y<=ba and(y==1 or cp<bL)then
local aK=false
local bc=cd[c..':'..y]local c4=not bc and bQ[c]>0
if c4 then bQ[c]=bQ[c]-1 end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==d and o.acqK==c and o.acqU==y then aK=true end end
if not aK and(y==1 and c<=12 or aL(d*17+c*100+y,816,100)>bE*0.7)then
r.shown[c]=(r.shown[c]or 0)+1
if bc~='x'then br({t='obj',k=c,u=y,open=c4},y==1 and c~=13,c*100+y)end
cp=cp+1
end
end
end
end
local d5=m.d and m.d.poor and m.d.pop and m.d.poor/H(1,m.d.pop)or 0.3
local ap={};for z=1,q/aq do ap[z]=a.Ward and a.Ward.shift(d,z)or 0 end
for i=1,q do
if not r[i]then
local e=aL(d*977+i,812,100)local l=m.class==1 and 46 or 62
if m.ghost then r[i]={t=e<50 and'ruin'or'wood'}
elseif bE>0 and aL(d*29+i,817,100)<=bE*0.8 then r[i]={t='ruin'}elseif e<=l then r[i]={t='house',c=S(10-aL(d*13+i,813,6)-as(d5*4)+aL(d+i*3,814,3)+ap[M((i-1)/aq)+1],1,10)}elseif e<=l+12 then r[i]={t='wood'}elseif e<=l+24 then r[i]={t='free'}
elseif e<=l+34 then r[i]={t='field'}else r[i]={t='ruin'}end
end
end
for i,h in pairs(X)do if i<=q then r[i]=h.k=='alt'and{t=h.tt,c=h.cc}or{t='own',o=h}end end
return r
end
local function ea(d,o)if(o.acqK or 0)<=0 then return nil end
local X,c,L=a2(d),o.acqK,nil
for i,h in pairs(X)do if h.f==o.id then if h.k~='firm'then return nil end;L=i end end
local ee=L and X[L]if L then X[L]=nil end
o.acqK=0;a0[d]=nil
local Y=p.plan(d)o.acqK=c;if L then X[L]=ee end
a0[d]=nil
for i=1,Y.n do local h=Y[i];if h.t=='obj'and h.k==c and h.u==o.acqU then return i,L end end
end
function p.settle(d)local X,cJ=a2(d),{}local m=B.Cities()[d]if not m or m.ghost then return end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==d and not o.at and(o.acqK or 0)>0 then
o.at=true
local i,aj=ea(d,o)if i and i~=aj then if aj then X[aj]=nil end;X[i]={k='firm',f=o.id};bf()end
end
end
local Y=p.plan(d)local bz=false
local function bV(V,h)for u,a3 in ipairs({'free','field','wood','ruin','house'})do
for u,i in ipairs(V)do
if Y[i]and Y[i].t==a3 and not X[i]then X[i]=h;bz=true;Y[i]={t='own',o=h};return i end
end
end
end
local aM
local function b4()if not aM then aM={};local t=aL(d,815,Y.n);for Q=0,Y.n-1 do aM[Q+1]=(t+Q*5-1)%Y.n+1 end end
return aM
end
for u,o in ipairs(a.Biz and a.Biz.firms or{})do
if o.cid==d then
cJ[o.id]=true
local L,bG=nil,0
for i,h in pairs(X)do if h.f==o.id then if h.k=='firm'then L=i elseif h.k=='shop'and not h.w then bG=bG+1 end end end
local e=not L and a.Block.want;if e and e[1]==d and X[e[2]]and X[e[2]].k=='lot'and not X[e[2]].b then L=e[2];X[L]={k='firm',f=o.id};a.Block.want=nil;bz=true end
if not L then L=bV(b4(),{k='firm',f=o.id})end
if L and not a.Biz.retail(o)and not o.illegal then
while bG<(o.ext or o.level or 1)-(o.ext and 0 or 1)do
local V=ck(L)for i,h in pairs(X)do if h.f==o.id and h.k=='shop'then for u,Q in ipairs(ck(i))do V[#V+1]=Q end end end
if not(bV(V,{k='shop',f=o.id})or bV(b4(),{k='shop',f=o.id}))then break end
bG=bG+1
end
end
end
end
local a1,a3=0,#Z.props(d)for i,h in pairs(X)do
if h.f and not cJ[h.f]then X[i]=nil;bz=true
elseif h.k=='home'and not h.w then
if a1<a3 then a1=a1+1 else X[i]=nil;bz=true end
end
end
while a1<a3 and bV(b4(),{k='home'})do a1=a1+1 end
if bz then bf()end
end
function p.rank(d,c,y)local q=y
for aI,s in pairs(a.Works and a.Works.gone[d]or{})do local k,v=aI:match('^(%d+):(%d+)$');if s and tonumber(k)==c and tonumber(v)<y then q=q-1 end end
return q
end
function p.grade(d,c,y)local m=B.Cities()[d]
local bs=a.Works and a.Works.gone[d]and a.Works.gone[d][c..':'..y]if bs then return H(1,7-aL(d*7+c*31+y,821,3)-M((P()-(tonumber(bs)or 0))/130)),a.year end
local X=y
if not ad.private(c)then y=p.rank(d,c,y)end
local u,J,aT=ad.condition(m,c,y)
J=J or 5
if not aT and not ad.private(c)and not m.ghost then
J=J-aL(d*7+c*31+y,821,4)+1
if a.Mayor then for u,c1 in ipairs(a.Mayor.LINES)do for u,e in ipairs(c1[4]or{})do if e==c then J=J-M(H(0,100-a.Mayor.level(d,c1[1]))/40)end end end end
local i=a.Ward and p.plan(d).at[c..':'..X]
if i then J=J+as(a.Ward.shift(d,a.Ward.of(i))*0.7)end
J=S(J,1,10)end
local bn=p.fix[d]and p.fix[d][c..':'..y]if bn and not aT then J=aa(10,J+H(0,4-M((P()-bn)/180)))end
return J,aT
end
local function cz(J)return J>=9 and b('')or J>=7 and b('')or J>=5 and b('')or J>=3 and b('')or b('')
end
p.word=cz
local function bq(d)return a.Politics and a.Politics.mayorCid==d end
function p.fixCost(d,c,J)return a.Politics.big(d,8+(10-J)*a.Works.wage(d)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function p.repair(d,c,y)local aY=a.Politics
local J,aT=p.grade(d,c,y)if not bq(d)or aT or J>=9 then return false,b('Ğ ÒKhÌe.')end
local bm=p.fixCost(d,c,J)local u,bg=aY.ensureCityGov(d)if bg<bm then return false,b('ö  ')..a.dollars(bg)..'.'end
return D.tx(function()aY.treasury[d]=bg-bm
p.fix[d]=p.fix[d]or{};p.fix[d][c..':'..y]=P()aY.changeApproval(d,2)ad.refresh();bf()a.log(b('ĞœÑ'),ad.placeName(c)..b('&ÅÒKÍF-')..a.dollars(bm)..b(' .'))
return true
end)end
function p.revenue(d)local q=0
for u,h in pairs(p.own[d]or{})do if h.k=='m'and not h.w then q=q+a.Politics.big(d,a4[h.s][3])end end
return q
end
function p.store(o)for u,h in pairs(p.own[o.cid]or{})do if h.k=='store'and h.f==o.id and not h.w then return true end end
return false
end
local function bX(d)return Z.homePrice(B.Cities()[d])or 400 end
function p.far(d,i)if i>aq then return nil end
local r=p.plan(d)if not r.hall then for Q=1,aq do if r[Q]and r[Q].t=='hall'then r.hall=Q;break end end;r.hall=r.hall or 15 end
local k,v=i-1,r.hall-1
return H(math.abs(k%aR-v%aR),math.abs(M(k/aR)-M(v/aR)))end
local ds,dv={16,8,4,2,1.5},{0.7,1,1.7,3,4.5,7}function p.near(d,i)local q=p.far(d,i);return q and ds[S(q,1,5)]or 1 end
function p.land(d,i)return bX(d)*0.045*a.Ward.land(d,i)*p.near(d,i)*(dv[B.Cities()[d].class or 1]or 1)end
function p.address(d,i)return 1+(({[16]=0.6,[8]=0.4,[4]=0.2,[2]=0.1})[p.near(d,i)]or 0)end
function p.landPrice(d,i)local h=p.plan(d)[i]local t=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[h.t]return t and H(8,as(p.land(d,i)*t+(h.t=='house'and bX(d)*a.Ward.land(d,i)*(0.12+0.04*(h.c or 5))or 0)))
end
local bO
function p.firmNear(d,i)local X=p.own[d]or{}for u,Q in ipairs(ck(i))do
local h=X[Q]if h and h.f and(h.k=='firm'or h.k=='shop'or h.k=='store')then
for q,o in ipairs(a.Biz.firms)do if o.id==h.f and not a.Biz.retail(o)and not o.illegal and o.cond>0 then return o,q end end
end
end
end
bO=p.firmNear
function p.buyLand(d,i)local f,h=a.person,p.plan(d)[i]local ar=p.landPrice(d,i)if not ar then return false,b('Ğ­ZKäDuhÆÓÁß.')end
if f.cash<ar then return false,b('øCQÖ')..a.dollars(ar-f.cash)..'.'end
return D.tx(function()f.cash=f.cash-ar
a2(d)[i]={k='lot',b=h.t~='free'and h.t or nil,c=ar}bf()a.log(b('Ğ—'),b('üe äDéH')..B.title(B.Cities()[d])..', '..a.dollars(ar)..'.')return true
end)
end
local function cc(bB,aW)return a.Works.start(bB,aW or a.Works.offers(bB)[2])end
function p.clearLand(d,i,aW)local h=a2(d)[i]if not h or h.w or h.k=='lot'and not h.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[h.k]then return false end
return cc(a.Works.plan(d,i,'raze',nil,'me'),aW)
end
function p.buildCost(d,ay,o)if ay=='shop'then return a.Biz.upgradeCost(o)elseif ay=='store'then return 220*(o and a.Biz.size(o)or 1)elseif ay:sub(1,2)=='g:'then return a.Block.price(d,ay)elseif ay=='home'then return as(bX(d)*0.75)else return as(bX(d)*0.95)end
end
function p.shopsPlanned(o)local q=0
for u,h in pairs(p.own[o.cid]or{})do if h.k=='shop'and h.f==o.id and h.w then q=q+1 end end
return q
end
function p.canBuild(d,i,ay)local h=a2(d)[i]if not h or h.k~='lot'then return false end
if h.b then return false,b('÷YMAJDSCäD.')end
local o=(ay=='shop'or ay=='store')and bO(d,i)if(ay=='shop'or ay=='store')and not o then return false,b('Ğ Õ]+KoàEpX.')end
if ay=='shop'and a.Plant.total(o)+p.shopsPlanned(o)+(o.b and 1 or 0)>=a.Plant.limit(o)then return false,b('Ğ‘[CLÿO^pX hLV.')end
return true
end
function p.build(d,i,ay,aW)local ax,G=p.canBuild(d,i,ay)if not ax then return false,G end
return cc(a.Works.plan(d,i,'build',ay,'me'),aW)end
function p.sellLot(d,i)local h=a2(d)[i]if not h or h.w or(h.k~='lot'and h.k~='rent'and h.k~='block')then return false end
return D.tx(function()local cZ=M((h.c or 20)*0.75)a.person.cash=a.person.cash+cZ
a2(d)[i]=(h.k=='rent'or h.k=='block')and nil or(not h.b and{k='clear'}or nil)bf()a.err=b('ÀGÓÔA')..a.dollars(cZ)..'.'return true
end)end
function p.canCity(d,i)
local h=p.plan(d)[i]if not bq(d)or not(bv[h.t]or h.t=='own'and h.o.k=='clear')then return false end
if h.t=='house'and(h.c or 5)>2 then return false,b('Ğ—ÎIÅæ^ÕH÷YMAàEYE+D.')end
return true
end
function p.cityBuild(d,i,aI,aW)local ax,G=p.canCity(d,i)if not ax or not a4[aI]then return false,G end
return cc(a.Works.plan(d,i,'build',aI,'city'),aW)end
function p.site(d)p.settle(d)local Y=p.plan(d)for u,a3 in ipairs({'clear','free','ruin','field','wood','house'})do
for i=1,Y.n do
local h=Y[i]if h.t==a3 and(a3~='house'or(h.c or 5)<=2)or a3=='clear'and h.t=='own'and h.o.k=='clear'then return i end
end
end
end
function p.autoBuild(d,aI,aW)local i=p.site(d)if not i then return false,b('÷wXU^ôByjChDMİ.')end
return p.cityBuild(d,i,aI,aW)end
function p.menu(d,g,co,L)local V={}for u,G in ipairs(b1)do if not G[6]or a.year>=G[6]then V[#V+1]=G end end
local k,v=a.pager(L,#V,co)return V,k,v
end
function p.ownName(h)if h.k=='m'then return h.mn and a.Alive.monument(h.mn)or am(a4[h.s][2])end
if h.k=='block'or h.k:sub(1,2)=='g:'then return a.Block.name(h)end
local aD={firm={'ö '},shop={'ö ù'},store={'÷ '},home={'ö '},rent={'şXÇ^Õ'},lot={'ö '},clear={'À'},raze={'÷'}}
return am(aD[h.k]or aD.clear)end
local function bt(f,an)local bk={}for d,X in pairs(p.own)do
local m=B.Cities()[d]for i,h in pairs(X)do
if h.w then
if a.Works.tick(d,h,an)then
h.w,h.mw,h.ct,h.cw,h.st=nil,nil,nil,nil,nil;a0={}local ab=p.ownName(h)
if h.k=='raze'then bk[#bk+1]=function()a.Works.cleared(d,i,h)end
elseif h.k=='shop'then
for u,o in ipairs(a.Biz.firms)do
if o.id==h.f then
local d6=a.Biz.nextWorkshopProduct(o)a.Plant.rooms(o);o.ext=(o.ext or 0)+1;a.Plant.grow(o);o.cond=aa(10,(o.cond or 8)+1)
ab=b('ù â„–')..o.level..(o.level<=3 and' ('..d6..')'or'')..b('HøïdJ')o.lastEvent=b('ú ')..ab..'.'end
end
elseif h.k:sub(1,2)=='g:'then a.Block.made(h)elseif h.k=='home'then
local c7=as((ad.monthlyRoomRent(m)or 40)*p.address(d,i))
Z.addProp(d,{cond=10,upkeep=H(4,as(c7*0.18)),tenant=false,rentRate=c7,tp=4,f=1})elseif h.k=='m'then
if h.mv then bk[#bk+1]=function()a.Works.moved(d,h)end
elseif h.s=='social'then local k,v=a.Works.social(d,i);a.Politics.changeApproval(d,k-v);ab=ab..b('. Ğ‘ +')..k..b('%FDŞPÇC-')..v..'%'
elseif not h.ci then a.Politics.changeApproval(d,a4[h.s][4])end
local t=tonumber(h.s)if t==1 and m.services and not m.services[1]then ab=ab..b('HúGVíqUwEX')end
ad.refresh()end
if not h.ci or d==B.S(a.hero)then a.log(b('÷'),b('Ğ“: ')..ab..'.')end
if an and not h.ci and not an.stopReason then an.stopReason=b('÷GêpWY&')..ab..'.'end
end
elseif h.k=='rent'and not h.g and m and not m.ghost then
local q=as((Z.weeklyRoomRent(m)or 6)*1.5*p.address(d,i))f.cash=f.cash+q
if an then an.earned=(an.earned or 0)+q end
end
end
end
for u,aV in ipairs(bk)do aV()end
if#bk>0 then bf();ad.refresh()end
end
p.week=bt
local function dW(d,Y,z)local aZ,c9=a.TownArt,{}local cI,dC={},nil
if d==B.S(a.hero)and a.Owner then cI,dC=a.Owner.notice(d)end
for q=1,aq do
local h=Y[(z-1)*aq+q]if h.t=='own'then
local e=h.o
local t=tonumber(e.s)or e.s
local bL=e.w and(e.k=='raze'and b(' ')or b('DGê'))..e.w or e.k=='m'and am(bu[t]or{'ş'})or({lot=b(''),firm=b(''),shop=b('ù'),store=b(''),rent=b(''),block=b('Á'),home=b(' ')})[e.k]
if bL then aZ.label(q,bL,e.k~='m'and e.k~='clear')end
else
local c=h.t=='obj'and h.k or h.t
if cI[(z-1)*aq+q]then aZ.label(q,b(''),true)elseif aZ.named(h,not c9[c])then c9[c]=true;aZ.label(q,am(bu[c]))end
end
end
end
local function b8(d,i,ai)
local m,h=B.Cities()[d],p.plan(d)[i]local f,bC=a.person,bq(d)local ah={}local function F(cg,aV)if#ah<4 then ah[#ah+1]={cg,aV}end end
local function bh(aV)return function()local ax,G=aV();if G or not ax then a.err=a.err or not ax and(G or b('÷ .'))or nil end end end
local function bD(cj,b6,dS)return function()if f.cash<b6 then a.err=b('ø ')..a.dollars(b6)..'.';return end
if not a.Week.spend(cj)then return end
D.tx(function()f.cash=f.cash-b6;a.err=dS()end)end
end
local function by(q,G)f.stress=H(0,(f.stress or 0)-q);f.mood=aa(100,(f.mood or 60)+G)end
local function cP()if bC then F(b('óDGìKjÓ'),function()p.mode='city';a.page=1 end)end
end
local function bS()if bC then F(b('Ğ  '),a.go('orders'))end end
local function bF(e)F(e.town and b('ü ÑrELå')or b('ü '),function()a.Owner.go(d,i)end)end
local function bI(k,aI)return function()a.Works.tender(a.Works.plan(d,i,k,aI,'me'))end end
local function bx(k,aI)return' Â· '..b(' ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,k,aI,'me')))end
if h.t=='obj'then
local J,aT=p.grade(d,h.k,h.u)
local ab=h.k==19 and select(2,ad.shopProfile(m,h.u))or h.k>=15 and h.k<=18 and ad.utility(m,h.k)or h.k==13 and(ad.placeName(13):gsub('Ñ‹$','')..': '..(m.items[h.u]and B.product(m,h.u)or''))or ad.placeName(h.k)local ao=b('óDGeEy')..ad.yearBuilt(m,h.k,h.u)..b('FDOC')..cz(J)..', '..J..'/10. '
if not h.open then ao=ao..b('Ğ—.')else
local dV=m.services and m.services[h.k]or m.business and m.business[h.k]local q=ad.staff(dV,ad.private(h.k)and h.u or p.rank(d,h.k,h.u))if(q or 0)>0 then ao=ao..b('Ğ õ ')..q..b(' . ')end
if ad.private(h.k)then local t,be=ad.company(m,h.k,h.u);ao=ao..b('ú ')..a.dollars(as(t))..b('éXFM ')..a.dollars(as(be))..'.'end
end
if ai and h.open then
local c=h.k
if c==1 or c==2 then F(b('Ğ£'),function()a.open('edu_law',1)end)
elseif c==3 or c==22 then F(b('ü '),a.go('clinic'))elseif c==5 or c==6 or c==14 then F(b('Ğ‘'),function()a.open('transit',1)end)elseif c==19 or c==21 then F(b('ö'),a.go('shop'))elseif c==13 then F(b('èfAÎ'),function()a.open('jobs',1)end)
elseif c==20 then F(b('ö'),function()a.open('jobs',2)end)elseif c==9 then F(b('úfVIt30 '),bD(30,0,function()by(5,5);return b('óDÏFÆBÙÏåHøNd-5.')end))
elseif c==12 then F(b('ØBt1 F$1'),bD(60,1,function()by(8,8);if f.museumDay~=P()then f.museumDay=P();av.gainCraft(f,13,1)end;return b('Ğ¢ . ø -8,  +1.')end))end
end
local e=a.Owner.of(d,i)if e then ao=ao..(e.town and b(' Ğ—ÓOCjÓF=ãìqÑG.')or b(' Ğ¥: ')..e.name..(a.Owner.sells(e)and b('FÆÓÁ.')or'.'));if ai then bF(e)end end
if a.Works.can(d,i)then bS()end
return ab,ao,ah
elseif h.t=='own'then
local e=h.o
local ab=p.ownName(e)if e.w then
local aK=e.py~='c'if e.st then
if aK or bC then F(b('ø '),function()a.Works.tender(a.Works.plan(d,i,'go',nil,aK and'me'or'city'))end)end
return ab,b('ÀXuÃÛ qoFJfADS.'),ah
end
if e.cw then
local ce=a.Works.firm(e.cw.f);local ag=ce and(ce.workers>=100 and 20 or ce.workers>=20 and 5)or 1
F(b('úJìÿÁ&')..ag,bh(function()return a.Works.crew(d,i,ag)end))
if e.cw.n>0 then F(b('öNÌIyù&')..aa(ag,e.cw.n),bh(function()return a.Works.crew(d,i,-aa(ag,e.cw.n))end))end
return ab,b('èfõKwFP=&')..e.cw.n..(e.cw.n>0 and b('HúDMİI+Í&')..e.w or b('HèfADS'))..'.',ah
end
return ab,(e.ct and e.ct.n..b(', õ ')..e.ct.p..'. 'or'')..b('úDMİI+Í&')..e.w..'.'..(e.ct and e.ct.r>0 and b(' Ğ•ÿÁ pQì')..a.dollars(e.ct.r)..'.'or'')..(e.ct and e.ct.w and b(' èfADS&+K+.')or'')..(e.mv and b(' óZ]+KçGCÓOñ')or''),ah
end
if e.k=='m'then
if e.s=='bc'and ai then F(b('Ğ‘'),function()a.open('stock',1)end);F(b('ö'),function()a.open('jobs',2)end)end
if(e.s=='park'or e.s=='sq')and ai then F(b('óŞIt1 '),bD(60,0,function()by(10,6);return b('Ğ§qÛ æHøNd-10.')end))end
bS();local E=a.Owner.of(d,i);if ai and E then bF(E)end
return ab,(e.mn and b('Ğ‘GpFùVdB[I*[=ñ')or b('óDGeEjÕ&')..p.effect(d,a4[e.s])..'.'),ah
elseif e.k=='firm'or e.k=='shop'or e.k=='store'then
local o,q
for Q,T in ipairs(a.Biz.firms)do if T.id==e.f then o,q=T,Q end end
if not o then return ab,'',ah end
F(b('Ğ£JŞIÍ'),function()a.Biz.selIdx=q;a.open('business',1)end)if a.Plant.has(o)and e.k=='firm'then F(b('Ğ—'),function()a.Plant.open(o)end)end
local dU=not a.Biz.retail(o)and not o.illegal
if e.k=='firm'and ai then F(b('ØÜIL U'),function()a.confirm(b('ØÜIÍEL U?'),o.name..b(':RdLSC')..a.dollars(a.Biz.liquidationValue(o))..b(' ATFZo BçæHĞ—ÓOCçVßR]L UFÍEhòÌ.'),bh(function()return a.Power.shut(d,i)end),b('Ğ—'))
end)end
if e.k~='firm'and ai then F(b('÷')..bx('raze'),bI('raze'))end
return e.k=='firm'and o.name or ab,b('ü ')..a.dollars(o.cash)..b(', ù ')..(o.level or 1)..b('FçB')..o.cond..'/10. '
..(not dU and b('úÍdÈõKyÒ]ÓO.')or a.Plant.total(o)>=a.Plant.limit(o)and b('ØX LDGe ùPW.')or b('Ğ¦ ÒÔëDGìuÓOõ @BLçì*İs+]äDñ')),ah
elseif e.k=='home'then
local aK=a.Works.homeAt(d,i)if not aK then return ab,'',ah end
if ai then F(b('Ğ£'),function()a.estate=aK;a.screen='estate'end);F(b('ü'),function()a.estate=aK;a.screen='home_up'end);F(b('Ğ­'),function()a.Block.open(d,i)end);F(b('÷')..bx('raze'),bI('raze'))end
return a.Market.homeName(aK),b('÷ ')..aK.cond..'/10. '..(aK.tenant and b('÷ÓÔ@ù.')or''),ah
elseif e.k=='rent'or e.k=='block'then
if ai then F(b('Ğ­ÙBBLÿO'),function()a.Block.open(d,i)end);F(b('À'),function()a.confirm(b('ÀGÊÓO?'),b('ödLSC')..a.dollars(M((e.c or 20)*0.75))..'.',bh(function()return p.sellLot(d,i)end),b('À'))end);F(b('÷')..bx('raze'),bI('raze'))end
return ab,b('Ğ–@ùdQK')..a.dollars(e.g and a.Block.income(d,e)or as((Z.weeklyRoomRent(m)or 6)*1.5))..b('é+Íõ.'),ah
elseif e.k=='lot'then
if ai then
if e.b then F((e.b=='house'and b('÷+DBÕ')or e.b=='bld'and b('÷')or e.b=='wood'and b('ö')or b('Ğ '))..bx('raze'),bI('raze'))
if e.b=='house'or e.b=='bld'then F(b('ÀNsPÊL wÁ t')..a.dollars(a.Block.takeCost(d)),function()a.Block.take(d,i)end)end
else
local o=bO(d,i)local function v(cg,ay)F(cg..bx('build',ay),function()local ax,G=p.canBuild(d,i,ay);if ax then bI('build',ay)()else a.err=G end end)end
if o and a.Plant.total(o)+p.shopsPlanned(o)<a.Plant.limit(o)then v(b('Ğ¦'),'shop')end
if o and not p.store(o)then v(b('÷'),'store')end
F(b('óDGS...'),function()a.Block.raise(d,i)end)end
if#ah<4 then F(b('À'),function()a.confirm(b('ÀGÊäD?'),b('ödLSC')..a.dollars(M((e.c or 20)*0.75))..'.',bh(function()return p.sellLot(d,i)end),b('À'))end)end
end
return ab,e.b and(b('øAÁ]DS&')..a.lower(e.bk and ad.placeName(e.bk)~=''and ad.placeName(e.bk)or am(bu[e.bk]or bv[e.b]))..b('HÀNs DGW^äDuYEJDS.'))or b('Ğ£äDuDFÒÔDGSH÷ËRwCKÕçr~*pX.'),ah
end
cP();local E=a.Owner.of(d,i);if ai and E then bF(E)end
return ab,b('Ğ—ô~jÓ.'),ah
elseif bu[h.t]then
local c=h.t
local ec=({hall={'ĞœÑF×ÜFoTBBõÖjÓ.'},bank={'üsSdBQ.'},club={'÷ÙæFpFi.'},park={'÷TæFÏdBãÉ EwÅeHĞ—ÎILToõíN×.'},church={'Ğ¢FÆËUF+KwW.'}})[c]
if ai then
if c=='hall'then F(bC and b('ö ')or b('ö'),a.go('politics'))elseif c=='bank'then F(b('ö'),function()a.open('bank',1)end)elseif c=='club'then F(b('ö'),function()a.open('underworld',1)end)
elseif c=='park'then F(b('óŞIt1 '),bD(60,0,function()by(10,6);return b('Ğ§qÛ æHøNd-10.')end))else F(b('ÀİVIyht30 '),bD(30,0,function()by(6,3);return b('÷FYHøNd-6.')end))end
end
if c=='park'or c=='church'then bS()end
local E=a.Owner.of(d,i);if ai and E then bF(E)end
return am(bu[c]),am(ec),ah
end
local ar=p.landPrice(d,i)local ao=h.t=='house'and(b('÷ ')..cz(h.c or 5)..', '..(h.c or 5)..'/10. ')or''
if ar then
local bM=p.far(d,i)if bM and bM<=3 then ao=ao..(bM==1 and b('Ğ Õ]qJFô~á~jH')or b('şEJBoM=&')..bM..'. ')end
ao=ao..(a.Works.razeMan(h)>0 and(b('èDêWE')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'raze',nil,'me')))..'. ')or'')
local o=bO(d,i)if o then ao=ao..b('Ğ ÕR pX&ÎIÒÔLçìù.')end
local e=a.Owner.of(d,i)if e then
local aO=a.Owner.notice(d)[i]ao=ao..(aO and h.t=='house'and b('ÀGÓÁß&')..a.lower(am(aO.h[1]))..b('FDOC')..aO.cond..b('/10FWYK')..aO.rooms..'. '
or a.Owner.sells(e)and b('ÀGÓÁíA')..a.dollars(a.Owner.price(e))..'. 'or b('øCÆÓÁßFÔÆìÒUH'))..(e.town and b('Ğ—ô~jÓ.')or b('Ğ¥: ')..e.name..'.')
if ai then
if aO and h.t=='house'then F(b('üìt')..a.dollars(aO.price),function()a.confirm(b('ü: ')..am(aO.h[1])..'?',b('÷ ')..aO.cond..b('/10FWYK')..aO.rooms..'.',bh(function()return a.Market.buyHome(d,aO)end),b('ü'))end)end
bF(e)end
elseif ai then
F(b('üìt')..a.dollars(ar),function()a.confirm(b('üìäD?'),am(bv[h.t])..'. '..b('Ğ¦ ')..a.dollars(ar)..b(',   ')..a.dollars(f.cash)..'.',bh(function()return p.buyLand(d,i)end),b('ü'))
end)end
if h.t~='house'or(h.c or 5)<=2 then cP()end
if bC and h.t~='free'then bS()end
end
return am(bv[h.t]),ao,ah
end
p.describe=b8
function p.nameOf(d,i)return(b8(d,i,false))end
local function dh()local d=p.cid or B.S(a.hero)
local m=d and B.Cities()[d]if not m then return nil end
return d,m,d==B.S(a.hero)end
function p.show(d,i)p.cid=d;p.mode=nil;p.back=nil
p.settle(d)if i then p.sel=i;p.d=M((i-1)/aq)+1 end
a.screen='town'end
function p.showFirm(o)
p.settle(o.cid)for i,h in pairs(p.own[o.cid]or{})do if h.k=='firm'and h.f==o.id then return p.show(o.cid,i)end end
p.show(o.cid)end
local function dP()local d,m,ai=dh()if not d then a.screen='map';return end
p.settle(d)local q=p.districts(m)
p.d=S(p.d or 1,1,q)local Y=p.plan(d)if not p.sel or M((p.sel-1)/aq)+1~=p.d or not Y[p.sel]then p.sel=(p.d-1)*aq+1;for i=(p.d-1)*aq+1,p.d*aq do if Y[i].t=='own'or Y[i].t=='hall'then p.sel=i;break end end end
a.header(B.title(m)..': '..b('ËÚjÓ'),(a.Past and a.Past.ruinText(d)and b('ÀİCs&')..a.Past.ruinText(d)or b('øSC*ÓOC@BäD'))..(ai and''or b(' Â·RdMWFZEfV')))
local E=M(464/(q+1))for c=1,q do
a.btn(8+(c-1)*E,68,E-4,42,a.Ward.name(d,c),function()p.d=c;p.sel=nil;p.mode=nil end)if c==p.d then a.ink(12+(c-1)*E,103,E-12,4)end
end
a.btn(8+q*E,68,E,42,b('÷'),function()a.Ward.show(d,p.d)end)
a.tabCount,a.tabActions=q,{}for c=1,q do a.tabActions[c]=function()p.d=c;p.sel=nil;p.mode=nil;a.filter=c end end
a.filter=p.d
local aZ,d2=a.TownArt,a.oy
a.oy=0
aZ.draw(d,p.d,Y)aZ.pick((p.sel-1)%aq+1)dW(d,Y,p.d)a.hit(0,130,480,396,function(j,g)
local c=j and aZ.touch(j,g)if c then p.sel=(p.d-1)*aq+c;p.mode=nil end
end,'plan')a.oy=d2
if p.mode=='city'and bq(d)then
local u,bg=a.Politics.ensureCityGov(d)a.bold(16,511,b('Ğ§ÄDG? ö Th')..a.dollars(bg),448,19)
local V,k,v=p.menu(d,0,6,635)for c=k,v do
local G=V[c]local bB=a.Works.plan(d,p.sel,'build',tostring(G[1]),'city')a.btn(8+(c-k)%2*234,532+M((c-k)/2)*34,230,32,am(G[2])..' '..a.Purse.short(a.Works.usual(d,bB)),function()local ax,T=p.canCity(d,p.sel)
if ax then a.Works.tender(bB)else a.err=T or b('Ğ— .')end
end)end
a.bottom(a.go('place'));return
end
local ab,ao,ah=b8(d,p.sel,ai)a.bold(16,511,ab,448,21)a.wrap(ao,536,448,21,#ah>2 and 2 or 3)for c,k in ipairs(ah)do
local dg=#ah>2
local dX=#ah%2==1 and c==#ah
a.btn(8+(c-1)%2*234,(dg and 584 or 614)+M((c-1)/2)*50,dX and 464 or 230,dg and 46 or 60,k[1],k[2])end
a.bottom(a.go(p.back or'place'))end
local function dN()local d,m,ai=dh()if not d then a.screen='map';return end
local z,aY=m.d,a.Politics
a.header(b('÷: ')..B.title(m),bq(d)and b(' ')or b('Ñ ')..ad.mayor(m))a.tabs({b('Ğ›õ'),b('Ğ—'),b('ş')})local g=212
local function W(k,v)a.text(16,g,k,290,19);a.bold(300,g,tostring(v),168,19,true);g=g+31 end
local function az(q)q=as(q or 0);local t=tostring(q);while true do local c;t,c=t:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if c==0 then break end end;return t end
if m.ghost or not z then a.wrap(b('Ğ—ÎIOÄhÁ.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
W(b('Ğ–'),az(z.pop));W(b('ş'),az(z.kids));W(b('ö'),az(z.adults));W(b('÷'),az(z.old))a.line(16,g,464,g);g=g+8
W(b('Ğ õ'),az(z.work));W(b('Ğ˜ÿ '),az(z.seek));W(b('÷ïKjrBDJ+'),az(z.public));W(b('øAäDÇ sëŞ'),az(z.private))
a.line(16,g,464,g);g=g+8
W(b('Ğ‘'),az(z.poor));W(b('÷sO^ÕDQ'),az(z.middle));W(b('Ğ‘'),az(z.rich))a.line(16,g,464,g);g=g+8
W(b('Ğ X@İIBNEAX'),az(z.births)..' / '..az(z.deaths));W(b('ö'),az(a.Purse.doctors(d)));W(b('ÀÅDO^AX'),az(z.crimes))
a.text(16,g+2,b('Ğœù ')..z.care..b(' tDfA')..z.clean..b(' tLÕu')..z.safe..b(' tjB')..z.road,448,18)elseif a.filter==2 then
local V={}for c=1,23 do
local J=m.services and m.services[c]or m.business and m.business[c]
if J and J.count>0 then
local ci,c2,aC,G=11,1,0,0
for y=1,aa(J.open,5)do local e=p.grade(d,c,y);aC=aC+e;G=G+1;if e<ci then ci,c2=e,y end end
V[#V+1]={k=c,n=J.count,o=J.open,low=ci,u=c2,avg=G>0 and as(aC/G)or 0}end
end
local k,v=a.pager(716,#V,8)
for e=k,v do
local T=V[e]a.card(8,g-4,464,58,function()local Y=p.plan(d)for i=1,Y.n do if Y[i].t=='obj'and Y[i].k==T.k and Y[i].u==T.u then p.show(d,i);return end end
a.err=b('øAËhÑZEÓO~V.')end)
a.bold(18,g+2,ad.placeName(T.k),290,19)a.bold(316,g+2,T.o..(T.n>T.o and b('  ')..T.n or''),120,19,true)a.text(18,g+28,T.avg>0 and(b('DOCys+]')..T.avg..'/10'..(T.low<5 and b(' Â·  ')..T.low..b('FÌe ÅÒ')or''))or b(''),440,16)
a.bold(446,g+8,'â€º',22,26)g=g+62
end
else
local o=aY.flow(d)local bb=a.Purse.short
W(b('Ğ õ'),az(o.work));W(b('÷s~pQ'),a.dollars(o.wage)..b('/'));W(b('öCpQdA+Íõ'),bb(o.pay))
W(b('ÀsëŞ'),az(m.firms));W(b('Ğ˜RzêA+Íõ'),bb(o.sales))for u,c in ipairs({19,20,21,13})do local J=m.business and m.business[c];if J then W('  '..ad.placeName(c)..' Â· '..J.open,bb(J.sales/aY.YEAR))end end
a.line(16,g,464,g);g=g+8
if bq(d)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16 then
local be,bg,dz=aY.ensureCityGov(d)local d8,d9,d0=aY.cityBudgetNumbers(d)W(b('ü*jÓ'),bb(bg));W(b('ĞœÉÇ^M'),be..'%');W(b('÷ãdA+Íõ'),bb(d8));W(b('èXdA+Íõ'),bb(d9))
W(b('Ğ˜Z +Í'),bb(d0));W(b('ú'),dz..'%')a.btn(8,g+4,464,48,b('úåAeBBåA'),function()a.Purse.go('flow')end)else a.wrap(b('ürB+ÍÇCJXRKZEÑ BîïÿCJ.'),g+4,444,24)end
end
a.bottom(a.go('town'))end
function p.tags(d)local N,m={},B.Cities()[d]local f=a.person
local cm=#Z.props(d)if cm>0 then N[#N+1]=cm==1 and b(' Á')or b('oC@Á&')..cm elseif Z.lease and Z.lease.cid==d then N[#N+1]=b('OáVC@Á')end
if a.Jobs and a.Jobs.current and a.Jobs.current.cid==d then N[#N+1]=b('')end
if a.Politics and a.Politics.mayorCid==d then N[#N+1]=b(' Ñ')end
local bA=0
for u,o in ipairs(a.Biz and a.Biz.firms or{})do if o.cid==d then bA=bA+1;if bA==1 then N[#N+1]=o.name end end end
if bA>1 then N[#N+1]=b('BÿÁ Í&')..(bA-1)end
local cO={}for u,r in ipairs(m.cells)do cO[r]=true end
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do if cO[s.hex]then N[#N+1]=a.Transit.name(s)end end
for u,h in pairs(p.own[d]or{})do if h.k=='lot'or h.k=='rent'then N[#N+1]=b('');break end end
local e=a.Family and a.Family.p
if e and e.cid==d then N[#N+1]=e.n end
if f and f.home==d and not f.noKin then N[#N+1]=b('')end
return N
end
local function dy(bn)local q=P()-bn
return q<=0 and b('')or q<60 and q..b(' . ')or q<720 and M(q/30)..b(' ÎHYp')or M(q/365)..b(' . ')
end
local function dM()a.header(b('Ğœ '),b('øSFZdVI*T'))a.tabs({b('Ğ—ÎIre'),b('Ğ“  ')})local V={}for d,m in ipairs(B.Cities())do
if a.filter==1 then
local cw=p.tags(d)if#cw>0 then V[#V+1]={hex=m.cells[1],cid=d,name=B.title(m),sub=table.concat(cw,', '),key=-#cw}end
elseif aS.seenDay[d]and aS.visited[d]then
V[#V+1]={hex=m.cells[1],cid=d,name=B.title(m),sub=b('LîsO^J ')..dy(aS.seenDay[d]),key=-aS.seenDay[d]}
end
end
if a.filter==1 then
for u,s in ipairs(a.Transit and a.Transit.vehicles or{})do
if not B.S(s.hex)then V[#V+1]={hex=s.hex,name=a.Transit.name(s),sub=b('DKyj&')..B.name(s.hex),key=0}end
end
end
table.sort(V,function(k,v)if k.key==v.key then return k.hex<v.hex end;return k.key<v.key end)
if#V==0 then a.wrap(b('óêOCOàEoàHşFJfFpX Bá*LŞíÎI.'),216,444,26)end
local k,v=a.pager(716,#V,6)for c=k,v do
local T=V[c]local g=208+(c-k)*83
local L=T.hex==a.hero or T.cid and T.cid==B.S(a.hero)a.card(8,g,464,77);a.hit(8,g,L and 464 or 334,77,function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil;a.screen='map'end)a.bold(18,g+7,T.name,310,21)a.wrap(T.sub,g+34,310,19,2)
if L then a.text(344,g+26,b(' '),120,18,true)else a.btn(344,g+10,122,56,b('À'),function()a.sel,a.center,a.layerKey=T.hex,T.hex,nil
if T.cid and B.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
local function aX()p.own,p.fix,p.cid,p.sel,p.d,p.mode={},{},nil,nil,1,nil;a0={}end
D.reg('town',{reset=aX,week_end=bt,year_end=function()a0={}end,extra=function()return{o=p.own,f=p.fix}end,
setExtra=function(j)aX()p.own,p.fix=j.o or{},j.f or{}if(next(p.own)or next(p.fix))and#B.Cities()>0 then ad.refresh()end
end,screens={town=dP,town_sum=dN,spots=dM},})
end
do
local a=D.V
local w=a.Iso
local M,aa,H,as,S=D.math.fl,D.math.min,D.math.max,D.math.round,D.math.clamp
local aL=a.roll
local B=a.World
local af,bo,a8,aP,aB,I,U,b7,_=w.walls,w.flat,w.gable,w.hip,w.round,w.tree,w.line,w.cover,w.P
local aD=6
local aF,aN,bY,b2,bJ,bZ=40,30,240,130,526,165
local au={tall={},cache=nil}a.TownArt=au
local function aH(y,s,E,z,l,A,dA,cl)a8(y,s,y+E,s+z,l,A,dA);af(y,s,y+E,s+z,0,l,{nl=cl or 2,wh=4})end
local function ak(C,aA,K,al,l,dR,cl,E)bo(C,aA,K,al,l);af(C,aA,K,al,0,l,{nl=cl,fl=dR,w=E or 2})end
local function dF(C,al,K,dm,cB,q)local m={}for c=0,q-1 do
local y=C+(K-C)*(c+0.5)/q
local j,g=_(y,al,0)for e=0,2 do local k,v=g-dm,g-cB;if e%2==1 then k,v=v,k end;m[#m+1]=j-1+e;m[#m+1]=k;m[#m+1]=j-1+e;m[#m+1]=v end
if c<q-1 then local dk,dl=_(C+(K-C)*(c+1.5)/q,al,0);m[#m+1]=j+1;m[#m+1]=g-cB;m[#m+1]=dk-1;m[#m+1]=dl-cB;m[#m+1]=dk-1;m[#m+1]=dl-dm end
end
w.path(m)end
local function cv(C,aA,K,al,l,A,q)a8(C,aA,K,al,l,A,'v',3)dF(C+0.02,al,K-0.02,1,l-1,q)af(C,aA,K,al,0,l,{})U({C-0.04,al+0.05,0,K+0.04,al+0.05,0,K+0.04,aA,0})end
local function bN(C,aA,K,al)local m={}
local function dd(k,v,r,z,q)for c=0,q do local e=c/q;local y,s=k+(r-k)*e,v+(z-v)*e;for u,ag in ipairs({3,5,0,3})do m[#m+1]=y;m[#m+1]=s;m[#m+1]=ag end end end
dd(C,al,K,al,7);dd(K,al,K,aA,7)U(m)end
local function b5(C,aA,K,al,q)local m={}for c=0,q do local y=C+(K-C)*c/q;local k,v=aA,al;if c%2==1 then k,v=v,k end;for u,E in ipairs({y,k,0,y,v,0})do m[#m+1]=E end end
U(m)end
local function c6(s)local m={}for c=0,10 do local y=c/10;for u,E in ipairs({y,s-0.03,0,y,s+0.07,0,y,s+0.04,0,aa(1,y+0.1),s+0.04,0,aa(1,y+0.1),s,0,y,s,0,y,s-0.03,0})do m[#m+1]=E end end
U(m)end
local function bi(C,K,s,l,eh)bo(C,s-0.05,K,s+0.05,l,0);af(C,s-0.05,K,s+0.05,1,l,{nl=eh,wh=3,dark=2})end
local function cL(C,K,s,ag)local m={}for c=0,6 do local y=C+(K-C)*c/6;for u,E in ipairs(c%2==0 and{y,s,ag,y,s+0.1,ag-4}or{y,s+0.1,ag-4,y,s,ag})do m[#m+1]=E end end
for u,E in ipairs({K,s+0.1,ag-4,C,s+0.1,ag-4,C,s,ag,K,s,ag})do m[#m+1]=E end
U(m);b7({C,s,ag,K,s,ag,K,s+0.1,ag-4,C,s+0.1,ag-4})
end
local function b9(y,s,l)local j,g=_(y,s,0)local m={}for e=0,3 do local k,v=g+e*0.6,g+e*0.6-l;if e%2==1 then k,v=v,k end;m[#m+1]=j+e;m[#m+1]=k;m[#m+1]=j+e;m[#m+1]=v end
w.path(m)end
local function aT()local k,v={_(0.1,0.9,4)},{_(0.9,0.9,20)}for e=0,1 do w.path({k[1],k[2]-e,v[1],v[2]-e});local r,z={_(0.1,0.9,22)},{_(0.9,0.9,2)};w.path({r[1],r[2]-e,z[1],z[2]-e})end
end
local O={}O[1]=function(t)I(0.86,0.86,13);I(0.62,0.92,12)w.flag(0.5,0.4,24,14);aP(0.14,0.2,0.86,0.58,17,8);b9(0.5,0.58,7);af(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
O[2]=function()w.flag(0.42,0.42,40,10);aB(0.42,0.42,9,9,20,29,'dome')
cv(0.3,0.5,0.56,0.8,15,7,4)ak(0.1,0.16,0.88,0.6,18,2,8);I(0.85,0.85,13);I(0.1,0.9,12);return 46
end
O[3]=function()w.redcross(0.42,0.34,46,13)ak(0.52,0.54,0.88,0.84,13,1,3);ak(0.14,0.16,0.74,0.54,36,4,6);w.car(0.3,0.8,true);I(0.12,0.78,11);return 56
end
O[22]=function()w.redcross(0.4,0.4,30,11);ak(0.16,0.2,0.7,0.62,21,2,5);I(0.84,0.7,15);I(0.8,0.88,12);I(0.4,0.86,10);return 40 end
O[23]=function()aH(0.12,0.18,0.6,0.36,15,10,'u',5);I(0.84,0.36,15);I(0.86,0.66,14);U({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});bN(0.08,0.1,0.94,0.92);return 34 end
O[4]=function()w.car(0.5,0.88,true);w.flag(0.36,0.36,24,13)bo(0.16,0.18,0.76,0.66,22);b9(0.46,0.66,8)af(0.16,0.18,0.76,0.66,18,22,{dark=1});af(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
O[5]=function()bo(0.14,0.56,0.86,0.8,11,0);bi(0.2,0.5,0.7,7,5);bi(0.55,0.85,0.7,7,5)
U({0.16,0.8,0,0.16,0.8,11});U({0.5,0.8,0,0.5,0.8,11});U({0.84,0.8,0,0.84,0.8,11})ak(0.14,0.16,0.6,0.4,14,1,5,3);I(0.8,0.28,14);return 24
end
O[6]=function()bi(0.02,0.3,0.84,9,4);bi(0.34,0.62,0.84,9,4);bi(0.66,0.9,0.84,10,2);c6(0.84)
local j,g=_(0.5,0.56,33)aP(0.4,0.36,0.6,0.56,40,12);w.path({j-6,g-6,j-2,g-5,j-2,g,j-6,g-1,j-6,g-6,j-4,g-3,j-3,g-4});af(0.4,0.36,0.6,0.56,14,40,{})aP(0.08,0.28,0.92,0.58,14,8);af(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
O[7]=function()bi(0.3,0.62,0.8,8,0);bi(0.64,0.86,0.8,12,1);c6(0.8);aH(0.12,0.14,0.34,0.46,13,8,'v',1);aH(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
O[8]=function()for c=2,0,-1 do ak(0.12+c*0.26,0.7,0.34+c*0.26,0.84,8+(c%2)*8,1+c%2,0)end
U({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});U({0.55,0.6,34,0.55,0.6,18})
aH(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
O[9]=function(t)for c=0,5 do local k=c*1.05+0.5;if math.sin(k)+math.cos(k)>0 then I(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
if t%2==0 then
local j,g=_(0.5,0.5,34);w.path({j,g-13,j-2,g-11,j-2,g-8,j+2,g-8,j+2,g-11,j,g-13,j,g-8,j-4,g-5,j+6,g-9,j-4,g-5,j-2,g,j+2,g,j+3,g-7});aB(0.5,0.5,3,3,8,34)
else aB(0.5,0.5,4,1,8,44)end
ak(0.4,0.4,0.6,0.6,8,1,0);w.disc(0.5,0.5,17);w.disc(0.5,0.5,24)for c=0,5 do local k=c*1.05+0.5;if math.sin(k)+math.cos(k)<=0 then I(0.5+0.38*math.cos(k),0.5+0.38*math.sin(k),8)end end
return 46
end
O[10]=function()
local j,g=_(0.44,0.68,13);w.path({j-7,g-4,j+5,g+3,j+5,g-5,j-7,g-12,j-7,g-4,j-7,g-12,j-1,g-3,j+5,g-5})aP(0.16,0.22,0.74,0.66,20,9);af(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});I(0.86,0.56,14);I(0.6,0.88,11);return 36
end
O[20]=function(t,cA)local l=cA>=1950 and 52 or 34;ak(0.24,0.22,0.68,0.64,l,M(l/7),5);ak(0.16,0.2,0.86,0.8,8,1,7);return l+6 end
O[11]=function()aP(0.66,0.24,0.84,0.42,42,9);af(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bo(0.12,0.26,0.64,0.68,17);for c=0,2 do local C,K=0.16+c*0.16,0.27+c*0.16;U({C,0.68,0,C,0.68,11,K,0.68,11,K,0.68,0,C,0.68,4,K,0.68,4,K,0.68,8,C,0.68,8})end
af(0.12,0.26,0.64,0.68,0,17,{});w.car(0.46,0.88,true);return 54
end
O[12]=function()cv(0.2,0.14,0.8,0.7,19,12,6);I(0.12,0.88,11);I(0.9,0.82,12);return 38 end
O[13]=function(t,u,u,bs)if not bs then w.smoke(0.2,0.2,60,8);w.smoke(0.4,0.2,50,7)end
aB(0.86,0.72,6,6,0,12,'dome')for c=3,0,-1 do
local C,K=0.08+c*0.17,0.25+c*0.17
U({C,0.84,14,C,0.84,23,K,0.84,14,K,0.38,14,C,0.38,23,C,0.84,23})local k,v={_(C,0.84,23)},{_(C,0.38,23)};local r,z={_(K,0.38,14)},{_(K,0.84,14)}w.hatch(k[1],k[2],v[1],v[2],r[1],r[2],z[1],z[2],4);b7({C,0.84,14,C,0.84,23,C,0.38,23,K,0.38,14,K,0.84,14})
end
af(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aB(0.2,0.2,4,3,0,60);aB(0.4,0.2,4,3,0,50);bN(0.04,0.04,0.96,0.95);return 62
end
O[14]=function()local j,g=_(0.56,0.7,0)w.path({j-20,g-12,j-22,g-20,j-18,g-19,j-13,g-12,j+12,g+3,j+16,g+7,j+10,g+7,j-18,g-9,j-20,g-12})
w.path({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});w.path({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3,j-6,g-2,j-15,g+8})w.mark({j-22,g-20,j-18,g-19,j-13,g-12,j+16,g+7,j+10,g+7,j-18,g-9});w.mark({j-2,g-5,j+12,g-15,j+17,g-14,j+6,g-1});w.mark({j-5,g-2,j-16,g+8,j-11,g+9,j+4,g+3})
U({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for c=0,4 do U({0.05+c*0.2,0.73,0,0.15+c*0.2,0.73,0})end
aH(0.14,0.1,0.42,0.34,10,10,'v',0);aB(0.78,0.26,3,3,0,22);return 30
end
O[15]=function(u,u,u,bs)if not bs then w.smoke(0.74,0.6,38,9)end
aB(0.74,0.64,14,9,0,36);aB(0.3,0.72,14,9,0,34)ak(0.16,0.14,0.7,0.4,20,2,6);aB(0.84,0.2,3,2,0,54);return 56
end
O[16]=function()aB(0.48,0.48,11,13,26,40,'cone')U({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aB(0.48,0.48,3,3,0,26)
aH(0.1,0.16,0.26,0.24,8,6,'u',1);I(0.84,0.82,12);I(0.14,0.82,13);return 68
end
O[17]=function()for u,r in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local j,g=_(r[1],r[2],5);w.path({j-13,g,j+13,g,j,g-8,j,g+8});aB(r[1],r[2],15,15,0,5)end;aH(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
O[18]=function(t)for u,r in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local j,g=_(r[1],r[2],0);local A=r[3]local m={j-A,g,j-A*0.6,g-A*0.5,j-A*0.3,g-A*0.45,j,g-A*0.8,j+A*0.3,g-A*0.55,j+A*0.7,g-A*0.4,j+A,g,j-A,g}w.path(m);for c=0,4 do local k=j-A*0.6+c*A*0.3;w.path({k,g-2-c%3*2,k+4,g-4-c%2*2,k+3,g-1})end
w.mark(m)end
return 18
end
O[19]=function(t)local l=t%3==0 and 24 or 15
cL(0.18,0.68,0.64,11)if l>20 then bo(0.16,0.22,0.7,0.64,l)else aP(0.16,0.22,0.7,0.64,l,8)end
if l>20 then af(0.16,0.22,0.7,0.64,12,l,{nl=5,wh=5})end
af(0.16,0.22,0.7,0.64,0,aa(l,12),{nl=3,w=5,wh=4});if l<=20 then af(0.16,0.22,0.7,0.64,12,l,{})end
I(0.86,0.5,12);I(0.5,0.9,10);return l+10
end
O[21]=function()for u,r in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do a8(r[1],r[2],r[1]+0.32,r[2]+0.24,8,6,'u',2);U({r[1],r[2]+0.24,0,r[1],r[2]+0.24,8});U({r[1]+0.32,r[2]+0.24,0,r[1]+0.32,r[2]+0.24,8});ak(r[1]+0.03,r[2]+0.05,r[1]+0.29,r[2]+0.2,4,1,0)end
return 22
end
O.hall=function(t)w.flag(0.46,0.5,70,12);aP(0.37,0.42,0.57,0.62,46,24,2)local j,g=_(0.47,0.62,38);w.path({j-3,g-3,j+3,g,j+3,g+5,j-3,g+2,j-3,g-3,j,g+1,j+1,g-2})af(0.37,0.42,0.57,0.62,10,46,{});aP(0.1,0.2,0.88,0.6,20,9)af(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});I(0.14,0.86,11);I(0.86,0.84,12);return 82
end
O.flat=function(t)ak(0.18,0.22,0.82,0.54,60,9,7);I(0.3,0.8,12);I(0.7,0.82,13);w.car(0.5,0.94,t%2==0);return 62 end
O.bc=function(t)ak(0.3,0.24,0.66,0.58,76,12,6,3);ak(0.16,0.18,0.86,0.76,9,1,8);U({0.48,0.4,76,0.48,0.4,92});w.car(0.5,0.94,t%2==0);return 92 end
O.sq=function()for c=0,3 do local k=0.8+c*1.57;I(0.5+0.36*math.cos(k),0.5+0.36*math.sin(k),12)end;w.disc(0.5,0.5,9);w.disc(0.5,0.5,19);return 24 end
O.bank=function()cv(0.22,0.2,0.78,0.72,22,10,5);w.car(0.5,0.92,true);return 40 end
O.club=function(t)local k,v={_(0.2,0.62,22)},{_(0.66,0.62,22)}w.path({k[1],k[2],v[1],v[2],v[1],v[2]-9,k[1],k[2]-9,k[1],k[2],k[1]+3,k[2]-3,k[1]+6,k[2]-4,v[1]-5,v[2]-7,v[1]-3,v[2]-3});w.mark({k[1],k[2],v[1],v[2],v[1],v[2]-9,k[1],k[2]-9})
ak(0.14,0.2,0.74,0.64,18,1,0);b9(0.42,0.64,9);I(0.88,0.7,13);return 34
end
O.church=function(t)I(0.86,0.86,14);I(0.9,0.5,13)if t%2==0 then w.cross(0.3,0.66,56,11);aB(0.3,0.66,8,8,34,46,'dome')else w.cross(0.3,0.66,66,10);aP(0.2,0.56,0.4,0.76,38,28,2)end
af(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});a8(0.34,0.2,0.7,0.72,17,14,'v',3);af(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
O.park=function(t)for u,r in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do I(r[1],r[2],r[3])end
local j,g=_(0.52,0.56,0);w.path({j-6,g-2,j-1,g-2,j+4,g,j+9,g});w.path({j-10,g+2,j-4,g+3})w.disc(0.52,0.56,15,true);w.disc(0.52,0.56,18)for u,r in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do I(r[1],r[2],r[3])end
return 26
end
local function cT(t,r,aG,cA)if aG>=3 and cA>=1958 and t%5==0 then ak(0.2,0.24,0.8,0.56,54,8,7);I(0.84,0.8,12);I(0.5,0.86,13);return 56
elseif aG>=3 and t%5<=1 or aG==2 and t%6==0 then
ak(0.14,0.2,0.84,0.5,32,4,8);I(0.3,0.76,13);I(0.62,0.8,14);w.car(0.5,0.95,true);return 36
elseif aG>=2 and t%5==2 then
for c=2,0,-1 do aH(0.12+c*0.25,0.22,0.23,0.4,16,10,'v',2)end
I(0.36,0.84,10);I(0.74,0.86,11);return 30
elseif t%5==3 then
I(0.84,0.72,15);aH(0.16,0.2,0.5,0.42,13,11,t%2==0 and'u'or'v',3);b5(0.14,0.72,0.56,0.9,7);return 30
elseif t%5==4 then
aH(0.52,0.5,0.34,0.32,9,9,'u',2);aH(0.14,0.16,0.34,0.34,10,9,'v',1);I(0.8,0.26,14);I(0.24,0.78,12);return 28
end
I(0.18,0.8,13);aH(0.28,0.24,0.5,0.4,12,11,'u',3);bN(0.1,0.12,0.92,0.92);return 28
end
local function dj(t,eb)
local V={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for c,r in ipairs(V)do if not(eb and(c+t)%2==0 or w.lod>0 and c%3==2)then I(r[1],r[2],15+(t*7+c*5)%7,(t+c*3)%5<3)end end
return 26
end
local function cW(t)local l=t%3
if l==0 then b5(0.1,0.1,0.9,0.9,9)elseif l==1 then local m={};for c=0,9 do local s=0.1+c*0.09;local k,v=0.1,0.9;if c%2==1 then k,v=v,k end;for u,E in ipairs({k,s,0,v,s,0})do m[#m+1]=E end end;U(m)else for c=0,2 do for e=0,2 do if(c+e)%2==0 then aB(0.22+c*0.28,0.22+e*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function cs(t)local function bW(C,aA,K,al,q,dH)local m,G={C,aA,0},{}for c=0,q do local e=c/q;local ag=c%2==0 and 15-(t+c)%3*3 or 5+(t+c)%4*2;for u,E in ipairs({C+(K-C)*e,aA+(al-aA)*e,ag})do m[#m+1]=E end end
for u,E in ipairs({K,al,0,C,aA,0})do m[#m+1]=E end
U(m)if dH then local k,v,r,z={_(C,aA,0)},{_(K,al,0)},{_(K,al,8)},{_(C,aA,8)};w.hatch(k[1],k[2],v[1],v[2],r[1],r[2],z[1],z[2],3)end
b7(m)end
for c=0,3 do local j,g=_(0.2+c*0.2,0.84+(c%2)*0.06,0);w.path({j-4,g,j-1,g-4,j+3,g-3,j+5,g,j-4,g})end
bW(0.2,0.66,0.72,0.66,4);bW(0.72,0.66,0.72,0.2,3,true)U({0.3,0.3,0,0.6,0.5,16});bW(0.2,0.2,0.2,0.62,3);bW(0.2,0.2,0.72,0.2,4)return 24
end
local function cy(t)for c=0,3 do local j,g=_(0.25+(c*37+t*13)%50/100,0.25+(c*23+t*29)%55/100,0);w.path({j-4,g-4,j-1,g,j-1,g-6,j,g,j+3,g-5})end;return 6 end
local function ef(t)for c=0,2 do local j,g=_(0.3+c*0.2,0.7-c*0.22+(t+c)%3*0.1,0);w.path({j-12,g,j-7,g-2,j-2,g,j+3,g-2,j+8,g})end;return 2 end
local function ei()U({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});U({0.3,0.3,55,0.3,0.3,34})
af(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for c=0,4 do U({0.2+c*0.12,0.66,16,0.2+c*0.12,0.66,30})end
U({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});U({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local j,g=_(0.46,0.86,0);w.path({j-9,g,j-3,g-5,j+3,g-5,j+9,g,j-9,g});return 60
end
local function d_(l)local da=l and a.Home and a.Home.shape and a.Home.shape(l)or{2}local o,E=#da,0
for u,q in ipairs(da)do E=H(E,q)end
local z=0.16+E*0.11
local cf=4+o*9
local C=0.5-z/2
if l and a.Market and not a.Market.hasYard(l)then ak(0.18,0.2,0.8,0.56,36,4,7);I(0.4,0.8,12)
return 40 end
I(0.88,0.78,14);aP(C,0.24,C+z,0.62,cf,10);af(C,0.24,C+z,0.62,0,cf,{nl=aa(8,E+1),fl=o,wh=5});b5(0.16,0.74,0.6,0.9,7)return cf+14
end
au.KIND=O
local function dO(d,m,i,h)local t=aL(d*43+i,841,1000)local aG=m.class or 1
if h.t=='obj'then local o=O[h.k];local l=20;if not h.open then aT()end;if o then l=o(t,a.year,aG,not h.open)end;return l end
if h.t=='own'then
local e=h.o
if e.w and e.k=='raze'then U({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});U({0.4,0.26,47,0.4,0.26,26});return H(52,cs(t))end
if e.w then return ei()end
if e.k=='m'then local c=tonumber(e.s)or e.s;if c=='homes'or c=='social'then ak(0.12,0.5,0.86,0.74,26,3,8);ak(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(O[c]or O[20])(t,a.year,aG)end
if e.k=='firm'then
for u,o in ipairs(a.Biz.firms)do if o.id==e.f then local c=not a.Biz.retail(o)and 13 or o.fmt==1 and 21 or 19;return O[c](t,a.year,aG,o.cond<=0 or o.conserved)end end
return cy(t)elseif e.k=='shop'then w.smoke(0.8,0.3,40,7);aB(0.8,0.3,3,2,0,40);a8(0.1,0.16,0.4,0.84,13,9,'v');af(0.1,0.16,0.4,0.84,0,13,{nl=2});a8(0.42,0.4,0.72,0.84,13,9,'v');af(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif e.k=='store'then a8(0.1,0.16,0.88,0.7,15,10,'u',4);U({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});af(0.1,0.16,0.88,0.7,0,15,{});w.car(0.5,0.88,true);return 30
elseif e.k=='block'then local q=#e.g;ak(0.14,0.2,0.84,0.6,q*10+4,q,7,3);if math.abs(e.g[1][1])>=2 and math.abs(e.g[1][1])<=4 then cL(0.2,0.78,0.6,9)end;w.car(0.5,0.92,true);return q*10+8
elseif e.k=='rent'then ak(0.14,0.2,0.84,0.6,38,4,8,3);I(0.4,0.86,12);return 42
elseif e.k=='home'then
return d_(a.Works.homeAt(d,i))end
local j,g=_(0.5,0.78,0);w.path({j,g,j,g-12,j-9,g-12,j-9,g-20,j+9,g-20,j+9,g-12,j,g-12});w.mark({j-9,g-20,j+9,g-20,j+9,g-12,j-9,g-12})bN(0.08,0.08,0.93,0.93)if e.b=='house'then return cT(t,4,aG,a.year)elseif e.b=='wood'then return dj(t)elseif e.b=='ruin'then return cs(t)elseif e.b=='field'then return cW(t)
elseif e.b=='bld'and O[e.bk]then aT();return O[e.bk](t,a.year,aG,true)or 20 end
return 20
end
if O[h.t]then return O[h.t](t,a.year,aG)end
if h.t=='wood'then return dj(t)elseif h.t=='field'then return cW(t)elseif h.t=='ruin'then return cs(t)elseif h.t=='house'then return cT(t,h.c or 5,aG,a.year)end
return cy(t)end
local function d1(d,m,z,i,Q)local t=aL(d*53+z*400+(i+9)*20+Q+9,843,1000)if z==3 and Q-i>=6 or z~=3 and(m.class or 1)<=2 and m.river and Q-i>=8 then return ef(t)end
if t%3==0 then cy(t)end
end
local dp={[3]=1,[6]=1,hall=1}local function dD(d,m,z,Y)
w.begin(0,b2,479,bJ,aF,aN,bY,bZ)local bd={}for aC=18,-8,-1 do
for i=H(-5,aC-11),aa(11,aC+5)do
local Q=aC-i
local j,g=bY+(i-Q)*aF,bZ+(i+Q+1)*aN
if j>-aF and j<480+aF and g>b2-aN and g<bJ+aN+30 then
w.at(i,Q)if i>=0 and i<aD and Q>=0 and Q<aD then
local q=(z-1)*aD*aD+Q*aD+i+1
bd[Q*aD+i+1]=dO(d,m,q,Y[q])or 10
U({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(w.lod>1 and(i+Q)%2==0)then d1(d,m,z,i,Q)end
end
end
end
w.at(0,0)if not m.ghost then
for c=0,3 do w.car(0.6+(d*7+c*31)%50/10,({3,1,5,2})[c+1],true)end
for u,k in ipairs({2.96,3.04})do U({k,6,0,k,11,0});U({k,0,0,k,-6,0});U({6,k,0,11,k,0});U({0,k,0,-6,k,0})end
end
return w.tidy(),bd
end
function au.draw(d,z,Y)local r=au.cache
if not r or r.plan~=Y or r.d~=z or r.cid~=d then
local m=B.Cities()[d]
local N,bd
for dY=0,3 do w.lod=dY;N,bd=dD(d,m,z,Y);if#N<=800 then break end end
w.lod=0
r={plan=Y,d=z,cid=d,out=N,tall=bd}au.cache=r
end
w.show(r.out)return r
end
function au.spot(q)local i,Q=(q-1)%aD,M((q-1)/aD);return bY+(i-Q)*aF,bZ+(i+Q+1)*aN end
function au.touch(j,g)local bd=au.cache and au.cache.tall or{}for aC=2*aD-2,0,-1 do
for i=H(0,aC-aD+1),aa(aD-1,aC)do
local q=(aC-i)*aD+i+1
local dG,cR=au.spot(q)local a6=math.abs(j-dG)if a6<=aF and g<=cR+aN*(1-a6/aF)and g>=cR-H((bd[q]or 0)*(a6<aF*0.62 and 1 or 0),aN*(1-a6/aF))then return q end
end
end
end
function au.pick(q)local j,g=au.spot(q)local l=au.cache and au.cache.tall[q]or 20
a.g:polyline({j-aF+3,g,j,g-aN+3,j+aF-3,g})for e=0,3 do a.g:polyline({j-aF+1+e,g,j,g+aN-1-e,j+aF-1-e,g})end
local bT=H(b2+24,g-l-4)local f,cb={},false
for c=0,16 do
local E=c<=7 and c or M((7.5*7.5-(c-9)*(c-9))^0.5+0.5)if c>7 then E=H(0,E)end
local k,v=j-E,j+E
if cb then k,v=v,k end;cb=not cb
f[#f+1]=k;f[#f+1]=bT-c;f[#f+1]=v;f[#f+1]=bT-c
end
a.cut(j-9,bT-18,19,13);a.g:polyline(f);a.cut(j-2,bT-12,5,5)end
function au.label(q,t,X)
local j,g=au.spot(q)local E=15+M(utf8.len(t)*9.6)local bR,bp=S(j-M(E/2),2,478-E),g+aN-15
if bp+20>bJ then bp=bJ-20 end
a.cut(bR,bp,E,19);a.box(bR,bp,E,19)if X then a.ink(bR,bp,4,19)end
a.text(bR+(X and 5 or 2),bp,t,E-(X and 6 or 4),16,true)end
function au.named(h,a7)return dp[h.t=='obj'and h.k or h.t]and a7 end
D.reg('townart',{reset=function()au.cache=nil end})
end
