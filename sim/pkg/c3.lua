return{function()
do
local a=Sim
local d,s,E,dk,_=a.L,a.U,a.Hero,a.Face,a.People
local ar=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,k in ipairs{'creator','letter','face','world','code','origin'}do s.bare[k]=true;s.plain[k]=true end
local u
local function f8(n)s.bold(16,12,n,24);u:line(0,50,480,50);u:line(0,51,480,51)end
local function ca(h,m,r,c,aR,a4,hn)s.btn(h,m,r-2,c-3,aR,a4,hn)end
local function hK(h,m,r,c,a4)s.round(h,m,r,c);if a4 then s.hit(h,m,r,c,a4)end end
local function ba(a4)return{{'img',10,function(rZ)u=rZ;a4()end}}end
local function id(h,m,r,c,bo,a4)s.round(h,m,r-2,c-3);s.foot(h,m,r-2,c-3);s.chevron(h+r//2,m+c//2-1,bo);s.hit(h,m,r,c,a4)end
local function iE(...)s.scale(...)end
local function yL(g)g.n,g.s,g.name=dk.dice(12),dk.dice(16),nil end
function U.reroll()
local g={sex=dk.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dk.dice(40),dk.dice(40))yL(g)for C=1,E.POINTS-12 do
local f=dk.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dk.random(g.sex)U.p=g
return g
end
local function c2(g)local n=g.stats;return E.POINTS-(n[1]+n[2]+n[3]+n[4]+n[5]+n[6])end
local function dj(k)if not a.ru then return k..(k==1 and' year'or' years')end
local v,sb=k%10,k%100
return k..((v==1 and sb~=11)and' год'or(v>=2 and v<=4 and(sb<12 or sb>14))and' года'or' лет')
end
a.years=dj
ar.creator=function()local g=U.p or U.reroll()return ba(function()local bo=c2(g)f8(d(-769))hK(8,66,464,114)dk.draw(u,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1003)or d(-1004))..' · '..dj(g.age),18)
ca(130,132,165,44,d(-1005),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)ca(300,132,164,44,d(-977),s.link('face'))s.hit(12,68,112,108,s.link('face'))ca(8,186,148,48,d(-1006),U.reroll)
ca(160,186,148,48,d(-1007),function()g.sex=3-g.sex;g.look=dk.random(g.sex);if not g.name then yL(g)end end)ca(312,186,78,48,d(-1008),function()g.age=V(g.age-1,17,65)end)ca(394,186,78,48,d(-1009),function()g.age=V(g.age+1,17,65)end)
for j=1,6 do
local m=246+(j-1)*66
s.bold(14,m+6,a.T(E.STATS[j][1]),20)s.bold(186,m+5,tostring(g.stats[j]),22)s.text(14,m+32,a.T(E.STATS[j][2]),16)ca(224,m,60,56,'-',function()g.stats[j]=math.max(1,g.stats[j]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[j]then s.fill(h,m+18,9,20)else u:rect(h,m+18,9,20)end end
ca(410,m,60,56,'+',function()if bo<=0 then a.note(d(-1010))elseif g.stats[j]<E.TOP then g.stats[j]=g.stats[j]+1
else a.note(d(-1011))end
end)end
if a.said then
s.paper(8,644,464,64);u:rect(8,644,464,64);s.fill(8,644,5,64)for f,aD in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,aD,18)end end
else
s.mid(0,480,650,d(-1012)..bo,21,true)
s.mid(0,480,680,d(-1013),16)end
ca(8,722,148,66,d(-772),function()s.back()end)ca(164,722,308,66,d(-1014),function()if bo>0 and not g.warned then g.warned=true;a.note(d(-1015));return end
s.go('world')end,true)end)end
ar.letter=function()return ba(function()f8(d(-1016))hK(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local d3=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cC=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local vB=U.cap and cC or d3
local b6=U.lat and 1 or 2
local function aa(fB)local C,d2=U.edit:gsub('[^\128-\191]','')if d2<24 then U.edit=U.edit..fB;U.cap=(fB==' 'or fB=='-')end
end
for B=1,#vB//b6 do
local fB=vB:sub(1+(B-1)*b6,B*b6)ca(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,fB,function()aa(fB)end)end
ca(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)ca(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
ca(214,510,168,60,d(-1017),function()aa(' ')end)ca(386,510,86,60,'-',function()aa('-')end)ca(8,576,224,60,d(-1018),function()U.edit='';U.cap=true end)ca(238,576,234,60,d(-1019),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
ca(8,646,168,68,d(-1020),function()s.back()end)ca(182,646,290,68,d(-1021),function()local n=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if n~=''and g then g.name=n end
U.who=nil
s.back()end,true)end)end
ar.face=function()local cz=a.st and a.st.hero and not U.p
local g=cz and a.st.hero or U.p
if not g then return{{'t',''}}end
return ba(function()local x=dk.parse(g.look)local be=U.old and 70 or g.age or E.age()f8(d(-1022))u:rect(144,62,192,206);dk.draw(u,160,84,1.6,g.look,be)ca(8,84,128,60,d(-1006),function()g.look=dk.random(g.sex or 1)end)
ca(344,84,128,60,U.old and d(-970)or d(-1023),function()U.old=not U.old end)for f,v in ipairs(dk.PARTS)do
local h,m=8+(f-1)%2*236,278+(f-1)//2*72
local function a3(k)x[f]=(x[f]-1+k)%v[2]+1;g.look=table.concat(x,'.')end
s.mid(h,228,m,a.T(v[1]),16)
id(h,m+20,72,46,true,function()a3(-1)end)s.mid(h+72,84,m+33,x[f]..' / '..v[2],18,true)id(h+156,m+20,72,46,false,function()a3(1)end)end
ca(8,724,464,64,d(-1021),function()U.old=nil;if cz then a.save()end;s.back()end,true)end)end
local Ak={
{1925,{'0G0','0G0'}},{1945,{'0G1','0G1'}},{1970,{'0G2','0G2'}},
{9999,{'0G3','0G3'}},}local kc,l0=1900,1960
local q9={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function Fi(h,m,r,c)u:rect(h,m,r,c);u:rect(h+3,m+3,r-6,c-6)
local H,fV=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local a9,bp=h+r//2,m+c//2-6
local gF,mZ=(r//2-14)*f,(c//2-18)*f
local function fF(i,Ez)local k=math.floor(i)%20
local l=(q9[k+1]+(q9[(k+1)%20+1]-q9[k+1])*(i-math.floor(i)))/100*Ez
local b=i*math.pi/10
return math.floor(a9+gF*l*math.cos(b)+0.5),math.floor(bp+mZ*l*math.sin(b)+0.5)end
for t=1,3 do
local as={}for i=0,20 do local az,y=fF(i,1+(t-1)*4/gF);as[#as+1],as[#as+2]=az,y end
if t==1 then u:polyline(as)else for i=t,19,2 do u:line(as[i*2-1],as[i*2],as[i*2+1],as[i*2+2])end end
end
if fV>1 then
for B=1,fV do
local i=(B-0.5)*20/fV
for p=1,9,2 do
local aJ,aX=fF(i,0.1+p*0.09);local FT,FZ=fF(i,0.1+(p+1)*0.09)u:line(aJ,aX,FT,FZ)end
end
end
for b=1,H[3]do
local o=(b-1)%fV
local x=((b-1)//fV*0.618+0.21)%1
local az,y=fF((o-0.5+0.15+x*0.7)*20/fV,0.3+0.55*((b*0.414+0.1)%1))
if b<=fV then s.fill(az-3,y-3,7,7);s.paper(az-1,y-1,3,3)else s.fill(az-1,y-1,3,3)end
end
local bR=H[1]*a.W.KM
local mc=math.floor(50*gF*2/bR+0.5)s.fill(h+10,m+c-14,mc,3);u:line(h+10,m+c-18,h+10,m+c-11);u:line(h+10+mc,m+c-18,h+10+mc,m+c-11)s.text(h+16+mc,m+c-24,d(-1028),14)
end
ar.world=function()return ba(function()U.year=V(U.year,kc,l0)f8(d(-1029))Fi(8,68,184,124)local gT;for C,t in ipairs(Ak)do if U.year<t[1]then gT=a.T(t[2]);break end end
for f,aD in ipairs(s.wrap(gT,18,264))do if f<=3 then s.text(204,74+(f-1)*24,aD,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1030),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1031),d(-1032),d(-1033)})[U.size],16)
s.text(14,206,d(-1034),19);s.bold(168,205,tostring(U.year),20)iE(92,236,296,U.year-kc+1,l0-kc+1,tostring(kc),tostring(l0),function(f)U.year=kc+f-1 end)ca(8,226,60,50,'-1',function()U.year=math.max(kc,U.year-1)end)ca(412,226,60,50,'+1',function()U.year=math.min(l0,U.year+1)end)
s.text(14,300,d(-1035),19);s.bold(168,299,tostring(U.nations),20)iE(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1036),16)
hK(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1037),19);s.bold(168,428,U.code==''and d(-1038)or U.code,20)s.text(22,454,d(-1039),16)
s.chevron(452,451)local ry={d(-1040),d(-1041),d(-1042)}s.text(14,500,d(-1043),19);s.bold(168,499,ry[U.size],20)iE(26,530,428,U.size,3,ry[1],ry[3],function(f)U.size=f end)ca(8,722,148,66,d(-772),function()s.back()end)
local s7={d(-1044),d(-1045),d(-1046)}local lr=U.level or 2
s.bold(14,590,d(-1047),19)for j=1,3 do
s.btn(8+(j-1)*156,618,150,48,s7[j],function()U.level=j end,false,lr==j)end
s.text(14,679,lr==1 and d(-1048)or lr==3 and d(-1049)or d(-1050),16)
ca(164,722,308,66,d(-1051),s.link('origin'),true)end)end
ar.code=function()return ba(function()f8(d(-1037))for f,aD in ipairs(s.wrap(d(-1052),20,444))do s.text(17,68+(f-1)*26,aD,20)end
hK(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1038)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,m=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then id(h,m,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local n=f==10 and d(-1053)or f==11 and'0'or tostring(f)
ca(h,m,150,80,n,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..n end end)end
end
ca(8,722,464,66,d(-1021),function()s.back()end,true)end)end
end
do
local a=Sim
local d,s=a.L,a.U
local ar=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local function lO(y,i)if type(y)=='function'then return y(i)end return a.T(y)end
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
local ax=s.stack[#s.stack]if p[1]and ax and not s.bare[ax[1]]and ax[1]~='scene'and ax[1]~='story'then s.go('scene')end
end
local function bJ()table.remove(a.st.scenes,1)a.save()s.back()end
ar.scene=function()local p=a.st.scenes
local t=p and p[1]local v=t and am.defs[t.id]if not v then return{{'h',d(-1054)},{'b',d(-1055),function()s.back()end}}end
local i=t.a
local e={{'h',lO(v.t,i)}}local av=v.who and v.who(i)if av and a.Face then e[#e+1]={'img',96,function(u,h,m)a.Face.who(u,h,m,0.8,av);s.bold(h+96,m+30,a.People.name(av),20)end}end
if t.out then
if t.ol==(a.ru and 1 or 0)then e[#e+1]={'t',t.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1055),bJ}return e
end
e[#e+1]={'t',lO(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GV','0GV'}}})do
local aj=D.can and D.can(i)local aR=lO(D[1],i)e[#e+1]={'b',aR,function()if t.out or p[1]~=t or(D.can and D.can(i))then return end
local F=D[2]and D[2](i)if a.st.hero.dead then a.forget();s.home('dead');return end
if F==false then return end
if a.Self then a.Self.deed(D.mark)end
if type(F)=='string'and F~=''then t.out,t.ol=F,a.ru and 1 or 0 else bJ()end
end,nil,aj}end
return e
end
end
do
local a=Sim
local d,s,E,w,J,af=a.L,a.U,a.Hero,a.Town,a.W,a.K
local ar=s.screens
local N,L,V=math.max,math.min,a.clamp
local ct={}a.Story=ct
local P=40
ct.RATE=P
local function G(y)return y and d(y[1],y[2])or''end
local function W()return a.st.hero end
local function dX(an,a2)local a1,aN=a.Self.apply(an,{town=a.st.towns[a2 or W().town],unit=P,from='world',to='world',pay='story'})if not a1 then a.note(aN);return false end
return true
end
local function mA(a2,z,al,bw)return dX({civicWork=z,price=al and al*P,fame=bw,mark='generous'},a2)
end
local u4={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=function(C,f)local c=W()if f=='cash'then return c.cash//P
elseif f=='debt'then return(c.debt or 0)//P
elseif f=='stress'then return 100-c.mood
elseif f=='weeksExp'then return c.shifts//6
elseif f=='home'or f=='startCid'then return c.born or c.town
elseif f=='edu'then return c.edu+1
elseif f=='rations'then return c.stock//2
elseif u4[f]then return c[f]end
end,__newindex=function(C,f,y)local c=W()if f=='cash'then
dX({cash=y-c.cash//P})elseif f=='debt'then c.debt=y>0 and y*P or nil
elseif f=='stress'then dX({mood=100-y-c.mood})elseif f=='energy'or f=='mood'then dX({[f]=y-c[f]})elseif f=='health'then dX({health=y-c.health})elseif f=='home'then c.born=y
elseif f=='edu'then c.edu=V(N(c.edu,y-1),0,3)elseif f=='rations'then dX({stock=y*2-c.stock})elseif f=='hasRec'then dX({rec=y})elseif f=='tent'and y then dX({itemId=7})elseif f=='bagType'and y>0 then a.Things.pack(y)elseif f=='meds'then for C=1,y do dX({itemId=2})end
elseif f=='housing'then if y=='none'then ct.homeless(c)end
elseif f=='noKin'then c.noKin=y;if y then ct.alone(c)end
elseif u4[f]then c[f]=y
else error('unknown story effect: '..f)end
end})function ct.alone(c)for j=#c.pp,1,-1 do if c.pp[j].kin then table.remove(c.pp,j)end end
if c.home and c.home.kin then c.home=nil end
end
function ct.homeless(c)if c.home and not c.home.own then c.home=nil end end
local function ac(a2)return W().town==a2 end
local function aA(C,k)local c=W()if c.cash<k*P then a.note(a.F(d(-256),a.money(k*P)));return false end
dX({cash=-k})return true
end
local function sK(a2,a0)local c,b=W(),a.st.towns[a2]local aq
for j=1,#b.plots do
local f,p=w.at(b,j)if f and f.cap>0 and f.cap<=8 and w.isOpen(b,j)and w.ownerOf(p)==0 then aq=j;break end
end
if not aq then aq=w.build(b,af.by.house,true,2)end
if not aq then return end
local p=b.plots[aq]a.st.outside=a.st.outside+w.numOf(p)b.plots[aq]=w.setCond((p&~(255<<8))|2<<16,a0)w.touch(b)c.home={town=a2,plot=aq,own=true}end
local function lx(a2)local c=W()local ab=c.home
if ab and ab.own and ab.town==a2 then return{cond=w.condOf(a.st.towns[a2].plots[ab.plot])}end
end
local function m1(n)if n.id=='rebuild'then return n.localSh or 0 end
return math.max(0,W().shifts-(n.wk or 0))end
local function fw(C,n,dG)return m1(n)>=dG*6 end
function ct.shift(aL)local n=a.st.story
if n and n.id=='rebuild'and n.ch==1 and not n.pend and n.home==aL then n.localSh=(n.localSh or 0)+1 end
end
function ct.court()local n=a.st.story
if n and n.id=='exile'and n.ch==1 and not n.pend then
n.wk=W().shifts
a.news({'0GW','0GW'},0)end
end
a.on('night',function()
local n=a.st.story
if n and n.ch==2 and not n.pend and(n.id=='rebuild'or n.id=='exile')and ac(n.home or n.cid)and not a.st.way then
n.localDays=(n.localDays or 0)+1
end
end)local function cD(C,k)dX({mood=k})end
local function bw(a2,k)dX({fame=k},a2)end
local function pB()return((W().debt or 0)+P-1)//P end
local function Ca(a2)local b,ab=a.st.towns[a2],W().home
local sS=0
for j,g in ipairs(b.plots)do
if w.isOpen(b,j)and w.ownerOf(g)~=2 and not(ab and ab.plot==j)then
local f=w.at(b,j)if f.cap>0 then sS=sS+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and sS%2==0 then
w.close(b,j,'disaster')b.plots[j]=w.setCond(b.plots[j],0)end
end
end
b.projects={untilDay=a.st.day+5*336}w.touch(b)end
local function jh(a2,lv,ym)local bE,aI,f,pH={[a2]=true},{a2},1,{}while aI[f]do
local i=aI[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bE[e]then
bE[e]=true;aI[#aI+1]=e
local b=a.st.towns[e]if not ym or ym(b)then pH[#pH+1]=e end
end
end
end
return pH[L(lv,#pH)]or aI[L(lv+1,#aI)]or a2
end
local function el(dm,ds,kN,a2,FS)
local c=W()local dY=dm:find('Анна')or dm:find('Вера')or dm:find('сестра')or dm:find('Марта')or dm:find('тётя')or false
local p={name={dm,ds},role=kN,f=dY and true or false,n=1,s=1,age=30+a.hash(#dm,a2)%30,town=a2,rel=FS,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
local function Db(a2,p)local c,b=W(),a.st.towns[a2]c.noKin=nil;c.born=a2
p.f,p.kin=true,3
for j=1,#b.plots do
local f=w.at(b,j)if f and f.cap>0 and w.isOpen(b,j)then p.home=j;c.home={town=a2,plot=j,kin=true};break end
end
end
local function aM(cJ,dm,ds)a.news({dm,ds},0)end
local function tP()local c=W()return c.home and c.home.rent and c.home.town==c.town
end
local function fX(k)dX({skill=(k+1)//2})end
local function yy()local D={};for z,b in ipairs(a.st.towns)do D[#D+1]={z,w.pop(b)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
local function zS()local D=yy()for C,i in ipairs(D)do
local b=a.st.towns[i[1]]if i[2]>0 and not w.has(b,'heal1')and#E.vacancies(b)==0 then return b.id end
end
return D[1][1]end
local function tR()return 1 end
local function Es()local D=yy();return D[#D//3+a.rnd(N(1,#D//5))][1]end
local function DJ()local aq=1
for C,b in ipairs(a.st.towns)do if w.scan(b).prod>w.scan(a.st.towns[aq]).prod then aq=b.id end end
return aq
end
local jA={{id='plain',story='letter',t={'0GX','0GX'},d={'0GY','0GY'}},
{id='village',story='road',native=true,pick=zS,t={'0GZ','0GZ'},d={'0Ga','0Ga'},go=function(g)g.cash,g.rations,g.edu=6,4,1
fX(14)end},{id='ruins',story='rebuild',native=true,pick=Es,t={'0Gb','0Gb'},
d={'0Gc','0Gc'},go=function(g,a2)g.cash,g.rations,g.noKin=16,3,true
sK(a2,2)Ca(a2)fX(8)end},{id='lame',story='own_way',pick=tR,t={'0Gd','0Gd'},
d={'0Ge','0Ge'},go=function(g)g.cash=110;dX({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end},{id='face',story='own_way',pick=tR,t={'0Gf','0Gf'},
d={'0Gg','0Gg'},go=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end},{id='lungs',story='own_way',pick=DJ,t={'0Gh','0Gh'},
d={'0Gi','0Gi'},go=function(g)g.cash=58;dX({body={'lungs',1}});g.meds=2;g.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gj','0Gj'},d={'0Gk','0Gk'},
go=function(g,a2)g.cash=40;dX({body={'ears',2}});fX(26)el('Мастер Аким','Master Akim',d(-1071),a2,48)end},{id='debt',story='debt',native=true,t={'0Gm','0Gm'},d={'0Gn','0Gn'},
go=function(g,a2)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Go','0Go'},d={'0Gp','0Gp'},go=function(g,a2)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
el('Гриша Сиплый','Hoarse Gregory',d(-1076),a2,40)end},{id='heir',story='house',t={'0Gr','0Gr'},d={'0Gs','0Gs'},
go=function(g,a2)g.cash,g.noKin=20,true
sK(a2,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gt','0Gt'},d={'0Gu','0Gu'},go=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gv','0Gv'},d={'0Gw','0Gw'},go=function(g)g.cash,g.noKin,g.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0Gx','0Gx'},d={'0Gy','0Gy'},go=function(g,a2)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end},{id='sailor',story='shore',t={'0Gz','0Gz'},d={'0G+','0G+'},
go=function(g,a2)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
fX(16);fX(8)el('Боцман Рябой','Pockmarked Boatswain',d(-1087),a2,42)end},{id='outcast',story='will',native=true,pick=tR,t={'0H0','0H0'},
d={'0H1','0H1'},go=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);dX({itemId=4})end},{id='artist',story='canvas',t={'0H2','0H2'},
d={'0H3','0H3'},go=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;fX(18)end},{id='exile',story='exile',foreign=true,t={'0H4','0H4'},
d={'0H5','0H5'},go=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);fX(20);g.rations=3
end},
{id='farmer',story='land',native=true,pick=zS,t={'0H6','0H6'},d={'0H7','0H7'},go=function(g,a2)g.cash,g.rations,g.noKin=18,6,true
fX(24)sK(a2,5)
g.debt=140
end},}ct.ORIGINS=jA
local jD={lame={{'0H8','0H8'},{'0H9','0H9'}},
scar={{'0HA','0HA'},{'0HB','0HB'}},lungs={{'0Gh','0Gh'},{'0HC','0HC'}},
deaf={{'0Gj','0Gj'},{'0HD','0HD'}},shell={{'0HE','0HE'},{'0HF','0HF'}},
record={{'0HG','0HG'},{'0HH','0HH'}},foreign={{'0HI','0HI'},{'0HJ','0HJ'}},
}ct.TRAITS=jD
local jz={{{'0GV','0GV'}}}local vb={letter=function()return{t={'0HK','0HK'},{x={'0HL',
'0HL'},o={{{'0HM','0HM'}}},aim={'0HN','0HN'},
start=function(n,a2)n.cid=jh(a2,2)end,done=function(g,n)return ac(n.cid)end},{x={'0HO','0HO'},
o={{mark='greedy',{'0HP','0HP'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HQ','0HQ'},function(g,n)el('Савва','Savva',d(-1115),n.cid,62);g.hasRec=true;cD(g,10);n.n=1 end},
{{'0HS','0HS'},function(g,n)el('Савва','Savva',d(-1115),n.cid,45);fX(10);fX(6);n.n=2 end}},aim={'0HT','0HT'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0HU','0HU'},
o={{{'0HV','0HV'},function(g,n)g.cash=g.cash+(n.n==1 and 70 or n.n==2 and 45 or 12);cD(g,15)end}}}}end,road=function()return{t={'0HW','0HW'},{x={'0HX',
'0HX'},o=jz,aim={'0HY','0HY'},
start=function(n,a2)n.home=a2;n.cid=jh(a2,1,function(b)return w.pop(b)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0HZ',
'0HZ'},o={{{'0Ha','0Ha'},function(g,n)if not mA(n.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);n.n=1;cD(g,10)aM(d(-1125),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hc','0Hc'}}},aim={'0Hd','0Hd'},done=function(g,n)return ac(n.cid)end},
{x={'0He','0He'},
o=jz,aim={'0Hf','0Hf'},weeks=4,done=function(g,n)return tP()and fw(g,n,4)end},{x={'0Hg',
'0Hg'},o={{{'0Hh','0Hh'},function(g,n)el('Земляк Тихон','Tikhon from home',d(-1132),n.cid,58);cD(g,12)end},
{{'0Hj','0Hj'},function(g,n)if not aA(g,15)then return false end;bw(n.home,15);cD(g,18)end}}}}end,rebuild=function()return{t={'0Hk','0Hk'},{x={'0Hl',
'0Hl'},o={{mark='kind',{'0Hm','0Hm'},function(g,n)g.energy=N(5,g.energy-25);bw(n.home,8)end}},
start=function(n,a2)n.home=a2;n.cid=a2 end,aim={'0Hn','0Hn'},weeks=3,done=function(g,n)local c=lx(n.home);return ac(n.home)and fw(g,n,3)or(c and c.cond>=4)end},
{x={'0Ho','0Ho'},
o={{{'0Hp','0Hp'},function(g,n)if not mA(n.home,'water',15,15)then return false end end},{{'0Hq','0Hq'},function(g,n)if not mA(n.home,'clinic',15,15)then return false end end},
{{'0Hr','0Hr'},function(g,n)if not mA(n.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Hs','0Hs'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ac(n.home)end},
{x={'0Ht','0Ht'},
o={{{'0Hu','0Hu'},function(g,n)bw(n.home,35);g.hasRec=true end},{{'0Hv','0Hv'},function(g)cD(g,20)end}}}}end,own_way=function()return{t={'0Hw','0Hw'},
{x={'0Hx','0Hx'},
o={{{'0Hy','0Hy'}}},aim={'0HN','0HN'},start=function(n,a2)n.cid=jh(a2,1,function(b)return w.count(b,'workshop')>0 end)end,done=function(g,n)return ac(n.cid)end},{x={'0Hz',
'0Hz'},o={{{'0H+','0H+'},function(g)fX(14);fX(10)end},
{{'0H-','0H-'},function(g)if not aA(g,10)then return false end
local c0,c=a.BodyParts,W()local z=c0.get(c,'legs')>=1 and 15 or c0.get(c,'ears')>=1 and 16 or c0.get(c,'lungs')>=1 and 17 or 4
dX({itemId=z})a.news({'0I0','0I0'},0,a.Things.name(z))
end},{{'0I1','0I1'},function(g,n)el('Вера из артели','Vera of the workshop',d(-1154),n.cid,64);g.hasRec=true;cD(g,10)end}},aim={'0I3','0I3'},weeks=12,done=function(g,n)return fw(g,n,12)end},
{x={'0I4','0I4'},
o={{{'0I5','0I5'},function(g)local o=W().town;el('Ученик Мишка','Misha the pupil',d(-1158),o,60);bw(o,12);cD(g,20)end},{{'0I7','0I7'},function(g)cD(g,10)end}}}}end,
debt=function()return{t={'0I8','0I8'},{x={'0I9','0I9'},
o=jz,aim={'0IA','0IA'},start=function(n,a2)n.cid=a2 end,done=function()return pB()<=90 end},{x={'0IB',
'0IB'},o={{mark='crook',{'0IC','0IC'},function(g,n)
g.debt=0
if a.rnd(100)<=40 then dX({case={'carry',70,14,3}},n.cid);a.note(d(-1165))else a.note(d(-1166))end
end},{{'0IF','0IF'},function(g)cD(g,5);g.hasRec=true end}},aim={'0IG','0IG'},done=function()return pB()<=0 end},{x={'0IH',
'0IH'},o={{{'0II','0II'},function(g,n)cD(g,30);el('Лазарь','Lazar',d(-1171),n.cid,60)end}}}}end,
comrade=function()return{t={'0IK','0IK'},{x={'0IL','0IL'},
o={{{'0IM','0IM'}},{{'0IN','0IN'},function(g,n)n.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(n,a2)n.cid=jh(a2,2)end,aim={'0HN','0HN'},done=function(g,n)return ac(n.cid)end},
{x={'0IO','0IO'},
o={{mark='honest',{'0IP','0IP'},function(g,n)el('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,58);cD(g,12);n.n=2 end},{{'0IR','0IR'},function(g,n)el('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IS','0IS'},function(g,n)if not aA(g,15)then return false end;el('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),n.cid,52);cD(g,6)end}},aim={'0IT','0IT'},weeks=8,done=function(g,n)return fw(g,n,8)end},
{x={'0IU','0IU'},
o={{{'0IV','0IV'},function(g)g.traits.shell=nil;cD(g,25)end},{{'0IW','0IW'},function(g)if not aA(g,8)then return false end;g.traits.shell=nil;cD(g,22);g.hasRec=true end}}}}end,
shore=function()return{t={'0IX','0IX'},{x={'0IY','0IY'},
o=jz,start=function(n,a2)n.cid=jh(a2,2)end,aim={'0IZ','0IZ'},weeks=4,done=function(g,n)return tP()and fw(g,n,4)end},{x={'0Ia',
'0Ia'},o={{{'0Ib','0Ib'}},{{'0Ic','0Ic'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HN','0HN'},done=function(g,n)return ac(n.cid)end},
{x={'0Id','0Id'},
o={{{'0Ie','0Ie'},function(g)g.cash=g.cash+65;cD(g,10)end},{{'0If','0If'},function(g,n)el('Боцман Рябой','Pockmarked Boatswain',d(-1194),n.cid,72);bw(n.cid,25);g.cash=g.cash+20;cD(g,20)end}}}}end,
will=function()return{t={'0Ih','0Ih'},{x={'0Ii',
'0Ii'},o=jz,start=function(n,a2)n.cid=a2 end,aim={'0Ij','0Ij'},weeks=10,done=function(g,n)return fw(g,n,10)end},
{x={'0Ik','0Ik'},
o={{{'0Il','0Il'},function(g,n)n.n=1;cD(g,6)end},{{'08J','08J'},function(g,n)n.n=2 end},{{'0Im','0Im'},function(g,n)n.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0In','0In'},days=56,done=function(g,n)return a.st.day-n.day>=56 end},
{x={'0Io','0Io'},
o={{{'0Ip','0Ip'},function(g)g.cash=g.cash+150;cD(g,10)end},{{'0Iq','0Iq'},function(g,n)if not mA(n.cid,'gift',nil,35)then return false end;g.hasRec=true;cD(g,22)end}}}}end,
canvas=function()return{t={'0Ir','0Ir'},{x={'0Is','0Is'},
o={{{'0It','0It'}}},start=function(n,a2)n.cid=jh(a2,2,function(b)return w.pop(b)>=400 end)end,aim={'0HN','0HN'},done=function(g,n)return ac(n.cid)end},{x={'0Iu',
'0Iu'},o={{{'0Iv','0Iv'},function(g,n)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bw(n.cid,8);n.n=1 end},
{{'0Iw','0Iw'},function(g,n)fX(15);g.hasRec=true;n.n=2;cD(g,8)end},{{'0Ix','0Ix'},function(g,n)if not aA(g,30)then return false end;n.n=3;cD(g,18)end}},aim={'0Iy','0Iy'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},
{x={'0Iz','0Iz'},
o={{{'0I+','0I+'},function(g)g.cash=g.cash+120;bw(W().town,20);cD(g,10)end},{{'0I-','0I-'},function(g)bw(W().town,35);cD(g,28)end}}}}end,exile=function()return{t={'0J0','0J0'},
{x={'0J1','0J1'},
o={{{'0J2','0J2'}},{{'0J3','0J3'},function(g)cD(g,6)end}},start=function(n,a2)n.cid=a2 end,aim={'0J4','0J4'},weeks=12,done=function(g,n)return fw(g,n,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J5','0J5'},
o={{mark='honest',{'0J6','0J6'},function(g,n)n.n=1;bw(n.cid,25);g.traits.record=nil;fX(8)end},{{'0J7','0J7'},function(g,n)n.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J8','0J8'},function(g,n)n.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0J9','0J9'},days=168,here=true,done=function(g,n)return(n.localDays or 0)>=168 and ac(n.cid)end},{x={'0JA',
'0JA'},o={{{'0JB','0JB'},function(g,n)g.traits.foreign,g.traits.record=nil,nil;g.home=n.cid;el('Пристав Ганс','Officer Hans',d(-1228),n.cid,60);cD(g,22)end},
{{'0JD','0JD'},function(g)g.traits.record=nil;g.cash=g.cash+40;cD(g,10)end}}}}end,land=function()return{t={'0JE','0JE'},{x={'0JF',
'0JF'},o=jz,start=function(n,a2)n.home=a2;n.cid=jh(a2,1,function(b)return w.pop(b)>=400 end)end,
aim={'0JG','0JG'},done=function()return pB()<=70 end},{x={'0JH',
'0JH'},o={{{'0JI','0JI'},function(g,n)g.cash=g.cash+60;n.n=1;bw(n.home,-8)end},
{{'0JJ','0JJ'},function(g,n)n.n=2;g.energy=N(5,g.energy-15);bw(n.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JK','0JK'},function(g,n)n.n=3;cD(g,6)end}},aim={'0IG','0IG'},done=function()return pB()<=0 end},
{x={'0JL','0JL'},
o={{{'0JM','0JM'},function(g,n)el('Сашка с межи','Sasha from next door',d(-1158),n.home,60);fX(10);cD(g,22)end},{{'0JN','0JN'},function(g,n)if not mA(n.home,'coop',nil,30)then return false end;g.hasRec=true end}}}}end,
legacy=function()return{t={'0JO','0JO'},{x={'0JP',
'0JP'},o={{{'0JQ','0JQ'},function(g)cD(g,8)end},{{'0JR','0JR'},function(g,n)n.n=1 end}},
start=function(n,a2)n.cid=a2 end,aim={'0JS','0JS'},weeks=10,done=function(g,n)return fw(g,n,10)end},{x={'0JT',
'0JT'},o={{{'0JU','0JU'},function(g)g.cash=g.cash+22 end},{{'0JV','0JV'},function(g)cD(g,16);g.hasRec=true end}},
aim={'0JW','0JW'},days=168,done=function(g,n)return a.st.day-n.day>=168 end},{x={'0JX',
'0JX'},o={{{'0JY','0JY'},function(g,n)bw(n.cid,12);cD(g,25)end},{{'0JZ','0JZ'},function(g)cD(g,14);fX(6)end},{{'0Ja','0Ja'},function(g)cD(g,18)end}}}}end,
second=function()return{t={'0Jb','0Jb'},{x={'0Jc','0Jc'},
o={{{'0Jd','0Jd'}}},start=function(n,a2)n.cid=a2 end,aim={'0Je','0Je'},weeks=4,done=function(g,n)return fw(g,n,4)end},{x={'0Jf',
'0Jf'},o={{mark='crook',{'0Jg','0Jg'},function(g,n)g.cash=g.cash+30;n.n=1
if a.rnd(100)<=40 then dX({case={'keep',60,21,3}},n.cid);a.note(d(-1259))end
end},{mark='greedy',{'0JK','0JK'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Ji','0Ji'},function(g,n)local o=el('Гриша Сиплый','Hoarse Gregory',d(-1261),n.cid,70);o.role=d(-1261);g.energy=N(5,g.energy-15);n.n=2 end}},
aim={'0Jk','0Jk'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jl',
'0Jl'},o={{{'0Jm','0Jm'},function(g,n)g.traits.record=nil;cD(g,n.n==2 and 30 or 20);g.hasRec=true end}}}}end,
house=function()return{t={'0Jn','0Jn'},{x={'0Jo','0Jo'},
o=jz,start=function(n,a2)n.home=a2;n.cid=a2 end,aim={'0Jp','0Jp'},done=function(g,n)local c=lx(n.home);return not c or c.cond>=4 end},{x={'0Jq',
'0Jq'},o={{{'0Jr','0Jr'},function(g)g.cash=g.cash+35 end},
{{'0Js','0Js'},function(g,n)n.n=1;cD(g,8)end}},aim={'0Jt','0Jt'},done=function(g,n)local c=lx(n.home);return not c or c.cond>=8 end},{x={'0Ju',
'0Ju'},o={{{'0Jv','0Jv'},function(g,n)cD(g,25);if n.n==1 then el('Господин Н.','Mr N.',d(-1274),n.home,75);g.cash=g.cash+60 else el('Господин Н.','Mr N.',d(-1274),n.home,45)end end}}}}end,
stranger=function()return{t={'0Jx','0Jx'},{x={'0Jy','0Jy'},
o=jz,start=function(n,a2)n.cid=a2 end,aim={'0Jz','0Jz'},done=function(g)return tP()and W().job~=nil end},{x={'0J+',
'0J+'},o={{{'0J-','0J-'},function(g,n)if not aA(g,10)then return false end;el('Мария с рынка','Maria from the market',d(-1280),n.cid,66);cD(g,12)end},
{{'0K1','0K1'},function(g,n)el('Мария с рынка','Maria from the market',d(-1280),n.cid,35)end},{{'0K2','0K2'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K3','0K3'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K4','0K4'},
o={{{'0K5','0K5'},function(g)g.traits.foreign=nil;cD(g,25)end}}}}end,sibling=function()return{t={'0K6','0K6'},{x={'0K7',
'0K7'},o=jz,start=function(n,a2)n.cid=jh(a2,2);n.cid2=jh(n.cid,3)end,aim={'0K8','0K8'},done=function(g,n)return ac(n.cid)end},
{x={'0K9','0K9'},o={{{'0KA','0KA'},function(g,n)if not aA(g,10)then return false end;n.cid=n.cid2 end},
{{'0KB','0KB'},function(g,n)g.energy=N(5,g.energy-35);fX(4);n.cid=n.cid2 end},{{'0KC','0KC'},function(g,n)n.cid=n.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1293))end
end}},aim={'0KE','0KE'},done=function(g,n)return ac(n.cid)end},{x={'0KF',
'0KF'},o={{{'0KG','0KG'},function(g,n)local Fh=el('Сестра Нина','Sister Nina',d(-1297),n.cid,90);cD(g,35)
Db(n.cid,Fh)a.note(d(-1298))end},{{'0KJ','0KJ'},function(g,n)el('Сестра Нина','Sister Nina',d(-1297),n.cid,85);cD(g,25);g.cash=g.cash+25 end}}}}end,
}local vt,vu
local function ze(z)if z~=vt then
vt,vu=z,vb[z]and vb[z]()end
return vu
end
local function ck(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
ct.sums=ck
local function cV(y)local n=a.st.story or{}local b=a.st.towns[n.cid or 0]local F=G(y):gsub('{c}',b and w.name(b)or'?'):gsub('{n}',tostring(n.n or''))F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return ck(F)end
function ct.def()local n=a.st.story;return n and ze(n.id)end
function ct.chapter()local v=ct.def();return v and v[a.st.story.ch]end
function ct.originTitle()local D=jA[a.st.hero.origin or 0];return D and G(D.t)end
function ct.start(z,a2)local ec=ze(z)if not ec then a.st.story=nil;return end
local n={id=z,ch=1,day=a.st.day,wk=0,pend=true}
a.st.story=n
if ec[1].start then ec[1].start(n,a2)end
end
function ct.check()local n,c=a.st and a.st.story,a.st and a.st.hero
if not n or not c or c.dead or n.ended or n.off or n.pend then return false end
local o=ct.chapter()if not o or not o.done or not o.done(g,n)then return false end
n.ch=n.ch+1;n.pend=true
return true
end
function ct.tick()local n=a.st and a.st.story
if not n or not a.st.hero or a.st.hero.dead then return end
ct.check()local ax=s.stack[#s.stack]if n.pend and not n.off and ax and not s.bare[ax[1]]and ax[1]~='story'then s.go('story')end
end
function ct.choose(f)local n,o=a.st.story,ct.chapter()if not n or not n.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,n)==false then return false end
a.Self.touch()n.pend=false
n.day,n.wk,n.localSh,n.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,ct.def().t,D[1])if not o.done then
n.ended=true
a.news({'0KK','0KK'},0,ct.def().t)end
return true
end
function ct.aimText()local n,o=a.st.story,ct.chapter()
if not n or not o then return nil end
if n.ended then return d(-1301)end
if n.pend then return d(-1302)end
local i=o.aim and cV(o.aim)or''if o.weeks then i=i..' · '..m1(n)..'/'..o.weeks*6 ..d(-1303)end
if o.days then i=i..' · '..(o.here and(n.localDays or 0)or a.st.day-n.day)..'/'..o.days..d(-1304)end
return i
end
function ct.traitLines(c)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if c.traits and c.traits[f]and jD[f]then F[#F+1]={G(jD[f][1]),G(jD[f][2])}end
end
local c0=a.BodyParts
if c0 and c.body then
for C,O in ipairs(c0.lines(c))do if O[3]then F[#F+1]={O[1],O[2]}end end
local cn=c0.closed(c)if cn~=''then F[#F+1]={d(-1305),cn}end
end
local aQ=a.Self
if aQ and a.st.hero==c then
local b=a.Hero.town()local a1={}for C,g in ipairs(aQ.regardParts(b))do a1[#a1+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1306),aQ.meetWord(aQ.regard(b))),#a1>0 and d(-1307)..table.concat(a1,', ')..'.'or d(-1308)}
local K,k=0,{}for C,i in ipairs(aQ.assets(c))do K=K+i[2];k[i[1]]=(k[i[1]]or 0)+1 end
local bG,j={},0
for f_ in d(-1309):gmatch('[^|]+')do
j=j+1
local o=k[({'home','house','plot','biz','car','paper'})[j]]
if o then bG[#bG+1]=o>1 and f_..' '..o or f_ end
end
F[#F+1]={a.F(d(-1310),a.money(K)),(#bG>0 and a.cap(table.concat(bG,', '))..'. 'or'')..d(-1311)}
local aM={}local FF=aQ.tags(c)local r,j=d(-1312),0
for f_ in r:gmatch('[^|]+')do
j=j+1
if FF[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[j]]then aM[#aM+1]=f_ end
end
if#aM>0 then F[#F+1]={d(-1313),a.cap(table.concat(aM,', '))..'.'}end
end
return F
end
function ct.pickTown(j)local D=jA[j]or jA[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
function ct.begin(j,av)local D=jA[j]or jA[1]local a2=ct.pickTown(j)local c=E.new(a2,av)c.origin,c.born=j,a2
if D.foreign then
c.born=jh(a2,99)local bn=J.natOf(a.st.towns[a2])for z,b in ipairs(a.st.towns)do if J.natOf(b)~=bn then c.born=z;break end end
end
if D.go then
if c.cash%P>0 then a.pay('hero','world',c.cash%P,'story')end
D.go(g,a2)end
a.Self.touch()ct.start(D.story,a2)a.news({'0KY','0KY'},0,D.t,w.pair(a.st.towns[a2]))return c
end
function ct.repay()
local c=W()local K=L(c.debt or 0,c.cash,10*P)if K<=0 then return a.note(d(-1315))end
a.pay('hero','world',K,'debt')c.debt=c.debt-K
if c.debt<=0 then c.debt=nil;a.news({'0Ka','0Ka'},0)end
end
local U=a.Create
s.bare.origin,s.plain.origin=true,true
ar.origin=function()return{{'img',10,function(u)s.bold(16,12,d(-973),24);u:line(0,50,480,50);u:line(0,51,480,51)s.text(16,62,d(-1317),18)
local mN=7
local g1=(#jA+mN-1)//mN
U.opage=V(U.opage or 1,1,g1)local i=(U.opage-1)*mN+1
for f=i,L(#jA,i+mN-1)do
local D=jA[f]local m=92+(f-i)*80
local bm=U.origin==f
s.round(8,m,464,74);s.hit(8,m,464,74,function()U.origin=f end)
if bm then u:rect(11,m+3,458,68);u:rect(12,m+4,456,66);s.fill(18,m+14,10,10)end
s.bold(bm and 36 or 20,m+8,G(D.t),21)s.text(20,m+42,ck(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%g1+1 end)
s.mid(0,480,674,U.opage..' / '..g1,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%g1+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1318),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
ar.story=function()local n,o=a.st.story,ct.chapter()if not n or not n.pend or not o then return{{'h',d(-1319)},{'t',ct.aimText()or''}}end
local v=ct.def()local e={{'h',G(v.t)},{'s',d(-1320)..n.ch..d(-1321)..#v},{'gap',6},{'t',cV(o.x)},{'gap',10}}if n.id=='rebuild'and n.ch==2 then
local v=a.Civic.scales(a.st.towns[n.home])e[#e+1]={'s',a.F(d(-1322),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local ll
if n.id=='rebuild'and n.ch==2 then
local bo=W().cash-(f==3 and 5 or 15)*P
ll=bo>=0 and d(-1323)..' '..a.money(bo)or d(-1324)..' '..a.money(-bo)local b=a.st.towns[n.home]local I=({'clean','care','safe'})[f]
local by,qb=a.Civic.scales(b)[I],a.Civic.scales(b,({'water','clinic','patrol'})[f])[I]ll=by..' → '..qb..' · '..ll
end
e[#e+1]={'b',ck(G(D[1])),function()if ct.choose(f)then
a.save();s.back()if n.id=='rebuild'and n.ch==2 then s.go('local_history',n.home)end
end
end,ll}end
e[#e+1]={'gap',10}if n.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1325),function()n.off=true;n.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1326),function()n.off=true;s.back()end}
end
return e
end
ar.fate=function()local c=W()local n,o=a.st.story,ct.chapter()local e={{'h',d(-1327)},{'s',ct.originTitle()or''}}if n and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(ct.def().t)}e[#e+1]={'s',cV(o.x)}
if not n.pend then e[#e+1]={'note',d(-1328)..ct.aimText()}end
if n.off then
e[#e+1]={'b',d(-1329),function()n.off=false;if n.ch==1 and not n.pend and not n.wk then n.pend=true end;ct.tick()end}elseif not n.ended then
if n.pend then e[#e+1]={'b',d(-1330),s.link('story')}end
if n.cid and n.cid~=c.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1331),function()s.mapAt(a.st.towns[n.cid])end}
end
e[#e+1]={'b',d(-1332),function()n.off=true end}end
end
if c.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1333),a.money(c.debt)}e[#e+1]={'b',a.F(d(-1334),a.money(L(c.debt,10*P))),ct.repay,nil,c.cash<=0 and d(-1335)or nil}
end
for C,cT in ipairs(ct.traitLines(c))do
e[#e+1]={'gap',6};e[#e+1]={'t',cT[1]};e[#e+1]={'s',ck(cT[2])}end
if c.things then
for z,k in pairs(c.things)do if k and z<=17 then e[#e+1]={'r',d(-1336),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local a=Sim
local d,af,w,E,T,s,ap,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local ar=s.screens
local a7,L,N,V=math.floor,math.min,math.max,a.clamp
local P=40
local aO={}a.House=aO
local function ck(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local u6={{'b',{'0Kv','0Kv'},14,{'0Kw','0Kw'}},{'k',{'0Kx','0Kx'},20,{'0Ky','0Ky'}},
{'l',{'0Kz','0Kz'},18,{'0K+','0K+'}},{'o',{'00j','00j'},28,{'0K-','0K-'}},{'w',{'00T','00T'},48,{'0L0','0L0'}},
{'n',{'0L1','0L1'},30,{'0L2','0L2'}},{'g',{'0L3','0L3'},30,{'0L4','0L4'}},{'f',{'0L5','0L5'},36,{'0L6','0L6'}},
{'r',{'0L7','0L7'},26,{'0L8','0L8'}},{'d',{'0L9','0L9'},34,{'0LA','0LA'}},
{'s',{'0LB','0LB'},70,{'0LC','0LC'},true},{'p',{'0LD','0LD'},95,{'0LE','0LE'},true},
{'a',{'00e','00e'},36,{'0LF','0LF'},true,nil,true},{'c',{'0LG','0LG'},55,{'0LH','0LH'},true,1905,true},
}local ii={}for C,v in ipairs(u6)do ii[v[1]]=v end
local vj={{'s',{'0LI','0LI'},24,{'0LJ','0LJ'},nil,{'0LK','0LK'}},{'o',{'0LL','0LL'},30,{'0LM','0LM'},nil,{'0LN','0LN'}},
{'f',{'0LO','0LO'},22,{'0LP','0LP'},nil,{'0LQ','0LQ'}},{'y',{'0LR','0LR'},18,{'0LS','0LS'},1925,{'0LT','0LT'}},
}local u5={{'0LU','0LU'},{'0LV','0LV'},{'0LW','0LW'}}local oT={0,60,210}local kf={}for C,az in ipairs(vj)do kf[az[1]]=az end
local AD,rp,ro=12,5,5
local ih=a.data(204,0,44,"|hut:01|house:02|rows:03|tenement:04|block:05|farm:06|fishery:07|sawmill:08|mine:09|workshop:0A|factory:0B|plant:0C|market:0D|offices:0E|shop:0F|store:0G|tavern:0H|cafe:0I|restaurant:0J|inn:0K|bank:0L|bath:0M|church:0N|club:0O|cinema:0P|theatre:0Q|library:0R|stadium:0S|park:0T|school:0U|college:0V|university:0W|clinic:0X|hospital:0Y|pharmacy:0Z|townhall:0a|post:0b|police:0c|fire:0d|court:0e|paper:0f|station:0g|depot:0h|port:0i")local vp=a.data(248,0,26,"|A:01|T:02|U:03|J:04|H:05|I:06|K:07|N:08|F:09|O:0A|V:0B|Z:0C|B:0D|W:0E|M:0F|Y:0G|R:0H|X:0I|G:0J|Q:0K|S:0L|E:0M|L:0N|C:0O|D:0P|P:0Q")local oW=a.data(274,4,4,nil)local function jc(b,j)return b.id*1000+j end
local function fb(l)local k=0;for x=1,#l do k=k+#l[x]end;return k end
local function b5(l,cx)local k=0
for x=1,#l do local C,o=l[x]:gsub(cx,'');k=k+o end
return k
end
local function xv(l)return b5(l,'[rdsp]')end
local function cg(Z,cx)if cx=='p'then return a.year()>=1912 end
if cx=='w'then return a.year()>=1925 end
if cx=='g'then local f=af.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cx,1,true)~=nil
end
local function tG(Z,x,o)return tonumber((Z.ql and Z.ql[x]or''):sub(o,o))or 1 end
local function CA(Z)local k=0;for x=1,#Z.r do for o=1,#Z.r[x]do k=k+tG(Z,x,o)-1 end end;return k end
local function yp(cx)local v=ii[cx];return v and v[3]*P or 0 end
local ka,uT=14000,140
local uJ={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function CB(cx,f)if ii[cx]then return yp(cx)end
local h=cx:find('%u')and vp:get(cx)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cx,f)or 0
end
local function ea(bZ,f,eK)
local y=0
eK=eK or f.open and 35 or uJ[f.id]or 100
for x=1,#bZ do
for o in bZ[x]:gmatch('.')do y=y+ka*(x==1 and uT or 100)//100*eK//100+CB(o,f)end
end
return y
end
local function r5(cC)local y=0;for o in(cC or''):gmatch('.')do y=y+(kf[o]and kf[o][3]or 0)*P end;return y end
local vn={}function af.worth(f)local y=vn[f.id]if not y then local Q=ih:get(f.id);y=Q and ea(Q[1],f)+r5(Q[1].up)or false;vn[f.id]=y end
return y or nil
end
local uZ=setmetatable({},{__mode="k"})function w.loc(b)local Y=a.st and a.st.day or 0
local o=uZ[b]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(b)//60,70,170)*100)//100};uZ[b]=o end
return o[2]end
local function pb(y,b)local O=w.loc(b);return y//100*O+y%100*O//100 end
aO.byLoc=pb
function w.cost(b,f)return pb(af.cost(f),b)end
local function Ct(b,j,bM)return L(bM,2+a.hash(a.st.seed,jc(b,j),77)%4)end
function aO.drawn(f)return ih:index(f.id)~=nil end
local function jm(b,j)local f,g=w.at(b,j)local Q=ih:get(f.id)or ih:get('hut')local eO=Q[((f.v or 1)-1)%#Q+1]or Q[1]
local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=Ct(b,j,f.cap)}for x=1,#eO do Z.r[x]=eO[x]end
local aP=a.st.plans and a.st.plans[jc(b,j)]if aP and aP.k==Z.k then Z.r={};for x=1,#aP.r do Z.r[x]=aP.r[x]end end
local cU=a.year()for o in(eO.up or''):gmatch('.')do if kf[o]and(not kf[o][5]or cU>=kf[o][5])then Z.up=Z.up..o end end
return Z
end
local function dt(b,j)local hp=a.st.houses
local Z=hp and hp[jc(b,j)]if Z and Z.k==b.plots[j]&63 then return Z end
end
local function lP(b,j)return dt(b,j)or jm(b,j)end
local function hW(b,j)local ab=a.st.hero.home;return ab~=nil and ab.own==true and ab.town==b.id and ab.plot==j end
local function hP(b,j)local Z=dt(b,j)if not Z then
local f,g=w.at(b,j)Z=jm(b,j)if a.st.plans then a.st.plans[jc(b,j)]=nil end
local fT=f.cap==0 and a.Biz and a.Biz.cells(b,j)or''for o in fT:gmatch('.')do
local ax=Z.r[#Z.r]if#ax<rp and(#Z.r==1 or#ax<#Z.r[#Z.r-1])then Z.r[#Z.r]=ax..o
elseif#Z.r<ro then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not hW(b,j)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[jc(b,j)]=Z
end
Z.own=w.ownerOf(b.plots[j])==2 or nil
return Z
end
aO.ensure=hP
local function qA(b,j,k)local g=b.plots[j]local ay=w.numOf(g)if k==ay then return end
a.st.outside=a.st.outside+ay-k
b.plots[j]=g&~(255<<8)|k<<8
w.touch(b)end
local function dx(b,j,Z,cz,f)if f.cap>8 then return nil end
if w.condOf(b.plots[j])<3 then return 0 end
if Z.m==1 and not cz then return L(f.cap,Z.q or 3)end
return L(f.cap-(cz and 1 or 0),b5(Z.r,'r')+4*b5(Z.r,'d'))end
local function kR(b,j,Z,gV)if not w.isOpen(b,j)then return end
local f,g=w.at(b,j)local r=dx(b,j,Z,hW(b,j),f)if not r then return end
local k=w.numOf(g)if k>r or gV and k<r then qA(b,j,r)end
end
local function xw(b,Z,fD,i2)local m
if i2 then
m=fD*(cg(Z,'f')and 102 or 85)//100
else
local CJ=cg(Z,'f')and 120 or 100
local bD=w.pop(b)local K=(b5(Z.r,'r')*100+b5(Z.r,'d')*150)*CJ//100
+b5(Z.r,'s')*(bD<150 and 70 or bD<1500 and 110 or 140)+b5(Z.r,'p')*(cg(Z,'p')and 150 or 110)if K==0 then return 0 end
m=fD*K//(fb(Z.r)*100)if m>fD*5//4 then m=fD*5//4 end
end
return m
end
local function hS(b,j,cz)local f,g=w.at(b,j)
if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a0=w.condOf(g)if a0<3 then return 0 end
local Z=dt(b,j)local fD=(af.cost(f)+(Z and Z.inv or 0))//500
local y6=70+a0*3
local g0=w.numOf(g)if f.cap>8 then
local m=fD*g0//f.cap*y6//100
if cz then local k=fb((Z or jm(b,j)).r);m=m*(k-1)//k end
return m
end
Z=Z or jm(b,j)local r=dx(b,j,Z,cz,f)local m=xw(b,Z,fD,Z.m==1 and not cz)if r>0 then m=m*L(g0,r)//r end
return m*y6//100
end
aO.income=hS
local function pQ()
local q=a.st
local ab=q and q.hero and q.hero.home
if not(ab and ab.own)then return end
local b=q.towns[ab.town]if not w.isOpen(b,ab.plot)then return end
local f=w.at(b,ab.plot)if not f or f.cap==0 then return end
return lP(b,ab.plot),b,ab.plot
end
local kd={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}local vk={stove='s',garden='g',furn='f',power='p',pipes='w'}function aO.has(ai)local Z=pQ()
if not Z then return false end
if vk[ai]then return cg(Z,vk[ai])end
return kd[ai]~=nil and b5(Z.r,kd[ai])>0
end
local oc,Gn,ju,tO=w.price,w.fix,w.yield,w.rent
local function uk(b,j)local y=a.st.wall and a.st.wall[jc(b,j)]
return y and y//8==b.plots[j]&63 and y%8 or nil
end
aO.wallOf=uk
function aO.walls()return oW end
function aO.setWall(b,j,r)a.st.wall=a.st.wall or{};a.st.wall[jc(b,j)]=(b.plots[j]&63)*8+r end
function w.wear(b,j)local r=uk(b,j);return r and oW:get(r)[3]or 100 end
function aO.cost(b,f,bZ,r)return pb(ea(bZ,f,r and oW:get(r)[2])+(f.cap>0 and r5(((ih:get(f.id)or ih:get('hut'))[1]).up)or 0),b)end
function aO.plan(f)return(ih:get(f.id)or ih:get('hut'))[1]end
local function lU(b,j)local f=w.at(b,j)
local Z=dt(b,j)local r=uk(b,j)return pb(Z and ea(Z.r,f,r and oW:get(r)[2])+r5(Z.up)or af.cost(f),b)end
function w.price(b,j)local f,g=w.at(b,j)local y
if not f or w.condOf(g)==0 then y=oc(b,j)else
y=lU(b,j)//100*(30+w.condOf(g)*7)
if w.stageOf(g)==2 then y=y//5*3 end
y=y+w.land(b)end
local fv=w.spot(b,j)return y//100*fv+y%100*fv//100
end
function w.fix(b,j)return w.at(b,j)and lU(b,j)//25 or 0 end
function w.yield(b,j)local f,g=w.at(b,j)if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bD=w.pop(b)return w.price(b,j)//500*(bD<600 and 80 or bD<3000 and 100 or 125)//100
end
if f.cap==0 then
local m=ju(b,j)if m>0 then local Z,gx=pQ();if Z and gx==b and b5(Z.r,'f')>0 then m=m+m//20 end end
return m
end
if w.ownerOf(g)~=2 then return ju(b,j)end
return hS(b,j,false)end
function w.rent(b,f,j)local y=tO(b,f,j)local Z=j and dt(b,j)if Z and Z.inv>0 then y=y+y*#Z.up*3//100 end
return y
end
local function uw(f)return f.cap>0 and f.cap<=30 end
local function kM(b,j,K)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return false end
if w.ownerOf(b.plots[j])~=2 then a.note(d(-656));return false end
if w.condOf(b.plots[j])<4 then a.note(d(-1433));return false end
if c.cash<K then a.note(d(-1434)..a.money(K-c.cash)..'.');return false end
return true
end
local function x3(Z)return fb(Z.r)-xv(Z.r)end
local function E6(b,j,x,o,cx)local Z=hP(b,j)local f=w.at(b,j)
local aI,v=Z.r[x],ii[cx]local ay=aI and aI:sub(o,o)if not v or not ay or ay==''or ay==cx then return false end
if v[7]and not uw(f)then a.note(d(-1435));return false end
if v[6]and a.year()<v[6]then a.note(d(-1436)..v[6]..d(-1437));return false end
if v[5]and x>1 then a.note(d(-1438));return false end
local Dj,co=cx:find('[rdsp]')~=nil,ay:find('[rdsp]')~=nil
if Dj and not co and hW(b,j)and x3(Z)<=1 then a.note(d(-1439));return false end
local K=v[3]*P
if not kM(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=aI:sub(1,o-1)..cx..aI:sub(o+1)Z.inv=N(0,Z.inv+K-yp(ay))E.fx({mood=3})kR(b,j,Z)return true
end
local function pe(Z,f,x,ex)local l=Z.r
if not(uw(f)and fb(l)<AD or ex and fb(l)<rp*ro)then return false end
if x==#l+1 then return x<=ro end
return l[x]~=nil and#l[x]<(x==1 and rp or#l[x-1])end
local function rC(b,f,x)return ka*(x==1 and uT or 100)//100*(uJ[f.id]or 100)//100*w.loc(b)//100 end
local function vw(b,j,x)local f=w.at(b,j)local Z=hP(b,j)local K=rC(b,f,x)if not pe(Z,f,x,f.cap==0 and a.Biz and a.Biz.of(b,j))or not kM(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=(Z.r[x]or'')..'e'
Z.inv=Z.inv+K
a.note((x>1 and d(-1440)or d(-1441))..fb(Z.r)..'.')return true
end
local function th(b)return w.pop(b)>=600 end
local function zK(az,b)if az[1]=='s'then return not th(b)and d(-1442)or a.year()>=1950 and d(-1443)or a.T(az[2])end
return a.T(az[2])end
local function E5(b,j,x,o,p)local Z=hP(b,j)local f=w.at(b,j)
local v=ii[Z.r[x]:sub(o,o)]local by=tG(Z,x,o)if not v or p<=by then return false end
if p==3 and(f.id=='hut'or aO.wallOf(b,j)==1)then a.note(d(-1444));return false end
local K=v[3]*P*(oT[p]-oT[by])//100
if not kM(b,j,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.ql=Z.ql or{}local aI=Z.ql[x]or''while#aI<#Z.r[x]do aI=aI..'1'end
Z.ql[x]=aI:sub(1,o-1)..p..aI:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
local function B_(b,j,cx)
local az=kf[cx]local Z=hP(b,j)if cg(Z,cx)then return false end
if az[5]and a.year()<az[5]then a.note(d(-1436)..az[5]..d(-1437));return false end
if not kM(b,j,az[3]*P)then return false end
a.pay('hero',{b.id,'biz'},az[3]*P,'build')Z.up=Z.up..cx
Z.inv=Z.inv+az[3]*P
E.fx({mood=8})a.note(zK(az,b)..d(-1445))return true
end
local function Cs(b,j)local q,c=a.st,a.st.hero
local Z=lP(b,j)if not(hW(b,j)and c.town==b.id and b5(Z.r,'w')>0)then return false end
if c.did.bench==q.day then a.note(d(-1446));return false end
local gK=E.tire(15)if c.energy<gK+5 then a.note(d(-1447));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+c.skill//4+a.rnd(8)if b.folk<K then a.note(d(-1448));return false end
q.min=q.min+180
c.energy=c.energy-gK
c.did.bench=q.day
a.pay({b.id,'folk'},'hero',K,'wages')c.bench=(c.bench or 0)+1
local wY=c.bench%4==0 and c.skill<60
if wY then c.skill=c.skill+1 end
a.note(d(-1449)..a.money(K)..(wY and d(-1450)or''))
return true
end
local function FW(b,j)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if not w.isOpen(b,j)then a.note(d(-1451));return end
local Z=hP(b,j)if hW(b,j)then return end
if x3(Z)==0 then a.note(d(-1452));return end
Z.m=0
c.home={town=b.id,plot=j,own=true}
kR(b,j,Z)a.note(d(-662))end
local function zM(b,j,bN)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if w.condOf(b.plots[j])<3 or not w.isOpen(b,j)then a.note(d(-1453));return end
local Z=hP(b,j)local cz=hW(b,j)if cz then c.home=nil end
Z.m=bN
kR(b,j,Z)a.note(cz and d(-1454)or bN==1 and d(-1455)or d(-1456))
end
local function ek(z,a4)local i=T.by[z]if not i then return end
local fa=i.run
i.run=function(c,b,j,h)local bj=(z=='sell_home'or z=='move_in')and(z=='sell_home'and c.home.plot or h or(T.ownHome(b)))or h
local F=fa(c,b,j,h)a4(b,bj)return F
end
end
local function rV(b,j)local f=w.at(b,j);if f and f.cap>0 then local Z=hP(b,j);if hW(b,j)then Z.m=0;kR(b,j,Z)end end end
local function y4(b,j)local Z=dt(b,j);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[jc(b,j)]=nil end end end
ek('buy',rV);ek('buy_home',rV);ek('move_in',rV)ek('sell',y4);ek('sell_home',y4)local function b2()local hp,Q=a.st.houses,{}if hp then for I in pairs(hp)do Q[#Q+1]=I end end
table.sort(Q)return Q
end
local function an(t)a.Self.apply(t,{why='tired',from='world'})end
if am then
am.def('house_lodger',{t={'0Mn','0Mn'},x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function()an({mood=20,fame=2});return d(-1460)end},{function()return ck(d(-1461))end,function()
local b=E.town()if b.folk>=6*P then a.pay({b.id,'folk'},'hero',6*P,'profit')end
an({mood=4});return d(-1462)end},{{'0Mt','0Mt'},function()an({mood=-4});return d(-1464)end}}})
end
a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local gm=q.day//7
local gx=q.towns[c.town]for j=1,#gx.plots do
local g=gx.plots[j]if g>>16&3==2 and g>>6&3==0 and af.list[g&63]and af.list[g&63].cap>0 and not dt(gx,j)then hP(gx,j)end
end
local lx=0
for C,I in ipairs(b2())do
local Z=q.houses[I]local b,j=q.towns[I//1000],I%1000
local g=b and b.plots[j]or 0
local aP=g>>16&3==2
local hU=af.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aP and Z.inv==0 or not aP and hU and hU.cap==0 then q.houses[I]=nil
elseif hU and hU.cap==0 then
elseif not aP then Z.own=nil
else
Z.own=true
lx=lx+1
local f=w.at(b,j)local cz=hW(b,j)if cz and Z.m~=0 then Z.m=0 end
local a0=w.condOf(g)local r=w.isOpen(b,j)and dx(b,j,Z,cz,f)if r then
local k=w.numOf(g)
if a0<3 and k>0 then
qA(b,j,0)a.news({'0Mv','0Mv'},0,w.pair(b))elseif k>r then qA(b,j,r)elseif k<r then
local o=w.scan(b)local aV=35+a0*5+(cg(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gm,I,78)%100<aV then
qA(b,j,r)a.news({'0Mw','0Mw'},0,w.pair(b))end
end
if Z.m~=1 and w.numOf(b.plots[j])>0 then
Z.w=(Z.w or 0)+(b5(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a0>1 then
b.plots[j]=w.setCond(b.plots[j],a0-1);w.touch(b)a.news({'0Mx','0Mx'},0,w.pair(b),a0-1)
end
end
end
end
if cz then
local m=hS(b,j,true)if m>0 and b.folk>=m then
a.pay({b.id,'folk'},'hero',m,'profit')a.news({'0My','0My'},0,a.money(m))end
end
if gm%4==0 and lx>1 then
local iG=L(c.cash,4*P)
if iG>0 then a.pay('hero',{b.id,'gov'},iG,'tax')end
end
end
end
local Z,b=pQ()if Z and b.id==c.town then
local A=a.month()local yX=b5(Z.r,'o')if yX>0 and c.skill<70 then c.skill=L(70,c.skill+L(2,yX))end
local w4=(b5(Z.r,'g')>0 and 1 or 0)+(cg(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(cg(Z,'w')and 2 or 0)+(cg(Z,'y')and 1 or 0)
if w4>0 then E.fx({health=w4})end
if cg(Z,'g')and A>=5 and A<=10 and c.stock<12 then c.stock=c.stock+2 end
end
end)a.on('night',function(cZ)local c=a.st.hero
if cZ~='home'or not c or c.dead then return end
local Z,b=pQ()if not Z or b.id~=c.town then return end
local l=Z.r
if b5(l,'b')==0 and c.energy>85 then c.energy=85 end
local c6=(b5(l,'l')>0 and 2 or 0)+(cg(Z,'p')and 2 or 0)+(cg(Z,'o')and 1 or 0)+math.min(3,CA(Z)//2)+(b5(l,'g')>0 and 1 or 0)+(b5(l,'a')>0 and 3 or 0)-(b5(l,'p')>0 and 2 or 0)if c6~=0 then E.fx({mood=c6})end
if b5(l,'k')>0 then E.fx({food=5})end
if b5(l,'a')>0 or cg(Z,'w')then c.clean=100 end
end)local ae,eq=ap.path,ap.mark
local function bi(h,m,r,c)ae({h,m,h+r,m,h+r,m+c,h,m+c,h,m});eq({h,m,h+r,m,h+r,m+c,h,m+c})end
local function cd(h,m,r,c)
local g,bX={},false
if r>=c then for f=0,c-1 do local i,e=h,h+r-1;if bX then i,e=e,i end;bX=not bX;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
else for f=0,r-1 do local i,e=m,m+c-1;if bX then i,e=e,i end;bX=not bX;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ae(g);eq({h,m,h+r-1,m,h+r-1,m+c-1,h,m+c-1})end
local function gi(h,m,r,c,b6)ap.hatch(h,m,h+r,m,h+r,m+c,h,m+c,b6 or 3)end
local function bZ(h,m,r,c,b6)ap.hatch(h,m,h,m+c,h+r,m+c,h+r,m,b6 or 3)end
local function hh(h,m,l)local g,bX={},false
for f=-l,l do local p=a7((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if bX then i,e=e,i end;bX=not bX;g[#g+1]=i;g[#g+1]=m+f;g[#g+1]=e;g[#g+1]=m+f end
ae(g);eq({h-l,m-l,h+l,m-l,h+l,m+l,h-l,m+l})end
local function d4(h,m,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=m+l*math.sin(i)end;ae(g)end
local function bz(h,u,y_)hh(h,u-(y_ and 15 or 20),2)if y_ then cd(h-2,u-12,5,7);ae({h+2,u-6,h+7,u-6,h+7,u,h+8,u,h+8,u-7,h+2,u-7})else cd(h-2,u-17,5,9);ae({h-2,u-8,h-2,u,h-1,u,h-1,u-8,h+2,u-8,h+2,u,h+1,u,h+1,u-8})end
end
local function jl(h,m,r,c)ae({h+2,m+c-3,h+r*0.4,m+4,h+r*0.6,m+c-5,h+r*0.75,m+5,h+r-2,m+c-3});bi(h,m,r,c)end
local function q0(h,m,r,c)ae({h+r/2,m,h+r/2,m+c,h+r/2,m+c*0.4,h,m+c*0.4,h+r,m+c*0.4})ae({h+1,m,h+4,m+c*0.5,h+1,m+c,h+2,m,h+1,m+c});ae({h+r-1,m,h+r-4,m+c*0.5,h+r-1,m+c,h+r-2,m,h+r-1,m+c})bi(h,m,r,c);ae({h-2,m+c+1,h+r+2,m+c+1})end
local function p_(h,m,k)ae({h,m,h,m+k,h-5,m+k+5,h+5,m+k+5,h,m+k,h-3,m+k+4,h+3,m+k+4})end
local cU=1900
local b7={}function b7.b(h,r,b,u,n)local e=L(r-4,46)cd(h+2,u-20,3,20);bi(h+5,u-15,9,5);gi(h+15,u-14,e-18,8,3);bi(h+5,u-14,e-6,9);cd(h+e-2,u-12,2,12);ae({h+5,u-4,h+e-2,u-4})
if r>58 then bi(h+r-12,u-11,10,11);ae({h+r-7,u-11,h+r-7,u-16,h+r-11,u-16,h+r-9,u-22,h+r-5,u-22,h+r-3,u-16,h+r-7,u-16})end
q0(h+a7(r/2)-7,b+6,15,17)end
function b7.k(h,r,b,u,n,p7)ae({h+9,u-27,h+7,u-31,h+10,u-34,h+8,u-38})cd(h+6,u-25,9,4);bi(h+2,u-20,17,20);cd(h+6,u-12,9,7);ae({h+4,u-16,h+17,u-16})
if p7 and r>50 then bi(h+21,u-33,13,33);ae({h+21,u-22,h+34,u-22});cd(h+23,u-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ae({p,u,p,u-13,p-2,u-13,h+r-3,u-13,h+r-3,u-14,p-2,u-14,p-2,u-13});ae({h+r-6,u-13,h+r-6,u});d4(p+7,u-17,2);bi(p+13,u-19,4,5)end
local m=b+15
for f=0,2 do bi(h+r-8-f*7,m-6-f%2*2,4,6+f%2*2)end
ae({h+r-26,m,h+r-2,m,h+r-2,m+1,h+r-26,m+1})end
function b7.l(h,r,b,u,n)if r>60 then
if cU>=1955 then bi(h+r-17,u-20,15,12);bi(h+r-15,u-18,9,8);ae({h+r-10,u-20,h+r-14,u-28,h+r-10,u-20,h+r-5,u-27})else bi(h+r-16,u-20,14,12);bZ(h+r-14,u-18,10,8,2)end
ae({h+r-15,u-8,h+r-15,u,h+r-15,u-8,h+r-4,u-8,h+r-4,u})end
bz(h+16,u-2,true)local e=L(r-8,42)bi(h+2,u-14,5,12);bi(h+e-2,u-14,5,12);bi(h+7,u-9,e-9,6);gi(h+8,u-19,e-11,9,5);bi(h+7,u-20,e-9,12)ae({h+4,u-2,h+4,u});ae({h+e,u-2,h+e,u})
jl(h+a7(r/2)-10,b+8,20,13)end
function b7.o(h,r,b,u,n)local e=r>52 and r-22 or r-4
if r>52 then bz(h+r-11,u-1,true);bi(h+r-17,u-10,12,9);ae({h+r-18,u-10,h+r-18,u-22,h+r-15,u-22,h+r-15,u-10})end
local k=N(3,a7((u-b-10)/13))for f=0,k-1 do
local m=u-2-f*13
local g,bX,p={},false,h+4
while p<h+e-2 do
local c=7+(p*7+f*5+n)%4
if(p+f)%11~=0 then for B=0,1 do local i,t=m,m-c;if bX then i,t=t,i end;bX=not bX;g[#g+1]=p+B;g[#g+1]=i;g[#g+1]=p+B;g[#g+1]=t end end
p=p+3
end
if#g>=4 then ae(g)end
ae({h+2,m+1,h+e,m+1})end
ae({h+2,u,h+2,u-k*13,h+e,u-k*13,h+e,u,h+e-1,u,h+e-1,u-k*13})end
function b7.w(h,r,b,u,n)local e=L(r-4,48)cd(h+8,u-22,10,5);ae({h+13,u-22,h+13,u-27,h+9,u-27,h+17,u-27});bi(h+e-16,u-23,11,6)cd(h+2,u-17,e,3);cd(h+5,u-14,3,14);cd(h+e-4,u-14,3,14);ae({h+8,u-5,h+e-4,u-5})
local m=b+10
ae({h+6,m,h+20,m+4,h+20,m+9,h+18,m+7,h+16,m+8,h+14,m+6,h+12,m+7,h+10,m+5,h+8,m+5,h+6,m})cd(h+25,m,8,4);ae({h+28,m+4,h+28,m+14,h+29,m+14,h+29,m+4});ae({h+38,m,h+38,m+8,h+36,m+13,h+40,m+13,h+39,m+8,h+39,m})end
function b7.n(h,r,b,u,n)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ae({p,u-4,p,u-20})end
ae({h+2,u-20,h+3+e,u-20,h+3+e,u,h+3+e,u-4,h+2,u-4,h+2,u,h+2,u-20});cd(h+5,u-9,e-4,4)bi(h+r-9,u-7,7,7);bi(h+r-8,u-14,6,6);hh(h+r-14,u-3,3)local o=h+a7(e/2)ae({o,b,o,b+8,o-12,b+10,o-12,b+15,o-14,b+18,o-10,b+18,o-12,b+15,o-12,b+10,o,b+8,o,b+17,o-2,b+20,o+2,b+20,o,b+17,o,b+8,o+12,b+10,o+12,b+15,o+10,b+18,o+14,b+18,o+12,b+15})
end
function b7.g(h,r,b,u,n)local o=h+13
ae({o,b,o,b+12});bi(o-6,b+12,12,26);gi(o,b+13,6,24,2);bz(h+29,u)if r>46 then local p=h+r-13;cd(p-2,u-6,3,6);cd(p+8,u-6,3,6);ae({p,u-3,p+9,u-3})end
ae({h+r-12,b+8,h+r-12,u-12,h+r-4,u-12,h+r-4,b+8,h+r-4,b+14,h+r-12,b+14,h+r-12,b+20,h+r-4,b+20,h+r-4,b+26,h+r-12,b+26})
end
function b7.f(h,r,b,u,n)local e=L(r-6,44)bz(h+12,u-1,true);bi(h+23,u-22,12,6);ae({h+25,u-22,h+25,u-28,h+33,u-28,h+33,u-22})cd(h+16,u-16,e-14,3);bi(h+e-10,u-13,11,12);ae({h+e-10,u-7,h+e+1,u-7});ae({h+18,u-13,h+18,u})jl(h+a7(r/2)-13,b+7,26,15)
end
function b7.r(h,r,b,u,n)local e=L(r-14,36)cd(h+2,u-16,2,16);bi(h+4,u-13,7,4);bi(h+4,u-11,e-4,6);gi(h+12,u-11,e-13,5,4);ae({h+e,u-5,h+e,u})bi(h+r-11,u-9,10,9);ae({h+r-8,u-9,h+r-8,u-12,h+r-4,u-12,h+r-4,u-9})if n%2==0 then bz(h+r-6,u-10)end
q0(h+a7(r/2)-8,b+6,15,16)end
function b7.d(h,r,b,u,n)local k=r>62 and 2 or 1
local e=k==2 and a7((r-8)/2)or L(r-4,46)for f=0,k-1 do
local p=h+2+f*(e+4)for B=0,1 do
local m=u-6-B*20
bi(p+3,m-7,7,4);bi(p+2,m-4,e-4,5)if(n+f+B)%3~=0 then hh(p+8,m-8,2);gi(p+12,m-9,e-17,6,2);ae({p+11,m-4,p+12,m-9,p+e-5,m-8,p+e-3,m-4})end
end
cd(p,u-36,2,36);cd(p+e-2,u-36,2,36)end
end
function b7.s(h,r,b,u,n)local e=L(r-6,40)bz(h+e-8,u-10);bi(h+8,u-24,10,3);ae({h+13,u-21,h+13,u-17})cd(h+3,u-17,e,2);bZ(h+4,u-14,e-2,14,5);bi(h+4,u-15,e-2,15)for f=0,1 do
local m=b+13+f*12
for p=0,a7((r-8)/8)-1 do local c=4+(p*3+f+n)%4;if(p+f)%3==0 then cd(h+4+p*8,m-c,5,c)else bi(h+4+p*8,m-c,5,c)end end
ae({h+2,m,h+r-3,m,h+r-3,m+1,h+2,m+1})end
end
function b7.p(h,r,b,u,n)local o=h+16
d4(o,u-22,10);d4(o,u-22,4);for f=0,3 do local i=f*math.pi/4;ae({o-10*math.cos(i),u-22-10*math.sin(i),o+10*math.cos(i),u-22+10*math.sin(i)})end
ae({o-4,u-32,h+r-14,b+9,h+r-12,b+13,o+8,u-14});d4(h+r-12,b+10,4)bi(h+4,u-12,24,12);gi(h+5,u-11,22,10,3)if r>42 then bz(h+r-12,u)end
if r>60 then bi(h+r-32,u-8,9,8);bi(h+r-30,u-15,8,7)end
end
function b7.a(h,r,b,u,n)ae({h+9,u-25,h+9,b});ae({h+11,u-25,h+11,b})
for f=0,2 do hh(h+6+f*4,u-24-f%2*2,2)end
cd(h+5,u-11,9,6);bi(h+2,u-21,16,21)for f=0,2 do local p=h+22+f*7;ae({p,u-32,p+3,u-36,p,u-40,p+3,u-44,p,u-48})end
local e=L(r-24,44)local p=h+r-e
bz(p+e-12,u-23,true)cd(p+a7(e/2),u-23,e-a7(e/2),3);cd(p,u-11,e,3)
ae({p+e-2,u-20,p+e-2,u});ae({p+a7(e/2)+1,u-20,p+a7(e/2)+1,u-11});ae({p+2,u-8,p+2,u})if r>52 then bi(p+5,u-18,9,7);ae({p+5,u-15,p+14,u-15});ae({p+9,u-18,p+6,u-25,p+9,u-18,p+9,u-27,p+9,u-18,p+13,u-25})end
end
function b7.c(h,r,b,u,n)local e=L(r-4,66)
local i=h+2
hh(i+a7(e*0.22),u-5,5);hh(i+a7(e*0.78),u-5,5)ae({i+e*0.34,u-17,i+e*0.4,u-25,i+e*0.68,u-25,i+e*0.76,u-17});ae({i+e*0.54,u-25,i+e*0.54,u-8})cd(i+e-3,u-14,3,3);ae({i+e*0.46,u-13,i+e*0.5,u-13})ae({i,u-7,i,u-15,i+4,u-17,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7,i,u-7})
eq({i,u-7,i,u-16,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7})d4(h+8,b+11,6);d4(h+8,b+11,3)local m=b+16
for f=0,2 do bi(h+r-9-f*8,m-8,6,8)end
ae({h+r-28,m,h+r-2,m,h+r-2,m+1,h+r-28,m+1})end
function b7.A(h,r,b,u,n)
p_(h+a7(r/2),b,6)local e=a7(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bi(p,u-9,e,4);ae({p+1,u-5,p+1,u,p+1,u-5,p+e-1,u-5,p+e-1,u})if(n+f)%2==0 then bz(p+8,u-4,true)end
end
if r>60 then q0(h+4,b+6,12,18)end
end
function b7.T(h,r,b,u,n)local o=h+a7(r/2)
bi(o-14,u-14,28,14);gi(o-13,u-13,26,4,2)ae({o,u-16,o,u-36,o,u-30,o-6,u-30,o+6,u-30})for f=-1,1,2 do local p=o+f*11;cd(p-1,u-22,3,8);ae({p,u-23,p,u-27})end
ae({o-8,b+26,o-8,b+10,o-4,b+5,o+4,b+5,o+8,b+10,o+8,b+26,o-8,b+26})end
function b7.U(h,r,b,u,n)
local o=h+a7(r/2)ae({o,b,o,b+6})ae({o-11,b+26,o-8,b+12,o-4,b+6,o+4,b+6,o+8,b+12,o+11,b+26,o-11,b+26});hh(o,b+29,2)ae({o+7,b+26,o+7,u-3,o+5,u,o+9,u})end
function b7.J(h,r,b,u,n)bi(h+4,b+6,L(38,r-10),18);ae({h+8,b+11,h+20,b+11,h+8,b+16,h+26,b+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then cd(p,u-12,18,3);ae({p+2,u-9,p+2,u,p+2,u-9,p+16,u-9,p+16,u});bz(p+9,u-1,true)end
end
end
function b7.H(h,r,b,u,n)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
cd(p,u-16,2,16);bi(p+2,u-11,28,5);ae({p+29,u-6,p+29,u})
if(n+f)%2==0 then hh(p+7,u-14,2);gi(p+10,u-15,18,4,2)end
end
ae({h+r-8,b+6,h+r-8,b+18,h+r-8,b+11,h+r-13,b+11,h+r-3,b+11})end
function b7.I(h,r,b,u,n)bi(h+4,u-14,32,4);ae({h+8,u-10,h+8,u,h+8,u-10,h+32,u-10,h+32,u});gi(h+8,u-18,22,4,2)
p_(h+20,b,9);if r>48 then bz(h+r-10,u)end
end
function b7.K(h,r,b,u,n)bi(h+3,u-9,24,5);if n%2==0 then bz(h+12,u-4,true)end
for p=h+r-30,h+r-4,5 do ae({p,b+2,p,u})end
ae({h+r-32,b+18,h+r-2,b+18})end
function b7.N(h,r,b,u,n)bz(h+14,u-12)
cd(h+2,u-16,r-4,3);bi(h+2,u-13,r-4,13)for p=h+6,h+26,5 do ae({p,u-16,p,u-34})end
ae({h+4,u-34,h+28,u-34})if r>50 then bz(h+r-12,u)end
end
function b7.F(h,r,b,u,n)for f=0,N(1,a7((r-6)/14))-1 do
for B=0,(n+f)%3 do local i,e=h+3+f*14,u-12-B*12;bi(i,e,12,12);ae({i,e,i+12,e+12})end
end
end
function b7.O(h,r,b,u,n)local o=h+a7(r/2)bi(o-16,u-34,32,34);bi(o-13,u-31,26,28);d4(o,u-17,7);ae({o-7,u-17,o+7,u-17,o,u-17,o,u-24,o,u-10})end
function b7.V(h,r,b,u,n)cd(h,b,r,4);cd(h,u-8,r,3)ae({h+2,b+4,h+12,u-11,h+2,u-11});ae({h+r-2,b+4,h+r-12,u-11,h+r-2,u-11})
bz(h+a7(r/2),u-8)end
function b7.Z(h,r,b,u,n)cd(h+3,u-15,r-8,3);ae({h+5,u-12,h+5,u,h+5,u-12,h+r-7,u-12,h+r-7,u})for f=0,2 do local p=h+9+f*10;ae({p,u-15,p-4,u-20,p-1,u-24,p-1,u-29,p+1,u-29,p+1,u-24,p+4,u-20,p,u-15})end
for f=0,3 do bi(h+6+f*8,b+8,5,7)end
ae({h+4,b+15,h+40,b+15})end
function b7.B(h,r,b,u,n)bi(h+4,u-28,26,28);d4(h+17,u-19,4);cd(h+8,u-8,18,5)ae({h+24,u-28,h+24,b+6,h+r-4,b+6})if r>46 then bz(h+r-10,u)end
end
function b7.W(h,r,b,u,n)for f=0,1 do local i=h+3+f*14;bi(i,u-10,12,10);ae({i+2,u-7,i+10,u-7})end
bi(h+10,u-20,12,10)if r>54 then local p=h+r-28;bi(p,u-16,20,9);ae({p+2,u-7,p+2,u,p+2,u-7,p+17,u-7,p+17,u});bi(p+18,u-20,7,6)end
end
function b7.M(h,r,b,u,n)bi(h+4,u-30,24,30);gi(h+9,u-16,14,8,2);ae({h+8,u-30,h+12,b+4,h+20,b+4,h+24,u-30})
ae({h+r-18,b,h+r-18,u-26});ae({h+r-26,u-26,h+r-10,u-26,h+r-13,u-18,h+r-23,u-18,h+r-26,u-26})if r>50 then bz(h+36,u)end
end
function b7.Y(h,r,b,u,n)cd(h+3,u-14,r-8,3);for p=h+6,h+r-8,9 do d4(p,u-9,3)end
for p=h+8,h+r-12,14 do bi(p,u-21,7,7)end
bz(h+r-10,u-14);ae({h+4,b+8,h+r-4,b+8});p_(h+a7(r/2),b+8,4)end
function b7.R(h,r,b,u,n)for p=h+4,h+r-18,14 do bi(p,u-12,11,7);ae({p+1,u-5,p+1,u,p+10,u-5,p+10,u});hh(p+5,u-14,2)end
bz(h+r-8,u);q0(h+a7(r/2)-7,b+6,14,15)end
function b7.X(h,r,b,u,n)
bi(h+4,u-10,26,4);ae({h+8,u-6,h+8,u,h+26,u-6,h+26,u})ae({h+17,u-10,h+17,b+6,h+10,b+6});bi(h+6,b+6,9,12)cd(h+r-18,u-30,3,30);bi(h+r-15,u-30,12,26);bz(h+r-8,u)end
function b7.G(h,r,b,u,n)for p=0,(r-8)//10 do
local i,ho=h+5+p*10,20+(n+p)%3*6
ae({i,u,i,u-ho});d4(i,u-ho-4,4);ae({i,u-ho//2,i+4,u-ho//2-4})end
bi(h+1,u-4,r-2,4)end
function b7.Q(h,r,b,u,n)local A=h+r//2
bi(A-28,u-14,56,14);bi(A-31,u-17,62,3);cd(A-3,u-46,7,32);bi(A-14,u-51,28,5)for p=-1,1,2 do ae({A,u-54,A+p*10,u-64,A+p*18,u-58,A+p*24,u-18})end
ae({A,u-54,A,u-68})end
function b7.S(h,r,b,u,n)local A=h+r//2
bi(A-14,u-28,28,28);bi(A-18,u-32,36,4)cd(A-4,u-58,9,24);hh(A,u-64,5);ae({A+4,u-54,A+16,u-70});ae({A-4,u-54,A-12,u-42})ae({A-3,u-34,A-3,u-38});ae({A+3,u-34,A+3,u-38})
end
function b7.E(h,r,b,u,n)gi(h+2,u-34,r-4,34,3)local g={h+2,u-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=u-42;g[#g+1]=h+14+p*12;g[#g+1]=u-34 end
ae(g)end
function b7.L(h,r,b,u,n)ap.tree(h+14,0,64,true)ae({h+r-12,u,h+r-12,u-60});ae({h+r-12,u-60,h+r-18,u-60});d4(h+r-19,u-56,4)
local A=h+r//2+4
cd(A-16,u-14,32,4);ae({A-14,u-10,A-14,u});ae({A+14,u-10,A+14,u})ae({A-16,u-14,A-16,u-26,A+16,u-26});bz(A-4,u-10,true)end
function b7.C(h,r,b,u,n)local i,e=h+2,h+r-2
local g={i,u-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=u-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=u-46 end
ae(g);ae({i,u-46,i+8,u-60,e-8,u-60,e,u-46});ae({i+2,u-46,i+2,u});ae({e-2,u-46,e-2,u})bi(i+5,u-18,e-i-10,18)for p=0,3 do hh(i+12+p*9,u-22,4)end
bz(e-12,u-18)end
function b7.D(h,r,b,u,n)local g={h+2,u}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=u-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=u-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=u
ae(g)for p=0,4 do hh(h+7+p*(r-4)//5,u-16-p*11,3)end
end
function b7.P(h,r,b,u,n)ae({h+2,u-2,h+r-2,u-2});ae({h+r//2,u,h+r//2,u-6})if n%2==0 then bi(h+4,u-30,12,28);ae({h+4,u-30,h+10,u-24,h+10,u-2})end
hh(h+r//2+n%7*2,u-7,4);bz(h+r//2-14+n%5*3,u-2)
end
function b7.e(h,r,b,u,n)ae({h+r-14,u,h+r-9,u-34,h+r-8,u-34,h+r-3,u,h+r-8,u-34,h+r-6,u-14,h+r-12,u-14,h+r-10,u-24,h+r-7,u-24,h+r-5,u-6,h+r-13,u-6})bi(h+8,u-8,9,8);ae({h+8,u-8,h+12,u-14,h+17,u-8})ae({h,b+8,h+8,b,h,b+4,h+4,b,h,b+12,h+12,b})
end
local c_,oS=430,136
local dV
local function xq(l)local lR=0
for x=1,#l do lR=N(lR,#l[x])end
local bh=L(90,330//lR)local g4=L(76,(c_-oS-62)//#l)return lR,bh,g4,240-lR*bh//2
end
local function mW(h,r,m,a0,ab)local h4=34
local i,e=h-9,h+r+9
local ix=L(a7(r/2)-4,34)if ab and a0>=3 then local g={};for p=0,3 do local a9,bp,l=h+r-18+p*8,m-h4-14-p*5,2+p;for f=0,5 do g[#g+1]=a9-l*math.cos(f*1.05);g[#g+1]=bp-l*math.sin(f*1.05)end end;ae(g)end
if ab then bi(h+r-27,m-h4-10,12,4);gi(h+r-21,m-h4-6,5,22,2);bi(h+r-25,m-h4-6,8,24)end
d4(h+a7(r/2),m-15,6);ae({h+a7(r/2)-6,m-15,h+a7(r/2)+6,m-15,h+a7(r/2),m-15,h+a7(r/2),m-21,h+a7(r/2),m-9});eq({h+a7(r/2)-7,m-22,h+a7(r/2)+7,m-22,h+a7(r/2)+7,m-8,h+a7(r/2)-7,m-8})for f=0,4 do
local bl=m-3-f*7
local O,kP=i+ix*(m-bl)/h4,e-ix*(m-bl)/h4
local g,p={O,bl},O+(f%2)*5
while p<kP-4 do g[#g+1]=p;g[#g+1]=bl;g[#g+1]=p;g[#g+1]=bl-4;g[#g+1]=p;g[#g+1]=bl;p=p+9 end
g[#g+1]=kP;g[#g+1]=bl
ae(g)end
cd(i-2,m-2,e-i+5,3)ae({i,m,i+ix,m-h4,e-ix,m-h4,e,m});ae({i+ix,m-h4-1,e-ix,m-h4-1})
eq({i,m,i+ix,m-h4,e-ix,m-h4,e,m})end
local function CC(h,r,m)cd(h-4,m-5,r+9,4)bi(h+r-30,m-22,18,17);ae({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})ae({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
local function k8(Z,f,a0,b,cb)local l=Z.r
local lR,bh,g4,d8=xq(l)cU=a.year()local aL=th(b)local p7=aL and cU>=1950
local yk,Ft,nR=cg(Z,'p'),cg(Z,'s'),cg(Z,'g')local cm=f.open
ap.lod=0
ap.begin(0,oS-4,479,c_+20,1,0,0,c_)
ap.at(0,0)for x=#l,1,-1 do
local aT=c_-(x-1)*g4
local bH=aT-g4
local k=#l[x]for o=1,k do
local d1=l[x]:sub(o,o)local h=d8+(o-1)*bh
local n=cb+x*5+o*3
if cm then;(b7[d1]or b7.e)(h+5,bh-9,bH+4,aT,n,p7)if o==1 then ae({h-4,aT,h-4,aT-16,h-1,aT-16,h-1,aT});ae({h-16,aT-10,h-4,aT-10})end
if o==k then ae({h+bh+1,aT,h+bh+1,aT-16,h+bh+4,aT-16,h+bh+4,aT});ae({h+bh+4,aT-10,h+bh+16,aT-10})end
elseif yk and d1~='n'and d1~='s'and d1~='o'then p_(h+bh//2+(d1=='l'and 24 or d1=='f'and 22 or 0),bH+4,3)end
if not cm then
if a0<5 then local p=h+8+n*7%(bh-24);ae({p,bH+4,p+5,bH+12,p+1,bH+18,p+7,bH+27,p+4,bH+34});ae({p+5,bH+12,p+11,bH+15})end
;(b7[d1]or b7[a.Biz and a.Biz.alias(d1)or'e']or b7.e)(h+5,bh-9,bH+4,aT-5,n,p7)if Ft and d1~='k'and d1~='p'and aL and bh>70 then gi(h+bh-17,aT-14,11,8,2);ae({h+bh-17,aT-14,h+bh-6,aT-14,h+bh-6,aT-6,h+bh-17,aT-6,h+bh-17,aT-14})end
local g={}
for p=0,(bh-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aT-4;g[#g+1]=i+3;g[#g+1]=aT-1;g[#g+1]=i+3;g[#g+1]=aT-4 end
ae(g)cd(h-(o==1 and 2 or 1),bH,o==1 and 5 or 3,g4)if o==k then cd(h+bh-2,bH,5,g4)end
cd(h-2,aT-1,bh+5,3)if x==#l or o>#l[x+1]then cd(h-2,bH-1,bh+5,4)end
end
eq({h,bH,h+bh,bH,h+bh,aT,h,aT})end
local x0=l[x+1]and#l[x+1]or 0
if x<#l and k>x0 then
local i,e=d8+x0*bh+4,d8+k*bh
local g={}for p=0,(e-i)//8 do
local y=i+p*8
local t=L(e,y+8)g[#g+1]=y;g[#g+1]=bH-2;g[#g+1]=y;g[#g+1]=bH-13;g[#g+1]=t;g[#g+1]=bH-13;g[#g+1]=y;g[#g+1]=bH-13
g[#g+1]=y;g[#g+1]=bH-11;g[#g+1]=t;g[#g+1]=bH-11;g[#g+1]=y;g[#g+1]=bH-11;g[#g+1]=y;g[#g+1]=bH-2
end
ae(g)end
end
local zy=c_-#l*g4
if cm then elseif f.id=='block'then CC(d8,#l[#l]*bh,zy)else mW(d8,#l[#l]*bh,zy,a0,f.cap>0)end
if nR then for p=0,11 do local h=70+p*31;ae({h,c_+14,h,c_+9,h-4,c_+6,h,c_+9,h+4,c_+6,h,c_+9,h,c_+5})end;ae({60,c_+15,420,c_+15})end
if nR then ap.tree(60,0,46);ap.tree(24,0,58)else ap.tree(30,0,60);ap.tree(54,0,40,true)end
ap.tree(452,0,64,true);ap.tree(430,0,44,true)if yk then ae({400,c_,400,c_-150,402,c_-150,402,c_,402,c_-142,390,c_-142,413,c_-142});ae({413,c_-142,440,c_-132,479,c_-136})end
local d5=oS+40
ae({30,d5,36,d5-8,46,d5-7,52,d5-14,64,d5-12,70,d5-6,80,d5-6,84,d5,30,d5});ae({396,d5-20,401,d5-24,406,d5-20,411,d5-24,416,d5-20});ae({424,d5-10,428,d5-13,432,d5-10,436,d5-13,440,d5-10})ae({0,c_+1,479,c_+1});ae({0,c_+2,479,c_+2})
ap.hatch(0,c_+4,479,c_+4,470,c_+18,-9,c_+18,9)local F=ap.tidy(16)ap.out={}return F
end
local function op(b,j,Z,a0)return table.concat({b.id,j,Z.k,a0<3 and 0 or a0<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),th(b)and 1 or 0},';')
end
local function wq(b,j,Z)local f,g=w.at(b,j)local a0=w.condOf(g)local I=op(b,j,Z,a0)if not(dV and dV.key==I)then
dV=nil
dV={key=I,out=k8(Z,f,a0,b,a.hash(a.st.seed,jc(b,j),79)%97)}end
return dV.out
end
function aO.forget()dV=nil end
local function nr(cx)if cx=='e'then return d(-1469),d(-1470)end
if ii[cx]then return a.T(ii[cx][2]),a.cap(a.T(ii[cx][4]))..'.'end
local h=cx:find('%u')and vp:get(cx)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cx)if e then return e[1],e[2]end
return'?',''end
local function ER(cx)return(nr(cx))end
local function zd(b,j,Z)local f,g=w.at(b,j)
if w.stageOf(g)==1 then return d(-1471)end
if w.stageOf(g)==2 then return d(-1472)end
local cz=hW(b,j)local m=hS(b,j,cz)if cz then return m>0 and d(-1473)..a.money(m)..d(-818)or d(-1474)end
if w.condOf(g)<3 then return d(-1475)end
if m>0 then return d(-1476)..a.money(m)..d(-1477)end
local r=dx(b,j,Z,false,f)if r and r>0 then return d(-1478)end
return d(-1479)end
local function z6(b,j,Z,bN)local f,g=w.at(b,j)local a0=w.condOf(g)if a0<3 then return 0 end
local fD=(af.cost(f)+Z.inv)//500
local m=xw(b,Z,fD,bN==1)return m*(70+a0*3)//100
end
local function sR()
local q,a3,fm=a.st,{},{}for C,b in ipairs(q.towns)do
for j=1,#b.plots do
if w.ownerOf(b.plots[j])==2 then
if not a3[b.id]then a3[b.id]={};fm[#fm+1]=b end
local O=a3[b.id];O[#O+1]=j
end
end
end
local ab=q.hero.home
if ab and ab.flat and not a3[ab.town]then a3[ab.town]={};fm[#fm+1]=q.towns[ab.town]end
return a3,fm
end
aO.holdings=sR
ar.estates=function(i)local q,c=a.st,a.st.hero
local a3,fm=sR()local e={{'h',d(-850)}}if#fm==0 then e[#e+1]={'t',d(-1480)};return e end
if not i and#fm>1 then
for C,b in ipairs(fm)do e[#e+1]={'b',w.name(b),function()s.go('estates',b.id)end,a.F(d(-1481),#a3[b.id]+(c.home and c.home.flat and c.home.town==b.id and 1 or 0))}end
return e
end
local b=q.towns[i or fm[1].id]e[#e+1]={'s',w.name(b)}
local ab=c.home
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',a.F(d(-996),ab.flat),s.link('home')}end
for C,j in ipairs(a3[b.id]or{})do
local f,g=w.at(b,j)local bn=c.town==b.id
if not f then
e[#e+1]={'b',d(-904),function()if bn then s.go('spot',j)else a.note(d(-1482))end end}
else
local cm=w.condOf(g)>0 and ih:index(f.id)e[#e+1]={'g',{a.T(f.name),function()if cm then if bn then hP(b,j)end;s.go('house',{t=b.id,i=j,own=true})elseif bn then s.go('spot',j)else a.note(d(-1483))end
end},{d(-1484),function()s.mapAt(b,j)end}}local I=a.Biz and a.Biz.of and a.Biz.of(b,j)if I then e[#e][4]={d(-1485),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and zd(b,j,lP(b,j))..'.'or w.condOf(g)==0 and d(-1486)
or a.F(d(-1487),w.condOf(g))}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0NG','0NG'},'estates',function()local C,fm=sR();return#fm>0 end}s.spotMore[#s.spotMore+1]=function(e,b,j)
local f,g=w.at(b,j)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1489),function()hP(b,j);s.go('house',{t=b.id,i=j,own=true})end}
else
e[#e+1]={'b',d(-1490),function()s.go('house',{t=b.id,i=j})end}end
end
local bq={}local function c3(u,h,m,r,c,ax,eQ,a4,bm)u:rect(h,m,r,c)if bm then u:rect(h+1,m+1,r-2,c-2);u:rect(h+2,m+2,r-4,c-4)end
s.bold(h+5,m+3,ax,s.width(ax,16)>r-10 and 13 or 16)
if eQ then s.text(h+5,m+22,eQ,14)end
if a4 then s.hit(h,m,r,c,a4)end
end
local function cS(n,m,k)for p,aD in ipairs(s.wrap(n,17,444))do if p<=k then s.text(16,m+(p-1)*21,aD,17)end end
end
local function ba(u,i)local q,c=a.st,a.st.hero
local b,j=q.towns[i.t],i.i
local f,g=w.at(b,j)if not f or not ih:index(f.id)or w.condOf(g)==0 then
s.bold(16,92,d(-1491),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=lP(b,j)local l=Z.r
local aP=w.ownerOf(g)==2
local ex=f.cap==0 and a.Biz and a.Biz.of(b,j)local aE=aP and c.town==b.id and(f.cap>0 or ex)local I=jc(b,j)if bq.key~=I then bq={key=I,f=1,c=1,up=i.own and aP and'own'or nil}end
bq.f=V(bq.f,1,#l);bq.c=V(bq.c,1,#l[bq.f])local gV=uw(f)or ex
local a0=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(b)..d(-1492)..a0..(f.open and d(-1493)or d(-1494))..fb(l)..(gV and(ex and d(-1495)or d(-1496))or''),16)
ap.show(u,wq(b,j,Z))local lR,bh,g4,d8=xq(l)for x=1,#l do
for o=1,#l[x]do
local h,m=d8+(o-1)*bh,c_-x*g4
if not bq.up and not bq.add and x==bq.f and o==bq.c then for p=3,5 do u:rect(h+p,m+p,bh-2*p,g4-2*p)end end
s.hit(h,m,bh,g4,function()bq.f,bq.c,bq.up,bq.add,bq.pick=x,o,nil,nil,false end)
end
end
if aE and gV then
for x=1,#l+1 do
if pe(Z,f,x,ex)then
local k=l[x]and#l[x]or 0
local h,m=d8+k*bh+(x==1 and 8 or bh//2-18),c_-x*g4+g4//2-18
if x==#l+1 then h,m=d8-46>4 and d8-46 or 6,N(oS,c_-#l*g4-38)elseif x==1 then h=L(438,h)end
s.paper(h,m,36,36);u:rect(h,m,36,36);u:rect(h+1,m+1,34,34);s.fill(h+9,m+16,18,4);s.fill(h+16,m+9,4,18)
s.hit(h,m,36,36,function()bq.add,bq.up,bq.pick=x,nil,false end)end
end
end
local ci=a.said
if f.cap==0 then
local x=bq.add
if x and aE and pe(Z,f,x,ex)then
s.bold(16,454,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1499)..x,20)
cS(d(-1500),481,2)s.btn(8,530,464,54,d(-1501)..a.money(rC(b,f,x)),function()
if vw(b,j,x)then bq.f,bq.c,bq.add=x,#lP(b,j).r[x],nil end
end,true)elseif bq.pick and aE then
local B=0
for C,D in ipairs(a.Biz.rooms(b,j)or{})do
local h,m=8+B%3*156,454+B//3*40
if m<650 then
c3(u,h,m,152,38,D[2],D[3],function()if D[4]()then
local mT=hP(b,j)
mT.r[bq.f]=mT.r[bq.f]:sub(1,bq.c-1)..D[1]..mT.r[bq.f]:sub(bq.c+1)aO.forget();bq.pick=false
end
end)B=B+1
end
end
c3(u,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)else
local cx=l[bq.f]:sub(bq.c,bq.c)local ai,at=nr(cx)
s.bold(16,454,ai..(#l>1 and d(-1502)..bq.f or''),20)cS(at,481,2)if cx=='e'and aE then s.btn(8,530,464,54,d(-1503),function()bq.pick=true end,true)elseif a.Hall then a.Hall.panel(b,j,f,g,530)end
end
if ci then cS(ci,656,2)end
return
end
if bq.pick and aE then
local B=0
for C,v in ipairs(u6)do
if gV or not v[7]then
local h,m=8+B%3*156,454+B//3*40
c3(u,h,m,152,38,a.T(v[2]),a.money(v[3]*P),function()if E6(b,j,bq.f,bq.c,v[1])then bq.pick=false end end,l[bq.f]:sub(bq.c,bq.c)==v[1])
B=B+1
end
end
c3(u,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)if ci then cS(ci,656,2)end
return
end
local Q={}for C,az in ipairs(vj)do
local bY=cg(Z,az[1])if bY or aP and not(az[5]and a.year()<az[5])then Q[#Q+1]=az end
end
local b6=aP and 464//(#Q+1)or 93
for k,az in ipairs(Q)do
local h=8+(k-1)*b6
local bY=cg(Z,az[1])c3(u,h,454,b6-3,40,a.T(az[6]),not bY and a.money(az[3]*P)or nil,function()bq.up,bq.add,bq.sell=az[1],nil,nil end,bq.up==az[1])if bY then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1504),14)end
end
if aP then c3(u,8+#Q*b6,454,b6-3,40,d(-1505),nil,function()bq.up,bq.add,bq.sell='own',nil,nil end,bq.up=='own')end
local m=502
local x=bq.add
if x and aE and pe(Z,f,x)then
s.bold(16,m,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1506)..x,20)
cS(d(-1507),m+27,2)s.btn(8,m+76,464,54,d(-1508)..a.money(rC(b,f,x)),function()
if vw(b,j,x)then bq.f,bq.c,bq.add=x,#lP(b,j).r[x],nil end
end,true)elseif bq.up=='own'and aP then
local cz,fP=hW(b,j),not aE and d(-930)or nil
s.bold(16,m,zd(b,j,Z),18)if f.cap<=8 then
local a3=z6(b,j,Z,2)
local function hD(a4)return function()if fP then a.note(fP)else a4()end end end
c3(u,8,m+24,152,40,d(-1509),nil,hD(function()FW(b,j)end),cz)c3(u,164,m+24,152,40,d(-1510),a.money(z6(b,j,Z,1))..d(-1511),hD(function()zM(b,j,1)end),not cz and Z.m==1)
c3(u,320,m+24,152,40,d(-1512),a3>0 and a.money(a3)..d(-1511)or d(-1513),hD(function()if a3>0 then zM(b,j,2)else a.note(d(-1514))end
end),not cz and Z.m~=1 and xv(Z.r)>0)else cS(a.F(d(-1515),w.numOf(g),f.cap),m+24,2)end
if cz then
local c=a.st.hero
c.staff=c.staff or{}for k,r in ipairs{{'c',d(-1516),60},{'m',d(-1517),50}}do
local aA=E.pay(b,1)*r[3]//100
c3(u,8+(k-1)*232,m+70,228,42,r[2],c.staff[r[1]]and d(-1518)..a.money(aA)..d(-1511)or d(-1519)..a.money(aA)..d(-1511),function()c.staff[r[1]]=not c.staff[r[1]]or nil;a.note(c.staff[r[1]]and d(-1520)or d(-1521))end,c.staff[r[1]])
end
end
local K=w.price(b,j)*4//5
if a.Hall.razing(b,j)then cS(a.F(d(-1522),b.rz[j][1]),m+116,2);return end
s.btn(8,m+118,112,48,d(-1523),function()if a0<10 then s.go('repair',{t=i.t,i=j})else a.note(d(-1524))end end)
s.btn(124,m+118,112,48,d(-1525),function()if a.Hall.canRaze(b,f,g,j)then s.go('hall_raze',{t=i.t,i=j})else a.note(d(-1526))end
end)s.btn(240,m+118,232,48,d(-1527)..a.money(K),function()
if fP then a.note(fP);return end
s.ask(d(-1528),a.money(K),d(-823),function()local ad,aj=T.run(T.by[cz and'sell_home'or'sell'],nil,not cz and j or nil)if ad then bq={};s.back()end
return not ad and aj or nil
end)end)
elseif bq.up then
local az=kf[bq.up]s.bold(16,m,zK(az,b),20)cS(a.cap(a.T(az[4]))..(az[5]and a.year()<az[5]and d(-1529)..az[5]..d(-1530)or'')..'.',m+27,2)if cg(Z,az[1])then s.text(16,m+90,d(-1531),18)
elseif aE then s.btn(8,m+76,464,54,d(-1532)..a.money(az[3]*P),function()B_(b,j,az[1])end,true)end
else
local M=l[bq.f]:sub(bq.c,bq.c)local v=ii[M]local p=tG(Z,bq.f,bq.c)s.bold(16,m,ER(M)..(v and', '..a.T(u5[p])or'')..(#l>1 and d(-1502)..bq.f or''),20)
if v and aE then
for k=1,3 do
c3(u,8+(k-1)*156,m+24,152,36,a.cap(a.T(u5[k])),k>p and a.money(v[3]*P*(oT[k]-oT[p])//100)or nil,function()E5(b,j,bq.f,bq.c,k)end,k==p)end
cS(a.cap(a.T(v[4]))..'.',m+62,1)m=m+10
else cS(v and a.cap(a.T(v[4]))..'.'or d(-1470),m+27,2)end
if aE then
local vK=M=='w'and hW(b,j)s.btn(8,m+76,vK and 228 or 464,54,v and d(-1533)or d(-1503),function()bq.pick=true end,true)if vK then s.btn(244,m+76,228,54,d(-1534),function()Cs(b,j)end)end
end
end
local hQ=bq.up=='own'and aP and 676 or 646
if ci then cS(ci,hQ-4,2)elseif not aP then s.text(16,hQ,d(-1535),16)elseif not aE then s.text(16,hQ,d(-1536),16)
else
local jb=hS(b,j,hW(b,j))local n=jb>0 and d(-1537)..a.money(jb)..d(-1538)or gV and d(-1539)or d(-1540)
s.text(16,hQ,n,16)end
end
ar.house=function(i)return{{'img',0,function(u)ba(u,i)end}}end
s.heavy.house=function()local i=s.stack[#s.stack][2]local q=a.st
local b=q and i and q.towns[i.t]if not b then return end
local f,g=w.at(b,i.i)if not f or not ih:index(f.id)or w.condOf(g)==0 then return end
local Z=lP(b,i.i)if dV and dV.key==op(b,i.i,Z,w.condOf(g))then return end
return function()wq(b,i.i,Z)end,d(-1541)end
a.on('begin',function()dV=nil;bq={}end)a.on('week',function()local q=a.st
local c=q and q.hero
if not c or c.dead then return end
local A=a.month()if c.dacha==a.year()and A>=6 and A<=8 then E.fx({mood=5,health=1})end
local x=c.staff
if not(x and(x.c or x.m))then return end
local ab=c.home
local b=ab and q.towns[ab.town]if not b or not ab.own then c.staff=nil;return a.note(d(-1542))end
for f,r in pairs{c=60,m=50}do
if x[f]then
local aA=E.pay(b,1)*r//100
if c.cash<aA then x[f]=nil;a.note(d(-1543))else a.pay('hero',{b.id,'folk'},aA,'staff')end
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
local ar=s.screens
local V,N,L=a.clamp,math.max,math.min
local cK={}a.Press=cK
local P=a.Story and a.Story.RATE or 40
local function G(y)return y and d(y[1],y[2])or''end
local function ck(n)return(n:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*P)end))end
local function dh()local q=a.st
local aS=q.press
if not aS then
aS={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aS
end
return aS
end
local function ez(k)local aS=dh()aS.rng=(aS.rng*16807+11)%100003
return 1+aS.rng//7%k
end
local uE=200
local iT=a.data(278,0,5,"|rub:01|name:02|far:03|months:04|papers:05")local function lT(f)return iT:get(f)end
local As='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function sz(at,h)if not h then return at end
return(at:gsub('{(%a)}',function(o)
local y=h[o]if not y then return nil end
local D={}for j,g in ipairs(y)do D[j]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jk,lz,lu={},nil,nil
local function sC()local q=a.st
if lz~=q then jk,lz={},q end
if not q or#jk==0 then return end
local Q=jk
jk={}local v=q.diary
if not v then v={};q.diary=v end
local bP,jj={},{}for j,g in ipairs(Q)do bP[j]=sz(a.newsText(g[1]),g[1].x)end
local co=a.ru
for j,g in ipairs(Q)do
local dm,ds=co and bP[j]or g[1],co and g[1]or bP[j]local cJ,wt=g[2],nil
if not cJ then
cJ=g[1][2]~=0 and'town'or'life'for h6,f_,DX in As:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bP[j]:find(f_,1,true)then cJ,wt=h6,DX~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cJ,dm,ds,wt}end
if#v>uE then
local F,zr,ft={},#v//3,#v-uE+20
for j=1,zr do if v[j][5]then ft=ft-1 end end
for j=1,#v do
if j<=zr and v[j][5]then
elseif ft>0 then ft=ft-1
else F[#F+1]=v[j]end
end
q.diary=F
end
end
function cK.line(t,dm)local f=dm and 3 or 4
local y=t[f]if type(y)=='table'then
local ad,n=false,nil
local bn=(a.ru and true or false)==(dm and true or false)if bn or a.bankMode=='line'then
local co=a.ru
a.ru=dm
ad,n=pcall(function()return sz(a.newsText(y),y.x)end)a.ru=co
end
y=ad and n or t[7-f]end
return type(y)=='string'and y or''end
a.on('load',function(q)
if q.build==a.ver then return end
for C,t in ipairs(q.diary or{})do
if type(t[3])=='table'then t[3]=type(t[4])=='string'and t[4]or''end
if type(t[4])=='table'then t[4]=t[3]end
end
end)a.on('begin',function()if lz~=a.st then jk,lz,lu={},nil,nil end end)
a.on('load',function()jk,lz,lu={},nil,nil end)a.on('beforeSave',sC)local D0=a.news
function a.news(bA,aL,...)local q=a.st
if not q then lu=nil;return end
local k=q.news
local ax=k and k[1]D0(bA,aL,...)local t=q.news and q.news[1]
if t and t~=ax and q.hero then
if lz~=q then jk,lz={},q end
jk[#jk+1]={t,lu or false}if#jk>=40 then pcall(sC)end
end
lu=nil
end
function cK.note(cJ,bA,aL,...)lu=cJ
a.news(bA,aL,...)end
local function cB(cJ,aL,FE,a1,h)
local wJ,ew={},{}for j,g in ipairs(FE)do ew[j]=g;wJ[j]='{'..j..'}'end
local n=table.concat(wJ,' ')if a1 and#a1>0 then
local F={}for C,g in ipairs(a1)do
if type(g)~='table'then F[#F+1]=g
elseif#ew<9 then ew[#ew+1]=g[1];F[#F+1]='{'..#ew..'}'..g[2]end
end
n=n..' ('..table.concat(F,', ')..')'end
local ax=a.st.news[1]lu=cJ
a.news({n,n},aL,table.unpack(ew))local t=a.st.news[1]if h and t and t~=ax then t.x=h end
local h9={}for j,i in ipairs(ew)do h9[j]=a.T(i)end
return sz(a.F(n,table.unpack(h9)),h)
end
cK.tell=cB
local function sH(z)local aq
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not aq or g.rel>aq.rel)then aq=g end end
return aq
end
local function rJ(an,b,a1)if not an then return a1 or{}end
local c=a.st.hero
a1=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=b,parts=a1,who=an.trust and sH(b.id)or nil,pay='luck'})
if an.craft and c.skill<40 then c.skill=c.skill+1;a1[#a1+1]={lT('name').skill,' +1'}end
if an.town then for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=V(g.rel+an.town,0,100)end end end
return a1
end
local function mH(f)local ei=a.W.NATIONS;return ei[(f+a.st.seed)%#ei+1]end
local function qg()local c=a.st.hero;return a.W.natOf(a.st.towns[c and c.town or 1])end
local function rn(k,aP)local fV=a.st.nn or 1
if fV<2 then return lT('far')[k%4+1]end
local f=k%(fV-1)+1
if f>=(aP or qg())then f=f+1 end
return mH(f)end
local function W()return a.st.hero end
local function xh(z)local B=W().job;return B and B.town==z and B or nil end
local function wA(c)c.ill={sev=1,days=0,len=4+ez(4)}end
local iL=a.data(283,0,17,"|panic:01|grid:02|motors:03|air:04|television:05|research:06|influx:07|revolt:08|epidemic:09|harvest:0A|strike:0B|building:0C|fair:0D|flood:0E|crisis:0F|boom:0G|war:0H")cK.KINDS=iL
cK.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local zX={'grid','motors','air','television','research','influx','revolt','panic'}function cK.wave(M)local t=a.Echo.era()if M=='grid'then return a.year()>=1880 and t.i<=3 end
if M=='motors'then return a.year()>=1900 and t.i<=4 end
if M=='air'then return t.i>=2 and t.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
local Ap={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rk={epidemic=10,flood=4}local Bd={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local Aq={harvest={150,125},war={125,125}}local uL={influx=4,crisis=3,war=4}local function i9(aY,z)if aY.town~=0 then return aY.town==z end
local b=a.st.towns[z]return not aY.nat or not b or a.W.natOf(b)==aY.nat
end
local function i0()local aS=a.st and a.st.press;return aS and aS.ev end
function cK.active(M,z)local O=i0()if not O then return end
for C,aY in ipairs(O)do if aY.k==M and i9(aY,z)then return aY end end
end
local function z0(aY)return aY.town==0 and mH(aY.nat or qg())or w.pair(a.st.towns[aY.town])end
function cK.spawn(M,z)local aS,f,c=dh(),iL:get(M),W()local aY={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aS.ev[#aS.ev+1]=aY
if f.o[1].sk or M=='influx'then
aS.waves=aS.waves or{}aS.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aS.war=a.st.day end
cK.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,z0(aY))if c and not c.dead and i9(aY,c.town)then
a.Bio.event(M)local B0=M=='fair'or M=='building'or M=='harvest'if B0 then
aS.shown=aS.shown or{}if am.waiting()>0 or c.jail or c.army or(aS.shown[M]or 0)>a.st.day then return aY end
aS.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and c.town or z})end
return aY
end
local function xZ(D,c,b)local o=D.fx and D.fx.cash
if D.sp=='site'then
if c.did.site==a.st.day then return d(-468)end
if b.gov<o*P then return d(-1667)end
o=nil
end
if D.need and c.energy<D.need then return d(-1668)end
if o and o<0 and c.cash<-o*P then return d(-226)end
end
local function x_(D,c,b,aY)local fv=D.sp
rJ(D.fx,b)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,k,a1=a.Check.roll(o,'wave'..D.sk..b.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(b.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(c,5)end
else a.Mind.change(c,8)end
return a.Check.say(l,k,a1)elseif fv=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fv=='welcome'then
local g=a.Memory.meet(b,20+ez(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and aY then aY.guard=true end
if D.ill then
if not c.ill and ez(100)<=D.ill then wA(c);return G(D.bad)end
return G(D.out)end
if fv=='site'then c.did.site=a.st.day
elseif fv=='flood'then if aY then aY.left=N(1,aY.left-3)end
elseif fv=='strike'then
local B=xh(b.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if ez(100)<=60 and(B.plus or 0)<9*P then
B.plus=(B.plus or 0)+3*P
return ck(d(-1669))end
return d(-1670)
elseif fv=='wait'or fv=='vol'then
if E.age()>50 then return fv=='vol'and d(-1671)or nil end
if am.defs.draft then am.push('draft',{});return end
if fv=='vol'then return d(-1672)end
end
end
do
local function ge(i,k)local f=iL:get(i.k);return f and f.o[k]or{}end
local function aL(i)return a.st.towns[i.town]or E.town()end
local ig={}for k=1,3 do
ig[k]={function(i)return ck(G(ge(i,k)[1]))end,function(i)return x_(ge(i,k),W(),aL(i),cK.active(i.k,i.town))end,
can=function(i)return xZ(ge(i,k),W(),aL(i))end}end
local function bO(i)local f,b=iL:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(mH(a.W.natOf(b or E.town())))or b and w.name(b)or'?')end
local function at(i)local f,b=iL:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',b and w.name(b)or'?'))..'\n\n'..G(f.e)end
for k=1,3 do
local D={}for p=1,k do D[p]=ig[p]end
am.def('wev'..k,{t=bO,x=at,o=D})end
end
local function EQ()local q,aS,c=a.st,dh(),W()local z=c.town
if ez(100)<=30 then z=ez(#q.towns)end
local b=q.towns[z]local dR={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=zX[a.hash(q.seed,q.day,112)%#zX+1]if cK.wave(M)and(not aS.waves or(aS.waves[M]or 0)<=q.day)then dR[#dR+1]=M;dR[#dR+1]=M end
end
if xh(z)and w.pop(b)>=150 then dR[#dR+1]='strike'end
if J.around(b,'w')>0 then dR[#dR+1]='flood'end
if ez(12)==1 and q.day>=3*336 and not(aS.war and q.day-aS.war<15*336)then dR={'war'}end
if#dR>1 and ez(4)==1 then dR[#dR+1]='crisis';dR[#dR+1]='boom'end
for C=1,4 do
local M=dR[ez(#dR)]
local kn=M==aS.last
for C,aY in ipairs(aS.ev)do if i9(aY,z)and(aY.k==M or iL:get(M).land and iL:get(aY.k).land)then kn=true end end
if not kn then aS.last=M;cK.spawn(M,z);return end
end
end
local function dv(Q,z,ml)local O,y=i0(),100
if not O or not O[1]then return y end
for C,aY in ipairs(O)do
local A=Q[aY.k]if A and i9(aY,z)then y=y*(ml and A[ml]or A)//100 end
end
return y
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aH=i and i.cost
if i and(type(aH)=='number'and aH>0 or type(aH)=='function')then
local ml=z=='buy_food'and 1 or 2
i.cost=function(b,j)local y=type(aH)=='function'and aH(b,j)or aH
if not i0()or not a.st.press.ev[1]then return y end
if z~='clothes'then y=y*dv(Aq,b.id,ml)//100 end
if cK.active('fair',b.id)then y=y*85//100 end
return y
end
end
end
local D5=w.wage
function w.wage(b,aH)local y=D5(b,aH)local O=i0()if O and O[1]then y=y*dv(Bd,b.id)//100 end
return y
end
local D6=w.yield
function w.yield(b,j)local m=D6(b,j)if m>0 and i0()and i0()[1]then
local f=w.at(b,j)if f and f.cap>0 and cK.active('influx',b.id)then m=m*11//10
elseif f and f.cap==0 then
if cK.active('panic',b.id)or cK.active('crisis',b.id)or cK.active('revolt',b.id)then m=m*4//5 end
if cK.active('air',b.id)or cK.active('television',b.id)or af.retail(f)and cK.active('motors',b.id)then m=m*11//10 end
end
end
if m>0 and i0()and cK.active('fair',b.id)then
local f=w.at(b,j)if f and f.cap==0 then m=m*13//10 end
end
return m
end
local D4=E.vacancies
function E.vacancies(b)local F=D4(b)local O=i0()if O and O[1]then
local o=w.scan(b)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local lv
for C,aY in ipairs(O)do if uL[aY.k]and i9(aY,b.id)then lv=L(lv or 9,uL[aY.k])end end
if lv then for k=#F,1,-1 do if k%lv==0 then table.remove(F,k)end end end
end
end
return F
end
if T.by.apply then
local qd=T.by.apply.test
T.by.apply.test=function(c,b,j,h)
if i0()and cK.active('strike',b.id)then return d(-1673)end
return qd and qd(c,b,j,h)end
end
local function F9()
local q,aS,c=a.st,dh(),W()for k=#aS.ev,1,-1 do
local aY=aS.ev[k]aY.left=aY.left-1
local aZ,au,Eq=(Ap[aY.k]or''):match('(%a+) (%a+) (%d)')if aZ then
for z=aY.town==0 and 1 or aY.town,aY.town==0 and#q.towns or aY.town do
local b=q.towns[z]local K=i9(aY,z)and(aZ=='world'and b[au]or b[aZ])//1000*tonumber(Eq)or 0
if K>0 then a.pay(aZ=='world'and'world'or{z,aZ},au=='world'and'world'or{z,au},K,'event')end
end
end
if aY.left<=0 then
table.remove(aS.ev,k)if i9(aY,c.town)then cK.note('event',{'0QA','0QA'},0,iL:get(aY.k).t)end
end
end
local eO=aS.plan
if eO and q.day>=eO.day then
aS.plan=nil
local i_
for C,aY in ipairs(aS.ev)do if aY.k==eO.k and i9(aY,eO.town)then i_=true end end
if not i_ and q.towns[eO.town]then cK.spawn(eO.k,eO.town)end
elseif q.day>=aS.next then
aS.next=q.day+18+ez(24)
EQ()end
end
local dH=a.data(300,39,39,nil)local rg=a.data(339,44,44,nil)local ma='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function z7(m)m=tostring(m);for j=1,#ma//4 do if ma:sub(j*4-3,j*4)==m then return j end end end
local rl=6
local function n3(k)return a.cap(G(lT('months')[(k-1)%12+1]))..' '..(k-1)//12 end
local function mG(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local function x8(b)return G(lT('papers')[a.hash(a.st.seed,b.id,13)%6+1])end
local A8=a.data(383,52,52,nil)local u2,uK={0,0,18,32},{18,0,14,20}local A1={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local ng=a.data(435,8,8,nil)local Ah={'0TQ','0TQ'}local function sa(b)local v=a.st.day
local k=mG(v)if w.has(b,'ads')then return k end
if w.has(b,'mail')then return v%28>=(w.pop(b)<150 and 4 or 1)and k or k-1 end
end
local function xe(k)for C,eo in ipairs(dh().iss)do if eo.n==k then return eo end end end
local function xH(b)if a.Civic and a.Civic.mayor then return a.Civic.mayor(b)end
local l=a.hash(a.st.seed,b.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
local function bC(h6,k,b5,F)local ad,dq={},u2[h6]local m=(k-1)//12
for j=1,uK[h6]do
local e2=A1[dq+j]if not e2 or m>=e2//10000 and m<=e2%10000 then ad[#ad+1]=j end
end
local cb,tq=a.st.seed,#a.st.towns
for B=1,b5 do
local j=ad[(a.hash(cb,h6*91,17)%#ad+k*3+B)%#ad+1]local i=a.hash(cb,k*11+h6*5+B,3)%tq+1
local e=a.hash(cb,k*13+h6*7+B,9)%tq+1
if e==i then e=e%tq+1 end
F[#F+1]={h6,'T',j,i,e,2+a.hash(cb,k*5+B,h6)%8}
end
end
local function pk(k,b)local q,aS,c=a.st,dh(),W()local i={}local eT=0
for C,aY in ipairs(aS.ev)do
if eT<2 then i[#i+1]={1,'E',aY.k,aY.town,aY.left,aY.nat};eT=eT+1 end
end
local eO=aS.plan
if eO and eO.day>q.day and eT<2 then i[#i+1]={1,'F',eO.k,eO.town};eT=eT+1 end
local z8=z7((k-1)//12)if z8 and eT<3 then i[#i+1]={1,'Y',z8};eT=eT+1 end
bC(1,k,3-eT,i)local x=c.fame and c.fame[b.id]or 0
if x>=40 then i[#i+1]={3,'H',b.id,x}else
local o=w.scan(b)local r,C,B=w.labour(b)i[#i+1]={3,'M',b.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#b.plots)+(b.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bC(3,k,2,i)bC(4,k,2,i)if k%4==0 then i[#i+1]={4,'G',a.hash(q.seed,k,5)%4+1,0,0}else i[#i+1]={4,'K',(k*17+q.seed%1000)%rg.n+1}end
return i
end
local function Bm(i,b)local q=a.st
local fp
for C,t in ipairs(E.leads(b,5))do
local p,aq=q.towns[t.id],t.best
i[#i+1]={2,'J',t.id,w.kindOf(p.plots[aq.plot]),aq.tier,a.Work.weekPay(q.hero,{town=p.id,plot=aq.plot,tier=aq.tier}),t.n,0,t.mins,aq.plot}end
for C,l in ipairs(J.roadsOf(b.id))do
local z=l[1]==b.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not fp and r-B>r//10 then fp=z end
end
if fp then i[#i+1]={2,'D',fp}end
local zI,ae=J.nearest(b.id,'study3')if zI and not w.has(b,'study3')then i[#i+1]={2,'U',zI,ae.mins}end
for C,t in ipairs(i)do
if t[2]=='G'then
local b9,kQ,fy=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fy=fy+g
if g>w.pop(q.towns[b9])then b9=z end
if g<w.pop(q.towns[kQ])then kQ=z end
end
if t[3]==1 then t[4],t[5]=b9,w.pop(q.towns[b9])elseif t[3]==2 then t[4],t[5]=kQ,w.pop(q.towns[kQ])elseif t[3]==3 then t[5]=fy end
end
end
end
for z,cJ in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cJ,mins=10,cost=P,tire=0,from=0,to=a.DAY+1,name=cJ=='ads'and{'0TR','0TR'}or{'0TS','0TS'},
test=function(c,b)local k=sa(b)if not k then return d(-1885)end
if xe(k)then
if k<mG(a.st.day)then return d(-1886)end
return d(-1887)
end
end,run=function(c,b)local aS,k=dh(),sa(b)local eo={n=k,a=pk(k,b),ad=(a.hash(a.st.seed,7,3)%ng.n+k)%ng.n+1,c=b.id}Bm(eo.a,b)for C,l in ipairs(a.st.reports or{})do
if mG(l.day)+1==k then table.insert(eo.a,1,{1,'local',l})end
end
aS.iss[#aS.iss+1]=eo
table.sort(aS.iss,function(h,m)return h.n<m.n end)while#aS.iss>rl do table.remove(aS.iss,1)end
cK.view=k
c.paper=a.st.day//7
return d(-1888)
end}T.list[#T.list+1]=i;T.by[z]=i
end
local function jH(t)local q=a.st
local function ht(z)local b=q.towns[z or 0];return b and w.name(b)or'?'end
local M=t[2]if M=='local'then
local l=t[3]return a.Legacy.article(l)elseif M=='T'then
local eo=t[3]<=uK[t[1]]and A8:get(u2[t[1]]+t[3])
if not eo then return'?',''end
local qN,zo=q.towns[t[4]],q.towns[t[5]]local eY,bK=qN and a.W.natOf(qN)or qg(),zo and a.W.natOf(zo)local og={a=ht(t[4]),b=ht(t[5]),m=qN and xH(qN)or'?',n=tostring(t[6]),l=G(mH(eY)),k=G(bK and bK~=eY and(a.st.nn or 1)>1 and mH(bK)or rn(t[4]+t[6],eY))}
return(G(eo[1]):gsub('{(%a)}',og)),(G(eo[2]):gsub('{(%a)}',og))elseif M=='E'or M=='F'then
local f=iL:get(t[3])if not f then return'?',''end
local aL=(t[4]or 0)>0 and t[4]or nil
local cZ=aL and ht(aL)or G(mH(t[6]or qg()))if M=='E'then return G(f.t)..' · '..cZ,G(f.e)..a.F(d(-1889),t[5]),aL end
return d(-1890)..G(f.t)..' · '..cZ,d(-1891)..G(f.e),aL
elseif M=='Y'then
local m=dH:get(t[3])return d(-1892),m and G(m[2])or''
elseif M=='J'then
local f=af.list[t[4]]local bO=t[10]and f and a.Work.postName(f.id,t[10],t[5],a.year())or a.T(af.tier[t[5]].name)return ht(t[3])..' · '..a.money(t[6])..d(-818),(t[9]and a.F(d(-1893),f and a.T(f.name)or'?',bO,t[7],a.span(t[9]))
or a.F(d(-1894),f and a.T(f.name)or'?',bO,t[7],t[8])),t[3]elseif M=='D'then
return ht(t[3])..d(-1895),d(-1896)
elseif M=='U'then
return d(-1897),a.F(d(-1898),ht(t[3]),a.span(t[4])),t[3]elseif M=='M'then
local b=q.towns[t[3]]local n=t[4]
return d(-1899)..(b and xH(b)or'?'),ht(t[3])..d(-1900)..V((n+5)//10,1,9)..d(-1901)..(n>=60 and d(-1902)or n>=45 and d(-1903)or d(-1904))
elseif M=='H'then
return d(-1905),E.name()..d(-1906)..ht(t[3])..d(-1907)
elseif M=='K'then
return d(-1908),G(rg:get(t[3])or rg:get(1))elseif M=='G'then
local p=t[3]local n
if p==1 and t[4]>0 then n=a.F(d(-1909),ht(t[4]),t[5])
elseif p==2 and t[4]>0 then n=a.F(d(-1910),ht(t[4]),t[5])elseif p==3 and t[5]>0 then n=a.F(d(-1911),t[5])
else n=d(-1912)end
return d(-1908),n
end
return'?',''end
local uM=a.data(443,72,72,nil)local oO='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cK.DAILY,cK.ADS=uM,ng
local fd={'0EN','0EN'}local function Dk(c,b,cZ,aS)local n={tire=not(c.ill and c.ill.sev>=2)}for k=1,6 do if c.cash>=k*P then n['c'..k]=true end end
if c.jail or c.prison then n.prison=true;return n end
local A=a.month()n[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aS.town and aS.town~=b.id then n.road=true;return n end
n.town=true
local m,bD=a.year(),w.pop(b)if m>=1975 or m>=1955 and w.count(b,'block')>0 then n.modern=true elseif bD<1500 and m<1985 then n.old=true end
if m>=1958 and(n.modern or m>=1975)then n.tv=true end
if m>=1996 then n.net=true end
n[bD>=1500 and'city'or'small']=true
if c.job and c.job.town==b.id and a.weekday()<=5 then n.job=true end
if cZ=='home'then n.home=true elseif cZ=='street'then n.street=true end
local x=sH(b.id)
if x and x.rel>=35 then n.friend=true end
if c.ill then n.ill=true end
for j=1,#b.plots do
local g=b.plots[j]if g>>16&3==2 and g&63>0 and af.list[g&63].cap==0 then n.firm=true;break end
end
if c.mayor==b.id then n.mayor=true end
if c.cash<5*P then n.poor=true elseif c.cash>=400*P then n.rich=true end
return n
end
function cK.happen(cZ,CG)local aS,c,b=dh(),W(),E.town()local e3=Dk(c,b,cZ,aS)local j=CG
if not j then
local cL,f={},0
for bU in oO:gmatch('([^;]*);')do
f=f+1
local ad,aP=true,false
for r in bU:gmatch('%w+')do
if not e3[r]then ad=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aP=true end
end
for C,l in ipairs(aS.recent)do if l==f then ad=false end end
if ad then
cL[#cL+1]=f
if aP then cL[#cL+1]=f end
end
end
if#cL==0 then return end
j=cL[ez(#cL)]end
local v=uM:get(j)if not v then return end
aS.recent[#aS.recent+1]=j
if#aS.recent>16 then table.remove(aS.recent,1)end
local x,B=sH(b.id),c.job
local xg=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(b)},f=x and{_.pairs(x)}or{{'0V1','0V1'}},w={xg and xg.name or fd}}
return cB('case',c.town,{v[2]},rJ(v[3],b),h)end
local function ji(cZ)local q,c=a.st,W()if not c or c.dead then return end
local aS=dh()local k=mG(q.day)if k~=aS.mon then
aS.mon=k
if not aS.plan and ez(2)==1 then
local jR={'fair','building','fair','flood','epidemic'}
local z=ez(3)>1 and c.town or ez(#q.towns)local M=jR[ez(#jR)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aS.plan={k=M,town=z,day=q.day+12+ez(14)}end
end
local m=a.year()if not aS.y then aS.y=m
elseif aS.y~=m and a.month()>=3 then
aS.y=m
local j=z7(m)if j then cK.note('world',dH:get(j)[2],0)end
end
if aS.ev[1]and not c.ill then
local aV=0
for C,aY in ipairs(aS.ev)do
if rk[aY.k]and i9(aY,c.town)then aV=aV+(aY.guard and rk[aY.k]//2 or rk[aY.k])end
end
if aV>0 then
if c.food<30 then aV=aV*2 end
if c.clean<20 then aV=aV*2 end
aV=aV*(8-E.q(6))//8
if ez(1000)<=aV then
wA(c)cK.note('body',{'0V2','0V2'},c.town)
end
end
end
local B=c.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aS.gap=aS.gap-1
if aS.gap<=0 and ez(4)==1 then aS.gap=3;cK.happen(cZ)end
aS.town=c.town
end
a.on('night',ji)a.on('week',function()local c=a.st and W()if not c or c.dead then return end
F9()local kB=dh().iss
if kB[1]and kB[#kB].n>=mG(a.st.day)-1 then c.paper=a.st.day//7 end
end)if T.by.paper then
for k=#T.list,1,-1 do if T.list[k].id=='paper'then table.remove(T.list,k)end end
T.by.paper=nil
end
local zk=s.tabs
local function f8(n)
local cS=s.wrap(n,20,446)return{'img',#cS*26+2,function(u,h,m)for j,O in ipairs(cS)do s.bold(h,m+(j-1)*26,O,20)end end}end
local function h7()return{'img',14,function(u,h,m,r)u:line(h-2,m+6,h+r+2,m+6)end}end
local n_,sY=1,nil
s.journalTabs=s.journalTabs or{}
local function BT(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1987)};return end
local jS,ac={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if jS[#jS]~=A then jS[#jS+1]=A;if A==sY then ac=#jS end end
end
local A=jS[ac]e[#e+1]={'img',46,function(u,h,m,r)if jS[ac+1]then
u:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()sY=jS[ac+1];s.page=1 end)end
s.mid(h,r,m+6,n3(mG(A*28)),22,true)if ac>1 then
u:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()sY=jS[ac-1];s.page=1 end)end
end}local h6=lT('rub')for j=#v,1,-1 do
local t=v[j]if t[1]//28==A then
local Y=t[1]local Gd=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(h6[t[2]]or h6.life)
local cS=s.wrap(cK.line(t,a.ru),20,446)local fW=24+#cS*26
e[#e+1]={'img',fW+12,function(u,h,m,r)s.text(h,m,Gd,16)for f,O in ipairs(cS)do s.text(h,m+22+(f-1)*26,O,20)end
u:line(h-2,m+fW+5,h+r+2,m+fW+5)end}elseif t[1]//28<A then break end
end
end
local function tx(e)local kB=dh().iss
if#kB==0 then e[#e+1]={'t',d(-1988)}end
for j=#kB,1,-1 do
local k=kB[j].n
e[#e+1]={'b',n3(k),function()cK.view=k;s.go('press')end}e[#e+1]={'s',(jH(kB[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1989),function()cK.view=nil;s.go('press')end}end
ar.journal=function()
sC()local cW,ib={d(-1990),d(-1991)},{BT,tx}for C,t in ipairs(s.journalTabs)do cW[#cW+1]=a.T(t[1]);ib[#ib+1]=t[2]end
if n_>#ib then n_=1 end
local e={{'h',d(-771)},zk(cW,n_,function(v)n_=v end)}
ib[n_](e)return e
end
ar.events=function()local aS,c,b=dh(),W(),E.town()local e={{'h',d(-1992)}}for C,aY in ipairs(aS.ev)do
local f=iL:get(aY.k)local bn=i9(aY,b.id)e[#e+1]=f8(G(f.t)..' · '..G(z0(aY)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1993),aY.left)..(bn and''or' '..d(-1994))}if aY.k=='building'and bn then
e[#e+1]={'b',ck(G(f.o[1][1])),function()x_(f.o[1],c,b);a.note(d(-1995));a.save()end,nil,xZ(f.o[1],c,b)}
elseif not bn and aY.town>0 then
e[#e+1]={'b',d(-1996),function()s.go('trip',aY.town)end}end
e[#e+1]=h7()end
if#aS.ev==0 then e[#e+1]={'t',d(-1997)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V8','0V8'},'events',function()local O=i0();return O and O[1]~=nil end}
local lC=1
local fe={}a.on('begin',function()fe={}end);a.on('load',function()fe={}end)ar.press=function()local q,aS,c,b=a.st,dh(),W(),E.town()local k=sa(b)local eo=xe(cK.view or k or 0)if not eo then
cK.view=nil
local e={{'h',x8(b)},{'s',d(-1998)}}
if k then
if fe.n~=k or fe.t~=b.id or fe.st~=q or fe.ru~=a.ru then fe={n=k,t=b.id,st=q,ru=a.ru,s=(jH(pk(k,b)[1]))}end
e[#e+1]=f8(n3(k))e[#e+1]={'t',d(-1999)..'«'..fe.s..'».'}e[#e+1]={'t',d(-2000)}
local i=T.by[w.has(b,'ads')and'issue'or'issue2']e[#e+1]={'b',ck(d(-2001)),function()T.run(i)if c.dead then a.forget();s.home('dead')else lC=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2002)}
end
if#aS.iss>0 then
e[#e+1]={'b',d(-2003),function()cK.view=aS.iss[#aS.iss].n;lC=1 end}end
return e
end
local e={{'h',x8(q.towns[eo.c]or b)..' · '..n3(eo.n)},zk({d(-2004),d(-2005),d(-2006),d(-2007)},lC,function(v)lC=v end)}
local de
for C,t in ipairs(eo.a)do
if t[1]==lC then
local bO,eS,df=jH(t)de=true
e[#e+1]=f8(bO)e[#e+1]={'t',eS}if df and df~=b.id and q.towns[df]then e[#e+1]={'b',d(-1996)..': '..w.name(q.towns[df]),function()s.go('trip',df)end}end
e[#e+1]=h7()end
end
if lC==4 then
local fo=ng:get(eo.ad)or ng:get(1)e[#e+1]=f8(d(-1547))e[#e+1]={'t',G(fo[1])}if eo.done then e[#e+1]={'s',d(-2008)}elseif eo.n~=k or eo.c~=b.id then e[#e+1]={'s',d(-2009)}
else
e[#e+1]={'b',ck(G(fo[2])),function()q.min=q.min+fo[3]c.energy=N(0,c.energy-E.tire(fo[4]))eo.done=true
local xC=not fo[7]or ez(100)<=60
local an=xC and fo[5]or{cash=(fo[5].cash or 0)<0 and fo[5].cash or nil}a.note(cB('ad',c.town,{fo[1],fo[6]and(xC and fo[6]or fo[7])or Ah},rJ(an,b)))
a.save()end,nil,c.energy<E.tire(fo[4])+5 and d(-1668)or(fo[5].cash or 0)<0 and c.cash<-fo[5].cash*P and d(-226)or q.min+fo[3]>a.DAY and d(-466)or nil}
end
elseif lC==2 and not de then e[#e+1]={'t',d(-2010)}end
e[#e+1]={'gap',8}local ac=1
for j,h in ipairs(aS.iss)do if h==eo then ac=j end end
local u={'g'}local function au(A,aR)u[#u+1]={aR or n3(A),function()cK.view=A;s.page=1 end}end
if ac>1 then au(aS.iss[ac-1].n)end
if ac<#aS.iss then au(aS.iss[ac+1].n)elseif k and eo.n<k then au(k,d(-2011))end
if#u>1 then e[#e+1]=u end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V5','0V5'},'press'}s.spotMore[#s.spotMore+1]=function(e,b,j)
if not w.isOpen(b,j)then return end
local e3=w.at(b,j).tags or''if e3:find('ads',1,true)or e3:find('mail',1,true)then
e[#e+1]={'b',d(-2012),function()cK.view=nil;s.go('press')end}end
end
end

end}
