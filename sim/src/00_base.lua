-- Life17 Sim: the base. One global table, Sim; every module is a block of its own and reaches the others through it.
-- The reader has Lua 5.5 with 32-bit integers and single-precision floats (docs/arch/00-platform-build.md):
-- everything here is counted in integers. Money is in cents.
Sim = { ver = '1.1.0' }
local S = Sim

-- THE LANGUAGES (docs/arch/101-more-languages.md). S.lang is the code of the one in use, S.how its record here:
--   its number (what was drawn in which language), its own name, a sign its font must have, the key of its words in a
--   text written out for a book, 1 if what is said of the hero depends on the sex, letters for a typed name beside a-z
-- S.ru and S.zh are for the rules of these two only (cases, the breaking of lines)
local TONGUES = { en = { 0, 'English' }, ru = { 1, 'Русский' }, zh = { 2, '中文', '中', 'z' },
  es = { 3, 'Español', 'ñ', 'es', 1, 'ñáéíóúü' }, pl = { 4, 'Polski', 'ł', 'pl', 1, 'ąćęłńóśźż' },
  vi = { 5, 'Tiếng Việt', 'ệ', 'vi', 1, 'ăâđêôơư' } }
S.TONGUES = TONGUES
function S.tongue(lang)
  if not TONGUES[lang] then lang = 'en' end
  local how = TONGUES[lang]
  S.lang, S.how, S.ru, S.zh, S.tongueNo = lang, how, lang == 'ru', lang == 'zh', how[1]
end
S.tongue('ru')
-- a text in another language than the one of the screen; nil if it could not be read
function S.within(lang, fn, ...)
  local was = S.lang
  S.tongue(lang)
  local ok, v = pcall(fn, ...)
  S.tongue(was)
  return ok and v or nil
end

function S.clamp(v, a, b) if v < a then return a elseif v > b then return b end return v end

-- Memory: the reader gives ctx.gc (bytes) and has no collectgarbage; a computer has both
function S.memKB()
  local ok, v = pcall(function() return ctx.gc:count() end)
  if ok and type(v) == 'number' then return math.floor(v / 1024) end
  return collectgarbage and math.floor(collectgarbage('count')) or 0
end
-- Where the time of a slow call goes: milliseconds spent on reading code, texts and fonts from the card and on
-- collecting garbage since the call began (61_log shows them for the slowest call of each kind)
S.spent = {}
function S.timed(kind, fn, ...)
  local ok, t = pcall(function() return ctx.clock:millis() end)
  if not ok or type(t) ~= 'number' then return fn(...) end
  local a, b = fn(...)
  S.spent[kind] = (S.spent[kind] or 0) + (((math.tointeger(ctx.clock:millis()) or 0) - (math.tointeger(t) or 0)) & 0x7FFFFFFF)
  return a, b
end
local function sweep()
  if not pcall(function() ctx.gc:collect() end) and collectgarbage then collectgarbage() end
end
function S.collect() S.timed('gc', sweep) end
-- Before a file or a long string is read or put together. Lua frees its garbage when a table does not fit, but the
-- buffer of a C function (a file, table.concat, gsub) just fails: the call must find free memory. 01_cold sets the bar
local rest = 0 -- what was in use after the last collection: with no new garbage another one gives nothing
function S.room()
  if S.FULL and S.memKB() > S.clamp(rest + S.SLACK, S.FULL, S.LAST) then
    S.collect()
    S.coldTrim(S.FULL - S.GAP, true) -- with a gap, or the next line of text would ask for a collection again
    rest = S.memKB()
  end
end

-- Texts ------------------------------------------------------------------------------------------------------
-- The build moves texts to the data section (tools/text_bank.py): L('рус','eng') becomes L(-n), a pair becomes a
-- mark of four bytes. A line is read when it is shown; a few hundred are remembered.
local SIGNS, bank, decks = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz+-', nil
local digits = {}
for i = 1, #SIGNS do digits[SIGNS:byte(i)] = i - 1 end
local function signs(s, i, n)
  local v = 0
  for k = i, i + n - 1 do v = v * 64 + digits[s:byte(k)] end
  return v
end
-- tools/text_bank.py: one absolute offset and eight line lengths per block.
local function bounds(idx, n)
  local i = n // 8 * 20 + 1
  local off = signs(idx, i, 4)
  i = i + 4
  local stop = i + (n % 8) * 2
  for k = i, stop - 1, 2 do off = off + digits[idx:byte(k)] * 64 + digits[idx:byte(k + 1)] end
  return off, off + signs(idx,stop,2)
end
-- Texts are split into files of up to 128 KB; the index ends with '|' and the first record of every file (three signs each,
-- in eights). Offsets in the index are global. A line over 512 bytes is read only when it is asked for: LONG.
-- A failed open or short read must never promote the whole language to a Lua string.
local function closeBlock(b)
  if b.rd then pcall(b.rd.close, b.rd) end
  b.rd, b.block, b.buf = nil, nil, nil
end
local function bankOpen(name)
  S.room()
  local idx = ctx.package:read(name .. 'idx.txt')
  if type(idx) ~= 'string' then error('no index: ' .. name, 0) end
  local first = {}
  for i = idx:find('|', 1, true) + 1, #idx - 3, 3 do first[#first + 1] = signs(idx, i, 3) * 8 end
  return {name=name, idx=idx, cache={}, n=0, first=first}
end
local LONG = { max_line_bytes = 4096 }
local function readLine(rd, off)
  if rd:seek(off) == false then return end
  return rd:read_line()
end
local function record(b, n)
  local first, block = b.first, 0
  while first[block + 2] and first[block + 2] <= n do block = block + 1 end
  local off, stop = bounds(b.idx, n)
  if b.block ~= block then
    closeBlock(b)
    b.start = bounds(b.idx, first[block + 1])
    b.file = b.name .. block .. '.txt'
    S.room()
    local p = ctx.package
    if p.open_text then
      local ok, rd = pcall(p.open_text, p, b.file, LONG)
      if ok and rd then b.rd = rd end
    end
    b.block = block
  end
  off, stop = off - b.start, stop - b.start
  if b.rd then
    local ok, line = pcall(readLine, b.rd, off)
    if ok and type(line) == 'string' then
      line = line:gsub('[\r\n]+$', '')
      if #line == stop - off - 1 then return line end
    end
    closeBlock(b)
    S.collect()
  end
  if not b.buf then
    -- Leave the record retryable even if the host throws or returns nil.
    b.block = nil
    S.room()
    local buf = ctx.package:read(b.file)
    if type(buf) ~= 'string' or #buf < stop then error('cannot read ' .. b.file, 0) end
    b.buf, b.block = buf, block
  end
  if b.buf:byte(stop) ~= 10 then
    closeBlock(b)
    error('bad record ' .. n .. ' in ' .. b.file, 0)
  end
  return b.buf:sub(off + 1, stop - 1)
end
local function bankGet(n, once)
  local b
  if once then
    if not decks then decks=bankOpen('decks') end
    b=decks
  else
    local name = S.lang
    if not bank or bank.name~=name then
      if bank then closeBlock(bank); bank=nil; S.collect() end
      S.bankMode = ctx.package.open_text and 'line' or 'whole'
      bank=bankOpen(name)
    end
    b=bank
  end
  local s = b.cache[n]
  if s then return s end
  s = S.timed('text', record, b, n)
  if s:find('\1', 1, true) then s = s:gsub('\1', '\n') end
  if once then return s end
  if b.n >= (S.POOL and S.POOL >= S.RICH and 256 or 64) then b.cache, b.n = {}, 0 end
  b.cache[n], b.n = s, b.n + 1
  return s
end
-- CONTENT IN THE DATA SECTION. A big table of plain data (pages of scenes, lines of talk) costs memory for the
-- whole life of the app, so a module writes it as  local DECK = S.data({ ... })  and reads one entry at a time with
-- DECK:get(key). The build (sim/build.py) moves every entry to a line of the data files; here the line is read and
-- parsed when asked for, and the last few entries are remembered. Only strings, integers, booleans, text pairs and
-- tables of these may stand inside. An entry is read-only: the same table can come back at the next get.
local function parse(s, i)
  local c = s:sub(i, i)
  if c=='@' then
    local mark=s:sub(i+1,i+4)
    return {mark,mark},i+5
  end
  if c == '{' then
    local t, n = {}, 0
    i = i + 1
    while true do
      c = s:sub(i, i)
      if c == '}' then return t, i + 1 end
      if c == '=' then
        local k, v
        k, i = parse(s, i + 1)
        v, i = parse(s, i)
        t[k] = v
      else
        local v
        v, i = parse(s, i)
        n = n + 1; t[n] = v
      end
    end
  elseif c == '"' then
    local j = s:find('"', i + 1, true)
    local v = s:sub(i + 1, j - 1)
    if v:find('\2', 1, true) then v = v:gsub('\2', '"') end
    return v, j + 1
  elseif c == 'T' then return true, i + 1
  elseif c == 'F' then return false, i + 1
  end
  local j = s:find(';', i, true)
  return math.tointeger(tonumber(s:sub(i, j - 1))), j + 1
end
local recent,order,pos={},{},1
local Deck = {}
Deck.__index = Deck
-- Named records use |name: followed by a two-digit line number (sim/build.py).
function Deck:index(k)
  if self.raw then return self.raw[k] ~= nil and k or nil end
  if type(k) == 'number' then return k end
  if self.keys and type(k) == 'string' and not k:find('[|:]') then
    local _, stop = self.keys:find('|' .. k .. ':', 1, true)
    if stop then return signs(self.keys, stop + 1, 2) end
  end
end
function Deck:get(k, transient)
  if self.raw then return self.raw[k] end
  local i = self:index(k)
  if not i or i < 1 or i > self.total then return nil end
  -- Each line is unique across all decks. Keep at most 20 decoded records in total.
  local key = self.base+i-1
  local v = recent[key]
  if v then return v end
  v = parse(bankGet(key,true),1)
  if transient then return v end
  if order[pos] then recent[order[pos]]=nil end
  order[pos],recent[key],pos=key,v,pos%20+1
  return v
end
function S.data(base, n, total, keys)
  if type(base) == 'table' then return setmetatable({ raw = base, n = #base }, Deck) end
  return setmetatable({ base = base, n = n, total = total, keys = keys }, Deck)
end
function S.common() return bankGet(0) end -- the commonest signs of the language (sim/build.py)
local function bankMark(code) return bankGet(signs(code, 1, 3)) end
-- Words of an age: '[1935:телега|грузовик]' in a text is the first word before the year 1935 and the second from it on.
-- So a page written for 1900 can still be read in 1980
local function aged(y, a, b) return S.now < tonumber(y) and a or b end
-- '<cansado|cansada>': of the hero, a man first. Russian and English leave it to the pages that have such words
local function ofHero(s)
  local h = S.st and S.st.hero
  return (s:gsub('<([^<>|]*)|([^<>|]*)>', h and h.sex == 2 and '%2' or '%1'))
end
function S.L(a, b)
  local s
  if S.ru then s = a or b else s = b or a end
  if type(s) == 'number' then
    if s >= 0 then return tostring(s) end
    s = bankGet(-s)
  elseif type(s) ~= 'string' then return s
  elseif s:find('\11', 1, true) then
    if S.zh then s = s:gsub('(\11...) %f[\11]', '%1·') end -- a first name and a surname kept as two marks
    s = s:gsub('\11(...)', bankMark)
  end
  if s and s:find('[1', 1, true) then
    local st = S.st
    S.now = st and st.y0 and st.day and st.y0 + st.day // 336 or 1900
    s = s:gsub('%[(1%d%d%d):([^|%]]*)|([^%]]*)%]', aged)
  end
  if S.how[5] and s and s:find('<', 1, true) then s = ofHero(s) end
  return s
end
-- a pair {'рус', 'eng'} kept in a table
function S.T(p)
  if type(p) ~= 'table' then return p end
  local own = S.how[4]
  if own and p[own] then return p[own] end -- a text written out for a book that outlives the life: { рус, eng, z = 中文, es = }
  return S.L(p[1], p[2])
end
-- a text with {1}, {2}... filled in
function S.F(s, ...)
  local a = { ... }
  -- a person of one name: no point and no space is left where the surname would be
  s = s:gsub(S.zh and '·{(%d)}' or ' {(%d)}', function(d) if a[tonumber(d)] == '' then return '' end end)
  -- a short word at the end of an argument brings its own point ("3 мес."): the sentence does not add a second
  return (s:gsub('{(%d)}(%.?)', function(d, dot)
    local v = tostring(a[tonumber(d)])
    return v .. (dot ~= '' and v:find('[^.]%.$') and '' or dot)
  end))
end
-- the same for a sentence put together from pieces
function S.dot(s) if S.zh then return s .. '。' end return s:find('[^.]%.$') and s or s .. '.' end

-- Chance -----------------------------------------------------------------------------------------------------
-- A number 0..2^31-1 that depends only on its arguments: the same question always gets the same answer
-- (the 64-bit Lua of the tests and the 32-bit Lua of the reader must give the same answer: cut to 32 bits each time)
function S.hash(a, b, c, d)
  local M = 0xffffffff
  local x = (a or 0) * 0x27d4eb2d & M
  x = ((x ~ (x >> 15)) * 0x2c1b3c6d + (b or 0)) & M
  x = ((x ~ (x >> 13)) * 0x297a2d39 + (c or 0)) & M
  x = ((x ~ (x >> 16)) * 0x45d9f3b + (d or 0)) & M
  x = (x ~ (x >> 15)) * 0x2c1b3c6d & M
  x = (x ~ (x >> 12)) * 0x297a2d39 & M
  x = x ~ (x >> 15)
  return x & 0x7fffffff
end
-- Normal difficulty keeps the original probabilities. Only modify health risks.
function S.risk(n)
  local mode = S.st and S.st.level
  return mode == 1 and n // 2 or mode == 3 and (n * 5 + 3) // 4 or n
end
-- The next number 1..n of the life's own row of chances (kept in the save)
function S.rnd(n)
  local st = S.st
  local r = (st.rng % 127773) * 16807 - (st.rng // 127773) * 2836
  if r <= 0 then r = r + 2147483647 end
  st.rng = r
  return 1 + r % n
end

-- Calendar: 12 months of 28 days, 48 weeks a year; a day has 16 waking hours, 6:00 to 22:00, counted in minutes
S.DAY = 960
local MONTHS = { {'января','Jan'}, {'февраля','Feb'}, {'марта','Mar'}, {'апреля','Apr'}, {'мая','May'}, {'июня','Jun'},
  {'июля','Jul'}, {'августа','Aug'}, {'сентября','Sep'}, {'октября','Oct'}, {'ноября','Nov'}, {'декабря','Dec'} }
local WEEKDAYS = { {'Пн','Mon'}, {'Вт','Tue'}, {'Ср','Wed'}, {'Чт','Thu'}, {'Пт','Fri'}, {'Сб','Sat'}, {'Вс','Sun'} }
function S.year() return S.st.y0 + S.st.day // 336 end
function S.month() return S.st.day % 336 // 28 + 1 end
function S.weekday() return S.st.day % 7 + 1 end       -- 1 is Monday
function S.weekdayName() return S.T(WEEKDAYS[S.weekday()]) end
function S.week() return S.st.day % 336 // 7 + 1 end
function S.winter() local m = S.month(); return m == 12 or m <= 2 end
function S.dateText()
  local st = S.st
  if S.zh then return S.year() .. '年' .. S.T(MONTHS[S.month()]) .. (st.day % 28 + 1) .. '日 ' .. S.weekdayName() end
  return S.weekdayName() .. ' ' .. (st.day % 28 + 1) .. ' ' .. S.T(MONTHS[S.month()]) .. ' ' .. S.year()
end
-- a day in figures: 12.03.1935, or 1935.03.12 where the year goes first
function S.dmy(day, y0)
  local d, m, y = day % 28 + 1, day % 336 // 28 + 1, (y0 or S.st.y0) + day // 336
  return S.zh and string.format('%d.%02d.%02d', y, m, d) or string.format('%02d.%02d.%d', d, m, y)
end
function S.clock(min) min = min or S.st.min; return string.format('%d:%02d', 6 + min // 60, min % 60) end
function S.span(min)
  local L = S.L
  if min < 60 then return min .. L(' мин', ' min') end
  if min % 60 == 0 then return min // 60 .. L(' ч', ' h') end
  return min // 60 .. L(' ч ', ' h ') .. min % 60 .. L(' мин', ' min')
end

-- Money is counted in cents of constant worth: there is no inflation in this world, so that a sum saved in youth
-- means the same in old age and nothing overflows the reader's 32-bit numbers
-- Prices and wages of the day. S.st.px and S.st.wx are per ten thousand of what things cost when the world began;
-- 98_life moves them every week: prices first, wages after (S.px for anything bought, S.wx for anything earned)
local function scaled(v, x) if x == 10000 or not v then return v end return v // 10000 * x + v % 10000 * x // 10000 end
function S.px(v) return scaled(v, S.st and S.st.px or 10000) end
function S.wx(v) return scaled(v, S.st and S.st.wx or 10000) end
function S.money(c)
  local neg = c < 0
  if neg then c = -c end
  local s = c >= 1000000 and tostring(c // 100) or string.format('%d.%02d', c // 100, c % 100)
  return (neg and '-$' or '$') .. s
end

-- News: what happened in the world, newest first; the screens show it and the tests read it
-- A piece of news is kept as a text in both languages with what to put into it, so that it reads right after
-- the language is changed: S.news({'рус {1}', 'eng {1}'}, town, value or pair, ...)
function S.news(pair, town, ...)
  local st = S.st
  if not st then return end
  -- what happens in other towns is not the hero's news
  if town and town ~= 0 and st.hero and town ~= st.hero.town then return end
  local n = st.news
  table.insert(n, 1, { st.day, town or 0, pair[1], pair[2], ... })
  if #n > 40 then n[#n] = nil end
end
function S.newsText(e)
  local a = {}
  for k = 5, #e do
    local v = S.T(e[k])
    -- the words of a choice with a sum in it (95_echo) are kept without the sum
    a[k - 4] = type(v) == 'string' and v:gsub('{%a+}.*', '…') or v
  end
  return S.F(S.L(e[3], e[4]), table.unpack(a))
end

-- Hooks: a module asks to be called when something happens, so that the core need not know it.
-- 'night' (a day has turned), 'week' (Monday morning), 'year' (a new year), 'begin' (a life has just begun)
local hooks = {}
-- 'clear': what remembers the life in play lets it go, when another is loaded or its room is needed (80_save)
function S.on(ev, fn)
  if ev == 'clear' then S.on('load', fn); ev = 'drop' end
  hooks[ev] = hooks[ev] or {}
  table.insert(hooks[ev], fn)
end
function S.fire(ev, ...) local l = hooks[ev]; if l then for k = 1, #l do l[k](...) end end end

-- What the last thing done came to: the screen shows it once
function S.note(text) S.said = text end
-- the first letter made a capital; the letters are not all of one byte. In the pairs of ą ć ł ż the capital stands one
-- place before the small letter, on an even place or, in two stretches, on an odd one; so do the Vietnamese ơ ư and ạ to ỹ
local function paired(c)
  if c == 0x1A0 or c == 0x1AF then return 1 elseif c == 0x1A1 or c == 0x1B0 then return 2 end
  if c >= 0x1EA0 and c <= 0x1EF9 then return c % 2 + 1 end
  return c >= 0x100 and c <= 0x17E and (c % 2 == 1) == (c >= 0x139 and c <= 0x148 or c >= 0x179) and 1 or c >= 0x100 and c <= 0x17E and 2
end
function S.cap(s)
  local c = utf8.codepoint(s, 1)
  local n = utf8.offset(s, 2) or #s + 1
  if c >= 0x430 and c <= 0x44F or c >= 97 and c <= 122 then c = c - 32 elseif c == 0x451 then c = 0x401 elseif c >= 0xE0 and c <= 0xFE and c ~= 0xF7 then c = c - 32 elseif paired(c) == 2 then c = c - 1
  elseif (c == 0xBF or c == 0xA1) and n <= #s then return utf8.char(c) .. S.cap(s:sub(n)) end -- ¿ ¡
  return utf8.char(c) .. s:sub(n)
end
function S.lower(s)
  local c = utf8.codepoint(s, 1)
  local n = utf8.offset(s, 2) or #s + 1
  if c >= 0x410 and c <= 0x42F or c >= 65 and c <= 90 then c = c + 32 elseif c == 0x401 then c = 0x451 elseif c >= 0xC0 and c <= 0xDE and c ~= 0xD7 then c = c + 32 elseif paired(c) == 1 then c = c + 1 end
  return utf8.char(c) .. s:sub(n)
end

-- Every sum of money goes through here, so that nothing appears from nowhere. Accounts: 'hero', 'world' (the rest
-- of the country) and { town, 'folk' | 'biz' | 'gov' }: the residents, the owners and the treasury of a town.
-- The world's account is kept in two numbers: it outgrows 32 bits over a long life.
function S.pay(from, to, sum, why)
  if sum == 0 then return end
  local st = S.st
  local function acc(a, d)
    if a == 'hero' then st.hero.cash = st.hero.cash + d
    elseif a == 'bank' then st.hero.bank = st.hero.bank + d
    elseif a == 'world' then
      local w = st.world + d
      if w >= 1000000000 then w = w - 1000000000; st.worldBig = st.worldBig + 1
      elseif w < 0 then w = w + 1000000000; st.worldBig = st.worldBig - 1 end
      st.world = w
    else local t = st.towns[a[1]]; t[a[2]] = t[a[2]] + d end
  end
  acc(from, -sum); acc(to, sum)
  if S.Funds and (from == 'hero' or from == 'bank' or to == 'hero' or to == 'bank') then
    S.Funds.record(st, from, to, sum, why)
  end
  -- the ledger is kept in whole dollars with the cents carried over: in cents a town's wages outgrow 32 bits
  local b = st.book
  local rest = why .. '_c'
  local c = (b[rest] or 0) + sum
  b[why] = (b[why] or 0) + c // 100
  b[rest] = c % 100
end
