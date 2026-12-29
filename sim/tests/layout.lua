-- Text against the frames and other text on the frame just drawn: a line that runs out of its plate or button,
-- or into another line, or off the screen. A bold line is two texts a pixel apart and counts as one
return function(canvas, U, fail)
-- on another screen (SCREEN=...) the page stands in the middle, and the letters are counted in points of that screen
local SW, SH = canvas.size()
local PAGE = math.max(math.min(SW, SH * 3 // 5), math.min(SW, 480))
local LEFT = (SW - PAGE) // 2
local function wide(s, n)
  if SW == 480 and SH == 800 then return U.width(s, n) end
  local f = ctx.fonts:size(n)
  return f:measure(s)
end
return function(at)
  local texts, boxes = {}, {}
  for _, op in ipairs(canvas.ops()) do
    if op[1] == 'T' then
      local last = texts[#texts]
      if not (last and last.y == op[3] and last.s == op[6] and op[2] == last.x + 1) then
        texts[#texts + 1] = { x = op[2], y = op[3], w = wide(op[6], op[4]), h = op[4], s = op[6] }
      end
    elseif op[1] == 'R' and op[6] == 1 and op[7] == 0 then
      -- a white sheet over the map: what lies under it whole is not seen
      local function under(x1, y1, x2, y2) return x1 >= op[2] and y1 >= op[3] and x2 <= op[2] + op[4] and y2 <= op[3] + op[5] end
      for k = #texts, 1, -1 do local t = texts[k]; if under(t.x, t.y, t.x + t.w, t.y + t.h) then table.remove(texts, k) end end
      for k = #boxes, 1, -1 do local b = boxes[k]; if under(b[1], b[2], b[3], b[4]) then table.remove(boxes, k) end end
    elseif op[1] == 'R' and op[6] == 0 and op[4] > 14 and op[5] > 14 then
      boxes[#boxes + 1] = { op[2], op[3], op[2] + op[4] - 1, op[3] + op[5] - 1 }
    end
  end
  for _, t in ipairs(texts) do
    -- the glyphs of a line of size h stand in y+2 .. y+h
    local x1, y1, x2, y2 = t.x, t.y + 2, t.x + t.w, t.y + t.h
    if x1 < LEFT or x2 > LEFT + PAGE then fail(at, 'text off the screen: ' .. t.s) end
    for _, b in ipairs(boxes) do
      local cross = x1 < b[3] and x2 > b[1] and y1 < b[4] and y2 > b[2]
      local inside = x1 > b[1] and x2 < b[3] and y1 >= b[2] and y2 <= b[4] + 1
      if cross and not inside then fail(at, 'text out of its frame: ' .. t.s) end
    end
  end
  for i = 1, #texts do
    for j = i + 1, #texts do
      local a, b = texts[i], texts[j]
      local ox = math.min(a.x + a.w, b.x + b.w) - math.max(a.x, b.x)
      local oy = math.min(a.y + a.h, b.y + b.h) - math.max(a.y, b.y) - 2
      if ox > 2 and oy > 3 and not (a.s == b.s and a.y == b.y) then fail(at, 'text on text: ' .. a.s .. ' / ' .. b.s) end
    end
  end
end end
