return{[1]=function(dP,bZ,b,z,bb,a,n,J,bc,u)
return function()local c=bb.cur
if not c then a.screen=n.S(a.hero)and'place'or'map';return end
local bL=u()>=c.e
a.header(b('˛^◊HT'),n.title(n.Cities()[c.c])..b('„ ·J”Ih')..bc())a.bold(16,76,b('˜'),100,19)for e=1,c.n do local v=J(300/c.n);local l=120+(e-1)*v;if e<=c.p then a.ink(l,80,v-5,14)else a.box(l,80,v-5,14)end end
a.bold(424,76,c.p..'/'..c.n,50,19)local d=a.wrap(bb.msg or z(bZ[c.k][2])..b(' –†@UI’@S“ÁCË¡ ~‹.'),106,444,22,5)+8
if bb.away()then
for D,k in ipairs(dP)do
if(not k[10]or k[10]==c.k)and d<560 then
local dj=c.u[D]a.card(8,d,464,58,not dj and not bL and function()bb.act(D)end or nil)a.bold(18,d+6,z(k[1]),440,18)a.text(18,d+31,dj and b(' ')or k[2]..b('Ù„Õ~HDI-')..k[3]..(k[4]>0 and b(' ¬∑  +')..k[4]or k[4]<0 and b('„@SE')..k[4]or'')..(k[5]>0 and b('„ Tr’¡')or''),440,16)
d=d+64
end
end
else a.wrap(b('€RC›eC^◊HGıL‘[@^hÁ‹YˆËFe Q«.'),d,444,24);d=d+80 end
local m=bb.grade()a.btn(8,622,464,58,b('ıL‘[@^h¬∑ ')..({b(''),b(' '),b(''),b('ˇ')})[m],function()
if bL or m>=3 then bb.back()else a.confirm(b('ıL‘[ OCHT?'),b('˝SEˇ¡RCS]:*tAKA…N.'),bb.back,b('ı'))end
end)a.bottom(a.go('place'))
end
end,
[2]=function(b,b_,ef,a,n)
return function(fd)local f=a.person
local c6,y,o,cr=a.EduLaw,a.Politics,a.Biz,a.Jobs
if c6 and(c6.prisonDays or 0)>0 then return b('–óˆ¡')end
if y and y.mayorCid>0 then return b('–ú—ç . ')..n.title(n.Cities()[y.mayorCid])end
local aU,p,dh
for Y,S in ipairs(o and o.firms or{})do if S.illegal then dh=true else p=(p or 0)+1;if not aU or S.fmt*10+(S.level or 1)>aU.fmt*10+(aU.level or 1)then aU=S end end end
if aU then
local fc=aU.fmt==9 and b('–•oﬁ&Ò')or aU.fmt>=5 and((aU.level or 1)>=3 and b('–ó')or b('ı‡S˘ —Ñz'))or aU.fmt>=3 and b('–•oÈDL')or b('¿+z&QS')
return fc..(p>1 and b(', : ')..p or'')end
if dh then return b('–¢Uÿ@S˘')end
if cr and cr.current then return cr.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and b_.freed then return b('–ë ˆ¡')end
return b_.vetText(f)or ef.originTitle()end
end,
[3]=function(V,b,b_,a,n,O,t,x)
return function(f,bz)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('–ú—çB…z ˆ.');return false end
local a_,cU,di=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if a_ then a.Jobs.quit();a_.shiftsDone,a_.owed,cU=0,0,f.cash end
local eu=a.noEvents;a.noEvents=true
local bI=a.Week.newLedger(f)for Y=1,bz do
f.satiety=x(f.satiety,60);f.energy=x(f.energy,60);f.illness=0;f.health=x(f.health,45)bI.stopReason=nil;f.cash,f.rentDebt=x(f.cash,cU),di
if a.Week.passNight(bI,'dorm')=='dead'then break end
end
a.noEvents=eu
if not f.alive then return''end
V.gainCraft(f,24,18);f.cash=x(f.cash,cU)+45;f.rentDebt=di
f.stress=O((f.stress or 0)+28,0,100)local ar,i='',t(100)local ds=t(100)<=25+V.craftLevel(f,24)/4
if i<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b('€RCÒÔp.')
elseif i<=30 then f.health=x(20,f.health-30);ar=b('–†◊Uf[˘P›”MJG')end
if a_ and n.S(a.hero)==a_.cid then a.Jobs.current=a_;f.job,f.jobTitle=a_.roleId,a_.posTitle..' ¬∑ '..(a_.employer or'');ar=ar..b('–ú√E∆OYCOZG')end
f.vet={y=a.year,w=1,m=ds and 1 or 0,live=1}b_.add(b('–§. ')..ar,true)return b('˝B[˘BFjAAoFYﬂYehUMPﬁG')..ar..(ds and b('¯B≈A+JG')or'')..b('–ßtﬂuM[P=FQÕ’Pd.')
end
end,
[4]=function(ap,b,R,aD,a,n,t,J,x,L,u)
return function(bz)local g=n.S(a.hero)local a0=bz>7 and R.town(g)or g
R.from=nil
if a0 and a0~=g then
R.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(a0);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()ap.onArrive(a0);if a.Store.swapActiveTown then a.Store.swapActiveTown(a0)end
a.log(b('˜'),b('ıPt›eCˆRNG–≠KFPuC ¡Fd*z’A›e ')..n.title(n.Cities()[a0])..'.')end
if bz>7 and a.Purse then a.Purse.seize()end
R.act,R.resp,R.guard,R.dig,R.total,R.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,bz,0
R.terms,R.asked,R.next=R.terms+1,-99,u()+8+t(4)aD.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local y=a.Politics
if y then
for g,S in pairs(y.fame)do y.fame[g]=S<0 and S or J(S*0.45)end
if a.Mayor then a.Mayor.fall(b('¿zVjPDZPWZ:PÕÊC…—ç.'))end
end
for Y,c in ipairs(ap.contacts)do c.trust=x(5,J((c.trust or 14)*0.75))end
if R.terms<=2 then aD.push(R.terms==2 and'jail_back'or'jail_first',{})else R.next=u()+3 end
end
end,
[5]=function(H,as,V,b,R,a,O,t,J,u)
return function()local f=a.person
local A=a.Code.board()-R.served
if A>0 then return false,R.kind=='death'and b('¿zVj¡œﬂ ÓA^pRCN.')or b('¿H÷Á‹L’f')..a.Code.span(A)..'.'end
if u()-R.asked<14 then return false,b('˛^pWyON[ OP@C+S.')end
return H.tx(function()R.asked=u()local em=O(R.guard-10+f.stats[5]*2+J(V.craftLevel(f,14)/3)-R.terms*8-(R.kills or 0)*12,3,92)
if t(100)<=em then
as.prisonDays=1;R.kind,R.kill=nil,nil
a.err=b('˛^pW⁄dZdfsBƒWy~œ.')else a.err=b('˛^p YÓJG¿^⁄ˆ OYBAeCY]UW O].')end
return true
end)end
end,
[6]=function(H,as,b,R,a,n,J,x,L)
return function(W)local f=a.person
return H.tx(function()R.e=nil
if W then
local bc=as.prisonDays
as.prisonDays=0
local g=n.S(a.hero)or 1
local cL=as.openCase(g,b('¿'),200,L(25*365,bc)+40+L(365,J(bc/4)),10)cL.kills=R.kills;R.kind,R.kill,R.kills=nil,nil,nil
if a.Past then a.Past.add(b('¿yŒ “ˆG–¢LId ˇ‘P —çhDOÛ'),true)end
a.err=b('€ÎXG–óB[IhCLÃIO&˘.')a.screen=n.S(a.hero)and'place'or'map'else
R.dig=20;R.guard=x(0,R.guard-30)local aw=R.late(25);as.prisonDays=as.prisonDays+aw;R.total=R.total+aw;f.health=x(8,f.health-10)
a.err=b('¿  . ˜ +')..a.Code.span(aw)..'.';a.screen='prison'end
return true
end)end
end,
[7]=function(dQ,H,as,b,R,z,a,n,L)
return function()local f=a.person
if not a.jailed()then a.screen=n.S(a.hero)and'place'or'map';return end
if R.e then a.screen='escape';return end
local r=as.prisonDays
a.header(b('–¢ˆBeB')..n.title(n.city(a.hero)),a.Code.left()..(R.terms>1 and b('„WHR^L ')..R.terms or''))a.bar(70,b('–ó'),f.health,100)a.bar(102,b('¯'),f.stress or 0,100)
a.bar(134,b('–£'),R.resp,100)a.bar(166,b('˙'),R.guard,100)a.bold(16,202,b('–ßt s«@&'),448,19)for D,k in ipairs(dQ)do
local d=230+(D-1)*60
local dz=R.act==k[1]a.card(8,d,464,55,function()H.tx(function()R.act=k[1]end)end)
if dz then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dz and'‚óè 'or'')..z(k[2])..(k[1]=='dig'and R.dig>0 and' ¬∑ '..R.dig..'%'or''),440,19)a.text(20,d+30,z(k[3]),440,16)end
a.btn(8,598,110,56,b('˝'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b('¯'),function()a.Week.advanceTurn(L(7,r))end)a.btn(244,598,110,56,b('–ú˘'),function()a.Week.advanceTurn(L(30,r))end)a.btn(362,598,110,56,r<365 and b('˝ ˘')or b('–ì'),function()a.Week.advanceTurn(L(365,r))end)
if R.dig>=100 then a.btn(8,660,149,56,b('–ë!'),function()a.confirm(b('–ë»Œ~Rˆ?'),b('–ïAKˆFHPODNÎ[ˆÙDG–ïA¡FdÕ‘ p» —çhDOÛ'),R.escape,b('–ë'))end)
else a.btn(8,660,149,56,b('˝'),function()local W,j=R.parole();if not W then a.err=j end end)end
a.btn(165,660,150,56,b('¿'),a.go('plea'))a.btn(323,660,149,56,b('–úˆ'),a.go('menu'))a.text(16,728,b('¯BXCSB‘Õ’PdG˜·IsHNÈ—çzˆ'),448,17)
a.text(16,750,b('AÎA~.'),448,17)end
end,
[8]=function(b,C,X,a,u)
return function(g)local f=a.person
local aY=a.Past and a.Past.hero(f)or 0
local at=aY>0 and 35 or 45
local en=not(f.traits and f.traits.record)or u()-(a.Past and a.Past.freed or 0)>=1095
return{{b('Q√Q X'),(f.edu or 1)>=2},{b('√]DI')..X.getFame(g)..b('  ')..at,X.getFame(g)>=at},{b('K~BD')..(aY>0 and b(' (HˆPœRCÔ])')or''),aY>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('¡C —ç^›e'),f.housing~='none'and f.homeCid==g},{b('NW·ABK+&C3›~'),en},{b('N@SBW'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(C.deposit(g)),f.cash>=C.deposit(g)},}end
end,
[9]=function(H,aC,b,C,X,a,n,u)
return function(g)for Y,c in ipairs(C.checks(g))do if not c[2]then return false,b('¯CƒKUEVf')..c[1]..'.'end end
if X.mayorCid>0 then return false,b('ı  —ç.')end
if u()-X.lastRunDay<182 then return false,b('˜+ˆˇCƒjÙL’ ')..(182-u()+X.lastRunDay)..b(' .')end
return H.tx(function()local f=a.person
f.cash=f.cash-C.deposit(g)X.lastRunDay=u()C.camp={cid=g,day=u()+28,pts=0,deb=u()+12}
a.log(b('ı'),b('€ TQPÈ—çÂG–ìX”V&CL’ 4R+SFL& ')..aC.mayor(n.Cities()[g])..'.')return true
end)end
end,
[10]=function(b,C,c8,X,aD,a,n,t,J,x,L,u)
return function(f,g,bI)local p=C.mood(g)if X.approval[g]>65 then p=p-1 end
if n.S(a.hero)~=g then C.away=C.away+1;if C.away>=2 then p=p-4 end else C.away=0 end
if C.debt>0 then C.debt=x(0,C.debt-(C.debtWk or 1));if C.debt==0 then C.debtWk=nil end end
C.susp=x(0,C.susp-1)if C.susp>8 and t(100)<=C.susp/3+L(10,C.took/X.base(g)*20)then
local bQ=C.took
a.Purse.owe(g,bQ)local cL=a.EduLaw.openCase(g,bQ>0 and b('˛]ODÿ')or b('ı'),120+J(L(bQ,4000000)/4),a.Purse.term(g,bQ),7);if a.Code.grand(g,bQ)then cL.grand=1 end
if bI then bI.stopReason=b('–†RB+P«ÍG¯=UW.')end
C.susp=0
return 0
end
if u()>=C.next and n.S(a.hero)==g and X.mayorCid==g then
local e=c8[t(#c8)]if e~=C.last and aD.push(e,{c=g})then C.last=e;C.next=u()+12+t(12)end
end
return p
end
end,
[11]=function(H,V,b,d0,C,X,z,a,n,t,ew,J,x,L,u)
return function()local g=X.mayorCid
local f=a.person
if g<=0 or n.S(a.hero)~=g then a.screen='politics';return end
local q=n.Cities()[g]local e7,c0,dc=X.ensureCityGov(g)local eU,e0,du=X.cityBudgetNumbers(g)
local function ao(aV)return function()local W,j=aV();if not W then a.err=j or b('˜ .')end end end
a.header(b('–ú—ç: ')..n.title(q),b('Ó∆')..a.Purse.short(c0)..b('„ ~yUC')..dc..'%')
a.tabs({b('–ëˆ'),b('˜'),b('˝'),b('–ì')})if a.filter==1 then
local d=206
for Y,a7 in ipairs(d0)do
local cd,ev=C.level(g,a7[1]),ew(q,a7)a.bold(14,d+4,z(a7[2]),226,19)if ev then
for e=1,6 do local l=14+(e-1)*26;if cd>=e*25 then a.ink(l,d+33,22,12)else a.box(l,d+33,22,12)end end
a.text(176,d+29,cd..'%',50,18)a.bold(222,d+28,a.Purse.short(C.cost(g,a7)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a7[1])end,z(a7[2]))a.btn(318,d+4,74,48,'-',ao(function()return C.change(g,a7[1],-25)end))a.btn(398,d+4,74,48,'+',ao(function()return C.change(g,a7[1],25)end))
else
a.text(14,d+30,b('›eCNFˆA’«ﬂW”+'),296,16)a.btn(318,d+4,154,48,b('¿·HM'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b('¯ ')..e7..'%',226,20)
a.btn(244,d+4,110,48,'-2%',ao(function()return X.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',ao(function()return X.adjustTax(g,2)end))d=d+60
a.text(14,d,b(' ')..a.Purse.short(eU)..b(' ¬∑  ')..a.Purse.short(e0)..b(' ¬∑  ')..(du>=0 and'+'or'')..a.Purse.short(du)..b('/'),452,18)
local aH=C.mood(g)a.wrap(b('¯DHUCYÕˆNf')..(aH==0 and'0'or(aH>0 and'+'or'')..string.format('%.1f',aH))..b('%PR+SˆG¯C50%rVoBUhsÂ N[FA0% sÂ ˆ[PÛ'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local aq,k,A=a.Town.menu(g,0,7,606)local dI=a.Town.site(g)for i=k,A do
local j=aq[i]local h=j[1]local m=type(h)=='number'and(q.services[h]or q.business[h])local b3,cl=0,nil
for Y,E in pairs(a.Town.own[g]or{})do if E.k=='m'and E.s==tostring(h)then if E.w then cl=L(cl or 99,E.w)else b3=b3+1 end end end
local bF=h=='park'and b3+((q.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or x(m and m.open or 0,b3)a.bold(14,d+3,z(j[2]),300,19)a.text(14,d+28,(cl and(b('DHM[F+Sf')..cl)or(bF>0 and b(': ')..bF or b('')))..' ¬∑ '..a.Town.effect(g,j),316,16)
local cc=dI and a.Works.plan(g,dI,'build',tostring(h),'city')a.btn(336,d+2,136,48,cc and a.Purse.short(a.Works.usual(g,cc))or b(' '),function()if cc then a.Works.tender(cc)else a.err=b('˜y~]htA›eC…·J”f-w=E√.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b('¿◊:W]Ftu'),function()a.Town.show(g)end)a.btn(244,664,228,56,b('ı '),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('˙'),dc,100)a.text(16,246,b('˝EƒeR+Sf')..X.termWeeksLeft..b('„ JV◊C$')..X.mayorSalary()..b('/+„WH ')..(C.terms+1)..b('  3'),448,17)
local d=276
local function A(eI,aV)a.btn(8,d,464,54,eI,aV);d=d+60 end
A(b('¿  ¬∑ 3  ¬∑  +4'),ao(function()if u()-C.meet<7 then return false,b('¿z¡œ@UIOPR+Sˆ.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()C.meet=u();X.changeApproval(g,4);V.gainCraft(f,16,2);f.stress=L(100,(f.stress or 0)+5);a.err=b('˜eÙSVFz˘»”tI‰q~∆‡~]D.');return true end)
end))A(b('¿H÷UŒﬁ DX˘„ 2Ù'),ao(function()if u()-C.grant<90 then return false,b('¿H÷Á‹OP“A[˘G–ïˇ¡ ')..(90-u()+C.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()C.grant=u()local W=t(100)<=35+J(V.craftLevel(f,16)/2)+f.stats[5]*2
local p=X.big(g,120+(q.class or 1)*110)if W then X.treasury[g]=c0+p;a.err=b('˜X˘BJB')..a.dollars(p)..'.'else a.err=b('˜X˘BYNZf˚˝LMÃ¸.')end
return true
end)end))A(C.debt>0 and b('–ìehs¡f·J”I')..a.dollars(C.debt)or b('ı«Iehs¡ ')..a.dollars(X.big(g,600)),ao(function()if C.debt>0 then return false,b('–ìdM[*E')..a.dollars(C.debtWk or 1)..b('PR+Sˆ.')end
return H.tx(function()C.debt,C.debtWk=X.big(g,690),X.big(g,24);X.treasury[g]=c0+X.big(g,600);a.err=b('˛∆KKUGıO*E')..a.dollars(C.debtWk)..b('PR+SˆF*H˘Ui.');return true end)
end))a.btn(8,d,228,54,b('ı«I ÓœW'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b('–ë»BO&˘'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b('¿ÁLV»e'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b('–£A YDÀ'),function()a.confirm(b('–£ArDB—çO?'),b('˜+ˆˇCƒjRCOCtÙL’r~.'),function()H.tx(function()C.fall(b('€ﬁA YDÀ.'));a.screen='politics';return true end)end,b('–£'))
end);d=d+60
if X.lastActionMsg then d=a.wrap(X.lastActionMsg,d+6,444,22,3)end
a.wrap(b('˙yUC&C22% ZAÓ∆&C+S]EjBÈo:WVNW&NPdG˝C+SA…eBÁCD«›X”V.'),x(d+6,660),444,21,3)
else
local r=q.d
local d=212
local function ci(p,ad)a.bold(16,d,p,170,19);for e=1,10 do local l=190+(e-1)*22;if e<=ad then a.ink(l,d+4,18,14)else a.box(l,d+4,18,14)end end;a.bold(416,d,tostring(ad),50,20,true);d=d+36 end
ci(b('–ú˘'),r.care);ci(b('–ß'),r.clean);ci(b('¿'),r.safe);ci(b('˝'),r.road)
d=d+6
local function aP(k,A)a.text(16,d,k,270,18);a.bold(280,d,tostring(A),186,19,true);d=d+30 end
aP(b('–ñ'),a.num(r.pop));aP(b('–òˇ '),a.num(r.seek));aP(b('–ë'),a.num(r.poor));aP(b('¿'),a.num(q.firms))
aP(b('–†~Z”IALEB~'),a.num(r.births)..' / '..a.num(r.deaths))local M,ac=a.Past.ruinText(g)if M then d=a.wrap(b('–ìeP”D=Ÿ N[f')..M..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b('¿◊›eË'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b('¿X=W~T'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[12]=function(aC,ah,b0)
return function(g,D,eR)local E=ah.plan(g)[D]local M={k='lot',c=eR}if E.t=='obj'then M.b,M.bk='bld',E.k
elseif E.t=='park'or E.t=='church'or E.t=='bank'or E.t=='club'then M.b,M.bk='bld',E.t
elseif E.t=='own'and E.o.k=='m'then M.b,M.bk='bld',tonumber(E.o.s)or E.o.s
elseif E.t=='own'and E.o.k=='clear'then M.b=nil
elseif E.t=='free'then M.b=nil
elseif ah.LAND[E.t]then M.b=E.t
else return false end
b0.drop(g,E)ah.own[g]=ah.own[g]or{}ah.own[g][D]=M
ah.touch();aC.refresh()return true
end
end,
[13]=function(H,al,ah,a,n,b0,x,G)
return function(g,D)local E=ah.plan(g)[D]local i=E.t=='own'and E.o
if not i or i.k~='firm'then return false end
local S,p=b0.firm(i.f)if not S then return false end
return H.tx(function()if(S.acqK or 0)>0 then b0.drop(g,{t='obj',k=S.acqK,u=S.acqU})end
local eZ=al.retail(S)al.closeAndSellFirm(p)ah.own[g][D]={k='lot',b='bld',bk=eZ and 19 or 13,c=x((ah.own[g][D]or{}).c or 0,G(ah.land(g,D)+(a.Items.homePrice(n.Cities()[g])or 400)*0.3))}for K,w in pairs(ah.own[g])do if w.f==S.id and w.k~='lot'then ah.own[g][K]={k='lot',b='bld',bk=13,c=x(w.c or 0,20)}end end
ah.touch()return true
end)end
end,
[14]=function(H,b,y,X,a,n,t,er,ez,az,bH,x,L,u,G,bg,dH,e6)
return function(g,i,p)local f=a.person
if f.cash<p then return false,b('¯  ')..a.dollars(p-f.cash)..'.'end
if u()-er(g,i)<60 then return false,b('ıdﬁCƒDZABÒG¿~ÁMC≈È[˘.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return H.tx(function()local aA,at=bg(g,i),y.need(g,i)
i.n=(i.n or 0)+1
if not e6(g,i)then
bH(g,i,0);dH(g,i)X.addFame(g,-5)if t(100)<=20+y.law(g)*5 then
a.EduLaw.openCase(g,b('¿'),G(L(p,400)/2),15,7)y.msg=az(i)and aA..b('*LÃM N@UAFAK«G¿u«CDABT—Ñ^G˝UAÒÔŸFÙL’R+Sˆ.')
or aA..b('RNﬂ]Àr DX^Gı~MÈZ˘uLG˝UA·JpIPdF‹ÙL’R+Sˆ.')else y.msg=aA..b('WYMÎuÒFK^Îdf˚ÏLMG–ò@ÒIsHC“hDeœ¸.')end
a.log(az(i)and b('¿˘')or b('–ú—ç'),b('ı«ÀRCoŸ.'))return true
end
if p<at then
bH(g,i,1)if i.n>=4 or p<at*0.2 and i.n>=2 then
dH(g,i)y.msg=aA..b('PD¡f˚–úWPiAO Ó¡]Ct¸G¿≈È[˘WˆBC…~M.')
else
i.say=p<at*0.35 and b('˚–≠w∆? –ØRCˆÙ¸G˜BŒEyS.')or p<at*0.7 and b('˚–Ø*EG–ìVjMCHF=]EH¸.')
or b('˚¿AOJG–ïˇ¡Ù‘-‘IH¸.')end
return true
end
f.cash=f.cash-p
bH(g,i,1)if i.k=='plot'then y.take(g,i.i,p)elseif i.k=='permit'then y.perm[y.key(g,i.f,i.b)]={t=u()+180,d=i.d};if y.app and y.app.c==g then y.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then y.roof[g]={e=y.epoch(g),t=u()+180}elseif az(i)then local _=a.Street.get();_.cop[g]=y.chiefEra(g);local T=n.Cities()[g].country;_.heat[T]=x(0,(_.heat[T]or 0)-20)end
y.trail[#y.trail+1]={c=g,s=p,r=ez(g,i,p),w=12,h=az(i)and 1 or nil}y.msg=aA..(i.k=='plot'and b('W&N“≈Àf˚–óË&Cz» zœG˝FŒ~¸G–£DÍPFJCSEBK^.')
or i.k=='permit'and b(' DM*»…f˚–≠X⁄PR¡œ ≈T¸G–†UCDNr~.')or i.k=='roof'and b(' pNÎTCeB≈ÍqNPR¡f˚–óÃI¡WK]¸G¿X~BqN.')
or az(i)and b('ﬂ‡¡ﬂuÒPW—ÑFBA T◊G–ë’ V uPM›OEG–¢LIuÒRU TˆR+Sˆf')..a.dollars(y.chiefFee(g))..'.'
or b(' ŸDN*ÀqHN ¡P ToG˚˛CS? ¯CRT⁄ES¸.'))a.log(az(i)and b('¿˘')or b('–ú—ç'),(az(i)and b('€@⁄VjZpIRJ&^rŸ˘f')or b('€@⁄VjZpIÈ—çHf'))..a.dollars(p)..'.')
return true
end)end
end,
[15]=function(H,b,y,X,ah,a,n,O,az,eH,x,bg)
return function()local g,i,f=n.S(a.hero),y.deal,a.person
if not g or not i or X.mayorCid==g and not az(i)or i.k=='case'and not a.EduLaw.legalCase and not y.msg then a.screen=g and'place'or'map';return end
local q=n.Cities()[g]local b1=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(b('–†VjÕ’WNS'),n.title(q))local aA,e=bg(g,i),eH(g,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aA,cid=g,craftId=az(i)and 24 or 16,slot=az(i)and 71 or 70},nil)
a.bold(136,78,(az(i)and b('¯J&rŸ˘A')or b('–ú—ç '))..aA,334,20)a.text(136,108,e==nil and b('–ëL¡ ŸFƒRC=N')or e and b('–ìVj«FL¡G–ò@ DHM')or b('–ìVj«F√œG˝Cy]'),334,17)
a.text(136,134,b('¿jÍP DOf')..y.lawWord(g),334,17)a.text(136,160,b('ı›eC')..q.d.safe..'/10 ¬∑ '..b('  ')..a.dollars(f.cash),334,17)if y.msg then
local d=a.wrap(y.msg,216,444,27)
a.btn(8,x(380,d+24),464,68,b('˝'),function()y.msg,y.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or b1 end)a.bottom(function()y.msg,y.deal=nil,nil;a.screen=b1 end)return
end
if az(i)and y.paid(g)then
a.wrap(b('˚ı¡WK]FeWMG–êP MFM¸G˛ˆR+Sˆﬁ~M ')..a.dollars(y.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b('¿L√»QM'),function()H.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(b1));return
end
local bq=i.k=='plot'and b('¯UﬁDÍ ˘S^FKW]f')..ah.nameOf(g,i.i)or i.k=='case'and b('¯‹sÂISf')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and b('¯‹OUf')..y.title(i.f,i.b)or i.k=='roof'and(y.roofed(g)and b('˙ﬁCzÂ NPdFˇ¡@f')..y.roofed(g)..b('G–úÁ‹‰M')or b('¿DIK~B…iNPRsuœ@S'))
or b('¿DIKŸ˘WYMP@≈ˆ DeÔfCy‡ƒFUCH')local d=a.wrap(i.say or bq..'.',208,444,24,3)local k,A=a.Odds.guess(y.need(g,i),g*83+(az(i)and 1 or 2))
d=a.wrap(k and e~=false and b('¿- tF^ÙSVÀR‹')..a.dollars(k)..b('‚Äì')..a.dollars(A)..'.'or b('˜ÊEu NF√]G˙& QM y]EuÒF≈ÈJEA.'),x(d+4,262),444,21,2)
local function ao(aV)return function()local W,j=aV();if not W then a.err=j or b('˜ .')end end end
d=x(d+6,312)if e==nil then a.btn(8,d,464,52,b('˜=JBO»¬∑ 2ÙF$5'),ao(function()return y.ask(g,i)end))end
i.sum=O(i.sum or 50,5,x(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for K=0,2 do local p=ab*({1,5,20})[K+1]a.btn(8+K*156,428,152,50,'+'..p,function()i.sum=i.sum+p end)
a.btn(8+K*156,482,152,50,'-'..p,function()i.sum=x(5,i.sum-p)end)end
a.btn(8,540,464,64,b('¿XÁ÷ﬂuÒ ')..a.dollars(i.sum),function()if(i.n or 0)>0 then ao(function()return y.offer(g,i,i.sum)end)();return end
a.confirm(b('˝»«À?'),a.dollars(i.sum)..b('G–ß√œhYTNqÁNr»KŸ˘ˆG˛wL¡FSNP¡WOF‹ˇ¡“A[˘B—çwÁNPf⁄B.'),ao(function()return y.offer(g,i,i.sum)end),b('˝'))
end)a.wrap(b('–©+ÂhuÒrNqNftÕÊCJFtÈUCXˆG˜RVÙSV^P ToNC¡Ro»sV.'),612,444,21,4)
a.bottom(a.go(b1))end
end,
[16]=function(X,ea,ah,a,n,O,x,L,G)
return function(g,S,A,r,cC)local q=n.Cities()[g]local c,p=q.class or 1,ah.districts(q)local bw,dl=r==1 and p>1,r==p and p>1 or p==1
local bA=q.d or{}local eT=(bA.poor or 0)/x(1,bA.pop or 1)
local eF=(bA.seek or 0)/x(1,(bA.seek or 0)+(bA.work or 0))local ac={}local function v(ad,bM,bC)ad=G(ad);if ad~=0 then ac[#ac+1]={ad,bM,bC}end;return ad end
local h=62
h=h+v(-ea[A]*(S==3 and 6 or 11)*(bw and 1.7 or dl and 0.6 or 1)*(cC and 0.4 or 1),'–¥—ã–º –∏ –≥—Ä–æ—Ö–æ—Ç','smoke and noise')
h=h+v(-(c-1)*(bw and 13 or dl and 2 or 6),bw and'—Ü–µ–Ω—Ç—Ä –±–æ–≥–∞—Ç–æ–≥–æ –≥–æ—Ä–æ–¥–∞'or'–≥–æ—Ä–æ–¥ –Ω–µ–±–µ–¥–Ω—ã–π',bw and'the centre of a rich town'or'the town is not poor')h=h+v(L(26,eT*45),'–≥–æ—Ä–æ–¥—É –Ω—É–∂–Ω—ã –¥–µ–Ω—å–≥–∏','the town needs money')h=h+v(L(24,eF*170),'–ª—é–¥—è–º –Ω—É–∂–Ω–∞ —Ä–∞–±–æ—Ç–∞','people need jobs')
local cV=a.Ward.info(g,r).wealth
if p>1 then h=h+v((5-cV)*2,cV>5 and'—Ä–∞–π–æ–Ω –±–æ–≥–∞—Ç—ã–π'or'—Ä–∞–π–æ–Ω –±–µ–¥–Ω—ã–π',cV>5 and'a rich district'or'a poor district')end
if bw and c>=2 then h=h+v(-10,'–∂–∏—Ç–µ–ª–∏ —Ü–µ–Ω—Ç—Ä–∞ –Ω–∞–ø–∏—à—É—Ç –∂–∞–ª–æ–±—É','the centre will complain')end
h=h+v(L(8,X.getFame(g)/8),'–≤–∞—Å –∑–¥–µ—Å—å –∑–Ω–∞—é—Ç','you are known here')if a.person.traits and a.person.traits.record then h=h+v(-12,'—É –≤–∞—Å —Å—É–¥–∏–º–æ—Å—Ç—å','you have a record')end
table.sort(ac,function(l,d)return math.abs(l[1])>math.abs(d[1])end)return O(h,2,97),ac
end
end,
[17]=function(H,b,y,a,t,u)
return function(g,S,A,r,cC)local f,p=a.person,y.fee(g)if y.app then return false,b('˙ÔÕﬁCOQz ˆ.')end
local e=y.key(g,S,A)if(y.deny[e..':'..r]or 0)>u()then return false,b('–óÃICYÓJG˜VBL’ ')..(y.deny[e..':'..r]-u())..b('@.FZA≈hOu.')end
if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(60)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
y.app={c=g,f=S,b=A,d=r,k=cC and 1 or nil,t=u()+6+t(9)}a.log(b('–ë'),b('¿~◊E‰Uf')..y.title(S,A)..'.')return true
end)end
end,
[18]=function(b,y,a,t,u)
return function()local k=y.app
if not k then return end
y.app=nil
local e=y.key(k.c,k.f,k.b)local c,ac=y.chance(k.c,k.f,k.b,k.d,k.k)local h
if t(100)<=c then y.perm[e]={t=u()+180,d=k.d,k=k.k};h=b('–†UCKUf')..y.title(k.f,k.b)..b('G˝DNr~.')
else
y.deny[e..':'..k.d]=u()+60
local M;for Y,l in ipairs(ac)do if l[1]<0 then M=b(l[2],l[3]);break end end
h=b('˙: ')..y.title(k.f,k.b)..(M and b('G¿z=f')..M or'')..'.'end
a.log(b('–ë'),h)return h
end
end,
[19]=function(al,b,y,a)
return function(g,S,A)local l=y.granted(g,S,A)if not l then return false,b('¯‹OUCeË.')end
local cF=l.k and y.filterCost(S)or 0
if a.person.cash<al.FORMATS[S][4]+al.start(S)+cF then return false,b('¯ ')..a.dollars(al.FORMATS[S][4]+al.start(S)+cF)..'.'end
local W,w=al.openNew(g,S,al.start(S),nil,false,A)if not W then return false,w end
a.person.cash=a.person.cash-cF
y.perm[y.key(g,S,A)]=nil
y.settle(al.firms[#al.firms],l)return true
end
end,
[20]=function(H,al,b,y,X,ah,a,n,O,J,x,L,u)
return function()local g,i=n.S(a.hero),y.pick
local q=g and n.Cities()[g]if not q or q.ghost or not i then a.screen='business';return end
local p=ah.districts(q)i.d=O(i.d or p,1,p)local aT=al.chosenBranch or 1
a.header(b('–†UC∆‰~Dÿ'),y.title(i.f,aT))local k=y.app
if k then
a.wrap(b('˛^p OQz Nf')..y.title(k.f,k.b)..', '..n.title(n.Cities()[k.c])..b('G˙N@hL’ ')..x(1,k.t-u())..'.',90,444,28)
if k.c==g and X.mayorCid~=g then a.btn(8,230,464,62,b('¿⁄Vj÷È—çH'),function()y.go({k='permit',f=k.f,b=k.b,d=k.d})end)end
a.btn(8,304,464,62,b('˙»‰U'),function()H.tx(function()y.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local l=y.granted(g,i.f,aT)if l then
a.wrap(b('–†UC√f')..a.Ward.name(g,l.d or 1)..b(', ˇ¡  ')..l.t-u()..b('G˝SEYHN[P —ç^ OuFDÍrRŒEeﬁCY¡.')..(l.k and b(' ¿ECÔœ —ÑZÂfˇ¡ ')..a.dollars(y.filterCost(i.f))..'.'or''),90,444,27)
local dm=al.FORMATS[i.f][4]+al.start(i.f)+(l.k and y.filterCost(i.f)or 0)a.btn(8,260,464,70,b('˙ ¬∑ ')..a.dollars(al.FORMATS[i.f][4]+al.start(i.f)+(l.k and y.filterCost(i.f)or 0)),function()if a.person.cash<dm then al.credit(dm,a.upper(y.title(i.f,aT)),function()return y.open(g,i.f,aT)end);return end
local W,j=y.open(g,i.f,aT)if W then a.screen='business';a.filter=1;a.navFilter=true else a.err=j end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('–ì '),448,20)local v=J(464/p)for e=1,p do
a.btn(8+(e-1)*v,102,v-4,54,p==1 and b('–£ ')or a.Ward.name(g,e),function()i.d=e end)
if e==i.d then a.ink(14+(e-1)*v,148,v-16,5)end
end
a.btn(8,166,464,54,(i.k and'‚óè 'or'‚óã ')..b('¿·÷—ÑZÂ„ ')..a.dollars(y.filterCost(i.f)),function()i.k=not i.k end)local c,ac=y.chance(g,i.f,aT,i.d,i.k)a.bar(236,b('–®'),c,100)
local d=280
for e=1,L(5,#ac)do a.bold(16,d,(ac[e][1]>0 and'+'or'')..ac[e][1],60,19);a.text(80,d,b(ac[e][2],ac[e][3]),384,19);d=d+28 end
d=432
local function ao(aV)return function()local W,j=aV();if not W then a.err=j or b('˜ .')end end end
a.btn(8,d,464,62,b('¿~»‰UC¬∑ 1ÙF')..a.dollars(y.fee(g)),ao(function()return y.file(g,i.f,aT,i.d,i.k)end))if X.mayorCid==g then
a.btn(8,d+72,464,62,b('¿~p»i^W'),function()
a.confirm(b('¿~p»i^W?'),b('–ëDHF‹eﬁMFTÈ—çPË¡ÕAG–£¡ ~yUFA—çÈÁN s«[ .'),function()y.sign(g,i.f,aT,i.d)end,b('¿'))
end)else a.btn(8,d+72,464,62,b('¿⁄Vj÷È—çH'),function()y.go({k='permit',f=i.f,b=aT,d=i.d})end)end
a.wrap(b('˙N*z¡ÙL’ ~Ô-C+SG¿”CYÓBÁ‹ƒOI≈hOu ZA≈ˆ YOFBÃIK‰V»VBL’@B[˘.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[21]=function(H,b,C,y,X,ed,z,a,x)
return function()local E=y.office()if not E then a.screen='deals';return end
local g=E=='mayor'and X.mayorCid or y.clerk().cid
a.header(b('˛  '),E=='mayor'and b(' —ç')or y.clerk().posTitle)local d=78
for Y,h in ipairs(ed)do
a.card(8,d,464,124,function()H.tx(function()y.st=h[1];return true end)end)if y.st==h[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(y.st==h[1]and'‚óè 'or'‚óã ')..z(h[2])..(h[1]=='take'and' ¬∑ +'..a.dollars(y.income(g))..b('/')or''),430,21)a.wrap(z(h[3]),d+42,432,23,3)d=d+134
end
local r=E=='mayor'and C.susp or y.dirt
a.bar(d+6,b('˜'),r,100)a.wrap((y.st=='honest'and E=='clerk'and b('˝EzA+Sf')..x(1,12-y.honor)..'. 'or'')
..b('¿jÍP DOf')..y.lawWord(g)..b('G–ßt u DHFtÕDC=~«W+.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[22]=function(aK,H,o,as,b,z,a,n,t,bo,x,u)
return function(e)local f,g=a.person,n.S(a.hero)local w,D=o.find(f,e)if not w or not g then return false end
if bo(w)then return false,b('–õUCˇ¡@DN.')end
local _,aO=as.localClinicState(g)if _~='open'then return false,aO end
local p=o.price(e,w.s)if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(240)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
local df,eE,eq=o.odds(e,w.s)local M=t(100)if M<=eq then o.die(e,b('˙L˘ BAdG–•≈WSJP¡Fw⁄.'));return true end
if aK[e][5]then f.energy=x(5,f.energy-40)end
local i=t(100)if i<=df then table.remove(f.ail,D);o.msg=z(aK[e][1])..b(': .')elseif i<=df+eE then w.h=u()+182;w.s=x(1,w.s-1);o.msg=z(aK[e][1])..b('fX’IM‡G–ßL’r~BUC=EKjM.')
else w.f=u();o.msg=z(aK[e][1])..b(':RCK⁄G–úÁ‹K‰V»ˇ¡ O.')end
a.log(b('–ë˘'),o.msg)return true
end)end
end,
[23]=function(H,o,as,b,a,n,u)
return function()
local f,g=a.person,n.S(a.hero)if not g then return false,b('ıOA√IÊE›eË.')end
local _,aO=as.localClinicState(g)if _~='open'then return false,aO end
if f.cash<8 then return false,b('˙  $8.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-8;f.exam=u()local p=0
for Y,w in ipairs(f.ail or{})do if not w.v then p=p+1;w.v=1 end end
o.msg=p>0 and b('ıORZ[q-wspJG¯AX’FEYePRCJ.')or b('ıOrJFKDJqÓJf˚–ì~U¸G¯V⁄E…=Ÿ.')
return true
end)end
end,
[24]=function(H,o,as,b,a,n,x)
return function()
local f,g=a.person,n.S(a.hero)local i=f.inj
if not i or i.c then return false,b('–¢OﬁCQ.')end
if not g then return false,b('ıOA√IÊE›eË.')end
local _,aO=as.localClinicState(g)
if _~='open'then return false,aO end
if f.cash<12 then return false,b('¯ $12.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-12;i.c=1;i.w=x(1,math.ceil(i.w*0.6));o.msg=b('¯JÁZAqoGÏ¡ÕDCA’ ”ÁU.');return true end)
end
end,
[25]=function(aK,o,b,z,a,n,bo,L)
return function(f)local ac,h={},0
local function v(p,bM,bC)if p>=0.1 then h=h+p;ac[#ac+1]={p,b(bM,bC)}end end
v(o.ageRisk(f),'–≤–æ–∑—Ä–∞—Å—Ç','age')
for Y,w in ipairs(f.ail or{})do
if w.v or w.s>=2 then local r=aK[w.k];if r[3]>0 and not bo(w)then v(w.s==3 and L(90,r[3]*40)or w.s==2 and r[3]*9 or r[3]*2.5,a.lower(z(r[1])),a.lower(z(r[1])))end end
end
local K,q=a.Jobs and a.Jobs.current,n.city(a.hero)if K and(K.load or 1)>=2 then v((K.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'–æ–ø–∞—Å–Ω–∞—è —Ä–∞–±–æ—Ç–∞','dangerous work')end
if(f.health or 80)<40 then v((40-f.health)*0.8,'—Å–ª–∞–±–æ–µ –∑–¥–æ—Ä–æ–≤—å–µ','poor health')end
if(f.illness or 0)>=2 then v(f.illness*12,'—Ç—è–∂—ë–ª–∞—è –±–æ–ª–µ–∑–Ω—å','a serious illness')end
if(f.satiety or 60)<20 then v(15,'–≥–æ–ª–æ–¥','hunger')end
if f.housing=='none'and not f.tent then v(4,'–Ω–æ—á—ë–≤–∫–∏ –Ω–∞ —É–ª–∏—Ü–µ','nights in the open')end
if q and q.d and q.d.safe and q.d.safe<=4 then v((5-q.d.safe)*0.22,'–æ–ø–∞—Å–Ω—ã–π –≥–æ—Ä–æ–¥','a dangerous town')end
v(0.6,'—Å–ª—É—á–∞–π','chance')table.sort(ac,function(l,d)return l[1]>d[1]end)return L(99,h),ac
end
end,
[26]=function(aK,o,V,dW,b,ec,z,a,n,bo,L,u,G)
return function()local f=a.person
local M,ac=o.risk(f)a.header(b('–ó'),a.years(V.age(f))..b('„*+S e ')..V.healthCap(f))a.bar(76,b('–ó'),f.health,100)a.bold(16,108,b('–†pﬁLNIB~f')..(M<1 and'<1'or tostring(G(M)))..'%',448,22)
local h=''for e=1,L(4,#ac)do h=h..(e>1 and', 'or'')..ac[e][2]..' '..(ac[e][1]<1 and'<1'or tostring(G(ac[e][1])))end
local d=a.wrap(b('–òÙŒE‡ N[f')..h..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function ao(aV)return function()local W,j=aV();if not W then a.err=j or b('˜ .')else a.err=o.msg end;o.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,V.illName(f.illness),420,19);a.text(18,d+32,b('‰DBZA:PO ZATDÿ'),420,16);a.bold(446,d+12,'‚Ä∫',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,z(dW[f.inj.k][1]),300,19);a.text(18,d+32,b('s¡ÙL’R+Sf')..f.inj.w..(f.inj.c and b(' ¬∑ ')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b('–ì ¬∑ $12'),ao(o.heal))end
d=d+64
end
if a.Maim and n.S(a.hero)then local bU=a.Maim.rows(f,d);if o.msg then a.err=o.msg;o.msg=nil end;d=bU end
local bg=0
for Y,w in ipairs(f.ail or{})do
if(w.v or w.s>=2)and d<540 then
bg=bg+1
a.card(8,d,464,58);a.bold(18,d+6,z(aK[w.k][1])..' ¬∑ '..z(ec[w.s]),320,18)
a.text(18,d+32,bo(w)and b('M‡Fˇ¡@f')..w.h-u()or z(aK[w.k][2]),320,16)if not bo(w)then
a.btn(344,d+6,122,46,b('–õ'),function()local c,N,r=o.odds(w.k,w.s)a.confirm(z(aK[w.k][1]),a.upper(z(aK[w.k][6]))..', '..a.dollars(o.price(w.k,w.s))..b('G€MWVtf')..c..b('%F‘NÎK~f')..L(100-c,N)..'%'..(r>0 and b('G–†pﬁLNI∆DXf')..r..'%'or'')..'.',ao(function()return o.treat(w.k)end),b('–õ'))
end)end
d=d+64
end
end
if bg==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b('€RŒE…DNG–≠weF‹YjCX’A=JBXQfOP›~ DM*HA”Y.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b('˙Y„ 2ÙF$8'),ao(o.exam))a.btn(244,610,228,62,b('–ë˘'),a.go('clinic'))if f.exam then a.text(16,582,b('¿”+&h”Y@Rsf')..u()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[27]=function(a,n,aQ,x,G)
return function(g,j)
local q,aq=n.Cities()[g],{}if j=='plane'then
local c3,bU=n.xy(q.cells[1])for U,c in ipairs(n.Cities())do if U~=g and not c.ghost and(c.air or c.class>=3)then
local dN,dO=n.xy(c.cells[1]);local r=x(aQ(c3-dN),aQ(bU-dO));local aj={}for e=0,r do aj[e+1]=1+G(c3+(dN-c3)*e/r)+G(bU+(dO-bU)*e/r)*a.cols end
if r>=4 then aq[#aq+1]={U,r,aj}end
end end
else
local aW,i,e,bB={},{},1,{}for Y,c in ipairs(q.cells)do aW[c]=0;bB[c]=0;i[#i+1]=c end
if q.stop and not aW[q.stop]then aW[q.stop]=0;bB[q.stop]=0;i[#i+1]=q.stop end
local dF={[g]=true}while e<=#i do
local D=i[e];e=e+1
local h=n.S(D)if h and not dF[h]and not n.Cities()[h].ghost and(j~='train'or n.Cities()[h].station)then
dF[h]=true
local aj,k={},D
while k and k~=0 do table.insert(aj,1,k);k=aW[k]end
if#aj>=3 then aq[#aq+1]={h,#aj-1,aj}end
end
if bB[D]<60 then for r=1,6 do
local K=n.near(D,r)if K and not aW[K]and(j=='train'and n.railed(D,K)or j~='train'and n.road(D,K))then aW[K]=D;bB[K]=bB[D]+1;i[#i+1]=K end
end end
end
end
table.sort(aq,function(k,A)if k[2]~=A[2]then return k[2]<A[2]end;return k[1]<A[1]end)
return aq
end
end,
[28]=function(br,am,F,a,J,x,L,u,eQ,G,fb)
return function()local K,j=am.current,F.mode()if not j then return{}end
local aG=K.cid..':'..u()..':'..j..F.n
if F.day and F.day.k==aG then return F.day.l end
local ax,ar=fb(K.cid,j),{}local ex=j=='call'and 9 or({14,22,34,99})[F.grade()]*(j=='plane'and 2 or 1)while#ax>2 and ax[#ax][2]>ex do ax[#ax]=nil end
for e=1,L(3,#ax)do
local k,A=J((e-1)*#ax/L(3,#ax))+1,J(e*#ax/L(3,#ax))
local v=ax[k+a.roll(K.cid*7+e,u()+F.n,A-k+1)-1]local N=x(1,G(v[2]*eQ(j)))ar[e]={to=v[1],d=v[2],path=v[3],h=N,pay=x(3,G(K.weeklyPay*((j=='call'and 0.06 or 0.1)+N*0.016))),g=a.roll(K.cid+e,u()+5,#br)}end
F.day={k=aG,l=ar}return ar
end
end,
[29]=function(a,n,J)
return function(c)local k,A=c.path,c.n
local aW,a0=J((c.i-1)*(#k-1)/A)+1,J(c.i*(#k-1)/A)+1
local h={a=aW,b=a0,hill=0,wood=0,water=0}for e=aW+1,a0 do
local N=k[e]if N<=a.totalHex and N>=1 then
if n.W(N)then h.water=h.water+1 elseif n.T(N)==3 then h.hill=h.hill+1 elseif n.B(N)==1 then h.wood=h.wood+1 end
if e>1 and n.stream(k[e-1],N)then h.river=true end
local q=n.S(N);if q and e<#k and q~=c.h and q~=c.to and not n.Cities()[q].ghost then h.town=q end
end
end
h.night=(c.clock%24)>=21 or c.clock%24<5
return h
end
end,
[30]=function(H,am,b,F,a,n,O,t,L,u,G,cZ,bT)
return function(E)local K,f=am.current,a.person
if F.cur then return false end
if F.mode()=='call'and u()<(F.rest or 0)then a.err=b('¯VPVÕNÙL’@f')..F.rest-u()..'.';return false end
if n.S(a.hero)~=K.cid then a.err=b('–†R=N[P›eCOY.');return false end
if f.energy<45 then a.err=b('–óB≈IDRCTˆ:R‹45Õ~HD.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b('ıORCƒDZPdP .');return false end
if K.lastShiftDay==u()or(a.hour or 8)>12 then a.err=b('˜Œ~r]G–†ﬁ~« ‘H.');return false end
return H.tx(function()local c={m=F.mode(),h=K.cid,to=E.to,path=E.path,d=E.d,hrs=E.h,pay=E.pay,g=E.g,n=#E.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local dp=c.m=='call'and O(G(E.d/2),2,4)or O(G(E.d/3),3,6)if c.m=='plane'then c.n=dp else c.q=L(1,dp/c.n)end
if c.m=='call'then F.rest=u()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+t(14)elseif c.m=='plane'then c.pax=4+t(a.year<1950 and 8 or 40)end
F.cur=c;K.lastShiftDay=u();cZ(c);bT(c);a.screen='run'return true
end)end
end,
[31]=function(V,am,F,a,O,t,x)
return function(c,ai)local f=a.person
c.late=c.late+(ai.t or 0);c.load=O(c.load+(ai.l or 0),0,100);c.z=c.z+(ai.z or 0);c.fuel=O(c.fuel+(ai.fu or 0),0,100)c.used=c.used+x(0,ai.t or 0);c.clock=c.clock+(ai.t or 0)/60
f.cash=f.cash+(ai.c or 0);f.mood=O((f.mood or 60)+(ai.m or 0),0,100)
if ai.f and a.Politics then a.Politics.addFame(c.h,ai.f)end
if ai.k then V.gainCraft(f,am.current and am.current.craftId or 19,ai.k)end
if ai.r and t(100)<=ai.r then F.crash(c)end
end
end,
[32]=function(V,am,bm,a,O,x,G,bO)
return function(c,e)local h,K=bO(c),am.current
local M
if c.m=='plane'then M=e==1 and 3+h.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local dD=c.m=='train'and 0.5 or 1
M=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+(bm.ADD[c.wx]+(c.wx==5 and(h.hill>0 or h.river)and 8 or 0))*dD
M=M*({0.35,1,1.4+(bm.FAST[c.wx]-1.4)*dD})[e]end
M=M*(1+x(0,c.z-40)/50)*(1.15-V.craftLevel(a.person,K and K.craftId or 19)/160)
return O(G(M*(c.q or 1)),1,85)end
end,
[33]=function(H,cp,b,F,z,ei,a,n,O,t,bd,x,L,G,bO,bT)
return function(e)local c=F.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b('˜=JBKoMCo.');return false end
return H.tx(function()local h,f=bO(c),a.person
local i=c.q or 1;c.sp=e
local j,eV=F.minutes(c,e),F.risk(c,e)c.msg=nil
c.late=c.late+j-(c.q and c.hrs*60/c.n*1.04 or G(c.hrs*60/c.n*1.04));c.used=c.used+j;c.clock=c.clock+j/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*i)+(h.night and 5*i or 0)if c.m=='plane'then c.fuel=c.fuel-G(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*i-L(12,h.hill*5*i)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b('¿ﬁJF·PDJG¿XdBK&ÚËUÛ')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or G(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=x(0,c.load-40);c.used=c.used+90;c.msg=b('–ëADG˜SA∆ƒuF@ D⁄iG–ëUo*z’A∆SŒÛ')
else c.late=c.late+40;c.used=c.used+40;c.msg=b('–ëUoﬂuZ[G˜eÈo‘ A T&DH@ELAAyO].')end
end
if t(100)<=eV then
local be=t(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and t(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..z(ei[c.m][be])bd(c,12+t(18));c.load=x(0,c.load-5-t(14))if t(100)<=7 then F.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and h.town and not c.q then local p=t(9)-4;c.pax=O(c.pax+p,2,40)end
if c.q and c.m=='bus'and F.here(c)and c.stop~=c.i and not(c.i>1 and n.S(c.path[c.i+1])==n.S(c.path[c.i]))then
c.load=x(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b('˙D◊VÀ*HJG–¢HCYSAƒAALIOÓ ˆ y —ç^P.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=t(3),s=t(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=t(4),g=1}else F.arrive()end
return true
end
bT(c)local q=c.q and F.here(c)if q and q~=c.seen then c.seen=q;c.msg=(c.msg and c.msg..' 'or'')..b('€P—äÚ›e ')..n.title(n.Cities()[q])..(c.m=='train'and'.'or b('G–óÃI√IsOT.'))end
if not c.broken and t(100)<=55*i then
local ax=#cp[c.m];local w=t(ax);if w==c.last then w=w%ax+1 end
c.ev=w;c.last=w
end
return true
end)end
end,
[34]=function(H,b,F,a,O,t,eA,x,L)
return function()local c=F.cur
if not c or c.ev or c.fin then return false end
local q=c.q and F.here(c)if c.z<10 and not(q and c.m=='bus'and c.stop~=c.i)then a.err=b('€ ˇ¡RCDJFAƒ~÷ÃI^.');return false end
return H.tx(function()c.z=x(0,c.z-22);eA(c,{t=q and c.m=='bus'and 8 or 15})c.msg=b('¿·ŸG¯⁄AKZFst &.')if q and c.m=='bus'and c.stop~=c.i then local ar,dv=t(5),t(6);c.stop=c.i;c.pax=O(c.pax-ar+dv,2,40);c.load=L(100,c.load+6);c.msg=b('˙D◊VTG€Ÿf')..ar..b('FÿŸf')..dv..'.'end
return true
end)end
end,
[35]=function(H,b,F,a,O,t,bd,x,L,G)
return function(e)local c=F.cur;local S=c.fin
local at=O(4-G((S.w+S.s+(S.wx>1 and 2 or 0))/2.4),1,3)return H.tx(function()c.fin=nil
if e==at then c.load=L(100,c.load+6);c.msg=b('ıDÚÒI@ÒG˝œhYJÙ√.')elseif e<at then bd(c,8);c.msg=b('–óQjZAO‹AKA*LHÔÎ‡sﬁ j√O.')
else c.load=x(0,c.load-22);c.msg=b('¿HÚLHÎB =G–ßt~œrA^.');if e-at>1 and t(12)==1 then F.crash(c)end end
if a.person.alive then F.arrive()end
return true
end)end
end,
[36]=function(H,b,F,a,t,x,L)
return function(e)local c=F.cur;local S=c.fin
return H.tx(function()if e==5 then
if c.fuel<12 then a.err=b('¯Beh≈RCQMÕU=.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;S.w=t(4);return true
end
c.fin=nil
local dy=(e-S.w)%4
if dy==0 then c.load=L(100,c.load+8);c.msg=b('˜SA‰PNOFFTPﬂÃG¿dÂ J.')elseif dy==2 then c.load=x(0,c.load-25);c.msg=b('ıNL“XJPWoG¿X” QZFsjB…QZ.');if t(100)<=5 then F.crash(c)end
else c.load=x(0,c.load-10);c.msg=b('–ëÍVPNLG˜SA∆~‹XÃFK^Î≈FK^rVˇJpIAS.')end
if a.person.alive then F.arrive()end
return true
end)end
end,
[37]=function(V,am,b,d5,F,z,cv,a,n,O,J,x,L,u,G)
return function()local c,K,f=F.cur,am.current,a.person
local cD=c.back and c.h or c.to
local cK=x(1,G(c.used/60))if c.q and c.plan then c.late=G(c.used-c.plan)end
if K then K.leaveUntil=u()+J(cK/12)+6 end
f.energy=x(8,f.energy-G(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=G(c.late);c.load=G(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b('¯Bu]hJZAKœh.')end end
F.quiet=true
local W=cv.ride(cK,'ride',n.Cities()[cD].cells[1])F.quiet=nil
if not W or not f.alive then F.cur=nil;return end
F.km=F.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bG,m=c.late+(c.out or 0),3
if bG>10 then m=m-1 end;if bG>45 then m=m-1 end;if bG>120 then m=m-1 end;if c.load<75 then m=m-1 end;if c.load<45 then m=m-1 end
if c.m=='call'then m=c.stars and x(0,c.stars-(m<2 and 1 or 0))or 0 end
m=x(0,m)local aB=G(c.pay*({0.2,0.6,1,1.35})[m+1])F.n=F.n+1;F.best=x(F.best,c.d*10)f.cash=f.cash+aB
local h=({b('–†PSÕÍ^.'),b('˝JFA‡].'),b('–• .'),b('–† T*EYi.')})[m+1]
h=h..' '..(bG>5 and b('˙KË&Fo‘f')..bG or b('ı'))..'. '..z(d5[c.m])..': '..c.load..'%. '..b('–† ')..a.dollars(aB)..'.'if K then
K.leaveUntil=0;K.shiftsDone=L(6,(K.shiftsDone or 0)+O(G(cK*2/8),1,4));K.lastShiftDay=u()
local aJ=1+m;V.gainCraft(f,K.craftId or 19,aJ);h=h..' '..V.craftName(K.craftId or 19)..' +'..aJ..'.'end
if F.n%6==0 and F.n<=18 then h=h..b(' ıi@VLZArJÛ')end
a.log(b('–†'),n.title(n.Cities()[c.to])..'. '..h)
F.cur=nil;F.last=(c.msg and c.msg..' 'or'')..h
a.Items.syncHousing();a.screen='run'end
end,
[38]=function(H,b,F,a,t,x,cZ,bT)
return function()local c,f=F.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b('˜=JBƒMÃ:R‹30Õ~HD.');return false end
if(a.hour or 8)>16 then a.err=b('¯B]IRCƒD«G–£H.');return false end
return H.tx(function()local i={};for e=#c.path,1,-1 do i[#i+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and x(0,c.late)or nil;cZ(c)if c.pax then c.pax=5+t(16)end
bT(c);a.screen='run'return true
end)end
end,
[39]=function(bm,a,n,J,x,L)
return function(c)local eN=a.oy;a.oy=0
local aE=c.at and#c.path or L(#c.path,J((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dC=n.travel(c.path,aE,c.m=='plane')local l,d=dC(c.path[aE])if c.m=='plane'then
local ab,ad=dC(c.path[#c.path]);local r=x(1,((ab-l)^2+(ad-d)^2)^0.5)for e=34,L(r,420),22 do local k,A=l+(ab-l)*e/r,d+(ad-d)*e/r;local w,S=k+(ab-l)*12/r,A+(ad-d)*12/r
if k>2 and k<478 and w>2 and w<478 and A>90 and A<425 then for i=-1,1 do a.line(k,A+i,w,S+i)end end end
end
if c.wx and not c.at then bm.paint(c.q and c.wx or c.wx,86,428)end
a.cut(l-30,d-21,60,36);a.box(l-30,d-21,60,36);a.box(l-29,d-20,58,34);a.pic(c.m,l,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eN
end
end,
[40]=function(H,dS,br,cp,dV,am,b,F,d8,eb,bm,z,a,n,ej,aQ,de,J,cH,bd,x,G,eX,bO)
return function()local c,K=F.cur,am.current
if not c then
local j=F.mode()if not j then a.screen='jobs';return end
a.header(j=='call'and b('ı  ˆ')or b('–†'),b('ƒ~« ‘H„ V ')..F.n..b(',  ')..F.km)local d=80
if F.last then d=a.wrap(F.last,d,444,24,7)+12 end
local aq=F.offers()if#aq==0 then a.wrap(j=='plane'and b('˝≈ —çHHVrÌN.')or b('˙ˆBÀBQ:RA~o›eRCsW —ç.'),d,444,26)end
for e,E in ipairs(aq)do
a.card(8,d,464,96,function()F.last=nil;F.start(E)end)a.bold(18,d+8,n.title(n.Cities()[E.to]),290,22);a.bold(330,d+8,a.dollars(E.pay),110,22)a.text(18,d+40,E.d*10 ..b('ﬂ„P ~Ô DeÔÙdV ')..E.h,430,18)
a.text(18,d+66,j=='call'and z(dS[K.craftId])or j=='lorry'and b(': ')..z(br[E.g])or j=='train'and b('dW·')or j=='bus'and b(' ·◊VTAEe')or b('dÂqK'),430,17)
a.text(446,d+34,'‚Ä∫',20,24)d=d+104
end
if d<560 then a.wrap(j=='call'and b('˝ePP+¡CiF∆√CSNCÿ¡@SE≈TG€VÕ N OP@[IFYRŒEspMqQFA‡ .')or b('ı CƒP+¡Ci:WeDFK~FˆA∆eGıÙ^›eCÁ‹sLQ[qK«G–óB*Q«WÒ JV◊.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cD=c.back and c.h or c.to
eX(c)a.header(n.title(n.Cities()[c.back and c.to or c.h])..' - '..n.title(n.Cities()[cD]),c.at and b('')or de(c)..' ¬∑ '..z(ej[c.wx])..b('„ ·J”I ')..c.d*10-J(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b('€P›eC')..n.title(n.Cities()[c.to])..(c.late>5 and b('FKË&Co‘f')..c.late or b(', '))..'. '..b('¯Œ ‡UG–úÁ‹K«F=√÷=^qÒ‘[P“UC«A.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b('ı«[ BS'),function()if a.person.energy<15 then a.err=b('˜=JBL+M:R‹15Õ~HD.')else H.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b('˙ '),c.todo and function()a.confirm(b('–£QF…pIBS?'),b('ıd JG–óBP’rA…sQ«.'),F.home,b('–£'))end or F.home)
a.btn(244,616,228,62,b('˙YNIe'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local p,dk=F.spare(c),c.t0+c.plan/60
a.text(16,418,b('˜ ')..de({clock=dk})..(dk>=24 and b(' ')or'')..(p>=0 and b('„ sdÈof')or b('„RC Nf'))..aQ(p),300,17)
else a.text(16,418,c.late>5 and b('˙ NFof')..G(c.late)or c.late<-5 and b('–†◊C∆of')..-G(c.late)or b('¿EOp&ˆ'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b('ıWJuf')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,z(br[c.back and c.g%#br+1 or c.g]),142,17)end
local cY=c.m=='train'and a.year<1956
cH(16,440,c.m=='lorry'and b('–ì ˘')or c.m=='train'and b('¿')or b('˝VÊœ'),c.load)cH(246,440,cY and b('¿')or b('–¢'),cY and c.st or c.fuel)
cH(16,460,b('–£DJ·'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local w=cp[c.m][c.ev]d=a.wrap(z(w[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,z(w[e+1][1]),function()F.answer(e)end)end
return
end
if c.fin then
local S=c.fin
if c.m=='train'then
d=a.wrap(b('ıL+ALHG˜· ')..z(({{'¡'},{''},{'¡'}})[S.w])..b(',  ')..z(({{''},{''},{''}})[S.s])..b(',  ')..(S.wx>1 and b('')or b(''))..b('G–ßtÕÊCÃq~qtÈÍFt OCj«.'),d,444,24,5)+10
for e,p in ipairs({{'–£Wt—ÑOFJT'},{'–£P~T'},{'–£Wi⁄ELH='}})do a.btn(8,594+(e-1)*60,464,56,z(p),function()F.brake(e)end)end
else
d=a.wrap(b('ı&r”GıNL@N ')..z(d8[S.w])..b('G˜«[*HPNOG˜ ThDeœ u@NFBA].'),d,444,24,4)+10
d=586
for e,p in ipairs({{'¯”^ÎÒ'},{'¯BÿDÍ'},{'¯ ˆ'},{'¯ '}})do a.btn(8+(e-1)%2*236,d+J((e-1)/2)*62,228,56,z(p),function()F.land(e)end)end
a.btn(8,d+124,464,54,b('ıeh≈„“ŸE-10'),function()F.land(5)end)
end
return
end
local h=bO(c)local k={}if h.hill>0 then k[#k+1]=b('')end
if h.wood>0 then k[#k+1]=b('')end
if h.water>0 then k[#k+1]=b('')end
if h.river and c.m~='plane'then k[#k+1]=b('')end
if h.night then k[#k+1]=b('')end
if h.town and h.town~=F.here(c)then k[#k+1]=b(' ')..n.title(n.Cities()[h.town])end
if c.q then d=a.wrap(b('¿: ')..bm.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b('ı: ')..(k[1]and table.concat(k,', ')or b('H=@e'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local l=8+(e-1)*156
a.card(l,d,152,96,function()F.go(e)end)a.bold(l+4,d+8,z((c.m=='plane'and dV or eb)[e]),144,20,true)a.text(l+4,d+38,c.m=='plane'and(c.wind[e]>0 and b('NLPWo ')..c.wind[e]or c.wind[e]<0 and b('NLP y ')..-c.wind[e]or b(''))or x(1,G(F.minutes(c,e)))..b(' '),144,16,true)
a.text(l+4,d+66,b(' ')..F.risk(c,e)..'%',144,17,true)end
d=d+104
local v=c.q and 152 or 228
a.btn(8,d,v,56,b('˙D◊VT'),F.halt)if cY then a.btn(c.q and 164 or 244,d,v,56,b('–£'),function()H.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;bd(c,10);c.load=x(0,c.load-6);c.msg=b('˜jJE‡◊:*ﬁ¡PRFdÂ ZFwzJ.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,v,56,F.here(c)and b('ÏOÌ¬∑ $2')or b('–ó'),F.fill)end
if c.q then a.btn(320,d,152,56,b('˝ '),F.onward)end
a.Rules.mark('run',440,566)end
end,
[41]=function(an,aR,V,am,b,z,a,t,x,L,u,G)
return function(av,e9)local c,f,K=aR.cur,a.person,am.current
c.stars,c.text=av,e9
a.Odds.xp(2+av*3)if c.gig then c.gain=a.Gigs.done(c,av);return end
local bf=a.Runs and a.Runs.cur
if bf and bf.at and bf.todo then bf.todo,bf.stars=nil,av end
if#aR.log<4 and(av==3 and t(2)==1 or av==0 and t(3)==1)then aR.log[#aR.log+1]={k=c.k,s=av,d=u()+15+t(40)}end
local h=''aR.n=aR.n+1;if av==3 then aR.three=aR.three+1 end
if K then
local aB=av>0 and x(1,G(K.weeklyPay*({0.04,0.09,0.16})[av]))or 0
if aB>0 then f.cash=f.cash+aB;h=b('˝ ')..a.dollars(aB)..'. 'end
local aJ=({1,1,2,4})[av+1];V.gainCraft(f,K.craftId or 3,aJ);h=h..V.craftName(K.craftId or 3)..' +'..aJ..'. 'if av==0 then f.stress=L(100,(f.stress or 0)+8);h=h..b('¯ +8. ')end
if av==3 then
f.mood=L(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(K.cid,2)end
h=h..b('˙Pd›Vj«G')if aR.three%5==0 then f.hasRec=true;h=h..b('¯J&RpJPi ^UË˘ˆG')end
end
end
c.gain=h
a.log(b('–†'),z(an[c.k].name)..': '..({b(' '),b('¡'),b(''),b('ˇ')})[av+1]..'.')end
end,
[42]=function(bW,bX,aQ,t,J,cj)
return function(c,aZ)c.w,c.h=aZ==1 and 4 or 5,aZ==3 and 5 or 4
local v,N=c.w,c.h
local ae
for Y=1,60 do
local aE,bi,aj=1,{[1]=true},{1}
while aE~=v*N do
local E={}for r=1,4 do local l,d=(aE-1)%v+bW[r],J((aE-1)/v)+bX[r];if l>=0 and l<v and d>=0 and d<N and not bi[1+l+d*v]then E[#E+1]=1+l+d*v end end
if#E==0 then break end
aE=E[t(#E)];bi[aE]=true;aj[#aj+1]=aE
end
if aE==v*N and(not ae or aQ(#aj-(v+N+1))<aQ(#ae-(v+N+1)))then ae=aj end
end
ae=ae or(function()local i={};for l=1,v do i[l]=l end;for d=2,N do i[#i+1]=d*v end;return i end)()local j={}for D=1,v*N do j[D]=({5,3,3,7,5})[t(5)]end
local function b7(k,A)local w=A-k;return w==1 and 2 or w==-1 and 4 or w==v and 3 or 1 end
for e,D in ipairs(ae)do
local k=e==1 and 4 or b7(D,ae[e-1]);local A=e==#ae and 2 or b7(D,ae[e+1])
j[D]=(1<<(k-1))|(1<<(A-1))end
local at=0
for D=1,v*N do local p=t(4)-1;local fa=j[D];j[D]=cj(fa,p)end
for Y,D in ipairs(ae)do for p=0,3 do local k=j[D];local e=Y;local eO=e==1 and 4 or b7(D,ae[e-1]);local eP=e==#ae and 2 or b7(D,ae[e+1]);if cj(k,p)==(1<<(eO-1))|(1<<(eP-1))then at=at+p;break end end end
c.m,c.need,c.n=j,at,0
end
end,
[43]=function(an,b,a,aS,ay,J,L,cj)
return function(c,d)local dq=an.pipes.lit(c)local h=J(L(420/c.w,440/c.h));local c2=J(240-h*c.w/2)a.text(16,d,b('¿VeVf')..c.n..b('„ÈDLﬁÁM[P ')..c.need,448,18);d=d+32
a.ink(c2-16,d+h/2-5,16,11);a.ink(c2+h*c.w,d+h*(c.h-0.5)-5,16,11)for D=1,c.w*c.h do
local l,cm=c2+(D-1)%c.w*h,d+J((D-1)/c.w)*h
a.box(l,cm,h,h)local bx,by,q=l+h/2,cm+h/2,7
for r=1,4 do if c.m[D]&(1<<(r-1))~=0 then
local cB,a3=r==4 and l or r==2 and bx or bx-q,r==1 and cm or r==3 and by or by-q
local cA,cz=r%2==0 and h/2 or q*2,r%2==1 and h/2 or q*2
a.ink(cB,a3,cA,cz);if not dq[D]then if r%2==0 then a.cut(cB,a3+3,cA,cz-6)else a.cut(cB+3,a3,cA-6,cz)end end
end end
if dq[D]then a.ink(bx-10,by-10,20,20)else a.ink(bx-10,by-10,20,20);a.cut(bx-7,by-7,14,14)end
a.hit(l,cm,h,h,aS(function()c.m[D]=cj(c.m[D],1);c.n=c.n+1
local Y,W=an.pipes.lit(c)if W then ay(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b('¿! –ì-w@^CÔAAÓÚdEDUÛ'))end
end),'piece')end
end
end,
[44]=function(am,b,d7,z,eg,a,aS,t,ay,J,x)
return function(c,d)local K=am.current;local q=eg[d7[K and K.craftId or 3]or 3]a.bold(16,d,b('¯ ')..c.size..b(' ,  ')..c.size+c.over,448,22)
a.text(16,d+30,b('¿H~V ·J”f')..c.max-c.n,448,18);d=d+66
local E,v=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-v,300,v*2);a.box(69,d+106-v,298,v*2-2)for e=0,7 do a.line(80+e*36,d+105-v,72+e*36,d+105+v)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-J(v)+E,386,d+85-J(v)+E,440,d+85-J(v)+E,440,d+105-J(v)+E,368,d+105-J(v)+E})a.text(372,d+52,b(''),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cW=({3,2,1})[c.a]local ba={{9,3+cW},{4,cW-1>0 and cW-1 or 1},{1,0}}for e=1,3 do
local l=8+(e-1)*156
a.btn(l,d,152,92,'',aS(function()local k,A=ba[e][1],ba[e][2];local dg=x(1,k-A+t(A*2+1)-1)c.over=c.over-dg;c.n=c.n+1;c.msg=b('˜ ')..dg..b(' ')
if c.over<0 then
if c.over==-1 then ay(1,b('¯BZŸN“uG˝NJIŸF‹ Ÿ˘^.'))else ay(0,b('ÏKHŸG˝NJIKÃZA∆DU T*zL.'))end
elseif c.over==0 then ay(3,b('–†LP OLG–úDL*ZÁZÈLÀF AAKJ ≈À D◊À.'))elseif c.n>=c.max then ay(c.over<=2 and 2 or c.over<=6 and 1 or 0,b('–òD≈UWSG˙DJ”IŸ&ÈZŸNHf')..c.over..'.')end
end))a.text(l+4,d+12,z(q[e]),144,16,true);a.bold(l+4,d+50,ba[e][2]==0 and'1'or x(1,ba[e][1]-ba[e][2])..'-'..ba[e][1]+ba[e][2],144,22,true)end
a.btn(8,d+106,464,58,b('˜»T √'),aS(function()ay(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b('˜JG–õ&ÈZŸNHf')..c.over..'.')end))
end
end,
[45]=function(am,b,d3,cu,z,a,aS,ay,J)
return function(c,d)local K=am.current;local C=not c.gig and K and K.craftId==23 and cu or d3
if not c.go then
d=a.wrap(C==cu and b('¿¡ÌKJdG˜CÀA:')or b('˙—Ñ˘◊PJZÎ~^@&:'),d,444,26)+12
for e,D in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..z(C[D]),380,26)end
a.btn(8,600,464,70,b('–ó<|>'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aS(function()c.go=1 end));return
end
a.text(16,d,b('–ßwEKR^H ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,z(C[c.put[e]]),68,14,true)end end
d=d+60
for D=1,9 do a.btn(8+(D-1)%3*156,d+J((D-1)/3)*92,152,84,z(C[D]),aS(function()c.put[#c.put+1]=D
if#c.put==#c.s then
local W=0;for e=1,#c.s do if c.s[e]==c.put[e]then W=W+1 end end
local a8=#c.s-W
ay(a8==0 and 3 or a8==1 and 2 or a8==2 and 1 or 0,a8==0 and b('˜VEWVG˛-wBN DX^ s‡J YﬁVÊD.')or C==cu and b('˜ BÓJdIOC=^D G–óJ ZFw—çwpÀDÿ.')or b('–újÀ*oÃApSG˙W—äSqK‰Z y—äU.'))
end
end))end
end
end,
[46]=function(t,dK)
return function(c,aZ)for Y=1,400 do
c.s={}for e=1,4 do local q=t(aZ==1 and 2 or 3);local k=t(4);local A=k%4+1;if q==2 and t(2)==1 then k=e end;c.s[e]={q,k,A}end
c.n=t(2)==1 and 1 or aZ==1 and 3 or t(3)local a6,dM=0,0
for m=1,4 do if dK(c,m)==c.n then a6=a6+1;dM=m end end
if a6==1 then c.who=dM;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for m=1,4 do if dK(c,m)==2 then c.who=m end end end
c.lives=2;c.loot=t(4)end
end,
[47]=function(b,d1,z,a,cw,aS,ay)
return function(c,d)d=a.wrap(b('¿HJ*+Nf')..z(d1[c.loot])..b('G¿OWÓJf')..c.n..b('  4.'),d,444,26,3)+14
for e=1,4 do
local h=c.s[e]a.card(8,d,464,92,aS(function()if e==c.who then ay(c.lives==2 and 3 or 1,b('ı¡W”GıoVQPÔq‰ZFCƒÕAOÛ'))
else c.lives=c.lives-1;if c.lives==0 then ay(0,b('¯oVœhyS[RŒËFBoVQ*o¡Pi ˘N.'))else a.err=b('¯C~M[G˙DJ[ ~o YN.')end end
end))a.bold(20,d+12,z(cw[e]),430,20)local k,A=z(cw[h[2]]),z(cw[h[3]])a.text(20,d+48,h[1]==1 and b('˚ıoVQf')..a.lower(k)..b('¬ª')or h[1]==2 and(h[2]==e and b('˚–≠w…¸')or b('˚–¢‹…oVQf')..a.lower(k)..b('¬ª'))or b('˚–ò ')..a.lower(k)..b(',  ')..a.lower(A)..b('¬ª'),440,19)
d=d+100
end
a.text(16,d+4,b('¯MC∆⁄FwoVQ.'),448,18,true)end
end,
[48]=function(bW,bX,a,t,J)
return function(c,aZ)local v,N=5,aZ==1 and 4 or 5
local ae
for e=1,60 do
a.pause(2)local bv,p={},(aZ==1 and 2 or 3)+t(2)-1
for i=1,p do local l,d
if i<=(aZ==1 and 1 or 2)then l,d=t(v-2),t(N-2)else l,d=t(v)-1,t(N)-1 end
bv[1+l+d*v]=true end
local b9,cQ=0,0;for K=1,v*N do if not bv[K]then b9=b9+1;if((K-1)%v+J((K-1)/v))%2==1 then cQ=cQ+1 end end end
local b6=b9-cQ*2
if b6>1 or b6<-1 then goto again end
local bh;repeat bh=t(v*N)until not bv[bh]and(b6==0 or((bh-1)%v+J((bh-1)/v))%2==(b6>0 and 0 or 1))local aj,bi,b2={bh},{[bh]=true},2500
local function ep(K)local j=0;local l,d=(K-1)%v,J((K-1)/v)
for r=1,4 do local k,A=l+bW[r],d+bX[r];local w=1+k+A*v;if k>=0 and k<v and A>=0 and A<N and not bv[w]and not bi[w]then j=j+1 end end;return j end
local function dL(aE)if#aj==b9 then return true end
b2=b2-1;if b2<=0 then return false end
if b2%150==0 then a.pause(1)end
local l,d,E=(aE-1)%v,J((aE-1)/v),{}for r=1,4 do local k,A=l+bW[r],d+bX[r];local w=1+k+A*v
if k>=0 and k<v and A>=0 and A<N and not bv[w]and not bi[w]then E[#E+1]={w,ep(w)*10+t(9)}end end
table.sort(E,function(f,i)return f[2]<i[2]end)for Y,w in ipairs(E)do bi[w[1]]=true;aj[#aj+1]=w[1]
if dL(w[1])then return true end
bi[w[1]]=nil;aj[#aj]=nil end
return false
end
if dL(bh)then ae=aj;break end::again::end
ae=ae or{1,2,3,4,5,10,9,8,7,6}c.w,c.h,c.p,c.all,c.back=v,N,{ae[1]},#ae,0
c.free={};for D=1,v*N do c.free[D]=0 end;for Y,D in ipairs(ae)do c.free[D]=1 end
c.best=ae
end
end,
[49]=function(b,a,aQ,ay,J)
return function(c,D,e3,ey)local dn=c.p[#c.p]if#c.p>1 and D==c.p[#c.p-1]then c.p[#c.p]=nil;c.back=c.back+1;return end
if e3[D]then return end
if D==c.best[#c.best]and#c.p<c.all-1 then a.err=b('˜ˆBÊEK+& ^.');return end
local es,et=aQ((D-1)%c.w-(dn-1)%c.w),aQ(J((D-1)/c.w)-J((dn-1)/c.w))if es+et~=1 then a.err=b('–¢ÊE∆”+ˆˆﬂNÀ.');return end
c.p[#c.p+1]=D
if#c.p==c.all then ay(c.back<=2 and 3 or c.back<=10 and 2 or 1,ey and b('¿XCM H]FT*z¡◊]G–ìOAzA‰Ò÷A~yZ.')or b('˛ J y¡FAA~]WyA .'))end
end
end,
[50]=function(aC,V,b,aD,aM,z,I,a,n,t,b8,cO)
return function(ad,B)local h,q=z(ad),n.Cities()[B.cid]if h:find('{o}',1,true)then
local E
for Y,i in ipairs(aM.townPeople(B.cid))do if i.name~=B.name and(not E or t(2)==1)then E=i end end
I.other=E and E.name
h=h:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(k,A)return'{o} '..(E and E.fem and A or k)end):gsub('{o}',(E and b8(E.name)or b('˜')))
end
if h:find('{w}',1,true)then local E=cO(q);h=h:gsub('{w}',E and n.title(E)or b('˝'))end
h=h:gsub('{h}',b8(a.person.name)):gsub('{m}',(aC.mayor(q):gsub('%%',''))):gsub('{r}',V.craftName(B.craftId)):gsub('{p}',q.items and q.items[1]and n.product(q,1)or'')
return aD.say({h,h},{f=B.fem,c=B.cid})end
end,
[51]=function(cq,I,cy,t)
return function(eS,B,e8)local l,a5,cx=cy(B),{},{}for Y,i in ipairs(eS)do
local ad=type(i[1])=='table'and i[1]or i
local c=ad~=i and i[2]if not(c and not cq[c](l))and not(ad~=i and i[3]and i[3]~=e8)then
local v=ad[1]or ad[2]local N=#v*131+(v:byte(8)or 0)*7+(v:byte(-9)or 0)+(v:byte(14)or 0)local cf=false
for Y,h in ipairs(I.seen)do if h==N then cf=true;break end end
cx[#cx+1]={ad,N}if not cf then a5[#a5+1]={ad,N};if c or(ad~=i and i[3])then a5[#a5+1]=a5[#a5]end end
end
end
local T=#a5>0 and a5 or cx
if#T==0 then return''end
local m=T[t(#T)]I.seen[#I.seen+1]=m[2]if#I.seen>60 then table.remove(I.seen,1)end
return I.fill(m[1],B)end
end,
[52]=function(aC,cq,ap,b,I,a,n,cy,cO,u,au,G)
return function(B)local f,l,q=a.person,cy(B),n.Cities()[B.cid]
local T={}local function aw(bM,bC)T[#T+1]={bM,bC}end
if(f.illness or 0)>0 then aw('¬´–í—ã –±–æ–ª—å–Ω—ã. –°–Ω–∞—á–∞–ª–∞ –≤—Ä–∞—á –∏–ª–∏ –ª–µ–∫–∞—Ä—Å—Ç–≤–æ, –ø–æ—Ç–æ–º –≥–µ—Ä–æ–π—Å—Ç–≤–æ. –í –æ–±—Ä–∞—Ç–Ω–æ–º –ø–æ—Ä—è–¥–∫–µ –±—ã–≤–∞–µ—Ç –æ–¥–∏–Ω —Ä–∞–∑¬ª.','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aw('¬´–ù–µ—Ä–≤—ã —É –≤–∞—Å –Ω–∞—Ç—è–Ω—É—Ç—ã. –ë–∞–Ω—è, –ø—Ä–æ–≥—É–ª–∫–∞, —á–∞–π —Å —Ç—Ä–∞–≤–∞–º–∏. –ò –Ω–∏ –æ–¥–Ω–æ–≥–æ –ø–æ–¥–≤–∏–≥–∞ –¥–æ —Å—É–±–±–æ—Ç—ã¬ª.','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aw('¬´–õ–æ–∂–∏—Ç–µ—Å—å —Å–ø–∞—Ç—å –≤ –¥–µ—Å—è—Ç—å. –û—Ç–∫—Ä—ã—Ç–∏–µ –ø—Ä–æ—Å—Ç–æ–µ, –∞ –Ω–∏–∫—Ç–æ –Ω–µ –ø–æ–ª—å–∑—É–µ—Ç—Å—è¬ª.','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not l.job then aw('¬´–ó–∞–≥–ª—è–Ω–∏—Ç–µ –≤ "–î–µ–ª–∞", –ø–æ—Ç–æ–º "–†–∞–±–æ—Ç–∞", –∏ –Ω–µ –≥–æ—Ä–¥–∏—Ç–µ—Å—å –ø–µ—Ä–≤—ã–º –º–µ—Å—Ç–æ–º: —Å –Ω–µ–≥–æ —É—Ö–æ–¥—è—Ç, –∞ –Ω–µ –Ω–∞—á–∏–Ω–∞—é—Ç —Å –Ω–µ–≥–æ –∂–∏–∑–Ω—å¬ª.','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if l.m>=9 and a.Items and not a.Items.hasItem(17)and l.heat<12 then aw('¬´–ö—É–ø–∏—Ç–µ —Ç—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ –¥–æ –º–æ—Ä–æ–∑–æ–≤. –í —è–Ω–≤–∞—Ä–µ –æ–Ω–æ —Å—Ç–æ–∏—Ç —Å—Ç–æ–ª—å–∫–æ –∂–µ, –Ω–æ –≤—ã —É–∂–µ –∫–∞—à–ª—è–µ—Ç–µ¬ª.','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aw('¬´–°–Ω–∏–º–∏—Ç–µ —É–≥–æ–ª. –ü–æ–¥ –∑–≤—ë–∑–¥–∞–º–∏ –∫—Ä–∞—Å–∏–≤–æ, –Ω–æ –∑–≤—ë–∑–¥—ã –Ω–µ –∑–∞–ø–∏—Ä–∞—é—Ç –¥–≤–µ—Ä—å¬ª.','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not cq.boss(l)then aw('¬´–î–µ–Ω—å–≥–∏ –≤ –∫–∞—Ä–º–∞–Ω–µ —Ö—É–¥–µ—é—Ç. –ü–æ–ª–æ–∂–∏—Ç–µ –≤ –¥–µ–ª–æ: –ª–∞—Ä—ë–∫ –Ω–µ–±–æ–ª—å—à–æ–π, –∑–∞—Ç–æ —Å–≤–æ–π¬ª.','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if l.job and(f.tenure or 0)>=0 and not f.hasRec then aw('¬´–ü—Ä–æ—Å–∏—Ç–µ –ø–æ–≤—ã—à–µ–Ω–∏–µ –ø–æ—Å–ª–µ —Ç—Ä—ë—Ö –º–µ—Å—è—Ü–µ–≤ –∏ —Å —Ä–µ–∫–æ–º–µ–Ω–¥–∞—Ü–∏–µ–π. –ë–µ–∑ –Ω–µ—ë –≤–∞—Å —Å–ª—É—à–∞—é—Ç –≤–ø–æ–ª—É—Ö–∞¬ª.','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local m=a.Goods.tip(B.cid);if m then aw(m,m)end end
local v=cO(q)if v then
local aB=G((aC.meanWeeklyWage(v)or 20)*(aC.econState(v).mult or 1))aw('¬´–í –≥–æ—Ä–æ–¥–µ '..v.ru..' –ø–ª–∞—Ç—è—Ç –æ–∫–æ–ª–æ $'..aB..' –≤ –Ω–µ–¥–µ–ª—é. '..(v.now>0 and'–î–µ–ª–∞—é—Ç —Ç–∞–º: '..a.lower(n.product(v,1))..'¬ª.'or'–ó–∞–≤–æ–¥–æ–≤ –Ω–µ—Ç, –∑–∞—Ç–æ —Ç–∏—Ö–æ¬ª.'),'"In '..v.en..' they pay about $'..aB..' a week."')
if au(B.slot,u(),2)==1 then ap.record(v.id,'jobs',b(' $')..aB..b('PR+Sˆ'),B.name,false)end
end
local i=T[(u()+B.slot+#I.seen)%#T+1]I.seen[#I.seen+1]=-u()if#I.seen>60 then table.remove(I.seen,1)end
return b(i[1],i[2])end
end,
[53]=function(bV,dX,ap,b,dY,dZ,d_,d6,d9,ee,aM,I,a,t,bn,b8,aG,bd,x,u,be,au,G)
return function(B,aI)
local f=a.person
if f.energy<4 then a.err=b('€WŸ^ﬁDÚ OVe.');return false end
if not a.Week.spend(30)then return false end
f.energy=x(0,f.energy-3)local bS,aH=B.tr,I.moodOf(B)local af=d_[aI][bS]
local e=aG(B)if I.last[e]==aI and af>0 then af=af-1 end
I.last[e]=aI
if aI=='complain'and aH==4 then af=3 elseif aH==4 and af>1 then af=af-1 elseif aH==1 and af==1 then af=2 end
local a2=({[0]=-2,4,7,10})[af]I.said=nil
if aI=='joke'then
local W=t(100)<=30+(f.stats[5]or 5)*4+af*9+(a.Goods and a.Goods.bonus('joke')or 0)I.said=be(dX,B)I.line=be(W and dY or d9,B)a2=W and 6+af*2 or(aH==4 or af==1)and-2 or 1
bn(f,W and 7 or-2,W and-6 or 2)elseif aI=='life'then
local p=I.known[e]or 0
if p<5 and B.trust>=ee[p+1]and(af>0 or B.trust>=25)then
local dG=dZ[p+1]I.known[e]=p+1
I.line=I.fill(dG[(au(B.cid*7+B.slot,40+p,#dG))],B)a2=9
elseif p>=5 then I.line=b('€ﬁC=NC—ç IKA=DG˜»¡ O‹z«].');a2=4
else I.line=be(bV.life,B);a2=p==0 and 1 or 2 end
bn(f,3,-3)elseif aI=='advice'then I.line=I.advice(B);bn(f,2,-2)elseif af==0 then I.line=be(bV[aI],B);bn(f,-1,1)else
local dw=aI=='gossip'and a.Events and a.Events.news
if dw and t(4)==1 then I.line=b('˚˜? ')..dw..b('¬ª.')else I.line=be(d6[aI],B,bS)end
if aI=='complain'then bn(f,2,-9)else bn(f,4,-3)end
end
if a2<0 then bd(B,-a2)else
local Y,bD=aM.bond(B,G(a2*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bD then a.err=b('˜Œ~PﬁCŸZp:@JC‰DEz«œhOVj.')end
end
if aI=='gossip'and af>0 and I.other and t(8)==1 then
for Y,c in ipairs(ap.contacts)do if c.name==I.other and c.cid==B.cid then c.trust=x(0,(c.trust or 14)-3);I.said=b('–†Vj@¡@E⁄FE^›VjZf')..b8(c.name)..b(' -3ﬂ@VLˆ.')end end
end
I.other=nil
if t(5)<=2 and I.askDay[e]~=u()then I.askDay[e]=u();I.question(B)end
return a2
end
end,
[54]=function(cn,H,ap,b,aD,I,a,O)
return function(B,e)local i=cn[I.ask or 0];local k=i and i[2][e]
if not k then return false end
local f,ai=a.person,k[4]if ai and(ai.cash or 0)<0 and f.cash<-ai.cash then a.err=b('¯CQN@UŒ.');return false end
return H.tx(function()local p,bS=k[2],tostring(B.tr)if k[5]and k[5]:find(bS,1,true)then p=p+3 end
if k[6]and k[6]:find(bS,1,true)then p=p-4 end
local c=ap.addContact(B.name,B.role,B.cid,0)c.trust=O((c.trust or 14)+p,0,100)local e5=ai and aD.fx(f,ai,{n=B.name,f=B.fem,c=B.cid})or''I.said=nil
I.line=I.fill(k[3],B)..' '..b('˝ ')..(p>0 and'+'or'')..p..'. '..e5
I.ask=nil
return true
end)end
end,
[55]=function(V,b,aM,I,a,x,u)
return function(B)local f=a.person
if f.energy<10 then a.err=b('¯‹YÕ 10Õ~HD.');return end
if f.learnDay==a.elapsed then a.err=b('¯BŒ~ﬁHV QM.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=x(0,f.energy-7)local cd=V.gainCraft(f,B.craftId,B.trust>=55 and 3 or 2)local K=a.Jobs and a.Jobs.current
if K and K.craftId==B.craftId then K.weeklyPay=a.Jobs.effectivePay(f,K.basePay,B.craftId)end
aM.bond(B,5)I.said=nil
I.line=V.craftName(B.craftId)..': '..(cd or V.craftLevel(f,B.craftId))..'/100. '..({b('˚–†TAsK=F…XV¸.'),b('˚–ïˇ¡ OG–ò ˇ¡GıY“LIKA…D]¸.'),b('˚˛w“ﬁZ? –êF—çwPL¸.'),b('˚–òKZ? –•eG–≠w=rFuBK’=¸.')})[u()%4+1]
end
end,
[56]=function(ap,b,aM,I,a,n,O,u)
return function(B)local f=a.person
if f.cash<4 then a.err=b('¯ $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=O((f.satiety or 50)+32,0,100);f.mood=O((f.mood or 60)+7,0,100)local Y,bD=aM.bond(B,13)
local dE=a.Items and a.Items.weeklyRoomRent(n.Cities()[B.cid])if dE then ap.record(B.cid,'rent','$'..dE..b('/'),B.name,false)end
I.said=nil
I.line=not bD and b('–ïˇ¡ ~o y+G¿z«]F‹≈BBUI…ƒODN@ .')
or({b('˜ SAXFE^KCKZ.'),b('¿”SABy+^qyZFT ¡›e.'),b('˛YN ÓJpIO]EOLG–ëÊˆﬁDZAi.'),b('˚€*QM? –¢⁄BAH¸.')})[u()%3+1]
end
end,
[57]=function(H,ap,b,I,a,O,J,aG,L,u,G)
return function(B,U)local an,f=a.Goods,a.person
local e=aG(B)if u()-(I.gift[e]or-99)<7 then a.err=b('˙orËHPR+SˆF=C—çwCKÀ.');return false end
local af,cT=an.liking(U,B.tr)
return H.tx(function()if not an.take(U)then return false end
I.gift[e]=u()local p=af==0 and-2 or L(18,G((5+cT^0.5*2)*(af==2 and 1.4 or 0.8)))local c=ap.addContact(B.name,B.role,B.cid,0)c.trust=O((c.trust or 14)+p,0,100)I.list,I.said=nil,nil
I.line=I.fill(af==2 and{'˚–≠w? ˙ÀBƒ {J|J}!¸ ¿~H D«Î]C√EAKÿO ˆﬂ›·.'}or af==1 and{'˚˜dF…DZ¸G¿E‡iP]fDZF‹Á‹EA≈Û'}
or{'˚–ê..Gd¸G¿~HﬁOˆP T—ÑFCC‘“CÛ'},B)..' '..b('˝ ')..(p>0 and'+'or'')..p..'.'if a.Family and a.Family.p and a.Family.p.n==B.name and p>0 then a.Family.p.love=O(a.Family.p.love+J(p/2),0,100)end
return true
end)end
end,
[58]=function(cn,b,d4,aM,z,eh,I,a,O,J,eD,aG,bH,eK,x,L)
return function()local B,f=aM.selectedNpc,a.person
if not B or not f then a.screen='place';return end
B.trust=aM.findTrust(B.cid,B.name);B.tr=B.tr or 1
local aH=I.moodOf(B)a.header(B.name,B.age..b(' . ¬∑ ')..B.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,B,aH==1 and 1 or aH==4 and 2 or nil)a.bold(134,72,aM.friendTier(B.trust),220,20);a.text(360,75,B.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,J(328*O(B.trust,0,100)/100),8)a.text(134,120,B.trait,332,18);a.text(134,145,b('˜ ')..z(d4[aH]),332,17)
a.text(134,170,B.place..b('„ﬁÚE&f')..(I.known[aG(B)]or 0)..'/5',332,16)local d=210
if I.said then d=a.wrap(I.said,d,448,22,3)+4 end
if I.line then d=a.wrap(I.line,d,448,25,I.said and 4 or 6)+4 end
if I.ask then
d=a.wrap(I.askText,x(d+4,300),448,26,5)+10
for e,k in ipairs(cn[I.ask][2])do a.btn(8,d,464,58,z(k[1]),function()I.answer(B,e)end);d=d+64 end
a.bottom(function()I.ask=nil end);return
end
if I.list then
local T=a.Goods.gifts()
a.bold(16,366,b('–ßwKËM?'),448,20)if#T==0 then a.wrap(b('˝÷ŒG˛u—ÑNF˘NF&AA’SA‰ËˆPÈ=F T^›eCÿ.'),396,448,25)end
for e=1,L(8,#T)do local r=a.Items.def(T[e]);a.btn(8+(e-1)%2*236,396+J((e-1)/2)*58,228,52,b(r[2],r[3]),function()I.give(B,T[e])end)end
a.bottom(function()I.list=nil end);return
end
d=366
a.text(16,d-2,b('–†VjFKd:'),448,16)
for e,i in ipairs(eh)do a.btn(8+(e-1)%2*236,d+19+J((e-1)/2)*49,228,44,z(i[2]),function()I.say(B,i[1])end)end
d=d+219
local aN={{b('–£M[ tÃ'),bH},{b('˙+„ $4F1Ù'),eK}}if a.Goods then aN[#aN+1]={b('¿...'),function()I.list=true end}end
if B.trust>=55 then aN[#aN+1]={b('¿H÷Kˇ'),eD}end
local bk=a.Family
if bk and bk.p and bk.p.n==B.name then aN[#aN+1]={b('˜'),a.go('family')}elseif bk and bk.canCourt(B)then aN[#aN+1]={b('˜Ë&C¬∑ 2ÙF$4'),function()bk.court(B)end}end
local v=#aN>4 and 152 or 228
local cR=#aN>4 and 3 or 2
for e,k in ipairs(aN)do a.btn(8+(e-1)%cR*(v+4+(cR==2 and 4 or 0)),d+J((e-1)/cR)*49,v,44,k[1],function()k[2](B)end)end
a.bottom(function()a.open('place',3)end)end
end,
[59]=function(an,a,n,dr,x,cT,au,G)
return function(q,r)local m=an[r[1]]if not m or not q then return cT(q,r)end
local j=1
if m.here then j=q.id and q.id%10==m.here and 0.8 or 1.45
else
j=dr(q,m)and 0.65 or 1+(au((q.id or 1)*53+r[1],8,31)-16)/100
if q.class==1 and not dr(q,m)then j=j*1.12 end
if m.south then j=j*(n.Z(q.cells[1])==3 and 0.6 or n.Z(q.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then j=j*a.Events.priceMult(q,r[1])end
return x(1,G(r[6]*j))end
end,
[60]=function(H,aF,Z,ag,b,bs,a,n)
return function(g,U)local f,r,q=a.person,aF[U],n.Cities()[g]if not f or not r or not q or q.ghost or not ag.hasItem(U)then return false end
local _=bs.swapActiveTown(g)local aB=Z.payout(q,U)if(_.cash or 0)<aB then return false,b('ı TC‡AN@UŒ')end
return H.tx(function()if U==1 then f.rations=f.rations-1 elseif U==2 then f.meds=f.meds-1 elseif U==7 then f.tent=false
else Z.take(U)end
f.cash=f.cash+aB;_.cash=_.cash-aB;_.stock[U]=(_.stock[U]or 0)+1;_.dirty=true
return true
end)end
end,
[61]=function(H,aF,aC,an,Z,ag,ap,b,aD,z,a,n,O,t,L,G)
return function(U)local f,m,r=a.person,an[U],aF[U]if not m or m.k~='now'or(ag.bag[U]or 0)<=0 then return false end
if m.fx.satiety and f.satiety>=96 and not m.fx.mood then a.err=b('ı .');return false end
return H.tx(function()
Z.take(U)local q=''if m.lottery then
local M=t(1000)local c1=M<=2 and 250 or M<=12 and 40 or M<=50 and 10 or M<=143 and 3 or 0
q=c1>0 and aD.fx(f,{cash=c1,mood=c1>=10 and 12 or 5},{})..b(' ¯^LWVJ!')or aD.fx(f,{mood=-1},{})..' '..({b('–úG–óQEBe.'),b('¯CQZE~]h˘—ÑÂG˛qt.'),b('€JÕZNWOBYPŒ.')})[t(3)]
else
q=aD.fx(f,m.fx,{})if m.risk and t(100)<=m.risk[1]then q=q..' '..aD.fx(f,m.risk[2],{})..' '..z(m.risk[3])end
if m.kids and a.Family then local p=0;for Y,e in ipairs(a.Family.atHome())do e.bond=O(e.bond+m.kids,0,100);p=p+1 end;if p>0 then q=q..b(' ˝NAP·jÛ')end end
if m.guide then
local T,l,d={},n.xy(a.hero)for D,c in ipairs(n.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not ap.visited[D]then local k,A=n.xy(c.cells[1]);T[#T+1]={math.abs(k-l)+math.abs(A-d),D}end end
table.sort(T,function(k,A)return k[1]==A[1]and k[2]<A[2]or k[1]<A[1]end)
for e=1,L(2,#T)do
local c=n.Cities()[T[e][2]]ap.record(T[e][2],'jobs',b(' $')..G((aC.meanWeeklyWage(c)or 20)*(aC.econState(c).mult or 1))..b('PR+Sˆ'),b('‘~MS'),false)ap.record(T[e][2],'rent','$'..ag.weeklyRoomRent(c)..b('/'),b('‘~MS'),false)
q=q..(e==1 and b(' Ïp]f')or', ')..n.title(c)end
if#T>0 then q=q..'.'end
end
end
Z.line=b(r[2],r[3])..'. '..q
a.err=Z.line
return true
end)end
end,
[62]=function(aF,c4,c7,an,Z,a,n,x,eL,au,G)
return function(g)local T,q,ce={},n.Cities()[g],eL()if not q or q.ghost then return T end
for e=1,q.class+1 do
local U=c7-1+au(g*41+e*17,ce+3,c4)for Y=1,c4 do local m,r=an[U],aF[U];if m.k=='keep'and m.n>=30 and not m.here and r[6]>=5 and a.year>=r[7]and not(r[10]and a.year>r[10]+25)then break end;U=U>=#aF and c7 or U+1 end
local aG=g..':'..ce..':'..U
if not Z.sold[aG]then Z.sold[aG]=nil;local cE;for Y,E in ipairs(T)do cE=cE or E.id==U end;if not cE then T[#T+1]={id=U,key=aG,pr=x(1,G(aF[U][6]*(0.3+au(U+g,ce,20)/100))),dud=au(U*3+g,ce+1,100)<=22}end end
end
return T
end
end,
[63]=function(H,aF,an,Z,V,ag,b,bs,a,J,x)
return function(g,ab)local f,r,m=a.person,aF[ab.id],an[ab.id]if f.cash<ab.pr then return false,b('¯CQN@UŒ')end
if(ag.bag[ab.id]or 0)>0 then return false,b('–¢TPˇIPdﬁC√.')end
if not m.home and not ag.canWear(ab.id)and(V.curWeight(f)+r[4]>V.maxWeight(f)or V.curVolume(f)+r[5]>V.maxVolume(f))then return false,b('¯CKˇN[PÕ.')end
return H.tx(function()f.cash=f.cash-ab.pr;Z.sold[ab.key]=1
if m.home then local _=bs.swapActiveTown(g);_.locker[ab.id]=(_.locker[ab.id]or 0)+(ab.dud and 0 or 1);_.dirty=true
elseif not ab.dud then ag.bag[ab.id]=1;Z.w[ab.id]=x(4,J(m.n/2))end
a.err=ab.dud and b('˝^BˇIOJZdI∆DFz¡ÎŸ&G¿HË˘BC…=.')or m.home and b('˛UEAYOUE∆OUC(˚–ñZ¡¸).')or b('¿V’fˇ¡rM.')
return true
end)end
end,
[64]=function(aF,aC,dT,an,Z,V,ag,b,bs,z,a,n,J)
return function()local g,q,f=n.S(a.hero),n.city(a.hero),a.person
if not g or not q then a.screen='place';return end
local _=Z.restock(bs.swapActiveTown(g))local eM=q.class==1 and not aC.has(q,19)a.header(eM and b('–£ ')or b('–ú'),b('–ë ')..V.curWeight(f)..'/'..V.maxWeight(f)..b(' , ')..V.curVolume(f)..'/'..V.maxVolume(f)..b('  ¬∑  $')..(_.cash or 0))
local a3={{},{},{},{},{},{},{},{}}for Y,r in ipairs(aF)do
if a.year>=r[7]and((_.stock[r[1]]or 0)>0 and ag.sold(q,r[1])or ag.hasItem(r[1]))then local T=a3[Z.dep(r[1])];T[#T+1]=r end
end
local eY=Z.used(g)a3[8]=eY
Z.d=Z.d or 1
for e=1,8 do
local l,d=8+(e-1)%4*117,68+J((e-1)/4)*45
a.btn(l,d,113,41,z(dT[e])..' '..#a3[e],function()Z.d=e;a.page=1 end)if e==Z.d then a.ink(l+5,d+35,103,4)end
end
local aq=a3[Z.d]if#aq==0 then
a.wrap(q.ghost and b('¿XADfVWˆB…V«.')or b('ı —ç^È[˘CÃIDG¯V*zÿ*LÿEp‡FB@≈^›eCKA≈Û'),190,444,26)
end
local k,A=a.pager(634,#aq,5)for e=k,A do
local d=162+(e-k)*93
a.card(8,d,464,88)if Z.d==8 then
local ab=aq[e];local r=aF[ab.id]a.bold(16,d+5,b(r[2],r[3]),300,19);a.text(318,d+7,b(' $')..ag.localPrice(q,r),146,16,true)a.text(16,d+28,ag.note(ab.id),446,16)
a.text(16,d+58,b('KL◊=F’›O'),320,16)a.btn(344,d+46,126,40,b('˛ $')..ab.pr,function()local W,j=Z.buyUsed(g,ab);if not W then a.err=j end end)else
local r=aq[e];local U=r[1]local cS,ch,ca,m=ag.localPrice(q,r),_.stock[U]or 0,ag.hasItem(U),an[U]
local e4=m and(cS<=r[6]*0.8 and b(' ¬∑ ¡')or cS>=r[6]*1.25 and b('„@e'))or''a.bold(16,d+5,b(r[2],r[3]),270,19)a.text(288,d+7,r[4]..b('  ¬∑ ')..r[5]..b(' ')..e4,178,16,true)a.text(16,d+28,ag.note(U),446,16)
local bc=ca and m and m.n and Z.w[U]a.text(16,d+58,(ch>0 and ch..b(' .')or'')..(bc and b(' . ')..bc or ca and(ag.worn(U)and b(' ')or b(' '))or''),120,16)local dx=m and m.k=='now'if ca and dx then a.btn(138,d+46,100,40,b('¿'),function()Z.use(U)end)
elseif ch>0 and not r[9]and not dx then
a.btn(138,d+46,100,40,b('¯ '),function()local W,aO=ag.buy(g,U,true);a.err=W and b('˛UEAYOUE∆OUC(˚–ñZ¡¸).')or aO
end)end
if ca and not r[9]then a.btn(241,d+46,114,40,b('¿H»$')..Z.payout(q,U),function()local W,aO=ag.sell(g,U);a.err=not W and(aO or b('¯ .'))or nil end)end
if ch>0 then a.btn(358,d+46,112,40,b('˛ $')..cS,function()local W,aO=ag.buy(g,U,false);if not W then a.err=aO end end)end
end
end
a.bottom(a.go('place'))end
end,
[65]=function(H,o,a1,V,b,a,bt,b4,t,cN,u,bN,bP)
return function()if o.reh==u()then a.err=b('¯BŒ~ QM:W”+ACDQ.');return false end
if bP(14)then return false end
if not bt.spend(120)then return false end
return H.tx(function()local f=a.person
o.reh=u();f.energy=f.energy-14
V.gainCraft(f,a1,bN()<50 and 2 or 1)o.tie=b4(o.tie+5+t(4));cN(1)for Y,j in ipairs(o.m)do if t(3)==1 then j.s=b4(j.s+1)end end
a.err=#o.m==0 and b('€ ÚBdG˛Ì·JdIEu˘.')or b('˜O]DI')..o.tie..'.'return true
end)end
end,
[66]=function(H,o,a1,V,b,z,c9,da,a,bt,O,t,u,G,bN,bP)
return function(e)if bP(18)then return false end
if o.wr and u()-o.wr<6 then a.err=b('˜VB…‘G¯V*Ã*z¡ÙL’@f').. 6-(u()-o.wr)..'.';return false end
if not bt.spend(180)then return false end
return H.tx(function()local f=a.person
f.energy=f.energy-18;o.wr=u()local q=z(c9[t(#c9)])..' '..z(da[t(#da)])local e_=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local i=O(G(1+bN()/16+(f.stats[4]+f.stats[6])/6+e_+t(4)-3),1,10)
if#o.songs>=8 then local v=1;for D,h in ipairs(o.songs)do if h.q<o.songs[v].q then v=D end end;table.remove(o.songs,v)end
o.songs[#o.songs+1]={t=q,k=e,q=i,h=0}V.gainCraft(f,a1,1)a.err='¬´'..q..'¬ª: '..(i>=9 and b('CiXJFBK^r‰ZAˇ¡ O.')or i>=6 and b('e*Ã.')or i>=4 and b('NIÁ].')or b('¡r¡“ÊEi.'))
a.log(b('–ú'),b('¯  ')..'¬´'..q..'¬ª.')return true
end)end
end,
[67]=function(o,bY,z,a,au)
return function(g)local ar,bJ={},a.year*12+a.current()for e=1,3 do
local h=g*71+e*13
local S=au(h,bJ,2)==1
local p=z((S and{{'˙'},{'¯'},{'–†'},{'ı'}}or{{'–ì'},{'–ê'},{'–ú'},{'–ë'}})[au(h,bJ+3,4)])..' '..z(({{'–®'},{'–ì'},{'–õ'},{'ı'},{'–ë'},{'˜'}})[au(h,bJ+4,6)])
local bF;for Y,j in ipairs(o.m)do if j.n==p then bF=true end end
if not bF then ar[#ar+1]={n=p,f=S,i=au(h,bJ+1,#bY),s=15+au(h,bJ+2,60),h=70,c=g}end
end
return ar
end
end,
[68]=function(H,o,a9,aL,b,C,a,n,t,J,cM,u,G,bP)
return function(e)local f,g=a.person,n.S(a.hero)if not g or n.Cities()[g].ghost then return false end
local N=aL[e]if#o.songs<2 then a.err=b('¯œ YÕ@CÿAÃ&.');return false end
if o.last[g]and u()-o.last[g]<3 then a.err=b('–ê—ÑAˇ¡RCƒŸG˝Ce*≈@hZA’C@≈.');return false end
if(o.pop[g]or 0)<N[6]then a.err=b('˜ˆBV‘“F⁄E›eC=ˆ:R‹')..N[6]..b(',   ')..J(o.pop[g]or 0)..'.';return false end
if f.cash<N[3]then a.err=b('–êUBDM ')..a.dollars(N[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('¿]:*ŸÌCM.');return false end
if bP(26)then return false end
return H.tx(function()
f.cash=f.cash-N[3]local i={};for D=1,5 do i[D]=t(#a9);for K=1,D-1 do if i[K]==i[D]then i[D]=i[D]%#a9+1 end end end
o.gig={c=g,k=e,i=1,q=i,p=0,n=C.crowd(g,e),hall=12+G(cM()),air=70}a.screen='gig';return true
end)end
end,
[69]=function(H,o,bV,a1,dU,aL,V,b,C,z,a,n,bt,db,b4,O,t,J,x,cN,u,G,e1)
return function(k)local m,f=o.gig,a.person
if not m or m.done then return end
H.tx(function()if k==5 then if m.big then a.err=b('–ì‡Ôˆ*ÃˆWŒ~ﬁCJ.');return false end;m.big=true end
local N,bu,bq=C.effect(k)if m.air+bu<0 then m.say=b('˜ZRCQZ:WZpI∆L+oCAÚD.')elseif bq then m.say=z(dU[k])elseif N>4 then m.say=b('–•ˆ .')else m.say=z(bV[k])end
N=N+t(5)-3
m.hall=O(m.hall+N,0,100);m.air=O(m.air+bu,0,100);m.prev=k;m.p=m.p+(bq and 3 or 0)m.i=m.i+1
if m.i>5 then
local N=aL[m.k]local aX=O(m.hall/100,0,1)local cf=o.last[m.c]and u()-o.last[m.c]<28
local eB=G(m.n*N[4]/100*(m.k==1 and aX*1.6 or 0.4+aX*0.8))
local bp=G(eB/(1+#o.m*0.2))local aJ=G(aX*(6+m.k*4)*(cf and 0.3 or 1)*(1-(o.pop[m.c]or 0)/160)-(aX<0.3 and 4 or 0))f.cash=f.cash+bp;f.energy=x(3,f.energy-26);f.mood=O((f.mood or 60)+G(aX*16-4),0,100);f.stress=O((f.stress or 0)+G(6-aX*14),0,100)
db(m.c,aJ);if aJ>0 then e1(m.c,aJ)end
o.last[m.c]=u();o.n=o.n+1;o.best=x(o.best,m.n);cN(aX>0.5 and 6 or-4)V.gainCraft(f,a1,2);for Y,h in ipairs(o.songs)do h.h=b4(h.h+G(h.q*aX*N[2]^0.3/2))end
if a.Politics and aJ>2 then a.Politics.addFame(m.c,J(aJ/3))end
m.done,m.got,m.up,m.gr=true,bp,aJ,aX
o.tour[m.c]=u()local p=0;for c,r in pairs(o.tour)do if u()-r>70 then o.tour[c]=nil else p=p+1 end end
if p>=5 then
o.tour={};o.tours=(o.tours or 0)+1
local dB=20+C.fame()*4;f.cash=f.cash+dB;m.tour=dB
for c in pairs(o.pop)do db(c,5)end
if a.Past then a.Past.add(b('–ìDHŸ:*«IeV B~Ôr’À.'))end
end
a.log(b('˛˘'),n.title(n.Cities()[m.c])..', '..a.lower(z(N[1]))..b(':  ')..m.n..', +'..a.dollars(bp)..'.')
bt.spend(180)end
return true
end)end
end,
[70]=function(H,o,b,a,n,a6,cM,u,G)
return function()local h,f=a6(),a.person
if a.year<1900 then a.err=b('¿‡D] ˇ¡RCzJG–óQEÃAKˆÎŸ˘.');return false end
if#o.songs<4 then a.err=b('˝*‡DoAÔœÙNCÃ&.');return false end
if o.rd and u()-o.rd<120 then a.err=b('¿H‡*‡DoÌˇ¡RC·‡G˝@EVf').. 120-(u()-o.rd)..'.';return false end
if f.cash<60 then a.err=b('˜  $60.');return false end
if n.city(a.hero).class<2 then a.err=b('˜A√IÊE›eË.');return false end
return H.tx(function()f.cash=f.cash-60;o.rd=u()local i=0;for Y,l in ipairs(o.songs)do i=i+l.q end;i=i/#o.songs*0.5+cM()*0.5
o.recs[#o.recs+1]={t=h.t,q=G(i*10),w=40}
if#o.recs>4 then table.remove(o.recs,1)end
a.err=b('¿‡DoÌ˚')..h.t..b('¸P‡G˝~ ¡ TˆR+SˆFKÌ¡r«.')a.log(b('–ú'),a.err);return true
end)
end
end,
[71]=function(a)
return function(D)local s=a.Pen
return function(P,Q,e)
if D==1 then s.limb(P(4),Q(70),0.8*e,P(30),Q(78),0.8*e,1);s.ball(P(6),Q(70),6*e,4,4*e);s.path({P(0),Q(84),P(28),Q(62)})elseif D==2 then s.ball(P(-20),Q(52),10*e,2,2.5*e);s.ball(P(20),Q(56),12*e,2,2*e);s.ball(P(0),Q(26),17*e,3);s.box(P(-30),Q(52),20*e,22*e);s.path({P(20),Q(56),P(20),Q(4)})
elseif D==3 then s.limb(P(14),Q(96),1.4*e,P(14),Q(54),1.6*e,1);s.shape({P(4),Q(58),P(24),Q(58),P(22),Q(42),P(30),Q(22),P(22),Q(4),P(6),Q(4),P(-2),Q(22),P(6),Q(42)},3,2)elseif D==4 then s.shape({P(8),Q(84),P(30),Q(84),P(38),Q(90),P(38),Q(76),P(30),Q(81),P(8),Q(81)},1);s.box(P(14),Q(82),10*e,6*e)
elseif D==5 then for i=-3,3 do s.path({P(i*3),Q(72),P(i*3),Q(50)})end;s.box(P(-12),Q(73),24*e,24*e);s.box(P(-18),Q(75),6*e,28*e);s.box(P(12),Q(75),6*e,28*e)elseif D==6 then s.box(P(-26),Q(44),52*e,5*e);for i=0,8 do s.path({P(-24+i*6),Q(44),P(-24+i*6),Q(39)})end;s.shape({P(-28),Q(39),P(28),Q(39),P(28),Q(4),P(-28),Q(4)},4)
elseif D==7 then s.ball(P(12),Q(80),2.6*e,1);s.path({P(12),Q(79),P(12),Q(2)});s.path({P(13),Q(79),P(13),Q(2)});s.path({P(4),Q(1),P(20),Q(1)})else s.limb(P(6),Q(54),1.2*e,P(34),Q(72),1.2*e,1);s.ball(P(4),Q(53),4*e,1);s.ball(P(-3),Q(50),9*e,3);s.ball(P(8),Q(56),7*e,3)end
end
end
end,
[72]=function(o,a,O,J,eG,L,G)
return function(d,m)local s=a.Pen
local p=1+#o.m;local dt=m and J((m.hall or 0)/25)or 1
d=d+a.oy
local b5=O(G((m and m.n or 8)^0.5*1.3),4,17)s.show('stage'..p..dt..b5..(m and m.i or 0),8,d,471,d+200,function()for aP=0,1 do for e=1,b5-aP do
local l=240+(e-(b5-aP+1)/2)*448/b5;local ak=d+186-aP*13
if e*7%5<dt then local w=e%2==0 and 1 or-1;s.limb(l+w*8,ak+12,3,l+w*13,ak-17,2.5,1);s.ball(l+w*13,ak-20,3,2)end
local cI=(e*5+aP)%4
if cI==0 then s.shape({l-14,ak-3,l+14,ak-3,l+14,ak-5,l+8,ak-5,l+7,ak-12,l-7,ak-12,l-8,ak-5,l-14,ak-5},1)elseif cI==1 then s.ball(l,ak-9,4,1)end
s.ball(l,ak,8,cI==3 and 2 or 1);s.shape({l-14,ak+26,l-13,ak+13,l-5,ak+8,l+5,ak+8,l+13,ak+13,l+14,ak+26},aP==0 and 1 or 4)end end
s.lines(34,d+148,412,12,3);s.box(34,d+146,412,16);s.solid(30,d+143,420,4)for e=0,8 do local l=60+e*45;s.ball(l,d+141,6,2,4)end
for e=1,p do
local l=240+(e-(p+1)/2)*L(86,330/p);local j=o.m[e-(e>(p+1)/2 and 1 or 0)];local aY=e==J((p+1)/2)local q=aY and a.person or j or o.m[1];if aY then j=nil else j=o.m[e<J((p+1)/2)and e or e-1]end
s.man(l,d+141,92,{coat=aY and 1 or e%2==0 and 3 or 2,legs=1,fem=aY and a.person.female or j and j.f,hat=aY and'bowler'or nil,arms=j and j.i==6 and{12,46,-14,46}or j and j.i==4 and{16,80,10,80}or{17,62,-4,54},hold=eG(j and j.i or 8),step=e%2==1})
end
for e=0,10 do s.path({90+e*30,d+122,46+e*39,d+143})end;s.path({80,d+122,400,d+122});s.mark({80,d+122,400,d+122,450,d+143,30,d+143})for w=-1,1 do for i=0,1 do s.ball(240+w*30,d+32+i+(w==0 and 5 or 0),4,2,6)end end
s.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do s.path({208+e*11,d+50,208+e*11,d+56})end;s.path({240,d+20,240,d+40});s.path({200,d+40,240,d+20,280,d+40})
for w=-1,1,2 do local l=240+w*232
local f={l,d+6,l-w*96,d+6,l-w*88,d+50,l-w*62,d+92,l-w*34,d+108,l-w*52,d+143,l,d+143}for e=1,8 do s.path({l-w*e*11,d+20,l-w*e*9,d+56,l-w*e*4.4,d+106});s.path({l-w*e*4.4,d+110,l-w*e*6,d+143})end
s.shape({l,d+103,l-w*37,d+104,l-w*35,d+111,l,d+110},1);s.shape(f,2)
end
for e=0,7 do local l=8+e*58;s.shape({l,d+5,l+58,d+5,l+50,d+18,l+29,d+25,l+8,d+18},3,1)end
s.solid(8,d,464,5)s.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})s.ball(318,d+66,12,4);s.box(8,d,463,200)end)
end
end,
[73]=function(H,o,a9,c5,aL,b,C,z,a,n,a6,G,cX)
return function()local m=o.gig
if not m then a.screen='band';return end
if not m.done and a.Rules.gate('gig')then return end
if not m.done then C.effect(1)end
a.header(n.title(n.Cities()[m.c])..', '..a.lower(z(aL[m.k][1])),b(' ')..m.n..(m.done and''or b('„R^L ')..m.i..b('  5')))
cX(70,m)if a.dry then return end
if m.done then
a.bold(16,290,m.gr>0.75 and b('¯CYÚd')or m.gr>0.5 and b('–•ePL')or m.gr>0.3 and b('˙')or b('¿'),448,28,true)local d=a.wrap((m.say or'')..' '..b('ı  ')..a.dollars(m.got)..b('G–ò√]DI›eC')..(m.up>=0 and'+'or'')..m.up..b(',  ')..G(o.pop[m.c]or 0)..'.',340,444,28)
if m.tour then a.wrap(b('¿«IeV B~Ôr’ÀfDHAJpG¿t ')..a.dollars(m.tour)..b('FEd›Vj«P’Û'),d+8,444,28)end
a.btn(8,600,464,70,b('–ó '),function()H.tx(function()o.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b('–ó'),m.hall,100);a.bar(304,b('˜ '),m.air,100)a.Rules.mark('gig',440,332)a.wrap(m.say or b('Ï=Ãr¡G¿«I^HFAC .'),332,414,20,2)
a.wrap(z(a9[m.q[m.i]][1]),378,444,23,2)local dJ=m.i<5 and a9[m.q[m.i+1]][2]if dJ then a.text(16,428,b('–êr^FKÁFsY«f')..a.lower(z(c5[dJ]))..'.',448,16)end
for e,r in ipairs(c5)do
local eJ=e==5 and a6()and'¬´'..a6().t..'¬ª'or z(r);local d=452+(e-1)*46
local N,bu,bq=C.effect(e)a.card(8,d,464,43,function()C.number(e)end)if bq then a.ink(16,d+15,12,12)end
a.bold(36,d+10,eJ,236,18)a.text(272,d+11,e==5 and m.big and b(' ')or b(' ')..(N>=0 and'+'or'')..N..b(',  ')..(bu>0 and'+'or'')..bu,190,16)
end
end
end,
[74]=function(o,b,C,cs,bl,z,a,cX)
return function()a.header(b('–ú'),b('ÿ¡ Î—Ñ'))o.pick=o.pick or{n=1,s=1}cX(72)local d=a.wrap(b('¿Ã&FN˘Fu˘LGı ~^›eCDE=+FK—ç^ÈT ‘P@eftÕÊCeVFt›HCG–†YÕH»…yQS].'),278,444,24)+8
local _=bl[o.pick.s]a.btn(8,d,464,60,b('¯: ')..z(cs[o.pick.n])..' ‚Ä∫',function()o.pick.n=o.pick.n%#cs+1 end)a.btn(8,d+68,464,60,b('–ò: ')..a.lower(z(_[1]))..' ‚Ä∫',function()repeat o.pick.s=o.pick.s%#bl+1 until a.year>=bl[o.pick.s][2]and a.year<=bl[o.pick.s][3]end)
a.btn(8,d+136,464,70,b('€A*Ÿ'),function()C.start(z(cs[o.pick.n]),o.pick.s);o.pick=nil end)a.bottom(a.back)end
end,
[75]=function(o,aL,C,cv,n,u,G)
return function(g)local T={}for e,q in ipairs(n.Cities())do if e~=g and not q.ghost then
local A;for Y,c_ in ipairs(cv.listTickets(g,e))do if c_.seats>0 and(not A or c_.fare<A.fare)then A=c_ end end
if A then
local bD=not o.last[e]or u()-o.last[e]>=28
local cb=1;for Y,N in ipairs(C.halls(e))do if(o.pop[e]or 0)>=aL[N][6]then cb=N end end
T[#T+1]={c=e,tk=A,cost=G(A.fare*(1+#o.m*0.2)),fresh=bD,gain=G(C.crowd(e,cb)*aL[cb][4]/100/(1+#o.m*0.2))-aL[cb][3]}
end
end end
table.sort(T,function(k,A)if k.fresh~=A.fresh then return k.fresh end;local l,d=k.gain-k.cost,A.gain-A.cost;if l~=d then return l>d end;return k.c<A.c end)return T
end
end,
[76]=function(o,a1,aL,bY,bZ,b,C,bl,z,a,n,x,u,G,eW,bN,e2)
return function()if not o.on then return e2()end
if o.gig then a.screen='gig';return end
local g,f=n.S(a.hero),a.person
if g and n.Cities()[g].ghost then g=nil end
a.header('¬´'..o.name..'¬ª',C.rank()..b('„ﬂu˘LV ')..o.n)
a.text(16,78,z(bl[o.st][1])..b('„ÈDLDE')..bN()..(#o.m>0 and b('„WO]DI')..o.tie or''),448,18)a.bar(106,b('–ò√]D'),C.fame(),100)a.text(16,132,(o.roy or 0)>0 and b('¿‡DoAz][ ')..a.dollars(o.roy)..b('PR+Sˆ')or b('–ìDHŸ:*«IOœ›eV B70@'),448,17)
a.tabs({b('˛˘'),b('˝'),b('¿'),b('–ì')})if a.filter==1 then
if not g then a.wrap(b('–óÃIKˆ“ÊE˘G˝yLMÃIEeË.'),220,444,26)else
local d=a.wrap(b('ı —ç^›eCd =ˆÎ')..G(o.pop[g]or 0)..b('  100. ')..(o.last[g]and u()-o.last[g]<28 and b('€ ÃI+‹J:*z‘Rt]Û')or b('ıd ÃIË‹…J.')),214,444,24,3)+8
for Y,e in ipairs(C.halls(g))do local N=aL[e]a.btn(8,d,464,62,z(N[1])..((o.pop[g]or 0)<N[6]and b('„R∆√]DI')..N[6]or b('„*z‘ ')..C.crowd(g,e)..(N[3]>0 and b(' ¬∑  ')..a.dollars(N[3])or'')),function()C.play(e)end);d=d+69 end
a.btn(8,620,464,60,b('–†˘ ¬∑ 2 '),C.rehearse)end
elseif a.filter==2 then
local T=g and eW(g)or{}if#T==0 then a.wrap(b('˙ˆBZNVRNG¿ETCÁ‹A^ ZA»∆K‘Û'),220,444,26)end
local k,A=a.pager(618,#T,5)for e=k,A do local M=T[e];local d=208+(e-k)*80
a.card(8,d,464,74,function()C.go(M)end)a.bold(20,d+11,n.title(n.Cities()[M.c]),250,20)a.text(20,d+42,b('=ˆÎ')..G(o.pop[M.c]or 0)..(M.fresh and b('„Wj ÍXE')..a.dollars(x(1,M.gain))or b('„R+‹J')),300,17)
a.bold(330,d+25,b('–ï ¬∑ ')..a.dollars(M.cost),130,18)end
elseif a.filter==3 then
for e,h in ipairs(o.songs)do local d=206+(e-1)*37
a.text(16,d+6,'¬´'..h.t..'¬ª, '..z(bZ[h.k]),290,18)for i=1,10 do if i<=h.q then a.ink(316+i*14,d+9,10,12)else a.box(316+i*14,d+9,10,12)end end end
if#o.songs==0 then a.wrap(b('¿ÃUrÌNG–õCŒEN[PWZ]hO·AAWZ]*J.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b('¯ ')..a.lower(z(bZ[e])),function()C.compose(e)end)end
a.btn(8,582,464,60,b('Ïp»‡DoÀ„ $60'),C.record)a.text(16,650,b('¿Ã s&N 3ÙdG–ëÊC”A…LQP›XVÛ'),448,17)else
local d=206
for e,j in ipairs(o.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=j.n,cid=j.c or 1,fem=j.f,craftId=a1},j.h>70 and 1 or j.h<30 and 2 or nil)a.bold(80,d+8,j.n,240,19);a.text(80,d+36,z(bY[j.i])..' '..j.s..b('„RDHh')..j.h,260,17)a.btn(352,d+10,112,46,b('¿HDM['),function()a.confirm(b('–†dDQ[?'),j.n..b('ﬁ¡F·Jœ —çw…KOM[.'),function()C.fire(e)end)end)
d=d+71
end
if g and#o.m<4 then
local T=C.people(g)a.bold(16,d+2,#T>0 and b('–ìYV OI —ç^›e:')or b('–ëÊCTV ÃIN@E+ˆˇŒE[˘.'),448,18);d=d+28
for Y,j in ipairs(T)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=j.n,cid=j.c,fem=j.f,craftId=a1})a.bold(80,d+7,j.n,240,19);a.text(80,d+33,z(bY[j.i])..b('FONÎ')..j.s..b('  100'),260,17)a.btn(352,d+8,112,44,b('¿'),function()C.hire(j)end);d=d+65 end end
elseif not g then a.text(16,d+8,b('–úTV ˇ‘P›eË.'),448,18)end
end
a.bottom(a.back)end
end,
[77]=function(H,b,C,d2,aa,a,n,ek,a4,O,t,J,x,L,bK,aA,cP,u,G,ck,bj)
return function(k)
local j,f,g=aa.m,a.person,n.S(a.hero)or 1
if not j or j.over then return false end
return H.tx(function()local bR=d2[j.k][2]j.left=j.left-1
if k==5 then j.knife=true;j.fear=j.fear+45;j.rage=j.rage+10+bR*4//5;j.say=bR>=45 and b('–õ’CKJEN —Ñ=G˙rYSÎ]FTÎƒV.')or b('–õ’CKJEN —Ñ=.')
elseif k==j.cue then
if t(100)<=C.mugOdds()then j.fear=j.fear+30;j.say=({b('˙ sVjZ“Û'),b('˝eANFAu —çwK.'),b('˙ OJ À‡.'),b('ı T…WDÍG–¢LIuﬁPd.')})[k]
else j.fear=j.fear+10;j.rage=j.rage+10;j.say=b('ıL‹KŸF‹ƒEÒU].')end
else j.rage=j.rage+22+bR//5;j.say=({b('˙ﬂzÌu“ÊEOZ[.'),b('€PDÚ…iFAuPd YXÔ.'),b('˙*oPŸÿDIB‡·.'),b('€WQZAÿ.')})[k]end
j.fear,j.rage=L(100,j.fear),L(100,j.rage)local bE=j.knife and 2 or 1
if j.rage>=100 then
bj(g,8+bE*6)if j.knife and t(100)<=22 then
aa.kills=aa.kills+1;aA(8);ck(f,j.n);bj(g,30);f.stress=O(f.stress+35,0,100);f.mood=O((f.mood or 60)-30,0,100);aa.ghost=u()+10+t(20)
local c=a4(g,b('–£'),200,90,25)if a.Past then a.Past.add(b('¯FKCYeP*L√Ú»K].'),true)end
return bK(j,true,b('˙ÕHZ[Î]G–£JqÊC…DJG–£Pd ')..a.dollars(j.n)..b('qŒEdG–ßd ‘.')..(c and b(' ı .')or''))
end
aA(-1)if t(100)<=O(40+bR-cP(f)-ek(),10,90)then
local a8=L(f.cash,G(f.cash*0.15)+t(6));f.cash=f.cash-a8;f.health=x(6,f.health-12-J(bR/4));f.stress=O(f.stress+12,0,100)local c=a4(g,b('¿ '),30,7,10)
return bK(j,false,b('˙ ÓJ[WZG€ MC ')..(a8>0 and b('FB A')..a.dollars(a8)..b('ﬁ~«P√CR.')or'.')..(c and b(' ¿Y^ÕﬁDÍ.')or''))
end
f.health=x(6,f.health-5)return bK(j,false,b('˙ YXÔPdﬂ DUCAKJÎNG˛S¡ﬁJWR.')..(a4(g,b('¿ '),30,7,0)and b(' –ßL’ﬂ J uR¡rDV⁄.')or''))
elseif j.fear>=100 then
bj(g,8+bE*8);ck(f,j.n);aA(2+bE);f.stress=O(f.stress+6+bE*5,0,100)local c=a4(g,b('–ì¡'),40+j.n,10+bE*9)return bK(j,true,b('˙ YJﬂS¡WiG˝yB')..a.dollars(j.n)..'. '..(c and b('¯B DrDV.')or b('–® .')))
elseif j.left<=0 then
bj(g,8);local bf=t(100)<=a.Odds.run(60)local c=not bf and a4(g,b('¿ '),30,7,40)return bK(j,false,b('–ò-BBƒS*Q≈I —Ñ=G')..(c and b('–£»…ƒG–ëNW.')or b('€ﬁAÿOF*DA≈T.')))
end
j.cue,j.v=t(4),t(2)return true
end)end
end,
[78]=function()
return function(s,l,d,h)s.path({l+4*h,d+5*h,l+9*h,d+9*h});s.limb(l-18*h,d+13*h,7*h,l+8*h,d+8*h,6*h,2)
for e=0,3 do s.path({l+(-19+e*12)*h,d-2*h,l+(-14+e*12)*h,d-2*h});s.shape(s.soft({l+(-25+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,l+(-13+e*12)*h,d+8*h,l+(-25+e*12)*h,d+8*h}),2)end
s.lines(l-16*h,d+24*h,34*h,26*h,3);s.box(l-17*h,d+24*h,35*h,26*h)
s.shape(s.soft({l-27*h,d-20*h,l+25*h,d-20*h,l+25*h,d+18*h,l+14*h,d+27*h,l-14*h,d+27*h,l-27*h,d+18*h},2),2)end
end,
[79]=function(cG,dA)
return function(s,c,bL)if bL and c==1 then
s.ball(393,262,4);s.ball(401,262,4);s.solid(378,268,38,4);s.shape(s.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do s.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
s.shape(s.soft({340,312,430,310,440,322,412,342,366,344},2),3);s.lines(356,344,44,22,3);s.box(354,344,48,22)elseif bL then cG(s,392,300,1.25);for e=0,9 do local k=e*0.6283;s.path({396+math.cos(k)*50,292+math.sin(k)*46,396+math.cos(k)*(60+e%2*8),292+math.sin(k)*(56+e%2*8)})end
elseif c==1 then dA(s,366,296,1);dA(s,428,302,-1)for w=0,1 do for e=0,2 do local k,A=340+w*114,276+e*16;s.path({k,A,k+(w==0 and-5 or 5),A+4,k,A+8})end end
elseif c==2 then
s.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});s.lamp(396,350,104)
for e=0,8 do local k=e*0.7;s.path({396+math.cos(k)*18,254+math.sin(k)*16,396+math.cos(k)*27,254+math.sin(k)*24})end
for M=0,8 do s.path({330,236+M*15,366,246+M*12})end;for M=0,8 do s.path({336+M%2*14,238+M*15,336+M%2*14,252+M*14})end;s.path({366,232,366,352})
for M=0,2 do for e=0,4 do s.path({336+e*27+M%2*12,354+M*6,350+e*27+M%2*12,354+M*6})end end
elseif c==3 then cG(s,364,292,0.98);cG(s,430,298,0.98)else
s.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do s.path({386+e*5,296+e*6,396+e*3,290+e*7})end
s.limb(352,352,17,398,304,13,3);s.ball(404,344,4);s.ball(404,360,4)s.path({396,232,392,366});s.lines(332,234,62,132,4);s.slope(396,236,66,128,7)end
end
end,
[80]=function(dR,H,a9,b,C,aa,z,a,J,cJ)
return function()local j,s=aa.m,a.Pen
if not j then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b('¿'),j.over and(j.win and b('')or b(' '))or b('~V@EQ≈f')..j.left)local c=j.over and(j.win and 1 or 3)or j.cue
s.show('lane',8,92,471,372,function()
s.mark(s.oval(198,264,82,108,24));s.mark({92,376,112,342,160,328,236,328,286,342,304,376})s.lamp(62,346,214)s.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for w=-1,1,2 do local l=240+w*232
for M=0,12 do local k,A=92+M*20,150+M*12;s.path({l,k,l-w*150,A});for i=0,3 do local q=(i+(M%2)*0.5)/4;if q<1 then s.path({l-w*150*q,k+(A-k)*q,l-w*150*q,k+20+(A+12-k-20)*q})end end end
s.mark({l,92,l-w*150,150,l-w*150,300,l,352})end
for e=0,2 do s.house(206+e*36,300,26+e%2*6,true)end
for M=0,5 do local d=306+M*M*2.6;for e=0,11 do local h=20+M*9;local l=240+(e-5.5+M%2*0.5)*h;s.path({l-h*0.4,d+2,l-h*0.2,d,l+h*0.2,d,l+h*0.4,d+2})end end
end)a.rest()local E=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..j.k..j.n,fem=j.k==4,age=({34,52,41,74,61})[j.k],craftId=({11,16,21,12,14})[j.k]},(c==3 or j.rage>j.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
s.show('hands'..c..(j.over and'x'or''),330,232,464,366,function()a.pause(3);C.hands(s,c,j.over)end)a.oy=E
if a.dry then return end
if j.over then
a.wrap(j.say,372,444,28,8)a.btn(8,610,464,68,b('–£'),function()H.tx(function()aa.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b('˜'),j.fear,100);a.bar(388,b('–ó'),j.rage,100)local d=a.wrap(j.say and cJ(j.say)or'',420,404,21,2)a.bold(16,464,cJ(z(a9[j.cue][j.v])),448,21)for e,r in ipairs(dR)do a.btn(8+(e-1)%2*236,498+J((e-1)/2)*60,228,55,cJ(z(r)),function()C.answer(e)end)end
a.btn(8,620,228,54,j.knife and b('¯ÁﬁC ≈')or b('˝·»]'),function()if j.knife then a.err=b('ıeE]BPdRN.')else C.answer(5)end end)a.btn(244,620,228,54,b('˙'),function()H.tx(function()aa.m=nil;return true end);a.err=b('€ oZpIA‰ZFYjhd.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[81]=function(H,co,b,ct,aa,a,n,el,u)
return function(e,cg)local g,f=n.S(a.hero),a.person
local A,i=co[e],ct[cg]
if#aa.gang<e then a.err=b('¯ ˆ: ')..e..'.';return false end
if aa.bigDay and u()-aa.bigDay<30 then a.err=b('¿”C‰⁄ESB=Eƒ»f').. 30-(u()-aa.bigDay)..'.';return false end
if not el(35,240)then return false end
return H.tx(function()aa.last,aa.bigDay=u(),u();aa.jobs=aa.jobs+1;f.energy=f.energy-35;aa.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=e,p=cg,lv=e,dark=1,back='street'})end)end
end,
[82]=function(H,co,b,ct,aa,z,a,n,a4,O,eo,t,J,eC,x,L,aA,cP,G,ck,bj)
return function(e,cg,av,c)local g,f=n.S(a.hero)or 1,a.person
local A,i=co[e],ct[cg]local dd=c and c.bags or 3
return H.tx(function()if c and not c.alarm and dd==0 then bj(g,6);return c.quit and b('–†pIE~^FT*zŸ.')or a4(g,b('¿ ¡'),60,20,10)and b('˜e sKZ Ÿ˘G–ëNW.')or b('–£AL’ﬂÂFAÙt.')end
local W=t(100)<=O(58+eo()-A[4]+cP(f)/2-i[2]-J(eC(g)/4)-(c and c.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)bj(g,25+e*10)local h=z(A[1])..'. 'if W then
local p=G(A[3]*i[3]*(0.35+dd*0.25)*(80+t(40))/100);local bp=G(p/(1+#aa.gang*0.5));ck(f,bp);aA(6+e*4)
for Y,j in ipairs(aa.gang)do j.l=L(100,j.l+10);j.s=L(60,j.s+2)end
h=h..b('–ßDGıŒE')..a.dollars(p)..b('F BX ')..a.dollars(bp)..'.'else
f.health=x(5,f.health-10-t(15));local j=aa.gang[t(#aa.gang)]
h=h..b('˜OYJﬂXÍXG˙DSJpIE‡G')if j and t(2)==1 then for D,l in ipairs(aa.gang)do if l==j then table.remove(aa.gang,D);break end end;h=h..j.n..b('RCÒÔ[.')end
end
if a4(g,b('ıj¡œRJ¡'),150,45,W and 0 or 30)then h=h..b(' ıd KJFNW.')end
a.log(b('¯¡'),h)return h
end)end
end}