-- Child index is stable in the family tree. A partner is identified by person ID.
local S=Sim
local U,L,F=S.U,S.L,S.Family
local M={}
S.Household=M
local styles={
  {{'Строгость','Strict'},2,-3,2,{'Умение и стойкость, связь слабее','Skill and stamina, weaker bond'}},
  {{'Забота','Caring'},5,6,0,{'Обаяние и близость, стресс +','Charm and bond, more stress'}},
  {{'Свобода','Freedom'},3,2,1,{'Ловкость и умение','Dexterity and skill'}},
  {{'Высокие требования','Demanding'},4,-5,3,{'Ум и умение, связь слабее','Wits and skill, weaker bond'}},
  {{'Невмешательство','Hands off'},1,-6,0,{'Сила +, стресс и связь -','Strength +, stress and bond -'}}}
function M.style(k)
  return k.style and S.T(styles[k.style][1]) or L('Обычное','Default')
end
function M.grow(k)
  local e=styles[k.style]
  if not e or k.away or F.age(k)>=18 or (k.review or 0)>S.st.day then return end
  k.review=S.st.day+336
  k.bond=S.clamp(k.bond+e[3],0,100)
  k.lv=math.min(60,(k.lv or 5)+e[4])
  if F.age(k)>=4 then F.lift(k,e[2]) end
  S.Mind.change(S.st.hero,k.style==2 and 6 or k.style==5 and -6 or 0)
end
S.on('week',function()
  local st=S.st
  if st.fam and not st.hero.dead then for _,k in ipairs(st.fam.kids) do M.grow(k) end end
end)
U.screens.parenting=function(i)
  local k=S.st.fam and S.st.fam.kids[i]
  local b={{'h',L('Воспитание','Parenting')}}
  if not k or k.away or F.age(k)>=18 then return b end
  b[#b+1]={'r',F.kidName(k),M.style(k)}
  b[#b+1]={'s',L('Результат после года в одном стиле. Смена стиля начинает год заново.','Results after a year in one style. Changing it restarts the year.')}
  if k.review then b[#b+1]={'r',L('Осталось недель','Weeks left'),tostring(math.max(0,(k.review-S.st.day+6)//7))} end
  for n,e in ipairs(styles) do
    b[#b+1]={'b',S.T(e[1]),function()
      if k.style~=n then k.style,k.review=n,S.st.day+336 end
      S.save(); U.back()
    end,S.T(e[5])}
  end
  b[#b+1]={'b',L('Обычное воспитание','Default parenting'),function() k.style,k.review=nil,nil; S.save(); U.back() end}
  return b
end
local function weight(w,i,q)
  if not w then return 0 end
  if i=='sp' and (not q or not q.uid or q.uid~=w.partner) then return 0 end
  return w[i] or 0
end
function M.share(i)
  local w,q=S.st.hero.testament,F.mate()
  local total=0
  if w then for _,id in ipairs(F.heirs()) do total=total+weight(w,id,q) end end
  if total==0 then return 1,1 end
  return weight(w,i,q),total
end
-- Split each balance separately without overflowing the reader's 32-bit integer.
function M.split(h,town,n,d)
  if n==d then return end
  local function other(v) return v-(v//d*n+(v%d)*n//d) end
  S.pay('hero',{town,'folk'},other(h.cash),'estate')
  S.pay('bank',{town,'folk'},other(h.bank),'estate')
end
U.screens.testament=function()
  local h,q=S.st.hero,F.mate()
  local list=F.heirs()
  local b={{'h',L('Завещание','Will')},
    {'t',L('Распределите наличные и вклад после налога. Дом, вещи и дело получит тот, за кого вы продолжите. Без долей ему достанутся и все деньги.',
      'Divide cash and savings after tax. Your playable heir keeps the home, belongings and firms. With no shares assigned they keep all the money too.')}}
  if list[1]=='far' then b[#b+1]={'s',L('Пока наследует дальняя родня.','Distant family will inherit for now.')}; return b end
  b[#b+1]={'s',L('Нажмите на имя, чтобы назначить от 0 до 4 долей.','Tap a name to assign 0 to 4 shares.')}
  for _,id in ipairs(list) do
    local label=id=='sp' and S.People.name(q) or F.kidName(S.st.fam.kids[id])..' · '..F.age(S.st.fam.kids[id])
    local w=weight(h.testament,id,q)
    local n,d=M.share(id)
    b[#b+1]={'b',label,function()
      if h.dead then return end
      h.testament=h.testament or {}
      if id=='sp' then h.testament.partner=S.Memory.id(q) end
      h.testament[id]=(w+1)%5
    end,L('Долей','Shares')..' '..w..(w==0 and n==1 and d==1 and '' or ' · '..n..'/'..d)}
  end
  b[#b+1]={'b',L('Всем поровну','Equal shares'),function()
    if h.dead then return end
    local w={}
    for _,id in ipairs(list) do w[id]=1; if id=='sp' then w.partner=S.Memory.id(q) end end
    h.testament=w
  end}
  b[#b+1]={'b',L('Отменить завещание','Revoke will'),function() if not h.dead then h.testament=nil end end}
  b[#b+1]={'b',L('Готово','Done'),function() S.save(); U.back() end}
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Завещание','Will'},'testament'}
