local zOo={}
do
local BQ,E,G,Ge,J,M,P,R,S,W,Z,a,aB,aw,bM,bf,cF,cK,cj,cy,d,d3,eD,f,fO,iW,jU,n5,o0,pq,vM,wU,xP,y,zZz=Sim.coldEnv[6169]()
zOo[1]=function()return{t={'0M7','0M7'},{x={'0M8','0M8'},
o={{{'0M9','0M9'}}},start=function(l,aP)l.cid=iW(aP,2,function(c)return y.pop(c)>=400 end)end,aim={'0Jx','0Jx'},done=function(f,l)return Z(l.cid)end},{x={'426',
'426'},o={{{'0MB','0MB'},function(f,l)f.cash=f.cash+28;f.energy=P(5,f.energy-20);bf(l.cid,8);l.n=1 end},
{{'0MC','0MC'},function(f,l)f.cash=f.cash+10;d3(15);f.hasRec=true;l.n=2;aw(f,8)end},{{'0MD','0MD'},function(f,l)if not aB(f,30)then return false end;l.n=3;aw(f,18)end}},
aim={'0ME','0ME'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0MF',
'0MF'},xs={{'0MG',
'0MG'},
{'0MH','0MH'},
{'0MI','0MI'}},
o={{{'0MJ','0MJ'},function(f)f.cash=f.cash+120;bf(S().town,20);aw(f,10)end},{{'0MK','0MK'},function(f)bf(S().town,35);aw(f,28)end}}}}end
zOo[2]=function()return{t={'0ML','0ML'},
{x={'0MM','0MM'},
o={{{'0MN','0MN'}},{{'0MO','0MO'},function(f)aw(f,6)end}},start=function(l,aP)l.cid=aP end,aim={'0MP','0MP'},weeks=12,done=function(f,l)return eD(f,l,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0MQ','0MQ'},
o={{mark='honest',{'0MR','0MR'},function(f,l)l.n=1;bf(l.cid,25);f.traits.record=nil;d3(8)end},{{'0MS','0MS'},function(f,l)l.n=2;f.traits.record=nil;f.cash=f.cash+25;f.mood=P(0,f.mood-25)end},
{{'0MT','0MT'},function(f,l)l.n=3;f.stress=W(f.stress+8,0,100)end}},aim={'0MU','0MU'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and Z(l.cid)end},{x={'0MV',
'0MV'},xs={{'0MW',
'0MW'},{'0MX',
'0MX'}},o={{{'0MY','0MY'},function(f,l)f.traits.foreign,f.traits.record=nil,nil;f.home=l.cid;cK('hans',l.cid,60);aw(f,22)end},
{{'0Ma','0Ma'},function(f)f.traits.record=nil;f.cash=f.cash+40;aw(f,10)end}}}}end
zOo[3]=function()return{t={'0Mb','0Mb'},{x={'0Mc',
'0Mc'},o=jU,start=function(l,aP)l.home=aP;l.cid=iW(aP,1,function(c)return y.pop(c)>=400 end)end,
aim={'0Md','0Md'},done=function()return pq()<=70 end},{x={'0Me',
'0Me'},o={{{'0Mf','0Mf'},function(f,l)f.cash=f.cash+60;l.n=1;bf(l.home,-8)end},
{{'0Mg','0Mg'},function(f,l)l.n=2;f.energy=P(5,f.energy-15);bf(l.home,20);f.cash=f.cash+25 end},{mark='brave',{'0Mh','0Mh'},function(f,l)l.n=3;aw(f,6)end}},aim=function()return pq()<=0 and{'427','427'}or{'0LU','0LU'}end,
done=function()return pq()<=0 and a.month()>=4 and a.month()<=9 end},{x={'0Mi','0Mi'},
xs={{'0Mj','0Mj'},
{'0Mk','0Mk'}},
o={{{'0Ml','0Ml'},function(f,l)cK('sasha',l.home,60);d3(10);aw(f,22)end},{{'0Mm','0Mm'},function(f,l)if not n5(l.home,'coop',nil,30)then return false end;f.hasRec=true end}}}}end
zOo[4]=function()return{t={'0Mn','0Mn'},
{x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function(f)aw(f,8)end},{{'0Mq','0Mq'},function(f,l)l.n=1 end}},start=function(l,aP)l.cid=aP end,aim={'0Mr','0Mr'},weeks=10,done=function(f,l)return eD(f,l,10)end},
{x={'0Ms','0Ms'},
o={{{'0Mt','0Mt'},function(f)f.cash=f.cash+22 end},{{'0Mu','0Mu'},function(f)aw(f,16);f.hasRec=true end}},aim={'0Mv','0Mv'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0Mw','0Mw'},
o={{{'0Mx','0Mx'},function(f,l)bf(l.cid,12);aw(f,25)end},{{'0My','0My'},function(f)aw(f,14);d3(6)end},{{'0Mz','0Mz'},function(f)aw(f,18)end}}}}end
zOo[5]=function()return{t={'0M+','0M+'},
{x={'0M-','0M-'},
o={{{'0N0','0N0'},function(f,l)l.n=1;aw(f,8)end},{{'0N1','0N1'}}},start=function(l,aP)l.cid=aP end,aim={'0N2','0N2'},weeks=12,done=function(f,l)return eD(f,l,12)end},
{x={'0N3','0N3'},
o={{{'0N4','0N4'},function(f)aw(f,14);f.hasRec=true end},{{'0N5','0N5'},function(f,l)bf(l.cid,8);aw(f,6)end}},aim={'0N6','0N6'},days=336,done=function(f,l)return a.st.day-l.day>=336 end},
{x={'0N7','0N7'},
o={{{'0N8','0N8'},function(f,l)aw(f,25);bf(l.cid,6)end},{{'0N9','0N9'},function(f)aw(f,18)end}}}}end
zOo[6]=function()return{t={'0NA','0NA'},
{x={'0NB','0NB'},
o={{{'0NC','0NC'},function(f,l)l.n=1;aw(f,10)end},{{'0ND','0ND'},function(f)aw(f,6)end}},start=function(l,aP)l.cid=aP end,aim={'0NE','0NE'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0NF','0NF'},
o={{{'0NG','0NG'},function(f,l)l.n=2;f.energy=P(5,f.energy-12);aw(f,16)end},{{'0NH','0NH'},function(f)aw(f,6)end}},aim={'0NI','0NI'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0NJ','0NJ'},
xs={[2]={'0NK','0NK'}},
o={{{'0NL','0NL'},function(f)aw(f,28)end}}}}end
zOo[7]=function()return{t={'0NM','0NM'},{x={'0NN',
'0NN'},o={{{'0NO','0NO'},function(f,l)l.n=1;aw(f,8)end},{{'0NP','0NP'}}},
start=function(l,aP)l.cid=aP end,aim={'0NQ','0NQ'},weeks=10,done=function(f,l)return eD(f,l,10)end},{x={'0NR',
'0NR'},o={{{'0NS','0NS'},function(f,l)l.n=2;aw(f,12);f.hasRec=true end},{{'0NT','0NT'},function(f,l)bf(l.cid,8);aw(f,8)end}},
aim={'0KT','0KT'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0NU',
'0NU'},o={{{'0NV','0NV'},function(f,l)bf(l.cid,8);aw(f,24)end},{{'0NW','0NW'},function(f)aw(f,20)end}}}}end
zOo[8]=function()return{t={'0NX','0NX'},{x={'0NY','0NY'},
o={{{'0NZ','0NZ'}}},start=function(l,aP)l.cid=aP end,aim={'0Na','0Na'},weeks=4,done=function(f,l)return eD(f,l,4)end},{x={'0Nb',
'0Nb'},o={{mark='crook',{'0Nc','0Nc'},function(f,l)f.cash=f.cash+30;l.n=1
if a.rnd(100)<=40 then cy({case={'keep',60,21,3}},l.cid);a.note(d(-1511))end
end},{mark='honest',{'0Mh','0Mh'},function(f,l)l.n=3;f.stress=W(f.stress+10,0,100)end},{mark='kind',{'0Ne','0Ne'},function(f,l)cK('grisha',l.cid,70,{'0Nf','0Nf'});f.energy=P(5,f.energy-15);l.n=2 end}},
aim={'0Ng','0Ng'},done=function(f,l)local jM=a.st.law and a.st.law.terms or 0
if jM~=(l.terms or 0)then l.terms,l.base=jM,f.weeksExp or 0 end
return(f.weeksExp or 0)-(l.base or 0)>=26 and not(a.st.law and a.st.law.cs[1])
end},{x={'0Nh','0Nh'},
o={{{'0Ni','0Ni'},function(f,l)f.traits.record=nil;aw(f,l.n==2 and 30 or 20);f.hasRec=true end}}}}end
zOo[9]=function()return{t={'0Nj','0Nj'},{x={'0Nk',
'0Nk'},o=jU,start=function(l,aP)l.home=aP;l.cid=aP;l.plot=S().home and S().home.plot end,aim={'0Nl','0Nl'},
done=function(f,l)return xP(l)>=4 end},{x={'0Nm','0Nm'},
o={{{'0Nn','0Nn'},function(f)f.cash=f.cash+35 end},{{'0No','0No'},function(f,l)l.n=1;aw(f,8)end}},aim={'0Np','0Np'},done=function(f,l)return xP(l)>=8 end},
{x={'0Nq','0Nq'},
o={{{'0Nr','0Nr'},function(f,l)aw(f,25);if l.n==1 then cK('mrn',l.home,75);f.cash=f.cash+60 else cK('mrn',l.home,45)end end}}}}end
zOo[10]=function()return{t={'0Nt','0Nt'},{x={'0Nu',
'0Nu'},o=jU,start=function(l,aP)l.cid=aP end,aim={'0Nv','0Nv'},
done=function(f)return vM()and S().job~=nil end},{x={'0Nw','0Nw'},
o={{{'0Nx','0Nx'},function(f,l)if not aB(f,10)then return false end;cK('maria',l.cid,66);aw(f,12)end},{{'0Nz','0Nz'},function(f,l)cK('maria',l.cid,35)end},
{{'0N+','0N+'},function(f)f.mood=P(0,f.mood-10)end}},aim={'0N-','0N-'},done=function(f)return(f.weeksExp or 0)>=26 end},{x={'0O0',
'0O0'},o={{{'0O1','0O1'},function(f)f.traits.foreign=nil;aw(f,25)end}}}}end
zOo[11]=function()return{t={'0O2','0O2'},{x={'0O3','0O3'},
o=jU,start=function(l,aP)l.cid=iW(aP,2);l.cid1=l.cid;l.cid2=iW(l.cid,3)end,aim={'0O4','0O4'},done=function(f,l)return Z(l.cid)end},{x={'0O5',
'0O5'},o={{{'0O6','0O6'},function(f,l)if not aB(f,10)then return false end;l.cid=l.cid2 end},{{'0O7','0O7'},function(f,l)f.energy=P(5,f.energy-35);d3(4);l.cid=l.cid2 end},
{{'0O8','0O8'},function(f,l)l.cid=l.cid2
if(f.stats[5]or 5)<6 then f.stress=W(f.stress+12,0,100);a.note(d(-1545))end
end}},aim={'0OA','0OA'},done=function(f,l)return Z(l.cid)end},{x={'0OB',
'0OB'},o={{{'0OC','0OC'},function(f,l)local sy=cK('nina',l.cid,90);aw(f,35)
Ge(l.cid,sy)a.note(d(-1550))end},{{'0OF','0OF'},function(f,l)cK('nina',l.cid,85);aw(f,25);f.cash=f.cash+25 end}}}}end
zOo[12]=function(z)if not zZz.gQ0 then
zZz.gQ0={n=0}local Y,l=pcall(function()return ctx.storage:read(wU)end)for r in(Y and type(l)=='string'and l or''):gmatch('[%w_]+')do
for g=2,#fO do if fO[g].story==r and not zZz.gQ0[r]then zZz.gQ0[r]=true;zZz.gQ0.n=zZz.gQ0.n+1 end end
end
end
if z then return zZz.gQ0[z]end
return zZz.gQ0.n
end
zOo[13]=function(l)l.ended=true
local aN
for g=2,#fO do aN=aN or fO[g].story==l.id end
if not aN or bM.lived(l.id)then return end
zZz.gQ0[l.id]=true;zZz.gQ0.n=zZz.gQ0.n+1
local F={}for g=2,#fO do if zZz.gQ0[fO[g].story]then F[#F+1]=fO[g].story end end
a.writeFile(wU,table.concat(F,' '))a.note(zZz.gQ0.n==#fO-1 and d(-1552)or a.F(d(-1553),zZz.gQ0.n,#fO-1))
end
zOo[14]=function(z)if z~=zZz.xB2 then
zZz.xB2,zZz.xC1=z,o0[z]and o0[z]()end
return zZz.xC1
end
zOo[15]=function(o)local l=a.st.story;return o.xo and o.xo[l and l.o or 0]or o.xs and o.xs[l and l.n or 0]or o.x end
zOo[16]=function(w)local l=a.st.story or{}
local c=a.st.towns[l.cid or 0]local F=G(w):gsub('{c}',c and y.name(c)or'?'):gsub('{n}',tostring(l.n or'')):gsub('{h}',a.st.towns[l.home or 0]and y.name(a.st.towns[l.home])or'?')F=F:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1')if l.nm then
local k=G(l.nm)local dS,bx=a.People.cases(k,l.f)F=F:gsub('{p}',k):gsub('{g}',dS):gsub('{v}',bx):gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')end
return cF(F)end
zOo[17]=function(o,l)if type(o.aim)=='function'then return o.aim(l)end return o.aim end
zOo[18]=function(z,aP)
local eJ=BQ(z)if not eJ then a.st.story=nil;return end
local l={id=z,ch=1,day=a.st.day,wk=0,pend=true}a.st.story=l
if eJ[1].start then eJ[1].start(l,aP)end
end
zOo[19]=function(g)local l,o=a.st.story,bM.chapter()if not l or not l.pend or not o then return end
local D=o.o[g]if not D then return false end
local cc=G(D[1])if cc:find('[%$<{]')then cc=cj(D[1]);cc={cc,cc}else cc=D[1]end
if D[2]and D[2](f,l)==false then return false end
local bY=fO[S().origin or 0]if l.ch>1 and bY and bY.story==l.id then S().far0=true end
a.Self.touch()
l.pend=false
l.day,l.wk,l.localSh,l.localDays=a.st.day,S().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,bM.def().t,cc)if not o.done or D.ends then
bM.close(l)a.Bio.mile('story',bM.def().t)a.news({'0OI','0OI'},0,bM.def().t)
end
return true
end
zOo[20]=function(j)local D=fO[j]or fO[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
zOo[21]=function(j,aA)local D=fO[j]or fO[1]local aP=bM.pickTown(j)local b=E.new(aP,aA)b.origin,b.born=j,aP
if D.foreign then
b.born=iW(aP,99)local bh=J.natOf(a.st.towns[aP])for z,c in ipairs(a.st.towns)do if J.natOf(c)~=bh then b.born=z;break end end
end
if D.go then
if b.cash%R>0 then a.pay('hero','world',b.cash%R,'story')end
D.go(f,aP)end
a.Self.touch()bM.start(D.story,aP)a.news({'0OW','0OW'},0,D.t,y.pair(a.st.towns[aP]))return b
end
zOo[22]=function()
local b=S()local N=M(b.debt or 0,b.cash,10*R)if N<=0 then return a.note(d(-1569))end
a.pay('hero','world',N,'debt')b.debt=b.debt-N
if b.debt<=0 then b.debt=nil;a.news({'0OY','0OY'},0)end
end
end
do
local AU,Az,Cm,Dk,E,M,P,R,a,a6,aZ,af,ag,ar,bD,bV,bz,cI,cz,d,dG,dX,d_,fN,gZ,h6,hK,iJ,iQ,iU,jO,jg,kB,l5,l8,lt,lw,ly,q9,qM,qQ,rI,sw,ti,tj,tz,u9,vE,wA,wM,wY,wn,xt,y,zU,zW=Sim.coldEnv[6170]()
zOo[23]=function(l)return(l:gsub('%$(%d+)',function(k)return a.money(tonumber(k)*R)end))end
zOo[24]=function(n,cN)local k=0
for x=1,#n do local B,o=n[x]:gsub(cN,'');k=k+o end
return k
end
zOo[25]=function(ac)local k=0;for x=1,#ac.r do for o=1,#ac.r[x]do k=k+vE(ac,x,o)-1 end end;return k end
zOo[26]=function(c,j)local ae=a.st.hero.home;return ae~=nil and ae.own==true and ae.town==c.id and ae.plot==j end
zOo[27]=function(c,j)local ac=dX(c,j)if not ac then
local g,f=y.at(c,j)ac=d_(c,j)if a.st.plans then a.st.plans[hK(c,j)]=nil end
local gC=g.cap==0 and a.Biz and a.Biz.cells(c,j)or''for o in gC:gmatch('.')do
local an=ac.r[#ac.r]if#an<tj and(#ac.r==1 or#an<#ac.r[#ac.r-1])then ac.r[#ac.r]=an..o
elseif#ac.r<ti then ac.r[#ac.r+1]=o end
end
if g.cap<=8 and y.numOf(f)>0 and not iU(c,j)then ac.m,ac.q=1,M(g.cap,y.numOf(f))end
a.st.houses=a.st.houses or{}a.st.houses[hK(c,j)]=ac
end
ac.own=y.ownerOf(c.plots[j])==2 or nil
return ac
end
zOo[28]=function(c,j,k)local f=c.plots[j]local aG=y.numOf(f)if k==aG then return end
a.st.outside=a.st.outside+aG-k
c.plots[j]=f&~(255<<8)|k<<8
y.touch(c)end
zOo[29]=function(c,j,ac,cQ,g)if g.cap>8 then return nil end
if y.condOf(c.plots[j])<3 then return 0 end
if ac.m==1 and not cQ then return M(g.cap,ac.q or 3)end
return M(g.cap-(cQ and 1 or 0),bV(ac.r,'r')+4*bV(ac.r,'d'))end
zOo[30]=function(c,j,ac,hI)if not y.isOpen(c,j)then return end
local g,f=y.at(c,j)local r=dG(c,j,ac,iU(c,j),g)if not r then return end
local k=y.numOf(f)if k>r or hI and k<r then sw(c,j,r)end
end
zOo[31]=function(c,ac,gi,ka)local m
if ka then
m=gi*(cz(ac,'f')and 102 or 85)//100
else
local FL=cz(ac,'f')and 120 or 100
local bK=y.pop(c)local N=(bV(ac.r,'r')*100+bV(ac.r,'d')*150)*FL//100
+bV(ac.r,'s')*(bK<150 and 70 or bK<1500 and 110 or 140)+bV(ac.r,'p')*(cz(ac,'p')and 150 or 110)if N==0 then return 0 end
m=gi*N//(fN(ac.r)*100)if m>gi*5//4 then m=gi*5//4 end
end
return m
end
zOo[32]=function(c,j,cQ)local g,f=y.at(c,j)
if not g or g.cap==0 or y.stageOf(f)~=0 then return 0 end
local bk=y.condOf(f)if bk<3 then return 0 end
local ac=dX(c,j)local gi=(ag.cost(g)+(ac and ac.inv or 0))//500
local BI=70+bk*3
local hO=y.numOf(f)if g.cap>8 then
local m=gi*hO//g.cap*BI//100
if cQ then local k=fN((ac or d_(c,j)).r);m=m*(k-1)//k end
return m
end
ac=ac or d_(c,j)local r=dG(c,j,ac,cQ,g)local m=zW(c,ac,gi,ac.m==1 and not cQ)if r>0 then m=m*M(hO,r)//r end
return m*BI//100
end
zOo[33]=function(ab)local ac=rI()
if not ac then return false end
if xt[ab]then return cz(ac,xt[ab])end
return lw[ab]~=nil and bV(ac.r,lw[ab])>0
end
zOo[34]=function(c,j,r)a.st.wall=a.st.wall or{};a.st.wall[hK(c,j)]=(c.plots[j]&63)*8+r end
zOo[35]=function(c,j)local r=wn(c,j);return r and qQ:get(r)[3]or 100 end
zOo[36]=function(c,j)local g,f=y.at(c,j)if not g then return 0 end
if g.id=='offices'then
if y.stageOf(f)~=0 or y.condOf(f)<3 then return 0 end
local bK=y.pop(c)return y.price(c,j)//500*(bK<600 and 80 or bK<3000 and 100 or 125)//100
end
if g.cap==0 then
local m=kB(c,j)if m>0 then local ac,hg=rI();if ac and hg==c and bV(ac.r,'f')>0 then m=m+m//20 end end
return m
end
if y.ownerOf(f)~=2 then return kB(c,j)end
return iQ(c,j,false)end
zOo[37]=function(c,j,N)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return false end
if y.ownerOf(c.plots[j])~=2 then a.note(d(-656));return false end
if y.condOf(c.plots[j])<4 then a.note(d(-1689));return false end
if b.cash<N then a.note(d(-1690)..a.money(N-b.cash)..'.');return false end
return true
end
zOo[38]=function(ac)return fN(ac.r)-zU(ac.r)end
zOo[39]=function(c,j,x,o,cN)local ac=iJ(c,j)local g=y.at(c,j)
local aO,v=ac.r[x],jg[cN]local aG=aO and aO:sub(o,o)if not v or not aG or aG==''or aG==cN then return false end
if v[7]and not wA(g)then a.note(d(-1691));return false end
if v[6]and a.year()<v[6]then a.note(d(-1692)..v[6]..d(-1693));return false end
if v[5]and x>1 then a.note(d(-1694));return false end
local Go,b3=cN:find('[rdsp]')~=nil,aG:find('[rdsp]')~=nil
if Go and not b3 and iU(c,j)and Az(ac)<=1 then a.note(d(-1695));return false end
local N=v[3]*R
if not l5(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.r[x]=aO:sub(1,o-1)..cN..aO:sub(o+1)ac.inv=P(0,ac.inv+N-AU(aG))E.fx({mood=3})l8(c,j,ac)return true
end
zOo[40]=function(ac,g,x,e5)local n=ac.r
if not(wA(g)and fN(n)<Dk or e5 and fN(n)<tj*ti)then return false end
if x==#n+1 then return x<=ti end
return n[x]~=nil and#n[x]<(x==1 and tj or#n[x-1])end
zOo[41]=function(c,g,x)return lt*(x==1 and wY or 100)//100*(wM[g.id]or 100)//100*y.loc(c)//100 end
zOo[42]=function(c,j,x)local g=y.at(c,j)local ac=iJ(c,j)local N=tz(c,g,x)if not q9(ac,g,x,g.cap==0 and a.Biz and a.Biz.of(c,j))or not l5(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.r[x]=(ac.r[x]or'')..'e'
ac.inv=ac.inv+N
a.note((x>1 and d(-1696)or d(-1697))..fN(ac.r)..'.')return true
end
zOo[43]=function(ay,c)if ay[1]=='s'then return not u9(c)and d(-1698)or a.year()>=1950 and d(-1699)or a.T(ay[2])end
return a.T(ay[2])end
zOo[44]=function(c,j,x,o,p)local ac=iJ(c,j)local g=y.at(c,j)
local v=jg[ac.r[x]:sub(o,o)]local bC=vE(ac,x,o)if not v or p<=bC then return false end
if p==3 and(g.id=='hut'or aZ.wallOf(c,j)==1)then a.note(d(-1700));return false end
local N=v[3]*R*(qM[p]-qM[bC])//100
if not l5(c,j,N)then return false end
a.pay('hero',{c.id,'biz'},N,'build')ac.ql=ac.ql or{}local aO=ac.ql[x]or''while#aO<#ac.r[x]do aO=aO..'1'end
ac.ql[x]=aO:sub(1,o-1)..p..aO:sub(o+1)ac.inv=ac.inv+N
E.fx({mood=3})return true
end
zOo[45]=function(c,j,cN)
local ay=ly[cN]local ac=iJ(c,j)if cz(ac,cN)then return false end
if ay[5]and a.year()<ay[5]then a.note(d(-1692)..ay[5]..d(-1693));return false end
if not l5(c,j,ay[3]*R)then return false end
a.pay('hero',{c.id,'biz'},ay[3]*R,'build')ac.up=ac.up..cN
ac.inv=ac.inv+ay[3]*R
E.fx({mood=8})a.note(Cm(ay,c)..d(-1701))return true
end
zOo[46]=function(c,j)local q,b=a.st,a.st.hero
local ac=jO(c,j)if not(iU(c,j)and b.town==c.id and bV(ac.r,'w')>0)then return false end
if b.did.bench==q.day then a.note(d(-1702));return false end
local ht=E.tire(15)if b.energy<ht+5 then a.note(d(-1703));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local N=16+b.skill//4+a.rnd(8)if c.folk<N then a.note(d(-1704));return false end
q.min=q.min+180
b.energy=b.energy-ht
b.did.bench=q.day
a.pay({c.id,'folk'},'hero',N,'wages')b.bench=(b.bench or 0)+1
local zk=b.bench%4==0 and b.skill<60
if zk then b.skill=b.skill+1 end
a.note(d(-1705)..a.money(N)..(zk and d(-1706)or''))
return true
end
zOo[47]=function(c,j)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if not y.isOpen(c,j)then a.note(d(-1707));return end
local ac=iJ(c,j)if iU(c,j)then return end
if Az(ac)==0 then a.note(d(-1708));return end
ac.m=0
b.home={town=c.id,plot=j,own=true}
a.Bio.mile('home',y.pair(c))l8(c,j,ac)a.note(d(-662))end
zOo[48]=function(c,j,b0)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if y.condOf(c.plots[j])<3 or not y.isOpen(c,j)then a.note(d(-1709));return end
local ac=iJ(c,j)local cQ=iU(c,j)if cQ then b.home=nil end
ac.m=b0
l8(c,j,ac)a.note(cQ and d(-1710)
or b0==1 and d(-1711)or d(-1712))end
zOo[49]=function(c,j)local g=y.at(c,j);if g and g.cap>0 then local ac=iJ(c,j);if iU(c,j)then ac.m=0;l8(c,j,ac)end end end
zOo[50]=function(c,j)local ac=dX(c,j);if ac then ac.own=nil;if ac.inv==0 then a.st.houses[hK(c,j)]=nil end end end
zOo[51]=function(u)a.Self.apply(u,{why='tired',from='world'})end
zOo[52]=function()ar({mood=20,fame=2});return d(-1716)end
zOo[53]=function()
local c=E.town()if c.folk>=6*R then a.pay({c.id,'folk'},'hero',6*R,'profit')end
ar({mood=4});return d(-1718)end
zOo[54]=function(h,r,c,t,l)
local e=M(r-16,36)for g=0,5 do local p=h+3+g*e/5;af({p,t-4,p,t-20})end
af({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});cI(h+5,t-9,e-4,4)bz(h+r-9,t-7,7,7);bz(h+r-8,t-14,6,6);h6(h+r-14,t-3,3)local o=h+a6(e/2)af({o,c,o,c+8,o-12,c+10,o-12,c+15,o-14,c+18,o-10,c+18,o-12,c+15,o-12,c+10,o,c+8,o,c+17,o-2,c+20,o+2,c+20,o,c+17,o,c+8,o+12,c+10,o+12,c+15,o+10,c+18,o+14,c+18,o+12,c+15})
end
zOo[55]=function(h,r,c,t,l)local o=h+13
af({o,c,o,c+12});bz(o-6,c+12,12,26);gZ(o,c+13,6,24,2);bD(h+29,t)if r>46 then local p=h+r-13;cI(p-2,t-6,3,6);cI(p+8,t-6,3,6);af({p,t-3,p+9,t-3})end
af({h+r-12,c+8,h+r-12,t-12,h+r-4,t-12,h+r-4,c+8,h+r-4,c+14,h+r-12,c+14,h+r-12,c+20,h+r-4,c+20,h+r-4,c+26,h+r-12,c+26})
end
zOo[56]=function(h,r,m)cI(h-4,m-5,r+9,4)bz(h+r-30,m-22,18,17);af({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})af({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
zOo[57]=function(c,j,ac)local g,f=y.at(c,j)
if y.stageOf(f)==1 then return d(-1727)end
if y.stageOf(f)==2 then return d(-1728)end
local cQ=iU(c,j)local m=iQ(c,j,cQ)if cQ then return m>0 and d(-1729)..a.money(m)..d(-825)or d(-1730)end
if y.condOf(f)<3 then return d(-1731)end
if m>0 then return d(-1732)..a.money(m)..d(-1733)end
local r=dG(c,j,ac,false,g)if r and r>0 then return d(-1734)end
return d(-1735)end
zOo[58]=function(c,j,ac,b0)local g,f=y.at(c,j)local bk=y.condOf(f)if bk<3 then return 0 end
local gi=(ag.cost(g)+ac.inv)//500
local m=zW(c,ac,gi,b0==1)return m*(70+bk*3)//100
end
end
do
local E,Eg,Hc,J,a,ag,c1,d,dE,j8,oR,od,re,t3,tf,y=Sim.coldEnv[6171]()
zOo[59]=function()local b=a.st.hero;return a.W.natOf(a.st.towns[b and b.town or 1])end
zOo[60]=function(c,j)local m=Hc(c,j)if m>0 and j8()and j8()[1]then
local g=y.at(c,j)if g and g.cap>0 and c1.active('influx',c.id)then m=m*11//10
elseif g and g.cap==0 then
if c1.active('panic',c.id)or c1.active('crisis',c.id)or c1.active('revolt',c.id)then m=m*4//5 end
if c1.active('air',c.id)or c1.active('television',c.id)or ag.retail(g)and c1.active('motors',c.id)then m=m*11//10 end
end
end
if m>0 and j8()and c1.active('fair',c.id)then
local g=y.at(c,j)if g and g.cap==0 then m=m*13//10 end
end
return m
end
zOo[61]=function(i,c)local q=a.st
local f5
for B,u in ipairs(E.leads(c,5))do
local p,al=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,y.kindOf(p.plots[al.plot]),al.tier,a.Work.weekPay(q.hero,{town=p.id,plot=al.plot,tier=al.tier}),u.n,0,u.mins,al.plot}end
for B,n in ipairs(J.roadsOf(c.id))do
local z=n[1]==c.id and n[2]or n[1]local p=q.towns[z]local r,B,C=y.labour(p)
if not f5 and r-C>r//10 then f5=z end
end
if f5 then i[#i+1]={2,'D',f5}end
local Ck,af=J.nearest(c.id,'study3')if Ck and not y.has(c,'study3')then i[#i+1]={2,'U',Ck,af.mins}end
for B,u in ipairs(i)do
if u[2]=='G'then
local bs,i7,e4=1,1,0
for z,p in ipairs(q.towns)do
local f=y.pop(p)e4=e4+f
if f>y.pop(q.towns[bs])then bs=z end
if f<y.pop(q.towns[i7])then i7=z end
end
if u[3]==1 then u[4],u[5]=bs,y.pop(q.towns[bs])elseif u[3]==2 then u[4],u[5]=i7,y.pop(q.towns[i7])elseif u[3]==3 then u[5]=e4 end
end
end
end
zOo[62]=function(b,c)local a1,k=dE(),t3(c)local eX={n=k,a=re(k,c),ad=(a.hash(a.st.seed,7,3)%oR.n+k)%oR.n+1,c=c.id}Eg(eX.a,c)for B,n in ipairs(a.st.reports or{})do
if od(n.day)+1==k then table.insert(eX.a,1,{1,'local',n})end
end
a1.iss[#a1.iss+1]=eX
table.sort(a1.iss,function(h,m)return h.n<m.n end)while#a1.iss>tf do table.remove(a1.iss,1)end
c1.view=k
b.paper=a.st.day//7
return d(-2146)
end
end
do
local CN,Dd,E,Ei,G,HG,J,M,P,R,U,V,W,a,aa,ag,ak,bI,cF,cj,d,ed,g8,gJ,ko,m2,oE,rW,s,tu,uk,va,w1,xM,y,y0=Sim.coldEnv[6172]()
zOo[63]=function(f)return f.tr or a.hash(f.n or 1,f.s or 1,(f.f and 1 or 2)+(f.name and#f.name[1]or 0),29)%6+1 end
zOo[64]=function(f)local n=a.hash(a.st.seed,a.st.day,(f.n or 1)*31+(f.s or 1),77)%10+1;return n<=3 and 1 or n<=7 and 2 or n<=8 and 3 or 4 end
zOo[65]=function(f)local i=aa.pairs(f);return(G(i):match('^%S+'))or''end
zOo[66]=function(i)return aa.pairs(ed(i)or{f=i.pf,n=i.pn,s=i.ps})end
zOo[67]=function(f)if f.town~=a.st.hero.town then return d(-728)end end
zOo[68]=function(c,O)for z in O:gmatch('%a+')do if y.count(c,z)>0 then return a.T(ag.list[ag.by[z]].name)end end
end
zOo[69]=function(f)local b,c=a.st.hero,a.st.towns[f.town]local r,B,C=y.labour(c)local A,bK,a5,i1,T,Af=a.month(),y.pop(c),f.age,f.rel,b.job,a.st.min
local h={h=b,t=c,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=Af>=720,morning=Af<300,job=T and true,idle=not T,mayor=b.mayor==c.id,ill=b.ill and true,tired=b.energy<30,rich=b.cash>=800*R,poor=b.cash<12*R,plant=gJ(c,'plant factory mine')and true,small=bK<150,large=bK>=1500,crisis=r-C>r//10,boom=C>r,
old=a5>=50,young=a5<32,friend=i1>=55,new=i1<15,warm=i1>=30,jail=b.traits and b.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=T and T.town==f.town and T.plot==f.work}h.cold=h.winter
for B,p in ipairs(b.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for j=1,#c.plots do
local p=c.plots[j]if p&63>0 and y.ownerOf(p)==2 and ag.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
zOo[70]=function(c)local w=a.Civic and a.Civic.mayor and a.Civic.mayor(c)
if type(w)=='table'then w=(w.n or w.name)and aa.name(w)or G(w)end
if type(w)~='string'or w==''then w=aa.name({f=false,n=a.hash(a.st.seed,c.id,5)%12+1,s=a.hash(a.st.seed,c.id,6)%16+1})end
return(w:match('%S+$'))end
zOo[71]=function(w,f)local l=type(w)=='table'and cF(G(w))or w
local b,c=a.st.hero,a.st.towns[f.town]if l:find('{o}',1,true)then
local O={}for B,p in ipairs(b.pp)do if p~=f and p.town==f.town then O[#O+1]=p end end
local D=O[1]and O[a.hash(a.st.day,#l,f.n or 1)%#O+1]U.other=D
local ab=D and y0(D)or d(-2755)
l=l:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ab end)end
l=l:gsub('{(%a)}',function(o)if o=='h'then return(E.name():match('^%S+'))elseif o=='n'then return aa.name(f)elseif o=='c'then return y.name(c)
elseif o=='m'then return rW(c)elseif o=='r'then return f.work>0 and y.isOpen(c,f.work)and a.T(y.at(c,f.work).name)or d(-932)elseif o=='p'then return gJ(c,'plant factory mine')or''elseif o=='w'then
local n=J.roadsOf(c.id)local p=n[1]and n[a.hash(a.st.day,f.s or 1,3)%#n+1]
return p and y.name(a.st.towns[p[1]==c.id and p[2]or p[1]])or d(-2756)end
end)return(l:gsub('{([^{}|]*)|([^{}|]*)}',f.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',b.sex==2 and'%2'or'%1'))end
zOo[72]=function(em,z,f,h,cG)
local bu=z and ko().seen
local c2,c6={},{}for j,p in ipairs(em)do
local fg=type(p[1])=='table'local o,k6=fg and p[2],fg and p[3]if not(o and not h[o])and not(k6 and k6~=cG)then
local aG=false
if bu then for B,l in ipairs(bu)do if l==z*100+j then aG=true;break end end end
c6[#c6+1]=j
if not aG then c2[#c2+1]=j;if o or k6 then c2[#c2+1]=j end end
end
end
local L=#c2>0 and c2 or c6
if#L==0 then return''end
local j=L[bu and a.rnd(#L)or a.hash(a.st.day,f.n or 1,f.s or 1,f.rel)%#L+1]if bu then
bu[#bu+1]=z*100+j
if#bu>60 then table.remove(bu,1)end
end
local p=em[j]return cj(type(p[1])=='table'and p[1]or p,f)end
zOo[73]=function(f,h)local b,c=h.h,h.t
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
local aB,ic=a.money(E.pay(bB,1)),gJ(bB,'plant factory mine sawmill workshop')L[#L+1]=ic and a.F(d(-2765),y.name(bB),aB,a.lower(ic))
or a.F(d(-2766),y.name(bB),aB)end
if#L==0 then return d(-2355)end
return L[a.rnd(#L)]end
zOo[74]=function(f)return 35+(f.rel>=55 and 10 or 0)+(oE(f)==2 and 10 or 0)+(f.trade and 15 or 0)end
zOo[75]=function(f)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=f,a.ru,nil,nil,nil,nil,nil
U.line=bI(ak:get('hello'),nil,f,xM(f))if(f.rel or 0)<40 and not f.kin then
for B,L in ipairs(ak:get('look'))do if a.Self.is(L[1])then U.said=cj(L[2],f);break end end
end
end
zOo[76]=function(ar,f)local b,c=a.st.hero,a.st.towns[f.town]a.Self.apply(ar,{as={satiety='food',craft='_'},why='tired',town=c,who=f,pay='gift'})if ar.craft and b.skill<30 then b.skill=b.skill+1 end
end
zOo[77]=function(f,h)local bu,L=ko().seen,{}
for j=1,22 do
local o=CN[j]if not o or h[o]then
local aG=false
for B,l in ipairs(bu)do aG=aG or l==2000+j end
if not aG then L[#L+1]=j end
end
end
if#L==0 then return end
local j=L[a.rnd(#L)]bu[#bu+1]=2000+j
if#bu>60 then table.remove(bu,1)end
U.ask,U.askText=j,cj(ak:get('ask'..j)[1],f)
end
zOo[78]=function(f,fu)local q=a.st
local bY=f.last~=q.day
local iD=f.rel
local Y,aR=V.run(V.by[bY and'talk'or'chat'],nil,f)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not Y then U.line=aR;return false end
local ca=f.rel-iD
f.rel=iD
local cG,kn=oE(f),va(f)local eY=Dd[fu]:byte(cG)-48
if f.topic==fu and eY>0 then eY=eY-1 end
f.topic=fu
if fu=='complain'and kn==4 then eY=3 elseif kn==4 and eY>1 then eY=eY-1 elseif kn==1 and eY==1 then eY=2 end
local aL,dt=eY==0 and-2 or 1+eY*3,5
local h=xM(f)if fu=='joke'then
local rD=a.rnd(100)<=50+E.q(5)*6+eY*9
U.said=bI(ak:get('joke'),7,f,h)U.line=bI(ak:get(rD and'laugh'or'silence'),rD and 8 or 9,f,h)aL=rD and 6+eY*2 or(kn==4 or eY==1)and-2 or 1
dt=rD and 10 or-3
elseif fu=='life'then
local k=f.known or 0
if k<5 and iD>=tu[k+1]and(eY>0 or iD>=25)then
local hp=ak:get('life'..k+1)f.known=k+1
U.line=cj(hp[a.hash(f.n or 1,f.s or 1,40+k)%#hp+1],f)aL=9
elseif k>=5 then U.line=d(-2776);aL=4
else U.line=bI(ak:get('bad').life,15,f,h);aL=k==0 and 1 or 2 end
dt=4
elseif fu=='advice'then U.line=Ei(f,h);dt=3
elseif eY==0 then U.line=bI(ak:get('bad')[fu],w1[fu]+8,f,h);dt=-1
else
U.line=bI(ak:get(fu),w1[fu],f,h,cG)if fu=='complain'then dt=6 end
end
E.fx({mood=bY and dt-4 or dt>0 and dt//2 or dt})if aL<0 then f.rel=W(iD+aL,0,100)elseif bY then f.rel=W(iD+P(1,(aL+ca-4)*a.Self.lean()//100),0,100)else U.note=d(-2777)end
if fu=='gossip'and eY>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=P(0,D.rel-3)U.said=a.F(d(-2778),y0(D))end
U.other=nil
if a.rnd(5)<=2 and f.askDay~=q.day then f.askDay=q.day;HG(f,h)end
return true
end
zOo[79]=function(f,g)local p=U.ask and ak:get('ask'..U.ask)local i=p and p[2][g]if not i then return false end
local b,ar=a.st.hero,i[4]if ar and(ar.cash or 0)<0 and b.cash<-ar.cash*R then U.note=d(-226);return false end
local k,cG=i[2],tostring(oE(f))if i[5]and i[5]:find(cG,1,true)then k=k+3 end
if i[6]and i[6]:find(cG,1,true)then k=k-4 end
f.rel=W(f.rel+k,0,100)if ar then uk(ar,f)end
U.said,U.note,U.ask=nil,nil,nil
U.line=cj(i[3],f)..' '..a.F(d(-2772),(k>0 and'+'or'')..k)
return true
end
zOo[80]=function(z,f,Gy)local Y,av=V.run(V.by[z],nil,f)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=Y and Gy and G(ak:get('lunch')[a.st.day%4+1])or av
if Y and z=='stay'then a.save();a.said=av;s.home('hero')end
return Y
end
zOo[81]=function(f)return{'img',142,function(t,h,m)local kn=va(f)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,f,kn==1 and 1 or kn==4 and 2 or nil)end
local bl,bo=h+118,330
local ab=aa.name(f)if s.width(ab,22)<=bo then s.bold(bl,m-2,ab,22)else s.bold(bl,m,s.wrap(ab,18,bo)[1],18)end
s.text(bl,m+28,g8.tier(f.rel),18)local k=f.rel..'/100's.text(bl+bo-s.width(k,17),m+29,k,17)t:rect(bl,m+54,bo,12)if f.rel>0 then s.fill(bl+2,m+56,(bo-4)*W(f.rel,0,100)//100,8)end
local aA=(f.kin==1 and d(-2779)or f.kin==2 and d(-2780)or G(ak:get('trait')[oE(f)]))..a.F(d(-2781),f.age)
s.text(bl,m+72,s.wrap(aA,17,bo)[1],17)s.text(bl,m+95,d(-2782)..G(ak:get('mood')[kn]),17)s.text(bl,m+117,a.F(d(-2783),f.known or 0),16)end}end
zOo[82]=function(i)local F={}local ap=V.costOf(i,E.town(),0)
if V.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(V.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
zOo[83]=function(e)e[#e+1]={'b',d(-2785),function()U.mode=nil end};return e end
zOo[84]=function(f,i,gx,Q,ci)local A=ko()A.owed[#A.owed+1]=m2(f,{amt=gx,full=i.amt or gx,due=a.st.day+ci,town=f.town,k=Q})end
zOo[85]=function(aH,k)k=M(k,P(0,a.st.towns[aH].folk))if k>0 then a.pay({aH,'folk'},'hero',k,'loan')end
return k
end
end
do
local E,M,P,R,S,W,a,aJ,bD,cT,d,d5,dZ,uG=Sim.coldEnv[6173]()
zOo[86]=function(k)return a.rnd(100)<=W(k,5,95)end
zOo[87]=function(i)local f=bD(i);if f then f.vq=a.st.day end end
zOo[88]=function(w)local c5,aB,c=d5()if not c5 then return 0 end
local k=M(P(2*R,aB*w//100),P(0,c[c5[2]]))if k>0 then a.pay(c5,'hero',k,'bonus')end
return k
end
zOo[89]=function(w)local c5,aB=d5()if not c5 then return 0 end
local k=M(S().cash,P(2*R,aB*w//100))if k>0 then a.pay('hero',c5,k,'fine')end
return k
end
zOo[90]=function(i)a.pay('hero','world',25*R,'scene')if dZ(42+E.q(4)*8)then
a.pay('world','hero',160*R,'scene')return aJ(d(-3588),i)..'\n'..uG({fame=5},i)
end
return d(-3589)end
zOo[91]=function()a.pay('hero','world',2*R,'scene')local n=a.rnd(1000)local k=n<=2 and 1000 or n<=30 and 60 or n<=180 and 5 or 0
if k>0 then a.pay('world','hero',k*R,'scene')end
return k==0 and d(-3590)or k>=1000 and d(-3591)..' (+'..a.money(k*R)..')'or d(-3592)..a.money(k*R)..'.'
end
zOo[92]=function(i)return cT({cash=3+S().skill//5+a.rnd(4),energy=-16,fame=3},i,d(-3593))end
end
do
local E,S,a,aa,ag,bY,d,dP,eM,fM,sZ,vg,y=Sim.coldEnv[6174]()
zOo[93]=function(g)return(a.st.day-g.b)//336 end
zOo[94]=function(f)return aa.name(f):match('^%S+')end
zOo[95]=function(g)fM.f,fM.n=g.f,g.n;return bY(fM)end
zOo[96]=function(g)fM.f,fM.n=g.f,g.n;return(aa.pairs(fM))end
zOo[97]=function(k)return(k>0 and'+'or'')..k end
zOo[98]=function(c,n)local O={}for j=1,#c.plots do if y.isOpen(c,j)and y.at(c,j).jobs>0 then O[#O+1]=j end end
return#O>0 and O[n%#O+1]or 0
end
zOo[99]=function(c,fT)local bj=a.Towns
if not(bj and bj.ntax)then return fT end
return fT-fT*bj.tax(c)//100-(bj.stateAcc(c)and fT*bj.ntax(c)//100 or 0)
end
zOo[100]=function(c,bq,fT)if fT<=0 or not y.isOpen(c,bq)then return 0 end
local bx=y.at(c,bq).pub and'gov'or'biz'if c[bx]<fT then return 0 end
a.pay({c.id,bx},'hero',fT,'family')local bj=a.Towns
if bj and bj.ntax then
a.pay('hero',{c.id,'gov'},fT*bj.tax(c)//100,'tax')
local gc=bj.stateAcc(c)if gc then a.pay('hero',gc,fT*bj.ntax(c)//100,'state')end
end
return vg(c,fT)end
zOo[101]=function(b,g)local i=eM(g)if g.away or i<16 or g.sch or(g.edu or 1)>=3 and i<=21 then g.work=nil;return 0 end
local c=a.st.towns[b.home and b.home.town or b.town]
if not(g.work and g.wt==c.id and y.isOpen(c,g.work))then g.work,g.wt=sZ(c,g.b+a.st.day//336),c.id end
if g.work==0 then g.work=nil;return 0 end
return y.wage(c,ag.tier[(g.lv or 0)>=50 and 2 or 1].pay)end
zOo[102]=function(k)if S().cash<k then return a.F(d(-256),a.money(k))end end
zOo[103]=function(k,aH,fz)local am=dP(k)if am then a.note(am);return false end
a.pay('hero',{aH or S().town,fz and'gov'or'biz'},k,'family')return true
end
zOo[104]=function(k)local c=E.town()a.pay(c.folk>=k and{c.id,'folk'}or'world','hero',k,'family')
end
zOo[105]=function(aF)local q=a.st
if E.held()then return E.held()end
if q.min+aF>a.DAY then return d(-466)end
end
zOo[106]=function(f)if not f.look then f.look=a.Face.random(f.f and 2 or 1,(f.n or 1)*977+(f.s or 1)*131+(f.f and 7 or 0))end
return f.look
end
end
Sim.ov=zOo error('',0)
