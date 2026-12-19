-- A person remembers the last consequential encounter and can act on it once, even after a move.
local S=Sim
local U,L,P,A,T=S.U,S.L,S.People,S.A,S.Town
local M={}
S.Memory=M
local labels={help={'Помощь в беде','Help in hard times'},loan={'Помощь деньгами','Financial help'},
  paid={'Долг возвращён','Loan repaid'},refuse={'Отказ в помощи','Help refused'},doctor={'Лечение','Treatment'}}
function M.remember(p,kind)
  p.memory={kind=kind,day=S.st.day}
end
local function known(h,p)
  for _,q in ipairs(h.pp) do if p==q then return true end end
end
A.register('help_friend','people',{'Помочь деньгами','Offer financial help'},{
  mins=30, test=function(h,t,i,p)
    if not known(h,p) or p.town~=t.id then return L('Нужно встретиться лично.','Meet in person first.') end
    if (p.helpDay or -336)+336>S.st.day then return L('Уже помогали в этом году.','Already helped this year.') end
    if h.cash<200 then return L('Нужно $2.','You need $2.') end
  end,
  run=function(h,t,i,p)
    S.pay('hero',{t.id,'folk'},200,'gift')
    p.rel,p.last,p.helpDay=math.min(100,p.rel+12),S.st.day,S.st.day
    M.remember(p,'help')
    S.Self.deed('generous')
    return P.name(p)..L(' запомнит вашу помощь.',' will remember your help.')
  end})
function M.week()
  local st,h=S.st,S.st.hero
  for _,p in ipairs(h.pp) do
    local m=p.memory
    if m and not m.used and st.day-m.day>=28 then
      if m.kind=='refuse' then
        if p.rel>=50 then m.used=true; p.rel=math.min(100,p.rel+5)
        elseif not m.cold then m.cold=true; p.rel=math.max(0,p.rel-8) end
      elseif not h.job and not h.hasRec and not h.mayor and not h.jail and not h.army and p.work>0
        and p.rel>=10 and T.isOpen(st.towns[p.town],p.work) then
        h.hasRec,m.used=true,true
        p.rel=math.min(100,p.rel+6)
        S.Press.note('life',{'{1} помнит помощь вашей семьи в {2} году. Из города {3} пришла рекомендация на работу.',
          '{1} remembers your family’s help in {2}. A job reference arrived from {3}.'},
          0,P.name(p),st.y0+m.day//336,T.pair(st.towns[p.town]))
      end
    end
  end
end
S.on('week',M.week)
U.personMore[#U.personMore+1]=function(b,p)
  local m=p.memory
  if m then
    b[#b+1]={'t',L('В памяти ·','Remembered ·') .. ' '..(S.st.y0+m.day//336)..' · '..S.T(labels[m.kind])}
    if m.family then b[#b+1]={'s',L('Знаком с вашей семьёй.','Knew your family.')} end
    if m.kind=='refuse' then
      b[#b+1]={'s',m.used and L('Обида прошла.','Grudge settled.') or L('Восстановите близость до 50, чтобы помириться.','Reach 50 closeness to reconcile.')}
    elseif m.used then b[#b+1]={'s',L('Помог с рекомендацией.','Sent a job reference.')} end
  end
  if p.town==S.st.hero.town then b[#b+1]=U.action('help_friend',nil,p,nil,L('$2 · 30 мин','$2 · 30 min')) end
end
