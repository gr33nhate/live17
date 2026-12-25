-- The second way of the map, for a reader that gives no layers (the first: "THE MAP ON LAYERS" in 65_map.lua).
-- The map as one picture. The reader draws about a thousand commands a frame and drops the rest, but it shows a
-- picture of any detail with one command (g:image, probe 1.3 in docs/arch/00-platform-build.md). So the map's
-- lines and fills go into memory point by point, are packed as a 1-bit BMP (no checksums: cheaper than PNG) and
-- handed to ctx.image:decode. A canvas here answers what the map's painting asks of the reader's: rect, polyline.
local S = Sim
local R = {}
S.Raster = R

local W, ROW = 480, 15            -- a row: 480 points in 15 numbers of 32 points; bit 31 is the leftmost point
local TOPBIT = 1 << 31
local FMT = '>' .. string.rep('I4', ROW)
local MASK = 0xFFFFFFFF           -- 64-bit Lua on a computer: keep the numbers to 32 bits for string.pack

-- Can this host show a picture at all: the web version cannot, and draws the map as lines. Since 0.39.0 the map is drawn
-- on a layer (65_map), and a picture is made only where there are no layers
function R.able()
  return ctx and not R.broken and ctx.image and ctx.image.decode and true or false
end

-- A canvas of w = 480 by h points whose top row stands at y0 on the screen
function R.new(h, y0)
  local bits = {}
  for i = 1, ROW * h do bits[i] = 0 end
  local c = { bits = bits, h = h, y0 = y0 }
  local function dot(x, y)
    if x < 0 or x >= W or y < 0 or y >= h then return end
    local i = y * ROW + (x >> 5) + 1
    bits[i] = bits[i] | (TOPBIT >> (x & 31))
  end
  -- a row of points from a to b: black, or paper when white
  local function span(y, a, b, white)
    if y < 0 or y >= h then return end
    if a < 0 then a = 0 end
    if b > W - 1 then b = W - 1 end
    local base = y * ROW + 1
    while a <= b do
      local wi = a >> 5
      local upto = (wi << 5) + 31
      if upto > b then upto = b end
      -- the points a..upto of one number, as a mask: from a to the right end, less what lies right of upto
      local m = (1 << (32 - (a & 31))) - 1
      if (upto & 31) < 31 then m = m & ~((1 << (31 - (upto & 31))) - 1) end
      m = m & MASK
      local i = base + wi
      if white then bits[i] = bits[i] & ~m else bits[i] = bits[i] | m end
      a = upto + 1
    end
  end
  -- Bresenham, the loop where the picture spends its time. The line is first cut to the canvas, then walked with
  -- the bit of the point shifted along its number, never worked out again. Level and upright lines go as runs
  local function line(x0, y0_, x1, y1)
    if y0_ == y1 then
      if x0 > x1 then x0, x1 = x1, x0 end
      return span(y0_, x0, x1)
    end
    if x0 == x1 then
      if x0 < 0 or x0 >= W then return end
      if y0_ > y1 then y0_, y1 = y1, y0_ end
      if y0_ < 0 then y0_ = 0 end
      if y1 > h - 1 then y1 = h - 1 end
      local bit, i = TOPBIT >> (x0 & 31), y0_ * ROW + (x0 >> 5) + 1
      for _ = y0_, y1 do bits[i] = bits[i] | bit; i = i + ROW end
      return
    end
    if x0 < 0 or x1 < 0 or x0 >= W or x1 >= W or y0_ < 0 or y1 < 0 or y0_ >= h or y1 >= h then
      -- Liang-Barsky against 0..W-1, 0..h-1
      local dx, dy, t0, t1 = x1 - x0, y1 - y0_, 0, 1
      for side = 1, 4 do
        local p, q
        if side == 1 then p, q = -dx, x0 elseif side == 2 then p, q = dx, W - 1 - x0
        elseif side == 3 then p, q = -dy, y0_ else p, q = dy, h - 1 - y0_ end
        if p == 0 then
          if q < 0 then return end
        else
          local r = q / p
          if p < 0 then if r > t1 then return elseif r > t0 then t0 = r end
          else if r < t0 then return elseif r < t1 then t1 = r end end
        end
      end
      x0, y0_, x1, y1 = x0 + dx * t0 + 0.5, y0_ + dy * t0 + 0.5, x0 + dx * t1 + 0.5, y0_ + dy * t1 + 0.5
      x0, y0_, x1, y1 = x0 // 1, y0_ // 1, x1 // 1, y1 // 1
      x0, y0_, x1, y1 = math.tointeger(x0) or 0, math.tointeger(y0_) or 0, math.tointeger(x1) or 0, math.tointeger(y1) or 0
    end
    local adx, ady = x1 - x0, y1 - y0_
    if adx < 0 then adx = -adx end
    if ady < 0 then ady = -ady end
    if adx >= ady then
      if x0 > x1 then x0, y0_, x1, y1 = x1, y1, x0, y0_ end -- always to the right
      local step = y1 > y0_ and ROW or -ROW
      local i, bit = y0_ * ROW + (x0 >> 5) + 1, TOPBIT >> (x0 & 31)
      local err, up, down = ady + ady - adx, ady + ady, adx + adx
      for _ = 0, adx do
        bits[i] = bits[i] | bit
        if err > 0 then i = i + step; err = err - down end
        err = err + up
        bit = bit >> 1
        if bit == 0 then bit = TOPBIT; i = i + 1 end
      end
    else
      if y0_ > y1 then x0, y0_, x1, y1 = x1, y1, x0, y0_ end -- always downwards
      local right = x1 > x0
      local i, bit = y0_ * ROW + (x0 >> 5) + 1, TOPBIT >> (x0 & 31)
      local err, up, down = adx + adx - ady, adx + adx, ady + ady
      for _ = 0, ady do
        bits[i] = bits[i] | bit
        if err > 0 then
          if right then
            bit = bit >> 1
            if bit == 0 then bit = TOPBIT; i = i + 1 end
          elseif bit == TOPBIT then bit = 1; i = i - 1
          else bit = bit << 1 end
          err = err - down
        end
        err = err + up
        i = i + ROW
      end
    end
  end
  local fl = math.floor
  function c.rect(_, x, y, w, hh, st)
    x, y, w, hh = fl(x), fl(y) - c.y0, fl(w), fl(hh)
    if w <= 0 or hh <= 0 then return end
    if st and st.fill then
      local white = st.color == 0
      for yy = y, y + hh - 1 do span(yy, x, x + w - 1, white) end
    else
      span(y, x, x + w - 1); span(y + hh - 1, x, x + w - 1)
      for yy = y + 1, y + hh - 2 do dot(x, yy); dot(x + w - 1, yy) end
    end
  end
  -- each point is read once and carried to the next segment; whole numbers are taken as they are
  function c.polyline(_, p)
    local off = c.y0
    local x0, y0_ = p[1], p[2]
    if math.type(x0) ~= 'integer' then x0 = fl(x0) end
    if math.type(y0_) ~= 'integer' then y0_ = fl(y0_) end
    y0_ = y0_ - off
    for k = 3, #p - 1, 2 do
      local x1, y1 = p[k], p[k + 1]
      if math.type(x1) ~= 'integer' then x1 = fl(x1) end
      if math.type(y1) ~= 'integer' then y1 = fl(y1) end
      y1 = y1 - off
      line(x0, y0_, x1, y1)
      x0, y0_ = x1, y1
    end
  end
  function c.line(_, a, b, cc, d) line(fl(a), fl(b) - c.y0, fl(cc), fl(d) - c.y0) end
  return c
end

-- The canvas as a 1-bit BMP: rows from the bottom up, 60 bytes each, palette white then black
local function le32(v) return string.char(v & 255, (v >> 8) & 255, (v >> 16) & 255, (v >> 24) & 255) end
local function le16(v) return string.char(v & 255, (v >> 8) & 255) end
function R.bmp(c)
  local bits, h = c.bits, c.h
  local rows, unpack, pack = {}, table.unpack, string.pack
  for y = h - 1, 0, -1 do
    local a = y * ROW + 1
    if MASK ~= -1 then for i = a, a + ROW - 1 do bits[i] = bits[i] & MASK end end
    rows[#rows + 1] = pack(FMT, unpack(bits, a, a + ROW - 1))
  end
  S.room()
  local data = table.concat(rows)
  rows = nil
  local head = 14 + 40 + 8
  return 'BM' .. le32(head + #data) .. le32(0) .. le32(head)
    .. le32(40) .. le32(W) .. le32(h) .. le16(1) .. le16(1) .. le32(0) .. le32(#data) .. le32(2835) .. le32(2835) .. le32(2) .. le32(2)
    .. '\255\255\255\0' .. '\0\0\0\0' .. data
end

-- The canvas as something g:image shows, or nil
function R.show(c) return R.decode(R.bmp(c)) end
-- A picture no longer shown: the reader keeps at most eight at a time
function R.drop(img)
  if type(img) ~= 'string' then pcall(function() if img.release then img:release() end end) end
end
-- The picture the reader can show, or nil when it cannot decode one (then the map stays lines)
function R.decode(s)
  local ok, img = pcall(function() return ctx.image:decode(s) end)
  if ok and img then return img end
  R.broken = true
  if S.Log and S.Log.note then S.Log.note('map: no picture from ctx.image:decode: ' .. tostring(img)) end
end
