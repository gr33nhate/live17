local q=L17
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c,aL,aP=b.L,b.esc,b.unesc
local E=b.World
local w={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function et(eA)
if not eA then return''end
local C={}for i,y in pairs(eA)do
C[#C+1]=table.concat({aL(i),aL(tostring(y.val or'')),y.obsDay or 0,y.gotDay or 0,aL(y.src or''),y.conf or 1,aL(tostring(y.oldVal or'')),y.oldDay or 0},'~')end
return table.concat(C,'\n')end
local function fh(ac)
local C={}if not ac or ac==''then return C end
for fN in ac:gmatch('[^\n]+')do
local a={}for aO in(fN..'~'):gmatch('([^~]*)~')do a[#a+1]=aO end
if a[1]and a[1]~=''then
C[aP(a[1])]={val=aP(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=aP(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and aP(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return C
end
function w.ensureCity(f)if not f or f<=0 then return nil end
if w.activeCid==f and w.facts[f]then return w.facts[f]end
if w.activeCid and w.facts[w.activeCid]and b.Store then
b.Store.writeCityNotes(w.activeCid,et(w.facts[w.activeCid]))w.facts[w.activeCid]=nil
end
w.activeCid=f
local ac=b.Store and b.Store.readCityNotes(f)or nil
w.facts[f]=fh(ac)return w.facts[f]end
function w.record(f,cR,dA,gm,fc,ch)local bO=w.ensureCity(f)if not bO then return end
local am=bO[cR]local dQ=fc and 2 or 1
local ej=b.elapsed or 0
ch=ch or ej
if am then
if am.conf==2 and dQ<2 and ch<=am.obsDay then
am.oldVal=tostring(dA);am.oldDay=ch
return
end
if tostring(am.val)~=tostring(dA)then
am.oldVal=am.val;am.oldDay=am.obsDay
end
end
bO[cR]={val=tostring(dA),obsDay=ch,gotDay=ej,
src=gm or c(''),conf=dQ,oldVal=am and am.oldVal or nil,oldDay=am and am.oldDay or 0,}b.dirty=true
end
function w.get(f,cR)local bO=w.ensureCity(f)return bO and bO[cR]or nil
end
function w.isStale(dY,bD)if not dY then return true end
local V=(b.elapsed or 0)-(dY.obsDay or 0)local fM=bD=='vacancy'and q.cfg.vacancyFreshDays or bD=='price'and q.cfg.priceFreshDays or 30
return V>fM
end
function w.onArrive(f)if not f or f<=0 then return end
if not w.visited[f]then w.visited[f]=b.elapsed or 0 end
w.seenDay[f]=b.elapsed or 0
w.ensureCity(f)end
function w.level(f)local d=f and E.Cities()[f]if not d then return 0 end
if w.visited[f]or E.S(b.hero)==f or(b.year or 1932)>=1990 then return 2 end
if w.seenDay[f]or(b.year or 1932)>=1920 then return 1 end
if d.country==E.C(b.hero)or(d.pop or 0)>=18000 or(d.class or 1)>=3 then return 1 end
local cu=E.Countries()if cu[d.country]and cu[d.country].cap==f then return 1 end
if b.hero and d.cells and d.cells[1]then
local fF,fG=E.xy(b.hero);local b7,b8=E.xy(d.cells[1])
if(math.abs(fF-b7)+math.abs(fG-b8))<=20 then return 1 end
end
return 0
end
function w.approxPop(d,ay)if not d or d.ghost then return c('ˆ')end
local a=d.pop or 0
if(ay or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(' ')end
if a>=1000 then
local i=A(a/100)/10
local J=(i==Y(i))and tostring(Y(i))or string.format('%.1f',i)return J..c(' .')end
return a..c(' .')elseif ay==1 then
if a>=1000000 then return'~'..A(a/1000000)..c(' ')elseif a>=90000 then return'~'..(A(a/10000)*10)..c(' .')
elseif a>=10000 then return'~'..(A(a/5000)*5)..c(' .')elseif a>=1500 then return'~'..z(2,A(a/1000))..c(' .')else return c('<1.5 .')end
end
return a>=15000 and c('')or c('')end
function w.publicSummary(f)
local d=f and E.Cities()[f]if not d then return nil end
local av=b.Civic
local ay=w.level(f)local cj=w.approxPop(d,ay)local aw=av and av.econState and av.econState(d)or{id='stable',tag=c('˙'),desc=''}local ec=d.ghost and c('–†')or d.class==1 and c('˜')or c('–ì')
local fB=d.ghost and c('–†')or d.class==1 and c('˜')or d.class>=3 and c('˝«À‘E')or c('–ì')if d.ghost then
return{lvl=ay,popStr=cj,econTag=aw.tag,mapSub=ec..' ¬∑ '..cj,lines={c('˝[-G “r J ˆ,Ó  Nt€pEfL◊ÃDQ.'),
c('–ë=U˘VY»L ~p÷.'),}}end
local d6=d.services and d.services[3]and d.services[3].open>0
local d9=d.services and d.services[2]and d.services[2].open>0
local d5=(d.class or 1)>=2
local fC=d.services and d.services[1]and d.services[1].open>0
local a9={}if d6 then a9[#a9+1]=c('ı')end
if d9 then a9[#a9+1]=c('ı–£–ó')elseif d5 then a9[#a9+1]=c('–£ˇ')end
if d.station then a9[#a9+1]=c('–ñ/˛')end
local bJ=av and av.meanWeeklyWage and av.meanWeeklyWage(d)or 28
local e_=A(bJ*(aw.mult or 1.0))local fO=fB..' ('..cj..c(' .). ')..(aw.desc or'')..(ay>=1 and(c(' ˜ : ~$')..e_..c('/.'))or'')local fj=d6 and c('–úh˘+wIÃ*Qd=U˘VHAI‡.')
or(d.services and d.services[3])and c('–úh˘+:jR+d=U˘Cup÷*.')or c('–úh˘+:C]d=U˘DQ ‚Äî  yŸeÊÒh.')
local fs=d9 and c('˙I@UwH ~YV‡JˇL –£UNoQ!')or d5 and c('˙I@UwH ~YL qÔfTZ‡JˇZ(ı–£√DQ).')
or fC and c('˙I@UwIÃ*Q G=~ ~Y.')or c('˙I@U:i„ÀphUDQ.')local fI=(d.now or 0)>0 and(c('¿E]R]w')..E.product(d,1)..((d.now or 0)>1 and(', '..E.product(d,2))or''))
or c('–•R]:j»ZY»LPqRÀZ—ÑN')local dy=d.air and c('z ıXL —çE')or d.station and c('z –ïH /AX')or c('z –êG /tE')
if b.Prison and b.Prison.has(f)then dy=dy..c(' ¬∑ –¢ˆ')end
return{lvl=ay,popStr=cj,econTag=aw.tag,badge=table.concat(a9,' ¬∑ '),mapSub=ec..' ¬∑ '..cj..' ¬∑ '..aw.tag,lines={fO,fj,fs,fI..dy},
}end
function w.verbalThemes(d)if not d then return{}end
if d.ghost then
local aN=c('–£J˘BR,C*Up~Wf.')return{{c('–ß'),aN},{c('–ó⁄ELO≈ˇ'),c('¿&U€Hd=À∆~.')},
{c('˝—Ñ'),c('˝+=ÀCPÿTf.')},{c('–ë'),c('¿«yDQ,t€pEf.')},}end
local j=d.d
local e8=j.clean>=8 and c('–£AXYLAK]Ii”‰T,A[L¡LIT.')
or j.clean>=5 and c('ﬂ YÀiJ˘ƒG,ÓÊANd@ˆBÎÃCA⁄.')or c('–£t≈Íoej,^Ú„R]A Ûˆe.')
local gl=(d.risk or 50)>=58 and c('ıPNhjTZMˆF')or c('ﬂA›”ZÃ÷F')local fk=not d.services[3]and c('˜]d=U˘AOyUDQ.')
or d.services[3].open==0 and c('–úR+d=U˘p÷*.')or j.care>=7 and c('–úRÀZ@AI„,Ë¡ﬁ÷.')or c('ıIËU€Q,ÓPNh QetiJ˘.')
local dI=A((j.clean+j.care+j.safe)/3)local fb=dI>=7 and c('ı ˘W Ÿi⁄TF')or dI>=5 and c('–ëCEÀ,Ó NF')or c('–ñŸ “r∆EGV◊REfF')
local f8=(d.power or 0)>=65 and c('˜QKˆdBÎÃ.')or c('ı„IÈCÂˆeﬁˆ„U.')local d8=d.services[4]and d.services[4].open>0
local cQ
if j.safe>=8 then
cQ=d8 and c('ﬂBWˇK&B«=,A„IÈC~T.')
or c('ı„IÈ^iJ˘ œ”LC~T.')elseif j.crimes>0 then
cQ=(d8 and c('¿«JARqÂˆe h~; ')or c('sJ˘ “rDQ; '))..c('+ ÷ÒQˆË€&@HpÚ€+È.')
else
cQ=c('˙ÿTMCNÛ+,PÊIÛ∆CT.')end
return{{c('–ß'),e8},{c('–ó⁄ELO≈ˇ'),gl..fk},{c('˝—Ñ'),fb..f8},
{c('–ë'),cQ},}end
function w.addContact(ao,cO,f,eD)for K,g in ipairs(w.contacts)do
if g.name==ao and g.cid==f then
g.trust=G((g.trust or 50)+(eD or 0),0,100)b.dirty=true
return g
end
end
local aW={id=#w.contacts+1,name=ao,role=cO,cid=f,trust=G(14+(eD or 0),0,100)}
w.contacts[#w.contacts+1]=aW
b.dirty=true
return aW
end
function w.cityScale(d)if not d or d.ghost or not d.d then return{}end
local av,j,du=b.Civic,d.d,d.services or{}local function ap(i)return du[i]~=nil and du[i].open>0 end
local function cq(B,u,H,g,P)return B>=8 and u or B>=6 and H or B>=4 and g or P end
local aw=av.econState(d)local cl=b.Items and b.Items.weeklyRoomRent and b.Items.weeklyRoomRent(d)or 8
local bJ=A((av.meanWeeklyWage(d)or 25)*(aw.mult or 1))local C={}local function aa(...)local p={...}if b.Story and b.Story.whyTown then p[5]=p[5]..b.Story.whyTown(d.id or E.S(d.cells[1]),p[1])end
C[#C+1]=p
end
aa('clean',c('–ß'),G(j.clean,1,10),cq(j.clean,c('J˘i”f,A[ƒÿ'),c(' ˘ '),c('LBÎÃCA⁄'),c('T,A Z»œH')),
c('ı ')..A(d.water or 0)..c('%,  ')..A(d.sewer or 0)..c('%,…]jI ')..A(d.waste or 0)..'%.'..((d.now or 0)>=2 and c(' ˛ .')or''),j.clean<=3 and c('ÏdyQZXQTƒˇ.')or c('ﬂ ⁄E∆Ko.'),
{{c('–ñ¡'),'housing'},{c('–†'),'politics'}})local c4=ap(3)and G(j.care,1,10)or _(3,G(j.care,1,10))aa('care',c('–ú˘'),c4,not du[3]and c(']d=U˘DQ')or not ap(3)and c('Ã=U˘p÷*')
or cq(c4,c('I‡ ”E,PNhDQ'),c('&U€ˆÚKf'),c('NhC◊Q'),c('ÔROœDZ@Q')),ap(3)and(c('ıI„A‘E“w')..(j.doctors or 0)..'.')or c('–õŸe ÊÒh.'),
c4<=3 and c('–ëy “rPu+:KNoZyMR]AC.')or c('¿&¡ﬁ $6VIADhˆ HdY+PNh.'),{{c('–ë˘'),'clinic'},{c('˝Ÿ yMR]'),'shop'}})
aa('safe',c('–ë'),G(j.safe,1,10),cq(j.safe,c('Á„IÈC~T'),c('h»ZI'),c('+ ÷ZÎoZM€À'),c('Z + Õt€')),
(ap(4)and c('sJ˘◊Ã*QF')or c('sJ˘DQF'))..c('¿EÕRÙp‘w')..b.num(j.crimes or 0)..'.',j.safe>=7 and c('√~ “rCE:p›ROœ^NMO€ˆ.')or c('˜]¡KW q‰CI[QﬁPY,ÓO≈ˇ [H∆’[.'),
{{c('√~LC'),'law',1},{c('–†'),'politics'}})local bC=aw.id=='boom'and 9 or aw.id=='stable'and 7 or aw.id=='stagnant'and 4 or 2
if bJ>=40 then bC=bC+1 elseif bJ<22 then bC=bC-1 end
bC=G(bC,1,10)aa('work',c('–†'),bC,b.lower(aw.tag)..c(',  $')..bJ..c('  ˆ'),
aw.desc,(d.now or 0)>0 and(c('–ìYTKW‘E[w')..E.product(d,1)..'.')or c('√]⁄DQwY»V—ÑNLjRN».'),{{c('ı'),'jobs',1},{c('˜¡ '),'business',2}})
local ev=bJ>0 and(cl+14)/bJ or 1
local aD=G(A(11-ev*12),1,10)aa('price',c('–¶'),aD,cq(aD,c('ŸK¡Õ]'),c(''),c('⁄ESKÓÙM'),c('‹OÚ€Œ'))..c('V~+* $')..cl,
c('˝+*L›ÿ [C—ä[ˆ ')..G(A(ev*100),5,200)..c('%PTS ÛW@.'),c('˝MAPˇoCGo^ qHjfZ~+.'),
{{c('–ñ¡'),'housing'},{c('–ú'),'shop'}})local c9=ap(2)and 10 or(d.class or 1)>=2 and 6 or ap(1)and 4 or 1
aa('edu',c('–£¡'),c9,ap(2)and c('HiUNoQ')or c9==6 and c('~YLi‡Jˇ')or c9==4 and c('G=~ ~Y')or c('Ÿe∆“'),
c('˛Wﬁ÷@QjÿC ÛW@AOGI-@◊X…Õ.'),ap(2)and c('–úTOŸ…ÕPI@U.')or c('√iUNoGË¡e H.'),
{{c('–£¡'),'edu_law',1},{c('–ì'),'press'}})local ef=not d.roadNet or d.roadNet==E.mainNet
local cS=G(1+(ef and 3 or 0)+(d.station and 3 or 0)+(d.air and 2 or 0)+((j.road or 5)>=7 and 1 or 0),1,10)aa('way',c('–¢'),cS,(d.air and c('VG,C≈¡'))or(d.station and c(' '))or(ef and c('G=~tEÌL G'))or c('⁄EOœDQ'),
c('˝„R]tE ')..(j.road or 5)..'/10.',cS<=4 and c('–£Hﬁˆ[CW‹:…«ÂO»LC]O]M.')or c('˙ˆ[ y~tIHetÒh.'),
{{c('˝'),'transit',1},{c('–ê'),'transit',3}})local dP=G(A((j.clean+j.care+j.safe)/3*0.7+(d.power or 50)/100*3),1,10)aa('comf',c('–£ˆ'),dP,cq(dP,c('ŸËT'),c(' '),c(' '),c(' ')),
(d.power or 0)>=65 and c('˜QKˆdBÎÃ.')or c('ı„IÈﬁˆÂˆCQ.'),c('˜Y@QeLƒGVh˘ÀVuTRLCQ.'),
{{c('¿'),'go_walk'},{c('–õˆ'),'place',3}})return C
end
function w.visitedCityIds()local C={}for f in pairs(w.visited)do C[#C+1]=f end
return C
end
function w.pack()if w.activeCid and w.facts[w.activeCid]and b.Store then
b.Store.writeCityNotes(w.activeCid,et(w.facts[w.activeCid]))end
local dB={}for f,j in pairs(w.visited)do
dB[#dB+1]=f..':'..j..':'..(w.seenDay[f]or j)end
local c5={}for K,g in ipairs(w.contacts)do
c5[#c5+1]=table.concat({aL(g.name),aL(g.role),g.cid,g.trust},':')
end
return table.concat(dB,',')..'|'..table.concat(c5,';')end
function w.unpack(ac)w.visited,w.seenDay,w.facts,w.contacts,w.activeCid={},{},{},{},nil
if not ac or ac==''then return end
local gw,fd=ac:match('^([^|]*)|(.*)$')for df in(gw or''):gmatch('[^,]+')do
local f,fx,ds=df:match('^(%d+):(%d+):(%d+)$')if f then f=tonumber(f);w.visited[f]=tonumber(fx);w.seenDay[f]=tonumber(ds)end
end
for df in(fd or''):gmatch('[^;]+')do
local bU,gc,f,cS=df:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if bU then
w.contacts[#w.contacts+1]={id=#w.contacts+1,name=aP(bU),role=aP(gc),cid=tonumber(f),trust=tonumber(cS)}end
end
end
b.Know=w
q.reg('knowledge',w)
end
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c,b3=b.L,b.Ltbl
local E,av,w=b.World,b.Civic,b.Know
local cx={'–ò–ª—å—è','–ú–∞—Ä–∫','–ü–∞–≤–µ–ª','–ê–Ω—Ç–æ–Ω','–í–∏–∫—Ç–æ—Ä','–õ–µ–≤','–†–æ–º–∞–Ω','–û–ª–µ–≥','–ü—ë—Ç—Ä','–§—ë–¥–æ—Ä','–ï–≥–æ—Ä','–Ø–∫–æ–≤'}
local cw={'–ê–Ω–Ω–∞','–í–µ—Ä–∞','–ï–ª–µ–Ω–∞','–ù–∏–Ω–∞','–û–ª—å–≥–∞','–°–æ—Ñ—å—è','–ú–∞—Ä–∏—è','–ö–ª–∞—Ä–∞','–î–∏–Ω–∞','–ó–æ—è','–†–∏—Ç–∞','–õ–∏–¥–∞'}local cW={}local cV={}
local cY={'–æ—Ç–∫—Ä—ã—Ç—ã–π —á–µ–ª–æ–≤–µ–∫','–±—ã–≤–∞–ª—ã–π –º–∞—Å—Ç–µ—Ä','–ª—é–±–∏—Ç –ø–æ–≥–æ–≤–æ—Ä–∏—Ç—å','—Å–¥–µ—Ä–∂–∞–Ω–Ω—ã–π –Ω—Ä–∞–≤','–¥—É—à–∞ –∫–æ–º–ø–∞–Ω–∏–∏','–∑–Ω–∞–µ—Ç –≤—Å–µ—Ö –≤ –æ–∫—Ä—É–≥–µ'}local eZ={}
local F={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function F.friendTier(bs)bs=bs or 10
if bs>=80 then return c('–ëJ»K«')
elseif bs>=55 then return c('˛')elseif bs>=30 then return c('¿')elseif bs>=12 then return c('–ó')else return c('¯˘')end
end
function F.findTrust(f,ao)for K,g in ipairs(w.contacts)do
if g.cid==f and g.name==ao then return g.trust or 15 end
end
return 10
end
function F.bond(bV,B)local g=w.addContact(bV.name,bV.role,bV.cid,0)local bT=bV.cid..':'..bV.name
local d1=F.talkDay[bT]~=(b.elapsed or 0)local eo=g.trust or 14
if d1 then
F.talkDay[bT]=b.elapsed or 0
g.trust=G(eo+(b.Story and b.Story.trustGain(b.person,B)or B),0,100)end
if eo<55 and g.trust>=55 then
b.log(c('˛'),c('¯ : ')..bV.name..'.')end
return g,d1
end
function F.townPeople(f)
local d=E.Cities()[f]if not d or d.ghost then return{}end
local r,ah=b.Hero,b.Jobs
local c7=b.Under and b.Under.deadNpcs or{}local aB={}for aJ=1,5 do
local br,a2,bh,eF=f*61+aJ*17,nil,nil,nil
for K=0,4 do
bh=(br%2==0)local cc=bh and b3(cw,cV,(br%#cw)+1)
or b3(cx,cW,(br%#cx)+1)local ex=av.mayor({originId=f*13+aJ*7}):match('%S+$')or''a2=cc..' '..ex
if bh then
local ek;for K,g in ipairs(w.contacts)do if g.name==a2 then ek=true end end
if not ek and not c7[a2]then a2=cc..' '..b.Family.surname(ex,true)end
end
if not c7[a2]then break end
if b.Owner and b.Owner.gone(a2)>0 then eF=true;break end
br=br+1009
end
if not eF and not c7[a2]then
local V=20+(br*3)%42
local bX,b_,aS
if aJ<=2 and ah and ah.current and ah.current.cid==f then
aS=ah.current.craftId or 3
bX=c('˜ ')b_=(aJ==1 and c('¯ ¬∑ ')or c('˜ ¬∑ '))..r.craftName(aS)elseif aJ==1 then
aS=1
bX=c('–ú')b_=r.craftName(aS)
elseif aJ==2 then
aS=(d.now>0 and ah and ah.craftForCityPlant and ah.craftForCityPlant(d))or 4
bX=c('–£ ˘')b_=r.craftName(aS)elseif aJ==3 or aJ==4 then
aS=aJ==3 and 9 or((f+aJ)%8+1)bX=c('ı —Ñ')
b_=aJ==3 and c('˛Nod—ÑQ')or(c('–ú ¬∑ ')..r.craftName(aS))else
aS=12
bX=c('˜hOiJ˘')b_=(d.services and d.services[3]and d.services[3].open>0)and c('–§=Nd=U˘')or c('˜*E◊+')
end
local gt=b3(cY,eZ,(br%#cY)+1)local bs=F.findTrust(f,a2)aB[#aB+1]={slot=aJ,cid=f,name=a2,age=V,place=bX,role=b_,craftId=aS,trait=gt,tr=(br%#cY)+1,trust=bs,fem=bh,
}end
end
return aB
end
function F.tryTriggerFriendRequest(n,cI)if F.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local cN=b.elapsed or 0
if not cI and(cN-(F.lastReqDay or-40))<28 then return false end
local dT=E.S(b.hero)local b6={}for fH,g in ipairs(w.contacts)do
local fL=F.friendReqDay[g.name]or-99
if(g.trust or 0)>=32 and g.cid==dT and(cI or(cN-fL)>=56)then
b6[#b6+1]={idx=fH,c=g}end
end
if#b6==0 then return false end
if not cI and b.rollHero(100)>22 then return false end
local en=b6[b.rollHero(#b6)]local g=en.c
local a=b.person
local cf=b.Politics and b.Politics.mayorCid==dT
local cJ=b.Jobs and b.Jobs.current~=nil
local aV={1,2,3,4}if cJ then aV[#aV+1]=5 end
if cf or(a and a.hasRec)then aV[#aV+1]=6 end
local al=aV[b.rollHero(#aV)]if al==F.lastReqTpl and#aV>1 then
al=aV[1]==al and aV[2]or aV[1]end
F.lastReqTpl=al
F.lastReqDay=cN
F.friendReqDay[g.name]=cN
local ff=(cJ and z(6,A(b.Jobs.current.weeklyPay/5)))or 10
local Q=al==1 and(24+b.rollHero(5)*6)or al==2 and 30
or al==3 and 10
or al==4 and 8
or al==5 and ff
or 16
F.pendingReq={idx=en.idx,name=g.name,role=g.role,cid=g.cid,
tpl=al,amt=Q,}if not cI and b.Habit and b.Habit.settleFriend()then return false end
if n then
n.stopReason=c('˙ˇ  ('..g.name..') ‚Äî  !')end
b.screen='friend_req'return true
end
local dD={{'f^AIÂ'},{'XWp =¡'},{''},{''},{'ÔUH^Cf'}}F.ASKS=dD
local function dV(bH)
local aj=F.pendingReq;local a=b.person
if not aj or not a then b.screen='place';return end
local g=w.contacts[aj.idx]local c6=g and g.trust or 40
local al=aj.tpl or 1
local Q=aj.amt or 24
local dc=z(4,A(Q*0.4))if not bH then b.header(c('¿ErK«Ì'),aj.name..' ¬∑ '..F.friendTier(c6)..' '..c6..'/100')end
local a1,bt,bj,be,bd,bl,bk
if al==1 then
a1=c('˚ı   ‚Äî       ($'..Q..'). –ß   ˆ ,    ¡. ı?¸')
be=a.cash>=Q
bd=a.cash>=dc
bt=c('ı -$'..Q..' (+14 ,  )')bj=c('¿  -$'..dc..' (+4 )')bl=function()
a.cash=a.cash-Q
local ga=(c6>=72)or(b.rollHero(100)<=75)F.owedReturns[#F.owedReturns+1]={name=aj.name,amt=ga and Q or A(Q*0.5),fullAmt=Q,dueDay=(b.elapsed or 0)+14}if g then g.trust=G(g.trust+14,0,100)end
b.log(c('˛'),c('˙ '..aj.name..' $'..Q..'  .'))
end
bk=function()a.cash=a.cash-dc
if g then g.trust=G(g.trust+4,0,100)end
end
elseif al==2 then
a1=c('˚–•      ,   $'..Q..'    ! ¿    ?¸')
be=a.cash>=Q
bd=a.cash>=10
bt=c('ı  -$'..Q..' (+10 ., +15 )')bj=c('s≈j~C≈ -$10 (-2K«)')bl=function()
a.cash=a.cash-Q;a.stress=G((a.stress or 0)+10,0,100)local bx=(b.rollHero(100)<=80)and Q or A(Q*0.6)F.owedReturns[#F.owedReturns+1]={name=aj.name,amt=bx,fullAmt=Q,dueDay=(b.elapsed or 0)+14}if g then g.trust=G(g.trust+15,0,100)end
b.log(c('˛'),c('¿  ($'..Q..')  ¡  '..aj.name..'.'))end
bk=function()a.cash=a.cash-10;if g then g.trust=z(0,g.trust-2)end
end
elseif al==3 then
a1=c('˚–õ      ! ¯    ¡    ($'..Q..'). ˜  ,   ...¸')be=a.cash>=Q and a.energy>=30 and a.health>25
bd=a.cash>=(Q+8)bt=c('–†  (-$'..Q..', -34 , +18 .)')
bj=c('¯   (-$'..(Q+8)..',  )')bl=function()a.cash=a.cash-Q;a.energy=z(0,a.energy-34)a.stress=G((a.stress or 0)+18,0,100);a.health=z(1,a.health-4)if g then g.trust=G(g.trust+14,0,100)end
b.log(c('˛'),c('¿      '..aj.name..' (-$'..Q..', +18 .).'))end
bk=function()a.cash=a.cash-(Q+8);if g then g.trust=G(g.trust+8,0,100)end
end
elseif al==4 then
a1=c('˚¿   ˆ  ‚Äî  /  $'..Q..'      ˘. ı?¸')be=a.cash>=Q and a.energy>=26
bd=a.energy>=18
bt=c('˙   (-$'..Q..', -28 , +14 .)')
bj=c('¿ 1  (-16 , +6 ., -3 )')bl=function()a.cash=a.cash-Q;a.energy=z(0,a.energy-28);a.stress=G((a.stress or 0)+14,0,100)if b.EduLaw and b.EduLaw.course then b.EduLaw.course.missed=(b.EduLaw.course.missed or 0)+1 end
if g then g.trust=G(g.trust+12,0,100)end
b.log(c('˛'),c('¿  ¡   '..aj.name..'.'))end
bk=function()a.energy=z(0,a.energy-16);a.stress=G((a.stress or 0)+6,0,100)
if g then g.trust=z(0,g.trust-3)end
end
elseif al==5 then
a1=c('˚¯  ,       ! ¿ ˆ   ¡  / (-$'..Q..')?¬ª')
be=(a.cash>=Q or(b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1))and a.energy>=24
bd=true
bt=c('¿  (-$'..Q..', +15 ., +15 )')bj=c('¿    (+8 ., -4 )')
bl=function()if b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1 then
b.Jobs.current.shiftsDone=b.Jobs.current.shiftsDone-1
else
a.cash=z(0,a.cash-Q)end
a.energy=z(0,a.energy-24);a.stress=G((a.stress or 0)+15,0,100)if g then g.trust=G(g.trust+15,0,100)end
b.log(c('˛'),c('˙ ˆ   '..aj.name..' (  ).'))end
bk=function()a.stress=G((a.stress or 0)+8,0,100);if g then g.trust=z(0,g.trust-4)end
end
else
local cf=b.Politics and b.Politics.mayorCid==aj.cid
a1=cf
and c('˚–¢  N Y@‘E[! –ú‰CH‘E~ I—Ñ YZ≈SdI*? –ìEÛ+ ’≈R]∆OIoe,Ój ‰K«...¸')
or c('˚–£  ﬁJ+ q*˘A‘E“! s«‡epjSByUMBNh^Â=R]? –†’C]t÷Lf!¸')be=true
bd=a.cash>=14
bt=cf and c('˜   (-8% , +14 )')
or c('˛ ˘ˆ (+12 ., +14 )')bj=c('˛ $14   —Ñ  (+5 )')bl=function()if cf and b.Politics and b.Politics.changeApproval then
b.Politics.changeApproval(aj.cid,-8)else
a.hasRec=false;a.stress=G((a.stress or 0)+12,0,100)end
if g then g.trust=G(g.trust+14,0,100)end
b.log(c('˛'),c('–† ˘   '..aj.name..'.'))
end
bk=function()a.cash=a.cash-14;if g then g.trust=G(g.trust+5,0,100)end
end
end
local cG=(al==6)and 20 or 18
if bH then
if bH~=3 and not(bH==1 and be and a.cash>=Q*4 or bH==2 and bd and a.cash>=Q*2)then return false end
if bH==1 then bl()elseif bH==2 then bk()elseif g then g.trust=z(0,g.trust-cG)end
F.pendingReq=nil;return true
end
if b.Talk then a1=b.Talk.request(aj,a1)end
b.card(8,68,116,124);b.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local h=z(250,b.wrapAt(a1,136,76,332,27)+20)local function da()F.pendingReq=nil
if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then
b.screen='week_report'else
b.screen='place'end
end
local function c8(t,dg)if b.Habit and dD[al]then b.Habit.friend(al,t,dg)end end
b.btn(8,h,464,70,bt,function()if not be then
b.err=c('¯Z@*QKfLJCKOTO≈ˇ ‚Äî…NoZ~EÈLJﬁM!')
return
end
q.tx(function()bl();c8(1,bt);da()end)end)b.btn(8,h+80,464,70,bj,function()if not bd then
b.err=c('˛‰^ƒRŒˆO≈ˇCuDQChR ‚ÄîË¡eﬁMXH.')
return
end
q.tx(function()bk();c8(2,bj);da()end)end)b.btn(8,h+160,464,70,c('˙ (-'..cG..' )'),function()q.tx(function()if g then g.trust=z(0,g.trust-cG)end
b.log(c('˛'),c('˙    ('..aj.name..') ‚Äî   (-'..cG..').'))
c8(3,c('˙'));da()end)end)end
function F.settle(t)return dV(t)end
b.Social=F
q.reg('social',{townPeople=F.townPeople,tryTriggerFriendRequest=F.tryTriggerFriendRequest,day_step=function(a,n)
for t=#F.owedReturns,1,-1 do
local aU=F.owedReturns[t]if(b.elapsed or 0)>=aU.dueDay then
a.cash=a.cash+aU.amt
if aU.fullAmt and aU.amt<aU.fullAmt then
b.log(c('˛'),c(aU.name..'    $'..aU.amt..'  $'..aU.fullAmt..',    .'))
else
b.log(c('˛'),c(aU.name..'    +$'..aU.amt..'  ˆ!'))end
table.remove(F.owedReturns,t)end
end
end,week_end=function(a,n)local az=b.elapsed or 0
for K,g in ipairs(w.contacts)do
local fK=F.talkDay[g.cid..':'..g.name]or-99
if(g.trust or 0)>15 and az-fK>14 then g.trust=g.trust-1 end
end
for i,j in pairs(F.talkDay)do if az-j>60 then F.talkDay[i]=nil end end
F.tryTriggerFriendRequest(n)end,extra=function()return{ow=F.owedReturns,pr=F.pendingReq,ld=F.lastReqDay,lt=F.lastReqTpl,fd=F.friendReqDay,hd=F.helpedDay,td=F.talkDay}
end,setExtra=function(o)F.owedReturns,F.pendingReq=o.ow or{},o.pr
F.lastReqDay,F.lastReqTpl=o.ld or-40,o.lt or 0
F.friendReqDay,F.helpedDay,F.talkDay=o.fd or{},o.hd or{},o.td or{}F.selectedNpc,F.lastLine=nil,nil
end,screens={friend_req=dV},})
end
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c,b3,aL,aP=b.L,b.Ltbl,b.esc,b.unesc
local E=b.World
local cx={'–ú–∞—Ä–∫','–ê—Ä—Ç—É—Ä','–ü–∞–≤–µ–ª','–ò–ª—å—è','–õ–µ–≤','–ú–∞–∫—Å–∏–º','–Ø–Ω','–ê—Ä—Ç—ë–º','–§—ë–¥–æ—Ä','–û–ª–µ–≥'}
local cW={}local cw={'–ù–∏–Ω–∞','–ï–ª–µ–Ω–∞','–ê–Ω–Ω–∞','–ú–∞—Ä–∏—è','–õ–∞–¥–∞','–í–µ—Ä–∞','–ê–ª–∏—Å–∞','–û–ª—å–≥–∞','–°–æ—Ñ—å—è','–ö–ª–∞—Ä–∞'}local cV={}
local eT={'–õ–∏–Ω–¥','–ú–∞–π–µ—Ä','–†—É–¥–∏–Ω','–°–µ–≤–µ—Ä–∏–Ω','–ö–æ–≤–∞–ª—å','–ë–µ—Ä–≥','–í–µ—Ç—Ä–æ–≤','–ë–µ–ª–æ–≤'}local eS={}local eY={'–°–∏–ª–∞','–í—ã–Ω–æ—Å–ª–∏–≤–æ—Å—Ç—å','–õ–æ–≤–∫–æ—Å—Ç—å','–ò–Ω—Ç–µ–ª–ª–µ–∫—Ç','–•–∞—Ä–∏–∑–º–∞','–í–Ω–∏–º–∞—Ç–µ–ª—å–Ω–æ—Å—Ç—å'}
local eX={}local eR={'–ù–µ—Ç','–õ—ë–≥–∫–æ–µ –Ω–µ–¥–æ–º–æ–≥–∞–Ω–∏–µ','–¢—è–∂—ë–ª–∞—è –±–æ–ª–µ–∑–Ω—å','–ö—Ä–∏—Ç–∏—á–µ—Å–∫–æ–µ —Å–æ—Å—Ç–æ—è–Ω–∏–µ'}local eQ={}
local r={}function r.statNames()return b.ru and eY or eX end
function r.illName(fS)return b3(eR,eQ,(fS or 0)+1)end
function r.rollName(a)local cc=a.sex==1 and(b.ru and cx or cW)or(b.ru and cw or cV)local ed=b.ru and eT or eS
local i=b.rollHero(#ed)a.name=cc[b.rollHero(#cc)]..' '..ed[i]..(b.ru and a.sex==2 and(i==3 or i==4 or i>=7)and'–∞'or'')end
function r.reroll()b.hr=1+((b.hr or 19)+Y(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+_(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}r.rollName(a)for K=1,15 do
local i=b.rollHero(6)while a.stats[i]>=9 do i=i%6+1 end
a.stats[i]=a.stats[i]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function r.freePoints(a)local J=a.stats
return 33-(J[1]+J[2]+J[3]+J[4]+J[5]+J[6])end
function r.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function r.age(a)if not a then return 22 end
local b5=a.birthY or r.birthYear(a)local dU=b.current()return b.year-b5-((dU<(a.m or 7)or(dU==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function r.spawn(e6)local a_=E.Cities()local a3={}for v,d in ipairs(a_)do
if not d.ghost and d.pop>0 and(not d.roadNet or d.roadNet==E.mainNet)then a3[#a3+1]=v end
end
local a=e6 or b.person or r.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=r.birthYear(a)local bi=a3[b.rollHero(#a3)]for K=1,12 do
local eE=a3[b.rollHero(#a3)]if(a_[eE].founded or 1500)<=a.birthY then bi=eE;break end
end
a.home=bi
local a8=b.rollHero(3)==1 and a3[b.rollHero(#a3)]or bi
local bM=q.mods.story
if bM and bM.pickTown then
local cT,fV=bM.pickTown(a3)if cT then a8=cT;if fV then bi=cT;a.home=cT end end
end
a.startCid=a8
a.start=a_[a8].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local ce=a_[bi]local dZ=b.rollHero(100)a.familyTier=dZ<=20 and 3 or dZ<=68 and 2 or 1
local fD=ce.services and ce.services[1]and ce.services[1].open>0
a.edu=1
if fD and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and ce.services[2]and ce.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))
a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=a8==bi and'relatives'or'none'a.homeCid=a8==bi and bi or 0
a.health=92
a.energy=90
a.satiety=85
a.mood=72
a.stress=10
a.happy=72
a.illness=0
a.sleepDebt=0
a.rations=2
a.meds=a.chronic>0 and 1 or 0
a.bagType=1
a.skills={work=a.edu>=3 and 20 or 5,nav=5,drive=0,count=a.stats[4]*4}a.crafts=a.crafts or{}a.travel=0
a.alive=true
a.weeksExp,a.hasRec,a.rentDebt,a.traits=0,false,0,{}b.person=a
b.logbook={}if b.log then
b.log('',c(a.name..'  ˆ   . '..E.title(a_[a8])..'.'))end
if b.Know then b.Know.onArrive(a8)end
if b.Store then b.Store.swapActiveTown(a8)end
if bM and bM.begin then bM.begin(a,a8)end
if b.Family then b.Family.begin(a)end
return a
end
local eM={[0]=0,8,18,40,65}local eN={[0]=0.0,0.4,0.8,1.6,2.6}function r.maxVolume(a)local K,dM=0,0
if q.mods.transit and q.mods.transit.cargoBonus then K,dM=q.mods.transit.cargoBonus()end
return q.cfg.baseBagLiters+(eM[a.bagType or 0]or 0)+(dM or 0)
end
function r.trait(a,ao)return a and a.traits and a.traits[ao]end
function r.maxWeight(a)local c2=(r.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if q.mods.transit and q.mods.transit.cargoBonus then c2=c2+(q.mods.transit.cargoBonus()or 0)end
return q.cfg.baseCarryKg+q.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(c2 or 0)end
function r.curWeight(a)local by=eN[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if q.mods.items_housing and q.mods.items_housing.bagWeight then
by=by+q.mods.items_housing.bagWeight()end
return A(by*10)/10
end
function r.curVolume(a)local by=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if q.mods.items_housing and q.mods.items_housing.bagVolume then
by=by+q.mods.items_housing.bagVolume()
end
return A(by*10)/10
end
function r.stepEnergy(a,fE)local fv=a.stats and a.stats[2]or 5
local fP=G(r.curWeight(a)/z(1,r.maxWeight(a)),0,1.5)local aH=(1.25-0.05*fv)*(1+0.4*fP)if r.trait(a,'lame')then aH=aH*(q.mods.items_housing and b.Items.hasItem(15)and 1.2 or 1.5)end
if b.Maim then aH=aH*b.Maim.step(a)end
local c0=math.ceil(fE*aH)if(a.illness or 0)==1 then return math.ceil(c0*1.25)elseif(a.illness or 0)>=2 then return c0*2 end
return c0
end
function r.healthCap(a)local V=r.age(a)local c3=100-z(0,V-50)-z(0,V-70)
if r.trait(a,'lungs')then c3=c3-10 end
return G(c3,25,100)end
function r.heal(a,B)if a.health<r.healthCap(a)then a.health=_(r.healthCap(a),a.health+B)end
end
function r.illnessRisk(a,aX)local p,dC=2,{}local function aa(B,ge,fu)p=p+B;dC[#dC+1]=c(ge,fu)end
local d=E.city(b.hero)local T=b.current()if T==12 or T<=2 then
if b.Items and b.Items.hasItem(17)then p=p+0 else aa(2,'–∑–∏–º–∞ –±–µ–∑ —Ç—ë–ø–ª–æ–π –æ–¥–µ–∂–¥—ã','winter without a coat')end
end
if d and d.d and d.d.clean<=3 then aa(3,'–≥—Ä—è–∑–Ω—ã–π –≥–æ—Ä–æ–¥','dirty town')end
if a.satiety<30 then aa(6,'–Ω–µ–¥–æ–µ–¥–∞–Ω–∏–µ','hunger')end
if a.energy<20 then aa(4,'—É—Å—Ç–∞–ª–æ—Å—Ç—å','exhaustion')end
if(a.stress or 0)>70 then aa(3,'–Ω–µ—Ä–≤—ã','stress')end
if r.age(a)>55 then aa(2,'–≤–æ–∑—Ä–∞—Å—Ç','age')end
if r.trait(a,'lungs')then aa(4,'—Å–ª–∞–±—ã–µ –ª—ë–≥–∫–∏–µ','weak lungs')end
if aX=='open'then aa(b.heat(b.hero)<=5 and 22 or 10,'–Ω–æ—á—å –ø–æ–¥ –æ—Ç–∫—Ä—ã—Ç—ã–º –Ω–µ–±–æ–º','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local P=b.Events.illnessRisk(E.S(b.hero))if P>0 then aa(P,'—ç–ø–∏–¥–µ–º–∏—è','epidemic')end
end
if b.Odds and b.Odds.has('hard')then p=A(p/2)end
return p,dC
end
function r.sleepNight(a,aX,gy)local aW=aX=='home'and q.cfg.sleepHome
or aX=='dorm'and q.cfg.sleepDorm
or(aX=='tent'or aX=='ride')and q.cfg.sleepTent
or q.cfg.sleepOpen
if b.Odds then aW=aW+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then r.heal(a,1)end end
local b0=aX~='open'
if b.heat(b.hero)<=0 and not b0 then
aW=Y(aW*0.5);a.health=z(0,a.health-6)end
if a.satiety<25 then aW=Y(aW*0.65);a.health=z(0,a.health-3)end
a.energy=G(a.energy+aW,0,100)a.stress=z(0,A((a.stress or 0)*(aX=='home'and 0.86 or b0 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=z(0,a.health-5)end
if a.illness==0 then
if b0 and a.satiety>=35 then r.heal(a,1)end
if b.rollHero(1000)<=r.illnessRisk(a,aX)then
a.illness=1
b.log(c('–ó'),c('Ï›RJrLƒRQCYÃH.'))
end
elseif a.illness==1 then
local fe=aX=='home'and 40 or b0 and 25 or 5
local p=b.rollHero(100)if p<=fe then a.illness=0
elseif p>(b0 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b0 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=z(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=G(A((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local T=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=G(T>60 and T-z(1,Y((T-60)*0.1))or T<50 and T+1 or T,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function r.birthday(a)a.age=r.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=_(a.health,r.healthCap(a))
end
function r.migrateFrom11(bQ,gx)local dk,f0,e2=(bQ or''):match('^|([^|]+)|([%d,]+)|(.*)$')local u={}for L in(f0 or''):gmatch('%d+')do u[#u+1]=tonumber(L)end
local a=r.reroll()if dk and#u==10 then
a.name,a.sex,a.age=dk,u[1],u[2]
a.stats={5,G(u[3],1,10),5,5,5,G(u[4],1,10)}a.m,a.day,a.home,a.start,a.travel=u[6],u[7],u[8],u[9],u[10]a.skills={work=10,nav=u[4]*8,drive=u[5]*8,count=20}end
b.person=r.spawn(a)if dk and#u==10 then b.hero=u[9];b.sel=u[9];b.center=u[9]end
b.logbook={}for j in(e2 or''):gmatch('[^;]+')do b.logbook[#b.logbook+1]=j end
end
function r.bioLines(a)local a_,cu=E.Cities(),E.Countries()local dd=a_[a.home or 1]or a_[1]local D=a_[a.startCid or 1]or dd
local ft=({c('–ë@ I≈TH'),
c('–®~=À  ÿ'),c('–†ÔfTZ‡Jˇ'),c('˛WiUNoQ'),})[a.edu or 1]local fw=({c('˜ YdhTVIT^ÂeO¡À «.'),
c('˙+◊ÃÂCVtSLLJÕR.'),c('˙f+CÒCÎ‰UÈ^C*.'),})[a.familyTier or 2]local fU=a.startCid~=a.home
and c('¿ÎBNh^ÂWBœA F')..E.title(D)..'.'or a.outcast and c('˜ ¡ “r ‰,ÓKNp÷*.')or a.noKin and c('–†À ⁄∆PÿWr.')
or c('–†ÀZ “r ‰.')local e7=(a.chronic or 0)>0
and c('˙fTR:B=A ˘L I…@QËRÚ.')or c('–•EU„»DhSDZXÔ„T.')
return{string.format('%02d.%02d.%04d  ¬∑  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,E.title(dd),E.title(cu[dd.country])),fw,c('˙I@Uw')..ft,fU,e7,}end
local ct={'–ö–æ–∂–µ–≤–Ω–∏–∫','–¢–∫–∞—á –∏ –ø–æ—Ä—Ç–Ω–æ–π','–°–ª–µ—Å–∞—Ä—å-–º–µ—Ç–∞–ª–ª–∏—Å—Ç','–°—Ç–æ–ª—è—Ä-–ø–ª–æ—Ç–Ω–∏–∫','–ì–æ–Ω—á–∞—Ä-—Å—Ç–µ–∫–æ–ª—å—â–∏–∫',
'–ú–µ—Ö–∞–Ω–∏–∫-—Å–±–æ—Ä—â–∏–∫','–ß–∞—Å–æ–≤—â–∏–∫-—é–≤–µ–ª–∏—Ä','–ó–µ–º–ª–µ–¥–µ–ª–µ—Ü','–¢–æ—Ä–≥–æ–≤–µ—Ü','–ì–æ—Ä–æ–¥—Å–∫–æ–π –º–∞—Å—Ç–µ—Ä','–£—á—ë—Ç –∏ —Ñ–∏–Ω–∞–Ω—Å—ã','–õ–µ—á–µ–±–Ω–æ–µ –¥–µ–ª–æ','–ù–∞—É–∫–∞ –∏ —à–∫–æ–ª–∞','–ü—Ä–∞–≤–æ –∏ –∑–∞–∫–æ–Ω','–ñ—É—Ä–Ω–∞–ª–∏—Å—Ç–∏–∫–∞','–ì–æ—Å—Å–ª—É–∂–±–∞ –∏ –ø–æ–ª–∏—Ç–∏–∫–∞','–≠–ª–µ–∫—Ç—Ä–∏–∫ –∏ —Å–≤—è–∑–∏—Å—Ç','–°–∞–Ω—Ç–µ—Ö–Ω–∏–∫','–í–æ–¥–∏—Ç–µ–ª—å','–ü–æ–≤–∞—Ä –∏ –ø–µ–∫–∞—Ä—å','–°—Ç—Ä–æ–∏—Ç–µ–ª—å','–ü—Ä–æ–≥—Ä–∞–º–º–∏—Å—Ç','–§–æ—Ç–æ –∏ –∫–∏–Ω–æ','–í–æ–µ–Ω–Ω–æ–µ –¥–µ–ª–æ','–ú—É–∑—ã–∫–∞ –∏ —Å—Ü–µ–Ω–∞','–ú–æ—Ä–µ –∏ –Ω–µ–¥—Ä–∞'
}local eO={}function r.craftName(f)return(b.ru and ct or eO)[f or 3]or ct[3]end
function r.brainy(g)return g~=nil and(g>=11 and g<=16 or g==22)end
function r.craftCount()return#ct end
function r.craftLevel(a,f)return(a and a.crafts and a.crafts[f])or 0 end
function r.craftWageBonusPct(a,f)local ay=r.craftLevel(a,f)local aH=r.brainy(f)and 0.40 or 0.25
return Y(ay*aH)
end
function r.craftRankTitle(ay)if ay>=90 then return c('ı')elseif ay>=70 then return c('–ó')elseif ay>=45 then return c('–ú')elseif ay>=20 then return c('s€RN')else return c('–£')end
end
function r.gainCraft(a,f,bo)if not a or not f or f<1 or f>#ct then return 0 end
a.crafts=a.crafts or{}local am=a.crafts[f]or 0
bo=bo or 1;if bo>0 and b.Odds and b.Odds.has('learn')then bo=bo+Y(bo/2)+(bo%2==1 and(b.elapsed or 0)%2 or 0)end
local dl=G(am+bo,0,100)
a.crafts[f]=dl
a.skills.work=z(a.skills.work or 5,dl)return dl
end
function r.pack()local a=b.person
if not a then return''end
local J=a.stats or{5,5,5,5,5,5}for K,i in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[i]=A(a[i]or 0)end
local cE={}for i,L in pairs(a.crafts or{})do if L>0 then cE[#cE+1]=i..':'..L end end
table.sort(cE)return table.concat({aL(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,J[1],J[2],J[3],J[4],J[5],J[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aL(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aL(table.concat(cE,';'))},',')
end
function r.unpack(ac)if not ac or ac==''then r.spawn();return end
local d={}for aO in(ac..','):gmatch('([^,]*),')do d[#d+1]=aO end
if#d<30 then r.spawn();return end
local dR={}if d[34]and d[34]~=''then
for f6 in aP(d[34]):gmatch('[^;]+')do
local i,L=f6:match('^(%d+):(%d+)$')if i then dR[tonumber(i)]=tonumber(L)end
end
end
b.person={name=aP(d[1]),sex=tonumber(d[2])or 1,age=tonumber(d[3])or 22,m=tonumber(d[4])or 7,day=tonumber(d[5])or 1,birthY=tonumber(d[6])or 1910,stats={tonumber(d[7]),tonumber(d[8]),tonumber(d[9]),tonumber(d[10]),tonumber(d[11]),tonumber(d[12])},
home=tonumber(d[13])or 1,startCid=tonumber(d[14])or 1,start=tonumber(d[15])or 1,familyTier=tonumber(d[16])or 2,edu=tonumber(d[17])or 1,cash=tonumber(d[18])or 0,chronic=tonumber(d[19])or 0,housing=aP(d[20]),homeCid=tonumber(d[21])or 0,health=tonumber(d[22])or 90,energy=tonumber(d[23])or 90,satiety=tonumber(d[24])or 80,
mood=tonumber(d[25])or 70,stress=tonumber(d[26])or 0,happy=tonumber(d[27])or 70,illness=tonumber(d[28])or 0,rations=tonumber(d[29])or 0,meds=tonumber(d[30])or 0,bagType=tonumber(d[31])or 1,tent=tonumber(d[32])==1,alive=tonumber(d[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dR,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dE={}for i in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dE[i]=true end
function r.extra()local C={}for i,L in pairs(b.person or{})do if not dE[i]and type(i)=='string'then C[i]=L end end
return C
end
function r.setExtra(d)if not b.person then return end
for i,L in pairs(d)do b.person[i]=L end
b.person.traits=b.person.traits or{}
end
b.Hero=r
q.reg('hero_health',r)
end
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c,er=b.L,b.roll
local r=b.Hero
local R={}b.Face=R
R.PARTS={{{'–õ˘'},8},{{'¿¡'},16},{{'–¶ '},3},{{'–ì'},6},{{'–ë'},6},
{{'¯'},6},{{'–†'},6},{{'–ë, '},9},{{'˙'},9},{{'ıˇ'},13},{{'¿˘'},7},{{'¿'},6},}local ab,aB=1,nil
local ar=true
local a7,a0=math.sin,math.cos
local function x(a,ap)
local B,C=#a/2,{}local function cz(t)if ap then t=z(1,_(B,t))else t=(t-1)%B+1 end;return a[t*2-1],a[t*2]end
local i=B>18 and 2 or B>12 and 3 or 4
for t=1,ap and B-1 or B do
local cZ,c_=cz(t-1);local b4,b5=cz(t);local b7,b8=cz(t+1);local dW,dX=cz(t+2)for l=0,i-1 do
local d=l/i;local ey,ez=d*d,d*d*d
C[#C+1]=0.5*(2*b4+(b7-cZ)*d+(2*cZ-5*b4+4*b7-dW)*ey+(3*b4-cZ-3*b7+dW)*ez)C[#C+1]=0.5*(2*b5+(b8-c_)*d+(2*c_-5*b5+4*b8-dX)*ey+(3*b5-c_-3*b8+dX)*ez)end
end
if ap then C[#C+1],C[#C+2]=a[B*2-1],a[B*2]else C[#C+1],C[#C+2]=C[1],C[2]end
return C
end
local function eq(d)if#d>=4 then aB[#aB+1]=d end end
local function S(l,X)for i=0,X or 1 do
local d={}for t=1,_(#l,120),2 do d[t]=A(l[t]*ab)+(i==1 and 1 or i==3 and-1 or 0);d[t+1]=A(l[t+1]*ab)+(i==2 and 1 or 0)end
eq(d)end
end
local function af(an,X)for K,a in ipairs(an)do S(a,X)end end
local function bq(l,cd,cF,ba)local cC,cP=a0(ba or 0),a7(ba or 0)local a,aZ,bK={},1e9,-1e9
for t=1,#l,2 do local o,h=l[t]*ab,l[t+1]*ab;a[t],a[t+1]=o*cC+h*cP,h*cC-o*cP;aZ,bK=_(aZ,a[t+1]),z(bK,a[t+1])end
local ap={}local function C(g)if#g.p>(ar and 2 or 4)or#g.p==4 and math.abs(g.p[3]-g.p[1])>2 then eq(g.p)end end
local function aa(g,o,h)if ba then o,h=A(o*cC-h*cP),A(o*cP+h*cC)end;g.p[#g.p+1]=o;g.p[#g.p+1]=h end
for h=Y(aZ),Y(bK),cd do
local L,aE=h+0.5,{}for t=1,#a-3,2 do local H,j=a[t+1],a[t+3];if(H<=L)~=(j<=L)then aE[#aE+1]=a[t]+(L-H)/(j-H)*(a[t+2]-a[t])end end
table.sort(aE)local cp={}for t=1,#aE-1,2 do
local u,H=A(aE[t]),A(aE[t+1])-1
if cF then
local k={}for K,g in ipairs(cF)do for P=1,#g-3,2 do local T,B=g[P+1]*ab,g[P+3]*ab;if(T<=L)~=(B<=L)then k[#k+1]=A((g[P]+(L/ab-g[P+1])/(g[P+3]-g[P+1])*(g[P+2]-g[P]))*ab)end end end
table.sort(k)for K,o in ipairs(k)do if o>u and o<H then cp[#cp+1]={u,o-1};u=o+1 end end
end
if H>=u then cp[#cp+1]={u,H}end
end
local az={}for K,J in ipairs(cp)do
local g
for i,N in ipairs(ap)do if N.a<=J[2]and N.b>=J[1]then g=table.remove(ap,i);break end end
if g and#g.p>108 then local B=#g.p;local d={p={g.p[B-1],g.p[B]},a=g.a,b=g.b,x=g.x};C(g);g=d end
if not g then g={p={},x=J[1]};aa(g,J[1],h)else
local d=G(g.x,z(g.a,J[1]),_(g.b,J[2]))if cd==1 then if d~=g.x then aa(g,d,h-1)end;aa(g,d,h);g.x=d end
end
local P,y=J[1],J[2];if(g.x-P)>(y-g.x)then P,y=y,P end
if cd>1 or P~=g.x then aa(g,P,h)end;aa(g,y,h)g.a,g.b,g.x=J[1],J[2],y;az[#az+1]=g
end
for K,N in ipairs(ap)do C(N)end
ap=az
end
for K,N in ipairs(ap)do C(N)end
end
local function Z(l,cF)bq(l,1,cF)end
local function bR(l,ba,cd)if ar then bq(l,cd or 3,nil,ba or 0.8)end end
local function aA(l,fA)local aZ,bK=1e9,-1e9
for t=2,#l,2 do aZ,bK=_(aZ,l[t]),z(bK,l[t])end
aZ=z(aZ,fA or aZ)for h=Y(aZ*ab),Y(bK*ab),3 do
local L,aE=(h+1.5)/ab,{}for t=1,#l-3,2 do local u,H,g,j=l[t],l[t+1],l[t+2],l[t+3];if(H<=L)~=(j<=L)then aE[#aE+1]=u+(L-H)/(j-H)*(g-u)end end
table.sort(aE)for t=1,#aE-1,2 do local u,H=A(aE[t]*ab),A(aE[t+1]*ab);if H>u then aB[#aB+1]={u,h,H-u,w=3}end end
end
end
local function ag(o,h,O,k)aB[#aB+1]={A(o*ab),A(h*ab),z(1,A(O*ab)),w=z(1,A(k*ab))}end
local function fT(k)local C,B={},#k;for t=1,B,2 do C[#C+1]=50+k[t];C[#C+1]=k[t+1]end;for t=B-1,1,-2 do if k[t]>0 then C[#C+1]=50-k[t];C[#C+1]=k[t+1]end end;return C end
local function d2(a)local N={};for t=1,#a,2 do N[t],N[t+1]=100-a[t],a[t+1]end;return N end
local function aF(o,h,p,B,gf)local a={};B=B or 12;for i=0,B do local u=i/B*6.2832;a[#a+1]=o+a0(u)*p;a[#a+1]=h+a7(u)*(gf or p)end;return a end
local function bg(o,h,p)Z(aF(o,h,p,8))end
local eW={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cy={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local dH={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cy,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cy,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cy,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cy,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function R.parse(J)local d={}for B in tostring(J or''):gmatch('%d+')do d[#d+1]=tonumber(B)end
for i,a in ipairs(R.PARTS)do d[i]=z(1,_(a[2],d[i]or 1))end
return d
end
local dF={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cX={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function R.random(gh,J,aR)local function p(i,B)return J and er(J,990+i,B)or b.rollHero(B)end
local y=gh==2
local function aC(i,d)return d[p(i,#d)]end
local ae=y and aC(1,{6,7,8,9,10,14,15,16,7,14})or aC(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local e9=dF[aR]and p(13,4)>1 and dF[aR]or y and aC(10,{1,4,3,6,4})or aC(10,{1,2,3,5,6,2})local gq=cX[aR]and p(14,5)<=(aR==24 and 4 or 2)and not(y and cX[aR]==4)and cX[aR]or p(11,3)==1 and(y and aC(12,{2,9,6,3,9})or aC(12,{2,3,4,5,2,12}))or 1
return table.concat({y and aC(2,{1,2,4,5,7,8})or p(2,8),ae,p(3,3),y and aC(4,{1,2,4,4,6,5})or aC(4,{1,2,3,5,6,1}),y and aC(5,{2,5,1,4,2})or p(5,6),y and aC(6,{1,2,5,1,4})or p(6,6),y and aC(7,{1,2,3,3,4,6})or aC(7,{1,2,4,5,1,6}),y and 1 or p(8,2)==1 and 1 or p(9,9),e9,gq,p(15,7),p(16,2)==1 and 1 or p(17,6)},'.')
end
local function cK(J)local B=7;for t=1,#(J or'')do B=(B*31+J:byte(t))%99991 end;return B end
function R.of(a)if not a.look then a.look=R.random(a.sex,cK(a.name))end
local d=a.traits
if d and(d.eye or d.blind)then local l=R.parse(a.look);l[10]=d.blind and 13 or 8;return table.concat(l,'.')end
return a.look
end
local dG={}for B in('–ê–Ω–Ω–∞ –í–µ—Ä–∞ –ï–ª–µ–Ω–∞ –ù–∏–Ω–∞ –û–ª—å–≥–∞ –°–æ—Ñ—å—è –ú–∞—Ä–∏—è –ö–ª–∞—Ä–∞ –î–∏–Ω–∞ –ó–æ—è –†–∏—Ç–∞ –õ–∏–¥–∞ –ê–≥–∞—Ç–∞ –í–∞—Ä—è Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do dG[B]=true end
function R.full(ao,f)
if ao:find(' ')then return ao end
local cv=b.Family
if cv and cv.p and cv.p.n:match('^%S+')==ao then return cv.p.n end
if b.Social and f then for K,l in ipairs(b.Social.townPeople(f))do if l.name:match('^%S+')==ao then return l.name,l end end end
for K,g in ipairs(b.Know.contacts)do if g.name:match('^%S+')==ao then return g.name,g end end
return ao
end
function R.who(o,h,bG,N,a4)local ao,l=R.full(N.name,N.cid)local bh,aR,V=N.fem,N.craftId or l and l.craftId,N.age or l and l.age
if bh==nil then bh=dG[ao:match('^%S+')or'']or false end
local cO=N.role or l and l.role
if not aR and cO then for i=1,b.Hero.craftCount()do if cO:find(b.Hero.craftName(i),1,true)then aR=i;break end end end
local k=cK(ao)R.draw(o,h,bG,N.look or R.random(bh and 2 or 1,k,aR),V or 24+k%38,a4)end
function R.kid(i)if not i.look then
local k,u=cK(i.n)+(i.b or 0),R.parse(R.of(b.person))local l=b.Family and b.Family.p
local H=l and R.parse(R.random(l.f and 2 or 1,cK(l.n)))or R.parse(R.random(i.f and 2 or 1,k+5))
local g=R.parse(R.random(i.f and 2 or 1,k))for K,ak in ipairs({1,3,4,5,6,7,11})do g[ak]=er(k,60+ak,2)==1 and u[ak]or H[ak]end
g[8],g[10]=1,1
i.look=table.concat(g,'.')end
return i.look
end
local eV={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function e4(y,V,a4)local X=ar and 1 or 0
local eu=(V>=58 and y[3]==1)and 3 or V>=66 and 3 or y[3]local bn=eV[y[11]]if V<15 then bn={12.6,55,1,1};y[8],y[9],y[10],y[1]=1,y[9]%2==1 and 3 or 1,1,y[1]%2==1 and 2 or 3;if y[4]==3 then y[4]=2 end;if y[5]==3 then y[5]=5 end end
local as,I,f_,s=bn[1],bn[2],64+bn[3],75+bn[4]local ad=eW[y[1]]local O=ad[7]local at,H=y[10],y[8]local ae=dH[y[2]]or nil
if ae and ae[2]and(at==4 or at==5 or at==10 or at==11)and not ae[1]and not ae.two then ae=dH[2]end
local function aG(a,gn,ba)
local D={}for i,l in ipairs(gn or{})do D[i]=x(l,true)end
if eu==1 then Z(a,ar and D or nil)else aA(a);if eu==2 then if ar then bq(a,2,D,1.2)else bq(a,2,nil,1.2)end else for K,l in ipairs(D)do S(l,0)end end;S(a,X)end
end
if ae and ae[1]then aG(x(ae[1]),ae[4])end
local bx=ae and ae[1]if bx then aA({38,74,62,74,63,100,37,100,38,74})end
af({x({39,78,38.5,90,34,96},true),x({61,78,61.5,90,66,96},true)},X)bq({40,80,60,80,61,92,54,94,40,87,40,80},ar and 2 or 3)local g=y[9]local dL=x({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local aY={table.unpack(dL)};aY[#aY+1],aY[#aY+2]=0,113
if bx or g~=2 and g~=6 and g~=7 then aA(aY,not bx and 96)end
local gr={48,100,52,100,54,113,46,113,48,100}if g==1 then af({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},X);bg(52.5,107,1);bR({70,96,95,102,100,113,76,113,70,96})
elseif g==2 then Z(aY);aA({37,91,50,114,63,91,50,98,37,91});af({{37,91,43,103,50,99,57,103,63,91}},0);Z(gr);ag(24,103,8,1);ag(30,96,1,9);ag(69,96,1,9)elseif g==3 then af({x({36,91,42,98,50,100,58,98,64,91},true),x({33,94,40,102,50,104,60,102,67,94},true)},X);for i=0,5 do local o=8+i*14;S({o,111,o+4,105,o+8,111,o+12,105},0)end
elseif g==4 then bq(aY,3,{x({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aA(x({36,90,42,104,50,108,58,104,64,90,50,98}));S(x({35,92,41,105,50,109,59,105,65,92},true),X);for i=0,6 do local u=0.5+i*0.357;bg(50+a0(u)*12,91+a7(u)*9,1.3)end
elseif g==5 then bq(aY,2,nil,0.5);aA({37,91,50,114,63,91,50,98,37,91});af({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},X)elseif g==6 then Z(aY);Z({37,84,63,84,65,97,35,97,37,84});ag(38,90,24,1);ag(38,94,24,1)
elseif g==7 then Z(aY);aA({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for i=0,2 do ag(49,103+i*4,2.4,2.4)end;for K,l in ipairs({8,78})do ag(l,100,14,1);ag(l,103,14,1)end;ag(34,97,1,8);ag(65,97,1,8)elseif g==8 then af({{37,92,43,102,50,99,57,102,63,92}},X);Z({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ag(33,101,3,3);ag(64,101,3,3);ag(43,109,14,1)
else af({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},X);bR({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);S(x({33,94,34,106,42,110,44,107},true),2);S(x({67,94,68,103,66,108},true),2);bg(66,109,2.4)end
S(dL,X)for K,l in ipairs({-1,1})do local P=x({50+l*(O-2),46,50+l*(O+3),43,50+l*(O+5.5),48,50+l*(O+3.5),56,50+l*(O-1),61});if bx then aA(P)end;S(P,X);if ar then S(x({50+l*(O+3),47,50+l*(O+0.5),51,50+l*(O+2.5),55},true),0)end end
local ew=x(fT(ad));aA(ew,not bx and 74)local gi={50+ad[5]+0.5,ad[6],50+ad[7],ad[8],50+ad[9],ad[10],50+ad[11],ad[12],50+ad[13],ad[14],50+ad[13]-4,ad[14]-2,50+ad[11]-6,ad[12]-3,50+ad[9]-9,ad[10],50+ad[7]-5,ad[8]+3,50+ad[5]-3,ad[6]+2}
bR(x(gi),0.85);S(ew,X)local P=y[4]for K,l in ipairs({-1,1})do
local o=50+l*as
local function aK(...)local d={...};for t=1,#d,2 do d[t]=o+l*d[t];d[t+1]=I+d[t+1]end;return d end
local k=P==2 and 4.2 or P==3 and 2 or P==5 and 2.6 or 3.3
local b2=P==6 and x(aK(-6.5,1.5,-2,-2.6,3,-k-0.4,7.5,-2.2),true)or P==5 and x(aK(-6.5,-0.6,-2,-k,3,-k+0.4,7,1.4),true)or x(aK(-6.5,0.8,-2.5,-k+0.3,2.5,-k,7,-0.2),true)
local fQ=x(aK(-6.5,0.8,-2,k*0.75,3,k*0.7,7,P==6 and-2 or P==5 and 1.4 or-0.2),true)local eb=P==2 and 2.7 or 2.4
Z(aF(o,I-(P==3 and 0.2 or 0.5),eb,10,_(eb,k-0.4)))if ar then ag(o-1.3,I-1.9,1.1,1.1)end
S(b2,ar and 2 or R.coarse and 0 or 1);if not R.coarse then S(fQ,0)end
if ar and P~=3 then S(x(aK(-5,-k-1.2,1,-k-2.6,7,-k+0.2),true),0)end
if P==4 then af({aK(6.5,-0.4,10,-3),aK(4.5,-2.4,7.5,-5.6),aK(2,-3.2,3.6,-6.4)},0)end
if P==5 or V>=50 then S(x(aK(-5,k+1.8,1,k+3.6,6,k+1.4),true),0)end
if ar then bR(aK(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),l>0 and 0.9 or 2.2,2)end
local p=y[5]local d=p==3 and 3.6 or p==5 and 1 or p==6 and 3 or 2.2
local u,T,cs=-9.5,-10.5,-7.5
if p==2 then u,T,cs=-8.5,-12.5,-8 elseif p==4 then u,T,cs=-11.5,-10.5,-6 elseif p==6 then u,T,cs=-7,-10,-10.5 elseif p==1 then u,T,cs=-9.5,-10,-9 end
Z(x(aK(-8,u,0,T,8.5,cs,1,T+d,-7.5,u+d)))
end
local B=y[6]local a6=B==4 and 7 or B==5 and 5 or B==1 and 4.2 or 5.2
local U=f_+(B==2 and 2 or B==3 and 2.5 or B==1 and-1 or 0)local b4=B==3 and 4.5 or B==6 and 4.5 or 2.6
local gb=B==5 and x({52.5,U-8,53,U-5},true)or x({53.5,I-2,50+b4-(B==2 and 0.6 or 0),(I+U)/2-1,B==6 and 51 or 52.5,U-5,54,U-2},true)
S(gb,B==3 and X or 0)if B==5 then S(aF(50,U-2.5,4,12,3.6),0)end
S(x({50-a6,U-3,50-a6-0.6,U,50-a6+2,U+1.2,47.5,U+0.4,50,U+2,52.5,U+0.4,50+a6-2,U+1.2,50+a6+0.6,U,50+a6,U-3},true),0)Z(aF(50-a6*0.52,U+0.4,1.5,8,0.9));Z(aF(50+a6*0.52,U+0.4,1.5,8,0.9))
bR({53,I+4,56,U-6,50+a6+2,U-2,53.5,U-3,53,I+4},0.6,2)if ar then af({{49,U+4,48.6,s-4},{51,U+4,51.4,s-4}},0)end
local T=a4==1 and(y[7]==6 and 6 or 2)or a4==2 and 5 or y[7]local an,p,aM=-1,-1,0
if T==2 or T==6 then an,p,aM=-2.6,-2.6,1.2 elseif T==4 then an,p=0.6,-3 elseif T==5 then an,p,aM=2,2,-0.6 end
if T==6 then
local N=x({39,s+an,50,s-0.5,61,s+p,57,s+5,50,s+7,43,s+5});Z(N);ag(42.5,s+0.6,15,2)else
local dz=T==3 and 3.6 or 2
Z(x({40,s+an,46,s-dz,50,s-dz+1,54,s-dz,60,s+p,55,s+aM+0.7,50,s+aM+1,45,s+aM+0.7}))
S(x({39,s+an,45,s+aM+0.6,50,s+aM+0.8,55,s+aM+0.6,61,s+p},true),X)S(x({43.5,s+aM+(T==3 and 4 or 3),50,s+aM+(T==3 and 6 or 4.6),56.5,s+aM+(T==3 and 4 or 3)},true),0)end
if ar and H~=4 and H~=5 and H~=8 then bR({45,s+7,55,s+7,53,s+9.5,47,s+9.5,45,s+7},0,2)end
if T==2 and ar then af({x({37,s-5,35,s-2,36,s+1},true),x({63,s-5,65,s-2,64,s+1},true)},0)end
local ai=ad[16]-89
if H==5 or H==8 then
local j=H==8 and 14 or 0
local a=x({50-O+0.5,50,50-O,66,34,84+ai+j*0.5,42,94+ai+j,50,97+ai+j,58,94+ai+j,66,84+ai+j*0.5,50+O,66,50+O-0.5,50,50+O-5,62,61,s-6,50,s-5,39,s-6,50-O+5,62})
aG(a,{{30,70,37,84+ai,43,93+ai+j},{42,84,46,92+ai+j},{57,84,54,93+ai+j},{70,70,63,84+ai,58,92+ai+j}})local N=aF(50,s+1.5,9.5,12,4.6);aA(N);Z(x({42,s+an*0.4,50,s-1,58,s+p*0.4,50,s+1.6}));S(x({44,s+3.4,50,s+4.8,56,s+3.4},true),0)
elseif H==4 then aG(x({43,s+7,50,s+5.5,57,s+7,56,93+ai,50,99+ai,44,93+ai}),{{47,s+8,48,96+ai},{53,s+8,52,96+ai}})elseif H==6 then for i=0,33 do local u=0.2+i*0.083;local l=O-4-i%3*3;local o,h=50+a0(u)*l,66+a7(u)*(20+ai-i%2*5);if h>s+3 or o<38 or o>62 then S({o,h,o+0.4,h+1.6},0)end end
elseif H==7 or H==9 then for K,l in ipairs({false,true})do local a={50-O-0.5,42,50-O+4,42,50-O+6,64,50-O+8,72,50-O+2,70,50-O-0.5,42};aG(l and d2(a)or a)end end
if H==2 or H==5 or H==8 then aG(x({50,s-6.5,57,s-6,64,s-0.5,56,s-1.5,50,s-2.4,44,s-1.5,36,s-0.5,43,s-6}),{{43,s-2,47,s-5},{57,s-2,53,s-5}})
elseif H==3 or H==9 then aG(x({50,s-6,57,s-5.6,65,s-7,70,s-10,69,s-4,60,s-0.6,50,s-2.2,40,s-0.6,31,s-4,30,s-10,35,s-7,43,s-5.6}))end
if V>=40 then af({x({42.5,U,37.5,s-4,37,s+1},true),x({57.5,U,62.5,s-4,63,s+1},true)},0)end
if V>=52 then af({x({37,33,50,31.5,63,33},true),x({40,29,50,27.5,60,29},true)},0)end
if V>=60 then for K,l in ipairs({-1,1})do local o=50+l*(as+8);af({{o,I-1,o+l*4,I-4},{o,I+1,o+l*4.5,I+1},{o,I+3,o+l*4,I+5.5}},0)end;af({x({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local i=y[12]if i==2 then for l=0,10 do local o=l%2==0 and 34+l*1.1 or 56+l*1.1;bg(o,U-5+l*7%5,0.45)end
elseif i==3 then bg(62,s-3,1.3)elseif i==4 then af({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif i==5 then af({x({50,84+ai,49.4,86+ai,50,88+ai},true),x({35,71,33.6,74,35,77},true),x({65,71,66.4,74,65,77},true)},0)
elseif i==6 then S({47.5,I-9,48.6,I-5},0);S({52.5,I-9,51.4,I-5},0)end
if ae and ae[2]then
if ae[2]=='curls'then
local a={}for l=0,14 do local u=3.35+l*0.253;local j=l%2==0 and 38 or 32;a[#a+1]=50+a0(u)*j;a[#a+1]=42+a7(u)*(j+2)end
for l=7,0,-1 do local u=3.4+l*0.5;a[#a+1]=50+a0(u)*25;a[#a+1]=43+a7(u)*(l%2==0 and 17 or 22)end
local D={};for l=0,6 do local u=3.6+l*0.4;local o,h=50+a0(u)*30,41+a7(u)*29;D[#D+1]={o-3,h+2,o-1,h-2,o+3,h-1,o+2,h+3}end
aG(x(a),D)else
local a=x(ae[2]);aG(a,ae[3]);if ae.two then aG(d2(a))end
end
if ae.bun then aG(aF(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ae.crown then for l=0,8 do local u=3.5+l*0.348;aG(aF(50+a0(u)*31,36+a7(u)*31,5.6,10,4.4))end end
if ae.braid then for l=0,4 do aG(aF(81-l*0.6,62+l*9,6.4-l*0.5,10,5.4),{{78-l,60+l*9,83-l,65+l*9}})end;Z({76,102,84,102,84,105,76,105,76,102})end
end
if at==2 then for K,l in ipairs({-1,1})do S(aF(50+l*as,I,8.6,18),X);S({50+l*(as+8.6),I-1,50+l*O,I-3},X)end;S(x({50-as+8.4,I-1,50,I-3,50+as-8.4,I-1},true),X)elseif at==3 then for K,l in ipairs({-1,1})do local o=50+l*as;S({o-9,I-6,o+9,I-6,o+7.5,I+6,o-7.5,I+6,o-9,I-6},3);Z({o-9.5,I-7,o+9.5,I-7,o+9,I-4.5,o-9,I-4.5,o-9.5,I-7});S({50+l*(as+9),I-5,50+l*O,I-4},2)end;S({47,I-3.5,53,I-3.5},2)
elseif at==4 then local a=x({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aA(a);bq(a,2,{x({24,24,34,10,52,6},true),x({60,23,68,12,76,12},true)},0.9);S(a,X);Z(x({19,31,50,24,81,31,76,37,50,32,24,37}))elseif at==5 then Z({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{x({32,12,36,3,44,1},true)});Z(x({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ag(25,17,50,1);ag(25,20.5,50,1)
elseif at==6 then
local a=x({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aA(a);S(a,X);af({x({26,30,38,16,58,10},true),x({18,60,20,78,34,92},true),x({82,60,80,78,66,92},true),x({46,94,40,104,36,108},true),x({54,94,60,104,66,108},true)},0)
for l=0,10 do local u=3+l*0.33;bg(50+a0(u)*34,46+a7(u)*36,1.6)end
elseif at==7 then af({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif at==8 then Z(aF(50-as,I,8.6,14,7.6));af({{50-as-7,I-4,50-O,I-12},{50-as+6,I-5,50+O-2,25}},2)
elseif at==9 then for K,l in ipairs({-1,1})do local o=50+l*(O+3.5);S({o,58,o,61},0);bg(o,64,2.6);if ar then ag(o-1.2,62.6,1,1)end end
elseif at==10 then local a=x({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aA(a);S(a,X);af({x({36,18,34,4,30,-2},true),x({50,16,50,2},true),x({64,18,66,4,70,-2},true)},0);S(x({23,20,50,16,77,20},true),X)
elseif at==11 then Z(x({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aA(a);S(a,X);bg(50,10,3);ag(48.5,4,3,10);ag(46,7.5,8,2.4);Z(x({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif at==13 then for K,l in ipairs({-1,1})do Z(aF(50+l*as,I,9,14,7.4))end;af({{50-as,I-3,50+as,I-3},{50-as-8,I-2,50-O,I-4},{50+as+8,I-2,50+O,I-4}},1)elseif at==12 then Z(x({58,s+1,70,s+6,72,s+3,82,s+3,81,s+14,73,s+14,71,s+9,58,s+3.5}));ag(74,s+3.4,6,1);af({x({77,s,80,s-6,76,s-12,80,s-18},true)},0)end
end
local cD,ci={},{}function R.draw(o,h,bG,ee,V,a4)V=V or 30
local dK=V<15 and 10 or V>=66 and 66 or V>=60 and 60 or V>=58 and 58 or V>=52 and 52 or V>=50 and 50 or V>=40 and 40 or 30
local bT=bG..':'..tostring(ee)..':'..dK..':'..(a4 or 0)
local an=cD[bT]if not an then
ab,aB,ar=bG,{},bG>=0.7 and not R.coarse
e4(R.parse(ee),dK,a4)an={}for i,a in ipairs(aB)do
local H={a.w or 0}for t=1,#a do H[t+1]=G(a[t]+40,0,255)end
an[i]=string.char(table.unpack(H))end
aB=nil
cD[bT]=an;ci[#ci+1]=bT
if#ci>8 then cD[table.remove(ci,1)]=nil end
end
o,h=A(o),A(h)for K,a in ipairs(an)do
local O=a:byte(1)if O>0 then local u,H,g=a:byte(2,4);b.cut(o+u-40,h+H-40,g-40,O)else
local d,N={a:byte(2,-1)},h+b.oy-40
for t=1,#d,2 do d[t],d[t+1]=d[t]+o-40,d[t+1]+N end
b.g:polyline(d)end
end
end
function R.forget()cD,ci={},{}end
function r.portrait(o,h,a,bG,a4)R.draw(o,h,bG,R.of(a),a.birthY and r.age(a)or a.age,a4)end
local function fr()local a=b.candidate or b.person
if not a then b.screen='start';return end
local y=R.parse(R.of(a))b.header(c('ı'))local eC=280
if b.frameOn then
eC=238
b.box(160,70,160,164);R.draw(175,84,1.3,a.look,a.age2 or r.age(a))else
b.box(144,66,192,206);R.draw(160,88,1.6,a.look,a.age2 or a.age)end
b.btn(8,84,128,60,c('˜'),function()a.look=R.random(a.sex);b.dirty=true end)b.btn(344,84,128,60,a.age2 and c('˜')or c('˜'),function()a.age2=not a.age2 and 70 or nil end)for i,j in ipairs(R.PARTS)do
local o,h=8+(i-1)%2*236,eC+Y((i-1)/2)*72
local function ba(B)y[i]=(y[i]-1+B)%j[2]+1;a.look=table.concat(y,'.');b.dirty=true end
b.text(o,h,c(j[1][1],j[1][2]),228,16,true)b.btn(o,h+20,72,46,'‚Äπ',function()ba(-1)end)b.bold(o+74,h+33,y[i]..' / '..j[2],80,18,true)b.btn(o+156,h+20,72,46,'‚Ä∫',function()ba(1)end)
end
if not b.frameOn then b.btn(8,724,464,64,c('–ì'),function()a.age2=nil;if b.candidate then b.screen='creator'else b.dirty=true;b.screen='hero'end end)end
end
q.reg('face',{screens={face=fr}})
end
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c,aL,aP=b.L,b.esc,b.unesc
local E,av,w,r,bv=b.World,b.Civic,b.Know,b.Hero,b.Store
local aQ={{1,'–ü—Ä–æ–≤–∏–∑–∏—è (1 –¥–Ω.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'–õ–µ–∫–∞—Ä—Å—Ç–≤–æ','Medicine',0.1,0.2,5,1850,7},{3,'–†–∞–±–æ—á–∞—è —Å–ø–µ—Ü–æ–≤–∫–∞','Work clothes',1.2,2.5,11,1850,3},{4,'–î–µ–ª–æ–≤–æ–π –∫–æ—Å—Ç—é–º','Formal suit',1.4,3.0,28,1850,3},{5,'–ù–∞–±–æ—Ä –∏–Ω—Å—Ç—Ä—É–º–µ–Ω—Ç–∞','Tool kit',2.5,3.0,18,1850,4},{6,'–£—á–µ–±–Ω–∏–∫ –º–µ—Ö–∞–Ω–∏–∫–∏','Mechanics manual',0.8,1.0,9,1850,5},
{7,'–ü–∞–ª–∞—Ç–∫–∞ –∏ —Å–ø–∞–ª—å–Ω–∏–∫','Tent & bedroll',2.8,6.0,24,1850,8},{8,'–°–∫–ª–∞–¥–Ω–∞—è –ª–æ–¥–∫–∞','Folding boat',6.5,12.0,55,1925,8},{9,'–ó–∞–ø—á–∞—Å—Ç–∏ –∫ –º–æ—Ç–æ—Ä—É','Engine parts',3.2,4.0,22,1910,9},{10,'–ú–æ–±–∏–ª—å–Ω—ã–π —Ç–µ–ª–µ—Ñ–æ–Ω','Mobile phone',0.2,0.3,65,2000,6},{11,'–ù–∞–ø–ª–µ—á–Ω–∞—è —Å—É–º–∫–∞ +8–ª','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'–ì–æ—Ä–æ–¥—Å–∫–æ–π —Ä–∞–Ω–µ—Ü +18–ª','City pack +18L',0.8,0.0,16,1910,3,2},{13,'–ü–æ—Ö–æ–¥–Ω—ã–π —Ä—é–∫–∑–∞–∫ +40–ª','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'–≠–∫—Å–ø–µ–¥–∏—Ü–∏–æ–Ω–Ω—ã–π +65–ª','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'–¢—Ä–æ—Å—Ç—å','Walking cane',0.7,1.0,6,1850,7},
{16,'–°–ª—É—Ö–æ–≤–æ–π –∞–ø–ø–∞—Ä–∞—Ç','Hearing aid',0.4,0.4,48,1930,7},{17,'–¢—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ','Warm coat',1.8,3.5,22,1850,3},}local eU={[1]={'–£AtELJdKf'},[2]={'˜U€QPŒCfdyU'},
[3]={'˜Ô+^ÓÌw-4iÿWR'},[4]={'¿¡    : +6 '},[5]={'–† ¡   +1  '},[6]={'–ú ¡  +1  '},
[7]={'¯yABœ,AtL ”W'},[8]={'˙÷@QAÀZ€«'},[9]={'–†≈C]jÀAtE'},[10]={'–ó]TAd=U˘L[yM'},
[15]={'–•E≈*w y„'},[16]={'–ì”*wIS]÷d I—Ñ'},[17]={'–ó≈ q‰›RÛQr'},}local e={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}e.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}e.on,e.off={},{}function e.tidy()local ab=e.SLOT
for i,v in pairs(e.on)do if(e.bag[v]or 0)<=0 then e.on[i]=nil end end
for v in pairs(e.off)do if(e.bag[v]or 0)<=0 then e.off[v]=nil end end
local bA
for v,l in pairs(e.bag)do if l>0 and ab[v]and not e.on[ab[v]]and not e.off[v]then bA=bA or{};bA[#bA+1]=v end end
if bA then table.sort(bA);for K,v in ipairs(bA)do if not e.on[ab[v]]then e.on[ab[v]]=v end end end
end
function e.worn(v)local J=e.SLOT[v];return J~=nil and e.on[J]==v and(e.bag[v]or 0)>0 end
function e.canWear(v)e.tidy();local J=e.SLOT[v];return J~=nil and not e.on[J]and(e.bag[v]or 0)==0 end
local function dN(v,l)return l-(e.worn(v)and 1 or 0)end
function e.dress(v)local J,a=e.SLOT[v],b.person
if not J or(e.bag[v]or 0)<=0 then return false end
local aq,f1=e.on[J],e.off[v]return q.tx(function()if aq==v then e.on[J]=nil;for i in pairs(e.bag)do if e.SLOT[i]==J then e.off[i]=1 end end
else e.on[J]=v;e.off[v]=nil;if aq then e.off[aq]=1 end end
if r.curWeight(a)>r.maxWeight(a)or r.curVolume(a)>r.maxVolume(a)then
e.on[J],e.off[v]=aq,f1;if aq then e.off[aq]=nil end
b.err=c('ıCDQjÿKCGAˇ.');return false
end
return true
end)end
function e.catalog()return aQ end
function e.def(v)return aQ[v]end
function e.note(v)local B=eU[v];return B and c(B[1],B[2])or''end
function e.shiftRelief(ak)return ak and(ak.load or 1)>=2 and e.hasItem(3)and 4 or 0 end
function e.bagWeight()local O=0
e.tidy()for v,bp in pairs(e.bag)do
local j=aQ[v]if j and not j[9]and v~=1 and v~=2 and v~=7 then O=O+j[4]*dN(v,bp)end
end
return O
end
function e.bagVolume()local L=0
e.tidy()for v,bp in pairs(e.bag)do
local j=aQ[v]if j and not j[9]and v~=1 and v~=2 and v~=7 then L=L+j[5]*dN(v,bp)end
end
return L
end
function e.hasItem(v)local a=b.person
if v==1 then return(a and a.rations or 0)>0 end
if v==2 then return(a and a.meds or 0)>0 end
if v==7 then return a and a.tent==true end
return(e.bag[v]or 0)>0
end
function e.initTownState(f)local d=E.Cities()[f]local D={cid=f,dirty=false,stock={},locker={},cash=d and(80+d.class*90)or 100}for K,j in ipairs(aQ)do
if b.year>=j[7]then
local bw=(d and d.ghost)and 0 or(d and d.class==1 and j[8]>4 and j[8]~=7)and 0 or(3+(f+j[1])%6)D.stock[j[1]]=bw
end
end
return D
end
function e.packTownState(D)local dq,dr={},{}for i,L in pairs(D.stock or{})do dq[#dq+1]=i..':'..L end
for i,L in pairs(D.locker or{})do if L>0 then dr[#dr+1]=i..':'..L end end
return(D.cash or 100)..'|'..table.concat(dq,',')..'|'..table.concat(dr,',')end
function e.unpackTownState(f,ac)local D=e.initTownState(f)local dS,f4,f5=(ac or''):match('^(%d+)|([^|]*)|(.*)$')if not dS then return D end
D.cash=tonumber(dS)or 100;D.stock={};D.locker={}
for aO in f4:gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then D.stock[tonumber(i)]=tonumber(L)end end
for aO in f5:gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then D.locker[tonumber(i)]=tonumber(L)end end
return D
end
function e.localPrice(d,cg)
local aH=1.0
if d and d.now>0 then
for K,db in ipairs(d.items)do
if(db==9 and cg[8]==3)or(db==10 and cg[1]==2)or(db==26 and cg[1]==5)then
aH=0.8
end
end
end
if b.Events and b.Events.priceMult then aH=aH*b.Events.priceMult(d,cg[1])end
return z(1,A(cg[6]*aH))
end
function e.buy(f,W,dw)local a=b.person;local j=aQ[W]local d=E.Cities()[f]if not a or not j or not d or d.ghost or b.year<j[7]then return false,c('¯')end
local D=bv.swapActiveTown(f)if(D.stock[W]or 0)<=0 then return false,c('–¢@p~‡e')end
local aD=e.localPrice(d,j)if a.cash<aD then return false,c('¯Z@*QKf')end
if j[9]and j[9]<=(a.bagType or 0)then return false,c('ıCMDZZ—çG.')end
if W==7 and a.tent and not dw then return false,c('¿YMiAuiZH.')end
if not dw and not j[9]and not e.canWear(W)then
if r.curWeight(a)+j[4]>r.maxWeight(a)then return false,c('¿Î«OA (Œ+tÿM/Y)')end
if r.curVolume(a)+j[5]>r.maxVolume(a)then return false,c('¯Z@*QjÿAC')end
end
return q.tx(function()a.cash=a.cash-aD
D.stock[W]=D.stock[W]-1
D.cash=D.cash+aD
D.dirty=true
if dw then
D.locker[W]=(D.locker[W]or 0)+1
elseif j[9]then
a.bagType=z(a.bagType or 0,j[9])elseif W==1 then a.rations=(a.rations or 0)+1
elseif W==2 then a.meds=(a.meds or 0)+1
elseif W==7 then a.tent=true
else e.bag[W]=(e.bag[W]or 0)+1 end
w.record(f,'item_'..W,'$'..aD,c(''),true)return true
end)end
function e.sell(f,W)local a=b.person;local j=aQ[W];local d=E.Cities()[f]
if not a or not j or not d or d.ghost or not e.hasItem(W)then return false end
local D=bv.swapActiveTown(f)local dp=z(1,Y(e.localPrice(d,j)*0.55))if(D.cash or 0)<dp then return false,c('ıÚZY»DQKf')end
return q.tx(function()
if W==1 then a.rations=a.rations-1
elseif W==2 then a.meds=a.meds-1
elseif W==7 then a.tent=false
else
e.bag[W]=e.bag[W]-1
if e.bag[W]<=0 then e.bag[W]=nil end
end
a.cash=a.cash+dp
D.cash=D.cash-dp
D.stock[W]=(D.stock[W]or 0)+1
D.dirty=true
return true
end)end
function e.weeklyRoomRent(d)local eh=av.monthlyRoomRent(d)if not eh then return nil end
return z(4,A(eh*7/30))end
function e.startLease(f,bD)local a=b.person;local d=E.Cities()[f]if not a or not d or d.ghost then return false end
local bm=a.rentDebt or 0
if bm>0 and a.cash>=bm then q.tx(function()a.cash=a.cash-bm;a.rentDebt=0;b.lastMsg=c('˜*÷tp =¡iYfw')..b.dollars(bm);b.err=b.lastMsg;return true end)end
if(a.rentDebt or 0)>0 then return false,c('˜+ÂYOuotp =¡w')..b.dollars(a.rentDebt)end
local cA=e.weeklyRoomRent(d)if not cA then return false end
local cU=bD=='dorm'and z(3,A(cA*0.65))or bD=='apt'and A(cA*1.65)or cA
local bP=bD=='dorm'and 0 or cU
if a.cash<bP then return false,c('¯fpWp 1Dh.w')..b.dollars(bP)end
return q.tx(function()if e.lease then e.terminateLease()end
a.cash=a.cash-bP
e.lease={cid=f,kind=bD or'room',weekly=cU,monthly=cU*4,startDay=b.elapsed or 0,unpaidExact=0.0,deposit=bP,nightsLived=0}a.housing='rent';a.homeCid=f
w.record(f,'rent','$'..cU..c('/'),c('⁄S] f'),true)return true
end)end
function e.accrueRentNight()local M=e.lease
if not M then return 0 end
local bb=M.weekly or z(4,A((M.monthly or 28)/4))M.weekly=bb
M.unpaidExact=(M.unpaidExact or 0.0)+(bb/7.0)
M.nightsLived=(M.nightsLived or 0)+1
if M.nightsLived%7==0 then
return e.settleAccruedRent()end
return 0
end
function e.settleAccruedRent()local M=e.lease;local a=b.person
if not M or not a then return 0 end
local cb=A(M.unpaidExact-1e-9)if cb<=0 then return 0 end
M.unpaidExact=z(0.0,M.unpaidExact-cb)local em=_(a.cash,cb)a.cash=a.cash-em
local bZ=cb-em
if bZ>0 then
local d3=_(M.deposit or 0,bZ)M.deposit=(M.deposit or 0)-d3
bZ=bZ-d3
if bZ>0 then a.rentDebt=(a.rentDebt or 0)+bZ end
end
return cb
end
function e.terminateLease()local M=e.lease;local a=b.person
if not M or not a then return 0 end
local d0=math.ceil((M.unpaidExact or 0)-1e-6)local a5=(M.deposit or 0)-d0
if a5>=0 then
a.cash=a.cash+a5
else
local bm=-a5
local bW=_(a.cash,bm)
a.cash=a.cash-bW
if bm>bW then a.rentDebt=(a.rentDebt or 0)+(bm-bW)end
end
e.lease=nil
e.syncHousing()b.dirty=true
return d0
end
function e.onHexEnter(fY)local fX=E.S(fY)if e.lease and fX~=e.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local e1=e.terminateLease()if bv then
bv.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' ¬∑ '..c('ÏL‘E[wf[p÷*VI¡ $')..e1)end
end
e.syncHousing()end
function e.syncHousing()
local a=b.person
if not a then return end
local f=E.S(b.hero)local aI=f and e.ownedHome[f]if b.Trip and b.Trip.hotel(f)then a.housing,a.homeCid='hotel',0
elseif e.lease and e.lease.cid==f then a.housing,a.homeCid='rent',f
elseif aI and not aI.tenant then a.housing,a.homeCid='own',f
elseif f and f==a.home and not a.noKin then a.housing,a.homeCid='relatives',f
else a.housing,a.homeCid='none',0 end
end
function e.homePrice(d)local bb=e.weeklyRoomRent(d)if not bb then return nil end
local aw=av.econState(d)return A(bb*144*(aw.id=='boom'and 1.2 or aw.id=='decline'and 0.7 or 1))
end
function e.buyHome(f)local a=b.person;local d=E.Cities()[f]if not a or not d or d.ghost or e.ownedHome[f]then return false end
local aD=e.homePrice(d)if not aD then return false,c('–ó“rt€∆›[ˆ.')end
if a.cash<aD then return false,c('˛  ')..b.dollars(aD)end
return q.tx(function()if e.lease and e.lease.cid==f then e.terminateLease()end
a.cash=a.cash-aD
local cl=av.monthlyRoomRent(d)or 40
e.ownedHome[f]={cond=8,upkeep=z(4,A(cl*0.18)),tenant=false,rentRate=cl}e.syncHousing()
b.log(c('˛'),c('˝    . '..E.title(d)..'  '..b.dollars(aD)..'.'))return true
end)end
function e.homeValue(f,k)k=k or e.ownedHome[f]local d=E.Cities()[f]
return k and Y((e.homePrice(d)or 200)*(k.f or 1)*(0.3+0.05*k.cond))or 0
end
function e.repairCost(f,k)k=k or e.ownedHome[f];return z(4,Y((e.homePrice(E.Cities()[f])or 300)*0.025*(k and k.f or 1)))end
e.flats={}function e.props(f)
local C={}if e.ownedHome[f]then C[1]=e.ownedHome[f]end
for K,k in ipairs(e.flats)do if k.cid==f then C[#C+1]=k end end
return C
end
function e.allProps()local C={}for f,k in pairs(e.ownedHome)do C[#C+1]={f,k}end
for K,k in ipairs(e.flats)do C[#C+1]={k.cid,k}end
return C
end
function e.addProp(f,k)if e.ownedHome[f]then k.cid=f;e.flats[#e.flats+1]=k else k.cid=nil;e.ownedHome[f]=k end
e.syncHousing()return k
end
function e.removeProp(f,k)if e.ownedHome[f]==k then
e.ownedHome[f]=nil
for i,y in ipairs(e.flats)do if y.cid==f then table.remove(e.flats,i);y.cid=nil;e.ownedHome[f]=y;break end end
else for i,y in ipairs(e.flats)do if y==k then table.remove(e.flats,i);break end end end
e.syncHousing()end
function e.moveInto(f,k)
local aq=e.ownedHome[f]if aq~=k then
for i,y in ipairs(e.flats)do if y==k then table.remove(e.flats,i);break end end
k.cid=nil;e.ownedHome[f]=k
if aq then aq.cid=f;e.flats[#e.flats+1]=aq end
end
k.tenant,k.mode=false,nil
if e.lease and e.lease.cid==f then e.terminateLease()end
e.syncHousing()end
function e.rentIncome(k,d,cL)cL=cL or k.mode
if cL=='rooms'or cL=='beds'then return b.Home.roomIncome(k,d)end
local b2=k.up or{}local i=(k.f or 1)*(0.5+0.06*k.cond)*(1+(b2.furn and 0.2 or 0)+(b2.pipes and 0.12 or 0)+(b2.power and 0.08 or 0)+(b2.stove and 0.05 or 0))
return z(1,Y((e.weeklyRoomRent(d)or 6)*i+0.5))end
function e.week(a,n)for K,P in ipairs(e.allProps())do
local f,k=P[1],P[2]local d=E.Cities()[f]a.cash=z(0,a.cash-z(1,A(k.upkeep/4)))if k.tenant and d and not d.ghost and k.cond>=3 then
local ea=e.rentIncome(k,d)a.cash=a.cash+ea
if n then n.earned=n.earned+ea end
end
k.wear=(k.wear or 0)+(not k.tenant and 1 or(k.mode=='beds'or k.mode=='rooms')and(b.Home.count(k,'dorm')>0 and 4 or 3)or 2)if k.wear>=14 then
k.wear=0;k.cond=z(1,k.cond-1)
if k.cond==4 then b.log(c('˛'),c('–ñ=¡›o q≈*w')..(b.Market and b.Market.homeName(k)or c(''))..', '..E.title(d)..'.')end
if k.cond==2 and k.tenant then b.log(c('˛'),c('–ñ=˘C—äJwŸ *d=Õ∆=.'))end
end
end
local M=e.lease
if M and(a.rentDebt or 0)>0 then
if a.cash>0 then
local bW=_(a.cash,a.rentDebt);a.cash=a.cash-bW;a.rentDebt=a.rentDebt-bW
end
if a.rentDebt>=2*(M.weekly or 8)then
e.terminateLease()b.log(c('–ñ¡'),c('ıu…JJpt.'))
if n then n.stopReason=c('ıu…JJ:tp =¡d=ÕKDh=.')end
elseif n and a.rentDebt>0 then
n.stopReason=c('–• qQtp =¡w')..b.dollars(a.rentDebt)
end
end
end
local function go(D,v)local a,j=b.person,aQ[v]if(v==7 and a.tent)then b.err=c('¿YMiAuiZH.');return end
if not e.canWear(v)and(r.curWeight(a)+j[4]>r.maxWeight(a)or r.curVolume(a)+j[5]>r.maxVolume(a))then
b.err=c('¯OÔˇQeAdÌ.');return
end
q.tx(function()D.locker[v]=(D.locker[v]or 1)-1;D.dirty=true
if D.locker[v]<=0 then D.locker[v]=nil end
if v==1 then a.rations=(a.rations or 0)+1
elseif v==2 then a.meds=(a.meds or 0)+1
elseif v==7 then a.tent=true
else e.bag[v]=(e.bag[v]or 0)+1 end
end)end
local function fn()local f=E.S(b.hero);local d=E.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
local D=bv.swapActiveTown(f)b.header(c('–ú'),c('–ë ')..r.curWeight(a)..'/'..r.maxWeight(a)..c(' , ')..r.curVolume(a)..'/'..r.maxVolume(a)..c('  z Ú Y» $')..(D.cash or 0))
local bw={}for K,j in ipairs(aQ)do
if b.year>=j[7]and((D.stock[j[1]]or 0)>0 or e.hasItem(j[1]))then bw[#bw+1]=j end
end
if#bw==0 then b.wrap(c('s»BRwG@Cˆ[∆t].'),120,444,26)end
local u,H=b.pager(630,#bw,6)for i=u,H do
local j=bw[i]local h=72+(i-u)*92
local bn=e.localPrice(d,j)local bp=D.stock[j[1]]or 0
local d4=e.hasItem(j[1])b.card(8,h,464,86)b.bold(16,h+5,c(j[2],j[3]),300,19)b.text(318,h+7,j[4]..c('  ¬∑ ')..j[5]..c(' '),146,16,true)
b.text(16,h+27,e.note(j[1]),440,16)b.text(16,h+56,bp..c(' .')..(d4 and c(' ¬∑ ')or''),124,16)if d4 and not j[9]then
b.btn(144,h+44,114,40,c('¿ $')..z(1,Y(bn*0.55)),function()local bE,aN=e.sell(f,j[1]);b.err=not bE and(aN or c('¯ .'))or nil
end)end
if bp>0 then
b.btn(260,h+44,98,40,c('¯ '),function()local bE,aN=e.buy(f,j[1],true);b.err=bE and c('˝yTLﬁIyT^ I‹UZ(˚–ñ=¡¸).')or aN
end)b.btn(360,h+44,110,40,c('˝ $')..bn,function()
local bE,aN=e.buy(f,j[1],false);b.err=not bE and aN or nil
end)end
end
b.bottom(b.go('place'))end
local function fl()local f=E.S(b.hero);local d=E.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
e.syncHousing()
local bc=e.weeklyRoomRent(d)or 8
local D=bv.swapActiveTown(f)local K,cm,b1=b.Week.shelterInfo(a)b.header(c('–ñ¡'),c('˜: ')..cm..'  ¬∑  +'..b1..c('pÓ'))local ck=e.props(f)
b.tabs({c('–ì '),c('–ú¡ ¡')..(#ck>0 and' ¬∑ '..#ck or''),c('–•')})local M=e.lease
local aI=e.ownedHome[f]local h=208
if b.filter==1 then
if(a.rentDebt or 0)>0 then
b.btn(8,h,464,54,c('suŸtp =¡w$')..a.rentDebt,function()
if a.cash<=0 then b.err=c('˛ .');return end
q.tx(function()local o=_(a.cash,a.rentDebt);a.cash=a.cash-o;a.rentDebt=a.rentDebt-o end)end)h=h+62
end
if M and M.cid==f then
local bb=M.weekly or bc
b.card(8,h,464,62)b.bold(16,h+6,(M.kind=='dorm'and c('˝MAPˇo')or M.kind=='apt'and c('˜—ä¡+Ê@œI')or c('˝'))..' ¬∑ $'..bb..c('/'),444,19)
b.text(16,h+34,c('ﬂ~yTÊPYZ$')..math.ceil(M.unpaidExact-1e-6)..c(' z pW $')..(M.deposit or 0),444,17)h=h+70
b.btn(8,h,464,54,c('˜—äH (I¡OK)'),function()b.confirm(c('˜—ä?'),c('˛S]pEQeVXWp¡eAC¡tÌ.')..((aI or f==a.home and not a.noKin)and''or c(' ¯„@H “rdQ∆“.')),function()q.tx(e.terminateLease)end,c('˜—ä'))
end)h=h+66
if aI then b.wrap(c('˜]¡ =¡A·GAqjTC[@H:AYM ˚–ú¡ =¡¸.'),h,444,23)end
else
if aI and not aI.tenant then
b.card(8,h,464,62,function()b.estate=aI;b.screen='estate'end)
b.bold(16,h+6,c('–ñ  : ')..b.Market.homeName(aI),420,19)b.text(16,h+34,c(' ')..aI.cond..c('/10z^oVGiIH'),420,17)b.bold(446,h+18,'‚Ä∫',22,26)h=h+70
elseif a.housing=='relatives'then h=b.wrap(c('–ñ¡Z EÀVYTF–úTCHiSLﬁ“=T.'),h,444,23)+8
elseif aI then h=b.wrap(c('˜]¡ =¡C[TF˜UoZSOEˇLJANU rÊCZÎ ˚–ú¡ =¡¸.'),h,444,23)+8 end
local dn={{'dorm',c('˝MAPˇo'),z(3,A(bc*0.65)),0,'+60'},
{'room',c('˝'),bc,bc,'+75'},{'apt',c('˝'),A(bc*1.65),A(bc*1.65),c('+75, ')},}for K,N in ipairs(dn)do
b.card(8,h,464,62)b.bold(16,h+6,N[2]..' ¬∑ $'..N[3]..c('/'),320,19)
b.text(16,h+34,c(' ')..N[5]..(N[4]>0 and c('zpW $')..N[4]or c('zdpWÌ')),320,16)b.btn(350,h+6,116,50,c('˜'),function()local bE,T=e.startLease(f,N[1]);b.err=not bE and T or nil
end)h=h+68
end
end
if e.homePrice(d)and q.screens.homes then b.btn(8,700,464,60,c('˝Ÿw@œ÷Lt€'),b.go('homes'))end
elseif b.filter==2 then
if#ck==0 then b.wrap(c('ı·G‘EZAuD„SDQF˝oZ=¡:AD¡jT ŸLJC[@H SCV GLOÍM.'),212,444,26)end
local u,H=b.pager(640,#ck,5)for i=u,H do
local k=ck[i]local cr=208+(i-u)*84
b.card(8,cr,464,78,function()b.estate=k;b.screen='estate'end)b.bold(18,cr+8,b.Market.homeName(k),300,20)b.bold(322,cr+8,c('. ')..k.cond..'/10',120,18,true)
b.text(18,cr+42,k.tenant and k.cond>=3 and(((k.mode=='beds'or k.mode=='rooms')and c('   ¬∑ +$')or c('  ¬∑ +$'))..e.rentIncome(k,d)..c('/'))or k==aI and a.housing=='own'and(c('“r… ¡ ')..(b.Home.roomIncome(k,d)>0 and c(' ¬∑ ˘ +$')..b.Home.roomIncome(k,d)or''))or b.Home.roomIncome(k,d)>0 and c('  ¬∑ +$')..b.Home.roomIncome(k,d)or c('RQVG=~◊”'),420,18)
b.bold(446,cr+26,'‚Ä∫',22,26)end
if e.homePrice(d)and q.screens.homes then b.btn(8,700,464,60,c('˝ ˇ¡'),b.go('homes'))end
else
b.bold(16,h,c('ﬂ I‹UA·G‘E“'),448,18)h=h+30
local bS={}for v,bp in pairs(D.locker or{})do if bp>0 then bS[#bS+1]=v end end
table.sort(bS)if#bS==0 then b.wrap(c('¿GF˙IŸAˇCˆ[jTAjÌ‹.'),h,448,24)end
local u,H=b.pager(716,#bS,8)for i=u,H do
local v=bS[i];local j=aQ[v]b.btn(8,h+(i-u)*58,464,52,c('√IHw')..c(j[2],j[3])..' x'..D.locker[v],function()go(D,v)end)
end
end
b.bottom(b.go('place'))end
function e.pack()local H={}for i,L in pairs(e.bag)do if L>0 then H[#H+1]=i..':'..L end end
local M=e.lease
local fR=M and table.concat({M.cid,M.kind,M.weekly or 8,M.startDay,string.format('%.4f',M.unpaidExact or 0),M.deposit or 0},':')or''
local dm={}for f,k in pairs(e.ownedHome)do
dm[#dm+1]=table.concat({f,k.cond,k.upkeep,k.tenant and 1 or 0,k.rentRate},':')end
return table.concat(H,',')..'|'..fR..'|'..table.concat(dm,',')end
function e.unpack(ac)e.bag,e.lease,e.ownedHome,e.flats={},nil,{},{}
e.on,e.off={},{}if not ac or ac==''then return end
local e3,dj,f3=ac:match('^([^|]*)|([^|]*)|(.*)$')for aO in(e3 or''):gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then e.bag[tonumber(i)]=tonumber(L)end end
if dj and dj~=''then
local f,fJ,bb,ds,gu,bP=dj:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if f then
local eK=tonumber(bb)e.lease={cid=tonumber(f),kind=fJ,weekly=eK,monthly=eK*4,startDay=tonumber(ds),unpaidExact=tonumber(gu),deposit=tonumber(bP)}
end
end
for aO in(f3 or''):gmatch('[^,]+')do
local f,fa,gv,gp,gd=aO:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if f then e.ownedHome[tonumber(f)]={cond=tonumber(fa),upkeep=tonumber(gv),tenant=gp=='1',rentRate=tonumber(gd)}end
end
end
b.Items=e
q.reg('items_housing',{bagWeight=e.bagWeight,bagVolume=e.bagVolume,weeklyRoomRent=e.weeklyRoomRent,initTownState=e.initTownState,packTownState=e.packTownState,unpackTownState=e.unpackTownState,accrueRentNight=e.accrueRentNight,
settleAccruedRent=e.settleAccruedRent,terminateLease=e.terminateLease,onHexEnter=e.onHexEnter,pack=e.pack,unpack=e.unpack,week_end=e.week,extra=function()local eH={}for f,k in pairs(e.ownedHome)do eH[f]=k.wear or 0 end
return{on=e.on,off=next(e.off)and(function()local N={};for v in pairs(e.off)do N[#N+1]=v end;return N end)()or nil,fl=e.flats,wear=eH,nights=e.lease and e.lease.nightsLived or nil}end,setExtra=function(o)e.flats=o.fl or{}e.on,e.off=o.on or{},{};for K,v in ipairs(o.off or{})do e.off[v]=1 end
for f,O in pairs(o.wear or{})do if e.ownedHome[f]then e.ownedHome[f].wear=O end end
if e.lease then e.lease.nightsLived=o.nights or 0 end
end,deal_cards=function(bz)if e.lease then
local d=E.Cities()[e.lease.cid]bz[#bz+1]={
c('–ê (')..(d and E.title(d)or'?')..'): $'..(e.lease.weekly or 8)..c('/hz^‡yT $')..A(e.lease.unpaidExact),b.go('housing')}end
end,screens={shop=fn,housing=fl},})
end
do
local b=q.V
local Y,_,z,A,G=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local c=b.L
local E,r,bv=b.World,b.Hero,b.Store
local m={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function m.shelterInfo(a)local f=E.S(b.hero)local e=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c('˝'),q.cfg.sleepDorm
end
if e and e.syncHousing then e.syncHousing()end
if a.housing=='hotel'then return'home',c('–ì˘'),q.cfg.sleepHome end
if f and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and e and e.lease and e.lease.kind=='dorm'then
return'dorm',c('˙ˇ'),q.cfg.sleepDorm
end
local bU=a.housing=='own'and c('˜ ')
or a.housing=='relatives'and c('–£ ')or c('˜—ä¡+Í+*')return'home',bU,q.cfg.sleepHome
elseif a.tent then
return'tent',c('¿'),q.cfg.sleepTent
end
return'open',c('J˘V÷DQ'),q.cfg.sleepOpen
end
function m.shiftEnergyCost()local ak=b.Jobs and b.Jobs.current
if not ak then return 0 end
local fq=(ak.load==1 and 3 or ak.load==2 and 5 or 7)+(m.tempo=='hard'and 2 or 0)return fq*8+(r.trait(b.person,'lame')and ak.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(ak)or 0)
end
local function bB(a)local ak=b.Jobs and b.Jobs.current
local f=ak and ak.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=f,startCraft=f and r.craftLevel(a,f)or 0,}end
function m.dayLimit()local bL=b.Jobs and b.Jobs.current
local cB=bL and b.weekday()<=5 and bL.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bL.leaveUntil or 0)
return cB and 15*60 or 23*60,cB
end
function m.minutesLeft()return m.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function m.spend(eg)if m.minutesLeft()<eg then
local K,cB=m.dayLimit()b.err=cB and c('˜S ˇ¡CÔ+:C]ÃTAqÍ‡WrFﬂoZ˚˛f¸AN.')
or c('˛fp~‡e ‚ÄîOICHFﬂoZ˚˛f¸AN.')return false
end
local T=(b.hour or 8)*60+(b.minute or 0)+eg
b.hour,b.minute=Y(T/60),T%60
b.dirty=true
return true
end
local eP={[2]=31,[4]=42,[7]=56}
function m.dailyBurn(n)local di=n and n.loadToday or 1
return(di==3 and 34 or di==2 and 31 or 28)+(di>0 and m.tempo=='hard'and n and n.loadToday and 2 or 0)end
local function fi(a,n)local e5=m.dailyBurn(n)n.loadToday=nil
local ax=0
local bu=b.Jobs and b.Jobs.current
local ep=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if ep then ax=29
elseif E.S(b.hero)and a.cash>=2 then
local bY=m.foodPlan
local eB=(8-b.weekday())%7+1
if bY>2 and a.cash<bY*eB then bY=a.cash>=4*eB and 4 or 2 end
local fg=b.Events and b.Events.foodExtra()or 0
local bf=_(a.cash,bY+fg)a.cash=a.cash-bf
n.foodSpent=n.foodSpent+bf
ax=eP[bY]or 31
if bY>=7 then a.mood=G((a.mood or 60)+4,0,100);a.stress=z(0,(a.stress or 0)-2)end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;ax=40
elseif bu and E.S(b.hero)and(bu.owed or 0)+2<=bu.weeklyPay*(bu.shiftsDone or 0)/5 then
bu.owed=(bu.owed or 0)+2;ax=31
n.note=c('˙[JAt:…LO».')
elseif E.S(b.hero)and a.satiety<45 then
ax=26;a.mood=G((a.mood or 60)-4,0,100);a.stress=_(100,(a.stress or 0)+2)n.note=(E.city(b.hero)or{}).class==1 and c('ﬂ~ÈJÒh:BE,ÒQL ˇ¡PÒQ.')or c('–ïJAdYS]& =TCGW]:C »VXGCjJ].')
end
if not bu and not ep and E.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
n.stopReason=c('˛f^L”“V◊ÃDQF√U w˚–úG¸V˚–†Ã*¸F¿Eÿ^¡e[V^BWˇ HC+.')
end
a.satiety=G(a.satiety-e5+ax,0,100)if ax==0 and a.satiety<30 then
n.stopCode='hunger'n.stopReason=c('–ïH∆„S:DQDKf,DËu.')end
end
function m.passNight(n,cn)local a=b.person
if not a or not a.alive then return'dead'end
n=n or m.acc or bB(a)local e,ah=b.Items,b.Jobs
q.emit('day_step',a,n)if a.cash<4 and b.Biz then for K,y in ipairs(b.Biz.firms)do if y.cash>=15 then y.cash=y.cash-10;a.cash=a.cash+10;break end end end
fi(a,n)if e and e.lease then
local fZ=(e.lease.weekly or 8)/7.0
e.accrueRentNight()n.rentAccrued=n.rentAccrued+fZ
end
local c1=cn or(m.shelterInfo(a))local dx=c1=='open'and E.city(b.hero)if dx and not dx.ghost and a.cash>=2 then
local d_=dx.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-d_;n.rentAccrued=n.rentAccrued+d_;c1='dorm'n.note=n.note or c('¯„@JAÓyF˜UoZ=¡w˚–úG¸V˚–ñ=¡¸.')end
local aq=a.health
r.sleepNight(a,c1)if a.alive and a.health<35 and aq>a.health and not n.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
n.stopCode='ill';n.stopReason=c('–ó⁄E^L”“w')..A(a.health)..c('F¯ÀAIV[LÊ÷.')
end
local fW,bU,U=b.future(1)local f2=b.year
b.day=fW;b.date(bU);b.year=U;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
n.daysLived=n.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then r.birthday(a)end
if b.year>f2 then q.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if ah and ah.current then n.earned=n.earned+ah.closePayWeek(n)end
q.emit('week_end',a,n)end
if not a.alive then m.die(n);return'dead'end
if n.stopReason then return'paused'end
return'ok'end
m.finishDayEvening=m.passNight
function m.die(n)n=n or{}n.stopReason=c('–ñ EPÃ@Yr.')m.remainingDays,m.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if q.screens.bio_end then b.screen='bio_end'end
end
function m.travel(aT,cn,n)local a=b.person
n=n or bB(a)aT=z(1,A(aT))local ei=cn=='ride'and 24 or 22
while(b.hour or 8)+aT>=ei do
aT=aT-(ei-(b.hour or 8))if m.passNight(n,cn)=='dead'then return false,n end
if cn=='ride'then aT=aT-8 end
if aT<=0 then aT=0;break end
end
b.hour=_(22,(b.hour or 8)+z(0,aT))return a.alive,n
end
function m.restDay()local a=b.person
local n=bB(a)a.stress=z(0,(a.stress or 0)-12)a.mood=G((a.mood or 50)+6,0,100)
local bL=b.Jobs and b.Jobs.current
if bL and b.weekday()<=5 then bL.lastShiftDay=b.elapsed end
return m.passNight(n)end
function m.stepOneDay(n)local a=b.person
if not a or not a.alive then return'dead'end
n=n or bB(a)q.emit('morning',a,n)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return m.passNight(n,'dorm')end
if(a.illness or 0)>=2 then
n.stopCode='ill'n.sickDays=(n.sickDays or 0)+1
local D=m.passNight(n)if D~='dead'and(a.illness or 0)>=2 then
n.stopReason=c('Ï ‰Wd=ÀL yoF¯fAILJ yMR].')
return'paused'end
return D
end
local eG=b.weekday()local ah=b.Jobs
if ah and ah.current and eG<=5 and ah.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local d=E.Cities()[ah.current.cid]if d and#d.cells>2 and a.cash>=1 and E.S(b.hero)==ah.current.cid then
a.cash=a.cash-1;n.transitSpent=n.transitSpent+1
end
n.loadToday=ah.current.load
local eL,dt=ah.workShift(m.tempo)n.daysWorked=n.daysWorked+(eL or 0)if(eL or 0)==0 then n.loadToday=nil end
if dt=='event'and ah.pendingEvent then
return'event'elseif type(dt)=='string'then
n.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'n.stopReason=dt
a.stress=z(0,(a.stress or 0)-8)return m.passNight(n)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif eG>=6 then
a.stress=z(0,(a.stress or 0)-12)a.mood=G((a.mood or 50)+6,0,100)end
return m.passNight(n)end
local function bN(n,gk)m.lastReport=n;m.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=q.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif gk then b.screen='week_report'else
local function j(az,aq)local o=A(az-(aq or az));return(o>=0 and'+'or'')..o end
b.err=n.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(' ')..j(a.cash,n.startCash)
..c('zdEH ')..j(a.energy,n.startEnergy)..c('zCGH ')..j(a.satiety,n.startSatiety)..(n.daysWorked>0 and c('zCÔ+ﬁIÃ*+')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=E.S(b.hero)and'place'or'map'end
end
end
m.afterTurn,m.newLedger=bN,bB
function m.resolveShiftChoice(dO)q.tx(function()if dO then dO()end
local n=m.acc or bB(b.person)m.acc=n
local bF=m.passNight(n)if bF=='paused'or bF=='dead'then bN(n,true);return end
if m.remainingDays>0 then m.advanceTurn()else bN(n,n.daysLived>1)end
end)end
function m.advanceTurn(fy)local a=b.person
if not a then return end
if not a.alive then m.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
q.tx(function()local cJ=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bI=fy or(m.remainingDays>0 and m.remainingDays)or(cJ and 7 or 1)local n=m.acc or bB(a)m.acc=n
b.weekTempo=m.tempo
b.cancel=nil
for j=1,bI do
b.busySub=c(' ')..j..c('  ')..bI
b.pause(6)local bF=m.stepOneDay(n)if bF=='event'then
if bI>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bF=m.passNight(n)else
m.remainingDays=bI-j
b.screen='shift_event'return
end
end
local f7=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bF=='paused'or bF=='dead'or f7 then
m.remainingDays=a.alive and z(0,bI-j)or 0
bN(n,true)return
end
if b.cancel then
b.cancel=nil
m.remainingDays=0
if j<bI then n.note=c('˙ÿTyTAÈ.')end
bN(n,true)return
end
end
m.remainingDays=0
bN(n,bI>1 or n.daysLived>1)end)end
function m.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function fm()local cH=b.Jobs and b.Jobs.pendingEvent
if not cH then b.screen='place';return end
b.header(cH.title)local h=b.wrap(cH.desc,82,442,26)for t,el in ipairs(cH.opts)do
b.btn(8,z(250,h+20)+(t-1)*76,464,68,el[1],function()m.resolveShiftChoice(el[2])
end)end
end
function m.diagnose(a,p)local gj,cm,b1=m.shelterInfo(a)local co=m.shiftEnergyCost()local f=E.S(b.hero)if(a.illness or 0)>=1 or(p and p.stopCode=='ill')then
local d7=(a.meds or 0)>0
return{title=c('¯–£–ñ¯˙ –õ–ï–ß–ï¯–ò–ï: ')..r.illName(a.illness),
body=c('–ëyﬁU€Q ⁄ELCF˜€P+›”oBW”:DfAILJ yMR].'),btn=d7 and c('¿&H yMR]')
or c('˝ '),act=function()if d7 then
q.tx(function()a.meds=a.meds-1;a.illness=z(0,(a.illness or 1)-1);r.heal(a,8)end)else
b.screen='clinic'end
end}end
if gj=='open'and(co>b1 or a.energy<50 or(p and p.stopCode=='exhausted'))then
return{title=c('¿–†–ò–ß–ò¯–ê –ò˜–¢˙–©–ï¯–ò–Ø: ¯–ï–¢ –ñ–ò–õ–¨–Ø!'),body=c('ı   ˘:   ˇ  24 ,    '..z(32,co)..'. ¯ .'),
btn=f and c('¯ ¡')or c('˙÷HÚ'),act=b.go(f and'housing'or'map'),}end
if(p and p.stopCode=='exhausted')or a.energy<40 or(co>0 and co>b1)then
local de=(m.tempo=='hard')return{title=de and c('–ò˜–¢˙–©–ï¯–ò–ï: ˜–õ–ò–®˝˙–ú –¢–Ø–ñ–Å–õ–´–ô –¢–ï–ú¿!')
or c('–§–ò–ó–ò–ß–ï˜˝–ê–Ø –£˜–¢–ê–õ˙˜–¢–¨ (–ú–ê–õ˙ –ë˙˛–†˙˜–¢–ò)'),body=de
and c('˜   '..co..' ,   ˇ '..b1..'. –¢   .')
or c('–ë  : '..a.energy..'  100. ¿  ,     .'),btn=de and c('˜Ÿ  L…He')
or c('˛ '),act=function()q.tx(function()m.tempo='normal';b.weekTempo='normal'm.restDay()end)end}end
if a.satiety<38 then
return{title=c('¯–ï˛˙–ï˛–ê¯–ò–ï –†–ï–ñ–ï–¢ ˜–ò–õ–´ –ò –ó˛˙–†˙ı–¨–ï!'),body=c('˜ '..a.satiety..'  100. –ì     .'),btn=(f and a.cash>=2)and c('s[HACGW]z $2V45j')or c('–òÔUHBY h'),
act=function()if f and a.cash>=2 then
if m.spend(45)then q.tx(function()a.cash=a.cash-2;a.satiety=G(a.satiety+42,0,100);a.mood=G((a.mood or 60)+5,0,100)end)end
else
m.foodPlan=z(4,m.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c('ı–´˜˙˝˙–ï ¯–ê¿–†–Ø–ñ–ï¯–ò–ï / ı–´–ì˙–†–ê¯–ò–ï ('..(a.stress or 0)..'/100)'),body=c('¯N^Bhy:OZ70^»◊RA]Zhf‹Fs≈BVLJ…”À.'),
btn=c('˝i~ŸDN'),act=b.go('nerves'),}end
return{title=c('˜–ê–ú˙–ß–£ı˜–¢ı–ò–ï ı ¯˙–†–ú–ï ‚Äî –ú˙–ñ¯˙ ˛–ï–ô˜–¢ı˙ı–ê–¢–¨'),body=c('¯ ('..cm..', +'..b1..' )   ˆ . ¿: –ë =    ¬∑ ˜ =  ¬∑ ˜ = / ¬∑ –ë = .'),btn=nil,act=nil,}end
function m.balance(a)local K,ao,ax=m.shelterInfo(a)local bf=m.shiftEnergyCost()
if a.satiety<25 then ax=Y(ax*0.65)end
return ax-bf,ao,ax,bf
end
local function fo()local a=b.person
b.header(c('¿YDhJ'))local ak=b.Jobs and b.Jobs.current
local eI=(ak and ak.weeklyPay or 0)+(b.Politics and b.Politics.mayorSalary and b.Politics.mayorSalary()or 0)
local bc=(b.Items and b.Items.lease and b.Items.lease.weekly)or 0
local bQ=b.Events and b.Events.foodExtra()or 0
local eJ=(m.foodPlan+bQ)*7
local b9=0
for K,an in ipairs(b.EduLaw and b.EduLaw.loans or{})do if an.principal>0 then b9=b9+an.weeklyPay end end
local a5=eI-bc-eJ-b9
b.bold(16,76,c('√Dhˆw')..(a5>=0 and'+'or'')..b.dollars(a5),448,24)b.text(16,110,c('ÛW@Z')..b.dollars(eI)..c(' ¬∑ ¡ ')..b.dollars(bc)..c(' ¬∑  ')..b.dollars(eJ)..(b9>0 and(c('zÊho ')..b.dollars(b9))or''),448,17)
local function es(h,gs,dn,am,gg)b.bold(16,h,gs,448,18)for t,N in ipairs(dn)do
local o=8+(t-1)*157
b.btn(o,h+26,150,60,N[2],function()gg(N[1])end)if N[1]==am then b.box(o+3,h+29,144,54);b.ink(o+6,h+78,138,5)end
end
end
es(146,c('˝◊Ã*H'),{{'mentor',c('–£')},{'normal',c('˙')},{'hard',c('˜')}},m.tempo,function(L)m.tempo=L;b.dirty=true end)
b.text(16,236,m.tempo=='mentor'and c('+◊R¡dRqVÛW@Z-10%')or m.tempo=='hard'and c(' +15%, ¡ ')or c('TZÛW@LiÿWH'),448,17)
es(268,c('˝B*He (Kf)'),{{2,c('˜ $')..(2+bQ)},{4,c('˜ $')..(4+bQ)},{7,c('˙ $')..(7+bQ)}},m.foodPlan,function(L)m.foodPlan=L;b.dirty=true end)local dJ,cm,ax,bf=m.balance(a)
b.line(14,368,466,368)b.bold(16,378,c('–•@o JC')..': '..(dJ>=0 and c('')or c('')),448,20)local aN=c('¯: ')..cm..c(',  ¡ +')..ax..(bf>0 and(c(',CÔ+pIQ ')..bf)or'')..'. '
if dJ<0 then aN=aN..(ax<=24 and c('˜+ÂY^oZ÷^‘W].')or c('˜ .'))end
b.wrap(aN,408,444,25,3)local dh=m.remainingDays
if dh>0 then
b.btn(8,490,464,58,c('˛ŸBN@ÀKUw')..dh,function()m.advanceTurn(dh)end)
end
b.btn(8,556,228,64,c('¯'),function()m.advanceTurn(7)end)b.btn(244,556,228,64,c('–ú˘'),function()b.confirm(c('¿EŸ 30K‹O?'),c('ÏdQZŸO·GBYŒFıqPÿToeC≈VJCoeAT:dy,t,Br≈VqÕU^◊Ã .'),function()m.advanceTurn(30)end,c('¿EŸje˘'))
end)b.bottom(b.go('deals'))end
local function fp()local p=m.lastReport;local a=b.person
if not p then b.screen='deals';return end
p.seen=true
b.header(c('–ò: ')..p.daysLived..c(' .'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local h=78
if p.stopReason then h=b.wrap(p.stopReason,h,444,28,4)+6;b.line(14,h,466,h);h=h+8
elseif p.note then h=b.wrap(p.note,h,444,26,2)+6 end
if b.Habit and not p.usual then p.usual=b.Habit.line()or''end
if(p.usual or'')~=''then h=b.wrap(p.usual,h,444,22,4)+6;b.line(14,h,466,h);h=h+8 end
local a5=a.cash-(p.startCash or a.cash)b.bold(16,h,b.dollars(a.cash)..'  ('..(a5>=0 and'+'or'')..b.dollars(a5)..')',448,26)h=h+38
local au={}if p.daysWorked>0 then au[#au+1]=c(': ')..p.daysWorked end
if p.earned>0 then au[#au+1]=c(' ')..b.dollars(p.earned)end
if(p.bizProfit or 0)~=0 then au[#au+1]=c('¡  ')..b.dollars(p.bizProfit)end
if p.foodSpent+p.transitSpent>0 then au[#au+1]=c('[LtEÌ ')..b.dollars(p.foodSpent+p.transitSpent)end
if p.rentAccrued>=1 then au[#au+1]=c('¡ ')..b.dollars(A(p.rentAccrued))end
if(p.family or 0)~=0 then au[#au+1]=c(' ')..(p.family>0 and'+'or'')..b.dollars(p.family)end
if(p.tax or 0)>0 then au[#au+1]=c(' ')..b.dollars(p.tax)end
if#au>0 then h=b.wrap(table.concat(au,' ¬∑ '),h,444,25,3)+6 end
if p.craftId then
local j=r.craftLevel(a,p.craftId)-(p.startCraft or 0)if j>0 then b.text(16,h,r.craftName(p.craftId)..' +'..j..' ('..r.craftLevel(a,p.craftId)..'/100)',448,19);h=h+30 end
end
local function cM(dg,az,aq,e0)b.text(16,h,dg,130,20)
b.box(150,h+4,180,16)local y=G(A(176*az/100),0,176)if y>0 then b.ink(152,h+6,y,12)end
local j=A(az-(aq or az))b.bold(340,h,A(az)..(j~=0 and('  '..(j>0 and'+'or'')..j)or'')..(e0 and'  !'or''),126,19)h=h+32
end
h=h+4
cM(c('–ó'),a.health,p.startHealth,a.health<35)
cM(c('–ë'),a.energy,p.startEnergy,a.energy<25)cM(c('˜'),a.satiety,p.startSatiety,a.satiety<35)cM(c('¯'),a.stress or 0,p.startStress,(a.stress or 0)>=60)if p.diary and h<420 then h=b.wrap(c('–òK‹UMw')..p.diary,h+6,444,23,4)end
local ca=m.diagnose(a,p)if ca.btn and ca.act and a.alive then
h=b.wrap(ca.body,h+8,444,23,4)+8
b.btn(8,_(h,560),464,60,ca.btn,ca.act)elseif b.Facts and h<510 then b.line(14,h+14,466,h+14);b.wrap(b.Owner.news()or b.Alive.news()or c('–ê +QZJ…? ')..b.Facts.line(),h+24,444,24,4)end
if m.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c('–ñŸK=Õ,PÿWrK‹w')..m.remainingDays,function()m.advanceTurn(m.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c('–ó'))
end
function m.pack()return table.concat({m.tempo,m.foodPlan,m.remainingDays},':')end
function m.reset()m.tempo,m.foodPlan,m.remainingDays,m.acc,m.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function m.unpack(ac)
m.reset()if not ac or ac==''then return end
local dv,fz,f9=ac:match('^([^:]+):(%d+):(%d+)$')if dv then m.tempo=dv;m.foodPlan=tonumber(fz)or 4;m.remainingDays=tonumber(f9)or 0;b.weekTempo=dv end
end
b.Week=m
q.reg('time_week',{advanceTurn=m.advanceTurn,
stepOneDay=m.stepOneDay,pack=m.pack,unpack=m.unpack,deal_cards=function(bz)bz[#bz+1]={c('¿YDhJw L ['),b.go('week_plan')}if m.lastReport then bz[#bz+1]={c('shULG'),b.go('week_report')}end
end,screens={shift_event=fm,week_plan=fo,week_report=fp,},})
end
