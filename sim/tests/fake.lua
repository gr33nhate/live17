-- A stand-in for the reader: a canvas that writes down what is drawn, fonts with the widths of the emulator,
-- storage in a table (or in a folder) and the data section of sim/pkg. Used by the screen test and the emulator.
return function(opt)
  opt = opt or {}
  local WIDTHS, REAL = dofile('tools/font_widths.lua'), os.getenv('FONTS') == 'system' and dofile('tools/system_widths.lua') or nil
  -- SCREEN=758x1024: another reader (docs/arch/99-screens.md); what is drawn is written down in points of that screen
  local SW, SH = (opt.screen or os.getenv('SCREEN') or '480x800'):match('^(%d+)x(%d+)$')
  SW, SH = math.tointeger(tonumber(SW)), math.tointeger(tonumber(SH))
  local LONG = math.max(SW, SH)
  local ops, count = {}, 0
  local function add(op) count = count + 1; if count <= 1024 then ops[#ops + 1] = op end end
  local canvas = {
    ops = function() return ops end, issued = function() return count end,
    clear = function(_, c) ops, count = { { 'C', c or 0 } }, 0 end,
    rect = function(_, x, y, w, h, st) add({ 'R', x, y, w, h, st and st.fill and 1 or 0, st and st.color == 0 and 0 or 1, st and st.radius, st and st.line_width }) end,
    line = function(_, a, b, c, d) add({ 'L', a, b, c, d }) end,
    polyline = function(_, p) assert(#p <= 256, 'polyline over 128 points'); local op = { 'P' }; for k = 1, #p do op[k + 1] = p[k] end; add(op) end,
    -- filled shapes the reader draws in one command (00-platform-build): black, or white with color = 0
    polygon = function(_, p, st) assert(#p <= 120, 'polygon over 60 points'); local op = { 'G', st and st.fill and 1 or 0, st and st.color == 0 and 0 or 1 }; for k = 1, #p do op[k + 3] = p[k] end; add(op) end,
    circle = function(_, x, y, r, st) add({ 'O', x, y, r, st and st.fill and 1 or 0, st and st.color == 0 and 0 or 1 }) end,
    text = function(_, x, y, s, f) add({ 'T', x, y, f and f.font and f.font.n or 20, 0, tostring(s) }) end,
    text_box = function(_, x, y, w, h, s, f) add({ 'T', x, y, 16, 0, tostring(s) }) end,
    size = function() return SW, SH end,
    -- a picture from ctx.image:decode: one command, as on the reader; the op keeps the picture for a look
    image = function(_, img, x, y, o)
      assert(not img.gone, 'a released picture is drawn')
      local q = o and o.src or { x = 0, y = 0, w = img.w or img.width, h = img.h or img.height }
      assert(q.x >= 0 and q.y >= 0 and q.w >= 1 and q.h >= 1 and q.x + q.w <= math.min(SW, img.w or img.width) and q.y + q.h <= (img.h or img.height), 'src outside the picture')
      add({ 'I', x, y, o and o.w or q.w, o and o.h or q.h, img, q.x, q.y })
    end,
  }
  local WIDER = os.getenv('FONTS') == 'wide' and 1.12 or 1 -- a player's own font can be wider than the one of the layout
  -- Chinese signs and their points are as wide as they are high; so are — … “ ” in a font that has them
  local HANW = { [0x2014] = 1000, [0x2026] = 1000, [0x201C] = 500, [0x201D] = 500 }
  local function font(n, sample)
    return { n = n, measure = function(_, s)
      local sum = 0
      for _, c in utf8.codes(tostring(s)) do sum = sum + (c >= 0x2E80 and 1000 or sample == '中' and HANW[c] or WIDTHS[1][c] or 600) end
      return math.ceil(sum * n * WIDER / 1000)
    end }
  end
  local files = opt.files or {}
  local SYSTEM = {} -- letter by letter as Studio measures them; 'Проба' is 61, 74 and 94, as on the reader
  for k, v in ipairs{ { 20, 61 }, { 24, 74 }, { 30, 94 } } do
    local own = REAL and REAL[k]
    SYSTEM[k] = { n = v[1], line_height = v[1], measure = function(_, t)
      t = tostring(t)
      -- the small system face has no Chinese: the whole line is set in the middle one, of 24
      if t:find('[\227-\239]') then return font(math.max(24, v[1]), true).measure(nil, t) end
      local sum = 0
      for _, c in utf8.codes(t) do sum = sum + (own[c] or v[1] * 12) end
      return math.ceil(sum / 20)
    end }
  end
  local dir = opt.dir
  local io_open, os_remove = io.open, os.remove
  -- UI and heap tests emulate SD storage outside the Lua heap. No real save paths.
  if opt.scratch then
    local tmp = {}
    files = setmetatable({}, {
      __index = function(_,k)
        local f=tmp[k]
        if f then assert(f:seek('set')); return f:read('a') end
      end,
      __newindex = function(_,k,v)
        if tmp[k] then tmp[k]:close(); tmp[k]=nil end
        if v then
          local f=assert(io.tmpfile())
          assert(f:write(v)); tmp[k]=f
        end
      end
    })
  end
  local storage = {
    read = function(_, k)
      if not dir then return files[k] end
      local f = io_open(dir .. '/' .. k, 'rb'); if not f then return nil end
      local d = f:read('a'); f:close(); return d
    end,
    write = function(_, k, v)
      if not dir then files[k] = v; return true end
      local f = io_open(dir .. '/' .. k, 'wb'); if not f then return false end
      local written = f:write(v)
      local closed = f:close()
      return written ~= nil and closed ~= nil
    end,
    remove = function(_, k) if dir then os_remove(dir .. '/' .. k) else files[k] = nil end; return true end,
  }
  local later = {}
  local cg = collectgarbage or _G.__cg -- the walk hides collectgarbage from the game: the reader has none
  local clock = 1000
  local ctx = {
    storage = storage, files = files,
    package = dofile('tests/pkg.lua')(os.getenv('SIM_PKG') or 'sim/pkg', 512),
    -- with no TTF, or no memory for one, a reader has three system fonts of 20, 24 and 30 and gives the nearest
    -- (docs, section 7; so it is on the player's reader, 0.39.0). FONTS=system: all tests on them
    fonts = { size = function(_, n, sample) return os.getenv('FONTS') == 'system' and SYSTEM[n < 22 and 1 or n < 27 and 2 or 3] or font(n, sample) end, small = font(20) },
    clock = { millis = function() clock = clock + 17; return opt.seed or clock end },
    gc = { count = function() return cg('count') * 1024 end, collect = function() cg('collect') end },
    extended = 0,
    budget = {},
    invalidate = function() end,
    api = { major = 2, minor = 42 },
    screen = { width = SW, height = SH },
    -- a point of the game's page as the finger meets it on this screen
    finger = function(x, y)
      local w = math.max(math.min(SW, SH * 3 // 5), math.min(SW, 480))
      local h = math.min(SH, w * 5 // 3)
      return (SW - w) // 2 + x * w // 480, (SH - h) // 2 + y * h // 800
    end,
    perf = { info = function() return { cmd_count = math.min(count, 1024) } end },
    after = opt.timers and function(_, ms, fn) later[#later + 1] = fn; return true end or nil,
  }
  -- by the docs (section 8) only the files listed in the manifest exist for the game
  do
    local f = io_open((os.getenv('SIM_PKG') or 'sim/pkg') .. '/manifest.json', 'rb')
    local listed = {}
    if f then for n in (f:read('a'):match('"data_files": (%b[])') or ''):gmatch('"name": "([^"]+)"') do listed[n] = true end f:close() end
    local real = ctx.package
    ctx.package = {}
    for name, fn in pairs(real) do ctx.package[name] = function(o, n, ...) if listed[n] then return fn(o, n, ...) end if name ~= 'exists' then return nil, 'not_found' end return false end end
  end
  -- The reader decodes BMP and PNG into a picture (probe 1.3). Here a 1-bit BMP is checked and kept as it is.
  -- Hosts that send the commands to a browser (sim/host.lua, tools/sim_web.lua) have no pictures: images = false
  -- SIM_IMAGES: 0 neither pictures nor layers (the web version), layer no pictures (the Studio), picture no layers
  local kind = opt.images == false and '0' or os.getenv('SIM_IMAGES') or ''
  if kind ~= '0' and kind ~= 'layer' then
    ctx.image = { decode = function(_, s)
      if type(s) ~= 'string' or s:sub(1, 2) ~= 'BM' then return nil, 'not a picture' end
      local w, h, bpp = string.unpack('<i4i4', s, 19), select(2, string.unpack('<i4i4', s, 19)), string.unpack('<I2', s, 29)
      local off = string.unpack('<I4', s, 11)
      assert(bpp == 1 and #s == off + h * (((w + 31) // 32) * 4), 'a broken picture')
      ctx.decoded = (ctx.decoded or 0) + 1
      ctx.alive = (ctx.alive or 0) + 1
      if ctx.alive > 8 then ctx.alive = 8; return nil, 'limit_exceeded' end -- the reader holds eight, and drops none itself
      return { w = w, h = h, width = w, height = h, bmp = s, release = function(i) if not i.gone then i.gone = true; ctx.alive = ctx.alive - 1 end return true end }
    end }
  end
  -- Offscreen layers, section 11 of the docs: at most four, a side up to the longer one of the screen, drawn on by the usual commands with no
  -- limit of their number, never inside on_draw or another layer. With opt.pixels the points are kept: layer.bits[y][x]
  if kind ~= '0' and kind ~= 'picture' then
    ctx.made, ctx.painted = 0, 0
    local busy = false
    local function int(v, what) assert(math.type(v) == 'integer' and v >= -32768 and v <= 32767, what .. ' is not a whole number: ' .. tostring(v)); return v end
    ctx.layers = { create = function(_, w, h)
      assert(int(w, 'w') >= 1 and w <= LONG and int(h, 'h') >= 1 and h <= LONG, 'a layer is too large')
      if ctx.made >= 4 then return nil, 'limit_exceeded' end
      ctx.made = ctx.made + 1
      local l = { width = w, height = h, cmds = 0 }
      if opt.pixels then l.bits = {}; for y = 0, h - 1 do l.bits[y] = {} end end
      local function dot(x, y, v) if x >= 0 and x < w and y >= 0 and y < h then l.bits[y][x] = v end end
      local function line(x0, y0, x1, y1)
        -- the same points whichever end it starts from
        if x0 > x1 or x0 == x1 and y0 > y1 then x0, y0, x1, y1 = x1, y1, x0, y0 end
        local dx, dy, sy = x1 - x0, math.abs(y1 - y0), y1 >= y0 and 1 or -1
        local err = dx - dy
        while true do
          dot(x0, y0, 1)
          if x0 == x1 and y0 == y1 then return end
          local e = 2 * err
          if e > -dy then err = err - dy; x0 = x0 + 1 end
          if e < dx then err = err + dx; y0 = y0 + sy end
        end
      end
      local c = {}
      function c:rect(x, y, a, b, st)
        l.cmds = l.cmds + 1
        int(x, 'x'); int(y, 'y'); int(a, 'w'); int(b, 'h')
        if not l.bits then return end
        local v = st and st.color == 0 and 0 or 1
        for j = math.max(0, y), math.min(h, y + b) - 1 do for i = math.max(0, x), math.min(w, x + a) - 1 do
          if st and st.fill or i == x or j == y or i == x + a - 1 or j == y + b - 1 then l.bits[j][i] = v end
        end end
      end
      function c:text(x, y) l.cmds = l.cmds + 1; int(x, 'x'); int(y, 'y') end
      function c:polyline(p)
        l.cmds = l.cmds + 1
        assert(#p >= 4 and #p % 2 == 0 and #p <= 256, 'polyline of ' .. #p / 2 .. ' points')
        for k = 1, #p do int(p[k], 'a point') end
        if l.bits then for k = 1, #p - 3, 2 do line(p[k], p[k + 1], p[k + 2], p[k + 3]) end end
      end
      -- a filled figure: the points whose middle lies inside, by the even-odd rule
      function c:polygon(p, st)
        l.cmds = l.cmds + 1
        assert(#p >= 6 and #p % 2 == 0 and #p <= 256, 'polygon of ' .. #p / 2 .. ' points')
        for k = 1, #p do int(p[k], 'a point') end
        assert(st and st.fill, 'only filled ones are used on layers')
        if not l.bits then return end
        local v, lo, hi = st.color == 0 and 0 or 1, 1e9, -1e9
        for k = 2, #p, 2 do lo, hi = math.min(lo, p[k]), math.max(hi, p[k]) end
        for y = math.max(0, lo), math.min(h, hi) - 1 do
          local xs, ax, ay = {}, p[#p - 1], p[#p]
          for k = 1, #p, 2 do
            local bx, by = p[k], p[k + 1]
            if (ay <= y) ~= (by <= y) then xs[#xs + 1] = ax + (bx - ax) * (y + 0.5 - ay) / (by - ay) end
            ax, ay = bx, by
          end
          table.sort(xs)
          for k = 1, #xs - 1, 2 do for x = math.max(0, math.ceil(xs[k] - 0.5)), math.min(w, math.ceil(xs[k + 1] - 0.5)) - 1 do l.bits[y][x] = v end end
        end
      end
      -- a part of another layer; its empty points are not drawn
      function c:image(img, x, y, o)
        l.cmds = l.cmds + 1
        assert(img ~= l and not img.gone, 'a layer onto itself, or a released one')
        local q = o and o.src or { x = 0, y = 0, w = img.width, h = img.height }
        int(x, 'x'); int(y, 'y')
        assert(int(q.x, 'src.x') >= 0 and int(q.y, 'src.y') >= 0 and int(q.w, 'src.w') >= 1 and int(q.h, 'src.h') >= 1 and q.x + q.w <= math.min(SW, img.width) and q.y + q.h <= img.height, 'src outside the layer, or right of the screen\'s width: the Studio shows another part then')
        if l.bits then for j = 0, q.h - 1 do for i = 0, q.w - 1 do local v = img.bits[q.y + j][q.x + i]; if v then dot(x + i, y + j, v) end end end end
      end
      function l:draw(fn)
        ctx.refused = ctx.refused or 0
        assert(not self.gone, 'a released layer is drawn on')
        for k = 2, 60 do
          local i = debug.getinfo(k, 'f')
          if not i then break end
          assert(i.func ~= rawget(_G, 'on_draw') and i.func ~= ctx.onDraw, 'a layer is drawn on inside on_draw')
        end
        if busy then return nil, 'busy' end
        busy = true
        -- the Studio counts what is drawn here with the frame on show, 1024 commands and 8192 points of lines together
        local n, pts, g = math.min(ctx.crowd or canvas.issued(), 1000), 0, {}
        for name, f in pairs(c) do g[name] = type(f) == 'function' and function(_, ...) 
          local k = (name == 'polyline' or name == 'polygon') and #(...) // 2 or 0
          if n >= 1024 or pts + k > 8192 - 6 * math.min(canvas.issued(), 1000) then ctx.refused = ctx.refused + 1; return nil, 'limit_exceeded' end
          n, pts = n + 1, pts + k
          return f(c, ...)
        end or f end
        setmetatable(g, getmetatable(c))
        local ok, err = pcall(fn, g)
        busy = false
        ctx.painted = ctx.painted + 1
        if not ok then error(err, 0) end
      end
      function l:release() if not self.gone then self.gone = true; ctx.made = ctx.made - 1 end return true end
      return l
    end }
  end
  ctx.budget.extend = function(_, extra) assert(extra == nil, 'extend takes no number'); ctx.extended = ctx.extended + 1; return true end
  -- run the timers that are due: one call each, as the reader would between redraws
  function ctx.turn() local list = later; later = {}; for _, fn in ipairs(list) do fn() end; return #list end
  return ctx, canvas
end
