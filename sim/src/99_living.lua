-- Optional extras, billed in display order on Monday. A skipped item never becomes debt.
local S=Sim
local L,U,H=S.L,S.U,S.Hero
local V={}
S.Living=V
local items={
  {{'Питание','Food'},35,{'Запас еды и настроение','Pantry and mood'}},
  {{'Одежда','Clothing'},20,{'Опрятная одежда','Better dress'}},
  {{'Уют дома','Home comforts'},30,{'Чистота и отдых','Cleanliness and rest'}},
  {{'Профилактика','Prevention'},42,{'Поддержка здоровья','Better health'}},
  {{'Развлечения','Entertainment'},24,{'Меньше стресса','Stress relief'}},
  {{'Уроки детям','Lessons'},48,{'Умения детей раз в месяц','Child skills every month'}},
  {{'Проезд','Travel'},25,{'Билеты дешевле на 10 или 20%','Save 10 or 20% on tickets'}},
  {{'Помощь по дому','Household help'},65,{'Силы и отдых от работы','Energy and burnout relief'}}}
local function eligible(h,i)
  if i==6 then
    for _,k in ipairs(S.st.fam and S.st.fam.kids or {}) do
      if not k.away and S.st.day-k.b>=6*336 and S.st.day-k.b<18*336 then return true end
    end
    return false
  end
  return i~=3 and i~=8 or h.home and h.home.town==h.town
end
local function price(i,n) return S.px(items[i][2]*(n==2 and 3 or n)) end
function V.quote()
  local h,sum=S.st.hero,0
  if h.living and not (h.jail or h.army or S.st.way) then
    for i in ipairs(items) do if eligible(h,i) then sum=sum+price(i,h.living[i] or 0) end end
  end
  return sum
end
function V.fare(n)
  local h=S.st.hero
  if S.Press.active('motors',h.town) then n=n*9//10 end
  return n-((h.passEnd or 0)>S.st.day and n*(h.discount or 0)//10 or 0)
end
function V.week()
  local h,d=S.st.hero,S.st.day
  if not h or h.dead or h.jail or h.army or S.st.way or not h.living or h.billed==d then return end
  h.billed,h.skipped,h.spent,h.unpaidLiving=d,0,0,nil
  for i in ipairs(items) do
    local n=h.living[i] or 0
    if n>0 and eligible(h,i) then
      local sum=price(i,n)
      if h.cash-sum<(h.plan and h.plan.floor or 0) then
        h.skipped=h.skipped+1; h.unpaidLiving=true
      else
        S.pay('hero',{h.town,'biz'},sum,'living')
        h.spent=h.spent+sum
        if i==1 then h.stock=h.stock+2*n; H.fx({mood=2*n})
        elseif i==2 then h.dress=math.min(100,(h.dress or 0)+12*n)
        elseif i==3 then H.fx({clean=15*n}); S.Mind.change(h,-4*n)
        elseif i==4 then H.fx({health=2*n})
        elseif i==5 then H.fx({mood=5*n}); S.Mind.change(h,-9*n)
        elseif i==6 then
          for _,k in ipairs(S.st.fam.kids) do
            if not k.away and d-k.b>=6*336 and d-k.b<18*336 then
              k.lessons=(k.lessons or 0)+n
              if k.lessons>=4 then k.lessons=k.lessons-4; k.lv=math.min(60,(k.lv or 5)+1) end
            end
          end
        elseif i==7 then h.discount,h.passEnd=n,d+7
        else H.fx({energy=10*n}); S.Mind.change(h,-4*n,-5*n) end
      end
    end
  end
end
S.on('week',V.week)
U.screens.living=function()
  local h=S.st.hero
  local b={{'h',L('Уровень расходов','Living expenses')},{'r',L('В неделю сверх обычного','Extra per week'),S.money(V.quote())},
    {'s',L('Нажмите строку для смены уровня. По понедельникам оплачиваем сверху вниз, сохраняя резерв.','Tap a row to change level. Monday bills are paid in order, leaving the reserve intact.')}}
  if h.billed then b[#b+1]={'s',S.F(L('Списано {1}. Пропущено {2}.','Paid {1}. Skipped {2}.'),S.money(h.spent),h.skipped)} end
  for i,e in ipairs(items) do
    local n=h.living and h.living[i] or 0
    local label=n==0 and L('выкл.','off') or (n==1 and '+' or '++')..' '..S.money(price(i,n))
    b[#b+1]={'b',S.T(e[1])..' · '..label,function()
      h.living=h.living or {}; h.living[i]=(n+1)%3
    end,S.T(e[3]),n==0 and not eligible(h,i) and (i==6 and L('Нет детей 6-17 лет дома','No child aged 6-17 at home') or L('Нужно жильё здесь','Needs a local home')) or nil}
  end
  b[#b+1]={'b',L('Отключить всё','Turn all off'),function() h.living=nil; h.unpaidLiving=nil; S.save() end}
  b[#b+1]={'b',L('Готово','Done'),function() S.save(); U.back() end}
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Уровень расходов','Living expenses'},'living'}
