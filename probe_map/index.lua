-- Life17 Map Probe 1.5: the map drawn once and only shown on a swipe. The official docs (docs/xtapp-docs.en.md,
-- sections 6, 8, 9, 11) say: a layer is drawn natively outside on_draw with no command limit (layer:draw, at most 4
-- layers, a side up to 800); g:image draws part of a picture with src (2.13); at most 8 runtime pictures at once.
-- Each button runs one test. Results stay on the screen and go to mapprobe.txt in the app's files
-- (XTApps/lifemapprobe/files/ on the card). A test that closes the app is reported on the next start.
--   Запись    every byte 0..255 and a 256x256 BMP written to the card and read back: equal or not, how long
--   Слой      a 480x494 layer drawn in a timer with ~3000 native lines, then shown with one g:image
--   Мир       an 800x800 layer drawn once; the arrows show other parts of it with g:image src: no drawing at all
--   Картинки  eight 256x256 tiles from the card (made on the first run), shown 4x2 past the edges; a 9th is refused
--   Итоги     the results
local VER = '1.5'
local ctx
local W, TOP, BOT = 480, 96, 590          -- the map's place on the screen, as in the game
local S = {}                              -- saved state: plain strings
local hits = {}
local log = {}
local mode = 'main'                       -- main, results
local tiles = {}                          -- decoded tiles: tiles[r*4+c+1], at most 8 (docs, section 8)
local ox, oy = -100, TOP - 60             -- where the tile grid's corner stands
local showing                             -- 'layer', 'world', 'tiles' or nil
local frameMs

local function font(n) local f = ctx and ctx.fonts; return f and f[n] end
local function ms() local ok, v = pcall(function() return ctx.clock:millis() end); return ok and tonumber(v) or 0 end
local function gcKB() local ok, v = pcall(function() return ctx.gc:count() end); return ok and tonumber(v) and math.floor(tonumber(v) / 1024) or -1 end
local function extend(n) pcall(function() ctx.budget:extend(n) end) end
local function redraw() pcall(function() ctx:invalidate() end) end
local function collect() pcall(function() ctx.gc:collect() end) end
local function later(t, fn)
  local ok = pcall(function() ctx:after(t, fn) end)
  if not ok then fn() end
end
local function perf()
  local ok, t = pcall(function() return ctx.perf:info() end)
  if not ok or type(t) ~= 'table' then return '?' end
  local o = {}
  for _, k in ipairs({ 'cmd_count', 'draw_us', 'image_count', 'asset_hit', 'asset_miss', 'tick_us' }) do o[#o + 1] = k .. '=' .. tostring(t[k]) end
  return table.concat(o, ' ')
end

-- Saved state and the results file -------------------------------------------------------------
local function sread(name) local ok, v = pcall(function() return ctx.storage:read(name) end); return ok and type(v) == 'string' and v or nil end
local function swrite(name, s)
  local ok, r, e = pcall(function() return ctx.storage:write(name, s) end)
  if not ok then return false, tostring(r) end
  if r == false or e then return false, tostring(e or r) end
  return true
end
local function save()
  local t = {}
  for k, v in pairs(S) do t[#t + 1] = k .. '=' .. tostring(v):gsub('\n', ' ') end
  table.sort(t)
  swrite('state.txt', table.concat(t, '\n'))
end
local function note(s)
  log[#log + 1] = s
  swrite('mapprobe.txt', 'Life17 Map Probe ' .. VER .. '\n' .. table.concat(log, '\n') .. '\n')
end
local function begin(name) S.running = name; save() end
local function done() S.running = nil; save() end

-- A picture made row by row: 1 bit a point, 0 is ink (the palette: black, then white) ------------
-- a grid every 32 points, a diagonal, and the tile's number as n+1 black squares at its top left
local function le32(v) return string.char(v & 255, (v >> 8) & 255, (v >> 16) & 255, (v >> 24) & 255) end
local function le16(v) return string.char(v & 255, (v >> 8) & 255) end
local function picture(w, h, n)
  local bytes = w // 8
  local plain = {}
  for i = 1, bytes do plain[i] = (i - 1) % 4 == 0 and 0x7F or 0xFF end   -- a grid column every 32 points
  local rows = {}
  for y = h - 1, 0, -1 do                                                 -- BMP rows go bottom up
    local r
    if y % 32 == 0 or y == h - 1 then r = string.rep('\0', bytes)
    else
      local b = { table.unpack(plain) }
      b[bytes] = b[bytes] & 0xFE                                          -- the right edge
      local d = y % w; local i = (d >> 3) + 1
      b[i] = b[i] & ~(0x80 >> (d & 7))                                    -- the diagonal
      if y >= 6 and y < 22 then                                           -- the number: 16x16 squares
        for k = 0, n do local x0 = 6 + k * 22; if x0 + 16 < w then for x = x0, x0 + 15 do local j = (x >> 3) + 1; b[j] = b[j] & ~(0x80 >> (x & 7)) end end end
      end
      for i2 = 1, bytes do b[i2] = string.char(b[i2]) end
      r = table.concat(b)
    end
    rows[#rows + 1] = r
  end
  local data = table.concat(rows)
  local head = 14 + 40 + 8
  return 'BM' .. le32(head + #data) .. le32(0) .. le32(head)
    .. le32(40) .. le32(w) .. le32(h) .. le16(1) .. le16(1) .. le32(0) .. le32(#data) .. le32(2835) .. le32(2835) .. le32(2) .. le32(2)
    .. '\0\0\0\0' .. '\255\255\255\0' .. data
end
local function decode(s)
  local ok, r, e = pcall(function() return ctx.image:decode(s) end)
  if ok and r then return r end
  return nil, ok and tostring(e or r) or ('ERR ' .. tostring(r))
end

-- Tests ------------------------------------------------------------------------------------------
local function writeTest()
  begin('write')
  extend(20000)
  local all = {}
  for i = 0, 255 do all[#all + 1] = string.char(i) end
  local bin = table.concat(all):rep(4)
  local t0 = ms()
  local ok, e = swrite('bytes.bin', bin)
  local t1 = ms()
  local back = sread('bytes.bin')
  local t2 = ms()
  note(string.format('write: every byte 0..255 x4: write %s %s, %d ms; read %s bytes, %d ms, equal %s',
    tostring(ok), e or '', t1 - t0, back and #back or 'nil', t2 - t1, tostring(back == bin)))
  if back and back ~= bin then
    local first
    for i = 1, math.min(#back, #bin) do if back:byte(i) ~= bin:byte(i) then first = i; break end end
    note('write: first different byte at ' .. tostring(first) .. ' (byte ' .. tostring(first and bin:byte(first)) .. ')')
  end
  local p = picture(256, 256, 0)
  t0 = ms(); ok, e = swrite('tile_test.bmp', p); t1 = ms()
  back = sread('tile_test.bmp'); t2 = ms()
  local img, why = back and decode(back)
  note(string.format('write: tile %d bytes: write %s %s %d ms, read %d ms, equal %s, decoded from the read copy %s',
    #p, tostring(ok), e or '', t1 - t0, t2 - t1, tostring(back == p), img and 'yes' or ('no ' .. tostring(why))))
  -- the same under other names: a folder, a name without a dot
  for _, name in ipairs({ 'map/t.bmp', 'tile0', 't.txt' }) do
    local w1, e1 = swrite(name, p)
    local b1 = sread(name)
    note('write: name ' .. name .. ': write ' .. tostring(w1) .. ' ' .. (e1 or '') .. ', read back equal ' .. tostring(b1 == p))
  end
  done()
end

-- A busy piece of land drawn with the reader's own lines: hexes, forests, hills, fields, towns, a road
local function land(g, w, h)
  local n, seed = 0, 7
  local function L(x0, y0, x1, y1) n = n + 1; g:line(x0 // 1, y0 // 1, x1 // 1, y1 // 1) end
  local function rnd(k) seed = (seed * 1103515245 + 12345) & 0x7fffffff; return (seed >> 16) % k end
  local VX, VY = { 39, 39, 0, -39, -39, 0 }, { -22, 22, 45, 22, -22, -45 }
  for row = 0, h // 69 do
    for col = 0, w // 80 do
      local x, y = 40 + col * 80 + (row % 2) * 40, 30 + row * 69
      for d = 1, 6 do local e = d % 6 + 1; L(x + VX[d], y + VY[d], x + VX[e], y + VY[e]) end
      local kind = rnd(4)
      if kind == 0 then
        for _ = 1, 7 do
          local tx, ty, hh = x - 26 + rnd(52), y - 18 + rnd(36), 12 + rnd(8)
          local ww = hh * 42 // 100
          L(tx, ty - hh, tx - ww, ty); L(tx, ty - hh, tx + ww, ty); L(tx - ww, ty, tx + ww, ty)
          for k = 2, hh - 2, 2 do L(tx + 1, ty - hh + k, tx + ww * k // hh, ty - hh + k) end
        end
      elseif kind == 1 then
        for t = 0, 2 do
          local hx, hy = x - 22 + t * 20, y + 8 - t * 6
          L(hx - 14, hy, hx - 7, hy - 9); L(hx - 7, hy - 9, hx, hy - 11); L(hx, hy - 11, hx + 7, hy - 9); L(hx + 7, hy - 9, hx + 14, hy)
          for k = 2, 14, 3 do L(hx + k, hy - 11 + k * 3 // 4, hx + k - 4, hy) end
        end
      elseif kind == 2 then
        for k = -20, 20, 4 do L(x - 26, y + k * 6 // 10, x + 26, y + k * 6 // 10 - 6) end
      else
        for t = 0, 4 do
          local hx, hy = x - 28 + t * 12, y + 10 - (t % 2) * 8
          L(hx, hy, hx, hy - 10); L(hx + 10, hy, hx + 10, hy - 10); L(hx, hy, hx + 10, hy)
          L(hx - 2, hy - 10, hx + 5, hy - 17); L(hx + 5, hy - 17, hx + 12, hy - 10)
        end
        L(x + 22, y + 10, x + 22, y - 26); L(x + 18, y - 20, x + 26, y - 20)
      end
    end
  end
  for k = 0, w // 20 do
    local x0, x1 = k * 20, k * 20 + 20
    local y0, y1 = h // 2 + (math.sin(k / 3) * 60) // 1, h // 2 + (math.sin((k + 1) / 3) * 60) // 1
    L(x0, y0 - 3, x1, y1 - 3); L(x0, y0 + 3, x1, y1 + 3)
  end
  L(0, 0, w - 1, 0); L(w - 1, 0, w - 1, h - 1); L(w - 1, h - 1, 0, h - 1); L(0, h - 1, 0, 0)
  return n
end

local layer, world                       -- the two layers on show
local vx, vy = 0, 0                      -- the part of the world on the screen
local function makeLayer(w, h)
  local ok, l, e = pcall(function() return ctx.layers:create(w, h) end)
  if not ok then return nil, 'ERR ' .. tostring(l) end
  return l, e
end
local function layerTest()
  begin('layer')
  extend()
  tiles, showing = {}, nil
  if layer then pcall(function() layer:release() end); layer = nil end
  collect()
  local kb0, t0 = gcKB(), ms()
  local l, e = makeLayer(480, 494)
  if not l then note('layer: 480x494 NOT made: ' .. tostring(e)); done(); return end
  local t1, lines = ms(), 0
  local ok, r, e2 = pcall(function() return l:draw(function(g) g:clear(0); lines = land(g, 480, 494) end) end)
  local t2 = ms()
  note(string.format('layer: made %d ms; %d native lines drawn into it in %d ms: %s; memory %d -> %d KB',
    t1 - t0, lines, t2 - t1, ok and (r == nil and e2 == nil and 'ok' or (tostring(r) .. ' ' .. tostring(e2))) or ('ERR ' .. tostring(r)), kb0, gcKB()))
  -- set_bits (2.21): 24 rows of a hatch written straight into the layer, top left
  if l.set_bits then
    local row = string.rep('\170', 60)
    local rows = string.rep(row, 24)
    local okb, rb, eb = pcall(function() return l:set_bits(rows, 4) end)
    note('layer: set_bits 24 rows -> ' .. (okb and (tostring(rb) .. ' ' .. tostring(eb or '')) or ('ERR ' .. tostring(rb))))
  else note('layer: no set_bits on this host') end
  -- how many layers at once (the docs say 4)
  local extra, why = {}, nil
  for k = 1, 5 do local x, ee = makeLayer(64, 64); if not x then why = ee; break end; extra[k] = x end
  note('layer: besides this one, ' .. #extra .. ' more 64x64 layers made' .. (why and (', then: ' .. tostring(why)) or ''))
  for _, x in ipairs(extra) do pcall(function() x:release() end) end
  layer = l
  showing = 'layer'
  done()
end
local function worldTest()
  begin('world')
  extend()
  showing = nil
  if world then pcall(function() world:release() end); world = nil end
  collect()
  local kb0, t0 = gcKB(), ms()
  local l, e = makeLayer(800, 800)
  if not l then note('world: 800x800 NOT made: ' .. tostring(e)); done(); return end
  local lines = 0
  local ok, r = pcall(function() return l:draw(function(g) g:clear(0); lines = land(g, 800, 800) end) end)
  note(string.format('world: 800x800 layer, %d native lines in %d ms %s; memory %d -> %d KB', lines, ms() - t0, ok and 'ok' or ('ERR ' .. tostring(r)), kb0, gcKB()))
  world, vx, vy = l, 0, 0
  showing = 'world'
  done()
end
local function picsTest()
  begin('pictures')
  extend()
  showing = nil
  for _, t in pairs(tiles) do pcall(function() t:release() end) end
  tiles = {}
  collect()
  local kb0, fromCard, made, readMs, decMs = gcKB(), 0, 0, 0, 0
  for i = 1, 8 do
    local name = 'tile' .. i .. '.bmp'
    local s = sread(name)
    if s and #s > 62 then fromCard = fromCard + 1
    else
      local t0 = ms(); s = picture(256, 256, i - 1); made = made + (ms() - t0)
      swrite(name, s)
      local t1 = ms(); s = sread(name); readMs = readMs + (ms() - t1)
    end
    local t2 = ms()
    local img, why = s and decode(s)
    decMs = decMs + (ms() - t2)
    if not img then note('pictures: tile ' .. i .. ' NOT decoded: ' .. tostring(why)); break end
    tiles[i] = img
  end
  local ninth, why9 = decode(picture(256, 256, 8))
  note(string.format('pictures: %d tiles, %d from the card of the last run; made %d ms, read %d ms, decoded %d ms; memory %d -> %d KB; a 9th: %s',
    #tiles, fromCard, made, readMs, decMs, kb0, gcKB(), ninth and 'decoded too' or ('refused ' .. tostring(why9))))
  if ninth then pcall(function() ninth:release() end) end
  showing = 'tiles'
  done()
end

-- Drawing ----------------------------------------------------------------------------------------
local function say(g, x, y, s, size) g:text(x, y, tostring(s), { font = font(size or 'small') }) end
local function wrap(s, n)
  local out, cur, cnt = {}, {}, 0
  for ch in tostring(s):gmatch('[\0-\127\194-\244][\128-\191]*') do
    cur[#cur + 1] = ch; cnt = cnt + 1
    if cnt >= n then out[#out + 1] = table.concat(cur); cur, cnt = {}, 0 end
  end
  if cnt > 0 then out[#out + 1] = table.concat(cur) end
  return out
end
local function btn(g, x, y, w, h, label, fn)
  g:rect(x, y, w, h, { fill = true, color = 1, radius = 8 })
  g:rect(x + 2, y + 2, w - 4, h - 4, { fill = true, color = 0, radius = 7 })
  local f = font('small')
  local tw = f and f.measure and f:measure(label) or #label * 8
  say(g, x + (w - tw) // 2, y + h // 2 - 12, label)
  hits[#hits + 1] = { x, y, w, h, fn }
end
local function run(name, fn) return function() later(30, function() fn(); redraw() end) end end
local function pan(dx, dy) return function()
  if showing == 'world' then vx = math.max(0, math.min(800 - 480, vx + dx)); vy = math.max(0, math.min(800 - 494, vy + dy))
  else ox, oy = ox + dx, oy + dy end
  later(1500, function() note('pan ' .. tostring(showing) .. ' ' .. (showing == 'world' and (vx .. ',' .. vy) or (ox .. ',' .. oy)) .. ': on_draw ' .. tostring(frameMs) .. ' ms, last frame ' .. perf()) end)
end end
local function buttons(g)
  g:rect(0, BOT, W, 800 - BOT, { fill = true, color = 0 })
  g:line(0, BOT + 2, W, BOT + 2)
  if showing and showing ~= 'layer' then
    btn(g, 8, 598, 110, 56, '<', pan(-64, 0))
    btn(g, 124, 598, 110, 56, '>', pan(64, 0))
    btn(g, 240, 598, 110, 56, 'вверх', pan(0, -64))
    btn(g, 356, 598, 116, 56, 'вниз', pan(0, 64))
  end
  btn(g, 8, 660, 150, 62, 'Запись', run('write', writeTest))
  btn(g, 165, 660, 150, 62, 'Слой', run('layer', layerTest))
  btn(g, 322, 660, 150, 62, 'Мир', run('world', worldTest))
  btn(g, 8, 728, 150, 62, 'Картинки', run('pictures', picsTest))
  btn(g, 165, 728, 150, 62, 'Стереть', function() for i = 1, 8 do swrite('tile' .. i .. '.bmp', '') end; note('the tiles on the card are erased: the next run makes them again') end)
  btn(g, 322, 728, 150, 62, 'Итоги', function() mode = 'results' end)
end
-- the map: a layer, a part of the world layer, or tiles past the screen's edges on purpose
local function map(g)
  local t0 = ms()
  local issued, refused = 0, nil
  local function put(img, x, y, o)
    local ok, r, e = pcall(g.image, g, img, x, y, o)
    issued = issued + 1
    if not ok or e then refused = refused or (ok and tostring(e) or ('ERR ' .. tostring(r))) end
  end
  local what
  if showing == 'tiles' then
    for r = 0, 1 do for c = 0, 3 do local img = tiles[r * 4 + c + 1]; if img then put(img, ox + c * 256, oy + r * 256) end end end
    what = string.format('картинки, угол %d,%d', ox, oy)
  elseif showing == 'layer' and layer then
    put(layer, 0, TOP)
    what = 'слой 480x494'
  elseif showing == 'world' and world then
    put(world, 0, TOP, { src = { x = vx, y = vy, w = 480, h = 494 } })
    what = string.format('мир 800x800, видна часть с %d,%d', vx, vy)
  end
  frameMs = ms() - t0
  if refused then note('g:image refused: ' .. refused) end
  -- the bars over the map: whatever stands past TOP and BOT is covered by them
  g:rect(0, 0, W, TOP, { fill = true, color = 0 })
  g:line(0, TOP - 2, W, TOP - 2)
  say(g, 8, TOP - 26, (what or '') .. ', g:image ' .. issued)
end

function on_load(c)
  ctx = c or ctx
  local raw = sread('state.txt')
  if raw then for line_ in (raw .. '\n'):gmatch('([^\n]*)\n') do local k, v = line_:match('^([^=]+)=(.*)$'); if k then S[k] = v end end end
  local old = sread('mapprobe.txt')
  if old then for l in old:gmatch('[^\n]+') do if not l:find('^Life17 Map Probe') then log[#log + 1] = l end end end
  if S.running then note('CLOSED by the reader during: ' .. S.running); S.running = nil end
  S.ver = VER
  save()
  local kept = 0
  for i = 1, 8 do local s = sread('tile' .. i .. '.bmp'); if s and #s > 62 then kept = kept + 1 end end
  note('start ' .. VER .. ', memory ' .. gcKB() .. ' KB, tiles on the card from the last run: ' .. kept)
end

function on_draw(c, g)
  ctx = c or ctx
  hits = {}
  g:clear(0)
  local ok, err = pcall(function()
    if mode == 'results' then
      say(g, 12, 8, 'Проба карты ' .. VER, 'medium')
      local y = 50
      local all = {}
      for i = math.max(1, #log - 60), #log do for _, l in ipairs(wrap(log[i], 46)) do all[#all + 1] = l end end
      for i = math.max(1, #all - 26), #all do say(g, 8, y, all[i]); y = y + 22 end
      btn(g, 8, 718, 464, 70, 'Назад', function() mode = 'main' end)
      return
    end
    if showing then map(g)
    else
      say(g, 8, 300, 'Нажмите тест. Итоги - в mapprobe.txt')
    end
    say(g, 12, 8, 'Проба карты ' .. VER, 'medium')
    local last = log[#log] or ''
    if not showing then for i, l in ipairs(wrap(last, 46)) do if i <= 4 then say(g, 8, 44 + (i - 1) * 22, l) end end end
    buttons(g)
  end)
  if not ok then note('draw ERR ' .. tostring(err)); g:text(12, 604, 'ERR ' .. tostring(err)) end
end

function on_input(c, e)
  ctx = c or ctx
  local handled = true
  local ok, err = pcall(function()
    if e.type == 'key' then
      if e.key == 'back' then
        if mode ~= 'main' then mode = 'main'; redraw(); return end
        handled = false; return
      end
      return
    elseif (e.type == 'pointer' and e.phase == 'up') or e.type == 'touch' then
      local x, y = e.x or 0, e.y or 0
      for i = #hits, 1, -1 do
        local h = hits[i]
        if x >= h[1] and x < h[1] + h[3] and y >= h[2] and y < h[2] + h[4] then h[5](); break end
      end
    else
      return
    end
    redraw()
  end)
  if not ok then note('input ERR ' .. tostring(err)); redraw() end
  return handled
end

function on_leave() pcall(save) end
