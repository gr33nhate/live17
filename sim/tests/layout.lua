-- Text against the frames and other text on the frame just drawn: a line that runs out of its plate or button,
-- or into another line, or off the screen. A bold line is two texts a pixel apart and counts as one
return function(canvas, U, fail)
-- on another screen (SCREEN=...) the page stands in the middle, and the letters are counted in points of that screen
local SW, SH = canvas.size()
local PAGE = math.max(math.min(SW, SH * 3 // 5), math.min(SW, 480))
local LEFT = (SW - PAGE) // 2
local function wide(s, n)
  -- a size drawn in Chinese is already the larger one: it is not asked through U.width a second time
  if SW == 480 and SH == 800 and not Sim.zh then return U.width(s, n) end
  local f = ctx.fonts:size(n, Sim.how[3])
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
  -- a Chinese screen has no foreign words but the names of the languages and of the program, and no Latin points after a sign
  if Sim.zh then for _, t in ipairs(texts) do
    local s = t.s:gsub('Life17', ''):gsub('English', ''):gsub('Language', ''):gsub('Русский', ''):gsub('Español', ''):gsub('Polski', ''):gsub('Tiếng Việt', ''):gsub('%f[%a]KB%f[%A]', ''):gsub('ABC', ''):gsub('abc', '')
    s = s:gsub('LIFE17', '')
    if at:find(' log', 1, true) or at:find(' performance', 1, true) or at:find(' letter', 1, true) then s = '' end
    if s:find('%a%a') or s:find('[\208\209]') then fail(at, 'foreign word: ' .. t.s) end
    if s:find('[\227-\239][\128-\191][\128-\191][,:;!?]') or s:find('[\227-\239][\128-\191][\128-\191] +[\227-\239]') or s:find('{%a') or s:find('\11', 1, true) then fail(at, 'pieces badly joined: ' .. t.s) end
  end end
  -- a Russian word on a screen in Latin letters: a name declined by a table of one language (the dreams till 0.53.0)
  if not Sim.zh and not Sim.ru and not at:find(' letter', 1, true) then for _, t in ipairs(texts) do
    if t.s:gsub('Русский', ''):find('[\208\209]') then fail(at, 'a Russian word: ' .. t.s) end
  end end
  -- a fork by the sex of the hero or of another person that nobody has filled in
  if Sim.how[5] then for _, t in ipairs(texts) do
    if t.s:find('[<{][^<>{}]*|') or t.s:find('|[^<>{}]*[>}]') then fail(at, 'a fork is shown: ' .. t.s) end
  end end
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
