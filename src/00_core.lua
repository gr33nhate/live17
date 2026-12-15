-- 00_core.lua: Core runtime, module bus, scheduler, UI primitives, font cache, transactional storage
local fl, abs, min, max = math.floor, math.abs, math.min, math.max
local function round(x) return fl(x + 0.5) end
local function clamp(x, a, b) return min(b, max(a, x)) end

local V = {
  month = 7,
  on = {true, true, true, false, true, false, false},
  guide = 1,
  year = 1932,
  day = 1,
  hour = 8,
  minute = 0,
  elapsed = 0,
  base = 1932,
  start = 1932,
  daily = 40,
  car = false,
  sheet = 1,
  page = 1,
  filter = 1,
  pos = 1,
  ask = 1,
  ru = true,
  debug = false,     -- Debug mode ("ОТЛАДКА"): shows raw world facts without tainting hero knowledge or RNG
  atlasMode = false, -- Pure 1.1 Atlas mode for legacy saves if chosen by user
  dirty = false,
  txSeq = 0,         -- Monotonic transaction counter (prevents duplicate execution on reload)
  lastTx = 0,
  seq = 0,
  seed = 74219,
  profile = 1,
  season = 2,
  hero = 1,
  sel = 1,
  center = 1,
  boat = false,
  screen = 'start',
  prev = 'map',
  err = nil,
  g = nil,
  hits = {},
  hitCount = 0,
  tiles = {},
  tileCount = 0,
  fontCache = {},
  goCache = {},
  selCache = {},
}

App.V = V
App.math = { fl = fl, abs = abs, min = min, max = max, round = round, clamp = clamp }

function App.has(name)
  return App.on[name] == true
end

function App.reg(name, mod)
  if not App.has(name) then return nil end
  App.mods[name] = mod
  App.order[#App.order + 1] = name
  if mod.screens then
    for k, fn in pairs(mod.screens) do
      App.screens[k] = fn
    end
  end
  return mod
end

function App.emit(hook, ...)
  for i = 1, #App.order do
    local m = App.mods[App.order[i]]
    local fn = m and m[hook]
    if fn then fn(...) end
  end
end

function App.markDirty()
  V.dirty = true
end
V.markDirty = App.markDirty

-- Universal Life Chronicle Logger (paged to SD card via Store so RAM stays tiny!)
function V.log(tag, text)
  V.logbook = V.logbook or {}
  local stamp = V.stamp and V.stamp(0) or ''
  local prefix = (tag and tag ~= '') and ('[' .. tag .. '] ') or ''
  local entry = stamp .. ' · ' .. prefix .. tostring(text or '')
  if V.Store and V.Store.pushPagedEntry then
    V.Store.pushPagedEntry(V.logbook, 'logPages', 'lg', entry)
  else
    V.logbook[#V.logbook + 1] = entry
    if #V.logbook > 40 then table.remove(V.logbook, 1) end
  end
end

-- Transactional wrapper: assigns unique txId, runs fn(), marks dirty, and commits once.
function App.tx(fn)
  local nextId = V.txSeq + 1
  if V.lastTx >= nextId then return false end
  local ok, r1, r2, r3 = pcall(fn, nextId)
  if not ok then
    V.err = tostring(r1)
    return false
  end
  if r1 ~= false then
    V.txSeq = nextId
    V.lastTx = nextId
    V.dirty = true
  end
  return r1, r2, r3
end

-- Localization helper (zero-table-alloc for scalar strings; use Lpick for static tables)
local function L(a, b)
  if V.ru then return a else return b end
end
local function Ltbl(ruTbl, enTbl, idx)
  return (V.ru and ruTbl or enTbl)[idx]
end
V.L = L
V.Ltbl = Ltbl

-- Schrage 31-bit PRNG for terrain generation (never touched by UI or debug mode)
V.rng = V.seed
function V.rand(n)
  local r = (V.rng % 127773) * 16807 - fl(V.rng / 127773) * 2836
  if r <= 0 then r = r + 2147483647 end
  V.rng = r
  return 1 + fl(r / 2147483647 * n)
end

-- Stateless local hash roll (31-bit safe)
function V.roll(i, s, n)
  local h = ((V.seed % 1000003) * 31 + i * 997 + s * 4513 + (V.totalHex or 600) * 11 + V.profile * 71) % 1000003
  h = (h * 1093 + 719) % 1000003
  h = (h * 997 + fl(h / 17) * 13) % 1000003
  return h % n + 1
end

-- Independent Hero/Simulation PRNG stream (saved in state so reload never rerolls outcomes)
V.hr = 19
function V.rollHero(n)
  V.hr = ((V.hr or 19) * 16807) % 100003
  return 1 + V.hr % n
end

-- Cooperative scheduler for e-ink responsiveness
function V.now()
  if ctx and ctx.clock and ctx.clock.millis then return ctx.clock:millis() end
  return 0
end

function V.pause(units)
  local j = V.task
  if not j then return end
  j.left = j.left - units
  if j.left <= 0 or V.now() - j.started >= 24 then
    coroutine.yield()
  end
end

function V.stage(n)
  local j = V.task
  if not j then return end
  j.phase = n
  if n == 1 then j.building = true else V.pause(6) end
end

function V.mem()
  if ctx and ctx.gc and ctx.gc.count then
    local ok, v = pcall(ctx.gc.count, ctx.gc)
    if ok and type(v) == 'number' then
      V.highGC = max(V.highGC or 0, fl(v))
      return fl(v)
    end
  end
end

-- Number & money formatting (fixed negative sign bug from 1.1!)
local function formatGroupedPositive(n)
  local s = string.format("%.0f", fl(n))
  if #s > 3 then
    local head = #s % 3
    if head == 0 then head = 3 end
    s = s:sub(1, head) .. s:sub(head + 1):gsub('(...)', ' %1')
  end
  return s
end

function V.num(n)
  if n < 0 then return '-' .. formatGroupedPositive(-n) end
  return formatGroupedPositive(n)
end

function V.dollars(v)
  if v < 0 then return '-$' .. formatGroupedPositive(-v) end
  return '$' .. formatGroupedPositive(v)
end

function V.cents(c)
  local sign = c < 0 and '-' or ''
  local a = abs(round(c))
  local d, rem = fl(a / 100), a % 100
  if rem == 0 then return sign .. '$' .. formatGroupedPositive(d) end
  return sign .. '$' .. formatGroupedPositive(d) .. L(',', '.') .. string.format('%02d', rem)
end

function V.money(n)
  local sign = n < 0 and '-' or ''
  local a = abs(n)
  local k = a >= 1e9 and 1e9 or a >= 1e6 and 1e6 or a >= 1e3 and 1e3 or 1
  local val = round(a * 10.0 / k) / 10
  local suf = k == 1e9 and L(' млрд', 'B') or k == 1e6 and L(' млн', 'M') or k == 1e3 and L(' тыс.', 'K') or ''
  return sign .. '$' .. val .. suf
end

function V.pct(a, b)
  return b == 0 and '—' or round(a * 100.0 / b) .. '%'
end

function V.per(a, b, k)
  if b == 0 then return '—' end
  local x = round(a * k * 10 / b)
  return fl(x / 10) .. L(',', '.') .. (x % 10)
end

function V.lower(s)
  if not V.ru then return s:lower() end
  local a = string.byte(s, 2)
  if a and a >= 144 and a <= 159 then return string.char(208, a + 32) .. s:sub(3) end
  if a and a >= 160 and a <= 175 then return string.char(209, a - 32) .. s:sub(3) end
  return s
end

-- Calendar & date helpers
local MONTHS_RU = {'Январь','Февраль','Март','Апрель','Май','Июнь','Июль','Август','Сентябрь','Октябрь','Ноябрь','Декабрь'}
local MONTHS_EN = {'January','February','March','April','May','June','July','August','September','October','November','December'}
local SEASONS_RU = {'Весна','Лето','Осень','Зима'}
local SEASONS_EN = {'Spring','Summer','Autumn','Winter'}
local WEEKDAYS_RU = {'Пн','Вт','Ср','Чт','Пт','Сб','Вс'}
local WEEKDAYS_EN = {'Mon','Tue','Wed','Thu','Fri','Sat','Sun'}
local MONTH_LEN = {31,28,31,30,31,30,31,31,30,31,30,31}

function V.calendar() return V.ru and MONTHS_RU or MONTHS_EN end
function V.seasons() return V.ru and SEASONS_RU or SEASONS_EN end
function V.weekdays() return V.ru and WEEKDAYS_RU or WEEKDAYS_EN end

function V.date(m)
  V.month = m
  local s = fl(m % 12 / 3)
  V.season = s == 0 and 4 or s
end

function V.current()
  local s = fl(V.month % 12 / 3)
  return (s == V.season or s == 0 and V.season == 4) and V.month or ({4, 7, 10, 1})[V.season]
end

function V.length(m, y)
  if m == 2 and y % 4 == 0 and (y % 100 ~= 0 or y % 400 == 0) then return 29 end
  return MONTH_LEN[m]
end

function V.future(days)
  local d, m, y = V.day + days, V.current(), V.year
  while d > V.length(m, y) do
    d = d - V.length(m, y)
    m = m + 1
    if m > 12 then m = 1; y = y + 1 end
  end
  while d < 1 do
    m = m - 1
    if m < 1 then m = 12; y = y - 1 end
    d = d + V.length(m, y)
  end
  return d, m, y
end

function V.stamp(days)
  local d, m, y = V.future(days or 0)
  return string.format('%02d.%02d.%04d', d, m, y)
end

-- Sakamoto / Rata Die day-of-week (1 = Monday .. 7 = Sunday)
function V.weekday(d, m, y)
  d = d or V.day; m = m or V.current(); y = y or V.year
  local t = {0, 3, 2, 5, 0, 3, 5, 1, 4, 6, 2, 4}
  if m < 3 then y = y - 1 end
  local w = (y + fl(y / 4) - fl(y / 100) + fl(y / 400) + t[m] + d) % 7
  return w == 0 and 7 or w
end

function V.clockStr()
  return string.format('%02d:%02d', V.hour or 8, V.minute or 0)
end

function V.encode()
  local bits = 0
  for k = 1, 7 do if V.on[k] then bits = bits + 2 ^ (k - 1) end end
  return fl(100 + bits * 100 + V.current())
end

function V.decode(v)
  local bits = v >= 100 and fl(v / 100) - 1 or 23
  for k = 1, 7 do V.on[k] = bits % 2 == 1; bits = fl(bits / 2) end
  V.date(v >= 100 and v % 100 or ({4, 7, 10, 1})[v])
end

-- Fast cached font & drawing primitives (zero per-call closure/table churn!)
local FILL_BLACK = { fill = true }
local FILL_WHITE = { fill = true, color = 0 }

local function getFontEntry(sz)
  local fc = V.fontCache[sz]
  if fc ~= nil then return fc end
  local f = ctx and ctx.fonts and ctx.fonts.small
  if ctx and ctx.fonts and ctx.fonts.size then
    local ok, res = pcall(ctx.fonts.size, ctx.fonts, sz)
    if ok and res then f = res end
  end
  fc = f and { f = f, opt = { font = f } } or false
  V.fontCache[sz] = fc
  return fc
end

local function utf8TrimOne(s)
  local i = #s
  while i > 0 do
    local b = string.byte(s, i)
    if b < 128 or b >= 192 then
      return s:sub(1, i - 1)
    end
    i = i - 1
  end
  return ''
end

function V.line(x, y, u, v)
  V.g:line(clamp(round(x), 0, 479), round(y), clamp(round(u), 0, 479), round(v))
end

function V.box(x, y, w, h)
  V.g:rect(round(x), round(y), round(w), round(h))
end

function V.ink(x, y, w, h)
  V.g:rect(round(x), round(y), round(w), round(h), FILL_BLACK)
end

function V.cut(x, y, w, h)
  V.g:rect(round(x), round(y), round(w), round(h), FILL_WHITE)
end

function V.text(x, y, s, w, sz, mid)
  s = tostring(s)
  w = w or (470 - x)
  sz = sz or 22
  local fc = getFontEntry(sz)
  if not fc then
    V.g:text(round(x), round(y), s)
    return
  end
  local mw = fc.f:measure(s)
  while mw > w and sz > 16 do
    sz = sz - 2
    fc = getFontEntry(sz) or fc
    mw = fc.f:measure(s)
  end
  if mw > w then
    local target = max(8, w - 18)
    -- Fast binary chop by UTF-8 codepoint boundaries when string is way too long
    while #s > 0 and mw > target do
      s = utf8TrimOne(s)
      mw = fc.f:measure(s)
    end
    s = s .. '..'
    mw = fc.f:measure(s)
  end
  if mid then x = x + fl((w - mw) / 2) end
  V.g:text(round(x), round(y), s, fc.opt)
end

function V.bold(x, y, s, w, n, mid)
  V.text(x, y, s, w, n, mid)
  V.text(x + 1, y, s, w, n, mid)
end

function V.wrap(s, y, maxW, lineH)
  maxW = maxW or 439
  lineH = lineH or 28
  local fc = getFontEntry(20) or (ctx and ctx.fonts and ctx.fonts.small and { f = ctx.fonts.small, opt = { font = ctx.fonts.small } })
  if not fc then return y end
  local row = ''
  for w in tostring(s):gmatch('%S+') do
    local nextrow = row == '' and w or (row .. ' ' .. w)
    if fc.f:measure(nextrow) > maxW then
      if y <= 665 then V.g:text(17, y, row, fc.opt) end
      y = y + lineH
      row = w
    else
      row = nextrow
    end
  end
  if row ~= '' and y <= 665 then
    V.g:text(17, y, row, fc.opt)
    y = y + lineH
  end
  return y
end

-- Pooled hitboxes (reuses existing subtables across frames — zero GC per button!)
function V.resetHits()
  V.hitCount = 0
end

function V.hit(x, y, w, h, fn)
  local n = V.hitCount + 1
  V.hitCount = n
  local slot = V.hits[n]
  if slot then
    slot[1], slot[2], slot[3], slot[4], slot[5] = x, y, w, h, fn
  else
    V.hits[n] = { x, y, w, h, fn }
  end
end

function V.btn(x, y, w, h, s, fn)
  V.box(x + 2, y + 2, w - 4, h - 4)
  if s and s ~= '' then
    V.text(x + 6, y + (h - 26) / 2, s, w - 12, 22, true)
  end
  if fn then V.hit(x, y, w, h, fn) end
end

function V.card(x, y, w, h, fn)
  local line = V.line
  line(x + 5, y, x + w - 5, y)
  line(x + 5, y + h, x + w - 5, y + h)
  line(x, y + 5, x, y + h - 5)
  line(x, y + 5, x + 5, y)
  line(x, y + h - 5, x + 5, y + h)
  line(x + w, y + 5, x + w, y + h - 5)
  line(x + w, y + 5, x + w - 5, y)
  line(x + w, y + h - 5, x + w - 5, y + h)
  if fn then V.hit(x, y, w, h, fn) end
end

function V.go(s)
  local fn = V.goCache[s]
  if not fn then
    fn = function() V.screen = s end
    V.goCache[s] = fn
  end
  return fn
end

function V.header(s)
  if V.debug and V.S and V.screen ~= 'start' and V.screen ~= 'new' then
    V.ink(0, 0, 480, 18)
    -- Inverted debug banner at very top so player always sees ОТЛАДКА
    V.text(10, 22, s, 355, 27)
    V.box(370, 22, 100, 28)
    V.text(372, 25, L('ОТЛАДКА','DEBUG'), 96, 17, true)
    V.hit(368, 18, 106, 36, function()
      V.debug = false
      V.layerKey = nil
      V.stocks = nil
    end)
  else
    V.text(14, 10, s, 450, 31)
  end
  V.line(12, 56, 468, 56)
  V.line(12, 59, 468, 59)
end

function V.bottom(fn, label)
  V.btn(6, 645, 468, 56, label or L('Назад', 'Back'), fn or V.go('map'))
end

function V.tab(n, s, fn)
  V.btn(8, 68 + 55 * n, 464, 54, s, fn)
end

function V.info(n, s)
  V.text(16, 69 + 42 * n, s, 450, 23)
end

function V.bar(y, label, value, maxVal)
  maxVal = maxVal or 10
  V.text(23, y, label, 176, 20)
  if maxVal == 10 then
    for j = 1, 10 do
      local x = 188 + j * 20
      if j <= value then V.ink(x, y + 6, 16, 13) else V.box(x, y + 6, 16, 13) end
    end
    V.text(409, y, value .. '/10', 51, 18, true)
  else
    V.box(198, y + 5, 196, 15)
    local fillW = clamp(round(192 * value / max(1, maxVal)), 0, 192)
    if fillW > 0 then V.ink(200, y + 7, fillW, 11) end
    V.text(398, y, tostring(round(value)), 64, 18, true)
  end
end

function V.tabs(labels, actions)
  local cnt = #labels
  local w = fl(462 / cnt)
  for i = 1, cnt do
    local x = 9 + (i - 1) * w
    V.box(x, 160, w, 41)
    V.text(x + 3, 166, labels[i], w - 6, 19, true)
    if i == V.filter then V.ink(x, 196, w, 6) end
    V.hit(x, 157, w, 48, actions and actions[i] or function() V.filter = i; V.page = 1 end)
  end
end

-- Monochrome 11x9 / 11x11 stamps & dock symbols
V.stamps = {
  {2047,1022,508,248,112,112,248,508,1022},
  {1022,1795,1277,1493,1493,1501,1217,1279,768,510},
  {112,504,1020,1018,2041,2047,2047,1022,508},
  {16,56,124,254,511,254,124,56,16},
  {248,508,1022,2047,1365,762,372,168,32},
  {508,1022,771,891,891,891,771,1022,508},
  {112,248,508,1022,2047,1795,1915,1795,2047},
  {28,62,127,957,2046,1787,2047,991,462},
  {112,248,886,1795,1025,1795,1022,376,112,32},
  {32,112,248,508,1022,2047,1987,1022,508,248},
  {112,248,508,1022,2047,508,1022,2047,112,112},
  {32,178,250,32,438,254,32,438,254,32,32},
  {0,124,766,2047,2039,2047,766,124,0},
  {0,12,62,126,252,504,1008,2046,2047},
  {16,48,120,120,252,510,1023,1023,510,252},
  {32,112,112,248,2047,2047,112,112,508,216},
  {1022,2047,1795,1795,2047,1911,2047,1022,396,774},
  {4,252,1980,2044,2044,1020,4,4,4,4,31},
  {112,112,80,1655,1911,1365,1911,1365,1911,2047},
  {168,136,292,292,324,514,514,546,1025,1057},
  {2047,1025,1533,1025,1533,1025,1533,1025,2047},
  {32,32,248,32,32,547,955,955,2047},
  {1025,1285,681,337,161,337,681,1285,1025},
}

function V.badge(x, y, k, s)
  local mask = V.stamps[k] or V.stamps[1]
  for b = 1, #mask do
    local v = mask[b]
    local a = 0
    while v > 0 do
      if v % 2 == 0 then
        a = a + 1; v = fl(v / 2)
      else
        local start = a
        repeat a = a + 1; v = fl(v / 2) until v % 2 == 0
        V.ink(x + (start - 5) * s, y + (b - 6) * s, (a - start) * s, s)
      end
    end
  end
end

V.symbols = {
  {0x082,0x1c6,0x32a,0x212,0x612,0x492,0x492,0x492,0x492,0x52e,0x638}, -- 1: Map
  {0x020,0x070,0x050,0x0f8,0x5fd,0x777,0x555,0x777,0x471,0x451,0x7df}, -- 2: Place (town/camp)
  {0x070,0x088,0x104,0x104,0x088,0x070,0x18c,0x202,0x401,0x401,0x7ff}, -- 3: Hero
  {0x0f8,0x088,0x7ff,0x401,0x471,0x7fd,0x471,0x401,0x401,0x401,0x7ff}, -- 4: Briefcase / Affairs
  {0x3fc,0x402,0x702,0x102,0x17a,0x102,0x17a,0x102,0x1ff,0x102,0x0fc}, -- 5: Journal / Notebook
  {0x0f8,0x306,0x252,0x451,0x451,0x7ff,0x451,0x451,0x252,0x306,0x0f8}, -- 6: Globe / World
  {0x1ff,0x301,0x401,0x4ff,0x408,0x408,0x408,0x400,0x400,0x400,0x400}, -- 7: Flag
  {0x020,0x0d8,0x306,0x401,0x603,0x52d,0x471,0x421,0x326,0x0f8,0x020}, -- 8: Resource/Gear
}

function V.symbol(x, y, k, s, inv)
  local dot = inv and V.cut or V.ink
  local sym = V.symbols[k] or V.symbols[1]
  for a = 1, #sym do
    local bits = sym[a]
    local run
    for m = 10, -1, -1 do
      if m >= 0 and fl(bits / 2 ^ m) % 2 == 1 then
        run = run or m
      elseif run then
        dot(x + (5 - run) * s, y + (a - 6) * s, (run - m) * s, s)
        run = nil
      end
    end
  end
end

-- Zero-substring-alloc start screen logo renderer
local LOGO_RLE = '480101460205440309430411410515390619370711490711360810510810340911520911321011541011301111561111281211581211271311591311251411611411231511631511211612641612191712661712181811681811161911601906701911142012392001592008712012122112382103572112732112112211382203572212752211092312372305562314762312072412362407552416782412072510352508552516802510072608352604402604552616822608072707342704412704552716832707072805332805412805552816852805072905322905422904552916852905073005323004433004563014853005073105313104433105573112853105073205303205443204573212853205073305303304453304593308853305073405293404453405603406853405073505283504463504633501853505073605273605463605623603853605073705273704353701473705613705853705073805263804333803423801483805603807853805073905253904323905413903483905593904643904853905074005254004314007414005494005584004654004854005074105234101254103294109404107504105574104664103854105074205234201264201284211404209504205564205674203854205074305224303264324514309674304854305074405224403274432684404854405074505214505274531694504854405074605214605284630604601704603854605074705204707284729594702644702714702744701854705074805204807294827584804644803744801854805074905194909294926574905634906734903854905075005195009305025565015735003855005075105165101185111305124555116725105785101855105075205195209315209595211725205795201855205075305155301195309315313575313715307795301855305075405145401185411325415555414715407805401855405075505135503185511315513535516705509805502855505075605135603175613315610515617705609815602855605075708195709325706495719695711815703855705075808185811325806475820705809825808075907175913335905515916705909825908076009176013316007556011696011836007076108166115326110596108696111826108076207226203336212636204686213826208076307226303336316706309836307076406226403346418696411836407076512226503286528686513846506076612226603286626686613826608076712226703286724676715836707076812286822646801846806076912286920626903846906077012287017617003857005077136597131077234577233097330557333117426537433127524517534147622507633167719487733187817467833197915477931218016488028238116498125258217498223278317508320288419518418308519528515328620538612348729368825378923399019419115439211449309469405489501'
function V.icon(x, y, k)
  for j = 1, #LOGO_RLE, 6 do
    local b1, b2, b3, b4, b5, b6 = string.byte(LOGO_RLE, j, j + 5)
    local a = (b1 - 48) * 10 + (b2 - 48)
    local b = (b3 - 48) * 10 + (b4 - 48)
    local w = (b5 - 48) * 10 + (b6 - 48)
    V.ink(x + (a - 48) * k, y + (b - 48) * k, w * k, k)
  end
end

-- Checksum & String Serialization Utilities (safe escaping for custom names/notes)
function V.hash(s)
  local h = 1
  for i = 1, #s do h = (h * 131 + string.byte(s, i)) % 10000019 end
  return h
end

function V.esc(s)
  if not s or s == '' then return '' end
  return (tostring(s):gsub('([%%|;:,~=])', function(c) return string.format('%%%02X', string.byte(c)) end))
end

function V.unesc(s)
  if not s or s == '' then return '' end
  return (s:gsub('%%(%x%x)', function(hex) return string.char(tonumber(hex, 16)) end))
end
