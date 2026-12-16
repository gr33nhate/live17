local z=L17
do
local b=z.V
local Q,I,v,D,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c,an=b.L,b.roll
local o,as,bK,N,at,W,ag,ab,H=b.World,b.Civic,b.Items,b.Town,b.Works,b.Politics,b.Mayor,b.Biz,b.Scene
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local t=H.dice
local d={}b.Power=d
local function a6()d.st,d.dirt,d.honor,d.next,d.know,d.fell,d.no,d.app,d.perm,d.deny,d.trail,d.deal,d.pick,d.ch,d.sack,d.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
a6()function d.epoch(f)return f and d.fell[f]or 0 end
function d.law(f)return an(o.Cities()[f].country or 1,971,10)end
function d.takes(f)local r=o.Cities()[f]if not r or r.ghost or W.mayorCid==f then return false end
local aD,aF=d.law(f),r.d and r.d.safe or 5
if aD>=8 or aF>=9 then return false end
return an(f*61+d.epoch(f),972,60)+(8-aD)*5+(8-aF)*3>=44
end
local bL={{''},{' '},{''}}function d.lawWord(f)local l=d.law(f);return E(bL[l<=3 and 1 or l<=7 and 2 or 3])end
local function aO(f,b_)local l=5+d.law(f)*3+(o.Cities()[f].d.safe or 5);return P(b_ and Q(l/2)or l,3,45)end
d.risk=aO
local function cr(f,G)local cl=at.razeMan(N.plan(f)[G])return D((o.Cities()[f].class or 1)*18+cl*2*at.wage(f)*0.35+at.anger(f,G)*7)
end
function d.price(f,g)local r=o.Cities()[f]local a=r.class or 1
local l=g.k=='chief'and 30+a*25 or g.k=='roof'and 40+a*40 or g.k=='plot'and cr(f,g.i)or g.k=='case'and D(b.EduLaw.legalCase.fine*0.8+b.EduLaw.legalCase.prisonDays*6+40)or(30+(r.class or 1)*30)*(g.f==4 and 2 or 1)+v(0,60-d.chance(f,g.f,g.b,g.d))*2
return v(20,D(l/5)*5)end
function d.take(f,G,co)local s=N.plan(f)[G]local C={k='lot',c=co}if s.t=='obj'then C.b,C.bk='bld',s.k
elseif s.t=='park'or s.t=='church'or s.t=='bank'or s.t=='club'then C.b,C.bk='bld',s.t
elseif s.t=='own'and s.o.k=='m'then C.b,C.bk='bld',tonumber(s.o.s)or s.o.s
elseif s.t=='own'and s.o.k=='clear'then C.b=nil
elseif s.t=='free'then C.b=nil
elseif N.LAND[s.t]then C.b=s.t
else return false end
at.drop(f,s)N.own[f]=N.own[f]or{}N.own[f][G]=C
N.touch();as.refresh()return true
end
function d.forSale(s)
return s.t=='obj'and as.private(s.k)end
function d.unseat(f)d.fell[f]=(d.fell[f]or 0)+1;d.no[f]=nil;if d.app and d.app.c==f then d.app=nil end end
function d.canAsk(f,G)local s=N.plan(f)[G]if W.mayorCid==f then return false end
return s.t=='obj'and not(s.k>=5 and s.k<=8 or s.k==14)or s.t=='park'or s.t=='church'or s.t=='own'and s.o.k=='m'and not s.o.w
end
function d.buyPrice(f,G)local s=N.plan(f)[G]local r=o.Cities()[f]local cj=(bK.homePrice(r)or 400)*0.06*b.Ward.land(f,G)local V,b3=N.grade(f,s.k,s.u)local b0=(s.k==13 and 1500 or s.k==21 and 4200 or 420)*(b3 and 0.4 or 0.6+V*0.05)
return D((cj+b0)/5)*5
end
function d.buy(f,G)local s,e=N.plan(f)[G],b.person
if not d.forSale(s)then return false,c('Ğ­ÆØOCÉŞØÁÒ.')end
local l=d.buyPrice(f,G)if e.cash<l then return false,c('ùCPz')..b.dollars(l-e.cash)..'.'end
return z.tx(function()e.cash=e.cash-l
b.log(c('Ğ—'),c('öÕ@EtC DZ[')..as.placeName(s.k)..', '..b.dollars(l)..'.')return d.take(f,G,l)end)end
function d.shut(f,G)local s=N.plan(f)[G]
local g=s.t=='own'and s.o
if not g or g.k~='firm'then return false end
local w,l=at.firm(g.f)if not w then return false end
return z.tx(function()if(w.acqK or 0)>0 then at.drop(f,{t='obj',k=w.acqK,u=w.acqU})end
local cu=ab.retail(w)ab.closeAndSellFirm(l)
N.own[f][G]={k='lot',b='bld',bk=cu and 19 or 13,c=N.landPrice(f,G)or 20}for n,p in pairs(N.own[f])do if p.f==w.id and p.k~='lot'then N.own[f][n]={k='lot',b='bld',bk=13,c=20}end end
N.touch()return true
end)end
local function a1(l)return l<=50 and 1 or l<=80 and 1.8 or 4 end
function d.chiefEra(f)return Q((b.year+an(f,975,4))/4)*100+d.epoch(f)*10+(d.sack[f]or 0)%10 end
function d.chief(f)return as.mayor({originId=f*23+d.chiefEra(f)%9973})end
function d.chiefTakes(f)local r=o.Cities()[f]if not r or r.ghost then return false end
local aD,aF=d.law(f),r.d and r.d.safe or 5
if aD>=9 or aF>=10 then return false end
return an(f*67+d.chiefEra(f),976,60)+(8-aD)*4+(8-aF)*3>=36
end
function d.knownChief(f)local a=d.ch[f];if a and a.e==d.chiefEra(f)and a.k then return a.k==1 end end
function d.chiefFee(f)return D((4+(o.Cities()[f].class or 1)*4)*a1(an(f*71+d.chiefEra(f),977,100)))end
function d.paid(f)return b.Street and b.Street.get().cop[f]and true or false end
function d.roofed(f)local C=d.roof[f];if C and C.e==d.epoch(f)and C.t>x()then return C.t-x()end end
local function S(g)return g.k=='chief'end
local function bA(f,g)if S(g)then return d.chiefTakes(f)end;return d.takes(f)end
local function ch(f,g)if S(g)then return d.knownChief(f)end;return d.known(f)end
local function aM(f,g,B)
if S(g)then d.ch[f]={e=d.chiefEra(f),k=B,no=d.ch[f]and d.ch[f].no}else d.know[f]={d.epoch(f),B}end
end
local function av(f,g)if S(g)then return d.chief(f)end;return as.mayor(o.Cities()[f])end
local function b5(f,g)if S(g)then local a=d.ch[f];return a and a.e==d.chiefEra(f)and a.no or-999 end;return d.no[f]or-999 end
local function bz(f,g)if S(g)then local a=d.ch[f]or{};d.ch[f]={e=d.chiefEra(f),k=a.e==d.chiefEra(f)and a.k or nil,no=x()}else d.no[f]=x()end
end
function d.need(f,g)local V=S(g)and a1(an(f*71+d.chiefEra(f),977,100))or a1(an(f*59+d.epoch(f),974,100))
return v(20,D(d.price(f,g)*V/5)*5)end
local function ca(f,g,l)return P(D(aO(f)*d.need(f,g)/v(1,l)),3,45)end
function d.offer(f,g,l)local e=b.person
if e.cash<l then return false,c('ùCPz')..b.dollars(l-e.cash)..'.'end
if x()-b5(f,g)<60 then return false,c('öf éCÔD^ABïHÀYêSCÃ wø.')end
if(g.n or 0)==0 and not b.Week.spend(60)then return false,b.err end
return z.tx(function()local al,am=av(f,g),d.need(f,g)
g.n=(g.n or 0)+1
if not bA(f,g)then
aM(f,g,0);bz(f,g)W.addFame(f,-5)if t(100)<=20+d.law(f)*5 then
b.EduLaw.openCase(f,c('À'),D(I(l,400)/2),15,7)d.msg=S(g)and al..c('ÅNwSqz@AFALİHÀyİCDòBTÑ„ZHş@AïÏÌF NÖW=Qõ.')
or al..c('WzeÕÚ DXZHöYK^øyNHş@AÜMÄIRfFÓ NÖW=Qõ.')else d.msg=al..c('&~oKpyïFLZWBf[ûÙNSHĞ˜sïIjGC +D*Èü.')end
b.log(S(g)and c('Àø')or c('ĞœÑ'),c('öİÕWCoÌ.'))return true
end
if l<am then
aM(f,g,1)if g.n>=4 or l<am*0.2 and g.n>=2 then
bz(f,g)d.msg=al..c('RDÁ[ûĞœ&RËAJ TÁeCrüHÀÃ wø&õBCÉYS.')
else
g.say=l<am*0.35 and c('ûĞ­Æp? Ğ¯WCõ üH÷BÍEuQ.')or l<am*0.7 and c('ûĞ¯ÅEHĞ“VhSCGF]eEGü.')
or c('ûÀñAJMHĞ•ÿÁ -IGü.')end
return true
end
e.cash=e.cash-l
aM(f,g,1)if g.k=='plot'then d.take(f,g.i,l)elseif g.k=='permit'then d.perm[d.key(f,g.f,g.b)]={t=x()+180,d=g.d};if d.app and d.app.c==f then d.app=nil end
elseif g.k=='case'then b.EduLaw.legalCase=nil
elseif g.k=='roof'then d.roof[f]={e=d.epoch(f),t=x()+180}elseif S(g)then local aa=b.Street.get();aa.cop[f]=d.chiefEra(f);local br=o.Cities()[f].country;aa.heat[br]=v(0,(aa.heat[br]or 0)-20)end
d.trail[#d.trail+1]={c=f,s=l,r=ca(f,g,l),w=12,h=S(g)and 1 or nil}d.msg=al..(g.k=='plot'and c('&OzÃÕ[ûĞ—ØOCoÊqoÈHşFÍYüHĞ£DãRFMCQEBLZ.')
or g.k=='permit'and c(' DKÊÉ[ûĞ­XàRWÁÈ ÃTüHĞ èOCDzLY.')or g.k=='roof'and c(' ozpTCîBÃãäzWÁ[ûĞ—wIÁ&LeüHÀXYBìäU.')
or S(g)and c(' ÛÁKyïK&Ñ„FBñA TôHĞ‘Ö ñV yRKJEéHĞ¢NIyïKÏ@ TõW=Qõ[')..b.dollars(d.chiefFee(f))..'.'
or c(' ÌDzÕäGzÁR TóHûıCQ? ùC OTàEQü.'))b.log(S(g)and c('Àø')or c('ĞœÑ'),(S(g)and c('öiàVh^ÄIWMOZÚÌø[')or c('öiàVh^ÄI ÑG['))..b.dollars(l)..'.')
return true
end)end
function d.ask(f,g)local e=b.person
if e.cash<5 then return false,c('ùéÓ$5WBÿOë')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-5
aM(f,g or{},bA(f,g or{})and 1 or 0)
return true
end)end
function d.known(f)local h=d.know[f];if h and h[1]==d.epoch(f)then return h[2]==1 end end
function d.go(g)d.deal=g;d.msg=nil;b.screen='bribe'end
local function b6()local f,g,e=o.S(b.hero),d.deal,b.person
if not f or not g or W.mayorCid==f and not S(g)or g.k=='case'and not b.EduLaw.legalCase and not d.msg then b.screen=f and'place'or'map';return end
local r=o.Cities()[f]local aK=g.back or g.k=='plot'and'town'or g.k=='permit'and'permit'or'place'b.header(c('Ğ VhğÖ&UQ'),o.title(r))local al,h=av(f,g),ch(f,g)b.card(8,72,116,124);b.Face.who(11,75,1.1,{name=al,cid=f,craftId=S(g)and 24 or 16,slot=S(g)and 71 or 70},nil)
b.bold(136,78,(S(g)and c('ùMOÚÌøA')or c('ĞœÑ '))..al,334,20)b.text(136,108,h==nil and c('Ğ‘NÁKÌFÔWC]U')or h and c('Ğ“VhİFNÁHĞ˜s DGS')or c('Ğ“VhİFtÈHşCue'),334,17)
b.text(136,134,c('ÀhãR DJ[')..d.lawWord(f),334,17)b.text(136,160,c('öæîC')..r.d.safe..'/10 Â· '..c('  ')..b.dollars(e.cash),334,17)if d.msg then
local j=b.wrap(d.msg,216,444,27)
b.btn(8,v(380,j+24),464,68,c('ş'),function()d.msg,d.deal=nil,nil;b.screen=g.k=='permit'and not g.back and'business'or aK end)b.bottom(function()d.msg,d.deal=nil,nil;b.screen=aK end)return
end
if S(g)and d.paid(f)then
b.wrap(c('ûöÁ&LeFî&SHĞRiSFSüHıõW=Qõ YK')..b.dollars(d.chiefFee(f))..'.',216,444,27)
b.btn(8,400,464,62,c('ÀNtÊPS'),function()z.tx(function()b.Street.get().cop[f]=nil;return true end)end)b.bottom(b.go(aK));return
end
local ba=g.k=='plot'and c('ùé@ Dã øQZFL&e[')..N.nameOf(f,g.i)or g.k=='case'and c('ùéÓjáIQ[')..b.lower(b.EduLaw.legalCase.charge)
or g.k=='permit'and c('ùéÓJèO[')..d.title(g.f,g.b)or g.k=='roof'and(d.roofed(f)and c('ú éCoáqzfFÿÁs[')..d.roofed(f)..c('HĞœêÓŞS')or c('ÀDILYBÉjzqWjyÈsQ'))
or c('ÀDILÌø&~oKsÃõ D*Ï[èCuÛÔF@CG')local j=b.wrap(g.say or ba..'.',208,444,24,3)local m,A=b.Odds.guess(d.need(f,g),f*83+(S(g)and 1 or 2))
j=b.wrap(m and h~=false and c('À-qrFìZ QVÕWéÓ')..b.dollars(m)..c('â€“')..b.dollars(A)..'.'or c('÷ßEy ñUFteHúO PKueEyïìFÃ MEAç.'),v(j+4,262),444,21,2)
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c('÷ .')end end end
j=v(j+6,312)if h==nil then b.btn(8,j,464,52,c('÷]MBJÊÇ2 F$5'),K(function()return d.ask(f,g)end))end
g.sum=P(g.sum or 50,5,v(5,e.cash))b.box(8,370,464,52);b.bold(16,380,b.dollars(g.sum),448,30,true)local aH=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for n=0,2 do local l=aH*({1,5,20})[n+1]b.btn(8+n*156,428,152,50,'+'..l,function()g.sum=g.sum+l end)
b.btn(8+n*156,482,152,50,'-'..l,function()g.sum=v(5,g.sum-l)end)end
b.btn(8,540,464,64,c('ÀXêå yïK')..b.dollars(g.sum),function()if(g.n or 0)>0 then K(function()return d.offer(f,g,g.sum)end)();return end
b.confirm(c('şÊİÕ?'),b.dollars(g.sum)..c('HĞ§tÈ+~TzAêzLÊLÌøõHıÆNÁFQzÁ&JFÓÿÁ AwøBÑÆêz[àB.'),K(function()return d.offer(f,g,g.sum)end),c('ş'))
end)b.wrap(c('Ğ©=á+yïKLzAU[rğßCMFr @CXìõH÷WV QVZR TóUCÁWóÊjV.'),612,444,21,4)
b.bottom(b.go(aK))end
local bQ={3,1,1,1,2}function d.key(f,w,A)return f..':'..w..':'..A end
function d.needs(w)return w==3 or w==4 or w==5 end
function d.title(w,A)return b.lower(c(ab.FORMATS[w][2],ab.FORMATS[w][3]))..', '..b.lower(ab.branchName(A))end
function d.granted(f,w,A)local u=d.perm[d.key(f,w,A)];return u and u.t>x()and u or nil end
function d.chance(f,w,A,y,aT)local r=o.Cities()[f]local a,l=r.class or 1,N.districts(r)local ay,bo=y==1 and l>1,y==l and l>1 or l==1
local az=r.d or{}local cs=(az.poor or 0)/v(1,az.pop or 1)
local cg=(az.seek or 0)/v(1,(az.seek or 0)+(az.work or 0))local O={}local function J(B,a8,aY)B=D(B);if B~=0 then O[#O+1]={B,a8,aY}end;return B end
local k=62
k=k+J(-bQ[A]*(w==3 and 6 or 11)*(ay and 1.7 or bo and 0.6 or 1)*(aT and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
k=k+J(-(a-1)*(ay and 13 or bo and 2 or 6),ay and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',ay and'the centre of a rich town'or'the town is not poor')k=k+J(I(26,cs*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')k=k+J(I(24,cg*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local a7=b.Ward.info(f,y).wealth
if l>1 then k=k+J((5-a7)*2,a7>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',a7>5 and'a rich district'or'a poor district')end
if ay and a>=2 then k=k+J(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
k=k+J(I(8,W.getFame(f)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if b.person.traits and b.person.traits.record then k=k+J(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(O,function(u,j)return math.abs(u[1])>math.abs(j[1])end)return P(k,2,97),O
end
function d.fee(f)return 8+(o.Cities()[f].class or 1)*8 end
function d.filterCost(w)return D(ab.FORMATS[w][4]*0.22)end
function d.file(f,w,A,y,aT)local e,l=b.person,d.fee(f)if d.app then return false,c('úÏğ éCJPoqõ.')end
local h=d.key(f,w,A)if(d.deny[h..':'..y]or 0)>x()then return false,c('Ğ—wIéC~TMH÷VBNÖ ')..(d.deny[h..':'..y]-x())..c('s.F^AÃ+Jy.')end
if e.cash<l then return false,c('ù ')..b.dollars(l)..'.'end
if not b.Week.spend(60)then return false,b.err end
return z.tx(function()e.cash=e.cash-l
d.app={c=f,f=w,b=A,d=y,k=aT and 1 or nil,t=x()+6+t(9)}b.log(c('Ğ‘'),c('ÀYÓŞO[')..d.title(w,A)..'.')return true
end)end
function d.answer()local m=d.app
if not m then return end
d.app=nil
local h=d.key(m.c,m.f,m.b)local a,O=d.chance(m.c,m.f,m.b,m.d,m.k)local k
if t(100)<=a then d.perm[h]={t=x()+180,d=m.d,k=m.k};k=c('Ğ èOCL@[')..d.title(m.f,m.b)..c('HşDzLY.')
else
d.deny[h..':'..m.d]=x()+60
local C;for U,u in ipairs(O)do if u[1]<0 then C=c(u[2],u[3]);break end end
k=c('ú: ')..d.title(m.f,m.b)..(C and c('HÀo][')..C or'')..'.'end
b.log(c('Ğ‘'),k)return k
end
function d.sign(f,w,A,y)
local a=d.chance(f,w,A,y)return z.tx(function()d.perm[d.key(f,w,A)]={t=x()+180,d=y}local l=4+Q(v(0,70-a)/6)W.changeApproval(f,-l);ag.susp=I(100,ag.susp+12)b.err=c('ÀYÄeHĞ“î ÑÆjU^[YuèOC-')..l..'%.'
return true
end)end
function d.settle(w,u)local r=o.Cities()[w.cid]local y=P(u and u.d or 1,1,N.districts(r))local cq=N.plan(w.cid)local k=an(w.cid*7+w.id,973,36)for U,ba in ipairs({'free','field','wood','ruin','house'})do
for n=0,35 do
local G=(y-1)*36+(k+n-1)%36+1
if cq[G].t==ba then N.own[w.cid]=N.own[w.cid]or{};N.own[w.cid][G]={k='firm',f=w.id};N.touch();return G end
end
end
end
function d.open(f,w,A)local u=d.granted(f,w,A)if not u then return false,c('ùéÓJèOC*Ø.')end
local aZ=u.k and d.filterCost(w)or 0
if b.person.cash<ab.FORMATS[w][4]+80+aZ then return false,c('ù ')..b.dollars(ab.FORMATS[w][4]+80+aZ)..'.'end
local _,p=ab.openNew(f,w,80,nil,false,A)if not _ then return false,p end
b.person.cash=b.person.cash-aZ
d.perm[d.key(f,w,A)]=nil
d.settle(ab.firms[#ab.firms],u)return true
end
local function b7()local f,g=o.S(b.hero),d.pick
local r=f and o.Cities()[f]if not r or r.ghost or not g then b.screen='business';return end
local l=N.districts(r)g.d=P(g.d or l,1,l)
local ao=ab.chosenBranch or 1
b.header(c('Ğ èOCpŞYD×'),d.title(g.f,ao))local m=d.app
if m then
b.wrap(c('ıZÄdJPoqU[')..d.title(m.f,m.b)..', '..o.title(o.Cities()[m.c])..c('Húz+NÖ ')..v(1,m.t-x())..'.',90,444,28)
if m.c==f and W.mayorCid~=f then b.btn(8,230,464,62,c('ÀàVhå ÑG'),function()d.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
b.btn(8,304,464,62,c('úÊŞO'),function()z.tx(function()d.app=nil;return true end)end)
b.bottom(b.go('business'));return
end
local u=d.granted(f,g.f,ao)if u then
b.wrap(c('Ğ èOCt[')..b.Ward.name(f,u.d or 1)..c(', ÿÁ  ')..u.t-x()..c('HşQE~GUÒR ÑZ JyFDãÚWÍEî éC~Á.')..(u.k and c(' ÀECÏiÑ„^á[ÿÁ ')..b.dollars(d.filterCost(g.f))..'.'or''),90,444,27)
b.btn(8,260,464,70,c('ú Â· ')..b.dollars(ab.FORMATS[g.f][4]+80+(u.k and d.filterCost(g.f)or 0)),function()local _,F=d.open(f,g.f,ao)if _ then b.screen='business';b.filter=1;b.navFilter=true else b.err=F end
end)b.bottom(b.go('business'));return
end
b.bold(16,76,c('Ğ“ '),448,20)local J=Q(464/l)for h=1,l do
b.btn(8+(h-1)*J,102,J-4,54,l==1 and c('Ğ£ ')or b.Ward.name(f,h),function()g.d=h end)if h==g.d then b.ink(14+(h-1)*J,148,J-16,5)end
end
b.btn(8,166,464,54,(g.k and'â— 'or'â—‹ ')..c('ÀÜåÑ„^iÇ')..b.dollars(d.filterCost(g.f)),function()g.k=not g.k end)
local a,O=d.chance(f,g.f,ao,g.d,g.k)b.bar(236,c('Ğ¨'),a,100)local j=280
for h=1,I(5,#O)do b.bold(16,j,(O[h][1]>0 and'+'or'')..O[h][1],60,19);b.text(80,j,c(O[h][2],O[h][3]),384,19);j=j+28 end
j=432
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c('÷ .')end end end
b.btn(8,j,464,62,c('ÀYÊŞOCÇ1 F')..b.dollars(d.fee(f)),K(function()return d.file(f,g.f,ao,g.d,g.k)end))if W.mayorCid==f then
b.btn(8,j+72,464,62,c('ÀYÄÊËZ&'),function()
b.confirm(c('ÀYÄÊËZ&?'),c('Ğ‘DGFÓî SFT ÑRØÁKAHĞ£ÁKYuèOFAÑ êzjİdè.'),function()d.sign(f,g.f,ao,g.d)end,c('À'))
end)else b.btn(8,j+72,464,62,c('ÀàVhå ÑG'),function()d.go({k='permit',f=g.f,b=ao,d=g.d})end)end
b.wrap(c('úzoÁKNÖ YÏ-C=QHÀÎC~TBêÓÔJIÃ+Jy ^AÃõ ~JFBwILŞVÊVBNÖsBwø.'),j+148,444,23,4)
b.bottom(b.go('business'))end
function d.clerk()local n=b.Jobs and b.Jobs.current;return n and n.craftId==16 and n or nil end
function d.office()return W.mayorCid>0 and'mayor'or d.clerk()and'clerk'or nil end
function d.dirty()return d.st=='take'end
local function bk(B)if W.mayorCid>0 then ag.susp=P(ag.susp+B,0,100)else d.dirt=P(d.dirt+B,0,100)end end
H.ext.dirt=function(U,B)bk(B);return B>0 and c('ú ÑZ àKP.')or nil end
H.ext.honor=function(U,B)d.honor=d.honor+B end
H.ext.pay=function(U,B)local n=d.clerk();if n then n.weeklyPay=D(n.weeklyPay*(1+B/100));return c('Ğ– +')..B..'%.'end end
H.add({g_permit={t={'úN=I hh'},x={'Ğ¥ó w^AÁK UõW=QõH÷ÍYdyÅoÁ& hZHĞ¢hKÁ+AS.'},
o={{{'ö '},{cash=45,dirt=14,honor=-3},{'Ğ‘B]fIJHırB hCÉEVr.'}},{{'öÊğÖ hì'},{fame=3,honor=2,energy=-5},{'ú JDNdAhKÑŠQ&ËFEptOøë'}},
{{'ÀDIÁFTR'},{honor=1,stress=2},{'Ğ‘BÔBNÖW=QõHĞ¢hK ZRr@ALMAÃZ ~Q.'}}}},g_land={t={'ıJ]dT'},x={'ÙDGÿÅGKSÊïÅDÁHùBTCdÑàEPKYe+ñçHöÅCK$90.'},
o={{{'ÀÜåñÕ'},{cash=90,dirt=24,fame=-3,honor=-4},{'öwe&TAÖÌH÷ìo&æU+NIDS.'}},{{'ötAQEpuJO'},{fame=6,honor=3,stress=6},{'ÀoòFØCXH÷ï ÜMÒ&G.'}}}},
g_nephew={t={'À'},x={'ùMOÅGKİIpJ~ÅrOTHÀrO zDUIAßCOÍEÉáqU.'},o={{{'ö'},{dirt=6,pay=4,stress=3},{'ú&DK HĞÕDíËFVhSFèJ].'}},
{{'Ğ£DGåtÈ+Ñj@'},{honor=2,fame=2,stress=5},{'Àu=^Bí ÙèHÀrO&DÏ R=FÓ qOr.'}}}},g_folder={t={'Ğ§é+DX'},x={'öiÄMAèAA]ò&Î=BETóU&Äã[Ñ„Ë^FFPHöBÑ„Ë^dêCtFŞWÁ DKûLíÉNÁü.'},
o={{{'útAÄãÅGÕGÃ'},function(e,m)d.honor=d.honor+4;local a=m.c or o.S(b.hero);if a and W.mayorCid~=a and d.takes(a)and t(2)==1 then d.ousted(a);return c('À~ÏòBOÕäÔÏòÑJHöæîCV+ÑH')..H.fx(e,{fame=10,stress=10},m)end;return H.fx(e,{fame=6,stress=10},m)end,{'÷Î= NIKsÃZ TóUHĞ¢Ë èÁT.'}},
{{'ÀŞåXõ'},{cash=70,dirt=20,honor=-4},{'ÀGR+Ñ„Ë^AÄJ^A~UÕHÀñN JÔ.'}},{{'ÀXêåpt'},{stress=7},{'÷èAiìäÉ]Ì.'}}}},
g_black={t={'ÀÄEÖÚÄ'},x={'ûĞœRÁ ]rÅEq TH$80RsEÅÃØF]C]õKÜMÈüHÀP]dóíÖğiûü.'},
o={{{'ÀXêå@As'},{cash=-80,stress=6},{'Ğ§NÖs@IsCMBJÄTHÀhñÈCõ.'}},{{'ù '},{dirt=15,stress=10},{'ÀÄEEÔHĞ¢Ë ÍELíSõ.'}},
{{'ÀVOdAïÏID'},function(e,m)if e.cash<120 then b.err=c('ù $120.');return false end;bk(-60);d.honor=0;return H.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{'öf ~ÃMAN=RrAAŞD^H÷ÊDMEÍë'}}}},
g_pie={t={'ÀGWBLãyO'},x={'ı-ÆÜ^ÅG& jÄ[ûöiNÔFÆÉüHÙÄÕÚÄMBdÌø.'},
o={{{'Ğ Qå ~QZ'},{mood=12,stress=-8,fame=4},{'ÀG& TDHúQRNÔCBY jXM.'}},{{'öNÏ[LØAjèÿ@'},{honor=3,fame=2,mood=-4},{'Ğ£ÌøBuQfFLZ jqMBÿÁğßë'}}}},
})local bg={'g_permit','g_land','g_nephew','g_folder'}function d.ousted(f)d.fell[f]=d.epoch(f)+1
b.log(c('÷'),c('ĞœÑBòBİç[')..o.title(o.Cities()[f])..c('HùV+Ñ[')..as.mayor(o.Cities()[f])..'.')
end
local bh={{'honest',{'Ğ§'},{'ùAhVFAyïVHĞ R AwøBoíAteDFÑÃ JDÁKYuèOFDáC=ijqõÒ.'}},
{'mid',{'ıÚSÒ'},{'÷ËAÉŞSFÓèUCT+JÅEt.'}},{'take',{'Ğ‘'},{'ıõW=QõWwK@FÓJDÁKo èFBAßOHĞœÑ êz~İIADeCØOë'}},
}function d.income(f)local a,n=o.Cities()[f].class or 1,d.clerk();return W.mayorCid==f and 20+a*15 or 4+a*3+(n and n.tier or 1)*4 end
local function b8()local s=d.office()if not s then b.screen='deals';return end
local f=s=='mayor'and W.mayorCid or d.clerk().cid
b.header(c('ıR&éS'),s=='mayor'and c(' Ñ')or d.clerk().posTitle)local j=78
for U,k in ipairs(bh)do
b.card(8,j,464,124,function()z.tx(function()d.st=k[1];return true end)end)if d.st==k[1]then b.box(11,j+3,458,118)end
b.bold(20,j+10,(d.st==k[1]and'â— 'or'â—‹ ')..E(k[2])..(k[1]=='take'and' Â· +'..b.dollars(d.income(f))..c('/')or''),430,21)b.wrap(E(k[3]),j+42,432,23,3)j=j+134
end
local y=s=='mayor'and ag.susp or d.dirt
b.bar(j+6,c('÷'),y,100)b.wrap((d.st=='honest'and s=='clerk'and c('şEoA=Q[')..v(1,12-d.honor)..'. 'or'')
..c('ÀhãR DJ[')..d.lawWord(f)..c('HĞ§r y DGFrğDèC]YK=.'),j+46,444,24,3)b.bottom(b.go('deals'))end
local function aI(e,L)local function ah(k)if L and not L.stopReason then L.stopReason=k end end
for h=#d.trail,1,-1 do
local A=d.trail[h]A.w=A.w-1
if t(1000)<=A.r*10/12 then
table.remove(d.trail,h)if A.h then d.sack[A.c]=(d.sack[A.c]or 0)+1;b.Street.get().cop[A.c]=nil;b.log(c('÷'),c('ùMOíLÌøAòBİç[')..o.title(o.Cities()[A.c])..'.')
elseif W.mayorCid~=A.c then d.ousted(A.c)end
b.EduLaw.openCase(A.c,c('ş '),A.s,20,7)ah(A.h and c('öİíÛ:WMOíLÌøAÌFf ÁK.')or c('öİíÛ[ÑBÌFf ÁK.'))
elseif A.w<=0 then table.remove(d.trail,h)end
end
local aU=b.Street.get().cop
for a,p in pairs(aU)do
local bu=d.chiefEra(a)if p==true then aU[a]=bu elseif p~=bu then aU[a]=nil;b.log(c('Àø'),o.title(o.Cities()[a])..c(':WVWMOÚÌøF')..d.chief(a)..c('Hú Dá yïì yWC]U.'))end
end
for a,C in pairs(d.roof)do if C.t<=x()or C.e~=d.epoch(a)then d.roof[a]=nil end end
for h,u in pairs(d.perm)do if u.t<=x()then d.perm[h]=nil end end
for h,y in pairs(d.deny)do if y<=x()then d.deny[h]=nil end end
local s=d.office()if not s then d.dirt=v(0,d.dirt-1);d.honor=0;return end
local f=s=='mayor'and W.mayorCid or d.clerk().cid
local cw=0.5+d.law(f)/10
if d.st=='take'then
local l=d.income(f)e.cash=e.cash+l;if L then L.earned=(L.earned or 0)+l end
d.honor=0
if s=='mayor'then ag.susp,ag.took=I(100,ag.susp+3),ag.took+l else d.dirt=I(100,d.dirt+3)end
elseif d.st=='honest'then
d.honor=d.honor+1
if s=='mayor'then ag.susp=v(0,ag.susp-1);if d.honor%2==0 then W.changeApproval(f,1)end
else
d.dirt=v(0,d.dirt-2)if d.honor>=12 then
d.honor=0;local n=d.clerk();n.weeklyPay=D(n.weeklyPay*1.06);W.addFame(f,4)
b.log(c('÷'),c('Ğ—BtÏõ&éÅo^AMVô[')..b.dollars(n.weeklyPay)..c('RW=Qõ.'))end
end
else d.dirt=v(0,d.dirt-1)end
if s=='clerk'and d.dirt>8 and t(1000)<=d.dirt*2.2*cw then
b.EduLaw.openCase(f,c('ö'),60+d.dirt*2,30,7)b.Jobs.quit();d.dirt=0
ah(c('ÀGïí]B=Rİã:RiX@F]]@&.'))return
end
if x()>=d.next and o.S(b.hero)==f then
local y=s=='mayor'and ag.susp or d.dirt
local h=y>=22 and t(2)==1 and'g_black'or d.st=='honest'and t(4)==1 and'g_pie'or bg[t(#bg)]if h~=d.last and H.push(h,{c=f})then d.last=h;d.next=x()+18+t(16)end
end
end
local function aV(e,L)if d.app and x()>=d.app.t then local k=d.answer();if L and k and not L.stopReason then L.stopReason=k end end
end
local bf={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}z.reg('power',{reset=function()a6();d.last=nil end,week_end=aI,day_step=aV,extra=function()local u={};for U,h in ipairs(bf)do u[h]=d[h]end;return u end,
setExtra=function(u)a6();for U,h in ipairs(bf)do if u[h]~=nil then d[h]=u[h]end end end,deal_cards=function(ad)if d.app then ad[#ad+1]={c('Ğ èO[~z+NÖ ')..v(1,d.app.t-x()),function()d.pick={f=d.app.f,d=d.app.d};b.screen='permit'end}end
local s=d.office()if s then local k;for U,p in ipairs(bh)do if p[1]==d.st then k=E(p[2])end end;ad[#ad+1]={c('÷: ')..b.lower(k),b.go('stance')}end
local a3=b.EduLaw.legalCase
if a3 and o.S(b.hero)==a3.cid and W.mayorCid~=a3.cid then ad[#ad+1]={c('Ğ—ËİIQENÖ ÑJ'),function()d.go({k='case'})end}end
end,screens={bribe=b6,permit=b7,stance=b8},})
end
do
local b=z.V
local Q,I,v,D,P=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local c=b.L
local o,T,H,aw=b.World,b.Hero,b.Scene,b.EduLaw
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local t=H.dice
local Z=12345
local function aj(aG)Z=Z%44488*48271-Z//44488*3399;if Z<=0 then Z=Z+2147483647 end;Z=Z-(b.hr or 1)%100003;if Z<=0 then Z=Z+2147483646 end;return Z/2147483647*100<aG end
local q={next=40,seen={},msg=nil}
b.Body=q
function q.die(aS,aN)local e=b.person
if not e or not e.alive then return end
e.alive,e.health,e.deathCause,e.deathNote=false,0,aS,aN
aw.checkDeathBio()end
local af={heart={{'Ğ‘ßeCNø'},{'YTFØKæÃ'},1.2,25,nil,{'TòAè'}},
tb={{'Ğ¢Á'},{'TQFÅEJ'},2,40,nil,{' Á'}},ulcer={{'Ğ¯ '},{' ÿ'},1.6,45,true,{'ø'}},
tumor={{'ú'},{'UCÖÅoÈ'},4,80,true,{'ø'}},sugar={{'ş'},{'BAÛÜ'},2.6,22,nil,{'XiAU'}},
back={{'Ğ‘ß]&]'},{'GWCJàÏÒ'},0,15,nil,{'  '}},}q.AIL=af
local bO={'heart','tb','ulcer','tumor','sugar','back'}local bS={{''},{''},{'Á'}}
function q.yearly(e,h)local m,r=T.age(e),o.city(b.hero)local y=r and r.d or{}local aa,n=e.stress or 0,b.Jobs and b.Jobs.current
if h=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+aa/60)elseif h=='tb'then return(b.year<1950 and 1.1 or 0.25)*((y.clean or 5)<=4 and 1.6 or 1)*(e.housing=='none'and 3 or 1)*(T.trait(e,'lungs')and 2 or 1)*((e.satiety or 60)<35 and 1.6 or 1)
elseif h=='ulcer'then return 0.9*(aa>50 and 2.5 or 1)*((e.satiety or 60)<40 and 2 or 1)elseif h=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((y.clean or 5)<=3 and 1.5 or 1)elseif h=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(n and n.load==3 and 2.5 or 0)end
end
function q.odds(h,k)local j=b.year
if h=='heart'then return 0,j<1950 and 65 or j<1980 and 80 or 93,0
elseif h=='tb'then if j<1946 then return 34-k*6,45,0 end;return 96-k*4,4,0
elseif h=='ulcer'then return j<1945 and 80 or 93,10,j<1930 and 6 or j<1945 and 3 or 1
elseif h=='tumor'then return P(D(50+(j-1930)*0.5-k*14),8,85),12,(j<1945 and 6 or 2)+k
elseif h=='sugar'then return 0,j<1923 and 35 or 95,0
else return 10,80,0 end
end
function q.find(e,h)for G,p in ipairs(e.ail or{})do if p.k==h then return p,G end end end
local function ap(p)return(p.h or 0)>x()end
function q.catch(e,h)e.ail=e.ail or{};if not q.find(e,h)then e.ail[#e.ail+1]={k=h,s=1};b.dirty=true end end
function q.treat(h)local e,f=b.person,o.S(b.hero)local p,G=q.find(e,h)if not p or not f then return false end
if ap(p)then return false,c('Ğ›OCÿÁsDU.')end
local aa,aE=aw.localClinicState(f)if aa~='open'then return false,aE end
local l=q.price(h,p.s)if e.cash<l then return false,c('ù ')..b.dollars(l)..'.'end
if not b.Week.spend(240)then return false,b.err end
return z.tx(function()e.cash=e.cash-l
local bm,ce,b4=q.odds(h,p.s)local C=t(100)if C<=b4 then q.die(h,c('úJødBAfHĞ¥Ã&QMRÁFÆà.'));return true end
if af[h][5]then e.energy=v(5,e.energy-40)end
local g=t(100)if g<=bm then table.remove(e.ail,G);q.msg=E(af[h][1])..c(': .')elseif g<=bm+ce then p.h=x()+182;p.s=v(1,p.s-1);q.msg=E(af[h][1])..c('[XÖISÛHĞ§NÖÚYBOC]ELhS.')
else p.f=x();q.msg=E(af[h][1])..c(':WCLàHĞœêÓLŞVÊÿÁ J.')end
b.log(c('Ğ‘ø'),q.msg)return true
end)end
function q.price(h,k)return D(af[h][4]*(0.7+k*0.3))end
function q.exam()
local e,f=b.person,o.S(b.hero)if not f then return false,c('öJAtIßEæ*Ø.')end
local aa,aE=aw.localClinicState(f)if aa~='open'then return false,aE end
if e.cash<8 then return false,c('ú  $8.')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-8;e.exam=x()local l=0
for U,p in ipairs(e.ail or{})do if not p.v then l=l+1;p.v=1 end end
q.msg=l>0 and c('öJW^dA-ÆjÄMHùòXÖFE~*RWCM.')or c('öJÚMFLDMäTM[ûĞ“Y@üHùVàEÉ]Ì.')
return true
end)end
local ax={leg={{'÷Zô]Wà'},7,2},arm={{'÷Zô]dÃT'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“TdJ]'},3,1},ribs={{'÷ZôÈCÁJ'},4,1},
}function q.hurt(e,h,O)local y=ax[h]if e.inj and e.inj.w>=y[2]then return end
e.inj={k=h,w=y[2]}e.health=v(8,e.health-8*y[3]);e.energy=v(5,e.energy-20)b.log(c('Ğ¢'),E(y[1])..'. '..(O or''))return E(y[1])..'. '..(O or'')end
function q.heal()
local e,f=b.person,o.S(b.hero)local g=e.inj
if not g or g.c then return false,c('Ğ¢J éCP.')end
if not f then return false,c('öJAtIßEæ*Ø.')end
local aa,aE=aw.localClinicState(f)
if aa~='open'then return false,aE end
if e.cash<12 then return false,c('ù $12.')end
if not b.Week.spend(120)then return false,b.err end
return z.tx(function()e.cash=e.cash-12;g.c=1;g.w=v(1,math.ceil(g.w*0.6));q.msg=c('ùMê^AäóHÙÁKDèCAÖ ÎêO.');return true end)
end
local function bY(e,L)local ah
local a4=L and L.loadToday
local bC=(e.energy or 50)<30 and 1.6 or 1
local n=b.Jobs and b.Jobs.current
if a4 and a4>=2 and n and aj((a4==3 and 0.1 or 0.035)*bC*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if t(100)<=4 then return q.die('work',c('÷ìeWCÜôV^AVrH÷@ ~D^AZ.'))end
ah=q.hurt(e,({'arm','cut','burn','leg','ribs'})[t(5)],c('÷^ÎIp@HĞ¦&uJRË ')..b.dollars(n.weeklyPay)..'.')
e.cash=e.cash+n.weeklyPay
end
local F,r=b.current(),o.city(b.hero)if(F==12 or F<=2)and b.heat(b.hero)<=2 and aj(0.03*bC*(T.age(e)>60 and 2.5 or 1))then
ah=q.hurt(e,t(2)==1 and'leg'or'arm',c('Ğ“XXÁFáøFAD@ç.'))
end
if not b.Street and r and not r.ghost and r.d and r.d.safe<=4 and aj(0.02*(5-r.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if t(100)<=3 then return q.die('crime',c('Ğ¢ÁÈ+NãF×CtÈH÷UQAOÍEÉQ.'))end
local l=I(e.cash,10+Q(e.cash*0.15));if l>120 then l=120 end
e.cash=e.cash-l
ah=q.hurt(e,t(2)==1 and'ribs'or'head',c('öf ^AAjJò')..b.dollars(l)..'.')end
if aj(0.0006)then
local k=({{'ĞœXOdØ^BsN×HÀYsNZğòÔ.'},{'÷ áAM&Î+Õã ØHĞœ.'},{'Ğ£õFMPFŞYH÷Î=ALZÅGï^A×.'},{'ÀIjáòÌZ JeFÅoÁREë'}})[t(4)]
return q.die('luck',E(k))end
return ah
end
function q.road(cf)local e=b.person
if not e or not e.alive or b.noEvents then return end
if aj(cf*0.012*(b.year<1960 and 1.3 or 1))then
if t(100)<=14 then q.die('crash',c('ĞœãJd*FDèÈ+ÃVHĞ§fiÜôV^ÄI 16:40.'));return end
b.err=q.hurt(e,({'ribs','head','leg','arm'})[t(4)],c('ĞqodE*ë'))end
end
function q.ageRisk(e)local m=T.age(e)return m<50 and 0 or I(60,1.5*1.1^(m-55)*(1.7-(e.health or 80)/130))end
function q.risk(e)local O,k={},0
local function J(l,a8,aY)if l>=0.1 then k=k+l;O[#O+1]={l,c(a8,aY)}end end
J(q.ageRisk(e),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')for U,p in ipairs(e.ail or{})do
if p.v or p.s>=2 then local y=af[p.k];if y[3]>0 and not ap(p)then J(p.s==3 and I(90,y[3]*40)or p.s==2 and y[3]*9 or y[3]*2.5,b.lower(E(y[1])),b.lower(E(y[1])))end end
end
local n,r=b.Jobs and b.Jobs.current,o.city(b.hero)if n and(n.load or 1)>=2 then J((n.load==3 and 1 or 0.35)*(b.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(e.health or 80)<40 then J((40-e.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(e.illness or 0)>=2 then J(e.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(e.satiety or 60)<20 then J(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if e.housing=='none'and not e.tent then J(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if r and r.d and r.d.safe and r.d.safe<=4 then J((5-r.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
J(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(O,function(u,j)return u[1]>j[1]end)return I(99,k),O
end
local function aV(e,L)if not e.alive then return end
if e.inj then e.energy=v(0,e.energy-5*ax[e.inj.k][3])end
for U,p in ipairs(e.ail or{})do if p.s>=2 and not ap(p)then e.energy=v(0,e.energy-(p.s==3 and 10 or 4))end end
if b.noEvents then return end
local k=bY(e,L)if k and L and not L.stopReason then L.stopReason=k end
end
local bI={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function aI(e,L)if not e.alive then return end
local function ah(k)b.log(c('Ğ—'),k);if L and not L.stopReason then L.stopReason=k end end
local g=e.inj
if g then
if not g.c and(g.k=='cut'or g.k=='burn')and aj(b.year<1943 and 14 or 6)and(e.illness or 0)<2 then e.illness=2;ah(c('Ğ pÎM^fHùé@RJ.'))end
g.w=g.w-1
if g.w<=0 then
e.inj=nil
if not g.c and(g.k=='leg'or g.k=='arm')and t(100)<=30 then
local l=g.k=='leg'and 2 or 3;e.stats[l]=v(1,e.stats[l]-1)ah(E(ax[g.k][1])..c(':&GÎIo×H')..T.statNames()[l]..' -1.')else ah(E(ax[g.k][1])..c(': .'))end
end
end
if b.noEvents then return end
if aj(q.ageRisk(e)/52)then
return q.die(T.age(e)>=65 and'age'or'heart',T.age(e)>=65 and c('öEF&×+LDQHùBDXCÜMÒW=S+.')or c('÷NøCÜôV^ÎIpYFL=AueE.'))
end
for U,h in ipairs(bO)do if not q.find(e,h)and aj(q.yearly(e,h)/52)then q.catch(e,h)end end
for U,p in ipairs(e.ail or{})do
local y=af[p.k]if ap(p)then
elseif p.s==3 then
e.health=v(5,e.health-1)if y[3]>0 and aj(y[3])then return q.die(p.k,c('Ğ‘XÖIBßCfFÓ@Ëe.'))end
elseif aj(p.k=='tumor'and 4 or 1.3)then
p.s=p.s+1;p.v=1
ah(E(y[1])..': '..E(y[2])..'. '..(p.s==3 and c('Ğ­ÆéCfÓdO.')or c('÷KLTPÒRJ.')))end
end
if x()>=q.next and o.S(b.hero)then
local M=q.find(e,'heart')local aC={}for U,h in ipairs(bI)do if h=='b_side'and not q.seen[h]and t(4)==1 or h~='b_side'and(not q.seen[h]or x()-q.seen[h]>900)then aC[#aC+1]=h end end
local h=M and M.s>=2 and not ap(M)and t(3)==1 and'b_heart'or aC[1]and aC[t(#aC)]
if h=='b_heart'and not M and(T.age(e)<48 or t(3)>1)then h=nil end
if not h then q.next=x()+60 elseif H.push(h,{c=o.S(b.hero)})then q.seen[h]=x();q.next=x()+80+t(110)end
end
end
local function aL(m)local aa=m.c and aw.localClinicState(m.c);return aa=='open'end
local function ak(a5,aS,aN,X,bB)return function(e,m)local l=type(a5)=='function'and a5(e,m)or a5
if t(100)<=l then q.die(aS,E(aN));return E(aN)end
return H.fx(e,type(X)=='function'and X(e,m)or X,m)..(bB and' '..E(bB)or'')end
end
local function cy(h)return function(e)return q.hurt(e,h)or''end end
H.ext.hurt=function(e,B)return q.hurt(e,B)end
H.add({b_side={t={'ıXzJq'},x={'ùñõÅGÏÄ:&JBO ~BÆ×Hı Ãæ×IDMğßë'},
o={{{'öğßOøFf CÇ$30'},function(e,m)if e.cash<30 and aL(m)then e.cash=0 elseif e.cash>=30 then e.cash=e.cash-30 end
local l=aL(m)and(b.year<1945 and 3 or 1)or 12
if t(100)<=l then q.die('side',c('şEJøAÉP^Ef.'));return''end
e.energy=20;return H.fx(e,{health=-6,stress=6},m)..(aL(m)and c(' Ğ@øSHĞ¥ÃÚTM ÍEğôCA=ê^ jJ.')or c(' Ğ‘ßOøiZWUFÖM Ñ„QNWBÕyZ DXHÀVÖ.'))end},
{{'Ğ“QíANO'},ak(30,'side',{'Ğ“QÕWB@øKÉÛHĞ­Æ]õKFÆŞVMFGCFÆŞVM.'},{health=-20,stress=8},{'úD^HöJALZWMAÑÆZäLŞ^AßCìWCQP.'})}}},
b_heart={t={'Ğ¢tIæÃ'},x={'ùBtOøCÃ DMErsPHĞ›qdÃíéFN^BYKO.'},o={{{'÷tIAÊpLÿIÇ$20'},function(e,m)e.cash=v(0,e.cash-20);if t(100)<=(aL(m)and(b.year<1960 and 8 or 4)or 18)then q.die('heart',c('ÀZÿIMBEtOøHùCuMBYó Ñì.'));return''end;q.catch(e,'heart');local p=q.find(e,'heart');p.v=1;return H.fx(e,{health=-18,stress=5},m)..c(' úTMH÷NøCNI]ENIAS.')end},
{{'şAEqá'},ak(28,'heart',{'ıõWò jFéCLÁÏ.'},function(e)q.catch(e,'heart');q.find(e,'heart').v=1;return{health=-25}end,{'şòAÍÌHĞ£GRÁğENFÓ.'})}}},
b_gas={t={'÷JÈ+j'},x={'ö ÕÉzÆòZFÆòÎ=ç&LHĞ¢reFL Ã&ç.'},o={{{'ÀÎUå'},ak(14,'fire',{'Ğ­ÆWC.'},{hurt='burn',stress=8},{'Ğ­ÆWCVr&HĞ‘G+LíU.'})},
{{'úáIãÓAÔ'},{stress=3,fame=2},{'úTMÎFH÷Î= uQÒFÓCì.'}}}},b_river={t={'ıo& èç'},x={'ĞœMíŞM^dL YñÈ+ÜHùG DKAVUUHöYBXY].'},
o={{{'À'},ak(function(e)return v(2,12-e.stats[2]-Q(e.energy/20))end,'river',{'ĞœMÕRRXÏòpÜçH÷ËAÉÔJÄHĞ•E]VKLZR @rFïFÍE].'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœÊMA=QõWÎ^BqÅG.'})},
{{'ıÏIïÁÕ'},{fame=5,mood=5,energy=-8},{'öNÁíXUQB UÍEJjHĞ¥P^.'}},{{'ÀÊG'},{fame=-3,mood=-8},{'öiAtIGHöìÿ^ á.'}}}},
b_mush={t={'Ğ‘QFèç'},x={'÷Î=ÅoÁ hÏæoVHúóÚSQÓJÔHûĞ¯ ìçCõ IrüFTM&Î=F~*sqøP.'},
o={{{'ÀêåÁ'},ak(7,'food',{'÷Î=B~TM[r JÔ+oWCÜMÒ.'},function(e)if t(3)==1 then e.illness=v(e.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷ TREjPQeHÀñAE.'})},
{{'ıJÔRGS'},{satiety=22,mood=5},{'÷Î= qSQÓLÃ^ÅMør RÄT.'}}}},b_dog={t={'Ğ§é&uT'},x={'÷uíÅ@WBhCÕ^Bf BeäBEQËHĞ pM@T.'},
o={{{'Ğ£XR ×KÇ$15'},function(e,m)if e.cash<15 then b.err=c('ùéÓ$15HĞœêÓ~diŞ.');return false end;return H.fx(e,{cash=-15,energy=-10,stress=5},m)end,{'÷* XVH÷uÕRiNI]ÁCMíANÔÅNYSCÌø.'}},
{{'ÀGIAj'},ak(9,'rabies',{'Ğ§NÖ wøRiÄMÄIDTpYHĞ‘ELe.'},{hurt='cut'},{'÷uíŞDEQBHĞ‘qU.'})}}},
b_roof={t={'ı Á'},x={'ızGÓpLÕHĞ›tOøBtFêIÿÁ ÁFDNÅoÁK Uï.'},o={{{'Ğ—MÖIËZ'},ak(function(e)return v(1,5-Q(e.stats[3]/2))end,'fall',{'ıáRiLOÌH÷RQ *CLÑŠÁ.'},function(e)return t(12)>e.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'ÀYDåì'},{mood=-3},{'ı Ã ì&JsCÑ„O.'}}}},b_bone={t={'Ğ ]dÜ'},x={'ú=FÿTFAÃWAÏFATPH÷Î=AEDXÅGXõKLåELYë'},
o={{{'÷ÊEDX'},ak(1,'bone',{'úÚYCL^AÿÁ ÏHÀ~Z jU^.'},{health=-5,stress=6},{'ÀV uRf&jAìFÆÜIUQBæJÑ„ó.'})},
{{'ÙtIZ'},ak(5,'bone',{'Ğ¥ ÜAÉLàFq êë'},{health=-9,satiety=5},{'ÀGHĞ©ÕR& ÚWCqUë'})}}},
})local function aX()local e=b.person
local C,O=q.risk(e)b.header(c('Ğ—'),b.years(T.age(e))..c(' Â·Å=Q *d')..T.healthCap(e))b.bar(76,c('Ğ—'),e.health,100)b.bold(16,108,c('Ğ Ä NUIBY[')..(C<1 and'<1'or tostring(D(C)))..'%',448,22)
local k=''for h=1,I(4,#O)do k=k..(h>1 and', 'or'')..O[h][2]..' '..(O[h][1]<1 and'<1'or tostring(D(O[h][1])))end
local j=b.wrap(c('Ğ˜ ÍEÛqUÒ[')..k..'.',138,444,22,2)+6
b.line(14,j,466,j);j=j+8
local function K(aB)return function()local _,F=aB();if not _ then b.err=F or c('÷ .')else b.err=q.msg end;q.msg=nil end end
if(e.illness or 0)>0 then
b.card(8,j,464,58,b.go('clinic'));b.bold(18,j+6,T.illName(e.illness),420,19);b.text(18,j+32,c('ŞDB^A:RJ ^ATD×'),420,16);b.bold(446,j+12,'â€º',22,26);j=j+64
end
if e.inj then
b.card(8,j,464,58);b.bold(18,j+6,E(ax[e.inj.k][1]),300,19);b.text(18,j+32,c('jÁKNÖW=Q[')..e.inj.w..(e.inj.c and c(' Â· ')or''),310,16)if not e.inj.c then b.btn(344,j+6,122,46,c('Ğ“ Â· $12'),K(q.heal))end
j=j+64
end
local av=0
for U,p in ipairs(e.ail or{})do
if(p.v or p.s>=2)and j<540 then
av=av+1
b.card(8,j,464,58);b.bold(18,j+6,E(af[p.k][1])..' Â· '..E(bS[p.s]),320,18)b.text(18,j+32,ap(p)and c('SÛFÿÁs[')..p.h-x()or E(af[p.k][2]),320,16)
if not ap(p)then
b.btn(344,j+6,122,46,c('Ğ›'),function()local a,M,y=q.odds(p.k,p.s)b.confirm(E(af[p.k][1]),b.upper(E(af[p.k][6]))..', '..b.dollars(q.price(p.k,p.s))..c('HöKVr[')..a..c('%FzpLY[')..I(100-a,M)..'%'..(y>0 and c('HĞ Ä NUIpDX[')..y..'%'or'')..'.',K(function()return q.treat(p.k)end),c('Ğ›'))
end)end
j=j+64
end
end
if av==0 and not e.inj and(e.illness or 0)==0 then j=b.wrap(c('öiOÍEÉDUHĞ­Æ*FÓ~hCXÖA]MBXP[JRæY DKŞAÎ~.'),j+6,444,24)+8 end
b.btn(8,610,228,62,c('ú Â· 2 , $8'),K(q.exam))b.btn(244,610,228,62,c('Ğ‘ø'),b.go('clinic'))if e.exam then b.text(16,582,c('ÀÎ=O+Î~sWj[')..x()-e.exam,448,17)end
b.bottom(function()b.open('hero',1)end)end
z.reg('body',{reset=function()q.next,q.seen,q.msg=40,{},nil end,day_step=aV,week_end=aI,extra=function()return{n=q.next,l=q.seen,r=Z}end,setExtra=function(u)q.next,q.seen,q.msg=u.n or x()+20,type(u.l)=='table'and u.l or{},nil;Z=u.r or Z end,
screens={body=aX},})
end
do
local b=z.V
local v,I,D,P=z.math.max,z.math.min,z.math.round,z.math.clamp
local c=b.L
local o,T,H=b.World,b.Hero,b.Scene
local t=H.dice
local function x()return b.elapsed or 0 end
local R={next=12,seen={}}b.Days=R
local function K(l,cc,bZ,cd,b1)
return function(e,m)local n=b.Jobs and b.Jobs.current
local B=l==0 and 3+T.craftLevel(e,n and n.craftId or 3)/12 or e.stats[l]local _=t(11)<=B+1
local r=_ and cd or b1
return c(r[1],r[2])..' '..H.fx(e,_ and cc or bZ,m)end
end
H.ext.skl=function(e,B)local n=b.Jobs and b.Jobs.current;if n then T.gainCraft(e,n.craftId or 3,B);return c('ù +')..B..'.'end end
H.ext.raise=function(e,B)local n=b.Jobs and b.Jobs.current
if n then n.basePay=(n.basePay or n.weeklyPay)+v(1,D(n.weeklyPay*B/100));n.weeklyPay=b.Jobs.effectivePay(e,n.basePay,n.craftId or 3);return c('Ğ–MVôCNI')..b.dollars(n.weeklyPay)..c('RW=Qõ.')end
end
H.ext.fine=function(e,B)local n=b.Jobs and b.Jobs.current;local l=I(e.cash,v(2,D((n and n.weeklyPay or 20)*B/100)));e.cash=e.cash-l;return c('ö ')..b.dollars(l)..'.'end
H.ext.bonus=function(e,B)local n=b.Jobs and b.Jobs.current;local l=v(2,D((n and n.weeklyPay or 20)*B/100));e.cash=e.cash+l;return c('À ')..b.dollars(l)..'.'end
H.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return c('öiÖ J~HĞ—B~J~ôeCjP^.')end end
H.add({d_cow={t={'ı*BÛ'},x={'ıMSÕWCjáÌFAĞ—híB D*ÏÚHĞ­ÆÉNqdÁÚT.'},
o={{{'şàÊAt'},K(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'Ğ—híLBBh+FT B]@r.'},{'Ğ¢AÃB×ÃÚHöJBĞ—hT.'})},
{{'ÀoPdÏ'},{stress=5,fame=1},{'Ğ¥óRÏäLTM õ KLHĞ• ÍEØÓÔM.'}}}},d_hail={t={'Ğ¢  õ'},x={'ùÚrRDÁKódD@H÷@E@EASHşEêdLf.'},
o={{{'÷fÊ@EEL=Í'},K(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'ÀÎ=ORRÑŠMÚ áRtCÅN×+T.'},{'ÀGãòFõ&@.'})},
{{'ùáFÆÌFAP'},{energy=-8,skl=1},{'ÀXVÏ&fÌHşÃdNIzè.'}}}},d_change={t={'Ğ› '},x={'öGR TCp$9ğßFrsXÓHı-ÆÍYdoÁsZ+ASU.'},
o={{{'ÀVwåuÑŠO'},{fame=5,skl=2,stress=-4},{'ÀoòUGHùDÿ+TMfIDÃT[p]MBZNBÕõ.'}},{{'úDå'},{cash=9,mood=-5},{'ùBÑA@AiÕ^AyHö KC@IÍEjò uë'}},
{{'úÊÏ'},{rec=1,skl=1},{'Ğ¥óÅNwSMsqiAL~QWBfROPQë'}}}},d_queue={t={'ÀÎ=dJ'},x={'ùB^CYpBLFA×CNPdT+B×.'},
o={{{'ÀZåAŞÊ*æM'},K(5,{bonus=20,skl=3},{stress=8},{'úBòVßÈHúóR&LFÃR OFÆMAë'},{'Ğ¢NI TàEELäEV Ef.'})},
{{'Ğ‘GåyU'},{skl=1,mood=4},{'ĞœyUBDMBpèGHĞ•ÁÚZÚTMALÕPQ.'}}}},d_press={t={'Ğ—  '},x={'÷ìe K]FrRJHĞœDNæVhS[ûĞ ~UFAÛeüHÀÛæhS.'},
o={{{'úDôVåAŞïS'},K(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢èÿpRMHĞ•ÿÁ fFAMRQğiLİIEø.'},{'ùÍEÉ]ÌHö fCÛMBVøBDJ.'})},
{{'Ğ ~ÊM'},K(6,{bonus=20},{hurt='arm',stress=8},{'úÎHĞ— RN DMÅèO ^AioÔÌ.'},{'öMRÁ-ìAÔQÚİ.'})}}},
d_plan={t={'ùñIN=ÅÛZ'},x={'şEyøBwøBçFEÛpoDBHĞ§O éCDKpDOë'},
o={{{'úDPdEJ'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢oDBNqdUMIÔBÅİIJHĞ•ÁÚÄMAë'}},{{'Ğ£ '},{mood=5,stress=3},{'ÀÛ&QMAÖRfäNI*qõdIë'}}}},
d_night={t={'ùñeRV'},x={'ö AfBeADP[GWBhFÍFIY]F*Bêë'},o={{{'Ğ•'},K(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'ş×TFAtHùMAq @rF~dyEAÉVrÚYS.'},{'Ğ‘EÃeFJ^ÄI=qHĞ¥íTMBfFiWCLï^.'})},
{{'ÀÎÊÕNÕ'},{stress=4,fame=-2},{'ĞÕNíïÏfI ÁZäßCÉ~oKqRæÛj.'}}}},d_hen={t={'Ğ“eJ&ÅN'},x={'Àø@K*ä=@HötE@Í y DKpDX õ ÕoøHıoøB~oKpf&W.'},
o={{{'öİIÕoø'},{mood=10,satiety=15},{'úpÁKRfWBÕÉATCEPKÿÁ J.'}},{{'úDå G u'},{fame=6,stress=-5},{'ùBÌøCNIÛõÒHıoøBêë'}}}},
d_dunce={t={'Ğ— '},x={'Ğ¥+O è^ jØF~hõR&ËAèMANHĞ ^WJ^eFÓJë'},
o={{{'ÙOPÒ& OÚCGV'},{skl=4,energy=-14,fame=3},{'öwe+yÅoÁRËÅJ^eCèOCALŞ^ UJILXÿë'}},{{'ÀÜåGÕäjPÒ'},{stress=3},{'úÅoÔ  GTHöi Ñ+ìäÉoÔÌ.'}}}},
d_mother={t={'Ğ YSQOø'},x={'ĞœÊ~ÌOøièzÄJåUÁÕHúpoB&F&C-ÆO.'},o={{{'Ğ£DGåtÏõÅNwØ'},K(5,{skl=3,rec=1},{stress=10},{'ş×íMBpİHúTMÎFpŞDENUIÉàBKUï.'},{'Ğ¢NIfRqõKsèhRtC &.'})},
{{'Ğ˜JåAİIÕ'},{cash=12,mood=-6},{'Ğ¢ËğòôA àøËHş×íNtMB*PÒ.'}}}},d_case={t={'ùuÈ&UQ'},x={'şQELAÔJeFÓÔWòÄF~*CÁ @UHĞ•EQAßEiAq .'},
o={{{'úÊÄE'},{fame=8,skl=3,stress=8},{'şQEŞJÌHùB=õÿW=QCRËÅoòGCAŞ^AûàFteü.'}},
{{'ÀGåpÍE'},{bonus=60,stress=14,mood=-8},{'öJÌHĞ§& Ú TUÒRËæhç.'}}}},d_rumor={t={'Ğ“h+PNM'},x={'Ğ˜DñO UFÆ CwãHùZN YKÅÊNÖ fFQO u=z =*.'},
o={{{'Ğ£UIŞïåA]PP'},K(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀwãğHĞ¢NIpQOøCV+QOäDá+wãRğôCL DZ.'},{'Ğ­Æ&HĞœQOÅoÁRË ä×P.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§NÖW=Qõ ÑÆ]PMAyÕ@H÷ R&VCûwãü.'}}}},d_penny={t={'ùCYSÒ'},x={'Ğ‘MôWCYSÒWBYó]øÊø@VHÙB~ÁHöCTM[ûşBXêA×ü.'},
o={{{'Ğ˜ÊõWñ'},K(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'Ğ—BYó]øPõ ø@ËADòUtBXÛGäjtSQIèJ.'},{'ı Ã&Y^ÎIÁFGCf.'})},
{{'şXêå×'},{cash=-1,stress=2},{'÷ÎHĞ§NÖ wøWCÎIVFpCCYó]øP.'}}}},d_rider={t={'ÀfğÖğ^U'},x={'÷ìo =zU+Ãä~oK ãeHĞ‘^zWÍEpYó.'},
o={{{'ÀDI=U'},{mood=8,stress=-6},{'ùBUÁZ ÃCyÚTMsZFCG^ÒHĞ¢NIËRBÜôVT.'}},{{'öåEJ^Ë'},{skl=1,mood=-5},{'úÚÛY^äLÁÅZRXIqÍEÃì.'}}}},
d_road={t={'úÑŠ'},x={'ĞœÜ jáFÃ K tHĞœtÈ+MÚTqzGäŞKBÑÆyÑ„U.'},o={{{'Ğ•ÊG'},K(3,{bonus=35,skl=3},{fine=30,energy=-15},{'öYiEDøFÃ&FM&.'},{'ùBN=ÉM oÏFÆGsd.'})},
{{'÷*RÁDR uÑŠÖ'},{energy=-12,skl=1},{'ÀoMAsİHĞ“Ã OÕBÉ*^ÒF ~ÌCK].'}}}},d_salt={t={'÷'},x={'Ğ‘ôzp* QVFAißEÆLX^AR*+JHÀNÔ+J&X^ O.'},
o={{{'÷fÊ'},K(0,{skl=5,bonus=25},{fine=20,stress=6},{'ıTFU]Fï@ÈRHÀŞ^Aèø.'},{'Ğ“ÜAÔ^AõRYäBJÑ„pZLìH÷ ÜMÒ.'})},
{{'ùÊÍEhç'},K(5,{fame=5,mood=10},{fame=-3,mood=-4},{'Ğœh BU DXZÅGÖ^dALŞ^suç.'},{'Ğœh BU DXZRJ^.'})}}},
d_wall={t={'÷ '},x={'úwÚTqUFÆD@B*EÑìB~oKpèÕHÀoÁíjJ.'},o={{{'Ğ uJIAêåjV'},{energy=-30,skl=5,rec=1},{'ı Ã D@BDBFBÔWU.'}},
{{'ÀYNUITÑ„Z'},K(5,{bonus=20},{fine=35,fame=-4},{'ıZÄdLM^BTÑ„.'},{'ıZÄd~áBTÑ„.'})}}},d_wire={t={'ÙYÓL~S'},x={'öioòpİIÏHĞ¥í~áqzhõsï[Ë êCÉJ~UFAËFAy Ë.'},
o={{{'À Á'},{energy=-18,skl=4,cash=10,satiety=15},{'ıRNsZ jJ~MFQäh^RfÅGË.'}},{{'Ğ¢ßEE]'},{skl=1,stress=-2},{'Ğ§NÖW=QõRMAVHùğWBİIVFR+Ñ„Ë^.'}}}},
d_bug={t={'ÀİOøFN'},x={'ÀGJBDMBSÊjPRæJHùÆOÍEÉ@FVhKFÆ-Æ@.'},
o={{{'úDPdA]'},K(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'úpjİHöRD^AÁR JÕ.'},{'ıÚ=QOÕ jPBSMfIïeFB~R Ã B^àJ.'})},
{{'öNÏIJõõ'},{skl=2,stress=2},{'ÀZàHĞ§ÆÑÆFÉ]zO.'}}}},d_sweep={t={'ıßøE ÌD'},x={'ÀY U+ÏHĞ—X~FğqAûùHAÀ.F]ÍØü.'},
o={{{'Ğ˜ÊùHAÀ.'},K(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'ùH]fHÀHêFÓsÃZsZHıßøEBù.'},{'öwIJy ÄMäNÖ]Z^ÒHıßøELíRf.'})},
{{'÷Ê Z'},{cash=30,mood=-7},{'ÀoÁÿÅGSMğÔRHĞœêÓEAE.'}}}},d_cut={t={'÷ÿ'},x={'ùBÎCÄã[YeEQVíRÍE~QBXİHĞ˜RKÅİOø TJØZ.'},
o={{{'Ğ ~ÊìFuWCÄM'},K(0,{energy=-15,skl=3},{sack=1,stress=15},{'öÄMAXeDFp~*+OàEÉHĞ‘MNdVß].'},{'öÄMAfHÀñN JÔF]&Û.'})},
{{'ÀAWMOÕÚVhS'},K(5,{raise=3,stress=4},{sack=1,stress=12},{'ú&ËğdÑ+İOøH÷ÄãÚMAtë'},{'ûı *FÆÔ&ËAjÌüFTM y.'})},
{{'Ğ£AËZ& ~DÈ'},{bonus=250,sack=1},{'öfÅGY^AhZHúDw&~QAphK jDõ.'}}}},d_strike={t={'÷'},x={'Ğ›õAÔòEhäÉ×JÿõÒHÀGÒKwİIŞø@VäçİãH÷~Kpf.'},
o={{{'öAAVhåK'},K(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şMAÎrIŞø@VFçİãäO.'},{'şMAçİãHĞ§õ WrWCM.'})},
{{'÷İIErAX'},{fine=20,mood=4},{'ù=QdDOHÀYÃ^ÄIØCFÆÉJVoMæYË.'}},{{'öNÏd J~'},{bonus=30,fame=-8,mood=-8},{'Ğ¦ğÅD+AçHö DXVRËÚZsXEMMAÖæÿ.'}}}},
d_invent={t={'ùBu*CSôø'},x={'ùñõRioMFTsQÊq J~R×CDèHùGã t^ÒWBSôøABU.'},
o={{{'ÙP@VÊÇ$25'},function(e,m)if e.cash<25 then b.err=c('ù $25.');return false end;e.cash=e.cash-25;if t(12)<=e.stats[4]then e.cash=e.cash+160;return c('ÀP@KÕ^ jY &Î=+DJÈH$160FAqBÑ„Ë^& .')..' '..H.fx(e,{fame=5},m)end;return c('úTMÎFÑÆoMA 1871æYHĞ¢êCpSôø.')end},
{{'úÊ]MD'},{raise=5,rec=1},{'ö=^ALWqOr ûUYsèJüHşèhÅoM ã.'}},{{'ÀGDEJ~Ê×CDè'},{energy=15,stress=-10},{'ÀXRiNIuYiAñ@IjİiÌøZ.'}}}},
d_cat={t={'ıKptOø'},x={'Ğ£sïAKKA~oKìFÆÑÆiLM.'},o={{{'ö'},{mood=12,stress=-8,cash=-2},{'ú uÁ ZPFÔJRÚÕäÜMdEwÈ.'}},
{{'ùhåBïõ'},{mood=4,cash=-1},{'ùjBğEGHúÅoÁ&UQ.'}},{{'Ğ˜OdAŞ'},{stress=1},{'úÅo óOHùCJ.'}}}},
d_wallet={t={'ıQÁWBT'},x={'öWÁ $24FÑ„~àJÑ„&uAAwHöãÃ OàFGCX.'},o={{{'útAEw'},{fame=4,mood=10,cash=5},{'úáBuTHĞ—BRQ óäXEMRË ÃÕ.'}},
{{'ö '},{cash=24,mood=-8,stress=5},{'Ğ“XIÁRQ.'}}}},d_lot={t={'Ğ›~NÈ+^U'},x={'ùBØÅ=ÛõK^UHûÀÎ=OFDÌÔüFVhKTBET.'},
o={{{'ö Â· $2'},function(e)e.cash=v(0,e.cash-2);local C=t(1000);local l=C<=2 and 1000 or C<=30 and 60 or C<=180 and 5 or 0;e.cash=e.cash+l;return l==0 and c('ùCÔJHıfBTMFÆìäM.')or l>=1000 and c('Ğ¢ÒBXÛG! ıfBQ.')or c('ö ')..b.dollars(l)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀGãRJ&J.'}}}},d_photo={t={'Ğ¤~àJÑ„WBÿ'},x={'úWáqUdTõäŞKÉPHıñíDK$3FpRCÔYKë'},
o={{{'÷'},function(e,m)if b.Past then b.Past.add(c('Ğ¤~àJÑ„WBÿ.'))end;return H.fx(e,{cash=-3,mood=12},m)end,{'öRòÁÈHùBu*CPFuiLZ SdÿÁ J.'}},
{{'ÀÎ~UFT&OõdÃ'},{mood=5,stress=-3},{'öÎrIQVWCMAqøÊÕHĞœÛ+L=^.'}}}},d_noise={t={'÷Î=& Ã'},x={'÷Î= JqzHĞ¢UõW=QõFNÔCtI~HÙBq JÓDP.'},
o={{{'ÀÜÊALVhS'},K(5,{mood=6,stress=-8},{stress=8},{'şàVh^Ä[y JUFàBÔWBJ~HĞ¢NIÔ&ÕUCE=W~ë'},{'ú è^FÆqWJSÒFALM ÕBğJôZ.'})},
{{'÷Ê S'},{mood=10,energy=-8},{'ıÚeAJRwIZHĞœÚ^Ò.'}}}},d_old={t={'Ğ¢Á '},x={'÷ìÃíwÁKÕğßCHùB×Ş ûqsM?ü ~U[ûĞœÉéCUü.'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨t+ÑìHö&CòOFZBÿÁ UCÒAAq@ë'}},{{'À '},{mood=-5},{'÷ÕsyÁ MHöË yWCçÏ.'}}}},
d_class={t={'öDèBÔT'},x={'úefOAuJõdNÖ eEUHùBoÛOAoÄT[ûÀoYF]rÅEËü.'},
o={{{'À Â· $6'},function(e,m)local C=t(3);return H.fx(e,{cash=-6,stress=-12,mood=C==1 and-2 or 14,rec=C==2 and 1 or nil},m)..' '..(C==1 and c('öCDMA]MOTHö&TMFÆêë')or C==2 and c('ş×O ÀUG NIèhäLOFÆØM r&ÄP.')or c('şEBLóMASQdÑ„çHú êCoÁ.'))end},
{{'ùÄPFÆjİ'},{mood=-3,energy=5},{'ÀoMAÑ„~àJÑ„õHùBDZ DCDKìÌíR @r.'}}}},})local bi={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bi[a]={'d_press','d_plan'}end
local bW={'d_cut','d_strike','d_invent'}local bT={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function ck(e,L)local n=b.Jobs and b.Jobs.current
if not e.alive or b.noEvents or not n or(n.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local bn=b.Civic.econState(o.Cities()[n.cid])local aG=({decline=25,stagnant=12,stable=5,boom=2})[bn.id]or 5
if(n.tier or 1)>=3 then aG=aG*0.6 end
if t(10000)>aG*10 then return end
local l=n.weeklyPay
local k=c('öf&ãJ^[')..(n.employer or'')..c('HöMA=QÈ+JÁF')..b.dollars(l)..'.'b.Jobs.quit();e.cash=e.cash+l;e.stress=I(100,(e.stress or 0)+10);R.off={n.cid,x()+(({decline=42,stagnant=28})[bn.id]or 14)}
k=k..c(' Ğ¥*CtBæîCjİFLítIßEŞDdJ~.')b.log(c('Ğ '),k)if L and not L.stopReason then L.stopReason=k end
end
function R.shut(f)return R.off and R.off[1]==f and x()<R.off[2]and R.off[2]-x()or nil end
local function aI(e,L)ck(e,L)local f=o.S(b.hero)if not e.alive or x()<R.next or not f or(b.EduLaw.prisonDays or 0)>0 or H.q[1]or b.Trip and b.Trip.away()then return end
local n=b.Jobs and b.Jobs.current
local Y={}local function ae(cv,l,cb)for U,h in ipairs(cv or{})do if not R.seen[h]or x()-R.seen[h]>cb then for U=1,l do Y[#Y+1]=h end end end end
if n then ae(bi[n.craftId or 3],5,400);if(n.weeksWorked or 0)>=8 then ae(bW,1,900)end end
ae(bT,1,900)local h=Y[1]and Y[t(#Y)]if h and H.push(h,{c=f})then R.seen[h]=x()end
R.next=x()+17+t(22)end
z.reg('days',{reset=function()R.next,R.seen,R.off=12,{},nil end,week_end=aI,extra=function()return{n=R.next,s=R.seen,o=R.off}end,setExtra=function(u)R.next,R.seen,R.off=u.n or 0,u.s or{},u.o end})
end
do
local b=z.V
local Q,I,v,D,P,bj=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local c=b.L
local o,T,H,ac,bV=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local t=H.dice
local function E(B)return c(B[1],B[2])end
local function x()return b.elapsed or 0 end
local i={cur=nil,km=0,n=0,best=0}b.Runs=i
local bM={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local be={[12]={'ßeR&QF*AJ'},[15]={'ËRQAìFÆQÑ„yWCïS'},[17]={'QEKÖ&U'},[18]={'QEKÖRY'},[24]={'ŞFACLTqõKÃWBÃ'},[6]={'JhRDMÚ=AL'},[14]={'BJBQKYÏ *'}}
local bN={call={'Ğ˜DÃ@KøQ'},lorry={'Ğ“'},bus={'ÀfiVßÈ'},train={'÷ ø'},plane={'ÀfiVßÈ'}}local aJ={{''},{''},{''},{''},{''},{''},{''},{''}}
local bX={{''},{''},{''},{''}}function i.mode()local n=ac.current;return n and(bM[n.roleId]or be[n.craftId]and(n.tier or 1)>=2 and'call')end
function i.away()return i.cur~=nil and i.cur.at~=nil and o.S(b.hero)==i.cur.to end
function i.grade()return 1+I(3,Q(i.n/6))end
local function bF(f,F)local r,Y=o.Cities()[f],{}if F=='plane'then
local bc,bd=o.xy(r.cells[1])for bp,a in ipairs(o.Cities())do if bp~=f and not a.ghost and(a.air or a.class>=3)then
local bG,bH=o.xy(a.cells[1]);local y=v(bj(bc-bG),bj(bd-bH));local ar={}
for h=0,y do ar[h+1]=1+D(bc+(bG-bc)*h/y)+D(bd+(bH-bd)*h/y)*b.cols end
if y>=4 then Y[#Y+1]={bp,y,ar}end
end end
else
local ae,g,h,aA={},{},1,{}for U,a in ipairs(r.cells)do ae[a]=0;aA[a]=0;g[#g+1]=a end
if r.stop and not ae[r.stop]then ae[r.stop]=0;aA[r.stop]=0;g[#g+1]=r.stop end
local by={[f]=true}while h<=#g do
local G=g[h];h=h+1
local k=o.S(G)if k and not by[k]and not o.Cities()[k].ghost and(F~='train'or o.Cities()[k].station)then
by[k]=true
local ar,m={},G
while m and m~=0 do table.insert(ar,1,m);m=ae[m]end
if#ar>=3 then Y[#Y+1]={k,#ar-1,ar}end
end
if aA[G]<60 then for y=1,6 do
local n=o.near(G,y)if n and not ae[n]and(F=='train'and o.railed(G,n)or F~='train'and o.road(G,n))then ae[n]=G;aA[n]=aA[G]+1;g[#g+1]=n end
end end
end
end
table.sort(Y,function(m,A)if m[2]~=A[2]then return m[2]<A[2]end;return m[1]<A[1]end)
return Y
end
i.ways=bF
local function cn(F)local aq=b.year>=1955;return F=='plane'and 0.14 or F=='train'and(aq and 0.3 or 0.42)or aq and 0.42 or 0.65 end
function i.offers()local n,F=ac.current,i.mode()if not F then return{}end
local bq=n.cid..':'..x()..':'..F..i.n
if i.day and i.day.k==bq then return i.day.l end
local ai,au=bF(n.cid,F),{}local b9=F=='call'and 9 or({14,22,34,99})[i.grade()]*(F=='plane'and 2 or 1)while#ai>2 and ai[#ai][2]>b9 do ai[#ai]=nil end
for h=1,I(3,#ai)do
local m,A=Q((h-1)*#ai/I(3,#ai))+1,Q(h*#ai/I(3,#ai))
local J=ai[m+b.roll(n.cid*7+h,x()+i.n,A-m+1)-1]local M=v(1,D(J[2]*cn(F)))au[h]={to=J[1],d=J[2],path=J[3],h=M,pay=v(3,D(n.weeklyPay*((F=='call'and 0.06 or 0.1)+M*0.016))),g=b.roll(n.cid+h,x()+5,#aJ)}end
i.day={k=bq,l=au}return au
end
local function aP(a)local m,A=a.path,a.n
local ae,bD=Q((a.i-1)*(#m-1)/A)+1,Q(a.i*(#m-1)/A)+1
local k={a=ae,b=bD,hill=0,wood=0,water=0}for h=ae+1,bD do
local M=m[h]if M<=b.totalHex and M>=1 then
if o.W(M)then k.water=k.water+1 elseif o.T(M)==3 then k.hill=k.hill+1 elseif o.B(M)==1 then k.wood=k.wood+1 end
if h>1 and o.stream(m[h-1],M)then k.river=true end
local r=o.S(M);if r and h<#m and r~=a.h and r~=a.to and not o.Cities()[r].ghost then k.town=r end
end
end
k.night=(a.clock%24)>=21 or a.clock%24<5
return k
end
local function bb(a)local M=a.path[I(#a.path,Q((a.i-0.5)*#a.path/a.n)+1)]
local C=t(10)a.wx=C<=5 and 1 or b.heat(M)<=0 and 4 or C<=8 and 2 or 3
if a.m=='plane'then a.wind={t(5)-3,t(5)-3,t(5)-3}end
end
function i.start(s)local n,e=ac.current,b.person
if i.cur then return false end
if i.mode()=='call'and x()<(i.rest or 0)then b.err=c('ùVRVğzNÖs[')..i.rest-x()..'.';return false end
if o.S(b.hero)~=n.cid then b.err=c('Ğ W]UÒRæîCJ~.');return false end
if e.energy<45 then b.err=c('Ğ—BÃIDWCTõ:WéÓ45ğYGD.');return false end
if(e.illness or 0)>0 or e.inj then b.err=c('öJWCÔD^RfR è.');return false end
if n.lastShiftDay==x()or(b.hour or 8)>12 then b.err=c('÷ÍYdLeHĞ iYKG.');return false end
return z.tx(function()local a={m=i.mode(),h=n.cid,to=s.to,path=s.path,d=s.d,hrs=s.h,pay=s.pay,g=s.g,n=#s.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}local bs=a.m=='call'and P(D(s.d/2),2,4)or P(D(s.d/3),3,6)
if a.m=='plane'then a.n=bs else a.q=I(1,bs/a.n)end
if a.m=='call'then i.rest=x()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+t(14)elseif a.m=='plane'then a.pax=4+t(b.year<1950 and 8 or 40)end
i.cur=a;n.lastShiftDay=x();bb(a);b.screen='run'return true
end)end
local aQ={call={{{'ĞœÜ&wHùBZğNÍ DK=äLTqUFCÉy.'},{{'Ğ•ÊGFCyÚTM'},{t=10,l=-8,m=5},{'ùCyÌHş=& Õ[yğWCï@.'}},{{'ö ÑŠ'},{t=45,z=5},{'úÑŠÖWoVM ~FÆErWCÖ^.'}}},
{{'Ğ£ ãXøRf ÁKÁ&QEAyHıUÒFf& r-Æìõ.'},{{'÷TÊè'},{t=15,f=4,m=12},{'Ğ¥MHùDÿ+óhÅoM NÖ fFAr éCÉJÌ.'}},{{'À'},{m=3},{'úh^ÄFÓGsM.'}}},
{{'ùBJ^CBTPQFAuB YÏ D*ÏFÓ JÈA]qO.'},{{'Ğ¢ØFCDX'},{t=5},{'÷XWCÃFWjr.'}},{{'÷ŞåÅD'},{t=15,m=6},{'ÀD JTMs*FLYäNõ õV.'}}},
{{'ÀøB he+ŞKLÖHö hÉ-ÆS.'},{{'À'},{c=1,m=8},{'Ğ­ÆæHú MWBqäÿÁWCMF TZ Ttë'}},{{'ĞœtBU'},{m=-3},{'ıhpL~QB=.'}}},
},lorry={{{'Ğ£ uñóiXÎzQV& HıB~oKpqæÃ& óNwZ.'},{{'ö '},{c=2,l=-6,m=8},{'ÙP^ XãZädXÛJHıBLŞVMB]ÛÏõ.'}},{{'À'},{},{'ıBÿÁsXEDB NMë'}}},
{{'Ğ¢@KU:RNÁíÏÛHşEêdÊÏKwİ.'},{{'ÀNÊÃ'},{t=25,z=4},{'Ğ£QRQ ìFÆpÛCÍEÖMA^.'}},{{'Ğ£õ'},{l=-18},{'ùCQHöNO+ NI.'}}},
{{'öN=AL*KûĞ¢Áÿó üH÷ìá+Ñ„ÁWBDCVUzALOFNÖ .'},{{'À '},{t=-20,l=-8},{'÷ÖMHĞ› MsïøË.'}},{{'Ğ§NÖÚ*FÜ*e'},{t=15,z=5},{'ÀGòEôUÃFL YÄ@iD.'}}},
{{'Ù ì+CÃVHĞ¥ó KL OäLÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'ö×Á jQHÀwõRiNI]UCêë'}},{{'ÀÎMåA'},{m=-4},{'úÚM õZHşuGQPQÓ^AUFe.'}}},
},bus={{{'ı ÜôVCKQV& hZH÷My&~oKpf.'},{{'À'},{t=8,l=8,m=5},{'şuMHĞ¢hKJQ^ApwIu.'}},{{'ÙáIï'},{l=-6},{'úsMWB=õÿrHĞ¢hKéCU.'}}},
{{'ş×CLK-Bã][YZsUFÃZseHĞ£CQKMyWB.'},{{'ÀNwåYeENÁ'},{l=8,z=2},{'Ğ¢NIy uÑŠzÜôVçHĞ“GCf.'}},{{'÷TÊû=FÉü'},{l=-12},{'úÓ~áMAAjáMAEye.'}}},
{{'Ğ–@ÿÉpjr&@C[GÊ&~FB]MÎIf.'},{{'ığÌ+ßOøFÉEÃ'},{t=35,f=10,l=12,m=14},{'Ğ£QHĞœMí]MAEZN ÃìFÓLZÅN=M.'}},{{'Ğ˜ÊJB=AfG'},{t=12,l=4,z=6},{'ùÁÒRUN]H÷TMFÆoø Kë'}}},
{{'ĞœM =zÖğ^UBAÖRGHûĞ¯ ğFp]Uü.'},{{'şVÖAAŞ=S'},{t=10,f=3,m=8},{'Ğ‘íÉMHĞ—PE]h^.'}},{{'÷ÊZ'},{m=-3},{'şÈW^ ÍEJIsZe.'}}},
},train={{{'ùBQ *qHĞ“ã ÁWC=^.'},{{'Ğ¢'},{t=12,z=3},{'öDMAs UJHı*BñSMBìÌÕäÛ.'}},{{'Ğ•ÿÁæãäR D*È'},{l=-7,m=3},{'ı*BÛFuÄHöRy-tJÉM&.'}}},
{{'÷rÑ„h jáFBEfËÅIuY@HĞ¢QÑ„yRğCXS.'},{{'Ğ–'},{t=25},{'Ğ§NÖsqøÊÏKEŞÁRDèÈF~*EÉE JÄO.'}},{{'ÀXApèO'},{t=8,r=12,z=8},{'ÀGMH÷QñO&MFLêÚ ÿÁÕ Ñ„Ûã.'}}},
{{'Ğ‘BèUÒ[-L UÍEqpãäj Oø.'},{{'úDôVSdAMåfZ'},{t=22,z=4,k=1},{'Ğ¯OøBAJBÛ[ÅGYOTHùEABêë'}},{{'ş~ÏIEDôø'},{l=-20,r=5},{'ş~ÏòpÁ XÁätZ&Vë'}}},
{{'ùBNÖCzPZsT:R ÑZÚÖCOFy j ßø.'},{{'À'},{t=6,m=12,f=3},{'ıßøEN=MApYFpñNë'}},{{'ùCLê@'},{m=-6},{'Ğ–O&ÁWB=õÿ+ALÁWjÅZ.'}}},
},plane={{{'Ğ›Ô+~h ÏäjMÒH÷QífBLÁKO.'},{{'Ğ£åäN'},{t=15,z=6},{'Ğœ~hsÁWBtZ&VCAÌZ uJÿO.'}},{{'Ğ¢ÏIT t'},{r=10,fu=-8},{'÷QíDMBJC~J.'}}},
{{'ÀfÅGKLTÊï ÍEZHûöy ~F Je+áüHıá&*.'},{{'÷QÊÃ'},{t=8,l=10,fu=-6,m=8},{'Ğ–@BMBPNõHùCÍFÓoİe.'}},{{'şNÊÕ'},{l=-3},{'ú MRr áËÚ.'}}},
{{'÷ìdWB+CÔ~CFTUÒF r CJÄOr.'},{{'Ğ£ '},{fu=-7,z=3},{'öê çÏHĞ˜òLTMÎ.'}},{{'ÀGñåL O'},{r=8,t=-4},{'ÀGÌHùBDCÜMfIYpèø@.'}}},
{{'Ğ DÅN=Á[LK]]OdjáqzôFNÖ f&KßEø.'},{{'ÀoåAU'},{t=-15,fu=-12,z=5},{'Ğ£QABwİIÏKEø.'}},{{'Ğ˜AEoJ'},{z=12,k=2},{'Àoh&L^FièMAßóDZ.'}}},
},}i.EV=aQ
local bU={call={{'÷QAæIEÎHöìÿ^BIE@AĞœOD.'},{'Ğ“SQI~M^ÒHĞ¢NIEf ]õKjJë'},{'ıXwED^E ÛÿHùfÎ YX^ D*.'}},
lorry={{'ÀGXHÙfíêCÃD]FÓNS.'},{'Ğ¯BBFr éBuÿM.'},{'ÙwFJïÏEALD^EGeHĞ“Ã& ÑWCàf@.'}},
bus={{'ıXwED^HÀfáRòØÊVU.'},{'Ğ Öç+hHĞÎí øËAŞMBwIMy.'},{'Ğ Ph jçQHĞ–Qõÿ JMAçİã.'}},
train={{'ıXÁBjVMHÀÎMAwZFLÌ.'},{'Ğ qÏEøÕHö*Ry NI]UFÆyR*.'},{'öUípHÀ^^A+o.'}},
plane={{'ö]dHĞ§+LÒFiêë'},{'Ğ›ÁWBGHĞœpDMBQCAXMë'},{'Ğ‘XìTHÀfá&Ã^Ä.'}},
}local function a_(a,X)local e=b.person
a.late=a.late+(X.t or 0);a.load=P(a.load+(X.l or 0),0,100);a.z=a.z+(X.z or 0);a.fuel=P(a.fuel+(X.fu or 0),0,100)a.used=a.used+v(0,X.t or 0);a.clock=a.clock+(X.t or 0)/60
e.cash=e.cash+(X.c or 0);e.mood=P((e.mood or 60)+(X.m or 0),0,100)
if X.f and b.Politics then b.Politics.addFame(a.h,X.f)end
if X.k then T.gainCraft(e,ac.current and ac.current.craftId or 19,X.k)end
if X.r and t(100)<=X.r then i.crash(a)end
end
function i.crash(a)local e=b.person
a.load=v(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if t(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and c('ÀÎ=FÆjÄM JD[ûö rõHıJqü.')or c('şEîBÜMÎIreHĞ“ÃsVÖòÃë'))
i.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(e,({'ribs','arm','head','cut'})[t(4)],c('ĞqoR èë'))or'')end
function i.risk(a,h)local k,n=aP(a),ac.current
local C
if a.m=='plane'then C=h==1 and 3+k.hill*5+(a.wx==3 and 10 or 0)or h==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
C=5+k.hill*4+(k.river and 2 or 0)+(k.night and 5 or 0)+({0,5,8,11})[a.wx]*(a.m=='train'and 0.5 or 1)C=C*({0.4,1,2.2})[h]end
C=C*(1+v(0,a.z-40)/50)*(1.15-T.craftLevel(b.person,n and n.craftId or 19)/160)return P(D(C*(a.q or 1)),1,85)end
function i.here(a)
if not a.q then return aP(a).town end
local M=a.path[a.i];local r=M and M>=1 and M<=b.totalHex and o.S(M)return r and r~=a.h and r~=a.to and not o.Cities()[r].ghost and r or nil
end
function i.minutes(a,h)local aR=a.hrs*60/a.n
if a.q then return aR*({1.25,1,0.8})[h]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return D(aR*(1-a.wind[h]*0.1))end
return D(aR*({1.25,1,0.8})[h]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function i.go(h)local a=i.cur
if not a or a.ev or a.fin then return false end
return z.tx(function()local k,e=aP(a),b.person
local g=a.q or 1;a.sp=h
local F,aO=i.minutes(a,h),i.risk(a,h)a.msg=nil
a.late=a.late+F-(a.q and a.hrs*60/a.n*1.04 or D(a.hrs*60/a.n*1.04));a.used=a.used+F;a.clock=a.clock+F/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[h]*g)+(k.night and 5*g or 0)if a.m=='plane'then a.fuel=a.fuel-D(86/a.n*(1-a.wind[h]*0.1)*(h==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[h]*g-I(12,k.hill*5*g)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c('À MFÜRDMHÀXfBLOMAØOë')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,1,1.5})[h]or D(80/a.n*({0.85,1,1.4})[h]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=v(0,a.load-40);a.used=a.used+90;a.msg=c('Ğ‘ADH÷QApÔyFsdDàËHĞ‘@óÅoÖòpQÍë')
else a.late=a.late+60;a.used=a.used+60;a.msg=c('Ğ‘@ó y^ÒHĞ§f ò TODG+ENAAuJe.')end
end
if t(100)<=aO then
local cp=t(3)a.msg=(a.msg and a.msg..' 'or'')..E(bU[a.m][cp])
a.late=a.late+12+t(18);a.load=v(0,a.load-5-t(14))if t(100)<=7 then i.crash(a)end
end
if not e.alive then return true end
if a.m=='bus'and k.town and not a.q then local l=t(9)-4;a.pax=P(a.pax+l,2,40)end
if a.q and a.m=='bus'and i.here(a)and a.stop~=a.i and not(a.i>1 and o.S(a.path[a.i+1])==o.S(a.path[a.i]))then
a.load=v(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c('úDôVÕÅGMHĞ¢GC~QAÔAANIJTqõKu ÑZR.')end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=t(3),s=t(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=t(4),g=1}else i.arrive()end
return true
end
if not a.q or t(100)<=a.q*100 then bb(a)end
local r=a.q and i.here(a)if r and r~=a.seen then a.seen=r;a.msg=(a.msg and a.msg..' 'or'')..c('öRÑŠMAæî ')..o.title(o.Cities()[r])..(a.m=='train'and'.'or c('HĞ—wItIjJT.'))end
if t(100)<=55*g then
local p=t(4);if p==a.last then p=p%4+1 end
a.ev=p;a.last=p
end
return true
end)end
function i.halt()local a=i.cur
if not a or a.ev or a.fin then return false end
local r=a.q and i.here(a)if a.z<10 and not(r and a.m=='bus'and a.stop~=a.i)then b.err=c('öiÿÁWCDMFAÔYåwIZ.');return false end
return z.tx(function()a.z=v(0,a.z-22);a_(a,{t=r and a.m=='bus'and 8 or 15})a.msg=c('ÀÜÌHùàALOÌFjr O.')if r and a.m=='bus'and a.stop~=a.i then local au,bt=t(5),t(6);a.stop=a.i;a.pax=P(a.pax-au+bt,2,40);a.load=I(100,a.load+6);a.msg=c('úDôVTHöÌ[')..au..c('F×Ì[')..bt..'.'end
return true
end)end
function i.fill()local a=i.cur
if not i.here(a)then b.err=c('Ğ‘@ó tIßEæ*ØHşÖCEÌÍ.');return false end
if a.fuel>92 then b.err=c('Ğ‘äìÚy.');return false end
if b.person.cash<2 then b.err=c('ù $2.');return false end
return z.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;a_(a,{t=8});a.msg=c('ÀXÈ+HÙJÿÅGÁ DEAŞ^FT ËF~ÕBÔ.');return true end)
end
function i.onward()local a=i.cur
if not a or not a.q or a.ev or a.fin then return false end
local cx=a.wx
for U=1,80 do
if not i.go(a.sp or 2)then break end
if i.cur~=a or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=cx or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or i.here(a)then break end
b.pause(1)end
return true
end
function i.answer(h)local a=i.cur
local p=a and a.ev and aQ[a.m][a.ev]if not p then return false end
return z.tx(function()a.ev=nil;a.msg=E(p[h+1][3]);a_(a,p[h+1][2]);return true end)end
function i.brake(h)local a=i.cur;local w=a.fin
local am=P(4-D((w.w+w.s+(w.wx>1 and 2 or 0))/2.4),1,3)return z.tx(function()a.fin=nil
if h==am then a.load=I(100,a.load+6);a.msg=c('öDMAïIsïHşÈ+~M t.')elseif h<am then a.late=a.late+8;a.msg=c('Ğ—Ph^AJÓALòÅNGÏWBÛj  htJ.')
else a.load=v(0,a.load-22);a.msg=c('ÀGMANGWBBq]HĞ§rYôiLòZ.');if h-am>1 and t(12)==1 then i.crash(a)end end
if b.person.alive then i.arrive()end
return true
end)end
function i.land(h)local a=i.cur;local w=a.fin
return z.tx(function()if h==5 then
if a.fuel<12 then b.err=c('ùB*+ÃWCPK@].');return false end
a.fuel=a.fuel-10;a.late=a.late+8;w.w=t(4);return true
end
a.fin=nil
local bv=(h-w.w)%4
if bv==0 then a.load=I(100,a.load+8);a.msg=c('÷QAŞRUJFFTR wHÀfiM.')elseif bv==2 then a.load=v(0,a.load-25);a.msg=c('öUN XMR&ÏHÀXÎiP^FjhBÉP^.');if t(100)<=5 then i.crash(a)end
else a.load=v(0,a.load-10);a.msg=c('Ğ‘ãVRUNH÷QApYÓXwFLZWBÃFLZÚVÿMÄIAQ.')end
if b.person.alive then i.arrive()end
return true
end)end
function i.arrive()local a,n,e=i.cur,ac.current,b.person
local aW=a.back and a.h or a.to
local a2=v(1,D(a.used/60))if n then n.leaveUntil=x()+Q(a2/12)+6 end
e.energy=v(8,e.energy-D(a.z*0.7))a.at=1;a.over=nil;a.used=0;a.late=D(a.late);a.load=D(a.load)
if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c('ùBye+M^ALÈ+.')end end
i.quiet=true
local _=bV.ride(a2,'ride',o.Cities()[aW].cells[1])i.quiet=nil
if not _ or not e.alive then i.cur=nil;return end
i.km=i.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local aq,V=a.late,3
if aq>25 then V=V-1 end;if aq>90 then V=V-1 end;if a.load<75 then V=V-1 end;if a.load<45 then V=V-1 end
if a.m=='call'then V=a.stars and v(0,a.stars-(V<2 and 1 or 0))or 0 end
V=v(0,V)local bw=D(a.pay*({0.2,0.6,1,1.35})[V+1])i.n=i.n+1;i.best=v(i.best,a.d*10)e.cash=e.cash+bw
local k=({c('Ğ RQğãZ.'),c('şMFAÛe.'),c('Ğ¥*+è.'),c('Ğ  TÅE~Ë.')})[V+1]
k=k..' '..(aq>5 and c('úLØOFÏ[')..aq or c('ö'))..'. '..E(bN[a.m])..': '..a.load..'%. '..c('Ğ  ')..b.dollars(bw)..'.'if n then
n.leaveUntil=0;n.shiftsDone=I(6,(n.shiftsDone or 0)+P(D(a2*2/8),1,4));n.lastShiftDay=x()
local bE=1+V;T.gainCraft(e,n.craftId or 19,bE);k=k..' '..T.craftName(n.craftId or 19)..' +'..bE..'.'end
if i.n%6==0 and i.n<=18 then k=k..c(' öËsVN^AèiLMë')end
b.log(c('Ğ '),o.title(o.Cities()[a.to])..'. '..k)
i.cur=nil;i.last=(a.msg and a.msg..' 'or'')..k
b.Items.syncHousing();b.screen='run'end
function i.home()local a,e=i.cur,b.person
if not a or not a.at then return false end
if e.energy<30 then b.err=c('÷]MBÔSw:WéÓ30ğYGD.');return false end
if(b.hour or 8)>16 then b.err=c('ùBeIWCÔDİHĞ£G.');return false end
return z.tx(function()local g={};for h=#a.path,1,-1 do g[#g+1]=a.path[h]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=g,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
if a.pax then a.pax=5+t(16)end
bb(a);b.screen='run'return true
end)end
function i.locked()return i.cur~=nil and not i.cur.at end
local function ct(a)local cm=b.oy;b.oy=0
local bl=a.at and#a.path or I(#a.path,Q((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local bx=o.travel(a.path,bl,a.m=='plane')local u,j=bx(a.path[bl])if a.m=='plane'then
local aH,B=bx(a.path[#a.path]);local y=v(1,((aH-u)^2+(B-j)^2)^0.5)for h=34,I(y,420),22 do local m,A=u+(aH-u)*h/y,j+(B-j)*h/y;local p,w=m+(aH-u)*12/y,A+(B-j)*12/y
if m>2 and m<478 and p>2 and p<478 and A>90 and A<425 then for g=-1,1 do b.line(m,A+g,p,w+g)end end end
end
b.cut(u-30,j-21,60,36);b.box(u-30,j-21,60,36);b.box(u-29,j-20,58,34);b.pic(a.m,u,j-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cm
end
local function a0(u,j,ci,B)b.text(u,j,ci,150,15);b.box(u+136,j+2,84,12);if B>0 then b.ink(u+138,j+4,Q(80*I(100,B)/100),8)end
end
local function b2(a)local M=Q(a.clock)%24;local F=Q(a.clock*60)%60;return(M<10 and'0'or'')..M..':'..(F<10 and'0'or'')..F end
local bR={{'Ğ¢'},{'ú'},{'Ğ‘'}}local bJ={{'ù'},{'ö '},{'ù '}}
local bP={{' '},{'RÜT'},{' õ'},{' '}}local function aX()local a,n=i.cur,ac.current
if not a then
local F=i.mode()if not F then b.screen='jobs';return end
b.header(F=='call'and c('ö  õ')or c('Ğ '),c('ÔYKG ÇèV ')..i.n..c(',  ')..i.km)
local j=80
if i.last then j=b.wrap(i.last,j,444,24,7)+12 end
local Y=i.offers()if#Y==0 then b.wrap(F=='plane'and c('şÃ ÑGGVÚíU.')or c('úõBÕBP:WAYóæîWCj& Ñ.'),j,444,26)end
for h,s in ipairs(Y)do
b.card(8,j,464,96,function()i.last=nil;i.start(s)end)b.bold(18,j+8,o.title(o.Cities()[s.to]),290,22);b.bold(330,j+8,b.dollars(s.pay),110,22)b.text(18,j+40,s.d*10 ..c('  Â·R YÏ D*Ï fV ')..s.h,430,18)
b.text(18,j+66,F=='call'and E(be[n.craftId])or F=='lorry'and c(': ')..E(aJ[s.g])or F=='train'and c('fç&Ü')or F=='bus'and c(' ÜôVTAE*')or c('fiALì'),430,17)
b.text(446,j+34,'â€º',20,24)j=j+104
end
if j<560 then b.wrap(F=='call'and c('ş*RR=ÁCËFptCQUC×ÁsQEÃTHöVğqzJRswİIFKÍEjÄKAPFAÛq.')or c('ö èCÔR=ÁCË:&*DFLYFõAp*Hö éZæîCêÓjNPdALİHĞ—BèÅPKï MVô.'),j+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local aW=a.back and a.h or a.to
ct(a)b.header(o.title(o.Cities()[a.back and a.to or a.h])..' - '..o.title(o.Cities()[aW]),a.at and c('')or b2(a)..' Â· '..E(bX[a.wx])..c(' ÇÜMÎI ')..a.d*10-Q(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c('öRæîC')..o.title(o.Cities()[a.to])..(a.late>5 and c('FLØOCÏ[')..a.late or c(', '))..'. '..c('ùñÍ Û@HĞœêÓLİF]tå]ZäïÏÒR OCİA.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c('öİdBQ'),function()if b.person.energy<15 then b.err=c('÷]MBN=O:WéÓ15ğYGD.')else z.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c('úJÈ+è'),a.todo and function()b.confirm(c('Ğ£PFÉÄIBQ?'),c('öf MHĞ—BìRÖÚAÉjPİ.'),i.home,c('Ğ£'))end or i.home)
b.btn(244,616,228,62,c('ú~UIî'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
b.text(16,418,a.late>5 and c('úqUFó[')..D(a.late)or a.late<-5 and c('Ğ ôCpó[')..-D(a.late)or c('ÀEJÄOõ'),220,17)
if a.pax then b.text(246,418,c('ö&My[')..a.pax,220,17)elseif a.m=='lorry'then b.text(246,418,c('öÁ: ')..E(aJ[a.back and a.g%#aJ+1 or a.g]),224,17)end
local a9=a.m=='train'and b.year<1956
a0(16,440,a.m=='lorry'and c('Ğ“ ø')or a.m=='train'and c('À')or c('şVßÈ'),a.load)
a0(246,440,a9 and c('À')or c('Ğ¢'),a9 and a.st or a.fuel)a0(16,460,c('Ğ£DMÜ'),a.z)b.line(14,482,466,482)local j=488
if a.msg and not a.fin then j=b.wrap(a.msg,j,444,19,3)+4 end
if a.ev then
local p=aQ[a.m][a.ev]j=b.wrap(E(p[1]),j,444,22,4)+8
for h=1,2 do b.btn(8,652+(h-1)*62,464,58,E(p[h+1][1]),function()i.answer(h)end)end
return
end
if a.fin then
local w=a.fin
if a.m=='train'then
j=b.wrap(c('öN=ANGH÷Ü ')..E(({{'Á'},{''},{'Á'}})[w.w])..c(',  ')..E(({{''},{''},{''}})[w.s])..c(',  ')..(w.wx>1 and c('')or c(''))..c('HĞ§rğßCwäYär ãèFr JChİ.'),j,444,24,5)+10
for h,l in ipairs({{'Ğ£&rÑ„JFMT'},{'Ğ£RYTç'},{'Ğ£&ËàENG]'}})do b.btn(8,594+(h-1)*60,464,56,E(l),function()i.brake(h)end)end
else
j=b.wrap(c('öOÚÎHöUNsz')..E(bP[w.w])..c('H÷İdŞRUJH÷ T+D*iysUFBAe.'),j,444,24,4)+10
j=586
for h,l in ipairs({{'ùÎZWBï'},{'ùB×Dã'},{'ù õ'},{'ù '}})do b.btn(8+(h-1)%2*236,j+Q((h-1)/2)*62,228,56,E(l),function()i.land(h)end)end
b.btn(8,j+124,464,54,c('ö*+Ã ÇÌE-10'),function()i.land(5)end)
end
return
end
local k=aP(a)local m={}if k.hill>0 then m[#m+1]=c('')end
if k.wood>0 then m[#m+1]=c('')end
if k.water>0 then m[#m+1]=c('')end
if k.river and a.m~='plane'then m[#m+1]=c('')end
if k.night then m[#m+1]=c('')end
if k.town and k.town~=i.here(a)then m[#m+1]=c(' ')..o.title(o.Cities()[k.town])end
j=b.wrap(c('ö: ')..(m[1]and table.concat(m,', ')or c('G]d*'))..'.',j,444,24,2)+4
j=606
for h=1,3 do
local u=8+(h-1)*156
b.card(u,j,152,96,function()i.go(h)end)b.bold(u+4,j+8,E((a.m=='plane'and bJ or bR)[h]),144,20,true)b.text(u+4,j+38,a.m=='plane'and(a.wind[h]>0 and c('UNR&Ï ')..a.wind[h]or a.wind[h]<0 and c('UNR u ')..-a.wind[h]or c(''))or v(1,D(i.minutes(a,h)))..c(' '),144,16,true)
b.text(u+4,j+66,c(' ')..i.risk(a,h)..'%',144,17,true)end
j=j+104
local J=a.q and 152 or 228
b.btn(8,j,J,56,c('úDôVT'),i.halt)if a9 then b.btn(a.q and 164 or 244,j,J,56,c('Ğ£'),function()z.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;a.late=a.late+10;a.load=v(0,a.load-6);a.msg=c('÷hMEÛô[ ÁRWFfiè^FÆoM.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,j,J,56,i.here(a)and c('ÙJíÇ$2')or c('Ğ—'),i.fill)end
if a.q then b.btn(320,j,152,56,c('ş '),i.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{'Ğ '},
{'şVtAÏsEîBøQ+AVrHöR=ÁCTõ UÕ T.'},{'ùBT+UCÔNSCY[E]ÁeFÓXFDEoVôÓAÁKÌ×HûúDôVTü&OzDMÜFuRæîCÿÁä@zfGHÙJítIpUTæîVFpye+jJKËHûşEuü =zr CYZFLíÉL]uSdèOë'},
{'ÀPBjÄKKLØOdAKàF TZRCVÖÌ.'})z.reg('runs',{reset=function()i.cur,i.km,i.n,i.best,i.last,i.day,i.rest=nil,0,0,0,nil,nil,0 end,extra=function()return{c=i.cur,km=i.km,n=i.n,b=i.best,r=i.rest}end,
setExtra=function(u)i.cur,i.km,i.n,i.best,i.rest=u.c,u.km or 0,u.n or 0,u.b or 0,u.r or 0 end,day_step=function()local a=i.cur;if a and a.at and(not ac.current or ac.current.cid~=a.h or ac.current.leaveUntil and x()>ac.current.leaveUntil)then i.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(ad)if i.cur then ad[#ad+1]={c('Ğ :RNÏÒRæî ')..o.title(o.Cities()[i.cur.h]),b.go('run')}elseif i.mode()and o.S(b.hero)==ac.current.cid then if i.mode()~='call'then ad[#ad+1]={c('ö  '),b.go('run')}elseif x()>=(i.rest or 0)and#i.offers()>0 then ad[#ad+1]={c('öf K&Q'),b.go('run')}end end
end,screens={run=aX},})
end
