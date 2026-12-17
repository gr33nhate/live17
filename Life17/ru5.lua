return function()
local c=L17
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local p,W,O,aB=b.World,b.Hero,b.Scene,b.Jobs
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local j={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=j
local cI={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local c_={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
j.BY,j.ROLE=cI,c_
function j.kind(V)return V and(c_[V.roleId]or cI[V.craftId or 3])end
function j.pick(...)return(c.F[5043]or c.cold(5043,function()return j,b,k end))(...)end
local function a3()local V=aB.current;local f=W.craftLevel(b.person,V and V.craftId or 3);return f<30 and 1 or f<60 and 2 or 3 end
local i={}j.G=i
local function T(...)return(c.F[5044]or c.cold(5044,function()return i,j,W,aB,e,w,b,k,B,P,F,E end))(...)end
local function fT(g,A,C,G)for d=-C,C,2 do local J=D(G(d));if J>0 then b.ink(g-J,A+d,J*2+1,2)end end end
local function ab(eZ)return function()c.tx(function()eZ(j.cur);return true end)end end
j.finish,j.act=T,ab
local ej={{{''},{''},{'  ù'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'çßOÊ'},{'çßK æ'}},
{{' '},{''},{'JESs'}},{{''},{''},{' Á'}},{{'Ã TP'},{' '},{' '}},
}local br={{{'À'},1,2,1,1,2,1},{{'õÓJUCÁğ'},2,3,1,2,1,1},{{'Ğ'},1,3,1,2,3,1},{{'Ğù'},1,2,2,2,1,1},{{'ú'},1,2,3,1,1,2},{{'Ğœ'},3,1,1,3,1,3},{{'Ğ¯ '},1,1,3,3,1,3},{{'Ğ‘ç]CLù'},3,1,1,1,1,1},{{'ÀLÔ^U'},1,1,1,1,1,1},{{'Ğ‘'},2,2,1,2,2,1},
}j.ILL=br
i.dx={name={'ÀzÁÍç]'}}function i.dx.new(a,U)a.ill,a.seen,a.max,a.who=k(#br),{},U==1 and 4 or 3,k(900)local ar,bL={a.ill},{[a.ill]=true}while#ar<5 do local d=k(#br);if not bL[d]then bL[d]=true;ar[#ar+1]=d end end
table.sort(ar);a.o=ar
end
local function ex(a)local A=72
for X,K in ipairs(a.o)do
local q=''for d=1,6 do local f=br[K][d+1];if f>1 then q=q..(q~=''and', 'or'')..w(ej[d][f])end end
b.bold(16,A,w(br[K][1]),448,20)A=b.wrap(q==''and e('Á áJ]CRi')or q,A+26,444,21,3)+12
end
b.btn(8,622,464,60,e('şÍç^'),ab(function()a.book=nil end))end
local cK={{''},{''},{''},{''},{''},{'ù'}}i.scale={name={'Ğ›TDEEù'}}
function i.scale.new(a,U)a.w=U==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+k(U==1 and 12 or 39);a.drug[d]=(k(2)+(d-1)*2-1)%#cK+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
j.DRUG=cK
i.pipes={name={'÷'}}local bn,bo={0,1,0,-1},{-1,0,1,0}local function dF(x,f)for X=1,f do x=((x<<1)&15)|(x>>3)end;return x end
function i.pipes.new(...)return(c.F[5045]or c.cold(5045,function()return bn,bo,af,k,D,dF end))(...)end
function i.pipes.lit(a)local J,t,a4,Q,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then Q[1]=1;a4[1]=true end
while d<=#Q do
local K=Q[d];d=d+1
for N=1,4 do if a.m[K]&(1<<(N-1))~=0 then
local g,A=(K-1)%J+bn[N],D((K-1)/J)+bo[N];local V=1+g+A*J
if g>=0 and g<J and A>=0 and A<t and not a4[V]and a.m[V]&(1<<((N+1)%4))~=0 then a4[V]=true;Q[#Q+1]=V end
end end
end
return a4,a4[J*t]and a.m[J*t]&2~=0
end
function i.pipes.draw(...)return(c.F[5046]or c.cold(5046,function()return i,e,b,ab,T,D,P,dF end))(...)end
i.lathe={name={'Ğ¢=@NJ'}}local ep={{{'Ğ¨'},{'Ğ '},{'Ğ¨'}},{{'Ğ‘çC]&ù'},{'øù'},{'Ğ›'}},{{'úHÎhÕù'},{'Ğ§DVhÕù'},{'Ğ¨Ñ„'}},{{'Ğ¢'},{'Ğ '},{'Ğ¨'}}}
local eh={1,2,3,4,3,3,3,[19]=3,[21]=4}function i.lathe.new(a,U)a.over,a.size,a.n,a.max,a.a=26+k(22),40+k(50),0,9-U,a3()end
function i.lathe.draw(...)return(c.F[5047]or c.cold(5047,function()return aB,e,eh,w,ep,b,ab,k,T,D,B end))(...)end
local b3={1,5,10,25,50,100,200}local cH={{'ıjBWy'},{'ĞœJW sp'},{'Ğœ'},{'÷zFMNP'},{'Ğ£ù'}}
i.till={name={'úL+I T'}}local function eS(f)local d=0;for K=#b3,1,-1 do d=d+f//b3[K];f=f%b3[K]end;return d end
local function fd(f)return'$'..f//100 ..'.'..(f%100<10 and'0'or'')..f%100 end
function i.till.new(a,U)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local bI=U==1 and k(38)*5 or k(380);a.q[d]={bI,bI<=100 and(k(2)==1 and 100 or 200)or bI<=200 and 200 or 500,k(#cH)}end end
j.BUYER=cH
function j.change(a,ah,f)local Q=a.q[a.i];local cu=Q[2]-Q[1]if ah~=cu then a.bad=a.bad+1;a.note=e('ÀHhKËQSfTF=EE')..fd(cu)..'.'else a.more=a.more+f-eS(cu);a.note=e('ÀHhKËQSIVYU.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;T(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and e('úL+IODàG÷yíêCKuZd.')or e('÷MòÃFHFtèo^.'))end
end
local d6={{'Ğ‘ÿ'},{'ş'},{'Ğ‘'},{'Ğ£'},{'Ğ“'},{'ş'},{'À'},{'Ğ§'},{'ş'}}local eg={{'Ğ¢'},{'À'},{'Àù'},{'ıÑ'},{'÷'},{'À'},{'Ğ‘'},{'÷Á'},{'şù'}}
i.order={name={'õÁ*EKË'}}function i.order.new(a,U)a.s,a.put={},{};local bL={};while#a.s<3+U do local d=k(9);if not bL[d]then bL[d]=true;a.s[#a.s+1]=d end end end
function i.order.draw(...)return(c.F[5048]or c.cold(5048,function()return aB,e,d6,eg,w,b,ab,T,D end))(...)end
local er={{'À'},{'÷'},{'Ğ¨Ñ„Á'},{'Ğ¨'}}i.truth={name={'À'}}local function dL(a,a5)local f=0;for d=1,4 do local q=a.s[d];local n;if q[1]==1 then n=a5==q[2]elseif q[1]==2 then n=a5~=q[2]else n=a5==q[2]or a5==q[3]end;if n then f=f+1 end end;return f end
j.truths=dL
function i.truth.new(...)return(c.F[5049]or c.cold(5049,function()return k,dL end))(...)end
local ca={{''},{' '},{'KHD*N'},{'ÈOÄ'}}
function i.truth.draw(...)return(c.F[5050]or c.cold(5050,function()return e,ca,w,b,er,ab,T end))(...)end
i.field={name={'ú&*H~^'}}function i.field.new(...)return(c.F[5051]or c.cold(5051,function()return bn,bo,b,k,D end))(...)end
function j.pass(...)return(c.F[5052]or c.cold(5052,function()return e,b,af,T,D end))(...)end
i.seek={name={'À'}}function i.seek.new(a,U)a.w=5+(U>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=k(a.w),k(a.w),{},6-D(U/3),0 end
function j.dig(a,s,y)local N=af(s-a.x)+af(y-a.y);a.t[s*10+y]=N;a.n=a.n+1;a.left=a.left-1
if N==0 then T(a.n<=3 and 3 or a.left>=1 and 2 or 1,e('õX ]GĞ›JEAYJFTPÏê.'))elseif a.left<=0 then T(0,e('õLGĞ˜È=EEjFCÄ y+J.'))end
end
function j.gig(d,l)if j.cur and not j.cur.stars then b.err=e('÷=JBsuMC=Qó');b.screen='hands';return false end
local a={k=d,gig=l,day=F(),z=3}j.cur=a;i[d].new(a,l.lv or 1);b.screen='hands'return true
end
function j.start(d)
local V=aB.current
d=d or j.pick(V)if not d or j.cur and not j.cur.stars then return false end
local a={k=d,z=3}j.cur=a;i[d].new(a,a3());j.last=F();j.next=F()+14+k(14)b.screen='hands'return true
end
function j.ready()local V=aB.current;return V and j.kind(V)and p.S(b.hero)==V.cid and F()-j.last>=7 end
function j.take()if j.cur and not j.cur.stars then b.screen='hands';return true end
if not j.ready()then b.err=e('Ğ¢Å]CSEêö OPR+SöG÷+öÿCLÕ@f')..B(1,7-(F()-j.last))..'.';return false end
if b.person.energy<20 then b.err=e('Ğ AÉö[:Rß20Í~HD.');return false end
return c.tx(function()b.person.energy=b.person.energy-8;return j.start()end)end
local function au(...)return(c.F[5053]or c.cold(5053,function()return i,j,aB,e,O,w,b,p,ab,ex,T end))(...)end
j.drawing=au
O.later('hand_call',112,function()return j,e,O end)
local cJ={tune={'Ğ§LÕôd OFBX@áZAçEGĞœéåó'},quiz={'Ğ¨ÃLEáhDÇP@ñFA TÚEØÁŞVFCN.'},seek={'Ğ£DéÍçFUIeğGĞ˜È=EŞ^.'},
cut={'ÀzÕAç]GĞ¥Å ~oFAÑwÄ.'},dx={'Ğ‘ç]WMPİiiCehdFA&wÉK&NFwR.'},scale={'Ğ ùWæÎFTI XFç]hÁ.'},
pipes={'Ğ“-wOåFK^BÕWNBA~G÷tBÃFßÆhDô&.'},lathe={'øÆ~ÆNJFß=GìXVíæC~=.'},till={'şd sYSFBL+IN.'},
ledger={'øBDYCAÙDFA T^ô-wÉGúÈ=EEL.'},order={'Ğ§d*FCViÇWOFspÈÚê.'},truth={'Ğ§NñEViÇ O]FACXÇôÃÎAàj.'},field={'øEyAÁ@EtXqÉSÈÙ& V.'}}
local c2={tune={'À~P é^RdDÊöÒèS~öGÀAñ].'},quiz={'ıØCÒhOAKUZpGõd VÔëÊFOQ.'},seek={'õR~ËrDZAK DGõBÑ„jZÒjèSFt oUÎR^L.'},
cut={'Ğ§SVWÒHDö DMr é^GÛ ÏEsJGú*oÁ åqOFKîQ.'},dx={'Ğ‘hç]hJPdëÙùCAA sJÜéEAD.'},scale={'÷ÅTFXehKÚPrHéFLIM WÓ+ËFXBAQ.'},
pipes={'Ğ–Zù@^FCÄroZANF=òÊ UtİOGúRCTN.'},lathe={'õPÿIzÕAyO]GøC^Jd:*H[PiöÒËö FW=.'},till={'ıjBWyRBdFyWîQ:WÓIEùUFAuBLÌMJBÊ.'},
ledger={'Ğ  pJBËÒAqÉ=àGĞ i yS[qKJPj ÅË.'},order={'Ğ“áAEr*LÌîÊöÒXPLG÷ T O^PPRÁPCHD^.'},truth={'Ğ¢XFÚEÄ OJFpJ XåËGûĞ“öG÷dü.'},field={'øBÊ OX*zòXNIWÓ+ÏEO=G÷AYFK^räZAdrîÈÿÁ O.'}}
O.later('hand_thanks hand_claim',113,function()return O end)j.CALL,j.THANKS=cJ,c2
local function aY(h)
for d=#j.log,1,-1 do local z=j.log[d]if F()>=z.d and h.alive and not b.noEvents and not O.q[1]and(z.s==3 or aB.current)then table.remove(j.log,d);O.push(z.s==3 and'hand_thanks'or'hand_claim',{n=w(c2[z.k])});break end
end
local V=aB.current
if not(j.cur and j.cur.gig)and(not V or j.cur and F()-j.last>13)then j.cur=nil end
if not h.alive or b.noEvents or not V or F()<j.next or O.q[1]or not j.ready()or(V.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or j.cur then return end
local d=j.pick(V)if d and O.push('hand_call',{k=d,n=w(cJ[d])})then j.next=F()+E((28+k(21))*P(3,1+j.n/15))end
end
c.reg('hands',{reset=function()j.cur,j.next,j.last,j.n,j.three,j.back,j.log,j.kept=nil,10,-9,0,0,nil,{},nil end,week_end=aY,extra=function()return{c=j.cur,n=j.next,l=j.last,k=j.n,t=j.three,g=j.log,kp=j.kept}end,setExtra=function(g)j.kept=g.kp;j.cur,j.next,j.last,j.n,j.three,j.log=g.c,g.n or F()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local a=j.cur;if a and not a.stars and a.z~=3 and i[a.k]then local l=a.gig;j.cur={k=a.k,gig=l,day=a.day or F(),z=3};i[a.k].new(j.cur,l and l.lv or 1)end end,
deal_cards=function(at)if j.cur and not j.cur.stars then at[#at+1]={e('ìuMf')..w(i[j.cur.k].name),b.go('hands')}elseif j.ready()then at[#at+1]={e('õÇIÅ]CSEÆOX'),j.take}end end,
screens={hands=au},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,aK,aL,W,O,aM=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local L={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=L
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function bB(f)return tostring(f or''):match('^%S+')or''end
local function F()return b.elapsed or 0 end
local b8={winter=function(g)return g.m==12 or g.m<=2 end,summer=function(g)return g.m>=6 and g.m<=8 end,autumn=function(g)return g.m>=9 and g.m<=11 end,spring=function(g)return g.m>=3 and g.m<=5 end,
cold=function(g)return g.heat<=-8 end,hot=function(g)return g.heat>=30 end,evening=function(g)return(b.hour or 8)>=18 end,morning=function(g)return(b.hour or 8)<11 end,job=function(g)return g.job end,idle=function(g)return not g.job end,boss=function(g)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(g)return b.Politics and b.Politics.mayorCid==g.npc.cid end,
ill=function(g)return(g.p.illness or 0)>0 end,tired=function(g)return g.p.energy<30 end,rich=function(g)return g.p.cash>=800 end,poor=function(g)return g.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(g)return g.t.now>0 end,small=function(g)return g.t.class==1 end,large=function(g)return g.t.class>=3 end,crisis=function(g)return g.eco<0.95 end,boom=function(g)return g.eco>1.05 end,old=function(g)return g.npc.age>=50 end,young=function(g)return g.npc.age<32 end,friend=function(g)return g.npc.trust>=55 end,new=function(g)return g.npc.trust<15 end,warm=function(g)return g.npc.trust>=30 end,
jail=function(g)return W.trait(g.p,'record')end,elder=function(g)return W.age(g.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local cP={{{'û{h}? ø. õ  {c}  ù ö ,  ö ü.'},'new'},
{{'ûÛ*ES ZA? Ğ•AFwMÌFDŞRdÒçEÅö[ü.'},'new'},{{'şÊNFßÅËrêÁRCO:W=JBÄON.'},'new'},
{{'ûøCÃÎFEXoTP]GøAêß*HéÙü.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜òN ÅhAÔIÉÊN*Hæt .'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúÇI! Ğ¢EÃI {O|Oê}GÀHDEPJÓü.'},'warm'},
{{'ûıyå@UGĞ•ÙFu]F&wÉTN yO]ü.'}},{{'ûõVtPGĞœoÔhOC {|à} {sÇ|sÇ}FoÔhKCü.'}},
{{'ûÀpÊÌGĞ­X DrAÉTN[ü.'}},{{'ûĞ—ODFODGş ? Ğ¢çEeFèU y+ü.'}},{{'ûìåÊCñFEM! ıHBÎCC=f=öWCùUü.'},'cold'},
{{'ûĞ–GĞ¢UIÆÿAsÇB ÃAÔOü.'},'hot'},{{'ûĞ ×EÄGĞ“e ÿÁ*MiN[FwMü.'},'morning'},{{'ûõL@yåGıUI@oÎFêÊCÏEÉäÈSjü.'},'evening'},
{{'ûÛÍ+ÎGĞ›æMÌFMÌFADr^*HÅFÉyÌü.'},'ill'},{{'ûøBd ÙùBNGşÚBÄWJ? õLBÉMN[ü.'},'tired'},
{{'ûĞ“ÓKoèÑrJVJGĞœÉDÈZAWÁ?ü'},'mayor'},{{'ûúF=JDØ! õAöAViÇFwÄ ~MCAÁWMNGødrMJ?ü'},'boss'},
{{'ûøCÄE OX? ÛNGĞ“eRCÕ@ğFËBSVíDMü.'},'idle'},{{'û÷UBuZdFBPÁ ÿÁÒÔGõFÑwAÃIÅü.'},'colleague'},
{{'ûşèJ? ĞœA Ñ^PODCÑŠSAGøÏFÄHADü.'},'kids'},{{'û÷Ï ÁÒN@UG÷iEKÁ yO]ü.'},'winter'},
{{'ûõÌ=GĞ˜-KWÏBÄACQq-wJü.'},'spring'},}local be={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥ehoDÅU DMrVoèDLGõiörVo ÿÔPö ü.'},nil,2},{{'ûøJ&WîJf"÷ShT@W"GĞ¯ {SJ|SJ}GĞ¢LIu N T@ öü.'}},
{{'ûõ@SCà]CÉMG÷MŞRdÒçEy+ü.'},nil,2},{{'ûĞ XBÉYFÑwñ]GõY XI]BXNü.'}},
{{'û÷,   ("{p}")  ö. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ ^UêùPÌMÍçC@^VGÀHñUf {J|J} ëÌü.'},'idle'},
{{'ûĞ‘Õ OXÒSCÏEÔH:PCÔFB*HDE~Nü.'},'idle'},{{'ûĞ¢ÍzRC&GĞ£DhSV@SN OX@BOs:*EAsVü.'},'boss'},
{{'ûĞœDLR ÇI~MWEÁjGĞ—=MF*Ç&ùC-wÔü.'},'colleague'},{{'ûõWÓ+WUCKKZFwUCDJGÀy+MSIï Dü.'},'colleague'},
{{'ûõİzp@LQ[ BÃFT BKÅUGĞ¢ÁPFêö DÿCÆ~]RÚü.'},'crisis'},{{'û÷d sîV DçFwXîÈzÇ]GĞ–JFÑwUYü.'},'boom'},
{{'ûĞ£MÌFKíQÇGÀX^ŞM[@eFBQÇPÁ Oß^FwNü.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   ö ü.'},'young'},
{{'ûĞ¢zùÈNP@SGĞ AKÇPÁFYVBCçEà]fCğü.'},'old'},{{'ÀîÊNèYIAOîÊN ÁÍÚOÑ„ö.'},nil,3},
{{'ûıSöGÀYN[GĞ§wÔ OîQü.'},nil,4},},town={{{'ûĞœÑ {m} yÿNèáÖÙùGĞ£Ùù ÔŞCÙØFÕRü.'}},
{{'û{c}ÜeRçfÁIÆåFÆØJCSö eü.'},'small'},{{'ûõÍç^ÜeCCQGĞ¯ ~= {KÁ|Kà}è+U]FU*oABjÇ&ü.'},'large'},
{{'ûì~ÜMP ÃGÀNAySpIALAÆtü.'},'plant'},{{'ûĞ£RdPÁ ÃfYF×qKFwÊü.'}},
{{'ûĞ›í*ÿAyÊNôÃ]:P ~=Vü.'}},{{'ûĞ ×CÔÍEYXGĞ¢LIÙùBĞ‘YX=GĞ MCJùü.'},'old'},
{{'ûõ OCV@ñG÷OWzSFAE]FwÄ~MR+VçÎü.'},nil,6},{{'ûĞ•AXMCKÇI{c}FKDCÔHP L+AB^GĞ¢çEÉKü.'}},
{{'ûĞ“ {w}? Ğ‘ . ş ,  , ö ü.'}},{{'ûõ àT Th[ù@Å*zØGĞ¥eCOOöİ@[^ôpFáJ]CMW@áoD^ü.'}},
{{'û÷dPÁ@eNGıCÌQÎCVN Dòoü.'},'crisis'},{{'ûĞ“e ODÁGõLB{sZ[|sZd}*EeC^hA{iZ[|iZd}ü.'},'boom'},
{{'ûøC yÜÓKoèÑÅFßÑ„=IèÏE^BNMÒçEØü.'},'mayor'},{{'ûĞ›N^ÒÔ eGĞ—hæCeFßÑw=ENü.'},'summer'},
{{'ûÀEÓUARd@CefOqFEXePCÕÇP y~ü.'},'autumn'},{{'ûøÏEeGĞ¢üGĞ­wBo= .'},nil,4},
{{'Ğ pNëJÑ„NC×ÜeêFAKVoB^VëÁ "XÒÔ ZBÒÁT".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£èÑB{m}RV GøBTğCUFOÈSVFKÑ^WOÊöPü.'}},
{{'ûĞTIA&RCOVzÊöG÷ÒrŞ ~]EHÜiğFB@ÅÚEAü.'}},{{'û{o}     {w}. Ğ¢. Ğ›ö  ,  ü.'}},
{{'û÷ePS*zUGúßKäZEsËMGĞ¢LIKÇFÁ ÑwzUü.'}},{{'ûĞ£MS&ùBAäJBHG÷Ó+AopIqOFÌA Jü.'}},
{{'ûĞ¯WNURCööGÀÑ^WC~o Oq&QS]ü.'},nil,6},{{'ûÀJu =NPÁFßYMGĞ¯ {=ö|=ö}èUFQESöü.'},nil,3},
{{'ûĞ“ViÇFÄ*AUGĞ¯ {îJ|îJ}FwOGøCà~Mü.'},'rich'},{{'ûÀEd ~MWFwSGĞ¯ XN{Z|Z}fwSFXRdS[q~Mü.'},'jail'},
{{'û÷iEÇIÄiGş×QVPßEDÍXoTqs]höA@Nü.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   öü.'},'small'},
{{'ûøBs~C+á:@B+BOğGĞ—QE@iBLISÁÎhsiü.'},'plant'},},complain={{{'ûÀ&öGĞœÉPAsXGøNFKæMFØA XÍ =öü.'}},
{{'÷NFÉLÊGÀ~İuùèYBK~NPjW.'},nil,4},{{'ûĞ­w&ÏGõXPrsä^Ü~ÍEFBqÚBy+Jü.'},'old'},
{{'ûıLMÌGĞ¥CK+S&íÿÁRÏEÉzJFBŞCçELMü.'}},{{'ûĞ—=NFwKÚN? ÛQ[q&^RÏEÉîÈAü.'},'tired'},
{{'ûıUAzÔGúAöÇÒFwÕRRCàN*AKDe&ü.'},'poor'},{{'ûõXÒLIÄèÃÎGÀzÕCRd JÇFØAJö[ü.'}},
{{'Û JVJpIÊùÈoÔGÀX^@ÊùÈoÔ JVJpIjGø.'},nil,3},{{'û÷×N ÏGøCOFB@S^FÚBsIäñMü.'}},
{{'ûĞ›M[RFBÉOîQGĞ dîÈNFÚBKOMÌü.'},'ill'},},praise={{{'ûıBïPdüFBj{|}rONPe&.'}},
{{'ûÀOê? ÀViMCAÁRJ&ü.'}},{{'û÷dGĞœÉÚEÉViZAÒrFT  {ÄJ|ÄJ} ÍÕİzTü.'}},
{{'şONFHN æËFK&NFHNWV.'}},{{'ûÛ ÑwtÜViMCZAWÏ~*LÄ{|}?ü øE]FwzÇ].'}},
{{'ûĞ AT ÅğüGøEKîÊN ŞC y De.'},nil,2},{{'ûøuù-wSVWÜàj!ü'},nil,5},{{'ûĞ¯ {sKö|sKö}GĞ£èUÒğWV  ÃFÆ QNü.'}},
},}local bN={work={{'ûıÊCÉEOXGĞ¯ XRÁÒçEw{X[|Xd}ü.'},{'Ğ—ÊNÒ sOMS]FwÊNCy.'}},town={{'ûĞ“e TÜeGÛÍ ÿÁ*EK~WäZü.'},{'ûĞ§wÔ yQ? úßÃFXMü.'}},
gossip={{'ûĞ¯ Eö B]RCViöGĞ˜PjRCVNö:WoBHTü.'},{'÷XMÒFwÄPK=NCH]CS.'}},
complain={{'ûúFÉ=GĞ¯WöB{zÁ|zà}PÌSM[FBÉÆKoAEÊtRDHUöü.'},{'ûõC ÔüGĞ Vi så[FT àíÆy+.'}},
praise={{'ûĞ§wjR]?ü ÀJBSJBçEó'},{'ÀzÿzÊN[fûÛPLBwCjCViZAü.'}},life={{'ûĞ ×EjÒCQGĞ˜r]fÉKOü.'},{'ûĞ ~Z{[|d}FOXöGÀ~H]DAWØü.'}},
}local cR={{'Û OîòETFXihoZôdqáJ[W Ù&PtUt.'},{'Û OîJFT IKJBWëËLBAÄJBVÁ.'},
{'Û yOZAÑOFXihXåÊNèáRæ&ùjARÚ.'},{'Û OîòEåTFİXeEåBHBDFtPòÓ+.'},
{'Û OîJFTPO*HpJÍç^rFBKhîJ[ sÇ.'},{'Û OîòE&TFXihÑu^ZëTPÍÙT.'},
{'Û OîJFT@B@ÚViZpIEùUCAyBáJpIVçÎ.'},{'Û OîòEDeFXihOWàÒÒFwÏEÄÌAÃCED^.'},
{'Û OîJFTRVyOù XJôÃIjVÅG÷jVÍ DCEÊ&ö.'},{'Û OîòEJLFXiWMJ Vùq ÔÅRÁR+á.'},
{'Û OîòEK]FXiWZİáöëÄHDFAÙUPHRCê.'},{'Û OîJFTrÕ KJëÔAAzÁÒßEOp&ö.'},
}local cS={{'÷Á[@EÁqäMriÖWÓ+.'},{'Ğ¥NÒFwÆËÉêNİåT.'},{'ûì! Ğ“CTOê? øPXFs{|}GıÊhÿÁ Oü.'},{'Ğ¥TNGúÒÚESVíÑwVù.'},{'÷Á[ôLÕèoÔFQEtÒS^.'},
}local c0={{'Ğ¢=G÷]FTŞWÓ+hğMW.'},{'ûĞr^?ü ÀX^RCGĞ­wAİuù.'},{'ûĞ—=öGĞœÉÑw+ OîJGúÒæCÉSü.'},{'õÙEN[rV]hÙù.'},{'ûĞ£èUÒ@ŞLüGøSVEÄ.'},
}local cT={{{'û{Ğ ~Z[|Ğ ~Zd} ÒÔFB×GıJC@*ÔAÉ{J|J}FA&ÏFÅi Ãfëiü.'},
{'ûĞ¯   {w}. {À|À}  ö,   ü.'},{'ûødŞèQLAEtHGĞœU òN UtFKíÉêöü.'},
{'ûúù XSFy  {DJ|DJ}èT^GĞ£WÓ+hAÅCàÎü.'}},{{'ûõèY~áA{LJ|LJ}ÜYGĞ£NSAFHC~]GĞ¢XFFæC^Ó+ü.'},{'û{÷yOö|÷yOö}*VùGøCÌfèU ÃIJTü.'},
{'ûÀEÓÌU æëËGĞ BU =NqÉØM[ü.'},{'û{Àö|Àö}P iGõr+t FEäCLØü.'}},
{{'ûú= {Ú|Úà}ŞÈBiGĞ‘ZNP T×Ft~×P ÅGĞ˜rÁ@æGıErRC=öF{Å|Å}  ZA{Î|=}ü.'},
{'ûĞ‘ŞèU@ÅF~YZ@UÏqäJGıUÏRCJGĞ–JFwu@NFwJü.'},{'ûúoÜ~è SA~ï G÷Òr  {Êö|Êö} FßJü.'},
{'ûĞ¯ {iS|iS}F{u|uà}q~o O {ÄDJ|ÄDJ}ëyO&G÷yO&CDOü.'}},{{'ûĞ•DI{SV|SV}FXe @Er**pGøCXOöGÀL DJ eü.'},{'ûĞ‘ORCOVzÊNWE]@ÇINGĞ˜-BÃ&ùGĞ›Ã&ùBêßZü.'},
{'û{Ğ‘ö|Ğ‘ö}  ~]fwÁŞCFB {äJ|äJ}ü.'},{'ûõOWîJÍL[GĞ¯ {LÏ|LÏ}fRtÍçCÉæü.'}},
{{'ûĞ¥WGøçFy éAòA&wÉMJü.'},{'û{úàÊö|úàÊö}ë^ŞP~GøUEÆåùGÀÓríÆåùü.'},
{'ûĞ•AwE]WM[FXBØÁ? úFOêFCOJ*Eü.'},{'û÷T T@Åf {DÙ|DÙÊ}GĞ¢çEFBwàÇü.'}},
}local bu={0,18,32,46,60}local a_={{{'û÷TMCÃ]:@UAZAK?ü'},{{{'ıUGÀéhÒÚBËö'},3,{'ûÀéRCäêöGĞ—QEêörÔ]ü.'},nil,'56','1'},{{'À'},4,{'ûĞ˜ Ò {J|J}GÀX^*HBåü.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? ĞœU yßÉOÊöüGĞ˜ OîÊN@EL.'},nil,'3'}}},
{{'û{o} Á   ö:  . ÷?ü'},{{{'÷ÚàÌFÔAÉK+Ô'},4,{'Ğ§LÕR+Sö@CÔAÔP*zæGõj*L+ö ù.'},{satiety=4,mood=3},'15'},{{'÷=JBKMCi'},5,{'÷MNGĞ‘+NGĞ‘à~M.'},{craft={11,1}},'24'},{{'÷*ÁOAÉÊÌ'},1,{'ûĞ“ÅDßÄ ÁGøFæNFA]ü.'},nil,'4','15'}}},
{{'ûúYMCu? õLïFÚBuM[@æGĞ˜AÚBuM[ uü.'},{{{'Ğ‘'},7,{'Ğ—uPLï[ôLÕÒAFFtÍ.'},nil,'12'},{{'ıÊCäØ'},6,{'ÀHéAyFQEÚViZ.'},{energy=-4,mood=5},'35'},{{'ĞœÉj^RU'},-2,{'û÷O+ÙØüGĞ£~Mr@æIOEAŞe.'},nil,'4'}}},
{{'ûşr-ÊtF{m}ôÃÎhÑ?ü'},{{{'Ğ§ÃÎF=çEöNrYN'},5,{'÷Á[qÚÊN[.'},nil,'56'},{{'õiNFTP'},2,{'ûĞ¢! ÷UŞRdÒuğFBAYDü.'},{stress=2},'3','4'},{{'Ğ¯ EKMCÉViö'},2,{'ûĞ£]G÷Ë]Fß]ü.'},nil,'24'}}},
{{'ûĞ£èU Ù&hZNPÒQGÀÌBÅD=FßÑ„N eü.'},{{{'Ğ˜!'},7,{'Ààòy:PR*ÌF{u|=}R ùUj.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯ÍPÍÑ„NqO@^'},5,{'Ğ¢qSJGĞ¤oJ =NÍÑ„Nù.'},{satiety=12,mood=5},'35'},{{'ø öö '},0,{'ûĞ˜ uPdFFæü.'}}}},
{{'û÷ NÍHÖYqKA ùGĞ§wtWîQ?ü'},{{{'ÀDIM[FùRËBÉUN['},6,{'Ğ§LÕè[ùW N sêAFAÌI^ =N@H.'},nil,'14'},{{'ÀDIKäNFÅA'},4,{'{ú|ú=} sÊN[fûõXqXùèhÜViZGÀOêFu J[ü.'},nil,'2'},{{'ø Á '},-3,{'ûõL]GĞ¯qOJ{|}RCESü.'}}}},
{{'ûĞ¯ÒÔ DA{=pJ|=pJ}GĞ§NCDHğGÀHÃ?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„BB~=FßpU.'},{mood=4},'1345'},{{'Ğ›CêCKMQFÜàj'},4,{'ÀLWd D:RÏEÉOyOFßOØ.'},nil,'4'},{{'Ğ¢çEÉD'},-4,{'Ğ›DéWàÊN[PNñEApsNRÏê.'},nil,'2','15'}}},
{{'ûÀXL{|}İSÁGÛRC=~Z? şiÄF@ü.'},{{{'À^IKpQ'},8,{'şSÁ JP &ùGÀtFÉyêN[.'},{energy=-6},'126'},{{'ıÈ$2ë'},8,{'Ğ‘LÁFONqspÊN@YëDUó'},{cash=-2},'1'},{{'øC=~Z'},1,{'û÷@FViöGĞœæNFuWjŞÁü.'}}}},
{{'ûõXWTMFstPPÁ ÑwSN? õDÁFMFMNü.'},{{{'Ğ¥Fyô-wáJÓ'},6,{'ıYEYMGûĞ¥ehXNGĞ¯ {O|O}ü.'},{mood=3},'124'},{{'À'},4,{'ûõX! Ğ˜WLùC ü.'},nil,'26'},{{'÷  ö'},5,{'ıJCNCÃGĞ›ÏCÉDJFßDJEÌSó'},{stress=-6},'35'}}},
{{'ûÀ^æNCuÃATÑ„? úèJUğGøBe ÑCD×NÍçü.'},{{{'øÁ'},9,{'Ğ¨TÑ„@uÌÙGĞ›Ã&ùBKDOJBiJ].'},{energy=-14,mood=3},'25'},{{'øÁÜÅíB$3'},6,{'Ğ“År TÑ„ ~]hÅhAKXSëd y.'},{cash=-3},'6'},{{'÷oBYM'},-2,{'ûĞ£ TÑ„BæüGøÌÁ ~o{|}.'}}}},
{{'ûÀOêFwÄ ÿNCÚQöRÃ? Ğ˜AUGĞ“eWKMü.'},{{{'Ğ˜ÿ ö '},5,{'ìBy Ñ^ =NP[ŞÙùGĞ¢AACySp.'},{mood=2},'16'},{{'ĞœÉA e'},4,{'ûõCÜViÇGĞr^rËöPiöôËü.'},nil,'4'},{{'Ğ­wÄ*+àN?'},3,{'şNFÁ[FVBTN.'},{mood=5},'35','4'}},'alone'},
{{'ûÛP+I=J&GÀÁRCVÃ?ü'},{{{'øCäêö'},6,{'ûìK&üGĞ˜*OBsK=N.'},nil,'124'},{{'÷äèJUğFL@W'},5,{'÷Á[FAK-ÙùÒLIKiN.'},{mood=3},'356'},{{'Û EsQ? ÀÚVi'},7,{'Ğ ViPS@SÎGÛŞJFC öhÁ.'},{stress=3},'26'}},'boss'},
{{'ûĞ•AP DòÑHFôÏERJ?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢tßRdFÑwÄPL]GĞ“YÓèhÃü.'},{fame=1},'126'},{{'÷WfKÍ sQ'},4,{'ûĞ¥XI-wÃ]!ü'},{mood=3},'35'},{{'øCêhÚ'},3,{'ûõXÒğCAïÎGĞ–JF&ÚBÉÚàö[ü.'},nil,'4'}}},
{{'ûõOASÇÍHÖËMFUBSMÍHÖOGşÚEQ?ü'},{{{'õ'},4,{'ûĞ¯ {[|d}FwÄÒWTNüGĞ“dM*H.'},{craft={12,1}},'2'},{{'Ğ–UfuBÙ'},5,{'ûĞ˜ÜHüFÚàN[ {u|=}.'},nil,'135'},{{'úFEL+'},4,{'ÀEÁÎ eFEÁÎWtG÷Dt.'},nil,'6'}}},
{{'û÷OtP ğ? øBoLÌGĞ˜LÌfKYàOü.'},{{{'Ğ˜OtPLÁ'},3,{'À BdGúCDeÎ yÑŠZAr+MS.'},{mood=5,energy=-3},'246'},{{'À'},6,{'Ày+B eFwjRJÊöôö.'},{satiety=5},'135'},{{'Ğ¯P sÎCÉOö'},1,{'ûĞ¨ğ? ĞsÎ?ü úö[@Cğ.'}}}},
{{'ûĞ“ViÇFN Y~= GÛ@HBsdÙ?ü'},{{{'ìdFÚrSM['},8,{'õHŞPdèUCHqçCÅ.'},{cash=-2},'12'},{{'ĞÓIÉjÁï'},2,{'ûĞÓIN CLÁüGıÁ@BKU.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀzMCXBÙuü.'}}},'autumn'},
{{'ûĞ¯ {Z|Z}ŞYM[GìOGĞ˜A=ÈÏQGĞ§wDO?ü'},{{{'øCçÌIÕ sd'},5,{'÷MN sdGìdWXMP XNGĞ UEÏQ.'},nil,'24'},{{'Ğ£çÌFI~='},4,{'Ğ§LÕR+Sö {u|=}ë^ CÃFßÜiP^.'},nil,'15'},{{'Ğ‘ÏÈÃ?'},7,{'ıyòET&GúOßÙ.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£êFçEÉNü.'},{{{'Ğ£Ö['},6,{'ûÛŞdÎhùGì~MCÿü.'},nil,'1356'},{{'÷îÈT Ã'},2,{'ûĞ£JüGĞ¢tLQBİ^QCêNëO.'},nil,'24'},{{'Ğ¯P Ñ^RCOOö'},3,{'ûĞ£ÎhXNGÛF=MFUQü.'}}}},
{{'ûĞ§wPWdAÜiÿÏE^?ü'},{{{'Ğ›öFK^@ËU'},5,{'ûÀOZ]GĞ¯Í {d|dà}PUCAö I{JS|JS}ü.'},nil,'126'},{{'ú'},5,{'ıNPÌILGÀHÿN[ sØ.'},{mood=2},'45'},{{'ı'},2,{'ûĞPXqÃÎhSVü.'},nil,'6','1'}}},
{{'ûÛèÉLBpZpGÛ*HêòÉÏECXü.'},{{{'Ğ˜ Á?'},5,{'ûıeGĞ¯ {iVJ[|iVJd}@EÔBAÉ{ÄJ[|ÄJd}ü.'},{mood=4},'356'},{{'À'},4,{'ûøÏGşX áJ[@VYUü.'},nil,'14'},{{'÷Îİ@Uj'},3,{'ûş ?ü'},nil,'2'}}},
{{'ûĞ¯WJ{|}FjRSÏGõMCÅ@YàHFXêMCÚê-&ü.'},{{{'õÇIAKà~M'},2,{'ûĞ¢çEjCRCViMü.'},{cash=3,mood=2}},{{'úîQ['},6,{'ûĞ“iGĞ¢ÚBXIKüGĞ˜ DMÒSË.'},{satiety=25},'24'},{{'úö'},7,{'Û*LYYAHÊGıYàåôÃÎó'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûıNAOÊöFXËBLÔ[@UGĞ§wÄWØÜViM?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ÒæGúAÉñÇ:*BOXNFBUÏRNü.'},nil,'2'},{{'Ğ˜ '},5,{'û{ì|ì}GĞ¢LUCèU ÃFäùUVRNü.'},nil,'14'},{{'ú@+AĞœes'},5,{'ûĞRJÚAXİÚ?ü'},{mood=4},'35'}},'kids'},
}local cU={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}L.LIKE=cU
local eq={{'work',{'ú '}},{'town',{'ú '}},{'life',{'Ğ däÖE&'}},{'joke',{'À'}},
{'gossip',{'Ğ§wViÇ ö?'}},{'complain',{'ÀæJVQ['}},{'advice',{'÷äÖVN'}},{'praise',{'÷îÈzÇ]'}}}local d7={{' et@'},{' '},{'Á'},{'  '}}
local function av(ae)return ae.cid..':'..ae.name end
function L.temper(ae)return ae.tr or 1 end
function L.moodOf(ae)local C=ak(ae.cid*31+#ae.name*7+ae.slot,F()+77,10);return C<=3 and 1 or C<=7 and 2 or C<=8 and 3 or 4 end
local function ce(ae)local v=p.Cities()[ae.cid]
local z=aK.econState and aK.econState(v)return{npc=ae,p=b.person,t=v,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=z and z.mult or 1}end
local function bH(v)local c8,N=nil,1e9
local g,A=p.xy(v.cells[1])for K,ar in ipairs(p.Cities())do
if ar~=v and not ar.ghost and ar.cells[1]then local s,y=p.xy(ar.cells[1]);local Q=math.abs(s-g)+math.abs(y-A)+ak(K,F()+3,4);if Q<N then c8,N=ar,Q end end
end
return c8
end
function L.fill(...)return(c.F[5054]or c.cold(5054,function()return aK,W,e,O,aM,w,L,b,p,k,bB,bH end))(...)end
local function cx(...)return(c.F[5055]or c.cold(5055,function()return b8,L,ce,k end))(...)end
L.pick=cx
function L.advice(...)return(c.F[5056]or c.cold(5056,function()return aK,b8,aL,e,L,b,p,ce,bH,F,ak,E end))(...)end
function L.open(ae)ae.tr=ae.tr or 1
aM.selectedNpc=ae
L.ask,L.said,L.list=nil,nil,nil
L.line=cx(cP,ae,ae.tr)b.err=nil;b.screen='talk_npc'end
aM.openTalk=L.open
c.mods.social.openTalk=L.open
local function eR(h,cs,fG)h.mood=R((h.mood or 60)+cs,0,100);h.stress=R((h.stress or 0)+fG,0,100)end
local function fa(ae,f)local a=aL.addContact(ae.name,ae.role,ae.cid,0);a.trust=R((a.trust or 14)-f,0,100)end
function L.say(...)return(c.F[5057]or c.cold(5057,function()return bN,cR,aL,e,cS,cT,cU,be,c0,bu,aM,L,b,k,eR,bB,av,fa,B,F,cx,ak,E end))(...)end
function L.question(ae,f)local g,Y=ce(ae),{}for K,Q in ipairs(a_)do
if not Q[3]or b8[Q[3]](g)then local cw;for X,q in ipairs(L.seen)do cw=cw or q==100000+K end;if not cw then Y[#Y+1]=K end end
end
if f==nil and#Y==0 then return end
local K=f or Y[k(#Y)]L.seen[#L.seen+1]=100000+K
if#L.seen>60 then table.remove(L.seen,1)end
L.ask=K;L.askText=L.fill(a_[K][1],ae)end
L.questions=#a_
function L.answer(...)return(c.F[5058]or c.cold(5058,function()return a_,c,aL,e,O,L,b,R end))(...)end
local function bE(...)return(c.F[5059]or c.cold(5059,function()return W,e,aM,L,b,B,F end))(...)end
local function fb(...)return(c.F[5060]or c.cold(5060,function()return aL,e,aM,L,b,p,R,F end))(...)end
local function e4(ae)local h=b.person
if F()-(aM.helpedDay[ae.name]or-99)<14 then b.err=e('Ğ­X@ÅR+ßjrÚGÀ~æMCÅR+S.');return end
c.tx(function()aM.helpedDay[ae.name]=F();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(e('ı'),ae.name..e(':@Æ^Uêù.'))L.said=nil;L.line=e('ûı@ÅBÉJGĞ—jYöWVüGĞ ^UêùŞPd.')
end)end
function L.give(...)return(c.F[5061]or c.cold(5061,function()return c,aL,e,L,b,R,D,av,P,F,E end))(...)end
local function au(...)return(c.F[5062]or c.cold(5062,function()return a_,e,d7,aM,w,eq,L,b,R,D,e4,av,bE,fb,B,P end))(...)end
local cZ={{{'û{h},   ö , Ñ  :  ${a}. ı  ö ö,     . õ   ü.'},
{'ÀzÁRöFÁ ËGûĞ—GõCOG${a}FAWVBSVGújôLÕ@C+SFÉjü.'},{'ûşeBsYSFBuBRdİiZùBAOLGøBNL=Bïß${a}FLÕ@C+SAOMöü.'}},
{{'ûĞ¥oPDZôt~×ëÃ&ùGĞ§t~×RCJN[FBRCGøU JÚ ${a}ëC+Sü.'},
{'ûĞ›^@LMèAoDÅUFÕR *HDESVP Ñ„G${a}FAÄËöGÀi[?ü'}},{{'ûøöWÑŠJBåGõ*^WfMP ÚeGúoP~]FNCÅAA${a}ëØü.'},
{'ûÀIOJZdFNAÇP Gş ÃFoBÃFïÎ ÅAA${a}ëÅü.'}},{{'ûĞ¢ÁÿBLÕNGõÿhAØsFAThié "áe]FÑwjÇ"GøÎ ÅAA${a}ëSÏü.'},
{'ûşZ*&]GıÁØFK^ôwNÁhÑG${a}ëtAA~ËÜÅTFAKæIÃ?ü'}},{{'ûìBWÆÑjUFBèUWUGÀáIBU? Ğ¢LÇIC${a}FÉ=ü.'},
{'ûĞœUròNStëÊFBDLÜViMf"Ğ–UMÌIPÓÌU"GÀ~UF? Ğ­w${a}ÒØü.'}},{},}function L.request(cy,de)
local Y=cZ[cy.tpl or 0]if not Y or#Y==0 then return de end
local d=(#cy.name+(aM.lastReqDay or 0))%(#Y+1)if d==0 then return de end
local q=w(Y[d]):gsub('{h}',bB(b.person.name)):gsub('{a}',tostring(cy.amt))return O.say({q,q},{})end
L.pools={HELLO=cP,SAY=be,BAD=bN,JOKE=cR,LAUGH=cS,SILENCE=c0,LIFE=cT,ASK=a_,REQ=cZ}
local function bJ()L.askDay={};L.seen,L.known,L.gift,L.last,L.ask,L.line,L.said,L.list={},{},{},{},nil,nil,nil,nil end
c.reg('talk',{reset=bJ,week_end=function()for d,N in pairs(L.gift)do if F()-N>30 then L.gift[d]=nil end end;L.askDay={}end,
extra=function()return{s=L.seen,k=L.known,g=L.gift}end,setExtra=function(g)bJ();L.seen,L.known,L.gift=g.s or{},g.k or{},g.g or{}end,screens={talk_npc=au},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,aK,aL,W,O,ac,bf=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local S={w={},sold={},line=nil}
b.Goods=S
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local function cr()return b.year*12+b.current()end
local an=ac.catalog()local bq=#an+1
local cc={{{'ÀHA åT'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  ö'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'øoíBDCdGĞ–X*H.'}}}},
{{'şÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ø  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'şÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢ '},0.1,0.2,2,0,1,1,70,{'øLÄ -9FuMPWuf~HDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'şeíuÑ„N'},0.4,0.8,4,1860,1,2,75,{'ı . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ—RKZ Eó'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘Ôí='},1.2,1.0,5,0,1,2,65,{'ø -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'şTRDT'},0.8,0.7,3,0,1,1,70,{'øLÄ -20FeC-4GĞ£H D]'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'øÔEÉ=ÓIq$3.'}}}},
{{'Ğ¢qÅT'},0.2,0.3,3,0,1,1,80,{'øLÄ -10FeC-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ş '},1.6,3.0,14,0,2,1,70,{'À^ ÏCÆ15%GÀLöR+Sö Ô'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—hCYNGĞ›N^ MÍÕ@S'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'õNL*zLZP qÁPR.'}},made={9}}},
{{'Ğ¨ÁV*Qé'},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'øLÄ -1PR+SöGĞ›öM áQ[PÜá'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—u áJ[Pô*zæGĞ•Òj ó'}}}},
{{'Ğ‘ '},0.1,0.8,3,0,2,1,55,{'õ   +4  ö'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'ıAZA~Yu'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§ö  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘MUÎRi'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'ÀiÕJpFKíZAÄNIó'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ø +3  ö,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷Ó+AKDòÒGÀX^RCÒ.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ı:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'Ğ Á'},5.0,14.0,30,1926,3,1,55,{'ı:  +3. ø:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ı:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨=èoT'},9.0,25.0,38,1870,3,1,50,{'ı^f$2.5PR+SöF~HDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'øLÄ -2PR+SöGÀHåÈy]'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœQPWtI~V X ÁíÓ+.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  ö, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤XOŞJGõirJP TFßTÍŞPO.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'ı^f+BCÆ$1PR+SöGĞ‘ÊNFN'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'ÀzPïGĞ‘HIXODÁ.'}},made={16,15}},1975},
{{'Ğ¤ËPÜi'},3.0,10.0,4,0,3,1,55,{'ı:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤ËWHZ ÙDGĞ“ViÇF-BØTGĞ˜A-Bd.'}}}},
{{'şXPİio'},3.2,9.0,2,0,3,1,40,{'ø -3,  +3. Ğ•  $0.7  ö'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'şXPÒAdB]AKZ EÊ^.'}},lose={1,{'şXŞÁ*ESjGşÚBñÁ[FÉîJ.'}}}},
{{'øÅÎCd'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›ö '},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'õÒYCäZFXihdGĞ§dVŞCÉ.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  ö,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'ÀòKGĞ›ÄGÀHhæC Ä.'}}}},
{{'Ğ ^×PÒÁÒ^'},1.5,2.0,5,0,4,1,70,{'ø +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷i& ×XV'},0.3,0.3,3,0,4,1,60,{'Ğ¨ ö ÿ: +20%. Ğ— 12  ö'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷jMSINV~'},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  ö, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'ı^&h&'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ø   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷~ suV'},1.4,1.5,12,0,4,2,45,{'À +1  ö, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'ÀVU=İ&'},0.7,0.9,5,0,4,1,60,{'ş +1,  +4  ö. Ğ‘ö '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷*EV^ ù*zÓIKeM.'}}}},
{{'Ğ£ Ñ'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  ö, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'Û*HñZAà E=UAÙ].'}},made={23}}},
{{'ÀÔ~MS'},0.3,0.4,3,1850,4,1,65,{'Ğ dîÊN EWÓ+&Üeê'},{k='now',fx={mood=2},guide=true}},{{'ĞœDBéiBĞ¤T'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ı   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœDBîJdIOGĞ¥eFD.'}}},1962},
{{'õ'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  ö, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£KMSÎCTÙ'},0.1,0.1,5,1860,5,1,70,{'øLÄ -25F~HDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'ÀeéÍ~HD'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘oq~'},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'Ğ CLQğ'},0.2,0.3,2,0,6,1,80,{'Ğ¤ÌğhÅ:RLÄ -2PR+SöF12R+S'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ş×ÎhÑ„='},0.4,0.4,6,1900,6,1,60,{'øö  '},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'õ   +5  ö. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢LÓ ï ÔzGĞ­wAÏEK+&CV.'}},made={22,16}}},
{{'Ğ‘ ù'},0.3,2.0,2,0,7,1,70,{'À~HGĞ§LÕR+Sö sN'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ı :  +6. õ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„eÊôT'},0.3,0.6,7,0,7,2,45,{'À~H@WØGĞ¥ÅT'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§íOZdIÆDGĞ§ÁF].'}},made={17,25,16}}},
{{'÷L=ÍH'},0.1,0.1,30,0,7,2,40,{'ı . ú +8%. Ğ— '},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘HIODÏïdGĞ˜AÁ ODÏïÙ.'},city=2},made={5}}},
{{'Ğ›XLÎhZN'},0.0,0.0,2,1860,7,1,80,{'ÛåÊN TW+GúßÓ+'},{k='now',lottery=true,fx={}}},{{'ÀQÎ*&'},0.5,0.6,3,0,7,1,100,{'ĞœÃ=ÜiáGõ@ÅÜeê@e'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“o=WDT'},0.2,0.3,2,0,7,1,100,{'ĞœÃ=ÜiáG÷Ó+AÁRCöÇ'},{k='gift',n=200,g=1,like='35',here=1}},{{'ş '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'şÅ]Pe&'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ Õ= QT'},0.6,1.0,8,0,7,1,100,{'ĞœÃ=ÜiáGĞœDLjROM['},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ğ“iÎhJj'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'õ '},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷à]Ræ'},0.2,0.2,7,0,7,1,100,{'ĞœÃ=ÜiáG÷yÌ+&ŞÊN'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'õUCèeğ'},0.8,0.8,4,0,7,1,100,{'Ğœ . ø +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÅDJÎh'},1.1,1.0,12,0,7,1,100,{'ĞœÃ=ÜiáGĞ‘ÿCß'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'õ CKîJÓIÊCÙùGĞ£DJó'}}}},
}local i,a6={},{}for X,f in ipairs(cc)do
local H=#an+1
an[H]={H,f[1][1],f[1][2],f[2],f[3],f[4],f[5],f[6]==1 and 1 or f[6]==5 and 7 or 3,nil,f[11]}f[10].dep,f[10].class,f[10].seen=f[6],f[7],f[8]i[H]=f[10];a6[H]=f[9];ac.SLOT[H]=f[10].on
end
S.G,S.first=i,bq
local d9={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local dX=#cc
cc=nil
local dY={{'Ğ•'},{'ú'},{'ı'},{'ş'},{'Ğ'},{'ı'},{'À'},{'÷ '}}function S.dep(H)return i[H]and i[H].dep or d9[H]end
local fi=ac.note
function ac.note(H)return a6[H]and w(a6[H])or fi(H)end
local function dt(v,l)if l.made and v.now>0 then for X,Q in ipairs(v.items)do for X,x in ipairs(l.made)do if Q==x then return true end end end end
end
local function cC(v)local dm=v.cells[1]
for N=1,6 do local V=p.near and p.near(dm,N)or nil;if V and p.W(V)~=nil then return true,p.W(V)==0 end;if V and p.stream and p.stream(dm,V)then return true end end
end
S.wet=cC
function S.stock(u,N,aU)local v,l=p.Cities()[u],i[N[1]]if not v or v.ghost or b.year<N[7]or(N[10]and b.year>N[10])then return 0 end
if l.here then return u%10==l.here and 4 or 0 end
if dt(v,l)then return 6+u%4 end
if v.class<l.class then return 0 end
local cF=p.Z(v.cells[1])local aS=l.seen-(v.class==1 and 22 or v.class==2 and 6 or 0)if l.south then aS=aS+(cF==3 and 45 or cF==1 and-22 or 0)end
if l.zone and cF~=l.zone then aS=aS-40 end
if l.sea then local J,q=cC(v);aS=aS+(q and 45 or J and 10 or-35)end
if l.warm then local x=aU%12;aS=aS+((x>=4 and x<=9)and 25 or-35)end
if(ak(u*97+N[1]*13,5,100)+ak(u*89+N[1]*7,aU,100))/2>aS then return 0 end
return 1+ak(u+N[1],aU+9,4)+(v.class>=3 and 2 or 0)
end
local dn,fU=ac.initTownState,ac.unpackTownState
function S.restock(ag)local aU=cr()if ag.stock[0]==aU then return ag end
local dh=dn(ag.cid)for X,N in ipairs(an)do
local H=N[1]if i[H]then ag.stock[H]=S.stock(ag.cid,N,aU)else ag.stock[H]=B(ag.stock[H]or 0,dh.stock[H]or 0)end
end
ag.cash=B(ag.cash or 0,dh.cash);ag.stock[0]=aU;ag.dirty=true
return ag
end
function ac.initTownState(u)local ag=dn(u);ag.stock[0]=nil;S.restock(ag);ag.dirty=false;return ag end
c.mods.items_housing.initTownState=ac.initTownState
local bI=ac.localPrice
function ac.localPrice(...)return(c.F[5063]or c.cold(5063,function()return i,b,p,dt,B,bI,ak,E end))(...)end
function S.payout(v,H)local N,l=an[H],i[H]local h=ac.localPrice(v,N)
if not l then return B(1,D(h*0.55))end
if l.here then return B(1,D(h*0.8))end
local ba=l.n and S.w[H]and R(S.w[H]/l.n,0.2,1)or 1
return B(1,D(h*(l.keepPrice and 0.75 or 0.5)*(l.keepPrice and 1 or ba)))end
function ac.sell(...)return(c.F[5064]or c.cold(5064,function()return c,an,S,ac,e,bf,b,p end))(...)end
local eB=ac.buy
function ac.buy(u,H,bh)local fr=not bh and ac.canWear(H)local aN,ff=eB(u,H,bh)if aN and fr then ac.tidy();b.err=e(an[H][2],an[H][3])..e('fËUEAORNFíy~=.')end
local l=i[H]if aN and l and not bh and l.n and(ac.bag[H]or 0)==1 then
S.w[H]=l.n
if l.start then O.fx(b.person,l.start,{})end
end
return aN,ff
end
function S.take(H)local f=ac.bag[H]or 0
if f<=0 then return false end
ac.bag[H]=f>1 and f-1 or nil
S.w[H]=f>1 and i[H]and i[H].n or nil
return true
end
function S.use(...)return(c.F[5065]or c.cold(5065,function()return c,an,aK,i,S,ac,aL,e,O,w,b,p,R,k,P,E end))(...)end
local function fQ(H,bF)if(ac.bag[H]or 0)>0 then return'bag'end
if i[H].home and bF and(bF[H]or 0)>0 then return'home'end
end
local function e9()local a,h=p.S(b.hero),b.person
if not a or h.housing=='none'or h.homeCid~=a then return nil end
local ag=bf.activeTownId==a and bf.activeTownData or bf.swapActiveTown(a)return ag and ag.locker
end
function S.bonus(ax)local f=0
for H,Q in pairs(ac.bag)do if Q>0 and i[H]then f=f+(i[H][ax]or 0)end end
return P(f,30)end
function S.has(ax)for H,Q in pairs(ac.bag)do if Q>0 and i[H]and i[H][ax]then return true end end return false end
function S.liking(H,dK)local l=i[H]return l.like and l.like:find(tostring(dK),1,true)and 2 or(H+dK)%5==0 and 0 or 1,an[H][6]
end
function S.gifts()local Y={};for H,Q in pairs(ac.bag)do if Q>0 and i[H]and i[H].g then Y[#Y+1]=H end end;table.sort(Y,function(s,y)return an[s][6]==an[y][6]and s<y or an[s][6]>an[y][6]end);return Y end
function S.tip(u)local v=p.Cities()[u]
for X,N in ipairs(an)do
local l=i[N[1]]if l and l.here==u%10 then return e('ûĞ‘ , : '..b.lower(N[2])..'. õ      ü.')end
end
end
local fS={}function S.week(h,bk)local bF,ah,bz=e9(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local v=p.city(b.hero)local aT,x=b.heat(b.hero),b.current()local V=b.Jobs and b.Jobs.current
for H=bq,#an do
local l=i[H]
local aA=l.k~='now'and fQ(H,bF)if aA then
local fj=not(l.hot and aT<24)and not(l.cold and aT>0)and not(l.hands and not(V and(V.load or 1)>=2))and not(l.water and not(v and cC(v)))and not(l.home and not bF)if fj then
for d,n in pairs(l.wk or{})do ah[d]=ah[d]+n end
if l.craft and(l.craft[2]<=2 or F()%(l.craft[2]*7)<7)then bz[#bz+1]=l.craft[1]end
if l.bad and k(100)<=l.bad[1]then O.fx(h,l.bad[2],{});b.log(e('õÿ'),w(l.bad[3]))end
end
if aA=='bag'then
local e1=l.lose and k(100)<=l.lose[1]and not(l.lose.city and(not v or v.class<l.lose.city))and not(b.jailed and b.jailed())
if e1 then S.take(H);b.log(e('õÿ'),w(l.lose[2]));if bk then bk.note=w(l.lose[2])end
else
S.w[H]=(S.w[H]or l.n or 50)-1
if S.w[H]<=0 then
S.take(H)b.log(e('õÿ'),e(an[H][2],an[H][3])..(l.dep==4 and e(':*HM×EAX×EÓ+.')or H and l.warm and e(': .')or l.dep==5 and e('fsuZÓ.')or e('fXZEØÁ.')))
end
end
end
end
end
h.mood=R((h.mood or 60)+R(ah.mood,-5,7),0,100);h.stress=R((h.stress or 0)+R(ah.stress,-7,5),0,100)if ah.health>0 then W.heal(h,P(2,ah.health))end
h.energy=R(h.energy+R(ah.energy,-8,8),0,100);h.satiety=R((h.satiety or 50)+R(ah.satiety,0,14),0,100)
local a=ah.cash+(S.cents or 0)local dP=a>=0 and D(a)or-D(-a)S.cents=a-dP;h.cash=B(0,h.cash+dP)for d=1,P(2,#bz)do if W.craftLevel(h,bz[d])<45 then W.gainCraft(h,bz[d],1)end end
local aU=cr()for d in pairs(S.sold)do if tonumber(d:match('^%d+:(%d+)'))~=aU then S.sold[d]=nil end end
end
local fF,ft=W.stepEnergy,W.illnessRisk
function W.stepEnergy(h,a)local z=fF(h,a);if(ac.bag[bq+10]or 0)>0 then z=math.ceil(z*0.85)end;return z end
function W.illnessRisk(h,ax)local C,aZ=ft(h,ax)local x=b.current()if(x==12 or x<=2)and((ac.bag[bq+11]or 0)>0 or S.has('warmth'))then C=B(1,C-2)end
return C,aZ
end
function S.used(...)return(c.F[5066]or c.cold(5066,function()return an,dX,bq,i,S,b,p,B,cr,ak,E end))(...)end
function S.buyUsed(...)return(c.F[5067]or c.cold(5067,function()return c,an,i,S,W,ac,e,bf,b,D,B end))(...)end
local function fz(...)return(c.F[5068]or c.cold(5068,function()return an,dY,i,S,W,ac,e,bf,w,b,p,D end))(...)end
local function bJ()S.w,S.sold,S.cents,S.d,S.line={},{},0,1,nil end
c.reg('goods',{reset=bJ,week_end=S.week,extra=function()local q={};for d in pairs(S.sold)do q[#q+1]=d end;return{w=S.w,s=q,c=E((S.cents or 0)*100)}end,setExtra=function(g)bJ();S.w=g.w or{};for X,d in ipairs(g.s or{})do S.sold[d]=1 end;S.cents=(g.c or 0)/100 end,
screens={shop=fz},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,aL,W,O,aE,aB,aq=b.World,b.Know,b.Hero,b.Scene,b.Week,b.Jobs,b.Transit
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local a0=25
local I
local function aF()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
I=aF()local m={}b.Band=m
function m.get()return I end
local c1={{{'øHÎCÌ&'},0,2100},{{'õJqH×'},0,1950},{{'ıVhiÃ'},1850,2100},{{'ı'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'ĞiT*Ì'},1955,2100},{{'Ğ­H=èT'},1980,2100},
}local cQ={{''},{''},{''},{''},{''},{''},{''}}local aR={{''},{''},{''}}local d8={{'Ğ¢At~='},{'À&hOÊ'},{'÷ñÎPNL'},{'Ğœ+Îh&'},{'÷Ó+A&'},{'Ğ›ÎCDYå'},{'õeC&'},{'ìd]P~'},{'Ğ  '},{'ÀYÎPu'}}
local em={{'À'},{'Ğœ'},{'÷'},{'ø'},{'Ğ‘'},{'÷'},{'õöÁ'},{'Ğ§'},{'÷'},{'À'}}
local en={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local a1={{{'øBÙùF Ñ„u='},40,0,30,1,0},{{'şÑ„'},70,3,90,1,0},{{'ş'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}m.HALL=a1
function m.fame()local s,y=0,0
for d,v in ipairs(p.Cities())do if not v.ghost then s=s+(I.pop[d]or 0)*v.class;y=y+100*v.class end end
return y>0 and E(s/y*100)or 0
end
function m.rank(G)G=G or m.fame()return G>=60 and e('')or G>=35 and e('Á')or G>=15 and e('d =öPİO')or G>=4 and e('ÃÎCöù')or e('dríÉ=ö')
end
local function by(h,f)return R(E(h),0,f or 100)end
local function bw(u,f)if not u or not p.Cities()[u]then return end
I.pop[u]=by((I.pop[u]or 0)+f)if I.pop[u]==0 then I.pop[u]=nil end
end
m.addPop=bw
local function fC(u,f)local g,A=p.xy(p.cityHex(u))
for d,v in ipairs(p.Cities())do if d~=u and not v.ghost then
local s,y=p.xy(p.cityHex(d))local bA=(s-g)^2+(y-A)^2>(b.year>=1925 and 144 or 64)if not bA or b.Great and b.Great.mast()then bw(d,f*(bA and 0.15 or 0.3))end
end end
end
local function bG(f)for X,x in ipairs(I.m)do x.h=by(x.h+f)end end
local function aQ()return W.craftLevel(b.person,a0)end
local function a3()local q=aQ()*0.5;local f=0
for X,x in ipairs(I.m)do f=f+x.s end
if#I.m>0 then q=q+f/#I.m*0.3+I.tie*0.2 else q=q+aQ()*0.15 end
if b.Goods and b.Goods.has('music')then q=q+4 end
return R(q/10,0,10)end
m.level=a3
local function cl()local y;for X,q in ipairs(I.songs)do if not y or q.q*10+q.h>y.q*10+y.h then y=q end end;return y end
m.hit=cl
local function aW(f)local h=b.person;if h.energy<f+5 then b.err=e('øNWZG÷=JBXMó');return true end end
function m.start(aC,ag)return c.tx(function()I.on=true;I.name=aC;I.st=ag;I.day=F()if aQ()<8 then W.gainCraft(b.person,a0,8)end
b.log(e('Ğœ'),e('õ   ù   û'..aC..'Â».'))
if b.Past then b.Past.add(e('À : û'..aC..'Â».'))end
return true
end)end
function m.rehearse(...)return(c.F[5069]or c.cold(5069,function()return c,I,a0,W,e,b,aE,by,k,bG,F,aQ,aW end))(...)end
function m.compose(...)return(c.F[5070]or c.cold(5070,function()return c,I,a0,W,e,w,em,en,b,aE,R,k,F,E,aQ,aW end))(...)end
function m.people(...)return(c.F[5071]or c.cold(5071,function()return I,cQ,w,b,ak end))(...)end
function m.hire(x)if#I.m>=4 then b.err=e('õdŞCÇHGĞ¨ÃRCÕNëÑ„.');return false end
if x.s>35+m.fame()and x.s>aQ()+25 then b.err=e('û÷Pj? şÚê-&GşÚBEdŞQü.');return false end
return c.tx(function()I.m[#I.m+1]=x;I.tie=B(5,I.tie-12);b.err=x.n..e('ÒLIPj.');b.log(e('Ğœ'),b.err);return true end)
end
local function cq(d,aZ)local x=table.remove(I.m,d);I.tie=B(5,I.tie-10);b.log(e('Ğœ'),x.n..': '..aZ);return x end
function m.fire(d)return c.tx(function()cq(d,e('ODJp.'));bG(-6);return true end)end
local bm={
{{'õ*H~CCÔGş-wWK.'},1},{{'Ğ¢öPÒFöDBMNPÃCR.'},1},{{'Àå*zopIÙG÷zPÒNt W .'},2},
{{'Ğ—J*MFßæIEåó'},2},{{'ş-wXMëdGĞ•EÓ+WXMëÏEd.'},3},{{'ÀÙíOÊNrYéGÀXYé*OBeFßÁ ó'},3},
{{'÷ÜJÁAzQfûĞÜCÄÒRZp?ü ÷.'},4},{{'ÀÚdWNGĞ—JÜMqÁFwÄWTNó'},4},
{{'Ğ¢öÒWjöGøÊ&CÉKÇFßKö.'},5},{{'ÀLÄh*zÁW*àQ^GøBÁ DHíP*Ì&.'},5},
}local dZ={{'Ğ‘DÅöFAH'},{'Ğœ+UïöFKYÓ'},{'÷'},{'ÀÚViÖ J^'},{'Ğ“àïö*Ìö'}}local d_={{'ÀY ~M ~^GĞ‘Ñ„NùB×ùNW ÚNMSt.'},{'øBK+RXC&wÉNfÇ[WÔ.'},{'Ğ§d sGÀXYéÒæó'},{'Ğ¥XFK^Ò=FK^ uAÊ.'},{'ÀöPGÛ*HDELMCHÑ„u.'}}
local bN={{'Ğ‘DOPBDCJ.'},{'Ğœ+U]G÷Ù^Gş-wïPÒuJ]D.'},{'÷YEKOZÓI^FwÏEJ.'},{'Ğ¨ÔíBEÇÚEBAj áJd.'},{'Ğ“àïö*Ìö DOZAÉVt.'}}
function m.halls(u)local v=p.Cities()[u];local ai={}for d,t in ipairs(a1)do if v.class>=t[5]then ai[#ai+1]=d end end
return ai
end
function m.crowd(u,d)local t,h=a1[d],I.pop[u]or 0
local cz=d==1 and 0.5 or R(0.3+h/100*0.8-(d-2)*0.07,0.06,1)if I.last[u]and F()-I.last[u]<28 then cz=cz*0.45 end
local v=p.Cities()[u]return B(3,P(t[2],E(t[2]*cz),E((v.live or v.pop)*0.25)))end
function m.play(...)return(c.F[5072]or c.cold(5072,function()return c,I,bm,a1,e,m,b,p,k,D,a3,F,E,aW end))(...)end
function m.effect(s)local l,h=I.gig,b.person
if not l.hall then l.hall,l.air=R(20+l.p*5,5,70),60 end
local dO=bm[l.q[l.i]][2]==s
local t=({22,14,10+E(a3()),9+E(h.stats[5]*0.7),l.hall>=60 and 34 or 20})[s]local c6=({-28,16,-14,8,-26})[s]if not dO then t=E(t/3)-2 end
if s==1 and l.prev==2 then t=t+9 end
if s==l.prev then t=E(t/2)-2 end
if l.air+c6<0 then t=-8 end
return t,c6,dO
end
function m.number(...)return(c.F[5073]or c.cold(5073,function()return c,I,bN,a0,d_,a1,W,e,m,w,b,p,aE,bw,by,R,k,D,B,bG,F,E,fC end))(...)end
function m.record(...)return(c.F[5074]or c.cold(5074,function()return c,I,e,b,p,cl,a3,F,E end))(...)end
local function a5()return I.m[1]and I.m[k(#I.m)]end
O.ext.pop=function(X,n)local a=p.S(b.hero);for d in pairs(I.pop)do bw(d,n)end;if a then bw(a,n)end;return e('Ğ˜Ã]DIÅ ')..(n>0 and'+'or'')..n..'.'end
O.ext.band=function(X,n)bG(n);I.tie=by(I.tie+D(n/2));return e('øDHhÅ ')..(n>0 and'+'or'')..n..'.'end
O.later('bd_fight:group bd_fan bd_crit bd_lost bd_radio:year=1924 bd_twin:big bd_offer:group:big bd_yard',114,function()return I,e,O,k,cq,a3 end)O.ext.muz=function(h,n)W.gainCraft(h,a0,n);return W.craftName(a0)..' +'..n..'.'end
local function aY(h)if not I.on or not h.alive then return end
for a,n in pairs(I.pop)do local f=n>5 and n*0.985 or n-0.2;I.pop[a]=f>0.5 and f or nil end
local G,ah=m.fame(),0
for d=#I.recs,1,-1 do local C=I.recs[d];ah=ah+C.q/100*(2+G*0.9)*C.w/40;C.w=C.w-1;if C.w<=0 then table.remove(I.recs,d)end end
ah=E(ah);I.roy=ah;if ah>0 then h.cash=h.cash+ah end
for X,q in ipairs(I.songs)do q.h=B(0,q.h-1)end
if#I.m>0 and F()-(I.gigDay or 0)>0 then
local cm=999;for X,N in pairs(I.last)do cm=P(cm,F()-N)end
if cm>35 then bG(-4)end
for d=#I.m,1,-1 do if I.m[d].h<=10 then local x=cq(d,e('ÕİuùLVWË]GĞ£Á ÜÅ.'));b.err=x.n..e('ÍçCÉPj:@ßÉEuùLV.')end end
end
if I.n>0 and F()>=I.next and not b.noEvents and not O.q[1]and not(b.jailed and b.jailed())and p.S(b.hero)then
local Y={}for X,d in ipairs(O.names())do local N=d:sub(1,3)=='bd_'and O.mark(d);if N and(not N.group or#I.m>0)and(not N.big or G>=8)and(not N.year or b.year>=N.year)and d~=I.sc then Y[#Y+1]=d end end
table.sort(Y)local d=Y[k(#Y)];local x=a5()if d and O.push(d,O.mark(d).group and{n=x.n,f=x.f,c=x.c}or{})then I.sc=d end
I.next=F()+21+k(21)end
end
b.Rules.add('gig',{'şù'},{'Ğ—BÇI^H OÚNIJfKÓíûĞ—Jü@YÆKAİOö.'},
{'Ğ—JrîÊNFÏENFAÑXR^LrUôÁÎİÊO^GĞ£~MFAuÒNPHCZGĞ‘DåCÌAX&öWZF+UÎCAOViPOÿöGĞ‘DOWOrC+U]hÁWZFKiWËUGĞ“àïö*ÌöÍLÏMfÚBJŞCB60FuBtM.'},
{'Ğ§tÒCJPİuùFtÍçCUÏqàÄGşuZpIZ:R^LWiÁ[.'})local function e5(...)return(c.F[5075]or c.cold(5075,function()return b end))(...)end
local function dH(...)return(c.F[5076]or c.cold(5076,function()return I,b,R,D,e5,P,E end))(...)end
local function eL(...)return(c.F[5077]or c.cold(5077,function()return c,I,bm,dZ,a1,e,m,w,b,p,cl,E,dH end))(...)end
local function fE(...)return(c.F[5078]or c.cold(5078,function()return I,e,m,d8,c1,w,b,dH end))(...)end
local function dC(...)return(c.F[5079]or c.cold(5079,function()return I,a1,m,aq,p,F,E end))(...)end
m.routes=dC
function m.go(C)local h=b.person
if h.cash<C.cost then b.err=e('øBZNRß')..b.dollars(C.cost)..'.';return false end
aB.guardLeaveTown(p.cityHex(C.c),function()local aN,x=c.tx(function()h.cash=h.cash-(C.cost-C.tk.fare);return true end)aN,x=aq.buyTicket(C.tk)if aN then if b.person.alive and p.S(b.hero)==C.c and b.screen=='place'then b.screen='band';b.filter=1 end else b.err=x or b.err end
end)end
local function au(...)return(c.F[5080]or c.cold(5080,function()return I,a0,a1,cQ,aR,e,m,c1,w,b,p,B,F,E,dC,aQ,fE end))(...)end
c.reg('band',{reset=function()I=aF()end,week_end=aY,extra=function()return I end,setExtra=function(g)I=aF();for d,n in pairs(g)do I[d]=n end end,
deal_cards=function(at)at[#at+1]={I.on and'Â«'..I.name..'Â»: '..m.rank()or e('ĞœT:WyOIÅqÕÖİuùLj'),function()b.open('band',1)end}end,screens={band=au,gig=eL},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,aL,W,O,aE,aD,aK=b.World,b.Know,b.Hero,b.Scene,b.Week,b.EduLaw,b.Civic
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local o
local function aF()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
o=aF()local m={}b.Street=m
function m.get()return o end
local function cp(u)local v=p.Cities()[u or 0];return v and v.country or p.C(b.hero)end
local function aT(u)return o.heat[cp(u)]or 0 end
m.heat=aT
local function bc(u,f)local a=cp(u);o.heat[a]=R(aT(u)+(o.cop[u]and f>0 and E(f/2)or f),0,100)end
local function aC(f)o.rep=R(o.rep+f,0,100);if f>0 then b.Odds.xp(P(12,f*2))end end
m.name=aC
local function bb(h)return b.Odds.s(1)*2+b.Odds.s(2)+b.Odds.s(3)+(h.inj and-12 or 0)+D(W.craftLevel(h,24)/4)+D(o.rep/8)end
local function bg()return b.Goods and b.Goods.has('safe')and 8 or 0 end
local function bU()local f=0;for X,x in ipairs(o.gang)do f=f+x.s end;return f end
local function e6()local f=0;for X,n in pairs(o.turf)do if n>=100 then f=f+1 end end;return f end
function m.title()local d=e6()return d>=3 and e('eIÙù')or d>0 and e('oÜeê')or o.rep>=50 and e('d y~Ç De]')or o.rep>=20 and e('  ')or o.rep>0 and e(' ')or e('DCÅğ')
end
function m.boss(u)local v=p.Cities()[u]local f=(o.dead[u]or 0)local bB=w(({{'÷'},{'Ğ¤'},{'Ğ'},{'Ğœ'},{'Ğ›'},{'ş'}})[ak(u*7,731+f,6)])local fh=w(({{'À'},{'ş'},{'Ğ‘'},{'Ğ¢'},{'Ğœ'},{'÷'},{'Ğ“'}})[ak(u*11,733+f,7)])
return bB..' '..fh,12+v.class*14+(10-(v.d and v.d.safe or 5))*3+ak(u,735+f,15)end
local function a2(u,eC,eV,eH,eu)local a=b.Odds.caught(u,14+(eu or 0))if k(100)>a then return false end
aD.openCase(u,eC,eV,eH,3);b.Politics.addFame(u,-5);return true
end
local function bj(z,fc)local h=b.person
if b.jailed and b.jailed()then return false end
if h.energy<z+8 then b.err=e('øNWZëCS.');return false end
if o.last==F()then b.err=e('øBÏ~ QMGĞ–Î VÇ*LÄ.');return false end
return aE.spend(fc)end
local function bK(h,f)h.cash=h.cash+f;o.got=(o.got or 0)+f end
local function ds(_,f)return B(1,E(f*({0,0.7,1,1.5})[_+1]))end
function m.pocket()local u,h=p.S(b.hero),b.person
if not bj(8,60)then return false end
return c.tx(function()
o.last=F();o.jobs=o.jobs+1;h.energy=h.energy-8;bc(u,3)return b.Hands.gig('purse',{id='purse',c=u,lv=P(3,p.Cities()[u].class),dark=1,back='street'})end)end
function m.shoplift()local u,h=p.S(b.hero),b.person
if not bj(10,60)then return false end
return c.tx(function()o.last=F();o.jobs=o.jobs+1;h.energy=h.energy-10;bc(u,4)return b.Hands.gig('shelf',{id='shelf',c=u,lv=1,dark=1,back='street'})end)end
local function eP()local ao,az=b.Gigs.ENDS,b.Gigs.NAMES
az.purse,az.shelf,az.burgle,az.big={'À '},{'ş  '},{'Ğ§Á '},{'Ğ¥ÿ'}
ao.purse=function(a,_,l)if _>0 then local f=ds(_,3+k(5)+p.Cities()[l.c].class*4);bK(b.person,f);aC(1);return e('õ  ')..b.dollars(f)..e('q OÁT.')end
if a.quit then return e('Ğ—QEVÃIÄM[.')end
return a2(l.c,e('ş×=İO'),12,7,22)and e('õd XSAŞDéFNW.')or e('ÛPJpIABÊJBÉyOJp.')
end
ao.shelf=function(a,_,l)if _>0 then
local f=ds(_,5+k(5)+p.Cities()[l.c].class*5);bK(b.person,f);aC(1);b.person.rations=(b.person.rations or 0)+1
return e('õÿ   ')..b.dollars(f)..e('FAYdBáJdIó')..(_==1 and a2(l.c,e('ş  '),16,8,-6)and e(' Ğ¥oPKZPCÙùGĞ‘NW.')or'')
end
if a.quit then return e('÷êBrËAîJdIñ].')end
return a2(l.c,e('ş  '),16,8,24)and e('Ğ£DéôLÕ@eGĞ‘NW.')or e('õdPòNGĞœNBVFÒhCàğ.')
end
ao.burgle=function(a,_,l)if _>0 then m.enter(l.k,l.c,_,l.n);l.back='burgle';return e('ıñIXådGı^WM.')end
if a.quit then return''end
return a2(l.c,e('À '),25,9,4)and e('øBzPSWÓ+W Ñ„=ÁGĞ‘NW.')or e('÷yíBse ~yMSßäYJ.')
end
ao.big=function(a,_,l)return m.raid(l.k,l.p,_,a)end
end
function m.mug()local u,h=p.S(b.hero),b.person
if not bj(16,90)then return false end
o.last=F();o.jobs=o.jobs+1;h.energy=h.energy-16
local q=k(5)o.mark={k=q,n=6+k(8)+p.Cities()[u].class*5+(q==2 and 14 or 0)}
O.push('st_mug'..q,{m=o.mark.n});b.screen='scene'return true
end
local bQ={{{'şLWrÑ„StGÀzN ÏEÜÅFT ÁT.'},20,'bowler'},{{'Ğ“ÓKoP et*JF=ÌSGÀÁqeÊN[W Ñ„=.'},10,'top'},
{{'Ğ“ÅrCUGÀAÉKÿö[P*Lé.'},45,'cap'},{{'÷ÅBŞ^G÷XM*EÆdfûĞ¢ôh?ü'},15,'scarf'},
{{'úD]PUÎFÁPRÚWjWWy.'},60,'helm'},}for d,x in ipairs(bQ)do
O.add({['st_mug'..d]={must=true,t={'À'},x=x[1],o={{{'ÀÏOÖe'},function()m.meet(d);return e('ÛPAÒU.')end,{'',''}},
d==4 and{{'ıuÃAhS@E^'},{mood=14,honor=2,satiety=25},{'ı^BuB=iZBdqÇJBSÁ*AdFÉDÌ.'}}or{{'À'},{stress=-2},{'ÀHæhqÉJFTWÏ~ÍPL.'}}}}})
end
b.Rules.add('mug',{'ú'},{'ıVÃADO*HæÏEEO OFt ÏEá.'},{'÷XMFwu@SNFAXCÆÑGĞ AHQfGúON[fduMCeG÷J Ëàğ:WCuGĞ›ÕN B:@LMCÅËGõLÎhXNŞêÁ[RCÏêF× spM XPWZqU.'},
{'Ğ—áILÕİOfuÍÁFASíæNCÙM[PGÛA~fÁ*QÅ.'})local bm={{{'Ğ£RÏEHQ Åğ.'},{'úWXïqKÇZ[.'}},
{{'ú ON[fÿNFÚEKQ.'},{'úİÓM[ëÓÿÁïöŞÙù.'}},{{'úWJ Ëàğ.'},{'ú ïPjRD.'}},
{{'úè+UßÕN B.'},{'Ğ•EÅíäJB T×ó'}},}local dT={{'Ğ¢VÈSÁ'},{'Ğ—duÖe'},{'÷Öu'},{'ıLÈÏEÅË'}}
function m.meet(d)o.mark=o.mark or{k=d,n=15};o.mark.k=d
o.m={k=d,n=o.mark.n,fear=0,rage=bQ[d][2]//4,left=7,cue=k(4),v=k(2)}b.screen='mug'end
local a7={{'ĞµĞ¼Ñƒ','ĞµĞ¹'},{'Ğ£ Ğ½ĞµĞ³Ğ¾','Ğ£ Ğ½ĞµÑ‘'},{'Ğ•Ğ³Ğ¾ Ñ€ÑƒĞºĞ°','Ğ•Ñ‘ Ñ€ÑƒĞºĞ°'},{'Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµĞ³Ğ¾','Ğ”ĞµÑ€Ğ¶Ğ°Ñ‚ÑŒ ĞµÑ‘'},{'ĞµĞ³Ğ¾ Ñ‡Ğ°ÑÑ‹','ĞµÑ‘ Ñ‡Ğ°ÑÑ‹'},{'Ñ Ğ½Ğ¸Ğ¼%.','Ñ Ğ½ĞµĞ¹.'},{'Ğ£Ğ¿Ğ°Ğ» Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»','Ğ£Ğ¿Ğ°Ğ»Ğ° Ğ¸ Ğ±Ğ¾Ğ»ÑŒÑˆĞµ Ğ½Ğµ Ğ²ÑÑ‚Ğ°Ğ»Ğ°'},{'Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ğ½Ğµ Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»ÑÑ','Ñ€Ğ°Ğ·Ğ¾Ğ·Ğ»Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ±Ñ€Ğ¾ÑĞ¸Ğ»ÑÑ','Ğ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»ÑÑ','Ğ¿Ğ¾Ğ¿ÑÑ‚Ğ¸Ğ»Ğ°ÑÑŒ'},{'Ğ¾ĞºĞ°Ğ·Ğ°Ğ»ÑÑ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ','Ğ¾ĞºĞ°Ğ·Ğ°Ğ»Ğ°ÑÑŒ ÑĞ¸Ğ»ÑŒĞ½ĞµĞµ'},{' ÑĞ°Ğ¼%.',' ÑĞ°Ğ¼Ğ°.'},{'Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ» Ğ½Ğ°','Ğ¿Ğ¾Ğ±ĞµĞ¶Ğ°Ğ»Ğ° Ğ½Ğ°'}}
for J in('ÑĞ³Ğ»Ğ¾Ñ‚Ğ½ÑƒĞ» ÑĞ¶Ğ°Ğ» ÑˆĞ°Ğ³Ğ½ÑƒĞ» Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ¿Ğ¾Ğ½ÑĞ» Ğ¾Ñ‚Ñ‚Ğ¾Ğ»ĞºĞ½ÑƒĞ» Ğ¾Ñ‚Ğ´Ğ°Ğ» Ğ¿Ñ€Ğ¸Ğ½ÑĞ» Ñ€Ğ°Ğ·Ğ¶Ğ°Ğ» Ğ½Ğ°ÑˆÑ‘Ğ»'):gmatch('%S+')do a7[#a7+1]={J..'([ %.])',(J=='Ğ½Ğ°ÑˆÑ‘Ğ»'and'Ğ½Ğ°ÑˆĞ»Ğ°'or J..'Ğ°')..'%1'}end
a7[#a7+1]={'ĞĞ½ ','ĞĞ½Ğ° '};a7[#a7+1]={' Ğ¾Ğ½ ',' Ğ¾Ğ½Ğ° '}local function dl(q)if b.ru and o.m and o.m.k==4 then for X,h in ipairs(a7)do q=q:gsub(h[1],h[2])end elseif o.m and o.m.k==4 then q=q:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return q end
function m.mugOdds()local x=o.m;return R(62+E(bb(b.person)/2)+bg()-bQ[x.k][2],15,92)end
local function fg(x,fO,bZ)bZ=dl(bZ);x.over,x.win,x.say=true,fO,bZ;b.log(e('ø'),bZ);return true end
function m.answer(...)return(c.F[5081]or c.cold(5081,function()return c,e,m,bQ,o,b,p,bg,a2,R,k,D,B,P,fg,aC,bb,F,E,bK,bc end))(...)end
local function fk(r,g,A,z)r.lines(g-15,A+34,30,22,3);r.box(g-15,A+34,30,22)r.path({g-z*9,A+4,g-z*2,A+14,g-z*3,A+26});r.path({g+z*12,A+6,g+z*2,A+10})r.limb(g+z*12,A+16,6,g+z*26,A-6,5,2)
r.shape(r.soft({g-18,A-4,g+18,A-4,g+15,A+36,g-15,A+36},2),2)for d=0,3 do local s=g-13+d*9;r.limb(s,A+2,4.6,s+(d-1.5)*2.4,A-28-({2,7,8,1})[z>0 and d+1 or 4-d],4,2)end
end
local function eW(...)return(c.F[5082]or c.cold(5082,function()return  end))(...)end
function m.hands(...)return(c.F[5083]or c.cold(5083,function()return eW,fk end))(...)end
local function eN(...)return(c.F[6001]or c.cold(6001,function()return dT,c,bm,e,m,o,w,b,D,dl end))(...)end
m.kit={can=bj,take=bK,warm=bc,caught=a2,name=aC,nerve=bb,armed=bg}local cO={{'Ğ¨'},{'Ğ‘'},{'÷'},{'Ğ '},{'Ğœ'},{'Ğ›'},{'ş'},{'ø'},{'Ğ“Ñ„'},{'À'}}
function m.recruits(u)local ai,du={},b.year*12+b.current()for d=1,3 do local K=ak(u*19+d,du,#cO);local f=w(cO[K]);local ck
for X,x in ipairs(o.gang)do if x.n==f then ck=true end end;for X,x in ipairs(ai)do if x.n==f then ck=true end end
if not ck then ai[#ai+1]={n=f,f=K==4 or K==6 or K==9,s=8+ak(u+d*5,du+1,22),l=60,c=u}end end
return ai
end
function m.hire(x)local h=b.person;local ch=x.s*2
if#o.gang>=5 then b.err=e('ÀÇLEC]fB~& DY^RCKÿNÌ.');return false end
if o.rep<5 then b.err=e('ûĞÒİ?ü ÷=JBïßGĞ•ESö@Sj.');return false end
if h.cash<ch then b.err=e('ìQéf')..b.dollars(ch)..'.';return false end
return c.tx(function()h.cash=h.cash-ch;o.gang[#o.gang+1]=x;b.err=x.n..e('ÒLIPj.');return true end)end
local b2={{{'Ğ›íöSO'},1,90,25},{{'À '},2,220,45},{{'Ğ‘'},3,520,70}}
local cd={{{'øöFLÕİå'},-10,0.8},{{'ıÁFèdTqDH'},12,1.15},{{'õ Ñ„iCoTQe'},0,1}}function m.big(...)return(c.F[6002]or c.cold(6002,function()return c,b2,e,cd,o,b,p,bj,F end))(...)end
function m.raid(...)return(c.F[6003]or c.cold(6003,function()return c,b2,e,cd,o,w,b,p,a2,R,bU,k,D,aT,B,P,aC,bb,E,bK,bc end))(...)end
function m.fight(...)return(c.F[6004]or c.cold(6004,function()return c,aD,e,m,o,b,p,bg,bj,a2,R,bU,k,D,B,P,aC,bb,F,bc end))(...)end
function m.bribe()b.Power.go({k='chief',back='street'})end
function m.income(u)local v=p.Cities()[u];local n=o.turf[u]or 0;return E(n/100*(6+v.class*11)*(n>=100 and 1.4 or 1))end
local function eY(h,s)if b.Odds.hit((b.Odds.run(62)))then return e('ÛÍJFKíÉuZ[ÜeGÀX^PLïp.')end;h.cash=B(0,h.cash-s.m);h.health=B(6,h.health-12);return e('ıÚòÆeŞGúò')..b.dollars(s.m)..'.'end
local function ez(h,s)if k(100)<=22+bb(h)+bg()then aC(2);local f=k(9);h.cash=h.cash+f;return e('ıØCQFNhoN[GĞ£RRÓI')..b.dollars(f)..'.'end
if k(100)<=4 then b.Body.die('crime',e('øEEXÈSÁGõRÁÍE')..b.dollars(s.m)..'.');return''end
h.cash=B(0,h.cash-s.m);return b.Body.hurt(h,k(2)==1 and'ribs'or'head',e('Ğ˜ÍEHGìò')..b.dollars(s.m)..'.')or e('Ğ˜ÍEHó')end
O.later('st_hit st_home st_ghost st_vend st_kid',115,function()return aD,e,o,O,b,p,ez,R,bU,k,eY,B,P,aC,F end)local function ci(h)if not h.alive or b.noEvents or O.q[1]or b.jailed and b.jailed()then return end
local u,v=p.S(b.hero),p.city(b.hero)if o.ghost and F()>=o.ghost then o.ghost=nil;O.push('st_ghost',{});return end
if o.vend and F()>=o.vend then o.vend=nil;if u then O.push('st_vend',{})end;return end
if not u or v.ghost or not v.d or F()<(o.hit or 12)then return end
local bi=7-v.d.safe
if bi<=0 then return end
if h.cash>=4 and k(1000)<=E(bi*1.5*((o.turf[u]or 0)>=60 and 0.2 or 1)*(b.Goods and b.Goods.has('safe')and 0.6 or 1)*b.Odds.prey()/100)then
o.hit=F()+25;O.push('st_hit',{m=P(120,B(3,E(h.cash*(15+k(20))/100)))})
elseif(h.housing=='own'or h.housing=='rent')and h.cash>=10 and F()>(o.lock or 0)and k(1000)<=bi then
o.hit=F()+25;O.push('st_home',{m=P(90,B(3,E(h.cash*0.2)))})end
end
local function aY(h,bk)for a,n in pairs(o.heat)do local f=n-(cp(p.S(b.hero))==a and 3 or 8);o.heat[a]=f>0 and f or nil end
if not h.alive then return end
local ah=0
local cn=b.jailed and b.jailed()for u,n in pairs(o.turf)do
ah=ah+m.income(u)if cn or#o.gang==0 or p.S(b.hero)~=u then n=n-(#o.gang>0 and F()%14<7 and 0 or 1)elseif n>=100 then n=101 end
o.turf[u]=n>0 and P(100,n)or nil
end
for u in pairs(o.cop)do local a=b.Power.chiefFee(u);if h.cash>=a then h.cash=h.cash-a else o.cop[u]=nil end end
local bl=0;for X,x in ipairs(o.gang)do bl=bl+3+D(x.s/8)end
if cn then bl=0;for X,x in ipairs(o.gang)do x.l=x.l-1 end end
o.inc=ah-bl
if h.cash+ah>=bl then h.cash=h.cash+ah-bl else h.cash=0;for X,x in ipairs(o.gang)do x.l=x.l-20 end end
for d=#o.gang,1,-1 do local x=o.gang[d];x.l=P(100,x.l+(o.inc>0 and 1 or-2))if x.l<=15 then table.remove(o.gang,d);local dA=k(3)==1;if dA then aD.openCase(p.S(b.hero)or x.c,e('ı]ÍÏEKS&T'),60,30,5)end
b.log(e('Ğ‘'),x.n..(dA and e('ŞÁİW+VQSöqOîJPÁ.')or e('ŞÁÍÕ*Hÿ&.')))end end
local u=p.S(b.hero)if u and not cn and not b.noEvents and aT(u)>=55 and k(100)<=aT(u)-45 then
aD.openCase(u,e('Ğ hAÄÚQSDØ'),80,25,3);bc(u,-30)local q=e('úàÊGÀ~ArDSFòA@Eê.');b.log(e('Àù'),q);if bk then bk.stopReason=q end
elseif o.rep>=10 and u and k(18)==1 and not O.q[1]then O.push('st_kid',{})end
end
local function au(...)return(c.F[6005]or c.cold(6005,function()return c,b2,e,m,cd,o,w,b,p,bg,bU,D,aT,bb,E end))(...)end
c.reg('street',{wire=eP,reset=function()o=aF()end,day_step=ci,week_end=aY,
extra=function()return o end,setExtra=function(g)o=aF();for d,n in pairs(g)do o[d]=n end end,deal_cards=function(at)at[#at+1]={e('Ğ£ù: ')..m.title(),function()if o.h then b.screen='burgle'else b.open('street',1)end end}end,screens={street=au,mug=eN},
})
end
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,ak=b.L,b.roll
local p,aK,W,O,aE,Z,j=b.World,b.Civic,b.Hero,b.Scene,b.Week,b.Odds,b.Hands
local i,ab,T,k=j.G,j.act,j.finish,O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local m={}b.Gigs=m
local o={day=-1,n=0}function m.get()return o end
local function eQ(f)return Z.has('eye')or Z.s(6)>=f end
local d4={{'MNÜN'},{'XMëOÊ'},{' '},{'XMëd'}}
i.purse={name={'Ğ§ '}}function i.purse.new(a,U)local f=3+(U>=2 and 1 or 0)+(U>=3 and k(2)-1 or 0)a.p={};for d=1,f do a.p[d]=k(3)end;a.p[k(f)]=4;if f>=5 then local d=k(f);a.p[d]=4 end
a.need,a.got,a.al,a.i,a.left,a.h,a.who=3+(U>=2 and 1 or 0),0,0,k(f),12+(Z.has('pick')and 2 or 0),{},k(9999)
a.h[1]=a.p[a.i]end
local function e0(a)a.i=a.i%#a.p+1;a.left=a.left-1;a.h[#a.h+1]=a.p[a.i];if#a.h>8 then table.remove(a.h,1)end
if a.left<=0 and a.got<a.need then a.quit=1;T(0,e('ÀzÁÒOÊhAÁİSÁPÃC o^.'))end end
function i.purse.draw(...)return(c.F[6006]or c.cold(6006,function()return e,d4,Z,w,b,ab,eQ,T,e0,B,E end))(...)end
i.load={name={'À'}}local b9={
{'fair_till',{'øBCBZ^'},{'Ğ¢iVíXBÆdqáZBj TGĞ§d@oÎ.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{'÷ÖQåë'},{'÷YFTQquFXihKÚNRCê.'},'load',180,22,1,21,{5,10}},
{'till',{'À~UÖTO'},{'şd HNFñFÏEUFßuÒæCÉæN.'},'till',180,12,0.9,9},{'cart',{'ÀÚÅÖzù'},{'Ğ¥oWMFÑ„Á y+N.'},'load',150,22,0.9,21},
{'feast',{'Ğ ]ÖÆÊ'},{'÷eÜáFAÑ„ù×BA~oÒjêFXiWMNPd*t&^.'},'order',210,16,1,20},{'books',{'ÀHñÖNBàØ&T'},{'Ğ›Ø&rÊNFwÏEyÎÊNİXGşXWKU.'},'ledger',120,8,1,11},
{'key',{'úåIjéPV'},{'÷èFöŞÁPÃCR.'},'lock',90,8,0.9,3},{'lost',{'ø '},{'úÅJ]CçùE-w ÚeGĞ–UÒæFßÏEC=Ù.'},'seek',120,14,0.8,8},
{'mow',{'÷ÓÖ'},{'Ğ›ÍçFHBeT.'},'field',180,22,0.9,8,{6,9}},{'fence',{'À^ÖÓ+'},{'Ğ§NñEViÇ O]CEGĞ“IYM.'},'truth',120,8,0.8,14},
{'pipe',{'ÀoÖÅPrJ'},{'õrJCEÿYXËGĞ¥oŞCVMÒj å.'},'pipes',150,16,1.1,18},{'snow',{'Ğ ÕAHÊ'},{'ÀAY~ÎFzùŞğ.'},'load',180,22,1,10,{11,3}},
{'cheat',{'şdBWN^'},{'û÷MhDHFê@Êh+U]FO&ùrKjüGĞ¥orÊN yAàj.'},'till',150,12,2.2,9,nil,{{'ú×rËQS'},16,14,7}},
{'cook',{'ÀOÖC&'},{'õİ&CYßDÈUFtÍGøJÚVhoi*z+N sO.'},'ledger',120,8,2.6,11,nil,{{'À~Sí'},18,30,10}},
{'safe',{'õåIuiğWÑ„'},{'û÷Ñ„èGÀGşuiBæCÉVtü.'},'lock',120,12,3,3,nil,{{'õ'},22,40,14}},{'night',{'ø=rÅíÕRà]'},{'Ğ¯ÿAÁCATöGûĞ§düFViMôSVPİó'},'load',180,24,2.4,19,nil,{{'şuO×ê'},18,30,12}},
}m.JOB=b9
local function cf(H)for X,V in ipairs(b9)do if V[1]==H then return V end end end
function m.pay(u,V)return B(2,E((aK.meanWeeklyWage(p.Cities()[u])or 20)/5*V[7]))end
function m.offers(...)return(c.F[6007]or c.cold(6007,function()return b9,b,F,ak end))(...)end
function m.take(...)return(c.F[6008]or c.cold(6008,function()return c,j,W,e,o,b,p,aE,cf,B,F end))(...)end
m.ENDS,m.NAMES={},{}c.mods.street.wire()function m.title(a)local V=cf(a.gig.id);return V and w(V[2])or m.NAMES[a.gig.id]and w(m.NAMES[a.gig.id])or nil end
function m.done(...)return(c.F[6009]or c.cold(6009,function()return W,e,m,Z,o,w,b,cf,P,E end))(...)end
function m.leave(l)if j.kept then j.cur=j.kept;j.kept=nil end;b.screen=l.back or(p.S(b.hero)and'place'or'map');if b.screen=='street'then b.filter=1 end end
local cN={till={''},load={''},order={''},ledger={'  '},lock={''},seek={''},field={'ÔIÕre'},truth={' Á'},pipes={''}}
m.GAME=cN
local function au(...)return(c.F[6010]or c.cold(6010,function()return cN,e,m,Z,o,w,b,p,D,F,E end))(...)end
local function ci()local a=j.cur;if a and a.gig and not a.stars and F()>=(a.day or 0)+1 then a.quit=1;j.finish(0,e('õtPFASEOJZÓIj.'));j.cur=nil end end
local function aY(h,bk)local u=p.S(b.hero);local v=u and p.Cities()[u]if not h.alive or not v or v.ghost or b.jailed and b.jailed()or b.noEvents then return end
if not b.Jobs.current and h.cash<6 and h.health>15 then
local f=B(5,E((aK.meanWeeklyWage(v)or 20)*(0.3+Z.s(1)*0.02)))
h.cash=h.cash+f;h.energy=B(10,h.energy-12)if F()>=(o.poor or 0)then o.poor=F()+28;b.log(e('ÀÁÿ'),e('ıUÏRCáJÓGĞ ÅòÊu B')..b.dollars(f)..e('PR+SöGøB QNFÆRN.'))end
end
if h.cash<12 and h.health<45 and F()>=(o.bed or 0)then
o.bed=F()+35;h.illness=B(0,(h.illness or 0)-2);W.heal(h,22)b.log(e('Ğ‘ç&ùBÍ+Î'),e('÷Ó+AXSAdPÍÌQïö*JQGĞ›QİÇ^qDHáö.'))
end
end
c.reg('gigs',{week_end=aY,reset=function()o={day=-1,n=0}end,day_step=ci,extra=function()return o end,setExtra=function(g)o={day=-1,n=0};for d,n in pairs(g or{})do o[d]=n end end,deal_cards=function(at)local u=p.S(b.hero);if u and not p.Cities()[u].ghost then at[#at+1]={e('À~OXğ:@ÓíÆÏ~'),b.go('gigs')}end end,
screens={gigs=au},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,W,O,aE,Z=b.World,b.Hero,b.Scene,b.Week,b.Odds
local k=O.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local m={}b.Ring=m
local o
local function aF()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
o=aF()function m.get()return o end
local aR={{{'Ğ‘'},{'ÀLQğFquGĞ¦UÇÍDå.'},{0.9,0.9,1.2},2,0.7,1},
{{'Ğ‘'},{'şVÁFsQFÃÎCOZGĞ¦UÇWZÎ.'},{1.4,1,0.6},1,0.5,0.8},{{'Ğ‘ArJ'},{'Ğ‘Õ*OZqÕPOGÀQÇPHFBñörÙù.'},{1.1,1,0.9},1,1.3,3},
}m.KIND=aR
local b5={{{'÷  '},{'AFä&íÉM'}},{{'À ÷'},{'ÌMPÁFwKÁr Åğ'}},{{'À Ğ '},{'BÏEYöPCyAO='}},
{{'Ğ“ Ğ¢'},{'YMFK^ôwMNŞêå'}},{{'ĞœS& Ğ–LV'},{'ëyBFuBÉM'}},{{'Ğœ Ğ¯'},{'TN[@CÆ'}},
{{'şù Ğ“'},{'eÊN[ÒFwJùr^R~Ç'}},{{'Ğœ Ğ“'},{'L+Ít oN['}},{{'Ğ§tu Ğ–SÕÎhĞœ'},{'äJ ~o OFdj'}},
}local cV={{{'Ğ‘Dåhê'},{'÷ZÎhê'},{'Ğ—ÿ'},{'Ğ£'}},{{'Ğ—'},{'Ğ‘'},{'Ğ£'},{'õ'}}}local eo={{'KJ[PLÁë]T'},{'X~M*EJE=s'},{'KJ éAAïÜYV'},{'KTÊN[qXMëÊAÅğ'}}
local function dv(G)return G.k==2 and cV[2]or cV[1]end
function m.foe(ax)local f=P(9,o.r[ax]+1);return f,b5[f],2+f*1.05+(ax==3 and 0.5 or 0)end
function m.prize(u,ax)local f=m.foe(ax);local fL=b.Civic.meanWeeklyWage(p.Cities()[u])or 20;return B(3,E(fL/5*(0.8+f*0.45)*aR[ax][6]*(0.8+Z.s(5)*0.04)))end
function m.can(...)return(c.F[6011]or c.cold(6011,function()return aR,e,o,b,p,F end))(...)end
function m.start(...)return(c.F[6012]or c.cold(6012,function()return c,W,e,m,Z,o,w,b,p,aE,F,E end))(...)end
function m.think()local G=o.f
local aW=G.ebr<25
G.m=aW and({3,3,1,4})[k(4)]or({1,1,2,2,2,3,4,G.ehp<G.meh*0.4 and 3 or 1})[k(8)]
G.tl=k(100)<=R(44+Z.s(6)*5+(Z.has('eye')and 12 or 0)-G.n*2,40,96)and G.m or k(4)end
local d5={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local dW={7,13,-9,5}function m.act(...)return(c.F[6013]or c.cold(6013,function()return c,dW,aR,e,m,d5,Z,o,w,b,R,k,B,P,dv,E end))(...)end
function m.yield()if not o.f or o.f.over then return false end;return c.tx(function()return m.over(false,false)end)end
function m.over(...)return(c.F[6014]or c.cold(6014,function()return b5,W,aR,e,Z,o,w,b,k,D,B,P,E end))(...)end
O.later('ring_fix',116,function()return e,Z,o,O,b,p,k,B,F end)
local function aY(h)if not h.alive or b.noEvents or O.q[1]or o.w<3 or F()-o.last>40 or not p.S(b.hero)then return end
if k(9)==1 then local f=15+o.w*4;O.push('ring_fix',{n=b.dollars(f),m=f})end
end
local dU={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bW={}local function eU(...)return(c.F[6015]or c.cold(6015,function()return dU,c,b,D,B,P,E end))(...)end
local function ew(g,A,N,dy,c9)
local av=dy+(c9 and 10 or 0)+(N>0 and 100 or 0)local h=bW[av]if not h then
h={};local f=0
eU(g,A,N,dy,c9,function(s,y,J,t,a)h[f+1],h[f+2],h[f+3],h[f+4],h[f+5]=s,y,J,t,a;f=f+5 end)bW[av]=h
end
if b.dry then return end
for d=1,#h,5 do if h[d+4]==1 then b.ink(h[d],h[d+1],h[d+2],h[d+3])else b.cut(h[d],h[d+1],h[d+2],h[d+3])end end
end
local function eT(...)return(c.F[6016]or c.cold(6016,function()return c,b5,aR,e,m,o,w,eo,b,ew,D,B,dv,E end))(...)end
local function au()if o.f then b.screen='fight';return end
if next(bW)then bW={}end
local u=p.S(b.hero);local v=u and p.Cities()[u]if not v or v.ghost then b.screen='map';return end
b.header(e('Ğ‘'),e(' ')..o.w..e('ãrOUh')..o.l..(o.won>0 and e('ãPw')..b.dollars(o.won)or''))b.text(16,68,e('÷ ')..Z.s(1)..e('ãP]ÙØDI')..Z.s(2)..e('ã VáI')..Z.s(3)..e(' Â·  ')..W.craftLevel(b.person,24),448,17)
local A=94
for d,Q in ipairs(aR)do
local f,a5,U=m.foe(d);local aN,x=m.can(d)b.card(8,A,464,172);b.Face.who(14,A+8,0.72,{name='foe'..f..d,cid=1,fem=false,age=22+f*2,craftId=3})b.bold(104,A+8,w(Q[1])..(o.ch[d]and e('ãPôtu')or e('ã DUI')..f..e('  9')),360,19)
b.wrapAt(w(Q[2]),104,A+34,356,19,2)b.text(104,A+76,w(a5[1])..e(', ÿ ')..E(U)..e(' Â·  ')..b.dollars(m.prize(u,d)),360,16)if aN then
b.btn(14,A+106,222,58,e('õ'),function()m.start(d,0)end)local ag=B(2,D(P(b.person.cash,m.prize(u,d)*2)))
if b.person.cash>=2 then b.btn(244,A+106,222,58,e('÷  ')..b.dollars(ag),function()m.start(d,ag)end)end
else b.wrapAt(x,20,A+112,436,22,2)end
A=A+180
end
b.text(16,A+4,e('ÀE=s =MWZÎhêGĞ£Êó'),448,15)
b.bottom(b.back)end
c.reg('ring',{reset=function()o=aF()end,week_end=aY,extra=function()return o end,setExtra=function(g)o=aF();for d,n in pairs(g or{})do o[d]=n end;for d=1,3 do o.r[d]=o.r[d]or 0 end end,deal_cards=function(at)local u=p.S(b.hero);if u and not p.Cities()[u].ghost then at[#at+1]={e('Ğ‘éFiBAArJ'),b.go('ring')}end end,
screens={ring=au,fight=eT},})
end
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local p,O,aB,Z,j,r,aw,aa=b.World,b.Scene,b.Jobs,b.Odds,b.Hands,b.Pen,b.Iso,b.Rules
local i,ab,T,k=j.G,j.act,j.finish,O.dice
local function w(n)return e(n[1],n[2])end
local aJ,aG,aO=math.sin,math.cos,math.pi
i.cut={name={'úù'},at={438,412}}aa.add('cut',i.cut.name,{'ÀHÃAç]ELÕ*ÇIVfOÕQFOoÔFOIzoFsMFsM.'},
{'Ğ‘çİ]íSNW+öÿhGÀÓCBXåÊö[WÓftÍçCTSI^FtÍçCHA~M B~GøMCÆÓFAÄrDMCsGøMCÿÁ OFAÄ*LNCÏEMFBs Óy~M[GìVPÏEÊ.'},
{'÷ZİuZpfç]RCÄLJG÷uİuZ[fu*HN[qLNWZPØCDGĞ§tÍçCZ áJÓFt ó'})
local aj={{''},{''},{''},{''},{''}}local bu={{'Ğ ÕÈæ'},{'Ğ  ù'},{'Ğ£: '},{'ìÖù'},{'ìÖæ'}}
local bt={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function i.cut.new(a,U)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=U,k(#aj),100,0,{},2,2,17+U,0
for d=1,#bt do a.v[d]=0 end
a.s={}end
local function cg(a)local f=2;for d=1,#bt do if a.v[d]==2 then f=f-1 end end;return f end
i.cut.clamps=cg
local function dq(a)local f=0;for d=1,#bt do if a.v[d]==1 then f=f+a.s[d]*2 end end;return f+(a.sleep<=0 and 8 or 0)end
local function ct(a)local f=dq(a);a.blood=a.blood-f;a.lost=a.lost+f
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=e('Ğ‘ç]hXåÜàBAäZFYEAÿÁ.')end end
if a.blood>0 then return end
a.blood=0
if k(10)<=4 then if b.Politics then b.Politics.addFame(p.S(b.hero)or 1,-3)end;T(0,e('÷LùCá×VZÓGÛ@YESAİiiC^W*Jwç].'))
else T(0,e('ÀzÓIsåIOïqÈDÏGĞ‘ç]PZFÄÒæFßÉO.'))end
end
function i.cut.step(...)return(c.F[6017]or c.cold(6017,function()return e,bt,b,k,T,ct end))(...)end
function i.cut.tap(a,d)if a.v[d]==1 then
if cg(a)==0 then b.err=e('úBsBsÇGÀLMC~oWÓFs Óy~M[.');return end
a.v[d]=2;a.msg=e('ì@LM.')else a.v[d]=3;a.msg=e('À.')end
ct(a)end
local function fm(...)return(c.F[6018]or c.cold(6018,function()return aw,r,af,aG,aO,aJ end))(...)end
function i.cut.draw(...)return(c.F[6019]or c.cold(6019,function()return aj,i,e,r,bt,bu,w,b,ab,cg,aG,D,dq,P,ct,fm,aO,E,aJ end))(...)end
i.tune={name={'Ğœ'},at={440,67}}aa.add('tune',i.tune.name,{'ÀViÖS~öGúÆODÁ:W=JBAXFK^ÒCCAÿÁ ~=.'},
{'Ğ¨zAR^LjADÇ*E=İàjf1Rö*LØF2PeGìKMCAOGĞœæßKXNIÿÁ O.'},
{'Ğ§NÁ ísTÊNİuùLGĞ‘Õ éqKîéPNÍÃÿó'})local a6={{'ı'},{'Ğ '},{'Ğœ'},{'Ğ¤'},{'÷'}}
function i.tune.new(a,U)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[U],0,0,{},1
local d=k(5);for K=1,a.last do a.q[K]=d;local q=k(4)==1 and 2 or 1;d=d+(k(2)==1 and q or-q);if d<1 then d=1+q elseif d>5 then d=5-q end end
end
local function fn()
for z=-1,1,2 do local g=240+z*222
r.shape({g-3,128,g,118,g+3,128,g,133},1,1);r.solid(g-3,135,6,20);r.shape({g-9,151,g+9,151,g+5,158,g-5,158},3);r.path({g,158,g,168,g-z*6,172})end
for d=0,4 do local g=54+d*93;r.path({g,136,g,356})end
r.box(22,130,436,228);r.box(17,126,446,237)
r.lines(8,120,464,6,2);r.box(8,116,464,11)r.lines(8,364,464,12,2);r.box(8,363,464,14)end
function i.tune.draw(...)return(c.F[6020]or c.cold(6020,function()return e,a6,r,w,b,ab,T,D,B,fn,E end))(...)end
i.quiz={name={'Ğ '},at={440,67}}
aa.add('quiz',i.quiz.name,{'Ğ dÖÃLÒFy pKZpICS&.'},{'øMCÆ~]FK^ëÅÚfuAKUö[èÃjGĞ ^ =MWËFL+AZAsFßÉ=pÓéGĞ§Á=èNí S&fpKU.'},
{'şÒçECVçÎFSES]GĞ§tèUCLÌéFt FBKCN=ùQhLUCuM[.'})local d1={{'ÀÁ'},{'õ'},{'Ğ›'},{'ø'},{'Ğ¤'},{'Ğ'}}
local function c7(s,y)local g,A,ay,n=(s-1)%3,D((s-1)/3),(y-1)%3,D((y-1)/3);return af(g-ay)+af(A-n)==1 end
local function aH(aA,h)for d=1,6 do if aA[d]==h then return d end end end
local function cj(aA,J)local q=aH(aA,J[1])if J[2]==1 then return c7(q,aH(aA,J[3]))elseif J[2]==2 then return not c7(q,aH(aA,J[3]))elseif J[2]==3 then return q<=3 elseif J[2]==4 then return q>3 elseif J[2]==5 then return q%3==1 else return q%3==0 end
end
local function bT(aA,Y)local f=0;for X,J in ipairs(Y)do if cj(aA,J)then f=f+1 end end;return f end
i.quiz.content=bT
local function bV()local Y,ar={1,2,3,4,5,6},{};for d=1,6 do ar[d]=table.remove(Y,k(#Y))end;return ar end
function i.quiz.new(...)return(c.F[6021]or c.cold(6021,function()return bT,bV,k,cj end))(...)end
function i.quiz.swap(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bT(a.at,a.w)==#a.w then T(a.n<=5 and 3 or a.n<=9 and 2 or 1,e('õCÇqö[@Å@ÅGøBÑ„XÚOÑ„A&wÉXñï[.'))elseif a.n>=14 then T(0,e('Ğ“áADòLÌQ[qADÇIİiiGĞ¢j  e.'))end
end
function i.quiz.draw(...)return(c.F[6022]or c.cold(6022,function()return i,d1,e,w,b,ab,bT,T,D,cj,B end))(...)end
i.lock={name={'Ğ—'},at={440,67}}aa.add('lock',i.lock.name,{'À~ÇIThÑ„ HßELGõD×NëÃFAu ÿÁNqKLN.'},{'ÛLMCÑ„qYTCÏEÆ1F2 ZA3G÷VEK Ñ„^ÜViMFçEáJÓfûü 1 ZA2FûÅü 3 ZA4FûÏü 5qçGÀLÃONÌFAÑ„ŞÁP&.'},
{'Ğ¥~İuQ[ OFtPD×ÔPCÑ„:PdŞQGĞ‘DCXHNFÿCSNó'})function i.lock.new(a,U)local f=2+U;a.a,a.s,a.on={},{},1
for d=1,f do a.a[d]=3+k(6);a.s[d]=0 end
a.left=f*3+4-U+(Z.s(3)>=7 and 1 or 0)+(Z.has('pick')and 2 or 0)end
function i.lock.push(...)return(c.F[6023]or c.cold(6023,function()return e,b,T end))(...)end
function i.lock.word(a,d)local N=a.a[d]-a.s[d];return N==0 and e('')or N<=2 and e('')or N<=4 and e('')or e('')end
local function ey(f)
local J=D(400/f)for d=1,f do local g=40+(d-0.5)*J;r.box(g-21,138,42,226)end
for z=-1,1,2 do r.ball(240+z*208,134,6,2);r.ball(240+z*208,366,6,2)end
r.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);r.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
r.slope(20,122,440,252,7);r.box(20,122,440,252);r.box(14,116,452,264)end
function i.lock.draw(...)return(c.F[6024]or c.cold(6024,function()return i,e,Z,r,w,b,ab,ey,T,D,B,E end))(...)end
i.safe={name={'÷Ñ„'},at={440,67}}aa.add('safe',i.safe.name,{'Ğ‘DE=AApBÆpCANIÄÃAKçCV.'},{'øCÆSUqGĞ ^W@SUt áÁ[èNTfAA=MPL]CpEVt ^FCÙF~ÆJVQFí=MÒ=G÷çEKé áJÓFDçEVŞNCÇféÒæCDM ~.'},
{'Ğ¥~ yÿCÆpqÆğGşuZpIEÚFT XåÙfDe sD×NPdŞWÑ„.'})local bs,b1=16,6
function i.safe.new(a,U)a.left,a.i,a.t,a.bags=16-U+(Z.has('pick')and 2 or 0),1,{},0;a.a=k(bs)end
local function bh(s,y)local N=af(s-y);return P(N,bs-N)end
i.safe.away=bh
function i.safe.listen(...)return(c.F[6025]or c.cold(6025,function()return e,bs,bh,k,T,B end))(...)end
function i.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=b1 or a.left<=0 then T(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=b1 and e('ÛÌAÁFêCÙË ûşdBsåü.')or e('÷eŞCUSİöjFÚBK+&héŞÁP é].'))end
end
local function fK(...)return(c.F[6026]or c.cold(6026,function()return r,bs,aG,D,aO,aJ end))(...)end
function i.safe.draw(...)return(c.F[6027]or c.cold(6027,function()return b1,i,e,r,bs,b,ab,aG,T,aO,E,aJ,fK end))(...)end
i.shelf={name={'Ğ›'},at={440,67}}aa.add('shelf',i.shelf.name,{'õÇI*ZVôwKeCAÄA@ñGÛPôÁ^F@ñ.'},
{'øCÆÓ+ööİNËGúoP F~o  =GìzVÎİNğFXiCuPMFDSàAsåÊö yiGørtRp]FwuWSNW+öÿfKÁFKDM ZAyLÁ[GĞœuNBXÁ ÏEÆA~.'},
{'Ğ—jUPehO:P~ôLÕŞDéGĞ§t@eCyFt ó'})local cb={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local c3={{{''},1},{{' Ñ„'},2},{{''},3},{{''},5}}local function b0(a,g,A)local C=cb[a.m][A];return not C or g<1 or g>6 or C:sub(g,g)=='#'or A==6 and C:sub(g,g)~='D'end
local function dN(K)K=(K-1)%18+1;if K<=5 then return K,1 elseif K<=9 then return 6,K-5 elseif K<=14 then return 6-(K-10),5 else return 1,5-(K-15)end end
local function bY(a)local g,A=dN(a.o);local ay,n=dN(a.o+a.d);local df,dg=ay-g,n-A;local ai={}if a.blind==0 then for d=1,3+a.seen do local s,y=g+df*d,A+dg*d;if b0(a,s,y)or y>5 then break end;ai[s*10+y]=true end end
return ai,g,A,df,dg
end
local function dI(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local C=k(100);a.nx=C<=6+a.lv*4 and 3 or C<=16+a.lv*6 and 2 or 1
end
i.shelf.sees,i.shelf.wall,i.shelf.THING=bY,b0,c3
function i.shelf.new(a,U)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=U,k(2),5+k(3),1,1,0,{},0,0,0,2+(Z.has('soft')and 1 or 0),0
a.x,a.y=cb[a.m][6]:find('D'),6
local bH,bA={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(bH,k(#bH))]=d end
for d=3,4 do a.g[table.remove(bA,k(#bA))]=d end
end
local function dG(a)local n,g,A=bY(a)if a.y==6 or not(n[a.x*10+a.y]or g==a.x and A==a.y)then return end
if Z.hit(R(6+(Z.s(3)-5)*4+(Z.has('soft')and 12 or 0),0,40))then b.err=e('úWXS*EÆdqJ EJÚ.');return end
a.seen=a.seen+1;b.err=e('ûĞ§-wÿN?ü Û OQzÊNC.')
if a.seen>=2 then b.err=nil;T(0,e('ûĞÒLIÄñt TÎüGĞ›ísådIÆLÁFÄPÔz.'))end
end
function i.shelf.go(...)return(c.F[6028]or c.cold(6028,function()return e,w,c3,b,af,T,bY,dG,dI,b0 end))(...)end
local function fI(...)return(c.F[6029]or c.cold(6029,function()return aw,r end))(...)end
local function fx(ay,n)for d=1,5 do local v=d/6;aw.line({ay+v,n+0.08,0,ay+v,n+0.92,0})end
end
function r.board(J,t,ad)for d=0,J do aw.line({d,0,0,d,t,0})end;for d=0,t do aw.line({0,d,0,J,d,0})end
local s,y={aw.P(0,0,0)},{aw.P(J,0,0)};local z={aw.P(0,t,0)}r.path({z[1],z[2],z[1],z[2]-ad,s[1],s[2]-ad,y[1],y[2]-ad,y[1],y[2]});r.path({s[1],s[2],s[1],s[2]-ad})
aw.hatch(s[1],s[2]-ad,y[1],y[2]-ad,y[1],y[2]-ad+6,s[1],s[2]-ad+6,5)end
function i.shelf.draw(...)return(c.F[6030]or c.cold(6030,function()return i,aw,e,cb,r,b,af,ab,T,D,bY,fx,dG,dI,fI,b0 end))(...)end
aa.add('till',i.till.name,{'ıÈêÒ]FÁrËQSr.'},
{'÷ñ ùUBAçEJGøCÆuNqğFuAÔëZØGĞ§tèUCuNFt ó'},{'úíWêCKM@SFCAÇ.'})
i.till.at={440,67}local cL={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function eE(...)return(c.F[6031]or c.cold(6031,function()return cL,b,aG,aO,E,aJ end))(...)end
local function eF()for d=0,3 do for Q=0,2 do r.box(384+d*17,168+Q*13,11,8)end end
r.box(388,132,60,18);r.box(380,126,76,28);r.shape({374,220,380,158,456,158,464,220},2);r.lines(364,222,104,12,3);r.box(364,220,104,16)r.shape({182,236,190,222,226,218,234,236},3);r.path({196,221,200,208,216,206,220,219})r.lines(8,238,464,10,2);r.box(8,236,464,13)
for d=0,5 do r.box(16+d*76,340,68,14)end;r.box(8,334,464,26)end
function i.till.draw(...)return(c.F[6032]or c.cold(6032,function()return cL,j,e,r,w,b,ab,eE,eF,D end))(...)end
local function e3(...)return(c.F[6033]or c.cold(6033,function()return r,D,E end))(...)end
aa.add('seek',i.seek.name,{'øAFBtPdrJGúßMP ~]hİNé.'},
{'øMCÆNËFAKM[ÒÙíôp^:WçEV@E=~ğFMPñF&qéFßÉ=pÓéGĞ¢Ùí1 =MfÿMCWÓ+hNG÷OMCCÙğFANé á×N[èJ.'},
{'ÀHİuQ[:RÁİ-wÅGĞ§tèUCäFt ó'})i.seek.at={440,67}function i.seek.draw(...)return(c.F[6034]or c.cold(6034,function()return j,aB,e,r,b,ab,k,D,e3 end))(...)end
aa.add('pipes',i.pipes.name,{'ÀHÃAÙ&ö XP~BBEÄ~BOB&.'},{'øMCÆËéFAurñÁ[GşA+oö[İO.'},{'Ğ›&WdfXVGĞ§tèUCKeVFt ó'})
aa.add('lathe',i.lathe.name,{'÷ÇI sXVAHßDçFçEï].'},{'Ğ“Å*H~W&Nè]FDhJFAyBÔIöG÷=JBÅF OLBáe].'},{'÷ÇIÙCS pOM.'})
aa.add('order',i.order.name,{'ÀViÖsî*EjÇFÒ^ CKó'},{'ÀHMCpéF=MCûìKZüFK^POCTAEKË.'},{'úAMöGĞ‘ÕRPNÍÃÿó'})
aa.add('truth',i.truth.name,{'øAÚFwÁ.'},{'÷VBOÄRCKÇ@ÅW@Å^GĞ˜ÿMCÚFAVBöPtWpFA=MCÆÏ.'},{'ıCDiAKGúoMCÉÚFA=DÿhÁ.'})
aa.add('purse',i.purse.name,{'ÛÔISÁFKíäæWXMP@Åö Deï.'},{'õ ~M*EÅFAÅriN[GÀ=öêFsKMCKéqMFÚBuRCXMëd.'},{'À~UCEEO:PdrJGĞ¢OÊ*zÁ OfSÁŞJ.'})
aa.add('escape',{'À'},{'ÀLAiFyO[@EñÁA DUqLSÕGøBÑwïßB~.'},{'øMCÆÓ+ööİNË:P ÁFAOWoÔ[ AAdVGĞ‘SCÓÿUEdGşÃjAKUİNğFXiCÇë+öÿt ~fBÉDGĞ—BÿTAPdRCMFBdVPMGúWXMëNË*L+Wy.'},
{'ÀJpI  ZAdV^:@irÇ*EØGıEONBzùÈ~V.'})local ao={}b.Escape=ao
local az=7
ao.N=az
local function b_(s,y,v)local f=y-s;v=v%(2*f);return v<=f and s+v or y-(v-f),v<f and 1 or-1 end
function ao.light(z,d,v)v=v+z.o[d]if d==1 then v=v%12;if v<3 then return 2+v,2 elseif v<6 then return 5,2+v-3 elseif v<9 then return 5-(v-6),5 else return 2,5-(v-9)end end
return(b_(2,6,v)),z.row
end
function ao.guard(z,v)local g,N=b_(1,az,v+z.o[3]);return g,z.gr,N end
function ao.seen(z,g,A,v)if not z.box[g*10+A]then for d=1,2 do local s,y=ao.light(z,d,v);if af(s-g)+af(y-A)<=1 then return d end end end
local s,y,N=ao.guard(z,v)return y==A and(s==g or s+N==g)and 3 or nil
end
function ao.solve(...)return(c.F[6035]or c.cold(6035,function()return ao,az end))(...)end
function ao.new()local z
for d=1,40 do
z={x=1+k(2),y=az,t=0,gx=2+k(4),o={k(12),k(8),k(12)},row=2+k(3),gr=3+k(2),box={},left=0+(Z.s(3)>=7 and 1 or 0)+(b.Hero.craftLevel(b.person,24)>=40 and 1 or 0)}
if z.row==z.gr then z.row=z.row==3 and 5 or 3 end
for X=1,7-d//10 do local s,y=k(az),1+k(az-2);z.box[s*10+y]=1 end
if not ao.seen(z,z.x,z.y,0)then local f=ao.solve(z);if f and f>=9 then break end end
b.pause(1)end
return z
end
function ao.go(...)return(c.F[6036]or c.cold(6036,function()return c,ao,e,az,b,af end))(...)end
local b6,b7,ea,eb=32,19,240,198
local function fR(...)return(c.F[6037]or c.cold(6037,function()return ao,aw,az,r,af end))(...)end
local function eJ(...)return(c.F[6038]or c.cold(6038,function()return ao,b6,b7,e,az,ea,eb,r,aa,b,fR end))(...)end
c.reg('play',{screens={escape=eJ}})aa.add('fight',{'Ğ‘'},{'÷JÖL&íZAIL+AKCÁ OV.'},{'ÀEKC]FwuWSN:*E=s =MWZÎhêFÅAÜÅAsÿMGøBZÎhXCu^FÆsÿMÒLUt ZADåŞêHGĞ¢ÁCêåWÑŠ+ö@&FÕRÏEöWà.'},
{'÷ZİuZp:RTÔG÷Q[èæ]FßÕ*zs.'})function r.hall(...)return(c.F[6039]or c.cold(6039,function()return r end))(...)end
end
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,j,r,aw,aa=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local i,T,ab,k=j.G,j.finish,j.act,b.Scene.dice
local function w(n)return e(n[1],n[2])end
local b4={{{'Ğ EKCÍ×'},{{'ìiSÓIôNñF@ÇIL.'},{'Ğ‘× DB ğF~ QJ.'},{'Ğ¢ZAöRFEON.'},{'÷iSAKğFUAAå.'},{'ÀIğ=FùSS.'},{'øwÉKDOJfpI=Tïó'}},
{3,{'ÀXZAt CHF Ã.'}},{4,{'÷iSAKğFUAAY~ùWP~.'}},{5,{'ÀIL=FZdIT@U.'}}},
{{'Ğ®ZFjNíÜN'},{{'Ğ ~Z[P 1890Ü~PWtCS&T.'},{'õWtINrÁP Y.'},{'õ 1908ŞJŞM[FtÍEÓt=ùQ.'},{'õ 1914 UZ[ëMS&ùó'},{'õ 1920ŞR HZdI.'},{'õ 1930 XNZWeJNó'}},
{2,{'õWtIN éuZŞ&ñMN.'}},{5,{'õ 1920 @IÄBj.'}},{6,{'õ 1930 XNZ DYNó'}}},{{'øà=ëå'},{{'Ğ BFKÆÔH.'},{'õÕAÆFÁRCOD.'},{'Ğ‘@UùQFCùS.'},{'÷ñ ÿğF& TO.'},{'ÀoİàVÿ Ğ¤^oFÕÄ.'},{'ì*ZÎ.'}},
{1,{'Ğ BFKÆä N^.'}},{2,{'õÕAÆFÁİS.'}},{3,{'Ğ‘@UùQFùSPCz=ùQ.'}}},
{{'ÀHéYWyO& Esi'},{{'úåArUFzAÇISV.'},{'Ğ—BVhsi:Wt.'},{'ÀH:@ØFuAÔŞ sO.'},{'õL[RN.'},{'şOÖZA SÁÎ.'},{'ìåAôd@FCÄ.'}},
{2,{'Ğ—BVhsi:*Ç=ùQ.'}},{4,{'õLJpICÇ.'}},{6,{'ìåAÒX CUF@[IÔO.'}}},{{'À '},{{'şyàFÇIN.'},{'ĞœDIe=FÕ*ÇU.'},{'øÚôNFCKVÎ.'},{'õ*H^Ü~*oÌBLÁT.'},{'Ğ‘M[ÜhAğ.'},{'õMèYéFe =NWj.'}},
{2,{'ĞœDIe=F[ÍS.'}},{3,{'øÚôNFKVÎPCÃ.'}},{4,{'ıÊùÈNRsPZBK.'}}},{{'Ğ dp&CH~'},{{'ú~PPÓtIÔO.'},{'ÀLÊ Dí@[FKd.'},{'õOPrUFy+.'},{'Ğ¢NPÒAdB.'},{'şu=P ÃIL.'},{'øö*H~WMŞ*zJ.'}},
{2,{'ÀLÊ DíWtIÔOFKd.'}},{4,{'Ğ¢NP ~o=ùÈÔO.'}},{6,{'øö*H~ DMP Ì.'}}},
{{'Ğ ù ÿ@ DYV'},{{'øÕÈTDq.'},{'Ğ—JÖ~FKDÖÆÚu.'},{'şÚBsğMFKYM.'},{'õÖdëJ^ Úó'},{'÷ÇIAÈKDÇ.'},{'À~ÈiFEN].'}},
{2,{'Ğ—JÖ~FIÉM.'}},{3,{'şÚBjÁNFKYM.'}},{6,{'À~ÈBd@EÊğ.'}}},{{'úÁR]EDe'},{{'ìDZP@[IL.'},{'õr]IJWVFspJ.'},{'õ@ByÁWàFjAùS.'},{'õôNCZôF~o.'},{'õ ÃIOS.'},{'õWtIÔBJWU.'}},
{3,{'õ@ByÁWàFÉDÊWEDà.'}},{4,{'õôNCZôF~oFHÁ.'}},{5,{'õÒAdB]ASEYùó'}}},
{{'Ğ—ÿ'},{{'Ğ¯FĞœQhĞ˜F O^Şó'},{'ı^ áö D@L.'},{'÷èàfuBÏEJ.'},{'Ğ§dPïËFuAÿÁ Ô.'},{'÷yËR^fuBMWj.'},{'À~pJ*AWNS.'}},
{1,{'Ğ¯FKÎhĞœQhĞ˜FWj.'}},{3,{'÷èàfÁŞèURNqÉ.'}},{6,{'À~pJ*AWNSF ~]Ãó'}}},
{{'ìíÆyNU'},{{'õSÓ+@@Ø.'},{'şYÁ@ÊFÁSÒæCÊ.'},{'ÀL+&hÅMFs&hÅM.'},{'Ğ¢i ~oFße.'},{'ÀHñUëiCWÓ+^.'},{'÷Ó+ eqäM ÿÁ.'}},
{2,{'şYÁ@ÊF~ßRÒNó'}},{4,{'Ğ¢iBNFOXN XÙ].'}},{5,{'Ğ•ÿÁRCKDHUFÕMPeh~.'}}},}j.DOC=b4
local d0={{'Ğ‘'},{'Ğ¯ÿ'},{'Ğœ'},{'Ğ‘'},{'Ğ§'},{'Ğ¨'}}i.ledger={name={'ø '},at={440,67}}aa.add('ledger',i.ledger.name,{'øFwÉFÆT^ ÒÁ DYV.'},
{'ıËUf~ÆDHíKMW áJÎAZAEOÄW^G÷à:WÓMCÿAÆKTFRà]h~ÆDHíÁGĞœğ:*ÇI~=Vq~ÆKSTGøMCÆFwÉ.'},
{'úo*H*HDÇFeRN.'})local function dE(...)return(c.F[6040]or c.cold(6040,function()return b4,k end))(...)end
function i.ledger.new(a,U)local s={1,2,3};a.kind={}for d=1,3 do a.kind[d]=table.remove(s,k(#s))end
a.lv,a.i,a.miss,a.z=U,1,0,a.z;dE(a)
end
local function ev(a,d)return ab(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;T(a.miss==0 and 3 or 2,e('õCA=UGúÆBT DOFwÁ XSAáM.'))else b.err=e('øÙG÷+öÿhDY.');dE(a)end
else a.miss=a.miss+1;b.err=e('Ğ—ÌIÁPL].');if a.miss>=2 then T(a.i>1 and 1 or 0,e('Û pOZAñ]GĞ¢LIé@ó'))end end
end)end
local function dj(...)return(c.F[6041]or c.cold(6041,function()return r end))(...)end
local function fD(...)return(c.F[6042]or c.cold(6042,function()return r end))(...)end
function i.ledger.draw(...)return(c.F[6043]or c.cold(6043,function()return b4,d0,e,r,w,b,ev,D,dj,fD end))(...)end
i.scale.at={440,67}aa.add('scale',i.scale.name,{'úLÖïÎPÌrHTFAOs.'},{'Àeé MëØhGõ&@CeAf Øh æM[İrHËqKÚN tF*OØPDÁRäGøMCÆö ÿÁ OFAuBñÁ[PİeË.'},
{'õÌ jLAH]:PGĞ§t@JCX ùFt CTDØ.'})local c5,c4={22,27,33,40},{24,31,39,48}local function fM(g,l,d,q)local J,t=c5[d]*q/2,c4[d]*q;local f=J*0.4
r.box(g-J*0.62,l-t*0.5,J*1.24,t*0.36)r.shape({g-J,l,g-J,l-t*0.58,g-f,l-t*0.68,g-f*0.7,l-t*0.8,g+f*0.7,l-t*0.8,g+f,l-t*0.68,g+J,l-t*0.58,g+J,l},1)r.ball(g,l-t*0.9,f,1,t*0.12)end
function i.scale.draw(...)return(c.F[6044]or c.cold(6044,function()return j,e,r,w,b,c4,c5,af,ab,R,T,D,P,fM end))(...)end
aa.add('field',i.field.name,{'ÀHACy~ÎCNğFAÆ~ïRCD@Ê.'},
{'Ğ ^jAKTs]FËBæßÔGõrCÄéh ÁFBjAáö[ÍeGõÜeCÔrVCÿğGøQCÆ+ÿöİNËPOÿNëGıLFÅq^By~Ç.'},
{'ÀHAÁfXVGĞ§tèUCØOÿJpFt GìAÒ:PLMÌIZAáC.'})local b6,b7=46,32
function i.field.draw(...)return(c.F[6045]or c.cold(6045,function()return j,b6,b7,aw,e,r,b,af,ab,T,D end))(...)end
i.load.at={440,67}aa.add('load',i.load.name,{'Ğ£ÕACÿABTs]CpEV.'},{'øMCÆÿFAuPD×NëzùGøMCÆÏEÆzùFAuPLÁ[PEiGĞ‘çC+SBzùRCLÁFKÑ^rOCÿAFyP T^ CKAÉáJÓIÃ.'},
{'Ğ£æZpI fÃÿGÀ=yZ[ Ù&h:WÁGĞ§wáJÓIKCÏFÕÔ@Åó'})function i.load.new(a,U)a.trips,a.trip,a.w,a.on=U==1 and 2 or 3,1,{},{}
a.cap=70+k(6)*5;local fB=({4,2,1})[U]or 2
local a8={}for X=1,a.trips do
local f=2+k(2);local ba=a.cap-k(fB)+1
for d=f,2,-1 do local s=B(8,P(ba-8*(d-1),E(ba/d*(60+k(80))/100)));a8[#a8+1]=s;ba=ba-s end
a8[#a8+1]=ba
end
while#a8>0 do a.w[#a.w+1]=table.remove(a8,k(#a8));a.on[#a.w]=0 end
end
local function eG(g,l,q)local x=q/2;local z=B(4,E(q*0.12))r.box(g-q*0.3,l-q*0.66,q*0.6,q*0.32)r.path({g-x+z,l-z,g+x-z,l-q+z});r.path({g-x+z+5,l-z,g+x-z,l-q+z+5})
for d=1,3 do r.path({g-x+z+(q-2*z)*d/4,l-z,g-x+z+(q-2*z)*d/4,l-q+z})end
r.path({g-x+z,l-z,g+x-z,l-z,g+x-z,l-q+z,g-x+z,l-q+z,g-x+z,l-z})r.box(g-x,l-q,q,q)end
local function fN(g,A,C)r.ball(g,A,5);for d=0,5 do local s=d*math.pi/3;r.ball(g+math.cos(s)*11,A+math.sin(s)*11,2)end
r.ball(g,A,C*0.5,2);r.ball(g,A,C*0.6,2);r.ball(g,A,C,1)end
function i.load.draw(...)return(c.F[6046]or c.cold(6046,function()return e,r,b,ab,eG,T,D,B,P,fN end))(...)end
i.dx.at={440,67}aa.add('dx',i.dx.name,{'ÛÈç]EA=ÈYÕ.'},{'Ğ‘ç]hJN[FÄWOÊNCZAÓQzÊNGşhXN@Á ~o*z=FAurêNP spGõäVèJG÷OØ&ÜViMFTğCz=A ThYÕ&GşÚBKÁF=MCûÀáÖ]ü.'},
{'ı] DÇ ~o OGĞ§tèUCK=yZÓIØäVFtPCDLDØ.'})local a_={{'ı '},{'Ğ˜ '},{'Ğ“CYM X?'},{'õÁ '},{'÷ ûü'},{'Ğ§wÄ S?'}}
local be={{{'ıGĞ ×CBÑwUÏRCJ.'},{'÷MFDM? Ğ­wÉFÑwÔz.'},{'úßèUW@NDBÉÒ DM.'}},
{{'Ğ¥Y~ÎhTGĞ¯ ÏFTN[FÚS.'},{'Ğ©X]GĞ˜ôF]?'},{'Ğ“O&ŞCäM[RÅ.'}},{{'øGĞ©Xßç.'},{'Ğ! õXÒÔFOÊFTÜØ.'},{'À~ æFwYÁ M.'}},
{{'Ğ yOßLSÁ?'},{'ĞœÔ= TT-GĞ­w@æö?'},{'Ğ‘+=F[PèU.'}},{{'Ğ--GĞœÚqHó'},{'Ğ-..GGĞ“XÈç].'},{'Ğ..GĞ¢jÍwS^*pJ.'}},
{{'şPfÿFTBAÁğ.'},{'õLBzGşOÄFİOoË.'},{'úAzGĞ‘çC&ÏEÉN[.'}},
}local a6={{{' '},{'zPÜÅ'},{'  ù'}},{{' '},{' '},{' '}},{{' '},{'çßOÊ'},{'çßK æ'}},
{{'HIRi'},{''},{'JESs'}},{{'iEy]'},{'iEO]'},{' Á'}},{{'Ã TP'},{' '},{'Ã ~Az'}},
}local ee={{{'ıéiFUÒN@UIw*Fw*HÅ.'},{'Ğ§öFTöFÓ+AMöP.'}},{{'Ğ–XFéiGĞ¢jÍwSIö.'},{'øIÉJFSqJ X.'}},
{{'÷ZRNGøBehÑr&öI@BzÁ.'},{'øÏEÉYMFßT-wÕó'}},}local ei={1,1,1,2,2,3,2,3,3,1}function i.dx.draw(...)return(c.F[6047]or c.cold(6047,function()return a_,j,e,a6,ee,r,be,ei,w,b,ab,k,T,D,dj,B end))(...)end
end
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e=b.L
local p,W,O,aq,Z,aa,aE=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local k,bv=O.dice,b.Sky
local function w(n)return e(n[1],n[2])end
local M={cur=nil,film=nil}b.Way=M
local bp={foot={{{'Ğ¢SÏBÚJBdGõ&ùBN[fû÷pFÁ OßYÈË]ü.'},{{'÷'},{t=-20,e=8,m=5},{'úèYJPö@eGøEÉ~o.'}},{{'ÀHpIj^'},{m=2},{'Ğ¢SÏBådIBKe^GĞ§LÕôdP Á yÚJ.'}}},
{{'ĞœáôLÕ Å*HJZ[GúDJdI~ÆÓíA-w=pIûLMü.'},{{'À '},{},{'ıLMGĞiRpAJFwpJ.'},{3,62},{h=-4,st=5,t=20},{'ıLJGıEdGÛWMÌIANCy ió'}},{{'Ğ˜ÈH'},{t=40,e=-5},{'Ğ‘HRBeÊGÛ AB.'}}},
{{'øD@ØGĞ˜ÔWÙ^@ÅßAXÇëÊWË.'},{{'Ğ˜AEAXNIÜàs'},{m=6},{'úAKZFwP@Åö Deï.'},{5,50},{rob=30,st=12},{'Ğ“àBrOZpGşSÁÍçó'}},{{'Ğ‘ÈLÕr'},{e=-10,t=15},{'ıÚuÇIEXCuAÉDJ:WKAVó'},{2,68},{rob=30,h=-5,e=-10},{'ıÚòPeheGõLïAË.'}}},
{{'Ğ£@eAuGøFÌAÉMÈÙAûü.'},{{'øOI TÎ'},{s=12,r=1},{'şpGĞ—QE].'},{3,70},{s=6,h=-3,m=-3},{'Ğ¢ÙíÉJGĞ£ oBAyíÃ.'}},{{'À '},{m=3},{'Ğ˜-BLBdrJZ.'}}},
{{'Ğ¢BÏBÆeFALÊ TrJBßBe&.'},{{'ÀLÈK@L^'},{t=45,e=4},{'À~@L^ŞCDAsùqKJuGÀ~op.'}},{{'Ğ˜FÉÎ'},{h=-4,st=3},{'øCÎGøEOéÙ.'}}},
{{'÷ÅíÌÁ@CioqSNPFwhÏ.'},{{'À'},{t=25,e=-6,s=25,m=8},{'õİi=ÍAğGøiZBH^FæCÌD.'}},{{'ÀeQ['},{},{'ûĞ—ePjüFîJBuBŞÁ^.'}}},
{{'÷+ëeCCAİÚGşDPL+AMÙ.'},{{'Ğ“ '},{m=5},{'şDŞÙG÷ŞR îJ[ e.'},{5,64},{h=-10,st=12,hurt=1},{'ÀÌRCKOZdGúZpIJ.'}},{{'ú '},{t=35,e=-6},{'õrCEK]FA+VÒjÍEçó'}}},
{{'øBTÉMôSVqoMÍGûĞ˜PéÅWNFNh~@EÊhyàDü.'},{{'À~SM[ +'},{r=-1,m=12,st=-8},{'ú XJPj TGøBhXUPCY~ùq~ÆT.'}},{{'ÀæSÈê'},{m=3},{'ú spJrS&GĞ£RÏE ùSÒNO.'}}},
{{'õ T=CMİSÁGşOÄGÀ~MSß.'},{{'À'},{c=4,m=4},{'õÔANCYàBAspíûÉOIÆLü.'},{6,60},{c=-3,st=6},{'õLÁØTFP ËDGìQZAJT B=Ë.'}},{{'ø '},{m=2},{'şD OHÊßïÙ.'}}},
{{'Ğ ZTGĞ£îQSIKñïÙFA]Fw+].'},{{'Ğ˜  ù'},{m=4},{'÷YùCÉKSGĞ£îQSIÄrDZA.'},{4,66},{t=50,e=-8},{'÷YùCsEBFBÄ sAÍYX.'}},{{'Ğ–ÈäæÏ'},{t=35,e=3},{'ÀHæhKîJ@eqäZFwKñïŞîQS.'}}},
},wheels={{{'Ğ“ØGúoëö@eFAÄ ÏE=Ù.'},{{'úD×VM[qUÇIYÌ'},{t=5,fix='wheel'},{'Ğ“ØIÄ áZAFyRCáJ[@Å.'}},{{'ı '},{k=-2},{'ıJGşYÌELI OH.'}}},
{{'÷EL~M@eGÀDWMëK+heó'},{{'Ğ–'},{t=25,m=2},{'ÀHEÃ[@GúÆñïdIKXNIÿÁ O.'}},{{'ÀHpÔ['},{t=5},{'ÀHÙGşeByÙJBD.'},{3,58},{k=-1,t=15,m=-3},{'Ğ ÚBáZAÚOÑ„ëåó'}}},
{{'Ğ£ yoÜYÓNôSVWPYuSöGõYuSIÄCÏ.'},{{'À'},{c=2,m=8,t=8},{'ú JPö@eGøBP~ZEó'},{6,78},{rob=25,st=10},{'õ Ñ„ÔCEÅÁGĞ˜ UIÙÊ*H.'}},{{'Ğœ'},{m=-2},{'õYuSIä~ZBdP^.'}}},
{{'À~ TK^ DGĞ VÎFw-wäM[RÅ.'},{{'úD×VM[qKXN'},{t=25,e=-4},{'úÁíäÚE=GĞ˜JF=ñ]ó'}},{{'ÀNIHCDT'},{m=3},{'øBe ËNCDWJ[.'},{6,50},{k=-2,t=20},{'øBe ËNCXJZÓ.'}}},
{{'ıe OGĞœA öŞCÔqêCÉåÊö.'},{{'ìQÖAäÈÂ· $2'},{c=-2,t=10},{'ÛïÙGĞ›IKZBYö.'}},{{'÷ '},{m=6},{'ÀHNSGĞœA~HJFIN.'},{3,48},{k=-2,c=-3,t=40},{'÷SAKL+oGĞ¦UBÄHà.'}}},
{{'Ğ˜ÒÆÄJPDÎGú +NrL+oCFTN[FMN.'},{{'÷JÖALQ[İO'},{st=3},{'Ğ pGúrJİ&.'},{3,74},{k=-2,h=-8,hurt=1},{'ş&BîJdIoLÌGÛPİöNó'}},{{'õDÈALQ'},{t=10},{'ú á×VZ[ ^qMJÜà.'}}},
{{'ĞœJAäêöP~ŞİY~ùFXihÌQÎ.'},{{'ş Â· $1'},{c=-1,m=6,st=-4},{'şP~CZJ[WVNfBY^ GøCVJ.'}},{{'øOIj^'},{t=5},{'õ+EEæCGıÚViZp.'}}},
{{'Ğ£èáBDMôSVP Ñ„OCALÁWiGĞ¤OíX@ÅhÑ„i.'},{{'ìQÖÂ· $2'},{c=-2},{'úPpJİM×ùöGøByeCİuH=.'}},{{'ÀäÖËU'},{m=8},{'ıËUVRCGĞœá Xå[Wj.'},{5,60},{c=-4,st=5},{'ıËUÍÙG÷EOÑ„^PEeó'}}},
},}M.EV=bp
M.EV=bp
local function bS(...)return(c.F[6048]or c.cold(6048,function()return e,aq,b,R,k,D,B,P end))(...)end
local function fH(g,a)local q={}local function J(n,fu,eO)if n and n~=0 then q[#q+1]=e(fu,eO)..' '..(n>0 and'+'or'')..n end end
J(g.t,'Ğ¼Ğ¸Ğ½ÑƒÑ‚','minutes');J(g.e,'Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy');J(g.h,'Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health');J(g.s,'ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food');J(g.c,'$','$');J(g.r,'Ğ¿Ğ°Ğ¹ĞºĞ¸','rations');J(g.k,'ÑĞ¾ÑÑ‚Ğ¾ÑĞ½Ğ¸Ğµ Ğ¼Ğ°ÑˆĞ¸Ğ½Ñ‹','vehicle')return q[1]and' ('..table.concat(q,', ')..')'or''end
function M.locked()return M.cur~=nil end
function M.start(...)return(c.F[6049]or c.cold(6049,function()return c,e,bv,aq,b,p,M,k,B,E end))(...)end
local function bM(a,K)if not a.sky then a.sky=bv.make(a.path)end;return a.sky[K or a.i+1]or 1 end
local function aX(a)return a.v and aq.getVehicle(a.v)or nil end
function M.plan(...)return(c.F[6050]or c.cold(6050,function()return W,bv,aq,b,p,D,B,E,aX,bM end))(...)end
function M.town(a)local q=p.S(b.hero);local v=q and p.Cities()[q];return v and not v.ghost and q or nil end
local cX={{'×íôt-wÄ'},{'pEÒt*Q'},{'iFXiRSRuÇ'},{'Aô-wğ'},{'zíÕ Ñ„ÔO'}}
local function T(...)return(c.F[6051]or c.cold(6051,function()return e,cX,w,aq,b,p,M,D,E end))(...)end
function M.stop()local a=M.cur;if not a then return false end;return c.tx(function()T(a,a.msg);return true end)end
local function dd(h)if not h.alive and(h.deathCause==nil or h.deathCause=='exhaustion')then h.deathCause='road'end;if not h.alive then M.cur=nil end;return not h.alive end
function M.limit(a)return(a.m=='ride'and aX(a)and aX(a).kind=='car'and 24 or 22)*60 end
function M.go(...)return(c.F[6052]or c.cold(6052,function()return c,bp,e,aq,b,p,M,bS,k,T,D,B,aX end))(...)end
function M.answer(...)return(c.F[6053]or c.cold(6053,function()return c,bp,e,Z,w,b,M,bS,R,dd,k,fH,aX end))(...)end
function M.rest(...)return(c.F[6054]or c.cold(6054,function()return c,e,b,M,bS end))(...)end
local function fy(a)if M.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and aX(a)and aX(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function M.night(...)return(c.F[6055]or c.cold(6055,function()return c,e,b,aE,M,R,dd,P,fy end))(...)end
function M.fuel(...)return(c.F[6056]or c.cold(6056,function()return e,aq,b,M,aX end))(...)end
function M.onward()local a=M.cur
if not a then return false end
local fw=a.seen
for X=1,90 do
if not M.go(a.sp or 1)then break end
if M.cur~=a or a.broken or a.ev or a.msg or a.seen~=fw or bM(a)~=bM(a,a.i)then break end
b.pause(3)end
return true
end
local function fs(...)return(c.F[6057]or c.cold(6057,function()return p end))(...)end
local function fA(s,y)local cD,cE=p.xy(s);local dR,dS=p.xy(y);local N=B(af(cD-dR),af(cE-dS));local h={}
for d=0,N do h[d+1]=1+E(cD+(dR-cD)*d/N)+E(cE+(dS-cE)*d/N)*b.cols end
return h
end
local ed={rail='train',air='plane',bus='bus',lift='lorry'}function M.roll(...)return(c.F[6058]or c.cold(6058,function()return b,p,M,fs,fA end))(...)end
function M.tick()local G=M.film
if not G then return false end
G.wait=nil
local dk=D(#G.path/2)if G.ev and G.at+G.step>dk then G.ev=nil;G.at=B(1,dk);b.screen='scene';return true end
G.at=G.at+G.step
if G.at>=#G.path then return M.land()end
return true
end
function M.land()
local G=M.film;if not G then return false end
M.film=nil;b.err=G.err
local q=G.back or(p.S(b.hero)and'place'or'map')b.screen=G.ev and'scene'or q~='way'and q or p.S(b.hero)and'place'or'map'return true
end
function M.force(q)local G=M.film
if G then
if q=='way'then return nil end
if q=='scene'and not G.ev and b.Scene.q[1]then return nil end
if q~='scene'then G.back=q end
return'way'end
if M.cur and q~='way'and not(q=='hands'and M.cur.broken)then return'way'end
end
local function b_(G)if G.wait then return end
G.wait=true
local aN,C=pcall(function()return ctx:after(G.m=='air'and 500 or 420,function()
if M.film~=G or not G.wait or b.task then G.wait=nil;return end
b.run(function()return b.ready(b.act(M.tick))end,false)end)end)G.hand=not aN or C==false
end
local function dM(...)return(c.F[6059]or c.cold(6059,function()return bv,b,p,B,P end))(...)end
local function e_(g,A,e7,n,x)b.text(g,A,e7,130,15);b.box(g+120,A+2,98,12);local f=D(94*R(n,0,x)/x);if f>0 then b.ink(g+122,A+4,f,8)end
end
aa.add('way',{'ı'},{'ıAZAÈEÃGşh~ Ñw~ÆNíT.'},
{'ÛLMC~:WKßZADHGĞ‘DC=MÍçCZFÙBApTGûÀzJüPOÿNWZ BdFûøÏü*LUÓMëÔHGÀÚ~BÆLÁ:PWÏqYYÁè+UCAdGõÜeCEÔAæßsOM[FKoM[ ZAáQ[GûıEyü ÁÒt C~^FKíÉK=yM[ Uó'},
{'õ@eCDö[ öFñAAK~GĞ˜~ spM XP TÃ.'})local function eK(...)return(c.F[6060]or c.cold(6060,function()return e,ed,w,b,p,M,D,B,P,b_,dM end))(...)end
local function au(...)return(c.F[6061]or c.cold(6061,function()return c,bp,e,cX,aa,bv,w,aq,b,p,M,eK,D,e_,E,aX,dM,bM end))(...)end
M.wx,M.apply=bM,bS
c.reg('way',{
reset=function()M.cur,M.film=nil,nil end,extra=function()return{c=M.cur}end,setExtra=function(g)M.cur,M.film=g.c,nil end,screens={way=au},})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,ak=b.L,b.roll
local p,W,bP,d3,r,aw,Z=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local m,aD=b.Street,b.EduLaw
local bd,k=m.kit,b.Scene.dice
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
local bO={{{'ı^ëéOo'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'şÊB= à'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'ı^@éO'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'ú Ñ„'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}m.DWELL=bO
local ca={hall={3,{'uqSI TÉJ'},{'LQğFAyCÆ~ï ÅË'}},
kitchen={8,{'LÎCæğF~ÆÔ'},{'×íİÅKFİÅCËöå'}},living={12,{'ToÎCd'},{'KNP OfOíe'}},
bed={24,{'Qíİçùj'},{'dëF^WôŞ^'}},books={14,{'DoÎhQdW YX yÕ^'},{'UA DO&ùjFÆVCûÃ]Dü'}},
office={30,{'uñr DWNV'},{'QíAíyÙù'}},nursery={3,{'ZT-KHÁ]Gõj DJESV'},{'öÄhsùFRÁ sMBuN'}},
work={10,{'=i ÕùVPÍQ'},{'HNFehAÎ'}},shop={18,{'ÄÅí ÃC-Kô'},{'eí*LQé'}},
gym={6,{'Ëé BeCÃ'},{'éÁğCLQA ÚOÑ„^'}},bath={4,{'Ñ„àu@VFKAKÎ'},{'L=è&ù'}},
garage={11,{'oDÅUqT&DO'},{'Ñ„BİeFV'}},empty={9,{'eíDå*ptFÆÉuN'},{'ToBÙù^İ DU'}},
}local function dB(d)return d=='hall'and e('À')or d3.roomName(d)end
function m.plan(...)return(c.F[6062]or c.cold(6062,function()return bO,b,D,F,ak end))(...)end
local function dc(C)local f=0;for X,aV in ipairs(C)do f=f+#aV end;return f end
local function aH(t,K)for G,aV in ipairs(t.b.r)do if K<=#aV then return G,K end;K=K-#aV end end
local function cv(t,G,a)local f=a;for d=1,G-1 do f=f+#t.b.r[d]end;return f end
function m.near(t,K)local G,a=aH(t,K);local ai,aV={},t.b.r[G]if a>1 then ai[#ai+1]=K-1 end;if a<#aV then ai[#ai+1]=K+1 end
for X,g in ipairs(t.b.st[G]or{})do if g==a then ai[#ai+1]=cv(t,G+1,a)end end
for X,g in ipairs(t.b.st[G-1]or{})do if g==a then ai[#ai+1]=cv(t,G-1,a)end end
return ai
end
local function bX(t,s,y)for X,d in ipairs(m.near(t,s))do if d==y then return true end end end
function m.onward(s,y,t)t=t or m.get().h
if s==y then return s end
local bC,Q={[s]=s},{s}for X,C in ipairs(Q)do for X,d in ipairs(m.near(t,C))do if not bC[d]then bC[d]=C;Q[#Q+1]=d end end end
if not bC[y]then return s end
while bC[y]~=s do y=bC[y]end
return y
end
local function co(t,K)local G,a=aH(t,K);return t.b.r[G][a]end
b.Rules.add('burgle',{'Ğ§ '},{'úA^QFÇIùU]CAÄALÕ*zæö@EON.'},{'øMCÆÓ+ööİ^QFy*L:@ñA+oöİ^QFÃ&ù ÑGĞ¢hy s&N@B~FDåh~oFßMPHGĞ—jMFAŞN[GĞ›CWJÉAToNFßoWMPWJó'},
{'ú Bo*HN[qÁëW jKGõDNMÌfQFÇQ[ ZAO[G÷*LØEÑBæßAA é]FßÑw]GøBONCäN[PÌI^.'})
function m.scout(d)local u=p.S(b.hero)if not u or d>p.Cities()[u].class+1 then b.err=e('Ğ¢ğ@^V ÌIN.');return false end
m.look=d;b.screen='houses';return true
end
function m.burgle(...)return(c.F[6063]or c.cold(6063,function()return c,bd,e,m,b,p,F end))(...)end
local function eM(...)return(c.F[6064]or c.cold(6064,function()return bO,bP,e,m,w,b,p,dc end))(...)end
function m.enter(...)return(c.F[6065]or c.cold(6065,function()return c,e,m,b,dc,k,co,E end))(...)end
local function dr(t,aZ)local h=b.person
t.over=true;bd.warm(t.c,aZ and 14 or 7);bd.take(h,t.got)if t.got>0 then bd.name(aZ and 1 or 3)end
t.case=bd.caught(t.c,e('şOBE^^'),40+t.got,12+t.k*4,aZ and 35 or-12)b.log(e('ø'),e('Ğ§@^GĞ£ÌUEÆ')..b.dollars(t.got)..'.')
end
local function cA(...)return(c.F[6066]or c.cold(6066,function()return e,m,B,P end))(...)end
local function dz()return E(Z.s(3)*0.8+W.craftLevel(b.person,24)/16+(Z.has('soft')and 4 or 0))end
local function bx(t)return not t or t.over or t.met end
function m.step(...)return(c.F[6067]or c.cold(6067,function()return c,e,m,b,bx,k,bX,co,B,aH,dz,dB,cA end))(...)end
function m.search(...)return(c.F[6068]or c.cold(6068,function()return c,e,ca,m,w,b,bx,k,co,B,dz,E,cA end))(...)end
function m.still()local t=m.get().h;if bx(t)then return false end;return c.tx(function()t.note,t.say=e('Û jLAAMNCC.'),nil;cA(t,0);return true end)end
function m.out(...)return(c.F[6069]or c.cold(6069,function()return c,e,m,Z,b,bx,dr,B,aH end))(...)end
function m.awake(...)return(c.F[6070]or c.cold(6070,function()return c,aD,bd,e,m,Z,b,R,k,D,dr,B,F,aH end))(...)end
local bD
local function fo(t)
local a4=t.up==2 and not t.over and t.own
local av=t.k..':'..t.b.n..':'..t.c..':'..t.at..':'..t.own..':'..t.up..(t.over and 1 or 0)..(t.got>0 and 1 or 0)..(t.dog or 0)if bD and bD.k==av then return bD.out end
local cG=bP.BASE
local ai=bP.build(t.b,t.c,function(C,am,aP,dQ)
local function aA(K)local G,a=aH(t,K);return dQ+(a-1)*am,cG-(G-1)*aP end
local dJ=P(56,aP-10)if not t.over then
local g,l=aA(t.at)r.man(g+am/2-(t.at==t.own and am*0.24 or 0),l-4,dJ,{coat=1,hat='cap',arms={16,48,-15,40},hold=t.got>0 and function(as,M)r.ball(as(-18),M(44),7,3)end or nil})
end
local g,l=aA(t.own)if a4 then r.man(g+am/2+(t.at==t.own and am*0.2 or 4),l-4,dJ,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(as,M)for d=0,7 do local s=d*0.785;r.path({as(26)+math.cos(s)*8,M(60)+math.sin(s)*8,as(26)+math.cos(s)*16,M(60)+math.sin(s)*16})end;r.ball(as(26),M(60),5,2)end})
elseif not t.over then
r.ball(g+17,l-22,4,2)if t.up==1 then for d=0,2 do r.path({g+24+d*8,l-32-d*4,g+28+d*8,l-37-d*4,g+32+d*8,l-32-d*4})end
else for d=0,2 do local s,y=g+26+d*9,l-36-d*8;r.path({s,y,s+6,y,s,y+6,s+6,y+6})end end
end
if t.dog then local ay,n=aA(t.dog);r.shape({ay+am-34,n-4,ay+am-34,n-13,ay+am-16,n-14,ay+am-14,n-21,ay+am-6,n-19,ay+am-6,n-13,ay+am-11,n-11,ay+am-11,n-4},1)end
b.pause(3)for G,aV in ipairs(C)do for a=1,#aV do
local s,y=dQ+(a-1)*am,cG-(G-1)*aP
if a<#aV then r.shape({s+am-4,y-42,s+am+4,y-42,s+am+4,y-3,s+am-4,y-3},2)end
for X,Q in ipairs(t.b.st[G]or{})do if Q==a then
local f=7;local J,v=P(34,am*0.42),aP/f;local q=s+am*0.5
r.shape({q+J-12,y-aP-2,q+J+8,y-aP-2,q+J+8,y-aP+3,q+J-12,y-aP+3},2)local h={q,y-3};for d=1,f do h[#h+1]=q+(d-1)*J/f;h[#h+1]=y-d*v;h[#h+1]=q+d*J/f;h[#h+1]=y-d*v end
for d=f,1,-1 do h[#h+1]=q+d*J/f;h[#h+1]=y-d*v+v*1.7>y-3 and y-3 or y-d*v+v*1.7 end
r.shape(h,4)
end end
end end
end,function(g,A,am,aP,G,a)local K=cv(t,G,a)if not t.over and K~=a4 and K~=t.at then r.slope(g+3,A+3,am-6,aP-6,8)end
end)bD={k=av,out=ai}return ai
end
local function au(...)return(c.F[6071]or c.cold(6071,function()return c,bO,bP,aw,e,m,w,b,bx,P,fo,aH,dB,E end))(...)end
c.reg('night',{reset=function()bD,m.look=nil,nil end,screens={burgle=au,houses=eM}})
end
do
local b=c.V
local D,P,B,E,R,af=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local e,j,r,aa,Z=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,T,ab,k=j.G,j.finish,j.act,b.Scene.dice
local p,W,aq,al=b.World,b.Hero,b.Transit,b.Gigs
local aJ,aG,aO=math.sin,math.cos,math.pi
local function w(n)return e(n[1],n[2])end
local function F()return b.elapsed or 0 end
i.wire={name={'÷ ù'},at={438,64}}aa.add('wire',i.wire.name,{'÷+oÖT*ziW*+OMStÒÚEC^L.'},
{'øMCÆziFK^P+MCä~:RCÆÓ+&hØ ZAOëJ&*EGÀH~BÉLÌTö[qÉä~ÇWØIJğGøòÆØ*H~fuŞOÊN[@EÑÚEÃFßN*HêN.'},
{'ÀH~PİQCM×GĞ§tèUCLàJFtPCùUT.'})local bn,bo={0,1,0,-1},{-1,0,1,0}function i.wire.new(...)return(c.F[6072]or c.cold(6072,function()return bn,bo,b,af,k,D end))(...)end
local function dx(a,K)for d,h in ipairs(a.p)do if h[1]==K or h[2]==K then return d,true end;for X,V in ipairs(a.l[d])do if V==K then return d,false end end end
for X,V in ipairs(a.b)do if V==K then return 0,true end end
end
function i.wire.left(a)local f=a.m-a.cut;for X,Y in ipairs(a.l)do f=f-B(0,#Y-1)end;return f end
local function bX(a,d)local Y,h=a.l[d],a.p[d];return#Y>1 and(Y[#Y]==h[1]or Y[#Y]==h[2])end
i.wire.joined=bX
function i.wire.tap(...)return(c.F[6073]or c.cold(6073,function()return i,e,b,af,T,D,bX,B,dx end))(...)end
local function eI(...)return(c.F[6074]or c.cold(6074,function()return r,aG,aJ end))(...)end
local function e2(a)local q=D(P(438/a.w,400/a.h));return q,D(240-q*a.w/2),130 end
local function fP(...)return(c.F[6075]or c.cold(6075,function()return b,af,B,P end))(...)end
function i.wire.draw(...)return(c.F[6076]or c.cold(6076,function()return i,e,r,b,ab,eI,T,D,e2,dx,fP end))(...)end
i.wheel={name={'÷UÖYÌ'},at={438,64}}
aa.add('wheel',i.wheel.name,{'÷ÇIÿU]CYÌEAKDÖsd]Gúé@YßIUCNÁ.'},{'÷=JBMFïÆAoCKOGÀX^ XÅÊCğfpEÆCÑwçEO Á ÿÁrñÔGÀÓCTÚEKeBLMCËôLÕ ~ïFÉÓ+ööqÉ f~ÎCy+UGıC=LÁFyRCsDÇ.'},
{'şèdB~=fKCÁèæßÇIööÜËGĞ‘Õ éÒAÕF ThhUó'})local bu={{'ú'},{'ú'},{'À'},{'Ğ—'}}
local cY={{{'Ğ‘ÔíÍ&íjBKQZdIEeCAådIBKe^.'},{'ĞœoBKJB+ BÔGÀò T=Ä.'}},
{{'øö Á@æGşŞÁP yo*EjhïH.'},{'ı^OŞÁP töFoBáJdIÆÃGúJ.'}},
{{'÷ H=@eFXI×ùGşAC=J.'},{'À~æZFKDÙFJGĞ—ÌIAPÁ D.'}}}
function i.wheel.new(a,U)a.st,a.where,a.n,a.err,a.oil,a.last=1,k(3),{0,0,0,0,0},0,1,nil
local d=k(5)local function di(N)d=(d-1+N)%5+1;a.n[d]=a.n[d]+1 end
for X=1,5 do di(2)end
for X=1,1+U*2 do di(k(2)==1 and 2 or 3)end
end
local function bi(a,aZ)a.err=a.err+1;a.msg=aZ
if a.err>=4 then T(0,e('şYÌELÓZE=LØGĞ“AQPÒOFACR Ëğ.'));return true end
end
function i.wheel.prop(a,d)a.put=d~=3 and a.where==d and d or nil
if a.where==d then a.msg=d==3 and e('õL]fÌIA H].')or d==1 and e('şjAKİYÁGĞœoBL+JBQ.')or e('ıÓíK@^OGĞ¢LIuRCÔuN.')
else if bi(a,w(cY[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function i.wheel.across(a,d)return not a.last or(d-a.last)%5==2 or(d-a.last)%5==3 end
function i.wheel.nut(...)return(c.F[6077]or c.cold(6077,function()return i,e,b,bi,T end))(...)end
function i.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for Q=1,5 do a.n[Q]=1 end end
local function fJ(g,A,C,eX)if eX then r.ball(g,A,5,1);r.ball(g,A,C*0.5,2);r.ball(g,A+3,C+5,1,C-5);return end
r.ball(g,A,5,1);for d=0,4 do local s=d*2*aO/5;r.ball(g+aG(s)*C*0.36,A+aJ(s)*C*0.36,2.5,1)end
r.ball(g,A,C*0.58,2);r.ball(g,A,C,1)end
local function fv(...)return(c.F[6078]or c.cold(6078,function()return r,b,aG,aO,aJ,fJ end))(...)end
local as,es,ef=240,280,140
local function eD(...)return(c.F[7001]or c.cold(7001,function()return i,r,ef,b,as,es,ab,aG,aO,E,aJ end))(...)end
function i.wheel.draw(...)return(c.F[7002]or c.cold(7002,function()return i,e,cY,r,bu,w,b,ab,eD,fv end))(...)end
i.motor={name={'ĞœXièYM'},at={438,64}}aa.add('motor',i.motor.name,{'øFw^JÓFjUÖAsÃ.'},{'÷ñ*ÔIU=F&*ÔIpåGøMCÆÅé BNJöfMFEAEÑÚEÃGĞ“Jí=M@FÃRNG÷^ÆBNJFEXe@FBKCÁŞCNGøMCÆNJIAjUMCÁ.'},
{'ÀHñíAoÔFjUBÓtGø=CWL+ofÍDó'})local ec={{{'Ğ‘'},{'ş'},{'ø'},{'Ğ¤'},{'şö'}},{{'Ğ‘'},{'À'},{'ş'},{'Ğ¢Á'},{'÷'}}}
function i.motor.new(a,U)local f=U==1 and 1 or U==2 and k(2)or 2
a.f,a.s={},{};while#a.f<f do local s,y=k(2),k(5);if not a.f[1]or a.f[1][1]~=s or a.f[1][2]~=y then a.f[#a.f+1]={s,y}end end
a.all,a.t,a.wrong,a.looks=f,14+f*21,0,0
end
local function db(a,C,d)for K,G in ipairs(a.f)do if G[1]==C and G[2]==d then return K end end end
function i.motor.flows(a,C,d)for Q=1,d do if db(a,C,Q)then return false end end;return true end
local function av(C,d)return C*10+d end
local function aW(a,f)a.t=a.t-f;if a.t<=0 and not a.stars then T(0,e('Ğ§d*HÁFXiRNGşK såAÙEAKòDL.'));return true end end
function i.motor.look(a,C,d)if a.s[av(C,d)]then return end;a.looks=a.looks+1;a.s[av(C,d)]=i.motor.flows(a,C,d)and 1 or 2;a.msg=a.s[av(C,d)]==1 and e('ıGĞ—=MFEÑÚEÃBÁ ùS.')or e('÷EAt]GÀY^í-wOó');aW(a,3)end
function i.motor.swap(a)local C,d=a.pr,a.pk;if not C then return end
local K=db(a,C,d);a.pr,a.pk=nil,nil
if K then
table.remove(a.f,K);for Q=1,5 do if a.s[av(C,Q)]==2 then a.s[av(C,Q)]=nil end end
a.msg=e('÷O@NJIOJdI ÅTGúÆABoVQ.')
else a.wrong=a.wrong+1;a.msg=e('÷ÙFKXSAÆNfùSGÀáZAVöFJ.')end
aW(a,8)end
function i.motor.start(a)if#a.f==0 then T(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,e('Ğ§ïFKJqsViZ H]GÀùPNSFÄÒæCK.'));return end
a.msg=i.motor.sign(a);aW(a,2)end
function i.motor.sign(a)local s,y=not i.motor.flows(a,1,5),not i.motor.flows(a,2,5)return s and y and e('øCQÊNFACAÁÎ:RNRAU=FApå.')or s and e('Ğ˜BÃFBAfUoRC~M.')or e('Ğ‘Uo^*NFBpåRN.')
end
local function fl(...)return(c.F[7003]or c.cold(7003,function()return r,af end))(...)end
function i.motor.draw(...)return(c.F[7004]or c.cold(7004,function()return i,e,ec,r,w,b,ab,aG,av,fl,aO,aJ end))(...)end
local ap={}b.Fix=ap
local be={wheel={{'Ğ¥KFAoBsHJGşYÌEDZ.'},{'şYÌEEÄE åGøBÁRp×Eû]ü.'}},motor={{'ĞœXi TïqjYJFwKZ y.'},{'À~ TK^PïFADJEßËV.'}}}
function ap.breakdown(a,ax)a.broken=ax or(k(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..w(be[a.broken][k(2)])end
local function aQ()local h=b.person;local f=B(W.craftLevel(h,6),W.craftLevel(h,19));return f>=35 and 1 or f>=12 and 2 or 3 end
ap.level=aQ
function ap.begin(ax,H,ad,fe)if j.cur and not j.cur.stars then j.kept=j.cur end
j.cur=nil
local l={id=H,lv=aQ(),back=ad,hard=1};for d,n in pairs(fe or{})do l[d]=n end
return j.gig(ax,l)end
function ap.price(a,ad)local V=b.Jobs.current;local n=ad=='way'and aq.getVehicle(a.v);return n and aq.fixCost(n)or B(2,E((V and V.weeklyPay or 30)*0.12))end
local function dp(a,ad,v)if ad=='run'then b.Runs.lose(a,v)else b.Way.apply(a,{t=v})end end
function ap.self(a,ad)if a.tried then return false end;return c.tx(function()a.msg=nil;return ap.begin(a.broken,'fix_'..ad,ad)end)end
function ap.hire(a,ad)
local f=ap.price(a,ad)if b.person.cash<f then b.err=e('ĞœDL*HM ')..b.dollars(f)..e('G÷çEPdRN.');return false end
return c.tx(function()b.person.cash=b.person.cash-f;dp(a,ad,50);a.broken,a.tried=nil,nil;a.msg=e('ĞœDL*zJFïFDï ~o OGıUA BFwJ Ëê.');return true end)
end
function ap.wait(a,ad)return c.tx(function()if ad=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else dp(a,ad,150)end
a.broken,a.tried=nil,nil;a.msg=e('Ğ§LÕ@B Ù&ôdBEJôSVWİöjGıUÏRCFWVFwKæNC+öÿt.');return true
end)end
function ap.panel(a,A,ad)if a.tried then A=b.wrap(e('÷jAÉOZpGúDÁ[èDL.'),A,444,22,2)+4 end
local cB=560
if not a.tried then b.btn(8,cB,464,56,a.broken=='wheel'and e('÷UÖYÌEj^')or e('Ğ˜ÈK^ËWj^'),function()ap.self(a,ad)end)end
b.btn(8,cB+62,464,56,e('ÛÈDLBÂ· 50èoF')..b.dollars(ap.price(a,ad)),function()ap.hire(a,ad)end)b.btn(8,cB+124,464,56,e('Ğ–ÈKÔ]hKÿAÂ· 2,5ô'),function()ap.wait(a,ad)end)
end
function ap.service(n)local h,f=b.person,aq.fixCost(n)if n.cond>=9 then b.err=e('Ğ§oÖÏ.');return false end
if h.cash<f then b.err=e('ø ')..b.dollars(f)..'.';return false end
return c.tx(function()h.cash=h.cash-f;n.cond=P(10,n.cond+4);aq.syncHere();b.err=e('ÀoZG÷Á@oCpíK^é.');return true end)
end
function ap.garage(n)local h=b.person
if n.cond>=9 then b.err=e('Ğ§oÖÏ.');return false end
if ap.day==F()then b.err=e('÷Ï~PŞCòKè].');return false end
if h.energy<22 then b.err=e('øß22Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()ap.day=F();h.energy=h.energy-12;return ap.begin(n.kind=='car'and k(3)>1 and'motor'or'wheel','fix_home','transit',{v=n.id})end)end
al.NAMES.fix_run,al.NAMES.fix_way,al.NAMES.fix_home={'ø '},{'ø '},{'÷ØAÅT'}
local function bE(_)if _>0 then W.gainCraft(b.person,6,_);return W.craftName(6)..' +'.._..'. 'end;return''end
local bR={40,35,25,15}function al.ENDS.fix_run(a,_)local C=b.Runs.cur;if not C then return''end
b.Runs.lose(C,bR[_+1]);C.msg=nil
if _>0 then C.broken,C.tried=nil,nil;return bE(_)..e('Ğ£EoÔf')..bR[_+1]..'.'end
C.tried=1;return e('øUèDLFBuÍLÁ@Uj.')end
function al.ENDS.fix_way(a,_)
local C=b.Way.cur;if not C then return''end
b.Way.apply(C,{t=bR[_+1],e=-5});C.msg=nil
if _>0 then C.broken,C.tried=nil,nil;return bE(_)..e('Ğ£EoÔf')..bR[_+1]..'.'end
C.tried=1;return e('øUèDLFBuÍLÁ@Uj.')
end
function al.ENDS.fix_home(a,_,l)local n=aq.getVehicle(l.v);if not n then return''end
local f=({-1,2,4,6})[_+1];n.cond=R(n.cond+f,1,10);aq.syncHere()return _==0 and e('÷JEGĞ¢LIçEÓLp.')or bE(_)..e('÷á&f')..n.cond..'/10.'
end
j.ROLE[34],j.ROLE[31],j.ROLE[110],j.ROLE[32],j.ROLE[33],j.ROLE[85]='motor','load','load','wheel','wheel','wheel'j.BY[17]='wire'j.CALL.wire={'õRV^@^Ct]FBZùŞCÑŠòALQ jKA ÅT.'}
j.CALL.wheel={'şYÌEÆy~FôLÕôdFAKÇ*HP.'}j.CALL.motor={'ĞœoBiBYMGıiríN.'}
j.THANKS.wire={'õ@^FCÄÒïAä~FErRAORCLÏiSG÷Ó+A~ÇWXN.'}j.THANKS.wheel={'Ğ¨Ñ„ÁFXeP DZAYÌFzJWîQFwuEÿÁİÅó'}
j.THANKS.motor={'ĞœXiFXiPrÙFLIs~M[ XPêGõj*L+òzNq×Ëèdà.'}al.GAME.wire,al.GAME.wheel,al.GAME.motor={'Ñ ù'},{''},{''}
al.JOB[#al.JOB+1]={'shed',{'ÀHÃANPWO'},{'Ğ¥oÍM[ÒtXFeBÑzÃÊ.'},'wire',150,12,1.1,17,nil,nil,nil,1895}al.JOB[#al.JOB+1]={'flat',{'şYÌE yo'},{'÷Ê=èoBDMFÃBLM Ñ„=.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
al.JOB[#al.JOB+1]={'tractor',{'úÖOi'},{'÷MWPÌÎGõ ToCCZAÕFäZAÉN.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
c.reg('repair',{reset=function()ap.day=nil end})
end
do
local b=c.V
local D,P,B,E,R=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local e,j,r,aa,Z=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local i,T,ab,k=j.G,j.finish,j.act,b.Scene.dice
local al,aD=b.Gigs,b.EduLaw
local function w(n)return e(n[1],n[2])end
local aj={{{'Ğ¤Á ş'},false,52,1,{'Ğ£ÁW*ÿAHVÚEÓàGúÁPÌM TRDÿ.'},{{{'Ğ¢ ş'},{'şYÌEòLFÆy~CHV*.'}},{{'Ğ›ÎhJUê'},{'õÒRIVY&:RAAÉ].'}},
{{'Ğ¨'},{'Ğ¢ğCAäêöëåCX.'}},{{'ş'},{'õ+Á X*ÿA CAyåÊN[.'}}},{{'ı'},{{'Ğ¯rNJ*ÿIéYEK].'},{'úÁŞJëFuBzS.'},{'ÀAK]hÉ ßS ÙùEş.'},{'Ğ£H ÓBCÉ.'}},3,2,{'Ğ›ùBRCSFçEËFTŞ ş.'}},
{{'Ğ– ş'},{{'ĞœPÌILôoZİå.'},{'Ğ¢Ë uRCHJfuB^ÆPÌÎ.'},{'õ@[I*ZAWWÓ+.'},{'øö u OSFTPÏê.'}},2,1,{'Ğ¢ËÍJWÓ+Fñï ÔH.'}}},
{{'ş Ğœö'},true,44,2,{'ÀHêJBZNëuùWNGşuùRC=DZFUAÉñïà.'},{{{'şM×ùÒKOÑ„'},{'ĞÑ„AsTsÎ 3èFKpIşàåFÜeó'}},{{'Ğ¢ÙíğÓT'},{'ûÀE+j såü.'}},
{{'Ğ‘'},{'øByeCÈûúÿÃEDH^Vü.'}},{{'ĞÑ„'},{'ûşuùWNB12èGõ~ $1ü.'}}},{{'À'},{{'ĞÑ„ ŞSŞPéJ.'},{'şZÍZNŞRÁ Ù]FW+FİÓó'},{'ıUùQÚEJ@E]GøÏ.'},{'ıUAÉÉñïÙ.'}},2,2,{'şZÍZNPİÓFäêùBÉOS.'}},
{{'÷ÃBşàå'},{{'şàByOFiMÜY.'},{'õöPÌï uBZBèUŞèiqÉÕJ.'},{'ú DH^ uBÉ=NRÏ.'},{'ıUÏŞRÁqdRN.'}},2,1,{'õÜe uBÕZB~o OF ^PO.'}}},
{{'Ğ  ÷'},false,33,4,{'úOZÍ×qsDSZ DeGõ HßÆVö .'},{{{'Ğ çñ Ğ ^='},{'Ğ ÄRdØFÉDS N@ÊùQ.'}},{{'Ğ§dÍ×T'},{'úD×VU*P 22:40.'}},
{{'Ğ '},{'ÀÓ+&hKÕ  ì*z~MP 23:30.'}},{{'Ğ¨'},{'Ğ L 62F=UBÍ×T.'}}},{{'ş'},{{'Ğ“OMSIØÁ*L+ såt.'},{'ú sDSZ DeBX  ÑÚEØEçñ.'},{'Ğ£ÏFurL .'},{'Ğ“YÓŞRÏERğ.'}},2,1,{'ú DS ôÏ-wVUÚFÃÿÏ.'}},
{{'÷ÃBĞ ^='},{{'Ğ ^× ÕZP ìCÒÁó'},{'õLï[r+&rÕ^P@ÇIL.'},{'÷O ÁqÉÄ~Z.'},{'Ğ¨ uRC]MFtRCÁ.'}},2,3,{'õLï[r+&rÕ^FéYEK]FÌIWó'}}},
{{'ĞQBõLÌ'},true,61,2,{'À~JBYIPUCL&ùëGĞ¢HCPÍç&ùó'},{{{'À'},{'Ğ‘×AQò 11GõCQAùS.'}},{{'÷&éW ğ'},{'ĞQB*QC DYVG÷&éRCùN].'}},
{{'Ğ›'},{'õ*Ç&ùWYIËZBUÿoBWot*Qó'}},{{'Ğ ùr+MS&ù'},{'ĞœJ=FqÿKíY.'}}},
{{'÷ '},{{'Ğœ*HVòEæC Th×ğ.'},{'õÒAdB= DJE.'},{'õôd@ PSFT ĞQBåBöÍ×Ë.'},{'Ğ•ÁÍ×íB+oDU]Wà.'}},3,1,{'Ğ£H ĞQBÅZdIôÍ]FEQ.'}},
{{'À~ÅBĞQ'},{{'ĞQBÊMPUCe N.'},{'ÀQV uBÉ]MFRÁ X LDA.'},{'÷L&ù uBJN.'},{'Àz RCïUFïÆàÊ.'}},2,2,{'ÀQVŞRÁ*ÇFC&FTŞP.'}}},
{{'Ğ¢ Ğ“'},false,27,1,{'Ğ£J öÚE[èÑOGĞ“IäJPEi&.'},{{{'À'},{'÷HF]F TÆĞ“O.'}},{{'õ'},{'Ğ“IÑBSFÕ +]EÇ=.'}},
{{'Ğœ'},{'ìåëtuWr+S&T.'}},{{'Ğ§  '},{'Ğ“OFi&fÿAAHF14:10.'}}},{{'÷eèÑO'},{{'Ğ“IŞ*ÅBEy+.'},{'õEi& Ğ“ORÁÍSÚE[ôLÕèá.'},{'Ğ“IzJ ûüFŞJÜYÓ.'},{'ÀX^ rÁİèÑÅ.'}},2,3,{'õEi& Ğ“OİÅZ[Ş*ÅBè^.'}},
{{'Ğ¢ÿ'},{{'Ğ“OŞèUrDÎ.'},{'õEi&WSW ÔBE]AA&ÏEÉsîJ.'},{'Ğ“[ *AÁRCS.'},{'Ğœé? úPÏBè^.'}},2,4,{'õEi&*zÁİ y+FÑŠS ÿAAÁPÒz.'}}},
{{'øoBĞ›Dğ='},true,38,3,{'À~æBïö àËWL&TG÷iSAe .'},{{{'À'},{'úuI=J[PrJGúuPrJCN.'}},{{'şö XrJ'},{'úoFpMŞ oBÆó'}},
{{'÷~íK~'},{'õöRIZ@æ.'}},{{'Ğ‘ZNPWotQÚOÑ„'},{'øB21:00FÆ øoF=iÊ.'}}},{{'Ğ¥ '},{{'ĞœW ø]@ßWió'},{'úÆHZBÑ„SP éßKJFPS.'},{'Ğ¨ÍACÜeó'},{'şöPÏBAó'}},2,1,{'õH PS ÁŞ àğFuBJd.'}},
{{'Ğ‘ ø'},{{'øoBAÉyM.'},{'õÌILèÜAK Áj.'},{'Ğ¨  Á  .'},{'Ğ¥oBuBêßäDZ.'}},2,3,{'õÌIL uBBWotQÚOÑ„FñïdIéO.'}}},
}for X,Q in ipairs(aj)do Q[8]=table.remove(Q,6)end
j.CASES=aj
local cM={{'úDÖ*+Ut'},{'Ğ¨Ñ„'},{'Ğ˜OMSÎCOX'},{'Ğ¢ö'},{'õ '}}
local ek={{'ı^BHCNhAí OHGĞ ×C&w HRCZ[.'},{'Ğ£ÿLŞCØÃZFêC*H^.'},{'õÌIe*HM E&æUGúÆKpIàK.'}}
local d2={{'Ğ­wCNhOGÀHCBSB*CKYÿó'},{'ÀáOê áJdIÕ@HqÕPLP ö.'},{'øBäCpGĞ“HFEäéY.'}}
local dV={{'úNWKßAXM*.'},{'ÀViNWVEWV.'},{'ÀæN*jfq.'}}local el={{'ÛON yqäMP~.'},{'ø=N OîÈEK~.'},{'÷XMëyotÚFK^Pr.'}}
local cW={{'ÀHÃ*oÇfÑw@SRCX]M[G÷ M[.'},{'÷NSIçEKJ*jGÀz[ÎCÊö.'},{'Ğ£ÙíeFßÉEÑGĞ—J TN.'}}
local function et(Q,A,cs)b.box(8,A,104,118);b.Face.who(10,A+2,1,{name=w(Q[1]),fem=Q[2],age=Q[3]},cs)b.bold(122,A+2,w(Q[1]),300,21)end
local function bV(a,U)a.ev={{a.n,1},{a.n,2},{a.n,3},{a.n,4}}if U>=2 then local ar=a.n%#aj+1;a.ev[5],a.ev[6]={ar,k(4)},{ar%#aj+1,k(4)}end
for K=#a.ev,2,-1 do local V=k(K);a.ev[K],a.ev[V]=a.ev[V],a.ev[K]end
end
local function dw(a)a.n=k(#aj);if j.lastCase==a.n then a.n=a.n%#aj+1 end;j.lastCase=a.n end
local function dD(a,aI,d)local J=aj[a.n][aI];if d==J[3]and a.lies==aI then return J[2][d]end;return d==J[3]and J[5]or J[2][d]end
local function eA(a,aI,d,z)local J,Q=aj[a.n][aI],a.ev[z];return a.lies==aI and d==J[3]and Q and Q[1]==a.n and Q[2]==J[4]end
local as={};j.X=as
function as.pick(a,d)a.at=a.at~=d and d or nil end
function as.ev(a,z)a.e=a.e~=z and z or nil end
function as.press(a)local aI,d=a.side,a.at;if not d then return end
a.pr=a.pr or{};local H=aI*10+d
if a.pr[H]then return end
if(a.left or 0)<=0 then b.err=e('Ğ‘çCêÖS:WŞCÓM[.');return end
a.left=a.left-1
local e8=a.lies==aI and d==aj[a.n][aI][3]
a.pr[H]=k(100)<=(e8 and 75 or 25)and 2 or 1
end
local function fq(a,aI,d)local n=a.pr and a.pr[aI*10+d];return n and w((n==2 and el or dV)[(d+a.n)%3+1])end
function as.show(a)if not a.at or not a.e then b.err=e('ÛLMCVBNSqÙË.');return end
if eA(a,a.side,a.at,a.e)then a.won=a.side;a.msg=e('À! ')..w(aj[a.n][a.side][1])..e('İONF+Nq=Á[.');return true end
a.miss=(a.miss or 0)+1;a.msg=w(cW[k(#cW)]);a.at,a.e=nil,nil
end
local function da(...)return(c.F[7005]or c.cold(7005,function()return aj,e,w,b,as,ab,D,fq,dD end))(...)end
i.plead={name={'Ğ  ÿ'},at={438,64}}aa.add('plead',i.plead.name,{'õrsÿMÎRoVUFBNSIyoUÜ-wÁGÀCÏ.'},
{'ÛLMCÑ„OWNSFQtŞÙËFXO *HiMFA=MCûÀ+ÑŠMüGÀzL:WNSIS ÙùEAFBÙíViMFwÎRC.'},
{'úíDM@VLWêfKCÁ (ÆÅ^@SC)P*HJGûıMürîÊNfÿhÿCL&NFßAÃÎh]BæGĞ§tèUCéFtÍçCÁ.'})
function i.plead.new(a,U)dw(a);a.lies,a.side,a.lv,a.left,a.max=6,6,U,2,U==3 and 2 or 3;bV(a,U)end
local function fp(a)local x=a.miss or 0
if a.won then T(x==0 and 3 or x==1 and 2 or 1,a.msg..' '..e('øCoVU! Ğ—J ~ÅNFKsÿMÎhÿN Ë.'))
else T(0,e('÷ÍçCjRCñMGõoVUGÀOBBÌf')..'Â«'..w(dD(a,6,aj[a.n][6][3]))..'Â» '..e('äŞÙA')..'Â«'..w(aj[a.n][8][aj[a.n][6][4]][1])..'Â».')end
end
function i.plead.show(a)as.show(a);if a.won or(a.miss or 0)>=a.max then fp(a)end end
function i.plead.draw(a)if not a.ev then i.plead.new(a,a.lv or 1)end
local Q,J=aj[a.n],aj[a.n][6]b.bold(16,72,w(Q[1])..': '..w(J[1]),330,19);b.text(340,74,e(' ')..(a.miss or 0)..'/'..a.max,126,16,true)
b.wrapAt(a.msg or w(Q[5]),16,98,448,19,2)da(a,6,142,630,i.plead.show)end
i.judge={name={'÷]Cd+&'},at={438,64}}aa.add('judge',i.judge.name,{'úo @WNShÁGøMCæFAD×N ]FoVU ASVGÀX^PLMC=Ts&ó'},
{'õñ*LöQS:WNSIyoUqNSIsÿMGÛLMCÑ„OFK^ŞÙËFXO *HiMFA=MCûÀ+ÑŠMüG÷YJ yoMSfSVRoVUG÷YJBsÿM:PoVUGĞ¢AğFAÈzÁ[Pö.'},
{'ìuWVNN y]C=Ts&G÷öÿCyDÇSDBSö ÏEÆDUIÏFXöÿCÆDUIDHGĞ¢AÕÒçEBïöèL.'})
function i.judge.new(a,U)dw(a);a.g=k(100)<=55 and 1 or 0;a.lies=a.g==1 and 7 or 6;a.side,a.lv,a.left,a.max=6,U,2,3;bV(a,U)a.cir=k(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=k(3)end
function i.judge.right(a)return R(1+aj[a.n][4]+a.cir,1,aj[a.n][4]==4 and 5 or 4)end
function i.judge.top()local Y=b.Code.law(b.World.C(b.hero));return Y.death and e('÷L= î')or Y.life and e('ÀæU]CsöU')or e('÷j@YWHf')..b.Code.span(Y.top*365)end
function i.judge.show(a)if as.show(a)or(a.miss or 0)>=a.max then a.vote=1 end end
function i.judge.rule(...)return(c.F[7006]or c.cold(7006,function()return aj,cM,i,e,w,b,T end))(...)end
function i.judge.draw(...)return(c.F[7007]or c.cold(7007,function()return aj,cM,i,d2,e,ek,w,b,et,ab,da end))(...)end
j.ROLE[18],j.ROLE[114],j.ROLE[115],j.ROLE[19]='plead','plead','judge','judge'j.CALL.judge={'ıSEÆÏ~:@BNSFA~o R*zÁGĞ—JŞCKuFÑ„NÒæó'}
j.CALL.plead={'À~sÿMÎRoVUFßNSIyoUİÁ[P yO^GĞ“-wuPÁ.'}j.THANKS.judge={'øBÙùCjruZpIyfAXFÚEÄ ÓZFAXFÚENGĞ“ViÇFÄEO+ÙØ.'}
j.THANKS.plead={'õÍhKsÿMÎhXå àËq=J*HP UtGÀHW TD.'}al.GAME.judge,al.GAME.plead={''},{'ÿ'}
al.JOB[#al.JOB+1]={'jury',{'Àz[Îë~o@U'},{'úo=ùÈSVŞCÚdÎGÛ@UùQFAd Ôİ y+.'},'judge',180,8,0.7,14}
al.NAMES.own_case={'õCyDU]CS'}function al.ENDS.own_case(a,_)local a9=aD.legalCase;if not a9 then return''end
a9.speech=({-6,6,16,26})[_+1]return _==0 and e('÷ spJ û=DÊNëØÁüqKLï.')or e('Ğ IzyÿZA@SGúÆKæNP@UIê.')
end
function aD.defend()local a9=aD.legalCase
if not a9 or a9.speech then return false end
if b.person.energy<20 then b.err=e('øß20Í~HD.');return false end
if not b.Week.spend(120)then return false end
return c.tx(function()b.person.energy=b.person.energy-10;return j.gig('plead',{id='own_case',lv=a9.prisonDays>1500 and 3 or a9.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
c.reg('court',{reset=function()j.lastCase=nil end})
end

end