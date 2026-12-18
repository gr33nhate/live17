-- Life17 Probe: shows what the reader really gives an app (memory, drawing calls, time budget).
-- Every result is also written to probe.txt in the app's files (XTApps/lifeprobe/files/ on the card).
-- A test that makes the firmware close the app is remembered in state.txt and reported on the next start.
local VER = '1.2'
local ctx
local page, apiLines, gKeys, reqLine = 1, nil, nil, nil
local hits, fail = {}, nil
local S = {}                 -- saved state: plain string keys and values
local hog, hogKB = {}, 0     -- the memory test holds its 50 KB strings here
local hogT, tabN = {}, 0     -- and its small tables here, in blocks of 1000
local layers = {}
local lastKey, lastKeyAt = nil, -1000

local function fontOf(name) local f = ctx and ctx.fonts; return f and f[name] end
local function ms() local ok, v = pcall(function() return ctx.clock:millis() end); return ok and tonumber(v) or nil end

-- "ok: a, b" or "ERR: message" for a call, plus the raw success flag
local function try(fn, ...)
  local r = table.pack(pcall(fn, ...))
  local out = {}
  for i = 2, r.n do out[#out + 1] = tostring(r[i]) end
  return (r[1] and 'ok' or 'ERR') .. (#out > 0 and (': ' .. table.concat(out, ', ')) or ''), r[1]
end

-- Names inside a table or userdata, as far as the host lets us look
local function keys(o)
  if o == nil then return 'nil' end
  local t, seen = {}, {}
  local function add(x)
    pcall(function()
      for k, v in pairs(x) do
        local s = tostring(k)
        if not seen[s] then
          seen[s] = true
          local tv = type(v)
          t[#t + 1] = s .. (tv == 'function' and '()' or tv == 'table' and '{}' or tv == 'userdata' and '<u>' or ('=' .. tostring(v)))
        end
      end
    end)
  end
  add(o)
  local ok, mt = pcall(getmetatable, o)
  if ok and type(mt) == 'table' then add(mt); if type(mt.__index) == 'table' then add(mt.__index) end end
  table.sort(t)
  return '<' .. type(o) .. '> ' .. table.concat(t, ' ')
end

local function chunks(s, n)
  local out, cur, cnt = {}, {}, 0
  for ch in tostring(s):gmatch('[\0-\127\194-\244][\128-\191]*') do
    if ch == '\n' then
      out[#out + 1] = table.concat(cur); cur, cnt = {}, 0
    else
      cur[#cur + 1] = ch; cnt = cnt + 1
      if cnt >= n then out[#out + 1] = table.concat(cur); cur, cnt = {}, 0 end
    end
  end
  if cnt > 0 then out[#out + 1] = table.concat(cur) end
  return out
end

-- Saved state ---------------------------------------------------------------------------------
local function sread(name) local ok, v = pcall(function() return ctx.storage:read(name) end); return ok and type(v) == 'string' and v or nil end
local function swrite(name, s) return pcall(function() ctx.storage:write(name, s) end) end

local function save()
  local t = {}
  for k, v in pairs(S) do t[#t + 1] = k .. '=' .. tostring(v):gsub('\n', ' ') end
  table.sort(t)
  swrite('state.txt', table.concat(t, '\n'))
end

local function loadState()
  local raw = sread('state.txt')
  if not raw then return end
  for line in (raw .. '\n'):gmatch('([^\n]*)\n') do
    local k, v = line:match('^([^=]+)=(.*)$')
    if k then S[k] = v end
  end
end

local function gcNum() local ok, v = pcall(function() return ctx.gc:count() end); return ok and tonumber(v) or -1 end
local function gcCount() return (try(function() return ctx.gc:count() end)) end
local function gcCollect() pcall(function() ctx.gc:collect() end) end

-- Does require() run a file again, and does the memory of what it returned come back?
local function requireTest()
  gcCollect()
  local a = gcNum()
  local ok, r = pcall(require, 'mod1')
  local b = gcNum()
  local kind = type(r)
  r = nil
  gcCollect()
  local c = gcNum()
  local ok2, r2 = pcall(require, 'mod1')
  local runs = tostring(rawget(_G, 'PROBE_RUNS'))
  local same = type(r2)
  r2 = nil
  return string.format('before %d, loaded %d, dropped %d; first %s %s, second %s %s; file ran %s times; package=%s',
    a, b, c, tostring(ok), kind, tostring(ok2), same, runs, type(rawget(_G, 'package')))
end

-- API listing ---------------------------------------------------------------------------------
local function buildApi()
  local L = {}
  local function add(name, text) L[#L + 1] = name .. ': ' .. tostring(text) end
  add('probe', VER)
  add('_VERSION', _VERSION)
  add('ctx.api', keys(ctx.api))
  add('math.maxinteger', math.maxinteger)
  add('1/3', string.format('%.17g', 1 / 3))
  add('2^31', (try(function() return math.type(2 ^ 31), 2 ^ 31, math.type(1 << 30) end)))
  add('string.dump', type(string.dump)); add('load', type(rawget(_G, 'load'))); add('require', type(rawget(_G, 'require')))
  add('dump size full/strip', (try(function() local f = function(a, b) local c = a + b; return c * 2 end; return #string.dump(f), #string.dump(f, true) end)))
  add('string.pack', type(string.pack))
  add('require test', reqLine or '?')
  add('gc:count', gcCount())
  add('perf:info', (try(function() return keys(ctx.perf:info()) end)))
  add('storage:usage', (try(function() return keys(ctx.storage:usage()) end)))
  add('package mod1.lua', (try(function() return ctx.package:exists('mod1.lua'), ctx.package:size('mod1.lua') end)))
  add('package read', (try(function() local s = ctx.package:read('mod1.lua'); return type(s), type(s) == 'string' and #s or s end)))
  for _, n in ipairs({ 'ui', 'widget', 'zlib', 'device', 'log', 'nn', 'i18n', 'random', 'hash', 'crypto', 'base64', 'json',
                       'url', 'qr', 'hex', 'frontlight', 'dialog', 'package', 'layers', 'screen', 'input', 'system', 'image' }) do
    if ctx[n] ~= nil then add('ctx.' .. n, keys(ctx[n])) end
  end
  add('screen.occlusion', keys(ctx.screen and ctx.screen.occlusion))
  add('input.keys', keys(ctx.input and ctx.input.keys))
  add('layer', (try(function() return keys(ctx.layers:create(8, 8)) end)))
  add('string', keys(string)); add('table', keys(table)); add('math', keys(math))
  local out = {}
  for i = 1, #L do for _, c in ipairs(chunks(L[i], 44)) do out[#out + 1] = c end end
  return out, L
end

local function report()
  local t = { 'Life17 Probe ' .. VER }
  local ks = {}
  for k in pairs(S) do ks[#ks + 1] = k end
  table.sort(ks)
  for _, k in ipairs(ks) do t[#t + 1] = k .. ' = ' .. tostring(S[k]) end
  local ok, _, full = pcall(buildApi)
  if ok and full then for i = 1, #full do t[#t + 1] = full[i] end end
  swrite('probe.txt', table.concat(t, '\n'))
end

-- Memory test ---------------------------------------------------------------------------------
-- Takes memory in 50 KB strings or in small tables. The amount reached is written to the card as it
-- grows, so if the firmware closes the app instead of raising a Lua error, the next start still knows.
local function grow(kb)
  S.memlive, S.mem = '1', tostring(hogKB); save()
  local target = hogKB + kb
  local ok, err = pcall(function()
    while hogKB < target do
      hog[#hog + 1] = string.rep(string.format('%07d|', #hog), 6400)
      hogKB = hogKB + 50
      if hogKB % 250 == 0 then S.mem = tostring(hogKB); save() end
    end
  end)
  S.memlive = nil
  if not ok then S.mem_lua_error = hogKB .. ' KB strings with ' .. tabN .. ' tables held: ' .. tostring(err) end
  if hogKB > (tonumber(S.mem_top) or 0) then S.mem_top = tostring(hogKB) end
  S.mem_gc_now = hogKB .. ' KB strings, ' .. tabN .. ' tables: ' .. gcCount()
  save(); report()
end

local function growTables(n)
  S.tablive, S.tab = '1', tostring(tabN)
  if not S.tab_gc_start then S.tab_gc_start = gcCount() end
  save()
  local target = tabN + n
  local ok, err = pcall(function()
    while tabN < target do
      local b = {}
      for i = 1, 1000 do b[i] = { i, tabN, i + tabN } end
      hogT[#hogT + 1] = b
      tabN = tabN + 1000
      if tabN % 5000 == 0 then S.tab = tostring(tabN); save() end
    end
  end)
  S.tablive = nil
  if not ok then S.tab_lua_error = tabN .. ' tables with ' .. hogKB .. ' KB strings held: ' .. tostring(err) end
  if tabN > (tonumber(S.tab_top) or 0) then S.tab_top = tostring(tabN) end
  S.mem_gc_now = hogKB .. ' KB strings, ' .. tabN .. ' tables: ' .. gcCount()
  save(); report()
end

local function free()
  hog, hogKB, hogT, tabN = {}, 0, {}, 0
  gcCollect()
  S.gc_after_free = gcCount()
  save()
end

-- Time budget test ------------------------------------------------------------------------------
local function spin(n, extend)
  local tag = 'loop_' .. n .. (extend and '_ext' or '')
  S.looplive = tag; save()
  if extend then S[tag .. '_extend'] = (try(function() return ctx.budget:extend(extend) end)) end
  local t0, x = ms(), 0
  for i = 1, n do x = x + i % 7 end
  local t1 = ms()
  S.looplive = nil
  S[tag] = (t0 and t1) and ((t1 - t0) .. ' ms') or 'done, no clock'
  save(); report()
end

-- Four loops of half a million steps, each in its own timer call: does a pause reset the budget?
local function chain(left, t0)
  local x = 0
  for i = 1, 500000 do x = x + i % 7 end
  if left > 1 then
    local ok, err = pcall(function() ctx:after(30, function() chain(left - 1, t0) end) end)
    if ok then return end
    S.chain_error = tostring(err)
  end
  S.looplive = nil
  S.chain_4x500k = ((ms() or 0) - t0) .. ' ms, steps left ' .. (left - 1)
  save(); report()
  pcall(function() ctx:invalidate() end)
end

-- Drawing tests ---------------------------------------------------------------------------------
local function zigzag(x, y, n)
  local p = {}
  for i = 0, n - 1 do p[#p + 1] = x + i * 2; p[#p + 1] = y + (i % 2) * 50 end
  return p
end
local function layerOf(name, fn)
  if not layers[name] then
    local L = ctx.layers:create(100, 60)
    L:draw(fn)
    layers[name] = L
  end
  return layers[name]
end
local function frame(lg) lg:rect(0, 0, 100, 60); lg:line(0, 0, 100, 60); lg:line(0, 60, 100, 0) end

local DRAW = {
  { 'pattern()', function(g, x, y) return g:pattern() end },
  { 'pattern xywh 2', function(g, x, y) return g:pattern(x, y, 100, 60, 2) end },
  { 'pattern xywh gray', function(g, x, y) return g:pattern(x, y, 100, 60, 'gray') end },
  { 'pattern xywh {}', function(g, x, y) return g:pattern(x, y, 100, 60, { pattern = 2 }) end },
  { 'pattern(2)', function(g, x, y) return g:pattern(2) end },
  { 'pattern("gray")', function(g, x, y) return g:pattern('gray') end },
  { 'rect pattern=gray', function(g, x, y) return g:rect(x, y, 100, 60, { fill = true, pattern = 'gray' }) end },
  { 'polygon fill color0', function(g, x, y) g:rect(x, y, 100, 60, { fill = true }); return g:polygon({ x + 10, y + 50, x + 50, y + 8, x + 90, y + 50 }, { fill = true, color = 0 }) end },
  { 'circle fill color0', function(g, x, y) g:rect(x, y, 100, 60, { fill = true }); return g:circle(x + 50, y + 30, 22, { fill = true, color = 0 }) end },
  { 'arc fill', function(g, x, y) return g:arc(x + 40, y + 32, 28, 0, 90, { fill = true }) end },

  { 'layer 480x576', function(g, x, y) local L = ctx.layers:create(480, 576); if not L then return 'nil' end; L:draw(function(lg) lg:rect(x, y - 64, 100, 60); lg:line(x, y - 64, x + 100, y - 4) end); layers.big = L; return g:image(L, 0, 64) end },
  { 'layer 480x800', function(g, x, y) return keys(ctx.layers:create(480, 800)) end },
  { 'layer 96x64', function(g, x, y) local L = ctx.layers:create(96, 64); if not L then return 'nil' end; L:draw(function(lg) lg:rect(0, 0, 96, 64); lg:line(0, 0, 96, 64) end); layers.s = L; return g:image(L, x, y) end },
  { 'layer 128x128', function(g, x, y) return keys(ctx.layers:create(128, 128)) end },
  { 'layer {w,h}', function(g, x, y) return keys(ctx.layers:create({ w = 96, h = 64, width = 96, height = 64 })) end },
  { 'layer name,w,h', function(g, x, y) return keys(ctx.layers:create('a', 96, 64)) end },
  { 'layer create raw', function(g, x, y) return ctx.layers:create(100, 60) end },
  { 'layer 2nd 480x576', function(g, x, y) return keys(ctx.layers:create(480, 576)) end },
  { 'polyline 64 pts', function(g, x, y) return g:polyline(zigzag(x, y, 64)) end },
  { 'polyline 80 pts', function(g, x, y) return g:polyline(zigzag(x, y, 80)) end },

  { 'polyline 100 pts', function(g, x, y) return g:polyline(zigzag(x, y, 100)) end },
  { 'polyline 128 pts', function(g, x, y) return g:polyline(zigzag(x, y, 128)) end },
  { 'white text', function(g, x, y) g:rect(x, y, 140, 60, { fill = true }); return g:text(x + 8, y + 18, 'Белый текст', { font = fontOf('small'), color = 0 }) end },
  { 'rect line_width 6', function(g, x, y) return g:rect(x + 4, y + 4, 100, 52, { line_width = 6 }) end },
  { 'polygon line_width 3', function(g, x, y) return g:polygon({ x, y + 60, x + 50, y, x + 100, y + 60 }, { line_width = 3 }) end },
  { 'text_box tall', function(g, x, y) return g:text_box(x, y - 40, 220, 100, 'Длинный текст в рамке, который должен перенестись сам на несколько строк', { font = fontOf('small') }) end },
  { 'font:measure', function(g, x, y) return fontOf('small'):measure('Проба'), fontOf('medium'):measure('Проба'), fontOf('large'):measure('Проба') end },
  { 'fonts:size(14)', function(g, x, y) local f = ctx.fonts:size(14); g:text(x, y, 'size 14 Аб', { font = f }); return keys(f) end },
  { 'fonts:size(40)', function(g, x, y) local f = ctx.fonts:size(40); g:text(x, y, 'Аб 40', { font = f }); return f:measure('Аб 40') end },
  { 'circle line_width 5', function(g, x, y) return g:circle(x + 40, y + 32, 26, { line_width = 5 }) end },

  -- code and data: results are text only
  { 'req returns nil x2', function() local a, r1 = pcall(require, 'mod2'); local b, r2 = pcall(require, 'mod2'); return tostring(r1), tostring(r2), 'runs ' .. tostring(rawget(_G, 'PROBE_N2')) end },
  { 'req returns false x2', function() local a, r1 = pcall(require, 'mod3'); local b, r2 = pcall(require, 'mod3'); return tostring(r1), tostring(r2), 'runs ' .. tostring(rawget(_G, 'PROBE_N3')) end },
  { 'req other names', function() local o = {}; for _, n in ipairs({ 'mod2.lua', './mod2', 'MOD2', 'Mod2' }) do o[#o + 1] = n .. ' ' .. tostring((pcall(require, n))) end; return table.concat(o, '; '), 'runs ' .. tostring(rawget(_G, 'PROBE_N2')) end },
  { 'req chunk memory', function() gcCollect(); local a = gcNum(); pcall(require, 'mod4'); gcCollect(); local b = gcNum(); local f = rawget(_G, 'PROBE_F4'); _G.PROBE_F4 = nil; f = nil; gcCollect(); return 'after require +' .. (b - a), 'after drop +' .. (gcNum() - a) end },
  { 'bytecode file', function() local ok, r = pcall(require, 'bc1'); return tostring(ok), type(r) == 'function' and r(20) or tostring(r) end },
  { 'bytecode error text', function() local ok, r = pcall(require, 'bc1'); if not ok or type(r) ~= 'function' then return 'no' end; return select(2, pcall(r, nil)) end },
  { 'data exists', function() local o = {}; for _, n in ipairs({ 'big.txt', 'data/big.txt', 'small.json' }) do o[#o + 1] = n .. ' ' .. tostring(ctx.package:exists(n)) .. ' ' .. tostring(ctx.package:size(n)) end; return table.concat(o, '; ') end },
  { 'data read memory', function() gcCollect(); local a = gcNum(); local t0 = ms(); local s = ctx.package:read('big.txt'); local t1 = ms(); local b = gcNum(); local n = type(s) == 'string' and #s or tostring(s); local part = type(s) == 'string' and s:sub(1001, 1040) or ''; s = nil; gcCollect(); return 'len ' .. n, 'gc +' .. (b - a), 'freed to +' .. (gcNum() - a), (t1 - t0) .. ' ms', part end },
  { 'data open_text', function() local h = ctx.package:open_text('big.txt'); return keys(h) end },
  { 'string sizes gc', function() local o = {}; for _, n in ipairs({ 40, 256, 1024, 4096, 16384, 65536 }) do gcCollect(); local a = gcNum(); local k = {}; for i = 1, 65536 // n do k[i] = string.rep(string.char(65 + i % 26), n - 1) .. i end; o[#o + 1] = n .. ':' .. (gcNum() - a); k = nil end; return table.concat(o, ' ') end },

  { 'sub of big string', function() local s = string.rep('abcdefghij', 20000); gcCollect(); local a = gcNum(); local k = {}; for i = 1, 200 do k[i] = s:sub(i * 900, i * 900 + 299) end; return '200 x 300 bytes: gc +' .. (gcNum() - a) end },
  { 'json decode', function() local s = ctx.package:read('small.json'); local t0 = ms(); local t = ctx.json:decode(s); return type(t), type(t) == 'table' and #t or '', (ms() - t0) .. ' ms' end },
  { 'json decode dot', function() local t = ctx.json.decode('{"a":[1,2,3],"b":"x"}'); return type(t), type(t) == 'table' and t.b or '' end },
  { 'find in data', function() local s = ctx.package:read('big.txt'); local t0 = ms(); local n = 0; for i = 1, 20 do local p = s:find('\n#1' .. (i + 70) .. '0\n', 1, true); if p then n = n + 1 end end; return n .. ' of 20', (ms() - t0) .. ' ms' end },
  { 'storage big string', function() local s = string.rep('0123456789', 10000); local t0 = ms(); ctx.storage:write('big.tmp', s); local t1 = ms(); local r = ctx.storage:read('big.tmp'); local t2 = ms(); ctx.storage:remove('big.tmp'); return 'write ' .. (t1 - t0) .. ' ms', 'read ' .. (t2 - t1) .. ' ms', tostring(r == s) end },
  { 'table.create', function() gcCollect(); local a = gcNum(); local t = table.create(1000); local b = gcNum(); for i = 1, 1000 do t[i] = i end; return 'empty +' .. (b - a), 'filled +' .. (gcNum() - a) end },
  { 'closure cost', function() gcCollect(); local a = gcNum(); local k = {}; for i = 1, 1000 do k[i] = function() return i end end; return '1000 closures +' .. (gcNum() - a) end },
  { 'record cost', function() gcCollect(); local a = gcNum(); local k = {}; for i = 1, 1000 do k[i] = { id = i, name = 'n', cost = i, open = true } end; return '1000 records of 4 fields +' .. (gcNum() - a) end },
  { 'string 4b cost', function() gcCollect(); local a = gcNum(); local k = {}; for i = 1, 1000 do k[i] = string.char(40 + i % 80, 40 + i // 80, 41, 42) end; return '1000 strings of 4 bytes +' .. (gcNum() - a) end },
  { 'budget in draw', function() return (try(function() return ctx.budget:extend(4000) end)) end },
}
local PER = 10

-- Screen ----------------------------------------------------------------------------------------
local function pageCount() return 2 + math.ceil(#DRAW / PER) + math.max(1, math.ceil(#(apiLines or {}) / 32)) end

local function say(g, x, y, s, size) g:text(x, y, tostring(s), { font = fontOf(size or 'small') }) end

local function btn(g, x, y, w, h, label, fn)
  g:rect(x, y, w, h)
  say(g, x + 8, y + math.floor((h - 20) / 2), label)
  hits[#hits + 1] = { x, y, w, h, fn }
end

local function go(d) page = (page - 1 + d) % pageCount() + 1 end

local function drawMemory(g)
  local y = 78
  local function row(s) for _, c in ipairs(chunks(s, 44)) do say(g, 12, y, c); y = y + 23 end end
  row('gc:count сейчас: ' .. gcCount())
  row('Держу: строк ' .. hogKB .. ' КБ, таблиц ' .. tabN)
  row('Рекорд: строк ' .. (S.mem_top or '0') .. ' КБ, таблиц ' .. (S.tab_top or '0'))
  if S.mem_gc_now then row('gc: ' .. S.mem_gc_now) end
  if S.mem_lua_error then row('Строки: ' .. S.mem_lua_error) end
  if S.tab_lua_error then row('Таблицы: ' .. S.tab_lua_error) end
  if S.mem_killed then row('ЗАКРЫЛОСЬ на строках: ' .. S.mem_killed .. ' КБ') end
  if S.tab_killed then row('ЗАКРЫЛОСЬ на таблицах: ' .. S.tab_killed) end
  row('1) Таблицы до ошибки. 2) Не освобождая, строки до ошибки. 3) Фото.')
  btn(g, 12, 460, 220, 64, '+5 тыс. таблиц', function() growTables(5000) end)
  btn(g, 248, 460, 220, 64, '+20 тыс. таблиц', function() growTables(20000) end)
  btn(g, 12, 534, 220, 64, '+250 КБ строк', function() grow(250) end)
  btn(g, 248, 534, 220, 64, '+1 МБ строк', function() grow(1000) end)
  btn(g, 12, 608, 220, 64, 'Освободить', free)
  btn(g, 248, 608, 220, 64, 'Забыть итоги', function() S = { ver = VER }; save(); report() end)
end

local function drawTime(g)
  local y = 78
  local function row(s) for _, c in ipairs(chunks(s, 44)) do say(g, 12, y, c); y = y + 23 end end
  row('Пустой цикл Lua. Если приложение закроется, откройте пробу снова и жмите следующую кнопку.')
  row('1 млн: ' .. (S.loop_1000000 or '-'))
  row('1,5 млн: ' .. (S.loop_1500000 or '-'))
  row('4 раза по 0,5 млн через таймер: ' .. (S.chain_4x500k or '-') .. (S.chain_error and (' ' .. S.chain_error) or ''))
  row('2 млн + extend(4000): ' .. (S.loop_2000000_ext or '-') .. ' / ' .. (S.loop_2000000_ext_extend or '-'))
  row('8 млн + extend(20000): ' .. (S.loop_8000000_ext or '-') .. ' / ' .. (S.loop_8000000_ext_extend or '-'))
  if S.loop_killed then row('ЗАКРЫЛОСЬ на: ' .. S.loop_killed) end
  btn(g, 12, 460, 220, 64, '1 млн', function() spin(1000000) end)
  btn(g, 248, 460, 220, 64, '1,5 млн', function() spin(1500000) end)
  btn(g, 12, 534, 220, 64, '4 x 0,5 млн', function() S.looplive = 'chain'; save(); chain(4, ms() or 0) end)
  btn(g, 248, 534, 220, 64, '2 млн + extend', function() spin(2000000, 4000) end)
  btn(g, 12, 608, 220, 64, '8 млн + extend', function() spin(8000000, 20000) end)
end

local function drawTests(g, first)
  local wrote = false
  for n = 0, PER - 1 do
    local i = first + n
    local t = DRAW[i]
    if t then
      local x, y = 12 + (n % 2) * 236, 64 + (n // 2) * 132
      local key, res = 'draw_' .. string.format('%02d', i) .. '_' .. t[1], nil
      if S['kill_' .. i] then
        res = 'ЗАКРЫВАЕТ ПРИЛОЖЕНИЕ'
      else
        local firstRun = S[key] == nil
        if firstRun then S.drawlive = tostring(i); save() end
        res = try(t[2], g, x, y)
        if firstRun then S[key] = res; S.drawlive = nil; wrote = true end
      end
      say(g, x, i > 30 and y - 46 or y + 66, i .. ' ' .. t[1])
      local c = chunks(res:gsub('^ERR: [^:]*:%d+: ', 'ERR '), 22)
      if i > 30 then for k = 1, 5 do if c[k] then say(g, x, y - 44 + k * 20, c[k]) end end
      else
        if c[1] then say(g, x, y + 88, c[1]) end
        if c[2] then say(g, x, y + 108, c[2]) end
      end
    end
  end
  if wrote then save(); report() end
end

local function drawApi(g, sub)
  local y = 64
  for i = (sub - 1) * 32 + 1, math.min(#apiLines, sub * 32) do say(g, 8, y, apiLines[i]); y = y + 21 end
end

function on_load(c)
  ctx = c or ctx
  pcall(loadState)
  if S.ver ~= VER then S = { ver = VER } end
  -- a test that was running when the app died
  if S.memlive then S.mem_killed, S.memlive = S.mem, nil end
  if S.tablive then S.tab_killed, S.tablive = S.tab, nil end
  if S.looplive then S.loop_killed, S.looplive = S.looplive, nil end
  if S.drawlive then S['kill_' .. S.drawlive], S.drawlive = '1', nil end
  pcall(save)
end

function on_draw(c, g)
  ctx = c or ctx
  hits = {}
  g:clear(0)
  local ok, err = pcall(function()
    if not gKeys then gKeys = keys(g) end
    if not reqLine then reqLine = try(requireTest) end
    if not apiLines then apiLines = buildApi(); pcall(report) end
    local drawPages = math.ceil(#DRAW / PER)
    local total = pageCount()
    if page > total then page = 1 end
    local name = page == 1 and 'память' or page == 2 and 'время' or page <= 2 + drawPages and 'рисование' or 'что даёт прошивка'
    say(g, 12, 10, 'Проба ' .. VER .. ' ' .. page .. '/' .. total .. ': ' .. name, 'medium')
    g:line(0, 48, 480, 48)
    if fail then say(g, 12, 52, chunks(fail, 44)[1] or '') end
    if page == 1 then drawMemory(g)
    elseif page == 2 then drawTime(g)
    elseif page <= 2 + drawPages then drawTests(g, (page - 3) * PER + 1)
    else drawApi(g, page - 2 - drawPages) end
    g:line(0, 730, 480, 730)
    btn(g, 12, 738, 220, 54, '< Назад', function() go(-1) end)
    btn(g, 248, 738, 220, 54, 'Дальше >', function() go(1) end)
  end)
  if not ok then g:text(12, 700, 'ERR ' .. tostring(err)) end
end

function on_input(c, e)
  ctx = c or ctx
  local handled = true
  local ok, err = pcall(function()
    if e.type == 'key' then
      if e.key == 'back' then handled = false; return end
      if e.phase and e.phase ~= 'down' then return end
      local now = tonumber(e.time_ms) or ms() or 0
      if e.key == lastKey and now - lastKeyAt < 250 and now >= lastKeyAt then return end
      lastKey, lastKeyAt = e.key, now
      if e.key == 'up' or e.key == 'left' then go(-1) elseif e.key == 'down' or e.key == 'right' or e.key == 'ok' then go(1) end
    elseif (e.type == 'pointer' and e.phase == 'up') or e.type == 'touch' then
      local x, y = e.x or 0, e.y or 0
      for i = 1, #hits do
        local h = hits[i]
        if x >= h[1] and x < h[1] + h[3] and y >= h[2] and y < h[2] + h[4] then fail = nil; h[5](); break end
      end
    else
      return
    end
    pcall(function() ctx:invalidate() end)
  end)
  if not ok then fail = tostring(err); pcall(function() ctx:invalidate() end) end
  return handled
end

function on_leave() pcall(save) end
