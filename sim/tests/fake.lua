-- A stand-in for the reader: a canvas that writes down what is drawn, fonts with the widths of the emulator,
-- storage in a table (or in a folder) and the data section of sim/pkg. Used by the screen test and the emulator.
return function(opt)
  opt = opt or {}
  local WIDTHS = dofile('tools/font_widths.lua')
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
    size = function() return 480, 800 end,
    -- a picture from ctx.image:decode: one command, as on the reader; the op keeps the picture for a look
    image = function(_, img, x, y) add({ 'I', x, y, img.w, img.h, img }) end,
  }
  local function font(n)
    return { n = n, measure = function(_, s)
      local sum = 0
      for _, c in utf8.codes(tostring(s)) do sum = sum + (WIDTHS[1][c] or 600) end
      return math.ceil(sum * n / 1000)
    end }
  end
  local files = opt.files or {}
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
    package = dofile('tests/pkg.lua')(os.getenv('SIM_PKG') or 'sim/pkg'),
    fonts = { size = function(_, n) return font(n) end, small = font(20) },
    clock = { millis = function() clock = clock + 17; return opt.seed or clock end },
    gc = { count = function() return cg('count') * 1024 end, collect = function() cg('collect') end },
    extended = 0,
    budget = {},
    invalidate = function() end,
    after = opt.timers and function(_, ms, fn) later[#later + 1] = fn; return true end or nil,
  }
  -- The reader decodes BMP and PNG into a picture (probe 1.3). Here a 1-bit BMP is checked and kept as it is.
  -- Hosts that send the commands to a browser (sim/host.lua, tools/sim_web.lua) have no pictures: images = false
  if opt.images ~= false and os.getenv('SIM_IMAGES') ~= '0' then
    ctx.image = { decode = function(_, s)
      if type(s) ~= 'string' or s:sub(1, 2) ~= 'BM' then return nil, 'not a picture' end
      local w, h, bpp = string.unpack('<i4i4', s, 19), select(2, string.unpack('<i4i4', s, 19)), string.unpack('<I2', s, 29)
      local off = string.unpack('<I4', s, 11)
      assert(bpp == 1 and #s == off + h * (((w + 31) // 32) * 4), 'a broken picture')
      ctx.decoded = (ctx.decoded or 0) + 1
      return { w = w, h = h, bmp = s }
    end }
  end
  ctx.budget.extend = function(_, ms) if ms > ctx.extended then ctx.extended = ms end end
  -- run the timers that are due: one call each, as the reader would between redraws
  function ctx.turn() local list = later; later = {}; for _, fn in ipairs(list) do fn() end; return #list end
  return ctx, canvas
end
