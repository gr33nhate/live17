local v=L17
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,at,A=a.World,a.Know,a.Hero
local f={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}a.Scene=f
function f.dice(h)f.rng=(f.rng*16807+13)%100019
return 1+K(f.rng/7)%h
end
local C=f.dice
local function N(l)return l and d(l[1],l[2])or''end
local a_={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function f.cases(ai,ag)
local h=ai:match('^%S+')or ai
if not a.ru or a_[h]then return a_[h]or h,a_[h]or h end
local q=h:match('^(.*)Ğ°$')if q then
local cg=not(q:match('Ğ³$')or q:match('Ğº$')or q:match('Ñ…$')or q:match('Ğ¶$')or q:match('Ñˆ$')or q:match('Ñ‡$')or q:match('Ñ‰$'))return q..(cg and'Ñ‹'or'Ğ¸'),q..'Ñƒ'
end
q=h:match('^(.*)Ñ$')if q then return q..'Ğ¸',q..'Ñ'end
if ag then return h,h end
q=h:match('^(.*)Ğ¹$')or h:match('^(.*)ÑŒ$')if q then return q..'Ñ',q..'Ñ'end
return h..'Ğ°',h..'Ğ°'end
function f.say(l,j)j=j or{}local M=B.Cities()[j.c or B.S(a.hero)or 0]local a6,b_=f.cases(tostring(j.n or''),j.f)
local q=N(l):gsub('{n}',tostring(j.n or'')):gsub('{g}',a6):gsub('{v}',b_):gsub('{c}',M and B.title(M)or'?'):gsub('{m}',tostring(j.m or''))for u,c in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do q=q:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(aa)return aa..a.lower(c)end)end
q=q:gsub('{([^{}|]*)|([^{}|]*)}',j.f and'%2'or'%1')return(q:gsub('<([^<>|]*)|([^<>|]*)>',a.person and a.person.sex==2 and'%2'or'%1'))end
function f.add(b3)for c,D in pairs(b3)do f.defs[c]=D end end
function f.push(c,j)local D=f.defs[c]if not D or(a.noEvents and not D.must)then return false end
if a.jailed and a.jailed()and not D.jail and not D.must then return false end
for u,p in ipairs(f.q)do if p.k==c then return false end end
f.q[#f.q+1]={k=c,a=j or{}}a.dirty=true
return true
end
function f.fx(b,R,j)local S=a.Press and a.Press.fx(b,R,B.S(a.hero))or''
for c,aD in pairs(f.ext)do
if R[c]then local q=aD(b,R[c],j);if q then S=S..' '..q end end
end
return S
end
f.ext.tr=function(u,l,j)for u,w in ipairs(at.contacts)do
if w.name==j.n then
w.trust=F((w.trust or 14)+l,0,100)return w.name..d('&ZNC')..(l>0 and'+'or'')..l..'.'
end
end
end
f.ext.fame=function(u,l)local w=B.S(a.hero);if w and a.Politics then a.Politics.addFame(w,l);return d('Ğ˜zUDI')..(l>0 and'+'or'')..l..'.'end end
f.ext.rec=function(b)b.hasRec=true;return d('Ğ•DIæ+eÎø.')end
function f.options(p)local D=f.defs[p.k]return type(D.o)=='function'and D.o(a.person,p.a)or D.o
end
function f.choose(t)local p,b=f.q[1],a.person
if not p or p.r then return false end
local af=f.options(p)[t]if not af then return false end
local R=af[2]
if type(R)=='table'and(R.cash or 0)<0 and b.cash<-R.cash then
a.err=d('ùCPÍ=&ÕÒ')..a.dollars(-R.cash);return false
end
return v.tx(function()local aW=''if type(R)=='function'then
local r=R(b,p.a)if r==false then return false end
aW=type(r)=='string'and r or''elseif R then aW=f.fx(b,R,p.a)end
local D=f.defs[p.k]local aT=af[3]and f.say(af[3],p.a)or''if a.Odds then a.Odds.xp(1)end
p.r=aT..(aT~=''and aW~=''and'\n'or'')..aW
if p.r==''then p.r=d('Ğ¢tAÅL.')end
if not D.quiet then a.log(f.say(D.t,p.a),f.say(af[1],p.a)..(aT~=''and'. '..aT or'.'))end
return true
end)end
function f.close()v.tx(function()table.remove(f.q,1)end)if f.q[1]then a.screen='scene';return end
local r=a.Week and a.Week.lastReport
a.screen=r and not r.seen and'week_report'or(B.S(a.hero)and'place'or'map')end
local function ca()local p=f.q[1]if not p or not f.defs[p.k]then f.q={};a.screen=B.S(a.hero)and'place'or'map';return end
local D=f.defs[p.k]a.header(f.say(D.t,p.a))
local aK=p.a.n and p.a.n~=''and not D.thing and type(p.a.n)=='string'and p.a.f~=nil
local aQ=aK and p.a.k and a.Family and a.Family.kids[p.a.k]local function bx(bC)a.card(8,68,116,124)if type(aQ)=='table'and aQ.n==p.a.n then a.Face.draw(13,74,1.06,a.Face.kid(aQ),a.Family.kidAge(aQ),bC)else a.Face.who(13,74,1.06,{name=p.a.n,cid=p.a.c,fem=p.a.f and true or false},bC)end
end
if p.r then
local k=aK and x(204,a.wrapAt(p.r,136,76,332,27))+24 or a.wrap(p.r,100,444,30)+24
if aK then bx(1)end
a.btn(8,x(k,300),464,70,d('ş'),f.close)return
end
local k=aK and x(200,a.wrapAt(f.say(D.x,p.a),136,76,332,27))or a.wrap(f.say(D.x,p.a),92,444,29)
if aK then bx()end
if D.more then local G=D.more[(a.year+#p.k)%#D.more+1];k=a.wrap(f.say(G,p.a),k+8,444,27)end
k=k+20
for t,af in ipairs(f.options(p))do
a.btn(8,k,464,66,f.say(af[1],p.a),function()f.choose(t)end)k=k+75
end
end
local aX={{1,1,'newyear',{'ù '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'şeIÉÎ'}},
{6,24,'fires',{'ùIyDF'}},{9,28,'fair',{'Ğ¯ '}},{11,8,'memory',{'şeIÓÚ'}}}f.add({newyear={t={'ù '},x={'Ğ“ê {c} fL EJVHùBÿAÁñÃÄ øG TE[=KF+.'},
more={{'Ğ§d[JCË*AiXøÇJHùÈfÏJ*.'},{'÷= Á FÒtMUGÈàEoTL.'},{'şVAoLATOçdEÊÄHöFCå.'}},
o={{{'ùÜIDW AMÇÙs~j$6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷ÃfP*GÅA[ÿTHßÆItus.'}},
{{'öDVŞEAMzAS'},{stress=-14,mood=5},{'ödoÆLAAÿG@pCLÆHöEVæ.'}},{{'ùÚïJUŞMÎä'},{cash=7,energy=-18,mood=4},{'şhøÇzIóGhøÇzIõt+Më.'}}}},
thaw={t={'À '},x={'ùBDCKW+eÕõ HĞ‘ÔdpG= ÜGÏCîCMÚGÈ*=.'},
more={{'Ğ§QEÖEM [ÑJHĞ“ZpÚGèU.'},{'Ğ›Á [æCÊÕ rÄ +GACoiLAûJğ'}},
o={{{'ö×I[DW BMÓ'},function(b,j)local Y=C(10)<=(b.stats[1]+b.stats[5]+1)/2
return f.fx(b,Y and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},j)..(Y and d(' ÷MAh! úAQäGAd KCËL.')or d(' şEM fP*EÌOHĞ—PECÅ.'))end},
{{'Ğ•DIÔÄGMñÎõ'},{satiety=40,mood=8},{'ùBs+Rd*ÆIEÁë.'}},{{'À+SïrwGrwãp*Æ'},{trust=10,stress=-8},{'ö ÑåKeIËáKËÿO^òÖHödQ.'}}}},
labour={t={'şeIÉÎ'},x={'ù Ôø~PÕôM@UGpz æVÉÍYíAåKCHØY ADNäCoÜ&àY^OÈfJ@VGFCT.'},
more={{'÷ëÜ~J~JThVGTtAu*ÆIÏÊeHßCàEf.'},{'Ğ—XUø òL ÔøGAW[oBÃHĞ¢Ó AQ.'}},
o={{{'Ğ˜AÃò+ '},{fame=6,mood=8,energy=-8},{'ör Ñ„@JÑ„HödpÕÔ.'}},{{'ÀÙŞrÙsAN'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şÊÚIÔHöÕT Íe.'}},
{{'ÀFÇÊIJO'},{energy=25,stress=-8},{'Ğ›GÈÒÅÇÃzIÉÎ.'}}}},fires={t={'ùIyDF'},x={'÷Ó^]T^UHĞ—Bê+ {c} oôyDÜGAAAVKeäGDiASpõáGÈìôBJh.'},
more={{'Ğ“ZpÚGÈXÁKøVtMFOTGJPVHùYKuÒJ.'},{'ùRY~GAWÙBråENàBTáR.'}},
o={{{'ÀÜÕIN× yDÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'ÀYBo*GÒdVQAJÏ.'}},{{'÷uJIøQÄCJÖ'},{meds=1,health=3,energy=-8},{'Ğ‘ñÃPCMJ*&ûĞ­ÈfFGÑÈFÃÙsğ'}},
{{'Ğ˜ÇøVtMFOT'},function(b,j)local bB=C(12)==1
return f.fx(b,bB and{cash=25,mood=10}or{mood=5,energy=-8},j)..(bB and d(' ÀY MFO+ L yQÁHĞ§~GfXÍOå.')or d(' Ğ¦VñVHĞ—PEÖRÅGTRDÁKWø.'))end}}},
fair={t={'Ğ¯ '},x={'ÀÿIfP:RGÁGMFÚGTÉQI[ÙÔU~HĞ¢põïÎCG+qOàEfÕU.'},
more={{'Ğ¢-MsSQOøR×ô[ ëTHöåJ^B^pİAX.'},{'÷* MOÍXZLõ AËKfMTÇàEÓ.'}},
o={{{'ØDÆI[qj$8'},{cash=-8,rations=5,mood=4},{'ĞœTGLGÁÄCäHÀFÎø u* pDIpZ.'}},{{'öDÇB*ÏtEÏ wÊ+'},function(b,j)
local V=0
for u,l in pairs(b.crafts or{})do V=x(V,l)end
local h=3+K(V/5)+C(4)return f.fx(b,{cash=h,energy=-16,fame=3},j)..d(' ıRNq*ÏtDQ.')end},{{'ÀİŞ$5 [à MFÚ'},function(b,j)
if b.cash<5 then a.err=d('ù $5.');return false end
local bK=C(5)<=2
return f.fx(b,{cash=bK and 8 or-5,mood=8},j)..(bK and d(' ö ìL òÖHúDLÄCİU*ÆIMz.')or d(' ö uL EpBAÁ ÅEoyeÄ.'))end}}},
memory={t={'şeIÓÚ'},x={'ö êC{c} fJÍTHĞ£ T^rXADKõAASõKGENs.'},
more={{'úÒ^ËSLAh:RÕtìÁ MCAfL.'},{'öVN oRCGFCYUHúK=Á oôİLÄ.'}},
o={{{'ÀFzI[zCEw'},{trust=6,stress=-6,fame=3},{'ÀÙs=C^ZLERHödËôàEF.'}},{{'öMOIÏ'},{stress=-10,mood=4},{'ödWEDôWèH÷LEfàGÒF=.'}},
{{'úÇ$5RZÓ'},{cash=-5,fame=8,mood=8},{'Ğ¯ÿt^=ãW@*ãÓ @OGq@]EOÈfóÕá.'}}}},})function f.nextHoliday()local G,D=a.current(),a.day
for u,g in ipairs(aX)do if g[1]>G or(g[1]==G and g[2]>D)then return N(g[4])..', '..string.format('%02d.%02d',g[2],g[1])end end
return N(aX[1][4])..', 01.01'end
local az={{3,5,{'öÊeO~'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—w^WYX^A=KQ×+HıRNq[XÍTõ ].'}},
{4,4,{'÷ÌÃÊBEÖyRY'},6,34,{cash=9,stress=5},{'Ğ‘Á[KDUHödNLÆIBp ABÊõ iJ.'},12},
{3,4,{'Ğ‘NÁZ~tAód[ËÎ'},3,12,{cash=2,satiety=12,mood=4},{'÷tÌäGMçPQAÄGWøCîCæV.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'öDLAEFHúsLAM D+GWE ÜAEÉ.'}},{6,8,{'Ğ¯YéL= Ê'},4,14,{rations=2,mood=5,satiety=10},{'ÀWÄ~ÊtAO~FHĞœssIİ*RÓ MZqMÄ.'}},
{6,9,{'Ğ§OIÜAE'},5,28,{cash=7,craft={4,2}},{'÷óqê Leä~AeIMÚÄ.'},8},{8,10,{'Ğ£pñTåä'},5,28,{cash=3,rations=3},{'ÀPKèDõ FHĞ§zXRLõë&Á ÒÑŠz.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢XGGpXHúUEiBdfLAAİ*AàEÊ.'}},{9,11,{'ÀYDNC[QOø'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœQOt~KNUZ A@åEiKuÜCZ.'}},
{12,2,{'Ø@ZñB[æ'},5,32,{cash=8,health=-1},{'Ğ“dËJÄGÕAÒJçHĞ›V+ [O KNI.'},8},
{11,2,{'şFBAWIEÏJ'},4,26,{cash=5,trust=2},{'ö T+ pCLhõKèõHùBÚ+ pCÖRW*Æ.'}},{12,3,{'ÀYÁÄ~Z'},4,14,'fish'},
{11,3,{'Ğ¨ŞAOIAÌ'},3,10,{cash=3,craft={2,2}},{'Ğ—BU VQGBYKÓHĞ¥ñSÍ Fíryø.'}},
{12,2,{'Ğ§DŞ= qJ'},3,18,{cash=3,fame=1},{'ı yøqòÏ~]AÁ XLEUBoUS.'}},}f.WORK=az
function f.workNow(G)local S={}
G=G or a.current()local y=a.World.S(a.hero)local cp=y and a.modernTown(y)for t,E in ipairs(az)do
if cp and(E[3][2]=='Cutting river ice'or E[3][2]=='Wood and coal round the yards')then
elseif(E[1]<=E[2]and G>=E[1]and G<=E[2])or(E[1]>E[2]and(G>=E[1]or G<=E[2]))then S[#S+1]=t end
end
return S
end
local bV={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function f.playWork(t)local E,b,c=az[t],a.person,bV[t]if not c or not a.Gigs then return f.doWork(t)end
if f.workDay==a.elapsed or b.energy<E[5]+5 then return f.doWork(t)end
if a.Hands.cur and not a.Hands.cur.stars then a.screen='hands';return false end
if not a.Week.spend(E[4]*60)then return false end
return v.tx(function()f.workDay=a.elapsed
a.Gigs.NAMES.season,a.Gigs.ENDS.season=E[3],function(w,am,cf)f.doWork(cf.w,am);return f.workMsg end
return a.Hands.gig(c,{id='season',w=t,lv=1+t%2,back='season_work'})end)end
function f.doWork(t,am)local E,b=az[t],a.person
if not am and f.workDay==a.elapsed then a.err=d('ùBàY^×U~J@dPS.');return false end
if not am and b.energy<E[5]+5 then a.err=d('ùCPÍYFDHöSÊ.');return false end
if not am and not a.Week.spend(E[4]*60)then return false end
return v.tx(function()f.workDay=a.elapsed
b.energy=x(0,b.energy-E[5])
local R,bI=E[6],E[7]if R=='fish'then
local h=am or C(4)-1
R={rations=h>0 and h or nil,stress=-10,mood=h>0 and 5 or 2}bI=({[0]={'ıLERGFChHĞ—PEMLAEO.'},{'úíçGÒrJF.'},
{'Ğ¥PK[qA[MhDPá.'},{'÷VIÖÕôÏÁãEDi+GADitòzLRrS.'}})[h]end
if am and am~=1 and R.cash then local i={};for j,aa in pairs(R)do i[j]=aa end;i.cash=x(1,X(R.cash*({0.5,1,1.3,1.7})[am+1]));R=i end
local q=N(bI)..' '..f.fx(b,R,{})if E[8]and C(100)<=E[8]then q=q..d(' ùCuÙI× &')..f.fx(b,{health=-7},{})end
b.satiety=x(0,b.satiety-E[4]*2)f.workMsg=q
return true
end)end
local bo={{'ö'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function cc()if not B.S(a.hero)then a.screen='map';return end
local cm=a.Week.minutesLeft()a.header(d('÷×X^J@'),N(bo[a.season]or bo[1])..d(' juYÒ')..x(0,K(cm/60))..d(' '))local k=a.wrap(f.workMsg or d('ßéeIÒXÚï[åGÈhÍÛEè.'),78,444,25,6)+12
for u,t in ipairs(f.workNow())do
local E=az[t]a.card(8,k,464,62,function()f.playWork(t)end)a.bold(18,k+7,N(E[3]),440,20)local aS=type(E[6])=='table'and((E[6].cash and' Â· $'..E[6].cash or'')..(E[6].rations and d(' Â· Á +')..E[6].rations or''))or d(' Â· ')
a.text(18,k+34,E[4]..d('  jYFDI-')..E[5]..aS..(E[8]and d(' Â· ')or''),440,17)k=k+69
end
a.text(16,k+6,d('Ğ‘Ô~JO&')..f.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
end
local a2={{{'Ğ§d× DQ'},{'{n} JJÍ[DWCîCèHû÷ãuJHĞ£ÁéÌhOGBèdfoy*HĞœfdYqzNõğ'},
{{{'öåŞzNõRz'},{energy=-14,craft={7,4},tr=12},{'ı MUAèdTLAûüHşEûëü ÿÁ Ly.'}},{{'ıŞ@Zõ j$5'},{cash=-5,tr=9},{'ÀYBrVàEÎJ.'}}},
{'Ğ˜ ÌhO^ìEÆ&íÃAsÍ+H{n} DKMsA+PdAfXVGçBMDŞèGudãJqEU.'},
{{{'À+IDVS'},{tr=15,mood=15,stress=-10},{'úRÁGL Y AJqMGAÑÈÉä.'}},{{'ùCÇw'},{tr=8,rations=2},{'ùER~óADBpX.'}}}},
{{'Ğ‘*ÍEp'},{'ûĞ¯ AJqf{Å|Å} pGâ€” ZiK{n}Hâ€” ıõ [*ÍYXøÇVHı~Y XYSïÜG@J^Áğ'},
{{{'şuŞ$10 [*V'},{cash=-10,tr=14,mood=6},{'{n} òÊShÍeAhdAJÍRãOø.'}},{{'ßTPGTäRdàEsDV'},{tr=9,stress=-6},{'ÀFZp*AEwUHĞœpCÖErèTAAMw-Èr.'}}},
{'{n} {óÕá|óÕÌ}HØGJçñÃTfADJX^XHûúÒÛGâ€” ZiK{|X}Hâ€” Ğ MZpŞÓ frwğ'},
{{{'öÚIJçq[ÓÚ'},{tr=12,mood=12,stress=-12},{'Ğ•ô*ŞtGUGTt{n} JThV.'}},{{'ØÆÇJT ^V'},{tr=10,fame=8,cash=6},{'ùPLA[]~DJOøGri+.'}}}},
{{'À '},{'{n} Tõ =Åõ @JÍJqÆEAfMèÍ@VHÀLíìLáRÓ&ÊBÎÒVG+ã=Ô.'},
{{{'÷TÇJ'},{tr=8,stress=4},{'{n} WE{WL|WL}HûĞ¯ {L|L}HùEÆP-ÈXğ'}},{{'ÀÆÇJBN× yp'},{cash=-4,energy=-10,tr=12},{'Ğ¢AoËGCPGY[XÎ.'}}},
{'ÀiÁ @VHùCKJë&KàENHú[VGÈ@ø JORCÆBAD*ï@VSGBòI[sÍMX+Sá.'},
{{{'ÀFYŞ{v} [Døõ'},{tr=15,mood=14},{'úALAÉ ÉBEYXZ UÓ.'}},{{'ÀYŞqANOBj$3'},{cash=-3,tr=12,stress=-6},{'Ğ¢òIÆÇzI+HĞ­ÈeÍMN.'}}}},
{{'Ğ“'},{'Ğ£Î* FGA{n} ThVïM DW+HûĞ˜OHĞ­ÈRÄHĞ¯ AFAqÛEÃÕõ MYğ'},
{{{'÷zI+ M DW'},{tr=15,stress=-4},{'ÀY DW+ TLÙIEAÎCõUHĞ“Zp*AEMYGÒE].'}},{{'ØzAFçõ ç'},{tr=9,mood=8},{'Ğ“F ËJRLqET.'}}},
{'ùõ FoGTy~fEÍÊÚH÷éó&{n}G{Ü|J} EOäHûĞ¢Ó İ MHĞ¯ {ËÁ|ËÌ}RÊIêHÀ+SCõRzğ'},
{{{'Ğ‘Çtİ'},{tr=18,fame=14,energy=-25,health=-3},{'öQAwN AyHĞ“wQGB{n} ÎCf{uNÕá|uNÕÌ}.'}},{{'Ğ“VIYqAìOÇõ'},{tr=13,fame=8,energy=-12},{'ı Éé+CLAÚIQZGAw P*EY.'}}}},
{{'ıÄéÌ='},{'ödÆLAOGBXôWD:RÊIê {c}G+ B++GA[T+ ÖCÔøHûù+qfZpSGâ€” ËK{n}Hâ€” Øõğ'},
{{{'ÀFWÇAMËŞÏ~MV'},{tr=12,mood=8},{'ùBMVCdWCAÈå-Èæ*.'}},{{'Ài=DA] Jtj$6'},{cash=-6,tr=14},{'{n} õÍõGTt.'}}},
{'Ğ“ê {c} JÕÍÉõ PGBMTÇ=àHödXVGAWDdKÃÌ=.'},{{{'Ğ£ZpŞ[ÖDç'},{tr=14,fame=12,mood=12},{'Ğ›õAXY*A[TXã^AÌLH÷ïÛE{n}GKèD.'}},{{'Ğ£hÇuÿO'},{tr=18,stress=-6},{'ú[T[òIÆKRHùBu]&ûĞ¢+GÈÍWPğ'}}}},
{{'Ğ“ÉB['},{'{n} fJZihÍrÙs+ ÚIVHĞœqÏJAJDÁKÉGAOÈfMOGÈÁ M*HĞ“ÉAOõ.'},
{{{'÷uJIÉAAJÅŞMFÕ'},{tr=10,energy=-10,rations=2,trust=4},{'úBôsEWèHùEÔ.'}},{{'ÀÆÇoÆIÃ'},{tr=8,craft={11,2}},{'Ğ“ÉqM*AuBsGzGMCMJ.'}}},
{'÷ÙsB×ôÃÛOøH{n}ã@iK[ÁUCUHûşÚIÍ^{L|L}GMñíòÖ~ìÁHĞ ÊôfìÁ?ü'},
{{{'ÀAÃÛOøRz'},{tr=16,mood=10,stress=-6},{'Ğ“Zp*AEÉHşZp*ÆI[he.'}},{{'ú=DAK{g} çRe'},{tr=11,energy=-6},{'Ğ‘ñóÕÌIDGÖå~AroÆy&ûĞœLğ'}}}},
{{'Ğ‘'},{'{n} ËKËzIÖÊç&ûúA{o|oÌ}üHúZRdOyBq{=|=Á} fÅHûĞ›UGâ€” EZiK{n}Hâ€” ùCõ H÷Uğ'},
{{{'Ğ£ŞEJ'},{tr=15,energy=-10,craft={11,1}},{'ÀNÏCZEÖEûüHö]CÖE=*U.'}},{{'ØÆÇRNõõ Wqj$4'},{cash=-4,tr=10},{'Ğ—Bå~{n}ãKqRÕT.'}}},
{'ÀY óõ KoÆñÉÄAPÄAh&û÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£ıöĞ«HÀĞ Ğ˜Ğ¥ĞşĞ˜ ùĞ ÀĞ˜Ğ úıH{n}üHĞ¢AAAAYU~.'},
{{{'ÀiA[F'},{tr=14,satiety=40,mood=14},{'Ğœeõ åCEXÆÒKÉä&ûÀFğ'}},{{'úVŞÆ+'},{tr=16,mood=10},{'ÀÆESLAR~ÔøHĞ¢òIh K.'}}}},
{{'ıJÄCAÁÄ'},{'{n} {We|WX} $20 BTÓAAÁKİHûĞ¯ @JõGzUCZHĞœfdE@ğ'},
{{{'ØPŞ$20 AoJIWY'},{cash=-20,tr=18},{'ıWYBpQBO Ì=:RGBJÁX.'}},{{'÷VI+GyBì'},{tr=12,stress=8,health=-4},{'öÏÁRrfÆLÆGÒAfFÕôNÁHşLAÊø.'}},{{'ù '},{tr=-8},{'öRÙÊeCq{g} ËLAèdAT.'}}},
{'{n} ìUKyóHûöÙwIÊøÃf{J|JÌ}HĞ—ÊIW AóHĞ˜ ÿÁ&^òIsqVBÃQHĞœfZN*ATGsDV?ü'},
{{{'öÚIe&ÑÈhU'},{cash=28,tr=10},{'{n} {Á|Ì} r~U.'}},{{'öNÕIyó'},{tr=18,mood=12,rec=1},{'ûĞ¢B^BhrMÉHĞ£ e^òIzIğ'}}}},
{{'ÀÁr[Dø'},{'ı~eIÃÚIÜ~ÁrìYKtM×HĞ¥íL AfóÕáH{n} pKàEANSá&ûşJHıtğ'},
{{{'ÀİFŞqç'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘qÁrMõL AÁ +HöÕAMQ*IyT.'}},{{'÷ËSGyEÁK{n}'},{tr=14,stress=-4},{'Ğ˜Di^[AèAèHıøBq=Á MñV.'}}},
{'ö ÚIèZ rM×BÁ QZtrLyHĞ ~ÁrfLGBoiLHĞ—BU~q{g}RRSGTtFK.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—XSGhVüGâ€”ãTL{|}HĞ˜ ç*{|} *VHö qD]ÕG@çBL.'}},{{'ıŞqWdj$2'},{cash=-2,tr=12,mood=14},{'÷ÑŠQGf@Y^KXHùBM×BÛCf@S.'}}}},
{{'ÀÙsORL'},{'{n} yÎ-È{J|JÌ}épzæH÷iñÃ+GFRYKÃÚOøHûşBALødîCfüGâ€”RÁK{|X}.'},
{{{'öçŞiqj$14'},{cash=-14,tr=18,mood=6},{'ÀNÖCUdiQHÀ@+RÊIp @Ü X.'}},{{'÷uJIeAEÙs'},{energy=-14,tr=13,trust=3,fame=4},{'şLAHĞ‘ÛC L @GÈLZLï[.'}}},
{'{n}ãuJÍpz&iTGG*BAäHùCPÍYUEQZTH{ú|úX}ã@iK[h.'},{{{'ö '},{tr=15,mood=18,stress=-14,fame=6},{'öLrM*ï[VCrMZU~VóHĞ¢øLA.'}},{{'ÀFÎÇ*V'},{tr=10,cash=12,fame=4},{'Ğ—L MGDÃfP*GÖÉqMÅ*AzU.'}}}},
}f.VIL=a2
local function bk(H)return(a.seed%97+H.cid*5+H.slot)%#a2+1 end
f.vilOf=bk
for t,l in ipairs(a2)do
f.defs['v'..t..'a']={t=l[1],x=l[2],o=l[3]}f.defs['v'..t..'b']={t=l[1],x=l[4],o=l[5]}end
f.add({quarrel={t={'÷'},x={'{n} ËYKEAf]hVáHúThVáGå-ÈòsL {w|}RAZH÷ZBôfhGÒuBXDÿ.'},
more={{'şQGTVáGEÃPG@põRdudfóÕÔ.'},{'Ğ“ZpÚGdÆIX {à|Á} MHĞ¨BJBX.'},{'ıpeIs&-ÈeIFOGE@]RdoÔ.'}},
o={{{'úÑŠOïJ'},function(b,j)local Y=C(10)<=4+K((b.stats[5]or 5)/2);if not Y then f.cold(j)end;return f.fx(b,Y and{tr=4,stress=2}or{tr=-12,stress=5},j)..(Y and d(' ÀÙÆIAMLAÉä.')or d(' öEÛEî&ZEBZ.'))end},
{{'úVŞw '},function(b,j)f.cold(j);return f.fx(b,{tr=-20,stress=-3,mood=-4},j)end,{'÷ToÒEUEAVyHĞ¢òI.'}},{{'şÇİ'},function(b,j)f.cold(j);return f.fx(b,{tr=-7},j)end,{'Ğ˜UBw^åCÉG@IAsSQÄ.'}}}},
peace={t={'À'},x={'ùBÌCR~óAK{n} AZÍÙqUwHûĞ“EÖGâ€” ZiK{|X}Hâ€” Ğ¯ {ìÁ|ì=Ì} ğ'},
o={{{'÷zI+ AÚIy'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯ATLÆIÆH÷ÑŠQA.'}},{{'ÀiÚI=OGÒMO'},{tr=8,stress=-3},{'Ğœ GPE× oU.'}}}},
})function f.cold(j)local q=j.key and f.vil[j.key];if q then q.q=a.elapsed or 0 end end
local function cy()local y,z=B.S(a.hero),a.elapsed or 0
if not y or not a.Social or z<f.vnext or a.noEvents then return end
local aF=a.Social.townPeople(y)
if#aF==0 then return end
local ap=C(#aF)for t=1,#aF do
local H=aF[(ap+t)%#aF+1]local a7=y..':'..H.slot
local q=f.vil[a7]or{s=0}local j={n=H.name,f=H.fem,c=y,key=a7}local ar
if q.q then ar=z-q.q>=21 and'peace'or nil;if ar then q.q=nil end
elseif q.s==0 and H.trust>=30 then ar='v'..bk(H)..'a';q.s=1
elseif q.s==1 and H.trust>=60 then ar='v'..bk(H)..'b';q.s=2
elseif q.s>=1 and H.trust>=45 and C(16)==1 then ar='quarrel'end
if ar and f.push(ar,j)then f.vil[a7]=q;f.vnext=z+14+C(14);return end
end
end
local function al()f.q,f.done,f.vil,f.vnext,f.workDay,f.workMsg={},{},{},20,-1,nil
f.rng=1+(a.seed or 1)%99991
end
v.reg('scenes',{reset=al,day_step=function(b)f.workMsg=nil
if not B.S(a.hero)or(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then return end
local D,G=a.future(1)for u,g in ipairs(aX)do if g[1]==G and g[2]==D then f.push(g[3],{c=B.S(a.hero)})end end
end,week_end=function(b)if b.alive and(a.EduLaw and a.EduLaw.prisonDays or 0)<=0 then cy()end end,extra=function()return{q=f.q,v=f.vil,n=f.vnext,w=f.workDay,r=f.rng}end,
setExtra=function(I)al()f.q,f.vil,f.vnext,f.workDay,f.rng=I.q or{},I.v or{},I.n or(a.elapsed or 0)+7,I.w or-1,I.r or f.rng
for t=#f.q,1,-1 do local p=f.q[t];if type(p)~='table'or not f.defs[p.k or'']then table.remove(f.q,t)elseif not p.a then p.a={}end end
end,screens={scene=ca,season_work=cc},})
end
do
local a=v.V
local K,O,x,X,F,aA=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp,v.math.abs
local d=a.L
local B,A,f=a.World,a.Hero,a.Scene
local C=f.dice
local function N(l)return d(l[1],l[2])end
local function z()return a.elapsed or 0 end
local n={}a.Odds=n
local o
local function aM()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
o=aM()function n.get()return o end
local function ax()local b=a.person;if b and b.name then local E=(b.birthY or 0)*400+(b.m or 1)*31+(b.day or 1);if o.w and o.w~=E then o=aM()end;o.w=E end;if not o.b and b and b.stats then o.b={};for c=1,6 do o.b[c]=b.stats[c]or 5 end end;return o.b or{5,5,5,5,5,5}end
function n.s(c)local b=a.person
local h=b and b.stats and b.stats[c]or 5
if not b then return h end
if c~=5 and(b.energy or 50)<20 then h=h-1 end
if c<=3 and((b.illness or 0)>=2 or b.inj)then h=h-2 elseif(b.illness or 0)==1 and c<=2 then h=h-1 end
if c<=2 and(b.satiety or 50)<15 then h=h-1 end
if(c==4 or c==6)and(b.stress or 0)>=80 then h=h-1 end
return F(h,1,10)end
local a0={{'fist',1,5,{'Ğ¢ÁÌ^ÉT'},{'ÎÜéã*=C[Vó'}},{'pack',1,6,{'öõ'},{'Ò=DAÿÁ 10 GMÉñà'}},
{'glare',1,7,{'Ğ¢Á '},{' õ ÿ: +12'}},{'wind',2,5,{'ö]CO'},{'UIÏJÿÍ[8 YFDAÛ'}},{'hard',2,6,{'Ğ—'},{'WVCÏCæ'}},
{'nine',2,7,{'ş '},{']CJDÁKDæGJdà'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'ÔOCCMAro+ ATU'}},{'duck',3,7,{'Ğ£Á'},{'éõ ÎÁïèÿ'}},{'trace',4,5,{'Ğ‘×ãsZ'},{'rMDïeC[10'}},
{'learn',4,6,{'Ğ‘ '},{'wÁBJDKÃMpBJBDæ'}},{'law',4,7,{'Ğ—PtoyX'},{' èÿCJhÍAÎÁKe'}},
{'charm',5,5,{'ş '},{' õ ÿ: +10'}},{'trade',5,6,{'Ğ¢pZ^*T'},{'BDõKÿÁ ÊÚõ èD'}},{'name',5,7,{'Ğ“ '},{'zUDIJDÁKÃMpBJBDæ'}},
{'eye',6,5,{'Ğ“-'},{'MTñÃJ A å='}},{'sense',6,6,{'Ğ¨zCDÏ'},{'[hrXÎõKMAÏCæ'}},{'deft',6,7,{'ù'},{'MJ@APK[VóIÛ'}},
}n.PERK=a0
function n.has(ck)return o.k[ck]==true end
function n.level()ax();return o.l,o.x,40+o.l*30,o.f end
function n.xp(h)if not a.person or not a.person.alive then return end
ax();o.x=o.x+x(0,X(h))while o.l<18 and o.x>=40+o.l*30 do
o.x=o.x-(40+o.l*30);o.l=o.l+1;o.f=o.f+1
local q=d('Ğ£ ')..o.l..d('! ĞœÒÖŞUÏCO&ûşQüGûßSğ')a.log(d('ú'),q);n.said=q;o.up=1
end
end
function n.canLearn(i)if o.k[i[1]]then return false,d('Ğ£ .')end
if(a.person.stats[i[2]]or 0)<i[3]then return false,d('ù: ')..a.lower(A.statNames()[i[2]])..' '..i[3]..'.'end
if o.f<1 then return false,d('ùÍZ OHĞ˜ ÎÁKUÖ~Fe.')end
return true
end
function n.learn(i)local Y,G=n.canLearn(i);if not Y then a.err=G;return false end
return v.tx(function()o.k[i[1]]=true;o.f=o.f-1;o.up=nil;a.log(d('ú'),d('ùZCO&')..N(i[4])..'.');return true end)end
local bS={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'şBuÿzh'},{'Ğ—'}}
function n.nick()local b,V=a.person,1
for c=2,6 do if b.stats[c]>b.stats[V]then V=c end end
local ah=a.Street and a.Street.get()or{};local bW=a.Ring and a.Ring.get()or{}if(bW.w or 0)>=8 then return d('Ğ‘ø')elseif(ah.rep or 0)>=50 then return d('Ğ“ ø')elseif(ah.jobs or 0)>=12 then return d('Ğ¢')end
return N(bS[V])end
local bR={{''},{'ÖUÔÏD'},{''},{''},{''},{''}}local function ao(Q,aH,cn,ch)local h,aj=Q,{}for u,r in ipairs(aH)do
local l,ai=r[1],r[2]if r.k then l,ai=(n.s(r.k)-5)*r.w,bR[r.k]end
l=X(l);h=h+l
if l~=0 then aj[#aj+1]={l,ai,#aj}end
end
table.sort(aj,function(j,aa)if aA(j[1])==aA(aa[1])then return j[3]<aa[3]end;return aA(j[1])>aA(aa[1])end)return X(F(h,cn or 3,ch or 92)),aj
end
n.calc=ao
function n.why(aj,h)local M={}for c=1,O(h or 3,#aj)do M[#M+1]=N(aj[c][2])..(aj[c][1]>0 and' +'or' -')..aA(aj[c][1])end
return table.concat(M,', ')end
local function aC(y)return a.Politics and a.Politics.getFame(y)or 0 end
n.fame=aC
function n.fameWord(y)local h=aC(y)return h>=50 and d('hrÊIõÚ')or h>=15 and d('EhrZpK]')or h>-15 and d('hrMAfXõ')or h>-50 and d('EhrZpKU')or d('hrÊIÚá')
end
function n.caught(y,Q)local b,M=a.person,B.Cities()[y or 0]local ah=a.Street and a.Street.get()or{cop={},heat={},rep=0}local cj=a.Street and a.Street.heat(y)or 0
local s=aC(y)return ao(Q,{{((M and M.d and M.d.safe or 5)-5)*4,{'Méê'}},
{cj/4,{' ÿ'}},{ah.cop[y or 0]and-18 or 0,{'èDtçe'}},{s<0 and-s/6 or-s/10,s<0 and{'X^Ìh'}or{'uJ^Ìh'}},{-A.craftLevel(b,24)/8,{''}},{-(ah.jobs or 0)/4>-8 and-(ah.jobs or 0)/4 or-8,{''}},
{n.has('trace')and-10 or 0,{'×ãsZ'}},{(A.trait(b,'scar')and 5 or 0)+(A.trait(b,'lame')and 4 or 0),{'ìVXR=UD'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function n.talk(y,Q,cx)local b=a.person;local s=aC(y)
return ao(Q,{{k=5,w=5},{k=4,w=1},{s/4,s<0 and{'X^Ìh'}or{'uJ^Ìh'}},{n.has('charm')and 10 or 0,{' '}},{(cx or 0)/3,{''}},{a.Items and a.Items.hasItem(4)and 4 or 0,{'õ'}},
{A.trait(b,'scar')and-4 or 0,{''}},{A.trait(b,'record')and-4 or 0,{''}},},3,95)end
function n.scare(y,Q)local b=a.person;local s=aC(y)return ao(Q,{{k=1,w=4},{k=5,w=2},{-s/3,s<0 and{'X^Ìh'}or{'hrSõKuÜ'}},
{(a.Street and a.Street.get().rep or 0)/3,{'^[Ôø'}},{A.craftLevel(b,24)/8,{''}},{A.trait(b,'scar')and 6 or 0,{''}},{n.has('glare')and 12 or 0,{'Á '}},},3,95)end
function n.fight(Q,cr)
local b=a.person
return ao(Q,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{A.craftLevel(b,24)/4,{''}},{b.inj and-15 or 0,{''}},cr},4,94)end
function n.run(Q)return ao(Q,{{k=3,w=4},{k=2,w=4},{A.trait(a.person,'lame')and-20 or 0,{''}}},5,95)end
function n.sneak(Q)return ao(Q,{{k=3,w=5},{k=6,w=3},{n.has('soft')and 12 or 0,{' '}},{A.trait(a.person,'lame')and-8 or 0,{''}}},5,95)end
function n.prey()local b=a.person
return X(F(100-(n.s(5)-5)*9-(n.s(1)-5)*6-(n.s(6)-5)*4-A.craftLevel(b,24)/3-(a.Street and a.Street.get().rep or 0)/2+(A.age(b)>=60 and 20 or 0),20,190)*(n.has('sense')and 0.6 or 1))
end
function n.hit(h)return C(100)<=h end
local bO=3
function n.cap(c)local ac=A.age(a.person)local h=O(10,ax()[c]+bO)if c<=3 then h=h-x(0,K((ac-42)/8))elseif c==6 then h=h-x(0,K((ac-55)/10))end
return x(2,h)end
local function bi(c,_,h)a.log(h>_ and d('Ğ ')or d('Ğ“'),A.statNames()[c]..': '.._..' â†’ '..h..'.')end
function n.grow(c,bd)local b=a.person
if not b or not b.stats then return false end
local _=b.stats[c];o.d[c]=z()if _>=n.cap(c)then o.p[c]=O(o.p[c],60);return false end
o.p[c]=o.p[c]+x(1,X(bd))if o.p[c]>=100 then o.p[c]=0;b.stats[c]=_+1;bi(c,_,_+1);return true end
return false
end
function n.sink(c,bd)local b=a.person
local _=b.stats[c]o.p[c]=o.p[c]-bd
if o.p[c]<0 then
if _>2 then o.p[c]=70;b.stats[c]=_-1;bi(c,_,_-1);return true end
o.p[c]=0
end
return false
end
function n.step(c)local b=a.person
local ac=A.age(b)
local h=(12-b.stats[c])*0.9
if c<=3 then h=h*(ac<30 and 1.2 or ac<45 and 1 or ac<60 and 0.65 or 0.4)end
if(b.illness or 0)>0 or b.inj then h=h*0.4 end
return x(1,X(h))end
local aL={{{'Ğ“  '},{'Ğ“^LIòÏHØB[@+DKzOø.'},16},
{{'Ğ‘àRÉ ]Î'},{'÷uALA+ EİGLC hO.'},18},{{'Ğ¢OtAä'},{'Ğ¢AñRGVÁ~qyä.'},14},
{{'ıOAAoÎ'},{'Ğ˜ BĞRQ M×HĞ¢òIdXVGow.'},8},{{'Ğ¢PJÄ~É'},{'ödJôóH÷iÕôëGÈL uNÕá.'},8},
{{'ùõÇBøÓ'},{'÷]tÕKds*ABF+HşFRÁ ÑÈw^s* Bh.'},8},}function n.train(c)local b=a.person
if o.t==z()then a.err=d('ùBàY^PS&JDKE=.');return false end
if b.inj and c<=3 then a.err=d('÷XLBÖSCJ.');return false end
if b.energy<aL[c][3]+10 then a.err=d('ùÍ*HöSÊ.');return false end
if b.stats[c]>=n.cap(c)then a.err=d('Ğ­Èh sQHşLCÛEMNP.');o.d[c]=z()end
if not a.Week.spend(60)then return false end
return v.tx(function()o.t=z();b.energy=b.energy-aL[c][3]local h=n.step(c)if c==4 then o.bk=o.bk+1 end
if c<=2 then b.satiety=x(0,b.satiety-5)end
n.xp(3);n.said=N(aL[c][2])..(n.grow(c,h)and' '..A.statNames()[c]..d(' Á!')or'')
return true
end)end
function n.read(h)o.bk=o.bk+(h or 1)end
function n.knows()local b=a.person
local h=x(n.s(4)*10+(n.has('trade')and 15 or 0),n.s(4)*6+O(40,o.bk*2),A.craftLevel(b,9)*2+30,A.craftLevel(b,11)*2+30)return h>=70 and x(5,45-X((h-70)*0.8))or nil
end
function n.guess(h,cw)local p=n.knows()if not p then return nil end
local aE=h*(100+(a.roll(cw or 1,977,2*p+1)-p-1)/2)/100
local r=aE>=400 and 50 or aE>=80 and 10 or aE>=20 and 5 or 1
return x(1,X(aE*(100-p/2)/100/r)*r),x(2,X(aE*(100+p/2)/100/r)*r)
end
function n.birthday(b)local ac=b.age or A.age(b);ax()local function L(c,ap,cd)if ac>=ap and(ac-ap)%cd==0 then
if z()-(o.d[c]or 0)<60 and C(2)==1 then a.log(d('Ğ“'),A.statNames()[c]..d('&Yd@D*Aòs J=O.'));return end
if b.stats[c]>2 then local _=b.stats[c];b.stats[c]=_-1;bi(c,_,_-1)end
end
end
L(1,46,4);L(2,48,4);L(3,50,5);L(6,58,6);L(4,74,6)end
local function aJ(b)if not b.alive or not b.stats then return end
ax()if(b.illness or 0)>=2 then n.sink(1,12);n.sink(2,18)end
for u,p in ipairs(b.ail or{})do if(p.s or 1)>=2 then n.sink(2,6);n.sink(1,4);break end end
if b.satiety<12 then n.sink(1,8)end
for c=1,6 do if b.stats[c]>ax()[c]and z()-(o.d[c]or 0)>(c<=3 and 70 or 180)then n.sink(c,c<=3 and 5 or 2)end end
end
local bZ={{'ÉGÎGFGhrõá'},{'YFDGàDÏGWC'},{'oäGTÄGGÊÄ~'},
{'æCZÚGXVCøeGÁ'},{'h æC@ThõKAæCXÎõ'},{'MTAÃJGeCÔ'}}local function cb(k)local b=a.person
local a9=A.statNames()for c=1,6 do
a.card(8,k,464,70)a.bold(18,k+5,a9[c]..' '..b.stats[c],190,19)a.text(206,k+7,b.stats[c]>=n.cap(c)and d('')or d(' ')..n.cap(c),90,16)a.text(300,k+7,N(aL[c][1]),166,15,true)
a.box(18,k+32,270,12);a.ink(20,k+34,K(266*F(o.p[c],0,100)/100),8)a.text(18,k+48,N(bZ[c]),272,14)a.btn(300,k+28,166,39,b.stats[c]>=n.cap(c)and d('À')or'+'..n.step(c)..'%',function()n.train(c)end)k=k+72
end
a.wrap(n.said or d('ßéeG1 èHĞ¢QEÌÍKVGW×=~AWY.'),k+2,444,20,2)
end
local function b9(k)local b,a9=a.person,A.statNames()local j,aa=a.pager(610,#a0,6)for c=j,aa do
local i=a0[c];local bb=o.k[i[1]]a.card(8,k,464,62,function()n.learn(i)end)if bb then a.box(11,k+3,458,56);a.box(12,k+4,456,54)end
a.bold(20,k+7,(bb and'â— 'or'â—‹ ')..N(i[4]),270,20)
a.text(296,k+9,bb and d('')or a9[i[2]]..' '..b.stats[i[2]]..'/'..i[3],168,16)a.text(20,k+35,N(i[5]),440,16)k=k+66
end
end
local function b4()local b=a.person;local cl,I,ba,a5=n.level()a.header(d('Ğ '),n.nick()..d(' jFeI')..cl..d(' Â·  ')..I..d('  ')..ba)
a.box(16,72,448,14);a.ink(18,74,K(444*O(I,ba)/ba),10)a.wrap(d('úKÎõKJ@GÅäGdAHĞ£FeI@ÜhÍYÒOH÷uYÄ&')..a5..'.',94,444,21,2)
a.tabs({d('Ğ¢æOFä'),a5>0 and d('Ğ£: ')..'+'..a5 or d('Ğ£')})if a.filter==1 then cb(208)else b9(208)end
a.bottom(a.back)end
v.reg('odds',{reset=function()o=aM();n.said=nil end,week_end=aJ,
extra=function()return o end,setExtra=function(I)o=aM();for c,l in pairs(I or{})do o[c]=l end end,deal_cards=function(aB)aB[#aB+1]={d('ßS&FeI')..n.level()..(o.f>0 and d(' jUÏCO!')or''),function()n.said=nil;a.open('train',o.f>0 and 2 or 1)end}end,
screens={train=b4},})
end
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,bM,at,A,P,f=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene
if not f then return end
local C,bE=f.dice,f.say
local e={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}a.Family=e
local bP={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local bN={{'ö'},{'ù'},{'÷Ñ„'},{'ı'},{'Ğ—'},{'Ğ'},{'ö'},{'Ğ›'}}
local function N(l)return d(l[1],l[2])end
local function z()return a.elapsed or 0 end
function e.kidAge(c)return K((z()-c.b)/365)end
local function av(I)return a.year-I.by end
local function bg(ai,ag)local q=ai:match('%S+$')or''if a.ru then
local Q=q:gsub('Ğ°$','')
if Q:match('Ğ¾Ğ²$')or Q:match('ĞµĞ²$')or Q:match('Ñ‘Ğ²$')or Q:match('Ğ¸Ğ½$')then q=ag and Q..'Ğ°'or Q end
local bq=q:match('^(.*)ÑĞºĞ¸Ğ¹$')or q:match('^(.*)ÑĞºĞ°Ñ$')if bq then q=bq..(ag and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return q
end
e.surname=bg
local function aO()local b=a.person;return b.housing~='none'and b.homeCid==B.S(a.hero)and B.S(a.hero)or nil end
function e.together()return e.p and e.p.st>=2 and e.p.cid==B.S(a.hero)end
local function aI()local S={};for u,c in ipairs(e.kids)do if not c.away then S[#S+1]=c end end;return S end
e.atHome=aI
f.ext.love=function(u,l)if e.p then e.p.love=F(e.p.love+l,0,100);return d('Ğ‘ÔİI')..(l>0 and'+'or'')..l..'.'end end
f.ext.bond=function(u,l,j)local c=e.kids[j.k or 0];if c then c.bond=F(c.bond+l,0,100);return c.n..d('&ÔİI')..(l>0 and'+'or'')..l..'.'end end
f.ext.kidcraft=function(u,l,j)local c=e.kids[j.k or 0];if c then c.craft=l end end
f.ext.kidedu=function(u,l,j)local c=e.kids[j.k or 0];if c then c.edu=x(c.edu or 1,l)end end
f.ext.away=function(u,u,j)local c=e.kids[j.k or 0];if c then c.away=true end end
function e.canCourt(H)local b=a.person
return not e.p and H.trust>=45 and A.age(b)>=18 and math.abs(H.age-A.age(b))<=20
end
function e.court(H)local b=a.person
if not e.canCourt(H)then return false end
if b.cash<4 then a.err=d('ùBNRÏÁ ÕÒ$4.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()b.cash=b.cash-4
local Y=C(100)<=20+H.trust/2+(b.stats[5]or 5)*4-(A.trait(b,'scar')and 8 or 0)if not Y then
f.ext.tr(b,-4,{n=H.name})a.Social.lastLine=bE({'{n} Vá&ûĞœfRÓA]HÀDIëtAİVáüHşÉBøQGN å.'},{n=H.name})
b.mood=F((b.mood or 60)-6,0,100)return true
end
e.p={n=H.name,f=H.fem,cid=H.cid,by=a.year-H.age,role=H.role,craft=H.craftId,love=35,st=1,seen=z()}a.log(d('÷'),H.name..d('&òÏCÎO.'))f.push('love_first',{n=H.name:match('^%S+')or H.name,f=H.fem,c=H.cid})
a.screen='scene'return true
end)end
local function a8(cv)local i=e.p
if not i then return end
local h=i.n
e.p,e.due,e.want=nil,nil,false
for u,w in ipairs(at.contacts)do if w.name==h then w.trust=O(w.trust or 14,25)end end
a.log(d('÷'),h..': '..cv)
end
local function bp(ag,as,ai)local D,G=a.day,a.current()local c={n=ai,f=ag,b=z()-as*365,by=a.year-as,m=G,d=O(D,28),bond=as>0 and 35 or 60,done=as,edu=1}e.kids[#e.kids+1]=c
e.due,e.want=nil,false
a.log(d('÷'),d('öãwCòIzI')..ai..'.')
return#e.kids
end
local function bD(ag,t)return N((ag and bN or bP)[(t-1)%8+1])end
local function by(ag,ap)for t=0,7 do
local h,bj=bD(ag,ap+t),false
for u,c in ipairs(e.kids)do bj=bj or c.n==h end
if not bj then return h end
end
return bD(ag,ap)
end
local function cA()return{{{'Ğ“ÚI~Ôø~j$40'},function(b,j)if b.cash<40 then a.err=d('ù $40.');return false end
e.p.st=3
for u,w in ipairs(at.contacts)do if w.cid==B.S(a.hero)then w.trust=F((w.trust or 14)+6,0,100)end end
return f.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},j)end,{'Ğ“OD ÕéëQGÁÿBAÁñM*ÆGF Xôî~F.'}},
{{'ßÆPáRÏÁ j$5'},function(b,j)if b.cash<5 then a.err=d('ù $5.');return false end
e.p.st=3
return f.fx(b,{cash=-5,mood=18,stress=-12,love=14},j)end,{'Ğ§UOthdË*GfòsLAôÖHÀ@+ ML u Éä.'}},
{{'Ğ•ÿÁ '},{love=-8},{'ûĞ¥]Gâ€” ZiK{n}Hâ€” Ğ¯ {Q|Q} ÇAJğ'}},}end
f.add({love_first={must=true,t={'ö Á'},x={'öRô[èGBóÕÆGyB*AÑ„XiH{n} JThÍEê {c}GEVDE[ÜCJ^AEåGàESáHùBqOÈfKËÿPá.'},
o={{{'ÀFYŞEó'},{love=8,mood=14,stress=-10},{'ûşEoJüGâ€”ãTLAduHØBEîCàY.'}},{{'ßTÇECÁGTtz'},{love=12,stress=-6},{'{n}ãÍAf@YKÌH÷ÓCÉUCTLÙIÓ Áä.'}},
{{'Ğ '},{love=10,mood=16},{'÷] MF*RÓ LyHödMLGTtV.'}}}},wedding={must=true,t={'÷'},x={'{n} DKq[AZpSGfuJh&ûĞœdÁ TtwHşh~ëtAXwGÃğ'},o=cA},
quarrel_money={t={'ßZp Ee'},x={'ùBDWCVH{n} {SL|SL} BJo&ûĞ£ XrÚIfYSáHĞ¢d@IXGÛEDK?ü'},
o={{{'÷zIAMSÇz'},{love=7,stress=4,craft={11,1}},{'ùôqAVCWÌBÃDF Lå.'}},{{'úÇ$10 [DÏ'},{cash=-10,love=10},{'{n} WBİÁKG@]C{ÚL|ÚL} ERwÁ.'}},
{{'Ğ¥ÕIóõ'},{love=-14,stress=-4,mood=-8},{'şóI@L*HĞ§OIìÙIÏÁGÒWè.'}}}},quarrel_time={t={'Ğ¢^fhÍ+'},x={'Ğ£íİR]~JH{n} XÜhÍàEëQyHûĞ¯ fEsHĞ¯ EåGÈJZihõ rÏ Låğ'},
o={{{'úDPïoB+'},{love=14,stress=-10,energy=10},{'Ğ¦Q~eIOàEf*ÙHĞ­ÈAEèDw.'}},{{'úÑŠOGJAàEJ@'},{love=2,stress=3},{'{n} ähVHùELÈÁ CMÊ*A[õtML.'}},
{{'ûù ü'},{love=-12,mood=-5},{'Ğ˜ JÎGfXLH÷ÅAWBEU.'}}}},partner_ill={t={'Ğ–'},x={'{n} {oWQ|oWQ}&u pGK=MHû÷ÓEËÁüGâ€” ZiK{|X} AFÍèç.'},
o={{{'ÀÇJBj$9'},{cash=-9,love=12},{'öJ ËÆL MFäGqAhr+.'}},{{'÷VIUÓAÓ+'},{energy=-28,stress=8,love=15,craft={12,1}},{'ùBVõ UIãLHödåCÕÔG.'}},
{{'ÀXÚáGÈËÁ'},{love=-15,mood=-6},{'ÀFHùE{n} {oMO|oMOÌ}GÈìU*RYH÷ÙsT.'}}}},partner_offer={t={'Ğ¥]Cz'},x={'{n} NKÆ&ZKDéDNçõGeA]GÒòÖ~Êø [É+ yøCDJÄHûĞ¯ fMsGÊôTğ'},
o={{{'ûÀ×G^Jõü'},{cash=26,love=4,stress=8},{'ĞœÊøRd*A[TCAÆHÀÆBô.'}},{{'ûúü'},{love=8,mood=6},{'ÀÆEMhÒ[QäCèDH{n} {@Q|@Q} [O IÛGw X.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {æ*|æ*}HùEÏËr fEJ@.'}}}},partner_day={t={'Øë^P'},x={'ùBDWCPNIACH{n} {X*á|X*} A@iKrNÊ+&MOCôÖGTy~àY^e?'},
o={{{'şİÇMÎFtj$7'},{cash=-7,love=14,mood=10},{'Ğ£LHÀ&ÑÈ eGyBÖRòÖCMp*Æ.'}},{{'Ğ§zÒìPáGÈoÔ'},{love=5,mood=4},{'ûĞ¯ åC{o|oÌ}Gâ€”ãÁï{n}Hâ€” ÀFDEo@QÙIğ'}},
{{'ûşeIMä?ü'},{love=-6,mood=3},{'÷AoÔHúqM+RÁ-ëAoôUh.'}}}},leaving={must=true,t={'ÀDRLT'},quiet=true,x={'Ğ§wYíDKqóHûĞ¯ fõGâ€” ZiK{n}Hâ€” ÀFDEÊIÎÒOyEVHşCyBd+ğ'},
o={{{'ÀFŞİPá'},function(b,j)if e.p and C(100)<=40+(b.stats[5]or 5)*4 then e.p.love=32;e.p.seen=z();return d('Ğ§wYRNÕï[TÑ„HĞ­ÈMsO~JGAduBÑÈXV.')end
a8(d('dÛCfz.'));b.mood=x(0,(b.mood or 50)-25);b.stress=F((b.stress or 0)+18,0,100)return d('şóIoÜÌIHĞ¢toÜhõGyBæU.')end},
{{'À+I=DAwY'},function(b,j)a8(d('JDLÆIM-uF.'));b.mood=x(0,(b.mood or 50)-15)return d('ùBDøAdZp*AEMYHÀ× RZw.')end}}},
expecting={must=true,t={'ùrÍÛ'},x={'{n} NÁKhqÉqAZiKfJHı ÙeA*ARÊ=GJ ÿÁãSVGÒÃ+CåÒD=KU.'},
o={{{'úÚIAëøÇ[ç='},{love=14,mood=22,stress=-8},{'÷ÙsAOqMDLHödMDLAÃ@V.'}},{{'÷JqDNŞWQ'},{love=10,energy=-12,craft={4,4}},{'ıWQITèVïIHĞ—PEæT.'}},
{{'ÀiPáGÈDJU'},{love=12,stress=-6},{'ûĞœfåüGâ€” ZiK{n}HöÏÁ Úïà.'}}}},born={must=true,t={'Ğ˜'},x={'ùGQ~yipGîCABóõHÀ@+ iGëy~NSGÈ{à|Á} J*AfZwHúDLÙIìÇ.'},
o=function(u,j)local S={}for t=0,1 do
local h=by(j.f,(j.i or 1)+t*3)S[#S+1]={{h,h},function(b)bp(j.f,0,h);b.mood=F((b.mood or 60)+25,0,100);if e.p then e.p.love=F(e.p.love+10,0,100)end;return d('Ğ¢òIÃ+CzI')..h..d('H÷ÇÃÔ~Y OÈfV.')end}
end
return S
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şÔÄ~yipGQ×ÄCFPGhøÇ ÌH{n}G{m} VGf@iK[hrXFU&{|X} OKÉÄ~FÏ ANSES.'},
o={{{'ÀYÇDÉeKAP'},function(b,j)if b.cash<25 then a.err=d('ùBAAYqÕÒ$25.');return false end
b.cash=b.cash-25
local t=bp(j.f,j.m,j.n);e.kids[t].craft=6
b.mood=F((b.mood or 60)+18,0,100)return bE({'Ğ§N× èrFÏ MLHĞ§N× B{n} {Ë*|Ë*}&ûĞ Rr+BzIQ?ü Ğ‘AAYBuÆIÃ$25.'},j)end},
{{'Ğ£:RdÿÁ f@Z'},{stress=5},{'ÀFÏ BU~DÕ EMHödfuNÕÆ.'}}}},k1={t={'À '},x={'{n} DSGNIBhqëOÕG@iK[ÒAÉ @TÍÉç.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§VCBAhAÉäHÀ@+ ÿÁ J høP.'}},{{'şÇA{Ó+|Ó}'},{bond=5,mood=12},{'{n} {Á|Ì} E[A{Î*|Î*} E=qÌõ&Á.'}}}},
k3={t={'ùU~TQ'},x={'{n} iKAZÁKhrfEOGBËDEi+HşEBLyGEJBÿÁ L.'},
o={{{'Ğ‘ÇBJ+ j$10'},{cash=-10,bond=8,energy=-14},{'öJ ìLéLÈMó ÓHĞ£Q.'}},{{'şÇTDEãä'},function(b,j)if(b.meds or 0)<1 then a.err=d('Ğ›TDBV.');return false end;b.meds=b.meds-1;return f.fx(b,{bond=8,stress=6},j)end,{'ı JVq{n} {Ë*|Ë*} EoJHĞ›RËr[V.'}},{{'úÇèw AfP'},{energy=-30,stress=14,bond=10},{'Ğ¢AUHùBVÁõ {n} {Õ|ÕÌ} Rr[GAdfQ*ÆIEM.'}}}},
k5={t={'À'},x={'ûÀwqWøCfÎV? Àwq^FV? ÀwqqXrLE=?ü {n} oÎÁK]RËZ Bus A[T~ÁK@V.'},
o={{{'úÇ['},{bond=10,energy=-8,kidedu=1},{'ùBiøÇÏ+RdÓAoLÆ.'}},{{'ÀiÇÄC@V'},{bond=9,mood=8},{'Ğ¢òIïÔøBXVGÈWøCìWU.'}},{{'ûöJDGXü'},{bond=-5},{'{n} {Á|Ì}ãJÇqÙsHúA@LA@U.'}}}},
k7={t={'Ğ¨'},x={'{n} {ÖF|ÖFÌ} R ÉHĞ£SQITL&iÑ„QX^ÙTG@AAOAuáé$8HĞ˜ôDIMÍ+GUCëtÅõ.'},
o={{{'÷uJIÃWqj$8'},{cash=-8,bond=6,kidedu=2},{'ö òÖ~eI{n} {ìÁ|ìÌ} × @U&{@L|@L} +GqyEf.'}},{{'Ğ£Ş+BEJ'},{energy=-16,bond=12,kidedu=2},{'Ğ‘d*AEVHÀNÏCZEEûåğ'}},{{'ÀDIMÍED'},{bond=-4,cash=4},{'{n} ëTÍYqA@iKs wGÈÁKrOT.'}}}},
k9={t={'Ğ  '},x={'Ğ—B~q{g} å-ÈçSHûúãÓ BU~MÁHúíMAfzHúíÍD]SüHÀÁéÑÈw^zR @U.'},
o={{{'ú'},{bond=14,mood=10,cash=-3},{'ÀBXLAĞ“=J+HúíSïç.'}},{{'ùAq]~p'},{bond=2,energy=-5},{'{n} YKt=qT~eHĞ“=JRFrAÅÍGÈMO.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢A^ÄHöÓ fPLEÎCûMwğ'}}}},
k11={t={'Ğ§ '},x={'÷ZOtìÁ {v} BHÀWX^ÉñGWeEJSGB{|X}ã@iKfUPGBRZ+.'},
o={{{'özC@J@ÇqZOT'},{bond=12,energy=-14,trust=4},{'ıRNqZOt{Ó|Ó} XLRÓRsF.'}},{{'ØPŞ$4 AMZpS'},{cash=-4,bond=6},{'öOÙ&Aô^Ùsy~ÏäG@J^WV.'}},{{'ù'},{bond=-10,stress=4},{'{n} ÛCf{MLá|ML}HĞ­ÈfYÒAÈGÈûf{J|JÌ}ğ'}}}},
k13={t={'ûödOàEfMOVü'},x={'şóIoÜëGB=~HùBóAT&ûùCYSüH{n} {ÖF|ÖFÌ} BYÒVEAòIDÊVáR~.'},
o={{{'ÀYÕIM óIÕõ oÆç'},{bond=10,mood=8},{'Ğ§N× èroÆñóÕÌIrÆJeÄATAAi+.'}},{{'úDŞÃMy'},{bond=4},{'ı îq{n} {ÖQ|ÖÌ} {Ó|Ó} A{TL|TL}&ûĞ¨BOàğ'}},{{'÷ÚIóIrVQ'},{bond=-12,craft={4,1}},{'Ğ¢òI=KóAA=KJZJ.'}}}},
k15={t={'ı '},x={'{n} DKRÓAYUEFDHûĞœfMBæPHĞ£SQILSGDN ZÁGB^fXõHĞ¢dTt{ÖJ|ÖJ}?ü'},
o={{{'Ğ£SïLCj$45'},{cash=-45,bond=10,kidedu=3},{'ÀÆB *ÿBìYKEsÓHö T+ ËBEhe.'}},{{'öÚIÃÏÁ wÊ'},function(b,j)
local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
local c=e.kids[j.k or 0];if c then c.craft,c.lv=V,x(12,K(ab*0.5))end
return f.fx(b,{bond=12,energy=-8},j)end,{'ÀNh^J@BÖBiÏHödMD*AÁ [UCz.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n} =Åõ {Y*|Y*} WèGBM+ {TL|TL}&ûĞ‘qÆÇÃVğ'}}}},k18={t={'Ğ§wYíqó'},x={'{n} {*|*}RÿHĞœLGÒOqAåKÓ~FÏt{|Ì}HûĞ¯ qÆPHÀJÎğ'},
o={{{'şÇ$30 []'},{cash=-30,bond=14,away=1,mood=-4},{'À× ÁHödÿÁ WELGîCËDEwÑ„p.'}},{{'úÚIA@DS'},{bond=8,away=1,mood=-6},{'ş+BDLEÒè.'}},{{'ÀËŞİPï+'},{bond=-2,mood=4},{'{n} {İLá|İL}HĞ§wYíDKM FPõGuJÄ.'}}}},
k_letter={t={'À  {g}'},x={'ÀNtDLRFH{n} ÍEJ@GE+PCR+ [EAqDFtJhVG]dôÖ.'},
o={{{'úVŞÔÄ Æ+'},{bond=8,stress=-8},{'öd@QAXÆÇADFäHöEzIDJOø.'}},{{'ÀÙÇ$10'},{cash=-10,bond=7},{'Ğ§N× Êø eAóÕÆ&ûıACLåğ'}},{{'ÀÇÃİ'},{bond=10,mood=14,energy=-5},{'{n} {ìL|ìL} [B^A{MO|MOÌ}RÁGÈiQ.'}}}},
k_help={t={'À+ÿIKV'},x={'{n} ÌÁK[DW yóHûĞ¢d{p*|p*} eRÙwXøÇVHùCMğ'},o={{{'À'},{cash=24,bond=4,mood=8},{'ÀiOÇTLÙIÉ=Gw ÎP.'}},{{'öÚIÛE[è'},{cash=4,bond=9,mood=10},{'Ğ§~*AEMU.'}}}},
kin_ill={t={'Ğ¢QàJB +'},x={'û{n} WVH÷JhÍEüHöJéêC{c} NÁKeAòÁ.'},o={{{'ÀÙÇ$20 [Jè'},function(b,j)if b.cash<20 then a.err=d('ù $20.');return false end;b.cash=b.cash-20;e.cure(j.n,92);b.mood=F((b.mood or 60)+4,0,100)end,{'Ğ§N× =Åõ ìB@ÜT&{n} îC{ÉVá|ÉVá}ãRJ+HĞ—XSGŞV.'}},
{{'ÀÙÇTDÏ'},function(b,j)if(b.meds or 0)<1 then a.err=d('Ğ›TDBV.');return false end;b.meds=b.meds-1;e.cure(j.n,80)end,{'ÀÙñBVCHödSLAT.'}},
{{'ùÆPGÈìsVCM+'},function(b,j)e.cure(j.n,55);b.stress=F((b.stress or 0)+10,0,100)end,{'ûÀ@+ü ]CZHĞ¢ÛEÔU.'}}}},kin_parcel={t={'ÀÙñ +'},x={'Ğ¯ÿGuS~TõH{n} {M*|M*}ReGoÄCUAAoÆç&ûùÙGfÑyUHĞœdfsÄğ'},
o={{{'ùVIUAJ'},{rations=2,mood=14,stress=-8},{'úíÔ=CÉHĞ¢CfhV.'}},{{'úJŞÃ@Í$8 AÆ'},{rations=2,cash=-8,mood=16,stress=-10},{'şeA{n} {ÚL|ÚL}GBÆE{SL|SL}ãÙs.'}}}},
kin_help={t={'ş+BË*IÜ'},x={'{n} ÍYFGAÑÈXDJhVHö yøCìÆT&ûĞ¢ DKFÒMNs=GëtÈÁ ]ğ'},
o={{{'ÀÙÇ$12 [Fõ'},{cash=-12,mood=10},{'Ğ¢ òI{q=|q=Á} M øVÓ.'}},{{'ÀËŞÙs~M'},{energy=-5,stress=3},{'ÀOôBN AîHĞ£RÓ M+ ìMÚ.'}}}},
kin_dead={must=true,t={'Ğ§ÁX^JT'},x={'{n}HÀÆEìErMÎOwGTRÁRUHö yóCKZøBKDFELå:RdJôõGyBôLeä.'},
o={{{'ÀÇËDSïj$10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ *dDEÛCõGwRdLHı~JTL å-ÈÏÁ.'}},{{'ØIqÊ'},{mood=-16,stress=4},{'÷BpQBFUGEyø.'}}}},
kin_house={must=true,t={'ıõ  '},quiet=true,x={'Ğ YSQ~ÛCVHù@iéêC{c} òsL õ&+ òIhHöÕA=KëtGÛEOÈfÖYKXDæ.'},
o={{{'úDŞ+ã'},function(b,j)P.addProp(j.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'ùByáC@VAhàEFDHÀÙséXøÇV.'}},{{'ÀFÇAÚIe'},function(b)b.cash=b.cash+120;b.mood=x(0,(b.mood or 60)-8);return'+$120'end,{'ÀçPQIuÿL fÉŞõ.'}}}},
})function e.cure(h,b1)for u,c in ipairs(e.kin)do if c.n==h then c.sick=C(100)>b1 and z()+20+C(30)or nil end end
end
function e.weekCost()local w=0
for u,c in ipairs(aI())do local j=e.kidAge(c);w=w+(j<7 and 2 or j<16 and 3 or 1)end
return w
end
function e.weekIncome()
local i=e.p
if not i or i.st<2 then return 0 end
local bs=false
for u,c in ipairs(aI())do if e.kidAge(c)<3 then bs=true end end
local cz=bM.meanWeeklyWage(B.Cities()[i.cid])or 20
return bs and 0 or x(1,X(cz*0.2))end
local bT={1,3,5,7,9,11,13,15,18}
local bU={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function aJ(b,ad)if not b.alive then return end
local i=e.p
local bt,bA=e.weekCost(),e.weekIncome()b.cash=b.cash+bA
local bc=O(b.cash,bt);b.cash=b.cash-bc
if ad then ad.family=(ad.family or 0)+bA-bc end
if bc<bt then
for u,c in ipairs(aI())do c.bond=x(0,c.bond-3)end
if i then i.love=x(0,i.love-3)end
b.stress=F((b.stress or 0)+6,0,100)if ad then ad.note=d('şV fP*E[sqAu.')end
end
if i then
local bz=z()-(i.seen or 0)local br=i.cid~=B.S(a.hero)if bz>21 or(br and bz>10)then i.love=x(0,i.love-(br and 3 or 2))elseif i.st>=2 and i.love<90 then i.love=i.love+1 end
if i.love<=12 and f.push('leaving',{n=i.n:match('^%S+')or i.n,f=i.f,c=i.cid})then return end
if i.st==2 and i.love>=75 and not i.asked and e.together()and f.push('wedding',{n=i.n:match('^%S+')or i.n,f=i.f})then i.asked=z();return end
if i.asked and z()-i.asked>120 then i.asked=nil end
end
if e.due and z()>=e.due and(not i or e.together())then
e.due=nil
if f.push('born',{f=C(2)==1,i=C(8)})then return end
e.due=z()end
for t,c in ipairs(e.kids)do
local j=e.kidAge(c)for u,T in ipairs(bT)do
if j>=T and c.done<T and not c.away then
c.done=T
if j<=T+1 and f.push('k'..T,{n=c.n,f=c.f,k=t})then return end
end
end
end
if z()<e.gap then return end
local J={}if e.together()then for u,q in ipairs(bU)do J[#J+1]={q,{n=i.n:match('^%S+')or i.n,f=i.f}}end end
for t,c in ipairs(e.kids)do
if c.away and e.kidAge(c)>=18 then J[#J+1]={(c.bond>=60 and b.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=t}}end
end
for u,c in ipairs(e.kin)do
if not c.sick then
local L=av(c)>=62
J[#J+1]={L and C(2)==1 and'kin_ill'or C(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=b.home}}end
end
if#J>0 and C(3)==1 then
local p=J[C(#J)]if p[1]~=e.last and f.push(p[1],p[2])then e.last=p[1];e.gap=z()+26+C(24)end
end
end
local function cq(b)local i=e.p
if i and e.want and not e.due and e.together()and i.love>=50 and(i.f and true or false)~=(b.sex==2)then
if x(i.f and av(i)or 0,b.sex==2 and A.age(b)or 0)<45 and C(4)==1 then
e.due=z()+250+C(25);e.want=false
f.push('expecting',{n=i.n:match('^%S+')or i.n,f=i.f})end
end
for t=#e.kin,1,-1 do
local c=e.kin[t]local j=av(c)if(c.sick and z()>=c.sick)or(j>=70 and C(1000)<=(j-66)*2)then
if not f.push('kin_dead',{n=c.n,f=c.f,c=b.home})then break end
table.remove(e.kin,t)
if#e.kin==0 then
b.noKin=true
f.push('kin_house',{c=b.home})P.syncHousing()end
break
end
end
end
function e.heirs()local S={}for t,c in ipairs(e.kids)do if e.kidAge(c)>=1 then S[#S+1]=t end end
table.sort(S,function(j,aa)return e.kids[j].b<e.kids[aa].b end)
return S
end
function e.continueAs(t)local L,c=a.person,e.kids[t]if not L or L.alive or not c then return false end
return v.tx(function()local aU=x(0,16*365+4-(z()-c.b))local as=K(aU/365)if aU>0 then
local cB=a.year
local D,G,k=a.future(aU)
a.day=D;a.date(G);a.year=k;a.elapsed=z()+aU
for cC=cB+1,k do v.emit('year_end',cC)end
end
local ac=e.kidAge(c)local q={}for aP=1,6 do q[aP]=F(K(((L.stats or{})[aP]or 5)/2+2.5)+C(3)-2,2,9)end
local bu={}if c.craft then bu[c.craft]=c.lv or 14 end
local b={name=c.n..' '..bg(L.name,c.f),sex=c.f and 2 or 1,age=ac,m=c.m or 7,day=c.d or 1,birthY=c.by,stats=q,home=L.homeCid and L.homeCid>0 and L.homeCid or L.home,startCid=B.S(a.hero)or L.home,familyTier=L.cash>=400 and 3 or L.cash>=80 and 2 or 1,
edu=c.edu or 1,cash=x(6,K(L.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=x(1,L.bagType or 1),tent=L.tent,skills={work=10,nav=10,drive=0,count=q[4]*4},crafts=bu,travel=0,alive=true,
weeksExp=0,hasRec=c.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(c),}local ci,ce,b0,bv=P.ownedHome,P.flats,P.bag,a.Under and a.Under.deadNpcs
for u,h in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local G=v.mods[h]if G then
if G.reset then G.reset()elseif G.unpack then G.unpack(nil)end
if G.setExtra then G.setExtra({})end
end
end
P.ownedHome,P.flats,P.bag=ci,ce,b0
if bv then a.Under.deadNpcs=bv end
for u,w in ipairs(at.contacts)do w.trust=x(12,K((w.trust or 14)*0.5))end
local aq,i={},e.p
if i and a.year-i.by<80 then aq[1]={n=i.n,f=i.f,by=i.by};b.noKin=false;b.home=i.cid end
for aP,af in ipairs(e.kids)do
if aP~=t then local w=at.addContact(af.n..' '..bg(L.name,af.f),af.f and d('')or d(''),b.home,0);w.trust=F(40+K(af.bond/3),40,80)end
end
local a6=e.gen+1
e.p,e.kids,e.kin,e.due,e.want,e.gap,e.gen=nil,{},aq,nil,false,z()+30,a6
f.q={}a.person=b
local T=b.home
if B.Cities()[T]and not B.Cities()[T].ghost then a.hero=B.cityHex(T)end
b.start=a.hero;b.startCid=B.S(a.hero)or T
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
B.updateRoutes()P.syncHousing()if a.Past then
a.Past.before={{c.by,d('Ğ YSQ&')..L.name..d('HşVDEËEÃÑ+ C+.')},{a.year,d('ùsDÏ&')..a.dollars(b.cash)..d('G*Á AÅBw.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d('ùLEÓİÚQU~AMCFSQ&')..L.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d('ùZCMWO'),b.name..d(', ')..ac..d(' HĞ–IËWVá.')..(as>0 and d(' ÀFEV&')..as..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local bX={{'DæèVÊ'},{'Á '},{' '}}local function cs(b,i)local aN=B.S(a.hero)==i.cid
local aH={}local function au(M,aD)aH[#aH+1]={M,aD}end
au(d('öNRÏÁ j2 G$3'),function()if not aN then a.err=i.n..d(' ÁKÃêC')..B.title(B.Cities()[i.cid])..'.';return end
if i.day==z()then a.err=d('÷àYRdîCËQANRz.');return end
if b.cash<3 then a.err=d('ù $3.');return end
if not a.Week.spend(120)then return end
v.tx(function()b.cash=b.cash-3;i.day,i.seen=z(),z();i.love=F(i.love+5,0,100);b.mood=F((b.mood or 60)+8,0,100);b.stress=x(0,(b.stress or 0)-10)end)
a.err=d('Ğ¥ . Ğ‘ +5.')end)au(aN and d('ÀYFtj$8GJé=Åõ')or d('ÀÆErMÎ+ j$8'),function()if(i.gift or-9)>z()-7 then a.err=d('ÀYFtîC [Ñå~=Å.');return end
if b.cash<8 then a.err=d('ù $8.');return end
v.tx(function()b.cash=b.cash-8;i.gift,i.seen=z(),z();i.love=F(i.love+8,0,100)end)a.err=d('Ğ‘ +8.')end)if i.st==1 then
au(d('Ğ–Şz'),function()
if not aN or not aO()then a.err=d('ùîÒ*ÁéYU ê.');return end
if b.housing=='rent'and P.lease and P.lease.kind=='dorm'then a.err=d('ö uÿSAÏÁ fMQÚ.');return end
if i.love<60 then a.err=d('ßU&Õ[ÔİI60.');return end
v.tx(function()i.st=2;i.love=F(i.love+6,0,100);a.log(d('÷'),i.n..d('&òIÁRz.'))end)end)
else
if not aN and aO()then
au(d('ÀÇòÇõÎ'),function()if i.love<50 then a.err=d('ùî[ÔİI50.');return end
if b.cash<15 then a.err=d('ÀN× DK$15.');return end
v.tx(function()b.cash=b.cash-15;i.cid=B.S(a.hero);i.love=i.love-5;i.seen=z();a.log(d('÷'),d('÷w^òLBÃê ')..B.title(B.Cities()[i.cid])..'.')end)end)end
if(i.f and true or false)~=(b.sex==2)then
au(e.due and d('Ğ–Á Á')or e.want and d('Ğ¥@ æÁT&Î')or d('Ğ¥@ æÁT&V'),function()if e.due then a.err=d('úDLÙI=Å&')..x(1,K((e.due-z())/7));return end
v.tx(function()e.want=not e.want end)end)end
end
au(d('ßDPá'),function()a.confirm(d('ßDPá?'),d('öNÕIÑÈÍQHşVAİÕïRÓ.'),function()v.tx(function()a8(d('JDLÆ.'))end);a.screen='family'end,d('ßDPá'))
end)return aH
end
local function b5()local b=a.person
a.header(d('÷'),e.gen>1 and d('MWOC')..e.gen or nil)local k,i=72,e.p
if i then
a.card(8,k,88,94);a.Face.who(11,k+5,0.8,{name=i.n,fem=i.f or false,age=av(i),cid=i.cid},i.love>=70 and 1 or i.love<30 and 2 or nil)
a.bold(106,k+4,i.n..', '..av(i),360,22)a.text(106,k+34,N(bX[i.st]),360,17)a.text(106,k+60,d('Ğ‘ÔİI')..i.love,130,17);a.box(240,k+64,226,12);a.ink(242,k+66,K(222*F(i.love,0,100)/100),8)k=k+102
for u,r in ipairs(cs(b,i))do a.btn(8,k,464,48,r[1],r[2]);k=k+54 end
else
k=a.wrap(d('ÀdMñVHıBZNCİ=K45GÃJZpCrQZ+ MSïûÀÇ[ÎOğ'),k,444,24)+8
end
a.line(14,k+2,466,k+2);k=k+10
local h=#e.kids
local ct=x(1,K((570-k)/56))local j,aa=a.pager(650,h,O(ct,5))for t=j,aa do
local c=e.kids[t]a.card(8,k,464,50,function()e.sel=t;a.screen='kid'end)a.Face.draw(12,k+2,0.41,a.Face.kid(c),e.kidAge(c))a.bold(62,k+13,c.n..', '..e.kidAge(c),146,20)
a.text(210,k+15,c.away and d('ÁK@ÅU')or d(''),130,16)a.box(346,k+18,90,12);a.ink(348,k+20,K(86*c.bond/100),8)a.bold(446,k+8,'â€º',22,28)k=k+56
end
local aq={}for u,c in ipairs(e.kin)do aq[#aq+1]=c.n..' ('..av(c)..')'end
if h==0 then k=a.wrap(#aq>0 and d('Ğ YSQ&')..table.concat(aq,', ')..'.'or d('Ğ YSQ~îCV.'),k,444,22)+4 end
local M=B.city(a.hero)if M and(M.class or 1)>=2 and h<5 and(aO()and(b.housing=='own'or(i and i.st>=2)))then
a.btn(8,O(k,592),464,50,d('öÚIæÁñ ìõë'),function()if e.adoptDay and z()-e.adoptDay<30 then a.err=d('ö ìõKZKfèÿCJBÃÊø.');return end
local s=C(2)==1
v.tx(function()e.adoptDay=z();f.push('adopt',{n=by(s,C(8)),f=s,m=3+C(6)})end)
if f.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local bl={{'Sï+'},{'YKÃW'},{'ÿ'},{'OóSV'}}local function b8()local b,c=a.person,e.kids[e.sel]
if not c then a.screen='family';return end
local j=e.kidAge(c)a.header(c.n..', '..j,(c.f and d(' ')or d('F*ï'))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),j,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d('Ğ‘ÔİI')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,K(326*F(c.bond,0,100)/100),8)local k=a.wrapAt((j<7 and d('ÀñÁ O&TGzOøGZ.')or d('Ğ£Á: ')..N(bl[c.edu or 1])..'.')
..(c.craft and' '..d('Ğ¢=KtÅ&')..A.craftName(c.craft)..'.'or'')..d(' Ğ•ôhBIoySáGÒËWŞqBÑåEQZT.'),136,124,330,24)+16
k=x(k,212)if c.away then
a.btn(8,k,464,62,d('ùÆÇÆEj30 '),function()if(c.day or-9)>z()-7 then a.err=d('ÀÆEîCÃ.');return end
if not a.Week.spend(30)then return end
v.tx(function()c.day=z();c.bond=F(c.bond+4,0,100)end)
a.err=d('Ğ‘ +4.')end)else
local function bL(co,bw,aD)return function()if not aO()then a.err=d('şVA+GBÖé].');return end
if c.day==z()then a.err=d('ùBàY^PS&ÇMJ.');return end
if b.energy<bw+5 then a.err=d('ùCPÍYFD.');return end
if not a.Week.spend(co)then return end
v.tx(function()c.day=z();b.energy=b.energy-bw;aD()end)end
end
a.btn(8,k,464,62,j<10 and d('Ğ˜ Â· 1 ')or d('ÀÚIAMZpŞj1 '),bL(60,4,function()c.bond=F(c.bond+4,0,100);b.stress=x(0,(b.stress or 0)-8);b.mood=F((b.mood or 60)+6,0,100);a.err=d('Ğ‘ +4,  -8.')end))
if j>=8 then
a.btn(8,k+70,464,62,d('Ğ£ŞÏwqwÊqj2 '),bL(120,10,function()local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
if c.craft~=V then c.craft,c.lv=V,0 end
c.lv=O(x(5,K(ab*0.7)),(c.lv or 0)+1);c.bond=F(c.bond+2,0,100)
a.err=A.craftName(V)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function b6()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d('ıÈËWS'))local k=a.wrap(d('ş+GÅEAÿAİÕïwGeABÖV+ M]íåHşWGWUDIAzE[J@CKzCrË~õHĞ•ôæÁUtLGËKYGMñwqfÆMOï16.'),92,444,26)+14
for h,t in ipairs(e.heirs())do
if h<=5 then
local c=e.kids[t]a.card(8,k,464,70,function()e.continueAs(t)end)a.bold(20,k+9,c.n..', '..e.kidAge(c),400,22)a.text(20,k+40,N(bl[c.edu or 1])..(c.craft and' Â· '..A.craftName(c.craft)or'')..d(' jÔİI')..c.bond,410,17)
a.bold(446,k+18,'â€º',22,28)k=k+78
end
end
a.btn(8,706,464,58,d('ù'),a.go('bio_end'))end
local function al()e.p,e.kids,e.kin,e.want,e.due,e.gap,e.gen,e.sel,e.last,e.adoptDay,e.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function e.begin(b)al()f.rng=1+(a.seed*7+11)%99991
if b.noKin then return end
local ac=A.age(b)for t,s in ipairs({true,false})do
local j=ac+19+C(14)if j<78 and not(b.noDad and not s)then e.kin[#e.kin+1]={n=s and d('Ğœ')or d('úø'),f=s,by=a.year-j}end
end
end
v.reg('family',{reset=al,week_end=aJ,day_step=function(b)local G=a.current()if e.mon~=G then if e.mon then cq(b)end;e.mon=G end
end,extra=function()return{p=e.p,k=e.kids,o=e.kin,w=e.want,d=e.due,g=e.gap,n=e.gen,l=e.last,a=e.adoptDay,m=e.mon}end,
setExtra=function(I)al()e.p,e.kids,e.kin,e.want,e.due=I.p,I.k or{},I.o or{},I.w or false,I.d
e.gap,e.gen,e.last,e.adoptDay,e.mon=I.g or(a.elapsed or 0)+20,I.n or 1,I.l,I.a,I.m
if not I.o and a.person and(a.elapsed or 0)>0 then e.begin(a.person)end
end,deal_cards=function(aB)local i,h=e.p,#aI()aB[#aB+1]={d('÷: ')..(i and i.n..(h>0 and d('GV~+&')..h or'')or h>0 and d('V~+&')..h or#e.kin>0 and d('')or d('MñOy')),a.go('family')}
end,screens={family=b5,kid=b8,heir=b6},})
end
do
local a=v.V
local K,O,x,X,F=v.math.fl,v.math.min,v.math.max,v.math.round,v.math.clamp
local d=a.L
local B,A,P,bY,f=a.World,a.Hero,a.Items,a.Store,a.Scene
if not f then return end
local C=f.dice
local function N(l)return d(l[1],l[2])end
local m={gap=30,mon=nil,workDay=-1,free=300}a.Home=m
local a1={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úê A'},16,{'r^EI2 ñÃ=ÅõéÌZõ'}},
{'furn',{'ĞœQI^*øZ'},22,{' ø +20%'}},{'power',{'Ğ­izÏ'},40,{'  :  +2  '},1900},{'pipes',{'öYËY AhX'},46,{' +2  õ,  -1  '},1885},
}m.UP=a1
local aZ,bm,bQ=12,6,4
m.MAX_ROOMS=aZ
local bn={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'NO~oJ@tEhwqwÊ'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ı'},36,{' +1  õ,  Ñ   '}},{'rent',{'ı+PB*ø'},26,{'*ø PKTõ =ÅõGEAMyU'}},
{'dorm',{'ı'},34,{'VCyä&YéMpBJBÛGUrDæ'}},{'shop',{'Ğœ'},70,{'eBM GÛEòÖ~Ñë;éÛ+ êCPKÛ'},true},
{'plant',{'Ğ¦'},95,{'eBM ËYDÏGÛEòÖ~Ñë; &XDFOC-2'},true},{'bath',{'Ğ‘'},36,{'Nd-3 TRN; ÛEòÖ~Ñë'},true,nil,true},
{'garage',{'Ğ“'},55,{'dfõGwKÏC; ÛEòÖ~Ñë'},true,1905,true},}m.ROOMS=bn
local ay={}for u,r in ipairs(bn)do ay[r[1]]=r end
function m.roomName(c)return c=='empty'and d('ÀD^+P')or N(ay[c][2])end
function m.total(g)local h=0;for u,s in ipairs(m.rooms(g))do h=h+#s end;return h end
function m.count(g,ae)local h=0;for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if c==ae then h=h+1 end end end;return h end
function m.shape(g)local M={};for c,s in ipairs(m.rooms(g))do M[c]=#s end;return M end
local function bF(g)local r,W=g.r,g.up
for u,c in ipairs({'bath','garage'})do
if W[c]then
W[c]=nil
local h,T=0,nil
for u,s in ipairs(r)do h=h+#s end
for w,l in ipairs(r[1])do if l=='empty'then T=w end end
if not T and h<aZ and#r[1]<bm then T=#r[1]+1 end
if not T then for u,cu in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for w,l in ipairs(r[1])do if l==cu then T=T or w end end end end
if T then r[1][T]=c end
end
end
end
function m.rooms(g,bf)if g.r then if g.up and(g.up.bath or g.up.garage)then bF(g)end;return g.r end
local aY=a.Market
bf=bf or g.tp and aY and aY.HOMES[g.tp]and aY.HOMES[g.tp][8][1]or{2,1}local aw,r={},{}for s,h in ipairs(bf)do r[s]={};for w=1,h do r[s][w]='empty';aw[#aw+1]={s,w}end end
local W=g.up or{}local function a4(ae)for u,bH in ipairs({'empty','living','kitchen','bed'})do
if bH=='bed'and ae=='rent'then return end
for u,b in ipairs(aw)do if r[b[1]][b[2]]==bH then r[b[1]][b[2]]=ae;return end end
end
end
if#aw>1 then r[#r][#r[#r]]='bed';a4('kitchen');if#aw>2 then a4('living')end else r[1][1]='bed'end
for u,c in ipairs({'work','books','nursery','lodger'})do if W[c]then a4(c=='lodger'and'rent'or c);W[c]=nil end end
if W.beds then for u,b in ipairs(aw)do r[b[1]][b[2]]='dorm'end;W.beds=nil end
if g.mode=='beds'then g.mode='rooms'end
g.r=r
if g.up and(g.up.bath or g.up.garage)then bF(g)end
return r
end
local an={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function m.ownRooms(g)local h=0;for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if not an[c]then h=h+1 end end end;return h end
function m.roomIncome(g,M)if not M or M.ghost then return 0 end
local W,aR=g.up or{},{}
for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do
if an[c]then
local l=an[c]if c=='shop'then l=l*(0.6+0.2*(M.class or 1))elseif c=='plant'then l=l*(W.power and 1.2 or 0.8)else l=l*(W.furn and 1.2 or 1)end
aR[#aR+1]=l
end
end end
table.sort(aR,function(j,aa)return j>aa end)
local aV=0
for c,l in ipairs(aR)do aV=aV+l*(c>6 and 0.7 or 1)end
if aV==0 then return 0 end
return x(1,X((P.weeklyRoomRent(M)or 6)*aV*(0.5+0.06*g.cond)*(1+(W.pipes and 0.12 or 0)+(W.power and 0.08 or 0)+(W.stove and 0.05 or 0))))end
local function be(g,ak)
local b=a.person
if g.cond<4 then a.err=d('÷XLBw&İOC+BOC4.');return false end
if b.cash<ak then a.err=d('ùCPÍ')..a.dollars(ak-b.cash)..'.';return false end
return true
end
function m.setRoom(g,s,w,ae)local aG,D=m.rooms(g)[s],ay[ae]if not aG or not aG[w]or not D or aG[w]==ae then return false end
if D[7]and not a.Market.hasYard(g)then a.err=d('ö hCÑÈfMDFS&ÕeãÏ~+.');return false end
if D[6]and a.year<D[6]then a.err=d('Ğ­åEÿÁ fìLHÀYSCE')..D[6]..d(' .');return false end
if D[5]and s>1 then a.err=d('Ğ­ÈÒÛE[ò+ Ñë.');return false end
if an[ae]and not an[aG[w]]and not g.tenant and g==m.here()and m.ownRooms(g)<=1 then a.err=d('Ğ­ÈMs^+PGCÁCdÓ.');return false end
if not be(g,D[3])then return false end
return v.tx(function()
local b=a.person
b.cash=b.cash-D[3];aG[w]=ae
b.mood=F((b.mood or 60)+3,0,100)return true
end)end
function m.allLet(g,ae)local h=0
for u,s in ipairs(m.rooms(g))do for u,c in ipairs(s)do if not an[c]then h=h+1 end end end
local ak=h*ay[ae][3]return h,ak,function()
if not be(g,ak)then return false end
return v.tx(function()a.person.cash=a.person.cash-ak
for u,s in ipairs(g.r)do for w,c in ipairs(s)do if not an[c]then s[w]=ae end end end
return true
end)end
end
function m.canAdd(g,s)local r=m.rooms(g)if not a.Market.hasYard(g)or m.total(g)>=aZ then return false end
if s==#r+1 then return s<=bQ end
return r[s]~=nil and#r[s]<(s==1 and bm or#r[s-1])end
function m.addCost(y,s)return x(16,X((P.homePrice(B.Cities()[y])or 300)*(s>1 and 0.19 or 0.22)))end
function m.addRoom(g,y,s)local ak=m.addCost(y,s)
if not m.canAdd(g,s)or not be(g,ak)then return false end
return v.tx(function()a.person.cash=a.person.cash-ak
local r=m.rooms(g)r[s]=r[s]or{}r[s][#r[s]+1]='empty'g.f=(g.f or 1)+0.18
g.upkeep=(g.upkeep or 4)+1
a.log(d('ş'),(s>1 and d('ùZ^+PBXóGàE')or d('ÀiDFñ@ZG+XK'))..m.total(g)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function m.upName(Z,y)if Z[1]=='stove'then return a.modernTown(y)and d('Ğ‘PæA@O')or d('ù ')end
if Z[1]=='garden'and a.modernTown(y)then return d('÷  ø')end
if Z[1]=='power'and a.year>=1945 then return d('ùZ^ËYT')end
return N(Z[2])end
function m.target()local y=B.S(a.hero)if not y then return nil end
for u,g in ipairs(P.props(y))do if g==a.estate then return g,y end end
return m.here()
end
function m.here()local b,y=a.person,B.S(a.hero)local g=y and P.ownedHome[y]if g and not g.tenant and b.housing=='own'then return g,y end
end
function m.has(g,c)return g~=nil and m.count(g,c)>0 end
local function U(g,c)return g and(g.up and g.up[c]or ay[c]and m.count(g,c)>0)end
local function bJ(b)local V,ab=4,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
return V,ab
end
function m.buildKey(c)for t,Z in ipairs(a1)do if Z[1]==c then return m.build(t)end end end
function m.build(t)local Z,b=a1[t],a.person
local g,y=m.target()
if not g or U(g,Z[1])then return false end
if Z[5]and a.year<Z[5]then a.err=d('Ğ­åEÿÁ fìLHÀYSCE')..Z[5]..d(' .');return false end
if g.cond<4 then a.err=d('÷XLBw&İOC+BOC4.');return false end
if b.cash<Z[3]then a.err=d('ùCPÍ')..a.dollars(Z[3]-b.cash);return false end
return v.tx(function()b.cash=b.cash-Z[3]g.up=g.up or{};g.up[Z[1]]=1
b.mood=F((b.mood or 60)+8,0,100)a.log(d('ş'),m.upName(Z,y)..d(': .'))
return true
end)end
function m.evening()local b=a.person
local g=m.here()if not U(g,'work')then return false end
if m.workDay==a.elapsed then a.err=d('ùBàYRNDtuYe fV&@.');return false end
if b.energy<20 then a.err=d('ùCPÍYFD.');return false end
if not a.Week.spend(180)then return false end
return v.tx(function()local w,ab=bJ(b)local aS=2+K(ab/12)+C(2)m.workDay=a.elapsed
b.energy=b.energy-15;b.cash=b.cash+aS
A.gainCraft(b,w,1)a.err=A.craftName(w)..': +$'..aS..d(',  +1')
return true
end)end
f.ext.cond=function(u,l)local g=m.here();if g then g.cond=F(g.cond+l,1,10);return d('ş ')..(l>0 and'+'or'')..l..'.'end end
f.add({leak={t={'ı'},x={'ùõ rMWñLBòh^THı q îCPÍ[TDõõGsEAhqõõ Éç.'},
o={{{'ùÚIFQÿñj$14'},{cash=-14,cond=1},{'úíXÁéÜC=EAçJÒuÁ à.'}},{{'Ğ›×IÓ+'},function(b,j)local Y=C(100)<=45+(b.crafts[4]or 0);return f.fx(b,Y and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},j)..(Y and d(' ÷! À.')or d(' ödD*ÆIDæGw MÆ.'))end},{{'ÀYDŞÿÁ YÒsF'},{cond=-1,stress=4},{'ùõ hBJÍ[ÁJHĞœQY^YUuJX.'}}}},
mice={t={'Ğœ'},x={'ıå-ÈËÜ trÉM~Aİ* oÆq Á åHÀEUÓ BDU~UGTtA@èõ.'},
o={{{'ØzA@'},{mood=8,stress=-4,cash=-2},{'ıKM@Q [G[hrAÁãPHùEAÔ.'}},{{'ØŞÿQ'},{energy=-12,craft={4,1}},{'şÚXøÇÿQHşhøPõRdİ*A hO.'}}}},
wall={t={'Ğ§ÈBu'},x={'úA@ÔGBM OAVdMZ~ÎUDGVä~iUtAoWeX^O.'},
o={{{'ö '},function(b,j)local r=C(3);return f.fx(b,r==1 and{cash=18,mood=8}or r==2 and{mood=10}or{cond=-1},j)..(r==1 and d(' Ğ¢Ó DBñrVÓ.')or r==2 and d(' Ğ¢Ó L WZÄ~WPHúíLá.')or d(' Ğ¢Ó BÉHĞ¢òI[Ã+P.'))end},{{'÷JOIiUtAoS'},{mood=8,stress=-5},{'Ğ ÆUtMÊ*AÃJçHùBÁ ÑåKC+GÛErÑ„Ì+.'}}}},
lodger={t={'Ğ–ø'},x={'ö *ø GPKZw^AÉ ËKu YU&ÒôMDŞÃ+PCOU?'},more={{'Ğ˜DÉeKîCDK[ÔøGM Á.'},{'Ğ˜JÍGEàEZÓGûMğ'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢òIËCİXÔhõïMRAXHù@pCrë+.'}},{{'ĞœUGÒB$6'},{cash=6,mood=4},{'úíoP*ãJqAJ å-ÈFOU.'}},{{'ù'},{mood=-4},{'ÀOÒ×ÔHĞ–*ø EJ DKLøÓAEDW.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯^æ*B@JïBCY:RVAK[wGÙsAìUáKÁBA@KrX.'},
o={{{'ßÇÙs'},{trust=8,fame=4,mood=8},{'ĞœÊøRrÿLAhACTAÃJÄ F.'}},{{'ú×A[ÜU'},{cash=11,energy=-14},{'ı*AÁHşCNÖGû^zUDğ'}},{{'öŞhe'},{rations=4,energy=-10},{'şhøÇUHıÜtEÚXøP.'}}}},
guests={t={'À'},x={'÷  M TtRroQÆIeGÃóIDèKèÿH÷àY^F&LO~FDeOGuVPQIAÎB uÿzBMÿ.'},
o={{{'şÇuÿzq$25'},{cash=-25,fame=14,mood=8},{'ö ìõCM*ÆIUÖCYÌHĞ˜RBÑ„Ó*Gry.'}},{{'şÇuVPQõ $30'},function(b,j)if b.cash<30 then a.err=d('ù $30.');return false end;local Y=C(5)<=2;return f.fx(b,{cash=Y and 45 or-30,mood=4},j)..(Y and d(' Ğœñ^DATåAMÌ! öBW^îCÊ.')or d(' ĞJKVQHĞ­È JK^DATåä.'))end},{{'ùyEfìOP'},{fame=-4,stress=-2},{'Ğ—Bóõ WEM*GÈ ORUP.'}}}},
})local function aJ(b,ad)for u,p in ipairs(P.allProps())do
local y,g=p[1],p[2]local M=B.Cities()[y]if not g.tenant and g.cond>=3 then
local h=m.roomIncome(g,M)if h>0 then
b.cash=b.cash+h;g.wear=(g.wear or 0)+1
if ad then ad.earned=ad.earned+h end
end
end
if U(g,'garden')and a.current()>=5 and a.current()<=10 and y==B.S(a.hero)then
local ah=bY.swapActiveTown(y)if(ah.locker[1]or 0)<12 then ah.locker[1]=(ah.locker[1]or 0)+2;ah.dirty=true end
end
end
local g=m.here()if g then
local bG=m.count(g,'books')
if bG>0 then local w,ab=bJ(b);if ab>0 then A.gainCraft(b,w,O(2,bG))end end
if U(g,'gym')then A.heal(b,1)end
if U(g,'office')then A.gainCraft(b,16,1)end
if U(g,'stove')and(a.current()>=11 or a.current()<=3)then A.heal(b,1)end
if U(g,'pipes')then A.heal(b,2)end
if U(g,'nursery')and a.Family then for u,c in ipairs(a.Family.atHome())do c.bond=O(100,c.bond+1)end end
end
if(a.elapsed or 0)<m.gap then return end
local J={}if g then
J={'mice','wall'}if g.cond<=7 then J[#J+1]='leak';J[#J+1]='leak'end
if U(g,'rent')then J[#J+1]='lodger'end
if U(g,'garden')and(a.current()==9 or a.current()==8)then J[#J+1]='orchard';J[#J+1]='orchard'end
end
if b.cash>=600 and B.S(a.hero)then J[#J+1]='guests'end
if#J>0 and C(3)==1 then
local c=J[C(#J)]
if c~=m.last and f.push(c,{})then m.last=c;m.gap=(a.elapsed or 0)+35+C(30)end
end
end
function m.monthTax(b)local a3=-1
a3=a3+#P.allProps()return x(0,X((b.cash-m.free)*0.015))+x(0,a3)*4
end
local function b2(b,ad)
local g=m.here()if g then
if U(g,'stove')and(a.current()>=11 or a.current()<=3)then b.energy=O(100,b.energy+5)end
if U(g,'bed')then b.energy=O(100,b.energy+4)end
if U(g,'kitchen')then b.satiety=O(100,b.satiety+5)end
if U(g,'living')then b.mood=O(100,(b.mood or 60)+2)end
if U(g,'gym')then b.stress=x(0,(b.stress or 0)-1)end
if U(g,'plant')then b.mood=x(0,(b.mood or 60)-2)end
if U(g,'power')then b.mood=O(100,(b.mood or 60)+2)end
if U(g,'pipes')then b.stress=x(0,(b.stress or 0)-1)end
if U(g,'bath')then b.stress=x(0,(b.stress or 0)-3)end
end
local G=a.current()if m.mon~=G then
if m.mon then
local bh=O(b.cash,m.monthTax(b))if bh>0 then b.cash=b.cash-bh;if ad then ad.tax=(ad.tax or 0)+bh end end
end
m.mon=G
end
end
local function b7()local g,y=m.target()if not g then a.screen=B.S(a.hero)and'housing'or'map';return end
a.House.screen(g,y)end
local function al()m.gap,m.mon,m.workDay,m.last=30,nil,-1,nil end
v.reg('home',{reset=al,day_step=b2,week_end=aJ,extra=function()local W={}for y,g in pairs(P.ownedHome)do if g.up then W[y]=g.up end end
return{u=W,g=m.gap,m=m.mon,w=m.workDay,l=m.last}end,setExtra=function(I)al()for y,W in pairs(I.u or{})do if P.ownedHome[y]then P.ownedHome[y].up=W end end
m.gap,m.mon,m.workDay,m.last=I.g or(a.elapsed or 0)+30,I.m,I.w or-1,I.l
end,screens={home_up=b7},})
end
