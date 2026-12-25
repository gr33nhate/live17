local zOo={}
do
local BD,E,FX,G,J,M,P,R,S,W,_,a,aC,aw,bL,bg,cF,cH,cU,d,d2,eE,f,f1,iW,jR,n0,oV,rn,vJ,wR,xN,y,zZz=Sim.coldEnv[6169]()
zOo[1]=function()return{t={'0ML','0ML'},
{x={'0MM','0MM'},
o={{{'0MN','0MN'}},{{'0MO','0MO'},function(f)aw(f,6)end}},start=function(l,aR)l.cid=aR end,aim={'0MP','0MP'},weeks=12,done=function(f,l)return eE(f,l,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0MQ','0MQ'},
o={{mark='honest',{'0MR','0MR'},function(f,l)l.n=1;bg(l.cid,25);f.traits.record=nil;d2(8)end},{{'0MS','0MS'},function(f,l)l.n=2;f.traits.record=nil;f.cash=f.cash+25;f.mood=P(0,f.mood-25)end},
{{'0MT','0MT'},function(f,l)l.n=3;f.stress=W(f.stress+8,0,100)end}},aim={'0MU','0MU'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and _(l.cid)end},{x={'0MV',
'0MV'},xs={{'0MW',
'0MW'},{'0MX',
'0MX'}},o={{{'0MY','0MY'},function(f,l)f.traits.foreign,f.traits.record=nil,nil;f.home=l.cid;cU('Пристав Ганс','Officer Hans',d(-1443),l.cid,60);aw(f,22)end},
{{'0Ma','0Ma'},function(f)f.traits.record=nil;f.cash=f.cash+40;aw(f,10)end}}}}end
zOo[2]=function()return{t={'0Mb','0Mb'},{x={'0Mc',
'0Mc'},o=jR,start=function(l,aR)l.home=aR;l.cid=iW(aR,1,function(c)return y.pop(c)>=400 end)end,
aim={'0Md','0Md'},done=function()return rn()<=70 end},{x={'0Me',
'0Me'},o={{{'0Mf','0Mf'},function(f,l)f.cash=f.cash+60;l.n=1;bg(l.home,-8)end},
{{'0Mg','0Mg'},function(f,l)l.n=2;f.energy=P(5,f.energy-15);bg(l.home,20);f.cash=f.cash+25 end},{mark='brave',{'0Mh','0Mh'},function(f,l)l.n=3;aw(f,6)end}},aim={'0LU','0LU'},done=function()return rn()<=0 end},
{x={'0Mi','0Mi'},
xs={{'0Mj','0Mj'},
{'0Mk','0Mk'}},
o={{{'0Ml','0Ml'},function(f,l)cU('Сашка с межи','Sasha from next door',d(-1325),l.home,60);d2(10);aw(f,22)end},{{'0Mm','0Mm'},function(f,l)if not n0(l.home,'coop',nil,30)then return false end;f.hasRec=true end}}}}end
zOo[3]=function()return{t={'0Mn','0Mn'},{x={'0Mo',
'0Mo'},o={{{'0Mp','0Mp'},function(f)aw(f,8)end},{{'0Mq','0Mq'},function(f,l)l.n=1 end}},
start=function(l,aR)l.cid=aR end,aim={'0Mr','0Mr'},weeks=10,done=function(f,l)return eE(f,l,10)end},{x={'0Ms',
'0Ms'},o={{{'0Mt','0Mt'},function(f)f.cash=f.cash+22 end},{{'0Mu','0Mu'},function(f)aw(f,16);f.hasRec=true end}},
aim={'0Mv','0Mv'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0Mw',
'0Mw'},o={{{'0Mx','0Mx'},function(f,l)bg(l.cid,12);aw(f,25)end},{{'0My','0My'},function(f)aw(f,14);d2(6)end},{{'0Mz','0Mz'},function(f)aw(f,18)end}}}}end
zOo[4]=function()return{t={'0M+','0M+'},{x={'0M-','0M-'},
o={{{'0N0','0N0'},function(f,l)l.n=1;aw(f,8)end},{{'0N1','0N1'}}},start=function(l,aR)l.cid=aR end,aim={'0N2','0N2'},weeks=12,done=function(f,l)return eE(f,l,12)end},
{x={'0N3','0N3'},
o={{{'0N4','0N4'},function(f)aw(f,14);f.hasRec=true end},{{'0N5','0N5'},function(f,l)bg(l.cid,8);aw(f,6)end}},aim={'0N6','0N6'},days=336,done=function(f,l)return a.st.day-l.day>=336 end},
{x={'0N7','0N7'},
o={{{'0N8','0N8'},function(f,l)aw(f,25);bg(l.cid,6)end},{{'0N9','0N9'},function(f)aw(f,18)end}}}}end
zOo[5]=function()return{t={'0NA','0NA'},
{x={'0NB','0NB'},
o={{{'0NC','0NC'},function(f,l)l.n=1;aw(f,10)end},{{'0ND','0ND'},function(f)aw(f,6)end}},start=function(l,aR)l.cid=aR end,aim={'0NE','0NE'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0NF','0NF'},
o={{{'0NG','0NG'},function(f,l)l.n=2;f.energy=P(5,f.energy-12);aw(f,16)end},{{'0NH','0NH'},function(f)aw(f,6)end}},aim={'0NI','0NI'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0NJ','0NJ'},
xs={[2]={'0NK','0NK'}},
o={{{'0NL','0NL'},function(f)aw(f,28)end}}}}end
zOo[6]=function()return{t={'0NM','0NM'},{x={'0NN',
'0NN'},o={{{'0NO','0NO'},function(f,l)l.n=1;aw(f,8)end},{{'0NP','0NP'}}},
start=function(l,aR)l.cid=aR end,aim={'0NQ','0NQ'},weeks=10,done=function(f,l)return eE(f,l,10)end},{x={'0NR',
'0NR'},o={{{'0NS','0NS'},function(f,l)l.n=2;aw(f,12);f.hasRec=true end},{{'0NT','0NT'},function(f,l)bg(l.cid,8);aw(f,8)end}},
aim={'0KT','0KT'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0NU',
'0NU'},o={{{'0NV','0NV'},function(f,l)bg(l.cid,8);aw(f,24)end},{{'0NW','0NW'},function(f)aw(f,20)end}}}}end
zOo[7]=function()return{t={'0NX','0NX'},{x={'0NY','0NY'},
o={{{'0NZ','0NZ'}}},start=function(l,aR)l.cid=aR end,aim={'0Na','0Na'},weeks=4,done=function(f,l)return eE(f,l,4)end},{x={'0Nb',
'0Nb'},o={{mark='crook',{'0Nc','0Nc'},function(f,l)f.cash=f.cash+30;l.n=1
if a.rnd(100)<=40 then cH({case={'keep',60,21,3}},l.cid);a.note(d(-1511))end
end},{mark='honest',{'0Mh','0Mh'},function(f,l)l.n=3;f.stress=W(f.stress+10,0,100)end},{mark='kind',{'0Ne','0Ne'},function(f,l)local o=cU('Гриша Сиплый','Hoarse Gregory',d(-1513),l.cid,70);o.role=d(-1513);f.energy=P(5,f.energy-15);l.n=2 end}},
aim={'0Ng','0Ng'},done=function(f,l)local jJ=a.st.law and a.st.law.terms or 0
if jJ~=(l.terms or 0)then l.terms,l.base=jJ,f.weeksExp or 0 end
return(f.weeksExp or 0)-(l.base or 0)>=26 and not(a.st.law and a.st.law.cs[1])
end},{x={'0Nh','0Nh'},
o={{{'0Ni','0Ni'},function(f,l)f.traits.record=nil;aw(f,l.n==2 and 30 or 20);f.hasRec=true end}}}}end
zOo[8]=function()return{t={'0Nj','0Nj'},{x={'0Nk',
'0Nk'},o=jR,start=function(l,aR)l.home=aR;l.cid=aR;l.plot=S().home and S().home.plot end,aim={'0Nl','0Nl'},
done=function(f,l)return xN(l)>=4 end},{x={'0Nm','0Nm'},
o={{{'0Nn','0Nn'},function(f)f.cash=f.cash+35 end},{{'0No','0No'},function(f,l)l.n=1;aw(f,8)end}},aim={'0Np','0Np'},done=function(f,l)return xN(l)>=8 end},
{x={'0Nq','0Nq'},
o={{{'0Nr','0Nr'},function(f,l)aw(f,25);if l.n==1 then cU('Господин Н.','Mr N.',d(-1526),l.home,75);f.cash=f.cash+60 else cU('Господин Н.','Mr N.',d(-1526),l.home,45)end end}}}}end
zOo[9]=function()return{t={'0Nt','0Nt'},{x={'0Nu','0Nu'},
o=jR,start=function(l,aR)l.cid=aR end,aim={'0Nv','0Nv'},done=function(f)return vJ()and S().job~=nil end},{x={'0Nw',
'0Nw'},o={{{'0Nx','0Nx'},function(f,l)if not aC(f,10)then return false end;cU('Мария с рынка','Maria from the market',d(-1532),l.cid,66);aw(f,12)end},
{{'0Nz','0Nz'},function(f,l)cU('Мария с рынка','Maria from the market',d(-1532),l.cid,35)end},{{'0N+','0N+'},function(f)f.mood=P(0,f.mood-10)end}},aim={'0N-','0N-'},done=function(f)return(f.weeksExp or 0)>=26 end},
{x={'0O0','0O0'},
o={{{'0O1','0O1'},function(f)f.traits.foreign=nil;aw(f,25)end}}}}end
zOo[10]=function()return{t={'0O2','0O2'},{x={'0O3',
'0O3'},o=jR,start=function(l,aR)l.cid=iW(aR,2);l.cid2=iW(l.cid,3)end,aim={'0O4','0O4'},done=function(f,l)return _(l.cid)end},
{x={'0O5','0O5'},o={{{'0O6','0O6'},function(f,l)if not aC(f,10)then return false end;l.cid=l.cid2 end},
{{'0O7','0O7'},function(f,l)f.energy=P(5,f.energy-35);d2(4);l.cid=l.cid2 end},{{'0O8','0O8'},function(f,l)l.cid=l.cid2
if(f.stats[5]or 5)<6 then f.stress=W(f.stress+12,0,100);a.note(d(-1545))end
end}},aim={'0OA','0OA'},done=function(f,l)return _(l.cid)end},{x={'0OB',
'0OB'},o={{{'0OC','0OC'},function(f,l)local H7=cU('Сестра Нина','Sister Nina',d(-1549),l.cid,90);aw(f,35)
FX(l.cid,H7)a.note(d(-1550))end},{{'0OF','0OF'},function(f,l)cU('Сестра Нина','Sister Nina',d(-1549),l.cid,85);aw(f,25);f.cash=f.cash+25 end}}}}end
zOo[11]=function(z)if not zZz.gP0 then
zZz.gP0={n=0}local U,l=pcall(function()return ctx.storage:read(wR)end)for r in(U and type(l)=='string'and l or''):gmatch('[%w_]+')do
for g=2,#f1 do if f1[g].story==r and not zZz.gP0[r]then zZz.gP0[r]=true;zZz.gP0.n=zZz.gP0.n+1 end end
end
end
if z then return zZz.gP0[z]end
return zZz.gP0.n
end
zOo[12]=function(l,i_)l.ended=true
local aU
for g=2,#f1 do aU=aU or f1[g].story==l.id end
if not aU or bL.lived(l.id)then return end
zZz.gP0[l.id]=true;zZz.gP0.n=zZz.gP0.n+1
local F={}for g=2,#f1 do if zZz.gP0[f1[g].story]then F[#F+1]=f1[g].story end end
a.writeFile(wR,table.concat(F,' '))if i_ then return end
a.note(zZz.gP0.n==#f1-1 and d(-1552)or a.F(d(-1553),zZz.gP0.n,#f1-1))
end
zOo[13]=function(q)if type(q.story)=='table'and q.story.ended then bL.close(q.story,true)end end
zOo[14]=function(z)if z~=zZz.xz2 then
zZz.xz2,zZz.xA1=z,oV[z]and oV[z]()end
return zZz.xA1
end
zOo[15]=function(o)local l=a.st.story;return o.xo and o.xo[l and l.o or 0]or o.xs and o.xs[l and l.n or 0]or o.x end
zOo[16]=function(w)local l=a.st.story or{}local c=a.st.towns[l.cid or 0]local F=G(w):gsub('{c}',c and y.name(c)or'?'):gsub('{n}',tostring(l.n or'')):gsub('{h}',a.st.towns[l.home or 0]and y.name(a.st.towns[l.home])or'?')
F=F:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1')if l.nm then
local k=G(l.nm)local dQ,bx=a.People.cases(k,l.f)F=F:gsub('{p}',k):gsub('{g}',dQ):gsub('{v}',bx):gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')end
return cF(F)end
zOo[17]=function(o,l)if type(o.aim)=='function'then return o.aim(l)end return o.aim end
zOo[18]=function(z,aR)local eK=BD(z)if not eK then a.st.story=nil;return end
local l={id=z,ch=1,day=a.st.day,wk=0,pend=true}a.st.story=l
if eK[1].start then eK[1].start(l,aR)end
end
zOo[19]=function(g)local l,o=a.st.story,bL.chapter()if not l or not l.pend or not o then return end
local D=o.o[g]if not D then return false end
if D[2]and D[2](f,l)==false then return false end
a.Self.touch()l.pend=false
l.day,l.wk,l.localSh,l.localDays=a.st.day,S().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,bL.def().t,D[1])if not o.done or D.ends then
bL.close(l)
a.Bio.mile('story',bL.def().t)a.news({'0OI','0OI'},0,bL.def().t)end
return true
end
zOo[20]=function(j)local D=f1[j]or f1[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
zOo[21]=function(j,aB)local D=f1[j]or f1[1]local aR=bL.pickTown(j)local b=E.new(aR,aB)b.origin,b.born=j,aR
if D.foreign then
b.born=iW(aR,99)local bc=J.natOf(a.st.towns[aR])for z,c in ipairs(a.st.towns)do if J.natOf(c)~=bc then b.born=z;break end end
end
if D.go then
if b.cash%R>0 then a.pay('hero','world',b.cash%R,'story')end
D.go(f,aR)end
a.Self.touch()bL.start(D.story,aR)a.news({'0OW','0OW'},0,D.t,y.pair(a.st.towns[aR]))return b
end
zOo[22]=function()
local b=S()local N=M(b.debt or 0,b.cash,10*R)if N<=0 then return a.note(d(-1569))end
a.pay('hero','world',N,'debt')b.debt=b.debt-N
if b.debt<=0 then b.debt=nil;a.news({'0OY','0OY'},0)end
end
end
do
local AI,An,B8,C5,E,M,P,R,a,a6,aZ,af,ag,aq,b6,bD,by,cJ,cy,d,dG,dV,dY,fL,gZ,h6,hK,iL,iQ,iU,jL,jg,kA,l3,l5,lr,lu,lw,q2,qF,qJ,rD,sq,te,tf,tu,u8,vB,wJ,wV,wk,wx,xr,y,zK,zL=Sim.coldEnv[6170]()
zOo[23]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[24]=function(n,cN)local k=0
for x=1,#n do local B,o=n[x]:gsub(cN,'');k=k+o end
return k
end
zOo[25]=function(ac)local k=0;for x=1,#ac.r do for o=1,#ac.r[x]do k=k+vB(ac,x,o)-1 end end;return k end
zOo[26]=function(c,j)local ae=a.st.hero.home;return ae~=nil and ae.own==true and ae.town==c.id and ae.plot==j end
zOo[27]=function(c,j)local ac=dV(c,j)if not ac then
local g,f=y.at(c,j)ac=dY(c,j)if a.st.plans then a.st.plans[hK(c,j)]=nil end
local gA=g.cap==0 and a.Biz and a.Biz.cells(c,j)or''for o in gA:gmatch('.')do
local as=ac.r[#ac.r]if#as<tf and(#ac.r==1 or#as<#ac.r[#ac.r-1])then ac.r[#ac.r]=as..o
elseif#ac.r<te then ac.r[#ac.r+1]=o end
end
if g.cap<=8 and y.numOf(f)>0 and not iU(c,j)then ac.m,ac.q=1,M(g.cap,y.numOf(f))end
a.st.houses=a.st.houses or{}a.st.houses[hK(c,j)]=ac
end
ac.own=y.ownerOf(c.plots[j])==2 or nil
return ac
end
zOo[28]=function(c,j,k)local f=c.plots[j]local ay=y.numOf(f)if k==ay then return end
a.st.outside=a.st.outside+ay-k
c.plots[j]=f&~(255<<8)|k<<8
y.touch(c)end
zOo[29]=function(c,j,ac,cP,g)if g.cap>8 then return nil end
if y.condOf(c.plots[j])<3 then return 0 end
if ac.m==1 and not cP then return M(g.cap,ac.q or 3)end
return M(g.cap-(cP and 1 or 0),b6(ac.r,'r')+4*b6(ac.r,'d'))end
zOo[30]=function(c,j,ac,hI)if not y.isOpen(c,j)then return end
local g,f=y.at(c,j)local r=dG(c,j,ac,iU(c,j),g)if not r then return end
local k=y.numOf(f)if k>r or hI and k<r then sq(c,j,r)end
end
zOo[31]=function(c,ac,gf,j8)local m
if j8 then
m=gf*(cy(ac,'f')and 102 or 85)//100
else
local Ft=cy(ac,'f')and 120 or 100
local bK=y.pop(c)local N=(b6(ac.r,'r')*100+b6(ac.r,'d')*150)*Ft//100
+b6(ac.r,'s')*(bK<150 and 70 or bK<1500 and 110 or 140)+b6(ac.r,'p')*(cy(ac,'p')and 150 or 110)if N==0 then return 0 end
m=gf*N//(fL(ac.r)*100)if m>gf*5//4 then m=gf*5//4 end
end
return m
end
zOo[32]=function(c,j,cP)local g,f=y.at(c,j)
if not g or g.cap==0 or y.stageOf(f)~=0 then return 0 end
local bk=y.condOf(f)if bk<3 then return 0 end
local ac=dV(c,j)local gf=(ag.cost(g)+(ac and ac.inv or 0))//500
local Bv=70+bk*3
local hO=y.numOf(f)if g.cap>8 then
local m=gf*hO//g.cap*Bv//100
if cP then local k=fL((ac or dY(c,j)).r);m=m*(k-1)//k end
return m
end
ac=ac or dY(c,j)local r=dG(c,j,ac,cP,g)local m=zL(c,ac,gf,ac.m==1 and not cP)if r>0 then m=m*M(hO,r)//r end
return m*Bv//100
end
zOo[33]=function(aa)local ac=rD()
if not ac then return false end
if xr[aa]then return cy(ac,xr[aa])end
return lu[aa]~=nil and b6(ac.r,lu[aa])>0
end
zOo[34]=function(c,j,r)a.st.wall=a.st.wall or{};a.st.wall[hK(c,j)]=(c.plots[j]&63)*8+r end
zOo[35]=function(c,j)local r=wk(c,j);return r and qJ:get(r)[3]or 100 end
zOo[36]=function(c,j)local g,f=y.at(c,j)if not g then return 0 end
if g.id=='offices'then
if y.stageOf(f)~=0 or y.condOf(f)<3 then return 0 end
local bK=y.pop(c)return y.price(c,j)//500*(bK<600 and 80 or bK<3000 and 100 or 125)//100
end
if g.cap==0 then
local m=kA(c,j)if m>0 then local ac,hh=rD();if ac and hh==c and b6(ac.r,'f')>0 then m=m+m//20 end end
return m
end
if y.ownerOf(f)~=2 then return kA(c,j)end
return iQ(c,j,false)end
zOo[37]=function(c,j,N)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return false end
if y.ownerOf(c.plots[j])~=2 then a.note(d(-656));return false end
if y.condOf(c.plots[j])<4 then a.note(d(-1689));return false end
if b.cash<N then a.note(d(-1690)..a.money(N-b.cash)..'.');return false end
return true
end
zOo[38]=function(ac)return fL(ac.r)-zK(ac.r)end
zOo[39]=function(c,j,x,o,cN)local ac=iL(c,j)local g=y.at(c,j)
local aN,v=ac.r[x],jg[cN]local ay=aN and aN:sub(o,o)if not v or not ay or ay==''or ay==cN then return false end
if v[7]and not wx(g)then a.note(d(-1691));return false end
if v[6]and a.year()<v[6]then a.note(d(-1692)..v[6]..d(-1693));return false end
if v[5]and x>1 then a.note(d(-1694));return false end
local F6,bV=cN:find('[rdsp]')~=nil,ay:find('[rdsp]')~=nil
if F6 and not bV and iU(c,j)and An(ac)<=1 then a.note(d(-1695));return false end
local N=v[3]*R
if not l3(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.r[x]=aN:sub(1,o-1)..cN..aN:sub(o+1)ac.inv=P(0,ac.inv+N-AI(ay))E.fx({mood=3})l5(c,j,ac)return true
end
zOo[40]=function(ac,g,x,e3)local n=ac.r
if not(wx(g)and fL(n)<C5 or e3 and fL(n)<tf*te)then return false end
if x==#n+1 then return x<=te end
return n[x]~=nil and#n[x]<(x==1 and tf or#n[x-1])end
zOo[41]=function(c,g,x)return lr*(x==1 and wV or 100)//100*(wJ[g.id]or 100)//100*y.loc(c)//100 end
zOo[42]=function(c,j,x)local g=y.at(c,j)local ac=iL(c,j)local N=tu(c,g,x)if not q2(ac,g,x,g.cap==0 and a.Biz and a.Biz.of(c,j))or not l3(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.r[x]=(ac.r[x]or'')..'e'
ac.inv=ac.inv+N
a.note((x>1 and d(-1696)or d(-1697))..fL(ac.r)..'.')return true
end
zOo[43]=function(az,c)if az[1]=='s'then return not u8(c)and d(-1698)or a.year()>=1950 and d(-1699)or a.T(az[2])end
return a.T(az[2])end
zOo[44]=function(c,j,x,o,p)local ac=iL(c,j)local g=y.at(c,j)
local v=jg[ac.r[x]:sub(o,o)]local bC=vB(ac,x,o)if not v or p<=bC then return false end
if p==3 and(g.id=='hut'or aZ.wallOf(c,j)==1)then a.note(d(-1700));return false end
local N=v[3]*R*(qF[p]-qF[bC])//100
if not l3(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.ql=ac.ql or{}local aN=ac.ql[x]or''while#aN<#ac.r[x]do aN=aN..'1'end
ac.ql[x]=aN:sub(1,o-1)..p..aN:sub(o+1)ac.inv=ac.inv+N
E.fx({mood=3})return true
end
zOo[45]=function(c,j,cN)
local az=lw[cN]local ac=iL(c,j)if cy(ac,cN)then return false end
if az[5]and a.year()<az[5]then a.note(d(-1692)..az[5]..d(-1693));return false end
if not l3(c,j,az[3]*R)then return false end
a.pay('hero',{c.id,'biz'},az[3]*R,'build')ac.up=ac.up..cN
ac.inv=ac.inv+az[3]*R
E.fx({mood=8})a.note(B8(az,c)..d(-1701))return true
end
zOo[46]=function(c,j)local q,b=a.st,a.st.hero
local ac=jL(c,j)if not(iU(c,j)and b.town==c.id and b6(ac.r,'w')>0)then return false end
if b.did.bench==q.day then a.note(d(-1702));return false end
local ht=E.tire(15)if b.energy<ht+5 then a.note(d(-1703));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local N=16+b.skill//4+a.rnd(8)if c.folk<N then a.note(d(-1704));return false end
q.min=q.min+180
b.energy=b.energy-ht
b.did.bench=q.day
a.pay({c.id,'folk'},'hero',N,'wages')b.bench=(b.bench or 0)+1
local zc=b.bench%4==0 and b.skill<60
if zc then b.skill=b.skill+1 end
a.note(d(-1705)..a.money(N)..(zc and d(-1706)or''))
return true
end
zOo[47]=function(c,j)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if not y.isOpen(c,j)then a.note(d(-1707));return end
local ac=iL(c,j)if iU(c,j)then return end
if An(ac)==0 then a.note(d(-1708));return end
ac.m=0
b.home={town=c.id,plot=j,own=true}
a.Bio.mile('home',y.pair(c))l5(c,j,ac)a.note(d(-662))end
zOo[48]=function(c,j,bZ)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if y.condOf(c.plots[j])<3 or not y.isOpen(c,j)then a.note(d(-1709));return end
local ac=iL(c,j)local cP=iU(c,j)if cP then b.home=nil end
ac.m=bZ
l5(c,j,ac)a.note(cP and d(-1710)
or bZ==1 and d(-1711)or d(-1712))end
zOo[49]=function(c,j)local g=y.at(c,j);if g and g.cap>0 then local ac=iL(c,j);if iU(c,j)then ac.m=0;l5(c,j,ac)end end end
zOo[50]=function(c,j)local ac=dV(c,j);if ac then ac.own=nil;if ac.inv==0 then a.st.houses[hK(c,j)]=nil end end end
zOo[51]=function(t)a.Self.apply(t,{why='tired',from='world'})end
zOo[52]=function()aq({mood=20,fame=2});return d(-1716)end
zOo[53]=function()
local c=E.town()if c.folk>=6*R then a.pay({c.id,'folk'},'hero',6*R,'profit')end
aq({mood=4});return d(-1718)end
zOo[54]=function(h,r,c,u,l)
local e=M(r-16,36)for g=0,5 do local p=h+3+g*e/5;af({p,u-4,p,u-20})end
af({h+2,u-20,h+3+e,u-20,h+3+e,u,h+3+e,u-4,h+2,u-4,h+2,u,h+2,u-20});cJ(h+5,u-9,e-4,4)by(h+r-9,u-7,7,7);by(h+r-8,u-14,6,6);h6(h+r-14,u-3,3)local o=h+a6(e/2)af({o,c,o,c+8,o-12,c+10,o-12,c+15,o-14,c+18,o-10,c+18,o-12,c+15,o-12,c+10,o,c+8,o,c+17,o-2,c+20,o+2,c+20,o,c+17,o,c+8,o+12,c+10,o+12,c+15,o+10,c+18,o+14,c+18,o+12,c+15})
end
zOo[55]=function(h,r,c,u,l)local o=h+13
af({o,c,o,c+12});by(o-6,c+12,12,26);gZ(o,c+13,6,24,2);bD(h+29,u)if r>46 then local p=h+r-13;cJ(p-2,u-6,3,6);cJ(p+8,u-6,3,6);af({p,u-3,p+9,u-3})end
af({h+r-12,c+8,h+r-12,u-12,h+r-4,u-12,h+r-4,c+8,h+r-4,c+14,h+r-12,c+14,h+r-12,c+20,h+r-4,c+20,h+r-4,c+26,h+r-12,c+26})
end
zOo[56]=function(h,r,m)cJ(h-4,m-5,r+9,4)by(h+r-30,m-22,18,17);af({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})af({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
zOo[57]=function(c,j,ac)local g,f=y.at(c,j)
if y.stageOf(f)==1 then return d(-1727)end
if y.stageOf(f)==2 then return d(-1728)end
local cP=iU(c,j)local m=iQ(c,j,cP)if cP then return m>0 and d(-1729)..a.money(m)..d(-825)or d(-1730)end
if y.condOf(f)<3 then return d(-1731)end
if m>0 then return d(-1732)..a.money(m)..d(-1733)end
local r=dG(c,j,ac,false,g)if r and r>0 then return d(-1734)end
return d(-1735)end
zOo[58]=function(c,j,ac,bZ)local g,f=y.at(c,j)local bk=y.condOf(f)if bk<3 then return 0 end
local gf=(ag.cost(g)+ac.inv)//500
local m=zL(c,ac,gf,bZ==1)return m*(70+bk*3)//100
end
end
do
local D_,E,GU,J,a,ag,cT,d,dE,j5,n1,n9,oO,q8,t1,tb,w5,y=Sim.coldEnv[6171]()
zOo[59]=function(w)return type(w)=='table'or type(w)=='string'and w:sub(1,1)==w5 end
zOo[60]=function(q)if q.build==a.ver then return end
for B,t in ipairs(q.diary or{})do
if n1(t[3])then t[3]=not n1(t[4])and t[4]or''end
if n1(t[4])then t[4]=t[3]end
end
end
zOo[61]=function()local b=a.st.hero;return a.W.natOf(a.st.towns[b and b.town or 1])end
zOo[62]=function(c,j)local m=GU(c,j)if m>0 and j5()and j5()[1]then
local g=y.at(c,j)if g and g.cap>0 and cT.active('influx',c.id)then m=m*11//10
elseif g and g.cap==0 then
if cT.active('panic',c.id)or cT.active('crisis',c.id)or cT.active('revolt',c.id)then m=m*4//5 end
if cT.active('air',c.id)or cT.active('television',c.id)or ag.retail(g)and cT.active('motors',c.id)then m=m*11//10 end
end
end
if m>0 and j5()and cT.active('fair',c.id)then
local g=y.at(c,j)if g and g.cap==0 then m=m*13//10 end
end
return m
end
zOo[63]=function(i,c)local q=a.st
local f3
for B,t in ipairs(E.leads(c,5))do
local p,al=q.towns[t.id],t.best
i[#i+1]={2,'J',t.id,y.kindOf(p.plots[al.plot]),al.tier,a.Work.weekPay(q.hero,{town=p.id,plot=al.plot,tier=al.tier}),t.n,0,t.mins,al.plot}end
for B,n in ipairs(J.roadsOf(c.id))do
local z=n[1]==c.id and n[2]or n[1]local p=q.towns[z]local r,B,C=y.labour(p)
if not f3 and r-C>r//10 then f3=z end
end
if f3 then i[#i+1]={2,'D',f3}end
local B6,af=J.nearest(c.id,'study3')if B6 and not y.has(c,'study3')then i[#i+1]={2,'U',B6,af.mins}end
for B,t in ipairs(i)do
if t[2]=='G'then
local br,jG,fv=1,1,0
for z,p in ipairs(q.towns)do
local f=y.pop(p)fv=fv+f
if f>y.pop(q.towns[br])then br=z end
if f<y.pop(q.towns[jG])then jG=z end
end
if t[3]==1 then t[4],t[5]=br,y.pop(q.towns[br])elseif t[3]==2 then t[4],t[5]=jG,y.pop(q.towns[jG])elseif t[3]==3 then t[5]=fv end
end
end
end
zOo[64]=function(b,c)local a0,k=dE(),t1(c)local eX={n=k,a=q8(k,c),ad=(a.hash(a.st.seed,7,3)%oO.n+k)%oO.n+1,c=c.id}D_(eX.a,c)for B,n in ipairs(a.st.reports or{})do
if n9(n.day)+1==k then table.insert(eX.a,1,{1,'local',n})end
end
a0.iss[#a0.iss+1]=eX
table.sort(a0.iss,function(h,m)return h.n<m.n end)while#a0.iss>tb do table.remove(a0.iss,1)end
cT.view=k
b.paper=a.st.day//7
return d(-2146)
end
end
do
local CZ,Cy,D1,E,G,Ho,J,M,P,R,V,W,X,a,ab,ag,ak,bI,cF,ck,d,ee,g8,gH,km,m_,oB,rQ,s,tp,u9,uh,wZ,xK,y,yU=Sim.coldEnv[6172]()
zOo[65]=function(f)return f.tr or a.hash(f.n or 1,f.s or 1,(f.f and 1 or 2)+(f.name and#f.name[1]or 0),29)%6+1 end
zOo[66]=function(f)local n=a.hash(a.st.seed,a.st.day,(f.n or 1)*31+(f.s or 1),77)%10+1;return n<=3 and 1 or n<=7 and 2 or n<=8 and 3 or 4 end
zOo[67]=function(f)local i=ab.pairs(f);return(G(i):match('^%S+'))or''end
zOo[68]=function(i)return ab.pairs(ee(i)or{f=i.pf,n=i.pn,s=i.ps})end
zOo[69]=function(f)if f.town~=a.st.hero.town then return d(-728)end end
zOo[70]=function(c,O)for z in O:gmatch('%a+')do if y.count(c,z)>0 then return a.T(ag.list[ag.by[z]].name)end end
end
zOo[71]=function(f)local b,c=a.st.hero,a.st.towns[f.town]local r,B,C=y.labour(c)local A,bK,a5,i2,T,z3=a.month(),y.pop(c),f.age,f.rel,b.job,a.st.min
local h={h=b,t=c,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=z3>=720,morning=z3<300,job=T and true,idle=not T,mayor=b.mayor==c.id,ill=b.ill and true,tired=b.energy<30,rich=b.cash>=800*R,poor=b.cash<12*R,plant=gH(c,'plant factory mine')and true,small=bK<150,large=bK>=1500,crisis=r-C>r//10,boom=C>r,
old=a5>=50,young=a5<32,friend=i2>=55,new=i2<15,warm=i2>=30,jail=b.traits and b.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=T and T.town==f.town and T.plot==f.work}h.cold=h.winter
for B,p in ipairs(b.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for j=1,#c.plots do
local p=c.plots[j]if p&63>0 and y.ownerOf(p)==2 and ag.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
zOo[72]=function(c)local w=a.Civic and a.Civic.mayor and a.Civic.mayor(c)
if type(w)=='table'then w=(w.n or w.name)and ab.name(w)or G(w)end
if type(w)~='string'or w==''then w=ab.name({f=false,n=a.hash(a.st.seed,c.id,5)%12+1,s=a.hash(a.st.seed,c.id,6)%16+1})end
return(w:match('%S+$'))end
zOo[73]=function(w,f)local l=type(w)=='table'and cF(G(w))or w
local b,c=a.st.hero,a.st.towns[f.town]if l:find('{o}',1,true)then
local O={}for B,p in ipairs(b.pp)do if p~=f and p.town==f.town then O[#O+1]=p end end
local D=O[1]and O[a.hash(a.st.day,#l,f.n or 1)%#O+1]V.other=D
local aa=D and yU(D)or d(-2755)
l=l:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return aa end)end
l=l:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return ab.name(f)elseif o=='c'then return y.name(c)
elseif o=='m'then return rQ(c)elseif o=='r'then return f.work>0 and y.isOpen(c,f.work)and a.T(y.at(c,f.work).name)or d(-932)elseif o=='p'then return gH(c,'plant factory mine')or''elseif o=='w'then
local n=J.roadsOf(c.id)local p=n[1]and n[a.hash(a.st.day,f.s or 1,3)%#n+1]
return p and y.name(a.st.towns[p[1]==c.id and p[2]or p[1]])or d(-2756)end
end)return(l:gsub('{([^{}|]*)|([^{}|]*)}',f.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',b.sex==2 and'%2'or'%1'))end
zOo[74]=function(eo,z,f,h,cG)
local bt=z and km().seen
local c1,dB={},{}for j,p in ipairs(eo)do
local fM=type(p[1])=='table'local o,k5=fM and p[2],fM and p[3]if not(o and not h[o])and not(k5 and k5~=cG)then
local ay=false
if bt then for B,l in ipairs(bt)do if l==z*100+j then ay=true;break end end end
dB[#dB+1]=j
if not ay then c1[#c1+1]=j;if o or k5 then c1[#c1+1]=j end end
end
end
local L=#c1>0 and c1 or dB
if#L==0 then return''end
local j=L[bt and a.rnd(#L)or a.hash(a.st.day,f.n or 1,f.s or 1,f.rel)%#L+1]if bt then
bt[#bt+1]=z*100+j
if#bt>60 then table.remove(bt,1)end
end
local p=eo[j]return ck(type(p[1])=='table'and p[1]or p,f)end
zOo[75]=function(f,h)local b,c=h.h,h.t
local L={}if b.ill then L[#L+1]=d(-2757)end
if b.mood<40 then L[#L+1]=d(-2758)end
if b.energy<30 then L[#L+1]=d(-2759)end
if not a.Hero.works(b)then L[#L+1]=d(-2760)end
if h.m>=9 and(b.dress or 0)==0 then L[#L+1]=d(-2761)end
if not b.home then L[#L+1]=d(-2762)end
if b.cash>600*R and not h.boss then L[#L+1]=d(-2763)end
if b.job and not b.hasRec then L[#L+1]=d(-2764)end
local bB=E.rumour(c)if not bB then local n=J.roadsOf(c.id)[1];bB=n and a.st.towns[n[1]==c.id and n[2]or n[1]]end
if bB then
local aC,id=a.money(E.pay(bB,1)),gH(bB,'plant factory mine sawmill workshop')L[#L+1]=id and a.F(d(-2765),y.name(bB),aC,a.lower(id))
or a.F(d(-2766),y.name(bB),aC)end
if#L==0 then return d(-2355)end
return L[a.rnd(#L)]end
zOo[76]=function(f)return 35+(f.rel>=55 and 10 or 0)+(oB(f)==2 and 10 or 0)end
zOo[77]=function(f)V.p,V.ru,V.said,V.note,V.ask,V.mode,V.other=f,a.ru,nil,nil,nil,nil,nil
V.line=bI(ak:get('hello'),nil,f,xK(f))if(f.rel or 0)<40 and not f.kin then
for B,L in ipairs(ak:get('look'))do if a.Self.is(L[1])then V.said=ck(L[2],f);break end end
end
end
zOo[78]=function(aq,f)local b,c=a.st.hero,a.st.towns[f.town]a.Self.apply(aq,{as={satiety='food',craft='_'},why='tired',town=c,who=f,pay='gift'})if aq.craft and b.skill<30 then b.skill=b.skill+1 end
end
zOo[79]=function(f,h)local bt,L=km().seen,{}
for j=1,22 do
local o=Cy[j]if not o or h[o]then
local ay=false
for B,l in ipairs(bt)do ay=ay or l==2000+j end
if not ay then L[#L+1]=j end
end
end
if#L==0 then return end
local j=L[a.rnd(#L)]bt[#bt+1]=2000+j
if#bt>60 then table.remove(bt,1)end
V.ask,V.askText=j,ck(ak:get('ask'..j)[1],f)
end
zOo[80]=function(f,fs)local q=a.st
local b8=f.last~=q.day
local iD=f.rel
local U,aP=X.run(X.by[b8 and'talk'or'chat'],nil,f)a.said=nil
V.said,V.note,V.ask,V.other=nil,nil,nil,nil
if not U then V.line=aP;return false end
local b9=f.rel-iD
f.rel=iD
local cG,kl=oB(f),u9(f)local eY=CZ[fs]:byte(cG)-48
if f.topic==fs and eY>0 then eY=eY-1 end
f.topic=fs
if fs=='complain'and kl==4 then eY=3 elseif kl==4 and eY>1 then eY=eY-1 elseif kl==1 and eY==1 then eY=2 end
local aL,ds=eY==0 and-2 or 1+eY*3,5
local h=xK(f)if fs=='joke'then
local ry=a.rnd(100)<=50+E.q(5)*6+eY*9
V.said=bI(ak:get('joke'),7,f,h)V.line=bI(ak:get(ry and'laugh'or'silence'),ry and 8 or 9,f,h)aL=ry and 6+eY*2 or(kl==4 or eY==1)and-2 or 1
ds=ry and 10 or-3
elseif fs=='life'then
local k=f.known or 0
if k<5 and iD>=tp[k+1]and(eY>0 or iD>=25)then
local hp=ak:get('life'..k+1)f.known=k+1
V.line=ck(hp[a.hash(f.n or 1,f.s or 1,40+k)%#hp+1],f)aL=9
elseif k>=5 then V.line=d(-2776);aL=4
else V.line=bI(ak:get('bad').life,15,f,h);aL=k==0 and 1 or 2 end
ds=4
elseif fs=='advice'then V.line=D1(f,h);ds=3
elseif eY==0 then V.line=bI(ak:get('bad')[fs],wZ[fs]+8,f,h);ds=-1
else
V.line=bI(ak:get(fs),wZ[fs],f,h,cG)if fs=='complain'then ds=6 end
end
E.fx({mood=b8 and ds-4 or ds>0 and ds//2 or ds})if aL<0 then f.rel=W(iD+aL,0,100)elseif b8 then f.rel=W(iD+P(1,(aL+b9-4)*a.Self.lean()//100),0,100)else V.note=d(-2777)end
if fs=='gossip'and eY>0 and V.other and a.rnd(8)==1 then
local D=V.other
D.rel=P(0,D.rel-3)V.said=a.F(d(-2778),yU(D))end
V.other=nil
if a.rnd(5)<=2 and f.askDay~=q.day then f.askDay=q.day;Ho(f,h)end
return true
end
zOo[81]=function(f,g)local p=V.ask and ak:get('ask'..V.ask)local i=p and p[2][g]if not i then return false end
local b,aq=a.st.hero,i[4]if aq and(aq.cash or 0)<0 and b.cash<-aq.cash*R then V.note=d(-226);return false end
local k,cG=i[2],tostring(oB(f))if i[5]and i[5]:find(cG,1,true)then k=k+3 end
if i[6]and i[6]:find(cG,1,true)then k=k-4 end
f.rel=W(f.rel+k,0,100)if aq then uh(aq,f)end
V.said,V.note,V.ask=nil,nil,nil
V.line=ck(i[3],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)
return true
end
zOo[82]=function(z,f,Gf)local U,av=X.run(X.by[z],nil,f)a.said=nil
V.said,V.note,V.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
V.line=U and Gf and G(ak:get('lunch')[a.st.day%4+1])or av
if U and z=='stay'then a.save();a.said=av;s.home('hero')end
return U
end
zOo[83]=function(f)return{'img',142,function(u,h,m)local kl=u9(f)s.round(h-8,m,116,132)if a.Face then a.Face.who(u,h-5,m+7,1.1,f,kl==1 and 1 or kl==4 and 2 or nil)end
local bl,bo=h+118,330
local aa=ab.name(f)if s.width(aa,22)<=bo then s.bold(bl,m-2,aa,22)else s.bold(bl,m,s.wrap(aa,18,bo)[1],18)end
s.text(bl,m+28,g8.tier(f.rel),18)local k=f.rel..'/100's.text(bl+bo-s.width(k,17),m+29,k,17)u:rect(bl,m+54,bo,12)if f.rel>0 then s.fill(bl+2,m+56,(bo-4)*W(f.rel,0,100)//100,8)end
local aB=(f.kin==1 and d(-2779)or f.kin==2 and d(-2780)or G(ak:get('trait')[oB(f)]))..a.F(d(-2781),f.age)
s.text(bl,m+72,s.wrap(aB,17,bo)[1],17)s.text(bl,m+95,d(-2782)..G(ak:get('mood')[kl]),17)s.text(bl,m+117,a.F(d(-2783),f.known or 0),16)end}end
zOo[84]=function(i)local F={}local an=X.costOf(i,E.town(),0)
if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if an>0 then F[#F+1]=a.money(an)end
return#F>0 and table.concat(F,' · ')or nil
end
zOo[85]=function(e)e[#e+1]={'b',d(-2785),function()V.mode=nil end};return e end
zOo[86]=function(f,i,gu,Q,ch)local A=km()A.owed[#A.owed+1]=m_(f,{amt=gu,full=i.amt or gu,due=a.st.day+ch,town=f.town,k=Q})end
zOo[87]=function(aH,k)k=M(k,P(0,a.st.towns[aH].folk))if k>0 then a.pay({aH,'folk'},'hero',k,'loan')end
return k
end
end
do
local E,M,P,R,S,W,a,aJ,bD,cS,d,d4,dX,tW,uE=Sim.coldEnv[6173]()
zOo[88]=function(k)return a.rnd(100)<=W(k,5,95)end
zOo[89]=function(i)local f=bD(i);if f then f.vq=a.st.day end end
zOo[90]=function(w)local c4,aC,c=d4()if not c4 then return 0 end
local k=M(P(2*R,aC*w//100),P(0,c[c4[2]]))if k>0 then a.pay(c4,'hero',k,'bonus')end
return k
end
zOo[91]=function(w)local c4,aC=d4()if not c4 then return 0 end
local k=M(S().cash,P(2*R,aC*w//100))if k>0 then a.pay('hero',c4,k,'fine')end
return k
end
zOo[92]=function(i)a.pay('hero','world',25*R,'scene')if dX(42+E.q(4)*8)then
a.pay('world','hero',160*R,'scene')return aJ(d(-3588),i)..'\n'..uE({fame=5},i)
end
return d(-3589)end
zOo[93]=function()a.pay('hero','world',2*R,'scene')local n=a.rnd(1000)local k=n<=2 and 1000 or n<=30 and 60 or n<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*R,'scene')end
return k==0 and d(-3590)or k>=1000 and d(-3591)..' (+'..a.money(k*R)..')'or d(-3592)..a.money(k*R)..'.'
end
zOo[94]=function(i)return cS({cash=3+S().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3593))end
zOo[95]=function(q)local b=q.hero
if b and b.houseGap then
local v=tW(q)if b.houseGap>=v.h then v.h,v.hl=b.houseGap,b.houseLast end
b.houseGap,b.houseLast=nil,nil
end
local v=q.days
if v and v.hl then v.hl=v.hl:gsub('^h_','house_')end
for B,t in ipairs(q.scenes or{})do
if t.id=='day'and t.a and t.a.id and t.a.id:sub(1,2)=='h_'then
t.id,t.a='house_'..t.a.id:sub(3),{}end
end
end
end
do
local E,S,a,ab,ag,b8,d,dO,eN,fK,sT,vf,y=Sim.coldEnv[6174]()
zOo[96]=function(g)return(a.st.day-g.b)//336 end
zOo[97]=function(f)return ab.name(f):match('^%S+')end
zOo[98]=function(g)fK.f,fK.n=g.f,g.n;return b8(fK)end
zOo[99]=function(g)fK.f,fK.n=g.f,g.n;return(ab.pairs(fK))end
zOo[100]=function(k)return(k>0 and'+'or'')..k end
zOo[101]=function(c,n)local O={}for j=1,#c.plots do if y.isOpen(c,j)and y.at(c,j).jobs>0 then O[#O+1]=j end end
return#O>0 and O[n%#O+1]or 0
end
zOo[102]=function(c,fS)local bj=a.Towns
if not(bj and bj.ntax)then return fS end
return fS-fS*bj.tax(c)//100-(bj.stateAcc(c)and fS*bj.ntax(c)//100 or 0)
end
zOo[103]=function(c,bw,fS)if fS<=0 or not y.isOpen(c,bw)then return 0 end
local bx=y.at(c,bw).pub and'gov'or'biz'if c[bx]<fS then return 0 end
a.pay({c.id,bx},'hero',fS,'family')local bj=a.Towns
if bj and bj.ntax then
a.pay('hero',{c.id,'gov'},fS*bj.tax(c)//100,'tax')
local ga=bj.stateAcc(c)if ga then a.pay('hero',ga,fS*bj.ntax(c)//100,'state')end
end
return vf(c,fS)end
zOo[104]=function(b,g)local i=eN(g)if g.away or i<16 or g.sch or(g.edu or 1)>=3 and i<=21 then g.work=nil;return 0 end
local c=a.st.towns[b.home and b.home.town or b.town]
if not(g.work and g.wt==c.id and y.isOpen(c,g.work))then g.work,g.wt=sT(c,g.b+a.st.day//336),c.id end
if g.work==0 then g.work=nil;return 0 end
return y.wage(c,ag.tier[(g.lv or 0)>=50 and 2 or 1].pay)end
zOo[105]=function(k)if S().cash<k then return a.F(d(-256),a.money(k))end end
zOo[106]=function(k,aH,fw)local am=dO(k)if am then a.note(am);return false end
a.pay('hero',{aH or S().town,fw and'gov'or'biz'},k,'family')return true
end
zOo[107]=function(k)local c=E.town()a.pay(c.folk>=k and{c.id,'folk'}or'world','hero',k,'family')
end
zOo[108]=function(aG)local q=a.st
if q.min+aG>a.DAY then return d(-466)end
end
end
Sim.ov=zOo error('',0)
