-- 12_ui_shell.lua: 480x800 Monochrome E-Ink UI Shell (5-tab Dock, Start/Slots/Heroes, Map, Place, Hero, Deals, Journal, Debug)
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

local UI = { edit = '', lat = false, cap = true, walkMsg = nil }

-- Top status bar (Menu, Date + Clock, Wallet + Energy, Context Turn Button, Battery)
function UI.topBar(onMap)
  V.cut(0, 0, 480, 78)
  local p = V.person
  if V.debug then
    V.ink(0, 0, 480, 34)
    V.cut(8, 5, 134, 24); V.text(10, 7, L('ОТЛАДКА','DEBUG'), 130, 18, true)
    V.hit(0, 0, 150, 34, function() V.debug = false; V.layerKey = nil end)
  else
    local clk = string.format('%02d:%02d', V.hour or 8, V.minute or 0)
    local stat = p and (clk .. '  ·  ' .. V.dollars(p.cash) .. '  ·  ' .. L('Сил ','En ') .. p.energy) or 'Life17'
    V.bold(12, 6, stat, 348, 19)
  end
  local okB, bat = pcall(function() return ctx.device:battery().percent end)
  bat = okB and tonumber(bat) or nil
  if not V.debug then
    V.box(367, 11, 31, 15); V.ink(399, 15, 3, 7)
    if bat then V.ink(370, 14, max(1, fl(25 * bat / 100)), 9) end
    V.text(407, 5, bat and (bat .. '%') or '—', 66, 20, true)
  end
  V.line(0, 35, 479, 35); V.line(0, 77, 479, 77); V.line(60, 36, 60, 77)
  for i = 0, 2 do V.ink(15, 46 + i * 9, 30, 4) end
  V.hit(0, 35, 60, 43, V.go('menu'))

  local wd = V.weekdays()[V.weekday()]
  V.bold(68, 44, wd .. ' ' .. V.stamp(0), 215, 20)
  V.hit(62, 36, 220, 41, V.go('season'))

  if onMap then
    V.card(288, 39, 76, 35, V.go('layers'))
    V.text(290, 45, L('Слои','Layers'), 72, 18, true)
  elseif V.Week then
    V.card(282, 39, 82, 35, function() V.Week.advanceTurn(30) end)
    V.text(284, 45, L('Месяц','Month'), 78, 17, true)
  end
  local hasJob = p and (p.job ~= nil or (V.Politics and V.Politics.mayorCid > 0))
  local actLbl = (onMap and V.sel ~= V.hero and W.routeSteps(V.sel)) and L('В путь','Go')
    or hasJob and L('Неделя','Week') or L('До утра','Next day')
  V.card(368, 39, 106, 35, function() UI.contextTurnAction(onMap) end)
  V.bold(370, 45, actLbl, 102, 18, true)
end

-- 5-Tab Bottom Dock per TZ ("Карта / Место / Герой / Дела / Дневник")
function UI.dock()
  local tabs = V.ru and {'Карта','Место','Герой','Дела','Дневник'} or {'Map','Place','Hero','Affairs','Journal'}
  local targets = {'map', 'place', 'hero', 'deals', 'journal'}
  V.cut(0, 704, 480, 96); V.line(0, 705, 479, 705)
  for i = 1, 5 do
    local x = (i - 1) * 96
    local active = (V.screen == targets[i]) or (i == 1 and V.screen == 'world')
    V.hit(x, 706, 95, 93, function() V.page = 1; V.filter = 1; V.screen = targets[i]; V.layerKey = nil end)
    if active then V.ink(x + 2, 707, 92, 51) end
    V.symbol(x + 46, 730, i, 3, active)
    V.text(x + 2, 764, tabs[i], 92, 18, true)
    if i > 1 then V.line(x, 706, x, 799) end
  end
end

function UI.contextTurnAction(onMap)
  local p = V.person
  if not p or not p.alive then return end
  if onMap and V.sel ~= V.hero and W.routeSteps(V.sel) then
    V.screen = 'trip'
    return
  end
  if App.mods.time_week and App.mods.time_week.advanceTurn then
    App.mods.time_week.advanceTurn()
    return
  end
  -- Fallback Stage-1A single-day rest & sleep transaction
  App.tx(function()
    local cid = W.S(V.hero)
    local shelter = (cid and (p.housing == 'relatives' or p.housing == 'rent' or p.housing == 'own')) and 'home'
      or p.tent and 'tent' or 'open'
    Hero.sleepNight(p, shelter)
    local d, m, y = V.future(1)
    local prevY = V.year
    V.day = d; V.date(m); V.year = y; V.elapsed = V.elapsed + 1; V.hour = 8
    if V.year > prevY then App.emit('year_end', V.year) end
    if Store then
      Store.pushPagedEntry(V.logbook, 'logPages', 'lg',
        V.stamp(0) .. ' · ' .. W.shortPlace(V.hero) .. ' · ' .. L('Ночлег, энергия ', 'Rested, energy ') .. p.energy)
    end
  end)
end

-- START SCREEN + MULTI-SLOT & HERO ROSTER SCREENS
local function drawStart()
  local idx = Store and Store.loadIndex()
  V.header('LIFE 17   /   ' .. App.ver)
  V.icon(240, 134, 2)
  V.bold(8, 224, L('Симулятор жизни','Life Simulator'), 464, 29, true)
  local lastS = idx and idx.slots[idx.lastSlot or 0]
  if lastS then
    V.btn(8, 276, 464, 66, L('Продолжить: ','Continue: ') .. lastS.heroName .. ' · ' .. lastS.dateStr, function()
      Store.loadSlot(lastS.sid)
    end)
  end
  V.btn(8, 350, 228, 60, L('Новая игра (RU)','New game (RU)'), function() V.ru = true; V.draft = ''; V.screen = 'new' end)
  V.btn(244, 350, 228, 60, 'New game (EN)', function() V.ru = false; V.draft = ''; V.screen = 'new' end)
  V.btn(8, 418, 228, 60, L('Сохранения','Save slots'), V.go('slots'))
  V.btn(244, 418, 228, 60, L('Персонажи / Миры','Heroes / Worlds'), V.go('roster'))
  if idx and idx.hasLegacy11 then
    V.btn(8, 486, 464, 58, L('Перенести мир 1.1 (#','Import 1.1 save (#') .. tostring(idx.legacySeed) .. ')', V.go('import11'))
  else
    V.btn(8, 486, 464, 58, L('Быстрый старт (Ольха, 1932)','Quick start (1932, 30x20)'), function()
      V.sizeId, V.pending, V.nn, V.nd, V.start = 1, 1, 2, 3, 1932
      V.draft = '17'; Hero.reroll(); V.screen = 'creator'
    end)
  end
  V.btn(8, 712, 464, 72, L('Диагностика памяти','Diagnostics & GC'), V.go('diagnostics'))
end

local function drawImport11()
  V.header(L('Совместимость с 1.1', 'Import 1.1 Save'))
  V.wrap(L('Найдено сохранение версии 1.1. Оригинальный файл останется нетронутым. Выберите режим продолжения:',
           'A 1.1 save was found. Your original save stays untouched. Choose how to continue:'), 84)
  V.btn(8, 240, 464, 72, L('Перейти в Симулятор жизни','Start Life Simulator in this world'), function()
    Store.importLegacy11(true, 1)
  end)
  V.btn(8, 328, 464, 72, L('Открыть в режиме Атласа 1.1','Continue in 1.1 Atlas mode'), function()
    Store.importLegacy11(false, 2)
  end)
  V.bottom(V.go('start'))
end

local function drawSlots()
  local idx = Store.loadIndex()
  V.header(L('Слоты сохранений (SD)', 'SD Save Slots'))
  local hasWorld = W.Cities() and #W.Cities() > 0
  for sid = 0, 5 do
    local y = 70 + sid * 92
    local s = idx.slots[sid]
    local tag = sid == 0 and L('[Авто] ', '[Auto] ') or ('#' .. sid .. ' ')
    V.card(8, y, 464, 84)
    if s then
      V.bold(18, y + 8, tag .. s.heroName .. '  ($' .. s.money .. ')', 310, 20)
      V.text(18, y + 36, s.dateStr .. ' · ' .. s.placeName, 310, 18)
      V.btn(334, y + 8, 130, 34, L('Загрузить','Load'), function() Store.loadSlot(sid) end)
      if hasWorld and sid > 0 then
        V.btn(334, y + 44, 130, 34, L('Записать','Save'), function() Store.saveSlot(sid, true) end)
      end
    else
      V.text(18, y + 26, tag .. L('Пустой слот', 'Empty slot'), 300, 20)
      if hasWorld and sid > 0 then
        V.btn(334, y + 18, 130, 48, L('Сохранить','Save here'), function() Store.saveSlot(sid, true) end)
      end
    end
  end
  V.bottom(V.go(hasWorld and 'menu' or 'start'))
end

local function drawRoster()
  local idx = Store.loadIndex()
  V.header(L('Персонажи и Миры (SD)', 'Saved Heroes & Worlds'))
  V.tabs({L('Персонажи','Heroes'), L('Миры','Worlds'), L('Биографии','Biographies')})
  local row = 0
  if V.filter == 1 then
    for hid = 1, idx.nextHid do
      local h = idx.heroes[hid]
      if h and row < 5 then
        local y = 216 + row * 82; row = row + 1
        V.card(8, y, 464, 74)
        V.bold(18, y + 8, h.name .. ' (' .. h.age .. L(' л.',' y') .. ')', 300, 20)
        local st = h.stats
        V.text(18, y + 38, string.format('S%d E%d D%d I%d C%d P%d', st[1],st[2],st[3],st[4],st[5],st[6]), 300, 18)
        V.btn(326, y + 12, 138, 50, L('Играть','Play'), function()
          V.candidate = Store.loadHeroTemplate(hid)
          V.draft = ''; V.screen = 'new'
        end)
      end
    end
    if row == 0 then V.text(16, 330, L('Сохранённых героев пока нет (сохраните в редакторе)','No saved heroes yet (save in creator)'), 448, 19, true) end
  elseif V.filter == 2 then
    for wid = 1, idx.nextWid do
      local w = idx.worlds[wid]
      if w and row < 5 then
        local y = 216 + row * 82; row = row + 1
        V.card(8, y, 464, 74)
        V.bold(18, y + 8, w.label .. '  ·  ' .. w.baseYear, 300, 20)
        V.text(18, y + 38, L('Стран: ','Countries: ') .. w.nations .. ' · ' .. L('Размер ','Size ') .. w.sizeId, 300, 18)
        V.btn(326, y + 12, 138, 50, L('Выбрать','Use world'), function()
          V.draft = tostring(w.seed); V.pending = w.sizeId; V.mode = w.profile
          V.nn = w.nations; V.nd = w.density; V.pendingChance = w.chance; V.start = w.baseYear
          Hero.reroll(); V.screen = 'creator'
        end)
      end
    end
    if row == 0 then V.text(16, 330, L('Миры появятся после создания первой игры','Worlds appear after starting a game'), 448, 19, true) end
  else
    for i = #idx.bios, max(1, #idx.bios - 4), -1 do
      local b = idx.bios[i]
      if b then
        local y = 216 + row * 82; row = row + 1
        V.card(8, y, 464, 74)
        V.bold(18, y + 8, b.name .. ' (' .. b.years .. ')', 440, 20)
        V.text(18, y + 38, b.epitaph, 440, 18)
      end
    end
    if row == 0 then V.text(16, 330, L('Завершённых биографий пока нет','No completed biographies yet'), 448, 19, true) end
  end
  V.bottom(V.go(W.Cities() and #W.Cities() > 0 and 'menu' or 'start'))
end

-- NEW WORLD CONFIGURATOR (TZ: Start year restricted to 1910..2005!)
local function drawNewWorld()
  V.draft = V.draft or ''
  V.mode = V.mode or 1
  V.start = clamp(V.start or 1932, App.cfg.minStartYear, App.cfg.maxStartYear)
  V.header(L('Новый мир', 'New World'))
  V.info(0, L('Код мира: ', 'World code: ') .. (V.draft == '' and L('случайный', 'random') or V.draft))
  for k = 1, 10 do
    local v = k % 10
    V.btn(8 + (k - 1) % 5 * 93, 112 + fl((k - 1) / 5) * 66, 92, 64, v, function()
      if #V.draft < 8 then V.draft = V.draft .. v end
    end)
  end
  V.btn(8, 250, 175, 52, L('Стереть','Clear'), function() V.draft = '' end)
  V.btn(186, 250, 286, 52, L('События: ','Events: ') .. V.pendingChance .. '%', function()
    V.pendingChance = ({[3]=6,[6]=10,[10]=15,[15]=3})[V.pendingChance] or 6
  end)
  V.btn(8, 308, 464, 52, L('Климат: ','Climate: ') .. W.profiles()[V.mode], function() V.mode = V.mode % 4 + 1 end)
  local dims = ({{30,20},{40,30},{50,40},{60,50}})[V.pending or 1]
  V.btn(8, 366, 464, 52, L('Карта: ','Map: ') .. dims[1] .. 'x' .. dims[2] .. ' (' .. (dims[1]*dims[2]) .. ' hex)', function()
    V.pending = (V.pending or 1) % 4 + 1
  end)
  V.btn(8, 424, 224, 52, L('Страны: ','Countries: ') .. V.nn, function() V.nn = V.nn % 6 + 1 end)
  V.btn(236, 424, 236, 52, L('Города: ','Towns: ') .. V.nd, function() V.nd = V.nd == 2 and 3 or V.nd == 9 and 2 or V.nd + 2 end)
  for i, delta in ipairs({-10, -1, 1, 10}) do
    local x = ({8, 86, 318, 396})[i]
    V.btn(x, 486, 76, 56, (delta > 0 and '+' or '') .. delta, function()
      V.start = clamp(V.start + delta, App.cfg.minStartYear, App.cfg.maxStartYear)
    end)
  end
  V.bold(164, 500, tostring(V.start), 152, 24, true)
  V.hit(164, 486, 152, 56, function() V.start = V.start == 1910 and 2005 or 1932 end)
  V.btn(8, 558, 464, 72, L('Настроить героя  >','Configure Hero  >'), function()
    if not V.candidate then Hero.reroll() end
    V.screen = 'creator'
  end)
  V.bottom(V.go(W.Cities() and #W.Cities() > 0 and 'map' or 'start'))
end

-- 6-ATTRIBUTE HERO CREATOR + SAVE TO HEROES ROSTER + ON-SCREEN KEYBOARD
local function drawCreator()
  local p = V.candidate or Hero.reroll()
  local left = Hero.freePoints(p)
  V.header(L('Редактор героя', 'Hero Creator'))
  V.card(8, 66, 464, 114)
  Hero.portrait(18, 70, p.sex, 4)
  V.bold(130, 74, p.name, 210, 22)
  V.text(130, 104, (p.sex == 1 and L('Муж.','Male') or L('Жен.','Female')) .. ' · ' .. p.age .. L(' лет · ',' y · ') .. V.start, 210, 18)
  V.btn(130, 134, 165, 40, L('Имя','Edit name'), function() UI.edit = p.name; UI.lat = not V.ru; UI.cap = true; V.screen = 'letter' end)
  V.btn(300, 134, 164, 40, L('В картотеку','Save hero'), function()
    Store.saveHeroTemplate(p, V.start .. '')
  end)

  V.btn(8, 186, 148, 48, L('Случайно','Random'), Hero.reroll)
  V.btn(160, 186, 148, 48, L('Пол','Sex'), function() p.sex = 3 - p.sex; if not p.custom then Hero.rollName(p) end end)
  V.btn(312, 186, 78, 48, '-1 ' .. L('г','y'), function() p.age = clamp(p.age - 1, 18, 65) end)
  V.btn(394, 186, 78, 48, '+1 ' .. L('г','y'), function() p.age = clamp(p.age + 1, 18, 65) end)

  local snames = Hero.statNames()
  for i = 1, 6 do
    local y = 242 + (i - 1) * 58
    V.text(14, y + 14, snames[i], 196, 20)
    V.btn(216, y, 64, 52, '−', function() p.stats[i] = max(1, p.stats[i] - 1) end)
    V.bold(284, y + 13, p.stats[i] .. ' / 10', 118, 21, true)
    V.btn(406, y, 66, 52, '+', function() if left > 0 and p.stats[i] < 9 then p.stats[i] = p.stats[i] + 1 end end)
  end
  V.text(12, 594, L('Свободно очков: ','Free points: ') .. left .. L('   ·   Багаж до ','   ·   Max ') .. (6 + 2 * p.stats[1]) .. L(' кг',' kg'), 456, 19, true)
  V.btn(8, 632, 144, 72, L('Назад','Back'), V.go('new'))
  V.btn(158, 632, 314, 72, L('Начать жизнь  >','Start Life  >'), function()
    V.seed = tonumber(V.draft) or (1 + (V.now() * 7919 + 74219) % 999999)
    V.profile = V.mode or 1; V.chance = V.pendingChance or 6
    V.nations = V.nn or 3; V.density = V.nd or 5
    V.base = V.start or 1932; V.year = V.base; V.date(7); V.day = 1; V.hour = 8; V.elapsed = 0
    V.atlasMode = false; V.debug = false; V.logbook = {}; V.logPages = 0; V.pressPages = 0
    W.resize(V.pending or 1)
    W.gen()
    Hero.spawn(p)
    W.updateRoutes()
    V.dirty = true
    Store.saveSlot(0, true)
    V.screen = 'place' -- TZ: Open "О городе" / Place immediately upon arrival/start!
  end)
end

local function drawKeyboard()
  V.header(L('Имя персонажа', 'Character Name'))
  V.card(10, 74, 460, 66)
  V.bold(18, 94, UI.edit .. '_', 444, 24, true)
  local lo = UI.lat and 'abcdefghijklmnopqrstuvwxyz' or 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
  local up = UI.lat and 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' or 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
  local alpha = UI.cap and up or lo
  local step = UI.lat and 1 or 2
  local function addCh(ch)
    local _, len = UI.edit:gsub('[^\128-\191]', '')
    if len < 24 then UI.edit = UI.edit .. ch; UI.cap = (ch == ' ' or ch == '-') end
  end
  for j = 1, #alpha / step do
    local ch = alpha:sub(1 + (j - 1) * step, j * step)
    V.btn(6 + ((j - 1) % 7) * 67, 156 + fl((j - 1) / 7) * 68, 66, 66, ch, function() addCh(ch) end)
  end
  V.btn(8, 510, 102, 60, UI.lat and 'АБВ' or 'ABC', function() UI.lat = not UI.lat end)
  V.btn(114, 510, 96, 60, UI.cap and 'abc' or 'ABC', function() UI.cap = not UI.cap end)
  V.btn(214, 510, 168, 60, L('Пробел','Space'), function() addCh(' ') end)
  V.btn(386, 510, 86, 60, '-', function() addCh('-') end)
  V.btn(8, 576, 224, 60, L('Очистить','Clear'), function() UI.edit = ''; UI.cap = true end)
  V.btn(238, 576, 234, 60, L('Удалить','Del'), function()
    UI.edit = UI.edit:gsub('[^\128-\191][\128-\191]*$', '')
  end)
  V.btn(8, 646, 168, 68, L('Отмена','Cancel'), V.go('creator'))
  V.btn(182, 646, 290, 68, L('Готово','Done'), function()
    local s = UI.edit:match('^%s*(.-)%s*$')
    if s ~= '' and V.candidate then V.candidate.name = s; V.candidate.custom = true end
    V.screen = 'creator'
  end)
end

-- TAB 1: MAP & WORLD OVERVIEW
local function drawMapScreen()
  local big = (V.screen == 'world')
  W.prepare()
  W.showmap(big)
  UI.topBar(true)
  for idx, act in ipairs({V.go('map'), V.go('world'), function() V.sel = V.hero; V.center = V.hero; V.layerKey = nil end}) do
    local y = 376 + 48 * idx
    V.cut(424, y, 50, 44); V.card(424, y, 49, 43, act)
    V.text(425, y + 6, idx == 1 and '+' or idx == 2 and '−' or '17', 48, 22, true)
  end
  V.cut(0, 576, 480, 128); V.card(7, 580, 466, 118)
  if W.drawMiniIcon then W.drawMiniIcon(V.sel, 38, 636) end
  V.line(68, 590, 68, 688)
  local t = W.city(V.sel)
  local cid = W.S(V.sel)
  V.bold(78, 588, t and W.title(t) or W.name(V.sel), 222, 22)
  local pub = (t and cid and Know and Know.publicSummary) and Know.publicSummary(cid) or nil
  local subInfo = pub and pub.mapSub or (t and ((t.ghost and L('Руины','Ruins') or L('Поселение','Settlement'))) or (W.temp(V.sel) .. '  ·  #' .. V.sel))
  V.text(78, 620, subInfo, 222, 16)
  local stp = W.routeSteps(V.sel)
  local badge = (pub and pub.badge and pub.badge ~= '') and (' · ' .. pub.badge) or ''
  V.text(78, 652, V.sel == V.hero and (L('Вы здесь','Here') .. badge)
    or (stp and stp > 0) and (stp .. L(' ш.',' st') .. badge) or (L('Вокзал/море','Transit') .. badge), 222, 15)
  V.btn(306, 586, 160, 50, t and L('О городе >','Town >') or L('Осмотр >','Inspect >'), function()
    if cid == W.S(V.hero) then V.screen = 'place' else V.screen = 'inspect' end
  end)
  V.btn(306, 640, 160, 50, V.sel == V.hero and L('Место >','Here >') or L('Маршрут >','Route >'), function()
    V.screen = V.sel == V.hero and 'place' or 'trip'
  end)
  UI.dock()
end

-- INTERACTIVE "КУДА ПОЙТИ" VENUE & STROLL MENU (Гулять / Расспросить / Кафе / Бар / Ресторан / Парк)
local function addTimeMinutes(mins)
  V.minute = (V.minute or 0) + mins
  while V.minute >= 60 do V.minute = V.minute - 60; V.hour = min(23, (V.hour or 8) + 1) end
end

local function drawWalkMenuScreen()
  local p = V.person; local cid = W.S(V.hero); local t = W.city(V.hero)
  if not cid or not t then V.screen = 'place'; return end
  V.header(L('Пойти в город · ', 'Go Out · ') .. W.title(t) .. string.format(' (%02d:%02d)', V.hour or 8, V.minute or 0))

  -- Always display immediate vivid feedback card at top!
  V.card(8, 66, 464, 106)
  local msg = UI.walkMsg or L('Выберите, куда заглянуть: прогулка по вывескам, разговор с прохожими, обед в кафе, вечер в баре или ресторан.',
                              'Choose where to go: walk downtown signs, ask locals, eat at the cafe, unwind at a bar, or dine out.')
  V.wrap(msg, 76, 444, 21)

  -- 1. Walk downtown & read signs
  V.btn(8, 182, 464, 58, L('Гулять по центру и читать вывески (1 ч)', 'Walk downtown & read street signs (1h)'), function()
    if p.energy < 5 then UI.walkMsg = L('Вы слишком устали для пешей прогулки — отдохните.', 'Too tired to walk — get some rest.'); return end
    App.tx(function()
      addTimeMinutes(60); p.energy = max(0, p.energy - 4); p.mood = clamp((p.mood or 60) + 3, 0, 100)
      local wkRent = (V.Items and V.Items.weeklyRoomRent and V.Items.weeklyRoomRent(t)) or 8
      Know.record(cid, 'rent', '$' .. wkRent .. L('/нед','/wk'), L('вывеска','street sign'), true)
      local wage = Civic.meanWeeklyWage(t) or 20
      local jobNote = t.now > 0 and (W.product(t, 1) .. ' ~$' .. wage .. L('/нед','/wk')) or (L('Подработка ~$','Odd jobs ~$') .. round(wage * 0.6) .. L('/нед','/wk'))
      Know.record(cid, 'jobs', jobNote, L('объявление','notice board'), true)
      UI.walkMsg = L('Прошлись по главной улице: комнаты сдают по $' .. wkRent .. '/нед, на доске объявлений — ' .. jobNote .. '. (Записано в Блокнот)',
                     'Walked Main Street: rooms rent for $' .. wkRent .. '/wk; job board lists ' .. jobNote .. '. (Saved to Notebook)')
    end)
  end)

  -- 2. Ask passers-by / locals
  V.btn(8, 248, 464, 58, L('Расспросить местных жителей (30 мин)', 'Ask local passers-by (30m)'), function()
    if p.energy < 3 then UI.walkMsg = L('Нет сил — пора отдохнуть.', 'Too exhausted right now.'); return end
    App.tx(function()
      addTimeMinutes(30); p.energy = max(0, p.energy - 2)
      local ppl = V.Social and V.Social.townPeople and V.Social.townPeople(cid) or {}
      local npc = ppl[((V.hour or 8) % max(1, #ppl)) + 1]
      local npcName = npc and npc.name or Civic.mayor({ originId = cid * 7 + (V.day % 5) })
      Know.addContact(npcName, npc and npc.role or L('житель','resident'), cid, 6)
      local hasDoc = t.services and t.services[3] and t.services[3].open > 0
      local docMsg = hasDoc and L('больница работает (осмотр от $6)', 'clinic is open (from $6)') or L('своей больницы нет, ездят к соседям', 'no open clinic here')
      Know.record(cid, 'clinic', docMsg, npcName, false)
      UI.walkMsg = L('Разговорились на улице (' .. npcName .. '): «Глава у нас — ' .. Civic.mayor(t) .. ', а ' .. docMsg .. '. Заглядывай во вкладку Люди!»',
                     'Spoke with ' .. npcName .. ': "Our mayor is ' .. Civic.mayor(t) .. ', and ' .. docMsg .. '."')
    end)
  end)

  -- 3. Cafe / Diner ($2)
  V.btn(8, 314, 228, 58, L('Кафе / Столовая ($2)', 'Cafe / Diner ($2)'), function()
    if p.cash < 2 then UI.walkMsg = L('В кошельке меньше $2.', 'Need $2 for the cafe.'); return end
    App.tx(function()
      p.cash = p.cash - 2; addTimeMinutes(45)
      p.satiety = clamp(p.satiety + 42, 0, 100); p.mood = clamp(p.mood + 6, 0, 100)
      UI.walkMsg = L('Горячий обед в кафе (+42 сытости, +6 настроения). За соседним столиком обсуждали вакансии и цены.',
                     'Had a warm lunch at the cafe (+42 food, +6 mood).')
    end)
  end)

  -- 4. Evening Bar ($4 -> relieves stress & makes acquaintances!)
  V.btn(244, 314, 228, 58, L('Зайти в бар ($4)', 'Visit Bar ($4)'), function()
    if p.cash < 4 then UI.walkMsg = L('Нужно $4 для бара.', 'Need $4 for the bar.'); return end
    App.tx(function()
      p.cash = p.cash - 4; addTimeMinutes(90)
      p.stress = max(0, (p.stress or 0) - 16); p.mood = clamp(p.mood + 12, 0, 100); p.satiety = clamp(p.satiety + 15, 0, 100)
      local ppl = V.Social and V.Social.townPeople and V.Social.townPeople(cid) or {}
      if ppl[4] then Know.addContact(ppl[4].name, ppl[4].role, cid, 10) end
      UI.walkMsg = L('Посидели вечером в баре (-16 напряжения, +12 настроения) и перекинулись парой слов с завсегдатаями!',
                     'Unwound at the bar (-16 stress, +12 mood) and met local regulars!')
    end)
  end)

  -- 5. Restaurant ($9 -> great meal, mood & town fame!)
  V.btn(8, 380, 228, 58, L('Ресторан ($9)', 'Restaurant ($9)'), function()
    if t.class < 2 then UI.walkMsg = L('В маленькой деревне нет ресторана — только кафе.', 'No restaurant in a small village — try the cafe.'); return end
    if p.cash < 9 then UI.walkMsg = L('Нужно $9 для ужина в ресторане.', 'Need $9 for restaurant.'); return end
    App.tx(function()
      p.cash = p.cash - 9; addTimeMinutes(90)
      p.satiety = clamp(p.satiety + 65, 0, 100); p.mood = clamp(p.mood + 18, 0, 100); p.stress = max(0, (p.stress or 0) - 14)
      if V.Politics and V.Politics.addFame then V.Politics.addFame(cid, 2) end
      UI.walkMsg = L('Прекрасный ужин в ресторане (+65 сытости, +18 настроения, +2 к известности в городе)!',
                     'Fine dinner at the restaurant (+65 food, +18 mood, +2 town fame)!')
    end)
  end)

  -- 6. Park / Riverfront stroll (Free -> calms nerves)
  V.btn(244, 380, 228, 58, L('Парк / Сквер (0$)', 'Town Park ($0)'), function()
    App.tx(function()
      addTimeMinutes(60); p.stress = max(0, (p.stress or 0) - 10); p.mood = clamp(p.mood + 7, 0, 100)
      UI.walkMsg = L('Прогулялись на свежем воздухе в парке (-10 напряжения, +7 настроения).',
                     'Enjoyed fresh air in the park (-10 stress, +7 mood).')
    end)
  end)

  -- Quick jump to Shops or People right from here!
  V.btn(8, 452, 228, 56, L('Магазины >', 'Shops >'), function() V.page = 1; V.err = nil; V.screen = 'shop' end)
  V.btn(244, 452, 228, 56, L('Люди города >', 'Town People >'), function() V.filter = 3; V.screen = 'place' end)

  V.bottom(V.go('place'))
end

local function drawCityMoreHub()
  local cid = W.S(V.hero); local t = W.city(V.hero)
  if not cid or not t then V.screen = 'place'; return end
  V.header(L('Транспорт, пресса, бизнес и клуб · ', 'City Hub · ') .. W.title(t))
  local items = {}
  if App.screens.transit then items[#items + 1] = { L('Вокзал, билеты, личный транспорт и автостоп', 'Station, tickets, vehicles & hitchhiking'), function() V.filter = 1; V.err = nil; V.screen = 'transit' end } end
  if App.screens.press then items[#items + 1] = { L('Газетный киоск и архив прессы ($1)', 'Newspaper stand & press ($1)'), function() V.err = nil; V.screen = 'press' end } end
  if App.screens.business then items[#items + 1] = { L('Своё дело: от ларька до завода', 'Own Business: stall to factory'), function() V.filter = (V.Biz and #V.Biz.firms > 0) and 1 or 2; V.err = nil; V.screen = 'business' end } end
  if App.screens.underworld then items[#items + 1] = { L('Клуб: ставки на матчи, частные займы и подполье', 'Club: sports betting, private loans & syndicate'), function() V.filter = 1; V.err = nil; V.screen = 'underworld' end } end
  for i, it in ipairs(items) do
    V.btn(8, 86 + (i - 1) * 76, 464, 66, it[1], it[2])
  end
  V.bottom(V.go('place'))
end

-- TAB 2: PLACE ("Место" — Clear 2x4 City Hub Grid + "О городе" + "Люди")
local function drawPlaceScreen()
  UI.topBar(false)
  local p = V.person
  local cid = W.S(V.hero)
  local t = W.city(V.hero)
  if not t then
    V.bold(16, 88, W.name(V.hero), 448, 25)
    V.text(16, 122, L('Лагерь в пути · ','Camp on the road · ') .. W.temp(V.hero), 448, 19)
    V.btn(8, 180, 464, 60, L('Короткий привал (2 ч, +12 энергии)','Short rest (2h, +12 energy)'), function()
      App.tx(function() p.energy = clamp(p.energy + 12, 0, 100); V.hour = (V.hour + 2) % 24 end)
    end)
    V.btn(8, 250, 464, 60, p.tent and L('Ночевать в палатке (+48 эн.)','Sleep in tent (+48 en.)') or L('Ночёвка под небом (+24 эн.)','Sleep outdoors (+24 en.)'), function()
      UI.contextTurnAction(false)
    end)
    if App.screens.transit then
      V.btn(8, 320, 464, 60, L('Автостоп / Проверить транспорт','Hitchhike / Check vehicle'), function() V.filter = 3; V.screen = 'transit' end)
    end
    UI.dock(); return
  end
  Know.onArrive(cid)
  local pubHere = Know.publicSummary and Know.publicSummary(cid) or nil
  local subHdr = pubHere and (pubHere.popStr .. ' · ' .. pubHere.econTag) or (t.class == 1 and L('Деревня','Village') or L('Город','City'))
  V.bold(16, 84, W.title(t) .. '  ·  ' .. subHdr, 448, 21)
  V.tabs({L('Куда пойти','Places'), L('О городе','Impression'), L('Люди','People')})

  if V.filter == 1 then
    -- Clean 2x4 Tile Grid of all City Districts (Zero pagination clutter!)
    local tiles = {
      { L('Пойти гулять / Кафе','Walk / Cafe / Bar'),   L('Улицы, кафе, бар, опрос','Stroll, dine, ask locals'), function() V.err = nil; V.screen = 'go_walk' end },
      { L('Работа и карьера','Jobs & Career'),          (V.Jobs and V.Jobs.current) and ('$' .. V.Jobs.current.weeklyPay .. L('/нед','/wk')) or L('Ремёсла, ВУЗ, Ратуша','Trades & white-collar'), function() V.filter = 1; V.err = nil; V.screen = 'jobs' end },
      { L('Магазины и вещи','Shops & Gear'),            L('Еда, одежда, сумки','Food, clothes, bags'), function() V.page = 1; V.err = nil; V.screen = 'shop' end },
      { L('Жильё ($/нед)','Housing ($/wk)'),            (V.Items and V.Items.lease) and ('$' .. (V.Items.lease.weekly or 8) .. L('/нед','/wk')) or L('Комната, дом, склад','Rent, buy, storage'), function() V.err = nil; V.screen = 'housing' end },
      { L('Учёба и Кредиты','Study & Bank'),            L('Школа, ВУЗ, займы','Courses, diplomas, loans'), function() V.filter = 1; V.err = nil; V.screen = 'edu_law' end },
      { L('Больница и врач','Hospital & Care'),         L('Осмотр и лечение','Doctor & recovery'), function() V.err = nil; V.screen = 'clinic' end },
      { L('Ратуша и Выборы','Town Hall / Mayor'),       (V.Politics and V.Politics.mayorCid == cid) and L('Кабинет Мэра!','Your Mayor Office!') or L('Политика, пост мэра','Politics & elections'), function() V.err = nil; V.screen = 'politics' end },
      { L('Вокзал / Бизнес','Transit / Biz / Club'),    L('Билеты, дело, ставки','Trains, firms, club'), function() V.err = nil; V.screen = 'city_more' end },
    }
    for idx, tl in ipairs(tiles) do
      local col = (idx - 1) % 2; local row = fl((idx - 1) / 2)
      local x = 8 + col * 234; local y = 204 + row * 116
      V.card(x, y, 228, 106, tl[3])
      V.bold(x + 12, y + 18, tl[1], 204, 19)
      V.text(x + 12, y + 54, tl[2], 204, 16)
    end
  elseif V.filter == 2 then
    local themes = Know.verbalThemes(t)
    for i = 1, #themes do
      local y = 210 + (i - 1) * 116
      V.card(8, y, 464, 108)
      V.bold(18, y + 6, themes[i][1], 440, 19)
      V.wrap(themes[i][2], y + 34, 436, 23)
    end
  else
    V.btn(8, 206, 464, 52, L('Ратуша · Мэр: ','Town Hall · Mayor: ') .. Civic.mayor(t), function()
      Know.record(cid, 'mayor', Civic.mayor(t), L('приёмная','town hall'), true)
      if App.screens.politics then V.err = nil; V.screen = 'politics' elseif App.screens.mayor then V.screen = 'mayor' end
    end)
    if V.Social and V.Social.townPeople then
      local ppl = V.Social.townPeople(cid)
      for i = 1, min(5, #ppl) do
        local npc = ppl[i]
        local y = 266 + (i - 1) * 84
        V.card(8, y, 464, 78)
        V.bold(16, y + 6, npc.name .. ' · [' .. npc.place .. ']', 316, 18)
        V.text(16, y + 32, npc.role, 316, 16)
        V.text(16, y + 54, V.Social.friendTier(npc.trust) .. ' (' .. npc.trust .. '/100)', 316, 15)
        V.btn(334, y + 14, 128, 50, L('Говорить','Talk'), function() V.Social.openTalk(npc) end)
      end
    end
  end
  UI.dock()
end

-- TAB 3: HERO ("Герой" — Explicit Job & Position Card + Clear Human-Readable Passport, Skills, Bag, Story)
local function drawHeroScreen()
  UI.topBar(false)
  local p = V.person
  local eduNamesRu = {'Грамотность (1/4)','Школа (2/4)','Колледж (3/4)','Университет (4/4)'}
  local eduNamesEn = {'Literacy (1/4)','School (2/4)','College (3/4)','University (4/4)'}
  V.bold(16, 84, p.name .. ' · ' .. Hero.age(p) .. L(' л. · ',' y · ') .. (V.ru and eduNamesRu or eduNamesEn)[p.edu or 1], 448, 21)
  V.tabs({L('Паспорт','Summary'), L('Дело/Проф.','Career/Biz'), L('Сумка','Bag'), L('Досье','Story')})

  if V.filter == 1 then
    -- 1. EXPLICIT CURRENT JOB, POSITION & RENT CARD!
    local j = V.Jobs and V.Jobs.current
    local isMayor = V.Politics and V.Politics.mayorCid > 0
    local homeStr = p.housing == 'relatives' and L('У родных ($0/нед)','Relatives ($0/wk)')
      or (p.housing == 'rent' and V.Items and V.Items.lease) and (L('Аренда $','Rent $') .. (V.Items.lease.weekly or 8) .. L('/нед','/wk'))
      or p.housing == 'own' and L('Свой дом','Owned home')
      or L('Нет жилья','No address')

    local illTxt = (p.illness or 0) == 0 and L('Здоров','Healthy') or Hero.illName(p.illness)
    V.card(8, 200, 464, 114)
    if isMayor then
      local mt = W.Cities()[V.Politics.mayorCid]
      V.bold(16, 208, L('Должность: Мэр г. ','Position: Mayor of ') .. (mt and W.title(mt) or ''), 326, 18)
      V.text(16, 236, L('Выборный глава города · $','Elected Mayor · $') .. V.Politics.mayorSalary() .. L('/нед','/wk'), 326, 17)
      V.text(16, 262, L('Жильё: ','Housing: ') .. homeStr .. '  ·  ' .. illTxt, 326, 16)
      V.btn(342, 220, 120, 68, L('Мэрия >','Office >'), V.go('politics'))
    elseif j then
      local jt = W.Cities()[j.cid]
      V.bold(16, 208, (j.posTitle or L('Сотрудник','Worker')) .. ' · ' .. (V.Jobs.tierLabel(j.tier or 1)), 326, 17)
      V.text(16, 234, j.employer .. ' (' .. (jt and W.title(jt) or '') .. ')', 326, 16)
      V.text(16, 258, '$' .. j.weeklyPay .. L('/нед · Смен ','/wk · Shifts ') .. j.shiftsDone .. '/5 · ' .. homeStr, 326, 16)
      V.text(16, 282, L('Стаж: ','Tenure: ') .. (p.weeksExp or 0) .. L(' нед. · ',' wk · ') .. illTxt, 326, 15)
      V.btn(342, 224, 120, 66, L('Карьера >','Job >'), function() V.filter = 1; V.screen = 'jobs' end)
    else
      V.bold(16, 208, L('Работа: Не трудоустроен', 'Job: Unemployed'), 320, 18)
      V.text(16, 236, L('Позиция: без постоянного места', 'Position: no active contract'), 320, 16)
      V.text(16, 262, L('Жильё: ','Housing: ') .. homeStr .. '  ·  ' .. illTxt, 320, 16)
      if W.S(V.hero) then
        V.btn(336, 222, 126, 66, L('Вакансии','Jobs >'), function() V.filter = 1; V.screen = 'jobs' end)
      end
    end

    -- 2. Four Clear Human-Word Condition Bars
    local enWord = p.energy >= 70 and L('Бодр','Fresh') or p.energy >= 35 and L('Норма','Okay') or L('Устал','Tired')
    local satWord = p.satiety >= 65 and L('Сыт','Fed') or p.satiety >= 30 and L('Проголодался','Hungry') or L('Голод!','Starving!')
    local calm = clamp(100 - (p.stress or 0), 0, 100)
    local calmWord = calm >= 65 and L('Спокоен','Calm') or calm >= 35 and L('Напряжён','Tense') or L('Выгорание!','Burnout!')

    V.bar(330, L('Здоровье','Health'), p.health, 100)
    V.bar(378, L('Бодрость (','Energy (') .. enWord .. ')', p.energy, 100)
    V.bar(426, L('Сытость (','Food (') .. satWord .. ')', p.satiety, 100)
    V.bar(474, L('Покой (','Peace (') .. calmWord .. ')', calm, 100)

    if (p.rations or 0) > 0 and p.satiety < 95 then
      V.btn(8, 526, 228, 50, L('Съесть паёк (ост. ','Eat ration (') .. p.rations .. ')', function()
        App.tx(function() p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 40, 0, 100) end)
      end)
      if App.screens.clinic then V.btn(244, 526, 228, 50, L('Где лечиться?','Find Doctor'), V.go('clinic')) end
    elseif App.screens.clinic then
      V.btn(8, 526, 464, 50, L('Где лечиться? (поиск врача и больниц)', 'Where to get treated? (find clinic)'), V.go('clinic'))
    end

    -- Clear, actionable hint explaining WHAT restores each bar right now!
    local tip
    if (p.illness or 0) > 0 then
      tip = L('Совет: вы больны! Сон и еда болезнь не снимут — идите в больницу или примите лекарство в «Сумке».',
              'Tip: You are ill! Visit a hospital doctor or take medicine from your Bag.')
    elseif p.energy < 45 then
      tip = (p.housing == 'none' and not p.tent)
        and L('Совет: мало сил! На улице сон даёт лишь +24 бодрости. Снимите комнату/общежитие («Место -> Жильё»)!',
              'Tip: Exhausted! Sleeping outdoors gives only +24 energy. Rent a dorm or room in Place -> Housing!')
        or L('Совет: мало бодрости! Еда и бар силы не вернут — нужен СОН под крышей или «Обычный» темп работы.',
             'Tip: Low energy! Food/bars do not restore stamina — sleep under a roof or lower work tempo.')
    elseif p.satiety < 40 then
      tip = L('Совет: голод режет сон и здоровье! Поешьте в кафе ($2) или поднимите бюджет еды в «Плане недели».',
              'Tip: Hunger hurts sleep and health! Eat at a cafe ($2) or raise your daily food budget.')
    elseif (p.stress or 0) >= 55 then
      tip = L('Совет: высокое напряжение замедляет рост навыков! Сходите в парк (0$) или бар ($4) в «Пойти гулять».',
              'Tip: High stress slows skill growth! Unwind at the town park ($0) or bar ($4).')
    else
      tip = L('Памятка: Бодрость = сон в жилье · Сытость = еда/кафе · Покой = парк/бар · Болезнь = врач.',
              'Guide: Energy = sleep in housing · Food = meals/cafe · Peace = park/bar · Illness = clinic.')
    end
    V.card(8, 584, 464, 74)
    V.wrap(tip, 591, 418, 18)
    V.text(16, 666, L('Кошелёк: ','Cash: ') .. V.dollars(p.cash) .. L('   ·   Известность в городе: ','   ·   Town fame: ') .. ((V.Politics and V.Politics.getFame(W.S(V.hero))) or 0) .. '/100', 448, 16)

  elseif V.filter == 2 then
    -- 1. Own Business / Underground Enterprise box right at top of "Работа и Дело"!
    if V.Biz and #V.Biz.firms > 0 then
      local f = V.Biz.firms[1]
      local tag = f.illegal and L('[Подпольное]','[Shadow]') or L('[Легальное]','[Legal]')
      V.card(8, 200, 464, 72)
      V.bold(16, 208, f.name .. ' Ур.' .. (f.level or 1) .. ' ' .. tag, 314, 17)
      V.text(16, 236, L('Касса: ','Cash: ') .. V.dollars(f.cash) .. L(' · Прибыль: ',' · Profit: ') .. V.dollars(f.lastProfit), 314, 16)
      V.btn(330, 210, 132, 52, L('Управлять >','Manage >'), function() V.filter = 1; V.screen = 'business' end)
    else
      V.btn(8, 200, 464, 54, L('Открыть своё дело (магазин, мастерская, контора) >','Open own enterprise (legal or shadow) >'), function()
        V.filter = 2; V.screen = 'business'
      end)
    end

    -- 2. Practiced Professions & Wage Bonuses
    local yProf = (V.Biz and #V.Biz.firms > 0) and 280 or 262
    V.bold(16, yProf, L('Опыт в профессиях (+% к окладу):', 'Career Experience (+% wage):'), 448, 18)
    local shown = 0
    for cid = 1, Hero.craftCount() do
      local lvl = Hero.craftLevel(p, cid)
      if lvl > 0 and shown < 2 then
        shown = shown + 1
        local y = yProf + 26 + (shown - 1) * 56
        local bPct = Hero.craftWageBonusPct(p, cid)
        V.card(8, y, 464, 50)
        V.bold(16, y + 5, Hero.craftName(cid) .. ' · ' .. Hero.craftRankTitle(lvl) .. ' (' .. lvl .. '/100)', 310, 17)
        V.text(328, y + 14, '+' .. bPct .. '% $', 130, 17, true)
      end
    end
    if shown == 0 then
      V.text(16, yProf + 28, L('Устройтесь на работу или общайтесь с мастерами для роста профессии.', 'Work shifts or chat with artisans to build career skill.'), 448, 16)
      shown = 1
    end

    -- 3. 2-Column Personal Stats Grid (grows from School/University, Work & Politics!)
    local baseY = yProf + 32 + shown * 56
    V.bold(16, baseY, L('Характеристики (растут от ВУЗа и труда):', 'Attributes (grow from study & work):'), 448, 17)
    local hintsRu = {'Сила (вес)','Выносл. (бодрость)','Ловкость (руки)','Интеллект (+ВУЗ)','Харизма (выборы)','Внимат. (детали)'}
    local hintsEn = {'Strength','Endurance','Agility','Intellect (+Uni)','Charisma','Perception'}
    for i = 1, 6 do
      local col = (i - 1) % 2; local row = fl((i - 1) / 2)
      local x = 8 + col * 234; local y = baseY + 24 + row * 48
      V.card(x, y, 228, 42)
      V.text(x + 10, y + 10, (V.ru and hintsRu or hintsEn)[i], 172, 16)
      V.bold(x + 184, y + 8, tostring(p.stats[i]), 36, 19, true)
    end

  elseif V.filter == 3 then
    local bagNamesRu = {[0]='Карманы (4 л)','Наплечная сумка (+8 л)','Городской ранец (+18 л)','Походный рюкзак (+40 л)','Экспедиционный (+65 л)'}
    local bagNamesEn = {[0]='Pockets (4L)','Shoulder bag (+8L)','City pack (+18L)','Hiking pack (+40L)','Expedition (+65L)'}
    V.card(8, 204, 464, 96)
    V.bold(16, 212, (V.ru and bagNamesRu or bagNamesEn)[p.bagType or 0], 444, 19)
    V.text(16, 242, L('Вес ноши: ','Weight: ') .. Hero.curWeight(p) .. ' / ' .. Hero.maxWeight(p) .. L(' кг',' kg'), 220, 18)
    V.text(244, 242, L('Объём: ','Volume: ') .. Hero.curVolume(p) .. ' / ' .. Hero.maxVolume(p) .. L(' л',' L'), 220, 18)
    V.text(16, 270, L('Палатка: ','Tent: ') .. (p.tent and L('есть','yes') or L('нет','no')) .. '   ·   ' .. L('Провизия: ','Rations: ') .. (p.rations or 0) .. L(' дн.',' d'), 444, 17)

    local y = 314
    if (p.meds or 0) > 0 then
      V.btn(8, y, 464, 54, L('Принять лекарство из сумки (ост. ','Take medicine (left: ') .. p.meds .. ')', function()
        App.tx(function()
          p.meds = p.meds - 1
          if (p.illness or 0) > 0 then p.illness = p.illness - 1 end
          p.health = clamp(p.health + 10, 1, 100)
        end)
      end)
      y = y + 62
    end
    if V.Items then
      for id, qty in pairs(V.Items.bag) do
        if qty > 0 and y <= 610 then
          local d = V.Items.def(id)
          if d then
            V.card(8, y, 464, 48)
            V.text(16, y + 12, L(d[2], d[3]) .. '  x' .. qty .. '  (' .. (d[4] * qty) .. L(' кг)',' kg)'), 444, 18)
            y = y + 54
          end
        end
      end
    end
  else
    local lines = Hero.bioLines(p)
    local y = 212
    for i = 1, #lines do y = V.wrap(lines[i], y, 442, 25) + 10 end
  end
  UI.dock()
end

-- TAB 4: DEALS ("Дела" — Wallet, Contracts, Schedule)
local function drawDealsScreen()
  UI.topBar(false)
  local p = V.person
  V.bold(16, 84, L('Дела и обязательства', 'Affairs & Contracts'), 448, 24)
  V.card(8, 130, 464, 92)
  V.bold(18, 140, L('Наличные: ', 'Cash: ') .. V.dollars(p.cash), 440, 23)
  V.text(18, 176, L('Работа: ', 'Job: ') .. (p.jobTitle or L('не трудоустроен (подённый поиск)', 'unemployed')), 440, 19)
  local cards = {}
  App.emit('deal_cards', cards)
  if #cards == 0 then
    V.text(18, 260, L('Активных договоров, кредитов или ставок нет.', 'No active contracts, loans or bets.'), 444, 20)
    V.text(18, 300, L('Обойдите улицы во вкладке «Место» для поиска вакансий и жилья.', 'Explore the Place tab to find jobs and housing.'), 444, 19)
  else
    for i = 1, min(5, #cards) do
      V.btn(8, 236 + (i - 1) * 82, 464, 74, cards[i][1], cards[i][2])
    end
  end
  UI.dock()
end

-- TAB 5: JOURNAL ("Дневник" — Default Tab 1 = Rich Life Chronicle! Tab 2 = City Notes, Tab 3 = Contacts)
local function drawJournalScreen()
  UI.topBar(false)
  V.bold(16, 84, L('Дневник жизни и Заметки', 'Life Chronicle & Notes'), 448, 23)
  V.tabs({L('Хроника жизни','Chronicle'), L('Сведения','City notes'), L('Друзья','Contacts')})
  local cid = W.S(V.sel) or W.S(V.hero)
  if V.filter == 1 then
    local book = V.logbook or {}
    if #book == 0 then
      V.text(18, 250, L('Событий пока нет — начните действовать в городе.', 'No events recorded yet.'), 444, 19)
    else
      local y = 204
      for i = #book, max(1, #book - 6), -1 do
        if y <= 630 then
          V.card(8, y, 464, 68)
          V.wrap(book[i], y + 8, 444, 18)
          y = y + 74
        end
      end
    end
  elseif V.filter == 2 then
    local box = cid and Know.ensureCity(cid) or {}
    local t = cid and W.Cities()[cid]
    V.bold(18, 210, t and W.title(t) or W.shortPlace(V.sel), 444, 20)
    local row = 0
    for k, f in pairs(box) do
      if row < 5 then
        local y = 244 + row * 84; row = row + 1
        V.card(8, y, 464, 76)
        local stale = Know.isStale(f, k == 'jobs' and 'vacancy' or 'price') and L(' [устарело]',' [stale]') or ''
        V.bold(18, y + 8, k .. ': ' .. f.val .. stale, 440, 18)
        V.text(18, y + 38, L('Источник: ','Source: ') .. f.src .. L(' · день ',' · day ') .. f.obsDay, 440, 16)
      end
    end
    if row == 0 then
      V.wrap(L('Точных цен по этому городу пока нет. Прогуляйтесь по вывескам («Пойти гулять») или купите газету!',
               'No verified prices recorded yet. Walk downtown signs or read a newspaper!'), 264, 444, 21)
    end
  else
    local row = 0
    for _, c in ipairs(Know.contacts) do
      if row < 6 then
        row = row + 1
        local t = W.Cities()[c.cid]
        local tier = V.Social and V.Social.friendTier(c.trust) or ''
        V.card(8, 206 + (row - 1) * 74, 464, 66)
        V.bold(16, 212 + (row - 1) * 74, c.name .. ' · ' .. (t and W.title(t) or '?'), 444, 18)
        V.text(16, 238 + (row - 1) * 74, c.role .. ' · ' .. tier .. ' (' .. c.trust .. '/100)', 444, 16)
      end
    end
    if row == 0 then V.text(18, 260, L('Знакомых пока нет — загляните во вкладку Место -> Люди.', 'No contacts yet — visit Place -> People.'), 444, 19) end
  end
  UI.dock()
end

-- TRIP PLANNER, INSPECT, LAYERS, CALENDAR (FORECAST IN NORMAL MODE!), MENU & DIAGNOSTICS
local function drawTrip()
  local p = V.person
  local stp = W.routeSteps(V.sel)
  local cst = W.routeCost(V.sel)
  V.header(L('Маршрут: ', 'Route: ') .. W.shortPlace(V.hero) .. ' → ' .. W.shortPlace(V.sel))
  if not stp or V.sel == V.hero then
    V.info(2, V.sel == V.hero and L('Вы уже на этом гексе.', 'You are already here.') or L('Пеший маршрут недоступен (вода без моста/льда).', 'No walking route available (open water).'))
    V.bottom(V.go('map')); return
  end
  local enNeed = Hero.stepEnergy(p, cst)
  local hours = math.ceil(cst / 5)
  V.info(0, L('Шагов: ','Steps: ') .. stp .. L('   ·   Очков пути: ','   ·   Path pts: ') .. cst)
  V.info(1, L('Время в пути: ~','Est. time: ~') .. hours .. L(' ч   ·   Расход энергии: ',' h   ·   Energy cost: ') .. enNeed)
  V.info(2, L('Энергия сейчас: ','Current energy: ') .. p.energy .. '/100   ·   ' .. L('Провизия: ','Rations: ') .. (p.rations or 0) .. L(' дн.',' d'))
  local safe = (p.energy - enNeed) >= App.cfg.energyStop
  local yWarn = 216
  if not safe then
    yWarn = V.wrap(L('Внимание: не хватит сил дойти за один переход — потребуется привал/ночлег в пути.',
                     'Warning: energy will hit rest threshold en route — you will stop to camp.'), yWarn) + 12
  end
  if V.Items and V.Items.lease and W.S(V.sel) ~= V.Items.lease.cid then
    yWarn = V.wrap(L('Внимание: выход за границу города автоматически закроет текущую аренду комнаты!',
                     'Warning: stepping outside city limits will automatically terminate your room lease!'), yWarn) + 12
  end
  if V.Transit and V.Transit.tripOptions then
    V.Transit.tripOptions(yWarn)
  end
  V.btn(8, 558, 464, 72, L('Выйти в путь (пешком)','Depart on foot'), function()
    local doDepart = function()
      App.tx(function()
        local path = {}
        local cur = V.sel
        while cur and cur ~= V.hero do path[#path + 1] = cur; cur = W.routeParent(cur) end
        for idx = #path, 1, -1 do
          local nxt = path[idx]
          local stepC = V.cost(V.hero, nxt, V.boat) or 8
          local stepE = Hero.stepEnergy(p, stepC)
          if p.energy - stepE < App.cfg.energyStop and W.W(nxt) ~= nil then
            break
          end
          if p.energy - stepE < App.cfg.energyStop then
            Hero.sleepNight(p, p.tent and 'tent' or 'open')
            local d, m, y = V.future(1)
            local prevY = V.year
            V.day = d; V.date(m); V.year = y; V.elapsed = V.elapsed + 1; V.hour = 8
            if V.year > prevY then App.emit('year_end', V.year) end
            if not p.alive or (p.illness or 0) >= 2 then break end
          end
          p.energy = max(0, p.energy - stepE)
          V.hour = min(23, (V.hour or 8) + max(1, round(stepC / 5)))
          V.hero = nxt
          if V.Items then V.Items.onHexEnter(nxt) end
        end
        V.sel, V.center = V.hero, V.hero
        W.updateRoutes()
        local newCid = W.S(V.hero)
        if newCid then
          Know.onArrive(newCid)
          if Store then Store.swapActiveTown(newCid) end
          V.screen = 'place'
        else
          V.screen = 'map'
        end
      end)
    end
    if V.Jobs and V.Jobs.guardLeaveTown then V.Jobs.guardLeaveTown(V.sel, doDepart) else doDepart() end
  end)
  V.bottom(V.go('map'))
end

local function drawInspect()
  local i = V.sel; local t = W.city(i); local cid = W.S(i)
  V.header(t and (L('О городе · ','Town Info · ') .. W.title(t)) or W.name(i))
  V.info(0, W.title(W.country(i)) .. '   ·   ' .. W.climate(i) .. ' (' .. W.temp(i) .. ')')
  if t and cid and Know.publicSummary then
    local pub = Know.publicSummary(cid)
    local y = 112
    for idx, ln in ipairs(pub.lines or {}) do
      local ch = idx == 1 and 98 or 76
      V.card(8, y, 464, ch)
      V.wrap(ln, y + 8, 444, 18)
      y = y + ch + 8
    end
    if V.debug then
      V.text(16, y + 4, string.format('[DEBUG] Pop %d · Safe %d · Care %d · Jobs %d/%d', t.pop, t.d.safe, t.d.care, t.d.work, t.d.jobs), 448, 15)
    end
    if V.sel ~= V.hero then
      V.btn(8, 560, 228, 60, L('Пеший маршрут >','Foot route >'), V.go('trip'))
      V.btn(244, 560, 228, 60, L('Билеты / Вокзал >','Tickets / Station >'), function()
        V.filter = 1; V.err = nil; V.screen = 'transit'
      end)
    end
  else
    V.info(1, W.W(i) ~= nil and L('Водная поверхность','Water') or (W.terrain(i) .. ' / ' .. W.cover(i)))
    V.info(2, L('Дикая местность (поселений на этом гексе нет).','Wilderness hex (no settlement here).'))
  end
  V.bottom(V.go('map'))
end

local function drawLayers()
  V.header(L('Слои карты', 'Map Layers'))
  local names = V.ru and {'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Ландшафт','Температура','Номера дорог'}
    or {'Settlements','Roads & bridges','Railways','Resources','Landscape','Temperature','Road numbers'}
  for k = 1, 7 do
    local y = 74 + (k - 1) * 68
    V.btn(8, y, 464, 62, (V.on[k] and '[x]  ' or '[ ]  ') .. names[k], function() V.on[k] = not V.on[k]; V.layerKey = nil end)
  end
  V.bottom(V.go('map'))
end

local function drawSeason()
  -- TZ: Month screen in normal game is a WEATHER FORECAST; instant month jump ONLY in Debug!
  V.header(V.debug and L('Календарь [ОТЛАДКА]','Calendar [DEBUG]') or L('Прогноз климата по месяцам','Monthly Climate Forecast'))
  local curM = V.current()
  local z = (W.Z(V.sel) == 3 and W.O(V.sel) >= 55) and 4 or W.Z(V.sel)
  for j, mname in ipairs(V.calendar()) do
    local x = 8 + (j - 1) % 3 * 155; local y = 110 + fl((j - 1) / 3) * 114
    local h = V.heat(V.sel) - V.temps[z][curM] + V.temps[z][j]
    V.btn(x, y, 152, 106, mname .. '  ' .. (h > 0 and '+' or '') .. h .. '°', function()
      if V.debug then V.date(j); W.updateRoutes(); V.screen = 'map' end
    end)
    if j == curM then V.ink(x + 20, y + 94, 112, 5) end
  end
  V.text(10, 586, V.debug and L('Отладка: касание меняет месяц','Debug: tap jumps month') or L('Текущая дата: ','Current date: ') .. V.stamp(0), 460, 19, true)
  V.bottom(V.go('map'))
end

local function drawMenu()
  V.header('Life17  ·  #' .. V.seed .. '  (' .. V.totalHex .. ' hex)')
  V.tab(0, L('Сохранить / Загрузить слот (SD)','Save / Load Slots (SD)'), V.go('slots'))
  V.tab(1, L('Картотека героев и миров','Heroes & Worlds Library'), V.go('roster'))
  V.tab(2, L('Язык: Русский / English','Language: English / Русский'), function() V.ru = not V.ru; V.layerKey = nil end)
  V.tab(3, L('Слои карты','Map layers'), V.go('layers'))
  V.tab(4, (V.debug and '[ON] ' or '[OFF] ') .. L('Режим ОТЛАДКА (без записи в знания)','DEBUG overlay (no knowledge leak)'), function()
    -- TZ: Enabling debug never grants character knowledge, never changes time, never spends RNG!
    V.debug = not V.debug
    V.layerKey = nil
  end)
  V.tab(5, L('Диагностика памяти и SD','Memory & SD Diagnostics'), V.go('diagnostics'))
  V.tab(6, L('Создать новый мир','Create new world'), V.go('new'))
  V.tab(7, L('Выйти на стартовый экран','Exit to Start screen'), function()
    if Store then Store.saveSlot(0, true) end
    V.home()
  end)
  V.bottom(V.go('map'))
end

local function drawDiagnostics()
  V.header(L('Диагностика (X4 Pro)', 'Diagnostics (X4 Pro)'))
  local gcNow = V.mem() or fl(collectgarbage('count'))
  local rows = {
    { 'Lua VM', tostring(_VERSION) },
    { L('Версия сборки','Bundle ver'), App.ver },
    { 'GC RAM ' .. L('сейчас','now'), gcNow .. ' KB' },
    { 'GC RAM ' .. L('пик','peak'), tostring(V.highGC or gcNow) .. ' KB' },
    { L('Чтений / Записей SD','SD Reads / Writes'), (Store and Store.ioReads or 0) .. ' / ' .. (Store and Store.ioWrites or 0) },
    { L('Размер посл. сейва','Last save size'), (Store and Store.lastSaveBytes or 0) .. ' B' },
    { L('Посл. транзакция','Last txSeq'), tostring(V.txSeq or 0) },
    { L('Активный город в ОЗУ','Paged town in RAM'), tostring(Store and Store.activeTownId or '—') },
  }
  for i, r in ipairs(rows) do
    local y = 78 + (i - 1) * 52
    V.text(16, y, r[1], 260, 20); V.bold(280, y, r[2], 184, 20, true)
    V.line(14, y + 40, 466, y + 40)
  end
  V.btn(8, 530, 464, 62, L('Принудительно собрать мусор (GC)','Force Garbage Collection'), function()
    collectgarbage('collect')
    if ctx and ctx.gc and ctx.gc.collect then pcall(ctx.gc.collect, ctx.gc) end
  end)
  V.bottom(V.go(W.Cities() and #W.Cities() > 0 and 'menu' or 'start'))
end

App.reg('ui_shell', {
  drawFallback = drawStart,
  screens = {
    start = drawStart,
    import11 = drawImport11,
    slots = drawSlots,
    roster = drawRoster,
    new = drawNewWorld,
    creator = drawCreator,
    letter = drawKeyboard,
    map = drawMapScreen,
    world = drawMapScreen,
    place = drawPlaceScreen,
    go_walk = drawWalkMenuScreen,
    city_more = drawCityMoreHub,
    hero = drawHeroScreen,
    deals = drawDealsScreen,
    journal = drawJournalScreen,
    trip = drawTrip,
    inspect = drawInspect,
    layers = drawLayers,
    season = drawSeason,
    menu = drawMenu,
    diagnostics = drawDiagnostics,
  }
})
