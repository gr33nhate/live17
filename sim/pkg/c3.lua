return{function()
do
local a=Sim
local d,s,E,dh,_=a.L,a.U,a.Hero,a.Face,a.People
local ar=s.screens
local V=a.clamp
local U={year=1900,place=2,code='',origin=1,nations=3,size=3}a.Create=U
for C,j in ipairs{'creator','letter','face','world','code','origin'}do s.bare[j]=true;s.plain[j]=true end
local u
local function f7(m)s.bold(16,12,m,24);u:line(0,50,480,50);u:line(0,51,480,51)end
local function ca(h,n,r,c,aR,a5,hl)s.btn(h,n,r-2,c-3,aR,a5,hl)end
local function hE(h,n,r,c,a5)s.round(h,n,r,c);if a5 then s.hit(h,n,r,c,a5)end end
local function ba(a5)return{{'img',10,function(rU)u=rU;a5()end}}end
local function ia(h,n,r,c,bo,a5)s.round(h,n,r-2,c-3);s.foot(h,n,r-2,c-3);s.chevron(h+r//2,n+c//2-1,bo);s.hit(h,n,r,c,a5)end
local function iB(...)s.scale(...)end
local function yC(g)g.n,g.s,g.name=dh.dice(12),dh.dice(16),nil end
function U.reroll()
local g={sex=dh.dice(2),stats={2,2,2,2,2,2}}g.age=16+math.min(dh.dice(40),dh.dice(40))yC(g)for C=1,E.POINTS-12 do
local f=dh.dice(6)while g.stats[f]>=E.TOP do f=f%6+1 end
g.stats[f]=g.stats[f]+1
end
g.look=dh.random(g.sex)U.p=g
return g
end
local function c1(g)local m=g.stats;return E.POINTS-(m[1]+m[2]+m[3]+m[4]+m[5]+m[6])end
local function dg(j)if not a.ru then return j..(j==1 and' year'or' years')end
local v,r6=j%10,j%100
return j..((v==1 and r6~=11)and' год'or(v>=2 and v<=4 and(r6<12 or r6>14))and' года'or' лет')
end
a.years=dg
ar.creator=function()local g=U.p or U.reroll()return ba(function()local bo=c1(g)f7(d(-769))hE(8,66,464,114)dh.draw(u,18,70,0.95,g.look,g.age)s.bold(130,74,E.name(g),22)s.text(130,104,(g.sex==1 and d(-1003)or d(-1004))..' · '..dg(g.age),18)
ca(130,132,165,44,d(-1005),function()U.edit=E.name(g);U.lat=not a.ru;U.cap=false;s.go('letter')end)ca(300,132,164,44,d(-977),s.link('face'))s.hit(12,68,112,108,s.link('face'))ca(8,186,148,48,d(-1006),U.reroll)
ca(160,186,148,48,d(-1007),function()g.sex=3-g.sex;g.look=dh.random(g.sex);if not g.name then yC(g)end end)ca(312,186,78,48,d(-1008),function()g.age=V(g.age-1,17,65)end)ca(394,186,78,48,d(-1009),function()g.age=V(g.age+1,17,65)end)
for k=1,6 do
local n=246+(k-1)*66
s.bold(14,n+6,a.T(E.STATS[k][1]),20)s.bold(186,n+5,tostring(g.stats[k]),22)s.text(14,n+32,a.T(E.STATS[k][2]),16)ca(224,n,60,56,'-',function()g.stats[k]=math.max(1,g.stats[k]-1)end)for f=1,E.TOP do local h=278+f*15;if f<=g.stats[k]then s.fill(h,n+18,9,20)else u:rect(h,n+18,9,20)end end
ca(410,n,60,56,'+',function()if bo<=0 then a.note(d(-1010))elseif g.stats[k]<E.TOP then g.stats[k]=g.stats[k]+1
else a.note(d(-1011))end
end)end
if a.said then
s.paper(8,644,464,64);u:rect(8,644,464,64);s.fill(8,644,5,64)for f,aB in ipairs(s.wrap(a.said,18,440))do if f<=2 then s.text(22,650+(f-1)*26,aB,18)end end
else
s.mid(0,480,650,d(-1012)..bo,21,true)
s.mid(0,480,680,d(-1013),16)end
ca(8,722,148,66,d(-772),function()s.back()end)ca(164,722,308,66,d(-1014),function()if bo>0 and not g.warned then g.warned=true;a.note(d(-1015));return end
s.go('world')end,true)end)end
ar.letter=function()return ba(function()f7(d(-1016))hE(10,74,460,66)s.mid(10,460,94,U.edit..'_',24,true)local d3=U.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
local cD=U.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'local vu=U.cap and cD or d3
local cc=U.lat and 1 or 2
local function aa(fB)local C,d2=U.edit:gsub('[^\128-\191]','')if d2<24 then U.edit=U.edit..fB;U.cap=(fB==' 'or fB=='-')end
end
for B=1,#vu//cc do
local fB=vu:sub(1+(B-1)*cc,B*cc)ca(6+((B-1)%7)*67,156+(B-1)//7*68,66,66,fB,function()aa(fB)end)end
ca(8,510,102,60,U.lat and'АБВ'or'ABC',function()U.lat=not U.lat end)ca(114,510,96,60,U.cap and'abc'or'ABC',function()U.cap=not U.cap end)
ca(214,510,168,60,d(-1017),function()aa(' ')end)ca(386,510,86,60,'-',function()aa('-')end)ca(8,576,224,60,d(-1018),function()U.edit='';U.cap=true end)ca(238,576,234,60,d(-1019),function()U.edit=U.edit:gsub('[^\128-\191][\128-\191]*$','');if U.edit==''then U.cap=true end end)
ca(8,646,168,68,d(-1020),function()s.back()end)ca(182,646,290,68,d(-1021),function()local m=U.edit:match('^%s*(.-)%s*$')local g=U.who or U.p
if m~=''and g then g.name=m end
U.who=nil
s.back()end,true)end)end
ar.face=function()local cA=a.st and a.st.hero and not U.p
local g=cA and a.st.hero or U.p
if not g then return{{'t',''}}end
return ba(function()local x=dh.parse(g.look)local be=U.old and 70 or g.age or E.age()f7(d(-1022))u:rect(144,62,192,206);dh.draw(u,160,84,1.6,g.look,be)ca(8,84,128,60,d(-1006),function()g.look=dh.random(g.sex or 1)end)
ca(344,84,128,60,U.old and d(-970)or d(-1023),function()U.old=not U.old end)for f,v in ipairs(dh.PARTS)do
local h,n=8+(f-1)%2*236,278+(f-1)//2*72
local function a4(j)x[f]=(x[f]-1+j)%v[2]+1;g.look=table.concat(x,'.')end
s.mid(h,228,n,a.T(v[1]),16)
ia(h,n+20,72,46,true,function()a4(-1)end)s.mid(h+72,84,n+33,x[f]..' / '..v[2],18,true)ia(h+156,n+20,72,46,false,function()a4(1)end)end
ca(8,724,464,64,d(-1021),function()U.old=nil;if cA then a.save()end;s.back()end,true)end)end
local Ab={
{1925,{'0G0','0G0'}},{1945,{'0G1','0G1'}},{1970,{'0G2','0G2'}},
{9999,{'0G3','0G3'}},}local j7,lY=1900,1960
local q5={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}local function E7(h,n,r,c)u:rect(h,n,r,c);u:rect(h+3,n+3,r-6,c-6)
local H,fU=a.W.sizeOf(U.size),U.nations
local f=({0.55,0.75,0.95})[U.size]local a9,bp=h+r//2,n+c//2-6
local gE,mV=(r//2-14)*f,(c//2-18)*f
local function fE(i,Ep)local j=math.floor(i)%20
local l=(q5[j+1]+(q5[(j+1)%20+1]-q5[j+1])*(i-math.floor(i)))/100*Ep
local b=i*math.pi/10
return math.floor(a9+gE*l*math.cos(b)+0.5),math.floor(bp+mV*l*math.sin(b)+0.5)end
for t=1,3 do
local as={}for i=0,20 do local az,y=fE(i,1+(t-1)*4/gE);as[#as+1],as[#as+2]=az,y end
if t==1 then u:polyline(as)else for i=t,19,2 do u:line(as[i*2-1],as[i*2],as[i*2+1],as[i*2+2])end end
end
if fU>1 then
for B=1,fU do
local i=(B-0.5)*20/fU
for p=1,9,2 do
local aJ,aW=fE(i,0.1+p*0.09);local FI,FO=fE(i,0.1+(p+1)*0.09)u:line(aJ,aW,FI,FO)end
end
end
for b=1,H[3]do
local o=(b-1)%fU
local x=((b-1)//fU*0.618+0.21)%1
local az,y=fE((o-0.5+0.15+x*0.7)*20/fU,0.3+0.55*((b*0.414+0.1)%1))
if b<=fU then s.fill(az-3,y-3,7,7);s.paper(az-1,y-1,3,3)else s.fill(az-1,y-1,3,3)end
end
local bQ=H[1]*a.W.KM
local l8=math.floor(50*gE*2/bQ+0.5)s.fill(h+10,n+c-14,l8,3);u:line(h+10,n+c-18,h+10,n+c-11);u:line(h+10+l8,n+c-18,h+10+l8,n+c-11)s.text(h+16+l8,n+c-24,d(-1028),14)
end
ar.world=function()return ba(function()U.year=V(U.year,j7,lY)f7(d(-1029))E7(8,68,184,124)local gS;for C,t in ipairs(Ab)do if U.year<t[1]then gS=a.T(t[2]);break end end
for f,aB in ipairs(s.wrap(gS,18,264))do if f<=3 then s.text(204,74+(f-1)*24,aB,18)end end
local H=a.W.sizeOf(U.size)s.text(204,150,a.F(d(-1030),H[3],H[1]*a.W.KM,H[2]*a.W.KM),16)s.text(204,172,({d(-1031),d(-1032),d(-1033)})[U.size],16)
s.text(14,206,d(-1034),19);s.bold(168,205,tostring(U.year),20)iB(92,236,296,U.year-j7+1,lY-j7+1,tostring(j7),tostring(lY),function(f)U.year=j7+f-1 end)ca(8,226,60,50,'-1',function()U.year=math.max(j7,U.year-1)end)ca(412,226,60,50,'+1',function()U.year=math.min(lY,U.year+1)end)
s.text(14,300,d(-1035),19);s.bold(168,299,tostring(U.nations),20)iB(26,330,428,U.nations,6,'1','6',function(f)U.nations=f end)s.text(14,388,d(-1036),16)
hE(8,420,464,62,s.link('code'))s.text(22,309+120,d(-1037),19);s.bold(168,428,U.code==''and d(-1038)or U.code,20)s.text(22,454,d(-1039),16)
s.chevron(452,451)local rt={d(-1040),d(-1041),d(-1042)}s.text(14,500,d(-1043),19);s.bold(168,499,rt[U.size],20)iB(26,530,428,U.size,3,rt[1],rt[3],function(f)U.size=f end)ca(8,722,148,66,d(-772),function()s.back()end)
local s2={d(-1044),d(-1045),d(-1046)}local lq=U.level or 2
s.bold(14,590,d(-1047),19)for k=1,3 do
s.btn(8+(k-1)*156,618,150,48,s2[k],function()U.level=k end,false,lq==k)end
s.text(14,679,lq==1 and d(-1048)or lq==3 and d(-1049)or d(-1050),16)
ca(164,722,308,66,d(-1051),s.link('origin'),true)end)end
ar.code=function()return ba(function()f7(d(-1037))for f,aB in ipairs(s.wrap(d(-1052),20,444))do s.text(17,68+(f-1)*26,aB,20)end
hE(8,190,464,78)s.mid(8,464,212,U.code==''and d(-1038)or U.code..(#U.code<6 and'_'or''),30,true)for f=1,12 do
local h,n=8+(f-1)%3*157,292+(f-1)//3*88
if f==12 then ia(h,n,150,80,true,function()U.code=U.code:sub(1,-2)end)else
local m=f==10 and d(-1053)or f==11 and'0'or tostring(f)
ca(h,n,150,80,m,function()if f==10 then U.code=''elseif#U.code<6 then U.code=U.code..m end end)end
end
ca(8,722,464,66,d(-1021),function()s.back()end,true)end)end
end
do
local a=Sim
local d,s=a.L,a.U
local ar=s.screens
local am={defs={}}a.Scene=am
function am.def(z,v)if am.defs[z]then error('duplicate id '..z)end am.defs[z]=v end
local function lM(y,i)if type(y)=='function'then return y(i)end return a.T(y)end
function am.push(z,i)local q=a.st
if not am.defs[z]or not q or not q.hero or q.hero.dead then return false end
if z=='incident'and a.Plan.running and i and i.id and(i.id<=60 or i.id>=221 and i.id<=240)and not a.Incidents.deck:get(i.id)[5]then
local l=a.Plan.running
l.minor=(l.minor or 0)+1
return true
end
q.scenes=q.scenes or{}if#q.scenes>=6 then return false end
q.scenes[#q.scenes+1]={id=z,a=i or{}}
return true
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
local t=p and p[1]local v=t and am.defs[t.id]
if not v then return{{'h',d(-1054)},{'b',d(-1055),function()s.back()end}}end
local i=t.a
local e={{'h',lM(v.t,i)}}local av=v.who and v.who(i)if av and a.Face then e[#e+1]={'img',96,function(u,h,n)a.Face.who(u,h,n,0.8,av);s.bold(h+96,n+30,a.People.name(av),20)end}end
if t.out then
if t.ol==(a.ru and 1 or 0)then e[#e+1]={'t',t.out}end
e[#e+1]={'gap',10}e[#e+1]={'b',d(-1055),bJ}return e
end
e[#e+1]={'t',lM(v.x,i)}e[#e+1]={'gap',10}for C,D in ipairs(v.o or{{{'0GV','0GV'}}})do
local aj=D.can and D.can(i)local aR=lM(D[1],i)
e[#e+1]={'b',aR,function()if t.out or p[1]~=t or(D.can and D.can(i))then return end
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
local d,s,E,w,J,ae=a.L,a.U,a.Hero,a.Town,a.W,a.K
local ar=s.screens
local N,L,V=math.max,math.min,a.clamp
local cq={}a.Story=cq
local P=40
cq.RATE=P
local function G(y)return y and d(y[1],y[2])or''end
local function W()return a.st.hero end
local function dZ(an,a2)local a1,aN=a.Self.apply(an,{town=a.st.towns[a2 or W().town],unit=P,from='world',to='world',pay='story'})if not a1 then a.note(aN);return false end
return true
end
local function mx(a2,z,al,bv)
return dZ({civicWork=z,price=al and al*P,fame=bv,mark='generous'},a2)end
local u_={energy=1,mood=1,health=1,traits=1,stats=1,hasRec=1,tent=1,noKin=1,outcast=1}local g=setmetatable({},{__index=function(C,f)local c=W()if f=='cash'then return c.cash//P
elseif f=='debt'then return(c.debt or 0)//P
elseif f=='stress'then return 100-c.mood
elseif f=='weeksExp'then return c.shifts//6
elseif f=='home'or f=='startCid'then return c.born or c.town
elseif f=='edu'then return c.edu+1
elseif f=='rations'then return c.stock//2
elseif u_[f]then return c[f]end
end,__newindex=function(C,f,y)local c=W()if f=='cash'then
dZ({cash=y-c.cash//P})elseif f=='debt'then c.debt=y>0 and y*P or nil
elseif f=='stress'then dZ({mood=100-y-c.mood})elseif f=='energy'or f=='mood'then dZ({[f]=y-c[f]})
elseif f=='health'then dZ({health=y-c.health})elseif f=='home'then c.born=y
elseif f=='edu'then c.edu=V(N(c.edu,y-1),0,3)elseif f=='rations'then dZ({stock=y*2-c.stock})elseif f=='hasRec'then dZ({rec=y})elseif f=='tent'and y then dZ({itemId=7})
elseif f=='bagType'and y>0 then a.Things.pack(y)elseif f=='meds'then for C=1,y do dZ({itemId=2})end
elseif f=='housing'then if y=='none'then cq.homeless(c)end
elseif f=='noKin'then c.noKin=y;if y then cq.alone(c)end
elseif u_[f]then c[f]=y
else error('unknown story effect: '..f)end
end})function cq.alone(c)for k=#c.pp,1,-1 do if c.pp[k].kin then table.remove(c.pp,k)end end
if c.home and c.home.kin then c.home=nil end
end
function cq.homeless(c)if c.home and not c.home.own then c.home=nil end end
local function ac(a2)return W().town==a2 end
local function aA(C,j)local c=W()if c.cash<j*P then a.note(a.F(d(-256),a.money(j*P)));return false end
dZ({cash=-j})return true
end
local function sF(a2,a0)local c,b=W(),a.st.towns[a2]
local aq
for k=1,#b.plots do
local f,p=w.at(b,k)if f and f.cap>0 and f.cap<=8 and w.isOpen(b,k)and w.ownerOf(p)==0 then aq=k;break end
end
if not aq then aq=w.build(b,ae.by.house,true,2)end
if not aq then return end
local p=b.plots[aq]a.st.outside=a.st.outside+w.numOf(p)
b.plots[aq]=w.setCond((p&~(255<<8))|2<<16,a0)w.touch(b)c.home={town=a2,plot=aq,own=true}end
local function lw(a2)local c=W()local ab=c.home
if ab and ab.own and ab.town==a2 then return{cond=w.condOf(a.st.towns[a2].plots[ab.plot])}end
end
local function mY(m)if m.id=='rebuild'then return m.localSh or 0 end
return math.max(0,W().shifts-(m.wk or 0))end
local function fv(C,m,dH)return mY(m)>=dH*6 end
function cq.shift(aL)local m=a.st.story
if m and m.id=='rebuild'and m.ch==1 and not m.pend and m.home==aL then m.localSh=(m.localSh or 0)+1 end
end
function cq.court()local m=a.st.story
if m and m.id=='exile'and m.ch==1 and not m.pend then
m.wk=W().shifts
a.news({'0GW','0GW'},0)end
end
a.on('night',function()
local m=a.st.story
if m and m.ch==2 and not m.pend and(m.id=='rebuild'or m.id=='exile')and ac(m.home or m.cid)and not a.st.way then
m.localDays=(m.localDays or 0)+1
end
end)local function cE(C,j)dZ({mood=j})end
local function bv(a2,j)dZ({fame=j},a2)end
local function pw()return((W().debt or 0)+P-1)//P end
local function B2(a2)local b,ab=a.st.towns[a2],W().home
local sN=0
for k,g in ipairs(b.plots)do
if w.isOpen(b,k)and w.ownerOf(g)~=2 and not(ab and ab.plot==k)then
local f=w.at(b,k)if f.cap>0 then sN=sN+1 end
if f.id=='clinic'or f.id=='hospital'or f.cap>0 and sN%2==0 then
w.close(b,k,'disaster')b.plots[k]=w.setCond(b.plots[k],0)end
end
end
b.projects={untilDay=a.st.day+5*336}w.touch(b)end
local function ja(a2,lu,yb)local bH,aI,f,pC={[a2]=true},{a2},1,{}while aI[f]do
local i=aI[f];f=f+1
for C,l in ipairs(J.roadsOf(i))do
local e=l[1]==i and l[2]or l[1]if not bH[e]then
bH[e]=true;aI[#aI+1]=e
local b=a.st.towns[e]if not yb or yb(b)then pC[#pC+1]=e end
end
end
end
return pC[L(lu,#pC)]or aI[L(lu+1,#aI)]or a2
end
local function ei(dj,dq,kK,a2,FH)
local c=W()local dr=dj:find('Анна')or dj:find('Вера')or dj:find('сестра')or dj:find('Марта')or dj:find('тётя')or false
local p={name={dj,dq},role=kK,f=dr and true or false,n=1,s=1,age=30+a.hash(#dj,a2)%30,town=a2,rel=FH,met=a.st.day,lent=0,home=0,work=0}
return a.People.add(p,true)end
local function C2(a2,p)local c,b=W(),a.st.towns[a2]c.noKin=nil;c.born=a2
p.f,p.kin=true,3
for k=1,#b.plots do
local f=w.at(b,k)if f and f.cap>0 and w.isOpen(b,k)then p.home=k;c.home={town=a2,plot=k,kin=true};break end
end
end
local function aM(cK,dj,dq)a.news({dj,dq},0)end
local function tI()local c=W()return c.home and c.home.rent and c.home.town==c.town
end
local function fW(j)dZ({skill=(j+1)//2})end
local function yn()local D={};for z,b in ipairs(a.st.towns)do D[#D+1]={z,w.pop(b)}end;table.sort(D,function(i,e)return i[2]<e[2]end);return D end
local function zI()local D=yn()for C,i in ipairs(D)do
local b=a.st.towns[i[1]]if i[2]>0 and not w.has(b,'heal1')and#E.vacancies(b)==0 then return b.id end
end
return D[1][1]end
local function tK()return 1 end
local function Ei()local D=yn();return D[#D//3+a.rnd(N(1,#D//5))][1]end
local function Dz()local aq=1
for C,b in ipairs(a.st.towns)do if w.scan(b).prod>w.scan(a.st.towns[aq]).prod then aq=b.id end end
return aq
end
local ju={{id='plain',story='letter',t={'0GX','0GX'},d={'0GY','0GY'}},
{id='village',story='road',native=true,pick=zI,t={'0GZ','0GZ'},d={'0Ga','0Ga'},go=function(g)g.cash,g.rations,g.edu=6,4,1
fW(14)end},{id='ruins',story='rebuild',native=true,pick=Ei,t={'0Gb','0Gb'},
d={'0Gc','0Gc'},go=function(g,a2)g.cash,g.rations,g.noKin=16,3,true
sF(a2,2)B2(a2)fW(8)end},{id='lame',story='own_way',pick=tK,t={'0Gd','0Gd'},
d={'0Ge','0Ge'},go=function(g)g.cash=110;dZ({body={'legs',1},itemId=15});g.stats[6]=L(10,g.stats[6]+1)end},{id='face',story='own_way',pick=tK,t={'0Gf','0Gf'},
d={'0Gg','0Gg'},go=function(g)g.cash=95;g.traits.scar=true;g.stats[2]=L(10,g.stats[2]+1)end},{id='lungs',story='own_way',pick=Dz,t={'0Gh','0Gh'},
d={'0Gi','0Gi'},go=function(g)g.cash=58;dZ({body={'lungs',1}});g.meds=2;g.health=78 end},{id='deaf',story='own_way',native=true,t={'0Gj','0Gj'},d={'0Gk','0Gk'},
go=function(g,a2)g.cash=40;dZ({body={'ears',2}});fW(26)ei('Мастер Аким','Master Akim',d(-1071),a2,48)end},{id='debt',story='debt',native=true,t={'0Gm','0Gm'},d={'0Gn','0Gn'},
go=function(g,a2)g.cash=24
g.debt=180
end},{id='prison',story='second',t={'0Go','0Go'},d={'0Gp','0Gp'},go=function(g,a2)g.cash,g.traits.record,g.noKin,g.housing=11,true,true,'none'
g.stats[1]=L(10,g.stats[1]+1);g.tent=true;g.rations=3
ei('Гриша Сиплый','Hoarse Gregory',d(-1076),a2,40)end},{id='heir',story='house',t={'0Gr','0Gr'},d={'0Gs','0Gs'},
go=function(g,a2)g.cash,g.noKin=20,true
sF(a2,1)end},{id='refugee',story='stranger',foreign=true,t={'0Gt','0Gt'},d={'0Gu','0Gu'},go=function(g)g.cash,g.traits.foreign,g.noKin,g.housing=9,true,true,'none'
g.tent,g.rations=true,4;g.stats[2]=L(10,g.stats[2]+1)end},{id='orphan',story='sibling',t={'0Gv','0Gv'},d={'0Gw','0Gw'},go=function(g)g.cash,g.noKin,g.housing=19,true,'none'end},
{id='soldier',story='comrade',t={'0Gx','0Gx'},d={'0Gy','0Gy'},go=function(g,a2)g.cash,g.bagType,g.rations,g.stress,g.health=22,3,5,38,80
g.stats[1],g.stats[2]=L(10,g.stats[1]+1),L(10,g.stats[2]+1);g.tent=true;g.traits.shell=true
end},{id='sailor',story='shore',t={'0Gz','0Gz'},d={'0G+','0G+'},
go=function(g,a2)g.cash,g.noKin,g.housing,g.bagType=46,true,'none',2
fW(16);fW(8)ei('Боцман Рябой','Pockmarked Boatswain',d(-1087),a2,42)end},{id='outcast',story='will',native=true,pick=tK,t={'0H0','0H0'},
d={'0H1','0H1'},go=function(g)g.cash,g.noKin,g.outcast,g.edu=14,true,true,N(3,g.edu or 1);g.housing='none';g.stats[5]=L(10,g.stats[5]+1);dZ({itemId=4})end},{id='artist',story='canvas',t={'0H2','0H2'},
d={'0H3','0H3'},go=function(g)g.cash,g.rations=12,1;g.stats[6]=L(10,g.stats[6]+2);g.mood=60;fW(18)end},{id='exile',story='exile',foreign=true,t={'0H4','0H4'},
d={'0H5','0H5'},go=function(g)g.cash,g.traits.foreign,g.traits.record,g.noKin,g.housing=30,true,true,true,'none'g.edu=N(3,g.edu or 1);fW(20);g.rations=3
end},
{id='farmer',story='land',native=true,pick=zI,t={'0H6','0H6'},d={'0H7','0H7'},go=function(g,a2)g.cash,g.rations,g.noKin=18,6,true
fW(24)sF(a2,5)
g.debt=140
end},}cq.ORIGINS=ju
local jx={lame={{'0H8','0H8'},{'0H9','0H9'}},
scar={{'0HA','0HA'},{'0HB','0HB'}},lungs={{'0Gh','0Gh'},{'0HC','0HC'}},
deaf={{'0Gj','0Gj'},{'0HD','0HD'}},shell={{'0HE','0HE'},{'0HF','0HF'}},
record={{'0HG','0HG'},{'0HH','0HH'}},foreign={{'0HI','0HI'},{'0HJ','0HJ'}},
}cq.TRAITS=jx
local js={{{'0GV','0GV'}}}local nm={letter={t={'0HK','0HK'},{x={'0HL',
'0HL'},o={{{'0HM','0HM'}}},aim={'0HN','0HN'},
start=function(m,a2)m.cid=ja(a2,2)end,done=function(g,m)return ac(m.cid)end},{x={'0HO','0HO'},
o={{mark='greedy',{'0HP','0HP'},function(g)g.cash=g.cash+30 end},{mark='generous',{'0HQ','0HQ'},function(g,m)ei('Савва','Savva',d(-1115),m.cid,62);g.hasRec=true;cE(g,10);m.n=1 end},
{{'0HS','0HS'},function(g,m)ei('Савва','Savva',d(-1115),m.cid,45);fW(10);fW(6);m.n=2 end}},aim={'0HT','0HT'},days=56,done=function(g,m)return a.st.day-m.day>=56 end},
{x={'0HU','0HU'},
o={{{'0HV','0HV'},function(g,m)g.cash=g.cash+(m.n==1 and 70 or m.n==2 and 45 or 12);cE(g,15)end}}}},road={t={'0HW','0HW'},{x={'0HX',
'0HX'},o=js,aim={'0HY','0HY'},
start=function(m,a2)m.home=a2;m.cid=ja(a2,1,function(b)return w.pop(b)>=400 end)end,done=function(g)return g.cash>=25 end},{x={'0HZ',
'0HZ'},o={{{'0Ha','0Ha'},function(g,m)if not mx(m.home,'well',20,20)then return false end
g.energy=N(5,g.energy-20);m.n=1;cE(g,10)aM(d(-1125),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0Hc','0Hc'}}},aim={'0Hd','0Hd'},done=function(g,m)return ac(m.cid)end},
{x={'0He','0He'},
o=js,aim={'0Hf','0Hf'},weeks=4,done=function(g,m)return tI()and fv(g,m,4)end},{x={'0Hg',
'0Hg'},o={{{'0Hh','0Hh'},function(g,m)ei('Земляк Тихон','Tikhon from home',d(-1132),m.cid,58);cE(g,12)end},
{{'0Hj','0Hj'},function(g,m)if not aA(g,15)then return false end;bv(m.home,15);cE(g,18)end}}}},rebuild={t={'0Hk','0Hk'},{x={'0Hl',
'0Hl'},o={{mark='kind',{'0Hm','0Hm'},function(g,m)g.energy=N(5,g.energy-25);bv(m.home,8)end}},
start=function(m,a2)m.home=a2;m.cid=a2 end,aim={'0Hn','0Hn'},weeks=3,done=function(g,m)local c=lw(m.home);return ac(m.home)and fv(g,m,3)or(c and c.cond>=4)end},
{x={'0Ho','0Ho'},
o={{{'0Hp','0Hp'},function(g,m)if not mx(m.home,'water',15,15)then return false end end},{{'0Hq','0Hq'},function(g,m)if not mx(m.home,'clinic',15,15)then return false end end},
{{'0Hr','0Hr'},function(g,m)if not mx(m.home,'patrol',5,12)then return false end;g.stress=V(g.stress+8,0,100)end}},aim={'0Hs','0Hs'},days=168,here=true,done=function(g,m)return(m.localDays or 0)>=168 and ac(m.home)end},
{x={'0Ht','0Ht'},
o={{{'0Hu','0Hu'},function(g,m)bv(m.home,35);g.hasRec=true end},{{'0Hv','0Hv'},function(g)cE(g,20)end}}}},own_way={t={'0Hw','0Hw'},
{x={'0Hx','0Hx'},
o={{{'0Hy','0Hy'}}},aim={'0HN','0HN'},start=function(m,a2)m.cid=ja(a2,1,function(b)return w.count(b,'workshop')>0 end)end,done=function(g,m)return ac(m.cid)end},{x={'0Hz',
'0Hz'},o={{{'0H+','0H+'},function(g)fW(14);fW(10)end},
{{'0H-','0H-'},function(g)if not aA(g,10)then return false end
local c0,c=a.BodyParts,W()local z=c0.get(c,'legs')>=1 and 15 or c0.get(c,'ears')>=1 and 16 or c0.get(c,'lungs')>=1 and 17 or 4
dZ({itemId=z})a.news({'0I0','0I0'},0,a.Things.name(z))
end},{{'0I1','0I1'},function(g,m)ei('Вера из артели','Vera of the workshop',d(-1154),m.cid,64);g.hasRec=true;cE(g,10)end}},aim={'0I3','0I3'},weeks=12,done=function(g,m)return fv(g,m,12)end},
{x={'0I4','0I4'},
o={{{'0I5','0I5'},function(g)local o=W().town;ei('Ученик Мишка','Misha the pupil',d(-1158),o,60);bv(o,12);cE(g,20)end},{{'0I7','0I7'},function(g)cE(g,10)end}}}},
debt={t={'0I8','0I8'},{x={'0I9','0I9'},
o=js,aim={'0IA','0IA'},start=function(m,a2)m.cid=a2 end,done=function()return pw()<=90 end},{x={'0IB',
'0IB'},o={{mark='crook',{'0IC','0IC'},function(g,m)
g.debt=0
if a.rnd(100)<=40 then dZ({case={'carry',70,14,3}},m.cid);a.note(d(-1165))else a.note(d(-1166))end
end},{{'0IF','0IF'},function(g)cE(g,5);g.hasRec=true end}},aim={'0IG','0IG'},done=function()return pw()<=0 end},{x={'0IH',
'0IH'},o={{{'0II','0II'},function(g,m)cE(g,30);ei('Лазарь','Lazar',d(-1171),m.cid,60)end}}}},
comrade={t={'0IK','0IK'},{x={'0IL','0IL'},
o={{{'0IM','0IM'}},{{'0IN','0IN'},function(g,m)m.n=1;g.stress=V(g.stress+8,0,100)end}},start=function(m,a2)m.cid=ja(a2,2)end,aim={'0HN','0HN'},done=function(g,m)return ac(m.cid)end},
{x={'0IO','0IO'},
o={{mark='honest',{'0IP','0IP'},function(g,m)ei('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),m.cid,58);cE(g,12);m.n=2 end},{{'0IR','0IR'},function(g,m)ei('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),m.cid,48);g.stress=V(g.stress+6,0,100)end},
{{'0IS','0IS'},function(g,m)if not aA(g,15)then return false end;ei('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1178),m.cid,52);cE(g,6)end}},aim={'0IT','0IT'},weeks=8,done=function(g,m)return fv(g,m,8)end},
{x={'0IU','0IU'},
o={{{'0IV','0IV'},function(g)g.traits.shell=nil;cE(g,25)end},{{'0IW','0IW'},function(g)if not aA(g,8)then return false end;g.traits.shell=nil;cE(g,22);g.hasRec=true end}}}},
shore={t={'0IX','0IX'},{x={'0IY','0IY'},
o=js,start=function(m,a2)m.cid=ja(a2,2)end,aim={'0IZ','0IZ'},weeks=4,done=function(g,m)return tI()and fv(g,m,4)end},{x={'0Ia',
'0Ia'},o={{{'0Ib','0Ib'}},{{'0Ic','0Ic'},function(g)g.stress=V(g.stress+5,0,100)end}},aim={'0HN','0HN'},done=function(g,m)return ac(m.cid)end},
{x={'0Id','0Id'},
o={{{'0Ie','0Ie'},function(g)g.cash=g.cash+65;cE(g,10)end},{{'0If','0If'},function(g,m)ei('Боцман Рябой','Pockmarked Boatswain',d(-1194),m.cid,72);bv(m.cid,25);g.cash=g.cash+20;cE(g,20)end}}}},
will={t={'0Ih','0Ih'},{x={'0Ii',
'0Ii'},o=js,start=function(m,a2)m.cid=a2 end,aim={'0Ij','0Ij'},weeks=10,done=function(g,m)return fv(g,m,10)end},
{x={'0Ik','0Ik'},
o={{{'0Il','0Il'},function(g,m)m.n=1;cE(g,6)end},{{'08J','08J'},function(g,m)m.n=2 end},{{'0Im','0Im'},function(g,m)m.n=3;g.stress=V(g.stress+10,0,100)end}},aim={'0In','0In'},days=56,done=function(g,m)return a.st.day-m.day>=56 end},
{x={'0Io','0Io'},
o={{{'0Ip','0Ip'},function(g)g.cash=g.cash+150;cE(g,10)end},{{'0Iq','0Iq'},function(g,m)if not mx(m.cid,'gift',nil,35)then return false end;g.hasRec=true;cE(g,22)end}}}},
canvas={t={'0Ir','0Ir'},{x={'0Is','0Is'},
o={{{'0It','0It'}}},start=function(m,a2)m.cid=ja(a2,2,function(b)return w.pop(b)>=400 end)end,aim={'0HN','0HN'},done=function(g,m)return ac(m.cid)end},{x={'0Iu',
'0Iu'},o={{{'0Iv','0Iv'},function(g,m)g.cash=g.cash+28;g.energy=N(5,g.energy-20);bv(m.cid,8);m.n=1 end},
{{'0Iw','0Iw'},function(g,m)fW(15);g.hasRec=true;m.n=2;cE(g,8)end},{{'0Ix','0Ix'},function(g,m)if not aA(g,30)then return false end;m.n=3;cE(g,18)end}},aim={'0Iy','0Iy'},days=168,done=function(g,m)return a.st.day-m.day>=168 end},
{x={'0Iz','0Iz'},
o={{{'0I+','0I+'},function(g)g.cash=g.cash+120;bv(W().town,20);cE(g,10)end},{{'0I-','0I-'},function(g)bv(W().town,35);cE(g,28)end}}}},exile={t={'0J0','0J0'},
{x={'0J1','0J1'},
o={{{'0J2','0J2'}},{{'0J3','0J3'},function(g)cE(g,6)end}},start=function(m,a2)m.cid=a2 end,aim={'0J4','0J4'},weeks=12,done=function(g,m)return fv(g,m,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0J5','0J5'},
o={{mark='honest',{'0J6','0J6'},function(g,m)m.n=1;bv(m.cid,25);g.traits.record=nil;fW(8)end},{{'0J7','0J7'},function(g,m)m.n=2;g.traits.record=nil;g.cash=g.cash+25;g.mood=N(0,g.mood-25)end},
{{'0J8','0J8'},function(g,m)m.n=3;g.stress=V(g.stress+8,0,100)end}},aim={'0J9','0J9'},days=168,here=true,done=function(g,m)return(m.localDays or 0)>=168 and ac(m.cid)end},{x={'0JA',
'0JA'},o={{{'0JB','0JB'},function(g,m)g.traits.foreign,g.traits.record=nil,nil;g.home=m.cid;ei('Пристав Ганс','Officer Hans',d(-1228),m.cid,60);cE(g,22)end},
{{'0JD','0JD'},function(g)g.traits.record=nil;g.cash=g.cash+40;cE(g,10)end}}}},land={t={'0JE','0JE'},{x={'0JF',
'0JF'},o=js,start=function(m,a2)m.home=a2;m.cid=ja(a2,1,function(b)return w.pop(b)>=400 end)end,
aim={'0JG','0JG'},done=function()return pw()<=70 end},{x={'0JH',
'0JH'},o={{{'0JI','0JI'},function(g,m)g.cash=g.cash+60;m.n=1;bv(m.home,-8)end},
{{'0JJ','0JJ'},function(g,m)m.n=2;g.energy=N(5,g.energy-15);bv(m.home,20);g.cash=g.cash+25 end},{mark='greedy',{'0JK','0JK'},function(g,m)m.n=3;cE(g,6)end}},aim={'0IG','0IG'},done=function()return pw()<=0 end},
{x={'0JL','0JL'},
o={{{'0JM','0JM'},function(g,m)ei('Сашка с межи','Sasha from next door',d(-1158),m.home,60);fW(10);cE(g,22)end},{{'0JN','0JN'},function(g,m)if not mx(m.home,'coop',nil,30)then return false end;g.hasRec=true end}}}},
legacy={t={'0JO','0JO'},{x={'0JP','0JP'},
o={{{'0JQ','0JQ'},function(g)cE(g,8)end},{{'0JR','0JR'},function(g,m)m.n=1 end}},start=function(m,a2)m.cid=a2 end,aim={'0JS','0JS'},weeks=10,done=function(g,m)return fv(g,m,10)end},
{x={'0JT','0JT'},
o={{{'0JU','0JU'},function(g)g.cash=g.cash+22 end},{{'0JV','0JV'},function(g)cE(g,16);g.hasRec=true end}},aim={'0JW','0JW'},days=168,done=function(g,m)return a.st.day-m.day>=168 end},
{x={'0JX','0JX'},
o={{{'0JY','0JY'},function(g,m)bv(m.cid,12);cE(g,25)end},{{'0JZ','0JZ'},function(g)cE(g,14);fW(6)end},{{'0Ja','0Ja'},function(g)cE(g,18)end}}}},second={t={'0Jb','0Jb'},
{x={'0Jc','0Jc'},
o={{{'0Jd','0Jd'}}},start=function(m,a2)m.cid=a2 end,aim={'0Je','0Je'},weeks=4,done=function(g,m)return fv(g,m,4)end},{x={'0Jf',
'0Jf'},o={{mark='crook',{'0Jg','0Jg'},function(g,m)g.cash=g.cash+30;m.n=1
if a.rnd(100)<=40 then dZ({case={'keep',60,21,3}},m.cid);a.note(d(-1259))end
end},{mark='greedy',{'0JK','0JK'},function(g)g.stress=V(g.stress+10,0,100)end},{mark='kind',{'0Ji','0Ji'},function(g,m)local o=ei('Гриша Сиплый','Hoarse Gregory',d(-1261),m.cid,70);o.role=d(-1261);g.energy=N(5,g.energy-15);m.n=2 end}},
aim={'0Jk','0Jk'},done=function(g)return(g.weeksExp or 0)>=26 end},{x={'0Jl',
'0Jl'},o={{{'0Jm','0Jm'},function(g,m)g.traits.record=nil;cE(g,m.n==2 and 30 or 20);g.hasRec=true end}}}},
house={t={'0Jn','0Jn'},{x={'0Jo','0Jo'},
o=js,start=function(m,a2)m.home=a2;m.cid=a2 end,aim={'0Jp','0Jp'},done=function(g,m)local c=lw(m.home);return not c or c.cond>=4 end},{x={'0Jq',
'0Jq'},o={{{'0Jr','0Jr'},function(g)g.cash=g.cash+35 end},
{{'0Js','0Js'},function(g,m)m.n=1;cE(g,8)end}},aim={'0Jt','0Jt'},done=function(g,m)local c=lw(m.home);return not c or c.cond>=8 end},{x={'0Ju',
'0Ju'},o={{{'0Jv','0Jv'},function(g,m)cE(g,25);if m.n==1 then ei('Господин Н.','Mr N.',d(-1274),m.home,75);g.cash=g.cash+60 else ei('Господин Н.','Mr N.',d(-1274),m.home,45)end end}}}},
stranger={t={'0Jx','0Jx'},{x={'0Jy','0Jy'},
o=js,start=function(m,a2)m.cid=a2 end,aim={'0Jz','0Jz'},done=function(g)return tI()and W().job~=nil end},{x={'0J+',
'0J+'},o={{{'0J-','0J-'},function(g,m)if not aA(g,10)then return false end;ei('Мария с рынка','Maria from the market',d(-1280),m.cid,66);cE(g,12)end},
{{'0K1','0K1'},function(g,m)ei('Мария с рынка','Maria from the market',d(-1280),m.cid,35)end},{{'0K2','0K2'},function(g)g.mood=N(0,g.mood-10)end}},aim={'0K3','0K3'},done=function(g)return(g.weeksExp or 0)>=26 end},
{x={'0K4','0K4'},
o={{{'0K5','0K5'},function(g)g.traits.foreign=nil;cE(g,25)end}}}},sibling={t={'0K6','0K6'},{x={'0K7',
'0K7'},o=js,start=function(m,a2)m.cid=ja(a2,2);m.cid2=ja(m.cid,3)end,aim={'0K8','0K8'},done=function(g,m)return ac(m.cid)end},
{x={'0K9','0K9'},o={{{'0KA','0KA'},function(g,m)if not aA(g,10)then return false end;m.cid=m.cid2 end},
{{'0KB','0KB'},function(g,m)g.energy=N(5,g.energy-35);fW(4);m.cid=m.cid2 end},{{'0KC','0KC'},function(g,m)m.cid=m.cid2
if(g.stats[5]or 5)<6 then g.stress=V(g.stress+12,0,100);a.note(d(-1293))end
end}},aim={'0KE','0KE'},done=function(g,m)return ac(m.cid)end},{x={'0KF',
'0KF'},o={{{'0KG','0KG'},function(g,m)local E6=ei('Сестра Нина','Sister Nina',d(-1297),m.cid,90);cE(g,35)
C2(m.cid,E6)a.note(d(-1298))end},{{'0KJ','0KJ'},function(g,m)ei('Сестра Нина','Sister Nina',d(-1297),m.cid,85);cE(g,25);g.cash=g.cash+25 end}}}},
}cq.STORIES=nm
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))end
cq.sums=cl
local function cV(y)local m=a.st.story or{}local b=a.st.towns[m.cid or 0]local F=G(y):gsub('{c}',b and w.name(b)or'?'):gsub('{n}',tostring(m.n or''))
F=F:gsub('<([^<>|]*)|([^<>|]*)>',W().sex==2 and'%2'or'%1')return cl(F)end
function cq.def()local m=a.st.story;return m and nm[m.id]end
function cq.chapter()local v=cq.def();return v and v[a.st.story.ch]end
function cq.originTitle()local D=ju[a.st.hero.origin or 0];return D and G(D.t)end
function cq.start(z,a2)if not nm[z]then a.st.story=nil;return end
local m={id=z,ch=1,day=a.st.day,wk=0,pend=true}a.st.story=m
if nm[z][1].start then nm[z][1].start(m,a2)end
end
function cq.check()local m,c=a.st and a.st.story,a.st and a.st.hero
if not m or not c or c.dead or m.ended or m.off or m.pend then return false end
local o=cq.chapter()if not o or not o.done or not o.done(g,m)then return false end
m.ch=m.ch+1;m.pend=true
return true
end
function cq.tick()local m=a.st and a.st.story
if not m or not a.st.hero or a.st.hero.dead then return end
cq.check()local ax=s.stack[#s.stack]if m.pend and not m.off and ax and not s.bare[ax[1]]and ax[1]~='story'then s.go('story')end
end
function cq.choose(f)local m,o=a.st.story,cq.chapter()if not m or not m.pend or not o then return end
local D=o.o[f]if not D then return false end
if D[2]and D[2](g,m)==false then return false end
a.Self.touch()m.pend=false
m.day,m.wk,m.localSh,m.localDays=a.st.day,W().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,cq.def().t,D[1])if not o.done then
m.ended=true
a.news({'0KK','0KK'},0,cq.def().t)end
return true
end
function cq.aimText()local m,o=a.st.story,cq.chapter()if not m or not o then return nil end
if m.ended then return d(-1301)end
if m.pend then return d(-1302)end
local i=o.aim and cV(o.aim)or''if o.weeks then i=i..' · '..mY(m)..'/'..o.weeks*6 ..d(-1303)end
if o.days then i=i..' · '..(o.here and(m.localDays or 0)or a.st.day-m.day)..'/'..o.days..d(-1304)end
return i
end
function cq.traitLines(c)local F={}for C,f in ipairs({'scar','shell','record','foreign'})do
if c.traits and c.traits[f]and jx[f]then F[#F+1]={G(jx[f][1]),G(jx[f][2])}end
end
local c0=a.BodyParts
if c0 and c.body then
for C,O in ipairs(c0.lines(c))do if O[3]then F[#F+1]={O[1],O[2]}end end
local co=c0.closed(c)if co~=''then F[#F+1]={d(-1305),co}end
end
local aQ=a.Self
if aQ and a.st.hero==c then
local b=a.Hero.town()local a1={}for C,g in ipairs(aQ.regardParts(b))do a1[#a1+1]=g[2]..(g[1]>0 and' +'or' ')..g[1]end
F[#F+1]={a.F(d(-1306),aQ.meetWord(aQ.regard(b))),#a1>0 and d(-1307)..table.concat(a1,', ')..'.'or d(-1308)}local K,j=0,{}
for C,i in ipairs(aQ.assets(c))do K=K+i[2];j[i[1]]=(j[i[1]]or 0)+1 end
local bF,k={},0
for fZ in d(-1309):gmatch('[^|]+')do
k=k+1
local o=j[({'home','house','plot','biz','car','paper'})[k]]
if o then bF[#bF+1]=o>1 and fZ..' '..o or fZ end
end
F[#F+1]={a.F(d(-1310),a.money(K)),(#bF>0 and a.cap(table.concat(bF,', '))..'. 'or'')..d(-1311)}
local aM={}local Fu=aQ.tags(c)local r,k=d(-1312),0
for fZ in r:gmatch('[^|]+')do
k=k+1
if Fu[({'honest','crook','kind','cruel','brave','coward','generous','greedy'})[k]]then aM[#aM+1]=fZ end
end
if#aM>0 then F[#F+1]={d(-1313),a.cap(table.concat(aM,', '))..'.'}end
end
return F
end
function cq.pickTown(k)local D=ju[k]or ju[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
function cq.begin(k,av)local D=ju[k]or ju[1]local a2=cq.pickTown(k)local c=E.new(a2,av)c.origin,c.born=k,a2
if D.foreign then
c.born=ja(a2,99)local bn=J.natOf(a.st.towns[a2])for z,b in ipairs(a.st.towns)do if J.natOf(b)~=bn then c.born=z;break end end
end
if D.go then
if c.cash%P>0 then a.pay('hero','world',c.cash%P,'story')end
D.go(g,a2)end
a.Self.touch()cq.start(D.story,a2)a.news({'0KY','0KY'},0,D.t,w.pair(a.st.towns[a2]))return c
end
function cq.repay()
local c=W()local K=L(c.debt or 0,c.cash,10*P)if K<=0 then return a.note(d(-1315))end
a.pay('hero','world',K,'debt')c.debt=c.debt-K
if c.debt<=0 then c.debt=nil;a.news({'0Ka','0Ka'},0)end
end
local U=a.Create
s.bare.origin,s.plain.origin=true,true
ar.origin=function()return{{'img',10,function(u)s.bold(16,12,d(-973),24);u:line(0,50,480,50);u:line(0,51,480,51)s.text(16,62,d(-1317),18)
local mJ=7
local g0=(#ju+mJ-1)//mJ
U.opage=V(U.opage or 1,1,g0)local i=(U.opage-1)*mJ+1
for f=i,L(#ju,i+mJ-1)do
local D=ju[f]local n=92+(f-i)*80
local bm=U.origin==f
s.round(8,n,464,74);s.hit(8,n,464,74,function()U.origin=f end)
if bm then u:rect(11,n+3,458,68);u:rect(12,n+4,456,66);s.fill(18,n+14,10,10)end
s.bold(bm and 36 or 20,n+8,G(D.t),21)s.text(20,n+42,cl(G(D.d)),17)end
s.round(8,662,150,46);s.chevron(30,685,true);s.mid(28,130,674,d(-780),20)s.hit(8,662,150,48,function()U.opage=(U.opage-2)%g0+1 end)
s.mid(0,480,674,U.opage..' / '..g0,20)s.round(322,662,150,46);s.foot(322,662,150,46);s.chevron(450,685);s.mid(322,130,674,d(-781),20)s.hit(322,662,150,48,function()U.opage=U.opage%g0+1 end)s.btn(8,722,146,63,d(-772),function()s.back()end)
s.btn(164,722,306,63,d(-1318),function()a.begin(U.year,nil,U.p,U.origin,U.code,U.nations)end,true)end}}end
ar.story=function()local m,o=a.st.story,cq.chapter()if not m or not m.pend or not o then return{{'h',d(-1319)},{'t',cq.aimText()or''}}end
local v=cq.def()local e={{'h',G(v.t)},{'s',d(-1320)..m.ch..d(-1321)..#v},{'gap',6},{'t',cV(o.x)},{'gap',10}}if m.id=='rebuild'and m.ch==2 then
local v=a.Civic.scales(a.st.towns[m.home])e[#e+1]={'s',a.F(d(-1322),v.clean,v.care,v.safe)}
end
for f,D in ipairs(o.o)do
local lk
if m.id=='rebuild'and m.ch==2 then
local bo=W().cash-(f==3 and 5 or 15)*P
lk=bo>=0 and d(-1323)..' '..a.money(bo)or d(-1324)..' '..a.money(-bo)local b=a.st.towns[m.home]local I=({'clean','care','safe'})[f]
local bw,p7=a.Civic.scales(b)[I],a.Civic.scales(b,({'water','clinic','patrol'})[f])[I]lk=bw..' → '..p7..' · '..lk
end
e[#e+1]={'b',cl(G(D[1])),function()if cq.choose(f)then
a.save();s.back()if m.id=='rebuild'and m.ch==2 then s.go('local_history',m.home)end
end
end,lk}end
e[#e+1]={'gap',10}if m.ch==1 and not(o.done and#o.o>1)then
e[#e+1]={'b',d(-1325),function()m.off=true;m.pend=false;s.back()end}elseif o.done then
e[#e+1]={'b',d(-1326),function()m.off=true;s.back()end}
end
return e
end
ar.fate=function()local c=W()local m,o=a.st.story,cq.chapter()local e={{'h',d(-1327)},{'s',cq.originTitle()or''}}if m and o then
e[#e+1]={'gap',6}e[#e+1]={'t',G(cq.def().t)}e[#e+1]={'s',cV(o.x)}
if not m.pend then e[#e+1]={'note',d(-1328)..cq.aimText()}end
if m.off then
e[#e+1]={'b',d(-1329),function()m.off=false;if m.ch==1 and not m.pend and not m.wk then m.pend=true end;cq.tick()end}elseif not m.ended then
if m.pend then e[#e+1]={'b',d(-1330),s.link('story')}end
if m.cid and m.cid~=c.town and o.aim and G(o.aim):find('{c}',1,true)then
e[#e+1]={'b',d(-1331),function()s.mapAt(a.st.towns[m.cid])end}
end
e[#e+1]={'b',d(-1332),function()m.off=true end}end
end
if c.debt then
e[#e+1]={'gap',6}e[#e+1]={'r',d(-1333),a.money(c.debt)}e[#e+1]={'b',a.F(d(-1334),a.money(L(c.debt,10*P))),cq.repay,nil,c.cash<=0 and d(-1335)or nil}
end
for C,cT in ipairs(cq.traitLines(c))do
e[#e+1]={'gap',6};e[#e+1]={'t',cT[1]};e[#e+1]={'s',cl(cT[2])}end
if c.things then
for z,j in pairs(c.things)do if j and z<=17 then e[#e+1]={'r',d(-1336),a.cap(a.Things.name(z))}end end
end
return e
end
end
do
local a=Sim
local d,ae,w,E,T,s,ap,am=a.L,a.K,a.Town,a.Hero,a.A,a.U,a.Iso,a.Scene
local ar=s.screens
local a7,L,N,V=math.floor,math.min,math.max,a.clamp
local P=40
local aO={}a.House=aO
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))end
local u2={{'b',{'0Kv','0Kv'},14,{'0Kw','0Kw'}},{'k',{'0Kx','0Kx'},20,{'0Ky','0Ky'}},
{'l',{'0Kz','0Kz'},18,{'0K+','0K+'}},{'o',{'00j','00j'},28,{'0K-','0K-'}},{'w',{'00T','00T'},48,{'0L0','0L0'}},
{'n',{'0L1','0L1'},30,{'0L2','0L2'}},{'g',{'0L3','0L3'},30,{'0L4','0L4'}},{'f',{'0L5','0L5'},36,{'0L6','0L6'}},
{'r',{'0L7','0L7'},26,{'0L8','0L8'}},{'d',{'0L9','0L9'},34,{'0LA','0LA'}},
{'s',{'0LB','0LB'},70,{'0LC','0LC'},true},{'p',{'0LD','0LD'},95,{'0LE','0LE'},true},
{'a',{'00e','00e'},36,{'0LF','0LF'},true,nil,true},{'c',{'0LG','0LG'},55,{'0LH','0LH'},true,1905,true},
}local ie={}for C,v in ipairs(u2)do ie[v[1]]=v end
local ve={{'s',{'0LI','0LI'},24,{'0LJ','0LJ'},nil,{'0LK','0LK'}},{'o',{'0LL','0LL'},30,{'0LM','0LM'},nil,{'0LN','0LN'}},
{'f',{'0LO','0LO'},22,{'0LP','0LP'},nil,{'0LQ','0LQ'}},{'y',{'0LR','0LR'},18,{'0LS','0LS'},1925,{'0LT','0LT'}},
}local u0={{'0LU','0LU'},{'0LV','0LV'},{'0LW','0LW'}}local oR={0,60,210}local ka={}for C,az in ipairs(ve)do ka[az[1]]=az end
local Au,rl,rk=12,5,5
local id={hut={{'kb'},{'kb',up='g'},{'kbw'},{'b'},{'klb'}},house={{'kl','b'},{'kl','bb',up='s'},{'kl','b','e'},{'kb','kb'}},
rows={{'rrrr','rrrr'},{'ddddd'},{'rrrrr','rrrrr',up='s'},{'srrr','rrrr'}},tenement={{'rrrr','rrrr','rrrr'},{'rrr','rrr','rrr','rrr',up='w'},{'rrrr','rrrr','rrrr',up='g'},{'rrr','rrr','rrr','rrr'}},block={{'rrrrr','rrrrr','rrrrr',up='spw'},{'rrr','rrr','rrr','rrr','rrr',up='spw'},{'rrrr','rrrr','rrrr','rrrr',up='spw'}},
farm={{'WWF'}},fishery={{'FWN'}},sawmill={{'ppF'}},mine={{'BMF','f'}},workshop={{'pF','f'}},factory={{'MYYF','fNB'}},plant={{'MMYYF','MYYYB','ffNff'}},market={{'CCCCG'}},offices={{'fff','fff'}},shop={{'sF'}},store={{'sssN','sssF','ff'}},tavern={{'AAkF','rr'}},cafe={{'AAk'}},restaurant={{'AAAk','ff'}},
inn={{'AkN','rrr'}},bank={{'NNO','ff'}},bath={{'aaB'}},church={{'AAAT','U'}},club={{'AAVk'}},cinema={{'AAAV','fN'}},theatre={{'AAAV','fff'}},library={{'ooo','of'}},stadium={{'DPPPD'}},park={{'GLQSE'}},school={{'JJJk','JJf'}},college={{'JJJZ','AAf'}},university={{'AAAZ','ooof','ffff'}},
clinic={{'NH'}},hospital={{'NHIXB','HHHRZ','HHHHf'}},pharmacy={{'sF','Z'}},townhall={{'NAAf','ffff'}},post={{'NFF','f'}},police={{'NKKK','ff'}},fire={{'cccB','rrU'}},court={{'NAAf','ff'}},paper={{'ppf','ff'}},station={{'AANA','kf'}},depot={{'ccAN'}},port={{'FFFN','f'}},
}local vk=a.data(180,0,26,{A=1,T=2,U=3,J=4,H=5,I=6,K=7,N=8,F=9,O=10,V=11,Z=12,B=13,W=14,M=15,Y=16,R=17,X=18,G=19,Q=20,S=21,E=22,L=23,C=24,D=25,P=26})local oU=a.data(206,4,4,nil)local function i5(b,k)return b.id*1000+k end
local function e1(l)local j=0;for x=1,#l do j=j+#l[x]end;return j end
local function bW(l,cy)local j=0
for x=1,#l do local C,o=l[x]:gsub(cy,'');j=j+o end
return j
end
local function xl(l)return bW(l,'[rdsp]')end
local function b6(Z,cy)if cy=='p'then return a.year()>=1912 end
if cy=='w'then return a.year()>=1925 end
if cy=='g'then local f=ae.list[Z.k or 0];return f~=nil and f.garden==true end
return Z.up:find(cy,1,true)~=nil
end
local function tB(Z,x,o)return tonumber((Z.ql and Z.ql[x]or''):sub(o,o))or 1 end
local function Cs(Z)local j=0;for x=1,#Z.r do for o=1,#Z.r[x]do j=j+tB(Z,x,o)-1 end end;return j end
local function ye(cy)local v=ie[cy];return v and v[3]*P or 0 end
local j5,uO=14000,140
local uE={offices=130,hut=80,rows=120,tenement=160,block=180,church=150,school=150,college=150,university=150,hospital=150,townhall=150,court=150,bank=150,police=150,post=130,theatre=150,station=150,
mine=130,factory=130,plant=130,sawmill=110}local function Ct(cy,f)if ie[cy]then return ye(cy)end
local h=cy:find('%u')and vk:get(cy)if h then return h[3]*100 end
return a.Biz and a.Biz.fitting(cy,f)or 0
end
local function ej(bZ,f,eH)
local y=0
eH=eH or f.open and 35 or uE[f.id]or 100
for x=1,#bZ do
for o in bZ[x]:gmatch('.')do y=y+j5*(x==1 and uO or 100)//100*eH//100+Ct(o,f)end
end
return y
end
local function r0(cD)local y=0;for o in(cD or''):gmatch('.')do y=y+(ka[o]and ka[o][3]or 0)*P end;return y end
local vi={}function ae.worth(f)local y=vi[f.id]if not y then local Q=id[f.id];y=Q and ej(Q[1],f)+r0(Q[1].up)or false;vi[f.id]=y end
return y or nil
end
local uU=setmetatable({},{__mode="k"})function w.loc(b)local Y=a.st and a.st.day or 0
local o=uU[b]if not o or o[1]~=Y then o={Y,a.px(V(70+w.pop(b)//60,70,170)*100)//100};uU[b]=o end
return o[2]end
local function o8(y,b)local O=w.loc(b);return y//100*O+y%100*O//100 end
aO.byLoc=o8
function w.cost(b,f)return o8(ae.cost(f),b)end
local function Cl(b,k,bL)return L(bL,2+a.hash(a.st.seed,i5(b,k),77)%4)end
function aO.drawn(f)return id[f.id]~=nil end
local function jf(b,k)local f,g=w.at(b,k)local Q=id[f.id]or id.hut
local eK=Q[((f.v or 1)-1)%#Q+1]or Q[1]local Z={k=g&63,r={},up='',inv=0,m=0,w=0,q=Cl(b,k,f.cap)}
for x=1,#eK do Z.r[x]=eK[x]end
local aP=a.st.plans and a.st.plans[i5(b,k)]if aP and aP.k==Z.k then Z.r={};for x=1,#aP.r do Z.r[x]=aP.r[x]end end
local cU=a.year()for o in(eK.up or''):gmatch('.')do if ka[o]and(not ka[o][5]or cU>=ka[o][5])then Z.up=Z.up..o end end
return Z
end
local function dt(b,k)local hn=a.st.houses
local Z=hn and hn[i5(b,k)]if Z and Z.k==b.plots[k]&63 then return Z end
end
local function lN(b,k)return dt(b,k)or jf(b,k)end
local function hR(b,k)local ab=a.st.hero.home;return ab~=nil and ab.own==true and ab.town==b.id and ab.plot==k end
local function hJ(b,k)local Z=dt(b,k)if not Z then
local f,g=w.at(b,k)Z=jf(b,k)if a.st.plans then a.st.plans[i5(b,k)]=nil end
local fS=f.cap==0 and a.Biz and a.Biz.cells(b,k)or''for o in fS:gmatch('.')do
local ax=Z.r[#Z.r]if#ax<rl and(#Z.r==1 or#ax<#Z.r[#Z.r-1])then Z.r[#Z.r]=ax..o
elseif#Z.r<rk then Z.r[#Z.r+1]=o end
end
if f.cap<=8 and w.numOf(g)>0 and not hR(b,k)then Z.m,Z.q=1,L(f.cap,w.numOf(g))end
a.st.houses=a.st.houses or{}a.st.houses[i5(b,k)]=Z
end
Z.own=w.ownerOf(b.plots[k])==2 or nil
return Z
end
aO.ensure=hJ
local function qx(b,k,j)local g=b.plots[k]local ay=w.numOf(g)if j==ay then return end
a.st.outside=a.st.outside+ay-j
b.plots[k]=g&~(255<<8)|j<<8
w.touch(b)end
local function dy(b,k,Z,cA,f)if f.cap>8 then return nil end
if w.condOf(b.plots[k])<3 then return 0 end
if Z.m==1 and not cA then return L(f.cap,Z.q or 3)end
return L(f.cap-(cA and 1 or 0),bW(Z.r,'r')+4*bW(Z.r,'d'))end
local function kP(b,k,Z,gU)if not w.isOpen(b,k)then return end
local f,g=w.at(b,k)local r=dy(b,k,Z,hR(b,k),f)if not r then return end
local j=w.numOf(g)if j>r or gU and j<r then qx(b,k,r)end
end
local function hN(b,k,cA)local f,g=w.at(b,k)if not f or f.cap==0 or w.stageOf(g)~=0 then return 0 end
local a0=w.condOf(g)if a0<3 then return 0 end
local Z=dt(b,k)local fp=(ae.cost(f)+(Z and Z.inv or 0))//500
local yY=70+a0*3
local g_=w.numOf(g)if f.cap>8 then
local n=fp*g_//f.cap*yY//100
if cA then local j=e1((Z or jf(b,k)).r);n=n*(j-1)//j end
return n
end
Z=Z or jf(b,k)local r=dy(b,k,Z,cA,f)local n
if Z.m==1 and not cA then
n=fp*(b6(Z,'f')and 102 or 85)//100
else
local sC=b6(Z,'f')and 120 or 100
local bA=w.pop(b)local K=(bW(Z.r,'r')*100+bW(Z.r,'d')*150)*sC//100+bW(Z.r,'s')*(bA<150 and 70 or bA<1500 and 110 or 140)+bW(Z.r,'p')*(b6(Z,'p')and 150 or 110)if K==0 then return 0 end
n=fp*K//(e1(Z.r)*100)
if n>fp*5//4 then n=fp*5//4 end
end
if r>0 then n=n*L(g_,r)//r end
return n*yY//100
end
aO.income=hN
local function pL()local q=a.st
local ab=q and q.hero and q.hero.home
if not(ab and ab.own)then return end
local b=q.towns[ab.town]if not w.isOpen(b,ab.plot)then return end
local f=w.at(b,ab.plot)if not f or f.cap==0 then return end
return lN(b,ab.plot),b,ab.plot
end
local j8={bed='b',kitchen='k',living='l',books='o',work='w',nursery='n',gym='g',office='f',rent='r',dorm='d',shop='s',plant='p',bath='a',garage='c'}
local vf={stove='s',garden='g',furn='f',power='p',pipes='w'}function aO.has(ai)local Z=pL()if not Z then return false end
if vf[ai]then return b6(Z,vf[ai])end
return j8[ai]~=nil and bW(Z.r,j8[ai])>0
end
local oa,Gc,jn,tH=w.price,w.fix,w.yield,w.rent
local function uf(b,k)local y=a.st.wall and a.st.wall[i5(b,k)]return y and y//8==b.plots[k]&63 and y%8 or nil
end
aO.wallOf=uf
function aO.walls()return oU end
function aO.setWall(b,k,r)a.st.wall=a.st.wall or{};a.st.wall[i5(b,k)]=(b.plots[k]&63)*8+r end
function w.wear(b,k)local r=uf(b,k);return r and oU:get(r)[3]or 100 end
function aO.cost(b,f,bZ,r)return o8(ej(bZ,f,r and oU:get(r)[2])+(f.cap>0 and r0(((id[f.id]or id.hut)[1]).up)or 0),b)end
function aO.plan(f)return(id[f.id]or id.hut)[1]end
local function lS(b,k)local f=w.at(b,k)local Z=dt(b,k)local r=uf(b,k)return o8(Z and ej(Z.r,f,r and oU:get(r)[2])+r0(Z.up)or ae.cost(f),b)end
function w.price(b,k)local f,g=w.at(b,k)local y
if not f or w.condOf(g)==0 then y=oa(b,k)
else
y=lS(b,k)//100*(30+w.condOf(g)*7)if w.stageOf(g)==2 then y=y//5*3 end
y=y+w.land(b)end
local fu=w.spot(b,k)return y//100*fu+y%100*fu//100
end
function w.fix(b,k)return w.at(b,k)and lS(b,k)//25 or 0 end
function w.yield(b,k)local f,g=w.at(b,k)
if not f then return 0 end
if f.id=='offices'then
if w.stageOf(g)~=0 or w.condOf(g)<3 then return 0 end
local bA=w.pop(b)return w.price(b,k)//500*(bA<600 and 80 or bA<3000 and 100 or 125)//100
end
if f.cap==0 then
local n=jn(b,k)if n>0 then local Z,gw=pL();if Z and gw==b and bW(Z.r,'f')>0 then n=n+n//20 end end
return n
end
if w.ownerOf(g)~=2 then return jn(b,k)end
return hN(b,k,false)end
function w.rent(b,f,k)local y=tH(b,f,k)local Z=k and dt(b,k)if Z and Z.inv>0 then y=y+y*#Z.up*3//100 end
return y
end
local function ur(f)return f.cap>0 and f.cap<=30 end
local function kJ(b,k,K)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return false end
if w.ownerOf(b.plots[k])~=2 then a.note(d(-656));return false end
if w.condOf(b.plots[k])<4 then a.note(d(-1433));return false end
if c.cash<K then a.note(d(-1434)..a.money(K-c.cash)..'.');return false end
return true
end
local function xT(Z)return e1(Z.r)-xl(Z.r)end
local function EW(b,k,x,o,cy)local Z=hJ(b,k)local f=w.at(b,k)
local aI,v=Z.r[x],ie[cy]local ay=aI and aI:sub(o,o)if not v or not ay or ay==''or ay==cy then return false end
if v[7]and not ur(f)then a.note(d(-1435));return false end
if v[6]and a.year()<v[6]then a.note(d(-1436)..v[6]..d(-1437));return false end
if v[5]and x>1 then a.note(d(-1438));return false end
local Da,cp=cy:find('[rdsp]')~=nil,ay:find('[rdsp]')~=nil
if Da and not cp and hR(b,k)and xT(Z)<=1 then a.note(d(-1439));return false end
local K=v[3]*P
if not kJ(b,k,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=aI:sub(1,o-1)..cy..aI:sub(o+1)Z.inv=N(0,Z.inv+K-ye(ay))E.fx({mood=3})kP(b,k,Z)return true
end
local function pb(Z,f,x,ew)local l=Z.r
if not(ur(f)and e1(l)<Au or ew and e1(l)<rl*rk)then return false end
if x==#l+1 then return x<=rk end
return l[x]~=nil and#l[x]<(x==1 and rl or#l[x-1])end
local function rx(b,f,x)return j5*(x==1 and uO or 100)//100*(uE[f.id]or 100)//100*w.loc(b)//100 end
local function vp(b,k,x)local f=w.at(b,k)local Z=hJ(b,k)local K=rx(b,f,x)if not pb(Z,f,x,f.cap==0 and a.Biz and a.Biz.of(b,k))or not kJ(b,k,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.r[x]=(Z.r[x]or'')..'e'
Z.inv=Z.inv+K
a.note((x>1 and d(-1440)or d(-1441))..e1(Z.r)..'.')return true
end
local function tc(b)return w.pop(b)>=600 end
local function zA(az,b)if az[1]=='s'then return not tc(b)and d(-1442)or a.year()>=1950 and d(-1443)or a.T(az[2])end
return a.T(az[2])end
local function EV(b,k,x,o,p)local Z=hJ(b,k)local f=w.at(b,k)
local v=ie[Z.r[x]:sub(o,o)]local bw=tB(Z,x,o)if not v or p<=bw then return false end
if p==3 and(f.id=='hut'or aO.wallOf(b,k)==1)then a.note(d(-1444));return false end
local K=v[3]*P*(oR[p]-oR[bw])//100
if not kJ(b,k,K)then return false end
a.pay('hero',{b.id,'biz'},K,'build')Z.ql=Z.ql or{}local aI=Z.ql[x]or''while#aI<#Z.r[x]do aI=aI..'1'end
Z.ql[x]=aI:sub(1,o-1)..p..aI:sub(o+1)Z.inv=Z.inv+K
E.fx({mood=3})return true
end
local function BS(b,k,cy)
local az=ka[cy]local Z=hJ(b,k)if b6(Z,cy)then return false end
if az[5]and a.year()<az[5]then a.note(d(-1436)..az[5]..d(-1437));return false end
if not kJ(b,k,az[3]*P)then return false end
a.pay('hero',{b.id,'biz'},az[3]*P,'build')Z.up=Z.up..cy
Z.inv=Z.inv+az[3]*P
E.fx({mood=8})a.note(zA(az,b)..d(-1445))return true
end
local function Ck(b,k)local q,c=a.st,a.st.hero
local Z=lN(b,k)if not(hR(b,k)and c.town==b.id and bW(Z.r,'w')>0)then return false end
if c.did.bench==q.day then a.note(d(-1446));return false end
local gJ=E.tire(15)if c.energy<gJ+5 then a.note(d(-1447));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local K=16+c.skill//4+a.rnd(8)if b.folk<K then a.note(d(-1448));return false end
q.min=q.min+180
c.energy=c.energy-gJ
c.did.bench=q.day
a.pay({b.id,'folk'},'hero',K,'wages')c.bench=(c.bench or 0)+1
local wP=c.bench%4==0 and c.skill<60
if wP then c.skill=c.skill+1 end
a.note(d(-1449)..a.money(K)..(wP and d(-1450)or''))
return true
end
local function FL(b,k)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if not w.isOpen(b,k)then a.note(d(-1451));return end
local Z=hJ(b,k)if hR(b,k)then return end
if xT(Z)==0 then a.note(d(-1452));return end
Z.m=0
c.home={town=b.id,plot=k,own=true}
kP(b,k,Z)a.note(d(-662))end
local function zC(b,k,bM)local c=a.st.hero
if c.town~=b.id then a.note(d(-930));return end
if w.condOf(b.plots[k])<3 or not w.isOpen(b,k)then a.note(d(-1453));return end
local Z=hJ(b,k)local cA=hR(b,k)if cA then c.home=nil end
Z.m=bM
kP(b,k,Z)a.note(cA and d(-1454)or bM==1 and d(-1455)or d(-1456))
end
local function eh(z,a5)local i=T.by[z]if not i then return end
local e9=i.run
i.run=function(c,b,k,h)local bj=(z=='sell_home'or z=='move_in')and(z=='sell_home'and c.home.plot or h or(T.ownHome(b)))or h
local F=e9(c,b,k,h)a5(b,bj)return F
end
end
local function rQ(b,k)local f=w.at(b,k);if f and f.cap>0 then local Z=hJ(b,k);if hR(b,k)then Z.m=0;kP(b,k,Z)end end end
local function yW(b,k)local Z=dt(b,k);if Z then Z.own=nil;if Z.inv==0 then a.st.houses[i5(b,k)]=nil end end end
eh('buy',rQ);eh('buy_home',rQ);eh('move_in',rQ)eh('sell',yW);eh('sell_home',yW)local function b2()local hn,Q=a.st.houses,{}if hn then for I in pairs(hn)do Q[#Q+1]=I end end
table.sort(Q)return Q
end
local function an(t)a.Self.apply(t,{why='tired',from='world'})end
if am then
am.def('house_lodger',{t={'0Mn','0Mn'},x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function()an({mood=20,fame=2});return d(-1460)end},{function()return cl(d(-1461))end,function()
local b=E.town()if b.folk>=6*P then a.pay({b.id,'folk'},'hero',6*P,'profit')end
an({mood=4});return d(-1462)end},{{'0Mt','0Mt'},function()an({mood=-4});return d(-1464)end}}})
end
a.on('week',function()local q,c=a.st,a.st.hero
if not c or c.dead then return end
local gl=q.day//7
local gw=q.towns[c.town]for k=1,#gw.plots do
local g=gw.plots[k]if g>>16&3==2 and g>>6&3==0 and ae.list[g&63]and ae.list[g&63].cap>0 and not dt(gw,k)then hJ(gw,k)end
end
local lw=0
for C,I in ipairs(b2())do
local Z=q.houses[I]local b,k=q.towns[I//1000],I%1000
local g=b and b.plots[k]or 0
local aP=g>>16&3==2
local hP=ae.list[g&63]if g&63~=Z.k or w.condOf(g)==0 or not aP and Z.inv==0 or not aP and hP and hP.cap==0 then q.houses[I]=nil
elseif hP and hP.cap==0 then
elseif not aP then Z.own=nil
else
Z.own=true
lw=lw+1
local f=w.at(b,k)local cA=hR(b,k)if cA and Z.m~=0 then Z.m=0 end
local a0=w.condOf(g)local r=w.isOpen(b,k)and dy(b,k,Z,cA,f)if r then
local j=w.numOf(g)
if a0<3 and j>0 then
qx(b,k,0)a.news({'0Mv','0Mv'},0,w.pair(b))elseif j>r then qx(b,k,r)elseif j<r then
local o=w.scan(b)local aX=35+a0*5+(b6(Z,'f')and 10 or 0)-(o.cap-o.res>o.cap//4 and 20 or 0)
if a.hash(q.seed,gl,I,78)%100<aX then
qx(b,k,r)a.news({'0Mw','0Mw'},0,w.pair(b))end
end
if Z.m~=1 and w.numOf(b.plots[k])>0 then
Z.w=(Z.w or 0)+(bW(Z.r,'d')>0 and 3 or 2)
if Z.w>=288 then
Z.w=0
if a0>1 then
b.plots[k]=w.setCond(b.plots[k],a0-1);w.touch(b)a.news({'0Mx','0Mx'},0,w.pair(b),a0-1)
end
end
end
end
if cA then
local n=hN(b,k,true)if n>0 and b.folk>=n then
a.pay({b.id,'folk'},'hero',n,'profit')a.news({'0My','0My'},0,a.money(n))end
end
if gl%4==0 and lw>1 then
local iD=L(c.cash,4*P)
if iD>0 then a.pay('hero',{b.id,'gov'},iD,'tax')end
end
end
end
local Z,b=pL()if Z and b.id==c.town then
local A=a.month()local yO=bW(Z.r,'o')if yO>0 and c.skill<70 then c.skill=L(70,c.skill+L(2,yO))end
local wV=(bW(Z.r,'g')>0 and 1 or 0)+(b6(Z,'s')and(A>=11 or A<=3)and 1 or 0)+(b6(Z,'w')and 2 or 0)+(b6(Z,'y')and 1 or 0)
if wV>0 then E.fx({health=wV})end
if b6(Z,'g')and A>=5 and A<=10 and c.stock<12 then c.stock=c.stock+2 end
end
end)a.on('night',function(cZ)local c=a.st.hero
if cZ~='home'or not c or c.dead then return end
local Z,b=pL()if not Z or b.id~=c.town then return end
local l=Z.r
if bW(l,'b')==0 and c.energy>85 then c.energy=85 end
local c4=(bW(l,'l')>0 and 2 or 0)+(b6(Z,'p')and 2 or 0)+(b6(Z,'o')and 1 or 0)+math.min(3,Cs(Z)//2)+(bW(l,'g')>0 and 1 or 0)+(bW(l,'a')>0 and 3 or 0)-(bW(l,'p')>0 and 2 or 0)if c4~=0 then E.fx({mood=c4})end
if bW(l,'k')>0 then E.fx({food=5})end
if bW(l,'a')>0 or b6(Z,'w')then c.clean=100 end
end)local ad,eo=ap.path,ap.mark
local function bi(h,n,r,c)ad({h,n,h+r,n,h+r,n+c,h,n+c,h,n});eo({h,n,h+r,n,h+r,n+c,h,n+c})end
local function ce(h,n,r,c)
local g,bX={},false
if r>=c then for f=0,c-1 do local i,e=h,h+r-1;if bX then i,e=e,i end;bX=not bX;g[#g+1]=i;g[#g+1]=n+f;g[#g+1]=e;g[#g+1]=n+f end
else for f=0,r-1 do local i,e=n,n+c-1;if bX then i,e=e,i end;bX=not bX;g[#g+1]=h+f;g[#g+1]=i;g[#g+1]=h+f;g[#g+1]=e end end
ad(g);eo({h,n,h+r-1,n,h+r-1,n+c-1,h,n+c-1})end
local function gh(h,n,r,c,cc)ap.hatch(h,n,h+r,n,h+r,n+c,h,n+c,cc or 3)end
local function bZ(h,n,r,c,cc)ap.hatch(h,n,h,n+c,h+r,n+c,h+r,n,cc or 3)end
local function hg(h,n,l)local g,bX={},false
for f=-l,l do local p=a7((l*l-f*f)^0.5+0.5);local i,e=h-p,h+p;if bX then i,e=e,i end;bX=not bX;g[#g+1]=i;g[#g+1]=n+f;g[#g+1]=e;g[#g+1]=n+f end
ad(g);eo({h-l,n-l,h+l,n-l,h+l,n+l,h-l,n+l})end
local function d4(h,n,l)local g={};for f=0,10 do local i=f*math.pi/5;g[#g+1]=h+l*math.cos(i);g[#g+1]=n+l*math.sin(i)end;ad(g)end
local function bx(h,u,yR)hg(h,u-(yR and 15 or 20),2)if yR then ce(h-2,u-12,5,7);ad({h+2,u-6,h+7,u-6,h+7,u,h+8,u,h+8,u-7,h+2,u-7})else ce(h-2,u-17,5,9);ad({h-2,u-8,h-2,u,h-1,u,h-1,u-8,h+2,u-8,h+2,u,h+1,u,h+1,u-8})end
end
local function je(h,n,r,c)ad({h+2,n+c-3,h+r*0.4,n+4,h+r*0.6,n+c-5,h+r*0.75,n+5,h+r-2,n+c-3});bi(h,n,r,c)end
local function qX(h,n,r,c)ad({h+r/2,n,h+r/2,n+c,h+r/2,n+c*0.4,h,n+c*0.4,h+r,n+c*0.4})ad({h+1,n,h+4,n+c*0.5,h+1,n+c,h+2,n,h+1,n+c});ad({h+r-1,n,h+r-4,n+c*0.5,h+r-1,n+c,h+r-2,n,h+r-1,n+c})bi(h,n,r,c);ad({h-2,n+c+1,h+r+2,n+c+1})end
local function pW(h,n,j)ad({h,n,h,n+j,h-5,n+j+5,h+5,n+j+5,h,n+j,h-3,n+j+4,h+3,n+j+4})end
local cU=1900
local b7={}function b7.b(h,r,b,u,m)local e=L(r-4,46)ce(h+2,u-20,3,20);bi(h+5,u-15,9,5);gh(h+15,u-14,e-18,8,3);bi(h+5,u-14,e-6,9);ce(h+e-2,u-12,2,12);ad({h+5,u-4,h+e-2,u-4})
if r>58 then bi(h+r-12,u-11,10,11);ad({h+r-7,u-11,h+r-7,u-16,h+r-11,u-16,h+r-9,u-22,h+r-5,u-22,h+r-3,u-16,h+r-7,u-16})end
qX(h+a7(r/2)-7,b+6,15,17)end
function b7.k(h,r,b,u,m,p3)ad({h+9,u-27,h+7,u-31,h+10,u-34,h+8,u-38})ce(h+6,u-25,9,4);bi(h+2,u-20,17,20);ce(h+6,u-12,9,7);ad({h+4,u-16,h+17,u-16})
if p3 and r>50 then bi(h+21,u-33,13,33);ad({h+21,u-22,h+34,u-22});ce(h+23,u-19,2,6);h,r=h+14,r-14 end
local p=h+24
if r>44 then ad({p,u,p,u-13,p-2,u-13,h+r-3,u-13,h+r-3,u-14,p-2,u-14,p-2,u-13});ad({h+r-6,u-13,h+r-6,u});d4(p+7,u-17,2);bi(p+13,u-19,4,5)end
local n=b+15
for f=0,2 do bi(h+r-8-f*7,n-6-f%2*2,4,6+f%2*2)end
ad({h+r-26,n,h+r-2,n,h+r-2,n+1,h+r-26,n+1})end
function b7.l(h,r,b,u,m)if r>60 then
if cU>=1955 then bi(h+r-17,u-20,15,12);bi(h+r-15,u-18,9,8);ad({h+r-10,u-20,h+r-14,u-28,h+r-10,u-20,h+r-5,u-27})else bi(h+r-16,u-20,14,12);bZ(h+r-14,u-18,10,8,2)end
ad({h+r-15,u-8,h+r-15,u,h+r-15,u-8,h+r-4,u-8,h+r-4,u})end
bx(h+16,u-2,true)local e=L(r-8,42)bi(h+2,u-14,5,12);bi(h+e-2,u-14,5,12);bi(h+7,u-9,e-9,6);gh(h+8,u-19,e-11,9,5);bi(h+7,u-20,e-9,12)ad({h+4,u-2,h+4,u});ad({h+e,u-2,h+e,u})
je(h+a7(r/2)-10,b+8,20,13)end
function b7.o(h,r,b,u,m)local e=r>52 and r-22 or r-4
if r>52 then bx(h+r-11,u-1,true);bi(h+r-17,u-10,12,9);ad({h+r-18,u-10,h+r-18,u-22,h+r-15,u-22,h+r-15,u-10})end
local j=N(3,a7((u-b-10)/13))for f=0,j-1 do
local n=u-2-f*13
local g,bX,p={},false,h+4
while p<h+e-2 do
local c=7+(p*7+f*5+m)%4
if(p+f)%11~=0 then for B=0,1 do local i,t=n,n-c;if bX then i,t=t,i end;bX=not bX;g[#g+1]=p+B;g[#g+1]=i;g[#g+1]=p+B;g[#g+1]=t end end
p=p+3
end
if#g>=4 then ad(g)end
ad({h+2,n+1,h+e,n+1})end
ad({h+2,u,h+2,u-j*13,h+e,u-j*13,h+e,u,h+e-1,u,h+e-1,u-j*13})end
function b7.w(h,r,b,u,m)local e=L(r-4,48)ce(h+8,u-22,10,5);ad({h+13,u-22,h+13,u-27,h+9,u-27,h+17,u-27});bi(h+e-16,u-23,11,6)ce(h+2,u-17,e,3);ce(h+5,u-14,3,14);ce(h+e-4,u-14,3,14);ad({h+8,u-5,h+e-4,u-5})
local n=b+10
ad({h+6,n,h+20,n+4,h+20,n+9,h+18,n+7,h+16,n+8,h+14,n+6,h+12,n+7,h+10,n+5,h+8,n+5,h+6,n})ce(h+25,n,8,4);ad({h+28,n+4,h+28,n+14,h+29,n+14,h+29,n+4});ad({h+38,n,h+38,n+8,h+36,n+13,h+40,n+13,h+39,n+8,h+39,n})end
function b7.n(h,r,b,u,m)
local e=L(r-16,36)for f=0,5 do local p=h+3+f*e/5;ad({p,u-4,p,u-20})end
ad({h+2,u-20,h+3+e,u-20,h+3+e,u,h+3+e,u-4,h+2,u-4,h+2,u,h+2,u-20});ce(h+5,u-9,e-4,4)bi(h+r-9,u-7,7,7);bi(h+r-8,u-14,6,6);hg(h+r-14,u-3,3)local o=h+a7(e/2)ad({o,b,o,b+8,o-12,b+10,o-12,b+15,o-14,b+18,o-10,b+18,o-12,b+15,o-12,b+10,o,b+8,o,b+17,o-2,b+20,o+2,b+20,o,b+17,o,b+8,o+12,b+10,o+12,b+15,o+10,b+18,o+14,b+18,o+12,b+15})
end
function b7.g(h,r,b,u,m)local o=h+13
ad({o,b,o,b+12});bi(o-6,b+12,12,26);gh(o,b+13,6,24,2);bx(h+29,u)if r>46 then local p=h+r-13;ce(p-2,u-6,3,6);ce(p+8,u-6,3,6);ad({p,u-3,p+9,u-3})end
ad({h+r-12,b+8,h+r-12,u-12,h+r-4,u-12,h+r-4,b+8,h+r-4,b+14,h+r-12,b+14,h+r-12,b+20,h+r-4,b+20,h+r-4,b+26,h+r-12,b+26})
end
function b7.f(h,r,b,u,m)local e=L(r-6,44)bx(h+12,u-1,true);bi(h+23,u-22,12,6);ad({h+25,u-22,h+25,u-28,h+33,u-28,h+33,u-22})ce(h+16,u-16,e-14,3);bi(h+e-10,u-13,11,12);ad({h+e-10,u-7,h+e+1,u-7});ad({h+18,u-13,h+18,u})je(h+a7(r/2)-13,b+7,26,15)
end
function b7.r(h,r,b,u,m)local e=L(r-14,36)ce(h+2,u-16,2,16);bi(h+4,u-13,7,4);bi(h+4,u-11,e-4,6);gh(h+12,u-11,e-13,5,4);ad({h+e,u-5,h+e,u})bi(h+r-11,u-9,10,9);ad({h+r-8,u-9,h+r-8,u-12,h+r-4,u-12,h+r-4,u-9})if m%2==0 then bx(h+r-6,u-10)end
qX(h+a7(r/2)-8,b+6,15,16)end
function b7.d(h,r,b,u,m)local j=r>62 and 2 or 1
local e=j==2 and a7((r-8)/2)or L(r-4,46)for f=0,j-1 do
local p=h+2+f*(e+4)for B=0,1 do
local n=u-6-B*20
bi(p+3,n-7,7,4);bi(p+2,n-4,e-4,5)if(m+f+B)%3~=0 then hg(p+8,n-8,2);gh(p+12,n-9,e-17,6,2);ad({p+11,n-4,p+12,n-9,p+e-5,n-8,p+e-3,n-4})end
end
ce(p,u-36,2,36);ce(p+e-2,u-36,2,36)end
end
function b7.s(h,r,b,u,m)local e=L(r-6,40)bx(h+e-8,u-10);bi(h+8,u-24,10,3);ad({h+13,u-21,h+13,u-17})ce(h+3,u-17,e,2);bZ(h+4,u-14,e-2,14,5);bi(h+4,u-15,e-2,15)for f=0,1 do
local n=b+13+f*12
for p=0,a7((r-8)/8)-1 do local c=4+(p*3+f+m)%4;if(p+f)%3==0 then ce(h+4+p*8,n-c,5,c)else bi(h+4+p*8,n-c,5,c)end end
ad({h+2,n,h+r-3,n,h+r-3,n+1,h+2,n+1})end
end
function b7.p(h,r,b,u,m)local o=h+16
d4(o,u-22,10);d4(o,u-22,4);for f=0,3 do local i=f*math.pi/4;ad({o-10*math.cos(i),u-22-10*math.sin(i),o+10*math.cos(i),u-22+10*math.sin(i)})end
ad({o-4,u-32,h+r-14,b+9,h+r-12,b+13,o+8,u-14});d4(h+r-12,b+10,4)bi(h+4,u-12,24,12);gh(h+5,u-11,22,10,3)if r>42 then bx(h+r-12,u)end
if r>60 then bi(h+r-32,u-8,9,8);bi(h+r-30,u-15,8,7)end
end
function b7.a(h,r,b,u,m)ad({h+9,u-25,h+9,b});ad({h+11,u-25,h+11,b})
for f=0,2 do hg(h+6+f*4,u-24-f%2*2,2)end
ce(h+5,u-11,9,6);bi(h+2,u-21,16,21)for f=0,2 do local p=h+22+f*7;ad({p,u-32,p+3,u-36,p,u-40,p+3,u-44,p,u-48})end
local e=L(r-24,44)local p=h+r-e
bx(p+e-12,u-23,true)ce(p+a7(e/2),u-23,e-a7(e/2),3);ce(p,u-11,e,3)
ad({p+e-2,u-20,p+e-2,u});ad({p+a7(e/2)+1,u-20,p+a7(e/2)+1,u-11});ad({p+2,u-8,p+2,u})if r>52 then bi(p+5,u-18,9,7);ad({p+5,u-15,p+14,u-15});ad({p+9,u-18,p+6,u-25,p+9,u-18,p+9,u-27,p+9,u-18,p+13,u-25})end
end
function b7.c(h,r,b,u,m)local e=L(r-4,66)
local i=h+2
hg(i+a7(e*0.22),u-5,5);hg(i+a7(e*0.78),u-5,5)ad({i+e*0.34,u-17,i+e*0.4,u-25,i+e*0.68,u-25,i+e*0.76,u-17});ad({i+e*0.54,u-25,i+e*0.54,u-8})ce(i+e-3,u-14,3,3);ad({i+e*0.46,u-13,i+e*0.5,u-13})ad({i,u-7,i,u-15,i+4,u-17,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7,i,u-7})
eo({i,u-7,i,u-16,i+e*0.3,u-18,i+e*0.38,u-27,i+e*0.7,u-27,i+e*0.8,u-18,i+e,u-16,i+e,u-7})d4(h+8,b+11,6);d4(h+8,b+11,3)local n=b+16
for f=0,2 do bi(h+r-9-f*8,n-8,6,8)end
ad({h+r-28,n,h+r-2,n,h+r-2,n+1,h+r-28,n+1})end
function b7.A(h,r,b,u,m)
pW(h+a7(r/2),b,6)local e=a7(r/2)-6
for f=0,1 do
local p=h+3+f*(e+4)bi(p,u-9,e,4);ad({p+1,u-5,p+1,u,p+1,u-5,p+e-1,u-5,p+e-1,u})if(m+f)%2==0 then bx(p+8,u-4,true)end
end
if r>60 then qX(h+4,b+6,12,18)end
end
function b7.T(h,r,b,u,m)local o=h+a7(r/2)
bi(o-14,u-14,28,14);gh(o-13,u-13,26,4,2)ad({o,u-16,o,u-36,o,u-30,o-6,u-30,o+6,u-30})for f=-1,1,2 do local p=o+f*11;ce(p-1,u-22,3,8);ad({p,u-23,p,u-27})end
ad({o-8,b+26,o-8,b+10,o-4,b+5,o+4,b+5,o+8,b+10,o+8,b+26,o-8,b+26})end
function b7.U(h,r,b,u,m)
local o=h+a7(r/2)ad({o,b,o,b+6})ad({o-11,b+26,o-8,b+12,o-4,b+6,o+4,b+6,o+8,b+12,o+11,b+26,o-11,b+26});hg(o,b+29,2)ad({o+7,b+26,o+7,u-3,o+5,u,o+9,u})end
function b7.J(h,r,b,u,m)bi(h+4,b+6,L(38,r-10),18);ad({h+8,b+11,h+20,b+11,h+8,b+16,h+26,b+16})
for f=0,1 do
local p=h+6+f*26
if p+20<h+r then ce(p,u-12,18,3);ad({p+2,u-9,p+2,u,p+2,u-9,p+16,u-9,p+16,u});bx(p+9,u-1,true)end
end
end
function b7.H(h,r,b,u,m)for f=0,r>66 and 1 or 0 do
local p=h+2+f*34
ce(p,u-16,2,16);bi(p+2,u-11,28,5);ad({p+29,u-6,p+29,u})
if(m+f)%2==0 then hg(p+7,u-14,2);gh(p+10,u-15,18,4,2)end
end
ad({h+r-8,b+6,h+r-8,b+18,h+r-8,b+11,h+r-13,b+11,h+r-3,b+11})end
function b7.I(h,r,b,u,m)bi(h+4,u-14,32,4);ad({h+8,u-10,h+8,u,h+8,u-10,h+32,u-10,h+32,u});gh(h+8,u-18,22,4,2)
pW(h+20,b,9);if r>48 then bx(h+r-10,u)end
end
function b7.K(h,r,b,u,m)bi(h+3,u-9,24,5);if m%2==0 then bx(h+12,u-4,true)end
for p=h+r-30,h+r-4,5 do ad({p,b+2,p,u})end
ad({h+r-32,b+18,h+r-2,b+18})end
function b7.N(h,r,b,u,m)bx(h+14,u-12)
ce(h+2,u-16,r-4,3);bi(h+2,u-13,r-4,13)for p=h+6,h+26,5 do ad({p,u-16,p,u-34})end
ad({h+4,u-34,h+28,u-34})if r>50 then bx(h+r-12,u)end
end
function b7.F(h,r,b,u,m)for f=0,N(1,a7((r-6)/14))-1 do
for B=0,(m+f)%3 do local i,e=h+3+f*14,u-12-B*12;bi(i,e,12,12);ad({i,e,i+12,e+12})end
end
end
function b7.O(h,r,b,u,m)local o=h+a7(r/2)bi(o-16,u-34,32,34);bi(o-13,u-31,26,28);d4(o,u-17,7);ad({o-7,u-17,o+7,u-17,o,u-17,o,u-24,o,u-10})end
function b7.V(h,r,b,u,m)ce(h,b,r,4);ce(h,u-8,r,3)ad({h+2,b+4,h+12,u-11,h+2,u-11});ad({h+r-2,b+4,h+r-12,u-11,h+r-2,u-11})
bx(h+a7(r/2),u-8)end
function b7.Z(h,r,b,u,m)ce(h+3,u-15,r-8,3);ad({h+5,u-12,h+5,u,h+5,u-12,h+r-7,u-12,h+r-7,u})for f=0,2 do local p=h+9+f*10;ad({p,u-15,p-4,u-20,p-1,u-24,p-1,u-29,p+1,u-29,p+1,u-24,p+4,u-20,p,u-15})end
for f=0,3 do bi(h+6+f*8,b+8,5,7)end
ad({h+4,b+15,h+40,b+15})end
function b7.B(h,r,b,u,m)bi(h+4,u-28,26,28);d4(h+17,u-19,4);ce(h+8,u-8,18,5)ad({h+24,u-28,h+24,b+6,h+r-4,b+6})if r>46 then bx(h+r-10,u)end
end
function b7.W(h,r,b,u,m)for f=0,1 do local i=h+3+f*14;bi(i,u-10,12,10);ad({i+2,u-7,i+10,u-7})end
bi(h+10,u-20,12,10)if r>54 then local p=h+r-28;bi(p,u-16,20,9);ad({p+2,u-7,p+2,u,p+2,u-7,p+17,u-7,p+17,u});bi(p+18,u-20,7,6)end
end
function b7.M(h,r,b,u,m)bi(h+4,u-30,24,30);gh(h+9,u-16,14,8,2);ad({h+8,u-30,h+12,b+4,h+20,b+4,h+24,u-30})
ad({h+r-18,b,h+r-18,u-26});ad({h+r-26,u-26,h+r-10,u-26,h+r-13,u-18,h+r-23,u-18,h+r-26,u-26})if r>50 then bx(h+36,u)end
end
function b7.Y(h,r,b,u,m)ce(h+3,u-14,r-8,3);for p=h+6,h+r-8,9 do d4(p,u-9,3)end
for p=h+8,h+r-12,14 do bi(p,u-21,7,7)end
bx(h+r-10,u-14);ad({h+4,b+8,h+r-4,b+8});pW(h+a7(r/2),b+8,4)end
function b7.R(h,r,b,u,m)for p=h+4,h+r-18,14 do bi(p,u-12,11,7);ad({p+1,u-5,p+1,u,p+10,u-5,p+10,u});hg(p+5,u-14,2)end
bx(h+r-8,u);qX(h+a7(r/2)-7,b+6,14,15)end
function b7.X(h,r,b,u,m)
bi(h+4,u-10,26,4);ad({h+8,u-6,h+8,u,h+26,u-6,h+26,u})ad({h+17,u-10,h+17,b+6,h+10,b+6});bi(h+6,b+6,9,12)ce(h+r-18,u-30,3,30);bi(h+r-15,u-30,12,26);bx(h+r-8,u)end
function b7.G(h,r,b,u,m)for p=0,(r-8)//10 do
local i,hm=h+5+p*10,20+(m+p)%3*6
ad({i,u,i,u-hm});d4(i,u-hm-4,4);ad({i,u-hm//2,i+4,u-hm//2-4})end
bi(h+1,u-4,r-2,4)end
function b7.Q(h,r,b,u,m)local A=h+r//2
bi(A-28,u-14,56,14);bi(A-31,u-17,62,3);ce(A-3,u-46,7,32);bi(A-14,u-51,28,5)for p=-1,1,2 do ad({A,u-54,A+p*10,u-64,A+p*18,u-58,A+p*24,u-18})end
ad({A,u-54,A,u-68})end
function b7.S(h,r,b,u,m)local A=h+r//2
bi(A-14,u-28,28,28);bi(A-18,u-32,36,4)ce(A-4,u-58,9,24);hg(A,u-64,5);ad({A+4,u-54,A+16,u-70});ad({A-4,u-54,A-12,u-42})ad({A-3,u-34,A-3,u-38});ad({A+3,u-34,A+3,u-38})
end
function b7.E(h,r,b,u,m)gh(h+2,u-34,r-4,34,3)local g={h+2,u-34}for p=0,(r-4)//12 do g[#g+1]=h+8+p*12;g[#g+1]=u-42;g[#g+1]=h+14+p*12;g[#g+1]=u-34 end
ad(g)end
function b7.L(h,r,b,u,m)ap.tree(h+14,0,64,true)ad({h+r-12,u,h+r-12,u-60});ad({h+r-12,u-60,h+r-18,u-60});d4(h+r-19,u-56,4)
local A=h+r//2+4
ce(A-16,u-14,32,4);ad({A-14,u-10,A-14,u});ad({A+14,u-10,A+14,u})ad({A-16,u-14,A-16,u-26,A+16,u-26});bx(A-4,u-10,true)end
function b7.C(h,r,b,u,m)local i,e=h+2,h+r-2
local g={i,u-46}for p=0,(e-i)//10 do g[#g+1]=i+p*10+5;g[#g+1]=u-40;g[#g+1]=math.min(e,i+p*10+10);g[#g+1]=u-46 end
ad(g);ad({i,u-46,i+8,u-60,e-8,u-60,e,u-46});ad({i+2,u-46,i+2,u});ad({e-2,u-46,e-2,u})bi(i+5,u-18,e-i-10,18)for p=0,3 do hg(i+12+p*9,u-22,4)end
bx(e-12,u-18)end
function b7.D(h,r,b,u,m)local g={h+2,u}for p=0,4 do g[#g+1]=h+2+p*(r-4)//5;g[#g+1]=u-10-p*11;g[#g+1]=h+2+(p+1)*(r-4)//5;g[#g+1]=u-10-p*11 end
g[#g+1]=h+r-2;g[#g+1]=u
ad(g)for p=0,4 do hg(h+7+p*(r-4)//5,u-16-p*11,3)end
end
function b7.P(h,r,b,u,m)ad({h+2,u-2,h+r-2,u-2});ad({h+r//2,u,h+r//2,u-6})if m%2==0 then bi(h+4,u-30,12,28);ad({h+4,u-30,h+10,u-24,h+10,u-2})end
hg(h+r//2+m%7*2,u-7,4);bx(h+r//2-14+m%5*3,u-2)
end
function b7.e(h,r,b,u,m)ad({h+r-14,u,h+r-9,u-34,h+r-8,u-34,h+r-3,u,h+r-8,u-34,h+r-6,u-14,h+r-12,u-14,h+r-10,u-24,h+r-7,u-24,h+r-5,u-6,h+r-13,u-6})bi(h+8,u-8,9,8);ad({h+8,u-8,h+12,u-14,h+17,u-8})ad({h,b+8,h+8,b,h,b+4,h+4,b,h,b+12,h+12,b})
end
local c_,oQ=430,136
local dX
local function xg(l)local lP=0
for x=1,#l do lP=N(lP,#l[x])end
local bh=L(90,330//lP)local g4=L(76,(c_-oQ-62)//#l)return lP,bh,g4,240-lP*bh//2
end
local function mS(h,r,n,a0,ab)local h0=34
local i,e=h-9,h+r+9
local it=L(a7(r/2)-4,34)if ab and a0>=3 then local g={};for p=0,3 do local a9,bp,l=h+r-18+p*8,n-h0-14-p*5,2+p;for f=0,5 do g[#g+1]=a9-l*math.cos(f*1.05);g[#g+1]=bp-l*math.sin(f*1.05)end end;ad(g)end
if ab then bi(h+r-27,n-h0-10,12,4);gh(h+r-21,n-h0-6,5,22,2);bi(h+r-25,n-h0-6,8,24)end
d4(h+a7(r/2),n-15,6);ad({h+a7(r/2)-6,n-15,h+a7(r/2)+6,n-15,h+a7(r/2),n-15,h+a7(r/2),n-21,h+a7(r/2),n-9});eo({h+a7(r/2)-7,n-22,h+a7(r/2)+7,n-22,h+a7(r/2)+7,n-8,h+a7(r/2)-7,n-8})for f=0,4 do
local bl=n-3-f*7
local O,kM=i+it*(n-bl)/h0,e-it*(n-bl)/h0
local g,p={O,bl},O+(f%2)*5
while p<kM-4 do g[#g+1]=p;g[#g+1]=bl;g[#g+1]=p;g[#g+1]=bl-4;g[#g+1]=p;g[#g+1]=bl;p=p+9 end
g[#g+1]=kM;g[#g+1]=bl
ad(g)end
ce(i-2,n-2,e-i+5,3)ad({i,n,i+it,n-h0,e-it,n-h0,e,n});ad({i+it,n-h0-1,e-it,n-h0-1})
eo({i,n,i+it,n-h0,e-it,n-h0,e,n})end
local function Cu(h,r,n)ce(h-4,n-5,r+9,4)bi(h+r-30,n-22,18,17);ad({h+r-26,n-5,h+r-26,n-16,h+r-18,n-16,h+r-18,n-5})ad({h+16,n-5,h+16,n-34,h+8,n-30,h+24,n-30,h+16,n-30,h+16,n-25,h+10,n-25,h+22,n-25})
end
local function k6(Z,f,a0,b,cb)local l=Z.r
local lP,bh,g4,d8=xg(l)cU=a.year()local aL=tc(b)local p3=aL and cU>=1950
local x9,Fi,nO=b6(Z,'p'),b6(Z,'s'),b6(Z,'g')local cn=f.open
ap.lod=0
ap.begin(0,oQ-4,479,c_+20,1,0,0,c_)
ap.at(0,0)for x=#l,1,-1 do
local aT=c_-(x-1)*g4
local bG=aT-g4
local j=#l[x]for o=1,j do
local d1=l[x]:sub(o,o)local h=d8+(o-1)*bh
local m=cb+x*5+o*3
if cn then;(b7[d1]or b7.e)(h+5,bh-9,bG+4,aT,m,p3)if o==1 then ad({h-4,aT,h-4,aT-16,h-1,aT-16,h-1,aT});ad({h-16,aT-10,h-4,aT-10})end
if o==j then ad({h+bh+1,aT,h+bh+1,aT-16,h+bh+4,aT-16,h+bh+4,aT});ad({h+bh+4,aT-10,h+bh+16,aT-10})end
elseif x9 and d1~='n'and d1~='s'and d1~='o'then pW(h+bh//2+(d1=='l'and 24 or d1=='f'and 22 or 0),bG+4,3)end
if not cn then
if a0<5 then local p=h+8+m*7%(bh-24);ad({p,bG+4,p+5,bG+12,p+1,bG+18,p+7,bG+27,p+4,bG+34});ad({p+5,bG+12,p+11,bG+15})end
;(b7[d1]or b7[a.Biz and a.Biz.alias(d1)or'e']or b7.e)(h+5,bh-9,bG+4,aT-5,m,p3)if Fi and d1~='k'and d1~='p'and aL and bh>70 then gh(h+bh-17,aT-14,11,8,2);ad({h+bh-17,aT-14,h+bh-6,aT-14,h+bh-6,aT-6,h+bh-17,aT-6,h+bh-17,aT-14})end
local g={}
for p=0,(bh-8)//7 do local i=h+4+p*7;g[#g+1]=i;g[#g+1]=aT-4;g[#g+1]=i+3;g[#g+1]=aT-1;g[#g+1]=i+3;g[#g+1]=aT-4 end
ad(g)ce(h-(o==1 and 2 or 1),bG,o==1 and 5 or 3,g4)if o==j then ce(h+bh-2,bG,5,g4)end
ce(h-2,aT-1,bh+5,3)if x==#l or o>#l[x+1]then ce(h-2,bG-1,bh+5,4)end
end
eo({h,bG,h+bh,bG,h+bh,aT,h,aT})end
local xQ=l[x+1]and#l[x+1]or 0
if x<#l and j>xQ then
local i,e=d8+xQ*bh+4,d8+j*bh
local g={}for p=0,(e-i)//8 do
local y=i+p*8
local t=L(e,y+8)g[#g+1]=y;g[#g+1]=bG-2;g[#g+1]=y;g[#g+1]=bG-13;g[#g+1]=t;g[#g+1]=bG-13;g[#g+1]=y;g[#g+1]=bG-13
g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=t;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-11;g[#g+1]=y;g[#g+1]=bG-2
end
ad(g)end
end
local zo=c_-#l*g4
if cn then elseif f.id=='block'then Cu(d8,#l[#l]*bh,zo)else mS(d8,#l[#l]*bh,zo,a0,f.cap>0)end
if nO then for p=0,11 do local h=70+p*31;ad({h,c_+14,h,c_+9,h-4,c_+6,h,c_+9,h+4,c_+6,h,c_+9,h,c_+5})end;ad({60,c_+15,420,c_+15})end
if nO then ap.tree(60,0,46);ap.tree(24,0,58)else ap.tree(30,0,60);ap.tree(54,0,40,true)end
ap.tree(452,0,64,true);ap.tree(430,0,44,true)if x9 then ad({400,c_,400,c_-150,402,c_-150,402,c_,402,c_-142,390,c_-142,413,c_-142});ad({413,c_-142,440,c_-132,479,c_-136})end
local d5=oQ+40
ad({30,d5,36,d5-8,46,d5-7,52,d5-14,64,d5-12,70,d5-6,80,d5-6,84,d5,30,d5});ad({396,d5-20,401,d5-24,406,d5-20,411,d5-24,416,d5-20});ad({424,d5-10,428,d5-13,432,d5-10,436,d5-13,440,d5-10})ad({0,c_+1,479,c_+1});ad({0,c_+2,479,c_+2})
ap.hatch(0,c_+4,479,c_+4,470,c_+18,-9,c_+18,9)local F=ap.tidy(16)ap.out={}return F
end
local function on(b,k,Z,a0)return table.concat({b.id,k,Z.k,a0<3 and 0 or a0<5 and 1 or 2,a.year(),Z.up,table.concat(Z.r,','),tc(b)and 1 or 0},';')
end
local function wi(b,k,Z)local f,g=w.at(b,k)local a0=w.condOf(g)local I=on(b,k,Z,a0)if not(dX and dX.key==I)then
dX=nil
dX={key=I,out=k6(Z,f,a0,b,a.hash(a.st.seed,i5(b,k),79)%97)}end
return dX.out
end
function aO.forget()dX=nil end
local function np(cy)if cy=='e'then return d(-1469),d(-1470)end
if ie[cy]then return a.T(ie[cy][2]),a.cap(a.T(ie[cy][4]))..'.'end
local h=cy:find('%u')and vk:get(cy)if h then return a.T(h[1]),a.T(h[2])end
local e=a.Biz and a.Biz.room(cy)if e then return e[1],e[2]end
return'?',''end
local function EG(cy)return(np(cy))end
local function y4(b,k,Z)local f,g=w.at(b,k)
if w.stageOf(g)==1 then return d(-1471)end
if w.stageOf(g)==2 then return d(-1472)end
local cA=hR(b,k)local n=hN(b,k,cA)if cA then return n>0 and d(-1473)..a.money(n)..d(-818)or d(-1474)end
if w.condOf(g)<3 then return d(-1475)end
if n>0 then return d(-1476)..a.money(n)..d(-1477)end
local r=dy(b,k,Z,false,f)if r and r>0 then return d(-1478)end
return d(-1479)end
local function zX(b,k,Z,bM)local f,g=w.at(b,k)local a0=w.condOf(g)if a0<3 then return 0 end
local fp=(ae.cost(f)+Z.inv)//500
local n
if bM==1 then n=fp*(b6(Z,'f')and 102 or 85)//100
else
local sC=b6(Z,'f')and 120 or 100
local bA=w.pop(b)local K=(bW(Z.r,'r')*100+bW(Z.r,'d')*150)*sC//100+bW(Z.r,'s')*(bA<150 and 70 or bA<1500 and 110 or 140)+bW(Z.r,'p')*(b6(Z,'p')and 150 or 110)n=fp*K//(e1(Z.r)*100)if n>fp*5//4 then n=fp*5//4 end
end
return n*(70+a0*3)//100
end
local function sM()local q,a4,fk=a.st,{},{}for C,b in ipairs(q.towns)do
for k=1,#b.plots do
if w.ownerOf(b.plots[k])==2 then
if not a4[b.id]then a4[b.id]={};fk[#fk+1]=b end
local O=a4[b.id];O[#O+1]=k
end
end
end
local ab=q.hero.home
if ab and ab.flat and not a4[ab.town]then a4[ab.town]={};fk[#fk+1]=q.towns[ab.town]end
return a4,fk
end
aO.holdings=sM
ar.estates=function(i)local q,c=a.st,a.st.hero
local a4,fk=sM()local e={{'h',d(-850)}}
if#fk==0 then e[#e+1]={'t',d(-1480)};return e end
if not i and#fk>1 then
for C,b in ipairs(fk)do e[#e+1]={'b',w.name(b),function()s.go('estates',b.id)end,a.F(d(-1481),#a4[b.id]+(c.home and c.home.flat and c.home.town==b.id and 1 or 0))}end
return e
end
local b=q.towns[i or fk[1].id]e[#e+1]={'s',w.name(b)}local ab=c.home
if ab and ab.flat and ab.town==b.id then
e[#e+1]={'b',a.F(d(-996),ab.flat),s.link('home')}end
for C,k in ipairs(a4[b.id]or{})do
local f,g=w.at(b,k)local bn=c.town==b.id
if not f then
e[#e+1]={'b',d(-904),function()if bn then s.go('spot',k)else a.note(d(-1482))end end}else
local cn=w.condOf(g)>0 and id[f.id]
e[#e+1]={'g',{a.T(f.name),function()if cn then if bn then hJ(b,k)end;s.go('house',{t=b.id,i=k,own=true})elseif bn then s.go('spot',k)else a.note(d(-1483))end
end},{d(-1484),function()
s.mapAt(b,k)end}}local I=a.Biz and a.Biz.of and a.Biz.of(b,k)if I then e[#e][4]={d(-1485),function()s.go('biz_one',I)end}end
e[#e+1]={'s',f.cap>0 and w.condOf(g)>0 and y4(b,k,lN(b,k))..'.'or w.condOf(g)==0 and d(-1486)
or a.F(d(-1487),w.condOf(g))}end
end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0NG','0NG'},'estates',function()local C,fk=sM();return#fk>0 end}s.spotMore[#s.spotMore+1]=function(e,b,k)
local f,g=w.at(b,k)if not f or f.cap==0 or w.condOf(g)==0 or w.stageOf(g)==1 then return end
if w.ownerOf(g)==2 then
e[#e+1]={'b',d(-1489),function()hJ(b,k);s.go('house',{t=b.id,i=k,own=true})end}
else
e[#e+1]={'b',d(-1490),function()s.go('house',{t=b.id,i=k})end}end
end
local bq={}local function dk(u,h,n,r,c,ax,eM,a5,bm)u:rect(h,n,r,c)if bm then u:rect(h+1,n+1,r-2,c-2);u:rect(h+2,n+2,r-4,c-4)end
s.bold(h+5,n+3,ax,s.width(ax,16)>r-10 and 13 or 16)
if eM then s.text(h+5,n+22,eM,14)end
if a5 then s.hit(h,n,r,c,a5)end
end
local function cS(m,n,j)for p,aB in ipairs(s.wrap(m,17,444))do if p<=j then s.text(16,n+(p-1)*21,aB,17)end end
end
local function ba(u,i)local q,c=a.st,a.st.hero
local b,k=q.towns[i.t],i.i
local f,g=w.at(b,k)if not f or not id[f.id]or w.condOf(g)==0 then
s.bold(16,92,d(-1491),22)s.btn(16,140,200,50,d(-772),function()s.back()end)return
end
local Z=lN(b,k)local l=Z.r
local aP=w.ownerOf(g)==2
local ew=f.cap==0 and a.Biz and a.Biz.of(b,k)local aE=aP and c.town==b.id and(f.cap>0 or ew)local I=i5(b,k)if bq.key~=I then bq={key=I,f=1,c=1,up=i.own and aP and'own'or nil}end
bq.f=V(bq.f,1,#l);bq.c=V(bq.c,1,#l[bq.f])local gU=ur(f)or ew
local a0=w.condOf(g)s.bold(16,87,a.T(f.name),22)s.text(16,114,w.name(b)..d(-1492)..a0..(f.open and d(-1493)or d(-1494))..e1(l)..(gU and(ew and d(-1495)or d(-1496))or''),16)
ap.show(u,wi(b,k,Z))local lP,bh,g4,d8=xg(l)for x=1,#l do
for o=1,#l[x]do
local h,n=d8+(o-1)*bh,c_-x*g4
if not bq.up and not bq.add and x==bq.f and o==bq.c then for p=3,5 do u:rect(h+p,n+p,bh-2*p,g4-2*p)end end
s.hit(h,n,bh,g4,function()bq.f,bq.c,bq.up,bq.add,bq.pick=x,o,nil,nil,false end)
end
end
if aE and gU then
for x=1,#l+1 do
if pb(Z,f,x,ew)then
local j=l[x]and#l[x]or 0
local h,n=d8+j*bh+(x==1 and 8 or bh//2-18),c_-x*g4+g4//2-18
if x==#l+1 then h,n=d8-46>4 and d8-46 or 6,N(oQ,c_-#l*g4-38)elseif x==1 then h=L(438,h)end
s.paper(h,n,36,36);u:rect(h,n,36,36);u:rect(h+1,n+1,34,34);s.fill(h+9,n+16,18,4);s.fill(h+16,n+9,4,18)
s.hit(h,n,36,36,function()bq.add,bq.up,bq.pick=x,nil,false end)end
end
end
local cj=a.said
if f.cap==0 then
local x=bq.add
if x and aE and pb(Z,f,x,ew)then
s.bold(16,454,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1499)..x,20)
cS(d(-1500),481,2)s.btn(8,530,464,54,d(-1501)..a.money(rx(b,f,x)),function()
if vp(b,k,x)then bq.f,bq.c,bq.add=x,#lN(b,k).r[x],nil end
end,true)elseif bq.pick and aE then
local B=0
for C,D in ipairs(a.Biz.rooms(b,k)or{})do
local h,n=8+B%3*156,454+B//3*40
if n<650 then
dk(u,h,n,152,38,D[2],D[3],function()if D[4]()then
local mP=hJ(b,k)
mP.r[bq.f]=mP.r[bq.f]:sub(1,bq.c-1)..D[1]..mP.r[bq.f]:sub(bq.c+1)aO.forget();bq.pick=false
end
end)B=B+1
end
end
dk(u,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)else
local cy=l[bq.f]:sub(bq.c,bq.c)local ai,at=np(cy)
s.bold(16,454,ai..(#l>1 and d(-1502)..bq.f or''),20)cS(at,481,2)if cy=='e'and aE then s.btn(8,530,464,54,d(-1503),function()bq.pick=true end,true)elseif a.Hall then a.Hall.panel(b,k,f,g,530)end
end
if cj then cS(cj,656,2)end
return
end
if bq.pick and aE then
local B=0
for C,v in ipairs(u2)do
if gU or not v[7]then
local h,n=8+B%3*156,454+B//3*40
dk(u,h,n,152,38,a.T(v[2]),a.money(v[3]*P),function()if EW(b,k,bq.f,bq.c,v[1])then bq.pick=false end end,l[bq.f]:sub(bq.c,bq.c)==v[1])
B=B+1
end
end
dk(u,8+B%3*156,454+B//3*40,152,38,d(-1020),nil,function()bq.pick=false end)if cj then cS(cj,656,2)end
return
end
local Q={}for C,az in ipairs(ve)do
local bY=b6(Z,az[1])if bY or aP and not(az[5]and a.year()<az[5])then Q[#Q+1]=az end
end
local cc=aP and 464//(#Q+1)or 93
for j,az in ipairs(Q)do
local h=8+(j-1)*cc
local bY=b6(Z,az[1])dk(u,h,454,cc-3,40,a.T(az[6]),not bY and a.money(az[3]*P)or nil,function()bq.up,bq.add,bq.sell=az[1],nil,nil end,bq.up==az[1])if bY then s.fill(h+6,481,30,4);s.text(h+42,474,d(-1504),14)end
end
if aP then dk(u,8+#Q*cc,454,cc-3,40,d(-1505),nil,function()bq.up,bq.add,bq.sell='own',nil,nil end,bq.up=='own')end
local n=502
local x=bq.add
if x and aE and pb(Z,f,x)then
s.bold(16,n,x==#l+1 and d(-1497)or x==1 and d(-1498)or d(-1506)..x,20)
cS(d(-1507),n+27,2)s.btn(8,n+76,464,54,d(-1508)..a.money(rx(b,f,x)),function()
if vp(b,k,x)then bq.f,bq.c,bq.add=x,#lN(b,k).r[x],nil end
end,true)elseif bq.up=='own'and aP then
local cA,fN=hR(b,k),not aE and d(-930)or nil
s.bold(16,n,y4(b,k,Z),18)if f.cap<=8 then
local a4=zX(b,k,Z,2)
local function hy(a5)return function()if fN then a.note(fN)else a5()end end end
dk(u,8,n+24,152,40,d(-1509),nil,hy(function()FL(b,k)end),cA)dk(u,164,n+24,152,40,d(-1510),a.money(zX(b,k,Z,1))..d(-1511),hy(function()zC(b,k,1)end),not cA and Z.m==1)
dk(u,320,n+24,152,40,d(-1512),a4>0 and a.money(a4)..d(-1511)or d(-1513),hy(function()if a4>0 then zC(b,k,2)else a.note(d(-1514))end
end),not cA and Z.m~=1 and xl(Z.r)>0)else cS(a.F(d(-1515),w.numOf(g),f.cap),n+24,2)end
if cA then
local c=a.st.hero
c.staff=c.staff or{}for j,r in ipairs{{'c',d(-1516),60},{'m',d(-1517),50}}do
local aA=E.pay(b,1)*r[3]//100
dk(u,8+(j-1)*232,n+70,228,42,r[2],c.staff[r[1]]and d(-1518)..a.money(aA)..d(-1511)or d(-1519)..a.money(aA)..d(-1511),function()c.staff[r[1]]=not c.staff[r[1]]or nil;a.note(c.staff[r[1]]and d(-1520)or d(-1521))end,c.staff[r[1]])
end
end
local K=w.price(b,k)*4//5
if a.Hall.razing(b,k)then cS(a.F(d(-1522),b.rz[k][1]),n+116,2);return end
s.btn(8,n+118,112,48,d(-1523),function()if a0<10 then s.go('repair',{t=i.t,i=k})else a.note(d(-1524))end end)
s.btn(124,n+118,112,48,d(-1525),function()if a.Hall.canRaze(b,f,g,k)then s.go('hall_raze',{t=i.t,i=k})else a.note(d(-1526))end
end)s.btn(240,n+118,232,48,d(-1527)..a.money(K),function()
if fN then a.note(fN);return end
s.ask(d(-1528),a.money(K),d(-823),function()local ag,aj=T.run(T.by[cA and'sell_home'or'sell'],nil,not cA and k or nil)if ag then bq={};s.back()end
return not ag and aj or nil
end)end)
elseif bq.up then
local az=ka[bq.up]s.bold(16,n,zA(az,b),20)cS(a.cap(a.T(az[4]))..(az[5]and a.year()<az[5]and d(-1529)..az[5]..d(-1530)or'')..'.',n+27,2)if b6(Z,az[1])then s.text(16,n+90,d(-1531),18)
elseif aE then s.btn(8,n+76,464,54,d(-1532)..a.money(az[3]*P),function()BS(b,k,az[1])end,true)end
else
local M=l[bq.f]:sub(bq.c,bq.c)local v=ie[M]local p=tB(Z,bq.f,bq.c)s.bold(16,n,EG(M)..(v and', '..a.T(u0[p])or'')..(#l>1 and d(-1502)..bq.f or''),20)
if v and aE then
for j=1,3 do
dk(u,8+(j-1)*156,n+24,152,36,a.cap(a.T(u0[j])),j>p and a.money(v[3]*P*(oR[j]-oR[p])//100)or nil,function()EV(b,k,bq.f,bq.c,j)end,j==p)end
cS(a.cap(a.T(v[4]))..'.',n+62,1)n=n+10
else cS(v and a.cap(a.T(v[4]))..'.'or d(-1470),n+27,2)end
if aE then
local vE=M=='w'and hR(b,k)s.btn(8,n+76,vE and 228 or 464,54,v and d(-1533)or d(-1503),function()bq.pick=true end,true)if vE then s.btn(244,n+76,228,54,d(-1534),function()Ck(b,k)end)end
end
end
local hK=bq.up=='own'and aP and 676 or 646
if cj then cS(cj,hK-4,2)elseif not aP then s.text(16,hK,d(-1535),16)elseif not aE then s.text(16,hK,d(-1536),16)
else
local i4=hN(b,k,hR(b,k))local m=i4>0 and d(-1537)..a.money(i4)..d(-1538)or gU and d(-1539)or d(-1540)
s.text(16,hK,m,16)end
end
ar.house=function(i)return{{'img',0,function(u)ba(u,i)end}}end
s.heavy.house=function()local i=s.stack[#s.stack][2]local q=a.st
local b=q and i and q.towns[i.t]if not b then return end
local f,g=w.at(b,i.i)if not f or not id[f.id]or w.condOf(g)==0 then return end
local Z=lN(b,i.i)if dX and dX.key==on(b,i.i,Z,w.condOf(g))then return end
return function()wi(b,i.i,Z)end,d(-1541)end
a.on('begin',function()dX=nil;bq={}end)a.on('week',function()local q=a.st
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
local d,s,E,w,J,ae,T,am,_=a.L,a.U,a.Hero,a.Town,a.W,a.K,a.A,a.Scene,a.People
local ar=s.screens
local V,N,L=a.clamp,math.max,math.min
local cL={}a.Press=cL
local P=a.Story and a.Story.RATE or 40
local function G(y)return y and d(y[1],y[2])or''end
local function cl(m)return(m:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*P)end))end
local function de()local q=a.st
local aS=q.press
if not aS then
aS={rng=(q.seed or 1)%99991+7,gap=3,recent={},mon=0,ev={},next=q.day+25,iss={}}q.press=aS
end
return aS
end
local function ey(j)local aS=de()aS.rng=(aS.rng*16807+11)%100003
return 1+aS.rng//7%j
end
local uz=200
local iO=a.data(210,0,5,{rub=1,name=2,far=3,months=4,papers=5})local function lR(f)return iO:get(f)end
local Aj='cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'..'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
..'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'local function st(at,h)if not h then return at end
return(at:gsub('{(%a)}',function(o)
local y=h[o]if not y then return nil end
local D={}for k,g in ipairs(y)do D[k]=a.T(g)end
return(table.concat(D,' '):gsub('%s+$',''))end))end
local jd,ly,lt={},nil,nil
local function sw()local q=a.st
if ly~=q then jd,ly={},q end
if not q or#jd==0 then return end
local Q=jd
jd={}local v=q.diary
if not v then v={};q.diary=v end
local bO,jc={},{}for k,g in ipairs(Q)do bO[k]=st(a.newsText(g[1]),g[1].x)end
local cp=a.ru
for k,g in ipairs(Q)do
local dj,dq=cp and bO[k]or g[1],cp and g[1]or bO[k]local cK,wl=g[2],nil
if not cK then
cK=g[1][2]~=0 and'town'or'life'for h2,fZ,DN in Aj:gmatch('(%a+)=([^=;]+)=?(1?);')do
if bO[k]:find(fZ,1,true)then cK,wl=h2,DN~=''and 1 or nil;break end
end
end
v[#v+1]={g[1][1],cK,dj,dq,wl}end
if#v>uz then
local F,zh,fs={},#v//3,#v-uz+20
for k=1,zh do if v[k][5]then fs=fs-1 end end
for k=1,#v do
if k<=zh and v[k][5]then
elseif fs>0 then fs=fs-1
else F[#F+1]=v[k]end
end
q.diary=F
end
end
function cL.line(t,dj)local f=dj and 3 or 4
local y=t[f]if type(y)=='table'then
local ag,m=false,nil
local bn=(a.ru and true or false)==(dj and true or false)if bn or a.bankMode=='line'then
local cp=a.ru
a.ru=dj
ag,m=pcall(function()return st(a.newsText(y),y.x)end)a.ru=cp
end
y=ag and m or t[7-f]end
return type(y)=='string'and y or''end
a.on('load',function(q)
if q.build==a.ver then return end
for C,t in ipairs(q.diary or{})do
if type(t[3])=='table'then t[3]=type(t[4])=='string'and t[4]or''end
if type(t[4])=='table'then t[4]=t[3]end
end
end)a.on('begin',function()if ly~=a.st then jd,ly,lt={},nil,nil end end)
a.on('load',function()jd,ly,lt={},nil,nil end)a.on('beforeSave',sw)local DR=a.news
function a.news(bz,aL,...)local q=a.st
if not q then lt=nil;return end
local j=q.news
local ax=j and j[1]DR(bz,aL,...)local t=q.news and q.news[1]
if t and t~=ax and q.hero then
if ly~=q then jd,ly={},q end
jd[#jd+1]={t,lt or false}if#jd>=40 then pcall(sw)end
end
lt=nil
end
function cL.note(cK,bz,aL,...)lt=cK
a.news(bz,aL,...)end
local function cC(cK,aL,Ft,a1,h)
local wA,ev={},{}for k,g in ipairs(Ft)do ev[k]=g;wA[k]='{'..k..'}'end
local m=table.concat(wA,' ')if a1 and#a1>0 then
local F={}for C,g in ipairs(a1)do
if type(g)~='table'then F[#F+1]=g
elseif#ev<9 then ev[#ev+1]=g[1];F[#F+1]='{'..#ev..'}'..g[2]end
end
m=m..' ('..table.concat(F,', ')..')'end
local ax=a.st.news[1]lt=cK
a.news({m,m},aL,table.unpack(ev))local t=a.st.news[1]if h and t and t~=ax then t.x=h end
local h6={}for k,i in ipairs(ev)do h6[k]=a.T(i)end
return st(a.F(m,table.unpack(h6)),h)
end
cL.tell=cC
local function sB(z)local aq
for C,g in ipairs(a.st.hero.pp)do if g.town==z and(not aq or g.rel>aq.rel)then aq=g end end
return aq
end
local function rE(an,b,a1)if not an then return a1 or{}end
local c=a.st.hero
a1=a.Self.apply(an,{as={satiety='food',craft='_',town='_'},town=b,parts=a1,who=an.trust and sB(b.id)or nil,pay='luck'})
if an.craft and c.skill<40 then c.skill=c.skill+1;a1[#a1+1]={lR('name').skill,' +1'}end
if an.town then for C,g in ipairs(c.pp)do if g.town==b.id then g.rel=V(g.rel+an.town,0,100)end end end
return a1
end
local function mE(f)local eg=a.W.NATIONS;return eg[(f+a.st.seed)%#eg+1]end
local function qc()local c=a.st.hero;return a.W.natOf(a.st.towns[c and c.town or 1])end
local function rj(j,aP)local fU=a.st.nn or 1
if fU<2 then return lR('far')[j%4+1]end
local f=j%(fU-1)+1
if f>=(aP or qc())then f=f+1 end
return mE(f)end
local function W()return a.st.hero end
local function w7(z)local B=W().job;return B and B.town==z and B or nil end
local function ws(c)c.ill={sev=1,days=0,len=4+ey(4)}end
local iI=a.data(215,0,17,{panic=1,grid=2,motors=3,air=4,television=5,research=6,influx=7,revolt=8,epidemic=9,harvest=10,strike=11,building=12,fair=13,flood=14,crisis=15,boom=16,war=17})cL.KINDS=iI
cL.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local zN={'grid','motors','air','television','research','influx','revolt','panic'}function cL.wave(M)local t=a.Echo.era()if M=='grid'then return a.year()>=1880 and t.i<=3 end
if M=='motors'then return a.year()>=1900 and t.i<=4 end
if M=='air'then return t.i>=2 and t.i<=5 end
if M=='television'then return a.year()>=1950 end
return true
end
local Ag={epidemic='folk gov 4',flood='gov biz 5',building='gov folk 6',fair='world biz 3',harvest='folk world 2',crisis='biz world 2',boom='world biz 2',war='gov world 3',grid='gov biz 3',research='gov folk 2',revolt='gov folk 4'}
local rg={epidemic=10,flood=4}local A3={revolt=90,grid=106,television=103,crisis=95,boom=105,war=97,building=105}local Ah={harvest={150,125},war={125,125}}local uG={influx=4,crisis=3,war=4}local function i2(aY,z)if aY.town~=0 then return aY.town==z end
local b=a.st.towns[z]return not aY.nat or not b or a.W.natOf(b)==aY.nat
end
local function iW()local aS=a.st and a.st.press;return aS and aS.ev end
function cL.active(M,z)local O=iW()if not O then return end
for C,aY in ipairs(O)do if aY.k==M and i2(aY,z)then return aY end end
end
local function zR(aY)return aY.town==0 and mE(aY.nat or qc())or w.pair(a.st.towns[aY.town])end
function cL.spawn(M,z)local aS,f,c=de(),iI:get(M),W()local aY={k=M,town=f.land and 0 or z,at=z,left=f.weeks,nat=f.land and a.W.natOf(a.st.towns[z])or nil}
aS.ev[#aS.ev+1]=aY
if f.o[1].sk or M=='influx'then
aS.waves=aS.waves or{}aS.waves[M]=a.st.day+(M=='revolt'and 3360 or 672)end
if M=='war'then aS.war=a.st.day end
cL.note('event',{'{1} · {2}.','{1} · {2}.'},0,f.t,zR(aY))if c and not c.dead and i2(aY,c.town)then
a.Bio.event(M)local BT=M=='fair'or M=='building'or M=='harvest'if BT then
aS.shown=aS.shown or{}if am.waiting()>0 or c.jail or c.army or(aS.shown[M]or 0)>a.st.day then return aY end
aS.shown[M]=a.st.day+(a.st.detail==1 and 672 or a.st.detail==3 and 56 or 196)
end
am.push('wev'..#f.o,{k=M,town=f.land and c.town or z})end
return aY
end
local function xO(D,c,b)local o=D.fx and D.fx.cash
if D.sp=='site'then
if c.did.site==a.st.day then return d(-468)end
if b.gov<o*P then return d(-1667)end
o=nil
end
if D.need and c.energy<D.need then return d(-1668)end
if o and o<0 and c.cash<-o*P then return d(-226)end
end
local function xP(D,c,b,aY)local fu=D.sp
rE(D.fx,b)if D.sk then
local o={s={D.s,8},sk=D.sk,g=D.g,dom='work',d=12}
local l,j,a1=a.Check.roll(o,'wave'..D.sk..b.id)a.Check.learn(D.sk,3,'teacher')a.Rep.add(D.g,l>=0 and 6 or-2,true)if l>=0 then
a.Self.fame(b.id,3)if D.g=='gov'then a.Rep.add('workers',-3,true)elseif D.g=='workers'then a.Rep.add('biz',-2,true)end
if l==0 then a.Mind.change(c,5)end
else a.Mind.change(c,8)end
return a.Check.say(l,j,a1)elseif fu=='drivers'then a.Rep.add('workers',5,true);a.Rep.add('biz',-3,true)elseif fu=='welcome'then
local g=a.Memory.meet(b,20+ey(30))a.Self.mark('kind')if g then a.Memory.remember(g,'help');g.rel=35;return a.People.name(g)end
end
if D.guard and aY then aY.guard=true end
if D.ill then
if not c.ill and ey(100)<=D.ill then ws(c);return G(D.bad)end
return G(D.out)end
if fu=='site'then c.did.site=a.st.day
elseif fu=='flood'then if aY then aY.left=N(1,aY.left-3)end
elseif fu=='strike'then
local B=w7(b.id)
if not B then return end
B.due,B.out=0,a.st.day+7
if ey(100)<=60 and(B.plus or 0)<9*P then
B.plus=(B.plus or 0)+3*P
return cl(d(-1669))end
return d(-1670)
elseif fu=='wait'or fu=='vol'then
if E.age()>50 then return fu=='vol'and d(-1671)or nil end
if am.defs.draft then am.push('draft',{});return end
if fu=='vol'then return d(-1672)end
end
end
do
local function gc(i,j)local f=iI:get(i.k);return f and f.o[j]or{}end
local function aL(i)return a.st.towns[i.town]or E.town()end
local ic={}for j=1,3 do
ic[j]={function(i)return cl(G(gc(i,j)[1]))end,function(i)return xP(gc(i,j),W(),aL(i),cL.active(i.k,i.town))end,
can=function(i)return xO(gc(i,j),W(),aL(i))end}end
local function bN(i)local f,b=iI:get(i.k),a.st.towns[i.town];return G(f.t)..' · '..(f.land and G(mE(a.W.natOf(b or E.town())))or b and w.name(b)or'?')end
local function at(i)local f,b=iI:get(i.k),a.st.towns[i.town];return(G(f.x):gsub('{c}',b and w.name(b)or'?'))..'\n\n'..G(f.e)end
for j=1,3 do
local D={}for p=1,j do D[p]=ic[p]end
am.def('wev'..j,{t=bN,x=at,o=D})end
end
local function EF()local q,aS,c=a.st,de(),W()local z=c.town
if ey(100)<=30 then z=ey(#q.towns)end
local b=q.towns[z]local dT={'epidemic','building','fair','fair','harvest'}
if a.hash(q.seed,q.day,z)%3==0 then
local M=zN[a.hash(q.seed,q.day,112)%#zN+1]if cL.wave(M)and(not aS.waves or(aS.waves[M]or 0)<=q.day)then dT[#dT+1]=M;dT[#dT+1]=M end
end
if w7(z)and w.pop(b)>=150 then dT[#dT+1]='strike'end
if J.around(b,'w')>0 then dT[#dT+1]='flood'end
if ey(12)==1 and q.day>=3*336 and not(aS.war and q.day-aS.war<15*336)then dT={'war'}end
if#dT>1 and ey(4)==1 then dT[#dT+1]='crisis';dT[#dT+1]='boom'end
for C=1,4 do
local M=dT[ey(#dT)]
local kk=M==aS.last
for C,aY in ipairs(aS.ev)do if i2(aY,z)and(aY.k==M or iI:get(M).land and iI:get(aY.k).land)then kk=true end end
if not kk then aS.last=M;cL.spawn(M,z);return end
end
end
local function dw(Q,z,mh)local O,y=iW(),100
if not O or not O[1]then return y end
for C,aY in ipairs(O)do
local A=Q[aY.k]if A and i2(aY,z)then y=y*(mh and A[mh]or A)//100 end
end
return y
end
for C,z in ipairs{'buy_food','meal','dine','clothes'}do
local i=T.by[z]local aH=i and i.cost
if i and(type(aH)=='number'and aH>0 or type(aH)=='function')then
local mh=z=='buy_food'and 1 or 2
i.cost=function(b,k)local y=type(aH)=='function'and aH(b,k)or aH
if not iW()or not a.st.press.ev[1]then return y end
if z~='clothes'then y=y*dw(Ah,b.id,mh)//100 end
if cL.active('fair',b.id)then y=y*85//100 end
return y
end
end
end
local DW=w.wage
function w.wage(b,aH)local y=DW(b,aH)local O=iW()if O and O[1]then y=y*dw(A3,b.id)//100 end
return y
end
local DX=w.yield
function w.yield(b,k)local n=DX(b,k)if n>0 and iW()and iW()[1]then
local f=w.at(b,k)if f and f.cap>0 and cL.active('influx',b.id)then n=n*11//10
elseif f and f.cap==0 then
if cL.active('panic',b.id)or cL.active('crisis',b.id)or cL.active('revolt',b.id)then n=n*4//5 end
if cL.active('air',b.id)or cL.active('television',b.id)or ae.retail(f)and cL.active('motors',b.id)then n=n*11//10 end
end
end
if n>0 and iW()and cL.active('fair',b.id)then
local f=w.at(b,k)if f and f.cap==0 then n=n*13//10 end
end
return n
end
local DV=E.vacancies
function E.vacancies(b)local F=DV(b)local O=iW()if O and O[1]then
local o=w.scan(b)if o.cutWeek~=o.vacWeek then
o.cutWeek=o.vacWeek
local lu
for C,aY in ipairs(O)do if uG[aY.k]and i2(aY,b.id)then lu=L(lu or 9,uG[aY.k])end end
if lu then for j=#F,1,-1 do if j%lu==0 then table.remove(F,j)end end end
end
end
return F
end
if T.by.apply then
local p9=T.by.apply.test
T.by.apply.test=function(c,b,k,h)
if iW()and cL.active('strike',b.id)then return d(-1673)end
return p9 and p9(c,b,k,h)end
end
local function FZ()
local q,aS,c=a.st,de(),W()for j=#aS.ev,1,-1 do
local aY=aS.ev[j]aY.left=aY.left-1
local aZ,au,Eg=(Ag[aY.k]or''):match('(%a+) (%a+) (%d)')if aZ then
for z=aY.town==0 and 1 or aY.town,aY.town==0 and#q.towns or aY.town do
local b=q.towns[z]local K=i2(aY,z)and(aZ=='world'and b[au]or b[aZ])//1000*tonumber(Eg)or 0
if K>0 then a.pay(aZ=='world'and'world'or{z,aZ},au=='world'and'world'or{z,au},K,'event')end
end
end
if aY.left<=0 then
table.remove(aS.ev,j)if i2(aY,c.town)then cL.note('event',{'0QA','0QA'},0,iI:get(aY.k).t)end
end
end
local eK=aS.plan
if eK and q.day>=eK.day then
aS.plan=nil
local iV
for C,aY in ipairs(aS.ev)do if aY.k==eK.k and i2(aY,eK.town)then iV=true end end
if not iV and q.towns[eK.town]then cL.spawn(eK.k,eK.town)end
elseif q.day>=aS.next then
aS.next=q.day+18+ey(24)
EF()end
end
local dI=a.data(232,39,39,nil)local rc=a.data(271,44,44,nil)local l6='182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function zY(n)n=tostring(n);for k=1,#l6//4 do if l6:sub(k*4-3,k*4)==n then return k end end end
local rh=6
local function n0(j)return a.cap(G(lR('months')[(j-1)%12+1]))..' '..(j-1)//12 end
local function mD(Y)return(a.st.y0+Y//336)*12+Y%336//28+1 end
local function xY(b)return G(lR('papers')[a.hash(a.st.seed,b.id,13)%6+1])end
local AY=a.data(315,52,52,nil)local uY,uF={0,0,18,32},{18,0,14,20}local AR={[6]=19101960,[7]=19221950,[8]=19501970,[9]=19571985,[10]=19651999,[11]=19952100,[18]=19001975,[26]=19001965,[50]=19552100}local nc=a.data(367,8,8,nil)local z8={'0TQ','0TQ'}local function r5(b)local v=a.st.day
local j=mD(v)if w.has(b,'ads')then return j end
if w.has(b,'mail')then return v%28>=(w.pop(b)<150 and 4 or 1)and j or j-1 end
end
local function w4(j)for C,em in ipairs(de().iss)do if em.n==j then return em end end end
local function xw(b)if a.Civic and a.Civic.mayor then return a.Civic.mayor(b)end
local l=a.hash(a.st.seed,b.id,77)return _.name({f=false,n=l%12+1,s=l//12%16+1})end
local function bD(h2,j,bW,F)local ag,dS={},uY[h2]local n=(j-1)//12
for k=1,uF[h2]do
local e_=AR[dS+k]if not e_ or n>=e_//10000 and n<=e_%10000 then ag[#ag+1]=k end
end
local cb,tl=a.st.seed,#a.st.towns
for B=1,bW do
local k=ag[(a.hash(cb,h2*91,17)%#ag+j*3+B)%#ag+1]local i=a.hash(cb,j*11+h2*5+B,3)%tl+1
local e=a.hash(cb,j*13+h2*7+B,9)%tl+1
if e==i then e=e%tl+1 end
F[#F+1]={h2,'T',k,i,e,2+a.hash(cb,j*5+B,h2)%8}
end
end
local function pf(j,b)local q,aS,c=a.st,de(),W()local i={}local eQ=0
for C,aY in ipairs(aS.ev)do
if eQ<2 then i[#i+1]={1,'E',aY.k,aY.town,aY.left,aY.nat};eQ=eQ+1 end
end
local eK=aS.plan
if eK and eK.day>q.day and eQ<2 then i[#i+1]={1,'F',eK.k,eK.town};eQ=eQ+1 end
local zZ=zY((j-1)//12)if zZ and eQ<3 then i[#i+1]={1,'Y',zZ};eQ=eQ+1 end
bD(1,j,3-eQ,i)local x=c.fame and c.fame[b.id]or 0
if x>=40 then i[#i+1]={3,'H',b.id,x}else
local o=w.scan(b)local r,C,B=w.labour(b)i[#i+1]={3,'M',b.id,V(58-(o.shut*2+o.ruins*3)*40//N(1,#b.plots)+(b.gov>0 and 6 or-10)+(B>=r and 6 or-6),15,88)}
end
bD(3,j,2,i)bD(4,j,2,i)if j%4==0 then i[#i+1]={4,'G',a.hash(q.seed,j,5)%4+1,0,0}else i[#i+1]={4,'K',(j*17+q.seed%1000)%rc.n+1}end
return i
end
local function Bd(i,b)local q=a.st
local fn
for C,t in ipairs(E.leads(b,5))do
local p,aq=q.towns[t.id],t.best
i[#i+1]={2,'J',t.id,w.kindOf(p.plots[aq.plot]),aq.tier,a.Work.weekPay(q.hero,{town=p.id,plot=aq.plot,tier=aq.tier}),t.n,0,t.mins,aq.plot}end
for C,l in ipairs(J.roadsOf(b.id))do
local z=l[1]==b.id and l[2]or l[1]local p=q.towns[z]local r,C,B=w.labour(p)
if not fn and r-B>r//10 then fn=z end
end
if fn then i[#i+1]={2,'D',fn}end
local zy,ad=J.nearest(b.id,'study3')if zy and not w.has(b,'study3')then i[#i+1]={2,'U',zy,ad.mins}end
for C,t in ipairs(i)do
if t[2]=='G'then
local b9,kO,fy=1,1,0
for z,p in ipairs(q.towns)do
local g=w.pop(p)fy=fy+g
if g>w.pop(q.towns[b9])then b9=z end
if g<w.pop(q.towns[kO])then kO=z end
end
if t[3]==1 then t[4],t[5]=b9,w.pop(q.towns[b9])elseif t[3]==2 then t[4],t[5]=kO,w.pop(q.towns[kO])elseif t[3]==3 then t[5]=fy end
end
end
end
for z,cK in('issue ads issue2 mail'):gmatch('(%w+) (%a+)')do
local i={id=z,cat='press',tag=cK,mins=10,cost=P,tire=0,from=0,to=a.DAY+1,name=cK=='ads'and{'0TR','0TR'}or{'0TS','0TS'},
test=function(c,b)local j=r5(b)if not j then return d(-1885)end
if w4(j)then
if j<mD(a.st.day)then return d(-1886)end
return d(-1887)
end
end,run=function(c,b)local aS,j=de(),r5(b)local em={n=j,a=pf(j,b),ad=(a.hash(a.st.seed,7,3)%nc.n+j)%nc.n+1,c=b.id}Bd(em.a,b)for C,l in ipairs(a.st.reports or{})do
if mD(l.day)+1==j then table.insert(em.a,1,{1,'local',l})end
end
aS.iss[#aS.iss+1]=em
table.sort(aS.iss,function(h,n)return h.n<n.n end)while#aS.iss>rh do table.remove(aS.iss,1)end
cL.view=j
c.paper=a.st.day//7
return d(-1888)
end}T.list[#T.list+1]=i;T.by[z]=i
end
local function jB(t)local q=a.st
local function hr(z)local b=q.towns[z or 0];return b and w.name(b)or'?'end
local M=t[2]if M=='local'then
local l=t[3]return a.Legacy.article(l)elseif M=='T'then
local em=t[3]<=uF[t[1]]and AY:get(uY[t[1]]+t[3])
if not em then return'?',''end
local qJ,ze=q.towns[t[4]],q.towns[t[5]]local eW,b4=qJ and a.W.natOf(qJ)or qc(),ze and a.W.natOf(ze)local oe={a=hr(t[4]),b=hr(t[5]),m=qJ and xw(qJ)or'?',n=tostring(t[6]),l=G(mE(eW)),k=G(b4 and b4~=eW and(a.st.nn or 1)>1 and mE(b4)or rj(t[4]+t[6],eW))}
return(G(em[1]):gsub('{(%a)}',oe)),(G(em[2]):gsub('{(%a)}',oe))elseif M=='E'or M=='F'then
local f=iI:get(t[3])if not f then return'?',''end
local aL=(t[4]or 0)>0 and t[4]or nil
local cZ=aL and hr(aL)or G(mE(t[6]or qc()))if M=='E'then return G(f.t)..' · '..cZ,G(f.e)..a.F(d(-1889),t[5]),aL end
return d(-1890)..G(f.t)..' · '..cZ,d(-1891)..G(f.e),aL
elseif M=='Y'then
local n=dI:get(t[3])return d(-1892),n and G(n[2])or''
elseif M=='J'then
local f=ae.list[t[4]]local bN=t[10]and f and a.Work.postName(f.id,t[10],t[5],a.year())or a.T(ae.tier[t[5]].name)return hr(t[3])..' · '..a.money(t[6])..d(-818),(t[9]and a.F(d(-1893),f and a.T(f.name)or'?',bN,t[7],a.span(t[9]))
or a.F(d(-1894),f and a.T(f.name)or'?',bN,t[7],t[8])),t[3]elseif M=='D'then
return hr(t[3])..d(-1895),d(-1896)
elseif M=='U'then
return d(-1897),a.F(d(-1898),hr(t[3]),a.span(t[4])),t[3]elseif M=='M'then
local b=q.towns[t[3]]local m=t[4]
return d(-1899)..(b and xw(b)or'?'),hr(t[3])..d(-1900)..V((m+5)//10,1,9)..d(-1901)..(m>=60 and d(-1902)or m>=45 and d(-1903)or d(-1904))
elseif M=='H'then
return d(-1905),E.name()..d(-1906)..hr(t[3])..d(-1907)
elseif M=='K'then
return d(-1908),G(rc:get(t[3])or rc:get(1))elseif M=='G'then
local p=t[3]local m
if p==1 and t[4]>0 then m=a.F(d(-1909),hr(t[4]),t[5])
elseif p==2 and t[4]>0 then m=a.F(d(-1910),hr(t[4]),t[5])elseif p==3 and t[5]>0 then m=a.F(d(-1911),t[5])
else m=d(-1912)end
return d(-1908),m
end
return'?',''end
local uH=a.data(375,72,72,nil)local oL='town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'..'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
..'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'..'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
..'old home;old town;prison;prison tire;'cL.DAILY,cL.ADS=uH,nc
local fb={'0EN','0EN'}local function Db(c,b,cZ,aS)local m={tire=not(c.ill and c.ill.sev>=2)}for j=1,6 do if c.cash>=j*P then m['c'..j]=true end end
if c.jail or c.prison then m.prison=true;return m end
local A=a.month()m[(A==12 or A<=2)and'winter'or A<=5 and'spring'or A<=8 and'summer'or'autumn']=true
if aS.town and aS.town~=b.id then m.road=true;return m end
m.town=true
local n,bA=a.year(),w.pop(b)if n>=1975 or n>=1955 and w.count(b,'block')>0 then m.modern=true elseif bA<1500 and n<1985 then m.old=true end
if n>=1958 and(m.modern or n>=1975)then m.tv=true end
if n>=1996 then m.net=true end
m[bA>=1500 and'city'or'small']=true
if c.job and c.job.town==b.id and a.weekday()<=5 then m.job=true end
if cZ=='home'then m.home=true elseif cZ=='street'then m.street=true end
local x=sB(b.id)
if x and x.rel>=35 then m.friend=true end
if c.ill then m.ill=true end
for k=1,#b.plots do
local g=b.plots[k]if g>>16&3==2 and g&63>0 and ae.list[g&63].cap==0 then m.firm=true;break end
end
if c.mayor==b.id then m.mayor=true end
if c.cash<5*P then m.poor=true elseif c.cash>=400*P then m.rich=true end
return m
end
function cL.happen(cZ,Cy)local aS,c,b=de(),W(),E.town()local e0=Db(c,b,cZ,aS)local k=Cy
if not k then
local cM,f={},0
for bT in oL:gmatch('([^;]*);')do
f=f+1
local ag,aP=true,false
for r in bT:gmatch('%w+')do
if not e0[r]then ag=false end
if r~='town'and r~='tire'and not r:find('^c%d')then aP=true end
end
for C,l in ipairs(aS.recent)do if l==f then ag=false end end
if ag then
cM[#cM+1]=f
if aP then cM[#cM+1]=f end
end
end
if#cM==0 then return end
k=cM[ey(#cM)]end
local v=uH:get(k)if not v then return end
aS.recent[#aS.recent+1]=k
if#aS.recent>16 then table.remove(aS.recent,1)end
local x,B=sB(b.id),c.job
local w6=B and w.at(a.st.towns[B.town],B.plot)local h={c={w.pair(b)},f=x and{_.pairs(x)}or{{'0V1','0V1'}},w={w6 and w6.name or fb}}
return cC('case',c.town,{v[2]},rE(v[3],b),h)end
local function jb(cZ)local q,c=a.st,W()if not c or c.dead then return end
local aS=de()local j=mD(q.day)if j~=aS.mon then
aS.mon=j
if not aS.plan and ey(2)==1 then
local jN={'fair','building','fair','flood','epidemic'}
local z=ey(3)>1 and c.town or ey(#q.towns)local M=jN[ey(#jN)]if M=='flood'and J.around(q.towns[z],'w')==0 then M='fair'end
aS.plan={k=M,town=z,day=q.day+12+ey(14)}end
end
local n=a.year()if not aS.y then aS.y=n
elseif aS.y~=n and a.month()>=3 then
aS.y=n
local k=zY(n)if k then cL.note('world',dI:get(k)[2],0)end
end
if aS.ev[1]and not c.ill then
local aX=0
for C,aY in ipairs(aS.ev)do
if rg[aY.k]and i2(aY,c.town)then aX=aX+(aY.guard and rg[aY.k]//2 or rg[aY.k])end
end
if aX>0 then
if c.food<30 then aX=aX*2 end
if c.clean<20 then aX=aX*2 end
aX=aX*(8-E.q(6))//8
if ey(1000)<=aX then
ws(c)cL.note('body',{'0V2','0V2'},c.town)
end
end
end
local B=c.job
if B and B.out then if q.day<B.out then B.due=0 else B.out=nil end end
aS.gap=aS.gap-1
if aS.gap<=0 and ey(4)==1 then aS.gap=3;cL.happen(cZ)end
aS.town=c.town
end
a.on('night',jb)a.on('week',function()local c=a.st and W()if not c or c.dead then return end
FZ()local kz=de().iss
if kz[1]and kz[#kz].n>=mD(a.st.day)-1 then c.paper=a.st.day//7 end
end)if T.by.paper then
for j=#T.list,1,-1 do if T.list[j].id=='paper'then table.remove(T.list,j)end end
T.by.paper=nil
end
local za=s.tabs
local function f7(m)
local cS=s.wrap(m,20,446)return{'img',#cS*26+2,function(u,h,n)for k,O in ipairs(cS)do s.bold(h,n+(k-1)*26,O,20)end end}end
local function h3()return{'img',14,function(u,h,n,r)u:line(h-2,n+6,h+r+2,n+6)end}end
local nX,sT=1,nil
s.journalTabs=s.journalTabs or{}
local function BL(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1987)};return end
local jO,ac={},1
for k=#v,1,-1 do
local A=v[k][1]//28
if jO[#jO]~=A then jO[#jO+1]=A;if A==sT then ac=#jO end end
end
local A=jO[ac]e[#e+1]={'img',46,function(u,h,n,r)if jO[ac+1]then
u:rect(h,n,64,38);s.chevron(h+32,n+19,true)s.hit(h,n,64,38,function()sT=jO[ac+1];s.page=1 end)end
s.mid(h,r,n+6,n0(mD(A*28)),22,true)if ac>1 then
u:rect(h+r-64,n,64,38);s.chevron(h+r-32,n+19)
s.hit(h+r-64,n,64,38,function()sT=jO[ac-1];s.page=1 end)end
end}local h2=lR('rub')for k=#v,1,-1 do
local t=v[k]if t[1]//28==A then
local Y=t[1]local F2=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(h2[t[2]]or h2.life)
local cS=s.wrap(cL.line(t,a.ru),20,446)local fV=24+#cS*26
e[#e+1]={'img',fV+12,function(u,h,n,r)s.text(h,n,F2,16)for f,O in ipairs(cS)do s.text(h,n+22+(f-1)*26,O,20)end
u:line(h-2,n+fV+5,h+r+2,n+fV+5)end}elseif t[1]//28<A then break end
end
end
local function ts(e)local kz=de().iss
if#kz==0 then e[#e+1]={'t',d(-1988)}end
for k=#kz,1,-1 do
local j=kz[k].n
e[#e+1]={'b',n0(j),function()cL.view=j;s.go('press')end}e[#e+1]={'s',(jB(kz[k].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1989),function()cL.view=nil;s.go('press')end}end
ar.journal=function()
sw()local cW,h8={d(-1990),d(-1991)},{BL,ts}for C,t in ipairs(s.journalTabs)do cW[#cW+1]=a.T(t[1]);h8[#h8+1]=t[2]end
if nX>#h8 then nX=1 end
local e={{'h',d(-771)},za(cW,nX,function(v)nX=v end)}
h8[nX](e)return e
end
ar.events=function()local aS,c,b=de(),W(),E.town()local e={{'h',d(-1992)}}for C,aY in ipairs(aS.ev)do
local f=iI:get(aY.k)local bn=i2(aY,b.id)e[#e+1]=f7(G(f.t)..' · '..G(zR(aY)))e[#e+1]={'t',G(f.e)}
e[#e+1]={'s',a.F(d(-1993),aY.left)..(bn and''or' '..d(-1994))}if aY.k=='building'and bn then
e[#e+1]={'b',cl(G(f.o[1][1])),function()xP(f.o[1],c,b);a.note(d(-1995));a.save()end,nil,xO(f.o[1],c,b)}
elseif not bn and aY.town>0 then
e[#e+1]={'b',d(-1996),function()s.go('trip',aY.town)end}end
e[#e+1]=h3()end
if#aS.ev==0 then e[#e+1]={'t',d(-1997)}end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V8','0V8'},'events',function()local O=iW();return O and O[1]~=nil end}
local lB=1
local fc={}a.on('begin',function()fc={}end);a.on('load',function()fc={}end)ar.press=function()local q,aS,c,b=a.st,de(),W(),E.town()local j=r5(b)local em=w4(cL.view or j or 0)if not em then
cL.view=nil
local e={{'h',xY(b)},{'s',d(-1998)}}
if j then
if fc.n~=j or fc.t~=b.id or fc.st~=q or fc.ru~=a.ru then fc={n=j,t=b.id,st=q,ru=a.ru,s=(jB(pf(j,b)[1]))}end
e[#e+1]=f7(n0(j))e[#e+1]={'t',d(-1999)..'«'..fc.s..'».'}e[#e+1]={'t',d(-2000)}
local i=T.by[w.has(b,'ads')and'issue'or'issue2']e[#e+1]={'b',cl(d(-2001)),function()T.run(i)if c.dead then a.forget();s.home('dead')else lB=1;a.save()end
end,a.span(i.mins),T.can(i)}else
e[#e+1]={'t',d(-2002)}
end
if#aS.iss>0 then
e[#e+1]={'b',d(-2003),function()cL.view=aS.iss[#aS.iss].n;lB=1 end}end
return e
end
local e={{'h',xY(q.towns[em.c]or b)..' · '..n0(em.n)},za({d(-2004),d(-2005),d(-2006),d(-2007)},lB,function(v)lB=v end)}
local dc
for C,t in ipairs(em.a)do
if t[1]==lB then
local bN,eP,c8=jB(t)dc=true
e[#e+1]=f7(bN)e[#e+1]={'t',eP}if c8 and c8~=b.id and q.towns[c8]then e[#e+1]={'b',d(-1996)..': '..w.name(q.towns[c8]),function()s.go('trip',c8)end}end
e[#e+1]=h3()end
end
if lB==4 then
local fm=nc:get(em.ad)or nc:get(1)e[#e+1]=f7(d(-1547))e[#e+1]={'t',G(fm[1])}if em.done then e[#e+1]={'s',d(-2008)}elseif em.n~=j or em.c~=b.id then e[#e+1]={'s',d(-2009)}
else
e[#e+1]={'b',cl(G(fm[2])),function()q.min=q.min+fm[3]c.energy=N(0,c.energy-E.tire(fm[4]))em.done=true
local xr=not fm[7]or ey(100)<=60
local an=xr and fm[5]or{cash=(fm[5].cash or 0)<0 and fm[5].cash or nil}a.note(cC('ad',c.town,{fm[1],fm[6]and(xr and fm[6]or fm[7])or z8},rE(an,b)))
a.save()end,nil,c.energy<E.tire(fm[4])+5 and d(-1668)or(fm[5].cash or 0)<0 and c.cash<-fm[5].cash*P and d(-226)or q.min+fm[3]>a.DAY and d(-466)or nil}
end
elseif lB==2 and not dc then e[#e+1]={'t',d(-2010)}end
e[#e+1]={'gap',8}local ac=1
for k,h in ipairs(aS.iss)do if h==em then ac=k end end
local u={'g'}local function au(A,aR)u[#u+1]={aR or n0(A),function()cL.view=A;s.page=1 end}end
if ac>1 then au(aS.iss[ac-1].n)end
if ac<#aS.iss then au(aS.iss[ac+1].n)elseif j and em.n<j then au(j,d(-2011))end
if#u>1 then e[#e+1]=u end
return e
end
s.dealsMore[#s.dealsMore+1]={{'0V5','0V5'},'press'}s.spotMore[#s.spotMore+1]=function(e,b,k)
if not w.isOpen(b,k)then return end
local e0=w.at(b,k).tags or''if e0:find('ads',1,true)or e0:find('mail',1,true)then
e[#e+1]={'b',d(-2012),function()cL.view=nil;s.go('press')end}end
end
end

end}
