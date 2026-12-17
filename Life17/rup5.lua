return{[1]=function(H,ag,a1,b,aR,a,n,ei,et,v,G)
return function(P)local az,f=n.S(a.hero),a.person
if aR.cur then a.err=b('€ﬂCr’Û');return false end
if not az or az~=P.cid then a.err=b('˙O˘ QÎ‡CSfK’CÍ.');return false end
if P.deal then a.err=b('ÏÓW*HPDAˇ¡RCƒKU.');return false end
local g=aR.place(az,'fair')if not g then a.err=b('€DÿrŸ·AN:RU‹erÁCPhDOÛ');return false end
local b_=14+G(ei(az,g)*1.2)+4*a1.fair[3]
a.confirm(b('¿V’AVÎƒDÀ?'),n.title(n.Cities()[g])..b(', : ')..a1.fair[3]..b('G–ëZNFDUq·&˘f')..a.dollars(b_)..b('G–ßtﬂÍC—ä’MFtÕÁCsÓVÎ‘tI+S.'),function()
if f.cash+v(0,P.cash)<b_ then a.err=b('¯ ')..a.dollars(b_)..'.';return end
ag.guardLeaveTown(n.Cities()[g].cells[1],function()H.tx(function()a.Biz.payFrom(P,b_);if et(g,'fair',a1.fair[3],0,P.id)then a.screen='mission'end;return true end)end)
end,b('–ï'))end
end,
[2]=function(dG,a1,b,y,aR,a,n,J,ba,t)
return function()local c=aR.cur
if not c then a.screen=n.S(a.hero)and'place'or'map';return end
local bI=t()>=c.e
a.header(b('˛^◊HT'),n.title(n.Cities()[c.c])..b('„ ·J‘Ih')..ba())a.bold(16,76,b('˜'),100,19)for e=1,c.n do local x=J(300/c.n);local l=120+(e-1)*x;if e<=c.p then a.ink(l,80,x-5,14)else a.box(l,80,x-5,14)end end
a.bold(424,76,c.p..'/'..c.n,50,19)local d=a.wrap(aR.msg or y(a1[c.k][2])..b(' –†@UI’@S“ÊCÍ¡ ~ﬁ.'),106,444,22,5)+8
if aR.away()then
for E,j in ipairs(dG)do
if(not j[10]or j[10]==c.k)and d<560 then
local da=c.u[E]a.card(8,d,464,58,not da and not bI and function()aR.act(E)end or nil)a.bold(18,d+6,y(j[1]),440,18)a.text(18,d+31,da and b(' ')or j[2]..b('Ù„Õ~HDI-')..j[3]..(j[4]>0 and b(' ¬∑  +')..j[4]or j[4]<0 and b('„@SE')..j[4]or'')..(j[5]>0 and b('„ Tr’¡')or''),440,16)
d=d+64
end
end
else a.wrap(b('€RC‹eC^◊HGıL”=@^hÊﬁXˆÍFe Q«.'),d,444,24);d=d+80 end
local m=aR.grade()a.btn(8,622,464,58,b('ıL”=@^h¬∑ ')..({b(''),b(' '),b(''),b('ˇ')})[m],function()
if bI or m>=3 then aR.back()else a.confirm(b('ıL”= OCHT?'),b('˝SEˇ¡RCS]:*tAKA…N.'),aR.back,b('ı'))end
end)a.bottom(a.go('place'))
end
end,
[3]=function(b,bV,d8,a,n)
return function(e5)local f=a.person
local cZ,w,o,cj=a.EduLaw,a.Politics,a.Biz,a.Jobs
if cZ and(cZ.prisonDays or 0)>0 then return b('–óˆ¡')end
if w and w.mayorCid>0 then return b('–ú—ç . ')..n.title(n.Cities()[w.mayorCid])end
local aW,p,c8
for Y,P in ipairs(o and o.firms or{})do if P.illegal then c8=true else p=(p or 0)+1;if not aW or P.fmt*10+(P.level or 1)>aW.fmt*10+(aW.level or 1)then aW=P end end end
if aW then
local e4=aW.fmt==9 and b('–•oﬂ&Ò')or aW.fmt>=5 and((aW.level or 1)>=3 and b('–ó')or b('ı‡S˘ —Ñz'))or aW.fmt>=3 and b('–•oËDL')or b('¿+z&QS')
return e4..(p>1 and b(', : ')..p or'')end
if c8 then return b('–¢Uÿ@S˘')end
if cj and cj.current then return cj.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and bV.freed then return b('–ë ˆ¡')end
return bV.vetText(f)or d8.originTitle()end
end,
[4]=function(V,b,bV,a,n,O,u,v)
return function(f,bw)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('–ú—çB…z ˆ.');return false end
local aZ,cM,c9=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if aZ then a.Jobs.quit();aZ.shiftsDone,aZ.owed,cM=0,0,f.cash end
local em=a.noEvents;a.noEvents=true
local bF=a.Week.newLedger(f)for Y=1,bw do
f.satiety=v(f.satiety,60);f.energy=v(f.energy,60);f.illness=0;f.health=v(f.health,45)bF.stopReason=nil;f.cash,f.rentDebt=v(f.cash,cM),c9
if a.Week.passNight(bF,'dorm')=='dead'then break end
end
a.noEvents=em
if not f.alive then return''end
V.gainCraft(f,24,18);f.cash=v(f.cash,cM)+45;f.rentDebt=c9
f.stress=O((f.stress or 0)+28,0,100)local as,h='',u(100)local dh=u(100)<=25+V.craftLevel(f,24)/4
if h<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b('€RCÒÔp.')
elseif h<=30 then f.health=v(20,f.health-30);as=b('–†◊Uf=˘P‹‘MJG')end
if aZ and n.S(a.hero)==aZ.cid then a.Jobs.current=aZ;f.job,f.jobTitle=aZ.roleId,aZ.posTitle..' ¬∑ '..(aZ.employer or'');as=as..b('–ú√E∆OXCOZG')end
f.vet={y=a.year,w=1,m=dh and 1 or 0,live=1}bV.add(b('–§. ')..as,true)return b('˝B=˘BFiAAoFX›XehUMPﬂG')..as..(dh and b('¯B≈A+JG')or'')..b('–ßt›uM=P[FQÕ’Pd.')
end
end,
[5]=function(aq,b,S,aD,a,n,u,J,v,L,t)
return function(bw)local g=n.S(a.hero)local a_=bw>7 and S.town(g)or g
S.from=nil
if a_ and a_~=g then
S.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(a_);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aq.onArrive(a_);if a.Store.swapActiveTown then a.Store.swapActiveTown(a_)end
a.log(b('˜'),b('ıPt‹eCˆRNG–≠KFPuC ¡Fd*z’A‹e ')..n.title(n.Cities()[a_])..'.')end
if bw>7 and a.Purse then a.Purse.seize()end
S.act,S.resp,S.guard,S.dig,S.total,S.served='quiet',15+L(25,(a.Under and a.Under.rank or 0)*10),50,0,bw,0
S.terms,S.asked,S.next=S.terms+1,-99,t()+8+u(4)aD.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local w=a.Politics
if w then
for g,P in pairs(w.fame)do w.fame[g]=P<0 and P or J(P*0.45)end
if a.Mayor then a.Mayor.fall(b('¿zViPDZPWZ:PÕÁC…—ç.'))end
end
for Y,c in ipairs(aq.contacts)do c.trust=v(5,J((c.trust or 14)*0.75))end
if S.terms<=2 then aD.push(S.terms==2 and'jail_back'or'jail_first',{})else S.next=t()+3 end
end
end,
[6]=function(H,at,V,b,S,a,O,u,J,t)
return function()local f=a.person
local C=a.Code.board()-S.served
if C>0 then return false,S.kind=='death'and b('¿zVi¡Œ› ÓA^pRCN.')or b('¿H÷ÊﬁL’f')..a.Code.span(C)..'.'end
if t()-S.asked<14 then return false,b('˛^pWyON= OP@C+S.')end
return H.tx(function()S.asked=t()local ef=O(S.guard-10+f.stats[5]*2+J(V.craftLevel(f,14)/3)-S.terms*8-(S.kills or 0)*12,3,92)
if u(100)<=ef then
at.prisonDays=1;S.kind,S.kill=nil,nil
a.err=b('˛^pW⁄dZdfsBƒWy~Œ.')else a.err=b('˛^p XÓJG¿^⁄ˆ OXBAeCX]UW O].')end
return true
end)end
end,
[7]=function(H,at,b,S,a,n,J,v,L)
return function(X)local f=a.person
return H.tx(function()S.e=nil
if X then
local ba=at.prisonDays
at.prisonDays=0
local g=n.S(a.hero)or 1
local cE=at.openCase(g,b('¿'),200,L(25*365,ba)+40+L(365,J(ba/4)),10)cE.kills=S.kills;S.kind,S.kill,S.kills=nil,nil,nil
if a.Past then a.Past.add(b('¿yœ “ˆG–¢LId ˇ”P —çhDOÛ'),true)end
a.err=b('€ÎYG–óB=IhCLÃIO&˘.')a.screen=n.S(a.hero)and'place'or'map'else
S.dig=20;S.guard=v(0,S.guard-30)local aw=S.late(25);at.prisonDays=at.prisonDays+aw;S.total=S.total+aw;f.health=v(8,f.health-10)
a.err=b('¿  . ˜ +')..a.Code.span(aw)..'.';a.screen='prison'end
return true
end)end
end,
[8]=function(dH,H,at,b,S,y,a,n,L)
return function()local f=a.person
if not a.jailed()then a.screen=n.S(a.hero)and'place'or'map';return end
if S.e then a.screen='escape';return end
local s=at.prisonDays
a.header(b('–¢ˆBeB')..n.title(n.city(a.hero)),a.Code.left()..(S.terms>1 and b('„WHR^L ')..S.terms or''))a.bar(70,b('–ó'),f.health,100)a.bar(102,b('¯'),f.stress or 0,100)
a.bar(134,b('–£'),S.resp,100)a.bar(166,b('˙'),S.guard,100)a.bold(16,202,b('–ßt s«@&'),448,19)for E,j in ipairs(dH)do
local d=230+(E-1)*60
local dp=S.act==j[1]a.card(8,d,464,55,function()H.tx(function()S.act=j[1]end)end)
if dp then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dp and'‚óè 'or'')..y(j[2])..(j[1]=='dig'and S.dig>0 and' ¬∑ '..S.dig..'%'or''),440,19)a.text(20,d+30,y(j[3]),440,16)end
a.btn(8,598,110,56,b('˝'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b('¯'),function()a.Week.advanceTurn(L(7,s))end)a.btn(244,598,110,56,b('–ú˘'),function()a.Week.advanceTurn(L(30,s))end)a.btn(362,598,110,56,s<365 and b('˝ ˘')or b('–ì'),function()a.Week.advanceTurn(L(365,s))end)
if S.dig>=100 then a.btn(8,660,149,56,b('–ë!'),function()a.confirm(b('–ë»œ~Rˆ?'),b('–ïAKˆFHPODNÎ=ˆÙDG–ïA¡FdÕ” p» —çhDOÛ'),S.escape,b('–ë'))end)
else a.btn(8,660,149,56,b('˝'),function()local X,k=S.parole();if not X then a.err=k end end)end
a.btn(165,660,150,56,b('¿'),a.go('plea'))a.btn(323,660,149,56,b('–úˆ'),a.go('menu'))a.text(16,728,b('¯BYCSB”Õ’PdG˜·IsHNË—çzˆ'),448,17)
a.text(16,750,b('AÎA~.'),448,17)end
end,
[9]=function(b,B,W,a,t)
return function(g)local f=a.person
local aY=a.Past and a.Past.hero(f)or 0
local au=aY>0 and 35 or 45
local eg=not(f.traits and f.traits.record)or t()-(a.Past and a.Past.freed or 0)>=1095
return{{b('Q√Q Y'),(f.edu or 1)>=2},{b('√]DI')..W.getFame(g)..b('  ')..au,W.getFame(g)>=au},{b('K~BD')..(aY>0 and b(' (HˆPŒRCÔ])')or''),aY>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('¡C —ç^‹e'),f.housing~='none'and f.homeCid==g},{b('NW·ABK+&C3‹~'),eg},{b('N@SBW'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(B.deposit(g)),f.cash>=B.deposit(g)},}end
end,
[10]=function(H,aL,b,B,W,a,n,t)
return function(g)for Y,c in ipairs(B.checks(g))do if not c[2]then return false,b('¯CƒKUEVf')..c[1]..'.'end end
if W.mayorCid>0 then return false,b('ı  —ç.')end
if t()-W.lastRunDay<182 then return false,b('˜+ˆˇCƒiÙL’ ')..(182-t()+W.lastRunDay)..b(' .')end
return H.tx(function()local f=a.person
f.cash=f.cash-B.deposit(g)W.lastRunDay=t()B.camp={cid=g,day=t()+28,pts=0,deb=t()+12}
a.log(b('ı'),b('€ TQPË—çÂG–ìY‘V&CL’ 4R+SFL& ')..aL.mayor(n.Cities()[g])..'.')return true
end)end
end,
[11]=function(b,B,c0,W,aD,a,n,u,J,v,L,t)
return function(f,g,bF)local p=B.mood(g)if W.approval[g]>65 then p=p-1 end
if n.S(a.hero)~=g then B.away=B.away+1;if B.away>=2 then p=p-4 end else B.away=0 end
if B.debt>0 then B.debt=v(0,B.debt-(B.debtWk or 1));if B.debt==0 then B.debtWk=nil end end
B.susp=v(0,B.susp-1)if B.susp>8 and u(100)<=B.susp/3+L(10,B.took/W.base(g)*20)then
local bN=B.took
a.Purse.owe(g,bN)local cE=a.EduLaw.openCase(g,bN>0 and b('˛]ODÿ')or b('ı'),120+J(L(bN,4000000)/4),a.Purse.term(g,bN),7);if a.Code.grand(g,bN)then cE.grand=1 end
if bF then bF.stopReason=b('–†RB+P«ÈG¯[UW.')end
B.susp=0
return 0
end
if t()>=B.next and n.S(a.hero)==g and W.mayorCid==g then
local e=c0[u(#c0)]if e~=B.last and aD.push(e,{c=g})then B.last=e;B.next=t()+12+u(12)end
end
return p
end
end,
[12]=function(H,V,b,dT,B,W,y,a,n,u,eo,J,v,L,t)
return function()local g=W.mayorCid
local f=a.person
if g<=0 or n.S(a.hero)~=g then a.screen='politics';return end
local q=n.Cities()[g]local e_,cT,c4=W.ensureCityGov(g)local eM,eT,dj=W.cityBudgetNumbers(g)
local function ap(aX)return function()local X,k=aX();if not X then a.err=k or b('˜ .')end end end
a.header(b('–ú—ç: ')..n.title(q),b('Ó∆')..a.Purse.short(cT)..b('„ ~yUC')..c4..'%')
a.tabs({b('–ëˆ'),b('˜'),b('˝'),b('–ì')})if a.filter==1 then
local d=206
for Y,a7 in ipairs(dT)do
local b6,en=B.level(g,a7[1]),eo(q,a7)a.bold(14,d+4,y(a7[2]),226,19)if en then
for e=1,6 do local l=14+(e-1)*26;if b6>=e*25 then a.ink(l,d+33,22,12)else a.box(l,d+33,22,12)end end
a.text(176,d+29,b6..'%',50,18)a.bold(222,d+28,a.Purse.short(B.cost(g,a7)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a7[1])end,y(a7[2]))a.btn(318,d+4,74,48,'-',ap(function()return B.change(g,a7[1],-25)end))a.btn(398,d+4,74,48,'+',ap(function()return B.change(g,a7[1],25)end))
else
a.text(14,d+30,b('‹eCNFˆA’«›W‘+'),296,16)a.btn(318,d+4,154,48,b('¿·HM'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b('¯ ')..e_..'%',226,20)
a.btn(244,d+4,110,48,'-2%',ap(function()return W.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',ap(function()return W.adjustTax(g,2)end))d=d+60
a.text(14,d,b(' ')..a.Purse.short(eM)..b(' ¬∑  ')..a.Purse.short(eT)..b(' ¬∑  ')..(dj>=0 and'+'or'')..a.Purse.short(dj)..b('/'),452,18)
local aG=B.mood(g)a.wrap(b('¯DHUCXÕˆNf')..(aG==0 and'0'or(aG>0 and'+'or'')..string.format('%.1f',aG))..b('%PR+SˆG¯C50%rVoBUhsÂ N=FA0% sÂ ˆ=PÛ'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local ar,j,C=a.Town.menu(g,0,7,606)local dz=a.Town.site(g)for h=j,C do
local k=ar[h]local i=k[1]local m=type(i)=='number'and(q.services[i]or q.business[i])local bY,ce=0,nil
for Y,D in pairs(a.Town.own[g]or{})do if D.k=='m'and D.s==tostring(i)then if D.w then ce=L(ce or 99,D.w)else bY=bY+1 end end end
local bC=i=='park'and bY+((q.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or v(m and m.open or 0,bY)a.bold(14,d+3,y(k[2]),300,19)a.text(14,d+28,(ce and(b('DHM=F+Sf')..ce)or(bC>0 and b(': ')..bC or b('')))..' ¬∑ '..a.Town.effect(g,k),316,16)
local b5=dz and a.Works.plan(g,dz,'build',tostring(i),'city')a.btn(336,d+2,136,48,b5 and a.Purse.short(a.Works.usual(g,b5))or b(' '),function()if b5 then a.Works.tender(b5)else a.err=b('˜y~]htA‹eC…·J‘f-w[E√.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b('¿◊:W]Ftu'),function()a.Town.show(g)end)a.btn(244,664,228,56,b('ı '),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('˙'),c4,100)a.text(16,246,b('˝EƒeR+Sf')..W.termWeeksLeft..b('„ JV◊C$')..W.mayorSalary()..b('/+„WH ')..(B.terms+1)..b('  3'),448,17)
local d=276
local function C(eA,aX)a.btn(8,d,464,54,eA,aX);d=d+60 end
C(b('¿  ¬∑ 3  ¬∑  +4'),ap(function()if t()-B.meet<7 then return false,b('¿z¡Œ@UIOPR+Sˆ.')end
if not a.Week.spend(180)then return false,a.err end
return H.tx(function()B.meet=t();W.changeApproval(g,4);V.gainCraft(f,16,2);f.stress=L(100,(f.stress or 0)+5);a.err=b('˜eÙSVFz˘»‘tI‰q~∆‡~]D.');return true end)
end))C(b('¿H÷Uœﬂ DY˘„ 2Ù'),ap(function()if t()-B.grant<90 then return false,b('¿H÷ÊﬁOP“A=˘G–ïˇ¡ ')..(90-t()+B.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()B.grant=t()local X=u(100)<=35+J(V.craftLevel(f,16)/2)+f.stats[5]*2
local p=W.big(g,120+(q.class or 1)*110)if X then W.treasury[g]=cT+p;a.err=b('˜Y˘BJB')..a.dollars(p)..'.'else a.err=b('˜Y˘BXNZf˚˝LMÃ¸.')end
return true
end)end))C(B.debt>0 and b('–ìehs¡f·J‘I')..a.dollars(B.debt)or b('ı«Iehs¡ ')..a.dollars(W.big(g,600)),ap(function()if B.debt>0 then return false,b('–ìdM=*E')..a.dollars(B.debtWk or 1)..b('PR+Sˆ.')end
return H.tx(function()B.debt,B.debtWk=W.big(g,690),W.big(g,24);W.treasury[g]=cT+W.big(g,600);a.err=b('˛∆KKUGıO*E')..a.dollars(B.debtWk)..b('PR+SˆF*H˘Uj.');return true end)
end))a.btn(8,d,228,54,b('ı«I ÓŒW'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b('–ë»BO&˘'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b('¿ÊLV»e'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b('–£A XDÀ'),function()a.confirm(b('–£ArDB—çO?'),b('˜+ˆˇCƒiRCOCtÙL’r~.'),function()H.tx(function()B.fall(b('€ﬂA XDÀ.'));a.screen='politics';return true end)end,b('–£'))
end);d=d+60
if W.lastActionMsg then d=a.wrap(W.lastActionMsg,d+6,444,22,3)end
a.wrap(b('˙yUC&C22% ZAÓ∆&C+S]EiBËo:WVNW&NPdG˝C+SA…eBÊCD«‹Y‘V.'),v(d+6,660),444,21,3)
else
local s=q.d
local d=212
local function ca(p,ad)a.bold(16,d,p,170,19);for e=1,10 do local l=190+(e-1)*22;if e<=ad then a.ink(l,d+4,18,14)else a.box(l,d+4,18,14)end end;a.bold(416,d,tostring(ad),50,20,true);d=d+36 end
ca(b('–ú˘'),s.care);ca(b('–ß'),s.clean);ca(b('¿'),s.safe);ca(b('˝'),s.road)
d=d+6
local function aQ(j,C)a.text(16,d,j,270,18);a.bold(280,d,tostring(C),186,19,true);d=d+30 end
aQ(b('–ñ'),a.num(s.pop));aQ(b('–òˇ '),a.num(s.seek));aQ(b('–ë'),a.num(s.poor));aQ(b('¿'),a.num(q.firms))
aQ(b('–†~Z‘IALEB~'),a.num(s.births)..' / '..a.num(s.deaths))local M,ac=a.Past.ruinText(g)if M then d=a.wrap(b('–ìeP‘D[Ÿ N=f')..M..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b('¿◊‹eÍ'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b('¿Y[W~T'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[13]=function(aL,ah,bW)
return function(g,E,eJ)local D=ah.plan(g)[E]local M={k='lot',c=eJ}if D.t=='obj'then M.b,M.bk='bld',D.k
elseif D.t=='park'or D.t=='church'or D.t=='bank'or D.t=='club'then M.b,M.bk='bld',D.t
elseif D.t=='own'and D.o.k=='m'then M.b,M.bk='bld',tonumber(D.o.s)or D.o.s
elseif D.t=='own'and D.o.k=='clear'then M.b=nil
elseif D.t=='free'then M.b=nil
elseif ah.LAND[D.t]then M.b=D.t
else return false end
bW.drop(g,D)ah.own[g]=ah.own[g]or{}ah.own[g][E]=M
ah.touch();aL.refresh()return true
end
end,
[14]=function(H,al,ah,a,n,bW,v,G)
return function(g,E)local D=ah.plan(g)[E]local h=D.t=='own'and D.o
if not h or h.k~='firm'then return false end
local P,p=bW.firm(h.f)if not P then return false end
return H.tx(function()if(P.acqK or 0)>0 then bW.drop(g,{t='obj',k=P.acqK,u=P.acqU})end
local eR=al.retail(P)al.closeAndSellFirm(p)ah.own[g][E]={k='lot',b='bld',bk=eR and 19 or 13,c=v((ah.own[g][E]or{}).c or 0,G(ah.land(g,E)+(a.Items.homePrice(n.Cities()[g])or 400)*0.3))}for K,z in pairs(ah.own[g])do if z.f==P.id and z.k~='lot'then ah.own[g][K]={k='lot',b='bld',bk=13,c=v(z.c or 0,20)}end end
ah.touch()return true
end)end
end,
[15]=function(H,b,w,W,a,n,u,ej,er,aA,bE,v,L,t,G,bg,dy,eZ)
return function(g,h,p)local f=a.person
if f.cash<p then return false,b('¯  ')..a.dollars(p-f.cash)..'.'end
if t()-ej(g,h)<60 then return false,b('ıdﬂCƒDZABÒG¿~ÊMC≈Ë=˘.')end
if(h.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return H.tx(function()local aH,au=bg(g,h),w.need(g,h)
h.n=(h.n or 0)+1
if not eZ(g,h)then
bE(g,h,0);dy(g,h)W.addFame(g,-5)if u(100)<=20+w.law(g)*5 then
a.EduLaw.openCase(g,b('¿'),G(L(p,400)/2),15,7)w.msg=aA(h)and aH..b('*LÃM N@UAFAK«G¿u«CDABT—Ñ^G˝UAÒÔŸFÙL’R+Sˆ.')
or aH..b('RN›]Àr DY^Gı~MËZ˘uLG˝UA·JpIPdFﬁÙL’R+Sˆ.')else w.msg=aH..b('WXMÎuÒFK^Îdf˚ÏLMG–ò@ÒIsHC“hDeŒ¸.')end
a.log(aA(h)and b('¿˘')or b('–ú—ç'),b('ı«ÀRCoŸ.'))return true
end
if p<au then
bE(g,h,1)if h.n>=4 or p<au*0.2 and h.n>=2 then
dy(g,h)w.msg=aH..b('PD¡f˚–úWPjAO Ó¡]Ct¸G¿≈Ë=˘WˆBC…~M.')
else
h.say=p<au*0.35 and b('˚–≠w∆? –ØRCˆÙ¸G˜BœEyS.')or p<au*0.7 and b('˚–Ø*EG–ìViMCHF[]EH¸.')
or b('˚¿AOJG–ïˇ¡Ù”-”IH¸.')end
return true
end
f.cash=f.cash-p
bE(g,h,1)if h.k=='plot'then w.take(g,h.i,p)elseif h.k=='permit'then w.perm[w.key(g,h.f,h.b)]={t=t()+180,d=h.d};if w.app and w.app.c==g then w.app=nil end
elseif h.k=='case'then a.EduLaw.legalCase=nil
elseif h.k=='roof'then w.roof[g]={e=w.epoch(g),t=t()+180}elseif aA(h)then local _=a.Street.get();_.cop[g]=w.chiefEra(g);local T=n.Cities()[g].country;_.heat[T]=v(0,(_.heat[T]or 0)-20)end
w.trail[#w.trail+1]={c=g,s=p,r=er(g,h,p),w=12,h=aA(h)and 1 or nil}w.msg=aH..(h.k=='plot'and b('W&N“≈Àf˚–óÍ&Cz» zŒG˝Fœ~¸G–£DÈPFJCSEBK^.')
or h.k=='permit'and b(' DM*»…f˚–≠Y⁄PR¡Œ ≈T¸G–†UCDNr~.')or h.k=='roof'and b(' pNÎTCeB≈ÈqNPR¡f˚–óÃI¡WK]¸G¿Y~BqN.')
or aA(h)and b('›‡¡›uÒPW—ÑFBA T◊G–ë’ V uPM‹OEG–¢LIuÒRU TˆR+Sˆf')..a.dollars(w.chiefFee(g))..'.'
or b(' ŸDN*ÀqHN ¡P ToG˚˛CS? ¯CRT⁄ES¸.'))a.log(aA(h)and b('¿˘')or b('–ú—ç'),(aA(h)and b('€@⁄ViZpIRJ&^rŸ˘f')or b('€@⁄ViZpIË—çHf'))..a.dollars(p)..'.')
return true
end)end
end,
[16]=function(H,b,w,W,ah,a,n,O,aA,ez,v,bg)
return function()local g,h,f=n.S(a.hero),w.deal,a.person
if not g or not h or W.mayorCid==g and not aA(h)or h.k=='case'and not a.EduLaw.legalCase and not w.msg then a.screen=g and'place'or'map';return end
local q=n.Cities()[g]local bX=h.back or h.k=='plot'and'town'or h.k=='permit'and'permit'or'place'a.header(b('–†ViÕ’WNS'),n.title(q))local aH,e=bg(g,h),ez(g,h)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=aH,cid=g,craftId=aA(h)and 24 or 16,slot=aA(h)and 71 or 70},nil)
a.bold(136,78,(aA(h)and b('¯J&rŸ˘A')or b('–ú—ç '))..aH,334,20)a.text(136,108,e==nil and b('–ëL¡ ŸFƒRC[N')or e and b('–ìVi«FL¡G–ò@ DHM')or b('–ìVi«F√ŒG˝Cy]'),334,17)
a.text(136,134,b('¿iÈP DOf')..w.lawWord(g),334,17)a.text(136,160,b('ı‹eC')..q.d.safe..'/10 ¬∑ '..b('  ')..a.dollars(f.cash),334,17)if w.msg then
local d=a.wrap(w.msg,216,444,27)
a.btn(8,v(380,d+24),464,68,b('˝'),function()w.msg,w.deal=nil,nil;a.screen=h.k=='permit'and not h.back and'business'or bX end)a.bottom(function()w.msg,w.deal=nil,nil;a.screen=bX end)return
end
if aA(h)and w.paid(g)then
a.wrap(b('˚ı¡WK]FeWMG–êP MFM¸G˛ˆR+Sˆﬂ~M ')..a.dollars(w.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b('¿L√»QM'),function()H.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bX));return
end
local bn=h.k=='plot'and b('¯UﬂDÈ ˘S^FKW]f')..ah.nameOf(g,h.i)or h.k=='case'and b('¯ﬁsÂISf')..a.lower(a.EduLaw.legalCase.charge)
or h.k=='permit'and b('¯ﬁOUf')..w.title(h.f,h.b)or h.k=='roof'and(w.roofed(g)and b('˙ﬂCzÂ NPdFˇ¡@f')..w.roofed(g)..b('G–úÊﬁ‰M')or b('¿DIK~B…jNPRsuŒ@S'))
or b('¿DIKŸ˘WXMP@≈ˆ DeÔfCy‡ƒFUCH')local d=a.wrap(h.say or bn..'.',208,444,24,3)local j,C=a.Odds.guess(w.need(g,h),g*83+(aA(h)and 1 or 2))
d=a.wrap(j and e~=false and b('¿- tF^ÙSVÀRﬁ')..a.dollars(j)..b('‚Äì')..a.dollars(C)..'.'or b('˜ÁEu NF√]G˙& QM y]EuÒF≈ËJEA.'),v(d+4,262),444,21,2)
local function ap(aX)return function()local X,k=aX();if not X then a.err=k or b('˜ .')end end end
d=v(d+6,312)if e==nil then a.btn(8,d,464,52,b('˜[JBO»¬∑ 2ÙF$5'),ap(function()return w.ask(g,h)end))end
h.sum=O(h.sum or 50,5,v(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(h.sum),448,30,true)local aa=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for K=0,2 do local p=aa*({1,5,20})[K+1]a.btn(8+K*156,428,152,50,'+'..p,function()h.sum=h.sum+p end)
a.btn(8+K*156,482,152,50,'-'..p,function()h.sum=v(5,h.sum-p)end)end
a.btn(8,540,464,64,b('¿YÊ÷›uÒ ')..a.dollars(h.sum),function()if(h.n or 0)>0 then ap(function()return w.offer(g,h,h.sum)end)();return end
a.confirm(b('˝»«À?'),a.dollars(h.sum)..b('G–ß√ŒhXTNqÊNr»KŸ˘ˆG˛wL¡FSNP¡WOFﬁˇ¡“A=˘B—çwÊNPf⁄B.'),ap(function()return w.offer(g,h,h.sum)end),b('˝'))
end)a.wrap(b('–©+ÂhuÒrNqNftÕÁCJFtËUCYˆG˜RVÙSV^P ToNC¡Ro»sV.'),612,444,21,4)
a.bottom(a.go(bX))end
end,
[17]=function(W,d3,ah,a,n,O,v,L,G)
return function(g,P,C,s,ct)local q=n.Cities()[g]local c,p=q.class or 1,ah.districts(q)local bt,dc=s==1 and p>1,s==p and p>1 or p==1
local bx=q.d or{}local eL=(bx.poor or 0)/v(1,bx.pop or 1)
local ex=(bx.seek or 0)/v(1,(bx.seek or 0)+(bx.work or 0))local ac={}local function x(ad,bJ,bz)ad=G(ad);if ad~=0 then ac[#ac+1]={ad,bJ,bz}end;return ad end
local i=62
i=i+x(-d3[C]*(P==3 and 6 or 11)*(bt and 1.7 or dc and 0.6 or 1)*(ct and 0.4 or 1),'–¥—ã–º –∏ –≥—Ä–æ—Ö–æ—Ç','smoke and noise')
i=i+x(-(c-1)*(bt and 13 or dc and 2 or 6),bt and'—Ü–µ–Ω—Ç—Ä –±–æ–≥–∞—Ç–æ–≥–æ –≥–æ—Ä–æ–¥–∞'or'–≥–æ—Ä–æ–¥ –Ω–µ–±–µ–¥–Ω—ã–π',bt and'the centre of a rich town'or'the town is not poor')i=i+x(L(26,eL*45),'–≥–æ—Ä–æ–¥—É –Ω—É–∂–Ω—ã –¥–µ–Ω—å–≥–∏','the town needs money')i=i+x(L(24,ex*170),'–ª—é–¥—è–º –Ω—É–∂–Ω–∞ —Ä–∞–±–æ—Ç–∞','people need jobs')
local cN=a.Ward.info(g,s).wealth
if p>1 then i=i+x((5-cN)*2,cN>5 and'—Ä–∞–π–æ–Ω –±–æ–≥–∞—Ç—ã–π'or'—Ä–∞–π–æ–Ω –±–µ–¥–Ω—ã–π',cN>5 and'a rich district'or'a poor district')end
if bt and c>=2 then i=i+x(-10,'–∂–∏—Ç–µ–ª–∏ —Ü–µ–Ω—Ç—Ä–∞ –Ω–∞–ø–∏—à—É—Ç –∂–∞–ª–æ–±—É','the centre will complain')end
i=i+x(L(8,W.getFame(g)/8),'–≤–∞—Å –∑–¥–µ—Å—å –∑–Ω–∞—é—Ç','you are known here')if a.person.traits and a.person.traits.record then i=i+x(-12,'—É –≤–∞—Å —Å—É–¥–∏–º–æ—Å—Ç—å','you have a record')end
table.sort(ac,function(l,d)return math.abs(l[1])>math.abs(d[1])end)return O(i,2,97),ac
end
end,
[18]=function(H,b,w,a,u,t)
return function(g,P,C,s,ct)local f,p=a.person,w.fee(g)if w.app then return false,b('˙ÔÕﬂCOQz ˆ.')end
local e=w.key(g,P,C)if(w.deny[e..':'..s]or 0)>t()then return false,b('–óÃICXÓJG˜VBL’ ')..(w.deny[e..':'..s]-t())..b('@.FZA≈hOu.')end
if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(60)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
w.app={c=g,f=P,b=C,d=s,k=ct and 1 or nil,t=t()+6+u(9)}a.log(b('–ë'),b('¿~◊E‰Uf')..w.title(P,C)..'.')return true
end)end
end,
[19]=function(b,w,a,u,t)
return function()local j=w.app
if not j then return end
w.app=nil
local e=w.key(j.c,j.f,j.b)local c,ac=w.chance(j.c,j.f,j.b,j.d,j.k)local i
if u(100)<=c then w.perm[e]={t=t()+180,d=j.d,k=j.k};i=b('–†UCKUf')..w.title(j.f,j.b)..b('G˝DNr~.')
else
w.deny[e..':'..j.d]=t()+60
local M;for Y,l in ipairs(ac)do if l[1]<0 then M=b(l[2],l[3]);break end end
i=b('˙: ')..w.title(j.f,j.b)..(M and b('G¿z[f')..M or'')..'.'end
a.log(b('–ë'),i)return i
end
end,
[20]=function(al,b,w,a)
return function(g,P,C)local l=w.granted(g,P,C)if not l then return false,b('¯ﬁOUCeÍ.')end
local cw=l.k and w.filterCost(P)or 0
if a.person.cash<al.FORMATS[P][4]+al.start(P)+cw then return false,b('¯ ')..a.dollars(al.FORMATS[P][4]+al.start(P)+cw)..'.'end
local X,z=al.openNew(g,P,al.start(P),nil,false,C)if not X then return false,z end
a.person.cash=a.person.cash-cw
w.perm[w.key(g,P,C)]=nil
w.settle(al.firms[#al.firms],l)return true
end
end,
[21]=function(H,al,b,w,W,ah,a,n,O,J,v,L,t)
return function()local g,h=n.S(a.hero),w.pick
local q=g and n.Cities()[g]if not q or q.ghost or not h then a.screen='business';return end
local p=ah.districts(q)h.d=O(h.d or p,1,p)local aV=al.chosenBranch or 1
a.header(b('–†UC∆‰~Dÿ'),w.title(h.f,aV))local j=w.app
if j then
a.wrap(b('˛^p OQz Nf')..w.title(j.f,j.b)..', '..n.title(n.Cities()[j.c])..b('G˙N@hL’ ')..v(1,j.t-t())..'.',90,444,28)
if j.c==g and W.mayorCid~=g then a.btn(8,230,464,62,b('¿⁄Vi÷Ë—çH'),function()w.go({k='permit',f=j.f,b=j.b,d=j.d})end)end
a.btn(8,304,464,62,b('˙»‰U'),function()H.tx(function()w.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local l=w.granted(g,h.f,aV)if l then
a.wrap(b('–†UC√f')..a.Ward.name(g,l.d or 1)..b(', ˇ¡  ')..l.t-t()..b('G˝SEXHN=P —ç^ OuFDÈrRœEeﬂCX¡.')..(l.k and b(' ¿ECÔŒ —ÑZÂfˇ¡ ')..a.dollars(w.filterCost(h.f))..'.'or''),90,444,27)
local dd=al.FORMATS[h.f][4]+al.start(h.f)+(l.k and w.filterCost(h.f)or 0)a.btn(8,260,464,70,b('˙ ¬∑ ')..a.dollars(al.FORMATS[h.f][4]+al.start(h.f)+(l.k and w.filterCost(h.f)or 0)),function()if a.person.cash<dd then al.credit(dd,a.upper(w.title(h.f,aV)),function()return w.open(g,h.f,aV)end);return end
local X,k=w.open(g,h.f,aV)if X then a.screen='business';a.filter=1;a.navFilter=true else a.err=k end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('–ì '),448,20)local x=J(464/p)for e=1,p do
a.btn(8+(e-1)*x,102,x-4,54,p==1 and b('–£ ')or a.Ward.name(g,e),function()h.d=e end)
if e==h.d then a.ink(14+(e-1)*x,148,x-16,5)end
end
a.btn(8,166,464,54,(h.k and'‚óè 'or'‚óã ')..b('¿·÷—ÑZÂ„ ')..a.dollars(w.filterCost(h.f)),function()h.k=not h.k end)local c,ac=w.chance(g,h.f,aV,h.d,h.k)a.bar(236,b('–®'),c,100)
local d=280
for e=1,L(5,#ac)do a.bold(16,d,(ac[e][1]>0 and'+'or'')..ac[e][1],60,19);a.text(80,d,b(ac[e][2],ac[e][3]),384,19);d=d+28 end
d=432
local function ap(aX)return function()local X,k=aX();if not X then a.err=k or b('˜ .')end end end
a.btn(8,d,464,62,b('¿~»‰UC¬∑ 1ÙF')..a.dollars(w.fee(g)),ap(function()return w.file(g,h.f,aV,h.d,h.k)end))if W.mayorCid==g then
a.btn(8,d+72,464,62,b('¿~p»j^W'),function()
a.confirm(b('¿~p»j^W?'),b('–ëDHFﬁeﬂMFTË—çPÍ¡ÕAG–£¡ ~yUFA—çËÊN s«= .'),function()w.sign(g,h.f,aV,h.d)end,b('¿'))
end)else a.btn(8,d+72,464,62,b('¿⁄Vi÷Ë—çH'),function()w.go({k='permit',f=h.f,b=aV,d=h.d})end)end
a.wrap(b('˙N*z¡ÙL’ ~Ô-C+SG¿‘CXÓBÊﬁƒOI≈hOu ZA≈ˆ XOFBÃIK‰V»VBL’@B=˘.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[22]=function(H,b,B,w,W,d6,y,a,v)
return function()local D=w.office()if not D then a.screen='deals';return end
local g=D=='mayor'and W.mayorCid or w.clerk().cid
a.header(b('˛  '),D=='mayor'and b(' —ç')or w.clerk().posTitle)local d=78
for Y,i in ipairs(d6)do
a.card(8,d,464,124,function()H.tx(function()w.st=i[1];return true end)end)if w.st==i[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(w.st==i[1]and'‚óè 'or'‚óã ')..y(i[2])..(i[1]=='take'and' ¬∑ +'..a.dollars(w.income(g))..b('/')or''),430,21)a.wrap(y(i[3]),d+42,432,23,3)d=d+134
end
local s=D=='mayor'and B.susp or w.dirt
a.bar(d+6,b('˜'),s,100)a.wrap((w.st=='honest'and D=='clerk'and b('˝EzA+Sf')..v(1,12-w.honor)..'. 'or'')
..b('¿iÈP DOf')..w.lawWord(g)..b('G–ßt u DHFtÕDC[~«W+.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[23]=function(aK,H,o,at,b,y,a,n,u,bl,v,t)
return function(e)local f,g=a.person,n.S(a.hero)local z,E=o.find(f,e)if not z or not g then return false end
if bl(z)then return false,b('–õUCˇ¡@DN.')end
local _,aP=at.localClinicState(g)if _~='open'then return false,aP end
local p=o.price(e,z.s)if f.cash<p then return false,b('¯ ')..a.dollars(p)..'.'end
if not a.Week.spend(240)then return false,a.err end
return H.tx(function()f.cash=f.cash-p
local c6,ew,eh=o.odds(e,z.s)local M=u(100)if M<=eh then o.die(e,b('˙L˘ BAdG–•≈WSJP¡Fw⁄.'));return true end
if aK[e][5]then f.energy=v(5,f.energy-40)end
local h=u(100)if h<=c6 then table.remove(f.ail,E);o.msg=y(aK[e][1])..b(': .')elseif h<=c6+ew then z.h=t()+182;z.s=v(1,z.s-1);o.msg=y(aK[e][1])..b('fY’IM‡G–ßL’r~BUC[EKiM.')
else z.f=t();o.msg=y(aK[e][1])..b(':RCK⁄G–úÊﬁK‰V»ˇ¡ O.')end
a.log(b('–ë˘'),o.msg)return true
end)end
end,
[24]=function(H,o,at,b,a,n,t)
return function()
local f,g=a.person,n.S(a.hero)if not g then return false,b('ıOA√IÁE‹eÍ.')end
local _,aP=at.localClinicState(g)if _~='open'then return false,aP end
if f.cash<8 then return false,b('˙  $8.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-8;f.exam=t()local p=0
for Y,z in ipairs(f.ail or{})do if not z.v then p=p+1;z.v=1 end end
o.msg=p>0 and b('ıORZ=q-wspJG¯AY’FEXePRCJ.')or b('ıOrJFKDJqÓJf˚–ì~U¸G¯V⁄E…[Ÿ.')
return true
end)end
end,
[25]=function(H,o,at,b,a,n,v)
return function()
local f,g=a.person,n.S(a.hero)local h=f.inj
if not h or h.c then return false,b('–¢OﬂCQ.')end
if not g then return false,b('ıOA√IÁE‹eÍ.')end
local _,aP=at.localClinicState(g)
if _~='open'then return false,aP end
if f.cash<12 then return false,b('¯ $12.')end
if not a.Week.spend(120)then return false,a.err end
return H.tx(function()f.cash=f.cash-12;h.c=1;h.w=v(1,math.ceil(h.w*0.6));o.msg=b('¯JÊZAqoGÏ¡ÕDCA’ ‘ÊU.');return true end)
end
end,
[26]=function(aK,o,b,y,a,n,bl,L)
return function(f)local ac,i={},0
local function x(p,bJ,bz)if p>=0.1 then i=i+p;ac[#ac+1]={p,b(bJ,bz)}end end
x(o.ageRisk(f),'–≤–æ–∑—Ä–∞—Å—Ç','age')
for Y,z in ipairs(f.ail or{})do
if z.v or z.s>=2 then local s=aK[z.k];if s[3]>0 and not bl(z)then x(z.s==3 and L(90,s[3]*40)or z.s==2 and s[3]*9 or s[3]*2.5,a.lower(y(s[1])),a.lower(y(s[1])))end end
end
local K,q=a.Jobs and a.Jobs.current,n.city(a.hero)if K and(K.load or 1)>=2 then x((K.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'–æ–ø–∞—Å–Ω–∞—è —Ä–∞–±–æ—Ç–∞','dangerous work')end
if(f.health or 80)<40 then x((40-f.health)*0.8,'—Å–ª–∞–±–æ–µ –∑–¥–æ—Ä–æ–≤—å–µ','poor health')end
if(f.illness or 0)>=2 then x(f.illness*12,'—Ç—è–∂—ë–ª–∞—è –±–æ–ª–µ–∑–Ω—å','a serious illness')end
if(f.satiety or 60)<20 then x(15,'–≥–æ–ª–æ–¥','hunger')end
if f.housing=='none'and not f.tent then x(4,'–Ω–æ—á—ë–≤–∫–∏ –Ω–∞ —É–ª–∏—Ü–µ','nights in the open')end
if q and q.d and q.d.safe and q.d.safe<=4 then x((5-q.d.safe)*0.22,'–æ–ø–∞—Å–Ω—ã–π –≥–æ—Ä–æ–¥','a dangerous town')end
x(0.6,'—Å–ª—É—á–∞–π','chance')table.sort(ac,function(l,d)return l[1]>d[1]end)return L(99,i),ac
end
end,
[27]=function(aK,o,V,dO,b,d5,y,a,n,bl,L,t,G)
return function()local f=a.person
local M,ac=o.risk(f)a.header(b('–ó'),a.years(V.age(f))..b('„*+S e ')..V.healthCap(f))a.bar(76,b('–ó'),f.health,100)a.bold(16,108,b('–†pﬂLNIB~f')..(M<1 and'<1'or tostring(G(M)))..'%',448,22)
local i=''for e=1,L(4,#ac)do i=i..(e>1 and', 'or'')..ac[e][2]..' '..(ac[e][1]<1 and'<1'or tostring(G(ac[e][1])))end
local d=a.wrap(b('–òÙœE‡ N=f')..i..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function ap(aX)return function()local X,k=aX();if not X then a.err=k or b('˜ .')else a.err=o.msg end;o.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,V.illName(f.illness),420,19);a.text(18,d+32,b('‰DBZA:PO ZATDÿ'),420,16);a.bold(446,d+12,'‚Ä∫',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,y(dO[f.inj.k][1]),300,19);a.text(18,d+32,b('s¡ÙL’R+Sf')..f.inj.w..(f.inj.c and b(' ¬∑ ')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b('–ì ¬∑ $12'),ap(o.heal))end
d=d+64
end
if a.Maim and n.S(a.hero)then local bQ=a.Maim.rows(f,d);if o.msg then a.err=o.msg;o.msg=nil end;d=bQ end
local bg=0
for Y,z in ipairs(f.ail or{})do
if(z.v or z.s>=2)and d<540 then
bg=bg+1
a.card(8,d,464,58);a.bold(18,d+6,y(aK[z.k][1])..' ¬∑ '..y(d5[z.s]),320,18)
a.text(18,d+32,bl(z)and b('M‡Fˇ¡@f')..z.h-t()or y(aK[z.k][2]),320,16)if not bl(z)then
a.btn(344,d+6,122,46,b('–õ'),function()local c,N,s=o.odds(z.k,z.s)a.confirm(y(aK[z.k][1]),a.upper(y(aK[z.k][6]))..', '..a.dollars(o.price(z.k,z.s))..b('G€MWVtf')..c..b('%F”NÎK~f')..L(100-c,N)..'%'..(s>0 and b('G–†pﬂLNI∆DYf')..s..'%'or'')..'.',ap(function()return o.treat(z.k)end),b('–õ'))
end)end
d=d+64
end
end
if bg==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b('€RœE…DNG–≠weFﬁXiCY’A[JBYQfOP‹~ DM*HA‘X.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b('˙X„ 2ÙF$8'),ap(o.exam))a.btn(244,610,228,62,b('–ë˘'),a.go('clinic'))if f.exam then a.text(16,582,b('¿‘+&h‘X@Rsf')..t()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[28]=function(a,n,aS,v,G)
return function(g,k)
local q,ar=n.Cities()[g],{}if k=='plane'then
local cW,bQ=n.xy(q.cells[1])for U,c in ipairs(n.Cities())do if U~=g and not c.ghost and(c.air or c.class>=3)then
local dE,dF=n.xy(c.cells[1]);local s=v(aS(cW-dE),aS(bQ-dF));local af={}for e=0,s do af[e+1]=1+G(cW+(dE-cW)*e/s)+G(bQ+(dF-bQ)*e/s)*a.cols end
if s>=4 then ar[#ar+1]={U,s,af}end
end end
else
local az,h,e,by={},{},1,{}for Y,c in ipairs(q.cells)do az[c]=0;by[c]=0;h[#h+1]=c end
if q.stop and not az[q.stop]then az[q.stop]=0;by[q.stop]=0;h[#h+1]=q.stop end
local dw={[g]=true}while e<=#h do
local E=h[e];e=e+1
local i=n.S(E)if i and not dw[i]and not n.Cities()[i].ghost and(k~='train'or n.Cities()[i].station)then
dw[i]=true
local af,j={},E
while j and j~=0 do table.insert(af,1,j);j=az[j]end
if#af>=3 then ar[#ar+1]={i,#af-1,af}end
end
if by[E]<60 then for s=1,6 do
local K=n.near(E,s)if K and not az[K]and(k=='train'and n.railed(E,K)or k~='train'and n.road(E,K))then az[K]=E;by[K]=by[E]+1;h[#h+1]=K end
end end
end
end
table.sort(ar,function(j,C)if j[2]~=C[2]then return j[2]<C[2]end;return j[1]<C[1]end)
return ar
end
end,
[29]=function(bo,ag,F,a,J,v,L,t,eI,G,e3)
return function()local K,k=ag.current,F.mode()if not k then return{}end
local aF=K.cid..':'..t()..':'..k..F.n
if F.day and F.day.k==aF then return F.day.l end
local ax,as=e3(K.cid,k),{}local ep=k=='call'and 9 or({14,22,34,99})[F.grade()]*(k=='plane'and 2 or 1)while#ax>2 and ax[#ax][2]>ep do ax[#ax]=nil end
for e=1,L(3,#ax)do
local j,C=J((e-1)*#ax/L(3,#ax))+1,J(e*#ax/L(3,#ax))
local x=ax[j+a.roll(K.cid*7+e,t()+F.n,C-j+1)-1]local N=v(1,G(x[2]*eI(k)))as[e]={to=x[1],d=x[2],path=x[3],h=N,pay=v(3,G(K.weeklyPay*((k=='call'and 0.06 or 0.1)+N*0.016))),g=a.roll(K.cid+e,t()+5,#bo)}end
F.day={k=aF,l=as}return as
end
end,
[30]=function(a,n,J)
return function(c)local j,C=c.path,c.n
local az,a_=J((c.i-1)*(#j-1)/C)+1,J(c.i*(#j-1)/C)+1
local i={a=az,b=a_,hill=0,wood=0,water=0}for e=az+1,a_ do
local N=j[e]if N<=a.totalHex and N>=1 then
if n.W(N)then i.water=i.water+1 elseif n.T(N)==3 then i.hill=i.hill+1 elseif n.B(N)==1 then i.wood=i.wood+1 end
if e>1 and n.stream(j[e-1],N)then i.river=true end
local q=n.S(N);if q and e<#j and q~=c.h and q~=c.to and not n.Cities()[q].ghost then i.town=q end
end
end
i.night=(c.clock%24)>=21 or c.clock%24<5
return i
end
end,
[31]=function(H,ag,b,F,a,n,O,u,L,t,G,cR,bP)
return function(D)local K,f=ag.current,a.person
if F.cur then return false end
if F.mode()=='call'and t()<(F.rest or 0)then a.err=b('¯VPVÕNÙL’@f')..F.rest-t()..'.';return false end
if n.S(a.hero)~=K.cid then a.err=b('–†R[N=P‹eCOX.');return false end
if f.energy<45 then a.err=b('–óB≈IDRCTˆ:Rﬁ45Õ~HD.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b('ıORCƒDZPdP .');return false end
if K.lastShiftDay==t()or(a.hour or 8)>12 then a.err=b('˜œ~r]G–†ﬂ~« ”H.');return false end
return H.tx(function()local c={m=F.mode(),h=K.cid,to=D.to,path=D.path,d=D.d,hrs=D.h,pay=D.pay,g=D.g,n=#D.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local de=c.m=='call'and O(G(D.d/2),2,4)or O(G(D.d/3),3,6)if c.m=='plane'then c.n=de else c.q=L(1,de/c.n)end
if c.m=='call'then F.rest=t()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+u(14)elseif c.m=='plane'then c.pax=4+u(a.year<1950 and 8 or 40)end
F.cur=c;K.lastShiftDay=t();cR(c);bP(c);a.screen='run'return true
end)end
end,
[32]=function(V,ag,F,a,O,u,v)
return function(c,ai)local f=a.person
c.late=c.late+(ai.t or 0);c.load=O(c.load+(ai.l or 0),0,100);c.z=c.z+(ai.z or 0);c.fuel=O(c.fuel+(ai.fu or 0),0,100)c.used=c.used+v(0,ai.t or 0);c.clock=c.clock+(ai.t or 0)/60
f.cash=f.cash+(ai.c or 0);f.mood=O((f.mood or 60)+(ai.m or 0),0,100)
if ai.f and a.Politics then a.Politics.addFame(c.h,ai.f)end
if ai.k then V.gainCraft(f,ag.current and ag.current.craftId or 19,ai.k)end
if ai.r and u(100)<=ai.r then F.crash(c)end
end
end,
[33]=function(V,ag,bj,a,O,v,G,bL)
return function(c,e)local i,K=bL(c),ag.current
local M
if c.m=='plane'then M=e==1 and 3+i.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local du=c.m=='train'and 0.5 or 1
M=5+i.hill*4+(i.river and 2 or 0)+(i.night and 5 or 0)+(bj.ADD[c.wx]+(c.wx==5 and(i.hill>0 or i.river)and 8 or 0))*du
M=M*({0.35,1,1.4+(bj.FAST[c.wx]-1.4)*du})[e]end
M=M*(1+v(0,c.z-40)/50)*(1.15-V.craftLevel(a.person,K and K.craftId or 19)/160)
return O(G(M*(c.q or 1)),1,85)end
end,
[34]=function(H,ch,b,F,y,eb,a,n,O,u,bb,v,L,G,bL,bP)
return function(e)local c=F.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b('˜[JBKoMCo.');return false end
return H.tx(function()local i,f=bL(c),a.person
local h=c.q or 1;c.sp=e
local k,eN=F.minutes(c,e),F.risk(c,e)c.msg=nil
c.late=c.late+k-(c.q and c.hrs*60/c.n*1.04 or G(c.hrs*60/c.n*1.04));c.used=c.used+k;c.clock=c.clock+k/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*h)+(i.night and 5*h or 0)if c.m=='plane'then c.fuel=c.fuel-G(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*h-L(12,i.hill*5*h)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b('¿ﬂJF·PDJG¿YdBK&ÚÍUÛ')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or G(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=v(0,c.load-40);c.used=c.used+90;c.msg=b('–ëADG˜SA∆ƒuF@ D⁄jG–ëUo*z’A∆SœÛ')
else c.late=c.late+40;c.used=c.used+40;c.msg=b('–ëUo›uZ=G˜eËo” A T&DH@ELAAyO].')end
end
if u(100)<=eN then
local be=u(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and u(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..y(eb[c.m][be])bb(c,12+u(18));c.load=v(0,c.load-5-u(14))if u(100)<=7 then F.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and i.town and not c.q then local p=u(9)-4;c.pax=O(c.pax+p,2,40)end
if c.q and c.m=='bus'and F.here(c)and c.stop~=c.i and not(c.i>1 and n.S(c.path[c.i+1])==n.S(c.path[c.i]))then
c.load=v(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b('˙D◊VÀ*HJG–¢HCXSAƒAALIOÓ ˆ y —ç^P.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=u(3),s=u(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=u(4),g=1}else F.arrive()end
return true
end
bP(c)local q=c.q and F.here(c)if q and q~=c.seen then c.seen=q;c.msg=(c.msg and c.msg..' 'or'')..b('€P—äÚ‹e ')..n.title(n.Cities()[q])..(c.m=='train'and'.'or b('G–óÃI√IsOT.'))end
if not c.broken and u(100)<=55*h then
local ax=#ch[c.m];local z=u(ax);if z==c.last then z=z%ax+1 end
c.ev=z;c.last=z
end
return true
end)end
end,
[35]=function(H,b,F,a,O,u,es,v,L)
return function()local c=F.cur
if not c or c.ev or c.fin then return false end
local q=c.q and F.here(c)if c.z<10 and not(q and c.m=='bus'and c.stop~=c.i)then a.err=b('€ ˇ¡RCDJFAƒ~÷ÃI^.');return false end
return H.tx(function()c.z=v(0,c.z-22);es(c,{t=q and c.m=='bus'and 8 or 15})c.msg=b('¿·ŸG¯⁄AKZFst &.')if q and c.m=='bus'and c.stop~=c.i then local as,dk=u(5),u(6);c.stop=c.i;c.pax=O(c.pax-as+dk,2,40);c.load=L(100,c.load+6);c.msg=b('˙D◊VTG€Ÿf')..as..b('FÿŸf')..dk..'.'end
return true
end)end
end,
[36]=function(H,b,F,a,O,u,bb,v,L,G)
return function(e)local c=F.cur;local P=c.fin
local au=O(4-G((P.w+P.s+(P.wx>1 and 2 or 0))/2.4),1,3)return H.tx(function()c.fin=nil
if e==au then c.load=L(100,c.load+6);c.msg=b('ıDÚÒI@ÒG˝ŒhXJÙ√.')elseif e<au then bb(c,8);c.msg=b('–óQiZAOﬁAKA*LHÔÎ‡sﬂ i√O.')
else c.load=v(0,c.load-22);c.msg=b('¿HÚLHÎB [G–ßt~ŒrA^.');if e-au>1 and u(12)==1 then F.crash(c)end end
if a.person.alive then F.arrive()end
return true
end)end
end,
[37]=function(H,b,F,a,u,v,L)
return function(e)local c=F.cur;local P=c.fin
return H.tx(function()if e==5 then
if c.fuel<12 then a.err=b('¯Beh≈RCQMÕU[.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;P.w=u(4);return true
end
c.fin=nil
local dn=(e-P.w)%4
if dn==0 then c.load=L(100,c.load+8);c.msg=b('˜SA‰PNOFFTP›ÃG¿dÂ J.')elseif dn==2 then c.load=v(0,c.load-25);c.msg=b('ıNL“YJPWoG¿Y‘ QZFsiB…QZ.');if u(100)<=5 then F.crash(c)end
else c.load=v(0,c.load-10);c.msg=b('–ëÈVPNLG˜SA∆~ﬁYÃFK^Î≈FK^rVˇJpIAS.')end
if a.person.alive then F.arrive()end
return true
end)end
end,
[38]=function(V,ag,b,dY,F,y,cm,a,n,O,J,v,L,t,G)
return function()local c,K,f=F.cur,ag.current,a.person
local cu=c.back and c.h or c.to
local cC=v(1,G(c.used/60))if c.q and c.plan then c.late=G(c.used-c.plan)end
if K then K.leaveUntil=t()+J(cC/12)+6 end
f.energy=v(8,f.energy-G(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=G(c.late);c.load=G(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b('¯Bu]hJZAKŒh.')end end
F.quiet=true
local X=cm.ride(cC,'ride',n.Cities()[cu].cells[1])F.quiet=nil
if not X or not f.alive then F.cur=nil;return end
F.km=F.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bD,m=c.late+(c.out or 0),3
if bD>10 then m=m-1 end;if bD>45 then m=m-1 end;if bD>120 then m=m-1 end;if c.load<75 then m=m-1 end;if c.load<45 then m=m-1 end
if c.m=='call'then m=c.stars and v(0,c.stars-(m<2 and 1 or 0))or 0 end
m=v(0,m)local aB=G(c.pay*({0.2,0.6,1,1.35})[m+1])F.n=F.n+1;F.best=v(F.best,c.d*10)f.cash=f.cash+aB
local i=({b('–†PSÕÈ^.'),b('˝JFA‡].'),b('–• .'),b('–† T*EXj.')})[m+1]
i=i..' '..(bD>5 and b('˙KÍ&Fo”f')..bD or b('ı'))..'. '..y(dY[c.m])..': '..c.load..'%. '..b('–† ')..a.dollars(aB)..'.'if K then
K.leaveUntil=0;K.shiftsDone=L(6,(K.shiftsDone or 0)+O(G(cC*2/8),1,4));K.lastShiftDay=t()
local aJ=1+m;V.gainCraft(f,K.craftId or 19,aJ);i=i..' '..V.craftName(K.craftId or 19)..' +'..aJ..'.'end
if F.n%6==0 and F.n<=18 then i=i..b(' ıj@VLZArJÛ')end
a.log(b('–†'),n.title(n.Cities()[c.to])..'. '..i)
F.cur=nil;F.last=(c.msg and c.msg..' 'or'')..i
a.Items.syncHousing();a.screen='run'end
end,
[39]=function(H,b,F,a,u,v,cR,bP)
return function()local c,f=F.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b('˜[JBƒMÃ:Rﬁ30Õ~HD.');return false end
if(a.hour or 8)>16 then a.err=b('¯B]IRCƒD«G–£H.');return false end
return H.tx(function()local h={};for e=#c.path,1,-1 do h[#h+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=h,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and v(0,c.late)or nil;cR(c)if c.pax then c.pax=5+u(16)end
bP(c);a.screen='run'return true
end)end
end,
[40]=function(bj,a,n,J,v,L)
return function(c)local eF=a.oy;a.oy=0
local an=c.at and#c.path or L(#c.path,J((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dt=n.travel(c.path,an,c.m=='plane')local l,d=dt(c.path[an])if c.m=='plane'then
local aa,ad=dt(c.path[#c.path]);local s=v(1,((aa-l)^2+(ad-d)^2)^0.5)for e=34,L(s,420),22 do local j,C=l+(aa-l)*e/s,d+(ad-d)*e/s;local z,P=j+(aa-l)*12/s,C+(ad-d)*12/s
if j>2 and j<478 and z>2 and z<478 and C>90 and C<425 then for h=-1,1 do a.line(j,C+h,z,P+h)end end end
end
if c.wx and not c.at then bj.paint(c.q and c.wx or c.wx,86,428)end
a.cut(l-30,d-21,60,36);a.box(l-30,d-21,60,36);a.box(l-29,d-20,58,34);a.pic(c.m,l,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=eF
end
end,
[41]=function(H,dK,bo,ch,dN,ag,b,F,d1,d4,bj,y,a,n,ec,aS,c5,J,cz,bb,v,G,eP,bL)
return function()local c,K=F.cur,ag.current
if not c then
local k=F.mode()if not k then a.screen='jobs';return end
a.header(k=='call'and b('ı  ˆ')or b('–†'),b('ƒ~« ”H„ V ')..F.n..b(',  ')..F.km)local d=80
if F.last then d=a.wrap(F.last,d,444,24,7)+12 end
local ar=F.offers()if#ar==0 then a.wrap(k=='plane'and b('˝≈ —çHHVrÌN.')or b('˙ˆBÀBQ:RA~o‹eRCsW —ç.'),d,444,26)end
for e,D in ipairs(ar)do
a.card(8,d,464,96,function()F.last=nil;F.start(D)end)a.bold(18,d+8,n.title(n.Cities()[D.to]),290,22);a.bold(330,d+8,a.dollars(D.pay),110,22)a.text(18,d+40,D.d*10 ..b('›„P ~Ô DeÔÙdV ')..D.h,430,18)
a.text(18,d+66,k=='call'and y(dK[K.craftId])or k=='lorry'and b(': ')..y(bo[D.g])or k=='train'and b('dW·')or k=='bus'and b(' ·◊VTAEe')or b('dÂqK'),430,17)
a.text(446,d+34,'‚Ä∫',20,24)d=d+104
end
if d<560 then a.wrap(k=='call'and b('˝ePP+¡CjF∆√CSNCÿ¡@SE≈TG€VÕ N OP@=IFXRœEspMqQFA‡ .')or b('ı CƒP+¡Cj:WeDFK~FˆA∆eGıÙ^‹eCÊﬁsLQ=qK«G–óB*Q«WÒ JV◊.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local cu=c.back and c.h or c.to
eP(c)a.header(n.title(n.Cities()[c.back and c.to or c.h])..' - '..n.title(n.Cities()[cu]),c.at and b('')or c5(c)..' ¬∑ '..y(ec[c.wx])..b('„ ·J‘I ')..c.d*10-J(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b('€P‹eC')..n.title(n.Cities()[c.to])..(c.late>5 and b('FKÍ&Co”f')..c.late or b(', '))..'. '..b('¯œ ‡UG–úÊﬁK«F[√÷[^qÒ”=P“UC«A.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b('ı«= BS'),function()if a.person.energy<15 then a.err=b('˜[JBL+M:Rﬁ15Õ~HD.')else H.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b('˙ '),c.todo and function()a.confirm(b('–£QF…pIBS?'),b('ıd JG–óBP’rA…sQ«.'),F.home,b('–£'))end or F.home)
a.btn(244,616,228,62,b('˙XNIe'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local p,db=F.spare(c),c.t0+c.plan/60
a.text(16,418,b('˜ ')..c5({clock=db})..(db>=24 and b(' ')or'')..(p>=0 and b('„ sdËof')or b('„RC Nf'))..aS(p),300,17)
else a.text(16,418,c.late>5 and b('˙ NFof')..G(c.late)or c.late<-5 and b('–†◊C∆of')..-G(c.late)or b('¿EOp&ˆ'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b('ıWJuf')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,y(bo[c.back and c.g%#bo+1 or c.g]),142,17)end
local cQ=c.m=='train'and a.year<1956
cz(16,440,c.m=='lorry'and b('–ì ˘')or c.m=='train'and b('¿')or b('˝VÁŒ'),c.load)cz(246,440,cQ and b('¿')or b('–¢'),cQ and c.st or c.fuel)
cz(16,460,b('–£DJ·'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local z=ch[c.m][c.ev]d=a.wrap(y(z[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,y(z[e+1][1]),function()F.answer(e)end)end
return
end
if c.fin then
local P=c.fin
if c.m=='train'then
d=a.wrap(b('ıL+ALHG˜· ')..y(({{'¡'},{''},{'¡'}})[P.w])..b(',  ')..y(({{''},{''},{''}})[P.s])..b(',  ')..(P.wx>1 and b('')or b(''))..b('G–ßtÕÁCÃq~qtËÈFt OCi«.'),d,444,24,5)+10
for e,p in ipairs({{'–£Wt—ÑOFJT'},{'–£P~T'},{'–£Wj⁄ELH['}})do a.btn(8,594+(e-1)*60,464,56,y(p),function()F.brake(e)end)end
else
d=a.wrap(b('ı&r‘GıNL@N ')..y(d1[P.w])..b('G˜«=*HPNOG˜ ThDeŒ u@NFBA].'),d,444,24,4)+10
d=586
for e,p in ipairs({{'¯‘^ÎÒ'},{'¯BÿDÈ'},{'¯ ˆ'},{'¯ '}})do a.btn(8+(e-1)%2*236,d+J((e-1)/2)*62,228,56,y(p),function()F.land(e)end)end
a.btn(8,d+124,464,54,b('ıeh≈„“ŸE-10'),function()F.land(5)end)
end
return
end
local i=bL(c)local j={}if i.hill>0 then j[#j+1]=b('')end
if i.wood>0 then j[#j+1]=b('')end
if i.water>0 then j[#j+1]=b('')end
if i.river and c.m~='plane'then j[#j+1]=b('')end
if i.night then j[#j+1]=b('')end
if i.town and i.town~=F.here(c)then j[#j+1]=b(' ')..n.title(n.Cities()[i.town])end
if c.q then d=a.wrap(b('¿: ')..bj.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b('ı: ')..(j[1]and table.concat(j,', ')or b('H[@e'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local l=8+(e-1)*156
a.card(l,d,152,96,function()F.go(e)end)a.bold(l+4,d+8,y((c.m=='plane'and dN or d4)[e]),144,20,true)a.text(l+4,d+38,c.m=='plane'and(c.wind[e]>0 and b('NLPWo ')..c.wind[e]or c.wind[e]<0 and b('NLP y ')..-c.wind[e]or b(''))or v(1,G(F.minutes(c,e)))..b(' '),144,16,true)
a.text(l+4,d+66,b(' ')..F.risk(c,e)..'%',144,17,true)end
d=d+104
local x=c.q and 152 or 228
a.btn(8,d,x,56,b('˙D◊VT'),F.halt)if cQ then a.btn(c.q and 164 or 244,d,x,56,b('–£'),function()H.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;bb(c,10);c.load=v(0,c.load-6);c.msg=b('˜iJE‡◊:*ﬂ¡PRFdÂ ZFwzJ.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,x,56,F.here(c)and b('ÏOÌ¬∑ $2')or b('–ó'),F.fill)end
if c.q then a.btn(320,d,152,56,b('˝ '),F.onward)end
a.Rules.mark('run',440,566)end
end,
[42]=function(ao,aT,V,ag,b,y,a,u,v,L,t,G)
return function(aC,e1)local c,f,K=aT.cur,a.person,ag.current
c.stars,c.text=aC,e1
a.Odds.xp(2+aC*3)if c.gig then c.gain=a.Gigs.done(c,aC);return end
local bf=a.Runs and a.Runs.cur
if bf and bf.at and bf.todo then bf.todo,bf.stars=nil,aC end
if#aT.log<4 and(aC==3 and u(2)==1 or aC==0 and u(3)==1)then aT.log[#aT.log+1]={k=c.k,s=aC,d=t()+15+u(40)}end
local i=''aT.n=aT.n+1;if aC==3 then aT.three=aT.three+1 end
if K then
local aB=aC>0 and v(1,G(K.weeklyPay*({0.04,0.09,0.16})[aC]))or 0
if aB>0 then f.cash=f.cash+aB;i=b('˝ ')..a.dollars(aB)..'. 'end
local aJ=({1,1,2,4})[aC+1];V.gainCraft(f,K.craftId or 3,aJ);i=i..V.craftName(K.craftId or 3)..' +'..aJ..'. 'if aC==0 then f.stress=L(100,(f.stress or 0)+8);i=i..b('¯ +8. ')end
if aC==3 then
f.mood=L(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(K.cid,2)end
i=i..b('˙Pd‹Vi«G')if aT.three%5==0 then f.hasRec=true;i=i..b('¯J&RpJPj ^UÍ˘ˆG')end
end
end
c.gain=i
a.log(b('–†'),y(ao[c.k].name)..': '..({b(' '),b('¡'),b(''),b('ˇ')})[aC+1]..'.')end
end,
[43]=function(bS,bT,aS,u,J,cb)
return function(c,bd)c.w,c.h=bd==1 and 4 or 5,bd==3 and 5 or 4
local x,N=c.w,c.h
local ab
for Y=1,60 do
local an,bm,af=1,{[1]=true},{1}
while an~=x*N do
local D={}for s=1,4 do local l,d=(an-1)%x+bS[s],J((an-1)/x)+bT[s];if l>=0 and l<x and d>=0 and d<N and not bm[1+l+d*x]then D[#D+1]=1+l+d*x end end
if#D==0 then break end
an=D[u(#D)];bm[an]=true;af[#af+1]=an
end
if an==x*N and(not ab or aS(#af-(x+N+1))<aS(#ab-(x+N+1)))then ab=af end
end
ab=ab or(function()local h={};for l=1,x do h[l]=l end;for d=2,N do h[#h+1]=d*x end;return h end)()local k={}for E=1,x*N do k[E]=({5,3,3,7,5})[u(5)]end
local function b1(j,C)local z=C-j;return z==1 and 2 or z==-1 and 4 or z==x and 3 or 1 end
for e,E in ipairs(ab)do
local j=e==1 and 4 or b1(E,ab[e-1]);local C=e==#ab and 2 or b1(E,ab[e+1])
k[E]=(1<<(j-1))|(1<<(C-1))end
local au=0
for E=1,x*N do local p=u(4)-1;local e2=k[E];k[E]=cb(e2,p)end
for Y,E in ipairs(ab)do for p=0,3 do local j=k[E];local e=Y;local eG=e==1 and 4 or b1(E,ab[e-1]);local eH=e==#ab and 2 or b1(E,ab[e+1]);if cb(j,p)==(1<<(eG-1))|(1<<(eH-1))then au=au+p;break end end end
c.m,c.need,c.n=k,au,0
end
end,
[44]=function(ao,b,a,aU,ay,J,L,cb)
return function(c,d)local df=ao.pipes.lit(c)local i=J(L(420/c.w,440/c.h));local cV=J(240-i*c.w/2)a.text(16,d,b('¿VeVf')..c.n..b('„ËDLﬂÊM=P ')..c.need,448,18);d=d+32
a.ink(cV-16,d+i/2-5,16,11);a.ink(cV+i*c.w,d+i*(c.h-0.5)-5,16,11)for E=1,c.w*c.h do
local l,cf=cV+(E-1)%c.w*i,d+J((E-1)/c.w)*i
a.box(l,cf,i,i)local bu,bv,q=l+i/2,cf+i/2,7
for s=1,4 do if c.m[E]&(1<<(s-1))~=0 then
local cs,a3=s==4 and l or s==2 and bu or bu-q,s==1 and cf or s==3 and bv or bv-q
local cr,cq=s%2==0 and i/2 or q*2,s%2==1 and i/2 or q*2
a.ink(cs,a3,cr,cq);if not df[E]then if s%2==0 then a.cut(cs,a3+3,cr,cq-6)else a.cut(cs+3,a3,cr-6,cq)end end
end end
if df[E]then a.ink(bu-10,bv-10,20,20)else a.ink(bu-10,bv-10,20,20);a.cut(bu-7,bv-7,14,14)end
a.hit(l,cf,i,i,aU(function()c.m[E]=cb(c.m[E],1);c.n=c.n+1
local Y,X=ao.pipes.lit(c)if X then ay(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b('¿! –ì-w@^CÔAAÓÚdEDUÛ'))end
end),'piece')end
end
end,
[45]=function(ag,b,d0,y,d9,a,aU,u,ay,J,v)
return function(c,d)local K=ag.current;local q=d9[d0[K and K.craftId or 3]or 3]a.bold(16,d,b('¯ ')..c.size..b(' ,  ')..c.size+c.over,448,22)
a.text(16,d+30,b('¿H~V ·J‘f')..c.max-c.n,448,18);d=d+66
local D,x=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-x,300,x*2);a.box(69,d+106-x,298,x*2-2)for e=0,7 do a.line(80+e*36,d+105-x,72+e*36,d+105+x)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-J(x)+D,386,d+85-J(x)+D,440,d+85-J(x)+D,440,d+105-J(x)+D,368,d+105-J(x)+D})a.text(372,d+52,b(''),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cO=({3,2,1})[c.a]local a9={{9,3+cO},{4,cO-1>0 and cO-1 or 1},{1,0}}for e=1,3 do
local l=8+(e-1)*156
a.btn(l,d,152,92,'',aU(function()local j,C=a9[e][1],a9[e][2];local c7=v(1,j-C+u(C*2+1)-1)c.over=c.over-c7;c.n=c.n+1;c.msg=b('˜ ')..c7..b(' ')
if c.over<0 then
if c.over==-1 then ay(1,b('¯BZŸN“uG˝NJIŸFﬁ Ÿ˘^.'))else ay(0,b('ÏKHŸG˝NJIKÃZA∆DU T*zL.'))end
elseif c.over==0 then ay(3,b('–†LP OLG–úDL*ZÊZËLÀF AAKJ ≈À D◊À.'))elseif c.n>=c.max then ay(c.over<=2 and 2 or c.over<=6 and 1 or 0,b('–òD≈UWSG˙DJ‘IŸ&ËZŸNHf')..c.over..'.')end
end))a.text(l+4,d+12,y(q[e]),144,16,true);a.bold(l+4,d+50,a9[e][2]==0 and'1'or v(1,a9[e][1]-a9[e][2])..'-'..a9[e][1]+a9[e][2],144,22,true)end
a.btn(8,d+106,464,58,b('˜»T √'),aU(function()ay(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b('˜JG–õ&ËZŸNHf')..c.over..'.')end))
end
end,
[46]=function(ag,b,dW,cl,y,a,aU,ay,J)
return function(c,d)local K=ag.current;local B=not c.gig and K and K.craftId==23 and cl or dW
if not c.go then
d=a.wrap(B==cl and b('¿¡ÌKJdG˜CÀA:')or b('˙—Ñ˘◊PJZÎ~^@&:'),d,444,26)+12
for e,E in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..y(B[E]),380,26)end
a.btn(8,600,464,70,b('–ó<|>'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aU(function()c.go=1 end));return
end
a.text(16,d,b('–ßwEKR^H ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,y(B[c.put[e]]),68,14,true)end end
d=d+60
for E=1,9 do a.btn(8+(E-1)%3*156,d+J((E-1)/3)*92,152,84,y(B[E]),aU(function()c.put[#c.put+1]=E
if#c.put==#c.s then
local X=0;for e=1,#c.s do if c.s[e]==c.put[e]then X=X+1 end end
local bc=#c.s-X
ay(bc==0 and 3 or bc<=2 and 1 or 0,bc==0 and b('˜VEWVG˛-wBN DY^ s‡J XﬂVÁD.')or B==cl and b('˜ BÓJdIOC[^D G–óJ ZFw—çwpÀDÿ.')or b('–úiÀ*oÃApSG˙W—äSqK‰Z y—äU.'))
end
end))end
end
end,
[47]=function(u,dC)
return function(c,bd)for Y=1,400 do
c.s={}for e=1,4 do local q=u(bd==1 and 2 or 3);local j=u(4);local C=j%4+1;if q==2 and u(2)==1 then j=e end;c.s[e]={q,j,C}end
c.n=u(2)==1 and 1 or bd==1 and 3 or u(3)local a6,dD=0,0
for m=1,4 do if dC(c,m)==c.n then a6=a6+1;dD=m end end
if a6==1 then c.who=dD;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for m=1,4 do if dC(c,m)==2 then c.who=m end end end
c.lives=2;c.loot=u(4)end
end,
[48]=function(b,dU,y,a,cn,aU,ay)
return function(c,d)d=a.wrap(b('¿HJ*+Nf')..y(dU[c.loot])..b('G¿OWÓJf')..c.n..b('  4.'),d,444,26,3)+14
for e=1,4 do
local i=c.s[e]a.card(8,d,464,92,aU(function()if e==c.who then ay(c.lives==2 and 3 or 2,b('ı¡W‘GıoVQPÔq‰ZFCƒÕAOÛ'))
else c.lives=c.lives-1;if c.lives==0 then ay(0,b('¯oVŒhyS=RœÍFBoVQ*o¡Pj ˘N.'))else a.err=b('¯C~M=G˙DJ= ~o XN.')end end
end))a.bold(20,d+12,y(cn[e]),430,20)local j,C=y(cn[i[2]]),y(cn[i[3]])a.text(20,d+48,i[1]==1 and b('˚ıoVQf')..a.lower(j)..b('¬ª')or i[1]==2 and(i[2]==e and b('˚–≠w…¸')or b('˚–¢ﬁ…oVQf')..a.lower(j)..b('¬ª'))or b('˚–ò ')..a.lower(j)..b(',  ')..a.lower(C)..b('¬ª'),440,19)
d=d+100
end
a.text(16,d+4,b('¯MC∆⁄FwoVQ.'),448,18,true)end
end,
[49]=function(bS,bT,a,u,J)
return function(c,bd)local x,N=5,bd==1 and 4 or 5
local ab
for e=1,80 do
if e%10==0 then a.pause(3)end
local an=u(x*N);local bm,af={[an]=true},{an}
while true do
local D,cx={},9
for s=1,4 do
local l,d=(an-1)%x+bS[s],J((an-1)/x)+bT[s];local K=1+l+d*x
if l>=0 and l<x and d>=0 and d<N and not bm[K]then
local p=0;for z=1,4 do local j,C=l+bS[z],d+bT[z];if j>=0 and j<x and C>=0 and C<N and not bm[1+j+C*x]then p=p+1 end end
if p<cx then cx,D=p,{K}elseif p==cx then D[#D+1]=K end
end
end
if#D==0 then break end
an=D[u(#D)];bm[an]=true;af[#af+1]=an
end
if#af>=x*N-5 and#af<=x*N-1 and(not ab or#af<#ab)then ab=af elseif not ab and#af==x*N then c.full=af end
end
ab=ab or c.full or{1,2,3,4,5,10,9,8,7,6};c.full=nil
c.w,c.h,c.p,c.all,c.back=x,N,{ab[1]},#ab,0
c.free={};for E=1,x*N do c.free[E]=0 end;for Y,E in ipairs(ab)do c.free[E]=1 end
c.best=ab
end
end,
[50]=function(b,a,aS,ay,J)
return function(c,E,eW,eq)local cD=c.p[#c.p]if#c.p>1 and(E==c.p[#c.p-1]or E==cD)then c.p[#c.p]=nil;c.back=c.back+1;return end
if eW[E]then return end
local ek,el=aS((E-1)%c.w-(cD-1)%c.w),aS(J((E-1)/c.w)-J((cD-1)/c.w))
if ek+el~=1 then a.err=b('–¢ÁE∆‘+ˆˆ›NÀ.');return end
c.p[#c.p+1]=E
if#c.p==c.all then ay(c.back<=1 and 3 or c.back<=8 and 2 or 1,eq and b('¿YCM H]FT*z¡◊]G–ìOAzA‰Ò÷A~yZ.')or b('˛ J y¡FAA~]WyA .'))end
end
end,
[51]=function(aL,V,b,aD,aN,y,I,a,n,u,b2,cI)
return function(ad,A)local i,q=y(ad),n.Cities()[A.cid]if i:find('{o}',1,true)then
local D
for Y,h in ipairs(aN.townPeople(A.cid))do if h.name~=A.name and(not D or u(2)==1)then D=h end end
I.other=D and D.name
i=i:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(j,C)return'{o} '..(D and D.fem and C or j)end):gsub('{o}',(D and b2(D.name)or b('˜')))
end
if i:find('{w}',1,true)then local D=cI(q);i=i:gsub('{w}',D and n.title(D)or b('˝'))end
i=i:gsub('{h}',b2(a.person.name)):gsub('{m}',(aL.mayor(q):gsub('%%',''))):gsub('{r}',V.craftName(A.craftId)):gsub('{p}',q.items and q.items[1]and n.product(q,1)or'')
return aD.say({i,i},{f=A.fem,c=A.cid})end
end,
[52]=function(ci,I,cp,u)
return function(eK,A,e0)local l,a4,co=cp(A),{},{}for Y,h in ipairs(eK)do
local ad=type(h[1])=='table'and h[1]or h
local c=ad~=h and h[2]if not(c and not ci[c](l))and not(ad~=h and h[3]and h[3]~=e0)then
local x=ad[1]or ad[2]local N=#x*131+(x:byte(8)or 0)*7+(x:byte(-9)or 0)+(x:byte(14)or 0)local b8=false
for Y,i in ipairs(I.seen)do if i==N then b8=true;break end end
co[#co+1]={ad,N}if not b8 then a4[#a4+1]={ad,N};if c or(ad~=h and h[3])then a4[#a4+1]=a4[#a4]end end
end
end
local T=#a4>0 and a4 or co
if#T==0 then return''end
local m=T[u(#T)]I.seen[#I.seen+1]=m[2]if#I.seen>60 then table.remove(I.seen,1)end
return I.fill(m[1],A)end
end,
[53]=function(aL,ci,aq,b,I,a,n,cp,cI,t,av,G)
return function(A)local f,l,q=a.person,cp(A),n.Cities()[A.cid]
local T={}local function aw(bJ,bz)T[#T+1]={bJ,bz}end
if(f.illness or 0)>0 then aw('¬´–í—ã –±–æ–ª—å–Ω—ã. –°–Ω–∞—á–∞–ª–∞ –≤—Ä–∞—á –∏–ª–∏ –ª–µ–∫–∞—Ä—Å—Ç–≤–æ, –ø–æ—Ç–æ–º –≥–µ—Ä–æ–π—Å—Ç–≤–æ. –í –æ–±—Ä–∞—Ç–Ω–æ–º –ø–æ—Ä—è–¥–∫–µ –±—ã–≤–∞–µ—Ç –æ–¥–∏–Ω —Ä–∞–∑¬ª.','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aw('¬´–ù–µ—Ä–≤—ã —É –≤–∞—Å –Ω–∞—Ç—è–Ω—É—Ç—ã. –ë–∞–Ω—è, –ø—Ä–æ–≥—É–ª–∫–∞, —á–∞–π —Å —Ç—Ä–∞–≤–∞–º–∏. –ò –Ω–∏ –æ–¥–Ω–æ–≥–æ –ø–æ–¥–≤–∏–≥–∞ –¥–æ —Å—É–±–±–æ—Ç—ã¬ª.','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aw('¬´–õ–æ–∂–∏—Ç–µ—Å—å —Å–ø–∞—Ç—å –≤ –¥–µ—Å—è—Ç—å. –û—Ç–∫—Ä—ã—Ç–∏–µ –ø—Ä–æ—Å—Ç–æ–µ, –∞ –Ω–∏–∫—Ç–æ –Ω–µ –ø–æ–ª—å–∑—É–µ—Ç—Å—è¬ª.','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not l.job then aw('¬´–ó–∞–≥–ª—è–Ω–∏—Ç–µ –≤ "–î–µ–ª–∞", –ø–æ—Ç–æ–º "–†–∞–±–æ—Ç–∞", –∏ –Ω–µ –≥–æ—Ä–¥–∏—Ç–µ—Å—å –ø–µ—Ä–≤—ã–º –º–µ—Å—Ç–æ–º: —Å –Ω–µ–≥–æ —É—Ö–æ–¥—è—Ç, –∞ –Ω–µ –Ω–∞—á–∏–Ω–∞—é—Ç —Å –Ω–µ–≥–æ –∂–∏–∑–Ω—å¬ª.','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if l.m>=9 and a.Items and not a.Items.hasItem(17)and l.heat<12 then aw('¬´–ö—É–ø–∏—Ç–µ —Ç—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ –¥–æ –º–æ—Ä–æ–∑–æ–≤. –í —è–Ω–≤–∞—Ä–µ –æ–Ω–æ —Å—Ç–æ–∏—Ç —Å—Ç–æ–ª—å–∫–æ –∂–µ, –Ω–æ –≤—ã —É–∂–µ –∫–∞—à–ª—è–µ—Ç–µ¬ª.','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aw('¬´–°–Ω–∏–º–∏—Ç–µ —É–≥–æ–ª. –ü–æ–¥ –∑–≤—ë–∑–¥–∞–º–∏ –∫—Ä–∞—Å–∏–≤–æ, –Ω–æ –∑–≤—ë–∑–¥—ã –Ω–µ –∑–∞–ø–∏—Ä–∞—é—Ç –¥–≤–µ—Ä—å¬ª.','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not ci.boss(l)then aw('¬´–î–µ–Ω—å–≥–∏ –≤ –∫–∞—Ä–º–∞–Ω–µ —Ö—É–¥–µ—é—Ç. –ü–æ–ª–æ–∂–∏—Ç–µ –≤ –¥–µ–ª–æ: –ª–∞—Ä—ë–∫ –Ω–µ–±–æ–ª—å—à–æ–π, –∑–∞—Ç–æ —Å–≤–æ–π¬ª.','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if l.job and(f.tenure or 0)>=0 and not f.hasRec then aw('¬´–ü—Ä–æ—Å–∏—Ç–µ –ø–æ–≤—ã—à–µ–Ω–∏–µ –ø–æ—Å–ª–µ —Ç—Ä—ë—Ö –º–µ—Å—è—Ü–µ–≤ –∏ —Å —Ä–µ–∫–æ–º–µ–Ω–¥–∞—Ü–∏–µ–π. –ë–µ–∑ –Ω–µ—ë –≤–∞—Å —Å–ª—É—à–∞—é—Ç –≤–ø–æ–ª—É—Ö–∞¬ª.','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local m=a.Goods.tip(A.cid);if m then aw(m,m)end end
local x=cI(q)if x then
local aB=G((aL.meanWeeklyWage(x)or 20)*(aL.econState(x).mult or 1))aw('¬´–í –≥–æ—Ä–æ–¥–µ '..x.ru..' –ø–ª–∞—Ç—è—Ç –æ–∫–æ–ª–æ $'..aB..' –≤ –Ω–µ–¥–µ–ª—é. '..(x.now>0 and'–î–µ–ª–∞—é—Ç —Ç–∞–º: '..a.lower(n.product(x,1))..'¬ª.'or'–ó–∞–≤–æ–¥–æ–≤ –Ω–µ—Ç, –∑–∞—Ç–æ —Ç–∏—Ö–æ¬ª.'),'"In '..x.en..' they pay about $'..aB..' a week."')
if av(A.slot,t(),2)==1 then aq.record(x.id,'jobs',b(' $')..aB..b('PR+Sˆ'),A.name,false)end
end
local h=T[(t()+A.slot+#I.seen)%#T+1]I.seen[#I.seen+1]=-t()if#I.seen>60 then table.remove(I.seen,1)end
return b(h[1],h[2])end
end,
[54]=function(bR,dP,aq,b,dQ,dR,dS,d_,d2,d7,aN,I,a,u,bk,b2,aF,bb,v,t,be,av,G)
return function(A,aI)
local f=a.person
if f.energy<4 then a.err=b('€WŸ^ﬂDÚ OVe.');return false end
if not a.Week.spend(30)then return false end
f.energy=v(0,f.energy-3)local bO,aG=A.tr,I.moodOf(A)local ae=dS[aI][bO]
local e=aF(A)if I.last[e]==aI and ae>0 then ae=ae-1 end
I.last[e]=aI
if aI=='complain'and aG==4 then ae=3 elseif aG==4 and ae>1 then ae=ae-1 elseif aG==1 and ae==1 then ae=2 end
local a2=({[0]=-2,4,7,10})[ae]I.said=nil
if aI=='joke'then
local X=u(100)<=30+(f.stats[5]or 5)*4+ae*9+(a.Goods and a.Goods.bonus('joke')or 0)I.said=be(dP,A)I.line=be(X and dQ or d2,A)a2=X and 6+ae*2 or(aG==4 or ae==1)and-2 or 1
bk(f,X and 7 or-2,X and-6 or 2)elseif aI=='life'then
local p=I.known[e]or 0
if p<5 and A.trust>=d7[p+1]and(ae>0 or A.trust>=25)then
local dx=dR[p+1]I.known[e]=p+1
I.line=I.fill(dx[(av(A.cid*7+A.slot,40+p,#dx))],A)a2=9
elseif p>=5 then I.line=b('€ﬂC[NC—ç IKA[DG˜»¡ Oﬁz«].');a2=4
else I.line=be(bR.life,A);a2=p==0 and 1 or 2 end
bk(f,3,-3)elseif aI=='advice'then I.line=I.advice(A);bk(f,2,-2)elseif ae==0 then I.line=be(bR[aI],A);bk(f,-1,1)else
local dl=aI=='gossip'and a.Events and a.Events.news
if dl and u(4)==1 then I.line=b('˚˜? ')..dl..b('¬ª.')else I.line=be(d_[aI],A,bO)end
if aI=='complain'then bk(f,2,-9)else bk(f,4,-3)end
end
if a2<0 then bb(A,-a2)else
local Y,bA=aN.bond(A,G(a2*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bA then a.err=b('˜œ~PﬂCŸZp:@JC‰DEz«ŒhOVi.')end
end
if aI=='gossip'and ae>0 and I.other and u(8)==1 then
for Y,c in ipairs(aq.contacts)do if c.name==I.other and c.cid==A.cid then c.trust=v(0,(c.trust or 14)-3);I.said=b('–†Vi@¡@E⁄FE^‹ViZf')..b2(c.name)..b(' -3›@VLˆ.')end end
end
I.other=nil
if u(5)<=2 and I.askDay[e]~=t()then I.askDay[e]=t();I.question(A)end
return a2
end
end,
[55]=function(cg,H,aq,b,aD,I,a,O)
return function(A,e)local h=cg[I.ask or 0];local j=h and h[2][e]
if not j then return false end
local f,ai=a.person,j[4]if ai and(ai.cash or 0)<0 and f.cash<-ai.cash then a.err=b('¯CQN@Uœ.');return false end
return H.tx(function()local p,bO=j[2],tostring(A.tr)if j[5]and j[5]:find(bO,1,true)then p=p+3 end
if j[6]and j[6]:find(bO,1,true)then p=p-4 end
local c=aq.addContact(A.name,A.role,A.cid,0)c.trust=O((c.trust or 14)+p,0,100)local eY=ai and aD.fx(f,ai,{n=A.name,f=A.fem,c=A.cid})or''I.said=nil
I.line=I.fill(j[3],A)..' '..b('˝ ')..(p>0 and'+'or'')..p..'. '..eY
I.ask=nil
return true
end)end
end,
[56]=function(V,b,aN,I,a,v,t)
return function(A)local f=a.person
if f.energy<10 then a.err=b('¯ﬁXÕ 10Õ~HD.');return end
if f.learnDay==a.elapsed then a.err=b('¯Bœ~ﬂHV QM.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=v(0,f.energy-7)local b6=V.gainCraft(f,A.craftId,A.trust>=55 and 3 or 2)local K=a.Jobs and a.Jobs.current
if K and K.craftId==A.craftId then K.weeklyPay=a.Jobs.effectivePay(f,K.basePay,A.craftId)end
aN.bond(A,5)I.said=nil
I.line=V.craftName(A.craftId)..': '..(b6 or V.craftLevel(f,A.craftId))..'/100. '..({b('˚–†TAsK[F…YV¸.'),b('˚–ïˇ¡ OG–ò ˇ¡GıX“LIKA…D]¸.'),b('˚˛w“ﬂZ? –êF—çwPL¸.'),b('˚–òKZ? –•eG–≠w[rFuBK’[¸.')})[t()%4+1]
end
end,
[57]=function(aq,b,aN,I,a,n,O,t)
return function(A)local f=a.person
if f.cash<4 then a.err=b('¯ $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=O((f.satiety or 50)+32,0,100);f.mood=O((f.mood or 60)+7,0,100)local Y,bA=aN.bond(A,13)
local dv=a.Items and a.Items.weeklyRoomRent(n.Cities()[A.cid])if dv then aq.record(A.cid,'rent','$'..dv..b('/'),A.name,false)end
I.said=nil
I.line=not bA and b('–ïˇ¡ ~o y+G¿z«]Fﬁ≈BBUI…ƒODN@ .')
or({b('˜ SAYFE^KCKZ.'),b('¿‘SABy+^qyZFT ¡‹e.'),b('˛XN ÓJpIO]EOLG–ëÁˆﬂDZAj.'),b('˚€*QM? –¢⁄BAH¸.')})[t()%3+1]
end
end,
[58]=function(H,aq,b,I,a,O,J,aF,L,t,G)
return function(A,U)local ao,f=a.Goods,a.person
local e=aF(A)if t()-(I.gift[e]or-99)<7 then a.err=b('˙orÍHPR+SˆF[C—çwCKÀ.');return false end
local ae,cL=ao.liking(U,A.tr)
return H.tx(function()if not ao.take(U)then return false end
I.gift[e]=t()local p=ae==0 and-2 or L(18,G((5+cL^0.5*2)*(ae==2 and 1.4 or 0.8)))local c=aq.addContact(A.name,A.role,A.cid,0)c.trust=O((c.trust or 14)+p,0,100)I.list,I.said=nil,nil
I.line=I.fill(ae==2 and{'˚–≠w? ˙ÀBƒ {J|J}!¸ ¿~H D«Î]C√EAKÿO ˆ›‹·.'}or ae==1 and{'˚˜dF…DZ¸G¿E‡jP]fDZFﬁÊﬁEA≈Û'}
or{'˚–ê..Gd¸G¿~HﬂOˆP T—ÑFCC”“CÛ'},A)..' '..b('˝ ')..(p>0 and'+'or'')..p..'.'if a.Family and a.Family.p and a.Family.p.n==A.name and p>0 then a.Family.p.love=O(a.Family.p.love+J(p/2),0,100)end
return true
end)end
end,
[59]=function(cg,b,dX,aN,y,ea,I,a,O,J,ev,aF,bE,eC,v,L)
return function()local A,f=aN.selectedNpc,a.person
if not A or not f then a.screen='place';return end
A.trust=aN.findTrust(A.cid,A.name);A.tr=A.tr or 1
local aG=I.moodOf(A)a.header(A.name,A.age..b(' . ¬∑ ')..A.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,A,aG==1 and 1 or aG==4 and 2 or nil)a.bold(134,72,aN.friendTier(A.trust),220,20);a.text(360,75,A.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,J(328*O(A.trust,0,100)/100),8)a.text(134,120,A.trait,332,18);a.text(134,145,b('˜ ')..y(dX[aG]),332,17)
a.text(134,170,A.place..b('„ﬂÚE&f')..(I.known[aF(A)]or 0)..'/5',332,16)local d=210
if I.said then d=a.wrap(I.said,d,448,22,3)+4 end
if I.line then d=a.wrap(I.line,d,448,25,I.said and 4 or 6)+4 end
if I.ask then
d=a.wrap(I.askText,v(d+4,300),448,26,5)+10
for e,j in ipairs(cg[I.ask][2])do a.btn(8,d,464,58,y(j[1]),function()I.answer(A,e)end);d=d+64 end
a.bottom(function()I.ask=nil end);return
end
if I.list then
local T=a.Goods.gifts()
a.bold(16,366,b('–ßwKÍM?'),448,20)if#T==0 then a.wrap(b('˝÷œG˛u—ÑNF˘NF&AA’SA‰ÍˆPË[F T^‹eCÿ.'),396,448,25)end
for e=1,L(8,#T)do local s=a.Items.def(T[e]);a.btn(8+(e-1)%2*236,396+J((e-1)/2)*58,228,52,b(s[2],s[3]),function()I.give(A,T[e])end)end
a.bottom(function()I.list=nil end);return
end
d=366
a.text(16,d-2,b('–†ViFKd:'),448,16)
for e,h in ipairs(ea)do a.btn(8+(e-1)%2*236,d+19+J((e-1)/2)*49,228,44,y(h[2]),function()I.say(A,h[1])end)end
d=d+219
local aO={{b('–£M= tÃ'),bE},{b('˙+„ $4F1Ù'),eC}}if a.Goods then aO[#aO+1]={b('¿...'),function()I.list=true end}end
if A.trust>=55 then aO[#aO+1]={b('¿H÷Kˇ'),ev}end
local bh=a.Family
if bh and bh.p and bh.p.n==A.name then aO[#aO+1]={b('˜'),a.go('family')}elseif bh and bh.canCourt(A)then aO[#aO+1]={b('˜Í&C¬∑ 2ÙF$4'),function()bh.court(A)end}end
local x=#aO>4 and 152 or 228
local cJ=#aO>4 and 3 or 2
for e,j in ipairs(aO)do a.btn(8+(e-1)%cJ*(x+4+(cJ==2 and 4 or 0)),d+J((e-1)/cJ)*49,x,44,j[1],function()j[2](A)end)end
a.bottom(function()a.open('place',3)end)end
end,
[60]=function(ao,a,n,dg,v,cL,av,G)
return function(q,s)local m=ao[s[1]]if not m or not q then return cL(q,s)end
local k=1
if m.here then k=q.id and q.id%10==m.here and 0.8 or 1.45
else
k=dg(q,m)and 0.65 or 1+(av((q.id or 1)*53+s[1],8,31)-16)/100
if q.class==1 and not dg(q,m)then k=k*1.12 end
if m.south then k=k*(n.Z(q.cells[1])==3 and 0.6 or n.Z(q.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then k=k*a.Events.priceMult(q,s[1])end
return v(1,G(s[6]*k))end
end,
[61]=function(H,aE,Z,aj,b,bp,a,n)
return function(g,U)local f,s,q=a.person,aE[U],n.Cities()[g]
if not f or not s or not q or q.ghost or not aj.hasItem(U)then return false end
local _=bp.swapActiveTown(g)local aB=Z.payout(q,U)if(_.cash or 0)<aB then return false,b('ı TC‡AN@Uœ')end
return H.tx(function()if U==1 then f.rations=f.rations-1 elseif U==2 then f.meds=f.meds-1 elseif U==7 then f.tent=false
else Z.take(U)end
f.cash=f.cash+aB;_.cash=_.cash-aB;_.stock[U]=(_.stock[U]or 0)+1;_.dirty=true
return true
end)end
end,
[62]=function(H,aE,aL,ao,Z,aj,aq,b,aD,y,a,n,O,u,L,G)
return function(U)local f,m,s=a.person,ao[U],aE[U]if not m or m.k~='now'or(aj.bag[U]or 0)<=0 then return false end
if m.fx.satiety and f.satiety>=96 and not m.fx.mood then a.err=b('ı .');return false end
return H.tx(function()
Z.take(U)local q=''if m.lottery then
local M=u(1000)local cU=M<=2 and 250 or M<=12 and 40 or M<=50 and 10 or M<=143 and 3 or 0
q=cU>0 and aD.fx(f,{cash=cU,mood=cU>=10 and 12 or 5},{})..b(' ¯^LWVJ!')or aD.fx(f,{mood=-1},{})..' '..({b('–úG–óQEBe.'),b('¯CQZE~]h˘—ÑÂG˛qt.'),b('€JÕZNWOBXPœ.')})[u(3)]
else
q=aD.fx(f,m.fx,{})if m.risk and u(100)<=m.risk[1]then q=q..' '..aD.fx(f,m.risk[2],{})..' '..y(m.risk[3])end
if m.kids and a.Family then local p=0;for Y,e in ipairs(a.Family.atHome())do e.bond=O(e.bond+m.kids,0,100);p=p+1 end;if p>0 then q=q..b(' ˝NAP·iÛ')end end
if m.guide then
local T,l,d={},n.xy(a.hero)for E,c in ipairs(n.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not aq.visited[E]then local j,C=n.xy(c.cells[1]);T[#T+1]={math.abs(j-l)+math.abs(C-d),E}end end
table.sort(T,function(j,C)return j[1]==C[1]and j[2]<C[2]or j[1]<C[1]end)
for e=1,L(2,#T)do
local c=n.Cities()[T[e][2]]aq.record(T[e][2],'jobs',b(' $')..G((aL.meanWeeklyWage(c)or 20)*(aL.econState(c).mult or 1))..b('PR+Sˆ'),b('”~MS'),false)aq.record(T[e][2],'rent','$'..aj.weeklyRoomRent(c)..b('/'),b('”~MS'),false)
q=q..(e==1 and b(' Ïp]f')or', ')..n.title(c)end
if#T>0 then q=q..'.'end
end
end
Z.line=b(s[2],s[3])..'. '..q
a.err=Z.line
return true
end)end
end,
[63]=function(aE,cX,c_,ao,Z,a,n,v,eD,av,G)
return function(g)local T,q,b7={},n.Cities()[g],eD()if not q or q.ghost then return T end
for e=1,q.class+1 do
local U=c_-1+av(g*41+e*17,b7+3,cX)for Y=1,cX do local m,s=ao[U],aE[U];if m.k=='keep'and m.n>=30 and not m.here and s[6]>=5 and a.year>=s[7]and not(s[10]and a.year>s[10]+25)then break end;U=U>=#aE and c_ or U+1 end
local aF=g..':'..b7..':'..U
if not Z.sold[aF]then Z.sold[aF]=nil;local cv;for Y,D in ipairs(T)do cv=cv or D.id==U end;if not cv then T[#T+1]={id=U,key=aF,pr=v(1,G(aE[U][6]*(0.3+av(U+g,b7,20)/100))),dud=av(U*3+g,b7+1,100)<=22}end end
end
return T
end
end,
[64]=function(H,aE,ao,Z,V,aj,b,bp,a,J,v)
return function(g,aa)local f,s,m=a.person,aE[aa.id],ao[aa.id]if f.cash<aa.pr then return false,b('¯CQN@Uœ')end
if(aj.bag[aa.id]or 0)>0 then return false,b('–¢TPˇIPdﬂC√.')end
if not m.home and not aj.canWear(aa.id)and(V.curWeight(f)+s[4]>V.maxWeight(f)or V.curVolume(f)+s[5]>V.maxVolume(f))then return false,b('¯CKˇN=PÕ.')end
return H.tx(function()f.cash=f.cash-aa.pr;Z.sold[aa.key]=1
if m.home then local _=bp.swapActiveTown(g);_.locker[aa.id]=(_.locker[aa.id]or 0)+(aa.dud and 0 or 1);_.dirty=true
elseif not aa.dud then aj.bag[aa.id]=1;Z.w[aa.id]=v(4,J(m.n/2))end
a.err=aa.dud and b('˝^BˇIOJZdI∆DFz¡ÎŸ&G¿HÍ˘BC…[.')or m.home and b('˛UEAXOUE∆OUC(˚–ñZ¡¸).')or b('¿V’fˇ¡rM.')
return true
end)end
end,
[65]=function(aE,dL,ao,Z,V,aj,b,bp,y,a,n,J)
return function()local g,q,f=n.S(a.hero),n.city(a.hero),a.person
if not g or not q then a.screen='place';return end
local _=Z.restock(bp.swapActiveTown(g))a.header(b('–ú'),b('–ë ')..V.curWeight(f)..'/'..V.maxWeight(f)..b(' , ')..V.curVolume(f)..'/'..V.maxVolume(f)..b('  ¬∑  $')..(_.cash or 0))
local a3={{},{},{},{},{},{},{},{}}for Y,s in ipairs(aE)do
if a.year>=s[7]and((_.stock[s[1]]or 0)>0 or aj.hasItem(s[1]))then local T=a3[Z.dep(s[1])];T[#T+1]=s end
end
local eQ=Z.used(g)a3[8]=eQ
Z.d=Z.d or 1
for e=1,8 do
local l,d=8+(e-1)%4*117,68+J((e-1)/4)*45
a.btn(l,d,113,41,y(dL[e])..' '..#a3[e],function()Z.d=e;a.page=1 end)if e==Z.d then a.ink(l+5,d+35,103,4)end
end
local ar=a3[Z.d]if#ar==0 then
a.wrap(q.ghost and b('¿YADfVWˆB…V«.')or b('ı —ç^Ë=˘CÃIDG¯V*zÿ*LÿEp‡FB@≈^‹eCKA≈Û'),190,444,26)
end
local j,C=a.pager(634,#ar,5)for e=j,C do
local d=162+(e-j)*93
a.card(8,d,464,88)if Z.d==8 then
local aa=ar[e];local s=aE[aa.id]a.bold(16,d+5,b(s[2],s[3]),300,19);a.text(318,d+7,b(' $')..aj.localPrice(q,s),146,16,true)a.text(16,d+28,aj.note(aa.id),446,16)
a.text(16,d+58,b('KL◊[F’‹O'),320,16)a.btn(344,d+46,126,40,b('˛ $')..aa.pr,function()local X,k=Z.buyUsed(g,aa);if not X then a.err=k end end)else
local s=ar[e];local U=s[1]local cK,b9,b3,m=aj.localPrice(q,s),_.stock[U]or 0,aj.hasItem(U),ao[U]
local eX=m and(cK<=s[6]*0.8 and b(' ¬∑ ¡')or cK>=s[6]*1.25 and b('„@e'))or''a.bold(16,d+5,b(s[2],s[3]),270,19)a.text(288,d+7,s[4]..b('  ¬∑ ')..s[5]..b(' ')..eX,178,16,true)a.text(16,d+28,aj.note(U),446,16)
local ba=b3 and m and m.n and Z.w[U]a.text(16,d+58,(b9>0 and b9..b(' .')or'')..(ba and b(' . ')..ba or b3 and(aj.worn(U)and b(' ')or b(' '))or''),120,16)local dm=m and m.k=='now'if b3 and dm then a.btn(138,d+46,100,40,b('¿'),function()Z.use(U)end)
elseif b9>0 and not s[9]and not dm then
a.btn(138,d+46,100,40,b('¯ '),function()local X,aP=aj.buy(g,U,true);a.err=X and b('˛UEAXOUE∆OUC(˚–ñZ¡¸).')or aP
end)end
if b3 and not s[9]then a.btn(241,d+46,114,40,b('¿H»$')..Z.payout(q,U),function()local X,aP=aj.sell(g,U);a.err=not X and(aP or b('¯ .'))or nil end)end
if b9>0 then a.btn(358,d+46,112,40,b('˛ $')..cK,function()local X,aP=aj.buy(g,U,false);if not X then a.err=aP end end)end
end
end
a.bottom(a.go('place'))end
end,
[66]=function(H,o,a0,V,b,a,bq,bZ,u,cH,t,bK,bM)
return function()if o.reh==t()then a.err=b('¯Bœ~ QM:W‘+ACDQ.');return false end
if bM(14)then return false end
if not bq.spend(120)then return false end
return H.tx(function()local f=a.person
o.reh=t();f.energy=f.energy-14
V.gainCraft(f,a0,bK()<50 and 2 or 1)o.tie=bZ(o.tie+5+u(4));cH(1)for Y,k in ipairs(o.m)do if u(3)==1 then k.s=bZ(k.s+1)end end
a.err=#o.m==0 and b('€ ÚBdG˛Ì·JdIEu˘.')or b('˜O]DI')..o.tie..'.'return true
end)end
end,
[67]=function(H,o,a0,V,b,y,c1,c2,a,bq,O,u,t,G,bK,bM)
return function(e)if bM(18)then return false end
if o.wr and t()-o.wr<6 then a.err=b('˜VB…”G¯V*Ã*z¡ÙL’@f').. 6-(t()-o.wr)..'.';return false end
if not bq.spend(180)then return false end
return H.tx(function()local f=a.person
f.energy=f.energy-18;o.wr=t()local q=y(c1[u(#c1)])..' '..y(c2[u(#c2)])local eS=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local h=O(G(1+bK()/16+(f.stats[4]+f.stats[6])/6+eS+u(4)-3),1,10)
if#o.songs>=8 then local x=1;for E,i in ipairs(o.songs)do if i.q<o.songs[x].q then x=E end end;table.remove(o.songs,x)end
o.songs[#o.songs+1]={t=q,k=e,q=h,h=0}V.gainCraft(f,a0,1)a.err='¬´'..q..'¬ª: '..(h>=9 and b('CjYJFBK^r‰ZAˇ¡ O.')or h>=6 and b('e*Ã.')or h>=4 and b('NIÊ].')or b('¡r¡“ÁEj.'))
a.log(b('–ú'),b('¯  ')..'¬´'..q..'¬ª.')return true
end)end
end,
[68]=function(o,bU,y,a,av)
return function(g)local as,bG={},a.year*12+a.current()for e=1,3 do
local i=g*71+e*13
local P=av(i,bG,2)==1
local p=y((P and{{'˙'},{'¯'},{'–†'},{'ı'}}or{{'–ì'},{'–ê'},{'–ú'},{'–ë'}})[av(i,bG+3,4)])..' '..y(({{'–®'},{'–ì'},{'–õ'},{'ı'},{'–ë'},{'˜'}})[av(i,bG+4,6)])
local bC;for Y,k in ipairs(o.m)do if k.n==p then bC=true end end
if not bC then as[#as+1]={n=p,f=P,i=av(i,bG+1,#bU),s=15+av(i,bG+2,60),h=70,c=g}end
end
return as
end
end,
[69]=function(H,o,a8,aM,b,B,a,n,u,J,cF,t,G,bM)
return function(e)local f,g=a.person,n.S(a.hero)if not g or n.Cities()[g].ghost then return false end
local N=aM[e]if#o.songs<2 then a.err=b('¯Œ XÕ@CÿAÃ&.');return false end
if o.last[g]and t()-o.last[g]<3 then a.err=b('–ê—ÑAˇ¡RCƒŸG˝Ce*≈@hZA’C@≈.');return false end
if(o.pop[g]or 0)<N[6]then a.err=b('˜ˆBV”“F⁄E‹eC[ˆ:Rﬁ')..N[6]..b(',   ')..J(o.pop[g]or 0)..'.';return false end
if f.cash<N[3]then a.err=b('–êUBDM ')..a.dollars(N[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b('¿]:*ŸÌCM.');return false end
if bM(26)then return false end
return H.tx(function()
f.cash=f.cash-N[3]local h={};for E=1,5 do h[E]=u(#a8);for K=1,E-1 do if h[K]==h[E]then h[E]=h[E]%#a8+1 end end end
o.gig={c=g,k=e,i=1,q=h,p=0,n=B.crowd(g,e),hall=12+G(cF()),air=70}a.screen='gig';return true
end)end
end,
[70]=function(H,o,bR,a0,dM,aM,V,b,B,y,a,n,bq,c3,bZ,O,u,J,v,cH,t,G,eU)
return function(j)local m,f=o.gig,a.person
if not m or m.done then return end
H.tx(function()if j==5 then if m.big then a.err=b('–ì‡Ôˆ*ÃˆWœ~ﬂCJ.');return false end;m.big=true end
local N,br,bn=B.effect(j)if m.air+br<0 then m.say=b('˜ZRCQZ:WZpI∆L+oCAÚD.')elseif bn then m.say=y(dM[j])elseif N>4 then m.say=b('–•ˆ .')else m.say=y(bR[j])end
N=N+u(5)-3
m.hall=O(m.hall+N,0,100);m.air=O(m.air+br,0,100);m.prev=j;m.p=m.p+(bn and 3 or 0)m.i=m.i+1
if m.i>5 then
local N=aM[m.k]local a5=O(m.hall/100,0,1)local b8=o.last[m.c]and t()-o.last[m.c]<28
local eu=G(m.n*N[4]/100*(m.k==1 and a5*1.6 or 1))
local cG=G(eu/(1+#o.m*0.2))local aJ=G(a5*(6+m.k*4)*(b8 and 0.3 or 1)*(1-(o.pop[m.c]or 0)/160)-(a5<0.3 and 4 or 0))f.cash=f.cash+cG;f.energy=v(3,f.energy-26);f.mood=O((f.mood or 60)+G(a5*16-4),0,100);f.stress=O((f.stress or 0)+G(6-a5*14),0,100)
c3(m.c,aJ);if aJ>0 then eU(m.c,aJ)end
o.last[m.c]=t();o.n=o.n+1;o.best=v(o.best,m.n);cH(a5>0.5 and 6 or-4)V.gainCraft(f,a0,2);for Y,i in ipairs(o.songs)do i.h=bZ(i.h+G(i.q*a5*N[2]^0.3/2))end
if a.Politics and aJ>2 then a.Politics.addFame(m.c,J(aJ/3))end
m.done,m.got,m.up,m.gr=true,cG,aJ,a5
o.tour[m.c]=t()local p=0;for c,s in pairs(o.tour)do if t()-s>70 then o.tour[c]=nil else p=p+1 end end
if p>=5 then
o.tour={};o.tours=(o.tours or 0)+1
local ds=20+B.fame()*4;f.cash=f.cash+ds;m.tour=ds
for c in pairs(o.pop)do c3(c,5)end
if a.Past then a.Past.add(b('–ìDHŸ:*«IeV B~Ôr’À.'))end
end
a.log(b('˛˘'),n.title(n.Cities()[m.c])..', '..a.lower(y(N[1]))..b(':  ')..m.n..', +'..a.dollars(cG)..'.')
bq.spend(180)end
return true
end)end
end,
[71]=function(H,o,b,a,n,a6,cF,t,G)
return function()local i,f=a6(),a.person
if a.year<1900 then a.err=b('¿‡D] ˇ¡RCzJG–óQEÃAKˆÎŸ˘.');return false end
if#o.songs<4 then a.err=b('˝*‡DoAÔŒÙNCÃ&.');return false end
if o.rd and t()-o.rd<120 then a.err=b('¿H‡*‡DoÌˇ¡RC·‡G˝@EVf').. 120-(t()-o.rd)..'.';return false end
if f.cash<60 then a.err=b('˜  $60.');return false end
if n.city(a.hero).class<2 then a.err=b('˜A√IÁE‹eÍ.');return false end
return H.tx(function()f.cash=f.cash-60;o.rd=t()local h=0;for Y,l in ipairs(o.songs)do h=h+l.q end;h=h/#o.songs*0.5+cF()*0.5
o.recs[#o.recs+1]={t=i.t,q=G(h*10),w=40}
if#o.recs>4 then table.remove(o.recs,1)end
a.err=b('¿‡DoÌ˚')..i.t..b('¸P‡G˝~ ¡ TˆR+SˆFKÌ¡r«.')a.log(b('–ú'),a.err);return true
end)
end
end,
[72]=function(a)
return function(E)local r=a.Pen
return function(Q,R,e)
if E==1 then r.limb(Q(4),R(70),0.8*e,Q(30),R(78),0.8*e,1);r.ball(Q(6),R(70),6*e,4,4*e);r.path({Q(0),R(84),Q(28),R(62)})elseif E==2 then r.ball(Q(-20),R(52),10*e,2,2.5*e);r.ball(Q(20),R(56),12*e,2,2*e);r.ball(Q(0),R(26),17*e,3);r.box(Q(-30),R(52),20*e,22*e);r.path({Q(20),R(56),Q(20),R(4)})
elseif E==3 then r.limb(Q(14),R(96),1.4*e,Q(14),R(54),1.6*e,1);r.shape({Q(4),R(58),Q(24),R(58),Q(22),R(42),Q(30),R(22),Q(22),R(4),Q(6),R(4),Q(-2),R(22),Q(6),R(42)},3,2)elseif E==4 then r.shape({Q(8),R(84),Q(30),R(84),Q(38),R(90),Q(38),R(76),Q(30),R(81),Q(8),R(81)},1);r.box(Q(14),R(82),10*e,6*e)
elseif E==5 then for h=-3,3 do r.path({Q(h*3),R(72),Q(h*3),R(50)})end;r.box(Q(-12),R(73),24*e,24*e);r.box(Q(-18),R(75),6*e,28*e);r.box(Q(12),R(75),6*e,28*e)elseif E==6 then r.box(Q(-26),R(44),52*e,5*e);for h=0,8 do r.path({Q(-24+h*6),R(44),Q(-24+h*6),R(39)})end;r.shape({Q(-28),R(39),Q(28),R(39),Q(28),R(4),Q(-28),R(4)},4)
elseif E==7 then r.ball(Q(12),R(80),2.6*e,1);r.path({Q(12),R(79),Q(12),R(2)});r.path({Q(13),R(79),Q(13),R(2)});r.path({Q(4),R(1),Q(20),R(1)})else r.limb(Q(6),R(54),1.2*e,Q(34),R(72),1.2*e,1);r.ball(Q(4),R(53),4*e,1);r.ball(Q(-3),R(50),9*e,3);r.ball(Q(8),R(56),7*e,3)end
end
end
end,
[73]=function(o,a,O,J,ey,L,G)
return function(d,m)local r=a.Pen
local p=1+#o.m;local di=m and J((m.hall or 0)/25)or 1
d=d+a.oy
local b0=O(G((m and m.n or 8)^0.5*1.3),4,17)r.show('stage'..p..di..b0..(m and m.i or 0),8,d,471,d+200,function()for aQ=0,1 do for e=1,b0-aQ do
local l=240+(e-(b0-aQ+1)/2)*448/b0;local ak=d+186-aQ*13
if e*7%5<di then local z=e%2==0 and 1 or-1;r.limb(l+z*8,ak+12,3,l+z*13,ak-17,2.5,1);r.ball(l+z*13,ak-20,3,2)end
local cA=(e*5+aQ)%4
if cA==0 then r.shape({l-14,ak-3,l+14,ak-3,l+14,ak-5,l+8,ak-5,l+7,ak-12,l-7,ak-12,l-8,ak-5,l-14,ak-5},1)elseif cA==1 then r.ball(l,ak-9,4,1)end
r.ball(l,ak,8,cA==3 and 2 or 1);r.shape({l-14,ak+26,l-13,ak+13,l-5,ak+8,l+5,ak+8,l+13,ak+13,l+14,ak+26},aQ==0 and 1 or 4)end end
r.lines(34,d+148,412,12,3);r.box(34,d+146,412,16);r.solid(30,d+143,420,4)for e=0,8 do local l=60+e*45;r.ball(l,d+141,6,2,4)end
for e=1,p do
local l=240+(e-(p+1)/2)*L(86,330/p);local k=o.m[e-(e>(p+1)/2 and 1 or 0)];local aY=e==J((p+1)/2)local q=aY and a.person or k or o.m[1];if aY then k=nil else k=o.m[e<J((p+1)/2)and e or e-1]end
r.man(l,d+141,92,{coat=aY and 1 or e%2==0 and 3 or 2,legs=1,fem=aY and a.person.female or k and k.f,hat=aY and'bowler'or nil,arms=k and k.i==6 and{12,46,-14,46}or k and k.i==4 and{16,80,10,80}or{17,62,-4,54},hold=ey(k and k.i or 8),step=e%2==1})
end
for e=0,10 do r.path({90+e*30,d+122,46+e*39,d+143})end;r.path({80,d+122,400,d+122});r.mark({80,d+122,400,d+122,450,d+143,30,d+143})for z=-1,1 do for h=0,1 do r.ball(240+z*30,d+32+h+(z==0 and 5 or 0),4,2,6)end end
r.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do r.path({208+e*11,d+50,208+e*11,d+56})end;r.path({240,d+20,240,d+40});r.path({200,d+40,240,d+20,280,d+40})
for z=-1,1,2 do local l=240+z*232
local f={l,d+6,l-z*96,d+6,l-z*88,d+50,l-z*62,d+92,l-z*34,d+108,l-z*52,d+143,l,d+143}for e=1,8 do r.path({l-z*e*11,d+20,l-z*e*9,d+56,l-z*e*4.4,d+106});r.path({l-z*e*4.4,d+110,l-z*e*6,d+143})end
r.shape({l,d+103,l-z*37,d+104,l-z*35,d+111,l,d+110},1);r.shape(f,2)
end
for e=0,7 do local l=8+e*58;r.shape({l,d+5,l+58,d+5,l+50,d+18,l+29,d+25,l+8,d+18},3,1)end
r.solid(8,d,464,5)r.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})r.ball(318,d+66,12,4);r.box(8,d,463,200)end)
end
end,
[74]=function(H,o,a8,cY,aM,b,B,y,a,n,a6,G,cP)
return function()local m=o.gig
if not m then a.screen='band';return end
if not m.done and a.Rules.gate('gig')then return end
if not m.done then B.effect(1)end
a.header(n.title(n.Cities()[m.c])..', '..a.lower(y(aM[m.k][1])),b(' ')..m.n..(m.done and''or b('„R^L ')..m.i..b('  5')))
cP(70,m)if a.dry then return end
if m.done then
a.bold(16,290,m.gr>0.75 and b('¯CXÚd')or m.gr>0.5 and b('–•ePL')or m.gr>0.3 and b('˙')or b('¿'),448,28,true)local d=a.wrap((m.say or'')..' '..b('ı  ')..a.dollars(m.got)..b('G–ò√]DI‹eC')..(m.up>=0 and'+'or'')..m.up..b(',  ')..G(o.pop[m.c]or 0)..'.',340,444,28)
if m.tour then a.wrap(b('¿«IeV B~Ôr’ÀfDHAJpG¿t ')..a.dollars(m.tour)..b('FEd‹Vi«P’Û'),d+8,444,28)end
a.btn(8,600,464,70,b('–ó '),function()H.tx(function()o.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b('–ó'),m.hall,100);a.bar(304,b('˜ '),m.air,100)a.Rules.mark('gig',440,332)a.wrap(m.say or b('Ï[Ãr¡G¿«I^HFAC .'),332,414,20,2)
a.wrap(y(a8[m.q[m.i]][1]),378,444,23,2)local dA=m.i<5 and a8[m.q[m.i+1]][2]if dA then a.text(16,428,b('–êr^FKÊFsX«f')..a.lower(y(cY[dA]))..'.',448,16)end
for e,s in ipairs(cY)do
local eB=e==5 and a6()and'¬´'..a6().t..'¬ª'or y(s);local d=452+(e-1)*46
local N,br,bn=B.effect(e)a.card(8,d,464,43,function()B.number(e)end)if bn then a.ink(16,d+15,12,12)end
a.bold(36,d+10,eB,236,18)a.text(272,d+11,e==5 and m.big and b(' ')or b(' ')..(N>=0 and'+'or'')..N..b(',  ')..(br>0 and'+'or'')..br,190,16)
end
end
end,
[75]=function(o,b,B,ck,bi,y,a,cP)
return function()a.header(b('–ú'),b('ÿ¡ Î—Ñ'))o.pick=o.pick or{n=1,s=1}cP(72)local d=a.wrap(b('¿Ã&FN˘Fu˘LGı ~^‹eCDE[+FK—ç^ËT ”P@eftÕÁCeVFt‹HCG–†XÕH»…yQS].'),278,444,24)+8
local _=bi[o.pick.s]a.btn(8,d,464,60,b('¯: ')..y(ck[o.pick.n])..' ‚Ä∫',function()o.pick.n=o.pick.n%#ck+1 end)a.btn(8,d+68,464,60,b('–ò: ')..a.lower(y(_[1]))..' ‚Ä∫',function()repeat o.pick.s=o.pick.s%#bi+1 until a.year>=bi[o.pick.s][2]and a.year<=bi[o.pick.s][3]end)
a.btn(8,d+136,464,70,b('€A*Ÿ'),function()B.start(y(ck[o.pick.n]),o.pick.s);o.pick=nil end)a.bottom(a.back)end
end,
[76]=function(o,aM,B,cm,n,t,G)
return function(g)local T={}for e,q in ipairs(n.Cities())do if e~=g and not q.ghost then
local C;for Y,cS in ipairs(cm.listTickets(g,e))do if cS.seats>0 and(not C or cS.fare<C.fare)then C=cS end end
if C then
local bA=not o.last[e]or t()-o.last[e]>=28
local b4=1;for Y,N in ipairs(B.halls(e))do if(o.pop[e]or 0)>=aM[N][6]then b4=N end end
T[#T+1]={c=e,tk=C,cost=G(C.fare*(1+#o.m*0.2)),fresh=bA,gain=G(B.crowd(e,b4)*aM[b4][4]/100/(1+#o.m*0.2))-aM[b4][3]}
end
end end
table.sort(T,function(j,C)if j.fresh~=C.fresh then return j.fresh end;local l,d=j.gain-j.cost,C.gain-C.cost;if l~=d then return l>d end;return j.c<C.c end)return T
end
end,
[77]=function(o,a0,aM,bU,a1,b,B,bi,y,a,n,v,t,G,eO,bK,eV)
return function()if not o.on then return eV()end
if o.gig then a.screen='gig';return end
local g,f=n.S(a.hero),a.person
if g and n.Cities()[g].ghost then g=nil end
a.header('¬´'..o.name..'¬ª',B.rank()..b('„›u˘LV ')..o.n)
a.text(16,78,y(bi[o.st][1])..b('„ËDLDE')..bK()..(#o.m>0 and b('„WO]DI')..o.tie or''),448,18)a.bar(106,b('–ò√]D'),B.fame(),100)a.text(16,132,(o.roy or 0)>0 and b('¿‡DoAz]= ')..a.dollars(o.roy)..b('PR+Sˆ')or b('–ìDHŸ:*«IOŒ‹eV B70@'),448,17)
a.tabs({b('˛˘'),b('˝'),b('¿'),b('–ì')})if a.filter==1 then
if not g then a.wrap(b('–óÃIKˆ“ÁE˘G˝yLMÃIEeÍ.'),220,444,26)else
local d=a.wrap(b('ı —ç^‹eCd [ˆÎ')..G(o.pop[g]or 0)..b('  100. ')..(o.last[g]and t()-o.last[g]<28 and b('€ ÃI+ﬁJ:*z”Rt]Û')or b('ıd ÃIÍﬁ…J.')),214,444,24,3)+8
for Y,e in ipairs(B.halls(g))do local N=aM[e]a.btn(8,d,464,62,y(N[1])..((o.pop[g]or 0)<N[6]and b('„R∆√]DI')..N[6]or b('„*z” ')..B.crowd(g,e)..(N[3]>0 and b(' ¬∑  ')..a.dollars(N[3])or'')),function()B.play(e)end);d=d+69 end
a.btn(8,620,464,60,b('–†˘ ¬∑ 2 '),B.rehearse)end
elseif a.filter==2 then
local T=g and eO(g)or{}if#T==0 then a.wrap(b('˙ˆBZNVRNG¿ETCÊﬁA^ ZA»∆K”Û'),220,444,26)end
local j,C=a.pager(618,#T,5)for e=j,C do local M=T[e];local d=208+(e-j)*80
a.card(8,d,464,74,function()B.go(M)end)a.bold(20,d+11,n.title(n.Cities()[M.c]),250,20)a.text(20,d+42,b('[ˆÎ')..G(o.pop[M.c]or 0)..(M.fresh and b('„Wi ÈYE')..a.dollars(v(1,M.gain))or b('„R+ﬁJ')),300,17)
a.bold(330,d+25,b('–ï ¬∑ ')..a.dollars(M.cost),130,18)end
elseif a.filter==3 then
for e,i in ipairs(o.songs)do local d=206+(e-1)*37
a.text(16,d+6,'¬´'..i.t..'¬ª, '..y(a1[i.k]),290,18)for h=1,10 do if h<=i.q then a.ink(316+h*14,d+9,10,12)else a.box(316+h*14,d+9,10,12)end end end
if#o.songs==0 then a.wrap(b('¿ÃUrÌNG–õCœEN=PWZ]hO·AAWZ]*J.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b('¯ ')..a.lower(y(a1[e])),function()B.compose(e)end)end
a.btn(8,582,464,60,b('Ïp»‡DoÀ„ $60'),B.record)a.text(16,650,b('¿Ã s&N 3ÙdG–ëÁC‘A…LQP‹YVÛ'),448,17)else
local d=206
for e,k in ipairs(o.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=k.n,cid=k.c or 1,fem=k.f,craftId=a0},k.h>70 and 1 or k.h<30 and 2 or nil)a.bold(80,d+8,k.n,240,19);a.text(80,d+36,y(bU[k.i])..' '..k.s..b('„RDHh')..k.h,260,17)a.btn(352,d+10,112,46,b('¿HDM='),function()a.confirm(b('–†dDQ=?'),k.n..b('ﬂ¡F·JŒ —çw…KOM=.'),function()B.fire(e)end)end)
d=d+71
end
if g and#o.m<4 then
local T=B.people(g)a.bold(16,d+2,#T>0 and b('–ìXV OI —ç^‹e:')or b('–ëÁCTV ÃIN@E+ˆˇœE=˘.'),448,18);d=d+28
for Y,k in ipairs(T)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=k.n,cid=k.c,fem=k.f,craftId=a0})a.bold(80,d+7,k.n,240,19);a.text(80,d+33,y(bU[k.i])..b('FONÎ')..k.s..b('  100'),260,17)a.btn(352,d+8,112,44,b('¿'),function()B.hire(k)end);d=d+65 end end
elseif not g then a.text(16,d+8,b('–úTV ˇ”P‹eÍ.'),448,18)end
end
a.bottom(a.back)end
end,
[78]=function(H,b,B,dV,am,a,n,ed,bs,O,u,J,v,L,bH,aH,eE,t,G,dB,cd)
return function(j)
local k,f,g=am.m,a.person,n.S(a.hero)or 1
if not k or k.over then return false end
return H.tx(function()local cc=dV[k.k][2]k.left=k.left-1
if j==5 then k.knife=true;k.fear=k.fear+45;k.rage=k.rage+8+cc//6;k.say=b('–õ’CKJEN —Ñ[.')
elseif j==k.cue then
if u(100)<=B.mugOdds()then k.fear=k.fear+30;k.say=({b('˙ sViZ“Û'),b('˝eANFAu —çwK.'),b('˙ OJ À‡.'),b('ı T…WDÈG–¢LIuﬂPd.')})[j]
else k.fear=k.fear+10;k.rage=k.rage+10;k.say=b('ıLﬁKŸFﬁƒEÒU].')end
else k.rage=k.rage+22+cc//5;k.say=({b('˙›zÌu“ÁEOZ=.'),b('€PDÚ…jFAuPd XYÔ.'),b('˙*oPŸÿDIB‡·.'),b('€WQZAÿ.')})[j]end
k.fear,k.rage=L(100,k.fear),L(100,k.rage)local bB=k.knife and 2 or 1
if k.rage>=100 then
cd(g,8+bB*6)if k.knife and u(100)<=22 then
am.kills=am.kills+1;aH(8);dB(f,k.n);cd(g,30);f.stress=O(f.stress+35,0,100);f.mood=O((f.mood or 60)-30,0,100);am.ghost=t()+10+u(20)
local c=bs(g,b('–£'),200,90,25)if a.Past then a.Past.add(b('¯FKCXeP*L√Ú»K].'),true)end
return bH(k,true,b('˙ÕHZ=Î]G–£JqÁC…DJG–£Pd ')..a.dollars(k.n)..b('qœEdG–ßd ”.')..(c and b(' ı .')or''))
end
aH(-1)if u(100)<=O(40+cc-eE(f)-ed(),10,90)then
local bc=L(f.cash,G(f.cash*0.15)+u(6));f.cash=f.cash-bc;f.health=v(6,f.health-12-J(cc/4));f.stress=O(f.stress+12,0,100)local c=bs(g,b('¿ '),30,7,10)
return bH(k,false,b('˙ ÓJ=WZG€ MC ')..(bc>0 and b('FB A')..a.dollars(bc)..b('ﬂ~«P√CR.')or'.')..(c and b(' ¿X^ÕﬂDÈ.')or''))
end
f.health=v(6,f.health-5)return bH(k,false,b('˙ XYÔPd› DUCAKJÎNG˛S¡ﬂJWR.')..(bs(g,b('¿ '),30,7,0)and b(' –ßL’› J uR¡rDV⁄.')or''))
elseif k.fear>=100 then
cd(g,8+bB*8);dB(f,k.n);aH(2+bB);f.stress=O(f.stress+6+bB*5,0,100)local c=bs(g,b('–ì¡'),40+k.n,10+bB*9)return bH(k,true,b('˙ XJ›S¡WjG˝yB')..a.dollars(k.n)..'. '..(c and b('¯B DrDV.')or b('–® .')))
elseif k.left<=0 then
cd(g,8);local bf=u(100)<=a.Odds.run(60)local c=not bf and bs(g,b('¿ '),30,7,40)return bH(k,false,b('–ò-BBƒS*Q≈I —Ñ[G')..(c and b('–£»…ƒG–ëNW.')or b('€ﬂAÿOF*DA≈T.')))
end
k.cue,k.v=u(4),u(2)return true
end)end
end,
[79]=function()
return function(r,l,d,i)r.path({l+4*i,d+5*i,l+9*i,d+9*i});r.limb(l-18*i,d+13*i,7*i,l+8*i,d+8*i,6*i,2)
for e=0,3 do r.path({l+(-19+e*12)*i,d-2*i,l+(-14+e*12)*i,d-2*i});r.shape(r.soft({l+(-25+e*12)*i,d-(20+(e%3>0 and 4 or 0))*i,l+(-13+e*12)*i,d-(20+(e%3>0 and 4 or 0))*i,l+(-13+e*12)*i,d+8*i,l+(-25+e*12)*i,d+8*i}),2)end
r.lines(l-16*i,d+24*i,34*i,26*i,3);r.box(l-17*i,d+24*i,35*i,26*i)
r.shape(r.soft({l-27*i,d-20*i,l+25*i,d-20*i,l+25*i,d+18*i,l+14*i,d+27*i,l-14*i,d+27*i,l-27*i,d+18*i},2),2)end
end,
[80]=function(cy,dq)
return function(r,c,bI)if bI and c==1 then
r.ball(393,262,4);r.ball(401,262,4);r.solid(378,268,38,4);r.shape(r.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do r.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
r.shape(r.soft({340,312,430,310,440,322,412,342,366,344},2),3);r.lines(356,344,44,22,3);r.box(354,344,48,22)elseif bI then cy(r,392,300,1.25);for e=0,9 do local j=e*0.6283;r.path({396+math.cos(j)*50,292+math.sin(j)*46,396+math.cos(j)*(60+e%2*8),292+math.sin(j)*(56+e%2*8)})end
elseif c==1 then dq(r,366,296,1);dq(r,428,302,-1)for z=0,1 do for e=0,2 do local j,C=340+z*114,276+e*16;r.path({j,C,j+(z==0 and-5 or 5),C+4,j,C+8})end end
elseif c==2 then
r.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});r.lamp(396,350,104)
for e=0,8 do local j=e*0.7;r.path({396+math.cos(j)*18,254+math.sin(j)*16,396+math.cos(j)*27,254+math.sin(j)*24})end
for M=0,8 do r.path({330,236+M*15,366,246+M*12})end;for M=0,8 do r.path({336+M%2*14,238+M*15,336+M%2*14,252+M*14})end;r.path({366,232,366,352})
for M=0,2 do for e=0,4 do r.path({336+e*27+M%2*12,354+M*6,350+e*27+M%2*12,354+M*6})end end
elseif c==3 then cy(r,364,292,0.98);cy(r,430,298,0.98)else
r.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do r.path({386+e*5,296+e*6,396+e*3,290+e*7})end
r.limb(352,352,17,398,304,13,3);r.ball(404,344,4);r.ball(404,360,4)r.path({396,232,392,366});r.lines(332,234,62,132,4);r.slope(396,236,66,128,7)end
end
end,
[81]=function(dI,H,a8,b,B,am,y,a,J,cB)
return function()local k,r=am.m,a.Pen
if not k then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b('¿'),k.over and(k.win and b('')or b(' '))or b('~V@EQ≈f')..k.left)local c=k.over and(k.win and 1 or 3)or k.cue
r.show('lane',8,92,471,372,function()
r.mark(r.oval(198,264,82,108,24));r.mark({92,376,112,342,160,328,236,328,286,342,304,376})r.lamp(62,346,214)r.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for z=-1,1,2 do local l=240+z*232
for M=0,12 do local j,C=92+M*20,150+M*12;r.path({l,j,l-z*150,C});for h=0,3 do local q=(h+(M%2)*0.5)/4;if q<1 then r.path({l-z*150*q,j+(C-j)*q,l-z*150*q,j+20+(C+12-j-20)*q})end end end
r.mark({l,92,l-z*150,150,l-z*150,300,l,352})end
for e=0,2 do r.house(206+e*36,300,26+e%2*6,true)end
for M=0,5 do local d=306+M*M*2.6;for e=0,11 do local i=20+M*9;local l=240+(e-5.5+M%2*0.5)*i;r.path({l-i*0.4,d+2,l-i*0.2,d,l+i*0.2,d,l+i*0.4,d+2})end end
end)a.rest()local D=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..k.k..k.n,fem=k.k==4,age=({34,52,41,74,61})[k.k],craftId=({11,16,21,12,14})[k.k]},(c==3 or k.rage>k.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
r.show('hands'..c..(k.over and'x'or''),330,232,464,366,function()a.pause(3);B.hands(r,c,k.over)end)a.oy=D
if a.dry then return end
if k.over then
a.wrap(k.say,372,444,28,8)a.btn(8,610,464,68,b('–£'),function()H.tx(function()am.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b('˜'),k.fear,100);a.bar(388,b('–ó'),k.rage,100)local d=a.wrap(k.say and cB(k.say)or'',420,404,21,2)a.bold(16,464,cB(y(a8[k.cue][k.v])),448,21)for e,s in ipairs(dI)do a.btn(8+(e-1)%2*236,498+J((e-1)/2)*60,228,55,cB(y(s)),function()B.answer(e)end)end
a.btn(8,620,228,54,k.knife and b('¯ÊﬂC ≈')or b('˝·»]'),function()if k.knife then a.err=b('ıeE]BPdRN.')else B.answer(5)end end)a.btn(244,620,228,54,b('˙'),function()H.tx(function()am.m=nil;return true end);a.err=b('€ oZpIA‰ZFXihd.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[82]=function(H,dJ,b,dZ,am,a,n,ee,t)
return function(e,dr)local g,f=n.S(a.hero),a.person
local C,h=dJ[e],dZ[dr]
if#am.gang<e then a.err=b('¯ ˆ: ')..e..'.';return false end
if am.bigDay and t()-am.bigDay<30 then a.err=b('¿‘C‰⁄ESB[Eƒ»f').. 30-(t()-am.bigDay)..'.';return false end
if not ee(35,240)then return false end
return H.tx(function()am.last,am.bigDay=t(),t();am.jobs=am.jobs+1;f.energy=f.energy-35;am.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=e,p=dr,lv=e,dark=1,back='street'})end)end
end}