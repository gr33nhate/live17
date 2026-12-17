return{[1]=function(a,dz,b7,A,er)
return function(bk,b7,eb)local Q,j,ax,N,ab=a.screen,a.center,a.sel,a.hero,a.hitCount
local O=bk[b7]a.screen,a.center,a.sel,a.hero='map',O,O,O
a.follow={path=eb and{}or bk,at=b7,key=(eb and'p'or'r')..b7..'.'..bk[#bk]}
local x,ar=pcall(function()dz.prepare();if not a.dry then dz.showmap(false)end end)a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=Q,j,ax,N,nil,ab
if not x then error(ar,0)end
if a.dry then error('ready',0)end
local be,al=er(O)local fP=A(be*80+al%2*40,200,a.cols*80-240)
al=A(al,3,a.rows-4)return function(u)local q,I=er(u);return 240+q*80+I%2*40-fP,319+(I-al)*69 end
end
end,
[2]=function(bI,bd,K,fm,bj,l,D,gn)
return function(P,R,y,z,aE,a9,_)_=_ or{}local fA,fB=bI(P,z,aE);local c6,c7=bI(y,z,aE);local eg,eh=bI(y,R,aE)local N=a9-aE
local d=_.fl or 1
local cT=N/d
local gl=l(2,D(_.wh or 5,K(cT*0.5)))if(_.nl or 0)>0 then for u=0,d-1 do gn(fA,fB,c6,c7,u*cT+cT*0.32,gl,_.nl,_.w or 2)end end
if(_.dark or 3)>0 then fm(c6,c7,eg,eh,eg,eh-N,c6,c7-N,_.dark or 3)end
bj({P,z,aE,y,z,aE,y,R,aE,y,R,a9,y,z,a9,y,z,aE,y,z,a9,P,z,a9,P,z,aE})bd({P,z,aE,y,z,aE,y,R,aE,y,R,a9,y,z,a9,P,z,a9})end
end,
[3]=function(bd,bj,l,a6)
return function(P,R,y,z,n,E,eD,ap)
local ar=0.035
P,R,y,z=P-ar,R-ar,y+ar,z+ar
ap=ap or 3
if eD=='v'then
local w=(P+y)/2
a6({y,z,n},{y,R,n},{w,R,n+E},{w,z,n+E},l(2,ap-1))bj({P,z,n,y,z,n,w,z,n+E,P,z,n,w,z,n+E,w,R,n+E,y,R,n,y,z,n})bd({P,z,n,y,z,n,y,R,n,w,R,n+E,w,z,n+E})
else
local w=(R+z)/2
a6({P,z,n},{y,z,n},{y,w,n+E},{P,w,n+E},ap+2)a6({y,z,n},{y,R,n},{y,w,n+E},{y,w,n+E},2)bj({y,R,n,y,z,n,y,w,n+E,y,R,n,y,z,n,P,z,n,P,w,n+E,y,w,n+E})bd({P,z,n,y,z,n,y,R,n,y,w,n+E,P,w,n+E})
end
end
end,
[4]=function(bd,bj,a6)
return function(P,R,y,z,n,E,ap)local ar=0.035
P,R,y,z=P-ar,R-ar,y+ar,z+ar
local br,bs=y-P,z-R
local q,I,j,i
if br>=bs then q,I,j,i=P+bs/2,R+bs/2,y-bs/2,R+bs/2 else q,I,j,i=P+br/2,z-br/2,P+br/2,R+br/2 end
ap=ap or 3
local bx,by={q,I,n+E},{j,i,n+E}if br>=bs then
a6({P,z,n},{y,z,n},by,bx,ap+2);a6({y,z,n},{y,R,n},by,by,2)bj({P,z,n,y,z,n,y,R,n,j,i,n+E,y,z,n,j,i,n+E,q,I,n+E,P,z,n})bd({P,z,n,y,z,n,y,R,n,j,i,n+E,q,I,n+E})else
a6({P,z,n},{y,z,n},bx,bx,ap+2);a6({y,z,n},{y,R,n},by,bx,2)
bj({P,z,n,y,z,n,y,R,n,j,i,n+E,q,I,n+E,y,z,n,q,I,n+E,P,z,n})bd({P,z,n,y,z,n,y,R,n,j,i,n+E,q,I,n+E})end
end
end,
[5]=function(ev,bI,K,c5,l,bk)
return function(bF,r,Q,e9)local F,e=bI(bF,r,0)if e9 then
local c,ds={},Q*0.36
for ad=0,3 do
local W=e-Q+Q*0.27*ad
local q=ds*(0.25+ad*0.25)c[#c+1]=F+q*0.45;c[#c+1]=W;c[#c+1]=F-q;c[#c+1]=W+Q*0.2;c[#c+1]=F+q;c[#c+1]=W+Q*0.2
c[#c+1]=F+1;c[#c+1]=W+Q*0.05;c[#c+1]=F+q*0.8;c[#c+1]=W+Q*0.13
end
c[#c+1]=F;c[#c+1]=e-2;c[#c+1]=F;c[#c+1]=e
bk(c);c5({F,e-Q,F-ds,e-2,F+ds,e-2})
else
local E=Q*0.36
local al=e-Q*0.62
local c,w={F,e,F,al+E},{}for ad=0,9 do
local q=math.pi/2+ad*math.pi*2/9
local M=E*(0.92+(ad*7+K(F))%3*0.1)c[#c+1]=F+M*math.cos(q);c[#c+1]=al+M*math.sin(q);w[#w+1]=c[#c-1];w[#w+1]=c[#c]end
local ad=1
while ad<E*1.5 do
local W=al+E*0.75-ad
local dR=l(0,E*E-(W-al)*(W-al))^0.5
local q,I=F+dR*0.1,F+dR*0.9
if K(ad/2)%2==1 then q,I=I,q end
c[#c+1]=q;c[#c+1]=W;c[#c+1]=I;c[#c+1]=W
ad=ad+2+ev.lod
end
bk(c);c5(w);c5({F-1,e,F+1,e,F+1,al,F-1,al})end
end
end,
[6]=function(Z,b,a,h)
return function(g,u)local dx=h.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b('¿H…[&R+')end
if Z.nuclear(g)then return b('–êZ+[—çHDÒ˘')end
for T,O in ipairs(g.cells)do
for i=1,6 do local M=h.near(O,i);if M and h.stream(O,M)then return b('–ìH—çHDÒ˘')end end
end
return(a.year<1950 or dx[g.country].fuel)and b('–£„+[–¢–≠–¶')or b('–ì –¢–≠–¶')end
if u==16 then return b('ıXqp‹+Ÿ')end
if u==17 then return b('˙DÕCpÏO')end
if u==18 then return(a.year>=1900 and dx[g.country].high>135 and g.class>2)and b('–ú')or b('¿YÈ &XU')end
return Z.placeName(u)end
end,
[7]=function(b,t)
return function(g)if not g then return{}end
if g.ghost then
local U=b('–£“˘iDFDAqY@.')return{{b('–ß'),U},{b('–óeCAKˇ'),b('¿hO»„ÕWZ.')},
{b('˛—Ñ'),b('˛ZJÕCÏi‡ÒU@.')},{b('–ë’fdD'),b('¿Q«WVFZBqH@.')},}end
local i=g.d
local eQ=i.clean>=8 and b('–£PJBAEœN @FXB¡MrNd.')
or i.clean>=5 and b('¯B◊Õ “˘ DFÿPL Ó…ˆMLAPX.')or b('–£zZU √T[pFoS∆EXiJˆÃ.')
local f9=(g.risk or 50)>=58 and b('ı L= dCSˆG')or b('¯BuHCXÊG')local e_=not g.services[3]and b('˜œ*„O˘P‘ROAV.')
or g.services[3].open==0 and b('–ú∆+[„O˘BqÊ·.')or i.care>=7 and b('–ú∆ÕCJMNFh¡ &Ê.')or b('ıNuhOVFÿL=IV[E“˘.')
local dB=t((i.clean+i.care+i.safe)/3)local eS=dB>=7 and b('ı ˘RZ ﬂwdG')or dB>=5 and b('–ëMHÕFÿLG')or b('–ñﬂyI”DFÓMNDH@G')
local fZ=(g.power or 0)>=65 and b('˜ ﬁˆM’uL.')or b('ıLjAˆ[&ˆO.')local dV=g.services[4]and g.services[4].open>0
local cx
if i.safe>=8 then
cx=dV and b('¯BˇAhMQ«FLjAK√d.')
or b('ıLjAo“˘ EAK√d.')elseif i.crimes>0 then
cx=(dV and b('¿Q«ÚDˆ[=√; ')or b('¿Y˘AyIV; '))..b('oÊCUVˆMhQh»BS+.')
else
cx=b('˙DÒUËLÒ+FENWCd.')end
return{{b('–ß'),eQ},{b('–óeCAKˇ'),f9..e_},{b('˛—Ñ'),eS..fZ},
{b('–ë’fdD'),cx},}end
end,
[8]=function(b,a,h,A,D,t)
return function(g)if not g or g.ghost or not g.d then return{}end
local Z,i,dm=a.Civic,g.d,g.services or{}local function a5(u)return dm[u]~=nil and dm[u].open>0 end
local function b5(ab,q,I,j,ar)return ab>=8 and q or ab>=6 and I or ab>=4 and j or ar end
local am=Z.econState(g)local bZ=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aN=t((Z.meanWeeklyWage(g)or 25)*(am.mult or 1))local ac={}local function aX(...)local E={...}if a.Story and a.Story.whyTown then E[5]=E[5]..a.Story.whyTown(g.id or h.S(g.cells[1]),E[1])end
ac[#ac+1]=E
end
aX('clean',b('–ß'),A(i.clean,1,10),b5(i.clean,b('“˘i@FXBD'),b('Â˘RZ D'),b('p‹LAPX'),b('dFX CÁ⁄T')),
b('ı ')..t(g.water or 0)..b('%,  ')..t(g.sewer or 0)..b('%F÷œ pB')..t(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(' ˝ .')or''),i.clean<=3 and b('ıiYVCjVÿˇÙ')or b('¯BeC≈ﬁT.'),
{{b('–ñ¡'),'housing'},{b('–†'),'politics'}})local cJ=a5(3)and A(i.care,1,10)or D(3,A(i.care,1,10))aX('care',b('–ú˘'),cJ,not dm[3]and b('œ*„O˘WV')or not a5(3)and b('„O˘BqÊ·')
or b5(cJ,b('NAeFL=WV'),b('hOˆMS*@'),b('L=I NV'),b('∆‘A≈Ó…V')),a5(3)and(b('ıNP e]')..(i.doctors or 0)..'.')or b('–õT[’M^Ÿ=.'),
cJ<=3 and b('–ëY’IyIf+]LTCSDE^Ù')or b('¿h¡ M$6FNPW=Rˆ ∆IyQ+[L=.'),{{b('–ë˘'),'clinic'},{b('˛ﬂSDœ'),'shop'}})
aX('safe',b('–ë’fdD'),A(i.safe,1,10),b5(i.safe,b('LjAK√d'),b('=ÁCN'),b('oÊCLŒTCSÕ'),b('KCsoCZ')),
(a5(4)and b('¿Y˘[N&VG')or b('¿Y˘AVG'))..b('¿Hr∆*BX]')..a.num(i.crimes or 0)..'.',i.safe>=7 and b('‰√ yIDH]B”DK‘A+ÍËKˆ.')or b('˜œ¡zRECDNﬁ Mw◊FÿKˇA»&Àﬁ.'),
{{b('‰√‹'),'law',1},{b('–†'),'politics'}})local bi=am.id=='boom'and 9 or am.id=='stable'and 7 or am.id=='stagnant'and 4 or 2
if aN>=40 then bi=bi+1 elseif aN<22 then bi=bi-1 end
bi=A(bi,1,10)aX('work',b('–†'),bi,a.lower(am.tag)..b(',  $')..aN..b('PW=Rˆ'),
am.desc,(g.now or 0)>0 and(b('–ì◊dCREeﬁ]')..h.product(g,1)..'.')or b('‰XUWV]◊ÁF—ÑLiADLÁÙ'),{{b('ı'),'jobs',1},{b('˜¡ '),'business',2}})
local cy=aN>0 and(bZ+14)/aN or 1
local ao=A(t(11-cy*12),1,10)aX('price',b('–¶'),ao,b5(ao,b('ﬂ¡œ'),b(''),b('eEWUS'),b('≈ESƒ'))..b('FZQB$')..bZ,
b('˛ZQBA”D[=B—ä=ˆM')..A(t(cy*100),5,200)..b('% wdEJUÒ.'),b('˛ËÂwˇTADMoVI@CZQ.'),
{{b('–ñ¡'),'housing'},{b('–ú'),'shop'}})local cR=a5(2)and 10 or(g.class or 1)>=2 and 6 or a5(1)and 4 or 1
aX('edu',b('–£¡'),cR,a5(2)and b('∆IOÍTV')or cR==6 and b('YBA~ˇ')or cR==4 and b('„EY')or b('TÃWŒ'),
b('˝Z &Ê… ∆B JUÒsP‘€N-BNB÷Ù'),a5(2)and b('–úÿKﬂ÷CwNUOÙ')or b('–óBOÍTVZuh¡[Q.'),
{{b('–£¡'),'edu_law',1},{b('–ì'),'press'}})local d1=not g.roadNet or g.roadNet==h.mainNet
local el=A(1+(d1 and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((i.road or 5)>=7 and 1 or 0),1,10)aX('way',b('–¢'),el,(g.air and b('K’FwFjY¡'))or(g.station and b('∆IœJ'))or(d1 and b('„EeBAw'))or b('e‘AV'),
b('˛∆Ee ')..(i.road or 5)..'/10.',el<=4 and b('–£»&ˆB:P«MKAAœ[KœS.')or b('˙ˆBŒEwN[EŸ=.'),
{{b('˛'),'transit',1},{b('–ê'),'transit',3}})local dI=A(t((i.clean+i.care+i.safe)/3*0.7+(g.power or 50)/100*3),1,10)aX('comf',b('–£ˆ'),dI,b5(dI,b('ﬂh⁄d'),b('wÕ*Ó'),b('ÓMHÕ'),b(' ')),
(g.power or 0)>=65 and b('˜ ﬁˆM’uL.')or b('ıLjA&ˆˆMV.'),b('˜◊…V[ D&F=˘ÕF’fdDAAV.'),
{{b('¿'),'go_walk'},{b('–õˆ'),'place',3}})return ac
end
end,
[9]=function(es,m,an,b,aW,a,A,l,t)
return function(bn)
local aj=aW.pendingReq;local c=a.person
if not aj or not c then a.screen='place';return end
local j=an.contacts[aj.idx]local cN=j and j.trust or 40
local a7=aj.tpl or 1
local H=aj.amt or 24
local cW=l(4,t(H*0.4))if not bn then a.header(b('¿ '),aj.name..' ¬∑ '..aW.friendTier(cN)..' '..cN..'/100')end
local aQ,a8,a2,a_,aZ,a4,a3
if a7==1 then
aQ=b('˚ı   ‚Äî       ($'..H..'). –ß   ˆ ,    ¡. ı?¸')
a_=c.cash>=H
aZ=c.cash>=cW
a8=b('ı -$'..H..' (+14 ,  )')a2=b('¿  -$'..cW..' (+4 )')a4=function()
c.cash=c.cash-H
local f2=(cN>=72)or(a.rollHero(100)<=75)aW.owedReturns[#aW.owedReturns+1]={name=aj.name,amt=f2 and H or t(H*0.5),fullAmt=H,dueDay=(a.elapsed or 0)+14}if j then j.trust=A(j.trust+14,0,100)end
a.log(b('˝'),b('˙ '..aj.name..' $'..H..'  .'))
end
a3=function()c.cash=c.cash-cW
if j then j.trust=A(j.trust+4,0,100)end
end
elseif a7==2 then
aQ=b('˚–•      ,   $'..H..'    ! ¿    ?¸')
a_=c.cash>=H
aZ=c.cash>=10
a8=b('ı  -$'..H..' (+10 ., +15 )')a2=b('¿ZIR√^*-$10 (-2z«Ó)')a4=function()
c.cash=c.cash-H;c.stress=A((c.stress or 0)+10,0,100)local eF=(a.rollHero(100)<=80)and H or t(H*0.6)aW.owedReturns[#aW.owedReturns+1]={name=aj.name,amt=eF,fullAmt=H,dueDay=(a.elapsed or 0)+14}if j then j.trust=A(j.trust+15,0,100)end
a.log(b('˝'),b('¿  ($'..H..')  ¡  '..aj.name..'.'))end
a3=function()c.cash=c.cash-10;if j then j.trust=l(0,j.trust-2)end
end
elseif a7==3 then
aQ=b('˚–õ      ! ¯    ¡    ($'..H..'). ˜  ,   ...¸')a_=c.cash>=H and c.energy>=30 and c.health>25
aZ=c.cash>=(H+8)a8=b('–†  (-$'..H..', -34 , +18 .)')
a2=b('¯   (-$'..(H+8)..',  )')a4=function()c.cash=c.cash-H;c.energy=l(0,c.energy-34)c.stress=A((c.stress or 0)+18,0,100);c.health=l(1,c.health-4)if j then j.trust=A(j.trust+14,0,100)end
a.log(b('˝'),b('¿      '..aj.name..' (-$'..H..', +18 .).'))end
a3=function()c.cash=c.cash-(H+8);if j then j.trust=A(j.trust+8,0,100)end
end
elseif a7==4 then
aQ=b('˚¿   ˆ  ‚Äî  /  $'..H..'      ˘. ı?¸')a_=c.cash>=H and c.energy>=26
aZ=c.energy>=18
a8=b('˙   (-$'..H..', -28 , +14 .)')
a2=b('¿ 1  (-16 , +6 ., -3 )')a4=function()c.cash=c.cash-H;c.energy=l(0,c.energy-28);c.stress=A((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if j then j.trust=A(j.trust+12,0,100)end
a.log(b('˝'),b('¿  ¡   '..aj.name..'.'))end
a3=function()c.energy=l(0,c.energy-16);c.stress=A((c.stress or 0)+6,0,100)
if j then j.trust=l(0,j.trust-3)end
end
elseif a7==5 then
aQ=b('˚¯  ,       ! ¿ ˆ   ¡  / (-$'..H..')?¬ª')
a_=(c.cash>=H or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
aZ=true
a8=b('¿  (-$'..H..', +15 ., +15 )')a2=b('¿    (+8 ., -4 )')
a4=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=l(0,c.cash-H)end
c.energy=l(0,c.energy-24);c.stress=A((c.stress or 0)+15,0,100)if j then j.trust=A(j.trust+15,0,100)end
a.log(b('˝'),b('˙ ˆ   '..aj.name..' (  ).'))end
a3=function()c.stress=A((c.stress or 0)+8,0,100);if j then j.trust=l(0,j.trust-4)end
end
else
local c_=a.Politics and a.Politics.mayorCid==aj.cid
aQ=c_
and b('˚–¢iLI◊Beﬁ! –úIr»e√*N—Ñ ◊CŒEN·? –ìe+ ÀUDE≈KNTÃFÿiC«...¸')
or b('˚–£ [&“+[·˘P e! ¿p[BŒEsOËL=WJDZ? –†rÀIœzwÊ @s!¸')a_=true
aZ=c.cash>=14
a8=c_ and b('˜   (-8% , +14 )')
or b('˝ ˘ˆ (+12 ., +14 )')a2=b('˝ $14   —Ñ  (+5 )')a4=function()if c_ and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(aj.cid,-8)else
c.hasRec=false;c.stress=A((c.stress or 0)+12,0,100)end
if j then j.trust=A(j.trust+14,0,100)end
a.log(b('˝'),b('–† ˘   '..aj.name..'.'))
end
a3=function()c.cash=c.cash-14;if j then j.trust=A(j.trust+5,0,100)end
end
end
local cc=(a7==6)and 20 or 18
if bn then
if bn~=3 and not(bn==1 and a_ and c.cash>=H*4 or bn==2 and aZ and c.cash>=H*2)then return false end
if bn==1 then a4()elseif bn==2 then a3()elseif j then j.trust=l(0,j.trust-cc)end
aW.pendingReq=nil;return true
end
if a.Talk then aQ=a.Talk.request(aj,aQ)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local e=l(250,a.wrapAt(aQ,136,76,332,27)+20)local function cU()aW.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cP(O,c1)if a.Habit and es[a7]then a.Habit.friend(a7,O,c1)end end
a.btn(8,e,464,70,a8,function()if not a_ then
a.err=b('¯CQ @Œ ~A~z[Kd*KˇA‚ÄîPLTCZ”r ~A&Î!')
return
end
m.tx(function()a4();cP(1,a8);cU()end)end)a.btn(8,e+80,464,70,a2,function()if not aZ then
a.err=b('˝CoDƒˆ‘ˇIfW =DÂ‚Äîuh¡[&ÎQ.')
return
end
m.tx(function()a3();cP(2,a2);cU()end)end)a.btn(8,e+160,464,70,b('˙ (-'..cc..' )'),function()m.tx(function()if j then j.trust=l(0,j.trust-cc)end
a.log(b('˝'),b('˙    ('..aj.name..') ‚Äî   (-'..cc..').'))
cP(3,b('˙'));cU()end)end)end
end,
[10]=function(m,C,a,A,l)
return function(c,fo)local e6=c.stats and c.stats[2]or 5
local fv=A(C.curWeight(c)/l(1,C.maxWeight(c)),0,1.5)local bV=(1.25-0.05*e6)*(1+0.4*fv)if C.trait(c,'lame')then bV=bV*(m.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then bV=bV*a.Maim.step(c)end
local cE=math.ceil(fo*bV)if(c.illness or 0)==1 then return math.ceil(cE*1.25)elseif(c.illness or 0)>=2 then return cE*2 end
return cE
end
end,
[11]=function(C,a,A)
return function(bu,go)local dc,fN,eJ=(bu or''):match('^|([^|]+)|([%d,]+)|(.*)$')local q={}for r in(fN or''):gmatch('%d+')do q[#q+1]=tonumber(r)end
local c=C.reroll()if dc and#q==10 then
c.name,c.sex,c.age=dc,q[1],q[2]
c.stats={5,A(q[3],1,10),5,5,5,A(q[4],1,10)}c.m,c.day,c.home,c.start,c.travel=q[6],q[7],q[8],q[9],q[10]c.skills={work=10,nav=q[4]*8,drive=q[5]*8,count=20}end
a.person=C.spawn(c)if dc and#q==10 then a.hero=q[9];a.sel=q[9];a.center=q[9]end
a.logbook={}for i in(eJ or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=i end
end
end,
[12]=function(bq,C,b,a,K)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=bq.parse(bq.of(c))a.header(b('ı'))local ek=280
if a.frameOn then
ek=238
a.box(160,70,160,164);bq.draw(175,84,1.3,c.look,c.age2 or C.age(c))else
a.box(144,66,192,206);bq.draw(160,88,1.6,c.look,c.age2 or c.age)end
a.btn(8,84,128,60,b('˜'),function()c.look=bq.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b('˜')or b('˜'),function()c.age2=not c.age2 and 70 or nil end)for u,i in ipairs(bq.PARTS)do
local F,e=8+(u-1)%2*236,ek+K((u-1)/2)*72
local function em(ab)d[u]=(d[u]-1+ab)%i[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(F,e,b(i[1][1],i[1][2]),228,16,true)a.btn(F,e+20,72,46,'‚Äπ',function()em(-1)end)a.bold(F+74,e+33,d[u]..' / '..i[2],80,18,true)a.btn(F+156,e+20,72,46,'‚Ä∫',function()em(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b('–ì'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[13]=function(p)
return function()local b6=p.SLOT
for u,B in pairs(p.on)do if(p.bag[B]or 0)<=0 then p.on[u]=nil end end
for B in pairs(p.off)do if(p.bag[B]or 0)<=0 then p.off[B]=nil end end
local bf
for B,ad in pairs(p.bag)do if ad>0 and b6[B]and not p.on[b6[B]]and not p.off[B]then bf=bf or{};bf[#bf+1]=B end end
if bf then table.sort(bf);for T,B in ipairs(bf)do if not p.on[b6[B]]then p.on[b6[B]]=B end end end
end
end,
[14]=function(m,C,p,b,a)
return function(B)local Q,c=p.SLOT[B],a.person
if not Q or(p.bag[B]or 0)<=0 then return false end
local bH,fO=p.on[Q],p.off[B]return m.tx(function()if bH==B then p.on[Q]=nil;for u in pairs(p.bag)do if p.SLOT[u]==Q then p.off[u]=1 end end
else p.on[Q]=B;p.off[B]=nil;if bH then p.off[bH]=1 end end
if C.curWeight(c)>C.maxWeight(c)or C.curVolume(c)>C.maxVolume(c)then
p.on[Q],p.off[B]=bH,fO;if bH then p.off[bH]=nil end
a.err=b('ı^C ∆B^⁄Pˇ.');return false
end
return true
end)end
end,
[15]=function(p)
return function(f,f1)local v=p.initTownState(f)local dK,bx,by=(f1 or''):match('^(%d+)|([^|]*)|(.*)$')if not dK then return v end
v.cash=tonumber(dK)or 100;v.stock={};v.locker={}
for dp in bx:gmatch('[^,]+')do local u,r=dp:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(r)end end
for dp in by:gmatch('[^,]+')do local u,r=dp:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(r)end end
return v
end
end,
[16]=function(m,C,aO,p,an,b,aI,a,h,l)
return function(f,X,dn)local c=a.person;local i=aO[X]local g=h.Cities()[f]if not c or not i or not g or g.ghost or a.year<i[7]then return false,b('¯=‡d')end
local v=aI.swapActiveTown(f)if(v.stock[X]or 0)<=0 then return false,b('–¢U q√~Ã')end
local ao=p.localPrice(g,i)if c.cash<ao then return false,b('¯CQ @Œ')end
if i[9]and i[9]<=(c.bagType or 0)then return false,b('ıBË≈ÏC—ç€.')end
if X==7 and c.tent and not dn then return false,b('¿JQËPf ÏC∆.')end
if not dn and not i[9]and not p.canWear(X)then
if C.curWeight(c)+i[4]>C.maxWeight(c)then return false,b('¿LŒ«uEy (ƒo‡S/◊)')end
if C.curVolume(c)+i[5]>C.maxVolume(c)then return false,b('¯CQ ∆B^')end
end
return m.tx(function()c.cash=c.cash-ao
v.stock[X]=v.stock[X]-1
v.cash=v.cash+ao
v.dirty=true
if dn then
v.locker[X]=(v.locker[X]or 0)+1
elseif i[9]then
c.bagType=l(c.bagType or 0,i[9])elseif X==1 then c.rations=(c.rations or 0)+1
elseif X==2 then c.meds=(c.meds or 0)+1
elseif X==7 then c.tent=true
else p.bag[X]=(p.bag[X]or 0)+1 end
an.record(f,'item_'..X,'$'..ao,b(''),true)return true
end)end
end,
[17]=function(m,aO,p,b,aI,a,h,K,l)
return function(f,X)local c=a.person;local i=aO[X];local g=h.Cities()[f]
if not c or not i or not g or g.ghost or not p.hasItem(X)then return false end
local v=aI.swapActiveTown(f)local bl=l(1,K(p.localPrice(g,i)*0.55))if(v.cash or 0)<bl then return false,b('ı SC◊A @Œ')end
return m.tx(function()
if X==1 then c.rations=c.rations-1
elseif X==2 then c.meds=c.meds-1
elseif X==7 then c.tent=false
else
p.bag[X]=p.bag[X]-1
if p.bag[X]<=0 then p.bag[X]=nil end
end
c.cash=c.cash+bl
v.cash=v.cash-bl
v.stock[X]=(v.stock[X]or 0)+1
v.dirty=true
return true
end)end
end,
[18]=function(m,p,an,b,a,h,l,t)
return function(f,af)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
local cs=c.rentDebt or 0
if cs>0 and c.cash>=cs then m.tx(function()c.cash=c.cash-cs;c.rentDebt=0;a.lastMsg=b('˜·Ê*Y B~¡ ◊@]')..a.dollars(cs);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b('˜+JBKfTCY B~¡]')..a.dollars(c.rentDebt)end
local b8=p.weeklyRoomRent(g)if not b8 then return false end
local cC=af=='dorm'and l(3,t(b8*0.65))or af=='apt'and t(b8*1.65)or b8
local ca=af=='dorm'and 0 or cC
if c.cash<ca then return false,b('¯Ï@ J B1W=.]')..a.dollars(ca)end
return m.tx(function()if p.lease then p.terminateLease()end
c.cash=c.cash-ca
p.lease={cid=f,kind=af or'room',weekly=cC,monthly=cC*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=ca,nightsLived=0}c.housing='rent';c.homeCid=f
an.record(f,'rent','$'..cC..b('/'),b(' '),true)return true
end)end
end,
[19]=function(p,a,l,D,t)
return function()local au=p.lease;local c=a.person
if not au or not c then return 0 end
local aK=t(au.unpaidExact-1e-9)if aK<=0 then return 0 end
au.unpaidExact=l(0.0,au.unpaidExact-aK)local d8=D(c.cash,aK)c.cash=c.cash-d8
local bz=aK-d8
if bz>0 then
local dP=D(au.deposit or 0,bz)au.deposit=(au.deposit or 0)-dP
bz=bz-dP
if bz>0 then c.rentDebt=(c.rentDebt or 0)+bz end
end
return aK
end
end,
[20]=function(m,Z,p,b,a,h,l,t)
return function(f)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or p.ownedHome[f]then return false end
local ao=p.homePrice(g)if not ao then return false,b('–óyIZB≈”ﬁˆ.')end
if c.cash<ao then return false,b('˝  ')..a.dollars(ao)end
return m.tx(function()if p.lease and p.lease.cid==f then p.terminateLease()end
c.cash=c.cash-ao
local bZ=Z.monthlyRoomRent(g)or 40
p.ownedHome[f]={cond=8,upkeep=l(4,t(bZ*0.18)),tenant=false,rentRate=bZ}p.syncHousing()
a.log(b('˝'),b('˛    . '..h.title(g)..'  '..a.dollars(ao)..'.'))return true
end)end
end,
[21]=function(m,C,aO,p,b,a)
return function(v,B)local c,i=a.person,aO[B]if(B==7 and c.tent)then a.err=b('¿JQËPf ÏC∆.');return end
if not p.canWear(B)and(C.curWeight(c)+i[4]>C.maxWeight(c)or C.curVolume(c)+i[5]>C.maxVolume(c))then
a.err=b('¯CKˇVÃP .');return
end
m.tx(function()v.locker[B]=(v.locker[B]or 1)-1;v.dirty=true
if v.locker[B]<=0 then v.locker[B]=nil end
if B==1 then c.rations=(c.rations or 0)+1
elseif B==2 then c.meds=(c.meds or 0)+1
elseif B==7 then c.tent=true
else p.bag[B]=(p.bag[B]or 0)+1 end
end)end
end,
[22]=function(C,aO,p,b,aI,a,h,K,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local v=aI.swapActiveTown(f)a.header(b('–ú'),b('–ë ')..C.curWeight(c)..'/'..C.maxWeight(c)..b(' , ')..C.curVolume(c)..'/'..C.maxVolume(c)..b('   › SB◊A$')..(v.cash or 0))
local bJ={}for T,i in ipairs(aO)do
if a.year>=i[7]and((v.stock[i[1]]or 0)>0 or p.hasItem(i[1]))then bJ[#bJ+1]=i end
end
if#bJ==0 then a.wrap(b('¿YAD]U^ˆB≈U⁄.'),120,444,26)end
local q,I=a.pager(630,#bJ,6)for u=q,I do
local i=bJ[u]local e=72+(u-q)*92
local ed=p.localPrice(g,i)local cv=v.stock[i[1]]or 0
local dS=p.hasItem(i[1])a.card(8,e,464,86)a.bold(16,e+5,b(i[2],i[3]),300,19)a.text(318,e+7,i[4]..b('  ¬∑ ')..i[5]..b(' '),146,16,true)
a.text(16,e+27,p.note(i[1]),440,16)a.text(16,e+56,cv..b(' .')..(dS and b(' ¬∑ ')or''),124,16)if dS and not i[9]then
a.btn(144,e+44,114,40,b('¿H»$')..l(1,K(ed*0.55)),function()local x,U=p.sell(f,i[1]);a.err=not x and(U or b('¯ .'))or nil
end)end
if cv>0 then
a.btn(260,e+44,98,40,b('¯ '),function()local x,U=p.buy(f,i[1],true);a.err=x and b('˛@EA&N@EoNOC(˚–ñ~¡¸).')or U
end)a.btn(360,e+44,110,40,b('˛ $')..ed,function()
local x,U=p.buy(f,i[1],false);a.err=not x and U or nil
end)end
end
a.bottom(a.go('place'))end
end,
[23]=function(m,aO,p,b,aI,a,h,l,D,t,gd)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
p.syncHousing()
local aG=p.weeklyRoomRent(g)or 8
local v=aI.swapActiveTown(f)local T,dk,f6=a.Week.shelterInfo(c)a.header(b('–ñ¡'),b('˜: ')..dk..'  ¬∑  +'..f6..b('  '))local bY=p.props(f)
a.tabs({b('–ì '),b('–ú¡ ¡')..(#bY>0 and' ¬∑ '..#bY or''),b('–•')})local au=p.lease
local ag=p.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b('¿fﬂY B~¡]$')..c.rentDebt,function()
if c.cash<=0 then a.err=b('˝@ŒWV.');return end
m.tx(function()local F=D(c.cash,c.rentDebt);c.cash=c.cash-F;c.rentDebt=c.rentDebt-F end)end)e=e+62
end
if au and au.cid==f then
local aV=au.weekly or aG
a.card(8,e,464,62)a.bold(16,e+6,(au.kind=='dorm'and b('˛ËÂwˇT')or au.kind=='apt'and b('˜—ä¡+[…N')or b('˛'))..' ¬∑ $'..aV..b('/'),444,19)
a.text(16,e+34,b('¯√@EÌQC$')..math.ceil(au.unpaidExact-1e-6)..b('  ¬∑   $')..(au.deposit or 0),444,17)e=e+70
a.btn(8,e,464,54,b('˜—ä»(N¡ME)'),function()a.confirm(b('˜—ä?'),b('˝Up qHVÃFJ q¡ÃP^¡MY.')..((ag or f==c.home and not c.noKin)and''or b(' ¯»yI ŒÙ')),function()m.tx(p.terminateLease)end,b('˜—ä'))
end)e=e+66
if ag then a.wrap(b('˜œ¡ ~¡P —çts[ÿﬁQ:P◊Ë˚–ú¡ ~¡¸.'),e,444,23)end
else
if ag and not ag.tenant then
a.card(8,e,464,62,function()a.estate=ag;a.screen='estate'end)
a.bold(16,e+6,b('–ñ  : ')..a.Market.homeName(ag),420,19)a.text(16,e+34,b('‡OC')..ag.cond..b('/10 ¬∑WTFwiN⁄'),420,17)a.bold(446,e+18,'‚Ä∫',22,26)e=e+70
elseif c.housing=='relatives'then e=a.wrap(b('–ñ¡C HÕFyQdG–úÿ⁄IY‹&Rd.'),e,444,23)+8
elseif ag then e=a.wrap(b('˜œ¡ ~¡^ﬁdG˜OTCY‘”ˇC~AÍOyI^CL’ ˚–ú¡ ~¡¸.'),e,444,23)+8 end
local aS={{'dorm',b('˛ËÂwˇT'),l(3,t(aG*0.65)),0,'+60'},
{'room',b('˛'),aG,aG,'+75'},{'apt',b('˛'),t(aG*1.65),t(aG*1.65),b('+75, ')},}for T,_ in ipairs(aS)do
a.card(8,e,464,62)a.bold(16,e+6,_[2]..' ¬∑ $'.._[3]..b('/'),320,19)
a.text(16,e+34,b('XHDI').._[5]..(_[4]>0 and b(' ¬∑  $').._[4]or b(' ¬∑  ')),320,16)a.btn(350,e+6,116,50,b('˜'),function()local x,w=p.startLease(f,_[1]);a.err=not x and w or nil
end)e=e+68
end
end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b('˛T]…iAZ'),a.go('homes'))end
elseif a.filter==2 then
if#bY==0 then a.wrap(b('ı —çZ eCPf OŒEVG˛TC~¡:PW¡ ÿﬂ~Aﬁ»ŒEsFBtAE√S.'),212,444,26)end
local q,I=a.pager(640,#bY,5)for u=q,I do
local N=bY[u]local W=208+(u-q)*84
a.card(8,W,464,78,function()a.estate=N;a.screen='estate'end)a.bold(18,W+8,a.Market.homeName(N),300,20)a.bold(322,W+8,b('. ')..N.cond..'/10',120,18,true)
a.text(18,W+42,N.tenant and N.cond>=3 and(((N.mode=='beds'or N.mode=='rooms')and b('   ¬∑ +$')or b('  ¬∑ +$'))..p.rentIncome(N,g)..b('/'))or N==ag and c.housing=='own'and(b('  ¡')..(a.Home.roomIncome(N,g)>0 and b(' ¬∑ ˘ +$')..a.Home.roomIncome(N,g)or''))or a.Home.roomIncome(N,g)>0 and b('  ¬∑ +$')..a.Home.roomIncome(N,g)or b('DVF„ENX'),420,18)
a.bold(446,W+26,'‚Ä∫',22,26)end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b('˛ ˇ¡'),a.go('homes'))end
else
a.bold(16,e,b('¯BNOAÂ—çZ e'),448,18)e=e+30
local bw={}for B,cv in pairs(v.locker or{})do if cv>0 then bw[#bw+1]=B end end
table.sort(bw)if#bw==0 then a.wrap(b('¿DG˙NﬂˇIˆBÿÂÙ'),e,448,24)end
local q,I=a.pager(716,#bw,8)for u=q,I do
local B=bw[u];local i=aO[B]a.btn(8,e+(u-q)*58,464,52,b('–ó: ')..b(i[2],i[3])..' x'..v.locker[B],function()gd(v,B)end)
end
end
a.bottom(a.go('place'))end
end,
[24]=function(b,a,aB)
return function()local c=a.person
a.header(b('¿◊W=R'))local M=a.Jobs and a.Jobs.current
local ep=(M and M.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local aG=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bu=a.Events and a.Events.foodExtra()or 0
local eq=(aB.foodPlan+bu)*7
local bN=0
for T,ax in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ax.principal>0 then bN=bN+ax.weeklyPay end end
local d3=ep-aG-eq-bN
a.bold(16,76,b('–óB=Rˆ]')..(d3>=0 and'+'or'')..a.dollars(d3),448,24)a.text(16,110,b('JUÒC')..a.dollars(ep)..b(' ¬∑ ¡ ')..a.dollars(aG)..b(' ¬∑  ')..a.dollars(eq)..(bN>0 and(b(' ¬∑  ')..a.dollars(bN))or''),448,17)
local function ef(e,gh,aS,cM,f5)a.bold(16,e,gh,448,18)for O,_ in ipairs(aS)do
local F=8+(O-1)*157
a.btn(F,e+26,150,60,_[2],function()f5(_[1])end)if _[1]==cM then a.box(F+3,e+29,144,54);a.ink(F+6,e+78,138,5)end
end
end
ef(146,b('˛ÌN&Q'),{{'mentor',b('–£')},{'normal',b('˙')},{'hard',b('˜ÍHd')}},aB.tempo,function(r)aB.tempo=r;a.dirty=true end)
a.text(16,236,aB.tempo=='mentor'and b('+÷ÌND¡MÓDFJUÒC-10%')or aB.tempo=='hard'and b(' +15%, ¡ ')or b('wdCJUÒCADJ‡'),448,17)
ef(268,b('˛uTQ[(z@)'),{{2,b('˜ $')..(2+bu)},{4,b('˜ $')..(4+bu)},{7,b('˙ $')..(7+bu)}},aB.foodPlan,function(r)aB.foodPlan=r;a.dirty=true end)local dC,dk,a1,L=aB.balance(c)
a.line(14,368,466,368)a.bold(16,378,b('–•QMÚ~')..': '..(dC>=0 and b('')or b('')),448,20)local U=b('¯: ')..dk..b(',  ¡ +')..a1..(L>0 and(b('F@BqN ')..L)or'')..'. '
if dC<0 then U=U..(a1<=24 and b('˜+JB+TCÊW YU.')or b('˜ .'))end
a.wrap(U,408,444,25,3)local c3=aB.remainingDays
if c3>0 then
a.btn(8,490,464,58,b('˝ﬂL…ÕCO]')..c3,function()aB.advanceTurn(c3)end)
end
a.btn(8,556,228,64,b('¯'),function()aB.advanceTurn(7)end)a.btn(244,556,228,64,b('–ú˘'),function()a.confirm(b('¿Hﬂ30z*K?'),b('ıiVCﬂE—çZu◊ƒÔs[‡ÒUTÃ^jFyÚTÃPd]Y’FYFrFOCoN&Ù'),function()aB.advanceTurn(30)end,b('¿Hﬂy˘'))
end)a.bottom(a.go('deals'))end
end,
[25]=function(Z,J,a,h,K,l,D)
return function(bg,fX)local aF={}local bR,bS=h.xy(a.hero)for f,j in ipairs(h.Cities())do
if f~=bg and not j.ghost then
local am=Z.econState and Z.econState(j)or{id='stable',tag=''}if am.id~='decline'then
local aD=J.listVacancies(f,fX,false)if#aD==0 then aD=J.listVacancies(f,nil,false)end
if#aD>0 then
local ce={}for T,r in ipairs(aD)do
if not a.person or(a.person.edu or 1)>=(r.reqEdu or 1)then ce[#ce+1]=r end
end
local de=#ce>0 and ce or aD
table.sort(de,function(q,I)return q.weeklyPay>I.weeklyPay end)local aw=de[((f-1)%D(3,#de))+1]local be,al=h.xy(j.cells[1])local dN=l(5,(math.abs(bR-be)+math.abs(bS-al))*5)local L=h.routeCost(j.cells[1])or(dN*3)local ch=(j.services and j.services[2]and j.services[2].open>0)and true or false
local gg=am.id=='boom'and 220 or am.id=='stable'and 120 or 40
aF[#aF+1]={cid=f,city=j,hex=j.cells[1],distKm=dN,econId=am.id,econTag=am.tag,count=#aD,sample=aw,hasUni=ch,score=gg+aw.weeklyPay-K(L*0.8),}end
end
end
end
table.sort(aF,function(q,I)return q.score>I.score end)return aF
end
end,
[26]=function(J,a)
return function()local M=J.current;local c=a.person
if not M or not c or(M.weeksWorked or 0)<2 then return nil end
local ez=J.listVacancies(M.cid,nil,true)local aw=nil
for T,r in ipairs(ez)do
if r.craftId==M.craftId and(J.role(r.roleId)[2]=='mil')==(J.role(M.roleId)[2]=='mil')and(r.tier or 1)>(M.tier or 1)and r.weeklyPay>M.weeklyPay then
local x=J.evaluate(c,r)if x and(not aw or r.weeklyPay>aw.weeklyPay)then aw=r end
end
end
return aw
end
end,
[27]=function(m,J,an,b,a)
return function(Y)local c=a.person
local x,T,U=J.evaluate(c,Y)if not x then return false,U end
return m.tx(function()local f8=J.current and J.current.lastShiftDay
if J.current then J.quit(J.current.cid==Y.cid and J.current.employer==Y.employer)end
J.current={lastShiftDay=f8,cid=Y.cid,roleId=Y.roleId,craftId=Y.craftId or 3,
posTitle=Y.title,tier=Y.tier or 1,employer=Y.employer,basePay=Y.basePay or Y.weeklyPay,weeklyPay=Y.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=Y.load,leaveUntil=0,idle=0,raises=0,}c.job=Y.roleId
c.jobTitle=Y.title..' ¬∑ '..Y.employer
an.record(Y.cid,'jobs',Y.title..' $'..Y.weeklyPay..b('/'),Y.employer,true)a.lastMsg=b('ıih⁄]')..Y.title..' ($'..Y.weeklyPay..b('/)')if a.log then a.log(b('–†'),b('–£  : '..Y.title..' ('..Y.employer..', $'..Y.weeklyPay..'/).'))end
return true
end),U
end
end,
[28]=function(m,J,b,a,D,t)
return function()local M=J.current;local c=a.person
if not M or not J.leaveCallback then a.screen='map';return end
local e0=t(M.weeklyPay*D(5,M.shiftsDone or 0)/5)a.header(b('–†&BLMÂe!'))a.card(8,72,464,128)a.bold(16,82,(M.posTitle or b('˜'))..' ('..M.employer..')',444,19)a.wrap(b('ı     —ç  ($'..M.weeklyPay..'/). ¯       '..J.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('–£,  ¡ (+$'..e0..')  '),function()
local cL=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()J.quit()end)cL()end)local dG=(M.weeksWorked or 0)>=1 or(M.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dG and b('ı⁄I&Ì’ QWB7z*AQ')
or b('˙Ì‚Äî‘CLœ*KdW=R'),function()if not dG then a.err=b('˙N&C&[i1W=Rˆz[&S');return end
local cL=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()M.leaveUntil=(a.elapsed or 0)+7 end)cL()end)a.btn(8,384,464,64,b('˙DQÃP eC(&OIK’À)'),function()J.leaveCallback=nil;a.screen='place'end)end
end,
[29]=function(m,Z,C,J,b,a,h,K,D)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local am=Z.econState and Z.econState(g)or{id='stable',tag=b('˜')}a.header(b('–†'),h.title(g)..' ¬∑ '..am.tag)a.tabs({b('–†¡'),b('˛'),b('–†'),b('–ì')})
local cK=a.filter or 1
if cK==4 then
a.bold(16,208,b('–ò^ V]Cf ˇMˆ'),448,18)local aF=J.findRegionalLeads(f,nil)if#aF==0 then
a.wrap(b('ı “ eﬁ^f E‚ÄîWU «ÕWePuyC≈&@.'),238,444,20)
else
local q,I=a.pager(716,D(#aF,15),5)for O=q,I do
local as=aF[O];local e=236+(O-q)*95
local gi=as.hasUni and b(' ¬∑ ı–£–ó')or''a.card(8,e,464,88)a.bold(16,e+7,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' ')..gi,322,17)
a.text(16,e+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),322,16)a.text(16,e+58,as.sample.employer..b(' ¬∑ : ')..as.count,322,16)a.btn(338,e+18,124,52,b('ı  >'),function()a.sel=as.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if J.current then
local M=J.current
local eU=C.craftLevel(c,M.craftId or 3)local eT=C.craftWageBonusPct(c,M.craftId or 3)local bX=J.findPromotion()a.card(8,204,464,88)a.bold(16,208,(M.posTitle or c.jobTitle or b('–†'))..' ¬∑ '..J.tierLabel(M.tier or 1),320,16)
a.text(16,232,M.employer..' ¬∑ $'..M.weeklyPay..' (+'..eT..'%)',320,16)local cw,cX=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(M)and a.Hands.take
if cw then a.btn(8,296,cX and 228 or 464,46,a.Runs.cur and b('ı ')or cw=='call'and b('ı')or b('–†'),a.go('run'))end
if cX then a.btn(cw and 244 or 8,296,cw and 228 or 464,46,a.Hands.ready()and b('–¢«dCR')or b('–¢«dCR]K'),cX)end
a.text(16,256,C.craftName(M.craftId)..': '..eU..'/100 ¬∑ '..b('˜ ')..M.shiftsDone..'/5',320,15)
if bX then
a.btn(334,206,130,40,b('¿'),function()a.confirm(b('¿h⁄IK÷O?'),bX.title..' ¬∑ $'..bX.weeklyPay..b('/=G˜f Pf $')..M.weeklyPay..'.',function()local x,w=J.apply(bX);a.err=not x and w or nil
end,b('¿'))end)end
a.btn(334,bX and 248 or 226,130,40,b('–£'),function()a.confirm(b('–£?'),M.employer..'. '..b('ıiKTCN¡MB&N&ÒÕC@iA‡ÒVyI’ JUÒ.'),function()
m.tx(function()J.quit()end)end,b('–£'))end)end
local aD=J.listVacancies(f,cK)local dl=J.current and 350 or 204
local fV=K((712-dl)/80)local dO,fs=a.pager(716,#aD,fV)local fQ=a.pageMax
local e1={'–ì—Ä–∞–º–æ—Ç–∞','–®–∫–æ–ª–∞','–ö–æ–ª–ª–µ–¥–∂','–í–£–ó'}
local e2={'Basic','School','College','Univ.'}for u=dO,fs do
local r=aD[u]if r then
local e=dl+(u-dO)*80
a.card(8,e,464,74)local eE=(r.bonusPct or 0)>0 and(' (+'..r.bonusPct..'%)')or''local e4=(a.ru and e1 or e2)[r.reqEdu or 1]
a.bold(16,e+6,r.title..' ¬∑ $'..r.weeklyPay..b('/')..eE,322,17)local fw=r.load==3 and b('¡')or r.load==2 and b(' ')or b('')a.text(16,e+29,r.employer..' ¬∑ '..fw,322,16)a.text(16,e+50,b(': ')..e4..' ¬∑ '..C.craftName(r.craftId),322,16)
a.btn(340,e+12,122,50,b('–£DHTÃ'),function()local x,U=J.apply(r)a.err=not x and U or nil
end)end
end
if fQ>1 then
elseif#aD<=1 then
local az=dl+(#aD*80)+8
if#aD==0 then
a.wrap(b('ı —ç       —Ñˆ ('..am.tag..'). ˙—ä      :'),az,444,20)az=az+70
else
a.bold(16,az,b('ı VCM‚Äî „C…S*^Ÿ=:'),448,16)az=az+26
end
local aF=J.findRegionalLeads(f,cK)for O=1,D(2,#aF)do
local as=aF[O]if az+76<=712 then
a.card(8,az,464,72)a.bold(16,az+6,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' '),320,16)a.text(16,az+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),320,15)
a.btn(336,az+11,126,50,b('–ï >'),function()a.sel=as.hex;a.screen='trip'end)az=az+78
end
end
end
a.bottom(a.go('place'))end
end,
[30]=function(an,aI,G,a,h)
return function(cY,f7,ah,fH)local fe,gc=a.hero,a.elapsed*24+(a.hour or 8)local x,ai=a.Week.travel(cY,f7)if not x then return false end
a.hero,a.sel,a.center=ah,ah,ah
if a.Items then a.Items.onHexEnter(ah)end
G.syncHere()h.updateRoutes()local f=h.S(ah)if f then an.onArrive(f);if aI then aI.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if ai and ai.stopReason then a.err=ai.stopReason end
if a.Trip then a.Trip.met(cY)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(cY)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fH,fe,ah,gc)end
return true
end
end,
[31]=function(m,b,G,a,h,l)
return function(af,bG)local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b('¯=‡d')end
if af=='car'then
if not bG and a.year<1930 then return false,b('–êŸJÈi&Ê…ˆÃ^ 1930 .')end
if bG and a.year<1922 then return false,b('¿XLÒÕ  ˇ¡WV')end
if not bG and g.class<2 then return false,b('¯Ï@ e «')end
end
local ao=af=='cart'and 38 or af=='boat'and 46 or(bG and 145 or 320)if c.cash<ao then return false,b('¯ ')..a.dollars(ao)end
return m.tx(function()c.cash=c.cash-ao
local cA=1
for T,r in ipairs(G.vehicles)do cA=l(cA,r.id+1)end
G.vehicles[#G.vehicles+1]={id=cA,kind=af,hex=a.hero,cond=bG and 5 or 9,fuel=af=='car'and(bG and 8 or 20)or 0,}G.activeVid=cA
G.syncHere()return true
end)end
end,
[32]=function(m,b,G,a,D)
return function(r)local c=a.person
if not r or not c then return false end
local bD=G.tank and G.tank(r)or 20
if r.kind=='car'and(r.fuel or 0)<bD then
if c.cash<5 then return false,b('¯Ïÿ$5WB€“œ')end
return m.tx(function()c.cash=c.cash-5;r.fuel=bD;G.syncHere();return true end)end
if r.cond<9 then
local dU=a.Items and a.Items.hasItem(9)local L=dU and 0 or G.fixCost and G.fixCost(r)or 14
if c.cash<L then return false,b('¯ÏiqDA~A$')..L end
return m.tx(function()if dU then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-L end
r.cond=D(10,r.cond+4)G.syncHere()return true
end)end
return false
end
end,
[33]=function(b,a,h,l,aM,t)
return function(bg,aU)
local aP,bc=h.Cities()[bg],h.Cities()[aU]if not aP or not bc or aP.ghost or bc.ghost or bg==aU then return{}end
local dt,dv=h.xy(aP.cells[1]);local du,dw=h.xy(bc.cells[1])local aJ=l(1,math.abs(dt-du)+math.abs(dv-dw))local ac={}if aP.roadNet and aP.roadNet==bc.roadNet and aJ<=45 then
local b0=aM(bg*13+aU,(a.elapsed or 0)+101,6)-1
local bQ=l(2,t(aJ*(a.year>=1955 and 0.45 or 0.75)))local dd=bQ>10
local bP=l(3,t(aJ*0.45))+(dd and 4 or 0)ac[#ac+1]={mode='bus',tag=dd and b('˜ ')or b('˝'),
title=b('–úeO*'),fare=bP,hours=bQ,overnight=dd,seats=b0,toCid=aU}end
if aP.railNet and aP.railNet==bc.railNet then
local fd=not aP.station or not bc.station
if fd then
ac[#ac+1]={mode='freight',tag=b('–ì«UPVS'),
title=b('–ñ/PVË(„EUÕC‡÷)'),fare=0,hours=0,seats=-1,toCid=aU}else
local b0=aM(bg*19+aU,(a.elapsed or 0)+202,8)local bQ=l(1,t(aJ*(a.year>=1955 and 0.28 or 0.40)))local bP=l(5,t(aJ*0.70))
ac[#ac+1]={mode='rail',tag=b('–ë  '),title=b('¿fÁ*K’'),fare=bP,hours=bQ,overnight=bQ>12,seats=b0,toCid=aU}end
end
if a.year>=1938 and aP.class>=3 and bc.class>=3 and aJ>=10 then
local b0=aM(bg*29+aU,(a.elapsed or 0)+303,5)-1
local bP=l(18,t(aJ*1.65))ac[#ac+1]={mode='air',tag=b('–ë '),title=b('–ê'),fare=bP,hours=l(1,t(aJ*0.12)),overnight=false,seats=b0,toCid=aU
}end
return ac
end
end,
[34]=function(m,b,a,h,l,D,di,aM)
return function(S)local c=a.person
if not S or S.seats<=0 then return false,b('–ú∆WBŒXWV')end
if c.cash<S.fare then return false,b('¯CQ @ŒWB~V')end
return m.tx(function()
c.cash=c.cash-S.fare
local eM=aM(S.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if S.mode=='air'and eM<=10 then
c.cash=c.cash+S.fare
a.Week.travel(1)return false,b('–† &@¡ -BKXi‚Äîz@AB~ œNˇ@iKdDˆ!')end
local eZ=h.Cities()[S.toCid]c.energy=l(0,c.energy-D(16,l(2,S.hours)))di(S.hours,'ride',eZ.cells[1],S.mode)return true
end)end
end,
[35]=function(C,b,G,a,h,A,l,f4,aM)
return function()
local ee=f4(a.hero)if ee<=0 and not h.city(a.hero)then
return false,b('–óyI ”’*eA[K€.')end
if(a.hour or 8)>=21 then return false,b('¯ˆWBNCO√G–õC+AdŒ.')end
local dZ=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if G.hitchKey==dZ then
return G.hitchRes.ok,G.hitchRes.msg,G.hitchRes.destHex
end
local c=a.person
local e8=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local f3=ee*10
local eO=((c.stats and c.stats[5]or 5)-5)*4
local eG=C.curVolume(c)>35 and-18 or 0
local bM=A(e8+f3+eO+eG,5,85)local E=aM(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local x=E<=bM
local ah=nil
if x then
local bh,aS=h.city(a.hero),{}for f,j in ipairs(h.Cities())do
if not j.ghost and f~=h.S(a.hero)and(not bh or bh.roadNet==j.roadNet)then
local bp=h.routeSteps(j.cells[1])if bp and bp>=2 and bp<=10 then aS[#aS+1]=j.cells[1]end
end
end
for T,N in ipairs(aS)do if N==a.sel then ah=N end end
ah=ah or aS[aM(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),l(1,#aS))]if not ah then x=false end
end
local U=x and(b('˙DÒU~ÃPXTRIE')..h.shortPlace(ah))
or b('–óB—ç€Mf Ot≈‡ÒU~[(ÿK»=ˆˇ*f).')G.hitchKey=dZ
G.hitchRes={ok=x,msg=U,destHex=ah}return x,U,ah
end
end,
[36]=function(m,C,b,G,a,h,dQ,l,D,di)
return function()local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)G.syncHere()a.header(b('˝'),h.shortPlace(a.hero))
a.tabs({b('˛'),b('–¢'),b('–ê')})if a.filter==1 then
local cb=h.S(a.sel)if not f then
a.wrap(b('˛fi∆I„E‘RO.'),216,444,26)elseif not cb or cb==f then
a.bold(16,210,b('˛Bÿ»&ˆﬁ:'),448,19)local bm={}for B,j in ipairs(h.Cities())do
if B~=f and not j.ghost then
local aw
for T,S in ipairs(G.listTickets(f,B))do if S.seats>=0 and(not aw or S.fare<aw.fare)then aw=S end end
if aw then bm[#bm+1]={j,aw}end
end
end
table.sort(bm,function(F,e)return F[2].fare<e[2].fare end)if#bm==0 then a.wrap(b('˙ˆBOŒE≈XTG˙Dˆ[KÁFœ*NKMAeBZ.'),248,444,26)end
local q,I=a.pager(716,#bm,7)for u=q,I do
local j,S=bm[u][1],bm[u][2]local e=242+(u-q)*67
a.card(8,e,464,62,function()a.sel=j.cells[1];a.page=1 end)a.bold(16,e+7,h.title(j),330,20)a.text(16,e+35,S.title..' ¬∑ ~'..S.hours..b(' ')..' ¬∑ '..h.title(h.Countries()[j.country]),340,16)
a.bold(366,e+18,b(' $')..S.fare,96,20,true)end
else
a.bold(16,212,b('˝ . ')..h.title(h.Cities()[cb]),290,21)a.btn(320,206,152,42,b('˝«Ceﬁ'),function()a.sel=a.hero end)local cl=G.listTickets(f,cb)
if#cl==0 then
a.wrap(b('¿EwˇOWV]—çA∆B≈qie*~ARjG–úÿLy∆Iz«Z eÙ'),262,444,26)end
for O,S in ipairs(cl)do
local e=258+(O-1)*96
a.card(8,e,464,88)a.bold(16,e+8,S.title,316,20)if S.seats<0 then
a.text(16,e+42,b('¿fÁ ~VUWV'),316,18)else
a.text(16,e+36,'$'..S.fare..' ¬∑ '..b('  ')..S.hours..b(' ')..(S.overnight and b('FWŒZ')or''),316,18)
a.text(16,e+60,S.seats>0 and(b('wXÕ ∆]')..S.seats)or b('oŒX[∆WV'),316,17)if S.seats>0 then
a.btn(334,e+16,128,56,b('˛'),function()dQ(h.Cities()[S.toCid].cells[1],function()local x,U=G.buyTicket(S)
if not x then a.err=U end
end)end)end
end
end
end
elseif a.filter==2 then
local bh=G.vehiclesAt(a.hero)local e=208
local q,I=a.pager(716,#bh,2)for O=q,I do
local r=bh[O]local bD=G.tank(r)a.card(8,e,464,162)a.bold(16,e+7,G.name(r)..(r.id==G.activeVid and b(' ›=VCo')or''),448,20)
a.text(16,e+33,b('‡OC')..r.cond..'/10'..(r.kind=='car'and(b(' ›€“E')..r.fuel..'/'..bD)or'')..b(' ¬∑  +')..G.spec(r)[11]..b(' '),448,17)local F,W=14,e+56
local function aT(c1,fa)a.btn(F,W,148,46,c1,fa);F=F+152;if F>400 then F,W=14,W+52 end end
if r.kind=='car'and r.fuel<bD then aT(b('–ë $5'),function()G.activeVid=r.id;local x,w=G.refuelOrRepair(r);a.err=not x and w or nil end)end
if r.cond<9 then
if f then aT(b('˜ $')..G.fixCost(r),function()a.Fix.service(r)end)end
if r.kind=='boat'or not f then if a.Items.hasItem(9)and(r.kind~='car'or r.fuel>=bD)then aT(b('–ò '),function()local x,w=G.refuelOrRepair(r);a.err=not x and w or nil end)end end
if r.kind~='boat'then aT(b('˜ ¬∑ 2 '),function()a.Fix.garage(r)end)end
end
if r.id~=G.activeVid then aT(b('–ï»o'),function()m.tx(function()G.activeVid=r.id;G.syncHere();h.updateRoutes()end)end)end
if f then
aT(b('¿H»$')..G.value(r),function()a.confirm(b('¿: ')..G.name(r)..'?',b('ıiKTC')..a.dollars(G.value(r))..'.',function()a.Market.sellVehicle(r)end,b('¿'))
end)end
e=e+170
end
if#bh==0 then e=a.wrap(b('–óyI…ŒENKBVG–úo¡MjFCi¡ ‡~.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b('–†d]ÕFKœÁFXÁ'),a.go('cars'))
end
if#G.vehicles>#bh then a.btn(8,644,464,62,b('–ìC‡Jd]A∆'),a.go('spots'))end
else
local x,U,ah=G.checkHitchhike()local e=a.wrap(U,216,444,26)if x and ah then
a.btn(8,e+16,464,64,b('˜∆I‘ÀzE')..h.shortPlace(ah),function()
dQ(ah,function()m.tx(function()C.gainCraft(c,8,0)di(D(12,l(2,(h.routeSteps(ah)or 3))),'ride',ah,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b('–ñ»ow≈ˇ¡ f'),function()
if a.Week.spend(60)then c.energy=l(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[37]=function(o,a,h,A,l,t)
return function(f)local g=h.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local d5=o.old[f]
if d5 then
local u=o.base(f)/A(t((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=t(d5*u)local w=a.Mayor
if w and o.mayorCid==f and w.debt>0 and not w.debtWk then w.debt=t(w.debt*u);w.debtWk=l(1,t(w.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=t(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=A(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[38]=function(o,a,h,l,t)
return function(f)
local g=h.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bE=o.ensureCityGov(f)local cF=o.base(f)local ey=bE>14 and l(0.55,1.0-(bE-14)*0.06)or(bE<8 and 1.10 or 1.0)local bA=t(cF*(bE/10.0)*ey)
local i=g.d or{care=5,clean=5,safe=5}local bo=t(cF*0.74+(i.care+i.clean+i.safe)*(cF*0.012))if a.Mayor then bo=a.Mayor.spending(f)end
local ag=a.Town and a.Town.revenue(f)or 0
if ag>0 then bA=bA+ag else bo=bo-ag end
return bA,bo,(bA-bo)end
end,
[39]=function(C,an,o,a,h,A,K,l,D,t)
return function(f)
local c=a.person;local g=h.Cities()[f]if not c or not g then return 0,50 end
local cf=o.getFame(f)local e3=((c.edu or 1)-1)*5
local eP=(c.stats and c.stats[5]or 5)*2
local fh=K(C.craftLevel(c,16)*0.28)local fR=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local cV=0
for T,j in ipairs(an.contacts)do if j.cid==f and(j.trust or 0)>=50 then cV=cV+1 end end
local dW=A(t(cf*0.4+e3+eP+fh+D(5,cV)*3+fR),5,96)local dX=A(g.support or 52,42,74)
return t(dW*100/l(1,dW+dX)),dX
end
end,
[40]=function(m,C,b,o,a,K,l)
return function(f)local c=a.person
if(a.elapsed or 0)==o.lastSpeechDay then
return false,b('ıiÏC÷DÛŒX[‚ÄîuhXTCqN!')
end
if c.energy<10 then return false,b('¯Ïÿ10 XHDAPDO')end
return m.tx(function()if not a.Week.spend(120)then return false,a.err end
o.lastSpeechDay=a.elapsed or 0
c.energy=l(0,c.energy-10)local a1=4+K((c.stats and c.stats[5]or 5)*0.6)
C.gainCraft(c,16,2)local db=o.addFame(f,a1)o.lastActionMsg=b('ıD~Aoˇ! –ò∆dD]')..db..'/100.'a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[41]=function(m,C,b,o,a,h)
return function(f)
local c=a.person;local g=h.Cities()[f]local L=18+(g and g.class or 1)*8
if c.cash<L then return false,b('¯ ')..a.dollars(L)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b('–õDUAˇ¡PrM‚Äî^=ˆˇ[[L’u«z.')end
return m.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-L
local db=o.addFame(f,12)C.gainCraft(c,16,3)o.lastActionMsg=b('¿=÷pÕCDQAÂV! –ò∆dD]')..db..'/100.'
a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[42]=function(m,b,o,a,h,A,aM)
return function(f,cB)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b('¯Ï@ &[i„Õ*Q∆M(2/4)')end
if not cB and o.getFame(f)<25 then return false,b('¯Ïo∆dDIÂeCM25/100')end
if o.mayorCid>0 then return false,b('ı  —ç.')end
if not cB and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b('˜=ˆˇC÷piL’ ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(' .')end
if not cB and c.cash<25 then return false,b('–òNRÕPd $25')end
return m.tx(function()if not cB then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cy=o.pollSupport(f)local gb=aM(f*43,(a.elapsed or 0)+811,11)-6
local cg=A(cy+gb,8,94)if cg>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=A(cg+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('–ú—ç . ')..h.title(g)o.lastActionMsg=b('¿˙–ë–ï˝–ê ('..cg..'%)! ı  –ú—ç . '..h.title(g)..'!')
a.log(b('ı'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b('¯ '..cg..'% ( 51%). –£ !')a.log(b('ı'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[43]=function(m,b,o,a,A)
return function(f,b9)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b('¯J @ˆM≈ˇCNBz@.')end
local d6=o.cityTax[f]local da=A(d6+b9,4,20)if da==d6 then return false end
return m.tx(function()o.cityTax[f]=da
o.lastDecree.tax=a.elapsed or 0
local eA=b9>0 and(-b9*2)or(-b9)o.changeApproval(f,eA)
o.lastActionMsg=b('–ì  ¡: '..da..'% ( '..o.approval[f]..'%).')a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[44]=function(m,Z,b,o,a,h,D)
return function(f,av)local g=h.Cities()[f]if o.mayorCid~=f or not g then return false end
local T,b3=o.ensureCityGov(f)local L=o.big(f,av=='care'and 220 or av=='edu'and 250 or 190)if b3<L then
return false,b('ı      ( '..a.dollars(L)..',  '..a.dollars(b3)..')!')end
if(a.elapsed or 0)-(o.lastDecree[av]or-99)<14 then
return false,b('–†&iÏCG¯UCNKOC‚Äî L’zC=R.')end
return m.tx(function()o.treasury[f]=b3-L
o.lastDecree[av]=a.elapsed or 0
local q=o.acts[f]or{};o.acts[f]=q
local cM=q[av]and q[av][1]or 0
q[av]={D(4,cM+2),26}Z.refresh()local i,dg=g.d,av=='care'and 5 or av=='clean'and 4 or av=='safe'and-2 or 6
o.changeApproval(f,dg)local gm=av=='care'and b('–ë„O˘]=˘o')..i.care..'/10'
or av=='clean'and b('ıXBApS]D&B')..i.clean..'/10'or av=='safe'and b('¿Q«“]’fdDI')..i.safe..'/10'or b('–®YiAOÍT K~A@')o.lastActionMsg=gm..' ¬∑ -'..a.dollars(L)..b(' Îi›XwOC')..(dg>0 and'+'or'')..dg..'%'
a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[45]=function(m,Z,b,o,a,h,l)
return function()
local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c0=(o.mayorCid==f)local cj=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c0 and m.screens.mayor_office then a.screen='mayor_office';return end
local cf=o.getFame(f)local ec=o.pollSupport(f)a.header(c0 and b('˛ —çN')or b('–†'),h.title(g))local e=72
if c0 or cj then
local bE,b3,eB=o.ensureCityGov(f)local bA,bo,d4=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b('˛ ')..a.dollars(b3)..b(' ›B=Rˆ ')..(d4>=0 and'+'or'')..a.dollars(d4),444,20)
a.text(16,e+38,b(' ')..a.dollars(bA)..b(' ›NXi')..a.dollars(bo)..b(' ¬∑  ')..bE..'%',444,17)a.bar(e+64,b('˙'),eB,100)a.text(16,e+104,b('–ú˘ ')..g.d.care..b(' ›–ßD&B')..g.d.clean..b(' ›–ë’fdDI')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b('–ú—ç: ')..Z.mayor(g),444,20)a.text(16,e+36,b('–ëˆ M„E&«OANAA—ç.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,cf<0 and b('˝+^◊…')or b('ı ˆ'),math.abs(cf),100)a.bar(e+40,b('–ìYŸBBf'),ec,100)
e=e+84
a.btn(8,e,464,58,b('ıDﬂoˇA›2 F10^~'),function()local x,w=o.giveSpeech(f);a.err=not x and w or nil
end)a.btn(8,e+66,464,58,b('–õDUAAVB›$')..(18+g.class*8)..b(' ¬∑ +12 '),function()
local x,w=o.runCampaignAds(f);a.err=not x and w or nil
end)local bL=a.Mayor and a.Mayor.camp
if bL and bL.cid==f then
a.bold(16,e+136,b('ıiSQG˝EYŸUO[]')..l(0,bL.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b('ıDFQC“DUÁFTCQU.'),448,17)else
a.btn(8,e+132,464,58,b('ıƒÃP —çi›J ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b('ıƒÃP —çÊ?'),b('˛jO[¡M4W=RFz@I÷eWEÓIÂeG˜f Bf YE')..ec..b('%Fƒ@ 51%G¿AK=Ci‡TCÕˆˆ N&.'),function()
local x,w=a.Mayor.nominate(f);a.err=not x and w or nil
end,b('ı'))end)end
if not cj then a.btn(8,e+198,228,52,b('ı'),function()a.open('jobs',3)end)end
a.btn(cj and 8 or 244,e+198,cj and 464 or 228,52,b('¿LU»e'),function()a.Purse.go('gift')end)
if not(bL and bL.cid==f)then
local W=e+256
a.bold(16,W,b('–ßtƒÿSQ'),448,18);W=W+25
for T,j in ipairs(a.Mayor.checks(f))do if W<664 then a.text(16,W,(j[2]and'+ 'or'- ')..j[1],448,17);W=W+22 end end
end
a.bottom(a.go('place'))
end
end,
[46]=function(a,h)
return function()local ac={}local bR,bS=h.xy(a.hero)for f,j in ipairs(h.Cities())do
if not j.ghost and j.services and j.services[3]and j.services[3].open>0 then
local be,al=h.xy(j.cells[1])local aJ=math.abs(bR-be)+math.abs(bS-al)local bp=h.routeSteps(j.cells[1])local L=h.routeCost(j.cells[1])ac[#ac+1]={cid=f,city=j,dist=aJ,steps=bp,cost=L,hex=j.cells[1]}end
end
table.sort(ac,function(q,I)return(q.cost or 9999)<(I.cost or 9999)end)
return ac
end
end,
[47]=function(m,s,C,an,b,a)
return function(f)local c=a.person;local v,U=s.localClinicState(f)if v~='open'then return false,U end
local bv=6+(c.illness or 0)*4
if c.cash<bv then return false,b('¿¡  ')..a.dollars(bv)end
if s.visitDay==a.elapsed then return false,b('ıNPf^ŒX[ÏC&R.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()s.visitDay=a.elapsed
c.cash=c.cash-bv
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
C.heal(c,12)s.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}an.record(f,'clinic',b('˙ $')..bv,b('˘'),true)return true
end)end
end,
[48]=function(m,s,C,b,a)
return function(f)local c=a.person;local v,U=s.localClinicState(f)if v~='open'then return false,U end
if(a.elapsed or 0)-s.charityDay<7 then return false,b('–ëyQÕ*h¡ ‚Äî NPW=Rˆ.')end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()s.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
C.heal(c,5)s.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[49]=function(b,a,h)
return function(f,fb)local c=a.person;local g=h.Cities()[f]if not g or g.ghost then return nil end
local aL=fb or((c and c.edu or 1)+1)if aL>4 then return nil end
if aL==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b('ıL[YB(Q∆Q)'),classes=8,fee=18}end
elseif aL==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b('–†sy@dC~ˇC/ ˛Y='),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b('‰Õ*OÀ (EK)'),classes=14,fee=46}end
elseif aL==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b('–ìŸﬁD@Õ*–£OÍT (ı–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b('˝DÒ˘ÈÕ*ı–£–ó (–òLV)'),classes=20,fee=85}
end
end
return nil
end
end,
[50]=function(Z,s,a,h,l)
return function(fG)local ac={}local bR,bS=h.xy(a.hero)local eV=h.S(a.hero)for f,j in ipairs(h.Cities())do
if f~=eV and not j.ghost then
local aa=s.availableCourse(f,fG)if aa then
local be,al=h.xy(j.cells[1])
local dM=math.abs(bR-be)+math.abs(bS-al)local bp=h.routeSteps(j.cells[1])local L=h.routeCost(j.cells[1])local ch=(j.services and j.services[2]and j.services[2].open>0)and true or false
local aG=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(j))or 8
local am=Z and Z.econState and Z.econState(j)ac[#ac+1]={cid=f,city=j,hex=j.cells[1],distKm=l(5,dM*5),steps=bp,sortKey=(L or(dM*12))-(ch and 8 or 0),crs=aa,hasUni=ch,wkRent=aG,econTag=am and am.tag or'',}end
end
end
table.sort(ac,function(q,I)return q.sortKey<I.sortKey end)return ac
end
end,
[51]=function(m,s,b,a,h,l)
return function(aa,b1)local c=a.person
if not aa or s.course then return false end
if b1 then
if not(a.Jobs and a.Jobs.current)then return false,b('¯Ï@ N&XQR')end
elseif c.cash<aa.fee then
return false,b('¯ÏÿBÀ ')..a.dollars(aa.fee)end
return m.tx(function()if not b1 then c.cash=c.cash-aa.fee end
local fr=l(0,(c.stats and c.stats[4]or 5)-5)local fL=l(4,aa.classes-fr)
s.course={targetEdu=aa.targetEdu,cid=h.S(a.hero)or 1,name=aa.name,classesNeed=fL,classesDone=0,missed=0,sponsored=b1 and true or false,bondWeeks=b1 and 8 or 0,fee=aa.fee,}if b1 then s.bond={weeks=8,fee=aa.fee}end
return true
end)end
end,
[52]=function(m,a,l,D,bB)
return function(V,ba)local c=a.person
if V then ba=D(ba,bB((V.principal or 0)+(V.accruedInt or 0)))end
if not V or not c or ba<=0 or c.cash<math.ceil(ba)then return false end
return m.tx(function()local eN=math.ceil(ba)c.cash=c.cash-eN
local d9=D(V.accruedInt or 0,ba)
V.accruedInt=bB((V.accruedInt or 0)-d9)local fS=bB(ba-d9)V.principal=l(0,bB(V.principal-fS))V.stage=0
V.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[53]=function(s,a,K,l)
return function()local bT=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bT=bT+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bT=bT+l(0,d.lastProfit or 0)end end
local ak=K(bT*8/10)*10
for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then ak=ak+K(a.Biz.liquidationValue(d)/20)*10 end end
for T,ax in ipairs(s.loans)do if ax.kind=='biz'then ak=ak-ax.principal end end
ak=l(0,K(ak/10)*10)if a.person.traits and a.person.traits.record then ak=K(ak/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then ak=l(1000,ak)end
return ak
end
end,
[54]=function(s,a,h,l)
return function(L,cI)local ag,ab,aV=s.finance(L)local c=a.person
if not ag or c.cash<ag then return false,aV end
c.cash=c.cash+ab
local x,ar=cI()if not x then c.cash=c.cash-ab;return false,ar end
local B=1
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for T,ax in ipairs(s.loans)do B=l(B,ax.id+1)end
s.loans[#s.loans+1]={id=B,country=h.C(a.hero),principal=ab*1.0,rate=0.08,accruedInt=0.0,weeklyPay=aV,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,ar
end
end,
[55]=function(m,s,b,a,h,K,l,bB)
return function(df,f0,gk,af,fk)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if not c or not f or not g or g.ghost then return false,b('¯Ï@ Ò/SBÂe')end
local dT=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fj=a.Items and next(a.Items.ownedHome)~=nil
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for T,ax in ipairs(s.loans)do
if ax.kind==(af or'general')then return false,b('–¢√*=MPf ÏC∆G˜+JBKfTCŒ.')end
end
if af=='student'then
if not fk and not dT then
return false,b('˝     (   60+)  ')
end
elseif not dT and not fj then
return false,b('–ëÒÌ KÍ¡Õ*X ~AZP^wD@dD')end
if af~='student'and af~='family'and df>s.creditLimit()then
return false,b('–ëÒÌ&Uz»≈„C')..a.dollars(s.creditLimit())
end
return m.tx(function()local B=1
for T,ax in ipairs(s.loans)do B=l(B,ax.id+1)end
local V={id=B,country=g.country,principal=bB(df),rate=f0,accruedInt=0.0,weeklyPay=gk,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=af or'general',
}s.loans[#s.loans+1]=V
c.cash=c.cash+K(df)return true,V
end)end
end,
[56]=function(m,s,an,b,a,h,A,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b('¯Ïÿ&[i20 XHD.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()c.energy=c.energy-10
local a1=12+g.class*8
local bM=s.arrestChance(g,20)local E=a.rollHero(100)if E<=bM then
s.openCase(f,b('˛'),a1*2,14,3)for T,j in ipairs(an.contacts)do if j.cid==f then j.trust=l(0,j.trust-18)end end
return false,b('‰LO! ¯+@EdCNNRDEL’ 3z.')else
c.cash=c.cash+a1
c.stress=A((c.stress or 0)+8,0,100)return true,b('–£ $')..a1
end
end)end
end,
[57]=function(m,s,C,b,a,h,l)
return function()local c=a.person;local f=h.S(a.hero)a.header(b('–ì '),b('–ó ')..c.health..'/100 ¬∑ '..C.illName(c.illness)..(s.recovery and(b(' ¬∑WBKNÀ ˇ¡ ')..s.recovery.daysLeft..b(' .'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b('¿h⁄Iœ¡ SDE(∆I')..c.meds..')',function()m.tx(function()c.meds=c.meds-1;c.illness=l(0,c.illness-1);C.heal(c,6)end)end)e=e+64
end
if f then
local v,U=s.localClinicState(f)a.bold(16,e+4,h.title(h.Cities()[f])..': '..U,448,18)e=e+34
if v=='open'then
local bv=6+(c.illness or 0)*4
a.btn(8,e,228,60,b('˛PN ›2  ›$')..bv,function()local x,w=s.visitClinic(f);a.err=x and b('ıN Ÿ&RPf‹++~ OÙ')or w
end)a.btn(244,e,228,60,b('–ëyQ+[L=I›5 '),function()local x,w=s.charityVisit(f);a.err=x and b('ıfuhÚyQdG¿NËK¡M=@Ù')or w
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b('˝«C„O˘iZ'),448,18)e=e+36
local cl=s.findNearestClinics()local ab=0
for T,N in ipairs(cl)do
if N.cid~=f and ab<4 and e+76<=684 then
ab=ab+1
local e5=N.cost and C.stepEnergy(c,N.cost)or 999
local cO=(c.illness or 0)>=2 or c.health<=35 or e5>c.energy
a.card(8,e,464,72)a.bold(16,e+8,h.title(N.city),310,19)a.text(16,e+38,(N.steps and(b('ZFU]')..N.steps)or b('„ENKZ'))..(cO and b(' ¬∑uZ fd')or''),316,17)
a.btn(334,e+10,130,52,cO and b('–ë')or b('–ú'),function()a.sel=N.hex
if cO and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if ab==0 then a.text(16,e,b('˝« &Ê „O˘WC∆d.'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[58]=function(m,s,C,an,b,a,h,K,fi,l,D,fU)
return function(ct)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if f and g and g.ghost then f=nil end
a.header(ct==1 and b('–£¡')or ct==2 and b('–ë')or b('˜‹q√'),f and h.title(g)or nil)
if ct==1 then
local fK=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,b('˙NUO]')..fK[c.edu or 1]..' ('..(c.edu or 1)..b('  4) ›RM')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if s.course then
local j=s.course
local bK=h.Cities()[j.cid]local ei=(f==j.cid)a.bold(16,e,j.name..(bK and(' ¬∑ '..h.title(bK))or''),448,19)a.bar(e+30,b('–ó'),j.classesDone,j.classesNeed)e=a.wrap(ei and b('¿iMEpOSF=j‹VÍjPHFyÚ÷P eCA∆I14 XHDG¿Hˇ@]')..j.missed..'.'
or b('ıiÛ eB¡Ó]i”SˆÃG¿Hˇ@]')..j.missed..'.',e+72,444,24)+8
if ei then
a.btn(8,e,464,58,b('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if s.lastSelfStudyDay==a.elapsed then a.err=b('˜ŒXPiÏCqOJr.');return end
if c.energy<24 then a.err=b('¯Ïÿ&[i24 XHD.');return end
if not a.Week.spend(120)then return end
s.lastSelfStudyDay=a.elapsed or 0
c.energy=l(0,c.energy-16)j.classesDone=j.classesDone+1
if j.classesDone>=j.classesNeed then fi(j)end
end)elseif f and s.availableCourse(f,j.targetEdu)then
a.btn(8,e,464,58,b('¿L∆rIˆB›$12'),function()
if c.cash<12 then a.err=b('¯ $12.');return end
m.tx(function()c.cash=c.cash-12;j.cid=f end)end)elseif bK then
a.btn(8,e,464,58,b('¿IwNd]')..h.title(bK),function()a.sel=bK.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b('–ëHﬂ¡'),function()a.confirm(b('–ëHﬂ¡?'),b('¿H@ÕCq⁄[AQBBÀuH.'),function()m.tx(function()s.course=nil end)end,b('–ë'))
end)if s.bond then a.wrap(b('˛ Q~ N&XQR]&N&»ˇ¡ ')..s.bond.weeks..b('W=.F+CÍƒIDIQ.'),e+134,444,24)end
elseif(c.edu or 1)>=4 then
e=a.wrap(b('ıCwNUOCK@Ôj &Êi∆BNFˆhDUF¡Õ‹ÒÁH.'),e,444,26)+10
if f and g.services and g.services[2]and g.services[2].open>0 then
a.btn(8,e,464,60,b('¿NÀuAOÍTVC›$35F3 F16^~'),function()if s.lastSelfStudyDay==a.elapsed then a.err=b('¯BŒX[QM+Á.');return end
if c.cash<35 or c.energy<20 then a.err=b('¯Ïÿ$35‹20 XHD.');return end
if not a.Week.spend(180)then return end
s.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
C.gainCraft(c,13,5);C.gainCraft(c,14,3)end)end
else
local aL=(c.edu or 1)+1
local aa=f and s.availableCourse(f,aL)if aa then
a.bold(16,e,aa.name,448,20)e=a.wrap(b('–ó: ')..aa.classes..b(',   ,   . –ú ˇ  . ¿   +1.'),e+30,444,24)+8
a.btn(8,e,464,60,b('‰rQ[AQﬂ›$')..aa.fee,function()local x,w=s.enroll(aa,false);a.err=not x and w or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b('¿DIQMN&XQRI›8W=RID'),function()
local x,w=s.enroll(aa,true);a.err=not x and w or nil
end)e=e+68
end
elseif f then
e=a.wrap((aL==4 and b('–£OÍTV')or aL==3 and b('–£ˇ')or b('–®'))..b('  .'),e,444,26)+4
end
local cr=s.findNearestSchools(aa and 4 or aL)if not(aa and aL==4)and#cr>0 then
a.bold(16,e+6,aa and b('–ìC∆IOÍTV:')or b('–ë“CeﬁFCQ:'),448,18)
e=e+34
for O=1,D(4,#cr)do
if e+72<=772 then
local Q=cr[O]a.card(8,e,464,70)a.bold(16,e+8,h.title(Q.city)..' ¬∑ ~'..Q.distKm..b(' '),320,19)a.text(16,e+38,b(' $')..Q.crs.fee..b(' ›ZQB$')..Q.wkRent..b('/ ¬∑ ')..Q.econTag,320,17)
a.btn(340,e+9,124,52,b('–ú'),function()a.sel=Q.hex;a.screen='trip'end)e=e+78
end
end
elseif not aa and#cr==0 then
a.wrap(b('¯CK“‡A—çZWCQG‰OCK]Yi&Ê…ˆ[AqÊ…ˆÃ.'),e+8,444,24)
end
end
elseif ct==2 then
local e=74
local dA=false
for T,V in ipairs(s.loans)do
if V.principal>0 and e<480 then
dA=true
local b2=V.principal+V.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(V.kind=='family'and b('˜sÕ*Y')or V.kind=='student'and b('–£ ¡')or V.kind=='biz'and b('˛=MoR')or b('˛'))..' ¬∑ '..(b2<10000 and string.format('$%.2f',b2)or a.dollars(math.ceil(b2))),444,20)
local ga=({[0]=b('QA^H'),b('”HS'),b('eCrEÒS'),b('LOC JUÒ'),b(' ')})[D(4,V.stage or 0)]a.text(16,e+34,fU(V.rate)..b('   ¬∑ ')..a.money(V.weeklyPay)..b('/ ¬∑ ')..ga,444,17)
a.btn(14,e+60,224,46,b('ı ')..a.money(l(25,V.weeklyPay*4)),function()if not s.payLoan(V,l(25,V.weeklyPay*4))then a.err=b('¯CQ @Œ.')end
end)a.btn(242,e+60,224,46,b('‰ÊIy'),function()
if not s.payLoan(V,b2)then a.err=b('¯ ')..a.dollars(math.ceil(b2))end
end)e=e+120
end
end
if not dA then a.text(16,e+4,b('˛=TU PfWV.'),448,18);e=e+32 end
if f then
local ak=s.creditLimit()e=a.wrap(ak>0 and b('–ëÒÌ&Uz»E')..a.dollars(ak)..b('‘ 10,4%P X.')
or b('–ë’ N&FRB~AZBÒz¡M„EÕ*q¡.'),e+4,444,24)+8
local F=8
local function dh(ab)local Q=10;while ab/Q>=100 do Q=Q*10 end;return K(ab/Q)*Q end
for T,H in ipairs(ak>4000 and{dh(ak/4),dh(ak/2),dh(ak)}or{100,400,1000})do
if H<=ak then
a.btn(F,e,149,60,a.money(H),function()local aV=math.ceil(H*(H>4000 and 0.01 or 0.025))a.confirm(b('ı⁄I=M')..a.dollars(H)..'?',b('¿¡ ')..a.dollars(aV)..b('PW=RˆF10,4% XUG¿ŸC¡uHHÌÒÌL… VÍIJUÒ.'),function()
local x,w=s.takeLoan(H,0.104,aV,'general',false);a.err=not x and w or nil
end,b('ı'))end)F=F+157
end
end
if F>8 then e=e+70 end
a.btn(8,e,464,60,b('–£Õ*q¡ $120 ›7,5% ›$8PW=Rˆ'),function()
local a0=false
for T,j in ipairs(an.contacts)do if(j.trust or 0)>=60 then a0=true end end
local x,w=s.takeLoan(120,0.075,8,'student',a0);a.err=not x and w or nil
end)else
a.text(16,e+8,b('–ëÒÌ∆I„EÂeÙ'),448,18)end
else
local ck=s.countryLaw(h.C(a.hero))local e=76
a.btn(284,68,188,44,b('˛X DNÕ'),a.go('law_code'))a.bold(16,e,h.title(h.Countries()[h.C(a.hero)]or{})or'',260,20)e=a.wrap((ck.betRule==0 and b('˜·AN@G')or ck.betRule==1 and b('˜·A„EE“˘@G')or b('˜·Aqˇ@G'))
..(ck.debtArrest and b('–óBYAMKﬂo=RˆG')or b('–óBYA≈ˆG'))..(ck.courtIndep>=7 and b('˜WqrFœSMDEKV.')or b('˜ qrFoœQB+iJ.')),e+38,444,24)+10
if s.legalCase then
local ft=s.legalCase
e=a.Code.card(ft,e)end
if f then
a.btn(8,e,464,60,b('–¢¡ '),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[59]=function(k,b,h,D)
return function(f,ae)local j=h.Cities()[f]if not j or j.ghost then return false,nil end
local I=k.branchDef(ae)if j.now>0 and j.items then
for u=1,D(3,#j.items)do
local a0=j.items[u]if I[9][a0]then return true,h.goods(a0)end
end
end
local N=j.cells[1]
if ae==1 and h.oreAt(N)then return true,b('–ú∆+[«ﬁ/VJ')end
if ae==2 and(h.B(N)==3 or h.farmAt(N))then return true,b('–ú∆ÕCÀiAK')end
if ae==3 and h.B(N)==1 then return true,b('–ú∆+[y~S')end
if ae==4 and(h.farmAt(N)or h.B(N)==2)then return true,b('–ú∆ÕC—ÑL')end
return false,nil
end
end,
[60]=function(k,h)
return function(f,ae)local fy,fx=k.cityProducesBranch(f,ae)local dD,dE,cG=nil,nil,999
local dF=h.Cities()[f]if dF then
local dt,dv=h.xy(dF.cells[1])for c8,cq in ipairs(h.Cities())do
if c8~=f and not cq.ghost then
local x,fg=k.cityProducesBranch(c8,ae)if x then
local du,dw=h.xy(cq.cells[1])local i=math.abs(dt-du)+math.abs(dv-dw)
if i<cG then cG,dD,dE=i,c8,fg end
end
end
end
end
return{localOk=fy,localGood=fx,neighborCid=dD,neighborGood=dE,neighborDist=cG}end
end,
[61]=function(k,aA,b,aH,dy,a,h,l,t)
return function(d)local i=aA[d.fmt]or aA[1]if d.illegal then return d.unitCost,d.delivery,b('–¢@÷CSJ')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b('–ë ')end
local cp=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][6]or 1.0
local ay=k.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if ay.localOk then
return l(1,t(i[7]*0.75*cp*10)/10),0,b('–ú∆dC¡ (-25%)')else
return l(1,t(i[7]*1.12*cp*10)/10),d.delivery,b('¿ˇ (+12%)')end
else
if ay.neighborCid then
local cq=h.Cities()[ay.neighborCid]
local fl=a.Transit and#a.Transit.vehicles>0
local eX=fl and l(2,t(ay.neighborDist*0.6*dy[d.fmt]))or l(5,t(ay.neighborDist*1.3*dy[d.fmt]))return l(1,t(i[7]*0.72*cp*10)/10),eX,b('–ó  . ')..h.title(cq)
else
return l(1,t(i[7]*1.08*cp*10)/10),d.delivery,b('˝ ')end
end
end
end,
[62]=function(m,k,aA,b,a,h,A,l,t)
return function(f,at,fq,eW,fc,cH)
local c=a.person;local g=h.Cities()[f];local i=aA[at]if not c or not g or g.ghost or not i then return false,b('¯=‡d')end
local dY=fq or 0
local dq=i[4]+dY
if c.cash<dq then return false,b('¯ ')..a.dollars(dq)end
local eL=h.Countries()[g.country].rate or 5
local cZ=i[13]and not fc
local ae=cH or k.chosenBranch or 1
return m.tx(function()c.cash=c.cash-dq
local B=k.nextId;k.nextId=k.nextId+1
local ay=k.scanSupplyChain(f,ae)
local eI=cH==nil and 0 or((not ay.localOk and ay.neighborCid)and 2 or 1)local bW=eW or((cZ or at==9 or at<=2)and b(i[2],i[3])or(b(i[2],i[3])..' ¬∑ '..k.branchName(ae)))local d={id=B,cid=f,fmt=at,prof=ae,name=bW,cash=dY,stock=0,
unitCost=i[7],sellPrice=i[8],priceMode=2,supplyMode=eI,rent=i[9],delivery=i[10],upkeep=i[11],taxPct=cZ and 0 or A(t(eL*0.25),3,12),workers=cH==nil and i[12]or l(1,i[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=k.start(at),conserved=false,cond=9,level=1,illegal=cZ,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}k.firms[#k.firms+1]=d
k.selIdx=#k.firms
if a.log then a.log(b('˝'),b('˙: '..bW..'  . '..h.title(g)..'.'))end
return true,d
end)end
end,
[63]=function(m,k,Z,aA,eu,b,a,h,l,t)
return function(f,u,bF,eC)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b('˙—äM=‡@')end
for T,cS in ipairs(k.firms)do
if cS.cid==f and cS.acqK==u and cS.acqU==bF then return false,b('–£Ch+Mj')end
end
local T,T,T,dJ,eR=Z.company(g,u,bF)local at=u==13 and 5 or 2
local i=aA[at]local cD=eC or t(i[4]*(eR and 0.55 or 1.15)*l(2,dJ)/8)if c.cash<cD then return false,b('‰”@+[˘@]')..a.dollars(cD)end
local dL=(u==13 and g.items and eu[g.items[1]])or k.chosenBranch or 1
return m.tx(function()c.cash=c.cash-cD
local B=k.nextId;k.nextId=k.nextId+1
local bW=u==13 and(b('–ó ˚')..h.product(g,1)..'¬ª')or select(2,Z.shopProfile(g,bF))
local d={id=B,cid=f,fmt=at,prof=dL,name=bW,cash=k.start(at),stock=t(i[5]*i[6]*0.3),unitCost=i[7],sellPrice=i[8],priceMode=2,supplyMode=1,rent=0,delivery=i[10],upkeep=i[11],taxPct=5,workers=i[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=k.start(at),conserved=false,cond=l(3,dJ),level=1,illegal=false,acqK=u,acqU=bF,lastSales=0,lastProfit=0,lastEvent='',}k.firms[#k.firms+1]=d
k.selIdx=#k.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b('¿ÀËR'),b('˛ ˚'..bW..'¸ (: '..k.branchName(dL)..').'))end
return true,d
end)end
end,
[64]=function(m,k,b,a,bb,D)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b('¿=h⁄CqÊ€')end
if(d.level or 1)>=5 then return false,b('ıC˘BA“OAÏC&Êi(–£.5)!')end
local L=k.upgradeCost(d)
if c.cash<L then return false,b('¯ÏÿÂ√RC')..a.dollars(L)end
local fM=k.nextWorkshopProduct(d)return m.tx(function()c.cash=c.cash-L
if bb(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=D(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b('˙ –¶ ‚Ññ'..d.level..': '..fM..'!')or b('–† ˇ (–£.'..d.level..')!')if a.log then a.log(b('–†'),d.name..' ‚Äî '..d.lastEvent)end
return true
end)end
end,
[65]=function(m,k,b,a,A,l)
return function(ci)local d=k.firms[ci];local c=a.person
if not d or not c then return false end
local bl=k.liquidationValue(d)return m.tx(function()c.cash=c.cash+bl
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b('¿HﬁBR'),b('–ó   ˚'..d.name..'¸ ( +$'..bl..').'))end
table.remove(k.firms,ci)k.selIdx=A(k.selIdx,1,l(1,#k.firms))
return true,bl
end)end
end,
[66]=function(k,aH,a,eK,bb,t)
return function(d,ai)if a.jailed and a.jailed()then return false end
if k.pendingEvent or d.illegal or k.retail(d)or d.conserved then return false end
local fE=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][9]or 1.0
local bM=t(14*fE*(bb(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bM then return false end
local af=a.rollHero(3)k.pendingEvent=eK(d,af)k.pendingEvent.kind=af
if ai then ai.stopReason=k.pendingEvent.title end
return true
end
end,
[67]=function(m,k,b,a,l)
return function(d,af)local n=k.size(d)local c=a.person
if af==1 then
return{firmId=d.id,title=b('–ß¿P ˘ ›–¢NB DÒS!'),desc=b('¯  ˚'..d.name..'¸ ˆ     ! –¶ ,    :'),opts={{b('˙ ,     (-$'.. 85*n..')'),function()
m.tx(function()k.payFrom(d,85*n)d.lastEvent=b('˙◊@EOCNŒEAqˇTBDÒU')a.log(b('–ß¿WBqX'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},{b('˜     (-$'.. 15*n..',  !)'),function()
m.tx(function()k.payFrom(d,15*n);d.cond=l(1,d.cond-1)d.lastEvent=b('–¶Pˇ¡ &ÎZ‘IN@Z!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(d.cid,b('¯«OCNi«ﬁ'),180*n,14,4)
end
a.log(b('˜'),d.name..b(']JwBÂ˘ˆ‘CNi€S!'))k.pendingEvent=nil
end)end},}}elseif af==2 then
return{firmId=d.id,title=b('–ß¿ ›ıNOCÂ˘!'),
desc=b('¯   ˚'..d.name..'¸  ! ˙   :'),opts={{b('ı    ˇ (-$'.. 70*n..',  )'),function()
m.tx(function()k.payFrom(d,70*n)d.lastEvent=b('¿  , ˘ ¡ (-$'.. 70*n..')')a.log(b('¿'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},{b('–¢ﬂj ($0 ¬∑^hM¡‹KDNﬁˆMDÒÁ)'),function()
m.tx(function()d.stock=0;d.cond=l(1,d.cond-3)d.lastEvent=b('˜pR^◊^FDÒAwpRA(-3^‡.)!')a.log(b('¿'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},}}else
return{firmId=d.id,title=b('˛È—Ñ“M›–£HBDAN'),desc=b('˜ ˚'..d.name..'¸ ˆ   $'.. 40*n..'  ¡ ,   :'),
opts={{b('ı ˆ  (-$'.. 40*n..',  +20%)'),function()m.tx(function()k.payFrom(d,40*n);d.boost=1
d.lastEvent=b('¿sP◊@B‚Äî hBL÷KOB◊!')
k.pendingEvent=nil
end)end},{b('–ñ¡DE&Î»(”D*˘Bo=Rˆ!)'),function()m.tx(function()d.idle=1
d.lastEvent=b('–¶uHDM=Rˆ -BqDUÁ!')
a.log(b('˜'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},}}end
end
end,
[68]=function(k,aA,b,aH,a,h,bb,K,l,fD,D,t)
return function(d,aq,ai)if not d or d.cond<=0 then return 0 end
local g=h.Cities()[d.cid]if not g or g.ghost or d.conserved then
d.rest=(d.rest or 0)+1
if d.rest%4==0 or not g or g.ghost then d.cond=l(0,d.cond-1)end
d.lastSales=0;d.lastProfit=0
return 0
end
local fp=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local fn=h.C(a.hero)~=g.country
if(fp or fn)and not d.hasManager then
local aK=d.rent+d.upkeep+(d.workers or 0)*k.workerWeeklyWage(d)d.cash=d.cash-aK
d.lastSales=0;d.lastProfit=-aK
d.lastEvent=b('¯ZP∆AR]NXi-$')..aK
if ai then ai.bizProfit=(ai.bizProfit or 0)-aK end
if d.cash<-k.debtLimit(d)then k.bankrupt(d,ai)end
return d.lastProfit
end
local i=aA[d.fmt]or aA[1]
local aC=k.optimalStaff(d)local en=i[6]local v=aq==nil and bb(d)and a.Plant.stats(d)or nil
local c4=v and v.cap or aC*en
local d7=(not d.hasManager and h.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local cd=D(aC,(d.workers or 0)-(aq==nil and a.Works and a.Works.away(d)or 0)+d7)if aq~=nil and cd==0 then cd=aC end
local bU=v and K(c4*cd/aC)or cd*en
local co=1.0
if v then
local fI=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fI then co=0.62 end
elseif aq==nil and(d.level or 1)>=2 and not d.illegal then
local fC=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][8]or 1
if(d.level or 1)>fC then
co=0.62
end
end
local aR,bt=d.unitCost,d.delivery
if aq==nil then
aR,bt=k.effectiveSupplyCosts(d)if v then bt=K(bt*v.del)end
if a.Town and a.Town.store(d)then bt=K(bt/2)end
if d.illegal then
local f_=k.raidRiskPct(d)if a.rollHero(100)<=f_ then
local ej=l(0,d.cash)d.cash=0;d.stock=0;d.cond=l(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-ej
d.lastEvent=b('˙–ë–õ–êı–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..ej..'!')
a.log(b('˙'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b('¯RŒJÕ*”R'),90+(d.level or 1)*30,21,3)end
if ai then ai.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bU and d.cash>=aR*5 then
local c9=D(bU-d.stock,K((d.cash*0.72)/aR))if c9>0 then
d.cash=d.cash-t(c9*aR)d.unitCost=aR
d.stock=d.stock+c9
end
end
if d7==1 and a.person and d.stock<bU*0.5 then
local ad=D(bU,K(l(0,d.cash+25)*0.8/l(1,aR)))
if ad>0 then d.cash=d.cash-t(ad*aR);d.unitCost=aR;d.stock=d.stock+ad end
end
fD(d,ai)end
local e7=K(c4*(d.cond/10.0))local fY=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local cn=K(D(d.stock,D(e7,bU))*fY*co)local aY=1.0
if aq==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;cn=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;aY=1.2 end
if a.Events and a.Events.bizMult then aY=aY*a.Events.bizMult(d)end
if v then cn=K(D(cn*v.work,d.stock))end
if d.illegal or k.retail(d)then aY=aY*a.Ward.trade(d)end
if d.deal then aY=aY*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=l(1,d.cond-1)end
end
local fu=aq~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local cu=d.priceMode or 2
local dj=aq~=nil and d.sellPrice or((cu==1 and l(aR+0.5,i[8]*0.9)or cu==3 and i[8]*1.2 or i[8])+fu)local fW=cu==1 and 1.28 or cu==3 and 0.74 or 1.0
local fF=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][7]or 1.0
local cm=1.0
if aq==nil then
local fz=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local gf=fz>14 and 0.82 or 1.0
local d2=a.rollHero(100)cm=(d2<=20 and 0.50 or d2>=82 and 1.25 or 1.0)*gf
end
if aq==nil and a.Rival and not d.illegal then local q,I=a.Rival.mult(d);cm,dj=cm*q,dj*I end
local eH=aq or K((v and v.dem or c4)*cm*fW*fF*aY)
local bC=D(cn,l(0,eH))local dH=t(bC*d.unitCost)d.stock=d.stock-bC
local b_=t(bC*dj)local aN=k.workerWeeklyWage(d)local c2=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 30)or 0)local ge=d.illegal and 0 or t(b_*(d.taxPct or 5)/100.0)
local eY=bC>0 and(aq~=nil and d.delivery or bt)or 0
local bO=c2+d.rent+eY+d.upkeep+ge+(v and v.keep or 0)d.lastTax=nil
if aq==nil and not d.illegal then
local a0,n=b_-dH-bO,k.size(d)local ab=t(l(0,a0-250*n)*0.25+l(0,a0-1000*n)*0.2)
if ab>0 then bO=bO+ab;d.lastTax=ab end
end
d.cash=d.cash+b_-bO
d.lastSales=b_
d.lastProfit=b_-dH-bO
if aq==nil then
if bC==0 and(d.workers or 0)>0 then
d.lastEvent=b('¿:    ,  –ó¿  (-$'..c2..') !')
elseif(d.workers or 0)>aC then
d.lastEvent=b('–õ : '..((d.workers or 0)-aC)..' . ( –§˙–¢)!')elseif(d.level or 1)>=2 and co<1.0 then
d.lastEvent=b('–¶ '..d.level..',   ˆˇ ( ˛¿˝)!')
else
d.lastEvent=b('¿ '..bC..' . ¬∑ –§˙–¢ -$'..c2)end
end
local cQ=0
if aq==nil and d.autoDiv and d.cash>(d.reserve or k.start(d.fmt))and a.person then
cQ=d.cash-(d.reserve or k.start(d.fmt))
d.cash=d.reserve or k.start(d.fmt)a.person.cash=a.person.cash+cQ
end
if ai then
ai.bizProfit=(ai.bizProfit or 0)+d.lastProfit
ai.bizDivs=(ai.bizDivs or 0)+cQ
end
if aq==nil and d.cash<-k.debtLimit(d)then
k.bankrupt(d,ai)end
return d.lastProfit
end
end,
[69]=function(m,et,k,aA,b,ew,ex,a,h,bb,A,K,l,D,t,b4)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b('˜¡ '),b('˛¡ ')..a.dollars(c.cash))a.tabs({b('–ú¡'),b('˙'),b('¿')})if a.filter==1 then
if#k.firms==0 then
a.wrap(b('˜œŒERBKËVG¯»ÿ ◊ËB$350]È pMXdERUËA≈ NÔ◊Ë˚˙Ê¸.'),216,444,26)else
k.selIdx=A(k.selIdx,1,#k.firms)local d=k.firms[k.selIdx]local dr=k.effectiveSupplyCosts(d)local aC=k.optimalStaff(d)
local aN=k.workerWeeklyWage(d)local fT=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 0)or 0)local ff=h.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#k.firms>1 and 330 or 444,20)if#k.firms>1 then
a.btn(358,210,106,40,k.selIdx..' / '..#k.firms..' ‚Ä∫',function()k.selIdx=(k.selIdx%#k.firms)+1 end)
end
a.text(16,240,h.title(ff)..' ¬∑ '..k.activeProductsLine(d),336,17)a.text(16,264,b('˛ ')..a.dollars(d.cash)..b(' ¬∑  ')..d.stock..b(' ›B=Rˆ ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b('–† ')..(d.workers or 0)..b('  ')..aC..(a.Works.away(d)>0 and b(' (oDHC')..a.Works.away(d)..')'or'')..b(' ›JUÒC')..a.dollars(fT)..b(' ›DÒA')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b('˝REqÊtA≈N&V.')or d.lastEvent~=''and d.lastEvent or b('–ò€AK⁄ÃP‘=RO.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b('˙ÊIUB›')..a.dollars(k.reopen(d)),b4(function()return k.setConserved(d,false)end))
a.btn(8,436,464,60,b('–†sÈM›')..a.dollars(k.repairCost(d)),b4(function()return k.repair(d)end))a.btn(8,504,464,60,b('˛fBA”ﬁ'),a.go('biz_cash'))elseif d.cond>0 then
local ap=aC>=100 and 20 or aC>=20 and 5 or 1
a.btn(8,364,228,50,ap>1 and b('–£: ')..ap or b('–£YﬂNŒ'),function()if(d.workers or 0)>0 then m.tx(function()d.workers=l(0,d.workers-ap)end)end
end)a.btn(244,364,228,50,(ap>1 and b('¯: ')..ap or b('¯'))..' ¬∑ '..a.dollars(aN*ap)..b('/'),function()
if(d.workers or 0)>=aC then a.err=b('–ú∆ „CV]“O*N*KJ i@A.');return end
m.tx(function()d.workers=D(aC,(d.workers or 0)+ap)end)end)local d_=k.weekNeed(d)-(d.stock or 0)
local ad=d_>0 and l(5,D(d_,K(l(0,d.cash-1)/dr)))or 0
a.btn(8,419,228,50,ad>0 and b('˜¡: ')..ad..' ¬∑ '..a.dollars(t(ad*dr))or b('˜[QMo=Rˆ'),b4(function()if ad<=0 then return true end;return k.buyBatch(d,ad)end))
a.btn(244,419,228,50,d.illegal and b('–†rÌw◊i')..k.raidRiskPct(d)..'% ‚Ä∫'or(d.supplyMode==1 and b('˜¡]∆d')or d.supplyMode==2 and b('˜¡]hœd')or b('˜¡: '))..(d.illegal and''or' $'..dr),function()
if d.illegal then a.Ward.risk(d)else m.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and ex or ew)[d.priceMode or 2],function()m.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b('¯Ò⁄INˆˇŒ'),a.go('biz_mgr'))a.btn(8,529,228,50,b('–†sÈM›')..a.dollars(k.repairCost(d)),b4(function()return k.repair(d)end))a.btn(244,529,228,50,b('˛fBA”ﬁ'),a.go('biz_cash'))
if bb(d)then
a.btn(8,584,464,50,k.retail(d)and b('–óﬁO]&RiA~Á')or b('–óﬁO]˘BAwpUO'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gj=k.upgradeCost(d)local eo=((d.level or 1)<3 and not d.illegal and(b('¯ ˘: ')..k.nextWorkshopProduct(d))or b('–†fﬂˇdD'))..' ¬∑ '..a.dollars(gj)a.btn(8,584,464,50,eo,function()a.confirm(b('–†fﬂR?'),eo..b('G¿+w⁄[NCA¡G˜EeE˘Bƒ@ Nˆˇ.'),b4(function()return k.upgradeFirm(d)end),b('–†'))
end)end
a.btn(8,639,464,50,d.illegal and b('–ò€W=RATˆM‘=RO')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b('¿H»‡QA›')..a.dollars(k.liquidationValue(d)),function()k.closeAndSellFirm(k.selIdx)end)
end
end
elseif not f then
a.wrap(b('˙ÊIREÿ„EÂZ‘RO.'),216,444,26)elseif a.filter==2 then
local ae=k.chosenBranch or 1
local gp=k.branchDef(ae)local ay=k.scanSupplyChain(f,ae)
a.btn(8,206,464,56,b('˙: ')..k.branchName(ae)..'  ‚Ä∫',function()k.chosenBranch=(ae%#et)+1 end)local e=a.wrap(b('˜¡: ')..k.rawName(ae)..'. '..(ay.localOk and(b('–ïDIÂeC(')..ay.localGood..b(')FoVÍIÙ'))
or ay.neighborCid and(b('ıﬂ G')..h.title(h.Cities()[ay.neighborCid])..'.')or b('–¢„EhœdFeÙ')),270,444,23,3)+6
for u,O in ipairs({1,2,3,4,9})do
local i=aA[O]local cz=k.start(O)local L=i[4]+cz
local aT=(g.d and g.d.pop or 0)<i[5]*18
a.btn(8,e+(u-1)*60,464,54,b(i[2],i[3])..' ¬∑ '..a.money(L)..(aT and b(' ›e J')or'')..(a.Power.needs(O)and(a.Power.granted(f,O,ae)and b(' ¬∑ ')or b(' ¬∑^ NOs'))or i[12]>0 and(b(' ¬∑  ')..i[12])or b(' ¬∑  ')),function()
if aT then a.err=b('–óyI≈+L¡[D„EN‹KÀQRG¯Ï@ e‘«Ù');return end
if a.Power.needs(O)then a.Power.pick={f=O};a.screen='permit';return end
if c.cash<L then k.credit(L,b(i[2],i[3]),function()return k.openNew(f,O,cz,nil,false,ae)end);return end
a.confirm(b('˙: ')..b(i[2],i[3])..'?',k.branchName(ae)..', '..h.title(g)..'. '..b('–¶ ')..a.dollars(L)..b(',   ')..a.dollars(cz)..b(' MÂS:WB¡‹Lˆ‘À.'),function()
local x,w=k.openNew(f,O,cz,nil,false,ae)if x then a.filter=1 else a.err=w end
end,b('˙'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b('ıÀﬂqX eﬁ]')..h.product(g,1),function()
local ea=a.Town.plan(f);for O=1,ea.n do local _=ea[O];if _.t=='obj'and _.k==13 and _.u==1 then a.Owner.go(f,O);return end end
a.err=b('‰X ÏC”ﬁ.')end)end
else
local e=a.wrap(b('¯JUWVFhÓIÓDNG¯ESˆW=RˆPow◊…]SB”¡FBf MTG–†rÌqrMMNoAM€FZPiQTÙ'),214,444,25)+10
for ci,at in ipairs({6,7,8})do
local i=aA[at]a.btn(8,e+(ci-1)*70,464,62,b(i[2],i[3])..' ¬∑ '..a.dollars(i[4]+k.start(at)),function()
if at==6 and a.Under and a.Under.bookie then a.err=b('˛ÈpBPf ÏC∆.');return end
a.Ward.choose(at)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end,
[70]=function(m,b,a)
return function(L,fJ,cI)local c=a.person
local ag,d0,aV=a.EduLaw.finance(L)
if L<3000 or not ag or c.cash<ag then
a.err=b('¯CQ ')..a.dollars(L-c.cash)..'.'..(L>=3000 and(ag and b(' ı =Mƒÿœ ')..a.dollars(ag)..b('.')or' '..d0)or'');return
end
a.confirm(b('˛ﬂÂ=T?'),fJ..'. '..b('˜ ')..a.money(ag)..b('FÒzD ')..a.money(d0)..b('‘ 8%P XFQ¡ ')..a.dollars(aV)..b('PW=RˆG¿ŸCV¡uHHÌÒuHﬁDzR.'),function()
m.tx(function()local x,w=a.EduLaw.buyOnCredit(L,cI)if x then a.filter=1;a.navFilter=true;a.screen='business'else a.err=w;return false end
return true
end)end,b('ı'))end
end}