-- One package for every reader with a touch screen (docs/arch/99-screens.md). The game counts in a page of 480 by
-- 800 points, the screen of the X4 Pro. The firmware scales nothing, so on another screen this module stands between
-- the two: what is drawn, the letters and the layers grow to the screen, a touch comes back in points of the page.
-- On a screen of 480 by 800 nothing stands between: the game draws on the reader's own canvas.
local S = Sim
local Fit = {}
S.Fit = Fit
local far -- what stands between on another screen; nil: the screen is the page

-- All of it is one function: it is read from the card only where it is needed, and takes no memory on the X4 Pro
local function build(wide, high)
-- The width and the height of the page in points of the screen: as large as it goes. A low screen presses the page
-- down a little and leaves its width, the words need it
local N = math.max(math.min(wide, high * 3 // 5), math.min(wide, 480))
local M = math.min(high, N * 5 // 3)
local X, Y = (wide - N) // 2, (high - M) // 2 -- where the page stands on the screen
local pen = (N + 479) // 480  -- how thick a line of one point is
local real, ox, oy            -- the canvas drawn on now and where the page stands on it
local layers = setmetatable({}, { __mode = 'k' }) -- a layer as the game knows it -> the reader's
local WHITE = { fill = true, color = 0 }
local min, max = math.min, math.max
local function px(v) return v * N // 480 | 0 end
local function py(v) return v * M // 800 | 0 end
-- a length from a: neighbours meet with no gap, and nothing gets lost
local function len(at, a, n) return n > 0 and max(1, at(a + n) - at(a)) or 0 end
local function points(p)
  local q = {}
  for k = 1, #p, 2 do q[k], q[k + 1] = ox + px(p[k]), oy + py(p[k + 1]) end
  return q
end
local C = {}
function C.size() return 480, 800 end
function C.clear(_, color) return real:clear(color) end
function C.line(_, a, b, c, d, o)
  if a == c or b == d then -- a straight one is a bar: two of them side by side stay one thick line
    if a > c then a, c = c, a end
    if b > d then b, d = d, b end
    local w, h = len(px, a, c - a + 1), len(py, b, d - b + 1)
    return real:rect(ox + px(a), oy + py(b), a == c and max(pen, w) or w, b == d and max(pen, h) or h, { fill = true, color = o and o.color })
  end
  return real:line(ox + px(a), oy + py(b), ox + px(c), oy + py(d), o)
end
function C.rect(_, x, y, w, h, o)
  local W, H = len(px, x, w), len(py, y, h)
  x, y = ox + px(x), oy + py(y)
  if o and o.fill and not o.radius then return real:rect(x, y, W, H, o) end
  return real:rect(x, y, W, H, { fill = o and o.fill, color = o and o.color, radius = o and o.radius and py(o.radius), line_width = (o and o.line_width or 1) * pen })
end
function C.circle(_, x, y, r, o) return real:circle(ox + px(x), oy + py(y), max(1, py(r)), o) end
-- The game fills black shapes with one pen line going to and fro, row under row (58_face, 60_ui, the signs of 65_map).
-- On a larger screen a row may be two points high, and white stripes would show: such a row is drawn in its whole height
local function solid(p, o)
  local q, n = {}, 0
  local y0 -- the row before, in points of the page
  for k = 1, #p, 2 do
    local x, y, c, d = p[k], p[k + 1], p[k + 2], p[k + 3]
    local top, foot = py(y), py(y + 1) - 1
    if n > 240 then -- a line takes 128 points
      local _, err = real:polyline(q, o)
      if err then return nil, err end
      q, n = { q[n - 1], q[n] }, 2
    end
    if d == y and foot > top and (y0 == y - 1 or y0 == y + 1 or p[k + 5] == y + 1 or p[k + 5] == y - 1) then
      local a, b = ox + px(x), ox + px(c)
      if c > x then b = ox + px(c + 1) - 1 elseif c < x then a = ox + px(x + 1) - 1 end
      q[n + 1], q[n + 2], q[n + 3], q[n + 4] = a, oy + top, b, oy + top
      q[n + 5], q[n + 6], q[n + 7], q[n + 8] = b, oy + foot, a, oy + foot
      n = n + 8
    else
      q[n + 1], q[n + 2] = ox + px(x), oy + top
      n = n + 2
    end
    y0 = y
  end
  return real:polyline(q, o)
end
function C.polyline(_, p, o) if N > 480 then return solid(p, o) end return real:polyline(points(p), o) end
function C.polygon(_, p, o) return real:polygon(points(p), o) end
function C.text(_, x, y, s, o) return real:text(ox + px(x), oy + py(y), s, o) end
function C.text_box(_, x, y, w, h, s, o) return real:text_box(ox + px(x), oy + py(y), len(px, x, w), len(py, y, h), s, o) end
-- a layer is as large as it is shown; any other picture (the map of a host without layers) is stretched
function C.image(_, img, x, y, o)
  local s, l = o and o.src, layers[img]
  local w, h = len(px, x, s and s.w or img.width), len(py, y, s and s.h or img.height)
  local at = { w = w, h = h, src = s }
  if l then
    -- a part may begin a point earlier, never end past the edge
    local a, b = max(0, min(px(s and s.x or 0), px(img.width) - w)), max(0, min(py(s and s.y or 0), py(img.height) - h))
    at = { src = { x = a, y = b, w = min(w, px(img.width)), h = min(h, py(img.height)) } }
  end
  return real:image(l or img, ox + px(x), oy + py(y), at)
end
local on = {}
-- layer: the canvas is that of a layer, with no margins
function on.on(g, layer)
  real, ox, oy = g, layer and 0 or X, layer and 0 or Y
  return C
end
function on.close(g)
  if X == 0 then return end
  g:rect(0, 0, X, high, WHITE)
  g:rect(X + N, 0, wide - X - N, high, WHITE)
end
function on.layer(w, h)
  local l, err = ctx.layers:create(px(w), py(h))
  if not l then return nil, err end
  local own = { width = w, height = h }
  function own.draw(_, fn) return l:draw(function(g) return fn(on.on(g, true)) end) end
  function own.release() return l:release() end
  layers[own] = l
  return own
end
-- With no font of the player's own there are three sizes, and the nearest may be the larger one: words would leave
-- their frames, so the smaller one is taken where there is one
function on.font(F, n)
  n = max(8, py(n))
  local f = F:size(n)
  if f and not f.px and (f.line_height or 0) > n then
    local g = F:size(n * 5 // 6)
    if g and g.line_height <= n then return g end
  end
  return f
end
function on.back(n) return (n * 480 + N - 1) // N end
function on.touch(x, y) return (x - X) * 480 // N, (y - Y) * 800 // M end
on.name = wide .. 'x' .. high .. '/' .. N .. 'x' .. M
return on
end

-- the reader tells its screen when the game opens
function Fit.start()
  local ok, w, h = pcall(function() return ctx.screen.width, ctx.screen.height end)
  far = ok and w and h and not (w == 480 and h == 800) and build(w, h) or nil
end
-- the canvas the game draws on
function Fit.on(g) return far and far.on(g) or g end
-- what ran over the edge of the page is cut, as the edge of the screen does it
function Fit.close(g) if far then far.close(g) end end
function Fit.layer(w, h) if far then return far.layer(w, h) end return ctx.layers:create(w, h) end
-- the letters for this screen, and what is measured of them in points of the page
function Fit.font(F, n, sample) return (far and far.font or F.size)(F, n, sample) end
function Fit.back(n) return far and far.back(n) or n end
function Fit.touch(x, y) if far then return far.touch(x, y) end return x, y end
function Fit.name() return far and far.name or '480x800' end
