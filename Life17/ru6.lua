return function()
local f=L17
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,af,az,v,Y,Q,aY,T=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local function t(e)return v.dice(e)end
local A={}a.Purse=A
local s
local function aT()return{g={},t=0}end
s=aT()A.short=a.money
local cz={care={{{'õ'},0.42,2.2},{{'Ğœ+ÁDåF×Må'},0.30,0.9},{{'Ğ›TDBAo'},0.16},{{'Ğ tuFYUF+'},0.12}},
edu={{{'Ğ£'},0.62,1.3},{{'÷eFjT'},0.12,0.6},{{'ş&FYUFtu'},0.26}},safe={{{'Àù'},0.48,1.1},{{'À'},0.26,1},{{'ĞœoFÑ„jFOù'},0.26}},
clean={{{'÷ÌzFoUL'},0.28,1.1},{{'ıj&ğFjÿğ'},0.34,0.65},{{'Ğ¢ÅF=ÓFÅVğ'},0.38}},road={{{'ıeÏCO'},0.46,0.9},{{'Ğ©UFdÑ„JFQğ'},0.54}},
social={{{'ÀXöry'},0.72,0.25},{{'÷SğFÓMQS'},0.16,0.8},{{'Ğ•BAXIzöi'},0.12}},}A.STAFF=cz
local function aL(U)for J,bT in ipairs(aY.LINES)do if bT[1]==U then return bT end end end
function A.staff(g,U,l)local c,a5=cz[U][l],aY.cost(g,aL(U))local S=a5*c[2]if not c[3]then return nil,nil,w(S)end
local aH=u(1,w(Y.flow(g).wage*c[3]))return S>0 and u(1,w(S/aH))or 0,aH,w(S)end
function A.doctors(g)
local B=p.Cities()[g]if(B.d and B.d.doctors or 0)<=0 then return 0 end
return(A.staff(g,'care',1))end
A.sum=0
local function cY(...)return(f.F[7027]or f.cold(7027,function()return b,A,a,G,N,u,F end))(...)end
function A.noise(f3,e)return G(6+w(120*(e/u(1,f3))^0.7),7,100)end
function A.steal(...)return(f.F[7028]or f.cold(7028,function()return f,b,aY,A,Y,a,N,u,F end))(...)end
function A.term(g,fZ)return a.Code.term(g,fZ)end
function A.owed()return s.back and s.back[2]or 0 end
function A.clear()s.back=nil end
function A.owe(g,e)if e>0 then s.back={g,e}end end
function A.seize()local y,m=s.back,a.person
if not y then return 0 end
s.back=nil
local e=F(u(0,m.cash),y[2])if e<1 then return 0 end
m.cash=m.cash-e
if p.Cities()[y[1]]then local J,f1=Y.ensureCityGov(y[1]);Y.treasury[y[1]]=f1+e end
a.log(b('÷'),b('Ğ£OU]CñïA îïf')..a.dollars(e)..'.')return e
end
local bL={{{'ø]hKÕF*dK'},66,{'ÀdKëôSVíŞiGĞ£*zÁ[ YODM.'}},
{{'Ğ›~íuO×DV'},84,{'øÁ]FÜØÔ ÃöôDIÎFwAd.'}},{{'úÑ„ùJÏPM'},78,{'Ğ‘ÌQÜA jÃHGĞ•Ad ÿÁRAôÁRCKÊö.'}},
}A.WAY=bL
function A.fare(l,g)if l==1 then return(Y.flow(g).wage)*6 elseif l==2 then return u(50,N(a.person.cash/6))end
return 0
end
function A.chance(l)return G(w((a.Odds.sneak(bL[l][2]))-aY.susp*(l==3 and 0.75 or l==1 and 0.35 or 0.2)),5,95)
end
function A.havens(...)return(f.F[7029]or f.cold(7029,function()return p end))(...)end
local function fk(b1)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=p.cityHex(b1);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();p.updateRoutes()az.onArrive(b1);if a.Store.swapActiveTown then a.Store.swapActiveTown(b1)end
end
function A.flee(...)return(f.F[7030]or f.cold(7030,function()return f,b,T,aY,A,Y,s,a,p,t,N,F,fk,r end))(...)end
v.later('p_hunt',121,function()return b,T,A,s,v,a,t,N,u,F,r end)local eh={0.8,1,1.3,1.7,2,2.5}local function f5(g,e)return 7*math.log(1+e/(2*Y.flow(g).wage))/(eh[p.Cities()[g].class or 1]or 1)end
local eq={{50,{'ëÙ'}},{500,{'KÁÏhOè&'}},{5000,{'ÙùBÊÎEU'}}}
function A.given(g)return s.g[g]or 0 end
function A.rank(g,e)local n
for J,h in ipairs(eq)do if(e or A.given(g))>=h[1]*Y.flow(g).wage then n=h end end
return n
end
function A.note(...)return(f.F[7031]or f.cold(7031,function()return b,A,Y,s,H,a,p,u,F,w,f5 end))(...)end
local de={{'town',{'ş'},{'Ğ“e MWiFÆwKOMGĞ­wÜEei.'}},
{'care',{'Ğ‘ù'},{'Ğ›TDÊFOFğGĞœ+ùoBİeCD×N FKíQM@UÎ.'}},{'edu',{'Ğ¨'},{'ş&FFMSGĞ¨XÍÔ YåFKíQM@UÎ.'}},
{'clean',{'À'},{'ıLFj&ğFDP~GĞ“e D×NôÿFKíQM@UÎ.'}},{'poor',{'Ğ‘'},{'÷= ËqXIÆGĞ‘à~ÇRCFÜKÇPó'}},
}A.GIFT=de
function A.weeks(g,U,e)local bT=aL(U);if not bT then return 0 end
local K=u(1,Y.base(g)*0.92*bT[3]*0.1)return F(104,N(e/K))end
function A.give(...)return(f.F[7032]or f.cold(7032,function()return f,af,b,aY,A,Y,H,Q,a,p,N,u,F,w end))(...)end
function A.go(fj,k)A.mode,A.arg,A.sum,A.way,A.to,A.from=fj,k,0,1,1,a.screen
A.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function dR()local y=A.back or{'politics'};a.screen=y[1];a.filter=y[2]end
local function aD(bk)return function()local ab,ak=bk();if not ab then a.err=ak or b('÷ .')end end end
local function aM(W,k,y,K)a.text(16,W,k,292,18);if y then a.bold(312,W,y,152,19,true)end;if K then a.text(16,W+24,K,448,16)end end
local function ci(e)local j=string.format('%.1f',e):gsub('%.0$','');return b((j:gsub('%.',',')),j)..'%'end
local bg={}function bg.flow(...)return(f.F[7033]or f.cold(7033,function()return b,aY,A,Y,H,Q,a,p,u,ci,aM end))(...)end
function bg.line(...)return(f.F[7034]or f.cold(7034,function()return b,aY,A,Y,cz,H,a,p,aL end))(...)end
function bg.steal(...)return(f.F[7035]or f.cold(7035,function()return b,aY,A,Y,a,u,cY,aD end))(...)end
function bg.gift(...)return(f.F[7036]or f.cold(7036,function()return de,b,A,H,a,aL,u,cY,aD end))(...)end
function bg.great(...)return(f.F[7037]or f.cold(7037,function()return b,A,a,dR,u,cY end))(...)end
function bg.flee(...)return(f.F[7038]or f.cold(7038,function()return b,aY,A,H,a,p,bL,G,aD end))(...)end
local function aq(...)return(f.F[7039]or f.cold(7039,function()return A,Y,Q,a,p,bg,dR end))(...)end
local function aw(m)if s.back and not s.hunt and not T.legalCase and not a.jailed()then s.back=nil end
local z=s.hunt
if z and not a.noEvents and not a.jailed()and r()>=z[3]and p.S(a.hero)and p.Cities()[p.S(a.hero)].country~=z[1]then
if v.push('p_hunt',{c=p.S(a.hero),m=a.dollars(z[2]),s=z[2]})then z[3]=r()+45 end
end
end
f.reg('purse',{reset=function()s=aT();A.mode,A.sum,A.up,A.back=nil,0,nil,nil end,week_end=aw,extra=function()return s end,setExtra=function(E)s=aT();for l,L in pairs(E)do s[l]=L end;local ad={};for l,L in pairs(s.g or{})do ad[tonumber(l)or l]=L end;s.g=ad end,
screens={purse=aq},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,R,v,aZ,Y=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local X={};a.Code=X
local aa,b3=365,99999
X.YEAR,X.EVER=aa,b3
function X.law(...)return(f.F[7040]or f.cold(7040,function()return a end))(...)end
local function cp(e,k,y,K)local ak,l=e%10,e%100;return e..' '..(ak==1 and l~=11 and k or ak>=2 and ak<=4 and(l<12 or l>14)and y or K)end
function X.span(I)if I>=90000 then return b('')end
if I<60 then return I..b(' .')end
local W=N(I/aa);local ak=N((I-W*aa)/30.5)local j=W>0 and(a.ru and cp(W,'Ğ³Ğ¾Ğ´','Ğ³Ğ¾Ğ´Ğ°','Ğ»ĞµÑ‚')or W..(W==1 and' year'or' years'))or''if ak>0 and W<10 then j=j..(j~=''and' 'or'')..(a.ru and ak..' Ğ¼ĞµÑ.'or ak..(ak==1 and' month'or' months'))end
return j
end
local aB={{{'Ğ£'},15*aa,1},{{'Ğ¢CÃU'},15*aa,1},{{'õjÁÏRJÁ'},6*aa},{{'øÁ'},2*aa},{{'À Á'},300},{{'Ğ“Á'},500},{{'À '},120},{{'Ğ hAÄÚQSDØ'},4*aa},
{{'ÛÚQSDØ'},300},{{'Ğ£HqÄÚQSDØ'},240},{{'şOBE^^'},270},{{'øSÎJÏ*HS'},300},{{'À'},60},{{'ı '},150},{{'õ'},2*aa},
{{'ıÕLDØ'},2*aa,2},{{'ÀHØßOUÚ'},60},{{'Ğ¥OUCOUÚ'},90},{{'Ğ¯íro]'},200},{{'ı]ÍÎEKS&T'},aa},
}local function aG(j)for J,l in ipairs(aB)do if H(l[1])==j then return l end end end
function X.theft(g,e)local B=p.Cities()[g]local aH=u(500,(a.Civic.meanWeeklyWage(B)or 40)*52)return w(1.2*aa*(u(0,e)/aH)^0.5)end
function X.term(g,e)return G(X.theft(g,e),45,30*aa)end
function X.grand(g,e)return e>=Y.base(g)*2 end
function X.threat(g,e)local am=X.law(p.Cities()[g].country)if X.grand(g,e)and am.harsh==3 and am.death then return b('L]hî&')end
local I=X.term(g,e)*am.k*1.25
if am.life and I>am.top*aa then return b('KU]EHT')end
I=F(w(I),am.top*aa)if not a.ru then return X.span(I)end
local W=N(I/aa+0.5)return W>=1 and W..(W%10==1 and W%100~=11 and' Ğ³Ğ¾Ğ´Ğ° Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'or' Ğ»ĞµÑ‚ Ñ‚ÑÑ€ÑŒĞ¼Ñ‹')or N(I/30)..' Ğ¼ĞµÑ. Ñ‚ÑÑ€ÑŒĞ¼Ñ‹'end
function T.openCase(...)return(f.F[7041]or f.cold(7041,function()return T,R,a,p,N,aG,u,F,r,w end))(...)end
function X.capital(M,am)am=am or X.law(M.country)return am.death and((M.kills or 0)>=2 or am.harsh>=2 and(M.kills or 0)>=1 or M.war==1 and am.harsh>=2 or am.harsh==3 and M.grand==1)or false
end
function X.range(M)local am=X.law(M.country)local I=M.prisonDays*am.k*X.soft(M)local k,y=w(I*0.75),w(I*1.25)local fr=y>am.top*aa or(M.kills or 0)>=1
return F(k,am.top*aa),F(y,am.top*aa),X.capital(M,am)and'death'or fr and am.life and(y>am.top*aa or(M.kills or 0)>=2 or am.harsh>=2)and'life'or nil
end
function X.soft(M)local l=1
if M.hasLawyer then l=l*(M.star and 0.6 or 0.78)end
if M.speech then l=l*(M.speech>=26 and 0.6 or M.speech>=16 and 0.75 or M.speech>0 and 0.88 or 1.1)end
if M.plea=='guilty'then l=l*0.7 elseif M.plea=='back'then l=l*0.55 end
return l
end
function X.fee(M,b_)return w((35+F(M.prisonDays,25*aa)*0.25)/5)*5*(b_ and 4 or 1)end
local bU=T.mercy
function T.mercy(M)local e,a6=bU(M)local ad=M.prisonDays>10*aa and 0.45 or M.prisonDays>2*aa and 0.65 or M.prisonDays>200 and 0.85 or 1
if M.plea then ad=0 end
return w((e+(M.star and 10 or 0))*ad),a6
end
local function au(ac,j)a.log(b('÷'),j);if ac then ac.stopReason=j end;a.err=j end
local function dM(...)return(f.F[7042]or f.cold(7042,function()return X,T,R,v,a,t,aG,r end))(...)end
X.jail=dM
local function ff(M,am)local e=M.kills or 0;return e>=2 and 50 or e==1 and(am.harsh==3 and 35 or am.harsh==2 and 14)or 0 end
function X.verdict(...)return(f.F[7043]or f.cold(7043,function()return X,b3,b,T,aZ,R,a,aa,t,dM,ff,u,F,r,w,au end))(...)end
function T.hearing(m,ac)local M=T.legalCase
if not M or T.prisonDays>0 then return end
if p.C(a.hero)~=M.country then
if not M.absent and r()>=M.dueDay+30 then
M.absent=r();M.prisonDays=w(M.prisonDays*1.15)+7;M.fine=N(M.fine*1.5)if ac then ac.stopReason=b('÷*HÁÍÕPd:PLÁÌFAzVj pKÇ DHó')end
elseif M.absent and not M.kills and r()>(tonumber(M.absent)or M.dueDay)+X.limit(M)then
T.legalCase=nil
au(ac,b('÷H@]DADÁ:@^BdÍæCÉÿÔG÷+VQSIèCpJ YåË.'))
end
return
end
if r()<M.dueDay then return end
if M.prisonDays>60 and not M.asked and not a.noEvents then
M.asked=1
if v.push('law_day',{c=M.cid,m=M.charge})then return end
end
X.verdict(m,ac)end
function X.limit(M)return G(M.prisonDays,3*aa,15*aa)end
v.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,T,aZ,v,a,F end)local function by(e,j)R.kind,R.kill=nil,nil
R.total=R.served+e;T.prisonDays=u(1,e)a.log(b('÷'),j);a.err=j
end
function X.appeal(...)return(f.F[7044]or f.cold(7044,function()return f,X,b,T,aZ,R,a,aa,by,t,u,r,w end))(...)end
function X.appealFee(b_)return w((60+F(R.total,25*aa)*0.15)/5)*5*(b_ and 4 or 1)end
function X.appealOdds(b_)return G(14+T.countryLaw(R.co).courtIndep*3+(b_ and 22 or 0)+aZ.s(4)*2,5,80)end
function X.begOdds()local m,W=a.person,R.served/aa
return G(w(6+W*3+aZ.fame(p.S(a.hero))/8+(R.guard-50)/5+(m.vet and 8 or 0)-(R.kills or 0)*8+((m.mood or 50)>60 and 2 or 0)),2,70)
end
function X.beg(...)return(f.F[7045]or f.cold(7045,function()return f,X,b,T,aZ,R,a,aa,by,N,u,r end))(...)end
function X.board()if R.kind=='death'then return b3 end
if R.kind=='life'then return X.law(R.co).board*aa end
return w(R.total*(R.total>8*aa and 0.66 or 0.5))end
function X.day(...)return(f.F[7046]or f.cold(7046,function()return b3,b,T,R,v,a,aa,by,t,u,r,w,au end))(...)end
function X.left()if R.kill then return b('îILÕ@f')..u(0,R.kill-r())end
if R.kind=='life'then return b('KUÜÂ· YUE')..X.span(R.served)end
return b('áJÓI')..X.span(T.prisonDays)..b('  ')..X.span(u(R.total,T.prisonDays+R.served))
end
local function du()a.screen=a.jailed()and'prison'or'law'end
local function fz(...)return(f.F[7047]or f.cold(7047,function()return X,b,R,a,du,r end))(...)end
local function eL(...)return(f.F[7048]or f.cold(7048,function()return X,b,H,a,p,aa,du,u,F,w end))(...)end
function X.card(...)return(f.F[7049]or f.cold(7049,function()return f,X,b,T,aZ,a,r end))(...)end
f.reg('code',{extra=function()return{k=R.kind,n=R.kills,c=R.crime,o=R.co,d=R.day,x=R.kill,a=R.app,b=R.beg,e=R.eve}end,
setExtra=function(E)R.kind,R.kills,R.crime,R.co,R.day,R.kill,R.app,R.beg,R.eve=E.k,E.n,E.c,E.o,E.d,E.x,E.a,E.b,E.e end,reset=function()R.kind,R.kills,R.crime,R.co,R.day,R.kill,R.app,R.beg,R.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=fz,law_code=eL},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b,at=a.L,a.roll
local p,af,ai,v,bv,bI,aP,aR,aK=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local function av(g)return p.title(p.Cities()[g])end
local function bG(m,aV,c1)m.mood=G((m.mood or 60)+aV,0,100);m.stress=G((m.stress or 0)+c1,0,100)end
local function bC(g,e)if a.Politics then a.Politics.addFame(g,e)end end
local ao
local function cG()return{hits={},plan=nil,met={}}end
ao=cG()local x={}a.Doom=x
function x.hits()return ao.hits end
local function bp(dJ,ab,n)local br,h={[dJ]=0},{dJ};local l=1
while h[l]do local o=h[l];l=l+1
if ab(o)then return o end
if br[o]<(n or 1)then for I=1,6 do local _=p.near(o,I);if _ and not br[_]then br[_]=br[o]+1;h[#h+1]=_ end end end
end
end
local aB={tsunami={{'Ğ¦'},{'÷=JBjCFANAKòyOIåGÀY^ uEñïÓIÄCåGøÎEeB{c}ÍæCN.'},150,0.55,45,function(z)return bp(z,function(o)return p.W(o)==0 end)end},
quake={{'Ğ—'},{'÷eWËG÷=JBsUSBKèFK^ iXJGõİeC{c} áJdIDÇITèÒN DU.'},130,0.62,40,function(z)return bp(z,function(o)return p.T(o)==3 end,2)end},
volcano={{'Ğ˜'},{'Ğ“OFÆYjöP~ZAÑËFäïdGøİe^ {c}ÒN@UI]FARBÁWLWÎ.'},170,0.5,35,function(z)return bp(z,function(o)return p.T(o)==3 end)end},
storm={{'Ğ£'},{'õNLWßåAİeB{c}qçZ PWÓ+trFKAEKË.'},60,0.85,25,function()return true end},blaze={{'õSğhK'},{'ìjSÓIÆàCGş ÔÅİeB{c} DJEØCUFBÅ*hDÇ T Ì.'},100,0.75,30,function(J,B)return B.class>=2 end},
dam={{'ÀHå*Yo'},{'ÀYoBÄCeB{c}RCÄLJBÌÏGõ~BzB]öqsJBáFqLÄCÑ.'},110,0.7,35,function(z)return bp(z,function(o)return p.W(o)and p.W(o)~=0 or p.T(o)==2 end)end},
stone={{'Ğœ'},{'õrUI=İe^ {c} DJEBXùGúÜJEÆå]ïö*ÿGÀHÑ„ÌjB+ÔWEÎEO.'},80,0.8,20,function(z)return at(z,771,4)==1 end},
}local el={'tsunami','quake','volcano','storm','blaze','dam','stone'}x.KIND=aB
local function dZ(m,e)if m.energy<e+4 then a.err=b('ø .');return false end;m.energy=m.energy-e;return true end
local em={{{'ÛdğÈöh sJV (30WZ)'},function(m,al)
if not dZ(m,30)then return false end
local e=1+t(4);bC(al.cid,14);bG(m,12,8);ai.gainCraft(m,12,3)if aK then aK.add(b('Ğ‘+BİeC')..av(al.cid)..b('GĞ˜-K sJVPPÿZAöf')..e..'.')end
a.err=b('ÛPÿZAöf')..e..b('GúoWäZF=å ADX.')end},{{'÷dÈØÁ@yH'},function(m)ao.keep=r();bG(m,-6,4);a.err=b('ÛPÌAt~×FYBA-wiV.')end},
{{'Ğ£AİeBÍUùi'},function(m)m.satiety=u(10,(m.satiety or 50)-15);bG(m,-8,6);a.err=b('ıeBKÆSÎGÛLMCÆTFËB.')end},
}for l,I in pairs(aB)do bI.KINDS[l]={weeks=4,care=-1,econ=-4,t=I[1],x=I[2],e={'Ğ“eP Å=ë]E[ùfKVoBUhsåFïÏ ÅğFBùUqöAó'},o=em}end
function x.strike(aG,g)local I,B,m=aB[aG],p.Cities()[g],a.person
if not I or not B or B.ghost then return false end
local bQ=p.S(a.hero)==g and not(a.jailed and a.jailed())for o=#bv.mods,1,-1 do local ak=bv.mods[o];if ak.cid==g and ak.ruin then table.remove(bv.mods,o)end end
ao.hits[g]={k=aG,d=r(),y=a.year,n=B.live or B.pop}bv.mods[#bv.mods+1]={cid=g,clean=-5,care=-5,safe=-3,econ=-26,left=I[3],total=I[3],ruin=1}B.basePop=B.basePop or B.pop;B.live=u(40,N((B.live or B.pop)*I[4]));B.pop=B.live;B.children,B.seniors=nil,nil
local bD=aP.ownedHome[g];local ch
if bD then bD.cond=u(1,(bD.cond or 5)-3-t(4));bD.tenant=false;ch=b('õ@^rÁ.')end
for J,q in ipairs(a.Biz.firms)do if q.cid==g then q.cond=u(1,q.cond-4);q.stock=N(q.stock/3);q.idle=2;ch=b('õCSEKDOJ.')end end
for J,K in ipairs(a.Know.contacts)do if K.cid==g then K.trust=G((K.trust or 20)+(bQ and 8 or 0),0,100)end end
bI.spawn(aG,g)a.layerKey=nil
if ch then a.log(b('À'),av(g)..': '..ch)end
if bQ then
if aP.lease and aP.lease.cid==g and t(2)==1 then aP.lease=nil;aP.syncHousing()end
local fP=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=I[5]-fP then m.health=u(4,m.health-14-t(16));a.Body.hurt(m,({'ribs','arm','leg','head'})[t(4)],H(I[1])..'.')end
if m.alive and t(100)<=2 then a.Body.die('luck',H(I[1])..b('GĞ“e DHZAÃAN.'));return true end
if aK then aK.add(H(I[1])..': '..av(g)..b('GÛÍAi.'),true)end
end
return true
end
function x.text(g)local z=ao.hits[g]if not z or aK.ruinLevel(g)<=0 then return nil end
return H(aB[z.k][1])..', '..z.y,v.say(aB[z.k][2],{c=g})..b(' ıE+ ÌIZA')..a.num(z.n)..b(' .')
end
local fp=aK.ruinText
function aK.ruinText(g)local k,y=x.text(g);if k then return k,y end;return fp(g)end
v.later('dm_omen:thing dm_come',123,function()return b,ao,v,bv,a,p,t,bC,u,F,r,dZ,bG end)local fo=aP.onHexEnter
function aP.onHexEnter(z)fo(z)
local K=p.S(z);local h=K and ao.hits[K]if h and aK.ruinLevel(K)>25 and ao.met[K]~=h.d and h.d<r()then ao.met[K]=h.d;if v.push('dm_come',{c=K})then ao.door=true end end
end
function x.door()if ao.door then ao.door=nil;return v.q[1]~=nil end end
local function eP(m)
local c=ao.plan
if c then
if r()<c.d then return end
ao.plan=nil
if c.c==p.S(a.hero)and ao.warn then ao.warn=nil;bC(c.c,15)end
local eG=m.cash
x.strike(c.k,c.c)if m.alive and c.c==p.S(a.hero)and not(ao.keep and r()-ao.keep<15)then local e=F(N(eG*0.2),150);if e>0 then m.cash=m.cash-e;a.log(b('À'),b('À~ sJ^ áJÓI')..a.dollars(e))end end
return
end
if r()<60 or t(64)>1 or bI.pending then return end
local ap=p.Cities()local g=t(7)==1 and p.S(a.hero)or t(#ap)local B=ap[g]if B.ghost or aK.ruinLevel(g)>0 then return end
local ab={}for J,l in ipairs(el)do if aB[l][6](B.cells[1],B)then ab[#ab+1]=l end end
if#ab==0 then return end
ao.plan={k=ab[t(#ab)],c=g,d=r()+7+t(7)}if g==p.S(a.hero)and t(3)>1 then v.push('dm_omen',{c=g})end
end
local an={list={},next=90}local d={}a.Great=d
local aQ={rail={{'Ğ–SÕ=@e'},90,{'KÕBEiÚEeè'},1840},
road={{'Ğ‘æ@e'},70,{'ÓfÈDCA'},1900},dam={{'ÀYoB ÑHD×ù'},110,{'OYBAN@PÎEO'},1890},
light={{'Ğœ'},40,{'ÕdÏhLÎqjV'},0},mast={{'Ğ '},60,{'àBO]M[@J'},1922},air={{'ĞÑ'},100,{'iXÁPÍæh'},1925},
stat={{'Ğœ'},35,{'jáIAzÕC Ñ„YOi'},0},park={{'ìK+&'},45,{'DPq='},1880},star={{'ú'},55,{'ÁÏFXqÏC]'},0},
}local cy={'rail','road','dam','light','mast','air','stat','park','star'}d.WORK=aQ
local ef={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function d.mast()for J,C in ipairs(an.list)do if C.k=='mast'and C.e then return true end end end
local function cb(g,l)for J,C in ipairs(an.list)do if C.c==g and(not l or C.k==l)then return C end end end
d.of=cb
local function c0(g,l)local z=p.cityHex(g)if l=='rail'or l=='road'then return z end
local d_={};for J,C in ipairs(an.list)do d_[C.h]=true end
local function bP(o)if p.S(o)or p.W(o)~=nil or d_[o]then return false end;for I=1,6 do local _=p.near(o,I);if _ and p.road(o,_)then return false end end;return true end
local d3={light=function(o)return bp(o,function(_)return p.W(_)==0 end)end,star=function(o)return p.T(o)>=2 end,dam=function(o)return p.T(o)>=2 or bp(o,function(_)return p.W(_)end)end,park=function(o)return p.B(o)==1 or p.T(o)==3 end,air=function(o)return p.T(o)==1 end}
return bp(z,function(o)return bP(o)and(not d3[l]or d3[l](o))end,2)end
local function bc(g,l)return p.roadPath(p.cityHex(g),l=='rail'and function(o)local K=p.S(o);return K and K~=g and p.Cities()[K].station end or function(o)local K=p.S(o);return K and K~=g and p.Cities()[K].class>=F(3,p.Cities()[g].class+1)end)end
function d.fits(g,l)local B,C=p.Cities()[g],aQ[l]if B.ghost or a.year<C[4]or cb(g,l)then return false end
if l=='rail'then return not B.station and bc(g,l)~=nil end
if l=='air'then return not B.air and B.class>=2 and c0(g,l)~=nil end
if l=='road'then return bc(g,l)~=nil end
return c0(g,l)~=nil
end
local function ax(C)return aQ[C.k][2]end
function d.start(g,l,fi)local C={k=l,c=g,h=c0(g,l),p=0,y=a.year,me=0,st=0,my=fi or nil}an.list[#an.list+1]=C;a.layerKey=nil
a.log(b('õST DHT'),H(aQ[l][1])..': '..av(g)..b('GĞ YRJp.'))
bI.news=H(aQ[l][1])..': '..av(g)return C
end
local function dt(C)local B=p.Cities()[C.c]if C.k=='rail'then local h=bc(C.c,'rail');if C.r then h=C.r elseif h then C.r=h end;if h then p.layRail(h)end
elseif C.k=='air'then B.air,B.futureAir=true,nil
elseif C.k=='road'and not C.r then C.r=bc(C.c,'road');if C.r then p.paveRoad(C.r,4)end end
end
function d.name(C)return H(aQ[C.k][1])..(C.nm and' Â«'..C.nm..'Â»'or'')end
local function e6(...)return(f.F[7050]or f.cold(7050,function()return af,bI,b,d,aK,v,H,a,p,aQ,dt,bC,av,bG end))(...)end
local function ae(C,e)C.p=C.p+e;if C.p>=ax(C)and not C.e then e6(C)end end
function d.give(C,e)local m=a.person
if m.cash<e then a.err=b('øCQN@UÎ.');return false end
return f.tx(function()m.cash=m.cash-e;C.me=C.me+N(e/40);a.Purse.note(C.c,e);a.err=b('ıUAAÍNuGõd spòß&@MS.');ae(C,e/d.point(C.c));return true end)
end
function d.point(g)return a.Politics.big(g,100)end
function d.total(g,l)return aQ[l][2]*d.point(g)end
function d.work(...)return(f.F[7051]or f.cold(7051,function()return f,ai,b,v,H,a,p,aQ,aR,t,r,ae,av end))(...)end
d.COST=600
function d.propose(...)return(f.F[7052]or f.cold(7052,function()return f,an,b,d,a,bC,ae end))(...)end
local function cJ()for J,C in ipairs(an.list)do if C.c==p.S(a.hero)and not C.e then return C end end end
local function f9(e)return function()local C=cJ();if C then ae(C,e)end end end
v.later('gw_open gw_find gw_risk gw_song',124,function()return b,v,a,p,t,bC,u,bG,f9 end)local dn={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dp={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local da={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local ey={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function d.sign(l,E,W,bt)for J,h in ipairs(dn[l]or da)do bt(E,W,h)end
for J,h in ipairs(dp[l]or dp.crane)do a.ink(E+h[1],W+h[2],h[3],h[4])end
end
function d.busy(o)for J,C in ipairs(an.list)do if C.h==o then return true end end end
local function fy(E,W,h)for l=1,#h-3,2 do a.line(E+h[l],W+h[l+1],E+h[l+2],W+h[l+3])end end
function d.mark(o,E,W,bt)for J,C in ipairs(an.list)do if C.h==o then
local j=not C.e and da or dn[C.k]if j then
local dB,dC=0,0
if C.k=='rail'or C.k=='road'then dB,dC=-30,12 else a.cut(E-24,W-20,48,38)end
d.sign(not C.e and'crane'or C.k,E+dB,W+dC,bt)end
end end
local K=p.S(o)if K and aK.ruinLevel(K)>10 then
for J,h in ipairs(ey)do bt(E,W,h)end
a.cut(E+4,W-14,13,15);bt(E,W,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bt(E,W,{6,2,15,-9});bt(E,W,{8,-8,14,2})end
end
function d.note(o)for J,C in ipairs(an.list)do if C.h==o and not p.S(o)then return d.name(C)..', '..av(C.c)..'. '..(C.e and b('ú  ')..C.e..b('. ıÁ: ')..H(aQ[C.k][3])or b('÷HTFYVEÆ')..F(99,N(C.p/ax(C)*100))..'%')..'.'end end
end
local function aw(m)if not a.noEvents and m.alive then eP(m)end
for J,C in ipairs(an.list)do if not C.e then ae(C,(0.5+p.Cities()[C.c].class*0.22)*(aK.ruinLevel(C.c)>30 and 0.3 or 1))end end
if a.noEvents or r()<an.next then return end
an.next=r()+420+t(420)
local a0=0;for J,C in ipairs(an.list)do if not C.e then a0=a0+1 end end
if a0>=3 or#an.list>=24 then return end
for J=1,12 do
local g=t(5)<=2 and p.S(a.hero)or t(#p.Cities());local l=cy[t(#cy)]if d.fits(g,l)and not(cb(g)and not cb(g).e)then d.start(g,l);return end
end
end
local function eJ(B)for J,C in ipairs(an.list)do if C.c==B.id then
local ad=C.e and ef[C.k]or{econ=7}B.econMod=(B.econMod or 0)+ad.econ
for J,E in ipairs({'clean','care','safe'})do if ad[E]and B.d[E]then B.d[E]=G(B.d[E]+ad[E],1,10)end end
end end
end
local function aq(...)return(f.F[7053]or f.cold(7053,function()return an,b,d,cy,H,a,p,aQ,N,F,ax,r,fy,av end))(...)end
f.reg('great',{reset=function()ao=cG();an={list={},next=90};d.sel,d.c=nil,nil end,week_end=aw,city_mod=eJ,extra=function()return{q=ao,g=an}end,setExtra=function(E)ao=cG();for l,L in pairs(E.q or{})do ao[l]=L end
an=E.g or{list={},next=r()+90};an.list=an.list or{};d.sel,d.c=nil,nil
if#p.Cities()>0 then for J,C in ipairs(an.list)do if C.e then dt(C)end end end
end,deal_cards=function(aj)aj[#aj+1]={b('õSğCDHADOÏ'),function()d.sel=nil;a.open('great',1)end}end,screens={great=aq},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,ai,v=a.World,a.Hero,a.Scene
local t=v.dice
local function H(L)return b(L[1],L[2])end
local cr={{'Ğ£ Ó]BALùBAXßH.'},
{'ĞœÁRCKM[:P@&İH&ùR~ZAÑŠ+yÏ.'},{'Ğ‘=WÒAUÍY&A~FB&íN.'},
{'ıUIÆõULCoCÁİ~.'},{'ĞœX&PRÌæEOİjCKñ]DA÷Xù.'},{'Ğ­Ñ„SB N^PFt fSÕEON[.'},
{'÷LùCNA=~M[PİXVó'},{'õ^Q áörÁ ËT.'},{'Ğ£ OÑ„BDæECÏruVFæEôSVT:Wt.'},
{'õeÏŞ=ö ÙùBöhAKÇ yİ~i.'},{'ĞœjğCÄåPEÉLQ[ BàFyRCIÅ Y@Å.'},
{'ıLëĞ—tCæFt ÁPRhĞ“Jó'},{'÷ißeTPÆ DjAZdIUCdfĞ—×F1896İ~.'},
{'úÑ„jğh&ñMN DCLAùV.'},{'şQBZBÙCrÁëĞ›ïFtßrDHCO Ğ¥.'},
{'÷AKZpIKCsJêf1826İ~*H 1823-.'},{'şuLïöÍ×Ë ySAÆKíOFt YåJË.'},
{'ÀLÄWNÑ„jrDZA Ğ›uuC 1868İ~GúÍİVqjJ[.'},{'úQAJùßJrAÉYÙÖYôSVÌğ.'},
{'Ğ¨SINßåAêXEY OPWË.'},{'úÜyàE+& OHPÌMWYAu.'},{'Ğ“jP~BKHhiLsNÍDCX~]GÀtFKÇ@Er.'},
{'Ğœ++-× +Ç*EUùÈdVP@U.'},{'Ğ‘Aäö + àT.'},{'Ğ§SVôÔIÄCÔHFtPH.'},
{'Ğ¨QÏ*PçÜæFt Q^VPPhõSU].'},{'õ ĞDJA ~=PSBØUïö Lùö*H DOV ÑGĞ­ŞDÙ.'},
{'ÀsTÍRJBUM[ ÿÁPEtrDHğ.'},{'şAä~ÇPEÉCNA&.'},{'Ğ£ŞMA[AVFCÆó'},
{'Ğ—XYEÃIéjP~FÜyÈÎEeFt uEDM.'},{'Ğ‘éçÜàÈKKiFÜjPÎEUùÈO.'},
{'şMröFAÌAEtUtéUö[FTé~.'},{'Ğ¢~íLÊNqğÇêFAYåhÓÓ.'},{'õ ĞCÃI~ßO]EùN:PP~C]ESs.'},
{'Ğ›UùéçN sLÈ&CæCSÑ„=.'},{'À-×ÙAûsQüqûæüWV-HDU&ğfY z.'},{'÷Q ÎC~:P ÚH]P×ÉuÍ*àJ.'},
{'ĞœOAÃIÆéQLTFHCĞ.'},{'Ğ£ÍLÁÍLÃéçÜsIèCêH.'},{'Ğ VCÑ„ioEHÇ[WL.'},
{'ÀLÄPéCH×RpJBUÿoB Ğ¯K&A[ NRs.'},{'Ğ›ÆJN[ Y Ğ—tAKAÆNC×NBİ~.'},
{'ìÍMPÓK=&WZFt ToT.'},}local aa={{1826,'Ğ’Ğ¾ Ğ¤Ñ€Ğ°Ğ½Ñ†Ğ¸Ğ¸ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¹ ÑĞ½Ğ¸Ğ¼Ğ¾Ğº ÑĞ²ĞµÑ‚Ğ¾Ğ¼. Ğ’Ñ‹Ğ´ĞµÑ€Ğ¶ĞºĞ° Ğ½ĞµÑĞºĞ¾Ğ»ÑŒĞºĞ¾ Ñ‡Ğ°ÑĞ¾Ğ².','In France the first photograph was made. The exposure took hours.'},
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
}local D={n=0}local d={}a.Facts=d
local function fn(...)return(f.F[7054]or f.cold(7054,function()return b,a,p,t end))(...)end
function d.take()D.n=D.n%#cr+1;return D.n%4==0 and fn()or H(cr[(D.n*17+(a.seed or 1))%#cr+1])end
function d.line()local C=N((a.elapsed or 0)/7);if D.w~=C or not D.s then D.w,D.s=C,d.take()end;return D.s end
local s={{{'À'},{'øÕ=^ùëTC=N DO]fû{n}ü Ğ˜WYMFKñZAAÄ.'},true,
{{'Ğ dîÈØÁ'},{mood=8,fame=1},{'ú spJë×Nó'}},{{'ÀÓKÖÆ$2'},{cash=-2,mood=4},{'ÀAÍÙYËGúÍ*O.'}}},
{{'Ğ§ '},{'Ğ£HPPA*zçhuGõHrÙ:RCÊGõ ÅCspTfûõLMFu*zÄü.'},nil,
{{'õ'},{mood=8,fame=2},{'Ğ¥íñïBiPGúÒçCzÄ.'}},{{'ú'},{mood=2,stress=3},{'ú OåÊN[FÚBN.'}}},
{{'Ğ¦ '},{'ÀEà]hÙùCäSA=Gú á×VZ[ŞÍ]hADFKíÉÄÌAË.'},nil,
{{'şÖtPjöã $1'},{cash=-1,mood=12},{'úrçZ yYPiëGÀEKM.'}},{{'Ğ˜AESi'},{stress=-2},{'÷u Á*ESiPÒ CDeï.'}}},
{{'Ğ‘'},{'õ T=CÔTFÍÔCT:PİeFÃFKpIûÌIEeü.'},nil,{{'øAÑwÃ'},{mood=12,energy=-10,stress=-8},{'÷TTFëËF&ÚGĞ‘Ee.'}},{{'şÈKßÃ^'},function(m)if t(3)==1 then m.cash=m.cash+22;return b('Ğ–ÃíA$22GĞ˜ ÿÁ ~ÆT.')end;m.energy=u(0,m.energy-14);return b('Ğ§LAYSAŞÊUt.')end}},
{{'şYëK'},{'şY ÁëÊCpEAÉ~MGÀDLİVjMfûúWjÅNGĞ—=MFÉ=EYOÇü.'},nil,
{{'ÀVLÖY'},{mood=7,stress=-6},{'Ğ§LÕR+SöPÍAOFwÉYOZ.'}},{{'úOÖSÎOã $2'},{cash=-2,mood=3},{'şY ÁëSÎOÑ„D.'}}},
{{'Ğ›'},{'øBÿAÅÇÍO×GĞ“àÏ*zfØhGõe*z:@B[.'},nil,{{'Ğ‘  $2'},function(m)if m.cash<2 then a.err=b('ø $2.');return false end;m.cash=m.cash-2;local n=t(10);if n==1 then m.cash=m.cash+45;return b('ÛPòUF$45GĞ“AKYSA yÎUt.')elseif n<5 then m.rations=(m.rations or 0)+3;return b('Ğ“Gú DJÒt y+iAAXŞåUt.')end;return b('ÀDGĞ“IKï.')end},{{'ÀHDEYN'},{mood=5},{'õe*zPJôSVFYjhCÄJ*LÄ.'}}},
{{'ø]RDHÿ'},{'õ@BdB]A-w=DOÊN HI*D^@^C=äGúoqY CFAThOôÔIñó'},nil,
{{'À~A êï'},{mood=10,energy=-6},{'Ğ¢iRÚFÜàBÿÁ Jd.'}},{{'÷ÈAÔ'},{energy=12,stress=-10},{'Ğ£HP*HïpIÒuJ]D.'}}},
{{'Ğ§dë'},{'Ğ‘UÏCd*HZAz=ùQGĞ“e ZWMÈÑYôdrè^.'},nil,{{'ÀYOÖÎEÆu'},{energy=15},{'Ğ›hd B[ù.'}},{{'ÀYOÖÎEÆäË'},{mood=12,stress=-6},{'õCAAeJpGìBSöPFwÉ.'}}},
{{'Ğ¤Ñ„'},{'Ğ¤YÚOÑ„*HMrDÇI^WôWtÁ:@ H]EÁ.'},nil,{{'õ'},{mood=9,fame=1},{'şË*pJGøByefûFTN[FÀÁü.'}},{{'úîQ['},{stress=-1},{'õÃEdrDZADGúPS C.'}}},
{{'ıÑIÆQ'},{'÷zPEjCÁWL&íPÌÏGıÓíDMF~ÍSFÆàCÕ.'},nil,
{{'÷ÃIO'},function(m)if t(12)<=m.stats[4]then m.mood=G((m.mood or 60)+12,0,100);return b('ÛPJFÉHï àöG÷zrJ ÅËPiqùó')end;m.mood=G((m.mood or 60)+5,0,100);return b('ĞœQGûÀz~MCÓUöFUùŞNÇü.')end},{{'ÀêjÖù'},{mood=6},{'÷z dMJ ÑwB~.'}}},
{{'Ğ§t~×ëØJ'},{'øÓZÿPÅZPiôt~×qJGõÔAe Ä*LQê.'},nil,{{'úÃA DXR~ê'},{mood=5,fame=2},{'Ğ¢iŞCNh~ QWe*OÄ.'}},{{'ÀHÈÆå'},{cash=11,stress=2},{'Ğ˜ ËZ ~]ÅğhAÉjVJ[.'}}},
{{'÷ÏhSV'},{'øöPEjCZAÎVíPhGĞ¨íÆdGĞ˜ÒLIó'},'winter',{{'ÀeQ['},{mood=10},{'şPÌÉurSFÜLJ[.'}},{{'À^UÇ[ T'},{mood=6,health=1},{'Ğ•Eíó'}}},
{{'Ğ—'},{'ĞDFEN[GøBåCCÇWÓ+FA&wÉVjMPFwsJ.'},'august',{{'ìÈUÎ'},function(m)local e=t(12);m.cash=m.cash+e;return b('Ğ£HP DH*Jw=ÓI')..a.dollars(e)..'.'end},{{'ìÈK'},{stress=-20,mood=8},{'÷ÓIOqEÔO.'}}},
}for l,I in ipairs(s)do v.add({['fc_'..l]={thing=true,t=I[1],x=I[2],o={I[4],I[5]}}})end
local function aw(m)if not m.alive then return end
if a.noEvents or v.q[1]or not p.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(D.next or 20)or a.Trip and a.Trip.away()then return end
D.next=(a.elapsed or 0)+28+t(30)D.seen=D.seen or{}for J=1,8 do
local l=t(#s);local C=s[l][3];local ak=a.current()if not D.seen[l]and(C~='winter'or(ak==12 or ak<=2)and a.heat(a.hero)<=2)and(C~='august'or ak==8)then
local e=0;D.seen[l]=true;for J in pairs(D.seen)do e=e+1 end;if e>=#s-2 then D.seen={[l]=true}end
v.push('fc_'..l,{n=C==true and d.take()or nil});return
end
end
end
local function eN()if D.y==a.year then return end
if not D.y then D.y=a.year;return end
if a.current()<3 then return end
D.y=a.year
for J,W in ipairs(aa)do if W[1]==a.year then a.log(b('Ğœ'),b(W[2],W[3]));if a.Events then a.Events.news=b(W[2],W[3])end end end
end
f.reg('facts',{reset=function()D={n=0}end,week_end=aw,day_step=eN,extra=function()return D end,setExtra=function(E)D=E or{};D.n=D.n or 0 end})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b,at=a.L,a.roll
local p,af,ai,v,aR=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local s
local function aT()return{own={},ipo={}}end
s=aT()local d={}a.Stock=d
function d.get()return s end
local d6={{'Ğ—'},{'À'},{'Ğ¢'},{'Ğ‘ Ğ›'},{'÷'},{'Ğ¤'},{'ú'},{'ø'},{'Ğ“'},{'Ğœ'},{'Ğ'},{'Ğ '}}
local dk={{''},{''},{''},{'Ñ„'},{''},{''},{''},{''}}local function dw(e)return'$'..N(e/100)..'.'..string.format('%02d',e%100)end
function d.name(k)
if k.k=='co'then return'Â«'..H(d6[k.b])..'Â»'end
if k.k=='fx'then return H(dk[(k.c-1)%#dk+1])..' Â· '..p.title(p.Countries()[k.c])end
return k.k=='bond'and b('Ğ“ÓèDUÏhsÁ')or k.k=='fund'and b('Ğ¤uPÎEåT')or b('Ğ¦Ñ„HÊéuN')
end
local function ds(k)if k.k=='co'then return p.product(p.Cities()[k.c],k.u)..', '..p.title(p.Cities()[k.c])end
return k.k=='fx'and b('ö')or k.k=='bond'and b('4%Pİ~FùUBKAÉ~M')or k.k=='fund'and b('Kt] Y TÚEs~')or b('LM[ëÃ^WV')
end
local function cN()if not s.a then
s.a={{k='bond',p=2500,v=2500,h={2500}}}local br,e={},#p.Cities()for h=1,e do local K=(at(h,901,e)+h*7)%e+1;local B=p.Cities()[K]if#s.a<11 and not br[K]and not B.ghost and B.items and B.items[1]then
br[K]=true;local L=800+at(K,902,40)*100
s.a[#s.a+1]={k='co',c=K,u=1,b=#s.a,p=w(L*(70+at(K,903,70))/100),v=L,h={}}end end
if#s.a>4 then s.a[4].x=r()+250+t(300)end
end
local function bz(l)for J,k in ipairs(s.a)do if k.k==l then return true end end end
local function ag(l,K,L)s.a[#s.a+1]={k=l,c=K,p=L,v=L,h={}}end
if a.year>=1971 and not bz('fx')then for K=1,F(6,#p.Countries())do ag('fx',K,40+at(K,905,30)*12)end end
if a.year>=1976 and not bz('fund')then ag('fund',nil,5000)end
if a.year>=2010 and not bz('coin')then ag('coin',nil,900)end
end
function d.fee()local B=p.city(a.hero)
if a.year>=1998 then return 3 elseif B and not B.ghost and B.class>=3 then return 10 elseif a.year>=1905 and B and not B.ghost then return 25 end end
local eg={{'KZ sî Y Ñ„Y'},{'=RïöWU'},{'ÄDZRVoËFÁ OËZAEy+'},{'OQZ[W@Xi'}}
local d5={{'Këà'},{'jŞJqÉáZ Ì'},{'öPLïAùS^'},{'OCá×VZAD×ğ'}}
local function fT(m)cN()local dy=t(420)==1
local S,bx=0,0
for J,k in ipairs(s.a)do
local bH=k.p
if k.k=='co'then
local B=p.Cities()[k.c];local aC=af.econState(B).id
k.v=u(60,w(k.v*(10000+({boom=k.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aC]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[k.c]and r()-a.Doom.hits()[k.c].d<7 then k.v=w(k.v*0.5);k.p=w(k.p*0.6)end
if t(60)==1 then local c6=t(2)==1;k.v=w(k.v*(c6 and 1.2 or 0.8));k.p=w(k.p*(c6 and 1.1 or 0.88));s.news={d=r(),s=d.name(k)..': '..H((c6 and eg or d5)[t(4)])}end
if k.x then k.p=w(k.p*1.008)+1
if r()>k.x then k.p,k.v,k.x,k.dead=4,60,nil,true;s.news={d=r(),s=d.name(k)..b('fs~BÉÿÃVJGĞ‘AeBAÄÌT.')}end
else k.p=k.p+w((k.v-k.p)*0.05)end
k.p=u(4,w(k.p*(970+t(59))/1000));S=S+k.p;bx=bx+1
elseif k.k=='fx'then k.v=G(w(k.v*(995+t(9))/1000),10,4000);if t(220)==1 then k.v=w(k.v*0.6);s.news={d=r(),s=d.name(k)..b('fË yÅZAî^F*Ç&ùPH.')}end;k.p=u(5,k.p+w((k.v-k.p)*0.3)+t(5)-3)
elseif k.k=='coin'then k.p=G(w(k.p*(860+t(287))/1000),20,900000)end
if dy and k.k~='bond'and k.k~='fx'then k.p=u(4,w(k.p*0.62))end
k.h[#k.h+1]=bH;if#k.h>24 then table.remove(k.h,1)end
end
for J,k in ipairs(s.a)do if k.k=='fund'and bx>0 then local ak=S/bx;if s.mean then k.p=u(50,w(k.p*G(ak/s.mean,0.5,1.5)))end end end
s.mean=bx>0 and w(S/bx)or nil
if dy then s.news={d=r(),s=b('úJëGĞœLWMöFæEDM TOè.')}end
if s.news and s.news.d==r()and next(s.own)then a.log(b('Ğ‘'),s.news.s)end
s.q=(s.q or 0)+1
if s.q>=13 then s.q=0;local aE=0
for o,i in pairs(s.own)do local k=s.a[o];if k and i.n>0 then if k.k=='bond'then aE=aE+i.n*25 elseif k.k=='co'and not k.dead and not k.x then aE=aE+i.n*k.v*0.009 elseif k.k=='fund'then aE=aE+i.n*k.p*0.007 end end end
aE=w(aE/100);if aE>0 then m.cash=m.cash+aE;a.log(b('Ğ‘'),b('ıUqäùUf')..a.dollars(aE)..'.')end
end
end
function d.buy(...)return(f.F[7055]or f.cold(7055,function()return f,ai,b,d,s,a,t,N,F end))(...)end
function d.sell(...)return(f.F[7056]or f.cold(7056,function()return f,b,d,s,a,N,u,w end))(...)end
function d.look(o)local k,m=s.a[o],a.person
if p.S(a.hero)~=k.c then a.err=b('ì~PİeC')..p.title(p.Cities()[k.c])..'.';return false end
if not aR.spend(120)then return false end
return f.tx(function()k.s=r();k.r=k.x and 0 or w(k.v*100/k.p);m.energy=u(0,m.energy-8);return true end)
end
function d.seen(k)if not k.s or r()-k.s>120 then return b('ĞùAİNC~]FBs~@ÅG÷ÑŠÕMCAKYMCi.')end
if k.r==0 then return b('ÛPS:WCeFÄÌTFB&ADIADeG÷×A=pVÏësjó')end
return k.r>=115 and b('ÛPSfAUFL+IÅVVF DXVWö[GĞùADÇ@Cs~.')or k.r<=87 and b('ÛPSfKVoBùVr i^FjWRV ^yZtGĞùALùUU.')
or b('ÛPSfyÏhs~FyÏ@GĞ¦UBÃ=.')end
function d.expose(o)local k,m=s.a[o],a.person
if not(k.x and k.s and r()-k.s<=120)then return false end
return f.tx(function()k.p,k.v,k.x,k.dead=4,60,nil,true;m.cash=m.cash+60;a.Politics.addFame(p.S(a.hero)or k.c,10);a.err=b('Ğ“   Ñ„Ñ„ . õ $60   +10.');if a.Past then a.Past.add(b('Û OyàZAs~FYeEÉf')..d.name(k)..'.')end;return true end)
end
function d.worth(q)return u(0,a.Biz.liquidationValue(q))+u(0,w((s.avg and s.avg[q.id]or q.lastProfit or 0)*45))end
function d.issue(...)return(f.F[7057]or f.cold(7057,function()return f,b,d,s,a,w end))(...)end
function d.buyback(q)local h,m=s.ipo[q.id],a.person;local K=w(d.worth(q)*h.s/100*1.1)if m.cash<K then a.err=b('ø ')..a.dollars(K)..'.';return false end
return f.tx(function()m.cash=m.cash-K;s.ipo[q.id]=nil;return true end)end
local fN=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dL)local q=a.Biz.firms[dL];local h=q and s.ipo[q.id];local C=h and a.Biz.liquidationValue(q)local ab,aE=fN(dL)if ab and h then a.person.cash=u(0,a.person.cash-w(C*h.s/100));s.ipo[q.id]=nil end
return ab,aE
end
local function fb(m,ac)s.avg=s.avg or{}for l=#a.Biz.firms,1,-1 do local q=a.Biz.firms[l]s.avg[q.id]=w((s.avg[q.id]or q.lastProfit or 0)*0.85+(q.lastProfit or 0)*0.15)local h=s.ipo[q.id]if h then
local cd=w(u(0,q.lastProfit or 0)*h.s/100);local k=F(cd,u(0,q.cash));q.cash=q.cash-k;m.cash=u(0,m.cash-(cd-k))
h.m=G(h.m+((q.lastProfit or 0)>0 and 1 or-3),0,100)if h.s>50 and h.m<15 then
local j=q.name..b('fùuLWAdWrDGõiPQZAÊ@Xö.');a.Biz.closeAndSellFirm(l);a.log(b('Ğ‘'),j);if ac then ac.stopReason=j end
elseif not a.noEvents and not v.q[1]and t(40)==1 and p.S(a.hero)then v.push('sx_meet',{f=q.id,n=q.name})end
end
end
end
local function aV(k,e)local h=s.ipo[k.f];if h then h.m=G(h.m+e,0,100)end end
v.later('sx_meet sx_tip',125,function()return b,s,v,a,t,cN,N,u,F,aV,w end)local function dx(k,E,W,C,z)local e=#k.h+1;local bm,bA=k.p,k.p
for J,h in ipairs(k.h)do bm,bA=F(bm,h),u(bA,h)end
if bA-bm<k.p*0.06 then bm,bA=bm-k.p*0.05,bA+k.p*0.05 end
local cj,c_
for l=1,e do local h=k.h[l]or k.p;local cA,cB=E+w((l-1)*C/u(1,e-1)),W+z-w((h-bm)*z/u(1,bA-bm));if cj then a.line(cj,c_,cA,cB);a.line(cj,c_+1,cA,cB+1)end;cj,c_=cA,cB end
end
local function ci(k)local i=k.h[u(1,#k.h-3)]or k.p;local e=w((k.p-i)*100/u(1,i));return(e>0 and'+'or'')..e..'%'end
local function eY(...)return(f.F[7058]or f.cold(7058,function()return b,d,s,a,p,ds,dw,dx,N,r,ci end))(...)end
local function aq(...)return(f.F[7059]or f.cold(7059,function()return b,d,s,a,ds,dw,dx,eY,cN,N,r,ci,w end))(...)end
f.reg('stock',{reset=function()s=aT()end,week_end=function(m,ac)
if not m.alive then return end
fT(m);fb(m,ac)if next(s.own)and not a.noEvents and not v.q[1]and t(30)==1 and d.fee()and p.S(a.hero)then local o=1+t(F(9,#s.a-1));if s.a[o].k=='co'and not s.a[o].dead then v.push('sx_tip',{i=o,n=d.name(s.a[o])})end end
end,extra=function()return s end,setExtra=function(E)s=aT();for l,L in pairs(E)do s[l]=L end end,deal_cards=function(aj)aj[#aj+1]={b('Ğ‘fùFsFJö'),function()s.i=nil;a.open('stock',1)end}end,
screens={stock=aq},})
end
do
local a=f.V
local F,u,G=f.math.min,f.math.max,f.math.clamp
local b,at=a.L,a.roll
local p,af,Q,bw,v=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local a2={log={}}local d={}a.Alive=d
local cw={{'ÀiÇ&ßYWPêJ'},{'ÀiÇ&RÃ^@j&Ë'},{'Ğ‘HVP&ÍÕßu'},{'ÀiÇ&*L^ÒOÊö'},
{'ıí u^'},{'ÀiÇ&ÍCûĞü'},{'Ğ“OMÏh'},{'ÀiÇ&ÒtFwÁ'}}function d.monument(e)return H(cw[(e-1)%#cw+1])end
local dl={flat={']êÊÏ@^'},bc={'-ù'},['13']={'Vhs~'},sq={''},['9']={''}}local b8={[13]={''},[19]={''},[20]={''}}
local function bY(g)local n=Q.own[g];if not n then n={};Q.own[g]=n end;return n end
local function a1(g,cP)local aW=Q.plan(g);local ar={}for o=1,aW.n do if cP(aW[o],o)then ar[#ar+1]=o end end
if#ar>0 then local o=ar[t(#ar)];return o,aW[o]end
end
local function au(g,j)table.insert(a2.log,1,{c=g,d=r(),s=j});a2.log[13]=nil
if g==p.S(a.hero)then a.log(b('Ğ“'),j)end
end
local function cH(g,o,U)local cW=U=='9'and t(#cw)or nil
bY(g)[o]={k='m',s=U,w=({['9']=6,sq=5,flat=14,bc=20})[U]or 16,ci=1,mn=cW}
return cW and d.monument(cW)or H(dl[U])end
local function dH(i)return i.t=='park'or i.t=='own'and i.o.k=='m'and not i.o.w and(i.o.s=='park'or i.o.s=='sq'or i.o.s=='9')or i.t=='obj'and i.k==9 and i.u>1 end
local function cE(i)return i.t=='free'or i.t=='ruin'or i.t=='field'or i.t=='wood'or i.t=='own'and i.o.k=='clear'end
local function d4(g)local K=p.Cities()[g].class
local ah={'flat'}if K>=2 then ah[2]='13'end
if K>=3 and a.year>=1925 then ah[#ah+1]='bc';ah[#ah+1]='bc'end
return ah[t(#ah)]end
function d.replace(g,o,U)local i=Q.plan(g)[o]if not i or not dH(i)then return end
local bH=a.lower(Q.nameOf(g,o))bw.drop(g,i);local j=cH(g,o,U)au(g,b('÷: ')..bH..b('GøBÑ^éÃCN ')..j..'.')Q.touch();af.refresh()end
local aX={}function aX.fix(g)
local o,i=a1(g,function(i)return i.t=='house'and(i.c or 5)<=6 end);if not o then return end
bY(g)[o]={k='alt',tt='house',cc=F(10,(i.c or 5)+3)}return b('÷å@^ YtuHJGĞ–Zù ÿÔWØAê=.')
end
function aX.new(g)local o=a1(g,cE);if o then return b('øòDHMf')..cH(g,o,d4(g))..'.'end end
function aX.mon(g)local o=a1(g,cE);if o then return b('Ğ‘N Yåf')..cH(g,o,t(2)==1 and'9'or'sq')..'.'end end
function aX.open(g)for l,I in pairs(bw.gone[g]or{})do local e=tonumber(l:match('^(%d+):'))if I~='x'and b8[e]then bw.gone[g][l]=nil;return b('÷VBYåf')..H(b8[e])..'.'end end
end
function aX.green(g)local o,i=a1(g,dH);if not o then return end
local U=d4(g)if g==p.S(a.hero)and not a.noEvents and not v.q[1]and not(a.jailed and a.jailed())then v.push('al_green',{c=g,i=o,k=U,m=H(dl[U]),n=Q.nameOf(g,o)});return end
d.replace(g,o,U)end
function aX.void(g)local o=a1(g,function(i)return i.t=='house'and(i.c or 5)<=7 end);if not o then return end
bY(g)[o]={k='alt',tt='ruin'}return b('Ğ•ÿÁ ~o@^ DSGõ ê=@ÓğFÆåùCT.')end
function aX.worn(g)local o,i=a1(g,function(i)return i.t=='house'and(i.c or 5)>=4 end);if not o then return end
bY(g)[o]={k='alt',tt='house',cc=u(1,(i.c or 5)-2)}end
function aX.shut(g)local o,i=a1(g,function(i)return i.t=='obj'and i.open and b8[i.k]and i.u>1 end);if not o then return end
bw.gone[g]=bw.gone[g]or{};bw.gone[g][i.k..':'..i.u]=r()
return b('ìHUf')..H(b8[i.k])..b('G÷e áJ[FEzÄó')end
function aX.lose(g)local o,i=a1(g,function(i)return i.t=='own'and i.o.k=='m'and i.o.ci and not i.o.w and(i.o.s=='9'or i.o.s=='sq')end);if not o then return end
local j=a.lower(Q.nameOf(g,o));bY(g)[o]={k='clear'}return b('Ğ yòÆTUf')..j..'.'end
local dg,c9={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function d.change(g,aO)
local B=p.Cities()[g]if not B or B.ghost then return end
local aC=af.econState(B).id
local e=0;for J,i in pairs(Q.own[g]or{})do if i.k=='alt'or i.ci then e=e+1 end end
local dG=aC=='boom'or aC=='stable'and t(3)>1 or aC=='stagnant'and t(4)==1
aO=aO or dG and dg[t(#dg)]or not dG and c9[t(#c9)]
if e>=16 and aO~='green'and aO~='lose'and aO~='open'then return end
if aO=='new'or aO=='mon'then
local bP,aW=0,Q.plan(g);for o=1,aW.n do if cE(aW[o])then bP=bP+1 end end
if bP<5 then return end
end
local j=aX[aO](g)if j then au(g,j)end
Q.touch();if aO=='shut'or aO=='open'then af.refresh()end
return j
end
function d.news()local c=a2.log[1];if c and r()-c.d<7 then return p.title(p.Cities()[c.c])..': '..c.s end end
function d.last(g)for J,c in ipairs(a2.log)do if c.c==g then return c.s end end end
local function fG(k)d.replace(k.c,k.i,k.k)end
v.later('al_green',126,function()return b,v,a,t,u,F,fG,au end)f.reg('alive',{reset=function()a2={log={}}end,week_end=function(m)
if not m.alive then return end
local g,e=p.S(a.hero),#p.Cities()if g and t(3)==1 then d.change(g)end
for J=1,2 do local K=t(e);if K~=g then d.change(K)end end
end,extra=function()return a2 end,setExtra=function(E)a2=E or{};a2.log=a2.log or{}end,})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,af,Q,aP=a.World,a.Civic,a.Town,a.Items
local function H(L)return b(L[1],L[2])end
local d={}a.Block=d
local bK={{{'Ğ–Á'},1,0.9,1,0,1},{{'Ğœ'},1.9,1.2,0.6,0.06,1},{{'Ğ '},1.6,1.1,0.85,0.12,2},{{'şÑ„, '},1.7,1.2,0.6,0.03,1},
{{'úÑ„'},1.5,0.9,1.1,0.07,2},{{'Ğœ'},1.6,1.1,0.4,0.08,1},{{'Ğ“ù'},1.2,0.8,1.1,0.1,2},{{'À'},0,1,1,0,1},}d.USE=bK
local b6=9
local function cn(P)return P==b6 and b('õ ')or H(bK[P][1])end
local cu={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aM(P)return{P,P,P}end
local dr={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local ea=5
local function cK(i)return i and i.k=='home'and 1.4 or ea end
function d.large(bl)if bl.a=='build'then return bl.key=='rent'or tostring(bl.key):sub(1,2)=='g:'end
local i=bl.a=='floor'and Q.own[bl.cid]and Q.own[bl.cid][bl.i]return i and i.k~='home'or false
end
local function fI(g)return(aP.weeklyRoomRent(p.Cities()[g])or 6)/5 end
function d.fit(g,P)return(p.Cities()[g].class or 1)>=bK[P][6]end
function d.grid(g,o)
local i=Q.own[g]and Q.own[g][o]if not i or i.w then return nil end
if not i.g then
if i.k=='rent'then i.g={aM(1),aM(1),aM(1)}elseif i.k=='home'then local z=a.Works.homeAt(g,o);local e=z and a.Home.shape and#a.Home.shape(z)or 1;i.g={};for q=1,u(1,F(5,e))do i.g[q]=aM(b6)end
else return nil end
end
return i.g,i
end
local function dQ(U)if U=='rent'then return{aM(1),aM(1),aM(1)}end
local P=cu[U:sub(3)]or 1
local ad={aM(P),aM(P==2 and 1 or P==4 and 1 or P==6 and 5 or P)}if P==5 or P==7 then ad[3]=aM(P)end
return ad
end
function d.made(i)i.g=dQ(i.k);if i.k~='rent'then i.k='block'end;i.oc,i.q,i.z,i.pr=20,10,nil,nil end
local function cq(g)return aP.homePrice(p.Cities()[g])or 400 end
function d.cost(g,ad,i)local e=0
for q,n in ipairs(ad)do for J,P in ipairs(n)do e=e+(1+(q-1)*0.12)*(dr[math.abs(P)]or 1)/3 end end
return w(cq(g)*1.1*cK(i)*e)end
function d.name(i)
if i.k~='block'then return b('Ğ—: ')..a.lower(cn(cu[i.k:sub(3)]or 1))end
local e,a4={},8
for J,n in ipairs(i.g)do for J,P in ipairs(n)do P=math.abs(P);e[P]=(e[P]or 0)+1;if P~=8 and e[P]>(e[a4]or 0)then a4=P end end end
return b('õCè&f')..a.lower(cn(a4))
end
local function bf(ad)local e={};for J,n in ipairs(ad)do for J,P in ipairs(n)do P=math.abs(P);e[P]=(e[P]or 0)+1 end end return e end
d.count=bf
function d.where(g,i)for o,h in pairs(Q.own[g]or{})do if h==i then return o end end end
local cv={[-1]={{''},0.8,12},[0]={{''},1,0},[1]={{''},1.25,-19}}
function d.level(i,P)return cv[i.pr and i.pr[P]or i.rl or 0]or cv[0]end
function d.busy(i,P)return i.z and i.z[P]or i.oc or 70 end
local function f0(g,P)local e=0
for J,h in pairs(Q.own[g]or{})do if h.g and not h.w then for J,n in ipairs(h.g)do for J,E in ipairs(n)do if math.abs(E)==P then e=e+1 end end end end end
return e
end
local d7={12,4,3,3,4,4,4}local ee={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bJ={{{'÷eWÒNO'},0.7,0,{'ıLMrêFKídRNGĞ˜]BÔNP TWEØ.'}},
{{'ú öÿ'},1.2,5,{'ş^QrFtu sîÊNÍÕRK=&FBÊWÁ.'}},{{'ı  ù'},2.2,10,{'Ğ“áhiNÜæGĞ§oM è&CAiéUN ùUFTP~ó'}},
}d.MGR=bJ
local function f2(e)local l=0;for P=2,7 do l=l+(e[P]or 0)end return l end
function d.needsMan(i)return i.k~='home'and f2(bf(i.g))>3 end
function d.manPay(g,B)return u(5,w(a.Works.wage(g)*bJ[B][2]))end
function d.fill(...)return(f.F[7060]or f.cold(7060,function()return d7,af,b,d,bJ,Q,a,p,G,bf,F,f0 end))(...)end
function d.take1(g,i,P,bb,e)if not d.fit(g,P)then return 0 end
local I,S=bK[P],0
for q,n in ipairs(i.g)do for J,E in ipairs(n)do if E==P then S=S+I[2]*(q==1 and I[3]or I[4])end end end
if S==0 then return 0 end
local o=d.where(g,i)return S*ee[P]*(1+F(8,(e[P]or 1)-1)*I[5])*fI(g)*(af.econState(p.Cities()[g]).mult or 1)*(o and Q.address(g,o)or 1)*bb*(i.k=='home'and 0.5 or 1)end
function d.keep(g,i,e)e=e or bf(i.g)local ap=0;for P=1,7 do if e[P]then ap=ap+d.take1(g,i,P,1,e)end end
return w(ap*0.2),i.mg and i.mg.y or 0
end
function d.income(g,i)local e,S=bf(i.g),0
for P=1,7 do if e[P]then S=S+d.take1(g,i,P,d.level(i,P)[2]*d.busy(i,P)/100,e)end end
local k,y=d.keep(g,i,e)return w(S-k-y)end
function d.fixCost(g,i)return u(4,w(d.cost(g,i.g,i)*0.011*(10-(i.q or 8))))end
function d.fix(g,o)local ad,i=d.grid(g,o);local e,m=d.fixCost(g,i),a.person
if(i.q or 8)>=10 then return false end
if m.cash<e then a.err=b('ø ')..a.dollars(e)..'.';return false end
return f.tx(function()m.cash=m.cash-e;i.q=10;Q.touch();return true end)
end
function d.value(g,o)local i=Q.own[g]and Q.own[g][o];if not i then return 0 end
local dO=w(Q.land(g,o))if not i.g then return u(6,w(u(i.c or 0,dO+(i.b=='bld'and cq(g)*0.3 or 0))*0.9))end
local c=af.econState(p.Cities()[g]).id
local aS=u(i.c or 0,dO+d.cost(g,i.g,i)*0.55)return w(aS*(0.55+0.04*(i.q or 8))*(0.85+0.002*(i.oc or 70))*(c=='boom'and 1.1 or c=='decline'and 0.8 or 1))end
function d.live(...)return(f.F[7061]or f.cold(7061,function()return b,cv,d,a,G,bf,N,u,F,w end))(...)end
function d.hire(g,o,B)local J,i=d.grid(g,o);if not i then return false end
return f.tx(function()i.mg=B and{t=B,n=d.man(g,o,B),y=d.manPay(g,B)}or nil;Q.touch()if B then a.log(b('ş'),d.name(i)..': '..a.lower(H(bJ[B][1]))..', '..i.mg.n..'.')end
return true
end)end
function d.man(g,o,B)return af.mayor({originId=g*23+o*5+B})end
function d.week(m,ac)local ap=0
for g,bD in pairs(Q.own)do for J,i in pairs(bD)do if i.g and not i.w then
ap=ap+d.income(g,i)for J,n in ipairs(i.g)do for l,P in ipairs(n)do if P<0 then n[l]=-P end end end
d.live(g,i,m)local k=i.add
if k and a.Works.tick(g,k,ac)then
i.g[#i.g+1]={8,8,8};i.c=(i.c or 0)+(k.c or 0);i.add=nil;Q.touch()local j=d.name(i)..b('fÑİYVF^QríDó')a.log(b('÷'),j);if ac and not ac.stopReason then ac.stopReason=j end
end
end end end
ap=w(ap-u(0,ap-250)*0.4)if ap<0 and m.cash+ap<0 then ap=-u(0,m.cash)end
m.cash=m.cash+ap
if ac and ap>0 then ac.earned=(ac.earned or 0)+ap end
end
function d.fitCost(g,P,i)return u(4,w(cq(g)*cK(i)*(0.02+0.3*u(0,dr[P]-0.5))))end
function d.set(...)return(f.F[7062]or f.cold(7062,function()return f,b,d,b6,Q,a,w end))(...)end
function d.floorCost(g,ad,i)return w(cq(g)*0.75*cK(i)*(1+#ad*0.12))end
function d.maxFloors(g)return F(5,2+(p.Cities()[g].class or 1))end
function d.addFloor(g,o)local ad,i=d.grid(g,o)
if not ad then return false end
if i.add and i.add.ct then a.err=b('Ğ­ŞCDHÇ.');return false end
if#ad>=d.maxFloors(g)then a.err=b('ÛCÌIDHÖÉOö.');return false end
a.Works.tender(a.Works.plan(g,o,'floor',nil,'me'));return true
end
local function dY(g,y)local ad={};for q=1,F(d.maxFloors(g),y=='bld'and 3 or 2)do ad[q]={-8,-8,-8}end;return ad end
function d.takeCost(g,y)return w(d.cost(g,dY(g,y))*0.4)end
function d.take(g,o)local i,m=Q.own[g][o],a.person
if i.k~='lot'or i.b~='house'and i.b~='bld'then return false end
local a5=d.takeCost(g,i.b)if m.cash<a5 then a.err=b('ø ')..a.dollars(a5)..'.';return false end
return f.tx(function()
m.cash=m.cash-a5
Q.own[g][o]={k='block',g=dY(g,i.b),c=(i.c or 0)+a5,oc=10,q=7};Q.touch();d.open(g,o);return true
end)end
function d.has(g)for J,i in pairs(Q.own[g]or{})do if i.g and i.k~='home'and not i.w then return true end end return false end
function d.open(g,o)d.at={g,o};d.f,d.k,d.all=1,1,true;a.screen='block'end
local function eH(...)return(f.F[7063]or f.cold(7063,function()return b6,a,cn end))(...)end
local function aq(...)return(f.F[7064]or f.cold(7064,function()return b,d,H,bK,a,p,eH,N,F end))(...)end
local dc={{4,{'ù '}},{40,{'KËQSP@UI'}},{30,{'y+VP@UI'}},{70,{'áP@UI'}},{3,{'Ñ„ '}},{7,{'sîVPR+Sö '}},{6,{'ù '}}}
function d.figure(P,e,fm)return H(dc[P][2])..w(dc[P][1]*e*fm/100)end
local function eU(...)return(f.F[7065]or f.cold(7065,function()return f,af,b,d,H,Q,a,p,bf,u,F,w,cn end))(...)end
local function eX(...)return(f.F[7066]or f.cold(7066,function()return b,d,bJ,H,a end))(...)end
local dj={{'home',{'ı  '}},{'rent',{'ı~Ï@^'}},{'g:shop',{'ĞœoFñ ZÁ'}},{'g:rest',{'Ğ ÃOP@BÑ'}},{'g:cafe',{'şÑ„CZAT'}},
{'g:office',{'úÑ„p]Cè&'}},{'g:work',{'ĞœDLTWßue'}},{'g:hotel',{'Ğ“ù'}}}function d.label(U)for J,I in ipairs(dj)do if I[1]==U then return a.lower(H(I[2]))end end return U end
function d.price(g,U)return d.cost(g,dQ(U))end
function d.raise(g,o)d.at={g,o};a.screen='raise'end
local function e1(...)return(f.F[7067]or f.cold(7067,function()return cu,b,dj,d,H,Q,a end))(...)end
f.reg('block',{reset=function()d.at,d.want=nil,nil end,week_end=function(m,ac)if m.alive then d.week(m,ac)end end,screens={block=aq,raise=e1,lets=eU,letsman=eX}})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b,at=a.L,a.roll
local p,af,Q,v,aR,a3,eb,az=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local d={}a.Owner=d
local function aT()return{o={},j={},v={},gone={}}end
local s=aT()function d.get()return s end
local b9={{'ÏföM ùÑ„å'},{'fÑw^ ÎE+'},{'yå:WN ö'},{'HğfM[ÒtY'}}
local ej={{'Ğ—'},{'÷Á'},{'Ğ˜'},{'Ğœ'},{'Ğ“'},{'Ğ¢'},{'÷'},{'Ğœ'}}local ed={{'õ'},{'Ğ›'},{'Ğ¢'},{'Ğ'},{'À'},{'Ğ '},{'Ğ—'},{'Ğ“Ñ„'}}
local function cZ(g,dX,ad)local z=at(g*97+dX,951+ad,960)local aU=z%5<2
local bu=af.mayor({originId=z}):match('%S+$')or''local as=H((aU and ed or ej)[z%8+1])..' '..a.Family.surname(bu,aU)return{cid=g,name=as,trust=a3.findTrust(g,as),role='',fem=aU,age=30+z%41,slot=6+dX%50,tr=z%6+1,tm=N(z/8)%4+1,craftId=9}
end
local function fc(i,o)return i.t=='obj'and i.k..':'..i.u or'h'..o end
local function fl(i)return i.t=='hall'or i.t=='obj'and(i.k>=5 and i.k<=8 or i.k==14)end
local function f7(g,o,i)if i.t=='own'then return(i.o.k=='m'or i.o.k=='clear')and not i.o.w and'm'or nil end
if i.t=='obj'then return af.private(i.k)and'p'or'm'end
if i.t=='hall'or i.t=='park'then return'm'end
if i.t=='house'or i.t=='bank'or i.t=='club'or i.t=='church'then return'p'end
if i.t=='free'then return at(g*31+o,955,2)==1 and'm'or'p'end
if Q.LAND[i.t]then return at(g*31+o,955,3)==1 and'm'or'p'end
end
function d.vacant(g)return u(0,(s.v[g]or 0)-r())end
function d.gone(as)return u(0,(s.gone[as]or 0)-r())end
function d.bury(as)s.gone[as]=r()+7 end
local dh={bank={'jÍ×T'},club={' '},church={'=DÇS'},field={'o ÚeV'},wood={' ÿ'},ruin={'=+& OJo'},free={'oŞDT'},house={' '}}
function d.mayor(g)local B=p.Cities()[g]if not B or B.ghost or a.Politics.mayorCid==g then return nil end
local c=a.Power.epoch(g);local U=g..':mayor';local j=s.o[U]or{}local h=cZ(g,4000,c)local as=af.mayor(B,true)h.name,h.fem,h.trust,h.craftId,h.slot=as,false,a3.findTrust(g,as),16,61
h.key,h.s,h.town,h.gone=U,j,true,d.vacant(g)h.role,h.place,h.trait=b('Ñİeè'),b('Ğ '),a.Power.known(g)==nil and b('LÁ ÙFÃ]')or a.Power.known(g)and b('Á')or b(' Á')
return h
end
function d.of(g,o)local i=Q.plan(g)[o];local C=i and f7(g,o,i)if not C or p.Cities()[g].ghost then return nil end
local h
if C=='m'then
h=d.mayor(g);if not h then return nil end
local U=g..':t'..o;h.deal=s.o[U]or{};h.dealKey=U
else
local U=g..':'..fc(i,o);local j=s.o[U]or{}
h=cZ(g,i.t=='obj'and i.k*40+i.u or 2000+o,j.g or 0)h.key,h.s,h.deal,h.dealKey,h.gone=U,j,j,U,u(0,(j.v or 0)-r())h.role=dh[i.t]and H(dh[i.t])or b('ù: ')..a.lower(af.placeName(i.k))h.place,h.trait=b('Ğ£ '),H(b9[h.tm]);if i.t~='obj'then h.craftId=at(g+o,952,8)end
end
h.i,h.o,h.never=o,i,fl(i)return h
end
local function bR(h)s.o[h.key]=h.s;if h.dealKey then s.o[h.dealKey]=h.deal end;return h.s end
local eA=a.Market.homes
function d.notice(...)return(f.F[7068]or f.cold(7068,function()return af,Q,eA,N,r,at end))(...)end
function a.Market.homes(g)local aA={}for J,z in pairs(d.notice(g))do if z~=true then aA[#aA+1]=z end end
table.sort(aA,function(k,y)return k.price<y.price or k.price==y.price and k.tp<y.tp end)return aA
end
function d.ad(h)return h.o and not h.never and(h.o.t=='free'or h.o.t=='own'and h.o.o.k=='clear'or d.notice(h.cid)[h.i]~=nil)or false end
function d.sells(h)return h.o~=nil and h.gone==0 and(h.deal.a~=nil or d.ad(h))end
function d.worth(...)return(f.F[7069]or f.cold(7069,function()return d,Q,a,p,u,w end))(...)end
function d.price(h)return h.deal.a or d.worth(h)end
function d.least(h)local l=d.ad(h)and 1 or h.town and 1.5 or({1.35,1.8,1.1,1.15})[h.tm]l=l*(1-(a.Odds.s(5)-5)*0.03)*(1-G(a.Odds.fame(h.cid),-60,60)/600)*(1-a3.findTrust(h.cid,h.name)/450)*(1-(h.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return u(3,w(d.worth(h)*l*(({0.55,0.3})[h.deal.f or 0]or 1)))end
local function ez(h,e)bR(h);h.deal.a=e;h.s.no=nil end
local function ck(h,bM)if h.key then bR(h).no=r()+bM end end
local function bZ(h)if(h.gone or 0)>0 then a.err=b('Ğ—ÌIKí&ÚGøVhSV*z+NôLÕ@f')..h.gone..'.';return true end
if(h.s.no or 0)>r()then a.err=b('ıñIsåGÀäCLÕ@f')..h.s.no-r()..'.';return true end
if h.never then d.line=h.o.t=='hall'and b('ûĞ Q? Ğ İCNI? øBØJ? õêJÒçCÉäèÁ[ü.')or b('ûĞ­wÉeqÉGĞ­wÓèDØFBuE&ÎEÉäèÁFæELNü.');return true end
end
function d.bid(...)return(f.F[7070]or f.cold(7070,function()return f,b,d,a,aR,ez,bR,ck,bZ end))(...)end
function d.coaxOdds(h)return a.Odds.talk(h.cid,({35,18,55,45})[h.tm]-(h.town and 5 or 0),a3.findTrust(h.cid,h.name))end
function d.coax(...)return(f.F[7071]or f.cold(7071,function()return f,b,d,a,aR,t,bR,F,r,ck,bZ end))(...)end
local function dz(h,as,cO,bM,K)a.Politics.addFame(h.cid,-3)if a.Odds.hit((a.Odds.caught(h.cid,K)))then eb.openCase(h.cid,as,cO,bM,4);return true end
end
local function dI(h,e)local j=a.Street.get();local ah=p.Cities()[h.cid].country;j.heat[ah]=G((j.heat[ah]or 0)+e,0,100)end
function d.pressOdds(h,fa)return a.Odds.scare(h.cid,22+(fa==2 and 25 or 0)+({0,-18,5,30})[h.tm]-(h.town and 12 or 0))end
function d.press(...)return(f.F[7072]or f.cold(7072,function()return f,b,d,a3,a,aR,dz,dI,bR,F,ck,bZ end))(...)end
function d.kill(...)return(f.F[7073]or f.cold(7073,function()return f,az,b,d,s,a,aR,G,dz,t,dI,u,F,r,ck,bZ end))(...)end
function d.buy(...)return(f.F[7074]or f.cold(7074,function()return f,b,d,s,Q,a end))(...)end
function d.go(g,o)d.at,d.line,d.sum={g,o},nil,nil;a.screen='owner'end
local ei={{'ûúÇIKËQS? ÷MÌG÷MÈtPü.'},{'ûĞ•AÄRdÁ*HèFwEè&GĞ•A=ÁôFwODü.'},{'ûì~MGúDe]FTü.'},{'ûÛ YßÚ? øAYßÚ? Ğ­wÿÁ DOü.'}}
local function dv(ar)for l,y in ipairs(ar)do if y then a.btn(8+(l-1)%2*236,420+N((l-1)/2)*62,228,56,y[1],y[2])end end end
local function cR(h,fU,fX)a.header(h.name,fU)a.card(8,72,116,132);a.Face.who(11,79,1.1,h,h.s and h.s.f and 2 or nil)a.bold(136,80,h.age..b(' '),330,19);a.text(136,108,h.trait,330,17)
a.text(136,134,b('ı ')..(h.r or a3.findTrust(h.cid,h.name))..b('  100'),330,17)a.wrap(d.line or fX,220,444,26,5)end
local function dN(h,aO)return function()a.confirm(b('ÀAÆDØ?'),h.name..b('GÀXùÍN pQFB]ö*zÔWÏ.'),function()d.kill(h,aO)end,b('Ğ˜'))end end
local function dK(h)local k,y=a.Odds.guess(d.worth(h),h.cid*41+h.i)return k and b('À-ÊtFÃEDM ')..a.dollars(k)..b('â€“')..a.dollars(y)..'.'or b('øDÿhùUPRC=NfJEMJ.')
end
local function dA()local h=d.at and d.of(d.at[1],d.at[2])if not h or p.S(a.hero)~=h.cid then a.screen=p.S(a.hero)and'town'or'map';return end
return h
end
local function aq(...)return(f.F[7075]or f.cold(7075,function()return ei,b,d,a3,H,Q,a,dv,dA,N,cR,dK,dN,u,F,bZ end))(...)end
local function eS(...)return(f.F[7076]or f.cold(7076,function()return b,d,Q,a,G,dA,N,cR,dK,u end))(...)end
local function eQ(...)return(f.F[7077]or f.cold(7077,function()return b,d,H,Q,a,p end))(...)end
function d.reporter(g)local B=p.Cities()[g]if not B or B.ghost or B.class<2 then return nil end
local _=s.j[g]or{g=0,r=0}if(_.v or 0)>r()then return nil end
local h=cZ(g,3000,_.g or 0);h.s,h.j,h.craftId,h.slot={},_,15,60
h.r=G(50+N(_.r/2),0,100);h.honest=h.tm==2 or h.tm==3
h.role,h.place,h.trait=b(''),b('Ğ ù'),h.honest and b('NFwM')or b('NFwsTÔ')return h
end
local ep={{'û{n}fSVFYjPLï uü'},{'ûĞ“e@LM[ëğFT {n}ü'},{'û{n}ßjMİXhFTN[F=Pü'},{'ûĞ˜LöW {n}fEFVÃAAK~ü'}}
local d8={{'ûúËBUF{n}?ü'},{'û{n}qUIÆsjü'},{'û÷tIØäVFÆYjC{n}RCYNMü'},{'ûõLB{n}RCKeJ[W*iÇ&^ü'}}
local function cC(...)return(f.F[7078]or f.cold(7078,function()return d8,b,ep,s,H,a,p,G,t,F,r end))(...)end
local function e_(...)return(f.F[7079]or f.cold(7079,function()return f,b,d,s,a3,a,p,aR,cC,dv,t,cR,dN,u,F,r end))(...)end
local function aw(m)for l,j in pairs(s.o)do if not j.g and not j.a and not j.f and not j.m and(j.no or 0)<r()then s.o[l]=nil end end
for l,I in pairs(s.gone)do if I<r()-1 then s.gone[l]=nil end end
for l,I in pairs(s.v)do if I<=r()then s.v[l]=nil;if l==p.S(a.hero)then a.log(b('ĞœÑ'),b('õ OCVhÑf')..af.mayor(p.Cities()[l])..'.')end end end
local g=p.S(a.hero);local h=g and m.alive and d.reporter(g)
if not h then return end
local _=h.j
if a3.findTrust(g,h.name)>=55 and _.r<25 then _.r=25;s.j[g]=_ end
if a.Street.get().rep>=25 and t(3)==1 then _.r=u(-100,_.r-3);s.j[g]=_ end
if _.r~=0 and(_.hush or 0)<r()and t(6)==1 then
if(_.paid or 0)>r()or _.r>=25 then cC(g,_,true)elseif _.r<=-25 then cC(g,_,false)end end
end
function d.news()if s.last and r()-s.last.d<7 then return b('Ğ“: ')..s.last.s end end
f.reg('owner',{reset=function()s=aT();d.at,d.sum,d.line=nil,nil,nil end,week_end=aw,extra=function()return s end,setExtra=function(E)s=aT();for l,L in pairs(E or{})do s[l]=L end end,
deal_cards=function(aj)local g=p.S(a.hero);local B=g and p.Cities()[g];if not B or B.ghost then return end
aj[#aj+1]={b('úÑŠU:@^FSFt'),a.go('ads')}local h=d.reporter(g);if h then aj[#aj+1]={b('Ğ–: ')..h.name,function()d.line=nil;a.screen='press_man'end}end
end,screens={owner=aq,bid=eS,ads=eQ,press_man=e_},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b,at=a.L,a.roll
local p,af,aP,Q,ay=a.World,a.Civic,a.Items,a.Town,a.Biz
local function H(L)return b(L[1],L[2])end
local b7=36
local x={pick=nil}a.Ward=x
local di={{'ù'},{''},{' '},{''}}local er={{'Ğ '},{'Ğ›'},{'Ğ“'},{'÷'},{'Ğ‘ö'},{'ı'}}
local eo={{'÷'},{'Ğ—'},{'õ'},{'ş'},{'À'},{'ú'}}local ec={{'õÁ'},{'À'},{'Ğœù'},{'÷'},{'Ğ®'},{'Ğ¯'}}
function x.count(g)return Q.districts(p.Cities()[g])end
local function bX(g,I)local e=x.count(g)if e<2 then return 0 end
local n=at(g*37,981,100)<=45 and 1 or 1+at(g*41,982,e-1)local j=at(g*43,983,e-1)local m=(n+j-1)%e+1
return I==n and 1 or I==m and-1 or 0
end
function x.name(g,I)local e=x.count(g)if e<2 then return b('ı')end
if I==1 then return b('Ğ¦')end
local n=bX(g,I)local fA=n>0 and er or n<0 and eo or ec
return H(fA[(at(g*47,984,6)+I)%6+1])end
function x.kind(I)return H(di[I]or di[4])end
function x.of(o)return N((o-1)/b7)+1 end
function x.base(g,I)local B=p.Cities()[g]local fB=B.d and B.d.poor and B.d.poor/u(1,B.d.pop or 1)or 0.3
local L=4.2+(B.class or 1)*0.6-fB*3+bX(g,I)*3+at(g*53+I,985,3)-2
return G(w(L),1,10)end
function x.shift(g,I)return bX(g,I)*3 end
local dS={}function x.info(...)return(f.F[7080]or f.cold(7080,function()return x,b7,Q,p,G,u,dS,F,w end))(...)end
function x.word(C)return C>=9 and b('UIÚQ')or C>=7 and b('')or C>=5 and b('+ÎEáQT')or C>=3 and b('')or b('ÿ')end
function x.land(g,o)local I=x.of(o);return(0.7+0.06*x.base(g,I))*(I==1 and x.count(g)>1 and 1.1 or 1)end
local function cf(q)for o,i in pairs(Q.own[q.cid]or{})do if i.f==q.id and i.k=='firm'then return o end end
end
function x.firm(q)if not q.id then return q.d or 1 end
local o=cf(q)if not o then Q.settle(q.cid);o=cf(q)end
return G(o and x.of(o)or 1,1,x.count(q.cid))
end
function x.trade(q)local I=x.firm(q);local o=q.id and cf(q)return(0.8+0.04*x.info(q.cid,I).wealth)*(o and 1+(Q.address(q.cid,o)-1)/3 or 1)end
function x.raid(...)return(f.F[7081]or f.cold(7081,function()return x,a,p end))(...)end
function x.open(g,bO,I)local ab,q
if bO==6 and a.Under then ab,q=a.Under.openBookie(g,false,ay.start(6))else ab,q=ay.openNew(g,bO,ay.start(bO))end
if not ab then return false,q end
a.Power.settle(ay.firms[#ay.firms],{d=I})return true
end
function x.moveCost(q)return u(20,w(ay.FORMATS[q.fmt][4]*0.25))end
function x.move(...)return(f.F[7082]or f.cold(7082,function()return f,x,b,Q,a,cf end))(...)end
local function bj()for e,q in ipairs(ay.firms)do if x.pick and q.id==x.pick.id then return q,e end end end
local function e2(...)return(f.F[7083]or f.cold(7083,function()return ay,x,b,a,p,bj end))(...)end
function x.choose(bO)x.pick={fmt=bO};a.screen='shady'end
function x.risk(q)x.pick={id=q.id};a.screen='shady'end
local function fq(i)if i.t=='own'then return i.o.k=='m'and 3 or(i.o.k=='lot'or i.o.k=='clear')and 99 or 1 end
if i.t=='obj'then return af.private(i.k)and 4 or 2 end
if i.t=='house'then return 5 end
if i.t=='free'or i.t=='wood'or i.t=='field'or i.t=='ruin'then return 99 end
return 2
end
function x.list(g,I)local aW,ar=Q.plan(g),{}for o=(I-1)*b7+1,F(aW.n,I*b7)do
local j=fq(aW[o])if j<99 then ar[#ar+1]={i=o,s=j,c=aW[o].c or 0,k=aW[o].k or 0}end
end
table.sort(ar,function(k,y)if k.s~=y.s then return k.s<y.s end;if k.k~=y.k then return k.k<y.k end;if k.c~=y.c then return k.c>y.c end;return k.i<y.i end)return ar
end
local function aL(...)return(f.F[7084]or f.cold(7084,function()return b,Q,a end))(...)end
local function e3(...)return(f.F[7085]or f.cold(7085,function()return x,b,Q,a,p,aL end))(...)end
function x.show(g,I)Q.cid=g;a.open('wards',I or 1)end
f.reg('ward',{reset=function()x.pick,dS=nil,{}end,screens={wards=e3,shady=e2}})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b,at=a.L,a.roll
local p,ai,v,aR=a.World,a.Hero,a.Scene,a.Week
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local aB={{{'şÑ„'},160,26,1,0,{{'À  '},{'ú  '},{'şÑ„CAHÏ'},{'Ğ  '}},9},{{'À'},90,15,1,0,{{'şeT DzT'},{'Ğ—'},{'Ğ‘MÁqVá'},{'ÀEToC J'}},2},
{{'Ğ“ù'},700,92,2,0,{{'ıÁ  '},{'÷tÏC^Q'},{'ø^LBP^'},{'ıß^×HØÏ'}},9},{{'ş'},900,120,2,1908,{{'ş'},{'ıOBEÕi'},{'À '},{'÷îí@N'}},23},
{{'÷ '},520,70,2,0,{{'Ğ“eğCVá'},{'Ğ ^×W*HXUt'},{'Ğ¦UqyÑŠU'},{'Ğ¤'}},15},{{'À'},600,80,1,0,{{'ĞœSIALÕ'},{'ĞœXêEEÔO'},{'Ğ›Ìqğ'},{'ÀBAKğ'}},19},
{{'Ğ¤'},350,48,1,0,{{'şÑ„  '},{'ĞœXêEA'},{'Ğ¯  Á'},{'Ğ¦'}},8},{{'Ğ '},1100,142,3,0,{{'Ğœ ö'},{'÷ '},{'ĞœíA×ù'},{'ú+@@SV ö'}},20},
{{'À'},140,23,1,0,{{'Ğ§Á '},{'Ğ‘  ö'},{'Ğ¢jësî'},{'ÀHWé^'}},20},{{'şÑ„'},240,37,2,0,{{'şğhADH'},{'÷éXê^qN'},{'şÑ„  '},{'Ğ“jhêX'}},20},
{{'Ğœ'},320,45,1,0,{{'Ğ¥FæFğ'},{'ú  '},{'õÁ  '},{'À~AAàá'}},9},{{'Ğ‘-ù'},1900,225,3,1925,{{'ĞØQqYz'},{'÷OVCyÿÃÊ'},{'Ğ˜ULqLÁ&ğ'},{'ĞœSğCÑ„FE^Q'}},11},
{{'Ğ‘'},220,33,1,0,{{'ÀEAOğ'},{'Ğ“uIEÇ&ùi'},{'Ğ‘'},{'Ğ¤ÔX*EO'}},9},}local s={l={}}local d={}a.Serv=d
d.KIND=aB
function d.list()return s.l end
function d.has(g,l)for J,z in ipairs(s.l)do if z.c==g and z.k==l then return true end end end
local function b0(z,i)return(at(z.c*13+z.k*7,861+a.year*12+a.current(),4)+i*(z.c%2==0 and 1 or 3))%4 end
local function dV(z)local e=0;for J,E in ipairs(s.l)do if E~=z and E.k==z.k and E.c~=z.c then e=e+1 end end;return e end
function d.cost(z)return w(aB[z.k][2]*0.6*z.v)end
function d.week(...)return(f.F[7086]or f.cold(7086,function()return ai,aB,a,p,t,F,dV,w,b0 end))(...)end
function d.open(...)return(f.F[7087]or f.cold(7087,function()return f,aB,b,s,H,a,p end))(...)end
function d.stand(...)return(f.F[7088]or f.cold(7088,function()return f,aB,b,H,a,p,aR,F,r,b0 end))(...)end
local function cJ()return s.l[s.who or 1]end
local function fJ(e)local z=cJ();if z then z.r=G(z.r+e,5,100)end end
v.ext.hrep=function(J,L)fJ(L);return b('ıyHC s+U ')..(L>0 and'+'or'')..L..'.'end
v.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return v end)local b4={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aw(m,ac)if not m.alive then return end
local S=0
for l=#s.l,1,-1 do local z=s.l[l]local k,y=d.week(z);z.last=k-y;S=S+k-y
z.same=(z.was==z.o)and F(5,(z.same or 0)+0.5)or 0;z.was=z.o
local cP=b0(z,z.o)z.r=G(z.r+({-2,0,1,2})[cP+1],5,(p.S(a.hero)==z.c or z.m)and 100 or u(45,z.r-2))if z.m and z.r<80 and t(3)==1 then local a4=1;for i=2,4 do if b0(z,i)>b0(z,a4)then a4=i end end;if t(3)>1 then z.o=a4 end end
end
if S>250 then S=S-w((S-250)*0.35)end
s.sum=S
if S>=0 then m.cash=m.cash+S;if ac and S>0 then ac.earned=(ac.earned or 0)+S end
else
local ax=-S
if m.cash>=ax then m.cash=m.cash-ax
else m.cash=0;local C=1;for l,z in ipairs(s.l)do if(z.last or 0)<(s.l[C].last or 0)then C=l end end
local z=table.remove(s.l,C);local j=H(aB[z.k][1])..', '..p.title(p.Cities()[z.c])..b(':Rt*QMFs+UCsåÓ.');a.log(b('÷Á '),j);if ac then ac.stopReason=j end end
end
if a.noEvents or v.q[1]or r()<(s.next or 0)then return end
for l,z in ipairs(s.l)do if z.c==p.S(a.hero)and t(4)==1 then s.who=l;s.next=r()+28;v.push(b4[t(#b4)],{c=z.c});return end end
end
local function eT(...)return(f.F[7089]or f.cold(7089,function()return aB,b,d,s,H,a,p end))(...)end
local function aq(...)return(f.F[7090]or f.cold(7090,function()return f,aB,b,d,s,H,a,p,eT,dV,w end))(...)end
f.reg('serv',{reset=function()s={l={}}end,week_end=aw,extra=function()return s end,setExtra=function(E)s=E or{};s.l=s.l or{}end,deal_cards=function(aj)aj[#aj+1]={#s.l>0 and b('ì+Uf')..#s.l..b('ãR+S ')..a.dollars(s.sum or 0)or b('úåIÃOFoFTöFğ]'),function()s.i,s.far=nil,nil;a.open('serv',#s.l>0 and 1 or 2)end}end,
screens={serv=aq},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,aZ,Y,ai,af,az=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local D={next=120};a.Foe=D
local cx={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function s()return D.e or cx end
local en={law={{''},{'+VQS'},{'=J&rÙù'},{''}},
trade={{''},{' '},{'oÒÁéoV'},{'ù Ñ„'}},power={{'pIŞO'},{'=J& YSBŞO'},{'iÃMSIÑO'},{'ÔQP DXù'}},
street={{''},{''},{' '},{']]hoİeè'}},}local ek={{'Ğ'},{'õ'},{'Ğ“'},{'Ğ—'},{'Ğœ'},{'Ğ '},{'÷Á'},{'Ğ­'}}
local ew={{'Ğ'},{'õ'},{'Ğ—'},{'Ğ˜'},{'Ğœ'},{'Ğ '},{'÷'},{'Ğ­'}}local function cm(bu,aU)if aU==nil then aU=t(3)==1 end
bu=bu or af.mayor({originId=400+t(900)}):match('%S+$')or'ĞÑ€Ğ»Ğ¾Ğ²'
return H((aU and ew or ek)[t(8)])..' '..(aU and a.Family and a.Family.surname(bu,true)or bu),aU
end
D.somebody=cm
function D.title(c)c=c or s();return H(en[c.p][c.r])end
function D.age(c)return a.year-(c or s()).by end
function D.alive()return D.e and not D.e.st end
local function eE(j)return(j:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function aJ(j)local c=D.e;if not c then return end;c.hist[#c.hist+1]={a.year,j};if#c.hist>6 then table.remove(c.hist,1)end end
local function a_(e)local c=s();c.h=G(c.h+e,0,100);return e<0 and b('õOBáÊN.')or b('õ .')end
v.ext.hate=function(J,L)return a_(L)end
local function ax(m,e)if m.cash<e then a.err=b('øCQN@UÎ:RÜ')..a.dollars(e);return true end end
local function cF(m,aF,bn)return u(bn,F(w(m.cash*aF),50000))end
local function aD(o,aS)return t(100)<=G(aS+((a.person.stats or{})[o]or 5)*6,8,92)end
local function bj()for J,q in ipairs(a.Biz and a.Biz.firms or{})do if not q.illegal and not q.conserved then return q end end end
local function bN(e)local K=p.S(a.hero);if K then Y.addFame(K,e)end end
local ev={post={'õi@áJÓIÃFYeE{u|=} {J|J}İ~i.'},till={'ÛPSFT {u|=}ÍLÁ@UAôhTFAÉäXJ.'},
share={'ÛrVòXö YŞOU]GĞ­w{u|=} {sKZ|sKZ}.'},cards={'Û sòBTÏ DX^PÁFw {Î|Á}Í.'},
truth={'õAKTs& YOZA{Î|Á} BÁË.'},lie={'ÛWXòWFABLIOB&wÉYNZ.'},shop={'õCSEOjZE{Î|Á} àË.'},
love={'ÛPÃCÒtôSV^FYeE{u|=} {öZ|öZ}.'},blood={'õOBáJdIE=+D.'},bust={'Û dZA{Î|Á}FÚByÿCSEäjS.'},
}local function cV(k,m,z,a6,bu,bX)local K=p.S(a.hero)or a.person.home
D.e={n=k.n,f=k.f and true or false,by=a.year-G(ai.age(a.person)-4+t(9),17,60),p=m,r=bX or 1,h=z,why=a6,b=r(),d=0,c=K,hist={}}D.next=r()+150+t(120)a.Past.add(b('øMPOf')..k.n..'.',true)
return b('Ğ£PdrZ[POGú ODÁPÃCPifûıSüFûõOü.')end
D.make=cV
local function e7(k)local K=az.addContact(k.n,b('DHC=^DØ'),p.S(a.hero)or 1,35);D.next=r()+300+t(200);return K.name..b('ÒLIP =^.')end
v.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return D,b,v,a,cF,t,bN,bj,e7,cV,u,F,r,cm,aD end)local function fg(m,e)e=F(u(0,m.cash),e);m.cash=m.cash-e;return b('ÀYLÜ')..a.dollars(e)..'.'end
v.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return D,ai,b,T,aZ,Y,s,v,a,p,cF,G,t,bN,bj,N,a_,fg,u,F,ax,r,w,aD end)function D.burn()local q=bj();if q then q.cond=u(1,q.cond-3);return end
local z=a.Items.ownedHome[p.S(a.hero)or 0];if z then z.cond=u(1,(z.cond or 8)-3)end
end
function D.gone(fS)local c=D.e;if not c then return end;c.st=fS;c.end_=r();D.next=r()+1500+t(1200)end
function D.peace(m,cS)local c=D.e;if not c then return b('Ğœ.')end
c.h=0;D.gone(cS and'kin'or'peace');D.ally=r()+200
az.addContact(c.n,cS and b('')or D.title(c),p.S(a.hero)or c.c,50)m.stress=u(0,(m.stress or 0)-20)a.Past.add((cS and b('õO DJ HÁf')or b('À^ZpIKCXPOf'))..c.n..'.',true)
return b('õOBuZdGĞ¢LIPd ÃIX&qyÌ+&.')end
local function ae(l,k)local c=s();k=k or{};k.n,k.f,k.c=k.n or c.n,k.f==nil and c.f or k.f,p.S(a.hero);return v.push(l,k)end
local function cX(aF,bn)local e=cF(a.person,aF,bn);return{m=a.dollars(e),v=e}end
function D.meet()local Z={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then Z[#Z+1]='fo_post';Z[#Z+1]='fo_post'end
if bj()then Z[#Z+1]='fo_shop';Z[#Z+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then Z[#Z+1]='fo_love'end
local e,q=cm()if v.push(Z[t(#Z)],{n=e,f=q,c=p.S(a.hero)})then D.next=r()+260+t(200)end
end
function D.options()
local c,m,Z=s(),a.person,{'fo_rumor'}local function ag(l,e)if l~=c.last then for J=1,e or 1 do Z[#Z+1]=l end end end
local _,q,bB=a.Jobs.current,bj(),a.Items.ownedHome[p.S(a.hero)or 0]if Y.mayorCid>0 then ag('fo_audit',3)end
if _ and Y.mayorCid==0 then ag('fo_boss')end
if c.p=='law'then ag('fo_fine',2);if c.r>=2 then ag('fo_search',3)end
elseif c.p=='trade'then if q then if a.Biz.retail(q)then ag('fo_price',3)end;ag('fo_master',2)elseif _ and c.r>=3 then ag('fo_owner',3)end
elseif c.p=='power'then if q or bB then ag('fo_permit',3)end
else ag('fo_night',3);if(q or bB)and c.h>=55 then ag('fo_burn',2)end end
return Z
end
function D.act()local c,m=D.e,a.person
D.next=r()+280+t(220)-c.h
local cg;for o,l in ipairs(a.Family and a.Family.kids or{})do if not c.kin and a.Family.kidAge(l)>=19 and not l.away then cg=o end end
if cg and t(3)==1 then c.kin=1;return ae('fo_kin',{m=a.Family.kids[cg].n,k=cg})end
if c.h<=18 then return ae('fo_peace')end
if c.r==4 and c.h>=60 and r()-c.b>=4000 and not c.fin then c.fin=1;c.used={};return ae('fo_end')end
if c.weak then c.weak=nil;return ae('fo_down',cX(0.08,12))end
local Z,co={},c.used or{};c.used=co
for J,l in ipairs(D.options())do if(co[l]or 0)<3 then Z[#Z+1]=l end end
if not Z[1]then c.used={};D.next=r()+700+t(400);return ae(c.h>=50 and'fo_end'or'fo_peace')end
local l=Z[t(#Z)]co[l]=(co[l]or 0)+1;c.last=l;aJ(H(v.defs[l].t))
local E=(l=='fo_fine'or l=='fo_permit')and cX(0.03,8)or l=='fo_master'and cX(0.05,20)or nil
return ae(l,E)end
local function aw(m)local g=p.S(a.hero)if not m.alive or a.noEvents or not g or v.q[1]or(T.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local c=D.e
if D.heir and r()>=D.heir[3]and not D.alive()then
local z=D.heir;D.heir=nil;local e,q=cm(z[1]:match('%S+$'),false)cV({n=e,f=q},z[2],45,'blood',nil,2);D.e.by=a.year-26
ae('fo_news',{m=D.title()});return
end
if not c or c.st then
if c and(c.st=='peace'or c.st=='kin')and r()>=(D.ally or 0)and t(4)==1 then D.ally=r()+700+t(500);ae('fo_ally');return end
if r()>=D.next and ai.age(m)>=18 and ai.age(m)<68 then D.meet()end
return
end
if(c.away or 0)>r()or(c.quiet or 0)>r()then return end
local K=a.Mayor and a.Mayor.camp
if K and K.cid==g and c.p=='power'and c.voted~=K.day then c.voted=K.day;ae('fo_vote');return end
if c.news then c.news=nil;if ae('fo_news',{m=D.title()})then return end end
if r()>=D.next and p.C(a.hero)==(p.Cities()[c.c]or{}).country then D.act()end
end
local function c7()local c=D.e
if not c or c.st=='dead'or c.st=='shot'then return end
local k=D.age(c)if k>58 and t(100)<=(k-57)*1.3 then local e4=not c.st;D.gone('dead');a.Past.add(b('Ğ£L DåPOf')..c.n..'.',true);if e4 then ae('fo_dead',{m=D.title(c)})end;return end
if c.st or(c.away or 0)>r()then return end
if c.r<4 and t(100)<=30 then c.r=c.r+1;if c.r>(c.top or 1)then c.top=c.r;c.news=1 end;a.log(b('õ'),c.n..b(':  ')..D.title(c)..'.');aJ(b('øV@X]Df')..D.title(c))
elseif t(100)<=12 then c.weak=1;c.r=u(1,c.r-1)end
c.h=u(0,c.h-1)end
local bU=T.mercy
function T.mercy(M)local e,a6=bU(M);local c=D.e
if c and c.p=='law'and c.r>=3 and c.st~='dead'and c.st~='shot'and(p.Cities()[c.c]or{}).country==M.country then e=c.st and e+12 or(c.away or 0)<=r()and w(e*0.6)or e end
return e,a6
end
local function a5()return u(12,w(a.person.cash*0.02))*s().r end
D.DO={{{'ÀÈÆOVj'},function(c)return G(38+a.person.stats[5]*5-N(c.h/2),5,90)end,nil,function(m,c,ab)return ab and b('Ğ“VjZAEsåGøAORCzïÙ.')..' '..a_(-16)or b('ÀLÄC[IoÔ Ee.')..' '..a_(5)end},
{{'÷yOI^äQ'},function()return G(40+a.person.stats[4]*5,20,92)end,a5,function(m,c,ab)local e=ab and 18+t(14)or 4;c.d=F(100,c.d+e);return(ab and b('øÁ[ôSVW*iÇöqÁ]h&.')or b('ú .'))..b(' ş +')..e..'.'end},
{{'úÈ^äQPİN'},function()return 100 end,nil,function(m,c)c.d=c.d-40;c.r=u(1,c.r-1);bN(4);return b('õÌIeôMJPGõOrL@X]D.')..' '..a_(14)end,40},
{{'ÀîÈ^äQqKVÈo'},function(c)return G(50+c.d/3,20,90)end,nil,function(m,c,ab)if ab then c.quiet=r()+730;return b('ıB~BdRCHÔ.')end;c.d=c.d-20;return b('ÀËPò Å.')..' '..a_(10)end,40},
{{'ÀL+ÈË*HËHÅ'},function(c)return G(30+N(c.d/2),20,85)end,nil,function(m,c,ab)c.d=0;if ab then c.away=r()+1095;c.r=u(1,c.r-2);a.Past.add(b('õO ÓÁëA~f')..c.n..'.',true);return b('Ğ¢A~BöGÛN ó')..' '..a_(20)end;return b('ÀíKLdI@ DXi.')..' '..a_(15)end,80},
{{'ø×ÇIÙ×V'},function(c)return G((aZ.sneak(52))-c.r*4,10,85)end,a5,function(m,c,ab)if ab then c.r=u(1,c.r-1);return b('õMoFqÔùGĞ§oÖÔ@X.')..' '..a_(20)end;T.openCase(p.S(a.hero)or 1,b('Ğ£HqÄÚQSDØ'),80,60,7);return b('Ğ¥ÙÏRòÊ Ñ„iZö OFt WäZGĞ‘NW.')..' '..a_(12)end},
}function D.ready()return D.alive()and r()-(s().did or-99)>=28 end
function D.doit(...)return(f.F[7091]or f.cold(7091,function()return f,D,b,H,a,p,t,ax,aJ,r end))(...)end
local function aV(c)return c.st=='dead'and b(' ')or c.st=='shot'and b('áJ[ëá')or c.st=='kin'and b(' ')or c.st and b(' ')
or(c.away or 0)>r()and b(' ö')or(c.quiet or 0)>r()and b('')or c.h>=75 and b('')or c.h>=45 and b('ÉäDZ')or c.h>=20 and b('')or b('KAá')end
local function aq(...)return(f.F[7092]or f.cold(7092,function()return D,b,v,H,a,ev,eE,N,u,aV,r,w end))(...)end
f.reg('foe',{reset=function()D.e,D.next,D.heir,D.ally,D.say=nil,90+t(160),nil,nil,nil end,week_end=aw,year_end=c7,extra=function()return{e=D.e,n=D.next,h=D.heir,a=D.ally}end,
setExtra=function(E)D.e,D.next,D.heir,D.ally,D.say=E.e,E.n or r()+120,E.h,E.a,nil;if D.e then D.e.hist=D.e.hist or{}end end,deal_cards=function(aj)local c=D.e;if c then aj[#aj+1]={b('õ: ')..c.n..' Â· '..aV(c),function()D.say=nil;a.screen='foe'end}end end,
screens={foe=aq},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,Y,ai,az=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function r()return a.elapsed or 0 end
local V={due={},next=150,sown={},n=0};a.Echo=V
local function aD(o,aS)return t(100)<=G(aS+((a.person.stats or{})[o]or 5)*6,8,92)end
local function ax(m,e)if m.cash<e then a.err=b('øCQN@UÎ:RÜ')..a.dollars(e);return true end end
local function aF(m,bb,bn)return u(bn,F(w(m.cash*bb),60000))end
local function e9(m,e)m.cash=m.cash+e;return a.dollars(e)end
local function bN(e)local K=p.S(a.hero);if K then Y.addFame(K,e)end end
local function fF(l)local _=a.Jobs.current;if not _ then return''end
_.basePay=u(4,w((_.basePay or _.weeklyPay)*l));_.weeklyPay=u(4,a.Jobs.effectivePay(a.person,_.basePay,_.craftId or 3))return b('Ğ–JV×CLI')..a.dollars(_.weeklyPay)..b('PR+Sö.')end
local function ft(k,bq,bh,c5)az.addContact(k.n,b(bq,bh),p.S(a.hero)or 1,c5 or 40);return k.n..b('ÒLIP =^.')end
local function eF(bq,bh,cO,bM,cd)T.openCase(p.S(a.hero)or 1,b(bq,bh),cO,bM,cd or 14);return b('Ğ‘ .')end
local c8={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}V.BACK=c8
function V.remember(U,as,q)local y=c8[U]if not y or#V.due>=24 then return false end
for J,c in ipairs(V.due)do if c.k==y[1]then return false end end
if V.sown[y[1]]then return false end
if y[4]~=nil then q=y[4]end
if not as or q==nil or y[4]~=nil then as,q=a.Foe.somebody(nil,q)end
local W=y[2]+t(y[3]-y[2]+1)-1
V.due[#V.due+1]={k=y[1],d=r()+W*365+t(300),y=a.year,n=as,f=q and true or false,j=y.job and 1 or nil}return true
end
local eI=v.choose
function v.choose(o)local c=v.q[1]local ab=eI(o)if ab and c then
c.i=o;V.remember(c.k..o,type(c.a.n)=='string'and c.a.n~=''and c.a.f~=nil and c.a.n or nil,c.a.f)
if a.Habit then a.Habit.scene(c,o)end
end
return ab
end
v.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return V,ai,b,T,v,a,eF,t,bN,e9,u,F,ax,ft,fF,w,aF,aD end)local es={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function aw(m)local g=p.S(a.hero)if not m.alive or a.noEvents or not g or v.q[1]or(T.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local K=a.Mayor and a.Mayor.camp
if K and V.voted~=K.day then
V.voted=K.day
local s=a.Street and a.Street.get and a.Street.get()local Z={}if(a.Mayor.took or 0)>0 then Z[#Z+1]='ec_ledger'end
if s and(s.rep or 0)>=6 or m.traits and m.traits.record then Z[#Z+1]='ec_theft'end
if Z[1]then local e,q=a.Foe.somebody();if v.push(Z[t(#Z)],{n=e,f=q,c=g})then return end end
end
for o,c in ipairs(V.due)do
if r()>=c.d then
if c.j and not a.Jobs.current then c.d=r()+180;c.w=(c.w or 0)+1;if c.w>12 then table.remove(V.due,o)end;return end
V.f=c.f
if v.push(c.k,{n=c.n,f=c.f,c=g,m=tostring(c.y)})then
table.remove(V.due,o);V.sown[c.k]=1;V.n=V.n+1
a.Past.add(v.say(v.defs[c.k].t,{})..b(':PLï[ ')..c.y..b(' .'),true)end
return
end
end
if V.doc and r()>=(V.docDay or 0)then
V.docDay=r()+365
if m.health<85 or(m.illness or 0)>0 then m.illness=0;ai.heal(m,20);a.log(b('Ğ—'),V.doc..b('PJPdWiFÓYSqÄZGĞ‘ÌQ].'))end
end
if r()>=V.next then
V.next=r()+260+t(300)local a7,Z=ai.age(m),{}for J,j in ipairs(es)do if not V.sown[j[1]]and a7>=j[2]and a7<=j[3]then Z[#Z+1]=j[1]end end
local l=Z[1]and Z[t(#Z)]if l then local e,q=a.Foe.somebody();if v.push(l,{n=e,f=q,c=g})then V.sown[l]=1 end end
end
end
f.reg('echo',{reset=function()V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted={},80+t(200),{},0,nil,nil,nil end,week_end=aw,extra=function()return{d=V.due,n=V.next,s=V.sown,k=V.n,o=V.doc,p=V.docDay,v=V.voted}end,setExtra=function(E)V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted=E.d or{},E.n or r()+100,E.s or{},E.k or 0,E.o,E.p,E.v end,
})
end
do
local a=f.V
local F,u,w,G=f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,v,ai,bd=a.World,a.Scene,a.Hero,a.Jobs
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local O={on={},seen={},no={},lines={}};a.Habit=O
local eu=3
local be={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for l=2,13 do be['fc_'..l]=2 end
for J,l in ipairs(v.names())do if l:match('^q_')or l:match('^d_')then be[l]=be[l]or 2 end end
O.ROUTINE=be
local ex={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function U(c)return c.k=='trip_offer'and'trip_offer:'..c.a.k or c.k=='trip_end'and'trip_end:'..(c.a.g or 1)or c.k end
local function au(j)O.lines[#O.lines+1]={r(),j};if#O.lines>8 then table.remove(O.lines,1)end end
local function by(j)return(j:gsub(' Â· .*$',''))end
function O.did(l,o,av,cT,fY)if O.off or O.no[l]or O.on[l]then return false end
local j=O.seen[l]if j and j[1]==o then j[2]=j[2]+1 else j={o,1};O.seen[l]=j end
if j[2]<(fY or eu)then return false end
O.on[l]={o,av,by(cT)};O.seen[l]=nil;a.dirty=true
return true
end
local dm={'ıJCÑwN[WiF~]hDHP MÚC+SGúUMfûıSüFûÀzÄğü.'}local function d2(c,o)return be[c.k]and not(c.k=='hand_call'and o==1)and not(c.k:match('^care_')and o==#v.options(c))end
function O.scene(c,o)if O.busy or not d2(c,o)then return end
local i=v.options(c)[o]if O.did(U(c),o,v.say(v.defs[c.k].t,c.a),i and v.say(i[1],c.a)or'',be[c.k])then c.r=c.r..'\n'..H(dm)end
end
function O.button(c,W)if O.off or not c.i or not d2(c,c.i)or O.on[U(c)]then return end
local l,j=U(c),v.options(c)[c.i]if not j then return end
a.btn(8,F(W,640),464,54,b('õ+IÈ FÕPä'),function()f.tx(function()O.no[l]=nil;O.on[l]={c.i,v.say(v.defs[c.k].t,c.a),by(v.say(j[1],c.a))};O.seen[l]=nil;c.r=c.r..'\n'..H(dm);return true end)
end)end
function O.trip(...)return(f.F[7093]or f.cold(7093,function()return ai,bd,b,a,p,G,t,u,w end))(...)end
local ae=v.push
local function fO(...)return(f.F[7094]or f.cold(7094,function()return O,v,a,au end))(...)end
function v.push(l,k)local z=not O.off and be[l]and O.on[U({k=l,a=k or{}})]if not z or O.busy then return ae(l,k)end
local e=#v.q
if not ae(l,k)then return false end
local c=v.q[e+1]if not c then return true end
if l=='trip_offer'and z[1]<=2 then local j=O.trip(c.a,z[1]==2);if j then table.remove(v.q,e+1);au(j);a.log(b('ş^×HT'),j)end
else table.remove(v.q,e+1);if not fO(c,z)then table.insert(v.q,e+1,c)end end
return true
end
local fQ=bd.workShift
function bd.workShift(fW)local k,y=fQ(fW)local al=bd.pendingEvent
if al then
al.key='shift:'..(bd.lastEventIdx or 0)local z=not O.off and O.on[al.key];local i=z and al.opts[z[1]]if i then
local cM=a.err
if i[2]then i[2]()end
bd.pendingEvent=nil;a.err=cM;au(al.title..': '..a.lower(z[3]))end
end
return k,y
end
local fK=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bk)local al=bd.pendingEvent
if al and al.key then for o,i in ipairs(al.opts)do if i[2]==bk and bk then
if O.did(al.key,o,al.title,i[1]:gsub(' %(.*$',''))then au(al.title..b(':@JCN[Wi'))end
end end end
return fK(bk)end
local fR=a.Events.spawn
function a.Events.spawn(aG,g)local al=fR(aG,g)local z=not O.off and O.on['world:'..aG]
if z and a.Events.pending==al and al then
local l=a.Events.KINDS[aG];local i=l.o[z[1]];local cM=a.err
if i and i[2]and i[2](a.person,{cid=al.cid or al.seen or p.S(a.hero)or 1,left=al.left})==false then i=l.o[#l.o];if i[2]then i=nil end;z={0,'',i and H(i[1])or''}elseif i then i={i[1]}end
if i and(not i[2]or i[2](a.person,{cid=al.cid or al.seen or p.S(a.hero)or 1,left=al.left})~=false)then a.Events.pending=nil;au(H(l.t)..': '..a.lower(z[3]))end
a.err=cM
end
return al
end
function O.world(aG,o)if not ex[aG]then return end
local l=a.Events.KINDS[aG]
if O.did('world:'..aG,o,H(l.t),(H(l.o[o][1]):gsub(' %(.*$','')))then au(H(l.t)..b(':@JCN[Wi'))end
end
function O.friend(d0,o,cT)local j=b('À ')..': '..H(a.Social.ASKS[d0])
if O.did('friend:'..d0,o,j,(cT:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then au(j..b(':@JCN[Wi'))end
end
function O.settleFriend()local n=a.Social.pendingReq;local z=not O.off and n and O.on['friend:'..n.tpl]
if not z then return false end
local as=n.name
if not a.Social.settle(z[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
au(as..', '..H(a.Social.ASKS[n.tpl])..': '..a.lower(z[3]));return true
end
function O.line()local j={}for J,E in ipairs(O.lines)do if r()-E[1]<=8 then j[#j+1]=E[2]end end
O.lines={}return j[1]and b('ş . ')..table.concat(j,'; ')..'.'or nil
end
local function ar()local aA={};for l,z in pairs(O.on)do aA[#aA+1]={l,z}end;table.sort(aA,function(k,y)return k[1]<y[1]end);return aA end
local function aq(...)return(f.F[7095]or f.cold(7095,function()return f,O,b,a,ar end))(...)end
f.reg('habit',{reset=function()O.on,O.seen,O.no,O.lines,O.busy,O.off={},{},{},{},nil,nil end,extra=function()return{o=O.on,s=O.seen,n=O.no,x=O.off and 1 or nil}end,setExtra=function(E)O.on,O.seen,O.no,O.lines=E.o or{},E.s or{},E.n or{},{};O.off=E.x==1 or nil end,
deal_cards=function(aj)local e=#ar();if e>0 or O.off then aj[#aj+1]={O.off and b('ÀzÄAÄöU')or b('ÀzÄğfN[WiEÂ· ')..e,a.go('habits')}end end,screens={habits=aq},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,Y,ai,az=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local x={past={}};a.Dream=x
local function s()return x.s end
function x.on()local j=x.s;return j and not j.st and j or nil end
local function a4(m)local y=0;for J,L in pairs(m.crafts or{})do y=u(y,L)end;return y end
local function fu()local e=0;for J,K in ipairs(az.contacts)do if(K.trust or 0)>=35 then e=e+1 end end;return e end
function x.towns()local e=0;for J,B in ipairs(p.Cities())do if not B.ghost then e=e+1 end end;return e end
local d9={fund=function(j,e)return b('úçUEÆ'),j.fund,e,true end,fame=function(j,e)return b('Ğ˜Ã]DIİG')..p.title(p.Cities()[j.home]),u(0,Y.getFame(j.home)),e end,
pals=function(J,e)return b('Ğ—=^W@VLt Y 35'),fu(),e end,craft=function(J,e)return b('Ğ› '),a4(a.person),e end,fight=function(J,e)return b('ø '),ai.craftLevel(a.person,24),e end,
wins=function(J,e)return b('Ày+ëo'),a.Ring.get().w,e end,seen=function(J,e)return b('ÀÓSUhKJ'),#az.visitedCityIds(),F(e,u(2,N(x.towns()*e/18)))end,here=function(j)return b('Ğ‘IİeC')..p.title(p.Cities()[j.c]),p.S(a.hero)==j.c and 1 or 0,1 end,
home=function(j)return b('Ğ‘IİeC')..p.title(p.Cities()[j.home]),p.S(a.hero)==j.home and 1 or 0,1 end,fit=function(J,e)return b('Ğ—'),w(a.person.health),e end,days=function(j,e)return b('À '),F(e,r()-j.since),e end,
}local b2={{id='th',t={'÷ '},x={'ıÃAÃFOÏhs=ÌqeFYj*LÃJWËQGøÏ@UFöAA.'},cost=2500,
w={'Ğ NHÈÒÅK'},b={{'÷OIEÆÿ'},5},ch={{{'÷OW s=Ì^'},{'Ğ¢ÅBNÅNPWOG{n} ONßeFqK~.'},{{'pals',3},{'fund',80}}},
{{'Ğ '},{'Ğ£OBOÊNFstİeÒQFÌAÃI×Gø]FyPd J.'},{{'fame',25},{'fund',220}}},{{'÷'},{'Ğ¤iU JMGĞ¢LITèR+S ÃßqU.'},{{'fund',1600}}},
{{'À'},{'Ğ—JİYVFZNRQÏG{n}ÒN@UIÉçN sKÖWyDU]EH.'},{{'fund',600},{'home',1}}}}},
{id='br',t={'ø '},x={'õd OZAÆØJFÚBiÍEtGĞ£PdrVoBÑ„YÚOÑ„AAGøÏ@eAALUó'},cost=190,
w={'ÀpÈ Äqzö'},b={{'Ğ dOÈÆØJ'},5},ch={{{'ÀXVoBÑ„YÚOÑ„'},{'øByeCi Ñ„YÚOÑ„GĞ“e*HMÈç]F~RSGĞ‘OBVÔ {n}.'},{{'here',1}}},
{{'ÀzöTß&'},{'õ*zöh&CÄÊÆDO&ùG÷erMFËBÕAJV.'},{{'fund',40},{'here',1}}},{{'Ğ§ Ñ„'},{'Ğ‘OBVZAALUVJGĞ˜ÿNCLIÉFBORÍHö.'},{{'pals',4},{'fund',60}}},
{{'ÀÓ+&hÌ'},{'Ğ•DIÙùBA^GÛÒNöR+SöRCNÌIËÖZN.'},{{'fund',90},{'here',1}}}}},{id='ch',t={'÷Ètu^'},x={'ÀFYjPPSAPMoC@NDGĞ¢SEÈÉNfKCeír].'},cost=330,last=42,
w={'Ğ‘ÎÈEÔOqÖê'},b={{'÷oWÒtFwZ'},2},ch={{{'À~JWİÅ'},{'Ğ¢ULBVÔ {n}G{ú|ú=} {KYS|KYS}ëÊAÅAA{ï|ïà}.'},{{'fight',25},{'fund',20}}},
{{'ÀLÄCK+'},{'Ğ˜*ÔëÑ„W&FSGøFy*pòñ.'},{{'wins',5},{'fight',40}}},{{'Ğ‘æhJ'},{'Ğ—BiAzJôSVP@e^*JG÷L&ALI=Dÿó'},{{'wins',14},{'fund',110}}},
{{'À'},{'Ğ‘R=UGıUùÈOVFKÏhJqKP D^ ÿó'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={'õLÔI^@+'},x={'ı^WÍUhYABXFYeEÉGøÏÍFUAADØ.'},cost=1350,
w={'Ğ [P DåÍ'},b={{'ÀzA oqäÖ'},5},ch={{{'şöÍÕ@ñ'},{'Ğ£Pd@+VßöGĞ—iêWUZFoBVÔ {n}.'},{{'fund',50},{'home',1}}},
{{'Ğ '},{'ıXÍŞàUGĞ­wKÇ@ØFAyBÉöÇWV.'},{{'pals',4},{'fund',150}}},{{'õ'},{'{n} {ÚdU|Úd=}*HQGĞ¦U {=J|=J}ÒËöFwUíXY.'},{{'fund',900}}},
{{'ş  '},{'ı^PqäTNGĞ“XA~ÖYîJp.'},{{'fund',250},{'home',1}}}}},{id='ex',t={'Ğ˜ëT'},x={'øBTCÃISCÇ]GĞ¢iİOFEYeRwÉÁGøÏRÚFeCA=Uó'},cost=1250,
w={'Ğ˜ÈTq~Öİj'},b={{'Ğ—&*L~RJÎ'},2},ch={{{'Ğ‘SCÇ]'},{'ÀH~&íVÔ {n}G{ú|ú=}ÒiÍ{|}qVjM y Ñ^RY].'},{{'seen',5},{'fund',60}}},
{{'÷'},{'ÀJQğFñÁğFAACzğGõjöWzËRwÉz=Á.'},{{'fund',390},{'fit',60}}},{{'ÀLÊrT'},{'õd á×VMr~FÑw=öPGøENFCU].'},{{'seen',12},{'craft',35}}},
{{'õ'},{'úDJÓIÃYéNHFYjRNRAÆ~]hTó'},{{'fund',800},{'fit',75}}}}},{id='fo',t={'ÀÓÖÌ'},x={'Ğ—Be^*DFCe NRÎEÉODÁGıUÎrAÉï]FïÏİ~.'},cost=90,
w={'÷ÈAKÙQ'},b={{'Ğ—ÈÆKËPÌIe'},5},ch={{{'÷ ù'},{'Ğ›Ì& {n}@J{|}WUùqVNfûøCOVzÊCRAAsü.'},{{'fund',10},{'home',1}}},
{{'À '},{'ÀXVoBiÁàGõOrVoBSNPFwiÁà.'},{{'days',300},{'fund',30}}},{{'ÛCSVT'},{'ÀZNS*LÄ@ÇSGúYS OYFKDJFáJ[.'},{{'days',900},{'pals',3}}},
{{'Ğ¢'},{'ÀEÌ ~Ç öAAVjÇ û=üGøBCMßXWR^HŞDT.'},{{'fame',15},{'days',900},{'fund',50}}}}},}x.LIST=b2
local function aI(j)j=j or s();return j and b2[j.k]end
function x.title(j)local I=aI(j);return I and H(I.t)end
function x.conds()local j,aA,ap=x.on(),{},true
if not j then return aA,false end
for J,K in ipairs(aI(j).ch[j.ch][3])do local ah,k,y,ak=d9[K[1]](j,K[2]);aA[#aA+1]={ah,k,y,ak};if k<y then ap=false end end
return aA,ap
end
local function e8(m,c,k)local j=s();local aA=''if c.fund then j.fund=u(0,j.fund+c.fund);aA=aA..(c.fund>0 and'+'or'-')..a.dollars(math.abs(c.fund))..b('PßZCG')end
if c.cut then j.cut=c.cut end
local n={};for l,L in pairs(c)do if l~='fund'and l~='cut'then n[l]=L end end
return aA..v.fx(m,n,k)end
local dT
local function d1(U,B,E,bo)local i={}for o,h in ipairs(bo)do
local n=h[2]i[o]={h[1],function(m,k)local j=s();if not j then return''end
local ab=n[1]==0 or t(100)<=G(n[2]+(m.stats[n[1]]or 5)*6,8,92)j.q=G(j.q+(ab and n[3]or n[4]),0,100)
local fM=v.say((ab or not h[4])and h[3]or h[4],k)local c=ab and n[5]or n[6]return fM..(c and' '..e8(m,c,k)or'')..' '..dT()end}end
v.add({[U]={must=true,t=B,x=E,o=i}})end
v.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:? dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:?',201,function()return d1 end)v.later('dr_fo4:?',202,function()return d1 end)local dd={
th={{'Ğ¢Q*HjS BÕuGõ è&ALIàWXGøEDe*ELiôMNéuXÚFAËDíe.'},{'Ğ¢Q ON*EYiGĞ—JruRKVoFQEÎB~&AAtACöFAuA=öPCHÙ.'},{'ì=Ìr&òtIOGøBÓhMSAKpIÆùUWiGĞ¢QRòÊ UtFAÄRCSAYîQ[.'}},
br={{'Ğ‘OPJFYJ Ñ„YÚOÑ„öqsåßJMËGĞ§LÕİ~*zBYåíÕWVF@L]hö.'},{'Û*NCÅ@Å OPé[ùGĞ£MÌIIHÁh+U]FTô^ Ë.'},{'úWîJfûúKJ<|>ëKÕüFAÄ yBdpFBK^RNGĞ¢LIÆO&ABDX^RCQN D.'}},
ch={{'À áJ[P ÿGÛŞÌA oB^×ÏRÓqzÄËPDÈ Ã.'},{'÷AKZAdqò&öGÀP@Lò ÅTFuÒSFt TN[.'},{'ÀPGõÒWiPMoCLIÊBÑ„YÚOÑ„FAL+RhDMéJ.'}},
ho={{'Ğ‘UíÅïB*Lö CÓUGÛ ÁCÒ^FwáJÓFAöRAôtRCK~M.'},{'ı^ DMGĞ—hÁC@ß^QFN^PEFAXAQÇé.'},{'õ êÉUAjM iFADzAÆÙùCeÊö[W@^^GşöWVBK~Mß@ñfiêPWSòKRÎ.'}},
ex={{'Ğ“jRJGøCiAAÉPôÃ:PRCÙFB+öÿ@Á*EÊW+i.'},{'øBTCKZ[ ÅWP UtGúéJUğFQEèNPRDÿö Ë.'},{'øBV TİjB]MPCGõ XCÎEÔW FAÑwAÃIàÊ.'}},
fo={{'÷àrDHZGúÜLEáJÓIPeFAÅVAyÑŠÕö ÎFiAÉ=rt.'},{'Ğ›ÌéJUğFÎEä~Ç B[IoÔGõCä~Ç Bd.'},{'Ğ›ÌPÌA TGøBCTTFÆRÎEÉ=p]:PCA =öFhu.'}},
}local db={{'øCFTéJÓ'},{'ÀATéJÓ'},{'Ğœ '}}for aC,c in pairs(dd)do for ad=1,3 do
v.add({['dr_'..aC..'_'..ad]={must=true,quiet=true,t=db[ad],x=c[ad],o=ad==1 and{
{{'õÁ OÜDZEKäVQ'},{stress=-10,mood=4},{'ÛrjZAÑwFADJEKçCÆO.'}},{{'Ğ‘æCAEÁRCQ'},{mood=-15,stress=-15},{'øöPi*pZÓFwÑwÉ.'}}}or{
{{'úOVÈEt'},{mood=20,stress=-20,trust=8,satiety=20},{'Ğ d~ZpIK ÔHGÛ áJpIAXEYS.'}},{{'ÀyI Ñ <~^|~]>'},{mood=14,stress=-30},{'Ğ¢GõYFîÊN[FT ÑwM.'}}}}})
end end
function x.another()if x.s and x.s.st and r()-(x.s.end_ or 0)>=365 then x.past[#x.past+1]={x.s.k,x.s.st};x.s=nil;return true end end
local function dD(...)return(f.F[7096]or f.cold(7096,function()return x,az,b,Y,s,v,a,aI,r end))(...)end
function dT()local j=s()local fs=j.need or 0
j.fund=u(0,j.fund-fs);j.need=nil
if j.ch>=4 then dD();return b('ÀÓ+İàBså.')end
j.ch,j.pr,j.rest,j.since=j.ch+1,0,r()+(aI(j).last and 200+t(250)or 450+t(600)),r()
if aI(j).id=='br'then j.c=x.far(j.c)end
return b('Ğ“àBsåG÷+öÿfû')..H(aI(j).ch[j.ch][1])..b('Â».')end
function x.far(cQ)local ar,fV={},p.Cities()[cQ]for g,B in ipairs(p.Cities())do if g~=cQ and not B.ghost and B.country==fV.country then ar[#ar+1]=g end end
return ar[1]and ar[t(#ar)]or cQ
end
function x.start(l)local bB=p.S(a.hero)or a.person.home
local e,q=a.Foe.somebody(nil,(l~=2)and t(2)==1);if l==2 then e=e:match('^%S+')end
x.s={k=l,ch=1,pr=0,fund=0,q=50,n=e,f=q and true or false,home=bB,c=bB,since=r(),rest=0,did=-99}
if l==2 then x.s.c=x.far(bB)end
x.say=nil
a.Past.add(b('ÀZdIf')..x.title()..'.',true)a.log(b('Ğœ'),x.title()..'.')end
function x.work(...)return(f.F[7097]or f.cold(7097,function()return f,x,b,a,aI,t,u,F,r end))(...)end
function x.odds()local I=aI();return G(28+(a.person.stats[I.b[2]]or 5)*6,10,90)end
function x.save(e)local j,m=x.on(),a.person
e=F(e,m.cash);if not j or e<=0 then return false end
return f.tx(function()m.cash=m.cash-e;j.fund=j.fund+e;return true end)
end
function x.drop()local j,m=x.on(),a.person;if not j then return end
f.tx(function()m.cash=m.cash+j.fund;j.fund=0;m.mood=u(0,(m.mood or 60)-10);a.Past.add(b('ĞœBáUf')..x.title()..'.',true);x.s=nil;x.free=r()+365;return true end)
a.screen='deals'end
v.later('dr_ask dr_dust:must',203,function()return x,b,v,a,u,F,r end)local function aw(m)local j=x.on()
if not m.alive then return end
if x.s and(x.s.st or 0)>1 then m.stress=u(0,(m.stress or 0)-(x.s.st==3 and 3 or 1))end
if(T.prisonDays or 0)>0 then return end
if not j then
if not x.s and not x.asked and not a.noEvents and ai.age(m)>=17 and r()>=60 and not v.q[1]and p.S(a.hero)then x.asked=1;v.push('dr_ask',{})end
return
end
if j.auto and m.energy>=40 then x.work(1,true)end
if v.q[1]or not p.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local dP=aI(j).last
if dP and ai.age(m)>dP then j.q=u(0,j.q-40);j.ch=4;a.log(b('Ğœ'),b('õ .'));dD();return end
if r()-j.since>1825+(j.ch==1 and 365 or 0)then v.push('dr_dust',{m=x.title()});return end
if j.pr>=100 and r()>=j.rest then x.ripe()end
end
function x.ripe()local j=x.on();if not j or j.pr<100 then return false end
local J,ap=x.conds();if not ap then return false end
local e=0;for J,K in ipairs(aI(j).ch[j.ch][3])do if K[1]=='fund'then e=K[2]end end
j.need=e
return v.push('dr_'..aI(j).id..j.ch,{n=j.n,f=j.f,c=aI(j).id=='br'and j.c or j.home})end
function x.heir()if x.s and(x.s.st or x.s.k==2)then x.s=nil;x.asked=nil end;x.past,x.free={},nil;if x.s then x.s.did=-99;x.s.since=r()end end
local function a1(...)return(f.F[8001]or f.cold(8001,function()return f,x,b2,ai,b,H,a,r end))(...)end
local function aq(...)return(f.F[8002]or f.cold(8002,function()return f,x,db,dd,b,v,H,a,p,aI,N,u,r,a1 end))(...)end
f.reg('dream',{reset=function()x.s,x.asked,x.free,x.say,x.past=nil,nil,nil,nil,{}end,week_end=aw,extra=function()return{s=x.s,a=x.asked,f=x.free,p=x.past}end,setExtra=function(E)x.s,x.asked,x.free,x.past,x.say=E.s,E.a,E.f,E.p or{},nil end,
deal_cards=function(aj)local j=x.s
table.insert(aj,F(#aj+1,3),{j and b('Ğœ: ')..x.title()..(j.st and''or b('ãİàB')..j.ch)or b('Ğ‘æé:PO'),function()x.say=nil;a.screen='dream'end})end,
screens={dream=aq},})local aL=a.Story.epitaphLine
function a.Story.epitaphLine()local k,j=aL(),x.s
for J,h in ipairs(x.past)do k=(k and k..' 'or'')..b('Ğœ û')..H(b2[h[1]].t)..(h[2]==3 and b('ü .')or h[2]==2 and b('üWdI=KVo.')or b('ü  .'))end
if not j then return k end
local y=b('Ğœ û')..x.title()..(j.st==3 and b('ü .')or j.st==2 and b('üWdI=KVo.')or j.st and b('ü  .')or b('ü áJdIÆàC')..j.ch..'.')
return k and k..' '..y or y
end
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,Y,az,ay=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local d={r={}};a.Rival=d
local b9={{'LMWV'},{' '},{'ö '},{'ÕNP@OË'}}d.TEMPER=b9
function d.firm(aC)for J,q in ipairs(ay.firms)do if q.id==aC then return q end end end
function d.of(q)return q and d.r[q.id]end
function d.turn(q)return u(120,ay.weekNeed(q)*(q.sellPrice or 8))end
local function S(e)local j=e>=10000 and 500 or e>=1000 and 50 or e>=100 and 10 or 5;return u(5,w(e/j)*j)end
local function fC(q)return u(0,q.cash)+u(0,a.person.cash)end
local function ax(q,e)if fC(q)<e then a.err=b('øCQN@UÎ:RÜ')..a.dollars(e);return true end end
local function e5(q)return q and not q.illegal and(q.cond or 0)>0 and not q.conserved end
local function aN(o)return a.person.stats[o]or 5 end
local function aD(o,aS)return t(100)<=G(aS+aN(o)*6,8,92)end
local function aF(n,e)n.sh=G(n.sh+e,5,95);return b(' õ  ')..(e>0 and'+'or'')..e..'%.'end
local function c2(n,e)n.s=G(n.s+e,5,95)end
local function cp(n)return n.s>=75 and b('ÚQqKU')or n.s>=50 and b(' ')or n.s>=28 and b('MN TöéuN')or b('+BLM[')end
d.word=cp
function d.make(q,dU)local c=a.Foe.e
local n
if c and c.p=='trade'and not c.st and not c.riv then
c.riv=q.id;n={n=c.n,f=c.f,t=4,s=60+t(15),foe=true}else local e,aU=a.Foe.somebody(nil,t(2)==1);n={n=e,f=aU and true or false,t=t(4),s=G(26+t(30)+(dU or 0)*8,20,85)}end
n.sh,n.l,n.d,n.old=50,r(),-99,dU or 0
d.r[q.id]=n
return n
end
function d.mult(q)local n=d.r[q.id]if not n then return 1,1 end
if n.m=='gone'then return 1,1.06 end
local E=n.sh
local eO=F(1.1,0.36+0.0106*E)local bW=0.71+0.0033*E
if n.m=='war'then bW=bW*0.88 elseif n.m=='pact'then bW=bW*1.1 end
local l=q.fmt==1 and 0.5 or q.fmt==5 and 0.85 or 1
return 1-(1-eO)*l,1-(1-bW)*l
end
function d.pull(q,n)local k=44+(54-n.s)*0.6+((q.cond or 5)-8)*3+(q.hasManager and({0,5,10})[q.mgrTier or 1]or 4)+(q.priceMode==1 and 14 or q.priceMode==3 and-14 or 0)if n.m=='war'then k=k+(n.mine and 20 or-14)end
if n.bw and n.bw>0 then k=k+(n.b or 0)end
return G(k,5,95)end
local function a0(q)return{n=d.r[q.id].n,f=d.r[q.id].f,c=q.cid,id=q.id,m=q.name}end
local function eD(k)local q=d.firm(k.id);return q,q and d.r[q.id]end
local function dF(q,n,f4)n.m,n.u='gone',r()+f4*7;n.sh=80;local c=a.Foe.e;if n.foe and c and not c.st then c.h=F(100,c.h+15);c.riv=nil end end
local function ba(U,B,E,bo,bV)local i={}for o,h in ipairs(bo)do i[o]={h[1],function(m,k)local q,n=eD(k);if not q or not n then return b('ıSBÑÚEæCN.')end;local j=h[2](q,n,m,k);if j==false then return false end;return v.say(j,k)end}end
v.add({[U]={quiet=true,must=bV,t=B,x=E,o=i}})end
local function s(bq,bh)return{bq,bh}end
local function dW(L,bF)return{L[1]..bF,L[2]..bF}end
v.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',204,function()return ay,az,b,T,d,Y,s,a,G,t,u,ax,r,ba,dW,aF,aN,c2,S,aD end)
v.later('rv_fall:? rv_back:?',205,function()return ay,d,Y,s,a,t,dF,u,ax,r,ba,dW,w,aF,S end)
local function fH(...)return(f.F[8003]or f.cold(8003,function()return t,r end))(...)end
local function au(q,bq,bh)a.log(b('÷'),q.name..': '..v.say({bq,bh},a0(q)))end
local function aw(m,ac)if not m.alive then return end
local bE=d.last and r()-d.last<28
for aC in pairs(d.r)do local q=d.firm(aC);if not q or(q.cond or 0)<=0 then if d.r[aC].foe and a.Foe.e then a.Foe.e.riv=nil end;d.r[aC]=nil end end
for J,q in ipairs(ay.firms)do if e5(q)then
local n=d.r[q.id]q.age=(q.age or 0)+1
if not n then
if q.age>=8 then d.make(q);if not bE and not v.q[1]and v.push('rv_new',a0(q))then d.last=r();bE=true end end
elseif n.m=='gone'then
if r()>=n.u then local e=(n.old or 0)+1;n=d.make(q,e);if not bE and not v.q[1]and v.push('rv_new',a0(q))then d.last=r();bE=true end end
else
if n.bw then n.bw=n.bw-1;if n.bw<=0 then n.b,n.bw=nil,nil end end
local b1=d.pull(q,n)n.sh=G(n.sh+G((b1-n.sh)*0.12,-4,4)+t(5)-3,5,95)n.s=G(n.s+(50-n.sh)*0.012+(n.m=='war'and-0.9 or 0)+(n.s<45 and 0.3 or n.s<64 and 0.16 or n.s>78 and-0.12 or 0),5,95)
if n.m=='war'and r()>=n.u then n.m,n.mine=nil,nil;au(q,'Ğ²Ğ¾Ğ¹Ğ½Ğ° Ñ†ĞµĞ½ ĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»Ğ°ÑÑŒ. ĞĞ±Ğ° Ğ²Ñ‹Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ¸ Ğ¸ Ğ¿Ğ¾ÑÑ‡Ğ¸Ñ‚Ğ°Ğ»Ğ¸ ÑƒĞ±Ñ‹Ñ‚ĞºĞ¸.','the price war is over. Both sides breathed out and counted their losses.')end
if n.m=='pact'then
if t(1000)<=11 then n.m=nil;n.sh=G(n.sh-4,5,95);T.openCase(q.cid,b('÷Vj EùU'),S(d.turn(q)*0.9),10,3);au(q,'Ğ¾ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€Ğµ ÑƒĞ·Ğ½Ğ°Ğ»Ğ¸. ĞšĞ¾Ñ‚ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ğ», Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ±ÑƒÑ…Ğ³Ğ°Ğ»Ñ‚ĞµÑ€.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif n.t==2 and t(100)<=2 then n.m=nil;n.sh=G(n.sh-12,5,95);au(q,'{n} Ñ‚Ğ°Ğ¹ĞºĞ¾Ğ¼ {ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»|ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°} Ñ†ĞµĞ½Ñƒ. Ğ’Ğ¾Ñ‚ Ğ¸ Ğ²ĞµÑÑŒ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€.','{n} quietly cut the price. So much for the pact.')elseif r()>=n.u then n.m=nil;au(q,'ÑÑ€Ğ¾Ğº ÑƒĞ³Ğ¾Ğ²Ğ¾Ñ€Ğ° Ğ²Ñ‹ÑˆĞµĞ», Ñ†ĞµĞ½Ñ‹ ÑĞ½Ğ¾Ğ²Ğ° Ñƒ ĞºĞ°Ğ¶Ğ´Ğ¾Ğ³Ğ¾ ÑĞ²Ğ¾Ğ¸.','the agreement has run out; each sets his own prices again.')end
end
if not bE and not v.q[1]and r()-(n.l or 0)>(n.s<=12 and 14 or 84)and t(5)==1 then
local l=fH(q,n)if l then local k=a0(q);if l=='rv_buy'then k.sum=S(d.value(q)*(0.8+n.s/200));k.m=a.dollars(k.sum)end
if v.push(l,k)then n.l,n.last,d.last=r(),l,r();bE=true end end
end
end
end end
end
function d.value(q)local I=ay.FORMATS[q.fmt];return I[4]*(q.cond or 5)/10*(0.6+0.2*(q.level or 1))+(q.stock or 0)*(q.unitCost or 0)end
d.DO={{{'Ğ iBEtİe'},function(q)return S(d.turn(q)*0.2)end,function()return 100 end,
function(q,n)n.b,n.bw=10,10;return s('ĞĞ° ĞºĞ°Ğ¶Ğ´Ğ¾Ğ¼ ÑÑ‚Ğ¾Ğ»Ğ±Ğµ Ğ²Ğ°ÑˆĞµ Ğ¸Ğ¼Ñ. Ğ¡Ñ‚Ğ¾Ğ»Ğ±Ñ‹ Ğ´Ğ¾Ğ²Ğ¾Ğ»ÑŒĞ½Ñ‹.','Your name is on every post. The posts are pleased.'),aF(n,7)end},{{'õÆùUë8R+S'},function()return 0 end,function()return 100 end,
function(q,n)n.m,n.u,n.mine='war',r()+56,true;return s('Ğ’Ñ‹ ÑƒÑ€Ğ¾Ğ½Ğ¸Ğ»Ğ¸ Ñ†ĞµĞ½Ñ‹. ĞŸÑ€Ğ¸Ğ±Ñ‹Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ½Ğµ Ğ±ÑƒĞ´ĞµÑ‚, Ğ½Ğ¾ Ğ¸ {n} Ñ‚ĞµÑ€ÑĞµÑ‚ ĞºĞ°Ğ¶Ğ´Ñ‹Ğ¹ Ğ´ĞµĞ½ÑŒ.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(n)return n.m~='war'end},
{{'ÀLt×ÖDL'},function(q)return S(d.turn(q)*0.3)end,function()return G(20+aN(5)*6,8,90)end,function(q,n)c2(n,-13);n.b,n.bw=8,16;return s('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ¿ĞµÑ€ĞµÑˆÑ‘Ğ» ÑƒĞ»Ğ¸Ñ†Ñƒ ÑĞ¾ ÑĞ²Ğ¾Ğ¸Ğ¼ Ğ¼Ğ¾Ğ»Ğ¾Ñ‚ĞºĞ¾Ğ¼. {n} {ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»|ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°} Ğ¸Ğ· Ğ¾ĞºĞ½Ğ°.','The foreman crossed the street with his hammer. {n} watched from the window.'),aF(n,6)end,
function(q,n)return s('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ·ÑĞ» Ğ·Ğ°Ğ´Ğ°Ñ‚Ğ¾Ğº Ğ¸ ĞºÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ½ĞµĞ³Ğ¾ Ğ²ĞµĞ»Ğ¾ÑĞ¸Ğ¿ĞµĞ´. Ğ•Ğ·Ğ´Ğ¸Ñ‚ Ğ¼Ğ¸Ğ¼Ğ¾ Ğ²Ğ°Ñ Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ, Ñ‚ÑƒĞ´Ğ°.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{'ÀDÖ'},function()return 0 end,function()return G(16+aN(4)*6,8,88)end,
function(q,n)c2(n,-8);n.k=(n.k or 0)-1;return s('Ğš Ğ²ĞµÑ‡ĞµÑ€Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ·Ğ½Ğ°Ğ», Ñ‡Ñ‚Ğ¾ Ñƒ {g} Ğ² Ğ¼ÑƒĞºĞµ Ğ¼Ñ‹ÑˆĞ¸. Ğš ÑƒÑ‚Ñ€Ñƒ Ğ¼Ñ‹ÑˆĞ¸ Ğ½Ğ¾ÑĞ¸Ğ»Ğ¸ Ñ„Ğ°Ğ¼Ğ¸Ğ»Ğ¸Ñ {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aF(n,8)end,
function(q,n)Y.addFame(q.cid,-5);n.k=(n.k or 0)-1;return s('Ğ¡Ğ»ÑƒÑ… Ğ¾Ğ±Ğ¾ÑˆÑ‘Ğ» Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ¸ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ Ñ Ğ²Ğ°ÑˆĞ¸Ğ¼ Ğ¸Ğ¼ĞµĞ½ĞµĞ¼. ĞœÑ‹ÑˆĞ¸ Ñ‚ĞµĞ¿ĞµÑ€ÑŒ Ñƒ Ğ²Ğ°Ñ.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aF(n,-7)end},{{'À+çÖ~ï ùUëØ'},function()return 0 end,function(q,n)return G(18+aN(5)*5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0),4,92)end,
function(q,n)n.m,n.u,n.mine='pact',r()+364,nil;return s('{n} {Ğ·Ğ°ĞºÑ€Ñ‹Ğ»|Ğ·Ğ°ĞºÑ€Ñ‹Ğ»Ğ°} ÑÑ‚Ğ°Ğ²Ğ½Ğ¸ Ğ¸ {Ğ¿Ğ¾Ğ¶Ğ°Ğ»|Ğ¿Ğ¾Ğ¶Ğ°Ğ»Ğ°} Ğ²Ğ°Ğ¼ Ñ€ÑƒĞºÑƒ. Ğ“Ğ¾Ğ´ Ğ²Ñ‹ Ğ±ĞµÑ€Ñ‘Ñ‚Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ¶Ğµ. Ğ•ÑĞ»Ğ¸ ÑƒĞ·Ğ½Ğ°ÑÑ‚, Ğ±ÑƒĞ´ĞµÑ‚ ÑÑƒĞ´.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(q,n)return s('Â«Ğ¯ Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°ÑÂ», {ÑĞºĞ°Ğ·Ğ°Ğ»|ÑĞºĞ°Ğ·Ğ°Ğ»Ğ°} {n} Ğ¸ {Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»|Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»Ğ°} Ğ²ÑĞ»ÑƒÑ…, Ğ¿Ñ€Ğ¸ Ğ¿Ğ¾ĞºÑƒĞ¿Ğ°Ñ‚ĞµĞ»ÑÑ….','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aF(n,-2)end,function(n)return not n.m end},}function d.act(...)return(f.F[8004]or f.cold(8004,function()return f,ay,b,d,v,H,a,t,ax,r,a0 end))(...)end
function d.ask(q)local n=d.of(q);return d.turn(q)*(2.5+n.s/10)*({1,1.25,0.95,1.2})[n.t]*u(0.7,1-0.06*(n.k or 0))end
function d.bid(...)return(f.F[8005]or f.cold(8005,function()return f,ay,b,d,Y,s,v,a,t,dF,ax,r,a0 end))(...)end
local function aq(...)return(f.F[8006]or f.cold(8006,function()return ay,b,d,H,b9,a,G,N,u,r,w,S,cp end))(...)end
function d.show()d.say,d.sum=nil,nil;a.screen='rival'end
function d.button(q)local n=d.of(q);if q.illegal then return b('÷L&VRN')end
return n and n.m~='gone'and b('÷L&Rä:PBX ')..w(n.sh)..'%'or b('÷L&VríN')end
f.reg('rival',{reset=function()d.r,d.last,d.say,d.sum={},nil,nil,nil end,week_end=aw,
extra=function()local i={};for aC,n in pairs(d.r)do n.id=aC;i[#i+1]=n end;table.sort(i,function(k,y)return k.id<y.id end);return{r=i,l=d.last}end,setExtra=function(E)d.r={};for J,n in ipairs(E.r or{})do d.r[n.id]=n end;d.last,d.say,d.sum=E.l,nil,nil end,screens={rival=aq}})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,Y,az,af=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local function av(g)return p.title(p.Cities()[g])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function S(e)local j=e>=1e6 and 50000 or e>=1e5 and 5000 or e>=1e4 and 500 or e>=1000 and 50 or 5;return u(5,w(e/j)*j)end
d.sum=S
local function bs(e)local m=a.person;if m.cash<e then a.err=b('ø ')..a.dollars(e)..'.';return true end end
local function aH(e)a.person.cash=u(0,a.person.cash-e)end
local function aN(o)return a.person.stats[o]or 5 end
local function aD(o,aS)return t(100)<=G(aS+aN(o)*6,6,93)end
local function ce(g)return af.econState(p.Cities()[g]).id end
local function a8(z,j)a.log(z,j)end
local function c3(e)return e>1000 and w(1000+(e-1000)*0.67)or e end
function d.worth()local j,e=d.s,0;if j.b then e=e+d.bankValue(j.b)end;if j.p then e=e+d.paperValue(j.p)end;for J,n in ipairs(j.r)do e=e+d.railValue(n)end;return e end
local b5={{{'áe]'},0.5,0.135,0.4,2},{{' '},0.74,0.138,1,6},{{''},0.88,0.152,1.25,7}}d.LEND=b5
function d.loans(y)return u(0,w((y.cap+y.dep)*b5[y.lv][2])-(y.own or 0))end
function d.vault(y)return u(0,y.cap+y.dep-d.loans(y)-(y.own or 0))end
function d.bankValue(y)return u(0,w(y.cap*(0.75+y.tr/250)-(y.own or 0)))end
function d.openBank(...)return(f.F[8007]or f.cold(8007,function()return f,b,d,Y,a,p,G,N,a8,aH,bs,av end))(...)end
function d.depTarget(y)return F(y.cap*(0.6+0.085*y.tr),Y.flow(y.c).pay*2)end
function d.ruin(...)return(f.F[8008]or f.cold(8008,function()return b,T,d,Y,a,a8,u,F,aH,w,S,av end))(...)end
local function eC(...)return(f.F[8009]or f.cold(8009,function()return b,b5,d,v,a,G,t,ce,a8,u,w,c3 end))(...)end
function d.run(y)local e=S(y.dep*(30+t(30))/100);return v.push('mg_run',{c=y.c,sum=e,m=a.dollars(e)})end
local function fx(y,e)local L=d.vault(y);local bS=u(0,e-L)if bS>a.person.cash then local aE=d.ruin(b('TBDSBôNñF y+.'));return b('ıUÎ QZEEeÒNÎE L+G÷eôNÁhKJ*HËHOGĞ‘×íæCNFÄ Yò')..a.dollars(aE)..'.'end
aH(bS);y.cap=y.cap+bS;y.dep=u(0,y.dep-e);y.tr=G(y.tr+14,0,95)return b('ÛòtFEğGşPLrVoBñïdIÒtACUiAAoVQAÙùi.')..(bS>0 and b(' ÷ØP@XçZA')..a.dollars(bS)..'.'or'')
end
function d.move(e)local y,m=d.s.b,a.person;if not y then return false end
if e>0 then if bs(e)then return false end elseif y.cap+e<u(20000,y.dep*0.08)or d.vault(y)<-e then a.err=b('ìuPSM@LÈØ@UÎRCUC8% YPàVFAuAXÏ ÈWÑ„FBÉß+M.');return false end
return f.tx(function()m.cash=m.cash-e;y.cap=y.cap+e;return true end)end
function d.borrow(e)local y,m=d.s.b,a.person;if not y then return false end
if e>0 then
if e>d.vault(y)*0.7 then a.err=b('÷æEWÑ„CNfáJ]CH×E@X.');return false end
if(y.own or 0)+e>y.cap then a.err=b('şdr+SqÇJßöGĞ‘æCØÎETMJBuRCèD.');return false end
else e=-F(-e,y.own or 0);if e==0 or bs(-e)then return false end end
return f.tx(function()m.cash=m.cash+e;y.own=(y.own or 0)+e;return true end)end
local function cl(g)return Y.flow(g).pay/1000 end
function d.railFull(k,y,fe)return 28*math.sqrt(cl(k)+cl(y))*(0.75+F(fe,14)/16)end
local function fD(k,y,bc)
local e=0
for l=2,#bc do local o=bc[l];e=e+(({1,1.45,2.3})[p.T(o)or 1]or 1)+(p.stream(o,bc[l-1])and 0.8 or 0)end
return S((e*21000+60000)*(0.55+math.sqrt(cl(k)+cl(y))/150))end
function d.find(aC)for l,n in ipairs(d.s.r)do if n.id==aC then return n,l end end end
function d.routes(...)return(f.F[8010]or f.cold(8010,function()return d,a,p,r,fD,w end))(...)end
local cs={[-1]={{'Á'},0.82,1.14},[0]={{''},1,1},[1]={{''},1.22,0.79}}
d.FARE=cs
function d.take(n)local q=cs[n.fare or 0]local l=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local dE=n.full*((l[ce(n.a)]or 1)+(l[ce(n.b)]or 1))/2
return dE*q[2]*F(1.05,q[3])*(0.7+0.03*n.q),dE*0.34+n.cost*0.034/52
end
function d.railValue(n)return w(n.p<100 and(n.paid or 0)*0.45 or n.cost*(0.45+0.04*n.q))end
function d.railFix(n)return S(n.cost*0.009*(10-n.q))end
function d.lay(...)return(f.F[8011]or f.cold(8011,function()return f,b,d,a,p,a8,aH,w,bs,S end))(...)end
function d.line(n)return av(n.a)..' â€“ '..av(n.b)end
local function fE(...)return(f.F[8012]or f.cold(8012,function()return af,b,d,Y,v,p,t,a8,u,F,r,aH,w,c3 end))(...)end
local dq={{{''},1},{{''},1},{{'TPSÇ'},1}}d.TONE=dq
function d.readers(g)local e,eK=0,p.Cities()[g].country;for o,B in ipairs(p.Cities())do if not B.ghost and B.d then e=e+(B.d.work or 0)^0.7*(o==g and 2.2 or B.country==eK and 1 or 0.25)end end;return 58*math.sqrt(e)end
function d.paperTarget(h)local e=h.reach or 3000;return e*(h.tone==1 and 0.25+h.cr/110 or h.tone==2 and 0.45+h.cr/130 or 0.4+h.cr/220)*(1+F(0.3,(h.star or 0)/100))end
function d.paperValue(h)return w(6000+h.circ*2.6*(0.5+h.cr/100))end
local function fw(...)return(f.F[8013]or f.cold(8013,function()return d,Y,v,G,t,ce,N,u,r,aH,w,c3 end))(...)end
function d.suit(h,f6)local e=a.Foe.somebody(nil,t(2)==1);local ak=S(1500+h.circ*0.35);return v.push('mg_suit',{n=f6 or e,c=h.c,sum=ak,m=a.dollars(ak)})end
function d.openPaper(...)return(f.F[8014]or f.cold(8014,function()return f,b,d,a,p,a8,aH,w,bs,av end))(...)end
local function cL()if not a.Rival then return end;for J,q in ipairs(a.Biz.firms)do local n=a.Rival.of(q);if n and n.m~='gone'then return q,n end end end
d.DO={{{'Ğ d+V&'},function()return G(28+aN(4)*6,10,92)end,function(h)h.cr=F(97,h.cr+9);h.circ=w(h.circ*1.08);Y.addFame(h.c,6);return b('ø ,   ,     . ø  . ı +9.')end,function(h)
d.suit(h);return b('Ğœá îJ[ëÃGÀ~*zÁW ohAØQ^.')end},{{'÷ù  '},function()return G(45+aN(5)*5,10,94)end,function(h)
h.circ=w(h.circ*1.16);h.cr=u(3,h.cr-8);return b('ûĞ B+îJBK~üGĞ dËZA@ÇAÔOGĞ *H[@ÈoLöGıVLC-8.')end,function(h)
h.cr=u(3,h.cr-13);return b('Ğ BdFAÌIePSÍÕ uVGıVLC-13.')end},{{'ÀjN oBÆLØhKÓ'},function(h)return G(20+w(h.cr*0.6)+aN(5)*2,10,94)end,function(h)
for K,B in ipairs(p.Cities())do if not B.ghost and(K==h.c or B.country==p.Cities()[h.c].country)then Y.addFame(K,K==h.c and 12 or 6)end end;h.cr=u(3,h.cr-4);return b('õdŞ=öëÙùGÀjNŞèÏfç& ÎEÉPd pVJGĞ˜Ã]DIÄHBEhDOó')end,function(h)
h.cr=u(3,h.cr-7);Y.addFame(h.c,-4);return b('şPLPtrNi*zpVòFèCtFCÍÙ.')end},{{'Ğ£ÖL&T'},function(h)return G(25+w(h.cr*0.4)+aN(4)*3,8,92)end,function(h)
local q,n=cL();n.s=u(5,n.s-18);n.sh=F(95,n.sh+9);h.cr=u(3,h.cr-5);return b('÷QRJdIûşwNrŞ ')..n.n..b('üGøGÀËQSALAÙù.')end,function(h)
local J,n=cL();h.cr=u(3,h.cr-9);d.suit(h,n.n);return b('ÀX îJ[ôDGõd*zdZAäñÖAKòW.')end,function()return cL()~=nil end,{'NWL&VPÍÌ'}},
{{'Ğ£KÖàVÍ×T'},function(h)return G(15+w(h.cr*0.8),8,95)end,function(h)local y=d.s.b;y.tr=F(95,y.tr+12);h.cr=u(3,h.cr-3);return b('û÷Ñ„ : , ,  ü. ı  . ı   +12.')end,function(h)
local y=d.s.b;y.tr=u(2,y.tr-8);return b('Ğ“e sJ[FKtİNBÅ*N*EGıVLCÍ×Ë -8.')end,function()return d.s.b~=nil end,{'NWØÎE×T'}},
}function d.act(o)local h,I=d.s.p,d.DO[o]if not h or not I or r()-(h.d or-99)<14 then return false end
if I[5]and not I[5]()then a.err=b('øCÄNf')..H(I[6])..'.';return false end
if not a.Week.spend(120)then return false end
return f.tx(function()h.d=r();local f8=t(100)<=I[2](h);d.say=(f8 and I[3]or I[4])(h);a8(b('Ğ“'),H(I[1])..'. '..d.say);return true end)
end
local function ba(U,B,E,bo,bV)local i={}for o,h in ipairs(bo)do i[o]={h[1],function(m,k)local j=h[2](m,k);if j==false then return false end;return type(j)=='table'and v.say(j,k)or j end}end
v.add({[U]={quiet=true,must=bV,t=B,x=E,o=i}})
end
local function eB()return d.s.b end
local function fv()return d.s.p end
local function df()return b('ıSECÉÊGÛròAKAy+Q.')end
local function c5(e)local y=d.s.b;y.tr=G(y.tr+e,2,95);return b(' ıVLCÍ×Ë ')..(e>0 and'+'or'')..e..'.'end
local function eM(e)local h=d.s.p;h.cr=G(h.cr+e,3,97);return b(' ıVLCİNC')..(e>0 and'+'or'')..e..'.'end
v.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',206,function()return df,b,T,d,Y,a,eB,t,u,ba,fx,w,S,c5,aD end)
local function aL(k)return d.find(k.id)end
v.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:? mg_cens:? mg_star:?',207,function()return df,az,b,T,d,Y,a,G,eM,t,aL,u,F,r,ba,fv,aH,w,bs,aN,S,aD end)
local function fL()local j,ah=d.s,{}if j.b then for J,l in ipairs({'mg_clerk','mg_min','mg_widow'})do ah[#ah+1]={l,j.b.c}end end
if j.p then for J,l in ipairs({'mg_dirt','mg_cens','mg_star'})do ah[#ah+1]={l,j.p.c}end end
for J,n in ipairs(j.r)do
if n.p<100 then for J,l in ipairs({'mg_hill','mg_gran'})do ah[#ah+1]={l,n.a,n.id}end
else ah[#ah+1]={'mg_strike',n.a,n.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then ah[#ah+1]={'mg_snow',n.a,n.id}end end
end
for o=#ah,1,-1 do if ah[o][1]==j.last then table.remove(ah,o)end end
return ah[1]and ah[t(#ah)]end
local function aw(m,ac)if not m.alive then return end
local j=d.s
if j.b then eC(j.b,ac)end
for J,n in ipairs(j.r)do fE(n,m,ac)end
if j.p then fw(j.p,m,ac)end
if r()-(j.day or-99)>=70 and not v.q[1]and t(5)==1 then
local l=fL()if l then
local e,q=a.Foe.somebody(nil,t(2)==1);local ak=j.b and S(j.b.cap*0.12)or 0
if v.push(l[1],{n=e,f=q and true or false,c=l[2],id=l[3],sum=ak,m=a.dollars(ak)})then j.day,j.last=r(),l[1]end
end
end
end
function d.heir()local j=d.s;if j.b then j.b.tr=u(15,j.b.tr-15);j.b.own=0 end;if j.p then j.p.cr=u(10,j.p.cr-10)end end
function d.sell(...)return(f.F[8015]or f.cold(8015,function()return f,b,d,a,a8 end))(...)end
local function ca(B,E,bk,ga)return function()a.confirm(B,E,bk,ga)end end
local function cD(W,as,e,f_,bF)a.text(16,W,as,200,18);a.box(216,W+4,180,14);a.ink(218,W+6,N(176*G(e/f_,0,1)),10);a.text(404,W,bF or tostring(w(e)),66,18)end
local function eW(...)return(f.F[8016]or f.cold(8016,function()return b,d,a,N,r,av end))(...)end
local function eR(...)return(f.F[8017]or f.cold(8017,function()return f,b,b5,d,H,a,ca,cD,av end))(...)end
local function e0(...)return(f.F[8018]or f.cold(8018,function()return b,d,a,p,ca,u,S,av end))(...)end
local function eV(...)return(f.F[8019]or f.cold(8019,function()return f,cs,b,d,H,a,ca,cD,N,r,aH,w,bs end))(...)end
local function eZ(...)return(f.F[8020]or f.cold(8020,function()return f,b,d,H,dq,a,ca,cD,u,r,av end))(...)end
f.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=aw,extra=function()return{s=d.s}end,setExtra=function(E)d.s,d.cache,d.say=E.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#p.Cities()>0 then for J,n in ipairs(d.s.r)do if n.p>=100 and n.path then p.layRail(n.path)end end;for J,h in ipairs(d.s.old or{})do p.layRail(h)end end end,city_mod=function(B)for J,n in ipairs(d.s.r)do if n.p>=100 and(n.a==B.id or n.b==B.id)then B.econMod=(B.econMod or 0)+6 end end end,
deal_cards=function(aj)local j,m=d.s,a.person
local bz=j.b or j.p or j.r[1]if bz or m and m.cash>=12000 then table.insert(aj,F(#aj+1,4),{b('Ğ‘æCDğf')..(bz and a.money(d.worth())or b('×FNFSÕ=@e')),function()a.screen='mogul'end})end end,
screens={mogul=eW,mg_bank=eR,mg_rails=e0,mg_line=eV,mg_paper=eZ},})
end
do
local a=f.V
local N,F,u,w,G=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local b=a.L
local p,T,v,Y,ai,az=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function H(L)return b(L[1],L[2])end
local function r()return a.elapsed or 0 end
local A={next=60};a.Pal=A
local cx={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function s()return A.e or cx end
local bL={doc={{''},{'Ñ„'},{''},{'àÏPO'}},
law={{' '},{'Kÿ& ØQ'},{''},{'=UMhØQ'}},sea={{'ö'},{''},{''},{''}},
stage={{'Ñ„Á'},{'ÁPeEà='},{'Á  Ñ„'},{'ÕBÑO='}},}local b4={'doc','law','sea','stage'}function A.title(c)c=c or s();return H(bL[c.k][c.r])end
function A.age(c)return a.year-(c or s()).by end
function A.alive()return A.e and not A.e.st end
local function bQ()return p.S(a.hero)==s().c end
local function aJ(j)local z=s().hist;z[#z+1]={a.year,j};if#z>6 then table.remove(z,1)end end
local function a9(e)local c=s();c.cl=G(c.cl+(e>0 and c.cl>60 and u(1,w(e*(105-c.cl)/45))or e),0,100);return e>=8 and b(' ı .')or e<=-8 and b(' ĞœPiAX~ê.')or''end
local function ax(m,e)if m.cash<e then a.err=b('øCQN@UÎ:RÜ')..a.dollars(e)..'.';return true end end
local function bb(aF,bn,c4)return u(bn,F(w(a.person.cash*aF),c4 or 20000))end
local function aD(o,aS)return t(100)<=G(aS+((a.person.stats or{})[o]or 5)*6,8,93)end
local function cc(m,aV,c1)m.mood=G((m.mood or 60)+aV,0,100);m.stress=G((m.stress or 0)+(c1 or 0),0,100)end
local function cU()local c=s();return({40,120,350,900})[c.r]end
A.lend=cU
function A.make(e,q,cI)local K=p.S(a.hero)or a.person.home
A.e={n=e,f=q and true or false,by=a.year-G(ai.age(a.person)-3+t(5),16,70),k=b4[t(4)],r=1,cl=cI,b=r(),c=K,hist={},used={}}A.next=r()+170+t(150);aJ(b('À=^Zp'))a.Past.add(b('ÀZ[@Åf')..e..'.',true)
end
local function ba(U,B,E,bo,bV)local i={}for o,h in ipairs(bo)do i[o]={h[1],function(m,k)k.v=k.v or 20;local j=h[2];if type(j)=='function'then j=j(m,k)end
if j==false then return false end
if h[4]then cc(m,h[4],h[5])end
local bF=h[3]and a9(h[3])or''
return(type(j)=='table'and v.say(j,k)or j)..bF end}end
v.add({[U]={must=bV,t=B,x=E,o=i}})end
local function fh(cI,j)return function(J,k)A.make(k.n,k.f,cI);return v.say(j,k)..' '..b('Ğ¢LIPd ÃIÅfûıSüFûıÅü.')end end
local function fd(j)return function(J,k)A.next=r()+200+t(200);return v.say(j,k)end end
v.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:? pl_god:? pl_fish:? pl_word:? pl_jail:?',208,function()return b,T,A,s,v,a,p,cc,G,t,fd,u,fh,F,a9,ax,r,ba,bb,w,aD end)
v.later('pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:? pl_last:? pl_dead:? pl_son:?',209,function()return az,b,A,s,v,a,p,t,u,F,ax,r,ba,w,aD end)
local function ae(l,L)local c=s();return v.push(l,{n=c.n,f=c.f,c=c.c,v=L,m=L and a.dollars(L)or nil})end
function A.gone()local c=A.e;if not c or c.st=='dead'then return end
c.st,c.end_='dead',a.year;A.next=r()+1100+t(700);aJ(b('Àÿ'))
a.Past.add(b('Ğ£L @Åf')..c.n..'.',true)end
function A.options()local c,m,Z=s(),a.person,{}local a7=ai.age(m)local function ag(l,e,c4)if l~=c.last and(c.used[l]or 0)<(c4 or 2)then for J=1,e do Z[#Z+1]=l end end end
ag('pl_fish',2,3);ag('pl_home',1,1);ag('pl_drink',c.r>=2 and 2 or 1);ag('pl_blood',1,1);ag('pl_alibi',a7<50 and 2 or 1,1)if not c.owe then ag('pl_money',3)end
if c.r<4 then ag('pl_show',3)end
if not c.wed and a7>=22 and a7<50 then ag('pl_wed',3,1)end
if m.cash>=60 then ag('pl_bet',2,1)end
if m.cash>=2000 or a7>=35 then ag('pl_word',1,3)end
local bi=a.Family
if bi and bi.p and bi.p.st>=2 and r()-c.b>1400 then ag('pl_love',1,1)end
if bi and bi.kids[1]and bi.kidAge(bi.kids[1])<12 then ag('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then ag('pl_foe',3,1)end
if a7>=58 then ag('pl_bench',4)end
return Z
end
local et={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function aw(m)if not m.alive or a.noEvents or v.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local c=A.e
if(T.prisonDays or 0)>0 then
if A.alive()and c.cl>=25 and(c.jail or-999)<r()-300 and t(3)==1 then c.jail=r();ae('pl_jail');aJ(b('÷è&CÒö'))end
return
end
local g=p.S(a.hero);if not g then return end
if A.left then local z=A.left;A.left=nil;v.push('pl_son',z);return end
if not c or c.st=='dead'then
if r()>=A.next and ai.age(m)>=17 and ai.age(m)<(c and 45 or 62)then
local e,q=a.Foe.somebody(nil,t(2)==1)if v.push(({'pl_rain','pl_dog','pl_tick'})[t(3)],{n=e,f=q,c=g})then A.next=r()+200 end
end
return
end
if c.st=='lost'then if r()>=A.next and(c.far or 0)<3 then c.far=(c.far or 0)+1;A.next=r()+1500;ae('pl_far',20)end;return end
if c.cl>=35 and r()-(c.aid or-999)>420 then
if m.cash<8 and not c.me then c.aid=r();ae('pl_poor',10+10*c.r);aJ(b('À^ÿIUi'));return end
if m.health<35 and c.c==g then c.aid=r();ae('pl_ill');aJ(b('Ğ‘uPEtÍXÕ&'));return end
end
if c.owe and r()>=(c.od or 0)then local e=c.owe;c.owe,c.od=nil,nil;ae(t(100)<=45+c.r*8+N(c.cl/5)and'pl_repay'or'pl_late',e);return end
if c.me and r()>=(c.md or 0)then c.md=r()+200;ae('pl_mine',c.me);return end
if r()<A.next or c.c~=g then return end
c.told=(c.told or 0)+1;A.next=r()+200+t(240)+F(c.told,18)*24
local Z=A.options();if not Z[1]then return end
local l=Z[t(#Z)]c.used[l]=(c.used[l]or 0)+1;c.last=l;if l=='pl_wed'then c.wed=a.year end
local j=et[l]if ae(l,j and bb(j[1],j[2])or nil)then aJ(H(v.defs[l].t))end
end
local function c7()local c,m=A.e,a.person
if not c or c.st=='dead'then return end
local k=A.age(c)if k>57 and t(1000)<=(k-56)*11 then
local bH=c.st
if not bH and m.alive and p.S(a.hero)==c.c and c.cl>=45 and not a.noEvents and(T.prisonDays or 0)==0 and ae('pl_last')then return end
A.gone();if not bH and m.alive then ae('pl_dead')end
return
end
if c.st then return end
if c.r<4 and t(100)<=16 then c.r=c.r+1;aJ(b('Ğ¢ ')..A.title(c));a.log(b('ı'),c.n..b(':  ')..A.title(c)..'.')elseif c.r>1 and t(100)<=7 then c.r=c.r-1;aJ(b('Ğ§Á=rÓ'))end
c.cl=u(0,c.cl-(r()-(c.did or c.b)>300 and 9 or 4)-N(c.cl/12))if c.cl>12 and c.cl<28 then a.log(b('ı'),c.n..b('*NPÁ G÷iCt yÑŠM[.'))end
if c.cl<=12 then c.st='lost';A.next=r()+1000+t(1200);aJ(b('Ğ '));a.log(b('ı'),c.n..b('ÍæCÉNGøwÉjZ[FäDEP.'));a.Past.add(b('Ğ pIÔA@Å^f')..c.n..'.')end
end
function A.heir(as)local c=A.e
A.left=A.alive()and c.cl>=35 and{n=c.n,f=c.f,m=as,v=bb(0.05,60,3000)}or nil
A.e=nil;A.next=r()+120+t(200)end
local bU=T.mercy
function T.mercy(M)local e,a6=bU(M);local c=A.e
if A.alive()and c.k=='law'and c.r>=2 and c.cl>=35 and(p.Cities()[c.c]or{}).country==M.country then e=e+4+c.r*3 end
return e,a6
end
local aL=a.Story.epitaphLine
function a.Story.epitaphLine()local j,c=aL(),A.e
if not A.alive()or c.cl<55 or a.person.alive then return j end
return(j and j..' 'or'')..b('ıæCŞéÚZ D@Åf')..c.n..'.'
end
local ct={doc={{'ÀäÖKM'},function(m,c)if m.health>=90 then return nil,b('Û eÄFAdPò ToN.')end;m.health=F(100,m.health+8+c.r*5);if c.r>=3 then a.Body.heal()end;return b('÷òLùFDòEXUFÅòBÁWOGĞ—e*zZÓ.')end},
law={{'ÀäÖKIW^'},function(m,c)local M=T.legalCase;if not M or M.helped then return nil,M and b('ÀEÑ^@SŞCS×EÁFwç].')or b('÷BPdRNFAàBÚ.')end;M.helped=1;local l=0.9-c.r*0.1;M.fine=w(M.fine*l);M.prisonDays=w(M.prisonDays*l);return b('õ@SC=AAAA~ï öVïö spË*HËHOG÷HqOÑ„ DòUó')end},
sea={{'ÀäÖzÕAVoëäè'},function(m,c)local e=w(12*c.r*c.r*(0.5+t(100)/70));m.cash=m.cash+e;return b('ÀzÕAKFYjhÅN[ëÁ TGşZWÿU&FÄÅí')..a.dollars(e)..'.'end},
stage={{'ÀäÖKÔIdWEùU'},function(m,c)local K=p.S(a.hero)or c.c;if Y.getFame(K)>=75 then return nil,b('õdq =öFBMSAä[Òo.')end;Y.addFame(K,2+c.r*2);return b('Ğ“iNrà~ZPd*L+WLöGĞ—J yLï[GĞ˜Ã]DIÄHà.')end},
}A.FAVOUR=ct
A.DO={{{'ÀHÃALPÃ'},true,nil,function(m,c)a9(9);cc(m,10,-12);local j={{'Ğ˜ò AÆÿSğGĞ£PdßOÏhy.'},{'Ğ§oZANGĞ¢LIÑwBNFyBÁ]ó'},{'÷KZFwZFM ZAHØG÷äZAäçÎFu áJ[@EK].'},{'Ğ“YVZAE&Gş&BçCKDOJ.'}};return H(j[t(#j)])end},
{{'øpÈp'},false,nil,function(m,c)a9(6);cc(m,4,-6);return b('Û*pòEK~FBKZÓIEGúN*zÁôLÕR+SöF*Ç^ YPU.')end},
{{'÷SÈKèH'},true,function()return bb(0.02,5,2000)end,function(m,c,e)a9(m.cash+e<100 and 14 or 10);return b('À~H îJ[ UÜtFEÁéXòÇINGĞ•EKDZAÆ]CÃEA&^RCèöÒHQ.')end},
{{'ÀäÖ@X'},false,nil,function(m,c)if c.me then return nil,b('ÀH@X ÿÁPÒNO.')elseif c.owe then return nil,b('ıÅWiPi@XU.')elseif c.cl<30 then return nil,b('ıÒ*HPWÙ^@ÜÉSp.')end
local e=cU();m.cash=m.cash+e;c.me,c.md=e,r()+365;a9(-3);return b('ıòOqYñïpFyPRCà~ZGøB~F')..a.dollars(e)..'.'end},
{nil,false,nil,function(m,c)if c.cl<40 then return nil,b('úÒ^*H[ÍÙÚEÅ.')elseif r()-(c.fav or-999)<180 then return nil,b('ø+ÜCäZGıÅBÉàT.')end
local j,a6=ct[c.k][2](m,c);if not j then return nil,a6 end;c.fav=r();a9(-2);return j end},{{'õLÔIX'},false,function()return s().me or 0 end,function(m,c)c.me,c.md=nil,nil;a9(8);return b('ÛPLïAEHTGõd ÓYS:RCsXSAÙ.')end},
}function A.name(o)return H(A.DO[o][1]or ct[s().k][1])end
function A.ready()return A.alive()and r()-(s().did or-99)>=14 end
function A.doit(...)return(f.F[8021]or f.cold(8021,function()return f,b,T,A,a,p,bQ,ax,r end))(...)end
local function aV(c)return c.st=='dead'and b('Nà*iÇ')or c.st and b('')or c.cl>=80 and b(' ')or c.cl>=55 and b('Ùğ@Å')or c.cl>=30 and b('e@Å')or b('YJN[')end
local function aq(...)return(f.F[8022]or f.cold(8022,function()return b,A,a,p,N,bQ,cU,u,aV,r end))(...)end
f.reg('friend',{reset=function()A.e,A.next,A.left,A.say=nil,20+t(70),nil,nil end,week_end=aw,year_end=c7,extra=function()return{e=A.e,n=A.next,l=A.left}end,
setExtra=function(E)A.e,A.next,A.left,A.say=E.e,E.n or r()+40,E.l,nil;if A.e then A.e.hist,A.e.used=A.e.hist or{},A.e.used or{}end end,deal_cards=function(aj)local c=A.e;if c then table.insert(aj,F(#aj+1,3),{b('ı: ')..c.n..' Â· '..aV(c),function()A.say=nil;a.screen='friend'end})end end,
screens={friend=aq},})
end

end