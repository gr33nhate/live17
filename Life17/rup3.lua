return{[1]=function(a,dz,b6,A,ep)
return function(bl,b6,eb)
local Q,i,ax,N,ab=a.screen,a.center,a.sel,a.hero,a.hitCount
local O=bl[b6]a.screen,a.center,a.sel,a.hero='map',O,O,O
a.follow={path=eb and{}or bl,at=b6,key=(eb and'p'or'r')..b6..'.'..bl[#bl]}local x,ar=pcall(function()dz.prepare();if not a.dry then dz.showmap(false)end end)
a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=Q,i,ax,N,nil,ab
if not x then error(ar,0)end
if a.dry then error('ready',0)end
local bf,al=ep(O)local fP=A(bf*80+al%2*40,200,a.cols*80-240)al=A(al,3,a.rows-4)return function(u)local q,I=ep(u);return 240+q*80+I%2*40-fP,319+(I-al)*69 end
end
end,
[2]=function(bH,be,K,fm,bk,l,D,gq)
return function(P,R,y,z,aE,ba,_)_=_ or{}local fA,fB=bH(P,z,aE);local c5,c6=bH(y,z,aE);local ef,eg=bH(y,R,aE)local N=ba-aE
local d=_.fl or 1
local cS=N/d
local go=l(2,D(_.wh or 5,K(cS*0.5)))if(_.nl or 0)>0 then for u=0,d-1 do gq(fA,fB,c5,c6,u*cS+cS*0.32,go,_.nl,_.w or 2)end end
if(_.dark or 3)>0 then fm(c5,c6,ef,eg,ef,eg-N,c5,c6-N,_.dark or 3)end
bk({P,z,aE,y,z,aE,y,R,aE,y,R,ba,y,z,ba,y,z,aE,y,z,ba,P,z,ba,P,z,aE})
be({P,z,aE,y,z,aE,y,R,aE,y,R,ba,y,z,ba,P,z,ba})end
end,
[3]=function(be,bk,l,a6)
return function(P,R,y,z,n,E,eC,ap)local ar=0.035
P,R,y,z=P-ar,R-ar,y+ar,z+ar
ap=ap or 3
if eC=='v'then
local w=(P+y)/2
a6({y,z,n},{y,R,n},{w,R,n+E},{w,z,n+E},l(2,ap-1))
bk({P,z,n,y,z,n,w,z,n+E,P,z,n,w,z,n+E,w,R,n+E,y,R,n,y,z,n})be({P,z,n,y,z,n,y,R,n,w,R,n+E,w,z,n+E})else
local w=(R+z)/2
a6({P,z,n},{y,z,n},{y,w,n+E},{P,w,n+E},ap+2)a6({y,z,n},{y,R,n},{y,w,n+E},{y,w,n+E},2)
bk({y,R,n,y,z,n,y,w,n+E,y,R,n,y,z,n,P,z,n,P,w,n+E,y,w,n+E})be({P,z,n,y,z,n,y,R,n,y,w,n+E,P,w,n+E})end
end
end,
[4]=function(be,bk,a6)
return function(P,R,y,z,n,E,ap)local ar=0.035
P,R,y,z=P-ar,R-ar,y+ar,z+ar
local bs,bt=y-P,z-R
local q,I,i,j
if bs>=bt then q,I,i,j=P+bt/2,R+bt/2,y-bt/2,R+bt/2 else q,I,i,j=P+bs/2,z-bs/2,P+bs/2,R+bs/2 end
ap=ap or 3
local bx,by={q,I,n+E},{i,j,n+E}if bs>=bt then
a6({P,z,n},{y,z,n},by,bx,ap+2);a6({y,z,n},{y,R,n},by,by,2)bk({P,z,n,y,z,n,y,R,n,i,j,n+E,y,z,n,i,j,n+E,q,I,n+E,P,z,n})
be({P,z,n,y,z,n,y,R,n,i,j,n+E,q,I,n+E})else
a6({P,z,n},{y,z,n},bx,bx,ap+2);a6({y,z,n},{y,R,n},by,bx,2)bk({P,z,n,y,z,n,y,R,n,i,j,n+E,q,I,n+E,y,z,n,q,I,n+E,P,z,n})be({P,z,n,y,z,n,y,R,n,i,j,n+E,q,I,n+E})
end
end
end,
[5]=function(et,bH,K,c4,l,bl)
return function(bE,r,Q,e9)local F,e=bH(bE,r,0)if e9 then
local c,dr={},Q*0.36
for ad=0,3 do
local W=e-Q+Q*0.27*ad
local q=dr*(0.25+ad*0.25)c[#c+1]=F+q*0.45;c[#c+1]=W;c[#c+1]=F-q;c[#c+1]=W+Q*0.2;c[#c+1]=F+q;c[#c+1]=W+Q*0.2
c[#c+1]=F+1;c[#c+1]=W+Q*0.05;c[#c+1]=F+q*0.8;c[#c+1]=W+Q*0.13
end
c[#c+1]=F;c[#c+1]=e-2;c[#c+1]=F;c[#c+1]=e
bl(c);c4({F,e-Q,F-dr,e-2,F+dr,e-2})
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
ad=ad+2+et.lod
end
bl(c);c4(w);c4({F-1,e,F+1,e,F+1,al,F-1,al})end
end
end,
[6]=function(Z,b,a,h)
return function(g,u)local dx=h.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b('¿H ﬂYS=')end
if Z.nuclear(g)then return b('–ê^= —çHD◊˘')end
for T,O in ipairs(g.cells)do
for j=1,6 do local M=h.near(O,j);if M and h.stream(O,M)then return b('–ìH—çHD◊˘')end end
end
return(a.year<1950 or dx[g.country].fuel)and b('–£ –¢–≠–¶')or b('–ì –¢–≠–¶')end
if u==16 then return b('ı~sjq=”')end
if u==17 then return b('˙DœCjU')end
if u==18 then return(a.year>=1900 and dx[g.country].high>135 and g.class>2)and b('–ú')or b('¿Xu Y~V')end
return Z.placeName(u)end
end,
[7]=function(b,s)
return function(g)if not g then return{}end
if g.ghost then
local U=b('–£Ÿ˘*DFDAsXU.')return{{b('–ß'),U},{b('–óeCAKˇ'),b('¿z&»ÊœR^.')},
{b('˛—Ñ'),b('˛^JœC ·◊VU.')},{b('–ë’d]D'),b('¿Q≈RNF^BsHU.')},}end
local j=g.d
local eP=j.clean>=8 and b('–£PÍJBAEÿOﬁÁUF~B¡ pO].')
or j.clean>=5 and b('¯B‡œﬁŸ˘ÙDF‹PLÕ ˆ*LAP~.')or b('–£@^VﬂM[ÈjF∆T√E~ Jˆ[.')
local gc=(g.risk or 50)>=58 and b('ı L+È]CTˆG')or b('¯B*HÁC~ÂG')local eZ=not g.services[3]and b('˜ÿhÊ&˘PrSUAN.')
or g.services[3].open==0 and b('–ú√=ÕÊ&˘BsÂ.')or j.care>=7 and b('–ú√œCJ«POFz¡ YÂ.')or b('ıO*z&NF‹L+IN[@EŸ˘.')
local dB=s((j.clean+j.care+j.safe)/3)local eR=dB>=7 and b('ı ˘S^ ÷y]G')or dB>=5 and b('–ëWHœF‹LG')or b('–ñ÷ÃI‰DF ODHUG')
local f0=(g.power or 0)>=65 and b('˜N@ˆÕ’*L.')or b('ıLiAˆ[ YˆU.')local dV=g.services[4]and g.services[4].open>0
local cw
if j.safe>=8 then
cw=dV and b('¯BˇAM*Q≈FLiAK].')
or b('ıLiA∆Ÿ˘“EAK].')elseif j.crimes>0 then
cw=(dV and b('¿Q≈ADˆ[ +; ')or b('¿X˘AÃIN; '))..b('∆ÂCVNˆ*pQz»BT=.')
else
cw=b('˙D◊VÌL◊=FEORC].')end
return{{b('–ß'),eP},{b('–óeCAKˇ'),gc..eZ},{b('˛—Ñ'),eR..f0},
{b('–ë’d]D'),cw},}end
end,
[8]=function(b,a,h,A,D,s)
return function(g)if not g or g.ghost or not g.d then return{}end
local Z,j,dl=a.Civic,g.d,g.services or{}local function a5(u)return dl[u]~=nil and dl[u].open>0 end
local function b4(ab,q,I,i,ar)return ab>=8 and q or ab>=6 and I or ab>=4 and i or ar end
local am=Z.econState(g)local bY=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aN=s((Z.meanWeeklyWage(g)or 25)*(am.mult or 1))local ac={}local function aX(...)local E={...}if a.Story and a.Story.whyTown then E[5]=E[5]..a.Story.whyTown(g.id or h.S(g.cells[1]),E[1])end
ac[#ac+1]=E
end
aX('clean',b('–ß'),A(j.clean,1,10),b4(j.clean,b('Ÿ˘ﬁÁUF~BD'),b(' ˘S^ÙD'),b('jqLAP~'),b(']F~ C«M')),
b('ı ')..s(g.water or 0)..b('%FDÍA')..s(g.sewer or 0)..b('%FƒÿÈjB')..s(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(' ˝ .')or''),j.clean<=3 and b('€ÕXNCiN‹ˇÛ')or b('¯BeC…ËM.'),
{{b('–ñ¡'),'housing'},{b('–†'),'politics'}})local cI=a5(3)and A(j.care,1,10)or D(3,A(j.care,1,10))aX('care',b('–ú˘'),cI,not dl[3]and b('ÿhÊ&˘RN')or not a5(3)and b('Ê&˘BsÂ')
or b4(cI,b('OAeFL+RN'),b('z&ˆ T@U'),b('L+I ON'),b('√rA… N')),a5(3)and(b('ıOP›ef')..(j.doctors or 0)..'.')or b('–õM[ ’«ﬂW”+.'),
cI<=3 and b('–ëX’IÃId=:@LMCTDEWÛ')or b('¿z¡ Y $6FOPR+Sˆ √IÃQ= L+.'),{{b('–ë˘'),'clinic'},{b('˛÷TDÿ'),'shop'}})
aX('safe',b('–ë’d]D'),A(j.safe,1,10),b4(j.safe,b('LiAK]'),b('+CO'),b('∆ÂCLŒMCTœ'),b('KCt∆C^')),
(a5(4)and b('¿X˘ OYNG')or b('¿X˘ANG'))..b('¿Hp√hB~f')..a.num(j.crimes or 0)..'.',j.safe>=7 and b('Ïu ÃIDHfB‰DKrA=ÒÌKˆ.')or b('˜ÿ¡@SECDOËN Y y‡F‹KˇA»YÀË.'),
{{b('Ïuq'),'law',1},{b('–†'),'politics'}})local bj=am.id=='boom'and 9 or am.id=='stable'and 7 or am.id=='stagnant'and 4 or 2
if aN>=40 then bj=bj+1 elseif aN<22 then bj=bj-1 end
bj=A(bj,1,10)aX('work',b('–†'),bj,a.lower(am.tag)..b('FÍXE$')..aN..b('PR+Sˆ'),
am.desc,(g.now or 0)>0 and(b('–ì‡]CSEeËf')..h.product(g,1)..'.')or b('Ï~VRNf‡F—ÑLqDLÛ'),{{b('ı'),'jobs',1},{b('˜¡ '),'business',2}})
local cx=aN>0 and(bY+14)/aN or 1
local ao=A(s(11-cx*12),1,10)aX('price',b('–¶'),ao,b4(ao,b('÷¡ÿ'),b(''),b('eERVT'),b('…ET◊'))..b('F^QB$')..bY,
b('˛^QBA‰D +B—ä+ˆ ')..A(s(cx*100),5,200)..b('% y]EJV◊.'),b('˛Ì yˇMADMÎNIUC^Q.'),
{{b('–ñ¡'),'housing'},{b('–ú'),'shop'}})local cQ=a5(2)and 10 or(g.class or 1)>=2 and 6 or a5(1)and 4 or 1
aX('edu',b('–£¡'),cQ,a5(2)and b('√I&ÒMN')or cQ==6 and b('XBAZˇ')or cQ==4 and b('ÊEX')or b('M[RŒ'),
b('˝^ YÂ NÈ√B JV◊tPrO-BOBƒÛ'),a5(2)and b('–úÁ‹K÷ƒCyOV&Û')or b('–óB&ÒMN^*z¡[ Q.'),
{{b('–£¡'),'edu_law',1},{b('–ì'),'press'}})local d1=not g.roadNet or g.roadNet==h.mainNet
local ek=A(1+(d1 and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((j.road or 5)>=7 and 1 or 0),1,10)aX('way',b('–¢'),ek,(g.air and b('K’FyFiX¡'))or(g.station and b('√IÿJ'))or(d1 and b('ÊEeBAy'))or b('erAN'),
b('˛√Ee ')..(j.road or 5)..'/10.',ek<=4 and b('–£»YˆBÁ:P≈Qr‘AAÿrÿT.')or b('˙ˆBŒEyO[@E”+.'),
{{b('˛'),'transit',1},{b('–ê'),'transit',3}})local dI=A(s((j.clean+j.care+j.safe)/3*0.7+(g.power or 50)/100*3),1,10)aX('comf',b('–£ˆ'),dI,b4(dI,b('÷z«]'),b(' '),b(' '),b('‘“≈]')),
(g.power or 0)>=65 and b('˜N@ˆÕ’*L.')or b('ıLiAYˆˆWN.'),b('˜‡ N[ ÙDYF+˘oF’d]DAAN.'),
{{b('¿'),'go_walk'},{b('–õˆ'),'place',3}})return ac
end
end,
[9]=function(eq,m,an,b,aW,a,A,l,s)
return function(bo)
local aj=aW.pendingReq;local c=a.person
if not aj or not c then a.screen='place';return end
local i=an.contacts[aj.idx]local cM=i and i.trust or 40
local a8=aj.tpl or 1
local H=aj.amt or 24
local cV=l(4,s(H*0.4))if not bo then a.header(b('¿ '),aj.name..' ¬∑ '..aW.friendTier(cM)..' '..cM..'/100')end
local aQ,a9,a2,a_,aZ,a4,a3
if a8==1 then
aQ=b('˚ı   ‚Äî       ($'..H..'). –ß   ˆ ,    ¡. ı?¸')
a_=c.cash>=H
aZ=c.cash>=cV
a9=b('ı -$'..H..' (+14 ,  )')a2=b('¿  -$'..cV..' (+4 )')a4=function()
c.cash=c.cash-H
local f4=(cM>=72)or(a.rollHero(100)<=75)aW.owedReturns[#aW.owedReturns+1]={name=aj.name,amt=f4 and H or s(H*0.5),fullAmt=H,dueDay=(a.elapsed or 0)+14}if i then i.trust=A(i.trust+14,0,100)end
a.log(b('˝'),b('˙ '..aj.name..' $'..H..'  .'))
end
a3=function()c.cash=c.cash-cV
if i then i.trust=A(i.trust+4,0,100)end
end
elseif a8==2 then
aQ=b('˚–•      ,   $'..H..'    ! ¿    ?¸')
a_=c.cash>=H
aZ=c.cash>=10
a9=b('ı  -$'..H..' (+10 ., +15 )')a2=b('¿^ISWh-$10 (-2@≈)')a4=function()
c.cash=c.cash-H;c.stress=A((c.stress or 0)+10,0,100)local eE=(a.rollHero(100)<=80)and H or s(H*0.6)aW.owedReturns[#aW.owedReturns+1]={name=aj.name,amt=eE,fullAmt=H,dueDay=(a.elapsed or 0)+14}if i then i.trust=A(i.trust+15,0,100)end
a.log(b('˝'),b('¿  ($'..H..')  ¡  '..aj.name..'.'))end
a3=function()c.cash=c.cash-10;if i then i.trust=l(0,i.trust-2)end
end
elseif a8==3 then
aQ=b('˚–õ      ! ¯    ¡    ($'..H..'). ˜  ,   ...¸')a_=c.cash>=H and c.energy>=30 and c.health>25
aZ=c.cash>=(H+8)a9=b('–†  (-$'..H..', -34 , +18 .)')
a2=b('¯   (-$'..(H+8)..',  )')a4=function()c.cash=c.cash-H;c.energy=l(0,c.energy-34)c.stress=A((c.stress or 0)+18,0,100);c.health=l(1,c.health-4)if i then i.trust=A(i.trust+14,0,100)end
a.log(b('˝'),b('¿      '..aj.name..' (-$'..H..', +18 .).'))end
a3=function()c.cash=c.cash-(H+8);if i then i.trust=A(i.trust+8,0,100)end
end
elseif a8==4 then
aQ=b('˚¿   ˆ  ‚Äî  /  $'..H..'      ˘. ı?¸')a_=c.cash>=H and c.energy>=26
aZ=c.energy>=18
a9=b('˙   (-$'..H..', -28 , +14 .)')
a2=b('¿ 1  (-16 , +6 ., -3 )')a4=function()c.cash=c.cash-H;c.energy=l(0,c.energy-28);c.stress=A((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if i then i.trust=A(i.trust+12,0,100)end
a.log(b('˝'),b('¿  ¡   '..aj.name..'.'))end
a3=function()c.energy=l(0,c.energy-16);c.stress=A((c.stress or 0)+6,0,100)
if i then i.trust=l(0,i.trust-3)end
end
elseif a8==5 then
aQ=b('˚¯  ,       ! ¿ ˆ   ¡  / (-$'..H..')?¬ª')
a_=(c.cash>=H or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
aZ=true
a9=b('¿  (-$'..H..', +15 ., +15 )')a2=b('¿    (+8 ., -4 )')
a4=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=l(0,c.cash-H)end
c.energy=l(0,c.energy-24);c.stress=A((c.stress or 0)+15,0,100)if i then i.trust=A(i.trust+15,0,100)end
a.log(b('˝'),b('˙ ˆ   '..aj.name..' (  ).'))end
a3=function()c.stress=A((c.stress or 0)+8,0,100);if i then i.trust=l(0,i.trust-4)end
end
else
local cZ=a.Politics and a.Politics.mayorCid==aj.cid
aQ=cZ
and b('˚–¢“LI‡BeË! –úÁIp»ehO—Ñ ‡CŒEO? –ìe= ÀVDE…KOM[F‹ C≈...¸')
or b('˚–£“ YŸ= ‘˘P›e! ¿j[ BŒEt&ÌL+RJD^? –†pÀIÿ@yÂ Ut!¸')a_=true
aZ=c.cash>=14
a9=cZ and b('˜   (-8% , +14 )')
or b('˝ ˘ˆ (+12 ., +14 )')a2=b('˝ $14   —Ñ  (+5 )')a4=function()if cZ and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(aj.cid,-8)else
c.hasRec=false;c.stress=A((c.stress or 0)+12,0,100)end
if i then i.trust=A(i.trust+14,0,100)end
a.log(b('˝'),b('–† ˘   '..aj.name..'.'))
end
a3=function()c.cash=c.cash-14;if i then i.trust=A(i.trust+5,0,100)end
end
end
local cb=(a8==6)and 20 or 18
if bo then
if bo~=3 and not(bo==1 and a_ and c.cash>=H*4 or bo==2 and aZ and c.cash>=H*2)then return false end
if bo==1 then a4()elseif bo==2 then a3()elseif i then i.trust=l(0,i.trust-cb)end
aW.pendingReq=nil;return true
end
if a.Talk then aQ=a.Talk.request(aj,aQ)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local e=l(250,a.wrapAt(aQ,136,76,332,27)+20)local function cT()aW.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cO(O,c0)if a.Habit and eq[a8]then a.Habit.friend(a8,O,c0)end end
a.btn(8,e,464,70,a9,function()if not a_ then
a.err=b('¯CQN@UŒ ZAZ@r]hKˇA‚ÄîPLMC^‰p ZAYÓ!')
return
end
m.tx(function()a4();cO(1,a9);cT()end)end)a.btn(8,e+80,464,70,a2,function()if not aZ then
a.err=b('˝C∆DÔˆrˇIdRNW+D ‚Äî*z¡[ YÓQ.')
return
end
m.tx(function()a3();cO(2,a2);cT()end)end)a.btn(8,e+160,464,70,b('˙ (-'..cb..' )'),function()m.tx(function()if i then i.trust=l(0,i.trust-cb)end
a.log(b('˝'),b('˙    ('..aj.name..') ‚Äî   (-'..cb..').'))
cO(3,b('˙'));cT()end)end)end
end,
[10]=function(m,C,a,A,l)
return function(c,fo)local e5=c.stats and c.stats[2]or 5
local fv=A(C.curWeight(c)/l(1,C.maxWeight(c)),0,1.5)local bU=(1.25-0.05*e5)*(1+0.4*fv)if C.trait(c,'lame')then bU=bU*(m.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then bU=bU*a.Maim.step(c)end
local cD=math.ceil(fo*bU)if(c.illness or 0)==1 then return math.ceil(cD*1.25)elseif(c.illness or 0)>=2 then return cD*2 end
return cD
end
end,
[11]=function(C,a,A)
return function(e8,gr)local db,fN,eI=(e8 or''):match('^|([^|]+)|([%d,]+)|(.*)$')local q={}for r in(fN or''):gmatch('%d+')do q[#q+1]=tonumber(r)end
local c=C.reroll()if db and#q==10 then
c.name,c.sex,c.age=db,q[1],q[2]
c.stats={5,A(q[3],1,10),5,5,5,A(q[4],1,10)}c.m,c.day,c.home,c.start,c.travel=q[6],q[7],q[8],q[9],q[10]c.skills={work=10,nav=q[4]*8,drive=q[5]*8,count=20}end
a.person=C.spawn(c)if db and#q==10 then a.hero=q[9];a.sel=q[9];a.center=q[9]end
a.logbook={}for j in(eI or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=j end
end
end,
[12]=function(br,C,b,a,K)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=br.parse(br.of(c))a.header(b('ı'))local ej=280
if a.frameOn then
ej=238
a.box(160,70,160,164);br.draw(175,84,1.3,c.look,c.age2 or C.age(c))else
a.box(144,66,192,206);br.draw(160,88,1.6,c.look,c.age2 or c.age)
end
a.btn(8,84,128,60,b('˜'),function()c.look=br.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b('˜')or b('˜'),function()c.age2=not c.age2 and 70 or nil end)for u,j in ipairs(br.PARTS)do
local F,e=8+(u-1)%2*236,ej+K((u-1)/2)*72
local function el(ab)d[u]=(d[u]-1+ab)%j[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(F,e,b(j[1][1],j[1][2]),228,16,true)a.btn(F,e+20,72,46,'‚Äπ',function()el(-1)end)a.bold(F+74,e+33,d[u]..' / '..j[2],80,18,true)a.btn(F+156,e+20,72,46,'‚Ä∫',function()el(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b('–ì'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[13]=function(p)
return function()local b5=p.SLOT
for u,B in pairs(p.on)do if(p.bag[B]or 0)<=0 then p.on[u]=nil end end
for B in pairs(p.off)do if(p.bag[B]or 0)<=0 then p.off[B]=nil end end
local bg
for B,ad in pairs(p.bag)do if ad>0 and b5[B]and not p.on[b5[B]]and not p.off[B]then bg=bg or{};bg[#bg+1]=B end end
if bg then table.sort(bg);for T,B in ipairs(bg)do if not p.on[b5[B]]then p.on[b5[B]]=B end end end
end
end,
[14]=function(m,C,p,b,a)
return function(B)local Q,c=p.SLOT[B],a.person
if not Q or(p.bag[B]or 0)<=0 then return false end
local bG,fO=p.on[Q],p.off[B]return m.tx(function()if bG==B then p.on[Q]=nil;for u in pairs(p.bag)do if p.SLOT[u]==Q then p.off[u]=1 end end
else p.on[Q]=B;p.off[B]=nil;if bG then p.off[bG]=1 end end
if C.curWeight(c)>C.maxWeight(c)or C.curVolume(c)>C.maxVolume(c)then
p.on[Q],p.off[B]=bG,fO;if bG then p.off[bG]=nil end
a.err=b('ıWCNÈ√BW«Pˇ.');return false
end
return true
end)end
end,
[15]=function(p)
return function(f,f3)local v=p.initTownState(f)local dK,bx,by=(f3 or''):match('^(%d+)|([^|]*)|(.*)$')if not dK then return v end
v.cash=tonumber(dK)or 100;v.stock={};v.locker={}for dn in bx:gmatch('[^,]+')do local u,r=dn:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(r)end end
for dn in by:gmatch('[^,]+')do local u,r=dn:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(r)end end
return v
end
end,
[16]=function(m,C,aO,p,an,b,aI,a,h,l,a7)
return function(f,X,dm)local c=a.person;local j=aO[X]local g=h.Cities()[f]if not c or not j or not g or g.ghost or a.year<j[7]then return false,b('¯+·]')end
local v=aI.swapActiveTown(f)if(v.stock[X]or 0)<=0 or not a7(g,X)then return false,b('–óÃI⁄E…‰Ëˆ')end
local ao=p.localPrice(g,j)if c.cash<ao then return false,b('¯CQN@UŒ')end
if j[9]and j[9]<=(c.bagType or 0)then return false,b('ıBÌ…C—ç.')end
if X==7 and c.tent and not dm then return false,b('¿JQÌPdﬁC√.')end
if not dm and not j[9]and not p.canWear(X)then
if C.curWeight(c)+j[4]>C.maxWeight(c)then return false,b('¿LŒ≈*EÃ (Ô∆·T/‡)')end
if C.curVolume(c)+j[5]>C.maxVolume(c)then return false,b('¯CQNÈ√BW')end
end
return m.tx(function()c.cash=c.cash-ao
v.stock[X]=v.stock[X]-1
v.cash=v.cash+ao
v.dirty=true
if dm then
v.locker[X]=(v.locker[X]or 0)+1
elseif j[9]then
c.bagType=l(c.bagType or 0,j[9])elseif X==1 then c.rations=(c.rations or 0)+1
elseif X==2 then c.meds=(c.meds or 0)+1
elseif X==7 then c.tent=true
else p.bag[X]=(p.bag[X]or 0)+1 end
an.record(f,'item_'..X,'$'..ao,b(''),true)return true
end)end
end,
[17]=function(m,aO,p,b,aI,a,h,K,l)
return function(f,X)local c=a.person;local j=aO[X];local g=h.Cities()[f]
if not c or not j or not g or g.ghost or not p.hasItem(X)then return false end
local v=aI.swapActiveTown(f)local bm=l(1,K(p.localPrice(g,j)*0.55))if(v.cash or 0)<bm then return false,b('ı TC‡AN@UŒ')end
return m.tx(function()
if X==1 then c.rations=c.rations-1
elseif X==2 then c.meds=c.meds-1
elseif X==7 then c.tent=false
else
p.bag[X]=p.bag[X]-1
if p.bag[X]<=0 then p.bag[X]=nil end
end
c.cash=c.cash+bm
v.cash=v.cash-bm
v.stock[X]=(v.stock[X]or 0)+1
v.dirty=true
return true
end)end
end,
[18]=function(m,p,an,b,a,h,l,s)
return function(f,af)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
local cr=c.rentDebt or 0
if cr>0 and c.cash>=cr then m.tx(function()c.cash=c.cash-cr;c.rentDebt=0;a.lastMsg=b('˜Â@X BZ¡ﬁ‡Uf')..a.dollars(cr);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b('˜=JBKdMCX BZ¡f')..a.dollars(c.rentDebt)end
local b7=p.weeklyRoomRent(g)if not b7 then return false end
local cB=af=='dorm'and l(3,s(b7*0.65))or af=='apt'and s(b7*1.65)or b7
local b9=af=='dorm'and 0 or cB
if c.cash<b9 then return false,b('¯U J⁄ B1R+.f')..a.dollars(b9)end
return m.tx(function()if p.lease then p.terminateLease()end
c.cash=c.cash-b9
p.lease={cid=f,kind=af or'room',weekly=cB,monthly=cB*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=b9,nightsLived=0}c.housing='rent';c.homeCid=f
an.record(f,'rent','$'..cB..b('/'),b('⁄Vj U'),true)return true
end)end
end,
[19]=function(p,a,l,D,s)
return function()local au=p.lease;local c=a.person
if not au or not c then return 0 end
local aK=s(au.unpaidExact-1e-9)if aK<=0 then return 0 end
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
[20]=function(m,Z,p,b,a,h,l,s)
return function(f)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or p.ownedHome[f]then return false end
local ao=p.homePrice(g)if not ao then return false,b('–óÃI^B…‰Ëˆ.')end
if c.cash<ao then return false,b('˝  ')..a.dollars(ao)end
return m.tx(function()if p.lease and p.lease.cid==f then p.terminateLease()end
c.cash=c.cash-ao
local bY=Z.monthlyRoomRent(g)or 40
p.ownedHome[f]={cond=8,upkeep=l(4,s(bY*0.18)),tenant=false,rentRate=bY}p.syncHousing()
a.log(b('˝'),b('˛    . '..h.title(g)..'  '..a.dollars(ao)..'.'))return true
end)end
end,
[21]=function(m,C,aO,p,b,a)
return function(v,B)local c,j=a.person,aO[B]if(B==7 and c.tent)then a.err=b('¿JQÌPdﬁC√.');return end
if not p.canWear(B)and(C.curWeight(c)+j[4]>C.maxWeight(c)or C.curVolume(c)+j[5]>C.maxVolume(c))then
a.err=b('¯CKˇN[PÕ.');return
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
local v=aI.swapActiveTown(f)a.header(b('–ú'),b('–ë ')..C.curWeight(c)..'/'..C.maxWeight(c)..b(' , ')..C.curVolume(c)..'/'..C.maxVolume(c)..b('  „  TB‡A$')..(v.cash or 0))
local bI={}for T,j in ipairs(aO)do
if a.year>=j[7]and((v.stock[j[1]]or 0)>0 and p.sold(g,j[1])or p.hasItem(j[1]))then bI[#bI+1]=j end
end
if#bI==0 then a.wrap(b('¿XADfVWˆB…V«.'),120,444,26)end
local q,I=a.pager(630,#bI,6)for u=q,I do
local j=bI[u]local e=72+(u-q)*92
local ed=p.localPrice(g,j)local cu=v.stock[j[1]]or 0
local dS=p.hasItem(j[1])a.card(8,e,464,86)a.bold(16,e+5,b(j[2],j[3]),300,19)a.text(318,e+7,j[4]..b('  ¬∑ ')..j[5]..b(' '),146,16,true)
a.text(16,e+27,p.note(j[1]),440,16)a.text(16,e+56,cu..b(' .')..(dS and b(' ¬∑ ')or''),124,16)if dS and not j[9]then
a.btn(144,e+44,114,40,b('¿H»$')..l(1,K(ed*0.55)),function()local x,U=p.sell(f,j[1]);a.err=not x and(U or b('¯ .'))or nil
end)end
if cu>0 then
a.btn(260,e+44,98,40,b('¯ '),function()local x,U=p.buy(f,j[1],true);a.err=x and b('˛UEAYOUE∆OUC(˚–ñZ¡¸).')or U
end)a.btn(360,e+44,110,40,b('˛ $')..ed,function()
local x,U=p.buy(f,j[1],false);a.err=not x and U or nil
end)end
end
a.bottom(a.go('place'))end
end,
[23]=function(m,aO,p,b,aI,a,h,l,D,s,gg)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
p.syncHousing()
local aG=p.weeklyRoomRent(g)or 8
local v=aI.swapActiveTown(f)local T,dj,f9=a.Week.shelterInfo(c)a.header(b('–ñ¡'),b('˜: ')..dj..'  ¬∑  +'..f9..b('  '))local bX=p.props(f)
a.tabs({b('–ì '),b('–ú¡ ¡')..(#bX>0 and' ¬∑ '..#bX or''),b('–•')})local au=p.lease
local ag=p.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b('¿⁄d÷X BZ¡f$')..c.rentDebt,function()
if c.cash<=0 then a.err=b('˝UŒRN.');return end
m.tx(function()local F=D(c.cash,c.rentDebt);c.cash=c.cash-F;c.rentDebt=c.rentDebt-F end)end)e=e+62
end
if au and au.cid==f then
local aV=au.weekly or aG
a.card(8,e,464,62)a.bold(16,e+6,(au.kind=='dorm'and b('˛Ì yˇM')or au.kind=='apt'and b('˜—ä¡=ﬂ O')or b('˛'))..' ¬∑ $'..aV..b('/'),444,19)
a.text(16,e+34,b('¯UE QC$')..math.ceil(au.unpaidExact-1e-6)..b('  ¬∑   $')..(au.deposit or 0),444,17)e=e+70
a.btn(8,e,464,54,b('˜—ä»(O¡*E)'),function()a.confirm(b('˜—ä?'),b('˝⁄Vj sHN[FJ⁄ s¡[PW¡@X.')..((ag or f==c.home and not c.noKin)and''or b(' ¯»ÃINRŒÛ')),function()m.tx(p.terminateLease)end,b('˜—ä'))
end)e=e+66
if ag then a.wrap(b('˜ÿ¡ Z¡P —çwtÈÁ‹ËQ:P‡Ì˚–ú¡ Z¡¸.'),e,444,23)end
else
if ag and not ag.tenant then
a.card(8,e,464,62,function()a.estate=ag;a.screen='estate'end)
a.bold(16,e+6,b('–ñ  : ')..a.Market.homeName(ag),420,19)a.text(16,e+34,b('·&C')..ag.cond..b('/10„RMFyﬁO«'),420,17)a.bold(446,e+18,'‚Ä∫',22,26)e=e+70
elseif c.housing=='relatives'then e=a.wrap(b('–ñ¡C HœFÃQ]G–úÁ‹«IXqYS].'),e,444,23)+8
elseif ag then e=a.wrap(b('˜ÿ¡ Z¡WË]G˜&MCXr‰ˇCZAÒMÃIWCL’ ˚–ú¡ Z¡¸.'),e,444,23)+8 end
local aS={{'dorm',b('˛Ì yˇM'),l(3,s(aG*0.65)),0,'+60'},
{'room',b('˛'),aG,aG,'+75'},{'apt',b('˛'),s(aG*1.65),s(aG*1.65),b('+75, ')},}for T,_ in ipairs(aS)do
a.card(8,e,464,62)a.bold(16,e+6,_[2]..' ¬∑ $'.._[3]..b('/'),320,19)
a.text(16,e+34,b('~HDI').._[5]..(_[4]>0 and b(' ¬∑  $').._[4]or b('„Õ’ J⁄')),320,16)a.btn(350,e+6,116,50,b('˜'),function()local x,w=p.startLease(f,_[1]);a.err=not x and w or nil
end)e=e+68
end
end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b('˛Mf Âq^'),a.go('homes'))end
elseif a.filter==2 then
if#bX==0 then a.wrap(b('ı —ç^›eCPdRŒENG˛MCZ¡:PR¡ÈÁ‹÷ZAË»ŒEtFBwAET.'),212,444,26)end
local q,I=a.pager(640,#bX,5)for u=q,I do
local N=bX[u]local W=208+(u-q)*84
a.card(8,W,464,78,function()a.estate=N;a.screen='estate'end)a.bold(18,W+8,a.Market.homeName(N),300,20)a.bold(322,W+8,b('. ')..N.cond..'/10',120,18,true)
a.text(18,W+42,N.tenant and N.cond>=3 and(((N.mode=='beds'or N.mode=='rooms')and b('   ¬∑ +$')or b('  ¬∑ +$'))..p.rentIncome(N,g)..b('/'))or N==ag and c.housing=='own'and(b('  ¡')..(a.Home.roomIncome(N,g)>0 and b(' ¬∑ ˘ +$')..a.Home.roomIncome(N,g)or''))or a.Home.roomIncome(N,g)>0 and b('  ¬∑ +$')..a.Home.roomIncome(N,g)or b('DNFÊEO~'),420,18)
a.bold(446,W+26,'‚Ä∫',22,26)end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b('˛ ˇ¡'),a.go('homes'))end
else
a.bold(16,e,b('¯BOUA —ç^›e'),448,18)e=e+30
local bw={}for B,cu in pairs(v.locker or{})do if cu>0 then bw[#bw+1]=B end end
table.sort(bw)if#bw==0 then a.wrap(b('¿DG˙O÷ˇIˆBÁ‹ÈoÛ'),e,448,24)end
local q,I=a.pager(716,#bw,8)for u=q,I do
local B=bw[u];local j=aO[B]a.btn(8,e+(u-q)*58,464,52,b('–ó: ')..b(j[2],j[3])..' x'..v.locker[B],function()gg(v,B)end)
end
end
a.bottom(a.go('place'))end
end,
[24]=function(b,a,aB,s)
return function()local c=a.person
a.header(b('¿◊R+S'))
local M=a.Jobs and a.Jobs.current
local eo=(M and M.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)local aG=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local ds=s(aB.foodCost(aB.foodPlan)*7)
local bM=0
for T,ax in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ax.principal>0 then bM=bM+ax.weeklyPay end end
local d3=eo-aG-ds-bM
a.bold(16,76,b('–óB+Sˆf')..(d3>=0 and'+'or'')..a.dollars(d3),448,24)a.text(16,110,b('JV◊C')..a.dollars(eo)..b(' ¬∑ ¡ ')..a.dollars(aG)..b(' ¬∑  ')..a.dollars(ds)..(bM>0 and(b('„ﬂ+M ')..a.dollars(bM))or''),448,17)
local function f7(e,gk,aS,cL,f8)a.bold(16,e,gk,448,18)for O,_ in ipairs(aS)do
local F=8+(O-1)*157
a.btn(F,e+26,150,60,_[2],function()f8(_[1])end)if _[1]==cL then a.box(F+3,e+29,144,54);a.ink(F+6,e+78,138,5)end
end
end
f7(146,b('˛ '),{{'mentor',b('–£')},{'normal',b('˙')},{'hard',b('˜ÒH]')}},aB.tempo,function(r)aB.tempo=r;a.dirty=true end)
a.text(16,236,aB.tempo=='mentor'and b('=ƒ OD¡ÕDFJV◊C-10%')or aB.tempo=='hard'and b(' +15%, ¡ ')or b('y]CJV◊CADJ·'),448,17)
a.bold(16,268,b('˜'),448,18)a.btn(8,294,464,60,a.Feast.name(aB.foodPlan)..' ¬∑ '..a.dollars(ds)..b('PR+Sˆ  ‚Ä∫'),a.go('table'))local dC,dj,a1,L=aB.balance(c)a.line(14,368,466,368)a.bold(16,378,b('–•QM AZ')..': '..(dC>=0 and b('')or b('')),448,20)
local U=b('¯: ')..dj..b(',  ¡ +')..a1..(L>0 and(b('FUBsON ')..L)or'')..'. 'if dC<0 then U=U..(a1<=24 and b('˜=JB=MCÂR›XV.')or b('˜ .'))end
a.wrap(U,408,444,25,3)local c2=aB.remainingDays
if c2>0 then
a.btn(8,490,464,58,b('˝Á÷L œC&f')..c2,function()aB.advanceTurn(c2)end)end
a.btn(8,556,228,64,b('¯'),function()aB.advanceTurn(7)end)
a.btn(244,556,228,64,b('–ú˘'),function()a.confirm(b('¿H÷30@hK?'),b('€ÕNC÷E—ç^*◊Gıt ·◊VM[WiFÃAM[P]fX’FXFpFUC∆OYÛ'),function()aB.advanceTurn(30)end,b('¿H÷[˘'))
end)a.bottom(a.go('deals'))end
end,
[25]=function(Z,J,a,h,K,l,D)
return function(bh,fZ)local aF={}local bQ,bR=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if f~=bh and not i.ghost then
local am=Z.econState and Z.econState(i)or{id='stable',tag=''}if am.id~='decline'then
local aD=J.listVacancies(f,fZ,false)if#aD==0 then aD=J.listVacancies(f,nil,false)end
if#aD>0 then
local cd={}for T,r in ipairs(aD)do
if not a.person or(a.person.edu or 1)>=(r.reqEdu or 1)then cd[#cd+1]=r end
end
local dd=#cd>0 and cd or aD
table.sort(dd,function(q,I)return q.weeklyPay>I.weeklyPay end)local aw=dd[((f-1)%D(3,#dd))+1]local bf,al=h.xy(i.cells[1])local dN=l(5,(math.abs(bQ-bf)+math.abs(bR-al))*5)local L=h.routeCost(i.cells[1])or(dN*3)local cg=(i.services and i.services[2]and i.services[2].open>0)and true or false
local gj=am.id=='boom'and 220 or am.id=='stable'and 120 or 40
aF[#aF+1]={cid=f,city=i,hex=i.cells[1],distKm=dN,econId=am.id,econTag=am.tag,count=#aD,sample=aw,hasUni=cg,score=gj+aw.weeklyPay-K(L*0.8),}end
end
end
end
table.sort(aF,function(q,I)return q.score>I.score end)return aF
end
end,
[26]=function(J,a)
return function()local M=J.current;local c=a.person
if not M or not c or(M.weeksWorked or 0)<2 then return nil end
local ey=J.listVacancies(M.cid,nil,true)local aw=nil
for T,r in ipairs(ey)do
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
return m.tx(function()local gb=J.current and J.current.lastShiftDay
if J.current then J.quit(J.current.cid==Y.cid and J.current.employer==Y.employer)end
J.current={lastShiftDay=gb,cid=Y.cid,roleId=Y.roleId,craftId=Y.craftId or 3,
posTitle=Y.title,tier=Y.tier or 1,employer=Y.employer,basePay=Y.basePay or Y.weeklyPay,weeklyPay=Y.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=Y.load,leaveUntil=0,idle=0,raises=0,}c.job=Y.roleId
c.jobTitle=Y.title..' ¬∑ '..Y.employer
an.record(Y.cid,'jobs',Y.title..' $'..Y.weeklyPay..b('/'),Y.employer,true)a.lastMsg=b('€*o«f')..Y.title..' ($'..Y.weeklyPay..b('/)')if a.log then a.log(b('–†'),b('–£  : '..Y.title..' ('..Y.employer..', $'..Y.weeklyPay..'/).'))end
return true
end),U
end
end,
[28]=function(m,J,b,a,D,s)
return function()local M=J.current;local c=a.person
if not M or not J.leaveCallback then a.screen='map';return end
local e_=s(M.weeklyPay*D(5,M.shiftsDone or 0)/5)a.header(b('–†YBLMP›e!'))a.card(8,72,464,128)a.bold(16,82,(M.posTitle or b('˜'))..' ('..M.employer..')',444,19)a.wrap(b('ı     —ç  ($'..M.weeklyPay..'/). ¯       '..J.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('–£,  ¡ (+$'..e_..')  '),function()
local cK=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()J.quit()end)cK()end)local dG=(M.weeksWorked or 0)>=1 or(M.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dG and b('ı«IYÕ’ QÎ7@hAQ')
or b('˙ ‚ÄîrCLÿhK]R+S'),function()if not dG then a.err=b('˙OYCYÕ 1R+Sˆ@ YT');return end
local cK=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()M.leaveUntil=(a.elapsed or 0)+7 end)cK()end)a.btn(8,384,464,64,b('˙DQ[P›eC(YU÷K’À)'),function()J.leaveCallback=nil;a.screen='place'end)end
end,
[29]=function(m,Z,C,J,b,a,h,K,D)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local am=Z.econState and Z.econState(g)or{id='stable',tag=b('˜')}a.header(b('–†'),h.title(g)..' ¬∑ '..am.tag)a.tabs({b('–†¡'),b('˛'),b('–†'),b('–ì')})
local cJ=a.filter or 1
if cJ==4 then
a.bold(16,208,b('–òW›NfCd ˇ‘ ˆ'),448,18)local aF=J.findRegionalLeads(f,nil)if#aF==0 then
a.wrap(b('ıÕŸ›eËWd“E‚ÄîRVﬂ≈œReP*ÃC…YU.'),238,444,20)
else
local q,I=a.pager(716,D(#aF,15),5)for O=q,I do
local as=aF[O];local e=236+(O-q)*95
local gl=as.hasUni and b(' ¬∑ ı–£–ó')or''a.card(8,e,464,88)a.bold(16,e+7,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' ')..gl,322,17)
a.text(16,e+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),322,16)a.text(16,e+58,as.sample.employer..b('„PTf')..as.count,322,16)a.btn(338,e+18,124,52,b('ı  >'),function()a.sel=as.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if J.current then
local M=J.current
local eT=C.craftLevel(c,M.craftId or 3)local eS=C.craftWageBonusPct(c,M.craftId or 3)local bW=J.findPromotion()a.card(8,204,464,108)a.text(16,284,a.Axe.line(),440,15)
a.bold(16,208,(M.posTitle or c.jobTitle or b('–†'))..' ¬∑ '..J.tierLabel(M.tier or 1),320,16)a.text(16,232,M.employer..' ¬∑ $'..M.weeklyPay..' (+'..eS..'%)',320,16)local cv,cW=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(M)and a.Hands.take
if cv then a.btn(8,316,cW and 228 or 464,46,a.Runs.cur and b('ı ')or cv=='call'and b('ı')or b('–†'),a.go('run'))end
if cW then a.btn(cv and 244 or 8,316,cv and 228 or 464,46,a.Hands.ready()and b('–¢≈]CS')or b('–¢≈]CSfK'),cW)end
a.text(16,256,C.craftName(M.craftId)..': '..eT..'/100 ¬∑ '..b('˜ ')..M.shiftsDone..'/5',320,15)if bW then
a.btn(334,206,130,40,b('¿'),function()a.confirm(b('¿o«IKƒU?'),bW.title..' ¬∑ $'..bW.weeklyPay..b('/+G˜dﬁPd $')..M.weeklyPay..'.',function()
local x,w=J.apply(bW);a.err=not x and w or nil
end,b('¿'))end)end
a.btn(334,bW and 248 or 226,130,40,b('–£'),function()a.confirm(b('–£?'),M.employer..'. '..b('€rMCO¡ BYOY◊œCUq·◊NÃI’ JV◊.'),function()
m.tx(function()J.quit()end)end,b('–£'))end)end
local aD=J.listVacancies(f,cJ)local dk=J.current and 368 or 204
local fV=K((712-dk)/80)local dO,fs=a.pager(716,#aD,fV)local fQ=a.pageMax
local e0={'–ì—Ä–∞–º–æ—Ç–∞','–®–∫–æ–ª–∞','–ö–æ–ª–ª–µ–¥–∂','–í–£–ó'}
local e1={'Basic','School','College','Univ.'}for u=dO,fs do
local r=aD[u]if r then
local e=dk+(u-dO)*80
a.card(8,e,464,74)local eD=(r.bonusPct or 0)>0 and(' (+'..r.bonusPct..'%)')or''local e3=(a.ru and e0 or e1)[r.reqEdu or 1]
a.bold(16,e+6,r.title..' ¬∑ $'..r.weeklyPay..b('/')..eD,322,17)local fw=r.load==3 and b('¡')or r.load==2 and b(' ')or b('')a.text(16,e+29,r.employer..' ¬∑ '..fw,322,16)a.text(16,e+50,b(': ')..e3..' ¬∑ '..C.craftName(r.craftId),322,16)
a.btn(340,e+12,122,50,b('–£DHM['),function()local x,U=J.apply(r)a.err=not x and U or nil
end)end
end
if fQ>1 then
elseif#aD<=1 then
local az=dk+(#aD*80)+8
if#aD==0 then
a.wrap(b('ı —ç       —Ñˆ ('..am.tag..'). ˙—ä      :'),az,444,20)az=az+70
else
a.bold(16,az,b('ı›NC‘ ‚ÄîÕÊC ThW”+:'),448,16)az=az+26
end
local aF=J.findRegionalLeads(f,cJ)for O=1,D(2,#aF)do
local as=aF[O]if az+76<=712 then
a.card(8,az,464,72)a.bold(16,az+6,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' '),320,16)a.text(16,az+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),320,15)
a.btn(336,az+11,126,50,b('–ï >'),function()a.sel=as.hex;a.screen='trip'end)az=az+78
end
end
end
a.bottom(a.go('place'))end
end,
[30]=function(an,aI,G,a,h)
return function(cX,ga,ah,fH)local fe,gf=a.hero,a.elapsed*24+(a.hour or 8)local x,ai=a.Week.travel(cX,ga)if not x then return false end
a.hero,a.sel,a.center=ah,ah,ah
if a.Items then a.Items.onHexEnter(ah)end
G.syncHere()h.updateRoutes()local f=h.S(ah)if f then an.onArrive(f);if aI then aI.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if ai and ai.stopReason then a.err=ai.stopReason end
if a.Trip then a.Trip.met(cX)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(cX)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fH,fe,ah,gf)end
return true
end
end,
[31]=function(m,b,G,a,h,l)
return function(af,bF)local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b('¯+·]')end
if af=='car'then
if not bF and a.year<1930 then return false,b('–ê”Ju YÂ ˆ[W 1930›.')end
if bF and a.year<1922 then return false,b('¿~L◊œÈo ˇ¡RN')end
if not bF and g.class<2 then return false,b('¯U›eﬂ≈')end
end
local ao=af=='cart'and 38 or af=='boat'and 46 or(bF and 145 or 320)if c.cash<ao then return false,b('¯ ')..a.dollars(ao)end
return m.tx(function()c.cash=c.cash-ao
local cz=1
for T,r in ipairs(G.vehicles)do cz=l(cz,r.id+1)end
G.vehicles[#G.vehicles+1]={id=cz,kind=af,hex=a.hero,cond=bF and 5 or 9,fuel=af=='car'and(bF and 8 or 20)or 0,}G.activeVid=cz
G.syncHere()return true
end)end
end,
[32]=function(m,b,G,a,D)
return function(r)local c=a.person
if not r or not c then return false end
local bC=G.tank and G.tank(r)or 20
if r.kind=='car'and(r.fuel or 0)<bC then
if c.cash<5 then return false,b('¯‹$5ÎŸÿ')end
return m.tx(function()c.cash=c.cash-5;r.fuel=bC;G.syncHere();return true end)end
if r.cond<9 then
local dU=a.Items and a.Items.hasItem(9)local L=dU and 0 or G.fixCost and G.fixCost(r)or 14
if c.cash<L then return false,b('¯œ sDAZA$')..L end
return m.tx(function()if dU then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-L end
r.cond=D(10,r.cond+4)G.syncHere()return true
end)end
return false
end
end,
[33]=function(b,a,h,l,aM,s)
return function(bh,aU)
local aP,bd=h.Cities()[bh],h.Cities()[aU]if not aP or not bd or aP.ghost or bd.ghost or bh==aU then return{}end
local dt,dv=h.xy(aP.cells[1]);local du,dw=h.xy(bd.cells[1])local aJ=l(1,math.abs(dt-du)+math.abs(dv-dw))local ac={}if aP.roadNet and aP.roadNet==bd.roadNet and aJ<=45 then
local b_=aM(bh*13+aU,(a.elapsed or 0)+101,6)-1
local bP=l(2,s(aJ*(a.year>=1955 and 0.45 or 0.75)))local dc=bP>10
local bO=l(3,s(aJ*0.45))+(dc and 4 or 0)ac[#ac+1]={mode='bus',tag=dc and b('˜ ')or b('˝'),
title=b('–úe&h'),fare=bO,hours=bP,overnight=dc,seats=b_,toCid=aU}end
if aP.railNet and aP.railNet==bd.railNet then
local fd=not aP.station or not bd.station
if fd then
ac[#ac+1]={mode='freight',tag=b('–ì≈VPNT'),
title=b('–ñ/PNÌ(ÊEVœC·ƒ)'),fare=0,hours=0,seats=-1,toCid=aU}else
local b_=aM(bh*19+aU,(a.elapsed or 0)+202,8)local bP=l(1,s(aJ*(a.year>=1955 and 0.28 or 0.40)))local bO=l(5,s(aJ*0.70))
ac[#ac+1]={mode='rail',tag=b('–ë  '),title=b('¿dhK’'),fare=bO,hours=bP,overnight=bP>12,seats=b_,toCid=aU}end
end
if a.year>=1938 and aP.class>=3 and bd.class>=3 and aJ>=10 then
local b_=aM(bh*29+aU,(a.elapsed or 0)+303,5)-1
local bO=l(18,s(aJ*1.65))ac[#ac+1]={mode='air',tag=b('–ë '),title=b('–ê'),fare=bO,hours=l(1,s(aJ*0.12)),overnight=false,seats=b_,toCid=aU
}end
return ac
end
end,
[34]=function(m,b,a,h,l,D,dh,aM)
return function(S)local c=a.person
if not S or S.seats<=0 then return false,b('–ú√ÎŒ~RN')end
if c.cash<S.fare then return false,b('¯CQN@UŒÎZN')end
return m.tx(function()
c.cash=c.cash-S.fare
local eL=aM(S.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if S.mode=='air'and eL<=10 then
c.cash=c.cash+S.fare
a.Week.travel(1)return false,b('–† YU¡ -BK~ ‚Äî@UABZNPOˇUr]Dˆ!')end
local eY=h.Cities()[S.toCid]c.energy=l(0,c.energy-D(16,l(2,S.hours)))dh(S.hours,'ride',eY.cells[1],S.mode)return true
end)end
end,
[35]=function(C,b,G,a,h,A,l,f6,aM)
return function()
local ee=f6(a.hero)if ee<=0 and not h.city(a.hero)then
return false,b('–óÃIN*H’@eAr‘Í.')end
if(a.hour or 8)>=21 then return false,b('¯ˆÎOC&⁄G–õC=A]Œ.')end
local dZ=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if G.hitchKey==dZ then
return G.hitchRes.ok,G.hitchRes.msg,G.hitchRes.destHex
end
local c=a.person
local e7=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local f5=ee*10
local eN=((c.stats and c.stats[5]or 5)-5)*4
local eF=C.curVolume(c)>35 and-18 or 0
local bL=A(e7+f5+eN+eF,5,85)local E=aM(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local x=E<=bL
local ah=nil
if x then
local bi,aS=h.city(a.hero),{}for f,i in ipairs(h.Cities())do
if not i.ghost and f~=h.S(a.hero)and(not bi or bi.roadNet==i.roadNet)then
local bq=h.routeSteps(i.cells[1])if bq and bq>=2 and bq<=10 then aS[#aS+1]=i.cells[1]end
end
end
for T,N in ipairs(aS)do if N==a.sel then ah=N end end
ah=ah or aS[aM(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),l(1,#aS))]if not ah then x=false end
end
local U=x and(b('˙D◊VZ[P~MSIE')..h.shortPlace(ah))
or b('–óB—çYÙdRw…·◊VZ[ (Á‹KÁ»+ˆˇhd).')G.hitchKey=dZ
G.hitchRes={ok=x,msg=U,destHex=ah}return x,U,ah
end
end,
[36]=function(m,C,b,G,a,h,dQ,l,D,dh)
return function()local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)G.syncHere()a.header(b('˝'),h.shortPlace(a.hero))
a.tabs({b('˛'),b('–¢'),b('–ê')})if a.filter==1 then
local ca=h.S(a.sel)if not f then
a.wrap(b('˛d √IÊErSU.'),216,444,26)elseif not ca or ca==f then
a.bold(16,210,b('˛BÁ‹»YˆË:'),448,19)local bn={}for B,i in ipairs(h.Cities())do
if B~=f and not i.ghost then
local aw
for T,S in ipairs(G.listTickets(f,B))do if S.seats>=0 and(not aw or S.fare<aw.fare)then aw=S end end
if aw then bn[#bn+1]={i,aw}end
end
end
table.sort(bn,function(F,e)return F[2].fare<e[2].fare end)if#bn==0 then a.wrap(b('˙ˆB&ŒE…~MG˙Dˆ[r‘FÿhOKqeB^.'),248,444,26)end
local q,I=a.pager(716,#bn,7)for u=q,I do
local i,S=bn[u][1],bn[u][2]local e=242+(u-q)*67
a.card(8,e,464,62,function()a.sel=i.cells[1];a.page=1 end)a.bold(16,e+7,h.title(i),330,20)a.text(16,e+35,S.title..' ¬∑ ~'..S.hours..b(' ')..' ¬∑ '..h.title(h.Countries()[i.country]),340,16)
a.bold(366,e+18,b(' $')..S.fare,96,20,true)end
else
a.bold(16,212,b('˝ . ')..h.title(h.Cities()[ca]),290,21)a.btn(320,206,152,42,b('˝≈CeË'),function()a.sel=a.hero end)local ck=G.listTickets(f,ca)
if#ck==0 then
a.wrap(b('¿⁄EyˇURNf—çA√B…sœ@ehZASiG–úÁ‹LÃ√I@≈^›eÛ'),262,444,26)end
for O,S in ipairs(ck)do
local e=258+(O-1)*96
a.card(8,e,464,88)a.bold(16,e+8,S.title,316,20)if S.seats<0 then
a.text(16,e+42,b('¿dÕZNVRN'),316,18)else
a.text(16,e+36,'$'..S.fare..' ¬∑ '..b('  ')..S.hours..b(' ')..(S.overnight and b('FRŒ^')or''),316,18)
a.text(16,e+60,S.seats>0 and(b('y~œÈ√f')..S.seats)or b('∆Œ~È√RN'),316,17)if S.seats>0 then
a.btn(334,e+16,128,56,b('˛'),function()dQ(h.Cities()[S.toCid].cells[1],function()local x,U=G.buyTicket(S)
if not x then a.err=U end
end)end)end
end
end
end
elseif a.filter==2 then
local bi=G.vehiclesAt(a.hero)local e=208
local q,I=a.pager(716,#bi,2)for O=q,I do
local r=bi[O]local bC=G.tank(r)a.card(8,e,464,162)a.bold(16,e+7,G.name(r)..(r.id==G.activeVid and b('„ +NC∆')or''),448,20)
a.text(16,e+33,b('·&C')..r.cond..'/10'..(r.kind=='car'and(b('„“ŸE')..r.fuel..'/'..bC)or'')..b(' ¬∑  +')..G.spec(r)[11]..b(' '),448,17)local F,W=14,e+56
local function aT(c0,fa)a.btn(F,W,148,46,c0,fa);F=F+152;if F>400 then F,W=14,W+52 end end
if r.kind=='car'and r.fuel<bC then aT(b('–ë $5'),function()G.activeVid=r.id;local x,w=G.refuelOrRepair(r);a.err=not x and w or nil end)end
if r.cond<9 then
if f then aT(b('˜ $')..G.fixCost(r),function()a.Fix.service(r)end)end
if r.kind=='boat'or not f then if a.Items.hasItem(9)and(r.kind~='car'or r.fuel>=bC)then aT(b('–ò '),function()local x,w=G.refuelOrRepair(r);a.err=not x and w or nil end)end end
if r.kind~='boat'then aT(b('˜i^„ 2Ù'),function()a.Fix.garage(r)end)end
end
if r.id~=G.activeVid then aT(b('–ï»∆'),function()m.tx(function()G.activeVid=r.id;G.syncHere();h.updateRoutes()end)end)end
if f then
aT(b('¿H»$')..G.value(r),function()a.confirm(b('¿: ')..G.name(r)..'?',b('€rMC')..a.dollars(G.value(r))..'.',function()a.Market.sellVehicle(r)end,b('¿'))
end)end
e=e+170
end
if#bi==0 then e=a.wrap(b('–óÃI ŒEOKBNG–úoB¡“iFCƒ ¡ ·Z.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b('–†]foFKÿF~'),a.go('cars'))
end
if#G.vehicles>#bi then a.btn(8,644,464,62,b('–ìC·J]fA√'),a.go('spots'))end
else
local x,U,ah=G.checkHitchhike()local e=a.wrap(U,216,444,26)if x and ah then
a.btn(8,e+16,464,64,b('˜√Ir‘À@E')..h.shortPlace(ah),function()
dQ(ah,function()m.tx(function()C.gainCraft(c,8,0)dh(D(12,l(2,(h.routeSteps(ah)or 3))),'ride',ah,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b('–ñ»∆yoCˇ¡Ùd'),function()
if a.Week.spend(60)then c.energy=l(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[37]=function(o,a,h,A,l,s)
return function(f)local g=h.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local d5=o.old[f]
if d5 then
local u=o.base(f)/A(s((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=s(d5*u)local w=a.Mayor
if w and o.mayorCid==f and w.debt>0 and not w.debtWk then w.debt=s(w.debt*u);w.debtWk=l(1,s(w.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=s(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=A(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[38]=function(o,a,h,l,s)
return function(f)
local g=h.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bD=o.ensureCityGov(f)local cE=o.base(f)local ex=bD>14 and l(0.55,1.0-(bD-14)*0.06)or(bD<8 and 1.10 or 1.0)local bA=s(cE*(bD/10.0)*ex)
local j=g.d or{care=5,clean=5,safe=5}local bp=s(cE*0.74+(j.care+j.clean+j.safe)*(cE*0.012))if a.Mayor then bp=a.Mayor.spending(f)end
local ag=a.Town and a.Town.revenue(f)or 0
if ag>0 then bA=bA+ag else bp=bp-ag end
return bA,bp,(bA-bp)end
end,
[39]=function(C,an,o,a,h,A,K,l,D,s)
return function(f)
local c=a.person;local g=h.Cities()[f]if not c or not g then return 0,50 end
local ce=o.getFame(f)local e2=((c.edu or 1)-1)*5
local eO=(c.stats and c.stats[5]or 5)*2
local fh=K(C.craftLevel(c,16)*0.28)local fR=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local cU=0
for T,i in ipairs(an.contacts)do if i.cid==f and(i.trust or 0)>=50 then cU=cU+1 end end
local dW=A(s(ce*0.4+e2+eO+fh+D(5,cU)*3+fR),5,96)local dX=A(g.support or 52,42,74)
return s(dW*100/l(1,dW+dX)),dX
end
end,
[40]=function(m,C,b,o,a,K,l)
return function(f)local c=a.person
if(a.elapsed or 0)==o.lastSpeechDay then
return false,b('€ﬁCƒDÚŒ~ ‚Äî*z~MCsO!')
end
if c.energy<10 then return false,b('¯‹10Õ~HDAPDU')end
return m.tx(function()if not a.Week.spend(120)then return false,a.err end
o.lastSpeechDay=a.elapsed or 0
c.energy=l(0,c.energy-10)local a1=4+K((c.stats and c.stats[5]or 5)*0.6)
C.gainCraft(c,16,2)local da=o.addFame(f,a1)o.lastActionMsg=b('€DZA∆ˇ! –ò√]Df')..da..'/100.'a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[41]=function(m,C,b,o,a,h)
return function(f)
local c=a.person;local g=h.Cities()[f]local L=18+(g and g.class or 1)*8
if c.cash<L then return false,b('¯ ')..a.dollars(L)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b('–õDVAˇ¡P[ ‚ÄîW+ˆˇ*ÙL’*≈@.')end
return m.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-L
local da=o.addFame(f,12)C.gainCraft(c,16,3)o.lastActionMsg=b('¿+ƒjœCDQA›N! –ò√]Df')..da..'/100.'
a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[42]=function(m,b,o,a,h,A,aM)
return function(f,cA)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b('¯U YÕ ÊœhQ√Q (2/4)')end
if not cA and o.getFame(f)<25 then return false,b('¯∆√]DI›eCY 25/100')end
if o.mayorCid>0 then return false,b('ı  —ç.')end
if not cA and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b('˜+ˆˇCƒjÙL’ ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(' .')end
if not cA and c.cash<25 then return false,b('–òOSœP] $25')end
return m.tx(function()if not cA then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cx=o.pollSupport(f)local ge=aM(f*43,(a.elapsed or 0)+811,11)-6
local cf=A(cx+ge,8,94)if cf>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=A(cf+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('–ú—ç . ')..h.title(g)o.lastActionMsg=b('¿˙–ë–ï˝–ê ('..cf..'%)! ı  –ú—ç . '..h.title(g)..'!')
a.log(b('ı'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b('¯ '..cf..'% ( 51%). –£ !')a.log(b('ı'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[43]=function(m,b,o,a,A)
return function(f,b8)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b('¯J⁄ÈUˆRCˇCOB@U.')end
local d6=o.cityTax[f]local c9=A(d6+b8,4,20)if c9==d6 then return false end
return m.tx(function()o.cityTax[f]=c9
o.lastDecree.tax=a.elapsed or 0
local ez=b8>0 and(-b8*2)or(-b8)o.changeApproval(f,ez)
o.lastActionMsg=b('–ì  ¡: '..c9..'% ( '..o.approval[f]..'%).')a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[44]=function(m,Z,b,o,a,h,D)
return function(f,av)local g=h.Cities()[f]if o.mayorCid~=f or not g then return false end
local T,b2=o.ensureCityGov(f)local L=o.big(f,av=='care'and 220 or av=='edu'and 250 or 190)if b2<L then
return false,b('ı      ( '..a.dollars(L)..',  '..a.dollars(b2)..')!')end
if(a.elapsed or 0)-(o.lastDecree[av]or-99)<14 then
return false,b('–†YﬁC‘G¯VCOKUC‚ÄîÙL’@C+S.')end
return m.tx(function()o.treasury[f]=b2-L
o.lastDecree[av]=a.elapsed or 0
local q=o.acts[f]or{};o.acts[f]=q
local cL=q[av]and q[av][1]or 0
q[av]={D(4,cL+2),26}Z.refresh()local j,df=g.d,av=='care'and 5 or av=='clean'and 4 or av=='safe'and-2 or 6
o.changeApproval(f,df)local gp=av=='care'and b('–ëÊ&˘f+˘oB')..j.care..'/10'
or av=='clean'and b('ı~BAjTfDYB')..j.clean..'/10'or av=='safe'and b('¿Q≈Ÿf’d]DI')..j.safe..'/10'or b('–®Xq&ÒMNrZAU')o.lastActionMsg=gp..' ¬∑ -'..a.dollars(L)..b(' Óœ„ ~yUC')..(df>0 and'+'or'')..df..'%'
a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[45]=function(m,Z,b,o,a,h,l)
return function()
local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c_=(o.mayorCid==f)local ci=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c_ and m.screens.mayor_office then a.screen='mayor_office';return end
local ce=o.getFame(f)local ec=o.pollSupport(f)a.header(c_ and b('˛oNÈ—çO')or b('–†'),h.title(g))local e=72
if c_ or ci then
local bD,b2,eA=o.ensureCityGov(f)local bA,bp,d4=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b('˛ ')..a.dollars(b2)..b('„ B+Sˆ ')..(d4>=0 and'+'or'')..a.dollars(d4),444,20)
a.text(16,e+38,b(' ')..a.dollars(bA)..b(' ¬∑  ')..a.dollars(bp)..b('„RJ⁄ ')..bD..'%',444,17)a.bar(e+64,b('˙'),eA,100)a.text(16,e+104,b('–ú˘ ')..g.d.care..b('„ –ßDYB')..g.d.clean..b('„ –ë’d]DI')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b('–ú—ç: ')..Z.mayor(g),444,20)a.text(16,e+36,b('–ëˆNP«“ÊEY≈&AOAA—ç.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,ce<0 and b('˝=W‡ ')or b('ı ˆ'),math.abs(ce),100)a.bar(e+40,b('–ìX”BBd'),ec,100)
e=e+84
a.btn(8,e,464,58,b('€D÷∆ˇA¬∑ 2ÙF10WZ'),function()local x,w=o.giveSpeech(f);a.err=not x and w or nil
end)a.btn(8,e+66,464,58,b('–õDVAANB¬∑ $')..(18+g.class*8)..b(' ¬∑ +12 '),function()
local x,w=o.runCampaignAds(f);a.err=not x and w or nil
end)local bK=a.Mayor and a.Mayor.camp
if bK and bK.cid==f then
a.bold(16,e+136,b('€ TQG˝EX”V&@f')..l(0,bK.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b('€DFQCŸDVFMCQV.'),448,17)else
a.btn(8,e+132,464,58,b('€o‘[PÈ—çÂ„ J⁄ ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b('€o‘[PÈ—çÂ?'),b('˛i& ¡ 4R+SF@UIƒeREI›eG˜d Bd ÍXE')..ec..b('%FÔU 51%G¿AK+Cƒ ·MCœˆˆ OY.'),function()
local x,w=a.Mayor.nominate(f);a.err=not x and w or nil
end,b('€o‘['))end)end
if not ci then a.btn(8,e+198,228,52,b('ı'),function()a.open('jobs',3)end)end
a.btn(ci and 8 or 244,e+198,ci and 464 or 228,52,b('¿ÁLV»e'),function()a.Purse.go('gift')end)
if not(bK and bK.cid==f)then
local W=e+256
a.bold(16,W,b('–ßwÔ‹TQ'),448,18);W=W+25
for T,i in ipairs(a.Mayor.checks(f))do if W<664 then a.text(16,W,(i[2]and'+ 'or'- ')..i[1],448,17);W=W+22 end end
end
a.bottom(a.go('place'))
end
end,
[46]=function(a,h)
return function()local ac={}local bQ,bR=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if not i.ghost and i.services and i.services[3]and i.services[3].open>0 then
local bf,al=h.xy(i.cells[1])local aJ=math.abs(bQ-bf)+math.abs(bR-al)local bq=h.routeSteps(i.cells[1])local L=h.routeCost(i.cells[1])ac[#ac+1]={cid=f,city=i,dist=aJ,steps=bq,cost=L,hex=i.cells[1]}end
end
table.sort(ac,function(q,I)return(q.cost or 9999)<(I.cost or 9999)end)
return ac
end
end,
[47]=function(m,t,C,an,b,a)
return function(f)local c=a.person;local v,U=t.localClinicState(f)if v~='open'then return false,U end
local bv=6+(c.illness or 0)*4
if c.cash<bv then return false,b('¿¡  ')..a.dollars(bv)end
if t.visitDay==a.elapsed then return false,b('ıOPdWŒ~ﬁCYS.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()t.visitDay=a.elapsed
c.cash=c.cash-bv
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
C.heal(c,12)t.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}an.record(f,'clinic',b('˙ $')..bv,b('˘'),true)return true
end)end
end,
[48]=function(m,t,C,b,a)
return function(f)local c=a.person;local v,U=t.localClinicState(f)if v~='open'then return false,U end
if(a.elapsed or 0)-t.charityDay<7 then return false,b('–ëÃQœ*z¡ ‚Äî OPR+Sˆ.')end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()t.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
C.heal(c,5)t.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[49]=function(b,a,h)
return function(f,fb)local c=a.person;local g=h.Cities()[f]if not g or g.ghost then return nil end
local aL=fb or((c and c.edu or 1)+1)if aL>4 then return nil end
if aL==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b('ıL XB(Q√Q)'),classes=8,fee=18}end
elseif aL==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b('–†tÃU]CZˇC/ ˛X+'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b('Ïœh&À (EK)'),classes=14,fee=46}end
elseif aL==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b('–ì”ËDUœh–£&ÒMN (ı–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b('˝D◊˘uœhı–£–ó (–òLN)'),classes=20,fee=85}
end
end
return nil
end
end,
[50]=function(Z,t,a,h,l)
return function(fG)local ac={}local bQ,bR=h.xy(a.hero)local eU=h.S(a.hero)for f,i in ipairs(h.Cities())do
if f~=eU and not i.ghost then
local aa=t.availableCourse(f,fG)if aa then
local bf,al=h.xy(i.cells[1])
local dM=math.abs(bQ-bf)+math.abs(bR-al)local bq=h.routeSteps(i.cells[1])local L=h.routeCost(i.cells[1])local cg=(i.services and i.services[2]and i.services[2].open>0)and true or false
local aG=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(i))or 8
local am=Z and Z.econState and Z.econState(i)ac[#ac+1]={cid=f,city=i,hex=i.cells[1],distKm=l(5,dM*5),steps=bq,sortKey=(L or(dM*12))-(cg and 8 or 0),crs=aa,hasUni=cg,wkRent=aG,econTag=am and am.tag or'',}end
end
end
table.sort(ac,function(q,I)return q.sortKey<I.sortKey end)return ac
end
end,
[51]=function(m,t,b,a,h,l)
return function(aa,b0)local c=a.person
if not aa or t.course then return false end
if b0 then
if not(a.Jobs and a.Jobs.current)then return false,b('¯U OY~QS')end
elseif c.cash<aa.fee then
return false,b('¯‹BÀ ')..a.dollars(aa.fee)end
return m.tx(function()if not b0 then c.cash=c.cash-aa.fee end
local fr=l(0,(c.stats and c.stats[4]or 5)-5)local fL=l(4,aa.classes-fr)
t.course={targetEdu=aa.targetEdu,cid=h.S(a.hero)or 1,name=aa.name,classesNeed=fL,classesDone=0,missed=0,sponsored=b0 and true or false,bondWeeks=b0 and 8 or 0,fee=aa.fee,}if b0 then t.bond={weeks=8,fee=aa.fee}end
return true
end)end
end,
[52]=function(m,a,l,D,bB)
return function(V,bb)local c=a.person
if V then bb=D(bb,bB((V.principal or 0)+(V.accruedInt or 0)))end
if not V or not c or bb<=0 or c.cash<math.ceil(bb)then return false end
return m.tx(function()local eM=math.ceil(bb)c.cash=c.cash-eM
local d9=D(V.accruedInt or 0,bb)
V.accruedInt=bB((V.accruedInt or 0)-d9)local fS=bB(bb-d9)V.principal=l(0,bB(V.principal-fS))V.stage=0
V.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[53]=function(t,a,K,l)
return function()local bS=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bS=bS+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bS=bS+l(0,d.lastProfit or 0)end end
local ak=K(bS*8/10)*10
for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then ak=ak+K(a.Biz.liquidationValue(d)/20)*10 end end
for T,ax in ipairs(t.loans)do if ax.kind=='biz'then ak=ak-ax.principal end end
ak=l(0,K(ak/10)*10)if a.person.traits and a.person.traits.record then ak=K(ak/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then ak=l(1000,ak)end
return ak
end
end,
[54]=function(t,a,h,l)
return function(L,cH)local ag,ab,aV=t.finance(L)local c=a.person
if not ag or c.cash<ag then return false,aV end
c.cash=c.cash+ab
local x,ar=cH()if not x then c.cash=c.cash-ab;return false,ar end
local B=1
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for T,ax in ipairs(t.loans)do B=l(B,ax.id+1)end
t.loans[#t.loans+1]={id=B,country=h.C(a.hero),principal=ab*1.0,rate=0.08,accruedInt=0.0,weeklyPay=aV,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,ar
end
end,
[55]=function(m,t,b,a,h,K,l,bB)
return function(de,f2,gn,af,fk)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if not c or not f or not g or g.ghost then return false,b('¯UÕ◊/TB›e')end
local dT=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fj=a.Items and next(a.Items.ownedHome)~=nil
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for T,ax in ipairs(t.loans)do
if ax.kind==(af or'general')then return false,b('–¢h+MﬁPdﬁC√G˜=JBKdMCŒ.')end
end
if af=='student'then
if not fk and not dT then
return false,b('˝     (   60+)  ')
end
elseif not dT and not fj then
return false,b('–ë◊“NrÒ¡œ@~ ZA^PWyDU]D')end
if af~='student'and af~='family'and de>t.creditLimit()then
return false,b('–ë◊›YV@»…ÊC')..a.dollars(t.creditLimit())
end
return m.tx(function()local B=1
for T,ax in ipairs(t.loans)do B=l(B,ax.id+1)end
local V={id=B,country=g.country,principal=bB(de),rate=f2,accruedInt=0.0,weeklyPay=gn,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=af or'general',
}t.loans[#t.loans+1]=V
c.cash=c.cash+K(de)return true,V
end)end
end,
[56]=function(m,t,an,b,a,h,A,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b('¯‹YÕ 20Õ~HD.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()c.energy=c.energy-10
local a1=12+g.class*8
local bL=t.arrestChance(g,20)local E=a.rollHero(100)if E<=bL then
t.openCase(f,b('˛'),a1*2,14,3)for T,i in ipairs(an.contacts)do if i.cid==f then i.trust=l(0,i.trust-18)end end
return false,b('ÏL&! ¯=UE]COOSDEL’ 3@.')else
c.cash=c.cash+a1
c.stress=A((c.stress or 0)+8,0,100)return true,b('–£ $')..a1
end
end)end
end,
[57]=function(m,t,C,b,a,h,l)
return function()local c=a.person;local f=h.S(a.hero)a.header(b('–ì '),b('–ó ')..c.health..'/100 ¬∑ '..C.illName(c.illness)..(t.recovery and(b('„ÎKOÀ ˇ¡ ')..t.recovery.daysLeft..b(' .'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b('¿o«Iÿ¡ TDE(√I')..c.meds..')',function()m.tx(function()c.meds=c.meds-1;c.illness=l(0,c.illness-1);C.heal(c,6)end)end)e=e+64
end
if f then
local v,U=t.localClinicState(f)a.bold(16,e+4,h.title(h.Cities()[f])..': '..U,448,18)e=e+34
if v=='open'then
local bv=6+(c.illness or 0)*4
a.btn(8,e,228,60,b('˛PO„ 2Ù„ $')..bv,function()local x,w=t.visitClinic(f);a.err=x and b('ıO ”YSPdq==Z UÛ')or w
end)a.btn(244,e,228,60,b('–ëÃQ= L+I¬∑ 5Ù'),function()local x,w=t.charityVisit(f);a.err=x and b('ıd*oAÃQ]G¿OÌK¡È+UÛ')or w
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b('˝≈CÊ&˘ ^'),448,18)e=e+36
local ck=t.findNearestClinics()local ab=0
for T,N in ipairs(ck)do
if N.cid~=f and ab<4 and e+76<=684 then
ab=ab+1
local e4=N.cost and C.stepEnergy(c,N.cost)or 999
local cN=(c.illness or 0)>=2 or c.health<=35 or e4>c.energy
a.card(8,e,464,72)a.bold(16,e+8,h.title(N.city),310,19)a.text(16,e+38,(N.steps and(b('^FVf')..N.steps)or b('ÊEOK^'))..(cN and b('„*^ d]')or''),316,17)
a.btn(334,e+10,130,52,cN and b('–ë')or b('–ú'),function()a.sel=N.hex
if cN and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if ab==0 then a.text(16,e,b('˝≈ YÂÕÊ&˘RC√].'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[58]=function(m,t,C,an,b,a,h,K,fi,l,D,fU)
return function(cs)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if f and g and g.ghost then f=nil end
a.header(cs==1 and b('–£¡')or cs==2 and b('–ë')or b('˜qsu'),f and h.title(g)or nil)
if cs==1 then
local fK=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,b('˙OV&f')..fK[c.edu or 1]..' ('..(c.edu or 1)..b('  4) ¬∑  ')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if t.course then
local i=t.course
local bJ=h.Cities()[i.cid]local eh=(f==i.cid)a.bold(16,e,i.name..(bJ and(' ¬∑ '..h.title(bJ))or''),448,19)a.bar(e+30,b('–ó'),i.classesDone,i.classesNeed)e=a.wrap(eh and b('¿Â ‘*Ej&TF+iqNÒiPHFÃAƒP›eCA√I14Õ~HDG¿HˇUf')..i.missed..'.'
or b('€ﬁÚ›eB¡:*Â*HTˆ[G¿HˇUf')..i.missed..'.',e+72,444,24)+8
if eh then
a.btn(8,e,464,58,b('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if t.lastSelfStudyDay==a.elapsed then a.err=b('˜Œ~PﬁCs&Jp.');return end
if c.energy<24 then a.err=b('¯‹YÕ 24Õ~HD.');return end
if not a.Week.spend(120)then return end
t.lastSelfStudyDay=a.elapsed or 0
c.energy=l(0,c.energy-16)i.classesDone=i.classesDone+1
if i.classesDone>=i.classesNeed then fi(i)end
end)elseif f and t.availableCourse(f,i.targetEdu)then
a.btn(8,e,464,58,b('¿L√pIˆB¬∑ $12'),function()
if c.cash<12 then a.err=b('¯ $12.');return end
m.tx(function()c.cash=c.cash-12;i.cid=f end)end)elseif bJ then
a.btn(8,e,464,58,b('¿‘IyO]f')..h.title(bJ),function()a.sel=bJ.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b('–ëH÷¡'),function()a.confirm(b('–ëH÷¡?'),b('¿HUœCs«qQBBÀ*H‘.'),function()m.tx(function()t.course=nil end)end,b('–ë'))
end)if t.bond then a.wrap(b('˛ QZ OY~QSfYOY»ˇ¡ ')..t.bond.weeks..b('R+.F=CÒ‘IDIQ.'),e+134,444,24)end
elseif(c.edu or 1)>=4 then
e=a.wrap(b('€CyOV&CKUGıi YÂÈ√BOFˆzDVF¡œq◊H.'),e,444,26)+10
if f and g.services and g.services[2]and g.services[2].open>0 then
a.btn(8,e,464,60,b('¿OÀ*A&ÒMNC¬∑ $35F3ÙF16WZ'),function()if t.lastSelfStudyDay==a.elapsed then a.err=b('¯BŒ~ QMR.');return end
if c.cash<35 or c.energy<20 then a.err=b('¯‹$35q20Õ~HD.');return end
if not a.Week.spend(180)then return end
t.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
C.gainCraft(c,13,5);C.gainCraft(c,14,3)end)end
else
local aL=(c.edu or 1)+1
local aa=f and t.availableCourse(f,aL)if aa then
a.bold(16,e,aa.name,448,20)e=a.wrap(b('–ó: ')..aa.classes..b(',   ,   . –ú ˇ  . ¿   +1.'),e+30,444,24)+8
a.btn(8,e,464,60,b('ÏpQ[qQ÷¬∑ $')..aa.fee,function()local x,w=t.enroll(aa,false);a.err=not x and w or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b('¿DIQM OY~QSI¬∑ 8R+SID'),function()
local x,w=t.enroll(aa,true);a.err=not x and w or nil
end)e=e+68
end
elseif f then
e=a.wrap((aL==4 and b('–£&ÒMN')or aL==3 and b('–£ˇ')or b('–®'))..b('  .'),e,444,26)+4
end
local cq=t.findNearestSchools(aa and 4 or aL)if not(aa and aL==4)and#cq>0 then
a.bold(16,e+6,aa and b('–ìC√I&ÒMN:')or b('–ëŸCeËFCQ:'),448,18)
e=e+34
for O=1,D(4,#cq)do
if e+72<=772 then
local Q=cq[O]a.card(8,e,464,70)a.bold(16,e+8,h.title(Q.city)..' ¬∑ ~'..Q.distKm..b(' '),320,19)a.text(16,e+38,b(' $')..Q.crs.fee..b('„ﬂ^QB$')..Q.wkRent..b('/ ¬∑ ')..Q.econTag,320,17)
a.btn(340,e+9,124,52,b('–ú'),function()a.sel=Q.hex;a.screen='trip'end)e=e+78
end
end
elseif not aa and#cq==0 then
a.wrap(b('¯CKŸ·A—ç^RCQGÏMCKfX YÂ ˆ[qsÂ ˆ[.'),e+8,444,24)
end
end
elseif cs==2 then
local e=74
local dA=false
for T,V in ipairs(t.loans)do
if V.principal>0 and e<480 then
dA=true
local b1=V.principal+V.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(V.kind=='family'and b('˜tœ@X')or V.kind=='student'and b('–£ ¡')or V.kind=='biz'and b('˛+MÎS')or b('˛'))..' ¬∑ '..(b1<10000 and string.format('$%.2f',b1)or a.dollars(math.ceil(b1))),444,20)
local gd=({[0]=b('QAWH'),b('‰HT'),b('eCpE◊T'),b('L&C JV◊'),b(' ')})[D(4,V.stage or 0)]a.text(16,e+34,fU(V.rate)..b('P›~„ ')..a.money(V.weeklyPay)..b('/ ¬∑ ')..gd,444,17)
a.btn(14,e+60,224,46,b('ı ')..a.money(l(25,V.weeklyPay*4)),function()if not t.payLoan(V,l(25,V.weeklyPay*4))then a.err=b('¯CQN@UŒ.')end
end)a.btn(242,e+60,224,46,b('ÏÂIÃ'),function()
if not t.payLoan(V,b1)then a.err=b('¯ ')..a.dollars(math.ceil(b1))end
end)e=e+120
end
end
if not dA then a.text(16,e+4,b('˛+MVﬁPdRN.'),448,18);e=e+32 end
if f then
local ak=t.creditLimit()e=a.wrap(ak>0 and b('–ë◊›YV@»E')..a.dollars(ak)..b('r 10,4%P›~.')
or b('–ë’ OYFSBZA^B◊@¡“ÊEœhs¡.'),e+4,444,24)+8
local F=8
local function dg(ab)local Q=10;while ab/Q>=100 do Q=Q*10 end;return K(ab/Q)*Q end
for T,H in ipairs(ak>4000 and{dg(ak/4),dg(ak/2),dg(ak)}or{100,400,1000})do
if H<=ak then
a.btn(F,e,149,60,a.money(H),function()local aV=math.ceil(H*(H>4000 and 0.01 or 0.025))a.confirm(b('ı«I+M ')..a.dollars(H)..'?',b('¿¡ ')..a.dollars(aV)..b('PR+SˆF10,4%›~VG¿”C¡*HHÕ◊ﬁL NÙNÒIJV◊.'),function()
local x,w=t.takeLoan(H,0.104,aV,'general',false);a.err=not x and w or nil
end,b('ı'))end)F=F+157
end
end
if F>8 then e=e+70 end
a.btn(8,e,464,60,b('–£œhs¡ $120„ 7,5%„ $8PR+Sˆ'),function()
local a0=false
for T,i in ipairs(an.contacts)do if(i.trust or 0)>=60 then a0=true end end
local x,w=t.takeLoan(120,0.075,8,'student',a0);a.err=not x and w or nil
end)else
a.text(16,e+8,b('–ë◊ √IÊE›eÛ'),448,18)end
else
local cj=t.countryLaw(h.C(a.hero))local e=76
a.btn(284,68,188,44,b('˛~ DOœ'),a.go('law_code'))a.bold(16,e,h.title(h.Countries()[h.C(a.hero)]or{})or'',260,20)e=a.wrap((cj.betRule==0 and b('˜AOUG')or cj.betRule==1 and b('˜AÊEEŸ˘UG')or b('˜AsˇUG'))
..(cj.debtArrest and b('–óBXA⁄‘r÷∆+SˆG')or b('–óBXA…ˆG'))..(cj.courtIndep>=7 and b('˜RspFÿQÙDEK⁄N.')or b('˜ spF∆ÿQB=ÈJ.')),e+38,444,24)+10
if t.legalCase then
local ft=t.legalCase
e=a.Code.card(ft,e)end
if f then
a.btn(8,e,464,60,b('–¢¡ '),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[59]=function(k,b,h,D)
return function(f,ae)local i=h.Cities()[f]if not i or i.ghost then return false,nil end
local I=k.branchDef(ae)if i.now>0 and i.items then
for u=1,D(3,#i.items)do
local a0=i.items[u]if I[9][a0]then return true,h.goods(a0)end
end
end
local N=i.cells[1]
if ae==1 and h.oreAt(N)then return true,b('–ú√= ≈Ë/NJ')end
if ae==2 and(h.B(N)==3 or h.farmAt(N))then return true,b('–ú√œCÀÂqK')end
if ae==3 and h.B(N)==1 then return true,b('–ú√= ÃZT')end
if ae==4 and(h.farmAt(N)or h.B(N)==2)then return true,b('–ú√œC—ÑL')end
return false,nil
end
end,
[60]=function(k,h)
return function(f,ae)local fy,fx=k.cityProducesBranch(f,ae)local dD,dE,cF=nil,nil,999
local dF=h.Cities()[f]if dF then
local dt,dv=h.xy(dF.cells[1])for c7,cp in ipairs(h.Cities())do
if c7~=f and not cp.ghost then
local x,fg=k.cityProducesBranch(c7,ae)if x then
local du,dw=h.xy(cp.cells[1])local j=math.abs(dt-du)+math.abs(dv-dw)
if j<cF then cF,dD,dE=j,c7,fg end
end
end
end
end
return{localOk=fy,localGood=fx,neighborCid=dD,neighborGood=dE,neighborDist=cF}end
end,
[61]=function(k,aA,b,aH,dy,a,h,l,s)
return function(d)local j=aA[d.fmt]or aA[1]if d.illegal then return d.unitCost,d.delivery,b('–¢UƒCTJ')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b('–ë ')end
local co=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][6]or 1.0
local ay=k.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if ay.localOk then
return l(1,s(j[7]*0.75*co*10)/10),0,b('–ú√]C¡ (-25%)')else
return l(1,s(j[7]*1.12*co*10)/10),d.delivery,b('¿ˇ (+12%)')end
else
if ay.neighborCid then
local cp=h.Cities()[ay.neighborCid]
local fl=a.Transit and#a.Transit.vehicles>0
local eW=fl and l(2,s(ay.neighborDist*0.6*dy[d.fmt]))or l(5,s(ay.neighborDist*1.3*dy[d.fmt]))return l(1,s(j[7]*0.72*co*10)/10),eW,b('Ïÿ ›G')..h.title(cp)
else
return l(1,s(j[7]*1.08*co*10)/10),d.delivery,b('˝ ')end
end
end
end,
[62]=function(m,k,aA,b,a,h,A,l,s)
return function(f,at,fq,eV,fc,cG)
local c=a.person;local g=h.Cities()[f];local j=aA[at]if not c or not g or g.ghost or not j then return false,b('¯+·]')end
local dY=fq or 0
local dp=j[4]+dY
if c.cash<dp then return false,b('¯ ')..a.dollars(dp)end
local eK=h.Countries()[g.country].rate or 5
local cY=j[13]and not fc
local ae=cG or k.chosenBranch or 1
return m.tx(function()c.cash=c.cash-dp
local B=k.nextId;k.nextId=k.nextId+1
local ay=k.scanSupplyChain(f,ae)
local eH=cG==nil and 0 or((not ay.localOk and ay.neighborCid)and 2 or 1)local bV=eV or((cY or at==9 or at<=2)and b(j[2],j[3])or(b(j[2],j[3])..' ¬∑ '..k.branchName(ae)))local d={id=B,cid=f,fmt=at,prof=ae,name=bV,cash=dY,stock=0,
unitCost=j[7],sellPrice=j[8],priceMode=2,supplyMode=eH,rent=j[9],delivery=j[10],upkeep=j[11],taxPct=cY and 0 or A(s(eK*0.25),3,12),workers=cG==nil and j[12]or l(1,j[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=k.start(at),conserved=false,cond=9,level=1,illegal=cY,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}k.firms[#k.firms+1]=d
k.selIdx=#k.firms
if a.log then a.log(b('˝'),b('˙: '..bV..'  . '..h.title(g)..'.'))end
return true,d
end)end
end,
[63]=function(m,k,Z,aA,es,b,a,h,l,s)
return function(f,u,bE,eB)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b('˙—äR+·U')end
for T,cR in ipairs(k.firms)do
if cR.cid==f and cR.acqK==u and cR.acqU==bE then return false,b('–£Cz=MPi')end
end
local T,T,T,dJ,eQ=Z.company(g,u,bE)local at=u==13 and 5 or 2
local j=aA[at]local cC=eB or s(j[4]*(eQ and 0.55 or 1.15)*l(2,dJ)/8)if c.cash<cC then return false,b('Ï‰U= ˘Uf')..a.dollars(cC)end
local dL=(u==13 and g.items and es[g.items[1]])or k.chosenBranch or 1
return m.tx(function()c.cash=c.cash-cC
local B=k.nextId;k.nextId=k.nextId+1
local bV=u==13 and(b('–ó ˚')..h.product(g,1)..'¬ª')or select(2,Z.shopProfile(g,bE))
local d={id=B,cid=f,fmt=at,prof=dL,name=bV,cash=k.start(at),stock=s(j[5]*j[6]*0.3),unitCost=j[7],sellPrice=j[8],priceMode=2,supplyMode=1,rent=0,delivery=j[10],upkeep=j[11],taxPct=5,workers=j[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=k.start(at),conserved=false,cond=l(3,dJ),level=1,illegal=false,acqK=u,acqU=bE,lastSales=0,lastProfit=0,lastEvent='',}k.firms[#k.firms+1]=d
k.selIdx=#k.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b('¿ÀÌS'),b('˛ ˚'..bV..'¸ (: '..k.branchName(dL)..').'))end
return true,d
end)end
end,
[64]=function(m,k,b,a,bc,D)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b('¿+z«CsÂ')end
if(d.level or 1)>=5 then return false,b('ıC˘BAŸ&ACYÂ (–£.5)!')end
local L=k.upgradeCost(d)
if c.cash<L then return false,b('¯‹ﬂSC')..a.dollars(L)end
local fM=k.nextWorkshopProduct(d)return m.tx(function()c.cash=c.cash-L
if bc(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=D(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b('˙ –¶ ‚Ññ'..d.level..': '..fM..'!')or b('–† ˇ (–£.'..d.level..')!')if a.log then a.log(b('–†'),d.name..' ‚Äî '..d.lastEvent)end
return true
end)end
end,
[65]=function(m,k,b,a,A,l)
return function(ch)local d=k.firms[ch];local c=a.person
if not d or not c then return false end
local bm=k.liquidationValue(d)return m.tx(function()c.cash=c.cash+bm
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b('¿HËBS'),b('–ó   ˚'..d.name..'¸ ( +$'..bm..').'))end
table.remove(k.firms,ch)k.selIdx=A(k.selIdx,1,l(1,#k.firms))
return true,bm
end)end
end,
[66]=function(k,aH,a,eJ,bc,s)
return function(d,ai)if a.jailed and a.jailed()then return false end
if k.pendingEvent or d.illegal or k.retail(d)or d.conserved then return false end
local fE=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][9]or 1.0
local bL=s(14*fE*(bc(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bL then return false end
local af=a.rollHero(3)k.pendingEvent=eJ(d,af)k.pendingEvent.kind=af
if ai then ai.stopReason=k.pendingEvent.title end
return true
end
end,
[67]=function(m,k,b,a,l)
return function(d,af)local n=k.size(d)local c=a.person
if af==1 then
return{firmId=d.id,title=b('–ß¿P ˘„ –¢OB D◊T!'),desc=b('¯  ˚'..d.name..'¸ ˆ     ! –¶ ,    :'),opts={{b('˙ ,     (-$'.. 85*n..')'),function()
m.tx(function()k.payFrom(d,85*n)d.lastEvent=b('˙‡UEUCOŒEAsˇMBD◊V')a.log(b('–ß¿Îs~'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},{b('˜     (-$'.. 15*n..',  !)'),function()
m.tx(function()k.payFrom(d,15*n);d.cond=l(1,d.cond-1)d.lastEvent=b('–¶Pˇ¡ YÓ^rIOU^!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(d.cid,b('¯≈UCOœ“≈Ë'),180*n,14,4)
end
a.log(b('˜'),d.name..b('fJyB o˘ˆrCO“T!'))k.pendingEvent=nil
end)end},}}elseif af==2 then
return{firmId=d.id,title=b('–ß¿„ ıO&C ˘!'),
desc=b('¯   ˚'..d.name..'¸  ! ˙   :'),opts={{b('ı    ˇ (-$'.. 70*n..',  )'),function()
m.tx(function()k.payFrom(d,70*n)d.lastEvent=b('¿  , ˘ ¡ (-$'.. 70*n..')')a.log(b('¿'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},{b('–¢÷i ($0„WjMW¡qKDOËˆ D◊)'),function()
m.tx(function()d.stock=0;d.cond=l(1,d.cond-3)d.lastEvent=b('˜jSW‡WFD◊AyjSA(-3W·.)!')a.log(b('¿'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},}}else
return{firmId=d.id,title=b('˛u—ÑŸ„ –£HBDAO'),desc=b('˜ ˚'..d.name..'¸ ˆ   $'.. 40*n..'  ¡ ,   :'),
opts={{b('ı ˆ  (-$'.. 40*n..',  +20%)'),function()m.tx(function()k.payFrom(d,40*n);d.boost=1
d.lastEvent=b('¿tP‡UB‚ÄîÕzBLƒKZB◊!')
k.pendingEvent=nil
end)end},{b('–ñ¡DEYÓ»(‰Dh˘B∆+Sˆ!)'),function()m.tx(function()d.idle=1
d.lastEvent=b('–¶*HDMR+Sˆ -BsDV!')
a.log(b('˜'),d.name..': '..d.lastEvent)k.pendingEvent=nil
end)end},}}end
end
end,
[68]=function(k,aA,b,aH,a,h,bc,K,l,fD,D,s)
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
d.lastEvent=b('¯^P√ASfO~ -$')..aK
if ai then ai.bizProfit=(ai.bizProfit or 0)-aK end
if d.cash<-k.debtLimit(d)then k.bankrupt(d,ai)end
return d.lastProfit
end
local j=aA[d.fmt]or aA[1]
local aC=k.optimalStaff(d)local em=j[6]local v=aq==nil and bc(d)and a.Plant.stats(d)or nil
local c3=v and v.cap or aC*em
local d7=(not d.hasManager and h.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local cc=D(aC,(d.workers or 0)-(aq==nil and a.Works and a.Works.away(d)or 0)+d7)if aq~=nil and cc==0 then cc=aC end
local bT=v and K(c3*cc/aC)or cc*em
local cn=1.0
if v then
local fI=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fI then cn=0.62 end
elseif aq==nil and(d.level or 1)>=2 and not d.illegal then
local fC=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][8]or 1
if(d.level or 1)>fC then
cn=0.62
end
end
local aR,bu=d.unitCost,d.delivery
if aq==nil then
aR,bu=k.effectiveSupplyCosts(d)if v then bu=K(bu*v.del)end
if a.Town and a.Town.store(d)then bu=K(bu/2)end
if d.illegal then
local f1=k.raidRiskPct(d)if a.rollHero(100)<=f1 then
local ei=l(0,d.cash)d.cash=0;d.stock=0;d.cond=l(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-ei
d.lastEvent=b('˙–ë–õ–êı–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..ei..'!')
a.log(b('˙'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b('¯SŒJœ*HS'),90+(d.level or 1)*30,21,3)end
if ai then ai.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bT and d.cash>=aR*5 then
local c8=D(bT-d.stock,K((d.cash*0.72)/aR))if c8>0 then
d.cash=d.cash-s(c8*aR)d.unitCost=aR
d.stock=d.stock+c8
end
end
if d7==1 and a.person and d.stock<bT*0.5 then
local ad=D(bT,K(l(0,d.cash+25)*0.8/l(1,aR)))
if ad>0 then d.cash=d.cash-s(ad*aR);d.unitCost=aR;d.stock=d.stock+ad end
end
fD(d,ai)end
local e6=K(c3*(d.cond/10.0))local f_=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local cm=K(D(d.stock,D(e6,bT))*f_*cn)local aY=1.0
if aq==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;cm=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;aY=1.2 end
if a.Events and a.Events.bizMult then aY=aY*a.Events.bizMult(d)end
if v then cm=K(D(cm*v.work,d.stock))end
if d.illegal or k.retail(d)then aY=aY*a.Ward.trade(d)end
if d.deal then aY=aY*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=l(1,d.cond-1)end
end
local fu=aq~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local ct=d.priceMode or 2
local di=aq~=nil and d.sellPrice or((ct==1 and l(aR+0.5,j[8]*0.9)or ct==3 and j[8]*1.2 or j[8])+fu)local fY=ct==1 and 1.28 or ct==3 and 0.74 or 1.0
local fF=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][7]or 1.0
local cl=1.0
if aq==nil then
local fz=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local gi=fz>14 and 0.82 or 1.0
local d2=a.rollHero(100)cl=(d2<=20 and 0.50 or d2>=82 and 1.25 or 1.0)*gi
end
if aq==nil and a.Rival and not d.illegal then local q,I=a.Rival.mult(d);cl,di=cl*q,di*I end
local eG=aq or K((v and v.dem or c3)*cl*fY*fF*aY)
local a7=D(cm,l(0,eG))local dH=s(a7*d.unitCost)d.stock=d.stock-a7
local bZ=s(a7*di)local aN=k.workerWeeklyWage(d)local c1=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 30)or 0)local gh=d.illegal and 0 or s(bZ*(d.taxPct or 5)/100.0)
local eX=a7>0 and(aq~=nil and d.delivery or bu)or 0
local bN=c1+d.rent+eX+d.upkeep+gh+(v and v.keep or 0)d.lastTax=nil
if aq==nil and not d.illegal then
local a0,n=bZ-dH-bN,k.size(d)local ab=s(l(0,a0-250*n)*0.25+l(0,a0-1000*n)*0.2)
if ab>0 then bN=bN+ab;d.lastTax=ab end
end
d.cash=d.cash+bZ-bN
d.lastSales=bZ
d.lastProfit=bZ-dH-bN
if aq==nil then
if a7==0 and(d.workers or 0)>0 then
d.lastEvent=b('¿:    ,  –ó¿  (-$'..c1..') !')
elseif(d.workers or 0)>aC then
d.lastEvent=b('–õ : '..((d.workers or 0)-aC)..' . ( –§˙–¢)!')elseif(d.level or 1)>=2 and cn<1.0 then
d.lastEvent=b('–¶ '..d.level..',   ˆˇ ( ˛¿˝)!')
else
d.lastEvent=b('¿ '..a7..' . ¬∑ –§˙–¢ -$'..c1)end
end
local cP=0
if aq==nil and d.autoDiv and d.cash>(d.reserve or k.start(d.fmt))and a.person then
cP=d.cash-(d.reserve or k.start(d.fmt))
d.cash=d.reserve or k.start(d.fmt)a.person.cash=a.person.cash+cP
end
if ai then
ai.bizProfit=(ai.bizProfit or 0)+d.lastProfit
ai.bizDivs=(ai.bizDivs or 0)+cP
end
if aq==nil and d.cash<-k.debtLimit(d)then
k.bankrupt(d,ai)end
return d.lastProfit
end
end,
[69]=function(m,er,k,aA,b,eu,ev,a,h,bc,A,K,l,D,s,b3)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b('˜¡ '),b('˛¡ ')..a.dollars(c.cash))a.tabs({b('–ú¡'),b('˙'),b('¿')})if a.filter==1 then
if#k.firms==0 then
a.wrap(b('˜ÿŒESBKÌNG¯»Á‹ ‡ÌB$350fuﬂjM ~]ESVÌA…N OGı‡Ì˚˙Â¸.'),216,444,26)else
k.selIdx=A(k.selIdx,1,#k.firms)local d=k.firms[k.selIdx]local dq=k.effectiveSupplyCosts(d)local aC=k.optimalStaff(d)
local aN=k.workerWeeklyWage(d)local fT=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 0)or 0)local ff=h.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#k.firms>1 and 330 or 444,20)if#k.firms>1 then
a.btn(358,210,106,40,k.selIdx..' / '..#k.firms..' ‚Ä∫',function()k.selIdx=(k.selIdx%#k.firms)+1 end)
end
a.text(16,240,h.title(ff)..' ¬∑ '..k.activeProductsLine(d),336,17)a.text(16,264,b('˛ ')..a.dollars(d.cash)..b(' ¬∑  ')..d.stock..b('„ B+Sˆ ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b('–† ')..(d.workers or 0)..b('  ')..aC..(a.Works.away(d)>0 and b(' (∆DHC')..a.Works.away(d)..')'or'')..b('„ JV◊C')..a.dollars(fT)..b('„ D◊A')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b('˝SEsÂwA…OYN.')or d.lastEvent~=''and d.lastEvent or b('–ò⁄AK«[Pr+S&.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b('˙ÂIVB¬∑ ')..a.dollars(k.reopen(d)),b3(function()return k.setConserved(d,false)end))
a.btn(8,436,464,60,b('–† ¬∑ ')..a.dollars(k.repairCost(d)),b3(function()return k.repair(d)end))a.btn(8,504,464,60,b('˛dBA‰Ë'),a.go('biz_cash'))elseif d.cond>0 then
local ap=aC>=100 and 20 or aC>=20 and 5 or 1
a.btn(8,364,228,50,ap>1 and b('–£: ')..ap or b('–£X÷OŒ'),function()if(d.workers or 0)>0 then m.tx(function()d.workers=l(0,d.workers-ap)end)end
end)a.btn(244,364,228,50,(ap>1 and b('¯: ')..ap or b('¯'))..' ¬∑ '..a.dollars(aN*ap)..b('/'),function()
if(d.workers or 0)>=aC then a.err=b('–ú√ÕÊCNfŸ&hOhKJÕ@UA.');return end
m.tx(function()d.workers=D(aC,(d.workers or 0)+ap)end)end)local d_=k.weekNeed(d)-(d.stock or 0)
local ad=d_>0 and l(5,D(d_,K(l(0,d.cash-1)/dq)))or 0
a.btn(8,419,228,50,ad>0 and b('˜¡: ')..ad..' ¬∑ '..a.dollars(s(ad*dq))or b('˜ QMÎ+Sˆ'),b3(function()if ad<=0 then return true end;return k.buyBatch(d,ad)end))
a.btn(244,419,228,50,d.illegal and b('–†p y‡ƒ ')..k.raidRiskPct(d)..'% ‚Ä∫'or(d.supplyMode==1 and b('˜¡f√]')or d.supplyMode==2 and b('˜¡:*zÿ]')or b('˜¡: '))..(d.illegal and''or' $'..dq),function()
if d.illegal then a.Ward.risk(d)else m.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and ev or eu)[d.priceMode or 2],function()m.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b('¯◊«IOˆˇŒ'),a.go('biz_mgr'))a.btn(8,529,228,50,b('–† ¬∑ ')..a.dollars(k.repairCost(d)),b3(function()return k.repair(d)end))a.btn(244,529,228,50,b('˛dBA‰Ë'),a.go('biz_cash'))
if bc(d)then
a.btn(8,584,464,50,k.retail(d)and b('–óË&fYSqZ')or b('–óË&f˘BAyjV&'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gm=k.upgradeCost(d)local en=((d.level or 1)<3 and not d.illegal and(b('¯ ˘: ')..k.nextWorkshopProduct(d))or b('–†d÷ˇ]D'))..' ¬∑ '..a.dollars(gm)a.btn(8,584,464,50,en,function()a.confirm(b('–†d÷S?'),en..b('G¿=y«[ OCA¡G˜EeE˘BÔUﬁOˆˇ.'),b3(function()return k.upgradeFirm(d)end),b('–†'))
end)end
a.btn(8,639,464,50,d.illegal and b('–ò⁄R+SAMˆPr+S&')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b('¿H»·QA¬∑ ')..a.dollars(k.liquidationValue(d)),function()k.closeAndSellFirm(k.selIdx)end)
end
end
elseif not f then
a.wrap(b('˙ÂISEÁ‹ÊE ^rSU.'),216,444,26)elseif a.filter==2 then
local ae=k.chosenBranch or 1
local gs=k.branchDef(ae)local ay=k.scanSupplyChain(f,ae)
a.btn(8,206,464,56,b('˙: ')..k.branchName(ae)..'  ‚Ä∫',function()k.chosenBranch=(ae%#er)+1 end)local e=a.wrap(b('˜¡: ')..k.rawName(ae)..'. '..(ay.localOk and(b('–ïDI›eC(')..ay.localGood..b(')F∆NÒIÛ'))
or ay.neighborCid and(b('ı÷›G')..h.title(h.Cities()[ay.neighborCid])..'.')or b('–¢ÊEzÿ]FeÛ')),270,444,23,3)+6
for u,O in ipairs({1,2,3,4,9})do
local j=aA[O]local cy=k.start(O)local L=j[4]+cy
local aT=(g.d and g.d.pop or 0)<j[5]*18
a.btn(8,e+(u-1)*60,464,54,b(j[2],j[3])..' ¬∑ '..a.money(L)..(aT and b('„›eÈJ')or'')..(a.Power.needs(O)and(a.Power.granted(f,O,ae)and b(' ¬∑ ')or b('„W OUt'))or j[12]>0 and(b(' ¬∑  ')..j[12])or b('„Õ’ O')),function()
if aT then a.err=b('–óÃI…=L¡[ DÊEOqKÀQSG¯U›er≈Û');return end
if a.Power.needs(O)then a.Power.pick={f=O};a.screen='permit';return end
if c.cash<L then k.credit(L,b(j[2],j[3]),function()return k.openNew(f,O,cy,nil,false,ae)end);return end
a.confirm(b('˙: ')..b(j[2],j[3])..'?',k.branchName(ae)..', '..h.title(g)..'. '..b('–¶ ')..a.dollars(L)..b(',   ')..a.dollars(cy)..b(' ‘P T:Î¡qLˆrÀ.'),function()
local x,w=k.openNew(f,O,cy,nil,false,ae)if x then a.filter=1 else a.err=w end
end,b('˙'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b('€À÷s~›eËf')..h.product(g,1),function()
local ea=a.Town.plan(f);for O=1,ea.n do local _=ea[O];if _.t=='obj'and _.k==13 and _.u==1 then a.Owner.go(f,O);return end end
a.err=b('Ï~ﬁC‰◊.')end)end
else
local e=a.wrap(b('¯J⁄VRNFzIDOG¯ETˆR+SˆPÁ∆y‡ fTB‰¡FBdÕ‘WMG–†p spM Y OuBAY“⁄F^P*QMÛ'),214,444,25)+10
for ch,at in ipairs({6,7,8})do
local j=aA[at]a.btn(8,e+(ch-1)*70,464,62,b(j[2],j[3])..' ¬∑ '..a.dollars(j[4]+k.start(at)),function()
if at==6 and a.Under and a.Under.bookie then a.err=b('˛ujBPdﬁC√.');return end
a.Ward.choose(at)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end,
[70]=function(m,b,a)
return function(L,fJ,cH)local c=a.person
local ag,d0,aV=a.EduLaw.finance(L)
if L<3000 or not ag or c.cash<ag then
a.err=b('¯  ')..a.dollars(L-c.cash)..'.'..(L>=3000 and(ag and b(' ıﬂ+MR‹ÿ ')..a.dollars(ag)..b('.')or' '..d0)or'');return
end
a.confirm(b('˛÷ﬂ+M?'),fJ..'. '..b('˜ ')..a.money(ag)..b('F◊@D ')..a.money(d0)..b('r 8%P›~FQ¡ ')..a.dollars(aV)..b('PR+SˆG¿”CN¡*HHÕ◊*HËD@S.'),function()
m.tx(function()local x,w=a.EduLaw.buyOnCredit(L,cH)if x then a.filter=1;a.navFilter=true;a.screen='business'else a.err=w;return false end
return true
end)end,b('ı'))end
end,
[71]=function(k,b,a)
return function()local d=k.firms[k.selIdx]
if not d then a.screen='business';return end
a.header(b('–£ˆˇ'),d.name)local e=a.wrap(b('˜i sÀNW¡rÙpEOq+¡@SFKÌdRNP›eÛ'),74,444,24)+8
local fX={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local fW={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for O,i in ipairs(k.listManagerCandidates(d.cid,d))do
local ew=d.hasManager and d.mgrTier==i.tier
a.card(8,e,464,112)a.bold(16,e+8,i.name,320,20)a.text(16,e+36,i.role..' ¬∑ $'..i.salary..b('/'),320,17)a.wrap((a.ru and fX or fW)[O],e+62,444,20,2)
if ew then a.text(340,e+16,b(''),120,18,true)else a.btn(340,e+8,124,46,b('¯'),function()k.hireManager(d,i);a.screen='business'end)end
e=e+120
end
if d.hasManager then
a.btn(8,e+4,464,58,b('–£X÷OˆˇŒ'),function()k.hireManager(d,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end}