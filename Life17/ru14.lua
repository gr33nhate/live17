local B=L17
do
local a=B.V
local O,H,A,C,X=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,Q,q,M,ay,cZ=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local t=M.dice
local function J(U)return b(U[1],U[2])end
local function r()return a.elapsed or 0 end
local u={};a.Code=u
local K,a8=365,99999
u.YEAR,u.EVER=K,a8
function u.law(aB)aB=aB or 1
local function R(c,l)return a.roll(aB*131+17,870+c,l)end
local D=R(1,10)local aw=D<=3 and 1 or D<=7 and 2 or 3
local Z=R(2,10)
local a0=Z<=2 and 1868+R(3,50)or Z<=8 and 1920+R(3,75)or 9999
if aw==3 then a0=a0+25 elseif aw==1 then a0=a0-15 end
local dm=not(aw==1 and a.year>=1975)return{harsh=aw,death=a.year<a0,gone=a0,life=dm,top=aw==1 and 21 or aw==2 and 25 or 30,
k=aw==1 and 0.7 or aw==2 and 1 or 1.4,board=aw==1 and 12 or aw==2 and 18 or 25}end
local function dO(l,g,N,E)local W,k=l%10,l%100;return l..' '..(W==1 and k~=11 and g or W>=2 and W<=4 and(k<12 or k>14)and N or E)end
function u.span(w)if w>=90000 then return b('')end
if w<60 then return w..b(' .')end
local m=O(w/K);local W=O((w-m*K)/30.5)local D=m>0 and(a.ru and dO(m,'Ğ³Ğ¾Ğ´','Ğ³Ğ¾Ğ´Ğ°','Ğ»ĞµÑ‚')or m..(m==1 and' year'or' years'))or''if W>0 and m<10 then D=D..(D~=''and' 'or'')..(a.ru and W..' Ğ¼ĞµÑ.'or W..(W==1 and' month'or' months'))end
return D
end
local aH={{{'Ğ£'},15*K,1},{{'Ğ¢WCÅDO'},15*K,1},{{'özÁÇ^MÁ'},6*K},{{'øÁ'},2*K},{{'óêMÁÙ'},300},{{'Ğ“Á'},500},{{'óêJ'},120},{{'è^B×ÒQPDw'},4*K},
{{'öÒQPDw'},300},{{'Ğ£GdB×ÒQPDw'},240},{{'üJAEÒ'},270},{{'øPàMÇ^ÆP'},300},{{'À'},60},{{'ş '},150},{{'ö'},2*K},
{{'şÛNDw'},2*K,2},{{'ÀGw JU'},60},{{'Ğ¥J+OCJU'},90},{{'Ğ¯êqLU'},200},{{'şUqàELÍOT'},K},
}local function aD(D)for G,k in ipairs(aH)do if J(k[1])==D then return k end end end
function u.theft(d,l)local s=n.Cities()[d]local aM=A(500,(a.Civic.meanWeeklyWage(s)or 40)*52)return C(1.2*K*(A(0,l)/aM)^0.5)end
function u.term(d,l)return X(u.theft(d,l),45,30*K)end
function u.grand(d,l)return l>=cZ.base(d)*2 end
function u.threat(d,l)local I=u.law(n.Cities()[d].country)if u.grand(d,l)and I.harsh==3 and I.death then return b('NU^TO')end
local w=u.term(d,l)*I.k*1.25
if I.life and w>I.top*K then return b('L+UEGT')end
w=H(C(w),I.top*K)if not a.ru then return u.span(w)end
local m=O(w/K+0.5)return m>=1 and m..(m%10==1 and m%100~=11 and' Ğ³Ğ¾Ğ´Ğ° Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'or' Ğ»ĞµÑ‚ Ñ‚ÑÑ€ÑŒĞ¼Ñ‹')or O(w/30)..' Ğ¼ĞµÑ. Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'end
function Q.openCase(d,bd,bw,ad,bv)local k=aD(bd)
if k then ad=A(ad,k[2])end
local f=a.person
ad=C(ad*(1+0.25*H(4,q.terms)))if f and(f.probation or 0)>r()then ad=ad+A(10,O(ad/4));f.probation=nil end
if a.Mayor then a.Mayor.onCase(bd,ad)end
local s=n.Cities()[d]local aB=s and s.country or 1
local p=Q.legalCase
if p and p.country==aB then
if not p.charge:find(bd,1,true)then p.charge=p.charge..', '..a.lower(bd)end
p.fine=p.fine+bw
p.prisonDays=A(p.prisonDays,ad)+O(H(p.prisonDays,ad)/2)else
p={country=aB,cid=d,charge=bd,dueDay=r()+(bv or 3),fine=bw,prisonDays=ad,hasLawyer=false}
Q.legalCase=p
end
if k and k[3]==1 then p.kills=(p.kills or 0)+1 end
if k and k[3]==2 and a.Army and a.Army.war()then p.war=1 end
return p
end
function u.capital(p,I)I=I or u.law(p.country)return I.death and((p.kills or 0)>=2 or I.harsh>=2 and(p.kills or 0)>=1 or p.war==1 or I.harsh==3 and p.grand==1)or false
end
function u.range(p)local I=u.law(p.country)local w=p.prisonDays*I.k*u.soft(p)local g,N=C(w*0.75),C(w*1.25)local dz=N>I.top*K or(p.kills or 0)>=1
return H(g,I.top*K),H(N,I.top*K),u.capital(p,I)and'death'or dz and I.life and(N>I.top*K or(p.kills or 0)>=2 or I.harsh>=2)and'life'or nil
end
function u.soft(p)local k=1
if p.hasLawyer then k=k*(p.star and 0.6 or 0.78)end
if p.speech then k=k*(p.speech>=26 and 0.6 or p.speech>=16 and 0.75 or p.speech>0 and 0.88 or 1.1)end
if p.plea=='guilty'then k=k*0.7 elseif p.plea=='back'then k=k*0.55 end
return k
end
function u.fee(p,at)return C((35+H(p.prisonDays,25*K)*0.25)/5)*5*(at and 4 or 1)end
local dr=Q.mercy
function Q.mercy(p)local l,dN=dr(p)local P=p.prisonDays>10*K and 0.45 or p.prisonDays>2*K and 0.65 or p.prisonDays>200 and 0.85 or 1
if p.plea then P=0 end
return C((l+(p.star and 10 or 0))*P),dN
end
local function aq(V,D)a.log(b('÷'),D);if V then V.stopReason=D end;a.err=D end
local function by(f,ad,aD,p)Q.prisonDays=ad;Q.servedDays=0
f.traits=f.traits or{};f.traits.record=true
Q.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
q.enter(ad)q.kind,q.kills,q.crime,q.co,q.day=aD,p.kills,p.charge,p.country,r()q.kill=aD=='death'and r()+90+t(60)or nil
q.app,q.beg=nil,nil
M.push('law_said',{m=p.charge,s=aD or u.span(ad),d=ad})
if#M.q>1 then table.insert(M.q,1,table.remove(M.q))end
end
u.jail=by
local function dn(p,I)local l=p.kills or 0;return l>=2 and 50 or l==1 and(I.harsh==3 and 35 or I.harsh==2 and 14)or 0 end
function u.verdict(f,V)local p=Q.legalCase
local I=u.law(p.country)
if ay.hit((Q.mercy(p)))then
Q.legalCase=nil;ay.xp(6)if a.Purse then a.Purse.clear()end
return aq(V,b('÷RqJM&')..p.charge..b('H÷~LÆ@ [ChLQíôr*Ëp.'))
end
local w=C(p.prisonDays*I.k*u.soft(p)*(0.75+t(50)/100))local c4=u.capital(p,I)local di=not f.probation and q.terms==0 and not(f.traits and f.traits.record)if c4 and t(100)<=(I.harsh==3 and 60 or 35)*u.soft(p)+((p.kills or 0)>=2 and 20 or 0)then by(f,a8,'death',p);return aq(V,b('÷ ë=ã@RquNU^TOHĞ•DIÅ~*MÈrBÆOñ'))end
if I.life and(w>I.top*K or t(100)<=dn(p,I)*u.soft(p))then by(f,a8,'life',p);return aq(V,b('Ài=ã&L+UCpõOñ'))end
w=H(w,I.top*K)if di and w<=90 and f.cash<p.fine then
Q.legalCase=nil;f.probation=r()+180
return aq(V,b('ÀN×^J&Guî=ÇHÀ[XAChLQßFYCÈŞ.'))elseif f.cash>=p.fine and w<=21 or p.hasLawyer and w<=120 and a.roll(p.cid,r(),10)<=Q.countryLaw(p.country).courtIndep then
local l=H(f.cash,w<=21 and p.fine or p.fine+w*4)f.cash=f.cash-l;Q.legalCase=nil
return aq(V,b('÷ JO@íJÑ„&')..a.dollars(l)..'.')end
by(f,A(1,w),nil,p)aq(V,b('Ài=ã&')..u.span(w)..b(' õ.'))
end
function Q.hearing(f,V)local p=Q.legalCase
if not p or Q.prisonDays>0 then return end
if n.C(a.hero)~=p.country then
if not p.absent and r()>=p.dueDay+30 then
p.absent=r();p.prisonDays=C(p.prisonDays*1.15)+7;p.fine=O(p.fine*1.5)if V then V.stopReason=b('÷ ÆÁ ÛR:RNÁÎFBë=ã ÃLKDGñ')end
elseif p.absent and not p.kills and r()>(tonumber(p.absent)or p.dueDay)+u.limit(p)then
Q.legalCase=nil
aq(V,b('÷GuÓUDBDÁ&ÕAoq[ChÿH÷s=QPIÓCëîM fÜå.'))
end
return
end
if r()<p.dueDay then return end
if p.prisonDays>60 and not p.asked and not a.noEvents then
p.asked=1
if M.push('law_day',{c=p.cid,m=p.charge})then return end
end
u.verdict(f,V)end
function u.limit(p)return X(p.prisonDays,3*K,15*K)end
M.add({law_day={must=true,t={'ş '},x={'Ğ—M LFZ-ÄëÁqNGH÷VISV&{m}H÷~LOáÖËp&ûÀX{|}FÄTV?ı şEA ÅS.'},
o=function(f)local p=Q.legalCase or{prisonDays=1,cid=1,country=1}local h={{{'örhëYõH÷=EpÿS'},function()if p.speech or p.hasLawyer then return b('Ğ“=ã@B[HúÚëßÇ^ËMFz^SM .')end
p.speech=ay.hit((ay.calc(25,{{k=5,w=5},{k=4,w=3}})))and 8 or-6
return p.speech>0 and b('ĞwQAVF=ã@BHöEWGEBL-P=Îæ.')or b('ĞwQAVF=ã@BH÷~odLfP *ä.')end},
{{'ÀiYõRrBJToõ'},function()p.plea='guilty';return b('ö MCDMEHúJÓO~hVFÔGuç+KWGñ')end}}
local bB=a.Purse and a.Purse.owed()or 0
if bB>0 and f.cash>=bB*0.5 then h[3]={{'Ğ’ĞµÑ€Ğ½ÑƒÑ‚ÑŒ Ğ´ĞµĞ½ÑŒĞ³Ğ¸: '..a.dollars(H(f.cash,bB)),'Give the money back: '..a.dollars(H(f.cash,bB))},function()a.Purse.seize();p.plea='back';p.grand=nil;return b('Ğ§ôXRNÌßéTÌH÷Rğ×CAeIÌß.')end}end
return h
end},law_said={must=true,jail=true,quiet=true,t={'À'},x={'{m}HöCDMFÓCFÄMH÷~SM GUFÛ pŞ.'},o=function(G,g)
local D=g.s=='death'and b('÷NY~THĞ§NÛ i-VCÎùAë=ã ÃLŞHşEÑZEÒÔÈM=ÊàEBÆìEL@=OHĞ˜BBJñ')
or g.s=='life'and b('ó+UCpõOHüÃRğ×C×îÖoqNÛ UEVHÀi=ã ÒÔÈM=Q.')or b('÷: ')..tostring(g.s)..b('HúM=ÊÒÔyOCÎù.')
return{{{'öîÊD'},function()return D end},{{'óÆìLZS'},function()return D..b(' À=Z@HøCOİ.')end}}end},law_eve={must=true,jail=true,quiet=true,t={'ÀİsORN'},x={'úJOuëÁqäéçT+FAhyzFB[EhX@HØAGHĞ—AU]Z-ÄSíJI*ÒO.'},
o={{{'øÃÊÕÒ'},{stress=-20,mood=10},{'ÀÃE×EÏÇHÀEpAÙ]Bî=.'}},{{'÷ÊÒ'},{stress=-15},{'ü UBPX~L@.'}}}},
})local function aP(l,D)q.kind,q.kill=nil,nil
q.total=q.served+l;Q.prisonDays=A(1,l)a.log(b('÷'),D);a.err=D
end
function u.appeal(at)local f=a.person
if q.app then return false,b('Ğ–MÈrïCJfP.')end
if not q.kind and r()-(q.day or-99)>31 then return false,b('ĞœÎù *MÈrÆÁ.')end
local af=u.appealFee(at)if f.cash<af then return false,b('ø ')..a.dollars(af)..'.'end
return B.tx(function()
f.cash=f.cash-af;q.app=1
local l=u.appealOdds(at)if not ay.hit(l)then a.err=b('Ğ–MÈrfOÏHĞ‘áAJoFqN.');a.log(b('÷'),a.err);return true end
local I=u.law(q.co)
if q.kind=='death'and I.life then q.kind,q.kill='life',nil;a.err=b('üIpOBL+Ç]põOô.');a.log(b('÷'),a.err)elseif q.kind then aP(C(I.top*K*0.8),b('ö^ YY@ z^G&')..u.span(C(I.top*K*0.8))..'.')
else local w=A(1,C(Q.prisonDays*(0.45+t(30)/100)));aP(w,b('ö^ J@ GHúDMİ&')..u.span(w)..'.')end
return true
end)end
function u.appealFee(at)return C((60+H(q.total,25*K)*0.15)/5)*5*(at and 4 or 1)end
function u.appealOdds(at)return X(14+Q.countryLaw(q.co).courtIndep*3+(at and 22 or 0)+ay.s(4)*2,5,80)end
function u.begOdds()local f,m=a.person,q.served/K
return X(C(6+m*3+ay.fame(n.S(a.hero))/8+(q.guard-50)/5+(f.vet and 8 or 0)-(q.kills or 0)*8+((f.mood or 50)>60 and 2 or 0)),2,70)
end
function u.beg()if q.beg and r()-q.beg<180 then return false,b('ÀGO~SõKJéLXHş+^Eîsõÿà&').. 180-(r()-q.beg)..'.'end
return B.tx(function()q.beg=r()if not ay.hit(u.begOdds())then a.err=b('úV&ûèfÅUıHĞ‘[CyÃCOàEV.');return true end
if q.kind=='death'then q.kind,q.kill='life',nil;a.err=b('ó@=O:RÉETBL+UCpõOñ');a.log(b('÷'),a.err)elseif q.kind=='life'then aP(15*K,b('ó@=O:RÉEL+UEDMİI15 V.'))
else aP(A(1,O(Q.prisonDays/2)),b('ó@=O&DQuGêJÿÁRwñ'))end
return true
end)end
function u.board()if q.kind=='death'then return a8 end
if q.kind=='life'then return u.law(q.co).board*K end
return C(q.total*(q.total>8*K and 0.66 or 0.5))end
function u.day(f,V)if q.kind then Q.prisonDays=a8 end
if q.kill then
if r()>=q.kill-1 and not q.eve and not a.noEvents then q.eve=1;M.push('law_eve',{})end
if r()>=q.kill and not(M.q[1]and M.q[1].k=='law_eve')then
q.kill=nil
if t(100)<=8 then q.kind='life';aq(V,b('øAJVCëÁ åNFpíBÛ æ&TIf+YHĞ¢ğIÑÄL+Uñ'));return end
f.alive=false;f.health=0;f.deathCause='verdict';Q.prisonDays=0
Q.checkDeathBio()return
end
end
if q.served%90==0 and q.served>0 and t(28)==1 and q.kind~='death'then
if q.kind=='life'then aP(20*K,b('ĞOD&L+UCpOBoùQõ X.'))
elseif(q.kills or 0)>0 then aP(A(1,C(Q.prisonDays*0.8)),b('ĞOD&GuDM *Şõ äDIWGñ'))else aP(Q.prisonDays<K and 1 or C(Q.prisonDays*0.6),b('ĞOD:éDJhJOFGBJÿõ.'))end
if V then V.stopReason=a.err end
end
end
function u.left()if q.kill then return b('TINÛ +&')..A(0,q.kill-r())end
if q.kind=='life'then return b('L+ÔtfeE')..u.span(q.served)end
return b('DMİI')..u.span(Q.prisonDays)..b('  ')..u.span(A(q.total,Q.prisonDays+q.served))
end
local function bO()a.screen=a.jailed()and'prison'or'law'end
local function dB()if not a.jailed()then bO();return end
a.header(b('Ğ–MÈdBÆO'),u.left())local m=a.wrap(b('Ài=ã&')..(q.crime or b(''))..'. '..(q.kind=='death'and b('÷NY~T.')or q.kind=='life'and b('ó+UCpõOñ')or u.span(q.total)..'.'),76,444,25,3)+10
local function bH(be)return function()local ag,W=be();if not ag then a.err=W end end end
a.bold(16,m,b('úM=Êë=ã'),448,20)local cC=not q.kind and r()-(q.day or-99)>31
m=a.wrap(q.app and b('Ğ–MÈrïCJfPFZG^J hN.')or cC and b('Ğ–MÈrNKyğ×^ÎùHúÚÆÁ.')
or b('ú*LTHĞ£&GuWGCwFTIeõK*L+UFL+UC*G.'),m+28,444,23)+6
if not q.app and not cC then
a.btn(8,m,464,56,b('úÇ^wTKt')..a.dollars(u.appealFee())..' Â· '..u.appealOdds()..'%',bH(function()return u.appeal()end))
a.btn(8,m+62,464,56,b('Ğ—YO^t')..a.dollars(u.appealFee(true))..' Â· '..u.appealOdds(true)..'%',bH(function()return u.appeal(true)end));m=m+128
end
a.bold(16,m,b('ÀGìEL@=O'),448,20)m=a.wrap(b('Ğ‘ÎQUFJéLXHóÒõKfeÇCXFÉUDFweÇCpîBBÈÜCfUO~qJU.'),m+28,444,23)+6
a.btn(8,m,464,56,b('øÃÊÆOCt')..u.begOdds()..'%',bH(u.beg));m=m+70
a.bold(16,m,b('şİGUCİwO'),448,20)local N=u.board()-q.served
m=a.wrap(q.kind=='death'and b('Ài=ãÁÇ uTBWÃ~hîV.')or N>0 and b('üÃRîÖoqNÛ&')..u.span(N)..'.'or b('üÃ~ZAoRîQ.'),m+28,444,23)+6
if N<=0 then a.btn(8,m,464,56,b('ÀGìÕGU'),bH(q.parole))end
a.bottom(bO)end
local function c8()local aB=n.C(a.hero)local I=u.law(aB)a.header(b('Ğ£[=Ç^W'),n.title(n.Countries()[aB]or{})or'')
local m=a.wrap((I.harsh==1 and b('ØWdæH')or I.harsh==2 and b('ØWdÈÇH')or b('ØWdG×H'))..(I.death and b('÷NY~TIÉ&ADw')..(I.harsh==1 and b(' +Wæ P=')or'')..b('FÛNDERÌ')..(I.harsh==3 and b(' BJR^TÇH')or'. ')or b('÷NU^TBVH'))
..(I.life and b('Ğ•DIL+UH')or b('ó+UEVH'))..b('÷^[^G&')..u.span(I.top*K)..'.',74,444,24)+10
local d=n.S(a.hero)or 1
local a6=(a.Civic.meanWeeklyWage(n.Cities()[d])or 40)
local dC={{{'ĞœPT~J'},12},{{'üJAEÒ'},270},{{'Ğ“Á'},500},{{'özÁÇ^MÁ'},6*K},{{'Ğ£'},15*K},{{'öŞB*LD'},2*K},{{'ÀXLUCÍ'},300},{{'şÛNDw'},2*K},
{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(a6*52),'Treasury: taking '..a.money(a6*52)},u.theft(d,a6*52)},{{'ĞšĞ°Ğ·Ğ½Ğ°: Ğ²Ğ·ÑÑ‚ÑŒ '..a.money(a6*5200),'Treasury: taking '..a.money(a6*5200)},u.theft(d,a6*5200)},}for G,R in ipairs(dC)do
a.text(16,m,J(R[1]),270,18);a.bold(290,m,'~ '..u.span(H(I.top*K,A(1,C(R[2]*I.k)))),182,18);a.line(14,m+25,466,m+25);m=m+30
end
a.wrap(b('öZG^GuÏ+C*VòHøÎWEÍ ËoõHÀiYOFwQFÅIBwJK+ JÿõHĞ—AJOù^ÍEçÅV&NÛ +WEÖàEpGõFÎBOÄhL.'),m+6,444,22)
a.bottom(bO)end
function u.card(p,m)local f=a.person
local g,N,a4=u.range(p)a.card(8,m,464,118)a.bold(16,m+8,b('ş: ')..p.charge,444,19)a.text(16,m+36,b('÷: ')..(g>=N and u.span(N)or u.span(g)..' â€“ '..u.span(N))..(N<=30 and b('  Ñ„ ')..a.dollars(p.fine)or''),444,17)
a.text(16,m+60,a4=='death'and b('öÒ*NY~T')or a4=='life'and b('öÒÔL+U')or b('ö~NAhGS'),444,17)local w=p.dueDay-r()
a.text(16,m+86,p.absent and b('İïedpUFÕÒ^P')or w>0 and b('  ')..w..b(' .')or b('  Á'),444,17)m=m+126
if not p.hasLawyer then
local function cy(at)return function()
local l=u.fee(p,at)if f.cash<l then a.err=b('ø ')..a.dollars(l)..'.';return end
B.tx(function()f.cash=f.cash-l;p.hasLawyer=true;p.star=at and 1 or nil end)end end
a.btn(8,m,228,58,b('ĞwTKt')..a.money(u.fee(p)),cy());a.btn(244,m,228,58,b('Ğ˜ÉÇ^t')..a.money(u.fee(p,true)),cy(true))
else a.text(16,m+16,p.star and b('Ğ—YO^wTKZKG.')or b('ĞwTKZSíupsOõ.'),448,18)end
m=m+64
if Q.defend and not p.speech then a.btn(8,m,464,58,b('ÀXZìÅIÒrt2 '),Q.defend);m=m+66 end
local dq,du=Q.mercy(p);a.text(16,m,b('úõ: ')..dq..b('  100 Â· ')..ay.why(du,2),448,15)return m+24
end
B.reg('code',{extra=function()return{k=q.kind,n=q.kills,c=q.crime,o=q.co,d=q.day,x=q.kill,a=q.app,b=q.beg,e=q.eve}end,
setExtra=function(x)q.kind,q.kills,q.crime,q.co,q.day,q.kill,q.app,q.beg,q.eve=x.k,x.n,x.c,x.o,x.d,x.x,x.a,x.b,x.e end,reset=function()q.kind,q.kills,q.crime,q.co,q.day,q.kill,q.app,q.beg,q.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=dB,law_code=c8},})
end
do
local a=B.V
local O,H,A,C,X=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,al=a.L,a.roll
local n,ai,ba,M,aX,a9,ap,aA,am=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=M.dice
local function J(U)return b(U[1],U[2])end
local function r()return a.elapsed or 0 end
local function ao(d)return n.title(n.Cities()[d])end
local function aF(f,bj,dH)f.mood=X((f.mood or 60)+bj,0,100);f.stress=X((f.stress or 0)+dH,0,100)end
local function aR(d,l)if a.Politics then a.Politics.addFame(d,l)end end
local aa
local function bS()return{hits={},plan=nil,met={}}end
aa=bS()local aG={}a.Doom=aG
function aG.hits()return aa.hits end
local function aT(cw,ag,R)local aV,c={[cw]=0},{cw};local k=1
while c[k]do local i=c[k];k=k+1
if ag(i)then return i end
if aV[i]<(R or 1)then for w=1,6 do local v=n.near(i,w);if v and not aV[v]then aV[v]=aV[i]+1;c[#c+1]=v end end end
end
end
local aH={tsunami={{'Ğ¦'},{'÷YMAÒCFBVBLMBÈJIÜHóZ]ÔòÌİI×CÜHø+EjA{c} [CV.'},150,0.55,45,function(z)return aT(z,function(i)return n.W(i)==0 end)end},
quake={{'Ğ—'},{'÷juåH÷YMApePALÓFLZ]p[MHö jC{c} DMIDŞITÓ~V~DY.'},130,0.62,40,function(z)return aT(z,function(i)return n.T(i)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“JF*WZzõRX@BÑåFÆÌËHø jÕ]{c} V^eIUFBq+AÁKN^+.'},170,0.5,35,function(z)return aT(z,function(i)return n.T(i)==3 end)end},
storm={{'Ğ£'},{'öVN  ÜBqjA{c} Bî@ éİs+]LFLBELå.'},60,0.85,25,function()return true end},blaze={{'öPæ^L'},{'ØãPİI*ËCHü rjA{c} DMEwCeFAzd^DKTuÎ.'},100,0.75,30,function(G,s)return s.class>=2 end},
dam={{'ÀGÜyfÇ'},{'Àf*×CjA{c} h×NMAÎÇHöXAëAUõ BpJAÒDFdBğ×CÑÙ.'},110,0.7,35,function(z)return aT(z,function(i)return n.W(i)and n.W(i)~=0 or n.T(i)==2 end)end},
stone={{'Ğœ'},{'ö LeIY jÕ]{c} DMEA[ùHúÔME*ÜUÌõ ÿHÀGÑ„ÎãAsKEàEJ.'},80,0.8,20,function(z)return al(z,771,4)==1 end},
}local cW={'tsunami','quake','volcano','storm','blaze','dam','stone'}aG.KIND=aH
local function cJ(f,l)if f.energy<l+4 then a.err=b('ø .');return false end;f.energy=f.energy-l;return true end
local cX={{{'öÙæÊõ^ pM= (30 @)'},function(f,cs)
if not cJ(f,30)then return false end
local l=1+t(4);aR(cs.cid,14);aF(f,12,8);ba.gainCraft(f,12,3)if am then am.add(b('Ğ‘sAyjC')..ao(cs.cid)..b('HĞ˜-L pM=RRÙÿ@Bõ&')..l..'.')end
a.err=b('öRÙÿ@Bõ&')..l..b('HúÚÆ@FYÜKBD[.')end},{{'÷ÊwÁ ÈG'},function(f)aa.keep=r();aF(f,-6,4);a.err=b('öR+îBôXFWAB-Ä=.')end},
{{'Ğ£B jAqeù'},function(f)f.satiety=A(10,(f.satiety or 50)-15);aF(f,-8,6);a.err=b('şjAL*PàHöNSC*TFåA.')end},
}for k,w in pairs(aH)do a9.KINDS[k]={weeks=4,care=-1,econ=-4,t=w[1],x=w[2],e={'Ğ“jézY *UEÎù&L=*ÅO^pÜÙFÌdzæFAùedBõBñ'},o=cX}end
function aG.strike(aD,d)local w,s,f=aH[aD],n.Cities()[d],a.person
if not w or not s or s.ghost then return false end
local cv=n.S(a.hero)==d and not(a.jailed and a.jailed())for i=#aX.mods,1,-1 do local W=aX.mods[i];if W.cid==d and W.ruin then table.remove(aX.mods,i)end end
aa.hits[d]={k=aD,d=r(),y=a.year,n=s.live or s.pop}aX.mods[#aX.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=w[3],total=w[3],ruin=1}s.basePop=s.basePop or s.pop;s.live=A(40,O((s.live or s.pop)*w[4]));s.pop=s.live;s.children,s.seniors=nil,nil
local a3=ap.ownedHome[d];local bA
if a3 then a3.cond=A(1,(a3.cond or 5)-3-t(4));a3.tenant=false;bA=b('ö Õ]LÅÁ.')end
for G,y in ipairs(a.Biz.firms)do if y.cid==d then y.cond=A(1,y.cond-4);y.stock=O(y.stock/3);y.idle=2;bA=b('öCÍELDJM.')end end
for G,E in ipairs(a.Know.contacts)do if E.cid==d then E.trust=X((E.trust or 20)+(cv and 8 or 0),0,100)end end
a9.spawn(aD,d)a.layerKey=nil
if bA then a.log(b('À'),ao(d)..': '..bA)end
if cv then
if ap.lease and ap.lease.cid==d and t(2)==1 then ap.lease=nil;ap.syncHousing()end
local dF=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=w[5]-dF then f.health=A(4,f.health-14-t(16));a.Body.hurt(f,({'ribs','arm','leg','head'})[t(4)],J(w[1])..'.')end
if f.alive and t(100)<=2 then a.Body.die('luck',J(w[1])..b('HĞ“j DG@BÉBV.'));return true end
if am then am.add(J(w[1])..': '..ao(d)..b('HödBÙ.'),true)end
end
return true
end
function aG.text(d)local z=aa.hits[d]if not z or am.ruinLevel(d)<=0 then return nil end
return J(aH[z.k][1])..', '..z.y,M.say(aH[z.k][2],{c=d})..b(' şEsdÎI@B')..a.num(z.n)..b(' .')
end
local dy=am.ruinText
function am.ruinText(d)local g,N=aG.text(d);if g then return g,N end;return dy(d)end
M.add({dm_omen={thing=true,t={'÷ÈBXŞ'},x={'Ğ“j {c}FJ+CGH÷ÈB[AXKEjFAOBWæHÀù +KEJ+EH÷ÙiBfKBÈJõK.'},o={
{{'÷ŞÊeBBÿBL×'},function(f)aa.keep=r();aF(f,0,6);return b('÷İsBÃHúÚÆ@FÒÔBBàEN.')end},
{{'Ğ£Ê*+Íõ'},{stress=-2},{'Ğ‘@VdÉI*wMFGAÉI*THĞ ÊDG.'}},{{'ÀssìJ'},function(f)if t(10)<=f.stats[5]then aa.warn=true;aR(n.S(a.hero)or 1,8);return b('öRîMBBfÜBLMHøAßæ^îä.')end;return b('÷VIpÃM&û÷ÈæHÀiÄusOõı.')end}}},
dm_come={t={'Ğ“jFWZGEV'},x={'ödSMBÈ ÑZFÔyVChEpH{c}&ÏùAYYVßFAÕ= r+Á VHĞ£ WXùANsHûödLÒÊ@BfV?ı'},o={
{{'èJIpMdt25 @'},function(f)if not cJ(f,25)then return false end;local E=n.S(a.hero);aR(E,10);aF(f,10,0);for G,W in ipairs(aX.mods)do if W.cid==E and W.ruin then W.left=A(1,W.left-6)end end;return b('üRNrfÜËIùP~ÏùHÀX +^YB×ÎrûúÜZı.')end},
{{'úÊeB* t$20'},{cash=-20,fame=12,mood=10,honor=3},{'Ğ¥ JMBAäHö]ZCMBå.'}},{{'Ğ˜QFÄDMİIÛ '},function(f)local l=6+t(24);f.cash=f.cash+l;aF(f,-14,10);if a.Street then local D=a.Street.get();D.rep=H(100,D.rep+2)end;if t(4)==1 then a.EduLaw.openCase(n.S(a.hero),b('ĞœÁ'),60,30,3);return b('ø ')..a.dollars(l)..b('HóZRqYÁ Qz.')end;return b('ø ')..a.dollars(l)..b('éVW^W@ñ')end},
{{'ÀGDEÆBEÏù'},{mood=-8},{'øADeCP&ûĞœdrÁHüõ Ù]ı.'}}}},})local dx=ap.onHexEnter
function ap.onHexEnter(z)dx(z)
local E=n.S(z);local c=E and aa.hits[E]if c and am.ruinLevel(E)>25 and aa.met[E]~=c.d and c.d<r()then aa.met[E]=c.d;if M.push('dm_come',{c=E})then aa.door=true end end
end
function aG.door()if aa.door then aa.door=nil;return M.q[1]~=nil end end
local function db(f)
local Z=aa.plan
if Z then
if r()<Z.d then return end
aa.plan=nil
if Z.c==n.S(a.hero)and aa.warn then aa.warn=nil;aR(Z.c,15)end
local c5=f.cash
aG.strike(Z.k,Z.c)if f.alive and Z.c==n.S(a.hero)and not(aa.keep and r()-aa.keep<15)then local l=H(O(c5*0.2),150);if l>0 then f.cash=f.cash-l;a.log(b('À'),b('ÀX pM]DMİI')..a.dollars(l))end end
return
end
if r()<60 or t(64)>1 or a9.pending then return end
local ae=n.Cities()local d=t(7)==1 and n.S(a.hero)or t(#ae)local s=ae[d]if s.ghost or am.ruinLevel(d)>0 then return end
local ag={}for G,k in ipairs(cW)do if aH[k][6](s.cells[1],s)then ag[#ag+1]=k end end
if#ag==0 then return end
aa.plan={k=ag[t(#ag)],c=d,d=r()+7+t(7)}if d==n.S(a.hero)and t(3)>1 then M.push('dm_omen',{c=d})end
end
local S={list={},next=90}local e={}a.Great=e
local aj={rail={{'Ğ–PÛY~j'},90,{'LÛAEÒEjÓ'},1840},
road={{'Ğ‘[~j'},70,{'İ&ÊDÅCB'},1900},dam={{'Àf*qÑGçù'},110,{'JfABÖRàEJ'},1890},
light={{'Ğœ'},40,{'ÛÇ^Nà BZ='},0},mast={{'Ğ '},60,{'ËAJUSíM'},1922},air={{'ĞÑ'},100,{'[Áé[^'},1925},
stat={{'Ğœ'},35,{'ãÕDIBëÛCqÑ„ZJÙ'},0},park={{'ØLsO'},45,{'DR BY'},1880},star={{'ú'},55,{'ÁÇFWdBÇCU'},0},
}local bL={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=aj
local cS={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for G,j in ipairs(S.list)do if j.k=='mast'and j.e then return true end end end
local function bt(d,k)for G,j in ipairs(S.list)do if j.c==d and(not k or j.k==k)then return j end end end
e.of=bt
local function b5(d,k)local z=n.cityHex(d)if k=='rail'or k=='road'then return z end
local cK={};for G,j in ipairs(S.list)do cK[j.h]=true end
local function bf(i)if n.S(i)or n.W(i)~=nil or cK[i]then return false end;for w=1,6 do local v=n.near(i,w);if v and n.road(i,v)then return false end end;return true end
local cL={light=function(i)return aT(i,function(v)return n.W(v)==0 end)end,star=function(i)return n.T(i)>=2 end,dam=function(i)return n.T(i)>=2 or aT(i,function(v)return n.W(v)end)end,park=function(i)return n.B(i)==1 or n.T(i)==3 end,air=function(i)return n.T(i)==1 end}
return aT(z,function(i)return bf(i)and(not cL[k]or cL[k](i))end,2)end
local function bC(d,k)return n.roadPath(n.cityHex(d),k=='rail'and function(i)local E=n.S(i);return E and E~=d and n.Cities()[E].station end or function(i)local E=n.S(i);return E and E~=d and n.Cities()[E].class>=H(3,n.Cities()[d].class+1)end)end
function e.fits(d,k)local s,j=n.Cities()[d],aj[k]if s.ghost or a.year<j[4]or bt(d,k)then return false end
if k=='rail'then return not s.station and bC(d,k)~=nil end
if k=='air'then return not s.air and s.class>=2 and b5(d,k)~=nil end
if k=='road'then return bC(d,k)~=nil end
return b5(d,k)~=nil
end
local function a2(j)return aj[j.k][2]end
function e.start(d,k,bi)local j={k=k,c=d,h=b5(d,k),p=0,y=a.year,me=0,st=0,my=bi or nil}S.list[#S.list+1]=j;a.layerKey=nil
a.log(b('öPT~DGT'),J(aj[k][1])..': '..ao(d)..b('HèfdYMÃ.'))
a9.news=J(aj[k][1])..': '..ao(d)return j
end
local function ck(j)local s=n.Cities()[j.c]if j.k=='rail'then local c=bC(j.c,'rail');if j.r then c=j.r elseif c then j.r=c end;if c then n.layRail(c)end
elseif j.k=='air'then s.air,s.futureAir=true,nil
elseif j.k=='road'and not j.r then j.r=bC(j.c,'road');if j.r then n.paveRoad(j.r,4)end end
end
function e.name(j)return J(aj[j.k][1])..(j.nm and' Â«'..j.nm..'Â»'or'')end
local function dh(j)j.e=a.year;ck(j)if j.me>=25 then j.nm=a.person.name;aR(j.c,25);aF(a.person,20,-15);if am then am.add(b('şDGU&')..J(aj[j.k][1])..', '..ao(j.c)..b('HøASCoC.'))end end
a.log(b('öPT~DGT'),e.name(j)..', '..ao(j.c)..b('&fÜZHĞ¢ğIÎI')..J(aj[j.k][3])..'.')a9.news=e.name(j)..': '..ao(j.c);a.layerKey=nil;ai.refresh()if n.S(a.hero)==j.c then M.push('gw_open',{n=J(aj[j.k][1]),c=j.c})end
end
local function bk(j,l)j.p=j.p+l;if j.p>=a2(j)and not j.e then dh(j)end end
function e.give(j,l)local f=a.person
if f.cash<l then a.err=b('øCQÖ+.');return false end
return B.tx(function()f.cash=f.cash-l;j.me=j.me+O(l/40);a.Purse.note(j.c,l);a.err=b('şeBByVHöqpÃMByOrÓSP.');bk(j,l/e.point(j.c));return true end)
end
function e.point(d)return a.Politics.big(d,100)end
function e.total(d,k)return aj[k][2]*e.point(d)end
function e.work(j)local f=a.person
if n.S(a.hero)~=j.c then a.err=b('÷GêyjC')..ao(j.c)..'.';return false end
if j.day==r()then a.err=b('÷*ïCfJfY.');return false end
if f.energy<30 then a.err=b('øïÔ30 XGD.');return false end
if not aA.spend(300)then return false end
return B.tx(function()j.day=r();f.energy=f.energy-26;local aM=6+n.Cities()[j.c].class;f.cash=f.cash+aM;j.me=j.me+1;ba.gainCraft(f,4,1)
a.err=b('÷  : +')..a.dollars(aM)..'. '..J(({{'ödL@BDEYùÊæ^BXRÌÏ&L O]M Á.'},{'ÀGJ Yi=M [ùCÉELÃ.'},{'÷ Î=RÔİsO^jHúÚáÖPÁ.'}})[t(3)])
bk(j,1.5);if t(5)==1 then M.push('gw_'..({'find','risk','song'})[t(3)],{c=j.c,n=J(aj[j.k][1])})end
return true
end)end
e.COST=600
function e.propose(d,k)local f=a.person
local dp=a.Politics and a.Politics.mayorCid==d
if#S.list>0 then for G,j in ipairs(S.list)do if j.c==d and not j.e then a.err=b('Ğ“j ïCDGSHşCPæCDGBJrÚhLV.');return false end end end
if not dp and a.Politics and a.Politics.getFame(d)<25 then a.err=b('öRîõFWAKQ&Ì*ÉUDI25.');return false end
if f.cash<e.COST then a.err=b('ÀGKBğ×RU&')..a.dollars(e.COST)..'.';return false end
return B.tx(function()f.cash=f.cash-e.COST;local j=e.start(d,k,true);j.me=15;bk(j,12);aR(d,8);a.err=b('Ğ§NÁ ëÏHÀN×^Wup@B×.');return true end)end
local function c9()for G,j in ipairs(S.list)do if j.c==n.S(a.hero)and not j.e then return j end end end
local function a7(l)return function()local j=c9();if j then bk(j,l)end end end
M.add({gw_open={t={'ú'},x={'úÉFeZTFÅI*juÌH{n}&ZwHøOùdhÅFerğàÜAWp.'},o={
{{'Ğ‘Iyğw]'},{mood=12,fame=3},{'øAÈÿ^Ñ„ZJÑ„BdÕ]qWHürYõKäÿñ'}},{{'ÀiBUõFWAOW'},{mood=10,stress=-14},{'÷ZG TM&ûĞ¯ ZCõõFWAı.'}}}},
gw_find={t={'ÀX Ñ„ÓeZ'},x={'ü= L HöÌBÏY~ùF^ßAVFB*DS.'},o={{{'úÊy'},function(f)a7(-3)();aR(n.S(a.hero)or 1,8);aF(f,10,0);return b('÷GêDMA*+ÍõHÀùADKL DFÎBLÆS.')end},{{'ÀGÊoz'},{cash=35,honor=-3},{'Ğo DÌ BÁ DÅCÈU.'}},{{'ØGÊÈJUF*äD'},function()a7(4)();return b('÷ ZE~BXU^oiHÀEVe]Uä]D*LÁ.')end}}},
gw_risk={t={'÷GuãS'},x={'ÀGJ V&ÒÔVIuJOåFÎBhQFLêVÚQSß.'},o={{{'Ğ–QFWEYÕ'},function()a7(1)();return b('Ğ‘VÚQ@ßHÀGJ ZFÔLZ]D.')end},{{'Ğ£VIuJOå'},function(f)if t(2)==1 then a7(10)();return b('úİHödÿÁ [EÈX@BZK[.')end;a7(-12)();f.health=A(5,f.health-10);return b('Ğ£[ İP UõHĞ¥jFÄUõ.')end}}},
gw_song={t={'ús *Î'},x={'÷juP=uK*MCBsKHüZ-ÄpPFBJÚçU@íLîQ.'},o={
{{'À'},function(f)aF(f,12,-12);a7(2)();return b('ÀİCÈsAJfAAyÙ.')end},{{'èTÊEjRO'},{fame=4,mood=6},{'÷MBBLTMBMùô&ûĞRÚÒ^Õı.'}}}},
})local cg={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local ch={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local ca={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local c0={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(k,x,m,aW)for G,c in ipairs(cg[k]or ca)do aW(x,m,c)end
for G,c in ipairs(ch[k]or ch.crane)do a.ink(x+c[1],m+c[2],c[3],c[4])end
end
function e.busy(i)for G,j in ipairs(S.list)do if j.h==i then return true end end end
local function dA(x,m,c)for k=1,#c-3,2 do a.line(x+c[k],m+c[k+1],x+c[k+2],m+c[k+3])end end
function e.mark(i,x,m,aW)for G,j in ipairs(S.list)do if j.h==i then
local D=not j.e and ca or cg[j.k]if D then
local cq,cr=0,0
if j.k=='rail'or j.k=='road'then cq,cr=-30,12 else a.cut(x-24,m-20,48,38)end
e.sign(not j.e and'crane'or j.k,x+cq,m+cr,aW)end
end end
local E=n.S(i)if E and am.ruinLevel(E)>10 then
for G,c in ipairs(c0)do aW(x,m,c)end
a.cut(x+4,m-14,13,15);aW(x,m,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aW(x,m,{6,2,15,-9});aW(x,m,{8,-8,14,2})end
end
function e.note(i)for G,j in ipairs(S.list)do if j.h==i and not n.S(i)then return e.name(j)..', '..ao(j.c)..'. '..(j.e and b('úÜÄy')..j.e..b('. şÁ: ')..J(aj[j.k][3])or b('÷GTFZE*')..H(99,O(j.p/a2(j)*100))..'%')..'.'end end
end
local function bo(f)if not a.noEvents and f.alive then db(f)end
for G,j in ipairs(S.list)do if not j.e then bk(j,(0.5+n.Cities()[j.c].class*0.22)*(am.ruinLevel(j.c)>30 and 0.3 or 1))end end
if a.noEvents or r()<S.next then return end
S.next=r()+420+t(420)
local b1=0;for G,j in ipairs(S.list)do if not j.e then b1=b1+1 end end
if b1>=3 or#S.list>=24 then return end
for G=1,12 do
local d=t(5)<=2 and n.S(a.hero)or t(#n.Cities());local k=bL[t(#bL)]if e.fits(d,k)and not(bt(d)and not bt(d).e)then e.start(d,k);return end
end
end
local function c7(s)for G,j in ipairs(S.list)do if j.c==s.id then
local P=j.e and cS[j.k]or{econ=7}s.econMod=(s.econMod or 0)+P.econ
for G,x in ipairs({'clean','care','safe'})do if P[x]and s.d[x]then s.d[x]=X(s.d[x]+P[x],1,10)end end
end end
end
local function aQ()
local d,f=n.S(a.hero),a.person
if d and n.Cities()[d].ghost then d=nil end
a.header(b('öPæCDGæ'),b('ZFÄçÁí*T'))for k,j in ipairs({'dam','light','crane','mast','star','stat','park'})do e.sign(j,42+(k-1)*66,122,dA)end
a.ink(8,140,464,2)a.tabs({b('Ğ˜KBDŞ'),b('À')})if e.sel and S.list[e.sel]then
local j=S.list[e.sel]a.bold(16,212,e.name(j),448,22);a.text(16,242,ao(j.c)..(j.e and b(' tfÜÄy')..j.e or b(' tYQEy')..j.y),448,18)
a.bar(272,b('Ğ“'),j.e and 100 or H(99,O(j.p/a2(j)*100)),100)local m=a.wrap(b('şÁ: ')..J(aj[j.k][3])..b('HöíDGT&')..a.Purse.short(e.total(j.c,j.k))..b('. ö  ')..j.me..(j.me>=25 and b('HĞ˜~Ö*Sñ')or b('  25FZd~LME*S.')),306,444,26)+10
if not j.e then
a.btn(8,m,464,60,b('úJfÊert5 '),function()e.work(j)end)a.btn(8,m+68,464,60,b('şÊ+ *DGå'),function()a.Purse.go('great',j)end)end
a.btn(8,m+136,464,60,b('óTÊ*T'),function()a.sel,a.center,a.layerKey=j.h,j.h,nil;a.screen='map'end)
a.bottom(function()e.sel=nil end);return
end
if a.filter==1 then
if#S.list==0 then a.wrap(b('óêOÄOàEPWEhDGSHèéX-AAÙWCNÁíDJYFAÒÔsìÒ.'),220,444,26)end
local g,N=a.pager(620,#S.list,6)for k=g,N do local j=S.list[#S.list+1-k];local m=208+(k-g)*67
a.card(8,m,464,61,function()e.sel=#S.list+1-k end)a.bold(20,m+7,e.name(j),440,19);a.text(20,m+34,ao(j.c)..' Â· '..(j.e and b(' ')..j.e or b('ZE*')..H(99,O(j.p/a2(j)*100))..'%'),440,17)end
elseif not d then a.wrap(b('ÀsËÊYEjFAàEÎIV.'),220,444,26)else
local m=a.wrap(ao(d)..b('HĞ§NBBLdËoVC×&$600H÷rDGrËoõKj BDJ*X-iHĞ‘DÅFÎBLÒQ.'),210,444,24)+6
e.c=e.c and e.c.d==r()and e.c.i==d and e.c.n==#S.list and e.c or(function()local ab={};for G,k in ipairs(bL)do if e.fits(d,k)then ab[#ab+1]=k end end;return{d=r(),i=d,n=#S.list,l=ab}end)()for G,k in ipairs(e.c.l)do if m<650 then a.btn(8,m,464,44,J(aj[k][1]),function()
a.confirm(J(aj[k][1])..'?',b('Ğ“jrÑÄÓD&')..J(aj[k][3])..b('HöíDGêDK')..a.Purse.short(e.total(d,k))..b('H÷RqANB')..a.dollars(e.COST)..'.',function()if e.propose(d,k)then e.sel=#S.list end end,b('À'))end);m=m+49 end end
end
a.bottom(a.back)end
B.reg('great',{reset=function()aa=bS();S={list={},next=90};e.sel,e.c=nil,nil end,week_end=bo,city_mod=c7,extra=function()return{q=aa,g=S}end,setExtra=function(x)aa=bS();for k,U in pairs(x.q or{})do aa[k]=U end
S=x.g or{list={},next=r()+90};S.list=S.list or{};e.sel,e.c=nil,nil
if#n.Cities()>0 then for G,j in ipairs(S.list)do if j.e then ck(j)end end end
end,deal_cards=function(av)av[#av+1]={b('öPæCDGBDJÇ'),function()e.sel=nil;a.open('great',1)end}end,screens={great=aQ},})
end
do
local a=B.V
local O,H,A,C,X=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b=a.L
local n,ba,M=a.World,a.Hero,a.Scene
local t=M.dice
local function J(U)return b(U[1],U[2])end
local bI={{'Ğ£ İUABNùAB[~G.'},
{'ĞœÁ hLSß:éÅO GOù YX@BÑŠsÈÇ.'},{'Ğ‘YÚqZBÅO~fOBXFAOêV.'},
{'şeI*öeNCÏ+CÁ X.'},{'Ğœ[Oé+WEJ ãCLòUDB÷[ù.'},{'Ğ­Ñ„PA~VRF]Ò&PÛEJVß.'},
{'÷NùCÅVBYXSßé[=ñ'},{'öQdçõKLÁKåT.'},{'Ğ£ JÑ„AD[ECÇ LwWFWErP=T&ô.'},
{'öjdYõKÏùAõ^BLKÈdX.'},{'ĞœãæC×ÜREhNQíAËFZdhIz Kz.'},
{'şNy*Ğ—ôC[F]ÁéY^Ğ“Mñ'},{'÷á~WGTR*yDiB@IeCä&ØF1896 X.'},
{'úÑ„ãæ^OòSÖçCğBùW.'},{'üQA@AÏCuLÁr*Ğ›ÌF]uLDGCJdĞ¥.'},
{'÷BL@ÃILCpM&1826 X Æy1823-.'},{'üNÌõ rÈPB*LêJF]fÜMå.'},
{'ÀN×^VÑ„ã Lç@ByĞ›Õhy1868 XHúÚ =]BãMß.'},{'úQBMùyWMdLBhfÏìKP=Îæ.'},
{'Ğ¨PIáÖÜBWEKJéå.'},{'úÔÈËEsO JGRÎKfBZ.'},{'Ğ“ãäRXALG^pNpÖDÅC[XUHóôFLKE L.'},
{'Ğœss-dsKEYùÊä=ée.'},{'Ğ‘BÆõKsrËT.'},{'Ğ§P=uI×CGFôRG.'},
{'Ğ¨QÇ RÒÔ[F]Q=RRÒ^öPeU.'},{'ö ĞDJÏB~XYRPAweÌõ Jùõ ÆyDJ= ÑHĞ­rDÏ.'},
{'ÀpT~~YMAÅOíÿÁREÅ~LDGæ.'},{'üBÆXKEhCVBO.'},{'Ğ£ SBßB=FC*ñ'},
{'Ğ—[fEÉIyÒWRXFÔÈÊàEjF]ÔDS.'},{'Ğ‘árÒÔËÊLLËFÔÅWRàEYùÊJ.'},
{'üSdLõFBÎBEÅ+]eõßFTuX.'},{'Ğ¢XêğoÖBæZFBfÜ^WÒ.'},{'ö ĞÙCÉIX JUEùV:RRXCUEPp.'},
{'Ğ›Où ÒÖpNÊOC[CÍÑ„Y.'},{'ó-ÏBûpQı Bû[ı î=-GDeOæ&Ki.'},{'÷QÚàCX:éGURhÚdËM.'},
{'ĞœJBÉI* QNTFGCĞÙ.'},{'Ğ£ NÁdNÉrÒÔpIÓCÒG.'},{'Ğ =CÑ„ËEGŞíN.'},
{'ÀN×éCGáÚYÃMAeÿ*yĞ¯LOBßrÖYp.'},{'Ğ›*MVíKĞ—ôBLB*VCVAyX.'},
{'Ø KwLYO~@+F]TT.'},}local K={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
{1844,'ĞœĞ¾Ñ€Ğ·Ğµ Ğ¿ĞµÑ€ĞµĞ´Ğ°Ğ» Ğ¿Ğ¾ Ğ¿Ñ€Ğ¾Ğ²Ğ¾Ğ´Ñƒ Ğ¿ĞµÑ€Ğ²ÑƒÑ Ñ‚ĞµĞ»ĞµĞ³Ñ€Ğ°Ğ¼Ğ¼Ñƒ Ğ¼ĞµĞ¶Ğ´Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°Ğ¼Ğ¸.','Morse sent the first telegram between two cities.'},{1846,'Ğ’Ñ€Ğ°Ñ‡Ğ¸ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑÑ‹Ğ¿Ğ¸Ğ»Ğ¸ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ ÑÑ„Ğ¸Ñ€Ğ¾Ğ¼ Ğ¿ĞµÑ€ĞµĞ´ Ğ¾Ğ¿ĞµÑ€Ğ°Ñ†Ğ¸ĞµĞ¹.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'Ğ’ Ğ›Ğ¾Ğ½Ğ´Ğ¾Ğ½Ğµ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¶ĞµĞ»ĞµĞ·Ğ½ÑƒÑ Ğ´Ğ¾Ñ€Ğ¾Ğ³Ñƒ Ğ¿Ğ¾Ğ´ Ğ·ĞµĞ¼Ğ»Ñ‘Ğ¹.','London opened a railway under the ground.'},{1869,'ĞœĞµĞ½Ğ´ĞµĞ»ĞµĞµĞ² Ñ€Ğ°Ğ·Ğ»Ğ¾Ğ¶Ğ¸Ğ» ÑĞ»ĞµĞ¼ĞµĞ½Ñ‚Ñ‹ Ğ¿Ğ¾ Ñ‚Ğ°Ğ±Ğ»Ğ¸Ñ†Ğµ Ğ¸ Ğ¾ÑÑ‚Ğ°Ğ²Ğ¸Ğ» Ğ¿ÑƒÑÑ‚Ñ‹Ğµ Ğ¼ĞµÑÑ‚Ğ°. Ğ˜Ñ… Ğ·Ğ°Ğ¿Ğ¾Ğ»Ğ½ÑÑ‚.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Ğ‘ĞµĞ»Ğ» Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ» Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½.','Bell patented the telephone.'},{1879,'Ğ­Ğ´Ğ¸ÑĞ¾Ğ½ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ» Ğ»Ğ°Ğ¼Ğ¿Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€Ğ°Ñ Ğ³Ğ¾Ñ€Ğ¸Ñ‚ Ğ½Ğ¾Ñ‡ÑŒ Ğ½Ğ°Ğ¿Ñ€Ğ¾Ğ»Ñ‘Ñ‚.','Edison showed a lamp that burns all night.'},{1885,'ĞŸĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿Ñ€Ğ¸Ğ²Ğ¸Ğ» Ñ‡ĞµĞ»Ğ¾Ğ²ĞµĞºĞ° Ğ¾Ñ‚ Ğ±ĞµÑˆĞµĞ½ÑÑ‚Ğ²Ğ°.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Ğ‘ĞµĞ½Ñ† Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ» Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚ Ğ½Ğ° ĞºĞ¾Ğ»ÑÑĞºÑƒ Ğ±ĞµĞ· Ğ»Ğ¾ÑˆĞ°Ğ´Ğ¸.','Benz patented a carriage without a horse.'},{1895,'Ğ ĞµĞ½Ñ‚Ğ³ĞµĞ½ ÑƒĞ²Ğ¸Ğ´ĞµĞ» ĞºĞ¾ÑÑ‚Ğ¸ ÑĞºĞ²Ğ¾Ğ·ÑŒ ĞºĞ¾Ğ¶Ñƒ. Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ›ÑĞ¼ÑŒĞµÑ€ Ğ¿Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ ĞºĞ¸Ğ½Ğ¾.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Ğ’Ñ€ÑƒÑ‡Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ĞĞ¾Ğ±ĞµĞ»ĞµĞ²ÑĞºĞ¸Ğµ Ğ¿Ñ€ĞµĞ¼Ğ¸Ğ¸.','The first Nobel Prizes were awarded.'},{1903,'Ğ‘Ñ€Ğ°Ñ‚ÑŒÑ Ğ Ğ°Ğ¹Ñ‚ Ğ¿Ñ€Ğ¾Ğ»ĞµÑ‚ĞµĞ»Ğ¸ Ğ´Ğ²ĞµĞ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ ÑĞµĞºÑƒĞ½Ğ´.','The Wright brothers flew for twelve seconds.'},{1911,'ĞĞ¼ÑƒĞ½Ğ´ÑĞµĞ½ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ Ğ®Ğ¶Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ»ÑÑĞ°.','Amundsen reached the South Pole.'},
{1912,'Â«Ğ¢Ğ¸Ñ‚Ğ°Ğ½Ğ¸ĞºÂ» Ğ½Ğµ Ğ´Ğ¾ÑˆÑ‘Ğ» Ğ´Ğ¾ ĞÑŒÑ-Ğ™Ğ¾Ñ€ĞºĞ°.','The Titanic never reached New York.'},{1922,'Ğ˜Ğ½ÑÑƒĞ»Ğ¸Ğ½ ÑĞ¿Ğ°Ñ Ğ¿ĞµÑ€Ğ²Ğ¾Ğ³Ğ¾ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ğ´Ğ¸Ğ°Ğ±ĞµÑ‚Ğ¾Ğ¼.','Insulin saved the first patient with diabetes.'},{1927,'Ğ›Ğ¸Ğ½Ğ´Ğ±ĞµÑ€Ğ³ Ğ¿ĞµÑ€ĞµĞ»ĞµÑ‚ĞµĞ» Ğ¾ĞºĞµĞ°Ğ½ Ğ¾Ğ´Ğ¸Ğ½. ĞšĞ¸Ğ½Ğ¾ Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ»Ğ¾.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Ğ¤Ğ»ĞµĞ¼Ğ¸Ğ½Ğ³ Ğ·Ğ°Ğ±Ñ‹Ğ» Ğ²Ñ‹Ğ¼Ñ‹Ñ‚ÑŒ Ğ¿Ğ¾ÑÑƒĞ´Ñƒ Ğ¸ Ğ¾Ñ‚ĞºÑ€Ñ‹Ğ» Ğ¿ĞµĞ½Ğ¸Ñ†Ğ¸Ğ»Ğ»Ğ¸Ğ½.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'ĞĞ°ÑˆĞ»Ğ¸ ĞŸĞ»ÑƒÑ‚Ğ¾Ğ½. Ğ˜Ğ¼Ñ Ğ¿Ñ€ĞµĞ´Ğ»Ğ¾Ğ¶Ğ¸Ğ»Ğ° ÑˆĞºĞ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ğ°.','Pluto was found. A schoolgirl suggested the name.'},{1937,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¼Ğ¾ÑÑ‚ Ğ—Ğ¾Ğ»Ğ¾Ñ‚Ñ‹Ğµ Ğ’Ğ¾Ñ€Ğ¾Ñ‚Ğ°. Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°Ğ²ÑˆĞ¸Ñ… Ğ½Ğ° Ğ½Ñ‘Ğ¼ ÑĞ¿Ğ°ÑĞ°Ğ»Ğ° ÑĞµÑ‚ĞºĞ°.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'Ğ’ Ğ’ĞµĞ½Ğ³Ñ€Ğ¸Ğ¸ Ğ·Ğ°Ğ¿Ğ°Ñ‚ĞµĞ½Ñ‚Ğ¾Ğ²Ğ°Ğ»Ğ¸ ÑˆĞ°Ñ€Ğ¸ĞºĞ¾Ğ²ÑƒÑ Ñ€ÑƒÑ‡ĞºÑƒ.','The ballpoint pen was patented in Hungary.'},{1947,'Ğ˜Ğ·Ğ¾Ğ±Ñ€ĞµĞ»Ğ¸ Ñ‚Ñ€Ğ°Ğ½Ğ·Ğ¸ÑÑ‚Ğ¾Ñ€. ĞĞ½ Ğ¼ĞµĞ½ÑŒÑˆĞµ ÑĞ¿Ğ¸Ñ‡ĞºĞ¸.','The transistor was invented. It is smaller than a match.'},{1953,'Ğ›ÑĞ´Ğ¸ Ğ¿Ğ¾Ğ´Ğ½ÑĞ»Ğ¸ÑÑŒ Ğ½Ğ° Ğ­Ğ²ĞµÑ€ĞµÑÑ‚ Ğ¸ Ğ¿Ñ€Ğ¾Ñ‡Ğ»Ğ¸, ĞºĞ°Ğº ÑĞ²Ñ‘Ñ€Ğ½ÑƒÑ‚Ğ° Ğ¼Ğ¾Ğ»ĞµĞºÑƒĞ»Ğ° Ğ¶Ğ¸Ğ·Ğ½Ğ¸.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'ĞŸĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ¿ÑƒÑ‚Ğ½Ğ¸Ğº Ğ¿Ğ¸Ñ‰Ğ¸Ñ‚ Ğ½Ğ°Ğ´ Ğ³Ğ¾Ğ»Ğ¾Ğ²Ğ¾Ğ¹. Ğ•Ğ³Ğ¾ ÑĞ»Ñ‹ÑˆĞ½Ğ¾ Ğ¿Ğ¾ Ñ€Ğ°Ğ´Ğ¸Ğ¾.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Ğ“Ğ°Ğ³Ğ°Ñ€Ğ¸Ğ½ Ğ¾Ğ±Ğ»ĞµÑ‚ĞµĞ» Ğ—ĞµĞ¼Ğ»Ñ Ğ·Ğ° 108 Ğ¼Ğ¸Ğ½ÑƒÑ‚.','Gagarin went round the Earth in 108 minutes.'},{1967,'Ğ’ ĞšĞµĞ¹Ğ¿Ñ‚Ğ°ÑƒĞ½Ğµ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ Ğ¿ĞµÑ€ĞµÑĞ°Ğ´Ğ¸Ğ»Ğ¸ ÑĞµÑ€Ğ´Ñ†Ğµ.','The first heart transplant was done in Cape Town.'},
{1969,'Ğ§ĞµĞ»Ğ¾Ğ²ĞµĞº Ğ½Ğ°ÑÑ‚ÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ›ÑƒĞ½Ñƒ. Ğ¡Ğ»ĞµĞ´Ñ‹ Ğ¾ÑÑ‚Ğ°Ğ½ÑƒÑ‚ÑÑ Ğ½Ğ° Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ¾Ğ½Ñ‹ Ğ»ĞµÑ‚.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'ĞŸĞ¾ ÑĞµÑ‚Ğ¸ Ğ¾Ñ‚Ğ¿Ñ€Ğ°Ğ²Ğ¸Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ğ¾Ğµ ÑĞ»ĞµĞºÑ‚Ñ€Ğ¾Ğ½Ğ½Ğ¾Ğµ Ğ¿Ğ¸ÑÑŒĞ¼Ğ¾. Ğ¢ĞµĞºÑÑ‚ ĞµĞ³Ğ¾ Ğ·Ğ°Ğ±Ñ‹Ğ»Ğ¸.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Ğ¡Ğ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ Ğ·Ğ²Ğ¾Ğ½Ğ¾Ğº Ñ Ğ¼Ğ¾Ğ±Ğ¸Ğ»ÑŒĞ½Ğ¾Ğ³Ğ¾ Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğ°. ĞŸĞ¾Ğ·Ğ²Ğ¾Ğ½Ğ¸Ğ»Ğ¸ ĞºĞ¾Ğ½ĞºÑƒÑ€ĞµĞ½Ñ‚Ñƒ.','The first mobile phone call was made. It was to a rival.'},{1980,'ĞÑĞ¿Ñ‹ Ğ½Ğ° Ğ—ĞµĞ¼Ğ»Ğµ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½ĞµÑ‚: Ğ¾Ğ±ÑŠÑĞ²Ğ¸Ğ»Ğ¸ Ğ²Ñ€Ğ°Ñ‡Ğ¸ Ğ²ÑĞµĞ³Ğ¾ Ğ¼Ğ¸Ñ€Ğ°.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'ĞšĞ¾Ğ¼ĞµÑ‚Ğ° Ğ“Ğ°Ğ»Ğ»ĞµÑ Ğ²ĞµÑ€Ğ½ÑƒĞ»Ğ°ÑÑŒ, ĞºĞ°Ğº Ğ¾Ğ±ĞµÑ‰Ğ°Ğ»Ğ°.','Halley\'s comet came back as promised.'},{1989,'Ğ¡Ñ‚ĞµĞ½Ğ° Ğ² Ğ‘ĞµÑ€Ğ»Ğ¸Ğ½Ğµ Ğ¿Ğ°Ğ»Ğ° Ğ·Ğ° Ğ¾Ğ´Ğ½Ñƒ Ğ½Ğ¾Ñ‡ÑŒ.','The wall in Berlin fell in one night.'},{1990,'ĞĞ° Ğ¾Ñ€Ğ±Ğ¸Ñ‚Ñƒ Ğ²Ñ‹Ğ²ĞµĞ»Ğ¸ Ñ‚ĞµĞ»ĞµÑĞºĞ¾Ğ¿ Â«Ğ¥Ğ°Ğ±Ğ±Ğ»Â». ĞĞ½ Ğ±Ğ»Ğ¸Ğ·Ğ¾Ñ€ÑƒĞº, ĞµĞ¼Ñƒ ÑĞ´ĞµĞ»Ğ°ÑÑ‚ Ğ¾Ñ‡ĞºĞ¸.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'ĞÑ‚ĞºÑ€Ñ‹Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ°Ğ¹Ñ‚. ĞĞ° Ğ½Ñ‘Ğ¼ Ğ½Ğ°Ğ¿Ğ¸ÑĞ°Ğ½Ğ¾, Ñ‡Ñ‚Ğ¾ Ñ‚Ğ°ĞºĞ¾Ğµ ÑĞ°Ğ¹Ñ‚.','The first website opened. It explains what a website is.'},{1997,'ĞšĞ¾Ğ¼Ğ¿ÑŒÑÑ‚ĞµÑ€ Ğ¾Ğ±Ñ‹Ğ³Ñ€Ğ°Ğ» Ñ‡ĞµĞ¼Ğ¿Ğ¸Ğ¾Ğ½Ğ° Ğ¼Ğ¸Ñ€Ğ° Ğ¿Ğ¾ ÑˆĞ°Ñ…Ğ¼Ğ°Ñ‚Ğ°Ğ¼.','A computer beat the world chess champion.'},{2001,'ĞĞ°Ñ‡Ğ°Ğ»Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ ÑĞ½Ñ†Ğ¸ĞºĞ»Ğ¾Ğ¿ĞµĞ´Ğ¸Ñ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ²ÑĞµ.','An encyclopedia that everybody writes has started.'},
{2004,'Ğ”Ğ²Ğ° Ğ¼Ğ°Ñ€ÑĞ¾Ñ…Ğ¾Ğ´Ğ° Ñ€Ğ°ÑÑÑ‡Ğ¸Ñ‚Ğ°Ğ½Ñ‹ Ğ½Ğ° Ğ´ĞµĞ²ÑĞ½Ğ¾ÑÑ‚Ğ¾ Ğ´Ğ½ĞµĞ¹. ĞĞ´Ğ¸Ğ½ Ğ¿Ñ€Ğ¾Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°ĞµÑ‚ Ñ‡ĞµÑ‚Ñ‹Ñ€Ğ½Ğ°Ğ´Ñ†Ğ°Ñ‚ÑŒ Ğ»ĞµÑ‚.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'ĞĞ°ÑˆĞ»Ğ¸ Ñ‡Ğ°ÑÑ‚Ğ¸Ñ†Ñƒ, ĞºĞ¾Ñ‚Ğ¾Ñ€ÑƒÑ Ğ¸ÑĞºĞ°Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ¿Ğ¾Ğ»Ğ²ĞµĞºĞ°.','A particle sought for almost half a century was found.'},
{2015,'Ğ“Ñ€Ğ°Ğ²Ğ¸Ñ‚Ğ°Ñ†Ğ¸Ğ¾Ğ½Ğ½Ñ‹Ğµ Ğ²Ğ¾Ğ»Ğ½Ñ‹ Ğ²Ğ¿ĞµÑ€Ğ²Ñ‹Ğµ ÑƒÑĞ»Ñ‹ÑˆĞ°Ğ»Ğ¸: Ğ´Ğ²Ğµ Ñ‡Ñ‘Ñ€Ğ½Ñ‹Ğµ Ğ´Ñ‹Ñ€Ñ‹ ÑÑ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ»Ğ¸ÑÑŒ Ğ¼Ğ¸Ğ»Ğ»Ğ¸Ğ°Ñ€Ğ´ Ğ»ĞµÑ‚ Ğ½Ğ°Ğ·Ğ°Ğ´.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'ĞŸĞ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº Ñ‡Ñ‘Ñ€Ğ½Ğ¾Ğ¹ Ğ´Ñ‹Ñ€Ñ‹. ĞŸĞ¾Ñ…Ğ¾Ğ¶Ğµ Ğ½Ğ° Ğ±ÑƒĞ±Ğ»Ğ¸Ğº.','The first picture of a black hole was shown. It looks like a bagel.'},
}local Y={n=0}local e={}a.Facts=e
local function dw()local ab,bc,bn,ae={},nil,nil,0
for k,s in ipairs(n.Cities())do if not s.ghost then ab[#ab+1]=k;ae=ae+s.pop;if not bc or s.pop>n.Cities()[bc].pop then bc=k end;if not bn or s.pop<n.Cities()[bn].pop then bn=k end end end
local function b0(k)return n.title(n.Cities()[k])end
local c=t(6)if c==1 then return b('÷ÒC[CÉE*T&')..b0(bc)..', '..a.num(n.Cities()[bc].pop)..b(' .')end
if c==2 then return b0(bn)..b('&ÎIKàE')..a.num(n.Cities()[bn].pop)..b(' P=FBCYõF~ÑÄÈT.')end
if c==3 then local l=n.country(a.hero);local E=0;for G,k in ipairs(l.ids)do if a.Prison.has(k)then E=E+1 end end;return b('Ğ¢õÅRR^DJ+&')..E..b('HúDMÇCjAfJõKİïÁÇ Ó.')end
if c==4 then return b('öEÁ]ÑZ]CK')..a.num(ae)..b(' P=HödXÚ O.')end
local g=ab[t(#ab)];local s=n.Cities()[g]if c==5 and s.now>0 then return b0(g)..b(' ËSßRKô&')..a.lower(n.product(s,1))..'.'end
local l=0;for G in pairs(a.Doom.hits())do l=l+1 end
return l>0 and b('Ğ“j=Fğ [õ sr*o^Ş&')..l..'.'or b('÷ÙiB=ãŞ&CòÇCëVdKyVFÔ*îsõÿ^e.')
end
function e.take()Y.n=Y.n%#bI+1;return Y.n%4==0 and dw()or J(bI[(Y.n*17+(a.seed or 1))%#bI+1])end
function e.line()local j=O((a.elapsed or 0)/7);if Y.w~=j or not Y.s then Y.w,Y.s=j,e.take()end;return Y.s end
local o={{{'À'},{'øÛYWù *TCYÖDJU&û{n}ı Ğ˜ fSFLò@BB×.'},true,
{{'èTÊwÁ'},{mood=8,fame=1},{'úÚpÃM *áVñ'}},{{'ÀİLì*$2'},{cash=-2,mood=4},{'óByÏfåHúÚ J.'}}},
{{'Ğ§ '},{'Ğ£GRRByë^HöG]LÏ&hoHö zCpÃT&ûöNOFÚë×ı.'},nil,
{{'ö'},{mood=8,fame=2},{'Ğ¥êòÌAoRHúÚZCë×.'}},{{'ú'},{mood=2,stress=3},{'úÚJÜoVßFWAV.'}}},
{{'Ğ¦uÆM'},{'ÀEËU^ÏùCÆPBîYHúÚçU@írU^BDFLêh×+îBå.'},nil,
{{'üìôRZzõ t$1'},{cash=-1,mood=12},{'úÚL@ ÈKo]*HÀELO.'}},{{'Ğ˜BEÍ'},{stress=-2},{'÷ÚÁ EÍérCDjÌ.'}}},
{{'Ğ‘'},{'ö TYCTFyCTÙ:R jFÅDFLÃIûÎIEjı.'},nil,{{'øBÑÄÉ'},{mood=12,energy=-10,stress=-8},{'÷TTF *ÅåFOWHĞ‘Ej.'}},{{'üÊL ÅDW'},function(f)if t(3)==1 then f.cash=f.cash+22;return b('Ğ–ÉêB$22HĞ˜ ÿÁ X*TÙ.')end;f.energy=A(0,f.energy-14);return b('Ğ§NBfPBqoOô.')end}},
{{'üK*L'},{'üKÁ *oCÃEBhXSHóDN =ãS&ûúÚãzVHĞ—YSFhYEfJŞı.'},nil,
{{'À=NìW'},{mood=7,stress=-6},{'Ğ§NÛ +ÍõRdBJFÄhfJ@.'}},{{'úJìPàJrt$2'},{cash=-2,mood=3},{'üKÁ *PàJÑ„ç.'}}},
{{'Ğ›'},{'øAÿBzKJHĞ“ËÇ^ë&w^HöZG^ë&Aß.'},nil,{{'Ğ‘@ÖA$2'},function(f)if f.cash<2 then a.err=b('ø $2.');return false end;f.cash=f.cash-2;local R=t(10);if R==1 then f.cash=f.cash+45;return b('öRJBeF$45HĞ“BLfPBqÈàOô.')elseif R<5 then f.rations=(f.rations or 0)+3;return b('Ğ“HúÚDM Å~ÈsBB[]ÜOô.')end;return b('ÀDHĞ“ILÌ.')end},{{'ÀGDEfV'},{mood=5},{'öZG^ëRJ P=FWZÜ^ïC×J ğ×.'}}},
{{'øU^YDGÿ'},{'ö AäAUBZ-ÄYDJoÖGIyD]ÕCYÆHúÚBZKCFBT^J Iò+ñ'},nil,
{{'ÀXBuÌ'},{mood=10,energy=-6},{'Ğ¢]OWFÔËAÿÁ M.'}},{{'÷ÊBÌ'},{energy=12,stress=-10},{'Ğ£GRdÆÌÃIyZMUD.'}}},
{{'Ğ§d*+'},{'Ğ‘eÇCädÆ@BiYùQHĞ“j Å@ SÊÑZKäqLÓW.'},nil,{{'ÀfJìàE*'},{energy=15},{'Ğ›^äqAÎù.'}},{{'ÀfJìàE*Æå'},{mood=12,stress=-6},{'öCBBjMÃHØAÍõKFÄh.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤ZJÑ„ ÆKLDŞIÕ]qï^ôÁ&~GUEÁÙ.'},nil,{{'ö'},{mood=9,fame=1},{'üZrëîMHøAÈj&ûFTVßFÀÁı.'}},{{'ú'},{stress=-1},{'öÉEoqLç@BDHúRP C.'}}},
{{'şÑI*Q'},{'÷ÙiREwCÁKğOêRÎÇHşİêDSFX PF*ËC+Õ.'},nil,
{{'÷ÉIJ'},function(f)if t(12)<=f.stats[4]then f.mood=X((f.mood or 60)+12,0,100);return b('öRJÏFhGÌyËõH÷ÙiuLM zåR]Bùñ')end;f.mood=X((f.mood or 60)+5,0,100);return b('ĞœQHûÀiXSCİeõFeùdVŞı.')end},{{'óWìù'},{mood=6},{'÷ÙiupSM ÑÄAX.'}}},
{{'Ğ§ôXÚ*wM'},{'øİ@ÿRz@R]ôXÚBMHöÌBju× ğQ.'},nil,{{'ú+DByD[ YX'},{mood=5,fame=2},{'Ğ¢]ïCV^X KjuJ×.'}},{{'ÀGÊ*Ü'},{cash=11,stress=2},{'Ğ˜ å@ XUzæ^BhZ=Mß.'}}},
{{'÷+Ç^P='},{'øõREwCî@B+=êR^HĞ¨ê*oHĞ˜ ğIñ'},'winter',{{'ójQß'},{mood=10},{'üRÎhÚLÍFÔNMß.'}},{{'óeŞíT'},{mood=6,health=1},{'Ğ•Eêñ'}}},
{{'Ğ—'},{'ĞDF+EVßHøAÜCïCKİsFBOÄh=iKîFÄpM.'},'august',{{'ØÊ+'},function(f)local l=t(12);f.cash=f.cash+l;return b('Ğ£GéçG]MÄYİI')..a.dollars(l)..'.'end},{{'ØÊLW'},{stress=-20,mood=8},{'÷İIJrBEJ.'}}},
}for k,w in ipairs(o)do M.add({['fc_'..k]={thing=true,t=w[1],x=w[2],o={w[4],w[5]}}})end
local function bo(f)if not f.alive then return end
if a.noEvents or M.q[1]or not n.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Y.next or 20)or a.Trip and a.Trip.away()then return end
Y.next=(a.elapsed or 0)+28+t(30)Y.seen=Y.seen or{}for G=1,8 do
local k=t(#o);local j=o[k][3];local W=a.current()if not Y.seen[k]and(j~='winter'or(W==12 or W<=2)and a.heat(a.hero)<=2)and(j~='august'or W==8)then
local l=0;Y.seen[k]=true;for G in pairs(Y.seen)do l=l+1 end;if l>=#o-2 then Y.seen={[k]=true}end
M.push('fc_'..k,{n=j==true and e.take()or nil});return
end
end
end
local function da()if Y.y==a.year then return end
if not Y.y then Y.y=a.year;return end
if a.current()<3 then return end
Y.y=a.year
for G,m in ipairs(K)do if m[1]==a.year then a.log(b('Ğœ'),b(m[2],m[3]));if a.Events then a.Events.news=b(m[2],m[3])end end end
end
B.reg('facts',{reset=function()Y={n=0}end,week_end=bo,day_step=da,extra=function()return Y end,setExtra=function(x)Y=x or{};Y.n=Y.n or 0 end})
end
do
local a=B.V
local O,H,A,C,X=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,al=a.L,a.roll
local n,ai,ba,M,aA=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=M.dice
local function J(U)return b(U[1],U[2])end
local function r()return a.elapsed or 0 end
local o
local function aO()return{own={},ipo={}}end
o=aO()local e={}a.Stock=e
function e.get()return o end
local cO={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ø'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local ce={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function cm(l)return'$'..O(l/100)..'.'..string.format('%02d',l%100)end
function e.name(g)
if g.k=='co'then return'Â«'..J(cO[g.b])..'Â»'end
if g.k=='fx'then return J(ce[(g.c-1)%#ce+1])..' Â· '..n.title(n.Countries()[g.c])end
return g.k=='bond'and b('Ğ“İÓDeÇ^pÁ')or g.k=='fund'and b('Ğ¤RàEÜT')or b('Ğ¦Ñ„Go~ÒV')
end
local function ci(g)if g.k=='co'then return n.product(n.Cities()[g.c],g.u)..', '..n.title(n.Cities()[g.c])end
return g.k=='fx'and b('õ')or g.k=='bond'and b('4%éXFù*LBhXS')or g.k=='fund'and b('L+UrKTÕEpX')or b('NSí*ÉU]î=')
end
local function bW()if not o.a then
o.a={{k='bond',p=2500,v=2500,h={2500}}}local aV,l={},#n.Cities()for c=1,l do local E=(al(c,901,l)+c*7)%l+1;local s=n.Cities()[E]if#o.a<11 and not aV[E]and not s.ghost and s.items and s.items[1]then
aV[E]=true;local U=800+al(E,902,40)*100
o.a[#o.a+1]={k='co',c=E,u=1,b=#o.a,p=C(U*(70+al(E,903,70))/100),v=U,h={}}end end
if#o.a>4 then o.a[4].x=r()+250+t(300)end
end
local function bX(k)for G,g in ipairs(o.a)do if g.k==k then return true end end end
local function an(k,E,U)o.a[#o.a+1]={k=k,c=E,p=U,v=U,h={}}end
if a.year>=1971 and not bX('fx')then for E=1,H(6,#n.Countries())do an('fx',E,40+al(E,905,30)*12)end end
if a.year>=1976 and not bX('fund')then an('fund',nil,5000)end
if a.year>=2010 and not bX('coin')then an('coin',nil,900)end
end
function e.fee()local s=n.city(a.hero)
if a.year>=1998 then return 3 elseif s and not s.ghost and s.class>=3 then return 10 elseif a.year>=1905 and s and not s.ghost then return 25 end end
local cT={{'L@ pT KÑ„f'},{'Y UÌõ e'},{'×D@ UåFÁ Jå@BEÈs'},{'JQ@íq['}}
local cN={{'L *Ë'},{'ÅZ M Bhç@ Å'},{'õRNÌBùPW'},{'JCçU@Bçæ'}}
local function dG(f)bW()local co=t(420)==1
local ar,a_=0,0
for G,g in ipairs(o.a)do
local b8=g.p
if g.k=='co'then
local s=n.Cities()[g.c];local bg=ai.econState(s).id
g.v=A(60,C(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[bg]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and r()-a.Doom.hits()[g.c].d<7 then g.v=C(g.v*0.5);g.p=C(g.p*0.6)end
if t(60)==1 then local b6=t(2)==1;g.v=C(g.v*(b6 and 1.2 or 0.8));g.p=C(g.p*(b6 and 1.1 or 0.88));o.news={d=r(),s=e.name(g)..': '..J((b6 and cT or cN)[t(4)])}end
if g.x then g.p=C(g.p*1.008)+1
if r()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;o.news={d=r(),s=e.name(g)..b('&pXAhÿÉ=MHĞ‘BjAB×ÎT.')}end
else g.p=g.p+C((g.v-g.p)*0.05)end
g.p=A(4,C(g.p*(970+t(59))/1000));ar=ar+g.p;a_=a_+1
elseif g.k=='fx'then g.v=X(C(g.v*(995+t(9))/1000),10,4000);if t(220)==1 then g.v=C(g.v*0.6);o.news={d=r(),s=e.name(g)..b('&åqÈz@BTFyŞOùRG.')}end;g.p=A(5,g.p+C((g.v-g.p)*0.3)+t(5)-3)
elseif g.k=='coin'then g.p=X(C(g.p*(860+t(287))/1000),20,900000)end
if co and g.k~='bond'and g.k~='fx'then g.p=A(4,C(g.p*0.62))end
g.h[#g.h+1]=b8;if#g.h>24 then table.remove(g.h,1)end
end
for G,g in ipairs(o.a)do if g.k=='fund'and a_>0 then local W=ar/a_;if o.mean then g.p=A(50,C(g.p*X(W/o.mean,0.5,1.5)))end end end
o.mean=a_>0 and C(ar/a_)or nil
if co then o.news={d=r(),s=b('úM *HĞœNdSõFWEDKTJÓ.')}end
if o.news and o.news.d==r()and next(o.own)then a.log(b('Ğ‘'),o.news.s)end
o.q=(o.q or 0)+1
if o.q>=13 then o.q=0;local ac=0
for i,h in pairs(o.own)do local g=o.a[i];if g and h.n>0 then if g.k=='bond'then ac=ac+h.n*25 elseif g.k=='co'and not g.dead and not g.x then ac=ac+h.n*g.v*0.009 elseif g.k=='fund'then ac=ac+h.n*g.p*0.007 end end end
ac=C(ac/100);if ac>0 then f.cash=f.cash+ac;a.log(b('Ğ‘'),b('şedBÆùe&')..a.dollars(ac)..'.')end
end
end
function e.buy(i,dt)local g,f,aJ=o.a[i],a.person,e.fee()if not aJ then a.err=b('úõAEáNAhÕDQß.');return false end
local cG=g.p*(1+aJ/1000)local h=o.own[i]or{n=0,b=0}local l=H(O(H(dt,f.cash)*100/cG),O(800000/g.p)-h.n)
if l<1 then a.err=b('øCQÖÓC*XÌF@BD[Eo]hÆÓ.');return false end
return B.tx(function()local E=H(f.cash,math.ceil(l*cG/100));f.cash=f.cash-E;h.n=h.n+l;h.b=h.b+E;o.own[i]=h
a.err=b('ü: ')..l..b(' .  ')..a.dollars(E)..'.';ba.gainCraft(f,11,t(4)==1 and 1 or 0);return true
end)end
function e.sell(i,cE)local g,f,h,aJ=o.a[i],a.person,o.own[i],e.fee()if not aJ or not h or h.n<1 then a.err=b('ÀGÊäqP.');return false end
return B.tx(function()local l=cE and A(1,O(h.n*cE))or h.n;local ac=O(l*g.p*(1-aJ/1000)/100);local bQ=C(h.b*l/h.n)f.cash=f.cash+ac;h.n=h.n-l;h.b=h.b-bQ;if h.n<1 then o.own[i]=nil end
a.err=b('ÀGÓÔA')..a.dollars(ac)..(ac>=bQ and b('FëI')or b(',  '))..a.dollars(math.abs(ac-bQ))..'.';return true
end)end
function e.look(i)local g,f=o.a[i],a.person
if n.S(a.hero)~=g.c then a.err=b('ØXéjC')..n.title(n.Cities()[g.c])..'.';return false end
if not aA.spend(120)then return false end
return B.tx(function()g.s=r();g.r=g.x and 0 or C(g.v*100/g.p);f.energy=A(0,f.energy-8);return true end)
end
function e.seen(g)if not g.s or r()-g.s>120 then return b('ĞùByVCXUFApX zH÷ÑŠÛSCBLfSC.')end
if g.r==0 then return b('öRÍ&CjÙF×ÎTFAOBDIBDjH÷ÙBYi=d*pÅ.')end
return g.r>=115 and b('öRÍ&BeFNsIz=WFyD[=^õßHĞùBDKCpX.')or g.r<=87 and b('öRÍ&L=*ù= L pWFÅZ qU×]ZÈ@ôHĞùBğù+Ç.')
or b('öRÍ&ÈÇ^pXFÈÇ^HĞ¦*ÉY.')end
function e.expose(i)local g,f=o.a[i],a.person
if not(g.x and g.s and r()-g.s<=120)then return false end
return B.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;f.cash=f.cash+60;a.Politics.addFame(n.S(a.hero)or g.c,10);a.err=b('Ğ“   Ñ„Ñ„ . ö $60   +10.');if a.Past then a.Past.add(b('ödJÈË@BpXFWZGEh&')..e.name(g)..'.')end;return true end)
end
function e.worth(y)return A(0,a.Biz.liquidationValue(y))+A(0,C((o.avg and o.avg[y.id]or y.lastProfit or 0)*45))end
function e.issue(y,bG)local j=e.worth(y)if y.illegal then a.err=b('ÀXLÇ^ù *rhN.');return false end
if j<5000 then a.err=b('Ğ‘ANÁKÍEK$5000HöC+K*')..a.dollars(j)..'.';return false end
local c=o.ipo[y.id]or{s=0,m=60}if c.s+bG>80 then a.err=b('Ğ‘[C80% ÆÊP.');return false end
return B.tx(function()local ac=C(j*bG/100*0.92);a.person.cash=a.person.cash+ac;c.s=c.s+bG;o.ipo[y.id]=c
a.err=b('öuJÁßHö]')..a.dollars(ac)..'.'a.log(b('Ğ‘'),y.name..b('&ÆÓÔù^')..c.s..'%.');if a.Past and c.s==bG then a.Past.add(y.name..b('RE*.'),true)end;return true
end)end
function e.buyback(y)local c,f=o.ipo[y.id],a.person;local E=C(e.worth(y)*c.s/100*1.1)if f.cash<E then a.err=b('ø ')..a.dollars(E)..'.';return false end
return B.tx(function()f.cash=f.cash-E;o.ipo[y.id]=nil;return true end)end
local dE=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cA)local y=a.Biz.firms[cA];local c=y and o.ipo[y.id];local j=c and a.Biz.liquidationValue(y)local ag,ac=dE(cA)if ag and c then a.person.cash=A(0,a.person.cash-C(j*c.s/100));o.ipo[y.id]=nil end
return ag,ac
end
local function dj(f,V)o.avg=o.avg or{}for k=#a.Biz.firms,1,-1 do local y=a.Biz.firms[k]o.avg[y.id]=C((o.avg[y.id]or y.lastProfit or 0)*0.85+(y.lastProfit or 0)*0.15)local c=o.ipo[y.id]if c then
local bv=C(A(0,y.lastProfit or 0)*c.s/100);local g=H(bv,A(0,y.cash));y.cash=y.cash-g;f.cash=A(0,f.cash-(bv-g))
c.m=X(c.m+((y.lastProfit or 0)>0 and 1 or-3),0,100)if c.s>50 and c.m<15 then
local D=y.name..b('&ùNdBoqqLçHöRQ@Bor[õ.');a.Biz.closeAndSellFirm(k);a.log(b('Ğ‘'),D);if V then V.stopReason=D end
elseif not a.noEvents and not M.q[1]and t(40)==1 and n.S(a.hero)then M.push('sx_meet',{f=y.id,n=y.name})end
end
end
end
local function bj(g,l)local c=o.ipo[g.f];if c then c.m=X(c.m+l,0,100)end end
M.add({sx_meet={t={'÷ÈJOCù+G'},x={'{n}H÷juP=FrTÕEEŞIù^BEÎŞIwÆ=HÀN×&Lôr*ÈJOB+KNG=.'},o={
{{'ÀXÊNGdt$10'},function(f,g)if f.cash<10 then a.err=b('ø $10.');return false end;f.cash=f.cash-10;bj(g,12);return b('úDMÇCwÆdBsUËU.')end},
{{'óTÊÉÇ^fÁ'},function(f,g)bj(g,t(2)==1 and 10 or-4);f.stress=H(100,f.stress+4);return b('Ğ¦Ñ„dSMBîHú*çzêYAr*ùe.')end},
{{'óÈÿÊ[fCÜ'},function(f,g)bj(g,16);f.stress=H(100,f.stress+10);return b('ĞXGMBDHĞ¢ğIo]YE-ÄŞIÜ.')end}}},
sx_tip={t={'Ğ¨ÁLKrT'},x={'ĞœN YVß&û{n}HøCJoCfåÓHĞ¢[EpACYõı.'},o={{{'üì*$30'},function(f,g)bW();local c=o.a[g.i or 2];if f.cash<30 then a.err=b('ø $30.');return false end;if t(100)<=45 then c.p=C(c.p*1.25)else c.p=C(c.p*0.8)end;f.cash=f.cash-30;local h=o.own[g.i or 2]or{n=0,b=0};local l=A(1,O(3000/c.p));h.n,h.b=h.n+l,h.b+30;o.own[g.i or 2]=h;return b('ödå@HĞœN Z&R.')end},
{{'ÀÈËXìB'},{stress=-2},{'üRNrÚM ÑÄïCôrM.'}}}}})local function cn(g,x,m,j,z)local l=#g.h+1;local aS,a1=g.p,g.p
for G,c in ipairs(g.h)do aS,a1=H(aS,c),A(a1,c)end
if a1-aS<g.p*0.06 then aS,a1=aS-g.p*0.05,a1+g.p*0.05 end
local bD,b3
for k=1,l do local c=g.h[k]or g.p;local bM,bN=x+C((k-1)*j/A(1,l-1)),m+z-C((c-aS)*z/A(1,a1-aS));if bD then a.line(bD,b3,bM,bN);a.line(bD,b3+1,bM,bN+1)end;bD,b3=bM,bN end
end
local function cF(g)local h=g.h[A(1,#g.h-3)]or g.p;local l=C((g.p-h)*100/A(1,h));return(l>0 and'+'or'')..l..'%'end
local function de(i)local g,f,aJ,h=o.a[i],a.person,e.fee(),o.own[i]a.header(e.name(g),ci(g))a.bold(16,82,cm(g.p),200,28);a.text(230,90,b(' ù ')..cF(g),230,18)a.box(14,124,452,130);cn(g,20,132,440,114)a.text(16,264,h and(b('Ğ£  ')..h.n..b(' .  ')..a.dollars(O(h.n*g.p/100))..b('FpËeE')..a.dollars(h.b))or b('Ğ£RqÙæ V'),448,18)
a.text(16,290,aJ and b('üÃ~áNA')..aJ/10 ..'%'or b('Ğ‘Ay[ jÓHúõAhZ=Q.'),448,17)local m=318
if g.k=='co'then m=a.wrap(e.seen(g),m,444,24,3)+6
a.btn(8,406,228,50,b('ÀİfVIpX t2 '),function()e.look(i)end)if g.x and g.r==0 and g.s and r()-g.s<=120 then a.btn(244,406,228,50,b('èTÊV'),function()e.expose(i)end)else a.btn(244,406,228,50,b('Ğ“CÑÄ*T'),function()local E=n.cityHex(g.c);a.center,a.sel,a.layerKey=E,E,nil;a.screen='map'end)end
end
for k,W in ipairs({25,100,500})do a.btn(8+(k-1)*156,470,152,54,b('ø ')..a.dollars(W),function()e.buy(i,W)end)end
a.btn(8,530,464,50,b('üì*Á&')..a.dollars(f.cash),function()a.confirm(b('ö Á?'),b('Ğ•DIBQìA@Á Ö+ôFLêhÆÓSñ'),function()e.buy(i,f.cash)end,b('ü'))end)
if h then a.btn(8,590,228,54,b('ÀGÊL=Ì'),function()e.sell(i,0.5)end);a.btn(244,590,228,54,b('ÀGÊÁ'),function()e.sell(i)end)end
a.bottom(function()o.i=nil end)end
local function aQ()bW()if o.i and o.a[o.i]then return de(o.i)end
a.header(b('Ğ‘'),b('ùFpFMõÙ'))local ar=0;for i,h in pairs(o.own)do if o.a[i]then ar=ar+O(h.n*o.a[i].p/100)end end
a.bold(16,80,b('öBáBDK')..a.dollars(ar),448,20)
a.tabs({b('Ğ¢'),b('Ğœ'),b('÷ ')})if a.filter==3 then
local g,N=a.pager(628,#a.Biz.firms,3);local m=204
if#a.Biz.firms==0 then a.wrap(b('üARqÖpX @BáFäDIàEÒÔÆÊõHşeBJFQEëõ ëÁíÍSßFA[CL=dfÊU&[Ş.'),220,444,26)end
for k=g,N do local y=a.Biz.firms[k];local c=o.ipo[y.id]a.card(8,m,464,130);a.bold(20,m+8,y.name,440,19)a.text(20,m+36,b('şPEDK')..a.dollars(e.worth(y))..(c and b(' Â·  ù ')..c.s..b('% tYDGOC')..c.m or''),440,17)
for v,D in ipairs({10,25,40})do a.btn(16+(v-1)*112,m+70,106,50,D..'%',function()a.confirm(b('ÀGÊù&')..D..'%?',b('ö ')..a.dollars(C(e.worth(y)*D/100*0.92))..b('HĞ­AäDIëBÖXìõ]Tõ +Íõ.'),function()e.issue(y,D)end,b('ö'))end)end
if c then a.btn(352,m+70,112,50,b('ö'),function()a.confirm(b('öåìù?'),a.dollars(C(e.worth(y)*c.s/100*1.1))..'.',function()e.buyback(y)end,b('ö'))end)end
m=m+138 end
a.bottom(a.back);return
end
local T={}for i,g in ipairs(o.a)do if a.filter==1 or o.own[i]then T[#T+1]=i end end
if#T==0 then a.wrap(b('Ğ‘á LêVH÷CLWÇ&İÓDeÇ^pÁ.'),220,444,26)end
local g,N=a.pager(628,#T,6)
for k=g,N do local i=T[k];local c=o.a[i];local m=200+(k-g)*66
a.card(8,m,464,61,function()o.i=i end)a.bold(18,m+7,e.name(c),250,18);a.text(18,m+34,o.own[i]and b('  ')..o.own[i].n..' Â· '..a.dollars(O(o.own[i].n*c.p/100))or ci(c),262,15)
cn(c,286,m+10,76,40);a.bold(374,m+8,cm(c.p),94,17);a.text(374,m+34,cF(c),90,16)end
if o.news and r()-o.news.d<14 then a.text(16,602,o.news.s,448,16)end
a.bottom(a.back)end
B.reg('stock',{reset=function()o=aO()end,week_end=function(f,V)
if not f.alive then return end
dG(f);dj(f,V)if next(o.own)and not a.noEvents and not M.q[1]and t(30)==1 and e.fee()and n.S(a.hero)then local i=1+t(H(9,#o.a-1));if o.a[i].k=='co'and not o.a[i].dead then M.push('sx_tip',{i=i,n=e.name(o.a[i])})end end
end,extra=function()return o end,setExtra=function(x)o=aO();for k,U in pairs(x)do o[k]=U end end,deal_cards=function(av)av[#av+1]={b('Ğ‘&ùFpFMõÙ'),function()o.i=nil;a.open('stock',1)end}end,
screens={stock=aQ},})
end
do
local a=B.V
local H,A,X=B.math.min,B.math.max,B.math.clamp
local b,al=a.L,a.roll
local n,ai,L,aZ,M=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=M.dice
local function J(U)return b(U[1],U[2])end
local function r()return a.elapsed or 0 end
local ax={log={}}local e={}a.Alive=e
local bK={{'ÀŞOuWrRM'},{'ÀŞOu+ÉUrwOå'},{'Ğ‘G=ROuÛ W'},{'ÀŞOuğwrJoõ'},
{'şêqZ'},{'ÀŞOuCûĞı'},{'Ğ“JOÇ^'},{'ÀŞOuôFÄÁ'}}function e.monument(l)return J(bK[(l-1)%#bK+1])end
local cf={flat={'UoÇ^Õ'},bc={'-ù'},['13']={'U×^pX'},sq={''},['9']={''}}local br={[13]={''},[19]={''},[20]={''}}
local function bl(d)local R=L.own[d];if not R then R={};L.own[d]=R end;return R end
local function aN(d,bx)local ak=L.plan(d);local T={}for i=1,ak.n do if bx(ak[i],i)then T[#T+1]=i end end
if#T>0 then local i=T[t(#T)];return i,ak[i]end
end
local function aq(d,D)table.insert(ax.log,1,{c=d,d=r(),s=D});ax.log[13]=nil
if d==n.S(a.hero)then a.log(b('Ğ“'),D)end
end
local function bT(d,i,_)local b_=_=='9'and t(#bK)or nil
bl(d)[i]={k='m',s=_,w=({['9']=6,sq=5,flat=14,bc=20})[_]or 16,ci=1,mn=b_}
return b_ and e.monument(b_)or J(cf[_])end
local function ct(h)return h.t=='park'or h.t=='own'and h.o.k=='m'and not h.o.w and(h.o.s=='park'or h.o.s=='sq'or h.o.s=='9')or h.t=='obj'and h.k==9 and h.u>1 end
local function bP(h)return h.t=='free'or h.t=='ruin'or h.t=='field'or h.t=='wood'or h.t=='own'and h.o.k=='clear'end
local function cM(d)local E=n.Cities()[d].class
local ab={'flat'}if E>=2 then ab[2]='13'end
if E>=3 and a.year>=1925 then ab[#ab+1]='bc';ab[#ab+1]='bc'end
return ab[t(#ab)]end
function e.replace(d,i,_)local h=L.plan(d)[i]if not h or not ct(h)then return end
local b8=a.lower(L.nameOf(d,i))aZ.drop(d,h);local D=bT(d,i,_)aq(d,b('÷: ')..b8..b('HøAÑZ]ÉCÖ')..D..'.')L.touch();ai.refresh()end
local au={}function au.fix(d)
local i,h=aN(d,function(h)return h.t=='house'and(h.c or 5)<=6 end);if not i then return end
bl(d)[i]={k='alt',tt='house',cc=H(10,(h.c or 5)+3)}return b('÷ÙÜ^Õ]fÅÒGMHĞ–@ùdÿKwBY.')
end
function au.new(d)local i=aN(d,bP);if i then return b('øMBDGS&')..bT(d,i,cM(d))..'.'end end
function au.mon(d)local i=aN(d,bP);if i then return b('Ğ‘ÖfÜ&')..bT(d,i,t(2)==1 and'9'or'sq')..'.'end end
function au.open(d)for k,w in pairs(aZ.gone[d]or{})do local l=tonumber(k:match('^(%d+):'))if w~='x'and br[l]then aZ.gone[d][k]=nil;return b('÷UAfÜ&')..J(br[l])..'.'end end
end
function au.green(d)local i,h=aN(d,ct);if not i then return end
local _=cM(d)if d==n.S(a.hero)and not a.noEvents and not M.q[1]and not(a.jailed and a.jailed())then M.push('al_green',{c=d,i=i,k=_,m=J(cf[_]),n=L.nameOf(d,i)});return end
e.replace(d,i,_)end
function au.void(d)local i=aN(d,function(h)return h.t=='house'and(h.c or 5)<=7 end);if not i then return end
bl(d)[i]={k='alt',tt='ruin'}return b('Ğ•ÿÁ XÚÕ]DPHö Y ÕæF*ÜùCWT.')end
function au.worn(d)local i,h=aN(d,function(h)return h.t=='house'and(h.c or 5)>=4 end);if not i then return end
bl(d)[i]={k='alt',tt='house',cc=A(1,(h.c or 5)-2)}end
function au.shut(d)local i,h=aN(d,function(h)return h.t=='obj'and h.open and br[h.k]and h.u>1 end);if not i then return end
aZ.gone[d]=aZ.gone[d]or{};aZ.gone[d][h.k..':'..h.u]=r()
return b('ØGe&')..J(br[h.k])..b('H÷ZG DMßFEë×ñ')end
function au.lose(d)local i,h=aN(d,function(h)return h.t=='own'and h.o.k=='m'and h.o.ci and not h.o.w and(h.o.s=='9'or h.o.s=='sq')end);if not i then return end
local D=a.lower(L.nameOf(d,i));bl(d)[i]={k='clear'}return b('èÈJB*Te&')..D..'.'end
local cb,b9={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,ah)
local s=n.Cities()[d]if not s or s.ghost then return end
local bg=ai.econState(s).id
local l=0;for G,h in pairs(L.own[d]or{})do if h.k=='alt'or h.ci then l=l+1 end end
local aK=bg=='boom'or bg=='stable'and t(3)>1 or bg=='stagnant'and t(4)==1
ah=ah or aK and cb[t(#cb)]or not aK and b9[t(#b9)]
if l>=16 and ah~='green'and ah~='lose'and ah~='open'then return end
if ah=='new'or ah=='mon'then
local bf,ak=0,L.plan(d);for i=1,ak.n do if bP(ak[i])then bf=bf+1 end end
if bf<5 then return end
end
local D=au[ah](d)if D then aq(d,D)end
L.touch();if ah=='shut'or ah=='open'then ai.refresh()end
return D
end
function e.news()local Z=ax.log[1];if Z and r()-Z.d<7 then return n.title(n.Cities()[Z.c])..': '..Z.s end end
function e.last(d)for G,Z in ipairs(ax.log)do if Z.c==d then return Z.s end end end
local function b4(g)e.replace(g.c,g.i,g.k)end
M.add({al_green={t={'ü[B*J'},x={'{n}HÀEJCXKõBqzVWHöÉEÑZEÎIç+K{m}H÷Ùzê*TCJoVFÓKB^ÕV.'},o={
{{'÷ÈJILÃ'},function(f,g)f.energy=A(0,f.energy-16)if t(100)<=35+f.stats[5]*4+H(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);f.mood=H(100,(f.mood or 60)+10);aq(g.c,b('÷GrfOÏ&SPBfDBPe.'));return b('ÀXÃMíÓCZFqzVWHü[B×NÌÏFTrLJ@.')end
b4(g);return b('ÀXÃBëÏFL@BBLDG@.')end},{{'øŞí*DGå'},function(f,g)b4(g);f.cash=f.cash+14;f.energy=A(0,f.energy-20);return b('şA~JfF$14H÷ÙzCLç@BD rpJ.')end},
{{'À '},function(G,g)b4(g);return b('Ğ§NÛ +ÍõRdhÒBLOFÄKGî.')end}}}})B.reg('alive',{reset=function()ax={log={}}end,week_end=function(f)
if not f.alive then return end
local d,l=n.S(a.hero),#n.Cities()if d and t(3)==1 then e.change(d)end
for G=1,2 do local E=t(l);if E~=d then e.change(E)end end
end,extra=function()return ax end,setExtra=function(x)ax=x or{};ax.log=ax.log or{}end,})
end
do
local a=B.V
local O,H,A,C=B.math.fl,B.math.min,B.math.max,B.math.round
local b=a.L
local n,ai,L,ap=a.World,a.Civic,a.Town,a.Items
local function J(U)return b(U[1],U[2])end
local e={}a.Block=e
local aY={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'üÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ù'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}e.USE=aY
local bq=9
local function b7(F)return F==bq and b('ö ')or J(aY[F][1])end
local bJ={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aU(F)return{F,F,F}end
local function cH(d)return(ap.weeklyRoomRent(n.Cities()[d])or 6)/5 end
function e.fit(d,F)return(n.Cities()[d].class or 1)>=aY[F][6]end
function e.grid(d,i)
local h=L.own[d]and L.own[d][i]if not h or h.w then return nil end
if not h.g then
if h.k=='rent'then h.g={aU(1),aU(1),aU(1)}elseif h.k=='home'then local z=a.Works.homeAt(d,i);local l=z and a.Home.shape and#a.Home.shape(z)or 1;h.g={};for y=1,A(1,H(5,l))do h.g[y]=aU(bq)end
else return nil end
end
return h.g,h
end
function e.made(h)local F=bJ[h.k:sub(3)]or 1
h.k='block';h.g={aU(F)}h.g[2]=aU(F==2 and 1 or F==4 and 1 or F==6 and 5 or F)if F==5 or F==7 then h.g[3]=aU(F)end
end
function e.name(h)if h.k~='block'then return b('Ğ—: ')..a.lower(b7(bJ[h.k:sub(3)]or 1))end
local l,bR={},8
for G,R in ipairs(h.g)do for G,F in ipairs(R)do F=math.abs(F);l[F]=(l[F]or 0)+1;if F~=8 and l[F]>(l[bR]or 0)then bR=F end end end
return b('öCÓO&')..a.lower(b7(bR))end
function e.income(d,h)local l,ar,cD,s={},0,false,n.Cities()[d]
for G,R in ipairs(h.g)do for G,F in ipairs(R)do if F>0 then l[F]=(l[F]or 0)+1;if F==6 then cD=true end end end end
for y,R in ipairs(h.g)do for G,F in ipairs(R)do
local w=aY[F]if w and e.fit(d,F)then ar=ar+w[2]*(y==1 and w[3]or w[4])*(1+H(8,l[F]-1)*w[5])*((cD and(F==1 or F==7))and 0.75 or 1)end
end end
local bZ=0;for G,c in pairs(L.own[d]or{})do if c.g and not c.w then bZ=bZ+1 end end
return C(ar*cH(d)*(ai.econState(s).mult or 1)/(1+A(0,bZ-1)*0.12))end
function e.week(f,V)local ae=0
for d,a3 in pairs(L.own)do for G,h in pairs(a3)do if h.g and not h.w then
ae=ae+e.income(d,h)for G,R in ipairs(h.g)do for k,F in ipairs(R)do if F<0 then R[k]=-F end end end
end end end
ae=C(ae-A(0,ae-250)*0.4);f.cash=f.cash+ae
if V and ae>0 then V.earned=(V.earned or 0)+ae end
end
function e.fitCost(d,F)return A(4,C(cH(d)*(F==8 and 3 or 15)*A(1,aY[F][2])))end
function e.set(d,i,y,k,F,ae)local P,h=e.grid(d,i)if not P or not P[y]then return false end
if not e.fit(d,F)then a.err=b('ş~ÑZEj ÏW]M.');return false end
if F==6 and y>1 then a.err=b('÷ÙBçKZE*ğw]ÑÙñ');return false end
local l,bi=0,0
for c,R in ipairs(P)do for v,x in ipairs(R)do local cz=c==y and(ae or v==k);if cz and math.abs(x)~=F then l=l+1 end;if x==bq and not cz then bi=bi+1 end end end
if l==0 then return false end
if h.k=='home'and bi==0 then a.err=b('úrWQrçC:RdKÁñ');return false end
local af=l*e.fitCost(d,F)if a.person.cash<af then a.err=b('ø ')..a.dollars(af)..'.';return false end
return B.tx(function()a.person.cash=a.person.cash-af
for v=1,3 do if ae or v==k then if math.abs(P[y][v])~=F then P[y][v]=-F end end end
h.c=(h.c or 0)+C(af/2);L.touch();return true
end)end
function e.floorCost(d,P)return C((ap.homePrice(n.Cities()[d])or 400)*(0.2+#P*0.03))end
function e.maxFloors(d)return H(5,2+(n.Cities()[d].class or 1))end
function e.addFloor(d,i)
local P,h=e.grid(d,i);local f=a.person
if#P>=e.maxFloors(d)then a.err=b('öCÎIDGìhJÅõ.');return false end
local af=e.floorCost(d,P)if f.cash<af then a.err=b('ø ')..a.dollars(af)..'.';return false end
return B.tx(function()f.cash=f.cash-af;P[#P+1]={-8,-8,-8};h.c=(h.c or 0)+C(af*0.6);L.touch();return true end)end
function e.takeCost(d)return C((ap.homePrice(n.Cities()[d])or 400)*0.3)end
function e.take(d,i)local h,f=L.own[d][i],a.person
if h.k~='lot'or h.b~='house'and h.b~='bld'then return false end
local af=e.takeCost(d)if f.cash<af then a.err=b('ø ')..a.dollars(af)..'.';return false end
return B.tx(function()f.cash=f.cash-af
local P={};for y=1,H(e.maxFloors(d),h.b=='bld'and 3 or 2)do P[y]={-8,-8,-8}end
L.own[d][i]={k='block',g=P,c=(h.c or 0)+af};L.touch();e.open(d,i);return true
end)end
function e.has(d)for G,h in pairs(L.own[d]or{})do if h.g and h.k~='home'and not h.w then return true end end return false end
function e.open(d,i)e.at={d,i};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function c6(x,m,j,z,F,dP)a.box(x,m,j,z)local g=math.abs(F)if F<0 then for c=1,5 do a.line(x+c*22,m+z,x+c*22+18,m)end;a.cut(x+6,m+z/2-13,j-12,26)elseif g==1 or g==7 or g==bq then for c=0,2 do a.box(x+16+c*42,m+6,22,15);a.line(x+27+c*42,m+6,x+27+c*42,m+21)end
elseif g==5 then a.box(x+8,m+5,j-16,16);for c=1,7 do a.line(x+8+c*16,m+5,x+8+c*16,m+21)end
elseif g==6 then for c=0,3 do a.line(x+10+c*32,m+21,x+10+c*32,m+6);a.line(x+10+c*32,m+6,x+42+c*32,m+21)end
elseif g<8 then for c=0,7 do if c%2==0 then a.ink(x+8+c*16,m+5,16,8)else a.box(x+8+c*16,m+5,17,8)end end;a.line(x+8,m+21,x+j-8,m+21)end
a.text(x+3,m+z-25,b7(g),j-6,16,true)end
local function aQ()local d,i=e.at and e.at[1],e.at and e.at[2]local P,h=nil,nil
if d then P,h=e.grid(d,i)end
if not P then a.screen='town';return end
e.f=H(e.f or 1,#P)a.header(h.k=='home'and b('÷w^Õ]EÑÙ')or h.k=='rent'and b('şXÇ^Õ')or e.name(h),n.title(n.Cities()[d])..b(' tA+Íõ ')..a.dollars(e.income(d,h)))
local z=58;local a4=96+(5-#P)*z/2
a.ink(16,a4-8,448,5)for y=#P,1,-1 do local m=a4+(#P-y)*z
for k=1,3 do local x=20+(k-1)*147
c6(x,m,146,z,P[y][k],y==1)if e.f==y and(e.all or e.k==k)then a.box(x+2,m+2,142,z-4);a.box(x+3,m+3,140,z-6)end
a.hit(x,m,146,z,function()if e.f==y and e.k==k then e.all=not e.all end;e.f,e.k=y,k end,b('Ğ­ ')..y)
end
end
a.ink(6,a4+#P*z,468,4)a.text(16,398,(e.all and b('Ğ­ ')..e.f or b('Ğ­ ')..e.f..b('FWQA')..e.k)..b('HÀ=ZUCYQ:RÎIÑÙ @BWQ.'),448,16)for F=1,8 do local x,m=8+(F-1)%2*236,424+O((F-1)/2)*50
a.btn(x,m,228,45,J(aY[F][1])..' Â· '..a.dollars(e.fitCost(d,F)*(e.all and 3 or 1)),function()e.set(d,i,e.f,e.k,F,e.all)end)end
a.btn(8,628,464,50,#P>=e.maxFloors(d)and b('öChJÅõ')or b('øDGìÑÙ t')..a.dollars(e.floorCost(d,P)),function()e.addFloor(d,i)end)
a.bottom(function()a.screen='town'end)end
local cd={{'home',{'ş  '}},{'rent',{'şXÇ^Õ'}},{'g:shop',{'ĞœFòr@Á'}},{'g:rest',{'Ğ ÉJéAÑÙ'}},{'g:cafe',{'üÑ„C@BT'}},
{'g:office',{'úÑ„ÃUCÓO'}},{'g:work',{'ĞœDNT~qWZG'}},{'g:hotel',{'Ğ“ù'}}}function e.label(_)for G,w in ipairs(cd)do if w[1]==_ then return a.lower(J(w[2]))end end return _ end
function e.price(d,_)local j=ap.homePrice(n.Cities()[d])or 400;return C(j*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[_]or 1.35))end
function e.raise(d,i)e.at={d,i};a.screen='raise'end
local function dg()local d,i=e.at and e.at[1],e.at and e.at[2]
local h=d and L.own[d]and L.own[d][i]if not h or h.k~='lot'then a.screen='town';return end
a.header(b('Ğ§ÄLDGS'),b('LZRÁ ÒÔğÉGìEÑÙ'))for c,w in ipairs(cd)do local bx=w[1]:sub(1,2)~='g:'or e.fit(d,bJ[w[1]:sub(3)])
a.btn(8,76+(c-1)*60,464,54,J(w[2])..(bx and b(' Â·  ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'build',w[1],'me')))or b(' tj M')),function()if not bx then a.err=b('ş~ÑZEj ÏW]M.');return end
local ag,W=L.canBuild(d,i,w[1]);if ag then a.Works.tender(a.Works.plan(d,i,'build',w[1],'me'))else a.err=W end end)end
a.btn(8,562,464,54,b('ØX @BËT&wÁ ÍEÎ'),function()e.want={d,i};a.open('business',2)end)
a.wrap(b('ØX JDÁKùB*İsO äDT.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
B.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(f,V)if f.alive then e.week(f,V)end end,screens={block=aQ,raise=dg}})
end
do
local a=B.V
local O,H,A,C,X=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local b,al=a.L,a.roll
local n,ai,L,M,aA,az,cQ,bp=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=M.dice
local function J(U)return b(U[1],U[2])end
local function r()return a.elapsed or 0 end
local e={}a.Owner=e
local function aO()return{o={},j={},v={},gone={}}end
local o=aO()function e.get()return o end
local c_={{'Ç&õKùÑ„Ü'},{'&ÑÄÕ]àEs'},{'ÈÜ&îÖõ'},{'Gæ&SíôU'}}
local cV={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local cR={{'ö'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function b2(d,cI,P)local z=al(d*97+cI,951+P,960)local bV=z%5<2
local dJ=ai.mayor({originId=z}):match('%S+$')or''local as=J((bV and cR or cV)[z%8+1])..' '..a.Family.surname(dJ,bV)return{cid=d,name=as,trust=az.findTrust(d,as),role='',fem=bV,age=30+z%41,slot=6+cI%50,tr=z%6+1,tm=O(z/8)%4+1,craftId=9}
end
local function dk(h,i)return h.t=='obj'and h.k..':'..h.u or'h'..i end
local function dv(h)return h.t=='hall'or h.t=='obj'and(h.k>=5 and h.k<=8 or h.k==14)end
local function dM(d,i,h)if h.t=='own'then return(h.o.k=='m'or h.o.k=='clear')and not h.o.w and'm'or nil end
if h.t=='obj'then return ai.private(h.k)and'p'or'm'end
if h.t=='hall'or h.t=='park'then return'm'end
if h.t=='house'or h.t=='bank'or h.t=='club'or h.t=='church'then return'p'end
if h.t=='free'then return al(d*31+i,955,2)==1 and'm'or'p'end
if L.LAND[h.t]then return al(d*31+i,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return A(0,(o.v[d]or 0)-r())end
function e.gone(as)return A(0,(o.gone[as]or 0)-r())end
function e.bury(as)o.gone[as]=r()+7 end
local cc={bank={' '},club={' '},church={'YDŞP'},field={'Új='},wood={' ÿ'},ruin={'YîsOuJM'},free={'ÚäDT'},house={' '}}
function e.mayor(d)local s=n.Cities()[d]if not s or s.ghost or a.Politics.mayorCid==d then return nil end
local Z=a.Power.epoch(d);local _=d..':mayor';local D=o.o[_]or{}local c=b2(d,4000,Z)local as=ai.mayor(s,true)c.name,c.fem,c.trust,c.craftId,c.slot=as,false,az.findTrust(d,as),16,61
c.key,c.s,c.town,c.gone=_,D,true,e.vacant(d)c.role,c.place,c.trait=b('Ñ '),b('Ğ '),a.Power.known(d)==nil and b('NÁKÏF+ÉU')or a.Power.known(d)and b('Á')or b(' Á')
return c
end
function e.of(d,i)local h=L.plan(d)[i];local j=h and dM(d,i,h)if not j or n.Cities()[d].ghost then return nil end
local c
if j=='m'then
c=e.mayor(d);if not c then return nil end
local _=d..':t'..i;c.deal=o.o[_]or{};c.dealKey=_
else
local _=d..':'..dk(h,i);local D=o.o[_]or{}
c=b2(d,h.t=='obj'and h.k*40+h.u or 2000+i,D.g or 0)c.key,c.s,c.deal,c.dealKey,c.gone=_,D,D,_,A(0,(D.v or 0)-r())c.role=cc[h.t]and J(cc[h.t])or b('ËÍù&')..a.lower(ai.placeName(h.k))c.place,c.trait=b('Ğ£ '),J(c_[c.tm]);if h.t~='obj'then c.craftId=al(d+i,952,8)end
end
c.i,c.o,c.never=i,h,dv(h)return c
end
local function bh(c)o.o[c.key]=c.s;if c.dealKey then o.o[c.dealKey]=c.deal end;return c.s end
local c2=a.Market.homes
function e.notice(d)local aL,a5,ak={},{},L.plan(d)for k,z in ipairs(c2(d))do
local D=al(d*7+z.tp,953+O(r()/28),ak.n)for v=0,ak.n-1 do local i=(D+v*5-1)%ak.n+1;if not a5[i]and ak[i].t=='house'and not(L.own[d]or{})[i]then a5[i]=z;z.at=i;break end end
end
for i=1,ak.n do local h=ak[i];if h.t=='obj'and ai.private(h.k)and al(d*19+i,954+O(r()/56),5)==1 then a5[i]=true;aL[#aL+1]=i end end
return a5,aL
end
function a.Market.homes(d)local aL={}for G,z in pairs(e.notice(d))do if z~=true then aL[#aL+1]=z end end
table.sort(aL,function(g,N)return g.price<N.price or g.price==N.price and g.tp<N.tp end)return aL
end
function e.ad(c)return c.o and not c.never and(c.o.t=='free'or c.o.t=='own'and c.o.o.k=='clear'or e.notice(c.cid)[c.i]~=nil)or false end
function e.sells(c)return c.o~=nil and c.gone==0 and(c.deal.a~=nil or e.ad(c))end
function e.worth(c)local h,d,i=c.o,c.cid,c.i
local z=e.notice(d)[i]if type(z)=='table'then return z.price end
if h.t=='obj'then return a.Power.buyPrice(d,i)end
local l=L.landPrice(d,i)
if l then return A(10,C(l*(h.t=='house'and 1.6 or 1)))end
local dl=a.Items.homePrice(n.Cities()[d])or 400
return A(10,C(L.land(d,i)+dl*(h.t=='bank'and 3 or h.t=='club'and 1.6 or h.t=='church'and 1.4 or h.t=='own'and(h.o.k=='clear'and 0 or 0.7)or 0.3)))
end
function e.price(c)return c.deal.a or e.worth(c)end
function e.least(c)local k=e.ad(c)and 1 or c.town and 1.5 or({1.35,1.8,1.1,1.15})[c.tm]k=k*(1-(a.Odds.s(5)-5)*0.03)*(1-X(a.Odds.fame(c.cid),-60,60)/600)*(1-az.findTrust(c.cid,c.name)/450)*(1-(c.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return A(3,C(e.worth(c)*k*(({0.55,0.3})[c.deal.f or 0]or 1)))end
local function c1(c,l)bh(c);c.deal.a=l;c.s.no=nil end
local function bE(c,ad)if c.key then bh(c).no=r()+ad end end
local function bm(c)if(c.gone or 0)>0 then a.err=b('Ğ—ÎILêOWHø=^P=uësÖNÛ +&')..c.gone..'.';return true end
if(c.s.no or 0)>r()then a.err=b('şòIpÜÙHóÆCNÛ +&')..c.s.no-r()..'.';return true end
if c.never then e.line=c.o.t=='hall'and b('ûĞ Q? Ğ ~CVI? øAwM? öM ZChÆÓÁßı.')or b('ûĞ­Ähj BhHĞ­ÄİÓDwFAÔOàEhÆÓÁFZENVı.');return true end
end
function e.bid(c,l)if bm(c)then return false end
if a.person.cash<l then a.err=b('Ğ£Rq+KÙæ +.');return false end
if not aA.spend(20)then return false end
return B.tx(function()local a2=e.least(c);local R=l/a2
if R>=1 then
c1(c,l);a.Odds.xp(8);e.line=R>=1.6 and b('Ğ êÆÌËIJFôRdÕ=ã@Hû÷ËeH÷àXH÷äıHüVßFÒÔEñ')
or c.town and b('û÷=ÖhÖÆHĞ¯ BÉI=VıHÀGÓÁKA')..a.dollars(l)..'.'or b('ş[C[äOFÕHûĞ›UHÀGÓ]A')..a.dollars(l)..b('Â».')
return true
end
c.deal.t=(c.deal.t or 0)+1;bh(c)local bz=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if R<0.4 then bz=bz-1;c.deal.t=c.deal.t+1 end
e.line=R<0.4 and b('Ğ“Gæ^HûĞ—AÑÄ~ÆÓR]zrKòHúÌı.')or R<0.75 and b('ûĞœMHödZVÎI@BjoVÎ?ı')or b('Ğ êLÌËIuğrBçU@HûóHĞ•ÿÁ +Uı.')
if bz<=0 then c.deal.t=0;bE(c,10);e.line=e.line..b(' è=ã We *ÎŞI+.')else e.line=e.line..b(' ĞœÔYÊÿÁ J&')..bz..'.'end
return true
end)end
function e.coaxOdds(c)return a.Odds.talk(c.cid,({35,18,55,45})[c.tm]-(c.town and 5 or 0),az.findTrust(c.cid,c.name))end
function e.coax(c)if bm(c)then return false end
if c.deal.day==r()then a.err=b('÷àX~ïC=iMHØJ.');return false end
if(c.deal.m or 0)>=45 then a.err=b('Ğ£DÊ[C+åÓHø=SC.');return false end
if not aA.spend(60)then return false end
return B.tx(function()c.deal.day=r();bh(c)if a.Odds.hit(e.coaxOdds(c))then c.deal.m=H(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);e.line=c.town and b('ûĞ“jrBJAÌe FWZÜ^VÁKwıHĞ¢ğI*ùerLfKñ')or b('ûĞ—YVFAhXUrKBJAPıHĞ¢ğIËSíB*eCe.')
else e.line=({b('ûüJE=ãSHĞ¯ EîFTujVı.'),b('ûĞ—ÎIs NFfù G@ßFA~ÈsõHøVı.'),b('ûÀGDSHĞ¯ uÑ]DY]ë×u[F]uõı.'),b('ûĞœhYEL=V=QíqáÒıHĞœATMAV.')})[c.tm];if t(4)==1 then bE(c,5)end end
return true
end)end
local function bU(c,as,bw,ad,E)a.Politics.addFame(c.cid,-3)if a.Odds.hit((a.Odds.caught(c.cid,E)))then cQ.openCase(c.cid,as,bw,ad,4);return true end
end
local function cu(c,l)local D=a.Street.get();local ab=n.Cities()[c.cid].country;D.heat[ab]=X((D.heat[ab]or 0)+l,0,100)end
function e.pressOdds(c,aC)return a.Odds.scare(c.cid,22+(aC==2 and 25 or 0)+({0,-18,5,30})[c.tm]-(c.town and 12 or 0))end
function e.press(c,aC)local aE=a.Street.get()if bm(c)then return false end
if aC==2 and#aE.gang==0 then a.err=b('ÀİÊ+W&dRqV.');return false end
if(c.deal.f or 0)>=aC then a.err=b('Ğ—ÎIoqïCŞßHø=SC.');return false end
if not aA.spend(60)then return false end
return B.tx(function()cu(c,aC*6+(c.town and 10 or 0));az.bond(c,-40)
if a.Odds.hit((e.pressOdds(c,aC)))then c.deal.a=nil;c.deal.f=aC;bh(c);a.Odds.xp(5);aE.rep=H(100,aE.rep+1);a.Politics.addFame(c.cid,-2)e.line=aC==2 and b('Ğ£G]*ÜùCMBùVdBæHûĞ¯RÁ LOáõHø=SCorùeı.')or b('Ğ“VrËMB[FzBGMHûĞ¥jHø=SCorùeı.')
else bE(c,30);local bu=bU(c,b('Ğ£GdB×ÒQPDw'),60,12+aC*6,26+(c.town and 15 or 0))e.line=a.Odds.fame(c.cid)>=25 and b('ûö? şAoRíÏùAYVFdWuOáVCqÜHĞ˜SCÕÒı.')or c.tm==2 and b('÷EDedBzÁ BLÆ@BLZìGñ')or b('ûöıHşòIpÜËFA+^ÿÁÌ PÑ„.')
if bu then e.line=e.line..b(' Ğ‘ .')end end
return true
end)end
function e.kill(c,ah)local aE,f=a.Street.get(),a.person
if(c.gone or 0)>0 then return bm(c)and false end
if f.energy<30 then a.err=b('øÖ@ *ÙWCÍ.');return false end
if not aA.spend(180)then return false end
return B.tx(function()f.energy=f.energy-26;cu(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then f.health=A(4,f.health-30);e.line=b('ö ÕChMHödBNÛ UFBhNÛ fÜZñ');bE(c,60);bU(c,b('À'),120,50,45);return true end
aE.kills=aE.kills+1;aE.rep=H(100,aE.rep+8);aE.ghost=r()+8+t(20)f.stress=X(f.stress+35,0,100);f.mood=X((f.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;e.bury(c.name)for k=#bp.contacts,1,-1 do if bp.contacts[k].name==c.name and bp.contacts[k].cid==c.cid then table.remove(bp.contacts,k)end end
local bu=bU(c,b('Ğ£'),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,bu and-35 or-8)if ah=='j'then local v=o.j[c.cid]or{};o.j[c.cid]={g=(v.g or 0)+1,r=-30,v=r()+7}elseif c.town then a.Power.unseat(c.cid);o.v[c.cid]=r()+7;for k in pairs(o.o)do if k:find('^'..c.cid..':t')or k==c.key then o.o[k]=nil end end
else o.o[c.key]={g=(c.s.g or 0)+1,v=r()+7}end
if a.Past then a.Past.add(c.name..b('&NFEWZGRdYVC[C.'),true)end
a.log(b('Ğ“'),b('÷NIyj&')..c.name..'.')
e.line=(ah=='j'and b('Ğ“VA×AqD^WWHĞ§NÛ +Íõ ësÖz^MDFBÚSM.')or c.town and b('Ğ¤Ë ëD@FãÉ J ÒHĞ§NÛ +ÍõéJCÖU×^Ñ.')or b('øALjY RÎIoMHĞ§NÛ +Íõ ësÖYîsOFRqhYVHóT.'))..(bu and b(' öRÍHĞ‘Ö.')or'')
return true
end)end
function e.buy(c,bF)local f,l,d=a.person,e.price(c),c.cid
if f.cash<l then a.err=b('øCQÖ')..a.dollars(l-f.cash)..'.';return false end
return B.tx(function()local ag
if bF then ag=a.Biz.acquireExisting(d,c.o.k,c.o.u,l)else f.cash=f.cash-l;ag=a.Power.take(d,c.i,l)end
if not ag then return false end
if c.town then local G,dL=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(dL or 0)+l;if c.o.t~='free'and c.o.t~='own'and not L.LAND[c.o.t]then a.Politics.addFame(d,-6)end end
o.o[c.dealKey]=nil;a.Town.touch();L.settle(d)
a.log(b('À'),c.name..b('&ÆÓÔo]A')..a.dollars(l)..'.');a.screen='town';return true
end)end
function e.go(d,i)e.at,e.line,e.sum={d,i},nil,nil;a.screen='owner'end
local cU={{'ûúŞILåQP? ÷SÎH÷SÊôRîı.'},{'ûĞ•îBdYÁKÆÓFÄEÓOHĞ•îBYÁKäFÄJDı.'},{'ûØXSHúDjUFWTı.'},{'ûödKW? øBKW? Ğ­ÄÿÁ DJ+ı.'}}
local function cl(T)for k,N in ipairs(T)do if N then a.btn(8+(k-1)%2*236,420+O((k-1)/2)*62,228,56,N[1],N[2])end end end
local function bY(c,dI,dK)a.header(c.name,dI)a.card(8,72,116,132);a.Face.who(11,79,1.1,c,c.s and c.s.f and 2 or nil)a.bold(136,80,c.age..b(' '),330,19);a.text(136,108,c.trait,330,17)
a.text(136,134,b('ş ')..(c.r or az.findTrust(c.cid,c.name))..b('  100'),330,17)a.wrap(e.line or dK,220,444,26,5)end
local function cB(c,ah)return function()a.confirm(b('óB*Dw?'),c.name..b('HÀ[ù~ÖÃQFAUõ ëKÇ.'),function()e.kill(c,ah)end,b('Ğ˜'))end end
local function cx(c)local g,N=a.Odds.guess(e.worth(c),c.cid*41+c.i)return g and b('ó-oôFÉEDK')..a.dollars(g)..b('â€“')..a.dollars(N)..'.'or b('øDÿ^ùeRdhYV&MESM.')
end
local function cp()local c=e.at and e.of(e.at[1],e.at[2])if not c or n.S(a.hero)~=c.cid then a.screen=n.S(a.hero)and'town'or'map';return end
return c
end
local function aQ()local c=cp();if not c then return end
local ah=L.nameOf(c.cid,c.i)if c.gone>0 then
a.header(ah,c.role)a.wrap(e.line or(c.town and b('ü+KÑADF*D[Cä^qÁWHø=^ÑRDKy[UDINÛ +&')or b('÷ÙBpÜF*òBUHøîsOuësÖNÛ +&'))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b('öNÌíuËÌ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bY(c,c.role..' Â· '..ah,c.town and b('ûĞ£äD? Ğ£ jAÁ ÒÔLÆSHöÏwFÃeÔ@BqWòZı.')or J(cU[c.tm]))
local cj,aI=e.ad(c),c.deal.a
a.bold(16,340,aI and b('ş=ã@Ã&ÆÓÁKo]A')..a.dollars(aI)or cj and b('ÀGÓÁíEÈÑŠOõ&')..a.dollars(e.price(c))or c.deal.f and b('øÚBÁKorùe')or(c.deal.m or 0)>0 and b('Ğ“ZyîÊEùe')or b('úÑŠO~hÓMFÔÆìÒU'),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b('&=ãd')..e.coaxOdds(c)..b('  100,  ')..e.pressOdds(c,1),448,16)local bF=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local T={}local function an(g,N,be)T[#T+1]={b(g,N),be}end
if aI or cj then
if bF then an('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ¸ Ğ²ĞµÑÑ‚Ğ¸ Ğ´ĞµĞ»Ğ¾','Buy and run it',function()e.buy(c,bF)end);an('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ñ‚Ğ¾Ğ»ÑŒĞºĞ¾ ÑÑ‚ĞµĞ½Ñ‹','Buy the walls only',function()e.buy(c)end)else an('ĞšÑƒĞ¿Ğ¸Ñ‚ÑŒ Ğ·Ğ° ÑÑ‚Ñƒ Ñ†ĞµĞ½Ñƒ','Buy at this price',function()e.buy(c)end)end
end
if not aI then an('ĞĞ°Ğ·Ğ²Ğ°Ñ‚ÑŒ ÑĞ²Ğ¾Ñ Ñ†ĞµĞ½Ñƒ','Name your price',function()e.sum,e.line=e.sum or A(5,O(H(a.person.cash,(a.Odds.guess(e.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aI then an('Ğ£Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ ÑƒÑÑ‚ÑƒĞ¿Ğ¸Ñ‚ÑŒ Â· 1 Ñ‡','Talk the price down Â· 1 h',function()e.coax(c)end)end
an('ĞŸÑ€Ğ¾ÑÑ‚Ğ¾ Ğ¿Ğ¾Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ñ‚ÑŒ','Just talk',function()az.openTalk(c)end)if c.town and not aI then an('Ğ”Ğ°Ñ‚ÑŒ Ğ²Ğ·ÑÑ‚ĞºÑƒ Ğ¼ÑÑ€Ñƒ','Bribe the mayor',function()if not bm(c)then a.Power.go({k='plot',i=c.i})end end)end
if not aI and#T<7 then an('Ğ£Ğ³Ñ€Ğ¾Ğ¶Ğ°Ñ‚ÑŒ, Ñ‡Ñ‚Ğ¾Ğ±Ñ‹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ»','Threaten: sell it to me',function()e.press(c,1)end)end
if not aI and#T<7 then an('ĞŸÑ€Ğ¸ÑĞ»Ğ°Ñ‚ÑŒ Ğ±Ğ°Ğ½Ğ´Ñƒ','Send the gang',function()e.press(c,2)end)end
a.wrap(cx(c),362,444,17,1)T[#T+1]={b('Ğ£...'),cB(c)}
cl(T)a.bottom(function()a.screen='town'end)end
local function dd()local c=cp();if not c then return end
if c.gone>0 or c.deal.a then a.screen='owner';return end
local f=a.person
bY(c,b('óåT&')..L.nameOf(c.cid,c.i),b('÷WEdZdpQìAÑÄÉ? ÷ÏW]MeT~AÈSFLîCÁ fT= J=ã pWSß.'))
a.wrap(cx(c),332,444,22,2)e.sum=X(e.sum or 50,1,A(1,f.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(e.sum),448,30,true)local k=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 1
for v=0,2 do local l=k*10^v//1
l=O(l)a.btn(8+v*156,452,152,56,'+'..l,function()e.sum=e.sum+l end)
a.btn(8+v*156,512,152,56,'-'..l,function()e.sum=A(1,e.sum-l)end)end
a.text(16,574,b('Ğ£  ')..a.dollars(f.cash),448,17,true)a.btn(8,600,464,68,b('Àsì')..a.dollars(e.sum)..b(' AÑÄÉ'),function()if e.bid(c,e.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function dc()local d=n.S(a.hero);local s=d and n.Cities()[d]if not s or s.ghost then a.screen='map';return end
a.header(b('úÑŠ'),n.title(s)..b(' t*ËhÄCÒ'))
local T,ak={},L.plan(d)local a5,c3=e.notice(d)for i,z in pairs(a5)do if z~=true then T[#T+1]={i,J(z.h[1]),a.dollars(z.price)}end end
for G,i in ipairs(c3)do local c=e.of(d,i);T[#T+1]={i,L.nameOf(d,i),c and a.dollars(e.price(c))or''}end
for i=1,ak.n do if ak[i].t=='free'then local c=e.of(d,i);T[#T+1]={i,b('Ğ£äDuL DGå'),a.dollars(c and e.price(c)or L.landPrice(d,i)or 0)}end end
table.sort(T,function(g,N)return g[1]<N[1]end)if#T==0 then a.wrap(b('÷àX~OÄOàEhÆÓÁHó=ãSCqoB*ËhjÓ.'),90,444,26)end
local g,N=a.pager(628,#T,9)for k=g,N do local Z=T[k];local m=76+(k-g)*60
a.card(8,m,464,55,function()L.show(d,Z[1])end);a.bold(20,m+7,Z[2],330,18);a.text(20,m+31,b(' ')..a.Ward.name(d,a.Ward.of(Z[1])),300,15);a.bold(356,m+16,Z[3],106,19)end
a.bottom(a.back)end
function e.reporter(d)local s=n.Cities()[d]if not s or s.ghost or s.class<2 then return nil end
local v=o.j[d]or{g=0,r=0}if(v.v or 0)>r()then return nil end
local c=b2(d,3000,v.g or 0);c.s,c.j,c.craftId,c.slot={},v,15,60
c.r=X(50+O(v.r/2),0,100);c.honest=c.tm==2 or c.tm==3
c.role,c.place,c.trait=b(''),b('Ğ ù'),c.honest and b('VFÄS')or b('VFÄpT')return c
end
local cY={{'û{n}&P=FWZÜRNÌ ı'},{'ûĞ“j NSí*ÙæFTu{n}ı'},{'û{n} WK[^FTVßFYRı'},{'ûĞ˜Nõ q{n}&EF=ÉBBLXı'}}
local cP={{'ûúåAeF{n}?ı'},{'û{n} BeI*pÅı'},{'û÷ôIwÆ=F*WZÜC{n} hfVSı'},{'ûöNA{n} hLjMíqŞOWı'}}
local function bb(d,v,aK)local f=a.person
local D=J((aK and cY or cP)[t(4)]):gsub('{n}',f.name)a.Politics.addFame(d,aK and 4 or-4)if not aK then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local z=a.Street.get().heat;local ab=n.Cities()[d].country;z[ab]=H(100,(z[ab]or 0)+8)end
end
for G,z in ipairs(a.Serv.list())do if z.c==d then z.r=X(z.r+(aK and 4 or-4),5,100)end end
a.log(b('Ğ“'),D..(aK and b('. Ğ˜ +4.')or b('HĞ˜ÉUDI-4.')))o.last={d=r(),s=D}return D
end
local function df()
local d,f=n.S(a.hero),a.person;local c=d and e.reporter(d)if not c then a.screen=d and'place'or'map';return end
local v=c.j
local function dD()o.j[d]=v end
bY(c,b('MD jW^V'),v.r>=25 and b('ûĞFG^Ò^ziæ! Ğ§^ãFUwDBZı.')or v.r<=-25 and b('ûö? ÷BëÏ? ÀXSFRrUı.')or b('û÷SÎI*DrVHøVF*Jõõı.'))
a.text(16,364,(v.hush or 0)>r()and b('Ğœ[KBEoqhV.')or(v.paid or 0)>r()and b('üe&Öjñ')or v.r>=25 and b('ÀÖEoqq.')or v.r<=-25 and b('üÖLR.')or b('ÀiQioVß.'),448,18)
a.text(16,390,b('÷Q~eÖÉUDFÕX BNqLÏù.'),448,15)local function bs(ds,be)return function()if v.day==r()then a.err=b('øAàX~J=jyQS.');return end;if aA.spend(ds)then B.tx(function()v.day=r();be();dD();return true end)end end end
local aM=25+n.Cities()[d].class*20
cl({{b('öìäõ t1 '),bs(60,function()local l=5+t(5);v.r=H(100,v.r+l);e.line=b('Ğ“=ã@BEpŞHèDMÃILBz.')end)},
{b('ó=ãS'),function()az.openTalk(c)end},{b('şÊNõ'),function()if r()-(v.int or-99)<30 then a.err=b('Ğ˜Nõ ÓõKJéÎù.');return end;bs(90,function()v.int=r();e.line=b('ØA×V&')..bb(d,v,v.r>-25)end)()end},
{b('ÀXåìt')..a.dollars(aM),function()if f.cash<aM then a.err=b('øCQÖ+.');return end;bs(60,function()if c.honest then v.r=A(-100,v.r-35);e.line=b('üòKÑ„ZJÑ„GMBBòÌÏH')..bb(d,v,false)else f.cash=f.cash-aM;v.paid=r()+120;v.r=A(v.r,20);e.line=b('üòKÁéÿuqzWÃHĞ¯ÿupÜí.')end end)()end},
{b('Ğ—'),bs(60,function()if a.Odds.hit((a.Odds.scare(d,20+(c.tm==4 and 30 or 0))))then v.hush=r()+180;v.r=H(v.r,-20);e.line=b('ü[êLXAÖELXñ')else v.r=A(-100,v.r-40);e.line=b('Ğ£GrYQMH÷ WRR^Ñ„@FYGUH')..bb(d,v,false)end end)},
{b('Ğ£...'),function()o.j[d]=v;cB(c,'j')()end}})a.bottom(a.back)end
local function bo(f)for k,D in pairs(o.o)do if not D.g and not D.a and not D.f and not D.m and(D.no or 0)<r()then o.o[k]=nil end end
for k,w in pairs(o.gone)do if w<r()-1 then o.gone[k]=nil end end
for k,w in pairs(o.v)do if w<=r()then o.v[k]=nil;if k==n.S(a.hero)then a.log(b('ĞœÑ'),b('ö JCU×^Ñ&')..ai.mayor(n.Cities()[k])..'.')end end end
local d=n.S(a.hero);local c=d and f.alive and e.reporter(d)
if not c then return end
local v=c.j
if az.findTrust(d,c.name)>=55 and v.r<25 then v.r=25;o.j[d]=v end
if a.Street.get().rep>=25 and t(3)==1 then v.r=A(-100,v.r-3);o.j[d]=v end
if v.r~=0 and(v.hush or 0)<r()and t(6)==1 then
if(v.paid or 0)>r()or v.r>=25 then bb(d,v,true)elseif v.r<=-25 then bb(d,v,false)end end
end
function e.news()if o.last and r()-o.last.d<7 then return b('Ğ“: ')..o.last.s end end
B.reg('owner',{reset=function()o=aO();e.at,e.sum,e.line=nil,nil,nil end,week_end=bo,extra=function()return o end,setExtra=function(x)o=aO();for k,U in pairs(x or{})do o[k]=U end end,
deal_cards=function(av)local d=n.S(a.hero);local s=d and n.Cities()[d];if not s or s.ghost then return end
av[#av+1]={b('úÑŠO&ÕáFÍFô'),a.go('ads')}local c=e.reporter(d);if c then av[#av+1]={b('Ğ–: ')..c.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=aQ,bid=dd,ads=dc,press_man=df},})
end
