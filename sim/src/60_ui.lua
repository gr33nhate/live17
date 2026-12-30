-- One painter for every screen. A screen is a function that answers a list of blocks; the painter wraps the text,
-- cuts the list into pages, draws the frame with the date on top and remembers where the buttons are.
--   { 'h', title }                    { 't', text }                 { 's', small text }
--   { 'r', label, value }             { 'bar', label, value, shown }  { 'gap', height }
--   { 'slide', label, i, n, set(i), shown, lo, hi }  a scale with a knob, steps 1..n; the same one everywhere (U.scale)
--   { 'b', label, fn, sub, off }      a button; sub is shown on the right; off is the reason it cannot be pressed
--   { 'g', { label, fn, chosen }, ... }  buttons in two columns; chosen marks the one picked
--   { 'img', height, fn(g, x, y, w, h) }  a picture drawn by the screen itself
local S = Sim
local L = S.L
local U = { stack = {}, hits = {}, page = 1, pages = 1, screens = {}, heavy = {} }
S.U = U
local W, H, PAD, TOP, DOCK = 480, 800, 16, 86, 706
local BOT = 700   -- the foot of the page: higher when the buttons that turn the pages are shown
local fonts = {}
-- Chinese signs are dense: the smallest letters grow a little. Fewer sizes, for every sign is drawn anew for each of them
-- (about 12 ms on the reader)
local function sizeOf(n)
  if not S.zh then return n end
  return n <= 14 and 16 or n <= 18 and 18 or n <= 21 and 20 or n <= 23 and 22 or n <= 26 and 24 or n
end
local function font(n)
  n = sizeOf(n)
  local f = fonts[n]
  if not f then
    local F = ctx and ctx.fonts
    -- the sample makes the reader take a file that has the signs of the language, whatever the system speaks
    local ok, v = pcall(function() return (S.timed('font', S.Fit.font, F, n, S.how[3])) end)
    f = ok and v or F and F.small
    fonts[n] = f
  end
  return f
end
U.font = font
-- CHINESE. The game joins its lines of pieces with spaces and Latin points. In a finished Chinese line there are no spaces
-- between the signs, and the points are wide. Every line passes here where it is measured and where it is drawn
local WIDE = { [','] = '，', ['.'] = '。', [':'] = '：', [';'] = '；', ['?'] = '？', ['!'] = '！' }
local SIGN = '([\227-\239][\128-\191][\128-\191])'
local han
function han(s)
  if not S.zh or type(s) ~= 'string' or not s:find('[\227-\239]') then return s end
  s = s:gsub('«', '“'):gsub('»', '”')
  if s:find('[()]') then s = s:gsub(' *%(', '（'):gsub('%) ?', '）') end
  local no = s:match('^%d+%. ') -- the number of a line in a list
  if no then return no .. han(s:sub(#no + 1)) end
  if s:find('[,.:;?!]') then
    s = s:gsub('\226\128\157([,:;.])%f[^.] *', function(b) return '”' .. WIDE[b] end)
    s = s:gsub(SIGN .. '([,:;?!]) *', function(a, b) return a .. WIDE[b] end):gsub(SIGN .. '%.%f[^%.] *', '%1。')
    s = s:gsub('([,:;]) +', WIDE):gsub('([%d%%])%. +%f[\227-\239]', '%1。'):gsub('([%d%%])%.$', '%1。')
  end
  -- the code puts a number after its words: "days left: 5" is 剩余5天
  if s:find('天数：', 1, true) then s = s:gsub('天数：(%d+)', '%1天') end
  if s:find('周数：', 1, true) then s = s:gsub('周数：(%d+)', '%1周') end
  if s:find(' ', 1, true) then s = s:gsub(SIGN .. ' +%f[\227-\239]', '%1'):gsub(' +(\226\128\156)', '%1'):gsub('(\226\128\157) +%f[\227-\239]', '%1') end
  return s
end
U.han = han
-- The commonest signs (line 0 of the Chinese texts) are drawn once out of sight, eight at a step: the reader keeps what
-- it has drawn, and a page opens without waiting for each of them
local warmed = 0
function U.warm(open)
  if not S.zh or warmed >= 600 then return false end
  if not open then return true end
  local ok = pcall(function()
    local all = S.common()
    local a, b = utf8.offset(all, warmed % 300 + 1), utf8.offset(all, warmed % 300 + 9) or #all + 1
    if not a or a > #all then error('no more', 0) end
    local tray = S.Fit.layer(8, 8) -- the map wants all the layers there are: this one is let go at once
    local done, err = pcall(tray.draw, tray, function(c) c:text(0, 0, all:sub(a, b - 1), { font = font(warmed < 300 and 20 or 16) }) end)
    tray:release()
    if not done then error(err, 0) end
  end)
  warmed = ok and warmed + 8 or warmed < 300 and 300 or 600
  return true
end
-- the first use of a size reads the font from the card: the sizes of the common pages are opened behind the menu
local SIZES = { 14, 16, 17, 18, 20, 22, 24 }
function U.fontAhead(open)
  for _, n in ipairs(SIZES) do if not fonts[sizeOf(n)] then if open then font(n) end return true end end
  return false
end
local function width(s, n) local f = font(n); return f and f.measure and S.Fit.back(f:measure(han(s))) or #s * n // 2 end
U.width = width
local g
local function text(x, y, s, n) g:text(x, y, han(s), { font = font(n) }) end
U.text = text
local function fill(x, y, w, h) g:rect(x, y, w, h, { fill = true }) end
U.fill = fill
-- A single native outline. Include the endpoints of the original polyline.
function U.round(x, y, w, h, r, weight)
  g:rect(x, y, w + 1, h + 1, {radius = math.min(r or 8, h // 2), line_width = weight or 1})
end
-- The foot of a plate drawn twice: the button stands a little above the page
local function foot(x, y, w, h, r)
  r = r or 8
  g:polyline({ x + r - 2, y + h + 1, x + w - r + 2, y + h + 1, x + w - r, y + h + 2, x + r, y + h + 2 })
end
function U.paper(x, y, w, h) g:rect(x, y, w, h, { fill = true, color = 0 }) end

-- Lines of a text that fit a width; remembered until the screen changes
local wrapped,wrapCount = {},0
-- Chinese goes to the next line after any sign, but a line does not begin with a point or a closing bracket and does not
-- end with an opening one. Signs are of one width, so a line is counted and not measured again at every step
local signW = {}
local NOT_FIRST, NOT_LAST = '，。、：；？！）》」』”’…·—', '（《「『“‘'
local function piece(c, n)
  local b = c:byte()
  if b >= 228 and b <= 233 then c = '中' end
  local t = signW[n]
  if not t then t = {}; signW[n] = t end
  local v = t[c]
  if not v then
    -- figures and letters are measured beside a sign: with no TTF font the reader draws a mixed line in the larger face
    v = width('中', n)
    if c ~= '中' then v = width('中' .. c, n) - v end
    if #c <= 3 then t[c] = v end
  end
  return v
end
-- where the pieces of the line being filled begin and how wide they are: two tables for all the lines there will be
local at, ws = {}, {}
local function rows(s, n, w, out)
  for para in (han(s) .. '\n'):gmatch('(.-)\n') do
    local k, x, i = 0, 0, 1
    local function sign(j) return para:sub(at[j], at[j + 1] - 1) end
    while i <= #para do
      -- letters and figures stay together, a space or a sign stands alone
      local c = para:match('^[\33-\126\195\208\209][\33-\126\195\208\209\128-\191]*', i)
      local v = c and piece(c, n)
      if not c or v > w then c = para:match('^[%z\1-\127\194-\244][\128-\191]*', i) or para:sub(i, i); v = piece(c, n) end
      at[k + 1], at[k + 2], ws[k + 1] = i, i + #c, v
      if x + v > w and k > 0 and c ~= ' ' then
        local b = k + 1
        while b > 2 and k + 1 - b < 8 and (NOT_FIRST:find(sign(b), 1, true) or NOT_LAST:find(sign(b - 1), 1, true)) do b = b - 1 end
        if NOT_FIRST:find(sign(b), 1, true) or NOT_LAST:find(sign(b - 1), 1, true) then b = k + 1 end
        out[#out + 1] = para:sub(at[1], at[b] - 1):gsub(' +$', '')
        while b <= k and sign(b) == ' ' do b = b + 1 end
        x = 0
        for q = b, k do at[q - b + 1], ws[q - b + 1] = at[q], ws[q]; x = x + ws[q] end
        k = k + 1 - b
      else k, x, i = k + 1, x + v, i + #c end
    end
    out[#out + 1] = k > 0 and para:sub(at[1]):gsub(' +$', '') or ''
  end
  return out
end
-- another language: other letters, other widths, other lines
function U.retongue() fonts, signW, wrapped, wrapCount = {}, {}, {}, 0 end
local function wrap(s, n, w)
  local key = n .. ':' .. w .. ':' .. s
  local out = wrapped[key]
  if out then return out end
  out = {}
  if S.zh then rows(tostring(s), n, w, out)
  else for para in (s .. '\n'):gmatch('(.-)\n') do
    local line = ''
    for word in para:gmatch('%S+') do
      if width(word, n) > w then
        -- a word wider than the line (a file path in the log) is cut where it reaches the edge
        if line ~= '' then out[#out + 1] = line end
        line = ''
        for ch in word:gmatch('[\0-\127\194-\244][\128-\191]*') do
          if line ~= '' and width(line .. ch, n) > w then out[#out + 1] = line; line = ch else line = line .. ch end
        end
      else
        local try = line == '' and word or line .. ' ' .. word
        if line ~= '' and width(try, n) > w then out[#out + 1] = line; line = word else line = try end
      end
    end
    out[#out + 1] = line
  end end
  if wrapCount>=96 then wrapped,wrapCount={},0 end
  wrapCount=wrapCount+1
  wrapped[key] = out
  return out
end
U.wrap = wrap
-- A line for a place that cannot grow. A reader without a TTF font has letters of 20, 24 and 30 only: what is laid
-- out for 16 comes a quarter wider there. Words are left out from the end, then letters
function U.clip(s, n, w)
  if width(s, n) <= w then return s end
  if S.zh then return (wrap(s, n, w - width('…', n))[1] or '') .. '…' end
  local cut = wrap(s, n, w - width('..', n))[1] or ''
  while cut:find('[%s%p]$') and not cut:find('[%)%%]$') do cut = cut:sub(1, -2) end
  return cut .. (cut:find('%s') and '..' or '.')
end
-- the reader draws small texts with letters of 20 (no TTF font): lines that stand close are moved apart
function U.big() if S.zh then return width('中', 16) > 20 end return width('Проба', 16) > 54 end
-- the first of the ways to say it that fits
function U.pick(w, n, ...)
  local t = { ... }
  for _, s in ipairs(t) do if width(s, n) <= w then return s end end
  return U.clip(t[#t], n, w)
end

-- MEMORY. The picture of the map and the drawn districts are kept for a quick return, but they are the first to go
-- when the pool gets tight: the reader gives Lua one pool for everything and closes the app when it runs out.
-- the buttons of the last frame hold their towns and people: a new or loaded life lets them go before it is drawn
S.on('begin', function() U.hits = {} end); S.on('clear', function() U.hits = {} end)
U.TIGHT = S.FULL -- S.pool sets it when the heap has been measured
function U.lean(name)
  -- the two big pictures are never kept together: the plan of a district waits on the card and comes back cheaply
  if name == 'map' and S.TownArt then S.TownArt.forget() elseif name == 'place' and S.Map then S.Map.leave() end
  -- the drawing of a building is kept only while it is looked at
  if name ~= 'house' and name ~= 'repair' and S.House then S.House.forget() end
  if S.memKB() < U.TIGHT then return end
  S.collect()
  if S.coldTrim then S.coldTrim(U.TIGHT - 150) end
  if S.memKB() < U.TIGHT - 150 then return end
  if name ~= 'map' and S.Map then S.Map.forget() end
  if name ~= 'place' and S.TownArt then S.TownArt.forget() end
  S.collect()
end
-- One keypad for every sum typed in, in whole dollars: get and set read and keep it
function U.pad(b, limit, get, set)
  limit = math.max(0, limit)
  if get() > limit then set(limit) end
  b[#b + 1] = { 'img', 282, function(g, x, y, w)
    local sum = get()
    U.round(x, y, w, 48); U.mid(x, w, y + 9, S.money(sum * 100), 26, true)
    local function key(c, r, kw, label, fn) U.btn(x + c * 90, y + 58 + r * 56, kw, 46, label, fn) end
    local function add(n, mul) return function() local v = get(); set(v > (limit - n) // mul and limit or v * mul + n) end end
    for n = 1, 9 do key((n - 1) % 3, (n - 1) // 3, 84, tostring(n), add(n, 10)) end
    key(0, 3, 84, '0', add(0, 10)); key(1, 3, 84, '00', add(0, 100)); key(2, 3, 84, L('Стереть', 'Erase'), function() set(get() // 10) end)
    key(3, 0, 178, L('Всё', 'Everything'), function() set(limit) end); key(3, 1, 178, L('Половина', 'Half'), function() set(limit // 2) end)
    key(3, 2, 178, L('Десятая часть', 'One tenth'), function() set(limit // 10) end); key(3, 3, 178, L('Сначала', 'Clear'), function() set(0) end)
  end }
end
-- One row of tabs for every page that has them: names, the open one, pick(k) to open another
function U.tabs(names, cur, pick)
  return { 'img', 48, function(g, x, y, w)
    local bw = (w - (#names - 1) * 4) // #names
    for k, s in ipairs(names) do U.btn(x + (k - 1) * (bw + 4), y, bw, 40, s, function() U.page = 1; pick(k) end, false, cur == k) end
  end }
end
-- One page for every "how much?": a title, a line, the keypad up to a limit (in cents) and the button; fn gets the
-- sum in cents and may answer a line for the note. Every money button with a choice of sum opens it.
local sumv = 0
function U.sum(title, text, limit, label, fn) sumv = 0; U.go('sum', { title, text, limit, label, fn }) end
U.screens.sum = function(a)
  if not a then return { { 'h', '' } } end
  local b = { { 'h', a[1] } }
  if a[2] then b[2] = { 's', a[2] } end
  U.pad(b, a[3] // 100, function() return sumv end, function(v) sumv = v end)
  b[#b + 1] = { 'b', a[4] .. ' ' .. S.money(sumv * 100), function()
    local n = sumv * 100
    U.back(); sumv = 0
    local r = a[5](n)
    if type(r) == 'string' then S.note(r) end
    S.save()
  end, nil, sumv < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  return b
end
-- One page for every "sure?": a title, a line, the yes button; the answer's text (if any) becomes the note
function U.ask(title, text, label, fn, arg, ownSave) U.go('ask', { title, text, label, fn, arg, ownSave }) end
function U.go(name, arg)
  local prev = U.stack[#U.stack]
  if prev then prev.page = U.page end
  U.stack[#U.stack + 1] = { name, arg }; U.page = 1; wrapped,wrapCount = {},0; U.lean(name) end
-- Use a single function prototype for buttons with a fixed destination.
function U.link(name)
  return function() U.go(name) end
end
function U.back()
  if #U.stack > 1 then U.stack[#U.stack] = nil; U.page = U.stack[#U.stack].page or 1; wrapped,wrapCount = {},0; U.lean(U.stack[#U.stack][1]); return true end
  return false
end
function U.home(name, arg) U.stack = {}; U.go(name or 'town', arg) end
function U.redraw() if ctx and ctx.invalidate then pcall(ctx.invalidate, ctx) end end
local function hit(x, y, w, h, fn) U.hits[#U.hits + 1] = { x, y, w, h, fn } end
U.hit = hit

-- the step of the small lines: a reader without a Chinese font of its own has signs of 24 only; a Vietnamese capital
-- carries two marks one above the other
local function small() return S.zh and (U.big() and 27 or 22) or S.lang == 'vi' and (U.big() and 24 or 22) or 21 end
-- the step of n small lines drawn in a place of its own: step, or the Vietnamese one if they still fit into room
function U.step(step, n, room)
  if S.lang ~= 'vi' or n < 2 then return step end
  return S.clamp((room - 20) // (n - 1), step, small())
end
-- how tall a block is; the wrapped lines are kept in the block for the drawing
local function tall(b)
  local kind = b[1]
  if kind == 'h' then b.lines = wrap(b[2], 26, W - 2 * PAD); return #b.lines * 32 + 8
  elseif kind == 't' then b.lines = wrap(b[2], 20, W - 2 * PAD); return #b.lines * 26 + 6
  elseif kind == 'note' then b.lines = wrap(b[2], 20, W - 2 * PAD - 20); return #b.lines * 26 + 22
  elseif kind == 's' then b.lines = wrap(b[2], 16, W - 2 * PAD); return #b.lines * small() + 4
  elseif kind == 'r' then
    -- a label too long for its column takes a line of its own, so the value never runs over it
    b.up = width(b[2], 20) > 162
    b.lines = wrap(tostring(b[3] or ''), 20, W - 2 * PAD - 170)
    return #b.lines * 26 + 2 + (b.up and 26 or 0)
  elseif kind == 'bar' then b.up = width(b[2], 20) > 162; return b.up and 56 or 28
  elseif kind == 'slide' then return 80
  elseif kind == 'gap' then return b[2] or 10
  elseif kind == 'b' then
    local sub = b[4] and width(b[4], 16) + 14 or 0
    b.lines = wrap(b[2], 20, W - 2 * PAD - 24 - sub)
    b.why = b[5] and wrap(b[5], 16, W - 2 * PAD - 24) or nil
    return #b.lines * 26 + 16 + (b.why and #b.why * small() or 0) + 8
  elseif kind == 'g' then return ((#b - 1) + 1) // 2 * 52
  elseif kind == 'img' then return b[2] end
  return 0
end
local function draw(b, y)
  local kind = b[1]
  if kind == 'h' then
    for i, line in ipairs(b.lines) do text(PAD, y + (i - 1) * 32, line, 26) end
  elseif kind == 't' then
    for i, line in ipairs(b.lines) do text(PAD, y + (i - 1) * 26, line, 20) end
  elseif kind == 'note' then
    local h = #b.lines * 26 + 12
    U.round(PAD, y, W - 2 * PAD, h, 6); fill(PAD + 5, y + 6, 3, h - 12)
    for i, line in ipairs(b.lines) do text(PAD + 16, y + 6 + (i - 1) * 26, line, 20) end
  elseif kind == 's' then
    for i, line in ipairs(b.lines) do text(PAD, y + (i - 1) * small(), line, 16) end
  elseif kind == 'r' then
    text(PAD, y, b[2], 20)
    if b.up then y = y + 26 end
    for i, line in ipairs(b.lines) do text(PAD + 170, y + (i - 1) * 26, line, 20) end
  elseif kind == 'bar' then
    local v = S.clamp(b[3], 0, 100)
    text(PAD, y, b[2], 20)
    if b.up then y = y + 28 end
    U.round(PAD + 170, y + 5, 222, 16, 5)
    if v > 0 then fill(PAD + 173, y + 8, math.max(2, v * 216 // 100), 10) end
    text(PAD + 402, y, tostring(b[4] or b[3]), 20)
  elseif kind == 'slide' then
    local shown = tostring(b[6] or b[3])
    text(PAD, y, b[2], 20)
    U.bold(W - PAD - width(shown, 20), y - 1, shown, 20)
    U.scale(PAD + 12, y + 30, W - 2 * PAD - 24, b[3], b[4], b[7] or '1', b[8] or tostring(b[4]), b[5])
  elseif kind == 'b' then
    local h = #b.lines * 26 + 16
    local off = b[5] ~= nil
    if off then g:line(PAD + 8, y + h - 1, W - PAD - 8, y + h - 1)
    else U.round(PAD, y, W - 2 * PAD, h); foot(PAD, y, W - 2 * PAD, h) end
    for i, line in ipairs(b.lines) do text(PAD + 12, y + 8 + (i - 1) * 26, line, 20) end
    if b[4] then text(W - PAD - 10 - width(b[4], 16), y + 11, b[4], 16) end
    if b.why then for i, line in ipairs(b.why) do text(PAD + 12, y + h + 2 + (i - 1) * small(), line, 16) end end
    if not off and b[3] then hit(PAD, y, W - 2 * PAD, h, b[3]) end
  elseif kind == 'g' then
    local cw = (W - 2 * PAD - 12) // 2
    for n = 2, #b do
      local x, yy = PAD + (n % 2) * (cw + 12), y + (n - 2) // 2 * 52
      U.round(x, yy, cw, 44); foot(x, yy, cw, 44)
      if b[n][3] then U.round(x + 3, yy + 3, cw - 6, 38, 6); fill(x + 10, yy + 18, 8, 8) end -- the one chosen
      local s = b[n][1]
      local size = width(s, 20) > cw - 16 and 16 or 20
      local two = size == 16 and width(s, 16) > cw - 16 and wrap(s, 16, cw - 16)
      if two and #two == 2 then
        text(x + (cw - width(two[1], 16)) // 2, yy + 2, two[1], 16); text(x + (cw - width(two[2], 16)) // 2, yy + 22, two[2], 16)
      else
        if two then s = U.clip(s, 16, cw - 16) end
        text(x + (cw - width(s, size)) // 2, yy + (size == 20 and 10 or 13), s, size)
      end
      hit(x, yy, cw, 44, b[n][2])
    end
  elseif kind == 'img' then b[3](g, PAD, y, W - 2 * PAD, b[2]) end
end

-- Bold text: the same line twice, a pixel apart
local function bold(x, y, s, n) text(x, y, s, n); text(x + 1, y, s, n) end
U.bold = bold
-- The one scale with a knob, for every screen: step i of n; a tap anywhere on it sets the step
function U.scale(x, y, w, i, n, lo, hi, set)
  if n < 2 then return end
  local at = x + (w - 1) * (S.clamp(i, 1, n) - 1) // (n - 1)
  if at>x then fill(x, y + 12, at - x, 5) end
  g:rect(x, y + 12, w, 5)
  local marks = n > 21 and 21 or n
  for k = 1, marks do local t = x + (w - 1) * (k - 1) // (marks - 1); g:line(t, y + 19, t, y + 24) end
  fill(at - 9, y, 19, 29); U.paper(at - 7, y + 2, 15, 25)
  for k = -3, 3, 3 do g:line(at + k, y + 7, at + k, y + 21) end
  text(x - 4, y + 30, lo, 16); text(x + w + 4 - width(hi, 16), y + 30, hi, 16)
  local x0 = math.max(0, x - 14)
  hit(x0, y - 8, math.min(479, x + w + 14) - x0, 52, function(px) set(S.clamp(((px - x) * (n - 1) + (w - 1) // 2) // (w - 1) + 1, 1, n)) end)
end
local function mid(x, w, y, s, n, heavy) local tx = x + (w - width(s, n)) // 2; if heavy then bold(tx, y, s, n) else text(tx, y, s, n) end end
U.mid = mid
-- Main actions have one bold outline. The underline marks the active tab.
function U.btn(x, y, w, h, label, fn, heavy, on)
  U.round(x, y, w, h, 8, heavy and 2 or 1)
  if on then fill(x + 8, y + h - 5, w - 16, 3) elseif not heavy then foot(x, y, w, h) end
  local size = width(label, 20) > w - 12 and 16 or 20
  if size == 16 and width(label, 16) > w - 6 then
    -- large letters: two lines where the button is high enough
    local two = h >= 40 and (S.zh or label:find(' ', 1, true)) and wrap(label, 16, w - 8)
    if two and #two == 2 and width(two[1], 16) <= w - 6 and width(two[2], 16) <= w - 6 then
      mid(x, w, y + h // 2 - 20, two[1], 16, heavy or on); label, y = two[2], y + 9
    else label = U.clip(label, 16, w - 6) end
  end
  mid(x, w, y + (h - size) // 2 - 3, label, size, heavy or on)
  if fn then hit(x, y, w, h, fn) end
end
U.foot = foot
-- A black triangle pointing right, one pen line
local function play(x, y, h)
  local p, flip = {}, false
  for k = 0, h do
    local w = (h // 2 - math.abs(k - h // 2)) * 3 // 2
    local a, b = x, x + w
    if flip then a, b = b, a end; flip = not flip
    p[#p + 1] = a; p[#p + 1] = y + k; p[#p + 1] = b; p[#p + 1] = y + k
  end
  g:polyline(p)
end
-- An arrow head drawn by the game: the reader's font has no such signs
local function chevron(x, y, left)
  local d = left and -1 or 1
  for q = 0, 1 do g:polyline({ x - d * 4 + q, y - 8, x + d * 4 + q, y, x - d * 4 + q, y + 8 }) end
end
U.chevron = chevron

local TABS = { { 'map', {'Карта','Map'} }, { 'place', {'Место','Place'} }, { 'hero', {'Герой','Hero'} }, { 'deals', {'Дела','Affairs'} }, { 'journal', {'Дневник','Journal'} } }
U.bare = { start = true, new = true, gen = true, dead = true }   -- screens outside a life: no bars, no dock
U.plain = {}
-- what later modules add: U.dealsMore { {pair, screen, shown()} } to Affairs, U.spotMore { fn(blocks, town, plot) } to a
-- building's page, U.personMore { fn(blocks, person) } to a person's page
U.dealsMore, U.spotMore, U.personMore = {}, {}, {}                                                   -- screens that draw all of themselves
local function frame()
  local st = S.st
  local h = st and st.hero
  local top = U.stack[#U.stack]
  if U.plain[top[1]] then return end
  if not h or U.bare[top[1]] then
    bold(PAD, 8, 'Life17', 20)
    g:line(0, 38, W, 38)
    if #U.stack > 1 then
      U.btn(PAD, 738, 140, 48, L('Назад', 'Back'), function() U.back() end)
    end
    return
  end
  -- the first line: the clock, the purse and the body
  bold(8, 7, S.clock(), 20)
  bold(78, 7, S.money(h.cash), 20)
  local x = W - 8
  local purse, gap = 78 + width(S.money(h.cash), 20) + 8, 12
  local names = { L('Настр', 'Mood'), L('Сыт', 'Fed'), L('Сил', 'Str'), L('Зд', 'Hl') }
  local function whole() local n, v = 3 * gap, { h.mood, h.food, h.energy, h.health }; for i, s in ipairs(names) do n = n + width(s .. ' ' .. v[i], 17) end return n end
  if whole() > x - purse then
    gap = 7
    if whole() > x - purse then names = S.zh and { '心', '饱', '力', '健' } or S.lang == 'vi' and { 'Tm', 'No', 'Sc', 'SK' } or { L('На', 'Md'), L('Сы', 'Fd'), L('Си', 'St'), L('Зд', 'Hl') } end
  end
  -- a figure that has gone bad is framed and bold; a tap on the figures opens the body and what to do about it
  local x1 = x
  for _, v in ipairs{ { names[1], h.mood, 25 }, { names[2], h.food, 25 }, { names[3], h.energy, 25 }, { names[4], h.health, 35 } } do
    local s = v[1] .. ' ' .. v[2]
    local bad = v[2] < v[3]
    local w = width(s, 17)
    x = x - w
    if bad then bold(x, 9, s, 17); g:rect(x - 4, 5, w + 8, 26) else text(x, 9, s, 17) end
    x = x - gap
  end
  if U.screens.body and top[1] ~= 'body' then hit(x, 0, x1 - x, 34, U.link('body')) end
  g:line(0, 34, W, 34); g:line(0, 35, W, 35)
  -- the second line: the menu or the way back, the date, the work, and the two ways to move the time
  local deep = #U.stack > 1
  if deep then
    chevron(22, 57, true)
    hit(0, 36, 60, 44, function() U.back() end)
  else
    for k = 0, 2 do fill(14, 47 + k * 9, 32, 4) end
    hit(0, 36, 60, 44, U.link('menu'))
  end
  fill(60, 36, 2, 44)
  bold(70, 39, S.weekdayName(), 17)
  text(70, 58, S.dmy(st.day), 16)
  fill(198, 36, 2, 44)
  local job = h.job
  local line1 = S.Hero.post(h) or L('Без работы', 'No work')
  line1 = S.cap(line1)
  local line2 = S.Town.name(S.Hero.town())
  local n1, n2 = width(line1, 17) > 138 and 15 or 17, width(line2, 16) > 138 and 14 or 16
  if width(line1, n1) > 138 then
    line1 = wrap(line1, n1, 138)[1]
    -- no "at" or "of" is left hanging where the rest is cut off
    while not S.zh and S.lang ~= 'vi' do
      local a, b = line1:match('^(.+)%s(%S+)$')
      if b and utf8.len(b) <= 2 then line1 = a else break end
    end
  end
  bold(208, 39, line1, n1); text(208, 58, U.clip(line2, n2, 138), n2)
  hit(200, 36, 150, 44, function() U.home('deals'); U.go('work') end)
  for i = 1, 2 do
    local bx = 352 + (i - 1) * 64
    fill(bx, 36, 2, 44)
    for k = 1, i do play(bx + 33 - i * 7 + (k - 1) * 13, 41, 14) end
    mid(bx, 64, 59, U.pick(58, 16, i == 1 and L('День', 'Day') or L('Неделя', 'Week'), i == 1 and L('Дн', 'Dy') or L('Нед', 'Wk')), 16, true)
    hit(bx, 36, 64, 44, function() S.Day.live(i == 1 and 1 or 7) end)
  end
  g:line(0, 80, W, 80); g:line(0, 81, W, 81)
  -- the dock: five places, the one that is open has a black bar over it
  g:line(0, DOCK - 1, W, DOCK - 1)
  local root = U.stack[1][1]
  for i, tab in ipairs(TABS) do
    local bx = (i - 1) * 96
    local on = root == tab[1]
    if on then fill(bx + 8, DOCK, 80, 6) end
    mid(bx, 96, 774, U.clip(S.T(tab[2]), 16, 94), 16, on)
    hit(bx, DOCK, 96, 94, function() U.home(tab[1]) end)
  end
  -- turning the pages
  if U.pages > 1 then
    local y, bw = 656, 150
    U.round(PAD, y, bw, 42); chevron(PAD + 22, y + 21, true); mid(PAD + 20, bw - 20, y + 10, L('Раньше', 'Earlier'), 20)
    hit(PAD, y, bw, 42, function() U.page = (U.page - 2) % U.pages + 1 end)
    mid(0, W, y + 10, U.page .. ' / ' .. U.pages, 20)
    U.round(W - PAD - bw, y, bw, 42); foot(W - PAD - bw, y, bw, 42); chevron(W - PAD - 22, y + 21); mid(W - PAD - bw, bw - 20, y + 10, L('Дальше', 'More'), 20)
    hit(W - PAD - bw, y, bw, 42, function() U.page = U.page % U.pages + 1 end)
  end
end

local function split(blocks, foot)
  local pages, page, used = { {} }, 1, 0
  for n, b in ipairs(blocks) do
    b.tall = b.tall or tall(b)
    local nx = blocks[n + 1]
    local need = b.tall + ((b[1] == 'h' or b[1] == 's' and nx and nx[1] == 'b') and nx and (nx.tall or tall(nx)) or 0)
    if b.keep then
      for j=n+1,n+b.keep do
        local row=blocks[j]
        row.tall=row.tall or tall(row)
        need=need+row.tall
      end
    end
    if used > 0 and used + need > foot - TOP then page = page + 1; pages[page] = {}; used = 0 end
    if not (b[1] == 'gap' and used == 0) then
      pages[page][#pages[page] + 1] = b
      used = used + b.tall
    end
  end
  return pages
end
function U.draw(canvas)
  g = canvas
  U.hits = {}
  g:clear(0)
  local top = U.stack[#U.stack]
  if not top then return end
  -- Submit the dock before the map consumes the reader's polyline buffer.
  -- Text and hit targets still belong to frame(), above the page controls.
  if S.st and S.st.hero and not U.bare[top[1]] and not U.plain[top[1]] then
    for i, tab in ipairs(TABS) do S.Map.pic(g, tab[1], (i - 1) * 96 + 48, 743) end
  end
  if U.busy then frame(); mid(0, W, 380, U.busy, 22, true); U.hits = {}; return end
  local blocks = U.screens[top[1]](top[2]) or {}
  local note = S.saveError and L('Игра не сохранена. Проверьте свободное место.', 'Game not saved. Check free space.') or S.said
  if note and (top[1] == 'start' or top[1] == 'hero' or not (blocks[1] and blocks[1][1] == 'img')) then table.insert(blocks, 2, { 'note', note }) end
  local bare = not (S.st and S.st.hero) or U.bare[top[1]]
  -- cut into pages: a title is never left alone at the foot of a page
  -- a bare page starts at 46, not at TOP: its room is the same 46..730, so the foot given is TOP higher
  local pages = split(blocks, bare and 730 + TOP - 46 or 700)
  if #pages > 1 and not bare then pages = split(blocks, 650) end
  U.pages = #pages
  if U.page > U.pages then U.page = U.pages end
  if bare and U.pages > 1 then
    local more = U.page < U.pages and L('Дальше', 'More') or L('В начало', 'To the top')
    U.btn(W - PAD - 140, 738, 140, 48, more, function() U.page = U.page % U.pages + 1 end, true)
  end
  -- The bars and the dock go to the reader before the page: when a heavy page (the map) runs past the reader's
  -- limit of drawing commands, it loses the last of its own strokes, not the menu. The bars' buttons still answer
  -- before the page's, as when they were drawn last.
  frame()
  local bars = U.hits
  U.hits = {}
  local y = bare and 46 or TOP
  for _, b in ipairs(pages[U.page]) do draw(b, y); y = y + b.tall end
  for _, h in ipairs(bars) do U.hits[#U.hits + 1] = h end
end

-- A tap: the button under it; keys turn the pages
function U.tap(x, y)
  for n = #U.hits, 1, -1 do
    local h = U.hits[n]
    if x >= h[1] and x < h[1] + h[3] and y >= h[2] and y < h[2] + h[4] then
      S.said = nil
      h[5](x, y)
      return true
    end
  end
  return false
end
-- A swipe: on the map it moves the land, on a long list it turns the page. Answers whether it was one
function U.swipe(u, v)
  local far = math.abs(u) + math.abs(v)
  local top = U.stack[#U.stack]
  if far > 30 and top and top[1] == 'map' and S.Map and not S.Map.big then S.said = nil; S.Map.swipe(u, v); return true end
  if far > 90 and U.pages > 1 then
    local d = (math.abs(u) > math.abs(v) and u or v) < 0 and 1 or -1
    U.page = S.clamp(U.page + d, 1, U.pages)
    return true
  end
  return false
end
function U.key(k)
  local top = U.stack[#U.stack]
  if k == 'back' then
    if top and top[1] == 'map' and #U.stack == 1 and S.Map and S.Map.big then S.Map.big = false; return true end -- from the world to the land
    return U.back()
  end
  if top and top[1] == 'map' and S.Map and not S.Map.big then
    local d = ({ left = { -1, 0 }, right = { 1, 0 }, up = { 0, -1 }, down = { 0, 1 } })[k]
    if d then S.Map.move(d[1], d[2]); return true end
  end
  if U.pages > 1 then
    if k == 'down' or k == 'right' then U.page = U.page % U.pages + 1
    elseif k == 'up' or k == 'left' then U.page = (U.page - 2) % U.pages + 1 end
  end
  return true
end
