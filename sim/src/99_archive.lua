-- A family can keep one of each keepsake. Store indices and dates, never references into text banks or NPCs.
local S=Sim
local L,U,A,H,P,C=S.L,S.U,S.A,S.Hero,S.People,S.Check
local M={}
S.Archive=M
local names={{'Первые инструменты','First tools'},{'Отцовские часы','Father’s watch'},{'Обручальное кольцо','Wedding ring'},
  {'Награда за службу','Service medal'},{'Фото старого друга','A friend’s portrait'},{'Билет из первого путешествия','First travel ticket'}}
local value={75,350,270,180,20,10}
local state={{'В семье','In the family'},{'Продано','Sold'},{'Подарено','Given away'},{'Утеряно','Lost'}}
function M.keep(id,p)
  local h=S.st.hero
  h.keeps=h.keeps or {}
  if h.keeps[id] then return end
  h.keeps[id]={day=S.st.day,town=h.town,status=1,gen=0,who=p and {n=p.n,s=p.s,f=p.f,name=p.name} or nil}
  S.news({'Теперь у вас есть памятная вещь. {1}.','A new keepsake. {1}.'},0,names[id])
end
function M.inherit(old,h)
  h.books=old.books
  for i,r in pairs(old.keeps or {}) do
    if r.status==1 then
      h.keeps=h.keeps or {}
      h.keeps[i]={day=r.day,town=r.town,status=1,gen=r.gen+1,who=r.who}
    end
  end
end
local function available(h,id)
  local r=h.keeps and h.keeps[id]
  return r and r.status==1 and r
end
local function person(h,p)
  for _,q in ipairs(h.pp) do if p==q and p.town==h.town then return true end end
end
local function price(i) return S.px(value[i]) end
A.register('souvenir','archive',{'Памятная вещь','Keepsake'},{mins=20,
  test=function(h,t,i,x)
    if not x or not available(h,x.id) then return L('Вещи уже нет.','No longer available.') end
    if x.to then
      if not person(h,x.to) then return L('Человек не рядом.','They are not here.') end
    elseif t.biz<price(x.id) then return L('Нет покупателя.','No buyer.') end
  end,
  run=function(h,t,i,x)
    local r=available(h,x.id)
    if x.to then
      r.status=3
      S.Memory.remember(x.to,'help')
      x.to.rel=math.min(100,x.to.rel+12); S.Self.mark('generous')
      return L('Ваш подарок сохранят.','Your gift will be treasured.')
    end
    r.status=2
    S.pay({t.id,'biz'},'hero',price(x.id),'sale')
    S.Mind.change(h,5)
    return S.T(names[x.id])..' +'..S.money(price(x.id))
  end})
local function confirm(i,p)
  local x={id=i,to=p}
  local label=p and L('Подарить','Give') or L('Продать','Sell')
  return {'b',p and P.name(p) or label,function()
    U.ask(label..'?',S.T(names[i])..' · '..(p and P.name(p) or S.money(price(i))),label,function()
      local _,msg=A.run(A.by.souvenir,nil,x)
      return msg
    end)
  end,not p and S.money(price(i)) or nil,A.can(A.by.souvenir,nil,x)}
end
U.screens.keeps=function()
  local h=S.st.hero
  local b={{'h',L('Памятные вещи','Keepsakes')},{'s',L('Всё, что останется в семье, перейдёт наследнику.','Items kept in the family pass to your heir.')}}
  if not h.keeps then b[#b+1]={'t',L('Первая смена, свадьба или путешествие оставят воспоминание.','A first shift, wedding or journey will leave a memento.')} end
  for i,label in ipairs(names) do
    local r=h.keeps and h.keeps[i]
    if r then
      b[#b+1]={'b',S.T(label),function() U.go('keepsake',i) end,S.T(state[r.status])}
      b[#b+1]={'s',S.st.y0+r.day//336 ..' · '..S.Town.name(S.st.towns[r.town])}
    end
  end
  return b
end
U.screens.keepsake=function(i)
  local h=S.st.hero
  local r=h.keeps and h.keeps[i]
  if not r then return U.screens.keeps() end
  local b={{'h',S.T(names[i])},{'r',S.Town.name(S.st.towns[r.town]),tostring(S.st.y0+r.day//336)},
    {'r',S.T(state[r.status]),S.F(L('Наследований {1}','Passed down {1} times'),r.gen)}}
  if r.who then b[#b+1]={'t',P.name(r.who)} end
  if available(h,i) then
    b[#b+1]=confirm(i)
    b[#b+1]={'s',L('Подарить знакомому','Give to a friend')}
    for _,p in ipairs(h.pp) do if p.town==h.town then b[#b+1]=confirm(i,p) end end
  end
  return b
end
-- Valuables at risk on the street. No automatic confiscation.
S.Scene.def('bundle',{t={'Уходящий поезд','The departing train'},
  x=function(a) return S.F(L('На скамье осталась вещь. {1}. Чтобы вернуться за ней, придётся пропустить поезд с дешёвыми билетами.',
    'You left something on a bench. {1}. Going back means missing the last cheap train.'),S.T(names[a.i])) end,
  o={{{'Вернуться пешком','Walk back'},function()
    H.fx({energy=-20}); return L('Вы сохранили вещь, но устали.','You kept it, but the walk took its toll.')
  end,can=function() if S.st.hero.energy<20 then return L('Нужно 20 сил.','Needs 20 energy.') end end},
  {{'Попросить о помощи','Ask for help'},function(a)
    local p=S.Secret.find({uid=a.uid})
    if p then p.rel=math.max(0,p.rel-4) end
    return L('Знакомый успел к отправлению. Вы у него в долгу.','Your friend made it in time. You owe them a favour.')
  end,can=function(a)
    local p=a.uid and S.Secret.find({uid=a.uid})
    if not p or p.town~=S.st.hero.town or p.rel<40 then return L('Нужен друг в городе.','Needs a local friend.') end
  end},
  {{'Оставить','Leave it'},function(a)
    local r=available(S.st.hero,a.i)
    if r then r.status=4; S.Mind.change(S.st.hero,6) end
    return L('Вещь осталась на скамье.','The keepsake stayed behind.')
  end}}})
-- Book IDs 48..55 come from the existing shop. Moving a volume consumes one physical copy.
local topics={'speech','talk','money','med','law','cook','eng','surv'}
local function topic(i) return topics[i-47] end
local function shelf(h) return h.home and h.home.town==h.town and S.Town.isOpen(H.town(),h.home.plot) end
A.register('shelve','archive',{'На полку','Shelve'},{home=true,mins=10,
  test=function(h,t,i,n)
    if not n or not topic(n) or not S.Things.has(n) or h.books and h.books[n] then return L('Нужен экземпляр из магазина.','You need a copy from the shop.') end
  end,run=function(h,t,i,n)
    S.Things.take(n); h.books=h.books or {}; h.books[n]=true
    return S.Things.name(n)..L(' теперь дома.',' is now at home.')
  end})
A.register('studybook','archive',{'Читать дома','Read at home'},{home=true,mins=90,tire=6,once=true,
  test=function(h,t,i,n)
    if not n or not topic(n) or not (h.books and h.books[n]) then return L('Нет на полке.','Not on your shelf.') end
  end,run=function(h,t,i,n)
    local sk=topic(n)
    local inc=C.learn(sk,3,'book')
    h.reading=h.reading or {}; h.reading[n]=(h.reading[n] or 0)+1
    S.Mind.change(h,-4)
    return S.T(C.SK[C.SKBY[sk]][2])..' +'..inc..L(' · стресс -4',' · stress -4')
  end})
local function knows(h,n) return (h.reading and h.reading[n] or 0)>=3 end
A.register('booktalk','archive',{'Обсудить книгу','Discuss a book'},{mins=45,tire=3,once=true,
  test=function(h,t,i,x)
    if not x or not knows(h,x.id) or not person(h,x.p) then return L('Сначала прочтите книгу.','Read the book first.') end
    if (x.p.discuss or 0)>S.st.day then return L('Вернитесь через неделю.','Try again next week.') end
  end,run=function(h,t,i,x)
    local p,sk=x.p,topic(x.id)
    local r,n,parts=C.roll({s={4,5},sk=sk,p=p,dom='social'},'book'..x.id)
    p.discuss=S.st.day+7
    if r>=0 then
      p.rel=math.min(100,p.rel+6); S.Memory.remember(p,'studyGroup'); C.learn(sk,3,'teacher')
    else S.Mind.change(h,2) end
    return C.say(r,n,parts)
  end})
U.screens.shelf=function()
  local h=S.st.hero
  local b={{'h',L('Домашняя библиотека','Home library')},{'s',L('Книги из сумки можно оставить дома для всей семьи. Три чтения открывают обсуждение со знакомыми.',
    'Move books from your bag to the family shelf. After three readings you can discuss a book with friends.')}}
  if not shelf(h) then b[#b+1]={'note',L('Для чтения вернитесь домой.','Return home to read.')} end
  local any=false
  for n=48,55 do
    local sk=topic(n)
    if h.books and h.books[n] then
      any=true
      b[#b+1]=U.action('studybook',nil,n,S.Things.name(n),S.T(C.SK[C.SKBY[sk]][2])..' · '..(h.reading and h.reading[n] or 0))
    elseif S.Things.has(n) then
      any=true; b[#b+1]=U.action('shelve',nil,n,S.Things.name(n),L('На полку','Shelve'))
    end
  end
  if not any then b[#b+1]={'t',L('Пока пусто. Книги продают в магазинах.','Empty for now. Shops sell books.')} end
  b[#b+1]={'b',L('Магазины','Shops'),U.link('shop')}
  return b
end
U.personMore[#U.personMore+1]=function(b,p)
  local h=S.st.hero
  if not h.reading or p.town~=h.town then return end
  for n=48,55 do
    if knows(h,n) then b[#b+1]=U.action('booktalk',nil,{id=n,p=p},S.Things.name(n),L('Обсудить','Discuss')) end
  end
end
function M.rows(b)
  b[#b+1]={'g',{L('Памятные вещи','Keepsakes'),U.link('keeps')},{L('Библиотека','Library'),U.link('shelf')}}
end
S.on('week',function()
  local st,h=S.st,S.st.hero
  if h.dead or h.jail or h.army or st.way then return end
  if st.mil and st.mil.vet and (st.mil.vet.m or 0)>0 then M.keep(4) end
  if st.day%28~=0 or not h.keeps or h.home or S.Scene.waiting()>0 or not S.Town.rail(H.town()) then return end
  if S.hash(st.seed,st.day,94)%12~=0 then return end
  for i=1,#names do
    if available(h,i) then
      local a={i=i}
      for _,p in ipairs(h.pp) do if p.rel>=40 and p.town==h.town then a.uid=S.Memory.id(p); break end end
      S.Scene.push('bundle',a); break
    end
  end
end)
