return{function()
do
local a=Sim
local d,s,E,dl,_=a.L,a.U,a.Hero,a.Face,a.People
local as=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local t
local function es(n)s.bold(16,12,n,24);t:line(0,50,480,50);t:line(0,51,480,51)end
local function b8(h,m,r,c,aS,a6,gX)s.btn(h,m,r-2,c-3,aS,a6,gX)end
local function hI(h,m,r,c,a6)s.round(h,m,r,c);if a6 then s.hit(h,m,r,c,a6)end end
local function bb(a6)return{{'img',10,function(r9)t=r9;a6()end}}end
local function ic(h,m,r,c,bh,a6)s.round(h,m,r-2,c-3);s.foot(h,m,r-2,c-3);s.chevron(h+r//2,m+c//2-1,bh);s.hit(h,m,r,c,a6)end
local function iC(...)s.scale(...)end
local function yU(g)g.n,g.s,g.name=dl.dice(12),dl.dice(16),nil end
function U.reroll()
local g={sex=dl.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dl.dice(40),dl.dice(40))yU(g)for C=1,E.POINTS-12 do
local f=dl.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dl.random(g.sex)U.p=g
return g
end
local function c3(g)local n=g.stats;return E.POINTS-(n[1]+n[2]+n[3]+n[4]+n[5]+n[6])end
local function dk(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,sm=k%10,k%100
return k..((v==1 and sm~=11)and' год'or(v>=2 and v<=4 and(sm<12 or sm>14))and' года'or' лет')
end
a.years=dk
as.creator=function()local g=U.p or U.reroll()return bb(function()local bh=c3(g)es(d(-769))hI(8,66,464,114)dl.draw(t,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1003)or d(-1004))..' · '..dk(g.age),18)
b8(130,132,165,44,d(-1005),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)b8(300,132,164,44,d(-977),s.link('face'))s.hit(12,68,112,108,s.link('face'))b8(8,186,148,48,d(-1006),U.reroll)
b8(160,186,148,48,d(-1007),function()g.sex=3-g.sex;g.look=dl.random(g.sex);if not g.name then yU(g)end end)b8(312,186,78,48,d(-1008),function()g.age=V(g.age-1,17,65)end)b8(394,186,78,48,d(-1009),function()g.age=V(g.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(g.stats[j]),22)s.text(14,m+32,a.T(E.STATS[j][2]),16)b8(224,m,60,56,'-',function()g.stats[j]=math.max(1,g.stats[j]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[j]then s.fill(h,m+18,9,20)else t:rect(h,m+18,9,20)end end
b8(410,m,60,56,'+',function()if bh<=0 then a.note(d(-1010))elseif g.stats[j]<E.TOP then g.stats[j]=g.stats[j]+1
else a.note(d(-1011))end
end)end
if a.said then
s.paper(8,644,464,64);t:rect(8,644,464,64);s.fill(8,644,5,64)for f,aD in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,aD,18)end end
else
s.mid(0,480,650,d(-1012)..bh,21,true)
s.mid(0,480,680,d(-1013),16)end
b8(8,722,148,66,d(-772),function()s.back()end)b8(164,722,308,66,d(-1014),function()if bh>0 and not g.warned then g.warned=true;a.note(d(-1015));return end
s.go('world')end,true)end)end
as.letter=function()return bb(function()es(d(-1016))hI(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local d6=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cB=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local vK=U.cap and cB or d6
local b5=U.lat and 1 or 2
local function aa(fz)local C,dT=U.edit:gsub('[^\128-\191]','')if dT<24 then U.edit=U.edit..fz;U.cap=(fz==' 'or fz=='-')end
end
for B=1,#vK//b5 do
local fz=vK:sub(1+(B-1)*b5,B*b5)b8(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,fz,function()aa(fz)end)end
b8(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)b8(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
b8(214,510,168,60,d(-1017),function()aa(' ')end)b8(386,510,86,60,'-',function()aa('-')end)b8(8,576,224,60,d(-1018),function()U.edit='';U.cap=true end)b8(238,576,234,60,d(-1019),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
b8(8,646,168,68,d(-1020),function()s.back()end)b8(182,646,290,68,d(-1021),function()local n=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if n~=''and g then g.name=n end
U.who=nil
s.back()end,true)end)end
as.face=function()local cx=a.st and a.st.hero and not U.p
local g=cx and a.st.hero or U.p
if not g then return{{'t',''}}end
return bb(function()local x=dl.parse(g.look)local be=U.old and 70 or g.age or E.age()es(d(-1022))t:rect(144,62,192,206);dl.draw(t,160,84,1.6,g.look,be)b8(8,84,128,60,d(-1006),function()g.look=dl.random(g.sex or 1)end)
b8(344,84,128,60,U.old and d(-970)or d(-1023),function()U.old=not U.old end)for f,v in ipairs(dl.PARTS)do
local h,m=8+(f-1)%2*236,278+(f-1)//2*72
local function a5(k)x[f]=(x[f]-1+k)%v[2]+1;g.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
ic(h,m+20,72,46,true,function()a5(-1)end)s.mid(h+72,84,m+33,x[f]..' / '..v[2],18,true)ic(h+156,m+20,72,46,false,function()a5(1)end)end
b8(8,724,464,64,d(-1021),function()U.old=nil;if cx then a.save()end;s.back()end,true)end)end
local Aw={
{1925,{'0G0','0G0'}},{1945,{'0G1','0G1'}},{1970,{'0G2','0G2'}},
{9999,{'0G3','0G3'}},}local kf,l3=1900,1960
local rk={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function FB(h,m,r,c)t:rect(h,m,r,c);t:rect(h+3,m+3,r-6,c-6)
local H,fU=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local a9,bo=h+r//2,m+c//2-6
local gD,m0=(r//2-14)*f,(c//2-18)*f
local function fE(i,ES)local k=math.floor(i)%20
local l=(rk[k+1]+(rk[(k+1)%20+1]-rk[k+1])*(i-math.floor(i)))/100*ES
local b=i*math.pi/10
return math.floor(a9+gD*l*math.cos(b)+0.5),math.floor(bo+m0*l*math.sin(b)+0.5)end
for u=1,3 do
local ao={}for i=0,20 do local aB,y=fE(i,1+(u-1)*4/gD);ao[#ao+1],ao[#ao+2]=aB,y end
if u==1 then t:polyline(ao)else for i=u,19,2 do t:line(ao[i*2-1],ao[i*2],ao[i*2+1],ao[i*2+2])end end
end
if fU>1 then
for B=1,fU do
local i=(B-0.5)*20/fU
for p=1,9,2 do
local aI,aY=fE(i,0.1+p*0.09);local Ge,Gk=fE(i,0.1+(p+1)*0.09)t:line(aI,aY,Ge,Gk)end
end
end
for b=1,H[3]do
local o=(b-1)%fU
local x=((b-1)//fU*0.618+0.21)%1
local aB,y=fE((o-0.5+0.15+x*0.7)*20/fU,0.3+0.55*((b*0.414+0.1)%1))
if b<=fU then s.fill(aB-3,y-3,7,7);s.paper(aB-1,y-1,3,3)else s.fill(aB-1,y-1,3,3)end
end
local bP=H[1]*a.W.KM
local mg=math.floor(50*gD*2/bP+0.5)s.fill(h+10,m+c-14,mg,3);t:line(h+10,m+c-18,h+10,m+c-11);t:line(h+10+mg,m+c-18,h+10+mg,m+c-11)s.text(h+16+mg,m+c-24,d(-1028),14)
end
as.world=function()return bb(function()U.year=V(U.year,kf,l3)es(d(-1029))FB(8,68,184,124)local gT;for C,u in ipairs(Aw)do if U.year<u[1]then gT=a.T(u[2]);break end end
for f,aD in ipairs(s.wrap(gT,18,264))do if f<=3 then s.text(204,74+(f-1)*24,aD,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1030),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1031),d(-1032),d(-1033)})[U.size],16)
s.text(14,206,d(-1034),19);s.bold(168,205,tostring(U.year),20)iC(92,236,296,U.year-kf+1,l3-kf+1,tostring(kf),tostring(l3),function(f)U.year=kf+f-1 end)b8(8,226,60,50,'-1',function()U.year=math.max(kf,U.year-1)end)b8(412,226,60,50,'+1',function()U.year=math.min(l3,U.year+1)end)
s.text(14,300,d(-1035),19);s.bold(168,299,tostring(U.nations),20)iC(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1036),16)
hI(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1037),19);s.bold(168,428,U.code==''and d(-1038)or U.code,20)s.text(22,454,d(-1039),16)
s.chevron(452,451)local rJ={d(-1040),d(-1041),d(-1042)}s.text(14,500,d(-1043),19);s.bold(168,499,rJ[U.size],20)iC(26,530,428,U.size,3,rJ[1],rJ[3],function(f)U.size=f end)b8(8,722,148,66,d(-772),function()s.back()end)
local tj={d(-1044),d(-1045),d(-1046)}local lu=U.level or 2
s.bold(14,590,d(-1047),19)for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,tj[j],function()U.level=j end,false,lu==j)end
s.text(14,679,lu==1 and d(-1048)or lu==3 and d(-1049)or d(-1050),16)
b8(164,722,308,66,d(-1051),s.link('origin'),true)end)end
as.code=function()return bb(function()es(d(-1037))for f,aD in ipairs(s.wrap(d(-1052),20,444))do s.text(17,68+(f-1)*26,aD,20)end
hI(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1038)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,m=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then ic(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local n=f==10 and d(-1053)or f==11 and'0'or tostring(f)
b8(h,m,150,80,n,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..n end end)end
end
b8(8,722,464,66,d(-1021),function()s.back()end,true)end)end
end
do
local a=Sim
local d,s=a.L,a.U
local as=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local function lS(y,i)if type(y)=='function'then return y(i)end return a.T(y)end
function am.push(z,i)local q=a.st
if not am.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local l=a.Plan.running
l.minor=(l.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}return true
end
function am.waiting()local p=a.st and a.st.scenes;return p and#p or 0 end
function am.tick()local q=a.st
local p=q and q.scenes
if not p or not p[1]or not q.hero or q.hero.dead then return end
while p[1]and not am.defs[p[1].id]do table.remove(p,1)end
local av=s.stack[#s.stack]if p[1]and av and not s.bare[av[1]]and av[1]~='scene'and av[1]~='story'then s.go('scene')end
end
local function bJ()table.remove(a.st.scenes,1)a.save()s.back()end
as.scene=function()local p=a.st.scenes
local u=p and p[1]local v=u and am.defs[u.id]if not v then return{{'h',d(-1054)},{'b',d(-1055),function()s.back()end}}end
local i=u.a
local e={{'h',lS(v.t,i)}}local aw=v.who and v.who(i)if aw and a.Face then e[#e+1]={'img',96,function(t,h,m)a.Face.who(t,h,m,0.8,aw);s.bold(h+96,m+30,a.People.name(aw),20)end}end
if u.out then
if u.ol==(a.ru and 1 or 0)then e[#e+1]={'t',u.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1055),bJ}return e
end
e[#e+1]={'t',lS(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GV','0GV'}}})do
local aj=D.can and D.can(i)local aS=lS(D[1],i)e[#e+1]={'b',aS,function()if u.out or p[1]~=u or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then u.out,u.ol=F,a.ru and 1 or 0 else bJ()end
end,nil,aj}end
return e
end
end
do
local a=Sim
local d,s,E,w,J,af=a.L,a.U,a.Hero,a.Town,a.W,a.K
local as=s.screens
local N,L,V=math.max,math.min,a.clamp
local cr={}a.Story=cr
local P=40
cr.RATE=P
local function G(y)return y and d(y[1],y[2])or''end
local function W()return a.st.hero end
local function d0(an,a3)local a2,aN=a.Self.apply(an,{town=a.st.towns[a3 or W().town],unit=P,from='world',to='world',pay='story'})if not a2 then a.note(aN);return false end
return true
end
local function mD(a3,z,al,bv)return d0({civicWork=z,price=al and al*P,fame=bv,mark='generous'},a3)
end
local vd={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=function(C,f)local c=W()if f=='cash'then return c.cash//P
elseif f=='debt'then return(c.debt or 0)//P
elseif f=='stress'then return 100-c.mood
elseif f=='weeksExp'then return c.shifts//6
elseif f=='home'or f=='startCid'then return c.born or c.town
elseif f=='edu'then return c.edu+1
elseif f=='rations'then return c.stock//2
elseif vd[f]then return c[f]end
end,__newindex=function(C,f,y)local c=W()if f=='cash'then
d0({cash=y-c.cash//P})elseif f=='debt'then c.debt=y>0 and y*P or nil
elseif f=='stress'then d0({mood=100-y-c.mood})elseif f=='energy'or f=='mood'then d0({[f]=y-c[f]})elseif f=='health'then d0({health=y-c.health})elseif f=='home'then c.born=y
elseif f=='edu'then c.edu=V(N(c.edu,y-1),0,3)elseif f=='rations'then d0({stock=y*2-c.stock})elseif f=='hasRec'then d0({rec=y})elseif f=='tent'and y then d0({itemId=7})elseif f=='bagType'and y>0 then a.Things.pack(y)elseif f=='meds'then for C=1,y do d0({itemId=2})end
elseif f=='housing'then if y=='none'then cr.homeless(c)end
elseif f=='noKin'then c.noKin=y;if y then cr.alone(c)end
elseif vd[f]then c[f]=y
else error('unknown story effect: '..f)end
end})function cr.alone(c)for j=#c.pp,1,-1 do if c.pp[j].kin then table.remove(c.pp,j)end end
if c.home and c.home.kin then c.home=nil end
end
function cr.homeless(c)if c.home and not c.home.own then c.home=nil end end
local function ad(a3)return W().town==a3 end
local function az(C,k)local c=W()if c.cash<k*P then a.note(a.F(d(-256),a.money(k*P)));return false end
d0({cash=-k})return true
end
local function sV(a3,a1)local c,b=W(),a.st.towns[a3]local ar
for j=1,#b.plots do
local f,p=w.at(b,j)if f and f.cap>0 and f.cap<=8 and w.isOpen(b,j)and w.ownerOf(p)==0 then ar=j;break end
end
if not ar then ar=w.build(b,af.by.house,true,2)end
if not ar then return end
local p=b.plots[ar]a.st.outside=a.st.outside+w.numOf(p)b.plots[ar]=w.setCond((p&~(255<<8))|2<<16,a1)w.touch(b)c.home={town=a3,plot=ar,own=true}end
local function lA(a3)local c=W()local ab=c.home
if ab and ab.own and ab.town==a3 then return{cond=w.condOf(a.st.towns[a3].plots[ab.plot])}end
end
local function m3(n)if n.id=='rebuild'then return n.localSh or 0 end
return math.max(0,W().shifts-(n.wk or 0))end
local function ft(C,n,dJ)return m3(n)>=dJ*6 end
function cr.shift(aL)local n=a.st.story
if n and n.id=='rebuild'and n.ch==1 and not n.pend and n.home==aL then n.localSh=(n.localSh or 0)+1 end
end
function cr.court()local n=a.st.story
if n and n.id=='exile'and n.ch==1 and not n.pend then
n.wk=W().shifts
a.news({'0GW','0GW'},0)end
end
a.on('night',function()
local n=a.st.story
if n and n.ch==2 and not n.pend and(n.id=='rebuild'or n.id=='exile')and ad(n.home or n.cid)and not a.st.way then
n.localDays=(n.localDays or 0)+1
end
end)local function cC(C,k)d0({mood=k})end
local function bv(a3,k)d0({fame=k},a3)end
local function pG()return((W().debt or 0)+P-1)//P end
local function Cn(a3)local b,ab=a.st.towns[a3],W().home
local s2=0
for j,g in ipairs(b.plots)do
if w.isOpen(b,j)and w.ownerOf(g)~=2 and not(ab and ab.plot==j)then
local f=w.at(b,j)if f.cap>0 then s2=s2+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and s2%2==0 then
w.close(b,j,'disaster')b.plots[j]=w.setCond(b.plots[j],0)end
end
end
b.projects={untilDay=a.st.day+5*336}w.touch(b)end
local function jg(a3,ly,yv)local bE,aK,f,pM={[a3]=true},{a3},1,{}while aK[f]do
local i=aK[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bE[e]then
bE[e]=true;aK[#aK+1]=e
local b=a.st.towns[e]if not yv or yv(b)then pM[#pM+1]=e end
end
end
end
return pM[L(ly,#pM)]or aK[L(ly+1,#aK)]or a3
end
local function eo(dp,du,kT,a3,Gd)
local c=W()local d1=dp:find('Анна')or dp:find('Вера')or dp:find('сестра')or dp:find('Марта')or dp:find('тётя')or false
local p={name={dp,du},role=kT,f=d1 and true or false,n=1,s=1,age=30+a.hash(#dp,a3)%30,town=a3,rel=Gd,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
local function Ds(a3,p)local c,b=W(),a.st.towns[a3]c.noKin=nil;c.born=a3
p.f,p.kin=true,3
for j=1,#b.plots do
local f=w.at(b,j)if f and f.cap>0 and w.isOpen(b,j)then p.home=j;c.home={town=a3,plot=j,kin=true};break end
end
end
local function aM(cH,dp,du)a.news({dp,du},0)end
local function tZ()local c=W()return c.home and c.home.rent and c.home.town==c.town
end
local function fW(k)d0({skill=(k+1)//2})end
local function yH()local D={};for z,b in ipairs(a.st.towns)do D[#D+1]={z,w.pop(b)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
local function z1()local D=yH()for C,i in ipairs(D)do
local b=a.st.towns[i[1]]if i[2]>0 and not w.has(b,'heal1')and#E.vacancies(b)==0 then return b.id end
end
return D[1][1]end
local function t0()return 1 end
local function EL()local D=yH();return D[#D//3+a.rnd(N(1,#D//5))][1]end
local function D0()local ar=1
for C,b in ipairs(a.st.towns)do if w.scan(b).prod>w.scan(a.st.towns[ar]).prod then ar=b.id end end
return ar
end
local jB={{id='plain',story='letter',t={'0GX','0GX'},d={'0GY','0GY'}},
{id='village',story='road',native=true,pick=z1,t={'0GZ','0GZ'},d={'0Ga','0Ga'},go=function(g)g.cash,g.rations,g.edu=6,4,1
fW(14)end},{id='ruins',story='rebuild',native=true,pick=EL,t={'0Gb','0Gb'},
d={'0Gc','0Gc'},go=function(g,a3)g.cash,g.rations,g.noKin=16,3,true
sV(a3,2)Cn(a3)fW(8)end},{id='lame',story='own_way',pick=t0,t={'0Gd','0Gd'},
d={'0Ge','0Ge'},go=function(g)g.cash=110;d0({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end},{id='face',story='own_way',pick=t0,t={'0Gf','0Gf'},
d={'0Gg','0Gg'},go=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end},{id='lungs',story='own_way',pick=D0,t={'0Gh','0Gh'},
d={'0Gi','0Gi'},go=function(g)g.cash=58;d0({body={'lungs',1}});g.meds=2;g.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gj','0Gj'},d={'0Gk','0Gk'},
go=function(g,a3)g.cash=40;d0({body={'ears',2}});fW(26)eo('Мастер Аким','Master Akim',d(-1071),a3,48)end},{id='debt',story='debt',native=true,t={'0Gm','0Gm'},d={'0Gn','0Gn'},
go=function(g,a3)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Go','0Go'},d={'0Gp','0Gp'},go=function(g,a3)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
eo('Гриша Сиплый','Hoarse Gregory',d(-1076),a3,40)end},{id='heir',story='house',t={'0Gr','0Gr'},d={'0Gs','0Gs'},
go=function(g,a3)g.cash,g.noKin=20,true
sV(a3,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gt','0Gt'},d={'0Gu','0Gu'},go=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gv','0Gv'},d={'0Gw','0Gw'},go=function(g)g.cash,g.noKin,g.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0Gx','0Gx'},d={'0Gy','0Gy'},go=function(g,a3)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end},{id='sailor',story='shore',t={'0Gz','0Gz'},d={'0G+','0G+'},
go=function(g,a3)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
fW(16);fW(8)eo('Боцман Рябой','Pockmarked Boatswain',d(-1087),a3,42)end},{id='outcast',story='will',native=true,pick=t0,t={'0H0','0H0'},
d={'0H1','0H1'},go=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);d0({itemId=4})end},{id='artist',story='canvas',t={'0H2','0H2'},
d={'0H3','0H3'},go=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;fW(18)end},{id='exile',story='exile',foreign=true,t={'0H4','0H4'},
d={'0H5','0H5'},go=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);fW(20);g.rations=3
end},
{id='farmer',story='land',native=true,pick=z1,t={'0H6','0H6'},d={'0H7','0H7'},go=function(g,a3)g.cash,g.rations,g.noKin=18,6,true
fW(24)sV(a3,5)
g.debt=140
end},}cr.ORIGINS=jB
local jE={lame={{'0H8','0H8'},{'0H9','0H9'}},
scar={{'0HA','0HA'},{'0HB','0HB'}},lungs={{'0Gh','0Gh'},{'0HC','0HC'}},
deaf={{'0Gj','0Gj'},{'0HD','0HD'}},shell={{'0HE','0HE'},{'0HF','0HF'}},
record={{'0HG','0HG'},{'0HH','0HH'}},foreign={{'0HI','0HI'},{'0HJ','0HJ'}},
}cr.TRAITS=jE
local jA={{{'0GV','0GV'}}}local vk={letter=function()return{t={'0HK','0HK'},{x={'0HL',
'0HL'},o={{{'0HM','0HM'}}},aim={'0HN','0HN'},
start=function(n,a3)n.cid=jg(a3,2)end,done=function(g,n)return ad(n.cid)end},{x={'0HO','0HO'},
o={{mark='greedy',{'0HP','0HP'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HQ','0HQ'},function(g,n)eo('Савва','Savva',d(-1115),n.cid,62);g.hasRec=true;cC(g,10);n.n=1 end},
{{'0HS','0HS'},function(g,n)eo('Савва','Savva',d(-1115),n.cid,45);fW(10);fW(6);n.n=2 end}},aim={'0HT','0HT'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0HU','0HU'},
o={{{'0HV','0HV'},function(g,n)g.cash=g.cash+(n.n==1 and 70 or n.n==2 and 45 or 12);cC(g,15)end}}}}end,road=function()return{t={'0HW','0HW'},{x={'0HX',
'0HX'},o=jA,aim={'0HY','0HY'},
start=function(n,a3)n.home=a3;n.cid=jg(a3,1,function(b)return w.pop(b)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0HZ',
'0HZ'},o={{{'0Ha','0Ha'},function(g,n)if not mD(n.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);n.n=1;cC(g,10)aM(d(-1125),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hc','0Hc'}}},aim={'0Hd','0Hd'},done=function(g,n)return ad(n.cid)end},
{x={'0He','0He'},
o=jA,aim={'0Hf','0Hf'},weeks=4,done=function(g,n)return tZ()and ft(g,n,4)end},{x={'0Hg',
'0Hg'},o={{{'0Hh','0Hh'},function(g,n)eo('Земляк Тихон','Tikhon from home',d(-1132),n.cid,58);cC(g,12)end},
{{'0Hj','0Hj'},function(g,n)if not az(g,15)then return false end;bv(n.home,15);cC(g,18)end}}}}end,rebuild=function()return{t={'0Hk','0Hk'},{x={'0Hl',
'0Hl'},o={{mark='kind',{'0Hm','0Hm'},function(g,n)g.energy=N(5,g.energy-25);bv(n.home,8)end}},
start=function(n,a3)n.home=a3;n.cid=a3 end,aim={'0Hn','0Hn'},weeks=3,done=function(g,n)local c=lA(n.home);return ad(n.home)and ft(g,n,3)or(c and c.cond>=4)end},
{x={'0Ho','0Ho'},
o={{{'0Hp','0Hp'},function(g,n)if not mD(n.home,'water',15,15)then return false end end},{{'0Hq','0Hq'},function(g,n)if not mD(n.home,'clinic',15,15)then return false end end},
{{'0Hr','0Hr'},function(g,n)if not mD(n.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Hs','0Hs'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.home)end},
{x={'0Ht','0Ht'},
o={{{'0Hu','0Hu'},function(g,n)bv(n.home,35);g.hasRec=true end},{{'0Hv','0Hv'},function(g)cC(g,20)end}}}}end,own_way=function()return{t={'0Hw','0Hw'},
{x={'0Hx','0Hx'},
o={{{'0Hy','0Hy'}}},aim={'0HN','0HN'},start=function(n,a3)n.cid=jg(a3,1,function(b)return w.count(b,'workshop')>0 end)end,done=function(g,n)return ad(n.cid)end},{x={'0Hz',
'0Hz'},o={{{'0H+','0H+'},function(g)fW(14);fW(10)end},
{{'0H-','0H-'},function(g)if not az(g,10)then return false end
local c0,c=a.BodyParts,W()local z=c0.get(c,'legs')>=1 and 15 or c0.get(c,'ears')>=1 and 16 or c0.get(c,'lungs')>=1 and 17 or 4
d0({itemId=z})a.news({'0I0','0I0'},0,a.Things.name(z))
end},{{'0I1','0I1'},function(g,n)eo('Вера из артели','Vera of the workshop',d(-1154),n.cid,64);g.hasRec=true;cC(g,10)end}},aim={'0I3','0I3'},weeks=12,done=function(g,n)return ft(g,n,12)end},
{x={'0I4','0I4'},
o={{{'0I5','0I5'},function(g)local o=W().town;eo('Ученик Мишка','Misha the pupil',d(-1158),o,60);bv(o,12);cC(g,20)end},{{'0I7','0I7'},function(g)cC(g,10)end}}}}end,
debt=function()return{t={'0I8','0I8'},{x={'0I9','0I9'},
o=jA,aim={'0IA','0IA'},start=function(n,a3)n.cid=a3 end,done=function()return pG()<=90 end},{x={'0IB',
'0IB'},o={{mark='crook',{'0IC','0IC'},function(g,n)
g.debt=0
if a.rnd(100)<=40 then d0({case={'carry',70,14,3}},n.cid);a.note(d(-1165))else a.note(d(-1166))end
end},{{'0IF','0IF'},function(g)cC(g,5);g.hasRec=true end}},aim={'0IG','0IG'},done=function()return pG()<=0 end},{x={'0IH',
'0IH'},o={{{'0II','0II'},function(g,n)cC(g,30);eo('Лазарь','Lazar',d(-1171),n.cid,60)end}}}}end,
comrade=function()return{t={'0IK','0IK'},{x={'0IL','0IL'},
o={{{'0IM','0IM'}},{{'0IN','0IN'},function(g,n)n.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(n,a3)n.cid=jg(a3,2)end,aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},
{x={'0IO','0IO'},
o={{mark='honest',{'0IP','0IP'},function(g,n)eo('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,58);cC(g,12);n.n=2 end},{{'0IR','0IR'},function(g,n)eo('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IS','0IS'},function(g,n)if not az(g,15)then return false end;eo('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,52);cC(g,6)end}},aim={'0IT','0IT'},weeks=8,done=function(g,n)return ft(g,n,8)end},
{x={'0IU','0IU'},
o={{{'0IV','0IV'},function(g)g.traits.shell=nil;cC(g,25)end},{{'0IW','0IW'},function(g)if not az(g,8)then return false end;g.traits.shell=nil;cC(g,22);g.hasRec=true end}}}}end,
shore=function()return{t={'0IX','0IX'},{x={'0IY','0IY'},
o=jA,start=function(n,a3)n.cid=jg(a3,2)end,aim={'0IZ','0IZ'},weeks=4,done=function(g,n)return tZ()and ft(g,n,4)end},{x={'0Ia',
'0Ia'},o={{{'0Ib','0Ib'}},{{'0Ic','0Ic'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},
{x={'0Id','0Id'},
o={{{'0Ie','0Ie'},function(g)g.cash=g.cash+65;cC(g,10)end},{{'0If','0If'},function(g,n)eo('Боцман Рябой','Pockmarked Boatswain',d(-1194),n.cid,72);bv(n.cid,25);g.cash=g.cash+20;cC(g,20)end}}}}end,
will=function()return{t={'0Ih','0Ih'},{x={'0Ii',
'0Ii'},o=jA,start=function(n,a3)n.cid=a3 end,aim={'0Ij','0Ij'},weeks=10,done=function(g,n)return ft(g,n,10)end},
{x={'0Ik','0Ik'},
o={{{'0Il','0Il'},function(g,n)n.n=1;cC(g,6)end},{{'08J','08J'},function(g,n)n.n=2 end},{{'0Im','0Im'},function(g,n)n.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0In','0In'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0Io','0Io'},
o={{{'0Ip','0Ip'},function(g)g.cash=g.cash+150;cC(g,10)end},{{'0Iq','0Iq'},function(g,n)if not mD(n.cid,'gift',nil,35)then return false end;g.hasRec=true;cC(g,22)end}}}}end,
canvas=function()return{t={'0Ir','0Ir'},{x={'0Is','0Is'},
o={{{'0It','0It'}}},start=function(n,a3)n.cid=jg(a3,2,function(b)return w.pop(b)>=400 end)end,aim={'0HN','0HN'},done=function(g,n)return ad(n.cid)end},{x={'0Iu',
'0Iu'},o={{{'0Iv','0Iv'},function(g,n)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bv(n.cid,8);n.n=1 end},
{{'0Iw','0Iw'},function(g,n)fW(15);g.hasRec=true;n.n=2;cC(g,8)end},{{'0Ix','0Ix'},function(g,n)if not az(g,30)then return false end;n.n=3;cC(g,18)end}},aim={'0Iy','0Iy'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},
{x={'0Iz','0Iz'},
o={{{'0I+','0I+'},function(g)g.cash=g.cash+120;bv(W().town,20);cC(g,10)end},{{'0I-','0I-'},function(g)bv(W().town,35);cC(g,28)end}}}}end,exile=function()return{t={'0J0','0J0'},
{x={'0J1','0J1'},
o={{{'0J2','0J2'}},{{'0J3','0J3'},function(g)cC(g,6)end}},start=function(n,a3)n.cid=a3 end,aim={'0J4','0J4'},weeks=12,done=function(g,n)return ft(g,n,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J5','0J5'},
o={{mark='honest',{'0J6','0J6'},function(g,n)n.n=1;bv(n.cid,25);g.traits.record=nil;fW(8)end},{{'0J7','0J7'},function(g,n)n.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J8','0J8'},function(g,n)n.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0J9','0J9'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ad(n.cid)end},{x={'0JA',
'0JA'},o={{{'0JB','0JB'},function(g,n)g.traits.foreign,g.traits.record=nil,nil;g.home=n.cid;eo('Пристав Ганс','Officer Hans',d(-1228),n.cid,60);cC(g,22)end},
{{'0JD','0JD'},function(g)g.traits.record=nil;g.cash=g.cash+40;cC(g,10)end}}}}end,land=function()return{t={'0JE','0JE'},{x={'0JF',
'0JF'},o=jA,start=function(n,a3)n.home=a3;n.cid=jg(a3,1,function(b)return w.pop(b)>=400 end)end,
aim={'0JG','0JG'},done=function()return pG()<=70 end},{x={'0JH',
'0JH'},o={{{'0JI','0JI'},function(g,n)g.cash=g.cash+60;n.n=1;bv(n.home,-8)end},
{{'0JJ','0JJ'},function(g,n)n.n=2;g.energy=N(5,g.energy-15);bv(n.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JK','0JK'},function(g,n)n.n=3;cC(g,6)end}},aim={'0IG','0IG'},done=function()return pG()<=0 end},
{x={'0JL','0JL'},
o={{{'0JM','0JM'},function(g,n)eo('Сашка с межи','Sasha from next door',d(-1158),n.home,60);fW(10);cC(g,22)end},{{'0JN','0JN'},function(g,n)if not mD(n.home,'coop',nil,30)then return false end;g.hasRec=true end}}}}end,
legacy=function()return{t={'0JO','0JO'},{x={'0JP',
'0JP'},o={{{'0JQ','0JQ'},function(g)cC(g,8)end},{{'0JR','0JR'},function(g,n)n.n=1 end}},
start=function(n,a3)n.cid=a3 end,aim={'0JS','0JS'},weeks=10,done=function(g,n)return ft(g,n,10)end},{x={'0JT',
'0JT'},o={{{'0JU','0JU'},function(g)g.cash=g.cash+22 end},{{'0JV','0JV'},function(g)cC(g,16);g.hasRec=true end}},
aim={'0JW','0JW'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},{x={'0JX',
'0JX'},o={{{'0JY','0JY'},function(g,n)bv(n.cid,12);cC(g,25)end},{{'0JZ','0JZ'},function(g)cC(g,14);fW(6)end},{{'0Ja','0Ja'},function(g)cC(g,18)end}}}}end,
second=function()return{t={'0Jb','0Jb'},{x={'0Jc','0Jc'},
o={{{'0Jd','0Jd'}}},start=function(n,a3)n.cid=a3 end,aim={'0Je','0Je'},weeks=4,done=function(g,n)return ft(g,n,4)end},{x={'0Jf',
'0Jf'},o={{mark='crook',{'0Jg','0Jg'},function(g,n)g.cash=g.cash+30;n.n=1
if a.rnd(100)<=40 then d0({case={'keep',60,21,3}},n.cid);a.note(d(-1259))end
end},{mark='greedy',{'0JK','0JK'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Ji','0Ji'},function(g,n)local o=eo('Гриша Сиплый','Hoarse Gregory',d(-1261),n.cid,70);o.role=d(-1261);g.energy=N(5,g.energy-15);n.n=2 end}},
aim={'0Jk','0Jk'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jl',
'0Jl'},o={{{'0Jm','0Jm'},function(g,n)g.traits.record=nil;cC(g,n.n==2 and 30 or 20);g.hasRec=true end}}}}end,
house=function()return{t={'0Jn','0Jn'},{x={'0Jo','0Jo'},
o=jA,start=function(n,a3)n.home=a3;n.cid=a3 end,aim={'0Jp','0Jp'},done=function(g,n)local c=lA(n.home);return not c or c.cond>=4 end},{x={'0Jq',
'0Jq'},o={{{'0Jr','0Jr'},function(g)g.cash=g.cash+35 end},
{{'0Js','0Js'},function(g,n)n.n=1;cC(g,8)end}},aim={'0Jt','0Jt'},done=function(g,n)local c=lA(n.home);return not c or c.cond>=8 end},{x={'0Ju',
'0Ju'},o={{{'0Jv','0Jv'},function(g,n)cC(g,25);if n.n==1 then eo('Господин Н.','Mr N.',d(-1274),n.home,75);g.cash=g.cash+60 else eo('Господин Н.','Mr N.',d(-1274),n.home,45)end end}}}}end,
stranger=function()return{t={'0Jx','0Jx'},{x={'0Jy','0Jy'},
o=jA,start=function(n,a3)n.cid=a3 end,aim={'0Jz','0Jz'},done=function(g)return tZ()and W().job~=nil end},{x={'0J+',
'0J+'},o={{{'0J-','0J-'},function(g,n)if not az(g,10)then return false end;eo('Мария с рынка','Maria from the market',d(-1280),n.cid,66);cC(g,12)end},
{{'0K1','0K1'},function(g,n)eo('Мария с рынка','Maria from the market',d(-1280),n.cid,35)end},{{'0K2','0K2'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K3','0K3'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K4','0K4'},
o={{{'0K5','0K5'},function(g)g.traits.foreign=nil;cC(g,25)end}}}}end,sibling=function()return{t={'0K6','0K6'},{x={'0K7',
'0K7'},o=jA,start=function(n,a3)n.cid=jg(a3,2);n.cid2=jg(n.cid,3)end,aim={'0K8','0K8'},done=function(g,n)return ad(n.cid)end},
{x={'0K9','0K9'},o={{{'0KA','0KA'},function(g,n)if not az(g,10)then return false end;n.cid=n.cid2 end},
{{'0KB','0KB'},function(g,n)g.energy=N(5,g.energy-35);fW(4);n.cid=n.cid2 end},{{'0KC','0KC'},function(g,n)n.cid=n.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1293))end
end}},aim={'0KE','0KE'},done=function(g,n)return ad(n.cid)end},{x={'0KF',
'0KF'},o={{{'0KG','0KG'},function(g,n)local FA=eo('Сестра Нина','Sister Nina',d(-1297),n.cid,90);cC(g,35)
Ds(n.cid,FA)a.note(d(-1298))end},{{'0KJ','0KJ'},function(g,n)eo('Сестра Нина','Sister Nina',d(-1297),n.cid,85);cC(g,25);g.cash=g.cash+25 end}}}}end,
}local vC,vD
local function zo(z)if z~=vC then
vC,vD=z,vk[z]and vk[z]()end
return vD
end
local function cj(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
cr.sums=cj
local function cV(y)local n=a.st.story or{}local b=a.st.towns[n.cid or 0]local F=G(y):gsub('{c}',b and w.name(b)or'?'):gsub('{n}',tostring(n.n or''))F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return cj(F)end
function cr.def()local n=a.st.story;return n and zo(n.id)end
function cr.chapter()local v=cr.def();return v and v[a.st.story.ch]end
function cr.originTitle()local D=jB[a.st.hero.origin or 0];return D and G(D.t)end
function cr.start(z,a3)local ef=zo(z)if not ef then a.st.story=nil;return end
local n={id=z,ch=1,day=a.st.day,wk=0,pend=true}
a.st.story=n
if ef[1].start then ef[1].start(n,a3)end
end
function cr.check()local n,c=a.st and a.st.story,a.st and a.st.hero
if not n or not c or c.dead or n.ended or n.off or n.pend then return false end
local o=cr.chapter()if not o or not o.done or not o.done(g,n)then return false end
n.ch=n.ch+1;n.pend=true
return true
end
function cr.tick()local n=a.st and a.st.story
if not n or not a.st.hero or a.st.hero.dead then return end
cr.check()local av=s.stack[#s.stack]if n.pend and not n.off and av and not s.bare[av[1]]and av[1]~='story'then s.go('story')end
end
function cr.choose(f)local n,o=a.st.story,cr.chapter()if not n or not n.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,n)==false then return false end
a.Self.touch()n.pend=false
n.day,n.wk,n.localSh,n.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,cr.def().t,D[1])if not o.done then
n.ended=true
a.news({'0KK','0KK'},0,cr.def().t)end
return true
end
function cr.aimText()local n,o=a.st.story,cr.chapter()
if not n or not o then return nil end
if n.ended then return d(-1301)end
if n.pend then return d(-1302)end
local i=o.aim and cV(o.aim)or''if o.weeks then i=i..' · '..m3(n)..'/'..o.weeks*6 ..d(-1303)end
if o.days then i=i..' · '..(o.here and(n.localDays or 0)or a.st.day-n.day)..'/'..o.days..d(-1304)end
return i
end
function cr.traitLines(c)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if c.traits and c.traits[f]and jE[f]then F[#F+1]={G(jE[f][1]),G(jE[f][2])}end
end
local c0=a.BodyParts
if c0 and c.body then
for C,O in ipairs(c0.lines(c))do if O[3]then F[#F+1]={O[1],O[2]}end end
local cn=c0.closed(c)if cn~=''then F[#F+1]={d(-1305),cn}end
end
local aQ=a.Self
if aQ and a.st.hero==c then
local b=a.Hero.town()local a2={}for C,g in ipairs(aQ.regardParts(b))do a2[#a2+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1306),aQ.meetWord(aQ.regard(b))),#a2>0 and d(-1307)..table.concat(a2,', ')..'.'or d(-1308)}
local K,k=0,{}for C,i in ipairs(aQ.assets(c))do K=K+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bG,j={},0
for fZ in d(-1309):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]
if o then bG[#bG+1]=o>1 and fZ..' '..o or fZ end
end
F[#F+1]={a.F(d(-1310),a.money(K)),(#bG>0 and a.cap(table.concat(bG,', '))..'. 'or'')..d(-1311)}
local aM={}local FZ=aQ.tags(c)local r,j=d(-1312),0
for fZ in r:gmatch('[^|]+')do
j=j+1
if FZ[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aM[#aM+1]=fZ end
end
if#aM>0 then F[#F+1]={d(-1313),a.cap(table.concat(aM,', '))..'.'}end
end
return F
end
function cr.pickTown(j)local D=jB[j]or jB[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
function cr.begin(j,aw)local D=jB[j]or jB[1]local a3=cr.pickTown(j)local c=E.new(a3,aw)c.origin,c.born=j,a3
if D.foreign then
c.born=jg(a3,99)local bn=J.natOf(a.st.towns[a3])for z,b in ipairs(a.st.towns)do if J.natOf(b)~=bn then c.born=z;break end end
end
if D.go then
if c.cash%P>0 then a.pay('hero','world',c.cash%P,'story')end
D.go(g,a3)end
a.Self.touch()cr.start(D.story,a3)a.news({'0KY','0KY'},0,D.t,w.pair(a.st.towns[a3]))return c
end
function cr.repay()
local c=W()local K=L(c.debt or 0,c.cash,10*P)if K<=0 then return a.note(d(-1315))end
a.pay('hero','world',K,'debt')c.debt=c.debt-K
if c.debt<=0 then c.debt=nil;a.news({'0Ka','0Ka'},0)end
end
local U=a.Create
s.bare.origin,s.plain.origin=true,true
as.origin=function()return{{'img',10,function(t)s.bold(16,12,d(-973),24);t:line(0,50,480,50);t:line(0,51,480,51)s.text(16,62,d(-1317),18)
local mQ=7
local g2=(#jB+mQ-1)//mQ
U.opage=V(U.opage or 1,1,g2)local i=(U.opage-1)*mQ+1
for f=i,L(#jB,i+mQ-1)do
local D=jB[f]local m=92+(f-i)*80
local bu=U.origin==f
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=f end)
if bu then t:rect(11,m+3,458,68);t:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bu and 36 or 20,m+8,G(D.t),21)s.text(20,m+42,cj(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%g2+1 end)
s.mid(0,480,674,U.opage..' / '..g2,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%g2+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1318),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
as.story=function()local n,o=a.st.story,cr.chapter()if not n or not n.pend or not o then return{{'h',d(-1319)},{'t',cr.aimText()or''}}end
local v=cr.def()local e={{'h',G(v.t)},{'s',d(-1320)..n.ch..d(-1321)..#v},{'gap',6},{'t',cV(o.x)},{'gap',10}}if n.id=='rebuild'and n.ch==2 then
local v=a.Civic.scales(a.st.towns[n.home])e[#e+1]={'s',a.F(d(-1322),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local lp
if n.id=='rebuild'and n.ch==2 then
local bh=W().cash-(f==3 and 5 or 15)*P
lp=bh>=0 and d(-1323)..' '..a.money(bh)or d(-1324)..' '..a.money(-bh)local b=a.st.towns[n.home]local I=({'clean','care','safe'})[f]
local bx,qg=a.Civic.scales(b)[I],a.Civic.scales(b,({'water','clinic','patrol'})[f])[I]lp=bx..' → '..qg..' · '..lp
end
e[#e+1]={'b',cj(G(D[1])),function()if cr.choose(f)then
a.save();s.back()if n.id=='rebuild'and n.ch==2 then s.go('local_history',n.home)end
end
end,lp}end
e[#e+1]={'gap',10}if n.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1325),function()n.off=true;n.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1326),function()n.off=true;s.back()end}
end
return e
end
as.fate=function()local c=W()local n,o=a.st.story,cr.chapter()local e={{'h',d(-1327)},{'s',cr.originTitle()or''}}if n and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(cr.def().t)}e[#e+1]={'s',cV(o.x)}
if not n.pend then e[#e+1]={'note',d(-1328)..cr.aimText()}end
if n.off then
e[#e+1]={'b',d(-1329),function()n.off=false;if n.ch==1 and not n.pend and not n.wk then n.pend=true end;cr.tick()end}elseif not n.ended then
if n.pend then e[#e+1]={'b',d(-1330),s.link('story')}end
if n.cid and n.cid~=c.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1331),function()s.mapAt(a.st.towns[n.cid])end}
end
e[#e+1]={'b',d(-1332),function()n.off=true end}end
end
if c.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1333),a.money(c.debt)}e[#e+1]={'b',a.F(d(-1334),a.money(L(c.debt,10*P))),cr.repay,nil,c.cash<=0 and d(-1335)or nil}
end
for C,cR in ipairs(cr.traitLines(c))do
e[#e+1]={'gap',6};e[#e+1]={'t',cR[1]};e[#e+1]={'s',cj(cR[2])}end
if c.things then
for z,k in pairs(c.things)do if k and z<=17 then e[#e+1]={'r',d(-1336),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local a=Sim
local d,af,w,E,T,s,aq,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local as=s.screens
local ba,L,N,V=math.floor,math.min,math.max,a.clamp
local P=40
local aO={}a.House=aO
local function cj(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local vf={{'b',{'0Kv','0Kv'},14,{'0Kw','0Kw'}},{'k',{'0Kx','0Kx'},20,{'0Ky','0Ky'}},
{'l',{'0Kz','0Kz'},18,{'0K+','0K+'}},{'o',{'00j','00j'},28,{'0K-','0K-'}},{'w',{'00T','00T'},48,{'0L0','0L0'}},
{'n',{'0L1','0L1'},30,{'0L2','0L2'}},{'g',{'0L3','0L3'},30,{'0L4','0L4'}},{'f',{'0L5','0L5'},36,{'0L6','0L6'}},
{'r',{'0L7','0L7'},26,{'0L8','0L8'}},{'d',{'0L9','0L9'},34,{'0LA','0LA'}},
{'s',{'0LB','0LB'},70,{'0LC','0LC'},true},{'p',{'0LD','0LD'},95,{'0LE','0LE'},true},
{'a',{'00e','00e'},36,{'0LF','0LF'},true,nil,true},{'c',{'0LG','0LG'},55,{'0LH','0LH'},true,1905,true},
}local ih={}for C,v in ipairs(vf)do ih[v[1]]=v end
local vs={{'s',{'0LI','0LI'},24,{'0LJ','0LJ'},nil,{'0LK','0LK'}},{'o',{'0LL','0LL'},30,{'0LM','0LM'},nil,{'0LN','0LN'}},
{'f',{'0LO','0LO'},22,{'0LP','0LP'},nil,{'0LQ','0LQ'}},{'y',{'0LR','0LR'},18,{'0LS','0LS'},1925,{'0LT','0LT'}},
}local ve={{'0LU','0LU'},{'0LV','0LV'},{'0LW','0LW'}}local o0={0,60,210}local ki={}for C,aB in ipairs(vs)do ki[aB[1]]=aB end
local AQ,rA,rz=12,5,5
local ig=a.data(204,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local vy=a.data(248,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local o3=a.data(274,4,4,nil)local function ja(b,j)return b.id*1000+j end
local function e9(l)local k=0;for x=1,#l do k=k+#l[x]end;return k end
local function b3(l,cv)local k=0
for x=1,#l do local C,o=l[x]:gsub(cv,'');k=k+o end
return k
end
local function xE(l)return b3(l,'[rdsp]')end
local function cf(Z,cv)if cv=='p'then return a.year()>=1912 end
if cv=='w'then return a.year()>=1925 end
if cv=='g'then local f=af.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cv,1,true)~=nil
end
local function tS(Z,x,o)return tonumber((Z.ql and Z.ql[x]or''):sub(o,o))or 1 end
local function CQ(Z)local k=0;for x=1,#Z.r do for o=1,#Z.r[x]do k=k+tS(Z,x,o)-1 end end;return k end
local function yy(cv)local v=ih[cv];return v and v[3]*P or 0 end
local kd,u1=14000,140
local uS={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function CS(cv,f)if ih[cv]then return yy(cv)end
local h=cv:find('%u')and vy:get(cv)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cv,f)or 0
end
local function ep(cp,f,eL)
local y=0
eL=eL or f.open and 35 or uS[f.id]or 100
for x=1,#cp do
for o in cp[x]:gmatch('.')do y=y+kd*(x==1 and u1 or 100)//100*eL//100+CS(o,f)end
end
return y
end
local function sg(cB)local y=0;for o in(cB or''):gmatch('.')do y=y+(ki[o]and ki[o][3]or 0)*P end;return y end
local vw={}function af.worth(f)local y=vw[f.id]if not y then local R=ig:get(f.id);y=R and ep(R[1],f)+sg(R[1].up)or false;vw[f.id]=y end
return y or nil
end
local u7=setmetatable({},{__mode="k"})function w.loc(b)local Y=a.st and a.st.day or 0
local o=u7[b]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(b)//60,70,170)*100)//100};u7[b]=o end
return o[2]end
local function pi(y,b)local O=w.loc(b);return y//100*O+y%100*O//100 end
aO.byLoc=pi
function w.cost(b,f)return pi(af.cost(f),b)end
local function CJ(b,j,bK)return L(bK,2+a.hash(a.st.seed,ja(b,j),77)%4)end
function aO.drawn(f)return ig:index(f.id)~=nil end
local function jl(b,j)local f,g=w.at(b,j)local R=ig:get(f.id)or ig:get('hut')local eP=R[((f.v or 1)-1)%#R+1]or R[1]
local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=CJ(b,j,f.cap)}for x=1,#eP do Z.r[x]=eP[x]end
local aP=a.st.plans and a.st.plans[ja(b,j)]if aP and aP.k==Z.k then Z.r={};for x=1,#aP.r do Z.r[x]=aP.r[x]end end
local cU=a.year()for o in(eP.up or''):gmatch('.')do if ki[o]and(not ki[o][5]or cU>=ki[o][5])then Z.up=Z.up..o end end
return Z
end
local function dv(b,j)local hp=a.st.houses
local Z=hp and hp[ja(b,j)]if Z and Z.k==b.plots[j]&63 then return Z end
end
local function js(b,j)return dv(b,j)or jl(b,j)end
local function hU(b,j)local ab=a.st.hero.home;return ab~=nil and ab.own==true and ab.town==b.id and ab.plot==j end
local function hN(b,j)local Z=dv(b,j)if not Z then
local f,g=w.at(b,j)Z=jl(b,j)if a.st.plans then a.st.plans[ja(b,j)]=nil end
local fR=f.cap==0 and a.Biz and a.Biz.cells(b,j)or''for o in fR:gmatch('.')do
local av=Z.r[#Z.r]if#av<rA and(#Z.r==1 or#av<#Z.r[#Z.r-1])then Z.r[#Z.r]=av..o
elseif#Z.r<rz then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not hU(b,j)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[ja(b,j)]=Z
end
Z.own=w.ownerOf(b.plots[j])==2 or nil
return Z
end
aO.ensure=hN
local function qL(b,j,k)local g=b.plots[j]local ay=w.numOf(g)if k==ay then return end
a.st.outside=a.st.outside+ay-k
b.plots[j]=g&~(255<<8)|k<<8
w.touch(b)end
local function dA(b,j,Z,cx,f)if f.cap>8 then return nil end
if w.condOf(b.plots[j])<3 then return 0 end
if Z.m==1 and not cx then return L(f.cap,Z.q or 3)end
return L(f.cap-(cx and 1 or 0),b3(Z.r,'r')+4*b3(Z.r,'d'))end
local function kV(b,j,Z,gV)if not w.isOpen(b,j)then return end
local f,g=w.at(b,j)local r=dA(b,j,Z,hU(b,j),f)if not r then return end
local k=w.numOf(g)if k>r or gV and k<r then qL(b,j,r)end
end
local function xF(b,Z,fB,i0)local m
if i0 then
m=fB*(cf(Z,'f')and 102 or 85)//100
else
local C_=cf(Z,'f')and 120 or 100
local bD=w.pop(b)local K=(b3(Z.r,'r')*100+b3(Z.r,'d')*150)*C_//100
+b3(Z.r,'s')*(bD<150 and 70 or bD<1500 and 110 or 140)+b3(Z.r,'p')*(cf(Z,'p')and 150 or 110)if K==0 then return 0 end
m=fB*K//(e9(Z.r)*100)if m>fB*5//4 then m=fB*5//4 end
end
return m
end
local function hQ(b,j,cx)local f,g=w.at(b,j)
if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a1=w.condOf(g)if a1<3 then return 0 end
local Z=dv(b,j)local fB=(af.cost(f)+(Z and Z.inv or 0))//500
local zg=70+a1*3
local g1=w.numOf(g)if f.cap>8 then
local m=fB*g1//f.cap*zg//100
if cx then local k=e9((Z or jl(b,j)).r);m=m*(k-1)//k end
return m
end
Z=Z or jl(b,j)local r=dA(b,j,Z,cx,f)local m=xF(b,Z,fB,Z.m==1 and not cx)if r>0 then m=m*L(g1,r)//r end
return m*zg//100
end
aO.income=hQ
local function pV()
local q=a.st
local ab=q and q.hero and q.hero.home
if not(ab and ab.own)then return end
local b=q.towns[ab.town]if not w.isOpen(b,ab.plot)then return end
local f=w.at(b,ab.plot)if not f or f.cap==0 then return end
return js(b,ab.plot),b,ab.plot
end
local kg={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local vt={stove='s',garden='g',furn='f',power='p',pipes='w'}function aO.has(ah)local Z=pV()
if not Z then return false end
if vt[ah]then return cf(Z,vt[ah])end
return kg[ah]~=nil and b3(Z.r,kg[ah])>0
end
local oi,GJ,jv,tY=w.price,w.fix,w.yield,w.rent
local function uu(b,j)local y=a.st.wall and a.st.wall[ja(b,j)]
return y and y//8==b.plots[j]&63 and y%8 or nil
end
aO.wallOf=uu
function aO.walls()return o3 end
function aO.setWall(b,j,r)a.st.wall=a.st.wall or{};a.st.wall[ja(b,j)]=(b.plots[j]&63)*8+r end
function w.wear(b,j)local r=uu(b,j);return r and o3:get(r)[3]or 100 end
function aO.cost(b,f,cp,r)return pi(ep(cp,f,r and o3:get(r)[2])+(f.cap>0 and sg(((ig:get(f.id)or ig:get('hut'))[1]).up)or 0),b)end
function aO.plan(f)return(ig:get(f.id)or ig:get('hut'))[1]end
local function lX(b,j)local f=w.at(b,j)
local Z=dv(b,j)local r=uu(b,j)return pi(Z and ep(Z.r,f,r and o3:get(r)[2])+sg(Z.up)or af.cost(f),b)end
function w.price(b,j)local f,g=w.at(b,j)local y
if not f or w.condOf(g)==0 then y=oi(b,j)else
y=lX(b,j)//100*(30+w.condOf(g)*7)
if w.stageOf(g)==2 then y=y//5*3 end
y=y+w.land(b)end
local fs=w.spot(b,j)return y//100*fs+y%100*fs//100
end
function w.fix(b,j)return w.at(b,j)and lX(b,j)//25 or 0 end
function w.yield(b,j)local f,g=w.at(b,j)if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bD=w.pop(b)return w.price(b,j)//500*(bD<600 and 80 or bD<3000 and 100 or 125)//100
end
if f.cap==0 then
local m=jv(b,j)if m>0 then local Z,gv=pV();if Z and gv==b and b3(Z.r,'f')>0 then m=m+m//20 end end
return m
end
if w.ownerOf(g)~=2 then return jv(b,j)end
return hQ(b,j,false)end
function w.rent(b,f,j)local y=tY(b,f,j)local Z=j and dv(b,j)if Z and Z.inv>0 then y=y+y*#Z.up*3//100 end
return y
end
local function uF(f)return f.cap>0 and f.cap<=30 end
local function kS(b,j,K)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return false end
if w.ownerOf(b.plots[j])~=2 then a.note(d(-656));return false end
if w.condOf(b.plots[j])<4 then a.note(d(-1433));return false end
if c.cash<K then a.note(d(-1434)..a.money(K-c.cash)..'.');return false end
return true
end
local function yc(Z)return e9(Z.r)-xE(Z.r)end
local function Fp(b,j,x,o,cv)local Z=hN(b,j)local f=w.at(b,j)
local aK,v=Z.r[x],ih[cv]local ay=aK and aK:sub(o,o)if not v or not ay or ay==''or ay==cv then return false end
if v[7]and not uF(f)then a.note(d(-1435));return false end
if v[6]and a.year()<v[6]then a.note(d(-1436)..v[6]..d(-1437));return false end
if v[5]and x>1 then a.note(d(-1438));return false end
local DA,ca=cv:find('[rdsp]')~=nil,ay:find('[rdsp]')~=nil
if DA and not ca and hU(b,j)and yc(Z)<=1 then a.note(d(-1439));return false end
local K=v[3]*P
if not kS(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=aK:sub(1,o-1)..cv..aK:sub(o+1)Z.inv=N(0,Z.inv+K-yy(ay))E.fx({mood=3})kV(b,j,Z)return true
end
local function pl(Z,f,x,eA)local l=Z.r
if not(uF(f)and e9(l)<AQ or eA and e9(l)<rA*rz)then return false end
if x==#l+1 then return x<=rz end
return l[x]~=nil and#l[x]<(x==1 and rA or#l[x-1])end
local function rN(b,f,x)return kd*(x==1 and u1 or 100)//100*(uS[f.id]or 100)//100*w.loc(b)//100 end
local function vF(b,j,x)local f=w.at(b,j)local Z=hN(b,j)local K=rN(b,f,x)if not pl(Z,f,x,f.cap==0 and a.Biz and a.Biz.of(b,j))or not kS(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=(Z.r[x]or'')..'e'
Z.inv=Z.inv+K
a.note((x>1 and d(-1440)or d(-1441))..e9(Z.r)..'.')return true
end
local function tt(b)return w.pop(b)>=600 end
local function zU(aB,b)if aB[1]=='s'then return not tt(b)and d(-1442)or a.year()>=1950 and d(-1443)or a.T(aB[2])end
return a.T(aB[2])end
local function Fo(b,j,x,o,p)local Z=hN(b,j)local f=w.at(b,j)
local v=ih[Z.r[x]:sub(o,o)]local bx=tS(Z,x,o)if not v or p<=bx then return false end
if p==3 and(f.id=='hut'or aO.wallOf(b,j)==1)then a.note(d(-1444));return false end
local K=v[3]*P*(o0[p]-o0[bx])//100
if not kS(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.ql=Z.ql or{}local aK=Z.ql[x]or''while#aK<#Z.r[x]do aK=aK..'1'end
Z.ql[x]=aK:sub(1,o-1)..p..aK:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
local function Cc(b,j,cv)
local aB=ki[cv]local Z=hN(b,j)if cf(Z,cv)then return false end
if aB[5]and a.year()<aB[5]then a.note(d(-1436)..aB[5]..d(-1437));return false end
if not kS(b,j,aB[3]*P)then return false end
a.pay('hero',{b.id,'biz'},aB[3]*P,'build')Z.up=Z.up..cv
Z.inv=Z.inv+aB[3]*P
E.fx({mood=8})a.note(zU(aB,b)..d(-1445))return true
end
local function CI(b,j)local q,c=a.st,a.st.hero
local Z=js(b,j)if not(hU(b,j)and c.town==b.id and b3(Z.r,'w')>0)then return false end
if c.did.bench==q.day then a.note(d(-1446));return false end
local gJ=E.tire(15)if c.energy<gJ+5 then a.note(d(-1447));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+c.skill//4+a.rnd(8)if b.folk<K then a.note(d(-1448));return false end
q.min=q.min+180
c.energy=c.energy-gJ
c.did.bench=q.day
a.pay({b.id,'folk'},'hero',K,'wages')c.bench=(c.bench or 0)+1
local w7=c.bench%4==0 and c.skill<60
if w7 then c.skill=c.skill+1 end
a.note(d(-1449)..a.money(K)..(w7 and d(-1450)or''))
return true
end
local function Gh(b,j)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if not w.isOpen(b,j)then a.note(d(-1451));return end
local Z=hN(b,j)if hU(b,j)then return end
if yc(Z)==0 then a.note(d(-1452));return end
Z.m=0
c.home={town=b.id,plot=j,own=true}
kV(b,j,Z)a.note(d(-662))end
local function zW(b,j,bL)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if w.condOf(b.plots[j])<3 or not w.isOpen(b,j)then a.note(d(-1453));return end
local Z=hN(b,j)local cx=hU(b,j)if cx then c.home=nil end
Z.m=bL
kV(b,j,Z)a.note(cx and d(-1454)or bL==1 and d(-1455)or d(-1456))
end
local function en(z,a6)local i=T.by[z]if not i then return end
local dh=i.run
i.run=function(c,b,j,h)local bl=(z=='sell_home'or z=='move_in')and(z=='sell_home'and c.home.plot or h or(T.ownHome(b)))or h
local F=dh(c,b,j,h)a6(b,bl)return F
end
end
local function r5(b,j)local f=w.at(b,j);if f and f.cap>0 then local Z=hN(b,j);if hU(b,j)then Z.m=0;kV(b,j,Z)end end end
local function ze(b,j)local Z=dv(b,j);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[ja(b,j)]=nil end end end
en('buy',r5);en('buy_home',r5);en('move_in',r5)en('sell',ze);en('sell_home',ze)local function bZ()local hp,R=a.st.houses,{}if hp then for I in pairs(hp)do R[#R+1]=I end end
table.sort(R)return R
end
local function an(u)a.Self.apply(u,{why='tired',from='world'})end
if am then
am.def('house_lodger',{t={'0Mn','0Mn'},x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function()an({mood=20,fame=2});return d(-1460)end},{function()return cj(d(-1461))end,function()
local b=E.town()if b.folk>=6*P then a.pay({b.id,'folk'},'hero',6*P,'profit')end
an({mood=4});return d(-1462)end},{{'0Mt','0Mt'},function()an({mood=-4});return d(-1464)end}}})
end
a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local gk=q.day//7
local gv=q.towns[c.town]for j=1,#gv.plots do
local g=gv.plots[j]if g>>16&3==2 and g>>6&3==0 and af.list[g&63]and af.list[g&63].cap>0 and not dv(gv,j)then hN(gv,j)end
end
local lA=0
for C,I in ipairs(bZ())do
local Z=q.houses[I]local b,j=q.towns[I//1000],I%1000
local g=b and b.plots[j]or 0
local aP=g>>16&3==2
local hS=af.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aP and Z.inv==0 or not aP and hS and hS.cap==0 then q.houses[I]=nil
elseif hS and hS.cap==0 then
elseif not aP then Z.own=nil
else
Z.own=true
lA=lA+1
local f=w.at(b,j)local cx=hU(b,j)if cx and Z.m~=0 then Z.m=0 end
local a1=w.condOf(g)local r=w.isOpen(b,j)and dA(b,j,Z,cx,f)if r then
local k=w.numOf(g)
if a1<3 and k>0 then
qL(b,j,0)a.news({'0Mv','0Mv'},0,w.pair(b))elseif k>r then qL(b,j,r)elseif k<r then
local o=w.scan(b)local aW=35+a1*5+(cf(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gk,I,78)%100<aW then
qL(b,j,r)a.news({'0Mw','0Mw'},0,w.pair(b))end
end
if Z.m~=1 and w.numOf(b.plots[j])>0 then
Z.w=(Z.w or 0)+(b3(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a1>1 then
b.plots[j]=w.setCond(b.plots[j],a1-1);w.touch(b)a.news({'0Mx','0Mx'},0,w.pair(b),a1-1)
end
end
end
end
if cx then
local m=hQ(b,j,true)if m>0 and b.folk>=m then
a.pay({b.id,'folk'},'hero',m,'profit')a.news({'0My','0My'},0,a.money(m))end
end
if gk%4==0 and lA>1 then
local iE=L(c.cash,4*P)
if iE>0 then a.pay('hero',{b.id,'gov'},iE,'tax')end
end
end
end
local Z,b=pV()if Z and b.id==c.town then
local A=a.month()local y6=b3(Z.r,'o')if y6>0 and c.skill<70 then c.skill=L(70,c.skill+L(2,y6))end
local xe=(b3(Z.r,'g')>0 and 1 or 0)+(cf(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(cf(Z,'w')and 2 or 0)+(cf(Z,'y')and 1 or 0)
if xe>0 then E.fx({health=xe})end
if cf(Z,'g')and A>=5 and A<=10 and c.stock<12 then c.stock=c.stock+2 end
end
end)a.on('night',function(cZ)local c=a.st.hero
if cZ~='home'or not c or c.dead then return end
local Z,b=pV()if not Z or b.id~=c.town then return end
local l=Z.r
if b3(l,'b')==0 and c.energy>85 then c.energy=85 end
local c7=(b3(l,'l')>0 and 2 or 0)+(cf(Z,'p')and 2 or 0)+(cf(Z,'o')and 1 or 0)+math.min(3,CQ(Z)//2)+(b3(l,'g')>0 and 1 or 0)+(b3(l,'a')>0 and 3 or 0)-(b3(l,'p')>0 and 2 or 0)if c7~=0 then E.fx({mood=c7})end
if b3(l,'k')>0 then E.fx({food=5})end
if b3(l,'a')>0 or cf(Z,'w')then c.clean=100 end
end)local ae,dU=aq.path,aq.mark
local function bk(h,m,r,c)ae({h,m,h+r,m,h+r,m+c,h,m+c,h,m});dU({h,m,h+r,m,h+r,m+c,h,m+c})end
local function cq(h,m,r,c)
local g,b4={},false
if r>=c then for f=0,c-1 do local i,e=h,h+r-1;if b4 then i,e=e,i end;b4=not b4;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
else for f=0,r-1 do local i,e=m,m+c-1;if b4 then i,e=e,i end;b4=not b4;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ae(g);dU({h,m,h+r-1,m,h+r-1,m+c-1,h,m+c-1})end
local function gf(h,m,r,c,b5)aq.hatch(h,m,h+r,m,h+r,m+c,h,m+c,b5 or 3)end
local function cp(h,m,r,c,b5)aq.hatch(h,m,h,m+c,h+r,m+c,h+r,m,b5 or 3)end
local function hj(h,m,l)local g,b4={},false
for f=-l,l do local p=ba((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if b4 then i,e=e,i end;b4=not b4;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
ae(g);dU({h-l,m-l,h+l,m-l,h+l,m+l,h-l,m+l})end
local function d8(h,m,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*math.sin(i)end;ae(g)end
local function by(h,t,y9)hj(h,t-(y9 and 15 or 20),2)if y9 then cq(h-2,t-12,5,7);ae({h+2,t-6,h+7,t-6,h+7,t,h+8,t,h+8,t-7,h+2,t-7})else cq(h-2,t-17,5,9);ae({h-2,t-8,h-2,t,h-1,t,h-1,t-8,h+2,t-8,h+2,t,h+1,t,h+1,t-8})end
end
local function jk(h,m,r,c)ae({h+2,m+c-3,h+r*0.4,m+4,h+r*0.6,m+c-5,h+r*0.75,m+5,h+r-2,m+c-3});bk(h,m,r,c)end
local function rb(h,m,r,c)ae({h+r/2,m,h+r/2,m+c,h+r/2,m+c*0.4,h,m+c*0.4,h+r,m+c*0.4})ae({h+1,m,h+4,m+c*0.5,h+1,m+c,h+2,m,h+1,m+c});ae({h+r-1,m,h+r-4,m+c*0.5,h+r-1,m+c,h+r-2,m,h+r-1,m+c})bk(h,m,r,c);ae({h-2,m+c+1,h+r+2,m+c+1})end
local function p4(h,m,k)ae({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
local cU=1900
local b6={}function b6.b(h,r,b,t,n)local e=L(r-4,46)cq(h+2,t-20,3,20);bk(h+5,t-15,9,5);gf(h+15,t-14,e-18,8,3);bk(h+5,t-14,e-6,9);cq(h+e-2,t-12,2,12);ae({h+5,t-4,h+e-2,t-4})
if r>58 then bk(h+r-12,t-11,10,11);ae({h+r-7,t-11,h+r-7,t-16,h+r-11,t-16,h+r-9,t-22,h+r-5,t-22,h+r-3,t-16,h+r-7,t-16})end
rb(h+ba(r/2)-7,b+6,15,17)end
function b6.k(h,r,b,t,n,qc)ae({h+9,t-27,h+7,t-31,h+10,t-34,h+8,t-38})cq(h+6,t-25,9,4);bk(h+2,t-20,17,20);cq(h+6,t-12,9,7);ae({h+4,t-16,h+17,t-16})
if qc and r>50 then bk(h+21,t-33,13,33);ae({h+21,t-22,h+34,t-22});cq(h+23,t-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ae({p,t,p,t-13,p-2,t-13,h+r-3,t-13,h+r-3,t-14,p-2,t-14,p-2,t-13});ae({h+r-6,t-13,h+r-6,t});d8(p+7,t-17,2);bk(p+13,t-19,4,5)end
local m=b+15
for f=0,2 do bk(h+r-8-f*7,m-6-f%2*2,4,6+f%2*2)end
ae({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
function b6.l(h,r,b,t,n)if r>60 then
if cU>=1955 then bk(h+r-17,t-20,15,12);bk(h+r-15,t-18,9,8);ae({h+r-10,t-20,h+r-14,t-28,h+r-10,t-20,h+r-5,t-27})else bk(h+r-16,t-20,14,12);cp(h+r-14,t-18,10,8,2)end
ae({h+r-15,t-8,h+r-15,t,h+r-15,t-8,h+r-4,t-8,h+r-4,t})end
by(h+16,t-2,true)local e=L(r-8,42)bk(h+2,t-14,5,12);bk(h+e-2,t-14,5,12);bk(h+7,t-9,e-9,6);gf(h+8,t-19,e-11,9,5);bk(h+7,t-20,e-9,12)ae({h+4,t-2,h+4,t});ae({h+e,t-2,h+e,t})
jk(h+ba(r/2)-10,b+8,20,13)end
function b6.o(h,r,b,t,n)local e=r>52 and r-22 or r-4
if r>52 then by(h+r-11,t-1,true);bk(h+r-17,t-10,12,9);ae({h+r-18,t-10,h+r-18,t-22,h+r-15,t-22,h+r-15,t-10})end
local k=N(3,ba((t-b-10)/13))for f=0,k-1 do
local m=t-2-f*13
local g,b4,p={},false,h+4
while p<h+e-2 do
local c=7+(p*7+f*5+n)%4
if(p+f)%11~=0 then for B=0,1 do local i,u=m,m-c;if b4 then i,u=u,i end;b4=not b4;g[#g+1]=p+B;g[#g+1]=i;g[#g+1]=p+B;g[#g+1]=u end end
p=p+3
end
if#g>=4 then ae(g)end
ae({h+2,m+1,h+e,m+1})end
ae({h+2,t,h+2,t-k*13,h+e,t-k*13,h+e,t,h+e-1,t,h+e-1,t-k*13})end
function b6.w(h,r,b,t,n)local e=L(r-4,48)cq(h+8,t-22,10,5);ae({h+13,t-22,h+13,t-27,h+9,t-27,h+17,t-27});bk(h+e-16,t-23,11,6)cq(h+2,t-17,e,3);cq(h+5,t-14,3,14);cq(h+e-4,t-14,3,14);ae({h+8,t-5,h+e-4,t-5})
local m=b+10
ae({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cq(h+25,m,8,4);ae({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});ae({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
function b6.n(h,r,b,t,n)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ae({p,t-4,p,t-20})end
ae({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});cq(h+5,t-9,e-4,4)bk(h+r-9,t-7,7,7);bk(h+r-8,t-14,6,6);hj(h+r-14,t-3,3)local o=h+ba(e/2)ae({o,b,o,b+8,o-12,b+10,o-12,b+15,o-14,b+18,o-10,b+18,o-12,b+15,o-12,b+10,o,b+8,o,b+17,o-2,b+20,o+2,b+20,o,b+17,o,b+8,o+12,b+10,o+12,b+15,o+10,b+18,o+14,b+18,o+12,b+15})
end
function b6.g(h,r,b,t,n)local o=h+13
ae({o,b,o,b+12});bk(o-6,b+12,12,26);gf(o,b+13,6,24,2);by(h+29,t)if r>46 then local p=h+r-13;cq(p-2,t-6,3,6);cq(p+8,t-6,3,6);ae({p,t-3,p+9,t-3})end
ae({h+r-12,b+8,h+r-12,t-12,h+r-4,t-12,h+r-4,b+8,h+r-4,b+14,h+r-12,b+14,h+r-12,b+20,h+r-4,b+20,h+r-4,b+26,h+r-12,b+26})
end
function b6.f(h,r,b,t,n)local e=L(r-6,44)by(h+12,t-1,true);bk(h+23,t-22,12,6);ae({h+25,t-22,h+25,t-28,h+33,t-28,h+33,t-22})cq(h+16,t-16,e-14,3);bk(h+e-10,t-13,11,12);ae({h+e-10,t-7,h+e+1,t-7});ae({h+18,t-13,h+18,t})jk(h+ba(r/2)-13,b+7,26,15)
end
function b6.r(h,r,b,t,n)local e=L(r-14,36)cq(h+2,t-16,2,16);bk(h+4,t-13,7,4);bk(h+4,t-11,e-4,6);gf(h+12,t-11,e-13,5,4);ae({h+e,t-5,h+e,t})bk(h+r-11,t-9,10,9);ae({h+r-8,t-9,h+r-8,t-12,h+r-4,t-12,h+r-4,t-9})if n%2==0 then by(h+r-6,t-10)end
rb(h+ba(r/2)-8,b+6,15,16)end
function b6.d(h,r,b,t,n)local k=r>62 and 2 or 1
local e=k==2 and ba((r-8)/2)or L(r-4,46)for f=0,k-1 do
local p=h+2+f*(e+4)for B=0,1 do
local m=t-6-B*20
bk(p+3,m-7,7,4);bk(p+2,m-4,e-4,5)if(n+f+B)%3~=0 then hj(p+8,m-8,2);gf(p+12,m-9,e-17,6,2);ae({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cq(p,t-36,2,36);cq(p+e-2,t-36,2,36)end
end
function b6.s(h,r,b,t,n)local e=L(r-6,40)by(h+e-8,t-10);bk(h+8,t-24,10,3);ae({h+13,t-21,h+13,t-17})cq(h+3,t-17,e,2);cp(h+4,t-14,e-2,14,5);bk(h+4,t-15,e-2,15)for f=0,1 do
local m=b+13+f*12
for p=0,ba((r-8)/8)-1 do local c=4+(p*3+f+n)%4;if(p+f)%3==0 then cq(h+4+p*8,m-c,5,c)else bk(h+4+p*8,m-c,5,c)end end
ae({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
function b6.p(h,r,b,t,n)local o=h+16
d8(o,t-22,10);d8(o,t-22,4);for f=0,3 do local i=f*math.pi/4;ae({o-10*math.cos(i),t-22-10*math.sin(i),o+10*math.cos(i),t-22+10*math.sin(i)})end
ae({o-4,t-32,h+r-14,b+9,h+r-12,b+13,o+8,t-14});d8(h+r-12,b+10,4)bk(h+4,t-12,24,12);gf(h+5,t-11,22,10,3)if r>42 then by(h+r-12,t)end
if r>60 then bk(h+r-32,t-8,9,8);bk(h+r-30,t-15,8,7)end
end
function b6.a(h,r,b,t,n)ae({h+9,t-25,h+9,b});ae({h+11,t-25,h+11,b})
for f=0,2 do hj(h+6+f*4,t-24-f%2*2,2)end
cq(h+5,t-11,9,6);bk(h+2,t-21,16,21)for f=0,2 do local p=h+22+f*7;ae({p,t-32,p+3,t-36,p,t-40,p+3,t-44,p,t-48})end
local e=L(r-24,44)local p=h+r-e
by(p+e-12,t-23,true)cq(p+ba(e/2),t-23,e-ba(e/2),3);cq(p,t-11,e,3)
ae({p+e-2,t-20,p+e-2,t});ae({p+ba(e/2)+1,t-20,p+ba(e/2)+1,t-11});ae({p+2,t-8,p+2,t})if r>52 then bk(p+5,t-18,9,7);ae({p+5,t-15,p+14,t-15});ae({p+9,t-18,p+6,t-25,p+9,t-18,p+9,t-27,p+9,t-18,p+13,t-25})end
end
function b6.c(h,r,b,t,n)local e=L(r-4,66)
local i=h+2
hj(i+ba(e*0.22),t-5,5);hj(i+ba(e*0.78),t-5,5)ae({i+e*0.34,t-17,i+e*0.4,t-25,i+e*0.68,t-25,i+e*0.76,t-17});ae({i+e*0.54,t-25,i+e*0.54,t-8})cq(i+e-3,t-14,3,3);ae({i+e*0.46,t-13,i+e*0.5,t-13})ae({i,t-7,i,t-15,i+4,t-17,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7,i,t-7})
dU({i,t-7,i,t-16,i+e*0.3,t-18,i+e*0.38,t-27,i+e*0.7,t-27,i+e*0.8,t-18,i+e,t-16,i+e,t-7})d8(h+8,b+11,6);d8(h+8,b+11,3)local m=b+16
for f=0,2 do bk(h+r-9-f*8,m-8,6,8)end
ae({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
function b6.A(h,r,b,t,n)
p4(h+ba(r/2),b,6)local e=ba(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bk(p,t-9,e,4);ae({p+1,t-5,p+1,t,p+1,t-5,p+e-1,t-5,p+e-1,t})if(n+f)%2==0 then by(p+8,t-4,true)end
end
if r>60 then rb(h+4,b+6,12,18)end
end
function b6.T(h,r,b,t,n)local o=h+ba(r/2)
bk(o-14,t-14,28,14);gf(o-13,t-13,26,4,2)ae({o,t-16,o,t-36,o,t-30,o-6,t-30,o+6,t-30})for f=-1,1,2 do local p=o+f*11;cq(p-1,t-22,3,8);ae({p,t-23,p,t-27})end
ae({o-8,b+26,o-8,b+10,o-4,b+5,o+4,b+5,o+8,b+10,o+8,b+26,o-8,b+26})end
function b6.U(h,r,b,t,n)
local o=h+ba(r/2)ae({o,b,o,b+6})ae({o-11,b+26,o-8,b+12,o-4,b+6,o+4,b+6,o+8,b+12,o+11,b+26,o-11,b+26});hj(o,b+29,2)ae({o+7,b+26,o+7,t-3,o+5,t,o+9,t})end
function b6.J(h,r,b,t,n)bk(h+4,b+6,L(38,r-10),18);ae({h+8,b+11,h+20,b+11,h+8,b+16,h+26,b+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then cq(p,t-12,18,3);ae({p+2,t-9,p+2,t,p+2,t-9,p+16,t-9,p+16,t});by(p+9,t-1,true)end
end
end
function b6.H(h,r,b,t,n)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
cq(p,t-16,2,16);bk(p+2,t-11,28,5);ae({p+29,t-6,p+29,t})
if(n+f)%2==0 then hj(p+7,t-14,2);gf(p+10,t-15,18,4,2)end
end
ae({h+r-8,b+6,h+r-8,b+18,h+r-8,b+11,h+r-13,b+11,h+r-3,b+11})end
function b6.I(h,r,b,t,n)bk(h+4,t-14,32,4);ae({h+8,t-10,h+8,t,h+8,t-10,h+32,t-10,h+32,t});gf(h+8,t-18,22,4,2)
p4(h+20,b,9);if r>48 then by(h+r-10,t)end
end
function b6.K(h,r,b,t,n)bk(h+3,t-9,24,5);if n%2==0 then by(h+12,t-4,true)end
for p=h+r-30,h+r-4,5 do ae({p,b+2,p,t})end
ae({h+r-32,b+18,h+r-2,b+18})end
function b6.N(h,r,b,t,n)by(h+14,t-12)
cq(h+2,t-16,r-4,3);bk(h+2,t-13,r-4,13)for p=h+6,h+26,5 do ae({p,t-16,p,t-34})end
ae({h+4,t-34,h+28,t-34})if r>50 then by(h+r-12,t)end
end
function b6.F(h,r,b,t,n)for f=0,N(1,ba((r-6)/14))-1 do
for B=0,(n+f)%3 do local i,e=h+3+f*14,t-12-B*12;bk(i,e,12,12);ae({i,e,i+12,e+12})end
end
end
function b6.O(h,r,b,t,n)local o=h+ba(r/2)bk(o-16,t-34,32,34);bk(o-13,t-31,26,28);d8(o,t-17,7);ae({o-7,t-17,o+7,t-17,o,t-17,o,t-24,o,t-10})end
function b6.V(h,r,b,t,n)cq(h,b,r,4);cq(h,t-8,r,3)ae({h+2,b+4,h+12,t-11,h+2,t-11});ae({h+r-2,b+4,h+r-12,t-11,h+r-2,t-11})
by(h+ba(r/2),t-8)end
function b6.Z(h,r,b,t,n)cq(h+3,t-15,r-8,3);ae({h+5,t-12,h+5,t,h+5,t-12,h+r-7,t-12,h+r-7,t})for f=0,2 do local p=h+9+f*10;ae({p,t-15,p-4,t-20,p-1,t-24,p-1,t-29,p+1,t-29,p+1,t-24,p+4,t-20,p,t-15})end
for f=0,3 do bk(h+6+f*8,b+8,5,7)end
ae({h+4,b+15,h+40,b+15})end
function b6.B(h,r,b,t,n)bk(h+4,t-28,26,28);d8(h+17,t-19,4);cq(h+8,t-8,18,5)ae({h+24,t-28,h+24,b+6,h+r-4,b+6})if r>46 then by(h+r-10,t)end
end
function b6.W(h,r,b,t,n)for f=0,1 do local i=h+3+f*14;bk(i,t-10,12,10);ae({i+2,t-7,i+10,t-7})end
bk(h+10,t-20,12,10)if r>54 then local p=h+r-28;bk(p,t-16,20,9);ae({p+2,t-7,p+2,t,p+2,t-7,p+17,t-7,p+17,t});bk(p+18,t-20,7,6)end
end
function b6.M(h,r,b,t,n)bk(h+4,t-30,24,30);gf(h+9,t-16,14,8,2);ae({h+8,t-30,h+12,b+4,h+20,b+4,h+24,t-30})
ae({h+r-18,b,h+r-18,t-26});ae({h+r-26,t-26,h+r-10,t-26,h+r-13,t-18,h+r-23,t-18,h+r-26,t-26})if r>50 then by(h+36,t)end
end
function b6.Y(h,r,b,t,n)cq(h+3,t-14,r-8,3);for p=h+6,h+r-8,9 do d8(p,t-9,3)end
for p=h+8,h+r-12,14 do bk(p,t-21,7,7)end
by(h+r-10,t-14);ae({h+4,b+8,h+r-4,b+8});p4(h+ba(r/2),b+8,4)end
function b6.R(h,r,b,t,n)for p=h+4,h+r-18,14 do bk(p,t-12,11,7);ae({p+1,t-5,p+1,t,p+10,t-5,p+10,t});hj(p+5,t-14,2)end
by(h+r-8,t);rb(h+ba(r/2)-7,b+6,14,15)end
function b6.X(h,r,b,t,n)
bk(h+4,t-10,26,4);ae({h+8,t-6,h+8,t,h+26,t-6,h+26,t})ae({h+17,t-10,h+17,b+6,h+10,b+6});bk(h+6,b+6,9,12)cq(h+r-18,t-30,3,30);bk(h+r-15,t-30,12,26);by(h+r-8,t)end
function b6.G(h,r,b,t,n)for p=0,(r-8)//10 do
local i,ho=h+5+p*10,20+(n+p)%3*6
ae({i,t,i,t-ho});d8(i,t-ho-4,4);ae({i,t-ho//2,i+4,t-ho//2-4})end
bk(h+1,t-4,r-2,4)end
function b6.Q(h,r,b,t,n)local A=h+r//2
bk(A-28,t-14,56,14);bk(A-31,t-17,62,3);cq(A-3,t-46,7,32);bk(A-14,t-51,28,5)for p=-1,1,2 do ae({A,t-54,A+p*10,t-64,A+p*18,t-58,A+p*24,t-18})end
ae({A,t-54,A,t-68})end
function b6.S(h,r,b,t,n)local A=h+r//2
bk(A-14,t-28,28,28);bk(A-18,t-32,36,4)cq(A-4,t-58,9,24);hj(A,t-64,5);ae({A+4,t-54,A+16,t-70});ae({A-4,t-54,A-12,t-42})ae({A-3,t-34,A-3,t-38});ae({A+3,t-34,A+3,t-38})
end
function b6.E(h,r,b,t,n)gf(h+2,t-34,r-4,34,3)local g={h+2,t-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=t-42;g[#g+1]=h+14+p*12;g[#g+1]=t-34 end
ae(g)end
function b6.L(h,r,b,t,n)aq.tree(h+14,0,64,true)ae({h+r-12,t,h+r-12,t-60});ae({h+r-12,t-60,h+r-18,t-60});d8(h+r-19,t-56,4)
local A=h+r//2+4
cq(A-16,t-14,32,4);ae({A-14,t-10,A-14,t});ae({A+14,t-10,A+14,t})ae({A-16,t-14,A-16,t-26,A+16,t-26});by(A-4,t-10,true)end
function b6.C(h,r,b,t,n)local i,e=h+2,h+r-2
local g={i,t-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=t-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=t-46 end
ae(g);ae({i,t-46,i+8,t-60,e-8,t-60,e,t-46});ae({i+2,t-46,i+2,t});ae({e-2,t-46,e-2,t})bk(i+5,t-18,e-i-10,18)for p=0,3 do hj(i+12+p*9,t-22,4)end
by(e-12,t-18)end
function b6.D(h,r,b,t,n)local g={h+2,t}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=t-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=t-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=t
ae(g)for p=0,4 do hj(h+7+p*(r-4)//5,t-16-p*11,3)end
end
function b6.P(h,r,b,t,n)ae({h+2,t-2,h+r-2,t-2});ae({h+r//2,t,h+r//2,t-6})if n%2==0 then bk(h+4,t-30,12,28);ae({h+4,t-30,h+10,t-24,h+10,t-2})end
hj(h+r//2+n%7*2,t-7,4);by(h+r//2-14+n%5*3,t-2)
end
function b6.e(h,r,b,t,n)ae({h+r-14,t,h+r-9,t-34,h+r-8,t-34,h+r-3,t,h+r-8,t-34,h+r-6,t-14,h+r-12,t-14,h+r-10,t-24,h+r-7,t-24,h+r-5,t-6,h+r-13,t-6})bk(h+8,t-8,9,8);ae({h+8,t-8,h+12,t-14,h+17,t-8})ae({h,b+8,h+8,b,h,b+4,h+4,b,h,b+12,h+12,b})
end
local c_,o_=430,136
local dZ
local function xz(l)local lU=0
for x=1,#l do lU=N(lU,#l[x])end
local bj=L(90,330//lU)local g5=L(76,(c_-o_-62)//#l)return lU,bj,g5,240-lU*bj//2
end
local function mY(h,r,m,a1,ab)local h2=34
local i,e=h-9,h+r+9
local iu=L(ba(r/2)-4,34)if ab and a1>=3 then local g={};for p=0,3 do local a9,bo,l=h+r-18+p*8,m-h2-14-p*5,2+p;for f=0,5 do g[#g+1]=a9-l*math.cos(f*1.05);g[#g+1]=bo-l*math.sin(f*1.05)end end;ae(g)end
if ab then bk(h+r-27,m-h2-10,12,4);gf(h+r-21,m-h2-6,5,22,2);bk(h+r-25,m-h2-6,8,24)end
d8(h+ba(r/2),m-15,6);ae({h+ba(r/2)-6,m-15,h+ba(r/2)+6,m-15,h+ba(r/2),m-15,h+ba(r/2),m-21,h+ba(r/2),m-9});dU({h+ba(r/2)-7,m-22,h+ba(r/2)+7,m-22,h+ba(r/2)+7,m-8,h+ba(r/2)-7,m-8})for f=0,4 do
local bm=m-3-f*7
local O,jp=i+iu*(m-bm)/h2,e-iu*(m-bm)/h2
local g,p={O,bm},O+(f%2)*5
while p<jp-4 do g[#g+1]=p;g[#g+1]=bm;g[#g+1]=p;g[#g+1]=bm-4;g[#g+1]=p;g[#g+1]=bm;p=p+9 end
g[#g+1]=jp;g[#g+1]=bm
ae(g)end
cq(i-2,m-2,e-i+5,3)ae({i,m,i+iu,m-h2,e-iu,m-h2,e,m});ae({i+iu,m-h2-1,e-iu,m-h2-1})
dU({i,m,i+iu,m-h2,e-iu,m-h2,e,m})end
local function CT(h,r,m)cq(h-4,m-5,r+9,4)bk(h+r-30,m-22,18,17);ae({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})ae({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
local function lb(Z,f,a1,b,b9)local l=Z.r
local lU,bj,g5,ec=xz(l)cU=a.year()local aL=tt(b)local qc=aL and cU>=1950
local yt,FM,nV=cf(Z,'p'),cf(Z,'s'),cf(Z,'g')local cm=f.open
aq.lod=0
aq.begin(0,o_-4,479,c_+20,1,0,0,c_)
aq.at(0,0)for x=#l,1,-1 do
local aV=c_-(x-1)*g5
local bH=aV-g5
local k=#l[x]for o=1,k do
local d5=l[x]:sub(o,o)local h=ec+(o-1)*bj
local n=b9+x*5+o*3
if cm then;(b6[d5]or b6.e)(h+5,bj-9,bH+4,aV,n,qc)if o==1 then ae({h-4,aV,h-4,aV-16,h-1,aV-16,h-1,aV});ae({h-16,aV-10,h-4,aV-10})end
if o==k then ae({h+bj+1,aV,h+bj+1,aV-16,h+bj+4,aV-16,h+bj+4,aV});ae({h+bj+4,aV-10,h+bj+16,aV-10})end
elseif yt and d5~='n'and d5~='s'and d5~='o'then p4(h+bj//2+(d5=='l'and 24 or d5=='f'and 22 or 0),bH+4,3)end
if not cm then
if a1<5 then local p=h+8+n*7%(bj-24);ae({p,bH+4,p+5,bH+12,p+1,bH+18,p+7,bH+27,p+4,bH+34});ae({p+5,bH+12,p+11,bH+15})end
;(b6[d5]or b6[a.Biz and a.Biz.alias(d5)or'e']or b6.e)(h+5,bj-9,bH+4,aV-5,n,qc)if FM and d5~='k'and d5~='p'and aL and bj>70 then gf(h+bj-17,aV-14,11,8,2);ae({h+bj-17,aV-14,h+bj-6,aV-14,h+bj-6,aV-6,h+bj-17,aV-6,h+bj-17,aV-14})end
local g={}
for p=0,(bj-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aV-4;g[#g+1]=i+3;g[#g+1]=aV-1;g[#g+1]=i+3;g[#g+1]=aV-4 end
ae(g)cq(h-(o==1 and 2 or 1),bH,o==1 and 5 or 3,g5)if o==k then cq(h+bj-2,bH,5,g5)end
cq(h-2,aV-1,bj+5,3)if x==#l or o>#l[x+1]then cq(h-2,bH-1,bj+5,4)end
end
dU({h,bH,h+bj,bH,h+bj,aV,h,aV})end
local x9=l[x+1]and#l[x+1]or 0
if x<#l and k>x9 then
local i,e=ec+x9*bj+4,ec+k*bj
local g={}for p=0,(e-i)//8 do
local y=i+p*8
local u=L(e,y+8)g[#g+1]=y;g[#g+1]=bH-2;g[#g+1]=y;g[#g+1]=bH-13;g[#g+1]=u;g[#g+1]=bH-13;g[#g+1]=y;g[#g+1]=bH-13
g[#g+1]=y;g[#g+1]=bH-11;g[#g+1]=u;g[#g+1]=bH-11;g[#g+1]=y;g[#g+1]=bH-11;g[#g+1]=y;g[#g+1]=bH-2
end
ae(g)end
end
local zI=c_-#l*g5
if cm then elseif f.id=='block'then CT(ec,#l[#l]*bj,zI)else mY(ec,#l[#l]*bj,zI,a1,f.cap>0)end
if nV then for p=0,11 do local h=70+p*31;ae({h,c_+14,h,c_+9,h-4,c_+6,h,c_+9,h+4,c_+6,h,c_+9,h,c_+5})end;ae({60,c_+15,420,c_+15})end
if nV then aq.tree(60,0,46);aq.tree(24,0,58)else aq.tree(30,0,60);aq.tree(54,0,40,true)end
aq.tree(452,0,64,true);aq.tree(430,0,44,true)if yt then ae({400,c_,400,c_-150,402,c_-150,402,c_,402,c_-142,390,c_-142,413,c_-142});ae({413,c_-142,440,c_-132,479,c_-136})end
local d9=o_+40
ae({30,d9,36,d9-8,46,d9-7,52,d9-14,64,d9-12,70,d9-6,80,d9-6,84,d9,30,d9});ae({396,d9-20,401,d9-24,406,d9-20,411,d9-24,416,d9-20});ae({424,d9-10,428,d9-13,432,d9-10,436,d9-13,440,d9-10})ae({0,c_+1,479,c_+1});ae({0,c_+2,479,c_+2})
aq.hatch(0,c_+4,479,c_+4,470,c_+18,-9,c_+18,9)local F=aq.tidy(16)aq.out={}return F
end
local function ow(b,j,Z,a1)return table.concat({b.id,j,Z.k,a1<3 and 0 or a1<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),tt(b)and 1 or 0},';')
end
local function wB(b,j,Z)local f,g=w.at(b,j)local a1=w.condOf(g)local I=ow(b,j,Z,a1)if not(dZ and dZ.key==I)then
dZ=nil
dZ={key=I,out=lb(Z,f,a1,b,a.hash(a.st.seed,ja(b,j),79)%97)}end
return dZ.out
end
function aO.forget()dZ=nil end
local function nv(cv)if cv=='e'then return d(-1469),d(-1470)end
if ih[cv]then return a.T(ih[cv][2]),a.cap(a.T(ih[cv][4]))..'.'end
local h=cv:find('%u')and vy:get(cv)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cv)if e then return e[1],e[2]end
return'?',''end
local function E9(cv)return(nv(cv))end
local function zn(b,j,Z)local f,g=w.at(b,j)
if w.stageOf(g)==1 then return d(-1471)end
if w.stageOf(g)==2 then return d(-1472)end
local cx=hU(b,j)local m=hQ(b,j,cx)if cx then return m>0 and d(-1473)..a.money(m)..d(-818)or d(-1474)end
if w.condOf(g)<3 then return d(-1475)end
if m>0 then return d(-1476)..a.money(m)..d(-1477)end
local r=dA(b,j,Z,false,f)if r and r>0 then return d(-1478)end
return d(-1479)end
local function Ah(b,j,Z,bL)local f,g=w.at(b,j)local a1=w.condOf(g)if a1<3 then return 0 end
local fB=(af.cost(f)+Z.inv)//500
local m=xF(b,Z,fB,bL==1)return m*(70+a1*3)//100
end
local function s1()
local q,a5,e2=a.st,{},{}for C,b in ipairs(q.towns)do
for j=1,#b.plots do
if w.ownerOf(b.plots[j])==2 then
if not a5[b.id]then a5[b.id]={};e2[#e2+1]=b end
local O=a5[b.id];O[#O+1]=j
end
end
end
local ab=q.hero.home
if ab and ab.flat and not a5[ab.town]then a5[ab.town]={};e2[#e2+1]=q.towns[ab.town]end
return a5,e2
end
aO.holdings=s1
as.estates=function(i)local q,c=a.st,a.st.hero
local a5,e2=s1()local e={{'h',d(-850)}}if#e2==0 then e[#e+1]={'t',d(-1480)};return e end
if not i and#e2>1 then
for C,b in ipairs(e2)do e[#e+1]={'b',w.name(b),function()s.go('estates',b.id)end,a.F(d(-1481),#a5[b.id]+(c.home and c.home.flat and c.home.town==b.id and 1 or 0))}end
return e
end
local b=q.towns[i or e2[1].id]e[#e+1]={'s',w.name(b)}
local ab=c.home
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',a.F(d(-996),ab.flat),s.link('home')}end
for C,j in ipairs(a5[b.id]or{})do
local f,g=w.at(b,j)local bn=c.town==b.id
if not f then
e[#e+1]={'b',d(-904),function()if bn then s.go('spot',j)else a.note(d(-1482))end end}
else
local cm=w.condOf(g)>0 and ig:index(f.id)e[#e+1]={'g',{a.T(f.name),function()if cm then if bn then hN(b,j)end;s.go('house',{t=b.id,i=j,own=true})elseif bn then s.go('spot',j)else a.note(d(-1483))end
end},{d(-1484),function()s.mapAt(b,j)end}}local I=a.Biz and a.Biz.of and a.Biz.of(b,j)if I then e[#e][4]={d(-1485),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and zn(b,j,js(b,j))..'.'or w.condOf(g)==0 and d(-1486)
or a.F(d(-1487),w.condOf(g))}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0NG','0NG'},'estates',function()local C,e2=s1();return#e2>0 end}s.spotMore[#s.spotMore+1]=function(e,b,j)
local f,g=w.at(b,j)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1489),function()hN(b,j);s.go('house',{t=b.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1490),function()s.go('house',{t=b.id,i=j})end}end
end
local bp={}local function dq(t,h,m,r,c,av,eR,a6,bu)t:rect(h,m,r,c)if bu then t:rect(h+1,m+1,r-2,c-2);t:rect(h+2,m+2,r-4,c-4)end
s.bold(h+5,m+3,av,s.width(av,16)>r-10 and 13 or 16)
if eR then s.text(h+5,m+22,eR,14)end
if a6 then s.hit(h,m,r,c,a6)end
end
local function cQ(n,m,k)for p,aD in ipairs(s.wrap(n,17,444))do if p<=k then s.text(16,m+(p-1)*21,aD,17)end end
end
local function bb(t,i)local q,c=a.st,a.st.hero
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or not ig:index(f.id)or w.condOf(g)==0 then
s.bold(16,92,d(-1491),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=js(b,j)local l=Z.r
local aP=w.ownerOf(g)==2
local eA=f.cap==0 and a.Biz and a.Biz.of(b,j)local aE=aP and c.town==b.id and(f.cap>0 or eA)local I=ja(b,j)if bp.key~=I then bp={key=I,f=1,c=1,up=i.own and aP and'own'or nil}end
bp.f=V(bp.f,1,#l);bp.c=V(bp.c,1,#l[bp.f])local gV=uF(f)or eA
local a1=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(b)..d(-1492)..a1..(f.open and d(-1493)or d(-1494))..e9(l)..(gV and(eA and d(-1495)or d(-1496))or''),16)
aq.show(t,wB(b,j,Z))local lU,bj,g5,ec=xz(l)for x=1,#l do
for o=1,#l[x]do
local h,m=ec+(o-1)*bj,c_-x*g5
if not bp.up and not bp.add and x==bp.f and o==bp.c then for p=3,5 do t:rect(h+p,m+p,bj-2*p,g5-2*p)end end
s.hit(h,m,bj,g5,function()bp.f,bp.c,bp.up,bp.add,bp.pick=x,o,nil,nil,false end)
end
end
if aE and gV then
for x=1,#l+1 do
if pl(Z,f,x,eA)then
local k=l[x]and#l[x]or 0
local h,m=ec+k*bj+(x==1 and 8 or bj//2-18),c_-x*g5+g5//2-18
if x==#l+1 then h,m=ec-46>4 and ec-46 or 6,N(o_,c_-#l*g5-38)elseif x==1 then h=L(438,h)end
s.paper(h,m,36,36);t:rect(h,m,36,36);t:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()bp.add,bp.up,bp.pick=x,nil,false end)end
end
end
local ch=a.said
if f.cap==0 then
local x=bp.add
if x and aE and pl(Z,f,x,eA)then
s.bold(16,454,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1499)..x,20)
cQ(d(-1500),481,2)s.btn(8,530,464,54,d(-1501)..a.money(rN(b,f,x)),function()
if vF(b,j,x)then bp.f,bp.c,bp.add=x,#js(b,j).r[x],nil end
end,true)elseif bp.pick and aE then
local B=0
for C,D in ipairs(a.Biz.rooms(b,j)or{})do
local h,m=8+B%3*156,454+B//3*40
if m<650 then
dq(t,h,m,152,38,D[2],D[3],function()if D[4]()then
local kR=hN(b,j)
kR.r[bp.f]=kR.r[bp.f]:sub(1,bp.c-1)..D[1]..kR.r[bp.f]:sub(bp.c+1)aO.forget();bp.pick=false
end
end)B=B+1
end
end
dq(t,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bp.pick=false end)else
local cv=l[bp.f]:sub(bp.c,bp.c)local ah,at=nv(cv)
s.bold(16,454,ah..(#l>1 and d(-1502)..bp.f or''),20)cQ(at,481,2)if cv=='e'and aE then s.btn(8,530,464,54,d(-1503),function()bp.pick=true end,true)elseif a.Hall then a.Hall.panel(b,j,f,g,530)end
end
if ch then cQ(ch,656,2)end
return
end
if bp.pick and aE then
local B=0
for C,v in ipairs(vf)do
if gV or not v[7]then
local h,m=8+B%3*156,454+B//3*40
dq(t,h,m,152,38,a.T(v[2]),a.money(v[3]*P),function()if Fp(b,j,bp.f,bp.c,v[1])then bp.pick=false end end,l[bp.f]:sub(bp.c,bp.c)==v[1])
B=B+1
end
end
dq(t,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bp.pick=false end)if ch then cQ(ch,656,2)end
return
end
local R={}for C,aB in ipairs(vs)do
local bW=cf(Z,aB[1])if bW or aP and not(aB[5]and a.year()<aB[5])then R[#R+1]=aB end
end
local b5=aP and 464//(#R+1)or 93
for k,aB in ipairs(R)do
local h=8+(k-1)*b5
local bW=cf(Z,aB[1])dq(t,h,454,b5-3,40,a.T(aB[6]),not bW and a.money(aB[3]*P)or nil,function()bp.up,bp.add,bp.sell=aB[1],nil,nil end,bp.up==aB[1])if bW then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1504),14)end
end
if aP then dq(t,8+#R*b5,454,b5-3,40,d(-1505),nil,function()bp.up,bp.add,bp.sell='own',nil,nil end,bp.up=='own')end
local m=502
local x=bp.add
if x and aE and pl(Z,f,x)then
s.bold(16,m,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1506)..x,20)
cQ(d(-1507),m+27,2)s.btn(8,m+76,464,54,d(-1508)..a.money(rN(b,f,x)),function()
if vF(b,j,x)then bp.f,bp.c,bp.add=x,#js(b,j).r[x],nil end
end,true)elseif bp.up=='own'and aP then
local cx,fN=hU(b,j),not aE and d(-930)or nil
s.bold(16,m,zn(b,j,Z),18)if f.cap<=8 then
local a5=Ah(b,j,Z,2)
local function hB(a6)return function()if fN then a.note(fN)else a6()end end end
dq(t,8,m+24,152,40,d(-1509),nil,hB(function()Gh(b,j)end),cx)dq(t,164,m+24,152,40,d(-1510),a.money(Ah(b,j,Z,1))..d(-1511),hB(function()zW(b,j,1)end),not cx and Z.m==1)
dq(t,320,m+24,152,40,d(-1512),a5>0 and a.money(a5)..d(-1511)or d(-1513),hB(function()if a5>0 then zW(b,j,2)else a.note(d(-1514))end
end),not cx and Z.m~=1 and xE(Z.r)>0)else cQ(a.F(d(-1515),w.numOf(g),f.cap),m+24,2)end
if cx then
local c=a.st.hero
c.staff=c.staff or{}for k,r in ipairs{{'c',d(-1516),60},{'m',d(-1517),50}}do
local az=E.pay(b,1)*r[3]//100
dq(t,8+(k-1)*232,m+70,228,42,r[2],c.staff[r[1]]and d(-1518)..a.money(az)..d(-1511)or d(-1519)..a.money(az)..d(-1511),function()c.staff[r[1]]=not c.staff[r[1]]or nil;a.note(c.staff[r[1]]and d(-1520)or d(-1521))end,c.staff[r[1]])
end
end
local K=w.price(b,j)*4//5
if a.Hall.razing(b,j)then cQ(a.F(d(-1522),b.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1523),function()if a1<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1524))end end)
s.btn(124,m+118,112,48,d(-1525),function()if a.Hall.canRaze(b,f,g,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1526))end
end)s.btn(240,m+118,232,48,d(-1527)..a.money(K),function()
if fN then a.note(fN);return end
s.ask(d(-1528),a.money(K),d(-823),function()local ac,aj=T.run(T.by[cx and'sell_home'or'sell'],nil,not cx and j or nil)if ac then bp={};s.back()end
return not ac and aj or nil
end)end)
elseif bp.up then
local aB=ki[bp.up]s.bold(16,m,zU(aB,b),20)cQ(a.cap(a.T(aB[4]))..(aB[5]and a.year()<aB[5]and d(-1529)..aB[5]..d(-1530)or'')..'.',m+27,2)if cf(Z,aB[1])then s.text(16,m+90,d(-1531),18)
elseif aE then s.btn(8,m+76,464,54,d(-1532)..a.money(aB[3]*P),function()Cc(b,j,aB[1])end,true)end
else
local M=l[bp.f]:sub(bp.c,bp.c)local v=ih[M]local p=tS(Z,bp.f,bp.c)s.bold(16,m,E9(M)..(v and', '..a.T(ve[p])or'')..(#l>1 and d(-1502)..bp.f or''),20)
if v and aE then
for k=1,3 do
dq(t,8+(k-1)*156,m+24,152,36,a.cap(a.T(ve[k])),k>p and a.money(v[3]*P*(o0[k]-o0[p])//100)or nil,function()Fo(b,j,bp.f,bp.c,k)end,k==p)end
cQ(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cQ(v and a.cap(a.T(v[4]))..'.'or d(-1470),m+27,2)end
if aE then
local vT=M=='w'and hU(b,j)s.btn(8,m+76,vT and 228 or 464,54,v and d(-1533)or d(-1503),function()bp.pick=true end,true)if vT then s.btn(244,m+76,228,54,d(-1534),function()CI(b,j)end)end
end
end
local hO=bp.up=='own'and aP and 676 or 646
if ch then cQ(ch,hO-4,2)elseif not aP then s.text(16,hO,d(-1535),16)elseif not aE then s.text(16,hO,d(-1536),16)
else
local i9=hQ(b,j,hU(b,j))local n=i9>0 and d(-1537)..a.money(i9)..d(-1538)or gV and d(-1539)or d(-1540)
s.text(16,hO,n,16)end
end
as.house=function(i)return{{'img',0,function(t)bb(t,i)end}}end
s.heavy.house=function()local i=s.stack[#s.stack][2]local q=a.st
local b=q and i and q.towns[i.t]if not b then return end
local f,g=w.at(b,i.i)if not f or not ig:index(f.id)or w.condOf(g)==0 then return end
local Z=js(b,i.i)if dZ and dZ.key==ow(b,i.i,Z,w.condOf(g))then return end
return function()wB(b,i.i,Z)end,d(-1541)end
a.on('begin',function()dZ=nil;bp={}end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local A=a.month()if c.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=c.staff
if not(x and(x.c or x.m))then return end
local ab=c.home
local b=ab and q.towns[ab.town]if not b or not ab.own then c.staff=nil;return a.note(d(-1542))end
for f,r in pairs{c=60,m=50}do
if x[f]then
local az=E.pay(b,1)*r//100
if c.cash<az then x[f]=nil;a.note(d(-1543))else a.pay('hero',{b.id,'folk'},az,'staff')end
end
end
end)a.on('night',function()
local c=a.st and a.st.hero
local x=c and c.staff
if not x or c.dead or not c.home or c.town~=c.home.town then return end
if x.c and c.food<75 then E.fx({food=75-c.food,mood=1})end
if x.m then E.fx({clean=100-c.clean,energy=5})end
end)end
do
local a=Sim
local d,s,E,w,J,af,T,am,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local as=s.screens
local V,N,L=a.clamp,math.max,math.min
local cI={}a.Press=cI
local P=a.Story and a.Story.RATE or 40
local function G(y)return y and d(y[1],y[2])or''end
local function cj(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function di()local q=a.st
local aT=q.press
if not aT then
aT={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aT
end
return aT
end
local function eC(k)local aT=di()aT.rng=(aT.rng*16807+11)%100003
return 1+aT.rng//7%k
end
local uN=200
local iP=a.data(278,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function lW(f)return iP:get(f)end
local AE='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function sK(at,h)if not h then return at end
return(at:gsub('{(%a)}',function(o)
local y=h[o]if not y then return nil end
local D={}for j,g in ipairs(y)do D[j]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jj,lC,lx={},nil,nil
local function sN()local q=a.st
if lC~=q then jj,lC={},q end
if not q or#jj==0 then return end
local R=jj
jj={}local v=q.diary
if not v then v={};q.diary=v end
local bN,ji={},{}for j,g in ipairs(R)do bN[j]=sK(a.newsText(g[1]),g[1].x)end
local ca=a.ru
for j,g in ipairs(R)do
local dp,du=ca and bN[j]or g[1],ca and g[1]or bN[j]local cH,wE=g[2],nil
if not cH then
cH=g[1][2]~=0 and'town'or'life'for h4,fZ,Eg in AE:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bN[j]:find(fZ,1,true)then cH,wE=h4,Eg~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cH,dp,du,wE}end
if#v>uN then
local F,zB,gB={},#v//3,#v-uN+20
for j=1,zB do if v[j][5]then gB=gB-1 end end
for j=1,#v do
if j<=zB and v[j][5]then
elseif gB>0 then gB=gB-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cI.line(u,dp)local f=dp and 3 or 4
local y=u[f]if type(y)=='table'then
local ac,n=false,nil
local bn=(a.ru and true or false)==(dp and true or false)if bn or a.bankMode=='line'then
local ca=a.ru
a.ru=dp
ac,n=pcall(function()return sK(a.newsText(y),y.x)end)a.ru=ca
end
y=ac and n or u[7-f]end
return type(y)=='string'and y or''end
a.on('load',function(q)
if q.build==a.ver then return end
for C,u in ipairs(q.diary or{})do
if type(u[3])=='table'then u[3]=type(u[4])=='string'and u[4]or''end
if type(u[4])=='table'then u[4]=u[3]end
end
end)a.on('begin',function()if lC~=a.st then jj,lC,lx={},nil,nil end end)
a.on('load',function()jj,lC,lx={},nil,nil end)a.on('beforeSave',sN)local Ek=a.news
function a.news(bz,aL,...)local q=a.st
if not q then lx=nil;return end
local k=q.news
local av=k and k[1]Ek(bz,aL,...)local u=q.news and q.news[1]
if u and u~=av and q.hero then
if lC~=q then jj,lC={},q end
jj[#jj+1]={u,lx or false}if#jj>=40 then pcall(sN)end
end
lx=nil
end
function cI.note(cH,bz,aL,...)lx=cH
a.news(bz,aL,...)end
local function cA(cH,aL,FY,a2,h)
local wT,ez={},{}for j,g in ipairs(FY)do ez[j]=g;wT[j]='{'..j..'}'end
local n=table.concat(wT,' ')if a2 and#a2>0 then
local F={}for C,g in ipairs(a2)do
if type(g)~='table'then F[#F+1]=g
elseif#ez<9 then ez[#ez+1]=g[1];F[#F+1]='{'..#ez..'}'..g[2]end
end
n=n..' ('..table.concat(F,', ')..')'end
local av=a.st.news[1]lx=cH
a.news({n,n},aL,table.unpack(ez))local u=a.st.news[1]if h and u and u~=av then u.x=h end
local h7={}for j,i in ipairs(ez)do h7[j]=a.T(i)end
return sK(a.F(n,table.unpack(h7)),h)
end
cI.tell=cA
local function sS(z)local ar
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not ar or g.rel>ar.rel)then ar=g end end
return ar
end
local function rT(an,b,a2)if not an then return a2 or{}end
local c=a.st.hero
a2=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=b,parts=a2,who=an.trust and sS(b.id)or nil,pay='luck'})
if an.craft and c.skill<40 then c.skill=c.skill+1;a2[#a2+1]={lW('name').skill,' +1'}end
if an.town then for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=V(g.rel+an.town,0,100)end end end
return a2
end
local function mK(f)local el=a.W.NATIONS;return el[(f+a.st.seed)%#el+1]end
local function ql()local c=a.st.hero;return a.W.natOf(a.st.towns[c and c.town or 1])end
local function ry(k,aP)local fU=a.st.nn or 1
if fU<2 then return lW('far')[k%4+1]end
local f=k%(fU-1)+1
if f>=(aP or ql())then f=f+1 end
return mK(f)end
local function W()return a.st.hero end
local function xr(z)local B=W().job;return B and B.town==z and B or nil end
local function wL(c)c.ill={sev=1,days=0,len=4+eC(4)}end
local iJ=a.data(283,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cI.KINDS=iJ
cI.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local z7={'grid','motors','air','television','research','influx','revolt','panic'}function cI.wave(M)local u=a.Echo.era()if M=='grid'then return a.year()>=1880 and u.i<=3 end
if M=='motors'then return a.year()>=1900 and u.i<=4 end
if M=='air'then return u.i>=2 and u.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
local AB={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rv={epidemic=10,flood=4}local Bq={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local AC={harvest={150,125},war={125,125}}local uU={influx=4,crisis=3,war=4}local function i7(aZ,z)if aZ.town~=0 then return aZ.town==z end
local b=a.st.towns[z]return not aZ.nat or not b or a.W.natOf(b)==aZ.nat
end
local function iZ()local aT=a.st and a.st.press;return aT and aT.ev end
function cI.active(M,z)local O=iZ()if not O then return end
for C,aZ in ipairs(O)do if aZ.k==M and i7(aZ,z)then return aZ end end
end
local function Ab(aZ)return aZ.town==0 and mK(aZ.nat or ql())or w.pair(a.st.towns[aZ.town])end
function cI.spawn(M,z)local aT,f,c=di(),iJ:get(M),W()local aZ={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aT.ev[#aT.ev+1]=aZ
if f.o[1].sk or M=='influx'then
aT.waves=aT.waves or{}aT.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aT.war=a.st.day end
cI.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,Ab(aZ))if c and not c.dead and i7(aZ,c.town)then
a.Bio.event(M)local Cd=M=='fair'or M=='building'or M=='harvest'if Cd then
aT.shown=aT.shown or{}if am.waiting()>0 or c.jail or c.army or(aT.shown[M]or 0)>a.st.day then return aZ end
aT.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and c.town or z})end
return aZ
end
local function x7(D,c,b)local o=D.fx and D.fx.cash
if D.sp=='site'then
if c.did.site==a.st.day then return d(-468)end
if b.gov<o*P then return d(-1667)end
o=nil
end
if D.need and c.energy<D.need then return d(-1668)end
if o and o<0 and c.cash<-o*P then return d(-226)end
end
local function x8(D,c,b,aZ)local fs=D.sp
rT(D.fx,b)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,k,a2=a.Check.roll(o,'wave'..D.sk..b.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(b.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(c,5)end
else a.Mind.change(c,8)end
return a.Check.say(l,k,a2)elseif fs=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fs=='welcome'then
local g=a.Memory.meet(b,20+eC(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and aZ then aZ.guard=true end
if D.ill then
if not c.ill and eC(100)<=D.ill then wL(c);return G(D.bad)end
return G(D.out)end
if fs=='site'then c.did.site=a.st.day
elseif fs=='flood'then if aZ then aZ.left=N(1,aZ.left-3)end
elseif fs=='strike'then
local B=xr(b.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if eC(100)<=60 and(B.plus or 0)<9*P then
B.plus=(B.plus or 0)+3*P
return cj(d(-1669))end
return d(-1670)
elseif fs=='wait'or fs=='vol'then
if E.age()>50 then return fs=='vol'and d(-1671)or nil end
if am.defs.draft then am.push('draft',{});return end
if fs=='vol'then return d(-1672)end
end
end
do
local function gb(i,k)local f=iJ:get(i.k);return f and f.o[k]or{}end
local function aL(i)return a.st.towns[i.town]or E.town()end
local ie={}for k=1,3 do
ie[k]={function(i)return cj(G(gb(i,k)[1]))end,function(i)return x8(gb(i,k),W(),aL(i),cI.active(i.k,i.town))end,
can=function(i)return x7(gb(i,k),W(),aL(i))end}end
local function bM(i)local f,b=iJ:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(mK(a.W.natOf(b or E.town())))or b and w.name(b)or'?')end
local function at(i)local f,b=iJ:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',b and w.name(b)or'?'))..'\n\n'..G(f.e)end
for k=1,3 do
local D={}for p=1,k do D[p]=ie[p]end
am.def('wev'..k,{t=bM,x=at,o=D})end
end
local function E8()local q,aT,c=a.st,di(),W()local z=c.town
if eC(100)<=30 then z=eC(#q.towns)end
local b=q.towns[z]local dW={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=z7[a.hash(q.seed,q.day,112)%#z7+1]if cI.wave(M)and(not aT.waves or(aT.waves[M]or 0)<=q.day)then dW[#dW+1]=M;dW[#dW+1]=M end
end
if xr(z)and w.pop(b)>=150 then dW[#dW+1]='strike'end
if J.around(b,'w')>0 then dW[#dW+1]='flood'end
if eC(12)==1 and q.day>=3*336 and not(aT.war and q.day-aT.war<15*336)then dW={'war'}end
if#dW>1 and eC(4)==1 then dW[#dW+1]='crisis';dW[#dW+1]='boom'end
for C=1,4 do
local M=dW[eC(#dW)]
local lc=M==aT.last
for C,aZ in ipairs(aT.ev)do if i7(aZ,z)and(aZ.k==M or iJ:get(M).land and iJ:get(aZ.k).land)then lc=true end end
if not lc then aT.last=M;cI.spawn(M,z);return end
end
end
local function dx(R,z,mo)local O,y=iZ(),100
if not O or not O[1]then return y end
for C,aZ in ipairs(O)do
local A=R[aZ.k]if A and i7(aZ,z)then y=y*(mo and A[mo]or A)//100 end
end
return y
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aH=i and i.cost
if i and(type(aH)=='number'and aH>0 or type(aH)=='function')then
local mo=z=='buy_food'and 1 or 2
i.cost=function(b,j)local y=type(aH)=='function'and aH(b,j)or aH
if not iZ()or not a.st.press.ev[1]then return y end
if z~='clothes'then y=y*dx(AC,b.id,mo)//100 end
if cI.active('fair',b.id)then y=y*85//100 end
return y
end
end
end
local Ep=w.wage
function w.wage(b,aH)local y=Ep(b,aH)local O=iZ()if O and O[1]then y=y*dx(Bq,b.id)//100 end
return y
end
local Eq=w.yield
function w.yield(b,j)local m=Eq(b,j)if m>0 and iZ()and iZ()[1]then
local f=w.at(b,j)if f and f.cap>0 and cI.active('influx',b.id)then m=m*11//10
elseif f and f.cap==0 then
if cI.active('panic',b.id)or cI.active('crisis',b.id)or cI.active('revolt',b.id)then m=m*4//5 end
if cI.active('air',b.id)or cI.active('television',b.id)or af.retail(f)and cI.active('motors',b.id)then m=m*11//10 end
end
end
if m>0 and iZ()and cI.active('fair',b.id)then
local f=w.at(b,j)if f and f.cap==0 then m=m*13//10 end
end
return m
end
local Eo=E.vacancies
function E.vacancies(b)local F=Eo(b)local O=iZ()if O and O[1]then
local o=w.scan(b)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local ly
for C,aZ in ipairs(O)do if uU[aZ.k]and i7(aZ,b.id)then ly=L(ly or 9,uU[aZ.k])end end
if ly then for k=#F,1,-1 do if k%ly==0 then table.remove(F,k)end end end
end
end
return F
end
if T.by.apply then
local qi=T.by.apply.test
T.by.apply.test=function(c,b,j,h)
if iZ()and cI.active('strike',b.id)then return d(-1673)end
return qi and qi(c,b,j,h)end
end
local function Gv()
local q,aT,c=a.st,di(),W()for k=#aT.ev,1,-1 do
local aZ=aT.ev[k]aZ.left=aZ.left-1
local a_,au,EJ=(AB[aZ.k]or''):match('(%a+) (%a+) (%d)')if a_ then
for z=aZ.town==0 and 1 or aZ.town,aZ.town==0 and#q.towns or aZ.town do
local b=q.towns[z]local K=i7(aZ,z)and(a_=='world'and b[au]or b[a_])//1000*tonumber(EJ)or 0
if K>0 then a.pay(a_=='world'and'world'or{z,a_},au=='world'and'world'or{z,au},K,'event')end
end
end
if aZ.left<=0 then
table.remove(aT.ev,k)if i7(aZ,c.town)then cI.note('event',{'0QA','0QA'},0,iJ:get(aZ.k).t)end
end
end
local eP=aT.plan
if eP and q.day>=eP.day then
aT.plan=nil
local iY
for C,aZ in ipairs(aT.ev)do if aZ.k==eP.k and i7(aZ,eP.town)then iY=true end end
if not iY and q.towns[eP.town]then cI.spawn(eP.k,eP.town)end
elseif q.day>=aT.next then
aT.next=q.day+18+eC(24)
E8()end
end
local dK=a.data(300,39,39,nil)local rr=a.data(339,44,44,nil)local me='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function Aj(m)m=tostring(m);for j=1,#me//4 do if me:sub(j*4-3,j*4)==m then return j end end end
local rw=6
local function n9(k)return a.cap(G(lW('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function mJ(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local function yh(b)return G(lW('papers')[a.hash(a.st.seed,b.id,13)%6+1])end
local Bl=a.data(383,52,52,nil)local vb,uT={0,0,18,32},{18,0,14,20}local Be={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local nl=a.data(435,8,8,nil)local At={'0TQ','0TQ'}local function sl(b)local v=a.st.day
local k=mJ(v)if w.has(b,'ads')then return k end
if w.has(b,'mail')then return v%28>=(w.pop(b)<150 and 4 or 1)and k or k-1 end
end
local function xo(k)for C,et in ipairs(di().iss)do if et.n==k then return et end end end
local function xR(b)if a.Civic and a.Civic.mayor then return a.Civic.mayor(b)end
local l=a.hash(a.st.seed,b.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
local function bC(h4,k,b3,F)local ac,ds={},vb[h4]local m=(k-1)//12
for j=1,uT[h4]do
local e_=Be[ds+j]if not e_ or m>=e_//10000 and m<=e_%10000 then ac[#ac+1]=j end
end
local b9,tC=a.st.seed,#a.st.towns
for B=1,b3 do
local j=ac[(a.hash(b9,h4*91,17)%#ac+k*3+B)%#ac+1]local i=a.hash(b9,k*11+h4*5+B,3)%tC+1
local e=a.hash(b9,k*13+h4*7+B,9)%tC+1
if e==i then e=e%tC+1 end
F[#F+1]={h4,'T',j,i,e,2+a.hash(b9,k*5+B,h4)%8}
end
end
local function pr(k,b)local q,aT,c=a.st,di(),W()local i={}local eU=0
for C,aZ in ipairs(aT.ev)do
if eU<2 then i[#i+1]={1,'E',aZ.k,aZ.town,aZ.left,aZ.nat};eU=eU+1 end
end
local eP=aT.plan
if eP and eP.day>q.day and eU<2 then i[#i+1]={1,'F',eP.k,eP.town};eU=eU+1 end
local Ak=Aj((k-1)//12)if Ak and eU<3 then i[#i+1]={1,'Y',Ak};eU=eU+1 end
bC(1,k,3-eU,i)local x=c.fame and c.fame[b.id]or 0
if x>=40 then i[#i+1]={3,'H',b.id,x}else
local o=w.scan(b)local r,C,B=w.labour(b)i[#i+1]={3,'M',b.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#b.plots)+(b.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bC(3,k,2,i)bC(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%rr.n+1}end
return i
end
local function Bz(i,b)local q=a.st
local fl
for C,u in ipairs(E.leads(b,5))do
local p,ar=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,w.kindOf(p.plots[ar.plot]),ar.tier,a.Work.weekPay(q.hero,{town=p.id,plot=ar.plot,tier=ar.tier}),u.n,0,u.mins,ar.plot}end
for C,l in ipairs(J.roadsOf(b.id))do
local z=l[1]==b.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not fl and r-B>r//10 then fl=z end
end
if fl then i[#i+1]={2,'D',fl}end
local zS,ae=J.nearest(b.id,'study3')if zS and not w.has(b,'study3')then i[#i+1]={2,'U',zS,ae.mins}end
for C,u in ipairs(i)do
if u[2]=='G'then
local b7,h8,fv=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fv=fv+g
if g>w.pop(q.towns[b7])then b7=z end
if g<w.pop(q.towns[h8])then h8=z end
end
if u[3]==1 then u[4],u[5]=b7,w.pop(q.towns[b7])elseif u[3]==2 then u[4],u[5]=h8,w.pop(q.towns[h8])elseif u[3]==3 then u[5]=fv end
end
end
end
for z,cH in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cH,mins=10,cost=P,tire=0,from=0,to=a.DAY+1,name=cH=='ads'and{'0TR','0TR'}or{'0TS','0TS'},
test=function(c,b)local k=sl(b)if not k then return d(-1885)end
if xo(k)then
if k<mJ(a.st.day)then return d(-1886)end
return d(-1887)
end
end,run=function(c,b)local aT,k=di(),sl(b)local et={n=k,a=pr(k,b),ad=(a.hash(a.st.seed,7,3)%nl.n+k)%nl.n+1,c=b.id}Bz(et.a,b)for C,l in ipairs(a.st.reports or{})do
if mJ(l.day)+1==k then table.insert(et.a,1,{1,'local',l})end
end
aT.iss[#aT.iss+1]=et
table.sort(aT.iss,function(h,m)return h.n<m.n end)while#aT.iss>rw do table.remove(aT.iss,1)end
cI.view=k
c.paper=a.st.day//7
return d(-1888)
end}T.list[#T.list+1]=i;T.by[z]=i
end
local function jJ(u)local q=a.st
local function ht(z)local b=q.towns[z or 0];return b and w.name(b)or'?'end
local M=u[2]if M=='local'then
local l=u[3]return a.Legacy.article(l)elseif M=='T'then
local et=u[3]<=uT[u[1]]and Bl:get(vb[u[1]]+u[3])
if not et then return'?',''end
local qY,zy=q.towns[u[4]],q.towns[u[5]]local fT,bS=qY and a.W.natOf(qY)or ql(),zy and a.W.natOf(zy)local om={a=ht(u[4]),b=ht(u[5]),m=qY and xR(qY)or'?',n=tostring(u[6]),l=G(mK(fT)),k=G(bS and bS~=fT and(a.st.nn or 1)>1 and mK(bS)or ry(u[4]+u[6],fT))}
return(G(et[1]):gsub('{(%a)}',om)),(G(et[2]):gsub('{(%a)}',om))elseif M=='E'or M=='F'then
local f=iJ:get(u[3])if not f then return'?',''end
local aL=(u[4]or 0)>0 and u[4]or nil
local cZ=aL and ht(aL)or G(mK(u[6]or ql()))if M=='E'then return G(f.t)..' · '..cZ,G(f.e)..a.F(d(-1889),u[5]),aL end
return d(-1890)..G(f.t)..' · '..cZ,d(-1891)..G(f.e),aL
elseif M=='Y'then
local m=dK:get(u[3])return d(-1892),m and G(m[2])or''
elseif M=='J'then
local f=af.list[u[4]]local bM=u[10]and f and a.Work.postName(f.id,u[10],u[5],a.year())or a.T(af.tier[u[5]].name)return ht(u[3])..' · '..a.money(u[6])..d(-818),(u[9]and a.F(d(-1893),f and a.T(f.name)or'?',bM,u[7],a.span(u[9]))
or a.F(d(-1894),f and a.T(f.name)or'?',bM,u[7],u[8])),u[3]elseif M=='D'then
return ht(u[3])..d(-1895),d(-1896)
elseif M=='U'then
return d(-1897),a.F(d(-1898),ht(u[3]),a.span(u[4])),u[3]elseif M=='M'then
local b=q.towns[u[3]]local n=u[4]
return d(-1899)..(b and xR(b)or'?'),ht(u[3])..d(-1900)..V((n+5)//10,1,9)..d(-1901)..(n>=60 and d(-1902)or n>=45 and d(-1903)or d(-1904))
elseif M=='H'then
return d(-1905),E.name()..d(-1906)..ht(u[3])..d(-1907)
elseif M=='K'then
return d(-1908),G(rr:get(u[3])or rr:get(1))elseif M=='G'then
local p=u[3]local n
if p==1 and u[4]>0 then n=a.F(d(-1909),ht(u[4]),u[5])
elseif p==2 and u[4]>0 then n=a.F(d(-1910),ht(u[4]),u[5])elseif p==3 and u[5]>0 then n=a.F(d(-1911),u[5])
else n=d(-1912)end
return d(-1908),n
end
return'?',''end
local uV=a.data(443,72,72,nil)local oW='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cI.DAILY,cI.ADS=uV,nl
local fb={'0EN','0EN'}local function DB(c,b,cZ,aT)local n={tire=not(c.ill and c.ill.sev>=2)}for k=1,6 do if c.cash>=k*P then n['c'..k]=true end end
if c.jail or c.prison then n.prison=true;return n end
local A=a.month()n[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aT.town and aT.town~=b.id then n.road=true;return n end
n.town=true
local m,bD=a.year(),w.pop(b)if m>=1975 or m>=1955 and w.count(b,'block')>0 then n.modern=true elseif bD<1500 and m<1985 then n.old=true end
if m>=1958 and(n.modern or m>=1975)then n.tv=true end
if m>=1996 then n.net=true end
n[bD>=1500 and'city'or'small']=true
if c.job and c.job.town==b.id and a.weekday()<=5 then n.job=true end
if cZ=='home'then n.home=true elseif cZ=='street'then n.street=true end
local x=sS(b.id)
if x and x.rel>=35 then n.friend=true end
if c.ill then n.ill=true end
for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then n.firm=true;break end
end
if c.mayor==b.id then n.mayor=true end
if c.cash<5*P then n.poor=true elseif c.cash>=400*P then n.rich=true end
return n
end
function cI.happen(cZ,CX)local aT,c,b=di(),W(),E.town()local e1=DB(c,b,cZ,aT)local j=CX
if not j then
local cJ,f={},0
for bT in oW:gmatch('([^;]*);')do
f=f+1
local ac,aP=true,false
for r in bT:gmatch('%w+')do
if not e1[r]then ac=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aP=true end
end
for C,l in ipairs(aT.recent)do if l==f then ac=false end end
if ac then
cJ[#cJ+1]=f
if aP then cJ[#cJ+1]=f end
end
end
if#cJ==0 then return end
j=cJ[eC(#cJ)]end
local v=uV:get(j)if not v then return end
aT.recent[#aT.recent+1]=j
if#aT.recent>16 then table.remove(aT.recent,1)end
local x,B=sS(b.id),c.job
local xq=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(b)},f=x and{_.pairs(x)}or{{'0V1','0V1'}},w={xq and xq.name or fb}}
return cA('case',c.town,{v[2]},rT(v[3],b),h)end
local function jh(cZ)local q,c=a.st,W()if not c or c.dead then return end
local aT=di()local k=mJ(q.day)if k~=aT.mon then
aT.mon=k
if not aT.plan and eC(2)==1 then
local jU={'fair','building','fair','flood','epidemic'}
local z=eC(3)>1 and c.town or eC(#q.towns)local M=jU[eC(#jU)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aT.plan={k=M,town=z,day=q.day+12+eC(14)}end
end
local m=a.year()if not aT.y then aT.y=m
elseif aT.y~=m and a.month()>=3 then
aT.y=m
local j=Aj(m)if j then cI.note('world',dK:get(j)[2],0)end
end
if aT.ev[1]and not c.ill then
local aW=0
for C,aZ in ipairs(aT.ev)do
if rv[aZ.k]and i7(aZ,c.town)then aW=aW+(aZ.guard and rv[aZ.k]//2 or rv[aZ.k])end
end
if aW>0 then
if c.food<30 then aW=aW*2 end
if c.clean<20 then aW=aW*2 end
aW=aW*(8-E.q(6))//8
if eC(1000)<=aW then
wL(c)cI.note('body',{'0V2','0V2'},c.town)
end
end
end
local B=c.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aT.gap=aT.gap-1
if aT.gap<=0 and eC(4)==1 then aT.gap=3;cI.happen(cZ)end
aT.town=c.town
end
a.on('night',jh)a.on('week',function()local c=a.st and W()if not c or c.dead then return end
Gv()local kH=di().iss
if kH[1]and kH[#kH].n>=mJ(a.st.day)-1 then c.paper=a.st.day//7 end
end)if T.by.paper then
for k=#T.list,1,-1 do if T.list[k].id=='paper'then table.remove(T.list,k)end end
T.by.paper=nil
end
local zu=s.tabs
local function es(n)
local cQ=s.wrap(n,20,446)return{'img',#cQ*26+2,function(t,h,m)for j,O in ipairs(cQ)do s.bold(h,m+(j-1)*26,O,20)end end}end
local function h5()return{'img',14,function(t,h,m,r)t:line(h-2,m+6,h+r+2,m+6)end}end
local n4,s8=1,nil
s.journalTabs=s.journalTabs or{}
local function B6(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1987)};return end
local jV,ad={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if jV[#jV]~=A then jV[#jV+1]=A;if A==s8 then ad=#jV end end
end
local A=jV[ad]e[#e+1]={'img',46,function(t,h,m,r)if jV[ad+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()s8=jV[ad+1];s.page=1 end)end
s.mid(h,r,m+6,n9(mJ(A*28)),22,true)if ad>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()s8=jV[ad-1];s.page=1 end)end
end}local h4=lW('rub')for j=#v,1,-1 do
local u=v[j]if u[1]//28==A then
local Y=u[1]local Gz=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(h4[u[2]]or h4.life)
local cQ=s.wrap(cI.line(u,a.ru),20,446)local fV=24+#cQ*26
e[#e+1]={'img',fV+12,function(t,h,m,r)s.text(h,m,Gz,16)for f,O in ipairs(cQ)do s.text(h,m+22+(f-1)*26,O,20)end
t:line(h-2,m+fV+5,h+r+2,m+fV+5)end}elseif u[1]//28<A then break end
end
end
local function tJ(e)local kH=di().iss
if#kH==0 then e[#e+1]={'t',d(-1988)}end
for j=#kH,1,-1 do
local k=kH[j].n
e[#e+1]={'b',n9(k),function()cI.view=k;s.go('press')end}e[#e+1]={'s',(jJ(kH[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1989),function()cI.view=nil;s.go('press')end}end
as.journal=function()
sN()local cW,ia={d(-1990),d(-1991)},{B6,tJ}for C,u in ipairs(s.journalTabs)do cW[#cW+1]=a.T(u[1]);ia[#ia+1]=u[2]end
if n4>#ia then n4=1 end
local e={{'h',d(-771)},zu(cW,n4,function(v)n4=v end)}
ia[n4](e)return e
end
as.events=function()local aT,c,b=di(),W(),E.town()local e={{'h',d(-1992)}}for C,aZ in ipairs(aT.ev)do
local f=iJ:get(aZ.k)local bn=i7(aZ,b.id)e[#e+1]=es(G(f.t)..' · '..G(Ab(aZ)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1993),aZ.left)..(bn and''or' '..d(-1994))}if aZ.k=='building'and bn then
e[#e+1]={'b',cj(G(f.o[1][1])),function()x8(f.o[1],c,b);a.note(d(-1995));a.save()end,nil,x7(f.o[1],c,b)}
elseif not bn and aZ.town>0 then
e[#e+1]={'b',d(-1996),function()s.go('trip',aZ.town)end}end
e[#e+1]=h5()end
if#aT.ev==0 then e[#e+1]={'t',d(-1997)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V8','0V8'},'events',function()local O=iZ();return O and O[1]~=nil end}
local lF=1
local fc={}a.on('begin',function()fc={}end);a.on('load',function()fc={}end)as.press=function()local q,aT,c,b=a.st,di(),W(),E.town()local k=sl(b)local et=xo(cI.view or k or 0)if not et then
cI.view=nil
local e={{'h',yh(b)},{'s',d(-1998)}}
if k then
if fc.n~=k or fc.t~=b.id or fc.st~=q or fc.ru~=a.ru then fc={n=k,t=b.id,st=q,ru=a.ru,s=(jJ(pr(k,b)[1]))}end
e[#e+1]=es(n9(k))e[#e+1]={'t',d(-1999)..'«'..fc.s..'».'}e[#e+1]={'t',d(-2000)}
local i=T.by[w.has(b,'ads')and'issue'or'issue2']e[#e+1]={'b',cj(d(-2001)),function()T.run(i)if c.dead then a.forget();s.home('dead')else lF=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2002)}
end
if#aT.iss>0 then
e[#e+1]={'b',d(-2003),function()cI.view=aT.iss[#aT.iss].n;lF=1 end}end
return e
end
local e={{'h',yh(q.towns[et.c]or b)..' · '..n9(et.n)},zu({d(-2004),d(-2005),d(-2006),d(-2007)},lF,function(v)lF=v end)}
local de
for C,u in ipairs(et.a)do
if u[1]==lF then
local bM,eT,df=jJ(u)de=true
e[#e+1]=es(bM)e[#e+1]={'t',eT}if df and df~=b.id and q.towns[df]then e[#e+1]={'b',d(-1996)..': '..w.name(q.towns[df]),function()s.go('trip',df)end}end
e[#e+1]=h5()end
end
if lF==4 then
local fk=nl:get(et.ad)or nl:get(1)e[#e+1]=es(d(-1547))e[#e+1]={'t',G(fk[1])}if et.done then e[#e+1]={'s',d(-2008)}elseif et.n~=k or et.c~=b.id then e[#e+1]={'s',d(-2009)}
else
e[#e+1]={'b',cj(G(fk[2])),function()q.min=q.min+fk[3]c.energy=N(0,c.energy-E.tire(fk[4]))et.done=true
local xL=not fk[7]or eC(100)<=60
local an=xL and fk[5]or{cash=(fk[5].cash or 0)<0 and fk[5].cash or nil}a.note(cA('ad',c.town,{fk[1],fk[6]and(xL and fk[6]or fk[7])or At},rT(an,b)))
a.save()end,nil,c.energy<E.tire(fk[4])+5 and d(-1668)or(fk[5].cash or 0)<0 and c.cash<-fk[5].cash*P and d(-226)or q.min+fk[3]>a.DAY and d(-466)or nil}
end
elseif lF==2 and not de then e[#e+1]={'t',d(-2010)}end
e[#e+1]={'gap',8}local ad=1
for j,h in ipairs(aT.iss)do if h==et then ad=j end end
local t={'g'}local function au(A,aS)t[#t+1]={aS or n9(A),function()cI.view=A;s.page=1 end}end
if ad>1 then au(aT.iss[ad-1].n)end
if ad<#aT.iss then au(aT.iss[ad+1].n)elseif k and et.n<k then au(k,d(-2011))end
if#t>1 then e[#e+1]=t end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V5','0V5'},'press'}s.spotMore[#s.spotMore+1]=function(e,b,j)
if not w.isOpen(b,j)then return end
local e1=w.at(b,j).tags or''if e1:find('ads',1,true)or e1:find('mail',1,true)then
e[#e+1]={'b',d(-2012),function()cI.view=nil;s.go('press')end}end
end
end

end}
