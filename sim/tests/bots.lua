-- Bots over whole lives of the built package (SIM_PKG=sim/pkg), for the balance of the game, not a pass/fail test.
--   SCEN = worker | student | home | mayor | business | crook | best | mix | dozen   (best: a careful player; mix: all in turn)
--   LEVEL=1, 2 or 3 selects Story, Simulation (default) or Realism.
--   ORIGINS=1 rotates through the story starts, taking the first affordable choice.
--   LIVES (20), YEARS (40); ONLY=n replays life n with its news; pages are answered at random (best: wisely).
--   FIRST=n starts at a specific life. JOURNEY=1 also exercises the choices added in 0.31.
--   PROFILE=1 adds one TSV per life: level, life, strategy, age, outcome, received ($), contacts,
--   children, highest job tier, perks, finished stories, save bytes, unique scene keys, repeats, heap KB, active stories, completed follow-ups.
--   MEMLOG=1 memory and save size every 5 years, REGLOG=1 the town's regard and the money class every 10 years
--   (both to stderr). MEMLOG=2 adds the game's memory by part, a save and a load in the middle of the life and a
--   search for the old world after the load. SAVEOUT=prefix writes each life as it ends (prefix1.txt...), for
--   LOADSAVE in memory.lua. The bot's own lines and the fake files weigh 300-400 KB more than the game alone. Each life prints one line: age and cause of death, days in jail, army, ill, jobless, on the
--   street, luxury, whether all money adds up ("money ok"), cash every 5 years, days at each job tier and more.
--   Copy sim/pkg elsewhere first if the emulator or a build may change it during a long run.
--   SCEN=mix LIVES=30 YEARS=60 SIM_PKG=sim/pkg lua5.4 sim/tests/bots.lua
-- 20 lives on the whole game: a bot that works, studies, saves, spends when rich, answers every page at random
local LIVES, YEARS = tonumber(os.getenv('LIVES') or 20), tonumber(os.getenv('YEARS') or 40)
dofile('sim/tests/strict.lua')
local files,fake,S,A,Hero,Town,W,U
local function turn() for q = 1, 200 do if fake.turn() == 0 then break end end end
local function boot()
  files={['simlang.txt']='ru'}
  fake=dofile('sim/tests/fake.lua')({timers=true,files=files,seed=9})
  ctx=nil
  dofile(os.getenv('SIM_PKG')..'/index.lua')
  on_load(fake)
  S=Sim
  A,Hero,Town,W,U=S.A,S.Hero,S.Town,S.W,S.U
  S.Create.level=tonumber(os.getenv('LEVEL') or '2')
  assert(S.Create.level==1 or S.Create.level==2 or S.Create.level==3)
  turn()
end
boot()
local RATE = S.RATE or 40
local function total() local st, h = S.st, S.st.hero; local s = st.world + (st.worldBig or 0) * 1000000000 + h.cash + h.bank; for _, t in ipairs(st.towns) do s = s + t.folk + t.biz + t.gov + (t.state or 0) end; return s end
local function try(id, i, x) local a = A.by[id]; if not a then return false end; local ok, r = pcall(A.run, a, i, x); if not ok then ERR(id .. ': ' .. tostring(r)); return false end; return r end
local errs, errN = {}, 0
function ERR(s) errN = errN + 1; s = s:gsub('[%w_]+%.lua:%d+', 'idx'); errs[s] = (errs[s] or 0) + 1 end

local SCEN0 = os.getenv('SCEN') or 'worker'
local SCEN = SCEN0
local MIX = { 'worker', 'student', 'home', 'mayor', 'business', 'crook' }
-- The full RPG set. Keep the historical six-scenario baseline reproducible.
local DOZEN={'worker','business','crook','student','mayor','soldier','family','traveller','heir','homeless','career','patron'}
local starts={soldier='soldier',heir='heir',homeless='refugee'}
-- the careful player ('best') does all the good aims at once
local function is(x) return SCEN == x or x=='home' and SCEN=='family' or x=='student' and SCEN=='career' or SCEN == 'best' and (x == 'student' or x == 'home' or x == 'business') end
-- a careful player reads the answers: pays for a doctor, keeps off roofs, matches, rivers and crime
local GOOD = { 'больниц', 'врач', 'Доктор', 'Уколы', 'Открыть окно', 'верёвку', 'выбросить', 'таз', 'Стучать', 'на помощь', 'Отпроситься', 'Столовая', 'бульон', 'мимо', 'Отказ', 'Вернуть', 'Сдать', 'полици', 'Позвать', 'Выспаться', 'Лечь', 'Уйти', 'Переждать', 'Подождать' }
local BAD = { 'Прыгнуть', 'Залезть', 'Посветить', 'Пожарить всё', 'Промыть', 'Грелка', 'Дойти', 'Заесть', 'Само пройдёт', 'Терпеть', 'Затянуть', 'Украсть', 'Стащить', 'Влезть', 'Ограбить', 'драк', 'Ударить', 'Спорить', 'Рискнуть', 'Поставить', 'На всё', 'Выпить ещё', 'Стрелять', 'конверт', 'Принять конверт', 'Дать на лапу', 'Сунуть', 'Купить тишину', 'Угостить секретаря', 'Свалить', 'Списать на', 'риск суда', 'Вскрыть', 'Бежать', 'на учёт', 'Подделать', 'Соврать', 'Поджечь' }
local function wise(o, a, list)
  local best, bs = {}, -99
  for _, i in ipairs(list) do
    local ok, lab = pcall(o[i][1], a); lab = ok and tostring(lab) or ''
    local sc = 0
    for _, w in ipairs(GOOD) do if lab:find(w, 1, true) then sc = sc + 3 end end
    for _, w in ipairs(BAD) do if lab:find(w, 1, true) then sc = sc - 5 end end
    if lab:find('$', 1, true) then sc = sc + 1 end
    if sc > bs then best, bs = { i }, sc elseif sc == bs then best[#best + 1] = i end
  end
  return best[S.rnd(#best)]
end
-- press the first enabled button of the top screen whose label matches; a confirm page is answered yes
local function press(pats)
  local top = U.stack[#U.stack]
  if not top then return false end
  local ok, blocks = pcall(U.screens[top[1]], top[2])
  if not ok or type(blocks) ~= 'table' then return false end
  for _, p in ipairs(pats) do
    for _, b in ipairs(blocks) do
      if b[1] == 'b' and b[3] and b[5] == nil and tostring(b[2]):find(p) then
        local ok2, err = pcall(b[3]); if not ok2 then ERR('press ' .. p .. ': ' .. tostring(err)) end
        local t2 = U.stack[#U.stack]
        if t2 and t2[1] == 'ask' then local a = t2[2]; U.back(); local ok3, e3 = pcall(a[4], a[5]); if not ok3 then ERR('ask: ' .. tostring(e3)) end end
        return true
      end
      if b[1] == 'g' then for n = 2, #b do if b[n][2] and tostring(b[n][1]):find(p) then pcall(b[n][2]); return true end end end
    end
  end
  return false
end
local function visit(name, arg, pats) U.home(name, arg); local r = press(pats); U.home('hero'); return r end
local scenes, opts, deaths, ages, rich, summary = {}, {}, {}, {}, {}, {}
local heap = os.getenv('MEMLOG') and dofile('sim/tests/heap.lua')
local profile=os.getenv('PROFILE')=='1'
local seen,distinct,repeats
local function countKeys(t)
  local n=0
  for _ in pairs(t or {}) do n=n+1 end
  return n
end
local function answer()
  if S.st.story and not S.st.hero.dead then
    S.Story.check()
    if S.st.story.pend then
      for k in ipairs(S.Story.chapter().o) do if S.Story.choose(k) then break end end
    end
  end
  local q = S.st.scenes
  local n = 0
  while q and q[1] and n < 10 do
    n = n + 1
    local e = q[1]
    local d = S.Scene.defs[e.id]
    local key = (e.id == 'echo' or e.id:match('^wev')) and e.a.k or e.id
    if e.id=='incident' then key='incident'..e.a.id end
    if profile then
      if seen[key] then repeats=repeats+1 else distinct=distinct+1; seen[key]=true end
    end
    scenes[key] = (scenes[key] or 0) + 1
    if d then
      local ok, err = pcall(function()
        local o = d.o
        local list = {}
        for i = 1, 4 do local x = o and o[i]; if x and not (x.can and x.can(e.a)) then list[#list + 1] = i end end
        if #list > 0 then
          local i = (SCEN == 'best' or SCEN0=='dozen' and SCEN=='worker') and wise(o, e.a, list) or list[S.rnd(#list)]
          opts[key .. ':' .. i] = true
          if os.getenv('SIDEDBG') and key == 'b_side' then local _, lab = pcall(o[i][1], e.a); io.stderr:write('SIDE ', tostring(lab), ' cash ', S.st.hero.cash // 100, ' clinic ', tostring(S.Town.has(S.Hero.town(), 'heal1')), ' year ', S.year(), '\n') end
          o[i][2](e.a)
        end
      end)
      if not ok then ERR('scene ' .. key .. ': ' .. tostring(err)) end
    end
    if S.st.hero.dead then break end
    if q[1] == e then table.remove(q, 1) end
  end
end
local clk = os.clock()
if os.getenv('JAILDBG') and S.Law and S.Law.open then
  local open0 = S.Law.open
  S.Law.open = function(...)
    local tb = debug.traceback('', 2):gsub('\n%s*', ' | '):gsub('[^|]*full%.lua[^|]*|', '')
    io.stderr:write('OPEN ', tostring(select(2, ...)), ' ', tb:sub(1, 400), '\n')
    return open0(...)
  end
end
local journey=os.getenv('JOURNEY')=='1'
local activity={}
local function practice(id,n)
  if try(id,nil,n) then activity[id]=(activity[id] or 0)+1 end
end
for life = tonumber(os.getenv('FIRST') or '1'), LIVES do
  if os.getenv('ONLY') and tonumber(os.getenv('ONLY')) ~= life then goto next end
  SCEN = SCEN0 == 'mix' and MIX[(life - 1) % #MIX + 1] or SCEN0=='dozen' and DOZEN[(life-1)%#DOZEN+1] or SCEN0
  local year = ({ 1890, 1905, 1925, 1950 })[life % 4 + 1]
  if profile then seen,distinct,repeats={},0,0 end
  -- A batch must not import the previous bot’s hall, archive or module caches.
  if SCEN0=="dozen" and S.st then boot() end
  S.st = nil
  fake.seed = life * 7919
  if SCEN0=='dozen' then S.Face.seed(fake.seed) end -- independent of FIRST and batch size
  local origin = os.getenv('ORIGINS') == '1' and (life - 1) % #S.Story.ORIGINS + 1 or nil
  if starts[SCEN] then
    for i,o in ipairs(S.Story.ORIGINS) do if o.id==starts[SCEN] then origin=i end end
  end
  local ok, err = pcall(function() S.Create.reroll(); S.Create.p.age = 17; S.begin(year, 1 + life % 3, S.Create.p, origin, tostring(life * 7919), 1); turn() end)
  if not ok then ERR('begin: ' .. tostring(err)); goto next end
  do
    local st, h = S.st, S.st.hero
    if SCEN=='heir' then S.pay('world','hero',100000,'estate') end
    local m0 = total()
    local bot = { jobless = 0 }
    local lg = { cash = {}, jail = 0, ill = 0, jobless = 0, street = 0, tiers = {}, home = 0, biz = 0, lux = 0, rides = 0 }
    local start = st.day
    local it = 0
    while not h.dead and st.day - start < YEARS * 336 do
      if os.getenv('REGLOG') and (st.day - start) % (336 * 10) == 0 and (st.day - start) ~= (bot.rl or -1) then
        bot.rl = st.day - start; S.Self.touch()
        io.stderr:write(string.format('REG %s %d %d %d %d\n', SCEN, (st.day - start) // 336, S.Self.regard(), S.Self.class(h), h.fame and (h.fame[h.town] or 0) or 0))
      end
      if os.getenv('MEMLOG') and (st.day - start) % (336 * 5) == 0 and (st.day - start) ~= (bot.ml or -1) then
        bot.ml = st.day - start
        local cg = _G.__cg or collectgarbage
        cg('collect')
        local sv = S.dump(st)
        io.stderr:write(string.format('MEM life %d year %d KB %d save %d pp %d news %d towns %d\n', life, (st.day - start) // 336, heap(S,fake), #sv // 1024, #h.pp, st.news and #st.news or -1, #st.towns))
        sv = nil
        if os.getenv('MEMLOG') == '2' then
          local fb = 0; for k, v in pairs(files) do if type(v) == 'string' then fb = fb + #v end end
          io.stderr:write(string.format('  files %d KB, scenes %d, stack %d, timers %s\n', fb // 1024, #(st.scenes or {}), #U.stack, tostring(fake.timers and #fake.timers)))
          -- rough bytes reachable from each part of the game, each object counted once (the first part that reaches it)
          local seen = { [st] = true }
          local function size(x)
            local tx = type(x)
            if tx == 'string' then if seen[x] then return 0 end; seen[x] = true; return 24 + #x end
            if tx ~= 'table' and tx ~= 'function' then return 0 end
            if seen[x] then return 0 end; seen[x] = true
            if tx == 'function' then local n, i = 40, 1; while true do local nm, v = debug.getupvalue(x, i); if not nm then break end; n = n + 16 + size(v); i = i + 1 end; return n end
            local n = 56
            for k, v in next, x do n = n + 32 + size(k) + size(v) end
            return n
          end
          seen[S] = true; seen[_G] = true; seen[U] = true
          for _, v in pairs(S) do if type(v) == 'table' or type(v) == 'function' then seen[v] = true end end
          local parts = { { 'st', 0 } }
          for k, v in pairs(st) do parts[1][2] = parts[1][2] + size(v) end
          for k, v in pairs(S) do
            local n = 0
            if type(v) == 'table' then for a, b in next, v do n = n + size(a) + size(b) end
            elseif type(v) == 'function' then local i = 1; while true do local nm, x = debug.getupvalue(v, i); if not nm then break end; n = n + size(x); i = i + 1 end end
            parts[#parts + 1] = { k, n }
          end
          table.sort(parts, function(a, b) return a[2] > b[2] or a[2]==b[2] and a[1]<b[1] end)
          local out = {}
          for i = 1, 25 do if parts[i] then out[#out + 1] = parts[i][1] .. '=' .. parts[i][2] // 1024 end end
          io.stderr:write('  parts ', table.concat(out, ' '), '\n')
          seen, parts = nil, nil
          local function kb() cg('collect'); return math.floor(cg('count')) end
          local old = setmetatable({}, { __mode = 'k' }); old[st] = 'st'; old[h] = 'hero'; for i, t in ipairs(st.towns) do old[t] = 'town' .. i end
          local a = kb(); S.save(); local b = kb(); S.load(); st, h = S.st, S.st.hero; local c = kb()
          do
            local seen2, q, qi = {}, {}, 1
            local function add(x, p) local tx = type(x); if (tx == 'table' or tx == 'function' or tx == 'thread') and not seen2[x] then seen2[x] = p; q[#q + 1] = x end end
            add(debug.getregistry(), 'REG')
            local n = 0
            while q[qi] do
              local v = q[qi]; qi = qi + 1
              local p = seen2[v]
              if old[v] then n = n + 1; if n <= 6 then io.stderr:write('  OLD ', old[v], ' via ', p:sub(-300), '\n') end
              elseif type(v) == 'table' then
                local mt = getmetatable(v); local mode = mt and rawget(mt, '__mode') or ''
                for k, x in next, v do if not mode:find('k') then add(k, p .. '[k]') end; if not mode:find('v') then add(x, p .. '.' .. tostring(k)) end end
                if mt then add(mt, p .. '<mt>') end
              elseif type(v) == 'function' then
                local i = 1; while true do local nm, x = debug.getupvalue(v, i); if not nm then break end; add(x, p .. '^' .. nm); i = i + 1 end
              elseif type(v) == 'thread' then
                for lv = 0, 50 do local info = debug.getinfo(v, lv, 'f'); if not info then break end; local i = 1; while true do local nm, x = debug.getlocal(v, lv, i); if not nm then break end; add(x, p .. '@' .. lv .. nm); i = i + 1 end; add(info.func, p .. '@f' .. lv) end
              end
            end
            io.stderr:write('  old objects reachable ', n, '\n')
          end
          io.stderr:write(string.format('  now %d, after save %d, after save+load %d KB\n', a, b, c))
        end
      end
      it = it + 1; if it % 20000 == 0 then io.stderr:write('it ', it, ' day ', st.day - start, ' jail ', tostring(h.jail and h.jail.left), ' army ', tostring(h.army), ' scenes ', #(st.scenes or {}), ' ', tostring(st.scenes and st.scenes[1] and st.scenes[1].id), '\n') end
      local t = Hero.town()
      local ok, err = pcall(function()
        bot.jobless = h.job and 0 or bot.jobless + 1
        if h.jail and not lg.jailSeen and os.getenv('JAILDBG') then lg.jailSeen = true; local j = h.jail; io.stderr:write('JAIL day ', st.day - start, ' kind ', tostring(j.kind), ' left ', tostring(j.left), ' kills ', tostring(j.kills), ' ch ', S.dump and S.dump(j.ch) or tostring(j.ch), '\n') end
        if h.jail or h.army then if h.jail then lg.jail = lg.jail + 1; S.Day.one() else
          lg.army = (lg.army or 0) + 1
          local d0 = st.day
          -- at the front: fight when the day comes (the hands-game is left to chance), go home when it is over
          local scr = S.U.screens.front
          local G = S.Games; S.Games = nil
          for _, b in ipairs(scr and scr() or {}) do
            if b[1] == 'b' and b[5] == nil and (b[2] == 'В бой' or b[2] == 'Домой') then lg.fights = (lg.fights or 0) + (b[2] == 'В бой' and 1 or 0); b[3](); break end
          end
          S.Games = G
          if h.army and not h.dead and st.day == d0 then
            if SCEN0=='dozen' and not S.Army.front() and not st.way then
              -- Peace-time duties use the ordinary day without saving to fake SD on every step.
              S.Body.stop=nil; S.Day.one()
            else S.Day.live(1) end
          end
          if h.army and not h.dead and st.day == d0 then lg.stuck = (lg.stuck or 0) + 1; if lg.stuck > 50 then lg.front = true end end
        end
        else
          if h.ill and h.ill.sev == 2 and os.getenv('WHY') then local r = {}; for _, id in ipairs{ 'ward', 'doctor', 'queue', 'medicine', 'cure' } do r[#r + 1] = id .. '=' .. tostring((A.by[id] and A.can(A.by[id], nil, nil)) or '-') end; io.stderr:write(st.day - start, ' town ', Town.name(t), ' heal2 ', tostring(Town.has(t, 'heal2')), ' heal1 ', tostring(Town.has(t, 'heal1')), ' min ', st.min, ' ', table.concat(r, ' | '), '\n') end
          if h.ill and h.ill.sev == 2 and os.getenv('WHY') then io.stderr:write('C ', tostring(Town.has(t, 'heal2')), ' ', SCEN, ' ', h.cash, ' ', h.bank, '\n') end
          if h.ill and h.ill.sev == 2 and not Town.has(t, 'heal2') and (SCEN == 'best' or not Town.has(t, 'heal1')) and h.cash + (SCEN == 'best' and h.bank or 0) > 30 then
            local id = W.nearest(t.id, 'heal2') or W.nearest(t.id, 'heal1')
            if SCEN == 'best' and h.cash < 3000 and h.bank > 0 then try('take', nil, math.min(h.bank, 3000)) end
            if os.getenv('WHY') then local why = {}; for n = 1, #W.MODES do why[#why + 1] = tostring(n) .. ':' .. tostring(A.can(A.by.go, nil, { to = id, mode = W.MODES[n] })) end; io.stderr:write('GO ', tostring(id), ' cash ', h.cash, ' bank ', h.bank, ' ', table.concat(why, ' | '), '\n') end
            local step = id and id ~= t.id and W.route(t.id, id)
            if step and step.first then for n = #W.MODES, 1, -1 do if try('go', nil, { to = step.first, mode = W.MODES[n] }) then lg.cure = (lg.cure or 0) + 1; t = Hero.town(); break end end end
          end
          if h.ill then lg.ill = lg.ill + 1; if not try('ward') then if not try('doctor') then if not try('queue') then try('medicine') end end end end
          if h.inj then try('cast') end
          if h.ail then
            local order={}
            for k in pairs(h.ail) do order[#order+1]=k end
            table.sort(order)
            for _,k in ipairs(order) do lg.cureTry = (lg.cureTry or 0) + 1; local ok = try('cure', nil, k); if ok then lg.cure = (lg.cure or 0) + 1 elseif os.getenv('AILDBG') and st.day % 28 == 0 then io.stderr:write('AIL ', k, ' s', tostring(h.ail[k].s), ' v', tostring(h.ail[k].v), ' no: ', tostring(A.can(A.by.cure, nil, k)), ' cash ', h.cash // 100, '\n') end end
          end
          if h.health < 50 and not h.ill then try('doctor'); try('queue') end
          if not (h.home and h.home.town == t.id) and (SCEN~='homeless' or st.day-start>=336) then
            local best, br
            for i = 1, #t.plots do if Town.roomAt(t, i) then local r = Town.rent(t, (Town.at(t, i)), i); if not br or r < br then best, br = i, r end end end
            if best then try('rent', nil, best) end
          end
          if h.job and h.job.town == t.id then
            if S.weekday() <= 6 then try('shift') end
            if st.day % 28 == 3 then try('raise') end
            for _, v in ipairs(Hero.vacancies(t)) do if v.tier > h.job.tier and not Hero.unfit(v.tier) then try('apply', nil, v) end end
          elseif not h.job then
            lg.jobless = lg.jobless + 1
            for _, v in ipairs(Hero.vacancies(t)) do if not h.job and not Hero.unfit(v.tier) then try('apply', nil, v) end end
            if not h.job then for _, i in ipairs(Town.find(t, 'odd')) do try('odd', i) end end
            if bot.jobless > 28 and h.cash > 60 then
              local best = Hero.rumour(t); best = best and best.id
              if best then for n = #W.MODES, 1, -1 do if try('go', nil, { to = best, mode = W.MODES[n] }) then bot.jobless = 0; break end end end
            end
          end
          if journey and not h.dead then
            if st.day%7==1 then
              if h.job and not S.Career.spec(h) then practice('specialize',1+life%2) end
              if h.job then practice('teamwork',1+(st.day//7+life)%4) end
            elseif st.day%7==4 then
              if h.adjust and h.adjust>0 then practice('neighbours') end
              for _,p in ipairs(h.pp) do
                if not A.can(A.by.trainPupil,nil,p) then practice('trainPupil',p); break end
              end
            elseif st.day%7==6 then
              if (h.stress or 0)>50 then practice('quiet') else practice('hobby',1+life%11) end
            end
            if st.day%28==0 then
              h.living=h.cash>1500 and {[life%8+1]=life%2+1} or nil
              for _,child in ipairs(st.fam and st.fam.kids or {}) do
                if not child.style then child.style,child.review=life%5+1,st.day+336 end
              end
            end
          end
          -- the scenario's own aims
          if SCEN=='family' and st.day%7==5 and h.cash>=200 then
            local q=S.Family.mate()
            if q then
              if q.mate==1 and q.love>=60 then visit('family',nil,{'Жить вместе'}) end
              if q.mate>=2 and #st.fam.kids<3 then visit('family',nil,{'Хотим ребёнка: нет'}) end
              visit('family',nil,{'Вечер вдвоём','Позвать переехать сюда','Письмо с подарком'})
            else
              for _,p in ipairs(h.pp) do
                if not p.kin and p.f~=(h.sex==2) and p.town==t.id and p.age>=18 and math.abs(p.age-Hero.age())<=15 then
                  if S.Family.canCourt(p) then visit('person',p,{'Позвать на свидание'})
                  else try('help_friend',nil,p); try('talk',nil,p) end
                  break
                end
              end
            end
            if st.day%56==4 and #st.fam.kids<3 and h.cash>=1000 then visit('family',nil,{'Взять ребёнка из приюта'}) end
          elseif SCEN=='patron' and st.day%28==0 and h.cash>=500 then
            for _,p in ipairs(h.pp) do if not A.can(A.by.help_friend,nil,p) then practice('help_friend',p); break end end
          elseif SCEN=='traveller' and st.day%84==3 and h.cash>=500 then
            local roads=W.roadsOf(t.id)
            if #roads>0 then
              local road=roads[1+(st.day//84)%#roads]
              local id=road[1]==t.id and road[2] or road[1]
              for i=#W.MODES,1,-1 do if try('go',nil,{to=id,mode=W.MODES[i]}) then break end end
            end
          elseif SCEN=='career' and st.day%7==3 then
            for _,p in ipairs(h.pp) do if not A.can(A.by.lesson,nil,p) then practice('lesson',p); break end end
          elseif SCEN=='soldier' and t.cap and st.day%84==0 and Hero.age()<40 then
            for _,i in ipairs(Town.find(t,'office')) do
              if visit('spot',i,{'Призывной пункт'}) then break end
            end
          end
          if is('student') or SCEN == 'mayor' or is('business') then
            if not h.course and h.edu < 3 then if try('enrol') then lg.enrol = (lg.enrol or 0) + 1 end end
            if h.course then try('study' .. h.course.lv) end
            if not h.course and h.edu < 3 and st.day % 56 == 0 and h.cash > 300 then
              local id = W.nearest(t.id, 'study' .. (h.edu + 1)); if id and id ~= t.id then for n = #W.MODES, 1, -1 do if try('go', nil, { to = id, mode = W.MODES[n] }) then break end end end
            end
          end
          if (is('home') or is('business')) and not (h.home and h.home.own) and st.day % 7 == 0 then
            for i = 1, #t.plots do if not (h.home and h.home.own) and A.can(A.by.buy_home, nil, i) == nil and try('buy_home', nil, i) then lg.house = st.day - start end end
          end
          if SCEN == 'mayor' and not h.mayor and Hero.age() >= 25 and st.day % 28 == 0 then
            h.fame = h.fame or {}; if visit('hall', nil, { 'Выдвинуться' }) then lg.ran = (lg.ran or 0) + 1 end
          end
          if h.mayor then lg.mayorDays = (lg.mayorDays or 0) + 1 end
          -- the mayor at work: a little more for hospitals, a lower tax, a building or a decree, the petitioners
          if SCEN == 'mayor' and h.mayor == t.id and st.day % 28 == 5 then
            U.home('office')
            S.Civic.tab(1, 'office')
            local ok, bl = pcall(U.screens.office)
            for _, b in ipairs(ok and bl or {}) do
              if b[1] == 'slide' and tostring(b[2]):find('Больницы') then local ok2, e2 = pcall(b[5], math.min(b[3] + 2, b[4])); if not ok2 then ERR('slide: ' .. tostring(e2)) end end
              if b[1] == 'slide' and b[2] == 'Налог' then local ok2, e2 = pcall(b[5], 5); if not ok2 then ERR('tax: ' .. tostring(e2)) end end
            end
            S.Civic.tab(2, 'office')
            if press({ 'Фельдшерский', 'Школа', 'Библиотека', 'Почта', 'Участок', 'Пожарная', 'Больницы: медицина', 'Вода и уборка', 'Патрули' }) then
              local top = U.stack[#U.stack]
              if top and top[1] == 'project' then press({ 'Дальше' }); if press({ 'Строить из казны' }) then lg.mworks = (lg.mworks or 0) + 1 end
              elseif top and top[1] == 'office' then lg.mworks = (lg.mworks or 0) + 1 end
            end
            S.Civic.tab(3, 'office')
            if press({ 'Принять горожан' }) then lg.mpet = (lg.mpet or 0) + 1 end
            U.home('hero')
          end
          -- a careful player with a job takes a mortgage rather than wait for the whole price
          if SCEN == 'best' and h.job and not (h.home and h.home.own) and st.day % 28 == 14 and not lg.mort then
            for i = 1, #t.plots do
              local k, p = Town.at(t, i)
              if k and k.cap > 0 and Town.ownerOf(p) == 0 and Town.isOpen(t, i) and Town.stageOf(p) == 0 then
                U.home('spot', i)
                if press({ 'В ипотеку' }) then
                  local top = U.stack[#U.stack]
                  if top and top[1] == 'loan' and press({ 'Подписать договор' }) and h.home and h.home.own then lg.mort = st.day - start; lg.house = lg.house or lg.mort; break end
                end
              end
            end
            U.home('hero')
          end
          if os.getenv('BIZDBG') and SCEN == 'business' and st.day % 1680 == 0 then io.stderr:write('chk ', h.cash + h.bank, ' ', 3000 * RATE, '\n') end
          if is('business') and h.cash + h.bank > 3000 * RATE and st.day % 28 == 0 and not lg.own then
            U.home('biz_open')
            local p1 = press({ 'Лавка', 'Мастерская', 'Трактир', 'Кафе' })
            if os.getenv('BIZDBG') and not lg.dbg then
              lg.dbg = true
              local top = U.stack[#U.stack]
              io.stderr:write('after first press: ', tostring(p1), ' screen ', top[1], '\n')
              for _, b in ipairs(U.screens[top[1]](top[2])) do if b[1] == 'b' or b[1] == 'g' or b[1] == 's' then io.stderr:write('  ', b[1], ' ', tostring(b[1] == 'g' and b[2][1] or b[2]), ' | ', tostring(b[4]), ' | ', tostring(b[5]), '\n') end end
            end
            if p1 then press({ 'Дальше' }); if press({ 'Строить на свои' }) then lg.own = st.day - start end end
            U.home('hero')
          end
          if SCEN == 'crook' and st.day % 5 == 0 then
            U.home('street'); press({ 'Залезть ночью' }); U.home('hero')
          end
          if SCEN == 'best' then
            -- a check-up once a year, no hunger, rest when worn, a doctor at the first sign
            if st.day % 336 == 100 then if try('exam') then lg.exam = (lg.exam or 0) + 1 end end
            if h.energy < 25 then try('nap') end
            if h.health < 70 and not h.ill then try('doctor') end
            if h.stock < 8 then try('buy_food'); try('buy_food') end
          end
          if h.stock < 5 then try('buy_food') end
          if h.food < 40 and h.stock == 0 then try('meal') end
          if h.edu < 2 and h.cash > 300 then try('study' .. (h.edu + 1)) end
          if h.clean < 40 then try('wash') end
          if h.mood < 55 then for _, id in ipairs{ 'drink', 'movie', 'dance', 'walk', 'stroll' } do if h.mood < 55 then try(id) end end end
          -- the rich spend
          if SCEN == 'best' then if h.cash + h.bank > 2000000 and st.day % 7 == 0 then for _, id in ipairs{ 'opera', 'waters', 'steamer', 'portrait', 'ball', 'dacha' } do if A.shown(A.by[id]) and try(id) then lg.lux = lg.lux + 1; break end end end
          elseif h.cash + h.bank > 200000 then for _, id in ipairs{ 'opera', 'waters', 'steamer', 'races', 'portrait', 'ball', 'dacha' } do if A.shown(A.by[id]) and try(id) then lg.lux = lg.lux + 1 end end end
          if SCEN == 'best' then
            -- keep enough in hand for a doctor or an operation; the rest earns in the bank
            if h.cash > 60000 and Town.has(t, 'bank') then try('put', nil, h.cash - 30000) end
            if h.cash < 15000 and h.bank > 0 and Town.has(t, 'bank') then try('take', nil, math.min(h.bank, 30000 - h.cash)) end
          elseif h.cash > 1500 and Town.has(t, 'bank') then try('put', nil, h.cash - 800) end
          if SCEN ~= 'best' and h.cash < 100 and h.bank > 0 then try('take', nil, math.min(h.bank, 500)) end
        end
        if not (h.jail or h.army) and not try('sleep_home') then if not try('sleep_inn') then try('sleep_out'); lg.street = lg.street + 1 end end
        turn()
        answer()
        turn()
      end)
      if lg.front then break end
      if not ok then io.stderr:write("life ",life," day ",st.day,": ",tostring(err),"\n"); ERR('day: ' .. tostring(err)); break end
      if os.getenv('ONLY') then lg.trail = lg.trail or {}; table.insert(lg.trail, (st.day - start) .. ':h' .. h.health .. (h.ill and ('/ill' .. h.ill.sev .. 'd' .. (h.ill.days or 0)) or '') .. ' e' .. h.energy .. ' f' .. h.food .. ' $' .. h.cash // 100 .. (h.jail and 'J' or '') .. (h.army and 'A' or '') .. (h.home and h.home.town == h.town and 'H' or '')); if #lg.trail > 30 then table.remove(lg.trail, 1) end end
      if h.job then lg.tiers[h.job.tier] = (lg.tiers[h.job.tier] or 0) + 1 end
      if (st.day - start) % 1680 == 0 then lg.cash[#lg.cash + 1] = (h.cash + h.bank) // 100 end
    end
    -- SAVEOUT=prefix: the life as it ends, for memory.lua LOADSAVE (the heaviest states come from rich, long lives)
    if os.getenv('SAVEOUT') then
      local h0 = st.hero; local dead = h0.dead; h0.dead = nil
      local f = io.open(os.getenv('SAVEOUT') .. life .. '.txt', 'w'); f:write(S.sealed(S.dump(st), 999999)); f:close()
      h0.dead = dead
    end
    local age = Hero.age()
    local d = 'alive'
    if h.dead then d=h.dead.cause or '?' end
    if lg.front then d = 'front' end
    deaths[d] = (deaths[d] or 0) + 1
    local m = total() - m0
    if m ~= 0 then ERR("balance changed by " .. m) end
    if profile then
      local highest=0
      for tier in pairs(lg.tiers) do highest=math.max(highest,tier) end
      local v=h.earnedLife or {0,0}
      local bytes=#S.dump(st)+2
      local gc=_G.__cg or collectgarbage
      gc('collect')
      print('profile',S.Create.level,life,SCEN,age,d,v[1]*1000000.0+v[2]/100,#h.pp,
        #(st.fam and st.fam.kids or {}),highest,countKeys(h.perks),countKeys(h.chapters),
        bytes,distinct,repeats,math.floor(gc('count')),h.arc and 1 or 0,S.Check.n('followed'))
    end
    summary[#summary + 1] = string.format('%2d %d %-10s age %2d %-14s jail %4d army %4d fights %d ill %4d jobless %5d street %4d lux %3d money %s cash/5y %s tiers %s %s', life, year, Town.name(st.towns[1]):sub(1, 10), age, d, lg.jail, lg.army or 0, lg.fights or 0, lg.ill, lg.jobless, lg.street, lg.lux, m == 0 and 'ok' or 'MOVED ' .. m, table.concat(lg.cash, ','), (lg.tiers[1] or 0) .. '/' .. (lg.tiers[2] or 0) .. '/' .. (lg.tiers[3] or 0) .. '/' .. (lg.tiers[4] or 0), 'edu' .. h.edu .. ' enrol' .. (lg.enrol or 0) .. ' house' .. tostring(lg.house) .. ' ran' .. (lg.ran or 0) .. ' mayor' .. (lg.mayorDays or 0) .. ' biz' .. tostring(lg.own) .. ' rec' .. tostring(h.traits and h.traits.record))
    print(SCEN .. ' ' .. summary[#summary] .. ' exam' .. (lg.exam or 0) .. ' cure' .. (lg.cure or 0) .. ' mort' .. tostring(lg.mort) .. ' mworks' .. (lg.mworks or 0) .. ' mpet' .. (lg.mpet or 0) .. ' bill' .. (S.Money and S.Money.bill and S.Money.bill() or 0) // 100 .. ' wealth ' .. (h.cash + h.bank) // 100); io.flush()
    if os.getenv('ONLY') then for k = #st.news, 1, -1 do local e = st.news[k]; print(e[1] - start, S.newsText(e)) end; print(table.concat(lg.trail or {}, ' ')); print('hurt'); for k, v in pairs(h.hurt or {}) do io.write(k, '=', v, ' ') end; print(); print('body', h.ill and h.ill.sev, h.health, S.Body and S.Body.list and #S.Body.list()) end
  end
  ::next::
end
for id,n in pairs(activity) do print("activity",id,n) end
print("secs", os.clock() - clk); print("-- deaths"); for k, v in pairs(deaths) do print(k, v) end
print('-- errors', errN); for k, v in pairs(errs) do print(v, k:sub(1, 200)) end
local list = {}
for k, v in pairs(scenes) do list[#list + 1] = { k, v } end
table.sort(list, function(a, b) return a[2] > b[2] or a[2]==b[2] and a[1]<b[1] end)
print('-- pages seen', #list)
local line = {}
for _, r in ipairs(list) do line[#line + 1] = r[1] .. '=' .. r[2] end
print(table.concat(line, ' '))
if errN > 0 then os.exit(1) end
