-- tests/v30_lives.lua: seven different lives played with the real buttons. Everything on the screen is read and checked.
-- LOG=1 prints the diary of each life, LIFE=k plays only one
_G.__TEST = true
local disk, items, count = {}, {}, 0
local WIDTHS = dofile("tools/font_widths.lua")
local function width(s, size, bold) local t, n = WIDTHS[bold and 2 or 1], 0; for _, c in utf8.codes(s) do n = n + (t[c] or 555) end; return n * size / 1000 end
local function font(size, bold) return { size = size, bold = bold, draw = function(_, g, x, y, s) items[#items + 1] = { x, y, tostring(s), size, bold } end, measure = function(_, s) return width(tostring(s), size, bold) end, height = function() return size end } end
local fonts = { size = function(_, n) return font(n or 16) end, bold = function(_, n) return font(n or 16, true) end, small = font(16) }
local g = setmetatable({}, { __index = function(_, k) if k == "text" then return function(_, x, y, s, opt) count = count + 1; local q = opt and opt.font or fonts.small; items[#items + 1] = { x, y, tostring(s), q.size or 16, q.bold } end end; return function(_, p) count = count + 1 end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = fonts,
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W, Scene = V.World, V.Scene
local LOG, ONLY = os.getenv("LOG"), tonumber(os.getenv("LIFE") or 0)
local odd, oddN = {}, 0
local function strange(kind, s) local k = kind .. ": " .. s; if not odd[k] then odd[k] = 0; oddN = oddN + 1 end; odd[k] = odd[k] + 1 end
local said = {}
local function text() local t = {}; for _, i in ipairs(items) do t[#t + 1] = i[3] end; return table.concat(t, " ") end
local function draw()
  items, count = {}, 0
  local ok, e = pcall(on_draw, ctx, g)
  local all = text()
  assert(ok and not V.failure and not all:find("Ошибка экрана"), V.screen .. ": " .. tostring(e or V.failure) .. " " .. all:sub(1, 300))
  if count >= (V.screen == "map" and 1200 or 980) then strange("много команд", V.screen .. " " .. count) end
  for _, i in ipairs(items) do
    local s = i[3]
    if s:find("[{}|<>\127]") and not s:find("<1%%") or s:find("nil") then strange("сырой текст", V.screen .. ": " .. s:sub(1, 120)) end
    if s:find("%a%a%a") and not s:find("Life17") then strange("латиница", V.screen .. ": " .. s:sub(1, 100)) end
    if s:find("%.%.$") and not s:find("%.%.%.$") then strange("обрезано", V.screen .. ": " .. s:sub(1, 120)) end
    if i[1] < -1 or i[1] + width(s, i[4], i[5]) > 482 then strange("за краем", V.screen .. ": " .. s:sub(1, 80)) end
    if i[2] > 790 then strange("ниже экрана", V.screen .. ": " .. s:sub(1, 80)) end
    if s:find("%-%d+%-") or s:find("%$%-") or s:find("%-%$%-") then strange("знаки", V.screen .. ": " .. s:sub(1, 80)) end
  end
  if V.hitCount == 0 then strange("тупик", V.screen) end
end
local function settle() local n = 0; while V.task and n < 900 do n = n + 1; V.step() end; assert(not V.task, "task does not end") end
local function press(h) local x, y = math.floor(h[1] + h[3] / 2), math.floor(h[2] + h[4] / 2); on_input(ctx, { type = "pointer", phase = "down", x = x, y = y }); on_input(ctx, { type = "pointer", phase = "up", x = x, y = y }); settle() end
local diary
local function note(s) if LOG then diary[#diary + 1] = string.format("%02d.%02d.%d  %s", V.day, V.current(), V.year, s) end end
-- taps the first button whose label contains the words; a tap that changes nothing and says nothing is suspicious
local function tap(p, quiet)
  draw()
  for k = 1, V.hitCount do
    local h = V.hits[k]; local l = tostring(h[6] or "")
    if l:find(p) then
      local before = V.screen .. text()
      V.err = nil
      press(h)
      if V.err then local e = tostring(V.err); said[e] = (said[e] or 0) + 1; if not quiet then note("   [" .. l .. "] " .. e) end end
      local err = V.err
      draw()
      if os.getenv("DBG") and not err and V.screen .. text() == before and not DBGD then DBGD = true; print(V.screen, l, before:sub(1,500)) end
      if not err and V.screen .. text() == before then strange("нажатие без ответа", V.screen .. ": " .. l) end
      return true, err
    end
  end
  return false
end
local function labels() local t = {}; for k = 1, V.hitCount do t[#t + 1] = tostring(V.hits[k][6]) end; return table.concat(t, " / ") end
local taste = { b_gas = 2, b_mush = 2, b_roof = 2, b_river = 2, b_side = 1, b_heart = 1, b_dog = 1, b_bone = 1, st_hit = 1, st_vend = 2 }
local scenes = {}
local function interrupts()
  for _ = 1, 40 do
    draw()
    if not V.person.alive then return end
    local s = V.screen
    if s == "scene" and Scene.q[1] then
      local e = Scene.q[1]
      if e.r then tap("Дальше")
      else
        scenes[e.k] = (scenes[e.k] or 0) + 1
        local o = Scene.options(e); local pick = taste[e.k] or math.random(#o)
        local done
        for q = 0, #o - 1 do
          local k = (pick + q - 1) % #o + 1
          local l = Scene.say(o[k][1], e.a); local before = Scene.q[1]
          tap(l:gsub("[%-%.%+%*%?%(%)%[%]%^%$%%]", "%%%0"))
          if V.screen ~= "scene" or Scene.q[1] ~= e or e.r then done = true; note(Scene.say(Scene.defs[e.k].t, e.a) .. " > " .. l .. (e.r and " = " .. e.r:gsub("\n", " ") or "")); break end
        end
        if not done then strange("нельзя выбрать", e.k); table.remove(Scene.q, 1); V.screen = "place" end
      end
    elseif s == "friend_req" then note("просьба друга " .. V.Social.pendingReq.name); local h = math.random(3); for q = h, h + 2 do if V.screen ~= "friend_req" then break end; draw(); local b = {}; for k = 1, V.hitCount do if V.hits[k][4] == 70 then b[#b + 1] = V.hits[k] end end; press(b[(q - 1) % #b + 1]) end
    elseif s == "week_report" then if not (tap("Продолжить") or tap("Дальше") or tap("Понятно") or tap("Закрыть")) then press(V.hits[V.hitCount]) end
    elseif V.dlg then press(V.hits[1])
    elseif s == "world_event" or s == "shift_event" or s == "biz_event" or s == "story" or s == "origin" or s:find("event") or s == "job_leave" or s == "bankrupt" then
      local b = {}; for k = 1, V.hitCount do if V.hits[k][4] >= 44 and not tostring(V.hits[k][6]):find("Неделя") and not tostring(V.hits[k][6]):find("День") and V.hits[k][2] < 704 then b[#b + 1] = V.hits[k] end end
      if #b == 0 then strange("тупик", s); V.screen = "place" else local h = b[math.random(#b)]; note(s .. " > " .. tostring(h[6])); press(h) end
    else return end
  end
  strange("долгая цепочка окон", V.screen)
end
local function week()
  if V.person.alive then
    V.open(W.S(V.hero) and "place" or "map")
    local d = V.elapsed
    if V.Runs.cur and not V.Runs.cur.at then V.Runs.cur = nil end
    tap("Неделя", true); interrupts()
    for _ = 1, 7 do if V.elapsed - d >= 6 or not V.person.alive then break end; V.open(W.S(V.hero) and "place" or "map"); local _ = tap("День", true) or tap("Прожить день", true); interrupts() end
    if V.elapsed == d and V.person.alive then strange("время стоит", V.screen .. " " .. tostring(V.err)); V.Week.advanceTurn(1); settle(); interrupts() end
  end
end
local function here() return W.S(V.hero) end
local function roof()
  local p = V.person
  if p.housing == "none" and here() then V.open("housing", 1); if not (tap("Снять") or tap("Комната") or tap("[Кк]омнат") or tap("[Кк]ойк")) then V.Items.startLease(here(), "dorm"); note("жильё не снять кнопкой: " .. labels()) end end
end
local function best(filter)
  local b, bp
  for c = 1, 3 do for _, v in ipairs(V.Jobs.listVacancies(here(), c, true)) do if (not filter or filter(v)) and V.Jobs.evaluate(V.person, v) then local pay = v.pay or v.weeklyPay or v.basePay or 0; if not b or pay > bp then b, bp = v, pay end end end end
  return b, bp
end
local function work(filter)
  if not here() then return end
  local b, bp = best(filter)
  local j = V.Jobs.current
  if b and (not j or bp > j.weeklyPay * 1.1 or filter and not filter(j)) then if j then V.Jobs.quit() end; V.hour = 8; V.Jobs.apply(b); if V.Jobs.current then note("работа: " .. tostring(V.Jobs.current.posTitle) .. " $" .. V.Jobs.current.weeklyPay) end end
end
local function heal()
  local p = V.person
  if (p.illness or 0) > 0 and here() then V.open("clinic", 1); if not (tap("Лечи") or tap("[Пп]ри[ёе]м") or tap("[Вв]рач")) then V.EduLaw.visitClinic(here()) end; interrupts() end
  if p.inj and not p.inj.c and here() then V.Body.heal() end
  for _, e in ipairs(p.ail or {}) do if e.v and p.alive then V.Body.treat(e.k) end end
end
local function chat(n)
  local cid = here(); if not cid then return end
  local l = V.Social.townPeople(cid); if #l == 0 then return end
  local npc = l[math.random(#l)]
  V.open("place", 3); V.Social.openTalk(npc)
  local T = { "О работе", "О городе", "Расспросить", "Пошутить", "Что говорят", "Пожаловаться", "Спросить совета", "Сказать приятное" }
  for _ = 1, n or 2 do
    if V.Talk.ask then draw(); local b = {}; for k = 1, V.hitCount do if V.hits[k][4] == 58 then b[#b + 1] = tostring(V.hits[k][6]) end end; local q = V.Talk.askText; local a = b[math.random(#b)]; tap(a:gsub("[%-%.%?%(%)%+]", "%%%0")); note("  " .. npc.name .. " спрашивает: " .. q .. " > " .. a .. " = " .. tostring(V.Talk.line))
    else local t = T[math.random(#T)]; tap(t, true); note("  " .. npc.name .. ", " .. t .. ": " .. (V.Talk.said and V.Talk.said .. " " or "") .. tostring(V.Talk.line)) end
  end
  if V.Goods and #V.Goods.gifts() > 0 and math.random(4) == 1 then V.Talk.ask = nil; tap("Подарить"); local id = V.Goods.gifts()[1]; tap(V.Items.def(id)[2]); note("  подарок: " .. tostring(V.Talk.line)); V.Talk.list = nil end
  return npc
end
local function shop(want)
  if not here() then return end
  V.open("shop", 1); V.Goods.d = math.random(8); draw()
  if V.person.cash > (want or 30) then local ok, e = tap("Купить"); if ok and not e then note("  покупка, осталось $" .. V.person.cash) end; tap("Применить") ; if V.err then note("  " .. tostring(V.err)) end end
end
local function state() local p = V.person; return string.format("%d лет, $%d, здоровье %d, нервы %d, настроение %d, %s, %s", V.Hero.age(p), p.cash, p.health, p.stress or 0, p.mood or 0, V.Jobs.current and V.Jobs.current.posTitle .. " $" .. V.Jobs.current.weeklyPay or "без работы", p.housing) end
local function visit(list) for _, s in ipairs(list) do if V.person.alive and App.screens[s[1]] then V.open(s[1], s[2]); draw() end end end

local LIVES = {
  { "Рабочий с семьёй", 1932, 22, 1, 40, function(w, p)
      roof(); if w % 13 == 1 then work(); local pr = V.Jobs.current and V.Jobs.findPromotion(); if pr then V.Jobs.apply(pr); note("повышение: " .. V.Jobs.current.posTitle) end end
      local F = V.Family
      if not F.p then for _, n in ipairs(V.Social.townPeople(here() or 0)) do if F.canCourt(n) and p.cash > 20 then V.hour = 8; F.court(n); interrupts(); break end end; chat(3)
      else if p.cash > 20 and w % 2 == 0 then V.open("family", 1); tap("Вечер вдвоём", true); interrupts() end; if F.p and F.p.st < 2 and F.p.love >= 60 then V.open("family", 1); tap("Жить вместе"); tap("съехаться"); interrupts() end; F.want = F.p and F.p.st >= 2 or false; chat(1) end
      if w % 5 == 0 then shop() end
      if #F.kids > 0 and w % 4 == 0 then F.sel = 1; V.screen = "kid"; draw(); tap("Играть", true) end
    end },
  { "Своё дело", 1955, 28, 2, 600, function(w, p)
      roof(); if #V.Biz.firms == 0 and p.cash > 450 then V.open("business", 1); draw(); if w % 6 == 1 then note("дела: " .. labels():sub(1, 200)) end; local ok, m = V.Biz.openNew(here(), w < 60 and 2 or 3, 100); note("открытие дела: " .. tostring(ok) .. " " .. tostring(m)) end
      if #V.Biz.firms == 0 then if w % 8 == 1 then work() end
      else local f = V.Biz.firms[1]; if w % 4 == 0 then V.Biz.buyBatch(f, 20); V.open("business", 1); draw(); if f.cash > 300 then V.Biz.transferCash(f, -150) end end; if w % 52 == 0 then note("дело: касса $" .. math.floor(f.cash) .. ", " .. tostring(f.lastEvent)) end; if w % 26 == 0 and p.cash > V.Biz.upgradeCost(f) + 200 then note("расширение: " .. tostring(V.Biz.upgradeFirm(f))) end end
      if w % 2 == 0 then chat(2) end; if w % 7 == 0 then shop(100) end
    end },
  { "Врач", 1965, 19, 1, 300, function(w, p)
      roof()
      if not V.EduLaw.course and w % 8 == 2 and p.cash > 60 then local c = V.EduLaw.availableCourse(here()); if c then local ok, m = V.EduLaw.enroll(c, false); note("учёба: " .. tostring(ok) .. " " .. tostring(m)) end end
      if w % 9 == 1 then work(function(v) return v.craftId == 12 end); if not V.Jobs.current then work() end end
      if w % 3 == 0 then for _, n in ipairs(V.Social.townPeople(here() or 0)) do if n.craftId == 12 then V.Social.openTalk(n); tap("Учиться", true) end end end
      if V.Jobs.current and w % 3 == 1 then V.open("jobs", 1); if tap("Трудное дело", true) and V.screen == "hands" then for _ = 1, 14 do if V.screen ~= "hands" then break end; draw(); press(V.hits[math.random(V.hitCount)]) end; interrupts() end end
      if w % 2 == 0 then chat(2) end; if w % 6 == 0 then shop() end
    end },
  { "Водитель", 1938, 30, 1, 120, function(w, p)
      roof(); if w % 6 == 1 and not (V.Jobs.current and V.Jobs.current.craftId == 19) then work(function(v) return v.craftId == 19 end); if not V.Jobs.current then work() end; if w == 1 then for _, n in ipairs({1}) do V.Hero.gainCraft(p, 19, 10) end end end
      local R = V.Runs
      if V.Jobs.current and R.mode() and not R.cur and w % 2 == 0 then
        V.hour = 8; local o = R.offers(); if o and o[1] then R.start(o[math.random(#o)]); note("рейс: " .. tostring(R.cur and W.title(W.Cities()[R.cur.to])))
          for _ = 1, 80 do if not R.cur or not p.alive or R.cur.at then break end; V.screen = "run"; draw(); local b = {}; for k = 1, V.hitCount do if V.hits[k][4] >= 40 then b[#b + 1] = V.hits[k] end end; if #b == 0 then strange("тупик", "run"); break end; press(b[math.random(#b)]); interrupts() end
          if R.cur and R.cur.at then V.screen = "run"; draw(); note("на месте: " .. labels():sub(1, 160)); for _ = 1, 60 do if not R.cur then break end; if not tap("[Дд]омой", true) and not tap("[Оо]братн", true) then V.screen = "run"; draw(); press(V.hits[math.random(V.hitCount)]) end; interrupts(); if R.cur and not R.cur.at then V.screen = "run" end end end
          if R.cur then R.cur = nil; if not here() then V.hero = W.cityHex(p.home) end end end
      end
      if w % 2 == 1 then chat(2) end; if w % 5 == 0 then shop() end
    end },
  { "Политик", 1974, 35, 2, 900, function(w, p)
      local P, cid = V.Politics, here()
      roof(); if w % 10 == 1 then work() end
      if cid then
        if P.mayorCid ~= cid then V.hour = 8; if w % 2 == 0 then P.giveSpeech(cid) end; if p.cash > 120 and w % 4 == 0 then P.runCampaignAds(cid) end; V.open("politics", 1); draw(); if P.getFame(cid) >= 40 and w % 4 == 1 then local ok, m = P.runForMayor(cid); note("выборы: " .. tostring(ok) .. " " .. tostring(m)); interrupts() end
        else visit({ { "mayor_office", 1 }, { "mayor_office", 2 }, { "town", 1 }, { "town_sum", 3 } }); if w % 26 == 0 then note("мэр, одобрение " .. math.floor(P.approval and P.approval[cid] or -1)) end end
      end
      chat(2); if w % 6 == 0 then shop(60) end
    end },
  { "Бродячий торговец", 1926, 26, 1, 80, function(w, p)
      if here() then
        shop(6); for _, id in ipairs({}) do end
        for id in pairs(V.Items.bag) do local g = V.Goods.G[id]; if g and g.here and here() % 10 ~= g.here then local c = p.cash; local ok = V.Items.sell(here(), id); if ok then note("продано: " .. V.Items.def(id)[2] .. " +$" .. (p.cash - c)) end; break end end
        for _, d in ipairs(V.Items.catalog()) do local g = V.Goods.G[d[1]]; if g and g.here == here() % 10 and p.cash > 15 then for _ = 1, 2 do V.Items.buy(here(), d[1]) end; note("взято на продажу: " .. d[2]) end end
        chat(1)
        if w % 3 == 0 or p.cash < 10 then roof(); work() end
        if w % 4 == 0 and p.energy > 50 and (p.rations or 0) >= 1 then
          if V.Jobs.current then V.Jobs.quit() end
          local bestI, bc; for i, c in ipairs(W.Cities()) do local h = c.cells[1]; if h and not c.ghost and h ~= V.hero then local s = W.routeCost(h); if s and (not bc or s + math.random(40) < bc) then bestI, bc = h, s end end end
          if bestI then V.sel = bestI; V.screen = "trip"; draw(); note("в путь: " .. W.shortPlace(bestI)); tap("Идти пешком"); interrupts(); if V.dlg then press(V.hits[1]) end; for _ = 1, 14 do if here() or not p.alive then break end; V.sel = bestI; W.updateRoutes(); V.screen = "trip"; if not tap("Идти пешком", true) then break end; interrupts() end; note("пришли: " .. W.shortPlace(V.hero)) end
        end
        while (p.rations or 0) < 4 and p.cash > 6 and here() do if not V.Items.buy(here(), 1) then break end end
      end
    end },
  { "Тёмные дела", 1985, 24, 2, 50, function(w, p)
      roof(); if w % 12 == 1 then work() end
      if V.EduLaw.prisonDays > 0 then visit({ { "prison", 1 } }); local b = {}; for k = 1, V.hitCount do if V.hits[k][2] < 700 then b[#b + 1] = V.hits[k] end end; if #b > 0 then press(b[math.random(#b)]); interrupts() end; return end
      if w % 5 == 0 then local r, m = V.EduLaw.commitTheft(); note("кража: " .. tostring(r) .. " " .. tostring(m)) ; interrupts() end
      for t = 1, 4 do V.open("underworld", t); draw() end
      if w % 3 == 0 and V.hitCount > 0 then V.open("underworld", math.random(4)); draw(); local b = {}; for k = 1, V.hitCount do if V.hits[k][2] > 160 and V.hits[k][2] < 690 then b[#b + 1] = V.hits[k] end end; if #b > 0 then press(b[math.random(#b)]); if V.err then note("клуб: " .. tostring(V.err)) end; interrupts() end end
      chat(2); shop(20)
    end },
  { "Музыкант", 1958, 22, 1, 140, function(w, p)
      local B = V.Band; roof()
      if not B.get().on then V.open("band", 1); draw(); tap("Название"); tap("Играть"); tap("Выйти к публике") end
      if V.Jobs.current and B.fame() >= 5 and p.cash > 150 then V.Jobs.quit(); note("ушёл с работы ради сцены") end
      if not V.Jobs.current and p.cash < 40 and here() then work() end
      if #B.get().songs < 6 then V.hour = 8; B.compose(w % 3 + 1) end; V.hour = 8; B.rehearse(); p.energy = math.max(p.energy, 45)
      if here() and #B.get().m < 3 then for _, m in ipairs(B.people(here())) do if B.hire(m) then note("в группе " .. m.n); break end end end
      if here() and not V.Jobs.current then local l = B.routes(here()); if l[1] and l[1].fresh and p.cash > l[1].cost + 12 then V.hour = 8; B.go(l[1]); interrupts(); if V.dlg then press(V.hits[1]) end; roof() end end
      if here() and p.alive then V.hour = 9; V.open("band", 1); local hs = B.halls(here()); for k = #hs, 1, -1 do local c = p.cash; if (B.get().pop[here()] or 0) >= B.HALL[hs[k]][6] and p.cash >= B.HALL[hs[k]][3] and B.play(hs[k]) then
        for _ = 1, 5 do local q = B.get().gig; draw(); B.number(math.random(4) > 1 and math.ceil(q.q[q.i] / 2) or math.random(4)) end; draw(); local q = B.get().gig; note(W.title(W.Cities()[here()]) .. ": публики " .. q.n .. ", +$" .. (q.got or 0) .. ", известность " .. B.fame() .. (q.tour and " ГАСТРОЛИ" or "")); tap("За кулисы"); break end end end
      if w % 20 == 0 then B.record(); for t = 1, 4 do V.open("band", t); draw() end end
    end },
  { "Хозяин заведений", 1936, 30, 2, 300, function(w, p)
      roof(); local S = V.Serv; if w % 10 == 1 and not V.Jobs.current then work() end
      if here() and #S.list() < 4 then for k = #S.KIND, 1, -1 do if p.cash > S.KIND[k][2] + 80 and W.Cities()[here()].class >= S.KIND[k][4] and V.year >= S.KIND[k][5] then if S.open(k) then note("открыто: " .. S.KIND[k][1][1]); break end end end end
      for k, h in ipairs(S.list()) do if h.c == here() then V.hour = 8; if w % 4 == 0 then S.stand(h); if h.hint then h.o = h.hint.o end end; if h.v < 4 and p.cash > S.cost(h) + 150 then p.cash = p.cash - S.cost(h); h.v = h.v + 1 end end end
      if w % 13 == 0 then V.open("serv", 1); draw(); tap("имя"); draw() ; note("заведений " .. #S.list() .. ", неделя $" .. tostring(S.last or (S.list()[1] or {}).last)) end
      chat(1)
    end },
  { "Король улиц", 1928, 23, 1, 40, function(w, p)
      local S = V.Street; roof(); if w == 1 then work() end
      if not here() or V.jailed() then return end
      V.hour = 8; local s = S.get()
      if V.EduLaw.legalCase then V.open("law", 1); draw() end
      if s.h then s.h = nil end
      if p.cash < 25 and not V.Jobs.current then work() end; if S.heat(here()) > 45 then chat(1); return end
      if #s.gang < 4 and s.rep >= 5 and p.cash > 60 then local r = S.recruits(here()); if r[1] and S.hire(r[1]) then note("в банде " .. r[1].n) end end
      if #s.gang >= 2 and w % 5 == 0 then if S.big(math.min(3, #s.gang), 1) then note(tostring(V.err)) end
      elseif #s.gang >= 1 and w % 3 == 0 and (s.turf[here()] or 0) < 100 then if S.fight(w % 2 + 1) then note(tostring(V.err):sub(1, 120) .. " район " .. (s.turf[here()] or 0)) end
      elseif w % 3 == 1 then if S.burgle(math.random(2)) then local c = V.Hands.cur; draw(); if c and c.k == 'lock' then c.seenHow = 1; for _ = 1, 40 do if c.stars then break end; draw(); local d = c.a[c.on] - c.s[c.on]; tap(d >= 3 and 'Сильно' or d == 2 and 'Ровно' or 'Чуть') end; note('замок: ' .. tostring(c.stars) .. ' ' .. tostring(c.gain)); draw(); tap('Дальше') end
        local h = s.h; if not h then return end
        for _ = 1, 7 do draw(); if h.met then S.awake(math.random(2)) elseif not h.over then if not h.seen[h.at] then S.search(math.random(2) == 1) else local near = S.near(h, h.at); S.step(near[math.random(#near)]) end end end
        for _ = 1, 12 do if h.met then S.awake(1) elseif not h.over and not S.out() then S.step(S.onward(h.at, h.b.door, h)) end end
        draw(); note("дом: $" .. h.got .. " " .. h.note); tap("Уйти в ночь") end
      elseif w % 3 == 2 then tap("x"); V.open("street", 1); tap("Ждать прохожего"); interrupts() end
      if w % 10 == 0 then for t = 1, 3 do V.open("street", t); draw() end end
    end },
  { "Строитель великого", 1950, 27, 2, 900, function(w, p)
      local M = V.Great; roof(); if w % 10 == 1 then work() end
      if not here() then return end; if not V.Jobs.current then work() end
      V.hour = 8; local mine; for _, k in ipairs({ "rail", "road", "dam", "light", "mast", "air", "stat", "park", "star" }) do local q = M.of(here(), k); if q and not q.e then mine = q end end
      if mine then if w % 2 == 0 and p.energy > 50 then M.work(mine) end; if p.cash > 120 then M.give(mine, 25); if mine.e then note("ДОСТРОЕНО " .. M.name(mine)) end end
      elseif p.cash > 260 then for _, k in ipairs({ "dam", "rail", "star", "stat", "mast", "park", "light", "road", "air" }) do if M.fits(here(), k) then if M.propose(here(), k) then note("начато " .. k) else note(tostring(V.err)); V.hour = 8; V.Politics.giveSpeech(here()) end; break end end end
      for c, h in pairs(V.Doom.hits()) do if c ~= here() and V.elapsed - h.d < 40 and p.cash > 60 then local l = V.Transit.listTickets(here(), c); if l[1] then V.Jobs.guardLeaveTown(W.cityHex(c), function() V.Transit.buyTicket(l[1]) end); if V.dlg then press(V.hits[1]) end; note("поехал в " .. W.title(W.Cities()[c]) .. " после беды: " .. h.k); interrupts(); roof(); break end end end
      if w % 26 == 0 then V.open("great", 1); draw(); V.open("great", 2); draw() end; chat(1)
    end },
  { "Новое ремесло", 1931, 20, 1, 60, function(w, p)
      roof(); if w % 8 == 1 then work(function(v) return v.craftId >= 25 or (v.roleId or 0) >= 72 end); if not V.Jobs.current then work() end end
      if V.Jobs.current and w % 3 == 1 then V.open("jobs", 1); if tap("Трудное дело", true) and V.screen == "hands" then note("дело руками: " .. tostring(V.Hands.cur and V.Hands.cur.k)); for _ = 1, 30 do if V.screen ~= "hands" then break end; draw(); press(V.hits[math.random(V.hitCount)]); interrupts() end end end
      if w % 2 == 0 then chat(2) end; if w % 6 == 0 then shop() end
    end },
}
for k, q in ipairs(LIVES) do
  if ONLY == 0 or ONLY == k then
    math.randomseed(k * 17 + (tonumber(os.getenv("SEED")) or 0)); diary = {}; scenes = {}
    V.setRu(true); V.draft = tostring(5000 + k * 11 + (tonumber(os.getenv("SEED")) or 0)); V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2, 7, q[2], k % 5 + 1
    V.Hero.reroll(); V.candidate.age = q[3]; V.candidate.sex = q[4]; V.candidate.look = nil
    App.mods.ui_shell.createLife(); local p = V.person; p.cash = math.max(p.cash, q[5])
    if V.Story.s then V.screen = "story" end
    V.Story.pending = false
    local years = tonumber(os.getenv("YEARS") or 12)
    note("НАЧАЛО: " .. p.name .. ", " .. state())
    local w = 0
    while p.alive and w < years * 52 do
      w = w + 1
      interrupts(); if not p.alive then break end
      V.hour, V.minute = 8, 0
      if not (V.jailed and V.jailed()) and not (V.Trip and V.Trip.cur) then heal() end
      if p.alive and (k == 7 or k == 10 or not (V.jailed and V.jailed())) and not (V.Trip and V.Trip.cur) then local ok, e = pcall(q[6], w, p); if not ok then error("life " .. k .. " week " .. w .. " " .. V.screen .. ": " .. tostring(e)) end end
      interrupts()
      if V.Trip and V.Trip.cur then for _ = 1, 4 do V.screen = "mission"; draw(); if V.Trip.cur then press(V.hits[math.random(V.hitCount)]); interrupts() end end end
      week()
      if os.getenv("CASH") then note("   $ " .. p.cash .. " долг " .. tostring(p.rentDebt) .. " оклад " .. tostring(V.Jobs.current and V.Jobs.current.weeklyPay) .. " зд " .. math.floor(p.health) .. " сыт " .. math.floor(p.satiety) .. " нервы " .. math.floor(p.stress) .. " настр " .. math.floor(p.mood) .. " у " .. tostring(here()) .. " " .. p.housing) end
      if w % 26 == 0 then note("-- " .. state()) ; visit({ { "map" }, { "hero", 1 }, { "hero", 2 }, { "hero", 3 }, { "hero", 4 }, { "deals", 1 }, { "journal", 1 }, { "journal", 2 }, { "journal", 3 }, { "journal", 4 }, { "spots" }, { "body", 1 }, { "goals" }, { "housing", 1 }, { "housing", 2 }, { "family", 1 }, { "life", 1 }, { "bank", 1 }, { "nerves" }, { "world" } }) end
    end
    if not p.alive then draw(); note("КОНЕЦ [" .. tostring(p.deathCause) .. "]: " .. text():sub(1, 600)) end
    local kinds, total = 0, 0; for _, n in pairs(scenes) do kinds = kinds + 1; total = total + n end
    local top = {}; for s, n in pairs(scenes) do top[#top + 1] = { n, s } end; table.sort(top, function(a, b) return a[1] > b[1] end)
    local t3 = {}; for i = 1, math.min(5, #top) do t3[i] = top[i][2] .. " " .. top[i][1] end
    print(string.format("%d. %s: %d недель, %s; сцен %d, разных %d, чаще всех: %s", k, q[1], w, state(), total, kinds, table.concat(t3, ", ")))
    if LOG then for _, s in ipairs(diary) do print("   " .. s) end end
  end
end
local l = {}; for s, n in pairs(odd) do l[#l + 1] = s .. "  x" .. n end; table.sort(l); print("странностей: " .. #l); for _, s in ipairs(l) do print("  " .. s) end
