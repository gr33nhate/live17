local C=L17
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,a2,O,bj,B,bl=a.World,a.Civic,a.Know,a.Hero,a.Items,a.Scene,a.Story
local K=B.dice
local function N(v)return b(v[1],v[2])end
local p={own={},before={},life={},seen={},ruin=nil}a.Past=p
local bq,bU
local function A()return a.elapsed or 0 end
local function am(k)local r=o.Countries()[k];return r and o.title(r)or'?'end
local function a6(e,V,u)return e.sex==2 and u or V end
local bn={{'ZB€ı IU¯'},{'Z ≈U«'},{'ZﬁJLRJ∆'},{'-ZÀNr~^CIŒ'},{'Z z∆VJ'}}
local aj={{'˜I J÷IM'},{'tHÔ +'},{'˝ '},{'–ó '}}function p.world()local ay=a.seed..':'..a.base..':'..a.nations..':'..(a.totalHex or 0)if bq and bU==ay then return bq end
local L,aw={},o.Countries()local k=#aw
for l=1,4 do
local h=a.base-84+(l-1)*20+R(l,901,13)if R(l,902,100)<=(l==4 and 85 or 72)and k>0 then
local m,x=R(l,903,k),nil
for U=0,k-1 do local s=(m+U+R(l,904,k))%k+1;if s~=m and(not x or aw[m].adj and aw[m].adj[s])then x=s;if aw[m].adj and aw[m].adj[s]then break end end end
local i=I(a.base-1,h+1+R(l,905,5))if h<a.base-1 then L[#L+1]={k='war',y=h,e=i,a=m,b=x,w=x and(R(l,906,2)==1 and m or x)or m,why=R(l,907,#bn)}end
end
end
for l=1,3 do
if R(l,911,100)<=80 then local h=a.base-76+(l-1)*25+R(l,912,18);if h<a.base then L[#L+1]={k='flu',y=h,e=I(a.base-1,h+R(l,913,2)-1),nm=R(l,914,#aj)}end end
if R(l,915,100)<=70 then local h=a.base-70+(l-1)*24+R(l,916,16);if h<a.base then L[#L+1]={k='slump',y=h,e=I(a.base-1,h+1+R(l,917,3))}end end
end
for r=1,k do
for l=1,2 do if R(r*10+l,921,100)<=45 then local h=a.base-66+(l-1)*32+R(r*10+l,922,26);if h<a.base then L[#L+1]={k='hunger',y=h,e=h,a=r}end end end
end
table.sort(L,function(s,h)if s.y==h.y then return s.k<h.k end;return s.y<h.y end)bq,bU=L,ay
return L
end
local function cQ(i)return i.y==i.e and tostring(i.y)or i.y..'-'..i.e end
function p.eventText(i)if i.k=='war'then
if not i.b then return b('–ìI[MA=W')..am(i.a)end
return b('ˆ: ')..am(i.a)..b('ﬁ◊ ')..am(i.b)..', '..N(bn[i.why or 1])..b('Gt[s')..am(i.w)elseif i.k=='flu'then return N(aj[i.nm])..b('W—çŒÁAABI=')
elseif i.k=='slump'then return b('–úE]Ë+WZ]BH')end
return b('˘ELÕXW')..am(i.a)end
local function as(i,r)return i.k=='war'and(i.a==r or i.b==r)or i.k=='hunger'and i.a==r or i.k=='flu'or i.k=='slump'end
function p.recentWar(r,c_)local aU
for H,aG in ipairs({p.world(),p.own})do for H,i in ipairs(aG)do if i.k=='war'and as(i,r)and a.year-i.e<=c_ then aU=i end end end
return aU
end
local bL={war={'–§Eﬁ¡ PÂÕEK@G–¶Ë“R◊»QÿXu,RX= oz»AP€~u.'},
quake={'–óOUKJXuBEBŸG–£HJ‘,»Y&YBfL ÃWHdARz.'},fire={'t ¡›B~[ËB~ EBH,RMDV¡hA rŸG˜SrXKVOwi.'},
flood={'¿X◊€ﬁ@XıGˆ[j~pDeıLj⁄~DUVJ¯ANB iÿÁ.'},}local cg={war={''},quake={''},fire={'√&R'},flood={'E“CX◊∆'}}
function p.makeRuin(c)local w=o.Cities()[c]local bK=p.recentWar(w.country,9)local l=bK and'war'or({'quake','fire','flood'})[R(c,931,3)]p.ruin={cid=c,k=l,y=bK and bK.e or a.base-1,n=w.pop}local as=#p.before+1;while as>1 and p.before[as-1][1]>p.ruin.y do as=as-1 end
table.insert(p.before,as,{p.ruin.y,o.title(w)..': '..N(bL[l])})w.basePop=w.basePop or w.pop
w.live=t(60,ab(w.pop*0.42));w.children,w.seniors=nil,nil
end
function p.ruinText(c)local z=p.ruin
if not z or z.cid~=c or p.ruinLevel(c)<=0 then return nil end
return N(cg[z.k])..', '..z.y,N(bL[z.k])..b(' ˛de Œu ÛJ ')..a.num(z.n)..b(' .')end
function p.ruinLevel(c)for H,V in ipairs(bl.mods)do if V.cid==c and V.ruin and V.left>0 then return ab(100*V.left/V.total)end end
return 0
end
local function cM(w,G)local S=p.ruinLevel(w.id or 0)if S<=0 or w.ghost then return end
for l,P in pairs(w.services)do
local cC=l==1 and S<85 or l==10 or l==4 and S<70 or l==3 and S<55 or l==16 or S<25
ad.setOpen(w,l,cC and t(1,P.open-ab(P.open*S/130))or 0)
end
end
local cj={{1,{'YÍUY'},1},{2,{' T…NPY'},1},{3,{'zrA…NPY'},1},{4,{''},1},{5,{'Õ·I'},1},{5,{'NY&ˇY'},1},{6,{'UYÈ…='},1,1905},{7,{' ı'},1},{7,{' ˇ'},1},
{8,{'RzL^BYTK]r'},1},{9,{'ZÈ~Y'},1},{9,{'IT‰YB XY'},1},{10,{']UYL —Ñ=ˇY'},1},{11,{'ﬂH]’AÎHr'},2},{12,{'U*EAd&U¯'},1},{12,{'—Ñ'},3},{13,{'ozAKP⁄'},2},{14,{'rj*+'},2},
{15,{'ÕEY ÌO'},2},{16,{'jIW‹LC·◊'},2},{17,{'i¡E^ JU'},1,1910,1},{18,{']’E]‰Y'},1,1900,1},{19,{'—Ñ¡'},1,1925,1},{20,{'= Ÿ⁄BHX]'},1},{20,{'CM⁄,B=B ¡‰'},1},{21,{' '},1},{23,{' —Ñ—Ñ'},1,1895},
{25,{'*¡EL^B@'},1},{26,{'= “¯Y X'},1,1800,1},{22,{'=À‰JÃ&T ¯fr'},3,1965},}local bi={village={fam=1,only=1,who={''},jobs={{8,{'RzL^BYTK]r'}},{4,{'XUYRBe'}}}},
lame={fam=3,unfit=1,child={9,{'–£{a}B XG˘ÌBE~u,R-].'}}},face={fam=3,last={2,{'tAwGÏ⁄JRe{}WJ¯BNDVJ.'}}},
lungs={fam=2,unfit=1,jobs={{3,{'=p]ŒWCﬂ'}},{6,{'+…=A ¯'}}},last={1,{'˝œ&›p]YSK‹GˆI^ ˚UFA¸LRP€K@.'}}},
deaf={unfit=1,jobs={{7,{' ˇ'}}},child={6,{'tVS«ﬁBG–úB* ◊œ,C&¯B*Jj⁄.'}}},debt={fam=1,noDad=1,last={0,{'–£PQÃ¯G˙ÿJu —ÑÁJ,K@ L $180wÌ.'}}},
prison={stop=3,last={2,{'˜G˛@Õ[p r¡Y,B‰*{a} «‰:L * 4112.'}}},heir={last={0,{'¿ui›*+:K]ıE= ¡MQÿ~wG˙ ¡VIœ»B{a}.'}}},
refugee={last={0,{'–ìIU¯ı,Qj^K]BBeG˜eRP€^Z.'}}},orphan={fam=1,orphan=1},soldier={stop=3,last={0,{'˜JL NG–®⁄&QÿJ,BpIJ.'}}},
sailor={fam=2,jobs={{26,{'‹E^ ˚–ß¸'}},{6,{'…T›ŒzU ˚–ß«¸'}}},last={0,{'˚–ßŸ¸BJ^dPGˆNBÎ‹’.'}}},
outcast={fam=3,edu=3,who={'—Ñ'},jobs={{16,{'¡∆BO¡d~S]+Ã&TSQˇN@'}},{11,{'ÎHr›¯:R,Ao,Qe'}}},last={0,{'˜IB›¯ÈÕNGƒˇUCPJwKÊP*.'}}},
artist={fam=1,jobs={{5,{'¿{a}ÀÊ«LKYI¯'},0,1},{5,{'–†y@{a} «RKVY«'},0,1}},last={1,{'˝eHpI ı M◊€pwA $12.'}}},
exile={fam=2,edu=3,jobs={{13,{'ozBXÊTN'}},{15,{' ÌOWYXMQDI@'}}},last={0,{'˙=B*F,QB,Q i[GÏ~Jp IU¯.'}}},
farmer={fam=1,who={''},jobs={{8,{'=B] zANBKe'}}},last={1,{'–£PKeG˙ÿJuRzWYE@Lp~=Ad.'}}},
}local bN={[1]=1,[2]=1,[3]=1,[4]=1,[5]=1,[6]=1,[8]=1,[10]=1,[17]=1,[18]=1,[19]=1,[20]=1,[21]=1,[26]=1}function p.noDad(ax)return bi[ax]and bi[ax].noDad~=nil end
function p.compose(e,c,ax)local ap,bH,M=ax=='plain',ax=='soldier',bi[ax]or{}
if M.fam then e.familyTier=M.fam end
if M.only then e.edu=M.only elseif M.edu or e.familyTier==3 then e.edu=t(M.edu or 2,e.edu or 1)end
p.before,e.vet,e.noDad={},nil,nil
local L=p.before
local bB=o.Cities()[e.home]local aw=bB.country
local F=e.birthY
local cN=F*13+(e.day or 1)*31+(e.m or 7)*7+e.stats[1]*3+e.stats[4]+(a.hr or 1)%997
local l=0
local function z(k)l=l+1;return R(cN+l*17,940+l%37,k)end
local function E(h,bG,bt)L[#L+1]={h,b(bG,bt)}end
local W=a6(e,'','–∞')local function P(V,u)return a6(e,V,u)end
local bY=e.familyTier or 2
local be=bY==1 and({{''},{'≈‰MLCI«'},{'¡'}})[z(3)]or bY==2 and({{''},{'¯'},{''},{'‹Uÿ'}})[z(4)]or({{''},{'~Œ&¯…Ì='},{''}})[z(3)]
be=M.who or be
E(F,'–†–æ–¥–∏–ª'..P('—Å—è','–∞—Å—å')..' –≤ –≥. '..o.title(bB)..', –≤ —Å–µ–º—å–µ '..N(be)..'.','Born in '..o.title(bB)..', the child of '..tostring(be[2])..'.')local aI,aF,ao,aL=M.orphan~=nil,false,nil,nil
local aO=0
local function bb(v)local n=N(v);if a.ru then n=n:gsub('{a}',W):gsub('{–∏–º}',P('–∏–º','–µ–π'))end;return n end
if M.child then L[#L+1]={F+M.child[1],bb(M.child[2])}end
if aI then E(F+7,'–†–æ–¥–∏—Ç–µ–ª–µ–π –Ω–µ —Å—Ç–∞–ª–æ. –° —Å–µ—Å—Ç—Ä–æ–π —Ä–∞–∑–≤–µ–ª–∏ –ø–æ —Ä–∞–∑–Ω—ã–º –ø—Ä–∏—é—Ç–∞–º.','The parents were gone. The sister was sent to another orphanage.')end
local aG={}for H,i in ipairs(p.world())do if as(i,aw)and i.e>=F and i.y<a.year then aG[#aG+1]=i end end
local function cF(i)return i.k=='war'and i.b~=nil and i.w~=aw end
local b7=false
local function b6(h)if b7 then return end
b7=true
if(e.edu or 1)>=2 then E(I(h,F+16),'–û–∫–æ–Ω—á–∏–ª'..W..' —à–∫–æ–ª—É.','Finished school.')else E(I(h,F+12),'–®–∫–æ–ª—É –ø—Ä–∏—à'..'–ª–æ—Å—å –±—Ä–æ—Å–∏—Ç—å: –Ω–∞–¥–æ –±—ã–ª–æ —Ä–∞–±–æ—Ç–∞—Ç—å.','Had to leave school and work.')end
end
local function cV(i,ak)aF=true
local n,u=t(i.y,F+18),i.e
ao,aL=n,u
local at=z(5)if e.sex==2 and at<=2 then at=3 end
local aq=({{' '},{'Ie‰Y'},{''},{'+…=L iHI'},{''}})[at]
if e.sex==2 and at==3 then aq={''}end
if(e.edu or 1)>=3 and not M.edu and n<=F+22 and z(100)<=70 then
e.edu=2
E(n,'–£—á–∏–ª'..P('—Å—è','–∞—Å—å')..' –≤ –∫–æ–ª–ª–µ–¥–∂–µ, –Ω–æ –≤–æ–π–Ω–∞ –Ω–µ –¥–∞–ª–∞ –∑–∞–∫–æ–Ω—á–∏—Ç—å: —Ñ—Ä–æ–Ω—Ç, '..N(aq)..'.','Was at college, but the war cut it short: the front, '..tostring(aq[2])..'.')
else E(n,'–í–æ–π–Ω–∞: '..am(i.a)..(i.b and' –∏ '..am(i.b)or'')..'. –£—à'..P('—ë–ª','–ª–∞')..' –Ω–∞ —Ñ—Ä–æ–Ω—Ç, '..N(aq)..'.','War: '..am(i.a)..(i.b and' and '..am(i.b)or'')..'. Went to the front, '..tostring(aq[2])..'.')end
local a1=t(1,u-n+1)O.gainCraft(e,24,I(46,16+a1*6+(at==2 and 8 or 0)))
if at==3 then O.gainCraft(e,12,14)elseif at==4 then O.gainCraft(e,6,12);O.gainCraft(e,19,12)elseif at==5 then O.gainCraft(e,17,14)end
e.stats[2]=I(10,e.stats[2]+1)local bw=bH and 60 or z(100)if bw<=28 then
E(I(u,n+1),'–†–∞–Ω–µ–Ω–∏–µ. –ß–µ—Ç—ã—Ä–µ –º–µ—Å—è—Ü–∞ –≤ –≥–æ—Å–ø–∏—Ç–∞–ª–µ, –ø–æ—Ç–æ–º —Å–Ω–æ–≤–∞ —Å—Ç—Ä–æ–π.','Wounded. Four months in hospital, then back to the ranks.');if ap then e.health=84 end
elseif bw<=38 and ap then
E(I(u,n+1),'–ö–æ–Ω—Ç—É–∑–∏—è –ø–æ–¥ –æ–±—Å—Ç—Ä–µ–ª–æ–º. –° —Ç–µ—Ö –ø–æ—Ä –ø–ª–æ—Ö–æ —Å–ø–∏—Ç'..P('—Å—è','—Å—è')..'.','Shell shock under fire. Sleep has been poor since.');e.traits.shell=true;e.stress=26
elseif bw<=44 and ap then
E(I(u,n+1),'–û—Å–∫–æ–ª–æ–∫ –≤ –∫–æ–ª–µ–Ω–µ. –ö–æ–º–∏—Å—Å–æ–≤–∞–ª–∏, —Ö—Ä–æ–º–æ—Ç–∞ –æ—Å—Ç–∞–ª–∞—Å—å.','A splinter in the knee. Discharged with a limp.');e.traits.lame=true
end
local ce=not cF(i)local aN=z(100)<=24+(at==2 and 14 or 0)e.vet={y=u,w=ce and 1 or 0,m=aN and 1 or 0}if ce then E(u,'–ü–æ–±–µ–¥–∞. –í–µ—Ä–Ω—É–ª'..P('—Å—è','–∞—Å—å')..(aN and' —Å –º–µ–¥–∞–ª—å—é: –≤ –≥–æ—Ä–æ–¥–µ –∑–¥–æ—Ä–æ–≤–∞—é—Ç—Å—è –ø–µ—Ä–≤—ã–º–∏.'or' –¥–æ–º–æ–π: –≤–µ—Ç–µ—Ä–∞–Ω–æ–≤ –∑–¥–µ—Å—å —É–≤–∞–∂–∞—é—Ç.'),'Victory. Came home'..(aN and' with a medal: people greet you first.'or': veterans are respected here.'))
else E(u,'–í–æ–π–Ω–∞ –ø—Ä–æ–∏–≥—Ä–∞–Ω–∞. –í–µ—Ä–Ω—É–ª'..P('—Å—è','–∞—Å—å')..' —Ç–∏—Ö–æ: –æ —Ñ—Ä–æ–Ω—Ç–µ –∑–¥–µ—Å—å –Ω–µ —Å–ø—Ä–∞—à–∏–≤–∞—é—Ç. –ù–æ —Å—Ç—Ä–µ–ª—è—Ç—å –∏ –º–æ–ª—á–∞—Ç—å –Ω–∞—É—á'..P('–∏–ª—Å—è','–∏–ª–∞—Å—å')..'.','The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.')end
end
for H,i in ipairs(aG)do
local ak=i.y-F
local bR=i.e-F
if i.k=='war'then
local aA=e.familyTier==3
if bR<16 then
local f=z(100)if aA and(f>40 or not ap)then E(t(F+1,i.y),'–í–æ–π–Ω–∞. –†–æ—è–ª—å –∑–∞–∫–æ–ª–æ—Ç–∏–ª–∏ –¥–æ—Å–∫–∞–º–∏ –∏ –≥–æ–¥ –∂–∏–ª–∏ –Ω–∞ –¥–∞—á–µ.','War. The piano was boarded up and the family spent a year in the country.')
elseif ap and f<=12 and not aI then
aI=true;E(t(F,i.y),'–í –≤–æ–π–Ω—É –ø–æ–≥–∏–±–ª–∏ —Ä–æ–¥–∏—Ç–µ–ª–∏. –î–∞–ª—å—à–µ –¥–µ—Ç—Å–∫–∏–π –¥–æ–º.','Both parents were killed in the war. Then came the orphanage.')elseif ap and f<=40 then E(t(F,i.y),'–û—Ç–µ—Ü —É—à—ë–ª –Ω–∞ –≤–æ–π–Ω—É –∏ –Ω–µ –≤–µ—Ä–Ω—É–ª—Å—è. –ú–∞—Ç—å —Ä–∞–±–æ—Ç–∞–ª–∞ –≤ –¥–≤–µ —Å–º–µ–Ω—ã.','Father went to war and never returned. Mother worked two shifts.');e.noDad=true;e.familyTier=t(1,e.familyTier-1)
elseif f<=70 then E(t(F+1,i.y),'–í–æ–π–Ω–∞. –≠–≤–∞–∫—É–∞—Ü–∏—è, —á—É–∂–æ–π –¥–≤–æ—Ä, —Ö–ª–µ–± –ø–æ –∫–∞—Ä—Ç–æ—á–∫–∞–º.','War. Evacuation, a strange yard, bread on coupons.');e.stats[2]=I(10,e.stats[2]+1)else E(t(F+1,i.y),'–í–æ–π–Ω–∞ –ø—Ä–æ—à–ª–∞ —Å—Ç–æ—Ä–æ–Ω–æ–π, –Ω–æ –∏–≥—Ä—É—à–∫–∏ –±—ã–ª–∏ –∏–∑ –≥–∏–ª—å–∑.','The war passed at a distance, but the toys were shell cases.')end
elseif not aF and bR>=18 and ak<=42 and e.age>i.e-F-1 then
b6(i.y)local f=bH and(i.e>=a.year-3 and 1 or 75)or z(100)if M.unfit then E(t(i.y,F+18),'–í–æ–π–Ω–∞. –ö–æ–º–∏—Å—Å–∏—è –ø–æ—Å–º–æ—Ç—Ä–µ–ª–∞, –≤–∑–¥–æ—Ö–Ω—É–ª–∞ –∏ –Ω–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –≤–∑—è–ª–∞.','War. The medical board looked, sighed and did not send you to the front.')
elseif f<=(e.sex==2 and 38 or 62)then cV(i,ak)elseif aA and f<=88 then E(t(i.y,F+16),'–í–æ–π–Ω—É –ø—Ä–æ–≤–µ'..P('–ª','–ª–∞')..' –≤ –æ—Ç–¥–µ–ª–µ —Å–Ω–∞–±–∂–µ–Ω–∏—è: –±—É–º–∞–≥–∏, –ø–µ—á–∞—Ç–∏ –∏ —á—É–∂–∏–µ —Å–∞–ø–æ–≥–∏.','Spent the war in the supply office: papers, stamps and other people\'s boots.');O.gainCraft(e,11,14)
elseif aA then E(t(i.y,F+18),'–ù–∞ —Ñ—Ä–æ–Ω—Ç –Ω–µ –ø–æ–ø–∞–ª'..W..': —Å–µ–º–µ–π–Ω—ã–π –≤—Ä–∞—á –Ω–∞—à—ë–ª –ø–ª–æ—Å–∫–æ—Å—Ç–æ–ø–∏–µ —Å—Ä–∞–∑—É —Ç—Ä—ë—Ö —Å—Ç–µ–ø–µ–Ω–µ–π.','Was spared the front: the family doctor found flat feet of three degrees at once.')elseif f<=88 and M.jobs then E(t(i.y,F+16),'–í–æ–π–Ω–∞. –†–∞–±–æ—Ç—ã –ø—Ä–∏–±–∞–≤–∏–ª–æ—Å—å, –ª—é–¥–µ–π —É–±–∞–≤–∏–ª–æ—Å—å.','War. More work and fewer people to do it.')
elseif f<=88 then E(t(i.y,F+16),'–í–æ–π–Ω—É –ø—Ä–æ—Ä–∞–±–æ—Ç–∞–ª'..W..' –Ω–∞ –∑–∞–≤–æ–¥–µ: –¥–≤–µ–Ω–∞–¥—Ü–∞—Ç—å —á–∞—Å–æ–≤ —É —Å—Ç–∞–Ω–∫–∞.','Spent the war in a factory: twelve hours a day at the machine.');O.gainCraft(e,3,16);e.stress=18
else E(t(i.y,F+18),'–û—Ç –ø—Ä–∏–∑—ã–≤–∞ —Å–∫—Ä—ã–ª'..P('—Å—è','–∞—Å—å')..' —É –ª–µ—Å–æ—Ä—É–±–æ–≤. –û–± —ç—Ç–æ–º –Ω–µ —Ä–∞—Å—Å–∫–∞–∑—ã–≤–∞–µ—Ç.','Hid from the draft with lumberjacks. Does not talk about it.');O.gainCraft(e,4,14)end
elseif not aF and ak>17 then E(i.y,'–í–æ–π–Ω–∞. –î–µ–∂—É—Ä—Å—Ç–≤–∞ –Ω–∞ –∫—Ä—ã—à–∞—Ö, –ø–∏—Å—å–º–∞ –∏ –æ—á–µ—Ä–µ–¥–∏.','War. Night watches on the roofs, letters and queues.')elseif not aF and aA then E(t(i.y,F+14),'–í–æ–π–Ω–∞. –£—Ä–æ–∫–∏ –ø–µ—Ä–µ–Ω–µ—Å–ª–∏ –≤ –ø–æ–¥–≤–∞–ª, –¥–∏–∫—Ç–∞–Ω—Ç—ã –ø–∏—Å–∞–ª–∏ –ø–æ–¥ —Å–∏—Ä–µ–Ω—É.','War. Lessons moved to the cellar, dictation went on under the siren.')
elseif not aF then E(t(i.y,F+14),'–í–æ–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥, –Ω–æ—Ä–º–∞ –≤–∑—Ä–æ—Å–ª–æ–≥–æ –∏ –ø–∞—ë–∫ –ø–æ–¥—Ä–æ—Å—Ç–∫–∞.','A war plant: an adult quota and a teenager\'s ration.');O.gainCraft(e,3,8)end
elseif i.k=='flu'then
local f=z(100)if ak<=15 and ap and f<=26 and not aI then aI=true;E(t(F+1,i.y),N(aj[i.nm])..' —É–Ω–µ—Å–ª–∞ —Ä–æ–¥–∏—Ç–µ–ª–µ–π. –î–µ—Ç—Å–∫–∏–π –¥–æ–º, –∫–æ–π–∫–∞ —É –æ–∫–Ω–∞.',N(aj[i.nm])..' took both parents. An orphanage, a bed by the window.')
elseif f<=50 and ap and f>42 then E(t(F+1,i.y),N(aj[i.nm])..': –±–æ–ª–µ–ª'..W..' —Ç—è–∂–µ–ª–æ, –ª—ë–≥–∫–∏–µ –æ—Å—Ç–∞–ª–∏—Å—å —Å–ª–∞–±—ã–º–∏.',N(aj[i.nm])..': a hard illness that left weak lungs.');e.traits.lungs=true
elseif f<=75 and ak>17 then E(t(F+1,i.y),N(aj[i.nm])..'. –ü–æ–≤—è–∑–∫–∏, –ø—É—Å—Ç—ã–µ —É–ª–∏—Ü—ã, —Ä–∞–±–æ—Ç–∞ —á–µ—Ä–µ–∑ –¥–µ–Ω—å.',N(aj[i.nm])..'. Masks, empty streets, work every other day.')
elseif f<=75 then E(t(F+1,i.y),N(aj[i.nm])..'. –ü–æ–ª–≥–æ–¥–∞ –±–µ–∑ —à–∫–æ–ª—ã –∏ –≥–æ—Å—Ç–µ–π.',N(aj[i.nm])..'. Half a year without school or visitors.')elseif ak>=16 then E(i.y,N(aj[i.nm])..': –ø–æ–º–æ–≥–∞–ª'..W..' –≤ –±–æ–ª—å–Ω–∏—Ü–µ, –Ω–æ—Å–∏–ª'..W..' –≤—ë–¥—Ä–∞ –∏ –ø–∏—Å—å–º–∞.',N(aj[i.nm])..': helped in the hospital, carrying buckets and letters.');O.gainCraft(e,12,10)end
elseif i.k=='slump'then
if ak<=16 and ap and z(100)<=55 then E(t(F+1,i.y),'–ö—Ä–∏–∑–∏—Å: –æ—Ç–µ—Ü –ø–æ—Ç–µ—Ä—è–ª –º–µ—Å—Ç–æ, –º–µ–±–µ–ª—å –ø—Ä–æ–¥–∞–ª–∏.','The crisis: father lost his job and the furniture was sold.');e.familyTier=t(1,e.familyTier-1)elseif ak>16 and aO>=1 then aO=aO+1;if aO==2 then E(i.y,'–û–ø—è—Ç—å –∫—Ä–∏–∑–∏—Å. –°–±–µ—Ä–µ–∂–µ–Ω–∏—è —Å–≥–æ—Ä–µ–ª–∏ –∑–∞ –º–µ—Å—è—Ü, —Ä—É–∫–∏ –æ—Å—Ç–∞–ª–∏—Å—å.','Another crisis. The savings were gone in a month, the hands remained.')end
elseif ak>16 and e.familyTier==3 then aO=1;E(i.y,'–ö—Ä–∏–∑–∏—Å. –û—Ç–µ—Ü –ø—Ä–æ–¥–∞–ª '..(i.y<1920 and'–≤—Ç–æ—Ä–æ–π —ç–∫–∏–ø–∞–∂'or'–≤—Ç–æ—Ä—É—é –º–∞—à–∏–Ω—É')..' –∏ –Ω–µ–¥–µ–ª—é –Ω–∏ —Å –∫–µ–º –Ω–µ —Ä–∞–∑–≥–æ–≤–∞—Ä–∏–≤–∞–ª.','The crisis. Father sold the second '..(i.y<1920 and'carriage'or'car')..' and spoke to nobody for a week.')
elseif ak>16 then aO=1;E(i.y,'–ö—Ä–∏–∑–∏—Å. –ë—Ä–∞–ª'..P('—Å—è','–∞—Å—å')..' –∑–∞ –ª—é–±—É—é —Ä–∞–±–æ—Ç—É: —Ä–∞–∑–≥—Ä—É–∑–∫–∞, –≥–∞–∑–µ—Ç—ã, –¥–≤–æ—Ä.','The crisis. Took any work: unloading, newspapers, yards.');O.gainCraft(e,10,8)end
elseif i.k=='hunger'and z(100)<=70 then
if e.familyTier==3 then E(t(F+1,i.y),'–ù–µ—É—Ä–æ–∂–∞–π. –ö –æ–±–µ–¥—É –ø–æ–¥–∞–≤–∞–ª–∏ —Å–µ—Ä—ã–π —Ö–ª–µ–± –∏ –¥–µ–ª–∞–ª–∏ –≤–∏–¥, —á—Ç–æ —Ç–∞–∫ –º–æ–¥–Ω–æ.','The crops failed. Grey bread was served at dinner, as if it were the fashion.')
elseif e.familyTier==2 then E(t(F+1,i.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –•–ª–µ–± —Ä–µ–∑–∞–ª–∏ –Ω–∏—Ç–∫–æ–π, —á—Ç–æ–±—ã –Ω–µ –±—ã–ª–æ –∫—Ä–æ—à–µ–∫.','A hungry year. Bread was cut with a thread to save the crumbs.')else E(t(F+1,i.y),'–ì–æ–ª–æ–¥–Ω—ã–π –≥–æ–¥. –í–∞—Ä–∏–ª–∏ –ª–µ–±–µ–¥—É –∏ –±–µ—Ä–µ–≥–ª–∏ —Å–æ–ª—å.','A hungry year. Goosefoot soup, and salt was precious.')end
if ak<=14 and e.familyTier<3 then e.stats[1]=t(2,e.stats[1]-1);e.stats[2]=I(10,e.stats[2]+1)end
end
end
if F+16<a.year then b6(F+16)end
if bH and not aF then
ao,aL=a.year-2,a.year-1
E(a.year-2,'–ü–æ–≥—Ä–∞–Ω–∏—á–Ω–∞—è –≤–æ–π–Ω–∞. –í –≥–∞–∑–µ—Ç–∞—Ö –æ –Ω–µ–π —Ç—Ä–∏ —Å—Ç—Ä–æ–∫–∏, –≤–∞–º —Ö–≤–∞—Ç–∏–ª–æ –Ω–∞ –≤—Å—é –∂–∏–∑–Ω—å.','A border war. Three lines in the papers, enough for a lifetime.');O.gainCraft(e,24,24)
elseif e.age>=20 and not aF and not M.unfit and not aI and e.sex~=2 and z(100)<=45 then E(F+19,'–û—Ç—Å–ª—É–∂–∏–ª —Å—Ä–æ—á–Ω—É—é: –∫–∞—Ä–∞—É–ª—ã, –∫–∞—Ä—Ç–æ—à–∫–∞, —Å—Ç—Ä–µ–ª—å–±—ã.','Served his term: guard duty, potatoes, target practice.');O.gainCraft(e,24,10)end
local aM=F+((e.edu or 1)>=4 and 22 or 19)
if ao and ao<=aM and aL>=F+17 then aM=I(a.year-1,t(aM,aL+2))end
if(e.edu or 1)>=4 then E(aM,'–î–∏–ø–ª–æ–º —É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç–∞.','A university degree.')elseif e.edu==3 then E(aM,'–û–∫–æ–Ω—á–∏–ª'..W..' –∫–æ–ª–ª–µ–¥–∂.','Finished college.')end
if aI then
e.noKin,e.familyTier=true,1
e.edu=I(e.edu or 1,2)e.stats[2]=I(10,e.stats[2]+1)if z(100)<=45 then E(F+15,'–£–ª–∏—á–Ω–∞—è –∫–æ–º–ø–∞–Ω–∏—è: –Ω–∞—É—á–∏–ª–∏ –æ—Ç–∫—Ä—ã–≤–∞—Ç—å —á—É–∂–∏–µ –∑–∞–º–∫–∏ –∏ –¥–µ—Ä–∂–∞—Ç—å —è–∑—ã–∫ –∑–∞ –∑—É–±–∞–º–∏.','A street gang taught how to open locks and keep quiet.');O.gainCraft(e,24,6);O.gainCraft(e,3,6)end
e.cash=12+z(14)if e.housing=='relatives'then e.housing,e.homeCid='none',0 end
elseif ap and e.familyTier==1 and e.cash>24 then e.cash=14+z(10)end
local h=e.edu>=3 and aM+1 or F+16
local ac,a8={},a.year-(M.stop or 0)for H,f in ipairs(M.jobs or{})do ac[#ac+1]=f end
if not M.jobs then for H,f in ipairs(cj)do if not(e.familyTier==3 and bN[f[1]])and(e.edu or 1)>=f[3]and(f[4]or 0)<=a.year-4 and not(f[5]==1 and e.sex==2 and F<1935)then ac[#ac+1]=f end end end
if e.edu>=3 and not M.jobs then for b0=#ac,1,-1 do if ac[b0][3]<2 and z(3)~=1 then table.remove(ac,b0)end end end
local cz=h
while h<a8-1 and#ac>0 and#L<15 do
if ao and h>=ao and h<=aL then h=aL+1;if h>=a8-1 then break end end
local bc=M.jobs and 1 or z(#ac);for H=1,6 do if not M.jobs and(ac[bc][4]or 0)>h then bc=bc%#ac+1 end end
local f=table.remove(ac,bc);if not M.jobs and(f[4]or 0)>h then break end
local k=I(a8-h,(h==cz and 1 or 2)+z(e.edu>=3 and 11 or 8))if M.jobs and#ac==0 then k=a8-h end
local bS=ao and h<ao and h+k>ao
if bS then k=ao-h;if M.jobs and#ac==0 then ac[1]=f end end
local S=X(_(k*4+z(7)-t(0,a.year-h-k)*0.5),4,62)O.gainCraft(e,f[1],S)
local an=not M.jobs and not bS and h+k<a.year-1
local aa=an and({{'ƒeUVZ“J.'},{'–•‘+h.'},{'–ù–∞–¥–æ–µ–ª–æ, —É—à'..P('—ë–ª','–ª–∞')..'.','Grew tired of it and left.'},{'˜.'},bN[f[1]]and{'–òN≈f IUwBR.'}or{'ˆÁ=O eYLdÂQ.'}})[z(5)]or nil
local a1=k==1 and b('')or a.years(k)if M.jobs and f[4]then L[#L+1]={h,bb(f[2])..', '..a1..'.'}else E(h,'–†–∞–±–æ—Ç–∞–ª'..W..' '..bb(f[2])..', '..a1..'.'..(aa and' '..N(aa)or''),'Worked '..tostring(f[2][2])..', '..a1..'.'..(aa and' '..tostring(aa[2])or''))end
e.lastCraft=not an and f[1]or e.lastCraft
h=h+k+(z(3)==1 and 1 or 0)end
e.weeksExp=t(e.weeksExp or 0,I(10,t(0,e.age-18)))if M.last then L[#L+1]={t(F+17,a.year-M.last[1]),bb(M.last[2])}end
if e.startCid~=e.home and ax~='refugee'and ax~='exile'then E(a.year,'–ü–µ—Ä–µ–µ–∑–¥ –≤ –≥. '..o.title(o.Cities()[c])..'.','Moved to '..o.title(o.Cities()[c])..'.')end
local bo={};for D,i in ipairs(L)do bo[i]=D end
table.sort(L,function(m,x)if m[1]==x[1]then return bo[m]<bo[x]end;return m[1]<x[1]end)for D=2,#L do if L[D][1]==F and L[D][2]:find(b('–†'),1,true)then table.insert(L,1,table.remove(L,D))end end
p.add(b('„·XBiHÃ&T ÛUs')..o.title(o.Cities()[c])..'.',true)end
function p.hero(e)local v=e and e.vet;return v and v.w==1 and(v.m==1 and 14 or 8)or 0 end
function p.vetText(e)local v=e and e.vet
if not v then return nil end
return v.w==1 and(v.m==1 and b('–ìEA∆W[&')or b('ˆOI,Reo&'))or b('ˆOIﬁITA∆')end
function p.add(cU,ah)p.life[#p.life+1]={A(),a.year,cU,ah and 1 or nil}
if#p.life>60 then for D=2,#p.life do if not p.life[D][4]then table.remove(p.life,D);return end end;table.remove(p.life,2)end
a.dirty=true
end
function p.standing(c0)local e=a.person
local bM,d,M,bk=a.EduLaw,a.Politics,a.Biz,a.Jobs
if bM and(bM.prisonDays or 0)>0 then return b('–óı¡')end
if d and d.mayorCid>0 then return b('–ú—ç . ')..o.title(o.Cities()[d.mayorCid])end
local ah,k,bV
for H,u in ipairs(M and M.firms or{})do if u.illegal then bV=true else k=(k or 0)+1;if not ah or u.fmt*10+(u.level or 1)>ah.fmt*10+(ah.level or 1)then ah=u end end end
if ah then
local cZ=ah.fmt==9 and b('–•jUP‹Ì')or ah.fmt>=5 and((ah.level or 1)>=3 and b('–ó')or b('ˆ~Œz¯ —Ñ+«'))or ah.fmt>=3 and b('–•…NPY')or b('¿e+U‹Ã&')
return cZ..(k>1 and b(', : ')..k or'')end
if bV then return b('–¢f]Kz¯')end
if bk and bk.current then return bk.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and p.freed then return b('–ë ı¡')end
return p.vetText(e)or bl.originTitle()end
local function cP()local e=a.person
local by,S=0,0
for H,u in ipairs(a.Biz and a.Biz.firms or{})do if not u.illegal then by=by+1;S=t(S,not a.Biz.retail(u)and(u.level or 1)or 0)end end
local aC=a.Family
local b1=0
for r,v in pairs(e.crafts or{})do if v>=75 then b1=r end end
return{m=a.Politics and a.Politics.mayorCid or 0,f=by,l=S,h=#bj.allProps(),e=e.edu or 1,j=(a.EduLaw and(a.EduLaw.prisonDays or 0)>0)and 1 or 0,s=aC and aC.p and aC.p.st or 0,k=aC and#aC.kids or 0,n=aC and#aC.kin or 0,r=e.cash>=2000 and 1 or 0,w=b1,v=a.Jobs and a.Jobs.current and a.Jobs.current.tier>=3 and 1 or 0,u=a.Under and a.Under.rank or 0}
end
local function cX(e)local n,q=cP(),p.seen
local aR=a.Family
if q.m then
if n.m~=q.m then
if n.m>0 then p.add(b('–ò'..a6(e,'','–∞')..' —ç . ')..o.title(o.Cities()[n.m])..'.',true);B.push('fate_mayor',{c=n.m})else p.add(b('–ë&œDV—ç G')..o.title(o.Cities()[q.m])..'.',true)end
end
if n.f>q.f and not q.f1 then n.f1=1;p.add(b('˜]¡KX:B*')..(a.ru and a6(e,'','–∞')or'')..b('Ce+U‹Ãz.'),true);B.push('fate_firm',{c=o.S(a.hero)})elseif n.f>q.f then p.add(b('–ïˇ¡QTKX,ASs')..n.f..'.')end
if n.f==0 and q.f>0 then p.add(b('te⁄KXp“H.'),true)end
if n.l>=3 and(q.l or 0)<3 and not q.l3 then n.l3=1;p.add(b('ƒ]ÀEw ¡ ¯÷.'),true);B.push('fate_plant',{c=o.S(a.hero)})end
if n.h>q.h then p.add(n.h==1 and b('˝zTB]¡ Û&¡.')or b('˘eÛiNB*Xd&œs')..n.h..'.',n.h==1)end
if n.e>q.e then p.add(n.e==4 and b('tfKXjUPoO.')or n.e==3 and b('˙YfÎe.')or b('tf Y&∆ Ãÿ.'),true)end
if n.j>q.j then p.add(b('¿+S]L ı‹s')..a.EduLaw.prisonDays..b(' .'),true)elseif n.j<q.j then p.freed=A();p.add(b('˜T@^B]√Œ.'),true);if not a.Prison or a.Prison.terms<=1 or a.Prison.terms%4==0 then B.push('fate_free',{c=o.S(a.hero)})end end
if n.s>q.s and aR.p then p.add(n.s==3 and b('˜: ')..aR.p.n..'.'or n.s==2 and b('–ñ¡ÃANs')..aR.p.n..'.'or b('–†: ')..aR.p.n..'.',n.s==3)elseif n.s<q.s then p.add(b('ÏBT@Q XAw.'),true)end
if n.k>q.k then p.add(b('–†h r¡Ts')..aR.kids[n.k].n..'.',true)end
if n.n<q.n then p.add(b('˘B*XdJYS XM.'),true)end
if n.r>q.r and not q.r1 then n.r1=1;p.add(b('¿PÔV$2000^ ≈M.'),true);B.push('fate_rich',{c=o.S(a.hero)})end
if n.w>0 and q.w==0 then p.add(b('–úNPB]SK~s')..O.craftName(n.w)..'.',true)end
if n.v>q.v and not q.v1 then n.v1=1;p.add(b('ÏMwTFs')..(a.Jobs.current.posTitle or'')..'.',true)end
if n.u>q.u then p.add(b('tÔœUA ÃUs')..a.Under.rankTitle()..'.',true)end
end
for H,l in ipairs({'f1','l3','r1','v1'})do n[l]=n[l]or q[l]end
p.seen=n
end
B.add({fate_mayor={t={'˝ı‰›ÕE['},x={'ˆA≈‰JËı‘EB XYFG˙DﬂS»›“@OGƒHj MOjÍQPeW^BHzCM ˚˜ET¸,R» ˇ¡Q=WHV˚˜ET¸G˜ S^¡Ã?'},
o={{{'˙√◊ÕECY'},{mood=8,energy=-12,fame=8},{'˝APÀ =J Mı RLU.'}},{{'Ï@FA^·&UY'},{craft={16,5},stress=5},{'ˆVZPJWHjDR’G˙=YÔÁBX@Á.'}},{{'˙ '},{mood=16,stress=-10,cash=-5},{'¿EMR~AROCeˇS…—çI.'}}}},
fate_firm={t={'˜]ÀÊM'},x={'–úpY‰ÀÊŸG„»A —ÑÁJWÂQ√,L›‡HS»TSBITsÃPA¡WHBohp‡HKPı,Aœ.'},
o={{{'¿PÔKf‘√*FBi'},{craft={9,5},energy=-14,mood=8},{'¿PÔRŸÃ&REB[B *Y Ÿı“WHÈXudFËBe.'}},{{'t@FAuË@*'},{cash=-6,fame=8,mood=10},{'˜—äJA¡WŸJ…XG˘ ÃPAy =ı.'}},{{'˙ÿ”CPı iOB'},{mood=12,stress=-6},{'˙= zoRBÃXG–òT[ÀB»BOOu.'}}}},
fate_plant={t={'–¢ '},x={'–¢PÕEﬁOhRAœ ŸGÙ√‰BU‹ı «,Kp“@ı —ÑH«G˛zÌ¯ﬁo:BŒ~VH-ULK^.'},
o={{{'tNE”BHXıq $40'},{cash=-40,fame=14,mood=8},{'˜QMZh œWﬂA rHI⁄^E◊G–†ÊHIQŒh.'}},{{'tÒFA X@VI]q $25'},{cash=-25,fame=8,stress=-5},{'˘eıDH»Q@.'}},{{'ˆJ]›MZF'},{stress=6,fame=1},{'˛zÌ¯j~G„p√rR~u M+MI,w]&TR÷.'}}}},
fate_free={t={'ƒAE*Á'},x={'ˆE*p“JupBTGˆ M‹⁄BIM,^jJ¯Q∆KfsH-H ≈ÌOhBK]UY,CO z√G˘H»Bi+G˝[ ÃP?'},
o={{{'„·F NT'},{mood=10,stress=-12},{'¿PÔ›Md PÂ yGˆHE PÂK@G–¢OK ı.'}},{{'„◊ =YL MP'},{cash=10,stress=6,craft={24,3}},{'tiJKfÌÁG˜¡,BMZJ,ÈıRH.'}},{{'¿EHL◊LBirF'},{mood=18,stress=-18,energy=-8},{'˙MZXuWHKPp‡HArÀEJ.'}}}},
fate_rich={t={'˛ '},x={'ÏCPÊ‰*JK@GÙV*«Bd@J H&YA Û‘S]IG˛f z^BHzL i·, M-H…TS=o&T.'},
o={{{'˙X”L i·F'},{stress=-6,mood=6},{'–ú·FQMZXu ≈⁄WﬂÎ”.'}},{{'˝NıWÛW*q $45'},{cash=-45,mood=26,stress=-16},{'˙—Ñ¯ÈÒAypÎS-HATSGÏ»B+J.'}},{{'tiÈıq $60'},{cash=-60,fame=18,mood=14},{'˛O^+@JAyG˜ÎETLRﬂ-HB ]H.'}}}},
draft={t={'¿'},x={'ˆ=G„BHVJNBC·Fıs”hpIAA,LFÈBVXŸLBfd&GƒQTËH-HjÍR¡.'},
o={{{'–ò◊^ —ÑE (@…h¯)'},function(e)return p.serve(e,60)end},{{'˙Ÿ”hq $80'},{cash=-80,stress=8,mood=-8},{'ˆI^¡jAydz,^@UÎHEDV=B.'}},
{{'„Af∆p]'},{craft={3,6},energy=-20,stress=10,cash=8},{'˛=¯F yAKfÀ HoQTL H ÍG˝[QT OoWœ»K‹F.'}}}},
})function p.serve(e,aK)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('–ú—çI»È@ı.');return false end
local av,bF,bW=a.Jobs and a.Jobs.current,e.cash,e.rentDebt
if av then a.Jobs.quit();av.shiftsDone,av.owed,bF=0,0,e.cash end
local ai=a.noEvents;a.noEvents=true
local Z=a.Week.newLedger(e)for H=1,aK do
e.satiety=t(e.satiety,60);e.energy=t(e.energy,60);e.illness=0;e.health=t(e.health,45)Z.stopReason=nil;e.cash,e.rentDebt=t(e.cash,bF),bW
if a.Week.passNight(Z,'dorm')=='dead'then break end
end
a.noEvents=ai
if not e.alive then return''end
O.gainCraft(e,24,18);e.cash=t(e.cash,bF)+45;e.rentDebt=bW
e.stress=X((e.stress or 0)+28,0,100)local L,f='',K(100)local aN=K(100)<=25+O.craftLevel(e,24)/4
if f<=5 then e.alive=false;e.health=0;e.deathCause='violence';a.EduLaw.checkDeathBio();return b('Ï»AP€Ju.')
elseif f<=30 then e.health=t(20,e.health-30);L=b('Ù⁄Ush¯AÕ*zG')end
if av and o.S(a.hero)==av.cid then a.Jobs.current=av;e.job,e.jobTitle=av.roleId,av.posTitle..' ¬∑ '..(av.employer or'');L=L..b('–úÊH^‘√ÃBIUJG')end
e.vet={y=a.year,w=1,m=aN and 1 or 0,live=1}p.add(b('–§. ')..L,true)return b('˛@…h¯ W‹÷«L ◊∆,›ÎHE UAjG')..L..(aN and b('„ ≈…[&G')or'')..b('–ßÎohA=WrdÂAy.')
end
function p.warStart(ai)local r=ai.co
local k=#o.Countries()ai.foe=k>1 and(r+K(k-1)-1)%k+1 or nil
ai.y0=a.year
end
function p.warEnd(ai)local bg=K(100)<=55
local i={k='war',y=ai.y0 or a.year,e=a.year,a=ai.co,b=ai.foe,w=(bg or not ai.foe)and ai.co or ai.foe,why=1+(ai.y0 or 0)%#bn}
p.own[#p.own+1]=i
local e=a.person
if e and e.vet and e.vet.live then
e.vet.live=nil;e.vet.w=bg and 1 or 0
p.add(bg and b('ˆ=ÀI=:AÕEŒAyANr·ı M E.')or b('ˆ=ﬁI=G˙»B*IıhDVS]+F.'),true)
if bg and o.S(a.hero)then a.Politics.addFame(o.S(a.hero),e.vet.m==1 and 25 or 14)end
end
a.log(b('–ú'),p.eventText(i)..'.')end
local function ct()local e=a.person
a.header(b('˜'),p.standing())a.tabs({b('–ú '),b('˛^·~'),b('–òH+…I')})
local ar={}if a.filter==1 then for D=#p.life,1,-1 do local i=p.life[D];ar[#ar+1]={i[2],i[3],i[4]}end
elseif a.filter==2 then for H,i in ipairs(p.before)do ar[#ar+1]={i[1],i[2]}end
else
for H,a7 in ipairs({p.world(),p.own})do for H,i in ipairs(a7)do ar[#ar+1]={cQ(i),p.eventText(i)..'.',as(i,o.C(a.hero))and i.k~='slump'and i.k~='flu'and 1 or nil}end end
table.sort(ar,function(m,x)return tostring(m[1])>tostring(x[1])end)end
if#ar==0 then a.wrap(a.filter==2 and b('˙‡H EB*“V‹»BIUJu.')or b('tMCH.'),216,444,26)end
local bE=A()==0 and bl.pending
local m,x=a.pager(bE and 640 or 716,#ar,bE and 6 or 7)if bE then a.btn(8,700,464,64,b('˛&œ:CPÔKf'),a.go('story'))end
for l=m,x do
local h,i=208+(l-m)*71,ar[l]local bf=#tostring(i[1])>4
a.bold(16,h+2,tostring(i[1]),bf and 96 or 56,bf and 17 or 20)a.ink(bf and 116 or 78,h+2,i[3]and 6 or 2,60)local s=bf and 130 or 94
a.wrapAt(i[2],s,h,470-s,21,3)end
a.bottom(a.go('hero'))end
local function al()p.own,p.before,p.life,p.seen,p.ruin,p.freed={},{},{},{},nil,nil end
C.reg('past',{reset=al,city_mod=cM,day_step=function(e)if e.alive then cX(e)end end,extra=function()return{w=p.own,b=p.before,l=p.life,s=p.seen,r=p.ruin,f=p.freed,v=a.person and a.person.vet}end,setExtra=function(s)al()
p.own,p.before,p.life,p.seen,p.ruin,p.freed=s.w or{},s.b or{},s.l or{},s.s or{},s.r,s.f
if a.person then a.person.vet=s.v end
if p.ruin and#o.Cities()>0 then ad.refresh()end
end,screens={life=ct},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b=a.L
local o,a2,O,B,ag=a.World,a.Know,a.Hero,a.Scene,a.EduLaw
local K=B.dice
local function N(v)return b(v[1],v[2])end
local j={act='quiet',resp=15,guard=50,dig=0,total=0,served=0,terms=0,asked=-99,next=0}a.Prison=j
local function A()return a.elapsed or 0 end
function a.jailed()return(ag.prisonDays or 0)>0 end
local cf={{'quiet',{'˜ŒF ◊÷'},{'PÔ -4AKf,QI=w]&='}},
{'work',{'Ù√*FA ¯'},{'$1  ,  +,  '}},{'books',{'–ë'},{'I]L^M‘N,DPÔ -3AKf'}},
{'gym',{'˛  '},{'~LjUKIFhW’E'}},{'gang',{'˛PFhd~∆'},{' +,  -,  '}},
{'dig',{'ÚH”R'},{' ¡,   : +20 '}},}B.ext.resp=function(H,v)j.resp=X(j.resp+v,0,100);return b('–£@ÍUV')..(v>0 and'+'or'')..v..'.'end
B.ext.guard=function(H,v)j.guard=X(j.guard+v,0,100);return b('˙ ')..(v>0 and'+'or'')..v..'.'end
B.ext.days=function(H,v)if not a.jailed()then return end;ag.prisonDays=t(1,ag.prisonDays+v);return(v>0 and b('˜ +')or b('˜ '))..v..b(' .')end
local function bx(e,m,cA,ck)local J=K(100)<=30+e.stats[1]*4+O.craftLevel(e,24)/2
return B.fx(e,J and cA or ck,m)..(J and b(' ÏjHJ.')or b(' ÏXd&T.'))end
B.add({jail_first={jail=true,t={'˝'},x={'˛Pp“~u *WH^[G–®ÊFÎ,CFC ~G˜*,B^YX YrW«@O^…ÊHjKPs˚˘f«Bo^B]ÒG–òJ ÊF HBMZF?¸'},
o={{{'–õ  '},{guard=4,health=-3,resp=2},{'˘eıÀL·JB]ÒG˙È÷ ETA +.'}},{{'–†yMZFLH+ı'},{resp=10,mood=6},{'˜JwjIG–úÊHKJjQ=:pﬁ’ÍU.'}},{{'˚–ïF:Rh¸'},function(e,m)return bx(e,m,{resp=18,health=-4,guard=-6},{resp=4,health=-14,guard=-6})end}}},
jail_bread={jail=true,t={'¿'},x={'–ó’ELBe⁄ MPpIA zLBi+WHdOGˆuBH HÍBi+G–õ«pPJ.'},
o={{{'ˆP€FBX'},function(e,m)return bx(e,m,{resp=16,health=-5,guard=-8},{resp=-4,health=-16,guard=-8})end},{{'˙[FLAH≈ıRX€'},{satiety=-14,resp=6},{'˙‘NPhG„ZIÈ¡B.'}},{{'t@FQI€'},{guard=10,resp=-16},{'–•zAP€JGÙS]“pBHXB◊J^’S.'}}}},
jail_letter={jail=true,t={'¿'},x={'˝PA“LpzfË+]GtP =Y,KBE«À‹I∆ PU~ÁWZHQÿ&TV¯JYAœ:w‹w,Bep¡ h,Ay .'},
o={{{'¿P‰*FL›O”'},{stress=-14,mood=12},{'˙OÀCJ +AﬂIG¿E hÀX œAS.'}},{{'–ß*FA MP'},{resp=8,stress=-8},{'ƒ hCPÛ@JAG–ò ÀIJÕX@U.'}}}},
jail_shiv={jail=true,t={'˙'},x={'˘ıCPP€JAı MPGtA…IpHMGÏAoV¡APÔW XB YrRﬂ-HBi+ARHX.'},
o={{{'ˆF^B'},{days=7,resp=22,guard=-14},{'˝¯PW÷XL «HK@AKfGƒHB= ÃPÈ“*.'}},{{'˚˘ ¡¸'},{guard=-4,resp=2,stress=8},{'˘RPJ,L»wMZJ.'}},{{'tMZF^B['},{guard=14,resp=-26,health=-8},{'ˆyCPJAK≈ı MPG˜w¡ [‘œ.'}}}},
jail_chess={jail=true,t={'¿◊B^·&UY'},x={'„·&U ıLˇO,BËBIFA ‹Gˆ›MZJu:ÀIFQyT,ﬁIFQTG˛MjVIÿz=.'},
o={{{'–òIF NT'},function(e,m)local J=K(12)<=e.stats[4];return B.fx(e,J and{guard=16,resp=8}or{guard=8,mood=4},m)..(J and b(' –ú^ +¯H ÷G˙ i·…€,RHRE r@.')or b(' ÏﬁIJËI]G˙‡HQ¯U.'))end},{{'t[Fh'},{guard=10,mood=-4},{'˙pOG˘ dXÈT.'}},{{'˙MZFh'},{resp=5},{'ˆ MPQ’+JG˛MwAﬂIBH~Cÿ.'}}}},
jail_card={jail=true,t={'˝  '},x={'˝X[Àzz=L…«LRIœ=B¡XG„Î€B,«LQPeAK.'},
o={{{'˜ÊFLIF'},function(e,m)local J=K(2)==1;return B.fx(e,J and{resp=8,satiety=12}or{satiety=-8,stress=4},m)..(J and b(' ÏÀIJCYıKLB—äJ ¡.')or b(' ˘«jJG–•EVJ«.'))end},{{'˜”L≈'},{resp=6,stress=-4},{'˜BoBY⁄A.'}}}},
jail_riot={jail=true,t={'–ë'},x={'–òBHX] O…«G˝H-HR¡…IWH-H›“ ıKPG˙I=›N~ËAE*LBEoh.'},
o={{{'–£N‘⁄TSQIUM'},{guard=30,days=-10,resp=-8,health=-4},{'˙RA ≈Ÿ PÂ r¡ŸG–ë‹RJ^P.'}},{{'ƒPFhL [F'},{stress=8},{'˝j≈CX ÌıL Mœ.'}},{{'–ëFAPe'},{resp=28,guard=-30,days=14,health=-10},{'ÏﬁPJuG˙»d‘M@Fw&œ.'}}}},
jail_teach={jail=true,t={'–ì'},x={'˜*+BBe⁄Î«B=h ¡H:QDVO *FG˜E O  *JK≈,LQR’r@OWHAIJ.'},
o={{{'–£” SRAﬂI'},{craft={13,6},resp=10,mood=10},{'¿PÔQﬁ¡B]ÈS]G˜MZs˚˜~T^TÓ'}},{{'–ß*F Bi'},{resp=5,stress=-6},{'Ï *J NTG˛ÍBŸ∆Vÿ.'}}}},
jail_deal={jail=true,t={'¿eXÍU'},x={'–ßXA ÷EœC&HÈ¡^B[UW÷À SDV=OG˚ÏO,›Â¡Vﬂi[G˙‘G–êRMAy ŒuDHDVEOÓ'},
o={{{'˜~”h'},{cash=18,resp=20,guard=-8,stress=6},{'ˆCP[JBÌOL ı —ÑÁJı.'}},{{'˙MZFh'},{stress=4,mood=4},{'˙»QŒhG˙p.'}}}},
})B.add({jail_back={jail=true,t={'˜T@ Œu'},x={'˜*B YrKÍDVhG˚˝ŸKPJGtŸ,CI[,ﬁIJ¸G„BfA¡ ˇ¡Ap≈«.'},
o={{{'˙ÒFB*'},{resp=12,mood=4},{'ˆ^JJ ıW¡TSWMÈS].'}},{{'˙IFRŸ'},function(e,m)local J=a.Odds.hit((a.Odds.calc(35,{{k=4,w=4},{k=6,w=2}})));return B.fx(e,J and{resp=14,stress=-6}or{resp=2,satiety=-6},m)..(J and b(' tMAP€~u,LB»QŒX.')or b(' –¢PLQŒX»Aœ.'))end},{{'–õ J¯ËBf'},{stress=-4,guard=4},{'ƒ≈«ÈXuﬁ’”.'}}}},
jail_rat={jail=true,t={'˝“ –ú◊&['},x={'˝“È÷o MAP,BohjKPLBO‘S]“G˝IB+:wToLJBŸ·O.'},
o={{{'˛JFhÎY'},{satiety=-5,mood=12},{'„ OAPQ=È⁄~CS¯G˙^·&UM.'}},{{'–£” ¡”p«'},function(e,m)local J=a.Odds.hit((a.Odds.calc(25,{{k=4,w=5}})));return B.fx(e,J and{resp=16,mood=6}or{mood=2},m)..(J and b(' t*pI√*~G–ëP¡BE.')or b(' ƒŸQ=B—ä~Gˆi,ﬁ~.'))end}}},
jail_tooth={jail=true,t={'–ó'},x={'–£B[‘X ˇ¡ŸGˆIdOA OPWBSÒCU¯G–ïFDoM,KPL œFBO‰Y.'},
o={{{'ˆFhBi'},{craft={12,4},resp=12,stress=4},{'–óÀOAÎ+’G˙I=RÒ~ r].'}},{{'–¢r√@FAI·'},{guard=-6,resp=8},{'˜·JA MEGˆIÈ¡A *M.'}}}},
jail_choir={jail=true,t={'–•'},x={'˜ˇfUBIO ÷ËCIUŸG–¢TEDOWÊFK@AXˇMLQQf E« ifU.'},
o={{{'¿'},{craft={25,4},guard=8,mood=8},{'„ÀYVr€XBÃXG–†¡MWBzUı,DO.'}},{{'¿P]I‰@F'},{guard=5,stress=-4},{'ÏCPP€JKBIG˘HDVZO.'}}}},
jail_wall={jail=true,t={'˜  '},x={'ƒBÃTËH-HÀN«@O ŸG–¢+‰RQTL H ÍBX].'},o={{{'ÙIFBX]'},function(e,m)local J=a.Odds.hit((a.Odds.calc(20,{{k=4,w=6},{k=6,w=3}})));if J then j.dig=I(100,j.dig+12)end;return J and b('˚˝ OBz@¸G˝LCI[ *Oh.')or b('Ï÷o ˚M¸GˆiT,QﬁHÕXf.')end},{{'tN·FA›O'},{mood=10,stress=-4},{'ÏQfJu ⁄’HG˜JuQWPÂ…O «·.'}},{{'˜MZFQI⁄'},{guard=14,resp=-18},{'˜CrI◊hG–¢=QMZ~u Í.'}}}},
jail_cook={jail=true,t={'t@p√z'},x={'t@B¡,›[B]SG„ ŸV+ÿ…WË≈LRX= M.'},
o={{{'ˆÿFËÎ'},{craft={20,6},resp=12,satiety=18,guard=6},{'˛«ﬁJKÍBÀ«.'}},{{'–£ '},{resp=6,satiety=6},{'–ïSKJJDoY,^A.'}}}},
jail_tailor={jail=true,t={'–ú^·&UM'},x={'„·&U‘HNWBipIG˙BHoAÎ+’rLKPodı« ≈MÁ.'},
o={{{'–†yÿ” Ô'},{craft={2,5},guard=16},{'„BirQKGˆPÔVZÕ.'}},{{'ƒ”AR~Ÿ X'},{resp=18,guard=-6,mood=10},{'–òH^¡ ¡WY[A…G˝B*JBJF.'}}}},
jail_snow={jail=true,t={'˛'},x={'„ﬁKJ XG˛]…f«,»√d&,QIU…¡OB&⁄Ay.'},
o={{{'Ù√*FAQ÷Ÿ'},{health=4,guard=6,stress=-8},{'–†«AUJWHQU ≈«.'}},{{'˜z”^·&UM'},{resp=12,guard=-4,mood=8},{'ÏœR÷G˙fT Û]G˙BÈ÷BirF.'}}}},
jail_judge={jail=true,t={'˜-'},x={'˘ÔBeBdB¡GÚ]+WHBp…fœ,LﬁoAPııÎŸ.'},
o={{{'–£N”pjE«CI@'},{craft={14,8},resp=-2},{'˙‘IAœKXK@AﬂIL^¡AD¡ +Q«G˛A.'}},{{'–£NE” B'},{resp=14,mood=8},{'¿+S]+JË…FıRXG˙X@FQ»B*.'}}}},
jail_boots={jail=true,t={'˜'},x={'–ßXj÷o^AıLQÿOBG–•E,R◊dÂLH+G˜i^DA.'},
o={{{'–ëEFhpD'},function(e,m)return bx(e,m,{resp=14,health=-3,mood=8},{health=-9,resp=4})end},{{'¿eX” r'},{resp=8},{'ÏI XBKPTSG˙AQ.'}}}},
jail_doctor={jail=true,t={'–ë'},x={'˛HjÿLw“G˚–ñX ÊF?¸ –¢ NﬁNULQT^ rŸ.'},
o={{{'˝Fjeo&T'},function(e,m)local J=a.Odds.hit((a.Odds.calc(30,{{k=5,w=5}})));return B.fx(e,J and{health=10,stress=-12}or{guard=-5,stress=3},m)..(J and b(' ˘ej r«G¿E÷ ŒJA JT.')or b(' ˚˝œ& ÃI&∆,C ¸WZwH.'))end},{{'ti Bd&∆Á'},{craft={12,6},guard=10},{'˙^‰AydH@FL i·F.'}}}},
jail_paint={jail=true,t={'¿'},x={'˙IUﬁo^+@F»NRQUıG˙Us˚I@Ó'},o={{{'„+@F'},{guard=12,mood=6},{'˘ÿBMZ~WHR÷G˜@»›U~u.'}},{{'ˆF z√AP¡'},{satiety=16,resp=6},{'–†@JAOEG˘ÀœÎz◊∆.'}}}},
jail_bird={jail=true,t={'¿◊¯AÎ+’r'},x={'ˆÎpO~ ÌMLDViO^◊À÷Gˆh ı‹dzOp»¡ i·.'},
o={{{'ÏN” PÂQTCIﬂT'},{mood=14,resp=6},{'–£O~Gˆ HAPDHDV≈Ìh.'}},{{'ƒUFWŒQT'},function(e,m)j.dig=I(100,j.dig+10);return B.fx(e,{mood=4},m)..b(' ¿◊¯RMZ~wEG˙ÿXuB*F Hœ.')end}}},
})local bm={'jail_bread','jail_letter','jail_shiv','jail_chess','jail_card','jail_riot','jail_teach','jail_deal','jail_rat','jail_tooth','jail_choir','jail_wall','jail_cook','jail_tailor','jail_snow','jail_judge','jail_boots','jail_doctor','jail_paint','jail_bird'}
function j.has(c)local w=o.Cities()[c]return w and not w.ghost and(o.Countries()[w.country].cap==c or w.class>=3 and a.roll(c,611,3)==1)or false
end
function j.town(c)if not c or j.has(c)then return c end
local s,h=o.xy(o.cityHex(c));local aU,bp
for l,w in ipairs(o.Cities())do if w.country==o.Cities()[c].country and j.has(l)then local m,x=o.xy(o.cityHex(l));local G=(m-s)^2+(x-h)^2;if not bp or G<bp then aU,bp=l,G end end end
return aU or c
end
function j.enter(aK)local c=o.S(a.hero)local aQ=aK>7 and j.town(c)or c
j.from=nil
if aQ and aQ~=c then
j.from=c
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(aQ);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()a2.onArrive(aQ);if a.Store.swapActiveTown then a.Store.swapActiveTown(aQ)end
a.log(b('˜'),b('ˆAœÕEVıDOG–≠*,AAS⁄B r¡Y,AyÈÂJAÕE ')..o.title(o.Cities()[aQ])..'.')end
j.act,j.resp,j.guard,j.dig,j.total,j.served='quiet',15+I(25,(a.Under and a.Under.rank or 0)*10),50,0,aK,0
j.terms,j.asked,j.next=j.terms+1,-99,A()+8+K(4)B.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local d=a.Politics
if d then
for c,u in pairs(d.fame)do d.fame[c]=u<0 and u or ab(u*0.45)end
if a.Mayor then a.Mayor.fall(b('¿+S]ANAB:Àd&œDV—ç.'))end
end
for H,r in ipairs(a2.contacts)do r.trust=t(5,ab((r.trust or 14)*0.75))end
if j.terms<=2 then B.push(j.terms==2 and'jail_back'or'jail_first',{})else j.next=A()+3 end
end
function j.parole()local e=a.person
if j.served*2<j.total then return false,b('¿E” iT,›ŒRX€BEM.')end
if A()-j.asked<14 then return false,b('˝ÁBIOh‘AKDeJ.')end
return C.tx(function()j.asked=A()local cm=X(j.guard-10+e.stats[5]*2+ab(O.craftLevel(e,14)/3)-j.terms*8,3,92)if K(100)<=cm then
ag.prisonDays=1
a.err=b('˝ÁB~~u:pIÀB]√∆.')else a.err=b('˝Á›MZ~GtiÌı‘√*L ÷E›TœUBQIT.')end
return true
end)end
function j.escape()local e=a.person
return C.tx(function()local J=K(100)<=45+e.stats[2]*3+ab(O.craftLevel(e,24)/4)if J then
local an=ag.prisonDays
ag.prisonDays=0
local c=o.S(a.hero)or 1
ag.openCase(c,b('¿'),200,I(120,an+40),10)
if a.Past then a.Past.add(b('tL ıG–¢PAyLˇA‡HBI⁄.'),true)end
a.err=b('Ï^AzGƒKhFK⁄ œCPÊ IU¯.')
a.screen=o.S(a.hero)and'place'or'map'else
j.dig=20;j.guard=t(0,j.guard-30)ag.prisonDays=I(160,ag.prisonDays+25);j.total=j.total+25;e.health=t(8,e.health-10)a.err=b('¿  . ˜ +25 .')
end
return true
end)end
local function aW(e)if not a.jailed()then
if j.from and j.total>0 then local k=8;e.cash=e.cash+k;a.err=b('ÏB]√∆GÏAÕEV')..o.title(o.city(a.hero))..b(',^wEwiÀ[J $8.');a.log(b('–¢ı'),a.err);j.from=nil end
return
end
j.served=j.served+1
local m=j.act
local function aP(k)e.stress=X((e.stress or 0)+k,0,100)end
if m=='quiet'then aP(-4);if j.served%3==0 then j.guard=I(100,j.guard+1)end
elseif m=='work'then e.cash=e.cash+1;aP(-1);j.guard=I(100,j.guard+1);if j.served%4==0 then O.gainCraft(e,3,1)end
elseif m=='books'then aP(-3);if j.served%3==0 then O.gainCraft(e,j.served%2==0 and 14 or 13,1)end
elseif m=='gym'then aP(-2);O.heal(e,1);if j.served%4==0 then O.gainCraft(e,24,1)end;a.Odds.grow(1,3)elseif m=='gang'then
j.resp=I(100,j.resp+1);if j.served%2==0 then j.guard=t(0,j.guard-1)end
if j.served%5==0 then O.gainCraft(e,24,1)end
elseif m=='dig'then
j.dig=I(100,j.dig+4+ab(e.stats[1]/4));aP(1)if K(100)<=(j.guard<35 and 5 or 3)then
ag.prisonDays=I(160,ag.prisonDays+20);j.total=j.total+20;j.dig,j.guard,j.act=0,t(0,j.guard-25),'quiet'
a.log(b('–¢ı'),b('–õ . ˜ +20 .'))end
end
if j.resp<12 and K(12)==1 then e.health=t(8,e.health-6);aP(6);a.log(b('–¢ı'),b('˘ıQHIJQŒXLRŸ.'))end
if A()>=j.next and ag.prisonDays>2 and not B.q[1]then
j.told=j.told or{}local an={};for D,f in ipairs(bm)do if not j.told[D]then an[#an+1]=D end end
if#an==0 then j.told={};for D=1,#bm do an[D]=D end end
local D=an[K(#an)];local l=bm[D]
if B.push(l,{})then j.told[D]=1;j.last=l;j.next=A()+7+K(6)end
end
end
local function cr()local e=a.person
if not a.jailed()then a.screen=o.S(a.hero)and'place'or'map';return end
local G=ag.prisonDays
a.header(b('–¢ı‹ÕE[ ')..o.title(o.city(a.hero)),b('ÿXu ')..G..b(' .  ')..t(j.total,G+j.served)..(j.terms>1 and b('qBEP ')..j.terms or''))
a.bar(70,b('–ó'),e.health,100)a.bar(102,b('˘'),e.stress or 0,100)a.bar(134,b('–£'),j.resp,100)a.bar(166,b('˙'),j.guard,100)a.bold(16,202,b('–ßpÒKU'),448,19)
for D,m in ipairs(cf)do
local h=230+(D-1)*60
local b4=j.act==m[1]a.card(8,h,464,55,function()C.tx(function()j.act=m[1]end)end)if b4 then a.box(11,h+3,458,49);a.box(12,h+4,456,47)end
a.bold(20,h+5,(b4 and'‚óè 'or'')..N(m[2])..(m[1]=='dig'and j.dig>0 and' ¬∑ '..j.dig..'%'or''),440,19)
a.text(20,h+30,N(m[3]),440,16)end
a.btn(8,598,228,56,b('¿E”Kf'),function()a.Week.advanceTurn(1)end)a.btn(244,598,228,56,G>7 and b('˘')or b('˛Î¯BEM'),function()a.Week.advanceTurn(I(7,G))end)
if j.dig>=100 then a.btn(8,660,228,56,b('–ë!'),function()a.confirm(b('–ëFBSÒı?'),b('–ïJR‹ı,BEÀINO^ 25K⁄G–ïJj¡Ã,AydLMFA‡HBI⁄.'),j.escape,b('–ë'))end)
else a.btn(8,660,228,56,b('¿E”wET'),function()local J,V=j.parole();if not J then a.err=V end end)end
a.btn(244,660,228,56,b('–úı'),a.go('menu'))a.text(16,728,b('„AzK~LdÂAyG˜iFpEO…—ç+ı'),448,17)
a.text(16,750,b('B^ +Õ[.'),448,17)end
local function al()j.from=nil;j.act,j.resp,j.guard,j.dig,j.total,j.served,j.terms,j.asked,j.next,j.last='quiet',15,50,0,0,0,0,-99,0,nil end
C.reg('prison',{
reset=al,day_step=aW,extra=function()return{a=j.act,r=j.resp,g=j.guard,d=j.dig,t=j.total,s=j.served,n=j.terms,k=j.asked,x=j.next,l=j.last,f=j.from}end,setExtra=function(s)al();j.from=s.f;j.act,j.resp,j.guard,j.dig,j.total,j.served,j.terms,j.asked,j.next,j.last=s.a or'quiet',s.r or 15,s.g or 50,s.d or 0,s.t or 0,s.s or 0,s.n or 0,s.k or-99,s.x or 0,s.l end,
screens={prison=cr},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,a2,O,B,y=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local K=B.dice
local function N(v)return b(v[1],v[2])end
local function A()return a.elapsed or 0 end
local g={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=g
local aS={{'care',{'–ë¯'},0.24,{3,22},3,'care'},{'edu',{'–®  '},0.20,{1,2},2,nil},
{'safe',{'tJ¯,R∆'},0.18,{4,11},2,'safe'},{'clean',{'ˆ[Lj√M'},0.16,{16,17,18},2,'clean'},{'road',{'˛'},0.10,nil,1,'road'},{'social',{'tLÈı'},0.12,{23},3,nil},
}g.LINES=aS
function g.level(c,ay)local x=g.budget[c];return x and x[ay]or 100 end
local function bu(w,Q)if not Q[4]or Q[1]=='social'then return true end
for H,l in ipairs(Q[4])do local P=w.services[l];if P and P.count>0 then return true end end
return false
end
function g.cost(c,Q,S)local w=o.Cities()[c]if not bu(w,Q)then return 0 end
local aB,k=0,0
for H,l in ipairs(Q[4]or{})do if w.services[l]then k=k+1;aB=aB+a.Works.loss(c,l)end end
return _(y.potential(c)*0.92*Q[3]*(S or g.level(c,Q[1]))/100*(k>0 and 1-0.8*aB/k or 1))
end
function g.spending(c)local k=0;for H,Q in ipairs(aS)do k=k+g.cost(c,Q)end;return k+(g.debt>0 and y.mayorCid==c and 24 or 0)end
function g.change(c,ay,G)if y.mayorCid~=c then return false end
local cd=g.level(c,ay)local S=X(cd+G,0,150)
if S==cd then return false end
return C.tx(function()g.budget[c]=g.budget[c]or{}g.budget[c][ay]=S~=100 and S or nil
if G<0 then y.changeApproval(c,-2)end
ad.refresh();a.Town.touch()if S==0 then a.log(b('–ú—ç'),b('–§=E@UQÿTzTs')..ay..'.')end
return true
end)end
function g.mood(c)local k,w=0,o.Cities()[c]for H,Q in ipairs(aS)do
if bu(w,Q)then k=k+Q[5]*(g.level(c,Q[1])-100)/100
elseif Q[1]=='care'or Q[1]=='edu'then k=k-0.5 end
end
return k+a.Works.mood(c)end
local function cn(w,G)
local x=g.budget[w.id or 0]if not x or w.ghost then return end
for H,Q in ipairs(aS)do
local S=x[Q[1]]if S then
local u=Q[6]if u then G[u]=X((G[u]or 5)+_((S-100)/25*(u=='care'and 0.9 or 0.7)),0,10)end
if S<50 and Q[4]then for H,l in ipairs(Q[4])do local P=w.services[l];if P then ad.setOpen(w,l,S==0 and 0 or math.ceil(P.open/2))end end end
end
end
end
function g.deposit(c)return 50+(o.Cities()[c].class or 1)*35 end
function g.checks(c)local e=a.person
local bA=a.Past and a.Past.hero(e)or 0
local aH=bA>0 and 35 or 45
local co=not(e.traits and e.traits.record)or A()-(a.Past and a.Past.freed or 0)>=1095
return{{b('Ãÿ Y'),(e.edu or 1)>=2},{b(' ')..y.getFame(c)..b('  ')..aH,y.getFame(c)>=aH},{b('S[B*')..(bA>0 and b(' (EıA∆»DT)')or''),bA>0 or(e.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('Û¡ÃA‡HÕEŒ'),e.housing~='none'and e.homeCid==c},{b('OBiNpReUV3Õ['),co},{b('OK~ABŒ'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(g.deposit(c)),e.cash>=g.deposit(c)},}end
function g.nominate(c)for H,r in ipairs(g.checks(c))do if not r[2]then return false,b('˘À⁄TjXs')..r[1]..'.'end end
if y.mayorCid>0 then return false,b('ˆ  —ç.')end
if A()-y.lastRunDay<182 then return false,b('˜eıˇÀ√“ PÂ ')..(182-A()+y.lastRunDay)..b(' .')end
return C.tx(function()local e=a.person
e.cash=e.cash-g.deposit(c)y.lastRunDay=A()g.camp={cid=c,day=A()+28,pts=0,deb=A()+12}
a.log(b('ˆ'),b('Ï M[A…—ç“GÚX@UVPÂ 4DeJ,BPU ')..ad.mayor(o.Cities()[c])..'.')return true
end)end
B.ext.appr=function(H,v)local r=y.mayorCid;if r>0 then y.changeApproval(r,v);return b('˙’rUV')..(v>0 and'+'or'')..v..'%.'end end
B.ext.treas=function(H,v)local r=y.mayorCid;if r>0 then y.ensureCityGov(r);y.treasury[r]=y.treasury[r]+v;return b('˝ ')..(v>0 and'+$'or'-$')..math.abs(v)..'.'end end
B.ext.susp=function(H,v)g.susp=X(g.susp+v,0,100);return v>0 and b('˙‡H ij=F.')or nil end
B.ext.votes=function(H,v)if g.camp then g.camp.pts=g.camp.pts+v;return b('–ì ')..(v>0 and'+'or'')..v..'.'end end
B.add({debate={t={'˛'},x={'ƒRX,ACP] AZ&ˇ¯G˜PUjOhLÕ]+s˚–ê HÀ,BNfT,BŒ~JKÕE[?¸ ƒR]I‰@OhËA.'},
o={{{'„@F ¯—Ñ“'},function(e,m)local J=K(12)<=e.stats[4];return B.fx(e,{votes=J and 8 or-3,stress=5},m)..(J and b(' ˆZ&ˇ¯›XÛJB¯.')or b(' „ rF ¯—ÑVH-H €.'))end},
{{'¿'},function(e,m)local J=K(12)<=e.stats[5];return B.fx(e,{votes=J and 9 or-4},m)..(J and b(' ˜hKÍBPUGtHRz.')or b(' –®ŸRÒJd@&T.'))end},
{{'¿+UF B*E'},{votes=4,fame=-3,stress=8},{'˙ÈUAA›OGƒQÿhw]fQ√Á.'}},{{'–†yMZFQA⁄'},function(e,m)local bZ=a.Past and a.Past.hero(e)or 0;return B.fx(e,{votes=bZ>0 and 11 or e.vet and-5 or-6},m)..(bZ>0 and b(' ƒAÿ.')or e.vet and b(' ˙ﬁITA⁄BFDV÷.')or b(' ˜EJWŒÀBÛJGÏX»XY.'))end}}},
m_bribe={t={'˝'},x={'t‰ @JALQ=Lp@O^BHVYPGˆD¡ $120LBO^ iN,AÎHE iNBHo MK@.'},
o={{{'ˆ'},{cash=120,susp=28,treas=-70},{'–úNRNEG˙G„PT.'}},{{'ˆP€FÈBO'},{appr=7,stress=4},{'t‰BMZWH‡HdJ —ÑHI—ÑG˜OJpJ.'}},{{'˙[FA M€'},{treas=120,appr=3,susp=4},{'–ëÌPwSLMWM‡H^@FG„@ ˚EﬂÓ'}}}},
m_nurse={t={'–ë '},x={'–úe¡N“ÈJRQ=dÂË+M,B PiÁG–≠H ÍWﬂË+G¿EhÈŸLÔ H~.'},
o={{{'˛F $60L M∆'},{treas=-60,appr=8},{'ˆQÿJ PiG–ßd›J∆.'}},{{'tˇFËAÊ⁄'},{appr=-3,stress=4},{'˙UpJAœQˇUG˜KH.'}},{{'–£]JFp‰ˇ¯'},{appr=-12,treas=15},{'–ßPÂDeıAd&U¯»YdXK~FjY.'}}}},
m_smoke={t={'–ß¡ '},x={'–ë&¡j ƒrBOBPGƒ]K¡ rF^XSLRX€K‹G˛rHjÍBoAÈ¡TLBi+^ y.'},
o={{{'ƒÿ”B*” —Ñ&“'},{appr=9,treas=-30},{'˜⁄RzG˛rH HÍ.'}},{{'ˆFBp][ $80A M€'},{treas=80,appr=-5},{'–¢P‡H^@Oh ˚—çYXﬂ«B√Ó'}},{{'˝”A…X'},{treas=-12,appr=-1,mood=4},{'–úXÎ‰XudNrWﬂK.'}}}},
m_dogs={t={'˜ '},x={'˜*pÒ~ “TGtX=ÕE[ rO ¡jIF,K≈ÌRX=ÎoLK~AL=.'},
o={{{'tNE”Èıq $40 M∆'},{treas=-40,appr=6},{'˛rHE^=‰J fˇ€WYHIRUARL=.'}},{{'Ù[FRK]I'},{appr=4,energy=-8},{'˙€ÀAJBGˆrfTG˙= *»B‰*O.'}},{{'˘ﬂS»K~F'},{appr=-4},{'ˆB* ÃPANr·OAyj…—ç+ M‘TS.'}}}},
m_press={t={'–ñ'},x={'–úX’ r¡BI@O,BY&YBHÔ —Ñ*LRﬂQR÷^AœS ÃNG˝I[^SH.'},
o={{{'tMZFABO'},function(e,m)return B.fx(e,g.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(g.susp>20 and b(' ˙^¡AD J⁄.')or b(' ˜*FÀ~BŸTL NTGˆRPJ.'))end},{{'ˆ'},{appr=-6,stress=4},{'„ZI —Ñ*d^CP]RX.'}},{{'¿eX” wTF'},{susp=8,treas=-15},{'˙B~hG–òB*CFpOT Í.'}}}},
m_evict={t={'˛^BT'},x={'tıjJ¯^’B⁄NwWVÛ¡B*≈B IıG¿ERWIHjVrOh.'},
o={{{'¿ENjJ¯AQ÷'},{treas=-35,appr=8},{'–£J¯À~Ë+@LB‹ËI@AÕEŒ.'}},{{'¿PÊJF ¡ œWﬂdX'},{treas=-20,appr=4},{'–ìI ~^CPe⁄Bf.'}},{{'˜'},{appr=-10,treas=20},{'–£J¯C‹Gt»Rﬂ-H ÷dNE.'}}}},
m_party={t={'˜HJ∆ÕF'},x={'–úUNpeO^ yGÚ],Q rOWYKFKfG–ïˇ¡Õ],Q ıo “ŸLDVıo r‰.'},
o={{{'tÂ◊^ rŸ'},{treas=90,energy=-10,mood=8},{'˙R‹d◊TLdB·NJG˛fÈJACU¯.'}},{{'tMZFd&U¯L '},{treas=50,appr=6},{'˙ NTjA G–≠HRiX.'}},{{'¿IL r‰'},{treas=-20,appr=2},{'˙BB›“Á ~ZÁGˆTWHQ.'}}}},
})local aT={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function g.fall(b2)g.camp=nil
if y.mayorCid<=0 then return end
y.mayorCid=0;y.lastRunDay=A()a.person.jobTitle=nil
y.lastActionMsg=b2
g.susp,g.took,g.terms,g.debt=0,0,0,0
a.log(b('˙'),b2)end
function g.onCase(bT,aK)if g.camp then
g.camp=nil
a.log(b('ˆ'),b('ˆyBÒJBÀ√EL-ZjSXTSK~.'))end
local c=y.mayorCid
if c<=0 then return end
y.changeApproval(c,-25)a.log(b('˜'),b('–ìO:^…—çIpJKXW')..a.lower(bT)..b('G˙’rUV-25%.'))if aK>=21 or y.approval[c]<35 then g.fall(b('˜OBÒAyBwTNwB[s')..a.lower(bT)..'.')end
end
function g.reelect(e,c)local H,H,a3=y.ensureCityGov(c)local aB=X(_(a3*0.82+8-g.susp/4)+K(9)-5,5,92)g.terms=g.terms+1
if g.terms>=3 then g.fall(b('–¢+BEMRZ:RpY€d&œ»&GÚEd~S[+Ay.'));return end
if aB>=51 then
y.termWeeksLeft=52
a.log(b('ˆ'),b('ˆyCPIJs')..aB..'%.')if a.Past then a.Past.add(b('¿PIUV—çEs')..aB..'%.')end
else g.fall(b('˜EQYf,À√“ﬁI∆s')..aB..'%.')end
end
local function aW(e,Z)local r=g.camp
if not r then return end
if A()>=r.deb and not r.done and o.S(a.hero)==r.cid then r.done=1;B.push('debate',{c=r.cid})end
if A()>=r.day then
g.camp=nil
y.campPts=r.pts
if o.S(a.hero)~=r.cid then y.lastActionMsg=b('ˆyDVXAÕEŒAKfÀ√E:Ay»LIJ.');a.log(b('ˆ'),y.lastActionMsg)
else y.runForMayor(r.cid,true)end
y.campPts=nil
if Z then Z.stopReason=y.lastActionMsg end
end
end
function g.week(e,c,Z)local k=g.mood(c)if y.approval[c]>65 then k=k-1 end
if o.S(a.hero)~=c then g.away=g.away+1;if g.away>=2 then k=k-4 end else g.away=0 end
if g.debt>0 then g.debt=t(0,g.debt-21)end
g.susp=t(0,g.susp-1)if g.susp>8 and K(100)<=g.susp/4 then
a.EduLaw.openCase(c,b('ˆ'),120+g.took*2,45,7)if Z then Z.stopReason=b('–†^~BeAHG„=fB.')end
g.susp=0
return 0
end
if A()>=g.next and o.S(a.hero)==c and y.mayorCid==c then
local l=aT[K(#aT)]if l~=g.last and B.push(l,{c=c})then g.last=l;g.next=A()+12+K(12)end
end
return k
end
local function cu()local c=y.mayorCid
local e=a.person
if c<=0 or o.S(a.hero)~=c then a.screen='politics';return end
local w=o.Cities()[c]local cT,a0,a3=y.ensureCityGov(c)local cL,cR,ba=y.cityBudgetNumbers(c)local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('˜y»&.')end end end
a.header(b('–ú—ç: ')..o.title(w),b(' ')..a.dollars(a0)..(ba>=0 and' +'or' ')..ba..b('/eqQ’rUV')..a3..'%')a.tabs({b('–ëı'),b('˜'),b('˛'),b('–ì')})
if a.filter==1 then
local h=206
for H,Q in ipairs(aS)do
local S,cx=g.level(c,Q[1]),bu(w,Q)a.bold(14,h+4,N(Q[2]),226,19)if cx then
for l=1,6 do local s=14+(l-1)*26;if S>=l*25 then a.ink(s,h+33,22,12)else a.box(s,h+33,22,12)end end
a.text(176,h+29,S..'%',64,18)
a.bold(240,h+16,'$'..g.cost(c,Q),74,20,true)a.btn(318,h+4,74,48,'-',ae(function()return g.change(c,Q[1],-25)end))a.btn(398,h+4,74,48,'+',ae(function()return g.change(c,Q[1],25)end))else
a.text(14,h+30,b('ÕEŒDOWı ÂËBe'),296,16)
a.btn(318,h+4,154,48,b('tNE”'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,b('˘ ')..cT..'%',226,20)a.btn(244,h+4,110,48,'-2%',ae(function()return y.adjustTax(c,-2)end))a.btn(362,h+4,110,48,'+2%',ae(function()return y.adjustTax(c,2)end))
h=h+60
a.text(14,h,b(' $')..cL..b('q‘÷ $')..cR..b(' ¬∑  ')..(ba>=0 and'+'or'')..ba..b('  ı'),452,18)local bD=g.mood(c)a.wrap(b('„NEU›dıOs')..(bD==0 and'0'or(bD>0 and'+'or'')..string.format('%.1f',bD))..b('%ADeıG˘V50%RX=jrŒUp“@Oh,È 0%p“@ıhA.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local aG,m,x=a.Town.menu(c,0,7,606)local ca=a.Town.site(c)for f=m,x do
local V=aG[f]local n=V[1]local P=type(n)=='number'and(w.services[n]or w.business[n])local a5,bh=0,nil
for H,q in pairs(a.Town.own[c]or{})do if q.k=='m'and q.s==tostring(n)then if q.w then bh=I(bh or 99,q.w)else a5=a5+1 end end end
local b_=n=='park'and a5+((w.class or 1)>=2 and not(a.Works.gone[c]or{})['park:1']and 1 or 0)or t(P and P.open or 0,a5)a.bold(14,h+3,N(V[2]),300,19)a.text(14,h+28,(bh and(b('NEoh,De&s')..bh)or(b_>0 and b(': ')..b_ or b('')))..' ¬∑ '..N(V[5]),316,16)
local aq=ca and a.Works.plan(c,ca,'build',tostring(n),'city')a.btn(336,h+2,136,48,aq and a.dollars(a.Works.usual(c,aq))or b(' '),function()if aq then a.Works.tender(aq)else a.err=b('˜]√T JAÕEŒ»QÿXusH-H^’B⁄N.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,b('¿~:BTWri'),function()a.Town.show(c)end)a.btn(244,664,228,56,b('ˆ '),function()a.Town.cid=c;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('˙'),a3,100)a.text(16,246,b('˛À√EDe&s')..y.termWeeksLeft..b('q X@V$')..y.mayorSalary()..b('/eqBE ')..(g.terms+1)..b('  3'),448,17)
local h=276
local function x(cE,aE)a.btn(8,h,464,54,cE,aE);h=h+60 end
x(b('¿  ¬∑ 3  ¬∑  +4'),ae(function()if A()-g.meet<7 then return false,b('¿+¡∆Kf‘ADeı.')end
if not a.Week.spend(180)then return false,a.err end
return C.tx(function()g.meet=A();y.changeApproval(c,4);O.gainCraft(e,16,2);e.stress=I(100,(e.stress or 0)+5);a.err=b('˜E XW+¯FAﬁuLQ=d~S[TF.');return true end)
end))x(b('¿E”KfjBHJ¯q 2 '),ae(function()if A()-g.grant<90 then return false,b('¿E” iT‘A +…h¯G–ïˇ¡ ')..(90-A()+g.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()g.grant=A()local J=K(100)<=35+ab(O.craftLevel(e,16)/2)+e.stats[5]*2
local k=120+(w.class or 1)*110
if J then y.treasury[c]=a0+k;a.err=b('˜HJ¯K~ ')..a.dollars(k)..'.'else a.err=b('˜HJ¯›O~s˚˛PouÓ')end
return true
end)end))x(g.debt>0 and b('ÚEYp¡:QÿXu ')..a.dollars(g.debt)or b('ˆFÕEYp¡ $600'),ae(function()if g.debt>0 then return false,b('–ìyohR $24ADeı.')end
return C.tx(function()g.debt=690;y.treasury[c]=a0+600;a.err=b('˝=R⁄=GˆIR $24ADeı.');return true end)end))x(b('ˆFL M∆BV$60'),function()
a.confirm(b('ƒN” ≈ŸA M€?'),b('˛fA, r iO^◊BeG–¢[B,›ÿMLwRHI…h¯ ı.'),ae(function()
if a0<60 then return false,b('˝=Cÿ.')end
return C.tx(function()y.treasury[c]=a0-60;e.cash=e.cash+60;g.took=g.took+60;g.susp=I(100,g.susp+22);a.err=b('˘HDVZOG˝Oh.');return true end)
end),b('ˆ'))end)x(b('–£◊A›ÿŸ'),function()a.confirm(b('–£◊BRÿ…—çI?'),b('˜eıˇÀ√“DVIVﬂ PÂRS[.'),function()C.tx(function()g.fall(b('ÏjJA›ÿŸBÁ.'))end);a.screen='politics'end,b('–£'))
end)if y.lastActionMsg then h=a.wrap(y.lastActionMsg,h+6,444,22,3)end
a.wrap(b('˙’rUDV22%LJ M=DV-$300:BOBUOAyG˛DeJAVSE[ HÍBHÕX.'),t(h+6,660),444,21,3)
else
local G=w.d
local h=212
local function bd(k,v)a.bold(16,h,k,170,19);for l=1,10 do local s=190+(l-1)*22;if l<=v then a.ink(s,h+4,18,14)else a.box(s,h+4,18,14)end end;a.bold(416,h,tostring(v),50,20,true);h=h+36 end
bd(b('–ú¯'),G.care);bd(b('–ß'),G.clean);bd(b('¿'),G.safe);bd(b('˛'),G.road)
h=h+6
local function aZ(m,x)a.text(16,h,m,270,18);a.bold(280,h,tostring(x),186,19,true);h=h+30 end
aZ(b('–ñ'),a.num(G.pop));aZ(b('–òˇ '),a.num(G.seek));aZ(b('–ë'),a.num(G.poor));aZ(b('¿'),a.num(w.firms))
aZ(b('–†XuLjPXpÕ'),a.num(G.births)..' / '..a.num(G.deaths))local z,aa=a.Past.ruinText(c)if z then h=a.wrap(b('ÚEAÿ=J@Ohs')..z..'.',h+4,444,22,2)end
a.btn(8,648,228,60,b('¿~ÕE['),function()a.Town.show(c)end)
a.btn(244,648,228,60,b('t=B]M'),function()a.Town.cid=c;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last={},nil,0,0,0,0,-99,-99,0,0,nil end
C.reg('mayor',{reset=al,day_step=aW,city_mod=cn,extra=function()return{b=g.budget,c=g.camp,s=g.susp,t=g.took,n=g.terms,x=g.next,m=g.meet,g=g.grant,d=g.debt,a=g.away,l=g.last}end,setExtra=function(s)al()g.budget,g.camp,g.susp,g.took,g.terms,g.next,g.meet,g.grant,g.debt,g.away,g.last=s.b or{},s.c,s.s or 0,s.t or 0,s.n or 0,s.x or 0,s.m or-99,s.g or-99,s.d or 0,s.a or 0,s.l
if next(g.budget)and#o.Cities()>0 then ad.refresh()end
end,deal_cards=function(au)if g.camp then au[#au+1]={b('Ï√“…—çI PÂ ')..t(0,g.camp.day-A())..b('KG¬∑pAy ')..y.pollSupport(g.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cu},})
end
do
local a=C.V
local ab,I,t,_,X=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local b,R=a.L,a.roll
local o,ad,bj,T,aJ,y,g,af,B=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function N(v)return b(v[1],v[2])end
local function A()return a.elapsed or 0 end
local K=B.dice
local d={}a.Power=d
local function al()d.st,d.dirt,d.honor,d.next,d.know,d.fell,d.no,d.app,d.perm,d.deny,d.trail,d.deal,d.pick,d.ch,d.sack,d.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
al()function d.epoch(c)return c and d.fell[c]or 0 end
function d.law(c)return R(o.Cities()[c].country or 1,971,10)end
function d.takes(c)local w=o.Cities()[c]if not w or w.ghost or y.mayorCid==c then return false end
local aY,a_=d.law(c),w.d and w.d.safe or 5
if aY>=8 or a_>=9 then return false end
return R(c*61+d.epoch(c),972,60)+(8-aY)*5+(8-a_)*3>=44
end
local ch={{''},{' '},{''}}function d.lawWord(c)local k=d.law(c);return N(ch[k<=3 and 1 or k<=7 and 2 or 3])end
local function b5(c,ah)local k=5+d.law(c)*3+(o.Cities()[c].d.safe or 5);return X(ah and ab(k/2)or k,3,45)end
d.risk=b5
local function cJ(c,D)local cG=aJ.razeMan(T.plan(c)[D])return _((o.Cities()[c].class or 1)*18+cG*2*aJ.wage(c)*0.35+aJ.anger(c,D)*7)
end
function d.price(c,f)local w=o.Cities()[c]local r=w.class or 1
local k=f.k=='chief'and 30+r*25 or f.k=='roof'and 40+r*40 or f.k=='plot'and cJ(c,f.i)or f.k=='case'and _(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(w.class or 1)*30)*(f.f==4 and 2 or 1)+t(0,60-d.chance(c,f.f,f.b,f.d))*2
return t(20,_(k/5)*5)end
function d.take(c,D,cH)local q=T.plan(c)[D]local z={k='lot',c=cH}if q.t=='obj'then z.b,z.bk='bld',q.k
elseif q.t=='park'or q.t=='church'or q.t=='bank'or q.t=='club'then z.b,z.bk='bld',q.t
elseif q.t=='own'and q.o.k=='m'then z.b,z.bk='bld',tonumber(q.o.s)or q.o.s
elseif q.t=='own'and q.o.k=='clear'then z.b=nil
elseif q.t=='free'then z.b=nil
elseif T.LAND[q.t]then z.b=q.t
else return false end
aJ.drop(c,q)T.own[c]=T.own[c]or{}T.own[c][D]=z
T.touch();ad.refresh()return true
end
function d.forSale(q)
return q.t=='obj'and ad.private(q.k)end
function d.unseat(c)d.fell[c]=(d.fell[c]or 0)+1;d.no[c]=nil;if d.app and d.app.c==c then d.app=nil end end
function d.canAsk(c,D)local q=T.plan(c)[D]if y.mayorCid==c then return false end
return q.t=='obj'and not(q.k>=5 and q.k<=8 or q.k==14)or q.t=='park'or q.t=='church'or q.t=='own'and q.o.k=='m'and not q.o.w
end
function d.buyPrice(c,D)local q=T.plan(c)[D]local w=o.Cities()[c]local am=(bj.homePrice(w)or 400)*0.06*a.Ward.land(c,D)local P,cp=T.grade(c,q.k,q.u)local cl=(q.k==13 and 1500 or q.k==21 and 4200 or 420)*(cp and 0.4 or 0.6+P*0.05)
return _((am+cl)/5)*5
end
function d.buy(c,D)local q,e=T.plan(c)[D],a.person
if not d.forSale(q)then return false,b('–≠H [U»ﬁ[¡h.')end
local k=d.buyPrice(c,D)if e.cash<k then return false,b('˘V@*O ')..a.dollars(k-e.cash)..'.'end
return C.tx(function()e.cash=e.cash-k
a.log(b('–ó'),b('ÏŸzTANBj·NYs')..ad.placeName(q.k)..', '..a.dollars(k)..'.')return d.take(c,D,k)end)end
function d.shut(c,D)local q=T.plan(c)[D]
local f=q.t=='own'and q.o
if not f or f.k~='firm'then return false end
local u,k=aJ.firm(f.f)if not u then return false end
return C.tx(function()if(u.acqK or 0)>0 then aJ.drop(c,{t='obj',k=u.acqK,u=u.acqU})end
local cO=af.retail(u)af.closeAndSellFirm(k)
T.own[c][D]={k='lot',b='bld',bk=cO and 19 or 13,c=T.landPrice(c,D)or 20}for U,i in pairs(T.own[c])do if i.f==u.id and i.k~='lot'then T.own[c][U]={k='lot',b='bld',bk=13,c=20}end end
T.touch()return true
end)end
local function bz(k)return k<=50 and 1 or k<=80 and 1.8 or 4 end
function d.chiefEra(c)return ab((a.year+R(c,975,4))/4)*100+d.epoch(c)*10+(d.sack[c]or 0)%10 end
function d.chief(c)return ad.mayor({originId=c*23+d.chiefEra(c)%9973})end
function d.chiefTakes(c)local w=o.Cities()[c]if not w or w.ghost then return false end
local aY,a_=d.law(c),w.d and w.d.safe or 5
if aY>=9 or a_>=10 then return false end
return R(c*67+d.chiefEra(c),976,60)+(8-aY)*4+(8-a_)*3>=36
end
function d.knownChief(c)local r=d.ch[c];if r and r.e==d.chiefEra(c)and r.k then return r.k==1 end end
function d.chiefFee(c)return _((4+(o.Cities()[c].class or 1)*4)*bz(R(c*71+d.chiefEra(c),977,100)))end
function d.paid(c)return a.Street and a.Street.get().cop[c]and true or false end
function d.roofed(c)local z=d.roof[c];if z and z.e==d.epoch(c)and z.t>A()then return z.t-A()end end
local function Y(f)return f.k=='chief'end
local function cc(c,f)if Y(f)then return d.chiefTakes(c)end;return d.takes(c)end
local function cD(c,f)if Y(f)then return d.knownChief(c)end;return d.known(c)end
local function a9(c,f,v)
if Y(f)then d.ch[c]={e=d.chiefEra(c),k=v,no=d.ch[c]and d.ch[c].no}else d.know[c]={d.epoch(c),v}end
end
local function b8(c,f)if Y(f)then return d.chief(c)end;return ad.mayor(o.Cities()[c])end
local function cq(c,f)if Y(f)then local r=d.ch[c];return r and r.e==d.chiefEra(c)and r.no or-999 end;return d.no[c]or-999 end
local function b9(c,f)if Y(f)then local r=d.ch[c]or{};d.ch[c]={e=d.chiefEra(c),k=r.e==d.chiefEra(c)and r.k or nil,no=A()}else d.no[c]=A()end
end
function d.need(c,f)local P=Y(f)and bz(R(c*71+d.chiefEra(c),977,100))or bz(R(c*59+d.epoch(c),974,100))
return t(20,_(d.price(c,f)*P/5)*5)end
local function cy(c,f,k)return X(_(b5(c)*d.need(c,f)/t(1,k)),3,45)end
function d.offer(c,f,k)local e=a.person
if e.cash<k then return false,b('˘V@*O ')..a.dollars(k-e.cash)..'.'end
if A()-cq(c,f)<60 then return false,b('ˆyjÍÀÿJpKPGt’oC≈…h¯.')end
if(f.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return C.tx(function()local az,aH=b8(c,f),d.need(c,f)
f.n=(f.n or 0)+1
if not cc(c,f)then
a9(c,f,0);b9(c,f)y.addFame(c,-5)if K(100)<=20+d.law(c)*5 then
a.EduLaw.openCase(c,b('¿'),_(I(k,400)/2),15,7)d.msg=Y(f)and az..b('CPÊo@OKfA,ÈRÒGtÒBHJp M—ÑG˛fAP€J,B PÂDeı.')
or az..b('^Û‹OËTŸRBHXGˆ÷o…J¯PG˛fQÿJujAy,B PÂDeı.')else d.msg=az..b('Bi+^ÎP,RH^Ays˚ƒPoG–òKPpEÃB HBHE∆Ó')end
a.log(Y(f)and b('¿¯')or b('–ú—ç'),b('ˆŸ»ÈÒJ.'))return true
end
if k<aH then
a9(c,f,1)if f.n>=4 or k<aH*0.2 and f.n>=2 then
b9(c,f)d.msg=az..b('Aÿ¡s˚–úBAÁ I◊ M¡TAr¸G¿≈…h¯Bı[ œDV÷”.')
else
f.say=k<aH*0.35 and b('˚–≠H^ ? –Ø»Cı ¸G˜‹ SQŒ~.')or k<aH*0.7 and b('˚–ØCX÷BGÚ]+VEﬂ,^TS EﬂÓ')
or b('˚t◊‘G–ïˇ¡ F-F EﬂÓ')end
return true
end
e.cash=e.cash-k
a9(c,f,1)if f.k=='plot'then d.take(c,f.i,k)elseif f.k=='permit'then d.perm[d.key(c,f.f,f.b)]={t=A()+180,d=f.d};if d.app and d.app.c==c then d.app=nil end
elseif f.k=='case'then a.EduLaw.legalCase=nil
elseif f.k=='roof'then d.roof[c]={e=d.epoch(c),t=A()+180}elseif Y(f)then local bI=a.Street.get();bI.cop[c]=d.chiefEra(c);local a7=o.Cities()[c].country;bI.heat[a7]=t(0,(bI.heat[a7]or 0)-20)end
d.trail[#d.trail+1]={c=c,s=k,r=cy(c,f,k),w=12,h=Y(f)and 1 or nil}d.msg=az..(f.k=='plot'and b('BU‹O ≈Ÿs˚–ó[UÈ=F @+∆G˛,BSÒ¸G–£yHA,K&œKXpR‰Y.')
or f.k=='permit'and b('B*oC·FDVs˚–≠YXA^¡∆ ≈M¸GÙrœUKNORS[.')or f.k=='roof'and b(' +O^ MVSE[Ë≈LCOAD¡s˚–óŒuA¡BYT¸GtS[ *LdO.')
or Y(f)and b('Ë~¡ÎPAB—ÑWQ«A M‹G–ëÂQYQAoÕI’ ÍG–¢PÎPDf MıDeıs')..a.dollars(d.chiefFee(c))..'.'
or b(' JÿOCŸL EÒO ¡A MÁG˚˝YKX? ˘ADMYSK~Ó'))a.log(Y(f)and b('¿¯')or b('–ú—ç'),(Y(f)and b('ÏwS]+JuB^·&UYRJ¯s')or b('ÏwS]+JuB…—çEs'))..a.dollars(k)..'.')
return true
end)end
function d.ask(c,f)local e=a.person
if e.cash<5 then return false,b('˘T $5^jSˇU.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-5
a9(c,f or{},cc(c,f or{})and 1 or 0)
return true
end)end
function d.known(c)local l=d.know[c];if l and l[1]==d.epoch(c)then return l[2]==1 end end
function d.go(f)d.deal=f;d.msg=nil;a.screen='bribe'end
local function cs()local c,f,e=o.S(a.hero),d.deal,a.person
if not c or not f or y.mayorCid==c and not Y(f)or f.k=='case'and not a.EduLaw.legalCase and not d.msg then a.screen=c and'place'or'map';return end
local w=o.Cities()[c]local a4=f.back or f.k=='plot'and'town'or f.k=='permit'and'permit'or'place'a.header(b('ÙS]dÂBOz'),o.title(w))local az,l=b8(c,f),cD(c,f)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=az,cid=c,craftId=Y(f)and 24 or 16,slot=Y(f)and 71 or 70},nil)
a.bold(136,78,(Y(f)and b('„·&URJ¯ ')or b('–ú—ç '))..az,334,20)a.text(136,108,l==nil and b('–ëP¡ J,ÀDV=O')or l and b('Ú]WP¡G–òKBEo')or b('Ú]WﬂN∆G˛ÍQT'),334,17)
a.text(136,134,b('t’ABI⁄s')..d.lawWord(c),334,17)a.text(136,160,b('ˆÕEV')..w.d.safe..'/10 ¬∑ '..b('  ')..a.dollars(e.cash),334,17)if d.msg then
local h=a.wrap(d.msg,216,444,27)
a.btn(8,t(380,h+24),464,68,b('˛'),function()d.msg,d.deal=nil,nil;a.screen=f.k=='permit'and not f.back and'business'or a4 end)a.bottom(function()d.msg,d.deal=nil,nil;a.screen=a4 end)return
end
if Y(f)and d.paid(c)then
a.wrap(b('˚ˆ¡BYTWSEBoG–êÀLo,Lo¸G˝ıDeıj÷o ')..a.dollars(d.chiefFee(c))..'.',216,444,27)
a.btn(8,400,464,62,b('¿PÿFC~”'),function()C.tx(function()a.Street.get().cop[c]=nil;return true end)end)a.bottom(a.go(a4));return
end
local bJ=f.k=='plot'and b('˘fjyH ¯JY,RBTs')..T.nameOf(c,f.i)or f.k=='case'and b('˘Tp“FKXs')..a.lower(a.EduLaw.legalCase.charge)
or f.k=='permit'and b('˘T‘rœUs')..d.title(f.f,f.b)or f.k=='roof'and(d.roofed(c)and b('˙jÍÈ“@OAyWˇ¡K⁄s')..d.roofed(c)..b('G–úTﬁJF')or b('¿FRS[DVZ·OA»ZY∆K'))
or b('¿FRJ¯Bi+AK≈ıBHE€srÍQ~ÔWfVE')local h=a.wrap(f.say or bJ..'.',208,444,24,3)local m,x=a.Odds.guess(d.need(c,f),c*83+(Y(f)and 1 or 2))
h=a.wrap(m and l~=false and b('t-@œW*Y XŸDT ')..a.dollars(m)..b('‚Äì')..a.dollars(x)..'.'or b('˜Y&YQ ÷O,»NTG˙U @oQTSÎP*,K≈…XLC«.'),t(h+4,262),444,21,2)
local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('˜y»&.')end end end
h=t(h+6,312)if l==nil then a.btn(8,h,464,52,b('˜=·~‘=Fq 2 W$5'),ae(function()return d.ask(c,f)end))end
f.sum=X(f.sum or 50,5,t(5,e.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(f.sum),448,30,true)local cW=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for U=0,2 do local k=cW*({1,5,20})[U+1]a.btn(8+U*156,428,152,50,'+'..k,function()f.sum=f.sum+k end)
a.btn(8+U*156,482,152,50,'-'..k,function()f.sum=t(5,f.sum-k)end)end
a.btn(8,540,464,64,b('tX”AÎP ')..a.dollars(f.sum),function()if(f.n or 0)>0 then ae(function()return d.offer(c,f,f.sum)end)();return end
a.confirm(b('˛ ?'),a.dollars(f.sum)..b('G–ßN∆›MOL iOR@FRJ¯ıG˝HdP¡,BŒ~OA¡BI, ˇ¡ +…h¯‡H iOAFsH[B.'),ae(function()return d.offer(c,f,f.sum)end),b('˛'))
end)a.wrap(b('–©e“ÎPR·OLBOsﬂd&œKJWÃ…fV√*ıG˜Ô XYA MOA¡^‰=FpT].'),612,444,21,4)
a.bottom(a.go(a4))end
local ci={3,1,1,1,2}function d.key(c,u,x)return c..':'..u..':'..x end
function d.needs(u)return u==3 or u==4 or u==5 end
function d.title(u,x)return a.lower(b(af.FORMATS[u][2],af.FORMATS[u][3]))..', '..a.lower(af.branchName(x))end
function d.granted(c,u,x)local s=d.perm[d.key(c,u,x)];return s and s.t>A()and s or nil end
function d.chance(c,u,x,G,br)local w=o.Cities()[c]local r,k=w.class or 1,T.districts(w)local aV,bX=G==1 and k>1,G==k and k>1 or k==1
local aX=w.d or{}local cK=(aX.poor or 0)/t(1,aX.pop or 1)
local cB=(aX.seek or 0)/t(1,(aX.seek or 0)+(aX.work or 0))local aa={}local function W(v,bG,bt)v=_(v);if v~=0 then aa[#aa+1]={v,bG,bt}end;return v end
local n=62
n=n+W(-ci[x]*(u==3 and 6 or 11)*(aV and 1.7 or bX and 0.6 or 1)*(br and 0.4 or 1),'–¥—ã–º –∏ –≥—Ä–æ—Ö–æ—Ç','smoke and noise')
n=n+W(-(r-1)*(aV and 13 or bX and 2 or 6),aV and'—Ü–µ–Ω—Ç—Ä –±–æ–≥–∞—Ç–æ–≥–æ –≥–æ—Ä–æ–¥–∞'or'–≥–æ—Ä–æ–¥ –Ω–µ–±–µ–¥–Ω—ã–π',aV and'the centre of a rich town'or'the town is not poor')n=n+W(I(26,cK*45),'–≥–æ—Ä–æ–¥—É –Ω—É–∂–Ω—ã –¥–µ–Ω—å–≥–∏','the town needs money')n=n+W(I(24,cB*170),'–ª—é–¥—è–º –Ω—É–∂–Ω–∞ —Ä–∞–±–æ—Ç–∞','people need jobs')
local aA=a.Ward.info(c,G).wealth
if k>1 then n=n+W((5-aA)*2,aA>5 and'—Ä–∞–π–æ–Ω –±–æ–≥–∞—Ç—ã–π'or'—Ä–∞–π–æ–Ω –±–µ–¥–Ω—ã–π',aA>5 and'a rich district'or'a poor district')end
if aV and r>=2 then n=n+W(-10,'–∂–∏—Ç–µ–ª–∏ —Ü–µ–Ω—Ç—Ä–∞ –Ω–∞–ø–∏—à—É—Ç –∂–∞–ª–æ–±—É','the centre will complain')end
n=n+W(I(8,y.getFame(c)/8),'–≤–∞—Å –∑–¥–µ—Å—å –∑–Ω–∞—é—Ç','you are known here')if a.person.traits and a.person.traits.record then n=n+W(-12,'—É –≤–∞—Å —Å—É–¥–∏–º–æ—Å—Ç—å','you have a record')end
table.sort(aa,function(s,h)return math.abs(s[1])>math.abs(h[1])end)return X(n,2,97),aa
end
function d.fee(c)return 8+(o.Cities()[c].class or 1)*8 end
function d.filterCost(u)return _(af.FORMATS[u][4]*0.22)end
function d.file(c,u,x,G,br)local e,k=a.person,d.fee(c)if d.app then return false,b('˙€d‹jVI‹+@ı.')end
local l=d.key(c,u,x)if(d.deny[l..':'..G]or 0)>A()then return false,b('–óŒujÍ›MZJG˜T@ PÂ ')..(d.deny[l..':'..G]-A())..b('K.,LJK≈S‘.')end
if e.cash<k then return false,b('˘ ')..a.dollars(k)..'.'end
if not a.Week.spend(60)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
d.app={c=c,f=u,b=x,d=G,k=br and 1 or nil,t=A()+6+K(9)}a.log(b('–ë'),b('t[TﬁœUs')..d.title(u,x)..'.')return true
end)end
function d.answer()local m=d.app
if not m then return end
d.app=nil
local l=d.key(m.c,m.f,m.b)local r,aa=d.chance(m.c,m.f,m.b,m.d,m.k)local n
if K(100)<=r then d.perm[l]={t=A()+180,d=m.d,k=m.k};n=b('ÙrœURﬂTs')..d.title(m.f,m.b)..b('G˛NORS[.')
else
d.deny[l..':'..m.d]=A()+60
local z;for H,s in ipairs(aa)do if s[1]<0 then z=b(s[2],s[3]);break end end
n=b('˙: ')..d.title(m.f,m.b)..(z and b('G¿+‰=s')..z or'')..'.'end
a.log(b('–ë'),n)return n
end
function d.sign(c,u,x,G)
local r=d.chance(c,u,x,G)return C.tx(function()d.perm[d.key(c,u,x)]={t=A()+180,d=G}local k=4+ab(t(0,70-r)/6)y.changeApproval(c,-k);g.susp=I(100,g.susp+12)a.err=b('tTGÚE‡HpO:Q’rUV-')..k..'%.'
return true
end)end
function d.settle(u,s)local w=o.Cities()[u.cid]local G=X(s and s.d or 1,1,T.districts(w))local cI=T.plan(u.cid)local n=R(u.cid*7+u.id,973,36)for H,bJ in ipairs({'free','field','wood','ruin','house'})do
for U=0,35 do
local D=(G-1)*36+(n+U-1)%36+1
if cI[D].t==bJ then T.own[u.cid]=T.own[u.cid]or{};T.own[u.cid][D]={k='firm',f=u.id};T.touch();return D end
end
end
end
function d.open(c,u,x)local s=d.granted(c,u,x)if not s then return false,b('˘T‘rœUVSE[.')end
local bv=s.k and d.filterCost(u)or 0
if a.person.cash<af.FORMATS[u][4]+80+bv then return false,b('˘ ')..a.dollars(af.FORMATS[u][4]+80+bv)..'.'end
local J,i=af.openNew(c,u,80,nil,false,x)if not J then return false,i end
a.person.cash=a.person.cash-bv
d.perm[d.key(c,u,x)]=nil
d.settle(af.firms[#af.firms],s)return true
end
local function cv()local c,f=o.S(a.hero),d.pick
local w=c and o.Cities()[c]if not w or w.ghost or not f then a.screen='business';return end
local k=T.districts(w)f.d=X(f.d or k,1,k)
local aD=af.chosenBranch or 1
a.header(b('ÙrœU^ﬁ]N]'),d.title(f.f,aD))local m=d.app
if m then
a.wrap(b('˝Á‘‹+@Os')..d.title(m.f,m.b)..', '..o.title(o.Cities()[m.c])..b('G˙OK⁄ PÂ ')..t(1,m.t-A())..'.',90,444,28)
if m.c==c and y.mayorCid~=c then a.btn(8,230,464,62,b('tS]+FB…—çE'),function()d.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,b('˙H@FﬁœU'),function()C.tx(function()d.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local s=d.granted(c,f.f,aD)if s then
a.wrap(b('ÙrœUVÊFs')..a.Ward.name(c,s.d or 1)..b(', ˇ¡  ')..s.t-A()..b('G˛X›EOhA‡H‘⁄WyHR»SÕEjÍ›¡.')..(s.k and b(' td‹D∆ —Ñ&“sˇ¡ ')..a.dollars(d.filterCost(f.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b('˙ ¬∑ ')..a.dollars(af.FORMATS[f.f][4]+80+(s.k and d.filterCost(f.f)or 0)),function()local J,V=d.open(c,f.f,aD)if J then a.screen='business';a.filter=1;a.navFilter=true else a.err=V end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('–ìŒB*”'),448,20)local W=ab(464/k)for l=1,k do
a.btn(8+(l-1)*W,102,W-4,54,k==1 and b('–£ ')or a.Ward.name(c,l),function()f.d=l end)if l==f.d then a.ink(14+(l-1)*W,148,W-16,5)end
end
a.btn(8,166,464,54,(f.k and'‚óè 'or'‚óã ')..b('tÿ” —Ñ&“q ')..a.dollars(d.filterCost(f.f)),function()f.k=not f.k end)
local r,aa=d.chance(c,f.f,aD,f.d,f.k)a.bar(236,b('–®'),r,100)local h=280
for l=1,I(5,#aa)do a.bold(16,h,(aa[l][1]>0 and'+'or'')..aa[l][1],60,19);a.text(80,h,b(aa[l][2],aa[l][3]),384,19);h=h+28 end
h=432
local function ae(aE)return function()local J,V=aE();if not J then a.err=V or b('˜y»&.')end end end
a.btn(8,h,464,62,b('t[FﬁœUV¬∑ 1 W')..a.dollars(d.fee(c)),ae(function()return d.file(c,f.f,aD,f.d,f.k)end))if y.mayorCid==c then
a.btn(8,h+72,464,62,b('tFBiB'),function()
a.confirm(b('tFBiB?'),b('–ëNE,ÕEjoWM…—çÀ[¡d‹BG–£¡Q’rU,L‡◊ iOpÒFh r.'),function()d.sign(c,f.f,aD,f.d)end,b('¿'))
end)else a.btn(8,h+72,464,62,b('tS]+FB…—çE'),function()d.go({k='permit',f=f.f,b=aD,d=f.d})end)end
a.wrap(b('˙OÈ¡ PÂQ€-DeJGtz›MZ iTÀIFK≈S‘LJK≈ı›I&W ŒuRE√@FBT@ PÂK@…h¯.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function d.clerk()local U=a.Jobs and a.Jobs.current;return U and U.craftId==16 and U or nil end
function d.office()return y.mayorCid>0 and'mayor'or d.clerk()and'clerk'or nil end
function d.dirty()return d.st=='take'end
local function bQ(v)if y.mayorCid>0 then g.susp=X(g.susp+v,0,100)else d.dirt=X(d.dirt+v,0,100)end end
B.ext.dirt=function(H,v)bQ(v);return v>0 and b('˙‡H ij=F.')or nil end
B.ext.honor=function(H,v)d.honor=d.honor+v end
B.ext.pay=function(H,v)local U=d.clerk();if U then U.weeklyPay=_(U.weeklyPay*(1+v/100));return b('–ñ +')..v..'%.'end end
B.add({g_permit={t={'˙PeAÎ+’r'},x={'–• z« ¡d‹ rFıDeıG˜SÒQÈ¡B HHG–¢ ¡L o.'},
o={{{'ˆ '},{cash=45,dirt=14,honor=-3},{'–ë‹Ì^~uBIG˝r‹A HÃDVXB.'}},{{'Ï[Fd‹dÂ H*'},{fame=3,honor=2,energy=-5},{'˙‘NPhL HB—äB,Ci^ zNU¯.'}},
{{'¿F ¡WMA'},{honor=1,stress=2},{'–ë‹ÌÀ~ PÂDeıG–¢Ë HArUR[JK≈S›Œ.'}}}},g_land={t={'˝I=CM'},x={'ƒNEˇﬁoB‰*FBPCN¡G„ MÃK‡HS @oQT H«GˆCVzo $90.'},
o={{{'tÿ” HŸ'},{cash=90,dirt=24,fame=-3,honor=-4},{'ˆÊTBM«jÂJG˜*+B ÌH ÃPBHo.'}},{{'Ï⁄NKX^BIU'},{fame=6,honor=3,stress=6},{'¿+JA,KVSG˜PQÿhBE.'}}}},
g_nephew={t={'¿'},x={'„·&UﬁoAF^‘√CzUMG¿zUjOBNFLd&œDﬂS»B“@O.'},o={{{'ˆ'},{dirt=6,pay=4,stress=3},{'˙BNoA G–êŸNM *WS]+,CrI=.'}},
{{'–£NE” N∆‡Zf'},{honor=2,fame=2,stress=5},{'te~KML ƒrG¿zUBN€ Ae,Bj@ÍU.'}}}},g_folder={t={'–ß '},x={'ÏLMJBr«L^JjB[R MOBs—ÑÁJ,B,KGˆ —ÑÁJ HVÊF,ﬁ◊»¡BHo ˚MDVP¡Ó'},
o={{{'˙⁄NBﬁŸE≈'},function(e,m)d.honor=d.honor+4;local r=m.c or o.S(a.hero);if r and y.mayorCid~=r and d.takes(r)and K(2)==1 then d.ousted(r);return b('t€JpDoŸLÀ€J…—çIGˆÕEŒÔ…—çG')..B.fx(e,{fame=10,stress=10},m)end;return B.fx(e,{fame=6,stress=10},m)end,{'˜e ÃPBoAK≈S MOG–¢ r¡M.'}},
{{'tE”wı'},{cash=70,dirt=20,honor=-4},{'¿E◊Aœ —ÑÁJLIJ›OŸGtPËIÔ.'}},{{'tX”^…ÊH'},{stress=7},{'˜r«À *L»^J.'}}}},
g_black={t={'¿uidÂR'},x={'˚–úA¡ =ﬁA MG$80AKXjC≈[,L=V=ıQÿ&∆¸G¿·=…MdÂdÔ ˚Ó'},
o={{{'tX”KfAKX'},{cash=-80,stress=6},{'–ßPÂKfAKVz~‘MGt’∆Vı.'}},{{'˘C~”'},{dirt=15,stress=10},{'¿uijXÀœG–¢ SRM *ı.'}},
{{'tUFhLAP€F yF'},function(e,m)if e.cash<120 then a.err=b('˘ $120.');return false end;bQ(-60);d.honor=0;return B.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{'ˆy›≈ÌJCPeAÁLﬁNJG˜FB*X zﬂ.'}}}},
g_pie={t={'¿E^R’YU'},x={'˝H-HQÿCEBpYs˚ÏCPÔWH»A¸GƒŸR~AhjJ¯.'},
o={{{'ÙŒJFB›ŒX'},{mood=12,stress=-8,fame=4},{'¿EB MHG˙ŒAPÔVZÕpi·.'}},{{'ˆP€F:R[«prˇf'},{honor=3,fame=2,mood=-4},{'–£J¯QŒ~u,RHp@~ ˇ¡d&œ.'}}}},
})local aT={'g_permit','g_land','g_nephew','g_folder'}function d.ousted(c)d.fell[c]=d.epoch(c)+1
a.log(b('˜'),b('–ú—çIBÒJpA«s')..o.title(o.Cities()[c])..b('G˘Ô…—çs')..ad.mayor(o.Cities()[c])..'.')
end
local bP={{'honest',{'–ß'},{'˘ HH,DÎPHGÙA +…h¯ÈMLLNTFW—ç≈‘N¡Q’rU,B*“Bep@ıh.'}},
{'mid',{'˝Roh'},{'˜Á»ﬁo, rOVM‘R…N.'}},{'take',{'–ë'},{'˝ıDeı»Kf,‘N¡ + r,B[Lj]&⁄UG–ú—ç iO›ÒFL NTV[U.'}},
}function d.income(c)local r,U=o.Cities()[c].class or 1,d.clerk();return y.mayorCid==c and 20+r*15 or 4+r*3+(U and U.tier or 1)*4 end
local function cw()local q=d.office()if not q then a.screen='deals';return end
local c=q=='mayor'and y.mayorCid or d.clerk().cid
a.header(b('˝ÀBo'),q=='mayor'and b(' —ç')or d.clerk().posTitle)local h=78
for H,n in ipairs(bP)do
a.card(8,h,464,124,function()C.tx(function()d.st=n[1];return true end)end)if d.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(d.st==n[1]and'‚óè 'or'‚óã ')..N(n[2])..(n[1]=='take'and' ¬∑ +'..a.dollars(d.income(c))..b('/')or''),430,21)a.wrap(N(n[3]),h+42,432,23,3)h=h+134
end
local G=q=='mayor'and g.susp or d.dirt
a.bar(h+6,b('˜'),G,100)a.wrap((d.st=='honest'and q=='clerk'and b('˛È«De&s')..t(1,12-d.honor)..'. 'or'')
..b('t’ABI⁄s')..d.lawWord(c)..b('G–ßQBEÍWÃdNr^÷Be.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function cY(e,Z)local function cb(n)if Z and not Z.stopReason then Z.stopReason=n end end
for l=#d.trail,1,-1 do
local x=d.trail[l]x.w=x.w-1
if K(1000)<=x.r*10/12 then
table.remove(d.trail,l)if x.h then d.sack[x.c]=(d.sack[x.c]or 0)+1;a.Street.get().cop[x.c]=nil;a.log(b('˜'),b('„·&UMRJ¯BÒJpA«s')..o.title(o.Cities()[x.c])..'.')
elseif y.mayorCid~=x.c then d.ousted(x.c)end
a.EduLaw.openCase(x.c,b('˛ '),x.s,20,7)cb(x.h and b('ˆMA~:^·&UMRJ¯BÒJ,Ay ¡B.')or b('ˆMA~s—çIBÒJ,Ay ¡B.'))
elseif x.w<=0 then table.remove(d.trail,l)end
end
local bs=a.Street.get().cop
for r,i in pairs(bs)do
local b3=d.chiefEra(r)if i==true then bs[r]=b3 elseif i~=b3 then bs[r]=nil;a.log(b('¿¯'),o.title(o.Cities()[r])..b(':Ô^·&URJ¯W')..d.chief(r)..b('G˙B*“ÎP*QDV=O.'))end
end
for r,z in pairs(d.roof)do if z.t<=A()or z.e~=d.epoch(r)then d.roof[r]=nil end end
for l,s in pairs(d.perm)do if s.t<=A()then d.perm[l]=nil end end
for l,G in pairs(d.deny)do if G<=A()then d.deny[l]=nil end end
local q=d.office()if not q then d.dirt=t(0,d.dirt-1);d.honor=0;return end
local c=q=='mayor'and y.mayorCid or d.clerk().cid
local cS=0.5+d.law(c)/10
if d.st=='take'then
local k=d.income(c)e.cash=e.cash+k;if Z then Z.earned=(Z.earned or 0)+k end
d.honor=0
if q=='mayor'then g.susp,g.took=I(100,g.susp+3),g.took+k else d.dirt=I(100,d.dirt+3)end
elseif d.st=='honest'then
d.honor=d.honor+1
if q=='mayor'then g.susp=t(0,g.susp-1);if d.honor%2==0 then y.changeApproval(c,1)end
else
d.dirt=t(0,d.dirt-2)if d.honor>=12 then
d.honor=0;local U=d.clerk();U.weeklyPay=_(U.weeklyPay*1.06);y.addFame(c,4)
a.log(b('˜'),b('ƒ N€ıBÈJ X@s')..a.dollars(U.weeklyPay)..b('  ı.'))end
end
else d.dirt=t(0,d.dirt-1)end
if q=='clerk'and d.dirt>8 and K(1000)<=d.dirt*2.2*cS then
a.EduLaw.openCase(c,b('ˆ'),60+d.dirt*2,30,7)a.Jobs.quit();d.dirt=0
cb(b('¿EPM^~BeAH:Àj]f,^=fB.'))return
end
if A()>=d.next and o.S(a.hero)==c then
local G=q=='mayor'and g.susp or d.dirt
local l=G>=22 and K(2)==1 and'g_black'or d.st=='honest'and K(4)==1 and'g_pie'or aT[K(#aT)]if l~=d.last and B.push(l,{c=c})then d.last=l;d.next=A()+18+K(16)end
end
end
local function aW(e,Z)if d.app and A()>=d.app.t then local n=d.answer();if Z and n and not Z.stopReason then Z.stopReason=n end end
end
local bO={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}C.reg('power',{reset=function()al();d.last=nil end,week_end=cY,day_step=aW,extra=function()local s={};for H,l in ipairs(bO)do s[l]=d[l]end;return s end,
setExtra=function(s)al();for H,l in ipairs(bO)do if s[l]~=nil then d[l]=s[l]end end end,deal_cards=function(au)if d.app then au[#au+1]={b('ÙrœU:›OK⁄ PÂ ')..t(1,d.app.t-A()),function()d.pick={f=d.app.f,d=d.app.d};a.screen='permit'end}end
local q=d.office()if q then local n;for H,i in ipairs(bP)do if i[1]==d.st then n=N(i[2])end end;au[#au+1]={b('˜: ')..a.lower(n),a.go('stance')}end
local bC=a.EduLaw.legalCase
if bC and o.S(a.hero)==bC.cid and y.mayorCid~=bC.cid then au[#au+1]={b('ƒFKX PÂ…—çI'),function()d.go({k='case'})end}end
end,screens={bribe=cs,permit=cv,stance=cw},})
end
