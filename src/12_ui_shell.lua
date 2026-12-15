-- 12_ui_shell.lua: 480x800 Monochrome E-Ink UI Shell (5-tab Dock, Start/Slots/Heroes, Map, Place, Hero, Deals, Journal, Debug)
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero, Store = V.World, V.Civic, V.Know, V.Hero, V.Store

local UI = { edit = '', lat = false, cap = true }

-- Top status bar (Menu, Date + Time, Context Turn Button, Battery, Debug stripe)
function UI.topBar(onMap)
  V.cut(0, 0, 480, 78)
  if V.debug then
    V.ink(0, 0, 480, 34)
    V.cut(8, 5, 134, 24); V.text(10, 7, L('ОТЛАДКА','DEBUG'), 130, 18, true)
    V.hit(0, 0, 150, 34, function() V.debug = false; V.layerKey = nil end)
  else
    V.bold(12, 5, 'Life17', 160, 22)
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
  V.bold(68, 44, wd .. ' ' .. V.stamp(0), 215, 21)
  V.hit(62, 36, 220, 41, V.go('season'))

  if onMap then
    V.card(288, 39, 76, 35, V.go('layers'))
    V.text(290, 45, L('Слои','Layers'), 72, 18, true)
  end
  -- Context time action button ("До утра" / "Неделя" / "В путь")
  local hasJob = V.person and V.person.job ~= nil
  local actLbl = (onMap and V.sel ~= V.hero and W.routeSteps(V.sel)) and L('В путь','Go')
    or hasJob and L('Неделя','Week') or L('До утра','Until dawn')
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
  V.bold(78, 588, t and W.title(t) or W.name(V.sel), 222, 23)
  -- Knowledge protection: do NOT show population number unless in Debug mode or confirmed report!
  local subInfo
  if t then
    local knownPop = V.debug and (' · ' .. V.num(t.pop)) or (Know and Know.visited[cid] and L(' · посещён',' · visited') or L(' · нет сведений',' · unknown'))
    subInfo = (t.ghost and L('Руины','Ruins') or t.class == 1 and L('Деревня','Village') or L('Город','Town')) .. knownPop
  else
    subInfo = W.temp(V.sel) .. '  ·  #' .. V.sel
  end
  V.text(78, 622, subInfo, 222, 18)
  local stp = W.routeSteps(V.sel)
  local cost = W.routeCost(V.sel)
  V.text(78, 656, V.sel == V.hero and L('Вы здесь','You are here')
    or stp and (stp .. L(' ш. · ',' st · ') .. cost .. L(' оч.',' pts')) or L('Нет пешего пути','No foot route'), 222, 18)
  V.btn(306, 586, 160, 50, t and L('О городе >','Town >') or L('Осмотр >','Inspect >'), function()
    if cid == W.S(V.hero) then V.screen = 'place' else V.screen = 'inspect' end
  end)
  V.btn(306, 640, 160, 50, V.sel == V.hero and L('Место >','Here >') or L('Маршрут >','Route >'), function()
    V.screen = V.sel == V.hero and 'place' or 'trip'
  end)
  UI.dock()
end

-- TAB 2: PLACE ("Место" — Verbal "О городе" 4 themes + dynamic actions from enabled modules!)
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
    UI.dock(); return
  end
  Know.onArrive(cid)
  V.bold(16, 84, W.title(t) .. '  ·  ' .. (V.debug and ('[ID ' .. cid .. ' pop ' .. t.pop .. ']') or L('О городе','About town')), 448, 24)
  V.tabs({L('Впечатление','Impression'), L('Улица и дела','Actions'), L('Люди','People')})

  if V.filter == 1 then
    local themes = Know.verbalThemes(t)
    for i = 1, #themes do
      local y = 212 + (i - 1) * 116
      V.card(8, y, 464, 108)
      V.bold(18, y + 6, themes[i][1], 440, 19)
      V.wrap(themes[i][2], y + 34, 436, 24)
    end
  elseif V.filter == 2 then
    -- Dynamic action list contributed by loaded modules + core street actions
    local acts = {
      { L('Обойти район (1 ч · вывески и цены)', 'Walk district (1h · signs & prices)'), function()
        App.tx(function()
          V.hour = min(23, (V.hour or 8) + 1); p.energy = max(0, p.energy - 4)
          local rent = Civic.monthlyRoomRent(t)
          if rent then Know.record(cid, 'rent', '$' .. rent .. L('/мес','/mo'), L('объявление на улице','street sign'), true) end
          local wage = Civic.meanWeeklyWage(t)
          if wage and t.now > 0 then Know.record(cid, 'jobs', W.product(t, 1) .. ' (~$' .. wage .. L('/нед','/wk') .. ')', L('проходная','factory gate'), true) end
        end)
      end },
      { L('Расспросить местных (30 мин)', 'Talk to locals (30m)'), function()
        App.tx(function()
          V.minute = (V.minute or 0) + 30; if V.minute >= 60 then V.minute = V.minute - 60; V.hour = min(23, (V.hour or 8) + 1) end
          local npc = Civic.mayor({ originId = cid * 7 + (V.day % 5) })
          Know.addContact(npc, L('житель','resident'), cid, 4)
          local docMsg = (t.services[3] and t.services[3].open > 0) and L('Приём врача от $6', 'Clinic visit from $6') or L('Больницы нет, ездят к соседям', 'No clinic here')
          Know.record(cid, 'clinic', docMsg, npc, false)
        end)
      end },
      { L('Кафе · поесть и послушать новости ($3)', 'Cafe · hot meal & local news ($3)'), function()
        if p.cash >= 3 then
          App.tx(function()
            p.cash = p.cash - 3; p.satiety = clamp(p.satiety + 45, 0, 100); p.mood = clamp(p.mood + 6, 0, 100)
          end)
        end
      end },
    }
    App.emit('place_actions', t, acts)
    local perPage = 5
    local pages = max(1, math.ceil(#acts / perPage))
    V.page = clamp(V.page or 1, 1, pages)
    for k = 1, perPage do
      local a = acts[(V.page - 1) * perPage + k]
      if a then V.btn(8, 210 + (k - 1) * 72, 464, 64, a[1], a[2]) end
    end
    if pages > 1 then
      if V.page > 1 then V.btn(8, 578, 110, 48, '<', function() V.page = V.page - 1 end) end
      V.text(124, 590, V.page .. ' / ' .. pages, 232, 19, true)
      if V.page < pages then V.btn(362, 578, 110, 48, '>', function() V.page = V.page + 1 end) end
    end
  else
    V.btn(8, 206, 464, 52, L('Приёмная мэра: ','Mayor office: ') .. Civic.mayor(t), function()
      Know.record(cid, 'mayor', Civic.mayor(t), L('приёмная','town hall'), true)
      if App.screens.mayor then V.err = nil; V.screen = 'mayor' end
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
    else
      local row = 0
      for _, c in ipairs(Know.contacts) do
        if c.cid == cid and row < 5 then
          row = row + 1
          V.card(8, 286 + (row - 1) * 76, 464, 68)
          V.bold(18, 294 + (row - 1) * 76, c.name .. ' · ' .. c.role, 320, 19)
          V.text(18, 322 + (row - 1) * 76, L('Доверие: ','Trust: ') .. c.trust .. '/100', 320, 18)
        end
      end
    end
  end
  UI.dock()
end

-- TAB 3: HERO ("Герой" — Clear Human-Readable Passport, Crafts & Stats, Bag, Life Story)
local function drawHeroScreen()
  UI.topBar(false)
  local p = V.person
  V.bold(16, 84, p.name .. ' · ' .. Hero.age(p) .. L(' л. · ',' y · ') .. V.dollars(p.cash), 448, 23)
  V.tabs({L('Паспорт','Summary'), L('Ремёсла','Crafts'), L('Сумка','Bag'), L('Досье','Story')})

  if V.filter == 1 then
    -- Top Passport Card: Who am I, what do I do, where do I sleep?
    local jobStr = p.jobTitle or L('Свободный заработок (без контракта)', 'Unemployed / day work')
    local homeStr = p.housing == 'relatives' and L('У родных','With relatives')
      or p.housing == 'rent' and L('Съёмное жильё','Rented room')
      or p.housing == 'own' and L('Собственный дом','Owned home')
      or L('Без крыши (ночлег в пути)','No fixed address')
    V.card(8, 204, 464, 90)
    V.bold(16, 212, L('Занятие: ','Occupation: ') .. jobStr, 444, 18)
    V.text(16, 240, L('Крыша над головой: ','Housing: ') .. homeStr, 444, 17)
    V.text(16, 266, L('Здоровье: ','Condition: ') .. Hero.illName(p.illness), 444, 17)

    -- 4 Clear Human-Word Bars instead of 6 cryptic numbers!
    local enWord = p.energy >= 70 and L('Полон сил','Fresh') or p.energy >= 35 and L('Норма','Okay') or L('Устал','Tired')
    local satWord = p.satiety >= 65 and L('Сыт','Fed') or p.satiety >= 30 and L('Пора поесть','Hungry') or L('Голодает!','Starving!')
    local calm = clamp(100 - (p.stress or 0), 0, 100)
    local calmWord = calm >= 65 and L('Спокоен','Calm') or calm >= 35 and L('Утомлён','Tense') or L('Выгорание!','Burnout!')

    V.bar(310, L('Здоровье','Health'), p.health, 100)
    V.bar(360, L('Бодрость (','Energy (') .. enWord .. ')', p.energy, 100)
    V.bar(410, L('Сытость (','Food (') .. satWord .. ')', p.satiety, 100)
    V.bar(460, L('Душевный покой (','Peace (') .. calmWord .. ')', calm, 100)

    -- Quick self-care actions right on the Passport tab!
    if (p.rations or 0) > 0 and p.satiety < 95 then
      V.btn(8, 526, 228, 56, L('Съесть паёк (ост. ','Eat ration (') .. p.rations .. ')', function()
        App.tx(function() p.rations = p.rations - 1; p.satiety = clamp(p.satiety + 40, 0, 100) end)
      end)
      if App.screens.clinic then V.btn(244, 526, 228, 56, L('Где лечиться?','Find Doctor'), V.go('clinic')) end
    elseif App.screens.clinic then
      V.btn(8, 526, 464, 56, L('Где лечиться? (поиск врача и больницы)', 'Where to get treated? (find clinic)'), V.go('clinic'))
    end
    V.text(16, 600, L('Подсказка: работайте по специальности и общайтесь с мастерами, чтобы растить доход.',
                      'Tip: keep working a craft and talk to artisans to raise your skill & pay.'), 448, 16)

  elseif V.filter == 2 then
    -- Practiced Crafts & Wage Bonuses at the top!
    V.bold(16, 204, L('Освоенные профессии и ремёсла:', 'Practiced Crafts & Wage Bonus:'), 448, 19)
    local shown = 0
    for cid = 1, Hero.craftCount() do
      local lvl = Hero.craftLevel(p, cid)
      if lvl > 0 and shown < 3 then
        shown = shown + 1
        local y = 234 + (shown - 1) * 62
        local bPct = Hero.craftWageBonusPct(p, cid)
        V.card(8, y, 464, 56)
        V.bold(16, y + 6, Hero.craftName(cid) .. ' · ' .. Hero.craftRankTitle(lvl) .. ' (' .. lvl .. '/100)', 444, 18)
        V.text(16, y + 31, L('Прибавка к оплате в этом деле: +','Wage bonus in this trade: +') .. bPct .. '%', 444, 16)
      end
    end
    if shown == 0 then
      V.card(8, 236, 464, 68)
      V.wrap(L('Пока нет освоенного ремесла. Устройтесь в мастерскую/цех (например, кожевником или слесарем) или поговорите с мастерами в городе!',
               'No craft practiced yet. Take a workshop/plant job or chat with local artisans to learn a trade!'), 244, 440, 20)
      shown = 1
    end

    -- Clean 2-column grid of the 6 innate attributes with plain-language role hints!
    local baseY = 244 + shown * 64
    V.bold(16, baseY, L('Природные данные героя (1–10):', 'Personal Qualities (1–10):'), 448, 18)
    local hintsRu = {'Сила (вес сумки)','Выносл. (усталость)','Ловкость (руки)','Интеллект (учёба)','Харизма (люди)','Внимат. (детали)'}
    local hintsEn = {'Strength (carry)','Endurance (stamina)','Agility (hands)','Intellect (study)','Charisma (people)','Perception (detail)'}
    for i = 1, 6 do
      local col = (i - 1) % 2; local row = fl((i - 1) / 2)
      local x = 8 + col * 234; local y = baseY + 28 + row * 52
      V.card(x, y, 228, 46)
      V.text(x + 10, y + 12, (V.ru and hintsRu or hintsEn)[i], 172, 16)
      V.bold(x + 184, y + 10, tostring(p.stats[i]), 36, 20, true)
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

-- TAB 5: JOURNAL ("Дневник" — Known facts notebook + Paged SD-card travel/life log)
local function drawJournalScreen()
  UI.topBar(false)
  V.bold(16, 84, L('Дневник и Блокнот', 'Journal & Notebook'), 448, 24)
  V.tabs({L('Блокнот фактов','City notes'), L('Дневник дней','Daily log'), L('Знакомства','Contacts')})
  local cid = W.S(V.sel) or W.S(V.hero)
  if V.filter == 1 then
    local box = cid and Know.ensureCity(cid) or {}
    local t = cid and W.Cities()[cid]
    V.bold(18, 214, t and W.title(t) or W.shortPlace(V.sel), 444, 21)
    local row = 0
    for k, f in pairs(box) do
      if row < 5 then
        local y = 250 + row * 84; row = row + 1
        V.card(8, y, 464, 76)
        local stale = Know.isStale(f, k == 'jobs' and 'vacancy' or 'price') and L(' [устарело]',' [stale]') or ''
        V.bold(18, y + 8, k .. ': ' .. f.val .. stale, 440, 19)
        V.text(18, y + 38, L('Источник: ','Source: ') .. f.src .. L(' · день ',' · day ') .. f.obsDay, 440, 17)
      end
    end
    if row == 0 then
      V.text(18, 280, L('Точных цифр пока не записано («Нет сведений»).', 'No verified figures recorded yet ("No data").'), 444, 19)
    end
  elseif V.filter == 2 then
    local book = V.logbook or {}
    if #book == 0 then
      V.text(18, 260, L('Записей хода пока нет.', 'No daily entries yet.'), 444, 20)
    else
      for i = #book, max(1, #book - 6), -1 do
        local idx = #book - i + 1
        V.text(16, 214 + (idx - 1) * 64, book[i], 448, 18)
        V.line(14, 254 + (idx - 1) * 64, 466, 254 + (idx - 1) * 64)
      end
    end
  else
    local row = 0
    for _, c in ipairs(Know.contacts) do
      if row < 6 then
        row = row + 1
        local t = W.Cities()[c.cid]
        V.text(18, 214 + (row - 1) * 66, c.name .. ' (' .. c.role .. ', ' .. (t and W.title(t) or '?') .. ') · ' .. c.trust .. '/100', 444, 19)
      end
    end
    if row == 0 then V.text(18, 260, L('Знакомых пока нет.', 'No contacts yet.'), 444, 20) end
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
    App.tx(function()
      -- Step hex-by-hex until destination or energy threshold (TZ: interruptible!)
      local path = {}
      local cur = V.sel
      while cur and cur ~= V.hero do path[#path + 1] = cur; cur = W.routeParent(cur) end
      for idx = #path, 1, -1 do
        local nxt = path[idx]
        local stepC = V.cost(V.hero, nxt, V.boat) or 8
        local stepE = Hero.stepEnergy(p, stepC)
        if p.energy - stepE < App.cfg.energyStop and W.W(nxt) ~= nil then
          break -- TZ: Never start water crossing without enough energy!
        end
        if p.energy - stepE < App.cfg.energyStop then
          -- Camp overnight on current hex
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
  end)
  V.bottom(V.go('map'))
end

local function drawInspect()
  local i = V.sel; local t = W.city(i)
  V.header(W.name(i))
  V.info(0, W.title(W.country(i)) .. '   ·   #' .. i)
  V.info(1, W.climate(i) .. '   ·   ' .. W.temp(i))
  V.info(2, W.W(i) ~= nil and L('Водная поверхность','Water') or (W.terrain(i) .. ' / ' .. W.cover(i)))
  if t then
    local cid = W.S(i)
    if V.debug then
      V.info(4, '[DEBUG] Pop: ' .. V.num(t.pop) .. ' · Tax: ' .. V.dollars(t.tax or 0))
      V.info(5, string.format('[DEBUG] Safe %d · Care %d · Clean %d · Jobs %d/%d', t.d.safe, t.d.care, t.d.clean, t.d.work, t.d.jobs))
    else
      V.info(4, Know.visited[cid] and L('Вы уже бывали здесь (см. Блокнот).','Visited earlier (see Notebook).')
        or L('Численность и цены: Нет сведений (приедьте или узнайте из газет).','Figures & prices: No data yet.'))
    end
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
