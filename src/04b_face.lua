-- 04b_face.lua: an engraved portrait put together from parts: solid black, hatching and white cuts. One code for every size
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local Hero = V.Hero
local Face = {}
V.Face = Face

-- parts of a look, in this order; a save of the older kind simply has no last two
Face.PARTS = {
  { {'Лицо','Face'}, 8 }, { {'Причёска','Hair'}, 16 }, { {'Цвет волос','Hair colour'}, 3 }, { {'Глаза','Eyes'}, 6 }, { {'Брови','Brows'}, 6 },
  { {'Нос','Nose'}, 6 }, { {'Рот','Mouth'}, 6 }, { {'Борода, усы','Beard'}, 9 }, { {'Одежда','Clothes'}, 9 }, { {'Вещь','Thing'}, 13 },
  { {'Пропорции','Proportions'}, 7 }, { {'Примета','Mark'}, 6 },
}
local S, list = 1, nil
local big = true
local sin, cos = math.sin, math.cos
-- a smooth closed (or open) line through the points
local function smooth(p, open)
  local n, out = #p / 2, {}
  local function at(i) if open then i = max(1, min(n, i)) else i = (i - 1) % n + 1 end; return p[i * 2 - 1], p[i * 2] end
  local k = n > 18 and 2 or n > 12 and 3 or 4
  for i = 1, open and n - 1 or n do
    local ax, ay = at(i - 1); local bx, by = at(i); local cx, cy = at(i + 1); local dx, dy = at(i + 2)
    for q = 0, k - 1 do
      local t = q / k; local t2, t3 = t * t, t * t * t
      out[#out + 1] = 0.5 * (2 * bx + (cx - ax) * t + (2 * ax - 5 * bx + 4 * cx - dx) * t2 + (3 * bx - ax - 3 * cx + dx) * t3)
      out[#out + 1] = 0.5 * (2 * by + (cy - ay) * t + (2 * ay - 5 * by + 4 * cy - dy) * t2 + (3 * by - ay - 3 * cy + dy) * t3)
    end
  end
  if open then out[#out + 1], out[#out + 2] = p[n * 2 - 1], p[n * 2] else out[#out + 1], out[#out + 2] = out[1], out[2] end
  return out
end
-- The picture is first written down as a list, then drawn: the same face on the next redraw costs nothing
local function put(t) if #t >= 4 then list[#list + 1] = t end end
local function stroke(q, fat)
  for k = 0, fat or 1 do
    local t = {}
    for i = 1, min(#q, 120), 2 do t[i] = round(q[i] * S) + (k == 1 and 1 or k == 3 and -1 or 0); t[i + 1] = round(q[i + 1] * S) + (k == 2 and 1 or 0) end
    put(t)
  end
end
local function strokes(l, fat) for _, p in ipairs(l) do stroke(p, fat) end end
-- rows of a shape, every `gap` pixels, joined into a few long lines that never leave it.
-- `cuts` are lines left white inside black; `turn` tilts the rows (hatching)
local function rows(q, gap, cuts, turn)
  local ca, sa = cos(turn or 0), sin(turn or 0)
  local p, y0, y1 = {}, 1e9, -1e9
  for i = 1, #q, 2 do local x, y = q[i] * S, q[i + 1] * S; p[i], p[i + 1] = x * ca + y * sa, y * ca - x * sa; y0, y1 = min(y0, p[i + 1]), max(y1, p[i + 1]) end
  local open = {}
  -- small pictures lose the crumbs: a piece of one or two dots is not seen, but costs a command
  local function out(c) if #c.p > (big and 2 or 4) or #c.p == 4 and math.abs(c.p[3] - c.p[1]) > 2 then put(c.p) end end
  local function add(c, x, y) if turn then x, y = round(x * ca - y * sa), round(x * sa + y * ca) end; c.p[#c.p + 1] = x; c.p[#c.p + 1] = y end
  for y = fl(y0), fl(y1), gap do
    local v, xs = y + 0.5, {}
    for i = 1, #p - 3, 2 do local b, d = p[i + 1], p[i + 3]; if (b <= v) ~= (d <= v) then xs[#xs + 1] = p[i] + (v - b) / (d - b) * (p[i + 2] - p[i]) end end
    table.sort(xs)
    local spans = {}
    for i = 1, #xs - 1, 2 do
      local a, b = round(xs[i]), round(xs[i + 1]) - 1
      if cuts then
        local h = {}
        for _, c in ipairs(cuts) do for e = 1, #c - 3, 2 do local m, n = c[e + 1] * S, c[e + 3] * S; if (m <= v) ~= (n <= v) then h[#h + 1] = round((c[e] + (v / S - c[e + 1]) / (c[e + 3] - c[e + 1]) * (c[e + 2] - c[e])) * S) end end end
        table.sort(h)
        for _, x in ipairs(h) do if x > a and x < b then spans[#spans + 1] = { a, x - 1 }; a = x + 1 end end
      end
      if b >= a then spans[#spans + 1] = { a, b } end
    end
    local now = {}
    for _, s in ipairs(spans) do
      local c
      for k, o in ipairs(open) do if o.a <= s[2] and o.b >= s[1] then c = table.remove(open, k); break end end
      if c and #c.p > 108 then local n = #c.p; local t = { p = { c.p[n - 1], c.p[n] }, a = c.a, b = c.b, x = c.x }; out(c); c = t end
      if not c then c = { p = {}, x = s[1] }; add(c, s[1], y)
      else
        local t = clamp(c.x, max(c.a, s[1]), min(c.b, s[2]))
        if gap == 1 then if t ~= c.x then add(c, t, y - 1) end; add(c, t, y); c.x = t end
      end
      local e, f = s[1], s[2]; if (c.x - e) > (f - c.x) then e, f = f, e end
      if gap > 1 or e ~= c.x then add(c, e, y) end; add(c, f, y)
      c.a, c.b, c.x = s[1], s[2], f; now[#now + 1] = c
    end
    for _, o in ipairs(open) do out(o) end
    open = now
  end
  for _, o in ipairs(open) do out(o) end
end
local function ink(q, cuts) rows(q, 1, cuts) end
local function hatch(q, turn, gap) if big then rows(q, gap or 3, nil, turn or 0.8) end end
-- `from`: above this line the paper is clean already
local function white(q, from)
  local y0, y1 = 1e9, -1e9
  for i = 2, #q, 2 do y0, y1 = min(y0, q[i]), max(y1, q[i]) end
  y0 = max(y0, from or y0)
  for y = fl(y0 * S), fl(y1 * S), 3 do
    local v, xs = (y + 1.5) / S, {}
    for i = 1, #q - 3, 2 do local a, b, c, d = q[i], q[i + 1], q[i + 2], q[i + 3]; if (b <= v) ~= (d <= v) then xs[#xs + 1] = a + (v - b) / (d - b) * (c - a) end end
    table.sort(xs)
    for i = 1, #xs - 1, 2 do local a, b = round(xs[i] * S), round(xs[i + 1] * S); if b > a then list[#list + 1] = { a, y, b - a, w = 3 } end end
  end
end
local function cut(x, y, w, h) list[#list + 1] = { round(x * S), round(y * S), max(1, round(w * S)), w = max(1, round(h * S)) } end
local function mirror(h) local out, n = {}, #h; for i = 1, n, 2 do out[#out + 1] = 50 + h[i]; out[#out + 1] = h[i + 1] end; for i = n - 1, 1, -2 do if h[i] > 0 then out[#out + 1] = 50 - h[i]; out[#out + 1] = h[i + 1] end end; return out end
local function flip(p) local o = {}; for i = 1, #p, 2 do o[i], o[i + 1] = 100 - p[i], p[i + 1] end; return o end
local function circle(x, y, r, n, ry) local p = {}; n = n or 12; for k = 0, n do local a = k / n * 6.2832; p[#p + 1] = x + cos(a) * r; p[#p + 1] = y + sin(a) * (ry or r) end; return p end
local function dot(x, y, r) ink(circle(x, y, r, 8)) end

-- half of the outline from the crown to the chin
local SHAPE = {
  { 0, 14, 17, 17, 27, 30, 29, 46, 27, 62, 20, 77, 9, 87, 0, 89 }, { 0, 16, 19, 19, 30, 33, 32, 50, 30, 66, 22, 79, 10, 86, 0, 87 }, { 0, 15, 19, 18, 28, 30, 29, 46, 28, 64, 25, 78, 13, 88, 0, 89 },
  { 0, 11, 15, 14, 24, 28, 26, 46, 24, 64, 18, 80, 9, 91, 0, 93 }, { 0, 14, 20, 17, 30, 31, 30, 46, 26, 61, 17, 76, 7, 87, 0, 89 }, { 0, 15, 17, 18, 26, 31, 28, 46, 30, 64, 26, 80, 13, 89, 0, 90 },
  { 0, 14, 18, 17, 26, 29, 30, 48, 25, 64, 19, 80, 11, 88, 0, 89 }, { 0, 14, 16, 17, 25, 30, 27, 46, 25, 63, 16, 80, 5, 91, 0, 93 },
}
local PARTED = { 46, 15, 34, 21, 25, 33, 22, 52, 17, 57, 15, 38, 20, 18, 34, 7, 52, 5, 68, 8, 80, 19, 85, 38, 83, 57, 78, 52, 75, 33, 64, 21 }
-- hair: what is behind the head, what is in front, and the white strands in it
local HAIR = {
  { nil, { 21, 49, 17, 32, 22, 15, 38, 5, 60, 4, 77, 13, 84, 30, 79, 49, 76, 33, 69, 24, 54, 26, 38, 20, 28, 28, 25, 38 }, { { 34, 18, 48, 10, 66, 10 }, { 40, 19, 56, 15, 72, 19 }, { 24, 26, 30, 14, 42, 8 } } },
  { nil, { 22, 44, 20, 27, 29, 13, 50, 7, 71, 13, 80, 27, 78, 44, 75, 29, 63, 22, 50, 20, 37, 22, 25, 29 }, { { 32, 19, 46, 12, 60, 12 }, { 60, 16, 70, 20, 75, 27 } } },
  { nil, { 21, 60, 17, 51, 18, 37, 23, 31, 25, 44, 23, 56 }, two = true },
  { nil, 'curls' },
  { nil, { 22, 47, 18, 27, 29, 9, 50, 3, 71, 9, 82, 27, 78, 47, 75, 29, 62, 18, 50, 15, 38, 18, 25, 29 }, { { 30, 22, 36, 11, 46, 5 }, { 42, 16, 46, 10, 54, 5 }, { 56, 15, 58, 10, 66, 8 }, { 68, 22, 70, 15, 76, 16 } } },
  { { 12, 98, 10, 62, 13, 28, 30, 7, 50, 3, 70, 7, 87, 28, 90, 62, 88, 98, 72, 101, 28, 101 }, PARTED, { { 22, 46, 25, 27, 44, 13 }, { 78, 44, 74, 26, 58, 12 } }, { { 17, 92, 15, 64, 18, 40 }, { 22, 96, 20, 70, 20, 58 }, { 83, 92, 85, 64, 82, 40 }, { 78, 96, 80, 70, 80, 58 } } },
  { { 12, 74, 11, 40, 22, 13, 50, 3, 78, 13, 89, 40, 88, 74, 76, 79, 24, 79 }, { 20, 46, 19, 24, 32, 9, 50, 4, 68, 9, 81, 24, 80, 46, 75, 38, 62, 39, 50, 37, 38, 39, 25, 38 }, { { 30, 34, 34, 18, 44, 9 }, { 44, 35, 46, 20, 52, 9 }, { 58, 36, 60, 20, 62, 11 }, { 70, 35, 71, 24, 70, 15 } }, { { 17, 70, 16, 50 }, { 83, 70, 84, 50 } } },
  { nil, PARTED, { { 22, 44, 26, 26, 44, 13 }, { 28, 26, 36, 14, 50, 9 }, { 78, 44, 74, 26, 58, 12 } }, bun = true },
  { nil, PARTED, { { 22, 44, 26, 26, 44, 13 }, { 78, 44, 74, 26, 58, 12 } }, braid = true },
  { { 8, 94, 14, 80, 7, 66, 13, 52, 9, 36, 20, 13, 50, 2, 80, 13, 91, 36, 87, 52, 93, 66, 86, 80, 92, 94, 76, 99, 24, 99 }, { 21, 52, 14, 36, 21, 15, 42, 4, 66, 5, 83, 18, 87, 38, 79, 53, 76, 36, 66, 24, 44, 21, 30, 32 }, { { 28, 30, 36, 16, 54, 8 }, { 46, 20, 62, 13, 76, 22 } }, { { 13, 90, 18, 78, 12, 66, 17, 52 }, { 87, 90, 82, 78, 88, 66, 83, 52 } } },
  false,
  { nil, { 20, 52, 15, 34, 20, 14, 34, 2, 46, 7, 56, 0, 66, 6, 78, 6, 85, 20, 86, 36, 79, 52, 75, 36, 66, 30, 58, 33, 50, 26, 42, 33, 34, 27, 25, 38 }, { { 30, 24, 34, 12, 40, 7 }, { 50, 22, 54, 10, 60, 6 }, { 68, 26, 72, 16, 74, 12 } } }, -- shock of hair
  { nil, { 24, 40, 22, 26, 30, 14, 42, 8, 40, 2, 52, 4, 66, 1, 76, 12, 80, 28, 77, 42, 74, 30, 66, 23, 54, 20, 40, 21, 28, 28 }, { { 42, 18, 50, 9, 64, 5 }, { 54, 17, 64, 12, 72, 14 } } }, -- quiff
  { { 14, 80, 10, 56, 14, 26, 30, 7, 50, 3, 70, 7, 86, 26, 90, 56, 86, 80, 92, 86, 74, 88, 26, 88, 8, 86 }, { 20, 56, 15, 36, 22, 14, 40, 5, 64, 5, 80, 15, 86, 38, 80, 56, 78, 38, 70, 27, 62, 21, 46, 33, 30, 35 }, { { 26, 33, 36, 20, 56, 9 }, { 44, 31, 58, 18, 70, 13 }, { 70, 26, 78, 32, 82, 44 } }, { { 16, 78, 14, 58, 17, 40 }, { 84, 78, 86, 58, 83, 40 } } }, -- waves to the shoulder
  { nil, PARTED, { { 22, 44, 26, 26, 44, 13 }, { 78, 44, 74, 26, 58, 12 } }, crown = true }, -- plait round the head
  { { 18, 64, 12, 44, 18, 16, 50, 3, 82, 16, 88, 44, 82, 64, 70, 66, 30, 66 }, { 20, 48, 17, 28, 28, 10, 50, 4, 72, 10, 83, 28, 81, 48, 78, 34, 72, 30, 60, 24, 44, 22, 34, 30, 25, 36 }, { { 28, 28, 38, 14, 56, 9 }, { 48, 21, 64, 15, 76, 24 } } }, -- short wave
}

function Face.parse(s)
  local t = {}
  for n in tostring(s or ''):gmatch('%d+') do t[#t + 1] = tonumber(n) end
  for k, p in ipairs(Face.PARTS) do t[k] = max(1, min(p[2], t[k] or 1)) end
  return t
end
-- clothes and a hat that tell the trade
local DRESS = { [3] = 8, [4] = 8, [6] = 8, [8] = 8, [12] = 9, [13] = 5, [14] = 2, [11] = 2, [16] = 2, [17] = 8, [18] = 8, [20] = 8, [21] = 8, [24] = 7, [19] = 5, [25] = 2, [26] = 6 }
local HAT = { [8] = 4, [20] = 10, [21] = 4, [24] = 11, [19] = 4, [3] = 4 }
function Face.random(sex, s, craft)
  local function r(k, n) return s and roll(s, 990 + k, n) or V.rollHero(n) end
  local f = sex == 2
  local function one(k, t) return t[r(k, #t)] end
  local hair = f and one(1, { 6, 7, 8, 9, 10, 14, 15, 16, 7, 14 }) or one(1, { 1, 2, 4, 5, 1, 2, 3, 5, 12, 13, 13, 11 })
  local cloth = DRESS[craft] and r(13, 4) > 1 and DRESS[craft] or f and one(10, { 1, 4, 3, 6, 4 }) or one(10, { 1, 2, 3, 5, 6, 2 })
  local thing = HAT[craft] and r(14, 5) <= (craft == 24 and 4 or 2) and not (f and HAT[craft] == 4) and HAT[craft] or r(11, 3) == 1 and (f and one(12, { 2, 9, 6, 3, 9 }) or one(12, { 2, 3, 4, 5, 2, 12 })) or 1
  return table.concat({ f and one(2, { 1, 2, 4, 5, 7, 8 }) or r(2, 8), hair, r(3, 3), f and one(4, { 1, 2, 4, 4, 6, 5 }) or one(4, { 1, 2, 3, 5, 6, 1 }), f and one(5, { 2, 5, 1, 4, 2 }) or r(5, 6), f and one(6, { 1, 2, 5, 1, 4 }) or r(6, 6), f and one(7, { 1, 2, 3, 3, 4, 6 }) or one(7, { 1, 2, 4, 5, 1, 6 }), f and 1 or r(8, 2) == 1 and 1 or r(9, 9), cloth, thing, r(15, 7), r(16, 2) == 1 and 1 or r(17, 6) }, '.')
end
local function hash(s) local n = 7; for i = 1, #(s or '') do n = (n * 31 + s:byte(i)) % 99991 end; return n end
-- Older saves have no look: it is made of the name, so that it never changes
function Face.of(p)
  if not p.look then p.look = Face.random(p.sex, hash(p.name)) end
  local t = p.traits
  if t and (t.eye or t.blind) then local q = Face.parse(p.look); q[10] = t.blind and 13 or 8; return table.concat(q, '.') end -- a patch or dark glasses
  return p.look
end
-- women's first names of the game, for people known only by name
local FEM = {}
for n in ('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+') do FEM[n] = true end
-- a person on the page is named by the first name only: find who it is, so that the face stays the same everywhere
function Face.full(name, cid)
  if name:find(' ') then return name end
  local F = V.Family
  if F and F.p and F.p.n:match('^%S+') == name then return F.p.n end
  if V.Social and cid then for _, q in ipairs(V.Social.townPeople(cid)) do if q.name:match('^%S+') == name then return q.name, q end end end
  for _, c in ipairs(V.Know.contacts) do if c.name:match('^%S+') == name then return c.name, c end end
  return name
end
-- anybody met on the way: the same name always has the same face. o: name, cid, fem, age, craftId, role, look
function Face.who(x, y, scale, o, mood)
  local name, q = Face.full(o.name, o.cid)
  local fem, craft, age = o.fem, o.craftId or q and q.craftId, o.age or q and q.age
  if fem == nil then fem = FEM[name:match('^%S+') or ''] or false end
  local role = o.role or q and q.role
  if not craft and role then for k = 1, V.Hero.craftCount() do if role:find(V.Hero.craftName(k), 1, true) then craft = k; break end end end
  local h = hash(name)
  Face.draw(x, y, scale, o.look or Face.random(fem and 2 or 1, h, craft), age or 24 + h % 38, mood)
end
-- a child takes after both parents, feature by feature
function Face.kid(k)
  if not k.look then
    local h, a = hash(k.n) + (k.b or 0), Face.parse(Face.of(V.person))
    local q = V.Family and V.Family.p
    local b = q and Face.parse(Face.random(q.f and 2 or 1, hash(q.n))) or Face.parse(Face.random(k.f and 2 or 1, h + 5))
    local c = Face.parse(Face.random(k.f and 2 or 1, h))
    for _, j in ipairs({ 1, 3, 4, 5, 6, 7, 11 }) do c[j] = roll(h, 60 + j, 2) == 1 and a[j] or b[j] end
    c[8], c[10] = 1, 1
    k.look = table.concat(c, '.')
  end
  return k.look
end

local PROP = { { 12, 50, 0, 0 }, { 13.5, 49, 1, 1 }, { 10.5, 50, -1, 0 }, { 12.5, 53, 1, 1 }, { 11.5, 47, -2, -2 }, { 13, 51, 3, 2 }, { 11, 51, 2, -1 } }
local function build(f, age, mood)
  local fat = big and 1 or 0
  local shade = (age >= 58 and f[3] == 1) and 3 or age >= 66 and 3 or f[3]
  local pr = PROP[f[11]]
  if age < 15 then pr = { 12.6, 55, 1, 1 }; f[8], f[9], f[10], f[1] = 1, f[9] % 2 == 1 and 3 or 1, 1, f[1] % 2 == 1 and 2 or 3; if f[4] == 3 then f[4] = 2 end; if f[5] == 3 then f[5] = 5 end end
  local ew, ey, nose, lip = pr[1], pr[2], 64 + pr[3], 75 + pr[4]
  local shape = SHAPE[f[1]]
  local w = shape[7]
  local ex, b = f[10], f[8]
  local hair = HAIR[f[2]] or nil
  if hair and hair[2] and (ex == 4 or ex == 5 or ex == 10 or ex == 11) and not hair[1] and not hair.two then hair = HAIR[2] end
  -- one mass of hair: black with white strands, hatched, or light with a few lines
  local function mass(p, strands, turn)
    local st = {}
    for k, q in ipairs(strands or {}) do st[k] = smooth(q, true) end
    if shade == 1 then ink(p, big and st or nil)
    else white(p); if shade == 2 then if big then rows(p, 2, st, 1.2) else rows(p, 2, nil, 1.2) end else for _, q in ipairs(st) do stroke(q, 0) end end; stroke(p, fat) end
  end
  if hair and hair[1] then mass(smooth(hair[1]), hair[4]) end
  -- neck with the shadow of the chin, then the clothes
  local back = hair and hair[1]
  if back then white({ 38, 74, 62, 74, 63, 100, 37, 100, 38, 74 }) end
  strokes({ smooth({ 39, 78, 38.5, 90, 34, 96 }, true), smooth({ 61, 78, 61.5, 90, 66, 96 }, true) }, fat)
  rows({ 40, 80, 60, 80, 61, 92, 54, 94, 40, 87, 40, 80 }, big and 2 or 3)
  local c = f[9]
  local body = smooth({ 0, 113, 5, 102, 20, 96, 36, 92, 50, 99, 64, 92, 80, 96, 95, 102, 100, 113 }, true)
  local shut = { table.unpack(body) }; shut[#shut + 1], shut[#shut + 2] = 0, 113
  if back or c ~= 2 and c ~= 6 and c ~= 7 then white(shut, not back and 96) end
  local tie = { 48, 100, 52, 100, 54, 113, 46, 113, 48, 100 }
  if c == 1 then strokes({ { 36, 92, 42, 104, 50, 99, 58, 104, 64, 92 }, { 50, 100, 50, 113 } }, fat); dot(52.5, 107, 1); hatch({ 70, 96, 95, 102, 100, 113, 76, 113, 70, 96 })
  elseif c == 2 then ink(shut); white({ 37, 91, 50, 114, 63, 91, 50, 98, 37, 91 }); strokes({ { 37, 91, 43, 103, 50, 99, 57, 103, 63, 91 } }, 0); ink(tie); cut(24, 103, 8, 1); cut(30, 96, 1, 9); cut(69, 96, 1, 9)
  elseif c == 3 then strokes({ smooth({ 36, 91, 42, 98, 50, 100, 58, 98, 64, 91 }, true), smooth({ 33, 94, 40, 102, 50, 104, 60, 102, 67, 94 }, true) }, fat); for k = 0, 5 do local x = 8 + k * 14; stroke({ x, 111, x + 4, 105, x + 8, 111, x + 12, 105 }, 0) end
  elseif c == 4 then rows(shut, 3, { smooth({ 34, 93, 41, 106, 50, 110, 59, 106, 66, 93 }, true) }, -0.6); white(smooth({ 36, 90, 42, 104, 50, 108, 58, 104, 64, 90, 50, 98 })); stroke(smooth({ 35, 92, 41, 105, 50, 109, 59, 105, 65, 92 }, true), fat); for k = 0, 6 do local a = 0.5 + k * 0.357; dot(50 + cos(a) * 12, 91 + sin(a) * 9, 1.3) end
  elseif c == 5 then rows(shut, 2, nil, 0.5); white({ 37, 91, 50, 114, 63, 91, 50, 98, 37, 91 }); strokes({ { 36, 91, 30, 101, 38, 103, 49, 113 }, { 64, 91, 70, 101, 62, 103, 51, 113 }, { 38, 92, 44, 102, 50, 99, 56, 102, 62, 92 } }, fat)
  elseif c == 6 then ink(shut); ink({ 37, 84, 63, 84, 65, 97, 35, 97, 37, 84 }); cut(38, 90, 24, 1); cut(38, 94, 24, 1)
  elseif c == 7 then ink(shut); white({ 41, 92, 50, 99, 59, 92, 57, 97, 50, 101, 43, 97, 41, 92 }); for k = 0, 2 do cut(49, 103 + k * 4, 2.4, 2.4) end; for _, q in ipairs({ 8, 78 }) do cut(q, 100, 14, 1); cut(q, 103, 14, 1) end; cut(34, 97, 1, 8); cut(65, 97, 1, 8)
  elseif c == 8 then strokes({ { 37, 92, 43, 102, 50, 99, 57, 102, 63, 92 } }, fat); ink({ 30, 94, 35, 92, 38, 105, 62, 105, 65, 92, 70, 94, 70, 113, 30, 113, 30, 94 }); cut(33, 101, 3, 3); cut(64, 101, 3, 3); cut(43, 109, 14, 1)
  else strokes({ { 37, 92, 40, 106, 50, 113, 60, 106, 63, 92 }, { 43, 95, 50, 102, 57, 95 } }, fat); hatch({ 43, 95, 50, 101, 57, 95, 57, 106, 50, 111, 43, 106, 43, 95 }, 0.2); stroke(smooth({ 33, 94, 34, 106, 42, 110, 44, 107 }, true), 2); stroke(smooth({ 67, 94, 68, 103, 66, 108 }, true), 2); dot(66, 109, 2.4) end
  stroke(body, fat)
  -- ears and the head
  for _, q in ipairs({ -1, 1 }) do local e = smooth({ 50 + q * (w - 2), 46, 50 + q * (w + 3), 43, 50 + q * (w + 5.5), 48, 50 + q * (w + 3.5), 56, 50 + q * (w - 1), 61 }); if back then white(e) end; stroke(e, fat); if big then stroke(smooth({ 50 + q * (w + 3), 47, 50 + q * (w + 0.5), 51, 50 + q * (w + 2.5), 55 }, true), 0) end end
  local skin = smooth(mirror(shape)); white(skin, not back and 74)
  -- the light falls from the left: the right cheek, the temple and the eye sockets are in hatching
  local sh = { 50 + shape[5] + 0.5, shape[6], 50 + shape[7], shape[8], 50 + shape[9], shape[10], 50 + shape[11], shape[12], 50 + shape[13], shape[14], 50 + shape[13] - 4, shape[14] - 2, 50 + shape[11] - 6, shape[12] - 3, 50 + shape[9] - 9, shape[10], 50 + shape[7] - 5, shape[8] + 3, 50 + shape[5] - 3, shape[6] + 2 }
  hatch(smooth(sh), 0.85); stroke(skin, fat)
  -- eyes
  local e = f[4]
  for _, q in ipairs({ -1, 1 }) do
    local x = 50 + q * ew
    local function P(...) local t = { ... }; for i = 1, #t, 2 do t[i] = x + q * t[i]; t[i + 1] = ey + t[i + 1] end; return t end
    local h = e == 2 and 4.2 or e == 3 and 2 or e == 5 and 2.6 or 3.3
    local up = e == 6 and smooth(P(-6.5, 1.5, -2, -2.6, 3, -h - 0.4, 7.5, -2.2), true) or e == 5 and smooth(P(-6.5, -0.6, -2, -h, 3, -h + 0.4, 7, 1.4), true) or smooth(P(-6.5, 0.8, -2.5, -h + 0.3, 2.5, -h, 7, -0.2), true)
    local low = smooth(P(-6.5, 0.8, -2, h * 0.75, 3, h * 0.7, 7, e == 6 and -2 or e == 5 and 1.4 or -0.2), true)
    local iris = e == 2 and 2.7 or 2.4
    ink(circle(x, ey - (e == 3 and 0.2 or 0.5), iris, 10, min(iris, h - 0.4)))
    if big then cut(x - 1.3, ey - 1.9, 1.1, 1.1) end
    stroke(up, big and 2 or Face.coarse and 0 or 1); if not Face.coarse then stroke(low, 0) end
    if big and e ~= 3 then stroke(smooth(P(-5, -h - 1.2, 1, -h - 2.6, 7, -h + 0.2), true), 0) end
    if e == 4 then strokes({ P(6.5, -0.4, 10, -3), P(4.5, -2.4, 7.5, -5.6), P(2, -3.2, 3.6, -6.4) }, 0) end
    if e == 5 or age >= 50 then stroke(smooth(P(-5, h + 1.8, 1, h + 3.6, 6, h + 1.4), true), 0) end
    if big then hatch(P(-6, -5, -9.5, -4, -10, 4, -7, 2, -6, -5), q > 0 and 0.9 or 2.2, 2) end
    -- brows taper to the temple
    local r = f[5]
    local t = r == 3 and 3.6 or r == 5 and 1 or r == 6 and 3 or 2.2
    local a, m, z = -9.5, -10.5, -7.5
    if r == 2 then a, m, z = -8.5, -12.5, -8 elseif r == 4 then a, m, z = -11.5, -10.5, -6 elseif r == 6 then a, m, z = -7, -10, -10.5 elseif r == 1 then a, m, z = -9.5, -10, -9 end
    ink(smooth(P(-8, a, 0, m, 8.5, z, 1, m + t, -7.5, a + t)))
  end
  -- nose: the shadow side, the wings and the nostrils
  local n = f[6]
  local nw = n == 4 and 7 or n == 5 and 5 or n == 1 and 4.2 or 5.2
  local ny = nose + (n == 2 and 2 or n == 3 and 2.5 or n == 1 and -1 or 0)
  local bx = n == 3 and 4.5 or n == 6 and 4.5 or 2.6
  local ridge = n == 5 and smooth({ 52.5, ny - 8, 53, ny - 5 }, true) or smooth({ 53.5, ey - 2, 50 + bx - (n == 2 and 0.6 or 0), (ey + ny) / 2 - 1, n == 6 and 51 or 52.5, ny - 5, 54, ny - 2 }, true)
  stroke(ridge, n == 3 and fat or 0)
  if n == 5 then stroke(circle(50, ny - 2.5, 4, 12, 3.6), 0) end
  stroke(smooth({ 50 - nw, ny - 3, 50 - nw - 0.6, ny, 50 - nw + 2, ny + 1.2, 47.5, ny + 0.4, 50, ny + 2, 52.5, ny + 0.4, 50 + nw - 2, ny + 1.2, 50 + nw + 0.6, ny, 50 + nw, ny - 3 }, true), 0)
  ink(circle(50 - nw * 0.52, ny + 0.4, 1.5, 8, 0.9)); ink(circle(50 + nw * 0.52, ny + 0.4, 1.5, 8, 0.9))
  hatch({ 53, ey + 4, 56, ny - 6, 50 + nw + 2, ny - 2, 53.5, ny - 3, 53, ey + 4 }, 0.6, 2)
  if big then strokes({ { 49, ny + 4, 48.6, lip - 4 }, { 51, ny + 4, 51.4, lip - 4 } }, 0) end
  -- mouth
  local m = mood == 1 and (f[7] == 6 and 6 or 2) or mood == 2 and 5 or f[7]
  local l, r, mid = -1, -1, 0
  if m == 2 or m == 6 then l, r, mid = -2.6, -2.6, 1.2 elseif m == 4 then l, r = 0.6, -3 elseif m == 5 then l, r, mid = 2, 2, -0.6 end
  if m == 6 then
    local o = smooth({ 39, lip + l, 50, lip - 0.5, 61, lip + r, 57, lip + 5, 50, lip + 7, 43, lip + 5 }); ink(o); cut(42.5, lip + 0.6, 15, 2)
  else
    local ul = m == 3 and 3.6 or 2
    ink(smooth({ 40, lip + l, 46, lip - ul, 50, lip - ul + 1, 54, lip - ul, 60, lip + r, 55, lip + mid + 0.7, 50, lip + mid + 1, 45, lip + mid + 0.7 }))
    stroke(smooth({ 39, lip + l, 45, lip + mid + 0.6, 50, lip + mid + 0.8, 55, lip + mid + 0.6, 61, lip + r }, true), fat)
    stroke(smooth({ 43.5, lip + mid + (m == 3 and 4 or 3), 50, lip + mid + (m == 3 and 6 or 4.6), 56.5, lip + mid + (m == 3 and 4 or 3) }, true), 0)
  end
  if big and b ~= 4 and b ~= 5 and b ~= 8 then hatch({ 45, lip + 7, 55, lip + 7, 53, lip + 9.5, 47, lip + 9.5, 45, lip + 7 }, 0, 2) end
  if m == 2 and big then strokes({ smooth({ 37, lip - 5, 35, lip - 2, 36, lip + 1 }, true), smooth({ 63, lip - 5, 65, lip - 2, 64, lip + 1 }, true) }, 0) end
  -- beard and moustache
  local jaw = shape[16] - 89
  if b == 5 or b == 8 then
    local d = b == 8 and 14 or 0
    local p = smooth({ 50 - w + 0.5, 50, 50 - w, 66, 34, 84 + jaw + d * 0.5, 42, 94 + jaw + d, 50, 97 + jaw + d, 58, 94 + jaw + d, 66, 84 + jaw + d * 0.5, 50 + w, 66, 50 + w - 0.5, 50, 50 + w - 5, 62, 61, lip - 6, 50, lip - 5, 39, lip - 6, 50 - w + 5, 62 })
    mass(p, { { 30, 70, 37, 84 + jaw, 43, 93 + jaw + d }, { 42, 84, 46, 92 + jaw + d }, { 57, 84, 54, 93 + jaw + d }, { 70, 70, 63, 84 + jaw, 58, 92 + jaw + d } })
    local o = circle(50, lip + 1.5, 9.5, 12, 4.6); white(o); ink(smooth({ 42, lip + l * 0.4, 50, lip - 1, 58, lip + r * 0.4, 50, lip + 1.6 })); stroke(smooth({ 44, lip + 3.4, 50, lip + 4.8, 56, lip + 3.4 }, true), 0)
  elseif b == 4 then mass(smooth({ 43, lip + 7, 50, lip + 5.5, 57, lip + 7, 56, 93 + jaw, 50, 99 + jaw, 44, 93 + jaw }), { { 47, lip + 8, 48, 96 + jaw }, { 53, lip + 8, 52, 96 + jaw } })
  elseif b == 6 then for k = 0, 33 do local a = 0.2 + k * 0.083; local q = w - 4 - k % 3 * 3; local x, y = 50 + cos(a) * q, 66 + sin(a) * (20 + jaw - k % 2 * 5); if y > lip + 3 or x < 38 or x > 62 then stroke({ x, y, x + 0.4, y + 1.6 }, 0) end end
  elseif b == 7 or b == 9 then for _, q in ipairs({ false, true }) do local p = { 50 - w - 0.5, 42, 50 - w + 4, 42, 50 - w + 6, 64, 50 - w + 8, 72, 50 - w + 2, 70, 50 - w - 0.5, 42 }; mass(q and flip(p) or p) end end
  if b == 2 or b == 5 or b == 8 then mass(smooth({ 50, lip - 6.5, 57, lip - 6, 64, lip - 0.5, 56, lip - 1.5, 50, lip - 2.4, 44, lip - 1.5, 36, lip - 0.5, 43, lip - 6 }), { { 43, lip - 2, 47, lip - 5 }, { 57, lip - 2, 53, lip - 5 } })
  elseif b == 3 or b == 9 then mass(smooth({ 50, lip - 6, 57, lip - 5.6, 65, lip - 7, 70, lip - 10, 69, lip - 4, 60, lip - 0.6, 50, lip - 2.2, 40, lip - 0.6, 31, lip - 4, 30, lip - 10, 35, lip - 7, 43, lip - 5.6 })) end
  -- what the years add
  if age >= 40 then strokes({ smooth({ 42.5, ny, 37.5, lip - 4, 37, lip + 1 }, true), smooth({ 57.5, ny, 62.5, lip - 4, 63, lip + 1 }, true) }, 0) end
  if age >= 52 then strokes({ smooth({ 37, 33, 50, 31.5, 63, 33 }, true), smooth({ 40, 29, 50, 27.5, 60, 29 }, true) }, 0) end
  if age >= 60 then for _, q in ipairs({ -1, 1 }) do local x = 50 + q * (ew + 8); strokes({ { x, ey - 1, x + q * 4, ey - 4 }, { x, ey + 1, x + q * 4.5, ey + 1 }, { x, ey + 3, x + q * 4, ey + 5.5 } }, 0) end; strokes({ smooth({ 33, 70, 34, 76, 38, 81 }, true), { 45, 90, 46, 97 }, { 55, 90, 54, 97 } }, 0) end
  -- marks
  local k = f[12]
  if k == 2 then for q = 0, 10 do local x = q % 2 == 0 and 34 + q * 1.1 or 56 + q * 1.1; dot(x, ny - 5 + q * 7 % 5, 0.45) end
  elseif k == 3 then dot(62, lip - 3, 1.3) elseif k == 4 then strokes({ { 33, 60, 40, 68 }, { 34, 64, 37, 62 }, { 37, 68, 40, 65 } }, 0)
  elseif k == 5 then strokes({ smooth({ 50, 84 + jaw, 49.4, 86 + jaw, 50, 88 + jaw }, true), smooth({ 35, 71, 33.6, 74, 35, 77 }, true), smooth({ 65, 71, 66.4, 74, 65, 77 }, true) }, 0)
  elseif k == 6 then stroke({ 47.5, ey - 9, 48.6, ey - 5 }, 0); stroke({ 52.5, ey - 9, 51.4, ey - 5 }, 0) end
  -- hair in front
  if hair and hair[2] then
    if hair[2] == 'curls' then
      local p = {}
      for q = 0, 14 do local a = 3.35 + q * 0.253; local d = q % 2 == 0 and 38 or 32; p[#p + 1] = 50 + cos(a) * d; p[#p + 1] = 42 + sin(a) * (d + 2) end
      for q = 7, 0, -1 do local a = 3.4 + q * 0.5; p[#p + 1] = 50 + cos(a) * 25; p[#p + 1] = 43 + sin(a) * (q % 2 == 0 and 17 or 22) end
      local st = {}; for q = 0, 6 do local a = 3.6 + q * 0.4; local x, y = 50 + cos(a) * 30, 41 + sin(a) * 29; st[#st + 1] = { x - 3, y + 2, x - 1, y - 2, x + 3, y - 1, x + 2, y + 3 } end
      mass(smooth(p), st)
    else
      local p = smooth(hair[2]); mass(p, hair[3]); if hair.two then mass(flip(p)) end
    end
    if hair.bun then mass(circle(50, 1, 10, 16, 8), { { 43, 1, 50, -4, 57, 1 }, { 45, 5, 50, 1, 55, 5 } }) end
    if hair.crown then for q = 0, 8 do local a = 3.5 + q * 0.348; mass(circle(50 + cos(a) * 31, 36 + sin(a) * 31, 5.6, 10, 4.4)) end end
    if hair.braid then for q = 0, 4 do mass(circle(81 - q * 0.6, 62 + q * 9, 6.4 - q * 0.5, 10, 5.4), { { 78 - q, 60 + q * 9, 83 - q, 65 + q * 9 } }) end; ink({ 76, 102, 84, 102, 84, 105, 76, 105, 76, 102 }) end
  end
  -- things
  if ex == 2 then for _, q in ipairs({ -1, 1 }) do stroke(circle(50 + q * ew, ey, 8.6, 18), fat); stroke({ 50 + q * (ew + 8.6), ey - 1, 50 + q * w, ey - 3 }, fat) end; stroke(smooth({ 50 - ew + 8.4, ey - 1, 50, ey - 3, 50 + ew - 8.4, ey - 1 }, true), fat)
  elseif ex == 3 then for _, q in ipairs({ -1, 1 }) do local x = 50 + q * ew; stroke({ x - 9, ey - 6, x + 9, ey - 6, x + 7.5, ey + 6, x - 7.5, ey + 6, x - 9, ey - 6 }, 3); ink({ x - 9.5, ey - 7, x + 9.5, ey - 7, x + 9, ey - 4.5, x - 9, ey - 4.5, x - 9.5, ey - 7 }); stroke({ 50 + q * (ew + 9), ey - 5, 50 + q * w, ey - 4 }, 2) end; stroke({ 47, ey - 3.5, 53, ey - 3.5 }, 2)
  elseif ex == 4 then local p = smooth({ 14, 31, 15, 14, 34, 2, 66, 1, 86, 13, 86, 31, 50, 25 }); white(p); rows(p, 2, { smooth({ 24, 24, 34, 10, 52, 6 }, true), smooth({ 60, 23, 68, 12, 76, 12 }, true) }, 0.9); stroke(p, fat); ink(smooth({ 19, 31, 50, 24, 81, 31, 76, 37, 50, 32, 24, 37 }))
  elseif ex == 5 then ink({ 23, 25, 26, 4, 33, -3, 50, 0, 67, -3, 74, 4, 77, 25, 50, 22, 23, 25 }, { smooth({ 32, 12, 36, 3, 44, 1 }, true) }); ink(smooth({ 0, 25, 18, 21, 50, 24, 82, 21, 100, 25, 82, 32, 50, 30, 18, 32 })); cut(25, 17, 50, 1); cut(25, 20.5, 50, 1)
  elseif ex == 6 then
    local p = smooth({ 50, 24, 30, 31, 22, 52, 26, 76, 44, 93, 34, 100, 14, 86, 11, 50, 19, 17, 50, 2, 81, 17, 89, 50, 86, 86, 66, 100, 56, 93, 74, 76, 78, 52, 70, 31 }); white(p); stroke(p, fat); strokes({ smooth({ 26, 30, 38, 16, 58, 10 }, true), smooth({ 18, 60, 20, 78, 34, 92 }, true), smooth({ 82, 60, 80, 78, 66, 92 }, true), smooth({ 46, 94, 40, 104, 36, 108 }, true), smooth({ 54, 94, 60, 104, 66, 108 }, true) }, 0)
    for q = 0, 10 do local a = 3 + q * 0.33; dot(50 + cos(a) * 34, 46 + sin(a) * 36, 1.6) end
  elseif ex == 7 then strokes({ { 64, 38, 70, 64 }, { 63, 45, 69, 43 }, { 65, 53, 71, 51 }, { 67, 60, 72, 58 } }, 0)
  elseif ex == 8 then ink(circle(50 - ew, ey, 8.6, 14, 7.6)); strokes({ { 50 - ew - 7, ey - 4, 50 - w, ey - 12 }, { 50 - ew + 6, ey - 5, 50 + w - 2, 25 } }, 2)
  elseif ex == 9 then for _, q in ipairs({ -1, 1 }) do local x = 50 + q * (w + 3.5); stroke({ x, 58, x, 61 }, 0); dot(x, 64, 2.6); if big then cut(x - 1.2, 62.6, 1, 1) end end
  elseif ex == 10 then local p = smooth({ 24, 27, 20, 10, 12, 0, 24, -10, 38, -8, 50, -14, 62, -8, 76, -10, 88, 0, 80, 10, 76, 27, 50, 23 }); white(p); stroke(p, fat); strokes({ smooth({ 36, 18, 34, 4, 30, -2 }, true), smooth({ 50, 16, 50, 2 }, true), smooth({ 64, 18, 66, 4, 70, -2 }, true) }, 0); stroke(smooth({ 23, 20, 50, 16, 77, 20 }, true), fat)
  elseif ex == 11 then ink(smooth({ 18, 24, 10, 10, 30, -1, 50, -4, 70, -1, 90, 10, 82, 24, 50, 18 })); local p = { 20, 20, 50, 15, 80, 20, 80, 28, 50, 23, 20, 28, 20, 20 }; white(p); stroke(p, fat); dot(50, 10, 3); cut(48.5, 4, 3, 10); cut(46, 7.5, 8, 2.4); ink(smooth({ 20, 29, 50, 23, 80, 29, 74, 37, 50, 32, 26, 37 }))
  elseif ex == 13 then for _, q in ipairs({ -1, 1 }) do ink(circle(50 + q * ew, ey, 9, 14, 7.4)) end; strokes({ { 50 - ew, ey - 3, 50 + ew, ey - 3 }, { 50 - ew - 8, ey - 2, 50 - w, ey - 4 }, { 50 + ew + 8, ey - 2, 50 + w, ey - 4 } }, 1)
  elseif ex == 12 then ink(smooth({ 58, lip + 1, 70, lip + 6, 72, lip + 3, 82, lip + 3, 81, lip + 14, 73, lip + 14, 71, lip + 9, 58, lip + 3.5 })); cut(74, lip + 3.4, 6, 1); strokes({ smooth({ 77, lip, 80, lip - 6, 76, lip - 12, 80, lip - 18 }, true) }, 0) end
end
-- x, y is the upper left corner; the picture is 100 by 113 times the scale
local cache, order = {}, {}
function Face.draw(x, y, scale, look, age, mood)
  V.pause(3) -- a face is long work: let the reader breathe before it
  age = age or 30
  local band = age < 15 and 10 or age >= 66 and 66 or age >= 60 and 60 or age >= 58 and 58 or age >= 52 and 52 or age >= 50 and 50 or age >= 40 and 40 or 30
  local key = scale .. ':' .. tostring(look) .. ':' .. band .. ':' .. (mood or 0)
  local l = cache[key]
  if not l then
    S, list, big = scale, {}, scale >= 0.7 and not Face.coarse
    build(Face.parse(look), band, mood)
    V.pause(3)
    -- kept as bytes: a tenth of the memory that tables would take
    l = {}
    for k, p in ipairs(list) do
      if k % 60 == 0 then V.pause(1) end
      local b = { p.w or 0 }
      for i = 1, #p do b[i + 1] = clamp(p[i] + 40, 0, 255) end
      l[k] = string.char(table.unpack(b))
    end
    list = nil
    cache[key] = l; order[#order + 1] = key
    if #order > 8 then cache[table.remove(order, 1)] = nil end
  end
  x, y = round(x), round(y)
  for _, p in ipairs(l) do
    local w = p:byte(1)
    if w > 0 then local a, b, c = p:byte(2, 4); V.cut(x + a - 40, y + b - 40, c - 40, w)
    else
      local t, o = { p:byte(2, -1) }, y + V.oy - 40
      for i = 1, #t, 2 do t[i], t[i + 1] = t[i] + x - 40, t[i + 1] + o end
      V.g:polyline(t)
    end
  end
end
function Face.forget() cache, order = {}, {} end
function Hero.portrait(x, y, p, scale, mood) Face.draw(x, y, scale, Face.of(p), p.birthY and Hero.age(p) or p.age, mood) end

-- ---------------------------------------------------------------- the editor
local function edit()
  local p = V.candidate or V.person
  if not p then V.screen = 'start'; return end
  local f = Face.parse(Face.of(p))
  V.header(L('Внешность', 'Appearance'))
  -- Inside a running life the bottom panel takes the place of "Done": the face is smaller, every turn is kept at once
  local top = 280
  if V.frameOn then
    top = 238
    V.box(160, 70, 160, 164); Face.draw(175, 84, 1.3, p.look, p.age2 or Hero.age(p))
  else
    V.box(144, 66, 192, 206); Face.draw(160, 88, 1.6, p.look, p.age2 or p.age)
  end
  V.btn(8, 84, 128, 60, L('Случайно','Random'), function() p.look = Face.random(p.sex); V.dirty = true end)
  V.btn(344, 84, 128, 60, p.age2 and L('Сейчас','Now') or L('Старость','Grow old'), function() p.age2 = not p.age2 and 70 or nil end)
  for k, d in ipairs(Face.PARTS) do
    local x, y = 8 + (k - 1) % 2 * 236, top + fl((k - 1) / 2) * 72
    local function turn(n) f[k] = (f[k] - 1 + n) % d[2] + 1; p.look = table.concat(f, '.'); V.dirty = true end
    V.text(x, y, L(d[1][1], d[1][2]), 228, 16, true)
    V.btn(x, y + 20, 72, 46, '‹', function() turn(-1) end)
    V.bold(x + 74, y + 33, f[k] .. ' / ' .. d[2], 80, 18, true)
    V.btn(x + 156, y + 20, 72, 46, '›', function() turn(1) end)
  end
  if not V.frameOn then V.btn(8, 724, 464, 64, L('Готово','Done'), function() p.age2 = nil; if V.candidate then V.screen = 'creator' else V.dirty = true; V.screen = 'hero' end end) end
end
App.reg('face', { screens = { face = edit } })
