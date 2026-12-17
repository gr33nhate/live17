return{[1]=function(a,dE,b9,B,eu)
return function(bj,b9,eh)local P,j,ax,N,ac=a.screen,a.center,a.sel,a.hero,a.hitCount
local K=bj[b9]a.screen,a.center,a.sel,a.hero='map',K,K,K
a.follow={path=eh and{}or bj,at=b9,key=(eh and'p'or'r')..b9..'.'..bj[#bj]}
local A,ai=pcall(function()dE.prepare();if not a.dry then dE.showmap(false)end end)a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=P,j,ax,N,nil,ac
if not A then error(ai,0)end
if a.dry then error('ready',0)end
local bd,an=eu(K)local fX=B(bd*80+an%2*40,200,a.cols*80-240)
an=B(an,3,a.rows-4)return function(u)local q,I=eu(u);return 240+q*80+I%2*40-fX,319+(I-an)*69 end
end
end,
[2]=function(bH,bc,J,fu,bi,k,D,gw)
return function(Q,S,y,z,aE,a8,aa)aa=aa or{}local fI,fJ=bH(Q,z,aE);local db,dc=bH(y,z,aE);local el,em=bH(y,S,aE)local N=a8-aE
local d=aa.fl or 1
local cW=N/d
local gu=k(2,D(aa.wh or 5,J(cW*0.5)))if(aa.nl or 0)>0 then for u=0,d-1 do gw(fI,fJ,db,dc,u*cW+cW*0.32,gu,aa.nl,aa.w or 2)end end
if(aa.dark or 3)>0 then fu(db,dc,el,em,el,em-N,db,dc-N,aa.dark or 3)end
bi({Q,z,aE,y,z,aE,y,S,aE,y,S,a8,y,z,a8,y,z,aE,y,z,a8,Q,z,a8,Q,z,aE})bc({Q,z,aE,y,z,aE,y,S,aE,y,S,a8,y,z,a8,Q,z,a8})end
end,
[3]=function(bc,bi,k,a5)
return function(Q,S,y,z,m,E,eG,aq)
local ai=0.035
Q,S,y,z=Q-ai,S-ai,y+ai,z+ai
aq=aq or 3
if eG=='v'then
local x=(Q+y)/2
a5({y,z,m},{y,S,m},{x,S,m+E},{x,z,m+E},k(2,aq-1))bi({Q,z,m,y,z,m,x,z,m+E,Q,z,m,x,z,m+E,x,S,m+E,y,S,m,y,z,m})bc({Q,z,m,y,z,m,y,S,m,x,S,m+E,x,z,m+E})
else
local x=(S+z)/2
a5({Q,z,m},{y,z,m},{y,x,m+E},{Q,x,m+E},aq+2)a5({y,z,m},{y,S,m},{y,x,m+E},{y,x,m+E},2)bi({y,S,m,y,z,m,y,x,m+E,y,S,m,y,z,m,Q,z,m,Q,x,m+E,y,x,m+E})bc({Q,z,m,y,z,m,y,S,m,y,x,m+E,Q,x,m+E})
end
end
end,
[4]=function(bc,bi,a5)
return function(Q,S,y,z,m,E,aq)local ai=0.035
Q,S,y,z=Q-ai,S-ai,y+ai,z+ai
local br,bs=y-Q,z-S
local q,I,j,i
if br>=bs then q,I,j,i=Q+bs/2,S+bs/2,y-bs/2,S+bs/2 else q,I,j,i=Q+br/2,z-br/2,Q+br/2,S+br/2 end
aq=aq or 3
local bw,bx={q,I,m+E},{j,i,m+E}if br>=bs then
a5({Q,z,m},{y,z,m},bx,bw,aq+2);a5({y,z,m},{y,S,m},bx,bx,2)bi({Q,z,m,y,z,m,y,S,m,j,i,m+E,y,z,m,j,i,m+E,q,I,m+E,Q,z,m})bc({Q,z,m,y,z,m,y,S,m,j,i,m+E,q,I,m+E})else
a5({Q,z,m},{y,z,m},bw,bw,aq+2);a5({y,z,m},{y,S,m},bx,bw,2)
bi({Q,z,m,y,z,m,y,S,m,j,i,m+E,q,I,m+E,y,z,m,q,I,m+E,Q,z,m})bc({Q,z,m,y,z,m,y,S,m,j,i,m+E,q,I,m+E})end
end
end,
[5]=function(ey,bH,J,da,k,bj)
return function(bE,r,P,fh)local F,e=bH(bE,r,0)if fh then
local c,dx={},P*0.36
for ad=0,3 do
local X=e-P+P*0.27*ad
local q=dx*(0.25+ad*0.25)c[#c+1]=F+q*0.45;c[#c+1]=X;c[#c+1]=F-q;c[#c+1]=X+P*0.2;c[#c+1]=F+q;c[#c+1]=X+P*0.2
c[#c+1]=F+1;c[#c+1]=X+P*0.05;c[#c+1]=F+q*0.8;c[#c+1]=X+P*0.13
end
c[#c+1]=F;c[#c+1]=e-2;c[#c+1]=F;c[#c+1]=e
bj(c);da({F,e-P,F-dx,e-2,F+dx,e-2})
else
local E=P*0.36
local an=e-P*0.62
local c,x={F,e,F,an+E},{}for ad=0,9 do
local q=math.pi/2+ad*math.pi*2/9
local M=E*(0.92+(ad*7+J(F))%3*0.1)c[#c+1]=F+M*math.cos(q);c[#c+1]=an+M*math.sin(q);x[#x+1]=c[#c-1];x[#x+1]=c[#c]end
local ad=1
while ad<E*1.5 do
local X=an+E*0.75-ad
local dW=k(0,E*E-(X-an)*(X-an))^0.5
local q,I=F+dW*0.1,F+dW*0.9
if J(ad/2)%2==1 then q,I=I,q end
c[#c+1]=q;c[#c+1]=X;c[#c+1]=I;c[#c+1]=X
ad=ad+2+ey.lod
end
bj(c);da(x);da({F-1,e,F+1,e,F+1,an,F-1,an})end
end
end,
[6]=function(_,b,a,h)
return function(g,u)local b7=h.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b('¿H ›XS=')end
if _.nuclear(g)then return b('–ê^= —çHD◊˘')end
for T,K in ipairs(g.cells)do
for i=1,6 do local M=h.near(K,i);if M and h.stream(K,M)then return b('–ìH—çHD◊˘')end end
end
return(a.year<1950 or b7[g.country].fuel)and b('–£ –¢–≠–¶')or b('–ì –¢–≠–¶')end
if u==16 then return b('ı~siq=”')end
if u==17 then return b('˙DŒCiU')end
if u==18 then return(a.year>=1900 and b7[g.country].high>135 and g.class>2)and b('–ú')or b('¿Yu X~V')end
return _.placeName(u)end
end,
[7]=function(b,t)
return function(g)if not g then return{}end
if g.ghost then
local V=b('–£Ÿ˘*DFDAsYU.')return{{b('–ß'),V},{b('–óeCAKˇ'),b('¿z&»ÁŒR^.')},
{b('˛—Ñ'),b('˛^JŒC ·◊VU.')},{b('–ë’d]D'),b('¿Q≈RNF^BsHU.')},}end
local i=g.d
local eV=i.clean>=8 and b('–£PÈJBAEÿOﬁÊUF~B¡ pO].')
or i.clean>=5 and b('¯B‡ŒﬁŸ˘ÙDFﬂPLÕ ˆ*LAP~.')or b('–£@^V›M[ËiF∆T√E~ Jˆ[.')
local gi=(g.risk or 50)>=58 and b('ı L+Ë]CTˆG')or b('¯B*HÊC~ÂG')local e4=not g.services[3]and b('˜ÿhÁ&˘PrSUAN.')
or g.services[3].open==0 and b('–ú√=ÕÁ&˘BsÂ.')or i.care>=7 and b('–ú√ŒCJ«POFz¡ XÂ.')or b('ıO*z&NFﬂL+IN[@EŸ˘.')
local dG=t((i.clean+i.care+i.safe)/3)local eX=dG>=7 and b('ı ˘S^ ÷y]G')or dG>=5 and b('–ëWHŒFﬂLG')or b('–ñ÷ÃI‰DF ODHUG')
local f6=(g.power or 0)>=65 and b('˜N@ˆÕ’*L.')or b('ıLjAˆ[ XˆU.')local d_=g.services[4]and g.services[4].open>0
local cA
if i.safe>=8 then
cA=d_ and b('¯BˇAM*Q≈FLjAK].')
or b('ıLjA∆Ÿ˘“EAK].')elseif i.crimes>0 then
cA=(d_ and b('¿Q≈ADˆ[ +; ')or b('¿Y˘AÃIN; '))..b('∆ÂCVNˆ*pQz»BT=.')
else
cA=b('˙D◊VÌL◊=FEORC].')end
return{{b('–ß'),eV},{b('–óeCAKˇ'),gi..e4},{b('˛—Ñ'),eX..f6},
{b('–ë’d]D'),cA},}end
end,
[8]=function(b,a,h,B,D,t)
return function(g)if not g or g.ghost or not g.d then return{}end
local _,i,ds=a.Civic,g.d,g.services or{}local function a4(u)return ds[u]~=nil and ds[u].open>0 end
local function b6(ac,q,I,j,ai)return ac>=8 and q or ac>=6 and I or ac>=4 and j or ai end
local ao=_.econState(g)local bZ=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aN=t((_.meanWeeklyWage(g)or 25)*(ao.mult or 1))local O={}local function aW(...)local E={...}if a.Story and a.Story.whyTown then E[5]=E[5]..a.Story.whyTown(g.id or h.S(g.cells[1]),E[1])end
O[#O+1]=E
end
aW('clean',b('–ß'),B(i.clean,1,10),b6(i.clean,b('Ÿ˘ﬁÊUF~BD'),b(' ˘S^ÙD'),b('iqLAP~'),b(']F~ C«M')),
b('ı ')..t(g.water or 0)..b('%FDÈA')..t(g.sewer or 0)..b('%FƒÿËiB')..t(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(' ˝ .')or''),i.clean<=3 and b('€ÕYNCjNﬂˇÛ')or b('¯BeC…ÍM.'),
{{b('–ñ¡'),'housing'},{b('–†'),'politics'}})local cM=a4(3)and B(i.care,1,10)or D(3,B(i.care,1,10))aW('care',b('–ú˘'),cM,not ds[3]and b('ÿhÁ&˘RN')or not a4(3)and b('Á&˘BsÂ')
or b6(cM,b('OAeFL+RN'),b('z&ˆ T@U'),b('L+I ON'),b('√rA… N')),a4(3)and(b('ıOP‹ef')..(i.doctors or 0)..'.')or b('–õM[ ’«›W”+.'),
cM<=3 and b('–ëY’IÃId=:@LMCTDEWÛ')or b('¿z¡ X $6FOPR+Sˆ √IÃQ= L+.'),{{b('–ë˘'),'clinic'},{b('˛÷TDÿ'),'shop'}})
aW('safe',b('–ë’d]D'),B(i.safe,1,10),b6(i.safe,b('LjAK]'),b('+CO'),b('∆ÂCLœMCTŒ'),b('KCt∆C^')),
(a4(4)and b('¿Y˘ OXNG')or b('¿Y˘ANG'))..b('¿Hp√hB~f')..a.num(i.crimes or 0)..'.',i.safe>=7 and b('Ïu ÃIDHfB‰DKrA=ÒÌKˆ.')or b('˜ÿ¡@SECDOÍN X y‡FﬂKˇA»XÀÍ.'),
{{b('Ïuq'),'law',1},{b('–†'),'politics'}})local bh=ao.id=='boom'and 9 or ao.id=='stable'and 7 or ao.id=='stagnant'and 4 or 2
if aN>=40 then bh=bh+1 elseif aN<22 then bh=bh-1 end
bh=B(bh,1,10)aW('work',b('–†'),bh,a.lower(ao.tag)..b('FÈYE$')..aN..b('PR+Sˆ'),
ao.desc,(g.now or 0)>0 and(b('–ì‡]CSEeÍf')..h.product(g,1)..'.')or b('Ï~VRNf‡F—ÑLqDLÛ'),{{b('ı'),'jobs',1},{b('˜¡ '),'business',2}})
local cB=aN>0 and(bZ+14)/aN or 1
local ap=B(t(11-cB*12),1,10)aW('price',b('–¶'),ap,b6(ap,b('÷¡ÿ'),b(''),b('eERVT'),b('…ET◊'))..b('F^QB$')..bZ,
b('˛^QBA‰D +B—ä+ˆ ')..B(t(cB*100),5,200)..b('% y]EJV◊.'),b('˛Ì yˇMADMÎNIUC^Q.'),
{{b('–ñ¡'),'housing'},{b('–ú'),'shop'}})local cU=a4(2)and 10 or(g.class or 1)>=2 and 6 or a4(1)and 4 or 1
aW('edu',b('–£¡'),cU,a4(2)and b('√I&ÒMN')or cU==6 and b('YBAZˇ')or cU==4 and b('ÁEY')or b('M[Rœ'),
b('˝^ XÂ NË√B JV◊tPrO-BOBƒÛ'),a4(2)and b('–úÊﬂK÷ƒCyOV&Û')or b('–óB&ÒMN^*z¡[ Q.'),
{{b('–£¡'),'edu_law',1},{b('–ì'),'press'}})local d7=not g.roadNet or g.roadNet==h.mainNet
local ep=B(1+(d7 and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((i.road or 5)>=7 and 1 or 0),1,10)aW('way',b('–¢'),ep,(g.air and b('K’FyFjY¡'))or(g.station and b('√IÿJ'))or(d7 and b('ÁEeBAy'))or b('erAN'),
b('˛√Ee ')..(i.road or 5)..'/10.',ep<=4 and b('–£»XˆBÊ:P≈Qr‘AAÿrÿT.')or b('˙ˆBœEyO[@E”+.'),
{{b('˛'),'transit',1},{b('–ê'),'transit',3}})local dN=B(t((i.clean+i.care+i.safe)/3*0.7+(g.power or 50)/100*3),1,10)aW('comf',b('–£ˆ'),dN,b6(dN,b('÷z«]'),b(' '),b(' '),b('‘“≈]')),
(g.power or 0)>=65 and b('˜N@ˆÕ’*L.')or b('ıLjAXˆˆWN.'),b('˜‡ N[ ÙDXF+˘oF’d]DAAN.'),
{{b('¿'),'go_walk'},{b('–õˆ'),'place',3}})return O
end
end,
[9]=function(ev,n,al,b,aV,a,B,k,t)
return function(bm)
local ak=aV.pendingReq;local c=a.person
if not ak or not c then a.screen='place';return end
local j=al.contacts[ak.idx]local cQ=j and j.trust or 40
local a6=ak.tpl or 1
local H=ak.amt or 24
local cZ=k(4,t(H*0.4))if not bm then a.header(b('¿ '),ak.name..' ¬∑ '..aV.friendTier(cQ)..' '..cQ..'/100')end
local aQ,a7,a1,aZ,aY,a3,a2
if a6==1 then
aQ=b('˚ı   ‚Äî       ($'..H..'). –ß   ˆ ,    ¡. ı?¸')
aZ=c.cash>=H
aY=c.cash>=cZ
a7=b('ı -$'..H..' (+14 ,  )')a1=b('¿  -$'..cZ..' (+4 )')a3=function()
c.cash=c.cash-H
local ga=(cQ>=72)or(a.rollHero(100)<=75)aV.owedReturns[#aV.owedReturns+1]={name=ak.name,amt=ga and H or t(H*0.5),fullAmt=H,dueDay=(a.elapsed or 0)+14}if j then j.trust=B(j.trust+14,0,100)end
a.log(b('˝'),b('˙ '..ak.name..' $'..H..'  .'))
end
a2=function()c.cash=c.cash-cZ
if j then j.trust=B(j.trust+4,0,100)end
end
elseif a6==2 then
aQ=b('˚–•      ,   $'..H..'    ! ¿    ?¸')
aZ=c.cash>=H
aY=c.cash>=10
a7=b('ı  -$'..H..' (+10 ., +15 )')a1=b('¿^ISWh-$10 (-2@≈)')a3=function()
c.cash=c.cash-H;c.stress=B((c.stress or 0)+10,0,100)local eI=(a.rollHero(100)<=80)and H or t(H*0.6)aV.owedReturns[#aV.owedReturns+1]={name=ak.name,amt=eI,fullAmt=H,dueDay=(a.elapsed or 0)+14}if j then j.trust=B(j.trust+15,0,100)end
a.log(b('˝'),b('¿  ($'..H..')  ¡  '..ak.name..'.'))end
a2=function()c.cash=c.cash-10;if j then j.trust=k(0,j.trust-2)end
end
elseif a6==3 then
aQ=b('˚–õ      ! ¯    ¡    ($'..H..'). ˜  ,   ...¸')aZ=c.cash>=H and c.energy>=30 and c.health>25
aY=c.cash>=(H+8)a7=b('–†  (-$'..H..', -34 , +18 .)')
a1=b('¯   (-$'..(H+8)..',  )')a3=function()c.cash=c.cash-H;c.energy=k(0,c.energy-34)c.stress=B((c.stress or 0)+18,0,100);c.health=k(1,c.health-4)if j then j.trust=B(j.trust+14,0,100)end
a.log(b('˝'),b('¿      '..ak.name..' (-$'..H..', +18 .).'))end
a2=function()c.cash=c.cash-(H+8);if j then j.trust=B(j.trust+8,0,100)end
end
elseif a6==4 then
aQ=b('˚¿   ˆ  ‚Äî  /  $'..H..'      ˘. ı?¸')aZ=c.cash>=H and c.energy>=26
aY=c.energy>=18
a7=b('˙   (-$'..H..', -28 , +14 .)')
a1=b('¿ 1  (-16 , +6 ., -3 )')a3=function()c.cash=c.cash-H;c.energy=k(0,c.energy-28);c.stress=B((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if j then j.trust=B(j.trust+12,0,100)end
a.log(b('˝'),b('¿  ¡   '..ak.name..'.'))end
a2=function()c.energy=k(0,c.energy-16);c.stress=B((c.stress or 0)+6,0,100)
if j then j.trust=k(0,j.trust-3)end
end
elseif a6==5 then
aQ=b('˚¯  ,       ! ¿ ˆ   ¡  / (-$'..H..')?¬ª')
aZ=(c.cash>=H or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
aY=true
a7=b('¿  (-$'..H..', +15 ., +15 )')a1=b('¿    (+8 ., -4 )')
a3=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=k(0,c.cash-H)end
c.energy=k(0,c.energy-24);c.stress=B((c.stress or 0)+15,0,100)if j then j.trust=B(j.trust+15,0,100)end
a.log(b('˝'),b('˙ ˆ   '..ak.name..' (  ).'))end
a2=function()c.stress=B((c.stress or 0)+8,0,100);if j then j.trust=k(0,j.trust-4)end
end
else
local c4=a.Politics and a.Politics.mayorCid==ak.cid
aQ=c4
and b('˚–¢“LI‡BeÍ! –úÊIp»ehO—Ñ ‡CœEO? –ìe= ÀVDE…KOM[Fﬂ C≈...¸')
or b('˚–£“ XŸ= ‘˘P‹e! ¿i[ BœEt&ÌL+RJD^? –†pÀIÿ@yÂ Ut!¸')aZ=true
aY=c.cash>=14
a7=c4 and b('˜   (-8% , +14 )')
or b('˝ ˘ˆ (+12 ., +14 )')a1=b('˝ $14   —Ñ  (+5 )')a3=function()if c4 and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(ak.cid,-8)else
c.hasRec=false;c.stress=B((c.stress or 0)+12,0,100)end
if j then j.trust=B(j.trust+14,0,100)end
a.log(b('˝'),b('–† ˘   '..ak.name..'.'))
end
a2=function()c.cash=c.cash-14;if j then j.trust=B(j.trust+5,0,100)end
end
end
local ce=(a6==6)and 20 or 18
if bm then
if bm~=3 and not(bm==1 and aZ and c.cash>=H*4 or bm==2 and aY and c.cash>=H*2)then return false end
if bm==1 then a3()elseif bm==2 then a2()elseif j then j.trust=k(0,j.trust-ce)end
aV.pendingReq=nil;return true
end
if a.Talk then aQ=a.Talk.request(ak,aQ)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=ak.name,cid=ak.cid,role=ak.role},2)local e=k(250,a.wrapAt(aQ,136,76,332,27)+20)local function cX()aV.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cS(K,c6)if a.Habit and ev[a6]then a.Habit.friend(a6,K,c6)end end
a.btn(8,e,464,70,a7,function()if not aZ then
a.err=b('¯CQN@Uœ ZAZ@r]hKˇA‚ÄîPLMC^‰p ZAXÓ!')
return
end
n.tx(function()a3();cS(1,a7);cX()end)end)a.btn(8,e+80,464,70,a1,function()if not aY then
a.err=b('˝C∆DÔˆrˇIdRNW+D ‚Äî*z¡[ XÓQ.')
return
end
n.tx(function()a2();cS(2,a1);cX()end)end)a.btn(8,e+160,464,70,b('˙ (-'..ce..' )'),function()n.tx(function()if j then j.trust=k(0,j.trust-ce)end
a.log(b('˝'),b('˙    ('..ak.name..') ‚Äî   (-'..ce..').'))
cS(3,b('˙'));cX()end)end)end
end,
[10]=function(n,w,a,B,k)
return function(c,fw)local fc=c.stats and c.stats[2]or 5
local fD=B(w.curWeight(c)/k(1,w.maxWeight(c)),0,1.5)local bV=(1.25-0.05*fc)*(1+0.4*fD)if w.trait(c,'lame')then bV=bV*(n.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then bV=bV*a.Maim.step(c)end
local cI=math.ceil(fw*bV)if(c.illness or 0)==1 then return math.ceil(cI*1.25)elseif(c.illness or 0)>=2 then return cI*2 end
return cI
end
end,
[11]=function(w,a,B)
return function(ff,gx)local dh,fV,eM=(ff or''):match('^|([^|]+)|([%d,]+)|(.*)$')local q={}for r in(fV or''):gmatch('%d+')do q[#q+1]=tonumber(r)end
local c=w.reroll()if dh and#q==10 then
c.name,c.sex,c.age=dh,q[1],q[2]
c.stats={5,B(q[3],1,10),5,5,5,B(q[4],1,10)}c.m,c.day,c.home,c.start,c.travel=q[6],q[7],q[8],q[9],q[10]c.skills={work=10,nav=q[4]*8,drive=q[5]*8,count=20}end
a.person=w.spawn(c)if dh and#q==10 then a.hero=q[9];a.sel=q[9];a.center=q[9]end
a.logbook={}for i in(eM or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=i end
end
end,
[12]=function(b,h)
return function(c)local cG,b7=h.Cities(),h.Countries()local c2=cG[c.home or 1]or cG[1]local v=cG[c.startCid or 1]or c2
local fa=({b('–ëV‹OX]D'),
b('–®ÁŒhQ√Q'),b('–†tÃU]CZˇ'),b('˝^ﬁ&ÒMN'),})[c.edu or 1]local fg=({b('˜t ZB+]FOﬂ=J[r¡Œh≈.'),
b('˙= OWtF’@YVqŸ√.'),b('˙ÃU=WtWELUA∆D.'),})[c.familyTier or 2]local fR=c.startCid~=c.home
and b('¿L’*L+RJ^*‘A‹G')..h.title(v)..'.'or c.outcast and b('˜t ¡ ÃIFﬂÒIsÂ.')or c.noKin and b('–†~Œ ^RC·J”.')
or b('–†~ŒC‘ ÃIÛ')local eU=(c.chronic or 0)>0
and b('˙yU]D:*I ˘qjOP N*zD T.')or b('–•H&ÃR+VRCjU.')
return{string.format('%02d.%02d.%04d  ¬∑  %s (%s)',c.day or 1,c.m or 7,c.birthY or 1910,h.title(c2),h.title(b7[c2.country])),fg,b('˙OV&f')..fa,fR,eU,}end
end,
[13]=function(bq,w,b,a,J)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=bq.parse(bq.of(c))a.header(b('ı'))local b2=280
if a.frameOn then
b2=238
a.box(160,70,160,164);bq.draw(175,84,1.3,c.look,c.age2 or w.age(c))else
a.box(144,66,192,206);bq.draw(160,88,1.6,c.look,c.age2 or c.age)end
a.btn(8,84,128,60,b('˜'),function()c.look=bq.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b('˜')or b('˜'),function()c.age2=not c.age2 and 70 or nil end)for u,i in ipairs(bq.PARTS)do
local F,e=8+(u-1)%2*236,b2+J((u-1)/2)*72
local function eq(ac)d[u]=(d[u]-1+ac)%i[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(F,e,b(i[1][1],i[1][2]),228,16,true)a.btn(F,e+20,72,46,'‚Äπ',function()eq(-1)end)a.bold(F+74,e+33,d[u]..' / '..i[2],80,18,true)a.btn(F+156,e+20,72,46,'‚Ä∫',function()eq(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b('–ì'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[14]=function(p)
return function()local b8=p.SLOT
for u,C in pairs(p.on)do if(p.bag[C]or 0)<=0 then p.on[u]=nil end end
for C in pairs(p.off)do if(p.bag[C]or 0)<=0 then p.off[C]=nil end end
local be
for C,ad in pairs(p.bag)do if ad>0 and b8[C]and not p.on[b8[C]]and not p.off[C]then be=be or{};be[#be+1]=C end end
if be then table.sort(be);for T,C in ipairs(be)do if not p.on[b8[C]]then p.on[b8[C]]=C end end end
end
end,
[15]=function(n,w,p,b,a)
return function(C)local P,c=p.SLOT[C],a.person
if not P or(p.bag[C]or 0)<=0 then return false end
local bG,fW=p.on[P],p.off[C]return n.tx(function()if bG==C then p.on[P]=nil;for u in pairs(p.bag)do if p.SLOT[u]==P then p.off[u]=1 end end
else p.on[P]=C;p.off[C]=nil;if bG then p.off[bG]=1 end end
if w.curWeight(c)>w.maxWeight(c)or w.curVolume(c)>w.maxVolume(c)then
p.on[P],p.off[C]=bG,fW;if bG then p.off[bG]=nil end
a.err=b('ıWCNË√BW«Pˇ.');return false
end
return true
end)end
end,
[16]=function(p)
return function(f,f9)local v=p.initTownState(f)local dP,bw,bx=(f9 or''):match('^(%d+)|([^|]*)|(.*)$')if not dP then return v end
v.cash=tonumber(dP)or 100;v.stock={};v.locker={}
for du in bw:gmatch('[^,]+')do local u,r=du:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(r)end end
for du in bx:gmatch('[^,]+')do local u,r=du:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(r)end end
return v
end
end,
[17]=function(n,w,aO,p,al,b,aI,a,h,k)
return function(f,Y,dt)local c=a.person;local i=aO[Y]local g=h.Cities()[f]if not c or not i or not g or g.ghost or a.year<i[7]then return false,b('¯+·]')end
local v=aI.swapActiveTown(f)if(v.stock[Y]or 0)<=0 then return false,b('–¢V suZ[')end
local ap=p.localPrice(g,i)if c.cash<ap then return false,b('¯CQN@Uœ')end
if i[9]and i[9]<=(c.bagType or 0)then return false,b('ıBÌ…C—ç.')end
if Y==7 and c.tent and not dt then return false,b('¿JQÌPdﬁC√.')end
if not dt and not i[9]and not p.canWear(Y)then
if w.curWeight(c)+i[4]>w.maxWeight(c)then return false,b('¿Lœ≈*EÃ (Ô∆·T/‡)')end
if w.curVolume(c)+i[5]>w.maxVolume(c)then return false,b('¯CQNË√BW')end
end
return n.tx(function()c.cash=c.cash-ap
v.stock[Y]=v.stock[Y]-1
v.cash=v.cash+ap
v.dirty=true
if dt then
v.locker[Y]=(v.locker[Y]or 0)+1
elseif i[9]then
c.bagType=k(c.bagType or 0,i[9])elseif Y==1 then c.rations=(c.rations or 0)+1
elseif Y==2 then c.meds=(c.meds or 0)+1
elseif Y==7 then c.tent=true
else p.bag[Y]=(p.bag[Y]or 0)+1 end
al.record(f,'item_'..Y,'$'..ap,b(''),true)return true
end)end
end,
[18]=function(n,aO,p,b,aI,a,h,J,k)
return function(f,Y)local c=a.person;local i=aO[Y];local g=h.Cities()[f]
if not c or not i or not g or g.ghost or not p.hasItem(Y)then return false end
local v=aI.swapActiveTown(f)local bk=k(1,J(p.localPrice(g,i)*0.55))if(v.cash or 0)<bk then return false,b('ı TC‡AN@Uœ')end
return n.tx(function()
if Y==1 then c.rations=c.rations-1
elseif Y==2 then c.meds=c.meds-1
elseif Y==7 then c.tent=false
else
p.bag[Y]=p.bag[Y]-1
if p.bag[Y]<=0 then p.bag[Y]=nil end
end
c.cash=c.cash+bk
v.cash=v.cash-bk
v.stock[Y]=(v.stock[Y]or 0)+1
v.dirty=true
return true
end)end
end,
[19]=function(n,p,al,b,a,h,k,t)
return function(f,af)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
local cv=c.rentDebt or 0
if cv>0 and c.cash>=cv then n.tx(function()c.cash=c.cash-cv;c.rentDebt=0;a.lastMsg=b('˜Â@Y BZ¡ﬁ‡Uf')..a.dollars(cv);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b('˜=JBKdMCY BZ¡f')..a.dollars(c.rentDebt)end
local ca=p.weeklyRoomRent(g)if not ca then return false end
local cF=af=='dorm'and k(3,t(ca*0.65))or af=='apt'and t(ca*1.65)or ca
local cc=af=='dorm'and 0 or cF
if c.cash<cc then return false,b('¯U J⁄ B1R+.f')..a.dollars(cc)end
return n.tx(function()if p.lease then p.terminateLease()end
c.cash=c.cash-cc
p.lease={cid=f,kind=af or'room',weekly=cF,monthly=cF*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=cc,nightsLived=0}c.housing='rent';c.homeCid=f
al.record(f,'rent','$'..cF..b('/'),b('⁄Vi U'),true)return true
end)end
end,
[20]=function(p,a,k,D,t)
return function()local av=p.lease;local c=a.person
if not av or not c then return 0 end
local aK=t(av.unpaidExact-1e-9)if aK<=0 then return 0 end
av.unpaidExact=k(0.0,av.unpaidExact-aK)local ee=D(c.cash,aK)c.cash=c.cash-ee
local by=aK-ee
if by>0 then
local dU=D(av.deposit or 0,by)av.deposit=(av.deposit or 0)-dU
by=by-dU
if by>0 then c.rentDebt=(c.rentDebt or 0)+by end
end
return aK
end
end,
[21]=function(n,_,p,b,a,h,k,t)
return function(f)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or p.ownedHome[f]then return false end
local ap=p.homePrice(g)if not ap then return false,b('–óÃI^B…‰Íˆ.')end
if c.cash<ap then return false,b('˝  ')..a.dollars(ap)end
return n.tx(function()if p.lease and p.lease.cid==f then p.terminateLease()end
c.cash=c.cash-ap
local bZ=_.monthlyRoomRent(g)or 40
p.ownedHome[f]={cond=8,upkeep=k(4,t(bZ*0.18)),tenant=false,rentRate=bZ}p.syncHousing()
a.log(b('˝'),b('˛    . '..h.title(g)..'  '..a.dollars(ap)..'.'))return true
end)end
end,
[22]=function(n,w,aO,p,b,a)
return function(v,C)local c,i=a.person,aO[C]if(C==7 and c.tent)then a.err=b('¿JQÌPdﬁC√.');return end
if not p.canWear(C)and(w.curWeight(c)+i[4]>w.maxWeight(c)or w.curVolume(c)+i[5]>w.maxVolume(c))then
a.err=b('¯CKˇN[PÕ.');return
end
n.tx(function()v.locker[C]=(v.locker[C]or 1)-1;v.dirty=true
if v.locker[C]<=0 then v.locker[C]=nil end
if C==1 then c.rations=(c.rations or 0)+1
elseif C==2 then c.meds=(c.meds or 0)+1
elseif C==7 then c.tent=true
else p.bag[C]=(p.bag[C]or 0)+1 end
end)end
end,
[23]=function(w,aO,p,b,aI,a,h,J,k)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local v=aI.swapActiveTown(f)a.header(b('–ú'),b('–ë ')..w.curWeight(c)..'/'..w.maxWeight(c)..b(' , ')..w.curVolume(c)..'/'..w.maxVolume(c)..b('  „  TB‡A$')..(v.cash or 0))
local bI={}for T,i in ipairs(aO)do
if a.year>=i[7]and((v.stock[i[1]]or 0)>0 or p.hasItem(i[1]))then bI[#bI+1]=i end
end
if#bI==0 then a.wrap(b('¿YADfVWˆB…V«.'),120,444,26)end
local q,I=a.pager(630,#bI,6)for u=q,I do
local i=bI[u]local e=72+(u-q)*92
local ej=p.localPrice(g,i)local cy=v.stock[i[1]]or 0
local dX=p.hasItem(i[1])a.card(8,e,464,86)a.bold(16,e+5,b(i[2],i[3]),300,19)a.text(318,e+7,i[4]..b('  ¬∑ ')..i[5]..b(' '),146,16,true)
a.text(16,e+27,p.note(i[1]),440,16)a.text(16,e+56,cy..b(' .')..(dX and b(' ¬∑ ')or''),124,16)if dX and not i[9]then
a.btn(144,e+44,114,40,b('¿H»$')..k(1,J(ej*0.55)),function()local A,V=p.sell(f,i[1]);a.err=not A and(V or b('¯ .'))or nil
end)end
if cy>0 then
a.btn(260,e+44,98,40,b('¯ '),function()local A,V=p.buy(f,i[1],true);a.err=A and b('˛UEAXOUE∆OUC(˚–ñZ¡¸).')or V
end)a.btn(360,e+44,110,40,b('˛ $')..ej,function()
local A,V=p.buy(f,i[1],false);a.err=not A and V or nil
end)end
end
a.bottom(a.go('place'))end
end,
[24]=function(n,aO,p,b,aI,a,h,k,D,t,gm)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
p.syncHousing()
local aG=p.weeklyRoomRent(g)or 8
local v=aI.swapActiveTown(f)local T,dq,gf=a.Week.shelterInfo(c)a.header(b('–ñ¡'),b('˜: ')..dq..'  ¬∑  +'..gf..b('  '))local bY=p.props(f)
a.tabs({b('–ì '),b('–ú¡ ¡')..(#bY>0 and' ¬∑ '..#bY or''),b('–•')})local av=p.lease
local at=p.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b('¿⁄d÷Y BZ¡f$')..c.rentDebt,function()
if c.cash<=0 then a.err=b('˝UœRN.');return end
n.tx(function()local F=D(c.cash,c.rentDebt);c.cash=c.cash-F;c.rentDebt=c.rentDebt-F end)end)e=e+62
end
if av and av.cid==f then
local bp=av.weekly or aG
a.card(8,e,464,62)a.bold(16,e+6,(av.kind=='dorm'and b('˛Ì yˇM')or av.kind=='apt'and b('˜—ä¡=› O')or b('˛'))..' ¬∑ $'..bp..b('/'),444,19)
a.text(16,e+34,b('¯UE QC$')..math.ceil(av.unpaidExact-1e-6)..b('  ¬∑   $')..(av.deposit or 0),444,17)e=e+70
a.btn(8,e,464,54,b('˜—ä»(O¡*E)'),function()a.confirm(b('˜—ä?'),b('˝⁄Vi sHN[FJ⁄ s¡[PW¡@Y.')..((at or f==c.home and not c.noKin)and''or b(' ¯»ÃINRœÛ')),function()n.tx(p.terminateLease)end,b('˜—ä'))
end)e=e+66
if at then a.wrap(b('˜ÿ¡ Z¡P —çwtËÊﬂÍQ:P‡Ì˚–ú¡ Z¡¸.'),e,444,23)end
else
if at and not at.tenant then
a.card(8,e,464,62,function()a.estate=at;a.screen='estate'end)
a.bold(16,e+6,b('–ñ  : ')..a.Market.homeName(at),420,19)a.text(16,e+34,b('·&C')..at.cond..b('/10„RMFyﬁO«'),420,17)a.bold(446,e+18,'‚Ä∫',22,26)e=e+70
elseif c.housing=='relatives'then e=a.wrap(b('–ñ¡C HŒFÃQ]G–úÊﬂ«IYqXS].'),e,444,23)+8
elseif at then e=a.wrap(b('˜ÿ¡ Z¡WÍ]G˜&MCYr‰ˇCZAÒMÃIWCL’ ˚–ú¡ Z¡¸.'),e,444,23)+8 end
local aS={{'dorm',b('˛Ì yˇM'),k(3,t(aG*0.65)),0,'+60'},
{'room',b('˛'),aG,aG,'+75'},{'apt',b('˛'),t(aG*1.65),t(aG*1.65),b('+75, ')},}for T,aa in ipairs(aS)do
a.card(8,e,464,62)a.bold(16,e+6,aa[2]..' ¬∑ $'..aa[3]..b('/'),320,19)
a.text(16,e+34,b('~HDI')..aa[5]..(aa[4]>0 and b(' ¬∑  $')..aa[4]or b('„Õ’ J⁄')),320,16)a.btn(350,e+6,116,50,b('˜'),function()local A,x=p.startLease(f,aa[1]);a.err=not A and x or nil
end)e=e+68
end
end
if p.homePrice(g)and n.screens.homes then a.btn(8,700,464,60,b('˛Mf Âq^'),a.go('homes'))end
elseif a.filter==2 then
if#bY==0 then a.wrap(b('ı —ç^‹eCPdRœENG˛MCZ¡:PR¡ËÊﬂ÷ZAÍ»œEtFBwAET.'),212,444,26)end
local q,I=a.pager(640,#bY,5)for u=q,I do
local N=bY[u]local X=208+(u-q)*84
a.card(8,X,464,78,function()a.estate=N;a.screen='estate'end)a.bold(18,X+8,a.Market.homeName(N),300,20)a.bold(322,X+8,b('. ')..N.cond..'/10',120,18,true)
a.text(18,X+42,N.tenant and N.cond>=3 and(((N.mode=='beds'or N.mode=='rooms')and b('   ¬∑ +$')or b('  ¬∑ +$'))..p.rentIncome(N,g)..b('/'))or N==at and c.housing=='own'and(b('  ¡')..(a.Home.roomIncome(N,g)>0 and b(' ¬∑ ˘ +$')..a.Home.roomIncome(N,g)or''))or a.Home.roomIncome(N,g)>0 and b('  ¬∑ +$')..a.Home.roomIncome(N,g)or b('DNFÁEO~'),420,18)
a.bold(446,X+26,'‚Ä∫',22,26)end
if p.homePrice(g)and n.screens.homes then a.btn(8,700,464,60,b('˛ ˇ¡'),a.go('homes'))end
else
a.bold(16,e,b('¯BOUA —ç^‹e'),448,18)e=e+30
local bv={}for C,cy in pairs(v.locker or{})do if cy>0 then bv[#bv+1]=C end end
table.sort(bv)if#bv==0 then a.wrap(b('¿DG˙O÷ˇIˆBÊﬂËoÛ'),e,448,24)end
local q,I=a.pager(716,#bv,8)for u=q,I do
local C=bv[u];local i=aO[C]a.btn(8,e+(u-q)*58,464,52,b('–ó: ')..b(i[2],i[3])..' x'..v.locker[C],function()gm(v,C)end)
end
end
a.bottom(a.go('place'))end
end,
[25]=function(b,a,aB,t)
return function()local c=a.person
a.header(b('¿◊R+S'))
local M=a.Jobs and a.Jobs.current
local et=(M and M.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)local aG=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local dy=t(aB.foodCost(aB.foodPlan)*7)
local bN=0
for T,ax in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ax.principal>0 then bN=bN+ax.weeklyPay end end
local d9=et-aG-dy-bN
a.bold(16,76,b('–óB+Sˆf')..(d9>=0 and'+'or'')..a.dollars(d9),448,24)a.text(16,110,b('JV◊C')..a.dollars(et)..b(' ¬∑ ¡ ')..a.dollars(aG)..b(' ¬∑  ')..a.dollars(dy)..(bN>0 and(b('„›+M ')..a.dollars(bN))or''),448,17)
local function gd(e,gq,aS,cP,ge)a.bold(16,e,gq,448,18)for K,aa in ipairs(aS)do
local F=8+(K-1)*157
a.btn(F,e+26,150,60,aa[2],function()ge(aa[1])end)if aa[1]==cP then a.box(F+3,e+29,144,54);a.ink(F+6,e+78,138,5)end
end
end
gd(146,b('˛ '),{{'mentor',b('–£')},{'normal',b('˙')},{'hard',b('˜ÒH]')}},aB.tempo,function(r)aB.tempo=r;a.dirty=true end)
a.text(16,236,aB.tempo=='mentor'and b('=ƒ OD¡ÕDFJV◊C-10%')or aB.tempo=='hard'and b(' +15%, ¡ ')or b('y]CJV◊CADJ·'),448,17)
a.bold(16,268,b('˜'),448,18)a.btn(8,294,464,60,a.Feast.name(aB.foodPlan)..' ¬∑ '..a.dollars(dy)..b('PR+Sˆ  ‚Ä∫'),a.go('table'))local dH,dq,a0,R=aB.balance(c)a.line(14,368,466,368)a.bold(16,378,b('–•QM AZ')..': '..(dH>=0 and b('')or b('')),448,20)
local V=b('¯: ')..dq..b(',  ¡ +')..a0..(R>0 and(b('FUBsON ')..R)or'')..'. 'if dH<0 then V=V..(a0<=24 and b('˜=JB=MCÂR‹YV.')or b('˜ .'))end
a.wrap(V,408,444,25,3)local c8=aB.remainingDays
if c8>0 then
a.btn(8,490,464,58,b('˝Ê÷L ŒC&f')..c8,function()aB.advanceTurn(c8)end)end
a.btn(8,556,228,64,b('¯'),function()aB.advanceTurn(7)end)
a.btn(244,556,228,64,b('–ú˘'),function()a.confirm(b('¿H÷30@hK?'),b('€ÕNC÷E—ç^*◊Gıt ·◊VM[WjFÃAM[P]fY’FYFpFUC∆OXÛ'),function()aB.advanceTurn(30)end,b('¿H÷[˘'))
end)a.bottom(a.go('deals'))end
end,
[26]=function(_,L,a,h,J,k,D)
return function(bf,f4)local aF={}local bR,bS=h.xy(a.hero)for f,j in ipairs(h.Cities())do
if f~=bf and not j.ghost then
local ao=_.econState and _.econState(j)or{id='stable',tag=''}if ao.id~='decline'then
local aD=L.listVacancies(f,f4,false)if#aD==0 then aD=L.listVacancies(f,nil,false)end
if#aD>0 then
local cg={}for T,r in ipairs(aD)do
if not a.person or(a.person.edu or 1)>=(r.reqEdu or 1)then cg[#cg+1]=r end
end
local dj=#cg>0 and cg or aD
table.sort(dj,function(q,I)return q.weeklyPay>I.weeklyPay end)local ag=dj[((f-1)%D(3,#dj))+1]local bd,an=h.xy(j.cells[1])local dS=k(5,(math.abs(bR-bd)+math.abs(bS-an))*5)local R=h.routeCost(j.cells[1])or(dS*3)local cj=(j.services and j.services[2]and j.services[2].open>0)and true or false
local gp=ao.id=='boom'and 220 or ao.id=='stable'and 120 or 40
aF[#aF+1]={cid=f,city=j,hex=j.cells[1],distKm=dS,econId=ao.id,econTag=ao.tag,count=#aD,sample=ag,hasUni=cj,score=gp+ag.weeklyPay-J(R*0.8),}end
end
end
end
table.sort(aF,function(q,I)return q.score>I.score end)return aF
end
end,
[27]=function(L,a)
return function()local M=L.current;local c=a.person
if not M or not c or(M.weeksWorked or 0)<2 then return nil end
local eC=L.listVacancies(M.cid,nil,true)local ag=nil
for T,r in ipairs(eC)do
if r.craftId==M.craftId and(L.role(r.roleId)[2]=='mil')==(L.role(M.roleId)[2]=='mil')and(r.tier or 1)>(M.tier or 1)and r.weeklyPay>M.weeklyPay then
local A=L.evaluate(c,r)if A and(not ag or r.weeklyPay>ag.weeklyPay)then ag=r end
end
end
return ag
end
end,
[28]=function(n,L,al,b,a)
return function(Z)local c=a.person
local A,T,V=L.evaluate(c,Z)if not A then return false,V end
return n.tx(function()local gh=L.current and L.current.lastShiftDay
if L.current then L.quit(L.current.cid==Z.cid and L.current.employer==Z.employer)end
L.current={lastShiftDay=gh,cid=Z.cid,roleId=Z.roleId,craftId=Z.craftId or 3,
posTitle=Z.title,tier=Z.tier or 1,employer=Z.employer,basePay=Z.basePay or Z.weeklyPay,weeklyPay=Z.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=Z.load,leaveUntil=0,idle=0,raises=0,}c.job=Z.roleId
c.jobTitle=Z.title..' ¬∑ '..Z.employer
al.record(Z.cid,'jobs',Z.title..' $'..Z.weeklyPay..b('/'),Z.employer,true)a.lastMsg=b('€*o«f')..Z.title..' ($'..Z.weeklyPay..b('/)')if a.log then a.log(b('–†'),b('–£  : '..Z.title..' ('..Z.employer..', $'..Z.weeklyPay..'/).'))end
return true
end),V
end
end,
[29]=function(n,L,b,a,D,t)
return function()local M=L.current;local c=a.person
if not M or not L.leaveCallback then a.screen='map';return end
local e5=t(M.weeklyPay*D(5,M.shiftsDone or 0)/5)a.header(b('–†XBLMP‹e!'))a.card(8,72,464,128)a.bold(16,82,(M.posTitle or b('˜'))..' ('..M.employer..')',444,19)a.wrap(b('ı     —ç  ($'..M.weeklyPay..'/). ¯       '..L.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('–£,  ¡ (+$'..e5..')  '),function()
local cO=L.leaveCallback;L.leaveCallback=nil
a.screen='map'n.tx(function()L.quit()end)cO()end)local dL=(M.weeksWorked or 0)>=1 or(M.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dL and b('ı«IXÕ’ QÎ7@hAQ')
or b('˙ ‚ÄîrCLÿhK]R+S'),function()if not dL then a.err=b('˙OXCXÕ 1R+Sˆ@ XT');return end
local cO=L.leaveCallback;L.leaveCallback=nil
a.screen='map'n.tx(function()M.leaveUntil=(a.elapsed or 0)+7 end)cO()end)a.btn(8,384,464,64,b('˙DQ[P‹eC(XU÷K’À)'),function()L.leaveCallback=nil;a.screen='place'end)end
end,
[30]=function(n,_,w,L,b,a,h,J,D)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local ao=_.econState and _.econState(g)or{id='stable',tag=b('˜')}a.header(b('–†'),h.title(g)..' ¬∑ '..ao.tag)a.tabs({b('–†¡'),b('˛'),b('–†'),b('–ì')})
local cN=a.filter or 1
if cN==4 then
a.bold(16,208,b('–òW‹NfCd ˇ‘ ˆ'),448,18)local aF=L.findRegionalLeads(f,nil)if#aF==0 then
a.wrap(b('ıÕŸ‹eÍWd“E‚ÄîRV›≈ŒReP*ÃC…XU.'),238,444,20)
else
local q,I=a.pager(716,D(#aF,15),5)for K=q,I do
local as=aF[K];local e=236+(K-q)*95
local gr=as.hasUni and b(' ¬∑ ı–£–ó')or''a.card(8,e,464,88)a.bold(16,e+7,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' ')..gr,322,17)
a.text(16,e+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),322,16)a.text(16,e+58,as.sample.employer..b('„PTf')..as.count,322,16)a.btn(338,e+18,124,52,b('ı  >'),function()a.sel=as.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if L.current then
local M=L.current
local eZ=w.craftLevel(c,M.craftId or 3)local eY=w.craftWageBonusPct(c,M.craftId or 3)local bX=L.findPromotion()a.card(8,204,464,108)a.text(16,284,a.Axe.line(),440,15)
a.bold(16,208,(M.posTitle or c.jobTitle or b('–†'))..' ¬∑ '..L.tierLabel(M.tier or 1),320,16)a.text(16,232,M.employer..' ¬∑ $'..M.weeklyPay..' (+'..eY..'%)',320,16)local cz,c_=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(M)and a.Hands.take
if cz then a.btn(8,316,c_ and 228 or 464,46,a.Runs.cur and b('ı ')or cz=='call'and b('ı')or b('–†'),a.go('run'))end
if c_ then a.btn(cz and 244 or 8,316,cz and 228 or 464,46,a.Hands.ready()and b('–¢≈]CS')or b('–¢≈]CSfK'),c_)end
a.text(16,256,w.craftName(M.craftId)..': '..eZ..'/100 ¬∑ '..b('˜ ')..M.shiftsDone..'/5',320,15)if bX then
a.btn(334,206,130,40,b('¿'),function()a.confirm(b('¿o«IKƒU?'),bX.title..' ¬∑ $'..bX.weeklyPay..b('/+G˜dﬁPd $')..M.weeklyPay..'.',function()
local A,x=L.apply(bX);a.err=not A and x or nil
end,b('¿'))end)end
a.btn(334,bX and 248 or 226,130,40,b('–£'),function()a.confirm(b('–£?'),M.employer..'. '..b('€rMCO¡ BXOX◊ŒCUq·◊NÃI’ JV◊.'),function()
n.tx(function()L.quit()end)end,b('–£'))end)end
local aD=L.listVacancies(f,cN)local dr=L.current and 368 or 204
local f2=J((712-dr)/80)local dT,fA=a.pager(716,#aD,f2)local fY=a.pageMax
local e6={'–ì—Ä–∞–º–æ—Ç–∞','–®–∫–æ–ª–∞','–ö–æ–ª–ª–µ–¥–∂','–í–£–ó'}
local e7={'Basic','School','College','Univ.'}for u=dT,fA do
local r=aD[u]if r then
local e=dr+(u-dT)*80
a.card(8,e,464,74)local eH=(r.bonusPct or 0)>0 and(' (+'..r.bonusPct..'%)')or''local e9=(a.ru and e6 or e7)[r.reqEdu or 1]
a.bold(16,e+6,r.title..' ¬∑ $'..r.weeklyPay..b('/')..eH,322,17)local fE=r.load==3 and b('¡')or r.load==2 and b(' ')or b('')a.text(16,e+29,r.employer..' ¬∑ '..fE,322,16)a.text(16,e+50,b(': ')..e9..' ¬∑ '..w.craftName(r.craftId),322,16)
a.btn(340,e+12,122,50,b('–£DHM['),function()local A,V=L.apply(r)a.err=not A and V or nil
end)end
end
if fY>1 then
elseif#aD<=1 then
local az=dr+(#aD*80)+8
if#aD==0 then
a.wrap(b('ı —ç       —Ñˆ ('..ao.tag..'). ˙—ä      :'),az,444,20)az=az+70
else
a.bold(16,az,b('ı‹NC‘ ‚ÄîÕÁC ThW”+:'),448,16)az=az+26
end
local aF=L.findRegionalLeads(f,cN)for K=1,D(2,#aF)do
local as=aF[K]if az+76<=712 then
a.card(8,az,464,72)a.bold(16,az+6,h.title(as.city)..' ['..as.econTag..'] ¬∑ ~'..as.distKm..b(' '),320,16)a.text(16,az+34,as.sample.title..' ¬∑ $'..as.sample.weeklyPay..b('/'),320,15)
a.btn(336,az+11,126,50,b('–ï >'),function()a.sel=as.hex;a.screen='trip'end)az=az+78
end
end
end
a.bottom(a.go('place'))end
end,
[31]=function(al,aI,G,a,h)
return function(c1,gg,ah,fP)local fm,gl=a.hero,a.elapsed*24+(a.hour or 8)local A,aj=a.Week.travel(c1,gg)if not A then return false end
a.hero,a.sel,a.center=ah,ah,ah
if a.Items then a.Items.onHexEnter(ah)end
G.syncHere()h.updateRoutes()local f=h.S(ah)if f then al.onArrive(f);if aI then aI.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if aj and aj.stopReason then a.err=aj.stopReason end
if a.Trip then a.Trip.met(c1)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(c1)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fP,fm,ah,gl)end
return true
end
end,
[32]=function(n,b,G,a,h,k)
return function(af,bF)local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b('¯+·]')end
if af=='car'then
if not bF and a.year<1930 then return false,b('–ê”Ju XÂ ˆ[W 1930‹.')end
if bF and a.year<1922 then return false,b('¿~L◊ŒËo ˇ¡RN')end
if not bF and g.class<2 then return false,b('¯U‹e›≈')end
end
local ap=af=='cart'and 38 or af=='boat'and 46 or(bF and 145 or 320)if c.cash<ap then return false,b('¯ ')..a.dollars(ap)end
return n.tx(function()c.cash=c.cash-ap
local cD=1
for T,r in ipairs(G.vehicles)do cD=k(cD,r.id+1)end
G.vehicles[#G.vehicles+1]={id=cD,kind=af,hex=a.hero,cond=bF and 5 or 9,fuel=af=='car'and(bF and 8 or 20)or 0,}G.activeVid=cD
G.syncHere()return true
end)end
end,
[33]=function(n,b,G,a,D)
return function(r)local c=a.person
if not r or not c then return false end
local bC=G.tank and G.tank(r)or 20
if r.kind=='car'and(r.fuel or 0)<bC then
if c.cash<5 then return false,b('¯ﬂ$5ÎŸÿ')end
return n.tx(function()c.cash=c.cash-5;r.fuel=bC;G.syncHere();return true end)end
if r.cond<9 then
local dZ=a.Items and a.Items.hasItem(9)local R=dZ and 0 or G.fixCost and G.fixCost(r)or 14
if c.cash<R then return false,b('¯Œ sDAZA$')..R end
return n.tx(function()if dZ then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-R end
r.cond=D(10,r.cond+4)G.syncHere()return true
end)end
return false
end
end,
[34]=function(b,a,h,k,aM,t)
return function(bf,aU)
local aP,bb=h.Cities()[bf],h.Cities()[aU]if not aP or not bb or aP.ghost or bb.ghost or bf==aU then return{}end
local dz,dB=h.xy(aP.cells[1]);local dA,dC=h.xy(bb.cells[1])local aJ=k(1,math.abs(dz-dA)+math.abs(dB-dC))local O={}if aP.roadNet and aP.roadNet==bb.roadNet and aJ<=45 then
local b0=aM(bf*13+aU,(a.elapsed or 0)+101,6)-1
local bQ=k(2,t(aJ*(a.year>=1955 and 0.45 or 0.75)))local di=bQ>10
local bP=k(3,t(aJ*0.45))+(di and 4 or 0)O[#O+1]={mode='bus',tag=di and b('˜ ')or b('˝'),
title=b('–úe&h'),fare=bP,hours=bQ,overnight=di,seats=b0,toCid=aU}end
if aP.railNet and aP.railNet==bb.railNet then
local fl=not aP.station or not bb.station
if fl then
O[#O+1]={mode='freight',tag=b('–ì≈VPNT'),
title=b('–ñ/PNÌ(ÁEVŒC·ƒ)'),fare=0,hours=0,seats=-1,toCid=aU}else
local b0=aM(bf*19+aU,(a.elapsed or 0)+202,8)local bQ=k(1,t(aJ*(a.year>=1955 and 0.28 or 0.40)))local bP=k(5,t(aJ*0.70))
O[#O+1]={mode='rail',tag=b('–ë  '),title=b('¿dhK’'),fare=bP,hours=bQ,overnight=bQ>12,seats=b0,toCid=aU}end
end
if a.year>=1938 and aP.class>=3 and bb.class>=3 and aJ>=10 then
local b0=aM(bf*29+aU,(a.elapsed or 0)+303,5)-1
local bP=k(18,t(aJ*1.65))O[#O+1]={mode='air',tag=b('–ë '),title=b('–ê'),fare=bP,hours=k(1,t(aJ*0.12)),overnight=false,seats=b0,toCid=aU
}end
return O
end
end,
[35]=function(n,b,a,h,k,D,dn,aM)
return function(U)local c=a.person
if not U or U.seats<=0 then return false,b('–ú√Îœ~RN')end
if c.cash<U.fare then return false,b('¯CQN@UœÎZN')end
return n.tx(function()
c.cash=c.cash-U.fare
local eQ=aM(U.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if U.mode=='air'and eQ<=10 then
c.cash=c.cash+U.fare
a.Week.travel(1)return false,b('–† XU¡ -BK~ ‚Äî@UABZNPOˇUr]Dˆ!')end
local e3=h.Cities()[U.toCid]c.energy=k(0,c.energy-D(16,k(2,U.hours)))dn(U.hours,'ride',e3.cells[1],U.mode)return true
end)end
end,
[36]=function(w,b,G,a,h,B,k,gc,aM)
return function()
local ek=gc(a.hero)if ek<=0 and not h.city(a.hero)then
return false,b('–óÃIN*H’@eAr‘È.')end
if(a.hour or 8)>=21 then return false,b('¯ˆÎOC&⁄G–õC=A]œ.')end
local d4=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if G.hitchKey==d4 then
return G.hitchRes.ok,G.hitchRes.msg,G.hitchRes.destHex
end
local c=a.person
local fe=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local gb=ek*10
local eS=((c.stats and c.stats[5]or 5)-5)*4
local eJ=w.curVolume(c)>35 and-18 or 0
local bM=B(fe+gb+eS+eJ,5,85)local E=aM(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local A=E<=bM
local ah=nil
if A then
local bg,aS=h.city(a.hero),{}for f,j in ipairs(h.Cities())do
if not j.ghost and f~=h.S(a.hero)and(not bg or bg.roadNet==j.roadNet)then
local bo=h.routeSteps(j.cells[1])if bo and bo>=2 and bo<=10 then aS[#aS+1]=j.cells[1]end
end
end
for T,N in ipairs(aS)do if N==a.sel then ah=N end end
ah=ah or aS[aM(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),k(1,#aS))]if not ah then A=false end
end
local V=A and(b('˙D◊VZ[P~MSIE')..h.shortPlace(ah))
or b('–óB—çXÙdRw…·◊VZ[ (ÊﬂKÊ»+ˆˇhd).')G.hitchKey=d4
G.hitchRes={ok=A,msg=V,destHex=ah}return A,V,ah
end
end,
[37]=function(n,w,b,G,a,h,dV,k,D,dn)
return function()local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)G.syncHere()a.header(b('˝'),h.shortPlace(a.hero))
a.tabs({b('˛'),b('–¢'),b('–ê')})if a.filter==1 then
local cd=h.S(a.sel)if not f then
a.wrap(b('˛d √IÁErSU.'),216,444,26)elseif not cd or cd==f then
a.bold(16,210,b('˛BÊﬂ»XˆÍ:'),448,19)local bl={}for C,j in ipairs(h.Cities())do
if C~=f and not j.ghost then
local ag
for T,U in ipairs(G.listTickets(f,C))do if U.seats>=0 and(not ag or U.fare<ag.fare)then ag=U end end
if ag then bl[#bl+1]={j,ag}end
end
end
table.sort(bl,function(F,e)return F[2].fare<e[2].fare end)if#bl==0 then a.wrap(b('˙ˆB&œE…~MG˙Dˆ[r‘FÿhOKqeB^.'),248,444,26)end
local q,I=a.pager(716,#bl,7)for u=q,I do
local j,U=bl[u][1],bl[u][2]local e=242+(u-q)*67
a.card(8,e,464,62,function()a.sel=j.cells[1];a.page=1 end)a.bold(16,e+7,h.title(j),330,20)a.text(16,e+35,U.title..' ¬∑ ~'..U.hours..b(' ')..' ¬∑ '..h.title(h.Countries()[j.country]),340,16)
a.bold(366,e+18,b(' $')..U.fare,96,20,true)end
else
a.bold(16,212,b('˝ . ')..h.title(h.Cities()[cd]),290,21)a.btn(320,206,152,42,b('˝≈CeÍ'),function()a.sel=a.hero end)local cn=G.listTickets(f,cd)
if#cn==0 then
a.wrap(b('¿⁄EyˇURNf—çA√B…sŒ@ehZASjG–úÊﬂLÃ√I@≈^‹eÛ'),262,444,26)end
for K,U in ipairs(cn)do
local e=258+(K-1)*96
a.card(8,e,464,88)a.bold(16,e+8,U.title,316,20)if U.seats<0 then
a.text(16,e+42,b('¿dÕZNVRN'),316,18)else
a.text(16,e+36,'$'..U.fare..' ¬∑ '..b('  ')..U.hours..b(' ')..(U.overnight and b('FRœ^')or''),316,18)
a.text(16,e+60,U.seats>0 and(b('y~ŒË√f')..U.seats)or b('∆œ~Ë√RN'),316,17)if U.seats>0 then
a.btn(334,e+16,128,56,b('˛'),function()dV(h.Cities()[U.toCid].cells[1],function()local A,V=G.buyTicket(U)
if not A then a.err=V end
end)end)end
end
end
end
elseif a.filter==2 then
local bg=G.vehiclesAt(a.hero)local e=208
local q,I=a.pager(716,#bg,2)for K=q,I do
local r=bg[K]local bC=G.tank(r)a.card(8,e,464,162)a.bold(16,e+7,G.name(r)..(r.id==G.activeVid and b('„ +NC∆')or''),448,20)
a.text(16,e+33,b('·&C')..r.cond..'/10'..(r.kind=='car'and(b('„“ŸE')..r.fuel..'/'..bC)or'')..b(' ¬∑  +')..G.spec(r)[11]..b(' '),448,17)local F,X=14,e+56
local function aT(c6,fi)a.btn(F,X,148,46,c6,fi);F=F+152;if F>400 then F,X=14,X+52 end end
if r.kind=='car'and r.fuel<bC then aT(b('–ë $5'),function()G.activeVid=r.id;local A,x=G.refuelOrRepair(r);a.err=not A and x or nil end)end
if r.cond<9 then
if f then aT(b('˜ $')..G.fixCost(r),function()a.Fix.service(r)end)end
if r.kind=='boat'or not f then if a.Items.hasItem(9)and(r.kind~='car'or r.fuel>=bC)then aT(b('–ò '),function()local A,x=G.refuelOrRepair(r);a.err=not A and x or nil end)end end
if r.kind~='boat'then aT(b('˜j^„ 2Ù'),function()a.Fix.garage(r)end)end
end
if r.id~=G.activeVid then aT(b('–ï»∆'),function()n.tx(function()G.activeVid=r.id;G.syncHere();h.updateRoutes()end)end)end
if f then
aT(b('¿H»$')..G.value(r),function()a.confirm(b('¿: ')..G.name(r)..'?',b('€rMC')..a.dollars(G.value(r))..'.',function()a.Market.sellVehicle(r)end,b('¿'))
end)end
e=e+170
end
if#bg==0 then e=a.wrap(b('–óÃI œEOKBNG–úoB¡“jFCƒ ¡ ·Z.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b('–†]foFKÿF~'),a.go('cars'))
end
if#G.vehicles>#bg then a.btn(8,644,464,62,b('–ìC·J]fA√'),a.go('spots'))end
else
local A,V,ah=G.checkHitchhike()local e=a.wrap(V,216,444,26)if A and ah then
a.btn(8,e+16,464,64,b('˜√Ir‘À@E')..h.shortPlace(ah),function()
dV(ah,function()n.tx(function()w.gainCraft(c,8,0)dn(D(12,k(2,(h.routeSteps(ah)or 3))),'ride',ah,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b('–ñ»∆yoCˇ¡Ùd'),function()
if a.Week.spend(60)then c.energy=k(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[38]=function(o,a,h,B,k,t)
return function(f)local g=h.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local eb=o.old[f]
if eb then
local u=o.base(f)/B(t((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=t(eb*u)local x=a.Mayor
if x and o.mayorCid==f and x.debt>0 and not x.debtWk then x.debt=t(x.debt*u);x.debtWk=k(1,t(x.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=t(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=B(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[39]=function(o,a,h,k,t)
return function(f)
local g=h.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bD=o.ensureCityGov(f)local cJ=o.base(f)local eB=bD>14 and k(0.55,1.0-(bD-14)*0.06)or(bD<8 and 1.10 or 1.0)local bz=t(cJ*(bD/10.0)*eB)
local i=g.d or{care=5,clean=5,safe=5}local bn=t(cJ*0.74+(i.care+i.clean+i.safe)*(cJ*0.012))if a.Mayor then bn=a.Mayor.spending(f)end
local at=a.Town and a.Town.revenue(f)or 0
if at>0 then bz=bz+at else bn=bn-at end
return bz,bn,(bz-bn)end
end,
[40]=function(w,al,o,a,h,B,J,k,D,t)
return function(f)
local c=a.person;local g=h.Cities()[f]if not c or not g then return 0,50 end
local ch=o.getFame(f)local e8=((c.edu or 1)-1)*5
local eT=(c.stats and c.stats[5]or 5)*2
local fp=J(w.craftLevel(c,16)*0.28)local fZ=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local cY=0
for T,j in ipairs(al.contacts)do if j.cid==f and(j.trust or 0)>=50 then cY=cY+1 end end
local d1=B(t(ch*0.4+e8+eT+fp+D(5,cY)*3+fZ),5,96)local d2=B(g.support or 52,42,74)
return t(d1*100/k(1,d1+d2)),d2
end
end,
[41]=function(n,w,b,o,a,J,k)
return function(f)local c=a.person
if(a.elapsed or 0)==o.lastSpeechDay then
return false,b('€ﬁCƒDÚœ~ ‚Äî*z~MCsO!')
end
if c.energy<10 then return false,b('¯ﬂ10Õ~HDAPDU')end
return n.tx(function()if not a.Week.spend(120)then return false,a.err end
o.lastSpeechDay=a.elapsed or 0
c.energy=k(0,c.energy-10)local a0=4+J((c.stats and c.stats[5]or 5)*0.6)
w.gainCraft(c,16,2)local dg=o.addFame(f,a0)o.lastActionMsg=b('€DZA∆ˇ! –ò√]Df')..dg..'/100.'a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[42]=function(n,w,b,o,a,h)
return function(f)
local c=a.person;local g=h.Cities()[f]local R=18+(g and g.class or 1)*8
if c.cash<R then return false,b('¯ ')..a.dollars(R)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b('–õDVAˇ¡P[ ‚ÄîW+ˆˇ*ÙL’*≈@.')end
return n.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-R
local dg=o.addFame(f,12)w.gainCraft(c,16,3)o.lastActionMsg=b('¿+ƒiŒCDQA‹N! –ò√]Df')..dg..'/100.'
a.log(b('¿'),o.lastActionMsg)return true
end)end
end,
[43]=function(n,b,o,a,h,B,aM)
return function(f,cE)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b('¯U XÕ ÁŒhQ√Q (2/4)')end
if not cE and o.getFame(f)<25 then return false,b('¯∆√]DI‹eCX 25/100')end
if o.mayorCid>0 then return false,b('ı  —ç.')end
if not cE and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b('˜+ˆˇCƒiÙL’ ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(' .')end
if not cE and c.cash<25 then return false,b('–òOSŒP] $25')end
return n.tx(function()if not cE then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cB=o.pollSupport(f)local gk=aM(f*43,(a.elapsed or 0)+811,11)-6
local ci=B(cB+gk,8,94)if ci>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=B(ci+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('–ú—ç . ')..h.title(g)o.lastActionMsg=b('¿˙–ë–ï˝–ê ('..ci..'%)! ı  –ú—ç . '..h.title(g)..'!')
a.log(b('ı'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b('¯ '..ci..'% ( 51%). –£ !')a.log(b('ı'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[44]=function(n,b,o,a,B)
return function(f,cb)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b('¯J⁄ËUˆRCˇCOB@U.')end
local ec=o.cityTax[f]local df=B(ec+cb,4,20)if df==ec then return false end
return n.tx(function()o.cityTax[f]=df
o.lastDecree.tax=a.elapsed or 0
local eD=cb>0 and(-cb*2)or(-cb)o.changeApproval(f,eD)
o.lastActionMsg=b('–ì  ¡: '..df..'% ( '..o.approval[f]..'%).')a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[45]=function(n,_,b,o,a,h,D)
return function(f,aw)local g=h.Cities()[f]if o.mayorCid~=f or not g then return false end
local T,b4=o.ensureCityGov(f)local R=o.big(f,aw=='care'and 220 or aw=='edu'and 250 or 190)if b4<R then
return false,b('ı      ( '..a.dollars(R)..',  '..a.dollars(b4)..')!')end
if(a.elapsed or 0)-(o.lastDecree[aw]or-99)<14 then
return false,b('–†XﬁC‘G¯VCOKUC‚ÄîÙL’@C+S.')end
return n.tx(function()o.treasury[f]=b4-R
o.lastDecree[aw]=a.elapsed or 0
local q=o.acts[f]or{};o.acts[f]=q
local cP=q[aw]and q[aw][1]or 0
q[aw]={D(4,cP+2),26}_.refresh()local i,dl=g.d,aw=='care'and 5 or aw=='clean'and 4 or aw=='safe'and-2 or 6
o.changeApproval(f,dl)local gv=aw=='care'and b('–ëÁ&˘f+˘oB')..i.care..'/10'
or aw=='clean'and b('ı~BAiTfDXB')..i.clean..'/10'or aw=='safe'and b('¿Q≈Ÿf’d]DI')..i.safe..'/10'or b('–®Yq&ÒMNrZAU')o.lastActionMsg=gv..' ¬∑ -'..a.dollars(R)..b(' ÓŒ„ ~yUC')..(dl>0 and'+'or'')..dl..'%'
a.log(b('–ú—ç'),o.lastActionMsg)return true
end)end
end,
[46]=function(n,_,b,o,a,h,k)
return function()
local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c5=(o.mayorCid==f)local cl=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c5 and n.screens.mayor_office then a.screen='mayor_office';return end
local ch=o.getFame(f)local ei=o.pollSupport(f)a.header(c5 and b('˛oNË—çO')or b('–†'),h.title(g))local e=72
if c5 or cl then
local bD,b4,eE=o.ensureCityGov(f)local bz,bn,ea=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b('˛ ')..a.dollars(b4)..b('„ B+Sˆ ')..(ea>=0 and'+'or'')..a.dollars(ea),444,20)
a.text(16,e+38,b(' ')..a.dollars(bz)..b(' ¬∑  ')..a.dollars(bn)..b('„RJ⁄ ')..bD..'%',444,17)a.bar(e+64,b('˙'),eE,100)a.text(16,e+104,b('–ú˘ ')..g.d.care..b('„ –ßDXB')..g.d.clean..b('„ –ë’d]DI')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b('–ú—ç: ').._.mayor(g),444,20)a.text(16,e+36,b('–ëˆNP«“ÁEX≈&AOAA—ç.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,ch<0 and b('˝=W‡ ')or b('ı ˆ'),math.abs(ch),100)a.bar(e+40,b('–ìY”BBd'),ei,100)
e=e+84
a.btn(8,e,464,58,b('€D÷∆ˇA¬∑ 2ÙF10WZ'),function()local A,x=o.giveSpeech(f);a.err=not A and x or nil
end)a.btn(8,e+66,464,58,b('–õDVAANB¬∑ $')..(18+g.class*8)..b(' ¬∑ +12 '),function()
local A,x=o.runCampaignAds(f);a.err=not A and x or nil
end)local bL=a.Mayor and a.Mayor.camp
if bL and bL.cid==f then
a.bold(16,e+136,b('€ TQG˝EY”V&@f')..k(0,bL.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b('€DFQCŸDVFMCQV.'),448,17)else
a.btn(8,e+132,464,58,b('€o‘[PË—çÂ„ J⁄ ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b('€o‘[PË—çÂ?'),b('˛j& ¡ 4R+SF@UIƒeREI‹eG˜d Bd ÈYE')..ei..b('%FÔU 51%G¿AK+Cƒ ·MCŒˆˆ OX.'),function()
local A,x=a.Mayor.nominate(f);a.err=not A and x or nil
end,b('€o‘['))end)end
if not cl then a.btn(8,e+198,228,52,b('ı'),function()a.open('jobs',3)end)end
a.btn(cl and 8 or 244,e+198,cl and 464 or 228,52,b('¿ÊLV»e'),function()a.Purse.go('gift')end)
if not(bL and bL.cid==f)then
local X=e+256
a.bold(16,X,b('–ßwÔﬂTQ'),448,18);X=X+25
for T,j in ipairs(a.Mayor.checks(f))do if X<664 then a.text(16,X,(j[2]and'+ 'or'- ')..j[1],448,17);X=X+22 end end
end
a.bottom(a.go('place'))
end
end,
[47]=function(a,h)
return function()local O={}local bR,bS=h.xy(a.hero)for f,j in ipairs(h.Cities())do
if not j.ghost and j.services and j.services[3]and j.services[3].open>0 then
local bd,an=h.xy(j.cells[1])local aJ=math.abs(bR-bd)+math.abs(bS-an)local bo=h.routeSteps(j.cells[1])local R=h.routeCost(j.cells[1])O[#O+1]={cid=f,city=j,dist=aJ,steps=bo,cost=R,hex=j.cells[1]}end
end
table.sort(O,function(q,I)return(q.cost or 9999)<(I.cost or 9999)end)
return O
end
end,
[48]=function(n,s,w,al,b,a)
return function(f)local c=a.person;local v,V=s.localClinicState(f)if v~='open'then return false,V end
local bu=6+(c.illness or 0)*4
if c.cash<bu then return false,b('¿¡  ')..a.dollars(bu)end
if s.visitDay==a.elapsed then return false,b('ıOPdWœ~ﬁCXS.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()s.visitDay=a.elapsed
c.cash=c.cash-bu
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
w.heal(c,12)s.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}al.record(f,'clinic',b('˙ $')..bu,b('˘'),true)return true
end)end
end,
[49]=function(n,s,w,b,a)
return function(f)local c=a.person;local v,V=s.localClinicState(f)if v~='open'then return false,V end
if(a.elapsed or 0)-s.charityDay<7 then return false,b('–ëÃQŒ*z¡ ‚Äî OPR+Sˆ.')end
if not a.Week.spend(300)then return false,a.err end
return n.tx(function()s.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
w.heal(c,5)s.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[50]=function(b,a,h)
return function(f,fj)local c=a.person;local g=h.Cities()[f]if not g or g.ghost then return nil end
local aL=fj or((c and c.edu or 1)+1)if aL>4 then return nil end
if aL==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b('ıL YB(Q√Q)'),classes=8,fee=18}end
elseif aL==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b('–†tÃU]CZˇC/ ˛Y+'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b('ÏŒh&À (EK)'),classes=14,fee=46}end
elseif aL==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b('–ì”ÍDUŒh–£&ÒMN (ı–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b('˝D◊˘uŒhı–£–ó (–òLN)'),classes=20,fee=85}
end
end
return nil
end
end,
[51]=function(_,s,a,h,k)
return function(fO)local O={}local bR,bS=h.xy(a.hero)local e_=h.S(a.hero)for f,j in ipairs(h.Cities())do
if f~=e_ and not j.ghost then
local ab=s.availableCourse(f,fO)if ab then
local bd,an=h.xy(j.cells[1])
local dR=math.abs(bR-bd)+math.abs(bS-an)local bo=h.routeSteps(j.cells[1])local R=h.routeCost(j.cells[1])local cj=(j.services and j.services[2]and j.services[2].open>0)and true or false
local aG=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(j))or 8
local ao=_ and _.econState and _.econState(j)O[#O+1]={cid=f,city=j,hex=j.cells[1],distKm=k(5,dR*5),steps=bo,sortKey=(R or(dR*12))-(cj and 8 or 0),crs=ab,hasUni=cj,wkRent=aG,econTag=ao and ao.tag or'',}end
end
end
table.sort(O,function(q,I)return q.sortKey<I.sortKey end)return O
end
end,
[52]=function(n,s,b,a,h,k)
return function(ab,b1)local c=a.person
if not ab or s.course then return false end
if b1 then
if not(a.Jobs and a.Jobs.current)then return false,b('¯U OX~QS')end
elseif c.cash<ab.fee then
return false,b('¯ﬂBÀ ')..a.dollars(ab.fee)end
return n.tx(function()if not b1 then c.cash=c.cash-ab.fee end
local fz=k(0,(c.stats and c.stats[4]or 5)-5)local fT=k(4,ab.classes-fz)
s.course={targetEdu=ab.targetEdu,cid=h.S(a.hero)or 1,name=ab.name,classesNeed=fT,classesDone=0,missed=0,sponsored=b1 and true or false,bondWeeks=b1 and 8 or 0,fee=ab.fee,}if b1 then s.bond={weeks=8,fee=ab.fee}end
return true
end)end
end,
[53]=function(n,a,k,D,bA)
return function(W,a9)local c=a.person
if W then a9=D(a9,bA((W.principal or 0)+(W.accruedInt or 0)))end
if not W or not c or a9<=0 or c.cash<math.ceil(a9)then return false end
return n.tx(function()local eR=math.ceil(a9)c.cash=c.cash-eR
local ef=D(W.accruedInt or 0,a9)
W.accruedInt=bA((W.accruedInt or 0)-ef)local f_=bA(a9-ef)W.principal=k(0,bA(W.principal-f_))W.stage=0
W.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[54]=function(s,a,J,k)
return function()local bT=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bT=bT+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bT=bT+k(0,d.lastProfit or 0)end end
local am=J(bT*8/10)*10
for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then am=am+J(a.Biz.liquidationValue(d)/20)*10 end end
for T,ax in ipairs(s.loans)do if ax.kind=='biz'then am=am-ax.principal end end
am=k(0,J(am/10)*10)if a.person.traits and a.person.traits.record then am=J(am/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then am=k(1000,am)end
return am
end
end,
[55]=function(s,a,h,k)
return function(R,eO)local at,ac,bp=s.finance(R)local c=a.person
if not at or c.cash<at then return false,bp end
c.cash=c.cash+ac
local A,ai=eO()if not A then c.cash=c.cash-ac;return false,ai end
local C=1
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for T,ax in ipairs(s.loans)do C=k(C,ax.id+1)end
s.loans[#s.loans+1]={id=C,country=h.C(a.hero),principal=ac*1.0,rate=0.08,accruedInt=0.0,weeklyPay=bp,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,ai
end
end,
[56]=function(n,s,b,a,h,J,k,bA)
return function(dk,f8,gt,af,fs)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if not c or not f or not g or g.ghost then return false,b('¯UÕ◊/TB‹e')end
local dY=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fr=a.Items and next(a.Items.ownedHome)~=nil
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for T,ax in ipairs(s.loans)do
if ax.kind==(af or'general')then return false,b('–¢h+MﬁPdﬁC√G˜=JBKdMCœ.')end
end
if af=='student'then
if not fs and not dY then
return false,b('˝     (   60+)  ')
end
elseif not dY and not fr then
return false,b('–ë◊“NrÒ¡Œ@~ ZA^PWyDU]D')end
if af~='student'and af~='family'and dk>s.creditLimit()then
return false,b('–ë◊‹XV@»…ÁC')..a.dollars(s.creditLimit())
end
return n.tx(function()local C=1
for T,ax in ipairs(s.loans)do C=k(C,ax.id+1)end
local W={id=C,country=g.country,principal=bA(dk),rate=f8,accruedInt=0.0,weeklyPay=gt,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=af or'general',
}s.loans[#s.loans+1]=W
c.cash=c.cash+J(dk)return true,W
end)end
end,
[57]=function(n,s,al,b,a,h,B,k)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b('¯ﬂXÕ 20Õ~HD.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()c.energy=c.energy-10
local a0=12+g.class*8
local bM=s.arrestChance(g,20)local E=a.rollHero(100)if E<=bM then
s.openCase(f,b('˛'),a0*2,14,3)for T,j in ipairs(al.contacts)do if j.cid==f then j.trust=k(0,j.trust-18)end end
return false,b('ÏL&! ¯=UE]COOSDEL’ 3@.')else
c.cash=c.cash+a0
c.stress=B((c.stress or 0)+8,0,100)return true,b('–£ $')..a0
end
end)end
end,
[58]=function(w,al,b,a,J,k)
return function()local c=a.person
local O={}local c0,ag=0,nil
c0=a.Items and#a.Items.allProps()or 0
for T,j in ipairs(al.contacts)do if not ag or(j.trust or 0)>ag.trust then ag=j end end
O[#O+1]=b('¿HME f')..J((a.elapsed or 0)/365)..b(' . ')..((a.elapsed or 0)%365)..b('@G–¢≈VhDf')..(c.weeksExp or 0)..b(' .')
O[#O+1]=b('˙DJ”f')..a.dollars(c.cash)..(c0>0 and(b('F^Vf')..c0)or'')..((a.Biz and#a.Biz.firms>0)and(b('F+z«f')..#a.Biz.firms)or'')..'.'local b2,co=0,0
for u,r in pairs(c.crafts or{})do if r>co then b2,co=u,r end end
if co>0 then O[#O+1]=b('–õCtÃf')..w.craftName(b2)..' '..co..'/100.'end
if ag and ag.trust>=30 then O[#O+1]=b('¿^MqÀNf')..ag.name..'.'end
if a.Past then
local bJ={}for K=2,#a.Past.life do local ai=a.Past.life[K];if ai[4]then bJ[#bJ+1]=ai[2]..': '..ai[3]end end
for K=k(1,#bJ-2),#bJ do O[#O+1]=bJ[K]end
end
if a.Story and a.Story.epitaphLine then local P=a.Story.epitaphLine();if P then O[#O+1]=P end end
return O
end
end,
[59]=function(n,s,w,b,a,h,k)
return function()local c=a.person;local f=h.S(a.hero)a.header(b('–ì '),b('–ó ')..c.health..'/100 ¬∑ '..w.illName(c.illness)..(s.recovery and(b('„ÎKOÀ ˇ¡ ')..s.recovery.daysLeft..b(' .'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b('¿o«Iÿ¡ TDE(√I')..c.meds..')',function()n.tx(function()c.meds=c.meds-1;c.illness=k(0,c.illness-1);w.heal(c,6)end)end)e=e+64
end
if f then
local v,V=s.localClinicState(f)a.bold(16,e+4,h.title(h.Cities()[f])..': '..V,448,18)e=e+34
if v=='open'then
local bu=6+(c.illness or 0)*4
a.btn(8,e,228,60,b('˛PO„ 2Ù„ $')..bu,function()local A,x=s.visitClinic(f);a.err=A and b('ıO ”XSPdq==Z UÛ')or x
end)a.btn(244,e,228,60,b('–ëÃQ= L+I¬∑ 5Ù'),function()local A,x=s.charityVisit(f);a.err=A and b('ıd*oAÃQ]G¿OÌK¡Ë+UÛ')or x
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b('˝≈CÁ&˘ ^'),448,18)e=e+36
local cn=s.findNearestClinics()local ac=0
for T,N in ipairs(cn)do
if N.cid~=f and ac<4 and e+76<=684 then
ac=ac+1
local fb=N.cost and w.stepEnergy(c,N.cost)or 999
local cR=(c.illness or 0)>=2 or c.health<=35 or fb>c.energy
a.card(8,e,464,72)a.bold(16,e+8,h.title(N.city),310,19)a.text(16,e+38,(N.steps and(b('^FVf')..N.steps)or b('ÁEOK^'))..(cR and b('„*^ d]')or''),316,17)
a.btn(334,e+10,130,52,cR and b('–ë')or b('–ú'),function()a.sel=N.hex
if cR and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if ac==0 then a.text(16,e,b('˝≈ XÂÕÁ&˘RC√].'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[60]=function(n,s,w,al,b,a,h,J,fq,k,D,f1)
return function(cw)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if f and g and g.ghost then f=nil end
a.header(cw==1 and b('–£¡')or cw==2 and b('–ë')or b('˜qsu'),f and h.title(g)or nil)
if cw==1 then
local fS=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,b('˙OV&f')..fS[c.edu or 1]..' ('..(c.edu or 1)..b('  4) ¬∑  ')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if s.course then
local j=s.course
local bK=h.Cities()[j.cid]local en=(f==j.cid)a.bold(16,e,j.name..(bK and(' ¬∑ '..h.title(bK))or''),448,19)a.bar(e+30,b('–ó'),j.classesDone,j.classesNeed)e=a.wrap(en and b('¿Â ‘*Ei&TF+jqNÒjPHFÃAƒP‹eCA√I14Õ~HDG¿HˇUf')..j.missed..'.'
or b('€ﬁÚ‹eB¡:*Â*HTˆ[G¿HˇUf')..j.missed..'.',e+72,444,24)+8
if en then
a.btn(8,e,464,58,b('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if s.lastSelfStudyDay==a.elapsed then a.err=b('˜œ~PﬁCs&Jp.');return end
if c.energy<24 then a.err=b('¯ﬂXÕ 24Õ~HD.');return end
if not a.Week.spend(120)then return end
s.lastSelfStudyDay=a.elapsed or 0
c.energy=k(0,c.energy-16)j.classesDone=j.classesDone+1
if j.classesDone>=j.classesNeed then fq(j)end
end)elseif f and s.availableCourse(f,j.targetEdu)then
a.btn(8,e,464,58,b('¿L√pIˆB¬∑ $12'),function()
if c.cash<12 then a.err=b('¯ $12.');return end
n.tx(function()c.cash=c.cash-12;j.cid=f end)end)elseif bK then
a.btn(8,e,464,58,b('¿‘IyO]f')..h.title(bK),function()a.sel=bK.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b('–ëH÷¡'),function()a.confirm(b('–ëH÷¡?'),b('¿HUŒCs«qQBBÀ*H‘.'),function()n.tx(function()s.course=nil end)end,b('–ë'))
end)if s.bond then a.wrap(b('˛ QZ OX~QSfXOX»ˇ¡ ')..s.bond.weeks..b('R+.F=CÒ‘IDIQ.'),e+134,444,24)end
elseif(c.edu or 1)>=4 then
e=a.wrap(b('€CyOV&CKUGıj XÂË√BOFˆzDVF¡Œq◊H.'),e,444,26)+10
if f and g.services and g.services[2]and g.services[2].open>0 then
a.btn(8,e,464,60,b('¿OÀ*A&ÒMNC¬∑ $35F3ÙF16WZ'),function()if s.lastSelfStudyDay==a.elapsed then a.err=b('¯Bœ~ QMR.');return end
if c.cash<35 or c.energy<20 then a.err=b('¯ﬂ$35q20Õ~HD.');return end
if not a.Week.spend(180)then return end
s.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
w.gainCraft(c,13,5);w.gainCraft(c,14,3)end)end
else
local aL=(c.edu or 1)+1
local ab=f and s.availableCourse(f,aL)if ab then
a.bold(16,e,ab.name,448,20)e=a.wrap(b('–ó: ')..ab.classes..b(',   ,   . –ú ˇ  . ¿   +1.'),e+30,444,24)+8
a.btn(8,e,464,60,b('ÏpQ[qQ÷¬∑ $')..ab.fee,function()local A,x=s.enroll(ab,false);a.err=not A and x or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b('¿DIQM OX~QSI¬∑ 8R+SID'),function()
local A,x=s.enroll(ab,true);a.err=not A and x or nil
end)e=e+68
end
elseif f then
e=a.wrap((aL==4 and b('–£&ÒMN')or aL==3 and b('–£ˇ')or b('–®'))..b('  .'),e,444,26)+4
end
local cu=s.findNearestSchools(ab and 4 or aL)if not(ab and aL==4)and#cu>0 then
a.bold(16,e+6,ab and b('–ìC√I&ÒMN:')or b('–ëŸCeÍFCQ:'),448,18)
e=e+34
for K=1,D(4,#cu)do
if e+72<=772 then
local P=cu[K]a.card(8,e,464,70)a.bold(16,e+8,h.title(P.city)..' ¬∑ ~'..P.distKm..b(' '),320,19)a.text(16,e+38,b(' $')..P.crs.fee..b('„›^QB$')..P.wkRent..b('/ ¬∑ ')..P.econTag,320,17)
a.btn(340,e+9,124,52,b('–ú'),function()a.sel=P.hex;a.screen='trip'end)e=e+78
end
end
elseif not ab and#cu==0 then
a.wrap(b('¯CKŸ·A—ç^RCQGÏMCKfY XÂ ˆ[qsÂ ˆ[.'),e+8,444,24)
end
end
elseif cw==2 then
local e=74
local dF=false
for T,W in ipairs(s.loans)do
if W.principal>0 and e<480 then
dF=true
local b3=W.principal+W.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(W.kind=='family'and b('˜tŒ@Y')or W.kind=='student'and b('–£ ¡')or W.kind=='biz'and b('˛+MÎS')or b('˛'))..' ¬∑ '..(b3<10000 and string.format('$%.2f',b3)or a.dollars(math.ceil(b3))),444,20)
local gj=({[0]=b('QAWH'),b('‰HT'),b('eCpE◊T'),b('L&C JV◊'),b(' ')})[D(4,W.stage or 0)]a.text(16,e+34,f1(W.rate)..b('P‹~„ ')..a.money(W.weeklyPay)..b('/ ¬∑ ')..gj,444,17)
a.btn(14,e+60,224,46,b('ı ')..a.money(k(25,W.weeklyPay*4)),function()if not s.payLoan(W,k(25,W.weeklyPay*4))then a.err=b('¯CQN@Uœ.')end
end)a.btn(242,e+60,224,46,b('ÏÂIÃ'),function()
if not s.payLoan(W,b3)then a.err=b('¯ ')..a.dollars(math.ceil(b3))end
end)e=e+120
end
end
if not dF then a.text(16,e+4,b('˛+MVﬁPdRN.'),448,18);e=e+32 end
if f then
local am=s.creditLimit()e=a.wrap(am>0 and b('–ë◊‹XV@»E')..a.dollars(am)..b('r 10,4%P‹~.')
or b('–ë’ OXFSBZA^B◊@¡“ÁEŒhs¡.'),e+4,444,24)+8
local F=8
local function dm(ac)local P=10;while ac/P>=100 do P=P*10 end;return J(ac/P)*P end
for T,H in ipairs(am>4000 and{dm(am/4),dm(am/2),dm(am)}or{100,400,1000})do
if H<=am then
a.btn(F,e,149,60,a.money(H),function()local bp=math.ceil(H*(H>4000 and 0.01 or 0.025))a.confirm(b('ı«I+M ')..a.dollars(H)..'?',b('¿¡ ')..a.dollars(bp)..b('PR+SˆF10,4%‹~VG¿”C¡*HHÕ◊ﬁL NÙNÒIJV◊.'),function()
local A,x=s.takeLoan(H,0.104,bp,'general',false);a.err=not A and x or nil
end,b('ı'))end)F=F+157
end
end
if F>8 then e=e+70 end
a.btn(8,e,464,60,b('–£Œhs¡ $120„ 7,5%„ $8PR+Sˆ'),function()
local a_=false
for T,j in ipairs(al.contacts)do if(j.trust or 0)>=60 then a_=true end end
local A,x=s.takeLoan(120,0.075,8,'student',a_);a.err=not A and x or nil
end)else
a.text(16,e+8,b('–ë◊ √IÁE‹eÛ'),448,18)end
else
local cm=s.countryLaw(h.C(a.hero))local e=76
a.btn(284,68,188,44,b('˛~ DOŒ'),a.go('law_code'))a.bold(16,e,h.title(h.Countries()[h.C(a.hero)]or{})or'',260,20)e=a.wrap((cm.betRule==0 and b('˜AOUG')or cm.betRule==1 and b('˜AÁEEŸ˘UG')or b('˜AsˇUG'))
..(cm.debtArrest and b('–óBYA⁄‘r÷∆+SˆG')or b('–óBYA…ˆG'))..(cm.courtIndep>=7 and b('˜RspFÿQÙDEK⁄N.')or b('˜ spF∆ÿQB=ËJ.')),e+38,444,24)+10
if s.legalCase then
local fB=s.legalCase
e=a.Code.card(fB,e)end
if f then
a.btn(8,e,464,60,b('–¢¡ '),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[61]=function(s,w,b,a)
return function()local c=a.person
if not c then a.screen='start';return end
a.header(b('–ñIÈuU'))a.bold(16,92,c.name,448,30)a.text(16,134,w.birthYear(c)..'‚Äì'..a.year,448,22)local e=a.wrap((s.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,e,466,e);e=e+10
for T,P in ipairs(s.lifeSummary())do e=a.wrap(P,e,444,26)+8 end
local d6=w.bioLines(c)local d0=a.Family and#a.Family.next()or 0
for K=1,#d6 do if e<(d0>0 and 420 or 500)then e=a.wrap(d6[K],e,444,22,2)+6 end end
if d0>0 then a.btn(8,496,464,64,b('¿HYMfwJ?'),a.go('heir'))end
a.btn(8,568,464,64,b('¯»Vˆ '),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,228,58,b('ı '),a.go('obit'))a.btn(244,640,228,58,b('–óJÕ⁄O—Ñ'),function()a.inGame=false;a.open('roster',3)end)
a.btn(8,706,464,58,b('¯B‡Œh—çO'),function()a.inGame=false;a.screen='start'end)end
end,
[62]=function(l,b,h,D)
return function(f,ae)local j=h.Cities()[f]if not j or j.ghost then return false,nil end
local I=l.branchDef(ae)if j.now>0 and j.items then
for u=1,D(3,#j.items)do
local a_=j.items[u]if I[9][a_]then return true,h.goods(a_)end
end
end
local N=j.cells[1]
if ae==1 and h.oreAt(N)then return true,b('–ú√= ≈Í/NJ')end
if ae==2 and(h.B(N)==3 or h.farmAt(N))then return true,b('–ú√ŒCÀÂqK')end
if ae==3 and h.B(N)==1 then return true,b('–ú√= ÃZT')end
if ae==4 and(h.farmAt(N)or h.B(N)==2)then return true,b('–ú√ŒC—ÑL')end
return false,nil
end
end,
[63]=function(l,h)
return function(f,ae)local fG,fF=l.cityProducesBranch(f,ae)local dI,dJ,cK=nil,nil,999
local dK=h.Cities()[f]if dK then
local dz,dB=h.xy(dK.cells[1])for dd,ct in ipairs(h.Cities())do
if dd~=f and not ct.ghost then
local A,fo=l.cityProducesBranch(dd,ae)if A then
local dA,dC=h.xy(ct.cells[1])local i=math.abs(dz-dA)+math.abs(dB-dC)
if i<cK then cK,dI,dJ=i,dd,fo end
end
end
end
end
return{localOk=fG,localGood=fF,neighborCid=dI,neighborGood=dJ,neighborDist=cK}end
end,
[64]=function(l,aA,b,aH,dD,a,h,k,t)
return function(d)local i=aA[d.fmt]or aA[1]if d.illegal then return d.unitCost,d.delivery,b('–¢UƒCTJ')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b('–ë ')end
local cs=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][6]or 1.0
local ay=l.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if ay.localOk then
return k(1,t(i[7]*0.75*cs*10)/10),0,b('–ú√]C¡ (-25%)')else
return k(1,t(i[7]*1.12*cs*10)/10),d.delivery,b('¿ˇ (+12%)')end
else
if ay.neighborCid then
local ct=h.Cities()[ay.neighborCid]
local ft=a.Transit and#a.Transit.vehicles>0
local e1=ft and k(2,t(ay.neighborDist*0.6*dD[d.fmt]))or k(5,t(ay.neighborDist*1.3*dD[d.fmt]))return k(1,t(i[7]*0.72*cs*10)/10),e1,b('Ïÿ ‹G')..h.title(ct)
else
return k(1,t(i[7]*1.08*cs*10)/10),d.delivery,b('˝ ')end
end
end
end,
[65]=function(n,l,aA,b,a,h,B,k,t)
return function(f,au,fy,e0,fk,cL)
local c=a.person;local g=h.Cities()[f];local i=aA[au]if not c or not g or g.ghost or not i then return false,b('¯+·]')end
local d3=fy or 0
local dv=i[4]+d3
if c.cash<dv then return false,b('¯ ')..a.dollars(dv)end
local eP=h.Countries()[g.country].rate or 5
local c3=i[13]and not fk
local ae=cL or l.chosenBranch or 1
return n.tx(function()c.cash=c.cash-dv
local C=l.nextId;l.nextId=l.nextId+1
local ay=l.scanSupplyChain(f,ae)
local eL=cL==nil and 0 or((not ay.localOk and ay.neighborCid)and 2 or 1)local bW=e0 or((c3 or au==9 or au<=2)and b(i[2],i[3])or(b(i[2],i[3])..' ¬∑ '..l.branchName(ae)))local d={id=C,cid=f,fmt=au,prof=ae,name=bW,cash=d3,stock=0,
unitCost=i[7],sellPrice=i[8],priceMode=2,supplyMode=eL,rent=i[9],delivery=i[10],upkeep=i[11],taxPct=c3 and 0 or B(t(eP*0.25),3,12),workers=cL==nil and i[12]or k(1,i[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=l.start(au),conserved=false,cond=9,level=1,illegal=c3,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}l.firms[#l.firms+1]=d
l.selIdx=#l.firms
if a.log then a.log(b('˝'),b('˙: '..bW..'  . '..h.title(g)..'.'))end
return true,d
end)end
end,
[66]=function(n,l,_,aA,ex,b,a,h,k,t)
return function(f,u,bE,eF)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b('˙—äR+·U')end
for T,cV in ipairs(l.firms)do
if cV.cid==f and cV.acqK==u and cV.acqU==bE then return false,b('–£Cz=MPj')end
end
local T,T,T,dO,eW=_.company(g,u,bE)local au=u==13 and 5 or 2
local i=aA[au]local cH=eF or t(i[4]*(eW and 0.55 or 1.15)*k(2,dO)/8)if c.cash<cH then return false,b('Ï‰U= ˘Uf')..a.dollars(cH)end
local dQ=(u==13 and g.items and ex[g.items[1]])or l.chosenBranch or 1
return n.tx(function()c.cash=c.cash-cH
local C=l.nextId;l.nextId=l.nextId+1
local bW=u==13 and(b('–ó ˚')..h.product(g,1)..'¬ª')or select(2,_.shopProfile(g,bE))
local d={id=C,cid=f,fmt=au,prof=dQ,name=bW,cash=l.start(au),stock=t(i[5]*i[6]*0.3),unitCost=i[7],sellPrice=i[8],priceMode=2,supplyMode=1,rent=0,delivery=i[10],upkeep=i[11],taxPct=5,workers=i[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=l.start(au),conserved=false,cond=k(3,dO),level=1,illegal=false,acqK=u,acqU=bE,lastSales=0,lastProfit=0,lastEvent='',}l.firms[#l.firms+1]=d
l.selIdx=#l.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b('¿ÀÌS'),b('˛ ˚'..bW..'¸ (: '..l.branchName(dQ)..').'))end
return true,d
end)end
end,
[67]=function(n,l,b,a,ba,D)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b('¿+z«CsÂ')end
if(d.level or 1)>=5 then return false,b('ıC˘BAŸ&ACXÂ (–£.5)!')end
local R=l.upgradeCost(d)
if c.cash<R then return false,b('¯ﬂ›SC')..a.dollars(R)end
local fU=l.nextWorkshopProduct(d)return n.tx(function()c.cash=c.cash-R
if ba(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=D(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b('˙ –¶ ‚Ññ'..d.level..': '..fU..'!')or b('–† ˇ (–£.'..d.level..')!')if a.log then a.log(b('–†'),d.name..' ‚Äî '..d.lastEvent)end
return true
end)end
end,
[68]=function(n,l,b,a,B,k)
return function(ck)local d=l.firms[ck];local c=a.person
if not d or not c then return false end
local bk=l.liquidationValue(d)return n.tx(function()c.cash=c.cash+bk
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b('¿HÍBS'),b('–ó   ˚'..d.name..'¸ ( +$'..bk..').'))end
table.remove(l.firms,ck)l.selIdx=B(l.selIdx,1,k(1,#l.firms))
return true,bk
end)end
end,
[69]=function(l,aH,a,eN,ba,t)
return function(d,aj)if a.jailed and a.jailed()then return false end
if l.pendingEvent or d.illegal or l.retail(d)or d.conserved then return false end
local fM=(d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][9]or 1.0
local bM=t(14*fM*(ba(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bM then return false end
local af=a.rollHero(3)l.pendingEvent=eN(d,af)l.pendingEvent.kind=af
if aj then aj.stopReason=l.pendingEvent.title end
return true
end
end,
[70]=function(n,l,b,a,k)
return function(d,af)local m=l.size(d)local c=a.person
if af==1 then
return{firmId=d.id,title=b('–ß¿P ˘„ –¢OB D◊T!'),desc=b('¯  ˚'..d.name..'¸ ˆ     ! –¶ ,    :'),opts={{b('˙ ,     (-$'.. 85*m..')'),function()
n.tx(function()l.payFrom(d,85*m)d.lastEvent=b('˙‡UEUCOœEAsˇMBD◊V')a.log(b('–ß¿Îs~'),d.name..': '..d.lastEvent)l.pendingEvent=nil
end)end},{b('˜     (-$'.. 15*m..',  !)'),function()
n.tx(function()l.payFrom(d,15*m);d.cond=k(1,d.cond-1)d.lastEvent=b('–¶Pˇ¡ XÓ^rIOU^!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(d.cid,b('¯≈UCOŒ“≈Í'),180*m,14,4)
end
a.log(b('˜'),d.name..b('fJyB o˘ˆrCO“T!'))l.pendingEvent=nil
end)end},}}elseif af==2 then
return{firmId=d.id,title=b('–ß¿„ ıO&C ˘!'),
desc=b('¯   ˚'..d.name..'¸  ! ˙   :'),opts={{b('ı    ˇ (-$'.. 70*m..',  )'),function()
n.tx(function()l.payFrom(d,70*m)d.lastEvent=b('¿  , ˘ ¡ (-$'.. 70*m..')')a.log(b('¿'),d.name..': '..d.lastEvent)l.pendingEvent=nil
end)end},{b('–¢÷j ($0„WiMW¡qKDOÍˆ D◊)'),function()
n.tx(function()d.stock=0;d.cond=k(1,d.cond-3)d.lastEvent=b('˜iSW‡WFD◊AyiSA(-3W·.)!')a.log(b('¿'),d.name..': '..d.lastEvent)l.pendingEvent=nil
end)end},}}else
return{firmId=d.id,title=b('˛u—ÑŸ„ –£HBDAO'),desc=b('˜ ˚'..d.name..'¸ ˆ   $'.. 40*m..'  ¡ ,   :'),
opts={{b('ı ˆ  (-$'.. 40*m..',  +20%)'),function()n.tx(function()l.payFrom(d,40*m);d.boost=1
d.lastEvent=b('¿tP‡UB‚ÄîÕzBLƒKZB◊!')
l.pendingEvent=nil
end)end},{b('–ñ¡DEXÓ»(‰Dh˘B∆+Sˆ!)'),function()n.tx(function()d.idle=1
d.lastEvent=b('–¶*HDMR+Sˆ -BsDV!')
a.log(b('˜'),d.name..': '..d.lastEvent)l.pendingEvent=nil
end)end},}}end
end
end,
[71]=function(l,aA,b,aH,a,h,ba,J,k,fL,D,t)
return function(d,ar,aj)if not d or d.cond<=0 then return 0 end
local g=h.Cities()[d.cid]if not g or g.ghost or d.conserved then
d.rest=(d.rest or 0)+1
if d.rest%4==0 or not g or g.ghost then d.cond=k(0,d.cond-1)end
d.lastSales=0;d.lastProfit=0
return 0
end
local fx=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local fv=h.C(a.hero)~=g.country
if(fx or fv)and not d.hasManager then
local aK=d.rent+d.upkeep+(d.workers or 0)*l.workerWeeklyWage(d)d.cash=d.cash-aK
d.lastSales=0;d.lastProfit=-aK
d.lastEvent=b('¯^P√ASfO~ -$')..aK
if aj then aj.bizProfit=(aj.bizProfit or 0)-aK end
if d.cash<-l.debtLimit(d)then l.bankrupt(d,aj)end
return d.lastProfit
end
local i=aA[d.fmt]or aA[1]
local aC=l.optimalStaff(d)local er=i[6]local v=ar==nil and ba(d)and a.Plant.stats(d)or nil
local c9=v and v.cap or aC*er
local ed=(not d.hasManager and h.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local cf=D(aC,(d.workers or 0)-(ar==nil and a.Works and a.Works.away(d)or 0)+ed)if ar~=nil and cf==0 then cf=aC end
local bU=v and J(c9*cf/aC)or cf*er
local cr=1.0
if v then
local fQ=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fQ then cr=0.62 end
elseif ar==nil and(d.level or 1)>=2 and not d.illegal then
local fK=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][8]or 1
if(d.level or 1)>fK then
cr=0.62
end
end
local aR,bt=d.unitCost,d.delivery
if ar==nil then
aR,bt=l.effectiveSupplyCosts(d)if v then bt=J(bt*v.del)end
if a.Town and a.Town.store(d)then bt=J(bt/2)end
if d.illegal then
local f7=l.raidRiskPct(d)if a.rollHero(100)<=f7 then
local eo=k(0,d.cash)d.cash=0;d.stock=0;d.cond=k(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-eo
d.lastEvent=b('˙–ë–õ–êı–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..eo..'!')
a.log(b('˙'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b('¯SœJŒ*HS'),90+(d.level or 1)*30,21,3)end
if aj then aj.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bU and d.cash>=aR*5 then
local de=D(bU-d.stock,J((d.cash*0.72)/aR))if de>0 then
d.cash=d.cash-t(de*aR)d.unitCost=aR
d.stock=d.stock+de
end
end
if ed==1 and a.person and d.stock<bU*0.5 then
local ad=D(bU,J(k(0,d.cash+25)*0.8/k(1,aR)))
if ad>0 then d.cash=d.cash-t(ad*aR);d.unitCost=aR;d.stock=d.stock+ad end
end
fL(d,aj)end
local fd=J(c9*(d.cond/10.0))local f5=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local cq=J(D(d.stock,D(fd,bU))*f5*cr)local aX=1.0
if ar==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;cq=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;aX=1.2 end
if a.Events and a.Events.bizMult then aX=aX*a.Events.bizMult(d)end
if v then cq=J(D(cq*v.work,d.stock))end
if d.illegal or l.retail(d)then aX=aX*a.Ward.trade(d)end
if d.deal then aX=aX*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=k(1,d.cond-1)end
end
local fC=ar~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local cx=d.priceMode or 2
local dp=ar~=nil and d.sellPrice or((cx==1 and k(aR+0.5,i[8]*0.9)or cx==3 and i[8]*1.2 or i[8])+fC)local f3=cx==1 and 1.28 or cx==3 and 0.74 or 1.0
local fN=(d.hasManager and d.mgrTier and aH[d.mgrTier])and aH[d.mgrTier][7]or 1.0
local cp=1.0
if ar==nil then
local fH=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local go=fH>14 and 0.82 or 1.0
local d8=a.rollHero(100)cp=(d8<=20 and 0.50 or d8>=82 and 1.25 or 1.0)*go
end
if ar==nil and a.Rival and not d.illegal then local q,I=a.Rival.mult(d);cp,dp=cp*q,dp*I end
local eK=ar or J((v and v.dem or c9)*cp*f3*fN*aX)
local bB=D(cq,k(0,eK))local dM=t(bB*d.unitCost)d.stock=d.stock-bB
local b_=t(bB*dp)local aN=l.workerWeeklyWage(d)local c7=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 30)or 0)local gn=d.illegal and 0 or t(b_*(d.taxPct or 5)/100.0)
local e2=bB>0 and(ar~=nil and d.delivery or bt)or 0
local bO=c7+d.rent+e2+d.upkeep+gn+(v and v.keep or 0)d.lastTax=nil
if ar==nil and not d.illegal then
local a_,m=b_-dM-bO,l.size(d)local ac=t(k(0,a_-250*m)*0.25+k(0,a_-1000*m)*0.2)
if ac>0 then bO=bO+ac;d.lastTax=ac end
end
d.cash=d.cash+b_-bO
d.lastSales=b_
d.lastProfit=b_-dM-bO
if ar==nil then
if bB==0 and(d.workers or 0)>0 then
d.lastEvent=b('¿:    ,  –ó¿  (-$'..c7..') !')
elseif(d.workers or 0)>aC then
d.lastEvent=b('–õ : '..((d.workers or 0)-aC)..' . ( –§˙–¢)!')elseif(d.level or 1)>=2 and cr<1.0 then
d.lastEvent=b('–¶ '..d.level..',   ˆˇ ( ˛¿˝)!')
else
d.lastEvent=b('¿ '..bB..' . ¬∑ –§˙–¢ -$'..c7)end
end
local cT=0
if ar==nil and d.autoDiv and d.cash>(d.reserve or l.start(d.fmt))and a.person then
cT=d.cash-(d.reserve or l.start(d.fmt))
d.cash=d.reserve or l.start(d.fmt)a.person.cash=a.person.cash+cT
end
if aj then
aj.bizProfit=(aj.bizProfit or 0)+d.lastProfit
aj.bizDivs=(aj.bizDivs or 0)+cT
end
if ar==nil and d.cash<-l.debtLimit(d)then
l.bankrupt(d,aj)end
return d.lastProfit
end
end,
[72]=function(n,ew,l,aA,b,ez,eA,a,h,ba,B,J,k,D,t,b5)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b('˜¡ '),b('˛¡ ')..a.dollars(c.cash))a.tabs({b('–ú¡'),b('˙'),b('¿')})if a.filter==1 then
if#l.firms==0 then
a.wrap(b('˜ÿœESBKÌNG¯»Êﬂ ‡ÌB$350fu›iM ~]ESVÌA…N OGı‡Ì˚˙Â¸.'),216,444,26)else
l.selIdx=B(l.selIdx,1,#l.firms)local d=l.firms[l.selIdx]local dw=l.effectiveSupplyCosts(d)local aC=l.optimalStaff(d)
local aN=l.workerWeeklyWage(d)local f0=(d.workers or 0)*aN+(d.hasManager and(d.mgrPay or 0)or 0)local fn=h.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#l.firms>1 and 330 or 444,20)if#l.firms>1 then
a.btn(358,210,106,40,l.selIdx..' / '..#l.firms..' ‚Ä∫',function()l.selIdx=(l.selIdx%#l.firms)+1 end)
end
a.text(16,240,h.title(fn)..' ¬∑ '..l.activeProductsLine(d),336,17)a.text(16,264,b('˛ ')..a.dollars(d.cash)..b(' ¬∑  ')..d.stock..b('„ B+Sˆ ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b('–† ')..(d.workers or 0)..b('  ')..aC..(a.Works.away(d)>0 and b(' (∆DHC')..a.Works.away(d)..')'or'')..b('„ JV◊C')..a.dollars(f0)..b('„ D◊A')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b('˝SEsÂwA…OXN.')or d.lastEvent~=''and d.lastEvent or b('–ò⁄AK«[Pr+S&.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b('˙ÂIVB¬∑ ')..a.dollars(l.reopen(d)),b5(function()return l.setConserved(d,false)end))
a.btn(8,436,464,60,b('–† ¬∑ ')..a.dollars(l.repairCost(d)),b5(function()return l.repair(d)end))a.btn(8,504,464,60,b('˛dBA‰Í'),a.go('biz_cash'))elseif d.cond>0 then
local aq=aC>=100 and 20 or aC>=20 and 5 or 1
a.btn(8,364,228,50,aq>1 and b('–£: ')..aq or b('–£Y÷Oœ'),function()if(d.workers or 0)>0 then n.tx(function()d.workers=k(0,d.workers-aq)end)end
end)a.btn(244,364,228,50,(aq>1 and b('¯: ')..aq or b('¯'))..' ¬∑ '..a.dollars(aN*aq)..b('/'),function()
if(d.workers or 0)>=aC then a.err=b('–ú√ÕÁCNfŸ&hOhKJÕ@UA.');return end
n.tx(function()d.workers=D(aC,(d.workers or 0)+aq)end)end)local d5=l.weekNeed(d)-(d.stock or 0)
local ad=d5>0 and k(5,D(d5,J(k(0,d.cash-1)/dw)))or 0
a.btn(8,419,228,50,ad>0 and b('˜¡: ')..ad..' ¬∑ '..a.dollars(t(ad*dw))or b('˜ QMÎ+Sˆ'),b5(function()if ad<=0 then return true end;return l.buyBatch(d,ad)end))
a.btn(244,419,228,50,d.illegal and b('–†p y‡ƒ ')..l.raidRiskPct(d)..'% ‚Ä∫'or(d.supplyMode==1 and b('˜¡f√]')or d.supplyMode==2 and b('˜¡:*zÿ]')or b('˜¡: '))..(d.illegal and''or' $'..dw),function()
if d.illegal then a.Ward.risk(d)else n.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and eA or ez)[d.priceMode or 2],function()n.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b('¯◊«IOˆˇœ'),a.go('biz_mgr'))a.btn(8,529,228,50,b('–† ¬∑ ')..a.dollars(l.repairCost(d)),b5(function()return l.repair(d)end))a.btn(244,529,228,50,b('˛dBA‰Í'),a.go('biz_cash'))
if ba(d)then
a.btn(8,584,464,50,l.retail(d)and b('–óÍ&fXSqZ')or b('–óÍ&f˘BAyiV&'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gs=l.upgradeCost(d)local es=((d.level or 1)<3 and not d.illegal and(b('¯ ˘: ')..l.nextWorkshopProduct(d))or b('–†d÷ˇ]D'))..' ¬∑ '..a.dollars(gs)a.btn(8,584,464,50,es,function()a.confirm(b('–†d÷S?'),es..b('G¿=y«[ OCA¡G˜EeE˘BÔUﬁOˆˇ.'),b5(function()return l.upgradeFirm(d)end),b('–†'))
end)end
a.btn(8,639,464,50,d.illegal and b('–ò⁄R+SAMˆPr+S&')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b('¿H»·QA¬∑ ')..a.dollars(l.liquidationValue(d)),function()l.closeAndSellFirm(l.selIdx)end)
end
end
elseif not f then
a.wrap(b('˙ÂISEÊﬂÁE ^rSU.'),216,444,26)elseif a.filter==2 then
local ae=l.chosenBranch or 1
local gy=l.branchDef(ae)local ay=l.scanSupplyChain(f,ae)
a.btn(8,206,464,56,b('˙: ')..l.branchName(ae)..'  ‚Ä∫',function()l.chosenBranch=(ae%#ew)+1 end)local e=a.wrap(b('˜¡: ')..l.rawName(ae)..'. '..(ay.localOk and(b('–ïDI‹eC(')..ay.localGood..b(')F∆NÒIÛ'))
or ay.neighborCid and(b('ı÷‹G')..h.title(h.Cities()[ay.neighborCid])..'.')or b('–¢ÁEzÿ]FeÛ')),270,444,23,3)+6
for u,K in ipairs({1,2,3,4,9})do
local i=aA[K]local cC=l.start(K)local R=i[4]+cC
local aT=(g.d and g.d.pop or 0)<i[5]*18
a.btn(8,e+(u-1)*60,464,54,b(i[2],i[3])..' ¬∑ '..a.money(R)..(aT and b('„‹eËJ')or'')..(a.Power.needs(K)and(a.Power.granted(f,K,ae)and b(' ¬∑ ')or b('„W OUt'))or i[12]>0 and(b(' ¬∑  ')..i[12])or b('„Õ’ O')),function()
if aT then a.err=b('–óÃI…=L¡[ DÁEOqKÀQSG¯U‹er≈Û');return end
if a.Power.needs(K)then a.Power.pick={f=K};a.screen='permit';return end
if c.cash<R then l.credit(R,b(i[2],i[3]),function()return l.openNew(f,K,cC,nil,false,ae)end);return end
a.confirm(b('˙: ')..b(i[2],i[3])..'?',l.branchName(ae)..', '..h.title(g)..'. '..b('–¶ ')..a.dollars(R)..b(',   ')..a.dollars(cC)..b(' ‘P T:Î¡qLˆrÀ.'),function()
local A,x=l.openNew(f,K,cC,nil,false,ae)if A then a.filter=1 else a.err=x end
end,b('˙'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b('€À÷s~‹eÍf')..h.product(g,1),function()
local eg=a.Town.plan(f);for K=1,eg.n do local aa=eg[K];if aa.t=='obj'and aa.k==13 and aa.u==1 then a.Owner.go(f,K);return end end
a.err=b('Ï~ﬁC‰◊.')end)end
else
local e=a.wrap(b('¯J⁄VRNFzIDOG¯ETˆR+SˆPÊ∆y‡ fTB‰¡FBdÕ‘WMG–†p spM X OuBAX“⁄F^P*QMÛ'),214,444,25)+10
for ck,au in ipairs({6,7,8})do
local i=aA[au]a.btn(8,e+(ck-1)*70,464,62,b(i[2],i[3])..' ¬∑ '..a.dollars(i[4]+l.start(au)),function()
if au==6 and a.Under and a.Under.bookie then a.err=b('˛uiBPdﬁC√.');return end
a.Ward.choose(au)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end}