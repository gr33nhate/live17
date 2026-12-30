-- IDs are positions in 99_zincidents. Only the chosen row is read from the bank.
local S=Sim
local M,C,H,U,L=S.Incidents,S.Check,S.Hero,S.U,S.L
local labels={{'Повседневность','Daily life'},{'На работе','At work'},{'Семья','Family'},{'Среди людей','Community'},
  {'По ту сторону закона','Crime'},{'Городские дела','Public life'},{'Большие деньги','Wealth'},{'Трудные времена','Hard times'}}
local ends={60,140,190,240,270,295,325,350}
function M.category(id)
  for i,last in ipairs(ends) do if id<=last then return i end end
end
local function person(a)
  if a.uid then return S.Secret.find(a) end
end
local function child(a)
  local k=a.kid and S.st.fam and S.st.fam.kids[a.kid]
  if k and k.b==a.born then return k end
end
local function home(h)
  return h.home and h.home.town==h.town and S.Town.isOpen(H.town(),h.home.plot)
end
local function fee(id)
  if M.category(id)==7 then return S.px(500+(id%4)*150) end
  return 0
end
-- Returns true or the specific family member / neighbour involved. No dice or assignments on draw.
local HORSES={[31]=1,[33]=1,[101]=1,[188]=1,[249]=1,[252]=1,[261]=1,[317]=1}
-- a common budget, chores and rooms: only for two who live together
local HOME={[162]=1,[164]=1,[167]=1,[171]=1,[174]=1}
local NEEDJOB={[147]=1,[164]=1,[173]=1}
local FAR={[184]=1,[190]=1}                -- relatives who write from another town
local YOUNG={[141]=11,[157]=9}
local function fits(id,h,a)
  if HORSES[id] and S.year()>=1955 or NEEDJOB[id] and not h.job then return end
  if (id==30 or id==106) and not S.winter() then return end
  if id==24 and (S.month()<9 or S.month()>10) then return end
  if (id==43 or id==329 or id==139) and (S.month()<7 or S.month()>10) then return end
  if id==44 and S.winter() then return end
  if id<=30 then return home(h) end
  if id<=60 then return true end
  if id<=140 then
    local j=h.job
    if not j or j.town~=h.town or not S.Town.isOpen(H.town(),j.plot) then return end
    local field=id>=137 and 11 or 1+(id-61)//8
    if S.Career.field(j)~=field then return end
    if field==1 then return j.tier>=3 and h.edu>=2 end
    if field==3 then return j.tier>=2 and h.edu>=2 end
    return true
  end
  if id<=160 then
    for i,k in ipairs(S.st.fam and S.st.fam.kids or {}) do
      if not k.away and S.Family.age(k)>=7 and S.Family.age(k)<=(YOUNG[id] or 17) and (not a or child(a)==k) then return i end
    end
    return
  end
  if id<=220 then
    for _,p in ipairs(h.pp) do
      if (p.town==h.town)~=(FAR[id]~=nil) and (not a or a.uid and a.uid==p.uid) then
        if id<=175 and p.mate and (p.mate>=2 or not HOME[id]) or id>=176 and id<=190 and p.kin or
          id>=191 and not p.kin and not p.mate and p.rel>=20 and p.age>=18 then return p end
      end
    end
    return
  end
  if id<=255 then return true end
  if id<=270 then return S.Self.is('record') or S.Self.trail('crook')>0 or S.Rep.get('crime')>=8 or S.Self.class(h)<=2 end
  if id<=290 then return H.age()>=18 end
  if id<=295 then return h.mayor==h.town end
  if id<=325 then return S.Self.class(h)>=4 and h.cash>=fee(id) end
  if id<=340 then return S.Self.class(h)<=2 end
  return not h.home and S.Self.class(h)<=2
end
M.fits=fits
local function state(h)
  if not h.inc then h.inc={seen={},wait={},last={}} end
  return h.inc
end
local spacing={56,42,35,56,112,84,84,35}
local function candidate(g,h,v,day)
  -- one met before returns after twenty years, and two such a year at most: the deck must not go round in a circle
  local again=day-(v.rep or 0)>=168
  local start=(ends[g-1] or 0)+1
  local count=ends[g]-start+1
  local offset=S.hash(S.st.seed,day,g,33)%count
  -- 17 is coprime with every category size. Ineligible runs do not favour the next row.
  for n=0,count-1 do
    local id=start+(offset+17*n)%count
    if n==0 and g==6 and h.mayor==h.town and offset%2==0 then
      local office=291+offset%5
      if not v.seen[office] or again and day-v.seen[office]>=6720 then return office end
    end
    local last=v.seen[id]
    if (not last or again and day-last>=6720) and fits(id,h) and (#v.wait<8 or not M.deck:get(id)[5]) then return id end
  end
end
-- Choose the most overdue eligible group. Work and family catch up after a change of circumstances.
function M.pick(h,day)
  local v=state(h)
  local best,top=nil,0
  for g,days in ipairs(spacing) do
    local age=day-(v.last[g] or (h.day0-days))
    if age>=days then
      local score=math.min(300,age*100//days)+S.hash(S.st.seed,day,g)%80
      if g==3 and (h.stress or 0)>50 or g==5 and S.Self.trail('crook')>=3 or g==6 and h.mayor then score=score+60 end
      if score>top then
        local id=candidate(g,h,v,day)
        if id then best,top=id,score end
      end
    end
  end
  return best
end
function M.offer(id)
  local h,st=S.st.hero,S.st
  if not id or id<1 or id>M.deck.n or h.dead or h.army or h.jail or st.way or S.Scene.waiting()>0 then return end
  local target=fits(id,h)
  if not target then return end
  local v=state(h)
  if #v.wait>=8 and M.deck:get(id)[5] then return end
  local a={id=id,town=h.town}
  if type(target)=='table' then a.uid=S.Memory.id(target)
  elseif id>=141 and id<=160 then a.kid,a.born=target,st.fam.kids[target].b end
  if not S.Scene.push('incident',a) then return end
  if v.seen[id] then v.rep=st.day end
  v.seen[id],v.last[M.category(id)]=st.day,st.day
  return true
end

local stat={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,
  mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local deeds={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}
local function check(a,e)
  local g=M.category(a.id)
  local sk,k=e[1],child(a)
  return {s={stat[sk],g==2 and 10 or 6},sk=sk,p=person(a) or (k and {rel=k.bond}),
    history=e[2]=='dirty' and 'crook' or deeds[g],g=S.Rep.NAME[e[2]] and e[2] or nil,
    dom=sk=='med' and 'med' or g==2 and 'work' or g==5 and 'danger' or 'social',d=(g==7 and 12 or g==5 and 8 or 0)-S.Pulse.edge(g),
    body=(sk=='build' or sk=='eng' or sk=='fight') and 'arms' or nil}
end
local function unable(a)
  local h=S.st.hero
  if h.cash<fee(a.id) then return L('Не хватает наличных.','Not enough cash.') end
  if h.town~=a.town or not fits(a.id,h,a) then return L('Обстоятельства изменились.','Circumstances changed.') end
  if h.energy<6 then return L('Нужно 6 сил.','Needs 6 energy.') end
end
local function relate(a,n)
  local p,k=person(a),child(a)
  if p then p.rel=S.clamp(p.rel+n,0,100)
  elseif k then k.bond=S.clamp(k.bond+n,0,100) end
  return (p or k) and L('Близость +','Closeness +')..n or nil
end
local function effect(a,key,delayed)
  local h=S.st.hero
  local fx={}
  local size=delayed and 2 or 1
  local label
  if S.Rep.NAME[key] then
    local old=S.Rep.get(key)
    S.Rep.add(key,3*size,true)
    label={S.Rep.NAME[key],' +'..(S.Rep.get(key)-old)}
  elseif key=='earn' then fx.cash=S.px((M.category(a.id)==7 and 650 or 60)*size); fx.from='biz'
  elseif key=='dirty' then
    fx.cash=S.px(200); fx.mark='crook'
    S.Secret.add('deal',a.town)
    S.Rep.add('crime',3,true)
    label=L('Новая тайна','New secret')
  elseif key=='risk' then S.Rep.add('police',-8,true); fx.stress=6; label={S.Rep.NAME.police,' -8'}
  elseif key=='shame' then fx.fame=-6
  elseif key=='debt' then fx.cash=-S.px(120); fx.stress=3
  elseif key=='meal' then fx.stock=2*size
  elseif key=='skill' then fx.skill=size
  elseif key=='repair' then fx.cond=1; fx.clean=5
  elseif key=='joy' then fx.mood=6*size
  elseif key=='health' then fx.health=3*size
  elseif key=='rest' then fx.stress=-4*size; fx.energy=5
  elseif key=='clean' then fx.clean=12*size
  elseif key=='rec' then fx.rec=true
  elseif key=='fame' then fx.fame=2*size
  elseif key=='bond' then relate(a,5*size); fx.mood=4; label={{'Близость','Closeness'},' +'..5*size}
  else error('incident effect '..key) end
  if delayed and key=='repair' and (not h.home or h.home.town~=a.town) then fx.cond=nil end
  local parts=S.Self.apply(fx,{unit=1,town=S.st.towns[a.town]})
  if label then parts[#parts+1]=label end
  if delayed then return parts end
  if #parts==0 then return L('Без изменений','No change') end
  return S.Self.words(parts)
end
local function act(a)
  local no=unable(a)
  if no then return no end
  local e,h=M.deck:get(a.id),S.st.hero
  local v=state(h)
  local n=fee(a.id)
  local roll=check(a,e)
  if n>0 then S.pay('hero',{a.town,'biz'},n,'scene') end
  local r,odds,parts=C.roll(roll,'incident'..a.id)
  H.fx({energy=-6})
  local result
  if r<0 then
    result=S.Self.words(S.Self.apply({stress=r==-2 and 5 or 2}))
    if e[2]=='dirty' then
      S.Rep.add('police',-5,true); S.Self.mark('crook')
      result=result..L(' · Полиция -5',' · Police -5')
    end
  else
    result=effect(a,e[2])
    local near=e[2]~='bond' and relate(a,2)
    if near then result=result..' · '..near end
    local p=person(a)
    local last=p and S.Memory.last(p)
    if p and a.uid and (not last or last.k~='assisted') then S.Memory.remember(p,'assisted') end
    if r==0 then S.Mind.change(h,3); result=result..L(' · стресс +3',' · stress +3') elseif r==2 then C.learn(e[1],2,'teacher') end
    if e[5] then
      v.wait[#v.wait+1]={id=a.id,town=a.town,uid=a.uid,kid=a.kid,born=a.born,due=S.st.day+7*e[5]}
      result=result..'\n'..S.F(L('Продолжение через {1} нед.','Follow-up in {1} weeks.'),e[5])
    end
  end
  return S.T(M.out:get(a.id)[r<0 and 2 or 1])..'\n'..result..'\n'..C.say(r,odds,parts)
end
-- The second way out: no dice, no cost, a small gain. Its words stand next to the outcomes (99_zoutcomes).
local function gain(a)
  local g=M.category(a.id)
  if g==3 or g==4 then return relate(a,2) or S.Self.words(S.Self.apply({mood=2}))
  elseif g==5 then
    S.Rep.add('crime',-3,true); S.Self.mark('honest')
    return effect(a,'police')
  elseif g==6 then return effect(a,'press')
  elseif g==7 then C.learn('money',1); return effect(a,'rest')
  elseif g==8 then S.Self.mark('modest'); return S.Self.words(S.Self.apply({stock=1}))
  elseif g==2 then S.Mind.change(S.st.hero,-2); return L('Стресс -2','Stress -2') end
  return S.Self.words(S.Self.apply({mood=2,trust=1}))
end
local function other(a) return S.T(M.out:get(a.id)[4])..'\n'..gain(a) end
S.Scene.def('incident',{
  t=function(a) return S.T(labels[M.category(a.id)]) end,
  who=person,
  x=function(a)
    local e=M.deck:get(a.id)
    local k=child(a)
    return (k and S.Family.kidName(k)..' · ' or '')..S.T(e[3])..'\n'..S.T(C.SK[C.SKBY[e[1]]][2])..' · '..C.word(C.odds(check(a,e)))
  end,
  o={{function(a)
    local price=fee(a.id)
    return S.T(M.deck:get(a.id)[4])..L(' · 6 сил',' · 6 energy')..(price>0 and ' · '..S.money(price) or '')
  end,act,can=unable},
  {function(a) return S.T(M.out:get(a.id)[3]) end,other,can=function(a)
    if a.town~=S.st.hero.town or not fits(a.id,S.st.hero,a) then return L('Срок прошёл.','Too late.') end
  end},
  {{'Не вмешиваться','Stay out of it'},function() end}}})
function M.resolve()
  local h,day=S.st.hero,S.st.day
  if not h.inc or h.dead then return end
  local wait=h.inc.wait
  for i=#wait,1,-1 do
    local a=wait[i]
    if day>=a.due then
      table.remove(wait,i)
      if (not a.uid or person(a)) and (not a.kid or child(a)) then
        local e=M.deck:get(a.id)
        local changes=effect(a,e[7],true)
        S.Press.tell('life',0,{e[3],e[6]},changes)
        C.cnt('followed')
      end
    end
  end
end
local pace={{'Редко','Quiet'},{'Обычно','Normal'},{'Часто','Frequent'}}
function M.tick()
  local st,h=S.st,S.st.hero
  if not h or h.dead then return end
  M.resolve()
  if h.army or h.jail or st.way or h.health<25 or h.ill and h.ill.sev==2 or S.Scene.waiting()>0
    or st.story and st.story.pend and not st.story.off or st.day-h.day0<10 then return end
  local v=state(h)
  if st.day<(v.next or 0) or st.days and st.day-(st.days.last or -10)<3 then return end
  local id=M.pick(h,st.day)
  if M.offer(id) then
    v.day=st.day
    v.next=st.day+({36,19,8})[st.detail or 2]+S.hash(st.seed,st.day,id)%5
  else v.next=st.day+14 end
end
S.on('night',M.tick)
local menu=U.screens.menu
U.screens.menu=function()
  local b,st=menu(),S.st
  if st and st.hero and not st.hero.dead then
    table.insert(b,4,{'b',L('Частота ситуаций','Event frequency'),function()
      st.detail=(st.detail or 2)%3+1; S.save(); U.redraw()
    end,S.T(pace[st.detail or 2])})
  end
  return b
end
