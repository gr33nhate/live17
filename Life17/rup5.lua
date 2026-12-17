return{[1]=function(T,_,ao,b,as,ap,a,N,L,u,F)
return function()local c,B,f=ap.cur,_.current,a.person
local k=ap.grade()ap.cur,ap.msg=nil,nil
ap.count=ap.count+1
local h=''
if c.g then
for Y,e in ipairs(ao.contacts)do if e.cid==c.h then e.trust=N((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=L(100,(a.Family.p.love or 50)+6)end
f.mood=N((f.mood or 60)+4,0,100)h=b(' –ì·o˘j yOVJp.')
end
if c.f then
for Y,O in ipairs(a.Biz.firms)do if O.id==c.f then
local n=({1,1.12,1.25,1.4})[k]if n>1 then O.deal={m=n,w=8};h=h..b(' –ó:  +')..F((n-1)*100)..b('%Î”tI+S.')end
end end
elseif B then
local ar=F(B.weeklyPay*({0,0.1,0.25,0.45})[k])if ar>0 then f.cash=f.cash+ar;h=h..b(' ¿ $')..ar..'.'end
local ax=({0,1,3,6})[k]+(c.k=='study'and k>1 and 3 or 0)if ax>0 then T.gainCraft(f,B.craftId or 3,ax);h=h..' '..T.craftName(B.craftId or 3)..' +'..ax..'.'end
if k==4 or k==3 and c.k=='study'then
f.hasRec=true
if(B.raises or 0)<6 then B.basePay=(B.basePay or B.weeklyPay)+(k==4 and 3 or 2);B.raises=(B.raises or 0)+1;B.weeklyPay=_.effectivePay(f,B.basePay,B.craftId or 3);h=h..b(' –ñJV◊CLI$')..B.weeklyPay..b('PR+Sˆ.')end
elseif k==1 then f.stress=L(100,(f.stress or 0)+10);ap.next=u()+90 end
B.leaveUntil=0
end
a.log(b('˛^◊HT'),({b('ıLÔpIAÙt.'),b('˜—ä’ZFTPÛ'),b('˝SES].'),b('˜—ä’ZA√ˇÛ')})[k])
as.push('trip_end',{c=c.c,g=k,m=h})end
end,
[2]=function(J,_,a0,b,ap,a,l,ee,ep,t,F)
return function(O)local aD,f=l.S(a.hero),a.person
if ap.cur then a.err=b('€ﬁCr’Û');return false end
if not aD or aD~=O.cid then a.err=b('˙O˘ QÎ‡CSfK’CÍ.');return false end
if O.deal then a.err=b('ÏÓW*HPDAˇ¡RCƒKU.');return false end
local g=ap.place(aD,'fair')if not g then a.err=b('€DÿrŸ·AN:RU‹erÁCPhDOÛ');return false end
local b_=14+F(ee(aD,g)*1.2)+4*a0.fair[3]
a.confirm(b('¿V’AVÎƒDÀ?'),l.title(l.Cities()[g])..b(', : ')..a0.fair[3]..b('G–ëZNFDUq·&˘f')..a.dollars(b_)..b('G–ßtﬁÍC—ä’MFtÕÁCsÓVÎ”tI+S.'),function()
if f.cash+t(0,O.cash)<b_ then a.err=b('¯ ')..a.dollars(b_)..'.';return end
_.guardLeaveTown(l.Cities()[g].cells[1],function()J.tx(function()a.Biz.payFrom(O,b_);if ep(g,'fair',a0.fair[3],0,O.id)then a.screen='mission'end;return true end)end)
end,b('–ï'))end
end,
[3]=function(dF,a0,b,y,ap,a,l,K,a8,u)
return function()local c=ap.cur
if not c then a.screen=l.S(a.hero)and'place'or'map';return end
local bH=u()>=c.e
a.header(b('˛^◊HT'),l.title(l.Cities()[c.c])..b('„ ·J”Ih')..a8())a.bold(16,76,b('˜'),100,19)for e=1,c.n do local x=K(300/c.n);local m=120+(e-1)*x;if e<=c.p then a.ink(m,80,x-5,14)else a.box(m,80,x-5,14)end end
a.bold(424,76,c.p..'/'..c.n,50,19)local d=a.wrap(ap.msg or y(a0[c.k][2])..b(' –†@UI’@S“ÊCÍ¡ ~ﬂ.'),106,444,22,5)+8
if ap.away()then
for D,j in ipairs(dF)do
if(not j[10]or j[10]==c.k)and d<560 then
local c9=c.u[D]a.card(8,d,464,58,not c9 and not bH and function()ap.act(D)end or nil)a.bold(18,d+6,y(j[1]),440,18)a.text(18,d+31,c9 and b(' ')or j[2]..b('Ù„Õ~HDI-')..j[3]..(j[4]>0 and b(' ¬∑  +')..j[4]or j[4]<0 and b('„@SE')..j[4]or'')..(j[5]>0 and b('„ Tr’¡')or''),440,16)
d=d+64
end
end
else a.wrap(b('€RC‹eC^◊HGıL‘[@^hÊﬂXˆÍFe Q«.'),d,444,24);d=d+80 end
local k=ap.grade()a.btn(8,622,464,58,b('ıL‘[@^h¬∑ ')..({b(''),b(' '),b(''),b('ˇ')})[k],function()
if bH or k>=3 then ap.back()else a.confirm(b('ıL‘[ OCHT?'),b('˝SEˇ¡RCS]:*tAKA…N.'),ap.back,b('ı'))end
end)a.bottom(a.go('place'))
end
end,
[4]=function(b,bU,d4,a,l)
return function(e1)local f=a.person
local cY,v,o,cj=a.EduLaw,a.Politics,a.Biz,a.Jobs
if cY and(cY.prisonDays or 0)>0 then return b('–óˆ¡')end
if v and v.mayorCid>0 then return b('–ú—ç . ')..l.title(l.Cities()[v.mayorCid])end
local aV,p,c7
for Y,O in ipairs(o and o.firms or{})do if O.illegal then c7=true else p=(p or 0)+1;if not aV or O.fmt*10+(O.level or 1)>aV.fmt*10+(aV.level or 1)then aV=O end end end
if aV then
local e0=aV.fmt==9 and b('–•oﬁ&Ò')or aV.fmt>=5 and((aV.level or 1)>=3 and b('–ó')or b('ı‡S˘ —Ñz'))or aV.fmt>=3 and b('–•oËDL')or b('¿+z&QS')
return e0..(p>1 and b(', : ')..p or'')end
if c7 then return b('–¢Uÿ@S˘')end
if cj and cj.current then return cj.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and bU.freed then return b('–ë ˆ¡')end
return bU.vetText(f)or d4.originTitle()end
end,
[5]=function(T,b,bU,a,l,N,s,t)
return function(f,bv)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('–ú—çB…z ˆ.');return false end
local aY,cL,c8=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if aY then a.Jobs.quit();aY.shiftsDone,aY.owed,cL=0,0,f.cash end
local ei=a.noEvents;a.noEvents=true
local bE=a.Week.newLedger(f)for Y=1,bv do
f.satiety=t(f.satiety,60);f.energy=t(f.energy,60);f.illness=0;f.health=t(f.health,45)bE.stopReason=nil;f.cash,f.rentDebt=t(f.cash,cL),c8
if a.Week.passNight(bE,'dorm')=='dead'then break end
end
a.noEvents=ei
if not f.alive then return''end
T.gainCraft(f,24,18);f.cash=t(f.cash,cL)+45;f.rentDebt=c8
f.stress=N((f.stress or 0)+28,0,100)local aw,i='',s(100)local dh=s(100)<=25+T.craftLevel(f,24)/4
if i<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b('€RCÒÔp.')
elseif i<=30 then f.health=t(20,f.health-30);aw=b('–†◊Uf[˘P‹”MJG')end
if aY and l.S(a.hero)==aY.cid then a.Jobs.current=aY;f.job,f.jobTitle=aY.roleId,aY.posTitle..' ¬∑ '..(aY.employer or'');aw=aw..b('–ú√E∆OXCOZG')end
f.vet={y=a.year,w=1,m=dh and 1 or 0,live=1}bU.add(b('–§. ')..aw,true)return b('˝B[˘BFiAAoFX›XehUMPﬁG')..aw..(dh and b('¯B≈A+JG')or'')..b('–ßt›uM[P=FQÕ’Pd.')
end
end,
[6]=function(ao,b,S,as,a,l,s,K,t,L,u)
return function(bv)local g=l.S(a.hero)local aZ=bv>7 and S.town(g)or g
S.from=nil
if aZ and aZ~=g then
S.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=l.cityHex(aZ);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();l.updateRoutes()ao.onArrive(aZ);if a.Store.swapActiveTown then a.Store.swapActiveTown(aZ)end
a.log(b('˜'),b('ıPt‹eCˆRNG–≠KFPuC ¡Fd*z’A‹e ')..l.title(l.Cities()[aZ])..'.')end
if bv>7 and a.Purse then a.Purse.seize()end
S.act,S.resp,S.guard,S.dig,S.total,S.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,bv,0
S.terms,S.asked,S.next=S.terms+1,-99,u()+8+s(4)as.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local v=a.Politics
if v then
for g,O in pairs(v.fame)do v.fame[g]=O<0 and O or K(O*0.45)end
if a.Mayor then a.Mayor.fall(b('¿zViPDZPWZ:PÕÁC…—ç.'))end
end
for Y,c in ipairs(ao.contacts)do c.trust=t(5,K((c.trust or 14)*0.75))end
if S.terms<=2 then as.push(S.terms==2 and'jail_back'or'jail_first',{})else S.next=u()+3 end
end
end,
[7]=function(J,ay,T,b,S,a,N,s,K,u)
return function()local f=a.person
local H=a.Code.board()-S.served
if H>0 then return false,S.kind=='death'and b('¿zVi¡Œ› ÓA^pRCN.')or b('¿H÷ÊﬂL’f')..a.Code.span(H)..'.'end
if u()-S.asked<14 then return false,b('˛^pWyON[ OP@C+S.')end
return J.tx(function()S.asked=u()local eb=N(S.guard-10+f.stats[5]*2+K(T.craftLevel(f,14)/3)-S.terms*8-(S.kills or 0)*12,3,92)
if s(100)<=eb then
ay.prisonDays=1;S.kind,S.kill=nil,nil
a.err=b('˛^pW⁄dZdfsBƒWy~Œ.')else a.err=b('˛^p XÓJG¿^⁄ˆ OXBAeCX]UW O].')end
return true
end)end
end,
[8]=function(J,ay,b,S,a,l,K,t,L)
return function(X)local f=a.person
return J.tx(function()S.e=nil
if X then
local a8=ay.prisonDays
ay.prisonDays=0
local g=l.S(a.hero)or 1
local cD=ay.openCase(g,b('¿'),200,L(25*365,a8)+40+L(365,K(a8/4)),10)cD.kills=S.kills;S.kind,S.kill,S.kills=nil,nil,nil
if a.Past then a.Past.add(b('¿yœ “ˆG–¢LId ˇ‘P —çhDOÛ'),true)end
a.err=b('€ÎYG–óB[IhCLÃIO&˘.')a.screen=l.S(a.hero)and'place'or'map'else
S.dig=20;S.guard=t(0,S.guard-30)local aB=S.late(25);ay.prisonDays=ay.prisonDays+aB;S.total=S.total+aB;f.health=t(8,f.health-10)
a.err=b('¿  . ˜ +')..a.Code.span(aB)..'.';a.screen='prison'end
return true
end)end
end,
[9]=function(dG,J,ay,b,S,y,a,l,L)
return function()local f=a.person
if not a.jailed()then a.screen=l.S(a.hero)and'place'or'map';return end
if S.e then a.screen='escape';return end
local r=ay.prisonDays
a.header(b('–¢ˆBeB')..l.title(l.city(a.hero)),a.Code.left()..(S.terms>1 and b('„WHR^L ')..S.terms or''))a.bar(70,b('–ó'),f.health,100)a.bar(102,b('¯'),f.stress or 0,100)
a.bar(134,b('–£'),S.resp,100)a.bar(166,b('˙'),S.guard,100)a.bold(16,202,b('–ßt s«@&'),448,19)for D,j in ipairs(dG)do
local d=230+(D-1)*60
local dp=S.act==j[1]a.card(8,d,464,55,function()J.tx(function()S.act=j[1]end)end)
if dp then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dp and'‚óè 'or'')..y(j[2])..(j[1]=='dig'and S.dig>0 and' ¬∑ '..S.dig..'%'or''),440,19)a.text(20,d+30,y(j[3]),440,16)end
a.btn(8,598,110,56,b('˝'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b('¯'),function()a.Week.advanceTurn(L(7,r))end)a.btn(244,598,110,56,b('–ú˘'),function()a.Week.advanceTurn(L(30,r))end)a.btn(362,598,110,56,r<365 and b('˝ ˘')or b('–ì'),function()a.Week.advanceTurn(L(365,r))end)
if S.dig>=100 then a.btn(8,660,149,56,b('–ë!'),function()a.confirm(b('–ë»œ~Rˆ?'),b('–ïAKˆFHPODNÎ[ˆÙDG–ïA¡FdÕ‘ p» —çhDOÛ'),S.escape,b('–ë'))end)
else a.btn(8,660,149,56,b('˝'),function()local X,n=S.parole();if not X then a.err=n end end)end
a.btn(165,660,150,56,b('¿'),a.go('plea'))a.btn(323,660,149,56,b('–úˆ'),a.go('menu'))a.text(16,728,b('¯BYCSB‘Õ’PdG˜·IsHNË—çzˆ'),448,17)
a.text(16,750,b('AÎA~.'),448,17)end
end,
[10]=function(b,A,W,a,u)
return function(g)local f=a.person
local aX=a.Past and a.Past.hero(f)or 0
local az=aX>0 and 35 or 45
local ec=not(f.traits and f.traits.record)or u()-(a.Past and a.Past.freed or 0)>=1095
return{{b('Q√Q Y'),(f.edu or 1)>=2},{b('√]DI')..W.getFame(g)..b('  ')..az,W.getFame(g)>=az},{b('K~BD')..(aX>0 and b(' (HˆPŒRCÔ])')or''),aX>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('¡C —ç^‹e'),f.housing~='none'and f.homeCid==g},{b('NW·ABK+&C3‹~'),ec},{b('N@SBW'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(A.deposit(g)),f.cash>=A.deposit(g)},}end
end,
[11]=function(J,aN,b,A,W,a,l,u)
return function(g)for Y,c in ipairs(A.checks(g))do if not c[2]then return false,b('¯CƒKUEVf')..c[1]..'.'end end
if W.mayorCid>0 then return false,b('ı  —ç.')end
if u()-W.lastRunDay<182 then return false,b('˜+ˆˇCƒiÙL’ ')..(182-u()+W.lastRunDay)..b(' .')end
return J.tx(function()local f=a.person
f.cash=f.cash-A.deposit(g)W.lastRunDay=u()A.camp={cid=g,day=u()+28,pts=0,deb=u()+12}
a.log(b('ı'),b('€ TQPË—çÂG–ìY”V&CL’ 4R+SFL& ')..aN.mayor(l.Cities()[g])..'.')return true
end)end
end,
[12]=function(b,A,c_,W,as,a,l,s,K,t,L,u)
return function(f,g,bE)local p=A.mood(g)if W.approval[g]>65 then p=p-1 end
if l.S(a.hero)~=g then A.away=A.away+1;if A.away>=2 then p=p-4 end else A.away=0 end
if A.debt>0 then A.debt=t(0,A.debt-(A.debtWk or 1));if A.debt==0 then A.debtWk=nil end end
A.susp=t(0,A.susp-1)if A.susp>8 and s(100)<=A.susp/3+L(10,A.took/W.base(g)*20)then
local bM=A.took
a.Purse.owe(g,bM)local cD=a.EduLaw.openCase(g,bM>0 and b('˛]ODÿ')or b('ı'),120+K(L(bM,4000000)/4),a.Purse.term(g,bM),7);if a.Code.grand(g,bM)then cD.grand=1 end
if bE then bE.stopReason=b('–†RB+P«ÈG¯=UW.')end
A.susp=0
return 0
end
if u()>=A.next and l.S(a.hero)==g and W.mayorCid==g then
local e=c_[s(#c_)]if e~=A.last and as.push(e,{c=g})then A.last=e;A.next=u()+12+s(12)end
end
return p
end
end,
[13]=function(J,T,b,dQ,A,W,y,a,l,s,ek,K,t,L,u)
return function()local g=W.mayorCid
local f=a.person
if g<=0 or l.S(a.hero)~=g then a.screen='politics';return end
local q=l.Cities()[g]local eW,cS,c3=W.ensureCityGov(g)local eI,eP,dj=W.cityBudgetNumbers(g)
local function at(aW)return function()local X,n=aW();if not X then a.err=n or b('˜ .')end end end
a.header(b('–ú—ç: ')..l.title(q),b('Ó∆')..a.Purse.short(cS)..b('„ ~yUC')..c3..'%')
a.tabs({b('–ëˆ'),b('˜'),b('˝'),b('–ì')})if a.filter==1 then
local d=206
for Y,a6 in ipairs(dQ)do
local b6,ej=A.level(g,a6[1]),ek(q,a6)a.bold(14,d+4,y(a6[2]),226,19)if ej then
for e=1,6 do local m=14+(e-1)*26;if b6>=e*25 then a.ink(m,d+33,22,12)else a.box(m,d+33,22,12)end end
a.text(176,d+29,b6..'%',50,18)a.bold(222,d+28,a.Purse.short(A.cost(g,a6)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a6[1])end,y(a6[2]))a.btn(318,d+4,74,48,'-',at(function()return A.change(g,a6[1],-25)end))a.btn(398,d+4,74,48,'+',at(function()return A.change(g,a6[1],25)end))
else
a.text(14,d+30,b('‹eCNFˆA’«›W”+'),296,16)a.btn(318,d+4,154,48,b('¿·HM'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b('¯ ')..eW..'%',226,20)
a.btn(244,d+4,110,48,'-2%',at(function()return W.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',at(function()return W.adjustTax(g,2)end))d=d+60
a.text(14,d,b(' ')..a.Purse.short(eI)..b(' ¬∑  ')..a.Purse.short(eP)..b(' ¬∑  ')..(dj>=0 and'+'or'')..a.Purse.short(dj)..b('/'),452,18)
local aJ=A.mood(g)a.wrap(b('¯DHUCXÕˆNf')..(aJ==0 and'0'or(aJ>0 and'+'or'')..string.format('%.1f',aJ))..b('%PR+SˆG¯C50%rVoBUhsÂ N[FA0% sÂ ˆ[PÛ'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local av,j,H=a.Town.menu(g,0,7,606)local dy=a.Town.site(g)for i=j,H do
local n=av[i]local h=n[1]local k=type(h)=='number'and(q.services[h]or q.business[h])local bY,ce=0,nil
for Y,E in pairs(a.Town.own[g]or{})do if E.k=='m'and E.s==tostring(h)then if E.w then ce=L(ce or 99,E.w)else bY=bY+1 end end end
local bB=h=='park'and bY+((q.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or t(k and k.open or 0,bY)a.bold(14,d+3,y(n[2]),300,19)a.text(14,d+28,(ce and(b('DHM[F+Sf')..ce)or(bB>0 and b(': ')..bB or b('')))..' ¬∑ '..a.Town.effect(g,n),316,16)
local b5=dy and a.Works.plan(g,dy,'build',tostring(h),'city')a.btn(336,d+2,136,48,b5 and a.Purse.short(a.Works.usual(g,b5))or b(' '),function()if b5 then a.Works.tender(b5)else a.err=b('˜y~]htA‹eC…·J”f-w=E√.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b('¿◊:W]Ftu'),function()a.Town.show(g)end)a.btn(244,664,228,56,b('ı '),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('˙'),c3,100)a.text(16,246,b('˝EƒeR+Sf')..W.termWeeksLeft..b('„ JV◊C$')..W.mayorSalary()..b('/+„WH ')..(A.terms+1)..b('  3'),448,17)
local d=276
local function H(ew,aW)a.btn(8,d,464,54,ew,aW);d=d+60 end
H(b('¿  ¬∑ 3  ¬∑  +4'),at(function()if u()-A.meet<7 then return false,b('¿z¡Œ@UIOPR+Sˆ.')end
if not a.Week.spend(180)then return false,a.err end
return J.tx(function()A.meet=u();W.changeApproval(g,4);T.gainCraft(f,16,2);f.stress=L(100,(f.stress or 0)+5);a.err=b('˜eÙSVFz˘»”tI‰q~∆‡~]D.');return true end)
end))H(b('¿H÷Uœﬁ DY˘„ 2Ù'),at(function()if u()-A.grant<90 then return false,b('¿H÷ÊﬂOP“A[˘G–ïˇ¡ ')..(90-u()+A.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return J.tx(function()A.grant=u()local X=s(100)<=35+K(T.craftLevel(f,16)/2)+f.stats[5]*2
local p=W.big(g,120+(q.class or 1)*110)if X then W.treasury[g]=cS+p;a.err=b('˜Y˘BJB')..a.dollars(p)..'.'else a.err=b('˜Y˘BXNZf˚˝LMÃ¸.')end
return true
end)end))H(A.debt>0 and b('–ìehs¡f·J”I')..a.dollars(A.debt)or b('ı«Iehs¡ ')..a.dollars(W.big(g,600)),at(function()if A.debt>0 then return false,b('–ìdM[*E')..a.dollars(A.debtWk or 1)..b('PR+Sˆ.')end
return J.tx(function()A.debt,A.debtWk=W.big(g,690),W.big(g,24);W.treasury[g]=cS+W.big(g,600);a.err=b('˛∆KKUGıO*E')..a.dollars(A.debtWk)..b('PR+SˆF*H˘Uj.');return true end)
end))a.btn(8,d,228,54,b('ı«I ÓŒW'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b('–ë»BO&˘'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b('¿ÊLV»e'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b('–£A XDÀ'),function()a.confirm(b('–£ArDB—çO?'),b('˜+ˆˇCƒiRCOCtÙL’r~.'),function()J.tx(function()A.fall(b('€ﬁA XDÀ.'));a.screen='politics';return true end)end,b('–£'))
end);d=d+60
if W.lastActionMsg then d=a.wrap(W.lastActionMsg,d+6,444,22,3)end
a.wrap(b('˙yUC&C22% ZAÓ∆&C+S]EiBËo:WVNW&NPdG˝C+SA…eBÊCD«‹Y”V.'),t(d+6,660),444,21,3)
else
local r=q.d
local d=212
local function ca(p,ae)a.bold(16,d,p,170,19);for e=1,10 do local m=190+(e-1)*22;if e<=ae then a.ink(m,d+4,18,14)else a.box(m,d+4,18,14)end end;a.bold(416,d,tostring(ae),50,20,true);d=d+36 end
ca(b('–ú˘'),r.care);ca(b('–ß'),r.clean);ca(b('¿'),r.safe);ca(b('˝'),r.road)
d=d+6
local function aS(j,H)a.text(16,d,j,270,18);a.bold(280,d,tostring(H),186,19,true);d=d+30 end
aS(b('–ñ'),a.num(r.pop));aS(b('–òˇ '),a.num(r.seek));aS(b('–ë'),a.num(r.poor));aS(b('¿'),a.num(q.firms))
aS(b('–†~Z”IALEB~'),a.num(r.births)..' / '..a.num(r.deaths))local P,ad=a.Past.ruinText(g)if P then d=a.wrap(b('–ìeP”D=Ÿ N[f')..P..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b('¿◊‹eÍ'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b('¿Y=W~T'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[14]=function(aN,ai,bW)
return function(g,D,eF)local E=ai.plan(g)[D]local P={k='lot',c=eF}if E.t=='obj'then P.b,P.bk='bld',E.k
elseif E.t=='park'or E.t=='church'or E.t=='bank'or E.t=='club'then P.b,P.bk='bld',E.t
elseif E.t=='own'and E.o.k=='m'then P.b,P.bk='bld',tonumber(E.o.s)or E.o.s
elseif E.t=='own'and E.o.k=='clear'then P.b=nil
elseif E.t=='free'then P.b=nil
elseif ai.LAND[E.t]then P.b=E.t
else return false end
bW.drop(g,E)ai.own[g]=ai.own[g]or{}ai.own[g][D]=P
ai.touch();aN.refresh()return true
end
end,
[15]=function(J,an,ai,a,l,bW,t,F)
return function(g,D)local E=ai.plan(g)[D]local i=E.t=='own'and E.o
if not i or i.k~='firm'then return false end
local O,p=bW.firm(i.f)if not O then return false end
return J.tx(function()if(O.acqK or 0)>0 then bW.drop(g,{t='obj',k=O.acqK,u=O.acqU})end
local eN=an.retail(O)an.closeAndSellFirm(p)ai.own[g][D]={k='lot',b='bld',bk=eN and 19 or 13,c=t((ai.own[g][D]or{}).c or 0,F(ai.land(g,D)+(a.Items.homePrice(l.Cities()[g])or 400)*0.3))}for B,C in pairs(ai.own[g])do if C.f==O.id and C.k~='lot'then ai.own[g][B]={k='lot',b='bld',bk=13,c=t(C.c or 0,20)}end end
ai.touch()return true
end)end
end,
[16]=function(J,b,v,W,a,l,s,ef,en,aE,bD,t,L,u,F,be,dx,eV)
return function(g,i,p)local f=a.person
if f.cash<p then return false,b('¯  ')..a.dollars(p-f.cash)..'.'end
if u()-ef(g,i)<60 then return false,b('ıdﬁCƒDZABÒG¿~ÊMC≈Ë[˘.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return J.tx(function()local aK,az=be(g,i),v.need(g,i)
i.n=(i.n or 0)+1
if not eV(g,i)then
bD(g,i,0);dx(g,i)W.addFame(g,-5)if s(100)<=20+v.law(g)*5 then
a.EduLaw.openCase(g,b('¿'),F(L(p,400)/2),15,7)v.msg=aE(i)and aK..b('*LÃM N@UAFAK«G¿u«CDABT—Ñ^G˝UAÒÔŸFÙL’R+Sˆ.')
or aK..b('RN›]Àr DY^Gı~MËZ˘uLG˝UA·JpIPdFﬂÙL’R+Sˆ.')else v.msg=aK..b('WXMÎuÒFK^Îdf˚ÏLMG–ò@ÒIsHC“hDeŒ¸.')end
a.log(aE(i)and b('¿˘')or b('–ú—ç'),b('ı«ÀRCoŸ.'))return true
end
if p<az then
bD(g,i,1)if i.n>=4 or p<az*0.2 and i.n>=2 then
dx(g,i)v.msg=aK..b('PD¡f˚–úWPjAO Ó¡]Ct¸G¿≈Ë[˘WˆBC…~M.')
else
i.say=p<az*0.35 and b('˚–≠w∆? –ØRCˆÙ¸G˜BœEyS.')or p<az*0.7 and b('˚–Ø*EG–ìViMCHF=]EH¸.')
or b('˚¿AOJG–ïˇ¡Ù‘-‘IH¸.')end
return true
end
f.cash=f.cash-p
bD(g,i,1)if i.k=='plot'then v.take(g,i.i,p)elseif i.k=='permit'then v.perm[v.key(g,i.f,i.b)]={t=u()+180,d=i.d};if v.app and v.app.c==g then v.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then v.roof[g]={e=v.epoch(g),t=u()+180}elseif aE(i)then local aa=a.Street.get();aa.cop[g]=v.chiefEra(g);local U=l.Cities()[g].country;aa.heat[U]=t(0,(aa.heat[U]or 0)-20)end
v.trail[#v.trail+1]={c=g,s=p,r=en(g,i,p),w=12,h=aE(i)and 1 or nil}v.msg=aK..(i.k=='plot'and b('W&N“≈Àf˚–óÍ&Cz» zŒG˝Fœ~¸G–£DÈPFJCSEBK^.')
or i.k=='permit'and b(' DM*»…f˚–≠Y⁄PR¡Œ ≈T¸G–†UCDNr~.')or i.k=='roof'and b(' pNÎTCeB≈ÈqNPR¡f˚–óÃI¡WK]¸G¿Y~BqN.')
or aE(i)and b('›‡¡›uÒPW—ÑFBA T◊G–ë’ V uPM‹OEG–¢LIuÒRU TˆR+Sˆf')..a.dollars(v.chiefFee(g))..'.'
or b(' ŸDN*ÀqHN ¡P ToG˚˛CS? ¯CRT⁄ES¸.'))a.log(aE(i)and b('¿˘')or b('–ú—ç'),(aE(i)and b('€@⁄ViZpIRJ&^rŸ˘f')or b('€@⁄ViZpIË—çHf'))..a.dollars(p)..'.')
return true
end)end
end,
[17]=function(J,b,v,W,ai,a,l,N,aE,ev,t,be)
return function()local g,i,f=l.S(a.hero),v.deal,a.person
if not g or not i or W.mayorCid==g and not aE(i)or i.k=='case'and not a.EduLaw.legalCase and not v.msg then a.screen=g and'place'or'map';return end
local q=l.Cities()[g]local bX=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(b('–†ViÕ’WNS'),l.title(q))local aK,e=be(g,i),ev(g,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aK,cid=g,craftId=aE(i)and 24 or 16,slot=aE(i)and 71 or 70},nil)
a.bold(136,78,(aE(i)and b('¯J&rŸ˘A')or b('–ú—ç '))..aK,334,20)a.text(136,108,e==nil and b('–ëL¡ ŸFƒRC=N')or e and b('–ìVi«FL¡G–ò@ DHM')or b('–ìVi«F√ŒG˝Cy]'),334,17)
a.text(136,134,b('¿iÈP DOf')..v.lawWord(g),334,17)a.text(136,160,b('ı‹eC')..q.d.safe..'/10 ¬∑ '..b('  ')..a.dollars(f.cash),334,17)if v.msg then
local d=a.wrap(v.msg,216,444,27)
a.btn(8,t(380,d+24),464,68,b('˝'),function()v.msg,v.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or bX end)a.bottom(function()v.msg,v.deal=nil,nil;a.screen=bX end)return
end
if aE(i)and v.paid(g)then
a.wrap(b('˚ı¡WK]FeWMG–êP MFM¸G˛ˆR+Sˆﬁ~M ')..a.dollars(v.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b('¿L√»QM'),function()J.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bX));return
end
local bl=i.k=='plot'and b('¯UﬁDÈ ˘S^FKW]f')..ai.nameOf(g,i.i)or i.k=='case'and b('¯ﬂsÂISf')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and b('¯ﬂOUf')..v.title(i.f,i.b)or i.k=='roof'and(v.roofed(g)and b('˙ﬁCzÂ NPdFˇ¡@f')..v.roofed(g)..b('G–úÊﬂ‰M')or b('¿DIK~B…jNPRsuŒ@S'))
or b('¿DIKŸ˘WXMP@≈ˆ DeÔfCy‡ƒFUCH')local d=a.wrap(i.say or bl..'.',208,444,24,3)local j,H=a.Odds.guess(v.need(g,i),g*83+(aE(i)and 1 or 2))
d=a.wrap(j and e~=false and b('¿- tF^ÙSVÀRﬂ')..a.dollars(j)..b('‚Äì')..a.dollars(H)..'.'or b('˜ÁEu NF√]G˙& QM y]EuÒF≈ËJEA.'),t(d+4,262),444,21,2)
local function at(aW)return function()local X,n=aW();if not X then a.err=n or b('˜ .')end end end
d=t(d+6,312)if e==nil then a.btn(8,d,464,52,b('˜=JBO»¬∑ 2ÙF$5'),at(function()return v.ask(g,i)end))end
i.sum=N(i.sum or 50,5,t(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for B=0,2 do local p=ab*({1,5,20})[B+1]a.btn(8+B*156,428,152,50,'+'..p,function()i.sum=i.sum+p end)
a.btn(8+B*156,482,152,50,'-'..p,function()i.sum=t(5,i.sum-p)end)end
a.btn(8,540,464,64,b('¿YÊ÷›uÒ ')..a.dollars(i.sum),function()if(i.n or 0)>0 then at(function()return v.offer(g,i,i.sum)end)();return end
a.confirm(b('˝»«À?'),a.dollars(i.sum)..b('G–ß√ŒhXTNqÊNr»KŸ˘ˆG˛wL¡FSNP¡WOFﬂˇ¡“A[˘B—çwÊNPf⁄B.'),at(function()return v.offer(g,i,i.sum)end),b('˝'))
end)a.wrap(b('–©+ÂhuÒrNqNftÕÁCJFtËUCYˆG˜RVÙSV^P ToNC¡Ro»sV.'),612,444,21,4)
a.bottom(a.go(bX))end
end,
[18]=function(W,d_,ai,a,l,N,t,L,F)
return function(g,O,H,r,ct)local q=l.Cities()[g]local c,p=q.class or 1,ai.districts(q)local bs,db=r==1 and p>1,r==p and p>1 or p==1
local bw=q.d or{}local eH=(bw.poor or 0)/t(1,bw.pop or 1)
local et=(bw.seek or 0)/t(1,(bw.seek or 0)+(bw.work or 0))local ad={}local function x(ae,bI,by)ae=F(ae);if ae~=0 then ad[#ad+1]={ae,bI,by}end;return ae end
local h=62
h=h+x(-d_[H]*(O==3 and 6 or 11)*(bs and 1.7 or db and 0.6 or 1)*(ct and 0.4 or 1),'–¥—ã–º –∏ –≥—Ä–æ—Ö–æ—Ç','smoke and noise')
h=h+x(-(c-1)*(bs and 13 or db and 2 or 6),bs and'—Ü–µ–Ω—Ç—Ä –±–æ–≥–∞—Ç–æ–≥–æ –≥–æ—Ä–æ–¥–∞'or'–≥–æ—Ä–æ–¥ –Ω–µ–±–µ–¥–Ω—ã–π',bs and'the centre of a rich town'or'the town is not poor')h=h+x(L(26,eH*45),'–≥–æ—Ä–æ–¥—É –Ω—É–∂–Ω—ã –¥–µ–Ω—å–≥–∏','the town needs money')h=h+x(L(24,et*170),'–ª—é–¥—è–º –Ω—É–∂–Ω–∞ —Ä–∞–±–æ—Ç–∞','people need jobs')
local cM=a.Ward.info(g,r).wealth
if p>1 then h=h+x((5-cM)*2,cM>5 and'—Ä–∞–π–æ–Ω –±–æ–≥–∞—Ç—ã–π'or'—Ä–∞–π–æ–Ω –±–µ–¥–Ω—ã–π',cM>5 and'a rich district'or'a poor district')end
if bs and c>=2 then h=h+x(-10,'–∂–∏—Ç–µ–ª–∏ —Ü–µ–Ω—Ç—Ä–∞ –Ω–∞–ø–∏—à—É—Ç –∂–∞–ª–æ–±—É','the centre will complain')end
h=h+x(L(8,W.getFame(g)/8),'–≤–∞—Å –∑–¥–µ—Å—å –∑–Ω–∞—é—Ç','you are known here')if a.person.traits and a.person.traits.record then h=h+x(-12,'—É –≤–∞—Å —Å—É–¥–∏–º–æ—Å—Ç—å','you have a record')end
table.sort(ad,function(m,d)return math.abs(m[1])>math.abs(d[1])end)return N(h,2,97),ad
end
end,
[19]=function(J,b,v,a,s,u)
return function(g,O,H,r,ct)local f,p=a.person,v.fee(g)if v.app then return false,b('˙ÔÕﬁCOQz ˆ.')end
local e=v.key(g,O,H)if(v.deny[e..':'..r]or 0)>u()then return false,b('–óÃICXÓJG˜VBL’ ')..(v.deny[e..':'..r]-u())..b('@.FZA≈hOu.')end
if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(60)then return false,a.err end
return J.tx(function()f.cash=f.cash-p
v.app={c=g,f=O,b=H,d=r,k=ct and 1 or nil,t=u()+6+s(9)}a.log(b('–ë'),b('¿~◊E‰Uf')..v.title(O,H)..'.')return true
end)end
end,
[20]=function(b,v,a,s,u)
return function()local j=v.app
if not j then return end
v.app=nil
local e=v.key(j.c,j.f,j.b)local c,ad=v.chance(j.c,j.f,j.b,j.d,j.k)local h
if s(100)<=c then v.perm[e]={t=u()+180,d=j.d,k=j.k};h=b('–†UCKUf')..v.title(j.f,j.b)..b('G˝DNr~.')
else
v.deny[e..':'..j.d]=u()+60
local P;for Y,m in ipairs(ad)do if m[1]<0 then P=b(m[2],m[3]);break end end
h=b('˙: ')..v.title(j.f,j.b)..(P and b('G¿z=f')..P or'')..'.'end
a.log(b('–ë'),h)return h
end
end,
[21]=function(an,b,v,a)
return function(g,O,H)local m=v.granted(g,O,H)if not m then return false,b('¯ﬂOUCeÍ.')end
local cw=m.k and v.filterCost(O)or 0
if a.person.cash<an.FORMATS[O][4]+an.start(O)+cw then return false,b('¯ ')..a.dollars(an.FORMATS[O][4]+an.start(O)+cw)..'.'end
local X,C=an.openNew(g,O,an.start(O),nil,false,H)if not X then return false,C end
a.person.cash=a.person.cash-cw
v.perm[v.key(g,O,H)]=nil
v.settle(an.firms[#an.firms],m)return true
end
end,
[22]=function(J,an,b,v,W,ai,a,l,N,K,t,L,u)
return function()local g,i=l.S(a.hero),v.pick
local q=g and l.Cities()[g]if not q or q.ghost or not i then a.screen='business';return end
local p=ai.districts(q)i.d=N(i.d or p,1,p)local aU=an.chosenBranch or 1
a.header(b('–†UC∆‰~Dÿ'),v.title(i.f,aU))local j=v.app
if j then
a.wrap(b('˛^p OQz Nf')..v.title(j.f,j.b)..', '..l.title(l.Cities()[j.c])..b('G˙N@hL’ ')..t(1,j.t-u())..'.',90,444,28)
if j.c==g and W.mayorCid~=g then a.btn(8,230,464,62,b('¿⁄Vi÷Ë—çH'),function()v.go({k='permit',f=j.f,b=j.b,d=j.d})end)end
a.btn(8,304,464,62,b('˙»‰U'),function()J.tx(function()v.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local m=v.granted(g,i.f,aU)if m then
a.wrap(b('–†UC√f')..a.Ward.name(g,m.d or 1)..b(', ˇ¡  ')..m.t-u()..b('G˝SEXHN[P —ç^ OuFDÈrRœEeﬁCX¡.')..(m.k and b(' ¿ECÔŒ —ÑZÂfˇ¡ ')..a.dollars(v.filterCost(i.f))..'.'or''),90,444,27)
local dc=an.FORMATS[i.f][4]+an.start(i.f)+(m.k and v.filterCost(i.f)or 0)a.btn(8,260,464,70,b('˙ ¬∑ ')..a.dollars(an.FORMATS[i.f][4]+an.start(i.f)+(m.k and v.filterCost(i.f)or 0)),function()if a.person.cash<dc then an.credit(dc,a.upper(v.title(i.f,aU)),function()return v.open(g,i.f,aU)end);return end
local X,n=v.open(g,i.f,aU)if X then a.screen='business';a.filter=1;a.navFilter=true else a.err=n end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('–ì '),448,20)local x=K(464/p)for e=1,p do
a.btn(8+(e-1)*x,102,x-4,54,p==1 and b('–£ ')or a.Ward.name(g,e),function()i.d=e end)
if e==i.d then a.ink(14+(e-1)*x,148,x-16,5)end
end
a.btn(8,166,464,54,(i.k and'‚óè 'or'‚óã ')..b('¿·÷—ÑZÂ„ ')..a.dollars(v.filterCost(i.f)),function()i.k=not i.k end)local c,ad=v.chance(g,i.f,aU,i.d,i.k)a.bar(236,b('–®'),c,100)
local d=280
for e=1,L(5,#ad)do a.bold(16,d,(ad[e][1]>0 and'+'or'')..ad[e][1],60,19);a.text(80,d,b(ad[e][2],ad[e][3]),384,19);d=d+28 end
d=432
local function at(aW)return function()local X,n=aW();if not X then a.err=n or b('˜ .')end end end
a.btn(8,d,464,62,b('¿~»‰UC¬∑ 1ÙF')..a.dollars(v.fee(g)),at(function()return v.file(g,i.f,aU,i.d,i.k)end))if W.mayorCid==g then
a.btn(8,d+72,464,62,b('¿~p»j^W'),function()
a.confirm(b('¿~p»j^W?'),b('–ëDHFﬂeﬁMFTË—çPÍ¡ÕAG–£¡ ~yUFA—çËÊN s«[ .'),function()v.sign(g,i.f,aU,i.d)end,b('¿'))
end)else a.btn(8,d+72,464,62,b('¿⁄Vi÷Ë—çH'),function()v.go({k='permit',f=i.f,b=aU,d=i.d})end)end
a.wrap(b('˙N*z¡ÙL’ ~Ô-C+SG¿”CXÓBÊﬂƒOI≈hOu ZA≈ˆ XOFBÃIK‰V»VBL’@B[˘.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[23]=function(J,b,A,v,W,d2,y,a,t)
return function()local E=v.office()if not E then a.screen='deals';return end
local g=E=='mayor'and W.mayorCid or v.clerk().cid
a.header(b('˛  '),E=='mayor'and b(' —ç')or v.clerk().posTitle)local d=78
for Y,h in ipairs(d2)do
a.card(8,d,464,124,function()J.tx(function()v.st=h[1];return true end)end)if v.st==h[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(v.st==h[1]and'‚óè 'or'‚óã ')..y(h[2])..(h[1]=='take'and' ¬∑ +'..a.dollars(v.income(g))..b('/')or''),430,21)a.wrap(y(h[3]),d+42,432,23,3)d=d+134
end
local r=E=='mayor'and A.susp or v.dirt
a.bar(d+6,b('˜'),r,100)a.wrap((v.st=='honest'and E=='clerk'and b('˝EzA+Sf')..t(1,12-v.honor)..'. 'or'')
..b('¿iÈP DOf')..v.lawWord(g)..b('G–ßt u DHFtÕDC=~«W+.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[24]=function(aM,J,o,ay,b,y,a,l,s,bj,t,u)
return function(e)local f,g=a.person,l.S(a.hero)local C,D=o.find(f,e)if not C or not g then return false end
if bj(C)then return false,b('–õUCˇ¡@DN.')end
local aa,aR=ay.localClinicState(g)if aa~='open'then return false,aR end
local p=o.price(e,C.s)if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(240)then return false,a.err end
return J.tx(function()f.cash=f.cash-p
local c5,es,ed=o.odds(e,C.s)local P=s(100)if P<=ed then o.die(e,b('˙L˘ BAdG–•≈WSJP¡Fw⁄.'));return true end
if aM[e][5]then f.energy=t(5,f.energy-40)end
local i=s(100)if i<=c5 then table.remove(f.ail,D);o.msg=y(aM[e][1])..b(': .')elseif i<=c5+es then C.h=u()+182;C.s=t(1,C.s-1);o.msg=y(aM[e][1])..b('fY’IM‡G–ßL’r~BUC=EKiM.')
else C.f=u();o.msg=y(aM[e][1])..b(':RCK⁄G–úÊﬂK‰V»ˇ¡ O.')end
a.log(b('–ë˘'),o.msg)return true
end)end
end,
[25]=function(J,o,ay,b,a,l,u)
return function()
local f,g=a.person,l.S(a.hero)if not g then return false,b('ıOA√IÁE‹eÍ.')end
local aa,aR=ay.localClinicState(g)if aa~='open'then return false,aR end
if f.cash<8 then return false,b('˙  $8.')end
if not a.Week.spend(120)then return false,a.err end
return J.tx(function()f.cash=f.cash-8;f.exam=u()local p=0
for Y,C in ipairs(f.ail or{})do if not C.v then p=p+1;C.v=1 end end
o.msg=p>0 and b('ıORZ[q-wspJG¯AY’FEXePRCJ.')or b('ıOrJFKDJqÓJf˚–ì~U¸G¯V⁄E…=Ÿ.')
return true
end)end
end,
[26]=function(J,o,ay,b,a,l,t)
return function()
local f,g=a.person,l.S(a.hero)local i=f.inj
if not i or i.c then return false,b('–¢OﬁCQ.')end
if not g then return false,b('ıOA√IÁE‹eÍ.')end
local aa,aR=ay.localClinicState(g)
if aa~='open'then return false,aR end
if f.cash<12 then return false,b('¯ $12.')end
if not a.Week.spend(120)then return false,a.err end
return J.tx(function()f.cash=f.cash-12;i.c=1;i.w=t(1,math.ceil(i.w*0.6));o.msg=b('¯JÊZAqoGÏ¡ÕDCA’ ”ÊU.');return true end)
end
end,
[27]=function(aM,o,b,y,a,l,bj,L)
return function(f)local ad,h={},0
local function x(p,bI,by)if p>=0.1 then h=h+p;ad[#ad+1]={p,b(bI,by)}end end
x(o.ageRisk(f),'–≤–æ–∑—Ä–∞—Å—Ç','age')
for Y,C in ipairs(f.ail or{})do
if C.v or C.s>=2 then local r=aM[C.k];if r[3]>0 and not bj(C)then x(C.s==3 and L(90,r[3]*40)or C.s==2 and r[3]*9 or r[3]*2.5,a.lower(y(r[1])),a.lower(y(r[1])))end end
end
local B,q=a.Jobs and a.Jobs.current,l.city(a.hero)if B and(B.load or 1)>=2 then x((B.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'–æ–ø–∞—Å–Ω–∞—è —Ä–∞–±–æ—Ç–∞','dangerous work')end
if(f.health or 80)<40 then x((40-f.health)*0.8,'—Å–ª–∞–±–æ–µ –∑–¥–æ—Ä–æ–≤—å–µ','poor health')end
if(f.illness or 0)>=2 then x(f.illness*12,'—Ç—è–∂—ë–ª–∞—è –±–æ–ª–µ–∑–Ω—å','a serious illness')end
if(f.satiety or 60)<20 then x(15,'–≥–æ–ª–æ–¥','hunger')end
if f.housing=='none'and not f.tent then x(4,'–Ω–æ—á—ë–≤–∫–∏ –Ω–∞ —É–ª–∏—Ü–µ','nights in the open')end
if q and q.d and q.d.safe and q.d.safe<=4 then x((5-q.d.safe)*0.22,'–æ–ø–∞—Å–Ω—ã–π –≥–æ—Ä–æ–¥','a dangerous town')end
x(0.6,'—Å–ª—É—á–∞–π','chance')table.sort(ad,function(m,d)return m[1]>d[1]end)return L(99,h),ad
end
end,
[28]=function(aM,o,T,dL,b,d1,y,a,l,bj,L,u,F)
return function()local f=a.person
local P,ad=o.risk(f)a.header(b('–ó'),a.years(T.age(f))..b('„*+S e ')..T.healthCap(f))a.bar(76,b('–ó'),f.health,100)a.bold(16,108,b('–†pﬁLNIB~f')..(P<1 and'<1'or tostring(F(P)))..'%',448,22)
local h=''for e=1,L(4,#ad)do h=h..(e>1 and', 'or'')..ad[e][2]..' '..(ad[e][1]<1 and'<1'or tostring(F(ad[e][1])))end
local d=a.wrap(b('–òÙœE‡ N[f')..h..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function at(aW)return function()local X,n=aW();if not X then a.err=n or b('˜ .')else a.err=o.msg end;o.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,T.illName(f.illness),420,19);a.text(18,d+32,b('‰DBZA:PO ZATDÿ'),420,16);a.bold(446,d+12,'‚Ä∫',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,y(dL[f.inj.k][1]),300,19);a.text(18,d+32,b('s¡ÙL’R+Sf')..f.inj.w..(f.inj.c and b(' ¬∑ ')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b('–ì ¬∑ $12'),at(o.heal))end
d=d+64
end
if a.Maim and l.S(a.hero)then local bP=a.Maim.rows(f,d);if o.msg then a.err=o.msg;o.msg=nil end;d=bP end
local be=0
for Y,C in ipairs(f.ail or{})do
if(C.v or C.s>=2)and d<540 then
be=be+1
a.card(8,d,464,58);a.bold(18,d+6,y(aM[C.k][1])..' ¬∑ '..y(d1[C.s]),320,18)
a.text(18,d+32,bj(C)and b('M‡Fˇ¡@f')..C.h-u()or y(aM[C.k][2]),320,16)if not bj(C)then
a.btn(344,d+6,122,46,b('–õ'),function()local c,M,r=o.odds(C.k,C.s)a.confirm(y(aM[C.k][1]),a.upper(y(aM[C.k][6]))..', '..a.dollars(o.price(C.k,C.s))..b('G€MWVtf')..c..b('%F‘NÎK~f')..L(100-c,M)..'%'..(r>0 and b('G–†pﬁLNI∆DYf')..r..'%'or'')..'.',at(function()return o.treat(C.k)end),b('–õ'))
end)end
d=d+64
end
end
if be==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b('€RœE…DNG–≠weFﬂXiCY’A=JBYQfOP‹~ DM*HA”X.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b('˙X„ 2ÙF$8'),at(o.exam))a.btn(244,610,228,62,b('–ë˘'),a.go('clinic'))if f.exam then a.text(16,582,b('¿”+&h”X@Rsf')..u()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[29]=function(a,l,aT,t,F)
return function(g,n)
local q,av=l.Cities()[g],{}if n=='plane'then
local cV,bP=l.xy(q.cells[1])for V,c in ipairs(l.Cities())do if V~=g and not c.ghost and(c.air or c.class>=3)then
local dD,dE=l.xy(c.cells[1]);local r=t(aT(cV-dD),aT(bP-dE));local ag={}for e=0,r do ag[e+1]=1+F(cV+(dD-cV)*e/r)+F(bP+(dE-bP)*e/r)*a.cols end
if r>=4 then av[#av+1]={V,r,ag}end
end end
else
local aD,i,e,bx={},{},1,{}for Y,c in ipairs(q.cells)do aD[c]=0;bx[c]=0;i[#i+1]=c end
if q.stop and not aD[q.stop]then aD[q.stop]=0;bx[q.stop]=0;i[#i+1]=q.stop end
local dv={[g]=true}while e<=#i do
local D=i[e];e=e+1
local h=l.S(D)if h and not dv[h]and not l.Cities()[h].ghost and(n~='train'or l.Cities()[h].station)then
dv[h]=true
local ag,j={},D
while j and j~=0 do table.insert(ag,1,j);j=aD[j]end
if#ag>=3 then av[#av+1]={h,#ag-1,ag}end
end
if bx[D]<60 then for r=1,6 do
local B=l.near(D,r)if B and not aD[B]and(n=='train'and l.railed(D,B)or n~='train'and l.road(D,B))then aD[B]=D;bx[B]=bx[D]+1;i[#i+1]=B end
end end
end
end
table.sort(av,function(j,H)if j[2]~=H[2]then return j[2]<H[2]end;return j[1]<H[1]end)
return av
end
end,
[30]=function(bm,_,G,a,K,t,L,u,eE,F,e_)
return function()local B,n=_.current,G.mode()if not n then return{}end
local aI=B.cid..':'..u()..':'..n..G.n
if G.day and G.day.k==aI then return G.day.l end
local aC,aw=e_(B.cid,n),{}local el=n=='call'and 9 or({14,22,34,99})[G.grade()]*(n=='plane'and 2 or 1)while#aC>2 and aC[#aC][2]>el do aC[#aC]=nil end
for e=1,L(3,#aC)do
local j,H=K((e-1)*#aC/L(3,#aC))+1,K(e*#aC/L(3,#aC))
local x=aC[j+a.roll(B.cid*7+e,u()+G.n,H-j+1)-1]local M=t(1,F(x[2]*eE(n)))aw[e]={to=x[1],d=x[2],path=x[3],h=M,pay=t(3,F(B.weeklyPay*((n=='call'and 0.06 or 0.1)+M*0.016))),g=a.roll(B.cid+e,u()+5,#bm)}end
G.day={k=aI,l=aw}return aw
end
end,
[31]=function(a,l,K)
return function(c)local j,H=c.path,c.n
local aD,aZ=K((c.i-1)*(#j-1)/H)+1,K(c.i*(#j-1)/H)+1
local h={a=aD,b=aZ,hill=0,wood=0,water=0}for e=aD+1,aZ do
local M=j[e]if M<=a.totalHex and M>=1 then
if l.W(M)then h.water=h.water+1 elseif l.T(M)==3 then h.hill=h.hill+1 elseif l.B(M)==1 then h.wood=h.wood+1 end
if e>1 and l.stream(j[e-1],M)then h.river=true end
local q=l.S(M);if q and e<#j and q~=c.h and q~=c.to and not l.Cities()[q].ghost then h.town=q end
end
end
h.night=(c.clock%24)>=21 or c.clock%24<5
return h
end
end,
[32]=function(J,_,b,G,a,l,N,s,L,u,F,cQ,bO)
return function(E)local B,f=_.current,a.person
if G.cur then return false end
if G.mode()=='call'and u()<(G.rest or 0)then a.err=b('¯VPVÕNÙL’@f')..G.rest-u()..'.';return false end
if l.S(a.hero)~=B.cid then a.err=b('–†R=N[P‹eCOX.');return false end
if f.energy<45 then a.err=b('–óB≈IDRCTˆ:Rﬂ45Õ~HD.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b('ıORCƒDZPdP .');return false end
if B.lastShiftDay==u()or(a.hour or 8)>12 then a.err=b('˜œ~r]G–†ﬁ~« ‘H.');return false end
return J.tx(function()local c={m=G.mode(),h=B.cid,to=E.to,path=E.path,d=E.d,hrs=E.h,pay=E.pay,g=E.g,n=#E.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local de=c.m=='call'and N(F(E.d/2),2,4)or N(F(E.d/3),3,6)if c.m=='plane'then c.n=de else c.q=L(1,de/c.n)end
if c.m=='call'then G.rest=u()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+s(14)elseif c.m=='plane'then c.pax=4+s(a.year<1950 and 8 or 40)end
G.cur=c;B.lastShiftDay=u();cQ(c);bO(c);a.screen='run'return true
end)end
end,
[33]=function(T,_,G,a,N,s,t)
return function(c,aj)local f=a.person
c.late=c.late+(aj.t or 0);c.load=N(c.load+(aj.l or 0),0,100);c.z=c.z+(aj.z or 0);c.fuel=N(c.fuel+(aj.fu or 0),0,100)c.used=c.used+t(0,aj.t or 0);c.clock=c.clock+(aj.t or 0)/60
f.cash=f.cash+(aj.c or 0);f.mood=N((f.mood or 60)+(aj.m or 0),0,100)
if aj.f and a.Politics then a.Politics.addFame(c.h,aj.f)end
if aj.k then T.gainCraft(f,_.current and _.current.craftId or 19,aj.k)end
if aj.r and s(100)<=aj.r then G.crash(c)end
end
end,
[34]=function(T,_,bh,a,N,t,F,bK)
return function(c,e)local h,B=bK(c),_.current
local P
if c.m=='plane'then P=e==1 and 3+h.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local dt=c.m=='train'and 0.5 or 1
P=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+(bh.ADD[c.wx]+(c.wx==5 and(h.hill>0 or h.river)and 8 or 0))*dt
P=P*({0.35,1,1.4+(bh.FAST[c.wx]-1.4)*dt})[e]end
P=P*(1+t(0,c.z-40)/50)*(1.15-T.craftLevel(a.person,B and B.craftId or 19)/160)
return N(F(P*(c.q or 1)),1,85)end
end,
[35]=function(J,ch,b,G,y,d7,a,l,N,s,a9,t,L,F,bK,bO)
return function(e)local c=G.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b('˜=JBKoMCo.');return false end
return J.tx(function()local h,f=bK(c),a.person
local i=c.q or 1;c.sp=e
local n,eJ=G.minutes(c,e),G.risk(c,e)c.msg=nil
c.late=c.late+n-(c.q and c.hrs*60/c.n*1.04 or F(c.hrs*60/c.n*1.04));c.used=c.used+n;c.clock=c.clock+n/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*i)+(h.night and 5*i or 0)if c.m=='plane'then c.fuel=c.fuel-F(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*i-L(12,h.hill*5*i)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b('¿ﬁJF·PDJG¿YdBK&ÚÍUÛ')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or F(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=t(0,c.load-40);c.used=c.used+90;c.msg=b('–ëADG˜SA∆ƒuF@ D⁄jG–ëUo*z’A∆SœÛ')
else c.late=c.late+40;c.used=c.used+40;c.msg=b('–ëUo›uZ[G˜eËo‘ A T&DH@ELAAyO].')end
end
if s(100)<=eJ then
local bc=s(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and s(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..y(d7[c.m][bc])a9(c,12+s(18));c.load=t(0,c.load-5-s(14))if s(100)<=7 then G.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and h.town and not c.q then local p=s(9)-4;c.pax=N(c.pax+p,2,40)end
if c.q and c.m=='bus'and G.here(c)and c.stop~=c.i and not(c.i>1 and l.S(c.path[c.i+1])==l.S(c.path[c.i]))then
c.load=t(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b('˙D◊VÀ*HJG–¢HCXSAƒAALIOÓ ˆ y —ç^P.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=s(3),s=s(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=s(4),g=1}else G.arrive()end
return true
end
bO(c)local q=c.q and G.here(c)if q and q~=c.seen then c.seen=q;c.msg=(c.msg and c.msg..' 'or'')..b('€P—äÚ‹e ')..l.title(l.Cities()[q])..(c.m=='train'and'.'or b('G–óÃI√IsOT.'))end
if not c.broken and s(100)<=55*i then
local aC=#ch[c.m];local C=s(aC);if C==c.last then C=C%aC+1 end
c.ev=C;c.last=C
end
return true
end)end
end,
[36]=function(J,b,G,a,N,s,eo,t,L)
return function()local c=G.cur
if not c or c.ev or c.fin then return false end
local q=c.q and G.here(c)if c.z<10 and not(q and c.m=='bus'and c.stop~=c.i)then a.err=b('€ ˇ¡RCDJFAƒ~÷ÃI^.');return false end
return J.tx(function()c.z=t(0,c.z-22);eo(c,{t=q and c.m=='bus'and 8 or 15})c.msg=b('¿·ŸG¯⁄AKZFst &.')if q and c.m=='bus'and c.stop~=c.i then local aw,dk=s(5),s(6);c.stop=c.i;c.pax=N(c.pax-aw+dk,2,40);c.load=L(100,c.load+6);c.msg=b('˙D◊VTG€Ÿf')..aw..b('FÿŸf')..dk..'.'end
return true
end)end
end,
[37]=function(J,b,G,a,N,s,a9,t,L,F)
return function(e)local c=G.cur;local O=c.fin
local az=N(4-F((O.w+O.s+(O.wx>1 and 2 or 0))/2.4),1,3)return J.tx(function()c.fin=nil
if e==az then c.load=L(100,c.load+6);c.msg=b('ıDÚÒI@ÒG˝ŒhXJÙ√.')elseif e<az then a9(c,8);c.msg=b('–óQiZAOﬂAKA*LHÔÎ‡sﬁ i√O.')
else c.load=t(0,c.load-22);c.msg=b('¿HÚLHÎB =G–ßt~ŒrA^.');if e-az>1 and s(12)==1 then G.crash(c)end end
if a.person.alive then G.arrive()end
return true
end)end
end,
[38]=function(J,b,G,a,s,t,L)
return function(e)local c=G.cur;local O=c.fin
return J.tx(function()if e==5 then
if c.fuel<12 then a.err=b('¯Beh≈RCQMÕU=.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;O.w=s(4);return true
end
c.fin=nil
local dn=(e-O.w)%4
if dn==0 then c.load=L(100,c.load+8);c.msg=b('˜SA‰PNOFFTP›ÃG¿dÂ J.')elseif dn==2 then c.load=t(0,c.load-25);c.msg=b('ıNL“YJPWoG¿Y” QZFsiB…QZ.');if s(100)<=5 then G.crash(c)end
else c.load=t(0,c.load-10);c.msg=b('–ëÈVPNLG˜SA∆~ﬂYÃFK^Î≈FK^rVˇJpIAS.')end
if a.person.alive then G.arrive()end
return true
end)end
end,
[39]=function(T,_,b,dV,G,y,cm,a,l,N,K,t,L,u,F)
return function()local c,B,f=G.cur,_.current,a.person
local cu=c.back and c.h or c.to
local cB=t(1,F(c.used/60))if c.q and c.plan then c.late=F(c.used-c.plan)end
if B then B.leaveUntil=u()+K(cB/12)+6 end
f.energy=t(8,f.energy-F(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=F(c.late);c.load=F(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b('¯Bu]hJZAKŒh.')end end
G.quiet=true
local X=cm.ride(cB,'ride',l.Cities()[cu].cells[1])G.quiet=nil
if not X or not f.alive then G.cur=nil;return end
G.km=G.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bC,k=c.late+(c.out or 0),3
if bC>10 then k=k-1 end;if bC>45 then k=k-1 end;if bC>120 then k=k-1 end;if c.load<75 then k=k-1 end;if c.load<45 then k=k-1 end
if c.m=='call'then k=c.stars and t(0,c.stars-(k<2 and 1 or 0))or 0 end
k=t(0,k)local ar=F(c.pay*({0.2,0.6,1,1.35})[k+1])G.n=G.n+1;G.best=t(G.best,c.d*10)f.cash=f.cash+ar
local h=({b('–†PSÕÈ^.'),b('˝JFA‡].'),b('–• .'),b('–† T*EXj.')})[k+1]
h=h..' '..(bC>5 and b('˙KÍ&Fo‘f')..bC or b('ı'))..'. '..y(dV[c.m])..': '..c.load..'%. '..b('–† ')..a.dollars(ar)..'.'if B then
B.leaveUntil=0;B.shiftsDone=L(6,(B.shiftsDone or 0)+N(F(cB*2/8),1,4));B.lastShiftDay=u()
local ax=1+k;T.gainCraft(f,B.craftId or 19,ax);h=h..' '..T.craftName(B.craftId or 19)..' +'..ax..'.'end
if G.n%6==0 and G.n<=18 then h=h..b(' ıj@VLZArJÛ')end
a.log(b('–†'),l.title(l.Cities()[c.to])..'. '..h)
G.cur=nil;G.last=(c.msg and c.msg..' 'or'')..h
a.Items.syncHousing();a.screen='run'end
end,
[40]=function(J,b,G,a,s,t,cQ,bO)
return function()local c,f=G.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b('˜=JBƒMÃ:Rﬂ30Õ~HD.');return false end
if(a.hour or 8)>16 then a.err=b('¯B]IRCƒD«G–£H.');return false end
return J.tx(function()local i={};for e=#c.path,1,-1 do i[#i+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and t(0,c.late)or nil;cQ(c)if c.pax then c.pax=5+s(16)end
bO(c);a.screen='run'return true
end)end
end,
[41]=function(bh,a,l,K,t,L)
return function(c)local eB=a.oy;a.oy=0
local aq=c.at and#c.path or L(#c.path,K((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local ds=l.travel(c.path,aq,c.m=='plane')local m,d=ds(c.path[aq])if c.m=='plane'then
local ab,ae=ds(c.path[#c.path]);local r=t(1,((ab-m)^2+(ae-d)^2)^0.5)for e=34,L(r,420),22 do local j,H=m+(ab-m)*e/r,d+(ae-d)*e/r;local C,O=j+(ab-m)*12/r,H+(ae-d)*12/r
if j>2 and j<478 and C>2 and C<478 and H>90 and H<425 then for i=-1,1 do a.line(j,H+i,C,O+i)end end end
end
if c.wx and not c.at then bh.paint(c.q and c.wx or c.wx,86,428)end
a.cut(m-30,d-21,60,36);a.box(m-30,d-21,60,36);a.box(m-29,d-20,58,34);a.pic(c.m,m,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eB
end
end,
[42]=function(J,dH,bm,ch,dK,_,b,G,dY,d0,bh,y,a,l,d8,aT,c4,K,cz,a9,t,F,eL,bK)
return function()local c,B=G.cur,_.current
if not c then
local n=G.mode()if not n then a.screen='jobs';return end
a.header(n=='call'and b('ı  ˆ')or b('–†'),b('ƒ~« ‘H„ V ')..G.n..b(',  ')..G.km)local d=80
if G.last then d=a.wrap(G.last,d,444,24,7)+12 end
local av=G.offers()if#av==0 then a.wrap(n=='plane'and b('˝≈ —çHHVrÌN.')or b('˙ˆBÀBQ:RA~o‹eRCsW —ç.'),d,444,26)end
for e,E in ipairs(av)do
a.card(8,d,464,96,function()G.last=nil;G.start(E)end)a.bold(18,d+8,l.title(l.Cities()[E.to]),290,22);a.bold(330,d+8,a.dollars(E.pay),110,22)a.text(18,d+40,E.d*10 ..b('›„P ~Ô DeÔÙdV ')..E.h,430,18)
a.text(18,d+66,n=='call'and y(dH[B.craftId])or n=='lorry'and b(': ')..y(bm[E.g])or n=='train'and b('dW·')or n=='bus'and b(' ·◊VTAEe')or b('dÂqK'),430,17)
a.text(446,d+34,'‚Ä∫',20,24)d=d+104
end
if d<560 then a.wrap(n=='call'and b('˝ePP+¡CjF∆√CSNCÿ¡@SE≈TG€VÕ N OP@[IFXRœEspMqQFA‡ .')or b('ı CƒP+¡Cj:WeDFK~FˆA∆eGıÙ^‹eCÊﬂsLQ[qK«G–óB*Q«WÒ JV◊.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cu=c.back and c.h or c.to
eL(c)a.header(l.title(l.Cities()[c.back and c.to or c.h])..' - '..l.title(l.Cities()[cu]),c.at and b('')or c4(c)..' ¬∑ '..y(d8[c.wx])..b('„ ·J”I ')..c.d*10-K(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b('€P‹eC')..l.title(l.Cities()[c.to])..(c.late>5 and b('FKÍ&Co‘f')..c.late or b(', '))..'. '..b('¯œ ‡UG–úÊﬂK«F=√÷=^qÒ‘[P“UC«A.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b('ı«[ BS'),function()if a.person.energy<15 then a.err=b('˜=JBL+M:Rﬂ15Õ~HD.')else J.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b('˙ '),c.todo and function()a.confirm(b('–£QF…pIBS?'),b('ıd JG–óBP’rA…sQ«.'),G.home,b('–£'))end or G.home)
a.btn(244,616,228,62,b('˙XNIe'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local p,da=G.spare(c),c.t0+c.plan/60
a.text(16,418,b('˜ ')..c4({clock=da})..(da>=24 and b(' ')or'')..(p>=0 and b('„ sdËof')or b('„RC Nf'))..aT(p),300,17)
else a.text(16,418,c.late>5 and b('˙ NFof')..F(c.late)or c.late<-5 and b('–†◊C∆of')..-F(c.late)or b('¿EOp&ˆ'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b('ıWJuf')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,y(bm[c.back and c.g%#bm+1 or c.g]),142,17)end
local cP=c.m=='train'and a.year<1956
cz(16,440,c.m=='lorry'and b('–ì ˘')or c.m=='train'and b('¿')or b('˝VÁŒ'),c.load)cz(246,440,cP and b('¿')or b('–¢'),cP and c.st or c.fuel)
cz(16,460,b('–£DJ·'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local C=ch[c.m][c.ev]d=a.wrap(y(C[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,y(C[e+1][1]),function()G.answer(e)end)end
return
end
if c.fin then
local O=c.fin
if c.m=='train'then
d=a.wrap(b('ıL+ALHG˜· ')..y(({{'¡'},{''},{'¡'}})[O.w])..b(',  ')..y(({{''},{''},{''}})[O.s])..b(',  ')..(O.wx>1 and b('')or b(''))..b('G–ßtÕÁCÃq~qtËÈFt OCi«.'),d,444,24,5)+10
for e,p in ipairs({{'–£Wt—ÑOFJT'},{'–£P~T'},{'–£Wj⁄ELH='}})do a.btn(8,594+(e-1)*60,464,56,y(p),function()G.brake(e)end)end
else
d=a.wrap(b('ı&r”GıNL@N ')..y(dY[O.w])..b('G˜«[*HPNOG˜ ThDeŒ u@NFBA].'),d,444,24,4)+10
d=586
for e,p in ipairs({{'¯”^ÎÒ'},{'¯BÿDÈ'},{'¯ ˆ'},{'¯ '}})do a.btn(8+(e-1)%2*236,d+K((e-1)/2)*62,228,56,y(p),function()G.land(e)end)end
a.btn(8,d+124,464,54,b('ıeh≈„“ŸE-10'),function()G.land(5)end)
end
return
end
local h=bK(c)local j={}if h.hill>0 then j[#j+1]=b('')end
if h.wood>0 then j[#j+1]=b('')end
if h.water>0 then j[#j+1]=b('')end
if h.river and c.m~='plane'then j[#j+1]=b('')end
if h.night then j[#j+1]=b('')end
if h.town and h.town~=G.here(c)then j[#j+1]=b(' ')..l.title(l.Cities()[h.town])end
if c.q then d=a.wrap(b('¿: ')..bh.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b('ı: ')..(j[1]and table.concat(j,', ')or b('H=@e'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local m=8+(e-1)*156
a.card(m,d,152,96,function()G.go(e)end)a.bold(m+4,d+8,y((c.m=='plane'and dK or d0)[e]),144,20,true)a.text(m+4,d+38,c.m=='plane'and(c.wind[e]>0 and b('NLPWo ')..c.wind[e]or c.wind[e]<0 and b('NLP y ')..-c.wind[e]or b(''))or t(1,F(G.minutes(c,e)))..b(' '),144,16,true)
a.text(m+4,d+66,b(' ')..G.risk(c,e)..'%',144,17,true)end
d=d+104
local x=c.q and 152 or 228
a.btn(8,d,x,56,b('˙D◊VT'),G.halt)if cP then a.btn(c.q and 164 or 244,d,x,56,b('–£'),function()J.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;a9(c,10);c.load=t(0,c.load-6);c.msg=b('˜iJE‡◊:*ﬁ¡PRFdÂ ZFwzJ.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,x,56,G.here(c)and b('ÏOÌ¬∑ $2')or b('–ó'),G.fill)end
if c.q then a.btn(320,d,152,56,b('˝ '),G.onward)end
a.Rules.mark('run',440,566)end
end,
[43]=function(ah,a,s)
return function(B)local e=ah.kind(B)if e=='cut'then return({'cut','dx','cut','scale'})[s(4)]elseif e=='dx'then return s(2)==1 and'dx'or'scale'elseif e=='scale'and B.roleId==55 then return s(2)==1 and'dx'or'scale'end
if e=='motor'or e=='wheel'then if a.year<1912 then return'load'end;return s(3)==1 and(e=='motor'and'wheel'or'motor')or e end
if e=='wire'and a.year<1890 then return'pipes'end
if ah.more and ah.more[e]then return ah.more[e](B)end
return e
end
end,
[44]=function(ak,ah,T,_,b,y,a,s,t,L,u,F)
return function(aF,eY)local c,f,B=ah.cur,a.person,_.current
c.stars,c.text=aF,eY
a.Odds.xp(2+aF*3)if c.gig then c.gain=a.Gigs.done(c,aF);return end
local bd=a.Runs and a.Runs.cur
if bd and bd.at and bd.todo then bd.todo,bd.stars=nil,aF end
if#ah.log<4 and(aF==3 and s(2)==1 or aF==0 and s(3)==1)then ah.log[#ah.log+1]={k=c.k,s=aF,d=u()+15+s(40)}end
local h=''ah.n=ah.n+1;if aF==3 then ah.three=ah.three+1 end
if B then
local ar=aF>0 and t(1,F(B.weeklyPay*({0.04,0.09,0.16})[aF]))or 0
if ar>0 then f.cash=f.cash+ar;h=b('˝ ')..a.dollars(ar)..'. 'end
local ax=({1,1,2,4})[aF+1];T.gainCraft(f,B.craftId or 3,ax);h=h..T.craftName(B.craftId or 3)..' +'..ax..'. 'if aF==0 then f.stress=L(100,(f.stress or 0)+8);h=h..b('¯ +8. ')end
if aF==3 then
f.mood=L(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(B.cid,2)end
h=h..b('˙Pd‹Vi«G')if ah.three%5==0 then f.hasRec=true;h=h..b('¯J&RpJPj ^UÍ˘ˆG')end
end
end
c.gain=h
a.log(b('–†'),y(ak[c.k].name)..': '..({b(' '),b('¡'),b(''),b('ˇ')})[aF+1]..'.')end
end,
[45]=function(bR,bS,aT,s,K,cb)
return function(c,bb)c.w,c.h=bb==1 and 4 or 5,bb==3 and 5 or 4
local x,M=c.w,c.h
local ac
for Y=1,60 do
local aq,bk,ag=1,{[1]=true},{1}
while aq~=x*M do
local E={}for r=1,4 do local m,d=(aq-1)%x+bR[r],K((aq-1)/x)+bS[r];if m>=0 and m<x and d>=0 and d<M and not bk[1+m+d*x]then E[#E+1]=1+m+d*x end end
if#E==0 then break end
aq=E[s(#E)];bk[aq]=true;ag[#ag+1]=aq
end
if aq==x*M and(not ac or aT(#ag-(x+M+1))<aT(#ac-(x+M+1)))then ac=ag end
end
ac=ac or(function()local i={};for m=1,x do i[m]=m end;for d=2,M do i[#i+1]=d*x end;return i end)()local n={}for D=1,x*M do n[D]=({5,3,3,7,5})[s(5)]end
local function b1(j,H)local C=H-j;return C==1 and 2 or C==-1 and 4 or C==x and 3 or 1 end
for e,D in ipairs(ac)do
local j=e==1 and 4 or b1(D,ac[e-1]);local H=e==#ac and 2 or b1(D,ac[e+1])
n[D]=(1<<(j-1))|(1<<(H-1))end
local az=0
for D=1,x*M do local p=s(4)-1;local eZ=n[D];n[D]=cb(eZ,p)end
for Y,D in ipairs(ac)do for p=0,3 do local j=n[D];local e=Y;local eC=e==1 and 4 or b1(D,ac[e-1]);local eD=e==#ac and 2 or b1(D,ac[e+1]);if cb(j,p)==(1<<(eC-1))|(1<<(eD-1))then az=az+p;break end end end
c.m,c.need,c.n=n,az,0
end
end,
[46]=function(ak,b,a,aG,au,K,L,cb)
return function(c,d)local df=ak.pipes.lit(c)local h=K(L(420/c.w,440/c.h));local cU=K(240-h*c.w/2)a.text(16,d,b('¿VeVf')..c.n..b('„ËDLﬁÊM[P ')..c.need,448,18);d=d+32
a.ink(cU-16,d+h/2-5,16,11);a.ink(cU+h*c.w,d+h*(c.h-0.5)-5,16,11)for D=1,c.w*c.h do
local m,cf=cU+(D-1)%c.w*h,d+K((D-1)/c.w)*h
a.box(m,cf,h,h)local bt,bu,q=m+h/2,cf+h/2,7
for r=1,4 do if c.m[D]&(1<<(r-1))~=0 then
local cs,a2=r==4 and m or r==2 and bt or bt-q,r==1 and cf or r==3 and bu or bu-q
local cr,cq=r%2==0 and h/2 or q*2,r%2==1 and h/2 or q*2
a.ink(cs,a2,cr,cq);if not df[D]then if r%2==0 then a.cut(cs,a2+3,cr,cq-6)else a.cut(cs+3,a2,cr-6,cq)end end
end end
if df[D]then a.ink(bt-10,bu-10,20,20)else a.ink(bt-10,bu-10,20,20);a.cut(bt-7,bu-7,14,14)end
a.hit(m,cf,h,h,aG(function()c.m[D]=cb(c.m[D],1);c.n=c.n+1
local Y,X=ak.pipes.lit(c)if X then au(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b('¿! –ì-w@^CÔAAÓÚdEDUÛ'))end
end),'piece')end
end
end,
[47]=function(_,b,dX,y,d5,a,aG,s,au,K,t)
return function(c,d)local B=_.current;local q=d5[dX[B and B.craftId or 3]or 3]a.bold(16,d,b('¯ ')..c.size..b(' ,  ')..c.size+c.over,448,22)
a.text(16,d+30,b('¿H~V ·J”f')..c.max-c.n,448,18);d=d+66
local E,x=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-x,300,x*2);a.box(69,d+106-x,298,x*2-2)for e=0,7 do a.line(80+e*36,d+105-x,72+e*36,d+105+x)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-K(x)+E,386,d+85-K(x)+E,440,d+85-K(x)+E,440,d+105-K(x)+E,368,d+105-K(x)+E})a.text(372,d+52,b(''),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cN=({3,2,1})[c.a]local a7={{9,3+cN},{4,cN-1>0 and cN-1 or 1},{1,0}}for e=1,3 do
local m=8+(e-1)*156
a.btn(m,d,152,92,'',aG(function()local j,H=a7[e][1],a7[e][2];local c6=t(1,j-H+s(H*2+1)-1)c.over=c.over-c6;c.n=c.n+1;c.msg=b('˜ ')..c6..b(' ')
if c.over<0 then
if c.over==-1 then au(1,b('¯BZŸN“uG˝NJIŸFﬂ Ÿ˘^.'))else au(0,b('ÏKHŸG˝NJIKÃZA∆DU T*zL.'))end
elseif c.over==0 then au(3,b('–†LP OLG–úDL*ZÊZËLÀF AAKJ ≈À D◊À.'))elseif c.n>=c.max then au(c.over<=2 and 2 or c.over<=6 and 1 or 0,b('–òD≈UWSG˙DJ”IŸ&ËZŸNHf')..c.over..'.')end
end))a.text(m+4,d+12,y(q[e]),144,16,true);a.bold(m+4,d+50,a7[e][2]==0 and'1'or t(1,a7[e][1]-a7[e][2])..'-'..a7[e][1]+a7[e][2],144,22,true)end
a.btn(8,d+106,464,58,b('˜»T √'),aG(function()au(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b('˜JG–õ&ËZŸNHf')..c.over..'.')end))
end
end,
[48]=function(_,b,dT,cl,y,a,aG,au,K)
return function(c,d)local B=_.current;local A=not c.gig and B and B.craftId==23 and cl or dT
if not c.go then
d=a.wrap(A==cl and b('¿¡ÌKJdG˜CÀA:')or b('˙—Ñ˘◊PJZÎ~^@&:'),d,444,26)+12
for e,D in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..y(A[D]),380,26)end
a.btn(8,600,464,70,b('–ó<|>'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aG(function()c.go=1 end));return
end
a.text(16,d,b('–ßwEKR^H ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,y(A[c.put[e]]),68,14,true)end end
d=d+60
for D=1,9 do a.btn(8+(D-1)%3*156,d+K((D-1)/3)*92,152,84,y(A[D]),aG(function()c.put[#c.put+1]=D
if#c.put==#c.s then
local X=0;for e=1,#c.s do if c.s[e]==c.put[e]then X=X+1 end end
local ba=#c.s-X
au(ba==0 and 3 or ba<=2 and 1 or 0,ba==0 and b('˜VEWVG˛-wBN DY^ s‡J XﬁVÁD.')or A==cl and b('˜ BÓJdIOC=^D G–óJ ZFw—çwpÀDÿ.')or b('–úiÀ*oÃApSG˙W—äSqK‰Z y—äU.'))
end
end))end
end
end,
[49]=function(s,dB)
return function(c,bb)for Y=1,400 do
c.s={}for e=1,4 do local q=s(bb==1 and 2 or 3);local j=s(4);local H=j%4+1;if q==2 and s(2)==1 then j=e end;c.s[e]={q,j,H}end
c.n=s(2)==1 and 1 or bb==1 and 3 or s(3)local a5,dC=0,0
for k=1,4 do if dB(c,k)==c.n then a5=a5+1;dC=k end end
if a5==1 then c.who=dC;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for k=1,4 do if dB(c,k)==2 then c.who=k end end end
c.lives=2;c.loot=s(4)end
end,
[50]=function(b,dR,y,a,cn,aG,au)
return function(c,d)d=a.wrap(b('¿HJ*+Nf')..y(dR[c.loot])..b('G¿OWÓJf')..c.n..b('  4.'),d,444,26,3)+14
for e=1,4 do
local h=c.s[e]a.card(8,d,464,92,aG(function()if e==c.who then au(c.lives==2 and 3 or 2,b('ı¡W”GıoVQPÔq‰ZFCƒÕAOÛ'))
else c.lives=c.lives-1;if c.lives==0 then au(0,b('¯oVŒhyS[RœÍFBoVQ*o¡Pj ˘N.'))else a.err=b('¯C~M[G˙DJ[ ~o XN.')end end
end))a.bold(20,d+12,y(cn[e]),430,20)local j,H=y(cn[h[2]]),y(cn[h[3]])a.text(20,d+48,h[1]==1 and b('˚ıoVQf')..a.lower(j)..b('¬ª')or h[1]==2 and(h[2]==e and b('˚–≠w…¸')or b('˚–¢ﬂ…oVQf')..a.lower(j)..b('¬ª'))or b('˚–ò ')..a.lower(j)..b(',  ')..a.lower(H)..b('¬ª'),440,19)
d=d+100
end
a.text(16,d+4,b('¯MC∆⁄FwoVQ.'),448,18,true)end
end,
[51]=function(bR,bS,a,s,K)
return function(c,bb)local x,M=5,bb==1 and 4 or 5
local ac
for e=1,80 do
if e%10==0 then a.pause(3)end
local aq=s(x*M);local bk,ag={[aq]=true},{aq}
while true do
local E,cx={},9
for r=1,4 do
local m,d=(aq-1)%x+bR[r],K((aq-1)/x)+bS[r];local B=1+m+d*x
if m>=0 and m<x and d>=0 and d<M and not bk[B]then
local p=0;for C=1,4 do local j,H=m+bR[C],d+bS[C];if j>=0 and j<x and H>=0 and H<M and not bk[1+j+H*x]then p=p+1 end end
if p<cx then cx,E=p,{B}elseif p==cx then E[#E+1]=B end
end
end
if#E==0 then break end
aq=E[s(#E)];bk[aq]=true;ag[#ag+1]=aq
end
if#ag>=x*M-5 and#ag<=x*M-1 and(not ac or#ag<#ac)then ac=ag elseif not ac and#ag==x*M then c.full=ag end
end
ac=ac or c.full or{1,2,3,4,5,10,9,8,7,6};c.full=nil
c.w,c.h,c.p,c.all,c.back=x,M,{ac[1]},#ac,0
c.free={};for D=1,x*M do c.free[D]=0 end;for Y,D in ipairs(ac)do c.free[D]=1 end
c.best=ac
end
end,
[52]=function(b,a,aT,au,K)
return function(c,D,eS,em)local cC=c.p[#c.p]if#c.p>1 and(D==c.p[#c.p-1]or D==cC)then c.p[#c.p]=nil;c.back=c.back+1;return end
if eS[D]then return end
local eg,eh=aT((D-1)%c.w-(cC-1)%c.w),aT(K((D-1)/c.w)-K((cC-1)/c.w))
if eg+eh~=1 then a.err=b('–¢ÁE∆”+ˆˆ›NÀ.');return end
c.p[#c.p+1]=D
if#c.p==c.all then au(c.back<=1 and 3 or c.back<=8 and 2 or 1,em and b('¿YCM H]FT*z¡◊]G–ìOAzA‰Ò÷A~yZ.')or b('˛ J y¡FAA~]WyA .'))end
end
end,
[53]=function(ak,ah,_,b,as,y,a,l,aG,ea,au)
return function()local c=ah.cur
if not c then a.screen=l.S(a.hero)and'place'or'map';return end
local k=ak[c.k]a.header(y(k.name),c.gig and a.Gigs.title(c)or _.current and _.current.posTitle or nil)if c.stars then
a.Pen.seal(c.stars,c.quit and b('€ XDZ')or nil)local d=a.wrap(c.text,330,444,28,5)+12
a.wrap(c.gain,d,444,24,4)a.btn(8,560,464,70,b('˝'),function()local dd=c.gig;ah.cur=nil;if dd then a.Gigs.leave(dd)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif ah.back=='week'then ah.back=nil;as.close()else a.screen='jobs'end end)
return
end
if not c.seenHow then
a.Rules.page(c.k,78)a.btn(8,548,464,70,c.was and b('¿')or b('¯'),aG(function()c.seenHow,c.was=1,1 end))if c.gig and not c.gig.dark and not c.gig.hard and not c.was then a.btn(8,624,464,54,b('˜S»TPF’ Â'),aG(function()au(1,b('˜SÚ’ÕÃTFﬂSJG˜oBKÒÍN.'))end))end
return
end
if c.book then return ea(c)end
k.draw(c,72)if ah.cur==c and not c.stars then a.Rules.mark(c.k,(k.at or{438,64})[1],(k.at or{438,64})[2],aG(function()c.seenHow=nil end))end
end
end,
[54]=function(aN,T,b,as,aP,y,I,a,l,s,b2,cH)
return function(ae,z)local h,q=y(ae),l.Cities()[z.cid]if h:find('{o}',1,true)then
local E
for Y,i in ipairs(aP.townPeople(z.cid))do if i.name~=z.name and(not E or s(2)==1)then E=i end end
I.other=E and E.name
h=h:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(j,H)return'{o} '..(E and E.fem and H or j)end):gsub('{o}',(E and b2(E.name)or b('˜')))
end
if h:find('{w}',1,true)then local E=cH(q);h=h:gsub('{w}',E and l.title(E)or b('˝'))end
h=h:gsub('{h}',b2(a.person.name)):gsub('{m}',(aN.mayor(q):gsub('%%',''))):gsub('{r}',T.craftName(z.craftId)):gsub('{p}',q.items and q.items[1]and l.product(q,1)or'')
return as.say({h,h},{f=z.fem,c=z.cid})end
end,
[55]=function(ci,I,cp,s)
return function(eG,z,eX)local m,a3,co=cp(z),{},{}for Y,i in ipairs(eG)do
local ae=type(i[1])=='table'and i[1]or i
local c=ae~=i and i[2]if not(c and not ci[c](m))and not(ae~=i and i[3]and i[3]~=eX)then
local x=ae[1]or ae[2]local M=#x*131+(x:byte(8)or 0)*7+(x:byte(-9)or 0)+(x:byte(14)or 0)local b8=false
for Y,h in ipairs(I.seen)do if h==M then b8=true;break end end
co[#co+1]={ae,M}if not b8 then a3[#a3+1]={ae,M};if c or(ae~=i and i[3])then a3[#a3+1]=a3[#a3]end end
end
end
local U=#a3>0 and a3 or co
if#U==0 then return''end
local k=U[s(#U)]I.seen[#I.seen+1]=k[2]if#I.seen>60 then table.remove(I.seen,1)end
return I.fill(k[1],z)end
end,
[56]=function(aN,ci,ao,b,I,a,l,cp,cH,u,aA,F)
return function(z)local f,m,q=a.person,cp(z),l.Cities()[z.cid]
local U={}local function aB(bI,by)U[#U+1]={bI,by}end
if(f.illness or 0)>0 then aB('¬´–í—ã –±–æ–ª—å–Ω—ã. –°–Ω–∞—á–∞–ª–∞ –≤—Ä–∞—á –∏–ª–∏ –ª–µ–∫–∞—Ä—Å—Ç–≤–æ, –ø–æ—Ç–æ–º –≥–µ—Ä–æ–π—Å—Ç–≤–æ. –í –æ–±—Ä–∞—Ç–Ω–æ–º –ø–æ—Ä—è–¥–∫–µ –±—ã–≤–∞–µ—Ç –æ–¥–∏–Ω —Ä–∞–∑¬ª.','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aB('¬´–ù–µ—Ä–≤—ã —É –≤–∞—Å –Ω–∞—Ç—è–Ω—É—Ç—ã. –ë–∞–Ω—è, –ø—Ä–æ–≥—É–ª–∫–∞, —á–∞–π —Å —Ç—Ä–∞–≤–∞–º–∏. –ò –Ω–∏ –æ–¥–Ω–æ–≥–æ –ø–æ–¥–≤–∏–≥–∞ –¥–æ —Å—É–±–±–æ—Ç—ã¬ª.','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aB('¬´–õ–æ–∂–∏—Ç–µ—Å—å —Å–ø–∞—Ç—å –≤ –¥–µ—Å—è—Ç—å. –û—Ç–∫—Ä—ã—Ç–∏–µ –ø—Ä–æ—Å—Ç–æ–µ, –∞ –Ω–∏–∫—Ç–æ –Ω–µ –ø–æ–ª—å–∑—É–µ—Ç—Å—è¬ª.','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not m.job then aB('¬´–ó–∞–≥–ª—è–Ω–∏—Ç–µ –≤ "–î–µ–ª–∞", –ø–æ—Ç–æ–º "–†–∞–±–æ—Ç–∞", –∏ –Ω–µ –≥–æ—Ä–¥–∏—Ç–µ—Å—å –ø–µ—Ä–≤—ã–º –º–µ—Å—Ç–æ–º: —Å –Ω–µ–≥–æ —É—Ö–æ–¥—è—Ç, –∞ –Ω–µ –Ω–∞—á–∏–Ω–∞—é—Ç —Å –Ω–µ–≥–æ –∂–∏–∑–Ω—å¬ª.','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if m.m>=9 and a.Items and not a.Items.hasItem(17)and m.heat<12 then aB('¬´–ö—É–ø–∏—Ç–µ —Ç—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ –¥–æ –º–æ—Ä–æ–∑–æ–≤. –í —è–Ω–≤–∞—Ä–µ –æ–Ω–æ —Å—Ç–æ–∏—Ç —Å—Ç–æ–ª—å–∫–æ –∂–µ, –Ω–æ –≤—ã —É–∂–µ –∫–∞—à–ª—è–µ—Ç–µ¬ª.','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aB('¬´–°–Ω–∏–º–∏—Ç–µ —É–≥–æ–ª. –ü–æ–¥ –∑–≤—ë–∑–¥–∞–º–∏ –∫—Ä–∞—Å–∏–≤–æ, –Ω–æ –∑–≤—ë–∑–¥—ã –Ω–µ –∑–∞–ø–∏—Ä–∞—é—Ç –¥–≤–µ—Ä—å¬ª.','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not ci.boss(m)then aB('¬´–î–µ–Ω—å–≥–∏ –≤ –∫–∞—Ä–º–∞–Ω–µ —Ö—É–¥–µ—é—Ç. –ü–æ–ª–æ–∂–∏—Ç–µ –≤ –¥–µ–ª–æ: –ª–∞—Ä—ë–∫ –Ω–µ–±–æ–ª—å—à–æ–π, –∑–∞—Ç–æ —Å–≤–æ–π¬ª.','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if m.job and(f.tenure or 0)>=0 and not f.hasRec then aB('¬´–ü—Ä–æ—Å–∏—Ç–µ –ø–æ–≤—ã—à–µ–Ω–∏–µ –ø–æ—Å–ª–µ —Ç—Ä—ë—Ö –º–µ—Å—è—Ü–µ–≤ –∏ —Å —Ä–µ–∫–æ–º–µ–Ω–¥–∞—Ü–∏–µ–π. –ë–µ–∑ –Ω–µ—ë –≤–∞—Å —Å–ª—É—à–∞—é—Ç –≤–ø–æ–ª—É—Ö–∞¬ª.','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local k=a.Goods.tip(z.cid);if k then aB(k,k)end end
local x=cH(q)if x then
local ar=F((aN.meanWeeklyWage(x)or 20)*(aN.econState(x).mult or 1))aB('¬´–í –≥–æ—Ä–æ–¥–µ '..x.ru..' –ø–ª–∞—Ç—è—Ç –æ–∫–æ–ª–æ $'..ar..' –≤ –Ω–µ–¥–µ–ª—é. '..(x.now>0 and'–î–µ–ª–∞—é—Ç —Ç–∞–º: '..a.lower(l.product(x,1))..'¬ª.'or'–ó–∞–≤–æ–¥–æ–≤ –Ω–µ—Ç, –∑–∞—Ç–æ —Ç–∏—Ö–æ¬ª.'),'"In '..x.en..' they pay about $'..ar..' a week."')
if aA(z.slot,u(),2)==1 then ao.record(x.id,'jobs',b(' $')..ar..b('PR+Sˆ'),z.name,false)end
end
local i=U[(u()+z.slot+#I.seen)%#U+1]I.seen[#I.seen+1]=-u()if#I.seen>60 then table.remove(I.seen,1)end
return b(i[1],i[2])end
end,
[57]=function(bQ,dM,ao,b,dN,dO,dP,dW,dZ,d3,aP,I,a,s,bi,b2,aI,a9,t,u,bc,aA,F)
return function(z,aL)
local f=a.person
if f.energy<4 then a.err=b('€WŸ^ﬁDÚ OVe.');return false end
if not a.Week.spend(30)then return false end
f.energy=t(0,f.energy-3)local bN,aJ=z.tr,I.moodOf(z)local af=dP[aL][bN]
local e=aI(z)if I.last[e]==aL and af>0 then af=af-1 end
I.last[e]=aL
if aL=='complain'and aJ==4 then af=3 elseif aJ==4 and af>1 then af=af-1 elseif aJ==1 and af==1 then af=2 end
local a1=({[0]=-2,4,7,10})[af]I.said=nil
if aL=='joke'then
local X=s(100)<=30+(f.stats[5]or 5)*4+af*9+(a.Goods and a.Goods.bonus('joke')or 0)I.said=bc(dM,z)I.line=bc(X and dN or dZ,z)a1=X and 6+af*2 or(aJ==4 or af==1)and-2 or 1
bi(f,X and 7 or-2,X and-6 or 2)elseif aL=='life'then
local p=I.known[e]or 0
if p<5 and z.trust>=d3[p+1]and(af>0 or z.trust>=25)then
local dw=dO[p+1]I.known[e]=p+1
I.line=I.fill(dw[(aA(z.cid*7+z.slot,40+p,#dw))],z)a1=9
elseif p>=5 then I.line=b('€ﬁC=NC—ç IKA=DG˜»¡ Oﬂz«].');a1=4
else I.line=bc(bQ.life,z);a1=p==0 and 1 or 2 end
bi(f,3,-3)elseif aL=='advice'then I.line=I.advice(z);bi(f,2,-2)elseif af==0 then I.line=bc(bQ[aL],z);bi(f,-1,1)else
local dl=aL=='gossip'and a.Events and a.Events.news
if dl and s(4)==1 then I.line=b('˚˜? ')..dl..b('¬ª.')else I.line=bc(dW[aL],z,bN)end
if aL=='complain'then bi(f,2,-9)else bi(f,4,-3)end
end
if a1<0 then a9(z,-a1)else
local Y,bz=aP.bond(z,F(a1*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bz then a.err=b('˜œ~PﬁCŸZp:@JC‰DEz«ŒhOVi.')end
end
if aL=='gossip'and af>0 and I.other and s(8)==1 then
for Y,c in ipairs(ao.contacts)do if c.name==I.other and c.cid==z.cid then c.trust=t(0,(c.trust or 14)-3);I.said=b('–†Vi@¡@E⁄FE^‹ViZf')..b2(c.name)..b(' -3›@VLˆ.')end end
end
I.other=nil
if s(5)<=2 and I.askDay[e]~=u()then I.askDay[e]=u();I.question(z)end
return a1
end
end,
[58]=function(cg,J,ao,b,as,I,a,N)
return function(z,e)local i=cg[I.ask or 0];local j=i and i[2][e]
if not j then return false end
local f,aj=a.person,j[4]if aj and(aj.cash or 0)<0 and f.cash<-aj.cash then a.err=b('¯CQN@Uœ.');return false end
return J.tx(function()local p,bN=j[2],tostring(z.tr)if j[5]and j[5]:find(bN,1,true)then p=p+3 end
if j[6]and j[6]:find(bN,1,true)then p=p-4 end
local c=ao.addContact(z.name,z.role,z.cid,0)c.trust=N((c.trust or 14)+p,0,100)local eU=aj and as.fx(f,aj,{n=z.name,f=z.fem,c=z.cid})or''I.said=nil
I.line=I.fill(j[3],z)..' '..b('˝ ')..(p>0 and'+'or'')..p..'. '..eU
I.ask=nil
return true
end)end
end,
[59]=function(T,b,aP,I,a,t,u)
return function(z)local f=a.person
if f.energy<10 then a.err=b('¯ﬂXÕ 10Õ~HD.');return end
if f.learnDay==a.elapsed then a.err=b('¯Bœ~ﬁHV QM.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=t(0,f.energy-7)local b6=T.gainCraft(f,z.craftId,z.trust>=55 and 3 or 2)local B=a.Jobs and a.Jobs.current
if B and B.craftId==z.craftId then B.weeklyPay=a.Jobs.effectivePay(f,B.basePay,z.craftId)end
aP.bond(z,5)I.said=nil
I.line=T.craftName(z.craftId)..': '..(b6 or T.craftLevel(f,z.craftId))..'/100. '..({b('˚–†TAsK=F…YV¸.'),b('˚–ïˇ¡ OG–ò ˇ¡GıX“LIKA…D]¸.'),b('˚˛w“ﬁZ? –êF—çwPL¸.'),b('˚–òKZ? –•eG–≠w=rFuBK’=¸.')})[u()%4+1]
end
end,
[60]=function(ao,b,aP,I,a,l,N,u)
return function(z)local f=a.person
if f.cash<4 then a.err=b('¯ $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=N((f.satiety or 50)+32,0,100);f.mood=N((f.mood or 60)+7,0,100)local Y,bz=aP.bond(z,13)
local du=a.Items and a.Items.weeklyRoomRent(l.Cities()[z.cid])if du then ao.record(z.cid,'rent','$'..du..b('/'),z.name,false)end
I.said=nil
I.line=not bz and b('–ïˇ¡ ~o y+G¿z«]Fﬂ≈BBUI…ƒODN@ .')
or({b('˜ SAYFE^KCKZ.'),b('¿”SABy+^qyZFT ¡‹e.'),b('˛XN ÓJpIO]EOLG–ëÁˆﬁDZAj.'),b('˚€*QM? –¢⁄BAH¸.')})[u()%3+1]
end
end,
[61]=function(J,ao,b,I,a,N,K,aI,L,u,F)
return function(z,V)local ak,f=a.Goods,a.person
local e=aI(z)if u()-(I.gift[e]or-99)<7 then a.err=b('˙orÍHPR+SˆF=C—çwCKÀ.');return false end
local af,cK=ak.liking(V,z.tr)
return J.tx(function()if not ak.take(V)then return false end
I.gift[e]=u()local p=af==0 and-2 or L(18,F((5+cK^0.5*2)*(af==2 and 1.4 or 0.8)))local c=ao.addContact(z.name,z.role,z.cid,0)c.trust=N((c.trust or 14)+p,0,100)I.list,I.said=nil,nil
I.line=I.fill(af==2 and{'˚–≠w? ˙ÀBƒ {J|J}!¸ ¿~H D«Î]C√EAKÿO ˆ›‹·.'}or af==1 and{'˚˜dF…DZ¸G¿E‡jP]fDZFﬂÊﬂEA≈Û'}
or{'˚–ê..Gd¸G¿~HﬁOˆP T—ÑFCC‘“CÛ'},z)..' '..b('˝ ')..(p>0 and'+'or'')..p..'.'if a.Family and a.Family.p and a.Family.p.n==z.name and p>0 then a.Family.p.love=N(a.Family.p.love+K(p/2),0,100)end
return true
end)end
end,
[62]=function(cg,b,dU,aP,y,d6,I,a,N,K,er,aI,bD,ey,t,L)
return function()local z,f=aP.selectedNpc,a.person
if not z or not f then a.screen='place';return end
z.trust=aP.findTrust(z.cid,z.name);z.tr=z.tr or 1
local aJ=I.moodOf(z)a.header(z.name,z.age..b(' . ¬∑ ')..z.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,z,aJ==1 and 1 or aJ==4 and 2 or nil)a.bold(134,72,aP.friendTier(z.trust),220,20);a.text(360,75,z.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,K(328*N(z.trust,0,100)/100),8)a.text(134,120,z.trait,332,18);a.text(134,145,b('˜ ')..y(dU[aJ]),332,17)
a.text(134,170,z.place..b('„ﬁÚE&f')..(I.known[aI(z)]or 0)..'/5',332,16)local d=210
if I.said then d=a.wrap(I.said,d,448,22,3)+4 end
if I.line then d=a.wrap(I.line,d,448,25,I.said and 4 or 6)+4 end
if I.ask then
d=a.wrap(I.askText,t(d+4,300),448,26,5)+10
for e,j in ipairs(cg[I.ask][2])do a.btn(8,d,464,58,y(j[1]),function()I.answer(z,e)end);d=d+64 end
a.bottom(function()I.ask=nil end);return
end
if I.list then
local U=a.Goods.gifts()
a.bold(16,366,b('–ßwKÍM?'),448,20)if#U==0 then a.wrap(b('˝÷œG˛u—ÑNF˘NF&AA’SA‰ÍˆPË=F T^‹eCÿ.'),396,448,25)end
for e=1,L(8,#U)do local r=a.Items.def(U[e]);a.btn(8+(e-1)%2*236,396+K((e-1)/2)*58,228,52,b(r[2],r[3]),function()I.give(z,U[e])end)end
a.bottom(function()I.list=nil end);return
end
d=366
a.text(16,d-2,b('–†ViFKd:'),448,16)
for e,i in ipairs(d6)do a.btn(8+(e-1)%2*236,d+19+K((e-1)/2)*49,228,44,y(i[2]),function()I.say(z,i[1])end)end
d=d+219
local aQ={{b('–£M[ tÃ'),bD},{b('˙+„ $4F1Ù'),ey}}if a.Goods then aQ[#aQ+1]={b('¿...'),function()I.list=true end}end
if z.trust>=55 then aQ[#aQ+1]={b('¿H÷Kˇ'),er}end
local bf=a.Family
if bf and bf.p and bf.p.n==z.name then aQ[#aQ+1]={b('˜'),a.go('family')}elseif bf and bf.canCourt(z)then aQ[#aQ+1]={b('˜Í&C¬∑ 2ÙF$4'),function()bf.court(z)end}end
local x=#aQ>4 and 152 or 228
local cI=#aQ>4 and 3 or 2
for e,j in ipairs(aQ)do a.btn(8+(e-1)%cI*(x+4+(cI==2 and 4 or 0)),d+K((e-1)/cI)*49,x,44,j[1],function()j[2](z)end)end
a.bottom(function()a.open('place',3)end)end
end,
[63]=function(ak,a,l,dg,t,cK,aA,F)
return function(q,r)local k=ak[r[1]]if not k or not q then return cK(q,r)end
local n=1
if k.here then n=q.id and q.id%10==k.here and 0.8 or 1.45
else
n=dg(q,k)and 0.65 or 1+(aA((q.id or 1)*53+r[1],8,31)-16)/100
if q.class==1 and not dg(q,k)then n=n*1.12 end
if k.south then n=n*(l.Z(q.cells[1])==3 and 0.6 or l.Z(q.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then n=n*a.Events.priceMult(q,r[1])end
return t(1,F(r[6]*n))end
end,
[64]=function(J,aH,Z,al,b,bo,a,l)
return function(g,V)local f,r,q=a.person,aH[V],l.Cities()[g]
if not f or not r or not q or q.ghost or not al.hasItem(V)then return false end
local aa=bo.swapActiveTown(g)local ar=Z.payout(q,V)if(aa.cash or 0)<ar then return false,b('ı TC‡AN@Uœ')end
return J.tx(function()if V==1 then f.rations=f.rations-1 elseif V==2 then f.meds=f.meds-1 elseif V==7 then f.tent=false
else Z.take(V)end
f.cash=f.cash+ar;aa.cash=aa.cash-ar;aa.stock[V]=(aa.stock[V]or 0)+1;aa.dirty=true
return true
end)end
end,
[65]=function(J,aH,aN,ak,Z,al,ao,b,as,y,a,l,N,s,L,F)
return function(V)local f,k,r=a.person,ak[V],aH[V]if not k or k.k~='now'or(al.bag[V]or 0)<=0 then return false end
if k.fx.satiety and f.satiety>=96 and not k.fx.mood then a.err=b('ı .');return false end
return J.tx(function()
Z.take(V)local q=''if k.lottery then
local P=s(1000)local cT=P<=2 and 250 or P<=12 and 40 or P<=50 and 10 or P<=143 and 3 or 0
q=cT>0 and as.fx(f,{cash=cT,mood=cT>=10 and 12 or 5},{})..b(' ¯^LWVJ!')or as.fx(f,{mood=-1},{})..' '..({b('–úG–óQEBe.'),b('¯CQZE~]h˘—ÑÂG˛qt.'),b('€JÕZNWOBXPœ.')})[s(3)]
else
q=as.fx(f,k.fx,{})if k.risk and s(100)<=k.risk[1]then q=q..' '..as.fx(f,k.risk[2],{})..' '..y(k.risk[3])end
if k.kids and a.Family then local p=0;for Y,e in ipairs(a.Family.atHome())do e.bond=N(e.bond+k.kids,0,100);p=p+1 end;if p>0 then q=q..b(' ˝NAP·iÛ')end end
if k.guide then
local U,m,d={},l.xy(a.hero)for D,c in ipairs(l.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not ao.visited[D]then local j,H=l.xy(c.cells[1]);U[#U+1]={math.abs(j-m)+math.abs(H-d),D}end end
table.sort(U,function(j,H)return j[1]==H[1]and j[2]<H[2]or j[1]<H[1]end)
for e=1,L(2,#U)do
local c=l.Cities()[U[e][2]]ao.record(U[e][2],'jobs',b(' $')..F((aN.meanWeeklyWage(c)or 20)*(aN.econState(c).mult or 1))..b('PR+Sˆ'),b('‘~MS'),false)ao.record(U[e][2],'rent','$'..al.weeklyRoomRent(c)..b('/'),b('‘~MS'),false)
q=q..(e==1 and b(' Ïp]f')or', ')..l.title(c)end
if#U>0 then q=q..'.'end
end
end
Z.line=b(r[2],r[3])..'. '..q
a.err=Z.line
return true
end)end
end,
[66]=function(aH,cW,cZ,ak,Z,a,l,t,ez,aA,F)
return function(g)local U,q,b7={},l.Cities()[g],ez()if not q or q.ghost then return U end
for e=1,q.class+1 do
local V=cZ-1+aA(g*41+e*17,b7+3,cW)for Y=1,cW do local k,r=ak[V],aH[V];if k.k=='keep'and k.n>=30 and not k.here and r[6]>=5 and a.year>=r[7]and not(r[10]and a.year>r[10]+25)then break end;V=V>=#aH and cZ or V+1 end
local aI=g..':'..b7..':'..V
if not Z.sold[aI]then Z.sold[aI]=nil;local cv;for Y,E in ipairs(U)do cv=cv or E.id==V end;if not cv then U[#U+1]={id=V,key=aI,pr=t(1,F(aH[V][6]*(0.3+aA(V+g,b7,20)/100))),dud=aA(V*3+g,b7+1,100)<=22}end end
end
return U
end
end,
[67]=function(J,aH,ak,Z,T,al,b,bo,a,K,t)
return function(g,ab)local f,r,k=a.person,aH[ab.id],ak[ab.id]if f.cash<ab.pr then return false,b('¯CQN@Uœ')end
if(al.bag[ab.id]or 0)>0 then return false,b('–¢TPˇIPdﬁC√.')end
if not k.home and not al.canWear(ab.id)and(T.curWeight(f)+r[4]>T.maxWeight(f)or T.curVolume(f)+r[5]>T.maxVolume(f))then return false,b('¯CKˇN[PÕ.')end
return J.tx(function()f.cash=f.cash-ab.pr;Z.sold[ab.key]=1
if k.home then local aa=bo.swapActiveTown(g);aa.locker[ab.id]=(aa.locker[ab.id]or 0)+(ab.dud and 0 or 1);aa.dirty=true
elseif not ab.dud then al.bag[ab.id]=1;Z.w[ab.id]=t(4,K(k.n/2))end
a.err=ab.dud and b('˝^BˇIOJZdI∆DFz¡ÎŸ&G¿HÍ˘BC…=.')or k.home and b('˛UEAXOUE∆OUC(˚–ñZ¡¸).')or b('¿V’fˇ¡rM.')
return true
end)end
end,
[68]=function(aH,dI,ak,Z,T,al,b,bo,y,a,l,K)
return function()local g,q,f=l.S(a.hero),l.city(a.hero),a.person
if not g or not q then a.screen='place';return end
local aa=Z.restock(bo.swapActiveTown(g))a.header(b('–ú'),b('–ë ')..T.curWeight(f)..'/'..T.maxWeight(f)..b(' , ')..T.curVolume(f)..'/'..T.maxVolume(f)..b('  ¬∑  $')..(aa.cash or 0))
local a2={{},{},{},{},{},{},{},{}}for Y,r in ipairs(aH)do
if a.year>=r[7]and((aa.stock[r[1]]or 0)>0 or al.hasItem(r[1]))then local U=a2[Z.dep(r[1])];U[#U+1]=r end
end
local eM=Z.used(g)a2[8]=eM
Z.d=Z.d or 1
for e=1,8 do
local m,d=8+(e-1)%4*117,68+K((e-1)/4)*45
a.btn(m,d,113,41,y(dI[e])..' '..#a2[e],function()Z.d=e;a.page=1 end)if e==Z.d then a.ink(m+5,d+35,103,4)end
end
local av=a2[Z.d]if#av==0 then
a.wrap(q.ghost and b('¿YADfVWˆB…V«.')or b('ı —ç^Ë[˘CÃIDG¯V*zÿ*LÿEp‡FB@≈^‹eCKA≈Û'),190,444,26)
end
local j,H=a.pager(634,#av,5)for e=j,H do
local d=162+(e-j)*93
a.card(8,d,464,88)if Z.d==8 then
local ab=av[e];local r=aH[ab.id]a.bold(16,d+5,b(r[2],r[3]),300,19);a.text(318,d+7,b(' $')..al.localPrice(q,r),146,16,true)a.text(16,d+28,al.note(ab.id),446,16)
a.text(16,d+58,b('KL◊=F’‹O'),320,16)a.btn(344,d+46,126,40,b('˛ $')..ab.pr,function()local X,n=Z.buyUsed(g,ab);if not X then a.err=n end end)else
local r=av[e];local V=r[1]local cJ,b9,b3,k=al.localPrice(q,r),aa.stock[V]or 0,al.hasItem(V),ak[V]
local eT=k and(cJ<=r[6]*0.8 and b(' ¬∑ ¡')or cJ>=r[6]*1.25 and b('„@e'))or''a.bold(16,d+5,b(r[2],r[3]),270,19)a.text(288,d+7,r[4]..b('  ¬∑ ')..r[5]..b(' ')..eT,178,16,true)a.text(16,d+28,al.note(V),446,16)
local a8=b3 and k and k.n and Z.w[V]a.text(16,d+58,(b9>0 and b9..b(' .')or'')..(a8 and b(' . ')..a8 or b3 and(al.worn(V)and b(' ')or b(' '))or''),120,16)local dm=k and k.k=='now'if b3 and dm then a.btn(138,d+46,100,40,b('¿'),function()Z.use(V)end)
elseif b9>0 and not r[9]and not dm then
a.btn(138,d+46,100,40,b('¯ '),function()local X,aR=al.buy(g,V,true);a.err=X and b('˛UEAXOUE∆OUC(˚–ñZ¡¸).')or aR
end)end
if b3 and not r[9]then a.btn(241,d+46,114,40,b('¿H»$')..Z.payout(q,V),function()local X,aR=al.sell(g,V);a.err=not X and(aR or b('¯ .'))or nil end)end
if b9>0 then a.btn(358,d+46,112,40,b('˛ $')..cJ,function()local X,aR=al.buy(g,V,false);if not X then a.err=aR end end)end
end
end
a.bottom(a.go('place'))end
end,
[69]=function(J,o,a_,T,b,a,bp,bZ,s,cG,u,bJ,bL)
return function()if o.reh==u()then a.err=b('¯Bœ~ QM:W”+ACDQ.');return false end
if bL(14)then return false end
if not bp.spend(120)then return false end
return J.tx(function()local f=a.person
o.reh=u();f.energy=f.energy-14
T.gainCraft(f,a_,bJ()<50 and 2 or 1)o.tie=bZ(o.tie+5+s(4));cG(1)for Y,n in ipairs(o.m)do if s(3)==1 then n.s=bZ(n.s+1)end end
a.err=#o.m==0 and b('€ ÚBdG˛Ì·JdIEu˘.')or b('˜O]DI')..o.tie..'.'return true
end)end
end,
[70]=function(J,o,a_,T,b,y,c0,c1,a,bp,N,s,u,F,bJ,bL)
return function(e)if bL(18)then return false end
if o.wr and u()-o.wr<6 then a.err=b('˜VB…‘G¯V*Ã*z¡ÙL’@f').. 6-(u()-o.wr)..'.';return false end
if not bp.spend(180)then return false end
return J.tx(function()local f=a.person
f.energy=f.energy-18;o.wr=u()local q=y(c0[s(#c0)])..' '..y(c1[s(#c1)])local eO=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local i=N(F(1+bJ()/16+(f.stats[4]+f.stats[6])/6+eO+s(4)-3),1,10)
if#o.songs>=8 then local x=1;for D,h in ipairs(o.songs)do if h.q<o.songs[x].q then x=D end end;table.remove(o.songs,x)end
o.songs[#o.songs+1]={t=q,k=e,q=i,h=0}T.gainCraft(f,a_,1)a.err='¬´'..q..'¬ª: '..(i>=9 and b('CjYJFBK^r‰ZAˇ¡ O.')or i>=6 and b('e*Ã.')or i>=4 and b('NIÊ].')or b('¡r¡“ÁEj.'))
a.log(b('–ú'),b('¯  ')..'¬´'..q..'¬ª.')return true
end)end
end,
[71]=function(o,bT,y,a,aA)
return function(g)local aw,bF={},a.year*12+a.current()for e=1,3 do
local h=g*71+e*13
local O=aA(h,bF,2)==1
local p=y((O and{{'˙'},{'¯'},{'–†'},{'ı'}}or{{'–ì'},{'–ê'},{'–ú'},{'–ë'}})[aA(h,bF+3,4)])..' '..y(({{'–®'},{'–ì'},{'–õ'},{'ı'},{'–ë'},{'˜'}})[aA(h,bF+4,6)])
local bB;for Y,n in ipairs(o.m)do if n.n==p then bB=true end end
if not bB then aw[#aw+1]={n=p,f=O,i=aA(h,bF+1,#bT),s=15+aA(h,bF+2,60),h=70,c=g}end
end
return aw
end
end,
[72]=function(J,o,bn,aO,b,A,a,l,s,K,cE,u,F,bL)
return function(e)local f,g=a.person,l.S(a.hero)if not g or l.Cities()[g].ghost then return false end
local M=aO[e]if#o.songs<2 then a.err=b('¯Œ XÕ@CÿAÃ&.');return false end
if o.last[g]and u()-o.last[g]<3 then a.err=b('–ê—ÑAˇ¡RCƒŸG˝Ce*≈@hZA’C@≈.');return false end
if(o.pop[g]or 0)<M[6]then a.err=b('˜ˆBV‘“F⁄E‹eC=ˆ:Rﬂ')..M[6]..b(',   ')..K(o.pop[g]or 0)..'.';return false end
if f.cash<M[3]then a.err=b('–êUBDM ')..a.dollars(M[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('¿]:*ŸÌCM.');return false end
if bL(26)then return false end
return J.tx(function()
f.cash=f.cash-M[3]local i={};for D=1,5 do i[D]=s(#bn);for B=1,D-1 do if i[B]==i[D]then i[D]=i[D]%#bn+1 end end end
o.gig={c=g,k=e,i=1,q=i,p=0,n=A.crowd(g,e),hall=12+F(cE()),air=70}a.screen='gig';return true
end)end
end,
[73]=function(J,o,bQ,a_,dJ,aO,T,b,A,y,a,l,bp,c2,bZ,N,s,K,t,cG,u,F,eQ)
return function(j)local k,f=o.gig,a.person
if not k or k.done then return end
J.tx(function()if j==5 then if k.big then a.err=b('–ì‡Ôˆ*ÃˆWœ~ﬁCJ.');return false end;k.big=true end
local M,bq,bl=A.effect(j)if k.air+bq<0 then k.say=b('˜ZRCQZ:WZpI∆L+oCAÚD.')elseif bl then k.say=y(dJ[j])elseif M>4 then k.say=b('–•ˆ .')else k.say=y(bQ[j])end
M=M+s(5)-3
k.hall=N(k.hall+M,0,100);k.air=N(k.air+bq,0,100);k.prev=j;k.p=k.p+(bl and 3 or 0)k.i=k.i+1
if k.i>5 then
local M=aO[k.k]local a4=N(k.hall/100,0,1)local b8=o.last[k.c]and u()-o.last[k.c]<28
local eq=F(k.n*M[4]/100*(k.k==1 and a4*1.6 or 1))
local cF=F(eq/(1+#o.m*0.2))local ax=F(a4*(6+k.k*4)*(b8 and 0.3 or 1)*(1-(o.pop[k.c]or 0)/160)-(a4<0.3 and 4 or 0))f.cash=f.cash+cF;f.energy=t(3,f.energy-26);f.mood=N((f.mood or 60)+F(a4*16-4),0,100);f.stress=N((f.stress or 0)+F(6-a4*14),0,100)
c2(k.c,ax);if ax>0 then eQ(k.c,ax)end
o.last[k.c]=u();o.n=o.n+1;o.best=t(o.best,k.n);cG(a4>0.5 and 6 or-4)T.gainCraft(f,a_,2);for Y,h in ipairs(o.songs)do h.h=bZ(h.h+F(h.q*a4*M[2]^0.3/2))end
if a.Politics and ax>2 then a.Politics.addFame(k.c,K(ax/3))end
k.done,k.got,k.up,k.gr=true,cF,ax,a4
o.tour[k.c]=u()local p=0;for c,r in pairs(o.tour)do if u()-r>70 then o.tour[c]=nil else p=p+1 end end
if p>=5 then
o.tour={};o.tours=(o.tours or 0)+1
local dr=20+A.fame()*4;f.cash=f.cash+dr;k.tour=dr
for c in pairs(o.pop)do c2(c,5)end
if a.Past then a.Past.add(b('–ìDHŸ:*«IeV B~Ôr’À.'))end
end
a.log(b('˛˘'),l.title(l.Cities()[k.c])..', '..a.lower(y(M[1]))..b(':  ')..k.n..', +'..a.dollars(cF)..'.')
bp.spend(180)end
return true
end)end
end,
[74]=function(J,o,b,a,l,a5,cE,u,F)
return function()local h,f=a5(),a.person
if a.year<1900 then a.err=b('¿‡D] ˇ¡RCzJG–óQEÃAKˆÎŸ˘.');return false end
if#o.songs<4 then a.err=b('˝*‡DoAÔŒÙNCÃ&.');return false end
if o.rd and u()-o.rd<120 then a.err=b('¿H‡*‡DoÌˇ¡RC·‡G˝@EVf').. 120-(u()-o.rd)..'.';return false end
if f.cash<60 then a.err=b('˜  $60.');return false end
if l.city(a.hero).class<2 then a.err=b('˜A√IÁE‹eÍ.');return false end
return J.tx(function()f.cash=f.cash-60;o.rd=u()local i=0;for Y,m in ipairs(o.songs)do i=i+m.q end;i=i/#o.songs*0.5+cE()*0.5
o.recs[#o.recs+1]={t=h.t,q=F(i*10),w=40}
if#o.recs>4 then table.remove(o.recs,1)end
a.err=b('¿‡DoÌ˚')..h.t..b('¸P‡G˝~ ¡ TˆR+SˆFKÌ¡r«.')a.log(b('–ú'),a.err);return true
end)
end
end,
[75]=function(a)
return function(D)local w=a.Pen
return function(Q,R,e)
if D==1 then w.limb(Q(4),R(70),0.8*e,Q(30),R(78),0.8*e,1);w.ball(Q(6),R(70),6*e,4,4*e);w.path({Q(0),R(84),Q(28),R(62)})elseif D==2 then w.ball(Q(-20),R(52),10*e,2,2.5*e);w.ball(Q(20),R(56),12*e,2,2*e);w.ball(Q(0),R(26),17*e,3);w.box(Q(-30),R(52),20*e,22*e);w.path({Q(20),R(56),Q(20),R(4)})
elseif D==3 then w.limb(Q(14),R(96),1.4*e,Q(14),R(54),1.6*e,1);w.shape({Q(4),R(58),Q(24),R(58),Q(22),R(42),Q(30),R(22),Q(22),R(4),Q(6),R(4),Q(-2),R(22),Q(6),R(42)},3,2)elseif D==4 then w.shape({Q(8),R(84),Q(30),R(84),Q(38),R(90),Q(38),R(76),Q(30),R(81),Q(8),R(81)},1);w.box(Q(14),R(82),10*e,6*e)
elseif D==5 then for i=-3,3 do w.path({Q(i*3),R(72),Q(i*3),R(50)})end;w.box(Q(-12),R(73),24*e,24*e);w.box(Q(-18),R(75),6*e,28*e);w.box(Q(12),R(75),6*e,28*e)elseif D==6 then w.box(Q(-26),R(44),52*e,5*e);for i=0,8 do w.path({Q(-24+i*6),R(44),Q(-24+i*6),R(39)})end;w.shape({Q(-28),R(39),Q(28),R(39),Q(28),R(4),Q(-28),R(4)},4)
elseif D==7 then w.ball(Q(12),R(80),2.6*e,1);w.path({Q(12),R(79),Q(12),R(2)});w.path({Q(13),R(79),Q(13),R(2)});w.path({Q(4),R(1),Q(20),R(1)})else w.limb(Q(6),R(54),1.2*e,Q(34),R(72),1.2*e,1);w.ball(Q(4),R(53),4*e,1);w.ball(Q(-3),R(50),9*e,3);w.ball(Q(8),R(56),7*e,3)end
end
end
end,
[76]=function(o,a,N,K,eu,L,F)
return function(d,k)local w=a.Pen
local p=1+#o.m;local di=k and K((k.hall or 0)/25)or 1
d=d+a.oy
local b0=N(F((k and k.n or 8)^0.5*1.3),4,17)w.show('stage'..p..di..b0..(k and k.i or 0),8,d,471,d+200,function()for aS=0,1 do for e=1,b0-aS do
local m=240+(e-(b0-aS+1)/2)*448/b0;local am=d+186-aS*13
if e*7%5<di then local C=e%2==0 and 1 or-1;w.limb(m+C*8,am+12,3,m+C*13,am-17,2.5,1);w.ball(m+C*13,am-20,3,2)end
local cA=(e*5+aS)%4
if cA==0 then w.shape({m-14,am-3,m+14,am-3,m+14,am-5,m+8,am-5,m+7,am-12,m-7,am-12,m-8,am-5,m-14,am-5},1)elseif cA==1 then w.ball(m,am-9,4,1)end
w.ball(m,am,8,cA==3 and 2 or 1);w.shape({m-14,am+26,m-13,am+13,m-5,am+8,m+5,am+8,m+13,am+13,m+14,am+26},aS==0 and 1 or 4)end end
w.lines(34,d+148,412,12,3);w.box(34,d+146,412,16);w.solid(30,d+143,420,4)for e=0,8 do local m=60+e*45;w.ball(m,d+141,6,2,4)end
for e=1,p do
local m=240+(e-(p+1)/2)*L(86,330/p);local n=o.m[e-(e>(p+1)/2 and 1 or 0)];local aX=e==K((p+1)/2)local q=aX and a.person or n or o.m[1];if aX then n=nil else n=o.m[e<K((p+1)/2)and e or e-1]end
w.man(m,d+141,92,{coat=aX and 1 or e%2==0 and 3 or 2,legs=1,fem=aX and a.person.female or n and n.f,hat=aX and'bowler'or nil,arms=n and n.i==6 and{12,46,-14,46}or n and n.i==4 and{16,80,10,80}or{17,62,-4,54},hold=eu(n and n.i or 8),step=e%2==1})
end
for e=0,10 do w.path({90+e*30,d+122,46+e*39,d+143})end;w.path({80,d+122,400,d+122});w.mark({80,d+122,400,d+122,450,d+143,30,d+143})for C=-1,1 do for i=0,1 do w.ball(240+C*30,d+32+i+(C==0 and 5 or 0),4,2,6)end end
w.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do w.path({208+e*11,d+50,208+e*11,d+56})end;w.path({240,d+20,240,d+40});w.path({200,d+40,240,d+20,280,d+40})
for C=-1,1,2 do local m=240+C*232
local f={m,d+6,m-C*96,d+6,m-C*88,d+50,m-C*62,d+92,m-C*34,d+108,m-C*52,d+143,m,d+143}for e=1,8 do w.path({m-C*e*11,d+20,m-C*e*9,d+56,m-C*e*4.4,d+106});w.path({m-C*e*4.4,d+110,m-C*e*6,d+143})end
w.shape({m,d+103,m-C*37,d+104,m-C*35,d+111,m,d+110},1);w.shape(f,2)
end
for e=0,7 do local m=8+e*58;w.shape({m,d+5,m+58,d+5,m+50,d+18,m+29,d+25,m+8,d+18},3,1)end
w.solid(8,d,464,5)w.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})w.ball(318,d+66,12,4);w.box(8,d,463,200)end)
end
end,
[77]=function(J,o,bn,cX,aO,b,A,y,a,l,a5,F,cO)
return function()local k=o.gig
if not k then a.screen='band';return end
if not k.done and a.Rules.gate('gig')then return end
if not k.done then A.effect(1)end
a.header(l.title(l.Cities()[k.c])..', '..a.lower(y(aO[k.k][1])),b(' ')..k.n..(k.done and''or b('„R^L ')..k.i..b('  5')))
cO(70,k)if a.dry then return end
if k.done then
a.bold(16,290,k.gr>0.75 and b('¯CXÚd')or k.gr>0.5 and b('–•ePL')or k.gr>0.3 and b('˙')or b('¿'),448,28,true)local d=a.wrap((k.say or'')..' '..b('ı  ')..a.dollars(k.got)..b('G–ò√]DI‹eC')..(k.up>=0 and'+'or'')..k.up..b(',  ')..F(o.pop[k.c]or 0)..'.',340,444,28)
if k.tour then a.wrap(b('¿«IeV B~Ôr’ÀfDHAJpG¿t ')..a.dollars(k.tour)..b('FEd‹Vi«P’Û'),d+8,444,28)end
a.btn(8,600,464,70,b('–ó '),function()J.tx(function()o.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b('–ó'),k.hall,100);a.bar(304,b('˜ '),k.air,100)a.Rules.mark('gig',440,332)a.wrap(k.say or b('Ï=Ãr¡G¿«I^HFAC .'),332,414,20,2)
a.wrap(y(bn[k.q[k.i]][1]),378,444,23,2)local dz=k.i<5 and bn[k.q[k.i+1]][2]if dz then a.text(16,428,b('–êr^FKÊFsX«f')..a.lower(y(cX[dz]))..'.',448,16)end
for e,r in ipairs(cX)do
local ex=e==5 and a5()and'¬´'..a5().t..'¬ª'or y(r);local d=452+(e-1)*46
local M,bq,bl=A.effect(e)a.card(8,d,464,43,function()A.number(e)end)if bl then a.ink(16,d+15,12,12)end
a.bold(36,d+10,ex,236,18)a.text(272,d+11,e==5 and k.big and b(' ')or b(' ')..(M>=0 and'+'or'')..M..b(',  ')..(bq>0 and'+'or'')..bq,190,16)
end
end
end,
[78]=function(o,b,A,ck,bg,y,a,cO)
return function()a.header(b('–ú'),b('ÿ¡ Î—Ñ'))o.pick=o.pick or{n=1,s=1}cO(72)local d=a.wrap(b('¿Ã&FN˘Fu˘LGı ~^‹eCDE=+FK—ç^ËT ‘P@eftÕÁCeVFt‹HCG–†XÕH»…yQS].'),278,444,24)+8
local aa=bg[o.pick.s]a.btn(8,d,464,60,b('¯: ')..y(ck[o.pick.n])..' ‚Ä∫',function()o.pick.n=o.pick.n%#ck+1 end)a.btn(8,d+68,464,60,b('–ò: ')..a.lower(y(aa[1]))..' ‚Ä∫',function()repeat o.pick.s=o.pick.s%#bg+1 until a.year>=bg[o.pick.s][2]and a.year<=bg[o.pick.s][3]end)
a.btn(8,d+136,464,70,b('€A*Ÿ'),function()A.start(y(ck[o.pick.n]),o.pick.s);o.pick=nil end)a.bottom(a.back)end
end,
[79]=function(o,aO,A,cm,l,u,F)
return function(g)local U={}for e,q in ipairs(l.Cities())do if e~=g and not q.ghost then
local H;for Y,cR in ipairs(cm.listTickets(g,e))do if cR.seats>0 and(not H or cR.fare<H.fare)then H=cR end end
if H then
local bz=not o.last[e]or u()-o.last[e]>=28
local b4=1;for Y,M in ipairs(A.halls(e))do if(o.pop[e]or 0)>=aO[M][6]then b4=M end end
U[#U+1]={c=e,tk=H,cost=F(H.fare*(1+#o.m*0.2)),fresh=bz,gain=F(A.crowd(e,b4)*aO[b4][4]/100/(1+#o.m*0.2))-aO[b4][3]}
end
end end
table.sort(U,function(j,H)if j.fresh~=H.fresh then return j.fresh end;local m,d=j.gain-j.cost,H.gain-H.cost;if m~=d then return m>d end;return j.c<H.c end)return U
end
end,
[80]=function(o,a_,aO,bT,a0,b,A,bg,y,a,l,t,u,F,eK,bJ,eR)
return function()if not o.on then return eR()end
if o.gig then a.screen='gig';return end
local g,f=l.S(a.hero),a.person
if g and l.Cities()[g].ghost then g=nil end
a.header('¬´'..o.name..'¬ª',A.rank()..b('„›u˘LV ')..o.n)
a.text(16,78,y(bg[o.st][1])..b('„ËDLDE')..bJ()..(#o.m>0 and b('„WO]DI')..o.tie or''),448,18)a.bar(106,b('–ò√]D'),A.fame(),100)a.text(16,132,(o.roy or 0)>0 and b('¿‡DoAz][ ')..a.dollars(o.roy)..b('PR+Sˆ')or b('–ìDHŸ:*«IOŒ‹eV B70@'),448,17)
a.tabs({b('˛˘'),b('˝'),b('¿'),b('–ì')})if a.filter==1 then
if not g then a.wrap(b('–óÃIKˆ“ÁE˘G˝yLMÃIEeÍ.'),220,444,26)else
local d=a.wrap(b('ı —ç^‹eCd =ˆÎ')..F(o.pop[g]or 0)..b('  100. ')..(o.last[g]and u()-o.last[g]<28 and b('€ ÃI+ﬂJ:*z‘Rt]Û')or b('ıd ÃIÍﬂ…J.')),214,444,24,3)+8
for Y,e in ipairs(A.halls(g))do local M=aO[e]a.btn(8,d,464,62,y(M[1])..((o.pop[g]or 0)<M[6]and b('„R∆√]DI')..M[6]or b('„*z‘ ')..A.crowd(g,e)..(M[3]>0 and b(' ¬∑  ')..a.dollars(M[3])or'')),function()A.play(e)end);d=d+69 end
a.btn(8,620,464,60,b('–†˘ ¬∑ 2 '),A.rehearse)end
elseif a.filter==2 then
local U=g and eK(g)or{}if#U==0 then a.wrap(b('˙ˆBZNVRNG¿ETCÊﬂA^ ZA»∆K‘Û'),220,444,26)end
local j,H=a.pager(618,#U,5)for e=j,H do local P=U[e];local d=208+(e-j)*80
a.card(8,d,464,74,function()A.go(P)end)a.bold(20,d+11,l.title(l.Cities()[P.c]),250,20)a.text(20,d+42,b('=ˆÎ')..F(o.pop[P.c]or 0)..(P.fresh and b('„Wi ÈYE')..a.dollars(t(1,P.gain))or b('„R+ﬂJ')),300,17)
a.bold(330,d+25,b('–ï ¬∑ ')..a.dollars(P.cost),130,18)end
elseif a.filter==3 then
for e,h in ipairs(o.songs)do local d=206+(e-1)*37
a.text(16,d+6,'¬´'..h.t..'¬ª, '..y(a0[h.k]),290,18)for i=1,10 do if i<=h.q then a.ink(316+i*14,d+9,10,12)else a.box(316+i*14,d+9,10,12)end end end
if#o.songs==0 then a.wrap(b('¿ÃUrÌNG–õCœEN[PWZ]hO·AAWZ]*J.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b('¯ ')..a.lower(y(a0[e])),function()A.compose(e)end)end
a.btn(8,582,464,60,b('Ïp»‡DoÀ„ $60'),A.record)a.text(16,650,b('¿Ã s&N 3ÙdG–ëÁC”A…LQP‹YVÛ'),448,17)else
local d=206
for e,n in ipairs(o.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=n.n,cid=n.c or 1,fem=n.f,craftId=a_},n.h>70 and 1 or n.h<30 and 2 or nil)a.bold(80,d+8,n.n,240,19);a.text(80,d+36,y(bT[n.i])..' '..n.s..b('„RDHh')..n.h,260,17)a.btn(352,d+10,112,46,b('¿HDM['),function()a.confirm(b('–†dDQ[?'),n.n..b('ﬁ¡F·JŒ —çw…KOM[.'),function()A.fire(e)end)end)
d=d+71
end
if g and#o.m<4 then
local U=A.people(g)a.bold(16,d+2,#U>0 and b('–ìXV OI —ç^‹e:')or b('–ëÁCTV ÃIN@E+ˆˇœE[˘.'),448,18);d=d+28
for Y,n in ipairs(U)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=n.n,cid=n.c,fem=n.f,craftId=a_})a.bold(80,d+7,n.n,240,19);a.text(80,d+33,y(bT[n.i])..b('FONÎ')..n.s..b('  100'),260,17)a.btn(352,d+8,112,44,b('¿'),function()A.hire(n)end);d=d+65 end end
elseif not g then a.text(16,d+8,b('–úTV ˇ‘P‹eÍ.'),448,18)end
end
a.bottom(a.back)end
end,
[81]=function(J,b,A,dS,bV,a,l,d9,br,N,s,K,t,L,bG,aK,eA,u,F,dA,cd)
return function(j)
local n,f,g=bV.m,a.person,l.S(a.hero)or 1
if not n or n.over then return false end
return J.tx(function()local cc=dS[n.k][2]n.left=n.left-1
if j==5 then n.knife=true;n.fear=n.fear+45;n.rage=n.rage+8+cc//6;n.say=b('–õ’CKJEN —Ñ=.')
elseif j==n.cue then
if s(100)<=A.mugOdds()then n.fear=n.fear+30;n.say=({b('˙ sViZ“Û'),b('˝eANFAu —çwK.'),b('˙ OJ À‡.'),b('ı T…WDÈG–¢LIuﬁPd.')})[j]
else n.fear=n.fear+10;n.rage=n.rage+10;n.say=b('ıLﬂKŸFﬂƒEÒU].')end
else n.rage=n.rage+22+cc//5;n.say=({b('˙›zÌu“ÁEOZ[.'),b('€PDÚ…jFAuPd XYÔ.'),b('˙*oPŸÿDIB‡·.'),b('€WQZAÿ.')})[j]end
n.fear,n.rage=L(100,n.fear),L(100,n.rage)local bA=n.knife and 2 or 1
if n.rage>=100 then
cd(g,8+bA*6)if n.knife and s(100)<=22 then
bV.kills=bV.kills+1;aK(8);dA(f,n.n);cd(g,30);f.stress=N(f.stress+35,0,100);f.mood=N((f.mood or 60)-30,0,100);bV.ghost=u()+10+s(20)
local c=br(g,b('–£'),200,90,25)if a.Past then a.Past.add(b('¯FKCXeP*L√Ú»K].'),true)end
return bG(n,true,b('˙ÕHZ[Î]G–£JqÁC…DJG–£Pd ')..a.dollars(n.n)..b('qœEdG–ßd ‘.')..(c and b(' ı .')or''))
end
aK(-1)if s(100)<=N(40+cc-eA(f)-d9(),10,90)then
local ba=L(f.cash,F(f.cash*0.15)+s(6));f.cash=f.cash-ba;f.health=t(6,f.health-12-K(cc/4));f.stress=N(f.stress+12,0,100)local c=br(g,b('¿ '),30,7,10)
return bG(n,false,b('˙ ÓJ[WZG€ MC ')..(ba>0 and b('FB A')..a.dollars(ba)..b('ﬁ~«P√CR.')or'.')..(c and b(' ¿X^ÕﬁDÈ.')or''))
end
f.health=t(6,f.health-5)return bG(n,false,b('˙ XYÔPd› DUCAKJÎNG˛S¡ﬁJWR.')..(br(g,b('¿ '),30,7,0)and b(' –ßL’› J uR¡rDV⁄.')or''))
elseif n.fear>=100 then
cd(g,8+bA*8);dA(f,n.n);aK(2+bA);f.stress=N(f.stress+6+bA*5,0,100)local c=br(g,b('–ì¡'),40+n.n,10+bA*9)return bG(n,true,b('˙ XJ›S¡WjG˝yB')..a.dollars(n.n)..'. '..(c and b('¯B DrDV.')or b('–® .')))
elseif n.left<=0 then
cd(g,8);local bd=s(100)<=a.Odds.run(60)local c=not bd and br(g,b('¿ '),30,7,40)return bG(n,false,b('–ò-BBƒS*Q≈I —Ñ=G')..(c and b('–£»…ƒG–ëNW.')or b('€ﬁAÿOF*DA≈T.')))
end
n.cue,n.v=s(4),s(2)return true
end)end
end,
[82]=function()
return function(w,m,d,h)w.path({m+4*h,d+5*h,m+9*h,d+9*h});w.limb(m-18*h,d+13*h,7*h,m+8*h,d+8*h,6*h,2)
for e=0,3 do w.path({m+(-19+e*12)*h,d-2*h,m+(-14+e*12)*h,d-2*h});w.shape(w.soft({m+(-25+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,m+(-13+e*12)*h,d-(20+(e%3>0 and 4 or 0))*h,m+(-13+e*12)*h,d+8*h,m+(-25+e*12)*h,d+8*h}),2)end
w.lines(m-16*h,d+24*h,34*h,26*h,3);w.box(m-17*h,d+24*h,35*h,26*h)
w.shape(w.soft({m-27*h,d-20*h,m+25*h,d-20*h,m+25*h,d+18*h,m+14*h,d+27*h,m-14*h,d+27*h,m-27*h,d+18*h},2),2)end
end,
[83]=function(cy,dq)
return function(w,c,bH)if bH and c==1 then
w.ball(393,262,4);w.ball(401,262,4);w.solid(378,268,38,4);w.shape(w.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do w.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
w.shape(w.soft({340,312,430,310,440,322,412,342,366,344},2),3);w.lines(356,344,44,22,3);w.box(354,344,48,22)elseif bH then cy(w,392,300,1.25);for e=0,9 do local j=e*0.6283;w.path({396+math.cos(j)*50,292+math.sin(j)*46,396+math.cos(j)*(60+e%2*8),292+math.sin(j)*(56+e%2*8)})end
elseif c==1 then dq(w,366,296,1);dq(w,428,302,-1)for C=0,1 do for e=0,2 do local j,H=340+C*114,276+e*16;w.path({j,H,j+(C==0 and-5 or 5),H+4,j,H+8})end end
elseif c==2 then
w.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});w.lamp(396,350,104)
for e=0,8 do local j=e*0.7;w.path({396+math.cos(j)*18,254+math.sin(j)*16,396+math.cos(j)*27,254+math.sin(j)*24})end
for P=0,8 do w.path({330,236+P*15,366,246+P*12})end;for P=0,8 do w.path({336+P%2*14,238+P*15,336+P%2*14,252+P*14})end;w.path({366,232,366,352})
for P=0,2 do for e=0,4 do w.path({336+e*27+P%2*12,354+P*6,350+e*27+P%2*12,354+P*6})end end
elseif c==3 then cy(w,364,292,0.98);cy(w,430,298,0.98)else
w.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do w.path({386+e*5,296+e*6,396+e*3,290+e*7})end
w.limb(352,352,17,398,304,13,3);w.ball(404,344,4);w.ball(404,360,4)w.path({396,232,392,366});w.lines(332,234,62,132,4);w.slope(396,236,66,128,7)end
end
end}