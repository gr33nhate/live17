local zOo={}
do
local B5,E,G,Gw,K,M,N,R,S,V,Y,a,aB,aw,bN,bi,cG,cL,ck,cy,d,eI,ea,f,fP,i1,j0,o8,oe,pz,vU,w3,x_,y,zZz=Sim.coldEnv[6170]()
zOo[1]=function()return{t={'0LM','0LM'},{x={'425','425'},
o=j0,aim={'0LO','0LO'},start=function(l,aQ)l.cid=aQ end,done=function()return pz()<=90 end},{x={'0LP',
'0LP'},o={{mark='crook',{'0LQ','0LQ'},function(f,l)
f.debt=0
if a.rnd(100)<=40 then cy({case={'carry',70,14,3}},l.cid);a.note(d(-1371))else a.note(d(-1372))end
end},{{'0LT','0LT'},function(f)aw(f,5);f.hasRec=true end}},aim={'0LU','0LU'},done=function()return pz()<=0 end},{x={'0LV',
'0LV'},o={{{'0LW','0LW'},function(f,l)aw(f,30);cL('lazar',l.cid,60)end}}}}end
zOo[2]=function()return{t={'0LY','0LY'},{x={'0LZ','0LZ'},
o={{{'0La','0La'}},{{'0Lb','0Lb'},function(f,l)l.n=1;f.stress=Y(f.stress+8,0,100)a.note(d(-1382))end}},
start=function(l,aQ)l.cid=i1(aQ,2)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},{x={'0Ld',
'0Ld'},o={{mark='honest',{'0Le','0Le'},function(f,l)cL('widow',l.cid,58);aw(f,12);l.n=2 end},
{{'0Lg','0Lg'},function(f,l)cL('widow',l.cid,48);f.stress=Y(f.stress+6,0,100)end},{{'0Lh','0Lh'},function(f,l)if not aB(f,15)then return false end;cL('widow',l.cid,52);aw(f,6)end}},
aim={'0Li','0Li'},weeks=8,done=function(f,l)return eI(f,l,8)end},{x={'0Lj',
'0Lj'},o={{{'0Lk','0Lk'},function(f)f.traits.shell=nil;aw(f,25)end},
{{'0Ll','0Ll'},function(f)if not aB(f,8)then return false end;f.traits.shell=nil;aw(f,22);f.hasRec=true end}}}}end
zOo[3]=function()return{t={'0Lm','0Lm'},{x={'0Ln',
'0Ln'},o=j0,start=function(l,aQ)l.cid=i1(aQ,2,function(c)return K.around(c,'w')>0 end)end,aim={'0Lo','0Lo'},weeks=4,done=function(f,l)return vU()and eI(f,l,4)end},
{x={'0Lp','0Lp'},
o={{{'0Lq','0Lq'}},{ends=true,{'0Lr','0Lr'},function(f)aw(f,6)a.note(d(-1398))end}},aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},
{x={'0Lt','0Lt'},
o={{{'0Lu','0Lu'},function(f)f.cash=f.cash+65;aw(f,10)end},{{'0Lv','0Lv'},function(f,l)cL('boatswain',l.cid,72,{'0Lw','0Lw'});bi(l.cid,25);f.cash=f.cash+20;aw(f,20)end}}}}end
zOo[4]=function()return{t={'0Lx','0Lx'},{x={'0Ly',
'0Ly'},o=j0,start=function(l,aQ)l.cid=aQ end,aim={'0Lz','0Lz'},weeks=10,done=function(f,l)return eI(f,l,10)end},
{x={'0L+','0L+'},
o={{{'0L-','0L-'},function(f,l)l.n=1;aw(f,6)end},{{'08J','08J'},function(f,l)l.n=2 end},{{'0M0','0M0'},function(f,l)l.n=3;f.stress=Y(f.stress+10,0,100)end}},aim={'0M1','0M1'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0M2','0M2'},
xs={{'0M3','0M3'},
{'0M4','0M4'}},
o={{{'0M5','0M5'},function(f)f.cash=f.cash+150;aw(f,10)end},{{'0M6','0M6'},function(f,l)if not oe(l.cid,'gift',nil,35)then return false end;f.hasRec=true;aw(f,22)end}}}}end
zOo[5]=function()return{t={'0M7','0M7'},{x={'0M8','0M8'},
o={{{'0M9','0M9'}}},start=function(l,aQ)l.cid=i1(aQ,2,function(c)return y.pop(c)>=400 end)end,aim={'0Jx','0Jx'},done=function(f,l)return V(l.cid)end},{x={'426',
'426'},o={{{'0MB','0MB'},function(f,l)f.cash=f.cash+28;f.energy=N(5,f.energy-20);bi(l.cid,8);l.n=1 end},
{{'0MC','0MC'},function(f,l)f.cash=f.cash+10;ea(15);f.hasRec=true;l.n=2;aw(f,8)end},{{'0MD','0MD'},function(f,l)if not aB(f,30)then return false end;l.n=3;aw(f,18)end}},
aim={'0ME','0ME'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0MF',
'0MF'},xs={{'0MG',
'0MG'},
{'0MH','0MH'},
{'0MI','0MI'}},
o={{{'0MJ','0MJ'},function(f)f.cash=f.cash+120;bi(S().town,20);aw(f,10)end},{{'0MK','0MK'},function(f)bi(S().town,35);aw(f,28)end}}}}end
zOo[6]=function()return{t={'0ML','0ML'},
{x={'0MM','0MM'},
o={{{'0MN','0MN'}},{{'0MO','0MO'},function(f)aw(f,6)end}},start=function(l,aQ)l.cid=aQ end,aim={'0MP','0MP'},weeks=12,done=function(f,l)return eI(f,l,12)and not(a.st.law and a.st.law.cs[1])end},
{x={'0MQ','0MQ'},
o={{mark='honest',{'0MR','0MR'},function(f,l)l.n=1;bi(l.cid,25);f.traits.record=nil;ea(8)end},{{'0MS','0MS'},function(f,l)l.n=2;f.traits.record=nil;f.cash=f.cash+25;f.mood=N(0,f.mood-25)end},
{{'0MT','0MT'},function(f,l)l.n=3;f.stress=Y(f.stress+8,0,100)end}},aim={'0MU','0MU'},days=168,here=true,done=function(f,l)return(l.localDays or 0)>=168 and V(l.cid)end},{x={'0MV',
'0MV'},xs={{'0MW',
'0MW'},{'0MX',
'0MX'}},o={{{'0MY','0MY'},function(f,l)f.traits.foreign,f.traits.record=nil,nil;f.home=l.cid;cL('hans',l.cid,60);aw(f,22)end},
{{'0Ma','0Ma'},function(f)f.traits.record=nil;f.cash=f.cash+40;aw(f,10)end}}}}end
zOo[7]=function()return{t={'0Mb','0Mb'},{x={'0Mc',
'0Mc'},o=j0,start=function(l,aQ)l.home=aQ;l.cid=i1(aQ,1,function(c)return y.pop(c)>=400 end)end,
aim={'0Md','0Md'},done=function()return pz()<=70 end},{x={'0Me',
'0Me'},o={{{'0Mf','0Mf'},function(f,l)f.cash=f.cash+60;l.n=1;bi(l.home,-8)end},
{{'0Mg','0Mg'},function(f,l)l.n=2;f.energy=N(5,f.energy-15);bi(l.home,20);f.cash=f.cash+25 end},{mark='brave',{'0Mh','0Mh'},function(f,l)l.n=3;aw(f,6)end}},aim=function()return pz()<=0 and{'427','427'}or{'0LU','0LU'}end,
done=function()return pz()<=0 and a.month()>=4 and a.month()<=9 end},{x={'0Mi','0Mi'},
xs={{'0Mj','0Mj'},
{'0Mk','0Mk'}},
o={{{'0Ml','0Ml'},function(f,l)cL('sasha',l.home,60);ea(10);aw(f,22)end},{{'0Mm','0Mm'},function(f,l)if not oe(l.home,'coop',nil,30)then return false end;f.hasRec=true end}}}}end
zOo[8]=function()return{t={'0Mn','0Mn'},
{x={'0Mo','0Mo'},
o={{{'0Mp','0Mp'},function(f)aw(f,8)end},{{'0Mq','0Mq'},function(f,l)l.n=1 end}},start=function(l,aQ)l.cid=aQ end,aim={'0Mr','0Mr'},weeks=10,done=function(f,l)return eI(f,l,10)end},
{x={'0Ms','0Ms'},
o={{{'0Mt','0Mt'},function(f)f.cash=f.cash+22 end},{{'0Mu','0Mu'},function(f)aw(f,16);f.hasRec=true end}},aim={'0Mv','0Mv'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0Mw','0Mw'},
o={{{'0Mx','0Mx'},function(f,l)bi(l.cid,12);aw(f,25)end},{{'0My','0My'},function(f)aw(f,14);ea(6)end},{{'0Mz','0Mz'},function(f)aw(f,18)end}}}}end
zOo[9]=function()return{t={'0M+','0M+'},
{x={'0M-','0M-'},
o={{{'0N0','0N0'},function(f,l)l.n=1;aw(f,8)end},{{'0N1','0N1'}}},start=function(l,aQ)l.cid=aQ end,aim={'0N2','0N2'},weeks=12,done=function(f,l)return eI(f,l,12)end},
{x={'0N3','0N3'},
o={{{'0N4','0N4'},function(f)aw(f,14);f.hasRec=true end},{{'0N5','0N5'},function(f,l)bi(l.cid,8);aw(f,6)end}},aim={'0N6','0N6'},days=336,done=function(f,l)return a.st.day-l.day>=336 end},
{x={'0N7','0N7'},
o={{{'0N8','0N8'},function(f,l)aw(f,25);bi(l.cid,6)end},{{'0N9','0N9'},function(f)aw(f,18)end}}}}end
zOo[10]=function()return{t={'0NA','0NA'},
{x={'0NB','0NB'},
o={{{'0NC','0NC'},function(f,l)l.n=1;aw(f,10)end},{{'0ND','0ND'},function(f)aw(f,6)end}},start=function(l,aQ)l.cid=aQ end,aim={'0NE','0NE'},days=56,done=function(f,l)return a.st.day-l.day>=56 end},
{x={'0NF','0NF'},
o={{{'0NG','0NG'},function(f,l)l.n=2;f.energy=N(5,f.energy-12);aw(f,16)end},{{'0NH','0NH'},function(f)aw(f,6)end}},aim={'0NI','0NI'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},
{x={'0NJ','0NJ'},
xs={[2]={'0NK','0NK'}},
o={{{'0NL','0NL'},function(f)aw(f,28)end}}}}end
zOo[11]=function()return{t={'0NM','0NM'},{x={'0NN',
'0NN'},o={{{'0NO','0NO'},function(f,l)l.n=1;aw(f,8)end},{{'0NP','0NP'}}},
start=function(l,aQ)l.cid=aQ end,aim={'0NQ','0NQ'},weeks=10,done=function(f,l)return eI(f,l,10)end},{x={'0NR',
'0NR'},o={{{'0NS','0NS'},function(f,l)l.n=2;aw(f,12);f.hasRec=true end},{{'0NT','0NT'},function(f,l)bi(l.cid,8);aw(f,8)end}},
aim={'0KT','0KT'},days=168,done=function(f,l)return a.st.day-l.day>=168 end},{x={'0NU',
'0NU'},o={{{'0NV','0NV'},function(f,l)bi(l.cid,8);aw(f,24)end},{{'0NW','0NW'},function(f)aw(f,20)end}}}}end
zOo[12]=function()return{t={'0NX','0NX'},{x={'0NY','0NY'},
o={{{'0NZ','0NZ'}}},start=function(l,aQ)l.cid=aQ end,aim={'0Na','0Na'},weeks=4,done=function(f,l)return eI(f,l,4)end},{x={'0Nb',
'0Nb'},o={{mark='crook',{'0Nc','0Nc'},function(f,l)f.cash=f.cash+30;l.n=1
if a.rnd(100)<=40 then cy({case={'keep',60,21,3}},l.cid);a.note(d(-1511))end
end},{mark='honest',{'0Mh','0Mh'},function(f,l)l.n=3;f.stress=Y(f.stress+10,0,100)end},{mark='kind',{'0Ne','0Ne'},function(f,l)cL('grisha',l.cid,70,{'0Nf','0Nf'});f.energy=N(5,f.energy-15);l.n=2 end}},
aim={'0Ng','0Ng'},done=function(f,l)local jS=a.st.law and a.st.law.terms or 0
if jS~=(l.terms or 0)then l.terms,l.base=jS,f.weeksExp or 0 end
return(f.weeksExp or 0)-(l.base or 0)>=26 and not(a.st.law and a.st.law.cs[1])
end},{x={'0Nh','0Nh'},
o={{{'0Ni','0Ni'},function(f,l)f.traits.record=nil;aw(f,l.n==2 and 30 or 20);f.hasRec=true end}}}}end
zOo[13]=function()return{t={'0Nj','0Nj'},{x={'0Nk',
'0Nk'},o=j0,start=function(l,aQ)l.home=aQ;l.cid=aQ;l.plot=S().home and S().home.plot end,aim={'0Nl','0Nl'},
done=function(f,l)return x_(l)>=4 end},{x={'0Nm','0Nm'},
o={{{'0Nn','0Nn'},function(f)f.cash=f.cash+35 end},{{'0No','0No'},function(f,l)l.n=1;aw(f,8)end}},aim={'0Np','0Np'},done=function(f,l)return x_(l)>=8 end},
{x={'0Nq','0Nq'},
o={{{'0Nr','0Nr'},function(f,l)aw(f,25);if l.n==1 then cL('mrn',l.home,75);f.cash=f.cash+60 else cL('mrn',l.home,45)end end}}}}end
zOo[14]=function()return{t={'0Nt','0Nt'},{x={'0Nu',
'0Nu'},o=j0,start=function(l,aQ)l.cid=aQ end,aim={'0Nv','0Nv'},
done=function(f)return vU()and S().job~=nil end},{x={'0Nw','0Nw'},
o={{{'0Nx','0Nx'},function(f,l)if not aB(f,10)then return false end;cL('maria',l.cid,66);aw(f,12)end},{{'0Nz','0Nz'},function(f,l)cL('maria',l.cid,35)end},
{{'0N+','0N+'},function(f)f.mood=N(0,f.mood-10)end}},aim={'0N-','0N-'},done=function(f)return(f.weeksExp or 0)>=26 end},{x={'0O0',
'0O0'},o={{{'0O1','0O1'},function(f)f.traits.foreign=nil;aw(f,25)end}}}}end
zOo[15]=function()return{t={'0O2','0O2'},{x={'0O3','0O3'},
o=j0,start=function(l,aQ)l.cid=i1(aQ,2);l.cid1=l.cid;l.cid2=i1(l.cid,3)end,aim={'0O4','0O4'},done=function(f,l)return V(l.cid)end},{x={'0O5',
'0O5'},o={{{'0O6','0O6'},function(f,l)if not aB(f,10)then return false end;l.cid=l.cid2 end},{{'0O7','0O7'},function(f,l)f.energy=N(5,f.energy-35);ea(4);l.cid=l.cid2 end},
{{'0O8','0O8'},function(f,l)l.cid=l.cid2
if(f.stats[5]or 5)<6 then f.stress=Y(f.stress+12,0,100);a.note(d(-1545))end
end}},aim={'0OA','0OA'},done=function(f,l)return V(l.cid)end},{x={'0OB',
'0OB'},o={{{'0OC','0OC'},function(f,l)local sG=cL('nina',l.cid,90);aw(f,35)
Gw(l.cid,sG)a.note(d(-1550))end},{{'0OF','0OF'},function(f,l)cL('nina',l.cid,85);aw(f,25);f.cash=f.cash+25 end}}}}end
zOo[16]=function(z)if not zZz.gU0 then
zZz.gU0={n=0}local W,l=pcall(function()return ctx.storage:read(w3)end)for r in(W and type(l)=='string'and l or''):gmatch('[%w_]+')do
for g=2,#fP do if fP[g].story==r and not zZz.gU0[r]then zZz.gU0[r]=true;zZz.gU0.n=zZz.gU0.n+1 end end
end
end
if z then return zZz.gU0[z]end
return zZz.gU0.n
end
zOo[17]=function(l)l.ended=true
local aE
for g=2,#fP do aE=aE or fP[g].story==l.id end
if not aE or bN.lived(l.id)then return end
zZz.gU0[l.id]=true;zZz.gU0.n=zZz.gU0.n+1
local F={}for g=2,#fP do if zZz.gU0[fP[g].story]then F[#F+1]=fP[g].story end end
a.writeFile(w3,table.concat(F,' '))a.note(zZz.gU0.n==#fP-1 and d(-1552)or a.F(d(-1553),zZz.gU0.n,#fP-1))
end
zOo[18]=function(z)if z~=zZz.xO2 then
zZz.xO2,zZz.xP1=z,o8[z]and o8[z]()end
return zZz.xP1
end
zOo[19]=function(o)local l=a.st.story;return o.xo and o.xo[l and l.o or 0]or o.xs and o.xs[l and l.n or 0]or o.x end
zOo[20]=function(w)local l=a.st.story or{}
local c=a.st.towns[l.cid or 0]local F=G(w):gsub('{c}',c and y.name(c)or'?'):gsub('{n}',tostring(l.n or'')):gsub('{h}',a.st.towns[l.home or 0]and y.name(a.st.towns[l.home])or'?')F=F:gsub('<([^<>|]*)|([^<>|]*)>',S().sex==2 and'%2'or'%1')if l.nm then
local j=G(l.nm)local dI,bz=a.People.cases(j,l.f)F=F:gsub('{p}',j):gsub('{g}',dI):gsub('{v}',bz):gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')end
return cG(F)end
zOo[21]=function(o,l)if type(o.aim)=='function'then return o.aim(l)end return o.aim end
zOo[22]=function(z,aQ)
local eO=B5(z)if not eO then a.st.story=nil;return end
local l={id=z,ch=1,day=a.st.day,wk=0,pend=true}a.st.story=l
if eO[1].start then eO[1].start(l,aQ)end
end
zOo[23]=function(g)local l,o=a.st.story,bN.chapter()if not l or not l.pend or not o then return end
local D=o.o[g]if not D then return false end
local cc=G(D[1])if cc:find('[%$<{]')then cc=ck(D[1]);cc={cc,cc}else cc=D[1]end
if D[2]and D[2](f,l)==false then return false end
local bL=fP[S().origin or 0]if l.ch>1 and bL and bL.story==l.id then S().far0=true end
a.Self.touch()
l.pend=false
l.day,l.wk,l.localSh,l.localDays=a.st.day,S().shifts,0,0
if D.mark then a.Self.deed(D.mark)end
a.news({'{1}: {2}.','{1}: {2}.'},0,bN.def().t,cc)if not o.done or D.ends then
bN.close(l)a.Bio.mile('story',bN.def().t)a.news({'0OI','0OI'},0,bN.def().t)
end
return true
end
zOo[24]=function(k)local D=fP[k]or fP[1]if D.pick then return D.pick()end
return 1+a.rnd(#a.st.towns-1)end
zOo[25]=function(k,aA)local D=fP[k]or fP[1]local aQ=bN.pickTown(k)local b=E.new(aQ,aA)b.origin,b.born=k,aQ
if D.foreign then
b.born=i1(aQ,99)local ba=K.natOf(a.st.towns[aQ])for z,c in ipairs(a.st.towns)do if K.natOf(c)~=ba then b.born=z;break end end
end
if D.go then
if b.cash%R>0 then a.pay('hero','world',b.cash%R,'story')end
D.go(f,aQ)end
a.Self.touch()bN.start(D.story,aQ)a.news({'0OW','0OW'},0,D.t,y.pair(a.st.towns[aQ]))return b
end
zOo[26]=function()
local b=S()local O=M(b.debt or 0,b.cash,10*R)if O<=0 then return a.note(d(-1569))end
a.pay('hero','world',O,'debt')b.debt=b.debt-O
if b.debt<=0 then b.debt=nil;a.news({'0OY','0OY'},0)end
end
end
do
local A8,AM,CC,DB,E,M,N,R,a,a7,aX,af,ag,ar,bB,bE,bX,cD,cz,d,d3,d6,dM,fO,g3,hP,iP,iW,i_,ic,jU,jk,kJ,lD,lG,lI,md,mg,qW,q_,rR,rk,sF,tK,tq,tr,vM,vi,w7,wK,wW,wx,xG,y,z6,z8=Sim.coldEnv[6171]()
zOo[27]=function(l)return(l:gsub('%$(%d+)',function(j)return a.money(tonumber(j)*R)end))end
zOo[28]=function(n,cP)local j=0
for x=1,#n do local B,o=n[x]:gsub(cP,'');j=j+o end
return j
end
zOo[29]=function(ac)local j=0;for x=1,#ac.r do for o=1,#ac.r[x]do j=j+vM(ac,x,o)-1 end end;return j end
zOo[30]=function(c,k)local ae=a.st.hero.home;return ae~=nil and ae.own==true and ae.town==c.id and ae.plot==k end
zOo[31]=function(c,k)local ac=d3(c,k)if not ac then
local g,f=y.at(c,k)ac=d6(c,k)if a.st.plans then a.st.plans[hP(c,k)]=nil end
local gD=g.cap==0 and a.Biz and a.Biz.cells(c,k)or''for o in gD:gmatch('.')do
local ak=ac.r[#ac.r]if#ak<tr and(#ac.r==1 or#ak<#ac.r[#ac.r-1])then ac.r[#ac.r]=ak..o
elseif#ac.r<tq then ac.r[#ac.r+1]=o end
end
if g.cap<=8 and y.numOf(f)>0 and not i_(c,k)then ac.m,ac.q=1,M(g.cap,y.numOf(f))end
a.st.houses=a.st.houses or{}a.st.houses[hP(c,k)]=ac
end
ac.own=y.ownerOf(c.plots[k])==2 or nil
return ac
end
zOo[32]=function(c,k,j)local f=c.plots[k]local aH=y.numOf(f)if j==aH then return end
a.st.outside=a.st.outside+aH-j
c.plots[k]=f&~(255<<8)|j<<8
y.touch(c)end
zOo[33]=function(c,k,ac,cS,g)if g.cap>8 then return nil end
if y.condOf(c.plots[k])<3 then return 0 end
if ac.m==1 and not cS then return M(g.cap,ac.q or 3)end
return M(g.cap-(cS and 1 or 0),bX(ac.r,'r')+4*bX(ac.r,'d'))end
zOo[34]=function(c,k,ac,hN)if not y.isOpen(c,k)then return end
local g,f=y.at(c,k)local r=dM(c,k,ac,i_(c,k),g)if not r then return end
local j=y.numOf(f)if j>r or hN and j<r then sF(c,k,r)end
end
zOo[35]=function(c,ac,gk,kh)local m
if kh then
m=gk*(cz(ac,'f')and 102 or 85)//100
else
local F2=cz(ac,'f')and 120 or 100
local bM=y.pop(c)local O=(bX(ac.r,'r')*100+bX(ac.r,'d')*150)*F2//100
+bX(ac.r,'s')*(bM<150 and 70 or bM<1500 and 110 or 140)+bX(ac.r,'p')*(cz(ac,'p')and 150 or 110)if O==0 then return 0 end
m=gk*O//(fO(ac.r)*100)if m>gk*5//4 then m=gk*5//4 end
end
return m
end
zOo[36]=function(c,k,cS)local g,f=y.at(c,k)
if not g or g.cap==0 or y.stageOf(f)~=0 then return 0 end
local bl=y.condOf(f)if bl<3 then return 0 end
local ac=d3(c,k)local gk=(ag.cost(g)+(ac and ac.inv or 0))//500
local BY=70+bl*3
local hT=y.numOf(f)if g.cap>8 then
local m=gk*hT//g.cap*BY//100
if cS then local j=fO((ac or d6(c,k)).r);m=m*(j-1)//j end
return m
end
ac=ac or d6(c,k)local r=dM(c,k,ac,cS,g)local m=z8(c,ac,gk,ac.m==1 and not cS)if r>0 then m=m*M(hT,r)//r end
return m*BY//100
end
zOo[37]=function(ab)local ac=rR()
if not ac then return false end
if xG[ab]then return cz(ac,xG[ab])end
return lG[ab]~=nil and bX(ac.r,lG[ab])>0
end
zOo[38]=function(c,k,r)a.st.wall=a.st.wall or{};a.st.wall[hP(c,k)]=(c.plots[k]&63)*8+r end
zOo[39]=function(c,k)local r=wx(c,k);return r and q_:get(r)[3]or 100 end
zOo[40]=function(c,k)local g,f=y.at(c,k)if not g then return 0 end
if g.id=='offices'then
if y.stageOf(f)~=0 or y.condOf(f)<3 then return 0 end
local bM=y.pop(c)return y.price(c,k)//500*(bM<600 and 80 or bM<3000 and 100 or 125)//100
end
if g.cap==0 then
local m=kJ(c,k)if m>0 then local ac,hl=rR();if ac and hl==c and bX(ac.r,'f')>0 then m=m+m//20 end end
return m
end
if y.ownerOf(f)~=2 then return kJ(c,k)end
return iW(c,k,false)end
zOo[41]=function(c,k,O)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return false end
if y.ownerOf(c.plots[k])~=2 then a.note(d(-656));return false end
if y.condOf(c.plots[k])<4 then a.note(d(-1689));return false end
if b.cash<O then a.note(d(-1690)..a.money(O-b.cash)..'.');return false end
return true
end
zOo[42]=function(ac)return fO(ac.r)-z6(ac.r)end
zOo[43]=function(c,k,x,o,cP)local ac=iP(c,k)local g=y.at(c,k)
local aO,v=ac.r[x],jk[cP]local aH=aO and aO:sub(o,o)if not v or not aH or aH==''or aH==cP then return false end
if v[7]and not wK(g)then a.note(d(-1691));return false end
if v[6]and a.year()<v[6]then a.note(d(-1692)..v[6]..d(-1693));return false end
if v[5]and x>1 then a.note(d(-1694));return false end
local GG,cd=cP:find('[rdsp]')~=nil,aH:find('[rdsp]')~=nil
if GG and not cd and i_(c,k)and AM(ac)<=1 then a.note(d(-1695));return false end
local O=v[3]*R
if not md(c,k,O)then return false end
a.pay('hero',{c.id,'biz'},O,'build')ac.r[x]=aO:sub(1,o-1)..cP..aO:sub(o+1)ac.inv=N(0,ac.inv+O-A8(aH))E.fx({mood=3})mg(c,k,ac)return true
end
zOo[44]=function(ac,g,x,e8)local n=ac.r
if not(wK(g)and fO(n)<DB or e8 and fO(n)<tr*tq)then return false end
if x==#n+1 then return x<=tq end
return n[x]~=nil and#n[x]<(x==1 and tr or#n[x-1])end
zOo[45]=function(c,g,x)return lD*(x==1 and w7 or 100)//100*(wW[g.id]or 100)//100*y.loc(c)//100 end
zOo[46]=function(c,k,x)local g=y.at(c,k)local ac=iP(c,k)local O=tK(c,g,x)if not rk(ac,g,x,g.cap==0 and a.Biz and a.Biz.of(c,k))or not md(c,k,O)then return false end
a.pay('hero',{c.id,'biz'},O,'build')ac.r[x]=(ac.r[x]or'')..'e'
ac.inv=ac.inv+O
a.note((x>1 and d(-1696)or d(-1697))..fO(ac.r)..'.')return true
end
zOo[47]=function(ay,c)if ay[1]=='s'then return not vi(c)and d(-1698)or a.year()>=1950 and d(-1699)or a.T(ay[2])end
return a.T(ay[2])end
zOo[48]=function(c,k,x,o,p)local ac=iP(c,k)local g=y.at(c,k)
local v=jk[ac.r[x]:sub(o,o)]local bD=vM(ac,x,o)if not v or p<=bD then return false end
if p==3 and(g.id=='hut'or aX.wallOf(c,k)==1)then a.note(d(-1700));return false end
local O=v[3]*R*(qW[p]-qW[bD])//100
if not md(c,k,O)then return false end
a.pay('hero',{c.id,'biz'},O,'build')ac.ql=ac.ql or{}local aO=ac.ql[x]or''while#aO<#ac.r[x]do aO=aO..'1'end
ac.ql[x]=aO:sub(1,o-1)..p..aO:sub(o+1)ac.inv=ac.inv+O
E.fx({mood=3})return true
end
zOo[49]=function(c,k,cP)
local ay=lI[cP]local ac=iP(c,k)if cz(ac,cP)then return false end
if ay[5]and a.year()<ay[5]then a.note(d(-1692)..ay[5]..d(-1693));return false end
if not md(c,k,ay[3]*R)then return false end
a.pay('hero',{c.id,'biz'},ay[3]*R,'build')ac.up=ac.up..cP
ac.inv=ac.inv+ay[3]*R
E.fx({mood=8})a.note(CC(ay,c)..d(-1701))return true
end
zOo[50]=function(c,k)local q,b=a.st,a.st.hero
local ac=jU(c,k)if not(i_(c,k)and b.town==c.id and bX(ac.r,'w')>0)then return false end
if b.did.bench==q.day then a.note(d(-1702));return false end
local hy=E.tire(15)if b.energy<hy+5 then a.note(d(-1703));return false end
if q.min+180>a.DAY then a.note(d(-466));return false end
local O=16+b.skill//4+a.rnd(8)if c.folk<O then a.note(d(-1704));return false end
q.min=q.min+180
b.energy=b.energy-hy
b.did.bench=q.day
a.pay({c.id,'folk'},'hero',O,'wages')b.bench=(b.bench or 0)+1
local zw=b.bench%4==0 and b.skill<60
if zw then b.skill=b.skill+1 end
a.note(d(-1705)..a.money(O)..(zw and d(-1706)or''))
return true
end
zOo[51]=function(c,k)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if not y.isOpen(c,k)then a.note(d(-1707));return end
local ac=iP(c,k)if i_(c,k)then return end
if AM(ac)==0 then a.note(d(-1708));return end
ac.m=0
b.home={town=c.id,plot=k,own=true}
a.Bio.mile('home',y.pair(c))mg(c,k,ac)a.note(d(-662))end
zOo[52]=function(c,k,b1)local b=a.st.hero
if b.town~=c.id then a.note(d(-944));return end
if y.condOf(c.plots[k])<3 or not y.isOpen(c,k)then a.note(d(-1709));return end
local ac=iP(c,k)local cS=i_(c,k)if cS then b.home=nil end
ac.m=b1
mg(c,k,ac)a.note(cS and d(-1710)
or b1==1 and d(-1711)or d(-1712))end
zOo[53]=function(c,k)local g=y.at(c,k);if g and g.cap>0 then local ac=iP(c,k);if i_(c,k)then ac.m=0;mg(c,k,ac)end end end
zOo[54]=function(c,k)local ac=d3(c,k);if ac then ac.own=nil;if ac.inv==0 then a.st.houses[hP(c,k)]=nil end end end
zOo[55]=function(u)a.Self.apply(u,{why='tired',from='world'})end
zOo[56]=function()ar({mood=20,fame=2});return d(-1716)end
zOo[57]=function()
local c=E.town()if c.folk>=6*R then a.pay({c.id,'folk'},'hero',6*R,'profit')end
ar({mood=4});return d(-1718)end
zOo[58]=function(h,r,c,t,l)
local e=M(r-16,36)for g=0,5 do local p=h+3+g*e/5;af({p,t-4,p,t-20})end
af({h+2,t-20,h+3+e,t-20,h+3+e,t,h+3+e,t-4,h+2,t-4,h+2,t,h+2,t-20});cD(h+5,t-9,e-4,4)bB(h+r-9,t-7,7,7);bB(h+r-8,t-14,6,6);ic(h+r-14,t-3,3)local o=h+a7(e/2)af({o,c,o,c+8,o-12,c+10,o-12,c+15,o-14,c+18,o-10,c+18,o-12,c+15,o-12,c+10,o,c+8,o,c+17,o-2,c+20,o+2,c+20,o,c+17,o,c+8,o+12,c+10,o+12,c+15,o+10,c+18,o+14,c+18,o+12,c+15})
end
zOo[59]=function(h,r,c,t,l)local o=h+13
af({o,c,o,c+12});bB(o-6,c+12,12,26);g3(o,c+13,6,24,2);bE(h+29,t)if r>46 then local p=h+r-13;cD(p-2,t-6,3,6);cD(p+8,t-6,3,6);af({p,t-3,p+9,t-3})end
af({h+r-12,c+8,h+r-12,t-12,h+r-4,t-12,h+r-4,c+8,h+r-4,c+14,h+r-12,c+14,h+r-12,c+20,h+r-4,c+20,h+r-4,c+26,h+r-12,c+26})
end
zOo[60]=function(h,r,m)cD(h-4,m-5,r+9,4)bB(h+r-30,m-22,18,17);af({h+r-26,m-5,h+r-26,m-16,h+r-18,m-16,h+r-18,m-5})af({h+16,m-5,h+16,m-34,h+8,m-30,h+24,m-30,h+16,m-30,h+16,m-25,h+10,m-25,h+22,m-25})
end
zOo[61]=function(c,k,ac)local g,f=y.at(c,k)
if y.stageOf(f)==1 then return d(-1727)end
if y.stageOf(f)==2 then return d(-1728)end
local cS=i_(c,k)local m=iW(c,k,cS)if cS then return m>0 and d(-1729)..a.money(m)..d(-825)or d(-1730)end
if y.condOf(f)<3 then return d(-1731)end
if m>0 then return d(-1732)..a.money(m)..d(-1733)end
local r=dM(c,k,ac,false,g)if r and r>0 then return d(-1734)end
return d(-1735)end
zOo[62]=function(c,k,ac,b1)local g,f=y.at(c,k)local bl=y.condOf(f)if bl<3 then return 0 end
local gk=(ag.cost(g)+ac.inv)//500
local m=z8(c,ac,gk,b1==1)return m*(70+bl*3)//100
end
end
do
local E,Ew,Hv,K,a,ag,c2,d,dK,kf,oZ,om,rp,tn,uF,ud,y=Sim.coldEnv[6172]()
zOo[63]=function(u)local w=a.parse(u[3],1);return uF(a.newsText(w),w.x)end
zOo[64]=function()local b=a.st.hero;return a.W.natOf(a.st.towns[b and b.town or 1])end
zOo[65]=function(c,k)local m=Hv(c,k)if m>0 and kf()and kf()[1]then
local g=y.at(c,k)if g and g.cap>0 and c2.active('influx',c.id)then m=m*11//10
elseif g and g.cap==0 then
if c2.active('panic',c.id)or c2.active('crisis',c.id)or c2.active('revolt',c.id)then m=m*4//5 end
if c2.active('air',c.id)or c2.active('television',c.id)or ag.retail(g)and c2.active('motors',c.id)then m=m*11//10 end
end
end
if m>0 and kf()and c2.active('fair',c.id)then
local g=y.at(c,k)if g and g.cap==0 then m=m*13//10 end
end
return m
end
zOo[66]=function(i,c)local q=a.st
local f6
for B,u in ipairs(E.leads(c,5))do
local p,an=q.towns[u.id],u.best
i[#i+1]={2,'J',u.id,y.kindOf(p.plots[an.plot]),an.tier,a.Work.weekPay(q.hero,{town=p.id,plot=an.plot,tier=an.tier}),u.n,0,u.mins,an.plot}end
for B,n in ipairs(K.roadsOf(c.id))do
local z=n[1]==c.id and n[2]or n[1]local p=q.towns[z]local r,B,C=y.labour(p)
if not f6 and r-C>r//10 then f6=z end
end
if f6 then i[#i+1]={2,'D',f6}end
local CA,af=K.nearest(c.id,'study3')if CA and not y.has(c,'study3')then i[#i+1]={2,'U',CA,af.mins}end
for B,u in ipairs(i)do
if u[2]=='G'then
local bv,gH,ec=1,1,0
for z,p in ipairs(q.towns)do
local f=y.pop(p)ec=ec+f
if f>y.pop(q.towns[bv])then bv=z end
if f<y.pop(q.towns[gH])then gH=z end
end
if u[3]==1 then u[4],u[5]=bv,y.pop(q.towns[bv])elseif u[3]==2 then u[4],u[5]=gH,y.pop(q.towns[gH])elseif u[3]==3 then u[5]=ec end
end
end
end
zOo[67]=function(b,c)local a1,j=dK(),ud(c)local e_={n=j,a=rp(j,c),ad=(a.hash(a.st.seed,7,3)%oZ.n+j)%oZ.n+1,c=c.id}Ew(e_.a,c)for B,n in ipairs(a.st.reports or{})do
if om(n.day)+1==j then table.insert(e_.a,1,{1,'local',n})end
end
a1.iss[#a1.iss+1]=e_
table.sort(a1.iss,function(h,m)return h.n<m.n end)while#a1.iss>tn do table.remove(a1.iss,1)end
c2.view=j
b.paper=a.st.day//7
return d(-2146)
end
end
do
local C3,Dt,E,Ey,G,H_,K,M,N,R,U,X,Y,_,a,ag,al,bK,cG,ck,d,em,gL,hd,kw,m7,oN,r4,s,tD,uu,vj,xX,xb,y,zb=Sim.coldEnv[6173]()
zOo[68]=function(f)return f.tr or a.hash(f.n or 1,f.s or 1,(f.f and 1 or 2)+(f.name and#f.name[1]or 0),29)%6+1 end
zOo[69]=function(f)local n=a.hash(a.st.seed,a.st.day,(f.n or 1)*31+(f.s or 1),77)%10+1;return n<=3 and 1 or n<=7 and 2 or n<=8 and 3 or 4 end
zOo[70]=function(f)local i=_.pairs(f);return _.first(G(i))end
zOo[71]=function(i)return _.pairs(em(i)or{f=i.pf,n=i.pn,s=i.ps})end
zOo[72]=function(f)if f.town~=a.st.hero.town then return d(-728)end end
zOo[73]=function(c,P)for z in P:gmatch('%a+')do if y.count(c,z)>0 then return a.T(ag.list[ag.by[z]].name)end end
end
zOo[74]=function(f)local b,c=a.st.hero,a.st.towns[f.town]local r,B,C=y.labour(c)local A,bM,a6,i7,T,As=a.month(),y.pop(c),f.age,f.rel,b.job,a.st.min
local h={h=b,t=c,m=A,winter=A==12 or A<=2,summer=A>=6 and A<=8,autumn=A>=9 and A<=11,spring=A>=3 and A<=5,
hot=A==7 or A==8,evening=As>=720,morning=As<300,job=T and true,idle=not T,mayor=b.mayor==c.id,ill=b.ill and true,tired=b.energy<30,rich=b.cash>=800*R,poor=b.cash<12*R,plant=gL(c,'plant factory mine')and true,small=bM<150,large=bM>=1500,crisis=r-C>r//10,boom=C>r,
old=a6>=50,young=a6<32,friend=i7>=55,new=i7<15,warm=i7>=30,jail=b.traits and b.traits.record,elder=E.age()>=55,modern=a.year()>=1990,past=a.year()<1960,colleague=T and T.town==f.town and T.plot==f.work}h.cold=h.winter
for B,p in ipairs(b.pp)do if p.mate then h.family=true end end
h.alone=not h.family
local x=a.st.fam
h.kids=x and type(x.kids)=='table'and#x.kids>0
for k=1,#c.plots do
local p=c.plots[k]if p&63>0 and y.ownerOf(p)==2 and ag.list[p&63].jobs>0 then h.boss=true;break end
end
return h
end
zOo[75]=function(c)local w=a.Civic and a.Civic.mayor and a.Civic.mayor(c)
if type(w)=='table'then w=(w.n or w.name)and _.name(w)or G(w)end
if type(w)~='string'or w==''then w=_.name({f=false,n=a.hash(a.st.seed,c.id,5)%12+1,s=a.hash(a.st.seed,c.id,6)%16+1})end
return _.last(w)end
zOo[76]=function(w,f)local l=type(w)=='table'and cG(G(w))or w
local b,c=a.st.hero,a.st.towns[f.town]if l:find('{o}',1,true)then
local P={}for B,p in ipairs(b.pp)do if p~=f and p.town==f.town then P[#P+1]=p end end
local D=P[1]and P[a.hash(a.st.day,#l,f.n or 1)%#P+1]U.other=D
local ab=D and zb(D)or d(-2755)
l=l:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(i,e)return'{o} '..(D and D.f and e or i)end):gsub('{o}',function()return ab end)end
l=l:gsub('{(%a)}',function(o)if o=='h'then return _.first(E.name())elseif o=='n'then return _.name(f)elseif o=='c'then return y.name(c)
elseif o=='m'then return r4(c)elseif o=='r'then return f.work>0 and y.isOpen(c,f.work)and a.T(y.at(c,f.work).name)or d(-932)elseif o=='p'then return gL(c,'plant factory mine')or''elseif o=='w'then
local n=K.roadsOf(c.id)local p=n[1]and n[a.hash(a.st.day,f.s or 1,3)%#n+1]
return p and y.name(a.st.towns[p[1]==c.id and p[2]or p[1]])or d(-2756)end
end)return(l:gsub('{([^{}|]*)|([^{}|]*)}',f.f and'%2'or'%1'):gsub('<([^<>|]*)|([^<>|]*)>',b.sex==2 and'%2'or'%1'))end
zOo[77]=function(eu,z,f,h,cH)
local bx=z and kw().seen
local c3,c7={},{}for k,p in ipairs(eu)do
local fj=type(p[1])=='table'local o,lg=fj and p[2],fj and p[3]if not(o and not h[o])and not(lg and lg~=cH)then
local aH=false
if bx then for B,l in ipairs(bx)do if l==z*100+k then aH=true;break end end end
c7[#c7+1]=k
if not aH then c3[#c3+1]=k;if o or lg then c3[#c3+1]=k end end
end
end
local J=#c3>0 and c3 or c7
if#J==0 then return''end
local k=J[bx and a.rnd(#J)or a.hash(a.st.day,f.n or 1,f.s or 1,f.rel)%#J+1]if bx then
bx[#bx+1]=z*100+k
if#bx>60 then table.remove(bx,1)end
end
local p=eu[k]return ck(type(p[1])=='table'and p[1]or p,f)end
zOo[78]=function(f,h)local b,c=h.h,h.t
local J={}if b.ill then J[#J+1]=d(-2757)end
if b.mood<40 then J[#J+1]=d(-2758)end
if b.energy<30 then J[#J+1]=d(-2759)end
if not a.Hero.works(b)then J[#J+1]=d(-2760)end
if h.m>=9 and(b.dress or 0)==0 then J[#J+1]=d(-2761)end
if not b.home then J[#J+1]=d(-2762)end
if b.cash>600*R and not h.boss then J[#J+1]=d(-2763)end
if b.job and not b.hasRec then J[#J+1]=d(-2764)end
local bm=E.rumour(c)if not bm then local n=K.roadsOf(c.id)[1];bm=n and a.st.towns[n[1]==c.id and n[2]or n[1]]end
if bm then
local aB,ij=a.money(E.pay(bm,1)),gL(bm,'plant factory mine sawmill workshop')J[#J+1]=ij and a.F(d(-2765),y.name(bm),aB,a.lower(ij))
or a.F(d(-2766),y.name(bm),aB)end
if#J==0 then return d(-2355)end
return J[a.rnd(#J)]end
zOo[79]=function(f)return 35+(f.rel>=55 and 10 or 0)+(oN(f)==2 and 10 or 0)+(f.trade and 15 or 0)end
zOo[80]=function(f)U.p,U.ru,U.said,U.note,U.ask,U.mode,U.other=f,a.tongueNo,nil,nil,nil,nil,nil
U.line=bK(al:get('hello'),nil,f,xX(f))if(f.rel or 0)<40 and not f.kin then
for B,J in ipairs(al:get('look'))do if a.Self.is(J[1])then U.said=ck(J[2],f);break end end
end
end
zOo[81]=function(ar,f)local b,c=a.st.hero,a.st.towns[f.town]a.Self.apply(ar,{as={satiety='food',craft='_'},why='tired',town=c,who=f,pay='gift'})if ar.craft and b.skill<30 then b.skill=b.skill+1 end
end
zOo[82]=function(f,h)local bx,J=kw().seen,{}
for k=1,22 do
local o=C3[k]if not o or h[o]then
local aH=false
for B,l in ipairs(bx)do aH=aH or l==2000+k end
if not aH then J[#J+1]=k end
end
end
if#J==0 then return end
local k=J[a.rnd(#J)]bx[#bx+1]=2000+k
if#bx>60 then table.remove(bx,1)end
U.ask,U.askText=k,ck(al:get('ask'..k)[1],f)
end
zOo[83]=function(f,fw)local q=a.st
local bL=f.last~=q.day
local iJ=f.rel
local W,aP=X.run(X.by[bL and'talk'or'chat'],nil,f)a.said=nil
U.said,U.note,U.ask,U.other=nil,nil,nil,nil
if not W then U.line=aP;return false end
local ca=f.rel-iJ
f.rel=iJ
local cH,kv=oN(f),vj(f)local e0=Dt[fw]:byte(cH)-48
if f.topic==fw and e0>0 then e0=e0-1 end
f.topic=fw
if fw=='complain'and kv==4 then e0=3 elseif kv==4 and e0>1 then e0=e0-1 elseif kv==1 and e0==1 then e0=2 end
local aM,dx=e0==0 and-2 or 1+e0*3,5
local h=xX(f)if fw=='joke'then
local rM=a.rnd(100)<=50+E.q(5)*6+e0*9
U.said=bK(al:get('joke'),7,f,h)U.line=bK(al:get(rM and'laugh'or'silence'),rM and 8 or 9,f,h)aM=rM and 6+e0*2 or(kv==4 or e0==1)and-2 or 1
dx=rM and 10 or-3
elseif fw=='life'then
local j=f.known or 0
if j<5 and iJ>=tD[j+1]and(e0>0 or iJ>=25)then
local hu=al:get('life'..j+1)f.known=j+1
U.line=ck(hu[a.hash(f.n or 1,f.s or 1,40+j)%#hu+1],f)aM=9
elseif j>=5 then U.line=d(-2776);aM=4
else U.line=bK(al:get('bad').life,15,f,h);aM=j==0 and 1 or 2 end
dx=4
elseif fw=='advice'then U.line=Ey(f,h);dx=3
elseif e0==0 then U.line=bK(al:get('bad')[fw],xb[fw]+8,f,h);dx=-1
else
U.line=bK(al:get(fw),xb[fw],f,h,cH)if fw=='complain'then dx=6 end
end
E.fx({mood=bL and dx-4 or dx>0 and dx//2 or dx})if aM<0 then f.rel=Y(iJ+aM,0,100)elseif bL then f.rel=Y(iJ+N(1,(aM+ca-4)*a.Self.lean()//100),0,100)else U.note=d(-2777)end
if fw=='gossip'and e0>0 and U.other and a.rnd(8)==1 then
local D=U.other
D.rel=N(0,D.rel-3)U.said=a.F(d(-2778),zb(D))end
U.other=nil
if a.rnd(5)<=2 and f.askDay~=q.day then f.askDay=q.day;H_(f,h)end
return true
end
zOo[84]=function(f,g)local p=U.ask and al:get('ask'..U.ask)local i=p and p[2][g]if not i then return false end
local b,ar=a.st.hero,i[4]if ar and(ar.cash or 0)<0 and b.cash<-ar.cash*R then U.note=d(-226);return false end
local j,cH=i[2],tostring(oN(f))if i[5]and i[5]:find(cH,1,true)then j=j+3 end
if i[6]and i[6]:find(cH,1,true)then j=j-4 end
f.rel=Y(f.rel+j,0,100)if ar then uu(ar,f)end
U.said,U.note,U.ask=nil,nil,nil
U.line=ck(i[3],f)..' '..a.F(d(-2772),(j>0 and'+'or'')..j)
return true
end
zOo[85]=function(z,f,GQ)local W,av=X.run(X.by[z],nil,f)a.said=nil
U.said,U.note,U.ask=nil,nil,nil
if a.st.hero.dead then a.forget();s.home('dead');return end
U.line=W and GQ and G(al:get('lunch')[a.st.day%4+1])or av
if W and z=='stay'then a.save();a.said=av;s.home('hero')end
return W
end
zOo[86]=function(f)return{'img',142,function(t,h,m)local kv=vj(f)s.round(h-8,m,116,132)if a.Face then a.Face.who(t,h-5,m+7,1.1,f,kv==1 and 1 or kv==4 and 2 or nil)end
local bo,br=h+118,330
local ab=_.name(f)if s.width(ab,22)<=br then s.bold(bo,m-2,ab,22)else s.bold(bo,m,s.wrap(ab,18,br)[1],18)end
s.text(bo,m+28,hd.tier(f.rel),18)local j=f.rel..'/100's.text(bo+br-s.width(j,17),m+29,j,17)t:rect(bo,m+54,br,12)if f.rel>0 then s.fill(bo+2,m+56,(br-4)*Y(f.rel,0,100)//100,8)end
local aA=(f.kin==1 and d(-2779)or f.kin==2 and d(-2780)or G(al:get('trait')[oN(f)]))..a.F(d(-2781),f.age)
s.text(bo,m+72,s.wrap(aA,17,br)[1],17)s.text(bo,m+95,d(-2782)..G(al:get('mood')[kv]),17)s.text(bo,m+117,a.F(d(-2783),f.known or 0),16)end}end
zOo[87]=function(i)local F={}local ap=X.costOf(i,E.town(),0)
if X.start(i)>a.st.min then F[#F+1]=d(-791)..a.clock(X.start(i))end
if i.mins>0 then F[#F+1]=a.span(i.mins)end
if ap>0 then F[#F+1]=a.money(ap)end
return#F>0 and table.concat(F,' · ')or nil
end
zOo[88]=function(e)e[#e+1]={'b',d(-2785),function()U.mode=nil end};return e end
zOo[89]=function(f,i,gx,Q,cj)local A=kw()A.owed[#A.owed+1]=m7(f,{amt=gx,full=i.amt or gx,due=a.st.day+cj,town=f.town,k=Q})end
zOo[90]=function(aI,j)j=M(j,N(0,a.st.towns[aI].folk))if j>0 then a.pay({aI,'folk'},'hero',j,'loan')end
return j
end
end
do
local E,M,N,R,S,Y,a,aK,bE,d,d5,ed,uP=Sim.coldEnv[6174]()
zOo[91]=function(j)return a.rnd(100)<=Y(j,5,95)end
zOo[92]=function(i)local f=bE(i);if f then f.vq=a.st.day end end
zOo[93]=function(w)local c6,aB,c=ed()if not c6 then return 0 end
local j=M(N(2*R,aB*w//100),N(0,c[c6[2]]))if j>0 then a.pay(c6,'hero',j,'bonus')end
return j
end
zOo[94]=function(w)local c6,aB=ed()if not c6 then return 0 end
local j=M(S().cash,N(2*R,aB*w//100))if j>0 then a.pay('hero',c6,j,'fine')end
return j
end
zOo[95]=function(i)a.pay('hero','world',25*R,'scene')if d5(42+E.q(4)*8)then
a.pay('world','hero',160*R,'scene')return aK(d(-3588),i)..'\n'..uP({fame=5},i)
end
return d(-3589)end
end
Sim.ov=zOo error('',0)
