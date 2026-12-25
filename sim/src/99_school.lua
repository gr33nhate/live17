-- Instruction lives on the relationship. No duplicate people or timers for departed NPCs.
local S=Sim
local U,L,A,P,C,T=S.U,S.L,S.A,S.People,S.Check,S.Town
local M={}
S.School=M
local function localPerson(h,p)
  if p and p.town==h.town then for _,q in ipairs(h.pp) do if p==q then return true end end end
end
-- a person who taught the hero in a story keeps the craft itself: p.trade, a number in the list of crafts (82_body)
local SKILL={[7]='eng',[20]='cook'}
local function field(p)
  if p.trade then return SKILL[p.trade] end
  local t=S.st.towns[p.town]
  if not p.work or p.work<=0 or not T.isOpen(t,p.work) then return end
  local k=T.at(t,p.work).id
  for _,e in ipairs(C.SK) do
    if (' '..e[3]..' '):find(' '..k..' ',1,true) then return e[1] end
  end
  return 'lead'
end
-- He becomes the mentor at once: the story was the lessons
function M.tutor(p,craft,pts)
  p.trade=craft
  S.st.hero.mentor=S.Memory.id(p); S.Memory.remember(p,'guide')
  S.Body.gain(craft,pts)
  S.news({'{1} учит вас ремеслу: {2}.','{1} is teaching you a craft: {2}.'},0,P.full(p),S.Body.craftPair(craft))
  S.note(S.F(L('{1} теперь ваш наставник. Ремесло: {2}. Где найти: Герой, Персонаж, Наставники.','{1} is your mentor now. Craft: {2}. To find: Hero, Character, Mentors.'),P.name(p),S.Body.craftName(craft)))
end
function M.lesson(h,p)
  if p.trade then S.Body.gain(p.trade,120) end
  local sk=field(p)
  if not sk or p.course then return end
  p.lessons=(p.lessons or 0)+1
  if p.lessons==3 then
    h.mentor=S.Memory.id(p); S.Memory.remember(p,'guide')
    S.news({'Три занятия вместе. {1} теперь ваш наставник.','After three lessons, {1} has become your mentor.'},0,P.full(p))
  end
  if p.uid and h.mentor==p.uid then C.learn(sk,2,'teacher') end
end
local function skill(h)
  local e=S.Career.spec(h)
  if e then return e[2] end
  local best
  for _,s in ipairs(C.SK) do if not best or C.sk(s[1])>C.sk(best) then best=s[1] end end
  if h.job and C.sk(best)<20 then return field({town=h.job.town,work=h.job.plot}) or best end
  return best
end
local function student(h)
  return h.pupil and S.Secret.find({uid=h.pupil})
end
local function ready(h,p)
  if not localPerson(h,p) or p.age<16 or p.mate or p.kin then return L('Нужен взрослый знакомый из города.','Needs a local adult acquaintance.') end
  if p.uid and h.mentor==p.uid then return L('Это ваш наставник.','This is your mentor.') end
  if p.grad then return L('Обучение завершено.','Training complete.') end
  local q=student(h)
  if q and q~=p then return L('Сначала закончите другой курс.','Finish the current course first.') end
  if p.rel<20 then return L('Нужны отношения от 20.','Needs a relationship of 20.') end
  if not p.course and C.sk(skill(h))<20 and h.skill<35 then return L('Нужен навык от 20 или умение от 35.','Needs a skill of 20 or trade of 35.') end
  if (h.teachNext or 0)>S.st.day then return L('Одно занятие в неделю.','One session a week.') end
end
A.register('trainPupil','people',{'Обучать ремеслу','Train an apprentice'},{mins=90,tire=10,
  test=function(h,t,i,p) return ready(h,p) end,
  run=function(h,t,i,p)
    h.pupil=S.Memory.id(p); h.teachNext=S.st.day+7
    local a=p.course or {n=0,sk=skill(h)}
    p.course=a; a.n=a.n+1
    C.learn('teach',2)
    p.rel=math.min(100,p.rel+3)
    if a.n==5 then
      p.grad={sk=a.sk,level=math.max(10,math.max(C.sk(a.sk),h.skill)//2),due=S.st.day+84}
      p.course=nil; h.pupil=nil; C.cnt('taught'); S.Memory.remember(p,'taught')
      return L('Ученик получил профессию. Через три месяца узнаете, как идут дела.','Apprenticeship complete. Expect news in three months.')
    end
    return S.T(C.SK[C.SKBY[a.sk]][2])..' · '..a.n..'/5'
  end})
local function graduate(a)
  local p=S.Secret.find({uid=a.uid})
  if p and p.grad and not p.grad.result then return p end
end
local function settle(a,n)
  local p=graduate(a)
  if not p then return L('Связь прервалась.','Contact was lost.') end
  local g=p.grad
  local r,odds,parts
  if n==1 then r,odds,parts=C.roll({s={11,5},sk='talk',p=p,dom='work',d=(p.rs and p.rs.rs or 0)//2},'pupil'..a.uid) end
  if n==1 and r>=0 then
    g.result=1
    S.Memory.remember(p,'partners'); S.Rep.add('biz',5,true)
    return L('Теперь вы партнёры. В этом городе ученик поможет в работе.','Now partners. Your pupil helps with local work.')..'\n'..C.say(r,odds,parts)
  elseif n==2 then
    g.result=2
    C.learn(g.sk,6,'teacher'); S.Self.mark('modest'); p.rel=math.min(100,p.rel+8)
    return L('Теперь вы учитесь друг у друга.','Now you learn from one another.')
  end
  g.result=3; S.Memory.remember(p,'wronged')
  p.rel=math.max(0,p.rel-15)
  return L('Вы стали конкурентами. Повышение в этом городе дастся труднее.','You are competitors. Local promotions are harder.')..(n==1 and '\n'..C.say(r,odds,parts) or '')
end
S.Scene.def('graduate',{t={'Ученик возвращается','The apprentice returns'},who=graduate,
  x=function(a)
    local p=graduate(a)
    if not p then return L('Ученик больше не на связи.','You lost contact.') end
    local g=p.grad
    return S.T(C.SK[C.SKBY[g.sk]][2])..' · '..g.level..'. '..(g.level>C.sk(g.sk) and
      L('Ваш ученик превзошёл вас и собирает заказы.','Your pupil has surpassed you and is taking orders.') or
      L('Ученик получил первый самостоятельный заказ.','Your pupil has an independent commission.'))
  end,
  o={{{'Предложить партнёрство','Propose a partnership'},function(a) return settle(a,1) end},
    {{'Обменяться опытом','Share expertise'},function(a) return settle(a,2) end},
    {{'Перебить заказ','Undercut the bid'},function(a) return settle(a,3) end}}})
function M.tick()
  local st,h=S.st,S.st.hero
  if h.dead or h.army or h.jail or st.way or S.Scene.waiting()>0 then return end
  for _,p in ipairs(h.pp) do
    local g=p.grad
    if g and not g.result and p.town==h.town and st.day>=g.due then
      if not g.exam then
        g.level=math.min(100,g.level+5+S.hash(st.seed,g.due,p.uid)%24+C.sk('teach')//6)
        g.exam=true
      end
      S.Scene.push('graduate',{uid=p.uid}); return
    end
  end
end
S.on('week',M.tick)
function M.support(h)
  local n=0
  for _,p in ipairs(h.pp) do
    if p.town==h.town and p.grad then
      if p.grad.result==1 then n=n+5 elseif p.grad.result==3 and (p.rs and p.rs.rs or 0)>0 then n=n-5 end
    end
  end
  return S.clamp(n,-10,10)
end
-- what he teaches, how far the hero has come and where to find him
function M.what(p)
  return S.F(L('Учит: {1}. Ваш уровень {2}. Живёт: {3}.','Teaches: {1}. Your level: {2}. Lives in {3}.'),S.Body.craftName(p.trade),S.Body.craft(p.trade),T.name(S.st.towns[p.town]))
end
local outcomes={{'Партнёр','Partner'},{'Коллега','Fellow professional'},{'Конкурент','Competitor'}}
function M.rows(b,h)
  local mentor=h.mentor and S.Secret.find({uid=h.mentor})
  if mentor then b[#b+1]={'b',P.name(mentor),function() U.go('person',mentor) end,L('Наставник','Mentor')} end
  if mentor and mentor.trade then b[#b+1]={'s',M.what(mentor)} end
  for _,p in ipairs(h.pp) do
    if p.trade and p~=mentor then
      b[#b+1]={'b',P.name(p),function() U.go('person',p) end,L('Учит вас','Teaches you')}
      b[#b+1]={'s',M.what(p)}
    end
  end
  local q=student(h)
  if q then
    b[#b+1]={'b',P.name(q),function() U.go('person',q) end,L('Ученик','Apprentice')..' · '..q.course.n..'/5'}
    b[#b+1]={'b',L('Прекратить обучение','End apprenticeship'),function()
      U.ask(L('Закончить досрочно?','End early?'),P.name(q),L('Прекратить','End'),function()
        if student(h)==q then q.course=nil; h.pupil=nil; S.Memory.remember(q,'refuse') end
      end)
    end}
  end
  for _,p in ipairs(h.pp) do
    if p.grad then b[#b+1]={'b',P.name(p),function() U.go('person',p) end,
      p.grad.result and S.T(outcomes[p.grad.result]) or L('Выпускник','Graduate')} end
  end
end
U.screens.schoolmates=function()
  local b={{'h',L('Наставники и ученики','Mentors and pupils')},
    {'t',L('Три урока у одного специалиста дают наставника. На странице знакомого можно взять ученика. Курс длится пять занятий.',
      'Take three lessons from a professional to gain a mentor. Train a contact in five weekly sessions from their page.')}}
  M.rows(b,S.st.hero)
  return b
end
U.personMore[#U.personMore+1]=function(b,p)
  local h=S.st.hero
  if p.trade then b[#b+1]={'s',M.what(p)} end
  if p.uid and h.mentor==p.uid then b[#b+1]={'s',L('Ваш наставник','Your mentor')}
  elseif p.grad then b[#b+1]={'r',S.T(C.SK[C.SKBY[p.grad.sk]][2]),tostring(p.grad.level)}
  elseif not (p.kin or p.mate) and p.age>=16 then
    b[#b+1]=U.action('trainPupil',nil,p,nil,p.course and p.course.n..'/5' or nil)
  end
end
