-- A single ongoing story, one small saved record. Scene arguments are snapshots, not aliases.
local S=Sim
local U,L,T,C,Scene=S.U,S.L,S.Town,S.Check,S.Scene
local M={}
S.Chains=M
-- trigger, skill, circle, aptitude, title, three pairs of situation/action, three endings
M.list=S.data({
  {'mill','eng','workers',4,
    {'Последняя смена','The last shift'},
    {'Из цеха вывозят станки. До закрытия месяц.','Machines are leaving the shop. It closes in a month.'},
    {'Проверить смету','Check the estimate'},
    {'Нашёлся заказ, но оборудование изношено.','An order comes in but the equipment is worn.'},
    {'Починить линию','Repair the line'},
    {'Комиссия решает судьбу цеха.','The board will decide the fate of the shop.'},
    {'Показать пробную партию','Show the trial batch'},
    {'Цех получил контракт. Смена остаётся.','The order is signed. The shift stays.'},
    {'Работы хватит лишь на сезон.','There is work for one season.'},
    {'Контракт ушёл конкуренту.','A rival got the order.'}},
  {'family','mind','church',5,
    {'Два стула','Two chairs'},
    {'За ужином ребёнок спрашивает, почему вы всё время на работе.','Over dinner a child asks why you are always at work.'},
    {'Выслушать до конца','Listen to the end'},
    {'За столом пустует ваше место. Домашние молчат.','Your chair is empty. The family is silent.'},
    {'Устроить семейный вечер','Hold a family evening'},
    {'Вам принесли рисунок дома без дверей.','Someone brings a drawing of a house without doors.'},
    {'Обсудить рисунок','Discuss the drawing'},
    {'На рисунке появилась дверь. Вы снова ужинаете вместе.','A door appears. You eat together again.'},
    {'По воскресеньям вас ждут к столу.','They set a place for you on Sundays.'},
    {'Рисунок исчез. Дети перестали ждать.','The drawing is gone. The children no longer wait.'}},
  {'bank','money','biz',4,
    {'Очередь к кассе','The bank queue'},
    {'Вкладчики требуют наличные. Кассир запер дверь.','Savers demand cash. The cashier has locked the door.'},
    {'Сверить остатки','Reconcile balances'},
    {'Денег на всех не хватит. Кто-то подделал расписку.','Cash is short. Someone forged a receipt.'},
    {'Найти подлог','Find the forgery'},
    {'Завтра банк решит, чьи требования признать.','The bank rules on claims tomorrow.'},
    {'Защитить вкладчиков','Defend the savers'},
    {'Вклады выдают. За проверку вам заплатили.','Withdrawals resume. Your audit earns a fee.'},
    {'Выдачу разбили на части.','Withdrawals are staggered.'},
    {'Люди винят вас в панике.','The crowd blames you for the panic.'}},
  {'estate','law','gov',9,
    {'Вторая печать','The second seal'},
    {'Родня нашла ещё одно завещание с той же датой.','Kin found a second will with the same date.'},
    {'Изучить печать','Study the seal'},
    {'Нотариус помнит только одно письмо.','The notary remembers just one letter.'},
    {'Сопоставить подписи','Compare signatures'},
    {'На слушании требуют оригинал.','The hearing requires the original.'},
    {'Доказать подлог','Prove forgery'},
    {'Суд вернул семье её долю.','The court restored the family share.'},
    {'Родня заключила мировую.','The relatives settled.'},
    {'Расходы на суд съели наследство.','Fees consumed the estate.'}},
  {'charge','probe','police',9,
    {'Чужая подпись','A stranger’s hand'},
    {'На пропавшей накладной ваша подпись. Вы её не ставили.','A missing invoice bears your signature. You never signed it.'},
    {'Найти копию','Find the copy'},
    {'Кладовщик изменил показания.','The clerk changed his story.'},
    {'Сверить даты','Check the dates'},
    {'Инспектор читает обвинение вслух.','The inspector reads the charges aloud.'},
    {'Восстановить маршрут','Reconstruct the route'},
    {'Ваше имя исправили в протоколе.','The record clears you.'},
    {'Дело закрыли за нехваткой улик.','The case lacks evidence.'},
    {'Подозрение осталось. На работе вам не верят.','Suspicion lingers at work.'}},
  {'graft','law','press',9,
    {'Двойная касса','Two ledgers'},
    {'В городской смете дважды оплачен один мост.','The town paid twice for one bridge.'},
    {'Поднять счета','Trace the bills'},
    {'Чиновник предлагает забыть второй платёж.','A clerk asks you to forget the second payment.'},
    {'Записать показания','Take a statement'},
    {'Редактор ждёт статью до рассвета.','The editor needs a story by dawn.'},
    {'Опубликовать документы','Publish the papers'},
    {'Деньги вернули городу. Газета назвала вас по имени.','Funds are back in the treasury. The paper names you.'},
    {'Редактор убрал имена.','The editor removed the names.'},
    {'Газету изъяли. В мэрии вам не рады.','The issue was seized. City hall shuns you.'}},
  {'lost','surv','church',9,
    {'Письмо без адреса','No return address'},
    {'От родни пришёл обрывок письма со следами угля.','A scrap of a family letter arrived stained with coal.'},
    {'Разобрать штемпель','Read the postmark'},
    {'На станции помнят пассажира с таким именем.','The station recalls a traveller of that name.'},
    {'Пройти вдоль путей','Follow the tracks'},
    {'В ночлежке остался его чемодан.','His case is at a hostel.'},
    {'Проверить адреса','Trace the addresses'},
    {'Родные снова за одним столом.','The family is reunited.'},
    {'Есть весточка. Домой он пока не едет.','A note arrived. He is staying away.'},
    {'След оборвался на переправе.','The trail ends at the crossing.'}},
  {'firm','manage','biz',10,
    {'Скупщик','The buyer'},
    {'Конкурент скупает долги вашего дела.','A rival is buying up your bills.'},
    {'Составить план выплат','Plan repayments'},
    {'Поставщик грозит уйти к конкуренту.','A supplier threatens to defect.'},
    {'Пересмотреть договор','Revise the contract'},
    {'На столе последняя оферта.','The final offer is on the table.'},
    {'Отстоять контроль','Defend control'},
    {'Сбыт налажен. Вы получили аванс.','Sales resume. You earn an advance.'},
    {'Дело осталось вашим без новых заказов.','You keep the firm without new orders.'},
    {'Конкурент увёл покупателей.','The rival took your customers.'}},
  {'fever','med','med',4,
    {'Горячка','The fever'},
    {'В двух домах слегли целые семьи.','Two whole households are ill.'},
    {'Нанести случаи на карту','Map the cases'},
    {'Все больные брали воду у одного колодца.','All drank from the same well.'},
    {'Найти источник','Trace the source'},
    {'Предстоит решить, безопасна ли вода.','The town must decide if the water is safe.'},
    {'Проверить воду','Test the water'},
    {'Колодец закрыли вовремя. Врачи благодарны.','The well closed in time. Doctors thank you.'},
    {'Кипятить воду будут весь сезон.','Water must be boiled all season.'},
    {'На обходах вы подорвали здоровье.','The rounds cost you your health.'}},
  {'vet','surv','army',2,
    {'Солдатский жетон','A soldier’s tag'},
    {'Вам прислали жетон пропавшего однополчанина.','A missing comrade’s tag arrives.'},
    {'Проверить номер','Check the number'},
    {'Его видели после госпиталя на тракте.','He was seen on the road after discharge.'},
    {'Пройти по следу','Follow the trail'},
    {'На хуторе вас встречает человек без памяти.','On a farm a man has lost his memory.'},
    {'Напомнить полковую песню','Sing the old song'},
    {'Он подхватил припев. Вы нашли товарища.','He joined the chorus. You found him.'},
    {'Ему нашли приют.','He has a shelter.'},
    {'Семья всё ещё ждёт ответа.','The family still waits.'}},
  {'pupil','teach','workers',10,
    {'Первая деталь','The first piece'},
    {'Новичок просит взять его в ученики.','A newcomer wants an apprenticeship.'},
    {'Дать пробное задание','Set a trial task'},
    {'Ученик испортил дорогую заготовку.','The apprentice spoiled expensive material.'},
    {'Показать ошибку','Explain the mistake'},
    {'Мастер принёс экзаменационную работу.','The master brings the final test.'},
    {'Провести экзамен','Lead the exam'},
    {'Ученик получил место и помнит, кто помог.','Your pupil got a job and remembers you.'},
    {'Учёбу продлили.','The apprenticeship continues.'},
    {'Новичок ушёл из ремесла.','The novice quit.'}},
  {'vote','speech','gov',11,
    {'Пустая трибуна','The empty platform'},
    {'Соседи просят представить их на собрании.','Neighbours need a voice at the meeting.'},
    {'Составить программу','Write a programme'},
    {'Оппонент обещает вдвое больше.','A rival promises twice as much.'},
    {'Провести дебаты','Hold a debate'},
    {'Последняя речь перед голосованием.','One final speech before the vote.'},
    {'Выступить перед залом','Address the hall'},
    {'Ваша программа принята. Вас знают в мэрии.','Your plan passed. City hall knows you.'},
    {'Принят один пункт.','One motion passed.'},
    {'Зал проголосовал против.','The hall voted against you.'}},
  {'name','probe','press',9,
    {'Старое пятно','An old stain'},
    {'Из архива всплыло дело с вашей фамилией.','An old file bears your surname.'},
    {'Собрать вырезки','Collect clippings'},
    {'В деле не хватает страницы с показаниями.','A witness statement is missing.'},
    {'Найти дубликат','Find a duplicate'},
    {'Семье предлагают право на ответ.','The family has a right of reply.'},
    {'Напечатать опровержение','Print a rebuttal'},
    {'Семейное имя очищено.','The family name is restored.'},
    {'Ошибку признали мелким шрифтом.','A correction ran in small print.'},
    {'Старая история снова на слуху.','The old story spreads again.'}},
  {'kids','mind','intel',8,
    {'Один учебник','One schoolbook'},
    {'Дети спорят, кому из них продолжать учёбу.','The children argue over who should study.'},
    {'Выслушать обоих','Hear both sides'},
    {'Старший спрятал учебник младшего.','The older child hid the schoolbook.'},
    {'Предложить обмен ролями','Swap their roles'},
    {'Школа ждёт решения семьи.','The school awaits a decision.'},
    {'Составить два расписания','Make two timetables'},
    {'Оба учатся и помогают друг другу.','Both study and help one another.'},
    {'Учиться будут по очереди.','They will take turns.'},
    {'Спор надолго разделил детей.','The quarrel divided the children.'}},
  {'enemy','talk','police',8,
    {'Старый счёт','Old scores'},
    {'Знакомый, которого вы обидели, требует объяснений.','Someone you wronged demands answers.'},
    {'Назвать свою вину','Admit your part'},
    {'Старый спор всплыл при свидетелях.','Witnesses hear about the old quarrel.'},
    {'Предложить примирение','Offer peace'},
    {'Осталась последняя встреча.','One meeting remains.'},
    {'Попросить прощения','Ask forgiveness'},
    {'Вам пожали руку. Обида забыта.','A handshake. The grudge is gone.'},
    {'Договорились не встречаться.','You agree to stay apart.'},
    {'Теперь у вас открытый враг.','You have an open enemy.'}},
})
local function person(uid)
  if uid then for _,p in ipairs(S.st.hero.pp) do if p.uid==uid then return p end end end
end
local function workplace(h)
  local j=h.job
  if j and j.town==h.town and T.isOpen(S.Hero.town(),j.plot) then return j.plot end
end
local function trigger(k,h)
  local t=S.Hero.town()
  local kids=S.st.fam and S.st.fam.kids or {}
  if k=='mill' then
    local i=workplace(h)
    local id=i and T.at(t,i).id
    if id=='plant' or id=='workshop' or id=='factory' then return true,nil,i end
  elseif k=='family' or k=='kids' then
    local count=0
    for _,child in ipairs(kids) do if not child.away and S.Family.age(child)>=5 then count=count+1 end end
    return k=='kids' and count>=2 or k=='family' and count>0 and h.job~=nil
  elseif k=='bank' then return h.bank>0
  elseif k=='estate' then return S.st.fam and S.st.fam.gen>1
  elseif k=='charge' then return workplace(h) and (S.Self.is('record') or #(h.sec or {})>0 or S.Rep.get('workers')<0)
  elseif k=='graft' then return S.Self.is('mayor') or C.sk('law')>=10 or S.Self.trail('honest')>=2
  elseif k=='lost' then return not h.noKin
  elseif k=='firm' then
    for i,p in ipairs(t.plots) do if T.ownerOf(p)==2 and T.isOpen(t,i) and T.at(t,i).jobs>0 then return true,nil,i end end
  elseif k=='fever' then return h.ill or C.sk('med')>0 or S.st.day>=336
  elseif k=='vet' then return S.Self.is('veteran')
  elseif k=='pupil' then return workplace(h) and (h.skill>=20 or h.job.tier>=2)
  elseif k=='vote' then return S.Self.is('mayor') or (h.fame and h.fame[h.town] or 0)>=12 or C.sk('speech')>=10
  elseif k=='name' then return S.Self.is('notorious') or S.Rep.get('police')<0 or S.Self.trail('crook')>=2
  elseif k=='enemy' then
    for _,p in ipairs(h.pp) do if p.town==h.town and p.rs and p.rs.rs>=25 then return true,p end end
  end
end
local function valid(a)
  local t=S.st.towns[a.town]
  if a.uid and not person(a.uid) then return false end
  if a.plot then
    if not T.isOpen(t,a.plot) or T.at(t,a.plot).id~=a.kind then return false end
    if a.firm then return T.ownerOf(t.plots[a.plot])==2 end
    return workplace(S.st.hero)==a.plot and a.town==S.st.hero.town
  end
  return true
end
local function finish(h,a,n)
  h.chapters=h.chapters or {}
  h.chapters[a.id]={day=S.st.day,result=n,town=a.town}
  h.arc=nil
  h.nextArc=S.st.day+336+S.hash(S.st.seed,S.st.day,a.id)%337
end
function M.tick()
  local h,d=S.st.hero,S.st.day
  if not h or h.dead or h.jail or h.army or S.st.way or Scene.waiting()>0 then return end
  local a=h.arc
  if not a then
    if d<(h.nextArc or (h.day0 or 0)+84) then return end
    local start=S.hash(S.st.seed,d,311)%M.list.n
    for step=1,M.list.n do
      local i=(start+step-1)%M.list.n+1
      if not (h.chapters and h.chapters[i]) then
        local e=M.list:get(i)
        local yes,p,plot=trigger(e[1],h)
        if yes then
          a={id=i,stage=1,score=0,due=d,town=h.town,uid=p and S.Memory.id(p),plot=plot,
            kind=plot and T.at(S.Hero.town(),plot).id,firm=e[1]=='firm'}
          h.arc=a
          break
        end
      end
    end
    if not a then h.nextArc=d+84; return end
  end
  if d<a.due then return end
  if d>a.due+84 or not valid(a) then
    S.news({'{1}: дело закрылось само, без вас.','{1}: the matter settled itself without you.'},a.town,M.list:get(a.id)[5])
    finish(h,a,4); return
  end
  if a.town==h.town then Scene.push('chapter',{id=a.id,stage=a.stage,score=a.score,uid=a.uid,route=a.route}) end
end
S.on('week',M.tick)
local function check(a,route)
  local e=M.list:get(a.id)
  local social=route==2
  return {s={social and 5 or e[4],social and 11 or 7},sk=social and 'talk' or e[2],g=e[3],p=person(a.uid),
    dom=social and 'social' or 'work',d=5+a.stage*3-a.score*4+(a.route==route and -3 or 0)}
end
local function effects(a,e,n)
  local h,t=S.st.hero,S.st.towns[a.town]
  local k,delta=e[1],({1,0,-1})[n]
  S.Rep.add(e[3],delta*8,true); S.Self.fame(t.id,delta*5)
  S.Mind.change(h,-delta*10)
  if a.plot then
    local p=t.plots[a.plot]
    t.plots[a.plot]=T.setCond(p,S.clamp(T.condOf(p)+delta*2,1,10)); T.touch(t)
  end
  if k=='kids' or k=='family' then
    for _,child in ipairs(S.st.fam.kids) do
      if not child.away then
        child.bond=S.clamp(child.bond+delta*10,0,100)
        if n==1 and k=='kids' then child.lv=math.min(60,(child.lv or 5)+3) end
      end
    end
  elseif k=='enemy' then
    local p=person(a.uid)
    if p then
      S.Memory.remember(p,n==1 and 'kept' or n==2 and 'refuse' or 'wronged')
      p.rel=S.clamp(p.rel+delta*20,0,100)
      if n==1 then S.Memory.feel(p).rs=0 end
    end
  elseif k=='pupil' and n==1 then
    local p=S.Memory.meet(t,18)
    if p then S.Memory.remember(p,'taught'); p.rel=60 end
    C.cnt('taught')
  elseif k=='fever' and n==3 then S.Hero.fx({health=-math.min(6,math.max(0,h.health-1))})
  elseif k=='charge' then S.Rep.add('workers',delta*6,true)
  elseif k=='graft' and n==1 then S.pay({t.id,'biz'},{t.id,'gov'},math.min(500,math.max(0,t.biz)),'town')
  elseif n==1 and (k=='bank' or k=='estate' or k=='firm') then
    local src=k=='estate' and 'folk' or 'biz'
    local sum=math.max(0,math.min(t[src],S.px(350)))
    S.pay({t.id,src},'hero',sum,'bonus')
    return ' +'..S.money(sum)
  end
  return ''
end
function M.answer(page,route)
  local h=S.st.hero
  local a=h.arc
  if not a or page.id~=a.id or page.stage~=a.stage then return L('История завершена.','This story has ended.') end
  if route==3 or not valid(a) then finish(h,a,4); return L('История осталась в прошлом.','You leave this story behind.') end
  local e=M.list:get(a.id)
  local c=check(page,route)
  local r,odds,parts=C.roll(c,'chapter'..a.id..'_'..a.stage..'_'..route)
  C.learn(c.sk,2)
  a.score=a.score+(r>=0 and 1 or -1)
  a.route=route
  if r<=0 then S.Mind.change(h,r==0 and 3 or 6) end
  local msg=C.say(r,odds,parts)
  if a.stage<3 then
    a.stage,a.due=a.stage+1,S.st.day+(route==1 and 14 or 21)
    return msg..'\n'..S.F(L('Следующая встреча через {1} дн.','Meet again in {1} days.'),a.due-S.st.day)
  end
  local n=a.score>=3 and 1 or a.score>=1 and 2 or 3
  local note=S.T(e[11+n])..effects(a,e,n)
  finish(h,a,n)
  S.Press.note('life',{'{1}. {2}','{1}. {2}'},0,e[5],e[11+n])
  return note..'\n'..msg
end
local function option(route)
  return {function(a)
    local e=M.list:get(a.id)
    local label=route==1 and S.T(e[5+a.stage*2]) or L('Искать поддержку','Seek support')
    return label..' · '..C.word((C.odds(check(a,route))))
  end,function(a) return M.answer(a,route) end}
end
Scene.def('chapter',{t=function(a) return S.T(M.list:get(a.id)[5])..' · '..a.stage..'/3' end,
  who=function(a) return person(a.uid) end,
  x=function(a)
    local text=S.T(M.list:get(a.id)[4+a.stage*2])
    if a.stage>1 then text=text..' '..(a.score>0 and L('Прошлый успех помогает.','Earlier success helps.') or a.score<0 and L('Промахи мешают.','Earlier mistakes hurt.') or L('Исход пока неясен.','It could go either way.')) end
    return text
  end,
  o={option(1),option(2),{{'Отойти от дела','Walk away'},function(a) return M.answer(a,3) end}}})
U.screens.chapters=function()
  local h=S.st.hero
  local b={{'h',L('Истории','Stories')}}
  local a=h.arc
  if a then
    b[#b+1]={'r',S.T(M.list:get(a.id)[5]),a.stage..'/3'}
    b[#b+1]={'t',S.F(L('Город {1}. До встречи {2} дн. Через 84 дня после срока история закроется.','Meet in {1} in {2} days. The story expires 84 days after that.'),T.name(S.st.towns[a.town]),math.max(0,a.due-S.st.day))}
  else b[#b+1]={'s',L('Пока нет открытых историй.','No active story yet.')} end
  for i=1,M.list.n do
    local past=h.chapters and h.chapters[i]
    if past then
      local e=M.list:get(i)
      b[#b+1]={'r',S.T(e[5]),tostring(S.st.y0+past.day//336)}
      b[#b+1]={'s',past.result==4 and L('Дело оставлено.','Left behind.') or S.T(e[11+past.result])}
    end
  end
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Истории','Stories'},'chapters'}
