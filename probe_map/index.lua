-- Life17 Map Probe: can the map be one picture instead of hundreds of lines?
-- Each button runs one test. Results stay on the screen and go to mapprobe.txt in the app's files
-- (XTApps/lifemapprobe/files/ on the card). A test that closes the app is reported on the next start.
--   PNG 1 бит  a 480x494 picture drawn point by point in Lua, packed as a 1-bit PNG, shown with one g:image
--   BMP 1 бит  the same picture as a 1-bit BMP
--   PNG 8 бит  a small 200x200 8-bit grey PNG: is the format read at all
--   Два кадра  the first frame draws the left half, the second draws the right half without clearing
--   Счётчик    1300 one-line polylines in one frame: where the reader first refuses, and what ctx.perf:info says
local VER = '1.3'
local ctx
local W, H, TOP = 480, 494, 96          -- the picture: as large as the game's map
local S = {}                            -- saved state: plain strings
local hits = {}
local log = {}                          -- result lines, newest last
local img, imgName                      -- the decoded picture on show
local mode = 'main'                     -- main, results
local two = 0                           -- two frames: 0 off, 1 first frame, 2 second frame
local stress = false                    -- the counter test runs in this frame
local lastKey, lastKeyAt = nil, -1000

local function font(n) local f = ctx and ctx.fonts; return f and f[n] end
local function ms() local ok, v = pcall(function() return ctx.clock:millis() end); return ok and tonumber(v) or 0 end
local function gcKB() local ok, v = pcall(function() return ctx.gc:count() end); return ok and tonumber(v) and math.floor(tonumber(v) / 1024) or -1 end
local function extend(n) pcall(function() ctx.budget:extend(n) end) end
local function redraw() pcall(function() ctx:invalidate() end) end
local function later(t, fn)
  local ok = pcall(function() ctx:after(t, fn) end)
  if not ok then fn() end
end

-- names inside a table or userdata, as far as the host lets us look
local function keys(o)
  if o == nil then return 'nil' end
  if type(o) ~= 'table' and type(o) ~= 'userdata' then return type(o) .. ' ' .. tostring(o) end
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

-- Saved state and the results file -------------------------------------------------------------
local function sread(name) local ok, v = pcall(function() return ctx.storage:read(name) end); return ok and type(v) == 'string' and v or nil end
local function swrite(name, s) return pcall(function() ctx.storage:write(name, s) end) end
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
-- a test that may close the app: marked before, cleared after
local function begin(name) S.running = name; save() end
local function done() S.running = nil; save() end

-- The picture: 1 bit a point, 60 bytes a row, 1 is paper ------------------------------------------
local ROW = W // 8
local bits
local function clearBits() bits = {}; for i = 1, ROW * H do bits[i] = 255 end end
local function dot(x, y)
  if x < 0 or y < 0 or x >= W or y >= H then return end
  local i = y * ROW + (x >> 3) + 1
  bits[i] = bits[i] & ~(0x80 >> (x & 7))
end
local function line(x0, y0, x1, y1)
  x0, y0, x1, y1 = math.floor(x0 + 0.5), math.floor(y0 + 0.5), math.floor(x1 + 0.5), math.floor(y1 + 0.5)
  local dx, dy = math.abs(x1 - x0), -math.abs(y1 - y0)
  local sx, sy = x0 < x1 and 1 or -1, y0 < y1 and 1 or -1
  local err = dx + dy
  while true do
    dot(x0, y0)
    if x0 == x1 and y0 == y1 then break end
    local e2 = 2 * err
    if e2 >= dy then err = err + dy; x0 = x0 + sx end
    if e2 <= dx then err = err + dx; y0 = y0 + sy end
  end
end
local function poly(p) for k = 1, #p - 3, 2 do line(p[k], p[k + 1], p[k + 2], p[k + 3]) end end
local function disc(cx, cy, r) for y = -r, r do local w = math.floor((r * r - y * y) ^ 0.5); for x = -w, w do dot(cx + x, cy + y) end end end
-- A busy piece of land, far past what the reader draws as lines in one frame: hexes, a road, forests, hills, towns
local lines = 0
local function scene()
  clearBits()
  lines = 0
  local function L(...) lines = lines + 1; line(...) end
  local VX, VY = { 40, 40, 0, -40, -40, 0 }, { -23, 23, 46, 23, -23, -46 }
  local seed = 7
  local function rnd(n) seed = (seed * 1103515245 + 12345) & 0x7fffffff; return (seed >> 16) % n end
  for row = 0, 8 do
    for col = 0, 6 do
      local x, y = 40 + col * 80 + (row % 2) * 40, 30 + row * 69
      for d = 1, 6 do local e = d % 6 + 1; L(x + VX[d] * 0.97, y + VY[d] * 0.97, x + VX[e] * 0.97, y + VY[e] * 0.97) end
      local kind = rnd(4)
      if kind == 0 then -- a forest: engraved firs, light left side, hatched right side
        for t = 1, 7 do
          local tx, ty, h = x - 26 + rnd(52), y - 18 + rnd(36), 12 + rnd(8)
          local w = h * 0.42
          L(tx, ty - h, tx - w, ty); L(tx, ty - h, tx + w, ty); L(tx - w, ty, tx + w, ty)
          for k = 2, h - 2, 2 do L(tx + 1, ty - h + k, tx + w * k / h, ty - h + k) end
          L(tx, ty, tx, ty + 3)
        end
      elseif kind == 1 then -- hills with hatched slopes
        for t = 0, 2 do
          local hx, hy, r = x - 22 + t * 20, y + 8 - t * 6, 14
          for a = 0, 11 do L(hx + r * math.cos(math.pi * a / 12), hy - r * math.sin(math.pi * a / 12) * 0.8, hx + r * math.cos(math.pi * (a + 1) / 12), hy - r * math.sin(math.pi * (a + 1) / 12) * 0.8) end
          for k = 2, r, 3 do L(hx + k, hy - (r * r - k * k) ^ 0.5 * 0.8, hx + k - 4, hy) end
        end
      elseif kind == 2 then -- a field in furrows
        for k = -20, 20, 4 do L(x - 26, y + k * 0.6, x + 26, y + k * 0.6 - 6) end
      else -- a town: houses with roofs, a church, black windows
        for t = 0, 4 do
          local hx, hy = x - 28 + t * 12, y + 10 - (t % 2) * 8
          L(hx, hy, hx, hy - 10); L(hx + 10, hy, hx + 10, hy - 10); L(hx, hy, hx + 10, hy)
          L(hx - 2, hy - 10, hx + 5, hy - 17); L(hx + 5, hy - 17, hx + 12, hy - 10)
          disc(hx + 5, hy - 5, 1)
        end
        L(x + 22, y + 10, x + 22, y - 26); L(x + 18, y - 20, x + 26, y - 20); disc(x + 22, y - 30, 3)
      end
    end
  end
  -- a road with two edges across the whole picture
  local p = {}
  for k = 0, 24 do p[#p + 1] = k * 20; p[#p + 1] = 250 + math.floor(math.sin(k / 3) * 60) end
  for k = 1, #p - 3, 2 do L(p[k], p[k + 1] - 3, p[k + 2], p[k + 3] - 3); L(p[k], p[k + 1] + 3, p[k + 2], p[k + 3] + 3) end
  -- a frame
  L(0, 0, W - 1, 0); L(W - 1, 0, W - 1, H - 1); L(W - 1, H - 1, 0, H - 1); L(0, H - 1, 0, 0)
end

-- Packing ----------------------------------------------------------------------------------------
local function be32(v) return string.char((v >> 24) & 255, (v >> 16) & 255, (v >> 8) & 255, v & 255) end
local function le32(v) return string.char(v & 255, (v >> 8) & 255, (v >> 16) & 255, (v >> 24) & 255) end
local function le16(v) return string.char(v & 255, (v >> 8) & 255) end
local CRC
local function crc32(s)
  if not CRC then
    CRC = {}
    for i = 0, 255 do
      local c = i
      for _ = 1, 8 do if c & 1 == 1 then c = 0xEDB88320 ~ ((c >> 1) & 0x7fffffff) else c = (c >> 1) & 0x7fffffff end end
      CRC[i] = c
    end
  end
  local c = 0xffffffff
  for i = 1, #s do c = CRC[(c ~ s:byte(i)) & 255] ~ ((c >> 8) & 0x00ffffff) end
  return c ~ 0xffffffff
end
local function adler(s)
  local a, b = 1, 0
  for i = 1, #s do a = (a + s:byte(i)) % 65521; b = (b + a) % 65521 end
  return (b << 16) | a
end
local function chunk(kind, data) return be32(#data) .. kind .. data .. be32(crc32(kind .. data)) end
-- zlib with stored blocks: the reader can only unpack, so nothing is squeezed
local function zstore(raw)
  local out, n, pos = { '\120\1' }, #raw, 1
  repeat
    local len = math.min(65535, n - pos + 1)
    out[#out + 1] = string.char(pos + len > n and 1 or 0) .. le16(len) .. le16(len ~ 0xffff) .. raw:sub(pos, pos + len - 1)
    pos = pos + len
  until pos > n
  out[#out + 1] = be32(adler(raw))
  return table.concat(out)
end
local function png(w, h, depth, rows)
  return '\137PNG\r\n\26\n' .. chunk('IHDR', be32(w) .. be32(h) .. string.char(depth, 0, 0, 0, 0))
    .. chunk('IDAT', zstore(rows)) .. chunk('IEND', '')
end
local function png1()
  local rows = {}
  for y = 0, H - 1 do
    local r = { '\0' }
    for i = 1, ROW do r[i + 1] = string.char(bits[y * ROW + i]) end
    rows[#rows + 1] = table.concat(r)
  end
  return png(W, H, 1, table.concat(rows))
end
local function bmp1()
  local rows = {}
  for y = H - 1, 0, -1 do
    local r = {}
    for i = 1, ROW do r[i] = string.char(bits[y * ROW + i]) end
    rows[#rows + 1] = table.concat(r)   -- 60 bytes: already a multiple of four
  end
  local data = table.concat(rows)
  local head = 14 + 40 + 8
  return 'BM' .. le32(head + #data) .. le32(0) .. le32(head)
    .. le32(40) .. le32(W) .. le32(H) .. le16(1) .. le16(1) .. le32(0) .. le32(#data) .. le32(2835) .. le32(2835) .. le32(2) .. le32(2)
    .. '\0\0\0\0' .. '\255\255\255\0' .. data
end
local function png8()
  local rows = {}
  for y = 0, 199 do
    local r = { '\0' }
    for x = 0, 199 do
      local v = ((x // 25 + y // 25) % 2 == 0) and 0 or 255
      if (x - 100) ^ 2 + (y - 100) ^ 2 < 60 * 60 then v = 255 - v end
      r[#r + 1] = string.char(v)
    end
    rows[#rows + 1] = table.concat(r)
  end
  return png(200, 200, 8, table.concat(rows))
end

-- Decoding: the arguments of ctx.image:decode are not known, so every likely form is tried -------
local function decode(bytes, kind)
  local tries = {
    { 'decode(s)', function() return ctx.image:decode(bytes) end },
    { 'decode(s,kind)', function() return ctx.image:decode(bytes, kind) end },
    { 'decode{data}', function() return ctx.image:decode({ data = bytes, format = kind }) end },
    { 'image.decode(s)', function() return ctx.image.decode(bytes) end },
  }
  local said = {}
  for _, t in ipairs(tries) do
    local ok, r, e = pcall(t[2])
    if ok and r then return r, t[1] end
    said[#said + 1] = t[1] .. ' -> ' .. (ok and (tostring(r) .. (e and (' ' .. tostring(e)) or '')) or ('ERR ' .. tostring(r)))
  end
  return nil, table.concat(said, '; ')
end

local function pictureTest(name, make, kind)
  img, imgName = nil, nil
  begin(name)
  extend(20000)
  local t0, kb0 = ms(), gcKB()
  scene()
  local t1 = ms()
  local bytes = make()
  local t2 = ms()
  local size = #bytes
  bits = nil
  swrite(name:gsub(' ', '_') .. (kind == 'bmp' and '.bmp' or '.png'), bytes)
  local kb1 = gcKB()
  local r, how = decode(bytes, kind)
  local t3 = ms()
  bytes = nil
  pcall(function() ctx.gc:collect() end)
  note(string.format('%s: drawn in Lua %d ms (%d lines), packed %d ms, file %d bytes', name, t1 - t0, lines, t2 - t1, size))
  note(string.format('%s: memory %d -> %d -> %d KB, decode %d ms', name, kb0, kb1, gcKB(), t3 - t2))
  if r then
    img, imgName = r, name
    note(name .. ': decoded by ' .. how .. ' ' .. keys(r))
  else
    note(name .. ': NOT decoded: ' .. how)
  end
  done()
end

-- the counter: 1300 short polylines in one frame; the first refusal and what perf:info says
local stressInfo
local function stressDraw(g)
  local first, firstErr, before
  pcall(function() before = keys(ctx.perf:info()) end)
  for i = 1, 1300 do
    local x, y = (i - 1) % 60 * 8, TOP + 40 + (i - 1) // 60 * 10
    local ok, r, e = pcall(g.polyline, g, { x, y, x + 6, y + 6 })
    if not first and (not ok or r == nil or r == false or e) then first, firstErr = i, ok and tostring(e or r) or ('ERR ' .. tostring(r)) end
  end
  local after
  pcall(function() after = keys(ctx.perf:info()) end)
  stressInfo = { first = first, err = firstErr, before = before, after = after }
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
  g:rect(x, y, w, h, { radius = 8, line_width = 2 })
  local f = font('small')
  local tw = f and f.measure and f:measure(label) or #label * 8
  say(g, x + (w - tw) // 2, y + h // 2 - 12, label)
  hits[#hits + 1] = { x, y, w, h, fn }
end
local function buttons(g)
  g:line(0, 632, W, 632)
  btn(g, 8, 640, 150, 70, 'PNG 1 бит', function() later(30, function() pictureTest('PNG 1 bit', png1, 'png'); redraw() end) end)
  btn(g, 165, 640, 150, 70, 'BMP 1 бит', function() later(30, function() pictureTest('BMP 1 bit', bmp1, 'bmp'); redraw() end) end)
  btn(g, 322, 640, 150, 70, 'PNG 8 бит', function() later(30, function() pictureTest('PNG 8 bit', png8, 'png'); redraw() end) end)
  btn(g, 8, 718, 150, 70, 'Два кадра', function() img = nil; two = 1 end)
  btn(g, 165, 718, 150, 70, 'Счётчик', function() img = nil; stress = true; begin('counter') end)
  btn(g, 322, 718, 150, 70, 'Итоги', function() mode = 'results' end)
end
local function halfLines(g, left)
  local x0 = left and 0 or 240
  for k = 0, 59 do g:line(x0 + k * 4, TOP + 20, x0 + 239 - k * 4, TOP + 480) end
  say(g, x0 + 60, TOP + 230, left and 'кадр 1: слева' or 'кадр 2: справа', 'medium')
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
  note('start ' .. VER .. ', memory ' .. gcKB() .. ' KB, ctx.image ' .. keys(ctx.image))
end

function on_draw(c, g)
  ctx = c or ctx
  hits = {}
  if two == 2 then
    -- the second frame: no clear; what the first frame drew should still be there
    halfLines(g, false)
    two = 0
    note('two frames: the second frame drawn without clear; look whether the left half stayed')
    buttons(g)
    return
  end
  g:clear(0)
  local ok, err = pcall(function()
    say(g, 12, 8, 'Проба карты ' .. VER, 'medium')
    if mode == 'results' then
      local y = 50
      local all = {}
      for i = math.max(1, #log - 60), #log do for _, l in ipairs(wrap(log[i], 46)) do all[#all + 1] = l end end
      for i = math.max(1, #all - 26), #all do say(g, 8, y, all[i]); y = y + 22 end
      btn(g, 8, 718, 464, 70, 'Назад', function() mode = 'main' end)
      return
    end
    g:line(0, TOP - 4, W, TOP - 4)
    if stress then
      stressDraw(g)
      stress = false
      later(800, function()
        local s = stressInfo or {}
        note('counter: first refusal at command ' .. tostring(s.first) .. ' ' .. tostring(s.err or ''))
        note('counter: perf before ' .. tostring(s.before))
        note('counter: perf after ' .. tostring(s.after))
        done()
        redraw()
      end)
      return
    end
    if two == 1 then
      halfLines(g, true)
      two = 2
      later(1500, redraw)
      return
    end
    local last = log[#log] or ''
    for i, l in ipairs(wrap(last, 46)) do if i <= 2 then say(g, 8, 44 + (i - 1) * 22, l) end end
    if img then
      local r1 = { pcall(g.image, g, img, 0, TOP) }
      if not r1[1] or r1[2] == nil or r1[2] == false then note('g:image(img,0,' .. TOP .. ') -> ' .. tostring(r1[2]) .. ' ' .. tostring(r1[3])) end
      say(g, 8, 604, (imgName or '') .. ': одна команда g:image')
    else
      say(g, 8, 300, 'Нажмите тест. Итоги - в mapprobe.txt')
    end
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
