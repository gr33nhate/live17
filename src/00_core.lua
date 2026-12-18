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
  oy = 0,            -- Vertical offset applied by every drawing primitive (framed screens)
  nav = {},          -- Screen stack for Back (see 99_boot)
  inGame = nil,      -- nil: unknown (tests), false: start menu, true: a life is loaded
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
-- A build may hold the texts of one language only (App.only); the loader then swaps to the other one
function V.setRu(on) if App.only then on = App.only == 'ru' end; V.ru = on and true or false end
do -- the language of the last visit, until the list of saves says otherwise
  local ok, code = pcall(function() return ctx.storage:read('lang.txt') end)
  V.setRu(not (ok and type(code) == 'string' and code:match('^en')))
end
function V.otherLang()
  if not App.only then
    V.setRu(not V.ru); V.layerKey = nil
    pcall(function() ctx.storage:write('lang.txt', V.ru and 'ru' or 'en') end) -- the loader greets in this language
    if V.Store then V.Store.saveIndex() end
    return
  end
  if not _G.L17swap then return end
  if V.Store and V.playing() and V.inGame and V.dirty then V.Store.saveSlot(0, true) end
  V.swapTo = App.only == 'ru' and 'en' or 'ru'
end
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

-- A new life must not inherit anything from the previous one: every module returns to defaults.
-- ---------------------------------------------------------------- code that lies on the card (tools/cold_code.py)
-- Big functions of rare screens are stubs here; the first call reads the real one from its shelf. App.F holds those in use
App.F = {}
local open, held, many = {}, 0, 0
function App.cold(id, ups)
  local n = fl(id / 1000)
  local s = open[n]
  if not s then
    local ok
    App.V.tidy(true) -- a file is read into one piece of memory: there must be room for it
    ok, s = App.shelf(n)
    App.reads = (App.reads or 0) + 1
    if not ok and App.V.full(s) then App.V.clean(); ok, s = App.shelf(n) end -- pictures go first: what was begun must be finished
    if not ok or type(s) ~= 'table' then error(tostring(s), 0) end
    open[n] = s
  end
  local f = s[id % 1000](ups())
  if held == 0 then App.F[id] = f; many = many + 1 end
  return f
end
function App.coldShut() if next(open) then open = {} end end -- the shelf goes back as soon as the screen is there
function App.coldDrop(few) if many > (few or 0) then App.F, many = {}, 0; App.seenScreens = nil end end
-- While a life is replaced, the state of the modules changes under the functions: none of them is kept
function App.coldHold(d) held = d == 0 and 0 or max(0, held + d); App.coldDrop() end

function App.resetState()
  App.coldHold(1)
  V.elapsed = 0 -- "not before day N" defaults must not count from the previous life
  for i = 1, #App.order do
    local name = App.order[i]
    local m = App.mods[name]
    if m.reset then m.reset()
    elseif m.unpack and name ~= 'hero_health' and name ~= 'world' then m.unpack(nil) end
    if m.setExtra and name ~= 'hero_health' then m.setExtra({}) end
  end
  if V.Scene then V.Scene.shut() end
  V.hr = 19
  V.report, V.event, V.dlg, V.cancel, V.err = nil, nil, nil, nil, nil
  V.nav = {}
  App.coldHold(-1)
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
-- The build may write frequent Russian letters as one byte (tools/lua_letters.py); App.let turns them back.
local letters
if App.let then
  letters = {}
  for byte, ch in pairs(App.let) do letters[string.char(byte)] = ch end
end
-- The package holds the texts in its data section (tools/text_bank.py): the code carries L(-n) or a mark of four bytes, \11 and
-- three signs that number a line of ru.txt or en.txt. A line is read when it is shown and a few hundred are remembered.
-- The reader of lines is checked against line 0; where it fails the whole file is read into one string instead.
local SIGNS, bank = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-', nil
local function signs(s, i, n)
  local v = 0
  for k = i, i + n - 1 do v = v * 64 + SIGNS:find(s:sub(k, k), 1, true) - 1 end
  return v
end
local function bankWhole(b)
  if b.rd then pcall(b.rd.close, b.rd); b.rd = nil end
  b.all = ctx.package:read(b.name .. '.txt')
  if type(b.all) ~= 'string' then error('no texts: ' .. b.name, 0) end
  App.bankMode = 'whole'
end
local function bankOpen(name)
  local p = ctx.package
  local b = { name = name, idx = p and p:read(name .. 'idx.txt'), cache = {}, n = 0 }
  if type(b.idx) ~= 'string' then error('no texts: ' .. name, 0) end
  local ok, rd = pcall(p.open_text, p, name .. '.txt')
  if ok and rd then
    local good, line = pcall(function() rd:seek(0); return rd:read_line() end)
    if good and type(line) == 'string' and line:gsub('[\r\n]+$', '') == 'OK17' then b.rd = rd else pcall(rd.close, rd) end
  end
  App.bankMode = 'line'
  if not b.rd then bankWhole(b) end
  if bank and bank.rd then pcall(bank.rd.close, bank.rd) end
  bank = b
end
local function bankGet(n)
  local name = V.ru and 'ru' or 'en'
  if not bank or bank.name ~= name then bankOpen(name) end
  local b = bank
  local s = b.cache[n]
  if s then return s end
  local off, nxt = signs(b.idx, n * 4 + 1, 4), signs(b.idx, n * 4 + 5, 4)
  if b.rd then
    local ok, line = pcall(function() b.rd:seek(off); return b.rd:read_line() end)
    if ok and type(line) == 'string' then
      line = line:gsub('[\r\n]+$', '')
      if #line == nxt - off - 1 then s = line end
    end
    if not s then bankWhole(b) end -- a line came back cut or not at all: this reader is not used again
  end
  if not s then s = b.all:sub(off + 1, nxt - 1) end
  if s:find('\1', 1, true) then s = s:gsub('\1', '\n') end
  if b.n >= 400 then b.cache, b.n = {}, 0 end
  b.cache[n], b.n = s, b.n + 1
  return s
end
local function bankMark(code) return bankGet(signs(code, 1, 3)) end
function V.bankShut() if bank then bank.cache, bank.n = {}, 0 end end
local function L(a, b)
  local s
  if V.ru then s = a or b else s = b or a end
  if type(s) == 'number' then return s < 0 and bankGet(-s) or s end -- L(-n): the line n
  if type(s) == 'string' and s:find('\11', 1, true) then return (s:gsub('\11(...)', bankMark)) end
  if not V.ru then return b or a end -- a name kept in a save of the other language has one text only
  if letters and type(a) == 'string' then
    if App.grp and a:find('\127', 1, true) then a = a:gsub('\127([^\127]*)\127?', function(s) return (s:gsub('[%a~^@&*+=%[%]\195-\207\210-\225\227-\244]', App.grp)) end) end
    return (a:gsub('[\1-\8\14-\31\192\193\245-\255]', letters))
  end
  return a or b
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

-- a break that is taken for certain, between two heavy parts of one picture
function V.rest() local j = V.task; if j then local h = j.hush; j.hush = nil; V.pause(999); j.hush = h end end
function V.pause(units)
  local j = V.task
  if not j then return end
  j.left = j.left - units
  local ms = V.now() - j.started
  if j.hush and ms > 0 and ms < 100 then return end -- few and long steps: the sooner the picture is ready
  if j.left <= 0 or ms >= 24 then
    local g, oy, frame = V.g, V.oy, V.frameOn -- the screen may be repainted meanwhile
    coroutine.yield()
    V.g, V.oy, V.frameOn = g, oy, frame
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


-- A short sum for narrow places: 5596 as it is, then $50.5k, $5.5M, $1.2B
function V.money(n)
  local a, sign = abs(round(n or 0)), (n or 0) < 0 and '-' or ''
  if a < 10000 then return V.dollars(round(n or 0)) end
  local u, name = 1e3, 'k'
  if a >= 1e6 then u, name = 1e6, 'M' end
  if a >= 1e9 then u, name = 1e9, 'B' end
  return sign .. '$' .. (string.format('%.1f', fl(a * 10 / u + 1e-6) / 10):gsub('%.0$', '')) .. name
end

function V.pct(a, b)
  return b == 0 and '—' or round(a * 100.0 / b) .. '%'
end

function V.per(a, b, k)
  if b == 0 then return '—' end
  local x = round(a * k * 10 / b)
  return fl(x / 10) .. L(',', '.') .. (x % 10)
end

-- Wrapped text in a narrower column; returns the y below it
function V.wrapAt(s, x, y, w, lineH, maxLines)
  local size = lineH <= 21 and 17 or 19
  local room, line, n = fl(w / (size * 0.53)), '', 0
  for word in tostring(s):gmatch('%S+') do
    local try = line == '' and word or line .. ' ' .. word
    local _, len = try:gsub('[^\128-\191]', '')
    if len > room and line ~= '' then
      V.text(x, y, line, w, size); y = y + lineH; n = n + 1
      if n >= (maxLines or 99) then return y end
      line = word
    else line = try end
  end
  if line ~= '' then V.text(x, y, line, w, size); y = y + lineH end
  return y
end

function V.lower(s)
  if not V.ru then return s:lower() end
  local a = string.byte(s, 2)
  if a and a >= 144 and a <= 159 then return string.char(208, a + 32) .. s:sub(3) end
  if a and a >= 160 and a <= 175 then return string.char(209, a - 32) .. s:sub(3) end
  return s
end

function V.upper(s)
  if not V.ru then return s:sub(1, 1):upper() .. s:sub(2) end
  local a, b = string.byte(s, 1, 2)
  if a == 208 and b and b >= 176 then return string.char(208, b - 32) .. s:sub(3) end
  if a == 209 and b and b <= 143 then return string.char(208, b + 32) .. s:sub(3) end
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
  V.g:line(clamp(round(x), 0, 479), round(y + V.oy), clamp(round(u), 0, 479), round(v + V.oy))
end

function V.box(x, y, w, h)
  V.g:rect(round(x), round(y + V.oy), round(w), round(h))
end

function V.ink(x, y, w, h)
  V.g:rect(round(x), round(y + V.oy), round(w), round(h), FILL_BLACK)
end

function V.cut(x, y, w, h)
  V.g:rect(round(x), round(y + V.oy), round(w), round(h), FILL_WHITE)
end

-- The reader's fonts have no arrows, triangles or circles (it prints an empty square), so these are drawn.
-- Each is cut out of the text and replaced with a figure of the same height
local PLAIN = { ['№ '] = 'N ', ['№'] = 'N ', ['×'] = 'x', ['…'] = '...', ['–'] = '-', ['−'] = '-', ['•'] = '·' }
local SIGN = { ['‹'] = 0.42, ['›'] = 0.42, ['▲'] = 0.8, ['▼'] = 0.8, ['→'] = 1.0, ['●'] = 0.72, ['○'] = 0.72 }
local function plain(s)
  if not s:find('[\194\195\226]') then return s, false end
  for a, b in pairs(PLAIN) do if s:find(a, 1, true) then s = s:gsub(a, b) end end
  return s, s:find('\226[\128\134\150\151]') ~= nil
end
-- calls part(text) or sign(char) for the pieces of a line
local function pieces(s, part, sign)
  local from, i = 1, 1
  while i <= #s do
    if string.byte(s, i) == 226 then
      local c = s:sub(i, i + 2)
      if SIGN[c] then
        if i > from then part(s:sub(from, i - 1)) end
        sign(c); i = i + 3; from = i
      else i = i + 3 end
    else i = i + 1 end
  end
  if from <= #s then part(s:sub(from)) end
end
local function widthOf(f, s, sz)
  local _, odd = plain(s)
  if not odd then return f:measure(s) end
  local n = 0
  pieces(s, function(t) n = n + f:measure(t) end, function(c) n = n + round(SIGN[c] * sz) end)
  return n
end
local function drawSign(c, x, y, sz)
  local h = max(4, fl(sz * 0.26))
  local cy = y + fl(sz * 0.6)
  local function go(p)
    if V.g.polyline then V.g:polyline(p) else for k = 1, #p - 3, 2 do V.g:line(p[k], p[k + 1], p[k + 2], p[k + 3]) end end
  end
  if c == '‹' or c == '›' then
    local d = fl(h * 0.8)
    local a, b = x + d + 1, x + 1
    if c == '›' then a, b = b, a end
    go({ a, cy - h, b, cy, a, cy + h, a + 1, cy + h, b + 1, cy, a + 1, cy - h })
  elseif c == '▲' or c == '▼' then
    local p, flip = {}, false
    for k = 0, h do
      local yy = c == '▲' and cy - fl(h / 2) + k or cy + fl(h / 2) - k
      local l, r = x + h + 1 - k, x + h + 1 + k
      if flip then l, r = r, l end
      flip = not flip
      p[#p + 1] = l; p[#p + 1] = yy; p[#p + 1] = r; p[#p + 1] = yy
    end
    go(p)
  elseif c == '→' then
    local e = x + fl(sz * 0.85)
    go({ x + 2, cy, e, cy, e - 5, cy - 5, e, cy, e - 5, cy + 5, e, cy, e, cy + 1, x + 2, cy + 1 })
  else
    local r = max(3, fl(sz * 0.24))
    local cx = x + r + 1
    if c == '○' then
      local q = fl(r * 0.7 + 0.5)
      go({ cx - r, cy, cx - q, cy - q, cx, cy - r, cx + q, cy - q, cx + r, cy, cx + q, cy + q, cx, cy + r, cx - q, cy + q, cx - r, cy })
    else
      local p, flip = {}, false
      for k = -r, r do
        local q = fl((r * r - k * k) ^ 0.5 + 0.5)
        local l, t = cx - q, cx + q
        if flip then l, t = t, l end
        flip = not flip
        p[#p + 1] = l; p[#p + 1] = cy + k; p[#p + 1] = t; p[#p + 1] = cy + k
      end
      go(p)
    end
  end
end
-- one line of text at real pixels
local function put(x, y, s, opt, f, sz)
  local odd
  s, odd = plain(s)
  if not odd or not f then V.g:text(x, y, s, opt); return end
  pieces(s, function(t)
    if t:find('%S') then V.g:text(x, y, t, opt) end
    x = x + f:measure(t)
  end, function(c) drawSign(c, x, y, sz); x = x + round(SIGN[c] * sz) end)
end

-- 1 год, 2 года, 5 лет
function V.years(n)
  local a, b = n % 10, n % 100
  return n .. L(a == 1 and b ~= 11 and ' год' or a > 1 and a < 5 and (b < 12 or b > 14) and ' года' or ' лет', ' y')
end
function V.text(x, y, s, w, sz, mid)
  s = plain(tostring(s))
  w = w or (470 - x)
  sz = sz or 22
  local fc = getFontEntry(sz)
  if not fc then
    put(round(x), round(y + V.oy), s)
    return
  end
  local mw = widthOf(fc.f, s, sz)
  while mw > w and sz > 16 do
    sz = sz - 2
    fc = getFontEntry(sz) or fc
    mw = widthOf(fc.f, s, sz)
  end
  if mw > w then
    local target = max(8, w - 18)
    -- Fast binary chop by UTF-8 codepoint boundaries when string is way too long
    while #s > 0 and mw > target do
      s = utf8TrimOne(s)
      mw = widthOf(fc.f, s, sz)
    end
    s = s .. '..'
    mw = widthOf(fc.f, s, sz)
  end
  if mid then x = x + fl((w - mw) / 2) end
  put(round(x), round(y + V.oy), s, fc.opt, fc.f, sz)
end

-- Text that ends at x
function V.right(x, y, s, sz)
  local fc = getFontEntry(sz)
  local w = fc and widthOf(fc.f, plain(tostring(s)), sz) or 8 * #s
  V.text(x - w, y, s, w + 4, sz)
end
-- A scale with named ends: tap or drag anywhere on it. i of n is the chosen place, n - 1 gaps; marks = how many strokes to draw
function V.scale(x, y, w, i, n, lo, hi, set, marks)
  local at = round(x + (w - 1) * (i - 1) / (n - 1))
  V.ink(x, y + 12, at - x, 5); V.box(x, y + 12, w, 5)
  marks = marks or n
  for k = 1, marks do local t = round(x + (w - 1) * (k - 1) / (marks - 1)); V.line(t, y + 19, t, y + 24) end
  V.ink(at - 9, y, 19, 29); V.cut(at - 7, y + 2, 15, 25)
  for k = -3, 3, 3 do V.line(at + k, y + 7, at + k, y + 21) end
  V.text(x - 4, y + 30, lo, w / 2, 16); V.right(x + w + 4, y + 30, hi, 16)
  V.hit(max(0, x - 14), y - 8, min(479, x + w + 14) - max(0, x - 14), 52, function(px) set(clamp(round((px - x) * (n - 1) / (w - 1)) + 1, 1, n)) end, lo .. ' - ' .. hi)
end

function V.bold(x, y, s, w, n, mid)
  V.text(x, y, s, w, n, mid)
  V.text(x + 1, y, s, w, n, mid)
end

-- Word wrap at x = 17. Font follows the line height, so tight cards never get overlapping rows.
-- maxLines (optional) truncates with '..' instead of running over the next widget.
function V.wrap(s, y, maxW, lineH, maxLines)
  maxW = maxW or 439
  lineH = lineH or 26
  local sz = lineH < 20 and 16 or lineH <= 22 and 18 or 20
  local fc = getFontEntry(sz) or (ctx and ctx.fonts and ctx.fonts.small and { f = ctx.fonts.small, opt = { font = ctx.fonts.small } })
  if not fc then return y end
  local limit = V.frameOn and 684 or 776
  local row, n = '', 0
  local function line(str)
    n = n + 1
    if V.cap then V.cap[#V.cap + 1] = str elseif y + V.oy <= limit then put(17, round(y + V.oy), str, fc.opt, fc.f, sz) end -- V.cap: collect the lines, draw nothing
    y = y + lineH
  end
  for para in (plain(tostring(s)) .. '\n'):gmatch('(.-)\n') do
    for w in para:gmatch('%S+') do
      local nextrow = row == '' and w or (row .. ' ' .. w)
      if row ~= '' and widthOf(fc.f, nextrow, sz) > maxW then
        if maxLines and n + 1 >= maxLines then
          while #row > 0 and widthOf(fc.f, row .. '..', sz) > maxW do row = utf8TrimOne(row) end
          line(row .. '..')
          return y
        end
        line(row)
        row = w
      else
        row = nextrow
      end
    end
    if row ~= '' then
      line(row); row = ''
      if maxLines and n >= maxLines then return y end
    end
  end
  return y
end

-- Pooled hitboxes (reuses existing subtables across frames — zero GC per button!)
function V.resetHits()
  V.hitCount = 0
end

function V.hit(x, y, w, h, fn, label)
  local n = V.hitCount + 1
  V.hitCount = n
  y = y + V.oy
  local slot = V.hits[n]
  if slot then
    slot[1], slot[2], slot[3], slot[4], slot[5], slot[6] = x, y, w, h, fn, label
  else
    V.hits[n] = { x, y, w, h, fn, label }
  end
end

function V.btn(x, y, w, h, s, fn)
  V.box(x + 2, y + 2, w - 4, h - 4)
  if s and s ~= '' then
    V.text(x + 6, y + (h - 26) / 2, s, w - 12, 22, true)
  end
  if fn then V.hit(x, y, w, h, fn, s) end
end

function V.card(x, y, w, h, fn)
  if V.g.polyline then
    local a, b, c, d = round(x), round(y + V.oy), min(479, round(x + w)), round(y + h + V.oy)
    V.g:polyline({ a + 5, b, c - 5, b, c, b + 5, c, d - 5, c - 5, d, a + 5, d, a, d - 5, a, b + 5, a + 5, b })
  else
    local line = V.line
    line(x + 5, y, x + w - 5, y)
    line(x + 5, y + h, x + w - 5, y + h)
    line(x, y + 5, x, y + h - 5)
    line(x, y + 5, x + 5, y)
    line(x, y + h - 5, x + 5, y + h)
    line(x + w, y + 5, x + w, y + h - 5)
    line(x + w, y + 5, x + w - 5, y)
    line(x + w, y + h - 5, x + w - 5, y + h)
  end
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

-- Navigate to a screen and say explicitly which tab it must open on
function V.open(s, filter, page)
  V.screen = s
  V.navFilter = filter or 1
  V.filter, V.page = V.navFilter, page or 1
end

-- One-line message (or error). Drawn in place of the title, so it never covers a control.
function V.toast(y, h, w)
  V.toastShown = true
  w = w or 468
  V.box(6, y, w, h); V.box(8, y + 2, w - 4, h - 4)
  local keep = V.frameOn; V.frameOn = nil
  V.wrap(V.err, y + (h >= 48 and 6 or 4), w - 22, w < 400 and 16 or 19, w < 400 and 3 or 2)
  V.frameOn = keep
end

-- First line of every in-game screen: clock, money and all four conditions
local function vital(x, w, label, v, low)
  if low then V.box(x, 4, w, 26) end
  V.text(x + 2, 7, label .. ' ' .. v, w - 4, 17, true)
end
function V.statusLine()
  local p = V.person
  if not p then return end
  local oy = V.oy; V.oy = 0
  V.bold(8, 6, V.clockStr(), 54, 18)
  V.bold(66, 6, V.money(p.cash or 0), 79, 18)
  vital(146, 60, L('Зд','HP'), round(p.health or 0), (p.health or 0) < 35)
  vital(207, 76, L('Бодр','En'), round(p.energy or 0), (p.energy or 0) < 25)
  vital(284, 66, L('Сыт','Fd'), round(p.satiety or 0), (p.satiety or 0) < 35)
  vital(351, 76, L('Нерв','St'), round(p.stress or 0), (p.stress or 0) >= 65)
  if not V.frameModal and App.screens.care then for k = 1, 4 do V.hit(({ 146, 207, 284, 351 })[k], 0, ({ 60, 76, 66, 76 })[k], 34, function() V.open('care', k) end, ({ L('Здоровье','Health'), L('Бодрость','Energy'), L('Сытость','Food'), L('Нервы','Nerves') })[k]) end end
  local okB, bat = pcall(function() return ctx.device:battery().percent end)
  bat = okB and tonumber(bat) or nil
  V.text(429, 8, V.debug and 'DBG' or bat and (round(bat) .. '%') or '', 49, 16, true)
  V.line(0, 34, 479, 34)
  V.oy = oy
end

-- Framed layout (real pixels): status 0-34, title/back 35-83, work area 84-702, dock 704-800.
-- Screens keep their own 0-700 coordinates; V.oy moves the work area under the title.
local TAB_SHIFT, PLAIN_SHIFT = -70, 18
function V.header(s, sub)
  if V.frameOn then
    V.oy = 0
    V.statusLine()
    local w = 480
    if not V.frameModal and V.UI.skips(83) then w = 351 end
    if V.err then
      V.toast(36, 46, w - 12)
      if not V.frameModal then V.hit(0, 35, w, 48, V.back) end
    elseif V.frameModal then
      V.bold(14, sub and 37 or 45, s, 452, 23)
    else
      V.bold(12, 41, '‹', 22, 28)
      V.bold(36, sub and 37 or 45, s, w - 40, 23)
      V.hit(0, 35, w, 48, V.back, L('Назад','Back'))
    end
    if sub and not V.err then V.text(V.frameModal and 14 or 36, 63, sub, w - 40, 16) end
    V.line(0, 83, 479, 83)
    V.oy = V.frameTabs and TAB_SHIFT or PLAIN_SHIFT
    return
  end
  if V.err then
    V.toast(4, 48)
  else
    V.text(14, 10, s, 450, 29)
  end
  V.line(12, 56, 468, 56)
  V.line(12, 59, 468, 59)
end

-- Framed screens return through the title, the dock or the hardware key, so the old bottom
-- "Back" button exists only where it is a real action (custom label) or there is no frame.
function V.bottom(fn, label)
  if V.frameOn then
    V.backFn = fn
    if label then
      local oy = V.oy; V.oy = 0
      V.btn(6, V.frameModal and 726 or 646, 468, 56, label, fn)
      V.oy = oy
    end
    return
  end
  V.backFn = fn
  V.btn(6, 722, 468, 62, label or L('Назад', 'Back'), fn or V.back)
end

-- Own yes/no dialog. Nothing is executed until the player presses the confirm button.
function V.confirm(title, text, fn, yes)
  V.dlg = { title = title, text = text, fn = fn, yes = yes, from = V.screen, filter = V.filter, page = V.page }
  V.screen = 'confirm'
end
function V.dialogAnswer(ok)
  local d = V.dlg
  if not d then V.screen = 'start'; return end
  V.dlg = nil
  V.screen, V.filter, V.page = d.from, d.filter, d.page
  if ok and d.fn then d.fn() end
end

-- Pager: shows "‹ 2 / 5 ›" when a list does not fit; side buttons turn the same pages.
-- Returns the first and the last index to draw.
function V.pager(y, total, per)
  local n = max(1, fl((total + per - 1) / per))
  V.pageMax = n
  V.page = clamp(V.page or 1, 1, n)
  if n > 1 then
    V.btn(8, y, 130, 50, '‹', function() V.page = max(1, V.page - 1) end)
    V.text(142, y + 14, V.page .. ' / ' .. n .. '   ▲▼', 196, 18, true)
    V.btn(342, y, 130, 50, '›', function() V.page = min(n, V.page + 1) end)
  end
  return (V.page - 1) * per + 1, min(total, V.page * per)
end

-- One text box for any long text: blocks of { head, text } are cut into lines; what does not fit
-- between y and bottom goes onto pages turned by two buttons at the bottom. key keeps the page apart for each text.
V.flowAt = {}
function V.flow(blocks, y, bottom, key)
  local rows = {}
  for _, b in ipairs(blocks) do
    if b[1] then rows[#rows + 1] = { 36, b[1], true } end
    V.cap = {}; V.wrap(b[2], 0, 444, 24); local got = V.cap; V.cap = nil
    for i, s in ipairs(got) do rows[#rows + 1] = { i == #got and 36 or 24, s } end
  end
  local h, all = bottom - y, 0
  for _, r in ipairs(rows) do all = all + r[1] end
  local pages, at = { 1 }, 0
  if all > h then h = h - 50; for i, r in ipairs(rows) do if at + r[1] > h and at > 0 then pages[#pages + 1] = i; at = 0 end; at = at + r[1] end end
  local n = #pages; local p = clamp(V.flowAt[key] or 1, 1, n); V.flowAt[key] = p
  local last = (pages[p + 1] or #rows + 1) - 1
  for i = pages[p], last do local r = rows[i]
    if r[3] then V.bold(16, y, r[2], 448, 22); V.ink(16, y + 30, 60, 2) else V.wrap(r[2], y, 444, 24) end
    y = y + r[1]
  end
  if n > 1 then
    V.btn(8, bottom - 46, 150, 44, L('‹ Назад', '‹ Back'), function() V.flowAt[key] = max(1, p - 1) end)
    V.text(160, bottom - 34, p .. ' / ' .. n, 160, 18, true)
    V.btn(322, bottom - 46, 150, 44, L('Дальше ›', 'Next ›'), function() V.flowAt[key] = min(n, p + 1) end)
  end
  return y, n
end

function V.tab(n, s, fn)
  V.btn(8, 70 + 60 * n, 464, 56, s, fn)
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
  V.tabCount, V.tabActions = cnt, actions
  V.filter = clamp(V.filter or 1, 1, cnt)
  for i = 1, cnt do
    local x = 9 + (i - 1) * w
    V.box(x, 158, w, 43)
    V.text(x + 3, 167, labels[i], w - 6, 18, true)
    if i == V.filter then V.ink(x, 195, w, 6) end
    V.hit(x, 156, w, 50, actions and actions[i] or function() V.filter = i; V.page = 1 end, labels[i])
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

-- Equal runs of neighbouring rows are merged, so a symbol costs about ten commands instead of thirty
local merged = {}
function V.mergeRuns(rows)
  local out, open = {}, {}
  for y = 1, #rows do
    local nxt = {}
    for k = 1, #rows[y], 2 do
      local key = rows[y][k] * 64 + rows[y][k + 1]
      local r = open[key]
      if r then r[4] = r[4] + 1 else r = { rows[y][k], y - 1, rows[y][k + 1], 1 }; out[#out + 1] = r end
      nxt[key] = r
    end
    open = nxt
  end
  return out
end
function V.symbol(x, y, k, s, inv)
  local dot = inv and V.cut or V.ink
  local list = merged[k]
  if not list then
    local sym, rows = V.symbols[k] or V.symbols[1], {}
    for a = 1, #sym do
      local row, run = {}, nil
      for m = 10, -1, -1 do
        if m >= 0 and (sym[a] >> m) & 1 == 1 then run = run or m
        elseif run then row[#row + 1] = 5 - run; row[#row + 1] = run - m; run = nil end
      end
      rows[a] = row
    end
    list = V.mergeRuns(rows); merged[k] = list
  end
  for a = 1, #list do local r = list[a]; dot(x + r[1] * s, y + (r[2] - 5) * s, r[3] * s, r[4] * s) end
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

-- Compact recursive serializer for module "extra" state: numbers, strings, booleans and nested tables.
-- A module adds extra() -> table and setExtra(table); Store keeps it next to the old pack() formats,
-- so new fields never break old saves. Functions are skipped.
-- Everything goes into one list of pieces and is joined once: joined table by table it took twenty times its own size
local function packV(v, depth, out)
  local ty = type(v)
  if ty == 'number' then
    if v ~= v or v == math.huge or v == -math.huge then return 'n0' end
    return 'n' .. (v == fl(v) and string.format('%.0f', v) or (string.format('%.4f', v):gsub('%.0000$', '')))
  elseif ty == 'boolean' then return v and 'b1' or 'b0'
  elseif ty == 'string' then
    if not v:find('[%%|;:,~={}\n]') then return 's' .. v end
    return 's' .. (V.esc(v):gsub('[{}\n]', function(c) return string.format('%%%02X', string.byte(c)) end))
  elseif ty == 'table' and depth < 6 then
    local keys, by = {}, {}
    for k, x in pairs(v) do
      local kt, xt = type(k), type(x)
      if (kt == 'number' or kt == 'string') and (xt == 'number' or xt == 'boolean' or xt == 'string' or xt == 'table' and depth < 5) then
        local ks = packV(k, depth + 1); keys[#keys + 1] = ks; by[ks] = x
      end
    end
    table.sort(keys) -- stable order: equal state always gives an equal string
    out[#out + 1] = '{'
    for i, ks in ipairs(keys) do
      out[#out + 1] = i > 1 and ',' or ''; out[#out + 1] = ks; out[#out + 1] = '='
      local s = packV(by[ks], depth + 1, out)
      if s then out[#out + 1] = s end
    end
    out[#out + 1] = '}'
  end
end
function V.packT(t) local out = {}; packV(t or {}, 0, out); return table.concat(out) end

function V.unpackT(s)
  if type(s) ~= 'string' or s:sub(1, 1) ~= '{' then return {} end
  local pos = 1
  local function val()
    local c = s:sub(pos, pos)
    if c == '{' then
      pos = pos + 1
      local t = {}
      while pos <= #s and s:sub(pos, pos) ~= '}' do
        local k = val()
        if s:sub(pos, pos) ~= '=' then return t end
        pos = pos + 1
        local x = val()
        if k ~= nil then t[k] = x end
        if s:sub(pos, pos) == ',' then pos = pos + 1 end
      end
      pos = pos + 1
      return t
    end
    local a, b = s:find('^[^=,{}]*', pos)
    local tok = s:sub(a, b)
    pos = b + 1
    local ty, body = tok:sub(1, 1), tok:sub(2)
    if ty == 'n' then
      local n = tonumber(body) or 0
      return n == fl(n) and fl(n) or n
    elseif ty == 'b' then return body == '1'
    elseif ty == 's' then return V.unesc(body) end
  end
  return val() or {}
end
