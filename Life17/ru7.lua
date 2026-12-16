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
w.trust=F((w.trust or 14)+l,0,100)return w.name..d(':wPV')..(l>0 and'+'or'')..l..'.'
end
end
end
f.ext.fame=function(u,l)local w=B.S(a.hero);if w and a.Politics then a.Politics.addFame(w,l);return d('Ğ˜ ')..(l>0 and'+'or'')..l..'.'end end
f.ext.rec=function(b)b.hasRec=true;return d('Ğ•F rYf[ø.')end
function f.options(p)local D=f.defs[p.k]return type(D.o)=='function'and D.o(a.person,p.a)or D.o
end
function f.choose(t)local p,b=f.q[1],a.person
if not p or p.r then return false end
local af=f.options(p)[t]if not af then return false end
local R=af[2]
if type(R)=='table'and(R.cash or 0)<0 and b.cash<-R.cash then
a.err=d('ùV@*OKf:DT ')..a.dollars(-R.cash);return false
end
return v.tx(function()local aW=''if type(R)=='function'then
local r=R(b,p.a)if r==false then return false end
aW=type(r)=='string'and r or''elseif R then aW=f.fx(b,R,p.a)end
local D=f.defs[p.k]local aT=af[3]and f.say(af[3],p.a)or''if a.Odds then a.Odds.xp(1)end
p.r=aT..(aT~=''and aW~=''and'\n'or'')..aW
if p.r==''then p.r=d('Ğ¢LBÎ~J.')end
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
local aX={{1,1,'newyear',{'ù '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ş '}},
{6,24,'fires',{'ùëNE'}},{9,28,'fair',{'Ğ¯ÜMjE'}},{11,8,'memory',{'ş '}}}f.add({newyear={t={'ù '},x={'òE {c}ÈBwÔOGãCXÿ ÁMAdÜÆ ø,L MÕSQ=COCES.'},
more={{'Ğ§y^ÔÏŞJ +=øFÔGùHÈAI.'},{'÷Ú Á ETèRTäWH SpMZJ.'},{'şOpí[J MUÙwAæÆGöEVHê.'}},
o={{{'ãÒFBHLR@FBeq $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷&DV@×X,BÎJ^ ÿMGôJuèQe.'}},
{{'öNOÓ ×ÖLRNLH'},{stress=-14,mood=5},{'ìpJ +AÿWYHÒV[JuGìXÊOr.'}},{{'ãñFhÔTÓR[Ç'},{cash=7,energy=-18,mood=4},{'ş@øF ÏFKP,K@øF ÏF õië*.'}}}},
thaw={t={'À '},x={'ãCNVBXfÛõ GĞ‘JÆÍä,BÚ iÒ,K]VêBWHB&Ú.'},
more={{'Ğ§ßXËXRÖó^ÉÑIGò],BáT.'},{'Ğ›Á^ rVrÛBCÏÆ Y,LAVZ+áJ ûIî'}},
o={{{'özF^BHpBíç'},function(b,j)local Y=C(10)<=(b.stats[1]+b.stats[5]+1)/2
return f.fx(b,Y and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},j)..(Y and d(' ÷A! úUAJÇ,LËL  êŞ[J.')or d(' şBDV@×X ~ÕUGÄHAAÎJ.'))end},
{{'Ğ•FdJÆ,RMKõ'},{satiety=40,mood=8},{'ãBeiËBJuBBÁ*.'}},{{'tç+FhB Ìç,BèB+Ju'},{trust=10,stress=-8},{'öàHKfŞhŞÿUCPïçGìjJ.'}}}},
labour={t={'ş '},x={'ãjJø^ÛJRXT,QN rOÅOQL H VÜGÄ]LÉNPÇVZÒ:BSñDHDVIÃ*OWECM.'},
more={{'÷*ÒÔÃäÔM@OWMQUwJuArfGôVSDVX.'},{'Ğ—=TøCP*jJø,LëX=p~A GĞ¢LCJ.'}},
o={{{'Ğ˜×ACP] '},{fame=6,mood=8,energy=-8},{'öyBñ Ñ„HIÑ„Gì iÛJ.'}},{{'tÓBBeçKP'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şhF JGöÛMdO f.'}},
{{'ÀEFAuCIU'},{energy=25,stress=-8},{'Ğ›ÏWH iTBÎ~FAÊæF Å[.'}}}},fires={t={'ùëNE'},x={'÷ÜëEMğGÄÍEÕ {c}pJëNÒ,KÇLCUCOAfÇ,B*+Çé]õhWHéJp I@ç.'},
more={{'ò]WH^Á øHCEUMWIÃíÌOGãÖQTèI.'},{'ãAÕ Ü,LÍXB HSdPí MhAç.'}},
o={{{'ÀÒÛFÊPåëNÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'tÕ@pç~u,ğË OJèI].'}},{{'÷IF øzÆVIï'},{meds=1,health=3,energy=-8},{'Ğ‘MAC~RI~sûĞ­HDVEÃWÑH EÃBeî'}},
{{'Ğ˜MF øHCEUM'},function(b,j)local bB=C(12)==1
return f.fx(b,bB and{cash=25,mood=10}or{mood=5,energy=-8},j)..(bB and d(' tCEUY zëÏÁGĞ§Q,DV=ODH.')or d(' Ğ¦OMDOGÄHËAÎJWMAØÁBø.'))end}}},
fair={t={'Ğ¯ÜMjE'},x={'ÀXÿDV=F:AWÁ,REh*WMÅ&^QJT GĞ¢õhKVÌWYDßSÈDT.'},
more={{'Ğ¢-eo&UøAåJ^K *MGöHId~KÍÕN Ö=.'},{'÷~RUÜO^Y@&õLŞoÈRM@F SÉ.'}},
o={{{'ÄNu^ q $8'},{cash=-8,rations=5,mood=4},{'ĞœM,BX,BÁÆVXÇGÀE[øwÍFQrÖ.'}},{{'öØFpé~]BB] ræX'},function(b,j)
local V=0
for u,l in pairs(b.crafts or{})do V=x(V,l)end
local h=3+K(V/5)+C(4)return f.fx(b,{cash=h,energy=-16,fame=3},j)..d(' ıAPé~]QN.')end},{{'tØÓ $5^dREh'},function(b,j)
if b.cash<5 then a.err=d('ù $5.');return false end
local bK=C(5)<=2
return f.fx(b,{cash=bK and 8 or-5,mood=8},j)..(bK and d(' öéCPïGúØ&ÆQØTJuRæF.')or d(' öwwëÒ*LBÁKXpYfÆ.'))end}}},
memory={t={'ş '},x={'öÍEV{c}ÈLIOÉMGĞ£ MñBL=çBH õLÊ*õA,RQPe.'},
more={{'úTLŞä*JK@:AÛéÁRêLÈB.'},{'öOPpABäWEQTGúÈÁpJQØ&Æ.'}},
o={{{'ÀEßFL=ANBAç'},{trust=6,stress=-6,fame=3},{'teÚLBXBAGìŞJ S Eß.'}},{{'öUFB]'},{stress=-10,mood=4},{'ìwSBHJ iáG÷*XDVzß,ğ EÚ.'}},
{{'ú[F $5AÕ@'},{cash=-5,fame=8,mood=8},{'Ğ¯ÿKKfBYX×BCXUWëHESDHÈAPÛh.'}}}},})function f.nextHoliday()local G,D=a.current(),a.day
for u,g in ipairs(aX)do if g[1]>G or(g[1]==G and g[2]>D)then return N(g[4])..', '..string.format('%02d.%02d',g[2],g[1])end end
return N(aX[1][4])..', 01.01'end
local az={{3,5,{'öæfUB'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ— ÖX=LCO êzGıAPB= =O MõdE.'}},
{4,4,{'÷~ zRËYAÎ'},6,34,{cash=9,stress=5},{'Ğ‘Á=LBÌTGìKPJupdSLpCæõd+íI.'},12},
{3,4,{'Ğ‘PÁïBLAP^Ş['},3,12,{cash=2,satiety=12,mood=4},{'÷B~Ç,RÙÌJBÆ,BøVVrO.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'öØJw EGú[JRBHSWiXYLèÒÇRèÅ.'}},{6,8,{'Ğ¯SAK&Ú z'},4,14,{rations=2,mood=5,satiety=10},{'tÆ æLBU EGĞœeeQØARXÛRÆ.'}},
{6,9,{'Ğ§UFèÒwwÎ'},5,28,{cash=7,craft={4,2}},{'÷PÍEÉfÇLQfRñÆ.'},8},{8,10,{'Ğ£ÃM MHÇ'},5,28,{cash=3,rations=3},{'À~ÊyFõjEGĞ§N=Aõ*sÁ iTBÑŠæF.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢=WiWY=GúTS +ËDV=JLQØJ S z.'}},{9,11,{'tÜNP^É&Uø'},5,24,{cash=5,satiety=8,craft={9,2}},{'Ğœ&U Öİ PT]LİHSè+owÒBX@.'}},
{12,2,{'ÄSHM &[^ r'},5,32,{cash=8,health=-1},{'Ğ“ŞIÆ,AÛ+AT IÙGĞ›H^DddPÉyX.'},8},
{11,2,{'şE@LjS&RK]I'},4,26,{cash=5,trust=2},{'ö MÕK]r^J@õÊõGãKHK]rËAiJJu.'}},{12,3,{'ÀÁ '},4,14,'fish'},
{11,3,{'Ğ¨ÓLÊUFé ~'},3,10,{cash=3,craft={2,2}},{'ÄQTÉO&,L~ ÖoBÜGĞ¥MÊ*OA EÜBëø.'}},
{12,2,{'Ğ§NÓBÚjÔ'},3,18,{cash=3,fame=1},{'ıëøCP]wEÇ Á^áXBT@pTÓ.'}},}f.WORK=az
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
if not am and f.workDay==a.elapsed then a.err=d('ãBSñBåTÔÃ @o.');return false end
if not am and b.energy<E[5]+5 then a.err=d('ùV@*OdENGìou.');return false end
if not am and not a.Week.spend(E[4]*60)then return false end
return v.tx(function()f.workDay=a.elapsed
b.energy=x(0,b.energy-E[5])
local R,bI=E[6],E[7]if R=='fish'then
local h=am or C(4)-1
R={rations=h>0 and h or nil,stress=-10,mood=h>0 and 5 or 2}bI=({[0]={'ız@XjAWEAyGÄHRÜJQ óU.'},{'úQÙ,ğB IÌE.'},
{'Ğ¥@o^jL^R@ØFh.'},{'÷FËÛJA]ÁBB*+Y,LB*+CPØAyjÓ.'}})[h]end
if am and am~=1 and R.cash then local i={};for j,aa in pairs(R)do i[j]=aa end;i.cash=x(1,X(R.cash*({0.5,1,1.3,1.7})[am+1]));R=i end
local q=N(bI)..' '..f.fx(b,R,{})if E[8]and C(100)<=E[8]then q=q..d(' ùQÃXudåjs')..f.fx(b,{health=-7},{})end
b.satiety=x(0,b.satiety-E[4]*2)f.workMsg=q
return true
end)end
local bo={{'ö'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function cc()if not B.S(a.hero)then a.screen='map';return end
local cm=a.Week.minutesLeft()a.header(d('÷å=ÔÃ*'),N(bo[a.season]or bo[1])..d('qB]ÃT ')..x(0,K(cm/60))..d(' '))local k=a.wrap(f.workMsg or d('ôAKf iT^ñFh^ HWHd@O H&YBy.'),78,444,25,6)+12
for u,t in ipairs(f.workNow())do
local E=az[t]a.card(8,k,464,62,function()f.playWork(t)end)a.bold(18,k+7,N(E[3]),440,20)local aS=type(E[6])=='table'and((E[6].cash and' Â· $'..E[6].cash or'')..(E[6].rations and d(' Â· Á +')..E[6].rations or''))or d(' Â· ')
a.text(18,k+34,E[4]..d('ÊqdEF -')..E[5]..aS..(E[8]and d('qQyT')or''),440,17)k=k+69
end
a.text(16,k+6,d('Ğ‘JCIUs')..f.nextHoliday(),448,18)a.bottom(a.go(a.Gigs and'gigs'or'go_walk'))
end
local a2={{{'Ğ§ydåBrX'},{'{n}ÔIO^BHVóVyGû÷BIGĞ£ÁAC~@UWÊyDVZYäGĞœVQÛ ÏNPõî'},
{{{'ìHÓ ÏNPõAN'},{energy=-14,craft={7,4},tr=12},{'ıRTäÊyBMZJ û×üGş û*ü ÿÁKzY.'}},{{'ıÓÍHõq $5'},{cash=-5,tr=9},{'tÕ~B rFSj[I.'}}},
{'Ğ˜C~@UéXCui:B óL eOwiG{n}BHoReë=LDV=OWÙ[RØÓÊyWHLBIdXAT.'},
{{{'tiANOÓ'},{tr=15,mood=15,stress=-10},{'úAÁW ÖLBIRñWàH ÅÇ.'}},{{'ù  '},{tr=8,rations=2},{'ãEjAÏKPBH~ë=.'}}}},
{{'Ğ‘Ow i'},{'ûĞ¯DÔDV{Î|Î~} iWâ€”Í]+ {n}Gâ€” ıõ^dOQ=øF OGıÍ^ÖohèÒWYHI ÌÁî'},
{{{'şÓ $10^dO'},{cash=-10,tr=14,mood=6},{'{n}CPæo@OKfK@LjIOLABUø.'}},{{'Ğ yMZFWMÇË SCeØO'},{tr=9,stress=-6},{'ÀES]+Jw ÌTGĞœrËXBÊMçLRß-HB Xñç.'}}},
{'{n} {PÛh|PÛ~u}GÄíWIÙMA MÜÚLBI= ×=GûúTd&Wâ€”Í]+ {|=}Gâ€” ĞRS]+F *ÈBèî'},
{{{'öFÔÙÙ^CF'},{tr=12,mood=12,stress=-12},{'Ğ•JéXÓèj,BTWM {n}ÔM@O.'}},{{'ÄFÔMK íO'},{tr=10,fame=8,cash=6},{'ãá*J^AHEBIUø,B +Y.'}}}},
{{'ÀuÜdI'},{'{n} MõDeõİIOdICuiLÈRáOİOGt*&é=hAsrKTDO,wBÚJ.'},
{{{'÷MZFCI'},{tr=8,stress=4},{'{n}wS {iá|iá~}GûĞ¯ {=|=~}GùCF-H^Õî'}},{{'tMFdI*ÊPåëHÅ'},{cash=-4,energy=-10,tr=12},{'Ğ¢+pE,KCá×,Q=^Î[.'}}},
{'À+ÁİOGùİdI*:İ SwPGú=COWHQÌø IUACuÜLBhİOÓW ÌPQ= eOR=YÓh.'},
{{{'ÀE]Ó {v}^B*øõ'},{tr=15,mood=14},{'úUj=JKÅKÅíRQ=Yïğ.'}},{{'t[+FdÜLÊPU~q $3'},{cash=-3,tr=12,stress=-6},{'Ğ¢PCF æFëGĞ­HÉfORP.'}}}},
{{'Ğ“'},{'Ğ£[+ E,L {n}QM@OhRBHXGûĞ˜UÌGĞ­HBAÆGĞ¯LCECÙ H&YA ÛõRSî'},
{{{'÷æF ÕRBH'},{tr=15,stress=-4},{'tBHXQMZXuBÖLKVõTGò]+JQRSÎ,ğQ ÖEÏ.'}},{{'ÄN EÙõÉÙ'},{tr=9,mood=8},{'Ğ“EŞIA&RQM.'}}},
{'ùõ EZWMYDVX OKhFG÷AKPs{n}W{iÒ|iI}wDoÇGûĞ¢ iNRXGĞ¯ {EÁ|E~}AuÍEGtioVõÎËNî'},
{{{'Ğ‘Fè iN'},{tr=18,fame=14,energy=-25,health=-3},{'ìJBPLëGĞ“rXW {n}KêDV{PÛh|PÛ~u}.'}},{{'Ğ“rFALéUÜF õÎ'},{tr=13,fame=8,energy=-12},{'ıjÅAwBJKFÊX,LA @×XQÎ.'}}}},
{{'ı×ÆAÊ~Ú'},{'ìLMJAUW^J ÖN:AuÍE {c},wpwi,L^ MÕ óïVJøGûùYDVS]+ÌWâ€”Şo {n}Gâ€” Ğ—yõî'},
{{{'ÀEiáFLREÓB]RO'},{tr=12,mood=8},{'ãROË iXêLdHÊH-H rJ.'}},{{'À+ÚN ÖEèIq $6'},{cash=-6,tr=14},{'{n}DõO õWM z.'}}},
{'òE {c}CIÛOèÅõKWRMZFÈßSGì =OW ÖN zAÊ~Ú.'},{{{'Ğ£S]+F^ËØÙ'},{tr=14,fame=12,mood=12},{'Ğ›õ^ÖJ^ M×=BLC~MJG÷h H&Y {n},İByF.'}},{{'Ğ£@FQÿU'},{tr=18,stress=-6},{'ú= M×= ÌPAojAyGãQÃEÌsûĞ¢WHjO iáFî'}}}},
{{'Ğ“Å^Éê'},{'{n}DVIS@+@OBBeKF OGĞœK]IçÔNÁ Å,LDHÈRUWH ÁRGĞ“Å Uõ.'},
{{{'÷IF ÅLÔÎJFREÛ'},{tr=10,energy=-10,rations=2,trust=4},{'úAJAeE iáGùAJ.'}},{{'tMFpuA '},{tr=8,craft={11,2}},{'Ğ“ÅRJQK[,AN,RzRI.'}}},
{'÷[jåJAd&UøG{n}Bi+^ ÁTQTGûşF O  {[|[~},RMQCPïéÁGĞ æJÈéÁ?ü'},
{{{'t×Ad&UøAN'},{tr=16,mood=10,stress=-6},{'ò]+JQ ÅÏGşS]+Ju^Af.'}},{{'úÚNİ {g}dÙAf'},{tr=11,energy=-6},{'Ğ‘MAPÛ~uCH,ËHLBpYsûĞœXî'}}}},
{{'Ğ‘'},{'{n}ŞoŞßFËæÙsûúÇ {Z|Z~}üGúYËDY[j {ÚS|ÚÁ}ÈAÎJGûĞ›TWâ€” ×ÖÍ]+ {n}Gâ€” ùVõ G÷Tî'},
{{{'Ğ£ÓRAßI'},{tr=15,energy=-10,craft={11,1}},{'ÀP]BX]ËX ûzüGöHEËXÈ+JT.'}},{{'ÄFAAPõõ Yq $4'},{cash=-4,tr=10},{'ÄCH {n}BoÉKAÛMç.'}}},
{'tKPõ zopMèÅÆçCáÆçd@çsû÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£ıöĞ«GÀĞ Ğ˜Ğ¥ĞşĞ˜ ùĞ ÀĞ˜Ğ úıG{n}üGĞ¢+QÇLDQTè.'},
{{{'À+×^CE'},{tr=14,satiety=40,mood=14},{'Ğœfõ HVX^Tİ ÅÇsûÀEî'}},{{'úOÓCui'},{tr=16,mood=10},{'ÀuiÊ*JAAjJøGĞ¢PACA.'}}}},
{{'ıIÆLÊÁÆ'},{'{n} {Õf|Õ=} $20p M*çL ÁÍNGûĞ¯İIõuWßNTBX]GĞœVwBÃî'},
{{{'Ä~Ó $20LpIFëX'},{cash=-20,tr=18},{'ıX[Ír~BUC~f:AiW~èIÁ=.'}},{{'÷ÎF ÕWY[é'},{tr=12,stress=8,health=-4},{'ö]ÁAyÈLíJu,ğLDVEÛJAPÁGşJÉhø.'}},{{'ùA@Fh'},{tr=-8},{'öArfV {g}ŞJÊyLjM.'}}},
{'{n}éToëPGûöÉhøDV{I|I~}GĞ—ÎuwLBPGĞ˜ ÿÁs ÌPAeBOA ÌJGĞœÚwPJ M,CeØO?ü'},
{{{'öFKfsÑHAT'},{cash=28,tr=10},{'{n} {Á|~}BCiBT.'}},{{'öPÛFëP'},{tr=18,mood=12,rec=1},{'ûĞ¢[ pAyRÅuGĞ£Éf ÌP æFLî'}}}},
{{'ÀÁ^B*ø'},{'ıKfACF ÒóCÁéÖoèRåGĞ¥jLÈAPÛhG{n}ëo SLBPohsûşIGı î'},
{{{'tNEÓCdÙ'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘ÙCÁRõL Á ÕGöÛ+RJ~uëM.'}},{{'÷EÓWYS Á {n}'},{tr=14,stress=-4},{'Ğ˜H+^ +ÊÇÊGıøjÈÁRMDO.'}}},
{'öCFÊyBRå[BÁÊXBCXYGĞ óCÁDVZ~Wp+áGÄBTj {g}ËAoWMKECzä.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—=oW@OüWâ€”BMZ{|}GĞ˜ Ù{|}dOGö BHEÛ,İÙ[ [J.'}},{{'ıÓCëyq $2'},{cash=-2,tr=12,mood=14},{'÷ÑŠ,ÈİÖİ Ö=GãRå[d&ÏÈBi+.'}}}},
{{'teUA&'},{'{n}ë[-H {I|I~}AQNrG÷+MA XÎ,BEËÖoACUøGûşLC&øjêDVÌüWâ€”AÁ {|=}.'},
{{{'ìÙÓB+Ùq $14'},{cash=-14,tr=18,mood=6},{'ÀPïğB+JGtHAuK]İÒQ=.'}},{{'÷IFKfRBe'},{energy=-14,tr=13,trust=3,fame=4},{'şJAGĞ‘&ÏAK HWH X@h^ .'}}},
{'{n}BIOQN:B+MWíi,C~L XÇGùV@*OQTSÊXMG{ú|ú=}Bi+^Ay.'},{{{'ö '},{tr=15,mood=18,stress=-14,fame=6},{'ö&Räh^ÊOrBRXTÊOP×GĞ¢ø@JA.'}},{{'ÀE[@FdO'},{tr=10,cash=12,fame=4},{'ÄRX,B&DV@×X,ËÅÙRÎJJÊNT.'}}}},
}f.VIL=a2
local function bk(H)return(a.seed%97+H.cid*5+H.slot)%#a2+1 end
f.vilOf=bk
for t,l in ipairs(a2)do
f.defs['v'..t..'a']={t=l[1],x=l[2],o=l[3]}f.defs['v'..t..'b']={t=l[1],x=l[4],o=l[5]}end
f.add({quarrel={t={'÷'},x={'{n}ŞÖoÉiLDVÕE@OhGúM@OhWH-HCP[ {|}ABX@G÷X@dJÈA,ğQ[^Hÿ.'},
more={{'şXWMOhWXA XÌWYHÅõË YÈAPÛJ.'},{'ò],ËBJu^ {S|Á} GĞ¨CI[B=.'},{'ıfdesß-HKf EÎU,QëHEËpJ.'}},
o={{{'úÑŠUFhBI'},function(b,j)local Y=C(10)<=4+K((b.stats[5]or 5)/2);if not Y then f.cold(j)end;return f.fx(b,Y and{tr=4,stress=2}or{tr=-12,stress=5},j)..(Y and d(' tJuLRJ ÅÇ.')or d(' ìX H&Y ê:BX]pBX].'))end},
{{'úOÓ Ì ê'},function(b,j)f.cold(j);return f.fx(b,{tr=-20,stress=-3,mood=-4},j)end,{'÷MZTdXÉTSLÉOYGĞ¢P ×Ö.'}},{{'şFQNF'},function(b,j)f.cold(j);return f.fx(b,{tr=-7},j)end,{'Ğ˜T[Ar HêKÅWÖFLÉeJÌ&Æ.'}}}},
peace={t={'À+çrU'},x={'ã ~VAÏKPBo {n}LëïOwÙğÌGûĞ“ËXWâ€”Í]+ {|=}Gâ€” Ğ¯ {+Á|+Ú~} Xî'},
o={{{'÷æF ÕLAF XY'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯XÇQMZJu ÇçG÷ÑŠJA.'}},{{'À+ñFLÚU,ğRUF'},{tr=8,stress=-3},{'Ğœ ÕWZHdåpT.'}}}},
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
local a0={{'fist',1,5,{'Ğ¢Á '},{'[ÒAdB&Ú^ÊOPF'}},{'pack',1,6,{'öõ'},{'iTjÚN ÿÁ 10è,RÅM zß'}},
{'glare',1,7,{'Ğ¢Á '},{' õ ÿ: +12'}},{'wind',2,5,{'öHEKU'},{'TAIÿO^ 8dENd&Ï'}},{'hard',2,6,{'Ğ—'},{'ÃzOA]Vrê'}},
{'nine',2,7,{'ş '},{'ÕEVINÁdNrWIÆ zß'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'JUKRÇBpYL MÜT'}},{'duck',3,7,{'Ğ£Á'},{'XAdõj[ÁhÊÿ'}},{'trace',4,5,{'Ğ‘ '},{'RyFhÉfÏ^ 10'}},
{'learn',4,6,{'Ğ‘ '},{'rÁ~ÔNARHIÔZdNr'}},{'law',4,7,{'Ğ—=HpY='},{'ÊÿQI@OLKÁÉfÏ'}},
{'charm',5,5,{'ş '},{' õ ÿ: +10'}},{'trade',5,6,{'Ğ¢S@ óM'},{'Ö@jNõ ÿÁKhõÊyF'}},{'name',5,7,{'Ğ“ '},{'NTFÔNÁARHIÔZdNr'}},
{'eye',6,5,{'Ğ“-'},{'MMAèILd HÚ'}},{'sense',6,6,{'Ğ¨æHVN]'},{'=Ay^[õR×A]Vrê'}},{'deft',6,7,{'ãÖä]F'},{'IÃÇC~^ÊOPFd&Ï'}},
}n.PERK=a0
function n.has(ck)return o.k[ck]==true end
function n.level()ax();return o.l,o.x,40+o.l*30,o.f end
function n.xp(h)if not a.person or not a.person.alive then return end
ax();o.x=o.x+x(0,X(h))while o.l<18 and o.x>=40+o.l*30 do
o.x=o.x-(40+o.l*30);o.l=o.l+1;o.f=o.f+1
local q=d('Ğ£ ')..o.l..d('! ĞœTËÓğ]VUsûş~üWûôoî')a.log(d('ú'),q);n.said=q;o.up=1
end
end
function n.canLearn(i)if o.k[i[1]]then return false,d('Ğ£ .')end
if(a.person.stats[i[2]]or 0)<i[3]then return false,d('ù: ')..a.lower(A.statNames()[i[2]])..' '..i[3]..'.'end
if o.f<1 then return false,d('ùOQYjUGĞ˜KÁğïjEf.')end
return true
end
function n.learn(i)local Y,G=n.canLearn(i);if not Y then a.err=G;return false end
return v.tx(function()o.k[i[1]]=true;o.f=o.f-1;o.up=nil;a.log(d('ú'),d('ù]VUs')..N(i[4])..'.');return true end)end
local bS={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'ş ÿ'},{'Ğ—'}}
function n.nick()local b,V=a.person,1
for c=2,6 do if b.stats[c]>b.stats[V]then V=c end end
local ah=a.Street and a.Street.get()or{};local bW=a.Ring and a.Ring.get()or{}if(bW.w or 0)>=8 then return d('Ğ‘ø')elseif(ah.rep or 0)>=50 then return d('Ğ“EZjJø')elseif(ah.jobs or 0)>=12 then return d('Ğ¢')end
return N(bS[V])end
local bR={{''},{'ïTJ]F'},{''},{''},{''},{''}}local function ao(Q,aH,cn,ch)local h,aj=Q,{}for u,r in ipairs(aH)do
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
function n.fameWord(y)local h=aC(y)return h>=50 and d('  õ')or h>=15 and d('AyÍ] ÖE')or h>-15 and d('@R×DV=õ')or h>-50 and d('AyÍ]KT')or d('@ Îudh')
end
function n.caught(y,Q)local b,M=a.person,B.Cities()[y or 0]local ah=a.Street and a.Street.get()or{cop={},heat={},rep=0}local cj=a.Street and a.Street.heat(y)or 0
local s=aC(y)return ao(Q,{{((M and M.d and M.d.safe or 5)-5)*4,{'ÕAÍEÎ'}},
{cj/4,{' ÿ'}},{ah.cop[y or 0]and-18 or 0,{'yH Ùf'}},{s<0 and-s/6 or-s/10,s<0 and{'=B~@'}or{'ÕIB~@'}},{-A.craftLevel(b,24)/8,{''}},{-(ah.jobs or 0)/4>-8 and-(ah.jobs or 0)/4 or-8,{''}},
{n.has('trace')and-10 or 0,{' '}},{(A.trait(b,'scar')and 5 or 0)+(A.trait(b,'lame')and 4 or 0),{'+O=AÚTF'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function n.talk(y,Q,cx)local b=a.person;local s=aC(y)
return ao(Q,{{k=5,w=5},{k=4,w=1},{s/4,s<0 and{'=B~@'}or{'ÕIB~@'}},{n.has('charm')and 10 or 0,{' '}},{(cx or 0)/3,{''}},{a.Items and a.Items.hasItem(4)and 4 or 0,{'õ'}},
{A.trait(b,'scar')and-4 or 0,{''}},{A.trait(b,'record')and-4 or 0,{''}},},3,95)end
function n.scare(y,Q)local b=a.person;local s=aC(y)return ao(Q,{{k=1,w=4},{k=5,w=2},{-s/3,s<0 and{'=B~@'}or{'@Bä*õwÒ'}},
{(a.Street and a.Street.get().rep or 0)/3,{'^jJø'}},{A.craftLevel(b,24)/8,{''}},{A.trait(b,'scar')and 6 or 0,{''}},{n.has('glare')and 12 or 0,{'Á '}},},3,95)end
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
local aL={{{'Ğ“+LÉÇ'},{'Ğ“B[~uCP]GÄIQ=QHNo zNUø.'},16},
{{'Ğ‘AÅÍE['},{'÷ÇdJ Õw iØ,K&ÏLj@êU.'},18},{{'Ğ¢ULÉäÇ'},{'Ğ¢+ÉäMAAWOÁjëÇ.'},14},
{{'ıULp[ä'},{'Ğ˜C* ĞËÏRåGĞ¢PË =OWZß.'},8},{{'Ğ¢I&ÆèÅ'},{'ìBIJKPG÷+ÛJ *WHpQPÛh.'},8},
{{'ãõ[FpC×øç'},{'÷EÉÛËBeJpKEÕGşEAÁàHArBepAç.'},8},}function n.train(c)local b=a.person
if o.t==z()then a.err=d('ãBSñ @osINABÚ.');return false end
if b.inj and c<=3 then a.err=d('÷=á~ËzoVI.');return false end
if b.energy<aL[c][3]+10 then a.err=d('ùOBGìou.');return false end
if b.stats[c]>=n.cap(c)then a.err=d('Ğ­HACeGş&VH&YRPó@F.');o.d[c]=z()end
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
if z()-(o.d[c]or 0)<60 and C(2)==1 then a.log(d('Ğ“'),A.statNames()[c]..d('sSİNJCPejIÚUç.'));return end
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
local bZ={{'ÅW[WE,AyQyõh'},{'ÃEFWN],wVÃ'},{'ZÇWMÜÆWÃWæÆ '},
{'rVXW=OVøfWÁ'},{'@ rêİM@õL rê^[õ'},{'MÇALIWfVJ'}}local function cb(k)local b=a.person
local a9=A.statNames()for c=1,6 do
a.card(8,k,464,70)a.bold(18,k+5,a9[c]..' '..b.stats[c],190,19)a.text(206,k+7,b.stats[c]>=n.cap(c)and d('')or d(' ')..n.cap(c),90,16)a.text(300,k+7,N(aL[c][1]),166,15,true)
a.box(18,k+32,270,12);a.ink(20,k+34,K(266*F(o.p[c],0,100)/100),8)a.text(18,k+48,N(bZ[c]),272,14)a.btn(300,k+28,166,39,b.stats[c]>=n.cap(c)and d('À')or'+'..n.step(c)..'%',function()n.train(c)end)k=k+72
end
a.wrap(n.said or d('ôAKfW1ÊyGĞ¢XB~Oİ OWÃzÚLÍX[.'),k+2,444,20,2)
end
local function b9(k)local b,a9=a.person,A.statNames()local j,aa=a.pager(610,#a0,6)for c=j,aa do
local i=a0[c];local bb=o.k[i[1]]a.card(8,k,464,62,function()n.learn(i)end)if bb then a.box(11,k+3,458,56);a.box(12,k+4,456,54)end
a.bold(20,k+7,(bb and'â— 'or'â—‹ ')..N(i[4]),270,20)
a.text(296,k+9,bb and d('')or a9[i[2]]..' '..b.stats[i[2]]..'/'..i[3],168,16)a.text(20,k+35,N(i[5]),440,16)k=k+66
end
end
local function b4()local b=a.person;local cl,I,ba,a5=n.level()a.header(d('Ğ '),n.nick()..d('qjEf ')..cl..d(' Â·  ')..I..d('  ')..ba)
a.box(16,72,448,14);a.ink(18,74,K(444*O(I,ba)/ba),10)a.wrap(d('úKõÔÃ*,BÎÇ,LÒLdGĞ£EfİÒ@OQTjUG÷]ÃÆs')..a5..'.',94,444,21,2)
a.tabs({d('Ğ¢rUEÇ'),a5>0 and d('Ğ£: ')..'+'..a5 or d('Ğ£')})if a.filter==1 then cb(208)else b9(208)end
a.bottom(a.back)end
v.reg('odds',{reset=function()o=aM();n.said=nil end,week_end=aJ,
extra=function()return o end,setExtra=function(I)o=aM();for c,l in pairs(I or{})do o[c]=l end end,deal_cards=function(aB)aB[#aB+1]={d('ôo:jEf ')..n.level()..(o.f>0 and d('qğ]VU!')or''),function()n.said=nil;a.open('train',o.f>0 and 2 or 1)end}end,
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
f.ext.love=function(u,l)if e.p then e.p.love=F(e.p.love+l,0,100);return d('Ğ‘ ')..(l>0 and'+'or'')..l..'.'end end
f.ext.bond=function(u,l,j)local c=e.kids[j.k or 0];if c then c.bond=F(c.bond+l,0,100);return c.n..d(':  ')..(l>0 and'+'or'')..l..'.'end end
f.ext.kidcraft=function(u,l,j)local c=e.kids[j.k or 0];if c then c.craft=l end end
f.ext.kidedu=function(u,l,j)local c=e.kids[j.k or 0];if c then c.edu=x(c.edu or 1,l)end end
f.ext.away=function(u,u,j)local c=e.kids[j.k or 0];if c then c.away=true end end
function e.canCourt(H)local b=a.person
return not e.p and H.trust>=45 and A.age(b)>=18 and math.abs(H.age-A.age(b))<=20
end
function e.court(H)local b=a.person
if not e.canCourt(H)then return false end
if b.cash<4 then a.err=d('ãAPA]ÁDT $4.');return false end
if not a.Week.spend(120)then return false end
return v.tx(function()b.cash=b.cash-4
local Y=C(100)<=20+H.trust/2+(b.stats[5]or 5)*4-(A.trait(b,'scar')and 8 or 0)if not Y then
f.ext.tr(b,-4,{n=H.name})a.Social.lastLine=bE({'{n}jOhsûĞœÚBAç ÖEGÀF *LQØOhüGşÅ ø~,AP Hê.'},{n=H.name})
b.mood=F((b.mood or 60)-6,0,100)return true
end
e.p={n=H.name,f=H.fem,cid=H.cid,by=a.year-H.age,role=H.role,craft=H.craftId,love=35,st=1,seen=z()}a.log(d('÷'),H.name..d(':CP]B[U.'))f.push('love_first',{n=H.name:match('^%S+')or H.name,f=H.fem,c=H.cid})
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
a.log(d('÷'),d('öBVÌP æF ')..ai..'.')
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
local function cA()return{{{'Ğ“FAjJøq $40'},function(b,j)if b.cash<40 then a.err=d('ù $40.');return false end
e.p.st=3
for u,w in ipairs(at.contacts)do if w.cid==B.S(a.hero)then w.trust=F((w.trust or 14)+6,0,100)end end
return f.fx(b,{cash=-40,mood=25,stress=-20,fame=10,love=18},j)end,{'Ğ“iUNjÛA *rWÁÿL ÁMRç+JuWE^JÊ EÃ.'}},
{{'Ğ yFhA]Áq $5'},function(b,j)if b.cash<5 then a.err=d('ù $5.');return false end
e.p.st=3
return f.fx(b,{cash=-5,mood=18,stress=-12,love=14},j)end,{'Ğ§TUK@BE,ÈCPeÜJ JËGtHRQÃ ÅÇ.'}},
{{'Ğ•ÿÁRÕ[F'},{love=-8},{'ûĞ¥EWâ€”Í]+ {n}Gâ€” Ğ¯ {|~} [FLÔÏî'}},}end
f.add({love_first={must=true,t={'ö Á'},x={'ìËJ^ÊyWAPÛJuWY[ yJ Ñ„=+G{n}ÔM@OŞÍE {c},ŞKON]^èÒÏBILŞ HWßSdohGãjDHÈBoŞÿFh.'},
o={{{'ÀE]ÓwKP'},{love=8,mood=14,stress=-10},{'ûşpIüWâ€”BMZJËQGÄIdXjêBSñ.'}},{{'Ğ yMZFQBAÁWM æF'},{love=12,stress=-6},{'{n}BOLÈİ]o ~G÷iVÅTQMZXuB ÁÇ.'}},
{{'Ğ '},{love=10,mood=16},{'÷HEREACYGìRJWMKO.'}}}},wedding={must=true,t={'÷'},x={'{n}BHojQ=LÍ]+,ÈQÃIä@usûĞœ óÁ MBGş@ *L^Ï,AdÜî'},o=cA},
quarrel_money={t={'ôS]QKfí'},x={'ãBHzBOG{n} {ä*|ä*~}K@ÔZsûĞ£^QFÈBÖohGĞ¢ ÖF =,BY&YBHo z?ü'},
o={{{'÷æFLRä*FAN'},{love=7,stress=4,craft={11,1}},{'ãJQÙLÊOrw~IAB*EC&H.'}},{{'ú[F $10^ ÖN]'},{cash=-10,love=10},{'{n} iáwØÁÉyXWYHEV{*|*~}w ArÁ.'}},
{{'Ğ¥XÛFKPõ'},{love=-14,stress=-4,mood=-8},{'şPİ@J~uGĞ§UFéXuA]Á,ğ iá.'}}}},quarrel_time={t={'Ğ¢DV@OwÜ'},x={'Ğ£óQNAHEÔG{n}^Ò@O S *rYGûĞ¯ÈŞ eGĞ¯Ş HWHÔS@+@õB ]C&Hî'},
o={{{'úØFhpIwÜ'},{love=14,stress=-10,energy=10},{'Ğ¦KfDßSÈBäXuGĞ­HLdXByF.'}},{{'úÑŠUFWIÊSÔÃ*'},{love=2,stress=3},{'{n} Ç@OGùC&HAÁ êRæJ^èõR[&Ï.'}},
{{'ûù^ä=ü'},{love=-12,mood=-5},{'Ğ˜CI[,È^áJG÷ÎJ iáwğä.'}}}},partner_ill={t={'Ğ–'},x={'{n} {ZÃz|ZÃz~}sXÍäWoÈGû÷iŞÁüWâ€”Í]+ {|=}L EñOÊÙ.'},
o={{{'t@FAIáq $9'},{cash=-9,love=12},{'öIŞREÇW×ÛLAy Õ.'}},{{'÷ÎFğáçBi'},{energy=-28,stress=8,love=15,craft={12,1}},{'ã rFõğ BGì HVÛJ,B.'}},
{{'t=ÎFhWHŞÁ'},{love=-15,mood=-6},{'ÀEXGù {n} {ZU|ZU~}WHéTAG÷eM.'}}}},partner_offer={t={'Ğ¥EÏVæH'},x={'{n}KPoCuisB*AÉNPÙõ,Kf ÖE,ğCPïÉhø^KÅSëøBIÆGûĞ¯ÈReWæJBMêî'},
o={{{'ûtåWBIõuü'},{cash=26,love=4,stress=8},{'ĞœhøË óJ^ MÏLCuÜGÀuÜdJ Ï.'}},{{'ûúü'},{love=8,mood=6},{'ÀuiR@T^ÉÇVáNG{n} {ir|ir~}^DÊFw&ÏWß^Õ.'}},
{{'ûĞ  {|}ü'},{love=-7,cash=14},{'{n} {r|r~}GùAEdÈŞÔÃ.'}}}},partner_day={t={'Ä*K*'},x={'ãBHzBMPFLKBäG{n} {=h|=~u}LBi+BLPæ:RUVJËWMYBSñKf?'},
o={{{'şØFR[Eq $7'},{cash=-7,love=14,mood=10},{'Ğ£í[JGt×sÑHdKfWY[ËAPïR+Ju.'}},{{'Ğ§NTé=FhWHpJ'},{love=5,mood=4},{'ûĞ¯ HV{Z|Z~}Wâ€”BÁh {n}Gâ€” ÀEHpÖÌXuBßî'}},
{{'ûşfRÇ?ü'},{love=-6,mood=3},{'÷äpJGúÛRHAÁ-*ÇpJBT@.'}}}},leaving={must=true,t={'ÀØAM'},quiet=true,x={'Ğ§i[BHojKPGûĞ¯DVõuWâ€”Í]+ {n}Gâ€” ÀEH ÎuKTDYSDOGşVY[ wÜî'},
o={{{'ÀEÓQØFh'},function(b,j)if e.p and C(100)<=40+(b.stats[5]or 5)*4 then e.p.love=32;e.p.seen=z();return d('Ğ§i[APÛh^ MÑ„GĞ­HReUÔ,LËQàH =O.')end
a8(d('ïd&ÏÈAN.'));b.mood=x(0,(b.mood or 50)-25);b.stress=F((b.stress or 0)+18,0,100)return d('şPpÒ~u ×ÖGĞ¢pÒ@õWY[ rÏT.')end},
{{'tiwÚNÊi['},function(b,j)a8(d('IØJuR-ÕE.'));b.mood=x(0,(b.mood or 50)-15)return d('ãB*øËÍ]+JQRSÎGtådAr.')end}}},
expecting={must=true,t={'ùydOd&Ï'},x={'{n}dPÁA ÅÙLÍ]+ÈBIGıQULJèAæÚ,AI ÿÁBä*O,ğAwVHTB*O T.'},
o={{{'úñFL *ø@F^ ÙÚ'},{love=14,mood=22,stress=-8},{'÷eBURNáJGìRNáJAİO.'}},{{'÷IÉNPÓë&'},{love=10,energy=-12,craft={4,4}},{'ı& MáOhÊFAÃGÄHèrM.'}},
{{'À+=FhWHBIT'},{love=12,stress=-6},{'ûĞœVHêüWâ€”Í]+ {n}Gö]ÁdFh zß.'}}}},born={must=true,t={'Ğ˜'},x={'ùWë+ÕWóVpKPõGtHè+W*YBPoWH {S|Á}ÔJÈArGúØXuéÜFL.'},
o=function(u,j)local S={}for t=0,1 do
local h=by(j.f,(j.i or 1)+t*3)S[#S+1]={{h,h},function(b)bp(j.f,0,h);b.mood=F((b.mood or 60)+25,0,100);if e.p then e.p.love=F(e.p.love+10,0,100)end;return d('Ğ¢PAwVæF ')..h..d('G÷FAdJÍDHDVO.')end}
end
return S
end},adopt={must=true,t={'Àõ'},quiet=true,x={'şJÆë+ÕWêzÆVE@×,K@øFC ~G{n}W{m} O,ÈBi+^Ay^ETs{|=}ÊULÅÏÆCE]LBPHBo.'},
o={{{'t[FLNÅfL [F'},function(b,j)if b.cash<25 then a.err=d('ãdÜLQÎDT $25.');return false end
b.cash=b.cash-25
local t=bp(j.f,j.m,j.n);e.kids[t].craft=6
b.mood=F((b.mood or 60)+18,0,100)return bE({'Ğ§PåÊyCE]RGĞ§PåK@ {n} {E|E~}sûĞjAywÜ æF r&?ü Ğ‘ÜLQÎ[QÃJuA $25.'},j)end},
{{'Ğ£×:Ë ÿÁDVSHï'},{stress=5},{'ÀE]pBTBÛRRGìÈQPÛJu.'}}}},k1={t={'À '},x={'{n}BHo,KPupA *UÛ,Bi+^QTLAÅİMO ÅÙ.'},
o={{{'Ğ›'},{bond=8,mood=12},{'Ğ§OVíLA ÅÇGtH ÿÁÔK@øF.'}},{{'şFw× {i|i}'},{bond=5,mood=12},{'{n} {ÕÁ|Õ~}wQ=L {[+|[+~}RÈ ~ÕõsiÁ.'}}}},
k3={t={'ùT MÏ&'},x={'{n}Í+L ÁAyÈRLUWŞHè+YGşjIKzY,wAIá ÿÁK&Ï.'},
o={{{'Ğ‘FpAIq $10'},{cash=-10,bond=8,energy=-14},{'öIéAC&HRPCGĞ£J.'}},{{'şF zMN]LBÇ'},function(b,j)if(b.meds or 0)<1 then a.err=d('Ğ›MN@DO.');return false end;b.meds=b.meds-1;return f.fx(b,{bond=8,stress=6},j)end,{'ıÔO {n} {E|E~}ŞpIGĞ›AE^BO.'}},{{'ú@FÊLÈBF'},{energy=-30,stress=14,bond=10},{'Ğ¢+ğäGãÊOÁõ {n} {Û|Û~}jAy^Czß,LËDVÏJJuwRñ.'}}}},
k5={t={'À'},x={'ûtßBøÈC[O? tßK EÜO? tßj^ÉXKf?ü {n}p[ÁBEAEpQeL^ M ÁİO.'},
o={{{'úáF^A'},{bond=10,energy=-8,kidedu=1},{'ã +øFAuiËBçpÜJu.'}},{{'À+@FBÆİO'},{bond=9,mood=8},{'Ğ¢PAhjJø =OWHBøéYXßT.'}},{{'ûìINW=ü'},{bond=-5},{'{n} {Á|~}BI@FjBeGúUİáJQÖT.'}}}},
k7={t={'Ğ¨'},x={'{n} {ïE|ïE~}LA ÅÏGĞ£o&BMZs+Ñ„&=wMWÃ×ÇLèUQÃhA $8GĞ˜JCFRiíOwÜWTV*K~õ.'},
o={{{'÷IFA Yq $8'},{cash=-8,bond=6,kidedu=2},{'öCPïKf {n} {+Á|+~}dåd×Ts{[|[~} HWëSDVX.'}},{{'Ğ£ÓwÜRAßI'},{energy=-16,bond=12,kidedu=2},{'Ğ‘ïjäJR íOGÀP]BX]dX ûHî'}},{{'ÀFRiíOR ÖN'},{bond=-4,cash=4},{'{n} *MOALBi+Ae ÌWHLÁBèUMç.'}}}},
k9={t={'Ğ K]ñí'},x={'ÄCÖj {g}ÊH-HBÙJGûúBpÉTRÁGúR×DVNGúdOBHEÓüGÀÁAàHAr NAd×T.'},
o={{{'úØÓ'},{bond=14,mood=10,cash=-3},{'À^@J Ğ“fIXGúdoh Ù.'}},{{'ã×C ÖEK]'},{bond=2,energy=-5},{'{n} ÖoèÈ MKfGĞ“fIËELK~OAWHRU.'}},{{'ö'},{bond=-14,stress=3},{'Ğ¢+Kñ ×ÆGöDV@*XKVûßî'}}}},
k11={t={'Ğ§óVXÇ'},x={'÷ÕUéÁ {v}pjÖGt= ÅM XWYzTÔHW {|=}Bi+ÈAT@HWBË].'},
o={{{'öNİIÃ*FjBÕUM'},{bond=12,energy=-14,trust=4},{'ıAPBÕU {|}^AAeE.'}},{{'Ä~Ó $4LRS]+F'},{cash=-4,bond=6},{'ìUXusXÇdJKBeYK]ÇWYHIdzO.'}},{{'ãMZF'},{bond=-10,stress=4},{'{n}d&ÏDV{h|~u}GĞ­HÈQTL H êWH ûV{I|I~}î'}}}},
k13={t={'ûìDßSÈRUÜOü'},x={'şPpÒ*WZÈ ×ÖGãKPdÜMsûùAÖÓüG{n} {ïE|ïE~}pQT zHL ÌPBÌñOhAÏ .'},
o={{{'tÛFRKPBÛõpÙ'},{bond=10,mood=8},{'Ğ§PåÊypMAPÛ~uBLIfÆçQMçL +Y.'}},{{'úØÓARY'},{bond=4},{'ıjóÛ {n} {ïÏ|ï~} {|Ü}L {MZ|MZ~}sûĞ¨DßSî'}},{{'÷ñFKPBCO&'},{bond=-12,craft={4,1}},{'Ğ¢PDOKPLDOÔS]I.'}}}},
k15={t={'ı '},x={'{n}BHoBAçQTS EØGûĞœÚRI rFGĞ£o& @JWÜNP ÁW DV=õGĞ¢ M {ïI|ïI}?ü'},
o={{{'Ğ£ÓhK&VÂ· $45'},{cash=-45,bond=10,kidedu=3},{'ÀuÜLjäJÿéÖRBr[Gö MÕŞuQAf.'}},{{'öFAB]Á ræX'},function(b,j)
local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
local c=e.kids[j.k or 0];if c then c.craft,c.lv=V,x(12,K(ab*0.5))end
return f.fx(b,{bond=12,energy=-8},j)end,{'ÀP@ÔÃ*Ë~è+]GìRØJ Á^ATVæH.'}},
{{'û÷ ü'},{bond=8,kidcraft=15},{'{n}Deõ {Ö|Ö~} iáWRH {MZ|MZ~}sûĞ‘CFA íOî'}}}},k18={t={'Ğ§i[jKP'},x={'{n} {Xó|Xó~}AÿGĞœX,ğèUL HBCE] {|~}GûĞ¯dCFGÀI[î'},
o={{{'şF $30^wE'},{cash=-30,bond=14,away=1,mood=-4},{'tåjÁGì ÿÁwSÉJWêŞHBÜÑ„Å.'}},{{'úñFLİNÓ'},{bond=8,away=1,mood=-6},{'şÜB*XBTÊy.'}},{{'tEÓQØFh Õ'},{bond=-2,mood=4},{'{n} {Øh|Ø~u}GĞ§i[BHoRèE@Fõ,BIÆ.'}}}},
k_letter={t={'Àuiİ {g}'},x={'tPB*AEG{n}COQÔÃÌ,Që=ÌBAÕ^KLÉBEBI@OWÕEï JË.'},
o={{{'úOÓKJÆCui'},{bond=8,stress=-8},{'ì ÖÌJ^F +BEÇGìX ÏFBIUø.'}},{{'À $10'},{cash=-10,bond=7},{'Ğ§PåÉhøKfAPÛJusûıBC&Hî'}},{{'t@FAÍN'},{bond=10,mood=14,energy=-5},{'{n} {+|+~}^K@KñL {äU|äU~}AÁWHB+X.'}}}},
k_help={t={'tiÿİKO'},x={'{n}è~Á^BHëPGûĞ¢ {Yç|Yç}ÉfA=øF OGùBî'},o={{{'À'},{cash=24,bond=4,mood=8},{'À+UÜFQMZXu ÅÚWßK@F.'}},{{'öF H&Y^Ê'},{cash=4,bond=9,mood=10},{'Ğ§CJwRTä.'}}}},
kin_ill={t={'Ğ¢zIÜLwÜ'},x={'û{n}dzOG÷I@OQ ÌüGöIAÍEV{c}dPÁKfAPÁ.'},o={{{'t~F $20^AIá'},function(b,j)if b.cash<20 then a.err=d('ù $20.');return false end;b.cash=b.cash-20;e.cure(j.n,92);b.mood=F((b.mood or 60)+4,0,100)end,{'Ğ§PåDeõé~İÒMs{n}jV{ÅíOh|ÅíOh}BAIGĞ—=oWÓdO.'}},
{{'t~F zMN]'},function(b,j)if(b.meds or 0)<1 then a.err=d('Ğ›MN@DO.');return false end;b.meds=b.meds-1;e.cure(j.n,80)end,{'tM ~ÊOrKñGìBä*J M.'}},
{{'ãFWHéeORH'},function(b,j)e.cure(j.n,55);b.stress=F((b.stress or 0)+10,0,100)end,{'ûtHü ÖEÏBX]GĞ¢&YKJT.'}}}},kin_parcel={t={'tMLwÜ'},x={'Ğ¯ÿ,Qo MõG{n} {Xó|Xó~}Af,AZÆğÇLpÙsûù,DVÑYTGĞœDVeÆî'},
o={{{'ãÎFğÇBI'},{rations=2,mood=14,stress=-8},{'úKJÚKÅSSGĞ¢zDV@O.'}},{{'úIÓAİO $8LCui'},{rations=2,cash=-8,mood=16,stress=-10},{'şf {n} {*|*~}WCui {ä*|ä*~}Be.'}}}},
kin_help={t={'şÜŞ~uèÒ'},x={'{n}COdE,LàH^HIó@OGöëøéMsûĞ¢BHo ETRPeÚW*ÊHAÁ ÖEî'},
o={{{'t~F $12^èEõ'},{cash=-12,mood=10},{'Ğ¢ ÌP {ÈS|ÈÁ}R øOç.'}},{{'tEÓBeRi'},{energy=-5,stress=3},{'täUJpAPLjóGĞ£óARHéñ.'}}}},
kin_dead={must=true,t={'Ğ§Á=ÔM'},x={'{n}GÀuiéXBQ[UWMAÁATGöëPVzoCSøİB*ESC&H:ËLIJ õWY[dJÉfÇç.'},
o={{{'tFŞNÓhq $10'},{cash=-10,stress=6,mood=-14,energy=-10},{'Ğ£ iBHXd&VõÎWßËKÜJGıÔMZÊH-HB]Á.'}},{{'ÄêB Îu'},{mood=-16,stress=4},{'÷áÍr~ ET,wëø.'}}}},
kin_house={must=true,t={'ıõİwÜ'},quiet=true,x={'Ğ ozd&ÏDOGù*+AÍEV{c}CP[èõ:w ÌPAGöÛ+CO * êWH&YDHÈËÖo^Nr.'},
o={{{'úØÓwB'},function(b,j)P.addProp(j.c,{cond=4,upkeep=5,tenant=false,rentRate=20})end,{'ãëhİOÇAÏS EØGteñAK=øF O.'}},{{'ÀE[FLAFKf'},function(b)b.cash=b.cash+120;b.mood=x(0,(b.mood or 60)-8);return'+$120'end,{'tÙÌ&QÿDVÅÓ Xõ.'}}}},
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
b.stress=F((b.stress or 0)+6,0,100)if ad then ad.note=d('şODV@×X^ eLQ.')end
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
a.Past.before={{c.by,d('Ğ : ')..L.name..d('GşON]ŞXAàH êw.')},{a.year,d('ùyeN]s')..a.dollars(b.cash)..d('Wó&ÁLK~B.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(d('ãáXBiHÌ&T óURVEos')..L.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(b.startCid,6)end
a.log(d('ù]RYzU'),b.name..d(', ')..ac..d(' GĞ–ŞÕOh.')..(as>0 and d(' ÀEX Os')..as..'.'or''))if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',b.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
local bX={{'NráOu'},{'óÁÌAN'},{' '}}local function cs(b,i)local aN=B.S(a.hero)==i.cid
local aH={}local function au(M,aD)aH[#aH+1]={M,aD}end
au(d('öPA]Áq 2ÊW$3'),function()if not aN then a.err=i.n..d(' óÁAÍEV')..B.title(B.Cities()[i.cid])..'.';return end
if i.day==z()then a.err=d('÷SñËjêŞJAPAN.');return end
if b.cash<3 then a.err=d('ù $3.');return end
if not a.Week.spend(120)then return end
v.tx(function()b.cash=b.cash-3;i.day,i.seen=z(),z();i.love=F(i.love+5,0,100);b.mood=F((b.mood or 60)+8,0,100);b.stress=x(0,(b.stress or 0)-10)end)
a.err=d('Ğ¥ . Ğ‘ +5.')end)au(aN and d('t[Eq $8WIADeõ')or d('ÀuiBR[Yq $8'),function()if(i.gift or-9)>z()-7 then a.err=d('t[EjV^àHDez.');return end
if b.cash<8 then a.err=d('ù $8.');return end
v.tx(function()b.cash=b.cash-8;i.gift,i.seen=z(),z();i.love=F(i.love+8,0,100)end)a.err=d('Ğ‘ +8.')end)if i.st==1 then
au(d('Ğ–ÓAN'),function()
if not aN or not aO()then a.err=d('ùT ó&ÁAQTÍEÎ.');return end
if b.housing=='rent'and P.lease and P.lease.kind=='dorm'then a.err=d('öQÿoA]ÁÈR.');return end
if i.love<60 then a.err=d('ôT:D=dJF 60.');return end
v.tx(function()i.st=2;i.love=F(i.love+6,0,100);a.log(d('÷'),i.n..d('sÌP óÁAN.'))end)end)
else
if not aN and aO()then
au(d('t@FCPFBõ['),function()if i.love<50 then a.err=d('ù=dJF 50.');return end
if b.cash<15 then a.err=d('ÀPåBHo $15.');return end
v.tx(function()b.cash=b.cash-15;i.cid=B.S(a.hero);i.love=i.love-5;i.seen=z();a.log(d('÷'),d('÷CP~AÍE ')..B.title(B.Cities()[i.cid])..'.')end)end)end
if(i.f and true or false)~=(b.sex==2)then
au(e.due and d('Ğ–Á Á')or e.want and d('Ğ¥× rÁM:K')or d('Ğ¥× rÁM:DO'),function()if e.due then a.err=d('úØXuDe&s')..x(1,K((e.due-z())/7));return end
v.tx(function()e.want=not e.want end)end)end
end
au(d('Ğ yØFh'),function()a.confirm(d('Ğ yØFh?'),d('öPÛFàHdOÈ&GşOQØÛhBAç.'),function()v.tx(function()a8(d('IØJu.'))end);a.screen='family'end,d('Ğ yØFh'))
end)return aH
end
local function b5()local b=a.person
a.header(d('÷'),e.gen>1 and d('YzUV')..e.gen or nil)local k,i=72,e.p
if i then
a.card(8,k,88,94);a.Face.who(11,k+5,0.8,{name=i.n,fem=i.f or false,age=av(i),cid=i.cid},i.love>=70 and 1 or i.love<30 and 2 or nil)
a.bold(106,k+4,i.n..', '..av(i),360,22)a.text(106,k+34,N(bX[i.st]),360,17)a.text(106,k+60,d('Ğ‘ ')..i.love,130,17);a.box(240,k+64,226,12);a.ink(242,k+66,K(222*F(i.love,0,100)/100),8)k=k+102
for u,r in ipairs(cs(b,i))do a.btn(8,k,464,48,r[1],r[2]);k=k+54 end
else
k=a.wrap(d('ÀÒRMDOGı[wPwNO 45,AÔS]rBÊXYRoh ût@F^B[Uî'),k,444,24)+8
end
a.line(14,k+2,466,k+2);k=k+10
local h=#e.kids
local ct=x(1,K((570-k)/56))local j,aa=a.pager(650,h,O(ct,5))for t=j,aa do
local c=e.kids[t]a.card(8,k,464,50,function()e.sel=t;a.screen='kid'end)a.Face.draw(12,k+2,0.41,a.Face.kid(c),e.kidAge(c))a.bold(62,k+13,c.n..', '..e.kidAge(c),146,20)
a.text(210,k+15,c.away and d('óÁİÎ&T')or d(''),130,16)a.box(346,k+18,90,12);a.ink(348,k+20,K(86*c.bond/100),8)a.bold(446,k+8,'â€º',22,28)k=k+56
end
local aq={}for u,c in ipairs(e.kin)do aq[#aq+1]=c.n..' ('..av(c)..')'end
if h==0 then k=a.wrap(#aq>0 and d('Ğ : ')..table.concat(aq,', ')..'.'or d('Ğ ozjêDO.'),k,444,22)+4 end
local M=B.city(a.hero)if M and(M.class or 1)>=2 and h<5 and(aO()and(b.housing=='own'or(i and i.st>=2)))then
a.btn(8,O(k,592),464,50,d('öF rÁMLéõ*'),function()if e.adoptDay and z()-e.adoptDay<30 then a.err=d('öéõ DVáÿVIZAÉhø.');return end
local s=C(2)==1
v.tx(function()e.adoptDay=z();f.push('adopt',{n=by(s,C(8)),f=s,m=3+C(6)})end)
if f.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
local bl={{'ohwÜ'},{'ÖoA Y'},{'ÿ'},{'UPoO'}}local function b8()local b,c=a.person,e.kids[e.sel]
if not c then a.screen='family';return end
local j=e.kidAge(c)a.header(c.n..', '..j,(c.f and d(' ')or d(' '))..string.format('%02d.%02d.%d',c.d or 1,c.m or 1,c.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(c),j,c.bond>=60 and 1 or c.bond<25 and 2 or nil)
a.text(136,74,d('Ğ‘ ')..c.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,K(326*F(c.bond,0,100)/100),8)local k=a.wrapAt((j<7 and d('tMAÁjßUsXMWzNUø,BX@.')or d('Ğ£Á: ')..N(bl[c.edu or 1])..'.')
..(c.craft and' '..d('Ğ¢OèKs')..A.craftName(c.craft)..'.'or'')..d(' Ğ•JA ópYohWiTŞÕÓLÅpàHSÊXM.'),136,124,330,24)+16
k=x(k,212)if c.away then
a.btn(8,k,464,62,d('ãFCuiq 30É'),function()if(c.day or-9)>z()-7 then a.err=d('ÀuijêAC×.');return end
if not a.Week.spend(30)then return end
v.tx(function()c.day=z();c.bond=F(c.bond+4,0,100)end)
a.err=d('Ğ‘ +4.')end)else
local function bL(co,bw,aD)return function()if not aO()then a.err=d('şOwÜWËAwE.');return end
if c.day==z()then a.err=d('ãBSñ @o:BFRI.');return end
if b.energy<bw+5 then a.err=d('ùV@*OdEN.');return end
if not a.Week.spend(co)then return end
v.tx(function()c.day=z();b.energy=b.energy-bw;aD()end)end
end
a.btn(8,k,464,62,j<10 and d('Ğ˜IFq 1Ê')or d('tFLRS]+Fq 1Ê'),bL(60,4,function()c.bond=F(c.bond+4,0,100);b.stress=x(0,(b.stress or 0)-8);b.mood=F((b.mood or 60)+6,0,100);a.err=d('Ğ‘ +4,  -8.')end))
if j>=8 then
a.btn(8,k+70,464,62,d('Ğ£ÓB] ræq 2Ê'),bL(120,10,function()local V,ab=8,0
for w,l in pairs(b.crafts or{})do if l>ab then V,ab=w,l end end
if c.craft~=V then c.craft,c.lv=V,0 end
c.lv=O(x(5,K(ab*0.7)),(c.lv or 0)+1);c.bond=F(c.bond+2,0,100)
a.err=A.craftName(V)..': '..c.lv..'/100'end))end
end
a.bottom(a.go('family'))end
local function b6()local b=a.person
if not b or b.alive then a.screen='place';return end
a.header(d('ıHŞÕo'))local k=a.wrap(d('ş,KXLAÿQØÛhB,KfpËßHRÖE HêGş,wTFLÉæH^ÔÃVANBŞX óõGĞ•J rÁTÉ,ŞÍ,RM ÈLUh 16.'),92,444,26)+14
for h,t in ipairs(e.heirs())do
if h<=5 then
local c=e.kids[t]a.card(8,k,464,70,function()e.continueAs(t)end)a.bold(20,k+9,c.n..', '..e.kidAge(c),400,22)a.text(20,k+40,N(bl[c.edu or 1])..(c.craft and' Â· '..A.craftName(c.craft)or'')..d('qdJF ')..c.bond,410,17)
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
end,deal_cards=function(aB)local i,h=e.p,#aI()aB[#aB+1]={d('÷: ')..(i and i.n..(h>0 and d(',KOwÜs')..h or'')or h>0 and d('OwÜs')..h or#e.kin>0 and d('')or d('MDYS')),a.go('family')}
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
local a1={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úSELB'},16,{'ÉRQ 2CMADeõAè~Õõ'}},
{'furn',{'Ğœ&K ó&ø'},22,{' ø +20%'}},{'power',{'Ğ­z+ßN]'},40,{'  :  +2  '},1900},{'pipes',{'öÕE]LA='},46,{' +2  õ,  -1  '},1885},
}m.UP=a1
local aZ,bm,bQ=12,6,4
m.MAX_ROOMS=aZ
local bn={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ı'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  õ  õ,  '}},
{'work',{'Ğœ'},48,{'PUpIÃHRAÏ ræ'}},{'nursery',{'ş'},30,{'   +1  õ'}},{'gym',{'÷'},30,{' +1  õ,  -1  '}},
{'office',{'ı'},36,{' +1  õ,  Ñ   '}},{'rent',{'ı=* ó&ø'},26,{'ózøC~o MõDeõW×ÖLBYT'}},
{'dorm',{'ı'},34,{'OVYÇ:wÖARHIÔZd&Ï,LTdNr'}},{'shop',{'Ğœ'},70,{'f[RÉíWH&YCPïà*;Ad&ÍEÎC~d&Ï'},true},
{'plant',{'Ğ¦'},95,{'f[RŞ]N]WH&YCPïà*; :^NEUV-2'},true},{'bath',{'Ğ‘'},36,{'Pï -3 MAP; H&YCPïà*'},true,nil,true},
{'garage',{'Ğ“'},55,{'ÜÆDVõWriA]KÏz; H&YCPïà*'},true,1905,true},}m.ROOMS=bn
local ay={}for u,r in ipairs(bn)do ay[r[1]]=r end
function m.roomName(c)return c=='empty'and d('ÀØë=*')or N(ay[c][2])end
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
if g.cond<4 then a.err=d('÷=á~ ri:BHUwÜDV4.');return false end
if b.cash<ak then a.err=d('ùV@*O ')..a.dollars(ak-b.cash)..'.';return false end
return true
end
function m.setRoom(g,s,w,ae)local aG,D=m.rooms(g)[s],ay[ae]if not aG or not aG[w]or not D or aG[w]==ae then return false end
if D[7]and not a.Market.hasYard(g)then a.err=d('öè@×VÑHÈRNEÓ:DfB]w.');return false end
if D[6]and a.year<D[6]then a.err=d('Ğ­HS ÿÁÈéÜJGtÕow ')..D[6]..d(' .');return false end
if D[5]and s>1 then a.err=d('Ğ­H iT H&Y^CP]à*ê.');return false end
if an[ae]and not an[aG[w]]and not g.tenant and g==m.here()and m.ownRooms(g)<=1 then a.err=d('Ğ­HReñë=*WVóÁÌËBç.');return false end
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
a.log(d('ş'),(s>1 and d('ù@ë=*^P,AS ')or d('À+NEMÍH@WY= '))..m.total(g)..'.')
if a.Town then a.Town.touch()end
return true
end)end
function m.upName(Z,y)if Z[1]=='stove'then return a.modernTown(y)and d('Ğ‘*rQHzU')or d('ù ')end
if Z[1]=='garden'and a.modernTown(y)then return d('÷  ø')end
if Z[1]=='power'and a.year>=1945 then return d('ù@Ş]M')end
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
if Z[5]and a.year<Z[5]then a.err=d('Ğ­HS ÿÁÈéÜJGtÕow ')..Z[5]..d(' .');return false end
if g.cond<4 then a.err=d('÷=á~ ri:BHUwÜDV4.');return false end
if b.cash<Z[3]then a.err=d('ùV@*O ')..a.dollars(Z[3]-b.cash);return false end
return v.tx(function()b.cash=b.cash-Z[3]g.up=g.up or{};g.up[Z[1]]=1
b.mood=F((b.mood or 60)+8,0,100)a.log(d('ş'),m.upName(Z,y)..d('sSH].'))
return true
end)end
function m.evening()local b=a.person
local g=m.here()if not U(g,'work')then return false end
if m.workDay==a.elapsed then a.err=d('ãBSñAPØB]ÃfDVO:İ.');return false end
if b.energy<20 then a.err=d('ùV@*OdEN.');return false end
if not a.Week.spend(180)then return false end
return v.tx(function()local w,ab=bJ(b)local aS=2+K(ab/12)+C(2)m.workDay=a.elapsed
b.energy=b.energy-15;b.cash=b.cash+aS
A.gainCraft(b,w,1)a.err=A.craftName(w)..': +$'..aS..d(',  +1')
return true
end)end
f.ext.cond=function(u,l)local g=m.here();if g then g.cond=F(g.cond+l,1,10);return d('ş ')..(l>0 and'+'or'')..l..'.'end end
f.add({leak={t={'ı'},x={'ùõBRHMj~CP@ MGıjÅLjV@*O^ MNõõ,AeELA õõèÅÙ.'},
o={{{'ãñFèE&ÿMq $14'},{cash=-14,cond=1},{'ú^ÁAèÒVÚÕL ÙITQÃÁ S.'}},{{'Ğ›åFBi'},function(b,j)local Y=C(100)<=45+(b.crafts[4]or 0);return f.fx(b,Y and{energy=-20,craft={4,3}}or{energy=-20,health=-8,cond=-1},j)..(Y and d(' ÷! À.')or d(' ìBNJudNrWßRñJu.'))end},{{'tØÓ ÿÁQTAeE'},{cond=-1,stress=4},{'ùõè@×ILIO^AÁIGĞœXQTI=.'}}}},
mice={t={'Ğœ'},x={'ıH-HŞÒÉBèÅLQØpÙL Á HßGtğápBÌTBTWMQUİáõ.'},
o={{{'ÄNë*'},{mood=8,stress=-4,cash=-2},{'ıRir^ÉÏ,^AyL ÁBFGùÉjJ.'}},{{'ÄÓ ÿJ'},{energy=-12,craft={4,1}},{'ş=øF ÿzGş@øõËQØJLj@êU.'}}}},
wall={t={'Ğ§HpQÃç'},x={'úÃQHJWRDç íORY]KTN,KOÇ +TLpYXf=D.'},
o={{{'ö '},function(b,j)local r=C(3);return f.fx(b,r==1 and{cash=18,mood=8}or r==2 and{mood=10}or{cond=-1},j)..(r==1 and d(' Ğ¢BH~dMB iOç.')or r==2 and d(' Ğ¢ zQXÆB[×Gúw[h.')or d(' Ğ¢d~ ÅGĞ¢PQ=Aë=Ì.'))end},{{'÷IUF +TLpzÓ'},{mood=8,stress=-5},{'Ğ TRæJAÔÙGãDÁàH êwWH&YB Ñ„~S.'}}}},
lodger={t={'Ğ–ø'},x={'ö ózø ×,C~oArLAÅŞoQQTsiT JRØÓAë=ÌCUT?'},more={{'Ğ˜NÅfjêBHo^jJø,RwÁ.'},{'Ğ˜IOQ,R SBX@Wû×î'}},
o={{{'Ğœ'},{mood=12,stress=-8,fame=2},{'Ğ¢PŞÖóQØ=J@õhRAçQ=çGùYHÒB *Y.'}},{{'ĞœT,ğp $6'},{cash=6,mood=4},{'úp~×BILBIÊH-HLEUT.'}},{{'ù'},{mood=-4},{'ÀUTjåJGĞ–zøRAßIBoC&øçRBH.'}}}},
orchard={t={'Ğ£'},x={'Ğ¯Xñ r~İIFhpAVS:AOÇ z^ z,BeéThAÁILBiB^ÎÕ.'},
o={{{'ô[FBe'},{trust=8,fame=4,mood=8},{'ĞœhøAyjSÿJAç VXMçAÔÆCEí.'}},{{'úå×^ ÒT'},{cash=11,energy=-14},{'ıJAÁGşVPïWûÊNTNî'}},{{'ö+FAf'},{rations=4,energy=-10},{'ş@øFdTGıÒÏdXK=øF.'}}}},
guests={t={'À'},x={'÷ ÌR MjAypJuKf,AKPBáÊÿG÷Sñ E:K&U ENfU,LOÌ&LKÜLQÿN@Riÿ.'},
o={{{'ş ÿ $25'},{cash=-25,fame=14,mood=8},{'öéõÌRJuğïQÎ~GĞ˜A Ñ„çJ,BQY.'}},{{'şFLOÌõ $30'},function(b,j)if b.cash<30 then a.err=d('ù $30.');return false end;local Y=C(5)<=2;return f.fx(b,{cash=Y and 45 or-30,mood=4},j)..(Y and d(' ĞœMKÊNÇ MHÇR~! öwjVÎu.')or d(' ĞIAOGĞ­Hd IKÊNÇ MHÇ.'))end},{{'ùYSÈéUÜF'},{fame=-4,stress=-2},{'ÄKPõwSB+JWHLDAT@.'}}}},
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
